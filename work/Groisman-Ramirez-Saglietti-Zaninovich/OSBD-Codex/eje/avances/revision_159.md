# Revisión independiente de [159] · Retorno con dos llegadas

**Dictamen favorable para las dos líneas de (2) bajo [158, (1)].** Revisé [159](159_retorno_y_dos_llegadas_bajo_las_leyes_armonicas.md), SHA-256 97abae7324506f31b01ccaa048ea9d58d40f675544e5b1df66d6a1568e5f0ca2, tomando como entrada [158](158_dos_llegadas_en_cuatro_relojes.md), prefijo 8d29aac4a1c11f5f. La versión indicada ya resuelve la precisión que señalé para la clase de ambas visitas en §3. No encuentro otra objeción.

## 1. Medida, signos y horizontes

El peso de (1) se obtiene de [146, (2)] al cancelar los denominadores $H_q[b],H_q[b+1]$ de las transformadas independientes. Bajo la ley libre las tasas físicas de $E,F$ son ambas $\mu$ a ambos lados y las interiores son uno. En el pasado se invierte además el orden de las filas. La marca añadida de $F$ en cero interviene en los cuatro problemas de cadenas y queda fuera de los contadores de los dos semiejes. Así, en el pasado y el futuro respectivamente, los niveles privados relativos al de $0-$ son
$$
             -(P^--Q^-),\qquad -1-(P^+-Q^+).
$$
Las fórmulas se leen en los lados correspondientes al invertir el tiempo. Bajo los dos órdenes el óptimo de las filas exteriores vale la cuenta de $E$ antes de cero más la de $F$ desde cero inclusive. Al restar ese valor se obtienen los niveles de [145] con máximo privado cero. El orden se exige hasta $t$ y la supervivencia del peso hasta $T$. El segundo horizonte puede ser mucho mayor.

Para $s\le100d$ se tiene $(\mu-1)s\le100 h^2/\sqrt\lambda\le100h$. Las cotas simultáneas de las cuentas con error $Kh$ salen por Chernoff en extremos enteros y redondeos interiores y exteriores, con el error unitario de los lados. El número de intervalos de malla es polinómico, también en $[-T,T+d]$. Cada factor armónico en un estado vivo está acotado por el cubo de uno más la coordenada máxima. El producto y su multiplicación adicional por la cantidad de candidatos de $F$ tienen momentos de cada orden fijo acotados por polinomios. Las excepciones se pagan así en la ley libre con cualquier potencia prefijada. La regularidad se utiliza para deducir condiciones necesarias antes de condicionar en la ventana.

## 2. Transporte de estados y precio del retorno

Para un vector entero ordenado $x$, la letra que baja la coordenada $j$ envía $x_k$ a $\min(x_k,x_j-1)$ para $k\le j$ y deja el resto fijo. Esta descripción de [146] prueba directamente monotonía y conmutación con las traslaciones por múltiplos de $\mathbf 1$, aun si se continúa una trayectoria tras la muerte. En palabras comunes toda cota $x+m\mathbf1\le y\le x+M\mathbf1$ se preserva paso a paso.

Para la variación en un tramo de largo $s\le100d$, los niveles iniciales $Q,T_1,T_2$ se pueden tomar no decrecientes incluso con estado inicial arbitrario ordenado. El incremento de cada nivel está entre el conteo en su propia fila y el libre local en las filas hasta ella. Para la segunda desigualdad basta iniciar todas esas filas al nivel de la última, que las domina. Cada extremo es $s+O(Kh)$, pues el libre usa a lo sumo tres tramos de cuentas. Al restar el incremento de $P$ se obtiene la cota de variación requerida.

