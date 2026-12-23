// SPDX-License-Identifier: GPL-3.0-or-later

//! Messages of the channels of a MIDI file, at their times in seconds

use midly::{Format, MetaMessage, MidiMessage, Smf, Timing, TrackEventKind};

/// Tempo of a file until its first tempo event, in microseconds per beat
const TEMPO: u32 = 500_000;

/// Message of a channel at its time in seconds from the start of the file
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Event {
    pub time: f64,
    pub channel: u8,
    pub command: u8,
    pub data1: u8,
    pub data2: u8,
}

impl Event {
    fn new(time: f64, channel: u8, message: MidiMessage) -> Self {
        let (command, data1, data2) = match message {
            MidiMessage::NoteOff { key, vel } => (0x80, key.as_int(), vel.as_int()),
            MidiMessage::NoteOn { key, vel } => (0x90, key.as_int(), vel.as_int()),
            MidiMessage::Aftertouch { key, vel } => (0xA0, key.as_int(), vel.as_int()),
            MidiMessage::Controller { controller, value } => {
                (0xB0, controller.as_int(), value.as_int())
            }
            MidiMessage::ProgramChange { program } => (0xC0, program.as_int(), 0),
            MidiMessage::ChannelAftertouch { vel } => (0xD0, vel.as_int(), 0),
            // Lower seven bits, then the upper seven
            MidiMessage::PitchBend { bend } => {
                let value = bend.0.as_int();
                (0xE0, (value & 0x7F) as u8, (value >> 7) as u8)
            }
        };
        Self {
            time,
            channel,
            command,
            data1,
            data2,
        }
    }

    /// Whether the message starts, ends, or changes a note, which a seek
    /// does not replay
    pub fn is_note(&self) -> bool {
        matches!(self.command, 0x80 | 0x90 | 0xA0)
    }
}

/// Messages of the channels of a MIDI file in the order in which they
/// play, with the length of the file in seconds
#[derive(Debug, Default)]
pub struct Song {
    pub events: Vec<Event>,
    pub length: f64,
}

impl Song {
    /// Song of the MIDI file in `bytes`.  The events of all the tracks
    /// play in the order of their ticks, and at the same tick in the order
    /// of their tracks, but for the starts of notes, which come after the
    /// other events, so that a note that ends on a key does not cut short
    /// a note that another track starts on it.  The tracks of a file of
    /// format 2 play one after another, and those of the other formats at
    /// the same time.  The length is the time of the last event of any
    /// kind, such as the end of a track after a rest.
    pub fn parse(bytes: &[u8]) -> Result<Self, midly::Error> {
        let smf = Smf::parse(bytes)?;
        let sequential = smf.header.format == Format::Sequential;
        // Tick at which each track starts
        let starts: Vec<u64> = smf
            .tracks
            .iter()
            .scan(0, |end, events| {
                let start = *end;
                *end += events
                    .iter()
                    .map(|event| u64::from(event.delta.as_int()))
                    .sum::<u64>();
                Some(if sequential { start } else { 0 })
            })
            .collect();
        let mut ticked: Vec<_> = smf
            .tracks
            .iter()
            .zip(starts)
            .enumerate()
            .flat_map(|(track, (events, start))| {
                events.iter().scan(start, move |tick, event| {
                    *tick += u64::from(event.delta.as_int());
                    Some((*tick, track, event.kind))
                })
            })
            .collect();
        // Stable, so that the events of a track at the same tick keep
        // their order, but for the starts of notes
        ticked.sort_by_key(|&(tick, track, kind)| (tick, starts_note(kind), track));
        let timed: Vec<_> = ticked
            .into_iter()
            .scan((0, 0.0, TEMPO), |(last, time, tempo), (tick, _, kind)| {
                *time += (tick - *last) as f64 * tick_length(smf.header.timing, *tempo);
                *last = tick;
                if let TrackEventKind::Meta(MetaMessage::Tempo(value)) = kind {
                    *tempo = value.as_int();
                }
                Some((*time, kind))
            })
            .collect();
        Ok(Self {
            length: timed.last().map_or(0.0, |&(time, _)| time),
            events: timed
                .into_iter()
                .filter_map(|(time, kind)| match kind {
                    TrackEventKind::Midi { channel, message } => {
                        Some(Event::new(time, channel.as_int(), message))
                    }
                    _ => None,
                })
                .collect(),
        })
    }
}

/// Whether `kind` starts a note, as a note-on with a velocity does
fn starts_note(kind: TrackEventKind) -> bool {
    matches!(
        kind,
        TrackEventKind::Midi {
            message: MidiMessage::NoteOn { vel, .. },
            ..
        } if vel > 0
    )
}

