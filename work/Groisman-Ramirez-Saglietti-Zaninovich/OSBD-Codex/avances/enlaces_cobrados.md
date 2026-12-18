# Un máximo con enlaces cobrados y grados de orden logarítmico

**Resultado parcial bajo (CU).** En [predicción del bit](prediccion_bit.md) §6 el ejemplo que impide descartar los grados de orden logarítmico no cuenta los premios de los enlaces. Aquí todos los premios se cobran. El observable es el premio óptimo de OSBD entre los dos extremos originales, imponiendo que el camino pase por alguna de varias listas deterministas de puntos. La restricción es esencial. El ejemplo no es un contraejemplo a (Objetivo), ni a la extinción de los grados intermedios del bit sin restricciones.

## 1. Enunciado

Fijamos un compacto de pendientes $s$ con margen dentro del intervalo de (CU) y ponemos $c=v'(s)$, $m=\lfloor cT\rfloor$. Se observan los relojes físicos ordinarios de la recta, sin Palm. Usamos la notación de [predicción del bit](prediccion_bit.md) §§1 y 5. Fijados $q\ge2$ y $[r_i,r_i+1]$, $1\le i\le q$, a distancias positivas entre sí y de cero, escribimos
$$
 \mathcal C_{i,j}=\{(x,u):0.49T\le u\le0.51T,\quad
                    r_i n\le x-j+c(T-u)\le(r_i+1)n\}.
$$
Las proyecciones $\Pi_{\mathcal C,I}$ de (CajasSimultaneas) sólo usan puntos de la unión de las cajas, con grado en cada caja en $I$. Tomamos
$$
       H=\sqrt{T/\log T},\qquad n=\lfloor\sqrt{TH}\rfloor ,
$$
de modo que $T^{2/3}=o(n)$, $n=o(T^{3/4})$ y $T^3/n^4\sim\log T$.

Denotamos por $Y'_0$ el premio restringido que se construye en §3, con inicio $(-m,0)$, destino $(0,T)$ y valor cero en falta de acceso por todas las listas. Se suman todas las marcas de la trayectoria según la regla de OSBD. Los traslados $Y'_j$ trasladan también las listas en $j$. Se define $b'$ como la mediana entera inferior de $Y'_0$ y $X'_0=\mathbf1_{\{Y'_0>b'\}}$. Estos observables son crecientes al agregar marcas.

**Proposición.** La construcción satisface (EnergiaSemilla) para cualquier orden fijo $a\ge1$ y (ListaSemilla), incluso con la primera integral extendida a la franja temporal central completa y las adiciones en ella. Es decir, con $\mu$ conteo por Lebesgue, $N$ los relojes, $D=\mathbb Z\times[0.49T,0.51T]$ y $Q$ una lista determinista de hasta $1+\log T$ puntos de $D$ de tiempos distintos,
$$
 \begin{aligned}
  \int_D\mathbb E|\Delta_x Y'_0|^a\,d\mu(x)&\le C_a T,\\
  \mathbb E\sum_{0\le j\le n/8}[Y'_j(N+Q)-Y'_j(N)]
      &\le C(1+\log T)^C .
 \end{aligned}
 \tag{CostosConEnlaces}
$$
Aun así, para ciertas constantes $0<b_0<B_0<\infty$,
$$
 \boxed{\displaystyle
    \liminf_{T\to\infty}
       \big\|\Pi_{(\mathcal C_{i,0})_{i=1}^q,\,
                  [b_0\log T,B_0\log T]\cap\mathbb Z}X'_0
       \big\|_2^2>0 .}
 \tag{GradosConEnlaces}
$$
Las cotas son uniformes en el compacto. Se permite dependencia en la disposición fija de las cajas.

## 2. Energía de una semilla en toda su duración

Para la construcción necesitamos la versión siguiente de (EnergiaSemilla). A duración $S\ge1$ y desplazamiento $d$ con $d/S$ en el interior compacto de las velocidades admitidas por (CU), sea $Y=H^+(S,d)$ desde el sitio cero. Entonces para $a\ge1$ fijo
$$
                   \int_{\mathbb Z\times[0,S]}
                        \mathbb E|\Delta_x Y|^a\,d\mu(x)\le C_a S .
 \tag{EnergiaCompleta}
$$

### 2.1. Márgenes de velocidad

Usamos una potencia previa $2<p_0<3$ de [G] (Pol) en un compacto con margen y la consecuencia
$$
       \|H^+(S,d)-Sg(d/S)\|_k\le C_k S^{1/p_0}
 \tag{CentrarEnlace}
