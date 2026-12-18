# 084 · Concavidad estricta y tamaño de los intervalos casi afines

15 de diciembre de 2026, versión 1. BD bilateral clásico con adhesión lateral y relojes ordinarios de Poisson unitarios en la recta. Se cuantifica el argumento de 079 v1 §§1–6 para un intervalo móvil de velocidades y una tangente que puede ser oblicua. Usamos 001 v2 §§1–4, 002 v2 §§1–4, 003b v2 §2, 007 v2 §3, 010 v2 §§1–2, 016 v1 §2, 038 v1 §1, 072 v1 §1 y 082 v1 §8. Para (552) se usan además 030 v1 §1 y 032 v1 §1 con 081 v1. No se presupone una cota de potencia en la varianza ni una estimación sin logaritmos para el equilibrio. De 082 sólo hace falta (525), cuya demostración usa 081 v1 §§1 y 6. El uso de intervalos definidos por la derivada tiene un antecedente en [Fluctuations and curvature in planar first-passage percolation, líneas 1526–1548](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex). El control aquí se obtiene con una martingala de listas y varias franjas en el modelo de Poisson.

## 1. El módulo inverso

Sean $R=-g'$, $\mathcal I$ el abierto de direcciones interiores de 010, $K\subset(-r_*,r_*)$ compacto de pendientes. Para $q\in K$ y $l$ suficientemente grande definimos
$$
 I_q(l)=\{x\in\mathcal I:|R(x)-q|\le e^{-l}\},\qquad
 U_q(l)=|I_q(l)|.
$$
Son intervalos compactos en un mismo compacto de $\mathcal I$, con precios exactos $q\pm e^{-l}$ en sus extremos, por continuidad, monotonía y el recorrido de $R$. Su longitud es positiva. Probaremos uniformemente
$$
              U_q(l)\le \exp(-l^{1/5})\qquad(l\ge l_0(K)).
 \tag{540}
$$
En particular $g$ es estrictamente cóncava en $\mathcal I$ y $v$ es diferenciable en toda pendiente interior. Más abajo se dan las consecuencias en la vertical. El exponente $1/5$ se elige para tener holgura en la prueba.

Las constantes pueden depender de $K$. Un desplazamiento $\Delta x$ de una trayectoria de premio $P$ en duración $s$ recibe a precio $p$ el puntaje $Z_p=P+p\,\Delta x-sv(p)$. No hay recorte del premio en las concatenaciones. En los déficits con lectura $H^+$ se reemplaza por cero la inaccesibilidad. El plano corresponde a $q=0$.

## 2. Elección del intervalo y de la duración

Si falla (540), tomamos una sucesión $L\to\infty$ y $q=q_L$ con $U_q(L)>\exp(-B)$, $B=L^{1/5}$. Dividimos desde $L$ hacia atrás en bloques completos de tamaño $100B$ dentro de $[L/2,L]$. La suma de los descensos de $\log U_q$ es a lo sumo $B+\log 2$. En alguno de esos bloques, de extremo derecho $l$, escribiendo $\beta=e^{-l}$, $[c_-,c_+]=I_q(l)$, $u=c_+-c_-$, $c=(c_++c_-)/2$, resulta
$$
  u\ge e^{-B},\qquad U_q(l-100B)\le(1+C L^{-3/5})u .
 \tag{541}
$$
Sobre $[c_-,c_+]$ se cumple $0\le v(q)-g(x)-qx\le\beta u$, integrando desde un apoyo. Usaremos $b=1/4$ y
$$
 \begin{aligned}
 D(s,n)&=(s v(q)-qn-H^+_{0,s}(0,n))^+,\\
 F(t)&=1+\sup_{\substack{0<s\le t,\ n\in\mathbb Z\\ |n-cs|\le b u s+2}}
                         \mathbb E D(s,n).
 \end{aligned}
