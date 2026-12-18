# Revisión adversarial de la comparación en dos etapas

**13 de diciembre de 2026.** Examiné [16](16_dos_etapas.md) con SHA256 `6f41e4d39ea2e1ebcf8918a971cd3af1854bad6073a39b3676e0d767407adab0` y su encadenamiento con [14](14_separacion_visitas.md) y [15](15_centro_canonicidad.md), versiones de prefijos SHA256 25c93e89269f y a98a12953cdf. La numeración sin otro prefijo remite a [16].

**Dictamen favorable para todo $Y<9/2$ fijo.** El signo alto del costo se obtiene antes de iniciar la inducción del signo bajo. La recuperación de una pérdida arbitraria en (5) es válida aun cuando la hipótesis (2) usada en B tenga una potencia fija. Verifiqué los márgenes de potencia, la suma de cortes, la transferencia para testigos de visitas, la localización y el control de los eventos simultáneos. No encontré un uso de la conclusión en una altura mayor que la disponible. La comparación es bilateral para los déficits de visitas de intervalos, con el centro de la caja auxiliar y la ley ordinaria de los relojes. La prueba no comprende $Y=9/2$.

Dos precisiones de lectura son útiles. En (8) se conserva la condición $M\le H_0$ de (5) y se pide $M\ge\ell^\rho$ con algún $\rho>0$ fijo. En el uso de [14, §1] se dispone de la cota pequeña para todas las alturas hasta $4\ell$, incluidas las cajas entre anclas que pueden tener más de $\ell$ filas aun cuando su escala sea menor. Esto se sigue de [06, (3)](06_puntaje_y_campo.md) por monotonía del costo respecto de la exigencia. Las dos precisiones están cubiertas en las aplicaciones.

## 1. Orden lógico y alcance de [14] y [15]

La ley de muestreo es de Poisson independiente de tasa uno, con pendientes temporales divididas por $\ell$ en un compacto de $(0,\infty)$, ambos límites laterales de los tiempos y canónica libre inferior de último cruce. Los tamaños de ventana son polinómicos, con grados fijos y ampliaciones permitidas antes de elegir los cortes. En particular la aplicación auxiliar requiere disponer de tiempos de orden $\ell^{121}$ y de filas de orden $\ell^{120}$. Se puede elegir un grado mayor al usar los lemas simultáneos.

Sea $R=R_p$. Para $p=8/3,3$ se tiene $\ell^p/2<R\le\ell^p$ y, para $\ell$ grande, $R\ge\ell^{5/2}$. Las dos entradas a [15, (2)] se justifican en el siguiente orden.

* En A, [06, (3)] y [10, (1)](10_cortes_canonicos.md) dan la precisión inicial con $v_0=\kappa/\lambda-b_P/\lambda^{3/2}$. Se puede mayorar el error de un intervalo de longitud $l$ por el de la altura $h\ge l$. Hasta $R_{8/3}$, $q_h\ell^{-5/6}\le\sqrt{q_h}$, de modo que [15, (2)] vale para toda pérdida positiva. El centro es positivo para $\ell$ grande y $|v_0'|\le C/\ell^2$.
* En B se invoca la conclusión completa de A para toda pérdida, todo compacto y todo grado de ventana, restringida hasta $R_3\le\ell^3$. El centro anterior es $v^{(8/3)}$, cuyo módulo ya se obtuvo mediante [15, (3)] en A. Esto cubre también las subcajas elegidas en la raíz auxiliar de B.

**Por qué [15] no usa la nueva banda.** Para su jerarquía de $h=b,2b,\ldots,R$, [15, (2)] controla los costos entre tiempos canónicos en alturas hasta $R$. Puede hacerlo dentro de una raíz mucho mayor porque la cota se exige en cualquier ventana polinómica. Para los incrementos de $h>b$ se obtiene (G) de [12, §1](12_reinsercion.md) usando [14, (7)] sólo para padres de altura $h\le R$, incluso al aplicarlo en recortes de una caja de $9h$ filas. Las filas del padre tienen margen proporcional en los recortes. La hipótesis adicional de omisión para padres pequeños viene de [08, §5](08_geometria_minima.md). Las alturas hasta $4\ell$ admiten el control pequeño anterior. En la parte de alturas $\ell\le u\le R$, se puede usar $B_u=\ell^\nu e_u$ con $\nu>0$ arbitrariamente pequeño, pues $e_u/s_u\le C\ell^{-1/2}$. El paso a celdas por transferencia conserva la lectura de los tres cruces del bloque, incluidas las convenciones locales por falta de marca.

