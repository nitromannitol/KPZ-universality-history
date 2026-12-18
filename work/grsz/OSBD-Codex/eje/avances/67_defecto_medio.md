# El defecto medio frente al libre de Poisson

**13 de diciembre de 2026.** Se compara el centro de las visitas con la forma exacta del libre. Se aprovecha que el argumento de comparación de leyes funciona también para éste. La identidad de su forma se incluye para evitar una entrada asintótica de integrabilidad. La estimación de las dos medias se refiere a las mismas filas de Poisson. Una afirmación de concentración de la diferencia en una escala menor exigiría un argumento adicional sobre la ley conjunta.

## 1. Resultado

Sean $L_d(0,V)$ el número máximo de marcas en una cadena de $d$ filas con tiempos crecientes y filas no decrecientes, permitiendo omisiones, y $K_d^0(0,V)$ las visitas completas con cero en inviabilidad. Usamos intervalos cerrados y los mismos relojes. Escribamos
$$
 \begin{split}
   \mathcal D_d(V)&=\mathbb E[L_d(0,V)-K_d^0(0,V)],\\
   a(\lambda)&=\lambda+2\sqrt\lambda,\quad b(\lambda)=1+\lambda^{-1/2},\\
   v(\lambda)&=a(\lambda)-g(\lambda),\qquad
                     v'_* (\lambda)=b(\lambda)-b_\lambda ,
 \end{split}
$$
donde $b_\lambda\in\partial^+ g(\lambda)$. El asterisco indica una elección de pendiente y no supone existencia de una derivada bilateral.

Para $0<\gamma<1/500$, $\nu\ge1$ y $1\le d\le\ell^\nu$, $\lambda/\ell$ en cualquier compacto fijo de $(0,\infty)$, se tiene uniformemente para $\ell$ suficientemente grande, con $s_d,w_d$ de [43, (1)],
$$
 \begin{split}
     &|\mathcal D_d(d\lambda)-d v(\lambda)|\\
     &\quad+\left|\mathcal D_d(d\lambda+w_d)
                -\mathcal D_d(d\lambda)-w_d v'_*(\lambda)\right|
                                     \le C s_d\ell^{-\gamma}.    \tag{1}
 \end{split}
$$
Se puede sustituir $K_d^0$ por la altura del plano $h_F(V,d)$ o por cualquier $h_G(V,d)$ con piso cero. Se pueden usar en las dos medias selecciones diferentes, incluso con los relojes. Para el primer término de (1), la comparación con la forma se realiza en una duración determinista. La cota del segundo término exige proximidad en una ventana transversal y utiliza también la pendiente de apoyo.

## 2. Forma del libre de Poisson

Probaremos para toda $\lambda>0$ que
$$
                 L_m(0,m\lambda)/m\longrightarrow
                          a(\lambda)\quad\text{en } L^1.        \tag{2}
$$
Se usan incrementos en intervalos $(s,t]$ en esta sección. A puntas fijas no hay diferencia con el cerrado casi seguramente. El máximo para filas sucesivas con esa convención es el de la suma de los incrementos sobre una partición no decreciente. Para cualquier cadena se pueden escoger cortes antes de la primera marca de la fila siguiente y a partir de la última recogida en la anterior, por ausencia de simultaneidades. Esto también permite transitar por filas vacías.

Sea $f$ el conteo acumulado de un Poisson bilateral de tasa $b>1$ con $f(0)=0$, independiente de los relojes. Para una fila de proceso $P$ pongamos
$$
                  \widetilde f(t)=\sup_{s\le t}
                                     \{f(s)+P((s,t])\}.
$$
El máximo es finito y se alcanza, pues para $s\to-\infty$ la expresión tiende a $-\infty$ por las tasas y en todo compacto toma sólo finitos valores. El proceso $W=\widetilde f-f$ es estacionario por traslación de los incrementos. En una marca de $P$ aumenta uno y en una de $f$ disminuye uno salvo en cero, donde permanece en cero. Esto se sigue también de la fórmula para el supremo al incorporar el nuevo tiempo. La distribución estacionaria es
$$
                 \Pr(W(t)=j)=(1-b^{-1})b^{-j},\qquad j\ge0 ,
