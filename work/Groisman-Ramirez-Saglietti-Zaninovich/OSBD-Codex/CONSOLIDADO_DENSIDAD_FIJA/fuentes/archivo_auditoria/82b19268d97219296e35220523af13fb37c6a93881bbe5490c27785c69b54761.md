# Conversión a las escalas de KPZ

## El reloj y los controles para la identificación

Fijemos un compacto de precios en $I$ y ampliémoslo en dos etapas dentro de $I$, de modo que cada compacto quede en el interior del siguiente. Usaremos constantes uniformes en ellos y trabajaremos con precios deterministas, que pueden variar con el tamaño. Por (CU), $w_h(r)\asymp h$. La definición del reloj da
$$
            B_T(r)\asymp (1+T)^{1/3},\qquad
            R_T(r)\asymp (1+T)^{2/3}.
 \tag{Unidades}
$$
En efecto para $T$ grande $B_T^2=T w_{1/B_T}(r)\asymp T/B_T$. El umbral es uniforme, y bajo él el reloj es acotado y separado de cero. De (Curvatura) y la continuidad local uniforme se sigue incluso $B_T(r)^3/T\to 2v''(r)$. Esta última equivalencia no es necesaria para el cambio de unidades.

Para un equilibrio ordinario $h^z$ de precio $z$, $c_z=v'(z)$, y $p\ge1$ se obtiene
$$
 \begin{aligned}
 \|h^z_j(s)-h^z_i(s)+z(j-i)\|_p &\le C_p\sqrt{|j-i|},\\
 \|h^z_{i+m}(s+w)-h^z_i(s)+zm-wv(z)\|_p
                  &\le C_p(1+w)^{1/3},\quad m=\lfloor c_z w\rfloor .
 \end{aligned}
 \tag{Momentos-E}
$$
Las filas $i,j$, el tiempo $s$ y el lapso $w\ge0$ son deterministas. Se aplican (Difusivo) y (Tránsito-propio) por traslación en la misma evolución, tomando la entrada de la losa independiente de sus relojes. Con $Y_z(i,s)=h_i^z(s)+zi-sv(z)$ la triangular en la fila $i+m$ da
$$
 \|Y_z(j,s+w)-Y_z(i,s)\|_p
       \le C_p\big\{(1+w)^{1/3}+\sqrt{1+|j-i-c_z w|}\big\}.
 \tag{Dos-puntos}
$$

Sea $\mathcal I$ el conjunto de todos los orígenes óptimos de equilibrio hacia una fila fija $j$ en duración $T\ge1$ a precio $r$ y $c=v'(r)$. Para $i_0=j-\lfloor cT\rfloor$,
$$
         \left\|\sup_{i\in\mathcal I}|i-i_0|\right\|_p
                              \le C_p T^{2/3}.
 \tag{Origen-E}
$$
En efecto el confinamiento tras (Tránsito-propio) tiene costo $C_q l^{-q}$ para todo $q$ a radio $C l R_T$. Se integra con $q>p$ y se absorbe una unidad de redondeo. En esta desigualdad el control es uniforme en la fila de destino fijada.

Para $a<b$ físicos usemos la notación
$$
 \mathcal H_r(i,a;j,b)=H_{a,b}(i,j)+r(j-i)-(b-a)v(r).
$$
Se conserva $-\infty$ sin acceso. Escribimos $\mathcal H_r^{\rm fin}$ al usar $H^+$ en vez de $H$. Por (Puentes) y (Unidades), para todo $D\ge1$ fijo,
$$
 \left\|\max_{\substack{|i|\le D T^{2/3}\\ |j-cT|\le D T^{2/3}}}
                    |\mathcal H_r^{\rm fin}(i,0;j,T)|\right\|_p
                             \le C_{D,p}T^{1/3}\qquad (T\ge1).
 \tag{Puente-E}
$$
Aquí el control es simultáneo sobre la ventana de parejas. Se permiten traslaciones comunes deterministas en espacio y tiempo.

## Campo completo y cambio determinista de unidades

