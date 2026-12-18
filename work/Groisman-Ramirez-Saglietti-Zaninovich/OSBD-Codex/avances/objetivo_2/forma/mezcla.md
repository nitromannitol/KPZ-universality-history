# Dos copias, mezcla espacial y actividad

**Sin (CU).** Sea $K$ un compacto de pendientes interiores. Sean $\eta$ los gradientes ordinarios en equilibrio, $r$ su media, $c=v'(r)$, $j=v(r)$, $f_i=1+\eta_i^+$. Para una ventana $I\subset[-l/4,l/4]$ de $m$ gradientes y $E=\{i:|i|\ge l\}$, si $F$ es Lipschitz con constante $L$ en la distancia $\ell^1$,
$$
 \begin{aligned}
   \left\|\mathbb E[F(\eta_I)\mid\eta_E]-\mathbb E F(\eta_I)\right\|_1
                                 &\le C L m/\sqrt l,\\
          \left\|\sum_{i=1}^n(f_i-j)\right\|_2
                                 &\le C_\epsilon n^{1/2+\epsilon}
                                           \qquad(\epsilon>0).
 \end{aligned}
 \tag{MezclaLibre}
$$
La primera línea es la escala de [G, §12, (Mix)](../../../notas/G/OSBD_RepQ_mejora_polinomica.md). La segunda necesita ganar frente a una suma directa de ese control. Usamos la comparación de orígenes en las unidades de [escalas](escalas.md).

## 1. Comparar mediante inclinaciones opuestas

Consideremos dos entradas ordinarias a pendiente $r$ con cualquier acoplamiento independiente de los relojes futuros que comparten durante $T\ge1$. Sean $\eta^1,\eta^2$ sus gradientes finales, $B=B_T$, $R=R_T$. Para todo intervalo $J$ de longitud $\le R+1$ y $p\ge1$ fijo,
$$
              \left\|\sum_{i\in J}|\eta_i^1-\eta_i^2|\right\|_p
                              \le C_p B .
 \tag{DosEntradas}
$$
En efecto se usan entradas auxiliares a $z_\pm=r\pm a/B$, $a$ grande con $a\le B^\delta$ como en [puentes §1](puentes.md). Las elegimos con la ley estacionaria conjunta ordenada de [límite de colas §1](limite_colas.md), independientemente de las entradas originales, y usamos los relojes comunes. Todos los orígenes en el corte inicial de los dos equilibrios originales para los destinos que definen $J$ quedan estrictamente entre los de $z_+$ por la izquierda y los de $z_-$ por la derecha, salvo probabilidad $C_q a^{-q}$ para cada $q$ fijo. Basta usar los destinos extremos, (RadioInclinado) y el confinamiento en equilibrio de [escalas §3](escalas.md), con $A=w_{a/B}/w_{1/B}\ge d a^\alpha$ en el control de las dos entradas originales. Por intercambio de las opciones entre dos salidas consecutivas se concluye que
$$
               \eta_i^{z_-}\le \eta_i^1,\eta_i^2\le\eta_i^{z_+}
                              \qquad(i\in J)
 \tag{EntreDos}
$$
en ese éxito. El orden se refiere a $\eta_i=h_{i-1}-h_i$.

En el éxito la suma en (DosEntradas) está mayorada por la diferencia de las sumas en las dos pendientes auxiliares, de norma $p$ a lo sumo $C_p(1+a)B$ por (DifusivoLibre). Se usa el primer éxito entre $a$ diádicos desde una constante grande hasta $B^\delta$, con una norma doble y el costo del fallo anterior. En el último fallo basta la norma doble $O_p(R+1)$ de la suma cruda. Los tiempos acotados se incluyen por (GradExp). Esto demuestra (DosEntradas). Si las entradas tienen además ley conjunta invariante en espacio, promediar en $J$ da
$$
                     \mathbb E|\eta_i^1-\eta_i^2|\le C/B.
$$

## 2. Telescopio de la dependencia

Tomamos el mayor $T$ diádico con $R_T\le l/32$ para $l$ suficientemente grande. Por (Reloj), $R_T\asymp l$. Para $s=T,T/2,\ldots,1$ tomamos una entrada ordinaria independiente al tiempo $-s$ y la propagamos hasta cero por los relojes verdaderos. Sea $Y_s$ el vector de gradientes resultante. Se pueden elegir todas las entradas independientes entre sí y de la construcción estacionaria. Para cualquier $g$ de la configuración exterior acotada en módulo por uno sea
$$
        D_s=\mathbb E[F((Y_s)_I)(g(\eta_E)-\mathbb E g(\eta_E))] .