Si el estado real vivo al recomenzar está en $[0,L]^3$, una copia iniciada en $L\mathbf1$ sobre las mismas letras lo domina y lo excede a lo sumo en $L$. La supervivencia real obliga a la de la copia, y $H_q$ crece por inclusión de las ternas. La integral del peso de la copia en un tramo determinista es $H_q[L]\le Kh^3$ por armonicidad. Con un retorno real después de una demora $c_0R$ se exige para la copia llegar a $\le3b+2+L$ a partir de esa demora. La integral restringida es su masa por la probabilidad correspondiente bajo $\mathbb R_{\mu,L}$. Si $c_0R\ge\max(1,L^2)$, [146, (3)] aplica por $(\mu-1)\sqrt{c_0R}\le1$. Admite horizonte final infinito. Si falla esa condición de tamaño, $\sqrt R/h\le K$ y se absorbe la pérdida en el polilogaritmo. Esto da [159, (3)] también con los múltiplos de $L$ de §4.

## 3. Llegadas alejadas

Para $|u|\ge8d$ y $|v-u|\le4d$ ambas llegadas están en el mismo lado. Usando las clases exclusivas de [158], se tiene $x,y\ge G-K_0,\ G\ge0$ y, si el empalme produce una palabra de ambas visitas, $x+y-z\ge G-2K_0$. Volví a calcular las tres desigualdades.

* Para $v<u$ el prefijo de $X$ sin la marca de $v$ acaba en $i$. Se pueden añadir todas las $i$ de $(v,u)$ antes de tomar $Y$ desde $u$. Resulta $A(u-)+C(v-)\ge x+y-z+N_i(v,u)$. Se resta $A(u-)-A(v-)$, de la misma longitud que la cuenta añadida.
* Para $u<v$ con alguna $i$ de $X$ antes de $u$, al enlazar allí se pierden a lo sumo $N_i(u,v)$ marcas interiores. Se recupera $C(u-)-C(v-)$, que excluye la llegada de $F$ en $v$. En ambos órdenes queda un nivel privado $\ge-2K_0-Kh$.
* Si la primera $i$ de $X$ es $u'\in(u,v)$, basta $x\ge-K_0$ y restar la cuenta de $i$ desde $u'$ hasta antes de $v$ a la caída de $C$ en esa longitud. No hace falta que exista la clase de ambas visitas. Por ejemplo, con una única $j$ seguida de una única $i$ esa clase es vacía. De ahí la importancia de la precisión incorporada en §3.

La tercera coordenada es $l_\pm+P-Q$, por lo que está acotada por $Kh$ en el punto obtenido y por variación en ambos extremos de la ventana ampliada de longitud $11d$. Para cada índice determinista $j_0\ge8$ usado en la unión, $t_0\ge3j_0d/8$ y $t_1\le t/2+6d<t$ por el requisito central. La ventana no contiene la marca añadida. Por reflexión y la identidad de masas de §3, el precio del prefijo en ese lado es
$$
 \sum_{0\le r\le Kh}\frac{r+1}{\mu t_0}p_{t_0}(r+1)
       \le K h^2 t_0^{-3/2}\le (K/h)(1+j_0)^{-3/2}.
$$
La identidad se obtiene desplazando el índice de la serie de $p_s(r+2)$ en una unidad. En el otro lado la suma sin tope se reduce a $p_d(0)+p_d(1)\le C/h$.

Se sustituyen los pesos posteriores por las copias deterministas desde $t_1$ y $d$. Estos dos pesos y ambos ensayos de prefijo leen cuatro tramos disjuntos exteriores a $I_1$. Dado todo ese exterior se tiene en $I_1$ la ley libre física de [158]. Basta la existencia allí pedida con $I=[-t,t]$, $I_0$ de longitud $9d$, sin fijar qué óptimos la realizan. De ahí el producto $K h^{-2}(1+j_0)^{-3/2} h^{-5}h^6$. No se pide independencia entre ventanas de índices distintos.

Para $R\ge100d$, los índices $j_0d\ge R/2$ cuestan al sumar el factor adicional $O(h/\sqrt R)$. En los restantes $t_1\le R/2+6d\le3R/4$, y $d\le R/4$. El retorno obliga a una de las dos copias a cumplir el ensayo de §2 tras demora al menos $R/4$, sin leer $I_1$. Para $R\le100d$ el factor solicitado es al menos $1/10$.

