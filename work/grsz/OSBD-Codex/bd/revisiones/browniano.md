# Separación de grupos y aproximación browniana en equilibrio

15 de diciembre de 2026, Santiago de Chile. Candidata v1 para revisión interna. BD bilateral clásico en la recta, con adhesión lateral y relojes de Poisson independientes de tasa uno, sin reposición al volver a una columna. Equilibrio minimizante a precio $r$ en un compacto $K\Subset(-r_*,r_*)$, incluidas las pendientes de velocidad cero. Gradientes enteros $\eta_i=h_{i-1}-h_i$, de media $r$, y alturas ancladas a tiempo anterior a las consultas. A cada marca se admiten omisiones, cada salto va a la única columna actualizada y los premios inaccesibles valen $-\infty$.

Separamos los resultados de la respuesta, la transferencia a una bifurcación efectiva y la comparación de masas. La aproximación browniana queda condicionada a las hipótesis de frecuencia de buenos exteriores y empalme de dos losas hasta su verificación en BD.

**Referencias.** En *avances/* usamos 001 v2 §§1–4, 002 v2 §§1–4, 003b v2 §2, 004 v1 §§3–4, 007 v2 §§1–3, 010 v2 §§1–2, 013 v2 §1, 016 v1 §§1–4, 028 v2 §§1–3, 032 v1 §3, 081 v1 §§2–4, 083 v2 §§2–5, 084 v1 §8, 085 v1 §§1–6, 086 v1 §§1–13, 087 v1 §4 y 088 v1 §6. En particular admitimos (559), (604), (606) y la duplicación local, sin cotas de una densidad de $v''$. Se agregan 089 v1 §1 y 091 v1 §§1–2 para (624) y (654)–(655). Se usa la idea de prueba por escaleras indicada por el revisor de coronas. El modelo unilateral de densidad fija, en *../avances/objetivo_2/forma/comparacion.md* §§1–3 y *forma/browniano.md* §§1–3, y *../eje/avances/305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md* §§1–4, copias leídas el 15 de diciembre, sirven de guía para la comparación por datos anidados y la apertura de intervalos. El intercambio de distancia por varianza para dos grupos con precios aparece en [*Fluctuations and curvature in planar first-passage percolation*, archivo del 13 de diciembre, líneas 2677–2847 y 3144–3335](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex). La deducción de curvatura por una frontera browniana corresponde a las líneas 2849–3010 de esa fuente. Los argumentos con una sola marca, el límite remoto y el redibujo siguiente se prueban para BD.

## 1. Dos familias y la medida de respuesta

Sean $A,B$ dos conjuntos no vacíos de posiciones enteras con premios aditivos enteros arbitrarios $a_x,b_y$, y para $n\ge2$,
$$
       A,B\subset[-n^2,n^2],\qquad \min B-\max A\ge n^{4/5}.
$$
Ponemos
$$
 \begin{aligned}
 F&=\max_{x\in A}(h_x(0)+a_x),\qquad
 G=\max_{y\in B}(h_y(0)+b_y),\\
 G^+&=\max_{y\in B}(h_{y+1}(0)+b_y),\qquad
 X=G-F,\quad Y=G^+-F+r .
 \end{aligned}
$$
Por traslación de los gradientes $\mathbb E Y=\mathbb E X$. En $u<0$ las listas futuras $P_i,Q_i$ son los máximos de los núcleos desde $(i,u)$ a las etiquetas correspondientes más sus premios. Para $z\notin\mathbb Z$ se clasifican las filas viables en izquierda si $P_i>Q_i-z$ y derecha si $P_i<Q_i-z$. Son clases ordenadas incluso con huecos por 086 v1 §8. El precio se integra con Lebesgue.

Sea $R(u,z)$ el máximo con $h_i(u)+P_i$ en las filas izquierdas y $h_{i+1}(u)+Q_i-z$ en las derechas. Cuando ambas clases existen denotamos por $k$ la última izquierda, $j=k+1$, y ponemos $\Gamma_k(u,z)=(\mathcal D R)(u,z)$ con (554) de 085 v1 §1 para $p=P$, $q=Q-z$, $e=P_k$, $f=Q_j-z$. Vale cero para cualquier otro $k$, si falta alguna clase o si $j$ está vacía. La misma comprobación local sirve con las dos listas porque se propagan por el mismo adjunto y el máximo conmuta con él. Se tiene $\Gamma_k\ge0$. La compensación de las marcas, justificada por (510) en los conos de todas las etiquetas, da
$$
   \int_{-T}^0\mathbb E\sum_k\Gamma_k(u,z)\,du
          =\mathbb E\big[F+(Y-r-z)^+-R(-T,z)\big].
$$
Al enviar $T$ a infinito obtenemos para casi todo $z$
$$
 \int_{-\infty}^0\mathbb E\sum_k\Gamma_k(u,z)\,du
  =\mathbb E[(Y-z-r)^+-(X-z)^+]+r\mathbb P(X>z).
                                                                    \tag{BR1}
$$
Para $\phi$ acotada y Lipschitz, $s>0$ y $M=\int\!\!\int\mathbb E\sum_k\Gamma_k\,du\,dz$, se sigue
$$
 \begin{aligned}
 \int_{\mathbb R}\phi(t/s)\,\mathbb E[(Y-t)^+-(X-t)^+]\,dt
 &=\int_{\mathbb R}\!\!\int_{-\infty}^0
             \phi((z+r)/s)\mathbb E\sum_k\Gamma_k(u,z)\,du\,dz\\
 &\quad -\tfrac{r^2}{2}\mathbb E\phi(X/s)
                  +O_K(\operatorname{Lip}(\phi)/s),\\
 \tfrac12\mathbb E[Y^2-X^2]&=M-r^2/2 .
 \end{aligned}                                                     \tag{BR2}
$$
En efecto para $t=z+r$ el término que se resta es $\mathbb E[(X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}}]$. Antes de tomar esperanza es un triángulo no negativo en el intervalo entre $X-r$ y $X$, de área $r^2/2$ para ambos signos. Las diferencias de partes positivas de variables de igual media y segundo momento finito se integran en valor absoluto después de la esperanza, restando la misma parte afín a la izquierda de cero. No se divide por la velocidad característica.

## 2. El extremo remoto en (BR1)

Sean $H_i=h_i(-T)$, $H'_i=H_{i+1}$, $G'$ la lectura de B aplicando $Q$ a $H'$ y $D=G'-G$. Con $V$ uno más el máximo de los módulos de los gradientes consultados por las traducciones de una fila en los conos futuros, se tiene $|D|\le V$ y
$$
 \left|R(-T,z)-F-(X-z)^+-D\mathbf1_{\{X>z\}}\right|
       \le 2V\,\mathbf1_{\{|X-z|\le2V\}} .
$$
En efecto, para $X>z+2V$ todo ganador de $G'$ sigue en la clase derecha por comparación con $F$, y vence también tras imponer las clases. Para $X<z-2V$ basta el ganador de F. En la banda se usa contracción con error $V$. Por el cono y la cola uniforme de un gradiente de equilibrio, $\|V\|_p\le C_p\log(2+n+T)$.

Mostramos que la diferencia anterior se anula para todo $z\ne X$ salvo probabilidad $\le C n^C T^{-c}$ si $T\ge (2+n)^{C_1}$. Basta que todas las filas con déficit $\le 4V$ en alguna lectura individual a tiempo cero tengan las mismas diferencias de premios futuros entre todos los sitios de $[-n^2,n^2]$, iguales a las diferencias de alturas finales. Entonces $Q_i-P_i=X$ en cada una de esas filas. Si $X>z$, un ganador de $G'$ tiene déficit ordinario $\le 2V$ y pertenece a la clase derecha. Cualquier candidato izquierdo con posibilidad de ganarle tendría déficit $\le V$ respecto de F, imposible. Para $X<z$ se aplica el mismo argumento en el otro sentido.

**Escaleras.** Sea $m=\lceil C_2\log(2+n+T)\rceil$ con $C_2$ suficientemente grande para que $\mathbb P(4V>m)\le T^{-2}$. Por (604) de 087, salvo probabilidad $C n^2 T^{-2/5}$ hay un origen mínimo común $i$ al corte $-T$ de todas las lecturas individuales. Tomemos $P_0=\lceil T^{1/10}\rceil$, $a=m+2$. Usamos los datos
$$
 H_x^{\pm,U}=H_x\pm a\lfloor (x-U)/P_0\rfloor ,
               \qquad U=0,\ldots,P_0-1 .
$$
Sus gradientes son estacionarios en espacio al promediar la fase $U$ y tienen media $r\mp a/P_0$. Se acoplan los equilibrios de estas dos pendientes en el mismo pasado, ordenados con el de precio $r$. Para el equilibrio comparador de cada signo las diferencias de alturas iniciales con su escalera a distancia $l$ tienen cuarta norma $\le C\sqrt l+2a$ por (559). Se aplica (534) de 083 v2 §§4–5 con el proceso de equilibrio como referencia para la cuenta de antepasados, que satisface (604). La justificación de (534) sólo usa la variación de las diferencias de los datos y la frecuencia de cambio de ancestro de la referencia. Resulta por suma diádica un coste por gradiente $\le C(T^{-1/5}+aT^{-3/10})$ en primera norma promediando la fase. El comparador ordenado y el dato original a tiempo cero difieren en primera norma por gradiente exactamente en $a/P_0$, por orden y medias. Es una única comparación por signo para todas las fases. Por integralidad y unión, salvo probabilidad
$$
 C n^2\big(a/P_0 + P_0(T^{-1/5}+a T^{-3/10})\big),
$$
todas las escaleras preservan los gradientes finales de la ventana.

Sea $k>i$ una fila con déficit $\le m$ para alguna lectura, y elijamos la escalera creciente con un salto en $k$. En esa lectura el aumento de la altura es al menos el valor de la escalera en $k$ menos $m$, mayor que el valor de la escalera en cualquier fila $<k$. Por conservación de las diferencias finales lo mismo vale en todas las lecturas. Así hay un nuevo ganador $i'\ge k$ para el destino más izquierdo. Hacia todo destino $d$ más a la derecha, por Monge con el origen común $i$, la diferencia de premios desde $i'$ respecto del destino más izquierdo está entre las dos diferencias finales, que coinciden. En $k$ hay acceso a los destinos más izquierdo y más derecho por cruce con las rutas desde $i'$ e $i$ usando la lectura para la que $k$ era casi óptima. Los destinos intermedios se alcanzan por saltos unitarios y espera. Monge intercala también todas sus diferencias. Si $k<i$ se usa una escalera decreciente con salto entre $k$ y $k+1$ y se empieza por el destino más derecho. Esto da la alineación.

Finalmente sea $\widehat X$ la diferencia de grupos con entrada de equilibrio independiente a $-T$ en los mismos relojes futuros. Por (604) se tiene $\mathbb P(X\ne\widehat X)\le C n^2 T^{-1/5}$. Las diferencias tienen normas $\|X-\widehat X\|_p\le C_p n$ por (559), sin dependencia en los premios, al descontar el ancla. Dado el futuro y esa otra entrada se tiene $\mathbb E[D\mid\text{estos datos}]=-r$ por traslación espacial del perfil original. Al sustituir $X$ por $\widehat X$ en la correlación con $D+r$, el error integrado en $z$ es a lo sumo $\mathbb E[(V+|r|)|X-\widehat X|]$. La alineación cuesta a lo sumo $8\mathbb E[V^2\mathbf1_{\{\text{fallo}\}}]$. Por Hölder ambas cantidades se suman en $\le C n^C T^{-c}$. Así se obtiene (BR1) en $L^1(dz)$ y por monotonía de las integrales de $\Gamma$, casi en todas partes. También queda
$$
     \int_{\mathbb R}\!\int_{-\infty}^{-T}\mathbb E\sum_k\Gamma_k\,du\,dz
                         \le C n^C T^{-c}.                           \tag{BR3}
$$

## 3. La marca de separación y la región de prueba

Para cada familia elegimos el menor sitio de lectura ganador y en su ruta el menor predecesor óptimo en cada marca, según 016 v1 §1. En cualquier corte la posición elegida es el menor maximizador contra su lista $P$ o $Q$. En efecto, si otra etiqueta ganadora tuviese un predecesor aún menor, el intercambio por Monge da ese predecesor también a la primera. Las dos rutas están ordenadas, coincidir hacia atrás implica seguir juntas y por (604) coinciden en un corte antiguo casi seguramente. Al avanzar se separan en una única marca, quedando justo después en $k,k+1$ por saltos unitarios. Escribimos $\Pi_k(u)$ para la suma de dos indicadores en la configuración sin punto impuesto. Se añade una marca en $k$ o en $k+1$ a tiempo $u$ y se exige que justo antes los ganadores mínimos coincidan y justo después sean $k,k+1$. Se calculan con el perfil y las dos listas a cada lado de esa marca. Por Mecke
$$
        \int_{-\infty}^0\mathbb E\sum_k\Pi_k(u)\,du=1.
$$
Denotemos $H_k(u)=\int_\mathbb R\Gamma_k(u,z)\,dz$ sólo en este informe y $J_k=\{P_k,Q_j>-\infty,\ P_k+Q_j>P_j+Q_k\}$, $j=k+1$. Ambas densidades $H_k,\Pi_k$ se anulan fuera de $J_k$. Para $\Pi_k$ se suman la victoria en $k$ y la victoria estricta de $j$ sobre $k$ para G tras la inserción. El hecho de que el precio relativo
$$
              Q_k-P_k< z < Q_j-P_j
$$
admita un intervalo de longitud al menos uno, con extremos posiblemente infinitos, será importante en el redibujo.

Se tiene $M\le C$ uniformemente. Para comprobarlo, se usa el retroceso de 085 v1 §5 con $\Omega=1$, equilibrio, las dos listas y referencia $k$. La hipótesis (558) correspondiente es (575) de 086 porque $\mathfrak C=1$. Para el déficit trasladado de (555) los precios son los de (574), y la fila empleada es $\iota_k(i)=i+\mathbf1_{\{i>k\}}$. La prueba de retroceso para este déficit sólo usa que la fila de referencia no se traslada. En la transmisión se elige el ganador del perfil anterior sin traslado y se pide una marca en su vecina derecha si está a la derecha. Es un ensayo condicional de probabilidad de fallo $e^{-L}$ a duración $L$. No intervienen los tamaños de las listas. No hay borde inicial en equilibrio. Así la cota para el déficit trasladado y la versión trasladada de (582) a $k$ valen con las mismas constantes a horizonte cualquiera. El factor $\mathcal A_*$ de 085 es finito antes de cerrar por los conos finitos y (72). Integrando (555), en la clase $l\le V_k<l+1$ de ese apartado la longitud posible de $z$ y la amplitud de la deriva son $\le C(l+1)$ cada una. El déficit trasladado cuesta $C(l+1)$ y la envolvente en $k$ supera $c l$ para $l$ grande. Queda la serie convergente $\sum_l C(1+l)^2 w(C(1+l))e^{-cl}$.

Trabajamos en el volumen
$$
         n^{2/3}\le -u\le n^{D_0},\qquad |k|\le n^{D_0+2}.
$$
La masa omitida bajo $H+\Pi$ es $\le n^{-4}$ tomando $D_0$ fijo suficientemente grande. Para el borde remoto basta (BR3) y (604) por unión. En el borde reciente los dos conos a distancia $\ge n^{4/5}$ no pueden acercarse en ese tiempo salvo excepción factorial. Para los sitios externos también basta el cono. Las uniones cuestan un polinomio fijo y en $H$ el peso es $\le C V_k^2$ por (555), con momentos uniformes dado el futuro al sitio fijado. Por las mismas razones, con
$$
        h=C_0\log n
$$
y $C_0$ suficientemente grande según $D_0$, se omite masa $\le n^{-4}$ al pedir todos los gradientes de las filas viables y sus tres vecinas de módulo $\le h/C$ a cada corte de prueba, con $C$ fijo grande. Es una restricción a corte fijo antes de integrar en él. En lo que queda,
$$
 \begin{gathered}
  H_k\le C h^2,\qquad
  D_k=\max(F-P_k,G-Q_j)-h_k(u)\le h,\qquad
  |z-X|\le h\quad(\Gamma_k>0),\\
  0\le F-h_k(u)-P_k\le h,\qquad
  0\le G-h_j(u)-Q_j\le h .                                       \tag{BR4}
 \end{gathered}
$$
Se usa (555) y que trasladar a lo sumo una fila cambia cada oferta en $\le h/C$. Para $\Pi_k>0$ se tienen las dos cotas de déficit y la de $D_k$ porque insertar la marca sube una altura en a lo sumo $1+h/C$. Las constantes se fijan aumentando $C_0$ antes de elegir los parámetros de redibujo.

## 4. Ensayos de los relojes a ambos lados de un contacto

Trabajemos con la medida no ponderada $du\,d\mathbb P$ y la suma en $k$ en el volumen anterior, imponiendo $J_k$ y las dos últimas cotas de (BR4). Sea $L\ge1$ una constante fija. Para cada $k,u$ un fallo que use sólo relojes de
$$
                    [u-Lh,u+Lh]
$$
y cuyo coste ordinario sea $\le C e^{-c h}$, con constantes uniformes, cuesta en esta medida $\le C' n^{-\kappa}$ para algún $\kappa>0$. Se admite un número polinómico en $h$ de ensayos. Lo mismo vale para una prueba $B_i(u-\ell)>c_1 h$ de la envolvente de (582) con $|i-k|,\ell\le L h$ y $\ell\ge0$, tomando el margen espacial tan chico y fijo como haga falta. No se permite que $\kappa$ dependa del horizonte después de fijar las constantes.

Para el fallo de relojes, avancemos hasta $u'=u+Lh$. Se toman dos continuaciones óptimas desde $k$ a F y desde $j$ a G. Se escoge un nivel real en el intervalo estricto de §3. Las dos conservan las clases en todos los cortes, son disjuntas y en $u'$ sus posiciones $k'<j'$ satisfacen $J_{k'}$ para $d=j'-k'$. Cada oferta sigue a distancia $\le h$ de la lectura de su familia. Salvo coste $O(n^{-6})$ podemos exigir $|k'-k|,|j'-k|\le C_L h$ por el cono y $|h_{k'}(u')-h_{j'}(u')|\le C'_L h$ por (72) y unión sobre esos sitios deterministas. Se eligen aquí $C_L,C'_L$ suficientemente grandes según $D_0,C_0$. Así $D_{k'}\le (1+C'_L)h$. Se enumeran las $O_L(h^2)$ posibilidades de los dos desplazamientos relativos a $k$, y a cada una se aplica (581) de 086 a duración $2Lh$ en $u'$, sin imponer la selección de las rutas. Su coste es a lo sumo
$$
                  C_L h^2 w(C''_L h)^2 e^{-c h/2}+O(n^{-6}).
$$
Como $\log w(C''_L h)=o(h)$, esto basta. Para la envolvente en el pasado se aplica (582) directamente en $u$ usando (BR4), o bien la misma enumeración a $u'$. La afirmación absorbe también el factor $C h^2$ de la densidad $H_k$. En particular las tasas pequeñas $c$ que aparecerán en los ensayos locales no se pagan con el volumen total de candidatos.

## 5. Casi linealidad a distancia logarítmica

Escribamos $c=v'(r)$ y usemos los premios compensados, es decir $H_t(x,y)+r(y-x)-tv(r)$ para un tramo de duración $t$. Para $R_0$ fijo grande y $\delta>0$ fija pequeña, fuera de los costes de §4 se tiene, para $|x-k|\le R_0 h$,
$$
 \begin{aligned}
       |P_x-P_k-r(x-k)|&\le\delta h,\\
       |Q_x-Q_j-r(x-j)|&\le\delta h .                             \tag{BR5}
 \end{aligned}
$$
En particular hay acceso a cada familia. Las constantes de los ensayos de §4 pueden depender de $R_0,\delta$ y no se pretende que el exponente de la probabilidad de fallo sea uniforme al reducir $\delta$.

Damos los detalles para P. Elegimos $\lambda>0$ tan pequeña que el intervalo de radio $3\lambda$ alrededor de $c$ quede en un compacto interior y $|g'(y)+r|\le\delta/(10(R_0+1))$ allí. Esto se hace uniformemente por (551) y continuidad de $R=-g'$. Para alguna $\epsilon>0$ uniforme, por comparación afín a precio $r$ y a $r\pm b$ con $b$ fijo suficientemente pequeño, a duración $t=Lh$ cada lista de desplazamiento $d$ y premio $Q_{\rm tr}$ desde la ventana al futuro cumple
$$
        Q_{\rm tr}+r d-tv(r)\le-\epsilon t
                       \quad\text{si}\quad |d-ct|\ge\lambda t
$$
salvo fallo exponencial en $h$. En efecto $v(r\pm b)-v(r)\mp bc=o(b)$ uniformemente en $K$, se aplica (8) a cada destino en el cono de radio $C t$ y se excluyen listas más largas por (562). Aumentamos ahora $L$ fijo para que $\epsilon L>20$ y $(R_0+1)/L<\lambda$.

Por (582) con margen suficientemente pequeño pedimos que a tiempo $u$ el perfil compensado se aparte de su valor en $k$ en a lo sumo $\delta h/10$ en radio $3Ct$ con $C$ fijo grande. En todo sitio $y$ de llegada del cono en $u+t$, la altura verdadera compensada $h_y(u+t)+r y$ es al menos $h_k(u)+r k+tv(r)-2h$ por la conexión desde el entero más próximo a $y-ct$, (10) y la envolvente. Luego toda ruta desde un $x$ de la ventana con déficit de lectura F $\le 2h$ tiene desplazamiento $|d-ct|<\lambda t$. Si no, reemplazar su primer tramo por la altura verdadera a $y$ mejoraría la lectura por más que su déficit.

Para dos entradas cualesquiera de la ventana que llegan al mismo $y$ con una de esas velocidades, los premios compensados de ambos núcleos difieren a lo sumo en $\delta h/2$ si una entrada es $k$. En efecto se usa (10) simultáneamente con error $\delta h/10$ y la cota de la derivada en el compacto con margen. Se mantienen la continuación y el premio de su etiqueta. La ruta desde $k$ de déficit $\le h$ da la cota inferior de (BR5). Si fallara la superior en $x$, la oferta desde $x$ tendría también déficit $\le2h$ por la envolvente, y aplicar la comparación en sentido contrario da una contradicción. La prueba para Q toma $j$ en vez de $k$. Sólo se utilizaron ensayos de §4. El argumento no exige conocer qué etiquetas ganan desde los dos extremos.

## 6. Una caja que crea una bifurcación ordinaria

Fijado $\tau>0$ arbitrario, en un contacto de (BR4) con $J_k$ obtenemos, fuera de masa $\le C_\tau n^{-\kappa_\tau}$, el siguiente cambio de ambiente. Se enumeran $\le C_\tau h$ cajas deterministas una vez fijados $k,u$, cada una en $[u-C_\tau h,u]$ y radio $C_\tau h$ de $k$. Redibujar los relojes de una opción prefijada por Poisson independiente conserva la ley ordinaria. Dada la realización vieja, la **suma** de las probabilidades de que las rutas mínimas de los dos grupos se separen en la arista $(k,j)$ en $[u-\delta h,u]$ después de uno de esos redibujos es al menos $e^{-\tau h}$, donde $0<\delta<1$ se elige suficientemente pequeña. Se autoriza una caja compuesta por un rectángulo y cuatro columnas en el intervalo final.

### 6.1. Exceso central de coste arbitrariamente pequeño

Fijemos $0<\delta<1/100$ por debajo de un umbral según $\tau$ que se precisará al final. Se reserva la duración $\delta h$ justo antes de $u$. La duración anterior será $t=K_0 h$ con $K_0$ una constante grande según $\tau$. Llamemos $v=u-\delta h-t$ y $w_0=u-\delta h$. En relojes independientes en $[v,w_0]$ hay, con probabilidad $\ge e^{-\tau h/4}$, una ruta de desplazamiento $z_0$ entero más próximo a $ct$, terminada en cero, cuyo premio compensado es $\ge 5h$. Además se puede pedir que quede en radio $C_1 t$ de cero.

Para verlo, escribamos $c'=z_0/t$. Por (569) y $I_{c'}(0)=0$, $K_0 I_{c'}(7/K_0)\le\tau/8$ si $K_0$ es grande, uniformemente en $r$. Hace falta aquí la cota inferior de probabilidad a tiempo finito, no sólo la de tasa límite. Repetimos 086 v1 §5 con longitud total $t$, nivel $7/K_0$, y $N=\lceil\sqrt t\rceil$ bloques. La definición (566) a periodo $t$ da un múltiplo $m t$ con coste $\le (\tau/7)m h$, y la restricción de longitud $\le C_1 m t$ cuesta a lo sumo $\log 2$ por el cono. La entropía de las secuencias de ternas es $O(m\sqrt t\log t)=o(mh)$ a $K_0$ fijo. Las ternas de largo mayor que $t^{1/8}$ veces la duración de bloque se sustituyen por vacías con pérdida total $O(mh/\log t)$ en premio y desplazamiento, por el límite inferior factorial del coste. En el promedio por longitud $t$ quedan errores $O(h/\log t)$. La reducción a cuatro tipos y el redondeo por defecto de (571) cuestan $O(t^{5/8})$ en premio y desplazamiento. Se reserva un tiempo múltiplo de la duración de bloque, asintótico a $h/\sqrt{\log t}$, para corregir con el conector monótono independiente de velocidad $c'+o(1)$. El coste total es $\le\tau h/4$ y el error de premio $o(h)$. El centro de forma difiere del centro afín en $O(1)$, por redondeo y Lipschitz local. El movimiento de los prefijos queda controlado como en §5 de aquella nota, o se descarta el evento de largo $>C_1 t$ por el cono con $C_1$ grande fijo. No se necesitan probabilidades de orden uno para la ganancia de $5h$.

### 6.2. Seleccionar el sitio de máximo y trasladar la caja

En el ambiente auxiliar del exceso usamos una caja de relojes $[-D t,D t]\times[v,w_0]$ con $D$ grande, tomando extremos enteros por redondeo. Sea $A_0$ fijo grande tal que con fallo $\le Ce^{-c A_0 t}$ las listas incidentes en esa caja, viejas o auxiliares según se especifique, no se desplacen ni usen más de $A_0 t$ marcas. Tomamos $D>30 A_0$ y $A_0>C_1+10$. En los relojes nuevos restringidos a la caja pedimos que los núcleos a lo largo de la duración completa, con extremo final en las dos bandas de ancho $5A_0t$ junto a los bordes, tengan premio compensado $\le\delta h$. Se pide lo mismo para todas las conexiones contenidas en las bandas de ancho $9A_0t$ a lo largo de la duración completa. Para una exigencia sólo de las bandas se consideran las rutas confinadas a ellas. El fallo es exponencial en $h$ por (8), (562) y unión sobre los sitios. Se impone también el techo de largo para las rutas desde y hacia esos bordes, medido hasta salir de las bandas más anchas. Son eventos independientes del exceso central, de modo que se conservan con probabilidad de éxito conjunto al menos $\tfrac12 e^{-\tau h/4}$. El fallo de largo en el resto tiene probabilidad ordinaria absorbible escogiendo $A_0$ grande.

Definamos
$$
   M_*=\max_{x,y\ {\rm en\ la\ caja}}
     \{H^{\rm caja}_{v,w_0}(x,y)+r(y-x)-t v(r)\}.
$$
Aquí $H^{\rm caja}$ usa sólo caminos confinados, con entrada libre. En el éxito, $5h\le M_*\le C_{K_0} h$. El menor destino $y_*$ que lo realiza está a distancia $\ge 5A_0t$ de los bordes. Trasladamos la caja auxiliar por $k-y_*$, de modo que el máximo se obtenga en $k$. Son $O_{K_0}(h)$ traslaciones. La justificación probabilística será una unión sobre todas ellas, sin suponer que el traslado elegido tiene ley ordinaria.

Hay que controlar los caminos que entran o salen de la caja atravesando un borde y combinan relojes viejos y nuevos. Lo hacemos con las condiciones siguientes, que se imponen a los relojes viejos para todas las traslaciones posibles. Las listas viejas incidentes en la región ampliada de radio $10 D t$ tienen largo $\le A_0t$ durante $[v,w_0]$. Además, para cada traslación fija, dada la parte vieja exterior a la caja, la probabilidad respecto del relleno ordinario de que alguna conexión de duración completa en las bandas de radio $8A_0t$ alrededor de los bordes tenga premio compensado $>\delta h$ o que una lista desde las bandas de ancho $6A_0t$ salga de las de ancho $8A_0t$ por largo $>A_0t$ antes de terminar, es $\le e^{-c_0 h}$, con $c_0>0$ suficientemente pequeño según $K_0,\delta$. Se incluye también la lectura inversa de las listas para el largo. Es suficiente consultar sólo relojes de esas bandas, a ambos lados del borde. Son condiciones viejas de fallo exponencial por (8), (562), Markov y unión sobre las traslaciones, pagadas por §4.

En la caja auxiliar imponemos estas últimas pruebas mixtas satisfactorias **a la vez** para todas las traslaciones. Su probabilidad de fallo dada la realización vieja es $\le C_{K_0} h e^{-c_0 h}$. Usan únicamente las bandas auxiliares de borde, independientes del ensayo de exceso en la zona central. Con esto incluso el traslado escogido a partir de $y_*$ cumple las pruebas con coste relativo $1-o(1)$. Las conexiones en el campo combinado que tocan un borde permanecen en sus bandas. En efecto se puede mirar su recorrido en ambos sentidos desde el toque de borde, incluso si el toque es una espera. En la duración restante y en la anterior basta añadir esperas en su posición en el instante del toque y aplicar las dos pruebas de largo. Un salto a través del borde admite el margen de una columna. Así esas conexiones tienen premio compensado $\le\delta h$. Una ruta que no toca ningún borde está dentro de la caja o usa sólo relojes viejos. Para las exclusivamente viejas usamos también (8) en la zona ampliada, a duración completa y tolerancia $\delta h$, mediante §4.

En $v$ pedimos que el perfil compensado diste de $h_k(v)+r k$ en $\le\delta h$ en radio $20 D t$ de $k$, por (582) con margen suficientemente pequeño y §4. En $w_0$ obtenemos para
$$
                   C_*=h_k(v)+rk+t v(r)+M_*
$$
las cotas
$$
   h'_k(w_0)+rk\ge C_*-\delta h,\qquad
   h'_x(w_0)+rx\le C_*+\delta h\qquad(|x-k|\le 8 D t).
 \tag{BR6}
$$
Los orígenes de todos esos caminos están en el radio donde controlamos la entrada, por las pruebas de largo. Se conserva la lista que permite el máximo en el nuevo campo, sin pedir que el proceso verdadero restrinja sus ofertas al recinto.

### 6.3. Ajuste entero de las dos alturas

Para el intervalo final de duración $\delta h$ pedimos a la realización vieja que todas las listas desde la zona de radio $8D t$ y hacia ella tengan largo $\le C_2\delta h$ con $C_2$ absoluto grande, a coste de §4. Toda influencia de los relojes nuevos queda antes de $u$ en el radio $4D t$ de $k$, por esa condición y las pruebas de borde. Para verificarlo, una ruta que usa algún reloj del rectángulo sale de él a lo sumo en el alcance bilateral de su borde durante $[v,w_0]$, y en la duración final sólo se cambia la terna ampliada de cuatro columnas $k-1,k,j,j+1$. Al salir de esa terna por última vez el resto es una lista vieja. Las conexiones viejas que usaban algún reloj suprimido satisfacen el mismo alcance. Los sitios restantes a tiempo $u$ conservan su altura. Por la envolvente en $v$, el techo afín viejo en $[v,w_0]$ y el largo del tramo final también tenemos
$$
      h_k(u)+rk,\ h_j(u)+rj
             \le C_*-5h+C_3\delta h
$$
en el campo original, con $C_3$ independiente de $K_0,\delta$. Las ofertas de todos los sitios $x\ne k,j$ en el radio afectado en $u$, si se imponen silencios en $k-1,j+1$, tienen altura compensada $\le C_*+C_3\delta h$, aumentando la misma constante. En efecto ninguna mejora de $k,j$ puede atravesar esas columnas sin una marca en ellas y las demás rutas usan sólo relojes viejos en la duración final.

Pedimos (BR5) con $R_0=8D K_0$. Elegimos un entero
$$
              P_j-P_k\le D_* < Q_j-Q_k.
$$
Existe por $J_k$ y se puede tomar con $|D_*|\le C_4\delta h$ con constante uniforme en el compacto una vez grande $n$ por (BR5). Para que las dos lecturas tengan como ganadores mínimos $k,j$ basta que las dos alturas compensadas en esos sitios excedan a $C_*+(C_3+5)\delta h$ y su diferencia **sin compensar** sea $h'_k(u)-h'_j(u)=D_*$. En el radio afectado esto usa (BR5) y la comparación exacta entre los dos sitios. Fuera de él se usa (BR4), el techo antiguo recién escrito y $5h>h$.

Se sortean relojes frescos independientes en las cuatro columnas del intervalo final. Exigimos silencio en los dos vecinos exteriores y dividimos el tiempo en cuatro partes iguales. Sólo se permiten las marcas siguientes.

1. En la primera parte $\lceil C_5\delta h\rceil$ marcas de $k$, con $C_5$ suficientemente grande según $C_3,C_4,K$. La columna $k$ queda por encima de ambas alturas iniciales de la pareja con el margen requerido, por (BR6).
2. En la segunda parte una marca de $j$. La altura sube a la de $k$ desde el predecesor $k$, estrictamente preferido.
3. Si $D_*\ge0$ no se piden marcas en la tercera parte. Si $D_*<0$ se piden dos marcas de $j$ en la primera mitad de esa parte y una de $k$ en la segunda, para que el predecesor de $k$ sea estrictamente $j$. Así ambas alturas vuelven a ser iguales con predecesor común $j$.
4. En la cuarta parte se piden $|D_*|$ marcas en $k$ si $D_*\ge0$ y en $j$ si $D_*<0$. Todas son permanencias de premio uno en la columna que suena, pues la otra quedó igual al comienzo y después no suena.

El menor predecesor común se separa en la marca de la segunda parte para $D_*\ge0$ y en la última marca de la tercera para $D_*<0$. El control de las dos columnas silenciosas impide tomar un predecesor exterior. La probabilidad de esta palabra es $\ge e^{-C_6\delta h}$ por las probabilidades de Poisson en cada subintervalo, uniformemente en $|D_*|\le C_4\delta h$ para $n$ grande. Aquí $C_6$ depende sólo del compacto y de las constantes del último tramo, no de $K_0$. Basta tomar primero $\delta$ tal que $C_6\delta<\tau/4$, fijar después $K_0$ en §6.1 y luego los márgenes y el horizonte local de §5. El experimento auxiliar conjunto tiene probabilidad $\ge e^{-\tau h}$ para $n$ grande. Para cada traslación prefijada la imagen utiliza exactamente el redibujo ordinario de sus dos regiones y el resto queda intacto. El éxito del experimento conjunto implica el de alguna opción. Esto prueba la afirmación de §6.

### 6.4. Consecuencia para eventos exteriores

Sea $E(k,u)$ una condición en los relojes exteriores al redibujo, para todas las opciones enumeradas, y sea $E_*$ un suceso ordinario que ocurre si la separación de los dos menores recorridos se produce en $k,j$ durante $[u-\delta h,u]$ y vale $E(k,u)$. Entonces
$$
 \int\mathbb E\sum_k H_k(u)\mathbf1_{E(k,u)}\,du
         \le C_\tau n^{-\kappa_\tau}
             + C_\tau (1+h)^4 e^{\tau h}\mathbb P(E_*) .            \tag{BR7}
$$
Se integra en el volumen de §3 o se asignan al error las excepciones de esa sección. En efecto, por (BR4) el peso cuesta $C h^2$. Se multiplica la indicadora vieja por el éxito condicional de cada opción y se suman las imágenes ordinarias. Por opción ganadora a $k,u$ fijos se retiene en la imagen $E_*$ y la condición sobre la arista y el instante de separación. Hay $O(h)$ opciones. En una sola realización ordinaria de todas las marcas la bifurcación es única y permite a lo sumo una arista y un intervalo de valores de $u$ de longitud $\delta h$. Se integra por Tonelli. En particular si $\mathbb P(E_*)\le C n^{-\kappa}$ con $\kappa>0$, basta $\tau<\kappa/(2C_0)$ para que (BR7) dé un coste inverso de potencia de $n$. Para datos en cajas a escalas mayores que $n^a$, $a>0$ fijo, alcanza una frecuencia probada para todos los centros a distancia temporal y espacial $O_\tau(\log n)$ de la bifurcación. El redibujo deja intactos sus exteriores si las cajas incluyen ese margen.


## 7. Cota interior con dos listas finales y entrada determinista

Damos una versión localizada de 086 para la ley ordinaria de una losa completa. Se usará sólo como auxiliar para recintos de ancho finito. Sea $S$ grande, $B=B_S$, $R=B^2=o(S)$ según (619)–(621) de 088 v1 §6 y (624) de 089 v1 §1, $c=v'(r)$. En los tiempos $[a,b]$ de longitud $4S$ tomamos centros espaciales $\ell(t)$ con $|\ell(t)-\ell(a)-c(t-a)|=O(R)$. El corte central recorre $u\in[a+3S/2,a+5S/2]$ y sólo se cuentan las aristas $k,j=k+1$ con $|k-\ell(u)|\le 2R$. Sus emplazamientos son deterministas antes del muestreo.

En $a$ ponemos un dato determinista real de soporte no vacío finito en $|x-\ell(a)|\le D_1 R$, con $-\infty$ fuera. En $b$ se ponen dos listas de precios enteros, de soportes no vacíos en $|y-\ell(b)|\le D_1 R$, con las clases ordenadas a todo nivel, desempates hacia el mismo lado. Así, si $i<j$ y la segunda familia vence estrictamente a la primera en $i$, no puede perder o empatar en $j$. Análogamente se pide que si vence débilmente en $i$ no pierda estrictamente en $j$. Sólo se comparan filas viables. En la aplicación son dos listas de premios hacia grupos separados y restringidas a un mismo intervalo. Se admiten sendas constantes comunes reales en cada familia, que se quitan desplazando el precio. El cruce de caminos preserva el orden en todo corte anterior. En concreto una violación estricta en dos filas daría un par de terminales ganadores. Si están ordenados para las clases, Monge da el intercambio. Si están en orden contrario, intercambiar las propias etiquetas en los dos terminales mejora o conserva la suma por el orden de los precios terminales. Ambos casos contradicen la violación estricta.

Usamos $P,Q,F,G,J_k,D_k$ con esos datos y
$$
 \begin{aligned}
 B_{k,i}&=\max(P_i-P_k,Q_i-Q_j),\qquad \iota_k(i)=i+\mathbf1_{\{i>k\}},\\
 D'_k&=\max_i\{h_{\iota_k(i)}+B_{k,i}\}-h_k .
 \end{aligned}
$$
Se ensayan únicamente cortes con $J_k$ y con alturas del perfil finitas en $[k-4,k+4]$. Sea $V_k$ uno más el máximo de los módulos de sus gradientes interiores. Para cualquiera de los dos déficits $D^\circ$ y cualquier constante fija $C_1$,
$$
 \begin{aligned}
  \int\mathbb E\sum_{k\ {\rm centrales}}\mathbf1_{J_k,D^\circ_k\le z}\,du
       &\le C w(z+1),\\
  \int\mathbb E\sum_{k\ {\rm centrales}}
       V_k^2\,\mathbf1_{J_k,D^\circ_k\le C_1 V_k,\,V_k\le S^{1/20}}\,du
       &\le C_{C_1}.
 \end{aligned}                                                     \tag{BR8}
$$
El peso $w$ es el de (575). Los precios, la lista de entrada y sus amplitudes no entran en las constantes. Se precisan $D_1$ y la cota del error $O(R)$ fijos.

### 7.1. Barrera afín para los gradientes interiores

Sea $s\in[0,S^{1/2}]$ un tiempo que suprimiremos en los retrocesos. Para su valor actual se toma la ley ordinaria en $[a,b-s]$, el mismo perfil al inicio y las mismas listas de arriba en los mismos sitios a tiempo $b-s$. Se prueba en $t=u-s$, con las filas de la región de conteo original, que sigue indexada por $u$. Sea $L_0=S^{1/10}$ y $L_1=S^{1/5}$. En cualquier sitio $x$ a distancia $\le L_1$ de $k$, con retroceso $0\le d\le L_0$, consideramos
$$
    \mathcal B_x(t-d)=\max_{|m|\le L_1}
           (|h_{x+m}(t-d)-h_x(t-d)+r m|-\gamma |m|)^+
$$
con $\gamma>0$ fijo suficientemente pequeño como en 086 v1 §10.1. Se la define cero si alguna altura necesaria es infinita. A costo ordinario $\le C e^{-cS}$ a sitios y tiempos fijos esto último no ocurre, por los alcances desde una fila fija de la entrada y el margen de velocidad, con unión en las filas. Escribimos $B_x^*=\min(L_0,\mathcal B_x)$.

Se tiene uniformemente para $0\le z\le L_0$ que $\mathbb P(\mathcal B_x>z)\le C e^{-c z}$. Además el evento se cubre por pruebas de relojes como en 086 v1 §9.1. Detallamos el cierre en el origen determinista, que no tiene por qué tener gradientes acotados. Para $z$ grande y $m\ne0$, $n_0=\lceil z+|m|\rceil$, $s_j=2^j n_0$, se usan las rectas de precio $p_j=r+\gamma/(4(j+1))$ y simétricamente las del otro signo. Cada comparación consecutiva de un gradiente cuesta
$$
                  C(1+s_j)^C e^{-c s_j/(j+1)^{16}}                 \tag{BR9}
$$
por (583), que sólo compara rectas. Se llega hasta el mayor $s_j\le T=t-d-a\asymp S$. Para la comparación final con la entrada determinista necesitamos una cota sobre los orígenes de las rectas. A un destino de la ventana y para un desplazamiento óptimo $D$ de la recta de precio $p_j$ a edad $s_j$, el piso a precio propio y el techo a precio medio $p'=(r+p_j)/2$ dan salvo (BR9)
$$
      (p_j-p')D\ge s_j(v(p_j)-v(p'))-2e_j,\qquad
                    e_j=\epsilon s_j/(j+1)^8 .
$$
Por (184), $v(p_j)-v(p')\ge(p_j-p')c+c_0(j+1)^{-4}$ tras debilitar la potencia de (184). En efecto la diferencia simétrica sobre $[r,p_j]$ da ese resto, usando además $v(p')-v(r)\ge(p'-r)c$. Esto encierra el desplazamiento de la recta reciente respecto de $c s_j$. Para transferir el orden si $s_j<T$, se continúa la cadena una vez hasta **edad exactamente $T$**, con precio $p_{j+1}$, antes de comparar con el soporte de entrada. Ese paso de longitud entre $s_j$ y $2s_j$ cuesta (BR9) por la misma comparación de rectas. El cálculo anterior se aplica entonces a $T,p_{j+1}$. El margen de desplazamiento domina $C(R+S^{1/2}+L_1+1)$ porque $R\le C S^{2\Theta}$ con $\Theta<1/2$ y $j+1=O(\log S)$. Todas las rutas de la entrada parten del soporte indicado, de modo que el cruce con la recta a esa edad ofrece la comparación de gradientes, aunque el precio de una fila inicial sea arbitrariamente grande. El otro sentido usa los precios menores y el cruce opuesto.

Para la primera recta a edad $n_0$ se usa (8) en las dos puntas con error una fracción fija de $z+\gamma|m|$, a coste $C e^{-c n_0}$. La unión en los $|m|$ gradientes, escalas y $m$ da la cota ordinaria, como en (582). Para las aplicaciones pesadas se conservan los elementos de esta unión con sus duraciones. Las pruebas con $2s_j>L_0/2$ o $n_0>L_0/2$ suman, incluso tras multiplicar por el volumen polinómico de la región de conteo, a lo sumo $C e^{-c L_0/(\log S)^{16}}$. Se puede dejar la primera prueba a cargo de su propio coste cuando sólo $2n_0$ exceda el umbral por un factor acotado.


### 7.2. Retroceso con descuento

Denotemos por $\Lambda_s$ la integral de §7 para el par $u,k$ en la región de conteo, con la indicadora $J_k$ y la de alturas locales finitas, evaluadas en $t=u-s$ en la losa acortada. El futuro dura siempre $b-u$. Escribamos $e_s=\exp(-s/S^{1/8})$ y, para cada uno de los dos déficits por separado,
$$
 \mathfrak A=1+\sup_{s,z}\frac{e_s\Lambda_s(D^\circ_k\le z)}{w(z+1)},\qquad
 \mathfrak A_*=1+\sup_{s,z,x}
    \frac{e_s\Lambda_s(\mathbf1_{\{D^\circ_k\le z\}}\Phi(B_x^*(t)))}{w(z+1)} .
$$
Aquí $z\ge0$, $x$ se elige a cada $k,u$ por el futuro con $|x-k|\le L_1$ y $\Phi(y)=\exp(y/\log^{20}(C_*+y))$ como en 086. La región tiene volumen polinómico, y los supremos son finitos a $S$ fijo por el truncamiento. Para $s\ge S^{1/2}/2$ los cocientes son $o(1)$ incluso con el coste $\Phi(L_0)$.

Para $s\le S^{1/2}/2$, $1\le L\le L_0/2$, si $E$ tiene probabilidad condicional $\le\delta$ dados el futuro y el perfil hasta $t-L$ con sus relojes, entonces
$$
 e_s\Lambda_s(D^\circ_k\le z,E)
   \le C\mathfrak A_* w(z+1)w(CL)\sqrt\delta+S^C e^{-c L_0}.        \tag{BR10}
$$
En efecto se quitan listas hacia $k$ de largo superior a $L_1$, la falta de accesos necesarios en $[k-L_1,k+L_1]$ al retroceder y $\mathcal B_k(t-L)>L_0$ por las cotas ordinarias. Si el largo máximo de las listas es $\le a'$ la ganancia de $h_k$ es a lo sumo $C a'+B_k^*(t-L)$. Por monotonía de todas las alturas el déficit con el perfil de $t-L$ y los precios de $t$ es $\le z+C a'+B_k^*(t-L)$ en la condición de la izquierda. Esta última cota y el indicador $J_k$ usan únicamente los datos condicionantes. El par de datos al suprimir $[t-L,t]$ queda con la ley del corte $u-(s+L)$ de $\Lambda_{s+L}$. No se mueve la región de conteo en $u,k$, ni tampoco las listas terminales en el espacio. Se tiene $e_s/e_{s+L}\le2$ para $S$ grande. Separando $B_k^*(t-L)$ en intervalos de largo uno, el coste del perfil anterior, con el descuento, es a lo sumo
$$
 2\mathfrak A_* \sum_{m\ge0}\frac{w(z+C a'+m+2)}{\Phi(m)}
                 \le C\mathfrak A_* w(z+1)w(C a').
$$
Se toma $a'=\lceil C'L\rceil$ y luego sus dobles sucesivos, pidiendo en esos dobles largo mayor que $a'/2$. Al imponer $E$, la primera clase cuesta $\sqrt\delta$ y las siguientes $\le C\sqrt\delta e^{-c a'}$ por el mínimo y el cono. Esto demuestra (BR10), también para el déficit trasladado, cuya referencia sigue siendo $h_k$.

Para $d\le L_0/4$, $0\le y\le L_0$, el mismo argumento con los testigos de §7.1 prueba
$$
 \begin{aligned}
 e_s\Lambda_s(D^\circ_k\le z,\ B_x^*(t-d)>y)
 &\le C\mathfrak A_* w(z+1)w(C(1+d))e^{-c y}\\
 &\qquad+ S^C \exp(-c L_0/(\log S)^{16}).                          \tag{BR11}
 \end{aligned}
$$
En efecto, los testigos con duración mayor que $L_0/4$ tienen ese coste aditivo, con ajuste de constantes. A los otros se aplica (BR10) con duración $d$ más la del testigo, ampliando a uno si hiciera falta. Son pruebas independientes de los datos condicionantes para $x$ elegido por el futuro. Su número es polinómico, incluso si se incluyen los $m$, signos, los pasos intermedios y los gradientes de cada suma. Para los términos principales se suma como en (582), absorbiendo $w(Cs_j)$ y los polinomios en la mitad del exponente de la raíz de (BR9) y reteniendo $e^{-c y}$. Para $y$ acotado se usa directamente $\mathfrak A$. El error aditivo sigue siendo $o(1)$ al multiplicarlo por $\Phi(L_0)$ puesto que $20>16$. Tomando $d=0$ e integrando la cola contra $\Phi'(y)$ desde una constante grande, se obtiene $\mathfrak A_*\le C\mathfrak A+\mathfrak A_*/2$ por (BR11) y la cota directa a $s$ grande. De aquí en adelante en ambas cotas se usa $C\mathfrak A$.


