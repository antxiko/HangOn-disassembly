#!/usr/bin/env python3
"""Las imagenes que no son partida, dibujadas desde la ROM con tools/pinta.py: aqui no se ejecuta el cartucho. imagenes.py [nombre...]"""
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import vdp  # noqa: E402
from formatos import B, W, b  # noqa: E402
from pinta import BORDE_DER, BORDE_IZQ, Pintor  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

SALE = "work/web"
REGS = bytes([2, 0xE2, 0x0E, 0xFF, 3, 0x76, 3, 0])                      # 0x43B1, con la pantalla encendida
GRIS, NEGRO, BLANCO = vdp.PALETA[14], (0, 0, 0), (255, 255, 255)
VERDE = vdp.PALETA[12]
ETAPAS = ("circuito", "playa", "valle", "ciudad", "final")


class Datos(dict):
    """La RAM que hace falta, dicha a mano: lo que no se diga vale 0."""

    def __call__(self, a):
        return self.get(a, 0)

    def pon(self, a, *v):
        for i, x in enumerate(v):
            self[a + i] = x
        return self


def guarda(im, nombre, amplia=1):
    im = im.convert("RGB")
    if amplia > 1:
        im = im.resize((im.width * amplia, im.height * amplia), Image.NEAREST)
    os.makedirs(SALE, exist_ok=True)
    im.save(os.path.join(SALE, nombre))
    print(nombre, im.size)


def letra(n=12):
    return ImageFont.truetype("C:/Windows/Fonts/lucon.ttf", n)


def pantalla(p, sprites=True):
    return vdp.imagen(bytes(p.v), REGS, 1, sprites).convert("RGB")


# ---------------------------------------------------------------- sprites
def partes(fig, postura=0, paso=0):
    """[(dy, dx, dibujo, color)] de una postura y un paso de una figura (0x475F)."""
    n, k = b(fig), b(fig + 1)
    d = fig + 2 + 4 * n * (k * postura + paso)
    s = lambda v: v - 256 if v >= 128 else v                           # noqa: E731
    return [(s(b(d + i)), s(b(d + n + i)), b(d + 2 * n + 2 * i), b(d + 2 * n + 2 * i + 1)) for i in range(n)]


def monta(ps, vram, fondo=GRIS, margen=0, caja=None):
    """Una figura con todos sus sprites: el de numero menor, encima. Devuelve la imagen recortada a lo que se ve (o a la caja)."""
    pts = {}
    for y, x, d, c in reversed(ps):
        for f in range(16):
            for k in range(16):
                if vram[0x1800 + (d & 0xFC) * 8 + (k >> 3) * 16 + f] >> (7 - (k & 7)) & 1 and c & 15:
                    pts[x + k, y + f] = c & 15
    if caja is None:
        xs, ys = [p[0] for p in pts], [p[1] for p in pts]
        caja = (min(xs) - margen, min(ys) - margen, max(xs) + 1 + margen, max(ys) + 1 + margen)
    im = Image.new("RGB", (caja[2] - caja[0], caja[3] - caja[1]), fondo)
    for (x, y), c in pts.items():
        if caja[0] <= x < caja[2] and caja[1] <= y < caja[3]:
            im.putpixel((x - caja[0], y - caja[1]), vdp.PALETA[c])
    return im


def dibujos(etapa=1, tercero="moto", carteles="carteles"):
    """Los dibujos de sprite que hay subidos en esa etapa."""
    p = Pintor()
    p.pon(0x1800, B(0x9AB5, 0x6C0))
    p.paisaje(Datos().pon(0xE015, etapa))
    if tercero == "moto":
        p.moto()
    else:
        p.choque(Datos().pon(0xE23F, tercero))
    if carteles == "carteles":
        p.carteles()
    else:
        p.puerta(Datos().pon(0xE015, etapa))
    return bytes(p.v)


def tira(ims, fondo, hueco=6, base=True):
    h = max(i.height for i in ims)
    o = Image.new("RGB", (sum(i.width + hueco for i in ims) + hueco, h + 2 * hueco), fondo)
    x = hueco
    for i in ims:
        o.paste(i, (x, hueco + (h - i.height if base else 0)))
        x += i.width + hueco
    return o


