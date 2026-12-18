# Una separación uniforme de fases

## 1. Enunciado

Sean $1\le j\le N$, $N$ acotado por una constante, y en cada una de $N$ copias independientes sea $M_j$ un máximo de [valor](valor.md) de duración $T$ y radio $D\le Q^{1/8}$, pudiendo cambiar traslación y precios en cada copia. Sean $B=T^{1/3}$, $Q=|\theta|B$, $0<|\theta|\le\pi$. Escribimos $Y=\max_j M_j$, con la convención $e^{i\theta(-\infty)}=0$. Para $Q$ suficientemente grande,
$$
                \left|\mathbb E e^{i\theta Y}\right|\le 1-d
 \tag{Fase}
$$
con $d>0$ uniforme para el compacto de pendientes y la cota de $N$. El resultado sirve con una sola copia y se permite un desplazamiento real distinto por copia, incorporado en los precios. La idea es cambiar una caja del ganador y acotar la masa de sus imágenes usando los pasos del **nuevo** ganador.

Normalizamos el mayor precio $f_i+g_j$ sobre todas las copias a cero. Hacemos una elección medible ante empates. Basta construir una ley de pares de configuraciones, de masa $\ge p_0>0$, cuyas dos marginales estén dominadas por $C$ veces la ley original y con $|e^{i\theta Y'}-e^{i\theta Y}|\ge d_0>0$. En efecto, para $\zeta$ unimodular en la dirección de la media original, integrando el cuadrado por la desigualdad triangular se obtiene
$$
 p_0 d_0^2\le 4C\,\mathbb E|e^{i\theta Y}-\zeta|^2
                        \le 8 C(1-|\mathbb E e^{i\theta Y}|).
$$
Si la media es cero el enunciado es inmediato.

## 2. Un paso al azar

En cada copia usamos $m$ pasos de duración $s=T/m$, $b=s^{1/3}$. Aquí $m\ge c_0 Q^3$ con $c_0>0$ fijo y $s$ suficientemente grande. Consideramos pasos de un camino con premio centrado efectivo $b U_l$ sin precios y oscilación transversal $b^2 D_l$ en el paso $l$. Se mide el inicio en las celdas de ancho $b^2$ de [anticoncentración §2](../anticoncentracion.md), de índice $a_{l-1}$. La cantidad posible de celdas iniciales en el problema completo es $\le C N(1+Q^{1/8}m^{2/3})$. La prueba de (Itinerario) de aquella nota, manteniendo este factor polinómico en la unión, da para todos los caminos con $\sum U_l\ge-m$, salvo costo $\le C e^{-c m}$,
$$
               \sum_{l=1}^m \big(|a_l-a_{l-1}|+|U_l|\big)\le C_0 m .
$$
Se usa la cota para las partes positivas y la condición de suma para las negativas. En particular al menos $m/2$ pasos cumplen $|a_l-a_{l-1}|\le J,\ U_l\le J$ con $J$ fijo. Por (PisoCaja) de [techos](../cuantitativo/techos.md) aplicado en una pareja de precio cero, el ganador cumple $Y\ge-m b$ con probabilidad tendiente a uno uniformemente, pues $m b/B=m^{2/3}$ domina $Q^{1/4}$. Su premio sin precios cumple entonces la misma cota inferior.

Se necesitarán estas dos precisiones.

1. Dados $\delta>0$ y una prueba local por celda y paso con probabilidad de fallo suficientemente pequeña según $\delta$ y $C_0$, salvo costo $\le C e^{-cm}$ todo itinerario con variación $\le C_0 m$ tiene a lo sumo $\delta m$ inicios de paso fallidos. La prueba sólo usa los relojes de la copia en ese paso y puede variar determinísticamente con los índices. Hay $\le C e^{C_1 m}$ itinerarios sumando copias y celdas iniciales, por la cota de variación. En cada uno basta independencia temporal y la cota binomial, eligiendo la probabilidad de fallo antes de unir.
2. Para todo $\delta>0$ se puede fijar $L<\infty$ y luego $s_0$ tal que si $s\ge s_0$, para cualquier elección medible de ganador con $Y\ge-mb$,
$$
 \mathbb E\left[\mathbf1_{\{Y\ge-mb\}}\,
     \frac1m\sum_l (1+D_l)\mathbf1_{\{D_l>L\}}\right]\le \delta,
 \qquad
 \mathbb E\left[\mathbf1_{\{Y\ge-mb\}}\frac1m\sum_l U_l^+\right]\le C .
 \tag{PasoElegido}
$$
Las cotas son para $Q$ grande. Los umbrales de $Q$ pueden depender de $c_0$.

Para probar la segunda precisión, por (CeldaUna) y la misma suma que en (Itinerario), el supremo de $\sum (|a_l-a_{l-1}|+|U_l|)$ en todos los caminos con $\sum U_l\ge-m$ tiene cola sobre $C m+x$ acotada por $C e^{-c(m+x)}$. En efecto el umbral en la segunda cota de (Itinerario) se puede aumentar por $x$, propagándolo linealmente en las demás. Los supremos vacíos de cantidades no negativas se toman cero. Para $H\ge1$ fijo ponemos
$$
          W_l(a)=\sup_{\pi\text{ desde la celda }a}(U_l+H D_l)^+ .
$$
Por (Multiescala) de [premio superior §3](../forma/premio_superior.md) estas variables tienen momento exponencial uniforme a cualquier parámetro fijo $\lambda$ si $s$ es suficientemente grande según $H,\lambda$. En efecto usamos unidad de altura $b/A$ con $A$ una constante grande. La duración de esa unidad es comparable a $s/A^3$ bajo (CU). Como en (TechoLosa) de [losa](../tasas/losa.md), se obtiene una cola $C e^{-d x}$ por encima de $C A^3+x$ para $A U_l+k A^2 D_l$ en la celda de inicio. Basta tomar $k A\ge H$ y $d A>\lambda$.

Con $H=1$ la misma unión ponderada por la variación del itinerario da segundo momento $\le C m^2$ del supremo de $\sum D_l$ en los caminos antes indicados. En detalle se suma por itinerarios el riesgo de que $\sum W_l(a_{l-1})$ supere $C(m+\sum|a_l-a_{l-1}|)+x$ usando independencia, un parámetro fijo positivo y $C$ grande. Se usa $D_l\le W_l+U_l^-$ y las colas del párrafo anterior. Para $H$ grande nos restringimos a variación $\le C_0 m$, descartando en la esperanza un costo exponencialmente pequeño por Cauchy–Schwarz. Para estas listas
$$
        \mathbb E\sup\sum_l W_l(a_{l-1})\mathbf1_{\{W_l(a_{l-1})>J_1\}}
                               \le 2m
$$
para $m$ grande al tomar primero $\lambda>2C_1+2$, después $s_0$ para el momento a $2\lambda$ y por último $J_1$ para que el momento de la variable truncada a parámetro $\lambda$ sea $\le e$. Se usa la unión sobre $C e^{C_1m}$ listas y se integra desde $m$. Para $D_l>L\ge\max(1,2J_1/H)$ vale
$$
    H D_l/2\le W_l(a_{l-1})\mathbf1_{\{W_l(a_{l-1})>J_1\}}+U_l^- .
$$
Tomando $H$ grande según $\delta$ se obtiene (PasoElegido).

## 3. Frecuencias pequeñas

Fijamos $J$ de §2 y $D_0,p>0$ de (Moderado) y la caja $E_a$ en [anticoncentración §2](../anticoncentracion.md). Elegimos al azar un paso del ganador, uniforme en $1,\ldots,m$, y exigimos $Y\ge -mb$, paso moderado y un piso más que detallaremos. En la copia ganadora **renovamos sólo la caja** de radio $D_0 b^2$ del inicio $a$ de ese paso, usando relojes ordinarios independientes. Si se verifica $E_a$ en los nuevos relojes, con probabilidad $\ge p$, se puede mejorar ese paso y por tanto
$$
                                Y'\ge Y+b.
$$
Conservamos sólo estas realizaciones. El nuevo ganador debe cobrar una marca en la caja renovada de la misma copia, pues toda trayectoria que no cobra allí conserva su certificado. En particular para cada configuración nueva y cada paso $l$, dado el ganador nuevo, hay a lo sumo $C_2(1+D'_l)$ celdas $a$ posibles, donde $C_2$ depende de $D_0$.

Precisamos la dominación en la ley de llegada. Fijando el paso, la copia y la celda de renovación, la ley antes de exigir condiciones y con esa caja renovada es la ley ordinaria. Sólo imponemos restricciones a los pares. Por lo tanto la masa de las imágenes sobre un evento de la llegada está acotada integrando en ese evento bajo la ley ordinaria
$$
            \mathbf1_{\{Y'\ge-mb\}}\frac{C_2}{m}\sum_l(1+D'_l).
$$
Si se exigen condiciones en el paso nuevo se puede retener el indicador correspondiente dentro de la suma. Por (PasoElegido) fijamos $L$ para que el descarte por $D'_l>L$ cueste $\le p/32$. En el resto el descarte por $U'_l>J_2$ cuesta $\le p/32$ tomando $J_2$ grande por la otra cota de (PasoElegido). La marginal de llegada que queda está dominada por $C_2(1+L)$ veces la ley ordinaria.

Para tales pasos el nuevo ganador tiene ambas puntas en un radio $(D_0+L+2)b^2$ respecto de la celda $a$ en coordenada transversal. Imponemos como piso **en la configuración inicial** que entre todos esos pares de sitios el puente original valga al menos $-J_3 b$ en precio centrado. Es una prueba local en el sentido del punto 1 de §2. Su fallo para cada celda se puede hacer suficientemente pequeño fijando $J_3$ grande y luego tomando $s$ grande por (PisoCaja). Así salvo costo tendiente a cero descarta a lo sumo $m/8$ pasos. La masa inicial con éxito de la renovación es al menos $p/4$ antes de los dos descartes en la llegada. Una vez hechos, se puede reconectar al ganador nuevo por el puente original en sus puntas del paso. Conseguimos
$$
                            b\le Y'-Y\le (J_2+J_3)b .
$$
La marginal de partida está dominada por la original.

Sólo ahora fijamos $\epsilon_0>0$ pequeño con $2\epsilon_0(J_2+J_3)<\pi$, y ponemos $m=\lfloor(Q/\epsilon_0)^3\rfloor$. Para $Q$ grande, $|\theta| b\in[\epsilon_0,2\epsilon_0]$. Fijando $\theta_0>0$ suficientemente pequeño, $0<|\theta|\le\theta_0$ garantiza $s$ suficientemente grande para todos los usos anteriores. Las constantes para $J$ y las cotas de las sumas en §2 se pueden fijar con $c_0=1/2$ en este caso. Las dos fases están a distancia positiva uniforme, como se pedía.


## 4. Frecuencias alejadas de cero

Para $\theta_0\le|\theta|\le\pi$ tomamos $m=\lfloor T/s_*\rfloor$ con $s_*$ fijo grande. Se tiene $m\ge c_0 Q^3$ con $c_0=1/(2s_*\pi^3)$. Las constantes de las uniones de §2 y de (PasoElegido) se pueden tomar antes de elegir $s_*$, pues el factor polinómico en $m$ con constante según $c_0$ sólo aumenta el umbral de $Q$. Para $Y\ge-m b$ elegimos un paso uniforme, exigiendo que $|a_l-a_{l-1}|\le J$ y $D_l\le L$ con $L$ grande según (PasoElegido). La probabilidad es al menos $1/3$ para $Q$ grande. Fijamos $s_*$ suficientemente grande para esto y para que el avance físico $cs-(J+1)s^{2/3}$ sea positivo como cota inferior. El ganador debe cobrar al menos una marca en el paso.

Como $s_*\le s\le2s_*$, los pasos así elegidos sólo usan, para cada celda inicial fija, un número acotado de filas durante un tiempo acotado. Exigimos en esa zona ampliada en dos filas a ambos lados que ninguna marca esté a distancia temporal $\le2\zeta$ del borde del paso ni de otra marca de la zona. Fijando $\zeta>0$ suficientemente pequeño según $s_*,L$ se logra un fallo tan pequeño como se quiera por celda, uniformemente en $s$. Por el punto 1 de §2 aún queda masa $\ge1/8$.

En la fila de la primera marca cobrada del paso insertamos otra, un tiempo uniforme en $(0,\zeta)$ después de ella. El ganador suma uno. Cualquier trayectoria nueva que cobre la marca insertada puede perder a lo sumo uno al suprimirla. En efecto si en ella se avanza desde la fila anterior, se puede avanzar en la marca original porque entre ambas no hubo marcas en esa fila anterior ni en la de llegada. Si se permanece, simplemente se omite el cobro. De aquí $Y'=Y+1$ y cualquier ganador nuevo cobra la marca insertada.

Por Mecke, la masa de llegada sobre un evento está acotada por la integral en él bajo la ley ordinaria de
$$
            \mathbf1_{\{Y'\ge-mb\}}\,
                \frac{\#\{\text{marcas cobradas por el ganador nuevo}\}}
                     {m\zeta}.
$$
En efecto para una marca distinguida en una copia y una configuración dada al quitarla, el paso está determinado y el tiempo de inserción tiene densidad $\le1/\zeta$. El numerador está acotado por $C T+b\sum_l (U'_l)^+$, pues los extremos físicos distan a lo sumo $cT+2 Q^{1/8}B^2$ y los precios de las puntas no se cuentan en $U'_l$. Para controlar directamente la llegada, la cola exponencial sobre $C m+x$ del §2 permite descartar en la integral anterior la parte con $\sum_l (U'_l)^+>C m$ a costo tendiente a cero. Usamos esta última restricción. El cociente restante queda acotado porque $s_*,\zeta$ son fijos. Se conserva masa $\ge 1/16$ y las fases están a distancia al menos $2\sin(\theta_0/2)$. Esto completa (Fase).