/// Seconds of a tick with `timing` at `tempo`
fn tick_length(timing: Timing, tempo: u32) -> f64 {
    match timing {
        Timing::Metrical(ticks) => f64::from(tempo) / 1e6 / f64::from(ticks.as_int().max(1)),
        Timing::Timecode(fps, ticks) => 1.0 / (f64::from(fps.as_f32()) * f64::from(ticks.max(1))),
    }
}

#[cfg(test)]
mod tests {
    use super::{Event, Song};

    /// Track chunk with `events`
    fn track(events: &[u8]) -> Vec<u8> {
        [
            b"MTrk".as_slice(),
            &(events.len() as u32).to_be_bytes(),
            events,
        ]
        .concat()
    }

    /// File of `format` with two tracks at 96 ticks a beat
    fn header(format: u8) -> Vec<u8> {
        [b"MThd\0\0\0\x06\0".as_slice(), &[format], b"\0\x02\0\x60"].concat()
    }

    /// File of format 1 with two tracks: a beat at 120 beats a minute and
    /// then 240, and a note that lasts both beats, on channel 2 with
    /// program 5 and a pitch bend at its center
    fn file() -> Vec<u8> {
        [
            header(1),
            track(&[
                0x00, 0xFF, 0x51, 0x03, 0x07, 0xA1, 0x20, 0x60, 0xFF, 0x51, 0x03, 0x03, 0xD0, 0x90,
                0x00, 0xFF, 0x2F, 0x00,
            ]),
            track(&[
                0x00, 0xC2, 0x05, 0x00, 0xE2, 0x00, 0x40, 0x00, 0x92, 0x3C, 0x64, 0x81, 0x40, 0x82,
                0x3C, 0x40, 0x30, 0xFF, 0x2F, 0x00,
            ]),
        ]
        .concat()
    }

    fn event(time: f64, command: u8, data1: u8, data2: u8) -> Event {
        Event {
            time,
            channel: 2,
            command,
            data1,
            data2,
        }
    }

    #[test]
    fn times_the_events_with_the_tempo() {
        let song = Song::parse(&file()).unwrap();
        assert_eq!(
            song.events,
            [
                event(0.0, 0xC0, 5, 0),
                event(0.0, 0xE0, 0, 0x40),
                event(0.0, 0x90, 0x3C, 0x64),
                event(0.75, 0x80, 0x3C, 0x40),
            ]
        );
        // End of the second track, half a beat after the note
        assert_eq!(song.length, 0.875);
    }

    #[test]
    fn plays_the_tracks_of_format_2_one_after_another() {
        // Two tracks of a beat each, at 120 beats a minute
        let beat = track(&[
            0x00, 0x92, 0x3C, 0x64, 0x60, 0x82, 0x3C, 0x40, 0x00, 0xFF, 0x2F, 0x00,
        ]);
        let times = |format| {
            let song = Song::parse(&[header(format), beat.clone(), beat.clone()].concat()).unwrap();
            let times: Vec<_> = song.events.iter().map(|event| event.time).collect();
            (times, song.length)
        };
        assert_eq!(times(2), (vec![0.0, 0.5, 0.5, 1.0], 1.0));
        assert_eq!(times(1), (vec![0.0, 0.0, 0.5, 0.5], 0.5));
    }

    #[test]
    fn ends_notes_before_it_starts_others_at_the_same_tick() {
        // Note of the second track that ends after a beat, as the first
        // track starts one on the same key
        let song = Song::parse(
            &[
                header(1),
                track(&[0x60, 0x92, 0x3C, 0x64, 0x00, 0xFF, 0x2F, 0x00]),
                track(&[
                    0x00, 0x92, 0x3C, 0x64, 0x60, 0x92, 0x3C, 0x00, 0x00, 0xFF, 0x2F, 0x00,
                ]),
            ]
            .concat(),
        )
        .unwrap();
        assert_eq!(
            song.events,
            [
                event(0.0, 0x90, 0x3C, 0x64),
                event(0.5, 0x90, 0x3C, 0x00),
                event(0.5, 0x90, 0x3C, 0x64),
            ]
        );
    }

    #[test]
    fn tells_the_notes() {
        let song = Song::parse(&file()).unwrap();
        let notes: Vec<_> = song.events.iter().map(Event::is_note).collect();
        assert_eq!(notes, [false, false, true, true]);
    }

    #[test]
    fn fails_on_what_is_not_a_midi_file() {
        assert!(Song::parse(b"not a MIDI file").is_err());
    }
}