$$
para cualquier orden fijo $k$. Para la parte negativa se aplica [F] (Pu), con $b=\epsilon S^{-1/p_0}$ y $M=C_0 b^{p_0-3}$ como en [F] §5.1. Para la parte positiva se domina la altura corregida por el máximo lineal a pendiente $s_0=(v')^{-1}(d/S)$, y se usa la cola superior de [F] (ColPu) a esa escala. En falta de acceso la parte positiva es cero.

Para $\zeta>0$ fijo pequeño, salvo probabilidad menor que cualquier potencia inversa de $S$, todos los óptimos accesibles permanecen en
$$
                       |i-(d/S)u|\le\zeta S,\qquad 0\le u\le S .
$$
En efecto, para $u$ entero y $0\le i\le d$ en el lado alto con desviación $\ge\zeta S/2$, el premio corregido a pendiente $s_0$ de un camino por $(i,u)$ es a lo sumo
$$
 W_u^i(s_0+h)-hi+W_{S-u}^d(s_0) .
$$
Aquí $W$ es el máximo lineal de [F] en la losa correspondiente. Con $h$ fijo positivo pequeño, por (CU) la suma de las formas con la corrección $-hi$ es a lo sumo $Sv(s_0)-h\zeta S/4$. Se usa la cola superior de los máximos a tolerancia de orden $S$ y (CentrarEnlace) para el premio total. En una duración menor que uno basta la cuenta factorial de caminos. El otro lado usa $-h$. Se suman $O(S^2)$ pruebas y se pasa a tiempos reales por monotonía de la posición entre enteros, incluyendo ambos extremos.

Así, en la segunda mitad del camino todo sitio donde se cobra una marca tiene velocidad desde la semilla en un compacto admisible. En la primera mitad ocurre lo mismo para la velocidad hacia el destino. Elegimos $\zeta$ con margen suficiente para desplazar la fila en uno y cambiar la duración larga en hasta $\zeta S$. Los tiempos acotados se absorben en constantes por la cota de Poisson en el rectángulo.

### 2.2. Los dos sentidos del cobro

Por Mecke se suman las pérdidas por quitar una marca y sólo contribuyen las cobradas en un mismo óptimo fijado cuando hay acceso. En la segunda mitad, a tiempo $u$ en la fila $i$, la pérdida se acota por la variable $G(i,u)$ de [predicción del bit](prediccion_bit.md) §2.1. Usamos infinito si al agregar la marca se accede por primera vez a esa posición. La prueba de (CaminoTestigo) de esa nota vale para el conjunto determinista de puntos con $S/2\le u\le S$, $i/u$ en el compacto ampliado. En detalle, para $y_0\le y\le S$ se empieza la comparación con $L=\lfloor c_0 y\rfloor\le u$ y pendiente $(v')^{-1}(i/u)$. Los horizontes crecen hasta $u$ y se cierran en la semilla. Las pruebas de nivel $l$ siguen siendo locales en radio $C\Lambda^{l+1}y$, con probabilidad a lo sumo $C(1+\Lambda^l y)^C e^{-c_1 y2^l}$, pues en esa comparación sólo se requiere el margen de la pendiente, $u$ comparable con $S$ y el tamaño inicial $L\le u$. Al contar testigos en celdas se usa únicamente que la región cabe en un rectángulo de lados $O(S)$. Así, con el supremo sobre caminos, la esperanza de la cantidad de marcas cobradas de $G>y$ en esta región es $O(S e^{-c_2 y})$.

Para la primera mitad pasamos el resto del premio a una máscara invertida. Inicialmente vale cero en $d$ y $-\infty$ en los demás sitios. Una marca de $i$ en el recorrido inverso hace
$$
 w_i\leftarrow1+w_i,\qquad w_{i-1}\leftarrow\max(w_{i-1},1+w_i)
$$
con valores anteriores. Hasta la primera marca invertida de $d$ no hay cambios. Si su edad es $V$, inmediatamente después vale $w_j=\max(a_j,a_{j+1})$ con $a_d=1$ y $a_j=-\infty$ en los demás sitios. En adelante esta identidad se preserva actualizando $a_i\leftarrow1+\max(a_i,a_{i+1})$. Dado $V$, los relojes de edades mayores son ordinarios independientes por la propiedad fuerte de Markov. Se descarta $V>\zeta S$ a costo exponencial.

Si $w_i$ es finito, el aumento de cualquiera de las dos entradas de la máscara cuesta a lo sumo
$$
               1+(w_i-w_{i-1})^+\le 1+(a_{i+1}-a_i)^+ ,
$$
con cota infinita si $a_i=-\infty$. Para $w_i=-\infty$ no hay aumento. El aumento del premio es a lo sumo el del máximo de las coordenadas de cambio, por la representación del premio como máximo de altura más máscara. En particular si ese costo es finito no se pierde el acceso al retirar la marca de un ganador. El lado derecho es el mismo costo local para la semilla reflejada, con la convención de §2.1 de la referencia en los casos infinitos. En el margen de §2.1 de esta nota, el tiempo de esa semilla $S-u-V$ es al menos $(1/2-\zeta)S$. Se aplica la misma prueba de testigos dado $V$ y después se integra. El orden de las celdas visitadas vale al invertir a la vez espacio y tiempo, que es todo lo que necesita la cuenta de caminos testigo.

En ambos sentidos integramos las colas hasta $S$. Si el costo supera $S$ en alguna marca del óptimo, se paga $Y^{a+1}$ para el total, con probabilidad del evento $O(S e^{-c_2S})$ dentro del margen. Se usa el mismo mayorante fuera del margen, de probabilidad menor que toda potencia inversa de $S$. Como $Y$ tiene normas de todo orden fijo $O(S)$ por la cuenta de palabras de [A] (Cam), basta Cauchy–Schwarz. Esto prueba (EnergiaCompleta).

## 3. Las listas y sus enlaces

### 3.1. El tramo central

Sean $t_-=0.49T$, $t_+=0.51T$,
$$
     K=\left\lfloor\frac{t_+-t_-}{(\log T)^2}\right\rfloor,\qquad
     L=(t_+-t_-)/K,\qquad
     u_k=t_-+kL,\quad 0\le k\le K .
$$
Elegimos $\theta<1$ fijo suficientemente próximo a uno para que $c/\theta$ siga en un compacto admisible, uniformemente en las pendientes. Ponemos $d_*=\lceil4L\rceil$, $m_0=\lfloor n/(4d_*)\rfloor$. Para $1\le i\le q$, $1\le l\le m_0$, la lista $(i,l)$ prescribe la fila
$$
              x_{k,i,l}=\lfloor-c(T-u_k)\rfloor
                            +\lfloor(r_i+1/3)n\rfloor+d_* l .
 \tag{PuntosLista}
$$
La prescripción es en el tiempo $u_k$. Para $k<K$ se exige llegar a $x_{k+1,i,l}$ ya en $u_k+\theta L$ y permanecer allí hasta $u_{k+1}$. Los desplazamientos son $d_k=cL+O(1)$, independientes de $(i,l)$. En cada tramo se maximiza el premio entre los dos puntos prescritos durante $\theta L$ y se cobran todas las marcas de la permanencia final. Por el sentido del movimiento el tramo sólo consulta las filas intermedias, incluidas las dos extremas, en su propio intervalo temporal. Estas regiones para las distintas listas son disjuntas y las de la lista $(i,l)$ están íntegramente en $\mathcal C_{i,0}$, pues el error de posición dentro de cada tramo es $O(L)=o(n)$.

Definimos $W_{i,l}$ sumando los $K$ premios $H^+$ y los $K$ conteos verticales correspondientes, incluso si falta acceso en algún tramo. La falta de alguno de los accesos tiene probabilidad menor que cualquier potencia inversa de $T$ por el cono y la unión sobre $q m_0 K$ tramos, porque $L\asymp(\log T)^2$. Los $W_{i,l}$ son independientes e idénticamente distribuidos. Cada uno se escribe
$$
               W=V+Z,\qquad Z\sim{\rm Pois}((1-\theta)(t_+-t_-)),
 \tag{RuidoVertical}
$$
donde $V$ es la suma de los premios $H^+$ e independiente de $Z$.

A tiempos de corte deterministas los relojes ordinarios no tienen marcas casi seguramente. Para las adiciones deterministas en los extremos de $D$ se asigna cada una al tramo central. Dentro del tramo se asigna la marca en un corte al subintervalo que termina en él, salvo en $t_-$, donde se asigna al primero. Se interpreta que en $t_-$ se impone el punto de paso justo antes de esa posible marca y en $t_+$ justo después.

### 3.2. Apertura y cierre de las listas

Sea $w=C_0 n$ con $C_0$ fijo grande según la disposición de cajas. Todos los caminos pasan por las mismas filas $\lfloor-c(T-u)\rfloor$ en $u=t_--w,t_++w$. Los tramos desde el inicio hasta el primero de esos puntos y desde el segundo hasta el destino se optimizan sin restricciones intermedias. Cada uno de los dos enlaces de duración $w$ desde el eje a la lista o de vuelta al eje exige un desplazamiento de velocidad $v_*=c+O(1/C_0)$.

Para cada enlace elegimos una fracción $\vartheta$ dependiendo sólo de $v_*$ y $c$, e imponemos estar en la última fila del enlace al cabo de $\vartheta w$ y permanecer allí. Se optimiza el primer tramo y se cobran todas las marcas del resto. Elegimos $\vartheta$ para que
$$
       F(\vartheta,v_*)=\vartheta g(v_*/\vartheta)+1-\vartheta
                              =F(\theta,c).
 \tag{IgualarEnlaces}
$$
En efecto, para $\vartheta$ en un intervalo fijo pequeño a ambos lados de $\theta$ interior a $(0,1)$ y $v_*$ suficientemente próximo a $c$, se mantiene $v_*/\vartheta$ en un compacto admisible. Allí $g'(u)=-s(u)$, donde $s(u)=(v')^{-1}(u)$, y
$$
                 \partial_\vartheta F=v(s(v_*/\vartheta))-1>0
$$
uniformemente. Esto se deduce de la fórmula dual y $v(s)>1$ a pendientes interiores, como en [A]. Por continuidad uniforme y monotonía se obtiene (IgualarEnlaces) si $C_0$ es grande. En particular no hay azar en esos tiempos de paso.

Definimos $D_T$ como la suma de los dos premios de forma de los tramos comunes, usando su velocidad efectiva, más $2w F(\theta,c)$. Existe $\varepsilon_T\downarrow0$ tal que, salvo probabilidad menor que cualquier potencia inversa de $T$, están disponibles todas las listas con todos sus enlaces y
$$
            |Y'_0-D_T-\max_{i,l}W_{i,l}|\le\varepsilon_T H ,
 \tag{SoloCentro}
$$
incluso con ese error para el premio de cada lista respecto de $D_T+W_{i,l}$. Para comprobarlo, los enlaces se centran en su forma por (IgualarEnlaces). La norma de cualquier orden fijo del error en cada premio de enlace extendido con $H^+$ es $O(\sqrt n)$ por (CentrarEnlace) en el tramo optimizado y el conteo de Poisson en el tramo vertical. Para los tramos comunes es $O(T^{1/p_0})$. Ambas escalas son menores que $H$ por una potencia de $T$ salvo logaritmos. Se puede tomar $\varepsilon_T=T^{-\alpha}$ con $\alpha>0$ suficientemente pequeño y usar Markov a órdenes arbitrarios y unión. La falta de acceso cuesta menos que toda potencia inversa por el cono. Las mismas estimaciones valen para cada traslado, incluso simultáneamente sobre $O(n)$ traslados por unión. No se usó independencia entre enlaces de listas diferentes.

## 4. Átomos y cercanía al máximo central

Para los conteos de (RuidoVertical), sean $k$ entero y $d$ entero con $0\le d\le H$. Se cumple
$$
 \begin{aligned}
    \mathbb P(W=k)&\le (C/H)\mathbb P(W>k)+T^{-30},\\
    \mathbb P(W\ge k-d)&\le C\mathbb P(W>k)+T^{-30}.
 \end{aligned}
 \tag{AtomoLista}
$$
Basta probarlo para $Z$ pues se puede condicionar en $V$. Sea $\lambda=\mathbb E Z\asymp T$. Descartamos $Z>\lambda+C_1\sqrt{T\log T}$ a costo $\le T^{-30}$ por Chernoff. En el resto, para cada entero $j\ge0$ hasta ese umbral y $1\le a\le H+1$ entero se tiene
$$
          \frac{\mathbb P(Z=j)}{\mathbb P(Z=j+a)}
             =\prod_{h=1}^a\frac{j+h}{\lambda}
              \le \exp(C a\sqrt{\log T/T})\le C' .
$$
Para la primera desigualdad sumamos en $a$ a partir de uno con $j=k$. Para la segunda usamos $a=d+1$ y sumamos en $j\ge k-d$ dentro del resto.

Sea $U$ el máximo de $m_0$ de las listas de una caja o de las $q m_0$ de todas las cajas. Escribimos $d_1$ para esa cantidad de listas. De (AtomoLista) se obtiene
$$
      \sup_k\mathbb P(U=k)\le C/H,\qquad
      \mathbb P(W_{i,l}\ge U-H)\le C/m_0
 \tag{PocaMasaLista}
$$
si la lista indicada es una de las consideradas. En efecto, para la primera cota la masa está acotada por $d_1\mathbb P(W=k)\mathbb P(W\le k)^{d_1-1}$, y $d_1 p(1-p)^{d_1-1}\le 1$ para $0\le p\le1$. Para la segunda usamos como $k$ el máximo de las demás listas, independiente de la indicada. La probabilidad de victoria estricta no supera $1/d_1$ por simetría. La cantidad $H$ se puede redondear hacia abajo.

## 5. Costo de eliminar o agregar puntos

### 5.1. Energía

Para una sola lista y un solo tramo central $k$ de (PuntosLista) sea $V_k$ su premio $H^+$ más el conteo vertical, extendido así también en falta de acceso. Sea
$$
            E_k=\sum_{x\ {\rm del\ tramo}}
                      |V_k(N)-V_k(N-\delta_x)|^a ,
$$
con suma en las marcas originales de su región. Por (EnergiaCompleta) y Mecke se tiene $\mathbb E E_k\le C_a L$. La parte vertical aporta exactamente su conteo. Para cada $b\ge1$ fijo, $\|E_k\|_b\le C_{a,b}L^{2(a+1)}$, pues basta la potencia $a+1$ del número de marcas en un rectángulo de volumen $O(L^2)$.

En una lista los $E_k$ son independientes en $k$. Por tanto, para $b$ par fijo,
$$
        \left\|\sum_{k<K}(E_k-\mathbb E E_k)\right\|_b
                     \le C_{a,b}\sqrt K\, L^{2(a+1)} .
$$
Se expande la potencia $b$ y cada índice de un sumando no nulo figura al menos dos veces, con a lo sumo $C_b K^{b/2}$ términos. La esperanza del máximo de estas sumas centradas en módulo sobre las $q m_0$ listas cuesta a lo sumo el lado derecho multiplicado por $(q m_0)^{1/b}$, que es $o(T)$ eligiendo por ejemplo $b\ge4$. Con los términos medios resulta
$$
                   \mathbb E\max_{i,l}\sum_{k<K} E_k^{(i,l)}
                        \le C_a T.
 \tag{EnergiaGanador}
$$
En particular la misma cota vale para la energía de $U$ por la fórmula de eliminación. Quitar una marca que disminuye el máximo debe disminuir el premio de cualquier lista ganadora y la pérdida no supera la de esa lista.

Para $Y'_0$ fijamos una ganadora y usamos lo mismo en la franja $D$. Hay que descartar que se pierda acceso por quitar una sola marca. En cada puente central entre los puntos fijados, la probabilidad de que falte acceso antes o después de alguna eliminación es $O((1+L^2)e^{-c_1L})$. Para el segundo caso se suma sobre los puntos de su rectángulo y se usa Mecke, pues al eliminar el punto queda el ambiente ordinario. La suma sobre todos los tramos sigue siendo menor que cualquier potencia inversa de $T$. Fuera de ese evento cada eliminación en $D$ que disminuye el premio ganador pierde a lo sumo lo que pierde su $V_k$, ya que los tramos se optimizan por separado. Si no hay ningún ganador accesible, quitar puntos no disminuye el valor cero. En el evento descartado basta el número de marcas del rectángulo completo de $m+1$ filas elevado a $a+1$, de normas polinómicas en $T$. Cauchy–Schwarz y (EnergiaGanador) concluyen la primera cota de (CostosConEnlaces).

### 5.2. Adiciones deterministas

Para un traslado fijo, cada punto de $Q$ afecta a lo sumo una de las listas y dentro de ella a lo sumo un tramo. Salvo probabilidad menor que cualquier potencia inversa de $T$ se tiene (SoloCentro), y además todos los rectángulos de los tramos centrales contienen a lo sumo $L^3$ marcas cada uno, por Chernoff. En ese éxito la modificación total de cualquier lista por $Q$ está acotada por
$$
                      D_Q=|Q|(L^3+|Q|+1) .
$$
Las adiciones no afectan a los tramos exteriores y no hay faltas de acceso originales. Si el máximo mejora, una lista afectada debía estar originalmente a déficit a lo sumo $D_Q+2\varepsilon_T H\le H$ respecto del máximo de los $W$ trasladados. Se aplica (PocaMasaLista) por traslación. La mejora media en ese éxito es a lo sumo $C D_Q |Q|/m_0$ por unión. Fuera del éxito se usa el conteo de marcas del rectángulo completo más $|Q|$ y Cauchy–Schwarz. Sumando sobre $O(n)$ traslados basta $n/m_0=O(L)$ para concluir la segunda cota de (CostosConEnlaces).

## 6. Proyección del bit con su propia mediana

Sea $U_i=\max_l W_{i,l}$ y $U=\max_i U_i$. Ponemos $b=\lfloor b'-D_T\rfloor$, $A_i=\mathbf1_{\{U_i>b\}}$ y $\widetilde X=\mathbf1_{\{U>b\}}$. Por (SoloCentro) y la cota de los átomos de (PocaMasaLista),
$$
  \|X'_0-\widetilde X\|_2^2\le C(\varepsilon_T+H^{-1})+o(1)=o(1).
$$
En efecto sólo importa $U$ en un intervalo de radio $1+\varepsilon_T H$ junto al umbral, salvo la falla de la comparación. Por lo mismo $\mathbb P(Y'_0=b')=o(1)$. La definición de la mediana implica $\mathbb P(\widetilde X=0)\to1/2$. Las cajas son independientes y los $U_i$ idénticamente distribuidos, luego $\mathbb P(A_i=0)\to 2^{-1/q}$. En particular sus varianzas quedan separadas de cero.

En una caja usamos el recorte $F_i=\min\{1,(U_i-b)^+/(\epsilon H)\}$, $\epsilon>0$ fijo. De (PocaMasaLista) y (EnergiaGanador),
$$
        \|F_i-A_i\|_2^2\le C\epsilon,\qquad
        \sum_{k\ge1} k\|\mathcal P_k F_i\|_2^2\le
                                  C_\epsilon T/H^2=C_\epsilon\log T .
$$
En la primera desigualdad basta contar los $\lfloor\epsilon H\rfloor$ enteros estrictamente sobre $b$ hasta el fin del recorte. En la segunda usamos la fórmula de energía de Poisson de [predicción del bit](prediccion_bit.md) §3. Así los grados $>B_0\log T$ cuestan a lo sumo $C_\epsilon/B_0$ en varianza.

Para el otro extremo, en esa misma caja sean $x$ un punto y $Q$ una lista de hasta $\log T$ puntos de tiempos distintos entre sí y del de $x$. Se cumple
$$
             \|\Delta_x F_i(N+Q)\|_{4/3}
                \le C_\epsilon (1+\log T)^C H^{-1}m_0^{-3/4} .
 \tag{InsercionConEnlaces}
$$
Si $x$ está fuera de las regiones centrales de las listas de esa caja la diferencia es cero. Si no, hay una única lista candidata. Cuando todos los rectángulos de los tramos de la caja tienen conteos $\le L^3$, el efecto de $Q+\delta_x$ en una lista está acotado por $D_{Q+\delta_x}$ de §5.2. Aquí $W$ usa $H^+$ incluso si falta acceso y el conteo bruto es suficiente. Para que la diferencia sea positiva, la lista candidata sin adiciones debe estar a déficit a lo sumo $D_{Q+\delta_x}\le H$ del máximo original de la caja. Esto se debe a que no disminuye ninguna de las otras opciones. La diferencia cuesta a lo sumo $D_{Q+\delta_x}/(\epsilon H)$ y el evento tiene probabilidad $O(1/m_0)$ por (PocaMasaLista). La excepción de los conteos se absorbe con la cota uno, lo que prueba (InsercionConEnlaces).

Aplicamos (GradosNormalizados) de [objetivo](objetivo.md) §37.1 a $\Delta_x F_i$ con exponente cuatro y grados hasta $\lfloor b_0\log T\rfloor$, $b_0<1$. La hipótesis de segunda norma vale por acotación. Distinguimos un argumento de cada núcleo como en la prueba de (RecorteBit), con costo de volumen de la caja $O(nT)$. Se obtiene
$$
 \sum_{1\le k\le b_0\log T}\|\mathcal P_k F_i\|_2^2
   \le C_\epsilon(1+\log T)^C(16e)^{2b_0\log T}
                  \frac{n T}{H^2 m_0^{3/2}}=o(1)
$$
para $b_0$ suficientemente pequeño. En efecto $m_0\asymp n/L$, de manera que el último cociente es $O((1+\log T)^4/\sqrt n)$.

Tomando primero $\epsilon$ pequeño y luego $B_0$ grande, la proyección de $A_i$ en los grados de (GradosConEnlaces) tiene segunda norma uniformemente separada de cero, por la contracción de las proyecciones y la varianza de $A_i$. Se usa $\widetilde X=1-\prod_i(1-A_i)$. Al proyectar en las cajas, en grados positivos en cada una, sólo queda salvo signo el producto de las proyecciones de los $A_i$. La segunda norma es el producto de las segundas normas. Como $q$ es fijo y $\|X'_0-\widetilde X\|_2=o(1)$, esto concluye (GradosConEnlaces). $\square$

**Limitación precisa.** El cobro íntegro de los enlaces y la optimización entre los puntos de paso, junto con los dos costos de inserción, permiten aquí un bit con masa conjunta a grados logarítmicos en todas las cajas. La familia de listas se impone antes de observar los relojes. Omite, entre otras opciones, cambios entre listas en la propia franja central y competidores cerca de la característica. Tampoco se ha probado una pérdida pequeña respecto del premio irrestricto. Estas diferencias impiden trasladar al bit de OSBD la masa que se acaba de exhibir.

## 7. Variación con pérdida sublineal en el premio

**Refuerzo.** Para cualquier $d_0>0$ fijo se puede escoger una variante de las listas anterior con (CostosConEnlaces), (GradosConEnlaces) y además
$$
 \boxed{\displaystyle
       0\le H^+_{0,T}(-m,0)-Y'_0,\qquad
       \|H^+_{0,T}(-m,0)-Y'_0\|_a\le C_{a,d_0}\frac{T}{(\log T)^{d_0}}
             \quad (1\le a<\infty).}
 \tag{PerdidaEnlaces}
$$
La normalización y los parámetros del tramo central cambian a
$$
   H=\sqrt{\frac{T}{(\log T)^{1+d_0}}},\quad
   n=\lfloor\sqrt{TH}\rfloor,\quad
   K=\left\lfloor\frac{t_+-t_-}{(\log T)^B}\right\rfloor,\quad
   L=(t_+-t_-)/K,\qquad
   \theta_T=1-(\log T)^{-d_0}.
$$
Se usa $\theta_T$ en los tramos centrales de §3.1. En (IgualarEnlaces) mantenemos la referencia $\theta<1$ fija para abrir y cerrar las listas. Elegimos $B>2$ fijo tan grande que
$$
                        B(1-2/p_0)>5+d_0
$$
para una potencia previa $p_0>2$ del compacto ampliado. En particular $T^3/n^4\sim(\log T)^{1+d_0}$.

### 7.1. Costos y pérdida

Los desplazamientos por tramo divididos por $\theta_TL$ siguen en el mismo tipo de compacto y $L$ sigue siendo una potencia fija del logaritmo salvo redondeo. La prueba de (SoloCentro) conserva $\varepsilon_T=T^{-\alpha}$ con $\alpha>0$ fijo suficientemente pequeño. La variable $Z$ en (RuidoVertical) tiene ahora media
$$
                   \lambda=0.02\,T/(\log T)^{d_0}.
$$
En (AtomoLista) se sustituye el corte alto por $\lambda+C_1\sqrt{\lambda\log T}$ y se usa $H\sqrt{\log T/\lambda}=O(1)$. (PocaMasaLista) mantiene sus conclusiones. Las pruebas de §5 son por tanto las mismas, pues la constante de la potencia en la cota de listas cortas puede depender de $B$. Se obtiene (CostosConEnlaces).

Para (PerdidaEnlaces) basta conservar una sola lista fija para minorar el premio restringido. En los dos enlaces de apertura y cierre la pérdida de forma respecto de un tramo de velocidad $c$ se acota en módulo por $C n$. En cada tramo central, por la regularidad de $g$ en el compacto,
$$
 \big|\theta_T L g(d_k/(\theta_TL))+(1-\theta_T)L-Lg(c)\big|
                    \le C\big(L(\log T)^{-d_0}+1\big).
$$
En los tramos comunes sólo cuesta $O(1)$ en total ajustar las velocidades redondeadas. Para las fluctuaciones se suma por desigualdad triangular (CentrarEnlace) y la cota de norma del conteo vertical centrado. El costo de los tramos centrales en norma de orden fijo es a lo sumo $C_a K(L^{1/p_0}+\sqrt L)=O_a(T/\sqrt L)$, absorbido en (PerdidaEnlaces) por la elección de $B$ y $p_0<3$. El exterior cuesta $O_a(T^{1/p_0}+\sqrt n)$ y la semilla irrestricta verifica (CentrarEnlace). Si falta acceso en la lista se absorbe el costo mediante Cauchy–Schwarz y la probabilidad menor que toda potencia inversa. Esto demuestra (PerdidaEnlaces).

### 7.2. Concentración de la parte optimizada alrededor de su propia media

Separando $W_{i,l}=V_{i,l}+Z_{i,l}$ como en (RuidoVertical), ahora se tiene
$$
              \max_{i,l}|V_{i,l}-\mathbb E V_{i,l}|
                                    \le H/\log T
 \tag{SoloVertical}
$$
salvo probabilidad menor que toda potencia inversa de $T$. Las medias son iguales en todas las listas. Para probarlo se trunca cada premio optimizado a $L^3$. Es a lo sumo el conteo en un rectángulo de volumen $O(L^2)$, luego la probabilidad de alterar cualquiera de los premios y la diferencia de medias sumada son menores que toda potencia inversa de $T$. Por (CentrarEnlace) la suma de las varianzas de los $K$ premios de una lista cuesta $O(T L^{-(1-2/p_0)})$, también después de truncar por contracción. Para variables independientes centradas de módulo $\le L^3$ y suma de varianzas $\sigma^2$ la probabilidad de desvío de la suma en módulo mayor que $u$ es a lo sumo
$$
          2\exp\left(-c_1\min\{u^2/\sigma^2,u/L^3\}\right).
$$
En efecto para $|a|\le1/L^3$ se usa $e^{a y}\le1+a y+C a^2y^2$ para cada sumando $y$ y se multiplica, eligiendo $|a|=\min(u/(2C\sigma^2),1/L^3)$ en cada cola. A $u=H/(2\log T)$, el primer exponente es al menos una constante por $(\log T)^{B(1-2/p_0)-3-d_0}$, que crece más rápido que $(\log T)^2$. El segundo crece como potencia positiva de $T$ salvo logaritmos. Se concluye por unión.

### 7.3. Grados del ruido vertical

En §6 sustituimos $U_i$ por $\max_l Z_{i,l}$ y $D_T$ por $D_T+\mathbb E V_{1,1}$. Por (SoloVertical) y (SoloCentro) el error de aproximación del premio es $o(H)$ con probabilidad tendiendo a uno. Las cotas (AtomoLista) y (PocaMasaLista) valen para $Z$ sin $V$ por su propia demostración. Se conserva así la aproximación del bit en segunda norma, con la misma mediana del premio restringido y varianzas de los $A_i$ separadas de cero.

La energía del recorte vertical es a lo sumo
$$
                   C_\epsilon\lambda/H^2=O_\epsilon(\log T).
$$
En efecto en el máximo de conteos de una caja toda pérdida por eliminación es de tamaño uno y se cobra en una misma lista ganadora. Su conteo tiene media $O(\lambda)$ por unión de las colas de Poisson sobre $m_0$ listas por encima de $2\lambda$. Aquí importa retirar la parte optimizada **antes** de usar la energía, pues la cota con el premio completo sólo daría $O_\epsilon((\log T)^{1+d_0})$. Por el lado de los grados bajos, (InsercionConEnlaces) sigue siendo válida para el recorte vertical, con efecto de una adición a lo sumo $1/(\epsilon H)$ y déficit necesario de la lista original $\le 1+\log T$. En la cota integrada el factor $nT/(H^2m_0^{3/2})$ es todavía una potencia fija del logaritmo dividida por $\sqrt n$. La misma elección de un $b_0$ pequeño y un $B_0$ grande en §6 da (GradosConEnlaces). $\square$

**Límite de esta mejora.** (PerdidaEnlaces) conserva la forma a una precisión que puede ser cualquier potencia inversa fija del logaritmo en la velocidad. El costo en altura que resulta sigue siendo mucho mayor que la escala $H$ del bit. La construcción no compara los bits a su escala de fluctuación.

## 8. Adiciones deterministas en toda la duración de un puente

**Lema bajo (CU).** Esta versión de (ListaSemilla) de [predicción del bit](prediccion_bit.md) permite tiempos arbitrarios, incluso cerca de los dos extremos, y suma sobre todos los traslados. Usamos de nuevo las condiciones de §2 para $S,d$. Sean $Y_j=H^+_{0,S}(j,j+d)$ y $Q$ una lista de puntos deterministas a tiempos distintos en $[0,S]$, de cardinal a lo sumo $C_0(1+\log S)$. En los extremos se admite una adición después de iniciar y antes de terminar. Para todo $a\ge1$ fijo,
$$
         \boxed{\displaystyle
         \sum_{j\in\mathbb Z}
             \mathbb E\left(\left[Y_j(N+Q)-Y_j(N)\right]^a\right)
                          \le C(1+\log S)^C .}
 \tag{ListaCompleta}
$$
Las constantes pueden depender de $C_0,a$ y el compacto ampliado. Probaremos además una versión en la que la mejora de un puente implica la presencia de un candidato en los datos sin adiciones.

### 8.1. Una banda que conserva los ganadores modificados

En el ensayo $j=0$ ponemos $v_*=d/S$ y $s_0=(v')^{-1}(v_*)$. Sea $R=S^{15/16}$. Salvo probabilidad menor que toda potencia inversa de $S$, todo camino en $N+Q$ de premio al menos $Y_0(N)-S^{3/4}$ se mantiene en
$$
                        |i-v_* u|\le R,\qquad 0\le u\le S .
 \tag{BandaConLista}
$$
Se pide a la vez el acceso sin adiciones. Para comprobarlo aplicamos el argumento de §2.1 en los tiempos enteros y de la lista, tomando $h=c_1 S^{-1/16}$ con $c_1>0$ fijo pequeño. Si un sitio de paso está por encima de $v_*u+R/2$, corregimos todo el tramo anterior a pendiente $s_0+h$ y el tramo posterior a $s_0$. Partimos cada tramo en las marcas añadidas que el camino utiliza, cobrando separadamente por cada una a lo sumo $1+|s_0|+h$ por premio más corrección de su paso. Para cada parte se usa un máximo lineal ordinario hacia su extremo. Todos los tiempos posibles están en la lista determinista, la malla entera y los dos extremos. Todas las filas están entre cero y $d$. Salvo probabilidad menor que toda potencia inversa de $S$ esos máximos cumplen su mayoración por la forma a su duración más $S^{3/4}$, simultáneamente, por [F] (ColPu) y unión sobre una cantidad polinómica de pruebas. Las duraciones menores que uno se tratan por [A] (Cam). En los cortes por marcas añadidas, antes y después de una de ellas no hay marca ordinaria simultánea casi seguramente.

Así el premio total corregido a $s_0$ queda a lo sumo
$$
          Sv(s_0)+C S h^2-hR/2+C(1+\log S)S^{3/4}.
$$
El término negativo domina a los otros errores, pues $hR=c_1 S^{7/8}$ y se tomó $c_1$ pequeño. Esto contradice (CentrarEnlace) para la semilla original fuera de otra excepción de cualquier orden. Se usa $-h$ para el otro signo. La monotonía espacial a lo largo del camino entre enteros absorbe el paso de $R/2$ a $R$, también para ambos lados de una marca. Se obtiene (BandaConLista).

### 8.2. Separar las adiciones anteriores y posteriores a una brecha

Hay un tiempo determinista $\tau\in[S/3,2S/3]$ a distancia al menos $c_2 S/(1+\log S)$ de todos los tiempos de $Q$. Se toma el punto medio de una brecha de longitud máxima en ese tercio. Para cada fila $y$ con $|y-v_*\tau|\le R$ consideramos dos semillas en el corte. A la derecha en tiempo, la semilla ordinaria en $y$. A la izquierda, la máscara invertida de §2.2 con destino $y$.

Para una adición $(i,u)$ en la banda de (BandaConLista) y $u>\tau$ usamos el costo $G(i,u)$ de la semilla iniciada en $y$ a tiempo $\tau$, en los datos sin adiciones. Si $u<\tau$ usamos el costo de la máscara de §2.2 al llegar a esa marca desde $y$. Simultáneamente en todas esas $y$ y todos los puntos pertinentes los costos son $\le C_b(1+\log S)$ salvo probabilidad $O_b(S^{-b})$, para $b$ fijo arbitrariamente grande. En efecto, las velocidades desde el corte hacia la adición, o de ella al corte, están a distancia $O(R(1+\log S)/S)=o(1)$ de $v_*$. También para la máscara, después de descartar que la primera marca invertida de alguna $y$ tenga edad mayor que $(1+\log S)^2$, se mantienen en un compacto admisible. Dada esa primera edad se usan los relojes posteriores en sentido invertido. Se aplica la prueba de gradiente de [predicción del bit](prediccion_bit.md) §2.1 a la **duración entre corte y adición**, descontando en la máscara el tiempo de arranque. Esta duración es mucho mayor que el umbral del costo. La suma de las cotas de testigos es exponencial en el umbral. La unión sobre $O(S(1+\log S))$ pruebas da la afirmación.

En el éxito anterior, fijemos un óptimo mejorado. Podemos retener de $Q$ sólo las marcas que cobra, pues la trayectoria sigue disponible y las adiciones no disminuyen el premio. Por (BandaConLista) están en el margen exigido, igual que su fila $y$ de paso en $\tau$. A partir de esa fila se propaga el máximo hacia el destino y el máximo invertido hasta el origen. En cada lado la ganancia total no supera la suma de los costos originales de ese lado. En efecto si las coordenadas modificadas están dominadas por las originales más $b_1$, también lo están después de cada operación común. En una marca adicional basta pagar además su costo en los datos originales. Como todos los costos son finitos, la comparación conserva el soporte accesible. Esto prueba
$$
                        Y_0(N+Q)-Y_0(N)\le C_b'(1+\log S)^2 .
 \tag{GananciaListaCompleta}
$$
El valor sin adiciones por la fila $y$ del corte está a su vez acotado por $Y_0(N)$.

Si hay mejora estricta, identificamos un candidato en los datos originales. Cuando hay alguna adición cobrada antes de $\tau$, tomamos la primera cronológica $(i,u)$. El prefijo del camino hasta inmediatamente antes de ella está disponible en $N$ y termina en $i$ o $i-1$. El premio posterior hasta $y$ puede sustituirse por el óptimo ordinario desde esa posición con pérdida acotada por la suma de los costos de la máscara. Se usa la comparación de perfiles hasta esa adición incluida. Del corte al destino se sustituye el tramo completo. Si no se cobraron adiciones antes del corte, tomamos la última cobrada después de él. Se procede en el otro sentido, usando como posición inmediatamente posterior el sitio $i$. En ambos casos, para algún $(i,u)\in Q$ existe un camino en $N$ de premio al menos
$$
                   Y_0(N)-C_b'(1+\log S)^2
$$
que en $u$ pasa por $i$ o $i-1$. En tiempos deterministas sin marcas originales no hay distinción entre los lados del corte.

### 8.3. Conteo de candidatos para cualquier corte

Fijemos $0\le u\le S$ determinista. Para $z_*\le C_*(1+\log S)^2$, el número de filas por las que puede pasar en ese instante un camino de premio al menos $Y_0-z_*$ tiene esperanza $O((1+\log S)^C)$. Por (BandaConLista) con lista vacía basta considerar las filas $i$ en esa banda, pues hay a lo sumo $d+1$ sitios en total. Usamos el argumento de (CandidatoSemilla) en la mitad larga. Damos detalles para el sentido invertido, donde la semilla de la máscara se inicia en tiempo aleatorio.

Ponemos $L_1=\lceil(1+\log S)^{80}\rceil$. Si $u\ge S/2$, la velocidad $i/u$ es admisible y se aplica (UltimoTubo) de [predicción del bit](prediccion_bit.md) a la semilla con horizonte $u$. Se eleva el prefijo óptimo con un ensayo en un tubo determinista de radio $C L_1^{7/8}$ durante las últimas $L_1$ unidades del prefijo. Si $u<S/2$, el premio desde la fila $i$ en $u$ hasta el destino es $w_i=\max(a_i,a_{i+1})$ de §2.2. Descartamos $V>(1+\log S)^2$. Para cualquiera de las filas $y=i,i+1$ que logre un valor finito, la semilla reflejada tiene velocidad en módulo
$$
                       (d-y)/(S-u-V)
$$
en el compacto admisible. Dado $V$ aplicamos (UltimoTubo) de la misma forma. Durante las primeras $L_1$ unidades de tiempo después de $u$ en las coordenadas físicas, todos esos prefijos reflejados óptimos están, salvo error menor que cualquier potencia inversa de $S$, en el tubo **determinista**
$$
     |x-i-(d-i)w/(S-u)|\le C L_1^{7/8},\qquad
                        0\le w\le L_1
$$
a tiempo $u+w$. El error de desplazar el extremo en uno y cambiar la duración en $V$ es $O(1+L_1(1+\log S)^2/S)$. El tubo queda separado de la primera marca invertida. Elevar el valor elegido de $a_y$ eleva al menos en la misma cantidad el máximo $w_i$ cuando $y$ era ganador.

En ambos casos se agrega en el tubo un Poisson de tasa $8(1+z_*)/L_1$. Si $i$ es candidato, al optimizar la parte larga y cobrar las adiciones en su trayectoria se eleva estrictamente el premio total con probabilidad condicional al menos $1/2$. La longitud temporal disponible es $L_1$, con marcas cobrables sin cambiar las decisiones de avance del óptimo original. En el sentido invertido se usa este hecho en la semilla reflejada y después la fórmula de $w_i$. Todo ganador de la semilla física en el ambiente modificado debe tocar el tubo físico cuando hay mejora. El ensayo de cada $i$ es distinto y el tubo se fijó antes de ver el ambiente.

Para completar el conteo, el volumen del tubo es $O(L_1^{15/8})$, de modo que por el cuadrado de la tasa adicional cuesta $O((1+\log S)^{-6})$. Como en §2.3 de la referencia, la densidad de Poisson de la prueba tiene segunda norma acotada y probabilidad de exceder dos menor que cualquier potencia inversa de $S$. Tras el cambio de medida y Cauchy–Schwarz en ese exceso basta contar los tubos tocados por un mismo ganador prefijado en la ley ordinaria. La posición del ganador en $u$ queda a distancia $O(L_1)$ de cualquier centro tocado, salvo probabilidad $O(S e^{-c_3 L_1})$. Se usa el cono de Poisson hacia adelante o hacia atrás, y unión sobre las $d+1$ posiciones posibles en el corte. Las excepciones cuestan a lo sumo $O(S)$ sitios por muestra y los errores se absorben. Queda probado el conteo.

### 8.4. Suma de traslados

Para la lista trasladada por $-j$ usamos §8.2 en el ensayo de origen cero. A $u$ fijo de una de sus adiciones las dos filas de candidatura son $i-j$ e $i-j-1$. Al sumar en $j$ se recorren las filas a lo sumo dos veces para esa adición, con la misma ley ordinaria del puente. El conteo de §8.3 y la unión sobre las adiciones acotan la suma de probabilidades de mejora, en el éxito de las pruebas, por una potencia del logaritmo. Las ganancias allí satisfacen (GananciaListaCompleta). Para las excepciones basta considerar $O((d+1)|Q|)$ traslados, pues una mejora requiere alguna adición en las filas entre el origen y el destino. Cada ganancia se domina por el número de marcas en el rectángulo de las $d+1$ filas más $|Q|$. Cauchy–Schwarz con $b$ suficientemente grande según $a$ da costo despreciable y prueba (ListaCompleta). $\square$

## 9. Una pérdida de potencia pequeña en la velocidad

**Resultado.** Se puede reemplazar el costo de (PerdidaEnlaces) por $O_a(T^{1-\delta})$ para algún $\delta>0$ explícito en términos de la potencia previa, manteniendo (CostosConEnlaces) y (GradosConEnlaces). Se siguen imponiendo los puntos de paso. Con $p_0$ de §2, tomamos
$$
       0<\delta<\tfrac12(1-2/p_0),\qquad
       H=\sqrt{T^{1-\delta}/\log T},\qquad n=\lfloor\sqrt{TH}\rfloor.
$$
En la construcción de §7 cambiamos a
$$
       K=\left\lfloor (t_+-t_-)/\sqrt T\right\rfloor,\qquad
       L=(t_+-t_-)/K,\qquad
       \theta_T=1-T^{-\delta}.
$$
Se conservan $d_*=\lceil4L\rceil$ y $m_0=\lfloor n/(4d_*)\rfloor$. Así $m_0$ crece como $T^{(1-\delta)/4}$ salvo el divisor $(\log T)^{1/4}$. Las condiciones $T^{2/3}=o(n)$ y $n=o(T^{3/4})$ siguen siendo válidas pues $\delta<1/6$. En este ensayo $T^3/n^4\sim T^\delta\log T$.

### 9.1. Premio y mediana

Como $L=o(n)$ se mantienen los márgenes de las cajas y la disjunción. Tenemos $\sqrt n+T^{1/p_0}=o(H)$ por una potencia salvo logaritmos y por tanto (SoloCentro) continúa valiendo con $\varepsilon_T=T^{-\alpha}$ para cierto $\alpha>0$. El argumento de §7.1 para la pérdida da
$$
     \|H^+_{0,T}(-m,0)-Y'_0\|_a
       \le C_a\big(T^{1-\delta}+K+T/\sqrt L+n+T^{1/p_0}\big)
       \le C'_a T^{1-\delta}.
 \tag{PerdidaPolinomicaEnlaces}
$$
Aquí $T/\sqrt L=O(T^{3/4})$ y $n=O(T^{3/4})$.

Para (SoloVertical) se trunca ahora cada premio a $C_1 L$ con $C_1$ grande. La probabilidad de excederlo es exponencialmente pequeña en $L$ por [A] (Cam), suficiente también para el sesgo en medias. Con la misma cota de varianza y $u=H/(2\log T)$, los dos exponentes de §7.2 con esta truncación son de órdenes al menos
$$
     T^{(1-2/p_0)/2-\delta}/(\log T)^3,\qquad
     H/(L(\log T)).
$$
El segundo no basta pues $H=o(L)$. Por eso truncamos en su lugar cada **desviación respecto de la forma determinista** al intervalo $[-L^{1/p_0+\alpha_1},L^{1/p_0+\alpha_1}]$, con $\alpha_1>0$ fijo suficientemente pequeño para que $1/p_0+\alpha_1<1-\delta$. La probabilidad de alterar alguna desviación y la diferencia entre las medias de las sumas son menores que toda potencia inversa de $T$ por (CentrarEnlace) con momentos arbitrarios y $L\asymp\sqrt T$. La varianza no aumenta. El módulo de los sumandos centrados es ahora $\le2 L^{1/p_0+\alpha_1}$, y el segundo exponente se convierte en
$$
                      \frac{H}{2 L^{1/p_0+\alpha_1}\log T} ,
$$
que crece como potencia positiva de $T$ salvo logaritmos. Por la elección de $\delta$ también el primero. Se obtiene (SoloVertical).

Como en §7.3 basta el máximo de los conteos verticales, ahora de media $\lambda=0.02 T^{1-\delta}$, comparado con el umbral que descuenta $D_T$ y $\mathbb E V_{1,1}$. Vale (AtomoLista) para esos conteos pues $H\sqrt{\log T/\lambda}=O(1)$. Se obtiene la misma transferencia al bit de su propia mediana. La energía vertical cuesta $O_\epsilon(\log T)$ en cada recorte. Para la estimación de los grados bajos sólo se integra en los sectores verticales, de volumen $m_0\lambda$ por caja. Se aplica (GradosNormalizados) como en §7.3 con el factor
$$
                \frac{m_0\lambda}{H^2 m_0^{3/2}}
                                  =O(\log T/\sqrt{m_0})
$$
en la cota de varianza, pues el recorte vertical sólo se altera insertando allí y la probabilidad de pertenecer a una opción competitiva es $O(1/m_0)$. El factor es pequeño por una potencia de $T$ y permite elegir $b_0>0$ fijo. Así se obtiene (GradosConEnlaces).

### 9.2. Energía de las listas largas

Hace falta mejorar la cota auxiliar de momentos de las energías $E_k$ de §5.1. Para un puente de duración $S$ como en §2 y $a,b$ fijos $\ge1$, la norma de orden $b$ de la suma de las pérdidas de grado $a$ al eliminar marcas es $O_{a,b}(S(1+\log S)^a)$. En efecto, en el margen de velocidades de §2, la probabilidad de alguna marca cobrada con costo superior a $C_2(1+\log S)$ es menor que $S^{-D}$ con $D$ arbitrario, escogiendo $C_2$ según $D$, por la cuenta de testigos de §2.2. La excepción de la banda o del tiempo de arranque invertido tiene el mismo control. En el éxito basta el número de marcas de la trayectoria multiplicado por $(C_2(1+\log S))^a$. En el fallo usamos $Y^{a+1}$ y Cauchy–Schwarz, con $D$ grande según $a,b$. Se añade el conteo vertical en los tramos que lo incluyen.

En consecuencia las $E_k$ siguen teniendo esperanza $O_a(L)$ por (EnergiaCompleta) y ahora norma de orden $b$ a lo sumo $C_{a,b}L(1+\log L)^a$. El costo de los términos centrados en el máximo de §5.1 se acota por
$$
                 C_{a,b}(q m_0)^{1/b}\sqrt K\, L(1+\log L)^a
                              =o(T)
$$
a $b$ par fijo suficientemente grande. Así (EnergiaGanador) y la primera cota de (CostosConEnlaces) se mantienen, pues perder acceso por eliminar una sola marca sigue siendo exponencialmente raro en $L$ salvo factores polinómicos en $T$.

### 9.3. Adiciones en tramos largos

Para una lista $a=(i,l)$ trasladada por $j$ escribimos $Z_{a,j}$ para su conteo vertical, $V_{a,j}$ para la suma de sus premios optimizados del centro con la extensión $H^+$ y $G_{a,j}$ para la ganancia de $V_{a,j}+Z_{a,j}$ al insertar $Q$. Los términos de $G_{a,j}$ en los tramos optimizados son no negativos, y el incremento vertical es determinista. Por §8, para cada lista fija
$$
                  \sum_{0\le j\le n/8} \mathbb E G_{a,j}
                                    \le C(1+\log T)^C .
 \tag{SumaGanancias}
$$
En efecto hay a lo sumo $|Q|$ subintervalos temporales con adiciones. En cada subintervalo de optimización usamos (ListaCompleta) con $S=\theta_T L$, para el que $1+\log T\le C(1+\log S)$, y en los verticales cada punto pertenece a la fila pertinente para a lo sumo un traslado. Esta prueba también da la cota para la suma de cualquier momento fijo de las ganancias, con otra potencia del logaritmo, por la desigualdad triangular o la convexidad aplicada al número de subintervalos.

Por el control de los momentos arbitrarios y Markov, salvo probabilidad menor que cualquier potencia inversa de $T$, todas las ganancias $G_{a,j}$ son $\le H/4$. Exigimos también todos los accesos originales, (SoloCentro) y (SoloVertical) en todos los traslados. En ese éxito, si el premio restringido mejora por medio de la lista $a$, necesariamente
$$
                    Z_{a,j}\ge \max_{a'} Z_{a',j}-H .
$$
En efecto los errores en la comparación de dos listas con sus conteos verticales son $o(H)$, con el mismo centrado determinista. Para $j$ fijo, $G_{a,j}$ es independiente del vector completo de los $Z_{a',j}$ originales, porque su parte vertical es determinista y la otra usa intervalos de tiempo disjuntos de todas las permanencias centrales. Por ello, sin condicionar en el éxito y usando (PocaMasaLista) para los conteos verticales,
$$
 \begin{aligned}
  \mathbb E\sum_{0\le j\le n/8}
           [Y'_j(N+Q)-Y'_j(N)]\,\mathbf1_{\{\text{éxito}\}}
    &\le \sum_{a,j}\mathbb E
        [G_{a,j}\mathbf1_{\{Z_{a,j}\ge \max_{a'} Z_{a',j}-H\}}]\\
    &\le \frac{C}{m_0}\sum_a\sum_j\mathbb E G_{a,j}
      \le C'(1+\log T)^{C'} .
 \end{aligned}
$$
Las $q m_0$ listas se compensan con el inverso de $m_0$. En el fallo se usa el número total de marcas en los rectángulos de los premios trasladados, de normas polinómicas en $T$. Así se completa (CostosConEnlaces) y el resultado. $\square$

Este ejemplo sigue sin alcanzar la precisión de las fluctuaciones. La cota en (PerdidaPolinomicaEnlaces) tiene orden mayor que $\sqrt T$ y no permite reemplazar el máximo sin restricciones a la escala del bit.

## 10. El costo de una inserción en un instante fijado

**Resultado para la semilla sin restricciones.** Se sigue en las condiciones de §2, con $Y=H^+(S,d)$ y origen cero. Para cada instante determinista $t$ en el interior consideramos
$$
        C_t=\sum_{i=0}^d \Delta_{(i,t)}Y,\qquad
        K_t=\#\{i:\text{algún óptimo accesible pasa por }i\text{ en }t\}.
$$
En falta de acceso $K_t=0$. Para $I=(u,v)\subseteq(0,S)$, también admitiendo $u=0$ o $v=S$, sean $w=v-u>0$ y $\mathcal F_{I^c}$ toda la información de los relojes fuera del intervalo temporal $I$. Se tiene para $t\in I$
$$
 \boxed{\displaystyle
  0\le\mathbb E[K_t\mid\mathcal F_{I^c}]
    \le\mathbb E[C_t\mid\mathcal F_{I^c}]
    =\frac1w\mathbb E\left[
           \sum_{x\in N:\,t_x\in I}
                (Y(N)-Y(N-\delta_x))\ \bigg|\ \mathcal F_{I^c}\right].}
 \tag{CorteUniforme}
$$
En la suma basta considerar filas entre cero y $d$ y $t_x$ denota el tiempo de la marca. En particular, sin logaritmo,
$$
         \sup_{S,d,t}\mathbb E K_t
              \le\sup_{S,d,t}\mathbb E C_t <\infty.
$$
Hay una constante $B<\infty$ tal que, para todo $b\ge1$ fijo,
$$
    \boxed{\displaystyle
       \|\mathbb E[C_t\mid\mathcal F_{I^c}]\|_b
                    \le C_b\left(1+\frac{(1+\log S)^B}{w}\right).}
 \tag{CorteCondicional}
$$
Las cotas son uniformes en el compacto ampliado. La norma de la última cota es la de una predicción. No es una cota de momentos superiores de $C_t$ en ese instante sin integrar los relojes de $I$.

**Identidad.** En cualquier sitio por el que pasa un óptimo en $t$, agregar una marca permite ganar al menos uno quedándose en el sitio en esa marca. A tiempo determinista no hay otra marca simultánea casi seguramente. Esto prueba $K_t\le C_t$.

Condicionemos también en el número de las marcas de las $d+1$ filas en $I$ y en sus tiempos ordenados, sin revelar sus filas. La palabra de filas es independiente y uniforme letra por letra. El premio, una vez dado el exterior, sólo depende de esa palabra. Si se inserta en $t$ una letra uniforme independiente, la nueva palabra es de nuevo independiente y uniforme letra por letra, con una letra más, cualquiera que sea el rango temporal de la inserción. Así la ganancia media multiplicada por $d+1$, es decir, la media de $C_t$, no depende de $t$ al mantener el exterior fijo. Se puede integrar en $t\in I$ y aplicar Mecke condicional en el exterior, lo que da (CorteUniforme). Tomar $I=(0,S)$ y usar (EnergiaCompleta) prueba la cota incondicional. También resulta $\mathbb E C_t=(d/dS)\mathbb E H^+(S,d)$ con el desplazamiento entero fijo, derivando en la serie de la cantidad de letras, cuyos premios están acotados por su longitud.

### 10.1. Pérdidas en una franja de tiempo

Justificamos el control que se necesita para (CorteCondicional). Para $a,b\ge1$ fijos existe $B_a$ independiente de $b$ tal que
$$
     \left\|\sum_{x\in N:\,t_x\in I}
            (Y(N)-Y(N-\delta_x))^a\right\|_b
                     \le C_{a,b}\big(w+(1+\log S)^{B_a}\big).
 \tag{EnergiaFranja}
$$
Se usa la prueba de §2. Podemos cortar en las dos mitades de tiempo, donde se usan las dos orientaciones, y sumar las normas. En cualquiera de ellas la posición de un camino en $I$ recorre un intervalo espacial de longitud a lo sumo
$$
                  A=C_0(w+1+\log S)
$$
salvo un evento de probabilidad $\le S^{-D}$, escogiendo $C_0$ según $D$. Basta usar el cono de Poisson hacia adelante desde cada posible posición al inicio del intervalo y sumar sobre $d+1$ posiciones. Las excepciones de éste y de los márgenes de §2, incluido algún costo en el ganador superior a $S$, se cubren con $Y^{a+1}$ y Cauchy–Schwarz con $D$ suficientemente grande según $a,b$. Dentro del éxito basta considerar tramos de caminos en rectángulos con ambos lados acotados por $C A$, usando como posibles anclas las $d+1$ posiciones iniciales. Basta el conteo de testigos para esos rectángulos, sin condicionar en el éxito ni en el ancla elegida.

Recordamos los detalles de la suma de las colas. A umbral entero $y\ge y_0$ hasta $S$ y nivel $l\ge0$ de la prueba de [predicción del bit](prediccion_bit.md) §§2.1–2.2, hay $O((y\Lambda^{l+1})^2)$ clases de celdas de tiempo uno y una fila, para cierta $\Lambda>1$ fija. Dentro de una clase los conteos de marcas con testigo de ese nivel son independientes y la probabilidad de conteo al menos $h$ en una celda es
$$
                          \le C e^{-c_1(y2^l+h)},\qquad h\ge1 ,
$$
por la prueba local, Mecke y la cola de Poisson del conteo bruto. El factor polinómico de $\Lambda^l y$ se ha absorbido en la exponencial, disminuyendo la constante. Para la fracción invertida se aplica esta cuenta con tiempo medido desde el inicio de la semilla reflejada, dado $V\le\zeta S$. Los márgenes son deterministas en esa cuenta. La unión sobre anclas sigue siendo $O(S)$.

Fijada una clase, sea $M$ la cantidad máxima de celdas distintas de conteo al menos $h$ tocadas por un solo tramo en alguno de los rectángulos. Para $z=y2^l+h$ vale
$$
             \mathbb P(M\ge k)\le
               \min\left(1,C S\left(\frac{C' A e^{-c_2 z}}k\right)^{2k}\right),
                   \qquad k\ge1 .
$$
En efecto se necesitan $k$ celdas de coordenadas ordenadas en ambas direcciones. En un rectángulo hay a lo sumo $(C A/k)^{2k}$ listas de ese tipo con celdas distintas, por las dos cuentas binomiales de §2.2 de la referencia y $k\le C A$. Las anclas se pagan por unión, sin ninguna independencia entre rectángulos. Para el conteo bruto de marcas se usa la misma fórmula con una sola clase y $z=h$.

La última cota da
$$
 \|M\|_b\le C_b
 \begin{cases}
       A e^{-c_2 z}+1+\log S,& z\le C_3(1+\log S),\\
       e^{-c_4 z/b},&z>C_3(1+\log S)
 \end{cases}
$$
para $C_3$ grande fijo. En la primera línea se suman los términos hasta $2 C' A e^{-c_2 z}+C_5(1+\log S)$ con la cota uno y el resto con cola geométrica. En la segunda se usa $A\le C_0(1+S)$ para absorber la potencia de $S$ en la exponencial al sumar la cola. La constante $C_3$ se puede ajustar según $C_0$.

Se suma en $h$ para cubrir el número de marcas de cada celda, en las clases y en $l$ para cubrir las marcas de costo $>y$. Para la potencia de los costos se suma también en $y$ con pesos $O_a((1+y)^{a-1})$ por diferencias sucesivas, además del conteo bruto para los costos acotados. La cantidad de clases es a lo sumo una potencia fija de $1+z$ y para $z$ fijo hay a lo sumo $(1+z)^3$ ternas de índices. Los términos exponenciales dan $O_{a,b}(A+1)$ y la pérdida $1+\log S$ sólo se paga para $z\le C_3(1+\log S)$, con costo total de una potencia fija de $1+\log S$ cuyo exponente no depende de $b$. Esto prueba (EnergiaFranja) y por contracción condicional, con $a=1$, se deduce (CorteCondicional). $\square$
