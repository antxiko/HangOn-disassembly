# Hang-On - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Hang-On** (Sega / Pony Canyon, 1986) for the MSX, a 32 KB cartridge.

- **100 %** of the binary explained: 12,086 bytes of code and 20,682 of named data; not one byte unassigned.
- **48.8 %** of the instructions commented, 643 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The five stages, the five layouts and the eight courses in plan: [THE STAGES](docs/THE-STAGES.md).
- How to paint a road on an MSX, step by step: [THE ROAD](docs/THE-ROAD.md). The smiling moon and the lost voice: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/HangOn-disassembly/>
(in Spanish: <https://antxiko.github.io/HangOn-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `hangon.rom` (sha1 `26fc48dd...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
