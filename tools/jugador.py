#!/usr/bin/env python3
"""Juega solo, probando en copias de la maquina: cada ocho cuadros mira que pasaria torciendo a un lado, al otro o a ninguno, con gas, sin el
o frenando, y siguiendo luego por un lado de la carretera, por el otro o por el centro; se queda con lo que mas avanza sin
estrellarse. Lo que sale es una lista de teclas (cuadros y bits de 0xE002) que se vuelve a jugar desde el rotulo de Sega, solo con el teclado y sin tocar la memoria.

La carretera no avanza en cada cuadro, sino en cada pasada del bucle principal, y las motos rivales le quitan tiempo: por eso cuenta los
ciclos que le quedan y no solo la velocidad. Si se acaba el tiempo, vuelve al principio de la etapa y lo intenta con otra semilla.

    jugador.py salida.txt nivel recorridos [sigue]      sigue: aprovecha las etapas que ya haya en salida.txt
"""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import CLASE, ESTADO, ETAPA, FASES, JUGADOR, LADO, MARCHA, NIVEL, RECORRIDO, TIEMPO, Maquina  # noqa: E402
import formatos as F  # noqa: E402

SUBE, BAJA, I, D, FRENO, GAS = 1, 2, 4, 8, 16, 32                      # arriba reduce la marcha y abajo la sube
PASO = 8
FONDO = 15                                                             # cuantos pasos mira por delante
LANZADA = 0x5533                                                       # lo que gana por cuadro, por velocidad; la media empieza 90 mas alla


def gana(marcha, v):
    tope = (116, 206, 301)[marcha]
    return -256 if v >= tope else F.b(LANZADA + v + 90 * (2 - marcha))


