#!/usr/bin/env python3
"""Lo que pinta Hang-On, dibujado desde la ROM: cada metodo transcribe la rutina del cartucho que dice su comentario y escribe en una VRAM
propia. `r` es la memoria (una funcion que da el byte de una direccion); los dibujos, los colores y las listas salen siempre de la ROM."""
from formatos import B, W, b

BORDE_IZQ, BORDE_DER = 0x5EF4, 0x5F44


def octeto(x, y):
    """Donde esta el octeto de dibujo del punto x, y en el mapa de bits de la carretera (0x5A47)."""
    n = (y & 0xF8) * 4 + (x >> 3)
    return (0x0800 if n >> 8 == 1 else 0x1000) + (n & 255) * 8 + (y & 7)


def palabra_de(r, a):
    return r(a) | r(a + 1) << 8


class Pintor:
    def __init__(self):
        self.v = bytearray(0x4000)

    def pon(self, d, datos):
        d &= 0x3FFF
        self.v[d:d + len(datos)] = datos

    def llena(self, d, n, x):
        self.pon(d, bytes([x]) * n)

    # ------------------------------------------------------------ lo comun
    def quita_sprites(self, r=None):                                   # 0x42FC
        self.llena(0x3B00, 128, 0xE0)

    def letras(self, r=None):                                          # 0x4168
        for t in range(3):
            self.pon(0x100 + 0x800 * t, B(0xAD25, 0x380))
            c = bytes([b(0xB0A5)] * 8 + [b(0xB0A6)] * 8) + B(0xB0A7, 80) + bytes([b(0xB0F7)] * 32 + [b(0xB0F8)] * 80) + B(0xB0F9, 48)
            self.pon(0x2100 + 0x800 * t, c + bytes([b(0xB129)] * 400 + [b(0xB12A)] * 104 + [b(0xB12B)] * 136))

    def bloque(self, hl, d, filas, ancho):                             # 0x4318
        for i in range(filas):
            self.pon(d + 32 * i, B(hl + ancho * i, ancho))

    def lista(self, hl):                                               # 0x57EA
        for i in range(b(hl)):
            self.pon(W(hl + 1 + 5 * i), B(W(hl + 4 + 5 * i), b(hl + 3 + 5 * i)))

    def bcd(self, r, hl, d):                                           # 0x70CD: tres bytes hacia abajo, sin ceros delante
        t = "%02x%02x%02x" % (r(hl), r(hl - 1), r(hl - 2))
        n = len(t) - len(t.lstrip("0"))
        self.pon(d, bytes([0x21] * n) + t[n:].encode())

    def sprites(self, r, orden):                                       # 0x4332
        c = bytes(r(0xE100 + i) for i in range(128))
        n = (0, 0x20, 0x48, 0x6C)[orden]
        self.pon(0x3B00, c[n:] + c[:n])

    # ------------------------------------------------------------ rotulo y menu
    def rotulo(self, r=None):                                          # 0x4486
        self.llena(0x3800, 0x300, 0x20)
        self.letras()
        self.pon(0xE40, B(0x4544, 0xC0))
        self.bloque(0x44FC, 0x392B, 3, 8)

    def colores_rotulo(self, paso):                                    # 0x44CD
        for i in range(3):
            self.pon(0x2E40 + 64 * i, B(0x4514 + paso + 8 * i, 8) * 8)

    def menu(self, r=None):                                            # 0x4804
        self.llena(0x3800, 0x300, 0x21)
        for t in range(2):
            self.pon(0x480 + 0x800 * t, B(0x496C, 0x1E0))
            self.llena(0x2480 + 0x800 * t, 0x1E0, 0xB5)
        self.bloque(0x4B4C, 0x3865, 8, 20)

    def nivel(self, r):                                                # 0x48EA
        self.pon(0x3A12, bytes([(r(0xE00E) + 0x31) & 255]))

    def cero_record(self, r=None):                                     # 0x4856
        self.pon(0x3A57, b"0")

    # ------------------------------------------------------------ montar la partida
    def pantalla_lisa(self, r=None):                                   # 0x4C24
        self.llena(0x3800, 0x300, 0x21)

    def monta(self, r=None):                                           # 0x4C59
        self.llena(0x3900, 0xC0, 0)
        self.pon(0x800, B(0xB12C, 0x460))
        self.pon(0x2800, B(0xB58C, 0x460))
        self.pon(0x1800, B(0x9AB5, 0x6C0))

    def carretera_lisa(self, r=None):                                  # 0x4C94
        self.llena(0xE00, 0xA00, 0)

    def colorea(self, r):                                              # 0x5D3F
        d = 0x2E00
        for i in range(21):
            n = W(0x5D60 + 4 * i)
            self.llena(d, n, r(W(0x5D62 + 4 * i)) | 0xF0)
            d += n

    def nombra(self, r=None):                                          # 0x5D17
        self.pon(0x39C0, bytes(range(0xC0, 0x100)) + bytes(range(256)))

    def recorrido(self, r):                                            # 0x4CB4
        self.pon(0x381C, bytes([r(0xE029) + 0x31]))

    # ------------------------------------------------------------ los semaforos
    def tira(self, hl, d, ancho, filas):                               # 0x72DA
        for i in range(filas):
            self.pon(d + 256 * i, B(hl + ancho * i, ancho))

    def semaforos(self, r=None):                                       # 0x725C
        for x in (0x18, 0xD0):
            self.tira(0x7348, 0x1000 + x, 24, 5)
            self.tira(0x73C0, 0x3000 + x, 24, 5)

    def luz(self, paso):                                               # 0x72B4
        f = 0x7334 + 5 * paso
        for x in (0, 0xB8):
            self.tira(W(f + 3), W(f + 1) + x, 8, b(f))

    def quita_semaforos(self, r=None):                                 # 0x72FA
        for x in (0x18, 0xD0):
            for i in range(5):
                self.llena(0x1000 + x + 256 * i, 24, 0)
                self.llena(0x3000 + x + 256 * i, 24, 12)

    # ------------------------------------------------------------ los bordes de la carretera
    def borde(self, r, lado, y, viejo, raya):
        """Una linea de un borde: 0x5A47 el izquierdo, 0x5BA7 el derecho."""
        k = y - 112
        asfalto, tierra = r(0xE027), r(0xE028)
        dentro, fuera = (asfalto, tierra) if lado == 0 else (tierra, asfalto)      # lo que hay a la derecha y a la izquierda de la raya
        if not r(0xE03A) & (0x80 if lado == 0 else 1):
            d = octeto(viejo, y)
            self.v[d] = 0
            if viejo + 8 < 256:
                self.v[d + 8] = 0
        x = b((BORDE_IZQ, BORDE_DER)[lado] + k) + r(0xE0B0 + k)
        visible = x < 256 or 0x10 <= x & 255 < 0xF0
        x &= 255
        d, c = octeto(x, y), W(0x5CFF + 2 * (x & 7))
        if visible:
            self.v[d] = c & 255
            if x >= 8:
                self.v[d + 0x1FF8] = fuera
            self.v[d + 0x2000] = fuera | raya
        elif x < 16:
            return x
        if x + 8 < 256:
            self.v[d + 8] = c >> 8
            self.v[d + 0x2008] = dentro | raya
            if x + 16 < 256:
                self.v[d + 0x2010] = dentro
        return x

    # ------------------------------------------------------------ el marcador
    def puntos(self, r):                                               # 0x70C7
        self.bcd(r, 0xE012, 0x3806)

    def velocidad(self, r):                                            # 0x70F8
        self.pon(0x3827, b"%03d" % palabra_de(r, 0xE046))

    def tiempo(self, r):                                               # 0x7167
        t = r(0xE04C)
        for i, c in enumerate((t // 10, t % 10)):
            self.pon(0x380E + i, B(0x7199 + 2 * c, 1))
            self.pon(0x382E + i, B(0x719A + 2 * c, 1))

    def marcha(self, r):                                               # 0x71AD
        g = r(0xE22F)
        if g != r(0xE04A):
            self.pon(0x3811, B(0x71CD + 2 * g, 1))
            self.pon(0x3831, B(0x71CE + 2 * g, 1))

    def distancia(self, r):                                            # 0x71D3
        self.pon(0x383A, bytes([0x30 + r(0xE05B), 0x6F]) + b"%02x" % r(0xE05A))

    # ------------------------------------------------------------ el horizonte
    def horizonte(self, hl, d, col, filas=3):                          # 0x74A0: filas de 64 que dan la vuelta
        for i in range(filas):
            p = hl - col
            self.pon(d + 32 * i, bytes(b(p + (col + x) % 64) for x in range(32)))
            hl += 64

    def fondo(self, r, hl, d, col, filas=3):                           # 0x7640: mientras cambia de una etapa a otra
        st = {a: r(a) for a in (0xE050, 0xE051, 0xE053, 0xE055, 0xE015)}
        for i in range(filas):
            self.pon(d + 32 * i, bytes(fila_fondo(hl, col, st)))
            hl += 64

    def fondo_de_etapa(self, r):                                       # 0x83E9
        if r(0xE015) != 4:
            self.llena(0x3840, 0xC0, 0x21)
            self.llena(0x3900, 0xC0, 0)
            return
        h = palabra_de(r, 0xE06E)
        o = bytearray()
        for i in range(0xC0 + 0x60):
            h = (h * 5 + 0x3573) & 0xFFFF
            s = h >> 8 < 0x20
            o.append((0x7D if s else 0x20) if i < 0xC0 else (0x84 if s else 0x61))
        self.pon(0x3840, bytes(o[:0xC0]))
        self.pon(0x3900, bytes(o[0xC0:]) + b"\x61" * 0x60)
        self.pon(0x390A, B(0x847B + r(0xE029), 1))

    # ------------------------------------------------------------ dibujos que cambian y letreros
    def paisaje(self, r):                                              # 0x80F3
        self.pon(0x1EC0, B(W(0x810C + 2 * r(0xE015)), 0x140))

    def carteles(self, r=None):                                        # 0x8118
        self.pon(0x1D60, B(0xA015, 0x160))

    def puerta(self, r):                                               # 0x8132
        self.pon(0x1D60, B(0xA615 if r(0xE015) == 5 else 0xA735, 0x160))

    def moto(self, r=None):                                            # 0x4D8E
        self.pon(0x1C60, B(0x9F15, 0x100))

    def choque(self, r):                                               # 0x4EB7
        f = r(0xE23F)
        self.pon(0x1C60, B(0xA855 if f == 0 or f & 1 else 0xA915, 0x100))

    def letrero(self, n):                                              # 0x8C90
        d, p = W(0x8CAA + 4 * n), W(0x8CAC + 4 * n)
        t = bytearray()
        while b(p):
            t.append(b(p))
            p += 1
        self.pon(d, bytes(t))


def fila_fondo(hl, c, st):
    """0x7655: 32 caracteres del horizonte nuevo o del viejo; lo que aun no ha entrado, en blanco. Cambia las marcas de `st`."""
    o = []
    blanco = 0x61 if st[0xE015] == 4 else 0
    if bool(st[0xE051] & 0x80) != bool(st[0xE055]):                    # 0x766B
        if st[0xE050] == 0:
            c, a = 0x40, blanco
        else:
            a = b(hl)
        while True:
            o.append(a)
            hl += 1
            if len(o) == 32:
                return o
            c += 1
            if st[0xE050] == 0x19:
                st[0xE055] = 1
            if c < 0x40:
                a = b(hl)
                continue
            if st[0xE050] == 0:
                st[0xE053] = 1
            if st[0xE055] == 0:
                st[0xE053] = 0
            a = blanco
    if st[0xE050] == 0x21:                                             # 0x76AE
        st[0xE055] = 1
    if c < 0x20:
        n = 32 - c
        o = [blanco] * n
        hl, c = hl + n, 32
        if n == 32:
            st[0xE053] = 1 if st[0xE055] else 0
            return o
    while len(o) < 32:
        if c >= 0x40:
            hl, c = hl - 0x40, 0
        o.append(b(hl))
        hl, c = hl + 1, c + 1
    return o
