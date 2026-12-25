# Secrets and bugs

## The smiling moon

![the moon](imagenes/lunas.png)

In the night stage, the moon grows with each course (`DATA_lunas`, 0x847B). In the first there is none. In the eighth it is full, and **it has a face**:

![the full moon](imagenes/luna_llena.gif)

![the night of the eighth course](imagenes/etapa_4_recorrido_8_luna_llena.png)

## The voice nobody has heard

It is in [THE SOUND](THE-SOUND.html), and you can hear it there.

## The levels are not the ones he wrote

The cartridge has an order of courses written for each level. When it goes to look it up, the program **moves on half as far as it should** (at 0x6EE8): it counts entries where it should count bytes.

| Level | As written | As raced |
|---|---|---|
| 1 | 1 2 3 4 5 6 7 8 | 1 2 3 4 5 6 7 8 |
| 2 | 4 5 6 7 8 2 1 3 | 5 6 7 8 **4 5 6 7** |
| 3 | 6 7 8 2 1 3 4 5 | 4 5 6 7 8 2 1 3 |

Level 2 repeats courses, level 3 runs what was meant for 2, and **the list for level 3 has never been read**.

## Arriving with no time

With the clock at zero the game does not end until the bike **stops**. If you reach the GO! on what momentum is left, you go on.

## The clouds

![the clouds](imagenes/nubes.png)

They only appear at the goal. During the race the sky is empty; and the horizon does not show up until the first bend.

## More bugs

- Go past **9,999,990 points** and the counter returns to zero.
- The gentlest bends are provided for and **their table is missing**: the program would read something else. No course uses them.
- On an MSX whose cartridge slot is expanded, the game looks wrongly for its subslot. Read in the program, not tried.

*We checked the full counter and the arrival with no time by changing the memory.*