$$
Por (DosEntradas) y traslación podemos reemplazar $Y_T$ por $\eta$ a costo $C Lm/B_T$. Explicamos para $2\le s\le T$ el paso de [G, (TelM)] a estas escalas.

Se trasladan simultáneamente los sitios interiores y exteriores por todos los $x$ enteros entre cero y $\lfloor R_s\rfloor$. Para las salidas $Y_s,Y_{s/2}$ sustituimos por una copia los relojes de $[-s,0]$ **fuera** del tubo $|i-cu|\le l/2$ a tiempo $u$. Para el exterior sustituimos por otra copia los relojes **dentro** de él. Las nuevas salidas interiores y el nuevo exterior son independientes y cada uno conserva su ley, luego la diferencia de covarianzas después de sustituir es cero. Para todas las traslaciones a la vez las variables relevantes permanecen iguales salvo costo $C_q(R_s/l)^{2q}$, a cualquier $q$ fijo. En efecto los destinos extremos, incluyendo los vecinos previos que se usan para cada gradiente, admiten el confinamiento de [escalas §3](escalas.md) con radio $l/10$ antes y después en cada ambiente. Para los dos semiejes exteriores se usan los dos sitios más cercanos al tubo. Por ordenamiento de caminos se conserva algún óptimo por destino en cada ambiente, lo que da igualdad de alturas al usar la misma entrada en la sustitución. En el caso de $Y_{s/2}$ se usa su propio tiempo inicial y $R_{s/2}\asymp R_s$.

En el fallo, al restar las dos pruebas de los horizontes con el mismo exterior, el costo sumado en $x$ es a lo sumo
$$
                     2L\sum_{i\in I}\sum_{x=0}^{\lfloor R_s\rfloor}
                               |Y_s(i+x)-Y_{s/2}(i+x)|
$$
en cada versión. Su segunda norma es $\le C Lm B_s$ por (DosEntradas) en la duración $s/2$, subdividiendo en una cantidad acotada de intervalos. Cauchy–Schwarz y el promedio en $x$ dan $|D_s-D_{s/2}|\le C_q Lm B_s^{-1}(R_s/l)^q$. Para $s=1$ se compara con una entrada independiente a tiempo cero, con el mismo cálculo de tubos y los momentos de un sitio. Sumar con $q=2$ usando (Reloj) y $B_s=\sqrt{R_s}$ da la primera línea de (MezclaLibre) por dualidad.


## 3. Covarianza de dos actividades

A distancia $d$ grande fijamos un parámetro $0<\gamma<1/8$ arbitrariamente pequeño y tomamos $B=d^{1/2-\gamma}$, $T=t_r(B)$, $a=B^{\gamma}$ dentro del rango de §1. A ambos sitios, condicionando en el perfil $\mathcal F$ al inicio de esa losa, se cumple
$$
                   \|\mathbb E[f_i-j\mid\mathcal F]\|_2
                                     \le C_\gamma a/B .
$$
En efecto se compara con las mismas dos entradas auxiliares independientes de $\mathcal F$, para las que la actividad media condicional es $v(z_\pm)$, y $|v(z_\pm)-j|\le a/B$. Se usa (EntreDos), la monotonía de la actividad y la cuarta norma acotada de los tres valores para el fallo, que puede hacerse menor que cualquier potencia de $d$.

Para $i=0,d$ se conserva en cada cálculo sólo el tubo de radio $d/4$ en torno a la característica correspondiente, usando dos copias independientes de los relojes para el resto. Las dos nuevas actividades son independientes dado $\mathcal F$, de iguales medias condicionales respectivas. En cada cálculo el valor permanece igual con la excepción de costo menor que cualquier potencia de $d$ por confinamiento de las dos alturas en todos los ambientes, pues $d/R=d^{2\gamma}$. Hölder y las cotas de los sitios controlan el error en la media del producto. Así
$$
                |\operatorname{Cov}(f_0,f_d)|
                          \le C_\gamma d^{-1+3\gamma}.
$$
Sumar las covarianzas y escoger $\gamma$ suficientemente chico prueba la segunda línea. El resultado usa dos estimaciones de la media condicional, una en cada extremo.

