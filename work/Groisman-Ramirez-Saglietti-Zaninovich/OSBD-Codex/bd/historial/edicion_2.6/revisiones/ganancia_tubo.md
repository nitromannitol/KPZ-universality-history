# Una travesía de ganancia alta frente a dos listas disjuntas

**Resultado propuesto para revisión independiente.** Para BD clásico y para la actualización simétrica de pares obtengo un mismo umbral de ganancia $S$ y la separación pedida para todo $0<a<1/4$ sin hipótesis angular, con $b=(\log h)^{-a}$. Bajo el módulo angular de §1 sirve cualquier $a>0$ fijo. Los dos extremos de cada lista disjunta pueden estar en tiempos reales diferentes, incluso elegidos al observar el ambiente. Las dos listas pueden salir del tubo y hasta regirse por reglas distintas sobre los mismos relojes.

15 de diciembre de 2026, Santiago de Chile (UTC−3), versión 1. Documento de trabajo de BD. La idea de comparar dos probabilidades a través de la pendiente de la tasa y de cambiar la ley en una cubierta proviene de [*Fluctuations and curvature in planar first-passage percolation*, archivo del 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 480–603 y 1631–1651. La construcción dirigida siguiente usa cortes a tiempos fijos, añade Poisson a lo largo de las permanencias y reserva tiempo para corregir el desplazamiento. Las conexiones y los cálculos de tasa se justifican aquí para BD.

## 1. Enunciado y alcance

Usamos *avances/001_insercion.md* v2 §1, *002_afin.md* v2 §§1–4, *003_coronas.md* v1 §5 para ocurrencia disjunta, y *046_vecinas.md* v1 §1 para las parejas. La versión sin condición angular sólo necesita la dualidad y concentración de (8)–(10), el conteo de listas y los cálculos elementales que siguen. No requiere equilibrio, (168), cotas de curvatura ni una tasa previa de excesos.

Son relojes de Poisson ordinarios independientes de tasa uno en $\mathbb Z$, sin reponer relojes en las visitas repetidas. En cada marca $i$ de la regla clásica $H$ se puede permanecer en $i$ cobrando uno o pasar a $i$ desde $i\pm1$ cobrando cero. En la regla $P$ se sustituye el par $(h_i,h_{i+1})=(x,y)$ por $(\max(x+1,y),\max(x,y))$. Se cobra uno al permanecer en $i$ y cero al cruzar la arista en cualquier sentido o permanecer en $i+1$. Ambas reglas admiten omitir marcas. El premio $Q$ de una lista es el total cobrado, los saltos usados figuran en la lista aun con pago cero. Dos listas disjuntas no usan ninguna marca común. Los núcleos se leen desde semilla en el sitio inicial, sin piso, con valor $-\infty$ en inaccesibilidad.

Sean $J\Subset(-1,1)$ un compacto de direcciones, $A,M\ge1$ fijos y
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

**Lema.** Para todo $0<a<1/4$, existe un número determinista $S=S(h,L,z,b)$, común a las dos reglas, con
$$
       S/h\longrightarrow\infty,\qquad S/L\longrightarrow0.
$$
Los límites y las cotas siguientes son uniformes en las direcciones de $J$. En particular $2Mh\le S\le G(L,z)/2$ para $h$ grande. Para cada regla se tiene
$$
 \mathbb P\{\exists\ \pi:(0,0)\to(z,L),\
          \pi\subset\mathcal T_1,\ Q(\pi)\ge G(L,z)+S\}
           \ \ge\ \exp(-(1+o(1))b h).
 \tag{U}
$$
En el mismo ambiente consideremos dos listas, cada una para cualquiera de las reglas. Para cada lista $\pi_i$ sean $t_i,d_i$ su duración y desplazamiento. Entonces
$$
 \mathbb P\{\exists\ \pi_1,\pi_2\ \text{disjuntas},\
       \text{sus cuatro extremos en }\mathcal T_A,\
       Q(\pi_i)\ge G(t_i,d_i)+S-Mh,\ i=1,2\}
       \ \le\ \exp(-(2-o(1))b h).
 \tag{D}
$$
Los signos de los errores dan en particular $1.1$ en (U) y $1.7$ en (D). Se puede usar $t_i g(c)$ o $t_i v(r)-r d_i$ con $r$ de apoyo en $c$ como centro de cada tramo. La prueba da (U) dentro de un tubo de radio $o(bh)$, de modo que también se admite ancho total $h$. Para una dirección real fijada de antemano se toma $z$ a distancia $\le1$ de su producto por $L$ y se amplía un poco $J$. La diferencia de centros de forma de la travesía completa es $O(1)$ y el error transversal es $\le1$. El margen que se deja en §6 absorbe ambos.

**Variante angular condicional.** Para cualquier $a>0$ fijo valen las mismas conclusiones bajo la siguiente hipótesis sobre la forma. En un compacto interior con margen alrededor de $J$, se elige en cada $c$ un apoyo $r_c$ con $v(r_c)-r_c c=g(c)$. Para cada $D>0$ fijo y $s$ suficientemente grande, uniformemente en $c$ y en $x$ del compacto ampliado,
$$
       v(r_c)-r_c x-g(x)\le s^{-1/10}
             \quad\Longrightarrow\quad |x-c|\le(\log s)^{-D}.
 \tag{A}
$$
Sólo se precisan $x$ muy próximos a $c$ y para un $a$ dado basta un $D$ finito grande según $a$. Si se conoce el módulo para otro exponente positivo en vez de $1/10$, se cambia $s$ por una potencia fija y se aumenta $D$. También basta el módulo inverso logarítmico para $R=-g'$ en compactos con margen. En efecto, para $x>c$ la separación respecto del apoyo es al menos $(x-c)(R((x+c)/2)-R(c))/2$ por convexidad de $-g$, y análogamente al otro lado. Si $|x-c|\ge s^{-1/20}$, la diferencia de precios en media cuerda es entonces a lo sumo $2s^{-1/20}$ bajo la premisa de (A), y se traspasa el módulo aumentando el exponente logarítmico. La mera continuidad directa de $R$ no da esta implicación.

## 2. Tasa de exceso común a las dos reglas

Escribo $K_t(x,y)$ para cualquiera de los dos núcleos sobre una losa de tiempo $t$. El número de marcas de una lista desde un sitio fijo satisface
$$
  \mathbb P\{\exists\ \text{lista de longitud}\ge j\}
                  \le C_0^j t^j/j!.
 \tag{1}
$$
En efecto se toman las primeras $j$ marcas y se enumeran a cada paso las elecciones del reloj y de permanencia o salto. Para los pares bastan cuatro elecciones. La integral factorial en tiempos ordenados sigue siendo $t^j/j!$ con columnas repetidas. El mismo argumento funciona hacia atrás. Es suficiente para todos los controles de accesibilidad extrema y para escoger un testigo medible entre listas finitas.

Para $K=H$ empleamos en compactos interiores (9)–(10) de *002*. En particular para $t$ grande, $d/t$ en el compacto y una constante uniforme,
$$
    \mathbb P\{H_t(0,d)\ge G(t,d)-C t^{3/5}\}=1-o(1).
 \tag{2}
$$
La desigualdad superior que usaremos, para $|r|$ acotado, es
$$
 \mathbb P\{\exists x:\ K_t(x,y)+r(y-x)>t v(r)+w\}
             \le C\exp[-c_0\min(w^2/t,w)]\quad(t\ge1,\ w\ge0).
 \tag{3}
$$
Para $K=H$ se usa (8) y $m_r(t)\le t v(r)$. Para $K=P$ basta (275) de *046*,
$$
  \max(H_t(x,y),H_t(x,y-1)-1)
       =\max(P_t(x,y),P_t(x+1,y)-1).
 \tag{4}
$$
En efecto la derecha domina $P_t(x,y)$ y la corrección del precio al cambiar $y$ por $y-1$ está uniformemente acotada. La identidad se obtiene entrelazando $U_i$ y $V_i$ con $(L_0 h)_j=\max(h_j,h_{j-1}-1)$, es decir $L_0 U_i=V_i L_0$. Se permite $-\infty$. Para (2) con $K=P$ se reserva una primera duración $\sqrt t$ para alcanzar desde cero tanto cero como uno. Salvo fallo $e^{-\sqrt t}$ hay una marca de la arista cero. En el tiempo restante, (4) garantiza desde alguna de las dos entradas al menos el premio de $H$ desde cero. La forma cambia $O(\sqrt t)$ por Lipschitz local y el margen del compacto. Así (2) vale para ambas reglas.

Para $c$ fijo y cualquier $B>0$ con $Bc\in\mathbb Z$, consideremos
$$
 I_c^K(u)=\lim_{k\to\infty}-\frac1{kB}
       \log\mathbb P\{K_{kB}(0,kBc)\ge kB(g(c)+u)\}.
 \tag{5}
$$
La concatenación independiente da subaditividad de los logaritmos negativos y existencia del límite como ínfimo. Todo umbral finito tiene probabilidad positiva, por ejemplo exigiendo los saltos monótonos en la primera mitad del tiempo y suficientes cobros en el destino en la segunda. El límite es finito, no negativo y no decreciente. Es convexo en $u$. Para $u_1<u_2$ se concatenan $\lfloor\lambda k\rfloor$ periodos tomados en un bloque con umbral $u_1$ y los restantes en otro bloque con umbral $u_2$. La ganancia exigida es al menos la de la combinación con peso $\lambda$ en $u_1$. Pasar al límite prueba convexidad, por lo que hay continuidad. De (2) se obtiene valor cero para $u<0$ y por continuidad también en cero.

La tasa de $H$ es independiente del periodo $B$. Dado otro periodo $B'$, después de $kB$ se completa hasta $mB'$ con $m=\lceil(kB+2)/B'\rceil$ mediante un desplazamiento $c(mB'-kB)$ entero y acotado en tiempo entre $2$ y $2+B'$. El coste probabilístico del conector es acotado para $B'$ fijo y su premio es no negativo. Se compara en $u-\epsilon$ para absorber el tiempo extra, se pasa a $k\to\infty$ y luego $\epsilon\downarrow0$, y se intercambian los periodos.

