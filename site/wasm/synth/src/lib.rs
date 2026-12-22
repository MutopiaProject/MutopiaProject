// SPDX-License-Identifier: GPL-3.0-or-later

//! Synthesizer of the player of the MIDI files of the website, which
//! site/static/js/player.js runs in the audio thread of the browser.  The
//! module has no JavaScript glue: it exports plain functions, and the
//! processor writes the SoundFont and the MIDI file into its memory and
//! reads the sound from it.  rustysynth synthesizes the file a block at a
//! time, and the messages of the file that are due by the start of a block
//! go to the synthesizer before it, so that the tempo can change between
//! two blocks.  A seek replays every message before the new time but those
//! of the notes, so that each channel has its instrument and controllers.
//! A pause and the end lift the hold pedal of every channel, so that the
//! notes fade, and a play after a pause replays the messages as a seek
//! does, which puts the pedal back down where the file holds it.  A seek,
//! a play after a pause, and a load reset the synthesizer, and the sound
//! before the reset fades out over a few milliseconds, so that it does not
//! click.  A limiter keeps the sound of the loudest files under full scale.

mod song;

use std::cell::RefCell;
use std::sync::Arc;

use rustysynth::{SoundFont, Synthesizer, SynthesizerError, SynthesizerSettings};

use song::{Event, Song};

/// Seconds of sound after a pause or the end of the file, in which the
/// notes fade
const TAIL: f64 = 2.0;

/// Volume of the synthesizer, twice that of rustysynth.  At it, nine in
/// ten of the MIDI files of the site peak under 0.6 of full scale, and the
/// loudest reach about twice full scale, which [`limit`] brings back.
const VOLUME: f32 = 1.0;

/// Seconds in which the level that [`limit`] follows falls by a factor
/// of e
const RELEASE: f64 = 1.0;

/// Seconds in which the sound before a reset of the synthesizer fades out
const FADE: f64 = 0.005;

/// Voices that the synthesizer plays at once, the most that rustysynth
/// allows.  The hold pedal keeps every note sounding, and each strike of a
/// key takes a voice of its own, so that the 64 of rustysynth would cut
/// notes off in pedalled piano music such as the Études of Chopin.
const POLYPHONY: usize = 256;

thread_local! {
    /// Bytes that the processor writes for [`sounds`] or [`midi`]
    static INPUT: RefCell<Vec<u8>> = const { RefCell::new(Vec::new()) };
    /// Sound of the latest [`render`], the left channel and then the right
    static OUTPUT: RefCell<Vec<f32>> = const { RefCell::new(Vec::new()) };
    /// Player, once [`sounds`] has loaded the SoundFont
    static PLAYER: RefCell<Option<Player>> = const { RefCell::new(None) };
}

/// Synthesizer with the song that it plays
struct Player {
    synthesizer: Synthesizer,
    song: Song,
    /// Index of the next event of the song
    next: usize,
    /// Time in the song in seconds
    position: f64,
    /// Factor of the tempo of the song
    speed: f64,
    playing: bool,
    /// Number of times that a song has played to its end, which the
    /// processor follows to report each end
    ends: u32,
    /// Frames that the synthesizer renders while the song does not play,
    /// in which the notes fade
    rest: usize,
    /// Level of the sound that [`limit`] follows, which each reset of the
    /// synthesizer puts back at full scale
    level: f32,
    /// Frames of the sound before the last reset of the synthesizer, fading
    /// out, that [`Player::render`] has yet to mix in
    fading: Vec<(f32, f32)>,
}

impl Player {
    /// Player without a song of `sound_font` at `rate` frames a second
    fn new(sound_font: SoundFont, rate: i32) -> Result<Self, SynthesizerError> {
        // Settings that rustysynth marks as non-exhaustive, and so lets
        // change only in place
        let mut settings = SynthesizerSettings::new(rate);
        settings.maximum_polyphony = POLYPHONY;
        let mut synthesizer = Synthesizer::new(&Arc::new(sound_font), &settings)?;
        synthesizer.set_master_volume(VOLUME);
        Ok(Self {
            synthesizer,
            song: Song::default(),
            next: 0,
            position: 0.0,
            speed: 1.0,
            playing: false,
            ends: 0,
            rest: 0,
            level: 1.0,
            fading: Vec::new(),
        })
    }

