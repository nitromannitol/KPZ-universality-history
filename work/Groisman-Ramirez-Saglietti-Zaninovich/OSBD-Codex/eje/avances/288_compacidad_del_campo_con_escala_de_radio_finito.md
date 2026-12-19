# Compacidad del campo con escala de radio finito

**14 de diciembre de 2026. Objetivo B.** Los puentes de [287] dan control de los incrementos por comparación con dos equilibrios. Para la interpolación entre épocas reales, los intervalos sobrantes se recorren cobrando verticalmente y descontando la corriente media. Esto permite trabajar sin una cota de $M$ en función de la duración reducida.

## 1. Enunciado

Sea $\mathcal D=\{(x,s;y,t)\in\mathbb R^4:s<t\}$. Usamos la notación de [286] y [287], con $M,T$ grandes sin relación entre ambos y $p$ en un compacto de precios negativos. Para $B=B_p(T)$, $R=B^2$, $c'=C_M(p)$, ponemos
$$
 \begin{aligned}
  i&=\lfloor c'Ts+2Rx\rfloor,\qquad j=\lfloor c'Tt+2Ry\rfloor,\\
  F_T(x,s;y,t)&=\mathcal H_p^{\rm fin}(i,Ts;j,Tt)/B .
 \end{aligned}                                                     \tag{1}
$$
El tiempo físico es $M^2 T$ por unidad macroscópica y el divisor físico es $MB$. Los relojes se admiten en tiempo bilateral. Para la interpolación $\widetilde F_T$ usamos malla diádica de paso $\delta_*\in[T^{-1/10},2T^{-1/10})$, valores cero en vértices fuera de $\mathcal D$ e interpolación multilineal.

Entonces $\widetilde F_T$ es ajustado en $C_{\rm loc}(\mathcal D)$ al divergir $M,T$. En todo compacto $K\subset\mathcal D$ y para cada $q\ge1$ fijo se tiene, con umbral inicial según $K,q$,
$$
 \left\|\sup_K|\widetilde F_T|\right\|_q\le C_{K,q},\qquad
 \left\|\sup_K|F_T-\widetilde F_T|\right\|_q\le C_{K,q} T^{-1/50}.    \tag{2}
$$
En el mismo compacto la probabilidad de falta de acceso de al menos un par está acotada por $C_K e^{-d_K M^2 T}$. Esto da aproximación uniforme en probabilidad también para la versión sin piso.

Adaptamos los apartados de 60, (Semiejes) a (Interpolación), líneas 119–198, con versión y alcance de revisión en [286]. Reemplazamos el uso de curvatura interior y de potencias exactas de tiempo por [285, (5)] y [286, (2)]. Las longitudes temporales se miden en las unidades reducidas salvo indicación contraria.

## 2. Incrementos en una malla