def columna(ims, fondo, hueco=0):
    o = Image.new("RGB", (max(i.width for i in ims), sum(i.height + hueco for i in ims)), fondo)
    y = 0
    for i in ims:
        o.paste(i, (0, y))
        y += i.height + hueco
    return o


RIVAL = [W(0x7BD3 + 2 * i) for i in range(5)]


def motos():
    v = dibujos()
    guarda(tira([monta(partes(0x4E04, k), v) for k in range(7)], GRIS), "moto_jugador.png", 4)
    guarda(columna([tira([monta(partes(f, k), v) for f in RIVAL], GRIS) for k in range(3)], GRIS), "moto_rival.png", 4)
    ex = [monta(partes(f), dibujos(tercero=k)) for k, f in ((0, 0x4F28), (1, 0x4F32), (2, 0x4F44))]
    guarda(tira(ex, GRIS), "choque_fases.png", 4)
    # las ruedas: los dos juegos de trozos de 0x800B y 0x808C
    o = []
    for rueda in (0, 1):
        p = Pintor()
        p.v[:] = dibujos()
        p.lista((0x8040, 0x805A)[rueda])
        p.lista((0x80A6, 0x80C5)[rueda])
        o.append(tira([monta(partes(f), p.v) for f in RIVAL[1:] + [0x4E04]] + [monta(partes(0x4E04, 3), p.v)], GRIS))
    guarda(columna(o, GRIS), "ruedas.png", 4)


def objetos():
    for e in range(1, 5):
        v = dibujos(e)
        t = [0x8790] + [W(W(0x7C71 + 2 * i) + 2 * (e - 1)) for i in range(4)]
        fondo = vdp.PALETA[(12, 3, 11, 4)[e - 1]]
        guarda(tira([monta(partes(f), v, fondo) for f in t], fondo), "borde_%d_%s.png" % (e, ETAPAS[e - 1]), 4)
    v, fondo = dibujos(4), vdp.PALETA[4]
    guarda(tira([monta(partes(W(0x7C67 + 2 * i)), v, fondo) for i in range(5)], fondo), "borde_4_ciudad_derecha.png", 4)
    for t, n, et, c in ((0x7C3F, "cartel_curva_derecha", 1, "carteles"), (0x7C49, "cartel_curva_izquierda", 1, "carteles"), (0x7C53, "puerta_control", 1, "puerta"), (0x7C5D, "puerta_meta", 5, "puerta")):
        v = dibujos(et, carteles=c)
        guarda(tira([monta(partes(W(t + 2 * i)), v, VERDE) for i in range(5)], VERDE), n + ".png", 4)


# ---------------------------------------------------------------- pantallas y fondos
def partida(etapa=1, nivel=0, recorrido=0, curva=None, sprites=(), fondo=True, nubes=False):
    """La pantalla de la partida recien montada, sin ejecutar nada: 0x4C0C en orden."""
    p, r = Pintor(), Datos()
    r.pon(0xE015, etapa).pon(0xE029, recorrido).pon(0xE04C, 0x32).pon(0xE05A, 0, 2).pon(0xE04A, 9)
    r.pon(0xE027, *(B(0x4C8C, 2) if etapa == 1 else B(0x839E + 2 * (etapa - 2), 2)))
    p.pantalla_lisa()
    p.letras()
    p.monta()
    p.paisaje(r)
    p.carretera_lisa()
    p.colorea(r)
    p.nombra()
    p.fondo_de_etapa(r)
    p.lista(0x4CDD)
    p.puntos(r)
    p.recorrido(r)
    p.velocidad(r)
    p.tiempo(r)
    p.marcha(r)
    p.distancia(r)
    p.moto()
    p.quita_sprites()
    r[0xE03A], viejo = 0x81, {}
    for lado in (0, 1):
        for y in range(80):
            viejo[lado, y] = p.borde(r, lado, 112 + y, 0, b(W(0x5D0F) + y))
    for c in curva or []:                                              # como en la partida: cada curva se pinta sobre la de antes
        f = {(a, y): b((BORDE_IZQ, BORDE_DER)[a] + y) + r(0xE0B0 + y) for a in (0, 1) for y in range(80)}
        antes = [r(0xE0B0 + y) for y in range(80)]
        for lado in (0, 1):
            for y in range(80):
                r[0xE03A] = 0 if f[lado, y] < 256 or 16 <= f[lado, y] & 255 < 240 else 0x81
                r[0xE0B0 + y] = c[y]
                viejo[lado, y] = p.borde(r, lado, 112 + y, viejo[lado, y], b(W(0x5D0F) + y))
                r[0xE0B0 + y] = antes[y]
        r.pon(0xE0B0, *c)
    if nubes and etapa != 4:                                           # solo se pintan en la meta (0x4269)
        p.horizonte(0x74CD, 0x3860, 0)
    if fondo:                                                          # no aparece hasta la primera curva (0x75B3)
        p.horizonte(W(0x846F + 2 * etapa), 0x3960, 0)
    for i, (y, x, d, c) in enumerate(sprites):
        p.pon(0x3B00 + 4 * i, bytes([y & 255, x & 255, d, c]))
    return p


