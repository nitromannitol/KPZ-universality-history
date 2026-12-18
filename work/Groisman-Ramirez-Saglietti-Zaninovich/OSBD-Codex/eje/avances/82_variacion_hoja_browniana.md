# Tasa en variación total hacia la hoja de Airy

**13 de diciembre de 2026.** Comparamos las leyes de los núcleos brownianos enteros, incluyendo la altura absoluta. Usamos la idea de Landon de conducir con los mismos ruidos los procesos de Dyson de tamaños distintos. Damos aquí la comparación necesaria para $\beta=2$ a partir de rigidez en tiempo fijo y un principio del máximo. El paso a variación total se hace comparando puentes interiores de varianza exactamente igual, con control de las brechas de [81].

## 1. Resultado

Para cada $0<p<2/405$ fijo y $m$ suficientemente grande, en $[-m^p,m^p]^2$ se tiene
$$
     \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
                                              \le C_p m^{-20p}.  \tag{1}
$$
Más precisamente, para $m$ suficientemente grande, $1\le R\le m^{2/105}$ y $\varepsilon>0$ en $[-R,R]^2$,
$$
     \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
                    \le C_\varepsilon (1+R)^7 m^{-2/15+\varepsilon}.
                                                                    \tag{1a}
$$
Los dos núcleos llevan las coordenadas de [28, (1)–(2)] y se comparan como variables en el espacio de funciones continuas en ese cuadrado. La convención de variación es la de [73, §1]. El resultado incluye todas las evaluaciones conjuntamente y, por imagen, todas las pruebas medibles de la hoja restringida. La cota de (1a) puede ser trivial en el extremo superior del intervalo de radios. Esta nota concierne a la referencia browniana. En particular la comparación con las alturas enteras de OSBD en [79] no es en variación total.

Basta $0<\varepsilon<1/30$. Probamos primero la cota entre dos tamaños finitos $M\ge m$. Definamos
$$
 \begin{split}
   \Lambda&=\log m,\qquad k=\lceil C_0'(1+R)^3\Lambda\rceil,\\
   U&=C'_1(1+R)^2\Lambda,\qquad \delta=m^{-2/15+\varepsilon/2},
       \qquad h=\delta^2/\Lambda^2,\\
   I&=[-2R,2R],\qquad I^+=[-2R-1,2R+1].
 \end{split}                                                       \tag{2}
$$
Elegimos $C_0'$ suficientemente grande para que [80, (4)] cueste $O(m^{-2})$, y luego $C'_1$ suficientemente grande. Para $m$ grande,
$$
  k+1\le\lfloor m^{2/5}/8\rfloor,\qquad k+1\le c(U/2)^{3/2},
      \qquad U\le m^{2/3},\quad 32(R+1)\le m^{1/3}
$$
con $c$ de [81, (1)]. Por [80, (7)] y traslación diagonal de los núcleos basta comparar en variación las primeras $k$ líneas de los tamaños $m,M$ en $I$. Comenzaremos en $I^+$.

## 2. Comparación en la misma escala de tiempo

Para $j=m,M$ escribamos $W^{(j)}$ para las líneas ordenadas desde cero del tamaño $j$ y
$$
    X_i^{(j)}(t)=j^{1/6}e^{-t/(2j^{1/3})}
                W_i^{(j)}(e^{t/j^{1/3}})-2j^{2/3}.
$$
Para todo $0<\xi<2/15$ se pueden acoplar los dos procesos de modo que, salvo fallo $O_D(m^{-D})$ para cada $D>0$,
$$
     \max_{i\le\lfloor m^{2/5}/8\rfloor}\ \sup_{|t|\le m/2}
      |X_i^{(m)}(t)-X_i^{(M)}(t)|\le C_\xi m^{-2/15+\xi}.        \tag{3}
$$
La constante de la cota puede fijarse independientemente del grado de la excepción.