### 7.3. Cierre para las dos referencias

Primero tomamos $D^\circ=D$. Para $z\ge(\log S)^{3/2}$ el volumen es $o(w(z+1))$ cuando $S\to\infty$. Para el resto se aplica la activación de 086 v1 §§10–12 con $d'=1$, peso unitario y
$$
   h=h_0+z+1,\quad b_h=(\log h)^{-102},\quad L=h^{11/10},
   \quad \mathcal R=\lceil e^{\sqrt h}\rceil .
$$
Indicamos todos los cambios que afectan a las cotas de ese argumento.

* Con $h_0$ fijo y $S$ suficientemente grande según $h_0$, $\mathcal R=S^{o(1)}$, $2\mathcal R\le L_0/4$ y los retrocesos de (585)–(592) y los radios de las comparaciones con los orígenes de las listas del último tramo y de los $m$ bloques caben en las ventanas de (BR10) y (BR11). El tramo de búsqueda completo tiene edad inferior a la disponible en todo corte. Se omite así el borde de edad corta. La falta de alturas locales en las comparaciones de (590) se quita a coste $S^C e^{-cS}$ usando los sitios deterministas de la ventana.
* Se aplican (BR10) y (BR11) a los mismos fallos de (585)–(592) en la medida descontada. El error aditivo total, incluso con los factores polinómicos en $\mathcal R$ de las uniones, es $o(e^{-c h})$, uniformemente en el rango de $z$. La unión entre todas las sucesiones de extremos de los $m$ bloques se efectúa **primero en la probabilidad ordinaria** como en (586). Para cada una de las dos pruebas que requieren esa unión se aplica (BR10) una vez al fallo ya reunido. Al aplicar (BR11) a (590) sólo se necesitan destinos a distancia $O(h)$ de $k$ y controles del perfil sobre desplazamientos $O(\mathcal R)$.
* El redibujo, el incremento simultáneo en $k,j$, la conversión (596) y la exclusión de dos bloques disjuntos sólo comparan máximos desde una misma entrada. Se conservan prefijos y sufijos viejos en los mismos sitios de acceso, incluso con entrada que vale $-\infty$ fuera de su soporte. El nivel de (577) se elige entero porque los precios terminales son enteros. En dicho nivel hay a lo sumo una arista por el orden de clases de §7. Las clases se conservan al seguir una continuación ganadora del lado elegido y los máximos recortados son no decrecientes, incluyendo los instantes en que una clase se hace accesible por primera vez.
* Para cada $s$ fijo se usa **una** realización ordinaria en $[a,b-s]$ al sumar sobre los cortes de la imagen. Tiene dos lecturas terminales fijas y se cuentan los niveles de (597) en la banda de su diferencia. En el conteo sólo entran realizaciones con ambas lecturas finitas. La integral sobre $t=u-s$ se acota por la de toda la losa de duración $4S-s$ para las ventanas disponibles. El descuento es constante en todos esos cortes y $\le1$. Por ello el conteo del §12 no incurre en un coste proporcional al número de ventanas o al tamaño de las listas.