def jugador_en(x=120, y=152, postura=3):
    return [(y + dy, x + dx, d, c) for dy, dx, d, c in partes(0x4E04, postura)]


def pantallas():
    p = Pintor()
    p.rotulo()
    p.colores_rotulo(0)
    p.quita_sprites()
    guarda(pantalla(p), "rotulo_sega.png", 2)
    p = Pintor()
    p.letras()
    p.menu()
    p.lista(0x48FA)
    p.nivel(Datos())
    p.bcd(Datos(), 0xE00C, 0x3A51)
    p.cero_record()
    p.quita_sprites()
    guarda(pantalla(p), "menu.png", 2)
    for e in range(1, 6):
        guarda(pantalla(partida(e, sprites=jugador_en())), "etapa_%d.png" % e, 2)
    guarda(pantalla(partida(4, recorrido=7, sprites=jugador_en())), "etapa_4_recorrido_8_luna_llena.png", 2)
    p = partida(1, sprites=jugador_en(), fondo=False)
    p.semaforos()
    p.letrero(5)
    guarda(pantalla(p), "salida.png", 2)


def casillas(nombres, ancho, tercio, vram, fondo=1):
    """Caracteres del tercio dicho, a su tamano."""
    im = Image.new("RGB", (8 * ancho, 8 * (len(nombres) // ancho)))
    for i, c in enumerate(nombres):
        for f in range(8):
            d, col = vram[0x800 * tercio + 8 * c + f], vram[0x2000 + 0x800 * tercio + 8 * c + f]
            for x in range(8):
                k = col >> 4 if d >> (7 - x) & 1 else col & 15
                im.putpixel((8 * (i % ancho) + x, 8 * (i // ancho) + f), vdp.PALETA[k or fondo])
    return im


def fondos():
    v = partida().v
    for e in range(1, 6):
        guarda(casillas(B(W(0x846F + 2 * e), 192), 64, 1, v), "fondo_%d_%s.png" % (e, ETAPAS[e - 1]), 2)
    guarda(casillas(B(0x74CD, 192), 64, 0, v), "nubes.png", 2)
    guarda(tira([casillas([c], 1, 1, v) for c in B(0x847B, 8)], NEGRO, 4), "lunas.png", 6)
    guarda(tira([casillas([c], 1, 1, v) for c in range(0x8C)], NEGRO, 2), "caracteres_fondo.png", 2)


def letras():
    v = partida().v
    p = Pintor()
    p.letras()
    guarda(casillas(range(0x20, 0x90), 16, 0, p.v), "letras.png", 3)
    p.menu()
    guarda(casillas(B(0x4B4C, 160), 20, 0, p.v), "rotulo_hang_on.png", 3)
    guarda(columna([casillas(B(0x71CD + 2 * g, 1) + B(0x71CE + 2 * g, 1), 1, 0, v).resize((8, 16)) for g in range(3)], NEGRO, 4), "marchas.png", 6)


# ---------------------------------------------------------------- el trazado


def tramos(a, n=92):
    """[(clase, unidades o None)] de un recorrido."""
    o, z = [], a + n
    while a < z:
        c = b(a)
        if c < 0x0E or c >= 0x60:
            o.append((c, b(a + 1)))
            a += 2
        else:
            o.append((c, None))
            a += 1
    return o


def etapas_de(a):
    """El recorrido que empieza en a, partido en sus cinco etapas (lo de detras de cada 74 no se llega a correr)."""
    o, e = [], []
    for t in tramos(a):
        if t == (1, 200):
            o.append(e)
            e = []
        else:
            e.append(t)
    return o


def con_signo(v):
    return v - 0x10000 if v >= 0x8000 else v


def curvaturas(etapa):
    """La curvatura (0xE036) en cada linea avanzada (0x100 de avance), siguiendo las rutinas de los tramos."""
    o = []
    for c, n in etapa:
        k = con_signo(W(0x6F72 + 2 * c))
        if n is not None:                                              # recta o curva sostenida: 16 lineas por unidad
            o += [(c, k)] * (16 * n)
            continue
        if c < 0x1A:                                                   # entrar: 80 lineas, y la curvatura crece desde la 60
            q = c - 0x0E
            paso, ini, fin = b(0x6170 + q % 6) * (1 if q < 6 else -1), 60, 80
        elif c < 0x3A:                                                 # salir: 79, y vuelve
            q = c - 0x2E
            paso, ini, fin = -(256 - b(0x620D + q)) if q < 6 else b(0x620D + q), 60, 79
        else:                                                          # una ese: 79; a la 40 cambia de signo y crece desde la 50
            q = c - 0x40
            paso, ini, fin = -(256 - b(0x6286 + q)) if q < 9 else b(0x6286 + q), 50, 79
        for y in range(fin):
            if c >= 0x40 and y == 40:
                k = -k
            if y >= ini:
                k += paso
            o.append((c, k))
    return o


GIRO = 1.2 / 512                                                       # grados por linea y unidad de curvatura: la escala la ponemos nosotros


def planta(ks, x=0.0, y=0.0, rumbo=-90.0):
    o = [(x, y, 0, 0)]
    for c, k in ks:
        rumbo += k * GIRO * 1.0
        x += math.cos(math.radians(rumbo))
        y += math.sin(math.radians(rumbo))
        o.append((x, y, c, k))
    return o, rumbo


def pinta_planta(trozos, amplia, colores, margen=40, ancho=7):
    todos = [p for t in trozos for p in t]
    x0, y0 = min(p[0] for p in todos), min(p[1] for p in todos)
    w, h = max(p[0] for p in todos) - x0, max(p[1] for p in todos) - y0
    im = Image.new("RGB", (int(w * amplia) + 2 * margen + (150 if len(trozos) == 1 else 0), int(h * amplia) + 2 * margen), (24, 24, 32))
    g = ImageDraw.Draw(im)
    q = lambda p: ((p[0] - x0) * amplia + margen, (p[1] - y0) * amplia + margen)       # noqa: E731
    for borde, an in ((1, ancho / 2 + 2), (0, ancho / 2)):
        for t, col in zip(trozos, colores):
            for p, s in zip(t, t[1:]):
                for k in range(4):
                    x, y = q((p[0] + (s[0] - p[0]) * k / 4, p[1] + (s[1] - p[1]) * k / 4))
                    g.ellipse((x - an, y - an, x + an, y + an), fill=BLANCO if borde else col)
    return im, g, q




def trazados():
    """Los cinco trazados distintos y la tabla de que etapa lleva cual."""
    rec = [etapas_de(W(0xAA15 + 2 * i)) for i in range(8)]
    dist = []
    for r in rec:
        for e in r:
            if e not in dist:
                dist.append(e)
    return rec, dist


def recorridos():
    rec, dist = trazados()
    col = [vdp.PALETA[c] for c in (14, 7, 11, 9, 3)]
    for i, e in enumerate(dist):
        ks = curvaturas(e)
        t, _ = planta(ks)
        im, g, q = pinta_planta([t], 3, [GRIS], 70, 13)
        antes = None
        for p in t[1:]:
            c = p[2]
            if c != antes and (0x60 <= c < 0x68 or c == 0x74):
                x, y = q(p)
                g.ellipse((x - 5, y - 5, x + 5, y + 5), fill=(255, 0, 0) if c < 0x74 else (0, 220, 0))
                g.text((x + 12, y - 7), {0x74: "GO! / GOAL"}.get(c, "cartel: curva a la derecha" if 0x64 <= c < 0x68 else "cartel: curva a la izquierda" if c < 0x64 else ""), fill=BLANCO, font=letra(12))
            antes = c
        g.text((8, 8), "Trazado %s: %d lineas de avance" % ("ABCDE"[i], len(ks)), fill=BLANCO, font=letra(14))
        g.text((q(t[0])[0] + 14, q(t[0])[1] - 6), "salida", fill=BLANCO, font=letra(12))
        guarda(im, "trazado_%s.png" % "ABCDE"[i])
    for i, r in enumerate(rec):
        tr, x, y, ru = [], 0.0, 0.0, -90.0
        for e in r:
            t, ru = planta(curvaturas(e), x, y, ru)
            x, y = t[-1][:2]
            tr.append(t)
        im, g, q = pinta_planta(tr, 1.0, [vdp.PALETA[c] for c in (12, 3, 11, 4, 2)])
        for k, t in enumerate(tr):
            x, y = q(t[len(t) // 2])
            g.text((x + 10, y - 6), "%d %s" % (k + 1, "ABCDE"[dist.index(r[k])]), fill=BLANCO, font=letra(14))
        g.text((8, 8), "Recorrido %d" % (i + 1), fill=BLANCO, font=letra(14))
        guarda(im, "recorrido_%d.png" % (i + 1))
    print("orden:", [["ABCDE"[dist.index(e)] for e in r] for r in rec])
    print("lineas:", [len(curvaturas(e)) for e in dist])


# ---------------------------------------------------------------- la perspectiva
def tira_curva(clase, avance):
    """Los 80 desplazamientos al entrar en una curva (0x60C9), con `avance` lineas andadas."""
    q = clase - 0x0E
    f, s = W(0x6164 + 2 * (q % 6)), 1 if q < 6 else -1
    return [(s * b(f + 159 - avance - (79 - y))) & 255 for y in range(80)]


def perspectiva():
    ims = [pantalla(partida(1, curva=c), False).crop((0, 88, 256, 192)) for c in [None] + [[tira_curva(0x13, j) for j in range(k + 1)] for k in (20, 40, 60, 79)]]
    guarda(columna(ims, NEGRO, 6), "carretera_entrando_en_curva.png", 2)
    ims = [pantalla(partida(1, curva=[tira_curva(c, j) for j in range(80)]), False).crop((0, 88, 256, 192)) for c in (0x0F, 0x11, 0x13, 0x15, 0x17, 0x19)]
    guarda(columna(ims, NEGRO, 6), "carretera_las_tres_curvas.png", 2)
    rayas = []
    for f in range(4):
        p, r = partida(1), Datos().pon(0xE027, 0x0E, 0x0C).pon(0xE03A, 0x81)
        for lado in (0, 1):
            for y in range(80):
                p.borde(r, lado, 112 + y, 0, b(W(0x5D0F + 2 * f) + y))
        rayas.append(pantalla(p, False).crop((0, 112, 256, 192)))
    vdp_gif(rayas, "rayas.gif", 9)
    # solo un borde, linea a linea
    im = Image.new("RGB", (256, 80), (24, 24, 32))
    for y in range(80):
        for t in (0x5EF4, 0x5F44):
            im.putpixel((b(t + y), y), BLANCO)
    guarda(im, "bordes_en_recta.png", 3)


def vdp_gif(ims, nombre, cada, amplia=2):
    g = vdp.Gif()
    for im in ims:
        g.pon(im.resize((im.width * amplia, im.height * amplia), Image.NEAREST), cada)
    g.guarda(os.path.join(SALE, nombre))
    print(nombre, len(ims))


if __name__ == "__main__":
    for f in [motos, objetos, pantallas, fondos, letras, recorridos, perspectiva]:
        if len(sys.argv) < 2 or f.__name__ in sys.argv[1:]:
            f()
