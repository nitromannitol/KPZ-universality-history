# La forma física de OSBD cerca del eje

**Costo de las visitas, pendiente y tres correcciones al centro**

**Manuscrito de investigación · Tomo II · 13 de diciembre de 2026**

## Resumen

En la deposición balística unilateral cada avance de columna requiere una marca. Si se permiten omisiones la forma por fila es $\lambda+2\sqrt\lambda$, donde $\lambda$ es la duración por fila. Para la forma física $g$ probamos, para todo $\epsilon>0$,
$$
  \lambda+2\sqrt\lambda-g(\lambda)
       =\frac{\kappa}{\lambda}-\frac{b_P}{\lambda^{3/2}}
                 +\frac{c_{\rm fis}}{\lambda^2}
                       +O_\epsilon(\lambda^{-21/10+\epsilon}).
$$
Calculamos $\kappa$ y $b_P$. El tercer coeficiente se expresa mediante dos palabras de cuatro letras y satisface $c_{\rm fis}>0.7785$. La interacción entre las visitas a filas vecinas es la única que puede contribuir a este orden.

Para $k=t^{a+o(1)}$ las tres correcciones bastan para la ley puntual Tracy–Widom GUE y la convergencia localmente uniforme del campo al directed landscape si $0<a<39/49$ es fijo. Con sólo las dos primeras el umbral es exactamente $15/19$ y se determina el desplazamiento crítico. La forma completa del primer tomo da los dos límites para todo $0<a<1$ fijo. Para el campo libre y el físico en los mismos relojes obtenemos un paisaje común hasta $a<6/7$.

## Modelo y teoremas

Consideramos relojes de Poisson independientes de tasa uno sobre la recta, uno por columna entera. En cada marca de la columna $i$ se actualiza $h_i\leftarrow1+\max(h_i,h_{i-1})$. Al reiniciar un intervalo de columnas se pone la altura exterior izquierda a $-\infty$. Se admite cualquier perfil inicial $G$ entre la semilla $S=(0,-\infty,\ldots)$ y el plano $F=(0,0,\ldots)$. Usamos las dos columnas extremas y tiempos en $[u,v)$. La altura final en la columna derecha se denota por $B^{G,{\rm raw}}$ y para las columnas de $1$ a $k$ entre $0$ y $t$, por $h_G(t,k)$.

Sea $K_h^0(0,V)$ el número máximo de marcas en una cadena de tiempos estrictamente crecientes y columnas no decrecientes que visita las $h$ columnas al menos una vez cada una. Se usa cero en inviabilidad. Para $\lambda>1$, [56, (1)–(2)] define
$$
 g(\lambda)=\lim_{h\to\infty}h^{-1}\mathbb E K_h^0(0,h\lambda),
                   \qquad b_\lambda\in\partial^+g(\lambda).
$$
La última elección es cualquier pendiente determinista de apoyo superior de la función cóncava $g$. El libre $L_h$ usa las mismas marcas sin imponer visitas. Definimos
$$
 \begin{split}
 a_0(\lambda)&=\lambda+2\sqrt\lambda,\quad v(\lambda)=a_0(\lambda)-g(\lambda),
                         \quad s_*=\frac{9\sqrt3}{4\pi}-\frac23,\\
 \kappa&=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},
 \qquad b_P=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right),\\
 v_2(\lambda)&=\kappa/\lambda-b_P/\lambda^{3/2}.
 \end{split}
$$

**Teorema A. La forma y la pendiente.** Existe una constante $c_{\rm fis}>0.7785$ tal que, para $v_3(\lambda)=v_2(\lambda)+c_{\rm fis}\lambda^{-2}$ y todo $\epsilon>0$, cuando $\lambda\to\infty$,
$$
 \begin{split}
 v(\lambda)&=v_3(\lambda)+O_\epsilon(\lambda^{-21/10+\epsilon}),\\
 b_\lambda&=1+\lambda^{-1/2}+\kappa\lambda^{-2}
                              +O_\epsilon(\lambda^{-5/2+\epsilon}).
 \end{split}                                                        \tag{A}