Resulta, para $s\le S^{1/2}/2$, la versión de (598)
$$
 e_s\Lambda_s(D_k\le z)
   \le C(1+\mathcal R)^C e^{1.2 b_h h+C\sqrt{L+2a_1h}}
          + C'\mathfrak A w(z+1)e^{-c h}
$$
con los parámetros del bloque de 086. Se fija $h_0$ para absorber el segundo sumando en el supremo. El primer sumando dividido por $w(z+1)$ es acotado para ese $h_0$ como en (598). Las acotaciones por volumen para $S$ en un intervalo inicial finito se permiten con la constante final. Se obtiene $\mathfrak A\le C$.

Para $D^\circ=D'$ se usan (BR10)–(BR11) con su propia constante $\mathfrak A$ y la transmisión de 085 v1 §5. Fijamos $L$ grande constante. Dado el perfil a $t-L$ y el futuro de $t$, el menor ganador $i$ del déficit ordinario con esos datos existe si $h_k(t-L)$ es finita y $J_k$ vale. Si $i>k$ se pide una marca en $i+1$ en el intervalo retirado. El fallo cuesta $e^{-L}$ condicionalmente. Si se logra la transmisión o si $i\le k$, su oferta está dominada por la del déficit trasladado actual antes de restar la referencia. Fuera de una lista demasiado larga hacia $k$ y de $\mathcal B_k(t-L)>L$ la referencia creció a lo sumo $CL$. Para $S$ grande los fallos tienen coste descontado total
$$
       C\mathfrak A\,w(z+1)w(CL)e^{-cL}
                     + S^C e^{-c L_0/(\log S)^{16}}.
