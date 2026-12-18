# Cortes anteriores a una celda temporal

## 1. Coordenadas y ley de las observaciones

Con las hipótesis de [pasado](pasado.md) ponemos
$$
        c=v'(\rho),\qquad c_I=\frac{v(\rho+\delta)-v(\rho)}{\delta}.
$$
Trabajamos en la fila cero en una ventana temporal que en unidades de longitud es $(0,R_0]$. Una celda $C=(a,a+R]$ en esa ventana corresponde al tiempo físico $(a/c,(a+R)/c]$. Ponemos $D=h^--h^+$ y
$$
      Z_C^{\rm t}=D_0(a/c)-D_0((a+R)/c),\qquad
      Z_C^{\rm s}=D_{-a}(0)-D_{-a-R}(0).
$$
Son la masa temporal y la espacial en el bloque $(-a-R,-a]$ del corte cero. Sus medias ordinarias son $\delta R c_I/c$ y $\delta R$, respectivamente. La orientación negativa en el bloque corresponde al orden físico de llegada de las unidades.

Para una marca en el tiempo $u$ se envían $A_0=(\eta_0^+)^+-(\eta_0^-)^+$ unidades de discrepancia según los gradientes previos, numeradas de uno a $A_0$. Una observación consiste en ambos perfiles de gradientes **antes de esa marca** en radio $n$ y el número dentro del envío. También podemos incluir todos los relojes posteriores en las mismas filas de radio $n$ hasta tiempo relativo $n$. La ley de referencia de la observación, $\Pi^{\rm t,n}_I$, se obtiene para una prueba acotada $f$ por
$$
      \overline f^{\rm t}_I=
        \frac{1}{\delta c_I}\mathbb E\sum_{k=1}^{A_0} f(\eta^+,\eta^-,k,\mathcal R)
$$
con $\mathcal R$ una copia independiente de los relojes de ese rectángulo y las configuraciones ordinarias en un tiempo fijo. La actualización del evento a tiempo cero puede incorporarse al test. La ley es la de sesgar por la masa enviada y elegir una unidad uniforme entre las enviadas.

Sesgamos ahora por $Z_{C_0}^{\rm t}/(\delta R_0 c_I/c)$ y elegimos una unidad uniforme entre todos los envíos de la celda inicial $C_0=(0,R_0]$. Su observación relativa tiene exactamente la ley $\Pi^{\rm t,n}_I$. Basta compensar el reloj en cero, promediando antes los relojes del futuro del evento, independientes por Markov fuerte al enumerar las marcas ordinarias. También se obtiene por la fórmula de inserción de una marca a tiempo fijo. La densidad con respecto al Poisson ordinario y el conteo sobre pares de marca y número es constante sobre las elecciones permitidas.

Tomamos como en [muestreo](../microscopico/muestreo.md) las longitudes
$$
          R_j=n' b^{50m-j},\qquad S_j=R_j^{3/2},\qquad
          n'\ge n\ge1,\qquad\delta\sqrt{R_0}\le1 .
$$
Los $R_j$ y los extremos de las celdas en unidades de longitud son enteros. Los $S_j$ pueden ser reales. Cada celda se divide en $b$ subceldas iguales. Para $C=(a,a+R_j]$ de nivel $j$ el corte anterior y la coordenada transversal son
$$
     s_C=a/c-S_j,\qquad
     x_C(i,t)=(i+a+R_j/2-ct)/R_j.
 \tag{CorteMovil}
$$
Así en tiempos relativos $t-a/c$ todas las celdas de un mismo nivel usan el mismo problema, con fila de observación cero y centro espacial $-R_j/2$ a tiempo relativo cero. La diferencia determinista entre los tiempos de los cortes de una descendiente $C'$ y su antecesora $C$ es positiva. Las dos realizan la comparación en marcos trasladados en tiempo, sin tener que desplazar la fila de observación. La palabra móvil se refiere sólo a la ubicación del corte en la partición determinista.

Conservamos la celda que contiene la marca de la unidad y el pasado hasta $s_C$. Condicionalmente a ese dato, poniendo $p_C^{\rm t}=\mathbb E(Z_C^{\rm t}\mid\mathcal F_{s_C})$ en la ley ordinaria, la densidad de la continuación elegida hasta la marca y su número, incluyendo las lecturas auxiliares, es $1/p_C^{\rm t}$ sobre las elecciones permitidas respecto del Poisson de toda la continuación y el conteo. El cociente $p_{C'}^{\rm t}/p_C^{\rm t}$ da la transición al dato de una descendiente a profundidad prefijada con la cuenta de celdas y el Poisson entre los dos cortes correspondientes. Cada término se integra hasta su **propio** tiempo determinista, primero fijando la descendiente. Se usa la torre y se suma la masa sobre las descendientes. No se requiere que el corte aleatorio sea tiempo de parada. Esta transición se itera como (TransicionUnidad).

## 2. Ver las mismas celdas que en la sección espacial

Utilizamos la ley conjunta de todos los relojes ordinarios, la partición y la cuenta de las $b^m$ celdas finales $C$ de nivel $m$. Las dos medidas de probabilidad con densidades respectivas
$$
                \frac{Z_C^{\rm t}}{\delta R_0 c_I/c},\qquad
                \frac{Z_C^{\rm s}}{\delta R_0}
$$
distan en variación total a lo sumo $C b^{-m}$. Aquí y en lo que sigue $m$ es suficientemente grande.

En efecto aplicamos (TransporteRaro) de [tiempo](../unidades/tiempo.md) con tamaño $R_0$, $\epsilon=1/24$, $w=R_0^{2/3+\epsilon}$ y $B$ grande. Tomemos $E$ allí. En su intersección con el éxito,
$$
            |Z_C^{\rm t}-Z_C^{\rm s}|\le
              \sum_{i\in\{-a,-a-R_m\}}
                 \big(D_{i+\lceil w\rceil+1}(0)-D_{i-\lceil w\rceil-1}(0)\big).
$$
Se aplicó la banda a cada punta, sin controlar errores aditivos. La esperanza de la suma en todas las celdas de la cota de la derecha es $\le C b^m\delta w$. En el fallo dentro de $E$ la suma de las masas es la masa total de las dos ventanas. Por (MasaDosCortes) de [cuenta](../unidades/cuenta.md) sus segundos momentos son $\le C\delta R_0^{3/2}$. El fallo cuesta $\le C_p\delta\sqrt{R_0}\,R_0^{-p}$, de modo que Cauchy–Schwarz da contribución $\le C_p\delta R_0^{1-p/2}$. Fuera de $E$ la masa espacial es cero y la temporal está dominada por la masa en $(-P,0]$ donde $P$ tiene ley Poisson de media $R_0/c$, independiente del perfil inicial. Sólo puede haber una contribución si $P>B R_0$ y su esperanza es a lo sumo $\delta\mathbb E[P\mathbf1_{\{P>B R_0\}}]$, exponencialmente pequeña con el factor $\delta$. Finalmente $c_I/c=1+O(\delta)$ por (CU) y $b^m w/R_0\le b^{-m}$ por las longitudes elegidas. Esto demuestra el control de variación. No se han comparado los instantes exactos de las marcas por acoplamiento con los sitios.
