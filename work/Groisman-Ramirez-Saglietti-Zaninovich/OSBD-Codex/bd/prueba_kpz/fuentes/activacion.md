# Activación de contactos en la deposición bilateral

15 de diciembre de 2026, Santiago. Versión 1 para revisión adversarial. **Reconstrucción y autorrevisión** por mi participación en [086]. Son nuevas la selección del umbral mediante una mezcla finita de bloques y la reducción del módulo angular a una precisión logarítmica, con una sola estimación de martingala a precio central. En §10 se da además una vía desde dos cotas de perfiles afines de edad finita, que permite posponer [030]–[032]. Se requiere control independiente.

## 0. Alcance e insumos previos

Usamos la ley ordinaria de relojes y las convenciones del capítulo 01, §§1–5, versión del 15 de diciembre. Tiempo continuo, tasa uno en cada columna, saltos de premio cero, posibilidad de omitir marcas, origen y destino en sitios enteros. Todos los regresos usan el mismo reloj. Las constantes son uniformes en compactos con margen, incluida una vecindad de la vertical. Presentamos dos opciones de dependencias para los capítulos anteriores. **La ruta propuesta para abreviar empieza con (A30) de §10 en vez de (A1) y (A2).** Las dos estimaciones anteriores se mantienen para delimitar la otra opción.

* $R=-g'$ es continua, paridad de $g,v$, $r_*=\lim_{c\uparrow1} R(c)>0$, $\mathcal I=\{c\in(-1,1):|R(c)|<r_*\}$. Cada precio $q\in(-r_*,r_*)$ tiene por conjunto de velocidades de apoyo $\partial v(q)=R^{-1}(q)$. No se requiere a priori que tenga un solo elemento. Al final bastan compactos de precios alrededor de cero y sus ampliaciones. El dominio se toma de [003b] v2 §2, [009] v2 §5 y [010] v2 introducción.
* Para esos precios hay equilibrio de gradientes estacionario en tiempo y espacio, de media $q$, corriente media $v(q)$ por unidad y cola exponencial uniforme de un gradiente. El perfil se ancla al iniciar una evolución, independientemente de sus relojes. Desde afuera de la losa sólo se necesitan diferencias de alturas. Una recta de gradiente $q$ iniciada cada vez más atrás converge localmente en ley en gradientes al equilibrio. Bastan [007] v2 §§1–3 y [010] v2 §2.
* Para la prueba angular de §2 basta, en ese equilibrio y uniformemente en el compacto ampliado, para $n$ grande,
$$
 \mathbb E |h_0-h_n-qn|\ge c\sqrt n\,\log^{-P}(2+n)
 \tag{A1}
$$
con cualquier $P\ge1$ fijo. El insumo es [082] v1 §8, (525). Su prueba anterior, con una pérdida logarítmica, debe estar separada de la aplicación posterior sin pérdida. Si ya se dispone de (A4) debajo, se omiten §2 y (A1).
* Para retirar ventanas del pasado usaremos, con $s$ pequeño, la cota
$$
 v(q+s)+v(q-s)-2v(q)\ge c |s|^4
 \tag{A2}
$$
de [032] v1 §3, (184), aplicada con [081] v1 §§1–6. Basta cualquier potencia fija ajustando los exponentes auxiliares como se indica al final. No usamos en esta etapa duplicación de $v''$, identidad de exponentes ni límite browniano.

Las otras fuentes del argumento son [004] v1 §3, [016] v1 §2, [046] v1 §§1–2, [053] v1 §§1–2, [054] v1 §§1 y 6, [084] v1 §§1–7, [085] v1 §§4–6 y [086] v1 §§1–12. El antecedente de la idea de pagar un contacto mediante una travesía de ganancia alta en una región reemplazada es [*Fluctuations and curvature in planar first-passage percolation*, archivo del 13 de diciembre, líneas 480–714 y 1631–1651](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex). No se invoca ningún resultado de ese trabajo para la prueba.


## 1. Dos reglas y listas disjuntas

Junto con la regla clásica $U_i$ de (1.1) usaremos $V_i$, que a la marca de $i$ sólo cambia el par $i,i+1$ y lo lleva de $(x,y)$ a $(\max(x+1,y),\max(x,y))$. Se gana uno al permanecer a la izquierda en el par y cero al saltar en cualquier sentido por esa arista. La permanencia derecha de premio cero puede omitirse. El núcleo de cada regla, escrito $K_t(x,y)$, se lee con valor $-\infty$ sin acceso. En $V$ rige (1.2) con $4^m$ en el numerador, también desde una partida dada. Todo conector monótono a distancia $d$ cuesta en tiempo una suma de $|d|$ exponenciales unitarias. El orden (1.4) vale para $V$. Si el cruce se realiza en una marca sin encuentro, se reemplazan dos saltos opuestos por dos permanencias y se intercambian las continuaciones. El premio total mejora en uno.

El operador $\mathcal L f(i)=\max(f_i,f_{i-1}-1)$ satisface $\mathcal L U_i=V_i\mathcal L$ por sustitución de las dos coordenadas. Por tanto, para los núcleos $H$ de $U$ y $K^V$ de $V$,
$$
 \max\{H_t(x,y), H_t(x,y-1)-1\}
   =\max\{K_t^V(x,y),K_t^V(x+1,y)-1\}.
 \tag{A3}
$$
En gradientes, $V_i$ sustituye $(a,b,c)$ en las aristas con índices $i,i+1,i+2$ por
$$
 (a-\max(1,-b),\ b+\max(1,-b)-b^+,\ c+b^+).
$$
Cada coordenada es creciente en sentido amplio. Además la matriz del par es simétrica en el álgebra de máximos y sumas. Una losa de $V$ leída al revés tiene por ello el núcleo traspuesto de la losa original.


Por (1.10) para cualquier precio $p$ del compacto y sitio final fijo el máximo de $K_t(x,y)+p(y-x)-tv(p)$ sobre $x$ tiene cola superior $\le C e^{-c\min(z^2/t,z)}$ a nivel $z\ge0$. Para $V$ usamos en (A3) las dos lecturas de $U$, pagando una constante. El piso de (1.11) en direcciones de un compacto interior vale también para $V$, con otras constantes. Para tolerancia $1\ll z\le t$ se reserva primero un tiempo $\epsilon z$ en que una marca en la arista de la semilla permite partir de cualquiera de los dos sitios de la derecha de (A3). En lo restante basta el piso desde el sitio de la semilla en la regla clásica. La variación de forma es $\le C\epsilon z$ por el margen del compacto y podemos elegir $\epsilon$ pequeño. El fallo del arranque cuesta $e^{-\epsilon z}$. Para $z$ acotado basta ajustar el prefactor.

**Ocurrencia disjunta.** Usamos la desigualdad del capítulo 02 §5, versión del 15 de diciembre. Para dos sucesos crecientes la probabilidad de tener certificados disjuntos no supera el producto de sus probabilidades. Los certificados de nuestras listas son todas las marcas usadas, incluidas las de premio cero. El paso del volumen finito a la recta se hace agotando por cajas, ya que cada certificado es finito. Vale en ambas reglas porque se exige disjunción de puntos de Poisson, aunque las listas visiten columnas comunes.

## 2. Precisión angular que basta para la activación

Para todo $D\ge1$ fijo, en cualquier compacto interior de precios y para $L$ grande, mostraremos
$$
 U_q(L)=|\{x\in\mathcal I:|R(x)-q|\le e^{-L}\}|
                 \le L^{-D}.
 \tag{A4}
$$
Se trata de la longitud de un intervalo compacto. Sus extremos tienen precios $q\pm e^{-L}$ y todos estos intervalos están en un mismo compacto interior. Aquí sólo se usa la regla clásica. Probaremos que en una franja que se mueve con un borde del intervalo el premio tiene poca probabilidad de sufrir un déficit apreciable. Para controlar el seguimiento de la franja bastará (1.10) sin estimaciones laterales de martingala.

### 2.1. Elección de fechas

De fallar la tesis, tomemos $L\to\infty$ con $U_q(L)>L^{-D}$, permitiendo variar $q$. Pongamos $A=D+P+10$. En los bloques completos de largo $100A\log L$ entre $L/2$ y $L$, el descenso total de $\log U_q$ es $O_D(\log L)$. Hay por tanto un extremo derecho $l$ con
$$
 U_q(l-100A\log L)\le (1+C_A(\log L)^2/L)u,\qquad
                  u=U_q(l)\ge L^{-D}.
$$

Sean $c_-,c_+$ los extremos del intervalo a $l$, $c$ su centro, $\beta=e^{-l}$, $\kappa=\beta L^{60A}$, $\rho_L=(\log L)^2/L$. Para $x\in[c_-,c_+]$ se tiene $0\le v(q)-g(x)-qx\le\beta u$ al integrar desde un apoyo. Para $\sigma=\pm1$ se deduce
$$
 v(q+\sigma\kappa)-v(q)-\sigma\kappa c_\sigma
                          \le C_A \kappa u\,\rho_L.
 \tag{A5}
$$
En efecto basta evaluar el precio más inclinado en uno de sus apoyos, a distancia a lo sumo $C_Au\rho_L$ del intervalo.

Para $b=1/4$ escribimos
$$
 D(s,n)=(s v(q)-qn-H^+_{0,s}(0,n))^+,\qquad
 F(t)=1+\sup_{\substack{0<s\le t\\ |n-cs|\le b u s+2}}\mathbb E D(s,n).
$$
Por (1.11) y la variación acotada al redondear, la segunda norma de cada déficit de la banda es $\le C(1+\sqrt{s\log(2+s)}+\beta us)$. Para tiempos acotados sirve la cota cruda. Por (A1), para $tu$ grande,
$$
                   F(t)\ge c_0\sqrt{tu}\,\log^{-P}(2+t).
$$
Aplicamos la losa al equilibrio anclado en cero. Las lecturas en los enteros más próximos a $(c\pm bu)t$, corregidas por $qn-tv(q)$, tienen media cero y partes negativas de primera norma $\le F(t)+C$ por la oferta desde cero. En falta de acceso se usa la espera desde $n$ y la segunda norma $O(1+t)$ de su altura inicial junto al fallo exponencial. La diferencia tiene la ley del incremento espacial compensado de longitud $2but+O(1)$, de donde la cota.