La misma tasa sirve para $P$. Para pasar de $H$ a $P$ se añade **una** unidad de tiempo al principio del bloque completo de longitud $kB$. Una marca de la arista cero permite utilizar cualquiera de las dos entradas en (4). Para pasar de $P$ a $H$ se añade una unidad al final. Una marca clásica en el destino permite llegar también desde su vecino izquierdo según (4). En ambos casos la probabilidad se multiplica al menos por $1-e^{-1}$. Se completa desde la nueva duración al siguiente periodo con margen de dos unidades como antes. En el límite obtenemos igualdad, sin identificar los dos núcleos trayectoria por trayectoria. Escribimos $I_c$ para la tasa común.

Para $0\le u\le1$, (3) con un apoyo en $c$ da
$$
                        I_c(u)\ge c_J u^2 .
 \tag{6}
$$
Los apoyos están en un compacto de precios reales por coercividad de $v(r)-rc$ en $J$. También $g(c)\ge1-|c|$ por $v(r)\ge\max(1,|r|)$.


## 3. Cambio de intensidad y pendiente inicial

**Cambio local.** Sea $n$ grande y $y$ un entero con $|y-nc|\le1$. Tomemos una región determinista $\mathcal B$ de relojes de volumen $V$ para la medida de conteo por Lebesgue. Supongamos que con probabilidad al menos $e^{-H_0}$ existe un camino clásico de cero a $y$ en tiempo $n$ con premio $\ge ng(c)-C n^{3/5}$ cuya columna de permanencia pertenece a $\mathcal B$ durante al menos $n/2$ unidades de tiempo. Para $C' n^{-2/5}\le\alpha\le1$,
$$
             I_c(\alpha/8)\le C\,\frac{1+H_0+V\alpha^2}{n}.
 \tag{7}