$$
La constante es $c_{\rm ind}-J_*$ de [143, §1] y [147, (1)]. La primera línea se obtiene en [148] con el resto mejorado de [161, (1)]. La cota del coeficiente se prueba en [163, (1)] con [149] y [162]. Ambas partes de la interacción tienen media límite estrictamente positiva y su diferencia cumple $J_*<-0.0435$. La segunda es uniforme en las pendientes de apoyo y sigue de [115, (2)]. Esta última prueba controla la variación de la forma en intervalos cortos. Derivar formalmente el resto de la primera línea no daría la estimación.

**Teorema B. Centrado explícito.** Sean $k\to\infty$ entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ con $\nu<39/10$ fijo. Entonces
$$
         \frac{h_G(t,k)-k(a_0(\ell)-v_3(\ell))}
                    {\sqrt t\, k^{-1/6}}\ \Longrightarrow\
                                           {\rm TW}_{\rm GUE}.     \tag{B}
$$
Para el campo sean $K,\ell\to\infty$, $T=K\ell$, $K\le\ell^\nu$ en el mismo rango. Para $z=(x,s;y,t)$ en $U=\{s<t\}$ usamos
$$
 \begin{split}
 \sigma&\sim\sqrt\ell K^{1/3},\qquad \tau\sim 2\ell K^{2/3},\\
 \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
 \chi_3(z)&=K(a_0(\ell)-v_3(\ell))(t-s)
                         +(1+\ell^{-1/2})\tau(y-x).
 \end{split}
$$
Existe un acoplamiento con un directed landscape $\mathcal L$ en el que para todo compacto $\mathcal C\subset U$
$$
 \sup_{z\in\mathcal C}\sup_{S\le G\le F}
 \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_3(z)}{\sigma}
                                  -\mathcal L(z)\right|
                   \xrightarrow{\mathbb P}0.                       \tag{C}
$$
Los valores no finitos se cuentan como error infinito. Las escalas son deterministas. Se admiten ambos redondeos de [59, §2] y la selección medible de perfiles puede consultar los relojes. Para las interpolaciones multilineales en mallas deterministas de paso tendiente a cero, con cero en vértices inválidos o no finitos, se obtiene convergencia en ley en $C(U)$ para la topología uniforme sobre compactos. Véase [161, §§2–3], que da también la cota puntual de Kolmogorov y una tasa en dominios crecientes para las escalas de [87, §1].

**Teorema C. Comparación en los relojes originales.** Sean $K,\ell\to\infty$, $T=K\ell$ y $K\le\ell^\nu$ para algún $1\le\nu<6$ fijo. Con las coordenadas de B se acoplan conjuntamente el campo de OSBD y el libre de las mismas marcas con un mismo $\mathcal L$, con tasa de potencia en [116, (3)]. Los centros son respectivamente
$$
   K g(\ell)(t-s)+b_\ell\tau(y-x),\qquad
   K a_0(\ell)(t-s)+(1+\ell^{-1/2})\tau(y-x).
$$
Para la tasa se usan las escalas y las perturbaciones precisas de [87, §1]. La convergencia localmente uniforme con los equivalentes de (C) es [116, §2].

## Tabla de alcances

La primera columna especifica la altura por fila que entra en el centro, junto con la pendiente en las variaciones de tiempo si ésta difiere de $\beta=1+\ell^{-1/2}$. El exponente es el de $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$.

| Centro | Alcance para $a>0$ fijo | Prueba |
|---|---|---|
| $a_0(\ell)$ | Una altura y campo para $a<9/13$. Desplazamiento negativo en la ventana crítica | [104, §§2–3] |
| $a_0(\ell)-\kappa/\ell$ | Una altura y campo para $a<3/4$. Desplazamiento positivo en la ventana crítica | [114, §3] |
| $a_0(\ell)-v_2(\ell)$ | Una altura y campo para $a<15/19$. Desplazamiento negativo en la ventana crítica | [137, §3], [150] |
| $a_0(\ell)-v_3(\ell)$ | Una altura y campo para $a<39/49$ | [161, §§2–3] |
| $g(\ell)$ | Campo con la pendiente libre para $a<9/11$. Corrección espacial en la ventana crítica | [116, §3] |
| $g(\ell)$ y $b_\ell$ | Campo de OSBD y campo libre, un mismo paisaje en los mismos relojes para $a<6/7$ | [116, §2] |
| $g(\ell)$ y $b_\ell$ | OSBD para todo $a<1$, una altura y campo, con acoplamiento de leyes | [59], [87] |