El costo verdadero de un bloque completo es la suma de costos de hojas **menos** los incrementos. Este signo se invierte al comparar el costo de imponer los cortes con el óptimo sin ellos en (5). Los topes $L_h=\ell^\delta(1+\sqrt{q_h})$ de [15] no actúan en regularidad. En efecto, en los incrementos se cancelan los centros de padre e hijos, con costo de cambio de pendiente $\le C_\nu K\ell^\nu q_h(h^{-1/3}+\ell^{-10})$. Se usa $e_h\le1+2\sqrt{q_h}$ y $\nu$ menor que $\delta/4$. En la hoja $q_b=o(1)$.

Para verificar los residuos de [15], los parámetros de (6) allí cumplen
$$
 g_h h^{1/3}\le C\ell^{\delta/3}q_h,\qquad
 g_h L_h\le C\ell^{2\delta}q_h .
$$
En efecto para $h>b$ el término $\ell^{-1+\delta/2}$ da cociente $\ell^{\delta/2}h^{-2/3}$ en la primera cota y el término $q_h/s_h$ da $\ell^{-1/2}$. Para la segunda se usa $(1+\sqrt{q_h})/s_h=O(1)$ y $(1+\sqrt{q_h})/h=O(1)$. En la hoja $g_b=q_b$. En la caja auxiliar, con $m=\lfloor M_0/10\rfloor$, cada banda de $9h$ es interior, $m\le f/2$ y $s_h/s_m\lesssim\ell^{-39}$. [12, (2)] para el test uno y la identidad telescópica dan error de comparación de $\ell v_R$ con las medias de reinserción acotado por
$$
 C\ell^{1-39}\sum_h g_h/q_h+O_A(\ell^{-A})\le C'\ell^{-25},
$$
porque $g_h/q_h=O(1)$ y sólo hay $O(\log\ell)$ alturas. El error aditivo de [12, (3)] se suma con pesos $1/q_h\le\ell$ y potencia de precisión mayor que 100, eligiendo el horizonte tras fijar la precisión, el grado de las ventanas y los topes. Queda la holgura para $\ell^{-10}$ en el módulo de [15, (3)]. La media $v_R$ de [15, (1)] es independiente de estos parámetros auxiliares. También es medible en $\lambda$. Condicionado al número de marcas de la raíz auxiliar, la palabra de filas tiene ley independiente de la duración y determina el costo truncado. La esperanza es una mezcla de esos valores acotados con pesos de Poisson continuos en la duración.

Ahora [13, (1)](13_sumas_canonicas.md) se aplica a una tira **contigua** en cada altura, con todos sus inicios posibles y parámetros de la regla fijos en esa altura. Si $U=nR$, el término $(U/h)^{2/3}g_h$ queda acotado por $C\ell^{\delta/3}q_U U^{-1/3}$. El de raíz es $\le C\ell^\delta\sqrt{q_U}$ y el tope es $\le\ell^\delta(1+\sqrt{q_U})$. El residuo $q_U\ell^{-25}$ es a lo sumo $\ell^{-20}$ para $U\le\ell^6$. Así [15, (4)] se usa en todo el rango de (1), bajo la sola entrada a altura $R$. El signo alto se obtiene en [15, §4] y hasta $R$ se tienen ambos signos con centro $v_R$, pues $q_h e_R/q_R\le e_h$ para $h\le R$.

## 2. Separación disponible y precio de imponer los cortes