Sea $t_\pm=\beta^{-2}L^{-a_\pm A}/u$ con $a_+=10$, $a_-=60$. Hasta $t_+$, para $s\ge1$, el término $\beta u s$ es $\le C\sqrt s$. Elegimos $(t,n)$ de la banda con $1\le t\le t_+$ maximizando hasta factor dos $\mathbb E D(t,n)/t^{1/4}$. Entonces $t\ge t_-$ para $L$ grande. En efecto el supremo es al menos $c\sqrt u\, t_+^{1/4}/L^P$ por el piso de $F(t_+)$ y la cota para $s<1$, mientras hasta $t_-$ no excede $C\sqrt L\,t_-^{1/4}$. Con $Q=F(t)$ obtenemos
$$
 \begin{aligned}
  \mathbb E D(t,n)&\ge Q/3,\qquad
       F(s)\le4(s/t)^{1/4}Q \quad (1\le s\le t),\\
 Q&\ge c\sqrt{ut}/L^P,\qquad
 \frac{\beta ut}{Q}=o(1),\qquad
 \frac{\sqrt{t L}}{Q}\le C L^A,\qquad
 \frac{\sqrt{t L}}{\kappa ut}=o(1/L).
 \end{aligned}
 \tag{A6}
$$
Aquí $Q/t^{1/4}\to\infty$ absorbe la constante y las edades menores que uno. La última cota usa $\kappa u\sqrt t\ge L^{30A}\sqrt u$.

### 2.2. Una sola martingala

Para $0<\lambda\le\lambda_0$, $s\le t$ y un destino fijo, afirmamos
$$
       \mathbb E e^{\lambda (W_s(q;y)-sv(q))/Q}
                                    \le1+C\lambda^2 .
 \tag{A7}
$$

En efecto, en el lema 5 del capítulo 03 §5, versión del 15 de diciembre, tomamos para cada duración $s$ el entero $n_s$ más próximo a $cs$. Hay margen en la velocidad y su déficit de primera norma está incluido en nuestro $F(t)$ de §2.1. Se puede aumentar el denominador hasta $Q=F(t)$ en (3.7), lo que da (A7). En particular aquí se usa sólo la existencia del equilibrio minimizante con primer momento y corriente media, sin ninguna estimación espacial previa para éste.

### 2.3. Seguimiento de las velocidades extremas

Para un tramo de duración $a$, desplazamiento $d$ y premio $P'$ denotemos
$$
                         Z_p=P'+p d-av(p).
$$
Fijemos $s\in[t/10,t]$, $\sigma=\pm1$, $M=\lceil L^{4A}\rceil$. Con probabilidad tendiente a uno se dispone de una ruta de duración $Ms$ desde cero al entero más próximo a $c_\sigma Ms$ con
$$
 Z_q\ge-\beta uMs-C\sqrt{Mt L}=-o(MQ)
$$
por (1.11), (A6) y redondeo.

La ruta queda en $[-C Mt,C Mt]$ salvo fallo despreciable por (1.2). A la vez para todo fragmento dentro de la caja, de duración $\le t$, podemos pedir
$$
                    Z_q,\ Z_{q+\sigma\kappa}\le C'\sqrt{t L}.
$$
Basta prolongar por esperas hasta fechas enteras por fuera con coste acotado, incluyendo ambas caras de cada marca, y aplicar (1.10) en cada destino a esos dos precios. El número de pruebas es polinómico en $Mt$ y $\log(Mt)=O(L)$, así que alcanza $C'$ suficientemente grande.

En el bloque de índice $k$ de longitud $s$ escribamos
$$
 y(a)=\sigma(X(ks+a)-X(ks)-c_\sigma a),\qquad
 d_k=y(s),\qquad D_k=\sup_{0\le a\le s}|y(a)|
$$
para la posición $X$ de esa ruta. Aplicando el precio lateral en el prefijo y $q$ en el sufijo, y luego al revés, (A5) implica
$$
 \kappa\max(y(a),d_k-y(a))
      \le 2 C'\sqrt{t L}+ C_A\kappa ut \rho_L-Z_q^{(k)}
$$
con $Z_q^{(k)}$ el premio corregido del bloque. El doble del máximo tomado también en $a$, menos $d_k$, domina $D_k$. Sumando y usando $|\sum d_k|\le1$,
$$
                \sum_{k=0}^{M-1}D_k\le C_A M u t\rho_L .
 \tag{A8}
$$
Se usó $\beta/\kappa=L^{-60A}$ y (A6). No intervino un control de martingala a los precios laterales.

### 2.4. Franjas y contradicción

Fijemos $\delta>0$ pequeña, $d=\delta t$, $m=\lceil 10 A\log L\rceil$ y $w=bu d/(100m)$. En $s\in[t/10,t-d]$, consideramos el máximo $Z$ de $Z_q$
en una franja $|X(a)-z-c_\sigma a|\le4w$, con $z$ determinista, ambas puntas libres y toda la ruta contenida en ella. En vacío $Z=-\infty$. Escribamos $Y=e^{\lambda Z/Q}$, con $\lambda\in(0,\lambda_0]$ fijo pequeño.

Incluso exigiendo sólo la ventana de destino, $\mathbb E Y\le C$. En efecto se prolonga una ganadora desde su posición final por una losa fresca de duración $d$ al entero más próximo a $z+c_\sigma s+cd$. El nuevo desplazamiento dista de $cd$ a lo sumo $bu d+2$. En el factor exponencial nuevo, poniendo cero sin acceso y usando $e^x\ge1+x$ en acceso, la media condicional es al menos $1-\lambda F(d)/Q-Ce^{-ad}$. El producto queda bajo el máximo de la recta hacia ese destino en tiempo $s+d$, al que se aplica (A7). Más aún, para dos copias independientes de la franja trasladadas entre sí un entero de módulo a lo sumo $bu d/2$ y separadas por más de $8w$, sirve el mismo conector para la mejor, pues hay margen en $bu d$. Luego
$$
               \mathbb E\max(Y_1,Y_2)
              \le \frac{1+C\lambda^2}{1-\lambda F(d)/Q-Ce^{-ad}}.
 \tag{A9}
$$

Ahora $\mathbb E Y\ge1-o(1)$. Para verlo, en la ruta de (A8) los $D_k$ suman a lo sumo $\epsilon M w$ con $\epsilon=C_{A,\delta}(\log L)^3/L=o(1)$. A cada corte mantenemos el último centro múltiplo de $w$ en coordenada $X(a)-c_\sigma a$, inicialmente cero, mientras la distancia al centro sea $\le w$. En caso contrario pasamos al múltiplo más próximo.
Hay a lo sumo $2\epsilon M$ cambios pues desde el ajuste anterior hubo que recorrer más de $w/2$ en esa coordenada. La suma de las amplitudes de cambio es $\le3\epsilon M w$ al añadir los errores de redondeo. Marcamos como excepcionales los $\le\epsilon M$ bloques con $D_k>w$. El número de códigos, incluyendo las excepciones, es $e^{o(M)}$ por composiciones de $\lfloor3\epsilon M\rfloor$ unidades en $M$ posiciones, elección de signos en las ocupadas y suma de binomiales hasta $\epsilon M$.

Para un código dado, en cada bloque ordinario la ruta está en radio $2w$ del centro elegido en su inicio, de manera que una franja obtenida por traslación entera de la ensayada la contiene, pues $w\to\infty$. En un bloque excepcional usamos sólo la ventana de destino alrededor del centro del corte siguiente, con el mismo redondeo. Todos esos máximos son independientes en el código fijo por la separación temporal. El producto de sus exponenciales debe ser $\ge e^{-o(M)}$ en el código de la ruta. Si $\mathbb E Y<1$, por Markov y la unión en los códigos obtenemos
$$
       1-o(1)\le e^{o(M)}(\mathbb E Y)^{(1-\epsilon)M} C^{\epsilon M}.
$$
Esto da la cota inferior uniforme en $s,z,\sigma$.

Por independencia en las franjas separadas y (A6), (A9),
$$
 \mathbb E|Y-1|\le \mathbb E|Y_1-Y_2|+|\mathbb E Y-1|
                        \le C(\lambda^2+\lambda\delta^{1/4})+o(1).
$$
Fijamos $\tau=1/100$, $\lambda=\delta^{1/4}$ y elegimos $\delta$ suficientemente pequeña. Como $1-e^{-\lambda\tau}\ge\lambda\tau/2$, resulta $\Pr(Z<-\tau Q)\le1/4$ para $L$ grande.

Para el $n$ de (A6) seguimos la línea que recorre sucesivamente $c,c_+,c,c_-,c$, con duración $d$ en cada pieza de velocidad $c$ y
$$
          s_\pm=(t-3d)/2\ \pm (n-ct)/u
$$
en las otras dos, ambas entre $t/10$ y $t-d$ y con llegada final exacta a $n$. En cada pieza larga probamos $m$ franjas de esa velocidad con centros a partir de la línea por traslaciones $j\lceil10w\rceil$, $0\le j<m$. Son independientes porque a cada fecha sus sitios son disjuntos. Con fallo de probabilidad $\le2\cdot4^{-m}$ hay en cada grupo una ruta con $Z_q\ge-\tau Q$. Tras elegir ambas, en las tres losas restantes los conectores necesarios tienen desplazamientos a distancia $\le2(4w+(m-1)\lceil10w\rceil)\le bu d+2$ de $cd$. Cada uno paga en media a lo sumo $F(d)$ de déficit en acceso y su fallo cuesta $C e^{-ad}$ condicionalmente. El déficit total en cualquier fallo de acceso es $\le Ct$. Si falla alguna familia de franjas usamos Cauchy con $\|D(t,n)\|_2\le C\sqrt{tL}$ y (A6). Queda
$$
 Q/3\le \mathbb E D(t,n)
    \le 2\tau Q+3 F(d)+Ct e^{-ad}+C\sqrt{tL}\,2^{-m}
    \le (2\tau+12\delta^{1/4}+o(1))Q,
$$
contradicción para la $\delta$ elegida suficientemente pequeña. Esto prueba (A4). En particular $R$ es estrictamente creciente en $\mathcal I$ y $v'$ existe y es allí su inversa en el intervalo de precios.

## 3. Una travesía alta frente a dos disjuntas

Sea $J\Subset\mathcal I$, $h$ grande, $L=h^{11/10}$, $cL\in\mathbb Z$, $c\in J$. Usamos
$$
 b_h=(\log h)^{-102},\qquad B_h=b_h h,\qquad
 \mathcal T_a=\{(x,t):0\le t\le L,\ |x-ct|\le ah\}.
$$
Para **cada regla por separado** existe un umbral determinista $S$ con $S/h\to\infty$, $S/L\to0$, uniformemente en $c$, tal que
$$
 \begin{aligned}
  \Pr\{\exists\ \pi:(0,0)\to(cL,L),\
     \pi\subset\mathcal T_1,\ P(\pi)\ge Lg(c)+S\}
                                      &\ge e^{-1.1B_h},\\
  \Pr\{\exists\ \pi_1,\pi_2\text{ disjuntas, cuatro puntas en }\mathcal T_2,\
     P(\pi_i)\ge t_i g(c)+S-C_* h,\ i=1,2\}
                                      &\le e^{-1.7B_h}.
 \end{aligned}
 \tag{A10}
$$
Aquí $P$ indica premio físico, $t_i$ es la duración propia, $C_*$ puede ser cualquier constante fija. La segunda línea admite tiempos de las puntas arbitrarios y salidas y retornos sin restricción. No se pide en ella una cota de la forma para cada dirección efectiva.

