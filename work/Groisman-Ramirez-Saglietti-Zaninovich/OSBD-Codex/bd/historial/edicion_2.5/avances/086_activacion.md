# 086 · Activación de contactos y control ponderado de las interfaces

15 de diciembre de 2026, Santiago de Chile, versión 1, candidata para revisión. Estudiamos el BD bilateral clásico y la regla simétrica de pares, con los mismos relojes de Poisson. En §§1–6 demostramos una cota inferior para una travesía de ganancia alta y una cota superior para dos travesías disjuntas. En §§7–12 las aplicamos para estimar los contactos de dos máximos de lecturas, con premios aditivos y con un peso que depende sólo del futuro. En §13 damos la versión integrada en el precio y verificamos (558) de 085 v1 §4.

Los argumentos de tasa, cubierta y redibujo se inspiran en [*Fluctuations and curvature in planar first-passage percolation*, archivo del 13 de diciembre, líneas 480–714 y 1631–1651](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex). Aquí se construyen las conexiones dirigidas, se cambia la intensidad en las permanencias y se estiman los aumentos de los dos máximos de clase de 054. Los argumentos en BD se dan completos.

Insumos de *avances/* con sus versiones de trabajo. *001_insercion* v2 §§1–4, *002_afin* v2 §§1–4, *003b_diferenciabilidad* v2 §2, *004_gradientes* v1 §§3–4, *007_equilibrio* v2 §§1–3, *009_frente* v2 §5, *010_semilla* v2 §§1–2, *013_penalizacion* v2 §1, *018_extincion* v1 §3, *032_apoyos* v1 §§1–3 y *081_separacion* v1 §§1–6. En particular (506) cubre (168) en los compactos ampliados para (184). De *046_vecinas* v1 §§1–2 usamos el entrelazamiento y el orden. Se adaptan *053* v1 §§1–2 y *054* v1 §§1, 6–7. Usamos la ocurrencia disjunta de *003_coronas* v1 §5 y el módulo (551) de *084_cuerdas* v1 §8, que se apoya en (540) de sus §§1–7. No se presuponen (323), (558) ni (559).

## 1. Una travesía en tubo y dos listas disjuntas

Son relojes de Poisson ordinarios independientes de tasa uno en $\mathbb Z$, sin reponer relojes en las visitas repetidas. En cada marca $i$ de la regla clásica $H$ se puede permanecer en $i$ cobrando uno o pasar a $i$ desde $i\pm1$ cobrando cero. En la regla $P$ se sustituye el par $(h_i,h_{i+1})=(x,y)$ por $(\max(x+1,y),\max(x,y))$. Se cobra uno al permanecer en $i$ y cero al cruzar la arista en cualquier sentido o permanecer en $i+1$. Ambas reglas admiten omitir marcas. El premio $Q$ de una lista es el total cobrado, los saltos usados figuran en la lista aun con pago cero. Dos listas disjuntas no usan ninguna marca común. Los núcleos se leen desde semilla en el sitio inicial, sin piso, con valor $-\infty$ en inaccesibilidad.

Sea $\mathcal I$ el abierto de velocidades interiores de 010 v2 §§1–2. Sean $J\Subset\mathcal I$ un compacto de direcciones, $A,M\ge1$ fijos y
$$
 0<\xi<1,\qquad L=h^{1+\xi},\qquad z\in\mathbb Z,\qquad c=z/L\in J,
 \qquad b=(\log h)^{-a}.
$$
Basta $L\asymp h^{1+\xi}$, incluidos redondeos. El tiempo va de $0$ a $L$ y el sitio inicial es cero por traslación. Escribimos
$$
 G(t,d)=t g(d/t),\qquad
 g(c)=\inf_r(v(r)-rc),\qquad
 \mathcal T_D=\{(x,u)\in\mathbb Z\times[0,L]:|x-cu|\le Dh\}.
$$
Para $t>0$ usamos $G$ cuando $|d|\le t$. Fuera de ese dominio no se pide mejorar sobre $-\infty$. Se puede usar allí cualquier centro no negativo, incluso cero. Los tiempos cortos se cubren también por separado en §6.

**Lema.** Para todo $a>0$ fijo, existe un número determinista $S=S(h,L,z,b)$, común a las dos reglas, con
$$
       S/h\longrightarrow\infty,\qquad S/L\longrightarrow0.
$$
Los límites y las cotas siguientes son uniformes en las direcciones de $J$. En particular $2Mh\le S\le G(L,z)/2$ para $h$ grande. Para cada regla se tiene
$$
 \mathbb P\{\exists\ \pi:(0,0)\to(z,L),\
          \pi\subset\mathcal T_1,\ Q(\pi)\ge G(L,z)+S\}
           \ \ge\ \exp(-(1+o(1))b h).
 \tag{560}
$$
En el mismo ambiente consideremos dos listas, cada una para cualquiera de las reglas. Para cada lista $\pi_i$ sean $t_i,d_i$ su duración y desplazamiento. Entonces
$$
 \mathbb P\{\exists\ \pi_1,\pi_2\ \text{disjuntas},\
       \text{sus cuatro extremos en }\mathcal T_A,\
       Q(\pi_i)\ge G(t_i,d_i)+S-Mh,\ i=1,2\}
       \ \le\ \exp(-(2-o(1))b h).
 \tag{561}
$$
Los signos de los errores dan en particular $1.1$ en (560) y $1.7$ en (561). Se puede usar $t_i g(c)$ o $t_i v(r)-r d_i$ con $r$ de apoyo en $c$ como centro de cada tramo. La prueba da (560) dentro de un tubo de radio $o(bh)$, de modo que también se admite ancho total $h$. Para una dirección real fijada de antemano se toma $z$ a distancia $\le1$ de su producto por $L$ y se amplía un poco $J$. La diferencia de centros de forma de la travesía completa es $O(1)$ y el error transversal es $\le1$. El margen que se deja en §6 absorbe ambos.

**Módulo angular.** Por (551), en un compacto interior con margen alrededor de $J$, para $r_c=R(c)=-g'(c)$, todo $D>0$ fijo y $s$ grande se tiene uniformemente
$$
        v(r_c)-r_c x-g(x)\le s^{-1/10}
             \quad\Longrightarrow\quad |x-c|\le(\log s)^{-D}.
$$
En efecto a distancia $\delta=(\log s)^{-D}$ la pérdida respecto del apoyo es al menos $(\delta/2)\exp(-\log^5(4/\delta))>s^{-1/10}$ y es no decreciente al alejarse de $c$ por cualquiera de los dos lados. Esta cota se usa únicamente en §4.

## 2. Tasa de exceso común a las dos reglas

Escribimos $K_t(x,y)$ para cualquiera de los dos núcleos sobre una losa de tiempo $t$. El número de marcas de una lista desde un sitio fijo satisface
$$
  \mathbb P\{\exists\ \text{lista de longitud}\ge j\}
                  \le C_0^j t^j/j!.
 \tag{562}
$$
En efecto se toman las primeras $j$ marcas y se enumeran a cada paso las elecciones del reloj y de permanencia o salto. Para los pares bastan cuatro elecciones. La integral factorial en tiempos ordenados sigue siendo $t^j/j!$ con columnas repetidas. El mismo argumento funciona hacia atrás. Es suficiente para todos los controles de accesibilidad extrema y para escoger un testigo medible entre listas finitas.

Para $K=H$ empleamos en compactos interiores (9)–(10) de *002*. En particular para $t$ grande, $d/t$ en el compacto y una constante uniforme,
$$
    \mathbb P\{H_t(0,d)\ge G(t,d)-C t^{3/5}\}=1-o(1).
 \tag{563}
$$
La desigualdad superior que usaremos, para $|r|$ acotado, es
$$
 \mathbb P\{\exists x:\ K_t(x,y)+r(y-x)>t v(r)+w\}
             \le C\exp[-c_0\min(w^2/t,w)]\quad(t\ge1,\ w\ge0).
 \tag{564}
$$
Para $K=H$ se usa (8) y $m_r(t)\le t v(r)$. Para $K=P$ basta (275) de *046*,
$$
  \max(H_t(x,y),H_t(x,y-1)-1)
       =\max(P_t(x,y),P_t(x+1,y)-1).
 \tag{565}
$$
En efecto la derecha domina $P_t(x,y)$ y la corrección del precio al cambiar $y$ por $y-1$ está uniformemente acotada. La identidad se obtiene entrelazando $U_i$ y $V_i$ con $(L_0 h)_j=\max(h_j,h_{j-1}-1)$, es decir $L_0 U_i=V_i L_0$. Se permite $-\infty$. Para (563) con $K=P$ se reserva una primera duración $\sqrt t$ para alcanzar desde cero tanto cero como uno. Salvo fallo $e^{-\sqrt t}$ hay una marca de la arista cero. En el tiempo restante, (565) garantiza desde alguna de las dos entradas al menos el premio de $H$ desde cero. La forma cambia $O(\sqrt t)$ por Lipschitz local y el margen del compacto. Así (563) vale para ambas reglas.

Para $c$ fijo y cualquier $B>0$ con $Bc\in\mathbb Z$, consideremos
$$
 I_c^K(u)=\lim_{k\to\infty}-\frac1{kB}
       \log\mathbb P\{K_{kB}(0,kBc)\ge kB(g(c)+u)\}.
 \tag{566}
$$
La concatenación independiente da subaditividad de los logaritmos negativos y existencia del límite como ínfimo. Todo umbral finito tiene probabilidad positiva, por ejemplo exigiendo los saltos monótonos en la primera mitad del tiempo y suficientes cobros en el destino en la segunda. El límite es finito, no negativo y no decreciente. Es convexo en $u$. Para $u_1<u_2$ se concatenan $\lfloor\lambda k\rfloor$ periodos tomados en un bloque con umbral $u_1$ y los restantes en otro bloque con umbral $u_2$. La ganancia exigida es al menos la de la combinación con peso $\lambda$ en $u_1$. Pasar al límite prueba convexidad, por lo que hay continuidad. De (563) se obtiene valor cero para $u<0$ y por continuidad también en cero.

La tasa de $H$ es independiente del periodo $B$. Dado otro periodo $B'$, después de $kB$ se completa hasta $mB'$ con $m=\lceil(kB+2)/B'\rceil$ mediante un desplazamiento $c(mB'-kB)$ entero y acotado en tiempo entre $2$ y $2+B'$. El coste probabilístico del conector es acotado para $B'$ fijo y su premio es no negativo. Se compara en $u-\epsilon$ para absorber el tiempo extra, se pasa a $k\to\infty$ y luego $\epsilon\downarrow0$, y se intercambian los periodos.

La misma tasa sirve para $P$. Para pasar de $H$ a $P$ se añade **una** unidad de tiempo al principio del bloque completo de longitud $kB$. Una marca de la arista cero permite utilizar cualquiera de las dos entradas en (565). Para pasar de $P$ a $H$ se añade una unidad al final. Una marca clásica en el destino permite llegar también desde su vecino izquierdo según (565). En ambos casos la probabilidad se multiplica al menos por $1-e^{-1}$. Se completa desde la nueva duración al siguiente periodo con margen de dos unidades como antes. En el límite obtenemos igualdad, sin identificar los dos núcleos trayectoria por trayectoria. Escribimos $I_c$ para la tasa común.

Para $0\le u\le1$, (564) con un apoyo en $c$ da
$$
                        I_c(u)\ge c_J u^2 .
 \tag{567}
$$
Los apoyos están en un compacto de precios reales por coercividad de $v(r)-rc$ en $J$. También $g(c)\ge1-|c|$ por $v(r)\ge\max(1,|r|)$.

## 3. Cambio de intensidad y pendiente inicial

**Cambio local.** Sea $n$ grande y $y$ un entero con $|y-nc|\le1$. Tomemos una región determinista $\mathcal B$ de relojes de volumen $V$ para la medida de conteo por Lebesgue. Supongamos que con probabilidad al menos $e^{-H_0}$ existe un camino clásico de cero a $y$ en tiempo $n$ con premio $\ge ng(c)-C n^{3/5}$ cuya columna de permanencia pertenece a $\mathcal B$ durante al menos $n/2$ unidades de tiempo. Para $C' n^{-2/5}\le\alpha\le1$,
$$
             I_c(\alpha/8)\le C\,\frac{1+H_0+V\alpha^2}{n}.
 \tag{568}
$$
Se selecciona ese camino en el ambiente de base y se añaden marcas independientes de intensidad $\alpha$ en $\mathcal B$. En su traza vertical el conteo nuevo es condicionalmente Poisson de media al menos $\alpha n/2$. Con probabilidad al menos $1/2$ da $\alpha n/4$ o más cobros sin perder las marcas utilizadas antes. Los retornos usan intervalos temporales disjuntos. Las marcas restantes se omiten. Tomando $C'$ grande el premio nuevo alcanza $n(g(c)+3\alpha/16)$. La densidad de la superposición respecto de la ley ordinaria es $e^{-\alpha V}(1+\alpha)^{N(\mathcal B)}$, de segundo momento $e^{V\alpha^2}$. Cauchy da probabilidad ordinaria al menos $\tfrac14 e^{-2H_0-V\alpha^2}$ para ese premio.

Para corregir el redondeo se concatenan $k$ copias de la última conexión y se completa hasta duración $mB$, con $m=\lceil k(n+D_0)/B\rceil$ y $D_0$ fijo tan grande que $\max_{c\in J}|c|+1/D_0<1$. El desplazamiento que falta es $c(mB-kn)+k(nc-y)$ en tiempo $mB-kn\ge kD_0$. Su velocidad queda en un compacto interior y basta alcanzarlo, con probabilidad que tiende a uno por (563). Para $n$ grande $\alpha n\gg1$ absorbe la pérdida fija por copia de $D_0$ unidades de forma y de ganancia. Pasar a $k\to\infty$ prueba (568) con constantes independientes del periodo elegido.

## 4. Una cota de las pendientes secantes

Para cada $F>0$ fijo, uniformemente para $s$ entero grande, afirmamos
$$
 \sup_{c\in J}\ \sup_{0\le x<y\le1/s}
        \frac{I_c(y)-I_c(x)}{y-x}
  \ \le\ (\log s)^{-F}.
 \tag{569}
$$
Tomemos $J_0>F+2$, $D_1>2J_0$ y usemos el módulo angular de §1 con $D=D_1+2$. Escribimos $n=s^4$. Por (562)–(563) y Lipschitz local de $g$, para el entero $y$ más próximo a $nc$ existe, con probabilidad $1-o(1)$, una conexión clásica de longitud a lo sumo $C_1 n$ y premio $\ge ng(c)-C n^{3/5}$. Cortamos el tiempo en bloques de duración $s$, cada uno en $m_0=\lceil(\log s)^{D_1}\rceil$ intervalos de duración $t=s/m_0$.

Con probabilidad al menos $1/2$ existe la conexión de (568) con longitud $\le C_1 n$ y además se cumplen los siguientes controles. Para cada intervalo corto y cada destino en $[-C_1 n,C_1 n]$ se tiene la cota superior afín (564) a error $t^{3/5}$ para el precio $r=r_c$ y para los apoyos $r_\pm$ de $x_\pm=c\pm(\log s)^{-D_1}$. Desde todo sitio de esa caja al comienzo de cada intervalo las listas tienen longitud a lo sumo $C_3 t$. En efecto los tres precios están acotados, y bastan (562) y (564) con una unión polinómica sobre sitios e intervalos. Para la estimación de exceso sólo hacen falta los destinos de los intervalos, sin restringir los orígenes que consulta el máximo afín.

Llamamos malo al intervalo de desplazamiento $d$ de la conexión con $|d/t-c|\ge(\log s)^{-D_1}$. Si el exceso de velocidad es hacia la derecha, la desigualdad a precio $r_+$ y $r_+\ge r$ dan
$$
 Q+r d\le t(v(r_+)-(r_+-r)d/t)+t^{3/5}
 \le t(g(x_+)+r x_+)+t^{3/5}
 <t v(r)-t s^{-1/10}+t^{3/5}.
$$
La última desigualdad es la contrapositiva del módulo de §1. Si es hacia la izquierda se usa $r_-\le r$ y $d/t\le x_-$. El argumento incluye desplazamientos que exceden la velocidad uno, sin evaluar $g$ en ellos. En los demás intervalos basta el precio $r$. La ganancia total más $ry$ es al menos $n v(r)-C n^{3/5}$. Al sumar, la proporción temporal de intervalos malos es a lo sumo
$$
              C s^{1/10}(n^{-2/5}+t^{-2/5}).
$$
Incluso multiplicada por $m_0$ tiende a cero. En consecuencia durante al menos $n/2$ unidades la ruta recorre bloques completos sin intervalo malo. En tal bloque está a distancia $\le s(\log s)^{-D_1}+(C_3+1)t$ de la recta de velocidad $c$ por el punto inicial del bloque. La suma de las desviaciones en los cortes da el primer término y el conteo de marcas da el segundo.

Para cada bloque se registra sólo su sitio inicial, también en los bloques que contienen intervalos malos. La unión de los tubos indicados, uno por bloque, cubre la traza durante al menos $n/2$ y hay a lo sumo $(2C_1 n+3)^{n/s}$ listas de sitios. Alguna cubierta satisface
$$
              H_0\le C(n/s)\log s,\qquad
              V\le C n s(\log s)^{-D_1}.
$$
Tomando $\alpha=(\log s)^{J_0}/s$ en (568) se obtiene $I_c(\alpha/8)\le C(\log s)/s$. Por convexidad y no negatividad, cada secante de (569) está acotada por $I_c(\alpha/8)/(\alpha/8-1/s)$, a lo sumo $C(\log s)^{1-J_0}\le(\log s)^{-F}$, como se afirmó. Este argumento angular usa el apoyo de la dirección macroscópica en la suma, sin hipótesis sobre pendientes de tramos seleccionados.

## 5. De la tasa infinita a una travesía en tubo

El paso siguiente vale para cualquiera de las dos reglas. Sea
$$
    p_h=bh/L,\qquad 0<\tau\le1,\qquad I_c(\tau)=p_h .
$$
En §6 se elige $\tau$. Probaremos que existe una travesía de $(0,0)$ a $(z,L)$, dentro de radio $o(bh)$ y con premio $\ge L(g(c)+\tau)-o(bh)$, con probabilidad $\ge\exp(-(1+o(1))b h)$. Todo error pequeño se controla uniformemente en $c$ y $\tau$ bajo estas condiciones. Sólo se usa que $b$ es una potencia logarítmica inversa fija.

**Bloques temporales.** Póngase
$$
  \beta=(1+\xi)/2,\quad N=\lceil L/h^\beta\rceil,\quad
  m=L/N,\quad D_h=h^{(1-\xi)/4}.
$$
Tenemos $N\asymp m\asymp h^\beta$, $N\log(2+m)=o(bh)$ y $D_h m\asymp h^{(3+\xi)/4}=o(b h/\log h)$. Por (566) con $B=L$, para $k$ suficientemente grande el suceso de conexión de $(0,0)$ a $(kz,kL)$ con premio $\ge kL(g(c)+\tau)$ cuesta a lo sumo $k b h(1+1/\log h)$ en logaritmo negativo. Intersectarlo con longitud de la lista $\le C_4 kL$ cuesta a lo sumo $\log2$ adicional por (562), pues $p_h\to0$. La elección de $k$ puede depender de la dirección y de $h$. Todas las cotas posteriores son independientes de cuán grande haga falta elegirlo.

Dividimos en $kN$ bloques de duración $m$. Registramos para cada uno la longitud de lista $j$, el desplazamiento $d$ y el premio $q$. Son enteros con $|d|\le j$ y $0\le q\le j$. Para la terna definimos
$$
   r(j,d,q)=-\log\mathbb P\{\text{desde cero en tiempo }m
       \text{ hay una lista de }j\text{ marcas, desplazamiento }d
       \text{ y premio }q\}.
$$
Al fijar una sucesión quedan determinados los sitios de empalme y las probabilidades se multiplican por independencia temporal. La cantidad de sucesiones es a lo sumo $\exp(CkN\log(2+m))$. Basta contar composiciones de enteros no negativos con total $\le C_4 kL$ en $kN$ partes para cada una de $j,d^+,d^-,q$, usando $\binom{U+V}{V}\le[e(1+U/V)]^V$. Por unión existe una sucesión con
$$
 \sum d=kz,\quad \sum q\ge kL(g(c)+\tau),\quad
 \sum j\le C_4 kL,\quad
 \sum r\le (1+o(1))k b h .
 \tag{570}
$$
La corrección $\log 2$ y la entropía de las sucesiones están absorbidas uniformemente. No se ha condicionado la ley de cada bloque en que lo use un ganador.

**Eliminar bloques desmesurados.** Para $j>D_h m$, (562) y $j!\ge(j/e)^j$ dan $r(j,d,q)\ge j\log(j/(e C_0m))\ge c_\xi j\log h$. Así la suma de $j$ en estos bloques es $O(k b h/\log h)$ por (570). Sustituimos sus ternas por $(0,0,0)$, con $r=0$ pues se permite la lista vacía. Se pierde a lo sumo esa suma en premio y en módulo del error de desplazamiento, conservando todas las duraciones. Si $(\bar d,\bar q,\bar r)$ son los promedios corregidos en los $kN$ bloques, queda
$$
 \begin{aligned}
 |N\bar d-z|&\le C b h/\log h,\\
 L(g(c)+\tau)-C b h/\log h&\le N\bar q\le C_4 L,\\
 N\bar r&\le (1+o(1))b h.
 \end{aligned}
 \tag{571}
$$
El promedio de las ternas $(d,q,r)$ es combinación convexa de a lo sumo cuatro de ellas. Si hay más, los vectores $(1,d,q,r)$ son linealmente dependientes, y se modifican los pesos en esa dependencia hasta anular uno manteniendo los demás no negativos. Se repite. Escribamos $w_i$ para los pesos y $(j_i,d_i,q_i,r_i)$ para los tipos conservados. Se tiene $j_i\le D_h m$, y no se supone una cota del mismo orden para $r_i$.

**Programación y conector.** Reservamos al final un número entero de bloques con duración total
$$
 R=m\left\lceil\frac{bh}{m\sqrt{\log h}}\right\rceil
       \sim\frac{b h}{\sqrt{\log h}},\qquad N'=N-R/m .
$$
Para $j=1,\dots,N'$ se concatena, en un orden fijo, un bloque del tipo $i$ cada vez que $\lfloor j w_i\rfloor-\lfloor(j-1) w_i\rfloor=1$. Se concatenan de manera consecutiva, sin esperar al tiempo $jm$ en cada paso de este contador. Tras el paso $j$ hay entre $j-4$ y $j$ bloques físicos. Al terminar se completan los que falten hasta $N'$ con la lista vacía. A cada paso el desplazamiento se aparta de $j\bar d$ en $\le4D_h m$ por redondeo, y en un paso se usan a lo sumo cuatro bloques. Dentro de cada bloque el movimiento no excede $D_h m$. Por (571), a todo tiempo del prefijo la distancia al eje del tubo es por tanto
$$
           O(D_h m+b h/\log h)=o(R).
$$
La probabilidad de los sucesos prescritos es al menos
$$
 \exp\left(-\sum_i\lfloor N'w_i\rfloor r_i\right)
       \ge \exp(-N'\bar r)\ge\exp(-(1+o(1))bh).
$$
Se redondea hacia abajo para evitar costes extraordinarios de un tipo raro. El premio acumulado es al menos $N'\bar q-4D_hm\ge L(g(c)+\tau)-O(R)$ por (571). En el tiempo final $R$ queda un desplazamiento $cR+o(R)$ en un compacto interior de velocidades. Se pide un conector monótono que recorra los saltos requeridos y espere el resto. Su tiempo de ejecución es suma de tantas exponenciales de media uno, en ambas reglas. Por el margen del compacto tiene probabilidad $1-o(1)$ y usa una losa independiente. No se exige premio positivo. Su distancia al eje es $O(R)$ en todo instante. Esto demuestra la travesía, incluso en un tubo de radio $O(bh/\sqrt{\log h})$.

## 6. Elección del umbral y dos listas

Sea $s=\lfloor(L/h)^{1/4}\rfloor$. Tenemos $\log s\asymp\log h$ a $\xi$ fijo. Por (567), $I_c(1/s)\ge c_J s^{-2}>b h/L$ para $h$ grande y $I_c(0)=0$. Por continuidad elegimos $\tau\in(0,1/s)$ con $I_c(\tau)=b h/L$. Por (569) con $F>a$, todas las pendientes secantes en $[0,1/s]$ son $\le\varepsilon_h b$, con $\varepsilon_h\to0$ uniforme. En particular $\tau L/h\ge1/\varepsilon_h$. Tomamos
$$
                            S=\tau L-h .
 \tag{572}
$$
Se tiene $S/h\to\infty$ y $S/L\to0$. Por §5 la ganancia disponible es $\tau L-O(bh/\sqrt{\log h})$, que supera $S$ con un margen de orden $h$. Esto prueba (560).

**Extremos a tiempos libres.** Sean los extremos $(x,u),(y,w)$ de una de las listas de (561) con $u\le w$, $d=y-x$ y $t=w-u$. Se cumple $|d-ct|\le2Ah$. Para $|d|\le t$, por Lipschitz local de $g$ y su acotación global,
$$
                 G(t,d)\ge t g(c)-C_J|d-ct| .
$$
En efecto si $d/t$ está fuera del compacto con margen, $|d-ct|$ ya es al menos una fracción fija de $t$. Para $|d|>t$ se tiene $t\le 2Ah/(1-\sup_J |c|)$ y basta cualquier centro no negativo. Se sigue que cada premio satisface $Q\ge t g(c)+S-C_5 h$. La misma cota vale para los otros dos centros del enunciado. De forma independiente, si se descartan todas las duraciones $t\le C_6 h$ con $C_6$ fijo, la probabilidad de una sola lista con centro no negativo y premio $\ge S-Mh$ en tal tiempo es $\le e^{-\omega(h)}$, por (562) con $j=\lceil S-Mh\rceil\gg h$ tras la discretización siguiente. Aquí $e^{-\omega(h)}$ significa que el logaritmo negativo dividido por $h$ diverge.

Se puede prolongar el intervalo hacia fuera hasta tiempos enteros, añadiendo esperas sin usar marcas. Para incluir cualquier convención de corte se permite ensanchar una unidad más a cada lado, truncando en $0,L$ y usando la malla $(\mathbb Z\cap[0,L])\cup\{L\}$. Casi seguramente no hay marcas en esos tiempos deterministas. La duración $t'$ aumenta a lo sumo en cuatro, no se altera la lista y se conserva su disjunción con cualquier otra. Basta pues estudiar $O((1+L)^4)$ elecciones de tiempos y sitios por lista, con
$$
     t'\le L,\qquad |d-ct'|\le C_7 h,\qquad
                        Q\ge t' g(c)+S-C_8h .
$$
Los sitios posibles están en una caja determinista de radio $O(L)$. La duración nula no permite tal ganancia.

**Coste de una lista con extremos fijados.** Sea $p$ la probabilidad de la última desigualdad anterior para un par que cumpla las dos primeras restricciones, sin restringir la trayectoria. Trasladamos el inicio a cero. Para un $D_2$ fijo grande, pongamos $\bar L=L+D_2h$ y $m_k=\lceil k\bar L/L\rceil$. Se concatenan $k$ conexiones independientes de duración $t'$ y desplazamiento $d$, y se completa hasta $(m_k z,m_k L)$. La duración y desplazamiento restantes son
$$
           F_k=m_k L-kt'\ge kD_2 h,\qquad
           d_k=m_k z-kd=c F_k+k(ct'-d).
$$
La elección $\sup_J|c|+C_7/D_2<1$ garantiza un compacto interior para la conexión restante, aun cuando $t'=L$. Por (563) y Lipschitz local, con probabilidad que tiende a uno para $k\to\infty$ a $h$ fijo, el conector independiente cobra al menos
$$
               F_k g(c)-C_9 k h-C F_k^{3/5}.
$$
Por tanto, usando (566) y continuidad en el umbral,
$$
      -\log p\ \ge\ \bar L I_c\left(\frac{S-C_{10}h}{\bar L}\right),
             \qquad C_{10}=C_8+C_9 .
 \tag{573}
$$
Para comprobar el sentido se exige en el bloque total la ganancia por unidad $(S-C_{10}h)/\bar L-\epsilon$. Para $k$ grande el evento concatenado la alcanza con probabilidad al menos $p^k(1-o(1))$. Se divide el logaritmo negativo por $k$ y se hace tender $\epsilon$ a cero después de $k$. La duración adicional en $\bar L$ evita pedir desplazamientos casi instantáneos al corregir los extremos.

El argumento de $I_c$ en (573) está en $[0,\tau]$ para $h$ grande y dista de $\tau$ a lo sumo $(1+C_{10}+D_2\tau)h/\bar L$ por (572). La cota de pendientes secantes da
$$
       -\log p\ge \bar L I_c(\tau)-o(bh)\ge (1-o(1))bh .
$$

**Disjunción.** Para cada par de elecciones de los datos en la malla, los sucesos de alcanzar el umbral son crecientes en las marcas. Cada lista admisible los certifica por sus puntos presentes. Se aplica la desigualdad de *003_coronas* v1 §5, primero en caja y después por agotamiento. Para recordar la justificación, en Bernoulli de parámetro $p_0\le1/2$, las secciones crecientes $A_i,B_i$ por el último bit satisfacen que, con bit cero, se requiere $A_0\square B_0$, y con bit uno se requiere $A_1\square B_0$ o $A_0\square B_1$. La intersección contiene $A_0\square B_0$. Si $a_i,b_i$ son las probabilidades de esas secciones, por inducción la ocurrencia disjunta cuesta a lo sumo
$$
      (1-2p_0)a_0 b_0+p_0(a_1 b_0+a_0 b_1)
       \le\mathbb P(A)\mathbb P(B),
$$
pues la diferencia es $p_0^2(a_1-a_0)(b_1-b_0)$. En una región finita se parte de Poisson de tasa $l\ge2$ y se retienen puntos con probabilidad $1/l$. Se aplica la desigualdad condicionando en la lista gruesa. Dos retenciones independientes dada esa lista comparten sólo Poisson de tasa $1/l$, y las partes exclusivas son independientes de tasa $1-1/l$. Por acoplamiento en volumen finito la probabilidad condicional de cada suceso converge en segunda media a su probabilidad ordinaria. Se pasa así al producto. Una pareja concreta de listas usa una caja finita, aunque se autorice salir del tubo. Las dos reglas pueden diferir porque lo que se certifica en común es la presencia de marcas, con disjunción de los dos conjuntos de puntos.

Por la cota anterior, la probabilidad por elección de extremos y reglas es $\le\exp(-(2-o(1))bh)$. La unión sobre $O((1+L)^8)$ pares y las cuatro elecciones de reglas conserva el exponente, dado que $\log L=o(bh)$. Esto concluye (561).

* Los parámetros $h,L,z$ y el eje del tubo son deterministas antes del muestreo. Se admiten traslaciones deterministas y cualquier familia finita con logaritmo de su tamaño $o(bh)$ en la cota superior, por unión. En una losa redibujada de manera independiente sirve también el enunciado condicional dadas sus dimensiones y extremos previamente elegidos.
* Para exigir además que en el mismo ambiente del éxito de (560) no haya las dos listas de (561), se resta la última probabilidad. Queda la cota $\exp(-(1+o(1))bh)$. No se condiciona después en una ruta elegida por ser óptima en esa losa.

## 7. Contactos con pesos futuros

Sean $K\Subset(-r_*,r_*)$ compacto de pendientes y $q\in K$, con $R=-g'$ y $\mathcal I$ de *010*. Se pueden ampliar y reflejar los compactos de precios con margen. Fijamos
$$
     0<d_0<d_1<d_2<1,\qquad
     \max_K |q|<R(d_0),\qquad [-d_2,d_2]\Subset\mathcal I .
$$
Por continuidad, monotonía y el recorrido de $R$ esto es posible. Usaremos (560) y (561) en $[-d_1,d_1]$ con $b=(\log h)^{-102}$ y $\xi=1/10$.

**Entradas.** Para BD clásico se admiten el equilibrio minimizante $\nu^q$, la recta $-qi$ o su redondeo con fase uniforme común. Para pares se admiten las imágenes por $(L_0 f)_i=\max(f_i,f_{i-1}-1)$, incluida la recta salvo una constante. El entrelazamiento $L_0 U_i=V_iL_0$ preserva esta representación. También se admite, en cualquiera de las reglas, una entrada con gradientes en $[q-\delta_0,q+\delta_0]$ para $\delta_0>0$ suficientemente pequeño según $K$. Esto incluye $-qi-\lambda|i-y_0|$ para $|\lambda|\le\delta_0$. Se permite sumar al dato una perturbación acotada por una constante fija en norma uniforme. Los relojes posteriores son independientes de la entrada. Para edades finitas se fija un único tiempo inicial $t_0$ y se usa la misma ley de entrada para todas las duraciones. En equilibrio se puede prolongar el pasado cuanto haga falta y anclar las alturas antes de las operaciones. Sólo cuentan las diferencias entre alturas.

Se quitan de entrada todas las perturbaciones acotadas, incluido el redondeo de la recta. Si su tamaño es $\le C_0$, la contracción uniforme deja un error de a lo sumo $C_0$ en cada altura y de $2C_0$ en los déficits, las diferencias y las envolventes de §9. Los sucesos y pesos del futuro se conservan exactamente. Por las propiedades de los pesos que siguen, trasladar los umbrales en $2C_0$ sólo cuesta constantes. En particular un equilibrio perturbado en tiempo finito se compara con el equilibrio exacto en el intervalo disponible. Sólo a la ley sin perturbar se le aplica estacionariedad o el control determinista de gradientes de edad cero. En las aplicaciones a pruebas auxiliares basta que la cota condicional de la prueba siga valiendo al conocer la entrada y su perturbación, como ocurre para los ensayos de relojes usados aquí.

**Listas de lecturas.** Sean $A_1,A_2$ dos conjuntos finitos no vacíos. A cada etiqueta le corresponden un destino espacial, un tiempo de lectura y un premio aditivo real, todos deterministas. Definimos
$$
  F=\max_{\alpha\in A_1}(h_{x_\alpha}(t_\alpha)+f_\alpha),
 \qquad
  G=\max_{\beta\in A_2}(h_{y_\beta}(s_\beta)+g_\beta).
$$
Todos los premios pueden tener cualquier signo. La operación en las dos familias es un máximo de alturas con premio aditivo. El tiempo terminal menor es cero. Tomamos cortes $u\in[-N_0,0)$, $N_0\ge1$, con $u\ge t_0$ cuando el inicio es finito. Una marca de corte se cuenta en el pasado. Si $K_{u,t}$ denota el núcleo de la regla elegida, los precios futuros son
$$
 \begin{aligned}
 P_i&=\max_{\alpha\in A_1}P_i^\alpha,\qquad
       P_i^\alpha=K_{u,t_\alpha}(i,x_\alpha)+f_\alpha,\\
 Q_i&=\max_{\beta\in A_2}Q_i^\beta,\qquad
       Q_i^\beta=K_{u,s_\beta}(i,y_\beta)+g_\beta .
 \end{aligned}
$$
Cada lista tiene soporte finito casi seguramente por (562). Se conserva $-\infty$ para los inaccesibles. Los máximos sobre el perfil de $u$ contra $P,Q$ son $F,G$ por concatenación. En adelante $P$ como lista no designa la regla de pares, que se indicará por $V$.

**Peso.** Sea $\Omega:\mathbb R\to[1,\infty)$ medible y finita, con
$$
     \Omega(x+y)\le\Omega(x)\exp(C_\Omega\sqrt{|y|})
                   \qquad(x,y\in\mathbb R).
$$
Para $\rho\in\mathbb R$ fijo ponemos $X=G-F+\rho$. Si la entrada se da a tiempo $t_0\le0$ se usa el normalizador
$$
         \mathfrak M=\sup_{t_0\le a\le 0}
                  \mathbb E\Omega(X^{a}),
$$
donde $X^a$ emplea la misma ley de entrada iniciada en $a$, sin cambiar los destinos, los tiempos terminales ni los premios. En equilibrio se toma $\mathfrak M=\mathbb E\Omega(X)$. En el caso de una perturbación acotada del equilibrio a tiempo finito se puede usar también esta última esperanza para el proceso perturbado, salvo constante, por la comparación anterior. Estos números son finitos para datos fijos por (562), los momentos exponenciales locales de (72) y la cota de crecimiento de $\Omega$. En efecto, en tiempos acotados todos los posibles orígenes están en un radio de cola al menos exponencial alrededor de los destinos. Los premios sin bonificación están acotados por los largos y el perfil inicial en ese radio está entre dos conos lineales con error de cola exponencial. En equilibrio se ancla a un tiempo fijo anterior a todas las observaciones.

Para medir la complejidad de las listas tomamos
$$
 \begin{aligned}
 \mathcal L&=\bigcup_{\alpha,\beta}(g_\beta-f_\alpha+\mathbb Z),
          \qquad R_0=\#(\mathcal L\cap[0,1)),\\
 C_0'&=|A_1||A_2|,\qquad \mathfrak C=C_0'R_0.
 \end{aligned}
$$
Cuando todos los tiempos son comunes y las posiciones de una familia están a un lado de las de la otra, con igualdad permitida en el borde, se toma $C_0'=1$. Así $\mathfrak C\le |A_1|^2|A_2|^2$ en general y $\mathfrak C=1$ para un par de lecturas o para familias separadas a tiempo común con premios de una misma clase módulo uno en cada familia.

Para $d\in\mathbb Z\setminus\{0\}$, $j=i+d$, $d'=|d|$, definimos en las filas pertinentes
$$
 \begin{aligned}
   J_i&=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\\
   b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad
   \omega_i=\Omega(Q_j-P_i+\rho),\\
   D_i&=\max_k(h_k(u)+b_{i,k})-h_i(u)
        =\max(F-P_i,G-Q_j)-h_i(u),\\
   \Lambda(Y)&=\frac{1}{\mathfrak C\mathfrak M}
       \int\mathbb E\sum_i\mathbf1_{J_i}\omega_i Y_i(u)\,du .
 \end{aligned}
 \tag{574}
$$
En la medida usamos sucesos por sus indicadores. La integral puede reemplazarse por suma sobre cualquier malla de paso uno trasladada determinísticamente. En ambas convenciones probaremos
$$
      \Lambda(D_i\le z)\le C w(z+d'),\qquad
      w(x)=\exp\!\left(\frac{x}{\log^{100}(C_*+x)}\right),\quad z\ge0 .
 \tag{575}
$$
Tomamos $C_*\ge e^{201}$ fijo, de modo que $x/\log^\gamma(C_*+x)$ sea creciente para todos los exponentes $0\le\gamma\le100$. Es subaditiva por decrecimiento del cociente por $x$. Se puede incluir cualquier coeficiente positivo fijo en el exponente de $w$ ajustando constantes. La cota es uniforme en $q,N,d$, posiciones y tiempos terminales y tiempo inicial. También es uniforme en las etiquetas y sus premios, en $\rho$ y en $\Omega$ con $C_\Omega$ fijado. El factor $\mathfrak C\mathfrak M$ ya está descontado en (574).

Para un precio real $l$ se clasifican las filas viables por $P_k\ge Q_k-l$ o $P_k<Q_k-l$. El contacto ancho de radio $h$ pide testigos $i,j$ de clases opuestas a distancia $\le h$ con ofertas $h_i+P_i$ y $h_j+Q_j-l$ ambas $\ge\max(F,G-l)-h$. Si los dos grupos están separados a tiempo común, demostraremos además
$$
   \int_{\mathbb R}\!\!\int \Omega(l+\rho)\,
       \mathbb P(\text{contacto ancho de radio }h
                 \text{ en }u\text{ a precio }l)\,du\,dl
       \le C\mathfrak M h\, w(2h),\qquad h\ge1 .
 \tag{576}
$$
Para listas generales se añade el factor $C_0'$ del conteo espacial, sin dependencia en los residuos de los premios. Se pueden contar todos los pares testigos en vez del indicador. El desempate opuesto produce la misma integral. La prueba será la de (575) con una medida de precios distinta, detallada en §13.

## 8. Clases, conteo y edades iniciales

En $J_i$ puede elegirse un precio $l\in\mathcal L$ tal que
$$
                    Q_i-P_i\le l<Q_j-P_j .
 \tag{577}
$$
Se permiten los extremos infinitos. Llamamos clase F a $P_k\ge Q_k-l$ y G a la desigualdad estricta opuesta, entre filas viables. Los dos máximos $M_l^F,M_l^G$ de $h_k(u)+P_k$ y $h_k(u)+Q_k$ en sus respectivas clases son no decrecientes en $u$ y están acotados por $F,G$. El vacío vale $-\infty$. Al continuar por una ruta óptima al destino propio se conserva la clase en todo corte, pues cualquier pérdida de prioridad impugnaría la elección inicial mediante el mismo prefijo. La altura real en el nuevo corte no reduce el puntaje.

Para cualquier precio real $l$ y corte $u$ hay a lo sumo $C_0'd'$ índices $i$ con (577) y $J_i$. En efecto, tomemos una etiqueta $\alpha$ que realiza $P_i$ y una $\beta$ que realiza $Q_j$. Entonces
$$
         Q_i^\beta-P_i^\alpha\le l<Q_j^\beta-P_j^\alpha .
$$
Para una pareja fija de etiquetas dentro de estas desigualdades, si F es el destino temprano en $x$, en su intervalo de acceso la desigualdad $Q_k^\beta>P_k^\alpha+l$ es unión, sobre sitios $y$ del corte temprano, de las comparaciones
$$
       K(k,y)+C_y>K(k,x)+f_\alpha+l
$$
con $C_y$ el premio restante hacia la etiqueta $\beta$, incluido $g_\beta$, y $K$ el núcleo hasta ese corte. Las comparaciones con $y\le x$ definen intervalos iniciales y con $y\ge x$ finales por Monge con accesos. Las filas sin acceso a F no son de clase F. La clase F de esta pareja es por tanto un intervalo entero y para cada signo de $d$ se cruza su borde correspondiente en a lo sumo $d'$ pares. Si G es temprano se considera la clase G, que ahora necesita desigualdad estricta a su favor. Las comparaciones que la excluyen son no estrictas y tienen la misma propiedad de intervalos. En ambos casos se permiten empates y precios reales arbitrarios. El acceso a cada destino es un intervalo por saltos unitarios y posibilidad de esperar. La propiedad de Monge se obtiene intercambiando sufijos de rutas cruzadas. En pares, si dos rutas intentan intercambiar posiciones en una sola marca se las deja en su sitio, pues la suma de los premios diagonales es uno y la de los dos saltos es cero. El resto es el intercambio de 054 v1 §1.

Sumar sobre las parejas de etiquetas prueba la cota general. Para grupos a tiempo común con posiciones de F a la izquierda de las de G, la clase G nunca puede estar a la izquierda de una fila de clase F. En efecto, elegir los ganadores de ambas filas daría dos conexiones en el orden contrario al de sus destinos y por Monge la suma de las ofertas cruzadas no sería menor, contradiciendo la comparación estricta en G. Esto da el factor $d'$ incluso si hay huecos entre filas viables. El otro orden es simétrico.

En $D_i\le z$ elijamos $l$ en (577) y en $\mathcal L$ lo más próximo posible a $Q_j-P_i$. Con $Y=h_i(u)$ y $Y_j=h_j(u)$, las restricciones
$$
 0\le F-P_i-Y\le z,\qquad
 Y_j-Y\le G-Q_j-Y\le z
$$
y $Q_i-Q_j\le z$, $P_j-P_i\le Y-Y_j+z$, dan
$$
       |l-(G-F)|+|Q_j-P_i-(G-F)|\le C(1+z+|Y-Y_j|).
 \tag{578}
$$
Si no hay acceso cruzado se usa sólo la restricción finita. Los extremos finitos de (577) pertenecen a $\mathcal L$, con lo cual la elección de $l$ cuesta a lo sumo una unidad adicional respecto de la distancia de $Q_j-P_i$ al intervalo. Para cada intervalo de longitud $r$ hay a lo sumo $R_0(2+r)$ niveles de $\mathcal L$ en él.

En las entradas de edad finita ya reducidas a gradientes acotados, calculamos $D_i^0,F^0,G^0,X^0$ con el dato inicial directamente a tiempo $u$, para el mismo futuro. Por $|Y-Y_j|\le C(1+d')$ en ese dato, a futuro y entrada fijados se tiene
$$
  \sum_i\mathbf1_{J_i,D_i^0\le z}\,\omega_i
       \le C\mathfrak C\, d'(1+d'+z)
             e^{C\sqrt{1+d'+z}}\Omega(X^0).
 \tag{579}
$$
El primer término a la izquierda de (578) controla el número de niveles, el segundo controla el peso.

Si la edad real es $\le L$, $L\ge1$, se tiene $D_i^0\le D_i+h_i(u)-h_i(t_0)$ por monotonía. El incremento es $\le C(1+a)$ cuando las listas hacia $i$ tienen largo $\le a$ por la cota inicial de gradientes. Para $a\ge C_0 L$ la probabilidad de mayor largo es $\le C e^{-c_0 a}$ por el cono, condicionalmente en el futuro y la entrada. Por clases diádicas de ese largo y (579), la contribución de edades $\le L$ a $\Lambda(D_i\le z)$ es
$$
    \le C(1+L)d'(1+z+d'+L)e^{C\sqrt{1+z+d'+L}}
    \le C' w(z+d') w(C'L) .
 \tag{580}
$$
Si se añade una prueba de probabilidad condicional $\le\delta$ dados esos mismos datos, aparece el factor $\sqrt\delta$ por el mínimo con la cota de cada clase. Esta estimación permite mantener fijo el inicio al contar los aumentos. En detalle, la clase hasta $C_0 L$ usa (579) con $z+C(1+C_0 L)$ y las siguientes con $z+C(1+a)$, $a=2^j C_0 L$, a coste adicional $\le C e^{-c a}$ después de extraer $\sqrt\delta$. A cada corte $\mathbb E\Omega(X^0)\le\mathfrak M$ por la definición con inicio trasladado. La integración cuesta a lo sumo $1+L$ y se usa $\sup_{x\ge0}(1+x)^b e^{C\sqrt x}/w(x)<\infty$ para todo $b$ fijo. Esta cota cruda se empleará para el retroceso. El borde de edad corta del cierre de la prueba necesita otro argumento.

## 9. Retroceso ponderado de las pruebas

Para una constante pequeña $\gamma>0$ que fijaremos en §10 según el margen de pendiente, tomamos $\delta_0<\gamma/8$. Escribimos
$$
  B_k(v)=\sup_{m\in\mathbb Z}
       (|h_{k+m}(v)-h_k(v)+qm|-\gamma |m|)^+,\qquad
  \Phi(x)=\exp\!\left(\frac{x}{\log^{20}(C_*+x)}\right).
$$
Por (72), $B_k$ tiene cola exponencial uniforme a sitio y edad fijos. Para los datos con gradientes en una banda se comparan ambas orientaciones con las rectas exteriores por el orden de los gradientes. En pares el orden vale por (276), y el entrelazamiento con la recta o el equilibrio da (72) tomando un margen menor. En detalle, los incrementos de $L_0h$ están entre los de $h$ sobre las dos parejas de extremos trasladadas cero o una unidad, por la desigualdad para diferencias de máximos. Son suficientes dos envolventes de BD clásico. No hay supremo sobre tiempos dentro de este control ordinario.

Fijados los datos de §7, $N_0,d$, la ley de entrada, $\rho,\Omega$ y la regla, tomamos
$$
 \mathcal A=1+\sup\frac{\Lambda(D_i\le z)}{w(z+d')},\qquad
 \mathcal A_*=1+\sup\frac{\Lambda(\mathbf1_{D_i\le z}\Phi(B_k(u)))}{w(z+d')}.
$$
Los supremos son sobre $z\ge0$, sobre los tiempos iniciales $a\in[t_0,0]$ para edades finitas y, en el segundo, sitios $k$ elegidos para cada $u,i$ por el futuro posterior a $u$. La normalización de (574) queda fija en ambos supremos. Para equilibrio sólo hay una ley y el intervalo de cortes es $[-N_0,0)$. Estos supremos son finitos antes de cualquier mejora. En efecto, para datos fijos, las filas viables están en la unión de un número finito de conos de cola exponencial y $|Q_j-P_i|$ se domina por una constante más los largos máximos de esos conos. Por el crecimiento de $\Omega$ se tiene entonces $\Lambda(1)<\infty$. El perfil anterior es independiente del futuro y (72) da a cada sitio el momento uniforme de $\Phi$. El ancla no interviene.

Para un suceso $E$ de probabilidad condicional $\le\delta$ dados el futuro posterior a $u$ y toda la información hasta $u-L$ con $L\ge1$, en los cortes disponibles de edad $\ge L$, vale
$$
        \Lambda(D_i\le z,E,\ \text{edad}\ge L)
         \le C\mathcal A_* w(z+d')w(C L)\sqrt\delta .
 \tag{581}
$$
En equilibrio se interpreta la edad como infinita. Si en el resto se mantiene la probabilidad condicional dada la entrada y el futuro, vale la misma cota quitando la restricción de edad por (580).

Para demostrar (581), separamos el largo máximo al llegar a $i$ en duración $L$ en clases de cota $a_0=\lceil C_0 L\rceil$, $a=2^j a_0$, $j\ge1$, como en (580). El incremento de $h_i$ está acotado por $C a+B_i(u-L)$. Todas las alturas son no decrecientes, por lo que en $D_i\le z$ el déficit con **los mismos precios futuros** y el perfil de $u-L$ es a lo sumo $z+C a+B_i(u-L)$. Esto ya sólo usa la información condicionante. La primera clase junto con $E$ cuesta $\sqrt\delta$ y las restantes $\le C\sqrt\delta e^{-c a}$. Para integrar el perfil anterior con la misma lista de precios se puede sustituir su ley por la de la entrada iniciada en $a_{\rm ini}+L$ para inicio anterior $a_{\rm ini}$ y leída en $u$ en los cortes con edad $\ge L$. El nuevo inicio es fijo para todo el intervalo. En equilibrio basta estacionariedad. Tanto $J_i$ como $\omega_i$ son medibles en la información condicionante y permanecen sin cambio en esa operación. El supremo sobre tiempos iniciales cubre $a_{\rm ini}+L$ porque la edad disponible es al menos $L$.

Separando $B_i(u-L)\in[n,n+1)$, la medida de la condición sobre el perfil anterior cuesta a lo sumo
$$
   \mathcal A_*\sum_{n\ge0}
       \frac{w(z+d'+C a+n+1)}{\Phi(n)}
            \le C\mathcal A_* w(z+d') w(C a).
$$
La serie converge por los exponentes $100>20$ y la submultiplicatividad. Sumar en $a$ da (581).

### 9.1. Testigos de la envolvente

Para $k$ elegido como arriba y $\ell\ge0$ determinista, se tiene
$$
 \Lambda(D_i\le z,\ \text{edad}\ge\ell,\ B_k(u-\ell)>x)
     \le C\mathcal A_* w(z+d')w(C(1+\ell))e^{-c x}.
 \tag{582}
$$
En particular se conserva el exponente lineal en $x$. Hay que mantener la dependencia en el índice de escala hasta después de multiplicar por el peso.

Para $x$ grande y $m\ne0$ pongamos $n=\lceil x+|m|\rceil$, $s_j=2^j n$ para $j\ge0$. Por orden basta encerrar los incrementos de entrada con las rectas de pendientes $q_\pm=q\pm\delta_0$ a su edad efectiva. Para el equilibrio usamos la recta de pendiente $q$ desde edades que tienden a infinito, en los mismos relojes por (39). Para $V$ basta comparar sus dos rectas exteriores por orden y usar $(L_0 h)$ en ellas, con los dos pares de sitios necesarios. Trabajamos por ello sobre las rectas clásicas.

Para el control superior de las sumas de gradientes de izquierda a derecha usamos los precios
$$
                    p_j=q_++\frac{\gamma}{4(j+1)} .
$$
El inferior usa $q_- -\gamma/(4(j+1))$ y reflexión. Elegimos $\gamma$ con margen en el compacto ampliado. El segundo renglón de (184) de *032* da para la diferencia de convexidad de dos $p_j,p_{j+1}$ consecutivos
$$
        v(p_j)+v(p_{j+1})-2v((p_j+p_{j+1})/2)
                  \ge c(j+1)^{-8}.
$$
En efecto la separación es $\asymp (j+1)^{-2}$ y se puede debilitar la potencia tres con logaritmos de (184) a potencia cuatro. La desigualdad vale también al reemplazar $p_{j+1}$ por $q_+$ o $q$ por convexidad.

La comparación (23) en *004* §3 entre la recta más reciente de precio $p_j$ a edad $s_j$ y la más antigua de precio $p_{j+1}$ a edad $2s_j$ falla en cada gradiente con probabilidad a lo sumo
$$
                   C(1+s_j)^C e^{-c s_j/(j+1)^{16}} .
 \tag{583}
$$
Recordemos que se descuenta del piso del horizonte largo la parte anterior al último tramo, se usan los dos pisos a precios propios y una cota superior a precio medio en ese tramo. Tomando error $\le s_j c(j+1)^{-8}/10$ por prueba, la ventaja de desplazamiento de la recta reciente es mayor que una unidad y las rutas se cruzan. Los errores por (9) tienen precisamente el exponente de (583). El mismo cálculo sirve si la edad real está entre $s_j$ y $2s_j$, usando al final $q_+$ o $q$ a esa edad. Se hace la unión sobre los $|m|$ gradientes y las escalas. En el equilibrio se pasa por una subsucesión casi segura de las aproximaciones de (39) en los sitios considerados, sin necesidad de tasa. De este modo todo exceso se cubre por sucesos de relojes en intervalos de duración $\le2s_j$ y una prueba inicial a edad $n$.

En la prueba inicial se compara la suma con la de la recta de precio $p_0$. Su deriva difiere de $q$ por menos de $\gamma/2$. El error admisible $x+\gamma|m|/2$ absorbe constantes de redondeo para $x$ grande. La diferencia de lecturas compensadas de la recta tiene centro de media cero y (8) da probabilidad $\le C e^{-c n}$ de excedencia, también si la edad efectiva es menor que $n$ y se usan directamente las rectas de precios $q_\pm$. Se dispone así de pruebas que sólo consultan relojes en las duraciones indicadas. En edad finita la última comparación acortada y la prueba a edad menor son las de la edad determinista correspondiente a $u$. No se pide un supremo sobre edades dentro del evento.

Para integrar cada prueba se usa (581) a duración $L=\ell+2s_j$ y, si el inicio está más cerca, (580) con el mismo factor de probabilidad, pues la prueba truncada usa sólo los relojes disponibles y es independiente de la entrada. Se puede incluir aquí el coste polinómico en $|m|$ y $s_j$. Por submultiplicatividad se separa $w(C(1+\ell))$. Para todo $n$ grande y uniformemente en $j$,
$$
             w(C s_j)(1+s_j)^C
                  \le \exp\{c' s_j/(j+1)^{16}\}
$$
con $c'>0$ arbitrariamente pequeño. En efecto $\log(C_*+Cs_j)$ domina una constante por $\log n+j$, y $100>16$. Queda, tras la raíz de probabilidad y la absorción, una suma sobre $j$ de orden $C e^{-c' n}$ con otra constante, ya que $2^j/(j+1)^{16}\ge c_1 2^{j/2}$. Sumar en $m$ prueba (582). Para $x$ acotado basta la definición de $\mathcal A$.

Tomando $\ell=0$ e integrando (582) contra $\Phi'(x)$ para $x\ge x_0$ suficientemente grande, su contribución al cociente de $\mathcal A_*$ es $\le \mathcal A_*/2$. Hasta $x_0$ se paga $\Phi(x_0)\mathcal A$. Resulta
$$
              \mathcal A_*\le C\mathcal A .
 \tag{584}