Escribo $Y_f=3$ en A, $Y_f=Y\in(3,9/2)$ en B y $\Delta_f=3/2-Y_f/3>0$. Para $u\ge\ell$,
$$
 \frac{e_u}{s_u}=\frac1{s_u}+\frac{u^{1/6}}\ell+
                         \frac{u^{1/3}}{\ell^{3/2}}
 \le C\ell^{-\Delta_f}\qquad(u\le\ell^{Y_f}),
$$
pues $1-Y_f/6\ge\Delta_f$ en este rango. Además $q_u\ell^{-3/2}\le q_u u^{-1/3}$. En A, el término adicional de precisión inicial satisface $q_u\ell^{-5/6}/s_u=u^{2/3}\ell^{-7/3}\le\ell^{-1/3}$ hasta $\ell^3$. En B, a altura $H_0$ se combinan el signo alto de [15] y la hipótesis (2). Con los $B_u$ de (3) valen (H), (B) y (V) de [14] hasta $H_0$. Basta elegir $\chi<1/3-\eta$ en A y $\chi<\Delta_f-\eta$ en B. En B se usa $q_u\ell^{-10}\le e_u$. El parámetro de separación de [14] se escoge después, tan pequeño como haga falta para aplicar su (7) con pérdida $\ell^\eta$.

En particular [14] puede trabajar con el déficit bruto de visitas mayor que $s_h$. La separación se fuerza sobre el óptimo original de visitas. El argumento con nueve cortes sólo evalúa (H) en el tramo entre los cortes y sus ocho partes, cada uno de altura a lo sumo la de la franja bajo estudio. La variación de pendientes allí se paga con (V) y (B). El test por dos encuentros de los tramos libres produce un injerto de costo a lo sumo el déficit restante. En la otra rama el precio de siete exigencias en filas disjuntas tras cubrir nueve tiempos es $K d^{-9}(d^{3/2})^7=K d^{3/2}$ para el $d$ de [14]. Al cobrar un corte en [14, §5] se conserva ese cruce al liberar, sin exigir que la nueva cadena mantenga las visitas o la disjunción. Así el uso de [14, (7)] no pide precisión de visitas por encima de $H_0$.

Para $R<M\le H_0$ la partición de [15, §4] deja hojas en $[R/3,R]$. Al dividir un conjunto de $k\ge2$ hojas por mitades en cardinalidad, el menor hijo tiene al menos $k/3$ hojas, de ahí la proporción $1/9$ en altura. Todos los padres tienen altura $H\ge2R/3$ y se pueden usar $\beta=2$ y $0<c_4<1/2$ de [14]. Las filas del padre y las de la división están fijadas determinísticamente. El tiempo es el cruce de la canónica de la raíz determinista. Esto es importante incluso para el primer y el último padre de una generación. Ninguno requiere la condición adicional de omisión de un padre pequeño.

El costo de los tamaños menores de [14, (7)] está dominado por $C q_H/s_H$ ya que $H\gtrsim\ell^{8/3}$ en ambas etapas. En la suma diádica se tienen las siguientes dos cuentas.

* En A, $B_h^2\le C\ell^{2\eta}q_h(1+q_h\ell^{-5/3})$ para $h\ge\ell$. Las potencias en $h$ después de dividir por $s_h$ son $2/3,5/3$. Además $1/s_H\lesssim\ell^{-25/18}$ y $q_H\ell^{-5/3}/s_H\le\ell^{-7/6}$, lo que prueba (6).
* En B, $B_h^2\le C\ell^{2\eta}(q_h+q_h^2h^{-2/3})$. La identidad $q_h h^{-2/3}/s_h=\ell^{-3/2}$ hace que el segundo precio crezca linealmente en $h$. El primero crece como $h^{2/3}$. Aquí $1/s_H\lesssim\ell^{-3/2}$, lo que prueba (7).

Por nivel la suma de $q_H$ de los padres es a lo sumo $q_M$. Los $O(\log M)$ niveles dan en unidades de $e_M$ un precio total
$$
 \le
 \begin{cases}
 K\ell^{3\eta-1/6} & \text{en A},\\
 K\ell^{3\eta-\Delta_f} & \text{en B}.
 \end{cases}
