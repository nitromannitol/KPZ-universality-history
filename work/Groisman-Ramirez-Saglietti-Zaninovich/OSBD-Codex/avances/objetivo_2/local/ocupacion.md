# Tiempo local espacial de una semilla

## 1. Ocupación de una sola altura de la red

Fijamos $R>0$, bajo (CU) en un compacto interior con margen. Ponemos $B=T^{1/3}$, $b_0=\sigma B$, $w_T=\tau B^2$ y
$$
   j(y)=\lfloor cT+w_T y\rfloor,\qquad
   X_T(y)=\frac{H^+_{0,T}(0,j(y))+\rho j(y)-Tv(\rho)}{b_0},
       \qquad X(y)=\mathcal L(0,0;y,1).
$$
La sección $X$ tiene la ley de $\mathcal A_2(y)-y^2$. Admitimos restar una función determinista medible $g$ en $[-R,R]$, $|g|\le C_0$. Así, con $g(y)=-y^2$ el proceso de referencia es Airy$_2$ sin parábola. En las comparaciones usamos siempre la misma función en ambas muestras. Las cotas son uniformes en esa clase para cada función, sin tomar un supremo aleatorio en la clase.

Tomemos $\Lambda(v)=(1-|v|)^+$ y $D(v)=\mathbf1_{\{-1/2<v\le1/2\}}$. Para $K=\Lambda,D$ definimos
$$
          L_T^K(u,z)=\int_{-R}^u b_0 K\big(b_0(X_T(y)-g(y)-z)\big)\,dy,
                 \qquad -R\le u\le R,\quad z\in\mathbb R .
$$
Con $D$ se pide exactamente el entero
$$
             H^+_{0,T}(0,j(y))=
                \left\lfloor b_0(g(y)+z)-\rho j(y)+Tv(\rho)+1/2\right\rfloor .
$$
Así se pesa una celda entera de la coordenada espacial con $b_0/w_T$ si la exigencia es constante allí y se cumple. La función $L_T^\Lambda$ es continua.

Existe casi seguramente una única densidad continua conjunta $L(u,z)$ de ocupación de $X-g$, en el sentido de que para todo $u$ y toda función acotada boreliana $\varphi$
$$
       \int_{\mathbb R}\varphi(z)L(u,z)\,dz
                             =\int_{-R}^u\varphi(X(y)-g(y))\,dy .
 \tag{TiempoLocal}
$$
En el acoplamiento de (PaisajeConTasa) se tiene, para cada $1\le p<\infty$, con norma uniforme en el rectángulo $[-R,R]\times[-A,A]$, $A$ fijo,
$$
   \boxed{\displaystyle
       \left\|\max_{K=\Lambda,D}\sup_{u,\,|z|\le A}
                     |L_T^K(u,z)-L(u,z)|\right\|_{L^p}
                          \le C_p\exp[-d_p(\log T)^{1/40}].}
 \tag{Ocupacion}
$$
El acoplamiento incluye el núcleo en cada compacto de tiempos estrictamente ordenados. Se trabaja con la ley ordinaria de los relojes, y las conclusiones se extienden a un $g$ aleatorio independiente de ambas muestras si se mantiene la cota de amplitud. La construcción de la versión medible se especifica en §4.

## 2. Cotas de momentos