$$
En adelante aplicaremos (581) y (582) con $\mathcal A$.

## 10. Geometría de los bloques en una ruta elegida

Pongamos
$$
 h=h_0+z+d',\qquad b=(\log h)^{-102},\qquad
 L=h^{11/10},\qquad \mathcal R=\lceil e^{\sqrt h}\rceil .
$$
El número $h_0$ se fijará grande. Sean $a_0,a_1$ dos constantes grandes según los márgenes, fijadas a continuación,
$$
 t_*=a_0 h,\qquad B=L+2a_1h,\qquad m=\lfloor\mathcal R/B\rfloor,
 \qquad S_0=mB+t_* .
$$
Sobre $D_i\le z$ llamaremos error a una contribución acotada por
$$
                       C\mathcal A w(z+d')e^{-c h}
 \tag{585}
$$
con constantes uniformes cuando $h_0$ es grande. Las pruebas cortas de duración $O(h)$ y fallo $\le C e^{-c h}$ cuestan errores por (581), y lo mismo las envolventes (582) con $\ell=O(h)$ y tolerancia una fracción fija positiva de $h$. En duración $\le 2\mathcal R$ basta probabilidad
$$
                      C\exp(-c\mathcal R h^{-1/5})
 \tag{586}
$$
para que (581) dé un error, pues $\log w(C\mathcal R)\le C'\mathcal R h^{-50}$, y se admite una unión de cualquier potencia fija de $\mathcal R$. Se usa el mismo cálculo en (582) para tolerancias proporcionales a $\mathcal R$ y edades de retroceso $O(\mathcal R)$.

**Edades menores que la búsqueda.** Quitamos $B_i(u)>h$ en todas las edades por (582) con $\ell=0$, a coste de error. En el resto $|h_j(u)-h_i(u)|\le C h$. A cada corte, entre los índices con $D_i\le z$, (578) da a lo sumo $C\mathfrak C d'h$ pares, cada uno con $\omega_i\le e^{C\sqrt h}\Omega(X)$, donde $X$ es la diferencia terminal a la edad verdadera. Al integrar sobre las edades $<S_0$ el coste normalizado es a lo sumo
$$
       C(1+S_0)d'h\, e^{C\sqrt h}\le C'(1+\mathcal R)^C .
$$
Se usó $\mathbb E\Omega(X)\le\mathfrak M$ con el inicio efectivo de la prueba. Emplear (580) con $L=S_0$ habría cobrado $e^{C\sqrt{S_0}}$, demasiado grande. En lo que sigue la ventana $[u-S_0,u]$ se encuentra dentro de la evolución.

### 10.1. El último tramo y las velocidades interiores

Elegimos una ruta óptima $\chi$ desde las alturas en $u-S_0$ hasta $i$ en $u$. Sus prefijos dan las alturas verdaderas y cada pieza entre dos de sus posiciones realiza el núcleo de esos extremos. El cono finito permite desempatar mediblemente. Los controles siguientes valen para cualquier elección fuera de errores.

Pongamos $p\in(\max_K |q|,R(d_0))$. Existe $\Delta>0$ tal que para $q\in K$ y $\sigma=\pm1$,
$$
           (p-\sigma q)d_0-v(\sigma p)+v(q)\ge\Delta .
 \tag{587}
$$
En efecto $v(r)-d_0 r$ decrece estrictamente hasta su minimizador único $R(d_0)$, y se usa paridad para el otro lado. Para un tramo de duración $t$, desplazamiento $D$ y premio $H$, sea
$$
                   Z=H+qD-t v(q).
$$
Con $y$ su destino, llamemos $E_t(y)$ al máximo entre cero y los excesos sobre $tv(\rho)$ del premio afín a $y$ para $\rho=q,\pm p$. Vale
$$
              Z\le E_t(y)-\Delta t\,\mathbf1_{\{|D|\ge d_0 t\}} .
 \tag{588}
$$
Basta comparar con $q$ y con el precio de signo del desplazamiento. De (8) de 002 y (565), para $0<\theta\le\theta_0$ tenemos
$$
        \mathbb E e^{\theta E_t(y)}
                        \le C\exp(C\theta^2 t).
 \tag{589}
$$
Para pares se usa la suma de los momentos de las dos lecturas clásicas vecinas con corrección acotada. Para el piso a dirección interior en pares sirve asimismo (565). Reservando una primera duración $\epsilon t$ para alcanzar cero y uno desde cero por una marca de arista y escogiendo $\epsilon$ suficientemente pequeño, (10) de *002* da el piso con error lineal arbitrariamente pequeño y fallo exponencial. Para error $O(h)$ en duraciones $t\le B$ con $t\ge C h$ se reserva una unidad de longitud proporcional a $h$ con margen de velocidad, como se precisa en §10.2.

Para un óptimo al destino fijo $y$ en una duración $t=t_*$ o $mB$, desde la altura verdadera al comienzo, se tiene
$$
                         Z\ge-\Delta t/8
 \tag{590}
$$
salvo errores. Para verlo, restringimos los orígenes a distancia $D_0 t$ por (562), con $D_0$ grande fijo. Usamos como competidor el desplazamiento entero más próximo a $ct$ para $c\in\partial v(q)$, de módulo $<d_0 t+1$. Su premio más $q$ por el desplazamiento es $\ge t v(q)-\epsilon t$ salvo fallo exponencial por (10) y el piso anterior. En la entrada de ese tramo, las alturas en radio $D_0t$ difieren de la recta de pendiente $q$ anclada en $y$ en $\le(\gamma D_0+\epsilon)t$, salvo la excepción $B_y>\epsilon t$ de (582). Elegir $\epsilon,\gamma$ tan pequeños que $3\epsilon+2\gamma D_0<\Delta/8$ prueba (590). En el caso $t=t_*$ el final es $u$ y para $t=mB$ es $u-t_*$. Se admite la unión sobre todos los $O(h)$ destinos en radio $D_0t_*$ de $i$ al corte $u-t_*$. Las edades de retroceso para las envolventes son respectivamente $t_*$ y $S_0$, de modo que se pagan con las estimaciones de las escalas correctas.

En el último tramo de $\chi$, por (588)–(590) y Chernoff, el sitio $y_*$ ocupado en $u-t_*$ está a distancia $\le d_0t_*$ de $i$. Elegimos $a_0$ tan grande que $d_0+1/a_0<d_1$. Todos esos sitios tienen acceso a $j$ en el último tramo salvo fallo exponencial en $h$ por los alcances de Poisson y la unión sobre los sitios. El premio del último tramo hacia $i$ es $\le C h$ por (562). Además $|h_j(u)-h_i(u)|\le C h$ por (582) en $i$ y $d'\le h$. Éste es el paso que permite ganar simultáneamente en los dos testigos. No se exige que la probabilidad de que un segmento casi frontal llegue a ambos sea alta.

Partimos el resto de $\chi$ en los $m$ bloques de duración $B$. Todos sus cortes están en radio $C\mathcal R$ de $i$ por el cono salvo error. Sobre cada sucesión prefijada de esos sitios, los $E_B(y)$ son independientes. Por (589), tomando $\theta$ pequeño fijo, la probabilidad de que su suma exceda $\Delta mB/8$ es $\le C e^{-c mB}$. El número de sucesiones es a lo sumo $(C\mathcal R)^{m+1}$ y $(m+1)\log(C\mathcal R)=o(mB)$. Así por (586) la cota de suma vale para la sucesión elegida fuera de errores. Por (588) y (590) a duración $mB$, a lo sumo $m/4$ bloques tienen velocidad de módulo $\ge d_0$.

### 10.2. Pruebas locales para un bloque de velocidad interior

Fijemos de antemano un bloque $[v,v+B]$ con extremos $x,y$ y $c=(y-x)/B$, $|c|\le d_0$. En los tiempos $v+a_1 h$ y $v+B-a_1 h$ se eligen los enteros $x',y'$ más próximos a la cuerda de velocidad $c$. Sea $\mathcal H$ el tubo de radio $h$ alrededor de la cuerda corta que une estos puntos en duración $L$, y $c'=(y'-x')/L$. Se tiene $|c'|\le d_1$ para $h$ grande. Llamamos $A_0$ al conjunto de relojes del tubo, incluyendo un ensanchamiento de dos columnas para las aristas de la regla de pares. Sólo se redibujarán esos relojes. Fijamos $a_1$ grande para que cada punto a distancia $\le h+6$ del eje corto en ese tiempo tenga desplazamiento de módulo por unidad de tiempo $\le d_2$ desde el inicio largo y hacia el final largo, incluso redondeando los tiempos en una unidad hacia dentro de las conexiones. Esto usa $d_0<d_2$.

La primera prueba impone al núcleo viejo entre $x,y$ el techo $B g(c)+h$. Pide además pisos de forma con error $C h$ desde el inicio largo y hacia el final largo en todos los sitios del tubo ampliado hasta $h+4$, a tiempos de una malla de paso uno incluyendo los dos extremos cortos. Se incluyen $x',y'$ en sus tiempos. Para BD clásico basta (10) con error $h$ y unión polinómica. Para pares se reserva una primera duración $h$ en cada prueba de piso, aumentando antes $a_1$ para conservar el margen de las velocidades en $(-1,1)$. Una marca en la primera arista permite cualquiera de los dos arranques requeridos por (565). El cambio de la forma es $\le C h$ por Lipschitz local y la probabilidad de fallo del arranque es $e^{-h}$. Así en ambas reglas la probabilidad de fallo de la prueba entera es
$$
                         \le C e^{-c_1 h^2/B}.
 \tag{591}
$$
Se puede tomar la malla desde el comienzo de la cuerda corta, añadiendo su tiempo final si hace falta. Para un tiempo real se usa el corte anterior para la llegada y el posterior para la salida, completando con espera. Se aplican los controles a ambos lados de las marcas. Los tiempos de prueba deterministas carecen de marcas casi seguramente.

Si $x,y$ son sitios de $\chi$ en esos cortes, se deduce simultáneamente en todos los puntos $(k,t)$ a distancia $\le h+3$ de la cuerda corta
$$
       |h_k(t\pm)-h_x(v)-(t-v)g(c)|\le C_5 h .
 \tag{592}
$$
El piso usa la conexión desde $x$. Para el techo se conecta hacia $y$ y se usa $h_y(v+B)=h_x(v)+H_{v,v+B}(x,y)\le h_x(v)+B g(c)+h$. En las dos conexiones la forma se aparta del tiempo por $g(c)$ en $O(h)$ por el margen de las velocidades y el desplazamiento transversal. Esta comparación no afirma que el camino viejo haya permanecido en el tubo.

**Segunda prueba.** Para $c',L$ tomamos el umbral $S$ de (572) y la prohibición de dos rutas disjuntas (561) en el tubo de radio $2h$, con constante $M$ suficientemente grande a precisar en §11. Usamos la versión de §6 con centro $t g(c')$ para duración $t$, incluidos los tiempos cortos. Añadimos como suceso prohibido la existencia de una lista que empiece en algún sitio del tubo ampliado durante la losa corta y use más de $C_6 L$ marcas en ella. Basta esperar desde el inicio corto en el sitio inicial de la lista y aplicar (562) con una unión sobre $O(L)$ sitios. Tomando $C_6$ grande, el coste de este segundo suceso es $\le C e^{-c L}$. Los dos sucesos se evalúan en la losa corta y sin restricciones fuera del tubo para las trayectorias.