### 3.1. Mezclas de bloques

Sean $N=\lceil h^{11/20}\rceil$, $m=L/N\asymp h^{11/20}$, $J_0=h^{3/4}$, $p=R(c)$. Un tipo $(j,d,a)$ especifica la existencia desde cero en tiempo $m$ de una lista de $j$ marcas, desplazamiento $d$ y premio $a$. Su coste $r$ es menos el logaritmo de esa probabilidad.
Tomamos sólo tipos posibles con $j\le J_0$, incluyendo la lista vacía. Para una distribución sobre ellos, denotando promedios por barras, escribimos
$$
       X=N(\bar d-cm),\qquad
       Y=N(\bar a+p\bar d-mv(p)),\qquad C_{\rm tot}=N\bar r.
$$
Sea $S_*$ el máximo de $Y$ bajo $X=0$ y $C_{\rm tot}\le B_h$. Las mezclas siguientes prueban la factibilidad y dan margen para corregir errores.

1. **Coste pequeño.** Para todo entero con $d/m$ en un compacto con margen alrededor de $J$, hay un tipo con $a\ge mg(d/m)-C m^{3/5}$ y $r\le C\log h$. En efecto la probabilidad total es $\ge1/2$ por §1 y el cono, y el número de tipos es polinómico. Mezclando los redondeos de $cm$ para obtener la media $cm$, se logra $X=0$, $Y\ge-CNm^{3/5}=-o(h)$ y $C_{\rm tot}=O(N\log h)=o(B_h)$. A las velocidades $c\pm\epsilon$ con $\epsilon$ fijo pequeño las mismas mezclas dan $X=\pm\epsilon L$, $Y\ge-C L$ a ese coste.
2. **Exceso de referencia.** Con
$$
             s=h^{1/40},\qquad \alpha=(\log h)^{110}/s
$$
se dispone de una mezcla con
$$
       X=0,\qquad Y\ge c_0\alpha L,\qquad
                           C_{\rm tot}=o(b_h\alpha L).
 \tag{A11}
$$
La demostramos a continuación.

Para $d$ uno de los dos redondeos de $cm$, con probabilidad tendiente a uno hay una lista de largo $\le C m$ hacia $d$ que cobra al menos $mg(c)-C m^{3/5}$. Dividamos $m$ en $\lceil m/s\rceil$ bloques iguales, cada uno en $\lceil(\log h)^{250}\rceil$ intervalos iguales de largo $t$.
Pongamos $\epsilon_h=(\log h)^{-250}$ y $p_\pm=R(c\pm\epsilon_h)$. Por (A4) con $D=300$ y argumento $(\log s)/20$, el intervalo de precios a distancia $\le s^{-1/20}$ de $p$, leído en velocidades, tiene longitud $o(\epsilon_h)$. Así
$$
       v(p)-p(c\pm\epsilon_h)-g(c\pm\epsilon_h)
                  \ge \tfrac12\epsilon_h s^{-1/20}>s^{-1/10}
$$
pues se integra el cambio de pendiente en la mitad exterior.

En cada intervalo corto y para todas las posiciones de la lista en $[-Cm,Cm]$, se imponen techos de premio afín con error $t^{3/5}$ a $p,p_\pm$ y largo de toda lista desde esas posiciones $\le C' t$. El coste ordinario de fallo es $o(1)$ por §1 y unión polinómica. Si el desplazamiento de un intervalo es $d'$ con $d'/t\ge c+\epsilon_h$, usando $p_+\ge p$ se tiene para el premio $a'$ de la pieza
$$
 a'+pd'\le t(v(p_+)-(p_+-p)(c+\epsilon_h))+t^{3/5}
               \le t v(p)+t^{3/5}-t s^{-1/10}.
$$
En el otro sentido se usa $p_-$, incluso si el módulo de la velocidad supera uno. En los demás intervalos usamos $p$. Al sumar, la proporción de intervalos con $|d'/t-c|\ge\epsilon_h$ es $\le C s^{1/10}(m^{-2/5}+t^{-2/5})=o(\epsilon_h)$. En consecuencia los bloques sin ninguno de ellos ocupan al menos $m/2$ unidades de tiempo. En esos bloques la ruta queda en radio $C s\epsilon_h$ de la recta de velocidad $c$ desde el sitio inicial del bloque, sumando los desplazamientos en los cortes y usando el largo máximo $C't$ dentro de un intervalo.

Registrando los sitios iniciales de todos los bloques hay $\le \exp(C(m/s)\log h)$ registros. Alguna unión determinista de tubos de volumen $V\le C m s\epsilon_h$ contiene la posición de una tal ruta durante $\ge m/2$, con probabilidad al menos $\exp(-C(m/s)\log h)$. Elegimos una testigo antes de añadir puntos independientes de intensidad $\alpha$ en la región. En la columna ocupada el número de marcas nuevas es condicionalmente Poisson de media $\ge\alpha m/2$. Se pueden cobrar todas sin alterar los saltos, también para $V_i$, pues cada permanencia sobre su propio reloj gana uno. Los intervalos de visitas repetidas son disjuntos. Con probabilidad condicional $\ge1/2$ cobramos $\ge\alpha m/4$, y $\alpha m\gg m^{3/5}$. La densidad de la superposición respecto de la ley ordinaria es $e^{-\alpha V}(1+\alpha)^{N_V}$, donde $N_V$ cuenta las marcas de la región, con segundo momento $e^{V\alpha^2}$. Por Cauchy en la ley ordinaria existe una ruta de premio $\ge m g(c)+\alpha m/8$ con coste a lo sumo
$$
    C+C(m/s)\log h+C m s\epsilon_h\alpha^2=o(b_h\alpha m).
$$
La cola del cono para largo mayor que $J_0$ es despreciable frente a esa probabilidad. Se conserva un tipo pagando además $O(\log h)$ y se mezclan ambos redondeos como antes. Queda (A11).

### 3.2. El margen del óptimo

El techo afín de §1 implica para cada tipo
$$
 a+p d-m v(p)\le C(\sqrt{m(1+r)}+1+r).
$$
Por concavidad de la raíz y la restricción de coste se obtiene
$$
         S_*\le C(\sqrt{L(N+B_h)}+N+B_h)=o(\alpha L).
$$
En cambio $S_*/h\to\infty$.
Basta mezclar la primera opción con $X=0$ y una fracción $A h/(\alpha L)=o(1)$ de (A11), con $A$ fijo arbitrariamente grande. El coste es $o(B_h)$ y el premio compensado $\ge c_0 A h-o(h)$.

Por el mismo argumento, para cada $C$ fijo y $h$ grande **no existe mezcla** con
$$
         |X|\le C h,\qquad Y\ge S_*-C h,\qquad
                              C_{\rm tot}\le 0.95 B_h .
 \tag{A12}
$$
De existir, corregimos $X$ a cero mezclando una proporción $|X|/(\epsilon L+|X|)$ de la opción barata con velocidad desplazada en sentido opuesto. Se pierde $O_C(h)$ en $Y$ ya que el techo anterior sirve sin exigir $X=0$ y la nueva opción aporta $\ge-C'L$. El coste añadido es $o(B_h)$. Si $Y$ todavía no excede $S_*$, la misma proporción $A h/(\alpha L)$ de (A11), con $A$ suficientemente grande según $C$, lo hace exceder, pues $S_*=o(\alpha L)$. El coste final cabe en $B_h$, contradicción.

### 3.3. Realización y prohibición

Tomemos $S=S_*-h$. La mezcla óptima existe por finitud y se puede escribir con a lo sumo cuatro tipos conservando $(\bar d,\bar a,\bar r)$. Si hay más se modifica el vector de pesos en una dependencia entre los vectores $(1,d,a,r)$ hasta anular uno sin volver negativos los restantes. Sean $w_i$ los pesos. Reservamos al final una duración $R=m\lceil h^{9/10}/m\rceil$, $N'=N-R/m$. Para $l=1,\ldots,N'$ concatenamos en orden fijo los bloques $i$ para los que $\lfloor l w_i\rfloor>\lfloor(l-1)w_i\rfloor$. Se usan consecutivamente, sin pausas, y sólo al final se completan los que falten hasta $N'$ con listas vacías.

Tras el paso $l$ se usaron entre $l-4$ y $l$ bloques y el desplazamiento dista de $l\, c m$ a lo sumo $4J_0$. Dentro de cada paso hay a lo sumo cuatro bloques y el movimiento en cada uno es $\le J_0$. Por tanto la ruta sigue el eje con error $O(J_0)=o(R)$. El coste por independencia temporal es $\sum_i\lfloor N'w_i\rfloor r_i\le B_h$ y el premio acumulado es $\ge N'\bar a-4J_0\ge Lg(c)+S_*-O(R)$. Para terminar, un conector monótono de desplazamiento $cR+o(R)$ en la última duración $R$ tiene probabilidad $1-o(1)$ y permanece a distancia $O(R)=o(h)$ del eje. Las estimaciones prueban la primera cota de (A10). El redondeo hacia abajo evita pagar el coste entero de un tipo de peso muy pequeño.

Para una lista de la segunda cota prolongamos por esperas hacia fuera hasta cortes múltiplos de $m$, sin salir de $[0,L]$. Casi seguramente no hay puntos en los cortes y se preservan todos los certificados. Quedan $n\le N$ bloques, desplazamiento $D'$ con $|D'-cnm|\le C h$ y premio $P'$ con
$$
                   P'+pD'-nmv(p)\ge S_*-C h .
$$
Se usó $m=o(h)$. Hay sólo un número polinómico en $h$ de elecciones de los dos cortes y los dos sitios, que pertenecen a una caja de radio $O(L)$.