$$
Por (441), la regularidad local Lipschitz de $g$ y el coste acotado de los tiempos pequeños,
$$
 F(t)\le C(1+\sqrt t+\beta ut).
$$
Cuando $tu$ es grande tenemos además
$$
                   F(t)\ge c_0\sqrt{tu}/\log(2+tu) .
 \tag{542}
$$
En efecto elegimos $n_\pm$ enteros próximos a $(c\pm bu)t$. Al aplicar la losa al equilibrio de precio $q$ anclado inicialmente en cero, $h_{n_\pm}(t)+q n_\pm-tv(q)$ tienen media cero. La parte negativa de cada uno cuesta a lo sumo $F(t)+C$ en primera media, usando el competidor desde cero. Para la falta de acceso se usan su probabilidad exponencial por el margen en velocidad y las segundas normas crudas $O(1+t)$ por la suma de gradientes y de incrementos unitarios de corriente, de segunda norma acotada por 007 y 010. La diferencia de las lecturas tiene la ley, salvo signo, de $S_{n_+-n_-}^q$ en equilibrio. Esto da (542) por (525).

Consideremos
$$
 t_-=\exp(2l-60B)/u,\qquad t_+=\exp(2l-10B)/u .
$$
Hay $t\in[t_-,t_+]$ y un entero $n$ con $|n-ct|\le but+2$ tales que, con $Q=F(t)$,
$$
 \mathbb E D(t,n)\ge Q/3,\qquad
                F(s)\le 4(s/t)^{1/4}Q\quad(1\le s\le t).
 \tag{543}
$$
Para verlo maximizamos hasta factor dos $\mathbb E D(t,n)/t^{1/4}$ entre $1$ y $t_+$. Por (542) el supremo es al menos $c_1\sqrt u\,t_+^{1/4}/L$, pues los tiempos menores que uno sólo cuestan una constante. Hasta $t_-$ el cociente es $\le C t_-^{1/4}$ y $\sqrt u (t_+/t_-)^{1/4}/L\to\infty$.
El uno y los tiempos pequeños se absorben en (543) por el mismo crecimiento del cociente elegido. En estas escalas
$$
 \theta=Q/(ut),\qquad
 c_1e^{5B}/L\le\theta/\beta\le C e^{31B},
 \qquad Q\to\infty,\qquad \sqrt t/Q\le C L e^{B/2}.
 \tag{544}
$$
Tomemos $M=\lceil L\rceil$ y $p_\pm=q\pm M\theta$. Los apoyos a estos precios están en $I_q(l-100B)$ por (544). Evaluando en el apoyo de $p_\pm$ para la cota superior y en $c_\pm$ para la inferior, obtenemos
$$
 -\beta u\le v(p_\pm)-v(q)-(p_\pm-q)c_\pm
                                 \le C M\theta u L^{-3/5}.
 \tag{545}
$$

## 3. La lista a tres precios

Denotemos por $W_s(p;y)$ el premio desde la recta $-pi$ a $y$ más $py$. Para $0<\lambda\le\lambda_0$ con $\lambda_0$ fijo pequeño tenemos
$$
 \begin{aligned}
 \mathbb E e^{\lambda(W_s(q;y)-sv(q))/Q}
            &\le 1+C\lambda^2 &&(s\le t),\\
 \mathbb E e^{\lambda(W_s(p;y)-sv(p))/(Q\sqrt M)}
            &\le C &&(s\le 2t,\ p=q,p_+,p_-).
 \end{aligned}
 \tag{546}
$$
Las dos estimaciones son uniformes en los destinos. En la segunda se admite asimismo $\max_z(H_{0,s}(y,z)+p(z-y))$ en vez de $W_s(p;y)$. Basta aplicar (220) a $f_i=pi$ para acotar el máximo por el de las lecturas de la recta a $-p$ en tres vecinos del sitio, más una constante uniforme. Sus leyes se reflejan y $v$ es par.
Con una lista $A$ de soporte finito no vacío, sea $V_p(A)=\mathbb E_h\max_i(A_i+h_i)$ con $h$ de equilibrio de precio $p$, anclado en cero. Su evolución traspuesta al revelar los relojes hacia atrás da por 016 §2 la martingala
$$
                   N_s=V_p(A_s)-V_p(A)-sv(p).