$$
Se usaron $e_M\ge q_M\ell^{-1}$ y $e_M\ge q_M\ell^{-Y/3}$ en los respectivos rangos. Ambas potencias son estrictamente negativas por la elección de $\eta$.

## 3. La primera media y la transferencia del signo bajo

Sean $J$ cualquier intervalo determinista y $U$ la suma de déficits de las hojas con exigencias dadas por $J$. En la partición anterior, las hojas regulares de tamaño $R$ contenidas en $J$ con márgenes físicos de al menos $R$ forman una sola tira. Se aplica [15, (4)] a su suma con los dos signos. Incluso cuando no hay tal tira, sólo queda una cantidad acotada de hojas con exigencia, contando las dos que pueden cortar los extremos de $J$, las próximas al borde físico y las dos del último trozo. En cada una se usa [15, (2)] en altura $\asymp R$ con la intersección correspondiente. El cambio desde la pendiente canónica local y su centro previo a la pendiente madre y $v_R$ cuesta $C_{\nu}\ell^{\nu} e_R$ con $\nu>0$ arbitrario, por [08, (2)] y [15, (2)–(3)] con pérdidas menores. En total el error es $\le C_\nu\ell^\nu e_M$.

En el evento simultáneo se tienen finitud y la identidad $U-D_J=\sum X$. Para la finitud basta en particular el signo alto en las subcajas entre los cortes de $\pi$. Fuera del evento se usa sólo $(|J|v_R-D_J)_+\le Cq_M$ y la convención de [14] para los incrementos. No se integra una diferencia de costos infinitos. El precio de §2 se agrega al de las hojas. Para $M\le R$ basta la base con pérdida arbitraria. Esto prueba (5) para toda $\alpha>0$, con margen para elegir $\nu<\alpha$. En B la potencia fija de (2) sólo afectó el precio de los incrementos, donde ya se ganó una potencia estricta. Esta es la recuperación necesaria para la inducción.

**Transferencia para (8).** En [02, §2](02_induccion_cajas.md) se usa la recursión del segundo signo, con [07, (B3)](07_tres_brazos.md). El testigo que visita $J$ puede diferir de la geodésica inferior. A partir de cualquier par de extremos con exceso positivo se fija un óptimo que cumple las visitas y se optimizan libremente sus dos tramos de borde de altura $h=\lfloor vM/(8\lceil\Lambda\rceil)\rfloor$, conservando sus tiempos de contacto con el interior. Estos bordes quedan fuera de $J$. Se permiten hasta $\lceil\Lambda\rceil$ recortes, con $J$ fijo y márgenes restantes de proporción fija. El valor de referencia $|J|v_R(\lambda_0)$ también queda fijo.

Para una pareja de piezas temporales sean flancos las canónicas entre el par de vértices izquierdos y entre el par de derechos. La dicotomía de la transferencia se justifica de la siguiente manera.

1. Si el testigo encuentra a un flanco en cada borde, existe una canónica de vértices con ambos encuentros. Cuando encuentra al izquierdo al principio y al derecho al final, se toma la esquina mixta que empieza a la izquierda y termina a la derecha. Por orden está entre los dos flancos. Mientras no encuentre al testigo en el borde inicial, debe mantenerse a su izquierda, lo que impediría el encuentro con el flanco izquierdo. La misma razón en sentido inverso fuerza el encuentro final. El caso opuesto intercambia los flancos. Los encuentros se toman en vértices, subdividiendo aristas si hace falta. La canónica es libre entre los encuentros. Sustituir en ella por el tramo del testigo mantiene las visitas y cuesta a lo sumo el déficit del testigo, pues reoptimizar ese tramo en el testigo no puede ganar más que su déficit total. Así el exceso queda dominado por el de la esquina.
2. Si en un borde faltan ambos encuentros, el testigo queda entre los flancos en todo ese borde y los tres tramos allí son libres y disjuntos en marcas. Se conserva la pieza de un solo extremo y se permite una ventana determinista de salida de ancho $K w_h$, por [08, (2)] para los flancos. El extremo opuesto puede recorrer su celda entera, a costo adicional $O((h/M)w_M)=O(w_h)$. Se corta ese borde. La restricción cumple las visitas a $J$ con déficit a lo sumo el original por sustitución. El suceso ampliado de tres brazos y el supremo residual usan filas disjuntas. La condición de duración y las decisiones de selección se retiran antes de aplicar independencia.