$$
En éxito el coste del déficit ordinario en $\Lambda_{s+L}$ es $\le C_L w(z+1)$ con el descuento de $s$, usando la cota recién cerrada. Se absorbe el coeficiente de $\mathfrak A$ eligiendo $L$ fijo grande. Esto concluye la primera línea de (BR8). Para la segunda, en la clase $m\le V_k<m+1$ para $m$ grande se cumple $B_k^*(t)\ge c m$ cuando $V_k\le S^{1/20}$ y las alturas de la ventana de $\mathcal B_k$ son finitas. En efecto una de las dos puntas del gradiente grande está a distancia de altura al menos $(m-1)/2$ de $h_k$. La falta de alturas se cobra por el coste ordinario incluso con $V_k^2\le S^{1/10}$. Se suma (BR11) a $s=d=0$ con $z=C_1(m+1)$ y el factor $(m+1)^2$. La serie principal converge y el error aditivo soporta todos esos factores polinómicos.

Por independencia a corte fijo (BR8) también vale si antes de formar $D^\circ,V$ se reemplaza el perfil $h_i$ por $h_{i-1}$, dejando las listas futuras sin cambio. Basta realizar el perfil trasladado con traslación de la entrada en una columna y de los relojes del pasado hasta el corte, y luego aplicar la estimación integral a esa nueva entrada determinista. En particular no se necesita que esos perfiles trasladados y el futuro sin traslado formen una misma evolución simultáneamente en todos los cortes.


## 8. La masa al revelar el exterior de un recinto finito

Los registros y las pruebas de hija son los de *revisiones/barreras_contacto.md*, borrador del 15 de diciembre, «Lecturas suficientes», «Celdas y datos» y «Losa media y pruebas de hija». Damos la convención exacta que usamos y la prueba de la cota de masa por completaciones ordinarias. Sólo se precisa aquí (T) y sus enlaces de ese borrador, deducibles también de 091. No se presupone la frecuencia de salidas hasta §9.

### 8.1. Variante de cobro y recorte local

A cada corte de ensayo ponemos $H_i=h_i(u)$, $F_1=F,F_2=G$, $P_i^1=P_i,P_i^2=Q_i$. En (554) usamos $h_i=H_{i+b}$, donde $b=-1$ para $e>f$ y $b=0$ para $f\ge e$. Esta versión de la densidad se denota por $\widetilde\Gamma$. Se la usa para que las cuatro inserciones de 085 v1 §2 se paguen en la evolución ordinaria de $H$. El valor de $b$ queda fijado exclusivamente por $z$ y el futuro del corte. Por estacionariedad espacial de los gradientes, independencia del futuro e invariancia de (554) al cambiar el ancla, a cada $u,z,k$ la esperanza es idéntica a la de $\Gamma_k$. Se conservan (BR1)–(BR3), incluso para toda función determinista acotada de $u,z,k$ en los lados de las medidas. No se hace esta sustitución una vez impuestas condiciones en el pasado.

Escribimos $L=(\log n)^3$, $a=z-X$ y
$$
      A^e_{i,m}=H_{i+m}+P^e_i-F_e,\qquad |m|\le4 .
$$
Mantenemos la densidad exacta de cobro sólo bajo los filtros
$$
 \begin{gathered}
 |a|\le L,\quad A^1_{k,0},A^2_{j,0}\ge-L,\qquad
 H_i\ \text{finita en}\ [k-4,k+4],\\
 1+\max_{i=k-3,\ldots,k+4}|H_i-H_{i-1}|\le L .
 \end{gathered}
$$
La denotamos $\Gamma^\flat_k$ y su integral en $a$ es $H^\flat_k$. El recorte por abajo de todos los $A$ en $-10L$ conserva el dato. En efecto, se detecta el filtro de gradientes con $A^1_{k,m}$ ya que, de pasar el filtro, esos nueve registros valen al menos $-5L$. La clase en $k,j$ se reconoce con los valores de $m=0$, comparando $A^1$ con $A^2-a$. Para la comparación de $e,f$ se usan $A^1_{k,0}$ y $A^2_{j,-1}-a$, con una misma altura. En cada oferta de (554) se sustituye $h_{i+t}+p_i-F$ por $A^1_{i,b+t}$ y $h_{i+t}+q_i-F$ por $A^2_{i,b+t}-a$. Las clases se extienden por orden a $i\le k$ e $i\ge j$ respectivamente. Cada término local que importa supera $-7L$ y en un máximo que omite una fila queda todavía una oferta central superior a ese nivel. Por ello una oferta borrada no altera el resultado, tampoco cuando no había acceso. Se tiene $H^\flat_k\le C L^2$. En $\Pi_k$ basta el mismo registro recortado sin filtros, pues los máximos después de insertar tienen valor relativo no negativo y se ensayan las opciones $(i,i)$ de espera o $(l+m,l)$ con $|m|\le1$ de uso de la marca $l=k$ o $j$, más el premio $\mathbf1_{\{m=0\}}$ en este último caso. Elegir el predecesor mínimo de la menor fila ganadora da las dos caras de cada ruta mínima.

La pérdida de masa por los filtros en el volumen de §3 es menor que toda potencia de $n^{-1}$. A corte fijo, el máximo $V$ de los gradientes en las filas viables y sus vecinas hasta distancia siete, más dos, satisface $\mathbb P(V>v)\le C n^C e^{-cv}$ por el mismo argumento de §3. Si $V\le\log^2 n$, (555) y la comparación de $R$ con $\max(F,G-z)$ a coste $V$ aseguran los filtros en cualquier cobro. Si $V$ es mayor, la integración de (555) por interfaz cuesta $\le C V^2$, y se suma en el volumen polinómico. También valen (BR4) y (BR7) con $H^\flat$ o la integral de $\widetilde\Gamma$ en vez de $H$. En efecto, para $V\le h/C$ las ofertas de ambas versiones están a distancia $\le h/C$ de las ordinarias y el argumento desde §4 sólo usa la cota de densidad y los déficits ordinarios.

### 8.2. Datos crecientes y masa

