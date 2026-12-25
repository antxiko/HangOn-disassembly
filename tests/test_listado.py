"""Lo que se comprueba leyendo la ROM y el listado, sin ejecutar el juego. Sin numpy ni PIL."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partituras as P  # noqa: E402
from formatos import B, ROM, W, b  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


NOCHE = dict(zip(range(0x7E, 0x90), "4-ACEGHIMNORSTVYth"))
DIA = {0x21: " ", 0x20: " ", 0x5B: "(C)", 0x5C: "S", 0x5D: "E", 0x5E: "G", 0x5F: "A", 0x69: "s", 0x6A: "t", 0x6B: "n", 0x6C: "d", 0x6D: "r", 0x6F: ".", 0x70: "-", 0x71: "!"}


def texto(a, n=None, noche=False):
    """Las letras del cartucho; con n vacio, hasta un cero."""
    if n is None:
        n = ROM.index(0, a - 0x4000) - a + 0x4000
    return "".join(NOCHE.get(c) or DIA.get(c) or chr(c) if noche else DIA.get(c) or chr(c) for c in B(a, n))


class Listado(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.asm = lee("src", "hangon.asm")
        cls.notas = lee("src", "hangon.notes")
        cls.traza = json.loads(lee("work", "hangon.trace.json"))
        cls.ins = {}
        for ln in cls.asm.splitlines():
            m = re.match(r"\t(?!def)([^;]*);([0-9a-f]{4})\b(.*)", ln)
            if m:
                cls.ins[int(m.group(2), 16)] = (m.group(1).strip(), m.group(3).strip())

    def test_rom(self):
        self.assertEqual(hashlib.sha256(ROM).hexdigest(), "b6f690d7a5c3dd4e7075d9128480d93161e563b037cdc02123851fca550897ac")

    def test_cobertura(self):
        cod = sum(z - a for k, a, z in self.traza["blocks"] if k == "c")
        self.assertEqual((cod, 0x8000 - cod), (12086, 20682))
        self.assertEqual(len(self.ins), 5913)
        self.assertGreater(sum(";" in c for _, c in self.ins.values()) / len(self.ins), 0.48)

    def test_datos_sin_huecos_ni_pisados(self):
        v = [0] * 0x8000
        rangos = [(a, z) for k, a, z in self.traza["blocks"] if k == "c"] + [(int(a, 16), int(z, 16)) for a, z in re.findall(r"^D 0x(\w+) 0x(\w+)", self.notas, re.M)]
        for a, z in rangos:
            for i in range(a, z):
                v[i - 0x4000] += 1
        self.assertEqual([hex(i + 0x4000) for i, n in enumerate(v) if n != 1], [])

    def test_quien_firma(self):
        self.assertEqual(texto(0x4919, 27), "PUSH SPACE KEYLEVELHI-SCORE")
        self.assertEqual(texto(0x4934, 25), "ORIGINAL GAME (C) SEGA 1985")
        self.assertEqual(texto(0x494D, 29), "REPROGRAMMED GAME (C) SEGA 1985")
        for x in (b"PONY", b"CANYON", b"YAMAHA", b"HONDA"):
            self.assertNotIn(x, ROM)

    def test_letreros(self):
        t = [texto(W(0x8CB0 + 4 * i), noche=i in (7, 11)) for i in range(12)]
        self.assertEqual(t[:3], ["GAME OVER", "CONGRATULATIONS!", "CHALLENGE THE NEXT COURSE"])
        self.assertEqual(t[4:9], ["1st STAGE -CIRCUIT-", "2nd STAGE -SEASIDE-", "3rd STAGE -MONUMENT VALLEY-", "4th STAGE -CITY NIGHT-", "LAST STAGE -CIRCUIT-"])
        self.assertEqual(t[11], "GAME OVER")
        self.assertFalse((t[3] + t[9] + t[10]).strip())

    def test_recorridos(self):
        """Ocho recorridos de cinco etapas que solo barajan cinco trazados; el 7 y el 8 son iguales."""
        r = [B(0xAA45 + 92 * i, 92) for i in range(8)]
        e = [[x for x in c.split(b"\x74\x01\x01\xc8")[:-1]] for c in r]
        d = {x for c in e for x in c}
        self.assertEqual((len(d), {len(c) for c in e}, {len(set(c)) for c in e}), (5, {5}, {5}))
        self.assertEqual([(i, j) for i in range(8) for j in range(i) if r[i] == r[j]], [(7, 6)])
        self.assertEqual(sorted(W(0xAA15 + 2 * i) for i in range(8)), [0xAA45 + 92 * i for i in range(8)])
        for n in (1, 2):
            self.assertEqual(sorted(W(0xAA15 + 16 * n + 2 * i) for i in range(8)), sorted(W(0xAA15 + 2 * i) for i in range(8)))
        self.assertNotIn(0xFF, B(0xAA45, 736))                         # la orden de volver al principio no se usa

    def test_el_nivel_solo_cambia_el_orden(self):
        """Quien nombra 0xE00E: el menu, la muestra, el puntero del recorrido y el cambio de nivel."""
        self.assertEqual([hex(a) for a, (t, _) in sorted(self.ins.items()) if "0e00eh" in t], ["0x4847", "0x48c5", "0x48e2", "0x5856", "0x6ee8", "0x8c31", "0x8c47"])

    def test_curvas_que_faltan(self):
        """Tramos que apuntan a codigo en vez de a una tabla; ningun recorrido los usa."""
        cod = {a for k, x, y in self.traza["blocks"] if k == "c" for a in range(x, y)}
        self.assertTrue({W(0x6164), W(0x6219), W(0x6298) + 2} <= cod)
        usa, a = set(), 0xAA45
        while a < 0xAD25:
            usa.add(b(a))
            a += 2 if b(a) < 0x0E or b(a) >= 0x60 else 1
        self.assertEqual(sorted(usa), [0x01, 0x05, 0x07, 0x0D, 0x11, 0x13, 0x19, 0x31, 0x33, 0x39, 0x45, 0x50, 0x51, 0x60, 0x62, 0x64, 0x67, 0x6B, 0x6D, 0x73, 0x74])

    def test_premios(self):
        self.assertEqual([10 * int(B(0x70AD + 3 * i, 3)[::-1].hex()) for i in range(6)], [10, 20, 30, 40, 50, 1000])

    def test_aceleracion(self):
        """Cada marcha gana hasta su tope, y desde donde conviene cambiar."""
        g = lambda k, v: b(0x5533 + 90 * (2 - k) + v)                  # noqa: E731
        self.assertEqual([next(v for v in range(300) if g(k + 1, v) > g(k, v)) for k in (0, 1)], [95, 185])

    def test_ranura(self):
        self.assertEqual(B(0x4137, 2), bytes([0xE6, 0xC0]))

    def test_partituras_sin_huecos(self):
        v = set()
        for a in (0x96E4, 0x9535, 0x9608):
            for i, z, _ in P.trozos(a, True):
                v |= set(range(i, z))
        self.assertEqual(v, set(range(0x9535, 0x976F)))

    def test_sin_uso(self):
        """Ninguna instruccion ni ninguna palabra de la ROM apunta a la tercera voz de la musica ni a los demas restos."""
        for a, z in ((0x9608, 0x9609), (0x8483, 0x84E3), (0x4F23, 0x4F28), (0x91A9, 0x91AD), (0x8DCA, 0x8DCD)):
            n = [hex(d) for d, (t, _) in self.ins.items() for x in re.findall(r"0([0-9a-f]{4})h", t) if a <= int(x, 16) < z and not a <= d < z]
            self.assertEqual(n, [], hex(a))
        self.assertEqual([hex(i + 0x4000) for i in range(0x7FFE) if ROM[i] | ROM[i + 1] << 8 == 0x9608 and not any(a <= i + 0x4000 < a + 3 for a in self.ins)], ["0x9615"])      # su propia repeticion
        self.assertEqual(B(0x8483, 32), B(0x74D2, 32))                 # un trozo de las nubes

    def test_variables_sin_lector(self):
        for v in ("0e02eh", "0e02fh", "0e030h"):
            self.assertEqual([t for t, _ in self.ins.values() if v in t], ["ld (%s),a" % v])

    def test_las_nubes_solo_en_la_meta(self):
        self.assertEqual([hex(a) for a, (t, _) in sorted(self.ins.items()) if t == "call corre_nubes"], ["0x4269"])

    def test_no_quedan_nombres_de_otros(self):
        for f in ("src/hangon.notes", "Makefile", "work/INFORME-WEB.md", "tools/escenas.py", "tools/pinta.py", "tools/maquina.py", "tools/maquina.c", "tools/formatos.py", "tools/sonidos.py",
                  "tools/imagenes.py", "tools/jugador.py", "tools/espejo.py", "tools/partituras.py"):
            t = lee(*f.split("/")).lower()
            for x in ("hal lab", "butamaru", "nodriza", "golf", "conso" + "la", "conso" + "le") + (() if "INFORME" in f else ("kendo", "zaxxon", "zoom")):
                self.assertFalse(x in t, (x, f))


if __name__ == "__main__":
    unittest.main()
