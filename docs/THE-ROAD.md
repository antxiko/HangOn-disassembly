# The road

The MSX does not know how to draw a road. This is how the game does it.

**1. A canvas.** In the lower half of the screen, each cell holds a different character. That way it can be painted dot by dot.

**2. Only the edges are painted.** The tarmac and the grass are painted once, at the start of the stage (`colorea_carretera`, 0x5D3F); the edges, all the time (`pinta_bordes`, 0x5A19).

![the edges on a straight](imagenes/bordes_en_recta.png)

**3. The straight** is 80 numbers per side: where the edge falls on each line.

**4. The bend** is another strip of 80 numbers, which is added. There are three, already worked out in the cartridge, from gentle to sharp:

![the three bends](imagenes/carretera_las_tres_curvas.png)

**5. Entering a bend** means letting that strip slide down from the horizon, line by line (`tramo_entra`, 0x60C9):

![entering a bend](imagenes/carretera_entrando_en_curva.png)

**6. The movement** is in the red and white stripes, four drawings that take turns:

![the stripes](imagenes/rayas.gif)

**7. The road does not move sideways: the bike does.** What moves in the bends is the horizon.

## It goes in fits and starts

The bikes, the counters and the sound run at 60 frames a second. The road, with whatever is left: some **seven times a second** with the track empty and **three or four** with traffic.

And it advances **once per painting**, while the clock never stops. So with traffic, at the same speed, **you cover half the distance**.

*We have measured this only on our emulator.*