En la comparación conjunta el libre se centra siempre por $a_0,\beta$. Con los primeros tres centros de la tabla los respectivos cocientes críticos son
$$
    K^{2/3}\ell^{-3/2},\qquad K^{2/3}\ell^{-2},\qquad
                                          K^{2/3}\ell^{-5/2}.
$$
Si el cociente pertinente converge a $r<\infty$, se suma al paisaje $-\kappa r(t-s)$, $b_P r(t-s)$ o $-c_{\rm fis}r(t-s)$, respectivamente. En un punto se usa $k$ por $K$ y se omite el factor $t-s$. Para el centro $a_0-v_2$ se obtiene el límite sin desplazamiento si y sólo si $K=o(T^{15/19})$, o $k=o(t^{15/19})$ en un punto, dentro de las hipótesis polinómicas del primer tomo.

Con $g$ y la pendiente libre el cociente crítico para el campo es $K^{1/3}\ell^{-3/2}$ y se suma $2\kappa r(y-x)$ para límite $r<\infty$. El borde $39/49$ para el centro de tres correcciones y el borde $6/7$ de la comparación conjunta son condiciones suficientes en los intervalos abiertos.

## Del costo local al ahorro colectivo

**1. Omitir una fila.** En una caja de $M$ filas y tiempo $M\lambda$ se elige la geodésica libre inferior con el último cruce en cada frontera. Es una elección coherente bajo restricción. Escribimos $D_J$ para la pérdida respecto del óptimo libre al exigir todas las visitas de un intervalo $J$, y $c_i$ para el costo de exigir sólo la fila $i$. Si la canónica no omite $i$, el costo correspondiente es cero. Puede también ser cero si otra cadena óptima usa $i$.

Al borrar la fila y reinsertarla en el último máximo privado se obtienen dos palabras de tres letras. Hay que evaluar el costo en los saltos del reloj de la fila. En [03] se calcula la ley de los puentes y en [04] se precisa qué relojes pueden leerse sin conocer el interior. Para pasar del costo al número de omisiones [05] marca una visita de la trayectoria óptima y estudia el avance desde esa marca. El parámetro del conteo es $p(\lambda)=(1+\sqrt\lambda)^{-2}$. El costo medio de la inserción entra por $\kappa_{\sqrt\lambda}$ de [03, (7)]. El producto $\kappa_{\sqrt\lambda}p(\lambda)$ difiere de $v_2(\lambda)$ a lo sumo en $O(\lambda^{-2})$.

**2. Las dos desigualdades.** La diferencia $\sum_{i\in J}c_i-D_J$ es el ahorro colectivo. Para controlar el ahorro positivo se separan los arcos de una cadena de visitas entre sus marcas comunes con la canónica. [01] cobra dos filas evitables conservando un casi empate en la imagen de un cambio de medida. [02] trata los arcos largos subdividiendo la caja con cortes compatibles. Para el signo opuesto, [06] construye injertos realizables simultáneamente. Las reglas locales de [02] y [10] exigen efectivamente la visita en la fila para la que se ensaya el costo.

**3. Cajas móviles.** Las desigualdades deterministas en los extremos pasan a supremos primero por tres brazos [07], con una contracción de potencia $1/8$ en el ancho relativo de las celdas. La concentración en ventanas polinómicas se obtiene después mediante recortes disjuntos. En particular las dos cotas para las visitas completas resultan en
$$
 |D_{\rm total}-M v_2(\lambda)|
       \le C_{\epsilon,A}\ell^\epsilon
                    (1+\sqrt{M/\ell}+M\ell^{-11/6})
$$
simultáneamente, con fallo $O_A(\ell^{-A})$. Aquí $\lambda\asymp\ell$. [114] compara la media en $M=\lfloor\ell^3\rfloor$ con la forma física mediante el primer tomo.

## De la duración a la pendiente

La comparación de visitas a la escala de fluctuaciones tiene una dificultad ya para $M\ge\ell^{7/2}$. El término $M\ell^{-11/6}$ puede ser tan grande como $\sqrt\ell M^{1/3}$. Para eliminarlo centramos primero por una media finita y seguimos sus variaciones con la pendiente. En estos capítulos denotamos $q_h=h/\ell$, $B_h=1+\sqrt{q_h}$ y $s_h=\sqrt\ell h^{1/3}$.