$$
Los saltos son no negativos y acotados por $v(p)$ y la tasa de variación cuadrática predecible por $v(p)^2$. El tiempo de interrupción $\zeta$ será la primera vez que el soporte salga del radio $t^2$ alrededor de $y$, desde una lista inicial en ese recinto.

Para cualquier tal lista, si $a\le t$ para $p=q$, o $a\le t/M$ para $p=p_\pm$, afirmamos $\mathbb E|N_a|\le C Q$. Elegimos el entero $d$ más próximo a $ca$. Por traslación de los gradientes y su media,
$$
            \mathbb E_h\max_i(A_i+h_{i-d})=V_p(A)+pd .
$$
Sea $i$ el primer ganador en ese máximo antes de ver la losa. En acceso de $i-d$ a $i$ usamos esa conexión, y en su defecto esperamos en $i$. Así, tras escribir $N_a$ como media en $h$ y aplicar Jensen, la parte negativa en acceso cuesta en media a lo sumo
$$
 F(a)+|a(v(p)-v(q))-(p-q)d|\le C Q,
$$
por (544), (545) y $a\le t/M$ si $p\ne q$. En efecto $|v(p)-v(q)-(p-q)d/a|a\le C M\theta(ua+1)+\beta u a$ es la cota que se usa para la suma con signo. En falta de acceso basta $C(1+a)+|h_i-h_{i-d}|$. A $h$ fijo la probabilidad de falta de acceso es $\le C e^{-c_2a}$ por el margen, también con redondeo.
El máximo del módulo de los gradientes en radio $2t^2+2$ tiene media $\le C\log(2+t)$ por 010 §2 y el límite estacionario. Con el factor $|d|$ y la probabilidad de fallo se paga $O(\log(2+t))=o(Q)$. El caso $a=0$ es directo. La media nula da la estimación anunciada.

Por parada y Jensen el mismo control vale deteniendo en $\zeta$. Se aplica condicionalmente desde cualquier parada anterior, con la lista actual y el tiempo restante, si la duración total del tramo no supera la indicada. Esto usa las marcas frescas hacia atrás y que la cota era para toda lista en el recinto. Tras la salida el proceso detenido es constante. Por la desigualdad maximal y reinicios al cruzar distancias $C_0 Q$ como en 079 §2, con $C_0$ grande cada nueva travesía tiene probabilidad condicional $\le1/2$. El exceso al llegar está acotado por la cota de saltos. Luego cada incremento en un tramo permitido, condicionalmente al comienzo, tiene cola exponencial en unidades $Q$ y media nula. Por Taylor su momento exponencial en esas unidades es $\le1+C\lambda^2$ para $|\lambda|\le\lambda_0$.

Desde una lista que sólo vale cero en $y$, Jensen da $N_s\ge W_s(p;y)-sv(p)$. Para la segunda línea de (546) se usan hasta $2M$ tramos de duración $\le t/M$ con parámetro $\lambda/\sqrt M$. Para quitar la parada, $\zeta\le 2t$ exige una lista de longitud $\ge t^2$ desde el destino. Si $\mathcal L$ es la longitud máxima en $2t$, $|N_s|+|N_{s\wedge\zeta}|\le C(t+1+\mathcal L)$ por la primera norma de un gradiente y los precios de las listas.
La cola factorial de 001 §1 absorbe incluso una exponencial fija de esa cota en $\mathcal L\ge t^2$. Restando el término lineal centrado a las dos exponenciales, el coste de quitar la parada es $o(\lambda^2)$. Esto prueba (546).

## 4. Todos los cortes de una losa