Para cada elección la probabilidad de una lista así, sin restricción intermedia, es $<e^{-0.90B_h}$. De lo contrario podemos imponer además largo $\le C L$ por el cono perdiendo como mucho un factor dos. Se registran $(j,d,a)$ de cada bloque, por ahora sin recortar $j$. Hay a lo sumo $(1+C'L)^{3N}$ registros, con logaritmo $o(B_h)$.
A registro fijo los empalmes están determinados y las probabilidades se multiplican. Por unión algún registro tiene coste total $\le0.92 B_h$. Para $j>J_0$ el cono da $r\ge j\log(j/(4\mathrm e m))\ge c_1 j\log h$. Sustituir esos bloques por listas vacías cuesta $\le C B_h/\log h=o(h)$ en desplazamiento y en premio y no aumenta el coste. Completando los $N-n$ bloques con la mezcla barata de media $cm$ y dando peso $1/N$ a cada bloque obtenemos precisamente una mezcla como en (A12), imposible. El caso $n=0$ está excluido porque $S_*/h\to\infty$.

El suceso para cada elección es creciente por adición de marcas y certificado por la lista. La ocurrencia disjunta de dos listas cuesta por §1 a lo sumo $e^{-1.80B_h}$ por elección. La unión polinómica da (A10). Nunca se prohibió a una lista de esa cota salir del tubo, ni siquiera en un retorno a una columna ya visitada.

## 4. El contacto a controlar

Se da el enunciado para dos destinos y se incorporan desde el inicio las dos familias necesarias más adelante. Sea $q$ de un compacto $K\Subset(-r_*,r_*)$ cuya ampliación con margen y reflexión se permiten en los insumos. Una misma regla, $U$ o $V$, evoluciona desde un dato determinista $f$ en fecha $a\le0$ que cumple
$$
         f_{k-1}-f_k\in[q-\delta_0,q+\delta_0]\quad(k\in\mathbb Z).
$$
El número $\delta_0>0$ se elige pequeño según el margen. Se admiten así $f_k=-qk$ y $f_k=-qk-\psi(k)$ con constante de Lipschitz de $\psi$ suficientemente pequeña. Para $U$ también probaremos las cotas de peso uno en equilibrio minimizante. Tomamos un horizonte de integración $[-T,0)$, $T$ arbitrario finito, y si el inicio es finito se exige $u\ge a$.

### 4.1. Precios y déficits

Dos conjuntos finitos no vacíos de sitios de lectura a tiempo cero están separados en espacio, uno enteramente a la izquierda del otro. Los sumandos de premio en cada grupo son enteros salvo una constante de grupo, sin cota de signo ni de amplitud. Para dos sitios cualesquiera esto incluye precios reales. Escribimos $F,G$ para los dos máximos de las alturas terminales más sus premios respectivos, incluso con una sola etiqueta en cada familia. En cada corte fijo $u<0$ usaremos los dos precios
$$
 P_k=\max_{x\in A}\{K_{u,0}(k,x)+f_x^A\},\qquad
 Q_k=\max_{y\in B}\{K_{u,0}(k,y)+f_y^B\}.
$$
Ambos son del futuro estricto del corte, de soporte finito, y se tiene $F=\max_k(h_k(u)+P_k)$, $G=\max_k(h_k(u)+Q_k)$. En lo que sigue, los términos sin acceso valen $-\infty$.

Fijados $d\in\mathbb Z\setminus\{0\}$, $i\in\mathbb Z$, $j=i+d$, consideremos
$$
 \begin{aligned}
 J_i&=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\\
 D_i&=\max_k(h_k(u)+b_{i,k})-h_i(u)
      =\max(F-P_i,G-Q_j)-h_i(u).
 \end{aligned}
$$
En la regla clásica para $d=1$ y el primer grupo a izquierda también necesitamos
$$
 D'_i=\max_k(h_{\iota_i(k)}(u)+b_{i,k})-h_i(u),\qquad
                 \iota_i(k)=k+\mathbf1_{\{k>i\}} .
$$
Son no negativos en $J_i$. La referencia única $h_i$ es importante para el retroceso.

Se permite una función acotada $\Omega\ge1$ con $\Omega(x+y)\le\Omega(x)e^{C_\Omega\sqrt{|y|}}$ y un número fijo $\rho$. Para $a\in[a_0,0]$, $a_0$ fijo, usamos
$$
 \omega_i=\Omega(Q_j-P_i+\rho),\qquad
 X=G-F+\rho,\qquad \mathfrak M=\sup_{a\in[a_0,0]}\mathbb E\Omega(X).
$$
Se mantiene $f$ al variar la fecha inicial. Para equilibrio tomamos $\Omega=\mathfrak M=1$. Definimos la medida
$$
 \Lambda_a(Y)=\frac1{\mathfrak M}\int_{[-T,0)\cap[a,0)}
        \mathbb E\sum_i\mathbf1_{J_i}\omega_i\,Y_i(u)\,du
$$
y en equilibrio se integra en todo $[-T,0)$. Escribimos los sucesos por sus indicadores y omitimos el subíndice $a$ cuando no haya ambigüedad. La cota dependerá de $C_\Omega$ pero no del supremo de $\Omega$, las fechas, los grupos, sus cardinales, los premios, $\rho$ ni la distancia $|d|$.

### 4.2. Afirmación

Para $x\ge0$ fijamos $w(x)=\exp(x/\log^{100}(\mathrm e^{201}+x))$, creciente y submultiplicativa frente a sumas porque el exponente dividido por $x$ decrece. Dado $\gamma>0$ suficientemente pequeño y luego $\delta_0<\gamma/8$, sea
$$
        B_k(u)=\sup_{m\in\mathbb Z}
           (|h_{k+m}(u)-h_k(u)+qm|-\gamma|m|)^+.
$$
Con $D=D_i$ o $D'_i$ en sus dominios respectivos y $z\ge0$ probaremos
$$
                     \Lambda(D\le z)\le Cw(z+|d|).
 \tag{A13}
$$

Dado $L\ge1$, sea $E=E(i,u)$ con probabilidad condicional $\le\epsilon$ dados el futuro de $u$ y el pasado hasta $u-L$ en $J_i$. Al faltar edad se condiciona en la entrada y el futuro y se requiere la misma cota para incluir esos cortes. Para todo $\ell\ge0$ y todo sitio $k$ elegido a partir de $i,u$ y el futuro de $u$,
$$
 \begin{aligned}
 \Lambda(D\le z,E)
      &\le C w(z+|d|) w(CL)\sqrt\epsilon,\\
 \Lambda(D\le z,\ u-a\ge\ell,\ B_k(u-\ell)>x)
      &\le C w(z+|d|) w(C(1+\ell))e^{-c x}\quad(x\ge0).
 \end{aligned}
 \tag{A14}
$$
En equilibrio la edad se entiende infinita. Los tres controles valen al integrar hasta cualquier corte temporal menor que el terminal y, por monotonía de integrales, para todo el pasado en equilibrio.

### 4.3. Orden de clases y conteo

En $J_i$ hay un nivel $l$ en la única clase de residuos $f^B_y-f^A_x+\mathbb Z$ de los premios relativos, con
$$
                    Q_i-P_i\le l<Q_j-P_j .
 \tag{A15}
$$
Se admiten extremos infinitos. Las filas viables se clasifican según $P_k\ge Q_k-l$ o $P_k<Q_k-l$, clases F y G respectivamente. Si los destinos de F están a izquierda, sus filas preceden a las de G por (1.4) y su extensión de §1. En efecto, en una inversión se eligen los destinos ganadores y se intercambian las conexiones, contradiciendo la desigualdad estricta en G al sumar las dos comparaciones. Con el otro orden se invierten los papeles espaciales. A nivel y corte fijos hay a lo sumo $|d|$ índices con (A15), aun con huecos en el soporte.

Denotemos por $M_l^F(u),M_l^G(u)$ los máximos de $h_k(u)+P_k$ y $h_k(u)+Q_k$ sobre las filas de su clase, con vacío a $-\infty$. Son no decrecientes en $u$, acotados por $F$ y $G$. Al seguir la continuación óptima al grupo propio se conserva la clase en cada corte. Una comparación contraria en el corte siguiente se transmitiría al inicial anteponiendo el prefijo usado, y la altura verdadera en el nuevo corte domina la de ese prefijo. La afirmación vale antes y después de cada marca con la convención del capítulo 01.

Si $D_i\le z$, se puede elegir $l$ en (A15) tal que
$$
    |l-(G-F)|+|Q_j-P_i-(G-F)|
                    \le C(1+z+|h_i(u)-h_j(u)|).
 \tag{A16}
$$
En efecto $F-P_i-h_i\in[0,z]$, $G-Q_j-h_i\in[h_j-h_i,z]$, $Q_i-Q_j\le z$, $P_j-P_i\le z+h_i-h_j$. Basta elegir el nivel permitido más próximo a $Q_j-P_i$, pues los extremos finitos de (A15) están en la clase de residuos y el redondeo cuesta a lo sumo uno.

## 5. Retirar un intervalo bajo la selección por déficit

Primero tratamos sólo datos $f$ con gradientes en la banda, a fecha inicial finita. El retroceso se demostrará simultáneamente para $D_i$ y $D'_i$, fijando una de las dos opciones. Usaremos las comparaciones de rectas siguientes tanto en la ley ordinaria como en la medida seleccionada.

### 5.1. Testigos que consultan únicamente relojes

Para $x$ suficientemente grande y un desplazamiento $m\ne0$ sea $n=\lceil x+|m|\rceil$, $s_j=2^j n$ para $j\ge0$. A una fecha determinista, la violación de la envolvente de tolerancia $x$ para ese $m$
está cubierta por pruebas en las últimas $2s_j$ unidades o en la edad disponible si es menor, de probabilidad ordinaria por índice
$$
                  \le C(1+s_j)^C e^{-c s_j/(j+1)^{16}}.
 \tag{A17}
$$
Estas pruebas son de los relojes en el intervalo indicado, con posiciones y edades fijadas antes de observarlos.

En efecto, por orden basta comparar con las rectas exteriores de precios $q\pm\delta_0$. Para $V$, una recta coincide salvo constante con su imagen por $\mathcal L$ y en la diferencia entre dos posiciones de $\mathcal L h$ basta encerrar las dos diferencias de $h$ con ambas posiciones trasladadas cero o una unidad. Esto reduce a la regla clásica. Para el signo superior de las sumas de gradientes de izquierda a derecha tomamos
$$
                p_j=q+\delta_0+\frac{\gamma}{4(j+1)} .
$$
Por (A2) la diferencia $v(p_j)+v(p_{j+1})-2v((p_j+p_{j+1})/2)$ es $\ge c(j+1)^{-8}$ y lo mismo vale al sustituir $p_{j+1}$ por $q+\delta_0$, por convexidad.

Para cada arista comparemos la recta de precio mayor $p=p_j$ iniciada $s=s_j$ antes de la lectura, hacia el sitio derecho, con la de precio menor $p'$ iniciada $S\in[s,2s]$ antes, hacia el izquierdo. En los últimos $s$ los óptimos con premios $P,P'$ y desplazamientos $d,d'$ satisfacen
$$
 P+pd\ge sv(p)-e,\qquad P'+p'd'\ge sv(p')-2e
$$
salvo el coste de (A17), con $e=c s/(10(j+1)^8)$. Para la segunda se descuenta del piso a duración $S$ el techo del prefijo a precio $p'$ en todos los sitios del corte a distancia $\le C_0 S$ del destino, pagando el exceso de alcance por el cono.
A la vez se imponen en ambos destinos los techos a precio medio con tolerancia $e$. Todo se sigue de (1.10). Al sumar,
$$
      (p-p')(d-d')/2\ge c s/(j+1)^8-5e .
$$
Esta ventaja da $d-d'>1$ para $n$ grande pues $\inf_j 2^j/(j+1)^8>0$. Las rutas invierten el orden, y el intercambio de continuaciones prueba que el gradiente de la recta de mayor precio y edad más corta domina el otro.