## 4. Mecke, ventana común y extremos móviles

Sea $\Theta_s(\omega)$ el integrando de llegadas centrales, con la condición de retorno cuando corresponda, en una configuración que tiene una marca de $F$ en $s$. Esa marca se conserva para las cadenas y se omite al leer las holguras. En la ley libre homogénea sobre $[-T,T+d]$ la contribución vale exactamente
$$
 \frac1d\int_0^d\mathbb E\Theta_s(\omega+\delta_s^F)\,ds
       =\frac1{\mu d}\mathbb E\sum_{s\in F\cap[0,d]}\Theta_s(\omega).
$$
La primera expresión usa traslación de las cuatro filas libres y de las dos ventanas centradas. La segunda usa Mecke con intensidad $\mu$. En la suma se trabaja con una sola configuración ordinaria. Las coincidencias adicionales en las puntas deterministas o a distancias prescritas de otra marca tienen probabilidad cero.

Para la unicidad se usa una misma función $D$ de incrementos $+1$ en $E$, $-1$ en $F$, con todas las marcas de la configuración. Si $s_1<s_2$ fueran dos candidatos con peso no nulo, el futuro de $s_1$ daría $D(s_2-)\le D(s_1-)-1$ y el pasado de $s_2$ daría $D(s_1-)\le D(s_2-)$, pues $s_2-s_1\le d<t$. La contradicción depende del lado anterior de la caída.

Para todo candidato, $[s-t/2,s+t/2]\subset I=[-3t/4,3t/4]\subset[s-t,s+t]$. Los pesos de clase de $X,Y$ al restringirlos pierden la misma cantidad $w_s$, todas las $E$ del tramo anterior y todas las $F$ del posterior, pues cada cadena tiene una visita interior en la parte conservada. Cualquier cadena de $I$ se prolonga añadiendo esas marcas. Los máximos de las dos clases bajan exactamente $w_s$, y el libre de $I$ más $w_s$ es a lo sumo el libre original. Por tanto los déficits restringidos siguen siendo $\le K_0$. Se conservan ambas llegadas en $I_0=[-12d,13d]$, incluso si $v=s$. El ensayo necesario en $I$ es común y [158] admite esa longitud $25d$ con $I_1=[-13d,14d]$.

Las copias usan los tramos físicos desde $\pm16d$ hasta $\pm(T-d)$, disjuntos de $I_1$. Respecto de $s$, en el futuro se quitan $16d-s$ al comienzo y $d+s$ al final. En el pasado se quitan $16d+s$ y $d-s$. Ambos tramos comunes miden $T-17d$. En la regularidad, al iniciarlos en $2L_0\mathbf1$ el exceso sobre la trayectoria real se mantiene entre $L_0$ y $2L_0$ coordenada a coordenada. El extremo móvil restante mide a lo sumo $2d$, y su variación queda absorbida por el margen $L_0$. De ahí la dominación del peso completo por el de las dos copias, aun cuando $T=t$.

Para $R\ge100d$, un retorno en el tramo común ocurre tras al menos $R-17d$ en la copia, admitiendo $2L_0$ adicionales en el umbral. Si ocurre en el tramo final basta exigir el extremo común, con tolerancia adicional total $3L_0$. El tiempo de ese extremo es $T-17d\ge4R-17d$, suficiente para usar $R/2$ en ambos casos.

Así la suma de Mecke queda dominada por el indicador de un único ensayo fijo por pesos exteriores comunes a todos los candidatos. Sólo entonces se condiciona fuera de $I_1$, donde la ley interior sigue siendo la ordinaria, y se aplica [158]. El precio es $K h^{-5}h^6/(\mu d)\le K'/h$, con el factor adicional de (3) al exigir retorno. El argumento da uniformidad de las integrales para los parámetros deterministas indicados. No se ha condicionado en el origen ganador ni exigido que el ensayo de cadenas alcance el horizonte terminal.
