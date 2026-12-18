# 125 · Módulo de los recorridos y de los premios acumulados

15 de diciembre de 2026, versión 1. Mismo modelo clásico, lectura física y notación de 124 v1 §§1–5. Usamos además 001 v2 §1, 085 v1 §4 con 086 v1 §13 para (559), 092 v1 §4, 109 v1 §§1–2 y, para la convergencia, 119 v1 §§1–5 y 120 v1 §4. Se controla simultáneamente el continuo de cortes y todos los empates sin declarar independientes los ensayos a las puntas de un camino aleatorio.

## 1. Dos módulos

Fijemos una losa de longitud $T\ge1$ y el precio y la ventana de 124 §1 con $L=T$. En cada geodésica entre puntas de la ventana separadas por al menos $\delta T$, escribimos $\xi(u)=\pi(u)-cu$ y $P(u)$ para el premio corregido $Z$ desde el comienzo de la trayectoria hasta la época física $u$, con la marca del corte incluida. Para $m\ge1$ y $1\le l\le T$ ponemos
$$
       M(l)=m+\log(T/l),\qquad
       R(l)=l^{2/3}M(l)^{1/3},\qquad B(l)=l^{1/3}M(l)^{2/3}.
$$
Entonces con probabilidad de fallo $\le C e^{-d m}$ se tiene, **en todas esas geodésicas y para cualquier par de fechas de cada una**, con $l=\max(1,|u-v|)$,
$$
 \begin{aligned}
       |\xi(v)-\xi(u)|&\le C(R(l)+M(l)),\\
       |P(v)-P(u)|&\le C(B(l)+M(l)).
 \end{aligned}
 \tag{915}
$$
No se pide acceso a todas las parejas para definir los caminos de esta afirmación. Cuando $M(l)\le l$, el primer término de cada cota basta, con exponente logarítmico $1/3$ para posición y $2/3$ para premio. El coste aditivo en la zona de duraciones pequeñas permite usar (915) para los recorridos crudos.

También rige con las mismas colas para las óptimas hacia los destinos de la ventana desde la recta $-qi$ a la fecha inicial de la losa, con fechas finales deterministas o variables separadas de aquélla por al menos $\delta T$. Para la entrada de equilibrio independiente de los relojes y la recta de edad previa arbitraria, probamos la versión con fallo $\le C_p m^{-p}$ a todo orden $p$ fijo. El premio acumulado excluye la altura inicial.

## 2. Recentrar cada tramo por una pendiente cercana

Trasladamos la losa a $[0,T]$, conservando el ancho transversal y cambiando sólo la referencia $b$. Las constantes siguientes son uniformes en el precio sobre el compacto. Por 109 §2, para una velocidad $c'$ en un margen fijo de $c$ hay un precio dual $q'$ en un compacto interior ampliado, con $|q'-q|\le C|c'-c|$.

Fijemos de momento $K\ge1$ y un radio global $C_0R(T)$ con $C_0$ fijo. Mostramos un control para todos los subintervalos de duración $l\ge1$ que satisfacen
$$
       M(l)\le\epsilon l,\qquad
       |\xi(v)-\xi(u)|\le K R(l),\qquad
       |\xi(u)-b|\le C_0R(T)
 \tag{916}
$$
con $v=u+l$. Cualquiera de sus geodésicas entre esas dos puntas dista de su cuerda, en toda la duración, a lo sumo $C_* R(l)$, y su premio corregido a precio $q$ tiene módulo $\le C_K B(l)$. La constante $C_*$ puede elegirse **antes** de $K$ y $C_0$. La probabilidad de fallo simultáneo es a lo sumo $C_{K,C_0} e^{-d m}$ y $\epsilon$ se elige al final.

Tomemos longitudes diádicas $h=T2^{-j}$, $j\ge0$ entero, con $h/2<l\le h$. Cubrimos los intervalos por losas de longitud $2h$ con inicio en una malla de paso $h$. Las que excedan el horizonte se pueden completar con relojes independientes. Basta considerar $h$ con $M(h)\le\epsilon h$. Bajo (916) la velocidad efectiva dista de $c$ a lo sumo $C K(M(h)/h)^{1/3}$. Se toma una malla determinista de velocidades de paso $h^{-1/3}$ que cubra ese intervalo, con a lo sumo $C(1+K M(h)^{1/3})$ elementos. Para $\epsilon$ chico están en el margen. Hacia cada consulta se usa la más próxima, $c'$, de modo que las dos posiciones en coordenadas $i-c't$ distan entre sí a lo sumo $h^{2/3}$.

En cada losa de la malla, de inicio $a$, la posición inicial en esas coordenadas está a distancia
$$
                \le C_0 R(T)+2h|c'-c|