* [10] estima el costo de imponer los cruces de la canónica. [12] calcula una media de referencia de un puntaje tras reinsertar una banda. El cálculo da simultáneamente el costo de multiplicar por un test anterior y el de variar la pendiente. [13] usa los dos resultados para sumas de puntajes.
* [14] y [22] permiten separar de la canónica la cadena que satisface visitas a un lado del corte. Al pedir dos cortes se trabaja con los requisitos de visita de cada caja, también en las filas de la frontera. [18] y [20] conservan la duración canónica $V_J$ de $J$ en el centrado del conteo y del costo. [21] lleva ambas sumas a cajas móviles.
* [23] identifica la variación de la media en un bloque de altura $\ell^P$. [24] sube a toda altura $\ell^Y$ con $P<Y<2+2P/3$, hasta cualquier grado fijo menor que seis. Se puede usar el arranque de [15]–[16] o la entrada directa de [115, §2] con $P=8/3$.

En una altura elegida estrictamente por debajo de $\ell^6$ pero próxima a ella, la comparación del primer tomo identifica el centro auxiliar con $v$ con error $O_\epsilon(\ell^{-7/2+\epsilon})$ por fila. El control de la variación de la media auxiliar y la curvatura de [64] permiten usar incrementos de duración por fila de orden $\ell^{-1}$. Así se obtiene la pendiente del teorema A.

En [115, (6)] el error simultáneo al centrar el defecto por $h v(\lambda)$ se reduce a $C_{\epsilon,A}\ell^\epsilon\min(B_h,s_h)$ para cualquier grado fijo. Comparado con $s_h$, el cociente $B_h/s_h$ tiende a cero con holgura de potencia si $h\le\ell^\nu$ con $\nu<6$ fijo. [116] usa esa holgura para construir el acoplamiento del teorema C.

## Interacciones con signo

En una raíz viable para las visitas de $J$ usamos la diferencia siguiente, con la convención conjunta de cero de [117, §2] en inviabilidad. En una partición de $J$ en dos intervalos consecutivos $A,B$ la discrepancia entre la suma de los dos costos y el costo conjunto es
$$
     \delta(A,B)=D_A+D_B-D_{A\cup B}.
$$
Iterando se recupera el ahorro completo. [117] escribe la discrepancia mediante diferencias mixtas de dos filas manteniendo las visitas previas. En [127] esto permite controlar en valor absoluto las parejas que cruzan la frontera en una esquina pequeña. Para el resto se aprovecha el signo antes de separar los grupos en filas.

**Cambio de perfil.** En una frontera con filas libres entre los dos grupos se observa el cambio en la línea superior al imponer las visitas de la izquierda. [124] conserva exactamente un déficit truncado en toda la frontera al modificar esa línea lejos del segundo nivel de un sistema duplicado. [125] usa desplazamientos en una malla de paso $d^2$ y una suma por partes en los números de saltos. Los pesos centrados admiten momentos a la escala de la raíz del número de nodos. [126] los usa para comparar ambas optimizaciones. [119]–[123] dan una primera versión del método con una sola escala.

**El error de inversión.** La presencia de un nodo malo cerca de un cruce casi óptimo produce dos cadenas disjuntas en una banda de $m$ filas con la misma salida. Para déficit de orden $d$ el costo es de orden a lo sumo $(d/s_m)^4$ salvo logaritmos por [130]. Cuando un grupo tiene pocas filas, importa además que una visita de cada lado modifique efectivamente su perfil. [136] remuestrea una banda en cada lado, conservando primero un casi empate y luego una separación en una frontera. De esa manera se recuperan dos precios de omisión sin postular independencia entre las dos cadenas elegidas.

**Duración y cambio de caja.** [131]–[133] estiman la correlación del conteo de omisiones con un test de relojes anteriores. [134] conserva el término de duración hasta ensayarlo contra el peso de un nodo. Para volver de cajas de filas deterministas a la forma se paga cada incremento a su propia escala [135]. El balance de [137] da la media del ahorro, con signo, de orden a lo sumo $C_{\epsilon,\Gamma}\ell^\epsilon q_R\ell^{-5/6-\Gamma}$ para $0<\Gamma<1/6$, en un intervalo determinista de longitud diádica $R$ comparable con $\ell^{1+3\Gamma}$ bajo los márgenes especificados allí. La raíz se escoge después de $\Gamma$. Esta cota de media no estima la media del valor absoluto al mismo orden.

