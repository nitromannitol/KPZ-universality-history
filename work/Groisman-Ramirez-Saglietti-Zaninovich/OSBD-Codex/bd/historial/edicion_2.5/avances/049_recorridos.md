# 049 · Desvío de todos los recorridos con pérdida controlada

14 de diciembre de 2026, versión 1. BD lateral bilateral, relojes ordinarios de tasa uno sobre la recta. Se usan 001 v2 §1, 002 v2 §1, 025 v2, 033 v2 §§1–2, 035 v1 §§1–5, 037 v1 §5 y las escalas de 047 v1 §1. Las cotas con pérdida respecto de la tangente no usan (283). Para sustituir esa pérdida por el déficit respecto del óptimo entre extremos elegidos se usará (289) de 048 v1. Los tiempos y los sitios pueden elegirse en el ambiente.

## 1. Una trayectoria con un extremo en la franja

Sean $r,c,T,\alpha,C_0,h,B,\delta,D,Q$ los parámetros de 047 §1 con (168) y (282). Escribamos
$$
          R=B/h=C_0 T h^\alpha,\quad Q=R/D,\qquad
          \theta=\frac1{2+\alpha},\quad \nu=\frac1{1+\alpha}.
$$
En esta nota $R$ sin argumento es una longitud. Para una ruta $\pi$ como en 035, en un subintervalo de $[0,T]$, escribamos $i(u)$ para su posición, $\xi(u)=i(u)-cu$ y
$$
          Z_p(\pi)=H(\pi)+p\,\Delta i-v(p)\tau,\qquad
                  E(\pi)=(-Z_r(\pi))^+/B
$$
donde $\tau$ es su duración. Se conserva el orden temporal estricto de las marcas y se permite esperar. Al cortar por una marca se la asigna a lo sumo a una de las partes. Las afirmaciones sobre posiciones incluyen los dos lados de un salto, y se pueden tomar como extremos de un tramo dichos dos lados con duración cero.

Para cada centro fijo $b\in\mathbb R$ existe una variable $M\ge1$ con $\|M\|_p\le C_p$ para todo $p\ge1$, que sirve simultáneamente para todas las rutas que tienen **al menos uno** de sus extremos en $|\xi-b|\le R$. Para cada una de ellas se cumple
$$
 \begin{aligned}
         \sup_{\pi}|\xi-b|&\le (M+ C E(\pi)) R,\\
   |\xi(u)-\xi(v)|&\le (M+C E(\pi)) R
                     \left(\frac{1+|u-v|}{T}\right)^\nu
                              \quad (u,v\text{ en la ruta}).
 \end{aligned}
 \tag{291}
$$
El primer supremo recorre puntos de la ruta indicada. Además para todas las rutas que tienen **ambos** extremos en $|\xi-b|\le Q$,
$$
                 \sup_{\pi}|\xi-b|\le (M+C E(\pi)) Q .
 \tag{292}
$$
Se distinguen así dos anchos cuando $D$ es grande.

Para el primer renglón de (291) aplicamos (203) en los dos sentidos, pues (282) implica (202). También da un mayorante $M_0 B$ para el premio centrado a precio $r$ de cualquier prefijo que empieza en esa franja o sufijo que termina allí, con $M_0\ge1$ de cola exponencial uniforme.

Para (292), tomemos el signo $\sigma$ del lado más largo del subnivel de 033 §1 y $z=r+\sigma\delta/2$. Por la secante hasta el extremo de ese subnivel,
$$
    0\le v(z)-v(r)-c(z-r)\le B/T,\qquad
                 |c_z-c|\le 4 Q/T\quad(c_z\in\partial v(z)).
$$
A precio $z$ también se cumple (202) con radio $h$ y las mismas escalas $B,R$, aumentando la constante. En efecto para $h\le a\le\delta/4$ se tiene $\mu([z-a,z+a])\le8 B/(T\delta)\le 8 C_0 h^\alpha$ por la misma secante en toda la banda, y para $a>\delta/4$ basta (282) a radio $3a$. La franja de cualquiera de los extremos de anchura $Q$ en la coordenada $\xi$ se cubre con un número acotado de celdas de radio $R$ a velocidad $c_z$ por el cambio de velocidad. Por (203) todo prefijo o sufijo con ese extremo tiene también $Z_z\le M_0 B$, ampliando $M_0$ con una suma finita.