$$
de $b+(c-c')a$. Se cubre este rango por centros a paso $h^{2/3}$. Las dos puntas se incluyen así en una misma ventana de radio $3h^{2/3}$. Aplicamos (908)–(909) para el precio $q'$ y nivel $D M(h)$ con $D$ fijo grande, en losas de longitud $2h$ y separación relativa al menos $1/4$. Se cumple el requisito del nivel si $\epsilon$ es pequeño. El número total de consultas de ventanas por $h$ es a lo sumo
$$
               C_{K,C_0}(T/h)^3 (1+M(h))^3.
$$
Esto resulta de multiplicar las cantidades de losas, velocidades y centros, usando $R(T)/h^{2/3}\le (T/h)^{2/3}M(h)^{1/3}$. Como $M(h)=m+j\log 2$, tras tomar $D$ grande independientemente de $K,C_0$ se pueden sumar los fallos con el coste anunciado.

En éxito el desvío de la cuerda está acotado por el diámetro en coordenadas con velocidad $c'$ y por tanto por $C_* R(l)$. Para el premio a precio $q'$ vale (908). Si $n$ es el desplazamiento del tramo, el coste de cambiar el centro a precio $q$ es a lo sumo
$$
         |q-q'|\,|n-c'l|+C l|q-q'|^2\le C_K B(l)
$$
por (793) y los márgenes anteriores. Los precios usados en la malla no cambian el orden de las ofertas entre puntas fijas. Queda probado el control de (916).

## 3. De la cuerda del padre al desplazamiento del hijo

Si $m\le c_0 T$, en el caso de dos puntas en la ventana, (909) a nivel $m$ da el confinamiento global de todos los caminos en radio $C_0 R(T)$, salvo coste $C e^{-dm}$. En el de la recta, (908) da simultáneamente un piso $-C B(T)$ tomando el origen entero más próximo al centro inicial. Se agranda el radio fijo en uno. Luego (907) desde cada punta final da el mismo confinamiento. En el caso de la recta de edad previa o el equilibrio independiente, basta pagar también el cambio entre el valor inicial corregido del origen ganador y el de este origen de referencia. Para un diámetro en
$$
               [2^j C_1 R(T),2^{j+1} C_1 R(T)],\qquad j\ge0,
$$
el origen está en radio $C 2^j C_1 R(T)$ de la referencia. Por (907) y el piso habría que compensar al menos $d_1 2^j C_1 B(T)$ con $C_1$ grande. La razón de este umbral a la raíz del radio es al menos $d_2\sqrt{2^j C_1 m}$. Se usa (559) en ambos sentidos y se suma en $j$. El fallo del confinamiento es aquí $\le C e^{-d\sqrt m}$, suficiente para la versión indicada. Sólo se evaluaron ventanas iniciales deterministas.

Fijamos $K$ grande para que para cualquier subintervalo de largo $l$ mayor o igual que la mitad de la duración total de la geodésica se cumpla la segunda cota de (916), pues $l\ge\delta T/2$ y $M(l)\ge m$. Tomamos además
$$
                 2^{2/3}(K/2+2C_*)\le K .
 \tag{917}
$$
Esto es posible por la independencia de $C_*$ respecto de $K$. Después fijamos $\epsilon$ como en §2 y $\epsilon<c_0$. Para cualquier intervalo de duración $l$ con $M(l)\le\epsilon l$, también vale la condición temporal si se aumenta $l$ hasta la duración de la ruta. En particular $m\le c_0 T$. Mientras se pueda, incluimos el intervalo en uno del doble de duración dentro de la misma ruta. Tras una cantidad finita de duplicaciones el desplazamiento está controlado por la elección inicial de $K$.

Descendemos en esa lista. Si el padre de duración $2l$ cumple (916), el arco de geodésica sobre el padre, óptimo para sus puntas, tiene desviación de su cuerda a lo sumo $C_*R(2l)$. Entre las dos puntas del hijo la variación de la cuerda transversal es a lo sumo $K R(2l)/2$. El desajuste en ambas puntas cuesta a lo sumo $2 C_*R(2l)$. Por (917) y $R(2l)/R(l)\le 2^{2/3}$ se obtiene el desplazamiento pedido en el hijo. El primer punto del hijo ya está en el tubo global. Se ha probado (916) en cada uno de los intervalos de la cadena y al aplicarlo al más pequeño obtenemos también el control del premio. El argumento es simultáneo para todos los intervalos, aunque la elección de la cadena se haga con los extremos de la ruta conocidos.

## 4. Intervalos cortos

Si $l=\max(1,v-u)$ y $M(l)>\epsilon l$, hacemos el siguiente control directo. Para cubrir también $m>c_0 T$, usamos primero que toda ruta hacia una de las puntas finales de la ventana tiene a lo sumo $C_2(T+m)$ marcas usadas, salvo un fallo $\le C e^{-d(T+m)}$. Basta la espera hasta el final y la cuenta factorial de 001 §1 sobre los $O_A(T+1)$ sitios finales posibles. Todas las filas quedan así en un intervalo determinista de largo $C_3(T+m)$.

Para el diádico $h$ con $h/2<l\le h$ se tiene $h\le C_\epsilon M(h)$, pues $M(l)\le M(h)+\log 2$. La malla temporal de §2 y las $O(T+m)$ filas contienen todo tramo a ensayar, prolongándolo por espera en su losa de longitud $2h$. En cada pareja de losa y fila de salida la cola factorial para al menos $\lceil C_4 M(h)\rceil$ marcas se puede hacer $\le e^{-D M(h)}$ con $D$ arbitrariamente grande al aumentar $C_4$. Además
$$
              T+m\le C_\epsilon (T/h)(1+M(h)).
$$
Se pueden por tanto pagar todas las opciones de losas y sitios y sumar sobre $h$, con fallo $\le C e^{-d m}$. Esto da a la vez las dos cotas de (915) en estos intervalos por el largo de la lista y $l\le C_\epsilon M(l)$. Si $m>c_0 T$ todos los intervalos están en este caso. Las caras anteriores a los saltos se incluyen por límites por la izquierda en los intervalos de la ruta.

## 5. Convergencia de los premios recorridos

Tomemos la realización de 119 en las unidades clásicas $L_T,D_T$ de (874). Corregimos el premio acumulado desde la fecha física de partida $a_T T$ con el precio $q$ y dividimos por $D_T$. Se observan en tiempo afín en $[0,1]$ tanto la coordenada transversal normalizada como el premio acumulado.

Para elecciones medibles de óptimos exactos con extremos en un compacto de duración positiva, convergentes casi seguramente a $(x,a;y,b)$ con geodésica única, la pareja de curvas converge uniformemente en probabilidad y en cada norma finita a
$$
  \left(\pi(w),\ \mathcal L(x,a;\pi(w),w)\right),
            \qquad w=a+(b-a)v,\quad 0\le v\le1 ,
 \tag{918}
$$
dando valor cero al segundo componente en $v=0$. En falta de acceso usamos las trayectorias auxiliares de 119 con premio auxiliar nulo. Para entrada libre de recta o equilibrio se aplica en un compacto de destinos de tiempo positivo con convergencia y unicidad límite como en 119 §4, tomando $a=0$ y $x$ el origen ganador.

Para $v$ separado de cero el segundo componente es la lectura de campo crudo en las puntas de la restricción, por optimalidad. Por 119 §§2–4 converge casi seguramente de manera uniforme en cada intervalo $[\epsilon,1]$, con todas las puntas en un compacto de la realización. Por (915), para $m$ fijo el máximo en $[0,\epsilon]$ del módulo del premio dividido por $D_T$ en éxito está acotado por
$$
        C\sup_{0<r\le C'\epsilon+1/T}
            r^{1/3}(m+|\log r|+C'')^{2/3}
                +C(m+\log T)/T^{1/3}.
$$
Para usar (915) en una losa de longitud $C_5 T$ que contenga el compacto se ajustan la separación y las unidades por factores acotados. Para las lecturas libres se toma la losa desde cero. En límite superior en $T$ el mayorante tiende a cero con $\epsilon$. Se toma primero $m$ grande para el error de probabilidad. Por convergencia en $[\eta,\epsilon]$ y después $\eta\downarrow0$ se obtiene el mismo control de probabilidad para el límite. Por monotonía del supremo al decrecer $\epsilon$ la extensión límite es casi seguramente continua. Así hay convergencia uniforme en probabilidad en todo el intervalo. Los supremos normalizados tienen normas uniformes de todo orden por (915) aplicado para todo $m$, y por tanto se tiene la convergencia en normas.

La estimación de módulos en el paisaje se puede tomar simultánea para **todas** las geodésicas entre puntas de un compacto. Se aproximan por (884) en una caja ligeramente ampliada. Para cada $m\ge1$ la probabilidad del éxito de (915) a lo largo de infinitos índices discretos es al menos $1-C e^{-dm}$. Pasando a esos índices, con convergencia de cada par de posiciones y su premio por (877) y convergencia del campo en compactos, se obtiene, con esa probabilidad, para duración normalizada $0<r\le1$,
$$
 \begin{aligned}
   |\pi(v+r)-\pi(v)| &\le C r^{2/3}(m+|\log r|)^{1/3},\\
   |\mathcal L(\pi(v),v;\pi(v+r),v+r)|
                          &\le C r^{1/3}(m+|\log r|)^{2/3}.
 \end{aligned}
 \tag{919}
$$
Aquí $v,v+r$ son fechas del dominio original de la curva límite. Los sucesos se pueden expresar por las geodésicas racionales de una caja abierta mayor y fechas densas, usando 120 §5. Los módulos del paisaje son consecuencias del control discreto, sin usarlos para establecer (915).
