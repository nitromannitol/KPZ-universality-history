# Desplazar la curva y conservar un único acoplamiento

## 1. Una familia de niveles

Usamos los conteos de [ocupación](ocupacion.md) y [extensas](extensas.md), y después los de [equilibrio estático](localbrowniano.md). Fijamos $R,C_0,d$ y funciones borelianas $f_0,\ldots,f_d$ sobre $[-R,R]$, acotadas por $C_0$. Consideramos
$$
                  g_\theta(y)=f_0(y)+\sum_{j=1}^d\theta_j f_j(y),
                        \qquad \theta\in[-1,1]^d .
$$
Las funciones pueden cambiar determinísticamente con el tamaño. Todas las constantes son uniformes en la familia elegida, en el sentido de una cota común que controla a la vez el supremo en $\theta$ para cada lista fija. No se toma supremo adicional sobre las listas de funciones. Las pendientes de OSBD son de un compacto interior bajo (CU).

En (Ocupacion), (OcupacionExtensa) y (LocalBrowniano) se puede agregar el supremo sobre $\theta$ en la norma de la diferencia, conservando la forma de las tasas con exponentes posiblemente menores. Se admite además el supremo en **todos** los niveles $z\in\mathbb R$. La versión límite de las densidades es conjuntamente continua en $(u,z,\theta)$. Más abajo pasamos del acoplamiento por tamaño a una aproximación simultánea en el equilibrio.

## 2. Módulo común y malla para la celda entera

Escribimos $b$ para la unidad vertical $b_0=\sigma T^{1/3}$ y primero trabajamos con los perfiles dinámicos de [ocupación](ocupacion.md) y [extensas](extensas.md). Para dos puntos $(z,\theta)$ y $(z',\theta')$ separados a lo sumo $h$ en norma máxima, los centros a cada $y$ difieren a lo sumo en $C h$ en las unidades normalizadas. La suma cero y las cotas de soporte y primera norma del §2 de [ocupación](ocupacion.md) se aplican sin cambios con una constante fija, pues (SumaAislada) no pide la misma función para los distintos factores. Así la triangular satisface la segunda línea de (MomentosOcupacion) para ese incremento conjunto. La malla de dimensión $d+2$ cambia el costo $2/m$ por $(d+2)/m$. Se mantienen los momentos uniformes de toda norma Hölder de exponente $0<\alpha<1/32$ en los rectángulos de longitud fija en nivel, uniformemente en su centro.

Para $D$ necesitamos una malla para los valores redondeados aunque haya discontinuidades que recorran el rectángulo de parámetros. Para cada $y$ el entero pedido se escribe
$$
     a(y)+\left\lfloor r(y)+b\left(z-z_0+
                   \sum_{j=1}^d\theta_j f_j(y)\right)\right\rfloor
$$
con $a(y)$ entero determinista y $0\le r(y)<1$, donde $z_0$ es el centro de la ventana de niveles e incluimos $f_0$ y el medio del redondeo en $a+r$. Para saber si cambia el piso basta saber si cambia alguna comparación con los enteros $k$ de módulo $\le C(1+b)$,
$$
                r(y)+b\left(z-z_0+\sum_{j=1}^d\theta_j f_j(y)\right)
                                                      \ge k .
$$
Ponemos en las parejas $(y,k)$ la ley uniforme producto, Lebesgue normalizada y conteo normalizado.