Pedimos que, dados los relojes de esa losa **exteriores a $A_0$**, la probabilidad condicional ordinaria de esa unión sea $\le e^{-1.4 b h}$. La probabilidad de fallo de esta prueba es $\le C e^{-0.3 b h}$ por (561) con constante $1.7$ y Markov. Para los parámetros elegidos esta probabilidad y (591) están acotadas por $C e^{-c h^{9/10}}$ para $h$ suficientemente grande, ya que $h/\log^{102}h\gg h^{9/10}$. La constante $M$ se fija antes del umbral de $h$. La definición de bloque bueno exige ambas pruebas. Todas sus condiciones dependen sólo de la losa de duración $B$.

**Elección.** Para una sucesión prefijada de sitios en los cortes de los $m$ bloques, los fallos de las pruebas en los bloques de velocidad interior son independientes. La probabilidad de que fallen en al menos $m/4$ de esos bloques es
$$
                 \le 2^m(C e^{-c h^{9/10}})^{m/4}.
$$
Se admite la unión sobre $(C\mathcal R)^{m+1}$ sucesiones porque $\log\mathcal R=O(\sqrt h)=o(h^{9/10})$. Queda (586) al usar $m\asymp\mathcal R h^{-11/10}$. Por (581), en $D_i\le z$ se ha pagado un error. Junto con §10.1 se concluye que queda al menos un bloque bueno de velocidad interior sobre $\chi$. Lo seleccionamos por ejemplo por el menor índice admisible. La búsqueda es sobre un camino observado, pero la independencia sólo se usó con sucesiones fijadas antes de mirar los relojes.