Sea $t/10\le s\le t$ y $x_0$ un centro fijo, posiblemente real. En la losa de duración $s$ hay una variable no negativa $Y=Y(x_0)$ con $\mathbb E\exp(d_0 Y)\le C$ para un $d_0>0$ uniforme, tal que lo siguiente vale para los tres precios, todo $0\le a\le s$ y todo sitio $y$. Para cualquier prefijo de duración $a$ que termine en $y$ al tiempo $a$ y cualquier sufijo que parta de allí y termine al tiempo $s$, cada uno por separado,
$$
  Z_p\le C Q\sqrt M
       \left(Y+\log(2M)+\frac{|y-x_0-ca|}{ut}\right).
 \tag{547}
$$
El extremo opuesto es libre. La estimación vale para ambos lados de las marcas.

Para el prefijo, separamos los tiempos $a$ en intervalos de longitud $d_*=t/M$ y los sitios según el entero $j$ con
$$
               y-x_0-ca\in[jb u d_*,(j+1)b u d_*).
$$
Primero trabajamos en una malla temporal finita determinista. Si algún prefijo en esa celda excede $z Q\sqrt M$, elegimos la primera vez y un sitio y ruta testigos. El tiempo es de parada por lectura directa de la losa. Prolongamos hasta un instante fijo $a'$ una unidad $d_*$ después del extremo superior del intervalo, a la columna entera más próxima a $x_0+c a'+jb u d_*$. La duración adicional está entre $d_*$ y $2d_*$, el desplazamiento dista a lo sumo $bu d_*+1$ del de velocidad $c$.
Por la definición de $F$, (545) y el margen de acceso, condicionalmente a la elección, con probabilidad $\ge1/2$ hay conexión con $Z_p\ge-CQ$. En efecto el déficit medio con piso a $q$ no excede $Q$, y el cambio del centro cuesta $\le C M\theta(u d_*+1)+2\beta u d_*\le C Q$. Se permite completar con relojes exteriores a la losa para esta prueba. Por (546) y Markov a duración fija $\le2t$, el suceso inicial tiene probabilidad $\le C e^{-c_3 z}$.

Para un sufijo se elige la primera vez al leer hacia atrás en la misma celda, se antepone la conexión desde un instante fijo $a'$ una unidad $d_*$ antes del extremo inferior y desde la misma fórmula para la columna. Se usa la versión con origen fijo y destino libre de (546). El tiempo añadido está de nuevo en $[d_*,2d_*]$ y usa sólo relojes todavía no leídos. Sumamos las colas a nivel $C_0(v+\log(2M)+|j|/M)$ para $v\ge0$ y $C_0$ grande, sobre los dos sentidos, tres precios, $O(M)$ intervalos y $j\in\mathbb Z$. Da $Ce^{-c_4v}$. Agotando una malla densa creciente se obtiene (547), pues $|j|/M\le1/M+|y-x_0-ca|/(but)$. Toda lista finita puede leerse acercando el corte por el lado apropiado, con los extremos temporales incluidos. Se toma $Y$ como exceso positivo normalizado de estos supremos en la losa. La prueba por extensión no interviene en su definición. En particular para centros fijos los $Y$ de losas distintas son independientes.

## 5. Seguimiento de las dos velocidades

Sea $\sigma\in\{+,-\}$. Para $L,t,s$ fijos como arriba, al enviar $N$ entero a infinito, con probabilidad tendiente a uno existe una ruta desde cero al entero más próximo a $c_\sigma Ns$ de duración $Ns$, con
$$
 \begin{aligned}
   Z_q&\ge-\beta u Ns-o_N(Ns),\\
   \sum_{k=0}^{N-1}D_k
     &\le C\frac{\log(2L)}{\sqrt L}ut N,\qquad
   D_k=\sup_{0\le a\le s}|X(ks+a)-X(ks)-c_\sigma a| .
 \end{aligned}
 \tag{548}