$$
por balance entre pares de estados consecutivos. Las marcas de aumento de $\widetilde f$ son las de $P$ y las de $f$ que encuentran cero.

Veamos que los incrementos de $\widetilde f$ son los de otro Poisson de tasa $b$ y que su historia de incrementos hasta $t$ es independiente de $W(t)$. En un intervalo determinista finito que termina en $t$ observamos las épocas del proceso superpuesto de tasa $1+b$. En esas épocas la cadena parte de la distribución estacionaria y tiene transiciones hacia arriba con probabilidad $1/(1+b)$ y hacia abajo con probabilidad $b/(1+b)$, incluida una transición de cero a cero para el segundo tipo. La ley inicial es independiente de las épocas y de sus etiquetas, por la construcción desde el pasado. La matriz es reversible con la distribución anterior, así que, fijadas las épocas, la cadena invertida parte de la misma distribución y usa la misma matriz. Las marcas de $\widetilde f$ son precisamente las transiciones hacia abajo o de cero a cero en la lectura invertida. Su probabilidad condicional a cada paso de esa lectura es siempre $b/(1+b)$ con independencia del estado, por lo que son etiquetas independientes, también del estado final original. La selección de épocas es un Poisson de tasa $b$ independiente de $W(t)$. Agotando los intervalos se obtiene el resultado para todo el pasado.

Iteramos la operación en $m$ filas independientes, con $f_0=f$ y $f_i=\widetilde{f_{i-1}}$ para la fila $i$. Los desplazamientos verticales de los conteos son irrelevantes para cada diferencia $W_i=f_i-f_{i-1}$. Para cada $t$, los $W_i(t)$ son independientes y de la ley geométrica anterior. En efecto por inducción los desplazamientos de las filas ya usadas son independientes de la historia de incrementos de su salida hasta $t$. El nuevo par formado por la diferencia y la historia de la salida se obtiene de esa historia de entrada y de la fila independiente. La propiedad recién demostrada da la nueva independencia. Así
$$
             f_m(m\lambda)=f(m\lambda)+\sum_{i=1}^m W_i(m\lambda),
      \qquad \frac{f_m(m\lambda)}m\longrightarrow
             A(b)=b\lambda+\frac{1}{b-1}\quad\text{en }L^2.     \tag{3}
$$
Basta la desigualdad triangular para los dos errores, sin independencia entre $f(m\lambda)$ y la suma.

Por composición,
$$
         f_m(t)=\sup_{s\le t}\{ f(s)+L_m((s,t])\}.
$$
La expresión tiende a $-\infty$ en el extremo izquierdo también directamente. Para $m$ fijo, en cada fila hasta $t$ la máxima diferencia de su conteo acumulado respecto de la deriva uno en un intervalo de longitud $R$ hacia atrás es $o(R)$ casi seguramente, por la ley fuerte. Toda partición paga a lo sumo dos de esos errores por fila. Esto justifica elegir un punto de salida $s$ del conteo inicial en la fórmula, y se puede tomar un maximizador entre un conjunto numerable de candidatos por la constancia entre marcas.

Tomemos $b=b(\lambda)$, que minimiza $A$ y da $A(b)=a(\lambda)$. Todo maximizador $s$ en $t=m\lambda$ satisface $|s|\le\eta m$ con probabilidad tendiente a uno para cada $\eta>0$. Para verlo, acoplemos también las dos tasas $b\pm h>1$ por superposición de incrementos independientes de tasa $h$, con los mismos relojes de las filas, y normalicemos los tres conteos a cero en el origen. Si $s\ge\eta m$, el valor para $b+h$ supera al de $b$ en al menos el conteo añadido en $(0,\eta m]$. Si $s\le-\eta m$, el de $b-h$ lo supera en al menos el conteo retirado en $(-\eta m,0]$, por el signo de los tiempos negativos. Por (3) las diferencias divididas por $m$ convergen a $A(b\pm h)-A(b)=O_\lambda(h^2)$. Los dos conteos de prueba divididos por $m$ convergen a $h\eta$. Se elige $h$ suficientemente chico después de $\eta$, lo que excluye simultáneamente ambas posibilidades.