Para $m$ par positivo, uniformemente en los niveles, se tiene
$$
 \begin{aligned}
  \mathbb E |L_T^\Lambda(v,z)-L_T^\Lambda(u,z)|^m
       &\le C_m|v-u|^{(m+1)/2},\\
  \mathbb E |L_T^\Lambda(u,z)-L_T^\Lambda(u,z')|^m
       &\le C_m |z-z'|^{m/32},\\
  \mathbb E |L_T^\Lambda(u,z)-L_T^D(u,z)|^m
       &\le C_m B^{-m/32}.
 \end{aligned}
 \tag{MomentosOcupacion}
$$
Para la primera cota basta también (MasaCercana) con $D$ en lugar de $\Lambda$. Damos los detalles de las integraciones porque hay índices repetidos.

Expandimos las potencias por Fubini, ordenando $y_1<\cdots<y_m$ y aplicando [aisladas](aisladas.md) a $j_a=j(y_a)$. Para un factor sin diferencia basta la cota sin cancelación, pues las dos funciones suman uno en todo trasladado de la red entera. Se observa que
$$
        1+j(y_a)-j(y_{a-1})\ge w_T(y_a-y_{a-1}).
$$
Por tanto $W_m$ se mayora por $C_m\prod_{a=2}^m(y_a-y_{a-1})^{-1/2}$. En un intervalo de longitud $r$ la integral de este producto es $\le C_m r^{(m+1)/2}$, integrando el primer punto y después los huecos en $[0,r]$. Esto da la primera línea.

Para el cambio de nivel de tamaño $0<h=|z-z'|\le1$, sea $\delta=\max(h,B^{-1})$. La diferencia de los dos factores $\Lambda$, vistos como funciones del entero y sin $b_0$ exterior, tiene suma cero, diámetro de soporte $\le C\delta B$ y primera norma $\le C\min(1,Bh)$. Esto vale aunque los centros sean distintos para cada $y_a$. Para el cambio de $\Lambda$ a $D$ en un solo nivel se cumplen las mismas afirmaciones poniendo $h=\delta=B^{-1}$. En el primer caso sacamos el factor $\min(1,Bh)^m$ al normalizar los tests.

Si hay $q$ huecos de filas de longitud $\le B^2\delta^{1/8}$, hay al menos $m-2q$ posiciones aisladas. Cada uno de esos huecos obliga a $y_a-y_{a-1}\le C\delta^{1/8}$. Integrar la raíz inversa en ese rango paga $C\delta^{1/16}$. Para un conjunto dado de $q$ huecos cortos, por (SumaAislada) la ganancia total es al menos la potencia
$$
                  \frac{q+\max(0,m-2q)}{16}\ge m/32 .
$$
Sumamos los subconjuntos posibles. En el cambio de nivel $\min(1,Bh)^m\delta^{m/32}\le h^{m/32}$. Las distancias mayores que uno se tratan por la primera cota. Se obtiene (MomentosOcupacion).


## 3. Las dos elecciones de celda

En cualquier rectángulo fijo y cada $0<\alpha<1/32$, la norma Hölder de exponente $\alpha$ de $L_T^\Lambda$ tiene momentos uniformes de todo orden. En efecto el máximo de los incrementos entre vecinos de la malla diádica de paso $2^{-l}$ tiene norma $m$ a lo sumo $C_m 2^{-l(1/32-2/m)}$ por la unión sobre $O(2^{2l})$ aristas. Se suma multiplicado por $2^{l\alpha}$ con $m$ par suficientemente grande. Uniendo cada punto de una malla con un vértice de la anterior mediante un número acotado de aristas, y uniendo dos puntos cercanos en la malla comparable a su distancia, se obtiene el control de la norma por continuidad y por el ancla $u=-R$.

Para la versión de enteros exactos hay una partición determinista de $[-A,A]$ en a lo sumo $C B^3$ intervalos abiertos y sus puntos frontera, tal que la oscilación en cada intervalo abierto de $L_T^D(u,\cdot)$ es $\le B^{-1}$ simultáneamente para todo $u$. En efecto, para cada $y$ las posibles discontinuidades en $z$ se encuentran donde
$$
               b_0(g(y)+z)-\rho j(y)+Tv(\rho)+1/2\in\mathbb Z .
$$
Esto da una lista determinista independientemente del entero realizado. Integramos las medidas de conteo de esas listas en $[-A,A]$ respecto de $b_0\,dy$ para obtener una medida de masa $\le C B^2$. Cortamos en sus cuantiles a pasos de masa $B^{-1}$, conservando como puntos aislados de la partición los valores de corte, también si hay átomos. Cada intervalo abierto tiene masa $\le B^{-1}$, que domina la oscilación indicada. Añadimos la malla ordinaria de paso a lo sumo $B^{-3}$, con $O(B^3)$ puntos, y escogemos un representante en cada intervalo abierto y cada frontera. En esos intervalos la oscilación en $z$ de $L_T^\Lambda$ es también $\le C B^{-1}$ por la cota determinista $C B^2$ de su constante Lipschitz. En la coordenada $u$ basta una malla de paso $B^{-2}$, porque las dos funciones tienen constante Lipschitz $\le C B$ allí. El supremo con $D$ es medible, también por continuidad a derecha en $z$ por convergencia dominada y continuidad uniforme en $u$.

Por la última línea de (MomentosOcupacion), la norma $m$ del máximo de las diferencias en estas listas es $\le C_m B^{-1/32+5/m}$. En particular, para todo $p<\infty$ y todo $\alpha<1/32$ positivo
$$
                   \big\|\|L_T^D-L_T^\Lambda\|_\infty\big\|_{L^p}
                               \le C_{p,\alpha} B^{-\alpha}.
 \tag{CambiarCelda}
$$

## 4. Identificación y acoplamiento

Por el ajuste en rectángulos y (PaisajeConTasa) podemos tomar un límite conjunto en ley de la sección continua interpolada del campo y $L_T^\Lambda$ en compactos. Para la existencia fijamos los parámetros y $g$. La sección cruda se aproxima en norma uniforme en probabilidad por esa interpolación según [campo](campo.md). Para una $\varphi$ continua de soporte compacto, el lado izquierdo de (TiempoLocal) con $L_T^\Lambda$ es la integral en $y$ de la convolución de $\varphi$ con $b_0\Lambda(b_0\cdot)$ en $X_T(y)-g(y)$. Difiere del lado derecho con la sección interpolada en una cantidad tendiente a cero en probabilidad por la continuidad uniforme de $\varphi$. El mapa que integra la composición con la sección menos $g$ es continuo para la convergencia uniforme de secciones, incluso si $g$ es sólo medible.

En el límite se obtiene la identidad primero para tiempos racionales y una familia numerable densa de funciones de prueba de soporte compacto. Por continuidad y unicidad de medidas de Radon se obtiene (TiempoLocal) para todo $u$ y toda función boreliana acotada. La positividad se conserva y el soporte en nivel está en $[-\|X\|_\infty-C_0,\|X\|_\infty+C_0]$. La continuidad conjunta da unicidad. Para realizar la versión en cualquier espacio con esa sección basta tomar el límite uniforme local de las densidades suavizadas de su propia medida de ocupación, por ejemplo con $\Lambda$ de anchos $2^{-n}$. El límite existe casi seguramente por la identidad demostrada y la propiedad de identidad aproximada. En caso excepcional se asigna cero. Esto da una función medible de la sección y, si corresponde, del dato medible independiente, siempre que el dato se tome conjuntamente medible con su variable espacial. Por semicontinuidad las cotas de momentos del §3 para el límite son uniformes en los datos admitidos.

Para la tasa usamos el acoplamiento de [campo completo](../campo/campo.md), con $J=\exp(\kappa(\log T)^{1/40})$. En el éxito $\|X_T-X\|_\infty\le J^{-5}$ en la ventana. Al convolucionar las dos densidades $L_T^\Lambda,L$ en $z$ con $\Lambda_J=J\Lambda(J\cdot)$, las pérdidas por la regularización en el rectángulo son $\le C J^{-\alpha}$ en toda norma $L^p$ por las cotas Hölder en el rectángulo ampliado. Las convoluciones se comparan directamente por (TiempoLocal) y la expresión de §2, con costo uniforme en el éxito
$$
                        C J^2(J^{-5}+b_0^{-1}).
$$
En efecto $J^2$ es la constante Lipschitz del núcleo y el suavizado triangular original sólo desplaza el argumento en $b_0^{-1}$. Fuera del éxito basta usar Cauchy–Schwarz en el momento de orden $p$ y los momentos uniformes de orden $2p$ de las normas uniformes, con costo $\le C_p J^{-35/p}$ después de extraer la raíz. Sumando (CambiarCelda) se prueba (Ocupacion). El argumento se aplica en cualquier compacto de la pendiente bajo (CU), manteniendo los niveles físicos de la red y el centrado con la fila realmente consultada.