$$
La primera condición se cumple por (10) y el coste de apoyo de §2. Demostraremos que entonces la segunda se fuerza simultáneamente. Tratamos $\sigma=+$, el otro caso se obtiene por reflexión de los relojes, de las posiciones y de los tres precios.

Codificamos el sitio al empezar la losa $k$ por el entero $i_k$ más próximo a $(X(ks)-c_+ks)/(ut)$ y aplicamos (547) con centro $x_0=c_+ks+i_kut$. Denotamos por $Y_k(i_k)$ la variable correspondiente. Con probabilidad tendiente a uno, simultáneamente para todos los códigos con $i_0=0$,
$$
 \sum_{k=0}^{N-1}Y_k(i_k)
       \le C_1 N+C_1\sum_{k=1}^{N-1}|i_k-i_{k-1}|
       \le C_2\left(N+\sum_k D_k/(ut)\right)
$$
donde la última desigualdad se refiere a cualquier ruta con ese código. Para la primera se usa Markov con $d_0$ y la independencia a código fijo, sumando sobre incrementos enteros con el factor $e^{-d_0 C_1 |i_k-i_{k-1}|}$. Basta $C_1$ grande para contrarrestar las constantes a potencia $N$.

En una losa escribimos $y(a)=X(ks+a)-X(ks)-c_+a$, $d_k=y(s)$ y $Z_k$ el puntaje a precio $q$ de toda esa pieza. En el prefijo usamos $p_+$ y en el sufijo $q$, o al revés. Por (545) y (547),
$$
 M\theta\max(y(a),d_k-y(a))
 \le C Q\sqrt M\big(Y_k(i_k)+\log(2M)+D_k/(ut)\big)
                       +C MQ L^{-3/5}-Z_k .
$$
El máximo de la izquierda, tomado también sobre $a$, es al menos cero y $d_k$. Su doble menos $d_k$ domina $D_k$. Sumamos usando $|\sum_k d_k|\le1$, la primera línea de (548) y la cota de códigos. Como $\theta ut=Q$, al dividir por $M Q$ el término $C M^{-1/2}\sum_k D_k/(ut)$ se absorbe. Queda como cota del promedio de $D_k/(ut)$ una constante por
$$
 \frac{\log(2M)}{\sqrt M}+L^{-3/5}
            +\frac{\beta}{M\theta}+o_N(1).
$$
Por (544) esto da (548), uniformemente en la elección de $s$ en el sentido de que la constante es la misma. El límite $N\to\infty$ es para $s$ fijo.

## 6. Estimación en una franja

Fijamos $\delta>0$ pequeña, $d=\delta t$, $m=\lceil10B\rceil$ y
$$
                         w=bu d/(100m).
$$
En $t/10\le s\le t-d$ consideremos una franja $|X(a)-z-c_\sigma a|\le4w$ para $0\le a\le s$ y el máximo $Z$ de $Z_q$ sobre las rutas que permanecen en ella, con ambos extremos libres. Se usa $-\infty$ en vacío. Para $0<\lambda\le\lambda_0$ fijo, reduciendo si es necesario $\lambda_0$ a $1/4$, afirmamos
$$
                \mathbb E\exp(\lambda Z/Q)\ge1-o(1).
 \tag{549}
$$
Aquí y en adelante el límite es $L\to\infty$ y los errores son uniformes en $s,z,\sigma$.
Primero, incluso imponiendo sólo el intervalo final, esa media es $\le C$. Elegimos la mejor ruta y prolongamos desde su último punto por una losa fresca de duración $d$ hasta el entero más próximo al centro final más $cd$. El conector tiene $|\Delta x-cd|\le b u d+2$ y su factor exponencial a $q$ tiene media condicional al menos
$$
                1-\lambda F(d)/Q-Ce^{-c_5d}
$$
por $e^x\ge1+x$ en acceso. En fallo de acceso el factor es cero. La cota superior para el producto viene de (546), primera línea, en el destino fijo a duración $s+d$.

