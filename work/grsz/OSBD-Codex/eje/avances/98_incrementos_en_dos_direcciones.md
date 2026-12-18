# Incrementos en filas y en tiempo cerca de un corte óptimo

**13 de diciembre de 2026.** Encerramos los incrementos de un libre de Poisson entre dos sistemas estacionarios de pendientes próximas. La comparación usa las cotas de [90, §2], con las pendientes de las filas de entrada elegidas para ventanas mucho menores que la altura total. Servirá tanto para variar primeras longitudes de los tableaux como para desplazar épocas de salto a lo largo de un perfil.

## 1. Enunciado

Supongamos $\ell^{3/2}\le m\le\ell^2$, $T=m\ell$, $\Lambda=\log(2+\ell)$. Definimos
$$
 \begin{gathered}
 D=\sqrt\ell,\qquad H=\lfloor\ell^{1/100}\rfloor,\qquad
    B_0=D\ell^{1/4000},\qquad
       e=\ell^{-1/80},\qquad \beta=1+1/D .
 \end{gathered}
$$
Sean $X_a(t)$ el libre en las primeras $a$ filas en $[0,t]$ e $Y_a(t)$ el de las filas $a,\ldots,m$ en $[t,T]$, con las dos convenciones laterales en $t$. El déficit de una cadena es el libre total menos su peso. Escribimos $K$ en las cotas por una constante por una potencia fija de $\Lambda$, que puede cambiar entre fórmulas. Para todo $A>0$ las siguientes propiedades se verifican simultáneamente salvo fallo de probabilidad $O_A(\ell^{-A})$.

* En cualquier cadena de déficit $\le B_0$, todo grupo de $d\ge H/2$ filas consecutivas tiene, para cualquier elección compatible de los cortes como en [90, §2], una duración $v$ con
$$
 \left|\frac v{\ell d}-1\right|\le
      K\left(d^{-1/3}+\ell^{-1/60}+\sqrt{B_0/(d D)}\right).     \tag{1}
