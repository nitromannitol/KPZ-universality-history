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
Se conserva $-\infty$ sin acceso. Escribimos $\mathcal H_r^{\rm fin}$ al usar $H^+$ en vez de $H$. Por (Puentes) y (Unidades), para todo $D$ fijo,
$$
 \left\|\max_{\substack{|i|\le D T^{2/3}\\ |j-cT|\le D T^{2/3}}}
                    |\mathcal H_r^{\rm fin}(i,0;j,T)|\right\|_p
                             \le C_{D,p}T^{1/3}\qquad (T\ge1).
 \tag{Puente-E}
$$
Aquí el control es simultáneo sobre la ventana de parejas. Se permiten traslaciones comunes deterministas en espacio y tiempo.

## Campo completo y cambio determinista de unidades

Para unidades positivas $a_T,b_T$ deterministas acotadas con sus inversas permitimos reemplazar el divisor de altura $B_T$ en (Campo-propio) por $a_T T^{1/3}$ y el multiplicador de posición $R_T$ por $b_T T^{2/3}$. Los cocientes de unidades satisfacen las condiciones de (Interpolación-propia) por (Unidades). Así se mantienen el ajuste del campo interpolado, la aproximación de los crudos, el acceso simultáneo salvo costo exponencial y los momentos del supremo con piso en cada compacto interior. En las nuevas coordenadas se toma la misma regla de interpolación multilineal con paso diádico en $[T^{-1/10},2T^{-1/10})$ y valor cero en vértices exteriores a $s<t$. No se necesita que las dos mallas se correspondan. Para el error en cualquier orden fijo se conserva la tasa $T^{-\theta/80}$ con el exponente original de (Reloj).

Todo límite en ley así obtenido tiene continuidad, estacionariedad por traslaciones de espacio y tiempo, independencia de los campos en intervalos de interiores disjuntos y (Composición-propia) simultánea. Para ver que la composición es la misma basta observar que la posición de corte, en el nuevo sistema, sigue parametrizando todas las filas al recorrer la recta real. El descuento lineal de la prueba de (Composición-propia) permanece separado de cero. Ninguna de estas afirmaciones requiere una invariancia del campo límite por cambio de escala.

Quedan así disponibles las dos rutas anunciadas. Bajo (CU) se aplica directamente (Unidades), usando también (IB) y (Curvatura) ya probados para obtener la normalización exacta. Para la ruta sin hipótesis de curvatura se deduce primero (CU) por (Cocientes). En particular, las cotas de secantes por sí solas no justifican un desarrollo de Taylor de segundo orden en todo precio. En ambas rutas ese desarrollo se apoya en la identificación de la derivada continua. La demostración no usa el coeficiente de la presión.

