# El exceso de contacto a una potencia de logaritmo del flujo

**15 de diciembre de 2026. Objetivo B.** Usamos [357]–[358] para separar dos coordenadas consecutivas del perfil en la arista. Sólo se imponen los sucesos de salida escasa bajo la medida original de candidatos. Al sumar las salidas en el ambiente de llegada hace falta una desigualdad sin término aditivo.

## 1. Resultado

Tomemos en la ley ordinaria las puntas $a,b$ de [276, (1)], las mismas que en [327], distintas, con la orientación $x\le y$ y $t\ge0$. Usamos $M=c^{-1/2}$, $r=r(c)$, la arista $(i,i+1)$ en tiempo físico $u<0$, y $d\lambda$ de [276]. Sea $K=\lceil(\log M)^{500}\rceil$. Entonces uniformemente en ambas puntas deterministas
$$
          \boxed{\displaystyle 0\le\int D\,d\lambda
                              \le C K^{1500}/M .}                   \tag{1}
$$
En particular el precio es $O_\epsilon(M^{-1+\epsilon})$ para todo $\epsilon>0$. El factor logarítmico de (1) es grande y no se propone como óptimo. Por [208, (4)] el flujo en exceso respecto de uno es asintótico a $1/M$. Para la varianza a precio fijo, aplicando [325, (1)] a puntas simultáneas y luego haciendo crecer la distancia,
$$
              0\le c\chi(r(c))-v(r(c))\le C K^{1500}/M .            \tag{2}
$$
Sólo esta consecuencia usa la existencia de la varianza a partir de contactos.

En $-N<u<0$, con $N$ arbitrario, escribimos $C_i(z)$ y $\mu_z$ como en [273], y $S,\Delta,\mathcal E,h^0$ como en [358]. Probaremos el siguiente control con el gradiente en el fondo antes de las dos marcas,
$$
          \mu_K\{\eta_i(u)\ge 1\}\le
                   \mathcal E+\frac{C K^{20}}M\,\mu_{K^7}(1).       \tag{3}
$$
Esta parte admite las puntas de [273]. Para deducir (1), si $D>0$ entonces $X_a>0$, $d_b>d_a$ y $\eta_i(u)\ge1$ por [254, (4)–(5)] en la orientación de [276, §3]. Por [275, (2) y §7], $D\le f_i^2$, la integral en $f_i>K$ tiene costo $\le C e^{-dK}$ y el resto exige $C_i(K)$. Así basta multiplicar (3) por $K^2$, controlar la masa del lado derecho y dejar crecer $N$.

## 2. La masa en el umbral ampliado

Para $z=K^7$ se tiene
$$
                         \mu_z(1)\le C K^{1421}.                    \tag{4}
$$
Usamos [273, §§3–4] con el supremo $A$ ya acotado en [275, (1)]. Retomamos los errores antes de debilitarlos a una potencia inversa fija del parámetro auxiliar. Más precisamente tomamos $r_*=r_0(1+z)$ con $r_0$ entero grande fijo y $S_*=r_*^{200}$. Aquí $r_*\le M^{1/10}$ para $M$ grande. En [256, (1)] aplicado mediante [273, §2] el costo principal es $\le C r_*^{203}$.
El fallo del conteo en el cono tiene precio $\le C w(z)e^{-d r_*}$. El de los conteos en $S_*$ es
$$
             \le C w(z)\exp(C\log^{100}(2+S_*)-d r_*^{1/2}).
$$
El de las semillas en [273, §3] se acota, antes de sumar las distancias $D_0\ge r_*^{196}$, por $C w(z)e^{-d D_0^{1/20}}$. En el caso terminal se usa la cota $C w(z)e^{-(\log M)^{101}}$ de su prueba. Aun multiplicados por $4S_*$, todos esos errores son acotados pues $\log w(z)=O((\log K)^{100})$. Queda (4) por $7\cdot203=1421$. Con esto (3) da (1), pues $1421+20+2<1500$.

## 3. Aproximar el interior por el libre

A $i,u$ fijos, en la ley ordinaria, exponemos la entrada al inicio de la losa de duración $S$, los relojes posteriores a $u$ y los de la losa exteriores a $[p,q]$, donde $p,q$ se eligen por la entrada como en [358, §1]. Cuando no existen se puede elegir un intervalo fijo admisible para definir las pruebas, descartando el caso en la estimación de partida. Fijamos una misma ancla de la entrada. En este condicionamiento **no** se revela $C_i(z)$ ni el evento sobre $\eta_i$. Las $m=q-p+1$ filas interiores conservan la ley de relojes independientes, puesto que la decisión de cuáles son se tomó sólo con la entrada.

Retenemos las condiciones de los dos primeros puntos de [358, §1]. El fallo tiene costo $\le\mathcal E$ bajo $\mu_K$. Son datos de la información expuesta. Llamemos buenas a las muestras interiores que satisfacen [358, (3)] y además las dos condiciones siguientes, con $H=K^3$.

* En cada fila, para todo $0\le s\le S-H$, hay una marca en $(s,s+H]$.
* En cada fila, todo intervalo de longitud a lo sumo $H$ tiene a lo sumo $4H$ marcas.

La probabilidad condicional de fallo es $\le C e^{-d K^3}$. Para la primera condición se buscan celdas enteras vacías de una malla de paso $H/3$, y para la segunda se cubre por celdas de paso $H$ de dos en dos, usando Chernoff. Los extremos se recortan al intervalo total y no hay marcas en los nodos deterministas casi seguramente. Para [358, (3)] se usa Chernoff en enteros y extremo a costo $C m(1+S)e^{-dK^4}$ por $\Delta=K^2\sqrt S$. Las uniones se absorben por $\log S\le K^{1/2}$. Por [272, (2)] con duración $S$ y [275, (1)] el fallo para la muestra de partida tiene masa $\mu_K$ a lo sumo $\mathcal E$. La probabilidad condicional ordinaria dada sólo la entrada y el futuro posterior a $u$ tiene la misma cota.

