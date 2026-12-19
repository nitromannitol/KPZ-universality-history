# Los intervalos sin discrepancias y un puente browniano

## 1. La partición por los puntos del soporte

Sea $K$ el conjunto cerrado de [extremos](extremos.md) en $[0,1]$, con $l\ge0$, tres longitudes $(X,Y,Z)$ y media masa $M$. Consideremos las componentes abiertas de
$$
                         (X,X+Y)\setminus K .
$$
Ordenamos sus longitudes en forma no creciente como $(V_i)_{i\ge1}$, con ceros si hace falta. Se tiene $\sum_i V_i=Y$ casi seguramente. La ley condicional de los tamaños y del cerrado interior tiene una construcción que, dados $Y,M$, no depende de $X,Z$ ni de $l$.

Usaremos la siguiente convención para la ley condicionada. Sea una nube de Poisson de puntos $(a,s)$ en $(0,m)\times(0,\infty)$ con intensidad
$$
                             da\,\frac{ds}{\sqrt{2\pi}s^{3/2}}.
$$
La suma $T(v)$ de las marcas $s$ hasta nivel $v$ es finita casi seguramente en $0\le v\le m$. Condicionamos en $T(m)=y$ por desintegración respecto de la densidad $f_0(y,m)$ de [extremos](extremos.md). Entonces para casi todo $(x,y,z,m)$ de (ExtremosVisibles),
$$
 \begin{aligned}
        K-X &\ \stackrel{\rm ley}{=}\ 
                        \overline{\{T(v):0\le v\le m\}},\\
        (V_i)_{i\ge1}&\ \stackrel{\rm ley}{=}\ 
                        \operatorname{ordenar}\{s:(a,s)\text{ en la nube}\}
 \end{aligned}
 \tag{PuentePositivo}
$$
con la misma nube condicionada y conjuntamente. La medida $dD_P/2$ se transporta en esta representación desde Lebesgue en $(0,m)$ por $v\mapsto X+T(v)$.

Para $l=0$, dado el triple de longitudes, la pareja
$$
             \left((V_i/Y)_{i\ge1},\, M/\sqrt Y\right)
 \tag{ParticionInterior}