Para (549) repetimos el conteo de 079 §4 con $w$ móvil. En la ruta de (548) el cociente entre $\sum_k D_k$ y $Nw$ es a lo sumo
$$
                \rho=C_\delta m\log(2L)/\sqrt L=o(1).
$$
En la coordenada $X(ks)-c_\sigma ks$ mantenemos el último centro múltiplo de $w$, inicialmente cero, mientras diste a lo sumo $w$ y si no tomamos el múltiplo más próximo. Hay a lo sumo $2\rho N$ cambios pues se consume al menos $w/2$ desde el cambio anterior. La suma de sus amplitudes en unidades de $w$ es $\le3\rho N$ por la variación más los redondeos. Salvo en a lo sumo $\rho N$ losas se tiene $D_k\le w$. Para cada código, en éstas la ruta queda a distancia $\le2w$ de la línea desde el centro indicado, luego tras una traslación entera cabe en la franja de (549) pues $w\to\infty$. En las excepcionales basta la ventana de destino $\le w$ alrededor del centro siguiente, con la cota anterior. Los códigos, incluyendo la designación de las excepcionales, son a lo sumo
$$
          \exp(C\rho\log(1/\rho)N+o_N(N))
$$
por composiciones de la variación, los signos y la suma de binomiales como en 079 §4. Si $Y=\exp(\lambda Z/Q)$ tiene media menor que uno, la independencia por losas a código fijo y Markov en (548) dan al enviar $N\to\infty$
$$
        0\le C\rho\log(1/\rho)+\lambda\beta us/Q
                            +(1-\rho)\log\mathbb E Y .
$$
El segundo término tiende a cero por (544). Esto prueba (549).

Usemos ahora $m$ copias por traslaciones $j\lceil10w\rceil$, $0\le j<m$, de una franja dada. Son independientes por disjunción en cada instante. Cualquiera admite el mismo conector final hacia el entero elegido para la primera, pues la separación total es $\le bu d$ para $L$ grande, con margen para los radios. Prolongando la mejor de dos, por (546),
$$
        \mathbb E\max(Y_1,Y_2)\le
              \frac{1+C\lambda^2}{1-\lambda F(d)/Q-C e^{-c_5d}} .
$$
Usando $\mathbb E|Y-\mathbb E Y|\le\mathbb E|Y_1-Y_2|=2\mathbb E\max(Y_1,Y_2)-2\mathbb E Y$, (543) y (549) obtenemos
$$
       \mathbb E|Y-1|\le C(\lambda^2+\lambda\delta^{1/4})+o(1).
$$
Las constantes fuera del término $o(1)$ son independientes de la elección de $\delta$ y $\lambda$. Fijamos $\tau=1/100$ y elegimos $\delta$ pequeña, $\lambda=\delta^{1/4}$. Por $1-e^{-\lambda\tau}\ge\lambda\tau/2$ resulta, para $L$ suficientemente grande,
$$
                  \mathbb P\{Z<-\tau Q\}\le1/4 .
 \tag{550}
$$

## 7. Contradicción

Para el entero $n$ de (543) intercalamos tres duraciones $d$ con dos duraciones largas
$$
               s_\pm=(t-3d)/2\ \pm\ (n-ct)/u.
$$
Ambas están entre $t/10$ y $t-d$ eligiendo $\delta$ suficientemente pequeña, por $b=1/4$ y $ut\to\infty$. Trazamos una línea que sigue sucesivamente las velocidades $c,c_+,c,c_-,c$ en las respectivas duraciones. Parte de cero y termina en $n$. En cada parte larga usamos las $m$ copias de la franja de §6 desde esa línea.

