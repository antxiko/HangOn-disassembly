#!/usr/bin/env python3
"""El cartucho ejecutado: un MSX1 (tools/maquina.c, compilado y manejado con ctypes) con la BIOS de un ordenador japones de verdad, 32 KB
que no se distribuyen (variable MSX_BIOS, o la de la carpeta de abajo).

    m = Maquina(); m.enciende(); m.empieza(nivel=1)
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
with open(FUENTE, "rb") as _f:                                         # una por version: puede haber otra en marcha
    DLL = os.path.join(RAIZ, "work", "maquina_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
JAPONESA = "FERPECT/FERPECT MSX1/MSX MSX - Firmware/National Matsushita CF-3300 MSX BIOS + BASIC v1.0 (1984)(Matsushita Electric Industrial)(JP)[MSX1.rom].rom"
CICLOS_CUADRO = 228 * 262
TECLAS = {"1": (0, 1), "2": (0, 2), "e": (3, 2), "f": (3, 3), "s": (5, 0), "x": (5, 5), "ctrl": (6, 1), "graph": (6, 2), "tab": (7, 3), "stop": (7, 4),
          "espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7)}
MANDO = ("arriba", "abajo", "izquierda", "derecha", "boton1", "boton2")
BITS = {"arriba": 1, "abajo": 2, "izquierda": 4, "derecha": 8, "graph": 16, "espacio": 32}     # los de 0xE002: graph frena y espacio acelera

CUADRO = 0x42A7                                                        # la vuelta de la interrupcion: ya se ha movido y pintado todo lo suyo
ESPERA = range(0x42B0, 0x42B6)                                         # el bucle principal, esperando a la interrupcion
ESTADO, ETAPA, RECORRIDO, NIVEL, TIEMPO, PUNTOS, RECORD = 0xE013, 0xE015, 0xE029, 0xE00E, 0xE04C, 0xE010, 0xE00A
VEL, LADO, MARCHA, TRAMO, LINEA, CLASE, FASES = 0xE046, 0xE049, 0xE22F, 0xE031, 0xE035, 0xE231, 0xE060
JUGADOR, RIVALES, BORDE = 0xE220, 0xE240, 0xE2A0                       # fichas de 32 bytes: 1, 3 y 2


def bios():
    # bajo make, "~" puede ser otra carpeta: se busca tambien tres por encima del proyecto
    for r in (os.environ.get("MSX_BIOS"), os.path.join(os.path.expanduser("~/Documents"), JAPONESA), os.path.join(RAIZ, "..", "..", "..", JAPONESA)):
        if r and os.path.exists(r):
            with open(r, "rb") as f:
                return f.read()[:0x8000]
    return None


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r i".split()]
    hl = property(lambda s: s.h << 8 | s.l)
    de = property(lambda s: s.d << 8 | s.e)
    bc = property(lambda s: s.b << 8 | s.c)


class Maquina:
    def __init__(self, rom=None):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O3", "-march=native", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)                                      # una maquina por proceso
        v = self._v = lambda n, t: t.in_dll(d, n)                      # noqa: E731
        self.mem, self.vram, self.vr = v("ram", ct.c_uint8 * 65536), v("vram", ct.c_uint8 * 16384), v("vr", ct.c_uint8 * 8)
        self.teclas, self.z, self.psg = v("teclas", ct.c_uint8 * 16), v("z", Z), v("psg", ct.c_uint8 * 16)
        self.visto, self.leido = v("visto", ct.c_uint8 * 65536), v("leido_de", ct.c_uint8 * 65536)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._para, self._parado = v("para", ct.c_uint8 * 65536), v("parado", ct.c_int)
        self._veces, self._libre = v("veces", ct.c_int), v("libre", ct.c_int64)
        self.palanca = v("palanca", ct.c_uint8)
        b = bios()
        assert b, "hace falta la ROM de una BIOS japonesa de MSX1 (variable MSX_BIOS)"
        ct.memmove(v("bios", ct.c_uint8 * 0x8000), b, 0x8000)
        self.cartucho = v("cartucho", ct.c_uint8 * 0x8000)
        ct.memmove(self.cartucho, (rom or F.ROM)[:0x8000], 0x8000)
        d.prepara()
        self.palanca.value = 0x3F

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)
    libre = property(lambda s: s._libre.value)                         # ciclos que ha tenido el bucle principal

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def pw(self, a, v):
        self.mem[a], self.mem[a + 1] = v & 255, v >> 8 & 255

    def cuadros(self, n):
        self.d.corre(n)

    def hasta(self, *dirs, tope=20000):
        """Corre hasta que toque ejecutar una de esas direcciones (si ya esta en ella, hasta la proxima vez) y devuelve cual, o None."""
        for n in dirs:
            self._para[n] = 1
        self.d.corre(tope)
        for n in dirs:
            self._para[n] = 0
        return self._parado.value if self._parado.value >= 0 else None

    def vueltas(self, n, *finales, cual=CUADRO):
        """n cuadros seguidos, sin parar en medio. Devuelve CUADRO, o la de `finales` por la que haya pasado."""
        self._veces.value = n
        self._para[cual] = 2
        for d in finales:
            self._para[d] = 1
        self.d.corre(20 * n + 200)
        self._para[cual] = 0
        for d in finales:
            self._para[d] = 0
        return self._parado.value if self._parado.value >= 0 else None

    # ------------------------------------------------------------ el teclado y el mando
    def pulsa(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        for i in range(16):
            self.teclas[i] = 0xFF
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF

    def pulsa_bits(self, v):
        """Lo mismo, con los bits de 0xE002."""
        self.pulsa(*(k for k, n in BITS.items() if v & n))

    def mando(self, *que):
        """El mando del puerto 1."""
        self.palanca.value = 0x3F & ~sum(1 << MANDO.index(q) for q in que)

    # ------------------------------------------------------------ arrancar
    def enciende(self):
        """Hasta el rotulo de Sega."""
        assert self.hasta(F.W(0x4002)) is not None                     # la BIOS encuentra el cartucho y salta a INIT
        ct.memset(self.leido, 0, 65536)                                # el arranque del MSX lee toda la memoria: no cuenta
        ct.memset(self.visto, 0, 65536)
        self._ns.value = 0
        assert self.hasta(0x4460) is not None

    def menu(self):
        """Al menu, dejando pasar el rotulo."""
        assert self.hasta(0x4872) is not None

    def elige(self, nivel):
        """El nivel en el menu. Tras un cambio hay que llevar 24 cuadros apretando para que haga caso otra vez (0x48BE)."""
        for n in range(1, nivel):
            self.pulsa("abajo")
            self.vueltas(3)
            while self.mem[NIVEL] & 3 != n:
                self.vueltas(1)
            self.pulsa()
            self.vueltas(30)

    def empieza(self, nivel=1, espera=0):
        """Del rotulo al primer semaforo, eligiendo el nivel en el menu."""
        self.menu()
        self.vueltas(4 + espera)
        self.elige(nivel)
        self.pulsa("espacio")
        assert self.hasta(0x4C0A) is not None
        self.pulsa()
        assert self.hasta(0x4BEC) is not None
        self.vueltas(1)

    def quieta(self):
        """El bucle principal ha acabado lo suyo: lo interrumpido es la espera."""
        return self.w(self.z.sp) in ESPERA

    @property
    def vel(self):
        return self.w(VEL)

    def guarda(self):
        """Todo lo que cambia, para volver a este punto."""
        b = (ct.c_uint8 * self.d.estado(None, 1))()
        self.d.estado(b, 1)
        return b

    def guarda_corto(self):
        b = (ct.c_uint8 * self.d.estado_corto(None, 1))()
        self.d.estado_corto(b, 1)
        return b

    def recupera_corto(self, e):
        self.d.estado_corto(e, 0)

    def recupera(self, e):
        self.d.estado(e, 0)

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def indices(self, sprites=True):
        b = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla(b, int(sprites))
        return bytes(b)

    def puntos(self, d=PUNTOS):
        return int("%02x%02x%02x" % tuple(self.mem[d + i] for i in (2, 1, 0))) * 10

    def ficha(self, d):
        return bytes(self.mem[d:d + 32])

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        n = self._ns.value
        o = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return o


def imagen(indices, ancho=256):
    import vdp
    from PIL import Image
    im = Image.frombytes("P", (ancho, len(indices) // ancho), bytes(indices))
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im