$$
tiene la ley de las longitudes ordenadas de las excursiones de un puente browniano estándar en $[0,1]$ y su tiempo local en cero al final. En particular es independiente del triple y la primera marginal es $\operatorname{PD}(1/2,1/2)$, en la convención de [Pitman, §8, fórmulas (90)–(92)](https://arxiv.org/pdf/math/0210396#page=23). El segundo componente se puede recuperar casi seguramente del primero, como veremos en §4.

## 2. El inverso de los tiempos de récord

Después de la primera visita a $q$ de la representación de [extremos §3](extremos.md), el movimiento es un browniano fresco con deriva $l$ desde ese nivel. Para el movimiento fresco sea $\tau(v)$ la primera vez que supera $v\ge0$, usando el ínfimo y la versión continua por derecha en $v$. Para cada nivel fijo positivo coincide casi seguramente con la primera visita y $\tau(0)=0$. Las visitas son casi seguramente finitas pues $l\ge0$. Por Markov fuerte tiene incrementos estacionarios independientes en el nivel. Para $b\ge0$ la transformada es
$$
   \mathbb E e^{-b\tau(v)}
      =\exp\{-v(\sqrt{l^2+2b}-l)\}.
$$
Se obtiene por el martingala exponencial de parámetro $\sqrt{l^2+2b}-l$ detenido al visitar $v$, primero a tiempo acotado, y convergencia dominada por el valor del factor espacial en el nivel. Además
$$
    \sqrt{l^2+2b}-l=\int_0^\infty(1-e^{-bs})\,\nu_l(ds),\qquad
     \nu_l(ds)=\frac{e^{-l^2s/2}}{\sqrt{2\pi}s^{3/2}}\,ds .
$$
Basta derivar en $b>0$ e integrar desde cero. Así $\tau$ tiene la ley de la suma de marcas de una nube de Poisson de intensidad $da\,\nu_l(ds)$ hasta nivel $v$. En efecto la fórmula exponencial se obtiene primero con restricciones a cajas de intensidad finita y luego por monotonía. La suma pequeña es finita en intervalos de niveles acotados porque $\int_0^1 s\,\nu_l(ds)<\infty$, y las marcas grandes son localmente finitas en el nivel. La igualdad en ley se determina en los niveles racionales positivos por continuidad a derecha. La suma es estrictamente creciente porque la intensidad es infinita en cualquier intervalo no degenerado de niveles.

La longitud total de los saltos hasta nivel fijo $a$ es la suma completa $\tau(a)$, por lo que el complemento de los intervalos de salto tiene medida nula en la recta temporal, casi seguramente. Se agota por $a$ enteros, usando que $\tau(a)\to\infty$ casi seguramente. Para el horizonte restante $1-x$ podemos despreciar ese conjunto, porque el primer tiempo $x$ tiene una densidad e integramos el movimiento futuro fresco con ella. Hay por tanto un único punto $(m,s)$ de la nube cuyo salto contiene estrictamente $1-x$, es decir
$$
                     y=\tau(m-)<1-x<y+s .
$$
El máximo adicional es $m$. Por inversión monótona su medida de aumento es la imagen de Lebesgue en $(0,m)$ por $\tau$. En efecto hasta cualquier instante $b$ anterior al horizonte, los niveles que cruzaron hasta $b$ tienen longitud igual al máximo en ese instante. Por continuidad lateral y crecimiento estricto, el soporte es la clausura de los valores desde el cero hasta el límite izquierdo $y$. El complemento en $(0,y)$ son exactamente los intervalos abiertos de los saltos anteriores a $m$. Estos hechos incluyen el traslado por $X=x$ al volver a la ventana de observación.

## 3. La ley anterior al salto que cruza el extremo

En la fórmula de esperanza sumamos sobre el único salto que atraviesa el horizonte. Por la identidad de Campbell–Mecke para Poisson podemos integrar $(m,s)$ contra $dm\,\nu_l(ds)$ y usar la nube ordinaria hasta $m$ sin ese punto. La identidad para funciones no negativas de un punto y del resto de la nube se demuestra en una caja de intensidad finita condicionando en el exterior y en el número de puntos interiores. El factor de selección $k$ en la probabilidad de $k$ puntos deja la intensidad por la probabilidad de $k-1$ puntos. Se agota después por cajas para el punto sumado.

La integración de $q$ en la primera visita da $g_l(x)\,dx/c_l(1)$ como en [extremos §3](extremos.md). Para cada $m$ la suma anterior al salto tiene densidad $f_l(y,m)$ y el costo de integrar la marca de cruce es
$$
                   \int_{1-x-y}^{\infty}\nu_l(ds)=2g_l(1-x-y),
                                    \qquad y<1-x,
$$
por integración por partes. Se recupera exactamente (ExtremosVisibles), esta vez con el proceso anterior condicionado por la suma $y$. La nube posterior a $m$ no interviene. Para cada $m>0$ la ley de la nube de deriva $l$ en $(0,m)$ se obtiene de la de deriva cero por el factor
$$
                             \exp(lm-l^2 T(m)/2).
$$
Tiene media uno por la transformada de §2 a deriva cero. La fórmula exponencial aplicada a cualquier función simple no negativa en la nube da con ese factor la intensidad $da\,\nu_l(ds)$, lo que verifica la identidad de leyes sin truncamiento en las marcas pequeñas. El factor se cancela al fijar la suma y obtenemos (PuentePositivo). En las desintegraciones variables en $m$ también se puede pasar siempre a la nube de nivel uno por escala, como sigue.

## 4. La diversidad de las componentes

Para casi toda nube de deriva cero en $(0,m)$,
$$
       \sqrt u\,\#\{s>u\}\ \longrightarrow\ \sqrt{2/\pi}\,m
                                                 \qquad(u\downarrow0)
$$
contando las marcas. En efecto al parametrizar por su media $\sqrt{2/\pi}\,m/\sqrt u$ esta cuenta es un proceso de Poisson de tasa uno, por independencia en franjas de marcas. Se aplica su ley fuerte de los grandes números. Para cada $m$ la propiedad se preserva al condicionar por la suma para casi todo $y$, por lo tanto también en (PuentePositivo). Se obtiene así
$$
              \lim_{v\downarrow0}\sqrt v\,
                   \#\{i:V_i/Y>v\}
                        =\sqrt{2/\pi}\ M/\sqrt Y
                   \quad\text{casi seguramente}.
 \tag{Diversidad}
$$

Usamos [Pitman, §§5.3 y 8](https://arxiv.org/pdf/math/0210396#page=14) como referencia para las convenciones de Poisson–Dirichlet. Para evitar ambigüedad de escala al condicionar, comprobamos directamente las dos identificaciones de (ParticionInterior). En (51)–(54) de ese trabajo el exponente de Laplace de la suma estable es $\sqrt b$. Aquí el exponente a nivel uno es $\sqrt{2b}$. Por escala la suma de la convención con exponente $\sqrt b$ corresponde aquí a $T(m)/(2m^2)$, mientras que la lectura del tiempo local corresponde a $m/\sqrt y$.

## 5. Identificación por selección proporcional al tamaño

Fijemos las tres longitudes a $l=0$. Por (TresLongitudes), $m$ tiene densidad $(m/y)e^{-m^2/(2y)}$ dado el triple. A $m$ fijo, elegimos sucesivamente $k$ marcas sin reemplazo con probabilidad proporcional a su longitud entre las restantes. Sea $r_0=y$, $r_i=y-\sum_{j\le i}s_j$, $v_i=s_i/r_{i-1}$. Por la fórmula de Poisson de §3 repetida para puntos distintos, la densidad de las elecciones en las variables $s_i$ antes de mezclar $m$ es
$$
     \frac{f_0(r_k,m)}{f_0(y,m)}
       \prod_{i=1}^k \frac{m}{\sqrt{2\pi}\,r_{i-1}\sqrt{s_i}},
                   \qquad s_i>0,\quad r_k>0 .
$$
En efecto los $k$ puntos retiran esas marcas de la suma y la nube restante tiene densidad de suma $f_0(\cdot,m)$. Para mezclar, el término de las densidades junto con la densidad en $m$ da
$$
          (y/r_k)^{3/2}(m/y)e^{-m^2/(2r_k)} .
$$
El jacobiano en las $v_i$ es $\prod r_{i-1}$. Al integrar $m^{k+1}e^{-m^2/(2r_k)}$ resulta un múltiplo de $r_k^{(k+2)/2}$. Por tanto la densidad final es proporcional a
$$
        y^{1/2}r_k^{(k-1)/2}
                   \prod_{i=1}^k v_i^{-1/2} r_{i-1}^{-1/2}
             = \prod_{i=1}^k v_i^{-1/2}(1-v_i)^{(i-1)/2}.
$$
Las fracciones sucesivas independientes son $\operatorname{Beta}(1/2,(i+1)/2)$. Cada marca positiva acaba siendo elegida casi seguramente pues su probabilidad en cada turno previo es al menos su fracción inicial. Por tanto ordenar los productos $v_i\prod_{j<i}(1-v_j)$ da exactamente $(V_i/Y)$, lo que comprueba la identificación con $\operatorname{PD}(1/2,1/2)$ por su definición por fracciones independientes.

## 6. Identificación conjunta con el tiempo local

Sea $B$ un browniano estándar de origen cero y $L_b$ su tiempo local en cero, normalizado por la densidad de ocupación respecto de Lebesgue. Por Tanaka,
$$
                  |B_b|=\int_0^b\operatorname{sgn}(B_s)\,dB_s+L_b .
$$
El martingala continuo es un browniano por su variación cuadrática $b$, pues el conjunto de ceros tiene medida nula casi seguramente por Fubini. El término creciente $L$ es el regulador en cero, por lo que es el máximo corrido del opuesto de ese browniano. De hecho $L$ crece sólo en los ceros y debe mantener la suma no negativa, lo que determina ese máximo. El soporte de $dL$ es todo el conjunto de ceros casi seguramente. En cada intervalo abierto racional que contenga algún cero, desde la primera visita tras la punta izquierda hay crecimiento inmediato de $L$ por Markov fuerte y la ley del máximo. Se agota por tales intervalos.

El inverso continuo por derecha del tiempo local tiene pues la ley de §2 a deriva cero. Para toda prueba medible no negativa del tiempo, la longitud local y las longitudes ordenadas de las componentes internas entre ceros hasta ese tiempo, se puede integrar contra $dL_b$ o, por inversión, contra $dm$ en el inverso. Para $dm$ casi todo $m$, el inverso es continuo en $m$ y el instante $b$ es un cero, de modo que las componentes son las marcas anteriores en la nube de nivel $m$.

La esperanza de la medida $dL_b$ con el camino hasta $b$ es
$$
            \frac{db}{\sqrt{2\pi b}}\,
                  \operatorname{Ley}(\text{puente de }0\text{ a }0
                                                   \text{ de largo } b).
 \tag{OcupacionPuente}
$$
Para verificarlo tomamos $b$ en un intervalo compacto positivo y tests continuos acotados del tiempo y del camino parado en $b$ en un horizonte fijo mayor. Reemplazamos $dL_b$ por $(2\epsilon)^{-1}\mathbf1_{\{|B_b|\le\epsilon\}}db$. La ocupación y la continuidad conjunta del tiempo local dan convergencia casi segura débil de medidas. Las masas son uniformemente integrables por la cota de segundo momento que integra $C s^{-1/2}(t-s)^{-1/2}$ en $0<s<t$ en el horizonte, usando las densidades gaussianas. Por otra parte, condicionando en $B_b$ y haciéndolo tender a cero obtenemos la fórmula por continuidad de la interpolación lineal que se suma al puente. La igualdad de medidas se extiende a tests medibles. En particular se recupera el tiempo local final por el límite de ocupación del camino parado **hasta** $b$, no incluyendo el tramo constante posterior. Los ceros y las longitudes son medibles por los mínimos del módulo en intervalos racionales.

Comparando con la inversión, bajo el puente de largo $b$ la densidad de $m=L_b$ es $\sqrt{2\pi b}\,f_0(b,m)=(m/b)e^{-m^2/(2b)}$ y condicionalmente las longitudes tienen la ley de (PuentePositivo) a suma $b$. Esto vale para casi todo $b$ y basta escalar un puente de ese conjunto a longitud uno. En efecto en la nube de $(0,m)$ el cambio $(a,s)\mapsto(a/\sqrt b,s/b)$ da la nube de $(0,m/\sqrt b)$ y suma normalizada uno. Rigurosamente se puede desintegrar siempre la nube de $(0,1)$ respecto de su suma, usando $(a,s)\mapsto(a/m,s/m^2)$, de modo que sólo interviene el parámetro $b/m^2$ en la ley condicionada normalizada. Al variar $m$ con densidad positiva las excepciones en ese parámetro son nulas. El tiempo local del puente escala por la raíz del largo por la fórmula de ocupación. Usando $b=y$ en la mezcla de §5 resulta la afirmación conjunta de (ParticionInterior).
