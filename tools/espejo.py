#!/usr/bin/env python3
"""El cartucho y tools/pinta.py a la vez: cuando el cartucho llega a una rutina que escribe en la VRAM, el pintor hace lo mismo por su cuenta
desde la ROM. Despues se comparan las dos VRAM.

    espejo.py partida.txt [cada]      sin partida, el rotulo, el menu y la muestra
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402
from pinta import Pintor  # noqa: E402

RUTINAS = {
    0x42FC: "quita_sprites", 0x4168: "letras", 0x4486: "rotulo", 0x44CD: "colores_rotulo", 0x4804: "menu", 0x4856: "cero_record", 0x48EA: "nivel", 0x57EA: "lista", 0xEC53: "bcd", 0x4347: "sprites", 0x4356: "sprites",
    0x436E: "sprites", 0x4386: "sprites", 0x4C24: "pantalla_lisa", 0x4C59: "monta", 0x4C94: "carretera_lisa", 0x5D3F: "colorea", 0x5D17: "nombra", 0x4CB4: "recorrido", 0x725C: "semaforos", 0x72B4: "luz", 0x72FA: "quita_semaforos",
    0xECAC: "borde", 0xEE0C: "borde", 0x70F8: "velocidad", 0x7167: "tiempo", 0x71AD: "marcha", 0x71D3: "distancia", 0x74A0: "horizonte", 0x7640: "fondo", 0x83E9: "fondo_de_etapa", 0x80F3: "paisaje",
    0x8118: "carteles", 0x8132: "puerta", 0x4D8E: "moto", 0x4EB7: "choque", 0x8C90: "letrero"}
ORDEN = {0x4347: 0, 0x4356: 1, 0x436E: 2, 0x4386: 3}


class Espejo(M.Maquina):
    def __init__(self, rom=None):
        super().__init__(rom)
        self.p = Pintor()
        self.hechas = set()
        self.linea = self.duda = None
        for a in RUTINAS:
            self._para[a] = 1

    def enciende(self):
        super().enciende()
        self.p.v[:] = bytes(self.vram)                                 # lo que ha dejado la BIOS: el juego no limpia la VRAM

    def _pinta(self, a):
        r, z, p = self.mem.__getitem__, self.z, self.p
        self.hechas.add(a)
        n = RUTINAS[a]
        if n == "borde":
            lado = int(a == 0xEE0C)
            if self.duda:
                self._resuelve()
            self.linea = (lado, z.c, r(z.de), M.F.b(z.iy if lado else z.ix), r(0xE03A))
            p.borde(r, *self.linea[:4])
        elif n == "sprites":
            p.sprites(r, ORDEN[a])
        elif n in ("lista",):
            p.lista(z.hl)
        elif n == "bcd":
            p.bcd(r, z.hl, z.de)
        elif n == "colores_rotulo":
            p.colores_rotulo(z.a)
        elif n == "luz":
            p.luz(r(z.hl))
        elif n == "letrero":
            p.letrero(z.a)
        elif n == "horizonte":
            p.horizonte(z.hl, z.de, z.c, z.b)
        elif n == "fondo":
            p.fondo(r, z.hl, z.de, z.c, z.b)
        else:
            getattr(p, n)(r)
            if n == "colorea":
                self.duda = self.linea

    def _resuelve(self):
        """Al pasar un control la interrupcion cambia los colores de la etapa, y puede caer en medio de una linea del borde: los octetos que
        faltaban salen con los nuevos. Son tres como mucho; de los dos valores posibles se queda el que haya puesto el cartucho."""
        r = self.mem.__getitem__
        antes = bytes(self.p.v)
        self.p.borde(lambda a: self.duda[4] if a == 0xE03A else r(a), *self.duda[:4])
        for i in range(0x4000):
            if self.p.v[i] != antes[i] and self.vram[i] == antes[i]:
                self.p.v[i] = antes[i]
        self.duda = None

    def _corre(self, tope, *finales):
        """Hasta una de `finales`, atendiendo por el camino a las rutinas que pintan."""
        for a in finales:
            self._para[a] = 1
        fin = self.cuadro + tope
        while self.cuadro < fin:
            self.d.corre(fin - self.cuadro)
            a = self._parado.value
            if a < 0:
                break
            if a in RUTINAS:
                self._pinta(a)
            if a in finales:
                break
        for x in finales:
            self._para[x] = int(x in RUTINAS)
        return self._parado.value if self._parado.value in finales else None

    def hasta(self, *dirs, tope=20000):
        return self._corre(tope, *dirs)

    def vueltas(self, n, *finales, cual=M.CUADRO):
        for _ in range(n):
            a = self._corre(20000, cual, *finales)
            if a != cual:
                return a
        return cual

    def distintos(self):
        """Direcciones de la VRAM que no coinciden. Solo tiene sentido con el bucle principal quieto: si no, puede estar a medio pintar."""
        if self.duda and self.quieta():
            self._resuelve()
        v, p = bytes(self.vram), bytes(self.p.v)
        return [] if v == p else [i for i in range(0x4000) if v[i] != p[i]]

    def dibujo(self, sprites=1):
        """256 x 192 indices de color, pintados desde la VRAM del pintor."""
        import ctypes as ct
        o = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla_de(o, (ct.c_uint8 * 0x4000).from_buffer(self.p.v), self.vr, sprites)
        return bytes(o)


def coteja(pasos, m, avisa=10):
    """Recorre un generador que avanza un cuadro cada vez y compara siempre que el bucle principal esta quieto. (cotejados, malos, cuadros)"""
    n = malos = i = 0
    for i, _ in enumerate(pasos):
        if not m.quieta():
            continue
        n += 1
        d = m.distintos()
        if d:
            malos += 1
            if malos <= avisa:
                print("cuadro %d (estado %02X, etapa %d): %d distintos, %s" % (m.cuadro, m.mem[M.ESTADO], m.mem[M.ETAPA], len(d), " ".join("%04X" % x for x in d[:12])))
    return n, malos, i + 1


def solo(m, cuadros):
    """Desde el encendido, sin tocar nada: rotulo, menu y muestra."""
    m.enciende()
    for _ in range(cuadros):
        m.vueltas(1)
        yield


if __name__ == "__main__":
    import jugador
    m = Espejo()
    if len(sys.argv) > 1:
        m.enciende()
        r = coteja(jugador.repite(m, jugador.lee(sys.argv[1])), m)
    else:
        r = coteja(solo(m, 9000), m)
    print("%d cuadros cotejados, %d con algo distinto, de %d; %d rutinas de %d" % (r + (len(m.hechas), len(RUTINAS))))
    print("sin pasar:", " ".join("%04X" % a for a in sorted(set(RUTINAS) - m.hechas)))