Sea $N=\lfloor\log_2 n\rfloor$. Usamos un intervalo de índices consecutivos $I=[j_-,j_+]\cap\mathbb Z$ con $|I|\asymp N$, por ejemplo de $\lfloor N/4\rfloor$ a $\lfloor N/3\rfloor$. Se puede recortar por una proporción fija. Más generalmente basta $j_-\asymp N$, $2^{j_+}\le n^{1/2-\epsilon}$ y $2^{j_+-j_-}=o(R_{2^{j_-}})$ para algún $\epsilon>0$. Se redondea $c=v'(r)$ al múltiplo más próximo $c_*$ de $2^{-j_-}$. En $(t,i-c_*t)$ se toman las particiones diádicas comunes de pasos $S=2^j$ y $d_j=2^{\lfloor\log_2 R_S\rfloor}$. A cada celda $C$ de centro $(t_C,x_C)$ le asociamos las coordenadas $s=(t-t_C)/S$, $x=(i-c_*t-x_C)/R_S$ y el recinto $U_C=\{|s|\le2,\ |x|\le W\}$ para $W$ fijo suficientemente grande. Las celdas son semicerradas, con regla fija en los bordes. Los recintos están anidados aumentando $W$ si hace falta por la cota $R_{2S}/R_S\ge1+d$ del apartado «Celdas y datos». Alternativamente se conservan sólo índices múltiplos de un entero fijo que dé $R_{2^dS}/R_S>2$ por (624). Los recintos de escala menor dentro de una madre se traducen entre madres al mismo índice mediante traslaciones de filas enteras pues $c_* S$ es entero.

Sea $\mathcal V$ la unión de las celdas de índice $j_+$ enteras en el volumen de §3. La masa que se pierde al descartar las parciales es $\le Cn^{-4}$ por las mismas cotas, ampliando el borde reciente a $2n^{2/3}$, reduciendo el lejano a $n^{D_0}/2$ y el espacial a $n^{D_0+2}/2$. Consideramos la medida marcada
$$
       d\nu=(H^\flat_k(u)+\Pi_k(u))\,du\,d\mathbb P
                     \quad\text{sumada en } (k,u)\in\mathcal V ,
 \qquad Z=\frac{\Pi_k(u)}{H^\flat_k(u)+\Pi_k(u)} .                    \tag{BR12}
$$
Se toma cero en denominador nulo. Su masa es $1+M+O(n^{-4})\asymp1$. Denotamos su normalización por $\mathbb P_*$. La información $\mathcal O_C$ en la ley ordinaria consiste en el exterior del recinto y la entrada de equilibrio antes de todos los tiempos considerados, independiente de los relojes posteriores. No se revela la evolución interior ni ningún perfil posterior que dependa de ella. Definimos
$$
    m_C=\mathbb E\left[\left.\int_C(H^\flat+\Pi)\right|\mathcal O_C\right],
    \quad p_C=\mathbb E\left[\left.\int_C\Pi\right|\mathcal O_C\right] .
$$
En esta notación $\int_C$ comprende la suma en aristas y la integral temporal. Por Mecke dentro de $U_C$, $p_C$ es exactamente la probabilidad ordinaria condicional de que la separación esté en $C$, luego $p_C\le1$. La separación se indexa por la arista después de la marca y no por la columna actualizada, siempre dentro del recinto para los ensayos de $C$.

En $\mathbb P_*$ la información $\mathcal G_j$ es la celda $C$ del par marcado y $\mathcal O_C$. Crece al descender de índice. Se tiene $\mathbb E_*[Z\mid\mathcal G_j]=p_C/m_C$. La transición a una subcelda $D$ de cualquier índice menor y a sus nuevos datos pondera con $m_D/m_C$ la ley ordinaria al revelar $U_C\setminus U_D$, y suma sobre $D\subset C$. Todo esto se deduce por desintegración de (BR12) en cada celda determinista. Los datos de masa nula no se visitan. En particular la comparación entre pesos se hará en estos datos sin condicionar en la posición de una separación.


### 8.3. Completación y frecuencia sin revelar la segunda muestra

Para cada celda determinista agregamos, en un producto independiente de todo lo anterior, un Poisson de tasa uno por fila. La losa auxiliar de $C$ coincide con los relojes reales dentro de $U_C$ y usa los adicionales de $C$ fuera de ese recinto. Bajo la ley ordinaria, condicionalmente en $\mathcal O_C$, **la losa auxiliar entera tiene ley ordinaria**, tanto en los tiempos de la celda como en toda la región $|s|\le2$. Los auxiliares no pertenecen a las $\mathcal G_j$. Se mantiene su ley producto al normalizar (BR12).

Para el argumento de masa basta el siguiente control grueso en $|s|\le2$, en coordenadas de la celda, con $U=(Q+r(y-x)-t v(r))/B_S$ para una ruta de premio físico $Q$ de la fila $x$ a la fila $y$ en duración $t$, y $D$ su oscilación transversal en unidades de $R_S$. Para evitar conflicto, escribimos $x_0$ para una punta en coordenadas de la celda.
$$
 U+k_0D\le V_0(1+|x_0|)^\xi,\qquad 0<\xi<\theta/8.                 \tag{BR13}
$$
Se exige para todos los subintervalos, con la misma cota para $-U$ sobre un enlace hacia cada punta final prescrita y desde cada punta inicial prescrita. Basta que haya tales enlaces en el campo real. Una ruta con un único salto artificial de hasta cuatro filas obedece también la cota superior, con cambios fijos de constante. Los dos trozos se cobran usando cada extremo exterior, se absorbe $C(1+|x_0|+D)^\xi$ en la mitad de $k_0D$ más $C'(1+|x_0|)^\xi$, y se añade $O(1/B_S)$ por la corrección afín y $O(1/R_S)$ por la oscilación omitida.

Para cualesquiera $\eta>0$ y $A_0$ fijo, eligiendo $V_0$ suficientemente grande, en $\mathbb P_*$ salvo coste $\le C n^{-A_0}$ ocurren (BR13) y los enlaces **tanto en el campo real como en la losa auxiliar de cada celda visitada**, excepto en $\le\eta |I|$ índices. La constante no depende de $W$. El argumento es el siguiente.

Fijemos $k,u$ deterministas antes de aplicar la densidad marcada. La lista $C_j$ de celdas está determinada. Partimos el tiempo en $[u-1,u+1]$ y los anillos $2^{l-1}<|t-u|\le2^l$, $l\ge1$, con las dos componentes por separado. Escribimos $l=0$ para la primera pieza. Para $l\le j+2$ probamos (T) y sus enlaces en cada pieza a escala $2^l$, centrando la característica en $(k,u)$ y usando el campo real y el auxiliar de $C_j$. Se puede extender este último a todo el tiempo con su mismo Poisson adicional fuera de $U_{C_j}$. El redondeo de la característica cambia las constantes uniformemente porque $|c_*-c|2^l/R_{2^l}\le C$ para esas escalas. A cada $l,j$ se exige que la constante de la prueba no exceda
$$
                         L_2\,2^{\epsilon (j+2-l)}
$$
con $\epsilon>0$ suficientemente pequeña y $L_2$ grande fijo.

Sea $Y_l$ el máximo de $1+j+2-l$ sobre los ensayos fallidos de ese $l$, cero si no hay ninguno. El número de índices $j$ afectados por cualquier fallo está acotado por $\sum_l Y_l$. Las $Y_l$ son independientes, pues el campo real y todos los adicionales se consultan en franjas de tiempo disjuntas, con recintos fijados antes. No se requiere independencia entre los distintos $j$ para un mismo $l$. Por unión y las normas de todo orden de (T),
$$
      \mathbb P\{Y_l\ge m\}\le C_p L_2^{-p}2^{-\epsilon p(m-1)}
               \qquad(m\ge1).
$$
Para cada $\lambda$ fijo se toma $p$ grande y luego $L_2$ de modo que $\log\mathbb E e^{\lambda Y_l}$ sea tan pequeño como se quiera. Como el número de anillos es $O(|I|)$, Chernoff con $\lambda$ suficientemente grande permite cualquier potencia $n^{-A}$ para el fallo de la frecuencia. Se integra después en $k,u$ sobre el volumen polinómico de (BR12), con densidad $\le C(1+L^2)$, sin tomar un supremo sobre centros de tiempo continuo.

Verifiquemos (BR13) a un índice que pasa los ensayos. Cada ruta en un subintervalo se divide en a lo sumo dos piezas por $l$. Las referencias espaciales en la prueba del anillo valen a lo sumo $C (R_S/R_{2^l})(1+|x_0|+D)$, con ajuste fijo si $l>j$. Al convertir (T) a unidades de la celda, la suma de errores de esas piezas está acotada por
$$
  C L_2 (1+|x_0|+D)^\xi
          \sum_{l\le j+2}2^{-(j+2-l)(\theta-2\Theta\xi-\epsilon)} .
$$
Aquí se usan (624) de 089 y $\Delta\le3$ en cada pieza. El descuento por cada oscilación en las unidades de la celda se multiplica al menos por una constante, ya que $(B_{2^l}/B_S)(R_S/R_{2^l})=B_S/B_{2^l}\ge c$. Las oscilaciones de las piezas suman al menos $D$. Al tomar $\epsilon<\theta-2\Theta\xi$ se suman los errores y se absorbe la dependencia en $D$ a cambio de reducir el descuento. Para un enlace se concatenan los enlaces de las piezas en el sentido requerido. Las mismas cuentas se aplican con $-U$ y la oscilación de la ruta concatenada. Este paso no presupone que los relojes de la franja entre dos radios de empalme sean simultáneamente los del campo real y los de una copia independiente.


### 8.4. Cota condicional sobre la parte controlada

Supongamos la condición exterior sobre los datos de entrada y salida en $s=-2,2$ de «Celdas y datos». Al centrar por la característica y restar cada ancla, son finitos en los anclajes y
$$
                   |f(x)|,\ P(x),\ Q(x)\le D_0'(1+|x|)^{3/4}.
