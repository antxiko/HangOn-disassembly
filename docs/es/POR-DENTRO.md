# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `hangon.rom` (32.768 bytes, sha1 `26fc48ddaca0fedc90fc151d4ecd5ca6d1ccc77b`):

    make comprueba    # el sha256 del volcado
    make              # el listado, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS de MSX)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 32.768 |
| de ellos, código | 12.086 |
| y datos, con nombre | 20.682 |
| bytes sin identificar | 0 |
| instrucciones | 5.913 |
| instrucciones comentadas | 2.885 (48,8 %) |
| rutinas y etiquetas | 643 |

En las tres partidas, la memoria de vídeo entera, pintada por nosotros desde la ROM, es igual que la del cartucho **cada vez que la carretera está acabada de pintar**. A medias no se compara. Todo está medido en nuestro emulador, no en un MSX.

## Los otros volcados

**El nuestro es el bueno.** Los demás:

**La copia «FA».** Alguien cambió el nombre de Sega por el suyo, y el rótulo acaba en verde:

![el rótulo de la copia](../imagenes/copia_better_rotulo.png)

![su menú](../imagenes/copia_better_menu.png)

**La que parece de Sega y no lo es.** Dice SEGA, pero el rótulo también acaba en verde. Deducimos que alguien repuso el nombre sobre la copia «FA» y se dejó los colores. Arriba, el original; debajo, ella:

![el original](../imagenes/original_rotulo.png)

![la copia](../imagenes/copia_jp_rotulo.png)

![su menú](../imagenes/copia_jp_menu.png)

**La de la curva rota.** Un byte cambiado en el primer recorrido vuelve loca la última curva de la primera etapa. La llevan también los disquetes y dos cintas italianas:

![la curva rota](../imagenes/copia_a_despues.png)

**La traducción de Wave**, al castellano. En el final de noche dice «FIN JUEPO»:

![su menú](../imagenes/copia_wave_menu.png)

![sus letreros](../imagenes/copia_wave_letreros.png)