En una ampliación compacta de $K$, $t-s$ está acotado superiormente y separado de cero. Por [285, (5)] la escala a duración $(t-s)T$ es comparable con $B$. Así [287, (1)] acota todas las normas fijas de cada $F_T$ en esa ampliación. Para puntos a distancia $\delta$ en una sola coordenada, con $T^{-1/10}\le\delta\le\delta_0$ y $\delta_0$ suficientemente pequeño según el compacto, se cumple
$$
 \|F_T(P)-F_T(P')\|_q
            \le C_{K,q}
            \begin{cases}
               \delta^{1/2},&\text{coordenada espacial},\\
               \delta^{1/4},&\text{coordenada temporal}.
            \end{cases}                                             \tag{3}
$$
Se permite desplazamiento espacial $\le C\delta$ a los mismos tiempos, y errores acotados en las filas calculadas por piso. Los umbrales no se eligen mirando la posición de los máximos.

**Semiejes desde una punta.** Ponemos $a=\delta^{-1/4}$ y $z_\pm=p\pm a/B$. Por $B\ge d T^\theta$ con $\theta=8/25$ se tiene $a\le\epsilon B$ para los parámetros de [286, (2)]. En entradas ordinarias independientes de los relojes futuros, evolucionando con los mismos relojes, hacia $j$ en $Tt$ hay un origen de equilibrio a precio $z_-$ en el corte $Ts$ estrictamente a la derecha de $i$, y uno a precio $z_+$ estrictamente a su izquierda, salvo fallo de probabilidad $\le C_{K,l}\delta^l$ para cada $l$ fijo. En efecto, el cambio de centro es $\ge d_K a^{1-\eta}R$ con $\eta=1/12$ por [286, (2)], mientras la distancia de $i$ a la característica de $j$ para $p$ es $O_K(R)$. Por [286, §2] las fluctuaciones de los orígenes tienen norma $q$ a lo sumo $C_{K,q}a^{2\eta}R$, usando también [285, (5)]. Se pide un orden alto según $l$. Se incluye en el fallo la falta de acceso de la semilla a $j$.

En el éxito, para **toda** fila $k$ se tiene, con $H(i,k)$ el premio físico crudo en esta losa,
$$
     H(i,k)-H(i,j)\le h^{z}_k(M^2Tt)-h^{z}_j(M^2Tt),
          \qquad z=z_- \text{ si } k\ge j,\quad z=z_+
                                      \text{ si }k<j.                \tag{4}
$$
Aquí $h^z$ denota las alturas físicas a precio $Mz$. Para $k$ accesible se cruzan el camino de semilla hacia $k$ y el camino de equilibrio hacia $j$ correspondiente, y se intercambian sus finales. Para $k$ inaccesible la desigualdad es automática.

**Espacio final.** Si $|k-j|\le C(1+\delta R)$ repetimos la comparación en ambos sentidos entre $j$ y $k$. El costo en norma $q$ sobre el éxito al cambiar el destino y centrar de nuevo es a lo sumo
$$
       C_q\left(\frac{\sqrt{1+\delta R}}B
                       +\frac{a(1+\delta R)}{B^2}\right)
                   \le C'_q\delta^{1/2}
$$
por [282, (2)]. Esto significa que se domina la variable multiplicada por el indicador de éxito, sin pedir un momento condicional. En el fallo se usa Hölder con los campos con piso en norma $2q$ y la cota de probabilidad con $l$ alto.

**Tiempo final.** Sea $t'=t+\delta$ con destino $j'$ tal que $|j'-j-c'T\delta|\le C$. Una cota inferior para el incremento se obtiene concatenando en $j$ el puente de duración $\delta T$ a $j'$. Por [287, (1)] su costo en unidades $B$ es $\le C_q\delta^\theta$ en norma $q$ en el acceso, por [285, (5)]. Se incorporan a las excepciones los fallos de acceso de los tres puentes. Para la cota superior (4) sirve en la fila de corte de cualquier óptimo largo, por lo que
$$
 H_{M^2 Ts,M^2 Tt'}(i,j')-H_{M^2 Ts,M^2 Tt}(i,j)
            \le\max_{z=z_\pm}
                    \{h^z_{j'}(M^2Tt')-h^z_j(M^2Tt)\}.
$$
Se usa la evolución de cada equilibrio hasta $t'$ maximizando sobre todas las filas de corte. El desajuste en la extensión respecto de $C_M(z)$ es $O(1+\delta a^{1+\eta}R)$. Volver a $p$ cuesta, en unidades $M$, a lo sumo $C(\delta a^{2+\eta} B+a/B)$ por [286, (2)]. Además $B_z(\delta T)\le C\delta^\theta a^\eta B$ por [285, (5)] y [286, (2)]. Por [286, (3)] el costo en norma $q$ en las unidades finales está dominado por
$$
 C_q\left(\delta^\theta a^\eta+B^{-1}
       +\sqrt{\delta a^{1+\eta}}+\delta a^{2+\eta}+a/B^2\right)
                                  \le C'_q\delta^{1/4}.
$$
La última cota usa $\theta-\eta/4>1/4$, $(1-(1+\eta)/4)/2>1/4$ y $1-(2+\eta)/4>1/4$. Los fallos se pagan como en el espacio.

**Extremos iniciales.** A tiempos deterministas, en los relojes con tiempo y filas reflejados, escribiendo $H'$ con la pareja de tiempos invertida y reflejada, para $j>i+1$ tenemos
$$
 \max\{H(i,j),H(i,j-1)\}
        =\max\{H'(-j,-i),H'(-j,-i-1)\}.
$$
Las listas de cobros a la izquierda comienzan en $i$ o $i+1$ y terminan en $j$ o $j-1$, con pasos cero o uno. Se corresponden con las listas a la derecha por el orden inverso y negación de filas. Al maximizar se pueden completar los cobros de permanencia. Se admite el piso cero en ambos máximos. Reemplazar la primera opción por ese máximo conservando su centro cuesta $C_q(\delta^{1/2}+|p|/B)$ en las unidades de (1), por el cambio de una fila en la estimación espacial de salida. El mismo control sirve en el ambiente reflejado y los centros de las dos primeras opciones son idénticos. El desfase del piso bajo reflexión es a lo sumo una fila. Así lo probado para el extremo final implica (3) para el inicial.

## 3. Ajuste de la interpolación

En cada compacto se trabaja en una ampliación fija y se empieza a encadenar en una malla de paso fijo suficientemente pequeño para permanecer en ella. Por (3) a paso diádico $\delta\ge\delta_*$ la norma $q$ del máximo de los incrementos entre vecinos es $\le C_{K,q}\delta^{1/4-4/q}$ por las $O_K(\delta^{-4})$ aristas. Los valores de las poligonales multilineales sucesivas difieren en supremo en a lo sumo un múltiplo de ese máximo del nivel más fino. En efecto cada vértice fino se conecta a todos los vértices gruesos de su celda en un número acotado de pasos, y luego se interpola en cada celda fina. Al nivel inicial hay finitas evaluaciones de normas acotadas por (1) de [287]. Para $q>16$ se suma una serie geométrica en las normas de las diferencias. Queda acotado el primer miembro de (2) a cualquier orden y hay ajuste por aproximación uniforme en probabilidad por las interpolaciones de niveles fijos, de leyes ajustadas. Una exhaustión de compactos da el ajuste local.

## 4. Conectores de tiempos reales

Explicamos el recorte de tiempo que evita un factor $M$. En una región de $O_K(T)$ filas y $O_K(T)$ unidades reducidas, consideremos para cada fila y cada unidad el mayor módulo del conteo centrado de un subintervalo, dividido por $M$. Su norma $q$ es $\le C_q$ por la desigualdad maximal para la martingala compensada de Poisson y el momento a duración física $M^2$. El máximo sobre todas esas unidades y filas tiene norma $\le C_{K,q} T^{2/q}$ por unión. Para una extensión vertical en esa unidad el premio centrado en las unidades de $\mathcal H_p$ está dominado en módulo por este conteo centrado más $\sup_p V_M(p)$ al cobrar todas las marcas verticales. Se admiten épocas reales, con los intervalos abiertos a izquierda y cerrados a derecha.

Para puntos de $K$ acortamos el intervalo por dentro a tiempos reducidos enteros dejando fijas las filas. Sus duraciones siguen siendo comparables con $T$ y los avances difieren del desplazamiento característico en $O_K(R)$, con el error adicional acotado del redondeo. Hay $O_K(T^4)$ cuádruplas de enteros posibles, elegidas antes de ver los relojes. Por [287, (1)] y la unión todos esos puentes tienen acceso salvo probabilidad $C_K e^{-d_K M^2T}$. El acceso se conserva en la extensión vertical. Además
$$
                   \left\|\sup_K|F_T|\right\|_q\le C_{K,q}(1+T^5)
                                                                    \tag{5}
$$
es una cota cruda suficiente. En efecto el exceso en acceso se controla con [286, (1)] en un marco determinista que contenga el compacto, de duración comparable con $T$. En falta de acceso no hay exceso positivo. Para la parte negativa, en el éxito de la unión tomamos la cota de [287] en cada cuádrupla y añadimos los dos costos verticales anteriores. En el fallo el piso da una cota $C_K(1+MT)$, cuyo producto con la probabilidad del fallo elevada a $1/q$ es acotado. La suma de las normas sobre todas las cuádruplas está dentro de (5).

Para cada pareja cruda elegimos parejas interior y exterior de malla a tiempos a distancia entre $\delta_*$ y $2\delta_*$ en cada punta y coordenadas espaciales redondeadas al nodo más próximo. Los cuatro conectores tienen duración reducida comparable con $s_*=\delta_*T$, con avance a distancia $O_K(1+\delta_*R)$ del característico de cada duración. Esto entra en [287, (1)] a esa escala pues $R_p(s_*)\ge c\delta_*^{2\Theta}R$ por [285, (5)] y $2\Theta<1$. Al recortar por dentro a tiempos reducidos enteros, las mismas afirmaciones siguen valiendo. Para todos los candidatos enteros los premios centrados tienen norma $\le C_{K,q}\delta_*^\theta B$ en las unidades de $\mathcal H_p$ con piso, y el acceso falla con probabilidad $\le C_K e^{-d_K M^2 s_*}$ por pareja.

Por tanto, para cada $l>0$ salvo probabilidad $C_{K,l}T^{-l}$ todos los conectores tienen acceso y premio centrado $\ge-C\delta_*^{1/4}B$ simultáneamente. En efecto usamos Markov a orden $q$ alto y la unión en $O_K(T^4)$ parejas, de costo $C_{K,q}T^4\delta_*^{q(\theta-1/4)}$ además del fallo de acceso. Las dos prolongaciones verticales se pagan por la primera estimación de este apartado con costo de probabilidad $C_{K,q}T^2(\delta_*^{1/4}B)^{-q}$. Ambos costos admiten cualquier potencia por $\theta>1/4$ y $B\ge d T^\theta$. Se incluyen los eventos de acceso para parejas de malla y crudas en la ampliación del compacto, ya controlados más arriba.

En este evento se concatena el puente de malla interior con los conectores para el minorante y se concatena el crudo con los exteriores para el mayorante. Los términos de centro se suman exactamente al usar los avances reales. Los valores en los vértices de malla elegidos y la interpolación en el punto crudo difieren a lo sumo en un múltiplo del máximo de aristas del último nivel. En norma $q$ este máximo cuesta $C_{K,q}\delta_*^{1/5}$ tomando el orden al menos 80 en §3. En el fallo usamos Hölder con (5) y el control de la interpolación a orden $2q$, tomando $l$ suficientemente grande. Se obtiene la segunda desigualdad de (2).

La medibilidad se puede ver en cada caja de parámetros separando por los pisos de filas y la lista de marcas entre los extremos, finita casi seguramente. Para condiciones estrictas se toman márgenes cerrados que tienden a cero. La existencia de un punto del compacto con las restantes desigualdades cerradas y continuas en los parámetros se verifica por minimización en el compacto del máximo de las violaciones. Esto cubre también un compacto arbitrario dado de antemano. Todas las cotas de aproximación por el evento simultáneo valen en subconjuntos elegidos después de observar el ambiente dentro de ese compacto. $\square$