    /// Player of `song` from its start, paused
    fn load(self, song: Song) -> Self {
        Self {
            song,
            next: 0,
            position: 0.0,
            playing: false,
            rest: 0,
            level: 1.0,
            ..self.reset()
        }
    }

    /// Player that plays where it paused, or from the start at the end of
    /// the song
    fn play(self) -> Self {
        if self.playing {
            return self;
        }
        let player = if self.position >= self.song.length {
            self.seek(0.0)
        } else {
            let next = self.next;
            self.chase(next)
        };
        Self {
            playing: true,
            ..player
        }
    }

    /// Player that has stopped, and whose notes fade
    fn pause(mut self) -> Self {
        if !self.playing {
            return self;
        }
        release(&mut self.synthesizer);
        Self {
            playing: false,
            rest: self.frames(TAIL),
            ..self
        }
    }

    /// Player at `time` in the song, in seconds
    fn seek(self, time: f64) -> Self {
        let time = if time.is_nan() {
            0.0
        } else {
            time.clamp(0.0, self.song.length)
        };
        let next = self.song.events.partition_point(|event| event.time < time);
        Self {
            position: time,
            ..self.chase(next)
        }
    }

    /// Player before the event `next`, whose channels have every message
    /// before it but those of the notes, in silence
    fn chase(self, next: usize) -> Self {
        let mut player = self.reset();
        player.song.events[..next]
            .iter()
            .filter(|event| !event.is_note())
            .for_each(|event| send(&mut player.synthesizer, event));
        Self {
            next,
            rest: 0,
            level: 1.0,
            ..player
        }
    }

    /// Player whose synthesizer is reset, and whose sound before the reset,
    /// if it sounds, fades out over [`FADE`] in what it renders next, at the
    /// level to which [`limit`] brought it
    fn reset(mut self) -> Self {
        let frames = if self.playing || self.rest > 0 {
            self.frames(FADE)
        } else {
            0
        };
        let (mut left, mut right) = (vec![0.0; frames], vec![0.0; frames]);
        self.synthesizer.render(&mut left, &mut right);
        self.synthesizer.reset();
        Self {
            fading: fade(&self.fading, &left, &right, self.level),
            ..self
        }
    }

    /// Player at `speed` times the tempo of the song, or as it is for a
    /// speed that is not positive
    fn speed(self, speed: f64) -> Self {
        if speed > 0.0 && speed.is_finite() {
            Self { speed, ..self }
        } else {
            self
        }
    }

    /// Frames in `seconds`
    fn frames(&self, seconds: f64) -> usize {
        (seconds * f64::from(self.synthesizer.get_sample_rate())) as usize
    }

    /// Renders the sound into `left` and `right`, a block at a time, with
    /// the sound before the last reset that fades out.  Without notes that
    /// fade, a song that does not play leaves them silent and costs
    /// nothing.
    fn render(&mut self, left: &mut [f32], right: &mut [f32]) {
        let block = self.synthesizer.get_block_size();
        let fall = (-1.0 / (RELEASE * f64::from(self.synthesizer.get_sample_rate()))).exp() as f32;
        left.chunks_mut(block)
            .zip(right.chunks_mut(block))
            .for_each(|(left, right)| {
                if self.playing {
                    self.advance(left.len());
                }
                let sounding = self.playing || self.rest > 0;
                if sounding {
                    self.synthesizer.render(left, right);
                    self.rest = self.rest.saturating_sub(left.len());
                } else {
                    left.fill(0.0);
                    right.fill(0.0);
                }
                let fading = left.len().min(self.fading.len());
                left.iter_mut()
                    .zip(right.iter_mut())
                    .zip(self.fading.drain(..fading))
                    .for_each(|((left, right), (old_left, old_right))| {
                        *left += old_left;
                        *right += old_right;
                    });
                if sounding || fading > 0 {
                    self.level = limit(self.level, fall, left, right);
                }
            });
    }