En el acierto, con $0<\eta<\lambda$,
$$
  0\le f_m(m\lambda)-L_m((0,m\lambda])
              \le f(\eta m)+L_m((-\eta m,0]).
$$
La primera desigualdad usa la opción $s=0$ y la segunda corta cualquier cadena en tiempo cero. Por (3) aplicada con duración $\eta m$ y su propia tasa óptima, la esperanza del último libre es a lo sumo $m a(\eta)$. En el fallo se usa la cota en $L^2$ de (3) y no negatividad del libre para que el costo dividido por $m$ tienda a cero. El límite superior del costo medio por fila es así a lo sumo $b\eta+a(\eta)$, que tiende a cero. Se obtiene (2).
## 3. Aplicación de la inducción al libre

Damos las verificaciones para usar [55] con $L_d$ en lugar de $K_d^f$. Sólo cambia la ley real. En particular no se cambia la ley browniana en las primeras dos partes del manuscrito. La conclusión es [55, §1] con coeficientes propios $A_d^L,B_d^L$ y las mismas cotas en sus parámetros.

* En [44, §2] se permite la cadena vacía en cada fila y se obtiene siempre un valor no negativo. En una fila se usa la cuenta en $[s,t]$, también cuando $s=t$. Una secuencia de tiempos de corte no decrecientes da el peso por suma de esas cuentas. Si hay una marca en un corte, pertenece a una sola fila. Una cadena se puede cortar en cada franja de filas vacías intermedias en cualquier tiempo entre sus marcas sucesivas. Esto prueba la composición con las dos puntas cerradas, la semicontinuidad superior y la fidelidad del piso negativo, ahora automática. Se conservan las leyes por traslación y la independencia de filas disjuntas.
* En [44, §§3–6] la cota (4) es para este mismo libre y (4a) se reemplaza por diferencia nula. Las cotas superiores (6a), (8) ya mayoran el libre en toda duración por la prueba por piezas. Las inferiores (6b), (9) siguen por dominación de visitas completas. El control de cortes de la base se aplica a todo prefijo usando la suma de los pesos de un óptimo y la tangente común en los dos trozos. Se mantienen los acoplamientos de tubos por copia de relojes. La comparación fuerte inicial conserva por tanto los cuatro ensayos.
* En [45] los pasos para las colas usan el conteo total, la prueba básica en piezas menores, las estimaciones gruesas y la composición, incluida la interpolación de una pareja arbitraria de puntas mediante las bandas de enlace. No hay costo de inviabilidad. En [46, §2] todo mínimo y máximo coordenado de dos secuencias de cortes sigue siendo viable y se conserva la suma, por la diferencia de los conteos en los dos lados de cada intervalo. La optimización es compacta y la restricción de una trayectoria óptima es óptima para sus dos puntas. Esto da las mismas comparaciones de orden. Los demás pasos de [46] usan esas propiedades, las colas y las estimaciones de la base, incluso cuando una hilera no aporta ninguna marca. La copia en un tubo incluye los intervalos horizontales enteros de las trayectorias testigo.
* En [47]–[48] se conservan la elección de cortes comunes y la concatenación. Retirar el piso es la identidad. En [49]–[54] los usos de la ley real en el paso de altura son por los ensayos a alturas menores, el producto de piezas independientes, las estimaciones de [44]–[48], la geometría de tubos y la identidad de medias crudas en cartas de [43]. Esta última usa que la misma caja de puntas deterministas define el mismo valor antes de restar el centro. La compacidad de [28] se aplica a las mismas franjas brownianas. Para la ley real insertada en [41, §1] y [42, §5] se usan los ensayos a las alturas menores del libre de Poisson. En [52] se acopla la salida de cada flanco largo real para el perfil fijado por [47, (2)]. En [53] se recalibran las leyes de celda del libre a partir de las dos ecuaciones de [36, §6]. La invariancia por traslación diagonal y la integrabilidad se mantienen, y la proximidad de las listas finitas se obtiene de (B) en las alturas menores y del límite de la referencia. Los cuatro ensayos se conservan con cambio de constantes por [39, (8)] y los flancos brownianos de la inserción son independientes de la pieza. En particular la división de [50] es en filas, no exige una marca efectiva en el punto de corte y funciona también en subintervalos de peso cero. Se obtiene la misma inducción de [55, §§2–3] y se puede usar su §4 sin cambio de piso.