Las funciones indicadoras de estas comparaciones vistas como funciones de $(y,k)$ admiten una red en distancia de desacuerdo de radio $\varepsilon$ y tamaño $\le C_d\varepsilon^{-C_d}$ para $0<\varepsilon<1/2$. He aquí la justificación. Sobre $N$ parejas fijas, los hiperplanos en el espacio de parámetros determinan a lo sumo $C_d(1+N)^{d+1}$ patrones de comparación, contando también los empates. Al agregar un hiperplano, el número de caras en todas las dimensiones aumenta a lo sumo en dos veces el número de caras de la subdivisión inducida en él. La inducción en la dimensión con suma sobre el número de hiperplanos da esa potencia, también con degeneraciones. Si hay $M\ge2$ indicadores separados por más de $\varepsilon$, en $N=\lceil3\varepsilon^{-1}\log(2M)\rceil$ pruebas independientes existe una lista que los distingue todos, por la unión de $M^2 e^{-\varepsilon N}$ fallos. Luego $M\le C_d(1+\varepsilon^{-1}\log(2M))^{d+1}$, de donde la cota polinómica, por ejemplo absorbiendo $(\log(2M))^{d+1}$ en $C_d\sqrt M$. Se puede por tanto tomar una familia maximal finita.


Para $b$ grande dividimos primero los parámetros en cubos de lado $b^{-3}$ y aplicamos la construcción en cada cubo con $\varepsilon=b^{-3}$ restringiendo los centros de la red al mismo cubo. El número total de representantes sigue siendo polinómico en $b$. Comparar con un representante cuesta, para la triangular, $O(b^2 b^{-3})$ por Lipschitz. Para la celda exacta el conjunto de $y$ donde cambia el piso tiene medida $\le C b\varepsilon$ por la suma de las comparaciones. El costo en la integral es por tanto $\le C b^2\varepsilon$. Agregamos la malla de $u$ de paso $b^{-2}$. El argumento de (CambiarCelda) usa ahora un polinomio de grado fijo según $d$ en el máximo. Se conserva el costo $C_{p,\alpha} b^{-\alpha}$ aumentando el orden de momento previo. Para la medibilidad de los supremos se puede tomar una familia densa numerable, aproximando $(z,\theta)$ con $z$ desde arriba y $|\theta'-\theta|=o(z'-z)$, de modo que los argumentos del piso converjan por arriba. En una ventana de niveles cerrada basta ampliar un poco el intervalo para esa cota. El supremo con una lista determinista de funciones en una ventana fija también es medible directamente porque el conteo depende de una lista finita de enteros aleatorios y la otra función es continua. Para cada lista de enteros el supremo de la diferencia absoluta es una función Lipschitz en la función continua para la norma uniforme.

## 3. Retiro del recorte en nivel

Los momentos de todo orden de la norma uniforme de las secciones iniciales de esta prueba, sin restar $g_\theta$, están acotados uniformemente en $T$ en $[-R,R]$. Para la semilla basta [techos](../cuantitativo/techos.md) en la ventana, incluyendo $H^+$, en el rango de parámetros allí indicado, y el control de la cola superior por la entrada afín. Para las entradas extensas usamos el techo (TechoRecta) con (AnilloEntrada) desde cero y el piso (PisoCaja) desde la fila cero, como en [extensas §3](extensas.md). Para precisar la integrabilidad en valores todavía mayores, el piso determinista de un camino vertical hacia cada destino se controla con el dato de entrada en $O(1+T)$ filas de índices de módulo $O(1+T)$. Los momentos de ese máximo son a lo sumo polinómicos en $1+T$ por (Ventanas), o por los momentos gaussianos y la cota Lipschitz. Para el techo basta asimismo una cota polinómica de cada momento a fin de cortar a parámetro creciente. Desde cada destino, el máximo del número de marcas cobradas hacia atrás tiene cola $\le(2T)^q/q!$ al umbral entero $q$ por (Cam) de [A], por lo que su máximo sobre los destinos tiene momentos a lo sumo polinómicos. Todo posible origen está a distancia no mayor que ese máximo de su destino. Su precio de entrada se controla con los mismos momentos polinómicos sobre un intervalo de tamaño aleatorio, independiente de la entrada. Este argumento vale también para la semilla en acceso, tomando la extensión finita en su complemento.

Así, por ejemplo, las cotas de techo y piso a umbrales $C D^2$ con fallo $C e^{-d D^3}$ hasta $D=B^{1/4}$ bastan. En el último fallo se usa Cauchy–Schwarz con el momento polinómico. El techo en radio creciente retiene el término de penalización lineal para dominar toda la entrada, como en (SeccionExtensa). Para el perfil ordinario estático los momentos se siguen directamente de (Ventanas). Para los límites se heredan por convergencia y truncamiento.


