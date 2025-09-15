# YM2612 instrument editor

A basic YM2612 instrument editor that runs on the Mega Drive itself. Currently it's unable to load or save any instruments (not even the presets), so you'll have to write down the values somewhere.

The editor is distributed under the GPL, see `LICENSE.txt`. The exception is that it does _not_ apply to the presets (the `*.eif` files in the `presets` directory, which are free to use without any restrictions altogether).

![Screenshot of the editor (long alt text ahead). Columns: S1, S2, S3, S4. MUL: 1, 1, 1, 1. DT: +0,+0, +0, +0. AM: off, off, off, off. TL: 28, 28, 20, 26. SL: 2, 2, 2, 1. AR: 24, 24, 24, 15. DR: 20, 20, 20, 11. SR: 0, 0, 0, 0. RR: 5, 5, 5, 7. KS: 0, 0, 0, 0. SSG: off, off, off, off. Feedback: 7. Algorithm: 0. Chart: S1 modulates S2 modulates S3 modulates S4 output. Note: C-4. LFO: off. PMS: 0. AMS: 0. A/C: edit, arrows: select, B: play.](screenshot.png)

## How to use the editor:

- Use the D-pad to select a value.
- Press A and C to adjust the value (hold down the button to go faster).
- Press B to play a note with the current values.

Also if you have a 6-button controller:

- Press X and Z to change the current note even if it isn't selected.  

For information on what each value does, look up a YM2612 reference for now. Note that the slot numbers are the actual internal slots rather than the register order (in case of doubt, look at the chart under the algorithm number).

## How to build:

You're going to need [clownassembler](https://github.com/Clownacy/clownassembler) and [mdtiler](https://github.com/sikthehedgehog/mdtools/tree/master/mdtiler).

1. Put clownassembler and mdtiler in the `tools` directory.
2. Run `build.sh`  

If you need to do this manually:

- Build `graphics/gfxbuild` using mdtiler (to update the graphics).
- Build `buildme.68k` using clownassembler (to rebuild the ROM).

## About the presets

The instrument presets are in the `presets` directory and are stored using the [Echo Instrument Format](https://www.plutiedev.com/format-eif). In short: first byte is YM2612 register `$B0`, then comes register `$30`, `$34`, `$38`… up to `$9C`, for a total of 29 bytes. Unused bits should be clear!!

Note that, unlike in some formats, register `$B4` is _not_ stored (the pan, PMS and AMS register). The expectation is that you're more likely to want to change it on the fly, since when used in combination with the LFO you can have a cheap form of vibrato and/or tremolo. The editor lets you experiment with this.

Right now we're very lacking on presets since the editor was used to quickly try something and not much else. There may be a better collection of presets in the future.
