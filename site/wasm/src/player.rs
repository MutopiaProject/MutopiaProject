// SPDX-License-Identifier: GPL-3.0-or-later

//! Player of the MIDI file of a piece.  site/haunt.scm writes its controls
//! in a hidden element whose data attributes give the addresses of the
//! file, of the SoundFont of the site, and of the synthesizer and its
//! processor.  The first press of a play button loads the SoundFont, with a
//! progress bar, and the synthesizer of site/wasm/synth, which
//! site/static/js/player.js runs in the audio thread of the browser, so
//! that a seek or a change of the tempo sounds at once.  The page sends
//! the processor the files and the commands of the visitor as messages,
//! which it handles in order, and each report after the length of a file
//! is about that file.  Once the file loads, the controls show a slider
//! of the position in the file, the position and the length, and a slider
//! of the tempo.  The labels of the button, in the language of the page,
//! are its data-play and data-pause attributes.  A browser without audio
//! worklets, as in a page that is not a secure context, shows no player.

use std::cell::{Cell, RefCell};
use std::ops::RangeInclusive;
use std::rc::Rc;

use futures_util::future::{self, try_join3};
use futures_util::{TryStreamExt, stream};
use js_sys::{Array, Function, Object, Promise, Reflect, Uint8Array};
use serde::{Deserialize, Serialize};
use wasm_bindgen::prelude::*;
use wasm_bindgen_futures::{JsFuture, future_to_promise, spawn_local};
use web_sys::{
    AudioContext, AudioContextOptions, AudioWorkletNode, AudioWorkletNodeOptions, Document,
    HtmlButtonElement, HtmlElement, HtmlInputElement, HtmlOutputElement, HtmlProgressElement,
    HtmlTimeElement, MessageEvent, ReadableStreamDefaultReader, Response, Window,
};

use crate::dom;

/// Name under which site/static/js/player.js registers the processor
const PROCESSOR: &str = "mutopia-player";

/// Sample rates in hertz that rustysynth accepts
const RATES: RangeInclusive<f32> = 16_000.0..=192_000.0;

