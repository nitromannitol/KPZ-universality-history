# Los datos que quedan fuera de un recinto

Para comparar los contactos correspondientes a dos distancias $n\le n'\le 2n$ trabajaremos a un mismo precio $r$. El propósito de las próximas estimaciones es preparar la comparación mirando sólo los relojes exteriores a cada recinto. Haremos las pruebas para $n$ y las mismas valdrán para $n'$ en los índices comunes. Tomamos
$$
  N=\log_2 n,\qquad \mathcal J_n=[N/4,N/2]\cap\mathbb Z,\qquad
  S=2^j/c,\quad B=B_S,\quad R=B^2,\quad
  d_j=2^{\lfloor\log_2 R\rfloor},\quad w=d_j/R,\quad j\in\mathcal J_n .
$$
Así $1/2<w\le1$. El tiempo $t$ y la posición transversal $i-ct$ se dividen en intervalos de largos $S,d_j$ con extremos múltiplos de esos largos, cerrados a izquierda y abiertos a derecha. Para una celda $C$ de centro $(t_C,x_C)$ en esas dos coordenadas se usan
$$
          s=(t-t_C)/S,\qquad x=(i-ct-x_C)/R,\qquad
          U_C=\{|s|\le2,\ |x|\le W\}.
$$
En particular $C$ tiene anchos $1,w$. En este capítulo $W$ es un radio fijo grande. Escribimos $\mathcal O_C$ para todos los relojes **fuera** de $U_C$. Con probabilidad uno las fronteras de toda esta familia numerable de recintos deterministas no llevan marcas, por $c>0$. Los ensayos de evitación miran ambas caras de un salto.

## Subdivisión y traslado exactos

La malla de sitios de la celda se identifica con la de cualquier otra del mismo índice y precio. La traslación en tiempo es múltiplo de $S$ y la traslación en filas es entera por $cS=2^j$. Los sitios $x=0$ en $s=0,\pm2$ existen, pues $2^j,d_j$ son pares para $n$ grande. Las subdivisiones a índices inferiores se conservan por divisibilidad, aun cuando el ancho espacial se repita.

Hay $d_0>0$ tal que $R_{2t}/R_t\ge1+d_0$ para $t$ grande. En efecto si $B_{2t}/B_t=1+\epsilon$ con $0<\epsilon<1$, ponemos $h=1/B_{2t}$. De (Radios) en los centros de los dos intervalos de largo $\epsilon h$ que se agregan, y de la comparación de centros al radio $h$, resulta
$$
      w_{(1+\epsilon)h}(r)\le(1+C\epsilon^\alpha)w_h(r),
       \qquad 2\le(1+\epsilon)^2(1+C\epsilon^\alpha)