Usamos sucesivamente $p'=p_{j+1}$ a edad $2s_j$ hasta la última comparación, donde se toma $p'=q+\delta_0$ a la edad real. La unión sobre las $|m|$ aristas sólo cambia el polinomio de (A17). La suma en la recta de precio $p_0$ a edad $n$ difiere en media de $q|m|$ en menos de $\gamma|m|/2$. Su fluctuación superior de tamaño $x+\gamma|m|/2$ tiene probabilidad $\le C e^{-c n}$ por (1.9) en los dos sitios. Si la edad es menor que $n$ sirve directamente la recta exterior a esa edad. Para el signo opuesto se refleja la regla clásica. Esto demuestra (A17). Al sumar en $j,m$, usando $2^j/(j+1)^{16}\ge c'2^{j/2}$, resulta también la cola ordinaria $\Pr(B_k>x)\le Ce^{-cx}$ a toda edad determinista.

### 5.2. Dos supremos finitos

Fijamos todos los datos salvo la fecha de inicio $a\in[a_0,0]$ y los niveles. Ponemos
$$
 \mathcal A=1+\sup_{a,z}
                \frac{\Lambda_a(D\le z)}{w(z+|d|)},\qquad
 \mathcal H=1+\sup_{a,z,x}\frac{e^{\theta x}
                   \Lambda_a(D\le z,\ B_i(u)\ge x)}{w(z+|d|)} .
$$
En ambos supremos $a$ recorre $[a_0,0]$ y los niveles $z,x$ son no negativos. Para $\theta>0$ suficientemente pequeña son finitos. En efecto las filas viables están en la unión de los conos de los destinos, de tamaño integrable a datos fijos, $\Omega$ está acotada y el perfil en $u$ es independiente de esos conos. Basta la cola ordinaria de §5.1.

**Falta de edad.** Retenemos los precios del futuro y ponemos directamente la entrada $f$ en $u$, denotando por superíndice cero las lecturas correspondientes. Para peso y futuro fijos se tiene
$$
 \sum_i\mathbf1_{J_i,D^0\le z}\omega_i
    \le C |d|(1+|d|+z)\exp(C\sqrt{1+|d|+z})\Omega(X^0).
 \tag{A18}