El soporte en $z$ de todos los conteos está en el radio de la norma uniforme del perfil más $(1+d)C_0+b^{-1}$. Tenemos las cotas del §2 en cada intervalo $[l-1,l+2]$, $l$ entero, con constantes uniformes. Para pasar a la recta entera basta Cauchy–Schwarz, usando esas cotas al doble del orden de momento y la probabilidad de que el intervalo se encuentre con el soporte, que decrece más rápido que cada potencia por el párrafo anterior. Se suman los momentos resultantes. Las parejas a distancia menor que uno caben en alguno de esos intervalos y para las demás basta la norma uniforme. En particular, en todos los niveles se obtienen los mismos momentos de las normas Hölder de las triangulares y el mismo costo en la comparación con $D$.

Para $Y_n$ de [local browniano](localbrowniano.md) la traslación aleatoria de §2 de esa nota conserva exactamente las normas en la recta de niveles. La prueba del presente apartado para el perfil dinámico con $j(y)=\lfloor cT\rfloor+\lfloor ny\rfloor$ se mantiene, porque todos los destinos permanecen en una ventana fija de las unidades transversales y se tiene el mismo control de huecos. Esto transfiere los momentos requeridos al perfil estático.

Finalmente se identifican las densidades continuas conjuntas para las referencias como en [ocupación §4](ocupacion.md), tomando también una familia densa numerable de $\theta$ y prolongando por continuidad. En la integral de una función de prueba, la continuidad en $\theta$ sigue de la cota uniforme de los $f_j$. La construcción por convoluciones es simultánea, casi seguramente, por continuidad uniforme de la densidad sobre su soporte compacto en nivel. Los momentos Hölder se heredan por semicontinuidad en cada caja y luego por aumento de las cajas. En las comparaciones por convolución ya no se pierde nada por el supremo sobre los parámetros, pues las dos secciones se trasladan por la misma función. Esto prueba las extensiones del §1.

## 4. Un perfil y un browniano en todas las escalas

Usamos (IBFuerte) de [aproximación fuerte](../campo/fuerte.md), para cada pendiente fija. En el mismo espacio del equilibrio ordinario y de un browniano bilateral estándar $\mathcal B$ ponemos
$$
          \beta_n(y)=\sqrt{2/n}\,\mathcal B(ny).
$$
Escribimos $A_{n,\theta}$ para el tiempo local de $\beta_n-g_\theta$ respecto de $dy$ y $A^K_{n,\theta}$ para los conteos con $Y_n$ y ese dato como en (LocalBrowniano). La lista de funciones puede escogerse de antemano distinta para cada $n$. Hay $a>0$, $C<\infty$ tales que
$$
 \begin{aligned}
    R_n&=\|Y_n-\beta_n\|_{[-R,R]}+
        \max_{K=\Lambda,D}
        \sup_{u,z,\theta}|A^K_{n,\theta}(u,z)-A_{n,\theta}(u,z)|,\\
    \mathbb P\{\exists n\ge N:\ R_n>n^{-a}\}
                           &\le C N^{-a}.
 \end{aligned}
 \tag{TiempoLocalFuerte}
$$
Aquí $|u|\le R$ y los niveles recorren toda la recta. También $\|R_n\|_{L^p}\le C_p n^{-a_p}$ con $a_p>0$ para cada $1\le p<\infty$. Los exponentes y constantes se pueden tomar uniformes localmente en la pendiente para esos mismos parámetros fijos. No se exige un acoplamiento conjunto entre pendientes de OSBD.


En efecto (IBFuerte) a tamaño $\lceil(R+1)n\rceil$ da para algún $\lambda>0$
$$
          \mathbb P\{\exists n\ge N:
                      \|Y_n-\beta_n\|_{[-R,R]}>n^{-\lambda}\}
                        \le C N^{-\lambda}.
