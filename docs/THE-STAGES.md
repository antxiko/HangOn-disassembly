# The stages

## The five landscapes

They always come in the same order. The horizons, whole:

**1. Circuit**

![the circuit](imagenes/etapa_1.png)

![its horizon](imagenes/fondo_1_circuito.png)

**2. Seaside**

![the seaside](imagenes/etapa_2.png)

![its horizon](imagenes/fondo_2_playa.png)

![playing](imagenes/etapa_2_playa.gif)

![the checkpoint](imagenes/control_de_la_2_a_la_3.gif)

**3. Monument Valley**

![Monument Valley](imagenes/etapa_3.png)

![its horizon](imagenes/fondo_3_valle.png)

![playing](imagenes/etapa_3_valle.gif)

![the checkpoint](imagenes/control_de_la_3_a_la_4.gif)

**4. The city, at night**

![the city](imagenes/etapa_4.png)

![its horizon](imagenes/fondo_4_ciudad.png)

![playing](imagenes/etapa_4_ciudad.gif)

![the checkpoint](imagenes/control_de_la_4_a_la_5.gif)

**5. The circuit again, and the goal**

![the last one](imagenes/etapa_5.png)

![its horizon](imagenes/fondo_5_final.png)

![playing](imagenes/etapa_5_final.gif)

## The five layouts

The road is separate from the landscape, and in the whole game there are only **five**. The names are ours. There are no hills.

The game keeps no plan: it keeps "straight", "enter a bend", "hold it", "leave it". The shape and the lengths are its own; **how many degrees each bend turns is our choice**.

### A

Right and, straight into it, a sharp left.

![layout A](imagenes/trazado_A.png)

### B

A sharp left and, straight into it, right.

![layout B](imagenes/trazado_B.png)

### C

A sharp right, a straight and a sharp left. The longest.

![layout C](imagenes/trazado_C.png)

### D

A sharp left and, straight into it, a sharp right.

![layout D](imagenes/trazado_D.png)

### E

A short right and, straight into it, a long sharp left.

![layout E](imagenes/trazado_E.png)

## The eight courses

They are those five, **shuffled**. 7 and 8 are identical, byte for byte.

### Course 1: A B C D E

![course 1](imagenes/recorrido_1.png)

### Course 2: A B D E C

![course 2](imagenes/recorrido_2.png)

### Course 3: D B E A C

![course 3](imagenes/recorrido_3.png)

### Course 4: E B A D C

![course 4](imagenes/recorrido_4.png)

### Course 5: C B D A E

![course 5](imagenes/recorrido_5.png)

### Course 6: A B D C E

![course 6](imagenes/recorrido_6.png)

### Course 7: B A D E C

![course 7](imagenes/recorrido_7.png)

### Course 8: B A D E C

![course 8](imagenes/recorrido_8.png)

## The levels

**They only change the order.** Not the time, nor the bends, nor the other bikes.

| Level | You race |
|---|---|
| 1 | 1 2 3 4 5 6 7 8 |
| 2 | 5 6 7 8 4 5 6 7 |
| 3 | 4 5 6 7 8 2 1 3 |

Level 2 repeats three. It is not what the author wanted: it is [a bug](SECRETS-AND-BUGS.html).

The tightest stage is the standing start in courses 7 and 8, with layout B. Our searcher only gets through after many attempts.
