"""Lo que se comprueba ejecutando el cartucho. Hace falta la BIOS (tools/maquina.py): sin ella, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
os.chdir(RAIZ)
import espejo  # noqa: E402
import formatos as F  # noqa: E402
import jugador  # noqa: E402
import sonidos  # noqa: E402
from maquina import CLASE, ESTADO, ETAPA, FASES, JUGADOR, MARCHA, NIVEL, PUNTOS, RECORD, RECORRIDO, TIEMPO, TRAMO, VEL, Maquina  # noqa: E402


def partida(n):
    return jugador.lee(os.path.join(RAIZ, "tools", "partidas", n + ".txt"))


def corre(n, para):
    """Repite una partida hasta que `para(m)`."""
    m = Maquina()
    m.enciende()
    for _ in jugador.repite(m, partida(n)):
        if para(m):
            return m
    raise AssertionError("no llega")


class Partidas(unittest.TestCase):
    """Con las teclas y sin tocar la memoria: ocho recorridos seguidos de cada nivel."""

    def juega(self, nivel):
        m = espejo.Espejo()
        m.enciende()
        vistos = []

        def pasos():
            for _ in jugador.repite(m, partida("nivel_%d" % nivel)):
                e = (m.mem[NIVEL] & 3, m.mem[RECORRIDO], m.mem[ETAPA], m.mem[ESTADO] & 127)
                if not vistos or vistos[-1] != e:
                    vistos.append(e)
                yield 0
        n, malos, _ = espejo.coteja(pasos(), m)
        self.assertEqual(malos, 0)
        self.assertGreater(n, 3000)
        r = nivel - 1
        self.assertEqual([v for u, v in zip(vistos, vistos[1:]) if u[3] == 3 and v[3] == 4], [(r, c, 5, 4) for c in range(8)])
        self.assertNotIn(5, [v[3] for v in vistos])
        self.assertEqual((m.mem[NIVEL] & 3, m.mem[RECORRIDO]), (min(r + 1, 2), 0))
        self.assertEqual(m.mem[0xE069], 48 if nivel == 3 else 50)      # los segundos de premio, tras el nivel 3
        return m

    def test_nivel_1(self):
        self.juega(1)

    def test_nivel_2(self):
        self.juega(2)

    def test_nivel_3(self):
        self.juega(3)

    def test_rotulo_menu_y_muestra(self):
        m = espejo.Espejo()
        n, malos, _ = espejo.coteja(espejo.solo(m, 9000), m)
        self.assertEqual(malos, 0)
        self.assertGreater(n, 2000)


class Reglas(unittest.TestCase):
    """Con la memoria tocada para llegar antes, o sin tocar nada."""

    def test_sin_tocar_nada(self):
        """180 cuadros... 174 y tres de 51 de semaforos, 50 segundos de 60 cuadros, y el fin."""
        m = Maquina()
        m.enciende()
        m.empieza()
        k = 0
        while m.mem[ESTADO] == 0x83:
            m.vueltas(1)
            k += 1
        self.assertAlmostEqual(k, 174 + 3 * 51 + 51 * 60, delta=5)
        self.assertEqual(m.mem[ESTADO] & 127, 5)

    def test_sin_tiempo_aun_se_pasa_el_control(self):
        def cerca(m):
            return m.mem[ETAPA] == 1 and m.mem[TRAMO] == 0x74 and m.mem[0xE2AB] > 130 and m.mem[0xE2A0] == 0x97
        m = corre("nivel_1", cerca)
        m.mem[TIEMPO], m.mem[0xE04B] = 0, 1
        m.pulsa("espacio")
        for _ in range(400):
            m.vueltas(1)
        self.assertEqual((m.mem[ETAPA], m.mem[ESTADO]), (2, 0x83))
        self.assertGreater(m.mem[TIEMPO], 30)

    def test_puntos_al_tope(self):
        m = corre("nivel_1", lambda m: m.vel > 200)
        m.mem[PUNTOS], m.mem[PUNTOS + 1], m.mem[PUNTOS + 2] = 0x98, 0x99, 0x99
        m.vueltas(120)
        self.assertEqual(m.puntos(RECORD), 9999990)
        self.assertLess(m.puntos(), 1000)                              # los de la partida vuelven a cero

    def test_topes_de_marcha(self):
        for g, tope in ((0, 116), (1, 206)):
            m = corre("nivel_1", lambda m: not m.mem[FASES])
            m.pulsa("espacio")
            v = 0
            for _ in range(1500):
                m.mem[MARCHA], m.mem[TRAMO], m.mem[0xE032], m.mem[TIEMPO], m.mem[0xE062] = g, 1, 200, 50, 0
                m.vueltas(1)
                v = max(v, m.vel)
            self.assertEqual(v, tope)

    def test_derrape(self):
        """Torcer hacia dentro de una curva fuerte: derrapa desde 248 km/h."""
        for v, d in ((247, 0), (248, 1)):
            m = corre("nivel_1", lambda m: m.mem[CLASE] == 1 and m.mem[JUGADOR] == 0x9E)
            m.pulsa("espacio", "izquierda")
            m.pw(VEL, 200)
            m.vueltas(2)
            for _ in range(6):
                m.pw(VEL, v)
                m.mem[0xE045] = 0
                m.vueltas(1)
                if m.mem[0xE040]:
                    break
            self.assertEqual(bool(m.mem[0xE040]), bool(d), v)

    def test_pausa(self):
        m = Maquina()
        m.enciende()
        m.empieza()
        m.vueltas(400)
        t = m.mem[TIEMPO]
        m.pulsa("stop")
        m.vueltas(3)
        m.pulsa()
        self.assertTrue(m.mem[0xE004])
        m.vueltas(300)
        self.assertEqual(m.mem[TIEMPO], t)
        m.pulsa("stop")
        m.vueltas(3)
        self.assertFalse(m.mem[0xE004])

    def test_la_carretera_va_por_pasadas(self):
        """Lo que avanza la carretera por cuadro depende de lo cargada que este la pantalla, no solo de la velocidad."""
        def lineas(rivales):
            m = corre("nivel_1", lambda m: m.mem[TRAMO] == 0x01 and m.vel > 90)
            m.pulsa("espacio")
            s = 0
            for _ in range(600):
                m.mem[TRAMO], m.mem[0xE032], m.mem[TIEMPO], m.mem[0xE062], m.mem[0xE05F], m.mem[0xE03D] = 1, 200, 50, rivales, rivales, 0
                m.pw(VEL, 290)
                a = m.w(0xE034)
                m.vueltas(1)
                d = (m.w(0xE034) - a) & 0xFFF
                s += d
            return s / 256
        solo, con = lineas(0), lineas(1)
        self.assertGreater(solo, 1.5 * con)

    def test_orden_por_nivel(self):
        """0x6EE8 avanza cuatro entradas por nivel, no ocho: los ocho ultimos punteros no se leen."""
        m = corre("nivel_1", lambda m: not m.mem[FASES])
        g, t = m.guarda(), [F.W(0xAA15 + 2 * i) for i in range(24)]
        for n in range(3):
            for c in range(8):
                m.recupera(g)
                m.mem[NIVEL], m.mem[RECORRIDO], m.mem[0xE033] = n, c, 0
                m.hasta(0x6EFE)
                self.assertEqual(m.z.de, t[4 * n + c], (n, c))
        self.assertEqual([t.index(t[4 * 1 + c]) + 1 for c in range(8)], [5, 6, 7, 8, 4, 5, 6, 7])
        self.assertEqual([t.index(t[4 * 2 + c]) + 1 for c in range(8)], [4, 5, 6, 7, 8, 2, 1, 3])

    def test_la_luna(self):
        import pinta
        for c in range(8):
            p = pinta.Pintor()
            p.fondo_de_etapa({0xE015: 4, 0xE029: c, 0xE06E: 0, 0xE06F: 0}.get)
            self.assertEqual(p.v[0x390A], (0x61, 0x85, 0x86, 0x87, 0x88, 0x89, 0x8A, 0x8B)[c])

    def test_voz_perdida(self):
        """La tercera voz que nadie toca dura lo mismo que las otras dos: 1792 cuadros la vuelta."""
        c, v = sonidos.partida()
        d, w = sonidos.partida(True)
        self.assertEqual((len(c) - v, len(d) - w), (1792, 1792))

    def test_byte_AAAB_de_otras_copias(self):
        """Con E6 en vez de 73 el tramo no existe: con las mismas teclas ya no se llega al control a tiempo."""
        rom = bytearray(F.ROM)
        rom[0x6AAB] = 0xE6
        m = Maquina(bytes(rom))
        m.enciende()
        vistos = set()
        for i, _ in enumerate(jugador.repite(m, partida("nivel_1"))):
            vistos.add(m.mem[TRAMO])
            if i == 3300:
                break
        self.assertIn(0xE6, vistos)
        self.assertEqual(m.mem[ETAPA], 1)

    def test_carreteras_por_segundo(self):
        """El bucle principal, que pinta los bordes, da pocas vueltas: la interrupcion se lleva casi todo el tiempo."""
        m = Maquina()
        m.enciende()
        n = 0
        for i, _ in enumerate(jugador.repite(m, partida("nivel_1"))):
            if i >= 3000:
                break
            n += i >= 1000 and m.quieta()
        self.assertTrue(20 < n < 200, n)


if __name__ == "__main__":
    unittest.main()