class Jugador:
    def __init__(self, nivel, recorridos):
        self.azar, self.ruido = random.Random(nivel), 0
        self.m, self.nivel, self.recorridos = Maquina(), nivel, recorridos
        self.teclas, self.notas, self.limpio = [], [], True
        self.punto = (None, None)

    def cambio(self):
        """La marcha que mas empuja a esta velocidad; hay que soltar entre cambio y cambio."""
        m = self.m
        if m.mem[0xE042] & 3:
            return 0
        g, v = m.mem[MARCHA], m.vel
        q = max(range(3), key=lambda k: (gana(k, v + 1), -abs(k - g)))
        return BAJA if q > g else SUBE if q < g else 0

    def corre(self, bits, n):
        """n cuadros con esos botones y cambiando de marcha; suma lo que puede avanzar la carretera: velocidad por tiempo libre."""
        m, s = self.m, 0
        for k in range(0, n, PASO):
            m.pulsa_bits(bits | self.cambio())
            a = m.libre
            m.vueltas(PASO)
            s += m.vel * (m.libre - a) / 32500000                      # en lineas: una pasada son unos 130.000 ciclos y anda velocidad / 64
            if m.mem[JUGADOR] & 0x7F == 0x1F or m.mem[0xE03D]:
                return s - 60 + k / 8, True
            if m.mem[0xE040]:
                s, self.limpio = s - 2, False
            if m.mem[LADO] < 14 or m.mem[LADO] > 148:
                s -= 0.5
        return s, False

    def rumbo(self, meta):
        """Hacia ese sitio de la carretera, sin derrapar: en una curva y por encima del limite no tuerce hacia dentro."""
        m = self.m
        x, c, v = m.mem[LADO], m.mem[CLASE], m.vel
        a = I if x < meta - 8 else D if x > meta + 8 else 0
        limite = {1: 247, 2: 284, 5: 284, 6: 247}.get(c, 999)
        if a == (I if c < 4 else D) and v >= limite - 1:
            return FRENO if x < 24 or x > 138 else 0 if abs(x - meta) > 40 else GAS
        return a | GAS

    def decide(self):
        m = self.m
        e = m.guarda_corto()
        mejor = None
        for g in (GAS, 0, FRENO):
            for a in (0, I, D):
                m.recupera_corto(e)
                self.limpio = True
                s, mal = self.corre(a | g, PASO)
                antes = self.limpio and not mal
                f = m.guarda_corto()
                for meta in (0,) if mal else (36, 84, 128):
                    m.recupera_corto(f)
                    self.limpio = antes
                    v = s + self.ruido * self.azar.random()
                    for k in range(0 if mal else FONDO):
                        t, mal2 = self.corre(self.rumbo(meta), PASO)
                        v += t
                        if mal2:
                            v, self.limpio = v + 2 * k, False
                            break
                    if mejor is None or v > mejor[0]:
                        mejor = (v, a | g, self.limpio)
            if mejor[2] or g == 0 and mejor[0] > 0:                    # con gas va bien; y frenar, solo si nada mas evita el choque
                break
        m.recupera_corto(e)
        return mejor[1] | self.cambio()

    def apura(self, vez):
        """Una etapa que no sale: de cuatro en cuatro segundos, varias maneras de seguir desde las mejores hasta ahi, y no mas de dos hijas de la misma."""
        global FONDO
        m, etapa = self.m, self.m.mem[ETAPA]
        vivos = [(0, m.guarda(), [list(t) for t in self.teclas])]
        while vivos:
            sale, pasa = [], []
            for madre, (s0, e, teclas) in enumerate(vivos):
                for i in range(5 if len(vivos) > 1 else 10):
                    m.recupera(e)
                    self.teclas, s = [list(t) for t in teclas], s0
                    FONDO, self.ruido = self.azar.choice((7, 10, 14)), self.azar.choice((0, 0.5, 1, 2, 4))
                    for k in range(240 // PASO):
                        if m.mem[ESTADO] & 0x7F != 3 or m.mem[ETAPA] != etapa:
                            break
                        quieto = m.mem[JUGADOR] & 0x7F == 0x1F or m.mem[0xE03D]
                        b = GAS if quieto else self.decide()
                        a = m.libre
                        self.anda(PASO, b)
                        s += m.vel * (m.libre - a) / 32500000
                    if m.mem[ESTADO] & 0x7F == 5:
                        continue
                    (pasa if m.mem[ESTADO] & 0x7F != 3 or m.mem[ETAPA] != etapa else sale).append((s + m.vel / 400, m.guarda(), self.teclas, m.cuadro, madre))
            if pasa:
                _, e, self.teclas, _, _ = min(pasa, key=lambda x: x[3])
                m.recupera(e)
                return
            sale.sort(key=lambda x: -x[0])
            vivos, hijas = [], [0] * 9
            for x in sale:
                if len(vivos) < 5 and hijas[x[4]] < (5 if madre == 0 else 2):
                    hijas[x[4]] += 1
                    vivos.append(x[:3])
            print("   quedan %d s, %s" % (m.mem[TIEMPO], " ".join("%.1f" % x[0] for x in vivos)), flush=True)

    def anda(self, n, bits):
        self.m.pulsa_bits(bits)
        self.m.vueltas(n)
        if self.teclas and self.teclas[-1][1] == bits:
            self.teclas[-1][0] += n
        else:
            self.teclas.append([n, bits])

    def sigue(self, salida):
        """Repite lo que haya hasta la ultima etapa empezada antes de perder."""
        m, antes = self.m, None
        _, teclas = lee(salida)
        with open(salida, encoding="utf-8") as f:
            notas = [ln.strip() for ln in f if ln.startswith("# cuadro") and "estado 5" not in ln]
        tope = int(notas[-1].split()[2][:-1])
        for n, v in teclas:
            if m.cuadro + n > tope:
                break
            self.anda(n, v)
        self.notas = notas[:-1]

    def juega(self, salida, sigue=False):
        m = self.m
        m.enciende()
        m.empieza(self.nivel)
        if sigue:
            self.sigue(salida)
        veces = int(sigue)
        antes, hechos, rec, choques, ch = None, m.mem[RECORRIDO], m.mem[RECORRIDO], 0, False
        while hechos < self.recorridos:
            st = m.mem[ESTADO] & 0x7F
            e = (m.mem[NIVEL] & 3, m.mem[RECORRIDO], m.mem[ETAPA], st)
            if e != antes:
                self.notas.append("# cuadro %d: nivel %d, recorrido %d, etapa %d, estado %d, %d puntos, %d s, %d choques" % (m.cuadro, e[0] + 1, e[1] + 1, e[2], st, m.puntos(), m.mem[TIEMPO], choques))
                print(self.notas[-1], flush=True)
                antes = e
                self.guarda(salida)
                if st == 3:
                    if self.punto[1] and e != self.punto[1]:
                        veces = 0
                    self.punto = (m.guarda(), e, [list(t) for t in self.teclas], list(self.notas), choques)
            c = m.mem[JUGADOR] & 0x7F == 0x1F
            choques += c and not ch
            ch = c
            if st == 5 or st < 3:
                veces += 1
                print("PERDIDA: otra vez la etapa, intento", veces, flush=True)
                assert veces < 20
                e0, antes, self.teclas, self.notas, choques = self.punto
                m.recupera(e0)
                self.punto = (e0, antes, [list(t) for t in self.teclas], list(self.notas), choques)
                self.ruido = 0.4 * veces
                self.anda(veces, 0)
                continue
            if m.mem[RECORRIDO] != rec:
                rec, hechos = m.mem[RECORRIDO], hechos + 1
            if st == 3 and not m.mem[FASES] and veces:
                self.apura(veces)
            elif st == 3 and not m.mem[FASES] and not c and not m.mem[0xE03D]:
                self.anda(PASO, self.decide())
            else:
                self.anda(4, GAS if st == 3 else 0)
        self.anda(60, 0)
        self.guarda(salida)
        print("fin:", m.puntos(), "puntos", m.cuadro)

    def guarda(self, salida):
        with open(salida, "w", encoding="utf-8", newline="\n") as f:
            f.write("# nivel %d\n" % self.nivel + "\n".join(self.notas) + "\n" + "\n".join("%d %d" % tuple(t) for t in self.teclas) + "\n")


def lee(fichero):
    with open(fichero, encoding="utf-8") as f:
        t = f.read().split("\n")
    return int(t[0].split()[-1]), [tuple(int(x) for x in ln.split()) for ln in t if ln.strip() and ln[0] != "#"]


def repite(m, partida):
    """Desde el rotulo de Sega, con esas teclas. Un paso por cuadro: devuelve los bits apretados."""
    nivel, teclas = partida
    m.empieza(nivel)
    for n, v in teclas:
        m.pulsa_bits(v)
        for _ in range(n):
            m.vueltas(1)
            yield v


if __name__ == "__main__":
    Jugador(int(sys.argv[2]), int(sys.argv[3])).juega(sys.argv[1], "sigue" in sys.argv)