## Cómo aparece el tercer coeficiente

Al reducir la media del ahorro a escalas cada vez menores hay que conservar las visitas ya exigidas. Para ello [138] protege las bandas de omisión en una reoptimización y [139] mejora los momentos de los pesos cuando hay pocos nodos activos. Se llega en [140] a intervalos de $\ell^{1/20}$ filas. Para filas no consecutivas, si las llegadas son distintas, [141] reserva después de la primera un intervalo donde una cadena recoge todas las marcas de una fila y la otra ninguna. La cuenta de Poisson proporciona la media potencia necesaria. Una llegada común ya exige cuatro gradientes por lado. Telescopando en el orden de [142] quedan sólo dos vecinas sin exigencias previas.

El costo individual aporta a este orden $c_{\rm ind}$ por [143]. Los capítulos [144] y [145] cambian la altura de la raíz y sitúan dos filas frente a dos pares independientes de relojes ordenados a cada lado del último máximo privado. La transformada de [146] impone la supervivencia desplazada en cada prefijo y permite tomar las cuatro tasas iguales al pasar al límite. El orden del par exterior se conserva por un indicador separado. En [147] se calcula la contribución $J_*$ por un límite de medias de dos palabras independientes. Controlar el último retorno permite dar un error de potencia. El cálculo de [149] determina el signo de la diferencia $c_{\rm ind}-J_*$ por una cota unilateral, suficiente para la necesidad en [150].

Para reducir el resto de [148], el capítulo [151] conserva los relojes alejados a los dos lados en una misma desintegración. Eso permite usar en [152] una lista de celdas seleccionadas sin mirar el intervalo de las visitas ensayadas. El cálculo local de [153] compara las leyes en los incrementos de radio para aprovechar el precio de los retornos. Las dos mejoras se combinan en [154].

**Escalas colectivas y locales.** En [155] se sustrae la media verdadera del residuo por generación. El cambio de [156] se puede iterar a cada orden fijo usando una partición común para los nodos de un producto. Para la duración se usa el primer encuentro de las colas. [157] deduce la estimación de la forma con resto de orden $O_\epsilon(\ell^{-21/10+\epsilon})$ cuando se conserva explícitamente la media de la pareja. Para identificar esa media, [158] usa dos óptimos con un intervalo común de comparación y [159] conserva además un retorno tardío bajo ambas transformadas armónicas. Cerca del origen se integra la hora de la caída y se usa su unicidad. [160] obtiene así una tasa de raíz cuadrada con pérdida arbitraria para la media con signo de la pareja multiplicada por $\ell^2$ en una raíz determinista de altura entre $\ell^3$ y $\ell^P$, con grado fijo y pareja interior determinista. Se vuelve a OSBD en [161].

**Signo de la interacción.** [162] calcula por tablas y por una recurrencia el retorno que acota la parte positiva. [163] construye familias de palabras con las dos ganancias individuales altas y el valor de la visita conjunta bajo. Para estimar desde abajo sus masas se imponen dos condiciones de supervivencia después de un prefijo finito. La aritmética entera de ambos capítulos se reproduce con los programas `verificar_pareja.py` y `prefijos_pareja.py`. El resultado es que la contribución media de las filas vecinas aumenta el costo al orden del tercer coeficiente.

## Convenciones y dependencias

Los números de capítulo se conservan entre los dos tomos. [01]–[24] y [114]–[163] designan los resultados reunidos aquí, con algunas notas de programa o de aplicaciones preliminares omitidas. Las referencias numéricas de [28] a [113] remiten al primer tomo [Vol], cuyo índice conserva esos números. Los enlaces de estas últimas en el PDF llevan a la ficha de [Vol]. Las claves por letras designan las notas locales o las publicaciones de la bibliografía. Se usa [Cua] para evitar la colisión de la clave histórica de la nota sobre tres cuartos con un capítulo del primer tomo.