## 11. Activación, exclusión de dos rutas y aumento de nivel

En el bloque seleccionado redibujamos los relojes de $A_0$ mediante Poisson ordinario independiente. Escribimos primas para la evolución resultante. Condicionalmente en el ambiente viejo, la travesía (560) dentro del tubo corto, de premio $\ge L g(c')+S$, tiene probabilidad $\ge e^{-1.1 b h}$. Es un suceso de los relojes nuevos en $A_0$, pues todas las marcas de sus listas se encuentran allí. Se quitan los dos sucesos prohibidos de la segunda prueba. El exterior ahora fijado era bueno para la cuerda seleccionada. Por tanto la probabilidad de éxito condicional es al menos
$$
                    e^{-1.1 b h}-e^{-1.4 b h}\ge e^{-1.2 b h}.
 \tag{593}
$$
Esta resta no presupone independencia entre la travesía y la prohibición.

Concatenamos el prefijo viejo hasta $x$, los dos conectores de la primera prueba desde $x$ hasta $x'$ y desde $y'$ hasta $y$, la travesía nueva entre esos conectores y el resto de $\chi$ desde $y$. Tanto los conectores como el resto de $\chi$ utilizado se encuentran fuera del intervalo redibujado. Las correcciones de forma son $O(h)$ porque los dos intervalos extremos suman $2a_1 h$ y $|c'-c|\le 1/L$. La primera prueba da el techo al premio viejo entre $x,y$. Además en $u-t_*$ podemos sustituir el último tramo de la ruta por la conexión hacia $j$ de §10.1, perdiendo a lo sumo $C h$. Así para una constante fija $C_7$,
$$
                   h'_i(u),\ h'_j(u)\ \ge Y+S-C_7 h .
 \tag{594}
$$
El futuro de $u$ no se modificó. En particular $\omega_i$ y $J_i$ no cambiaron. Tomando el nivel $l$ de (578), los dos sitios siguen en sus respectivas clases. Por $z\le h$,
$$
       M_l^{F\prime}(u)\ge F+S-(C_7+1)h,\qquad
       M_l^{G\prime}(u)\ge G+S-(C_7+1)h .
 \tag{595}
$$

**Conversión de una ganancia en un cruce alto.** Cualquier ruta nueva que llegue a F con ganancia positiva respecto de $F$ o a G con ganancia positiva respecto de $G$ usa una marca de $A_0$. Se toma el sitio justo antes de la primera marca de $A_0$ utilizada y el sitio justo después de la última, tiempos $t_1\le t_2$. Ambos están a distancia $\le h+3$ de la cuerda corta. El prefijo anterior a esa primera marca era disponible en el ambiente viejo. La continuación estrictamente posterior a la última marca también era disponible. Por la comparación con las alturas viejas en esos instantes, la ganancia total está acotada por
$$
         Q_{\rm medio}+ h_{k_1}(t_1-)-h_{k_2}(t_2)
              \le Q_{\rm medio}-(t_2-t_1)g(c')+C_8 h ,
 \tag{596}
$$
donde $Q_{\rm medio}$ incluye las dos marcas extremas, una sola vez si coinciden. Se usó (592) y Lipschitz local. Para familias de lecturas se conserva en la prolongación vieja la misma etiqueta terminal y el mismo premio aditivo que en la ruta nueva. Su puntaje antiguo es menor o igual que el máximo antiguo de la familia, como requiere el signo de la comparación. Una marca sola da $O(h)$ en este techo, insuficiente para la ganancia $S-O(h)$ pues $S/h\to\infty$. Para representar el trozo como una lista sobre un intervalo abierto a izquierda, se retrocede el instante inicial una cantidad positiva arbitrariamente pequeña sin usar ninguna marca adicional. El primer toque está estrictamente después del comienzo corto casi seguramente para todos los redibujos de un corte fijo, y hay margen de una columna en el tubo de radio $2h$. Se absorbe el cambio de centro en la constante. El premio intermedio puede incluir visitas fuera del tubo, como admite (561).

Por la exclusión de listas demasiado largas y (596) resulta $F'\le F+C_9 B$, $G'\le G+C_9 B$. Usando (578), (594) y (595),
$$
 \begin{aligned}
    |l-(G'-F')|+|Q_j-P_i-(G'-F')|&\le C_{10}B,\\
    M_l^{F\prime}(u)&\ge F'-C_{10}B,\qquad
    M_l^{G\prime}(u)\ge G'-C_{10}B .
 \end{aligned}
 \tag{597}
$$

Supongamos que los dos máximos en $u-S_0$ fueran $\ge F+S-(C_7+2)h$ y $\ge G+S-(C_7+2)h$, respectivamente, en el ambiente nuevo. Desde un ganador de cada máximo seguimos su continuación óptima hacia el destino propio. Hasta $u$ ambas conservan clases opuestas. Son disjuntas en las marcas usadas dentro de la losa corta. En BD clásico compartir una marca implicaría terminar en la misma columna tras ella. En pares se omiten las permanencias derechas de premio cero. Si se usara la misma marca con dos sitios de llegada distintos y dos sitios de salida distintos, sólo podría tratarse de un cruce en sentidos opuestos. Esto también es imposible para ganadores de clases opuestas. En efecto el precio combinado $\max(P_k,Q_k-l)$ se propaga por $V$ hacia atrás. Para que ambos saltos opuestos maximizaran, la suma de los dos valores después de la marca tendría que ser al menos la misma suma más uno por la diagonal. Cada continuación de clase ganadora realiza el precio combinado en cada paso hasta $u$, lo que da la contradicción.

Aplicando (596) a cada ruta, ambas tendrían entre sus toques extremos sendos tramos disjuntos de ganancia $\ge S-(C_7+2+C_8)h$. Se toma $M>C_7+3+C_8$ en la segunda prueba. Las constantes anteriores sólo dependen del margen de dirección, las reglas y los conectores. La existencia de esos tramos contradice la exclusión de dos cruces. Se concluye que al menos uno de los máximos de (595) aumentó en más de $h$ entre $u-S_0$ y $u$, admitiendo valor inicial $-\infty$. Esta comparación da longitud de aumento y permite alturas iniciales reales sin restringir el tamaño de cada salto.

## 12. Conteo en la imagen y cierre

Para cada $i,u$ llamemos marca de conteo a la condición siguiente en un ambiente ordinario. Se exige (577), $J_i$ y $|l-(G-F)|+|Q_j-P_i-(G-F)|\le C_{10} B$ para algún nivel $l\in\mathcal L$. Además alguno de los dos máximos de clase, recortado por debajo en la altura de su propio destino menos $C_{11}B$, aumentó al menos uno en $[u-S_0,u]$. Se fija $C_{11}> C_{10}+2$. En la imagen del éxito anterior vale esta condición por (597) y la ganancia superior a $h$, incluso con un aumento desde el vacío.

Para cada $i,u$ y a $h$ fijado se enumeran el índice del bloque y los posibles sitios $x,y$ de los extremos en radio $C\mathcal R$ de $i$. Son a lo sumo $C(1+\mathcal R)^3$ opciones deterministas. Cada redibujo a opción fija preserva la ley completa del ambiente, pues el tubo queda determinado por esa opción y se reemplaza por relojes frescos en la misma región. También conserva la medida ponderada porque $\omega_i$ no cambia. La elección dependiente del pasado y de la trayectoria se elimina sumando sobre estas posibilidades después de (593). Así, la esperanza ponderada por $\omega_i$ de la condición vieja $J_i,D_i\le z$ fuera de los fallos, multiplicada por $e^{-1.2bh}$, es a lo sumo $C(1+\mathcal R)^3$ veces la esperanza de la marca de conteo con el mismo peso. Ninguna condición sobre la selección de la cuerda queda impuesta al evaluar esta última.

Para sumar las probabilidades de las marcas de conteo volvemos a una sola evolución con ancla fija. Hay a lo sumo $R_0(2C_{10} B+2)$ niveles posibles para toda la realización. Para cada uno, a cada corte hay $\le C_0'd'$ índices por §8. Además en todas las marcas de conteo se tiene $\omega_i\le e^{C\sqrt B}\Omega(X)$ para la misma diferencia terminal $X$ de la realización. Cada máximo recortado es no decreciente y de variación total a lo sumo $C_{11}B$. Por Tonelli, integrar su incremento en la ventana móvil $[u-S_0,u]$ cuesta a lo sumo $C_{11}B(S_0+1)$, tanto en tiempo continuo como en la malla unitaria. Basta integrar primero cada unidad de variación sobre la longitud de cortes que la contienen. Los máximos y sus cambios son medibles por los conos finitos en cualquier horizonte acotado. Para las entradas de edad finita se cuentan sólo las ventanas contenidas en el intervalo de evolución.

Así, antes de normalizar, el conteo de la imagen sobre una realización está acotado por $C\mathfrak C d' B^2(S_0+1)e^{C\sqrt B}\Omega(X)$. Al tomar esperanza se puede dividir por $\mathfrak C\mathfrak M$. Junto con el borde de §10 y (585), y contando las opciones deterministas, resulta
$$
      \Lambda(D_i\le z)\le
       C(1+\mathcal R)^C e^{1.2 b h+C\sqrt B}
          +C'\mathcal A w(z+d') e^{-c h},
                    \qquad h=h_0+z+d'.
 \tag{598}
$$
Las constantes no dependen de $h_0$ una vez grande. Escogemos $h_0$ para que $C'e^{-c h_0}\le1/2$. Con él ya fijo, el primer término dividido por $w(z+d')$ está acotado, pues
$$
      \sqrt B+\sqrt h+\frac{h}{\log^{102}h}
                        =o\!\left(\frac{h}{\log^{100}(C_*+h)}\right).