Para pasar a [60, (1)] reemplazamos la forma por $a$ usando (2). En efecto [57, §§2–3] se aplica con las mismas cotas para duraciones arbitrarias y cortes enteros. La estimación del máximo sobre orígenes ordenados no usa visitas efectivas en las filas. Da [57, (7)] para $a$ por (2). Para la cota inferior a altura $q$ en [57, §4] basta
$$
                       q a(\lambda)\ge\mathbb E L_q(0,q\lambda)
                                 \ge q A_q^L(\lambda)-C s_q ,
$$
por (3) de esta nota y la estimación en un punto de [55]. La primera desigualdad también resulta de concatenar en cortes proporcionales y usar (2). El paso por alturas de [57, (8)] y las dos diferencias a desplazamiento uno de [60, §1] dan
$$
     d|a(\lambda)-A_d^L(\lambda)|
        +w_d|b(\lambda)-B_d^L(\lambda)|\le C s_d\widetilde e_d    \tag{4}
$$
en sus dominios. La fuerza de la cota para el segundo coeficiente aquí proviene de aplicar las dos diferencias primero a una altura auxiliar $q$ mayor, igual que en [60].
## 4. Dos medias en una misma altura

Tomemos en la comparación el parámetro de crecimiento igual a $\lambda$ y un grado fijo suficientemente grande según $\nu,\gamma$, para tener $d\le\lambda^N$ y $\widetilde e_d\le C\ell^{-\gamma}$ como en [66, §3]. Si $d\ge\lceil\lambda^{1/50}\rceil$, [55, (1)] en las puntas $(0,z)$ con $z=0,1$, tras (4), da
$$
 \left|\mathbb E L_d(0,d\lambda+w_dz)
       -\mathbb E P_d^{\rm raw}(0,d\lambda+w_dz)\right|
                                     \le C s_d\ell^{-\gamma}.    \tag{5}
$$
Aquí $P_d^{\rm raw}$ es la referencia con deriva uno de [43, §1]. Por [55, (1)] en las visitas y [60, (1)] la diferencia análoga con $K_d^0$ es
$$
                -d v(\lambda)-w_d z v'_*(\lambda)
                              +O(s_d\ell^{-\gamma}).              \tag{6}
$$
Las dos fórmulas siguen valiendo por debajo de esa altura por [44, (4)–(4a)] en las dos duraciones, y [60, (1)] con coeficientes iguales a los de la tangente browniana. Para las estimaciones de media se retiran los fallos por Cauchy–Schwarz como en [66, §§3 y 5]. Sustraer (6) de (5) y tomar las dos diferencias da (1). El cambio a OSBD con piso se hace en las dos medias por [61, §6], con costo $O(\log(2+\ell))$. Se usan aquí las dos cajas con sus propias duraciones, siempre comparables con $d\ell$.

## 5. Cota de fluctuación sin cambiar de relojes

Para $0<c<C<\infty$, $1\le d\le\ell^\nu$ y $c\ell\le\lambda\le C\ell$, se tiene en los mismos relojes para todo $p\ge1$ fijo
$$
 \left\|\sup_{S\le G\le F}\left|
      L_d(0,d\lambda)-\max(0,h_G(d\lambda,d))-d v(\lambda)
                          \right|\right\|_p\le C_p s_d .         \tag{7}
$$
La constante puede depender de $c,C,\nu$. En efecto para el libre se usa [55, §1, parte 3] con el cambio de (4) o el acoplamiento de la base. Para la altura con piso basta [66, (3)] en cada perfil extremo. Se suman los costos por desigualdad triangular. La estimación es puntual en el par de tiempos, uniforme en las pendientes y simultánea en los perfiles. El centrado en (7) se puede reemplazar por el defecto medio de (1).

En (7) la unidad de error es la de las fluctuaciones. Por (1) la diferencia de **medias** después de centrar es más pequeña que esa unidad por una potencia de $\ell$. Pasar de esta última cancelación a una diferencia de variables $o_{\mathbb P}(s_d)$ para los relojes comunes no se deduce de la comparación de leyes.