**Dependencias efectivas.** La prueba de [59] es anterior y no requiere la expansión de $g$. En este tomo el capítulo [113] del primero proporciona tanto las colas a toda duración $v\ge n$ para $n$ filas como las repulsiones de una punta y la tangente para todas las duraciones. La propiedad de Gibbs es la de la biyección de [69, §2] y de los puentes de [08, §4]. Para la dispersión simultánea (SP) se dispone también de [112, (2)]. La regularidad usada en las secantes de [07] se demuestra en el corredor ampliado en su §1. [01, §2] da la comparación de gradientes de [D, §9, (Par1)–(Par2)] mediante la ley estacionaria de [M, Lema 5.2]. La comparación para los pivotes se detalla en [05, §4]. La demostración del segundo término utiliza ambos signos de [06, (3)] para visitas completas. En las puntas seleccionadas el paso al campo físico siempre se hace por [59] o por la comparación gráfica de [115, §4].

**Notación local.** En los capítulos [01]–[24] se usa habitualmente $v$ para el centro de dos términos, denotado $v_2$ en el enunciado del teorema A. En [08] la letra $g$ con dos argumentos designa la forma libre en tiempo y número de filas. Para las cotas geométricas $w_h=s_h^2$ es una unidad de longitud, mientras que la normalización del paisaje lleva el factor dos explícito de (C). La letra $K$ en estimaciones de probabilidad, fuera de los enunciados de campo, admite potencias fijas de $\log(2+\ell)$. Un fallo de potencia arbitraria permite fijar primero el exponente y elegir después las constantes.

**Cortes.** Se distinguen los dos lados de cada salto. En las pruebas de cadenas se usan a menudo los intervalos $(u,v]$ por reflexión. Los dos órdenes se invierten juntos. La convención gráfica de los teoremas es $[u,v)$. En las esperanzas se usa un valor finito explícito para el costo en una caja inviable o se restringe el evento y se paga el complemento. Los resultados simultáneos se aplican en la ventana de relojes antes de elegir las cajas. Una estimación de media a puntas deterministas requiere un argumento de transferencia para esa elección.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I, diciembre de 2026. Los teoremas físicos están en los capítulos 56 a 60, los controles de medias en 64 a 75, el acoplamiento con tasa en 87 y las estimaciones discretas de Charlier en 113.

Las siguientes notas de trabajo están identificadas por su título en el mapa de fuentes de esta investigación. Los enunciados históricos de alcance se conservan como antecedentes. Las versiones de los lemas que intervienen en los teoremas se especifican en los capítulos correspondientes.

* **[Eje]** *Hacia el exponente 15/19*. Definiciones de los costos y descomposición en arcos.
* **[D]** *Después de tres cuartos*. Puentes de inserción, gradientes y retornos.
* **[Cua]** *Hasta el exponente tres cuartos*. Canónica y geometría de cajas.
* **[Geo]** *Filas omitidas por la geodésica canónica*. Conteo y fibras.
* **[Def]** *Dos cotas para el defecto*. Recortes en el borde de una caja.
* **[T]** *Tres caminos disjuntos*. Usamos la prueba de tres brazos del capítulo [07].
* **[R]** *Separación en el cruce maximizador*. Estimaciones de las primeras líneas.
* **[P]** *La ley de Palm de una fila omitida*. Se corrige la justificación del lema 6 en [04, §2].
* **[M]** *Near-axis fluctuations in one-sided ballistic deposition*. Modelo, reflexión y comparación estacionaria.

Las siguientes publicaciones se usan a través del primer tomo. Las versiones y la bibliografía completa de la comparación de leyes figuran allí.

* **[Joh]** Kurt Johansson. [*Discrete orthogonal polynomial ensembles and the Plancherel measure*](https://arxiv.org/pdf/math/9906120v3), versión 3. Véase [113, §2].
* **[DOV]** Duncan Dauvergne, Janosch Ortmann y Bálint Virág. [*The directed landscape*](https://arxiv.org/pdf/1812.00309v7), Acta Mathematica 229 (2022), 201–285. Normalización del paisaje y estimaciones de [87].
* **[TW]** Craig A. Tracy y Harold Widom. [*Airy Kernel and Painlevé II*](https://arxiv.org/pdf/solv-int/9901004v2), versión 2. Usamos la ley unipuntual en la convención de [59].