$$
Para el escalonamiento se usa la oscilación de $\mathcal B$ en $O_R(n)$ intervalos unitarios y la unión de colas gaussianas a umbral $n^{1/4}$, sumando también sobre $n\ge N$. Se disminuye $\lambda$ para absorber constantes y se lo toma $<1/2$.

Fijemos $0<\alpha<1/32$. Los momentos de todo orden de las normas Hölder de la triangular y de la densidad browniana están acotados uniformemente para la ley marginal de cada tamaño. Para la diferencia entre celdas se tienen los mismos momentos después de multiplicar por $n^{\alpha/2}$. Sea $D_n$ uno más la suma de estas tres cantidades. Eligiendo el ancho de convolución $n^{-\lambda/4}$, fuera de la excepción anterior la comparación de [local browniano §3](localbrowniano.md) da
$$
       R_n\le C\left(n^{-\lambda}
           +D_n(n^{-\lambda\alpha/4}+n^{-\alpha/2})
           +n^{\lambda/2}(n^{-\lambda}+n^{-1/2})\right).
$$
Por Markov a orden grande fijo, $\mathbb P\{\exists n\ge N:D_n>n^{\lambda\alpha/8}\}\le C N^{-2}$. Esto prueba (TiempoLocalFuerte) eligiendo $a$ con margen. La cota $L^p$ resulta por Cauchy–Schwarz en la excepción y los momentos uniformes de $R_n$. En particular la estimación casi segura vale desde un tamaño finito aleatorio.

## 5. Una fórmula sin reescalar

Denotemos por $\ell_m^q(x)$ la densidad respecto de $dx$ de la ocupación en $[0,m]$ de $t\mapsto\sqrt\chi\,\mathcal B(t)-qt$, con medida $dt$. Para cada $A$ fijo y algún $\varepsilon>0$, en el mismo acoplamiento, casi seguramente
$$
 \begin{aligned}
 &\sup_{\substack{x\in\mathbb R,\ |q|\le A/\sqrt n\\
                         m\in\{0,\ldots,n\}}}
 \left|\sum_{i=1}^m
 \mathbf1_{\{h_i-h_0=\lfloor x+(q-\rho)i+1/2\rfloor\}}
                  -\ell_m^q(x)\right|\\
 &\hspace{48mm}=O(n^{1/2-\varepsilon}).
 \end{aligned}
 \tag{ConteoFuerte}
$$
No se requiere una condición aritmética sobre $\rho$. Las densidades se toman continuas simultáneamente en nivel, tiempo y deriva, usando §3 en una sucesión numerable de compactos y unicidad. Para comprobar la fórmula, ponemos $z=x/u_n$ y $g(y)=q\lfloor ny\rfloor/u_n$, que pertenece a una familia del §1 con un único parámetro por tamaño y normas acotadas. En la diferencia de ocupaciones hasta $m/n$ y hasta cero el conteo con $D$ da exactamente la suma de $i=0$ a $m-1$ con factor $u_n/n$. Desplazar los extremos a $1,m$ cuesta a lo sumo dos términos. En la referencia queremos reemplazar $g$ por $qny/u_n$. Incluimos ambos en una familia de dos funciones y coeficientes acotados tras una dilatación fija. Su distancia es $\le C/n$. Por la estimación Hölder y la comparación por convolución a ancho $n^{-1/4}$ la diferencia de sus tiempos locales es a lo sumo
$$
                    C D_n' n^{-\alpha/4}+C n^{-1/2}
$$
con momentos uniformes de todo orden de $D_n'$. Por Markov y suma en $n$ esta cota es casi seguramente $O(n^{-\alpha/8})$. Un cambio de variables en la identidad de ocupación muestra que con el dato lineal la densidad de la referencia en ese intervalo es $(u_n/n)\ell_m^q(x)$. Multiplicando por $n/u_n$ se obtiene (ConteoFuerte).

