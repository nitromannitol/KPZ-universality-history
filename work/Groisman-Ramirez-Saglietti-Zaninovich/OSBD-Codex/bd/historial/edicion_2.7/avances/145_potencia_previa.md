# 145 · Mejora de potencia en la vertical sin regla de pares ni activación

15 de diciembre de 2026, versión 1. BD bilateral en la recta con la regla de adhesión lateral, relojes Poisson unitarios bajo la ley ordinaria y retornos a los mismos procesos. Continuamos 144 v1 con sus fuentes y en particular 128 v1 §2 y 132 v1 §§2–4. Las fechas, los destinos de las lecturas afines y el precio son deterministas. Los parámetros pueden variar con constantes uniformes en compactos interiores, incluyendo una vecindad de la pendiente cero.

## 1. Las dos conclusiones

Para alguna potencia $\epsilon>0$ y $T\ge2$,
$$
             \operatorname{Var} W_T(p;0)\le C T^{1-\epsilon}.
 \tag{1055}
$$
En particular vale para $B_T$ desde el plano. La prueba por contradicción V de 144 utiliza como entrada espacial solamente (507), por medio de 143. En esta ruta no se emplean las comparaciones de la regla de pares con la clásica, la activación uniforme de contactos ni el control espacial de (559).

Usando en cambio el piso (524), la contradicción H de 144 da, para algún $0<\alpha\le1$,
$$
   U_p(h)\le C h^\alpha\quad(0<h\le1),\qquad
                    |v'(p')-v'(p)|\le C |p'-p|^\alpha .
 \tag{1056}
$$
En la primera cota $U_p$ tiene el sentido de 143 §4 aun si el precio tiene múltiples apoyos. La segunda se deduce de la primera porque todas las velocidades de apoyo en el interior de precios son interiores, y el conjunto de ellas para un mismo precio tiene longitud cero. La primera para radios pequeños basta, pues el ancho es $\le2$. Así se excluyen en particular la faceta horizontal y las facetas interiores de precio en estos compactos.

En ambas contradicciones fijamos $m=8$, $\tau=1/100$, un $\delta\in(0,1/100)$ suficientemente pequeño y $\Lambda=\delta^{-1}$ suficientemente grande antes de elegir la sucesión de 144. Las constantes en los pasos finales indicadas como independientes de $\delta$ dependerán sólo de los compactos, $m$ y $\tau$. Cada $o(1)$ permite que $\delta$ esté ya fijada. Tomamos $t,n,Q,a,\beta,q,d$ de (1048) y los ensayos de (1052).


## 2. Controlar un ensayo subdividiendo la martingala

Dada una ruta de duración $u$, desplazamiento $x$ y premio físico $P'$, sea $Z_r=P'+rx-uv(r)$. Fijemos uno de los ensayos, de duración $s$, velocidad $e\in\partial v(r)$ y vecino $r'=r+\sigma\kappa$. Usaremos $E,M,D_*$ de (1053) para este ensayo.

A cada precio $p_0=r,r'$ tomamos la martingala de listas de 128 §2, o (3.5) del capítulo 03, con la entrada de equilibrio a precio $p_0$ promediada antes de recorrer la losa hacia atrás. Para cualquier lista inicial y $b>0$, su incremento durante cualquier duración $w\le b$ tiene primera norma $\le C L_b$, donde
$$
                 L_b=F_k(b)+b D_*.
$$
En efecto en (933) se prueba el desplazamiento entero $l$ más próximo a $dw$. El déficit ordinario con piso a precio $p_0$ está acotado por
$$
      D_k(w,l)+w\{v(p_0)-v(q)-(p_0-q)d\}+|p_0-q| .
$$
En falta de acceso ordinario el coste en la comparación de martingala es acotado uniformemente, por (933) y el margen de $d$ para $w$ grande, y por la cota inferior $-wv(p_0)$ para $w$ acotado. Se controla así la parte negativa y el incremento está centrado. Esta estimación vale tras cualquier parada, incluso en la duración restante conocida entonces. Con salto acotado, iterar la desigualdad maximal del módulo en la primera salida a nivel $2C L_b$ desde cada reinicio da una cola exponencial condicional en unidades $L_b$ como en la prueba de (3.7). Por Taylor y centrado el momento exponencial condicional a parámetro $\theta$ de un incremento es $\le\exp(C\theta^2 L_b^2)$ para $|\theta|L_b\le c$.