En un punto intermedio de la ruta con $\sigma(\xi-b)\ge0$ se inclina el precio del prefijo a $z$, dejando el sufijo a $r$. Cuando $\sigma(\xi-b)<0$ se hace al revés. En cada caso el cambio de coordenada transversal en el trozo inclinado, multiplicado por $\sigma$, es al menos $|\xi-b|-Q$. Por aditividad,
$$
       Z_r(\pi)\le 2 M_0 B+B-(\delta/2)(|\xi-b|-Q).
$$
Como $Z_r(\pi)\ge-B E(\pi)$ y $\delta Q=B$, se obtiene (292).

## 2. Intervalos y precios que dependen de su duración

Necesitaremos un control reutilizable a precios cambiados. En lo que sigue $k\ge1$ recorre las potencias de dos. Tomemos
$$
           s=T/k,\qquad h\le\lambda\le d_0,\qquad
                s\, C_0\lambda^{2+\alpha}\ge\ell(s)^3 ,
$$
con $d_0>0$ fijo pequeño según el margen de pendientes. Pedimos $s\ge s_0$ con $s_0$ fijo suficientemente grande. Se usa una elección determinista de $\lambda$ para cada $k$ admisible. Para $q=r,r\pm\lambda$ pongamos
$$
 H_s=\left(\frac{\ell(s)^3}{C_0 s\lambda^\alpha}\right)^{1/2},
 \quad R_s'=C_0s\lambda^\alpha,\qquad
 B_s'=\sqrt{R_s'}\,\ell(s)^{3/2}.
$$
Entonces $H_s\le\lambda$ y $1/s\le H_s\le (\ell(s)^3/(C_0s))^\theta$. Además para $a\ge H_s$
$$
        \mu([q-a,q+a])
           \le C_0(a+\lambda)^\alpha
           \le C C_0\lambda^\alpha(a/H_s)^\alpha .
$$
Por tanto se aplica (203) a precio $q$, tiempo $s$ y radio en pendientes $H_s$, con escalas $R_s',B_s'$. Se tiene $s|c_q-c|\le C R_s'$ para $c_q\in\partial v(q)$ por (282).