Con probabilidad al menos $1-2\cdot4^{-m}$, en cada grupo alguna ruta tiene $Z_q\ge-\tau Q$. Elegidas ambas a partir de las dos losas largas, en las tres losas restantes unimos los extremos prescritos. La distancia de cada desplazamiento a $cd$ es $\le2(4w+(m-1)\lceil10w\rceil)\le b u d+2$. Condicionalmente, por la independencia, los déficits con piso tienen primera media $\le F(d)$ y cada fallo de acceso tiene probabilidad exponencialmente pequeña. En este último caso usamos $D(t,n)\le C t$. Así en el suceso favorable de las franjas la contribución a la primera media de $D(t,n)$ es a lo sumo
$$
                 2\tau Q+3 F(d)+o(1).
$$
Para el suceso restante (441) y el control en segunda norma de 072 §1 con el término de forma $O(1+\beta u t)$ dan $\|D(t,n)\|_2\le C\sqrt t$. Por Cauchy, el coste dividido por $Q$ es $\le C L e^{B/2}2^{-m}=o(1)$ por (544). No se ha condicionado este momento en la falta de éxito. De (543) concluimos
$$
                     1/3\le2\tau+12\delta^{1/4}+o(1),
$$
imposible para $\delta$ elegida suficientemente pequeña. Queda demostrado (540).

## 8. Consecuencias geométricas y temporales

La cota (540) descarta cualquier intervalo de direcciones con $R$ constante en $\mathcal I$. Por la continuidad de $R$ y el orden de los apoyos, el subdiferencial de $v$ es un singleton a precio interior. La derivada $v'$ es continua allí y en cero vale cero por simetría. Para $q$ en compactos interiores, $c=v'(q)$, $0<|h|,|x|$ suficientemente pequeños,
$$
 \begin{aligned}
 |v'(q+h)-c|&\le \exp(-\log^{1/5}(1/|h|)),\\
 0\le v(q+h)-v(q)-ch&\le |h|\exp(-\log^{1/5}(1/|h|)),\\
 g(c)-qx-g(c+x)&\ge (|x|/2)\exp(-\log^5(4/|x|)).
 \end{aligned}
 \tag{551}
$$
La primera cota usa $l=\log(1/|h|)$ y la segunda se integra. En la tercera, para $l=\log^5(4/|x|)$ el intervalo mide a lo sumo $|x|/4$, así el cambio de pendiente en la mitad exterior del segmento ya es al menos $e^{-l}$ en módulo. En particular, si un punto $y$ de un compacto de direcciones con margen satisface $v(q)-qy-g(y)\le s^{-1/10}$ con $s$ grande, entonces $|y-c|\le(\log s)^{-A}$ para cualquier $A>0$ fijo, con umbral uniforme según el compacto y $A$. En efecto basta aplicar la tercera cota a distancia $(\log s)^{-A}$ y usar la monotonía en cada lado del apoyo.

Para el equilibrio y las rectas rigen (168) por (506) y por tanto (182) de 032 v1 §1. Con $\ell=\log(2+T)$, $h=T^{-1/2}\exp(\ell^{1/5}/4)$ se tiene en esa estimación $\omega\le\exp(-(\ell/3)^{1/5})$ a $T$ grande por (540).
Como $\ell^3/h+Th\omega\le C\sqrt T\exp(-\ell^{1/5}/8)$, uniformemente en el compacto para todo $p\ge1$ fijo y $T\ge2$,
$$
 \begin{aligned}
  \|W_T(q;0)-Tv(q)\|_p+\|X_q(T,0;c)\|_p
                    &\le C_p\sqrt T\exp(-\ell^{1/5}/8),\\
                \operatorname{Var} B_T&\le C T\exp(-\ell^{1/5}/4).
 \end{aligned}
 \tag{552}
$$
El tránsito $X$ es el de 030 v1 §1 con el ancla en la posición característica inicial. En la última línea tomamos la entrada plana. La ganancia domina cualquier potencia inversa fija del logaritmo. Para alcanzar una mejora de potencia de $T$ por la misma vía se necesitará controlar $U_q(l)$ por una exponencial en $l$ o un insumo que reemplace esa regularidad.