$$
por la definición del reloj. Esto separa $\epsilon$ de cero. De madre a hija inmediata el corrimiento transversal del centro es a lo sumo $R/2$, así que $1/2+W/(1+d_0)\le W$ basta para la inclusión de los recintos espaciales. En tiempo basta $1/2+2/2<2$. Para $k$ generaciones y $q=2^{-k}$ obtenemos
$$
       U_{C'}\subset U_C,\qquad
       \#\{C'\subset C\text{ de índice }j-k\}
              =2^k\,d_j/d_{j-k}\le C_* q^{-(1+2\Theta)} .
 \tag{Hijas}
$$
Aquí $C'$ es una de las descendientes, que también llamaremos hijas, y se usó (Reloj) con los redondeos espaciales. La inclusión de recintos se requiere sólo a lo largo de la descendencia.

## Enunciado de frecuencia

Para una celda cuyo corte $s=2$ es anterior al presente usamos tres listas en unidades de $B$, restando a cada una su valor en el sitio $x=0$ de su corte.

- $f$ es la altura centrada a $s=-2$.
- $P,Q$ son los premios futuros centrados desde $s=2$ hacia $0,n$ a tiempo físico cero, respectivamente.

Se pide acceso desde el sitio de anclaje para ambos destinos. En los demás sitios se deja $-\infty$ sin acceso. Estos datos son exteriores por causalidad y por la sustracción del valor de anclaje para $f$. Para $f$, los premios de la caja y los precios de salida se utiliza siempre el mismo centrado afín antes de las sustracciones. Los valores no cambian al volver a sortear el interior con el mismo exterior.

Fijemos $\eta>0$. Decimos que una condición exterior tiene la frecuencia pedida si con a lo sumo $\eta N$ índices excepcionales se cumple en las celdas correspondientes a los siguientes puntos, salvo los fallos indicados.

1. En la ley ordinaria, en la fila de la separación, simultáneamente para todos los tiempos desde el de la separación hasta una unidad después. El fallo tiene probabilidad $O(n^{-\kappa})$ para algún $\kappa>0$.
2. Bajo $\nu_n$, en el punto marcado, con probabilidad de fallo $\le C_p(\log n)^{-p}$ para todo $p>0$.

Se puede dividir el presupuesto de índices excepcionales entre un número fijo de condiciones. Todos los parámetros son locales uniformes en $r$. Las condiciones que construiremos son las de los datos y los caminos exteriores, las de un sorteo ordinario del recinto y las de premios locales dentro de éste.


## Puertos para los dos destinos

Se pueden fijar $D\ge2$ y $d>0$ tales que para cada $\lambda>0$ pequeño se puede dar una malla finita en $[-D,D]$ y un radio $\zeta>0$ con los requisitos siguientes a la frecuencia pedida.

- Las listas están definidas como arriba y en todos los sitios
$$
              |f(x)|,\ P(x),\ Q(x)\le D(1+|x|)^{3/4}.
 \tag{Datos-exteriores}
$$
Para cada camino entre los cortes que evita $U_C$, la suma de $f$, su premio centrado en la caja y cualquiera de los dos precios correspondientes de salida vale a lo sumo $D$.
- Hay puntos $p<q'$ de la malla con $q'-p\ge d$ tales que en los radios $\zeta$ de ambos las dos listas de salida son finitas, de módulo a lo sumo $D$ y de oscilación a lo sumo $\lambda$. En sus sitios más próximos, resolviendo empates a izquierda,
$$
                   (P-Q)(p)-(P-Q)(q')\ge d .
 \tag{Puertos}
$$
La elección de estos parámetros es independiente de $W$. La cota para los caminos usa sólo los que evitan el recinto y por ello es exterior.

**Prueba ordinaria.** Usamos (Volumen) y (Cambio-destino) con $a=1/4,b=1/2$. Escribamos $(i,u)$ para la separación. Para cada centro entero candidato $(i,\lfloor u\rfloor)$ se ensayan todas las celdas que pueden contener la fila $i$ a algún tiempo de $[\lfloor u\rfloor,\lfloor u\rfloor+2]$. Son $O(1)$ por índice, con centros a distancia a lo sumo $S/2+2$ en tiempo y $R/2+2$ en transversal del centro entero. El corte $2$ cae al menos $3S/2-1\ge2^j$ después de la separación y más de $2S$ antes del presente, para $n$ grande. Por monotonía del déficit hacia cero y (Reloj), salvo las excepciones permitidas,
$$
            D(t_C+2S)\ge\delta B_{2^j}\ge d_*B,\qquad d_*>0 .
$$
Aquí $D(t)$ denota la pérdida de (Cambio-destino).

Por (Entorno) las alturas centradas de los cortes $-2,2,3$, en unidades de $B$ y desde una única ancla de caja, tienen módulo $\le C(1+|x|)^{3/4}$. Por (Camino-caja) las posiciones de ambas ramas en $2,3$ están en un compacto $[-D_1,D_1]$ con margen al menos dos. Se usa la caja de índice $J=j+k_0$ en el centro entero, con $k_0$ fijo suficiente por la cota inferior de $c$, cambiando las unidades por factores acotados. En $[2,3]$ pedimos el acceso y la cota de los premios en ese compacto por (Cuatro) y el ajuste del supremo. Es un ensayo de un solo lado del centro entero, con razones fijas de distancias.

Denotemos la altura así anclada por $h_s$, el premio hasta un destino por $P^0$ **antes** de restar su valor en cero y el valor total de ese destino con la misma ancla por $F^0$. Se tiene $h_2(x)+P^0(x)\le F^0$ siempre. En el compacto la pérdida es a lo sumo $C'$, pues se puede alcanzar la posición de la rama correspondiente en $3$ y seguir su continuación, y $h_2,h_3$ están acotadas allí. En particular hay acceso y
$$
                |F^0-P^0(0)|\le C'',\qquad
      P^0(x)-P^0(0)\le C''-h_2(x).
$$
Esto da el módulo acotado de los precios en el compacto y el techo global. Para todo camino de la caja, el valor con entrada $f$ y premio futuro normalizado es a lo sumo $F^0-P^0(0)-h_{-2}(0)$, también acotado por arriba. Sólo conservamos esta consecuencia para caminos exteriores. La cota para $f$ es inmediata de la de $h_{-2}$.

En el corte $2$ llamemos $X,Y$ a las posiciones de las dos ramas en coordenadas de la caja. La diferencia $(P-Q)(X)-(P-Q)(Y)$ es la suma de los déficits de ir desde $Y$ a cero y desde $X$ a $n$, dividida por $B$. Los términos de altura se cancelan. Por tanto la diferencia es al menos $d_*$. Para pasar a malla fija observamos que desde todo sitio del compacto, para ambos destinos, los óptimos llegan al corte $3$ en un compacto mayor por el déficit acotado y (Camino-caja). El premio desde $2$ se puede calcular maximizando sobre esta misma lista de filas en $3$, lo que conserva el módulo espacial de los puentes entre los dos cortes. Usamos otra prueba del lado futuro por (Cuatro). A oscilación $\le d_*/8$ de cada precio en un radio fijo, se obtiene una distancia positiva fija entre $X$ e $Y$. Fijamos ahora $d$ menor que la mitad de esa distancia mínima y que $d_*/2$, y $D$ suficientemente grande para los requisitos anteriores. Después de elegir $\lambda$ usamos una oscilación $\le\min(\lambda,d_*/8)$ a un radio menor. Una malla de paso y un $\zeta$ menores que la cuarta parte de este último radio, reduciéndolos además según la distancia mínima y el margen del compacto, dan (Puertos) con holgura para el redondeo de fila. Este último error espacial es a lo sumo $1/(2R)$.


## Probabilidades condicionales para el interior

**Fondo.** Dado $p_0>0$ se puede escoger $L$ independiente de $W$ para que con la frecuencia pedida
$$
   \mathbb P\{\text{fondo y enlaces en la caja con constante }L
                               \mid\mathcal O_C\}\ge1-p_0 .
 \tag{Fondo-exterior}
$$
La probabilidad es por integración con la ley ordinaria de los relojes de $U_C$, para cada recinto determinista. El fondo significa que para todo subintervalo de $[-2,2]$ de duración $\Delta$, con $\Delta'=\Delta+1/S$, premio centrado $U$ en unidades de $B$, oscilación transversal $D'$ en coordenadas de caja y cualquiera de las puntas $x$,
$$
                U\le L(\Delta')^{\theta/2}(1+|x|)^\xi
                                    -k_1(\Delta')^{-\theta}D' .
 \tag{Fondo-madre}
$$
Se incluyen todos los caminos, aunque salgan del recinto, y para cada extremo prescrito hay un enlace con $-U$ en lugar de $U$ y $x$ el extremo prescrito.

En ley ordinaria usemos el mismo centro entero y $J$ que antes. Para cada $0\le k\le J+1$, con $l=J+2-k$, impongamos
$$
       \mathbb P\{W_k>L_0 2^{l\theta/16}\mid\mathcal O_C\}
                \le p_0 2^{-l}
$$
con la variable de (Interior) de dicho centro, común al variar $j$ y las celdas. Basta para (Fondo-exterior) por suma de las cotas y (Fondo-caja), incorporando al cambio de constantes las unidades comparables y el corrimiento del centro. La probabilidad ordinaria de que la condición falle es a lo sumo
$$
               C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)}
$$
por Markov. Como variable del exterior, la probabilidad condicional sólo usa relojes de la corona $k$ fuera de $U_C$. Esto vale también para $k=0$ con su intervalo central. Para cada $k$ tomemos el mayor $l$ de fallo entre todos los índices y candidatos, o cero en ausencia de fallo. Esas variables son independientes en $k$, y su suma domina la cantidad de índices fallidos porque para cada $k,l$ hay sólo un $j$. A cualquier parámetro fijo sus momentos exponenciales tienden a uno uniformemente al tomar $L_0$ grande, sumando la última cota sobre $l\ge1$ con $m$ previamente elegido grande. Chernoff sobre $O(N)$ variables da como para (Interior) la frecuencia ordinaria en todo el volumen polinómico, incluso con un costo de fallo de potencia prefijada para esta prueba. La constante $L$ sirve para cada $W$ fijo.

**Premios.** Reservemos tres opciones de fechas, cada una de una cantidad fija de losas breves dentro de $[-2,2]$. Los intervalos en opciones diferentes distan al menos $\sigma_0>0$ en tiempo normalizado. Demos en cada losa una cantidad acotada de ensayos deterministas de (Premios), con la región de $E$ dentro de $U_C$. A índice y precio fijos se trasladan de una misma celda canónica. El número de ensayos y $\sigma_0$ se fijan antes de reducir $\pi$ y las duraciones. Con la frecuencia pedida, al menos dos de las tres opciones cumplen en todos sus ensayos
$$
                    \mathbb P(G^c\mid E,\mathcal O_C)\le\sqrt\pi .
 \tag{Premio-exterior}
$$

En efecto la media bajo la ley ordinaria del miembro izquierdo es $\mathbb P(G^c\mid E)\le\pi$ por independencia de $E$ y $\mathcal O_C$. La probabilidad de fallo es a lo sumo $\sqrt\pi$ y el fallo se lee en los relojes exteriores de la misma losa. Para cada candidato, a lo sumo una opción tiene alguna losa a distancia menor que $\sigma_0 S/3$ del tiempo del centro entero. Para las demás opciones se prueban las losas alejadas por grupos en cada lado como en el argumento de (Interior) para ensayos laterales. La cantidad por índice y centro está acotada. Tomando $\pi$ suficientemente pequeño se obtiene la frecuencia ordinaria. Dos exteriores que pasen esta prueba admiten siempre una opción común.

**Paso a la marca.** En cada caso se transfiere sólo la condición exterior, por (Palabra). En efecto, en la inserción a fila $i$ y tiempo $u$ la lista queda en todos los $U_C$ correspondientes al punto marcado, por su extensión de tiempo menor que uno y por usar sólo las filas $i,i+1$. Los radios y las duraciones tienden a infinito uniformemente desde el primer índice. Los exteriores, las listas ancladas, los máximos que evitan el recinto y las probabilidades por integración ordinaria no cambian. La separación resultante tiene fila $i$ y tiempo entre $u-1$ y $u$. Por eso cualquier fallo de frecuencia en la marca produce el mismo fallo entre las candidatas del suceso ordinario ya estimado, sin identificar el punto a priori. Para un costo ordinario $O(n^{-\kappa})$, tomar $l=\lceil a\sqrt{\log n}\rceil$, $\tau=e^{-l}$ y $a$ suficientemente pequeño en (Palabra) da incluso $C\exp(-d\sqrt{\log n})$. Con esto quedan probadas las dos formulaciones de frecuencia. Las pruebas de independencia por coronas y de los ensayos laterales se hicieron exclusivamente en la ley ordinaria.