**Referencia y normalización.** Un enunciado con potencias positivas no especificadas es [B. Landon, *Edge scaling limit of Dyson Brownian motion at equilibrium for general* $\beta\ge1$, Teo. 1.1](https://arxiv.org/pdf/2009.11176v1#page=1), que abreviaremos [Lan]. El proceso $-X_i^{(j)}-2j^{2/3}$ tiene la normalización de [Lan, (1.1)–(1.2)] en orden creciente para $\beta=2$. En [Lan, (3.14)](https://arxiv.org/pdf/2009.11176v1#page=7) aparece un factor $j^{-2/3}$ adicional en la tolerancia de rigidez de las variables ya reescaladas. Con ese factor [Lan, Lema 3.2] falla literalmente. En el primer índice a tiempo cero exige una partícula en un intervalo de longitud $2j^{\xi-2/3}$ a distancia acotada del borde en nuestras unidades. Para $0<\xi<2/3$ esto tiene probabilidad tendiente a cero por [81, (2)] a radio fijo y la primera intensidad. La objeción afecta al lema así impreso y no refuta el enunciado del teorema. Para (3) no invocaremos ninguno de los dos resultados.

Por [76, §3 y (5)] cada $X_i^{(j)}$ es estacionario, con incrementos representados como semidiferencia de los de dos movimientos estándar en sentidos contrarios. En efecto en estas unidades la varianza del ruido es $j^{1/3}j^{-1/3}=1$. Por reflexión se tiene, en cualquier intervalo determinista de longitud $l$,
$$
         \Pr\{\operatorname{osc} X_i^{(j)}>b\}
                   \le C\exp(-c b^2/l)\qquad (b>0) .             \tag{4}
$$
Esta cota marginal precede a (3). No requiere independencia entre los dos sentidos ni entre los tamaños.

### 2.1. Ruidos comunes y rigidez

Escribamos $x_i^{(j)}=-X_i^{(j)}$, en orden creciente. En todos los tamaños se pueden usar los mismos conductores independientes $B_i$, con estados iniciales estacionarios en $-j$ independientes de los ruidos, para resolver
$$
 dx_i^{(j)}=dB_i+
 \left(j^{1/3}-\frac{x_i^{(j)}}{2j^{1/3}}
          +\sum_{r\ne i}\frac1{x_i^{(j)}-x_r^{(j)}}\right)dt .
$$
En efecto el cambio de escala en [76, §3] da el coeficiente uno para la repulsión, y el término de confinamiento antes de la traslación es $-(x_i^{(j)}-2j^{2/3})/(2j^{1/3})$. La deriva es localmente Lipschitz en la cámara abierta. La solución estacionaria sin colisiones dada por el cambio de escala de los valores propios de [31, §2.1] implica por unicidad en compactos de la cámara que la construcción con los ruidos dados existe en cada intervalo finito y tiene esa misma ley marginal. Los procesos se pueden prolongar fuera de los tiempos usados por leyes condicionales separadas.

Consideremos primero un par de tamaños $n,j$ con $n\le j\le 2n$. Sea $\gamma$ la función cuantil de la ley semicircular en $[-2,2]$, con los extremos tomados por continuidad. Definimos
$$
 a_j(r)=j^{2/3}(2+\gamma(r/j)),\qquad
       \widehat r_j=\min(r,j+1-r)\quad (r=1,\ldots,j).
$$
En ambos tamaños, salvo fallo de potencia arbitraria en $n$, simultáneamente para $-n\le t\le n$,
$$
        |x_r^{(j)}(t)-a_j(r)|\le C_\xi n^\xi
                                     \widehat r_j^{-1/3}.           \tag{4a}
$$
Para un tiempo fijo aplicamos [Erdős, Yau y Yin, *Rigidity of Eigenvalues of Generalized Wigner Matrices*, Teo. 2.2, (2.25)](https://arxiv.org/pdf/1007.4652v7#page=8) a los valores $j^{-2/3}x_r^{(j)}-2$ de GUE normalizada. En efecto las entradas independientes en el triángulo superior tienen media cero y varianza compleja $1/j$ o real $1/j$ en la diagonal. La matriz de varianzas es la proyección sobre las constantes y se cumplen [sus (2.2)–(2.4)](https://arxiv.org/pdf/1007.4652v7#page=5) y [la cola (2.17)](https://arxiv.org/pdf/1007.4652v7#page=7). Con el parámetro de ese teorema igual a $\lceil A_0\log\log j\rceil$ la pérdida es $j^{o(1)}$ y el fallo menor que toda potencia inversa. Se multiplica por $j^{2/3}$ al volver a estas unidades. Se usa una malla temporal de paso $n^{-4}$ y se pagan oscilaciones superiores a $n^{-1}$ por (4) en $O(n^6)$ ensayos.

Pongamos $K=\lfloor n^{2/5}\rfloor$, $L=\lfloor K/8\rfloor$, $T_j=4j^{2/3}$, $g_j(v)=\sqrt{(1-v/T_j)_+}$ para $v\ge0$ y $a=(3\pi K/2)^{2/3}$. En la coordenada $v=a_j(r)$ vale
$$
      dr=\pi^{-1}\sqrt v\,g_j(v)\,dv .
$$
Luego $a_j(r)\ge(3\pi r/2)^{2/3}$ y para $r\le K$ la diferencia es $O(r^{4/3}j^{-2/3})$. En particular, en el evento (4a) las partículas con $i\le L$ están en $[-a/2,a/2]$ porque $8^{-2/3}=1/4$. Las del intervalo $L<i\le K$ satisfacen
$$
       |x_i^{(n)}-x_i^{(j)}|
           \le C_\xi (n^\xi K^{-1/3}+K^{4/3}n^{-2/3})
           \le C'_\xi n^\xi K^{-1/3}=:b .              \tag{4b}
$$

### 2.2. Las partículas posteriores a $K$

Para $|s|\le a/2$, sea la contribución exterior a la deriva
$$
 F_j(t,s)=j^{1/3}-\frac{s}{2j^{1/3}}
                  -\sum_{r=K+1}^{j}\frac{1}{x_r^{(j)}(t)-s}.
$$
Uniformemente en esos $s,t$ afirmamos
$$
\begin{split}
 |F_j(t,s)-H(s)|&\le C_\xi n^\xi K^{-2/3},\\
 H(s)&=\frac{2\sqrt a}{\pi}
             -\frac{s}{\pi}\int_a^\infty\frac{dv}{\sqrt v(v-s)} .
\end{split}                                                       \tag{4c}
$$
La función $H$ es común a los dos tamaños. En efecto, para $r>K$ ambos denominadores antes y después de reemplazar por el cuantil son $\ge c r^{2/3}$. El costo por (4a) es a lo sumo
$$
 C_\xi n^\xi\sum_{r=K+1}^{j}\widehat r_j^{-1/3}r^{-4/3}
                     \le C'_\xi n^\xi K^{-2/3},
$$
separando en $j/2$. Pasar de la suma en los cuantiles a la integral entre $K$ y $j$ cuesta $O(K^{-2/3})$ por monotonía. Con $a_*=a_j(K)=a+O(a^2/T_j)$ y
$$
             j^{1/3}=\frac1\pi\int_0^\infty g_j(v)v^{-1/2}\,dv ,
$$
queda por comparar con $H(s)$ la expresión
$$
  \frac1\pi\int_0^{a_*}\frac{g_j(v)}{\sqrt v}\,dv
    -s\left(\frac{1}{\sqrt{T_j}}+
           \frac1\pi\int_{a_*}^\infty
               \frac{g_j(v)}{\sqrt v(v-s)}\,dv\right).
$$
Cambiar ambos cortes a $a$ y reemplazar $g_j$ por uno en la integral inicial cuesta $O(a^{3/2}/T_j)$ en total. En la segunda integral se necesita la cancelación exacta
$$
      \frac1\pi\int_0^\infty (1-g_j(v))v^{-3/2}\,dv
                     =\frac{1}{\sqrt{T_j}} .
$$
Se integra por partes y se usa $\int_0^1 (u(1-u))^{-1/2}du=\pi$. Dado que $0\le1-g_j(v)\le v/T_j$, se tiene
$$
 \left|\frac1\pi\int_a^\infty
      \frac{1-g_j(v)}{\sqrt v(v-s)}\,dv-\frac{1}{\sqrt{T_j}}\right|
 \le C\left(\frac{\sqrt a}{T_j}
                +\frac{|s|}{T_j\sqrt a}\right).
$$
El primer costo proviene del tramo omitido hasta $a$, el segundo de reemplazar $1/v$ por $1/(v-s)$ arriba de $a$. Tras multiplicar por $|s|$ el error es $O(a^{3/2}/T_j)=O(Kn^{-2/3})=O(K^{-2/3})$. Esto demuestra (4c).

### 2.3. Principio del máximo

Se tiene $H'(s)=-\pi^{-1}\int_a^\infty \sqrt v\,(v-s)^{-2}dv\le-cK^{-1/3}$ para $|s|\le a/2$. Sean $w_i=x_i^{(n)}-x_i^{(j)}$ y $V(t)=\max_{i\le L}|w_i(t)|$. Los $w_i$ son de clase $C^1$ porque el ruido es común y las partículas de cada sistema no chocan. Para $i\le L$,
$$
 w_i'=-\sum_{\substack{1\le r\le K\\r\ne i}}
   \frac{w_i-w_r}{(x_i^{(n)}-x_r^{(n)})(x_i^{(j)}-x_r^{(j)})}
       +F_n(t,x_i^{(n)})-F_j(t,x_i^{(j)}).
$$
Cuando $V>b$, cada índice que realiza $V$ domina en módulo también a las diferencias de $L<r\le K$ por (4b). La suma con su signo negativo, al multiplicar por el signo de $w_i$, es no positiva pues cada denominador es positivo. Por (4c) y la derivada de $H$, casi en todo tiempo
$$
          ((V-b)_+)'\le -cK^{-1/3}(V-b)_+
                                  +C_\xi n^\xi K^{-2/3}.
$$
La función es absolutamente continua y sobre el conjunto donde se anula, su derivada vale cero casi en todas partes. En $-n$ basta $V\le C_\xi n^\xi$ por (4a) y la expansión de los cuantiles. Integrando, para todo $|t|\le n/2$,
$$
        V(t)\le b+C_\xi n^\xi
                     (K^{-1/3}+e^{-cnK^{-1/3}/2})
              \le C'_\xi n^{-2/15+\xi}.
$$
Para $M\ge m$ se encadenan las alturas $m,2m,\ldots$ terminando en $M$ con última razón de a lo sumo dos. Los intervalos de índices y tiempos pedidos en (3) están en todos los de la cadena. Los errores en la norma y las probabilidades de fallo se suman por series geométricas. Esto demuestra (3). La prueba usa la rigidez global marginal y el signo de la interacción, sin aplicar estimaciones inversas de brechas seleccionadas.

### 2.4. Regreso a las líneas de la hoja

Para $v\in I^+$ sea
$$
   \theta_j=1+2v j^{-1/3},\qquad t_j(v)=j^{1/3}\log\theta_j .
$$
Las líneas de [80, §2] satisfacen
$$
  A_i^{(j)}(v)=\sqrt{\theta_j}\,X_i^{(j)}(t_j(v))
                               -\frac{4v^2}{(1+\sqrt{\theta_j})^2}.
                                                                    \tag{5}
$$
Se tiene $|t_j(v)-2v|\le C R^2 m^{-1/3}$ y $|t_j(v)|\le8R\le m/2$. Salvo probabilidad menor que toda potencia inversa de $m$, para ambos tamaños e $i\le k+1$ en $[-8R,8R]$,
$$
       \sup|X_i^{(j)}|\le U,\qquad
       \operatorname{osc}_{h} X_i^{(j)}\le\delta/10,\qquad
                            h=\delta^2/\Lambda^2.                      \tag{6}
$$
La oscilación con subíndice es el supremo de las diferencias absolutas para tiempos distantes a lo sumo $h$. Para la primera cota, en tiempo cero se usa [81, (1)] a radio $U/2$, dado que $k+1\le c(U/2)^{3/2}$ para $m$ grande. El resto se cubre por (4) en el intervalo completo, con $U^2/R\ge c\Lambda^2$. Para la segunda basta aplicar (4) en $O(R/h)$ intervalos solapados de longitud $2h$ que cubran todos los pares y usar $\delta^2/h=\Lambda^2$. Los factores de unión son potencias fijas de $m$.

Aplicamos (3) con $\xi=\varepsilon/4$. Como $C R^2 m^{-1/3}=o(h)$ por $4/105-1/3=-31/105<-4/15$, (3), (5) y (6) dan en el acierto
$$
 \max_{i\le k+1}\| A_i^{(m)}- A_i^{(M)}\|_{I^+}\le\delta .        \tag{7}
$$
En efecto el costo adicional de los factores multiplicativos y el cambio de parábola es $O((R U+R^3)m^{-1/3})=o(\delta)$. En la misma ventana todas las líneas consideradas tienen módulo $\le C U$ salvo fallo menor que cualquier potencia inversa de $m$ por (5)–(6).

## 3. Brechas en toda la ventana

Para cada tamaño en su propia ley se cumple
$$
  \Pr\left\{\inf_{v\in I^+}\min_{1\le i\le k}
        (A_i^{(j)}(v)-A_{i+1}^{(j)}(v))\le 4\delta\right\}
                                 \le C(1+R)^7\Lambda^5\delta.                 \tag{8}
$$
En efecto la diferencia de líneas en (5) sólo se multiplica por $\sqrt{\theta_j}\ge1/2$. Por (6), una brecha $\le 4\delta$ implica una brecha $\le 9\delta$ de las $X_i^{(j)}$ en alguna posición de una malla de paso $h$ en $[-8R,8R]$, con los valores en $[-U,U]$. Las posiciones son deterministas y cada evaluación tiene la ley estacionaria de [81]. El costo por punto es $\le C U^3\delta^3$. La unión da la cota pues
$$
         (R/h)\, U^3\delta^3
                 \le C(1+R)^7\Lambda^5\delta.
$$
La brecha de la línea $k$ al piso $k+1$ está incluida. Sólo hemos usado las brechas en leyes marginales.
## 4. Comparación de puentes con puntas y pisos distintos

Usamos del acoplamiento de §2 los datos $e_j$ formados por las dos puntas de cada una de las primeras $k$ líneas en $I^+$ y la línea $k+1$ en todo ese intervalo. Dada sólo esa información en el sistema de tamaño $j$, la ley interior de las primeras $k$ líneas es la de $k$ puentes independientes de varianza dos entre las puntas dadas, condicionados al orden estricto por encima de la línea siguiente, por [28, §1]. En efecto la ley condicional conocida fijando todo el exterior depende de los datos elegidos únicamente. La varianza se obtiene de $j^{1/3}2j^{-1/3}=2$ y el centrado es afín. Con puntas estrictas la aceptación es positiva por soporte de los puentes, pues se pueden sumar al piso las interpolaciones lineales de las diferencias con él en las dos puntas. Construir desde puentes de puntas nulas da la medibilidad de las leyes que siguen. Denotemos por $\mu_j$ la ley de puentes libres, por $E_j$ su restricción de orden y piso, por $p_j=\mu_j(E_j)>0$ y por $\nu_j$ la ley condicionada. Se escriben estas cuatro cantidades como funciones de $e_j$. Las leyes de líneas buscadas son las mezclas de las proyecciones de $\nu_j$ a $I$ según las marginales de $e_j$. No se impone que $\nu_j$ sea la ley condicional del interior en el acoplamiento original al fijar **los dos** datos.

Supongamos que $e_m,e_M$ distan a lo sumo $\delta$ en norma uniforme. En cada línea trasladamos los caminos de $\mu_m$ por una función determinista igual a cero en $I$, con valor en cada punta exterior igual a la diferencia de las dos puntas correspondientes, destino $M$ menos origen $m$, y afín en los dos márgenes. Este mapa $T$ es la identidad al restringir a $I$. Las dos leyes en el espacio con los extremos de $e_m$, $\mu_m$ y $(T^{-1})_\#\mu_M$, son equivalentes. Para
$$
             L=\frac{d (T^{-1})_\#\mu_M}{d\mu_m}
$$
se tiene
$$
                  |\log L|\le C k U\delta                       \tag{9}
$$
en los caminos de norma $\le C_1 U$ de todas las líneas, para $C_1$ fijo suficientemente grande. Para verlo basta evaluar en los dos extremos de $I$. Los puentes internos se identifican por el mapa afín en cada uno de los tres tramos dados esos valores. Para puntas $a,b$ y valores internos $x,y$ el cociente entre densidades se lee en
$$
             \frac{\phi_1(x-a)\phi_{4R}(y-x)\phi_1(b-y)}
                           {\phi_{4R+2}(b-a)},
       \qquad \phi_l(r)=(4\pi l)^{-1/2}e^{-r^2/(4l)} .
$$
El factor central se cancela. Mover $a,b$ en $\le\delta$ cambia el logaritmo por $\le C U\delta$ y se suma en las líneas.

Si $p_m\ge p_M$, en un camino de $\nu_m$ de norma $\le C_1 U$ y brechas todas mayores que $4\delta$, incluido el piso, el trasladado cumple $E_M$. En ese conjunto la densidad de $(T^{-1})_\#\nu_M$ respecto de $\nu_m$, restringiendo ambas al conjunto, es $L p_m/p_M\ge e^{-C k U\delta}$. Así se pierde a lo sumo $C k U\delta$ más la probabilidad bajo $\nu_m$ del complemento al tomar la masa común de las dos medidas. Si $p_M>p_m$ se usa el mapa inverso y se intercambian los papeles. En ambos casos, como en $I$ los caminos no cambian, la variación entre las proyecciones es a lo sumo
$$
             C k U\delta+2\nu_m(B_m)+2\nu_M(B_M),
$$
donde $B_j$ denota la violación de la cota de norma o de la separación en el sistema correspondiente. Se usó que la variación de la diferencia de dos probabilidades es dos veces uno menos su masa común.

Integramos en la ley acoplada de $(e_m,e_M)$ y usamos la cota dos fuera de la proximidad de datos, cuyo fallo es $O_D(m^{-D})$ para cada $D>0$ por (7). Al integrar $\nu_j(B_j)$ basta la marginal de $e_j$, luego §§2–3 dan $O((1+R)^7\Lambda^5\delta)$. Como $k U\delta\le C(1+R)^5\Lambda^2\delta$,
$$
      \|\mathcal B_{m,k}-\mathcal B_{M,k}\|_{\rm var}
                     \le C (1+R)^7\Lambda^5\delta.              \tag{10}
$$
Las leyes son las de [80, §3]. En particular el costo no contiene el inverso de las probabilidades de orden. En (9) es esencial conservar la misma varianza de los puentes a las dos alturas.

## 5. Conclusión

Por [80, (7)] con $k$ de (2) el mismo error, más $O(m^{-2})$, sirve para $\mathcal P_m,\mathcal P_M$. Para $m$ fijo el cuadrado es fijo y se hace $M\to\infty$ en ensayos continuos acotados por [DOV, Teo. 1.3]. La regularidad de las leyes en el espacio de funciones continuas permite tomar variación total como en [73, §1]. Por traslación diagonal y $\Lambda^5\le C_\varepsilon m^{\varepsilon/2}$ se obtiene (1a). Para (1) se elige $0<\varepsilon<2/15-27p$. Esto da una tasa para una franja de la referencia. Para una familia de franjas que se superponen en filas se necesita además cuidar su ley conjunta.