Cubramos $[0,T]$ por los intervalos de duración $s$ que empiezan en los múltiplos de $s/2$ y quedan dentro, incluidos el primero y el último. Todo tramo de duración $\le s/2$ está en uno de ellos. A $k=1$ cabe incluso el de duración completa. Para un entero $m\ge1$ en cada intervalo la franja $|\xi-b|\le mR$ se cubre con a lo sumo $C(1+m R/R_s')\le C(1+mk)$ celdas de radio $R_s'$ y velocidad $c_q$. Se traslada el origen de tiempo al inicio del intervalo, de modo que el cambio de velocidad se paga sólo durante $s$. Por (203) y unión, hay una variable $M_1\ge1$ de cola exponencial uniforme tal que para todos los $k,m$ simultáneamente y cualquier tramo $\pi'$ en una de esas losas con su extremo final en dicha franja,
$$
                    Z_q(\pi')\le
         C B_s'\big(M_1+\log(2+k)+\log(2+m)\big).
 \tag{293}
$$
En efecto se suman las colas exponenciales con un factor $C k(1+mk)$ por cada par, eligiendo suficientemente grande la constante que multiplica los logaritmos. Se pueden incluir varias familias en número fijo. La desigualdad usa los relojes del camino original incluso si el intervalo se elige después de verlo.

## 3. Módulo de posición

Tomemos ahora $\lambda=h k^\nu$ mientras $\lambda\le d_0$. Entonces $C_0s\lambda^{1+\alpha}=B$ y las condiciones de §2 se satisfacen, pues $C_0s\lambda^{2+\alpha}=B\lambda\ge\ell(T)^3$. También $s\ge B/(C_0d_0^{1+\alpha})$ y
$$
             R_s'=R k^{-\nu},\qquad B_s'\le B k^{-\nu/2}.
$$
En (291) con un solo extremo, para usar (293) en los tramos de la ruta basta elegir $m$ el entero superior de $C(M_0+E(\pi))$ por la primera cota. Cada prefijo y sufijo de la ruta, aun del lado en que no se impuso la franja inicial, tiene $Z_r\le C B (M_1+\log(2+m))$ por (293) a $k=1$. En consecuencia por resta, para cualquier tramo de la ruta,
$$
         Z_r(\pi')\ge -C B (M_0+M_1+E(\pi)).
$$

Sea $\tau'=|u-v|>0$ la duración del tramo. Si $\tau'\ge T/4$ basta ya el primer renglón de (291). Si $\tau'<T/4$ elijamos la mayor potencia de dos $k\le T/(2\tau')$. Así $2\tau'\le s<4\tau'$. Si $h k^\nu\le d_0$ aplicamos (293) al precio $q=r\pm\lambda$ con signo del desplazamiento transversal, y usamos (282). Queda
$$
 \begin{aligned}
 \lambda|\xi(u)-\xi(v)|
     &\le Z_q(\pi')-Z_r(\pi')+ C_0 s\lambda^{1+\alpha}\\
     &\le C B (M_0+M_1+E(\pi)),
 \end{aligned}
$$
pues $k^{-\nu/2}\log(2+k)$ es acotado. Se divide por $\lambda$ para obtener (291).

Los tiempos que quedan, incluida la duración cero, cumplen $\tau'\le C B$. Para todos los tramos con extremo final en $|\xi-b|\le m R$ se tiene simultáneamente la cota por listas
$$
       |\Delta i|\le C\big(\tau'+\ell(T)+\log(2+m)+M_2\big)
 \tag{294}
$$
con $M_2\ge1$ de cola exponencial uniforme. En efecto redondeamos hacia fuera a tiempos enteros, incluyendo una unidad a cada lado si hace falta, y esperamos en los extremos. Podemos ampliar los relojes en dos unidades para la prueba. Hay $O((1+T)^2)$ pares de tiempos y $O((1+m)(1+T))$ posiciones terminales a considerar por $R\le T$ a $T$ grande. La cota $3^n(\tau'+4)^n/n!$ para una lista de $n$ marcas hasta un sitio en esa longitud se suma en esas opciones y en $m$, con $n$ el entero superior del lado derecho de (294) para un valor fijo de $M_2$. La longitud de la lista también queda protegida por la misma cota. El desplazamiento corregido añade a lo sumo $\tau'$. Como
$$
       R T^{-\nu}=C_0^\nu B^{1-\nu},
$$
se tiene $R T^{-\nu}\gg\ell(T)$ y $\tau'\le C B^{1-\nu}(1+\tau')^\nu$ cuando $\tau'\le C B$. Esto termina (291). Se puede tomar $M=C(1+M_0+M_1+M_2)$ incluso con cola exponencial.

## 4. Todos los óptimos de la caja

En la caja de 048 §1 se tiene $|\xi-x_0|\le Q$ en ambos extremos para $T$ grande. Para cualquier ruta entre esos puntos con déficit $a B$ respecto del máximo de semilla, $a\ge0$, se tiene en acceso
$$
                  E(\pi)\le a+B^{-1}\sup_{P\in\mathcal D}|V(P)|.
 \tag{295}
$$
Por (289), al incorporar el último término en la constante aleatoria mantenemos todas sus normas fijas acotadas. Así (291) y (292) valen para todos los óptimos de la caja sin término de pérdida, y para todos los competidores con el término $Ca$. En particular en casi toda pendiente interior obtenemos simultáneamente el ancho $Q$ y módulo temporal de exponente $1/2$ a escala de posición $R$ de orden $T^{2/3}\ell(T)$. El término $1/T$ tras normalizar el tiempo conserva los saltos. El resultado no afirma unicidad del óptimo a escala microscópica o macroscópica.