$$
Se selecciona ese camino en el ambiente de base y se añaden marcas independientes de intensidad $\alpha$ en $\mathcal B$. En su traza vertical el conteo nuevo es condicionalmente Poisson de media al menos $\alpha n/2$. Con probabilidad al menos $1/2$ da $\alpha n/4$ o más cobros sin perder las marcas utilizadas antes. Los retornos usan intervalos temporales disjuntos. Las marcas restantes se omiten. Tomando $C'$ grande el premio nuevo alcanza $n(g(c)+3\alpha/16)$. La densidad de la superposición respecto de la ley ordinaria es $e^{-\alpha V}(1+\alpha)^{N(\mathcal B)}$, de segundo momento $e^{V\alpha^2}$. Cauchy da probabilidad ordinaria al menos $\tfrac14 e^{-2H_0-V\alpha^2}$ para ese premio.

Para corregir el redondeo se concatenan $k$ copias de la última conexión y se completa hasta duración $mB$, con $m=\lceil k(n+D_0)/B\rceil$ y $D_0$ fijo tan grande que $\max_{c\in J}|c|+1/D_0<1$. El desplazamiento que falta es $c(mB-kn)+k(nc-y)$ en tiempo $mB-kn\ge kD_0$. Su velocidad queda en un compacto interior y basta alcanzarlo, con probabilidad que tiende a uno por (2). Para $n$ grande $\alpha n\gg1$ absorbe la pérdida fija por copia de $D_0$ unidades de forma y de ganancia. Pasar a $k\to\infty$ prueba (7) con constantes independientes del periodo elegido.