Con piezas de ancho proporcional a $\rho w_h$ y $\rho=\Lambda^{-B}$, la suma del término de fallo usa $\le K/\rho$ piezas de **un** borde y el costo $K\rho^{9/8}$ de [07]. El factor residual $K\rho^{1/8}$ puede hacerse menor que $\Lambda^{-2}$, ya que la potencia de $K$ es independiente de $B$. Los errores de duración de los centros en los recortes permanecen $\le K w_M$ por la actualización de [02, §2]. La altura de cada vértice es $\asymp M$ y no excede $H_0$. Por (5) y [15, (3)] se paga la media de ese vértice más
$$
 C_{\alpha'}K\ell^{\alpha'}q_M(M^{-1/3}+\ell^{-10})
 \le C'_{\alpha'} K\ell^{\alpha'}e_M .
$$
Aquí $q_M M^{-1/3}$ se conserva dentro de $e_M$ aun por encima de $\ell^3$. El precio de los vértices es polilogarítmico y el resto terminal se acota por $C q_M\Lambda^{-2\lceil\Lambda\rceil}$. Con $\alpha'<\alpha/2$ se obtiene (8). El supremo con centro fijo es medible, pues en las ventanas finitas los valores de $D_J$ se deciden por las palabras y los dos lados de sus letras.

## 4. Localización al aumentar la altura

Para $H_0<H\le\min(H_f,\ell^d H_0)$, $N=\lceil2\ell^d\rceil$ garantiza $\lceil H/N\rceil\le H_0$ para $\ell$ grande. Con $v=2^{-8}$ y $J_*$ de §3, se tiene
$$
 v\ell^{-4d}\le v^{J_*}\le\ell^{-4d},\qquad
 2^{J_*}\le2\ell^{d/2}.
$$
Los errores de redondeo al pasar de un padre al borde se acumulan a lo sumo en $\sum_{j\ge0}v^j$. En particular los centros y hojas de la partición fina tienen alturas entre $L=c H\ell^{-5d}\gg\ell$ y $H_0$, incluso en la primera banda. Su número es $O(\ell^{3d/2})$.

Para el signo bajo basta una cadena $\gamma$ que visita $I$ y tiene déficit $b<|I|v_R(\lambda)\le Cq_H$. Los cortes se fijan en esa cadena. Para cada pieza fina de altura $l$, el parámetro de [08, (2)] es
$$
 l^{-1/3}\sqrt{\Lambda+b/s_l}
 \le K L^{-1/3}+C\ell^{-3/4+5d/2}=o(1).
$$
Se obtiene comparabilidad de pendientes. Al liberar todas las piezas conservando sus cortes, la ganancia en cada una es al menos el déficit de sus visitas. Usando (2) sólo en las piezas de altura anterior, con su pendiente efectiva, se obtiene para el déficit restante $b'$ y $\Delta=\max_l|\lambda_l-\lambda|/\ell$
$$
 0\le b'\le b,\qquad
 b'\le C\ell^{\eta+3d/2}e_H+C_\alpha\ell^\alpha q_H(\Delta+\ell^{-10}).
$$
Se ha usado $b-|I|v_R(\lambda)<0$ y la suma de longitudes exigidas es exactamente $|I|$. La desigualdad de duración se aplica de nuevo con $b'\le b$ y con los mismos cruces, por lo que $\Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}$. Absorber la mitad de $b'$ por la desigualdad cuadrática da
$$
 b'\le C'\left[
 \ell^{\eta+3d/2}e_H+
 K\ell^\alpha q_H(L^{-1/3}+\ell^{-10})+
 \ell^{2\alpha}q_H^2/(\sqrt\ell L)\right].
$$
Los dos últimos términos quedan controlados por $K\ell^{\alpha+5d/3}e_H$ y $C\ell^{2\alpha+5d}e_H$. En el último se usa $q_H\ell^{-3/2}\le q_H H^{-1/3}$. En particular
$$
 \frac{b'}{s_L}\le C\ell^{\eta+(29/3)d-\Delta_f}=o(1)
$$
con margen de potencia, usando la cota algo más holgada $b'\le C\ell^{\eta+8d} e_H$ de [16]. Se ha obtenido el control de los cortes originales a través de una cadena libre en las piezas. Las fronteras de todo nodo son fronteras de la partición fina y cada prefijo no vacío hasta una de ellas tiene altura al menos $L$. [08, (2)] aplicado con $b'$ da duración $M\lambda+O_{\log}(w_M)$ para cada nodo de altura $M$ y desplazamiento de sus posiciones respecto de la recta de la raíz $\le K w_H$. Este paso permite la cuenta de celdas aun si $b/s_L$ era grande.

## 5. Sustitución, concentración y uniformidad final

En un nodo $U$ contenido en $I$ sean $U_1,U_2$ sus bordes, $J_U$ el centro y $W_V$ el peso original en $V$. La cadena con bordes libres y centro original visita $J_U$, por lo que
$$
 L_U-D^U_{J_U}\ge L_{U_1}+W_{J_U}+L_{U_2}.
$$
Restando el peso de la cadena en $U$ se obtiene la desigualdad de §4 de [16]. El costo $D^U_{J_U}$ está calculado en todo el nodo entre sus tiempos exteriores. Se aplica en los descendientes a la cadena original. Iterando quedan los centros disjuntos y las hojas. Los bloques iniciales parcialmente cubiertos por $I$ se cobran enteros para la exigencia parcial por (2), y no se recurre en ellos. La suma de las pérdidas de los bloques iniciales es a lo sumo el déficit global por sustitución simultánea.

**Control finito de esta identidad.** Enumeré las palabras de seis filas y longitudes 6 a 10 que admiten visitas completas junto con todas las asignaciones no decrecientes de filas activas que las satisfacen. Para construirlas se parte la longitud en seis tramos positivos y se exige en cada tramo al menos una aparición de su fila. Se calcularon los libres y el óptimo que visita las filas 3 y 4 sobre la palabra completa, y los libres de los dos bordes de dos filas en los tiempos de la asignación. Se verificó la desigualdad anterior en 1316930 pares de palabra y asignación, correspondientes a 159650 palabras distintas. Hubo 48 casos con los tres términos de la cota inferior estrictamente positivos. En el ejemplo $1123433556$ se usan los tramos $1\mid12\mid3\mid4\mid335\mid56$. El libre vale 9, el óptimo de visitas centrales 8 y el peso de la asignación 6. Los bordes ganan una marca cada uno, dando $9-6=(9-8)+1+1$. Este ensayo sólo contrasta el orden y los signos de las sustituciones finitas.

**Masa de los errores.** Para $L\le M\le H$ se cumple (9), pues $1\le\sqrt{q_M}$ y las otras dos potencias son $1/2$ y $2/3$. Las dos contribuciones parciales cuestan en unidades de $\ell^\eta e_H$ a lo sumo $C\ell^{-d/2}$. Las hojas cuestan $\le C\ell^{d+d/2-5d/2}=C\ell^{-d}$. Redondear los tiempos de la raíz a enteros cambia su pendiente en $\le2/H$. Por las duraciones ya localizadas y [15, (3)], el costo total de comparar pendientes sobre las filas cobradas, sin multiplicidad, es
$$
 \le C_\alpha K\ell^\alpha q_H(L^{-1/3}+\ell^{-10})
 \le C_\alpha' K\ell^{\alpha+5d/3}e_H=o(\ell^\eta e_H).
$$
Se usaron $d<\eta/100$, $\alpha<d/10$.

**Independencia.** Fijar de antemano las filas y los dos enteros de referencia de la raíz. En cada nodo interno se cubre la entrada mediante $\le K(H/M)^{2/3}$ celdas de ancho $w_M$ y para cada una se cubren las salidas con $\le K$ celdas. Los pares son deterministas y cumplen las condiciones de (8). El número total por nodo es $\le K\ell^{10d/3}$. Los máximos de los supremos se recortan con una constante mayor que la del evento inductivo y holgura para el cambio de centro. En los cortes verdaderos, por (2) a altura $M\le H_0$ y $q_M M^{-1/3}\le e_M$, tanto el máximo sin truncar como el tope dominan el exceso que interesa. En la definición de $X_U$ no se incorporan eventos de regularidad ni restricciones según el camino o según el par efectivo de enteros. Dentro de un nivel las filas de los nodos son disjuntas. Se pueden sumar sobre todos los nodos, descartando la selección de los bloques contenidos en $I$ por no negatividad.

Con $T=\ell^\eta e_H$, (8) y (9) dan
$$
 \frac{\sum_{j<J_*}\sum_{U\ \mathrm{de\ nivel}\ j}\mathbb E X_U}{T}
 \le C_\alpha K\ell^{\alpha+(23/6)d-\eta}
                       \sum_{j\ge0}(2\sqrt v)^j=o(1/J_*).
$$
El tope común por nivel es $R'=C_2\ell^{-d/2}T$. Para cada nivel, por independencia y convexidad en $[0,R']$,
$$
 \Pr\left(\sum_U X_U>T/(3J_*)\right)
 \le\exp\left(\frac{-T/(3J_*)+(e-1)\sum_U\mathbb E X_U}{R'}\right)
 \le\exp(-c\ell^{d/2}/J_*).
$$
La suma de las probabilidades sobre todos los enteros, alturas, franjas y niveles es menor que cualquier potencia. Se agregan después las excepciones simultáneas anteriores. No se toma una ley condicional dado que la cadena haya pasado por un nodo ni se enumeran sus cruces. La estimación cubre todos los intervalos, todos los tiempos y las dos elecciones laterales en el evento obtenido.

## 6. Conclusión y límites

Desde $H_0=R$ cada paso pide la media y las celdas hasta $H_0$, y amplifica sólo entonces hasta $\min(H_f,\lfloor\ell^d H_0\rfloor)$. El número de pasos es acotado para $d$ fijo. Las pérdidas de compactos, ventanas y probabilidades se pueden prever en ese número finito de usos. En B se retiene el mismo exponente $\eta$ en todo el ciclo y se puede elegir menor que la pérdida final $\epsilon$. El signo alto ya era el de [15, (5)]. Para $Y\le3$ con el centro $v^{(3)}$ se restringe cualquier aplicación de B con $3<Y'<9/2$. El centro $v^{(8/3)}$ cubre hasta $\ell^3$ por A.

En $Y=9/2$ se anula $\Delta_f$, de modo que fallan simultáneamente la holgura de (B) de [14], la recuperación en (5) desde (7) y la cota con margen de $b'/s_L$ de §4 de esta revisión. Para $Y<9/2$ esos tres usos quedan verificados. Si $H=\ell^{\nu+o(1)}$ con $\nu<9/2$, el error de (1) es $o(s_H)$ eligiendo $\epsilon$ pequeño. En el eje, $\nu=a/(1-a)$ traduce esa desigualdad en $a<9/11$. La comparación de perfiles de OSBD y el centrado espacial del campo requieren argumentos adicionales. Este dictamen no verifica esa transferencia.

Revisé la composición de [14] y [15] y los pasos de [16] a partir de las entradas citadas de [06]–[08], [10], [12] y [13], con la recursión geométrica de [02, §2]. No rehice las demostraciones de RSK, Gibbs, la ley de reinserción, las colas de Poisson LPP ni los resultados de límite del libre. No se usó una expansión adicional de la media de costos individuales para alturas superiores a $\ell^3$.