$$
La afirmación vale también para $d\ge M_0=\lceil\Lambda^{C_0}\rceil$ si el déficit es $\le D\Lambda^{C'}$ para $C'$ fijo y $C_0$ suficientemente grande según $A,C'$, sustituyendo $B_0$ por esa tolerancia.
* Para $a\ge\ell^{1/4}$ y $t$ en la zona $|t/(\ell a)-1|\le e$, se tiene
$$
  \left|X_{a+n}(t)-X_a(t)-nD\right|
          \le K D\sqrt n,\qquad 1\le n\le 10 H,\quad a+n\le m,   \tag{2}
$$
$$
  \left|X_a(t+u)-X_a(t)-\beta u\right|
          \le K(1+\sqrt u),\qquad 0\le u\le \ell H,\quad t+u\le T.
                                                                    \tag{3}
$$
En $Y$ se usa la misma afirmación en orden inverso en las filas y el tiempo. La zona en (2)–(3) admite la multiplicación de $e$ por cualquier constante fija ajustando las constantes en la prueba. En particular en un corte tras $a$ filas de una cadena de déficit $\le B_0$, si $a,m-a\ge 2\ell^{1/4}$, el tiempo de corte se encuentra en la zona de ambas caras $X_a,Y_{a+1}$ por (1).

## 2. Cadenas con déficit pequeño

En cualquier grupo de filas con sus cortes heredados el déficit respecto del libre local está acotado por el de la cadena entera, por reemplazo. Volvemos a [90, (3)] tomando una tolerancia $B$ igual a la de cada afirmación. Se comparan con la tangente de la duración media del tramo de $j$ filas las partes que deja el de $i\ge j/4$ filas y el tramo de $j$ entero. Se agrega $B$ en la desigualdad del peso inferior del tramo entero. El error en $|\sqrt{\theta_i/\theta}-1|$ pasa a ser
$$
                  K(j^{-1/3}+\ell^{-1/60})+C\sqrt{B/(jD)}.
$$
Por la misma sucesión de grupos decrecientes en razón geométrica, la suma de estos errores hasta el grupo deseado queda acotada por el lado derecho de (1), con $B$ en vez de $B_0$. Es $o(1)$ en ambos rangos para $C_0$ grande en el segundo. Las pendientes permanecen en el dominio de las tangentes y la multiplicación de los cocientes prueba (1).
## 3. Forzar la salida por el eje apropiado

En los mismos relojes de las filas ponemos los dos sistemas $F^\pm$ de [91, §1] con parámetros
$$
                  \lambda_\pm=1+(1\pm C_2 e)/D
$$
para $C_2$ fijo suficientemente grande. En esa construcción los incrementos temporales de cada salida son Poisson de la tasa correspondiente. En un tiempo determinista las diferencias entre filas sucesivas son independientes y de ley geométrica como en [91, (1)]. Para recordarlo, en la prueba por inversión el reloj de aumentos de $F_i$ hasta el tiempo fijado es independiente de la diferencia terminal $F_i-F_{i-1}$, que en orden invertido es el estado inicial. Por inducción la historia de los aumentos de $F_{i-1}$ es independiente de las diferencias terminales hasta esa fila. Con la diferencia inicial y el reloj nuevos, ambos independientes, se conserva la independencia al agregar la fila. Esto da también la afirmación para $i=1$ partiendo de la fuente de Poisson y coincide con [67, §2].

Para todos los $a\ge\ell^{1/4}$ y los tiempos $t$ de la malla entera completada con $T$ con $|t/(\ell a)-1|\le C_3 e$, $C_3$ fijo suficientemente grande y $C_2\ge 10(C_3+1)$, tenemos, salvo fallo de potencia arbitraria,
$$
     F_a^\pm(t)\ge\lambda_\pm t+a/(\lambda_\pm-1)
                                       -K D\sqrt a.
$$
En efecto se suman la altura inicial y el conteo de la salida, sin pedir su independencia, y se usa Chernoff y unión. Las estimaciones usadas para una suma de $r$ geométricas de media $1/(\lambda_\pm-1)$ tienen error $\le C_A D(\sqrt{r\Lambda}+\Lambda)$ con el fallo pedido. Esto se deduce de la cota $C D^2 x^2$ para el logaritmo de la transformada de una geométrica centrada en $|x|\le c/D$, como en [94, (3)]. Denotando por $\mathcal T(t)=\beta t+aD$ la tangente, el exceso de la parte determinista es
$$
        \lambda_\pm t+a/(\lambda_\pm-1)-\mathcal T(t)
         =aD\left(\pm C_2 e\left(\frac{t}{a\ell}-1\right)
                              +\frac{C_2^2 e^2}{1\pm C_2 e}\right)
         \ge c C_2^2 e^2 a D.                                   \tag{4}
$$

Una trayectoria de $F^+$ que empieza con el valor inicial en la fila $j$ vale a lo sumo
$$
       \frac{jD}{1+C_2 e}+K D\sqrt a+\beta t+(a-j+1)D
                      +K D(a^{1/3}+a\ell^{-1/30}).
$$
Se usaron las cuentas iniciales y [90, (2)] sin la pérdida cuadrática. Esto es $\le\mathcal T(t)+o(e^2 aD)$ por los exponentes. Para $F^-$, una trayectoria que usa la fuente hasta tiempo $v\le t$ vale a lo sumo
$$
       \lambda_-v+K D\sqrt a+\beta(t-v)+a D
                        +K D(a^{1/3}+a\ell^{-1/30})
           \le\mathcal T(t)+o(e^2 a D).
$$
La cuenta de la fuente es simultánea por Chernoff en tiempos enteros y redondeo. La representación como máximo de esas dos clases de trayectorias se sigue de la recurrencia de [91, §1], permitiendo recorrer tiempo en la fuente y entrar en las filas sin costo, o tomar un valor inicial y continuar en las filas. Comparando con (4), se fuerza la entrada desde la fuente para $F^+$ y desde los valores iniciales para $F^-$.
## 4. Cruce y estimaciones

Para $a,a+n$ enteros y $t$ en la malla anterior en la zona ampliada de §3, intercambiando colas en un encuentro,
$$
      F^+_{a+n}(t)-F^+_a(t)\ \le X_{a+n}(t)-X_a(t)
                             \le F^-_{a+n}(t)-F^-_a(t).
$$
En efecto una trayectoria de $F^+$ a $a+n$ comienza en la fuente por debajo de la libre a $a$ y termina encima, mientras una de $F^-$ a $a$ comienza en una fila a altura mayor o igual a la de origen de la libre a $a+n$ y termina debajo. Son comparaciones en la rejilla de marcas descrita en [97, §4]. La misma regla, con el orden de los extremos intercambiado, da para dos tiempos de la malla en la zona
$$
       F^-_a(t+u)-F^-_a(t)\ \le X_a(t+u)-X_a(t)
                               \le F^+_a(t+u)-F^+_a(t).
$$
Para la desigualdad derecha se cruza la trayectoria de la fuente a $(t,a)$ con la libre a $(t+u,a)$, para la izquierda la que entra desde los valores iniciales y llega a $(t+u,a)$ con la libre a $(t,a)$.

Por las leyes del §3 y Chernoff con unión polinómica tenemos errores $K D\sqrt n$ en las diferencias de filas de $F^\pm$ frente a $nD/(1\pm C_2e)$ y $K(1+\sqrt u)$ en las de tiempo frente a $\lambda_\pm u$, simultáneamente para los datos de la malla de (2)–(3), ampliando por dos unidades los rangos temporales. Las diferencias de medias respecto de las propuestas en (2)–(3) son $O(nDe)$ y $O(ue/D)$, absorbibles porque $e\sqrt H=o(1)$. Todos los datos pertenecen a la zona ampliada, pues $H/a=o(e)$. El redondeo entero en ambos sentidos completa el resultado por monotonía en el tiempo. En particular la oscilación en una unidad es $O(K)$ allí. Como se trata de eventos expresados sólo con los libres originales, las estimaciones de fallo valen en su propia ley.