**Cubierta sin condición angular.** Escojamos $n=s^4$, $s$ entero grande. Por (1)–(2) y Lipschitz local de $g$, con probabilidad $\ge1/2$ hay un camino como en (7), de longitud en marcas a lo sumo $C_1 n$. Representamos el recorrido en el plano tiempo-espacio, añadiendo segmentos horizontales en el eje espacial a tiempo fijo para los saltos. Sus tiempos de permanencia siguen representados por segmentos paralelos al eje temporal. La longitud total es a lo sumo $(1+C_1)n$. Parametrizamos la curva $X$ a velocidad constante en $[0,n]$, con constante Lipschitz uniforme, sin identificar ese parámetro con el tiempo de los relojes.

Para cada intervalo diádico $I$ del parámetro, sean $e_I$ la máxima distancia al interpolante lineal, medida a igual parámetro y dividida por $|I|$, y $\delta_I$ esa misma cantidad en el punto medio. Si $\mathcal D_j$ es el nivel de longitud $n2^{-j}$,
$$
       \sum_{j\ge0}2^{-j}\sum_{I\in\mathcal D_j}\delta_I^2\le C.
$$
En efecto la pendiente vectorial del interpolante cambia en las dos mitades por vectores opuestos de norma $2\delta_I$. Las energías integradas se suman por ortogonalidad y están acotadas por $C n$. La interpolación sucesiva da
$$
 e_I\le\sum_{k\ge0}2^{-k}
     \max_{I'\subset I,\ |I'|=2^{-k}|I|}\delta_{I'},\qquad
 e_I^2\le C\sum_{k\ge0}2^{-3k/2}
     \sum_{I'\subset I,\ |I'|=2^{-k}|I|}\delta_{I'}^2 .
$$
Al promediar a nivel $j$ el paso a $j+k$ cuesta $2^k$. Queda la misma cota de energía para $e_I^2$. Entre los niveles de longitud $l\in[n^{1/10},n^{1/5}]$ hay al menos $c_1\log n$ opciones. Alguna satisface
$$
      (l/n)\sum_{|I|=l}e_I\le\eta,\qquad
                    \eta=C_2(\log n)^{-1/2}
$$
por Cauchy y la elección de $C_2$.

A ese nivel se redondean los extremos a malla $\eta l$ en ambas coordenadas. Hay $\le C\eta^{-2}$ elecciones por paso, pues las cuerdas tienen longitud $\le C l$ y el arranque es fijo. Se registran también $k_I=\lceil e_I/\eta\rceil$, con suma $\le 2n/l$, por lo que sus listas son a lo sumo $e^{C n/l}$ por composiciones. Se toman los relojes en los entornos de radio $(k_I+4)\eta l$ de las cuerdas redondeadas, dentro de $[0,n]$. Cada entorno tiene volumen $\le C(k_I+1)\eta l^2$. Para verlo se ensanchan en media unidad espacial las rectas de los sitios enteros y se usa que $\eta l\ge1$ y $(k_I+4)\eta\le C$.

Se cubrió toda la traza de toda curva admisible en alguna de las familias deterministas. Repartiendo la probabilidad $\ge1/2$ sobre los $O(\log n)$ niveles y luego sobre la familia de un nivel, se encuentra un miembro con
$$
             H_0\le C(n/l)\log\log s,\qquad V\le C n\eta l .
$$
Con $\alpha=l^{-1}\sqrt{(\log\log s)/\eta}$ se tiene $\alpha\gg n^{-2/5}$, $\alpha\gg1/s$ y $\alpha\le1$. De (7), convexidad y no negatividad,
$$
 \sup_{c\in J}\ \sup_{0\le x<y\le1/s}
        \frac{I_c(y)-I_c(x)}{y-x}
 \ \le\ C\frac{\sqrt{\log\log s}}{(\log s)^{1/4}} .
 \tag{8}
$$
En efecto cada secante se acota por $I_c(\alpha/8)/(\alpha/8-1/s)$, y tanto el coste de selección como $V\alpha^2$ son $O((n/l)\log\log s)$ uniformemente en el nivel elegido.

## 4. Mejora bajo el módulo angular

Bajo (A) afirmo que el lado derecho de (8) se reemplaza por $(\log s)^{-F}$ para cualquier $F>0$ fijo y $s$ grande. Tomemos $J_0>F+2$, $D_1>2J_0$ y usemos (A) con $D=D_1+2$. Mantenemos $n=s^4$. Cortamos el tiempo en bloques de duración $s$, cada uno en $m_0=\lceil(\log s)^{D_1}\rceil$ intervalos de duración $t=s/m_0$.

Con probabilidad al menos $1/2$ existe la conexión de (7) con longitud $\le C_1 n$ y además se cumplen los siguientes controles. Para cada intervalo corto y cada destino en $[-C_1 n,C_1 n]$ se tiene la cota superior afín (3) a error $t^{3/5}$ para el precio $r=r_c$ y para los apoyos $r_\pm$ de $x_\pm=c\pm(\log s)^{-D_1}$. Desde todo sitio de esa caja al comienzo de cada intervalo las listas tienen longitud a lo sumo $C_3 t$. En efecto los tres precios están acotados, y bastan (1) y (3) con una unión polinómica sobre sitios e intervalos. Para la estimación de exceso sólo hacen falta los destinos de los intervalos, sin restringir los orígenes que consulta el máximo afín.

Llamamos malo al intervalo de desplazamiento $d$ de la conexión con $|d/t-c|\ge(\log s)^{-D_1}$. Si el exceso de velocidad es hacia la derecha, la desigualdad a precio $r_+$ y $r_+\ge r$ dan
$$
 Q+r d\le t(v(r_+)-(r_+-r)d/t)+t^{3/5}
 \le t(g(x_+)+r x_+)+t^{3/5}
 <t v(r)-t s^{-1/10}+t^{3/5}.
$$
La última desigualdad es la contrapositiva de (A). Si es hacia la izquierda se usa $r_-\le r$ y $d/t\le x_-$. El argumento incluye desplazamientos que exceden la velocidad uno, sin evaluar $g$ en ellos. En los demás intervalos basta el precio $r$. La ganancia total más $ry$ es al menos $n v(r)-C n^{3/5}$. Al sumar, la proporción temporal de intervalos malos es a lo sumo
$$
              C s^{1/10}(n^{-2/5}+t^{-2/5}).
$$
Incluso multiplicada por $m_0$ tiende a cero. En consecuencia durante al menos $n/2$ unidades la ruta recorre bloques completos sin intervalo malo. En tal bloque está a distancia $\le s(\log s)^{-D_1}+(C_3+1)t$ de la recta de velocidad $c$ por el punto inicial del bloque. La suma de las desviaciones en los cortes da el primer término y el conteo de marcas da el segundo.

Para cada bloque se registra sólo su sitio inicial, también en los bloques que contienen intervalos malos. La unión de los tubos indicados, uno por bloque, cubre la traza durante al menos $n/2$ y hay a lo sumo $(2C_1 n+3)^{n/s}$ listas de sitios. Alguna cubierta satisface
$$
              H_0\le C(n/s)\log s,\qquad
              V\le C n s(\log s)^{-D_1}.
$$
Tomando $\alpha=(\log s)^{J_0}/s$ en (7) se obtiene $I_c(\alpha/8)\le C(\log s)/s$. Las secantes de (8) valen por tanto a lo sumo $C(\log s)^{1-J_0}\le(\log s)^{-F}$, como se afirmó. Este argumento angular usa el apoyo de la dirección macroscópica en la suma, sin hipótesis sobre pendientes de tramos seleccionados.


## 5. De la tasa infinita a una travesía en tubo

El paso siguiente vale para cualquiera de las dos reglas. Sea
$$
    p_h=bh/L,\qquad 0<\tau\le1,\qquad I_c(\tau)=p_h .
$$
En §6 se elige $\tau$. Probaré que existe una travesía de $(0,0)$ a $(z,L)$, dentro de radio $o(bh)$ y con premio $\ge L(g(c)+\tau)-o(bh)$, con probabilidad $\ge\exp(-(1+o(1))b h)$. Todo error pequeño se controla uniformemente en $c$ y $\tau$ bajo estas condiciones. Sólo se usa que $b$ es una potencia logarítmica inversa fija.

**Bloques temporales.** Póngase
$$
  \beta=(1+\xi)/2,\quad N=\lceil L/h^\beta\rceil,\quad
  m=L/N,\quad D_h=h^{(1-\xi)/4}.
$$
Tenemos $N\asymp m\asymp h^\beta$, $N\log(2+m)=o(bh)$ y $D_h m\asymp h^{(3+\xi)/4}=o(b h/\log h)$. Por (5) con $B=L$, para $k$ suficientemente grande el suceso de conexión de $(0,0)$ a $(kz,kL)$ con premio $\ge kL(g(c)+\tau)$ cuesta a lo sumo $k b h(1+1/\log h)$ en logaritmo negativo. Intersectarlo con longitud de la lista $\le C_4 kL$ cuesta a lo sumo $\log2$ adicional por (1), pues $p_h\to0$. La elección de $k$ puede depender de la dirección y de $h$. Todas las cotas posteriores son independientes de cuán grande haga falta elegirlo.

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
 \tag{9}
$$
La corrección $\log 2$ y la entropía de las sucesiones están absorbidas uniformemente. No se ha condicionado la ley de cada bloque en que lo use un ganador.

**Eliminar bloques desmesurados.** Para $j>D_h m$, (1) y $j!\ge(j/e)^j$ dan $r(j,d,q)\ge j\log(j/(e C_0m))\ge c_\xi j\log h$. Así la suma de $j$ en estos bloques es $O(k b h/\log h)$ por (9). Sustituimos sus ternas por $(0,0,0)$, con $r=0$ pues se permite la lista vacía. Se pierde a lo sumo esa suma en premio y en módulo del error de desplazamiento, conservando todas las duraciones. Si $(\bar d,\bar q,\bar r)$ son los promedios corregidos en los $kN$ bloques, queda
$$
 \begin{aligned}
 |N\bar d-z|&\le C b h/\log h,\\
 L(g(c)+\tau)-C b h/\log h&\le N\bar q\le C_4 L,\\
 N\bar r&\le (1+o(1))b h.
 \end{aligned}
 \tag{10}
$$
El promedio de las ternas $(d,q,r)$ es combinación convexa de a lo sumo cuatro de ellas. Si hay más, los vectores $(1,d,q,r)$ son linealmente dependientes, y se modifican los pesos en esa dependencia hasta anular uno manteniendo los demás no negativos. Se repite. Escribamos $w_i$ para los pesos y $(j_i,d_i,q_i,r_i)$ para los tipos conservados. Se tiene $j_i\le D_h m$, y no se supone una cota del mismo orden para $r_i$.

**Programación y conector.** Reservamos al final un número entero de bloques con duración total
$$
 R=m\left\lceil\frac{bh}{m\sqrt{\log h}}\right\rceil
       \sim\frac{b h}{\sqrt{\log h}},\qquad N'=N-R/m .
$$
Para $j=1,\dots,N'$ se concatena, en un orden fijo, un bloque del tipo $i$ cada vez que $\lfloor j w_i\rfloor-\lfloor(j-1) w_i\rfloor=1$. Se concatenan de manera consecutiva, sin esperar al tiempo $jm$ en cada paso de este contador. Tras el paso $j$ hay entre $j-4$ y $j$ bloques físicos. Al terminar se completan los que falten hasta $N'$ con la lista vacía. A cada paso el desplazamiento se aparta de $j\bar d$ en $\le4D_h m$ por redondeo, y en un paso se usan a lo sumo cuatro bloques. Dentro de cada bloque el movimiento no excede $D_h m$. Por (10), a todo tiempo del prefijo la distancia al eje del tubo es por tanto
$$
           O(D_h m+b h/\log h)=o(R).
$$
La probabilidad de los sucesos prescritos es al menos
$$
 \exp\left(-\sum_i\lfloor N'w_i\rfloor r_i\right)
       \ge \exp(-N'\bar r)\ge\exp(-(1+o(1))bh).
$$
Se redondea hacia abajo para evitar costes extraordinarios de un tipo raro. El premio acumulado es al menos $N'\bar q-4D_hm\ge L(g(c)+\tau)-O(R)$ por (10). En el tiempo final $R$ queda un desplazamiento $cR+o(R)$ en un compacto interior de velocidades. Se pide un conector monótono que recorra los saltos requeridos y espere el resto. Su tiempo de ejecución es suma de tantas exponenciales de media uno, en ambas reglas. Por el margen del compacto tiene probabilidad $1-o(1)$ y usa una losa independiente. No se exige premio positivo. Su distancia al eje es $O(R)$ en todo instante. Esto demuestra la travesía, incluso en un tubo de radio $O(bh/\sqrt{\log h})$.

## 6. Elección del umbral y dos listas

Sea $s=\lfloor(L/h)^{1/4}\rfloor$. Tenemos $\log s\asymp\log h$ a $\xi$ fijo. Por (6), $I_c(1/s)\ge c_J s^{-2}>b h/L$ para $h$ grande y $I_c(0)=0$. Por continuidad elegimos $\tau\in(0,1/s)$ con $I_c(\tau)=b h/L$. Por (8) para $0<a<1/4$, o por §4 con $F>a$ bajo (A), todas las pendientes secantes en $[0,1/s]$ son $\le\varepsilon_h b$, con $\varepsilon_h\to0$ uniforme. En particular $\tau L/h\ge1/\varepsilon_h$. Tomamos
$$
                            S=\tau L-h .
 \tag{11}
$$
Se tiene $S/h\to\infty$ y $S/L\to0$. Por §5 la ganancia disponible es $\tau L-O(bh/\sqrt{\log h})$, que supera $S$ con un margen de orden $h$. Esto prueba (U).

**Extremos a tiempos libres.** Sean los extremos $(x,u),(y,w)$ de una de las listas de (D) con $u\le w$, $d=y-x$ y $t=w-u$. Se cumple $|d-ct|\le2Ah$. Para $|d|\le t$, por Lipschitz local de $g$ y su acotación global,
$$
                 G(t,d)\ge t g(c)-C_J|d-ct| .
$$
En efecto si $d/t$ está fuera del compacto con margen, $|d-ct|$ ya es al menos una fracción fija de $t$. Para $|d|>t$ se tiene $t\le 2Ah/(1-\sup_J |c|)$ y basta cualquier centro no negativo. Se sigue que cada premio satisface $Q\ge t g(c)+S-C_5 h$. La misma cota vale para los otros dos centros del enunciado. De forma independiente, si se descartan todas las duraciones $t\le C_6 h$ con $C_6$ fijo, la probabilidad de una sola lista con centro no negativo y premio $\ge S-Mh$ en tal tiempo es $\le e^{-\omega(h)}$, por (1) con $j=\lceil S-Mh\rceil\gg h$ tras la discretización siguiente. Aquí $e^{-\omega(h)}$ significa que el logaritmo negativo dividido por $h$ diverge.

Se puede prolongar el intervalo hacia fuera hasta tiempos enteros, añadiendo esperas sin usar marcas. Para incluir cualquier convención de corte se permite ensanchar una unidad más a cada lado, truncando en $0,L$ y usando la malla $(\mathbb Z\cap[0,L])\cup\{L\}$. Casi seguramente no hay marcas en esos tiempos deterministas. La duración $t'$ aumenta a lo sumo en cuatro, no se altera la lista y se conserva su disjunción con cualquier otra. Basta pues estudiar $O((1+L)^4)$ elecciones de tiempos y sitios por lista, con
$$
     t'\le L,\qquad |d-ct'|\le C_7 h,\qquad
                        Q\ge t' g(c)+S-C_8h .
 \tag{12}
$$
Los sitios posibles están en una caja determinista de radio $O(L)$. La duración nula no permite tal ganancia.

**Coste de una lista con extremos fijados.** Sea $p$ la probabilidad de la última desigualdad de (12) para un par que cumpla las dos primeras restricciones, sin restringir la trayectoria. Trasladamos el inicio a cero. Para un $D_2$ fijo grande, pongamos $\bar L=L+D_2h$ y $m_k=\lceil k\bar L/L\rceil$. Se concatenan $k$ conexiones independientes de duración $t'$ y desplazamiento $d$, y se completa hasta $(m_k z,m_k L)$. La duración y desplazamiento restantes son
$$
           F_k=m_k L-kt'\ge kD_2 h,\qquad
           d_k=m_k z-kd=c F_k+k(ct'-d).
$$
La elección $\sup_J|c|+C_7/D_2<1$ garantiza un compacto interior para la conexión restante, aun cuando $t'=L$. Por (2) y Lipschitz local, con probabilidad que tiende a uno para $k\to\infty$ a $h$ fijo, el conector independiente cobra al menos
$$
               F_k g(c)-C_9 k h-C F_k^{3/5}.
$$
Por tanto, usando (5) y continuidad en el umbral,
$$
      -\log p\ \ge\ \bar L I_c\left(\frac{S-C_{10}h}{\bar L}\right),
             \qquad C_{10}=C_8+C_9 .
 \tag{13}
$$
Para comprobar el sentido se exige en el bloque total la ganancia por unidad $(S-C_{10}h)/\bar L-\epsilon$. Para $k$ grande el evento concatenado la alcanza con probabilidad al menos $p^k(1-o(1))$. Se divide el logaritmo negativo por $k$ y se hace tender $\epsilon$ a cero después de $k$. La duración adicional en $\bar L$ evita pedir desplazamientos casi instantáneos al corregir los extremos.

El argumento de $I_c$ en (13) está en $[0,\tau]$ para $h$ grande y dista de $\tau$ a lo sumo $(1+C_{10}+D_2\tau)h/\bar L$ por (11). La cota de pendientes secantes da
$$
       -\log p\ge \bar L I_c(\tau)-o(bh)\ge (1-o(1))bh .
 \tag{14}
$$

**Disjunción.** Para cada par de elecciones de los datos de (12), los sucesos de alcanzar el umbral son crecientes en las marcas. Cada lista admisible los certifica por sus puntos presentes. Se aplica la desigualdad de *003_coronas* v1 §5, primero en caja y después por agotamiento. Para recordar la justificación, en Bernoulli de parámetro $p_0\le1/2$, las secciones crecientes $A_i,B_i$ por el último bit satisfacen que, con bit cero, se requiere $A_0\square B_0$, y con bit uno se requiere $A_1\square B_0$ o $A_0\square B_1$. La intersección contiene $A_0\square B_0$. Si $a_i,b_i$ son las probabilidades de esas secciones, por inducción la ocurrencia disjunta cuesta a lo sumo
$$
      (1-2p_0)a_0 b_0+p_0(a_1 b_0+a_0 b_1)
       \le\mathbb P(A)\mathbb P(B),
$$
pues la diferencia es $p_0^2(a_1-a_0)(b_1-b_0)$. En una región finita se parte de Poisson de tasa $l\ge2$ y se retienen puntos con probabilidad $1/l$. Se aplica la desigualdad condicionando en la lista gruesa. Dos retenciones independientes dada esa lista comparten sólo Poisson de tasa $1/l$, y las partes exclusivas son independientes de tasa $1-1/l$. Por acoplamiento en volumen finito la probabilidad condicional de cada suceso converge en segunda media a su probabilidad ordinaria. Se pasa así al producto. Una pareja concreta de listas usa una caja finita, aunque se autorice salir del tubo. Las dos reglas pueden diferir porque lo que se certifica en común es la presencia de marcas, con disjunción de los dos conjuntos de puntos.

Por (14) la probabilidad por elección de extremos y reglas es $\le\exp(-(2-o(1))bh)$. La unión sobre $O((1+L)^8)$ pares y las cuatro elecciones de reglas conserva el exponente, dado que $\log L=o(bh)$. Esto concluye (D).

## 7. Precisiones de uso

* Los parámetros $h,L,z$ y el eje del tubo son deterministas antes del muestreo. Se admiten traslaciones deterministas y cualquier familia finita con logaritmo de su tamaño $o(bh)$ en la cota superior, por unión. En una losa redibujada de manera independiente sirve también el enunciado condicional dadas sus dimensiones y extremos previamente elegidos.
* Para exigir además que en el mismo ambiente del éxito de (U) no haya las dos listas de (D), se resta la última probabilidad. Queda la cota $\exp(-(1+o(1))bh)$. No se condiciona después en una ruta elegida por ser óptima en esa losa.
* La mejora de §4 exige control del **inverso** angular o de la separación de la forma respecto de su apoyo. La parte incondicional hasta $a<1/4$ no lo utiliza. Ninguna de estas pruebas da por sí sola una estimación de contactos en un ambiente ya explorado.

