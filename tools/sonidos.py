#!/usr/bin/env python3
"""Las musicas y los ruidos, sacados ejecutando el motor de sonido del cartucho (0x8DCD), sesenta veces por segundo. Lo que escribe en el
PSG va a tools/psg_sintesis.py.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from bios import Msx  # noqa: E402

CALLA = [(8, 0), (9, 0), (10, 0)]
VOZ1, VOZ2, VOZ3 = 0xE30F, 0xE32F, 0xE34F
MELODIAS = [("musica_rotulo_y_meta", 0x88), ("musica_menu", 0x8D), ("musica_fin", 0x89), ("fx_pitido_de_puntos", 0x8C)]
EFECTOS = [("fx_cruce_con_un_rival", 0x8E2D), ("fx_bote_en_la_tierra", 0x8E4A), ("fx_derrape", 0x8E58), ("fx_control", 0x8E8F), ("fx_choque", 0x8EA4)]


class Motor(Msx):
    def __init__(self, sin_motor=True):
        rom = bytearray(F.ROM)
        if sin_motor:
            rom[0x909E - 0x4000] = 0xC9                                # el ruido del motor, quitado
        super().__init__(bytes(rom), 0x4000)
        self.escr = []

    def _bios(self):
        if self.pc == 0x0093:
            self.escr.append((self.a & 15, self.e))
        super()._bios()

    def pw(self, a, v):
        self.mem[a], self.mem[a + 1] = v & 255, v >> 8

    def cuadro(self):
        self.escr = []
        self.llama(0x8DCD)
        return self.escr

    def empieza(self):
        """Lo que hace 0x7295 al empezar la partida."""
        self.llama(0x8EEC)
        self.mem[0xE300] = 0x81
        self.pw(0xE301, 0x8E66)


def bucle(m, zonas, acaba=None, tope=30000):
    """(cuadros, cuadro al que vuelve o None)."""
    out, vistos = [], {}
    while True:
        out.append(m.cuadro())
        if acaba and acaba(m.mem):
            return out + [CALLA], None
        e = b"".join(bytes(m.mem[a:a + 32]) for a in zonas)
        if e in vistos:
            return out, vistos[e]
        vistos[e] = len(out)
        assert len(out) < tope


def melodia(n):
    m = Motor()
    m.mem[0xE300] = n
    return bucle(m, (VOZ1, VOZ2, VOZ3), lambda r: not any(r[a] & 0x80 for a in (VOZ1, VOZ2, VOZ3)))


def partida(con_la_perdida=False):
    m = Motor()
    m.empieza()
    m.cuadro()
    if con_la_perdida:                                                 # la voz de 0x9608, en el canal que ocupa el motor
        m.mem[VOZ2], m.mem[VOZ2 + 7], m.mem[VOZ2 + 8] = 8, 9, 15
        m.pw(VOZ2 + 3, 0x9608)
        m.mem[VOZ2 + 10], m.mem[VOZ2 + 11] = 1, 0
    return bucle(m, (VOZ1, VOZ3) + ((VOZ2,) if con_la_perdida else ()))


def motor():
    """El motor solo: del ralenti a la nota mas alta y vuelta, una nota cada seis cuadros."""
    m = Motor(False)
    m.empieza()
    m.cuadro()
    m.pw(VOZ1 + 3, 0x9445)
    m.pw(VOZ3 + 3, 0x9445)
    for a in (VOZ1, VOZ3):
        m.pw(a + 15, 0)
    o = []
    for n in list(range(64)) + [63] * 20 + list(range(63, -1, -1)):
        m.mem[0xE23B] = n
        for _ in range(6):
            o.append([x for x in m.cuadro() if x[0] in (4, 5, 10)])
    return o + [CALLA], None


def efecto(d):
    m = Motor()
    m.empieza()
    m.cuadro()
    for a in (VOZ1, VOZ2, VOZ3):
        m.pw(a + 3, 0x9445)
        m.pw(a + 15, 0)
    m.pw(0xE301, d)
    o = [m.cuadro()]
    if d == 0x8E2D:                                                    # se queda sonando hasta que el rival sale de la franja (0x8E3C)
        o += [m.cuadro() for _ in range(60)]
        m.pw(0xE301, 0x8E3C)
        o.append(m.cuadro())
    while m.mem[0xE31D]:
        o.append(m.cuadro())
        assert len(o) < 2000
    return o + [CALLA], None


def piezas():
    for n, d in MELODIAS:
        yield (n, melodia(d))
    yield ("musica_partida", partida())
    yield ("musica_partida_con_la_voz_perdida", partida(True))
    yield ("fx_motor", motor())
    for n, d in EFECTOS:
        yield (n, efecto(d))


def mp3s(carpeta):
    import psg_sintesis as ps
    os.makedirs(carpeta, exist_ok=True)
    for n, (c, vuelta) in piezas():
        assert not ps.sonido_mudo(c), n
        print("%-36s %5d cuadros, %5.1f s%s" % (n, len(c), len(c) / 60, "" if vuelta is None else ", vuelve al %d (%.1f s de bucle)" % (vuelta, (len(c) - vuelta) / 60)), flush=True)
        c, k = ps.desarrolla(c, vuelta)
        ps.a_mp3(ps.sintetiza(c + [[]] * (0 if k else 12), 60, {7: 0xB8}), os.path.join(carpeta, n + ".mp3"), k)


if __name__ == "__main__":
    mp3s(sys.argv[1] if len(sys.argv) > 1 else "work/web")