Para unidades positivas $a_T,b_T$ deterministas acotadas con sus inversas permitimos reemplazar el divisor de altura $B_T$ en (Campo-propio) por $a_T T^{1/3}$ y el multiplicador de posición $R_T$ por $b_T T^{2/3}$. Los cocientes de unidades satisfacen las condiciones de (Interpolación-propia) por (Unidades). Así se mantienen el ajuste del campo interpolado, la aproximación de los crudos, el acceso simultáneo salvo costo exponencial y los momentos del supremo con piso en cada compacto interior. En las nuevas coordenadas se toma la misma regla de interpolación multilineal con paso diádico en $[T^{-1/10},2T^{-1/10})$ y valor cero en vértices exteriores a $s<t$. No se necesita que las dos mallas se correspondan. Para el error con $H^+$ en cualquier orden fijo de la norma del supremo sobre el compacto se conserva la tasa $T^{-\theta/80}$ con el exponente original de (Reloj). Con $H=-\infty$ sin acceso la aproximación es en probabilidad, pues a tiempo finito un fallo de acceso de probabilidad positiva ya da una distancia infinita.

Más explícitamente, si $A_T^0$ es el campo con piso en $s<t$ y cero fuera, para $q=(x,s,y,t)$ se toma
$$
 \begin{gathered}
 \lambda_T=2^{-\lfloor (\log_2 T)/10\rfloor},\qquad
       m=\lfloor q/\lambda_T\rfloor,\qquad \xi=q/\lambda_T-m,\\
 \widetilde A_T(q)=\sum_{e\in\{0,1\}^4}
   A_T^0(\lambda_T(m+e))\prod_{i:e_i=1}\xi_i
                            \prod_{i:e_i=0}(1-\xi_i).
 \end{gathered}
 \tag{Interpolación}
$$
Los pisos de un vector se aplican coordenada a coordenada. Las definiciones vecinas coinciden en las caras.

Todo límite en ley así obtenido tiene continuidad, estacionariedad por traslaciones de espacio y tiempo, independencia de los campos en intervalos de interiores disjuntos y (Composición-propia) simultánea. Para ver que la composición es la misma basta observar que la posición de corte, en el nuevo sistema, sigue parametrizando todas las filas al recorrer la recta real. El descuento lineal de la prueba de (Composición-propia) permanece separado de cero. Ninguna de estas afirmaciones requiere una invariancia del campo límite por cambio de escala.

## Versión bajo (CU)

Si se parte de (CU), hay una forma breve de obtener el segundo orden requerido en la identificación. Los argumentos previos se mantienen con $w_h(r)\asymp h$ dado desde el comienzo. En particular (Radios) y la comparación de intervalos adyacentes se siguen de las secantes, sin necesidad del argumento que prueba (Duplicación). Se mantienen los controles del perfil. Las cotas de secantes, por sí solas, no justifican un desarrollo de Taylor de segundo orden en todo precio.

En esta versión se puede usar $t=n^{3/2}$ y $Q(z)=[v(r+H z)-v(r)-c H z]/H^2$ en (Media-propia). La identidad se mantiene con el mismo redondeo. En efecto $B=\sqrt n$, $H=1/B$, $B_t(r_z)\asymp B$, y la separación entre los dos centros característicos es $\le C n+1$. Por (Momentos-E), (Origen-E) y (Puente-E), la prueba de (Suavizar) funciona con la misma elección de $L$. Ahora basta usar $\sup|f'''|\le C L^2$ por (Mezcla-positiva), su masa $\le2L$ y $\sup|G'_V|\le C V$. Para el mismo $n,z_0$ de (Comparación-relativa), $z\in[z_0/2,z_0]$, obtenemos
$$
 |D_{Hz}^2v(r)-f''(0)|
         \le 4 C_{\alpha_0} z^{-2}e^{-d_* L_n}+C L^2 z_0
         \le C e^{-d R_h^*}.
$$
Se usa $\beta>1$ arbitrario para elegir $b_*$ y sólo se necesita $2b_*<d_*$. Así se comparan directamente las diferencias segundas en pasos de razón a lo sumo dos sin usar el error relativo. Se suman las cotas aditivas y se telescopan las secantes como en (Cocientes). El límite es positivo por el piso dado de (CU). Concluimos (Curvatura) también en esta ruta. Para la versión sin hipótesis de curvatura se usó la comparación relativa y se dedujo (CU) después. Ninguna de estas rutas usa el coeficiente de la presión.