$$
Al tomar el supremo que define $\mathcal A$ resulta $\mathcal A\le C''+\mathcal A/2$. Su finitud previa permite cerrar. Esto prueba (575). Además (581) y (582) valen ya con una constante en lugar de $\mathcal A_*$.

## 13. Integración en el precio y aplicaciones

### 13.1. Una medida continua sin coste de discretización

En (574) imponemos la desigualdad (577) para un nivel real $l$ estimado con medida de Lebesgue, y cambiamos el déficit, el peso y la medida por
$$
 \begin{aligned}
 D_i(l)&=\max(F,G-l)-h_i(u)-\min(P_i,Q_j-l),\\
 \omega(l)&=\Omega(l+\rho),\\
 \Lambda_{\rm c}(Y)&=\frac{1}{C_0'\mathfrak M}
   \int\!\!\int_{\mathbb R}\mathbb E\sum_i
   \mathbf1_{J_i}\mathbf1_{\{Q_i-P_i\le l<Q_j-P_j\}}
         \omega(l)Y_i(l,u)\,dl\,du .
 \end{aligned}
$$
Afirmamos que $\Lambda_{\rm c}(D_i(l)\le z)\le C w(z+d')$. Precisamos todos los cambios en la prueba.

1. Se tiene $D_i(l)\ge D_i$. Si $D_i(l)\le z$, tanto $F$ como $G-l$ están entre $h_i(u)+\min(P_i,Q_j-l)-|Y-Y_j|$ y $h_i(u)+\min(P_i,Q_j-l)+z$. En particular $|l-(G-F)|\le z+|Y-Y_j|$. El precio de (577) ya está fijado y se integra en él. Para (579) se usa la longitud $O(1+z+d')$ de los niveles a edad cero y la cota de $C_0'd'$ filas a cada nivel. La misma operación se hace en el borde de §10 con longitud $O(h)$. En ambos casos la cota del peso es la anterior y se ahorra $R_0$.
2. Para justificar la finitud previa de los dos supremos de §9 no se integra la medida de todas las filas sin restricción sobre el precio. Se usa en $D_i(l)\le z$ que $|l-(Q_j-P_i)|\le z+|Y-Y_j|$. En efecto, si $P_i\ge Q_j-l$, se compara $F\ge Y+P_i$ con el techo, y si $P_i<Q_j-l$ se usa $G-l\ge Y_j+Q_j-l$. En ese intervalo de niveles el peso es $\le\omega_i\exp(C\sqrt{z+|Y-Y_j|})$. Su longitud y este factor, multiplicados por $\Phi(B_k(u))$ si corresponde, se integran por la cola exponencial uniforme de $B_i,B_k$ dado el futuro, con $|Y-Y_j|\le C d'+B_i$. A datos fijos se obtiene un coste $\le C_{\rm datos}(1+z)e^{C\sqrt z}$, acotado tras dividir por $w(z+d')$.
3. La comparación $D_i^0(l)\le D_i(l)+h_i(u)-h_i(t_0)$ y el retroceso de §9 valen porque los niveles y los precios futuros permanecen fijos, y $\max(F,G-l)$ es un máximo contra ese mismo futuro. Se admite la elección de $k$ por $u,i,l$ y el futuro. Por Tonelli las cotas (580)–(592) se conservan con la nueva medida y su normalización.
4. Para (593)–(596) basta $D_i\le z$ y que $i,j$ pertenezcan a las clases del nivel dado. Por el primer punto, en el éxito se conserva $|l-(G'-F')|\le C_{10}B$. Sólo se usa este término de (597) junto con las dos cotas de los máximos recortados. En §12 se integra la variación de los máximos para $l$ en un intervalo de longitud $\le 2 C_{10} B$ alrededor de $G-F$ de la realización final, con $\omega(l)\le e^{C\sqrt B}\Omega(X)$ allí. De nuevo se ahorra $R_0$ y se obtiene el mismo cierre (598).

En un contacto ancho, si $h_i(u)\ge h_j(u)$ entonces $D_i(l)\le h$. Si $h_j(u)>h_i(u)$ se intercambian las familias y los índices, $l,\rho$ cambian de signo y se emplea $\Omega_{\rm inv}(x)=\Omega(-x)$ para conservar el peso y el normalizador. Los niveles de empate pertenecen a la unión numerable $\mathcal L$, de medida cero. Así $J_i$ se satisface con la orientación elegida salvo esos niveles. Sumar la cota continua para $1\le |d|\le h$ prueba (576), con el factor $C_0'$ en el caso general. En particular para $p\ge2$ y $\Omega(x)=(1+|x|)^{p-2}$ se controla también la integral con peso $|l+\rho|^{p-2}$.

### 13.2. El peso de la diferencia terminal

Para la recta clásica $h_i(0)=-ri$, $r\in K$, y los destinos $a<b$ a tiempo común $T$, pongamos $n=b-a$, $\rho=rn$, $d=1$, $F=h_a(T)$, $G=h_b(T)$. Con origen temporal trasladado al inicio y $T>0$, (575) da
$$
 \begin{aligned}
  &\int_0^T\mathbb E\sum_i
       \mathbf1_{J_i,D_i\le z}\,\Omega(Q_{i+1}-P_i+rn)\,du\\
  &\hspace{12mm}\le C\,w(z+1)
      \sup_{0\le s\le T}\mathbb E\Omega\big(h_b(s)-h_a(s)+rn\big),
       \qquad z\ge0 .
 \end{aligned}
 \tag{599}
$$
Aquí $\mathfrak C=1$. La constante es uniforme en $T,n,r,a,b$, con dependencia en $\Omega$ sólo mediante $C_\Omega$. Vale en particular para $(1+|x|)^{p-2}$, $p\ge2$ fijo, por la cota de $\log(1+|y|)$ mediante $C\sqrt{|y|}$.

Para el peso $w_N(x)=\cosh(\min(|x|,A N)/\sqrt N)$ de 085 v1 §4, el logaritmo del coseno hiperbólico es de Lipschitz uno y el cambio de su argumento está acotado por $\min(|y|,AN)/\sqrt N\le\sqrt{A|y|}$. Por tanto se puede usar $\Omega=w_N$ en (599), uniformemente en $N\ge n$. Como $w_N\le f_N$ para la prolongación por tangentes de 085, el supremo de (599) es $\le M_n$ de esa nota. Se obtiene exactamente (558) para el déficit sin traslado. No se usó la estimación exponencial (559) de las fluctuaciones ni se condicionó en la fila que realiza la interfaz.

### 13.3. Otros alcances

1. Para una sola arista de *054* v1 §1 se toma $d'=1$. Quedan (581)–(582) con $\mathcal A_*$ sustituida por una constante. En particular para un gradiente de sitio elegido por el futuro en el mismo corte la cola sigue siendo $\le C w(z+1)e^{-c x}$ en la medida con $D_i\le z$. Para conteos de antecesoras en la unidad anterior basta (581) y la cola de *018* §3. Igual que en *054* §7, en BD clásico $X_F>0,\ d_G>d_F$ implica $J_i$ y $D_i\le f_i$ tras orientar. Separar $n\le m_i+k_i<n+1$ cuesta $\le C w(n+2)e^{-c n}$ por las dos estimaciones anteriores. Se suma con una exponencial pequeña y queda (330) para $\Omega=1$ en los compactos interiores de pendientes. En el borde inicial se cuentan las antecesoras disponibles o se añaden relojes anteriores independientes para el mayorante.
2. Para $V$ en sentido inverso se usa la simetría de la matriz local y se invierte todo el orden de los relojes en la losa determinista. La prueba admite directamente la recta y la penalización de §7. En particular una penalización de módulo $\log^{-3}(2+T)$ entra en la banda para $T$ grande. Esto no identifica la ley después de seleccionar a posteriori una marca especial. Tal selección requiere antes la fórmula de adición de puntos u otra comparación de medidas.
3. La duración de búsqueda $\mathcal R=e^{\sqrt h}+O(1)$ puede superar una potencia logarítmica del horizonte. Su coste queda dentro del peso de (575) gracias al argumento de edades iniciales de §10. El equilibrio exacto se puede construir desde una copia estacionaria más antigua. Para una entrada de edad finita se respeta el inicio real. El uso del módulo de 084 permite tomar $b=(\log h)^{-102}$ en (598) y mantener a la vez el peso con potencia $100$ que se necesita en (582).