Tomemos
$$
                 x_j=\max_{p\le l\le j} h_l^0,\qquad p\le j\le q ,
$$
y sea $Y$ la salida del libre de [357] desde $x$, en estos mismos relojes interiores, con ley condicional $P_S(x,\cdot)$. Para una muestra buena se tiene
$$
                 0\le Y_j-h_j(u)\le K^6,\qquad p\le j\le q.         \tag{5}
$$
En efecto por [358] el proceso físico interior evoluciona aislado. Las alturas en las filas exteriores durante la losa son comunes a todas las muestras buenas. El libre permite todo camino físico. Se puede ver cada uno de sus máximos como una trayectoria desde algún nivel original $h_l^0$ con cruce instantáneo de filas, pues el máximo en la entrada $x$ equivale a permitir esos cruces al inicio.

Dada una trayectoria libre hacia $j$ con $d=j-l$ cruces de filas, llamemos $0\le s_1\le\cdots\le s_d\le S$ a los tiempos elegidos. Desde $s'_0=0$ se programan los nuevos avances en las marcas de las respectivas filas de llegada. Para el avance $a$ tomamos la primera de esas marcas estrictamente después de
$$
                     \max\{s'_{a-1},(s_a-mH)^+\}.
$$
Inductivamente $s'_a\le(s_a-mH)^++aH$. En efecto el tiempo desde el que se busca es $\le(s_a-mH)^++(a-1)H\le S-H$ pues $d<m$ y $mH\le S$. Se cumple $|s'_a-s_a|\le mH$. Con esos avances y cobrando las verticales resulta un camino permitido. Las posibles pérdidas están en intervalos de longitud $\le mH$ entre cada par de cortes, contando también sus extremos en las dos filas vecinas al cruce. El costo es $\le 8m(m+1)H\le K^6$ para $K$ suficientemente grande por la segunda condición. Esto vale incluso para filas originalmente vacías y cruces repetidos a un mismo tiempo. Se obtiene (5).

## 4. Sumar los perfiles desplazados

En la muestra de partida retiramos los casos en que $P_S(x,Y)<e^{-K^2}$. Por [357, (2)] su probabilidad dadas la entrada y los relojes posteriores a $u$ es $\le C e^{-K^2/2}$, ya que $S\ge K^{20}$ y $\log S\le K^{1/2}$. Por [272, (2)] y [275, (1)] el costo bajo $\mu_K$ es $\le\mathcal E$.

Dada la información de §3 con los dos primeros puntos de [358], sea $\mathcal A$ el conjunto de salidas $y$ por encima o en el umbral de probabilidad $e^{-K^2}$ que permiten una muestra buena de partida con $C_i(K)$ y $\eta_i(u)\ge1$. Basta tomar los $y$ para los que esta intersección con $\{Y=y\}$ tiene probabilidad condicional positiva. El conjunto es medible por la numerabilidad de las salidas. Para cada una de ellas, (5) implica
$$
                      0\le y_i-y_{i-1}\le K^6 .
$$
Bajamos todas las coordenadas de $p$ hasta $i-1$ en la misma cantidad entera $l\in[0,R]$, con $R=\lfloor\sqrt S/K^6\rfloor$. Se mantiene el orden. Denotamos por $y'$ el resultado. Por [357, (1)],
$$
           P_S(x,y')\ge \tfrac12 P_S(x,y)\ge\tfrac12 e^{-K^2}.
$$
Al menos la mitad de esa masa corresponde a muestras interiores buenas, ya que su fallo tiene probabilidad condicional $\le C e^{-dK^3}$. Esto se exige a cada salida de llegada antes de sumarlas.

Para toda muestra buena de llegada de salida $y'$ se cumple $C_i(K^7)$. En efecto, en la definición [273, §1] los premios $P_k,Q_k$, el evento $J_i$ y el umbral $e_i$ sólo leen el futuro posterior a $u$. Las alturas exteriores en $u$ son las mismas que en una muestra buena testigo de la partida, con la misma entrada anclada. Por (5) cada altura interior aumenta a lo sumo en $K^6$ respecto de ese testigo y la de $i$ disminuye a lo sumo en $K^6$, pues su coordenada libre quedó fija. Luego
$$
              d_i(h_{\rm llegada})\le K+2K^6\le K^7 .
$$
No se requiere mantener una identidad de ganadores.

La multiplicidad inversa es a lo sumo $K^6+1$ por la diferencia en $i-1,i$ como en [357, §4]. Sumando las probabilidades para los $R+1$ desplazamientos y recordando que sólo se usan las llegadas buenas, obtenemos para la información expuesta $\mathcal F$ de §3
$$
  P_S(x,\mathcal A)\le
       \frac{4(K^6+1)}{R+1}\Pr\{ C_i(K^7)\mid\mathcal F\}.
$$
La ley de esa probabilidad es la ordinaria. El factor es $\le C K^{20}/M$ pues $\sqrt S=M/K^8$. Promediamos quitando las restricciones exteriores en la cota superior y sumamos en $i,u$, lo que deja la masa $\mu_{K^7}(1)$. Todos los descartes se habían hecho en el lado de partida con $\mu_K$ y uniformemente en $N$. Esto prueba (3) y por §§1–2 la afirmación. $\square$