$$
La diferencia entre $D_i^0$ y $(D'_i)^0$ cuesta a lo sumo una constante por la banda de gradientes. En (A16) la distancia entre las dos alturas es $\le C|d|$, lo que limita el intervalo de niveles y el cociente de pesos. Cada nivel permite $\le |d|$ filas.

Para $u-a<L$, si el largo máximo de lista hacia $i$ desde el inicio es $\le m$, se tiene $h_i(u)-f_i\le C(1+m)$ y $D^0\le D+C(1+m)$ por monotonía de todas las alturas. Usamos la primera clase de largos hasta $m_0=\lceil C_0 L\rceil$ y las siguientes $(m/2,m]$ con $m=2^j m_0$, $j\ge1$. Condicionalmente al futuro la probabilidad de la clase junto con $E$ es $\le\sqrt\epsilon$ en la primera y $\le C\sqrt\epsilon e^{-cm}$ en las otras por el cono y el mínimo con $\epsilon$. Se aplica esto para cada $i$ de la lista de (A18) con tolerancia $z+C(1+m)$.
Como $\mathbb E\Omega(X^0)\le\mathfrak M$ y el intervalo integra a lo sumo $L$, queda para esas edades la primera cota de (A14). Se usó que $(1+y)^C e^{C\sqrt y}\le C' w(y)$ con cualquier $C$ fijo.

**Edad suficiente.** En las últimas $L$ unidades usamos las mismas clases de largos hacia $i$. En la de cota $m$ el aumento de $h_i$ es $\le C m+B_i(u-L)$. Por monotonía, el déficit con los **mismos precios futuros**, incluido el mismo traslado en $D'_i$, aplicado al perfil de $u-L$ es a lo sumo $z+C m+B_i(u-L)$ en $D\le z$. Esta condición es observable con el pasado hasta $u-L$ y el futuro de $u$. Dada esa información, valen las cotas de probabilidad de las clases con $E$ del párrafo anterior.

Para integrar la condición se separa $B_i(u-L)\in[k,k+1)$, $k$ entero no negativo. El perfil más antiguo tiene la ley del perfil a $u$ con la misma entrada iniciada en $a+L$. Este nuevo inicio está en $[a_0,0]$ cuando hay tales cortes y no depende de $u$. El precio, el peso, $J_i$ y $b_{i,k}$ vienen del futuro independiente y no cambian. Así, antes de multiplicar por la probabilidad anterior, el coste de la condición es
$$
 \mathcal H\sum_{k\ge0} w(z+|d|+C m+k+1)e^{-\theta k}
                  \le C_\theta\mathcal H w(z+|d|)w(C m).
$$
Sumando las clases y añadiendo las edades cortas se obtiene
$$
      \Lambda(D\le z,E)\le
          C_\theta \mathcal H w(z+|d|) w(CL)\sqrt\epsilon.
 \tag{A19}
$$

### 5.3. Cierre del segundo supremo

Aplicamos (A19) a cada prueba de (A17) a fecha $u-\ell$, con $L=\ell+2s_j$.
La prueba se acorta a la edad disponible cuando falta tiempo. La elección de $k$ por el futuro estricto de $u$ es admisible porque la probabilidad de fallo se controla uniformemente en el sitio y depende una vez fijado sólo de los relojes en esa duración. Separando $w(C(1+\ell))$, los demás costes se absorben porque para $n\to\infty$, uniformemente en $j$,
$$
      (1+s_j)^C w(C s_j)
             \le \exp\{o(1)s_j/(j+1)^{16}\}.
$$
Basta $\log s_j=\log n+j\log2$ y $100>16$. La suma en $j,m$ da la segunda cota de (A14) con factor adicional $C_\theta \mathcal H$ y tasa $c>0$ independiente de $\theta$. La misma cota vale con $\ge x$ cambiando la constante.

Elegimos $\theta<c$ y en esa cota tomamos $\ell=0$, $k=i$. Para $x\ge x_0$ grande el cociente del segundo supremo se acota por $\mathcal H/2$. En el resto se paga $e^{\theta x_0}\mathcal A$. Resulta $\mathcal H\le C\mathcal A$. Así ya se dispone de (A14) con un factor $\mathcal A$ para cada uno de los dos déficits por separado.

## 6. Un bloque disponible antes del contacto

Cerramos primero $\mathcal A$ para $D_i$. Fijemos
$$
      0<d_0<d_1<d_2<1,\qquad
       \max_{q\in K}|q|<R(d_0),\qquad [-d_2,d_2]\Subset\mathcal I .
$$
Esto es posible por la continuidad y el recorrido de $R$. Tomemos $p$ entre $\max_K |q|$ y $R(d_0)$. Por convexidad, $v(r)-d_0r$ decrece estrictamente hasta su único minimizador $R(d_0)$. Por simetría y compacidad existe $\Delta>0$ tal que
$$
                (p-\sigma q)d_0-v(\sigma p)+v(q)\ge\Delta
                                     \quad(\sigma=\pm1).
$$
Así para toda pieza de duración $s$ hacia $y$ y desplazamiento $n$,
$$
 P+qn-sv(q)\le E_s(y)-\Delta s\,\mathbf1_{\{|n|\ge d_0s\}},
 \qquad \mathbb E e^{\theta E_s(y)}\le C e^{C\theta^2 s}
                          \quad(0<\theta\le\theta_0).
 \tag{A20}
$$
Aquí $E_s(y)$ es la parte positiva del mayor exceso afín a $q,p,-p$. La primera desigualdad compara con el precio del signo de $n$. La segunda usa (1.9), $m_r(s)\le sv(r)$ y, para $V$, (A3).

Tomamos $h=h_0+z+|d|$, $h_0$ grande, y fijamos
$$
 L=h^{11/10},\qquad \mathcal R=\lceil e^{\sqrt h}\rceil,\qquad
 t_*=a_1h,\qquad B=L+2a_2 h,\qquad
 m=\lfloor\mathcal R/B\rfloor,\qquad S_0=mB+t_*.
$$
Los números $a_1,a_2$ son constantes suficientemente grandes según $d_0,d_1,d_2$. Un **error** será una contribución en la medida $\Lambda$ sobre $D_i\le z$ de a lo sumo
$$
                     C\mathcal A\, w(z+|d|)e^{-c h}.
 \tag{A21}
$$
Por el control de §5, pruebas de duración $O(h)$ con probabilidad de fallo $\le C e^{-c h}$ cuestan errores, al igual que $B_k(u-\ell)>\epsilon h$ con $\ell=O(h)$ y $\epsilon>0$ fija. En duraciones $\le2\mathcal R$ bastará probabilidad
$$
                     \le C\exp(-c\mathcal R h^{-1/5}).
 \tag{A22}
$$
En efecto $\log w(C\mathcal R)\le C'\mathcal R h^{-50}$. Esto admite una unión de cualquier potencia fija de $\mathcal R$. Lo mismo vale para la envolvente con umbral y duración de orden $\mathcal R$.

Quitamos $B_i(u)>h$ por (A21). Para las edades $u-a<S_0$ usamos (A16) con $|h_i-h_j|\le C h$. Por el conteo de niveles y de filas la suma de pesos por corte es $\le C |d|h e^{C\sqrt h}\Omega(X)$. Tras integrar y dividir por $\mathfrak M$ queda $\le C(1+\mathcal R)^C$. Importa usar aquí el peso terminal en la edad efectiva. La función $w(C S_0)$ sería demasiado costosa.

### 6.1. Tramo final y bloques de velocidad interior

En las edades restantes elegimos mediblemente una ruta óptima $\chi$ hasta $i$ desde las alturas en $u-S_0$. Cada prefijo da la altura verdadera y cada segmento realiza el núcleo entre sus puntas. Afirmamos que fuera de errores

1. En el tramo final de longitud $t_*$ su posición inicial $y_*$ dista $\le d_0t_*$ de $i$, se puede alcanzar $j$ desde $y_*$ en esa duración y el premio del tramo vale $\le C h$.
2. En los $m$ bloques consecutivos de duración $B$ que lo preceden, a lo sumo $m/4$ tienen velocidad de módulo $\ge d_0$. Todos los cortes están en radio $C\mathcal R$ de $i$.

Para $s=t_*$ o $s=mB$ y destino final fijo $y$ en ese tramo, todo óptimo desde las alturas verdaderas tiene
$$
                     P+qn-sv(q)\ge-\Delta s/8
 \tag{A23}
$$
salvo errores. Por el cono bastan orígenes en radio $D_0 s$ de $y$, con $D_0$ fijo grande. La oferta de desplazamiento más próximo a $s v'(q)$ tiene premio corregido $\ge-\epsilon s$ por el piso de §1 y el margen de dirección.
En la entrada del tramo la oscilación respecto de la recta anclada en $y$ es $\le(\gamma D_0+\epsilon)s$ salvo la excepción $B_y>\epsilon s$. Se toma $3\epsilon+2\gamma D_0<\Delta/8$, fijando así el margen para §5. Las fechas de entrada son $u-t_*$ y $u-S_0$. En el segundo caso probamos todos los $O(h)$ sitios posibles de llegada en radio $D_0t_*$, antes de elegir $y_*$.

En el último tramo (A20) y (A23) excluyen velocidades de módulo $\ge d_0$ salvo fallo exponencial en $h$. Elegimos $a_1$ con $d_0+1/a_1<d_1$. El conector monótono hacia $j$ está disponible para cada uno de los sitios permitidos salvo fallo de igual tipo y el cono da el techo del premio. En el tramo largo el cono da las posiciones permitidas. A secuencia fija de posiciones de los $m+1$ cortes los $E_B(y)$ son independientes por ser de bloques temporales distintos. Por (A20) con $\theta$ fijo pequeño, la probabilidad de que su suma supere $\Delta m B/8$ es $\le C e^{-c m B}$. La unión sobre $(C\mathcal R)^{m+1}$ elecciones conserva (A22) porque $\log\mathcal R=o(B)$. Sumando la primera cota de (A20) y usando (A23) para el tramo largo se obtiene el número de bloques de velocidad interior.

### 6.2. Pruebas en un bloque

Fijemos una pareja de sitios $x,y$ a los extremos del bloque $[v,v+B]$ con $|c|=|(y-x)/B|\le d_0$. Redondeamos las posiciones de la cuerda a $x',y'$ en los cortes $v+a_2h,v+B-a_2h$. En ese intervalo central de largo $L$ la nueva velocidad $c'=(y'-x')/L$ satisface $|c'-c|\le1/L$ y $|c'|\le d_1$.
Denotemos por $\mathcal B$ la región de relojes a distancia $\le h+2$ del eje corto durante ese intervalo. Usamos dos pruebas, una directa y otra condicional, ambas funciones del bloque.

**Primera prueba.** Se exige $K_{v,v+B}(x,y)\le Bg(c)+h$. En una malla de paso uno desde el primer corte corto, añadiendo su fecha final si hace falta, exigimos pisos de forma con error $h$ desde el inicio largo y hacia el final largo para cada sitio en radio $h+5$ del eje. Al tomar $a_2$ grande las dos velocidades tienen módulo $\le d_2$, aun con los redondeos, porque cada una difiere de $c$ en $\le(h+6)/(a_2h)$. Por §1 y unión polinómica, el fallo es $\le C e^{-c_1 h^{9/10}}$ puesto que $h^2/B\asymp h^{9/10}$. Para un punto real de radio $h+3$ se usa el corte anterior para la llegada y el posterior para la salida, prolongando por esperas. Así cuando $x,y$ son los sitios de $\chi$ se tiene en todo ese tubo, aun en las dos caras de cada marca,
$$
              |h_k(t\pm)-h_x(v)-(t-v)g(c)|\le C_1 h .
 \tag{A24}
$$
En efecto el piso sigue por la conexión desde $x$ y el techo por la prolongación hacia $y$ y $h_y(v+B)=h_x(v)+K_{v,v+B}(x,y)$. La forma en las conexiones se aparta de la duración por $g(c)$ en $O(h)$ por Lipschitz local y el desplazamiento transversal. No afirmamos que la vieja $\chi$ haya estado dentro del tubo.

**Segunda prueba.** En el intervalo central se prohíben los dos certificados de (A10) para la regla usada y dirección $c'$, con $C_*$ que fijaremos en §7. También se prohíbe una lista de más de $C_2L$ marcas que parta en ese intervalo en radio $h+3$ del eje.
Para esta segunda prohibición basta el cono con $C_2$ grande, esperando desde el comienzo en cada uno de los $O(L)$ sitios posibles, de modo que su fallo cuesta $\le C e^{-c L}$. Pedimos que la probabilidad de la unión prohibida, dados los relojes de ese intervalo exteriores a $\mathcal B$, sea $\le e^{-1.4 B_h}$. Por Markov y (A10) la probabilidad de no satisfacer esta prueba es $\le C e^{-0.3 B_h}\le C e^{-c h^{9/10}}$.

**Elección de un bloque.** Para cada secuencia de sitios en los cortes, fijada de antemano, los fallos en los bloques de velocidad interior son independientes. La probabilidad de que en al menos $m/4$ de ellos falle alguna prueba es
$$
             \le 2^m(C e^{-c h^{9/10}})^{m/4}.
$$
Se admite la unión sobre $(C\mathcal R)^{m+1}$ secuencias porque $\log\mathcal R=o(h^{9/10})$, con (A22) como resultado ya que $m\asymp\mathcal R h^{-11/10}$. Esto paga un error. Por §6.1 se puede entonces elegir sobre la ruta observada el primer bloque de velocidad interior que satisface las dos pruebas. Sólo en las secuencias prefijadas se usó independencia.

## 7. Ganar para los dos sitios y cobrar un aumento de clase

Redibujamos los relojes de $\mathcal B$ en el bloque elegido con Poisson ordinario independiente, denotando la imagen por primas. Condicionalmente a todo lo viejo, la travesía de la primera cota de (A10) de $x'$ a $y'$ usa sólo relojes de $\mathcal B$, incluyendo las aristas de $V$. La segunda prueba permite quitar la unión prohibida. Por tanto la probabilidad condicional de éxito es
$$
                       \ge e^{-1.1B_h}-e^{-1.4B_h}\ge e^{-1.2B_h}.
 \tag{A25}
$$

El prefijo hasta $x$, la conexión de $x$ a $x'$, la de $y'$ a $y$ y el resto de $\chi$ desde $y$ quedan disponibles fuera del intervalo sustituido. El premio nuevo del bloque excede al viejo en al menos $S-C h$, por la primera prueba y $|c'-c|\le1/L$. Podemos cambiar el tramo final de longitud $t_*$ para llegar también a $j$ con pérdida $\le C h$ por §6.1. En particular
$$
                 h'_i(u),h'_j(u)\ge h_i(u)+S-C h.
$$
La condición $J_i$, el nivel $l$ de (A16) y el peso $\omega_i$ se conservan, entendiendo que mantenemos el nivel que se había elegido en el ambiente anterior. Sigue satisfaciendo (A15) porque los precios no cambiaron. Como $D_i\le z\le h$,
$$
 M_l^{F\prime}(u)\ge F+S-C_3 h,\qquad
 M_l^{G\prime}(u)\ge G+S-C_3 h.
 \tag{A26}
$$

### 7.1. Primer y último uso, incluidas las llegadas sin premio

Toda ruta nueva que supere el máximo antiguo de su grupo debe usar alguna marca de $\mathcal B$. Sea $k_1$ el sitio justo antes de la primera marca usada de esa región y $k_2$ el sitio justo después de la última, en tiempos $t_1\le t_2$. Tanto $k_1$ como $k_2$ están dentro de radio $h+3$ del eje en sus instantes. El prefijo anterior a la primera y la continuación estrictamente posterior a la última se podían realizar en el ambiente viejo. Por tanto el exceso sobre el máximo viejo del grupo se acota por
$$
     P_{\rm medio}+h_{k_1}(t_1-)-h_{k_2}(t_2)
           \le P_{\rm medio}-(t_2-t_1)g(c')+C_4 h,
 \tag{A27}
$$
con las alturas antiguas. La primera desigualdad usa en la prolongación vieja hacia la misma etiqueta el mismo premio aditivo.
La segunda usa (A24). El premio del tramo intermedio abarca desde la primera marca usada hasta la última inclusive, una vez si coinciden. **Se incluye el recorrido completo entre ellas**, con todos los retornos a la región y las salidas, sea cual sea el premio de cada marca extrema. Un solo uso no puede dar un exceso $S-O(h)$ porque $S/h\to\infty$. Para representar el fragmento con extremo inicial abierto se retrocede ese extremo arbitrariamente poco y se espera hasta $t_1$, aún dentro del intervalo central sin cambiar la lista. Casi seguramente la primera marca es posterior al borde inicial en cada opción prefijada de redibujo. Hay margen para el radio $2h$ de (A10).

Por la prohibición de listas largas y (A27), $F'\le F+C_5 B$, $G'\le G+C_5 B$. En unión con (A16), (A26) y $|h_i(u)-h_j(u)|\le C h$, obtenemos
$$
 \begin{aligned}
     |l-(G'-F')|+|Q_j-P_i-(G'-F')|&\le C_6 B,\\
     M_l^{F\prime}(u)&\ge F'-C_6 B,\qquad
     M_l^{G\prime}(u)\ge G'-C_6 B.
 \end{aligned}
 \tag{A28}
$$

### 7.2. Exclusión de dos clases ya altas

Si en $u-S_0$ los dos máximos de clase en el nuevo ambiente ya alcanzaran respectivamente
$$
                   F+S-(C_3+1)h,\qquad G+S-(C_3+1)h,
$$
seguimos un ganador de cada máximo hacia su propio grupo. Las continuaciones elegidas conservan clases opuestas hasta $u$, por §4.3. En $U$ no pueden usar una marca común, pues terminarían en el mismo sitio tras ella. En $V$ suprimimos toda permanencia derecha de premio cero. En una marca común con sitios distintos tanto antes como después sólo quedarían dos saltos opuestos.
Esto es imposible porque ambas continuaciones son óptimas para el precio combinado $\max(P_k,Q_k-l)$ propagado hasta esa marca. Dos permanencias e intercambio de sufijos aumentarían en uno el premio total, contradiciendo la optimalidad ante ese precio común.

Por (A27) los dos fragmentos entre los usos extremos serían certificados disjuntos de la segunda línea de (A10) con $C_*>C_3+C_4+2$. Las constantes que determinan $C_3,C_4$ son previas a $C_*$. Queda contradicha la prohibición. Por (A26) al menos un máximo de clase aumentó más de $h$ durante $[u-S_0,u]$, admitiendo vacío al inicio. Aun recortando ambos por abajo a su propio valor terminal menos $C_7 B$, $C_7>C_6+2$, alguno de esos incrementos es $\ge1$ por (A28).

### 7.3. Conteo después del redibujo

En una realización ordinaria contemos a $i,u$ si para algún nivel $l$ de la clase de residuos se cumplen $J_i$, (A15), la primera línea de (A28) sin primas y el incremento recortado $\ge1$ de al menos una clase. Sólo se incluyen ventanas con edad suficiente. El éxito de (A25) da esta condición en la imagen. Para $i,u$ fijos había $\le C(1+\mathcal R)^3$ opciones de bloque y extremos enteros en radio $C\mathcal R$. Cada opción determinista sustituye relojes en una región fijada de antemano y conserva la ley ordinaria del ambiente, incluido el peso del futuro estricto. La selección mirando la ruta se elimina sumando sobre las opciones tras aplicar (A25). Por tanto la masa de las pruebas viejas fuera de los errores de §6, multiplicada por $e^{-1.2 B_h}$, se acota por ese número de opciones por la masa de lo contado en una realización ordinaria.

En esta última realización hay $\le C(1+B)$ niveles para **toda** la evolución por el intervalo alrededor de $G-F$ en (A28). A cada nivel y corte hay $\le |d|$ índices, con $\omega_i\le e^{C\sqrt B}\Omega(X)$.
La variación total de cada máximo recortado es $\le C_7 B$ por monotonía. La integral de su aumento sobre ventanas móviles de largo $S_0$ es $\le C_7 B S_0$, pues cada unidad de variación se cuenta a lo sumo durante ese tiempo. Todas las cantidades son medibles por los conos finitos hacia las etiquetas en el horizonte fijado. La cuenta ponderada en el ambiente es así $\le C |d|B^2S_0 e^{C\sqrt B}\Omega(X)$.

Tras promediar, dividir por $\mathfrak M$ e incluir el borde inicial y (A21), queda
$$
 \Lambda_a(D_i\le z)
       \le C(1+\mathcal R)^C e^{1.2B_h+C\sqrt B}
                        +C'\mathcal A\, w(z+|d|)e^{-c h}.
 \tag{A29}
$$
Primero elegimos $h_0$ grande con $C'e^{-c h_0}<1/2$. Después el primer término dividido por $w(z+|d|)$ está acotado uniformemente porque
$$
      \log(1+\mathcal R)+B_h+\sqrt B=o(h/\log^{100} h).
$$
Tomando supremos queda $\mathcal A\le C''+\mathcal A/2$, con $\mathcal A$ previamente finita. Esto prueba (A13) y (A14) para $D_i$.

## 8. La columna omitida y el equilibrio

**Una transmisión.** Para $D'_i$ tenemos por §5 las cotas (A14) con el factor $\mathcal A$ correspondiente a este déficit. Fijemos $L$ grande constante. Las edades $<L$ ya se pagan por (A18) y la cuenta de clases de largo. En las demás, para los mismos precios futuros, sea $k$ el menor ganador del máximo ordinario en el perfil de $u-L$. Su oferta se conserva o mejora en el máximo trasladado del perfil de $u$ si $k\le i$. En caso $k>i$ basta una marca en $k+1$ durante ese intervalo.
El ganador está determinado dados los extremos de (A14), luego el fallo condicional cuesta $e^{-L}$. Exigimos además largo máximo hacia $i$ en ese intervalo $\le C_0 L$ y $B_i(u-L)\le L$. Por (A14) con el factor pendiente, la masa de las excepciones bajo $D'_i\le z$ es $\le C\mathcal A\,w(z+1)w(CL)e^{-c L}$. En éxito $h_i(u)-h_i(u-L)\le C L$ y el déficit ordinario del perfil anterior es $\le z+C L$. Su coste se controla por (A13) ya demostrado, trasladando el inicio a $a+L$ como en §5.2. Así
$$
                  \mathcal A\le C_L+C\mathcal A w(C L)e^{-c L}.
$$
Eligiendo $L$ grande se cierra también el caso trasladado, a todo peso permitido.

**Paso al equilibrio.** Para $U$ y $\Omega=1$ se pueden iniciar las rectas de precio $q$ a fechas $a\to-\infty$. A $u,\ell$ fijos el perfil anclado en $u-\ell$ converge localmente en ley en gradientes al equilibrio. Dados los relojes posteriores, $J_i$ y los precios están fijos. La condición $D<z+1$ es abierta en esos gradientes, pues el soporte futuro y los conos hasta $u-\ell$ son finitos y las operaciones son continuas. También es abierta la condición $B_k(u-\ell)>x$ como unión de desigualdades estrictas. Se aplica el límite inferior de las probabilidades en abiertos y Fatou sobre los relojes posteriores, la suma e integral. De este modo se obtienen (A13) y la segunda cota de (A14), absorbiendo $w(1)$, en el equilibrio. Para la primera cota de (A14), repetimos sólo la retirada de §5.2 con edad siempre suficiente. Tras retirar $L$ se usa la ley estacionaria del perfil en vez de trasladar la fecha inicial, y las dos cotas recién demostradas para sumar los niveles de $B_i$.
En particular no se pasa al límite en el indicador de un fallo condicional arbitrario. Las constantes son uniformes en $T$ y se puede entonces agotar el pasado.

## 9. Insumos efectivos para los otros capítulos

**Altura frente a otra altura.** Para [085] v1 §§4–6 tomamos $U$, $d=1$, la recta, destinos $a<b$ a igual fecha, $n=b-a$, $\rho=qn$, sin premios. Basta
$$
              \Omega(x)=\cosh(\min(|x|,A N)/\sqrt N),\qquad N\ge n,
$$
con $A$ fijo. El logaritmo de coseno hiperbólico es de Lipschitz uno y el cambio de argumento es $\le\min(|y|,AN)/\sqrt N\le\sqrt{A |y|}$. Así $\mathfrak M\le M_n$ de [085] por la prolongación por tangentes y (A13) da (558). Más directamente, (A14) con $D'_i$ ya paga a la vez déficit trasladado y gradiente grande. Si $V_i$ es uno más el máximo del módulo de los gradientes a distancia acotada de $i$, entonces $V_i\le C(1+B_i(u))$ por diferencias. El coste con $D'_i\le C(m+1)$ y $m\le V_i<m+1$ queda bajo $C w(C'(m+1))e^{-c m}$ en nuestra normalización. Esto absorbe cualquier polinomio y $e^{C\sqrt m}$ de la integración en precio de [085] §6.

**Marca de cambio.** Para [087] v1 §2 y [090] v1 §2, primero se retira la marca por (1.5). Al invertir la losa de $V$, el dato de partida es el precio terminal común, permitido por la banda aun con la penalización Lipschitz y con precio reflejado si corresponde. Los dos grupos que ahora son terminales están separados. La condición (602) se lee con $d=1$ o, al intercambiar los grupos y tomar la referencia derecha, $d=-1$, siempre $D_i\le1$ y peso uno.
El número $N$ de marcas de una unidad en las posibles cadenas de índices consecutivamente iguales o vecinos desde la terna de la arista tiene cola $\Pr(N>m)\le Ce^{-cm}$. Para tocar distancia $\lfloor m/10\rfloor$ se necesita una cadena de esa longitud, de coste factorial aun con sitios repetidos. En el resto basta el conteo en $\le m/5+5$ sitios. Esto sirve para cualquier duración menor con edad disponible. Por (A14) el mismo tipo de cola vale en la medida de los cortes con (602), sin el punto impuesto. En edad menor que $\rho\le1$, la cuenta de (A18) integrada en esa edad cuesta $\le C\rho$ usando las clases de largos de una sola unidad. La longitud en el precio de la marca distinguida antes de descartar restricciones es $\le1/8$ por la condición del cambio. Quedan los costes de (603) sin muestrear como ordinario un entorno de una marca elegida a posteriori.

**Otros usos.** Para [088] v1 §§1–2 basta de la parte angular que $v'$ sea continua y de los contactos la consecuencia espacial de [085] y el piso de [087]. En [089] v1 §§2–5 basta lo anterior junto al caso con precio terminal de [087]. En [090] v1 §§2–3 se añaden las dos familias y la ocurrencia disjunta de §1. En [091] v1 §§1–4 y [092] v1 §§1–4, además del control espacial, basta de esta nota la ocurrencia disjunta. En [102] v1 §4 sirve de nuevo el caso $D'_i$, ahora con equilibrio y grupos.

En [103] v1 §2 se necesita el desplazamiento $d$ variable. Al pasar de $u$ a $u'=u+Lh$ se siguen las dos continuaciones estrictas obtenidas al elegir un nivel estrictamente entre $Q_k-P_k$ y $Q_{k+1}-P_{k+1}$. Siguen sin tocarse hasta $u'$ por conservación de la clase estricta en cualquier sufijo óptimo.
En la caja de (751), salvo coste $O(n^{-6})$ por unión en volumen polinómico con el cono y la cola ordinaria de §5.1, sus posiciones tienen radio $C_L h$ alrededor de $k$ y sus alturas difieren en $\le C_L h$, tomando constantes grandes según el volumen. Los déficits de cada oferta respecto de su propio grupo no aumentan al seguir la ruta. Así en $u'$ se tiene $J$ para las dos posiciones y déficit con una sola referencia $\le C_L' h$. Se enumeran $O_L(h^2)$ desplazamientos de ambas respecto de $k$ y se aplica (A14) en la ventana de pasado $2Lh$ de $u'$. Una prueba de relojes en $[u-Lh,u+Lh]$ con probabilidad ordinaria $\le Ce^{-ch}$ a sitio y fecha dados cuesta a lo sumo
$$
 C_L h^2 w(C_L''h)^2 e^{-c h/2}+O(n^{-6})
$$
antes del factor polinómico en $h$ de la densidad. Esto admite $h=C_0\log n$ y errores de potencia, incluso al tomar $c$ pequeño fijo. Para la envolvente se aplica directamente la segunda cota de (A14) antes de mover el corte. En particular se puede reducir $\gamma$ tanto como se necesite para esa prueba. Si se evita [103], se prescinde aquí de todo $|d|>1$. En la vía que sí lo usa, la restricción a $|d|=1$ por sí sola no autoriza este cambio de corte.

### Requisitos que se pueden debilitar

* De (A4) sólo usamos $D=300$ y, más precisamente, que para compactos de velocidades interiores la pérdida angular a distancia $(\log h)^{-250}$ del apoyo supere $h^{-1/400}$. (A4) también implica la continuidad de $v'$ que se usará más adelante. Si se dispone de una prueba más fuerte del módulo se omite §2. La comparación de dos precios en §5.1 requiere una cota en el sentido contrario, la de (A2).

* Si (A2) tiene potencia $P_0$ en lugar de cuatro, el denominador de (A17) usa potencia $4 P_0$. Para $4P_0<100$ no hay más cambios. En general se sustituye $100$ en $w$ por $a>\max(100,4P_0+2)$, se elige la constante dentro del logaritmo con logaritmo $>2a$, se usa $a+2$ en $b_h$ y $a+10$ en $\alpha$. La potencia $250$ de la precisión angular del bloque se cambia por $2a+50$ y basta $D=2a+100$ en (A4). Si esto requiere cambiar los pesos del enunciado posterior, se usan allí los pesos recién elegidos. En las aplicaciones descritas basta siempre $w(Cx)=e^{o(x)}$ con los parámetros fijos.

* El módulo angular de §2 usa el control de orden raíz por logaritmos de (1.11). Si se omite §2, manteniendo (1.9) y (1.10), los usos del piso para una semilla en §§3 y 6 admiten bastante menos. En §3 basta una probabilidad $\ge t^{-C}$ a error $C t^{4/5}$, pues $Nm^{4/5}=O(h^{99/100})=o(h)$ y $m^{4/5}=o(\alpha m)$. Para (A11) las demás pruebas del bloque fallan menos que cualquier potencia por los techos afines y el cono. Se paga sólo $O(\log h)$ adicional. En §6.1 basta fallo exponencial a cualquier tolerancia lineal fija y en §6.2 basta fallo $\le C e^{-c h^{1/4}}$ a error $C h$ en las duraciones de orden entre $h$ y $h^{11/10}$ con margen de velocidad. Para esta última variante se toma $\mathcal R=\lceil e^{h^{1/8}}\rceil$. La unión en §6.2 da (A22) con $h^{-17/20}$ en vez de $h^{-1/5}$ y $\log w(C\mathcal R)=O(\mathcal R h^{-100/8})$ todavía lo absorbe.
El borde inicial aporta entonces el factor $e^{C\sqrt h}$ fuera de la potencia de $\mathcal R$, ya incluido en $e^{C\sqrt B}$ de (A29).

* No se requiere la estimación de contacto integrada sobre todos los precios reales y todas las fechas de lectura de [086] v1 §13.1. Aquí el nivel relativo se cuenta en una sola clase módulo uno y los dos grupos se leen a fecha común. Tampoco se usan travesías de reglas distintas con umbral común, una tasa de gran desviación, su derivada en cero ni un proceso de equilibrio atraído con velocidad cuantitativa para pasar al límite en §8.


## 10. Variante para iniciar la prueba con dos cotas de edad finita

Esta variante elimina aquí la necesidad de probar [030]–[032] y la transferencia cuantitativa al equilibrio de [081] §6 antes de la activación. En §0, en vez de (A1) y (A2), bastan las dos estimaciones siguientes para la regla clásica, ambas desde la recta, con constantes uniformes en los compactos ampliados. Se usa $P\ge1$ fijo y $\ell(t)=\log(2+t)$.
$$
 \begin{aligned}
  \mathbb E |W_t(q;n)-W_t(q;0)|
   &\ge c\sqrt n/\ell(t)^P
        &&(\ell(t)^{P+3}\le n\le c_1 t^{1/6},\ t\text{ grande}),\\
 \|W_t(q;n)-W_t(q;0)\|_{1024}
   &\le C\sqrt n\,\ell(t)^P
        &&(n\ge1,\ t\ge0).
 \end{aligned}
 \tag{A30}
$$
La primera se sigue de (524) de [082] v1 §7 antes de su paso al equilibrio. La segunda es (507) de [081] v1 §§1–5. También basta su versión de [085] v1 §§1–3, obtenida del traslado hacia afuera con truncamiento por edad, antes de usar (558). Esta última opción permite demostrar el control de orden raíz con logaritmos y el posterior sin logaritmos con **la misma** deriva local.

La aplicación de §2.2 usa (3.7), independiente de (A30), y el paso al equilibrio de §8 usa sólo la convergencia cualitativa de (3.3). No necesitamos en esta variante la cola de gradientes del equilibrio en §0. Si se omite §2 porque se dispone de (A4) por otra vía, para este texto queda sólo la segunda línea de (A30) como sustituto de (A2).

### 10.1. El piso de $F(t)$ sin (A1)

Volvemos a §2.1. Sólo necesitamos el piso para $t\in[t_-,t_+]$.
Ahí $\log t\asymp L$ y $u\ge L^{-D}$. Sea $m_q$ la media de la recta y $N=\lceil t^8\rceil$. Para algún $k\in[N,2N)$ entero, $s=kt$, se cumple
$$
                 m_q(s+t)-m_q(s)-t v(q)\le1 .
$$
En efecto al promediar en esos $k$ el lado izquierdo es $\le C\sqrt{Nt\log(2Nt)}/N=o(1)$ por telescopía y (1.10).

En los dos sitios $n$ de §2.1 consideramos $Y_n=h_n(s+t)-h_0(s)+qn-tv(q)$ en esa evolución desde la recta. Sus medias son $\le1$ y la media de su parte negativa es $\le F(t)+C$, usando la semilla desde cero en $s$ y, si falla el acceso, la espera desde $n$. Para esto último basta el fallo exponencial por el margen de velocidad y la segunda norma polinómica en $t$ por (1.2) a edad $s\le C t^9$. Así $\mathbb E|Y_n|\le 2 F(t)+C$. La diferencia entre los dos $Y_n$ es el incremento compensado a edad $s+t$ en distancia $2but+O(1)$, que cae en el rango de la primera línea de (A30). Por traslación y triangularidad queda el mismo piso $F(t)\ge c\sqrt{tu}/\log^P(2+t)$.

### 10.2. Un solo refinamiento para obtener (A2) con potencia seis

Escribamos $\lambda>0$ para el paso de precio, $H=\lambda^{-12}$, $T=\lambda^{-19/2}$, $l=\log(1/\lambda)$. Supongamos que para $\lambda$ arbitrariamente pequeña y algún $q$ interior en el compacto se tiene
$$
             v(q+\lambda)+v(q-\lambda)-2v(q)\le\lambda^6 .
$$
Para $c\in\partial v(q)$ todos los defectos $v(p)-v(q)-c(p-q)$ están en $[0,\lambda^6]$ si $|p-q|\le\lambda$, por convexidad. No se necesita la unicidad de $c$.

**Confinamiento preliminar.** Para $s\le H$, destino fijo $y$ y $|p-q|\le\lambda/2$ fijos, todas las ganadoras de la lectura afín están a distancia a lo sumo
$$
                  R_0=10\lambda^{-7} l^2
$$
del eje de velocidad $c$ por el destino, salvo fallo menor que cualquier potencia de $\lambda$. En efecto se pide la cota inferior $W_s(p;y)-sv(p)\ge -B_0$, con $B_0=\lambda^{-6}l^2$, por (1.10), o por espera si $s<1$. Por el cono podemos restringir todos los sitios a radio $C H$. Para todas las piezas de la losa pedimos el techo $Z_r\le B_0$ en $r=p,p\pm\lambda/2$. Al extender los dos cortes hacia afuera hasta múltiplos de uno o bordes, se paga una constante y bastan $O(H^3)$ pruebas a tolerancia $B_0/2$, de fallo superpolinómico por (1.10). Si en un corte hay desvío $D$ del eje, se paga el prefijo a $p$ y el sufijo a $p\pm\lambda/2$ con el signo del exceso de desplazamiento sobre el de velocidad $c$. El premio total corregido a $p$ es
$$
                       \le 2B_0-\lambda D/2+s\lambda^6 .
 \tag{A31}
$$
Así $D\le R_0$. El argumento cubre las dos caras de los saltos.

**Dos copias.** El máximo corregido sólo por $p$ por desplazamiento y restringido al tubo de radio $R_0$, con piso cero, coincide fuera del fallo con $W_s(p;y)$, que siempre es no negativo.
Su diferencia en cualquier norma fija es despreciable por Hölder y (1.2). Dos copias de este máximo restringido en destinos separados por $\lceil 3R_0\rceil$ son independientes e idénticas en ley. En efecto dependen de regiones disjuntas de relojes, aunque vuelvan a una misma columna. Por Jensen con esas copias, volviendo a los máximos originales en el mismo ambiente y aplicando (A30), para $p_0=1024$,
$$
      \|W_s(p;0)-m_p(s)\|_{p_0}
            \le C\sqrt{R_0}\ell(H)^P
            \le C \lambda^{-7/2}l^{P+1}.
 \tag{A32}
$$

**Sesgo en el horizonte menor.** Para $2s\le H$ componemos dos losas de longitud $s$. La ganancia en media respecto de $2m_p(s)$ no supera la esperanza del máximo de $|W_s(p;i)-m_p(s)|$ de la primera en los posibles sitios $i$ del corte que llegan al destino por la segunda. Hay en media a lo sumo $C(1+s)$ sitios y son determinados por la segunda losa independiente. Sumando las potencias de orden $p_0$ y usando (A32) queda
$$
    m_p(2s)-2m_p(s)\le
                      C H^{1/p_0}\lambda^{-7/2}l^{P+1}.
$$
Para $s\le T$, $s>0$, duplicamos hasta $2^k s\in(H/2,H]$. Al telescopar la última cota con pesos $2^{-j-1}$ y usar (1.10) para el resto, para $|p-q|\le\lambda/2$ obtenemos
$$
 s v(p)-m_p(s)
      \le C H^{1/p_0}\lambda^{-7/2}l^{P+1}
                  + C T H^{-1/2}\sqrt l .
$$
El segundo término es $C\lambda^{-7/2}\sqrt l$.

**Refinamiento y contradicción.** A todas esas edades, el fallo de la cota a dos lados para $W_s(p;y)-s v(p)$ con tolerancia $B_1/2$, $B_1=\lambda^{-29/8}$, cuesta $\le C\lambda^{110}$ por (A32), el sesgo y Markov, ya que $(1/8-12/p_0)p_0=116$. Repetimos (A31) en tiempo $T$ a precio $q$ con tolerancia $B_1$. Ahora $T\lambda^6=\lambda^{-7/2}=o(B_1)$. La unión sobre $O(T^3)$ pruebas deja un fallo $\le C\lambda^{80}$ y el nuevo radio es
$$
                      R_1=10\lambda^{-37/8}.
$$
Repitiendo la comparación de dos copias en segunda norma obtenemos $\operatorname{Var} W_T(q;0)\le C R_1 l^{2P}$. En efecto el coste de reemplazar por el máximo restringido en esa norma es $\le C T\lambda^{20}=o(1)$ por (1.2) en cuarta norma.

Por otro lado la covarianza de $W_T(q;0)$ con el número de marcas del tubo de radio $R_1$ es al menos $T(1-C\lambda^{80})$. Por (1.5) es la integral de las ganancias de inserción, todas no negativas. En el éxito a cada tiempo sin marca hay un sitio del tubo sobre una óptima, donde se puede insertar un cobro. El conteo tiene varianza $\le C T R_1$, luego
$$
         c\,\lambda^{-39/8}=c\,T/(R_1/10)
          \le \operatorname{Var} W_T(q;0)
          \le C\lambda^{-37/8}l^{2P}
$$
ajustando la constante inferior. Es imposible al tender $\lambda$ a cero.

Queda (A2) con potencia seis para todo el compacto, suficiente para §5 pues sólo cambia $16$ a $24$ en (A17). En esta variante se llega a la activación desde (A30) sin estimaciones de la corriente a escala adaptada, sin perfiles a edades infinitas en la comparación espacial y sin la tasa de convergencia al equilibrio de (515). La comparación más precisa de [030] puede entonces hacerse una sola vez, ya con los perfiles a escala raíz sin logaritmos.

