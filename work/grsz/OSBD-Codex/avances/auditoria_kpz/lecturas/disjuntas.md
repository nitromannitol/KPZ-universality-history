# Tres geodésicas entre dos ventanas del paisaje dirigido

**Dictamen del 15 de diciembre de 2026.** Es válida la cota que necesita [Separación, §4.1](separacion_airy.md) en (Tres). Revisé [Agarwal, Sarkar y Virág, v1, en adelante ASV, pp. 27–35](https://arxiv.org/pdf/2611.18360v1#page=27). Hay descuidos en las coberturas y en la prueba de una comparación externa. Doy las reparaciones y una demostración con pérdida logarítmica. En §4 hay una ruta para los dos incrementos estrictos que evita la identificación del paisaje extendido. No se presupone ninguna ley límite para OSBD.

## 1. Alcance y escala

En la ley ordinaria de un paisaje dirigido estándar, sean $s<t$ tiempos deterministas, $d=t-s$, y $a,b$ centros espaciales deterministas. En las dos caras tomamos intervalos de radios $H,V_0$ y escribimos
$$
             h=H d^{-2/3},\qquad v=\max(1,V_0 d^{-2/3}).
$$
Sea $A$ la existencia de tres geodésicas entre esas caras con extremos en los dos intervalos y sin puntos comunes dos a dos en **todo** el intervalo abierto de tiempos. Se permite compartir extremos. Para $0<h\le1$ obtengo
$$
 \mathbb P(A)\ \le\ C v^3 h^{3/2}\log^{20}(e/h)
 \ \le\ C_{.01} v^3 h^{1.49}.
 \tag{D}
$$
Para $h\ge1$ la segunda cota es trivial. Se puede tomar $H=0$ pasando por inclusión a ventanas decrecientes. La constante de la segunda cota es absoluta una vez fijada la pérdida $0.01$. El exponente 20 es holgado. El mismo mayorante vale para el evento definido sólo por los incrementos estrictos de §4.

Por [Dauvergne, Ortmann y Virág v7, en adelante DOV, lema 10.2, pp. 54–55](https://arxiv.org/pdf/1812.00309v7#page=54) se traslada, inclina y escala a la duración uno y ambas ventanas centradas en cero. La corrección de la inclinación es afín en el desplazamiento y la duración, por lo que telescopa en cualquier partición. Conserva tanto las geodésicas como las diferencias cruzadas. El cambio temporal usa $d^{1/3}$ en altura y $d^{2/3}$ en espacio. Si se invierte el tiempo con el giro de DOV se cambian los signos de las posiciones y se invierte el orden de los tres índices. Esto evita necesitar la reflexión espacial aislada.

El control es uniforme en los datos deterministas incluso si $d$ tiende a cero, con los factores mostrados. Se admite condicionar por datos **independientes** de la losa que fijen esos parámetros. No se obtuvo una cota simultánea para tiempos o centros elegidos observando la propia losa. La disjunción sólo en algunos cortes o una mera diferencia entre tres curvas no alcanza. Para el evento de existencia, la condición de geodésica se puede comprobar en particiones racionales por continuidad y la separación positiva en cada subintervalo compacto interior es medible. La proyección sobre el campo da un evento universalmente medible. El argumento siguiente lo mayora por un evento medible de valores del campo.

## 2. La reducción a tres brechas ordenadas

Escribo $S_k(p,q)$ para la hoja extendida en tiempo uno, con $k$ coordenadas en orden **creciente débil** en cada extremo. Usaré $S=S_1$. La identificación externa para el evento completo $A$ es [Dauvergne y Zhang v5, en adelante DZ, definición 1.1, teoremas 1.4 y 1.6](https://arxiv.org/html/2102.00954v5#S1). Por continuidad y disjunción, ordenar las geodésicas en un tiempo interior da el mismo orden en cualquier otro y orden débil en los dos extremos. Para las ternas resultantes $p,q$,
$$
              D(p,q):=\sum_{i=1}^3 S(p_i,q_i)-S_3(p,q)=0 .
$$
La desigualdad $D\ge0$ es determinista. Basta la existencia de los testigos, sin usar unicidad en extremos aleatorios. En particular las parábolas se cancelan **exactamente** en $D$ al compensar a la vez la hoja triple y las individuales.

Sean $A_1>A_2>A_3>\cdots$ las líneas parabólicas de Airy acopladas a la hoja desde cero y $g_i=A_i-A_{i+1}$. Por [DZ, (8) y proposición 5.9, (62), pp. 47–48](https://arxiv.org/pdf/2102.00954v5#page=47),
$$
 D(0^3,q)=
 \min_{\substack{q_1\le u\le q_2\le w\le q_3\\u\le r\le w}}
       \{g_1(u)+g_2(r)+g_1(w)\}.
 \tag{Brechas}
$$
En efecto, en (62) se arranca con la suma de los tres niveles en $q_1$. El camino que termina en $q_1$ no añade longitud. El que acaba en $q_2$ pasa de línea 2 a línea 1 en $u$. El que acaba en $q_3$ pasa de 3 a 2 en $r$ y de 2 a 1 en $w$. En el intervalo común la prohibición de compartir tramos fuerza $u\le r$ y $q_2\le w$. Estas desigualdades, con las de los dominios, también bastan. Cada salto resta la brecha nombrada al telescopar la suma respecto de $\sum_i A_1(q_i)$. Se permiten saltos instantáneos y extremos coincidentes por la convención de [DZ, §2.1, p. 16](https://arxiv.org/pdf/2102.00954v5#page=16), o por continuidad desde coordenadas distintas. Los mínimos existen por compacidad.

Esto explicita la versión aproximada de [Dauvergne v2, lema 4.5, fórmulas (34)–(35), pp. 35–36](https://arxiv.org/pdf/2302.07802v2#page=35). Se usa directamente la identidad de valores. La equivalencia del caso de igualdad exacta por sí sola no bastaría. La condición suficiente para el mayorante de ASV (29) es encontrar **en orden débil** tres abscisas en $[-v,v]$ con las brechas consecutivas $g_1,g_2,g_1$ pequeñas. Los tiempos de los puentes brownianos que siguen son estas abscisas espaciales de Airy. No se identifican con el tiempo del paisaje.

## 3. Control simultáneo sin mallar los tres destinos

Para $k=1,3$, si $p\le p'$ coordenada a coordenada, por la desigualdad de cuadrángulo la diferencia
$$
                 S_k(p',q)-S_k(p,q)
$$
es no decreciente en $q$ para el orden coordenado. En el paisaje se toman dos familias disjuntas, una para cada par cruzado. Dentro de cada familia se ordenan las curvas en cualquier tiempo interior. Esto respeta ambos vectores de extremos incluso ante empates, como en §2. Se forman los mínimos y los máximos posición a posición para cada índice. Cada nueva familia es estrictamente ordenada en tiempos interiores, pues mínimo y máximo preservan dos desigualdades estrictas simultáneas. La suma de longitudes de cada pareja no disminuye. En una partición común, sobre cualquier pieza que intercambie el orden hay un encuentro y la desigualdad triangular inversa permite usar el valor vía ese encuentro. Para precisar el paso a las longitudes se puede primero refinar la partición por un encuentro en cada pieza de cruce, comparar en cada pieza y usar que la suma original refinada domina la suma de las dos longitudes originales. Tomando ínfimo en particiones comunes, que se pueden refinar simultáneamente, se concluye. Alternativamente la desigualdad finita de [DZ, lema 2.4](https://arxiv.org/html/2102.00954v5#S2) pasa a la hoja por convergencia y continuidad.

Así, para $q$ ordenado en $[-v,v]$, la diferencia queda entre las correspondientes a $(-v)^k$ y $v^k$. Para pasar de $p$ a $0^k$ se interpone $p\wedge0^k$. Para $b=\pm v$ defino
$$
 W_{k,b}=\operatorname{osc}_{p\in[-h,h]^k_{\le}} S_k(p,b^k),
             \qquad W=\max_{k=1,3,\ b=\pm v}W_{k,b},
$$
donde el subíndice indica orden débil. Por tanto
$$
        |D(p,q)-D(0^3,q)|\le 8 W .
 \tag{Extremos}
$$
No se ha escogido una pareja al azar para aplicarle después una estimación puntual.

Por [DZ, lema 5.5, p. 44](https://arxiv.org/pdf/2102.00954v5#page=44) y traslación, la función que se usa para $W_{k,b}$ tiene la ley de $S_k(0^k,(b-p_k,\dots,b-p_1))$. Para $k=3$, (62) la expresa como la suma de las primeras tres líneas en el menor destino más una longitud que usa sólo esas tres líneas sobre $[b-h,b+h]$. Cada trayectoria aporta como máximo tres incrementos de ellas. De ahí que $W_{k,b}$ esté mayorada en ley por $C\max_{i\le3}\operatorname{osc}_{[b-h,b+h]} A_i$. Basta la ley marginal para cada uno de los cuatro términos.

Pongamos $L=\log(e/h)$ para $0<h\le1$. Podemos suponer $v\le h^{-1/2}$, pues en el otro caso la primera cota (D) es trivial. La oscilación de la parábola es entonces $O(hv+h^2)=O(\sqrt h)$. Por §5 para las líneas compensadas, salvo probabilidad $C h^3$,
$$
                 8W\le\delta=C_0\sqrt{hL}.
 \tag{Umbral}
$$
Fijamos $C_0$ grande y luego $h$ suficientemente pequeño para tener $\delta<1$. Lo que falta de $h\le1$ se incluye aumentando una constante. Para $A$ se requiere por tanto, salvo ese costo, que existan $u\le r\le w$ en $[-v,v]$ con $g_1(u),g_2(r),g_1(w)\le\delta$.

## 4. Vía independiente para los dos incrementos estrictos de la aplicación

Aquí sólo se requieren la **hoja ordinaria**, las tres primeras líneas en el límite de RSK y desigualdades finitas. No hace falta el teorema 1.6 de DZ ni la existencia de un límite conjunto completo de los valores multipunto.

Sea $E$ el evento de que para alguna terna creciente $p$ en $[-h,h]$ y alguna terna creciente $q$ en $[-v,v]$, o para ternas prefijadas de ese tipo, para $i=1,2$ se tenga
$$
       S(p_i,q_i)+S(p_{i+1},q_{i+1})
        > S(p_i,q_{i+1})+S(p_{i+1},q_i) .
 \tag{Estricto}
$$
Es abierto en la topología uniforme en la caja, también en la versión existencial por unión de abiertos. Mantenemos **fijos** $h,v$ hasta haber pasado al límite en el modelo auxiliar.

Usamos $n$ brownianos bilaterales independientes de varianza uno. Sea $S_{n,k}(p,q)$ el máximo de la suma de pesos de $k$ caminos esencialmente disjuntos desde las abscisas $2p_i n^{-1/3}$ en la línea $n$ hasta $1+2q_i n^{-1/3}$ en la línea 1, restando $2k\sqrt n+2n^{1/6}\sum_i(q_i-p_i)$ y multiplicando por $n^{1/6}$. Tomamos $n$ tan grande que todos los inicios precedan a todos los finales y que $n\ge3$. Véanse [DOV, teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) para la convergencia de $S_{n,1}$ y [DZ, §§1.3–1.4](https://arxiv.org/html/2102.00954v5#S1) para la convención finita.

En el evento $E_n$ análogo para $S_{n,1}$, dos óptimos diagonales adyacentes no pueden encontrarse. En cualquier encuentro de sus gráficos con saltos verticales se podrían intercambiar las continuaciones conservando la suma de pesos, en contradicción con (Estricto). Las tres trayectorias son ordenadas y esencialmente disjuntas. Por tanto $D_n(p,q)=0$, donde se reemplazan $S_k$ por $S_{n,k}$ en el déficit. El centrado aditivo conserva el cuadrángulo de [DZ, lema 2.4](https://arxiv.org/html/2102.00954v5#S2). Sigue valiendo (Extremos), con $W_n$ definido por las cuatro oscilaciones finitas.

El déficit $D_n(0^3,q)$ tiene la fórmula (Brechas) para las líneas del melon browniano reescalado de [DOV, teorema 2.1, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15). En efecto, [DOV, proposición 4.1, lema 5.1 y (25), pp. 23–26](https://arxiv.org/pdf/1812.00309v7#page=23) permiten sustituir el ambiente por su transformado de RSK y elegir las primeras tres líneas desde el inicio común hasta el primer destino. Los saltos iniciales tienen brecha cero. Los tres restantes tienen exactamente las restricciones de §2. El término afín del reescalamiento es común a las líneas y los factores de altura son los mismos que en el déficit. Para cada $b=\pm v$ se invierten las filas y el tiempo alrededor de $1+2bn^{-1/3}$ por [DOV, lema 5.2, p. 26](https://arxiv.org/pdf/1812.00309v7#page=26). La matriz de incrementos sigue siendo browniana y quedan los destinos $b-p_k,\ldots,b-p_1$ en coordenadas reescaladas. Las dos oscilaciones de cada $b$ son por tanto funcionales de otras tres líneas reescaladas. Su ley marginal converge por el mismo teorema 2.1.

Las tres listas de curvas, para el origen común y los dos destinos comunes, son conjuntamente ajustadas en los compactos necesarios por ajuste marginal. Los mínimos, máximos y oscilaciones anteriores son continuos en ellas, pues la longitud en tres líneas es una suma de un número acotado de incrementos y las restricciones de las abscisas no dependen de las curvas. Eligiendo una subsucesión que realice el límite superior y luego una subsucesión convergente, por Portmanteau,
$$
 \mathbb P(E)\le\liminf_n\mathbb P(E_n)
 \le\limsup_n\mathbb P\{\min_q D_n(0^3,q)\le8 W_n\}
 \le\mathbb P\{\min_q D_*(0^3,q)\le8 W_*\}.
$$
El mínimo se toma en el compacto ordenado de destinos. La primera desigualdad usa un abierto y la última un cerrado. Las estrellas indican el acoplamiento subsecuencial. Sólo hacen falta las tres leyes marginales de líneas, pues se descarta $\{8W_*>\delta\}$ antes de estimar las brechas en la primera lista. Esto lleva al mismo problema del final de §3. La prueba no invierte la implicación de (Estricto) a disjunción y no exige convergencia de trayectorias aleatorias.

**Aplicación.** En [Separación, N326, §§3.1 y 4.1](separacion_airy.md) se usan las tres espigas deterministas $x_-<x_i<x_j$. Las dos desigualdades corresponden a las salidas $z-\delta_0,z,z+q$, donde $\delta_0=q^{0.39}$ es el parámetro llamado $\delta$ en aquella nota. La inversión de DOV y la inversión del orden de las dos ternas conservan ambos signos, permutando los dos índices de las condiciones. Tras centrar y escalar, $h=\delta_0 s^{-2/3}$ y $v\le C V^{20/3}$, pues $|x_--z|\le C V^6$ y $s\ge V^{-1}$. Por (D), válido para $E$,
$$
    \mathbb P(\text{Dos variaciones})
       \le C V^{20} s^{-149/150}\delta_0^{1.49}
       \le C V^{21}\delta_0^{1.49}.
$$
No se condiciona en el orden de los horizontes, en el contacto ni en la información exterior de los puentes de la primera línea. El exponente de $V$ es independiente de la potencia que fija $q$.

## 5. Oscilaciones de las líneas a todas las escalas necesarias

Se usan los siguientes insumos externos.

* La ley del ensamble $F_i(u)=A_i(u)+u^2$ es estacionaria y reversible. Esto figura en [Dauvergne v4, en adelante W, (8), p. 10](https://arxiv.org/pdf/2302.00097v4#page=10). También se ve en el núcleo extendido, que se transpone al invertir los tiempos.
* Para $1\le i\le4$ se tiene $\mathbb P(|F_i(0)|>a)\le C e^{-c a^{3/2}}$. Se obtiene de [Dauvergne y Virág v4, *Bulk properties*, teorema 3.1, (5)–(6), p. 11](https://arxiv.org/pdf/1812.00311v4#page=11) por [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15), primero con $a$ fijo y $n\to\infty$. El rango $a<5n^{2/3}$ basta. La cola inferior allí corresponde a (6). Las colas abiertas pasan por Portmanteau.
* El ensamble parabólico tiene la propiedad de Gibbs con puentes de varianza dos. En [Corwin y Hammond v2, en adelante CH, teorema 3.1, p. 12](https://arxiv.org/pdf/1108.2291v2#page=12) se divide por $\sqrt2$ para obtener varianza uno. Uso la monotonía estocástica al subir la barrera y los extremos de [CH, definición 2.3 y lemas 2.6–2.7, pp. 6–7](https://arxiv.org/pdf/1108.2291v2#page=6). El lema 2.7 admite la restricción de orden sólo sobre un subconjunto medible, aquí unión de dos segmentos cerrados. Todas las comparaciones tienen extremos estrictamente ordenados y separados de las barreras en los extremos exigidos.
* Para puentes independientes ordenados en las dos puntas $x,y$ y de varianza dos en un intervalo de largo $T$, la probabilidad de no cruzarse es
$$
 p_T(x,y)=e^{-\sum_i x_i y_i/(2T)}
                  \det(e^{x_i y_j/(2T)}) .
$$
Es la fórmula de Karlin y McGregor en [Hammond v7, p. 48](https://arxiv.org/pdf/1609.02971v7#page=48), reemplazando la duración por $2T$. También resulta al reflejar las continuaciones a la primera colisión en la suma alternada de las densidades gaussianas y dividir por la densidad sin permutar. Si todos los huecos adyacentes en los dos extremos son $\ge\sqrt r$ y $r\le T$, por acoplamiento con las mismas fluctuaciones de puente basta para un minorante tomar los huecos idénticos $\sqrt r$ en ambas caras. El determinante de Vandermonde da
$$
 p_T(x,y)\ \ge\
 \prod_{j=1}^{k-1}(1-e^{-jr/(2T)})^{k-j}
      \ \ge\ c_k(r/T)^{k(k-1)/2}.
$$

Presento el control de oscilación que sustituye las estimaciones intermedias de [W, lemas 3.4–3.5](https://arxiv.org/pdf/2302.00097v4#page=18). Para $1\le k\le4$, $r>0$ y $a\ge C(\sqrt r+r^2)$,
$$
 \mathbb P(|F_k(r)-F_k(0)|>a)
 \le C (1+a/r^2)^6 e^{-c a^2/r}.
 \tag{O1}
$$
Por reversibilidad basta la caída. Tomemos $T=a/(8r)\ge2r$. Dados los datos exteriores a las primeras $k$ líneas en $[0,T]$, se quita la barrera inferior y en cada extremo se resta $i\sqrt r$ a la línea $i$. Por CH, primero quitando la barrera y luego bajando los extremos, el nuevo sistema de puentes condicionados sólo al orden queda estocásticamente por debajo del original. Si los nuevos puentes se toman libres, la probabilidad del orden es $\ge c (r/T)^6$ por la cuenta anterior. Denotemos el último de éstos por $B$. Basta pagar ese inverso y mayorar
$$
           \mathbb P\{ B(0)-B(r)>a+r^2-k\sqrt r
                              \mid\text{exterior}\}.
$$
La variable normal tiene varianza $\le2r$ y media
$$
       rT+(r/T)(F_k(0)-F_k(T)).
$$
Si $F_k(0)-F_k(T)\le a T/(8r)$, la media es $\le a/4$ y el umbral es $\ge3a/4$. El costo es $\le e^{-c a^2/r}$. El exterior excluido cuesta, por la cola de un punto y estacionariedad, $C\exp(-c(aT/r)^{3/2})\le C\exp(-c' a^2/r)$ porque $a/r^2$ está separado de cero. Se descarta ese exterior antes de dividir por la probabilidad de orden. Esto prueba (O1).

Para una longitud $l>0$, en cada arista diádica de nivel $j$ usamos $r=l2^{-j}$ y $a_j=B\sqrt l\,2^{-j/4}$. Con
$$
 B\ge C\left(1+l^{3/2}+\sqrt{\log_+(1/l)}\right)
$$
se satisfacen las hipótesis de (O1). La suma de los fallos es
$$
   \le C\sum_{j\ge0}2^j(1+B l^{-3/2}2^{7j/4})^6
                        e^{-c B^2 2^{j/2}}
   \le C' e^{-c' B^2}.
$$
Para el último paso se absorben primero $1+B^6$ y $1+l^{-9}$ en la exponencial aumentando la constante del umbral, luego la serie geométrica en $j$. Por continuidad y suma de las tolerancias a lo largo de los ancestros, en cualquier intervalo determinista de longitud $l$,
$$
  \mathbb P\{\operatorname{osc} F_k>C B\sqrt l\}
                          \le C e^{-c B^2}.
 \tag{O2}
$$
Tomando $l=2h$ y $B$ un múltiplo grande de $\sqrt L$ se obtiene (Umbral). Para $l\ge1$ resulta una oscilación $\le C(l^2+Z\sqrt l)$ con $\mathbb P(Z>z)\le C e^{-c z^2}$, uniformemente en la posición del intervalo.

## 6. Cuánto cuesta quitar la barrera de Gibbs

En esta sección se demuestra la comparación necesaria sin usar la conclusión de [W, teorema 3.8](https://arxiv.org/pdf/2302.00097v4#page=22). El mecanismo de ampliar el intervalo y desplazar los puentes es el de W, §§3–3.1. Se conservan explícitos el orden de los condicionamientos y el costo de los bordes.

### 6.1. Una ventana

Sea $I=[a,a+t]$, $t\ge1$, y $J=[a-S,a+S]$, $S=Kt$, con $K\ge2$ por fijar. Sea $Z_I$ la probabilidad de que tres puentes libres en $I$, con los extremos de las tres primeras líneas y barrera $A_4$, estén en orden estricto por encima de ésta. Es una función positiva del exterior de $I$. Escribimos $\mathcal F_J$ para el exterior de las tres primeras líneas en $J$, incluida $A_4$ completa.

Trasladamos $a$ a cero y sumamos a todas las curvas la misma función afín $2ar+a^2$ en coordenada local $r$. La ley vuelve a ser la original y ni las brechas ni la aceptación cambian. Dadas las fronteras $x,y$ en $-S,S$ y la barrera $f$ en estas coordenadas, sea $\nu$ la ley de tres puentes libres en $J$, $N$ el orden estricto sobre $f$ en $J$ y $N_0$ la misma condición sólo en $[-S,0]\cup[t,S]$. Sea $\mu=\nu(\,\cdot\mid N_0)$. Por Gibbs en $J$ la ley condicional verdadera es $\nu(\,\cdot\mid N)$. Desintegrando en los dos tramos externos,
$$
  \mathbb E[Z_I^{-1}\mid\mathcal F_J]
   =\frac{\nu(N_0)}{\nu(N)}
   =\frac{1}{\mu(N)} .
 \tag{Aceptación}
$$
En efecto, el peso relativo de la ley con orden completo frente a la de orden exterior en los tramos externos es $Z_I/\mu(N)$. La positividad de $Z_I$ para toda pareja de puntas admisibles sigue por soporte de los puentes y continuidad de la barrera.

Definamos
$$
 D=\sqrt t+\operatorname{osc}_{[0,t]} f,\qquad
 M=\sqrt S+\operatorname{osc}_{[-S,S]} f+\max_{i\le3}|x_i-y_i|.
$$
Se tiene
$$
          \mu(N)\ \ge\ c\exp\{-C(D^2+DM)/S\}.
 \tag{Empuje}
$$
Para probarlo, consideremos la condición $B_i(0)\le x_i+C M$ y $B_i(t)\le y_i+C M$ para $i=1,2,3$. Su probabilidad bajo $\mu$ es $\ge c$. En efecto se pueden subir ambos extremos de cada puente en $M+(4-i)\sqrt S$, manteniendo $N_0$. El sistema resultante domina al primero por CH, lema 2.7. Para estos extremos altos, bajo la ley libre, las tres desviaciones de sus cuerdas tienen módulo $\le\sqrt S/3$ en todo $J$ con probabilidad absoluta positiva por escala. Esto asegura $N_0$ y las seis cotas superiores con $C$ absoluto. Condicionar en $N_0$ mantiene ese minorante y las seis cotas son decrecientes.

A los dos cortes interiores $0,t$ sumamos ahora el vector $z_i=(4-i)D$, con interpolación afín hacia cero en cada extremo exterior y constante entre ambos cortes. Esto preserva $N_0$. Para la ley $\mu$ y cualquier conjunto de las seis cotas anteriores en $N_0$, la masa de su imagen es al menos su masa por $\exp(-C(D^2+DM)/S)$. En efecto el logaritmo del cociente de las densidades después y antes, en un camino con $u=B(0), w=B(t)$, es
$$
    -\frac{2(u-x)\cdot z+|z|^2}{4S}
    -\frac{2(w-y)\cdot z+|z|^2}{4(S-t)} .
$$
Las desviaciones residuales respecto de las cuerdas de los tres tramos no cambian. Basta usar $S-t\ge S/2$ y las seis cotas. En los extremos interiores desplazados cada hueco es $\ge D$ y la última línea supera el máximo de $f$ en $[0,t]$ por al menos $\sqrt t$. Con esos extremos y bajo $\mu$ el tramo central es libre. Con probabilidad absoluta positiva las tres desviaciones de las cuerdas tienen módulo $\le\sqrt t/3$ y entonces se cumple $N$. Esto demuestra (Empuje).

Por (O2) y sumando la variación de la parábola, en coordenadas locales
$$
 D\le C(t^2+\sqrt t\,U),\qquad M\le C(S^2+\sqrt S\,U),
              \qquad \mathbb P(U>u)\le C e^{-cu^2}.
$$
Basta una unión finita. Por $2xy\le x^2+y^2$ aplicado a los términos cruzados entre partes deterministas y aleatorias,
$$
      C(D^2+DM)/S\le C_K t^3+C' K^{-1/2} U^2 ,
$$
con $C'$ independiente de $K,t,a$. Por ejemplo el término $S\sqrt t\,U$ se paga con $K^{-1/2} U^2$ y una constante por $K^{5/2}t^3$. Se fija $K$ de modo que $3C' K^{-1/2}<c$. Por (Aceptación),
$$
       \left\|\mathbb E[Z_I^{-1}\mid\mathcal F_J]\right\|_3
                              \le C e^{C_K t^3}.
 \tag{A3}
$$
Esta cota es para la **esperanza condicional** del inverso. No se afirma un tercer momento del inverso mismo.

### 6.2. Hasta tres ventanas

Para $u\le r\le w$ de §3, asignamos a cada abscisa $z$ su entero $j=\lfloor z\rfloor$ y el intervalo $[j-1,j+2]$. Fijamos una lista de tres enteros en orden débil **antes** de examinar las curvas. Hay $\le C v^3$ listas. Mientras se toquen dos ampliaciones $J$ de los intervalos $I$ de la lista, se reemplazan esos dos $I$ por la envolvente intervalar de ambos y se vuelve a ampliar con la misma $K$. Al fusionar dos intervalos de longitudes $\le T$ los extremos izquierdos distan a lo sumo $2KT$, de modo que la nueva longitud es $\le(2K+1)T$. Hay a lo sumo dos fusiones. Las longitudes finales están entre 3 y $T_*=3(2K+1)^2$ y las ampliaciones están estrictamente separadas. Cada abscisa asignada queda a distancia al menos 1 de la frontera de su $I$. Los grupos finales contienen bloques consecutivos del patrón $1,2,1$ de brechas. El procedimiento es determinista, con desempate fijo si hace falta.

Para estos intervalos finales,
$$
                    \mathbb E\prod_I Z_I^{-1}\le C_* .
 \tag{Ventanas}
$$
En efecto, al fijar el exterior de la unión de los $J$, los contenidos de las primeras tres líneas en los distintos $J$ son condicionalmente independientes. Se aplica Gibbs en la envolvente total y se condiciona luego en los tramos intermedios. La desintegración en puentes y el orden respecto de la línea cuarta factorizan. El promedio condicional de cada $Z_I^{-1}$ es el mismo de (Aceptación), que usa sólo los dos cortes de $J$ y la barrera. Por Hölder para a lo sumo tres factores y (A3) se obtiene (Ventanas) con una constante absoluta, aunque grande.

Al condicionar ahora por el exterior de la unión de los $I$ se tienen puentes independientes entre ventanas, sometidos al orden y a la barrera inferior con sus respectivos normalizadores $Z_I$. Para una cota superior de la probabilidad conjunta se conservan las tres líneas en orden en cada numerador, se quita la barrera y se divide por $\prod_I Z_I$. En §7 se estiman los numeradores uniformemente para extremos de separación controlada. Se integra entonces usando (Ventanas). No se condiciona ninguna cota uniforme a que haya acercamientos.

## 7. Tres acercamientos en puentes libres

Doy la cuenta de ASV, §6.1, con una malla que permite conservar el exponente salvo logaritmos. Supongamos fijados en un intervalo $I$ los dos vectores de extremos ordenados y con amplitudes de la primera a la tercera coordenada a lo sumo $L=\log(e/h)$. Esta condición falla en alguna punta de las ventanas posibles con probabilidad $\le Cv e^{-cL^{3/2}}$. Basta la cola de un punto de §5 en los enteros de $[-v-2,v+2]$, pues las fusiones retienen extremos originales. Se puede mayorar por $C v h^3$. Es una condición de puntas para cada lista, no de todo el trayecto.

Reescalamos $I$ a $[0,1]$ dividiendo las alturas por $\sqrt{|I|}$. Se mantienen varianza dos, amplitudes $\le L$ y un margen interior fijo $\epsilon=1/(2T_*)$. El umbral reescalado es a lo sumo $\delta$ de (Umbral). Para los tres puentes independientes $B_i$ sea $G_i=B_i-B_{i+1}$. Queremos el evento conjunto de que estén en orden estricto en todo el intervalo y que un bloque consecutivo de $n\in\{1,2,3\}$ brechas del patrón $1,2,1$ sea $\le\delta$ en tiempos sucesivos en $[2\epsilon,1-2\epsilon]$, permitiendo empates. Probaré la cota uniforme
$$
                               C\,\delta^n L^{6n}.
 \tag{P}
$$
Los puentes son **libres**. La probabilidad de estar en orden está incluida en el miembro izquierdo. En particular no se divide por la probabilidad de orden entre extremos casi coincidentes.

### 7.1. Observación en una malla

Tomamos $N=\lceil L^2/\delta^2\rceil$ y $\beta=1/N$. Fuera de probabilidad $\le C N^2 e^{-cL^2}$, en todas las parejas de malla se tiene
$$
     |G_i(t)-G_i(t')|\le C L\sqrt{|t-t'|}
$$
y dentro de cada paso la oscilación es $\le C L\sqrt\beta\le C\delta$. Las pendientes de las diferencias de las cuerdas están acotadas por $L$. Las fluctuaciones centradas se representan por diferencias de brownianos menos su interpolación lineal. Para los puntos de malla se usa la cola normal y para los pasos la reflexión, con unión finita. El error es $O(h^3)$ al disminuir $h$, pues $N=O(L/h)$. Redondeando todos los tiempos hacia abajo se mantiene su orden débil, queda margen $\epsilon$ y cada brecha requerida es $\le C\delta$. Para dos tiempos distintos de malla, $L\sqrt{|t-t'|}\ge c\delta$.

Para $x,y$ en orden estricto, las probabilidades de orden en un intervalo de duración $a$ satisfacen, con $\Delta_i x=x_i-x_{i+1}$,
$$
   p_a^{(2)}(x,y)\le \frac{\Delta_1x\,\Delta_1y}{2a},\qquad
   p_a^{(3)}(x,y)\le
        \frac{\Delta_1x\,\Delta_2x\,\Delta_1y\,\Delta_2y}{4a^2}.
 \tag{K}
$$
La primera es reflexión para la diferencia de dos puentes. Para la segunda, dados los valores del puente medio a lo largo del intervalo, la probabilidad de que el primero esté encima decrece en el medio y la de que el tercero esté debajo crece. Las dos condiciones son independientes dado ese puente. Por asociación del puente medio el producto medio está acotado por el producto de las probabilidades individuales. En una malla la asociación se deduce de la construcción gaussiana recursiva por interpolación con coeficientes positivos más innovaciones independientes. Se pasa a un conjunto denso y a márgenes decrecientes para el orden estricto en el compacto. Esto también verifica el signo del lema 6.2 de ASV sin la expansión del determinante.

### 7.2. Uno o dos acercamientos

Si sólo hay un tiempo se conserva el orden de la pareja involucrada. La probabilidad de su brecha en $[0,C\delta]$ es $\le C\delta$ por la densidad normal en el interior. Dado el corte, las dos restricciones de orden cuestan juntas $\le C L^2\delta^2$ por (K). La unión da $C L^2\delta^3N\le C L^4\delta$.

Si dos requisitos adyacentes se redondean al mismo tiempo, allí se exigen las dos brechas pequeñas. Su densidad conjunta está acotada, de costo $\le C\delta^2$. Las dos restricciones triples de orden cuestan juntas $\le C L^4\delta^4$. Uniendo los $N+1$ puntos obtenemos $C L^6\delta^4$, que sirve también si había tres requisitos y se olvida el restante.

Con dos tiempos distintos a distancia $a$, se pide una brecha distinta en cada uno. La densidad conjunta de esas brechas es acotada uniformemente incluso cuando $a$ es pequeño. Basta condicionar el puente medio y usar las líneas primera y tercera independientes. El costo es $\le C\delta^2$. Sobre los datos discretos permitidos, la otra brecha en cada uno de los cortes es $\le C L\sqrt a$ por §7.1. Condicionalmente en los dos vectores de corte, el producto de (K) en los tres tramos es a lo sumo
$$
         C L^4 \delta^4 (L\sqrt a)^4/a^2
                            \le C L^8\delta^4.
$$
Se descartó la exigencia de módulo para los interiores, reteniendo sólo lo que impone en los cortes. Por tanto el costo es $\le C L^8\delta^6 N^2\le C L^{12}\delta^2$. Con esto está demostrado también el corolario 6.4 de ASV para las constantes utilizadas.

### 7.3. Tres tiempos distintos

Sean $t_1<t_2<t_3$ en la malla, $a=t_2-t_1$, $b=t_3-t_2$. Dados los tres vectores de corte, se aplica (K) en las cuatro partes. Cada brecha de corte aparece al cuadrado. Las tres no exigidas se acotan por $C L$ veces $\sqrt a,\sqrt{\min(a,b)},\sqrt b$ respectivamente. La probabilidad condicional de orden, reteniendo sólo las restricciones en esos vectores, es a lo sumo
$$
     C L^{10}\delta^6
             \frac{ab\min(a,b)}{a^2 b^2}
       \le C L^{10}\delta^6 (ab)^{-1/2}.
$$
Para los acercamientos en los tres cortes, condicionamos otra vez en todo $B_2$. La variable $B_3(t_2)$ tiene densidad acotada. El vector $(B_1(t_1),B_1(t_3))$ tiene determinante de covarianza $4t_1(1-t_3)(t_3-t_1)$, luego la densidad correspondiente está acotada por $C(a+b)^{-1/2}$. Por independencia el costo conjunto es $\le C\delta^3 (ab)^{-1/4}$. Así se evita la estimación de los intervalos tras ortogonalizar en ASV.

Por último $\sum_{i=1}^N (i/N)^{-3/4}\le C N$. Uniendo en el primer punto y los dos saltos, el costo es $\le C L^{10}\delta^9 N^3\le C L^{16}\delta^3$. Con los empates y la excepción inicial esto prueba (P).

### 7.4. Conclusión

Cada lista de enteros de §6.2 tiene $\sum_I n_I=3$. Por (P), tras retirar sólo la barrera inferior en los numeradores y aplicar (Ventanas), su costo con puntas admisibles es $\le C\delta^3 L^{18}$. Las excepciones globales y la unión sobre las listas dan
$$
      C h^3+C v h^3+C v^3\delta^3 L^{18}
                       \le C'v^3 h^{3/2}L^{20}.
$$
Como $\sup_{0<h\le1}h^{.01}\log^{20}(e/h)<\infty$, resulta (D). El orden de elección es fijar la cantidad máxima de líneas y ventanas, elegir $K$, fijar las constantes y al final reducir el umbral de $h$. Todas las constantes son independientes de las separaciones entre los destinos y de la ubicación de las ventanas.

## 8. Resultado de la comparación adversarial

**ASV, [§6.1, pp. 27–32](https://arxiv.org/pdf/2611.18360v1#page=27).** La fórmula (24) es la de varianza uno. En la aplicación a las líneas de Airy hay que dividir además por $\sqrt2$ o conservar explícitamente la varianza dos como en (K). Las constantes del lema 6.3 y del corolario 6.4 dependen del margen temporal fijado. El margen puede disminuirse una vez al redondear. Los índices de malla que coinciden no pueden estimarse usando densidades para tres tiempos distintos. La separación de casos en ASV es correcta. El exponente auxiliar de Hölder en §6.1 debe elegirse menor que la pérdida solicitada por el símbolo $O(\eta)$ de la prueba. En §7 se da en su lugar una estimación con logaritmos, incluyendo los dos casos omitidos en el corolario.

**ASV, [§6.2, pp. 32–35](https://arxiv.org/pdf/2611.18360v1#page=32).** El corolario 2.8 cubre cubos de lado uno y delante de (28) se usa una malla de lado dos. En la prueba original basta restringir $h\le1/2$ y usar lado uno para los destinos, con $O(v^3)$ cubos, intersectando con la cámara ordenada. El lema 5.6 de DZ es para la hoja compensada. El módulo sobre la cámara también se obtiene con una red diádica de puntos de ella, o extendiendo por ordenación separada de los dos vectores, que no aumenta la distancia euclídea. La cota parabólica residual de ASV es prescindible si se trabaja con el déficit. En (29) se escribe orden estricto. La identidad (Brechas) da directamente orden débil, suficiente para los puentes. Si se desea orden estricto se agranda un poco el umbral y se usa continuidad. Para $v=1$ valen las mismas coberturas.

Tras (30) hace falta controlar una vez más el margen respecto de los nuevos bordes y garantizar huecos estrictamente positivos entre ventanas **distintas** de igual longitud para aplicar su teorema 2.6. Repetir un intervalo al que se asignaron dos acercamientos no da dos pruebas independientes. Además el conjunto que se suma en (31) debe conservar la exigencia de margen. Una corrección que conserva aquel teorema usa los cuatro desplazamientos $0,3,6,9$ y los intervalos $[12j+d,12j+d+10]$ para cada desplazamiento $d$. Se deja margen $1/2$ en ambos extremos. Cada punto está fuera de los intervalos interiores cerrados para a lo sumo un desplazamiento, pues los arcos prohibidos abiertos tienen largo 3 módulo 12. Algún desplazamiento sirve a los tres puntos. Se guardan sólo los intervalos distintos usados y se controla la amplitud de las líneas en los enteros de $[-v-10,v+10]$. La cuenta sigue siendo $O(v^3)$. La construcción de §6 reemplaza directamente esta parte y la referencia a ese teorema.

**W, [§3, pp. 15–21](https://arxiv.org/pdf/2302.00097v4#page=15).** En el cálculo de la esperanza del inverso en la prueba del lema 3.1 el cociente intermedio de aceptaciones debe ser exterior sobre completa. Esta dirección se verifica en (Aceptación). En (24) del lema 3.2 se necesita un ínfimo de la razón de densidades y restar el dato derecho en el corte derecho. En [la prueba del lema 3.4, antes de (27)–(28)](https://arxiv.org/pdf/2302.00097v4#page=19), una cota gaussiana unilateral por el exponencial del cuadrado de la diferencia con la media requiere la parte positiva de esa diferencia. El mayorante de Laplace $4e^{f(u)}/\alpha$ para $f(x)=\alpha x-\beta x^{3/2}$ tampoco es uniforme a $\beta$ fijo. En torno al máximo $u=4\alpha^2/(9\beta^2)$, $|f''(u)|$ es de orden $1/\alpha$. Incluso integrar en un intervalo de longitud uno junto a $u$ ya contradice ese mayorante. En el lema 3.5, al remover la parábola en un incremento de longitud $\epsilon$ de $[0,t]$ corresponde restar un error de hasta $2t\epsilon$ del umbral. (O1) y (O2) dan el sustituto necesario. No se certifica la expansión fina del lema 3.4.

**W, [§3.1, pp. 22–25](https://arxiv.org/pdf/2302.00097v4#page=22).** En la prueba del teorema 3.8 el extremo derecho del intervalo ensanchado debe ser $a'_i+\delta(d_i-c_i)$ con $a'_i=(c_i+d_i)/2$, en concordancia con el lema 3.10. Para identificar el cambio de medida al relajar el orden sobre la unión ampliada hay que abrir desde el comienzo una ventana que contenga esa unión, que puede exceder la envolvente de las ventanas originales. (Ventanas) no requiere esa identificación. Estos problemas no constituyen un contraejemplo al teorema 3.8 ni al corolario 1.3 sobre densidades de Wiener. El corolario completo no se necesita ni se dictamina aquí.

**DZ.** En la prueba de la proposición 5.9 se usa también un argumento ergódico después de (63). Allí, para $I_n\le0$ con cero en el soporte, lo que se obtiene y basta es $\limsup_{n\to-\infty} I_n=0$. Sólo se usó (62), que viene del RSK finito y el límite continuo, antes de esa segunda parte de la proposición. Los teoremas de existencia del paisaje, convergencia ordinaria, identificación del paisaje extendido y Gibbs de Airy se toman en sus enunciados publicados con las convenciones y versiones indicadas. La vía de §4 para (Tres) evita el teorema de identificación extendida y todo el análisis de optimizadores en infinitas líneas.

### Fuentes y control de versiones

Las fechas son las del depósito de cada versión de arXiv. Los enlaces de las secciones anteriores indican los pasajes cotejados.

| Fuente | Versión | Uso en esta lectura |
|---|---|---|
| Agarwal, Sarkar y Virág, [*The roads taken in the directed landscape*](https://arxiv.org/abs/2611.18360v1) | v1, 13-11-2026 | Teoremas 1.7 y 6.1, §§2.3–2.4 y 6 |
| Dauvergne, [*The 27 geodesic networks in the directed landscape*](https://arxiv.org/abs/2302.07802v2) | v2, 22-06-2023 | Teorema 2.15, proposición 2.16 y lema 4.5 |
| Dauvergne y Zhang, [*Disjoint optimizers and the directed landscape*](https://arxiv.org/abs/2102.00954v5) | v5, 15-06-2022 | Definición 1.1, (8), teoremas 1.4 y 1.6, §§2.1–2.4, lemas 5.5–5.6, (62) |
| Dauvergne, [*Wiener densities for the Airy line ensemble*](https://arxiv.org/abs/2302.00097v4) | v4, 19-08-2024 | §2, contraste de §§3–3.1 |
| Corwin y Hammond, [*Brownian Gibbs property for Airy line ensembles*](https://arxiv.org/abs/1108.2291v2) | v2, 05-03-2013 | Definición 2.3, lemas 2.6–2.7 y teorema 3.1 |
| Dauvergne, Ortmann y Virág, [*The directed landscape*](https://arxiv.org/abs/1812.00309v7) | v7, 12-10-2022 | Teoremas 1.3 y 2.1, proposición 4.1, lemas 5.1–5.2 y 10.2 |
| Dauvergne y Virág, [*Bulk properties of the Airy line ensemble*](https://arxiv.org/abs/1812.00311v4) | v4, 20-05-2021 | Teorema 3.1, (5)–(6) |
| Hammond, [*Brownian regularity for the Airy line ensemble, and multi-polymer watermelons in Brownian last passage percolation*](https://arxiv.org/abs/1609.02971v7) | v7, 05-01-2021 | Fórmula de puentes, p. 48 |
