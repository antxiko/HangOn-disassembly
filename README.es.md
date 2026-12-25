# Hang-On - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Hang-On** (Sega / Pony Canyon, 1986) para MSX, un cartucho de 32 KB.

- **100 %** del binario explicado: 12.086 bytes de código y 20.682 de datos con nombre; ni un byte sin asignar.
- **48,8 %** de las instrucciones comentadas, 643 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las cinco etapas, los cinco trazados y los ocho recorridos en planta: [LAS ETAPAS](docs/es/LAS-ETAPAS.md).
- Cómo se pinta una carretera en un MSX, paso a paso: [LA CARRETERA](docs/es/LA-CARRETERA.md). La luna que sonríe y la voz perdida: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/HangOn-disassembly/es/>
(en inglés: <https://antxiko.github.io/HangOn-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `hangon.rom` (sha1 `26fc48dd...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