Para $1\le u\le s$ sea $b=u/M$ y $\theta=c/[E(u/s)^{1/4}]$ con $c$ fijo pequeño. Por (1053), $\theta L_b\le c/\sqrt M$. Condicionando sucesivamente en $M$ o $M+1$ secciones de duración $b$, el coste de la exponencial de la suma es acotado. La martingala para una lista con una sola oferta terminal domina la lectura afín descontada la deriva, por Jensen. Por tanto
$$
          \mathbb E\exp\{\theta(W_u(p_0;y)-u v(p_0))\}\le C
 \tag{1057}
$$
para cada $y$ fijo, y también en duración $u+b$ con el mismo parámetro.

La estimación vale para el máximo a edad $u$ de las lecturas descontadas sobre una ventana de destinos de radio $ab/16$ y partida libre. Si el radio es menor que uno bastan dos sitios. En otro caso, prolongamos la mejor lista en tiempo fresco $b$ al entero más próximo al centro más $db$. El desplazamiento adicional difiere de $db$ en $\le ab/8$, por lo que su velocidad está en un compacto interior. La probabilidad de acceso ordinario es $\ge c_1>0$ por los alcances y $b\ge16$. En acceso la parte negativa de $Z_{p_0}$ de la mejor prolongación, multiplicada por el indicador de acceso, tiene media condicional $\le C L_b$ por la banda de 144 §2 y el cambio de precio pagado en $D_*$. Por $e^z\ge1+z$, reduciendo $c$, su factor exponencial, cero al fallar el acceso, tiene media condicional $\ge c_1/2$. Se aplica (1057) a la lectura de duración $u+b$ hacia el sitio prefijado. La prolongación sólo se usa en el cálculo de la esperanza.

## 3. Seguir una velocidad en muchos tramos

En la losa de duración $s$ consideremos las rutas en
$$
                   |X(u)-z-eu|\le (b'+2)at ,
$$
con $z$ determinista y $b'$ entero no negativo. Llamemos $G_{z,b'}$ al máximo de cero y de todos los premios $Z_r,Z_{r'}$ de prefijos o sufijos de esas rutas. Para $x\ge0$,
$$
       \mathbb P\{G_{z,b'}>C E(1+\log(Mt/s)+\log(b'+2)+x)\}
                                              \le C e^{-x}.
 \tag{1058}
$$

