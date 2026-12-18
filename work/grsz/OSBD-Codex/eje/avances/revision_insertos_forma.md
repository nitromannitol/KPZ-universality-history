# Segunda lectura de los insertos del tomo II

Cotejé únicamente los cambios de `precisar()` en [el editor](edicion_forma.py) (`9b33fb178b76456e`) con [el tomo](manuscrito_forma.md) (`0cefbd61c0388144`) y sus insumos. **Dictamen favorable, con una corrección local en la invocación de [113, (1)].** Las hipótesis impresas bastan en los usos examinados. No veo dependencia circular.

## Gradientes de [01, §2]

En la línea 571 cambiar $6n^{2/3}$ por $5n^{2/3}$. En [113, (1)] la partícula es $X_1=L+n-1$ y el centro $e=u+n+2\sqrt{nu}$. Si $L>u+8\sqrt{nu}$, se obtiene
$$
 X_1>e+6\sqrt{nu}-1\ge e+5n^{2/3}s,\qquad s=\sqrt u\,n^{-1/6}.
$$
Cuando $u+8\sqrt{nu}$ no es entero, su entero superior da un valor de $L$ que no alcanza el umbral impreso para $X_1$. Con el cambio, el mínimo del exponente sigue siendo de orden $n$.

La prueba de [M, Lema 5.2] con $n+1$ filas da la invariancia producto. Para $\eta=16\sqrt{n/u}\le1$ los gradientes iniciales multiplicados por $\eta$ tienen momento exponencial uniforme cerca de cero y la cota de la suma es dieciséis veces su media. La fuente supera estrictamente la suma inicial más el libre en el evento indicado, simultáneamente en todos los niveles. Al extraer antes en el vector mayor se toca un cero del menor. Así el proceso con fuente desde cero queda dominado por el ordinario y coincide al tiempo de prueba con el estacionario salvo fallo exponencial. La comparación es a tiempo determinista, suficiente tras Mecke. Para los tercios cortos se conserva la alternativa trivial del texto.

## (MC3) y puentes de [07, §1]

Los movimientos de Greene conservan la suma para cadenas disjuntas en posiciones, también con letras repetidas. La inversión de los dos órdenes preserva esas sumas. El registro uniforme dado el terminal da puentes condicionados al orden y al piso al fijar el exterior de las líneas, sin revelar relojes adicionales. [113, §6] incluye tanto los factores de diferencias logcóncavas como la marginalización requerida para la asociación.

Fijada la palabra, aumentar la cuenta izquierda adelanta cada salto y sólo ayuda al piso. Las duplicaciones se unen por sus fallos. Las secantes finales están a tiempos comparables con $n\lambda\ge n$, y el desplazamiento acotado de escalera cabe en su error. Para origen móvil se redondea primero el otro extremo por monotonía, se compara el origen desde los extremos enteros en sentido inverso y se resta en las sumas. Así (MC3) es simultánea para pares con origen común, incluido el origen elegido entre los admisibles. La potencia del módulo precede a $B$.

## (TRm) y orden lógico

El lema de [02, §2] usa sólo [07, (B3)] y [08, (2)] además de la geometría determinista. Puede preceder a [08, §5], (I) y (H). Con $d=\lceil\Lambda\rceil$ se pierde a lo sumo $\alpha M/8$ de margen y $h\ge\ell^{c/2}$ para $\ell$ grande. El encuentro mixto se fuerza por orden y la herencia conserva todas las marcas leídas. En el fallo de un borde basta sumar las piezas de ese borde. El desplazamiento por el extremo opuesto es $O((h/M')w_M)=O(w_h)$. Tras descartar la localización, el ensayo ampliado y el supremo residual leen filas disjuntas. Queda $K\delta^{1/8}$ con potencia independiente de $B$. La condición de medibilidad debe regir también en cada recorte, automática para los puntajes utilizados. El segundo signo de (C) usa el injerto aparte.

[04, (T)] se obtiene antes de aplicar [03, (8)]. La convención de [06] coincide con [M, (2.8)]. La remisión a [115, §4] para puntas seleccionadas se refiere a la comparación gráfica por [59, (4)] y [61, (1)]. El arranque de [115] requiere de [06] sólo las visitas completas. Las precisiones de parámetros en [115]–[116], [128] y [134] conservan ese orden de prueba.
