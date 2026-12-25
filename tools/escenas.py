#!/usr/bin/env python3
"""Los GIF de partida: el cartucho juega con las teclas de tools/partidas y cada imagen la dibuja tools/pinta.py desde la ROM; la VRAM del
cartucho solo se compara, cada vez que el bucle principal esta quieto, y si algo no coincide, falla. escenas.py [nombre...]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import espejo  # noqa: E402
import jugador  # noqa: E402
import vdp  # noqa: E402
from maquina import ESTADO, ETAPA, FASES, JUGADOR, LINEA, RECORRIDO, TIEMPO, TRAMO, imagen  # noqa: E402
from PIL import Image  # noqa: E402,F401

SALE = "work/web"
AQUI = os.path.dirname(os.path.abspath(__file__))
CADA = 3                                                               # 20 imagenes por segundo


class Trozo:
    """Empieza cuando `desde(r)` y dura `cuadros`, o hasta que `hasta(r)`. antes: cuadros de margen (se guarda una cola)."""

    def __init__(self, nombre, desde, cuadros, hasta=None, antes=0, cada=CADA):
        self.nombre, self.desde, self.quedan, self.hasta, self.antes, self.cada = nombre, desde, cuadros, hasta, antes, cada
        self.g, self.vivo, self.n, self.i = vdp.Gif(), False, 0, 0

    def cuadro(self, i, r, dibuja, cola):
        if self.quedan <= 0:
            return
        if not self.vivo:
            if not self.desde(r):
                return
            self.vivo, self.i = True, i
            for _, im in cola[-(self.antes // CADA):] if self.antes else []:
                self.g.pon(im, CADA)
        if self.n % self.cada == 0:
            self.g.pon(dibuja(), self.cada)
        self.n += 1
        self.quedan -= 1
        if self.hasta and self.hasta(r):
            self.quedan = 0

    def guarda(self):
        assert self.vivo, self.nombre
        self.g.guarda(os.path.join(SALE, self.nombre + ".gif"))
        print("%s.gif: desde el cuadro %d, %d imagenes, %.1f s, %d KB" % (self.nombre, self.i, len(self.g), self.n / 60, os.path.getsize(os.path.join(SALE, self.nombre + ".gif")) // 1024), flush=True)


COTEJOS = [0]


def rueda(pasos, m, trozos):
    r = m.mem.__getitem__
    cola, hechos = [], 0
    for i, _ in enumerate(pasos):
        hecho = [None]
        if m.quieta():
            d = m.distintos()
            assert not d, ("cuadro %d" % i, ["%04X" % x for x in d[:8]])
            COTEJOS[0] += 1

        def dibuja():
            if hecho[0] is None:
                hecho[0] = imagen(m.dibujo())
            return hecho[0]
        if any(t.antes and not t.vivo for t in trozos) and i % CADA == 0:
            cola = (cola + [(i, dibuja())])[-60:]
        for t in trozos:
            t.cuadro(i, r, dibuja, cola)
        hechos += hecho[0] is not None
        if all(t.quedan <= 0 for t in trozos):
            break
    for t in trozos:
        t.guarda()
    return hechos


def partida(nombre):
    m = espejo.Espejo()
    m.enciende()
    return jugador.repite(m, jugador.lee(os.path.join(AQUI, "partidas", nombre + ".txt"))), m


def en(etapa, linea=40):
    """Entrando en la primera curva de esa etapa."""
    return lambda r: r(ESTADO) & 0x7F == 3 and r(ETAPA) == etapa and r(TRAMO) in (0x11, 0x13, 0x19) and r(LINEA) >= linea and r(RECORRIDO) == 0


def nivel_1():
    """El primer recorrido: lo que sale en cada etapa."""
    pasos, m = partida("nivel_1")
    paso = lambda e: (lambda r: r(ETAPA) == e and r(RECORRIDO) == 0)                                   # noqa: E731
    return rueda(pasos, m, [
        Trozo("salida", lambda r: r(FASES) == 4, 480),
        Trozo("etapa_1_circuito", en(1), 600), Trozo("control_de_la_1_a_la_2", paso(2), 420, antes=90),
        Trozo("etapa_2_playa", en(2), 600), Trozo("control_de_la_2_a_la_3", paso(3), 420, antes=90),
        Trozo("etapa_3_valle", en(3), 600), Trozo("control_de_la_3_a_la_4", paso(4), 420, antes=90),
        Trozo("etapa_4_ciudad", en(4), 600), Trozo("control_de_la_4_a_la_5", paso(5), 420, antes=90),
        Trozo("etapa_5_final", en(5), 600), Trozo("meta", lambda r: r(ESTADO) & 0x7F == 4, 1300, lambda r: r(ESTADO) & 0x7F == 3, antes=90, cada=4)])


def luna():
    """La etapa 4 del octavo recorrido, jugado entero el nivel 2."""
    pasos, m = partida("nivel_2")
    return rueda(pasos, m, [Trozo("luna_llena", lambda r: r(RECORRIDO) == 7 and r(ETAPA) == 4 and r(TRAMO) in (0x11, 0x13, 0x19) and r(LINEA) >= 60, 480)])


def derrape():
    pasos, m = partida("derrape")
    return rueda(pasos, m, [Trozo("derrape", lambda r: r(0xE040), 150, antes=60)])


def recto():
    """Con gas y sin tocar nada mas: sale de la pista, da botes y acaba chocando."""
    m = espejo.Espejo()
    m.enciende()

    def pasos():
        m.empieza()
        m.pulsa("espacio")
        while True:
            m.vueltas(1)
            yield 0
    return rueda(pasos(), m, [Trozo("tierra", lambda r: r(0xE049) >= 154, 240, antes=60), Trozo("choque", lambda r: r(JUGADOR) & 0x7F == 0x1F, 200, antes=60)])


def parado():
    """Sin tocar nada: se acaba el tiempo."""
    m = espejo.Espejo()
    m.enciende()

    def pasos():
        m.empieza()
        while True:
            m.vueltas(1)
            yield 0
    return rueda(pasos(), m, [Trozo("fin_de_la_partida", lambda r: r(TIEMPO) == 4, 480), Trozo("fin_vuelta_al_rotulo", lambda r: r(ESTADO) & 0x7F == 0 and r(TIEMPO) == 0, 136, lambda r: r(ESTADO) & 0x7F == 1)])


def noche():
    """Llega a la etapa 4 y suelta el gas: el final de noche."""
    m = espejo.Espejo()
    m.enciende()
    nivel, teclas = jugador.lee(os.path.join(AQUI, "partidas", "nivel_1.txt"))

    def pasos():
        m.empieza(nivel)
        for n, v in teclas:
            for _ in range(n):
                suelta = m.mem[ETAPA] == 4
                m.pulsa_bits(0 if suelta else v)
                m.vueltas(1)
                yield 0
                if suelta:
                    break
            if m.mem[ETAPA] == 4:
                break
        m.pulsa()
        while True:
            m.vueltas(1)
            yield 0
    return rueda(pasos(), m, [Trozo("fin_de_noche", lambda r: r(ETAPA) == 4 and r(TIEMPO) == 2, 420)])


def arranque():
    m = espejo.Espejo()
    return rueda(espejo.solo(m, 3000), m, [Trozo("rotulo_sega", lambda r: r(ESTADO) == 0x80, 136, lambda r: r(ESTADO) & 0x7F == 1, cada=1)])


def muestras():
    n = 0
    for nivel in (1, 2, 3):
        m = espejo.Espejo()
        m.enciende()

        def pasos():
            m.menu()
            m.vueltas(4)
            m.elige(nivel)
            while True:
                m.vueltas(1)
                yield 0
        n += rueda(pasos(), m, [Trozo("muestra_nivel_%d" % nivel, lambda r: r(ESTADO) == 0x82 and r(FASES) == 0, 900, lambda r: r(ESTADO) & 0x7F != 2, cada=4)])
    return n


TODAS = [arranque, recto, derrape, parado, muestras, nivel_1, noche, luna]

if __name__ == "__main__":
    os.makedirs(SALE, exist_ok=True)
    n = 0
    for f in TODAS:
        if len(sys.argv) < 2 or f.__name__ in sys.argv[1:]:
            n += f()
    print(n, "imagenes dibujadas desde la ROM;", COTEJOS[0], "cotejos con la VRAM del cartucho, ninguno distinto")
