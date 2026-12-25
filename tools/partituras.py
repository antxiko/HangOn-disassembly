"""Las partituras de Hang-On, leidas de la ROM: donde empieza y acaba cada trozo.

Hay dos lectores. El de las melodias (0x923A) y el de la partida (0x8EFE), que ademas de notas
lleva periodos sueltos. Una nota es 0x80 + numero y, detras, lo que dura; si no lleva
duracion, vale la de antes."""
import os

R = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'hangon.rom'), 'rb').read()
MELODIAS = {0x88: 0x989B, 0x89: 0x9921, 0x8C: 0x9A52, 0x8D: 0x9A71}
MOTOR = 0x940F


def b(a):
    return R[a - 0x4000]


def w(a):
    return b(a) | b(a + 1) << 8


def ancho(c, partida):
    """Bytes que lleva detras una orden."""
    if c in (0xF0, 0xF1):
        return 3 if partida else 4
    return {0xE0: 2, 0xE1: 2, 0xE2: 1, 0xE3: 1, 0xE5: 1, 0xE9: 1, 0xED: 2}.get(c, 0)


def trozos(a, partida):
    """[(inicio, fin, [filas])] de la partitura que empieza en a, con lo que llama."""
    out, pend, visto = [], [a], set()
    while pend:
        a = ini = pend.pop(0)
        if a in visto:
            continue
        filas, cae, suelto = [], False, False
        while a not in visto:
            visto.add(a)
            c, st = b(a), a
            if c < 0xE0:
                if partida and suelto:
                    a += 4 if cae else 3
                elif c >= 0x80:
                    a += 1
                    if partida or b(a) < 0x80:
                        a += 1
                else:
                    a += 1
                filas.append((st, a))
                continue
            a += 1 + ancho(c, partida)
            filas.append((st, a))
            if partida:
                suelto = {0xF2: True, 0xF3: False}.get(c, suelto)
                cae = {0xE7: True, 0xE8: False}.get(c, cae)
            if c in (0xE0, 0xE1):
                pend.append(w(st + 1))
            elif c in (0xF0, 0xF1):
                pend.append(w(a - 2))
            if c == 0xED:
                pend.append(w(st + 1))
            if c in (0xE3, 0xED, 0xEE, 0xEF):
                break
        if filas:
            out.append((ini, a, filas))
    return out


if __name__ == '__main__':
    fin = []

    def ver(q, a, p):
        print(q)
        for i, z, f in trozos(a, p):
            print('  %04X-%04X' % (i, z - 1), ' '.join(R[x - 0x4000:y - 0x4000].hex() for x, y in f))
            fin.append((i, z))
    for k, h in MELODIAS.items():
        for i in range(b(h)):
            ver('melodia %02X voz %d' % (k, i), w(h + 1 + 9 * i + 3), False)
    for i in range(3):
        ver('partida voz %d' % i, w(MOTOR + 9 * i + 3), True)
    for a in (0x9446, 0x946F, 0x979F, 0x97C0, 0x9495, 0x94B0, 0x94CC, 0x94E7, 0x96E4, 0x9535, 0x9503, 0x951C, 0x976F, 0x9785):
        ver('efecto %04X' % a, a, True)
    p = 0x9445
    for a, z in sorted(fin):
        if a > p:
            print('hueco %04X-%04X' % (p, a - 1), R[p - 0x4000:a - 0x4000].hex(' ')[:300])
        p = max(p, z)
    print('acaba %04X' % p)
