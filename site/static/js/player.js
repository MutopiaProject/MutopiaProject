// @license magnet:?xt=urn:btih:1f739d935676111cfff4b4693e3816e664797050&dn=gpl-3.0.txt GPL-3.0-or-later
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Processor of the player of the MIDI files, which runs in the audio
// thread of the browser.  site/wasm/src/player.rs adds it with the
// synthesizer of site/wasm/synth, a WebAssembly module without JavaScript
// glue, and sends it the SoundFont, the MIDI file, and the commands of the
// visitor as messages, which it handles in turn.  It reports the load of
// the SoundFont, the length of a file once it loads, the position in the
// file with the number of seeks it has handled, and each end of a file as
// they come.

// Seconds between two checks of the position and the end
const REPORT = 0.1;

class Player extends AudioWorkletProcessor {
  constructor({ processorOptions }) {
    super();
    // Exports of the synthesizer, once it is ready
    this.synth = null;
    // Time of the next check, and what the latest one found
    this.check = 0;
    this.position = 0;
    this.ends = 0;
    // Seeks handled, which each report of the position gives
    this.seeks = 0;
    // Views of the sound in the memory of the synthesizer
    this.left = new Float32Array();
    this.right = new Float32Array();
    let queue = WebAssembly.instantiate(processorOptions.synth, {}).then(
      ({ instance }) => {
        this.synth = instance.exports;
      },
    );
    this.port.onmessage = ({ data }) => {
      queue = queue
        .then(() => this.handle(data))
        .catch((error) => this.report("failed", String(error)));
    };
  }

  report(type, value) {
    this.port.postMessage({ type, value });
  }

  // Writes the bytes of an ArrayBuffer into the memory of the synthesizer
  write(buffer) {
    const bytes = new Uint8Array(buffer);
    // Address first, since the memory may grow into a new buffer
    const address = this.synth.reserve(bytes.length);
    new Uint8Array(this.synth.memory.buffer, address, bytes.length).set(bytes);
  }

  handle({ type, value }) {
    switch (type) {
      case "sounds":
        this.write(value);
        if (!this.synth.sounds(sampleRate)) {
          throw new Error("the SoundFont does not load");
        }
        this.report("ready");
        break;
      case "midi": {
        this.write(value);
        const length = this.synth.midi();
        // Ends of the file before, which the page no longer awaits
        this.ends = this.synth.ends();
        if (length < 0) {
          throw new Error("the MIDI file does not load");
        }
        this.report("loaded", length);
        break;
      }
      case "play":
        this.synth.play();
        // Ends before the play, which the page no longer awaits
        this.ends = this.synth.ends();
        break;
      case "pause":
        this.synth.pause();
        break;
      case "seek":
        this.seeks = (this.seeks + 1) >>> 0;
        this.synth.seek(value);
        break;
      case "speed":
        this.synth.speed(value);
        break;
    }
  }

  process(inputs, [[left, right]]) {
    const synth = this.synth;
    if (!synth) {
      return true;
    }
    const frames = left.length;
    const address = synth.render(frames);
    const buffer = synth.memory.buffer;
    if (
      this.left.buffer !== buffer ||
      this.left.byteOffset !== address ||
      this.left.length !== frames
    ) {
      this.left = new Float32Array(buffer, address, frames);
      this.right = new Float32Array(buffer, address + 4 * frames, frames);
    }
    left.set(this.left);
    right.set(this.right);
    if (currentTime >= this.check) {
      this.check = currentTime + REPORT;
      const position = synth.position();
      if (position !== this.position) {
        this.position = position;
        this.report("position", [position, this.seeks]);
      }
      const ends = synth.ends();
      if (ends !== this.ends) {
        this.ends = ends;
        this.report("ended");
      }
    }
    return true;
  }
}

registerProcessor("mutopia-player", Player);

// @license-end