    /// Sends the messages that are due to the synthesizer, and moves the
    /// song on by `frames`, or ends it after its last event
    fn advance(&mut self, frames: usize) {
        let due = self.song.events[self.next..]
            .iter()
            .take_while(|event| event.time <= self.position)
            .count();
        self.song.events[self.next..self.next + due]
            .iter()
            .for_each(|event| send(&mut self.synthesizer, event));
        self.next += due;
        if self.next == self.song.events.len() && self.position >= self.song.length {
            release(&mut self.synthesizer);
            self.playing = false;
            self.ends = self.ends.wrapping_add(1);
            self.rest = self.frames(TAIL);
        } else {
            self.position +=
                self.speed * frames as f64 / f64::from(self.synthesizer.get_sample_rate());
        }
    }
}

/// Limits the frames of `left` and `right` to full scale, and returns the
/// level that the limiter follows after them, given `level` before them.
/// The level falls by the factor `fall` each frame, but never below the
/// peak of the frame or full scale, so that it rises at once to a higher
/// peak.  The limiter divides each frame by the level, which leaves sound
/// that stays under full scale unchanged.
fn limit(level: f32, fall: f32, left: &mut [f32], right: &mut [f32]) -> f32 {
    left.iter_mut()
        .zip(right.iter_mut())
        .fold(level, |level, (left, right)| {
            let level = (level * fall).max(left.abs()).max(right.abs()).max(1.0);
            *left /= level;
            *right /= level;
            level
        })
}

/// Frames of `fading` with those of `left` and `right` added, divided by
/// `level`, which fade out from the first frame to silence after the last
fn fade(fading: &[(f32, f32)], left: &[f32], right: &[f32], level: f32) -> Vec<(f32, f32)> {
    let frames = left.len();
    (0..frames.max(fading.len()))
        .map(|frame| {
            let gain = frames.saturating_sub(frame) as f32 / frames.max(1) as f32 / level;
            let (old_left, old_right) = fading.get(frame).copied().unwrap_or_default();
            (
                old_left + left.get(frame).map_or(0.0, |sample| sample * gain),
                old_right + right.get(frame).map_or(0.0, |sample| sample * gain),
            )
        })
        .collect()
}

/// Sends the message of `event` to `synthesizer`
fn send(synthesizer: &mut Synthesizer, event: &Event) {
    synthesizer.process_midi_message(
        event.channel.into(),
        event.command.into(),
        event.data1.into(),
        event.data2.into(),
    );
}

/// Lifts the hold pedal of every channel of `synthesizer` and releases
/// every note, so that the notes fade
fn release(synthesizer: &mut Synthesizer) {
    (0..16).for_each(|channel| synthesizer.process_midi_message(channel, 0xB0, 0x40, 0));
    synthesizer.note_off_all(false);
}

/// Bytes that the processor has written, which it leaves empty
fn input() -> Vec<u8> {
    INPUT.take()
}

/// Changes the player with `change`, if there is one
fn update(change: impl FnOnce(Player) -> Player) {
    PLAYER.with_borrow_mut(|player| *player = player.take().map(change));
}

/// Address of `length` bytes in which the processor writes a file
#[unsafe(no_mangle)]
pub extern "C" fn reserve(length: usize) -> *mut u8 {
    INPUT.with_borrow_mut(|input| {
        *input = vec![0; length];
        input.as_mut_ptr()
    })
}