En el nivel $j$ de la bisección hay $2^j$ piezas de largo $u=s2^{-j}\ge1$. En el final de cada una cubrimos el intervalo de posiciones del recinto, ampliado en tres, por $\le C(b'+2)Mt/u$ ventanas de (1057) o por ese número de sitios si $au/(16M)<1$. Por la cota exponencial y unión, salvo fallo total $\le Ce^{-x}$ todos esos premios cuestan como máximo
$$
                 C E 2^{-j/4}(1+j+\log(Mt/s)+\log(b'+2)+x).
$$
Un prefijo o sufijo cualquiera se prolonga hacia fuera por espera hasta la malla del nivel último de paso $<2$. Se pierde una constante, lo que incluye las dos caras de un reloj elegido en la ruta. La pieza prolongada se descompone en a lo sumo dos de cada nivel y se suma la serie. Los supremos se miden por las listas de marcas en el recinto y las dos caras de cada corte.

Tomemos $N=\lceil t^3\rceil$ losas sucesivas de duración $s$. Para una ruta $\pi$ desde cero anotemos
$$
    D_j^\pi=\sup_{0\le u\le s}|X(js+u)-X(js)-eu|,\qquad
               b_j=\lfloor D_j^\pi/(at)\rfloor\quad(0\le j<N).
$$
Se incluyen límites laterales. En cada corte registramos el entero más próximo a $(X(js)-ejs)/(at)$, y tomamos $z_j$ igual a $ejs$ más ese entero por $at$. La pieza cabe en el recinto de (1058) y para los $b_j$ dados hay $\le\prod_j C(b_j+2)$ listas posibles de registros, acotando los cambios y usando la partida en cero. Para cada lista y $b_j$ prefijados, las variables $G_j$ correspondientes en las losas son independientes. De (1058),
$$
              \mathbb E e^{G_j/(CE)}\le C(Mt/s)^C(b_j+2)^C.
$$
Por Markov exponencial y unión, salvo fallo $\le e^{-N}$ se tiene para **todas** las rutas
$$
       \sum_j G_j\le C E\left[N(1+\log(Mt/s))
                                       +\sum_j D_j^\pi/(at)\right].
 \tag{1059}
$$

En efecto se usa primero $\sum_j\log(b_j+2)$ en lugar de la suma de distancias. Una constante grande en el presupuesto cubre las multiplicidades de cambios y deja un producto de factores $c(b_j+2)^{-2}$ de suma por índice menor que $e^{-1}$. Se acota luego el logaritmo por $C+D_j^\pi/(at)$.

Tomemos la óptima hacia el entero más próximo a $eNs$. Por (10) y el margen de velocidades, salvo fallo $o(1)$ hay acceso y $Z_r(\pi)\ge-C\sqrt{Ns\log(Ns)}-C$. Con $z(u)=\sigma(X(js+u)-X(js)-eu)$, usando el precio $r'$ en el prefijo o sufijo y $r$ en el resto,
$$
      \kappa\max\{z(u),z(s)-z(u)\}
                 \le2G_j-Z_r^{(j)}+\kappa\epsilon_i s ,
$$
donde $Z_r^{(j)}$ mide la pieza completa y $\epsilon_i$ es el defecto de secante del ensayo en (1052). Si $m_j$ es el supremo del máximo de la izquierda sin $\kappa$, $m_j\ge\max(0,z(s))$ y $D_j^\pi\le 2m_j-z(s)$. La suma de los desvíos finales con signo tiene módulo $\le1$. Así
$$
    \sum_j D_j^\pi
      \le1+2N\epsilon_i s+4\kappa^{-1}\sum_jG_j-2\kappa^{-1}Z_r(\pi).
$$
Al dividir por $Nat$, la contribución de forma es despreciable por $N\ge t^3$, $s\le t$ y $\kappa at=2^{k+o(K)}$. Por (1059) y (1054) se absorbe el término en la suma de desvíos y se usa (1052).

Sobre la misma ruta se cobra ahora el premio a $q$ en toda la duración. Como $e$ es apoyo de $r$,
$$
   0\le v(q)-qe-g(e)
         =(r-q)(e-d)-\{v(r)-v(q)-(r-q)d\}
         \le(3\beta/2)|e-d|.
$$

El coste multiplicado por $s$ es $\le6\beta at\le12Q/\Lambda$ por (1052) y (1048). Los errores de redondeo y del piso en (10) son $o(NQ/\Lambda)$ para $\Lambda$ fija. Hemos obtenido, con probabilidad $1-o(1)$, una ruta desde cero con
$$
            \sum_j D_j^\pi=o(Nat),\qquad
                           Z_q(\pi)\ge-13NQ/\Lambda .
 \tag{1060}
$$
El primer $o$ es una cota determinista sobre ese suceso.

## 4. Premio a dos puntas libres

Sean $l=\delta t$, $w=\delta at/(200m)$ y $\lambda=\delta^{1/4}$. En cada ensayo de duración $s$ tomamos una franja de radio $4w$ alrededor de una recta de velocidad $e$ en posición inicial determinista. Sea $Z_*$ el máximo del premio $Z_q$ en ella, con ambas puntas libres y $-\infty$ en vacío. Sea $Y=\exp(\lambda Z_*/Q)$. Trasladando en múltiplos de $\lceil10w\rceil$ obtenemos $m$ copias independientes de igual ley, pues las regiones de marcas son disjuntas y todo salto usa una marca del sitio de llegada.

Aplicando la martingala de §2 a precio $q$ hasta $t$ con $L_t=F_k(t)=Q$ tenemos el techo $1+C\lambda^2$ para la exponencial a parámetro $\lambda/Q$ en cualquier lectura afín descontada a un destino fijo, para $\delta$ pequeño. Prolongamos la mejor lista entre las $m$ franjas en una losa independiente de largo $l$ al entero más próximo al centro final de la primera franja más $dl$. El desplazamiento del conector dista de $dl$ en $\le4w+(m-1)\lceil10w\rceil+1\le al/2+2$. Por acceso ordinario y $e^z\ge1+z$ el factor de la prolongación tiene esperanza condicional $\ge1-\lambda F_k(l)/Q-Ce^{-c l}$. Como $s+l\le t$, se obtiene
$$
        \mathbb E\max_{j\le m}Y_j\le1+C(\lambda^2+\lambda\delta^{1/4})+o(1).
 \tag{1061}
$$
Se usó (1048). También se controla una sola lectura en la que se exige la franja sólo en la punta final.

Ahora se aplica el argumento de (962) de 132 §3 a (1060). Para explicitar que se permiten $s/t\to0$ y los recintos de este ensayo, tomemos $0<\rho\le1/10$ fijo. Para $K$ grande existe una ruta con $\sum D_j^\pi\le\rho w N$ y el premio de (1060) con probabilidad $\ge1/2$. Registramos en cada corte la posición menos $ejs$ en múltiplos de $w$ cambiando desde el centro anterior sólo si dista más de $w$ y redondeando al más cercano al cambiar. Cada cambio consume variación mayor que $w/2$, así que hay $\le2\rho N$ cambios y la suma de sus módulos en unidades de $w$ es $\le3\rho N$. Se señalan además los $\le\rho N$ tramos con $D_j^\pi>w$. Por composiciones de enteros con signos y elección de esos tramos, el número de registros es a lo sumo
$$
      2^J\binom{N+J}J\sum_{i\le\rho N}\binom Ni
                     \le\exp(C N\rho\log(1/\rho)),\qquad
                     J=\lfloor3\rho N\rfloor .
$$

En tramos ordinarios la ruta entra en la franja de radio $2w$ del centro inicial registrado, y por traslación entera ésta cabe en la franja ensayada porque $w\to\infty$. En los excepcionales basta una ventana terminal de radio $w$ cubierta por (1061). Para registros prefijados se multiplican los momentos de las losas. Si $\mathbb E Y<1$, Markov y unión dan
$$
     1/2\le\exp\{C N\rho\log(1/\rho)+13\lambda N/\Lambda\}
                                   (\mathbb E Y)^{(1-\rho)N}.
$$
Al enviar $K\to\infty$ y después $\rho\downarrow0$ se deduce $\liminf\mathbb E Y\ge1-13\lambda/\Lambda$. El argumento sirve para toda sucesión de centros deterministas, con (1061) aplicado en los mismos centros.

Por Jensen con dos copias independientes de $Y$,
$$
           \mathbb E|Y-\mathbb EY|
                   \le2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y).
$$
Usando (1061), comparando después con uno y dividiendo por $1-e^{-\lambda\tau}\ge\lambda\tau/2$, la probabilidad de fallo de cada franja satisface
$$
           \mathbb P\{Z_*<-\tau Q\}\le
              C_\tau(\lambda+\delta^{1/4}+1/\Lambda)+o(1)=:p_* .
 \tag{1062}
$$
Tomamos una misma cota para los dos ensayos. La constante es independiente de $\delta$ y de los parámetros de extracción de 144 §4. Esta segunda cuenta de registros usa que la variación es ya pequeña. En (1059) se había hecho una unión diferente, sin esa hipótesis.

## 5. Una reserva de tamaño fijo

Intercalamos tres conectores de duración $l=\delta t$ antes, entre y después de los ensayos. Si hay uno solo se unen los dos últimos conectores. La línea determinista de referencia desde cero lleva velocidad $d$ en los conectores y $e_i$ en el ensayo $i$. Por (1052) su llegada dista de $n$ en $\le\delta at/10$ y la línea se aparta de la de velocidad $d$ en $\le4at$. Probamos en cada ensayo las $m$ franjas de §4 a partir de esa referencia.

Si hay éxito en al menos una franja de cada ensayo, elegimos las listas antes de abrir las losas de conexión. Cada punta se aparta de su referencia en $\le4w+(m-1)\lceil10w\rceil$. Dos errores así y el error final en $n$ caben en $\delta at/2+2$. Cada conector admite pues el recinto de 144 §2 trasladado desde su partida. Toda la construcción queda dentro del recinto de $D_k(t,n)$ ya que el radio de un conector es a lo sumo $200\delta at+5$. Se paga en media un coste total
$$
                \le2\tau Q+3F_k(2l)+o(1)
$$
por (1043) y la cota de fallo de acceso restringido que lo precede. En cada fallo de acceso basta la cota cruda $C(1+t)$.

Si fallan todas las franjas de algún ensayo usamos en el mismo ambiente una reserva. Dejamos enteros los intervalos de conexión y dividimos cada ensayo por separado en $J_*=\lceil10^5m/\delta\rceil$ tramos iguales. En los cortes redondeamos a los enteros más próximos a la recta de cero a $n$. Cada tramo de longitud $b$ tiene desplazamiento que difiere de $db$ en $\le ab/2+2b/t+1\le ab/2+2$. Pedimos conexiones en los recintos de 144 §2, que caben en el recinto total porque cada partida se aparta de la línea de velocidad $d$ en $\le at/2+3$ y $b\le t/2$. También para el ensayo más corto $b\ge c_{\delta,m}at$, por lo que la probabilidad de fallo de acceso restringido multiplicada por $C(1+t)$ es $o(1)$.

En cada tramo de reserva dentro del ensayo $i$, su diámetro más el barrido relativo de la referencia respecto de la velocidad $d$ es a lo sumo
$$
           200 a s_i/J_*+10+|e_i-d|s_i/J_*
                                   \le204 at/J_*+10<2w
$$
por (1052). Así a lo sumo una franja, determinable antes de ver las marcas, puede tocar el recinto del tramo. Los cortes son deterministas y carecen de marcas casi seguramente. Para cada grupo de franjas el defecto restringido del tramo es por tanto independiente de al menos $m-1$ fallos independientes de ese grupo. Al pagar el defecto sobre el fallo del grupo entero conservamos sólo esos $m-1$ indicadores. Su coste es a lo sumo $F_k(b)p_*^{m-1}$. Esto también vale para los tramos de conector que están en losas separadas. Es esencial usar como variable de comparación el defecto **restringido**.

Por (1048) y concavidad, $\sum_b F_k(b)\le4Q(2J_*+3)^{3/4}$, contando las duraciones con multiplicidad. Sumando los dos posibles pagos de reserva y el caso de éxito y usando el piso de (1048),
$$
           1/3\le 2\tau+12(2\delta)^{1/4}
                         +8(2J_*+3)^{3/4}p_*^{m-1}+o(1).
 \tag{1063}
$$

El último término de coste tiene límite superior $O(\delta)$ por (1062), pues $(m-1)/4-3/4=1$. Fijar al principio $\delta$ suficientemente pequeño da una contradicción con (1063). Esto excluye las dos hipótesis de 144 y prueba (1055) y (1056) con sus respectivos insumos.

## 6. Otra salida a la varianza

Si se demuestra (1056) con la contradicción H y luego se usa (507), se puede ir directamente a la lectura afín con el sesgo incluido. Por la descomposición de prefijos de 143 §2, (978) vale con $A=C_b\ell(T)^{3/2}$ a todo orden de momento $8b$ fijo con $b\ge2$. La extensión a edades $s>T$ usa $\ell(s)^{3/2}\le C\ell(T)^{3/2}(1+s/T)^{1/8}$. A velocidad $v'(p)$ y con paso $h$, (1056) da $D\le C h^{1+\alpha}$ en (979). Tomamos $h=(\ell(T)^3/T)^{1/(2+\alpha)}$ para $T$ grande, usando un compacto ampliado. De 135 v1 §§1–4,
$$
       \|W_T(p;0)-Tv(p)\|_b
        \le C_b T^{1/(2+\alpha)}\ell(T)^{3(1+\alpha)/(2+\alpha)} .
 \tag{1064}
$$
Esto implica (1055) para cada $\epsilon<\alpha/(2+\alpha)$ positivo y da un control de la desviación respecto del centro límite. La demostración directa por V deja $\epsilon$ sin determinar, a cambio de no utilizar el piso (524). Ninguno de los dos argumentos presupone una estimación de curvatura ni las cotas de los capítulos de activación.

