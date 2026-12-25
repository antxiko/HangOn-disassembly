# La carretera

El MSX no sabe dibujar una carretera. Así lo hace este juego.

**1. Un lienzo.** En la mitad de abajo de la pantalla, cada casilla lleva una letra distinta. Así se puede pintar punto a punto.

**2. Solo se pintan los bordes.** El asfalto y la hierba se pintan una vez, al empezar la etapa (`colorea_carretera`, 0x5D3F); los bordes, sin parar (`pinta_bordes`, 0x5A19).

![los bordes en una recta](../imagenes/bordes_en_recta.png)

**3. La recta** son 80 números por lado: dónde cae el borde en cada línea.

**4. La curva** es otra tira de 80 números, que se suma. Hay tres, ya calculadas en el cartucho, de más floja a más cerrada:

![las tres curvas](../imagenes/carretera_las_tres_curvas.png)

**5. Entrar en la curva** es dejar resbalar esa tira desde el horizonte, línea a línea (`tramo_entra`, 0x60C9):

![entrando en una curva](../imagenes/carretera_entrando_en_curva.png)

**6. El movimiento** son las rayas rojas y blancas, cuatro dibujos que se turnan:

![las rayas](../imagenes/rayas.gif)

**7. La carretera no se mueve de lado: se mueve la moto.** Lo que corre en las curvas es el horizonte.

## Va a trompicones

Las motos, el marcador y el sonido van a 60 cuadros por segundo. La carretera, con lo que sobra: unas **siete veces por segundo** con la pista vacía y **tres o cuatro** con tráfico.

Y avanza **una vez por pintada**, mientras que el reloj no para. Así que con tráfico, a la misma velocidad, **recorres la mitad**.

*Esto lo hemos medido solo en nuestro emulador.*
