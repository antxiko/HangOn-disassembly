# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `hangon.rom` (32,768 bytes, sha1 `26fc48ddaca0fedc90fc151d4ecd5ca6d1ccc77b`):

    make comprueba    # the sha256 of the dump
    make              # the listing, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and an MSX BIOS)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 32,768 |
| of them, code | 12,086 |
| and data, with a name | 20,682 |
| unidentified bytes | 0 |
| instructions | 5,913 |
| commented instructions | 2,885 (48.8%) |
| routines and labels | 643 |

In all three games, the whole of video memory, painted by us from the ROM, matches the cartridge's **every time the road has just been painted**. Halfway through it is not compared. Everything is measured on our emulator, not on an MSX.

## The other dumps

**Ours is the good one.** The rest:

**The "FA" copy.** Somebody replaced Sega's name with their own, and the sign ends in green:

![the sign of the copy](imagenes/copia_better_rotulo.png)

![its menu](imagenes/copia_better_menu.png)

**The one that looks like Sega's and is not.** It says SEGA, but its sign also ends in green. We deduce that somebody put the name back on top of the "FA" copy and forgot the colours. Above, the original; below, the copy:

![the original](imagenes/original_rotulo.png)

![the copy](imagenes/copia_jp_rotulo.png)

![its menu](imagenes/copia_jp_menu.png)

**The one with the broken bend.** One byte changed in the first course sends the last bend of the first stage wild. The disks and two Italian tapes carry it too:

![the broken bend](imagenes/copia_a_despues.png)

**Wave's translation**, into Spanish. In the ending at night it says "FIN JUEPO" instead of "FIN JUEGO":

![its menu](imagenes/copia_wave_menu.png)

![its signs](imagenes/copia_wave_letreros.png)