/// Makes the player, with the SoundFont that the processor has written,
/// at `rate` frames a second, and tells whether it could
#[unsafe(no_mangle)]
pub extern "C" fn sounds(rate: f64) -> bool {
    let player = SoundFont::new(&mut input().as_slice())
        .ok()
        .and_then(|sound_font| Player::new(sound_font, rate as i32).ok());
    let made = player.is_some();
    PLAYER.set(player);
    made
}

/// Loads the MIDI file that the processor has written, paused at its
/// start, and returns its length in seconds.  A file that does not parse
/// leaves the player without a song, and a negative number comes back
/// for it or for a missing player.
#[unsafe(no_mangle)]
pub extern "C" fn midi() -> f64 {
    let song = Song::parse(&input());
    let length = match &song {
        Ok(song) if PLAYER.with_borrow(Option::is_some) => song.length,
        _ => -1.0,
    };
    update(|player| player.load(song.unwrap_or_default()));
    length
}

#[unsafe(no_mangle)]
pub extern "C" fn play() {
    update(Player::play);
}

#[unsafe(no_mangle)]
pub extern "C" fn pause() {
    update(Player::pause);
}

/// Moves to `time` in seconds
#[unsafe(no_mangle)]
pub extern "C" fn seek(time: f64) {
    update(|player| player.seek(time));
}

/// Plays at `speed` times the tempo of the file
#[unsafe(no_mangle)]
pub extern "C" fn speed(speed: f64) {
    update(|player| player.speed(speed));
}

/// Renders the next `frames` frames, and returns the address of the left
/// channel, which the right one follows
#[unsafe(no_mangle)]
pub extern "C" fn render(frames: usize) -> *const f32 {
    OUTPUT.with_borrow_mut(|output| {
        output.resize(2 * frames, 0.0);
        let (left, right) = output.split_at_mut(frames);
        PLAYER.with_borrow_mut(|player| match player {
            Some(player) => player.render(left, right),
            None => left
                .iter_mut()
                .chain(right)
                .for_each(|sample| *sample = 0.0),
        });
        output.as_ptr()
    })
}

/// Time in the file in seconds
#[unsafe(no_mangle)]
pub extern "C" fn position() -> f64 {
    PLAYER.with_borrow(|player| {
        player
            .as_ref()
            .map_or(0.0, |player| player.position.min(player.song.length))
    })
}

/// Number of times that a file has played to its end
#[unsafe(no_mangle)]
pub extern "C" fn ends() -> u32 {
    PLAYER.with_borrow(|player| player.as_ref().map_or(0, |player| player.ends))
}

#[cfg(test)]
mod tests {
    use super::{fade, limit};

    #[test]
    fn fades_out_and_adds_what_still_fades() {
        assert_eq!(
            fade(&[(1.0, 1.0)], &[2.0; 4], &[1.0; 4], 2.0),
            [(2.0, 1.5), (0.75, 0.375), (0.5, 0.25), (0.25, 0.125)]
        );
        assert_eq!(
            fade(&[(0.5, 0.25), (0.1, 0.2)], &[], &[], 1.0),
            [(0.5, 0.25), (0.1, 0.2)]
        );
    }

    #[test]
    fn passes_sound_under_full_scale_unchanged() {
        let (mut left, mut right) = ([0.5, -0.9, 0.2], [0.1, 0.3, -1.0]);
        let level = limit(1.0, 0.5, &mut left, &mut right);
        assert_eq!(
            (left, right, level),
            ([0.5, -0.9, 0.2], [0.1, 0.3, -1.0], 1.0)
        );
    }

    #[test]
    fn holds_sound_over_full_scale_down_while_the_level_falls() {
        let (mut left, mut right) = ([2.0, 1.0, -1.5, 0.5], [0.0, -1.5, 0.0, 0.2]);
        let level = limit(1.0, 0.5, &mut left, &mut right);
        assert_eq!(
            (left, right, level),
            ([1.0, 1.0 / 1.5, -1.0, 0.5], [0.0, -1.0, 0.0, 0.2], 1.0)
        );
    }
}
