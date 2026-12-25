# Secretos y fallos

## La luna que sonríe

![la luna](../imagenes/lunas.png)

En la etapa de noche, la luna crece con cada recorrido (`DATA_lunas`, 0x847B). En el primero no hay. En el octavo está llena, y **tiene cara**:

![la luna llena](../imagenes/luna_llena.gif)

![la noche del octavo recorrido](../imagenes/etapa_4_recorrido_8_luna_llena.png)

## La voz que nadie ha oído

Está en [EL SONIDO](EL-SONIDO.html), y allí se puede oír.

## Los niveles no son los que escribió

El cartucho lleva escrito un orden de recorridos para cada nivel. Al ir a buscarlo, el programa **avanza la mitad de lo que debe** (en 0x6EE8): cuenta entradas donde hay que contar bytes.

| Nivel | Lo escrito | Lo que se corre |
|---|---|---|
| 1 | 1 2 3 4 5 6 7 8 | 1 2 3 4 5 6 7 8 |
| 2 | 4 5 6 7 8 2 1 3 | 5 6 7 8 **4 5 6 7** |
| 3 | 6 7 8 2 1 3 4 5 | 4 5 6 7 8 2 1 3 |

El nivel 2 repite recorridos, en el 3 se corre lo del 2, y **la lista del 3 no la ha leído nadie**.

## Llegar sin tiempo

Con el reloj a cero la partida no acaba hasta que la moto **se para**. Si alcanzas el GO! con lo que le queda de inercia, sigues.

## Las nubes

![las nubes](../imagenes/nubes.png)

Solo salen en la meta. En la carrera, el cielo está vacío; y el horizonte no aparece hasta la primera curva.

## Más fallos

- Si pasas de **9.999.990 puntos**, el marcador vuelve a cero.
- Las curvas más flojas están previstas y **les falta su tabla**: el programa leería otra cosa. Ningún recorrido las usa.
- En un MSX con la ranura del cartucho ampliada, el juego mira mal en qué subranura está. Leído en el programa, sin probar.

*El marcador a tope y la llegada sin tiempo los hemos comprobado cambiando la memoria.*
