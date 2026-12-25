#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Hang-On'
EDITOR = 'Sega'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/HangOn-disassembly'
SHA1 = '26fc48ddaca0fedc90fc151d4ecd5ca6d1ccc77b'
TAM = 32768
CODIGO = 12086
DATOS = 20682
RUTINAS = 643
INSTRUCCIONES = 5913
COMENTARIOS = 2885


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Hang-On</em> es un juego de Sega de 1985, publicado por Pony Canyon en 1986, para MSX. Todos los derechos sobre el '
       'juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la '
       'imagen del original no se distribuye.',
 'en': '<em>Hang-On</em> is a 1985 Sega (published by Pony Canyon in 1986) game for the MSX. All rights in the game remain with '
       'their holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Hang-On - desensamblado comentado',
        'claim': 'Una moto roja, cinco etapas y el reloj en contra. Aqu&iacute; est&aacute;n <b>los ocho recorridos en '
                 'planta</b>, c&oacute;mo se pinta la carretera paso a paso y cada n&uacute;mero de la moto. Y sus secretos: '
                 '<b>una luna que crece y al final sonr&iacute;e</b>, una voz de la m&uacute;sica <b>que nadie ha '
                 'o&iacute;do</b> y tres niveles que no son lo que su autor escribi&oacute;.',
        'ficha': ['&copy; <b>Sega 1985</b>', 'publicado por <b>Pony Canyon</b>', '<b>32 KB</b>', 'Volcado <b>26fc48dd...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'Hang-On - commented disassembly',
        'claim': 'A red motorbike, five stages and the clock against you. Here are <b>the eight courses in plan</b>, how the '
                 'road is painted step by step and every number of the bike. And its secrets: <b>a moon that grows and finally '
                 'smiles</b>, a voice of the music <b>nobody has ever heard</b> and three levels that are not what their author '
                 'wrote.',
        'ficha': ['&copy; <b>Sega 1985</b>', 'published by <b>Pony Canyon</b>', '<b>32 KB</b>', 'Dump <b>26fc48dd...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the controls, the clock and the points',
   'los controles, el reloj y los puntos'),
  ('THE-BIKE.html',
   'LA-MOTO.html',
   'The bike',
   'La moto',
   'gears, corners, skids and crashes, with their numbers',
   'marchas, curvas, derrapes y choques, con sus n&uacute;meros'),
  ('THE-STAGES.html',
   'LAS-ETAPAS.html',
   'The stages',
   'Las etapas',
   'five landscapes, five layouts and eight courses',
   'cinco paisajes, cinco trazados y ocho recorridos'),
  ('THE-ROAD.html',
   'LA-CARRETERA.html',
   'The road',
   'La carretera',
   'how it is painted, step by step',
   'c&oacute;mo se pinta, paso a paso'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the bikes, the objects and the letters',
   'las motos, los objetos y las letras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'four tunes, one with its lost voice, and the engine',
   'cuatro m&uacute;sicas, una con su voz perdida, y el motor'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all of them', 'todos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the moon, the levels and the leftovers',
   'la luna, los niveles y los restos')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures and the other dumps',
   'las cifras y los otros volcados')]]

VIEJAS = {}

LOGOTIPO = 'menu.png'