$$
Aquí $P,Q$ son los precios de salida en el corte superior y sólo se exige la cota superior. En concreto se suma $r i$ a cada altura inferior y se resta $r i$ a cada precio superior antes de anclar y dividir por $B_S$. Así todo premio de una ruta que conecta los cortes se evalúa como $f+U+P$ o $f+U+Q$, con constantes comunes por familia. Denotemos por $\mathcal T_C$ el evento (BR13), incluidos los enlaces, en el campo real y en el auxiliar. Para $W$ suficientemente grande según $D_0',V_0$, uniformemente en el exterior que cumple la condición,
$$
  \mathbb E\left[\left.\int_C(H^\flat+\Pi)\mathbf1_{\mathcal T_C}
              \right|\mathcal O_C\right]\le C(D_0',V_0).
                                                                     \tag{BR14}
$$
Se integra también en los auxiliares. Para $\Pi$ basta $p_C\le1$.

Fijemos los dos campos en $\mathcal T_C$. Cerca de cada sitio ensayado, incluyendo los de distancia física $\le6$, las alturas centradas desde el corte inferior tienen módulo $\le C$. El piso se obtiene por el enlace hacia el sitio. Usando también el techo sobre ese enlace, su oscilación es acotada, y se tiene el piso de $f$ en el origen. Para cualquier recorrido hasta allí de oscilación $D$ el techo es $C(1+D)^{3/4}+C(1+D)^\xi-k_0D$. En particular todos los óptimos se mantienen en un compacto. Para cada lectura completa el enlace hasta su ancla superior da igualmente un piso $-C$. Si $H^\flat_k>0$ las ofertas a través de $k$ a la primera lectura y de $j=k+1$ a la segunda pierden a lo sumo $L/B_S=o(1)$ por los filtros. Sus dos continuaciones óptimas valen entonces al menos $-C'$ en las coordenadas compensadas y quedan en un compacto por el techo anterior con el precio superior en lugar de $f$. Las dos continuaciones cruzadas, desde $k$ al segundo precio y desde $j$ al primero, tienen en todo caso techo constante.

Fijamos $D_1$ conteniendo estos compactos y los anclajes y restringimos el perfil y los precios de ambos cortes a radio $D_1$. Se usan **los datos físicos**, antes del centrado, para aplicar (BR8). Las listas de precios conservan el orden a todo nivel por provenir de grupos separados. Se calculan ahora todas las ofertas con estos datos restringidos en la losa auxiliar. Un recorrido entre los dos compactos, o entre uno de ellos y un vecino del ensayo, que salga de $U_C$ tiene oscilación al menos $W-D_1-O(1)$, por lo que aun con un salto artificial y los datos de borde su premio compensado es $\le-cW$ para $W$ grande. Esto aplica (BR13) al campo auxiliar **completo**.

En consecuencia, al contribuir $H^\flat_k$ las alturas locales y los premios $P_k,Q_j$ se preservan exactamente. Los testigos viejos están dentro del recinto y toda opción nueva que lo abandone cuesta más que el margen fijado. En el cruce $P_j+Q_k$ las dos ofertas auxiliares son viejas o al menos una queda por debajo de $-cW$ en su propio centrado, con la otra acotada superiormente. Como al sumar los dos centrados son los mismos en ambas diagonales, persiste $J_k$. Para cada orientación de cobro, el déficit $D'_k$ en el perfil $g_i=H_{i+b}$ no aumenta. En efecto cada opción de su máximo corresponde a una ruta desde los datos inferiores con un salto artificial de $\iota_k(i)+b$ a $i$ de módulo a lo sumo uno, y con destino en una de las dos familias. El valor de referencia es la altura $g_k$ más el premio $P_k$ o $Q_j$ de la misma familia. Sus valores compensados, incluyendo la corrección afín del posible salto, tienen piso constante. Si la opción no abandona el recinto, estaba ya disponible en la muestra real. Si sale, queda por debajo de la referencia.

Sea $V_k^b$ uno más el máximo de los módulos de los gradientes de $g$ en $[k-3,k+3]$. La segunda cota de (BR8) vale con este radio, pues en el último paso de §7.3 se puede tomar cualquier ventana fija de referencia y pedir sólo sus alturas finitas. Los filtros de §8.1 implican $V_k^b\le L\le S^{1/20}$. Por (555) y 085 §6, en el ambiente original, al contribuir a esa orientación se tiene $D'_k(g)\le C V_k^b$, y la longitud admisible de precios y la densidad puntual son ambas $\le C V_k^b$. Lo recién probado da en la losa auxiliar la dominación
$$
 \mathbf1_{\mathcal T_C} H^\flat_k
    \le C\sum_{b=-1,0} (V_k^b)^2
       \mathbf1_{\{J_k,\ D'_k(g)\le C V_k^b,\ V_k^b\le S^{1/20}\}}
                         \quad\text{con datos restringidos}.
$$
Se incluyen las alturas locales finitas en el lado derecho. Se olvida allí $\mathcal T_C$ y se integra todo en el relleno y la completación ordinarios. (BR8) y su observación final se aplican porque los tres datos de borde restringidos son deterministas una vez dado $\mathcal O_C$. Esto demuestra (BR14).


### 8.5. Excepciones de masa alta

Para todo $\gamma,\delta>0$, $p<\infty$ y $D_0'$ fijo se elige $W$ suficientemente grande según estos parámetros y se tiene
$$
 \mathbb P_*\left\{
 \#\{j\in I:\ \mathcal O_C\text{ cumple la condición de §8.4},
                  \ m_C>N^\gamma\}>\delta |I|\right\}
                        \le C_p N^{-p}.                              \tag{BR15}
$$
Aquí $C=C_j(k,u)$. No hace falta para (BR15) que los exteriores admisibles sean frecuentes. Se conservan los parámetros de la prueba al aumentar $W$.

En efecto, llamemos alto un índice de la cuenta. Por (BR14), en un índice alto $\mathbb P_*(\mathcal T_C\mid\mathcal G_j)\le C N^{-\gamma}$. Sean $b=\lceil2\eta|I|\rceil$, $E_l$ el suceso de que hay al menos $lb$ altos y $E_0$ el universo. Para cada $l$ recorremos los altos de rangos $lb+1,\ldots,(l+1)b$ en el orden de revelación de índices decrecientes. Conocer que se ensaya uno de esos rangos es información de $\mathcal G_j$. Por la torre la media del número de ellos que cumplen $\mathcal T_C$ es $\le C b N^{-\gamma}\mathbb P_*(E_l)$, sumando sólo los rangos ensayados. En $E_{l+1}$ salvo la excepción de §8.3, cumplen $\mathcal T_C$ al menos $b/2$ de ellos. Así
$$
     \mathbb P_*(E_{l+1})
          \le 2C N^{-\gamma}\mathbb P_*(E_l)+C n^{-2}.
$$
Se toma primero un entero $m>p/\gamma$, luego $\eta$ tan pequeña que $mb\le\delta |I|$ para $n$ grande, y después los parámetros de §8.3 y §8.4. La iteración $m$ veces prueba (BR15). La información completa de $\mathcal T_C$ no se revela al recorrer los rangos. En particular no hay una hipótesis de independencia condicional de los buenos rellenos al descender por las escalas.


## 9. Comparación entre pares de listas y factorización del precio

Se precisa el siguiente insumo de **frecuencia exterior y empalme**, que se deja separado del argumento de masa. Enunciamos el resultado que basta, para aislar su dependencia exacta en los datos físicos y en el ancho del recinto.

* Para un precio común $r$ en el compacto y listas como en §1, se dispone de una prueba de exterior admisible en cada índice de §8.2, que implica la condición de §8.4. Los parámetros de esa condición se fijan antes de escoger el ancho final $W$ de §8.5, pudiendo aumentar el ancho, y los demás parámetros del empalme se fijan independientemente de $n$.
* En la ley marcada de ambas listas la fracción de índices que no la pasan es $\le1/10$ salvo probabilidad $\le C_p N^{-p}$ para cada $p$ deseado. Basta una prueba ordinaria con fallo $O(n^{-\kappa})$ para todos los puntos dentro de distancia temporal y espacial $O_\tau(\log n)$ de la separación efectiva. En ese caso se usa (BR7) para $H^\flat$ y Mecke para $\Pi$, escogiendo $\tau C_0<\kappa/2$. El cambio de relojes está dentro de cada $U_C$ consultado y no afecta al exterior admisible. También basta esta frecuencia para una sublista regular de $\asymp N$ índices.
* Dados dos exteriores admisibles a un mismo índice, de dos experimentos con **el mismo precio y eventualmente distintas listas**, se acoplan los rellenos ordinarios de modo que con probabilidad $\ge p_*>0$ sus separaciones efectivas coinciden por traslación en la madre, y para la hija común que las contiene vale la conclusión de «Resultado» de *revisiones/barreras_contacto.md* con saltos artificiales de hasta cuatro filas. Concretamente, al sustituir el recinto de la hija por un mismo relleno, los dos ensayos de regularidad de la hija son comunes y, en su éxito, los registros de §8.1 recortados sólo inferiormente coinciden en toda la hija. Es suficiente para una razón $q=2^{-l}$, $l=\lceil N^{1/3}\rceil$, tomando el siguiente múltiplo fijo en su caso. No se atribuye a priori ninguna probabilidad a los ensayos en la hija seleccionada.

La fracción $1/10$ puede cambiarse por cualquier constante estrictamente menor que $1/2$, ajustando la de masas altas en (BR15). Las listas se comparan siempre en un parámetro común $n$ también para el recorte $L$. Empleamos (654)–(655) de 091 v1 §§1–2 para las pruebas ordinarias.

### 9.1. Ensayos de hija en la medida marcada

Para cada madre $C$ de índice $j$ con $j-l\in I$ y cada hija $D$ de índice $j-l$ ensayamos los relojes de fondo de la losa temporal de $U_D$, en coordenadas de la madre. El éxito pide $U\le q^{\theta/4}-k_2 q^{-\theta}D_{\rm osc}$ en todos los tramos que permanecen en $|x|\le2$ y, hacia toda salida de $|x|\le1/2$, un enlace de la duración $4q$ en esas unidades que quede en $|x|\le2$, con $U\ge-q^{\theta/4}$ y $D_{\rm osc}\le q^{\theta/2}$. El fallo en la hija visitada se denota por $F_j$. Para $b_0>0$ fijo,
$$
              \mathbb P_*(F_j,\ m_C\ge b_0)\le C_{p,b_0}N^{-p}
                          \qquad\text{para todo }p>0.               \tag{BR16}
$$

Reforzamos los ensayos en una hija determinista dividiendo por diez las tres tolerancias positivas, requiriendo el techo en radio tres y los enlaces hacia radio uno en cada subintervalo, con los enlaces en radio dos. Por (655) su fallo cuesta $\le C_A q^A$ para cada $A$ en la ley ordinaria. Se toma $V\le q^{-\theta/4}$ y $k_2$ fijo pequeño. El error de premio es $O(q^{\theta/2})$, y aplicando el techo al propio enlace su oscilación es $O(q^{3\theta/2})$. Las pruebas reforzadas usan sólo relojes de $U_C$. Si se borra una marca los ensayos sin refuerzo siguen valiendo. El techo se conserva por inclusión de listas. Para un enlace que debe pasar por la fecha de la marca se elige primero el enlace hacia atrás hasta la cara posterior de esa fecha y luego otro hacia su origen desde la cara anterior, sin cobrar ni saltar en la marca. La oscilación del primero lleva su origen a radio menor que uno y al sumar se conservan las tolerancias. Se admiten las dos caras de las marcas en (655).

Por tanto al insertar una marca en el punto de ensayo, el suceso de la izquierda de (BR16) implica en la imagen ordinaria el fallo reforzado en alguna hija de una madre de masa $\ge b_0$. La masa condicional de la madre no cambia. Denotando esta unión de sucesos por $\mathcal E$, en la ley ordinaria se tiene
$$
   \mathbb P(\mathcal E)\le
       C_A q^{A-1-2\Theta}\sum_C \mathbb P(m_C\ge b_0)
             \le C_A q^{A-1-2\Theta}\nu(1)/b_0 .
$$
Aquí se usan el número de hijas, la independencia de las pruebas reforzadas del exterior de la madre y $\sum_C\mathbb E m_C=\nu(1)$ al índice fijado.

La parte $\Pi$ se paga con $\mathbb P(\mathcal E)$ por Mecke y unicidad de la separación. Para $H^\flat$, tomamos los cuatro cobros de 085 §§2–3 con el perfil ordinario $H$ y futuro $P,Q-z$. La orientación de §8.1 garantiza exactamente ese perfil en la inserción. Cada longitud cobrada es parte de un salto de un máximo no decreciente de clase. Por los filtros, incluso después de insertar se tiene $|z-X_{\rm nuevo}|\le CL$ y la longitud cobrada está en la banda de ancho $CL$ bajo la lectura terminal combinada $\max(F_{\rm nuevo},G_{\rm nuevo}-z)$. En efecto al insertar sólo crece una fila, en $\le1+L$, las dos ofertas centrales pierden a lo sumo $L$ y los extremos del intervalo cobrado son las ofertas centrales o sus variaciones locales de (554). Después de Mecke se conserva sólo $\mathcal E$, la banda del precio y el salto recortado del máximo correspondiente. En una única realización de todas las marcas, a $z$ fijo hay a lo sumo $C L$ de longitud de saltos así recortados por caso, pues la fila de inserción determina la arista y se suman saltos de un mismo máximo. El intervalo de precios cuesta $CL$. La parte de $H^\flat$ es por ello $\le C L^2\mathbb P(\mathcal E)$. La cota con $A>1+2\Theta$ prueba (BR16).


### 9.2. Acoplamiento con parada

Sea $g_j=\mathbb E_*[Z\mid\mathcal G_j]$. En una pareja de madres admisibles, el éxito del empalme ordinario da una medida de masa $\ge p_*$ sobre pares de datos hijos, guardando en cada caso la hija de la separación común y su exterior. Sus marginales están dominadas por $m_C$ veces su respectiva transición marcada. En efecto, para una hija determinista la ley del nuevo exterior y del suceso de que la separación cae en ella tiene peso $p_D$ en la revelación ordinaria de $U_C\setminus U_D$. Se tiene $p_D\le m_D$. La misma observación muestra $m_C\ge p_*$ en cada madre ensayada. Dividiendo la medida por $\max(m_1,m_2)$ obtenemos una porción de ambas transiciones verdaderas, de masa $\ge p_*/\max(m_1,m_2)$. Se completa el acoplamiento con el producto normalizado de los dos restos de igual masa, si son no nulos.

En esa porción se tiene
$$
 |g^{(1)}_{j-l}-g^{(2)}_{j-l}|
   \le \sum_{i=1,2}\mathbb P_{*,i}(F_j\mid\mathcal G_{j-l}^{(i)}).
$$
En efecto dado el par de datos hijos se integra un nuevo relleno ordinario común, en el cual los ensayos son comunes por el empalme. Sobre la parte de éxito coinciden las integrales sin normalizar de $H^\flat+\Pi$ y de $\Pi$ en las dos hijas, por la lectura en los $A$ y el cambio a la abscisa $a$ que no altera la integral. Si la parte común tiene masa positiva, los dos cocientes en ella son iguales, y el coste de los fallos es la suma de sus propias masas relativas. Si tiene masa cero, la desigualdad también vale. No se impone en el nuevo relleno que la separación permanezca en esa hija.

Partimos de dos datos independientes al índice superior $j_+$. Cuando hay margen de $l$ índices, ambos exteriores son admisibles y sus masas no exceden $N^{1/4}$, se ensaya la transición de $l$ índices y se detiene el proceso en el primer éxito de la porción común. En los otros pasos se baja un solo índice con transiciones independientes hasta agotar el margen. Se puede completar después hasta el índice inferior por transiciones verdaderas. Para cada marginal las esperanzas de funciones acotadas de su dato final condicionadas en el actual forman martingalas en esta historia conjunta hasta la parada. En cada paso el tamaño de la bajada se elige antes de ver la transición y ésta tiene la marginal requerida, sumando también en el indicador de éxito. El dato final determina todos los datos anteriores por anidamiento, incluidos los saltados. Al completar se conserva la ley de cada lista entera, por lo que la frecuencia y (BR15) controlan los índices inutilizables. La construcción sólo usa sorteos de Poisson y elecciones medibles del empalme en espacios de configuraciones numerables localmente finitas.

En ausencia de éxito y fuera de un coste $\le C_p N^{-p}$ por esas dos excepciones, se han realizado al menos $c N^{2/3}$ intentos. La probabilidad de alcanzar tantos intentos sin éxito es $\le\exp(-c' N^{5/12})$, por el minorante condicional $p_*N^{-1/4}$ en cada ensayo. No se condiciona para esa cuenta en la frecuencia de los datos futuros. El coste en éxito al detenerse se acota sumando la desigualdad de los dos cocientes sobre los índices posibles de bajada y sobre las leyes marginales completas, manteniendo la condición $m_C\ge p_*$ que es información del dato hijo. Por (BR16) el total es $\le C_p N^{-p}$ usando un orden mayor allí. La parada acotada y Jensen dan
$$
           \mathbb E|g^{(1)}_{j_+}-g^{(2)}_{j_+}|
                     \le C_p N^{-p} .                               \tag{BR17}
$$
Para $i=1,2$, $\mathbb E g^{(i)}_{j_+}=(1+M_i)^{-1}+O(n^{-4})$ por (BR12). Se sigue $|M_1-M_2|\le C_p N^{-p}$. Tomar dos copias de los mismos datos de grupos, con muestras independientes al comienzo, da $\mathbb E_*|g_{j_+}-(1+M)^{-1}|\le C_p N^{-p}$ por Jensen.

En particular las masas de las parejas de un solo sitio en $0$ y $m$, con premios cero, tienen límite $M_\infty(r)$ con error $\le C_p(\log m)^{-p}$. Se comparan primero $m,2m$ en el parámetro común $n=m$ y se suman los errores de orden $p+2$ en las escalas diádicas. La comparación con una pareja de longitud diádica entre $m$ y $2m$ identifica el mismo límite. Toda pareja de grupos de §1 satisface por consiguiente
$$
            |M-M_\infty(r)|\le C_p(\log n)^{-p}.
$$
Se usa aquí la masa **sin** recorte del §1, de modo que los parámetros auxiliares de pruebas de diferente precisión pueden elegirse por separado.


### 9.3. La lectura terminal en la respuesta

Sea $\phi$ de norma uniforme y constante de Lipschitz $\le1$. Bajo $\mathbb P_*$ la función $\phi(X/\sqrt n)$ es, en primera norma y con error $O(n^{-\epsilon/2})$, función de $\mathcal G_{j_+}$. Para comprobarlo se quitan al calcular $X$ los relojes de **toda la recta** en la losa de la madre mayor. Se usa el perfil al comienzo de ella directamente en su corte superior y se conservan los relojes posteriores. Ésta es una operación medible por el dato exterior. Sobre todas las celdas candidatas se pueden restringir los orígenes de los conos del tramo final a una caja polinómica por (562) salvo probabilidad menor que cualquier potencia inversa. En esos sitios la ganancia de altura durante la losa es a lo sumo $C2^{j_+}$ salvo el mismo error. En efecto los largos de las listas se restringen a $C'2^{j_+}$ por el cono y las alturas a la entrada sobre ese radio tienen oscilación $\le C''2^{j_+}$ por (72) y unión en los sitios. Se usa $2^{j_+}\ge n^d$ con algún $d>0$. El coste de integrar las excepciones en (BR12) es polinómico por el recorte y el volumen, y la pérdida al alterar $X$ es $\le 2C2^{j_+}$ por contracción. Esto da la afirmación.

Por (BR17) y su consecuencia para la misma pareja, escribiendo $\Phi_0=\phi(X/\sqrt n)$,
$$
       \mathbb E_*[Z\Phi_0]
          =(1+M)^{-1}\mathbb E_*\Phi_0+O_p(N^{-p}).
$$
Por otra parte $\nu(Z\Phi_0)=\mathbb E\Phi_0+O(n^{-1/3})$. Para verlo se inserta la marca de $\Pi$ y se lee $\Phi_0$ en la imagen por la unicidad de la separación. En la parte de (BR4) la lectura cambia en $O(h/\sqrt n)$ y las excepciones de borde y de gradientes cuestan $O(n^{-4})$. Así al restar la parte $\Pi$ en (BR12), y recordando que $M$ es uniformemente acotado,
$$
     \int\mathbb E\sum_k H^\flat_k\phi(X/\sqrt n)\,du
                 =M_\infty(r)\mathbb E\phi(X/\sqrt n)+O_p(N^{-p}).
$$
En (BR2) usamos ahora la igualdad de esperanzas con $\widetilde\Gamma$ a $z$ determinista, quitamos las excepciones de volumen y recorte y **después** cambiamos $\phi((z+r)/\sqrt n)$ por $\phi(X/\sqrt n)$ usando (BR4). Con la notación $\chi(r)=2M_\infty(r)-r^2$, resulta para todo $p<\infty$
$$
 \left|
  \int_{\mathbb R}\phi(t/\sqrt n)\mathbb E[(Y-t)^+-(X-t)^+]\,dt
        -\frac{\chi(r)}2\,\mathbb E\phi(X/\sqrt n)
 \right|\le C_p(\log n)^{-p}.                                       \tag{BR18}
$$
La constante se multiplica por $\|\phi\|_\infty+\operatorname{Lip}(\phi)$ en general.

Para grupos de un sitio a distancia $m$ y sin premios, tomando $\phi=1$ y aplicando (BR2), cada incremento de la varianza estacionaria entre distancias $m$ y $m+1$ difiere de $\chi(r)$ en $\le C_p\log^{-p}(2+m)$. Se suma hasta $n$ y se obtiene
$$
   \left|n^{-1}\operatorname{Var}(h_n-h_0)-\chi(r)\right|
                        \le C_p(\log n)^{-p}.
$$
(559) y (606) dan $0<\chi_*\le\chi(r)\le\chi^*<\infty$ en el compacto. La función es continua, incluso con módulo $C_p(\log(2+1/|r-r'|))^{-p}$. Para $\delta=|r-r'|$ pequeña tomamos $n=\lfloor\delta^{-1}\rfloor$. Por acoplamiento ordenado la diferencia de los incrementos compensados a los dos precios, dividida por $\sqrt n$, tiene primera norma $\le2\delta\sqrt n$. Su cuarta norma es acotada por (559). La interpolación y Cauchy dan error $O(\delta^{1/6})$ en las varianzas normalizadas. Aplicar la tasa anterior en las dos pendientes concluye.


## 10. Reemplazo por incrementos gaussianos con premios enteros

Bajo los insumos de §9, para $A_0,p<\infty$, todo conjunto finito no vacío $D\subset[-n(\log n)^{A_0},n(\log n)^{A_0}]\cap\mathbb Z$ y cualesquiera precios reales deterministas $u_i$, vale
$$
 \left|
 \mathbb E\max_{i\in D}\{h_i-h_0+ri+u_i\}
    -\mathbb E\max_{i\in D}\{\sqrt{\chi(r)}\,\mathcal W(i)+u_i\}
 \right|\le C_{p,A_0}\sqrt n(\log n)^{-p}.                          \tag{BR19}
$$
Aquí $\mathcal W$ es un browniano bilateral estándar anclado en cero. La estimación admite precios aleatorios independientes de los dos perfiles, por condicionamiento, si son integrables los máximos. El hecho de necesitar precios **enteros** en la transferencia de §6 requiere cierto cuidado al abrir muchos intervalos. La solución siguiente mantiene la integralidad en todas las aplicaciones de (BR18).

### 10.1. Abrir un intervalo fijo

Fijemos una vez $d\in\mathbb N$ con $d\chi_*\ge1$. Hay una variable entera $J$ de soporte acotado uniformemente en $r\in K$ con
$$
                      \mathbb E J=-rd,\qquad
                      \operatorname{Var}J=d\chi(r).
$$
Para ello la ley en los dos enteros más próximos con esa media tiene varianza $\le1/4$, admitiendo un entero único para media entera. Otra ley con la misma media en dos enteros exteriores a distancia $L_0'$ de esos dos tiene varianza $\ge (L_0')^2$. Se elige $L_0'$ fijo grande y se mezclan las dos leyes.

Sea $0<\epsilon\le1$, $\rho$ la densidad normal centrada de desviación $\epsilon\sqrt n$, $Z_0$ una variable de esa ley y $K_0$ su redondeo aleatorio a entero entre piso y techo con media condicional $Z_0$. Para cada función $f$ afín en cada intervalo unitario con extremos enteros y de crecimiento a lo sumo lineal,
$$
                   \mathbb E f(K_0)=\mathbb E f(Z_0).
$$
Esto equivale a usar probabilidades $\int \rho(z)(1-|z-m|)^+ dz$ en $m\in\mathbb Z$. Todas las variables de suavizado y reemplazo se toman independientes del perfil y entre sí, salvo la pareja de redondeo.

Sean dos grupos con precios enteros y $G_a$ la lectura del derecho al mover todas sus filas $a$ sitios a la derecha sin modificar los premios, $a=0,\ldots,d$. El grupo izquierdo tiene lectura $F$ y todas las posiciones y separaciones cumplen §1. Entonces
$$
 \begin{aligned}
 &\left|\mathbb E\max(F,G_d-K_0)
             -\mathbb E\max(F,G_0+J-K_0)\right|\\
 &\hspace{25mm}\le
   \frac{C_p}{\epsilon^2\sqrt n}(\log n)^{-p}
                 +\frac{C\log n}{\epsilon^2 n}.                     \tag{BR20}
 \end{aligned}
$$
En efecto $X_a=G_a-F$ es entero. La diferencia de los máximos, como función del precio sustraído, es afín en cada intervalo unitario. La expectativa de esa diferencia es idéntica si se cambia $K_0$ por $Z_0$. Sea $\overline X_a=X_a+ra$ y
$$
             f(y)=\mathbb E(y-rd-Z_0)^+,\qquad f''(y)=\rho(y-rd).
$$
Se debe comparar $\mathbb E f(\overline X_d)$ con $\mathbb E f(\overline X_0+J+rd)$. Para cada $a<d$ la diferencia entre los valores esperados sucesivos de $f(\overline X_a)$ es la integral de (BR18) con $\phi(v)=\rho(\sqrt n\,v+ra-rd)$, por integración de las partes positivas. Las normas uniforme y Lipschitz de esta función cuestan juntas $\le C/(\epsilon^2\sqrt n)$. Se obtiene
$$
 \mathbb E[f(\overline X_{a+1})-f(\overline X_a)]
   =\frac{\chi(r)}2\mathbb E f''(\overline X_a)
            +O\left(\frac{C_p}{\epsilon^2\sqrt n}(\log n)^{-p}\right).
$$
Como $\|f'''\|_\infty\le C/(\epsilon^2 n)$ y $\mathbb E|\overline X_a-\overline X_0|\le C\log n$ por el máximo de los gradientes en las filas consultadas, al sumar se puede reemplazar cada $f''(\overline X_a)$ por $f''(\overline X_0)$ con el segundo error de (BR20). La expansión de Taylor en la variable independiente $J+rd$, centrada, de varianza $d\chi(r)$ y acotada, da exactamente el mismo término de orden dos y un error $\le C/(\epsilon^2 n)$. Se ha usado el redondeo una sola vez dentro de la comparación, sin pagarlo en la cota.


### 10.2. Colapso de intervalos

Primero se agrupan los sitios en celdas de longitud entera $b_n=\lceil n(\log n)^{-D_0''}\rceil$, tomando como representante de cada celda su extremo izquierdo y como precio el máximo de sus precios $u_i$. Los representantes pueden quedar una celda fuera de la ventana indicada, todavía en $[-n^2,n^2]$ para $n$ grande. Para cualquiera de los dos perfiles la pérdida media es a lo sumo
$$
        C_a\sqrt{b_n}\, (1+(\log n)^{A_0+D_0''})^{1/a}
$$
para cada $a\ge2$, por (559) o por el máximo browniano en un intervalo, y la cota de la norma $a$ del máximo por la suma de las potencias $a$. Elegimos $D_0''$ y luego $a$ para que el coste sea $\le C\sqrt n(\log n)^{-p}$. Quedan $m\le C (\log n)^{A_0+D_0''}$ representantes $x_1<\cdots<x_m$, con precios $u_i'$.

En el perfil físico se redondean una sola vez los $u_i'+r x_i$ a enteros $b_i$, con error total en el máximo $\le1$. En cada intervalo entre representantes se introduce un suavizado independiente $K_i$ con la ley de $K_0$ de §10.1, sustrayéndolo de todos los premios de la derecha de ese intervalo. El coste medio total es $\le C m(1+\epsilon\sqrt n)$. Se acorta ahora cada intervalo en pasos de $d$ hasta que quede de longitud entera $\lambda_i\in[\lceil n^{4/5}\rceil,\lceil n^{4/5}\rceil+d)$. Se mueven en cada paso los sitios del grupo de la derecha $d$ unidades hacia la izquierda y se añade a todos sus premios una copia nueva independiente de $J$. El paso de acortamiento es (BR20) leído de derecha larga a derecha corta. Para aplicar la estimación se condiciona en todos los demás suavizados y en todos los premios de reemplazo previos, dejando libre $K_i$. Siempre se conservan los premios enteros y la pertenencia de cada sitio a su lado de cada intervalo. El mismo suavizado se usa en todos los pasos de un intervalo porque sigue siendo independiente de los demás datos al evaluar cada diferencia de esperanzas.

Hay $\le C n(\log n)^{A_0}$ pasos en total. Por (BR20), usando allí el orden $p'$ que se desee, en la escala dividida por $\sqrt n$ el error total es
$$
       C_{p'}\epsilon^{-2}(\log n)^{A_0-p'}
           +C\epsilon^{-2} n^{-1/2}(\log n)^{A_0+1}.                \tag{BR21}
$$
Al acabar sea $x_i'$ la posición de cada representante. La suma de las medias de sus premios de reemplazo es $-r(x_i-x_i')$. Por tanto $b_i$ más esa media difiere en $\le1$ de $u_i'+r x_i'$. La fluctuación $h_{x_i'}-h_0+r x_i'$ se puede reemplazar por el mismo valor en $x_1'$ con coste $\le C\sqrt{m(n^{4/5}+d)}$ en primera norma por (559). El valor común tiene media cero. Quedan los $u_i'$, los suavizados y las sumas sucesivas de incrementos independientes $J+rd$ a través de los intervalos.

### 10.3. Cambio de ley y restauración de los intervalos

Se cambian ahora todos los $K_i$ por sus normales continuas con el mismo signo de sustracción, a coste total $\le m$. Cada incremento $J+rd$ se reemplaza por una normal independiente de varianza $d\chi(r)$. Al reemplazar un incremento se condiciona en todos los demás y en todos los suavizados salvo el de su propio intervalo. El máximo es el mayor de la lectura izquierda y de una lectura derecha a la que se añade ese incremento y se sustrae la normal de suavizado. Integrando sólo el suavizado, la tercera derivada en el incremento cuesta $\le C/(\epsilon^2 n)$ como en §10.1. El error por cambio de ley tiene esa misma cota por Taylor y las terceras normas uniformes de ambas leyes. Se suman los errores de los pasos y se quitan los suavizados a coste $C m\epsilon\sqrt n$.

Para restablecer las distancias originales añadimos en el intervalo $i$ una normal independiente de varianza $\lambda_i\chi(r)$. El coste en el máximo es $\le C\sqrt{m(n^{4/5}+d)}$ por la desigualdad maximal de las sumas independientes centradas. Los incrementos resultantes tienen exactamente la ley de los de $\sqrt{\chi(r)}\,\mathcal W$ en los sitios $x_i$. El valor común al sitio $x_1$ en el browniano anclado en cero tiene media cero, aun si no es independiente de esos incrementos. Esto justifica el reemplazo igualmente en ventanas a ambos lados del origen.

Tomando $\epsilon=(\log n)^{-K_0'}$ con $K_0'>A_0+D_0''+p+2$ y luego $p'>A_0+2K_0'+p+2$ en (BR21), todos los costes anteriores son $\le C\sqrt n(\log n)^{-p}$ en las unidades físicas para $n$ grande. Se obtiene (BR19). El signo $h_i-h_0+ri$ es el de la hipótesis (M) de *revisiones/curvatura_browniana.md* §2, que queda así verificada con $\gamma_n(r)=\sqrt{\chi(r)}$ bajo los insumos de §9. La reflexión y la fórmula de varianza dan $\chi(-r)=\chi(r)$. La comparación de esperanzas de máximos se emplea con el signo escrito.


## 11. Adenda de mejora en la tasa de masa

La siguiente variante da una tasa mayor si se dispone de frecuencia exterior con coste de potencia en $n$. Se puede usar por separado de (BR15).

### 11.1. Pasar de un umbral creciente a un umbral fijo

Para $\delta>0$ fija, bajo las solas condiciones de §8, hay $m_0<\infty$, $c>0$ y $W_0<\infty$ tales que para $W\ge W_0$,
$$
 \mathbb P_*\left\{
 \#\{j\in I:\ \mathcal O_C\text{ cumple la condición de §8.4},
                      \ m_C\ge m_0\}>\delta |I|
             \right\}\le C e^{-c\sqrt N}.                              \tag{BR22}
$$
Usamos $l=\lceil\sqrt N\rceil$ ajustado a múltiplo de un paso fijo y $q=2^{-l}$. Suprimimos los últimos $l$ índices inferiores en esta cuenta, lo cual cuesta menos de $\delta|I|/4$ para $N$ grande. Si hace falta, se conserva desde el inicio la sublista regular de §8.2 y se mide el número de pasos en esa sublista.

Primero se refuerza §8.3. Las mismas pruebas de anillos implican en la celda entera (655) con las potencias de $\Delta$ incluidas, y sus enlaces, tanto en el campo real como en el auxiliar. En efecto sea $\Delta=(1+t)/S$ para un tramo consultado de duración $t$ y $g=j+2-l'$ para el anillo de índice $l'$. Cada pieza dura $\le t$ y su fracción más la unidad en su escala es $\le C\min(1,2^g\Delta)$. Por (654) el descuento en las unidades grandes es al menos
$$
     c\,2^{g\theta}\min(1,2^g\Delta)^{-\theta}\ge c'\Delta^{-\theta}.
$$
El sumando de error de §8.3 adquiere el factor $\min(1,2^g\Delta)^{3\theta/4}$. Tomando $\epsilon$ más pequeño allí, se tiene $\theta-2\Theta\xi-\epsilon>3\theta/4$. Por ello la suma de las potencias en $g$ es $\le C\Delta^{3\theta/4}$. Se absorbe el término de oscilación en la mitad del descuento y en una potencia mayor de la constante, manteniendo el factor $\Delta^{3\theta/4}$ por estar $\Delta$ acotada superiormente. El mismo argumento vale en los enlaces. Por consiguiente existe $V_1$ fijo tal que, salvo probabilidad $\le C n^{-2}$, este control fuerte falta en $\le\delta|I|/8$ índices, sin hipótesis en los exteriores.

A cada pareja de madre $C$ e hija marcada $D$ a $l$ índices de distancia asociamos dos pruebas.

* $A_j$ exige en el campo real y el auxiliar de $C$ el techo (655) con constante $V_1$ para todos los tramos que **evitan** $U_D$ en $|s|\le2$, y los enlaces de (655) en todos los subintervalos de tiempo disjuntos del intervalo temporal interior de $U_D$. Se interpreta el cierre en las fechas fijas sin marcas. Esta prueba es visible en $\mathcal G_{j-l}$ al añadir el auxiliar de $C$, y pasa si se tiene el control fuerte citado.
* $B_j$ es la prueba de éxito de hija de §9.1 en el intervalo temporal de $U_D$, ampliando a un radio fijo $L_3$ el techo y la región en que se permiten los enlaces, y pidiendo los enlaces hacia todas las posiciones de radio $L_3-2$ en todos los subintervalos. Los techos conservan el descuento $k_2q^{-\theta}$ y las tolerancias son las de §9.1. Se toma $L_3$ grande fijo según $V_1$, y $W>L_3+3$. En esta zona los campos real y auxiliar de $C$ son idénticos. El argumento de (BR16) vale sin cambios con estos radios, reforzando en una unidad los radios de prueba y de salidas y dividiendo las tolerancias por diez. En particular
$$
                \mathbb P_*(m_C\ge1,\ B_j^c)
                               \le C L^2 q^{\,2}.                    \tag{BR23}
$$
Se eligió $A>3+2\Theta$ en aquella estimación. En el borrado de una marca para los enlaces de subintervalos se usan las dos caras de la fecha de borrado, o únicamente la cara interior si se borra una marca en un extremo.

En $A_j\cap B_j$ se cumplen las cotas usadas en §8.4 con constantes fijas. Lo explicamos para evitar una independencia indebida de los dos anillos. Fuera del intervalo temporal de $U_D$ basta (655) de $A_j$. En ese intervalo $U_D$ está dentro de $|x|<3/4$ en coordenadas de la madre para $N$ grande. Un recorrido que permanece en $|x|\ge1$ en un subintervalo usa el techo de $A_j$, y uno que permanece en $|x|\le2$ usa el de $B_j$. Se parte el recorrido alternando el techo interior hasta alcanzar $|x|\ge3/2$ y el exterior hasta retornar a $|x|\le1$, cobrando cada marca de cruce en la parte que termina. Se empieza por el interior para $|x|\le1$, por el exterior si no. Los tramos interiores al listado, excepto el primero y el último, pagan oscilación $\ge1/3$ cada uno y descuento $\ge c q^{-\theta}$ por unidad de oscilación, que absorbe sus errores acotados. En las porciones con cambio de región se pueden usar como referencias las puntas de cambio en radio dos. Quedan a lo sumo dos extremos, o un solo tramo sin cambio. Esto da la cota de (BR13) en ese intervalo. Al unir los tramos de antes y después se absorbe la oscilación en los errores de las referencias como en §8.3. El salto artificial se trata partiendo en él. En este argumento se aplican ambos techos al mismo campo a cada vez.

Para los pisos de §8.4 basta enlazar hacia puntos de radio uno a tiempo de ensayo o en la cara superior de la madre. Se concatena hacia atrás en los tres intervalos. En el superior, si hace falta, el enlace de $A_j$ hacia radio uno tiene oscilación acotada según $V_1$, sumando ambas desigualdades de (655) para ese enlace. Su origen entra en el radio $L_3-2$ eligiendo primero $L_3$ suficientemente grande. La parte central la suministra $B_j$ con oscilación acotada y premio inferior controlado. La porción inferior se obtiene otra vez con $A_j$. El origen final está en un compacto fijo y el premio compensado tiene piso constante. Son todos los enlaces usados en (BR14). Por la misma completación de §8.4 se sigue para las madres con el requisito exterior de crecimiento
$$
             \mathbb P_*(A_j\cap B_j\mid\mathcal G_j)
                        \le C_1/m_C.                                 \tag{BR24}
$$


El punto de separar $A_j,B_j$ es que sólo la primera prueba ha de revelarse en la hija. Fijemos $0<\alpha\ll\delta$ constante. Por (BR23), Markov y la torre,
$$
 \mathbb P_*\{\exists j:\ m_C\ge1,\
          \mathbb P_*(B_j^c\mid\mathcal G_j)>\alpha\}
                     \le C |I| L^2 q^2/\alpha .
$$
Se trata aquí de un evento definido en los **datos condicionales**. Para cada índice definimos la variable indicadora $Y_j$ de que se cumplen la condición exterior de §8.4, $m_C\ge m_0$, $\mathbb P_*(B_j^c\mid\mathcal G_j)\le\alpha$ y $A_j$. Por (BR24),
$$
           \mathbb E_*[Y_j\mid\mathcal G_j]\le C_1/m_0+\alpha.
$$
Esta misma cota vale condicionando también en los auxiliares de todas las celdas de índices mayores. Dichos auxiliares no se usan en las pruebas actuales y se añadieron independientemente de (BR12). La variable $Y_j$ se conoce en $\mathcal G_{j-l}$ con los auxiliares de índices $\ge j$. En cada progresión de paso $l$, descendiendo por ella, se puede por tanto iterar la cota exponencial de una Bernoulli de parámetro $C_1/m_0+\alpha$. Por ejemplo $\mathbb E_*\exp(\sum Y_j)$ sobre una progresión de $m$ términos es $\le (1+(e-1)(C_1/m_0+\alpha))^m$. Eligiendo $\alpha$ pequeño y $m_0$ grande según $\delta$, exceder $\delta m/4$ cuesta $\le e^{-c_\delta m}$. Cada progresión tiene $\asymp\sqrt N$ términos. La unión sobre ellas, la excepción condicional de $B_j$ y la frecuencia de los anillos para $A_j$ prueban (BR22). En particular no se han usado simultáneamente como parte de la información inicial una prueba sobre el relleno de la hija y la ley marcada de ese mismo relleno.

### 11.2. Consecuencia cuando la frecuencia exterior tiene coste de potencia

Supongamos los insumos de §9 con $l=\lceil\sqrt N\rceil$ y el fallo de frecuencia exterior acotado por $Ce^{-c\sqrt N}$. Es suficiente la versión ordinaria con una potencia de $n$ junto a (BR7). Se toma una pequeña $\delta$ fija en (BR22). En §9.2 se ensaya a masas $\le m_0$ y se tiene probabilidad de éxito condicional $\ge p_*/m_0$ en al menos $c\sqrt N$ intentos, si no se tuvo éxito antes y se satisfacen las frecuencias. El fallo de las pruebas de hija se estima como en (BR23) con $b_0=p_*$ en lugar de uno, permitiendo la suma sobre las madres ensayadas. Queda entonces error $\le C e^{-c'\sqrt N}$ en (BR17). Al sumar sobre escalas diádicas y cambiar $c'$ por una constante menor se conserva la misma forma de la tasa en (BR18), en la varianza normalizada y en el módulo de continuidad de $\chi$ con $N=\log_2(1/\delta')$ para separación $\delta'$ entre precios.

También mejora (BR19), en la misma ventana o en $[-n e^{a\sqrt N},n e^{a\sqrt N}]$ con $a$ suficientemente pequeño, a error
$$
                       C\sqrt n\, e^{-c''\sqrt N}.                   \tag{BR25}
$$
En efecto si el exponente de (BR18) es $c'>0$ tomamos $b=c'/20$, $a\le b/4$, $b_n=\lceil n e^{-b\sqrt N}\rceil$, $\epsilon=e^{-3b\sqrt N}$ en §10. El número de intervalos es $\le C e^{(a+b)\sqrt N}$. El coste de agrupación dividido por $\sqrt n$ es $\le C e^{(-b/2+(a+b)/8)\sqrt N}$ usando la octava norma. El de suavizados cuesta $\le C e^{(a-2b)\sqrt N}+O(m/\sqrt n)$. La primera parte de (BR21) es $\le C e^{(a+6b-c')\sqrt N}$ y las demás son menores que una potencia inversa de $n$ por los márgenes estrictos de las longitudes. Esto da (BR25). La mejora se presenta por separado porque exige conocer el orden de probabilidad en la hipótesis de frecuencia, y no sólo su convergencia a cero.


## 12. Ley del perfil interpolado

Damos tasas para la ley entera como consecuencia distinta de la comparación de máximos. Sea $A>0$ fijo. Denotemos por $Z_n(t)$ el interpolado lineal de
$$
            Z_n(i/n)=(h_i-h_0+ri)/\sqrt n
$$
en $[-A,A]$ y por $Y(t)=\sqrt{\chi(r)}\,\mathcal W(t)$ sobre ese intervalo. En el caso de §9 ponemos $D_n=\log\log n$, y en la versión reforzada de §11.2 ponemos $D_n=\sqrt{\log n}$. Con las hipótesis respectivas, se tiene en distancia de Wasserstein de orden uno con norma uniforme
$$
             W_1(\mathcal L(Z_n),\mathcal L(Y))
                    \le C_A\,\frac{\log^{3/2}(2+D_n)}{\sqrt{D_n}} .
                                                                     \tag{BR26}
$$
No pretendemos que ésta sea la tasa óptima. Para precios independientes y máximos es mucho mejor emplear directamente (BR19) o (BR25).

Para demostrarlo, escribamos $E_n=C_Ae^{-bD_n}$ como cota de error en las esperanzas de máximos **normalizados** en cualquier lista sobre esa ventana ampliada una unidad, incluyendo si se desea la fila cero con un premio. Se usa (BR19) con $p$ fijo o (BR25), y la escala del browniano. Si $t_a=i_a/n$, $1\le a\le m$, son puntos no nulos de esa malla y $s_a$ cualesquiera umbrales, pongamos $M_Z=\max_a(Z_n(t_a)-s_a)$ y $M_Y$ análogo. Evaluar $\mathbb E\max(x,M_Z)$ y $\mathbb E\max(x,M_Y)$ cuesta error $E_n$ para cada $x$ determinista. Los cocientes de las diferencias en $[0,\epsilon]$ y $[-\epsilon,0]$ encierran por arriba y abajo $\mathbb P(M_Z\le0)$, incluso en presencia de átomos. Al comparar con $M_Y$, para todo $\epsilon>0$,
$$
 \left|\mathbb P(M_Z\le0)-\mathbb P(M_Y\le0)\right|
      \le 2 E_n/\epsilon + C\epsilon \sum_{a=1}^m |t_a|^{-1/2}.
$$
En efecto el suceso $|M_Y|\le\epsilon$ exige que una de las coordenadas gaussianas esté a distancia $\le\epsilon$ de su umbral. Esto da un control uniforme en todos los ortantes inferiores y requiere sólo la varianza marginal de cada coordenada.

Tomamos $m\asymp a_0 D_n/\log(2+D_n)$ con $a_0>0$ pequeño fijo y una malla de ese número de sitios no nulos, con cero añadido, cubriendo $[-A,A]$ y con espaciamientos comparables a $1/m$. Se redondean las fechas a múltiplos de $1/n$ con las puntas exteriores redondeadas hacia fuera. Así $|t_a|\ge c_A/m$. Tomando $\epsilon=e^{-bD_n/2}$ el error de ortantes es $\le C(1+m^{3/2})e^{-bD_n/2}$. Dividimos $[-m,m]^m$ en cajas de lado $1/m$, semiabiertas a izquierda, y usamos una sola etiqueta para el resto. Por diferencias de los ortantes, la variación total de las dos leyes discretas es a lo sumo
$$
              C(4m^2)^m(1+m^{3/2})e^{-bD_n/2}\le C e^{-bD_n/4}
$$
para $a_0$ pequeño. Se acoplan esas etiquetas maximizando su coincidencia y se completan por las leyes condicionales de los perfiles. Bajo ambas marginales el máximo del perfil tiene cola exponencial uniforme a escala uno, por (559) o el máximo browniano. Por ello el coste en primera norma de las etiquetas exteriores o discrepantes es $\le C(e^{-cm}+e^{-bD_n/8})$ por Cauchy. Al coincidir en la caja la distancia en los sitios es $\le1/m$.

Finalmente, en cada intervalo de la malla los máximos de incrementos de cada perfil tienen colas exponenciales uniformes a escala $1/\sqrt m$, nuevamente por (559), traslación y el máximo browniano. El número de intervalos es $O(m)$, luego la media de la mayor de esas oscilaciones cuesta $C\log(2+m)/\sqrt m$. El paso de los sitios al intervalo completo y la elección de $m$ dan (BR26). Esta comparación de leyes vale asimismo para $-Z_n$ por simetría del browniano al cambiar de signo, sin afirmar esa simetría para el perfil de BD.


## 13. Precisiones de revisión y alcance

* En §6.2, conforme a *revisiones/control_browniano.md*, 15 de diciembre, la prueba del borde nuevo previa a la traslación se efectúa así. En la banda de ancho $9A_0t$ se prohíbe todo prefijo de lista, en un sentido o el otro según el extremo ensayado, que alcance largo $\lfloor A_0t\rfloor+1$ desde la banda de ancho $5A_0t$ antes de salir de la mayor. Se controla también el techo afín sobre las rutas **contenidas** en la banda mayor. Para salir de ella desde la menor harían falta más saltos que ese límite, de modo que en éxito el techo irrestricto al terminar en la menor queda demostrado. Estas dos pruebas sólo leen las bandas y son independientes de la ganancia central. En la banda mixta se hace lo mismo, ahora en los relojes combinados de cada traslación determinista, tomando anchos $6A_0t,8A_0t$. Los términos de error en uniones se cobran antes de elegir la traslación.
* En §6.4 se elige primero la potencia $\kappa$ del fallo ordinario y luego $\tau$. Los centros requeridos en el evento ordinario pueden tomarse en el mismo sitio $k$ y tiempos en $[t_*,t_*+h]$ cuando la separación real ocurre en $t_*$, pues $\delta<1$. El redibujo alcanza radios $O_\tau(h)$ que caben en el recinto alrededor del ensayo original. No se exige a la frecuencia exterior un control de recorridos interiores. Las pruebas de hija y la parte interior de la estimación de masa tienen argumentos independientes de (BR7).
* (BR1)–(BR15) utilizan, además de las notas numeradas citadas en el encabezado, los tramos (655) de 091 v1 donde se especifica. (BR16) es una cuenta por Mecke sin hipótesis de frecuencia ni de empalme y sus pruebas de hija se describen en §9.1. (BR22)–(BR24) usan esa cuenta, igualmente sin las hipótesis de frecuencia ni de empalme. La comparación entre dos experimentos de §9.2 y los resultados brownianos (BR18)–(BR21), (BR25)–(BR26) están sujetos a los insumos explícitos de §9, con la probabilidad reforzada indicada en §11.2 donde corresponde. El único uso del trabajo geométrico sobre puertas en la comparación es la coincidencia de la separación en el relleno ordinario y de los registros recortados en el nuevo relleno de hija. No se sustituye la ley marcada por una ley condicionada en el paso de las dos rutas por las puertas.