/// Command to the processor
#[derive(Serialize)]
#[serde(tag = "type", content = "value", rename_all = "snake_case")]
enum Command {
    /// Loads the SoundFont, an ArrayBuffer that the message transfers
    Sounds(#[serde(with = "serde_wasm_bindgen::preserve")] JsValue),
    /// Loads a MIDI file, an ArrayBuffer that the message transfers,
    /// paused at its start
    Midi(#[serde(with = "serde_wasm_bindgen::preserve")] JsValue),
    Play,
    Pause,
    /// Moves to a time in seconds
    Seek(f64),
    /// Plays at a factor of the tempo of the file
    Speed(f64),
}

impl Command {
    /// Buffers that the message of the command transfers
    fn transfer(&self) -> Array {
        match self {
            Command::Sounds(buffer) | Command::Midi(buffer) => Array::of1(buffer),
            _ => Array::new(),
        }
    }
}

/// Report of the processor
#[derive(Deserialize)]
#[serde(tag = "type", content = "value", rename_all = "snake_case")]
enum Report {
    /// SoundFont that has loaded
    Ready,
    /// File that has loaded, with its length in seconds
    Loaded(f64),
    /// Time in the file in seconds, after it has changed, with the number
    /// of seeks that the processor has handled
    Position(f64, u32),
    /// File that has played to its end
    Ended,
    /// Command that failed, with the reason
    Failed(String),
}

#[derive(Clone, Copy, PartialEq)]
enum State {
    /// File that the processor neither holds nor loads
    Idle,
    Paused,
    Playing,
}

/// Controls of the player of a file
struct Controls {
    /// Element of the controls, with their data attributes
    root: HtmlElement,
    button: HtmlButtonElement,
    progress: HtmlProgressElement,
    /// Controls that show once the file has loaded
    more: HtmlElement,
    position: HtmlInputElement,
    now: HtmlTimeElement,
    length: HtmlTimeElement,
    tempo: HtmlInputElement,
    percent: HtmlOutputElement,
    state: Cell<State>,
    /// Value of the position slider as the reports or a seek last set it.
    /// While the visitor moves the slider, its value differs, and the
    /// reports leave it alone.
    reported: RefCell<String>,
}

/// Player of the page, which plays the file of one set of controls at a
/// time
struct Player {
    window: Window,
    /// Audio context, made at the first press, since a browser starts
    /// one only after an action of the visitor
    context: RefCell<Option<AudioContext>>,
    /// Load of the processor and the SoundFont, which the presses during
    /// it share, as a promise of the node of the processor
    engine: RefCell<Option<Promise>>,
    /// Functions that resolve and reject the load of the SoundFont in the
    /// processor, until it reports
    waiting: RefCell<Option<(Function, Function)>>,
    /// Controls of the latest press of a button whose file was idle
    active: RefCell<Option<Rc<Controls>>>,
    /// Controls whose file the processor holds, to which the commands
    /// belong and the reports go, with the node of the processor
    loaded: RefCell<Option<(Rc<Controls>, AudioWorkletNode)>>,
    /// Files sent to the processor whose load it has not reported.  The
    /// reports before the last one are about an earlier file.
    pending: Cell<u32>,
    /// Seeks sent to the processor of the node that loaded the SoundFont.
    /// The reports of the position before the processor handles the last
    /// one give an earlier time.
    seeks: Cell<u32>,
    /// Number of the latest press of a button whose file was idle, so
    /// that a file that loads after another such press plays nothing
    latest: Cell<u32>,
}

/// Starts the players of `document`, which it shows
pub fn start(document: &Document) -> Result<(), JsValue> {
    let window = web_sys::window().ok_or("no window")?;
    let roots: Vec<HtmlElement> = dom::all(document, "[data-midi]")?;
    if roots.is_empty() || !Reflect::has(&window, &"AudioWorkletNode".into())? {
        return Ok(());
    }
    let player = Rc::new(Player {
        window,
        context: RefCell::new(None),
        engine: RefCell::new(None),
        waiting: RefCell::new(None),
        active: RefCell::new(None),
        loaded: RefCell::new(None),
        pending: Cell::new(0),
        seeks: Cell::new(0),
        latest: Cell::new(0),
    });
    roots.into_iter().try_for_each(|root| {
        let controls = Rc::new(Controls::new(root)?);
        controls.listen(&player)?;
        controls.root.set_hidden(false);
        Ok(())
    })
}

impl Controls {
    fn new(root: HtmlElement) -> Result<Self, JsValue> {
        let position: HtmlInputElement = dom::find(&root, "[name=position]")?;
        Ok(Self {
            button: dom::find(&root, "button")?,
            progress: dom::find(&root, "progress")?,
            more: dom::find(&root, ":scope > span")?,
            reported: RefCell::new(position.value()),
            position,
            now: dom::find(&root, "time:first-of-type")?,
            length: dom::find(&root, "time:last-of-type")?,
            tempo: dom::find(&root, "[name=tempo]")?,
            percent: dom::find(&root, "output")?,
            root,
            state: Cell::new(State::Idle),
        })
    }

    /// Handles the input of the visitor with `player`.  The position
    /// changes when the visitor lets go of its slider, and the tempo at
    /// once.
    fn listen(self: &Rc<Self>, player: &Rc<Player>) -> Result<(), JsValue> {
        dom::listen(&self.button, "click", {
            let (controls, player) = (Rc::clone(self), Rc::clone(player));
            move |_| dom::report(player.press(&controls))
        })?;
        dom::listen(&self.position, "input", {
            let controls = Rc::clone(self);
            move |_| dom::report(controls.show_now(controls.position.value_as_number()))
        })?;
        dom::listen(&self.position, "change", {
            let (controls, player) = (Rc::clone(self), Rc::clone(player));
            move |_| {
                controls.reported.replace(controls.position.value());
                let time = controls.position.value_as_number();
                dom::report(player.send(&controls, &Command::Seek(time)));
            }
        })?;
        dom::listen(&self.tempo, "input", {
            let (controls, player) = (Rc::clone(self), Rc::clone(player));
            move |_| {
                let percent = format!("{}%", controls.tempo.value());
                controls.percent.set_value(&percent);
                dom::report(
                    controls
                        .tempo
                        .set_attribute("aria-valuetext", &percent)
                        .and_then(|()| player.send(&controls, &Command::Speed(controls.speed()))),
                );
            }
        })
    }

    /// Sets the state, and the label of the button for it
    fn set_state(&self, state: State) {
        self.state.set(state);
        let label = if state == State::Playing {
            "pause"
        } else {
            "play"
        };
        self.button
            .set_text_content(Some(&dom::data(&self.button, label)));
    }

    /// Shows the controls of a file of `length` seconds
    fn show_length(&self, length: f64) {
        self.position.set_max(&length.to_string());
        show_time(&self.length, length);
        self.more.set_hidden(false);
    }

    /// Shows `time` in seconds as the position that the processor
    /// reports, unless the visitor moves the position slider
    fn show_position(&self, time: f64) -> Result<(), JsValue> {
        if self.position.value() != *self.reported.borrow() {
            return Ok(());
        }
        self.position.set_value_as_number(time);
        self.reported.replace(self.position.value());
        self.show_now(time)
    }

    /// Shows `time` in seconds as the position in the time after the
    /// slider, and in the value of the slider that a screen reader reads
    fn show_now(&self, time: f64) -> Result<(), JsValue> {
        show_time(&self.now, time);
        self.position.set_attribute(
            "aria-valuetext",
            &self.now.text_content().unwrap_or_default(),
        )
    }

    /// Factor of the tempo of the file that the tempo slider gives
    fn speed(&self) -> f64 {
        self.tempo.value_as_number() / 100.0
    }
}

impl Player {
    /// Plays or pauses the file of `controls`, which loads first if it is
    /// idle
    fn press(self: &Rc<Self>, controls: &Rc<Controls>) -> Result<(), JsValue> {
        match controls.state.get() {
            State::Idle => self.activate(controls),
            State::Paused => {
                self.context()?;
                controls.set_state(State::Playing);
                self.send(controls, &Command::Play)
            }
            State::Playing => {
                controls.set_state(State::Paused);
                self.send(controls, &Command::Pause)
            }
        }
    }

    /// Makes the file of `controls` the one that the processor holds, and
    /// plays it once it loads, unless the visitor pauses it before
    fn activate(self: &Rc<Self>, controls: &Rc<Controls>) -> Result<(), JsValue> {
        let context = self.context()?;
        if let Some(previous) = self.active.replace(Some(Rc::clone(controls))) {
            self.send(&previous, &Command::Pause)?;
            previous.set_state(State::Idle);
        }
        self.loaded.take();
        controls.set_state(State::Playing);
        let run = self.latest.get() + 1;
        self.latest.set(run);
        let (player, controls) = (Rc::clone(self), Rc::clone(controls));
        spawn_local(async move {
            if let Err(error) = player.load(run, &controls, context).await {
                if player.latest.get() == run {
                    controls.set_state(State::Idle);
                    player.active.take();
                }
                dom::report(Err(error));
            }
        });
        Ok(())
    }

    /// Audio context of the page, which the first press makes, and which
    /// each press on Play resumes after the browser has suspended it
    fn context(&self) -> Result<AudioContext, JsValue> {
        let existing = self.context.borrow().clone();
        let context = match existing {
            Some(context) => context,
            None => {
                let context = new_context()?;
                *self.context.borrow_mut() = Some(context.clone());
                context
            }
        };
        let _ = context.resume()?;
        Ok(context)
    }

    /// Loads the file of `controls` into the processor, at the position
    /// and the tempo of its sliders, unless another press of a button
    /// whose file was idle came after the press `run`
    async fn load(
        self: &Rc<Self>,
        run: u32,
        controls: &Rc<Controls>,
        context: AudioContext,
    ) -> Result<(), JsValue> {
        let node: AudioWorkletNode = JsFuture::from(self.engine(controls, context))
            .await?
            .unchecked_into();
        let midi = fetch(&self.window, &dom::data(&controls.root, "midi"), None).await?;
        if self.latest.get() != run {
            return Ok(());
        }
        post(&node, &Command::Midi(midi))?;
        self.pending.set(self.pending.get() + 1);
        *self.loaded.borrow_mut() = Some((Rc::clone(controls), node));
        self.send(controls, &Command::Speed(controls.speed()))?;
        self.send(
            controls,
            &Command::Seek(controls.position.value_as_number()),
        )?;
        if controls.state.get() == State::Playing {
            self.send(controls, &Command::Play)?;
        }
        Ok(())
    }

    /// Node of the processor with the SoundFont, which the first press
    /// loads with the progress bar of `controls`, and the next press after
    /// a failure loads again, in a new audio context, since a context
    /// keeps the failure of a worklet module
    fn engine(self: &Rc<Self>, controls: &Rc<Controls>, context: AudioContext) -> Promise {
        let existing = self.engine.borrow().clone();
        existing.unwrap_or_else(|| {
            let (player, controls) = (Rc::clone(self), Rc::clone(controls));
            let engine = future_to_promise(async move {
                let node = player.make_engine(&controls, &context).await;
                if node.is_err() {
                    player.engine.take();
                    player.context.take();
                    let _ = context.close();
                }
                node.map(JsValue::from)
            });
            *self.engine.borrow_mut() = Some(engine.clone());
            engine
        })
    }

    /// Adds the processor and loads the synthesizer and the SoundFont at
    /// the same time, with the progress of the SoundFont, and waits for
    /// the processor to load the SoundFont.  A node whose processor fails
    /// is left out of the graph.
    async fn make_engine(
        self: &Rc<Self>,
        controls: &Controls,
        context: &AudioContext,
    ) -> Result<AudioWorkletNode, JsValue> {
        let address = |name| dom::data(&controls.root, name);
        let module = context.audio_worklet()?.add_module(&address("processor"))?;
        controls.progress.set_hidden(false);
        let loaded = try_join3(
            JsFuture::from(module),
            fetch(&self.window, &address("synth"), None),
            fetch(&self.window, &address("sounds"), Some(&controls.progress)),
        )
        .await;
        controls.progress.set_hidden(true);
        let (_, synth, sounds) = loaded?;
        let processor_options = Object::new();
        Reflect::set(&processor_options, &"synth".into(), &synth)?;
        let options = AudioWorkletNodeOptions::new();
        options.set_number_of_inputs(0);
        options.set_output_channel_count(&Array::of1(&2.into()));
        options.set_processor_options(Some(&processor_options));
        let node = AudioWorkletNode::new_with_options(context, PROCESSOR, &options)?;
        let player = Rc::clone(self);
        let receive = Closure::<dyn FnMut(MessageEvent)>::new(move |event: MessageEvent| {
            dom::report(player.receive(&event));
        });
        node.port()?
            .set_onmessage(Some(receive.into_js_value().unchecked_ref()));
        node.connect_with_audio_node(&context.destination())?;
        let ready = Promise::new(&mut |resolve, reject| {
            self.waiting.replace(Some((resolve, reject)));
        });
        let ready = match post(&node, &Command::Sounds(sounds)) {
            Ok(()) => JsFuture::from(ready).await,
            Err(error) => Err(error),
        };
        if ready.is_err() {
            self.waiting.take();
            let _ = node.disconnect();
        }
        ready.map(|_| node)
    }

    /// Sends `command` to the processor if it holds the file of
    /// `controls`, and counts a seek.  Until the file loads, the commands
    /// wait in the controls: the load sends the position and the tempo of
    /// the sliders, and plays the file if the button says so.
    fn send(&self, controls: &Rc<Controls>, command: &Command) -> Result<(), JsValue> {
        match self.loaded.borrow().as_ref() {
            Some((loaded, node)) if Rc::ptr_eq(loaded, controls) => {
                post(node, command)?;
                if let Command::Seek(_) = command {
                    self.seeks.set(self.seeks.get().wrapping_add(1));
                }
                Ok(())
            }
            _ => Ok(()),
        }
    }

    /// Settles the load of the SoundFont with a report of the processor,
    /// or shows the report on the controls of the file that it holds
    fn receive(&self, event: &MessageEvent) -> Result<(), JsValue> {
        let report: Report = serde_wasm_bindgen::from_value(event.data())?;
        match (self.waiting.take(), report) {
            (Some((resolve, _)), Report::Ready) => resolve.call0(&JsValue::NULL).map(drop),
            (Some((_, reject)), Report::Failed(reason)) => {
                reject.call1(&JsValue::NULL, &reason.into()).map(drop)
            }
            (Some(waiting), _) => {
                self.waiting.replace(Some(waiting));
                Ok(())
            }
            (None, report) => self.show(report),
        }
    }

    /// Shows a report of the processor on the controls of the file that
    /// it holds.  A report of the load of a file, or of its failure, comes
    /// first after it, and the reports before the load of the last file
    /// are about an earlier one, as the reports of the position before the
    /// last seek are about an earlier time.
    fn show(&self, report: Report) -> Result<(), JsValue> {
        let settles = matches!(report, Report::Loaded(_) | Report::Failed(_));
        let pending = self.pending.get().saturating_sub(settles.into());
        self.pending.set(pending);
        let loaded = self
            .loaded
            .borrow()
            .as_ref()
            .map(|(controls, _)| Rc::clone(controls));
        let Some(controls) = loaded.filter(|_| pending == 0) else {
            return Ok(());
        };
        match report {
            Report::Loaded(length) => controls.show_length(length),
            Report::Position(time, seeks) if seeks == self.seeks.get() => {
                controls.show_position(time)?
            }
            Report::Position(..) => (),
            Report::Ended => controls.set_state(State::Paused),
            Report::Failed(reason) => {
                controls.set_state(State::Idle);
                self.loaded.take();
                self.active.take();
                return Err(reason.into());
            }
            Report::Ready => (),
        }
        Ok(())
    }
}

/// Audio context at the sample rate of the output, or at the nearest rate
/// that rustysynth accepts, such as for a headset at 8 kHz, from which the
/// browser resamples
fn new_context() -> Result<AudioContext, JsValue> {
    let context = AudioContext::new()?;
    let rate = context.sample_rate();
    let accepted = rate.clamp(*RATES.start(), *RATES.end());
    if rate == accepted {
        return Ok(context);
    }
    let _ = context.close();
    let options = AudioContextOptions::new();
    options.set_sample_rate(accepted);
    AudioContext::new_with_context_options(&options)
}

/// Posts `command` to the processor of `node`
fn post(node: &AudioWorkletNode, command: &Command) -> Result<(), JsValue> {
    node.port()?.post_message_with_transferable(
        &serde_wasm_bindgen::to_value(command)?,
        &command.transfer(),
    )
}

/// Shows `seconds` in `time`, rounded down to a whole second
fn show_time(time: &HtmlTimeElement, seconds: f64) {
    let seconds = seconds.max(0.0) as u64;
    let text = clock(seconds);
    if time.text_content().as_deref() != Some(text.as_str()) {
        time.set_text_content(Some(&text));
        time.set_date_time(&format!("PT{seconds}S"));
    }
}

/// `seconds` as minutes and seconds, with the hours before them from an
/// hour on
fn clock(seconds: u64) -> String {
    let (hours, minutes, seconds) = (seconds / 3600, seconds / 60 % 60, seconds % 60);
    if hours > 0 {
        format!("{hours}:{minutes:02}:{seconds:02}")
    } else {
        format!("{minutes}:{seconds:02}")
    }
}

/// Body of the file at `address` as an ArrayBuffer, with its progress in
/// `progress`
async fn fetch(
    window: &Window,
    address: &str,
    progress: Option<&HtmlProgressElement>,
) -> Result<JsValue, JsValue> {
    let response: Response = JsFuture::from(window.fetch_with_str(address))
        .await?
        .dyn_into()?;
    if !response.ok() {
        return Err(format!("{address}: HTTP {}", response.status()).into());
    }
    let Some(progress) = progress else {
        return JsFuture::from(response.array_buffer()?).await;
    };
    // Without the size, the progress bar shows only that the file loads
    let size = response
        .headers()
        .get("content-length")?
        .and_then(|size| size.parse::<u32>().ok());
    if let Some(size) = size {
        progress.set_max(f64::from(size));
    }
    let reader: ReadableStreamDefaultReader = response
        .body()
        .ok_or("no body")?
        .get_reader()
        .unchecked_into();
    let (parts, length) = stream::try_unfold(reader, |reader| async move {
        let chunk = JsFuture::from(reader.read()).await?;
        if Reflect::get(&chunk, &"done".into())?.is_truthy() {
            return Ok(None);
        }
        let part: Uint8Array = Reflect::get(&chunk, &"value".into())?.unchecked_into();
        Ok::<_, JsValue>(Some((part, reader)))
    })
    .try_fold((Vec::new(), 0), |(mut parts, length), part| {
        let length = length + part.length();
        if size.is_some() {
            progress.set_value(f64::from(length));
        }
        parts.push(part);
        future::ready(Ok((parts, length)))
    })
    .await?;
    let bytes = Uint8Array::new_with_length(length);
    parts.iter().fold(0, |offset, part| {
        bytes.set(part, offset);
        offset + part.length()
    });
    Ok(bytes.buffer().into())
}

#[cfg(test)]
mod tests {
    use super::clock;

    #[test]
    fn shows_minutes_and_seconds() {
        assert_eq!(clock(0), "0:00");
        assert_eq!(clock(83), "1:23");
        assert_eq!(clock(3599), "59:59");
    }

    #[test]
    fn shows_hours_from_an_hour() {
        assert_eq!(clock(3600), "1:00:00");
        assert_eq!(clock(4 * 3600 + 5 * 60 + 6), "4:05:06");
    }
}
