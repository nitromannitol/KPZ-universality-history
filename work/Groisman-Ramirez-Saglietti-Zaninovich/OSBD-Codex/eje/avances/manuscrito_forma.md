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

## Índice de la demostración

### I. Cadenas libres y separación

- [07 · Tres brazos por repulsión conjunta a un tiempo](#capitulo-07)
- [08 · Geometría suficiente desde las colas escalares](#capitulo-08)
- [01 · Dos omisiones y el precio completo de la separación](#capitulo-01)

### II. Costos y conteos de omisiones

- [03 · El puente de inserción en todas las escalas](#capitulo-03)
- [04 · De la omisión al costo individual en cajas intermedias](#capitulo-04)
- [05 · Conteo interior por el perfil marcado](#capitulo-05)

### III. Ahorro colectivo y forma

- [02 · Amplificación por bloques y ahorro colectivo](#capitulo-02)
- [06 · Costo local realizable y comparación bilateral](#capitulo-06)
- [114 · Segundo término de la forma y umbral del centrado de un término](#capitulo-114)

### IV. Cortes y reinserción

- [10 · Precio de imponer cortes de la geodésica libre](#capitulo-10)
- [11 · Costos individuales con dos retardos](#capitulo-11)
- [12 · Reinserción de una banda y ley del entorno del cruce óptimo](#capitulo-12)
- [13 · Sumas simultáneas de puntajes locales sobre la canónica](#capitulo-13)
- [14 · Separación de un óptimo de visitas y precio del corte sin tope de escala](#capitulo-14)

### V. Centros de bloque y duración

- [15 · Un centro físico finito y agregación de costos completos](#capitulo-15)
- [16 · Dos etapas de comparación bilateral con un centro de bloque](#capitulo-16)
- [18 · Conteo de omisiones centrado por la duración canónica](#capitulo-18)
- [20 · Costo individual, pisos con peso y decorrelación en todas las escalas](#capitulo-20)
- [21 · Dos sumas canónicas con su duración efectiva](#capitulo-21)

### VI. Iteración afín y pendiente

- [22 · Visitas con sustracción de una función afín y separación de caminos](#capitulo-22)
- [23 · Jerarquía afín de costos completos](#capitulo-23)
- [24 · Iteración de la comparación bilateral hasta todo exponente de altura menor que seis](#capitulo-24)
- [115 · Arranque directo de la iteración afín y pendiente de apoyo física](#capitulo-115)
- [116 · Campos conjuntos hasta el exponente 6/7 y umbral de la pendiente libre](#capitulo-116)

### VII. Interacciones con signo

- [117 · Diferencias mixtas manteniendo las visitas previas](#capitulo-117)
- [119 · Anticoncentración conservando una testigo que no tiene por qué ser óptima](#capitulo-119)
- [120 · Aproximación local del cambio de una cara al imponer visitas](#capitulo-120)
- [121 · Suma por partes en el reparto de los saltos de una cara](#capitulo-121)
- [122 · Cancelación entre dos grupos de visitas separados por una franja libre](#capitulo-122)
- [123 · Transferencia de la diferencia de medias a la forma física](#capitulo-123)

### VIII. Inversión de RSK

- [124 · Invariancia del déficit al variar la primera línea de RSK](#capitulo-124)
- [125 · Desplazamientos en una malla y momentos del peso](#capitulo-125)
- [126 · Peso de la interacción con visitas en ambos extremos](#capitulo-126)
- [127 · Dos omisiones de óptimos con visitas previas](#capitulo-127)
- [128 · Cortes y costos interiores uniformes en la altura madre](#capitulo-128)
- [129 · Cancelación de medias y expansión con error de potencia 235/126](#capitulo-129)

### IX. Dos salidas y pesos

- [130 · Dos cadenas disjuntas con una salida común](#capitulo-130)
- [131 · Salidas próximas y marca de una omisión](#capitulo-131)
- [132 · Influencia de una fibra espacial en los relojes lejanos](#capitulo-132)
- [133 · Correlación del conteo con duración y relojes anteriores](#capitulo-133)
- [134 · Duración del sufijo en la correlación con el peso](#capitulo-134)

### X. Escala de cada incremento

- [135 · Transferencia a la escala de cada incremento](#capitulo-135)
- [136 · Precio de dos omisiones en el error de la malla](#capitulo-136)
- [137 · Dos correcciones explícitas hasta el exponente 15/19](#capitulo-137)
- [138 · Márgenes de altura para controlar errores menores que el término cuadrático](#capitulo-138)
- [139 · Momentos del peso cuando hay pocos nodos activos](#capitulo-139)
- [140 · Reducción del residuo de la forma a intervalos cortos](#capitulo-140)

### XI. Las filas vecinas

- [141 · Interacción de filas no consecutivas y tiempos de salto de las consecutivas](#capitulo-141)
- [142 · Reducción a las interacciones de dos filas vecinas sin otras visitas](#capitulo-142)
- [143 · Tercer término del costo individual](#capitulo-143)
- [144 · Cambiar la altura de la caja para dos vecinas](#capitulo-144)
- [145 · Una pareja de filas entre dos pares ordenados de Poisson](#capitulo-145)

### XII. El tercer coeficiente

- [146 · La función armónica de cuatro letras y el error de retorno](#capitulo-146)
- [147 · Existencia del coeficiente de interacción entre filas vecinas](#capitulo-147)
- [148 · Tercer coeficiente físico y campo con tres correcciones](#capitulo-148)
- [149 · El tercer coeficiente físico es estrictamente positivo](#capitulo-149)
- [150 · Umbral exacto con dos correcciones al centro libre](#capitulo-150)

### XIII. Selección de nodos y radios

- [151 · Correlación de los costos con relojes en ambos exteriores](#capitulo-151)
- [152 · Seleccionar los nodos de desplazamiento con los dos exteriores](#capitulo-152)
- [153 · Comparar las palabras de la pareja a una escala por vez](#capitulo-153)
- [154 · Tres correcciones hasta el exponente 23/29](#capitulo-154)

### XIV. Cambios sucesivos y llegadas

- [155 · Centrar el residuo colectivo en presencia de dos exteriores](#capitulo-155)
- [156 · Cambios sucesivos en una malla de nodos](#capitulo-156)
- [157 · Reducir la forma a una sola pareja con error de orden veintiún décimos](#capitulo-157)
- [158 · Dos llegadas en cuatro relojes con exterior arbitrario](#capitulo-158)
- [159 · Un retorno y dos llegadas bajo las leyes armónicas](#capitulo-159)
- [160 · Precisión de raíz cuadrada en la ley de una pareja](#capitulo-160)
- [161 · Tres correcciones al centro hasta el exponente 39/49](#capitulo-161)

### XV. Signo de la interacción

- [162 · Retorno de cuatro letras por tablas](#capitulo-162)
- [163 · Signo estricto de la interacción entre dos filas vecinas](#capitulo-163)

---

<a id="capitulo-07"></a>

## [07] Tres brazos por repulsión conjunta a un tiempo

Prueba para las ventanas de [02, §2], [06, §3] y [Cua, (TRm)]. Evita la convergencia a un paisaje de rango tres, la estimación de trapecios del límite, la amplificación por franjas y los determinantes de Airy a tiempos distintos. La entrada sobre las primeras tres líneas a un tiempo se obtiene de [113, (1)–(2)]. El argumento discreto de salidas se verifica en §2.

### 1. Ventanas y enunciado

En $n\ge\ell^c$ filas deterministas de la ventana polinómica de [02] se usan relojes independientes de Poisson de tasa uno. $c>0$ es fijo y $\lambda\asymp\ell$. Sean
$$
 S=\sqrt\lambda\,n^{1/3},\quad W=S^2,\quad \mu=1+1/\sqrt\lambda,\qquad
 \Lambda=\log(2+\ell^{2P+4}).
$$
$K$ en una cota permite potencias fijas de $\Lambda$ y constantes. La entrada está en un intervalo determinista $I$ de longitud $\le\delta W$, y las salidas en $J$ de longitud $\le\Lambda^{C_0} W$. Los centros difieren de $n\lambda$ en $\le\Lambda^{C_0} W$. Fijamos $C_0$. Basta $\delta\in[\Lambda^{-B},1]$ para cualquier $B$ fijo positivo. Escribimos $a=\sqrt\delta$. Sea $\mathcal B_3$ el suceso de existencia de tres cadenas disjuntas en marcas entre entradas de $I$ y salidas de $J$, de déficit total $\le C_0+10$ respecto de sus **propios** libres. Entonces, para cada $A>0$,
$$
 \Pr(\mathcal B_3)\le K\delta^{9/8}+O_A(\ell^{-A}),                  \tag{B3}
$$
donde **el exponente de $K$ no depende de $B$**. Se fija $B$ antes de tomar $\ell$ suficientemente grande. Se admiten ambos límites laterales. La prueba permite reemplazar la tolerancia constante por $K_0 a S$ con una potencia de logaritmo $K_0$ fijada de antemano. Sólo se necesita la tolerancia constante en el uso principal.

La regularidad que se usa en el corredor de tiempos $n\lambda+[-\Lambda^{C_0+2},\Lambda^{C_0+2}]W$ es, para las primeras tres líneas RSK de un origen común, con escalera estricta $X_i$ o sin ella,
$$
 |X_i(y)-X_i(x)-\mu(y-x)|\le K(1+\sqrt{y-x}),\qquad
        0\le y-x\le 2W.                                         \tag{MC3}
$$
La cota vale simultáneamente en todos los pares del corredor, incluidos límites laterales, a origen determinista y en uniones polinómicas, salvo fallo de potencia arbitraria. Si los dos extremos varían en el mismo rango de duraciones, aplicamos esta versión desde los orígenes enteros en ambas orientaciones. Por la identidad de Greene que sigue, las sumas de las primeras $d$ longitudes, $d=1,2,3$, son monótonas en ambos extremos al ampliar el intervalo. Reemplazar el origen por los dos enteros vecinos cuesta $K$ en los extremos redondeados, por el módulo de la orientación inversa, y redondear el otro extremo cuesta $K$ desde orígenes enteros. Restamos para las líneas individuales.

**Sumas de Greene y ley de puentes.** También se necesita la suma de las primeras $d$ longitudes para $d$ cadenas disjuntas en letras. En [69, §2] se enuncia la primera longitud. El máximo total de $d$ subsucesiones débilmente crecientes es invariante bajo $xzy\leftrightarrow zxy$ para $x\le y<z$. La única dificultad en el sentido directo es una cadena con $x,z$. Si $y$ está libre se cambia $z$ por $y$. Si pertenece a otra cadena se conservan los dos prefijos, se ponen $x,y$ en el primero y $z$ en el segundo y se intercambian sus sufijos. En el sentido inverso $z,x$ forzosamente están en cadenas distintas si se usan ambos. La inversión de palabra y alfabeto da $yxz\leftrightarrow yzx$ para $x<y\le z$. Por esos movimientos la palabra es equivalente a la lectura del tableau por filas desde abajo. Para insertar $x$ en la fila $A y B$, con $A\le x<y\le B$, se mueve $x$ hacia la izquierda a través de $B$ usando la segunda relación y luego $y$ a través de $A$ con la primera, obteniendo $y A x B$. Se repite en la fila precedente del texto leído. Si la letra se anexa no hay movimiento. En esa lectura cada cadena toma a lo sumo una entrada de cada columna, y las primeras $d$ filas realizan la suma de los mínimos entre $d$ y las alturas de las columnas. Esto justifica Greene en los usos de [07, §2], [08, §3] y [04, §3].

Dada la forma terminal, el registro es uniforme e independiente de los tiempos ordenados, que son estadísticos de orden de uniformes independientes. Con los mismos totales de cada línea, puentes de Poisson independientes producen una palabra uniforme de incrementos y esos tiempos ordenados. El orden estricto tras la escalera restringe las palabras exactamente a los registros. Fijar exterior, puntas y líneas inferiores deja por tanto el producto de las leyes de puentes en ventanas disjuntas, con su orden y sus pisos. El terminal está en los datos o queda fijado por las puntas. Esta deducción es para las líneas de forma, sin condicionar a información adicional de los relojes originales.

De la estabilidad de la positividad total bajo marginalización de [113, §6] se obtiene asociación por inducción. Condicionada a las otras coordenadas, la última es estocásticamente creciente en ellas por TP$_2$, comparando valores ordenados en el soporte de la marginal. Para dos funciones crecientes se usa primero covarianza unidimensional no negativa y luego la de las esperanzas condicionales crecientes en la marginal. Se pueden extender desde su soporte por máximos sobre puntos inferiores. En una malla temporal los puentes tienen factores de transición Poisson de diferencias, con puntas fijas e indicadores de orden. Añadir un piso creciente en las alturas disminuye la probabilidad de cualquier techo decreciente. Mallas anidadas densas dan la afirmación continua, pues hay finitos saltos, sin coincidencias casi seguramente, y se fijan los extremos. El cociente condicionado se toma para datos con probabilidad positiva de aceptación, como ocurre casi seguramente bajo la desintegración. También se aplica el argumento finito a los caminos de alturas no decrecientes de [05, (5)] con barreras fijas.

**Módulo de las secantes.**

Escribamos $Z_i$ para las longitudes con escalera y $S=\sqrt\lambda\,n^{1/3}$, $W=S^2$, $\mu=1+1/\sqrt\lambda$ y $F_j=\sum_{i\le j}Z_i$ para $j\le3$. De [113, (1)] sale [R, (MF1)] con centro $j g(t,n)+j(n-1)$ con $g(t,n)=t+2\sqrt{tn}$. Para un corredor de radio $R W$ centrado en $n\lambda$ se admite $R$ polilogarítmico arbitrario si $n\ge\ell^c$. Aun ampliado en $4W$ sigue dentro de tiempos comparables y
$$
 |g'(t,n)-\mu|\le C(1+R)/S.
$$

En un intervalo determinista se fijan el exterior de las $j$ líneas, puntas y piso. Antes de imponer el piso, dada la palabra de los $N$ saltos, el orden interno es una propiedad de la palabra y las alturas iniciales. Para dos listas independientes de $N$ uniformes **en orden de generación**, una por mitad, se usan los primeros $k$ y $N-k$, se ordena el conjunto y se asigna la palabra. Antes del piso $k$ es binomial $(N,1/2)$. Subir $k$ adelanta cada estadístico de orden o lo deja fijo. Toda línea tiene en cada instante al menos sus saltos anteriores porque se ha leído un prefijo más largo de la misma palabra. El piso trunca $k$ por abajo, de modo que aun en la ley condicionada la cuenta izquierda es $\ge N/2-C\sqrt{Nu}$ salvo probabilidad $Ce^{-cu}$ para $u\ge1$. El caso $N=0$ es determinista.

En un intervalo de longitud $a$ se duplica hacia la derecha para minorar su incremento y hacia la izquierda para mayorarlo. La diferencia unilateral entre la raíz del conteo de la mitad y $\sqrt{N/2}$ es $\le C\sqrt u$ en la dirección respectiva, por división por la suma de raíces. En raíces de secantes esto cuesta $C\sqrt{u/a}$. Se itera en los intervalos deterministas hasta longitud entre $W$ y $2W$, con suma geométrica. Si $a$ ya es comparable se usa la secante directa. Por las dos puntas y la derivada, la secante final difiere de $j\mu$ en $C(u+1+R)/S$. Para $u,R\le S$ es acotada y $j\mu\ge1$. Al volver a elevar al cuadrado se obtiene
$$
 |\Delta F_j-j\mu a|
 \le C\left(\sqrt{au}+u+\frac{a}{S}(u+1+R)\right)
$$
salvo probabilidad $C(1+\log_+(W/a))e^{-cu}$. No se condiciona la comparación de una duplicación a las buenas comparaciones de las restantes. Se unen sus fallos. El costo de la potencia de logaritmo se fija antes de elegir el ancho de malla. Esto comprueba la extensión de [R, (MF2)] al dominio usado.

* Para (MC3) se toma $u=C_A\Lambda$ y se unen los pares de extremos enteros del corredor ampliado, hasta separación $2W+2$. Las sumas son monótonas. Redondear al exterior e interior cuesta además $O(1)$ en el centro, con cero como cota inferior del incremento si el interior es vacío. Se resta para recuperar líneas, incluidos límites laterales. Como $a/S\le C\sqrt a$ en ese rango, el error es $K(1+\sqrt a)$. Esta potencia se fija antes de $B$ y del ancho de malla de [07].
* Para [08, (3)] la pendiente entre centros se usa como $\lambda$, con $R=O(1)$. En $l=C\Lambda^{-6/5}w_n$ se toman $a_j=l2^{-j}$ hasta $1/2<a_J\le1$ y $u_j=C_1(1+\log\Lambda+j)$. Son $O(\Lambda)$, menores que $S$. El fallo total en una ventana es a lo sumo
$$
 C\sum_{j\ge0}2^j(1+\log\Lambda+j)e^{-cC_1(1+\log\Lambda+j)}
 \le \Lambda^{-10}.
$$
Por rama, los tres errores suman respectivamente $O(\sqrt{l(1+\log\Lambda)})$, $O(\Lambda^2)$ y $O(l(1+\log\Lambda)/S)$. Se usa monotonía en el último resto. Como $l$ crece como potencia y $l/S\le C\sqrt l$, el costo es $\sqrt l\,(\log\Lambda)^{O(1)}$. Usar directamente la pérdida de (MC3) en esta parte no justificaría la separación.

### 2. Identidad discreta y reducción de las entradas

Denotamos aquí por $X_i$ las longitudes **sin** escalera de las filas del tableau hasta un tiempo dado, y por $G=X_1-X_2$, $H=X_2-X_3$ sus brechas. En una palabra de origen común y salidas $s\le t\le v$, el máximo $P_3$ de la suma de pesos de tres cadenas disjuntas en marcas es
$$
 P_3(s,t,v)=X_1(s)+X_1(t)+X_1(v)-
  \min_{\substack{s\le u\le t\le z\le v\\u\le w\le z}}
       \{G(u)+H(w)+G(z)\}.                                      \tag{R3}
$$
Se trabaja con tiempos entre letras, incluida la igualdad de salidas.

**Verificación de la identidad para tres salidas.** Tras un prefijo $s$ se insertan $N$ copias de una letra superior a todas las previas y posteriores, con $N$ mayor que la longitud original. Para $r\ge s$ sean $m_s(r)=\min_{[s,r]}G$, $b_s(r)=\min_{s\le w\le r}(H(w)+m_s(w))$. Las primeras tres longitudes después del bloque y hasta $r$ son
$$
 X_1(s)+N,\qquad X_1(r)-m_s(r),\qquad X_2(r)+m_s(r)-b_s(r).
$$
En efecto el subtableau original no cambia. La primera fila no agota las letras añadidas. En la segunda, cada aumento de $X_1$ trae una de ellas y cada aumento de $X_2$ retira una si queda. Su número es $G(r)-m_s(r)$ por reflexión. Las salidas acumuladas hacia la tercera son $X_2(r)-X_1(s)+m_s(r)$, donde cada aumento de $X_3$ atiende una si queda. La segunda reflexión da la tercera longitud.

Ahora insertar $2N$ copias de $B'$ después de $s$ y $N$ de $A'$ después de $t$, en ese orden si $s=t$, con $B'>A'$ mayores que todas las reales, $N$ mayor que el doble del largo original. La suma de las tres longitudes menos $3N$ es $P_3$ por Greene. En efecto a las dos cadenas que terminan antes se les pueden agregar los bloques. En un óptimo aumentado se usa cada bloque, ya que perder uno entero no se compensa con las letras reales. Ninguna cadena toma de ambos. Todas las copias se pueden asignar a una única cadena de cada bloque, manteniendo todas las letras reales. Éstas se detienen en o antes de la salida correspondiente. Esto da la otra desigualdad.
Sea $Y$ la forma con sólo el bloque $A'$. Aplicando dos veces el cálculo anterior, la pérdida a restar a la suma de los tres libres es $m_t(v)+b_s^Y(v)$. Antes de $A'$ el candidato a $b_s^Y(v)$ es $b_s(t)$. Dentro del bloque sólo aumenta la primera longitud. Pasado el bloque, el primer mínimo de $Y$ sigue siendo $m_s(t)$ y la brecha segunda es $G(r)-2m_t(r)+b_t(r)$. Para $t\le w\le v$ se tiene
$$
 m_t(v)+m_t(w)+\min_{w\le r\le v}(G(r)-2m_t(r))
             =\min_{w\le z\le v}G(z).
$$
Si el mínimo acumulado no baja, se cancela el término constante. Si baja, $G$ toca $m_t(w)$ antes de bajar porque sus pasos tienen tamaño a lo sumo uno. Entonces el mínimo interno es $-m_t(w)$ y ambos lados valen $m_t(v)$. Desarrollando $b_t(r)$ se obtiene el término de (R3) con $w\ge t$. El candidato $m_t(v)+b_s(t)$ cubre $w\le t$, y resulta (R3).

**Movimiento del origen.** Para $d=1,3$ y vectores ordenados de entradas $\mathbf x$ y salidas $\mathbf y$ llamamos $P_d(\mathbf x,\mathbf y)$ al máximo de peso total de $d$ cadenas disjuntas en marcas. Para $n$ grande $I$ precede a $J$. Se pueden ordenar las conexiones de cualquier familia preservando el peso total salvo $O_d(1)$ por las marcas de extremos. Retiradas esas marcas, se ordenan las etiquetas de fila activas $f_1\le\cdots\le f_l$ de caminos completados. Se reemplazan por
$$
 b_i=\min(n-l+i,\max_{j\le i}(f_j+i-j)).
$$
Las etiquetas resultantes son estrictamente crecientes y conservan la presencia de cada fila inicial. En efecto el máximo interior avanza de uno en uno o salta a $f_i$, y el tope rellena el sufijo afectado hasta $n$. Al agregar una nueva entrada por la izquierda el máximo de los caminos antiguos sólo puede subir y su tope no varía. Al retirar una salida por la derecha el máximo de los que quedan no varía y su tope sube. Las etiquetas son no decrecientes en el tiempo, el primero que entra ocupa el rango mayor y es el primero que sale. Las marcas se asignan cuando su fila está presente y los cambios se hacen en los huecos.

Sean $u_{i,k}$ los cortes al salir de la fila $k$ de la cadena $i$, con $i$ en orden de entrada. La separación se escribe $u_{i,k}\le u_{i+1,k-1}$ y el recorrido $u_{i,k-1}\le u_{i,k}$. Mínimos y máximos coordenados preservan estas desigualdades. Como el peso es suma de diferencias de cuentas, las dos tablas resultantes conservan el peso total en la convención de cortes semiabiertos. Recíprocamente las tablas separadas dan cadenas disjuntas. Así para $\mathbf x\le\mathbf x'$, $\mathbf y\le\mathbf y'$,
$$
 P_d(\mathbf x,\mathbf y')+P_d(\mathbf x',\mathbf y)
 \le P_d(\mathbf x,\mathbf y)+P_d(\mathbf x',\mathbf y')+O_d(1).
$$
Vale al centrar por $\mu\sum(y_i-x_i)$. Por esta desigualdad, al pasar de las entradas comunes en el borde izquierdo de $I$ a cualquier $\mathbf x$, la variación centrada queda encerrada entre las obtenidas tomando salidas todas en el extremo izquierdo o todas en el derecho de $J$, salvo $O_d(1)$. Invertir tiempo y filas en esas dos anclas convierte el cálculo en el de salidas dentro de una ventana de longitud $\delta W$ desde un origen común. Por (R3), para el mínimo triple sólo intervienen las oscilaciones de las brechas en esa ventana. Por (MC3) la variación centrada entera es $\le K a S$, también para $d=1$.

Se usan las variaciones escalares para las tres conexiones **originales**. El máximo triple con entradas y salidas ordenadas domina la suma de sus pesos salvo $O(1)$ por la construcción anterior. La suma de centros no cambia al ordenar. La variación para $d=3$ devuelve el máximo triple al origen común, sin comparar los tres libres individuales antes y después de ordenar. Por tanto (R3) en el origen común da como condición necesaria, con brechas estrictas ahora (se suma una unidad a cada una),
$$
 \exists\ u\le w\le z\text{ en }J:
             \qquad G(u),\, H(w),\, G(z)\le K a S .              \tag{T}
$$
No se utilizó la inclusión inválida de [T, §4] que falla en la palabra $2^N3^N1^N2^N1^N$.
### 3. Dos brechas a un tiempo por positividad total

En el corredor sea $p(g,h)$ la ley de las dos primeras brechas estrictas a tiempo fijo. Para $1\le d\le e\le c_1 S$,
$$
 \Pr(G\le d,H\le e)\le C(d/S)^3(e/S)^5.                          \tag{P3}
$$
Esto y las dos cotas cúbicas marginales son [113, (2)] con $J=3$. En efecto $\sqrt t\,n^{-1/6}\asymp S$ en el corredor, con $t\ge n$. La demostración por positividad total está en [113, §6].

### 4. Precio condicional de la primera brecha

Usamos un centro determinista $x$ de la malla y dos semiventanas de longitud $U$ con $U\asymp \rho^2 W/\Lambda^{C_2}$, $a^{1/4}/4\le\rho\le1$. Se elige $C_2$ grande fijo. Sea $L=K_1 a S$ el umbral de (T) ampliado por (MC3) al redondear en tiempo a una malla de paso $a^2 W$. Aquí $K_1$ es un polilogaritmo de exponente ya fijado. En esta sección podemos suponer que $a\le\Lambda^{-C_3}$ con $C_3$ suficientemente grande después de $C_2$. Para $a$ mayor (B3) es trivial aumentando $K$ con potencia fija. Así $1\ll L\ll\sqrt U$ y $U$ crece como potencia de $\ell$.

Se revelan las puntas y el exterior de las dos primeras líneas y las demás líneas completas. En las realizaciones que satisfacen (MC3) con $G(x)\le L$ y $H(x)\ge\rho S/2$, los datos revelados cumplen estas condiciones:
* Las dos alturas extremas en cada lado tienen distancia $g_0,g_1\le K\sqrt U$ y cada desplazamiento cruzado es comparable con $U$.
* El piso de la tercera línea se mantiene a distancia $\ge\rho S/4$ bajo la cuerda de la segunda en todo el intervalo.

Se sigue comparando con las rectas de pendiente $\mu$ desde $x$, pues el error en cada una es $\le K(1+\sqrt{2U})$, con la potencia de (MC3) anterior a $C_2$. Las condiciones de puntas y piso son exteriores y se mantienen al descartar la regularidad y la brecha $H(x)$ del suceso interior.

Condicionalmente, los dos puentes son de Poisson independientes dados sus incrementos, sometidos a orden mutuo estricto y a ese piso. La propiedad de Gibbs se sigue de RSK, o del núcleo de Karlin–McGregor con transformada de Doob de [M, §4] como en [R, §2]. La probabilidad de orden sin piso bajo los puentes libres es
$$
 1-\prod_{j=1}^{g_0}\frac{b+j}{b+g_1+j}
 \asymp \min(1,g_0g_1/U),                                       \tag{O}
$$
con $b$ la altura final inferior menos la inicial superior. Es reflexión al primer encuentro o el determinante de tamaño dos. Se usa $b\asymp U$ para estimar el producto. La probabilidad libre de cruzar el piso es de potencia arbitrariamente pequeña por concentración de los saltos uniformes en la cuerda, ya que $(\rho S)^2/U\gtrsim\Lambda^{C_2}$. En particular la probabilidad conjunta de aceptación es $\gtrsim\min(1,g_0g_1/U)$ al ser las brechas estrictas enteras positivas.

En el centro, bajo los puentes libres, la probabilidad de diferencia en $[1,L]$ es $\le C L/\sqrt U$ por la masa puntual binomial máxima. Salvo error exponencial en $U$, los desplazamientos cruzados de ambas mitades son comparables con $U$ por concentración binomial y las condiciones de puntas. Condicionados los valores centrales con esa diferencia, el orden en las dos mitades cuesta $\le C g_0 g_1 L^2/U^2$ por (O). Se ha quitado el piso sólo en el numerador. Dividiendo por la aceptación y usando $g_0g_1\le K U$ se obtiene
$$
 \Pr(G(x)\le L\mid\text{exterior admisible})\le K(a/\rho)^3.      \tag{C}
$$
Aquí la notación significa una cota para cada dato exterior que cumple las dos condiciones, casi seguramente. Para dos ventanas disjuntas con sus exteriores comunes, las leyes interiores son producto. Ninguna estimación de este apartado condiciona un puente a (MC3).
### 5. Suma de los ensayos en la malla

Redondeamos los tres tiempos de (T) por el mismo mapa creciente de paso $a^2 W$, ampliando $J$ una celda a cada lado. Hay a lo sumo $K a^{-2}$ posiciones. Se conservan las tres desigualdades con umbral $L$ por (MC3). Escribimos $x\le y\le z$ para los tres puntos y
$$
 d_*=\min(H(x),H(z))/S.
$$

* Si $d_*\le a^{1/4}$, en uno de los puntos de malla hay $G\le L$ y $H\le a^{1/4}S$. Por (P3) esto cuesta en total $\le K a^{-2}a^3(a^{1/4})^5=K a^{9/4}$.
* Si $a^{1/4}<d_*\le a^{1/8}$, tomamos intervalos diádicos $\rho\le d_*\le2\rho$ con $\rho\ge a^{1/4}/2$. En el extremo donde se realiza el mínimo se tienen $G\le L$, $H\le2\rho S$. En el otro se tiene $H\ge\rho S$. Ese otro extremo está a distancia al menos $3U$ del punto medio $y$, pues $H(y)\le L$ y (MC3) prohíbe variar $\rho S-L$ en $3U$. Por tanto su ventana no contiene el extremo mínimo. Condicionamos sólo alrededor de ese otro extremo, usamos (C) y cobramos (P3) en el mínimo. Se ha conservado el ensayo exterior del mínimo, y se puede olvidar $y$ por completo. El costo por escala, sumando **pares** de puntos y las dos orientaciones, es
$$
 K a^{-4}a^3\rho^5(a/\rho)^3
       = K a^2\rho^2\le K a^{9/4}.
$$
* Si $d_*>a^{1/8}$, tomamos $\rho=a^{1/8}$. Ambos extremos están a distancia al menos $3U$ de $y$ por el mismo argumento. Las dos ventanas son disjuntas y $H(y)$ se observa fuera. Aplicando dos veces (C) y la cota cúbica marginal en $y$, y sumando **ternas**, el precio es
$$
 K a^{-6}(a/\rho)^6 a^3=K a^{9/4}.
$$

Las constantes de regularidad, los umbrales y los radios de los puentes se fijan antes de la condición $a\le\Lambda^{-C_3}$. Al crecer $B$ los pasos de malla y las longitudes físicas de los puentes siguen creciendo como potencias para $\ell$ suficientemente grande. La suma en las escalas diádicas cuesta a lo sumo otra potencia fija de $\Lambda$ independiente de $B$, pues $|\log a|\le B\log\Lambda$ para $B$ fijo. Se ha descartado la regularidad antes de cada desintegración, pagando su fallo una sola vez en la caja. Esto prueba (B3).

En [02, §2] se aplica con $n$ la altura del borde recortado, otra potencia de $\ell$ como mínimo, y $C_0$ prefijado por la localización. El ancho de entrada es $\delta W$, la de salida $K W$. El costo de recursión después de cubrir las entradas de **un** borde es $\le K'\delta^{1/8}+O_A(\ell^{-A})$, suficiente al tomar $B$ grande. En el borde opuesto se invierten filas y tiempo y se permiten las marcas perdidas en extremos. En (TRm) y (OC) de [Cua] se usa el mismo razonamiento. No se reivindica aquí el exponente $b<3/2$ general de [T].

---

<a id="capitulo-08"></a>

## [08] Geometría suficiente desde las colas escalares

Esta nota precisa una cadena de prueba de los insumos geométricos de [01]–[06]. Se acotan los rangos a los efectivamente usados. Se sustituyen las rutas por pesos exponenciales de enlaces y por convergencia de campos de rango múltiple. Las referencias a [Cua] identifican los resultados sustituidos.

### 1. Escalas y cola a un punto

Como en [02, §1], las filas son relojes independientes de Poisson de tasa uno en una ventana polinómica en $\ell$, $D=\sqrt\ell$, $s_r=D r^{1/3}$, $w_r=s_r^2$, $\Lambda=\log(2+\ell^{2P+4})$. La pendiente temporal de referencia está en $[c\ell,C\ell]$ y se amplía el compacto por factores fijos cuando haga falta. Las expresiones $K$ permiten potencias fijas de $\Lambda$. En cada evento simultáneo el fallo se exige $\le C_A\ell^{-A}$ para $A$ arbitrario, permitiendo ajustar constantes. Se admite incluir los límites laterales en ambos tiempos de corte. El libre $L$ de $r$ filas de duración $v$ tiene forma $g(v,r)=v+2\sqrt{vr}$.

La cola exponencial en ambos sentidos de $(L-g)/(\sqrt v\,r^{-1/6})$ para todo $v\ge r$ es [113, (1)]. La fórmula de partículas y las repulsiones son [113, §§2 y 6]. Para (MC) a dos y tres líneas usamos [07, §1]. La ley condicional de puentes con pisos se precisa en §4.

### 2. Duración por la curvatura exacta

Para $\theta\asymp\ell$ sea
$$
 T_\theta(v,r)=(1+\theta^{-1/2})v+\sqrt\theta\,r,\qquad
 d=\sqrt v-\sqrt{\theta r}.
$$
La identidad $g=T_\theta-d^2/\sqrt\theta$ da simultáneamente, para $r\ge r_0$ fijo suficientemente grande y **toda** duración,
$$
 L\le T_\theta-\frac{d^2}{2\sqrt\theta}
       +C_A(\Lambda s_r+\Lambda^2 D r^{-1/3}).                   \tag{1}
$$
En efecto para $v\ge r$ se encierra por tiempos enteros y se usa la cola superior anterior. El error es $\le C_A(1+\Lambda\sqrt v\,r^{-1/6})$. Se sustituye $\sqrt v=\sqrt{\theta r}+d$ y se absorbe la parte en $|d|$ por la mitad del cuadrado y el último sumando. Para $v<r$ se encierra en una duración entre $r$ y $r+2$. Su cota $O_A(r+\Lambda r^{1/3})$ es menor que $\sqrt\theta\,r/2$ para $\ell$ grande. Para $1\le r<r_0$ se omite el cuadrado. Por Chernoff simultáneo por filas el exceso sobre cualquier duración $u$ es $\le C_A(\sqrt{u\Lambda}+\Lambda)$. Al restar $u/\sqrt\theta$ y sumar se obtiene $C_A\Lambda D$. Sólo se usaron uniones polinómicas antes de insertar $\theta$. Para alturas $r$ crecientes como potencia, (1) implica en particular [02, (G3)] para pendientes fuera de $[\theta/2,2\theta]$ por el cuadrado.

Para una cadena de déficit $b$ en $H$ filas y pendiente $\theta$, sea $v$ la duración de cualquier subfranja de $h\ge c_0\Lambda^{12}$ filas. Cuando $h\le H\le 2h$, la cola inferior simultánea por redondeo interior da peso $\ge T_\theta(H\theta,H)-C_A\Lambda s_H-b$. Se aplica (1) a la subfranja y sus dos complementos, con error agregado $\le C_A'\Lambda s_h$ por $h^{1/3}\gg\Lambda$. Luego
$$
 |d|\le C_A D h^{1/6}\sqrt{\Lambda+b/s_h},\qquad
 |v-h\theta|\le C_A w_h\sqrt{\Lambda+b/s_h}                       \tag{2}
$$
cuando $h^{-1/3}\sqrt{\Lambda+b/s_h}$ es suficientemente pequeño. En $H>2h$ se encaja el segmento en otros de alturas que se duplican, truncando al llegar a $H$. Cada uno hereda déficit $\le b$. De arriba hacia abajo se suman los errores relativos, dominados por las dos progresiones $\sqrt\Lambda\,r^{-1/3}$ y $\sqrt{b/D}\,r^{-1/2}$. Si $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$, se permanece en el compacto ampliado y vale (2) con constante mayor. Así se recuperan (Dur) y [02, (D)] en los tamaños usados. La variante con $\sqrt\Lambda$ para $b\le s_h$ permite la cuenta siguiente. Los $c_0$ fijos toman en cuenta las fracciones de una banda de tamaño polilogarítmico.
### 3. Separación (Sep) para alturas de potencia

En toda franja de altura $h\ge\ell^\gamma$, $\gamma>0$ fijo, de manera simultánea, dos cadenas disjuntas en marcas con déficit $\le s_h/\Lambda$ cada una, de las cuales la primera tiene pendiente comparable, pasan a distancia $\ge w_h/\Lambda^3$ en alguno de los cortes de una malla determinista con $O(\Lambda)$ cortes. Se puede multiplicar el umbral por cualquier constante fija. La malla incluye los dos extremos. Para pedir cortes internos se usa una subfranja central con la tolerancia reducida por una constante fija. Todas las aplicaciones de [01], [02], [04] tienen esta altura mínima y permiten las constantes de fracción. No se precisa (Sep) en alturas polilogarítmicas.

**Ventanas pequeñas.** Sea $r$ de orden al menos potencia y $\delta=\Lambda^{-6/5}$. Fijemos dos intervalos deterministas de longitudes $\le C\delta w_r$ con pendiente entre sus centros comparable. En esas filas, la probabilidad de dos cadenas disjuntas en marcas con los extremos respectivos en los intervalos y déficits $\le C\sqrt\delta\,s_r$ es
$$
 \le C'(\log\Lambda)^{C'}\delta^{3/2}.                             \tag{3}
$$
Usamos la prueba de [Cua, (Vent)] con $r$ de potencia y $\delta$ variable. La versión de dos cadenas de [07, §2] desde origen común y hasta $s\le t$ da
$$
 P_2(s,t)=X_1(s)+X_1(t)-\min_{[s,t]}(X_1-X_2)
$$
para longitudes sin escalera. Se obtiene con un único bloque artificial, restando su longitud de la suma de las dos primeras. La misma comparación cuadrangular e inversión traslada los extremos al par de centros. El error de cada libre escalar y del máximo doble, tras restar la tangente de la pendiente de los centros, es a lo sumo una constante por el módulo centrado de las dos líneas de las anclas sobre ventanas de longitud $C\delta w_r$, más $O(1)$. Se compara la suma de los dos libres **de los pares originales** y el máximo de pares disjuntos, y los centros se cancelan.

Para este módulo se necesitan sólo potencias de $\log\Lambda$. Damos el argumento de [R, (MF2)] en este caso. En una ventana determinista de longitud $l=C\delta w_r$, ensáyense los $2^j$ intervalos diádicos de longitud $l2^{-j}$ hasta longitud entre $1/2$ y uno. Use el parámetro de cola $C_1(\log\Lambda+j)$, con $C_1$ suficientemente grande. La suma de fallos es $\le \Lambda^{-10}$, pues por intervalo se paga a lo sumo
$C(1+\log(w_r/l)+j)\exp(-c C_1(\log\Lambda+j))$. Por (MF2) y resta, el incremento centrado en cada intervalo cuesta a lo sumo
$$
 C\left(\sqrt{l2^{-j}(\log\Lambda+j)}+(\log\Lambda+j)
        +l2^{-j}(\log\Lambda+j)/s_r\right).
$$
El corredor de la secante es de radio constante en $w_r$ porque la pendiente se adapta a los centros verdaderos de las ventanas. Una cadena de intervalos diádicos y el último resto por monotonía suman a lo sumo $C\sqrt l\,(\log\Lambda)^C+C\Lambda^2\le C'\sqrt l\,(\log\Lambda)^{C'}$. Se usaron sólo un número acotado de anclas. Así en el par de centros la primera brecha estricta es $\le C\sqrt\delta\,s_r(\log\Lambda)^C$ por Greene si existen las dos cadenas, salvo el fallo anterior. La repulsión cúbica da (3).

**Itinerarios.** Dividimos $h$ en $N=\lceil\Lambda\rceil$ tramos equilibrados de alturas $r_i\asymp r=h/N$. Sea $b=s_h/\Lambda$. Para cada tramo $b/s_{r_i}=O(\Lambda^{-2/3})=o(\sqrt\delta)$. Por (2) aplicado a la primera cadena, la duración del tramo es $r_i\lambda+O_A(\sqrt\Lambda w_r)$ si $\lambda$ es su pendiente global. Aproximamos $\lambda$ por una malla de paso $\ell r^{-1/3}$, agregando $O(w_r)$. En cada frontera se indica la celda de tiempo de longitud $\delta w_r$ de la primera cadena. Para celda previa y pendiente de malla fijas sólo hay $C_A\sqrt\Lambda/\delta$ opciones de celda siguiente. Si falla la separación, la segunda cadena cae en las celdas ampliadas una unidad a cada lado, pues $\delta w_r\asymp w_h\Lambda^{-6/5-2/3}\gg w_h/\Lambda^3$. Para cada itinerario candidato la pendiente de cada pareja de celdas es comparable. Cada restricción sigue teniendo su propio déficit $\le b$ por sustitución. Los ensayos (3) tienen filas disjuntas y son independientes al fijar el itinerario determinista, sin exigir (2) dentro de la probabilidad. Por franja, celda inicial y pendiente de malla, se obtiene la cota
$$
 \left(C_A\sqrt\Lambda\,(\log\Lambda)^{C'}\delta^{1/2}\right)^N
 =\left(C_A\Lambda^{-1/10}(\log\Lambda)^{C'}\right)^N.
$$
Es menor que cualquier potencia requerida, incluso sumando el número polinómico de opciones iniciales. Sólo se agrega el fallo común de (2). Esto evita la hipótesis (S1) de enlaces con momentos exponenciales. En las demás notas se puede usar esta malla en lugar de la de $O(\Lambda^2)$ cortes.
### 4. Gibbs, techos y anticoncentración

**Puentes.** Dado el terminal de forma, el tableau de registro estándar es uniforme, y los tiempos de salto de la forma completa, fijado su número, son estadísticos de orden de uniformes independientes. Se sigue directamente de la biyección RSK para la palabra de marcas de filas equiprobables, sin fijar las multiplicidades por letra. Las trayectorias de las longitudes RSK son por tanto puentes independientes de Poisson con orden débil entre líneas, o estricto para las partículas con escalera. En particular, dadas las puntas en varias ventanas, las líneas inferiores completas y el exterior de las líneas retenidas, la ley es el producto de puentes en esas ventanas con su orden y sus pisos. Aclárese que el terminal de forma se puede incluir al fijar el exterior. Esta afirmación tiene el mismo sentido bajo la inversión temporal y de filas. En [04, §3] se conserva información adicional sobre las filas originales y se usa allí una inversión más precisa.

Quitar un piso aumenta la probabilidad de un techo decreciente en las alturas físicas. Se puede probar en malla temporal, con incrementos Poisson, usando MTP$_2$ de la ley con orden. Cada factor de transición es una diferencia logcóncava y cada indicador de orden es MTP$_2$. La ley asociada condicionada al piso, suceso creciente, eleva las esperanzas crecientes. Se pasa a mallas densas anidadas con puntas fijas. Por finitud de saltos, y ausencia casi segura de saltos simultáneos, el orden y las restricciones internas se detectan en la unión de las mallas. Para los techos usados en [04, §2] y [05, §4] se preserva el orden del primer par, y la cara opuesta se refleja contra el techo sólo después de retirar pisos.

**Cociente de tres puentes.** Para recordar [R, (2)], sean tres puentes crecientes de longitud $U$, con comienzos $0,a,a+b$ y finales $y_1<y_2<y_3$, incrementos cruzados comparables con $U$. Si los dos inferiores están condicionados a orden estricto, la probabilidad de orden total es a lo sumo $C(D_0D_1/U)^2$ con $D_0=a+b$, $D_1=y_3-y_1$. Por reflexión al primer encuentro se divide el determinante triple por el del par y la transición del tercero. Sacando horizontales y factoriales comunes queda, con $f(y)=(y)_{\underline a}$, $g(y)=(y)_{\underline{a+b}}$, $\Delta_{ij}f=f(y_j)-f(y_i)$,
$$
 \frac{\Delta_{23}g-\Delta_{23}f\,\Delta_{12}g/\Delta_{12}f}{g(y_3)}.
$$
El cociente de diferencias unitarias $\nabla g/\nabla f=(a+b)(y-a+1)_{\underline b}/a$ es creciente. Estimando la diferencia de sus medias por $D_1$ veces su máxima diferencia unitaria, y multiplicando por $D_1\max\nabla f$, el numerador es a lo sumo $D_1^2 b(a+b)(y_3)_{\underline{a+b-2}}$. Esto da la cota. Si el par condicionado es el superior se invierten tiempo y signo. Añadir una unidad al techo para pasar de desigualdad débil a estricta cuesta una constante en los diámetros usados.

**Anticoncentración en un corte.** Dada una caja determinista de pendiente comparable, consideramos un corte fijo $f$ con al menos $c h$ filas a cada lado, $h\ge\ell^\gamma$. Sea $b\ge0$ con $(b+1)/s_h\le\ell^{-\gamma'}$, $\gamma'>0$. Para una separación $\ge c_1 w_h/\Lambda^3$ en el corte,
$$
 \Pr\{\text{dos cadenas de déficit }\le b\text{ separadas}\}
                 \le K(b+1)/s_h+O_A(\ell^{-A}).
$$
Si una es la canónica y $W$ es un costo no negativo de su restricción y los relojes de una sola cara del corte, acotado por un polinomio, vale
$$
 \mathbb E[W\,{\bf1}_{\{\text{rival separada de déficit }\le b\}}]
       \le K(b+1)\mathbb E W/s_h+O_A(\ell^{-A}).                   \tag{4}
$$
Son los usos de [Cua, (AC1)] en [01]–[06]. En la primera cota se elige cualquier portadora y en la segunda se elige la canónica. La cara cobrada se conserva. En la versión de peso uno se elige cualquiera para conservar.

En efecto en el corte el libre es $\sup(A+C)$ con las dos caras independientes. Para mover la otra cara se usan celdas de longitud $l=c_1w_h/(8\Lambda^3)$ con sus dos vecinas. Por (2) la posición de una portadora de déficit $\le b$ está en el corredor de ambos perfiles de radio $K w_r$ alrededor del tiempo característico respectivo en cada cara de $r$ filas. Las tres celdas caben. Por (MC3) en la primera línea de la cara a mover, el número $n$ de saltos en las vecinas es comparable con $l$ y la diferencia de cuentas de las vecinas es $\le K\sqrt l$. Si $l$ supera $w_r$ por un factor fijo, basta subdividir un número acotado de veces.

Se fijan las puntas del puente sobre las tres celdas, los saltos de la central (sus tiempos y cantidad, sin su altura de base), el exterior y el piso. En las vecinas se usan dos listas de $n$ tiempos independientes uniformes y un reparto $j,n-j$ binomial de parámetro $1/2$, con el indicador de piso en el peso. La ley se entiende en la orientación creciente de esa cara. Sólo se usa el prefijo de cada lista de la longitud asignada. Aumentar $j$ en $d$ eleva la curva exactamente en $d$ en la celda central y entre cero y $d$ en las otras dos. Conserva el piso. Los máximos en la central y fuera de las tres celdas debían distar a lo sumo $b$. Son respectivamente afín de pendiente uno y constante, dando $\le 2b+3$ índices posibles. Con los datos regulares hay $\gtrsim\sqrt l/K$ imágenes de peso comparable por índice, con incrementos enteros $d>b+1$, por el cociente de las masas binomiales en el rango $|j-n/2|\le K\sqrt l$. La potencia de $K$ en el número de imágenes se elige después de la del desequilibrio. En cada imagen todos los óptimos cruzan en las tres celdas. Para peso uno esto basta. En (4) se mantiene el cruce extremo de la canónica y su restricción en la cara fija. En efecto el máximo sube exactamente en $d$ y el conjunto de cruces óptimos se reduce conservando el último, con sus límites laterales. La restricción es la canónica hasta o desde ese punto. Así el costo se conoce sin reconstruir los relojes internos de la otra cara y se conserva en las imágenes. Se suma con multiplicidad inversa $\le2b+3$ y luego en las celdas usando solapamiento tres en la imagen. Las excepciones se descuentan sólo en la fuente con la cota de los pesos. Se obtiene (4). El mismo reparto y la misma regla de cortes justifican el mecanismo común de [01, §2] y [04, (R1)] con los cambios de escala allí detallados.
### 5. Dispersión de omisiones sin hipótesis sobre los bordes

Para la canónica inferior libre simultáneamente en todas las cajas de pendiente comparable y todos los intervalos $I$ de filas se tiene, para $\varepsilon>0$,
$$
 N_\pi(I)\le C_{A,\varepsilon}\ell^\varepsilon(1+|I|/\ell).          \tag{5}
$$
Damos los eslabones usados en [Cua, (SP)] comprobando el redondeo de los anchos.

**Una fila a extremos fijos.** Para cualquier caja de $H\ge\ell^\gamma$ filas, $\gamma>0$ fijo, y una fila $r$ a distancia $\ge\alpha H$ de los bordes, $\Pr(O_r)\le K/\ell$. Verificamos la estimación para este rango. Los hechos de [05] que se usan son las identidades de pivote por Mecke, la descripción de patrones y paredes de [05, §3, (5)] y las cotas de la fibra en $n_0=\lceil\Lambda^{12}\rceil$, **sin usar** (3), (6), (N) ni el cierre en media. En efecto, la posición del pivote en el corredor de radio $K w_H$ sigue de (2) y sus incrementos de [05, (10)] usan sólo $n_0\le H^{1/3}$, $H$ interior creciente como potencia y la comparación estacionaria a tiempo comparable con $H\ell$. En el centro de pendientes de [05, (10)] se conserva $D_\lambda=\sqrt\lambda$ para la pendiente verdadera, aunque en cotas multiplicativas se use $D=\sqrt\ell$. Las cuentas de dos ceros en [05, (11)–(12)] valen en esta sola escala. Con $p=(1+\sqrt\lambda)^{-2}$, para cada $h$ en el radio $n_0$ de $r$ el costo de $W_2$ en la fibra buena es $\le Cp^2$ por unidad de masa de pivote. Su masa integrada es la esperanza del número de marcas recogidas en $h$ con desplazamiento cero, $\le K\ell$ por (2) en un tramo de $n_0$ filas y la cota por fila en toda duración $K\ell$. En la mala, la estimación del último párrafo de [05, §4] cuesta $Kp^2/H$ por tiempo en el corredor de longitud $K\ell H^{2/3}$, al retirar el pivote. Sólo usa repulsión cúbica, entrelazamiento y pendientes en $n_0$ filas. Toda omisión de $r$ implica un salto de predecesor $h\in[r-n_0,r-1]$ y desplazamiento entre dos y $n_0$ por (2), salvo el fallo regular. Sumamos en $h$ y en esos desplazamientos usando $W_b\le W_2$ en la identidad de pivote. Esto da $K/\ell$ sin exigir $H>\ell$.

**Extremos en celdas.** También aquí se requiere $H\ge\ell^\gamma$ con $\gamma>0$ fijo, pudiendo disminuirlo tras los recortes. Para un subintervalo $J$ interior con márgenes de proporción fija, y dos celdas temporales de largo $\le C w_H$ con diferencia de centros $H\lambda+O_{\log}(w_H)$, vale
$$
 \Pr(\text{alguna canónica entre esas celdas omite una fila de }J)
       \le K|J|/\ell+O_A(\ell^{-A}).                              \tag{6}
$$
Es [Cua, (OC)] usando [07, (B3)]. La función del test es el indicador de alguna omisión en $J$. Basta la recursión de [02, §2] en su versión de puntaje canónico, con $h_0=\lfloor\alpha H/(8\lceil\Lambda\rceil)\rfloor$ filas en el borde a recortar y con $J$ fijo. Los márgenes quedan por encima de $\alpha H/2$. En caso de éxito el test pasa a una de las esquinas, por orden de las canónicas y herencia entre los encuentros. En fallo de un lado el test se conserva en la restricción restante, y los tres caminos sin encuentro del borde sólo leen filas de ese borde después de ampliar la salida a su ventana determinista por (2). En cada recorte se olvida el evento de duración antes de usar independencia. Como $h_0$ crece como potencia, el costo por [07] después de unir las celdas de un único extremo es $\le K\delta^{1/8}$ con $\delta=\Lambda^{-B}$ en la escala $w_{h_0}$. Los desplazamientos de los centros en los recortes y los radios de las cubiertas se acotan por $K w_H$ como en [02, §2] con potencia independiente de $B$. Se elige $B$ para contraer por $\Lambda^{-2}$ en cada paso, a lo sumo $\lceil\Lambda\rceil$ pasos, con costo de vértices polilogarítmico. La cota del párrafo anterior y la unión sobre $J$ valen en cada vértice, lo que da (6).

**Árbol de intervalos.** Para (5) basta $|I|\le\ell$ y podemos tomar $0<\varepsilon<1/2$. Sea $\delta_0=\varepsilon/10$. Cortamos en $\le C\ell^{4\delta_0}$ trozos de longitud $\le \ell^{1-4\delta_0}$. Si un nodo de largo $R$ supera $\ell^{3\delta_0}$ se divide en $b=\lceil\ell^{\delta_0}\rceil$ hijos equilibrados de largos $r_i$ distintos a lo sumo en uno. La profundidad es acotada en función de $\delta_0$. Los primeros y últimos cuatro hijos pueden estar ocupados (tener una omisión) sin prueba. Para los demás usamos la ampliación de $r_i$ filas a cada lado del hijo, contenida en el padre y separada de su entrada por $\gtrsim r_i$ filas, con $r_i\gtrsim\ell^{2\delta_0}$.

Redondeamos por defecto el tiempo de entrada al padre a un entero $u$ y la pendiente temporal de la caja a una malla de paso $\ell^{-P-2}$, tomando una ventana de grado $P$ ampliado si hace falta. Dadas estas elecciones, por (2) el tiempo de entrada en cada ampliación se localiza en una ventana determinista de radio $K w_R$, y su duración difiere de $3r_i$ veces la pendiente redondeada en $\le K w_{r_i}$. Para cada posible celda de entrada de ancho $w_{3r_i}$ hay $K$ celdas de salida, manteniendo el redondeo del **verdadero** tamaño de ese hijo. Así por (6) la existencia de tal canónica en la ampliación con una omisión en el hijo cuesta
$$
 K(R/r_i)^{2/3} r_i/\ell+O_A(\ell^{-A})
        \le K\ell^{-4\delta_0}.
$$
Es una condición necesaria por restricción, en el evento de (2). Para un padre, entero $u$ y pendiente de malla fijos, los ensayos correspondientes a una clase módulo cinco leen filas disjuntas, pues las diferencias de ancho son de a lo sumo una fila. Por unión sobre $L$ hijos de una clase, la probabilidad de $L$ éxitos es $\le\ell^{-2\delta_0 L}$ para $L$ fijo y $\ell$ grande. Se escoge $L$ suficientemente grande frente al número polinómico de elecciones y a la potencia de excepción requerida. Cada padre tiene a lo sumo $8+5L$ hijos ocupados en el evento resultante. La profundidad acotada deja $O_{A,\varepsilon}(1)$ hojas ocupadas por trozo, cada una de tamaño $\le\ell^{3\delta_0}$. Esto prueba (5) con exponente $7\delta_0<\varepsilon$, incluso cuando $I$ toca un borde. Para $|I|>\ell$ se concatena.

### 6. Dependencias y orden de uso

Se parte de RSK, las cotas de [113], la preservación de la positividad total en [113, §6] y la propiedad de Gibbs. [07] se prueba sin (5), sin la inducción de defectos y sin comparar con OSBD. Después §2 da duración y §3 da separación, §4 da la anticoncentración y el cociente usado para los tubos. [05, §§1–5] en el cálculo de los dos ceros sólo requiere estas cotas de duración, las pendientes estacionarias y la repulsión de una punta. En particular las cotas de $W_2$ a escala inicial son anteriores a la isometría en el orden lógico. Ahora §5 da (5). Esto completa los lemas de geometría usados en [01]–[06]. [D, (Par1)–(Par2)] para los ensayos de gradientes usa la ley estacionaria de [M, Lema 5.2] y Chernoff, con reinicio acoplado monótono, como se detalla en [01, §2]. No entra una estimación de las visitas simultáneas en ninguno de estos pasos.

---

<a id="capitulo-01"></a>

## [01] Dos omisiones y el precio completo de la separación

Estimaciones con separación y consecuencias para [Eje, (ChP), (UnP)] a partir de los insumos precisados abajo. La ley es la de los relojes de Poisson independientes de intensidad uno en una caja **determinista**. Los enunciados de esperanza son uniformes en los parámetros indicados. No son estimaciones condicionales dada la selección de la caja.

### 1. Notación y alcance

Sea $M\ge\ell^{1+c}$, $c>0$ fijo, de orden a lo sumo polinómico en $\ell$, y $t=M\lambda$, $\lambda\asymp\ell$. Sea $\Lambda=\log(2+Mt)$, $D=\sqrt\lambda$, $s_h=Dh^{1/3}$, $w_h=s_h^2$, $q_M=M/\lambda$, $m=\lceil\Lambda^{12}\rceil$. La notación $K$ permite cambiar la constante y la potencia fija de $\Lambda$. Las excepciones de probabilidad $O_A(\ell^{-A})$ para cada $A$ se absorben eligiendo $A$ antes de las uniones y usando los momentos polinómicos del total de marcas.

Los cortes se completan entre filas, con los dos límites laterales para $(x,y]$. La canónica $\pi$ es la de menor etiqueta y último cruce de [Cua, §3]. El déficit de una cadena de peso $W$ es $L-W$. Sea $b=\ell^\delta$, $0<\delta<1/10$. Una fila es evitable si alguna cadena de déficit $\le b$ la omite. Escribimos $V_{r,r'}$ para la evitabilidad de dos filas distintas, posiblemente por cadenas distintas. Para un corte determinista $f$ entre filas y $\ell^{1/8}/2\le h\le 2\ell$, sea $T_f(d)$ la existencia de dos cadenas de déficit $\le d$ que en $f$ pasan a distancia temporal $\ge w_h/\Lambda^3$. Exigimos márgenes de al menos $\ell$ filas para $r,r',f$ y distancia en filas de $f$ a cada una de $r,r'$ mayor que $100m$.

**Proposición 1.** Para todo $\eta>0$,

$$
\Pr(V_{r,r'})\le K b^{10}\ell^{-2},\qquad
\Pr(V_{r,r'}\cap T_f(b))
 \le C_\eta b^{11}\ell^{-2+\eta}/s_h.                 \tag{1}
$$

El primer enunciado no usa $f,h$. Se puede multiplicar el umbral de separación por una constante positiva fija. En la aplicación con $h$ comparable a $\ell$ se pueden imponer márgenes de $10\ell$. Para la separación $w_h/\Lambda^3$ definida arriba, la ganancia sobre la estimación de [Eje, (ParS)] es $h^{-1/3}$. Se obtiene conservando un casi empate después de la variación del número de marcas y cambiando luego sólo los relojes de las bandas de omisión.

Usamos como insumos (Dur), (Sep), (AC1) y (SP) de [08, §§2–5], [07, (MC3)] para el perfil libre, el remuestreo de [08, §4] y [D, (Par1), (Par2)]. A continuación se detallan las adaptaciones de [Eje, §§6,12]. [08, (4)] se necesita para el costo uno y, al final, con portadora canónica y costo en una de las caras. Los cambios entre $\ell$ y $\lambda$ sólo afectan constantes. En las longitudes polilogarítmicas se usa (Dur) con el parámetro $\lambda$.

### 2. Qué queda fijo al cambiar una tercera banda

Si $|r-r'|>4m$, tomamos dos bandas disjuntas de $2m+1$ filas, centradas en $r,r'$. En otro caso usamos una de $12m$ filas con ambas a distancia al menos $3m$ de sus extremos. Denotemos la unión por $B$ y su exterior por $\mathcal E$. Reordenamos $r<r'$. Se obtienen listas $\mathcal I_1,\mathcal I_2$, medibles en $\mathcal E$, de intervalos de longitud $\lambda\Lambda^{K_0}$ con las propiedades siguientes.

* Salvo excepción de potencia arbitraria, para **toda** cadena de déficit $\le2D$ su entrada en la primera banda y su salida de la última están en las respectivas listas.
* Si $Z_j$ son sus cardinalidades, $\mathbb E Z_j^p\le K_p$ para todo entero fijo $p$. Lo mismo vale para la entrada a una sola banda de $m$ filas con márgenes $\ge\ell/2$.
* Existe un suceso $\mathcal B$ de ensayos en $B$ con ventanas indicadas por las dos listas tal que
$$
\Pr(\mathcal B\mid\mathcal E)\le K Z_1 Z_2 b^{10}\ell^{-2}.       \tag{2}
$$
En un entorno regular con $V_{r,r'}$ se satisfacen los ensayos en cualesquiera celdas de las listas que cubran los cortes respectivos de los testigos. Si se añaden a lo sumo $D$ marcas fuera de $B$, los ensayos siguen siendo válidos en la nueva caja siempre que sus listas cubran esos cortes. Los umbrales de los gradientes se mantienen en $b,b+1$.

**Verificación de las listas.** Se reemplaza el libre en cada banda de $a$ filas y duración $v$ por $(1+1/D)v+aD$ con las restricciones deterministas de (Dur) en las bandas, el primer prefijo y el último sufijo. El tramo entre bandas, si existe, conserva su libre y no necesita restricción de duración. Las longitudes controladas en filas son $\gtrsim m$ y $2D\le s_{m/10}$ para $\ell$ grande. La sustitución cuesta $\le KD$ simultáneamente. Basta incluso la concentración de las cuentas de cada fila en intervalos de longitud $O(m\lambda)$, pues hay $O(m)$ filas y la cadena puede recoger todo el intervalo en una fila. La cota superior se obtiene sumando las fluctuaciones de las filas a lo largo de una partición del intervalo. Se usa una malla unitaria y redondeo por monotonía. La longitud total de los intervalos de la partición es $v$.

Al optimizar en todos los tiempos salvo la primera entrada $x$, la función sustituta toma la forma $A(x)+F(x)$, donde $A$ es el perfil del primer prefijo, independiente de $F$. La regularidad de las dos vecinas de cada celda se exige como en [Eje, §6.1]. Su total de saltos es comparable con la longitud y su desequilibrio es $\le K\sqrt{\lambda\Lambda^{K_0}}$ por (MC). Aquí el factor logarítmico de regularidad se fija antes que $K_0$ y $\lambda\Lambda^{K_0}\ll w_{\lfloor\ell/2\rfloor}$. El corredor del extremo permite ambas vecinas. Retenemos las celdas regulares cuyo supremo dista a lo sumo $H=KD$ del global, con $H$ mayor que el doble del error de sustitución más $2D$. La inversión temporal y de filas da la lista de salida.

Para un número fijo $j$ de índices separados entre sí por al menos ocho, desplazamos a la vez los puentes en las ampliaciones disjuntas de esas celdas. En cada una se transfieren $\lceil2H\rceil+2$ saltos de la segunda vecina a la primera usando las listas uniformes del puente. El piso se respeta por monotonía y el cociente binomial es acotado inferiormente por una constante para $K_0$ grande. Dados los índices y las listas auxiliares, el cambio es inyectivo. El supremo central de cada celda modificada supera ahora el máximo original y fuera de las ampliaciones el perfil es el mismo. Se recuperan los índices salvo multiplicidad acotada eligiendo una celda máxima, eliminando las celdas a distancia $\le3$ de ella y repitiendo. Sólo se elimina una ampliación pertinente por vez. Al sumar sobre las $j$-tuplas se obtiene la cota de momentos factoriales en cada clase módulo ocho y luego la de momentos ordinarios. Esta comparación se hace en la ley ampliada de los puentes, con restricción de piso incluida en el peso, como en (AC1).

**Comparación de gradientes.** Para $n$ filas ordinarias, escribamos $y_i=A_i-A_{i-1}$ con $A_0=0$. A tiempo determinista $u\ge256n$, para índices distintos y $b_i\ge0$,
$$
 \Pr(y_i(u)\le b_i,\ i\in I)
 \le\prod_{i\in I}\min(1,16(1+b_i)\sqrt{n/u})+Ce^{-cn}.
$$
Añádase una fuente en la fila cero de tasa $\rho=1+\eta$, $\eta=16\sqrt{n/u}$. Para los $n$ gradientes la ley estacionaria es producto de geométricas en $\mathbb Z_{\ge0}$ de media $1/\eta$, por [M, Lema 5.2] con $n+1$ filas. Con esa inicialización, salvo probabilidad $Ce^{-cn}$, la suma inicial es $\le\sqrt{nu}$, el libre ordinario es $\le u+8\sqrt{nu}$ y la fuente produce $\ge u+12\sqrt{nu}$ por Chernoff y [113, (1)] con desviación normalizada $5n^{2/3}$. En cada nivel las contribuciones que parten del borde inicial sin usar la fuente están dominadas estrictamente por la fuente. Las alturas a tiempo $u$ coinciden simultáneamente con las de la misma fuente e inicialización nula.

Un reloj en $i$ añade una unidad al gradiente $i$ y retira una del primer gradiente positivo a su derecha, si existe. Preserva el orden coordenado porque una extracción anterior en el perfil mayor afecta a una coordenada nula del menor. La fuente sólo resta del primer positivo. Los gradientes desde cero con fuente quedan dominados por los ordinarios. Esto prueba la cota y muestra también que reiniciar a cero en un corte posterior disminuye los gradientes. Vale en la orientación inversa.

**Verificación de (2).** Tomamos la marca a la que llega el salto que cruza cada fila omitida. (Dur) impide saltos de longitud $\ge m/4$ en los testigos, completando cortes con duración cero en un subtramo sin marcas recogidas. Hay marcas a ambos lados y las llegadas están a distancia $\ge c_1m\lambda$ de ambos tiempos extremos de sus bandas. Para un par de celdas exterior fijo, se buscan las llegadas en dos ventanas deterministas de longitud $K\lambda$, usando sólo las bandas de cada una. Para un salto de $i$ a $j$ al tiempo $u$ son necesarios
$$
 A_j(u-)-A_i(u-)\le b,\qquad C_i(u)-C_j(u)\le b+1
$$
en el rectángulo local entre los cortes de su testigo, por reemplazo de prefijo y sufijo. Son sumas de gradientes no negativos. La monotonía de [D, §9] permite reiniciar los gradientes a cero más cerca de la llegada. El suceso $\mathcal B$ es la unión sobre pares de celdas presentes en las dos listas y sobre las posibilidades de saltos. Para un salto largo se exige el ensayo de esa sola llegada dentro de esa unión. Para dos saltos de longitud dos cercanos en una banda común, los gradientes de cada testigo se reinician directamente en los extremos comunes que se especifican abajo. Se exigen en las respectivas llegadas antes de retirar las marcas de Mecke. El alcance máximo desde cada llegada es $3c_1m\lambda/4$, permitido para ambos. No se deduce un ensayo con reinicio lejano de un ensayo con reinicio más cercano. No se vuelve a comprobar que el camino siga teniendo déficit $\le b$ al cambiar otra banda.

Si un salto tiene longitud al menos tres, se exigen tres gradientes por lado en intervalos adyacentes de longitud $c_1 m\lambda/4$. Mecke y (Par1) dan un costo por ventana $\le K b^6\ell^{-2}$. Para dos saltos de longitud dos, en lecturas disjuntas cada test cuesta $\le K b^4\ell^{-2}$ por unidad de tiempo. En una banda común, con $u<v$, $a=v-u<c_1m\lambda/2$, se usa Mecke doble con aumento de dos en los umbrales al retirar las marcas. El intervalo común de reinicio es $[u-c_1m\lambda/4,v+c_1m\lambda/4]$. Se reduce $c_1$ desde el inicio para que esté permitido. En cada exterior se exigen dos gradientes y, si $a\le\lambda$, uno adicional de cota $K b\sqrt{1+a}$ transportado desde la otra llegada. Los pares de gradientes son distintos. El transporte usa incrementos $a+O_{\log}(\sqrt{1+a})$ en cada nivel. Aquí basta la cota por fila de Poisson, usando $O(m)$ filas y la partición del intervalo para la cota superior. La excepción se quita antes de usar independencia. Así, los dos exteriores cuestan juntos
$$
 K b^6\ell^{-2}\min(1,(1+a)/\lambda).
$$
En cada tercio extremo de $(u,v)$ se reinician los dos gradientes de la llegada contigua en sentido opuesto al exterior, a costo $K b^2/(1+a)$ por tercio. Para $a/3<256\cdot 12m$ se aumenta el factor logarítmico y se usa uno. Los intervalos son disjuntos. Se concluye integrando
$$
 K b^{10}\ell^{-2}\lambda
 \int_0^\infty\frac{\min(1,(1+a)/\lambda)}{(1+a)^2}\,da
 \le K' b^{10}\ell^{-2}.
$$
Las otras separaciones temporales admiten intervalos disjuntos de longitud $c_1m\lambda/10$. Las opciones de filas de los saltos y las dos ordenaciones sólo cuestan factores logarítmicos. Esto prueba (2), también cuando las dos celdas proceden de cadenas diferentes. Las excepciones en los cálculos de Mecke se pagan en la ley ordinaria de las bandas, independientemente de las listas. Se pueden incorporar en la definición del ensayo usando directamente las condiciones reiniciadas. Integrando (2) se obtiene la primera cota de (1).

### 3. Mantener un casi empate en la imagen

Sea $U$ la banda de $m$ filas inmediatamente posterior a $f$, disjunta de $B$. En $T_f(b)$ uno de los testigos entra en $U$ en una celda $I=[z,z+m\lambda)$ de una partición fija y dura allí entre $m\lambda/2$ y $2m\lambda$, por (Dur). El otro atraviesa $U$ fuera de $J_I=[z-m\lambda,z+4m\lambda]$ ya que $w_h/\Lambda^3\gg m\lambda$. Los márgenes y (Dur) permiten ese intervalo. Fijemos $I$ y el exterior de $U\times J_I$. Representemos el interior por los primeros $n$ puntos de una lista infinita de puntos uniformes independientes del exterior, con $n$ independiente de la lista de ley de Poisson de media $\xi=5m^2\lambda$. Sea $P_n$ el óptimo sobre las cadenas con entrada en $I$ y duración en $U$ en el intervalo anterior. El óptimo $P_*$ que atraviesa $U$ **enteramente fuera** de $J_I$ no depende de $n$. Es necesario $|P_n-P_*|\le b$.

Salvo excepción de potencia arbitraria se tiene $|n-\xi|\le K_1\Lambda\sqrt\xi$. Para cada índice de ese rango fijamos un óptimo con cortes, medible en el exterior y el prefijo de la lista. Cada nuevo punto cae en la fila activa en su instante con probabilidad condicional $\ge1/(10m)$, y todos los puntos favorables se pueden añadir a la vez. Para $l=\lceil m^3 b\rceil$, Chernoff y unión polinómica dan $P_{n+l}>P_n+2b$ simultáneamente, salvo excepción de potencia arbitraria de la lista. Por monotonía hay a lo sumo $l$ índices contribuyentes regulares.

De cada uno usamos las imágenes $n+d$, $1\le d\le\lfloor D\rfloor$. El cociente de pesos de Poisson está acotado inferiormente por una constante, pues $D\Lambda/\sqrt{\xi}=o(1)$. El libre aumenta en a lo sumo $d$. Las cuatro cadenas originales siguen disponibles con déficit $\le 2D$, conservando sus cortes. En particular en la imagen se cumple **también** $T_f(2D)$. Como no se tocó $B$, allí se conserva $\mathcal B$ si las listas de imagen incluyen los cortes requeridos. Finalmente la lista de entrada a $U$ en la imagen debe intersectar $I$. Sea $Z$ el número de celdas de longitud $m\lambda$ intersectadas por esa lista. Se tiene $\mathbb E Z^p\le K_p$ por §2.

Para cada $I$ la multiplicidad inversa por índice imagen es a lo sumo $l$. Se vuelve a la ley original en cada sumando y se suman las $I$. Las excepciones de listas se pagan en esa ley con una unión polinómica. Resulta
$$
\Pr(V_{r,r'}\cap T_f(b))
 \le \frac{C l}{D}\,\mathbb E[Z\,{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
 + O_A(\ell^{-A}).                                                  \tag{3}
$$
La comparación no usa que las listas sean invariantes bajo la adición de marcas.

### 4. Volver a muestrear las bandas de omisión

Dado el entorno de la esperanza de (3), se hace una copia independiente **sólo de $B$**, dejando $\mathcal E$ fijo. El nuevo entorno tiene la ley original. Escribimos $\widetilde T_f$ en ese entorno. Para ambas realizaciones, salvo probabilidad de potencia arbitraria, el libre en cada banda cambiada, en cualquier intervalo de duración $v\le C m\lambda$, pertenece a $[v-KD,v+KD]$. Es la estimación elemental por filas de §2. También se cumple (Dur) para los testigos originales de $T_f(2D)$ y la nueva canónica. Por tanto sus tiempos en las bandas son de ese rango. Pasando la nueva canónica al entorno viejo, con los mismos cortes exteriores a las bandas y reoptimizando dentro de cada una, se obtiene $\widetilde L\le L+KD$. Pasando los dos testigos viejos al nuevo se obtienen pesos al menos $L-2D-KD$. Como $f$ es exterior, sus tiempos en $f$ no cambian. Esto prueba en la ley conjunta
$$
T_f(2D)\ \Longrightarrow\ \widetilde T_f(KD)
$$
fuera de dicha excepción. Se aumenta una vez $K$. Las cotas de excepciones son incondicionales.

Fijado $\eta>0$, se pueden truncar $Z,Z_1,Z_2$ en $\ell^{\eta/8}$ con error de potencia arbitraria en (3), por los momentos de todos los órdenes de §2. Condicionalmente a $\mathcal E$, el nuevo suceso es independiente de los ensayos en las bandas viejas. Con $R=\ell^{\eta/8}$, después de acotar $Z$ por $R$ y retirar su condición y la de regularidad conjunta, la mayoración intermedia es
$$
R\,\mathbb E\left[{\bf1}_{\{Z_1,Z_2\le R\}}
\Pr(\mathcal B\mid\mathcal E)\Pr(\widetilde T_f(KD)\mid\mathcal E)\right]+O_A(\ell^{-A}).
$$
Por (2),
$$
\begin{aligned}
\mathbb E[Z\,{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
 &\le K\ell^{3\eta/8} b^{10}\ell^{-2}
        \Pr(\widetilde T_f(KD))+O_A(\ell^{-A})\\
 &\le K'\ell^{3\eta/8} b^{10}\ell^{-2}\frac{D}{s_h}
       +O_A(\ell^{-A}).
\end{aligned}
$$
Se descartó $Z$ después de acotarlo, antes de la independencia. La última línea es (AC1) con peso uno pues $KD/s_h=K h^{-1/3}$ baja como potencia. Usando (3) y absorbiendo logaritmos se obtiene (1). El segundo cambio de entorno evita tener que conservar un ensayo a cada lado del corte al modificar una cara del libre en (AC1).
### 5. Los dos signos de las excursiones de hasta $\ell$ filas

Fijemos $u=\lceil\ell^{1/8}\rceil$ y $L_0=\lceil\ell\rceil$. Para una omisión canónica $r$ a distancia $\ge 20\ell$ de los bordes, se pide una rival de déficit $\le b$ y un arco entre dos marcas comunes consecutivas con filas $i<r<j$ (extremos ficticios $0,M+1$ admitidos). Se incluye $r$ en $\mathcal X$ si hay tal testigo con $a=j-i\ge L_0$ o con otra fila evitable a distancia $\le6\max(a,u)$ de $r$. Para cada $\epsilon>0$ y $\delta>0$ suficientemente pequeño en función de $\epsilon$,
$$
\mathbb E|\mathcal X|\le C_\epsilon q_M\ell^{-5/6+\epsilon}.       \tag{4}
$$

En efecto, cada fila interior a distancia $\ge\ell$ tiene probabilidad de omisión $\le K/\ell$, usando una banda de $2m+1$ filas con su lista y un único ensayo de dos gradientes por lado con umbral constante. Para $a\ge L_0$ se toma una malla en bloques de $\lfloor h/32\rfloor$ filas en la escala $h\le a<2h$. Como en [D, (AL)], (Sep) en el interior del arco produce un corte determinista de la malla, a distancia $\gtrsim h$ de los bordes, con separación $\ge w_h/\Lambda^3$. Se aplican (Dur) a la canónica y (Sep) a los tramos originales disjuntos en marcas, de déficit local $\le b$. En cada corte se usa (AC1) con portadora canónica, cobrando a un lado por vez las omisiones interiores a distancia $\le3h$. Cada fila se cuenta $O_{\log}(1)$ veces por escala. El costo es $\le K q_M b/s_h$, sumable desde $h\ge L_0/2$ con resultado $\le K q_M b\ell^{-5/6}$.

Para $a<u$ la primera cota de (1) da $K M u b^{10}\ell^{-2}$. Para $u\le a<L_0$ se usan escalas $h\le a<2h$. Dentro de los tramos del arco correspondientes a las fracciones $[1/8,1/4]$, $[7/16,9/16]$, $[3/4,7/8]$ se colocan tres bloques enteros de una malla fija de paso $\lfloor h/100\rfloor$. Por (Sep) hay en cada uno un corte separado. Al menos uno dista más de $100m$ de las dos filas ensayadas. Hay $O_{\log}(1)$ cortes candidatos por fila y $O(h)$ opciones de segunda fila. Ambas filas y el corte quedan a distancia $\ge\ell$ de los bordes. La segunda cota de (1) da por escala
$$
 C_\eta K M h b^{11}\ell^{-2+\eta}/s_h
 \le C_\eta K q_M b^{11}\ell^{-5/6+\eta}.
$$
Esto prueba (4), por ejemplo tomando $\eta=\epsilon/4$ y $\delta<\min(1/100,\epsilon/50)$.

**Ahorro interior.** Sea $J$ un intervalo con márgenes $\ge\alpha M$, $\alpha>0$ fijo. Sea $D_J$ el costo de visitar simultáneamente sus filas, infinito si no se puede. Sean $c_r$ los costos individuales de [02, §1] y $S_J=\sum_{r\in J}c_r$. En la descomposición entre marcas comunes de $\pi$ y un óptimo de las visitas a $J$, denotemos por $S_e$ la suma de $c_r$ en $J\cap(i,j)$ y por $d_e$ la pérdida del arco. La suma siguiente se pone a cero si la restricción es inviable. Entonces
$$
 \mathbb E\sum_{e:\ j-i\le2\ell}(S_e-d_e)_+
   \le C_\epsilon q_M\ell^{-5/6+\epsilon}.                       \tag{5}
$$
Para un arco positivo, $d_e\ge c_r$ en cada fila asignada porque el injerto aislado la visita, por lo que se requieren al menos dos omisiones. En el evento regular todos los $c_r$ son $\le K$. En efecto se puede insertar una marca de la fila omitida a distancia $O(\Lambda)$ del cruce y suprimir las marcas del intervalo intermedio. Los huecos máximos y la concentración por fila son los de [M, Lema 12.1] con constante ajustable. Por (Dur) en $m$ filas, en un intervalo temporal tan corto la canónica usa a lo sumo $O(m)$ filas, ya que si dos de sus marcas distan más de $m+1$ filas la duración del tramo interior de $m$ filas sería demasiado pequeña. Esta prueba vale también en ventanas polinómicas uniformemente en las cajas de pendiente comparable y altura al menos $\ell$. Por (SP) con exponente $\delta/2$, $d_e<S_e\le K\ell^{\delta/2}\le b$ en estos arcos. Cada omisión cobrada está en $\mathcal X$ y se cobra una sola vez. Aplicando (4) con $\epsilon$ algo menor se obtiene (5).

**Exceso físico.** En la caja de $k$ filas y tiempo $t=k\ell$ ponemos $S_k=\sum_{r=1}^k c_r$ y $E_k=L-h_F^\circ$ con $h_F^\circ$ la altura del plano en la orientación reflejada de [06, §1]. En el acoplamiento reflejado de [M, §2], para $M=k$, $\lambda=\ell$, $Q=k/\ell$, $k=\ell^{\nu+o(1)}$, $\nu\ge 3$ fijo, se tiene
$$
 \boxed{\ \mathbb E(E_k-S_k)_+
 \le C_\epsilon\big(\ell^{1+\epsilon}+Q\ell^{-5/6+\epsilon}\big).\ }           \tag{6}
$$
La misma demostración vale para cualquier $\nu>1$ fijo con el término de borde escrito. Se trabaja en el evento regular de [M, §12] en el que las rachas de la reparación (12.2) tienen longitud menor que una constante $c_*$ elegida según el grado polinómico y la potencia de excepción. Es suficiente un error $O((kt)^{-6})$ por momentos del total de marcas. Alternativamente, basta usar (Dur) para ver que la longitud de una racha es menor que $m$ para $\ell$ grande. En efecto, si las primeras $m$ filas de una racha van de $i$ a $i+m-1$, sus cortes libres satisfacen $v_{i+j}\le u_{i+j-1}+w$ por ausencia de marcas entre esos dos tiempos cuando el primero es mayor. Por (12.2), $u_{i+j}\le u_{i+j-1}+2w$ y $u_{i-1}\le v_{i-1}$. La duración libre de esas $m$ filas sería $\le2mw$, imposible por (Dur). Se admite $w=K_1\Lambda$ y $m\ll u$. Esto permite también la versión con excepciones de potencia arbitraria.

Descartamos las omisiones a distancia $<20\ell$ de un borde y las de $\mathcal X$. Para cada omisión conservada $r$ se elige un óptimo que visita $r$ y se conserva sólo su arco que la encierra. Su pérdida es $c_r$ por no negatividad de las otras pérdidas y por el propio injerto. Sus extremos son reales. Con $a_r$ su longitud y $d_r=\max(a_r,u)$, se tiene $a_r<L_0$ y no hay otra fila evitable a distancia $\le6d_r$. Por ello el injerto visita todas las filas estrictamente intermedias. Una que faltara sería evitable por el injerto aislado. Los intervalos $[r-2d_r,r+2d_r]$ son disjuntos y la canónica visita en ellos todas las demás filas.

Usamos los cortes libres en la última marca canónica de cada fila visitada antes de la final y repetimos el corte previo en cada omitida. Recogen la misma cadena por maximalidad. En ambos extremos de cada intervalo la reparación (12.2) tiene ese mismo corte. En efecto la cabeza de toda racha mala es una omisión canónica y no hay una a menos de $m$ de tales extremos. En una fila visitada buena con corte libre $<t$ la regla (12.2) usa ese corte. Se coloca entre los dos cortes reparados el tramo canónico con el injerto, saliendo en la última marca elegida de cada fila. Los extremos son compatibles con la concatenación y las marcas adicionales sólo aumentan el peso. Fuera se conserva la reparación. Por [M, prueba de (12.3)], las pérdidas exteriores se cobran sólo a las rachas que comienzan en omisiones descartadas y a sus sucesoras, a costo $O_{\log}(1)$ por racha. Las que pudieran empezar en una conservada y sus sucesoras están dentro del intervalo sustituido. La cadena obtenida es admisible para el plano, también si termina antes de la última fila. De aquí
$$
 E_k\le S_k+K\big(40\ell+2+|\mathcal X|\big)
$$
en el evento regular. Esto y (4) prueban (6). No se ha identificado el defecto del plano con el de imponer todas las visitas.

---

<a id="capitulo-03"></a>

## [03] El puente de inserción en todas las escalas

Se unifican las dos escalas del cálculo de [D, §7.2] y [Eje, (Mid), (Peso)]. El paso que permite hacerlo es sumar primero el total del reloj intermedio con el estado final fijado. También se obtiene por sumas finitas y un límite la constante de [P, Teo. 12]. Esta nota es local. No identifica por sí misma la media del modelo físico de visitas simultáneas.

### 1. Ley, conteos y prefijos

Sea $D=\sqrt\lambda$ con $\lambda\asymp\ell$ y $\mu=1+1/D$. En un semintervalo de longitud $H$ tomamos dos puentes de conteo uniformes independientes $P,Q$ con totales $A,B$, y un reloj de Poisson de tasa uno $N$ independiente. Escribimos
$$
 T(u)=\sup_{0\le z\le u}\{Q(z)+N(u)-N(z)\},\quad I=T-Q,\quad J=P-T.
$$
Condicionamos a $J\ge0$ en el semintervalo y a $I(H)=i$. No se fija $N(H)$. Suponemos $0\le i\le A-B$ y ponemos $j=A-B-i$. Una letra $P$ aumenta $J$, una $N$ aumenta $I$ y disminuye $J$, una $Q$ con $I>0$ disminuye $I$ y con $I=0$ disminuye $J$. Todas las variaciones elementales son unitarias. Para $R\ge1$ se pide $J\ge R$ justo después de cada $N$. Los mínimos vacíos son $+\infty$.

Con $C=N(H)-i$, la cantidad de palabras admisibles con los tres totales fijos es
$$
 F(A,B+i,C),\qquad
 F(a,b,c)=\frac{(a+b+c)!}{a!b!c!}
 \frac{(a-b+1)(b-c+1)(a-c+2)}{(a+1)(a+2)(b+1)},               \tag{1}
$$
para $0\le C\le B$, y cero fuera. Para verificarlo se aplica RSK a la subpalabra de $Q,N$ en ese orden de alfabeto. La longitud de la primera fila hasta cada instante es $T$, por la fórmula de dos filas. El tableau de inserción final de forma $(B+i,C)$ con contenido $(B,C+i)$ es único si $C\le B$, e imposible si $C>B$. El tableau de registro, junto con las posiciones de $P$, es una palabra de incrementos de tres conteos débilmente ordenados que termina en $(A,B+i,C)$, y viceversa. La cuenta es la fórmula de ganchos, o el determinante de reflexión para tres paseos después de añadir $(2,1,0)$. Esto prueba (1) sin una hipótesis de tasas para los tres relojes.

Como el orden de letras a totales dados es uniforme, al promediar en el tercer total la distribución de $C$ condicionada a los datos de arriba es proporcional a
$$
 {\bf1}_{0\le C\le B}\Pr\{\operatorname{Pois}(H)=C\}
        (B+i-C+1)(A-C+2).                                   \tag{2}
$$
En efecto, se divide (1) por el multinomial de totales $(A,B,C+i)$ y se multiplica por la masa de Poisson en $C+i$.

**Último ascenso.** Si $j\ge R$, una palabra que satisface la exigencia de costo se descompone en un prefijo hasta su última subida desde $J=R-1$ y una continuación. Antes del primer acceso a $J=R$ se tiene $I=0$ porque no se admite ninguna $N$. Después, para volver a $R-1$ hay que salir con $Q$ desde $(I,J)=(0,R)$. En cada nuevo acceso se está de nuevo en $(0,R)$. La continuación después de la última subida es una palabra ordinaria de supervivencia trasladada en $J$ por $R$. El prefijo termina con $I=0$ y tiene conteos $\mathbf b=(u+R,u,v)$, $0\le v\le u$. La descomposición es única por el instante del último ascenso.

Denotemos por $\psi_{\mathbf b}$ las cantidades de tales prefijos. Con variables formales $x,y,z$ para $P,Q,N$, sea
$$
 \mathcal G=\sum_{m\ge n\ge0} F(m,m,n)(xy)^m z^n,\quad
 V_0=0,\quad V_1=1,\quad V_{l+1}=V_l-xy V_{l-1}.
$$
Por la recursión de dos pasos en el segmento inferior, la serie de primera llegada a $R$ desde $(0,l)$, $0\le l<R$, es $x^{R-l}V_{l+1}/V_{R+1}$. La serie de los retornos desde $(0,R)$ hasta sí mismo sin bajar de $R$ es $\mathcal G$, incluyendo el vacío, por (1). Cada salida hacia abajo y retorno añade el factor $\mathcal G\,y\,xV_R/V_{R+1}$. Por tanto
$$
 \Psi_R=\sum_{\mathbf b}\psi_{\mathbf b}x^{b_1}y^{b_2}z^{b_3}
     =\frac{x^R}{V_{R+1}-xy\mathcal G V_R},\qquad \Psi_0=1 .     \tag{3}
$$
Con $j\ge R$, para un valor fijo de $C$ la probabilidad condicional de satisfacer la exigencia y tener prefijo de longitud $w\le L$ es
$$
 \sum_{\mathbf b:\,\sum b_l\le L}
 \psi_{\mathbf b}
 \frac{F(A-b_1,B+i-b_2,C-b_3)}{F(A,B+i,C)}
 {\bf1}_{\,0\le C-b_3\le B-b_2},                              \tag{4}
$$
donde $F$ se interpreta cero si las coordenadas no son una partición no negativa. No se impone un orden extra a la continuación, pues trasladar $J$ por $R$ hace automática la exigencia después de cada $N$.
### 2. Masa de la serie y ley límite local

Sea $\boldsymbol\pi=(\mu,\mu,1)/(2\mu+1)$, $x=\pi_1=\pi_2$ y
$$
 G_\mu=\sum_{m\ge n\ge0}F(m,m,n)\frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}}.
$$
Entonces $\mathcal G(\boldsymbol\pi)=(2\mu+1)G_\mu$. Para tres variables de Poisson independientes $M_1,M_2,N$ de medias $\mu t,\mu t,t$, sea
$$
 p_t^\mu=\sum_{m\ge n\ge0}\Pr(M_1=M_2=m,N=n)
          \frac{(m-n+1)(m-n+2)}{(m+1)^2(m+2)} .
$$
La integral en $t$ vale $G_\mu$. Para $t\ge1$, $0\le u\le1/2$, $r=0,1,2$,
$$
 |\partial_\mu^r p_t^\mu|_{\mu=1+u}\le C_r t^{(r-5)/2}(1+u^2t),        \tag{5}
$$
incluso sumando los módulos después de derivar. Para $m<t/2$ se usa Chernoff. En el resto se sustituye una masa de Poisson en $m$ por $O(1/\sqrt t)$, el denominador por su cota inferior $ct^3$, y el numerador por $C(1+|m-\mu t|^2+|n-t|^2+u^2t^2)$. Derivar $r$ veces las dos masas de media $\mu t$ las multiplica por una cantidad de módulo $\le C_r(t^{r/2}+|m-\mu t|^r)$. Basta usar momentos centrados. En $t\le1$ las derivadas están uniformemente acotadas. En particular $G_\mu$ es continuo por la derecha en uno.

En §4 se prueba $G_1=5/3-9\sqrt3/(4\pi)<1$. Para $\mu$ suficientemente cerca de uno se tiene $\mu G_\mu\le c<1$. La masa del factor de retorno en (3) no supera $\mu G_\mu$ porque $xV_R/V_{R+1}$ es una probabilidad de primer acceso. El tramo abajo de $R$ tiene cola exponencial en su longitud al no permitir $N$. En $\mathcal G(\boldsymbol\pi)$ la masa de longitud $\ge L$ es $O(L^{-1/2})$ uniformemente por (5). En efecto, a cada palabra de longitud $w\ge L$ le corresponde en $p_t^\mu$ una densidad proporcional a la gamma de forma $w+1$ y tasa $2\mu+1$. Una fracción fija de su integral está en $t\ge c' L$ para $c'$ pequeño. Usando subaditividad de $\sqrt{\min(w,L)}$ en sumas de longitudes y sumando la serie geométrica se obtiene
$$
 \sum_{\mathbf b}\psi_{\mathbf b}\boldsymbol\pi^{\mathbf b}\,
       \sqrt{\min(w,L)}\le C(1+\log L),\qquad L\ge2,             \tag{6}
$$
uniformemente en $R$.

Escribamos $U_l=x^{1-l}V_l$ con $U_0=0$. Entonces $U_1=1$ y $U_{l+1}=(2+1/\mu)U_l-U_{l-1}$. Definamos
$$
 D_R=U_{R+1}-\mu G_\mu U_R,\qquad q_R^\mu=\Psi_R(\boldsymbol\pi)=1/D_R .
$$
Estas cantidades $q_R^\mu$ tienen cola exponencial uniforme, pues $U_l$ es combinación de las potencias de las dos raíces recíprocas de $z+z^{-1}=2+1/\mu$, con la mayor $z>1$ separada de uno. Por $U_R D_{R-1}-U_{R-1}D_R=1$ se obtiene
$$
 \kappa_D:=\sum_{R\ge1}q_R^\mu q_{R-1}^\mu=\lim_{R\to\infty}U_R/D_R
              =\frac1{z-\mu G_\mu}.                          \tag{7}
$$
Esta identificación sólo usa los prefijos en (3). No se necesita un límite de palabras condicionadas a sobrevivir para todo tiempo.

### 3. Lema uniforme de prefijo corto

Supongamos que $\ell^{c_0}\le H\le\ell^{C_0}$ para constantes fijas positivas y que, con $K$ polilogarítmico,
$$
 |A-\mu H|+|B-\mu H|\le K\sqrt H,\qquad 0\le i\le A-B.
$$
Para $1\le R\le\log^{C_1}(2+\ell)$, $L=\lfloor H/\log^{C_2}(2+\ell)\rfloor$, $C_2$ suficientemente grande, si $j\ge R$ la media de (4) en (2) difiere de $q_R^\mu$ en a lo sumo
$$
 K'\left(H^{-1/2}+\frac1{1+j}\right).                         \tag{8}
$$
Si $j<R$ admitimos el error trivial $1\le R/(1+j)$. La media se toma con $A,B,i$ fijos, sin pisos adicionales en $P,Q$.
**Prueba.** La normalización de (2) es al menos $\exp(-K')$ por Stirling en $c_*=\min(B,\lfloor H\rfloor)$, pues $B\ge H-K\sqrt H$. Por Chernoff se puede restringir $C$ a $|C-H|\le K_1\sqrt H$ con error de potencia arbitraria. Esto se hace antes de manipular los sumandos de (4), usando que para todo $C$ la suma es una probabilidad. En el rango retenido cada átomo de (2) tiene masa a lo sumo $K_2/\sqrt H$. En efecto, en los $\lfloor\sqrt H/(2+2K_1)\rfloor$ sitios anteriores el factor polinómico de (2) es mayor o igual y las masas Poisson son al menos una fracción fija de la actual por el cociente de factoriales.

Sea $\mathbf a=(A,B+i,C)$ y $n=\sum a_l$. Para $w\le L$ retenemos prefijos con $|b_l-w\pi_l|\le K_3\sqrt w$ en las tres coordenadas. La masa restante en (3) y (4) es de potencia arbitraria al elegir $K_3$ grande. Para la primera son subconjuntos de palabras de longitud $w$ sin multiplicidad y se usa Hoeffding. En la segunda, sobre el rango retenido de $C$, el cociente de multinomiales en (1), dividido por $\boldsymbol\pi^{\mathbf b}$, es
$$
 \frac{\Pr\{\mathrm{Mult}(n-w,\boldsymbol\pi)=\mathbf a-\mathbf b\}}
      {\Pr\{\mathrm{Mult}(n,\boldsymbol\pi)=\mathbf a\}} .          \tag{9}
$$
El denominador es $\ge\exp(-K_4)$ por Stirling con $K_4$ fijado antes de $K_3$, y los cocientes de los otros factores son a lo sumo polinómicos. Esto prueba la retirada de los prefijos atípicos.

Para los típicos, (9) es $1+O_{\log}(\sqrt{w/H})$. En el logaritmo de la masa multinomial a proporciones $\mathbf r$ y tamaño $n$, Stirling da
$$
 -n\sum_l r_l\log(r_l/\pi_l)-\log(2\pi n)-\tfrac12\sum_l\log r_l
 +O(H^{-1}).
$$
Las dos proporciones distan $O_{\log}(H^{-1/2})$ de $\boldsymbol\pi$ y difieren en $O_{\log}(\sqrt w/H)$. En su segmento la entropía vale $O_{\log}(H^{-1})$ y la derivada en el plano tangente es $O_{\log}(H^{-1/2})$. Se concluye el estimado, eligiendo $C_2$ al final para que el error logarítmico sea pequeño. Los denominadores lineales del segundo factor de (1) dan cociente $1+O(w/H)$.

En el numerador se escribe $g=B+i-C$, $d=b_2-b_3\ge0$. En el rango típico $C-b_3>0$. Los factores restantes junto con la condición de extremo son exactamente
$$
 {\bf1}_{\{B-C\ge d\}}
 \left(1-\frac R{j+1}\right)
 \left(1-\frac d{g+1}\right)
 \left(1-\frac{R+d}{j+g+2}\right).                           \tag{10}
$$
Todos están en $[0,1]$ en el soporte. Los términos con $R$ cuestan $O(R/(1+j))$. Para el resto, $d\le 2K_3\sqrt w+w/D$. Si $\sqrt H/D>4(K+K_1+1)$, entonces $B-C\ge H/(2D)$ en todo el rango retenido. El cociente $d/(B-C+1)$ es $O_{\log}(\sqrt{w/H})$ y el indicador vale uno para $C_2$ grande. Si $\sqrt H/D\le4(K+K_1+1)$, se tiene $d\le K_5\sqrt w$. El costo en media del indicador y de los términos con $d$ se acota por
$$
 \Pr(0\le B-C<d,\ C\ \text{típico})
 +\mathbb E\left[\frac{2d}{B-C+1}{\bf1}_{\{C\ \text{típico}\}}\right]
 \le K_6 \sqrt{w/H}
$$
usando la cota de un átomo de (2) y la suma armónica. Esta es la ganancia al dejar libre el tercer total. Sumando sobre prefijos con (6), y usando la misma cota dividida por $\sqrt L$ para el resto de la serie, resulta (8).

**Pisos y tiempos.** Si se imponen pisos exteriores de primera línea a $P$ y $Q$ en sus respectivas orientaciones de crecimiento, basta que la cuerda de cada puente de conteo quede separada del piso hacia el lado permitido por $\sqrt H\log^{C_3}(2+\ell)$ en todo punto. La probabilidad sin pisos de supervivencia y estado $i$ está acotada inferiormente por $\exp(-K_7)$, usando en (1) $C=c_*$, la masa de Poisson en $c_*+i$ y el cociente por el multinomial de $(A,B,c_*+i)$. El costo de la modificación de factoriales es el producto $\prod_{l=0}^{i-1}(c_*+i-l)/(B+1+l)$. Si $H\gg\ell$ hace falta también $i\le K D$ para garantizar esta cota inferior. Más precisamente se asume aquí $i\le K\min(\sqrt H,D)$, como se obtiene de la regularidad de incrementos de [04, (T)]. En efecto $i H^{-1}(|B-c_*|+2i+1)\le K_8$. Las colas de los puentes de conteo por DKW permiten elegir $C_3$ después de $K_7$ y retirar o reponer los pisos con error de potencia arbitraria. En la aplicación sólo se fijan los extremos y los datos exteriores. La regularidad de las trayectorias interiores no se impone al promediar.
### 4. Evaluación independiente de $G_1$ y del primer coeficiente

Sea $p_m(n)=\binom{2m+n}{n}(2/3)^{2m+1}3^{-n}$ y $F_m=\sum_{n=0}^m p_m(n)$. La identidad
$$
 \sum_{n=0}^m (m-n+1)(m-n+2)p_m(n)
 =\tfrac32(m+1) F_m+\tfrac12(3m+1)p_m(m)                       \tag{11}
$$
se verifica restando $\tfrac32(m+1)$ al polinomio de la izquierda. Queda $n f(n)-(2m+n+1)f(n+1)/3$ con $f(n)=3(n-m-2)/2$ y la suma telescopa. Con
$$
 A_m=\frac{\binom{2m}{m}}{2(m+1)4^m},\qquad
 b_m=\frac{(3m+1)!}{6(m+2)!(m+1)!\,m!\,27^m},
$$
sustituir (11) en la definición de $G_1$ da
$$
 G_1=\sum_{m\ge0}\big[(A_m-A_{m+1})F_m+b_m\big].
$$
$F_m$ es $\Pr\{\operatorname{Bin}(3m+1,1/3)\le m\}$ por el tiempo del éxito $2m+1$ en ensayos de parámetro $2/3$. Para $m\ge1$, sumando tres ensayos a $X\sim\operatorname{Bin}(3m-2,1/3)$ se obtiene
$$
 F_m-F_{m-1}=\frac{8\Pr(X=m)-7\Pr(X=m-1)-\Pr(X=m-2)}{27}
 =-\frac{\Pr(X=m-1)}{9m}.
$$
Multiplicando por $A_m$ se obtiene $-b_{m-1}/9$. Como $A_m\to0$ y $F_0=2/3$, la suma por partes da $G_1=1/3+(8/9)\sum b_m$. Ahora sea
$$
 C_m=\frac{(3m)!}{(m!)^3 27^m},\qquad
 r_m=\frac{243m}{8}+\frac{27}{4}+\frac{9}{4(m+1)}.
$$
El cociente $C_{m+1}/C_m=(m+1/3)(m+2/3)/(m+1)^2$ da directamente
$$
 r_m C_m-r_{m+1}C_{m+1}
 =\frac{3m+1}{(m+1)^2(m+2)}C_m=6 b_m .
$$
Por Stirling $m C_m\to\sqrt3/(2\pi)$ y $r_0=9$. Concluimos
$$
 G_1=\frac13+\frac4{27}\left(9-\frac{243\sqrt3}{16\pi}\right)
 =\frac53-\frac{9\sqrt3}{4\pi}=1-s_* .                         \tag{12}
$$
Este cálculo determina directamente la constante de [P, Teo. 12].

Para la derivada, sea $W_{m,n}$ el sumando de $G_1$, $d=m-n$. Son las ocupaciones esperadas de $(m,m,n)$ de tres Poisson independientes de tasa uno iniciados en cero y matados si pierden el orden débil descendente. Se sigue de (1) por reflexión. El generador aplicado al hueco inferior más uno pierde $d+2$ cuando el superior es cero, y no se produce corrección al salir por abajo. Por Dynkin,
$$
 \sum_{m\ge n\ge0}(d+2) W_{m,n}=1 .
$$
En efecto la esperanza del hueco inferior más uno con supervivencia tiende a cero. En coordenadas estrictas desde $(2,1,0)$, la masa en $y_1>y_2>y_3\ge0$ al tiempo $t$ es $t^{-3}\prod_{i<j}(y_i-y_j)\prod_i\Pr(\operatorname{Pois}(t)=y_i)$ por el mismo determinante, y al multiplicar por un hueco la suma es $O(t^{-1})$ por momentos centrados. Derivando la serie se obtiene
$$
 G'_1=\tfrac23\sum_{m\ge n\ge0}(d-1) W_{m,n}
 =\tfrac23(1-3G_1)=2s_*-\tfrac43 .
$$
La derivación se justifica por (5) en uno. El resto para $x=\mu-1>0$ es $O(x^2)$ dividiendo la integral en $t=x^{-2}$. En la primera parte se usa (5) con $r=2$ en el segmento y en la otra se acotan las tres integrales de los términos por separado con $r=0,1$. La misma estimación en $t\le1$ es inmediata.

Como $z(1)=(3+\sqrt5)/2$, $z'(1)=-1/2-3/(2\sqrt5)$, (7) da
$$
 \kappa_D=\kappa+\kappa^2\left(s_*+\tfrac16+\tfrac3{2\sqrt5}\right)D^{-1}
          +O(D^{-2}),\qquad
 \frac{\kappa_D}{(1+D)^2}=\frac{\kappa}{\lambda}
               -\frac{b_P}{\lambda^{3/2}}+O(\lambda^{-2}),           \tag{13}
$$
con $\kappa=((1+\sqrt5)/2+s_*)^{-1}$ y $b_P=2\kappa-\kappa^2(s_*+1/6+3/(2\sqrt5))$. Se verifica así el signo del segundo término en [D, (PL)] con el cálculo de las palabras de [D, (PC)].

### 5. Qué falta al usar el puente

El término $(1+j)^{-1}$ de (8) no es uniformemente pequeño. Se requiere una cota de retorno en la ley original, con peso al fallar una ventana mayor. También se deben pagar las palabras cuyo último ascenso no está en el prefijo corto, el paso del horizonte $H$ al horizonte físico y el fallo de separación de los pisos. En particular, (8) no constituye una estimación uniforme de la cola completa condicionada a cualquier extremo. La suma en (2) tampoco autoriza a fijar el tercer total en el test exterior.

---

<a id="capitulo-04"></a>

## [04] De la omisión al costo individual en cajas intermedias

Revisión y variante de [Eje, §§2–5]. Sólo se usa un radio en filas. Todas las ventanas de tiempo se tratan por [03, (8)] con el tercer total libre. Se comprueba el alcance de los insumos en cajas más bajas que las de [Eje, (ColaM)]. No se necesita la estimación (Ind) a altura global.

### 1. Enunciado

Sea una caja **determinista** de $M$ filas con relojes independientes de Poisson de tasa uno y duración $t=M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^Y$ con $c>0$ fijo, $Y<8/3$. Sea $\mathcal J$ cualquier subconjunto determinista de filas a distancia $\ge\alpha M$ de los bordes para $\alpha>0$ fija. Los costos $c_r$ y la canónica $\pi$ son los de [02, §1]. Escribimos $O_r$ para la omisión por $\pi$, $N_{\mathcal J}$ para el número de omisiones, $D=\sqrt\lambda$, $q=M/\lambda$, $s_d=Dd^{1/3}$, $w_d=s_d^2$. $K$ permite potencias fijas de $\Lambda=\log(2+Mt)$, ajustables entre fórmulas. Para $\kappa_D$ de [03, (7)] se tiene
$$
 \mathbb E\left|\sum_{r\in\mathcal J}(c_r-\kappa_D{\bf1}_{O_r})\right|
       \le C_{\epsilon,c,\alpha,Y}\ell^\epsilon\sqrt q.          \tag{CI}
$$
Se usan [08, §§2–5] para (Dur), (Sep), (SP) y (AC1), la regularidad y repulsión de las dos primeras líneas del libre de [07, §§1 y 3] y [113, (1)–(2)], la cota por fila de [01, §5] y el cálculo de [03]. Los pasos relativos a la marca privada se justifican a continuación. Para obtener (I) de [02] falta el conteo centrado, separado en otra nota.

### 2. Omisión, desintegración y regularidad

Borrada la fila $r$, sean $A$ el perfil libre de las $n=r-1$ filas anteriores desde cero y $C$ el perfil libre decreciente de las $M-r$ posteriores hasta $t$. Sea $s$ el extremo derecho de la última meseta de máximo $L^\circ$ de $A+C$. Se admiten valores laterales en los cortes. En el interior hay una caída de $C$ en $s$ y $A(s)+C(s-)=L^\circ$. El caso sin espacio para las ventanas se descarta con probabilidad de potencia arbitraria por (Dur) en la caja privada de $M-1$ filas. Desde $s$ se leen en el pasado $P=A(s)-A((s-u)-)$, $Q=C((s-u)-)-C(s-)$, y en el futuro $P=C(s)-C(s+u)$, $Q=A(s+u)-A(s)$. En cada sentido $N$ cuenta las marcas de $r$ desde $s$. No hay tal marca en $s$ casi seguramente.

En la notación $T,I,J$ de [03], $O_r$ equivale a $J\ge0$ hasta el extremo físico en las dos lecturas. En $O_r$, salvo fila vacía,
$$
 c_r=\min\{ m^-,1+m^+\},\qquad m^\pm=\min_{\text{saltos de }N}J.       \tag{V}
$$
En efecto, si el óptimo completo coincide con el privado, el privado que pasa por $s-$ se mantiene en filas $<r$ hasta allí. La canónica inferior no puede haber tomado antes una marca de $r$. Si algún óptimo usa $r$ después, la canónica no puede omitirla, pues en ese caso sería un óptimo privado con la primera marca de la derecha estrictamente posterior a $s$. Por tanto la omisión equivale a que toda trayectoria que visita $r$ cueste al menos cero y cueste al menos uno si toma una marca de $r$ posterior a $s$. Para primera y última marcas $u\le v$ en $r$ el mejor peso es $A(u-)+N_r[u,v]+C(v)$, con $N_r$ en tiempo físico. En cada mitad basta fijar la marca más distante del corte y optimizar el otro extremo, obteniendo $J$ o $1+J$. En el salto de $N$ que se evalúa, el máximo de $T$ se realiza usando al menos esa marca, ya que tomar un punto justo anterior da una unidad más que el intervalo vacío y $Q$ no salta allí. Entre marcas de $N$ la supervivencia se conserva si $P\ge Q$, lo que da el máximo privado. Una visita a ambos lados no gana frente a usar sólo la parte pasada, pues la parte futura pierde al menos la unidad de la caída de $C$. Así se obtiene (V) con la corrección a [P, Lema 6]. En particular no se usa que $J=P-T$ crezca entre saltos de $N$. En la palabra de filas $333211332$ se omite la fila $2$ y $s$ es la primera marca de $3$. La lectura futura es $P,P,N,Q,Q,P,P,N$. Se tiene $J=1$ en los dos saltos de $N$ y $J=0$ entre ellos. Desde un instante $u_0$ hasta el siguiente salto de $N$ sin incluir éste, $T(u)=\max(T(u_0),Q(u))$, lo que justifica la propagación de la supervivencia usada arriba. Recíprocamente las dos supervivencias aseguran $P\ge Q$ y seleccionan precisamente la última caída desde el máximo, porque se reserva una unidad en el futuro.

**Regularidad.** En las ventanas de radio $H\le w_M\ell^{-\eta}$ para $\eta>0$ fijo, salvo fallo de potencia arbitraria, los incrementos de las dos primeras líneas de cada cara en subintervalos de longitud $u$ se desvían de $\mu u$ en a lo sumo $K(1+\sqrt u)$, $\mu=1+1/D$, en su orientación creciente. Para $N$ se usa tasa uno. El corredor de $s$ es $|s-tn/(M-1)|\le K w_M$ por (Dur). A una punta las alturas centradas de las dos primeras líneas tienen cotas $K s_M$ por [113, (1)]. Para recordar por qué se admiten longitudes menores que $\ell$, se aplica la comparación de medias secantes de [R, §2] a la suma de las primeras $h=1,2$ líneas. Condicionalmente a las puntas del puente y la palabra de etiquetas de salto, el número de saltos en la primera mitad domina al binomial de parámetro $1/2$ del total. Desplazar saltos hacia la primera mitad conserva el orden interno dado por la palabra y sólo favorece el piso. La cola inferior, doblando el intervalo hacia la derecha para la cota inferior del incremento y hacia la izquierda para la superior, controla las diferencias de raíces de pendientes por $K/\sqrt u$ tras suma geométrica hasta longitud comparable con $w_M$. Allí las puntas y la curvatura controlan la secante con error $K/s_M$. Se resta para obtener la segunda línea. Basta unión polinómica con extremos enteros y redondeo monótono. La variación de la derivada en el corredor cuesta $K u/s_M$. En particular, en la lectura correspondiente,
$$
 |P(H)-\mu H|+|Q(H)-\mu H|\le K\sqrt H,\qquad
 I(H)\le K\min(\sqrt H,D)                                      \tag{T}
$$
para $H$ que crece como potencia, maximizando $-u/D+K(1+\sqrt u)$.
**Separación de pisos.** Sin condicionar a $O_r$, el fallo de que las cuatro cuerdas en las dos semiventanas estén a distancia $\sqrt H\,\Lambda^{C_1}$ del piso correspondiente cuesta
$$
 K(\sqrt H/s_M)^5+O_A(\ell^{-A}) .                               \tag{P}
$$
Se usa aquí la prueba de [D, (PF)], no el rango del enunciado de [R, (1)] para $\sqrt H<D$. Con la regularidad anterior, el fallo implica en algún centro determinista $z$ de malla $H$ del corredor una brecha $\le K\sqrt H$ y un techo $A(v)+C(v)\le A(z)+C(z)+K\sqrt H$ en $[z-c_2w_M,z+c_2w_M]$. El margen de una unidad por escalera es absorbible. Por [113, (2)] la brecha en el centro cuesta $K(\sqrt H/s_M)^3$. En cada mitad de longitud $c_2w_M$ se condiciona en las puntas y los pisos de las dos primeras líneas de la cara en cuestión y de la primera de la opuesta. Se quitan los pisos por FKG pues el techo es decreciente en las alturas físicas. Se mantiene el orden previo del primer par. Tras invertir signo en la cara opuesta se tienen tres puentes crecientes que deben conservar el orden, con diámetros $\le K\sqrt H$ en el centro y $\le K s_M$ en los extremos alejados. Los desplazamientos cruzados son comparables con $w_M$. El cociente de determinantes de [R, (2)] cuesta $K H/s_M^2$ por mitad. Las condiciones de regularidad interior se descartan antes de desintegrar. Multiplicar las tres cotas y sumar $K w_M/H$ centros da (P). El único dato de regularidad en los extremos alejados es el de las puntas. Esto explica que el argumento funcione incluso si $H<\ell$.

### 3. Qué se puede leer fuera del puente

Usamos la inversión de [Eje, §2]. Damos los detalles que afectan a la selección de la canónica. En la cara izquierda sea $A_l$ el libre hasta la fila $l$ y $Y_l$ su reloj. Con $A_0=0$,
$$
 K_l=\sup_{v\le\cdot}(A_{l-1}(v)-Y_l(v)),\qquad A_l=Y_l+K_l,\quad R_l=A_{l-1}-K_l.
$$
$R_l$ es la cuenta de letras $l$ expulsadas de la primera fila RSK. Dado $A_n$, todos los $R_l$ y los terminales $A_l(t)$, se recuperan los relojes mediante
$$
 K_l(z)=\min\{K_l(t),\inf_{u\ge z}(A_l(u)-R_l(u))\},\quad
 A_{l-1}=R_l+K_l,\qquad Y_l=A_l-K_l.
$$
La igualdad se alcanza justo antes del siguiente aumento de $K_l$ o se toma el terminal. Recíprocamente la fórmula produce saltos de $K_l$ sólo en los de $A_l$, cuando se alcanza el nivel anterior de $K_l$ en $A_l-R_l$. Se obtiene de nuevo el máximo corrido. Al variar $A_n$ con terminal fijo, el único piso es $A_n\ge L_{R_{2:n}}(0,\cdot)$, la segunda longitud de RSK. En efecto, si $A_l$ domina ese piso hasta $l$, el término con ínfimo garantiza $A_{l-1}(z)\ge L_{R_{2:l-1}}(0,z)$ por concatenación con la última fila. La opción terminal lo garantiza por la realización original. En $t$ los terminales se conservan por inducción. La necesidad sigue de insertar la palabra expulsada. La inversión es biyectiva y mantiene el conjunto de tiempos. La densidad de los tiempos ordenados con etiquetas era constante y por tanto queda constante en la nueva parametrización, con medida de conteo en los terminales.

En la ley restringida a $O_r$ se fijan $s$, los relojes expulsados y terminales de ambas caras, los perfiles $A,C$ fuera de $(s-H,s+H)$ y a ambos lados de $s$, las marcas de $r$ exteriores y los dos $I(H)$. Llamamos $\mathcal D_H$ a estos datos. Se desintegra marcando la caída de $C$ en la densidad de tiempos ordenados. La condición de última caída y omisión equivale a las dos supervivencias por §2. Su continuación exterior se determina por $I(H)$ y $J(H)=P(H)-Q(H)-I(H)$. Así las dos mitades son condicionalmente independientes, cada una con la ley de [03, §1] más sus pisos. En particular el número de marcas de $r$ en cada mitad **no está fijado**. Para ventanas anidadas de radio mayor los datos se recuperan propagando la recursión de $I$ hacia fuera. Así $\mathcal D_U\subset\mathcal D_H$ si $U\ge H$.

Sea $m=\lceil\ell\rceil$ y $l=n-m$. Para $\ell$ grande es positivo. Desarrollando la inversión,
$$
 A_l(z)=\min\{C_l(z),\inf_{u\ge z}[A_n(u)-L_{R_{l+1:n}}(z,u)]\},\quad
 G_l(u)= A_n(u)-\sup_{z\le u}\{A_l(z)+L_{R_{l+1:n}}(z,u)\}\ge0 .
$$
$C_l$ contiene todas las opciones terminales y no depende del interior de $A_n$. Las dos operaciones variacionales sucesivas son no expansivas. Para la diferencia completa $G_l$ el error al perturbar la entrada en $B_H$ es a lo sumo $2B_H$. Se interpola $A_n$ linealmente en ambas mitades y se calculan $A_l^0,G_l^0$ con esa entrada. Con $B_H=K\sqrt H$ dominando el desvío de cuerda en §2, el test exterior es
$$
 \inf_{|u-s|\le H}G_l^0(u)>4B_H.                               \tag{F}
$$
Si se cumple y la realización es regular, todos los $u$ en la ventana se pueden omitir del ínfimo sin cambiar $A_l$. Quedan determinados $A_l$ y los relojes anteriores hasta $l$.
Queda también determinado el prefijo canónico. En un par de filas $(A,Y)$ y su transformada $(R,B)$ por la recursión anterior, $L_{A,Y}(z,s)=L_{R,B}(z,s)$ en todo subintervalo. Si $K$ permanece constante allí se comprueba directamente. Si aumenta, el máximo de $A-Y$ en el intervalo es $K(s)$ y el de $R-B=A-Y-2K$ es $-K(z)$, alcanzado inmediatamente antes del primer aumento. Usando la identidad sucesivamente, hay un cruce óptimo desde $l$ a $l+1$ en algún instante de $[z,s]$ si y sólo si
$$
 A_l(z)+L_{R_{l+1:n}}(z,u)=A_n(u)
              \quad\text{para algún }u\in[z,s].
$$
En efecto, el óptimo con ese requisito es $A_l(z)+L_{A_l,Y_{l+1:n}}(z,s)$ y la última fila transformada es $A_n$. Bajo (F), en este test tampoco intervienen $u$ de la ventana. Se conoce el último cruce con ambos límites laterales, luego el prefijo por herencia. En $O_r$ el inicio de la canónica coincide con la canónica izquierda hasta $s$ por §2. Para un test acotado que sólo lee este prefijo y sus relojes se toma su esperanza condicional en las realizaciones regulares de la fibra, o cero si no las hay. En ellas el test es constante y el error en la ley original se acota por la masa irregular por dos veces la norma del test. Nunca se condiciona el cálculo de un puente a esa regularidad.

Si falla (F), hay $|u-s|\le H$ con $G_l(u)\le 6B_H+1$. Para justificar su interpretación, se anteponen a $Y_{l+1:n}$ dos copias de $A_l$, poniendo cada par simultáneo en orden decreciente de etiquetas. No pueden recogerse ambas por una cadena. La primera longitud RSK es $A_n(u)$ y la segunda $A_n(u)-G_l(u)$. En efecto la letra de la copia más alta se expulsa en el segundo instante de cada par, y las demás expulsiones son $R_{l+1:n}$ porque el primer perfil a la salida del par de filas es $A_l$. Cuando hay dos expulsiones en el mismo par, la primera tiene mayor etiqueta, de modo que la palabra expulsada equivale para el libre a anteponer $A_l$ a $R_{l+1:n}$. Por Greene hay dos cadenas disjuntas en ese sistema con peso total $2A_n(u)-G_l(u)$. En cada una se puede sustituir la parte de las copias por una cadena real de las primeras $l$ filas sin perder peso. Quedan disjuntas en marcas en las últimas $m$ filas de la cara. Se pegan al mismo sufijo óptimo desde $u$ en las filas $>r$. En $O_r$, $L-A_n(u)-C(u)\le K\sqrt H$ por cancelación de las pendientes en §2, incluida la unidad en $s$. Por tanto en la caja entera hay dos cadenas de déficit $\le b_H=K\sqrt H$ disjuntas en una banda fija de $\asymp m$ filas a distancia $\asymp m$ a la izquierda de $r$, por ejemplo el tercio central de las últimas $m$ filas anteriores. Llamemos $F_r(b_H)$ a esta existencia.

### 4. Retornos y marca de una ventana anterior

Sea $p_r=\Pr(O_r)$. Sea $\mathcal R(a,u)$ la existencia de una visita a $r$ a distancia temporal $\ge a$ de $s$ o de un corte privado sin tomar $r$ a esa distancia, con pérdida $\le u$ respecto del privado. Para $a$ creciente como potencia y $a\ll w_m$ con margen de potencia,
$$
 \Pr(O_r,\mathcal R(a,u))\le K\min(1,(u+1)/\sqrt a)\,p_r+O_A(\ell^{-A}).
                                                                    \tag{R1}
$$
Es [D, (PR)]. Para recordar la uniformidad, la celda de $s$ de longitud $a/4$ se sube mediante el reparto binomial en las dos vecinas, usando $C$ para una rival futura y $A$ para una pasada. El máximo privado sube exactamente en el desplazamiento y ninguna rival gana más. Se conserva el último cruce y la omisión, por el criterio de §2. El máximo privado en la región alejada exterior a las tres celdas queda fijo. También el máximo con última marca de $r$ en esa región futura, pues sólo consulta $C$ en esa última marca. Para la región pasada se usa la primera marca. En cada caso hay $O(1+u)$ repartos contribuyentes, por ser afín de pendiente uno el máximo privado en la celda. La regularidad de §2 da $\gtrsim\sqrt a/K$ incrementos de peso comparable, que respetan los pisos. Se suma en las celdas disjuntas en la imagen. La comparación de pesos se hace como en [Cua, (AR)] antes de exigir ninguna regularidad en las imágenes.

Cuando $b/s_m$ decrece como potencia,
$$
 \Pr(O_r,F_r(b))\le K(b+1)p_r/s_m+O_A(\ell^{-A}).                \tag{R2}
$$
En el tercio indicado se usa (Dur) y (Sep) en un bloque interior de altura comparable con $m$. Alguna de las dos cadenas está separada de la canónica en un corte de la malla. Se aplica (AC1) con portadora canónica y costo la omisión en $r$. Este razonamiento permite cualquier test canónico no negativo acotado por uno leído en un vecindario de radio $m/100$ de $r$, situado al mismo lado del corte, reemplazando $p_r$ por su media. Se puede cambiar la banda por otra de altura comparable y a distancia comparable a $m$ a uno u otro lado, ajustando el radio de lectura.
Cuando además $(u+1)/s_m$ decrece como potencia y $b\ge1$, se obtiene
$$
 \Pr(O_r,\mathcal R(a,u),F_r(b))
 \le K\frac{u+1}{s_m}\left(1+\frac b{\sqrt a}\right)p_r+O_A(\ell^{-A}).
                                                               \tag{R3}
$$
En la rival del retorno se toma el arco entre la última marca común en filas $<r$ y la primera común en filas $>r$, permitiendo extremos ficticios. En el retorno privado el tiempo de cruce está entre esas marcas. Si una queda a más de $m/100$ filas, hay cerca de $r$ un bloque de altura comparable a $m$ sin marcas comunes, y el argumento de (R2) con $u$ basta, olvidando $F_r(b)$. En otro caso se exige como test la omisión y la posibilidad de sustituir un tramo entre esas marcas con pérdida $\le u$ para realizar el retorno. Se permite cualquier pareja de marcas canónicas en el vecindario, con el cruce privado o la visita en el tramo modificado. Es local porque en la omisión $s$ es la primera marca de la canónica en filas $>r$, visible allí. Si al verificar una sustitución se omite parte del intervalo exterior, se completa el tramo con la canónica sin perjuicio del déficit. Todo éxito del test implica $O_r,\mathcal R(a,u)$. Así se usan (R2) con este test y después (R1) para su media. Esta prueba es la de [Eje, (Ret2)] con sólo el radio $m$.

### 5. Selección multiescala y test hacia atrás

Sea $Y_r$ un test de módulo $\le1$ que se lee en los relojes y la canónica hasta la fila $r-1-m$. Sea $X_r=c_r-\kappa_D{\bf1}_{O_r}$. Fijemos $\rho>0$ arbitrariamente pequeño. Se toman radios $H$ en una lista geométrica en exponentes, desde $\sqrt H_{\rm min}=\ell^\rho$ hasta
$$
 \sqrt H_{\rm max}=\ell^{-\rho}\min\{s_m,\ell^{1/4}M^{5/18}\},
$$
con cociente de raíces consecutivas $\le\ell^{2\rho}$ y longitud acotada según $\rho$. Se elige el radio más grande en que vale (F). El evento de elección es medible en $\mathcal D_H$ por anidamiento. Multiplicando por él la extensión condicional del test de §3 se obtiene un test $V_r$ de módulo $\le1$ legible en los datos de la ventana. Si el radio no es máximo, se llama $U$ al inmediatamente mayor. Entonces salvo excepción regular $|V_r|\le{\bf1}_{F_r(b_U)}$ en $O_r$. Para esa afirmación sólo se usa que la elección implica el fallo exterior a escala $U$, no que el test tenga valor constante en la totalidad de la fibra.

Para el radio máximo afirmamos
$$
 |\mathbb E X_r V_r|\le K\left(p_r/\sqrt H+(\sqrt H/s_M)^5\right)
                  +O_A(\ell^{-A}).                              \tag{E1}
$$
Para los restantes afirmamos
$$
 |\mathbb E X_r V_r|\le K\left((1+\sqrt{U/H})p_r/s_m+(\sqrt H/s_M)^5\right)
                  +O_A(\ell^{-A}).                              \tag{E2}
$$
Los tests se toman cero fuera de $O_r$ cuando hace falta.

**Prueba de las dos estimaciones.** En cada lado se aplica [03, (8)] a los umbrales $R$ pasado y $R-1$ futuro de (V), hasta un corte polilogarítmico que domine $c_r$ fuera de una excepción de potencia arbitraria. Para cero el factor es uno. Se usa (T) y se paga (P) sin peso. Los pisos se retiran y reponen según [03, §3]. El error por la cola de $q_R^\mu$ es despreciable por [03, §2]. Los dos factores se multiplican condicionalmente a los datos de §3 y los errores se suman porque son probabilidades. Detallamos los tres errores que dependen de la ventana y el test.

* El término $K H^{-1/2}$ se multiplica por $\mathbb E[{\bf1}_{O_r}|V_r|]$, a lo sumo $p_r$ o $K b_U p_r/s_m$ más la excepción por (R2).
* Si $j=J(H)\le u$ en alguna de las mitades, se tiene $\mathcal R(H/2,u+1)$ fuera de una excepción de potencia arbitraria. Si $I(H)=0$, se usa el cruce sin tomar $r$. Si $I(H)>0$, el intervalo que logra $T(H)$ debe contener una marca. Contiene entonces la última marca de $N$ hasta $H$, que dista al menos $H/2$ del origen salvo la ausencia de marcas en la segunda mitad. Ese fallo tiene probabilidad $\le e^{-H/2}$ antes de condicionar pues $s$ es privado. Este argumento no requiere una separación de derivas. Aplicando (R1) o (R3) a niveles diádicos de $1+j$ hasta $\sqrt H$ se acota $\mathbb E[{\bf1}_{O_r}|V_r|/(1+j)]$ por el primer término de (E1) o de (E2) más la excepción. Para $j>\sqrt H$ se usa el cálculo del punto anterior. Obsérvese que $u+1\le 3\sqrt H\ll s_m$ con margen de potencia en todos los usos.
* Cuando $j\ge R$ y el prefijo de [03, (4)] tiene longitud $>L=\lfloor H/\Lambda^{C_2}\rfloor$, en su última subida están $I=0$, $P-Q=R$. Es un cruce privado de pérdida $\le R+1$ a distancia $\ge L/10$ salvo excepción de potencia arbitraria por la regularidad de §2. Para pasar del mínimo hasta $H$ al físico, una modificación de la cola requiere una visita de pérdida $\le R+1$ a distancia $\ge H$ por (V). En ambos casos se usan (R1) o (R3) en el ambiente original. En $j<R$ ya se pagó el error trivial. Estas cuentas se aplican al indicador que se quitó, volviendo a poner los pisos antes de acotarlo en la ley original.

Al sumar las colas y usar (7) de [03] se obtienen (E1) y (E2). Los costos excepcionales se controlan por momentos polinómicos del total de marcas, eligiendo las potencias antes de truncar.
Si no se elige ningún radio, (R2) a escala mínima cuesta $K\ell^\rho p_r/s_m$ más la excepción. Usando $\sum p_r\le Kq$ por [01, §5] y
$$
 M(\sqrt H_{\rm max}/s_M)^5 \le C q\,\ell^{-1/4}M^{-5/18},
$$
resulta para todo $\epsilon'>0$, escogiendo $\rho$ suficientemente pequeño,
$$
 \sum_{r\in\mathcal J}|\mathbb E X_r Y_r|
 \le C_{\epsilon'}\ell^{\epsilon'} q\left(s_m^{-1}+\ell^{-1/4}M^{-5/18}\right).
                                                                    \tag{E3}
$$
No hay dependencia en la elección de los tests aparte de sus restricciones de lectura y tamaño.

### 6. Taylor y conclusión local

Sea $\widehat c_r$ el costo localizado en radio $\lfloor m/100\rfloor$ de [02, §2], con truncamiento $K_*$ suficiente, y $\xi_r=\widehat c_r-\kappa_D{\bf1}_{O_r}$. La prueba con el arco largo de §4 da $\sum\mathbb E|X_r-\xi_r|\le K q/s_m$. Sea $Z_j=\sum_{r\in\mathcal J,r\le j}\xi_r$, igual a cero antes del inicio. Para $a=\sqrt q$ y $\Phi(x)=\sqrt{a^2+x^2}$ se tiene $|\Phi'|\le1$, $0\le\Phi''\le1/a$. Taylor, sumado por filas, da
$$
 \mathbb E|Z_M|\le a+\sum_{r\in\mathcal J}\mathbb E[\xi_r\Phi'(Z_{r-1})]
                  +\tfrac1{2a}\sum_{r\in\mathcal J}\mathbb E\xi_r^2.
$$
La suma de segundos momentos es $\le Kq$ por el truncamiento y $\sum p_r\le Kq$. Cambiar el test por $Y_r=\Phi'(Z_{r-2m})$ cuesta en total $\le K\ell^{\epsilon'}q/a$, por (SP) en $2m$ filas y $\sum\mathbb E|\xi_r|\le Kq$, pagando las excepciones por el truncamiento. El nuevo test sólo requiere las filas hasta $r-1-m$, incluso con el radio de lectura adicional. Se reemplaza $\xi_r$ por $X_r$ y se aplica (E3). Cambiando asimismo la suma final,
$$
 \mathbb E\Big|\sum_{\mathcal J} X_r\Big|
 \le C_\epsilon\ell^\epsilon\left[\sqrt q+ q/s_m+q\ell^{-1/4}M^{-5/18}\right].
$$
Ahora $\sqrt q/s_m\lesssim M^{1/2}\ell^{-4/3}=o(1)$ y $\sqrt q\,\ell^{-1/4}M^{-5/18}\lesssim M^{2/9}\ell^{-3/4}=o(1)$ por $Y<8/3$. Esto prueba (CI). El argumento es uniforme para los parámetros indicados al inicio. No se extrapola a una caja elegida por la canónica. Para ese uso se pasa por la localización y (TRm) de [02, §2].

---

<a id="capitulo-05"></a>

## [05] Conteo interior por el perfil marcado

Reconstrucción de [Geo, §§1–6], [Cua, (CB5)–(CB8)] y [D, (C3)]. Se prueba el insumo de conteo requerido en [02, (I)] también por debajo de $M=\ell^{8/5}$. Se detalla la comparación de energía y se usa la repulsión cúbica incluso en la fibra mala inicial, sin estimar la ley condicional al pivote en esa fibra.

### 1. Ley, canónica y fuente de saltos

En la caja determinista de [04, §1], $V=M\lambda$, $\lambda\asymp\ell$, $D=\sqrt\lambda$, $q=M/\lambda$, $p=(1+D)^{-2}$ y $\ell^{1+c}\le M\le\ell^Y$, $Y<8/3$. Tomamos un intervalo $J$ de longitud al menos $M/2$ con márgenes $\ge\alpha M$, $c,\alpha>0$ fijos. Los relojes son independientes de Poisson de tasa uno. $N_J$ cuenta las filas de $J$ omitidas por la canónica inferior de último cruce. Escribimos $K$ por constantes polilogarítmicas en $\Lambda=\log(2+MV)$, que pueden variar. Probaremos
$$
 \mathbb E|N_J-p|J||\le K\sqrt q .                                      \tag{N}
$$
La prueba usa (Dur), la cota por fila de [01, §5], [M, Lemas 5.2 y 5.4], [113, (1)–(2)] y [07, §1] y RSK. Los errores de potencia arbitraria se entienden para cada potencia fija que se precise, eligiendo las constantes de las estimaciones previas. Totales de marcas y volúmenes tienen momentos de cualquier orden acotados por potencias de $\ell$.

En el corte temporal $z$ sean $A_i$ el libre de las filas $1,\ldots,i$ en el pasado y $C_i$ el de $i,\ldots,M$ en el futuro, usando intervalos de tiempo disjuntos. Con $A_0=0$, el perfil es $y_i=A_i-A_{i-1}$. La etiqueta es el menor índice que maximiza $A_i+C_i$, o cero si su altura pasada es cero. El máximo vale $L=L(V,M)$. En el sentido directo, el reloj $r$ aplica $T_r$ al perfil aumentando $A_i$ en uno para $r\le i<l$, con $l$ el siguiente incremento positivo tras $r$ o $M+1$. Al deshacerlo, si la etiqueta posterior es $r$, se recoge la marca y se va al último $h\le r$ con $y_h>0$ o a cero si no lo hay. Aquí $y$ es el perfil anterior. En otro caso se conserva la etiqueta.

Para comprobar la regla, todo óptimo que usa la marca alcanza $A_r+1+C_r$ y el primero que lo hace parte del primer índice de la meseta de $A_r$ hacia la izquierda. Si $r$ maximiza después y es el menor, ningún índice anterior a esa meseta podía ya alcanzar el óptimo sin la marca. Si la etiqueta posterior es distinta de $r$, su altura no aumentó, pues un índice elevado a su derecha es dominado por $r$. Un nuevo índice estrictamente menor que la etiqueta que empatara gracias a la marca requeriría que $r$ también maximizase después, a la derecha de la etiqueta. La meseta debería extenderse a la izquierda de la etiqueta y eso contradice la minimalidad de ésta, por monotonía de $C$. El código cero conserva la convención de arranque sin marca. Esta elección es la mínima en cada columna de la rejilla de la palabra, equivalente a posponer los cruces. La cadena elegida tiene $L$ marcas. El proceso marcado en tiempo inverso es markoviano. El pasado dado el perfil y todo el futuro tiene ley que depende sólo del perfil y las etiquetas anteriores se recuperan por la regla verificada. La etiqueta y los perfiles posteriores se determinan a partir del perfil y el futuro en el corte.

Se llama salto contado a una marca recogida. Sea $B=r-h$ su desplazamiento y $n_0=\lceil\Lambda^{12}\rceil$. Sumamos sólo por predecesores $h\in J$ y $B\le n_0$. Con
$$
 g_p(b)=(b-1)_+-2pb+p^2(b+1),\qquad Y_J=\sum g_p(B)
$$
se tiene
$$
 \mathbb E|N_J-p|J|-Y_J|\le K(1+q M^{-1/3}).                         \tag{1}
$$
En efecto, salvo fallo de potencia arbitraria, los saltos y los tramos inicial y terminal sin marca tienen longitud a lo sumo $n_0$. Si no, se puede colapsar a duración cero un bloque de $n_0$ filas de una geodésica, contradiciendo (Dur) en ese tamaño. Si en (Dur) se ha aumentado la potencia inferior de logaritmo, se aumenta también la de $n_0$ en toda esta nota. Los interiores de los saltos cuentan las omisiones y los saltos positivos particionan las distancias recorridas. Así las sumas de $(B-1)_+$ y de $B$ difieren de $N_J$ y de $|J|$ respectivamente en $O(n_0)$ por los bordes. El número de marcas contadas difiere del recogido en $J$ en a lo sumo dos, por monotonía de las filas. La restricción canónica es libre entre sus propios cortes. Su duración difiere de $\lambda |J|$ en $O(K\lambda M^{2/3})$ por (Dur). Por [113, (1)], simultáneamente en los cortes comparables por encierro entre tiempos enteros, su peso es $(\lambda+2D)|J|+O(K\lambda M^{2/3})$. Esto da (1) usando $p^2(1+\lambda+2D)=p$.

### 2. Energía y traslado a pivotes

Sea $\mu_z$ la ley del estado marcado $Z_z$. Las aristas en tiempo inverso tienen conductancias $J_z(v,w)$ dadas por masa inicial por tasa, con canales de reloj distinguidos. La fórmula de Mecke las calcula insertando una sola marca en $z$, sumando la ley de los medios pasado y futuro ordinarios para los que esa inserción da la arista. Definimos
$$
 \mathcal E_z(f)=\tfrac12\sum_{v,w}J_z(v,w)(f(w)-f(v))^2,\qquad
 \|b\|_{-1,z}^2=\sup_f(2\langle b,f\rangle_{\mu_z}-\mathcal E_z(f)).
$$
Para una fuente de densidad $b_z$ se tiene
$$
 \mathbb E\left(\int_0^V b_z(Z_z)\,dz\right)^2
          \le 2\int_0^V\|b_z\|_{-1,z}^2 dz.                       \tag{2}
$$
En el sentido en que corre el proceso, sea $u$ la esperanza dada la posición presente del integral restante. El integral acumulado más $u$ es una martingala. La isometría de sus saltos iguala la izquierda con el segundo momento inicial de $u$ más $2\int\mathcal E_z(u_z)dz$. Abriendo el cuadrado e integrando primero hacia el futuro del proceso, la misma izquierda es $2\int\langle u_z,b_z\rangle_{\mu_z}dz$. El supremo por múltiplos de $u$ y Cauchy–Schwarz dan (2). Se puede localizar en subintervalos interiores y conjuntos finitos de estados, tomando luego límites. En efecto, el conteo de saltos está dominado por el total de marcas, su compensador es de segundo momento finito por la isometría, y los integrales de módulos de las fuentes usadas se mayoran por éste multiplicado por constantes dependientes de $M,V$. El proceso es puro salto con canales absolutamente continuos en tiempo por Mecke. En subintervalos interiores las tasas por estado de masa positiva son localmente acotadas por la continuidad y positividad de esa masa. La martingala de esperanza condicional del integral terminal es cuadrado integrable y su variación cuadrática se obtiene de los saltos de $u$.

La diferencia de $Y_J$ con el integral de su tasa de recompensa cuesta en segundo momento
$$
 \mathbb E\sum g_p(B)^2\le C p^4\mathbb E L+C p^2 M+Kq\le K q .       \tag{3}
$$
Para $B\ge2$ se carga una fila omitida distinta en $J$ ampliado en $n_0$, usando [01, §5]. Alternativamente se puede omitir la referencia a [01] en esta cuenta. Por el pivote que sigue y Mecke la media de tales saltos es $\le n_0\int W_2\,d\nu_z dz\le Kq$ por el cálculo de $W_2$ en (11) y (12), independiente de (3), como se detalla en [08, §5]. Los desplazamientos unitarios son a lo sumo $M$. Se usa $\mathbb E L\le V+2\sqrt{VM}$ por [M, Cor. 5.3].

En un corte ordinario fijamos $h\in J$, $y_h>0$, y exigimos que la inserción en $h$ seleccione la etiqueta $h$. Llamamos pivote a este evento y $d\nu_z$ a la ley ordinaria restringida a él, sumada sobre $h\in J$. Su masa integrada es a lo sumo $\mathbb E L$. Escribimos $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$ y $W_j={\bf1}_{\{U_j=V_j=0\}}$. Para $0\le b\le n_0$, la inserción en $h+b$ da un salto contado de predecesor $h$ precisamente en el pivote con $W_b=1$. La meseta pasada es necesaria para ese predecesor y la futura para ganar estrictamente al índice $h$ si $b>0$. En ellas, las restricciones restantes son iguales para las dos inserciones. Por tanto la conductancia $w_b$ a perfil y $h$ fijos es a lo sumo $w_*=w_0$.
En la acción de la tasa sobre un test $f$ se puede reemplazar $f(T_{h+b}y,h+b)$ por $f(T_hy,h)$ al costo integrado en norma dual cuadrática de $Kq$. Se pasa por $(y,h)$ mediante las dos aristas reales. Por Cauchy–Schwarz y la identificación de las aristas por perfil, etiqueta y canal, el costo por familia es a lo sumo
$$
 C\sum_{b\ge1} w_b g_p(b)^2+C(\sum_{b\ge1} w_b g_p(b))^2/w_*
 \le C(1+n_0)\sum_{b\ge1}w_b g_p(b)^2 .
$$
Se omiten familias de masa cero. Se integra y usa (3) por Mecke. La tasa trasladada actúa por
$$
 \int W f(T_hy,h)\,d\nu_z,\qquad W=\sum_{b=0}^{n_0}g_p(b) W_b,\qquad
 |W|\le K(p^2+p W_1+W_2).                                         \tag{4}
$$
Al tratar otros pesos en lugar de $W$ se usará su densidad sobre el mismo estado marcado. La cota en media del módulo del integral temporal se obtiene integrando el módulo del peso contra $d\nu_z\,dz$.

### 3. Comparación con dos caminos confinados

Las dos palabras de marcas independientes del corte, la futura leída invirtiendo filas y tiempo, producen por RSK patrones de Gelfand–Tsetlin independientes $\lambda^{+,i},\lambda^{-,i}$. El nivel $i$ corresponde a las primeras $i$ letras de cada alfabeto ordenado. Sus primeras partes son $A_i,C_{M-i+1}$. Cada patrón es uniforme dado el nivel máximo, porque todas las palabras de la misma longitud tienen el mismo peso y los tableaux de registro posibles sólo dependen de la forma. Para $n\ge n_0$, $h+n<M$, fijamos como exterior $\mathcal O_n$ todas las partes salvo las primeras correspondientes a $U_j,V_j$ con $1\le j<n$, fijando en particular $X=U_n,Y'=V_n$. En una fibra de masa positiva bajo $\nu_z$ la ley es uniforme sobre los dos recorridos no decrecientes desde $0,0$ con esos extremos y restricciones
$$
 U_j\ge \alpha_j=\lambda_2^{+,h+j+1}-A_h,\quad
 V_j\le \beta_j=C_h-\lambda_2^{-,M-h-j+2},\quad U_j\le V_j+1.          \tag{5}
$$
Las dos primeras son las de entrelazamiento. La última se debe al pivote, que exige $A_i+C_i\le A_h+C_h+1$ a la derecha, y $A_i+C_i\le A_h+C_h$ a la izquierda. Donde la inserción eleva $A_i$ a la derecha, la restricción más fuerte ya vale por monotonía de $C$ y constancia de $A$. La condición del extremo $X\le Y'+1$ está incluida.

Para toda familia exterior de fibras retenidas y un peso $b$ centrado en cada una, la densidad $\mathcal B$ de su acción como en (4) satisface
$$
 \|\mathcal B\|_{-1,z}^2
 \le C n\int_{\rm retenidas}(3+n+X+Y')^2\mathbb E_n(b^2)\,d\nu_z .      \tag{6}
$$
Aquí $\mathbb E_n$ es la media en la fibra. Se detalla la prueba de [Geo, (4)–(5)], incluida la contracción por torres de Wilson.

**Poincaré.** Sea $\Omega$ el conjunto de (5), con extremos fijos. Su grafo cambia una suma parcial en una unidad. Para una función $F$ sobre ese grafo,
$$
 \operatorname{Var}_\Omega F\le
 C(3+n+X+Y')^2|\Omega|^{-1}\sum_{v\sim w}(F(v)-F(w))^2 .              \tag{7}
$$
Representamos los dos caminos norte-este desde $(-1,0),(-2,2)$ hasta $(n-2,X),(n-3,Y'+2)$ poniendo los pasos horizontales de índice $j$ en las alturas $U_j,V_j+2$. En las abscisas comunes la altura máxima del tramo vertical inferior y la mínima del superior se comparan con el mismo $j$, así que la disjunción equivale al orden de (5). Tras girar, la diagonal $d=x+y$ es el argumento y $a=y-x$ es la altura. Son dos caminos de pasos $\pm1$ con separación al menos dos en las diagonales comunes. El superior comienza una diagonal más tarde y termina en la misma o más tarde. La condición de piso de la curva inferior es una barrera fija inferior en estas coordenadas. En efecto, para caminos con iguales extremos el orden diagonal equivale al orden de las alturas de los pasos horizontales, y se puede usar el menor recorrido compatible con ese piso solo. Análogamente se obtiene una barrera superior fija. Se mantienen los extremos fijos de cada camino. El conjunto es cerrado por mínimo y máximo, luego tiene extremos ordenados.

En cada camino y diagonal interna se intenta a tasa uno por signo subir un valle o bajar un pico en dos unidades de altura girada. Si lo impide el otro camino se mueven los dos a tasa $1/2$, cuando el movimiento conjunto respeta paredes y extremos. Si un valle inferior está a distancia dos del superior, éste también es valle cuando tiene ambos vecinos, pues los vecinos deben mantener separación dos. Vale el enunciado análogo para el pico superior. El movimiento doble inverso se inicia en el otro camino y tiene la misma tasa. La medida uniforme es reversible.

Se acoplan dos configuraciones ordenadas con los mismos intentos y la misma moneda para el caso doble. Para subir importa sólo la igualdad de la altura en la diagonal modificada. Si el intento en la configuración menor es un valle, en igualdad de altura también lo es en la mayor. Un movimiento simple permitido abajo sigue permitido arriba, por orden del otro camino. En el caso doble, arriba puede quedar libre el movimiento de la curva iniciadora. Si la curva llevada tenía también igualdad, las dos alturas en la mayor coinciden con las de la menor y se mueve la misma pareja, pues el valle necesario existe y las paredes son fijas. Esto último se aplica asimismo si sólo se suponía igualdad en la curva llevada, ya que fuerza la de la iniciadora por separación. Las bajadas se comprueban al revés. Se conserva el orden.

En cada diagonal la deriva de la **suma** de las alturas es la suma de los laplacianos discretos de los caminos que allí tienen sitio interior, salvo intentos suprimidos por fronteras fijas. En efecto una torre permitida tiene impacto cuatro a tasa $1/2$ en lugar de dos a tasa uno. Para dos configuraciones acopladas, la corrección por supresión sólo disminuye la deriva de la diferencia mayor menos menor. Un intento ascendente suprimido en la menor por pared propia también lo está en la mayor, pues la altura ya es máxima allí y los vecinos conservan el valle. Si se suprimió por pared o extremo del camino llevado, las dos alturas en la diagonal son forzosamente iguales entre configuraciones y el intento también está suprimido en la mayor. Se razona simétricamente al bajar. Prolongando las diferencias por cero a las diagonales ajenas y a los extremos, omitir laplacianos en extremos fijos sólo disminuye la cota superior, pues allí son no negativos.

Por tanto el valor esperado de la diferencia total ponderada con el primer seno de Dirichlet en el intervalo de todas las diagonales, con ceros justo afuera, decrece al menos a tasa $c/(3+n+X+Y')^2$ por suma por partes. Para esta fibra finita domina, salvo una constante dependiente de la fibra, la probabilidad de no coalescencia de los extremos. Se obtiene irreducibilidad y la misma cota inferior de brecha espectral aplicando el decaimiento a cada autofunción no constante cuando el tiempo tiende a infinito. Una torre doble se descompone en dos giros simples, primero el del camino libre. La arista simple fija la diagonal y la curva, quedando un número universal de elecciones de dirección y posición en la torre. Por Cauchy–Schwarz la forma de torres se domina por una constante por la de las aristas simples. Esto demuestra (7).

**Proyección a las aristas reales.** Se usa (7) con $F=f(T_h y,h)$. Para $X=0$ el test es constante, pues el nivel del primer incremento positivo después de $h$ está fijado fuera o no existe. Con $X>0$, $T_h$ eleva primeras partes desde $h$ hasta justo antes del primer incremento positivo en $h+j_0$, $1\le j_0\le n$. Conserva el entrelazamiento y el nivel máximo, por tanto también la masa del patrón, y es inyectiva fijado $j_0$. Cambiar el futuro deja el test fijo. Para la subida de un $U_i$ en uno se tenía $U_i<U_{i+1}$. Tras $T_h$, la altura en $h+i$ es $A_h+\max(1,U_i)$. Si $U_i=0$ ambas imágenes coinciden. Si $U_i>0$, el reloj $h+i$ sobre la imagen inferior $x=T_h y$ da exactamente la superior y se detiene en la fila siguiente. Con el mismo futuro, la etiqueta superior sigue en $h$ por el pivote, y deshacer el reloj conserva $h$. La masa de patrones que usan esa arista es a lo sumo $n$ veces su conductancia real $\Pr(y=x)\Pr(\text{etiqueta tras }T_{h+i}x\text{ igual a }h\mid x)$ por la multiplicidad de la inversión. El extremo marcado y el canal fijan $h,i$. Así, al integrar en las fibras, la suma normalizada de cuadrados de diferencias del test es $\le C n\mathcal E_z(f)$. Aplicando Cauchy–Schwarz a la suma de covarianzas condicionales, con el diámetro de (7) en el factor del peso, y optimizando en $f$, se obtiene (6).
### 4. Volumen de tubos malos

Se toman $n=2^i n_0$ hasta el último $n_*\le M^{1/3}$. $G_n$ es el evento exterior
$$
 \begin{split}
 |X-nD|+|Y'-nD|&\le K_1 D a_n,\qquad a_n=\sqrt{n\Lambda}+\Lambda,\\
 \alpha_j&\le j X/n-K_2 D a_n,\qquad
 \beta_j\ge j Y'/n+K_2 D a_n\qquad(1\le j<n),
 \end{split}                                                       \tag{8}
$$
donde $K_1,K_2$ son constantes, tomadas en ese orden. Probaremos
$$
 p^2\int_0^V\nu_z(G_n^c)dz\le K q n^{9/2}M^{-5/3},\qquad
 \int_0^V\nu_z(G_{2n}\cap G_n^c)dz=O_A(\ell^{-A}).                 \tag{9}
$$

**Pendientes.** El pivote implica $A_h+C_h\ge L-1$. Empalmando en $h$ y usando (Dur) en $h-1,h$ filas, basta el corredor determinista $|z-h\lambda|\le K\lambda M^{2/3}$. En él, salvo excepción de potencia arbitraria en la ley ordinaria, se tiene
$$
 |U_j-jD|+|V_j-jD|\le C_A D a_n,\quad -1\le j\le 2n+3 .              \tag{10}
$$
Basta un corte fijo antes de integrar. Para dar los detalles del rango, la comparación de [Geo, §2] en un prefijo de $i\asymp M$ filas de tiempo $z$ usa una fila fuente de tasa $1+\delta$ y huecos iniciales independientes geométricos de media $1/\delta$. A tiempo $z$ los huecos siguen siendo producto de esa ley por el balance directo de [M, Lema 5.2]. Con
$\delta_\pm=(1\pm e)\sqrt{i/z}$, $e=C\sqrt\Lambda\,i^{-1/4}$, el terminal estacionario tiene media
$$
 (1+\delta_\pm)z+i/\delta_\pm
 =z+2\sqrt{zi}+ e^2\sqrt{zi}/(1\pm e)
$$
y desvío $\le C_A\sqrt z\Lambda$ por las dos colas de Poisson y de suma geométrica, sin suponer independencia de la fuente al final. Para el signo más, las rutas que salen de alturas iniciales en una fila $j$ tienen peso a lo sumo $z+2\sqrt{zi}+C_A'\sqrt z\Lambda$, por [M, Lema 5.4] y
$j/\delta_++2\sqrt{z(i-j+1)}\le2\sqrt{zi}+\sqrt{z/i}$. Para el signo menos, las rutas por la fuente hasta $u$ tienen la misma cota por la versión de sufijos y $\delta_-u+2\sqrt{(z-u)i}\le2\sqrt{zi}$. La prueba de 5.4 por Chernoff y malla permite cualquier potencia al cambiar la constante. Al elegir $C$ grande, las salidas óptimas quedan forzadas a la fuente para más y al eje de alturas para menos. Usando más con $i=h+j$ y menos con $i=h$, los cruces con los libres a $h$ y $h+j$ respectivamente y el intercambio de colas encierran $U_j$ entre sendas sumas de $j$ huecos. Estas tienen error $\le C_A D(\sqrt{j\Lambda}+\Lambda)$ sobre $j/\delta_\pm$. Cambiar la media de cada hueco a $D$ agrega en unidades $D$ a lo sumo
$$
 C_A(n\sqrt\Lambda M^{-1/4}+n^2/M+nK M^{-1/3})=O_A(a_n).
$$
Se refleja para el futuro. En $j=-1$ se toman $U_{-1}=A_{h-1}-A_h$ y $V_{-1}=C_h-C_{h-1}$ y se aplica la comparación en los niveles $h-1,h$. Esto cubre en particular el techo $A_{h-1}+C_h$ de la barrera $\beta_1$. Aquí se usa $n\le M^{1/3}$ y $h$ interior, sin exigir $n<D$. Por (10) se elige $K_1$. La diferencia de cuerdas en índices comunes de $n,2n$ es a lo sumo $C_A D a_n$. Como $a_{2n}-a_n=(\sqrt2-1)\sqrt{n\Lambda}$, elegir $K_2$ grande implica la segunda parte de (9).

**Techo y brecha.** Un fallo restante de (8) implica por (5), (10) una brecha de las dos primeras longitudes $\le H=K D\sqrt n$ en uno de $O(n)$ niveles contiguos. Para una brecha en el pasado hasta $i$, sea $Z_i(v)=A_i(v)+C_{i+1}(v)$. Para una en el futuro desde $i$ se usa $A_{i-1}(v)+C_i(v)$. En ambos casos las dos caras usan filas disjuntas y las pendientes de (10) se cancelan, de modo que
$$
 Z_i(v)\le L\le Z_i(z)+H
$$
para todo $v$, aumentando $K$. Se mantiene sólo este techo y la brecha. El centro $z$ está en el corredor de $i$ pues $n\ll M^{2/3}$. La brecha cuesta $K(H/s_M)^3$, $s_M=DM^{1/3}$, por [113, (2)] con la unidad de escalera. En las dos semiventanas de longitud $c_\alpha s_M^2$ desde $z$, se fijan las puntas y pisos de las dos primeras líneas de la cara de la brecha y de la primera de la opuesta. Sus incrementos de punta en la orientación creciente se separan de $(1+1/D)c_\alpha s_M^2$ en a lo sumo $K s_M$ fuera de una excepción por [113, (1)] y Taylor. Se quitan los pisos por FKG para el techo decreciente en las alturas físicas, manteniendo el orden de las dos primeras. Reflejando la opuesta, las tres líneas deben ordenarse con diámetro $\le 2H+O(1)$ en el centro y $\le K s_M$ lejos. El cociente de [R, (2)] en cada mitad cuesta $K(H/s_M)^2$, tal como en [04, §2, (P)]. Las mitades son independientes dados los datos revelados y las condiciones de puntas son exteriores. Esto da $K(H/s_M)^7$ por nivel. El volumen de corredores es $\le K\lambda M^{5/3}$, lo que prueba la primera parte de (9).

**Inicio sin pivote en las fibras malas.** Afirmamos
$$
 \int_0^V\int_{G_{n_0}^c}|W|\,d\nu_z dz\le Kq M^{-1/3}.             \tag{11}
$$
Por (4) y (9), los términos con $p^2,pW_1$ cuestan $\le Kq\ell M^{-5/3}$, suficiente. Para $W_2$ trabajamos dentro del corredor a corte y fila fijos. Quitamos el pivote. Por (10) y la repulsión cúbica sin techo en $O(n_0)$ niveles, la probabilidad ordinaria de $G_{n_0}^c$ es $\le K/M$. En particular esta estimación vale sin exigir $X\le Y'+1$, condición que **no** forma parte de (8). Se descartan antes las pendientes atípicas de los extremos, a costo de potencia arbitraria.

Condicionados los exteriores ordinarios, las dos curvas son independientes, con sólo su piso o techo propio. El piso del pasado sólo reduce la probabilidad de $U_2=0$ por FKG y la cuenta sin piso la acota por $Kp$, pues $X\asymp n_0 D$. En el futuro, $g=C_h-\lambda_2^{-,M-h+1}$ es exterior y todos los techos son al menos $g$. Agregar la condición $V_{n_0-1}\le g$ aumenta la probabilidad de $V_2=0$ por FKG y deja una tupla ordenada uniforme de $n_0-1$ posiciones entre $0$ y $a=\min(g,Y')$. Estas aplicaciones de FKG valen para las leyes uniformes sobre retículos de secuencias no decrecientes con barreras fijas, cerrados por mínimo y máximo. La cuenta de los dos ceros es
$$
 \frac{(n_0-1)(n_0-2)}{(a+n_0-1)(a+n_0-2)}.
$$
Si $g\ge D$ cuesta $\le Kp$, que se multiplica por $Kp$ y la probabilidad exterior $\le K/M$. Para $g<D$ se usa $K/(1+g)^2$ y se olvida el fallo del tubo. Por [113, (2)], $\Pr(1+g\le d)\le C d^3/(MD^3)$, de modo que la suma diádica sobre $d\le 2D$ da $\mathbb E[{\bf1}_{g<D}/(1+g)^2]\le C/(MD^2)$. Junto al pasado se paga otra vez $\le Kp^2/M$. Al multiplicar por el volumen $K\lambda M^{5/3}$ se obtiene (11).
### 5. Cancelación y suma

Se pone $S_n=\mathbb E_n W$, notación local a esta sección. En $G_n$ afirmamos
$$
 \mathbb E_n W_j\le Cp^j\quad (j=1,2,3),\qquad |S_n|\le Kp^2/n.       \tag{12}
$$
Primero se quitan las dos paredes individuales de (5), manteniendo el orden. El número de pares antes de imponer el orden es $\binom{X+n-1}{n-1}\binom{Y'+n-1}{n-1}$. Después se resta
$\binom{X+n-2}{n}\binom{Y'+n}{n-2}$ por intercambio de colas al primer encuentro en la representación de §3. El cociente del segundo conteo total (ya restado) por el primero es
$$
 H_n=1-(1-1/n)f_n,\quad
 f_n=\frac{X(X-1)}{(Y'+1)(Y'+2)}
          \left(1+\frac{Y'+1-X}{X+n-1}\right).
$$
Para $X\ge2$ y $e=Y'+1-X\ge0$ vale $f_n\le (X-1)/(X+e+1)$, por lo que $H_n\ge1/n$. Además $n|H'_n|\le C H_n$, tratando $n$ como real con totales fijos. En efecto $f_n/n\le H_n$ y la contribución restante está acotada por $nX(X-1)e/[(X+e)(X+e+1)(X+n-1)^2]\le C(1-f_n)$. En $G_n$ se tiene $X,Y'\asymp nD$. Al exigir los $j$ ceros iniciales se reemplaza $n$ por $n-j$ en los conteos. Para $j=1,2,3$ se obtiene
$$
 \Pr(W_j=1\mid\text{orden, sin paredes})=
 v^j(1+O(1/n)),\quad
 v=\frac{n^2}{(n+X)(n+Y')},\qquad
 |v-p|\le Cp\sqrt{\Lambda/n}.
$$
Las paredes modifican esa ley en variación total en una potencia arbitrariamente pequeña. Para una curva sin restricciones con total $X$, el valor en $j$ se representa por $\operatorname{Bin}(X,Q_j)$ con $Q_j$ la estadística de orden $j$ de $n-1$ uniformes independientes, por las separaciones uniformes de Dirichlet. La desigualdad binomial para las estadísticas de orden y la de Hoeffding condicional, seguidas de la unión en $j$, controlan las desviaciones mayores que $K_2 D a_n$ con cualquier potencia, eligiendo $K_2$ suficientemente grande. Se procede igual con $Y'$ y se divide a lo sumo por $H_n$. Así, por $g_p(1)=-2p(1-p)$, $g_p(2)=1+O(p)$ y (4),
$$
 S_n=p^2-2pv+v^2+O(K(p^2/n+p^3)).
$$
Los términos de índice $\ge3$ se acotan por $K W_3$. Como $n\le M^{1/3}\le\ell$, esto prueba (12).

En $G_{n_0}$ se reemplaza $W$ por $X_0$, su proyección sobre el exterior y toda la primera curva pasada. La acción en (4) queda intacta. Se tiene $\mathbb E_{n_0}X_0^2\le K p^3$. Para $pW_1$ esto sigue de Jensen y (12). La proyección de $W_2$ es de media $\le Cp^2$ y está acotada por $Kp$, pues dado el pasado se puede quitar por FKG la restricción creciente $V_j\ge U_j-1$ para acotar por arriba los dos ceros. El techo solo cambia la cuenta libre en un error de potencia arbitraria por (8). Por (6), el costo integrado en norma dual cuadrática de $G_{n_0}(X_0-S_{n_0})$ es $\le K V\lambda n_0^3 p^3\le K q$, usando $G$ también para su indicador. El resto inicial se pagó en (11).

Como los exteriores decrecen bajo $\nu_z$, para cada paso
$$
 G_n S_n-G_{2n}S_{2n}
   =G_{2n}(S_n-S_{2n})+G_n(1-G_{2n})S_n-(1-G_n)G_{2n}S_n .
$$
El primero está centrado en cada fibra de $2n$. Por (6), (9) y (12), cuesta en norma dual cuadrática integrada
$$
 K V\lambda n^3 p^4/n^2+O_A(\ell^{-A})\le K q n/\ell .
$$
En efecto en la excepción de herencia se usa la cota bruta $K$ y los extremos de $G_{2n}$. El segundo cuesta en primera media $\le K q n^{7/2} M^{-5/3}\le K q M^{-1/2}$ por (9) y (12). El último es despreciable por (9). El término terminal $G_{n_*}S_{n_*}$ cuesta $\le K V p^2/n_*\le K q M^{-1/3}$ por la masa integrada de los pivotes. Sumando las normas por (2), junto con (1), (3), (4) y (11), se obtiene
$$
 \mathbb E|N_J-p|J||\le K(1+\sqrt q+q M^{-1/3}).
$$
La última contribución dividida por $\sqrt q$ es $M^{1/6}\lambda^{-1/2}=o(1)$, lo que prueba (N).

### 6. Consecuencia para la inducción

Uniendo (N), [04, (CI)] y [03, (13)], se tiene en estas cajas deterministas
$$
 \mathbb E\left|\sum_{r\in J}c_r-|J|v(\lambda)\right|
 \le C_\epsilon\ell^\epsilon\sqrt q+O(M/\lambda^2).
$$
El segundo error dividido por $\sqrt q$ es $O(M^{1/2}\lambda^{-3/2})=o(1)$. Es exactamente [02, (I)], pues el cociente $\lambda/\ell$ está en un compacto. No se ha tomado ningún supremo aleatorio en esta cuenta. El coeficiente de segundo orden se necesita para $Y>2$. Las restricciones a $Y<8/3$ en este cierre proceden de [04] y [02]. Los cálculos del conteo admiten por sí solos $Y<3$.

---

<a id="capitulo-02"></a>

## [02] Amplificación por bloques y ahorro colectivo

Esta nota prueba una implicación a partir de insumos locales explícitos. Separa las visitas simultáneas del cálculo de Palm. El orden lógico no utiliza (Hip), (Caja), (Sub), (Glob+) ni sus extensiones de [Eje]. En particular no supone una estimación a extremos móviles para el defecto de visitar toda una caja.

### 1. Teorema de comparación e insumos

Relojes de Poisson independientes de tasa uno en una ventana de altura y duración a lo sumo $\ell^P$, con $P$ fijo. Las estimaciones simultáneas incluyen franjas consecutivas y ambos extremos temporales, con la convención $(x,y]$ y límites laterales. Se puede ampliar la ventana en un factor fijo. En una caja de $H$ filas, duración $H\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$, ponemos
$$
 q_H=H/\ell,\quad s_H=\sqrt\ell H^{1/3},\quad w_H=s_H^2,
 \qquad v(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}.
$$
Las tres escalas se miden con $\ell$ para todas las subcajas. El centro se calcula en la pendiente verdadera. Basta $|v|\le C/\ell$, $v\ge0$ y $|v'|\le C/\ell^2$ en los rangos usados. $K$ permite factores polilogarítmicos con exponentes fijos. Escribimos «simultáneamente» si la probabilidad de excepción es $O_A(\ell^{-A})$ para cada $A>0$, ajustando constantes. Las medias se refieren a cajas o celdas deterministas y son uniformes en los parámetros indicados.

$L$ es el libre. En cada caja $c_r$ es la pérdida individual por visitar la fila $r$, cero en fila vacía, $S_I=\sum_{r\in I}c_r$ y $D_I$ es la pérdida de imponer todas las visitas a $I$, infinita si es inviable. Un superíndice de caja indica que se calculan los objetos en ella. $I$ es un intervalo de filas, incluso vacío. Para un tramo de una cadena escribimos $\operatorname{def}$ para la pérdida contra el libre entre sus propios cortes. La suma de las pérdidas de restricciones a franjas disjuntas es a lo sumo la pérdida global por sustitución simultánea.

Fijemos $0<\xi\le 5/6$ y $1<Y<1+2\xi$. Utilizamos los siguientes insumos.

1. [08, §§2–5] para (Dur), (Sep), (SP) y (AC1), con (AC1) sólo para costo uno o costo canónico en una cara, y las cotas libres de la prueba de (Dur). Usamos [02, §2, (TRm)] para puntajes locales canónicos y el empalme de [Def, §4.1] con [07, (B3)] para un intervalo interior de visitas.
2. **Costo a extremos fijos.** Para cada $\zeta>0$, $\epsilon>0$, $\ell^{1+\zeta}\le H\le\ell^Y$, intervalo $J$ con márgenes de proporción fija y $|J|\ge H/2$,
$$
 \mathbb E|S_J-|J|v(\lambda)|\le C_{\epsilon,\zeta}\ell^\epsilon\sqrt{q_H}.        \tag{I}
$$
Sólo se pide la primera media. Su verificación se separa de la inducción. También se usa $\Pr\{\pi\text{ omite }r\}\le K/\ell$ en el interior, como en [01, §5], para la canónica inferior de último cruce.
3. **Arcos cortos.** Con la descomposición (Arc) de [Eje, §8], para los mismos $H,J$,
$$
 \mathbb E\sum_{e:\,j-i\le2\ell}(S_e-d_e)_+
 \le C_{\epsilon,\zeta} q_H\ell^{-\xi+\epsilon}.                  \tag{A}
$$
Se toma cero en caso inviable. [01, (5)] da el insumo con $\xi=5/6$. La versión con $\xi=3/4$ procede de [Eje, (ChP)] a alturas $\ge\ell^{9/5}$. Para alturas menores basta la misma prueba cuando los márgenes superan $20\ell$, lo que sucede aquí.

**Teorema.** Bajo estos insumos, para todo $\epsilon>0$, simultáneamente para $\ell\le H\le\ell^Y$, todas las cajas de pendiente comparable y todos los intervalos $I$,
$$
 \boxed{\quad S_I-|I|v(\lambda)\le \ell^\epsilon\sqrt{q_H},
 \qquad |I|v(\lambda)-D_I\le \ell^\epsilon\sqrt{q_H}.\quad}          \tag{U}
$$
Para una caja determinista de altura entre $\ell^{1+\zeta}$ y $\ell^Y$ y $J$ interior como arriba, el ahorro de arcos de longitud mayor que $2\ell$ satisface
$$
 \mathbb E\sum_{e:\,j-i>2\ell}(S_e-d_e)_+
       \le C_{\epsilon,\zeta} q_H\ell^{-5/6+\epsilon}.             \tag{L}
$$
La inducción prueba primero una forma de (L) con holgura según $Y$. El parámetro $\epsilon$ podrá hacerse arbitrariamente pequeño.
### 2. Medias en celdas interiores

**Lema de transferencia.** Sean $M\ge\ell^c$, $c>0$ fijo, $\lambda\asymp\ell$, en la ventana polinómica, y $J_*$ un intervalo de filas con márgenes $\ge\alpha M$, $\alpha>0$ fijo. Se incluyen en $J_*$ todos los vecinos leídos. Sea $Z$ un puntaje no negativo, acotado por un polinomio fijo, de las marcas de la canónica en $J_*$ y de los relojes de esas filas, con la misma regla en cada recorte. Se mantienen fijos los parámetros, el centro, el tope y las convenciones si faltan anclas. Los datos de reloj se pueden tomar en una ventana determinista común. Se supone medible el supremo, como ocurre con los ensayos sobre las listas finitas de marcas y lados de los cortes. Para celdas deterministas $U,V$ de ancho $\le w_M$ y diferencia de centros $M\lambda+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x\in U,y\in V} Z(\pi_{x,y})
 \le K_B \sup_{\rm det}\mathbb E Z(\pi_{x',y'})+O_A(\ell^{-A}).
 \tag{TRm}
$$
En la derecha bastan las cajas a puntas deterministas de los recortes descritos abajo. Tienen altura $M'\in[(1-\alpha/4)M,M]$, márgenes $\ge\alpha M/2$ alrededor de $J_*$ y duración $M'\lambda+O_{\log}(w_M)$. Se permiten celdas iniciales de longitud $K w_M$ por cobertura. Se obtienen los ensayos de probabilidad usando indicadores.

**Prueba.** En la rejilla dirigida de columnas de marcas, intercalando columnas vacías, mínimo y máximo de las etiquetas preservan la suma de pesos. La canónica inferior puede tomar simultáneamente las etiquetas mínimas, con cambios de fila lo más tarde posible. Es hereditaria entre vértices por sustitución. Refinar por columnas vacías conserva las marcas recogidas. Los encuentros en pasos verticales cuentan subdividiendo la arista si hace falta. El mismo argumento de envolventes ordena las canónicas al mover sus dos extremos en el mismo sentido.

Se permiten $d=\lceil\Lambda\rceil$ recortes de $h=\lfloor\alpha M/(8d)\rfloor$ filas en cualquiera de los bordes. Cada paso subdivide las dos celdas en piezas de ancho $\le\delta w_h$ con $\delta=\Lambda^{-B}$. En el rectángulo de dos piezas las canónicas de las esquinas extremas encierran a la testigo. Si ésta encuentra un flanco en cada borde hay una canónica de vértices que la encuentra en ambos. Si los flancos son distintos, la canónica con el inicio del primero y el final del último está entre los flancos, y cruza o toca a la testigo en el primer borde por el orden inicial y la posición en el primer encuentro. Lo mismo desde el otro extremo. La herencia preserva las marcas del soporte entre los encuentros, por lo que el puntaje es el mismo. Para el segundo signo de (C) se usa en cambio el injerto de la testigo entre los encuentros, tal como hace [02].

Si falla un borde, las tres restricciones allí son óptimas y disjuntas en marcas. Por [08, (2)] la salida de los flancos del borde de $h$ está en una ventana determinista de radio $K w_h$, salvo fallo de potencia arbitraria, usando la pendiente de los centros actuales. Para cada pieza de ese borde se permite variar el otro extremo en su celda entera, pues agrega sólo $O((h/M')w_M)=O(w_h)$. El error previo de duración se multiplica por $1-h/M'$ y se agrega $O(w_M+K w_h)$ por recorte. El exponente logarítmico resultante es independiente de $B$. El paso de $\ell$ a la pendiente comparable en la unidad de [07] sólo exige ajustar constantes en el ancho, permitiendo $B+1$ en el extremo inferior. En el otro borde se invierten tiempo y filas y se usa la tolerancia constante para las marcas de extremos.

Se pide sólo existencia de esos tres caminos entre la pieza y la ventana. El suceso depende únicamente de ese borde y cuesta $K\delta^{9/8}+O_A(\ell^{-A})$ por [07]. La canónica residual conserva el puntaje. Se cubre la salida por $K$ celdas deterministas de ancho $\le w_M$ y se deja intacta la celda opuesta. El supremo residual depende sólo de las filas restantes. La condición de localización se descarta antes de factorizar. Por ello, si $F_j$ es el supremo de las medias de los supremos tras $j$ recortes y $D$ la mayor media puntual autorizada,
$$
 F_j\le K_B D+K\delta^{1/8}F_{j+1}+O_A(\ell^{-A}).
$$
En el éxito se suman todos los vértices. En fallo se suman sólo $O(\Lambda^{2/3}\delta^{-1})$ piezas de **un** borde, con las dos orientaciones. El exponente del segundo $K$ es independiente de $B$. Las excepciones se pagan con la cota polinómica. Se elige $B$ para contraer por $\Lambda^{-2}$ y se itera con $F_d$ polinómico. Esto estima las medias directamente, sin permutar integración de colas y supremo.

**Paso a los puntajes de visitas.**

Sea $v_0=2^{-8}$ y $J$ el centro de un bloque de $M$ filas obtenido dejando $\lfloor v_0 M\rfloor$ filas de cada lado. Consideramos un par determinista de celdas de longitud $\le w_M$ con diferencia de centros $M\lambda+O_{\log}(w_M)$. En este apartado supongamos disponibles (I) y
$$
 \mathbb E (S_J-D_J)_+ \le C_\alpha\ell^\alpha\sqrt{q_M}                 \tag{H}
$$
en cajas deterministas, también en los recortes con altura $M'\in[M/2,M]$ y márgenes de al menos $v_0M/4$. Bastan $\ell^{1+\zeta}$ filas después del recorte. Entonces
$$
\begin{split}
 \mathbb E\sup_{a,b}(S_J(a,b)-|J|v(\lambda))_+ &\le C_\alpha'\ell^\alpha\sqrt{q_M},\\
 \mathbb E\sup_{a,b}(|J|v(\lambda)-D_J(a,b))_+ &\le C_\alpha'\ell^\alpha\sqrt{q_M}.       \end{split}\tag{C}
$$
Al aplicar este paso se toman los exponentes de entrada estrictamente menores que el de salida para absorber logaritmos. Los supremos son en las dos celdas. En todos los recortes $\lambda'/\lambda=1+O_{\log}(M^{-1/3})$, luego el cambio de centro cuesta $K q_M M^{-1/3}\le K\sqrt{q_M}$ por $Y<3$.

**Primer signo.** En la canónica de la caja usamos para $r\in J$ el mínimo costo del injerto que **visita $r$** entre dos marcas canónicas que encierren a $r$ a distancia de a lo sumo $d=\lfloor\ell/100\rfloor$ filas a cada lado, manteniendo ambas. Se trunca a un polilogaritmo $K_*$, se usa ese truncamiento si no hay candidatos y se usa cero si la fila es visitada. Se elige $K_*$ para dominar simultáneamente los costos globales fuera de una excepción de potencia arbitraria por la prueba de [01, §5]. El puntaje así definido $\widehat c_r$ domina $c_r$ en ese evento y se lee en la canónica y los relojes de $J$ ampliado en $d$ filas. En cada recorte determinista,
$$
 \sum_{r\in J}\mathbb E|\widehat c_r-c_r|\le K q_M/s_{\lfloor\ell\rfloor}.
$$
En efecto, un óptimo que visita $r$ con pérdida $c_r$ da un arco aislado con esa misma pérdida. Si no se puede usar en el mínimo local, hay una banda de longitud comparable con $\ell$ sin marcas comunes a distancia comparable con $\ell$ de $r$, a uno de sus lados. (Dur) y (Sep) en un bloque determinista allí dan un corte separado y (AC1) con portadora canónica y peso la omisión de $r$ da costo $\le K\Pr(O_r)/s_{\lfloor\ell\rfloor}$ como en [Eje, (Ret1)]. El error es $\le K\sqrt{q_M}$ porque $Y<8/3$. Se aplica (TRm) al exceso positivo de $\sum\widehat c_r$ con centro fijo, usando (I). Los sucesos excepcionales para el supremo de $S_J$ se pagan por momentos de las marcas.

**Segundo signo.** En cada caja determinista se usa
$$
 (|J|v(\lambda)-D_J)_+\le(|J|v(\lambda)-S_J)_+ +(S_J-D_J)_+.
$$
El paso al supremo usa la recursión de [Def, §4.1] directamente en primera media. Damos los detalles para fijar la independencia. Sea $d_0=\lceil\Lambda\rceil$, $h=\lfloor v_0M/(8d_0)\rfloor$, $\Lambda=\log(2+\ell^{2P+4})$, $\delta=\Lambda^{-B}$. Se permiten hasta $d_0$ recortes de $h$ filas en cualquiera de los extremos, dejando $J$ intacto. Se conservan el centro original $|J|v(\lambda)$ y las celdas de tamaño a lo sumo $w_M$. A cada paso se subdividen las celdas en piezas de longitud $\le\delta w_h$. Se consideran los óptimos libres canónicos desde los vértices de la rejilla. Sus salidas del borde de $h$ filas están en ventanas deterministas de radio $K w_h$ por (Dur), con la pendiente de los centros de la caja actual. El opuesto puede variar en su celda entera, lo que agrega $O((h/M)w_M)=O(w_h)$. El desvío de duración previo se multiplica por $1-h/M'$ y se añade $O(w_M+K w_h)$, conservando una potencia fija del logaritmo.

Para una cadena testigo se optimizan libremente los dos tramos de borde. Si en cada uno encuentra a un flanco de la pareja de piezas, hay una geodésica de vértices que la encuentra en ambos. En el caso mixto se usa la esquina con el extremo inicial del primer flanco y el extremo final del segundo. El orden de las geodésicas y la planaridad fuerzan los dos encuentros, como en [T, (RG1)]. Se toman encuentros en vértices de la rejilla dirigida. El tramo intermedio conserva todas las visitas, y su déficit es a lo sumo el de la testigo por sustitución. Así el exceso del testigo se mayora por el del vértice. Si falta un encuentro en un borde, hay tres óptimos disjuntos en marcas en ese borde. El central termina entre los flancos. Olvidando el extremo opuesto se pide sólo su existencia entre la pieza y la ventana determinista de salida. [07, (B3)] cuesta $\le K\delta^{1+\theta_0}$ con $\theta_0=1/8$, pues el déficit es cero y la malla tiene la anchura logarítmica de ese resultado. Se corta ese borde. La restricción aún visita $J$ y tiene déficit no mayor, luego el exceso inicial queda dominado por el residual. Se cubre la salida con $K$ celdas y se mantiene íntegra la celda opuesta. Este supremo residual sólo usa las filas restantes y es independiente del suceso ampliado de tres brazos. La localización se retiró antes de promediar.

Sumando los excesos no negativos sobre vértices y sobre las piezas de un solo borde en el fallo, el supremo de medias $F_j$ tras $j$ recortes satisface
$$
 F_j\le K_B\sup_{\rm det}\mathbb E(|J|v(\lambda)-D_J)_+
         + K\delta^{\theta_0}F_{j+1}+O_A(\ell^{-A}).
$$
El segundo $K$ es independiente de $B$ porque sólo se suman $O(\Lambda^{2/3}\delta^{-1})$ piezas por borde, y las cubiertas de salida son independientes de la subdivisión. Se elige $B$ grande y se itera con $F_{d_0}\le Cq_M$. No hay necesidad de un segundo momento del conteo.
### 3. Conservar cortes y localizar dos veces

Usamos la forma de [Eje, (Dur+)]
$$
 |V_l-l\lambda|\le K w_l(1+b/s_l)                                      \tag{D}
$$
para la duración de una subfranja de $l$ filas de una cadena de déficit $\le b$ en la caja de pendiente $\lambda$. Se exige $l\ge\ell^c$, $l^{-1/3}(1+b/s_l)\le\ell^{-c}$ con algún $c>0$. La prueba de [08, (2)] para alturas comparables usa la tangente al libre, una cota inferior $-K s_H-b$ para la cadena y la penalización superior $-c' s_l |V_l-l\lambda|/w_l$ en el subtramo. En tamaños no comparables se encajan tramos de alturas que se duplican. Cada déficit es $\le b$ por sustitución y se suman las dos progresiones de errores relativos $K r^{-1/3}$ y $K b/(\sqrt\ell\,r^{2/3})$. La hipótesis mantiene la pendiente en un compacto ampliado. Esta prueba permite simultaneidad sobre las pendientes de la ventana polinómica, redondeando la pendiente como en [Cua]. Para (SP) con pendiente variable se puede asimismo cubrir el compacto por una malla relativa de paso $\ell^{-P-2}$ y usar las cotas de duración con holgura en la constante. Las uniones son polinómicas.

Fijamos una potencia $\varepsilon_0>0$ pequeña y un paso $d>0$ con
$$
 \varepsilon_0<\min(1/100,(5/6-(Y-1)/2)/10),
 \quad 0<d<\min(\varepsilon_0/100,(3-Y)/100,(Y-1)/100).
                                                               \tag{P}
$$
Partamos una caja de altura $\ell\le H\le\ell^Y$ en piezas de altura al menos $L\gtrsim H\ell^{-5d}$, con $L\ge\ell$ de momento. Sea $\gamma$ una cadena que visita $I$ y tiene déficit
$$
 b\le |I|v(\lambda)+C \ell^{\varepsilon_0}\sqrt{q_H}.
$$
Se tiene $b\le C'\ell^{\varepsilon_0} q_H$ pues $q_H\ge1$. (D) da para la pendiente $\mu$ de cada pieza
$$
 |\mu/\lambda-1|\le K\big(L^{-1/3}+\ell^{\varepsilon_0} q_H/(\sqrt\ell L^{2/3})\big)=o(1).
$$
En efecto, el segundo sumando es a lo sumo $C H^{1/3}\ell^{-3/2+\varepsilon_0+10d/3}$. Supongamos disponible la cota inferior de (U) con $\varepsilon_0$ en las piezas. Reemplazarlas simultáneamente por óptimos libres con sus cortes da una cadena de déficit a lo sumo
$$
 b-|I|v(\lambda)+K q_H\big(L^{-1/3}+\ell^{\varepsilon_0} q_H/(\sqrt\ell L^{2/3})\big)
            + C'\ell^{\varepsilon_0}\sqrt{q_H}\sqrt{H/L}.             \tag{D1}
$$
Se usó la derivada de $v$ para las filas visitadas de $I$ y Cauchy–Schwarz en la suma de las raíces. Los términos de error son $o(s_L)$ con margen. Después de dividir por $s_L$, los tres cocientes, salvo factores constantes o logarítmicos, están acotados por
$$
 H^{1/3}\ell^{-3/2+10d/3},\qquad
 H\ell^{-3+\varepsilon_0+5d},\qquad H^{1/6}\ell^{-1+\varepsilon_0+25d/6}.
$$
Los exponentes son estrictamente negativos por (P) y $Y<8/3$. Ahora (Dur) da **en los cortes originales** duración $l\lambda+O_{\log}(w_l)$ para toda unión consecutiva de piezas de altura $l$. Cada frontera está a distancia $K w_H$ de la recta de la caja, usando el mayor de los lados complementarios. Al volver a estimar las ganancias de los mismos reemplazos queda el error mejorado
$$
 K q_H L^{-1/3}+C'\ell^{\varepsilon_0}\sqrt{q_H}\sqrt{H/L}.          \tag{D2}
$$
Las visitas se siguen evaluando en la cadena original. Si $L\asymp H$ pero $L<\ell$ y $H\asymp\ell$, sólo se necesita la cota trivial $D_I\ge0$ en esas piezas. Su centro total es $O(1)$, absorbible en (D1) y (D2).

### 4. De (C) y (U) a menor altura a (U) en la altura siguiente

Se probará (U) con umbral exacto $\ell^{\varepsilon_0}\sqrt{q_H}$, simultáneo. En la base $\ell\le H\le\ell^{1+20d}$, $D_I\ge0$ y $H v(\lambda)\le Cq_H$ bastan para un signo. Para el otro, (SP) y la cota simultánea de $c_r$ de [01, §5] dan $S_I\le K\ell^{\varepsilon_0/4}(1+q_H)$, suficiente por (P).

Supongamos probados (U) y (C) hasta la altura $\ell^p$, $p\ge1+20d$, usando (C) para tamaños $\ge\ell^{1+10d}$ con pérdida a lo sumo $\ell^{\varepsilon_0/4}$ y constante fija. Tratamos $\ell^p<H\le\min(\ell^{p+d/2},\ell^Y)$. Dividimos la caja en $N=\lceil\ell^d\rceil$ bloques equilibrados de altura $\asymp H\ell^{-d}$. En cada bloque repetimos la partición en centro y dos bordes de §2, descendiendo sólo por los bordes durante
$$
 J_*=\lceil 4d\log\ell/\log(1/v_0)\rceil
$$
generaciones. En la generación $j$, incluidas las hojas $j=J_*$, hay $N2^j$ nodos de alturas
$$
 M\asymp H\ell^{-d}v_0^j,\quad M\gtrsim H\ell^{-5d},
 \qquad 2^{J_*}=O(\ell^{d/2}).
$$
Los redondeos de las alturas sólo añaden un error geométricamente acotado. Todos los nodos están en el rango anterior para $\ell$ grande, incluso en la primera banda de inducción. Se toma la partición **fina** que incluye todos los centros y las hojas.

En el signo de $D_I$, sólo requiere prueba una cadena con déficit $<|I|v(\lambda)$ que visite $I$. Usamos §3 en la partición fina, pues (U) anterior vale para sus piezas entre los cortes de la testigo, con el intervalo $I$ intersecado con cada una. Se obtienen localizaciones precisas de los nodos. En el signo de $S_I$ se usan los cortes de $\pi$, ya localizados por (Dur).
A lo sumo dos bloques iniciales cortan parcialmente $I$. Para ellos usamos directamente (U) anterior en el intervalo parcial entre sus cortes. Consideremos los bloques iniciales contenidos en $I$. En cada nodo interno $U$ de uno de éstos, con centro $J_U$ y bordes $U_1,U_2$, vale
$$
 \operatorname{def}(\gamma|_U)\ge D^U_{J_U}
            +\operatorname{def}(\gamma|_{U_1})+\operatorname{def}(\gamma|_{U_2}).
$$
En efecto se liberan los bordes sin tocar las visitas al centro. En el signo de $S_I$, para $r\in J_U$, $c_r$ global se mayora por $c_r^U$ calculado entre los cortes de $\pi$ por optimalidad de la restricción y sustitución. Simultáneamente todas las filas de todas las cajas que se usan contienen marcas por la cota de huecos, pues las duraciones son de orden al menos $\ell$ y la ventana es polinómica. En las hojas de ambos signos se usa (U) anterior. Así se paga el exceso de cada nodo interno sólo para su **centro** y los errores de las hojas y parciales. La masa de estos últimos en unidades de $\ell^{\varepsilon_0}\sqrt{q_H}$ es a lo sumo
$$
 C\ell^{-d/2}+C\ell^{d+d/2-5d/2}=o(1).
$$

**Control de los nodos internos.** Fijemos los dos tiempos raíz en una malla unitaria con error a lo sumo uno y denotemos su pendiente por $\lambda_0$. Las posiciones de cada nodo se localizan a $K w_H$ y las duraciones a $K w_M$. Para un nodo de altura $M$ bastan por tanto
$$
 K(H/M)^{2/3}\le K\ell^{10d/3}                                   \tag{N}
$$
pares de celdas deterministas de ancho $\le w_M$, pues elegida la entrada sólo hay $K$ opciones de salida. Usamos en los nodos el centro $|J_U|v(\lambda_0)$. El costo agregado de cambiar pendientes en parciales, hojas y centros es a lo sumo $K q_H (H\ell^{-5d})^{-1/3}=o(\sqrt{q_H})$ por (P). En efecto $H^{1/6}\ell^{-1/2+5d/3}\to0$. Las filas de estos términos se cuentan sin multiplicidad.

Para cada signo por separado, formamos la variable $X_U$ igual al máximo de los supremos positivos de (C) en los pares de (N), **truncado** en $3\ell^{\varepsilon_0}\sqrt{q_M}$. La truncación domina el valor requerido en los cortes reales en el evento simultáneo anterior. Esto se debe a (U) al nivel del nodo para su propio centro y $Kq_M M^{-1/3}=o(\sqrt{q_M})$. El truncamiento se hace en la variable que depende sólo de los relojes del nodo. No se la multiplica por un indicador de regularidad global. Para cada generación las variables son independientes por disjunción de filas y construcción determinista. Con (C) anterior,
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le K\ell^{\varepsilon_0/4+10d/3+d/2}\sqrt{q_H}
                \sum_{j\ge0}(2\sqrt{v_0})^j
 =o(\ell^{\varepsilon_0}\sqrt{q_H}/\log\ell).
$$
En cada generación el tope común es $R=C\ell^{\varepsilon_0-d/2}\sqrt{q_H}$. La desigualdad $\mathbb E e^{X_U/R}\le1+(e-1)\mathbb E X_U/R$ y Markov dan para la suma de la generación al umbral $\ell^{\varepsilon_0}\sqrt{q_H}/(4J_*)$ probabilidad a lo sumo $\exp(-c\ell^{d/2}/J_*)$. Se suman niveles, signos, alturas, posiciones en filas y malla temporal raíz, un número polinómico de posibilidades. El costo sigue siendo de potencia arbitraria. Con los términos despreciables anteriores esto da (U) en la nueva banda. Todos los pasos se aplicaron a los cortes aleatorios mediante eventos simultáneos.

La inducción se hace para cualquier compacto de pendientes. En cada uso de la banda inferior se pide el resultado en un compacto más amplio. Sólo hay un número finito de bandas para $d$ fijo.
### 5. De (U) a (H) en la misma altura

Supongamos (U) con exponente $\varepsilon_0$ hasta cierta altura $\ell^p$, $1+20d\le p\le Y$. Consideremos una caja determinista de $M\le\ell^p$ filas y pendiente $\lambda$, con $M\ge\ell^{1+5d}$ para garantizar los márgenes de (A). Sean $J$ como en §1 y $\pi'$ un óptimo que visita $J$. Se descomponen $\pi$ y $\pi'$ entre marcas comunes consecutivas, incluyendo los extremos ficticios. Para el arco $e$ de filas extremas $i,j$ ponemos $I_e=J\cap(i,j)$, $S_e=S_{I_e}$ y $d_e$ la pérdida de su injerto aislado $\gamma_e$ en la canónica. Por optimalidad libre $d_e\ge0$, y suman $D_J$. Cada $c_r$ no nulo en $J$ está asignado una sola vez, pues no hay marca canónica en esa fila. Así
$$
 (S_J-D_J)_+\le\sum_e(S_e-d_e)_+ .
$$

**Ahorro y déficit tras conservar un corte.** Tomemos $S_e>d_e$ y $h\le j-i<2h$ con $h\ge2\ell$, admitiendo subdividir los intervalos extremos. Sea $P_e$ la franja de filas de $\max(i,1)$ a $\min(j,M)$ entre los cortes canónicos exteriores inmediatos a esas filas. Su altura $H$ es comparable con $h$, está entre $\ell$ y $M$ y la pendiente $\mu$ satisface $\mu/\lambda=1+O_{\log}(H^{-1/3})$ por (Dur). Los cortes exteriores se conservan para $\gamma_e$, pues el injerto mantiene las dos marcas extremas reales que existan. La pérdida en $P_e$ es exactamente $d_e$. Por sustitución en $\pi$,
$$
 d_e<S_e\le S^{P_e}_{I_e}\le |I_e| v(\mu)+\ell^{\varepsilon_0}\sqrt{q_H}.
$$
No se cobra ninguna fila ficticia. Sea $f$ cualquier corte entre las fracciones $1/4$ y $3/4$ del arco. Partimos $P_e$ en dos piezas en $f$. Aplicamos §3 con $L\asymp H$ y (U) en ambas piezas, al intervalo de visitas que corresponda en cada una. Por (D2), la ganancia de reoptimizar las dos piezas entre sus cortes es al menos
$$
 |I_e|v(\mu)-K q_H H^{-1/3}-C\ell^{\varepsilon_0}\sqrt{q_H}.
$$
El primer error es $o(\sqrt{q_H})$. La ganancia nunca supera $d_e$. Usando las dos desigualdades, para $B_h=C_1\ell^{\varepsilon_0}\sqrt{q_h}$ con $C_1$ fijo suficientemente grande se tiene
$$
 S_e-d_e\le B_h,\qquad
 \text{hay una cadena de déficit global }\le B_h
 \text{ con el cruce original de }\gamma_e\text{ en } f.             \tag{R}
$$
Esta cadena puede ser distinta para cada $f$. La disjunción de marcas que se usará para localizar cortes se exige a la cadena original, antes de las sustituciones.

**Cuántos cortes se pueden cobrar.** Tomemos $m=\lfloor\min(h/100,\ell^{7/4})\rfloor$. Dentro de la mitad central del arco hay $\gtrsim h/m$ bloques completos de una malla determinista de $m$ filas. La suma de sus déficits locales para $\gamma_e$ es $\le d_e\le C\ell^{\varepsilon_0}q_h$. Por tanto la fracción de los bloques con déficit $>s_m/(2\Lambda)$ es a lo sumo
$$
 K\ell^{\varepsilon_0}q_m/s_m
      \le K\ell^{\varepsilon_0-1/3}=o(1).
$$
En cada bloque restante los tramos de $\pi,\gamma_e$ son disjuntos en marcas. La duración de $\pi$ es comparable con $m\ell$. (Sep) produce un corte de la malla interna en que los tiempos distan al menos $w_m/\Lambda^3$. Podemos usar una misma familia de mallas por escala. Las fronteras entre bloques se cuentan a lo sumo dos veces. Hay $\gtrsim h/m$ cortes separados distintos del arco y en total $O_{\log}(M/m)$ candidatos. Cada uno está a distancia $\gtrsim h$ de los extremos de la caja y pertenece al interior de a lo sumo un arco de la descomposición.

En un corte fijo $f$ sea $T_f$ la existencia de dos cadenas de déficit $\le B_h$ que allí difieren en al menos $w_m/\Lambda^3$. La canónica y el testigo de (R) sirven. Tenemos $B_h/s_m$ pequeño con margen de potencia. Si $m\asymp h$, el cociente es $\lesssim \ell^{\varepsilon_0-1}h^{1/6}$. Si $m\asymp\ell^{7/4}$ se usa $B_h\lesssim\ell^{\varepsilon_0+(Y-1)/2}$ y $s_m\asymp\ell^{13/12}$. Por (AC1) con costo uno, $\Pr(T_f)\le K B_h/s_m$. En el evento regular se cumple punto a punto
$$
 \sum_{e\ {\rm en\ la\ escala}}(S_e-d_e)_+
   \le C B_h\,\frac m h\sum_{f\ {\rm candidato}}{\bf1}_{T_f}.
$$
Esta desigualdad evita tener que condicionar la ley de un bloque por su inclusión en la rival. Pasando a la media y pagando los complementos por momentos se obtiene por escala
$$
 K\frac M h\,\frac{B_h^2}{s_m}
 \le K q_M\ell^{2\varepsilon_0-5/6}.                            \tag{S}
$$
Se usó $m\gtrsim\ell$. La misma cuenta vale para todas las escalas de arcos mayores que $2\ell$, con suma logarítmica. La conclusión (L) se obtiene tomando $2\varepsilon_0<\epsilon$ y absorbiendo logaritmos.

**Cierre lógico.** Para cualquier $\ell^{1+5d}\le M\le\ell^p$ el lado derecho de (S) es $o(\sqrt{q_M})$ con margen por (P). El de (A) también lo es tomando el exponente auxiliar menor que $\xi-(Y-1)/2$. Resulta (H), incluso sin pérdida de potencia. Por §2, con (I) a exponente menor que $\varepsilon_0/4$, resulta (C) para alturas entre $\ell^{1+10d}$ y $\ell^p$, pues los recortes tienen más de $\ell^{1+5d}$ filas. Por tanto se puede empezar con (U) de la base de §4, deducir (H) y (C) a esa misma altura, después pasar sólo (U) a la banda siguiente por §4 y repetir. No se usa la cota de media para los centros de una altura antes de tener la cota simultánea a esa altura. Tras un número finito de pasos se alcanza $Y$. Para (L) con un $\zeta$ prescrito basta además tomar $5d<\zeta$. Esto termina la prueba del teorema.
### 6. Paso global sin híbrido ni reserva de franjas

En $k=\ell^{\nu+o(1)}$, $\nu\ge3$ fijo, $t=k\ell$, $Q=k/\ell$, $\sigma=\sqrt\ell\,k^{1/3}$, tomemos $\xi\le5/6$ como en §1. Supongamos los insumos para cada $Y<1+2\xi$. Para cada $\epsilon>0$,
$$
 \boxed{\quad \mathbb E(S_k-kv(\ell))_+
      +\mathbb E(kv(\ell)-E_k)_+
       \le C_\epsilon Q\ell^{-\xi+\epsilon}.\quad}             \tag{G}
$$
Aquí $E_k=L-h_F$ en los relojes reflejados de [M, §2] y $R=Q/\sqrt\ell$. La suma $S_k$ se calcula en la caja global. No es necesario suponer (B) de [Eje].

Elijamos $1<Y<1+2\xi$ tan próximo al extremo que $(Y-1)/2>\xi-\epsilon/4$. Dividimos todas las filas en bloques equilibrados de tamaños $m_i\asymp m=\ell^Y$, $m_i\le\ell^Y$, por ejemplo usando $\lceil 2k/\ell^Y\rceil$ bloques. Consideremos primero la canónica global. En cada bloque tiene pendiente $\mu_i/\ell=1+O_{\log}(m^{-1/3})$ por (Dur). Cada costo individual se acota desde arriba por el de su bloque entre estos cortes, por sustitución y la ausencia de filas vacías en las cajas utilizadas. Aplicando (U) simultáneamente con exponente $\epsilon/4$ se obtiene
$$
 S_k\le k v(\ell)+K Qm^{-1/3}
       +C\ell^{\epsilon/4}\frac k m\sqrt{q_m}.                  \tag{G1}
$$
El segundo error relativo es $O(\ell^{\epsilon/4-(Y-1)/2})$ y $Y/3>(Y-1)/2$ por $Y<3$.

Para el plano basta trabajar si $E_k\le k v(\ell)$. Sea $\gamma$ un óptimo admisible de [M, (2.8)] con fila terminal $j$ y tiempos finales iguales a $t$ después de ella. Visita todas las filas $1,\ldots,j-1$. Como $L\ge g-K\sigma$ y $h_F\ge L-CQ$, se tiene
$$
 k-j+1\le 1+C(Q+K\sigma)/\sqrt\ell .                           \tag{G2}
$$
En efecto $h_F$ no supera el libre de las primeras $j$ filas. Primero se excluye $j\le k/2$ por la cota superior de una punta a $\lceil k/2\rceil$ y la diferencia de formas. Después se unen las cotas superiores a todas las alturas $j\ge k/2$ y se usa $2\sqrt t(\sqrt k-\sqrt j)\ge\sqrt\ell(k-j)$. Así el costo relativo de las filas posiblemente faltantes es $O_{\log}(k^{-1}+\ell^{-3/2}+k^{-2/3})$.

Sea $V_i=m_i\mu_i$ la duración del bloque a lo largo de $\gamma$. Ahora se admiten $\mu_i=0$. Una cota simultánea por tangentes da, con $T_\ell(V,r)=(1+1/\sqrt\ell)V+\sqrt\ell\,r$,
$$
 L_i\le T_\ell(V_i,m_i)+K s_m
       -c\sqrt\ell\,m_i\,{\bf1}_{\{\mu_i\notin[\ell/2,2\ell]\}} .          \tag{G3}
$$
Aquí $L_i$ es el libre entre los cortes reales. Basta la cota superior de tangente de [113, (10)] para todas las duraciones, tomando las pendientes $\ell,3\ell/4,5\ell/4$. En la zona corta la segunda tangente mejora la primera por una constante por $\sqrt\ell\,m_i$, y en la larga lo hace la tercera. La suma de $T_\ell$ es $g=t+2\sqrt{tk}$. Como $h_F\le\sum L_i$, el número de filas $B$ en bloques no comparables satisface
$$
 B/k\le K\left(\ell^{-3/2}+k^{-2/3}+m^{-2/3}\right).              \tag{G4}
$$

En un bloque comparable se aplica (U) al intervalo de filas $<j$ que contiene. Sumando los déficits locales que $E_k$ domina por sustitución libre se obtiene
$$
 E_k\ge \sum_{i:\,\mu_i\in[\ell/2,2\ell]} m_i v(\mu_i)
        -C(k-j+1)/\ell-C\ell^{\epsilon/4}\frac k m\sqrt{q_m}.
$$
La función $v$ es convexa en ese intervalo para $\ell$ grande y $v'(\ell)<0$. Su tangente en $\ell$, escrita $T_v(u)=v(\ell)+(u-\ell)v'(\ell)$, está acotada superiormente por $C/\ell$ en todo $u\ge0$. Por $\sum_i m_i\mu_i=t$ la primera suma es al menos
$$
 \sum_i m_i T_v(\mu_i)-C B/\ell=k v(\ell)-C B/\ell .
$$
Esto evita pagar los cambios de pendiente en valor absoluto. (G2), (G4) y la elección de $Y$ dan el segundo signo de (G). En los dos signos las excepciones se pagan por momentos polinómicos del total de marcas.

### 7. Consecuencias e insumos restantes

Con [01, (6)] se tiene $(E_k-kv(\ell))_+\le(E_k-S_k)_++(S_k-kv(\ell))_+$. Luego, tomando $\xi=5/6$ y $\nu\ge3$ fijo,
$$
 \mathbb E |E_k-\kappa Q+b_PR|+\mathbb E|E_k-S_k|
          \le C_\epsilon Q\ell^{-5/6+\epsilon}.                 \tag{F}
$$
Para la segunda suma se usa $(S_k-E_k)_+\le(S_k-kv(\ell))_++(kv(\ell)-E_k)_+$. El término de borde $\ell^{1+\epsilon}$ de [01] se absorbe con margen.

---

<a id="capitulo-06"></a>

## [06] Costo local realizable y comparación bilateral

Refuerzo de [01] y [02]. Una misma comparación simultánea da ambos signos para el defecto físico, sin usar las colas de bisección ni la comparación puntual de perfiles. Retenemos la comparación de visitas completas que se usa en [114, §1] y [115, §2]. La deducción de la ley y del campo con centros explícitos se hace por [59] en el capítulo [137].

### 1. Puntaje de injertos aislados

Se mantienen la ley y las escalas de [02, §1]. En una ventana de altura y duración a lo sumo $\ell^P$ se usan relojes de Poisson independientes de tasa uno, extendidos cuando sea necesario. Las cajas son de $M$ filas con duración $V=M\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$. $K_{\log}$ en una cota designa un polilogaritmo ajustable en la ventana. Las afirmaciones simultáneas tienen excepción de probabilidad $O_A(\ell^{-A})$ para cada $A>0$. Se permiten extremos arbitrarios, con los dos límites laterales. Usamos la orientación reflejada de [M, §2] con canónica libre inferior y último cruce. Escribimos $D_I$ para el costo de exigir una marca en cada fila del intervalo $I$, $E^G=L-h_G^\circ$ para el defecto del perfil $G$ y $S_I=\sum_{r\in I}c_r$ para los costos individuales, con las convenciones de [02]. En la orientación reflejada de [M, (2.8)], si se termina en la fila $j$, se sale de cada fila anterior en una marca estrictamente antes de $V$, se permanece en $j$ hasta $V$ y se añade $G(M-j+1)$. Para puntas elegidas con las marcas usamos la comparación de [115, §4] al volver al campo gráfico. Se mantendrá un tope $B_*$ polilogarítmico común a todas las alturas y todas las pendientes. Para cada potencia de excepción requerida se toma suficientemente grande antes de probar las cotas de media y de inducir. Fijamos
$$
 u=\lceil\ell^{1/8}\rceil,\qquad L_0=\lceil\ell\rceil,\qquad
 m=\left\lceil\log^{12}(2+\ell^{2P+4})\right\rceil .
$$
Se aumentará la potencia de $m$ si es necesario en (Dur). Las escalas son iguales en todas las cajas de la ventana.

En cada fila visitada por la canónica $\pi$ ponemos $\bar c_r=0$. En las omitidas, si distan menos de $10L_0$ de algún borde ponemos $\bar c_r=B_*$. En las demás consideramos reemplazos entre dos marcas de $\pi$ de filas $i<r<j$, manteniendo las marcas extremas. Se exige
* $j-i<L_0$, y ninguna otra omisión de $\pi$ a distancia $\le6d$ de $r$, donde $d=\max(u,j-i)$,
* la cadena de reemplazo visita todas las filas estrictamente intermedias.

El costo es la pérdida en peso entre las dos marcas. Si el costo mínimo es $<B_*$ ponemos $\bar c_r$ igual a ese mínimo y elegimos un minimizador. Llamamos a esa omisión resuelta. Si no hay tal opción, ponemos $\bar c_r=B_*$. Llamamos fallidas a todas las omisiones de puntaje $B_*$, incluidas las de borde. Escribimos $\bar S_I=\sum_{r\in I}\bar c_r$.

Los intervalos $[r-2d,r+2d]$ de las resueltas son disjuntos por la condición sobre la mayor de las dos distancias $d$. Sólo hay una omisión en cada uno. El puntaje se lee en la canónica y los relojes de radio $6L_0$ y la distancia al borde. Una restricción entre cortes canónicos que conserva la fila $r$ sólo puede aumentar su puntaje. En efecto, si pasa a la zona de borde lo aumenta hasta el tope cuando está omitida. Si permanece en el interior, se conservan todas las marcas canónicas y todos los relojes entre las marcas extremas de los candidatos, por herencia.

En una caja **determinista** de altura $\ell^{1+c}\le M\le\ell^Y$, $c>0$ fijo, $Y<8/3$, y un intervalo $J$ con márgenes $\alpha M$ para $\alpha>0$ fijo, [01, (4)] implica
$$
 \mathbb E\sum_{r\in J}|\bar c_r-c_r|
 \le C_{\epsilon,c,\alpha,Y}\,q_M\ell^{-5/6+\epsilon}.               \tag{1}
$$
Se elige $b=\ell^\delta$ como en [01, §5] y se trabaja donde los $c_r$ son estrictamente menores que $B_*$ por la inserción de tiempo logarítmico de esa sección. En toda fila omitida de $J$ fuera de $\mathcal X$, un óptimo que la visita aporta un arco entre marcas comunes consecutivas que la encierran, tomando extremos ficticios cuando haga falta. Injertado solo tiene costo exactamente $c_r$, por optimalidad de la visita y no negatividad de los demás déficits. Por no pertenecer a $\mathcal X$, la longitud es $<L_0$, los extremos son reales, y no hay ninguna otra fila evitable con presupuesto $b$ en el radio $6d$. El arco visita por tanto todas las intermedias, pues de faltar alguna sería evitable por el mismo injerto. También se cumple el aislamiento. De aquí $\bar c_r=c_r$ en esa fila. En $\mathcal X$ se usa el tope, y fuera de la regularidad se usan momentos polinómicos. Se aplicó [01] con pendiente comparable, manteniendo $L_0$ y $u$ de la escala común. Sus pruebas sólo usan comparabilidad en esos radios.
### 2. Reparación simultánea hasta la última fila

En el evento simultáneo de (Dur) para la geodésica libre, huecos máximos $\le w=C_A\log(2+\ell^{2P+4})$ y cuentas por fila en todo intervalo de longitud $v$ a lo sumo $C(v+w)$, se tiene para $M\ge m$
$$
 D_{\{1,\dots,M\}}\le \bar S_{\{1,\dots,M\}}+K_{\log}.              \tag{2}
$$
Lo probamos también con un extremo temporal superior que sea una marca. La construcción final deja una marca en la última fila **antes** del extremo. Los gastos polilogarítmicos en esta sección se fijan sin usar $B_*$.

Sean $v_i$ los cortes de la canónica en la última marca hasta la fila $i$, repitiendo el corte anterior en una omitida y terminando en $v_M=V$ tras trasladar el origen. Recogen la misma cadena por maximalidad. Aplicamos [M, (12.2)] para $i<M$. Si la última marca de $i$ hasta $v_i$ es estrictamente posterior al corte reparado $u_{i-1}$ se sale en ella. De lo contrario se sale en la primera marca posterior a $\max(u_{i-1},v_i)$ o se termina en $V$ si no cabe. Una vez terminado se mantienen los cortes en $V$. Sea una racha mala un intervalo maximal de $u_i>v_i$. Su cabeza es una omisión, pues $u_{i-1}\le v_{i-1}$ al comenzar. En la posición $l$ de la racha, $u_i-v_i\le lw$ por inducción. Además $v_i\le u_{i-1}+w$, por ausencia de marcas entre esos dos tiempos si $v_i>u_{i-1}$. Si hubiese $m$ filas consecutivas en la racha, la duración libre de las primeras $m$ sería a lo sumo $2mw$, contradiciendo (Dur) que la hace $\ge c m\ell$. Esto incluye el caso en que ya se terminó.

En una fila mala se pierden como máximo $C(m+1)w$ marcas por la duración anterior y la cota por fila. En una buena se pierde sólo si la anterior era mala, y a lo sumo la misma cota por el retraso en la entrada. En la última fila vale también esa segunda regla. La carga por racha con su sucesora es por tanto $\le C'(m+1)^2w$. En los dos cortes que delimitan las filas $r-2d+1,\ldots,r+2d$ de cada resuelta, la reparación coincide con la canónica. En efecto no hay cabeza de racha a distancia $m$ hacia atrás, las filas de corte se visitan y están en el interior. Reponemos en esas filas la canónica con el injerto elegido, sin tocar los cortes. Se pueden usar las últimas marcas de la cadena resultante en cada fila, pues recoge al menos las previstas y el corte final del intervalo se conserva. El costo allí es a lo sumo $\bar c_r$. Las rachas iniciadas en resueltas y sus sucesoras están dentro de los intervalos cambiados. Fuera de ellos sólo se cobra a las fallidas, cada una a costo $\le B_*$ eligiendo $B_*$ mayor que $C'(m+1)^2 w$ y que el tope para (1).

Resta llegar a la última fila aunque la reparación anterior haya terminado antes. Si $M>m$, por (Dur) en las últimas $m$ filas y el retraso anterior, $u_{M-m}\le V-c m\ell+mw<V-(m+2)w$. Este corte no se tocó, ya que las resueltas están a distancia $\ge10L_0$ del borde. Para $M=m$ se usa el tiempo inicial. Conservamos el camino hasta $V-(m+2)w$. Está en una de las últimas $m$ filas. Desde allí salimos a la primera marca estrictamente posterior en la fila actual, y repetimos hasta la última fila, donde también cabe una marca antes de $V$. Se conservan todas las visitas ya realizadas y se completan las restantes. El camino anterior podía recoger en ese tramo a lo sumo $C((m+2)w+mw)$ marcas por la cota de cuentas. Esto prueba (2). Si $M<m$, el argumento con todas las rachas de longitud $\le M$ y el mismo cierre desde $V-(M+2)w$ da $D_{\{1,\dots,M\}}\le K_{\log}$ siempre que $V>(M+2)w$.
### 3. Ambos signos simultáneos

Bajo [01, (4)] y los insumos de [02] con $\xi=5/6$, para cada $\epsilon>0$ se tiene simultáneamente en todas las cajas comparables con $1\le M\le\ell^P$
$$
 \boxed{\quad
 \sup_{S\le G\le F}\big| E^G-Mv(\lambda)\big|
 \le C_{\epsilon,A}\ell^\epsilon
       \left(1+\sqrt{M/\ell}+M\ell^{-11/6}\right).
 \quad}                                                        \tag{3}
$$
La misma cota vale para $D_{\{1,\dots,M\}}$. Se trata de una estimación en probabilidad con cualquier potencia de excepción. No se toma la esperanza de una altura que vale $-\infty$ en la inviabilidad.

**Inducción para el puntaje.** Para todo $1<Y<8/3$ y $\epsilon'>0$,
$$
 \bar S_I\le |I|v(\lambda)+\ell^{\epsilon'}\sqrt{q_M}
       \quad(\ell\le M\le\ell^Y)                                \tag{4}
$$
simultáneamente para todo intervalo $I$. En efecto en [02, (C)] se puede usar $\bar S_J$ en el primer signo. A extremos fijos la media del exceso se acota por (I) y (1), pues $\sqrt{q_M}\ell^{-5/6}$ tiende a cero con margen. En los recortes las filas de $J$ mantienen márgenes $\ge10L_0$ y también queda dentro el radio de lectura. El puntaje es canónico local y acotado por $M B_*$ antes de retirar cualquier excepción. La recursión (TRm) de [02, §2] se aplica con el centro original y las constantes del puntaje fijas. En concreto, en el caso de dos encuentros se conserva el puntaje en la geodésica de vértices por coincidencia entre encuentros. En el fallo se conserva al recortar por herencia. Para esta recursión bastan los tres caminos geométricamente disjuntos y ordenados en el borde que falla, por [07, (B3)].

La base de [02, §4] es válida por $\bar S_I\le B_*N_\pi(I)$ y (SP). En cada banda superior se copia el primer signo de la inducción de esa sección. En toda partición entre cortes de la canónica, los puntajes globales están mayorados por los restringidos por §1. Los parciales y hojas usan (4) anterior. En los nodos internos, el exceso del centro es dominado por el máximo sobre pares de celdas truncado en $3\ell^{\varepsilon_0}\sqrt{q_{M'}}$, $M'$ la altura del nodo, por (4) anterior. Las desviaciones de centro y los números de celdas son exactamente los de [02, (N)]. Por la media que acabamos de verificar, la suma de esperanzas es $o(\ell^{\varepsilon_0}\sqrt{q_M}/\log\ell)$, y la independencia por generación de las variables truncadas da la misma cota de fallo $\exp(-c\ell^{d/2}/J_*)$. Esta inducción sólo usa el primer signo. No requiere una cota de cola a extremos fijos mejor que la primera media. Fijar $B_*$ en la escala raíz antes de la inducción es compatible con todas sus uniones, ya que sólo cambia un polilogaritmo.

**Parte superior del defecto.** Si $M\le\ell$, (SP) da $N_\pi\le C\ell^{\epsilon/2}$ simultáneamente. Para $M$ menor que la escala mínima de la condición de duración se puede usar directamente $N_\pi\le M$. Así (2) y la versión para $M<m$ bastan. Si $\ell\le M\le\ell^Y$, usamos (2) y (4). Para alturas mayores se dividen todas las filas en bloques equilibrados de alturas $m_i\asymp l=\ell^Y$, $m_i\le\ell^Y$, y se usan los cortes de la canónica. Como en [02, (G1)], por restricción del puntaje y (Dur),
$$
 \bar S_{\rm total}\le M v(\lambda)+
 K_{\log}q_M l^{-1/3}+C\ell^{\epsilon'}(M/l)\sqrt{q_l}.
$$
Se elige $Y$ con $(Y-1)/2>5/6-\epsilon/4$, $Y<8/3$, y $\epsilon'<\epsilon/4$. Como $Y/3>(Y-1)/2$, la cota con (2) da el lado superior de (3) para las visitas totales. Una cadena que visita todas las filas puede salir en la última marca de cada una antes de la final y terminar en ésta. Luego $E^G\le E^S\le D_{\rm total}$.

**Parte inferior del defecto.** Basta $E^F$, ya que $E^F\le E^G$ y $E^F\le D_{\rm total}$. Para $M\le\ell$ basta cero. Para $M\ge\ell$ sólo se considera $E^F\le Mv(\lambda)$. El argumento de [02, (G2)] con las colas simultáneas del libre a alturas entre $M/2$ y $M$ da para la fila terminal $j$
$$
 (M-j+1)/M\le K_{\log}(M^{-2/3}+\ell^{-3/2}).
$$
Si $M\le\ell^Y$ se aplica directamente [02, (U)] en la caja con $I=\{1,\ldots,j-1\}$, usando $E^F\ge D_I$. Se pierde a lo sumo $K_{\log}q_M(M^{-2/3}+\ell^{-3/2})$ además de $\ell^{\epsilon'}\sqrt{q_M}$. Si $M>\ell^Y$, se usan los bloques anteriores entre cortes del óptimo del plano, prolongados hasta la última fila con duraciones cero. La cota de tangentes [02, (G3)–(G4)] con pendiente base $\lambda$ acota la fracción de filas en bloques con pendiente fuera de $[\lambda/2,2\lambda]$ por
$K_{\log}(\ell^{-3/2}+M^{-2/3}+l^{-2/3})$. En los restantes se aplica (U) al intervalo de visitas anteriores a $j$. Usando la tangente de $v$ en $\lambda$, de pendiente negativa y acotada superiormente por $C/\ell$ en todo argumento no negativo, se obtiene
$$
 M v(\lambda)-E^F\le
 K_{\log}q_M(\ell^{-3/2}+M^{-2/3}+l^{-2/3})
       +C\ell^{\epsilon'}(M/l)\sqrt{q_l}.
$$
En ambos cálculos $q_M M^{-2/3}\le\sqrt{q_M}$. Se usaron sólo cotas simultáneas de una punta a alturas que crecen como potencia, tangentes y (U). No interviene la restricción ilustrativa $\nu\ge3$ de [02, §6]. Con ello queda probado (3).

---

<a id="capitulo-114"></a>

## [114] Segundo término de la forma y umbral del centrado de un término

Se relaciona la estimación de defectos de [06] con la forma límite utilizada en [59]. El insumo específico es [06, (3)] sólo para la visita de todas las filas en una caja determinista. Se da además una versión que usa sólo una primera media. El alcance que depende de ese insumo se distingue del de [59], [75], [87] y [103]. La identificación más fina de la pendiente se trata aparte.

### 1. La estimación que se necesita

Con $g$ de [56, (2)] y $a_0(\ell)=\ell+2\sqrt\ell$ escribimos
$$
 \begin{split}
 v(\ell)&=a_0(\ell)-g(\ell),\qquad \beta=1+\ell^{-1/2},\\
 s_*&=\frac{9\sqrt3}{4\pi}-\frac23,\qquad
 \kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},\\
 b_P&=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right),
           \qquad v_2(\ell)=\kappa/\ell-b_P/\ell^{3/2}.
 \end{split}
$$
El símbolo $v$ de [02]–[06] corresponde aquí a $v_2$. La constante $\kappa$ coincide con la de [96, §5] por $\frac{3+\sqrt5}{2}-\frac53=\frac{1+\sqrt5}{2}-\frac23$. Se tiene $b_P>0$ pues $s_*>0$ y $1+\sqrt5>1/6+3/(2\sqrt5)$.

Sea $m=\lfloor\ell^3\rfloor$. En la caja de $m$ filas de Poisson independientes de tasa uno y duración determinista $m\ell$ consideremos
$$
 \mathcal D_m=\mathbb E\big[L_m(0,m\ell)-K_m^0(0,m\ell)\big].
$$
Basta la hipótesis para todo $\epsilon>0$
$$
             |\mathcal D_m-m v_2(\ell)|
                    \le C_\epsilon m\ell^{-11/6+\epsilon}.       \tag{1}
$$
Se deduce de [06, (3)] en su segunda afirmación. Allí se considera la pérdida contra el libre obligando todas las filas, sin las particularidades de arranque o terminación de un perfil. Con tiempos y filas deterministas, reflejar simultáneamente ambos órdenes preserva la ley, la condición de cadena y todas las visitas. No hay marcas en los extremos casi seguramente. En el acierto de [06] hay viabilidad y la pérdida es la de la definición presente. El error $1+\sqrt{m/\ell}=O(\ell)$ queda absorbido por $m\ell^{-11/6}\asymp\ell^{7/6}$. En la excepción, la diferencia con piso cero es no negativa y a lo sumo el total de marcas de media $m^2\ell$. Su segundo momento es polinómico y Cauchy–Schwarz permite absorber la excepción con cualquier potencia. No se integra la pérdida infinita.

### 2. Centro y pendiente

Bajo (1), para todo $\epsilon>0$, uniformemente en toda elección $b_\ell\in\partial^+g(\ell)$,
$$
 \begin{split}
    v(\ell)&=\frac\kappa\ell-\frac{b_P}{\ell^{3/2}}
                            +O_\epsilon(\ell^{-11/6+\epsilon}),\\
    b_\ell&=\beta+O_\epsilon(\ell^{-23/12+\epsilon}).
 \end{split}                                                       \tag{2}
$$
En efecto [67, (1)] con [72, (1)] da $|\mathcal D_m/m-v(\ell)|\le C_\eta\ell^\eta m^{-2/3}$ para todo $\eta>0$. Basta elegir $\eta<1/6$. Para la segunda fórmula tomemos $h=\ell^{1/12}$, $H=2$, $0<\eta<1/2$. La cota [64, (2)] con $\gamma=1/2-\eta$ por [72] da
$$
 |v(\ell+h)-v(\ell)-(\beta-b_\ell)h|
       \le C_\eta\ell^\eta(h^2\ell^{-2}+\ell^{-4}).
$$
La contribución al cociente incremental de $v_2$ es $O(\ell^{-2})$ y el resto de la primera fórmula contribuye $O_\eta(\ell^{-11/6+\eta}/h)$. Los dos errores dominantes tras dividir por $h$ son de orden $\ell^{-23/12+\eta}$. Eligiendo $\eta\le\epsilon$ queda (2). En particular este argumento por sí solo no identifica la corrección de orden $\ell^{-2}$ a la pendiente.

### 3. Una corrección explícita

Consideremos el régimen y acoplamiento de [59, (1)–(2)] con escalas $\tau\sim2\ell K^{2/3}$, $\sigma\sim\sqrt\ell K^{1/3}$, $K\le\ell^\nu$ de grado fijo, $\ell,K\to\infty$. Denotemos por $B_1^G(z)$ el campo con centro
$$
             \chi_1(z)=K(a_0(\ell)-\kappa/\ell)(t-s)
                                     +\beta\tau(y-x)
$$
y sea $\omega=K^{2/3}/\ell^2$. Bajo (1), uniformemente en cada compacto de $s<t$, en todos los perfiles entre semilla y plano y con los redondeos de [59, §2],
$$
          B_1^G(z)=\mathcal L(z)+b_P\omega(t-s)
                                    +o_{\mathbb P}(1+\omega).    \tag{3}
$$
En efecto la diferencia con el campo de [59] es
$$
      K(\kappa/\ell-v(\ell))(t-s)/\sigma
               +(b_\ell-\beta)\tau(y-x)/\sigma.
$$
El primero da la corrección de (3) con error $o(\omega)$ por (2). El segundo en módulo queda acotado sobre el compacto por $C_\epsilon K^{1/3}\ell^{-17/12+\epsilon}=C_\epsilon\sqrt\omega\,\ell^{-5/12+\epsilon}$.

Si $\omega\to r<\infty$ se obtiene el paisaje más la deriva $b_P r(t-s)$. Si $\omega\to\infty$, al dividir por $\omega$ se obtiene $b_P(t-s)$ uniformemente en probabilidad y sin dividir el ínfimo sobre cualquier compacto no vacío tiende a $+\infty$. La convergencia al paisaje con el centro $\chi_1$ equivale por tanto a $\omega\to0$. La necesidad se ve extrayendo subsucesiones en $[0,\infty]$ y usando una marginal, cuya ley no es invariante por una traslación no nula.

Para $k$ entero, $\ell=t/k$, $k\to\infty$, $\ell\to\infty$, $k\le\ell^\nu$, el mismo cálculo en [59, (3)] da con $\omega=k^{2/3}/\ell^2=(k/t^{3/4})^{8/3}$
$$
 \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell}{\sqrt t\,k^{-1/6}}
                    \ \Longrightarrow\ {\rm TW}_{\rm GUE}+b_P r
                                      \qquad(\omega\to r<\infty). \tag{4}
$$
Si $\omega\to\infty$ el lado izquierdo dividido por $\omega$ converge en probabilidad a $b_P$. Para $k=t^{a+o(1)}$ el único exponente en que interviene un cociente adicional es $a=3/4$.

### 4. Dos correcciones explícitas

Con el centro $\chi_2(z)=\chi_1(z)+K b_P\ell^{-3/2}(t-s)$ y con $k(a_0(\ell)-v_2(\ell))$ en la altura, la diferencia respecto de los centros exactos, en unidades de altura, es a lo sumo en cada compacto
$$
 C_\epsilon\left(K^{2/3}\ell^{-7/3+\epsilon}
               +K^{1/3}\ell^{-17/12+\epsilon}\right)              \tag{5}
$$
en el campo y sólo el primer término, sustituyendo $K$ por $k$, en una altura. Basta (2). Se recuperan así el paisaje y Tracy–Widom sin traslaciones para cualquier exponente de crecimiento en $\ell$ estrictamente menor que $7/2$, es decir para $0<a<7/9$ fijo en las coordenadas originales. El control uniforme en el campo procede de [59] con los dos redondeos y en la altura abarca también perfiles medibles escogidos con los relojes. Para $K\le\ell^\nu$ con $\nu<17/4$ se puede conservar $\beta$ si se usa $K g(\ell)(t-s)$ para el otro término. En la altura, sumando al error de [75, (1)] el primer término de (5) multiplicado por la cota de densidad de [65], se obtiene una cota de Kolmogorov para el centro explícito.

En este argumento las estimaciones de defectos que sustentan (1) entran sólo para identificar la expansión en la caja de calibración. El teorema con centro exacto [59] se aplica en todo su rango con independencia de (1). El término residual de (5) no decide si el centro $\chi_2$ basta en el extremo $a=7/9$.

---

<a id="capitulo-10"></a>

## [10] Precio de imponer cortes de la geodésica libre

Se distingue el incremento no negativo al imponer un corte de la corrección con signo dentro de un bloque. Se prueba un enunciado reutilizable con cualquier centro de la regularidad indicada. Las primeras aplicaciones pueden usar la comparación ya obtenida en [06].

### 1. De visitas completas a visitas de un intervalo

Como en [08] las cajas son de relojes de Poisson de tasa uno independientes en una ventana polinómica. Se fija $D=\sqrt\ell$, $q_h=h/\ell$, $s_h=D h^{1/3}$, $w_h=s_h^2$ para toda la ventana. Se usan los últimos cruces de la canónica inferior $\pi$. En cada caja se entiende $D_I$ como déficit respecto del libre para imponer todas las visitas en $I$. $K$ permite factores polilogarítmicos, y cada cota simultánea tiene fallo $O_A(\ell^{-A})$ para cualquier $A>0$. Los extremos físicos admiten límites laterales. Los centros pueden depender de $\ell$.

Sea $5/6\le\xi\le1$. Para un centro $v_*(\lambda)$ se pide en compactos de $\lambda/\ell\in(0,\infty)$
$$
 0\le v_*(\lambda)\le C/\ell,\qquad
 \ell|v_*(\lambda)-v_*(\lambda')|\le
 C_\epsilon\ell^\epsilon\left(|\lambda-\lambda'|/\ell+\ell^{-\xi}\right)
                                                               \tag{V}
$$
para todo $\epsilon>0$. Supongamos que simultáneamente en todas las cajas de alturas $h$ y pendientes temporales comparables $\lambda$,
$$
 |D_{\rm total}-h v_*(\lambda)|\le C_\epsilon\ell^\epsilon B_h,\qquad
 B_h=1+\sqrt{q_h}+q_h\ell^{-\xi}.                                \tag{D}
$$
Es [06, (3)] cuando $\xi=5/6$ y $v_*=v$ de [02]. En el uso local de este apartado basta conocer (D) hasta la altura en estudio, en compactos ampliados. En todas las implicaciones con pérdida arbitraria $\ell^\epsilon$ se aplica la hipótesis con una pérdida menor, por ejemplo $\epsilon/20$.

Se tiene entonces simultáneamente
$$
 |D_I-|I|v_*(\lambda)|\le C_\epsilon'\ell^\epsilon B_{|I|}
                 \quad\text{para todo intervalo }I.             \tag{1}
$$

**Prueba.** Sea $l=|I|$. Para $l\le\ell$ basta encerrar $I$ en un tramo de $l'=\min(h,\max(l,\lceil\Lambda^{12}\rceil))$ filas consecutivas y usar la restricción de la canónica entre sus propios cortes. La pendiente es comparable por [08, (2)] o por ser toda la caja. Se imponen todas las visitas allí, de costo $O_\epsilon(\ell^\epsilon)$ por (D), y se conserva fuera la canónica. Incluimos el intervalo vacío con costo cero. Para $l\ge\ell$ se hace esto mismo en $I$ sin ampliación. La pendiente relativa cambia en $\le K l^{-1/3}$ por [08, (2)] y
$$
 q_l l^{-1/3}\le B_l.                                             \tag{2}
$$
En efecto si $l\le\ell^3$ es a lo sumo $\sqrt{q_l}$ y si $l\ge\ell^3$ es a lo sumo $q_l/\ell$. Se obtiene el signo alto por (V).

Para el signo bajo basta un óptimo de visitas de pérdida $b<l v_*(\lambda)\le C q_l$. Por [08, (2)] en la restricción a $I$, su cambio relativo de pendiente es
$$
 \Delta\le K l^{-1/3}+C\sqrt{b/(Dl)}
          \le K(l^{-1/3}+\ell^{-3/4}).
$$
Esta restricción visita todas las filas entre sus propios cortes. Reoptimizarla libremente reduce el déficit global a un valor no negativo
$$
 b'\le b-D_{\rm total}^{I}\le
 C_\eta\ell^\eta\big(B_l+q_l K\ell^{-3/4}\big)
$$
por (D), (V), (2) y la pendiente ya comparable, para $\eta$ arbitrario. Se conservan los cortes, por lo cual
$$
 q_l\Delta\le K q_l l^{-1/3}
             +C q_l\sqrt{b'/(Dl)}
 \le C_\eta'\ell^{2\eta} B_l .
$$
En la última desigualdad se usó $B_l/q_l\le 2q_l^{-1/2}+\ell^{-\xi}$ y
$\ell^{-3/4}\sqrt{B_l/q_l+\ell^{-3/4}}\le C B_l/q_l$, pues $B_l/q_l\ge\ell^{-1}$. Las dos aplicaciones de duración son admisibles por el margen verificado en la primera. Aplicar de nuevo (V) y (D) al costo que ya se pagó en $I$ demuestra (1). Esta prueba controla el cambio de centro de una restricción sin suponer convexidad de $v_*$.
### 2. Un solo corte en un padre escogido por la canónica

En una caja raíz **determinista** de $M\le\ell^3$ filas, pendiente $\lambda\asymp\ell$, sea $P$ una franja determinista de $H$ filas, $\ell^{1+c}\le H\le M$ para $c>0$ fijo. Se elige un corte determinista $f$ en su tercio medio, con hijos $P_1,P_2$. Las cajas sobre estas franjas usan siempre los cortes temporales de la canónica **raíz**. Sea $J$ un intervalo de visitas de la raíz. Para una franja $U$ escribimos $D^\pi(U)=D^{U}_{J\cap U}$ calculado entre esos tiempos. Ponemos
$$
 X(P,f)=D^\pi(P_1)+D^\pi(P_2)-D^\pi(P)\ge0.                        \tag{3}
$$
La desigualdad es concatenación y aditividad del libre a lo largo de $\pi$. En caso de inviabilidad en alguna de las tres cajas ponemos $X=0$. Por (D) y [08, (2)] esto sólo puede suceder en la excepción simultánea. Los cálculos son uniformes en $J$ y la mayoración vale incluso para el supremo en $J$ con esa convención.

Sea $\ell^{1+c}\le r\le H$, $r\le\ell^{3/2}$. Para una partición jerárquica del intervalo de $M$ filas en bloques terminales de tamaños $\asymp r$, con divisiones en el tercio medio, admitiendo ajustar constantes fijas en las cotas de altura, se tiene bajo (V) y (D)
$$
 \mathbb E\sum_{P\ {\rm interno}} X(P,f_P)
 \le C_\epsilon \ell^\epsilon q_M
 \left(\frac1{s_r}+\frac{1+q_M\ell^{-2\xi}}{\ell^{5/4}}\right).
                                                                  \tag{4}
$$
Basta una partición determinista de profundidad logarítmica en la que todos los padres tienen altura al menos $c' r$ y están contenidos en la raíz, incluso si sólo se parte una subfranja. La regularidad para la demostración se pide en toda la ventana antes de seleccionar los tiempos. En particular se puede telescopar (3) en el evento simultáneo.

#### 2.1. Anclas de un incremento positivo

Fijemos un óptimo restringido del padre. Una marca común es una que recoge también $\pi$. Para $h$ en la lista $H, H/2,H/4,\ldots$ que se detiene en $[\ell^\delta,2\ell^\delta)$ con $0<\delta<\min(c/4,1/16)$, buscamos una marca común a cada lado de $f$ a distancia en filas entre $h/8$ y $h$. Las distancias se miden desde la frontera del corte (las filas más cercanas están a distancia $1/2$). Se admiten los extremos del padre como anclas ficticias en $h=H$. Elegimos la **menor** escala con ambas anclas y congelamos esas dos marcas reales o los extremos usados. El redondeo de las fracciones no altera las comparabilidades.

La subcaja central entre anclas incluye la fila de cada marca real, pero el tiempo va desde justo después de la primera hasta justo antes de la segunda, omitiendo ambas marcas. Para un extremo ficticio se usa el mismo corte del padre. La canónica restringida es libre entre estos extremos por sustitución, y la rival es óptima para las visitas de $J$ en las filas interiores, quitando de la exigencia cualquier fila de una marca congelada. El intervalo resultante $I$ puede ser vacío. No se elimina una fila del borde ficticio. Las dos rutas se prolongan hacia las marcas congeladas sin conflicto, incluso si se recogen más marcas en la fila de la ancla. La altura $n$ es comparable con $h$. En esta caja las duraciones libres total y hasta y desde $f$ tienen pendientes relativas a $\lambda$ iguales a $1+O_{\log}(h^{-1/3})$. En efecto el tiempo de cada marca de $\pi$ está entre sus dos cortes contiguos. Cada duración se encierra por duraciones canónicas con diferencia de a lo sumo dos filas y se usa [08, (2)]. El mismo argumento vale con una marca de borde y un extremo ficticio.

Sea $b$ el déficit de la rival en esta caja y sea $\mu$ su pendiente de caja. Se tiene $b=D_I$ por optimalidad, con $b\le C_\eta\ell^\eta q_h$ si $h\ge\ell$ y $b\le C_\eta\ell^\eta$ si $h<\ell$, por (1). Para imponer $f$ en el padre basta sustituir dentro de las anclas por dos óptimos de las visitas en los dos lados del corte canónico. Antes y después de las anclas permanecen los tramos de la rival. La concatenación es viable y las filas con marcas congeladas siguen visitadas. Por (1), (V) y (2), el déficit de ese reemplazo frente al libre central es $\le |I|v_*(\mu)+C_\eta\ell^{2\eta}B_h$, mientras que $b\ge |I|v_*(\mu)-C_\eta\ell^\eta B_h$. Por tanto
$$
 X(P,f)\le C_\eta'\ell^{2\eta}B_h.                               \tag{5}
$$
Si $X(P,f)>0$, debe además haber una **omisión de la canónica** en $I$, pues en otro caso la canónica central ya visita $I$, tiene déficit cero y respeta el cruce impuesto. Así, en la escala mínima basta una omisión a distancia $\le 3\ell^\delta$ del corte.
#### 2.2. El precio de la escala elegida

Fuera de la escala mínima, la escala anterior $h/2$ fracasó en algún lado del corte. En ese lado el tramo de distancias entre $7h/100$ y $h/10$ no contiene marcas comunes, porque está dentro de $[h/16,h/2]$. También está estrictamente entre las anclas elegidas y a distancia $\gtrsim h$ de ellas, incluso si se utilizó un extremo ficticio. En cualquier corte $f'$ de ese tramo mantenemos el cruce **de la rival** y liberamos las dos partes de la caja central. Afirmamos que se obtiene una cadena de déficit $\le C_\eta\ell^{5\eta}B_h$ en la raíz, prolongando con $\pi$ fuera de las anclas.

Para $h<\ell$ basta el déficit $b$ ya acotado. Para $h\ge\ell$, las dos duraciones de la rival tienen pendientes comparables a $\mu$ por [08, (2)], pues
$$
 h^{-1/3}\sqrt{\Lambda+b/s_h}
     \le K h^{-1/3}+C_\eta\ell^{\eta/2-3/4}.
$$
El costo agregado de las visitas en las dos subcajas acota por abajo la ganancia al liberarlas, por (1) con los intervalos correspondientes. Así, si $\Delta$ acota los dos cambios relativos de pendiente y $b'$ es el déficit restante, entonces
$$
 b'\le C_\eta\ell^{2\eta}(B_h+q_h\Delta).
$$
Se vuelve a usar [08, (2)] con $b'$ conservando el cruce, como en §1. Se obtiene $q_h\Delta\le C_\eta\ell^{2\eta}B_h$ (aumentando el exponente en $\eta$ si se absorben logaritmos), y de ahí la afirmación. La subcaja central se prolonga con las marcas congeladas y con $\pi$, por lo que su déficit se transfiere sin costo a la raíz.

Fijamos un parámetro $0<\zeta<1/20$ y usamos dentro del tramo vacío de marcas comunes bloques completos de una malla determinista de tamaño
$$
 m=\lfloor\min(h/1000,\ell^{9/4-\zeta})\rfloor.
$$
Hay $\gtrsim h/m$ bloques. La suma de los déficits locales de la rival original en ellos es $\le b$, por sustitución en la caja entre anclas. Para $h\ge\ell$ la fracción que supera $s_m/(2\Lambda)$ es por tanto
$$
 \le K\ell^\eta q_m/s_m\le K\ell^{\eta-2\zeta/3}=o(1)
$$
si $\eta<\zeta/4$. Si $h<\ell$, $b\ll s_m/\Lambda$ directamente. La duración de $\pi$ en los bloques es comparable por [08, (2)]. Por [08, §3], en cada bloque restante hay una frontera de su malla en que los tiempos de la rival y de $\pi$ difieren al menos en $w_m/\Lambda^3$. Se requieren así $\gtrsim h/m$ cortes distintos, entre $O_{\log}(h/m)$ candidatos en los dos tramos deterministas. La disjunción se usó antes de liberar, la separación se conserva en el corte elegido al liberar.

Por [08, (4)] de peso uno en la raíz, la probabilidad para cada corte de un testigo con el déficit anterior es $\le K\ell^{5\eta}B_h/s_m$ más el fallo arbitrario. En efecto, los márgenes son $\gtrsim h$. El cociente $B_h/s_m$ tiende a cero con margen de potencia. Hasta $m\asymp h$, el último término de $B_h/s_h$ es $h^{2/3}\ell^{-3/2-\xi}$ y los otros dos son $\le C(\ell^{-1/2}+h^{1/6}/\ell)$. Después del tope $s_m\asymp\ell^{5/4-\zeta/3}$ y $B_h\le C\ell^{7/6}$ para $h\le\ell^3$. Se toma $\eta$ suficientemente pequeño. Al multiplicar (5) por la cuenta de testigos y dividir por la multiplicidad necesaria se obtiene para $h\ge\ell$
$$
 \mathbb E[ X(P,f){\bf1}_{\{\text{escala } h,\ {\rm regular}\}} ]
 \le K\ell^{7\eta} B_h^2/s_m+O_A(\ell^{-A}).                     \tag{6}
$$

Para $h<\ell$ usamos además la omisión necesaria de §2.1. En cada corte candidato cobramos el número de omisiones de $\pi$ a distancia $\le 2h+2$ de $f$, a un lado y al otro de ese candidato separadamente. Por [01, §5] cada una tiene probabilidad $\le K/\ell$, ya que $f$ dista $\gtrsim H\gg\ell$ de los bordes de la raíz. Se conserva la canónica con su costo en esa cara al usar [08, (4)]. El precio es $\le K\ell^{7\eta}q_h/s_h$ en lugar del derecho de (6), porque $m\asymp h$ y $B_h=O(1)$. En la escala mínima el precio directo de §2.1 es $\le K\ell^{2\eta+\delta-1}$. Esta cantidad es $O(K\ell^{2\eta}\ell^{-5/6})$. Los fallos de regularidad global se pagan por momentos polinómicos de las marcas con la convención de (3).

#### 2.3. Suma

En $h\ge\ell$, $B_h^2\le C q_h(1+q_h\ell^{-2\xi})$. Para un padre de altura $H$, la suma diádica de $q_h/s_h$ hasta $H$ es $O(q_H/s_H)$, por crecimiento como $h^{2/3}$. Los términos que incluyen $q_h\ell^{-2\xi}$ antes del tope tienen este factor acotado, pues $9/4-\zeta<1+2\xi$. Desde el tope se usa $\ell^{-5/4+\zeta/3}(1+q_M\ell^{-2\xi})$ por $q_h$. Las escalas pequeñas cuestan a lo sumo $K\ell^{7\eta}q_\ell/s_\ell$ por padre. Como $H\gtrsim r$, el precio combinado por padre es
$$
 \le K\ell^{7\eta} q_H\left(s_r^{-1}+
           (1+q_M\ell^{-2\xi})\ell^{-5/4+\zeta/3}\right).
$$
La suma de $q_H$ en los padres es $O(q_M\log M)$. Escoger primero $\zeta$ y luego $\eta$ suficientemente pequeños según $\epsilon$ da (4). Para una selección diferente del óptimo se puede sumar sobre los mismos testigos necesarios. En particular no se condicionó la ley de los tiempos del padre a la decisión de imponer el corte.
### 3. Puntaje local de un bloque completo

Fijar $r=\lceil\ell^\alpha\rceil$, $1<\alpha\le3/2$. Todos los parámetros se toman a la escala común $\ell$. En un bloque $P_i$ de $r$ filas de la canónica, sea $D_i^\pi$ el déficit de las visitas a **todas** esas filas entre sus propios cortes canónicos. Escribamos $S_i^{[r]}$ por la suma en el bloque de los costos individuales que se obtienen minimizando el costo de **visitar la fila omitida** entre dos marcas canónicas a distancia $\le r$ en filas a ambos lados de la fila omitida, manteniendo ambas. Cada costo se trunca por arriba en $K_*$ suficientemente grande, se usa ese tope si no hay candidato y se usa cero si la fila está visitada. Se consideran bloques con márgenes $\ge4r$ en la caja. Por (Dur) hay marcas cercanas y el corte canónico al entrar o salir del bloque se lee allí. Más precisamente, el último cruce antes de la siguiente marca recogida se toma justo antes de esa marca, y si no hay marca en el radio de lectura $r$ se define todo el puntaje siguiente como cero. Esta última convención falla con probabilidad de potencia arbitraria. Definimos
$$
 F_i=[D_i^\pi-S_i^{[r]}]_{-L}^{L},
 \qquad L=\ell^\eta q_r,\qquad g_r=q_r\ell^{-5/6}.                 \tag{7}
$$
Los corchetes son recorte al intervalo indicado, con saturación en $L$ para inviabilidad. Aquí $\eta>0$ puede ser arbitrariamente pequeño. La regla es invariante bajo traslaciones temporales, sólo lee la canónica y los relojes del bloque ampliado en $r$ filas a cada lado, y no depende de la pendiente. Las marcas posteriores al corte de salida no se usan dentro del cálculo del libre del bloque. En la rejilla de la palabra, si no se abandona la fila hasta el último instante antes de una marca situada varias filas más arriba, todos los cortes intermedios se hacen en ese límite lateral. El último cruce se determina así por la lista de marcas recogidas.

En el evento simultáneo, por [06, (3)] y (SP), no actúa el recorte de (7) tomando pérdidas de potencia menores que $\eta$. Para una caja raíz determinista de altura $M$ y un bloque con esos márgenes,
$$
 \mathbb E |S_i^{[r]}-S_{P_i}|\le K q_r/s_r.                      \tag{8}
$$
En efecto la discrepancia exige, salvo excepciones de inserción corta, que el arco de la visita individual tenga longitud $\ge r$ en un lado. En una banda de altura comparable con $r$ de ese lado se usan (Sep) y (4) de [08] en la raíz con costo la omisión por $\pi$ en la fila. La probabilidad de omisión es $\le K/\ell$ por [01, §5]. El número de candidatos por fila es polilogarítmico y el costo de la discrepancia también, salvo las excepciones pagadas por momentos.

**Primera media en una caja de altura comparable con $r$.** Si $M\asymp r$ y los márgenes son sólo $\ge c' r$ para una constante $c'>1$ fija, entonces
$$
 \mathbb E|F_i|\le C_\epsilon\ell^\epsilon g_r.                    \tag{9}
$$
Se puede disminuir el margen de (8) hasta el mismo valor manteniendo el radio $r$. En el signo bajo de $D_i^\pi$ se usa que imponer sólo las visitas del bloque a nivel de la caja raíz cuesta a lo sumo $D_i^\pi$. El ahorro frente a $S_{P_i}$ se acota por [01, (5)] y [02, §5] en la raíz, con la potencia $5/6$. En el paso de [02, §5] del evento simultáneo (U) al ahorro de arcos largos se puede tomar cualquier intervalo de visitas, pues el conteo de cortes usa $M$ y en cada subcaja (U) vale para cualquier intervalo. La condición $|J|\ge M/2$ fue necesaria para invocar (I) en la inducción que ya dio (U). Se usan aquí $M\asymp r\le C\ell^{3/2}$ y $M\ge\ell^{1+c}$ con $c<\alpha-1$.
En el signo alto de $D_i^\pi$ se usa la prueba de [06, §§1–2] **respecto de la canónica raíz**. Llamamos fallidas del bloque a las omisiones de $\mathcal X$ de [01, (4)] y a las otras cuyo injerto aislado de costo $c_j$, elegido como en [06, §1], no deje $3d_j$ filas hasta ambos bordes del bloque. Aquí $d_j$ es el máximo de la longitud de su arco y $\lceil\ell^{1/8}\rceil$. Las restantes se reparan dentro del bloque con ese injerto. Los intervalos de radio $2d_j$ son disjuntos y tienen marcas en los extremos. Se aplica la reparación de [06, §2] en el bloque entre cortes canónicos. La inserción de los injertos no toca los cortes de borde ni las últimas $m$ filas de la escalera terminal de esa prueba. El costo es a lo sumo
$$
 S_{P_i}+K\,\#\{\text{fallidas del bloque}\}.                     \tag{10}
$$
Aquí **no** se agrega una constante polilogarítmica si la cuenta es cero. Si no hay fallidas, insertar todos los arcos en $\pi$ visita ya todas las filas entre los dos cortes y basta. Si hay una o más se cobra la escalera adicional a una de ellas. La falta de una marca en la última fila queda así incluida. Las excepciones se pagan en el puntaje truncado.

Por [01, (4)] el costo esperado de las primeras fallidas es $\le C_\epsilon\ell^\epsilon g_r$. Para las segundas, las omitidas en las $O(\ell^{1/8})$ filas extremas cuestan $K\ell^{-7/8}$. Si el arco tiene largo en $[h,2h)$ con $h\gtrsim\ell^{1/8}$ y $h\le2\ell$, la visita individual da una rival de déficit polilogarítmico disjunta de $\pi$ en el interior del arco. En una banda de altura $\asymp h$ estrictamente interior se aplica (Sep). Los candidatos de la malla a distancia $O(h)$ del borde artificial son polilogarítmicos y tienen márgenes en la raíz de orden $r$. En (4) de [08] se cobra el número de omisiones en las $O(h)$ filas de borde, a un lado y otro del candidato separadamente. La cuenta esperada es $K q_h/s_h$ por escala. Su suma es $K\ell^{-5/6}\le K g_r$. Esto acredita (10) en media en el evento regular y con (8) prueba (9).

**Supremo en los extremos de la banda.** En la banda determinista de $9r$ filas centrada en $P_i$, sean las entradas y salidas dos celdas deterministas de anchura $\le K w_r$, diferencia de centros $9r\lambda+O_{\log}(w_r)$. Entonces
$$
 \mathbb E\sup_{\text{dos extremos}} |F_i|\le C_\epsilon\ell^\epsilon g_r .
                                                                  \tag{11}
$$
Se aplica [02, §2, (TRm)] usando (9) en los vértices de todos los recortes. Los recortes dejan en cada lado más de $2r$ filas desde el bloque, conservan el radio de lectura, la regla y el truncamiento. En caso de coincidencia entre encuentros, los tiempos de los cortes del bloque se conservan porque se leen en las propias marcas interiores. En la excepción en que falta una marca en el radio se usa la misma regla local de cero. El valor absoluto es un puntaje canónico local no negativo, acotado por el polinomio $L$. Los anchos polilogarítmicos se cubren primero con celdas de ancho $w_r$. La pérdida de potencia de entrada en (9) se toma menor que $\epsilon$. Esto prueba (11) sin necesidad de la ley de reinserción.

---

<a id="capitulo-11"></a>

## [11] Costos individuales con dos retardos

Extensión de [04, (CI)] y [02, (I)] a $M\le\ell^3$. El aumento del radio de lectura hasta $\ell^{3/2}$ en [04, §6] por sí solo perdería una potencia en Taylor. Se separan dos retardos y se suman primero las discrepancias respecto del radio corto.

### 1. Enunciado

Sea una caja **determinista** de $M$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le C\ell^3$ con $c>0$ fijo. Usamos $D=\sqrt\lambda$, $q=M/\lambda$, $q_h=h/\lambda$, $s_h=D h^{1/3}$ y $v(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}$. Con los costos individuales y las omisiones de la canónica inferior de [04], para cualquier conjunto determinista $\mathcal J$ con márgenes $\ge\alpha M$ de ambos bordes, $\alpha>0$ fijo, vale
$$
 \mathbb E\left|\sum_{j\in\mathcal J}
 (c_j-\kappa_D{\bf1}_{O_j})\right|\le C_\epsilon\ell^\epsilon\sqrt q .
                                                                   \tag{1}
$$
Si $J$ es un intervalo con esos márgenes y $|J|\ge M/2$, entonces
$$
 \mathbb E|S_J-|J|v(\lambda)|\le C_\epsilon\ell^\epsilon\sqrt q.  \tag{2}
$$
Las cotas son uniformes en los parámetros indicados. Para $M\le\ell^{5/2}$ bastan [04] y [05]. Suponemos de aquí en más $M\ge\ell^{5/2}$.

### 2. Tests en dos radios

Sean $m_0=\lceil\ell\rceil$, $m_1=\lceil\ell^{3/2}\rceil$, $X_j=c_j-\kappa_D{\bf1}_{O_j}$. Para cualquiera de los radios $m=m_i$ y cada familia $Y_j$ de módulo $\le1$ legible en la canónica y los relojes hasta $j-1-m$ se tiene
$$
 \sum_{j\in\mathcal J}|\mathbb E X_j Y_j|
 \le C_\eta\ell^\eta q\left(1/s_m+\ell^{-1/4} M^{-5/18}\right).     \tag{3}
$$
Es [04, (E3)] con el radio indicado. Verificamos los rangos. La inversión de [04, §3] usa la marca duplicada a $m$ filas de la omisión y conserva ese prefijo. El bloque de separación tiene altura y distancia al corte comparables con $m\ll M$. La prueba de (R2)–(R3) sólo usa [08, (2), (4) y §3] en esos tamaños, con presupuestos $K\sqrt H$ y $u+1$ que son menores que $s_m$ con margen de potencia. Para las ventanas de [04, §5] se elige de nuevo
$$
 \sqrt H_{\rm max}=\ell^{-\rho}\min(s_m,\ell^{1/4}M^{5/18}),\quad
 \sqrt H_{\rm min}=\ell^\rho ,
$$
con $\rho>0$ suficientemente pequeño según $\eta$. Se tiene $\sqrt H_{\rm max}\ll s_M$ con margen, por lo cual (P) y [03, (8)] valen sin cambio. Al sumar el precio de pisos se usa
$M(\sqrt H_{\rm max}/s_M)^5\le C q\ell^{-1/4}M^{-5/18}$. En (R3), si la rival de retorno se mantiene en el radio $m/100$ su test continúa en la cara del corte que no se remuestrea. Si sale de él, se localiza una banda de separación comparable con $m$. Los radios de retorno temporal de (R1) siguen siendo $\ll s_m^2$ con margen. Se ha usado $\sum_j\Pr(O_j)\le K q$ y no se ha usado una cota de dispersión sobre $m_1$ filas al deducir (3).

Sean $\widehat c_j^{i}$ los costos localizados entre marcas canónicas en radio $\lfloor m_i/100\rfloor$ como en [04, §6], con el mismo tope polilogarítmico $K_*$ fijado a la escala raíz. Escribimos $\xi_j^i=\widehat c_j^i-\kappa_D{\bf1}_{O_j}$ y ponemos todas las variables de suma en cero fuera de $\mathcal J$. Por el argumento de (R2) de [04] para la discrepancia de un óptimo individual y (SP),
$$
 \begin{split}
 &|\xi_j^i|\le K{\bf1}_{O_j},\qquad
 \sum_j\mathbb E|X_j-\xi_j^i|\le K q/s_{m_i},\\
 &\sum_{j\in I}|\xi_j^i|\le C_\eta\ell^\eta(1+|I|/\ell)
      \quad\text{simultáneamente en }I                               \end{split}\tag{4}
$$
con excepción de potencia arbitraria en la última cota. Los momentos del total de marcas pagan las excepciones si aparece $X$. La primera cota de discrepancias usa que la falta de un injerto de costo óptimo local da un arco óptimo que sale del radio.
### 3. Prueba de (1) y (2)

Escribamos $a=\sqrt q$, $\Phi(x)=\sqrt{a^2+x^2}$, $Z_j=\sum_{i\le j}\xi_i^1$. Como en [04, §6],
$$
 \mathbb E|Z_M|\le a+\sum_{j\in\mathcal J}\mathbb E[\xi_j^1\Phi'(Z_{j-1})]
                +K q/a.
$$
Aquí y en lo que sigue se usa $\sum\mathbb E|\xi_j^1|+\sum\mathbb E(\xi_j^1)^2\le K q$. Se sustituye el argumento de la derivada por $A_j+B_j$ con
$$
 A_j=\sum_{i\le j-2m_1}\xi_i^1,\qquad
 B_j=\sum_{j-2m_1<i\le j-2m_0}\xi_i^0.
$$
La supresión de las últimas $2m_0$ filas cuesta en total $C_\eta\ell^\eta K q/a$ por (4) y $\|\Phi''\|_\infty\le1/a$. El cambio de radio en las precedentes cuesta a lo sumo
$$
 \frac1a\mathbb E\sum_i|\xi_i^1-\xi_i^0|
                        \sum_{i<j\le i+2m_1}|\xi_j^1|
 \le C_\eta\ell^\eta K(q/s_{m_0}) q_{m_1}/a+O_A(\ell^{-A}).
$$
Se sumó primero sobre las filas posteriores a cada discrepancia, usando (4). Los truncamientos pagan toda excepción. Como $q_{m_1}\asymp\ell^{1/2}$ y $s_{m_0}\asymp\ell^{5/6}$, el error es admisible.

Se cambia ahora el factor exterior $\xi_j^1$ por $X_j$ con costo $Kq/s_{m_1}$. El test $\Phi'(A_j)$ se lee hasta la fila $j-1-m_1$ y su contribución absoluta sumada se acota mediante (3) por $C_\eta\ell^\eta q(s_{m_1}^{-1}+\ell^{-1/4}M^{-5/18})$. En efecto se cuenta el radio de lectura de la última variable incluida. La diferencia
$$
 \Phi'(A_j+B_j)-\Phi'(A_j)
$$
se lee hasta la fila $j-1-m_0$. Por (4) puede recortarse a módulo $C_\eta\ell^\eta q_{m_1}/a$ con costo despreciable. Usando (3) para el radio corto, su contribución absoluta sumada es a lo sumo
$$
 C_\eta'\ell^{2\eta}(q/a)q_{m_1}
                  (s_{m_0}^{-1}+\ell^{-1/4} M^{-5/18}).
$$
No se condicionó ningún test al evento de (4).

Finalmente $s_{m_1}\asymp\ell\gtrsim a$ y
$a\ell^{-1/4}M^{-5/18}\lesssim M^{2/9}\ell^{-3/4}\lesssim\ell^{-1/12}$, con $q_{m_1}\lesssim a$. Aplicando (4) también al cambio en $Z_M$ y tomando $\eta<\epsilon/4$ se obtiene (1).

Para (2) usamos la prueba de [05, (N)] extendida hasta $C\ell^3$. En concreto $n_*\asymp M^{1/3}\le C'\ell$ deja $np=O(1)$ en [05, (12)] y la suma de raíces de los costos duales $K q n/\ell$ es $O_{\log}(\sqrt q)$. El término final $q M^{-1/3}$ es $O(\sqrt q)$, sin exigir una ganancia estricta. El factor $\kappa_D$ es acotado y por [03, (13)]
$$
 \kappa_D(1+\sqrt\lambda)^{-2}
       =v(\lambda)+O(\ell^{-2}).
$$
El error acumulado es $O(q/\ell)=O(\sqrt q)$, lo cual da (2). El término $O(\ell^{-2})$ debe conservarse o recalcularse si se aumenta más la altura.


### 4. El extremo de la estimación de conteo

El margen inferior $M\ge\ell^{1+c}$ asegura $q\gg1$. La comparación de pendientes de [05, (10)] sigue hasta $n\le M^{1/3}$ por la comparación estacionaria de [05, §4]. En la escala inicial el precio de $p^2+pW_1$ en el tubo malo es $\le Kq\ell M^{-5/3}\le KqM^{-1/3}$. Para $W_2$ basta la cota ordinaria $Kp^2/M$ a corte y fila fijos de [05, (11)] en el corredor, que da $Kq M^{-1/3}$ al integrar. Allí se quita el pivote antes de usar las dos composiciones independientes con sus paredes. La cota para el techo futuro estrecho se obtiene sumando la repulsión cúbica de [113, (2)] con el peso inverso cuadrático.

En los tubos buenos de [05, (12)] absorber $p^3$ en $O(p^2/n)$ requiere $np=O(1)$. Esto vale hasta $C^{1/3}\ell$. La proyección inicial cuesta $Kq$ en norma dual cuadrática integrada y el paso de tamaño $n$ cuesta $K q n/\ell$ con la multiplicidad antigua. Las raíces se suman por progresión geométrica y $n_*/\ell=O(1)$. El paso de tubo bueno a malo cuesta $Kq n^{7/2} M^{-5/3}\le Kq M^{-1/2}$ por escala en primera media y el terminal cuesta $Kq/n_*\lesssim Kq M^{-1/3}$. La herencia fallida sigue siendo de potencia arbitraria. En la comparación original de [05, (1)] se paga también $K(1+qM^{-1/3})$. Finalmente
$$
 \frac{q M^{-1/3}}{\sqrt q}=\frac{M^{1/6}}{\sqrt\lambda}=O(1)
$$
en todo este rango. La estimación (N) de [05] se mantiene con constante dependiente de $C$ y del compacto. El mismo cociente permite reponer la corrección lineal de [18, (1)] por [08, (2)]. En el extremo sólo se requiere acotación.

---

<a id="capitulo-12"></a>

## [12] Reinserción de una banda y ley del entorno del cruce óptimo

Una estimación de decorrelación para un puntaje canónico local en una caja determinista. Se usa el radio exterior más grande que permita determinar un prefijo, y se telescopa el cálculo de los dos cruces interiores. El costo del retorno al máximo se cobra también en la intersección con el fallo de determinar el prefijo. Toda la información sobre visitas impuestas entra mediante una sola media a extremos móviles en una banda.

### 1. Enunciado

Usamos $s_u=\sqrt\ell\,u^{1/3}$, $w_u=s_u^2$, $q_u=u/\ell$, $\Lambda=\log(2+\ell^{2P+4})$, y $K$ para potencias fijas de $\Lambda$ que pueden cambiar. Todas las alturas, escalas y ventanas son de orden a lo sumo polinómico en $\ell$, de grado prefijado. La pendiente temporal $\lambda$ satisface $\lambda/\ell\in[c,C]\subset(0,\infty)$. Se amplía ese compacto por factores fijos para las estimaciones locales. Las leyes físicas son las de filas independientes de Poisson de tasa uno, extendidas a toda la recta cuando convenga.

Una banda $B$ de $H=9r$ filas con $r\ge\ell^\gamma$, $\gamma>0$ fijo, tiene un puntaje $Z$ que sólo lee sus relojes y la restricción de la canónica a ella. Se aplica la misma regla en la caja de $B$ entre los propios cortes de entrada y salida. La regla está definida para todo par de cortes con duración positiva, incluidos los límites laterales, es conjuntamente boreliana en los relojes, las posiciones y los lados de los cortes, invariante por traslación de tiempo y no depende de $\lambda$. El supremo de sus módulos sobre celdas se supone medible (basta medibilidad para la completación). La regla puede depender de $\ell,r$. Su módulo se acota por una potencia fija de $\ell$. Se supone que hay un $g>0$ entre potencias fijas de $\ell$ y de $\ell^{-1}$ con
$$
 \mathbb E\sup_{x\in I,\,z\in J}|Z(B;x,z)|\le C_\epsilon\ell^\epsilon g
                                                                  \tag{G}
$$
para todo $\epsilon>0$. Aquí $I,J$ son celdas deterministas de ancho $\le w_r$ y distancia de centros $H\lambda+O_{\log}(w_r)$, en la ley de las solas filas de $B$. En particular [10, (7), (11)] da (G) con $Z=F_i$, $r=\lceil\ell^{3/2}\rceil$, $g=q_r\ell^{-5/6}$.

En una caja raíz determinista de $M$ filas y duración $T=M\lambda$, la banda empieza tras $f$ filas y quedan $M-H-f$ filas a la derecha. Supónganse ambos márgenes $\ge c_0 M$, con $c_0>0$ fijo. Para la canónica inferior de la raíz, $Z$ sin argumentos denota el puntaje en sus cruces de $B$. Se usa cero en duración nula. Hay un número $z_r(\lambda)$ construido en §3 con la regla y la ley de dos pares ordenados de relojes que satisface
$$
 |z_r(\lambda)|+\mathbb E|Z|\le C_\epsilon\ell^\epsilon g.       \tag{1}
$$
Si $m\le f/2$, $m\ge r\ell^{\gamma'}$ con $\gamma'>0$ fijo, e $Y$ es un test de módulo $\le1$ leído en la canónica y los relojes hasta la fila $f-m$, incluyendo el tiempo y el lado de su último corte, vale
$$
 \left|\mathbb E\big[(Z-z_r(\lambda))Y\big]\right|
 \le C_\epsilon\ell^\epsilon g\,s_r/s_m.                        \tag{2}
$$
Para cada $A>0$ fijado **antes** del horizonte de §3,
$$
 |z_r(\lambda)-z_r(\lambda')|
 \le C_{\epsilon,A}\ell^\epsilon g
       \min(1,r^{1/3}|\lambda-\lambda'|/\ell)+C_A\ell^{-A}.       \tag{3}
$$
Se fija en §3 una longitud universal finita, de grado arbitrariamente grande. Para (3) con error $O_A(\ell^{-A})$ se escoge ese grado en función de $A$ y de la cota polinómica del puntaje. Las constantes se permiten uniformemente para el rango polinómico fijado. En (1) no se necesita la separación $m/r$. Los tests no han de ser independientes del resto de la canónica. El prefijo no incluye la rejilla de marcas de filas futuras ni sus etiquetas.

### 2. El problema sin la banda y los cruces candidatos

Fijemos $\lambda_0$ con $|\lambda_0-\lambda|\le C_1\ell r^{-1/3}$. Normalmente será $\lambda$. Se suprime $B$ y se adelanta el sufijo en $V_0=H\lambda_0$. En la caja reducida de $M-H$ filas con tiempo $T'=T-V_0$ sean $A(x)$ el libre del prefijo hasta $x$ y $C(x)$ el libre del sufijo desde $x+V_0$ hasta $T$. Es una caja determinista de pendiente
$$
 \theta=T'/(M-H),\qquad |\theta-\lambda|/\ell\le C r^{2/3}/M.
$$
Sea $s$ el último cruce óptimo de $A+C$, entendido en el borde derecho de una meseta con su lado elegido. Por [08, (2)] está a distancia $O_{\log}(w_M)$ del centro $f\theta$ y lejos de ambos extremos físicos salvo fallo de potencia arbitraria. En el caso interior, casi seguramente allí cae $C$ una unidad y el valor máximo es $A(s)+C(s-)$. La marca que cae no es una marca de $A$. Las dos orientaciones crecientes se leen como en [04, §2].

Al reinsertar las filas se maximiza
$$
 A(x)+L_B(x,y+V_0)+C(y).                                         \tag{4}
$$
La canónica escoge el máximo con la entrada más tardía y luego la salida más tardía. En efecto, por el orden de las canónicas o por mínimo y máximo coordenados de los cortes, existe un óptimo con todos los últimos cruces. Después se toma la canónica de la banda. Los límites laterales en $x$ y $y+V_0$ se eligen en ese mismo orden. Con procesos de saltos finitos en compactos se usan los extremos de las mesetas. Las potenciales restricciones de $A,C$ al dominio reducido son inocuas en los cruces verdaderos. Por [08, (2)] en la raíz, salvo fallo de potencia arbitraria,
$$
 |x-y|\le R=\Lambda^2 w_r,\qquad
 |x-f\theta|+|y-f\theta|\le K w_M.                                \tag{5}
$$
En particular $0<x,y<T'$ y $R=o(V_0)$.

Para $w_r\ell^\rho\le U\le w_M\ell^{-\rho}$ con $\rho>0$ pequeño, denotamos por $Z^U$ el cálculo de (4) usando sólo
$$
 |x-s|,\ |y-s|\le U,\qquad |x-y|\le R.
$$
Se usa el mismo desempate. Si el cálculo físico carece de ventana, se define $Z^U=0$. En el cálculo recortado, los dos perfiles sólo intervienen por sus incrementos en esa ventana. Las reglas pueden implementarse determinísticamente con una subdivisión por saltos, dos lados en cada salto y el polígono de restricciones. Si hace falta un desempate en la frontera oblicua se toma el extremo alcanzable con los lados de aproximación admisibles. Casi seguramente no hay pares de saltos distintos a diferencia fija $R$ o $R\pm V_0$ en las respectivas coordenadas. El desempate es consistente en ventanas anidadas si el óptimo mayor está en el interior de la menor.

Para cualquiera de los óptimos, verdadero o recortado, se tiene
$$
 A(x)+C(x)\ge \max(A+C)-K s_r,                                   \tag{6}
$$
fuera de una excepción de potencia arbitraria. En efecto [08, §1] da simultáneamente para $|y-x|\le R$
$$
 L_B(x,y+V_0)=V_0+2\sqrt{H V_0}+\mu_0(y-x)+O_{\log}(s_r),
 \qquad \mu_0=1+\lambda_0^{-1/2}.
$$
Se aplica la cola por malla entera, con el resto cuadrático $O(R^2/(\ell^{3/2}r))=O_{\log}(s_r)$. En el corredor, [07, (MC3)] da
$C(y)-C(x)=-\mu_0(y-x)+O_{\log}(s_r)$, pues la diferencia de tasas es $O(1/s_r)$. Se compara (4) con $x=y=s$ en los lados del máximo, disponibles también en cada ventana. Los cambios de una unidad no afectan la cota.

#### Lista de celdas y retorno

Sea $\mathcal L$ la lista de celdas deterministas de ancho $w_r$ del corredor en que se cumple (6) en algún punto. Se puede agrandar el corredor por $K w_M$ con cualquier potencia fija. Entonces
$$
 \mathbb E|\mathcal L|^p\le K_p\qquad (p\text{ entero fijo}).        \tag{7}
$$
Si $M/r$ es polilogarítmico con potencia fija suficiente, basta el largo del corredor. En otro caso agrupamos las celdas consecutivas en piezas de largo $l=w_r\lceil\Lambda^b\rceil$, con $b$ grande fijo, $l\le w_M$. Una pieza candidata tiene máximo a distancia a lo sumo $K s_r$ del global. En sus dos vecinas, la diferencia de los totales de saltos de $A$ es $\le K_1\sqrt l$ y la suma comparable con $l$ por (MC3). La potencia de $K_1$ puede fijarse independientemente de $b$ para $l\le w_M$, pues se usan subintervalos del mismo corredor. Las vecinas caben en la caja reducida. Como en [01, §2] se transfieren al primer vecino $\lceil 2K s_r\rceil+2$ saltos del segundo en las listas uniformes de [08, §4]. Se eleva el perfil en la pieza central conservando el piso. El cociente de masas binomiales se acota por abajo uniformemente si $b$ es suficientemente grande. Para cualquier número fijo de índices en una misma clase módulo ocho se hacen estas operaciones a la vez. En la imagen se localiza una de las piezas a distancia a lo sumo uno del máximo, se retiran las de distancia hasta tres de ese máximo y se repite. Se localizan así todas salvo multiplicidad acotada en función del número de índices. Para índices fijos el cambio es inyectivo en las listas ampliadas. Sumando los pesos se acotan los momentos factoriales por clase. Se subdivide de nuevo al tamaño $w_r$. Los fallos se pagan con la longitud polinómica del corredor. Esto prueba (7).

Sea $\mathcal R(a)$ la existencia de un cruce del corte $f$ en la caja reducida a distancia $\ge a$ de $s$, de déficit $\le u=K s_r$ con el polilogaritmo de (6). Para $w_r\ell^\delta\le a\le w_m$ y $\delta>0$ fijo,
$$
 \Pr(\mathcal R(a))\le K s_r/\sqrt a+O_A(\ell^{-A}).               \tag{8}
$$
Basta [08, (4)] en el corte $f$ con escala $h\asymp (a/\ell)^{3/2}$, ajustada por constantes, y peso uno. Los márgenes son $\gtrsim M$, $w_h\asymp a$ y $s_h\asymp \sqrt a$. La misma cota vale hasta $a\le w_M$ por este argumento.

Sea $\mathcal E$ la sigma álgebra de las caras completas, sin $B$. En cada celda de (7) hay $O_{\log}(1)$ vecinas posibles para $y$, y para cada par el módulo del puntaje se domina por el supremo de (G) sobre celdas deterministas. La banda es independiente de $\mathcal E$. Así, para todo evento $W\in\mathcal E$,
$$
 \mathbb E\!\left[{\bf1}_W(|Z|+|Z^U|)\right]
 \le C_\epsilon\ell^\epsilon g\,\Pr(W)+O_A(\ell^{-A}).             \tag{9}
$$
En efecto antes de tomar esperanza se descartan los fallos de (5)–(7) y las listas de cardinal mayor que $\ell^{\epsilon/3}$ usando los momentos de todos los órdenes. Se domina en el suceso restante y se retiran todas las condiciones que lean $B$ antes de usar (G). La misma prueba da (9) para un número logarítmico de radios deterministas con supremo. Si $Z\ne Z^U$, fuera de las excepciones se tiene $\mathcal R(U/2)$ porque ambos cruces verdaderos habrían quedado estrictamente dentro de la ventana si $|x-s|<U/2$. En particular se puede insertar este evento en el lado derecho de (9) para $|Z-Z^U|$.
### 3. La ley de referencia

En dos semiejes independientes se toman pares $(P,Q)$ de procesos de Poisson de tasa $\mu=1+\lambda^{-1/2}$ desde cero, transformados con la función armónica
$$
 h(P,Q)=P-Q+1
$$
en el orden débil $P\ge Q$, matando al primer cruce. La densidad en una ventana $[0,U]$ respecto de los dos relojes libres es $h(P(U),Q(U)){\bf1}_{P\ge Q\ {\rm en}\ [0,U]}$. En efecto el proceso detenido de la brecha más uno es una martingala de media uno, por la igualdad de tasas, y es cero al ser matado. Se definen dos caras en torno a cero, tomando $A(0)=C(0-)=0$, $C(0)=-1$. Las relaciones en tiempo creciente desde cero son
$$
 \begin{array}{ll}
 P^-(u)=A(0)-A((-u)-), & Q^-(u)=C((-u)-)-C(0-),\\
 P^+(u)=C(0)-C(u),     & Q^+(u)=A(u)-A(0).
 \end{array}                                                      \tag{10}
$$
En $u=0$ se parte de los valores cero, respetando el lado correspondiente. El máximo de $A+C$ es cero, su último cruce está en $0-$. Se añade una banda $B$ independiente. Se calcula (4) en $[-U,U]^2$, conservando $|x-y|\le R$, con $s=0$. Escribimos $\mathbb E_\infty$ para esta ley y $Z^U$ para el resultado.

Fijemos $U_\infty=\ell^N$ con $N$ suficientemente grande para todas las cajas consideradas. Definimos
$$
 z_{r,\lambda_0}(\lambda)=\mathbb E_\infty Z^{U_\infty},
 \qquad z_r(\lambda)=z_{r,\lambda}(\lambda).
$$
Probaremos (2) también con $z_{r,\lambda_0}(\lambda)$ para todo traslado admitido en §2.

#### Momentos y retorno en la ley de referencia

Se tienen, para $w_r\le U\le U'\le U_\infty$,
$$
 \mathbb E_\infty |Z^U|\le C_\epsilon\ell^\epsilon g,\qquad
 \mathbb E_\infty |Z^{U'}-Z^U|\le
 C_\epsilon\ell^\epsilon g\,s_r/\sqrt U .                        \tag{11}
$$
La segunda desigualdad para $U\le4R$ usa la primera y absorbe un logaritmo. Para probarlas, los incrementos de cada reloj hasta $U_\infty$ se apartan de $\mu$ veces la longitud $u$ en $\le K(1+\sqrt u)$, salvo fallo de potencia arbitraria, por Chernoff en malla, monotonía y el segundo momento polinómico de la densidad armónica. La concentración en $B$ se usa en toda la ventana por unión polinómica. Se deduce (6) como en §2, pues $|\mu-\mu_0|\le C/s_r$. En la malla de paso $w_r$ el valor de la brecha $h$ en la punta inicial de toda celda candidata es por tanto $\le K s_r$.

Para la brecha estricta, que es un paseo simétrico continuo en tiempo transformado por $h$, la probabilidad de ir de $d\ge1$ a $e\ge1$ en duración $u>0$ es
$$
 \frac ed\frac2\pi\int_0^\pi e^{-2\mu u(1-\cos t)}
                         \sin(dt)\sin(et)\,dt
 \ \le\ C e^2(1+u)^{-3/2}.
$$
Se obtiene por reflexión en cero del paseo libre e inversión de su función característica. La cota usa $1-\cos t\ge 2t^2/\pi^2$ y $|\sin(kt)|\le k t$. Tras $j$ pasos de malla la probabilidad de brecha $\le K s_r$, desde cualquier estado, es a lo sumo $\min(1,K' j^{-3/2})$ para $j\ge1$. La suma desde $j\ge U/(3w_r)$ es $\le K''s_r/\sqrt U$ para $U\ge4R$. Iterando la propiedad de Markov en tiempos ordenados y sumando los incrementos de índices se obtienen momentos polilogarítmicos de todo orden para la cuenta de las celdas. Se repite la prueba de (9) en la banda independiente. El cambio del óptimo exige una celda candidata con $|x|\ge U-R$ en la ventana mayor. Esto da (11).

#### Densidad de un prefijo de dos puentes

Un par de puentes de Poisson desde $(0,0)$ hasta $(a,b)$ en tiempo $V$ con $a\ge b$, condicionado a orden débil, se compara en $[0,U]$ con la ley armónica de (10). Suponemos $U,V$ crecientes como potencia, $U\le V\ell^{-\rho}$ y
$$
 |a-\mu V|+|b-\mu V|\le K\sqrt V.
$$
En prefijos con extremo $(i,j)$ a distancia $\le K'\sqrt U$ de $(\mu U,\mu U)$ la densidad es
$$
 1+O_{\log}(\sqrt{U/V}).                                         \tag{12}
$$
Las colas excluidas cuestan cualquier potencia eligiendo $K'$ suficiente en ambas leyes. Para la armónica se usa la densidad anterior y para los puentes la concentración binomial y la probabilidad de orden $\ge1/(a+1)$ por reflexión. En efecto la media binomial de la primera coordenada es $a U/V=\mu U+O_{\log}(U/\sqrt V)$ y análogamente para la segunda.

Escribamos $p_t(n)$ para la masa de Poisson de media $\mu t$, $d=i-j+1$, $e=a-b+1$, $z=b-i-1$. El cociente buscado es
$$
 \frac{p_{V-U}(a-i)p_{V-U}(b-j)}{p_V(a)p_V(b)}
 \frac{1-\prod_{l=1}^d(z+l)/(z+e+l)}{d e/(a+1)}.
$$
El producto se obtiene por reflexión de los dos procesos desplazando la coordenada superior una unidad para usar orden estricto. En la ventana total la probabilidad de orden es $e/(a+1)$. Para $U/V$ pequeño todos los argumentos son no negativos. Cada cociente de masas en el primer factor es $1+O_{\log}(\sqrt{U/V})$ por Stirling, pues los desplazamientos centrados cambian en $O_{\log}(\sqrt U)$, con términos de resto $O_{\log}(V^{-1/2})$. Para el numerador de la segunda fracción, la suma de $e/(z+e+l)$ es $de/(\mu(V-U))$ con error relativo $O_{\log}(V^{-1/2})$. El error cuadrático en esa suma aporta error relativo $O_{\log}(\sqrt{U/V})$, incluso si alguna de las dos brechas es uno. Queda (12).

Sean ahora dos pares independientes de estos puentes con datos admisibles, las caras construidas por (10) y la banda independiente. Se denota su esperanza por $\mathbb E_{\rm p}$. Para $V\ge w_r\ell^{3\rho}$, $U_*=V\ell^{-\rho}$,
$$
 \left|\mathbb E_{\rm p} Z^{U_*}- z_{r,\lambda_0}(\lambda)\right|
 \le C_{\epsilon,\rho}\ell^{\epsilon+\rho/2}g\,s_r/\sqrt V.        \tag{13}
$$
En efecto se empieza en $U_0=w_r\ell^\rho$ y se duplica el radio hasta $U_*$ truncando el último paso. Para el término inicial se usa (12) a radio $U_0$ y la primera de (11). Para cada diferencia se usa (12) en el radio mayor y la segunda de (11) en el menor. El precio es $O_{\log}(\ell^{\epsilon/2} g\,s_r/\sqrt V)$ por diferencia. El radio final se compara con $U_\infty$ por (11). Se paga cualquier excepción por el tope polinómico de la regla. Esta suma usa independencia de la banda bajo ambas leyes e invariancia por traslación. En particular no se reemplaza una probabilidad de fallo por una cota para un producto de variables dependientes.
### 4. Lo que se revela en la caja reducida

Tomamos $w_r\ell^{3\rho}\le V\le w_m\ell^{-\rho}$, con $\rho$ suficientemente pequeño frente a $\gamma'$. Se usa la inversión de [04, §3] en las dos caras de la caja reducida. Sea $\mathcal D_V$ el dato de los relojes expulsados, los terminales intermedios, los perfiles $A,C$ en el exterior de $(s-V,s+V)$, su altura en ambos lados de $s$, el tiempo $s$ y los relojes de las caras fuera del intervalo físico usado por la caja reducida en cada una. Es el exterior de $[0,T']$ en la cara izquierda y el exterior de $[V_0,T]$ en la derecha, en tiempos originales. Se incluyen las banderas de falta de espacio, en cuyo caso se revelan las caras completas sólo si no hay espacio para **ninguno** de los radios. Para evitar cualquier ambigüedad se descarta desde el inicio el evento de falta de espacio para el mayor radio, de probabilidad de potencia arbitraria, medible en $s$. En las restantes realizaciones $\mathcal D_W\subset\mathcal D_V$ si $W\ge V$. La banda es independiente de todos estos datos.

Se marca la caída de $C$ en $s$ en la densidad de tiempos de salto, como en [04, §3]. Aparte del orden respecto de los pisos en cada cara, la condición de último máximo sólo exige los dos órdenes débiles de (10) en el interior, pues la unidad en $C$ reserva la desigualdad estricta a la derecha. La parte exterior de esa condición está decidida. Los dos semiejes hasta $V$ son por tanto dos pares de puentes independientes condicionados a sus órdenes y pisos. La operación de fijar $s$ con la caída marcada no pondera los puentes por la longitud de una meseta. En efecto para cada realización con el máximo interior hay una única caída elegible y se integra su tiempo con medida de Lebesgue. La inversión es biyectiva y preserva la densidad de tiempos y la medida de conteo de los terminales, como se demuestra en [04, §3].

Decimos que $V$ es bueno si se cumplen los siguientes tests de $\mathcal D_V$.

1. Las cuatro puntas de los incrementos a distancia $V$ satisfacen las hipótesis de (12). Se fijan polilogaritmos suficientemente grandes. Esto falla con probabilidad de potencia arbitraria por (MC3), pues
$$
 \sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|
 \le C m^{1/3}r^{2/3}/M\le C .
$$
2. Las cuerdas en ambos lados de cada primera línea están al menos $\Lambda^{C_2}\sqrt V$ encima de los pisos respectivos, con $C_2$ grande fijo. Se usan las alturas en los lados correctos de la caída. Al retirar los pisos en estos datos se cambia la ley condicional en variación total de orden menor que cualquier potencia. En efecto por Chernoff y malla, los cuatro puentes ordinarios se apartan de sus cuerdas en menos de esa cantidad con ese error. Los dos condicionamientos de orden cuestan como mucho un factor polinómico por la fórmula de §3.
3. Se cumple (F) de [04, §3] para el prefijo de $f$ filas hasta $l=f-m$ con el radio temporal $V$. Se toma $B_V=K\sqrt V$ dominando la desviación de cuerda en (MC3). Cuando $Y$ sólo usa relojes se puede conservar el mismo test.

Por [04, §3] si se cumple el último test y la realización es regular, todos los relojes hasta $l$ y el prefijo canónico hasta el corte $l$ son los mismos para **cualquier** salida de $A$ en $[s-V,s+V]$. En detalle, se puede retirar del ínfimo de inversión de $A_l$ toda esa ventana. En el test de cruce óptimo desde $l$ mediante
$$
 A_l(z)+L_{R_{l+1:f}}(z,u)=A(u),\qquad z\le u\le x
$$
también se retira la ventana por la desigualdad estricta de (F) y no expansividad, para cualquier salida $x$ en ella. El conjunto de posibilidades de $z$ así determinado fija el último cruce de $l$ y sus lados. Se invierten las filas anteriores y se aplica herencia. Por tanto hay un $Y_V$ legible en $\mathcal D_V$, $|Y_V|\le1$, que coincide con $Y$ si la entrada en $B$ está en esa ventana y se cumple la regularidad en el test. Se puede construir evaluando el test en el prefijo recuperado con salida $s-$, y tomando cero ante cualquier dato inválido. Las marcas de las primeras $l$ filas en $[T',T]$ también fueron reveladas. No se condicionan los puentes a la regularidad interior.

#### Fallo de los tests y retorno conjunto

Sea $\mathcal B_V$ el evento de que el radio no sea bueno. Salvo sucesos de potencia arbitraria está contenido en la unión de:
* una brecha de primera a segunda línea de alguna cara $\le K\sqrt V$ en $s$, por (MC3) si falla la separación de pisos,
* dos cadenas en la caja reducida de déficit $\le b_V=K\sqrt V$ disjuntas en marcas en el tercio medio de las $m$ filas antes del corte $f$.

La segunda implicación es la construcción de la fila duplicada de [04, §3] en el fallo de (F). En esa construcción se pegan ambas cadenas con un sufijo desde algún $u$ de la ventana. La pérdida $L^\circ-A(u)-C(u)$ relativa al libre reducido es $\le K\sqrt V$ por (MC3) y cancelación de tasas. El testigo no usa $B$.

Para todo radio admitido se tiene
$$
 \Pr(\mathcal B_V)\le K\sqrt V/s_m+O_A(\ell^{-A}).                 \tag{14}
$$
Para la brecha basta redondear $s$ en el corredor de largo $K w_M$ a la malla de paso $V$, usar (MC3) y la repulsión cúbica de [07, §3] en cada punta. El costo es $K(w_M/V)(\sqrt V/s_M)^3=K\sqrt V/s_M$. En el segundo caso por [08, §§2–4] hay una rival de la canónica separada en un corte de una malla de $O_{\log}(1)$ cortes en el tercio, a escala comparable con $m$. Los déficits cumplen $b_V/s_m\le K\ell^{-\rho/2}$. El costo por (4) de esa nota prueba (14).

Más precisamente para $w_r\ell^\delta\le a\le w_m$, con $\delta>0$ fijo,
$$
 \Pr(\mathcal B_V,\mathcal R(a))
 \le K\frac{s_r}{s_m}\left(1+\frac{\sqrt V}{\sqrt a}\right)
         +O_A(\ell^{-A}).                                         \tag{15}
$$
Si es pequeña la brecha en una de las caras, se aplica [08, (4)] en el propio corte $f$ a escala $h\asymp(a/\ell)^{3/2}$. El costo canónico es el indicador de esa brecha pequeña, que se lee en los relojes de esa cara y en el cruce conservado $s$. Su esperanza es $\le K\sqrt V/s_M$ por la prueba de (14). Se obtiene el segundo sumando.

Para el testigo de disjunción se usa la prueba de [04, (R3)], aquí sin la fila privada. En la rival de retorno, de déficit $\le u=K s_r$, se toman la última marca común con la canónica en las filas $\le f$ y la primera en las filas $>f$, con extremos ficticios admitidos. Si alguna queda a más de $m/100$ filas del corte, existe un bloque de altura comparable con $m$ y a distancia comparable de $f$ sin marcas comunes. Se usa [08, §§2–4] con déficit $u$ en una malla en ese bloque, olvidando el otro testigo. Hay espacio por los dos márgenes, reduciendo la constante $1/100$ según $c_0$ si es necesario. Se obtiene costo $K s_r/s_m$. Si ambas están cerca, en la vecindad de ese radio se lee la posibilidad de sustituir el arco entre dos marcas canónicas con pérdida $\le u$ y cruce a distancia al menos $a$ de $s$. El propio $s$ es la primera marca canónica tras $f$ con el lado de corte y se ve en la vecindad por la segunda ancla. Se aceptan cualesquiera anclas allí. Este test es necesario porque el déficit de la sustitución es a lo sumo el total, y es suficiente para $\mathcal R(a)$ por prolongación canónica. En la malla del tercio de las $m$ filas se cobra este indicador en la cara que contiene la vecindad. Se usa [08, (4)] con déficit $b_V$ y media del indicador a lo sumo la de (8). Esto da $K(\sqrt V/s_m)(s_r/\sqrt a)$ y termina (15). En particular no se ha multiplicado por independencia una cota de retorno y otra de disjunción.
### 5. Selección del radio y conclusión

Entre $V_{\rm min}=w_r\ell^{3\rho}$ y $V_{\rm max}=w_m\ell^{-\rho}$ tomamos una malla por factores $\le\ell^\rho$, de longitud acotada según $\rho$ y el grado polinómico de las alturas. Puede hacerse con $\rho<\gamma'/10$. Se elige el mayor radio bueno. El indicador $I_V$ de su elección es medible en $\mathcal D_V$ por anidamiento. Si ninguno es bueno, (9), la primera cota de (11) y (14) en el radio mínimo pagan una contribución a (2) de a lo sumo
$$
 C_{\epsilon',\rho}\ell^{\epsilon'+3\rho/2}g\,s_r/s_m
$$
más el error arbitrario. Esto vale con $z=z_{r,\lambda_0}(\lambda)$.

Para cada radio elegido sustituimos
$$
 I_V (Z-z)Y\quad\text{por}\quad I_V (Z^{U_*}-z)Y_V,
 \qquad U_*=V\ell^{-\rho}.
$$
En regularidad el cambio sólo es necesario si el cruce verdadero sale de $|x-s|<U_*/2$, lo cual implica $\mathcal R(U_*/2)$. En el radio mayor el costo por (8), (9), (11) es $\le C\ell^{\epsilon'}g\,s_r/\sqrt{U_*}$. En los otros radios se exige además $\mathcal B_W$ para el siguiente $W\le V\ell^\rho$. Por (15), (9), (11) cuesta $\le C\ell^{\epsilon'}g(s_r/s_m)(1+\sqrt{W/U_*})$. Se puede usar $\delta=\rho$ en las exigencias de (8) y (15). Ambas expresiones son $\le C\ell^{\epsilon'+\rho}g\,s_r/s_m$ con pérdidas logarítmicas absorbibles.

En el término restante se condiciona a $\mathcal D_V$ fijando $I_V Y_V$. Los pisos de los dos pares se pueden retirar en los datos buenos y se aplica (13). La cota es
$$
 C_{\epsilon',\rho}\ell^{\epsilon'+\rho/2}g\,
             (s_r/\sqrt V)\,\mathbb E I_V +O_A(\ell^{-A}).
$$
En la escala máxima se usa $\mathbb E I_V\le1$. En las demás se usa $\mathbb E I_V\le K\sqrt W/s_m+O_A(\ell^{-A})$ por (14). Sumando con $\rho,\epsilon'$ suficientemente pequeños en función de $\epsilon$, resulta (2). La cota (1) viene de (9) y (11). La elección del radio no utilizó la banda, ni el suceso de que los cruces del óptimo verdadero queden cerca del cruce reducido.

### 6. Variación de la media con la pendiente

Primero, para una misma $\lambda$ se pueden cambiar entre sí los traslados admitidos de §2 con error $O_A(\ell^{-A})$. En efecto se aplica (2), con $Y=1$, al mismo puntaje en el centro de una caja auxiliar determinista de altura $\lceil\ell^B\rceil$ con $m$ una fracción pequeña de esa altura. Se elige $B$ de modo que $g s_r/s_m$ sea menor que $\ell^{-A-2}$ y se usa $U_\infty$ mayor que $w_{\lceil\ell^B\rceil}$, sin variar la regla del puntaje ni su ancho $R$ entre las comparaciones. Las constantes en los logaritmos geométricos se adaptan a $B$. La potencia dos de $\Lambda$ en $R$ cubre (5) porque [08, (2)] allí sólo exige $O_A(\sqrt\Lambda)$ más una constante. La banda y la ley de referencia no cambian con la caja auxiliar. Si se usa otro horizonte todavía mayor, (11) controla el cambio.

Sea $\Delta=|\lambda-\lambda'|/\ell$. Para $r^{1/3}\Delta\ge 1$ basta (1). Si $r^{1/3}\Delta<1$ se toma un único traslado, por ejemplo $\lambda_0=\lambda$. En la ley de §3 sólo se cambia la tasa $\mu$ de los cuatro relojes en (10), pues la banda sigue teniendo tasa uno. En una ventana de radio $U$ el cociente de densidades es el usual de Poisson
$$
 \exp(-4(\mu'-\mu)U)\,(\mu'/\mu)^{N_U},
$$
donde $N_U$ es la suma de sus cuatro cuentas. Se cancelan los factores armónicos. En ambas leyes, fuera de una excepción de potencia arbitraria, $N_U$ está a distancia polilogarítmica en unidades $\sqrt U$ de su centro de Poisson. Como $|\mu'-\mu|\le C\Delta/\sqrt\ell$, si $\sqrt{U/\ell}\,\Delta\le\ell^{-\delta}$ el cociente difiere de uno en $\le K\sqrt{U/\ell}\,\Delta$ en ese rango, por desarrollo del logaritmo. En otro caso se usa la cota por suma de módulos con pérdida $\ell^\delta\sqrt{U/\ell}\,\Delta\ge1$.

Se telescopa desde $w_r$ hasta $U_\infty$ por duplicación. Al primer término se aplica la primera desigualdad de (11). A cada diferencia se aplica la segunda, en ambas leyes si se usó la cota trivial. Cada precio es así
$$
 \le C_{\epsilon',\delta}\ell^{\epsilon'+\delta}
                  g(s_r/\sqrt\ell)\,\Delta+O_A(\ell^{-A}).
$$
El número de precios es logarítmico. Cambiando el traslado de vuelta y ajustando potencias se obtiene (3).

**Aplicación a [10].** Con $Z=F_i$, $r=\lceil\ell^{3/2}\rceil$ y $g=q_r\ell^{-5/6}$, escribimos $\mu_r(\lambda)=z_r(\lambda)$. El centro
$$
 v_1(\lambda)=v(\lambda)+\mu_r(\lambda)/r                           \tag{16}
$$
es positivo para $\ell$ grande, pues $\kappa>0$ por [03, (13)] y $\ell|\mu_r|/r\le C_\epsilon\ell^{-5/6+\epsilon}$. Cumple [10, (V)] con $\xi=1$ por (3) y el módulo de $v$. En (2) basta tomar $m=\lceil\ell^2\rceil$ para obtener error $C_\epsilon\ell^\epsilon q_r/\ell$ por bloque. En esta elección $s_r/s_m\asymp\ell^{-1/6}$. El uso directo de una única ventana de puentes y un único radio de prefijo habría pagado por separado varias raíces de cocientes de escalas. Las dos sumas de diferencias y la selección del prefijo evitan esa pérdida.

---

<a id="capitulo-13"></a>

## [13] Sumas simultáneas de puntajes locales sobre la canónica

Se combinan [12, (1)–(3)] y la transferencia (TRm) de [02, §2] en la versión de tres brazos de [07]. El objetivo es un control simultáneo de la suma con signo. El término de potencia $2/3$ refleja el módulo en la pendiente de la media. En la derivada de Taylor se separan todos los retardos diádicos. El uso de un único retardo y de una cota por la suma de los módulos llevaría a una potencia mayor.

### 1. Teorema

En las ventanas polinómicas de [08] sean $Z_i$ puntajes de la misma regla en bloques consecutivos de tamaño $r$, $r\ge\ell^\gamma$ para $\gamma>0$ fijo. Todos los parámetros del puntaje, incluidas las truncaciones, son deterministas. Se permite una familia de tamaño polinómico de reglas con constantes uniformes. En cada bloque se lee solamente la canónica y los relojes en las $3r$ filas que resultan de añadir $r$ filas a cada lado. La lectura de la canónica usa las marcas recogidas allí o sus cortes interiores determinables desde esas marcas. Por herencia se conserva al restringir y al coincidir con otra canónica en un tramo que contenga esas filas. Se usa la convención local incluso si faltan marcas para determinar algún corte. Se exige que el puntaje sea invariante por traslación, independiente de la pendiente, que satisfaga las condiciones de regla de [12, §1], incluida la medibilidad conjunta, y que cumpla [12, (G)] para la banda de $9r$ centrada en el bloque. Se suponen medibles los supremos de las sumas en celdas. Sean $g,L$ entre potencias fijas de $\ell$ y $\ell^{-1}$ con
$$
 0<g\le L,\qquad |Z_i|\le L.
$$
Usamos el $z_r(\lambda)$ de [12] con horizonte suficientemente grande para que el error aditivo de (3) sea despreciable después de cualquier suma considerada. Más precisamente se toma una potencia $A$ mayor que diez veces la suma de los grados polinómicos de la ventana, del tope y de $1/g$, más diez. La definición de la media no depende de los exponentes de pérdida ni de excepción de este teorema.

Para todo $\epsilon>0$, simultáneamente en todas las cajas de pendiente $\lambda$ comparable con $\ell$, en todos los inicios de bloque y todas las tiras de $n$ bloques consecutivos cuyos $3r$ de lectura están dentro de la caja,
$$
 \boxed{\ 
 \left|\sum_{i=1}^n(Z_i-z_r(\lambda))\right|
       \le C_\epsilon\ell^\epsilon
                \big(L+\sqrt{ngL}+n^{2/3}g\big).
 \ }                                                               \tag{1}
$$
Como en [08], simultáneo significa con fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes. Si se necesita un mínimo en tiempo para una restricción, las ventanas se amplían por un factor fijo.

### 2. Ganancia en media a la altura ya controlada

Escribimos
$$
 B(n)=n^\tau L+\sqrt{n g L}+n^{2/3}g,\qquad 0<\tau<1/10.
$$
Supongamos que (1) con lado derecho $C\ell^\eta B(n)$ vale simultáneamente para $n\le n_0$, con $\eta>0$ pequeño. En una caja **determinista** de altura $M$ supongamos que la tira de $n\le n_0$ bloques tiene márgenes $\ge c_0 M$ a cada lado, $c_0>0$ fijo, y $n\ge\ell^d$ para un $d>0$ fijo. Entonces
$$
 \mathbb E\left|\sum_{i=1}^n(Z_i-z_r(\lambda))\right|
           \le C'\ell^{3\eta/4}B(n).                             \tag{2}
$$
El crecimiento de $n$ permite la banda de $9r$ de [12] con márgenes de proporción fija.

Para la prueba ponemos $X_i=Z_i-z_r(\lambda)$ y $P_j=\sum_{i\le j}X_i$, con suma cero antes de empezar. Por [12, (1)] y $|z_r|\le L$ se tiene para todo $\alpha>0$
$$
 \mathbb E|X_i|\le C_\alpha\ell^\alpha g,\qquad
 \mathbb E X_i^2\le 2C_\alpha\ell^\alpha Lg .
$$
Con $a=\ell^{2\eta/3}B(n)$, $\Phi(x)=\sqrt{a^2+x^2}$, Taylor da
$$
 \mathbb E|P_n|\le a+\sum_{i=1}^n\mathbb E[X_i\Phi'(P_{i-1})]
                         +C_\alpha \ell^\alpha n Lg/a.
$$
Se escribe la derivada como suma sobre $k=1,2,4,\ldots$, $k<n$, de
$$
 T_{i,k}=\Phi'(P_{i-k})-\Phi'(P_{i-2k}),
$$
pues $\Phi'(0)=0$. Si no hay términos la derivada es cero. Por el control simultáneo anterior y $\|\Phi''\|_\infty\le1/a$, se puede recortar $T_{i,k}$ en módulo $C\ell^\eta B(k)/a$ con error de potencia arbitraria en la esperanza final. El recorte es determinista, sin indicar el evento simultáneo, y puede incluir también la cota dos.

Para $k\ge\ell^\delta$ con $\delta>0$ pequeño, el test recortado se lee en el prefijo requerido por [12, (2)] con $m=\lfloor c_1kr\rfloor$ para una constante $c_1>0$ suficientemente pequeña según $c_0$. En efecto el último bloque usado se amplía en $r$, la banda nueva en $4r$, y $kr\le nr\le M$. Se cumplen $m\le f/2$, $m\ge r\ell^{\delta/2}$ y los márgenes. La contribución absoluta por producto es a lo sumo
$$
 C_\alpha'\ell^{\eta+\alpha}g\, k^{-1/3} B(k)/a
$$
más la excepción. En los retardos menores se usa la primera media de $|X_i|$, que da la misma cota con factor adicional $\ell^{\delta/3}$. Por la elección de $\tau$,
$$
 ng\sum_{k\ {\text{diádico}},\,k<n}k^{-1/3}B(k)
 \le C_\tau ng \big(L+n^{1/6}\sqrt{gL}+n^{1/3}g\big)
 \le C_\tau' B(n)^2.
$$
El producto cruzado es precisamente $n^{2/3}g\sqrt{ngL}$. Tomando $\delta,\alpha<\eta/20$ se obtiene (2). Los tests tienen el alcance de prefijo sólo después de separar los retardos. El evento que justifica los topes puede depender del futuro.

#### Extremos en celdas

En la misma geometría, para dos celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}
 \left|\sum_{i=1}^n (Z_i(x,y)-z_r(\lambda_0))\right|
       \le C''\ell^{4\eta/5}B(n).                                \tag{3}
$$
Se usa [02, §2, (TRm)] con [07, (B3)] como en [08, §5, prueba de (6)]. Se recorta un total de a lo sumo $c_0 M/4$ filas en cada borde, de modo que el soporte de lectura sigue estrictamente dentro, y los márgenes de los bloques son aún una fracción fija. La cantidad transferida es el módulo de la suma con el mismo centro en todas las restricciones. Al encontrar una geodésica de vértices en ambos bordes la canónica coincide en la tira. En el fallo de un borde se recorta conservando la tira. Así se cumple la condición de localidad para la recursión, con cota polinómica $2nL$. En los vértices de cada recorte se tiene una caja determinista con pendiente $\lambda'$ de diferencia relativa $O_{\log}(M^{-1/3})$ respecto de $\lambda_0$. Por [12, (3)] el cambio de centro es
$$
 \le C_\alpha\ell^\alpha K\,n g (r/M)^{1/3}+O(n\ell^{-A})
       \le C_\alpha'\ell^\alpha K\,B(n).
$$
Se toma $\alpha<\eta/10$. El factor polilogarítmico de la recursión sobre (2) se absorbe en (3). La prueba no ha evaluado (2) condicionalmente a unos extremos elegidos.
### 3. Ganancia simultánea a la altura siguiente

Fijados $\eta<\epsilon/3$ y $\tau<\epsilon/(3(P+1))$ con $P$ un grado que domina el número de filas, elegimos $0<d<\eta/100$. La hipótesis de §2 vale para tiras de $n\le\ell^{3d}$ por la cota $2nL$. Desde una altura de inducción $n_0\ge\lfloor\ell^{3d}\rfloor$ se pasa a $n_0<n\le\ell^d n_0$ con la misma potencia $\eta$. Se redondean las alturas. Hay un número acotado de pasos. Las constantes y los compactos de pendiente se pueden ampliar por factores fijos en el uso de las bandas anteriores.

Partimos la tira en $b=\lceil 2\ell^d\rceil$ grupos de números de bloques $n_j$ equilibrados, de modo que $\ell^d\le n_j\le n_0$. Los grupos primero y último se pagan por la hipótesis simultánea en la propia raíz, a costo
$$
 O(\ell^\eta b^{-\tau} B(n))=o(\ell^\eta B(n)),
$$
pues $B(n_j)\le C b^{-\tau}B(n)$. Para el grupo $j$ interior usamos como caja las filas de los tres grupos $j-1,j,j+1$, de altura $M_j\asymp n_j r$, entre los cortes de la canónica madre. Así toda la lectura se conserva. La partición se usa para tiras en cualquier lugar de una caja, no sólo en su centro.

Se redondea el tiempo de entrada de la canónica madre a la tira a un entero $u$ y su pendiente global a una malla de paso $\ell^{-P-3}$, de valor $\lambda_0$. Dados esos dos datos y las filas, por [08, (2)] las entradas de la caja de tres grupos están en una ventana determinista de radio $K w_{nr}$ centrada en el tiempo lineal predicho desde $u$. Al principio se admite error de una unidad. La duración difiere de $M_j\lambda_0$ en $\le K w_{M_j}$. Por tanto para cada grupo se usan $\le K b^{2/3}$ pares deterministas de celdas de ancho $w_{M_j}$ como en (3). Se cubre primero la entrada y después las salidas compatibles con esa celda inicial. La diferencia del centro para la pendiente redondeada en la suma de todos los grupos es $o(\ell^\eta B(n))$ por [12, (3)] y el paso de malla, pues $r\le\ell^P$. Si se permite un grado mayor en los parámetros temporales se aumenta el grado de la malla.

En cada grupo interior tomamos el máximo de los supremos de (3) para esos pares, recortado en
$C_2\ell^\eta B(n_j)$ con $C_2$ suficientemente grande. Esta variable $W_j$ depende sólo de los relojes de los tres grupos para los datos redondeados fijos. Domina el módulo de la suma del grupo con centro redondeado en los cortes verdaderos. En efecto, antes de recortar lo hace por las celdas, y el tope lo hace por la hipótesis simultánea en la madre y el pequeño cambio de centro. En una clase módulo tres las variables son independientes. Además,
$$
 \sum_j\mathbb E W_j
 \le K\ell^{4\eta/5} b^{5/3} B(n)=o(\ell^\eta B(n)),\qquad
 0\le W_j\le C_3\ell^\eta b^{-\tau} B(n).
$$
Para cada clase, usando $\mathbb E e^{W_j/R}\le1+(e-1)\mathbb E W_j/R$ con $R$ el último tope común, la probabilidad de superar $\ell^\eta B(n)/6$ es $\le\exp(-c b^\tau)$. Esto admite unión sobre todos los datos redondeados, tiras, reglas y alturas, un número polinómico. Se añaden las excepciones simultáneas ya citadas. Queda el paso inductivo. Como $n^\tau\le\ell^{P\tau}$, se concluye (1).

### 4. Primera aplicación y límite de este argumento

Para $F_i$ de [10, (7)] se tiene $g=q_r\ell^{-5/6}$ y $L=\ell^{\eta_1}q_r$ con $r=\lceil\ell^{3/2}\rceil$. Si se fijó una vez el tope con $\eta_1>0$, se puede usar para (1) un tope menor $\ell^\alpha q_r$, $\alpha>0$ arbitrario, sin cambiar la media más que en el error de [12, (2)] en una caja auxiliar de altura tan grande como se necesite. En esa caja los dos puntajes coinciden por [06, (3)] y [08, (5)] fuera de la excepción arbitraria. La misma igualdad vale simultáneamente en la ventana de interés. Tomando $\alpha$ pequeño, para $n\le C\ell^3/r$,
$$
 \left|\sum_{i=1}^n (F_i-\mu_r(\lambda))\right|
 \le C_\epsilon\ell^\epsilon\big(q_r+\sqrt{n q_r}\big).
$$
En efecto $g\le1$, $n^{1/6}g/\sqrt{q_r}\le C\ell^{-1/3}$. El enunciado general se usará también con puntajes de visitas completas y con incrementos de imponer cortes de [10, (3)]. Para una media del orden de $r/\ell$ y $r$ pequeño, el término $n^{2/3}g$ conduce a la escala $M^{2/3}/\ell$ para $M=nr$, salvo el factor $r^{1/3}$. Hacer pequeño ese factor no quita la fluctuación que puede producir la pendiente. Una mejora posterior tendrá que tratarla explícitamente o evitar la comparación con los mismos relojes.

---

<a id="capitulo-14"></a>

## [14] Separación de un óptimo de visitas y precio del corte sin tope de escala

En [10, §2.2] la separación se usaba sólo en tramos de altura hasta $\ell^{9/4-\zeta}$ porque el déficit bruto de las visitas podía superar la fluctuación del libre. Aquí se preservan nueve cruces a la vez. Se usan [08, §§2–4], [07, (B3)] y la versión para puntajes canónicos de [02, §2, (TRm)]. No se requiere [12] ni [13] para el lema geométrico.

### 1. Hipótesis de precisión

En la ventana polinómica de [08] escribimos $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $K$ para polilogaritmos y $\Lambda$ como en esa nota. Las filas son de Poisson independientes de tasa uno. Los tiempos se completan con ambos límites laterales. Las pendientes temporales pertenecen a compactos de $(0,\infty)$ después de dividir por $\ell$, permitiendo ampliaciones por factores fijos. Una propiedad simultánea tiene fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes.

Sea $H_*$ un tope de alturas polinómico. Suponemos que para $\ell\le h\le H_*$, todas las cajas comparables de altura $h$ y todo intervalo $I$ en ellas, vale simultáneamente
$$
 |D_I-|I|v_*(\lambda)|\le K B_h,\qquad
 0\le v_*(\lambda)\le C/\ell,                                  \tag{H}
$$
con $B_h$ determinista, comparable en alturas comparables y tal que para cierto $\chi>0$
$$
 1+q_h(h^{-1/3}+\ell^{-3/2})\le C B_h,\qquad B_h/s_h\le\ell^{-\chi}.
                                                                    \tag{B}
$$
En lo que sigue se puede reducir $\chi$. Se pide el módulo
$$
 \ell|v_*(\lambda)-v_*(\lambda')|\le
 C_\alpha\ell^\alpha (|\lambda-\lambda'|/\ell+\omega),\qquad
 q_h\omega\le C B_h                                               \tag{V}
$$
para cualquier $\alpha>0$. Las pérdidas de potencia de (H) se pueden incluir **en** $B_h$. En alturas hasta $4\ell$ se usa además $D_I\le C_\alpha\ell^\alpha$ en las cajas comparables, simultáneamente. Es consecuencia directa de [06, §2] y [08, (5)] porque $1+h/\ell\le5$. Esto cubre la caja de altura hasta $2h+2$ entre anclas a escala $h<\ell$ y sus dos lados al imponer el cruce, sin exigir que $B_\ell$ sea pequeño. Los argumentos de separación sólo usan (H) para cajas de altura a lo sumo la de la franja estudiada. La altura de una caja madre en la que se lee una canónica libre puede ser mayor.

En una franja de $h$ filas sea $\pi$ la restricción de la canónica de una caja madre de pendiente comparable y $\gamma$ un camino óptimo para las visitas de un intervalo entre sus propios tiempos extremos. Esto incluye las restricciones de cualquier óptimo para las visitas de un intervalo mayor, por sustitución. No se pide pendiente comparable a $\gamma$. Denotamos por $t_j,t'_j$ sus tiempos al cruzar las fronteras de filas de la franja, incluyendo entrada y salida. En una franja $[a+1,b]$ las fronteras se numeran $a,\ldots,b$. El cruce de $\pi$ es el último, incluida la convención lateral. Para $\gamma$ basta cualquier elección admisible.

**Proposición de separación.** Para cada $\eta>0$ suficientemente pequeño según $\chi$, simultáneamente en todas las franjas con $\ell^{19/10}\le h\le H_*$, si las dos cadenas son disjuntas en marcas en la franja, entonces
$$
 \#\{j:\ |t_j-t'_j|\ge \ell^{-\eta} w_h\}\ \ge\ h\ell^{-\eta}.       \tag{1}
$$
Se puede usar cualquier $\eta>0$ mayor debilitando las dos conclusiones. La pérdida de potencia puede ser arbitrariamente pequeña para $\chi$ fijo.

### 2. Dos ensayos en franjas deterministas

#### Dos cadenas disjuntas con ambos extremos localizados

Sea $l$ de orden al menos $\ell^{3/2}$ y $d=\ell^{-\eta}$, $0<\eta<1/10$. En una franja determinista de altura $\asymp l$, fijemos intervalos de entrada y de salida de anchos $\le K d w_l$. La pendiente entre los centros es comparable con $\ell$. La probabilidad de dos cadenas libres, cada una óptima entre sus propios extremos en esos intervalos y disjuntas en marcas, es
$$
 \le K' d^{3/2}+O_A(\ell^{-A}).                                   \tag{2}
$$
Es la versión con pérdida polilogarítmica de [08, (3)]. Para precisar la extensión desde $d$ logarítmico, se usa la comparación cuadrangular para dos cadenas de [07, §2] y el máximo desde un origen común a dos salidas $u\le v$, igual a $X_1(u)+X_1(v)-\min_{[u,v]}(X_1-X_2)$ con longitudes sin escalera. Las dos conexiones originales se pueden ordenar preservando el peso salvo $O(1)$ en las marcas extremas, por la misma construcción de dos tablas separadas de [07, §2]. Las variaciones centradas de los dos libres individuales y del máximo doble, al pasar al par de centros comunes, son $\le K(1+\sqrt d\,s_l)$ por [07, (MC3)] para los anclajes de esa comparación. Aquí se usa la pendiente de los centros y el argumento para mover también la entrada por inversión de tiempo y filas. No es necesario el refinamiento en $\log\Lambda$ de [08, §3]. Así, por Greene, en el par común la brecha estricta es $\le K\sqrt d\,s_l$, ya que $d w_l$ crece como potencia. Se usa la repulsión cúbica de [07, §3]. Las cotas interiores de regularidad sólo ocasionan la excepción arbitraria. No se necesita ninguna versión de (B3) con parámetro de potencia.

#### Una sustitución entre marcas interiores

En una caja determinista de altura $\asymp l$ sean $j$ un corte y $J$ una franja de filas que lo contiene, con márgenes $\ge c l$ desde $J$ hasta ambos bordes. Para la canónica de la caja pedimos dos marcas suyas en $J$ a lados opuestos de $j$, entre las que se pueda sustituir el camino conservando ambas marcas, con pérdida $\le b$, cruzando $j$ a distancia $\ge c' d w_l$ del cruce canónico. La condición sólo lee las marcas de la canónica en $J$ y esos relojes, pues la segunda ancla garantiza que la marca que fija el último cruce está dentro. El candidato se prolonga con la canónica, dando una rival de déficit $\le b$ en toda la caja. Si $b+1\le s_l\ell^{-\chi/2}$ y $\eta<\chi/4$, la probabilidad de la condición, aun para **algún** par de extremos en celdas deterministas de ancho $\le K w_l$ y pendiente comparable entre los centros, es
$$
 \le K\,\frac{b+1}{s_l\sqrt d}+O_A(\ell^{-A}).                     \tag{3}
$$
En efecto a extremos fijos se aplica [08, (4)] con $h'\asymp d^{3/2}l$, $w_{h'}\asymp d w_l$. El cociente requerido decrece como potencia y $h'$ es de altura de potencia. En los recortes que conservan un margen $cl/2$ sigue valiendo la misma estimación. Se aplica [02, §2, (TRm)] al indicador, como en [08, (6)] con [07, (B3)], cubriendo primero las celdas por las de ancho $w_l$. En esa recursión se subdivide con el parámetro **logarítmico** de [07], independientemente de $d$ en el puntaje. Esto termina (3).

### 3. Grupos de ocho tramos

Fijemos una franja madre de $h>\ell^2$ filas y $N=\lceil\Lambda\rceil$. Se divide en $N$ grupos equilibrados de filas. Cada grupo se divide en 19 hijos equilibrados de tamaños comparables con $l=h/(19N)$. Se escogen las fronteras interiores de los hijos pares $2,4,\ldots,18$, una por hijo, obteniendo nueve cortes $j_1<\cdots<j_9$. Se reserva la primera y la última franja hija como márgenes. Las ocho franjas consecutivas entre los cortes tienen alturas $\asymp l$.

Se fija además una referencia lineal de tiempos $a+j\lambda_0$, con índice $j$ desde el inicio de la franja madre. El tiempo $a$ es entero y $\lambda_0$ está en una malla de paso $\ell^{-P-3}$, con $P$ que domina el grado de las alturas. Se permiten en los cruces de $\pi$ y en ambos bordes del grupo ventanas deterministas de radio $K w_h$ alrededor de esta referencia. Para las referencias obtenidas redondeando la entrada de $\pi$ a la franja y la pendiente de su caja madre, se cumple esto en todas las posiciones usadas por [08, (2)] en los prefijos desde la entrada, pues tienen al menos $c l$ filas o son la entrada misma. La potencia logarítmica de las ventanas se fija antes de las uniones.

Supongamos por un momento que, para los nueve cortes elegidos, se tiene
$$
 c_2 d w_l\le |t_{j_i}-t'_{j_i}| < d w_h,\qquad i=1,\ldots,9          \tag{4}
$$
para una constante $c_2>0$ pequeña fija. Reemplacemos en $\gamma$ las ocho franjas entre esos cruces por libres entre los mismos tiempos, sin modificar los cruces. Sea $\Gamma$ el camino que resulta en $[j_1+1,j_9]$. Tiene déficit frente al libre de esa caja de a lo sumo
$$
 b=s_l\ell^{-\chi/2}/2 .                                          \tag{5}
$$
En efecto tanto el tramo completo de $\gamma$ como sus ocho partes tienen pendientes relativas a la pendiente de la madre de $\pi$ iguales a $1+O_{\log}(l^{-1/3})$. Esto se sigue de (4) y de [08, (2)] para las duraciones de $\pi$, pues $w_h/w_l=O(\Lambda^{2/3})$. En el tramo completo el déficit de $\gamma$ es $D_I$ para el intervalo de visitas correspondiente. Se gana por liberación al menos la suma de los ocho $D_{I_i}$, con las exigencias particionadas por filas. Por (H), (V), (B) el déficit restante es $\le K C_\alpha\ell^\alpha B_{\lceil l\rceil}$, que da (5) tomando $\alpha<\chi/4$. No se han exigido visitas en los tramos liberados.

Para cada referencia y cada elección **determinista** de los nueve cortes construimos un evento necesario en el grupo. No se incluye la condición de regularidad ni (H) dentro del evento.

* Si al menos dos de los ocho tramos de $\Gamma$ tienen una marca en común con $\pi$ en su respectiva franja, se toman dos de esas marcas en tramos distintos. Entre ellas hay al menos un corte de (4). Insertar en $\pi$ el trozo de $\Gamma$ entre las marcas tiene pérdida $\le b$, porque insertar el trozo de $\pi$ en $\Gamma$ no puede mejorar su peso en más que su déficit (5). Se conservan las dos marcas, sus lados y el cruce de $\Gamma$ en el corte intermedio. Los cruces de $\pi$ en ambos bordes del grupo están en las ventanas deterministas de la referencia. Así se exige el evento de (3) en la caja del grupo, con $J$ entre el primer y el último corte y uno de los siete interiores como corte del test. Se permite una unión polilogarítmica para las ventanas porque $w_h=O(\Lambda^{2/3}w_l)$. El costo es $\le K\ell^{-\chi/2}d^{-1/2}$ más la excepción arbitraria.
* De lo contrario al menos siete tramos entre los ocho admiten un par de geodésicas disjuntas en marcas, dado por $\Gamma$ y $\pi$. En cada uno de los nueve cortes se cubre la ventana de referencia con $\le K/d$ celdas de ancho $d w_h$ y se elige la de $\pi$. Ampliada en esa misma anchura a cada lado contiene también el cruce de $\Gamma$. Las parejas de celdas tienen pendiente comparable pues $w_h=o(l\ell)$. Para elecciones deterministas las siete exigencias de (2) usan filas disjuntas y son independientes. Se toma la unión en las elecciones de celdas y de los siete tramos. El precio es
$$
 K d^{-9}(K d^{3/2})^7+O_A(\ell^{-A})
     \le K' d^{3/2}+O_A(\ell^{-A}).                              \tag{6}
$$
Las excepciones de (2) se ajustan antes de la unión. No se exige que el mismo par de tiempos sea elegido en los dos tramos contiguos.

La unión de estas dos condiciones es un ensayo que lee sólo los relojes del grupo. Para los nueve cortes fijos su probabilidad es $\le\ell^{-c_3}$ con $c_3>0$ según $\eta,\chi$. En particular no se usó la disjunción original de $\pi,\gamma$ para afirmar la disjunción de los tramos de $\Gamma$.
### 4. Inducción en la proporción de cruces

Sea $d=\ell^{-\eta}$ con $\eta<\min(1/10,\chi/4)$ y sea $p_j=\Lambda^{-16}1000^{-j}$. Para alturas en $[\ell^{19/10},\ell^2 N^j]$ exigimos al menos $p_j h$ cruces con diferencia $\ge d w_h$. El mayor índice que hace falta es $O_P(\log\ell/\log\Lambda)$, de modo que $p_j\ge\ell^{-o(1)}$ uniformemente.

**Inicio.** Si en la banda de alturas $[\ell^{19/10},\ell^2]$ falla la conclusión para $p_0$, hay dos cortes con diferencia $<d w_h$, uno en cada cuarto extremo y a distancia $\asymp h$ del borde más cercano. Por ejemplo se usan los octavos segundos desde cada lado. La caja de $\gamma$ entre ellos tiene pendiente comparable por [08, (2)] para $\pi$ y las dos diferencias. Allí el déficit de $\gamma$ contra su propio libre es $\le C q_h+K B_h$ por (H), menor que $s_h$ con margen de potencia por $q_h/s_h\le C\ell^{-1/6}$ y (B). Se usa [08, §3] dentro de la mitad media de esta subcaja, donde $\gamma,\pi$ son disjuntas en marcas. Hay un corte con separación $\ge c w_h/\Lambda^3$. A distancia entre $h/(2\Lambda^{12})$ y $h/\Lambda^{12}$ hacia la derecha de ese corte, la diferencia cambia en $o(w_h/\Lambda^3)$. En efecto las dos duraciones difieren de la longitud en filas por su pendiente respectiva en a lo sumo $O(\sqrt\Lambda w_h/\Lambda^8)$ por [08, (2)], y las pendientes de las dos cajas difieren relativamente en $O(\sqrt\Lambda\,h^{-1/3})$ por los dos cortes iniciales y la misma cota. El margen de potencia permite aplicar (2) también en estos tamaños. Todo ese conjunto de cortes supera $d w_h$, contradicción.

**Paso.** Para $h>\ell^2$ los 19 hijos de cada grupo de §3 tienen altura entre $\ell^{19/10}$ y $\ell^2 N^{j-1}$ cuando $h\le\ell^2 N^j$. Por restricción, si $\pi,\gamma$ son disjuntas en la madre lo son en cada hijo y se conserva la optimalidad requerida. En cada hijo par hay por la hipótesis al menos $p_{j-1}$ veces su altura de cortes con diferencia $\ge c_2 d w_l$, eligiendo $c_2$ por la comparabilidad de tamaños. Se pueden perder dos cortes extremos. Si en la madre hay menos de $p_j h$ con diferencia $\ge d w_h$, en por lo menos la mitad de los $N$ grupos cada uno de los nueve hijos pares conserva una fracción $\ge p_{j-1}/4$ de cortes interiores con (4). En efecto cada grupo que falla consume al menos $p_{j-1} l/3$ de los cortes grandes para $\ell$ suficientemente grande, y $h=19 N l$. La fracción $1/1000$ en el paso de $p_{j-1}$ a $p_j$ alcanza.

En cada grupo, con referencia fija, promediamos el indicador del ensayo de §3 sobre el producto uniforme de las nueve elecciones de cortes interiores. Es una función en $[0,1]$ de los relojes del grupo, con esperanza $\le\ell^{-c_3}$. En la mitad de grupos indicados su valor debe ser al menos $(p_{j-1}/4)^9$, pues **todas** las elecciones de cortes que cumplen (4) obligan al ensayo. Por Markov cada éxito con ese umbral cuesta $\le\ell^{-c_3/2}$. Hay independencia entre los grupos antes de mirar cualquier condición global. La probabilidad de al menos la mitad de éxitos es a lo sumo
$$
 2^N\ell^{-c_3N/4}.
$$
Se suman los índices de altura, franjas, tiempos de referencia y pendientes redondeadas, en número polinómico. Se descartan además los fallos simultáneos de (H) y de regularidad. Fuera de todo ese evento de probabilidad menor que cualquier potencia la inducción se verifica para todas las franjas y todos los caminos propuestos. Como $p_j\ge\ell^{-\eta}$ finalmente, queda (1).

### 5. Consecuencia para un incremento

Sea una caja raíz determinista de pendiente comparable. En sus filas se fija un padre de altura $H\le H_*$, $H\ge\ell^\beta$ con $\beta>0$ fija, y una división con ambos hijos de altura $\ge c H$ para una constante fija $c>0$. Se toman los tiempos canónicos de la raíz en los tres extremos. En estas cajas se imponen las visitas de un intervalo arbitrario de la raíz, tomando su intersección con la caja correspondiente. Sea $X$ la suma de los dos déficits hijos menos el del padre, no negativa, como en [10, (3)], con la misma convención de cero en inviabilidad. Cuando $H<\ell^{1+c_4}$ para una constante pequeña fija $c_4>0$, suponemos que todas las filas del padre tienen probabilidad de omisión $\le K/\ell$. Esto vale por [08, §5] cuando tienen márgenes de proporción fija de la raíz, que es el uso en (G) de [12]. Para $H\ge\ell^{1+c_4}$ no se requiere hipótesis de margen, pues las filas a distancia $\le\ell+2$ del corte ya tienen la misma cota por [01, §5].

Bajo (H), (B) y (V), para cada $\epsilon>0$ y $0<\zeta<\min(\beta/4,1/20)$, se tiene
$$
 \mathbb E\sup_I X\ \le\ C_\epsilon\ell^\epsilon
 \left[\ell^{-1+\zeta}
      +\frac{q_{\min(H,\ell)}}{s_{\min(H,\ell)}}
      +\sum_{\ell\lesssim h\le H}^{\text{diádico}}\frac{B_h^2}{s_h}
 \right] .                                                        \tag{7}
$$
La segunda cantidad se puede omitir para $H\ge\ell$ si se incluye $h\asymp\ell$ en la suma. En (7) $h$ empieza en $H$ y se divide por dos. En los tamaños comparables con $\ell$ se usa $B_\ell$ o su análogo a la altura disponible, y se pueden separar las escalas $h<\ell$ con la cota de tamaño pequeño. Si el tope es menor que $\ell$ basta la parte de tamaños pequeños.

**Prueba.** Se usa la menor escala con dos anclas de [10, §§2.1–2.2], deteniendo en $[\ell^\zeta,2\ell^\zeta)$. Para las divisiones con $c<1/3$ se reemplaza $h/8$ en la distancia mínima de ambas anclas por $c' h$, $0<c'<\min(c/2,1/8)$. Fuera del mínimo, en algún lado quedó sin marcas comunes todo el tramo de distancias entre $0.6 c'h$ y $0.9 c'h$ al corte, por el fracaso en $h/2$. Este tramo es interior a las anclas, con márgenes $\gtrsim h$. Para las anclas ficticias se conservan las filas de borde, como en [10]. Los intervalos de alturas comparables con $\ell$ que queden justo debajo del mínimo de (H) pueden utilizar la cota pequeña hasta $\ell$ y $B$ a altura comparable cuando estuvieran encima.

Entre las anclas la rival es óptima para las visitas de un intervalo y la canónica es libre. La cota (5) de [10] para el incremento vale en la forma $C_\alpha\ell^\alpha B_h$ para $h\ge\ell$ por (H), (V), (B) y las pendientes canónicas, con cambios de constantes. Se admite $C_\alpha\ell^\alpha$ para $h$ pequeño. Para el precio al liberar en un cruce $j$ del tramo vacío escribimos $b$ para el déficit central antes de liberar, $b'$ para el que queda preservando el cruce, $\Delta$ para el máximo cambio relativo de pendiente de ambas partes respecto de la caja central. En los tamaños grandes $b\le C q_h+K B_h$ por (H) y [08, (2)] da primero comparabilidad, puesto que $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$. Al reoptimizar las dos partes se gana por lo menos la suma de los dos déficits de visitas. Luego por (H), (V), (B) y [08, (2)] aplicado de nuevo al cruce conservado,
$$
 b'\le C_\alpha K\ell^\alpha (B_h+q_h\Delta),\qquad
 \Delta\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Se absorbe la raíz por $2uv\le u^2+v^2$, usando $q_h^2/(\sqrt\ell\,h)=q_h\ell^{-3/2}\le C B_h$. Resulta $b'\le C_\alpha'\ell^{3\alpha}B_h$. Esto sustituye la segunda localización de [10, §2.2] cuando la potencia excede uno. Se prolonga con $\pi$ en la raíz como allí.

Para $h$ suficientemente grande, por ejemplo $h\ge\ell^{39/20}$, (1) en el tramo sin marcas comunes proporciona $\gtrsim h\ell^{-\eta}$ cortes separados por $\gtrsim w_h\ell^{-\eta}$. Se usó (1) para los caminos **antes** de liberar. En cada uno, al liberarlos se conserva la separación y el déficit de la rival es $\le C_\alpha'\ell^{3\alpha} B_h$ en la raíz. En los $O(h)$ cortes deterministas posibles se usa [08, (4)] con escala comparable con $h\ell^{-3\eta/2}$. Se eligen $\eta,\alpha$ arbitrariamente pequeños según $\chi,\epsilon$. El costo en probabilidad por corte es $\le K C_\alpha\ell^{3\alpha+\eta/2}B_h/s_h$. Se divide por la multiplicidad necesaria y se multiplica por la cota del incremento, dando la contribución de (7). La necesidad de esos testigos vale para toda elección del intervalo y del óptimo, sin unión adicional.

Para $\ell\le h<\ell^{39/20}$ el déficit bruto dividido por $s_h$ decrece como potencia pues $q_h/s_h\le\ell^{-1/5}$. Se usa directamente [08, §3] en el tramo vacío con su malla y [08, (4)] como en [10], ahora a escala comparable con $h$. Se obtiene la misma contribución. Para $h<\ell$ se requiere además una omisión de $\pi$ a distancia $\le h+2$ del corte. Se usa [08, (4)] con costo la cuenta de esas omisiones a cada lado del corte separado, restringidas al padre, con media $\le K q_h$ por los márgenes o la hipótesis explícita para los padres pequeños. Como en [10, §2.2] se obtiene $C_\alpha K\ell^{2\alpha} q_h/s_h$, sumable por crecimiento de $h^{2/3}$ hasta $\min(\ell,H)$. En la última escala $h\asymp\ell^\zeta$ basta la omisión cerca del corte y el tope pequeño, dando $C_\alpha K\ell^\alpha\ell^{-1+\zeta}$. Las excepciones en el incremento se pagan por momentos polinómicos de las marcas.
Esta prueba sólo requiere la versión para padres interiores en los tamaños pequeños. No se usa una estimación de omisión de orden $1/\ell$ en la primera o última fila física. En los tamaños comparables con $\ell$ el argumento de la malla se aplica con el mayor de los topes para las subcajas, usando $B_h\gtrsim1$ y las pérdidas $\ell^\alpha$ cuando corresponda. Así queda (7).

### 6. Alcance

El supuesto importante de (1) es la precisión $B_h\ll s_h$ con margen de potencia, para las visitas de intervalos entre los tiempos efectivos de las restricciones. En la aplicación inicial se dispone de [06, (3)] y [10, (1)] hasta $\ell^3$, con $B_h$ igual a $\ell^\delta(1+\sqrt{q_h}+q_h\ell^{-5/6})$ para $\delta$ pequeño. En las posteriores se busca $B_h$ del orden de $1+\sqrt{q_h}+q_h h^{-1/3}$ con pérdidas pequeñas. Entonces (B) valdría hasta toda altura $\ell^Y$ con $Y<9/2$. El lema de separación no prueba por sí solo esa estimación. (7) se aplica a una raíz **determinista**, aun si el padre está entre sus tiempos canónicos. El paso a sumas o a extremos móviles necesita argumentos adicionales.

---

<a id="capitulo-15"></a>

## [15] Un centro físico finito y agregación de costos completos

Se usa la ley general de [12], la suma de [13] y el incremento de [14]. Se evitan expansiones adicionales en los costos individuales. El centro que se usará en el resultado principal requiere una esperanza finita de un costo de visitas entre cortes de una geodésica libre.

### 1. Una escala de corte

Sean
$$
 e_h=1+\sqrt{q_h}+q_h h^{-1/3},\qquad q_h=h/\ell,\quad
 s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2 .
$$
Para $h\le\ell^3$ se tiene $e_h\le1+2\sqrt{q_h}$. Se usa la convención de simultaneidad de [08], con error de cualquier potencia en ventanas polinómicas, y la ley de Poisson de tasa uno independiente por filas. Fijemos una potencia entera de dos $R$ con $\ell^{5/2}\le R\le\ell^3$.

**Definición del centro.** En una caja auxiliar determinista de $M_0=\lceil\ell^{120}\rceil$ filas y duración $M_0\lambda$, tómese el bloque de $R$ filas con margen izquierdo $\lfloor(M_0-R)/2\rfloor$. Sean $D^\pi(R)$ el déficit de imponer **todas** sus visitas entre los últimos cruces de la canónica madre en los dos extremos y
$$
 v_R(\lambda)=\frac1R\,\mathbb E\big[D^\pi(R)\wedge\ell^{10}\big].
                                                                  \tag{1}
$$
El costo inviable es infinito antes del truncamiento. El centro es una función determinista de $\ell,R,\lambda$ y no emplea parámetros de pérdida o de excepción. La altura auxiliar se elige para que el error de [12, (2)] sea despreciable. No se interpreta (1) como una fórmula eficiente de simulación. La pendiente temporal siempre es tiempo por fila.

La hipótesis a la escala $R$ es que existe $v_0$ tal que en las cajas de alturas $1\le h\le R$, en todos los compactos de $\lambda/\ell>0$ que se usen,
$$
 \begin{split}
 0\le v_0(\lambda)&\le C/\ell,\quad
 \ell |v_0(\lambda)-v_0(\lambda')|
    \le C_\alpha\ell^\alpha(|\lambda-\lambda'|/\ell+\ell^{-10}),\\
 |D_I-|I|v_0(\lambda)|&\le C_\alpha\ell^\alpha e_h
                       \quad\text{para todo intervalo }I .
 \end{split}                                                     \tag{2}
$$
Se exige para cada $\alpha>0$, simultáneamente en la segunda línea. Es la hipótesis para **todas** las ventanas polinómicas, no sólo las de altura $R$. Se verificará dos veces en [16]. El primer uso, en $R$ de orden $\ell^{8/3}$, sigue de [06, (3)] y [10, (1)] para $v_0=v$ de [02].

**Proposición.** Bajo (2) se tiene
$$
 \begin{split}
 0\le v_R(\lambda)&\le C/\ell,\qquad
 \ell|v_R(\lambda)-v_0(\lambda)|\le C_\epsilon\ell^\epsilon e_R/q_R,\\
 \ell|v_R(\lambda)-v_R(\lambda')|
    &\le C_\epsilon\ell^\epsilon(|\lambda-\lambda'|/\ell+\ell^{-10}).
 \end{split}                                                      \tag{3}
$$
Para cualquier tira de $n$ bloques de $R$ filas de la canónica de una caja de pendiente $\lambda$, con un margen de al menos $R$ filas antes y después de la tira, $nR\le\ell^6$, se tiene simultáneamente
$$
 \left|\sum_{i=1}^n D^\pi_i(R)-nR v_R(\lambda)\right|
       \le C_\epsilon\ell^\epsilon e_{nR}.                         \tag{4}
$$
En particular, para $R\le M\le\ell^6$, todos los intervalos $I$ de la caja entera,
$$
 D_I\le |I|v_R(\lambda)+C_\epsilon\ell^\epsilon e_M .              \tag{5}
$$
La cota (5) es sólo el signo alto del costo.

**Primera línea de (3).** En la caja auxiliar se usa [08, (2)] en el bloque, con cambio relativo de pendiente $O_{\log}(R^{-1/3})$. Por (2) el costo entre sus cruces difiere de $R v_0(\lambda)$ a lo sumo en $C_\epsilon\ell^\epsilon e_R$. Fuera del fallo arbitrario no actúa el recorte de (1). Se integra, pagando el fallo con $\ell^{10}$. La cota de tamaño sigue porque $e_R/q_R$ decrece como potencia.

### 2. Puntajes en la jerarquía de tamaños

Sea $\delta\in(0,1/20)$ tan pequeño como se requiera al final, y sean
$$
 b=2^{\lceil\delta\log_2\ell\rceil},\qquad h=b,2b,4b,\ldots,R,\qquad
 L_h=\ell^\delta(1+\sqrt{q_h}).
$$
A cada bloque de $h$ filas se le asigna un puntaje $Z_h$. Si $h=b$ es el déficit de todas las visitas entre los dos cruces canónicos. Si $h>b$ es el incremento $X$ al imponer el corte canónico central en ese bloque, con todas las visitas exigidas. Estos cálculos usan siempre la misma canónica madre. El déficit de la hoja se trunca en $L_b$ y el incremento en $L_h$, desde arriba. En inviabilidad se usa el tope en la hoja y cero en el incremento, como en [14]. En los cortes que se usan para calcular el puntaje, se busca la primera marca recogida estrictamente después en filas y se toma su instante por la izquierda. Si falta una de esas marcas dentro del bloque ampliado en $h$ filas a cada lado, se usa cero para todo el puntaje. Es una regla local en el sentido de [13]. En particular no depende de los extremos de la caja si se conserva ese tramo de la canónica. La lectura de los cortes en la nueva caja es la misma aun cuando un salto se extienda por varias filas. Los supremos en ventanas acotadas se reducen a cálculos sobre palabras finitas con extremos entre marcas o en sus dos lados.

Simultáneamente en cualquier caja de pendiente comparable, para cada bloque cuyo margen de lectura está dentro, se usan los valores verdaderos sin truncar ni descartar, salvo fallo de potencia arbitraria. Por [08, (2)] hay marcas recogidas en toda franja de tamaño de potencia. En efecto en una franja vacía de marcas recogidas se podrían completar con tiempo cero los cruces de una subfranja de tamaño comparable, contra esa estimación. Los tres intervalos al cortar en dos mitades tienen duraciones características con cambios relativos de pendiente $O_{\log}(h^{-1/3})$. Por (2), la suma de los dos déficits de los hijos difiere del déficit del padre en $\le C_\alpha K\ell^{2\alpha}e_h$. Se usa $q_h h^{-1/3}\le e_h$ y se cancelan los centros de los tres déficits. Se toma $\alpha<\delta/4$. En la hoja basta (2) con $q_b=o(1)$. Se concluye la afirmación, incluso para la caja auxiliar.

Para las medias móviles de [12, (G)] sirven los siguientes $g_h$:
$$
 g_b=q_b,\qquad
 g_h=\ell^{-1+\delta/2}+q_h/s_h\quad(h>b).                        \tag{6}
$$
En la hoja una contribución positiva exige una omisión en sus filas. Se usa [08, (6)] en la banda determinista de $9b$ filas y, fuera del fallo regular, el tope $C_\alpha\ell^\alpha$ de (2) en la hoja, con $\alpha$ arbitrario. Así se obtiene (G), incluso con el tope fijo $L_b$. Para los incrementos, primero en las cajas deterministas de $9h$ filas y todos los recortes de (TRm), se aplica [14, (7)] con $\beta=\delta$, $\zeta<\delta/4$ y $H=h$. Los márgenes desde el bloque hasta la raíz son de proporción fija. En las hipótesis de [14] se usa $B_u=\ell^\alpha e_u$ para $u\ge\ell$ hasta $R$, con $\alpha>0$ arbitrariamente pequeño. Se verifica (B) de esa nota pues
$$
 e_u/s_u\le 1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}
          \le C\ell^{-1/2}\qquad (\ell\le u\le R).
$$
El término de los tamaños grandes en (7) tiene suma a lo sumo $C\ell^{2\alpha} q_h/s_h$, porque $e_u^2\le C q_u$ allí y $q_u/s_u$ crece como $u^{2/3}$. Se deduce la media de (G) en tales vértices para cualquier pérdida de potencia. Se usa (TRm) al puntaje no negativo $Z_h$ de tope polinómico y lectura interior invariante, con [07, (B3)] como en [10, (11)]. Esto da (G) en las celdas de $9h$.

En todos estos tamaños $0<g_h\le L_h$ para $\ell$ grande y
$$
 g_h h^{1/3}\le C\ell^{\delta/3}q_h,\qquad
 g_h L_h\le C\ell^{2\delta}q_h.                                  \tag{7}
$$
Para el primer término de $g_h$ con $h>b$ se usa $\ell^{\delta/2}\le h^{2/3}$. Para el segundo se usa $s_h=\sqrt\ell h^{1/3}$ y $(1+\sqrt{q_h})/s_h=O(1)$ hasta $\ell^3$. En $h=b$ basta $b^{1/3}\le C\ell^{\delta/3}$.
### 3. Identificación de la media y agregación

Sea $z_h(\lambda)$ la media de [12] para $Z_h$ con horizonte suficiente para [13] y error de (3) de [12] menor que $\ell^{-100}$, eligiendo primero la potencia requerida y luego el horizonte. En una aplicación simultánea se escoge para cada familia un grado suficientemente grande. La definición de $v_R$ no se modifica. Para la caja auxiliar se tiene
$$
 \left|\ell v_R(\lambda)-
 \left(\frac{z_b(\lambda)}{q_b}
        -\sum_{b<h\le R}^{\text{diádico}}\frac{z_h(\lambda)}{q_h}\right)\right|
 \le C\ell^{-25}.                                                \tag{8}
$$
En efecto en la canónica de esa caja se subdivide el bloque central en dos mitades hasta las hojas de tamaño $b$. Se telescopa [10, (3)]. Al estar las visitas exigidas en todas las filas y usarse siempre los mismos tiempos de la canónica, el costo del bloque es la suma de los costos de las hojas **menos** todos los incrementos de los nodos internos. Esta igualdad vale para los puntajes y la variable truncada de (1) salvo una excepción de potencia arbitraria por §2. Hay $R/h$ puntajes en cada altura. Para cada uno se aplica [12, (2)] con $Y=1$ y $m=\lfloor M_0/10\rfloor$. La banda de $9h$ tiene los márgenes necesarios y $s_h/s_m\le C\ell^{-39}$. El error, en unidades de (8), es a lo sumo $C\ell^{1-39}\sum_h g_h/q_h$ más el de truncamiento, menor que la cota indicada. No se ha supuesto estacionariedad exacta de la canónica finita.

Ahora [12, (3)] y (7) aplicadas a (8) dan, con $\Delta=|\lambda-\lambda'|/\ell$,
$$
 \ell|v_R(\lambda)-v_R(\lambda')|
     \le C_\alpha\ell^{\alpha+\delta/3} K\,\Delta+C\ell^{-25}.
$$
Se puede tomar $\delta$ arbitrariamente pequeño pues la misma esperanza (1) se compara con todas las jerarquías. Esto prueba la segunda línea de (3). El orden de la elección del horizonte evita pedir a una única media armónica de ventana fija todas las potencias de error.

Para (4) se hace el mismo telescopado en cada uno de los $n$ bloques mediante los puntajes de §2. En cada altura usada se obtiene una tira contigua de $nR/h$ bloques con el margen de lectura. Por [13, (1)] y (7) se tiene simultáneamente, con $U=nR$,
$$
 \begin{split}
 \left|\sum_i \big(Z_{h,i}-z_h(\lambda)\big)\right|
 &\le C_\alpha\ell^\alpha\left[L_h+
            \sqrt{(U/h)g_h L_h}+(U/h)^{2/3}g_h\right]\\
 &\le C_\alpha'\ell^{\alpha+\delta}
          \left[1+\sqrt{q_U}+q_U U^{-1/3}\right].
 \end{split}
$$
Se usó $(U/h)^{2/3}q_h h^{-1/3}=q_U U^{-1/3}$. La suma en alturas y (8), con $q_U\ell^{-25}\le\ell^{-20}$, prueban (4). Primero se eligen $\delta,\alpha$ pequeños según $\epsilon$ y luego las potencias de todas las excepciones. Esta prueba aplica a cualquier origen en filas de la tira y a cualquier par de tiempos de la madre dentro del evento simultáneo.

### 4. Bordes y signo superior

En la caja madre de altura $M\ge R$ se parte en bloques consecutivos de $R$ y un último resto de tamaño $<R$ si hace falta. Para no pedir duración en un resto corto, si no es vacío se junta el resto al bloque anterior. En ese último trozo, de altura en $[R,2R)$, se pueden usar dos subbloques de alturas entre $R/3$ y $R$ con redondeo. No hace falta subdividir si el tamaño es exactamente $R$. Todos los cortes son los de la canónica de la caja madre.

Para acotar $D_I$ desde arriba se imponen los cruces y se suman los déficits de las exigencias correspondientes. En los bloques enteros de $R$ interiores a $I$ con margen $R$ respecto de ambos bordes de la madre se aplica (4) si los hay. Los demás trozos que tocan $I$ son un número acotado y tienen altura $\asymp R$ a lo sumo $R$. En cada uno se usa (2), con centro cambiado a $v_R(\lambda)$ mediante la primera línea de (3), [08, (2)] para su propia pendiente y el módulo de $v_0$. El precio es $C_\epsilon\ell^\epsilon e_R$ por trozo. Se usa (2) para la intersección con $I$, incluso si es corta. Por concatenación y aditividad del libre entre los cortes se obtiene (5).

Para alturas $M\le R$ también se puede cambiar $v_0$ por $v_R$ en (2) con pérdida arbitraria. En efecto $q_M e_R/q_R\le e_M$ por monotonía de $e_h/q_h$. Esta observación dará la base del signo inferior al aumentar $M$.

---

<a id="capitulo-16"></a>

## [16] Dos etapas de comparación bilateral con un centro de bloque

Se usa [15, (1)] con dos valores fijos del tamaño de bloque. La primera etapa lleva las visitas en intervalos hasta $\ell^3$. La segunda permite toda altura $\ell^Y$ con $Y<9/2$. La separación de [14] se aplica a la altura para la cual **ya** se tiene la comparación simultánea. Sólo después se aumenta esa altura.

### 1. Resultado

Con las convenciones de [08], $D_I$ es la pérdida respecto del libre al exigir al menos una marca recogida en cada fila del intervalo $I$. La ley de muestreo es de Poisson independiente de tasa uno. Las filas son consecutivas y se usan los dos límites laterales en los cortes. Para $h$ filas sean
$$
 q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\qquad
 e_h=1+\sqrt{q_h}+q_h h^{-1/3}.
$$
Escribimos $R_p=2^{\lfloor p\log_2\ell\rfloor}$, $v^{(p)}(\lambda)=v_{R_p}(\lambda)$ de [15, (1)]. En particular
$$
 v^{(3)}(\lambda)=\frac1{R_3}
   \mathbb E\big[D^\pi(R_3)\wedge\ell^{10}\big]
 \quad\text{en la raíz auxiliar de altura }\lceil\ell^{120}\rceil
 \text{ y pendiente temporal }\lambda.
$$

**Teorema.** Para todo $Y<9/2$, $\epsilon>0$ y todo grado de ventana fijo, simultáneamente en todas las cajas de altura $1\le H\le\ell^Y$, pendiente temporal $\lambda$ comparable con $\ell$ y todos los intervalos de filas,
$$
 \boxed{\quad
     |D_I-|I|v^{(3)}(\lambda)|\le C_\epsilon\ell^\epsilon e_H .
 \quad}                                                           \tag{1}
$$
La probabilidad de excepción es $O_A(\ell^{-A})$ con $A>0$ arbitrario, ajustando constantes. Las afirmaciones valen en cualquier compacto de $\lambda/\ell$ en $(0,\infty)$. El centro satisface [15, (3)], incluida la segunda desigualdad de regularidad en la pendiente con residuo $\ell^{-10}$. La misma conclusión (1) vale con $v^{(8/3)}$ hasta $H\le\ell^3$.

#### Organización

Se usa el cuadro siguiente, suponiendo $3<Y<9/2$ para la segunda fila, lo que basta por restricción.
 
* Etapa A. Usamos $R=R_{8/3}$, $H_f=\ell^3$ y $v_0=\kappa/\lambda-b_P/\lambda^{3/2}$ en [15, (2)]. Para (H) de [14] aplicamos [06, (3)] y [10, (1)] hasta $\ell^3$ con su propio error.
* Etapa B. Usamos $R=R_3$, $H_f=\ell^Y$ y $v_0=v^{(8/3)}$ en [15, (2)]. Para (H) de [14] sólo llegamos hasta la altura ya alcanzada en B, con $v_R$.

En A, hasta $R$, el término $q_h\ell^{-5/6}$ de [06] y [10] es $\le\sqrt{q_h}$. Las constantes y la derivada de $v_0$ satisfacen [15, (2)] por [03, (13)] y [02, §1]. En B, hasta $R$, [15, (2)] será precisamente la conclusión de A con [15, (3)] para su centro, obtenida para cualquier grado de ventana. Esto incluye la caja auxiliar necesaria en B. Así, **al comenzar cada etapa** se tiene [15] para ese $R,v_0$. Queda disponible para $v_R$ el signo alto simultáneo hasta $H_f$ y el signo bajo hasta $R$, con pérdida arbitraria. En la etapa B se usará la comparación de A únicamente después de completarla.

### 2. Del signo bajo simultáneo a su media a la misma altura

En cada etapa fijamos $0<\eta<\min(1/100,(3/2-\log_\ell(H_f)/3)/100)$, una constante independiente de $\ell$. La reduciremos según $\epsilon$ al final. Supongamos probado el signo bajo
$$
 |I|v_R(\lambda)-D_I\le C\ell^\eta e_H                              \tag{2}
$$
simultáneamente hasta cierta altura $H_0$ con $R\le H_0\le H_f$, para todos los intervalos y los compactos requeridos. En A no se necesita (2) para este apartado. En B se utilizará en [14] junto con el signo alto ya probado. Se verifican (H), (B), (V) de esa nota para todas las alturas hasta $H_0$, tomando, para $u\ge\ell$,
$$
 \begin{array}{ll}
 {\rm A}:&
 B_u=\ell^\eta(1+\sqrt{q_u}+q_u\ell^{-5/6}),\quad
 v_*=v_0,\quad \omega=0,\\
 {\rm B}:&
 B_u=\ell^\eta e_u,\quad v_*=v_R,\quad \omega=\ell^{-10}.
 \end{array}                                                       \tag{3}
$$
Para A el cociente $B_u/s_u$ está acotado por $C\ell^{\eta-1/3}$ hasta $\ell^3$. Se usa $q_u u^{-1/3}\le\sqrt{q_u}$ en ese rango. Para B se tiene
$$
 e_u/s_u=1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}.
                                                                    \tag{4}
$$
Hay margen de potencia, y $u^{-1/3}\ge\ell^{-3/2}$ en todo el rango. El tamaño pequeño $u\le4\ell$ en [14] ya tiene pérdida arbitraria por [06]. Para los compactos ampliados, los pasos de inducción se entienden como implicaciones de afirmaciones para todo compacto, usando sólo un número finito de ampliaciones.

**Media a extremos fijos.** Para toda $\alpha>0$, en una caja determinista de $M\le H_0$ filas de pendiente comparable y cualquier intervalo $J$ determinista se tiene
$$
 \mathbb E (|J|v_R(\lambda)-D_J)_+
            \le C_\alpha\ell^\alpha e_M.                          \tag{5}
$$
Para $M\le R$ se usa la base con pérdida menor que $\alpha$, pagando el fallo por $C q_M$. Para $M>R$ se impone la partición de [15, §4]. Sus hojas son bloques consecutivos de $R$ y, de ser necesario, dos hojas finales en $[R/3,R]$. Se parte el número de hojas en dos mitades equilibradas y se itera. Los dos hijos de cada padre ocupan proporciones al menos $1/9$ de éste, la profundidad es $O(\log M)$ y las alturas de padres son $\gtrsim R$. Se usan los tiempos de la canónica de la raíz. Las exigencias de las hojas son las intersecciones con $J$.

Sea $U$ la suma de déficits de las hojas. En el evento simultáneo de [15, §4], usando ahora también el sentido inferior de (4) de esa nota y de su hipótesis (2) en los trozos parciales, se tiene
$$
 |U-|J|v_R(\lambda)|\le C_{\alpha'}\ell^{\alpha'} e_M
$$
para $\alpha'>0$ arbitrario. La tira de bloques completos que se aplica en (4) es consecutiva. Si es vacía hay sólo un número acotado de trozos exigidos. En ese evento $U-D_J$ es la suma de los incrementos $X$ de los padres, por [10, (3)] y aditividad del libre. No se evalúa la esperanza de un costo infinito. Se prolongan los incrementos por la convención de [14] y se usa $Cq_M$ para el exceso positivo excepcional.

Para un padre de altura $H\gtrsim R$ en esta partición, [14, (7)] da en A
$$
 \mathbb E X\le C_{\eta}\ell^{3\eta}q_H
             \frac{1+q_H\ell^{-5/3}}{s_H}
       \le C_{\eta}'\ell^{3\eta-7/6}q_H .                          \tag{6}
$$
En efecto los términos de la suma crecen al menos geométricamente como $h^{2/3}$, $1/s_H\lesssim\ell^{-25/18}$ y $q_H\ell^{-5/3}/s_H\le \ell^{-7/6}$ a $H\le\ell^3$. Los términos de tamaños pequeños de [14, (7)] se absorben ya en $q_H/s_H$. En B se usa $e_h^2\le C(q_h+q_h^2 h^{-2/3})$ para $h\ge\ell$. Así
$$
 \mathbb E X\le C_\eta\ell^{3\eta}q_H
          (1/s_H+\ell^{-3/2})
       \le C_\eta'\ell^{3\eta-3/2}q_H,                             \tag{7}
$$
pues $q_h h^{-2/3}/s_h=\ell^{-3/2}$ exactamente y $H\gtrsim\ell^3$. La hipótesis adicional de margen para los padres pequeños de [14] nunca se requiere aquí. Se elige el parámetro $c_4$ de esa nota menor que $1/2$.

La suma de $q_H$ sobre padres es $\le K q_M$. En A se tiene $q_M\ell^{-1}\le e_M$, en B $q_M\ell^{-Y/3}\le e_M$. La elección de $\eta$ deja una ganancia de potencia en ambos cálculos. Esto permite $\alpha$ arbitrariamente pequeño en (5), aunque (2) en B tenga exponente fijo $\eta$.

**Celdas deterministas.** Sea $J$ el centro con márgenes $\lfloor v M\rfloor$, $v=2^{-8}$, y $\ell^\rho\le M\le H_0$ con $\rho>0$ fijo. Para dos celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}(|J|v_R(\lambda_0)-D_J(x,y))_+
       \le C_\alpha'\ell^\alpha e_M.                              \tag{8}
$$
Se usa la segunda recursión de [02, §2, (C)] con [07, (B3)], para el testigo de déficit que visita $J$, no el de puntaje canónico. En los recortes los márgenes siguen siendo de proporción fija y el testigo puede liberar ambos bordes. Cuando hay encuentros en ambos lados se preservan las visitas y no aumenta el déficit. Si falta uno, el suceso ampliado de tres brazos de aquel borde es independiente de los relojes del resto y se hace el recorte, como en [02]. En los vértices la altura es comparable con $M$, sin superar $H_0$, y la pendiente cambia relativamente en $O_{\log}(M^{-1/3})$. El precio del cambio de centro es $\le C_{\alpha'} K\ell^{\alpha'} q_M(M^{-1/3}+\ell^{-10})\le C_{\alpha'}' K\ell^{\alpha'} e_M$ por [15, (3)]. La recursión cuesta un polilogaritmo y el exceso está acotado por $C q_M$. Usar (5) con $\alpha'<\alpha/2$ prueba (8).
### 3. Localización al subir una banda

Tomamos $0<d<\eta/100$, $0<\alpha<d/10$. Se pasa de $H_0$ a $\min(H_f,\ell^d H_0)$, con redondeos. Fijemos una caja de altura $H$ en la banda nueva y un intervalo $I$. Basta considerar una cadena $\gamma$ que visita $I$ y tiene déficit $b<|I|v_R(\lambda)\le C q_H$. En caso de inviabilidad no hay nada que probar para el signo inferior.

Usamos la partición de [02, §4] con $N=\lceil2\ell^d\rceil$ bloques iniciales equilibrados. En cada bloque de altura $M$ se separa el centro de márgenes $\lfloor vM\rfloor$ y se recurre en los dos bordes, con $v=2^{-8}$, durante
$$
 J_*=\left\lceil4d\log\ell/\log(1/v)\right\rceil
$$
generaciones, incluyendo como hojas los nodos de índice $J_*$. En cada generación $j$ hay $N 2^j$ nodos de altura $M\asymp H\ell^{-d}v^j$, con $2^{J_*}=O(\ell^{d/2})$. La partición fina de todos los centros y hojas consta de $O(\ell^{3d/2})$ piezas de tamaños entre $L=c H\ell^{-5d}$ y $H_0$, con $c>0$ constante. Todos los tamaños crecen como potencia.

Conservamos todos los cortes de $\gamma$ en las piezas finas. Por [08, (2)] cada pendiente cambia relativamente en a lo sumo
$$
 K L^{-1/3}+C\sqrt{b/(\sqrt\ell L)}
          \le K L^{-1/3}+C'\ell^{-3/4+5d/2}=o(1).
$$
Reoptimizando libremente todas esas piezas, el déficit restante $b'$ es no negativo. Si $\Delta$ denota el máximo de los cambios relativos de pendiente en ellas, entonces por (2) aplicado entre los cortes verdaderos a las intersecciones de $I$ con cada pieza, y por [15, (3)],
$$
 b'\le C\ell^{\eta+3d/2} e_H+
       C_\alpha\ell^\alpha q_H(\Delta+\ell^{-10}).
$$
Aquí se restan los costos de las visitas ya pagadas, y la presencia de $e_H$ para cada pieza es una mayoración suficiente. El libre reoptimizado conserva los cortes, por lo cual de nuevo por [08, (2)]
$$
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}.
$$
La aplicabilidad para $b'$ sigue de $b'\le b$. Absorbiendo la raíz y usando
$$
 q_H L^{-1/3}\lesssim\ell^{5d/3}e_H,\qquad
 q_H^2/(\sqrt\ell L)\lesssim\ell^{5d}q_H\ell^{-3/2}
                     \le C\ell^{5d}e_H,
$$
queda $b'\le C'\ell^{\eta+8d} e_H$. Por (4) y las elecciones de $\eta,d$, se tiene $b'/s_L\le\ell^{-c'}$ para un $c'>0$ fijo. Por tanto en **todos los nodos**, centros y hojas de la partición, las duraciones difieren de su número de filas por $\lambda$ en $\le K w_M$. Las posiciones están a distancia $\le K w_H$ de las lineales, aplicando (2) de [08] a los prefijos no vacíos de la cadena reoptimizada. Son los mismos cortes que los de $\gamma$. No hemos supuesto una desviación característica para la cadena con las visitas sin liberar.

### 4. Amplificación y cierre

Hay a lo sumo dos bloques iniciales que cortan $I$ parcialmente. Su pérdida frente al libre local se acota por debajo con (2) para las visitas correspondientes. En cada bloque contenido en $I$ se cobra el déficit de las visitas al centro en el nodo mismo y se desciende a los dos bordes. La desigualdad es
$$
 \operatorname{def}(\gamma|_U)\ge D_{J_U}^{U}
       +\operatorname{def}(\gamma|_{U_1})
       +\operatorname{def}(\gamma|_{U_2}),
$$
donde $U_1,U_2$ son los bordes. Es la sustitución libre en ambos bordes sin tocar el centro. En cada hoja se aplica (2). Las pérdidas locales de los bloques iniciales están dominadas en suma por la global, por sustitución. Como $H$ y todas las alturas usadas son mayores que $\ell$, se tiene para cada $M$ entre $L$ y $H$
$$
 e_M/e_H\le C(M/H)^{1/2},                                         \tag{9}
$$
por las dos potencias $1/2,2/3$ y el término constante dominado por la raíz. Así los errores de los dos parciales y las hojas suman en unidades de $\ell^\eta e_H$ a lo sumo
$$
 C\ell^{-d/2}+C N 2^{J_*}\ell^{-5d/2}=o(1).
$$
Se redondean los tiempos extremos de la caja madre a enteros con error a lo sumo uno, obteniendo la pendiente $\lambda_0$. En todas las filas cobradas el cambio de centro de las pendientes efectivas a la referencia o de ésta a la pendiente madre cuesta en total
$$
 C_\alpha K\ell^\alpha q_H (L^{-1/3}+\ell^{-10})
          =o(\ell^\eta e_H)
$$
por §3. El recuento de las filas es sin multiplicidad.

Dados los dos enteros y las filas, para cada nodo interno $U$ de altura $M$ hay
$$
 K(H/M)^{2/3}\le K\ell^{10d/3}
$$
pares de celdas de tamaño $w_M$ que cubren los cortes posibles. Se localiza la entrada en $K w_H$ y, dada su celda, la salida en $K w_M$ por §3. Se toma $X_U$ igual al máximo de los supremos de (8) para esos pares, recortado en $C_1\ell^\eta e_M$. Este tope domina el valor en los tiempos reales por (2) al nivel del nodo y [15, (3)] para el cambio de centro allí, $\le C_\alpha K\ell^\alpha e_M$. No se exige (2) en la definición de la variable truncada. Por (8), (9) y la suma geométrica en $2\sqrt v<1$,
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+10d/3+d/2}e_H
       \sum_{j\ge0}(2\sqrt v)^j
 = o(\ell^\eta e_H/J_*).
$$
En cada generación los $X_U$ son independientes, pues los datos deterministas están fijos y las filas de sus nodos son disjuntas. El máximo tope es $\le C_2\ell^{\eta-d/2}e_H$. Aplicando la desigualdad exponencial de [13, §3], la probabilidad de superar $\ell^\eta e_H/(3J_*)$ en una generación es a lo sumo $\exp(-c\ell^{d/2}/J_*)$. Esto permite la unión polinómica sobre los datos, franjas, alturas y generaciones. Al añadir los fallos simultáneos previos quedan todos los intervalos y todos los tiempos de la banda. La suma de los costos anteriores prueba (2) en la altura nueva. No se condicionó a la elección de $\gamma$.

Se comienza en $H_0=R$ por [15, §4]. El paso consta en orden de §2 a altura $H_0$, y §§3–4 hasta $\ell^d H_0$, truncando en $H_f$. Se requieren sólo un número acotado de pasos para $d$ fijo. Todas las cotas con exponente $\eta$ tienen la misma potencia durante la inducción. Los fallos de potencia arbitraria se piden con margen para las uniones. Primero se completa A para toda pérdida solicitada y toda ventana. Después se inicia B usando A. Como $\eta$ puede elegirse menor que $\epsilon$, y el signo alto es (5) de [15], se obtiene (1).

**Límite del argumento.** En $Y=9/2$, el tercer término de (4) deja de decrecer, (B) de [14] deja de estar garantizado, y (7) de esta nota tampoco deja margen para la recuperación de una pérdida arbitraria en (5). El problema en ese punto implica además la variación de la forma en la escala de los cruces. Ninguna igualdad de exponente queda cubierta por esta inducción.

---

<a id="capitulo-18"></a>

## [18] Conteo de omisiones centrado por la duración canónica

Se conserva el término lineal de [05, (1)]. El objetivo es retirar la pérdida $q M^{-1/3}$ en el conteo. Se usan la descripción de saltos, la ley de fibras, la energía y las pruebas de regularidad de [05], con cuatro cambios que se precisan aquí.

### 1. Resultado y término lineal

Caja determinista de $M$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le C\ell^6$ para $c>0$ y $C$ fijos. Se toma un intervalo determinista $J$, $|J|\ge M/2$ con márgenes $\ge c_0M$ para $c_0>0$ fijo. Sea $N_J$ la cuenta de filas omitidas en $J$ por la canónica libre inferior, $V_J$ la duración entre sus últimos cruces de los bordes de $J$, y
$$
 D=\sqrt\lambda,\qquad q=M/\lambda,\qquad
 p(\lambda)=(1+D)^{-2},\qquad \mu=1+D^{-1}.
$$
Con $K$ permitiendo polilogaritmos y las constantes de los compactos fijos, se tiene para cada $\epsilon>0$
$$
 \mathbb E\left|N_J-p(\lambda)|J|-p'(\lambda)(V_J-\lambda |J|)\right|
       \le C_\epsilon\ell^\epsilon\sqrt q .                       \tag{1}
$$
Aquí $p'(\lambda)=-p^2\mu$. La lectura de $V_J$ es en la misma canónica que la del conteo.

En [05, §1] se suman por predecesor $h\in J$ y desplazamiento $b\le n_0=\lceil\Lambda^{12}\rceil$ las recompensas
$$
 g_p(b)=(b-1)_+-2pb+p^2(b+1).
$$
Escribamos $Y_J$ para esa suma. Fuera de una excepción de potencia arbitraria la suma de $(b-1)_+$ da $N_J$ con error $\le K$ y la suma de $b$ da $|J|$ con el mismo error. La cantidad de saltos contados da el peso de la restricción a $J$ con error acotado. Por [08, §§1–2] en los cortes elegidos por la canónica,
$$
 \left|L_J-(\lambda+2D)|J|-\mu(V_J-\lambda |J|)\right|
 \le K s_M,\qquad s_M=D M^{1/3}.
$$
En efecto $\big|V_J-\lambda|J|\big|\le K\lambda M^{2/3}$ por duración, y el resto cuadrático de la forma libre es $\le K s_M$ por [08, (1)] y la cola inferior en pendientes comparables. Como $p^2(1+\lambda+2D)=p$ y $p^2s_M=O(\sqrt q)$, la diferencia entre la variable dentro del módulo en (1) y $Y_J$ tiene primera media $\le K\sqrt q$. Los fallos se pagan por momentos polinómicos. Basta acotar $\mathbb E|Y_J|$. En la cuenta anterior se ha retenido la corrección de primer orden en la pendiente, que deja de ser despreciable para $M\gg\ell^3$.

### 2. Escalas y costo energético

Se mantiene toda la notación de [05, §§2–5]. El estado marcado en tiempo inverso tiene perfil $y_i=A_i-A_{i-1}$ y etiqueta de la canónica. Para una inserción en tiempo $z$, la medida $d\nu_z$ suma en $h\in J$ la ley ordinaria en el evento pivote de predecesor $h$. La acción sobre un test $f$ después del traslado de aristas es
$$
 \int W f(T_h y,h)\,d\nu_z,\qquad
 W=\sum_{j=0}^{n_0}g_p(j)W_j,\quad
 W_j={\bf1}_{\{U_j=V_j=0\}}.
$$
Aquí $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$ en el corte temporal, distintos de la duración $V_J$ de §1. Se usan [05, (2)–(4)] sin cambio. La masa integrada de los pivotes es $\le C M\lambda$ por Mecke. El costo de la martingala y del traslado, en segundo momento o en norma dual cuadrática integrada respectivamente, es $\le K q$. En efecto la cota por fila de [08, §5] para las omisiones de las filas de $J$ y sus vecinas es uniforme en este rango y no depende de la nueva cuenta.

Las fibras de [05, (5)] se toman a tamaños $n=2^i n_0$ hasta el mayor $n_*\le\sqrt q$, de modo que
$$
 n_*\asymp\sqrt q,\qquad n_*\le C' M^{5/12}.                      \tag{2}
$$
La condición de extremo en el intervalo de índices se cumple por los márgenes. La suma de los gastos por escala podrá llevar un polilogaritmo.

**Reducir la multiplicidad de la proyección.** Sea $E=\{U_{n_0}\ge1\}$. Se usa también para las fibras de tamaño $2n$. En una fibra cualquiera de tamaño $n\ge n_0$ se puede restringir a $E$, si es no vacía. Se añade sólo un piso $U_{n_0}\ge1$, y en la fibra inicial lo decide el extremo. La prueba de [05, (7)] para dos caminos con barreras fijas sigue valiendo. La barrera adicional se incorpora al menor recorrido posible del camino inferior. Los giros dobles se mantienen y su descomposición en dos simples, primero en la curva libre, sigue respetando la nueva pared.

Para una familia exterior de fibras y un peso $b$ centrado bajo la ley condicional de cada fibra **restringida a $E$**, la densidad $\mathcal B$ de la acción de $\mathbf1_E b$ en esas fibras cumple
$$
 \|\mathcal B\|_{-1,z}^2
 \le C n_0\int_{\rm fibras}(3+n+X+Y')^2
                         \mathbb E_n({\bf1}_E b^2)\,d\nu_z,         \tag{3}
$$
donde $\mathbb E_n$ sigue indicando la media de la fibra entera y $X=U_n,\ Y'=V_n$. En efecto en la proyección a las aristas reales de [05, §3] basta indicar el primer índice $j_0>0$ con $U_{j_0}>0$ para invertir $T_h$. En la fibra restringida $j_0\le n_0$. El único cambio en el argumento es la multiplicidad, que ahora no excede $n_0$. La masa de cada arista de la fibra tras integrar se sigue dominando por la suma sobre originales que llevan a la arista verdadera de etiqueta $h$ y canal $h+i$. Al utilizar Poincaré en la fibra restringida se multiplica su ley normalizada por la masa original de $E$ en ella. Se obtiene la integral de (3), sin dividir por esa masa en el resultado. Es importante cambiar el dominio antes de Poincaré. Descartar gradientes a posteriori donde faltara $E$ no se justificaría para tests arbitrarios.
### 3. Fibras buenas

Los eventos exteriores $G_n$ son los de [05, (8)] con $a_n=\sqrt{n\Lambda}+\Lambda$. La comparación de pendientes [05, (10)] se mantiene hasta (2), incluido el índice $-1$. En el corredor de anchura $K\lambda M^{2/3}$, los errores por cambio de media divididos por $D$ son
$$
 O\big(n\sqrt\Lambda M^{-1/4}+n^2/M+n K M^{-1/3}\big)=O(a_n).
$$
Se usa $\sqrt n M^{-1/4}\le C M^{-1/24}$ y $\sqrt n K M^{-1/3}=o(1)$. Por tanto se mantienen las constantes de la prueba de [05, §4] y la herencia
$$
 \int_0^{M\lambda}\nu_z(G_{2n}\cap G_n^c)\,dz=O_A(\ell^{-A}).       \tag{4}
$$
Se sigue eligiendo el segundo umbral de tubo grande respecto del primero.

Sea $S_n=\mathbb E_n W$ y $S_n^E=\mathbb E_n(W\mid E)$ donde exista. En $G_n$ se tiene
$$
 |S_n|\le K p^2/n,\qquad
 \Pr_n(E^c)=O_A(\ell^{-A}),\qquad
 |S_n^E-S_n|=O_A(\ell^{-A}).                                     \tag{5}
$$
Se eligen los umbrales para la potencia de excepción que se requiera. Para la primera cota se mantienen **todos** los $0\le j\le n_0$ en la suma. Por [05, §5] se sacan las dos paredes a costo de potencia arbitraria, preservando el orden, de probabilidad $\ge1/n$. El evento de los $j$ ceros corresponde a $n-j$ en los conteos, a totales fijos. Cuando $n\ge n_0^3$, por la fórmula de $H_n$ y $n|H_n'|\le C H_n$ de esa nota y el cociente de factoriales,
$$
 \Pr_n(W_j=1)
   =v^j(1+O(K/n))+O_A(\ell^{-A}),\qquad
 v=\frac{n^2}{(n+X)(n+Y')},\quad |v-p|\le C p\sqrt{\Lambda/n}.
$$
En efecto la parte de una composición es $\prod_{l=1}^j(n-l)/(n+X-l)$, con error relativo $\le Cj^2/n$ frente a $(n/(n+X))^j$ cuando $j^2/n$ es pequeño. Si $n<n_0^3$ basta la cuenta de [05, (12)] porque $np=O(1)$ y $K$ puede absorber cualquier potencia fija de $n_0$. Al sumar se emplea
$$
 \sum_{j\ge0}g_p(j)v^j=\frac{(v-p)^2}{(1-v)^2},\qquad
 \sum_{j\ge0}|g_p(j)|v^j\le C p^2 .
$$
La cola después de $n_0$ cuesta menos que cualquier potencia. Esto evita el error $p^3$ de truncar después del índice dos. Para $E^c$ basta en la primera composición sin paredes la probabilidad de que las primeras $n_0$ entradas sean cero, a lo sumo $(C/D)^{n_0}$ si $n>n_0$, y cero si $n=n_0$ en $G_n$. Se paga un factor $n$ por el orden y el error arbitrario por las paredes. Dado $|W|\le K$ resulta (5).
### 4. Volumen de pivotes malos

Reforzamos la primera desigualdad de [05, (9)] a
$$
 p^2\int_0^{M\lambda}\nu_z(G_n^c)\,dz
       \le C_\alpha\ell^\alpha q\, n^{7/2} M^{-5/3}
             \qquad(\alpha>0).                                   \tag{6}
$$
Lo que se gana es un factor $n$. Se acota primero el volumen total de pivotes en tiempo a nivel $h$ fijo, sin restringir al mal tubo. Después se detecta su fallo en una malla temporal más gruesa.

Por [05, §§2 y 4], en un pivote $A_h(z)+C_h(z)\ge L-1$, y se puede exigir $|z-h\lambda|\le K\lambda M^{2/3}$ y [05, (10)] para $j=-1$ a escala $n_0$, también cuando se analiza un tubo más ancho. Así
$$
 A_{h-1}(z)+C_h(z)\ge L-KD .
$$
Las dos caras de esta última suma son independientes, en el corte de filas antes de $h$. Las celdas de longitud $\lambda$ del corredor que contienen algún punto de esta desigualdad tienen momentos polilogarítmicos de todos los órdenes. Es la prueba de [12, (7)] a tamaño de celda $\lambda$, con tolerancia $K D$. Se recuerda por qué sirve el tamaño. Se agrupan celdas hasta longitud $\lambda\lceil\Lambda^b\rceil\ll w_M$, se usa (MC3) en el perfil izquierdo y se lo sube en la celda gruesa en $\lceil 2KD\rceil+2$ mediante reparto de sus dos vecinas. El cociente binomial es acotado inferiormente tomando $b$ grande, y en las imágenes se recuperan las celdas elegidas a distancia de una unidad por la repetición sobre máximos de [01, §2]. Las dos vecinas caben por los márgenes. Subdividir de nuevo cuesta sólo un polilogaritmo. Se concluye por Markov que para cada $\alpha'>0$, simultáneamente en $h\in J$, el volumen en $z$ de estos pivotes regulares es $\le C_{\alpha'}\ell^{\alpha'}\lambda$ con excepción de potencia arbitraria. Las excepciones de (10) anteriores sólo se necesitan a corte fijo antes de integrar. Se puede retirar del cálculo su volumen esperado despreciable por Fubini.

Para un pivote en $G_n^c$ que pasa las pruebas de pendientes de [05, (10)], se conserva como en [05, §4] la existencia de un nivel $i$ entre $O(n)$ niveles, una brecha de las dos primeras líneas en una de las caras hasta o desde $i$ de tamaño $\le H_1=K D\sqrt n$, y el techo
$$
 Z_i(v)\le L\le Z_i(z)+H_1\qquad \text{en todo }v
$$
en el corte de las dos caras disjuntas apropiadas. Aquí $Z_i=A_i+C_{i+1}$ en el primer caso y $Z_i=A_{i-1}+C_i$ en el segundo. Se redondea $z$ en el corredor a paso $n\lambda$. Como $n\ll M^{2/3}$, en el nivel considerado se permanece en el corredor de [07, (MC3)]. En ambas caras las tasas de referencia se pueden tomar iguales a $\mu$ con error de tasa $O_{\log}(1/s_M)$, y los signos son opuestos. Así la brecha y el techo se conservan en el punto de malla tras aumentar $K$, por (MC3) en longitud $n\lambda$ y cancelación de tasas. Estas excepciones sí se quitan simultáneamente.

En cada punto y nivel deterministas de la malla, el precio conjunto de la brecha y el techo es $\le K(H_1/s_M)^7$ por la prueba de [05, §4] con [08, §4]. Se usa la brecha cúbica en la punta, y en cada semiventana característica el orden de tres líneas condicionado al orden del par, con costo $K(H_1/s_M)^2$. El techo se cobra después de retirar los pisos como allí. La razón $H_1/s_M\le K\sqrt n/M^{1/3}$ decrece como potencia en (2). Uniendo los niveles y los $\le K M^{2/3}/n$ puntos, la probabilidad de ese testigo para $h$ dado es
$$
 K n(M^{2/3}/n)(\sqrt n/M^{1/3})^7=K n^{7/2}M^{-5/3}.
$$
Se multiplica por la cota simultánea de volumen de pivotes en $h$, se suma sobre $h\in J$ y se usa $p^2 M\lambda\le C q$. Con $\alpha'<\alpha$ resulta (6). El cálculo no condiciona los perfiles al suceso pivote.
### 5. Suma de escalas

Si $M\le\ell^3$ basta [05, (N)] con la extensión de [11, §4] y el tamaño $O_{\log}(q M^{-1/3})=O_{\log}(\sqrt q)$ de la corrección lineal por [08, (2)]. Para $M\ge\ell^3$ el término inicial en $G_{n_0}^c$ cuesta en primera media por (6) y $|W|\le K$ a lo sumo
$$
 C_\alpha\ell^\alpha K q\,\ell^2 M^{-5/3}\le C_\alpha\ell^\alpha K\sqrt q .
$$
En $G_{n_0}$ se usa como en [05, §5] la proyección de $W$ sobre el exterior y la primera curva pasada. La acción sobre el test queda igual y el segundo momento en la fibra es $\le Kp^3$ por la cuenta de $W_2$ condicionado al pasado. Allí $E$ ya se cumple. Se paga $\le K M\lambda^2 n_0^3 p^3\le K' q$ en norma dual cuadrática integrada por el cambio a $S_{n_0}$.

Se telescopan los pesos $\mathbf1_{G_n}\mathbf1_E S_n^E$, definiendo $S_n^E=0$ en fibras sin masa de $E$. El primero coincide con $\mathbf1_{G_{n_0}} S_{n_0}$. Bajo la medida de pivotes restringida a $E$, los exteriores siguen anidados y
$$
 \mathbb E_{2n}(S_n^E\mid E)=S_{2n}^E .
$$
Por tanto la parte $\mathbf1_{G_{2n}}\mathbf1_E(S_n^E-S_{2n}^E)$ se cobra por (3). En $G_n$ el cuadrado de la diferencia allí es $\le Kp^4/n^2$ por (5). Fuera de $G_n$ se usa (4) y la cota bruta $K$, pagando los factores polinómicos con las potencias de excepción. El costo integrado en norma dual cuadrática es
$$
 K M\lambda\cdot \lambda n^2 p^4/n^2+O_A(\ell^{-A})
    \le K' q/\ell .
$$
No aparece el factor $n$ de la proyección anterior. El cambio de indicadores de $G_n$ a $G_{2n}$ cuesta en primera media, por (4)–(6),
$$
 C_\alpha \ell^\alpha K q\,n^{5/2} M^{-5/3}+O_A(\ell^{-A})
       \le C_\alpha\ell^\alpha K\sqrt q .
$$
Para la última desigualdad se usó $\sqrt q n^{5/2} M^{-5/3}\lesssim M^{35/24-5/3}=M^{-5/24}$. En la última escala el peso restante cuesta $\le K M\lambda p^2/n_*\le K'\sqrt q$. Se aplica [05, (2)] a los términos centrados y se suman las raíces de sus costos, añadiendo los términos de primera media y la martingala. Elegir $\alpha$ pequeño según $\epsilon$ prueba (1).

**Alcance.** El resultado es una primera media en una caja determinista. El término $p'(\lambda)(V_J-\lambda |J|)$ es aleatorio. Para $J$ igual a toda la altura formalmente se anularía, pero los argumentos de pivote usaron márgenes. Para obtener un resultado simultáneo hace falta conservar esa duración en cada transferencia y verificar que la suma de las duraciones en las piezas efectivamente utilizadas no introduce términos en los bordes.

---

<a id="capitulo-20"></a>

## [20] Costo individual, pisos con peso y decorrelación en todas las escalas

Extensión de [04, (E3)] a radios comparables con la altura y paso de esa estimación a una regla local. Se evita la pérdida debida a cobrar la separación de pisos sin exigir la omisión. Las diferencias entre radios de lectura sólo se suman en el cálculo de las medias contra tests.

### 1. Pisos en una omisión

Se considera una caja determinista de $M$ filas de Poisson independientes de tasa uno, $M\ge\ell^{1+c}$ con $c>0$ fijo, tiempo $M\lambda$ con $\lambda\asymp\ell$, tamaño a lo sumo polinómico fijo. Se usan $s_h=\sqrt\ell h^{1/3},\ w_h=s_h^2,\ q_h=h/\ell$, $D=\sqrt\lambda$. Para una fila $i$ con márgenes $\ge c_0M$ se usan la omisión $O_i$ por la canónica inferior, el costo individual $c_i$ y el último máximo privado $s$ de las dos caras $A,C$ como en [04, §§1–2]. $K$ permite potencias del logaritmo de la ventana que pueden cambiar en cada uso. Los fallos de potencia arbitraria se piden con margen suficiente para todas las uniones e integraciones.

Sea $H$ un radio temporal de orden al menos una potencia positiva, $H\le w_M\ell^{-\rho}$ con $\rho>0$ fijo. Escribimos $\mathcal P_H$ para el fallo de separación de las cuerdas y pisos de [04, (P)], con cualquier polilogaritmo fijo en el umbral. Entonces para cada $\epsilon>0$,
$$
 \Pr(O_i,\mathcal P_H)\le C_\epsilon\ell^\epsilon
                       \ell^{-1}\sqrt H/s_M .                      \tag{1}
$$
Si $H<\ell$, la propia (P) de [04] lo da porque $(\sqrt H/s_M)^4\le M^{-4/3}\le\ell^{-1}$. Para $H\ge\ell$, el fallo implica, salvo excepción arbitraria, una brecha de las dos primeras líneas libres de una de las caras $\le K\sqrt H$ en un punto de la malla determinista de paso $H$ en el corredor de $s$. En efecto el radio del corredor es $K w_M$ y [07, (MC3)] permite redondear el punto y conservar la brecha con el umbral aumentado. La desviación de la cuerda respecto del perfil se acota por el mismo módulo.

#### Reemplazar las últimas filas de una cara

Alrededor de $i$ tomamos una banda de $2n_0+1$ filas con $n_0=\lceil\Lambda^{12}\rceil$ como en [01, §2], y volvemos a muestrearla con relojes independientes, dejando las demás filas. En la cara izquierda se cambian las últimas $n_0$ filas. La lectura reflejada de la derecha tiene la misma descripción. Demostramos que una brecha $\le K\sqrt H$ en la malla anterior implica una brecha $\le K'\sqrt H$ en el **mismo sitio de la copia**, simultáneamente salvo excepción arbitraria en ambos entornos.

En ese sitio la caja de la cara tiene altura $\asymp M$, pendiente comparable y libre $L$. Por Greene hay dos cadenas disjuntas en marcas de peso total $\ge 2L-K\sqrt H$. Cada una tiene por tanto déficit $\le K\sqrt H$. Fijemos
$$
 h_0=\left\lceil\Lambda^B(n_0+\sqrt H/D)\right\rceil
$$
con $B$ grande fijo. Se tiene $n_0\le h_0=o(M)$, pues $\sqrt H/D\lesssim M^{1/3}$. Por [08, (2)] sus duraciones en las últimas $h_0$ filas son $\le C\ell h_0$. Se verifica la condición con $h_0^{-1/3}\sqrt{\Lambda+K\sqrt H/s_{h_0}}=o(1)$ tomando $B$ suficientemente grande. Se conservan los dos prefijos anteriores a las últimas $n_0$ filas. Si $v_1,v_2$ son las duraciones restantes respectivas, se tiene $v_1,v_2\le C\ell h_0$. En la copia se continúa cada cadena en una sola fila de las últimas $n_0$, distinta para cada una, por toda la duración que le queda. Son admisibles saltos de filas sin recoger marcas y ambas siguen disjuntas. La pérdida agregada es a lo sumo
$$
 K(1+\sqrt{\ell h_0})\le K' (D+\sqrt{D\sqrt H})\le K''\sqrt H .
$$
En efecto la cota superior del peso de cada cola se obtiene sumando en a lo sumo $n_0$ filas las desviaciones de cuentas en cualquier intervalo de longitud $\le C\ell h_0$, y la inferior de la nueva cola se obtiene en una sola fila. Sirve Chernoff en malla entera y monotonía, simultáneamente en los dos entornos. El último paso usa $H\ge\ell$.

El libre nuevo es a lo sumo $L+K D$, pasando una geodésica nueva al entorno anterior con el mismo argumento para una sola cadena. En este caso [08, (2)] directamente en las $n_0$ filas da duración $\le C\ell n_0$. Por la cota anterior del peso doble y Greene se obtiene la brecha afirmada, incluida la unidad de escalera. No se ha supuesto una desigualdad en sentido inverso para el entrelazamiento de las segundas líneas.

#### Cobro de la omisión

En la copia, el evento de brecha pequeña en alguno de los puntos deterministas de las dos caras tiene probabilidad
$$
 \le K(w_M/H)(\sqrt H/s_M)^3=K\sqrt H/s_M
$$
por [07, §3]. No se requiere ya localizar el último máximo en la copia. En el entorno original, salvo fallo arbitrario, la omisión obliga al ensayo de una sola fila de [01, §§2 y 5] en la banda elegida. Fijado el exterior, su probabilidad es $\le K Z/\ell$ con $Z$ la longitud de la lista exterior de celdas de entrada a esa banda. En efecto se usa la lista para una banda de altura polilogarítmica, con dos gradientes a cada lado en la llegada, umbrales constantes, costo por Mecke $K/\ell^2$ por unidad de tiempo y ventanas de longitud $K\ell$. Se entiende el ensayo con la localización y los requisitos de gradientes, sin imponer la regularidad del exterior dentro de la probabilidad. Los momentos de $Z$ de todos los órdenes son polilogarítmicos por [01, §2]. Se corta la lista en $\ell^{\epsilon/2}$.

El ensayo de la banda original y la brecha en la copia son independientes dados los relojes exteriores. Se retiran antes los eventos de regularidad conjunta usados para deducir ambas condiciones necesarias. Se aplica la cota condicional del ensayo, se integra la probabilidad de brecha en la copia y se agregan los errores. Esto prueba (1).
### 2. Decorrelación de un costo individual

Sea $\kappa_D$ la función de [03, (7)] evaluada en $\mu=1+1/D$. Para referencia, si $\Delta=|\lambda-\lambda'|/\ell$ y $A_0>0$ fijo,
$$
 |\kappa_D-\kappa_{\sqrt{\lambda'}}|
       \le K\ell^{-1/2}\Delta+O_{A_0}(\ell^{-A_0}),\qquad
 |\kappa_D-\kappa|\le C\ell^{-1/2}.                              \tag{2}
$$
En efecto el segundo enunciado es [03, (13)]. Para el primero en [03, (5)] se integra el módulo de la primera derivada sólo hasta $t=\ell^{2A_0+4}$, con costo $O_{A_0}(1+\log\ell)$, y se acotan ambas colas sin derivar por $O(\ell^{-A_0-2})$. En (7) de esa nota la raíz es suave y el denominador no se acerca a cero. No se ha integrado hasta infinito una mayorante que contiene $t^{-1}$.

Para todo $m$ con $\ell\le m\le c_0M/10$, y para cada familia de tests $Y_i$ de módulo $\le1$ legibles en la canónica y los relojes hasta la fila $i-1-m$, se tiene en cualquier conjunto determinista $\mathcal J$ con los márgenes de §1
$$
 \sum_{i\in\mathcal J}
  \big|\mathbb E[(c_i-\kappa_D\mathbf1_{O_i})Y_i]\big|
      \le C_\epsilon\ell^\epsilon q_M/s_m .                       \tag{3}
$$
Para esta cota se necesita que la contribución al error del fallo de pisos tras la selección en las ventanas de [04, §5] sea a lo sumo de orden $q_M/s_m$, incluso cuando $m$ es grande. La cota (1) a secas a radio máximo $H\asymp w_m$ da $q_M s_m/s_M$, que **no** es suficiente. La corrección es elegir el radio exigiendo a la vez la separación de los pisos, y cobrar el retorno con la brecha pequeña. Presentamos el detalle a continuación.
Denotemos por $G_i(W)$ la presencia en el último máximo privado $s$ de una brecha en alguna de las dos caras de tamaño $\le K\sqrt W$ (permitiendo un polilogaritmo fijo tan grande como se necesite). La prueba de (1) da
$$
 \Pr(O_i,G_i(W))\le C_\alpha\ell^\alpha
                      \ell^{-1}\sqrt W/s_M,                      \tag{4}
$$
pues para $W<\ell$ basta [04, (P)] con umbral mayor en la punta de cuerda. Se permiten ambos lados de la caída. Si $\mathcal R(a,u)$ es el retorno de [04, §4], para $a$ creciente como potencia y $a\le W\le w_m\ell^{-\rho}$ se tiene
$$
 \Pr(O_i,\mathcal R(a,u),G_i(W))
   \le C_\alpha\ell^\alpha
         \frac{(u+1)\sqrt W}{\ell\,s_M\sqrt a}+O_A(\ell^{-A}).
                                                                    \tag{5}
$$
En efecto se usa el desplazamiento de [04, (R1)] en las vecinas de la celda de $s$ de largo $a/4$. Se mantienen la omisión y $s$. Para un retorno futuro se sube el perfil $C$ y para uno pasado $A$. Si la brecha es la de la cara no modificada, queda fija. Si se modifica la primera línea de la cara de esa brecha, se conservan su piso y todo lo inferior, y la primera se sube en $\le\sqrt a$ en $s$. En las imágenes se tiene por tanto el evento de (4) con el polilogaritmo aumentado. La multiplicidad es $\le C(u+1)$ pues el máximo privado en la celda es afín en el reparto binomial y el máximo de los candidatos lejanos queda fijo en ese reparto. Se usan los candidatos con última marca lejana en el futuro y primera marca lejana en el pasado, además de los cruces sin visita. Cuando $u$ supera $\sqrt a$ se aplica (4) directamente. Los pesos binomiales y el número de imágenes se estiman como en [08, §4], con la restricción de piso. Ninguna condición de regularidad interior de la fuente se exige en la imagen.

En particular no hace falta conservar los relojes crudos de la cara cuyo perfil se sube. Para ver con detalle que se conserva $O_i$, en el privado se sube el máximo en el incremento $j$ y el conjunto de cruces óptimos se contrae sin perder el último. Los pesos de todas las visitas suben a lo sumo en $j$, pues sólo consultan esa cara en un extremo de la visita, y la exigencia estricta para una visita futura en [04, §2] se conserva. La fila privada y la otra cara no se tocan. El último cruce en la imagen distingue la celda en la suma de imágenes. La brecha de [04, (P)] en la fuente se cambió por la condición en el propio $s$ antes de variar la curva, usando (MC3) y su excepción de potencia arbitraria.

**Elección conjunta.** En [04, §§3 y 5] usamos la malla de radios con $\sqrt H_{\min}=\ell^\rho$, $\sqrt H_{\max}=s_m\ell^{-\rho}$ y cocientes de raíces sucesivas $\le\ell^{2\rho}$. Se elige el mayor que pasa el test (F) de esa nota **y** la separación de los cuatro pisos de §1. Esto se decide en los datos $\mathcal D_H$ de [04] con la marca privada y los dos valores $I(H)$ fijados. Se puede exigir la regularidad de los extremos de [04, (T)] en esos datos, pues sus fallos en el ambiente se pagan por la excepción arbitraria. La elección en la ley restringida a $O_i$ es medible antes de comparar los puentes, por el anidamiento de esos datos. El test del prefijo se prolonga como en [04, §3], sin condicionar las estimaciones de puentes a su regularidad interior. Al fallar todos los radios, en la escala mínima se paga [04, (R2)] o (4), de costo conjunto
$$
 \le C_\alpha K\ell^{\alpha+\rho}/(\ell s_m)
$$
por fila, usando $\Pr(O_i)\le K/\ell$ y $s_m\lesssim s_M$.

A radio elegido no se paga ningún fallo de pisos en [04, (E1)–(E2)]. Retirarlos y reponerlos en los datos separados cuesta una excepción de potencia arbitraria por [03, §3]. Para el radio máximo, la estimación (E1) sin ese sumando cuesta $K\Pr(O_i)/\sqrt H$. Para cada radio menor, sea $W$ el inmediatamente mayor. El fallo de (F) a ese radio da [04, (R2)–(R3)] con $b_W=K\sqrt W$ y se paga exactamente como en (E2). En el otro caso se tiene $G_i(W)$ en regularidad. Al repetir la prueba de (E2) se obtienen las cotas siguientes.

* Para el error $K/\sqrt H$ de [03, (8)] se multiplica por (4), a costo $\le C_\alpha K\ell^\alpha\sqrt{W/H}/(\ell s_M)$.
* El error $K/(1+j)$ con $j=J(H)$ se suma por niveles diádicos hasta $\sqrt H$. En $j\le u$ se tiene $\mathcal R(H/2,u+1)$ por la prueba de [04, (E1)] y se usa (5). Por encima de $\sqrt H$ basta el punto anterior.
* Si la palabra de prefijo que se retira es larga, hay un retorno a distancia $H/(10\Lambda^{C_2})$ con tolerancia polilogarítmica. Si al pasar del mínimo de la ventana al físico cambia una cola a umbral polilogarítmico, hay un retorno a distancia $H$ con esa tolerancia aumentada en uno. En ambos casos se usa (5), reponiendo los pisos antes de estimar en la ley original. El umbral polilogarítmico domina simultáneamente los costos individuales por la inserción de [01, §5].

En estas tres cuentas el precio por radio es a lo sumo $C_\alpha K\ell^\alpha(1+\sqrt{W/H})/(\ell s_m)$ más las excepciones. Los rangos de [04, (R2)–(R3)] para este $m$ sólo usan bloques de altura comparable con $m$ en las dos caras, con espacio por $m\le c_0 M/10$, y tolerancias $\le K\sqrt W\ll s_m$. La lectura local en el retorno corto está en la cara conservada del ensayo de disjunción. Los radios temporales son $\ll w_M,w_m$ con margen. Así se incluyen las alturas polinómicas y $m$ comparable con $M$. Se eligen $\rho,\alpha$ suficientemente pequeños según $\epsilon$ y se suman las filas, los radios y los umbrales como en [04, §5]. Resulta (3).
### 3. De las visitas globales a una misma regla local

Para un entero $u\ge\ell$, sea $\widehat c_i^{\,u}$ el costo individual entre dos marcas canónicas a lo sumo a $u$ filas de $i$, una de fila menor y la otra mayor, conservándolas y exigiendo una visita en $i$. Se usa cero si la canónica visita $i$. En otro caso se minimiza la pérdida de la sustitución, con tope $K_*$ que se asigna también a la falta de candidato. Fijamos por ejemplo $K_*=(\log(2+\ell))^{200}$, suficiente para las inserciones de [01, §5] a cualquier grado polinómico fijo tras aumentar $\ell$. Se usa el mismo tope en todos los radios. La regla es boreliana e invariante al trasladar el tiempo y sólo requiere los relojes y la canónica en esas filas. Para (6) se amplía el alcance de §1 a toda altura polinómica $M\ge\ell$. Si $i$ dista al menos $2u$ de las puntas en una caja determinista y tiene márgenes de proporción fija, entonces
$$
 \mathbb E|c_i-\widehat c_i^{\,u}|\le K/(\ell s_u).                \tag{6}
$$
Se repite la cuenta de [10, (8)] por fila usando [08, §5] en este rango ampliado. Una omisión tiene probabilidad $\le K/\ell$ y la inserción de [01, §5] da $c_i\le K_*$ salvo fallo arbitrario, pues hasta una marca a distancia temporal $O(\Lambda)$ se sacrifican marcas de $O(\Lambda^{12})$ filas por [08, (2)], con $O(\Lambda)$ marcas por fila. A ambos lados de $i$ se consideran la última marca común antes de esa fila y la primera después, con extremos ficticios si faltan. Si ambas son reales y están dentro del radio, el óptimo de una visita individual da entre ellas un candidato de costo $c_i$ por sustitución. Una discrepancia, salvo fallo arbitrario, exige una omisión y un arco de un óptimo individual que excede el radio en algún lado. En una banda determinista de altura comparable con $u$ a ese lado hay dos cadenas disjuntas en marcas de déficit polilogarítmico. Se usan [08, §§2–4] a escala $u$ con costo la omisión, de probabilidad $\le K/\ell$. La suma en la malla es polilogarítmica y $c_i\le K_*$ salvo la excepción pagada por momentos.

Fijemos $r$ diádico en $[\ell,\ell^2]$ y usemos todos los $h=2r,4r,\ldots,h_*$ hasta el mayor $\le\ell^{150}$. Sea
$$
 W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}.
$$
El puntaje es de módulo $\le K_*$ y no positivo. Para [12, (G)] se toma la banda de $9h$ filas con $i$ en su centro, redondeando la fila hacia abajo. Se puede situar la fila en el centro del bloque central de $h$ filas, de modo que $[i-h,i+h]$ quede en las $3h$ filas de lectura. El precio de (G) es
$$
 g_h=1/(\ell s_h).
$$
En efecto en los vértices de los recortes deterministas, con márgenes de más de $2h$ desde $i$, (6) da ese precio salvo un polilogaritmo. Se aplica (TRm) al módulo del puntaje, como en [10, (11)]. Se conserva la misma diferencia de costos entre marcas canónicas al coincidir en el tramo leído.

Escribamos $z_h(\lambda)$ para la media de [12] de ese puntaje, con precisión de (3) de dicha nota fijada por ejemplo en $\ell^{-200}$ antes del horizonte. Definimos
$$
 \varphi_r(\lambda)=-\sum_{2r\le h\le h_*}^{\text{diádico}} z_h(\lambda).
$$
Se tienen para cada $\alpha>0$
$$
 |\varphi_r(\lambda)|\le C_\alpha\ell^\alpha/(\ell s_r),\qquad
 \ell|\varphi_r(\lambda)-\varphi_r(\lambda')|
 \le C_\alpha\ell^\alpha(\ell^{-1/2}\Delta+\ell^{-100}) .           \tag{7}
$$
Se usa [12, (1), (3)] y $h^{1/3}/s_h=\ell^{-1/2}$, con suma logarítmica en el cambio de pendiente.

Para raíces de altura $M\le 2\ell^{120}$ en el rango de §1 y $r\ell^\gamma\le m\le c_0 M/10$ con $\gamma>0$ fijo, vale
$$
 \boxed{\ 
 \sum_{i\in\mathcal J}
 \left|\mathbb E\big[(\widehat c_i^{\,r}
       -\kappa_D\mathbf1_{O_i}-\varphi_r(\lambda))Y_i\big]\right|
       \le C_\epsilon\ell^\epsilon q_M/s_m .
 \ }                                                              \tag{8}
$$
En efecto sea $h'$ el mayor diádico de la lista con $h'\le m/100$. Se descompone
$$
 \widehat c_i^{\,r}-\kappa_D\mathbf1_{O_i}-\varphi_r
  = c_i-\kappa_D\mathbf1_{O_i}
    +(\widehat c_i^{\,h'}-c_i)
    -\sum_{2r\le h\le h'}(W_{i,h}-z_h)
    +\sum_{h'<h\le h_*} z_h
$$
con las sumas diádicas. Se usa (3) para el primer término, (6) para el segundo y la primera de [12, (1)] para la cola. Si $h\le m\ell^{-\gamma'}$ para $0<\gamma'<\gamma/2$, el test $Y_i$ puede leerse hasta $m/2$ filas antes de la banda de $9h$ y se aplica [12, (2)] con ese retardo redondeado, de precio
$$
 C_\alpha\ell^\alpha g_h s_h/s_m=C_\alpha\ell^\alpha/(\ell s_m).
$$
Para los otros tamaños de la suma centrada basta la cota de módulos en (6) y [12, (1)], a lo sumo $C_\alpha\ell^{\alpha+\gamma'/3}/(\ell s_m)$. Se eligen $\gamma',\alpha$ pequeños según $\epsilon$ y se suman los precios. Se trata de productos con un test por fila. No se ha reemplazado una suma física por la suma de los módulos de todas las discrepancias grandes en una caja aleatoria.

---

<a id="capitulo-21"></a>

## [21] Dos sumas canónicas con su duración efectiva

Se amplifican [18, (1)] y [20, (8)]. El término de duración del conteo se conserva al transferir a extremos móviles. La suma de costos locales se separa en indicadores de omisión y una diferencia centrada que sólo se prueba contra el prefijo.

### 1. Enunciados

En las ventanas polinómicas de [08], con los dos límites laterales y canónica inferior de últimos cruces, escribimos
$$
 p(\lambda)=(1+\sqrt\lambda)^{-2},\quad D=\sqrt\lambda,\quad
 d(\lambda)=\kappa p'(\lambda),\quad
 B(u)=1+\sqrt{q_u},\qquad q_u=u/\ell,\quad s_u=\sqrt\ell\,u^{1/3}.
$$
Se usa la ley de filas independientes de Poisson de tasa uno. Para un intervalo $J$ de $u$ filas en la canónica de una caja de pendiente temporal $\lambda\asymp\ell$, sea $V_J$ su duración y $N_J$ la cuenta de omisiones. La altura de la caja madre puede ser de cualquier grado polinómico fijo. Sean
$$
 \begin{split}
 A(J;\lambda)&=N_J-p(\lambda)u-p'(\lambda)(V_J-\lambda u),\\
 Z(J;\lambda)&=\sum_{i\in J}
     (\widehat c_i^{\,r}-\kappa_D\mathbf1_{O_i}-\varphi_r(\lambda)).
 \end{split}
$$
En la segunda línea se usan las definiciones de [20, §3]. Se pide que $J$ ampliado en $r$ filas de cada lado permanezca en la caja madre para leer $Z$. Para $A$ se permiten también extremos en el borde de la madre.

Para todo $\epsilon>0$, con $\delta>0$ suficientemente pequeño según $\epsilon$ y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$, se tiene simultáneamente para $1\le u\le\ell^6$
$$
 |A(J;\lambda)|\le C_\epsilon\ell^\epsilon B(u),\qquad
 |Z(J;\lambda)|\le C_\epsilon\ell^\epsilon B(u).                   \tag{1}
$$
Las excepciones son de potencia arbitraria y la primera cota no depende de $r$. En particular, para $J$ con márgenes de lectura, sea
$$
 a_r(\lambda)=\kappa_D p(\lambda)+\varphi_r(\lambda).
$$
Entonces en el mismo sentido
$$
 \left|\sum_{i\in J}\widehat c_i^{\,r}
       -u a_r(\lambda)-d(\lambda)(V_J-\lambda u)\right|
       \le C_\epsilon'\ell^\epsilon B(u).                         \tag{2}
$$
Además, en la caja auxiliar de [15, (1)] con $M_0=\lceil\ell^{120}\rceil$, para toda fila con márgenes de proporción fija,
$$
 \left|\mathbb E\widehat c_i^{\,r}-a_r(\lambda)\right|\le\ell^{-30}.
                                                                    \tag{3}
$$
Se distinguirá la hipótesis sobre el tamaño de $J$ en (1)–(2) del cálculo de una media en (3).

### 2. Cambios de pendiente

Si $u\ge\Lambda^{12}$, por [08, (2)] simultáneamente
$|V_J-\lambda u|\le K\ell u^{2/3}$ con $K$ polilogarítmico ajustable. Se puede aumentar la potencia del mínimo de $u$ si fuera necesario. Para $u$ menor se acota $V_J$ por la duración de un intervalo ampliado a ese mínimo o la de toda la madre si es más corta. Esto da $V_J\le K\ell$ en ese caso. Además por [08, (5)] se tiene $N_J\le C_\alpha\ell^\alpha(1+q_u)$ para toda $\alpha>0$.

En los grupos de tamaño $u$ que crece como potencia se compararán dos pendientes $\lambda,\lambda'$ con $\Delta=|\lambda'-\lambda|/\ell\le K u^{-1/3}$ y una duración como la anterior. El cambio de $A$ sobre las mismas marcas y cortes es $\le K q_u u^{-2/3}$, pues $|p''|\le C/\ell^3$ y el término lineal se cancela. En detalle, para $x=V_J/u$, se compara $p(\lambda)+p'(\lambda)(x-\lambda)$ y la tangente en $\lambda'$ por sus dos restos contra $p(x)$. El cambio de $Z$ es, por [20, (2), (7)] y la cuenta anterior, a lo sumo
$$
 C_\alpha K\ell^{2\alpha}\big[1+q_u\ell^{-1/2}u^{-1/3}\big]
     \le C_\alpha'K\ell^{2\alpha} B(u),                            \tag{4}
$$
pues $q_u/s_u\le\sqrt{q_u}$ hasta $\ell^6$. También $q_u u^{-2/3}\le\sqrt{q_u}$ en este rango. Esta verificación usa la duración del mismo tramo de la canónica, no la de otra geodésica con los extremos redondeados.

### 3. Primera media recuperada bajo (1) anterior

Fijemos $\eta\in(0,\min(1/100,\epsilon/2))$, un paso $d_0\in(0,\eta/100)$ y $\delta<d_0/10$. Supongamos (1) simultánea hasta longitud $u_0$, con pérdida $C\ell^\eta$. Es suficiente pedir esa cota con un valor fijo de $\eta$ durante toda la inducción. Para $\ell^{1+d_0}\le u\le u_0$ tomamos una caja **determinista** de $M$ filas con $u\ge M/2$, tira $J$ de longitud $u$ y márgenes $\ge c_0M$, $c_0>0$ fijo. La media del módulo de $A$ vale $\le C_\alpha\ell^\alpha B(u)$ para todo $\alpha>0$ por [18, (1)] con $M\le2\ell^6$. Para el otro término se tiene
$$
 \mathbb E|Z(J;\lambda)|\le C'\ell^{3\eta/4} B(u).                 \tag{5}
$$

En efecto, numerando las filas de $J$ consecutivamente, sea $X_i$ el sumando de $Z$, $P_j$ su suma hasta $j$, cero antes de empezar. La cota de omisión de [08, §5], el tope polilogarítmico en [20] y (7) de esa nota dan
$$
 \sum_{i=1}^u\mathbb E(|X_i|+X_i^2)\le K q_u .
$$
En [20, (7)] se puede elegir el exponente tan pequeño que $|\varphi_r|\le C/\ell$. Para $a=\ell^{2\eta/3}B(u)$ y $\Phi(x)=\sqrt{a^2+x^2}$ usamos la misma descomposición de Taylor que en [13, §2]. El precio de segundo orden es $Kq_u/a$. Se acota el primer orden por la suma de los módulos de las esperanzas de $X_i$ multiplicado por
$$
 T_{i,k}=\Phi'(P_{i-k})-\Phi'(P_{i-2k}),
 \qquad k=1,2,4,\ldots,\quad k<u.
$$
Se recorta este factor a módulo $C\ell^\eta B(k)/a$ por la hipótesis simultánea sobre las sumas de hasta $k$ filas en la misma raíz y $\|\Phi''\|_\infty\le1/a$. La diferencia se paga en esperanza por los topes y la excepción arbitraria.

Si $k\ge\ell^{1+2\delta}$ se toma en [20, (8)] $m=\lfloor c_1 k\rfloor$ con $c_1>0$ suficientemente pequeño según $c_0$. Las filas requeridas llegan a lo sumo hasta $i-k+r$ en la numeración de la tira. Se satisfacen los requisitos de lectura incluso en los bordes de $J$, con $m\ge r\ell^{\delta/2}$. Se usa el test recortado dividido por su cota. El precio total a este $k$ es
$$
 C_\alpha\ell^{\eta+\alpha}\,(q_u/a)\, B(k)/s_k.
$$
Para los otros $k$ se usa la primera media de $|X_i|$ y $B(k)\le 2\ell^\delta$, con precio $\le C K\ell^{\eta+\delta}q_u/a$. Como $B(k)/s_k\le C$ hasta $\ell^6$, al sumar los términos y añadir $a$ y el precio de segundo orden se prueba (5), tomando $\alpha<d_0$. No se multiplicó el test por ningún indicador del evento de truncamiento global.
### 4. Transferencia y amplificación

En la situación de §3, para celdas de extremos de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}\big(|A(J;\lambda_0)|+|Z(J;\lambda_0)|\big)
       \le C''\ell^{4\eta/5} B(u),                                \tag{6}
$$
donde se leen en la canónica entre $x,y$ **todos** los tiempos que entran en $V_J$. Para que sea un puntaje local incluso en los recortes, se busca en la tira ampliada en $r$ filas la primera marca recogida después de cada corte de borde, en el sentido de las filas. Si falta alguna, se puede usar cero para $A$. En el evento simultáneo de [08, (2)] se encuentran ambas, pues en un tramo de $r$ filas sin marcas se podría completar una subfranja con duración cero. La excepción se paga en el supremo por los topes polinómicos de cuentas de filas omitidas, tiempos de la ventana y reglas truncadas. Se usa (TRm) como en [13, §2], con pérdida polilogarítmica y [07, (B3)]. Cada recorte conserva márgenes proporcionales mayores que $r$, $u\ge M'/2$ para la altura recortada $M'$, y la pendiente de cada vértice cumple la hipótesis de (4) con $\lambda_0$. Se aplican §3 y (4) con $\alpha$ pequeño. Cambiar el parámetro en el **mismo** vértice no requiere conocerse los cruces de otra caja.

Para el inicio de la inducción hasta $u\le\ell^{1+3d_0}$ se usan (SP), las duraciones de §2 y $|X_i|\le K\mathbf1_{O_i}+C/\ell$. Dan (1) con exponente $\eta$, eligiendo la potencia de (SP) menor que $\eta/4$. Desde $u_0\ge\lfloor\ell^{1+3d_0}\rfloor$ se trata $u_0<u\le \min(\ell^{d_0}u_0,\ell^6)$. Se divide la tira en $b_0=\lceil2\ell^{d_0}\rceil$ grupos equilibrados de alturas $u_i\asymp u/b_0$ con $\ell^{1+d_0}\le u_i\le u_0$. Los grupos de los extremos se pagan por la cota anterior al costo $O(\ell^\eta b_0^{-1/2} B(u))$ pues $B(u_i)\le C b_0^{-1/2}B(u)$ en este rango. Se usan las duraciones auténticas de la madre. La aditividad de $A$ resulta de que las duraciones se suman exactamente, incluso si uno de los extremos es físico.

En los grupos interiores se toma una ampliación de $\lfloor u_i/4\rfloor$ filas a cada lado para la caja de (6). Las lecturas están dentro de ella. Se redondea la entrada a la tira a la malla unitaria y la pendiente de la madre a paso $\ell^{-P-3}$ con $P$ un grado que domina todos los tamaños. El costo agregado de redondear la pendiente en los puntajes es despreciable frente a $B(u)$ por (2) y (7) de [20], las cotas de §2 y el paso de malla. En concreto se puede usar la cota polinómica del número de filas y $V_J\le K\ell u$ en la tira, y sumar las discrepancias de ambos términos. El residuo $\ell^{-100}$ de [20] se aplica a $u\le\ell^6$. Como en [13, §3], fijados los datos redondeados, se cubre la entrada de cada ampliación en un radio $K w_u$, y la salida en un radio $K w_{u_i}$ dada la entrada. Se necesitan $\le K b_0^{2/3}$ pares de celdas de (6). Todo esto es simultáneo por [08, (2)]. Se usa herencia de la canónica entre los cortes de la ampliación.

Se toma en cada ampliación el máximo de los supremos de (6), recortado en $C_1\ell^\eta B(u_i)$. Para los términos reales ese tope basta por la hipótesis en la caja madre a tamaño $u_i$ y el redondeo de pendiente. Por (6) la suma de las esperanzas es $\le C K b_0^{5/3}\ell^{4\eta/5}B(u)=o(\ell^\eta B(u))$. El tope común es $C'\ell^\eta b_0^{-1/2}B(u)$. En cada clase módulo tres las ampliaciones tienen filas disjuntas, y los máximos recortados son independientes con los datos redondeados fijos. El argumento exponencial de [13, §3] da fallo $\le\exp(-c b_0^{1/2})$ para el umbral $\ell^\eta B(u)/6$ por clase. Se toma la unión polinómica como allí y se agregan los fallos simultáneos previos. Esto prueba la hipótesis en la altura siguiente y por iteración finita prueba (1).

Para (2), sumar los dos controles con factor $\kappa_D$ en el primero da el término de duración con coeficiente $\kappa_D p'$. Cambiarlo a $d$ cuesta por [20, (2)] y §2
$$
 K\big(1+\ell^{-1/2} q_u u^{-1/3}\big)\le K B(u).
$$
Se ajusta la potencia de entrada en (1) para obtener (2) con la pérdida pedida.

### 5. La caja auxiliar de gran altura

En $M=M_0$ probamos primero que para cada fila de márgenes $\ge c_0 M$,
$$
 \left|\Pr(O_i)-p(\lambda)\right|\le \ell^{-33}.                 \tag{7}
$$
Para ello se necesita una cota más débil que (1) en una tira central **determinista** de longitud $\lceil M/2\rceil$. En [18] se detiene en el mayor $n_*\le M^{1/3}$ de la lista. Todas las comparaciones de §3 y §4 de esa nota valen pues $n_*\le M^{5/12}$, y se suma la serie completa de $g_p$. El costo de martingala y los costos de energía de la fibra inicial y por escala dan $K\sqrt q$ en primera media, $q=M/\lambda$. El precio del mal tubo de inicio es $\le C_\alpha\ell^\alpha K q\ell^2 M^{-5/3}$ y los cambios de indicador cuestan $\le C_\alpha\ell^\alpha K q M^{5/6-5/3}$ por [18, §5]. Queda $Kq/n_*$ y la corrección lineal de tamaño $K q M^{-1/3}$. Con $\alpha<1$ y el número logarítmico de términos esto da
$$
 \big|\mathbb E N_J/|J|-p\big|\le\ell^{-37}
$$
para la mitad central y $\ell$ grande. Este argumento no extrapola el enunciado de [18] de error $\sqrt q$ más allá de su rango.

Para trasladar la media se usa [12] para el indicador de omisión en la fila central de una banda de $9\lceil\ell\rceil$ filas. Se tiene (G) con $g=1/\ell$ por [08, (6)]. Tomando el test uno y un retardo igual a una fracción pequeña fija de $M_0$, todas las probabilidades de omisión de la mitad central y las de las filas de márgenes $c_0 M_0$ difieren de la misma media en
$$
 C_\alpha\ell^\alpha \ell^{-1}(\lceil\ell\rceil/M_0)^{1/3}.
$$
Esto prueba (7).

Para usar [20, (8)] por fila observamos que su **prueba**, además de la conclusión agregada, da la cota $C_\alpha\ell^\alpha/(\ell s_m)$ individualmente para $Y_i=1$. En efecto en [20, §2] cada término de la prueba de (3) ya es $\le C_\alpha\ell^\alpha/(\ell s_m)$ en cada fila con esos márgenes, y en [20, §3] cada discrepancia tiene la cota por fila allí indicada. Se toma $m$ una fracción pequeña de $M_0$, admisible en [20, (8)]. Por (7) y la acotación de $\kappa_D$, se deduce (3).

**Regularidad del centro parcial.** Para $\Delta=|\lambda-\lambda'|/\ell$ se tiene por [20, (2), (7)] y las dos derivadas de $p$
$$
 \ell\left|a_r(\lambda')-a_r(\lambda)
                -d(\lambda)(\lambda'-\lambda)\right|
 \le C_\alpha\ell^\alpha
           \left(\Delta^2+\ell^{-1/2}\Delta+\ell^{-10}\right).
                                                                    \tag{8}
$$
En efecto se usa la expansión de $\kappa p$ y se cobra la variación de $(\kappa_D-\kappa)p$ por la diferencia de cada factor por separado. El módulo restante de $\varphi_r$ ya tiene la ganancia $\ell^{-1/2}$. La potencia de precisión de [20] se fijó antes del horizonte en [12].

---

<a id="capitulo-22"></a>

## [22] Visitas con sustracción de una función afín y separación de caminos

Lema para superar el umbral $9/11$. Se supone una cota centrada para las visitas **completas** hasta una altura. Se deducen controles para las visitas de intervalos con duración variable y la versión de [14] necesaria con esa sustracción. Se mantiene la ley de Poisson independiente por filas, y la simultaneidad en ventanas polinómicas de [08].

### 1. El costo que se restringe

Sean $3\le Y<6$ fijo, $\ell\le H_*\le\ell^Y$, $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $B_h=1+\sqrt{q_h}$. Las pendientes temporales se comparan con $\ell$ en compactos fijos ampliables. Usamos
$$
 p(\tau)=(1+\sqrt\tau)^{-2},\qquad d(\tau)=\kappa p'(\tau)<0,\qquad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.
$$
En particular $|d(\tau)|\le C\ell^{-2}$ y $|d'(\tau)|\le C\ell^{-3}$. Sea $v$ un centro determinista boreliano que cumple
$$
 0\le v(\tau)\le C/\ell,\qquad
 \ell|v(\mu)-v(\tau)-d(\tau)(\mu-\tau)|
 \le C_\alpha\ell^\alpha\rho((\mu-\tau)/\ell)
                      \quad\text{para todo }\alpha>0 .           \tag{A}
$$
Puede depender de $\ell$. Sea $0<\theta<\min(1/100,(1-Y/6)/20)$. Suponemos la estimación simultánea para toda altura $h\le H_*$ y toda caja de pendiente comparable $\lambda$,
$$
 |D_{\rm total}-h v(\lambda)|\le C_\theta\ell^\theta B_h.          \tag{D}
$$
La potencia de excepción se toma arbitraria. Si la estimación está disponible con cualquier pérdida de potencia, se puede elegir $\theta$ arbitrariamente pequeño en esta nota.

En un intervalo $I$ de filas, incluida la posibilidad de que sea vacío, para una cadena con tiempos de cruce fijados sea $V_I$ su duración efectiva, la suma de las duraciones de sus filas. Sea $E$ un subconjunto de las filas inicial y final de la caja que pertenezcan a $I$. Esas filas se cargan igual que las demás de $I$, pero quedan exentas de la visita obligatoria. Para una referencia $\tau$ definimos
$$
 C_\tau(I,V_I)=|I|v(\tau)+d(\tau)(V_I-\tau |I|),\qquad
 T_{I,E}^\tau=\min_\gamma\left\{\operatorname{def}(\gamma)-C_\tau(I,V_I(\gamma))\right\},
                                                                    \tag{1}
$$
exigiendo las visitas a $I\setminus E$. La pérdida es relativa al libre de la caja y se minimiza también en los cruces. Escribimos $T_I^\tau$ si $E$ es vacío y se pone $+\infty$ en inviabilidad. Los tiempos de corte usan los dos límites de cada marca. El mínimo se alcanza si hay un camino, pues al desdoblar los tiempos de la palabra finita en sus dos lados se trabaja en una unión finita de intervalos compactos ordenados, con proyección continua al tiempo real. El orden de las coordenadas es cerrado. Las cuentas son constantes en cada trozo entre marcas, incluidos los lados pertinentes. Así los problemas se reducen a poliedros compactos con objetivo afín y las variables son medibles. Las representaciones con varias filas de duración cero usan el mismo orden de lados.

Con los cruces de una partición conservados, las duraciones se suman por filas, y los términos $C_\tau$ se suman exactamente. En particular la restricción de un óptimo de (1) a una subfranja es óptima entre sus cruces, con los conjuntos intersecados y la misma referencia, por sustitución. Si $I$ comprende toda la caja y $E$ es vacío, la sustracción es constante en el problema. En ese caso $T_{\rm total}^\lambda=D_{\rm total}-h v(\lambda)$.

### 2. Visitas de intervalos a partir de (D)

En una caja de altura $h\le H_*$ y pendiente $\lambda$, para toda referencia comparable $\tau$, $\Delta=|\lambda-\tau|/\ell$, y $l=|I|$, se tiene simultáneamente
$$
 |T_{I,E}^\tau|\le
 C_{\theta,\alpha}\big(\ell^\theta B_l+\ell^\alpha q_l\rho(\Delta)\big)
                      \qquad(\alpha>0).                          \tag{2}
$$
Para $l=0$ el costo es cero. Las cuentas de escala que usaremos son
$$
 q_l(l^{-2/3}+\ell^{-1/2}l^{-1/3}+\ell^{-10}+\ell^{-5/2})
       \le C B_l \qquad(1\le l\le\ell^6).                         \tag{3}
$$
En efecto el segundo sumando es $q_l/s_l\le\sqrt{q_l}$ y el último se compara por $\sqrt{q_l}\le\ell^{5/2}$.

**Signo alto.** Imponemos los cruces libres en ambos extremos de $I$ y visitamos todas sus filas en esa subcaja. Si $l\ge\ell$, su pendiente $\mu$ cumple $|\mu-\lambda|/\ell\le K l^{-1/3}$ por [08, (2)]. El costo es $\le C_\theta\ell^\theta B_l+l v(\mu)-C_\tau(I,\mu l)$. Se aplica (A) con un exponente menor que $\min(\alpha,\theta)/4$, y (3). Si $l<\ell$, se amplía $I$ si hace falta hasta altura $\min(h,\max(l,\lceil\Lambda^{12}\rceil))$ conservando la restricción canónica en el exterior. Por [08, (2)] o por ser la caja completa, la pendiente es comparable. Se imponen todas las visitas en esa ampliación. El costo sin sustracción es $\le C_\theta\ell^\theta$, y como la duración total de la ampliación es $\le C\ell^2$, el módulo del término sustraído es acotado. En este rango se puede obtener cualquier pérdida $\ell^{\theta'}$ por [06, §2] y [08, (5)].

**Signo bajo.** Por $d<0$ se tiene siempre $C_\tau(I,V_I)\le C l/\ell$. Para $l\le 2\ell$ esto basta. Si $l>2\ell$ y el valor de una rival es negativo, su déficit bruto $b$ es $\le C q_l$. Pongamos $J=I\setminus E$. Es un intervalo de longitud $l'\ge l-2$ y $C_\tau(I,V_I)\le C_\tau(J,V_J)+C/\ell$. Por [08, (2)] en $J$ la pendiente $\mu=V_J/l'$ es comparable, pues
$$
 (l')^{-1/3}\sqrt{\Lambda+b/s_{l'}}\le K l^{-1/3}+C\ell^{-3/4}.
$$
Liberamos $J$ entre los mismos cortes. El déficit restante $b'\ge0$ es a lo sumo $b$, y $b\ge b'+D_{\rm total}^J$ por sustitución. Aplicando [08, (2)] otra vez, a la cadena liberada,
$$
 \Delta_J=|\mu-\lambda|/\ell
     \le K l^{-1/3}+C\sqrt{b'/(\sqrt\ell\, l)} .                  \tag{4}
$$
Así, por (D) y (A) con $0<\alpha'<\min(\theta,\alpha)/5$,
$$
 b-C_\tau(I,V_I)\ge b'-C_\theta\ell^\theta B_l
     -C_{\alpha'}\ell^{\alpha'}q_l\big(\rho(\Delta)+\rho(\Delta_J)\big)-C/\ell .
$$
El término de $\Delta_J$ que proviene del primer sumando de (4) cuesta $\le C_\theta\ell^\theta B_l$ por (3). El cuadrado del segundo da $C\ell^{\alpha'-3/2}b'$ y su contribución lineal satisface
$$
 C\ell^{\alpha'-1/2}q_l\sqrt{b'/(\sqrt\ell\,l)}
       \le b'/4+C'\ell^{2\alpha'}q_l\ell^{-5/2}.
$$
Se absorbe mediante (3) y $b'$. Esto prueba (2). Como consecuencia, cuando $\Delta\le K h^{-1/3}$ se tiene $|T_{I,E}^\tau|\le C_\theta\ell^\theta B_h$ para todo intervalo, aunque su longitud sea menor que $h$.
### 3. Separación con referencia común

Fijemos una canónica de una caja madre de pendiente $\lambda$, una franja de altura $h\le H_*$ y una rival óptima de (1) entre sus propios tiempos en esa franja, con referencia $\tau$ tal que $|\tau-\lambda|/\ell\le K h^{-1/3}$. Si son disjuntas en marcas, vale la conclusión simultánea [14, (1)] para $h\ge\ell^{19/10}$. Los polilogaritmos de proximidad pueden fijarse arbitrariamente. No es necesario suponer pendiente comparable para la rival en la franja original.

Para verificarlo revisamos los dos lugares de [14] que usaban el costo de visitas.

* En la base de [14, §4], la falta de la fracción requerida da dos cortes cercanos a los libres a distancia $\asymp h$ uno de otro. La pendiente de la subcaja rival es entonces la de la madre con error relativo $O_{\log}(h^{-1/3})$. En ella el déficit bruto es $\le C q_h+C_\theta\ell^\theta B_h$ por (2) y la cota superior de $C_\tau$. Este déficit dividido por $s_h$ decrece como potencia en $h\le\ell^2$. Se aplica la misma separación de [08, §3] y persistencia en la vecindad del corte.
* Para los nueve cortes de [14, (4)], sean $U$ la caja de la rival entre primero y último y $U_i$ las ocho cajas entre cortes sucesivos. Se respetan los lados de los tiempos de la rival. Las pendientes de todas difieren relativamente de $\tau$ en $O_{\log}(l^{-1/3})$, con $l$ la escala de los hijos de [14, §3]. Al liberar las ocho visitas **de los ocho tramos**, es decir, todas las exigencias en ellos, el déficit restante frente al libre de $U$ es exactamente
$$
 T_{I,E}^{\tau,U} -\sum_{i=1}^8 T_{I_i,E_i}^{\tau,U_i}.
$$
En efecto las restricciones son óptimas para (1) y las sustracciones se anulan al restar. Este déficit es $\le C_\theta\ell^\theta B_{\lceil l\rceil}$ por (2) y (3). Como $B_l/s_l\le C(\ell^{-1/2}+l^{1/6}/\ell)$ y $l\le\ell^Y$, es $\le s_l\ell^{-\chi/2}/2$ para algún $\chi>0$ fijo, por ejemplo $\chi=\tfrac12\min(1/3,1-Y/6)$. Esta es la única cota de proximidad de las visitas necesaria en la sustitución de los ocho tramos.

Los ensayos de [14, (2), (3), (6)] no requieren conocer duraciones ni referencia de la rival, sólo la pérdida de la cadena ya liberada y la proximidad de sus cruces. No se suma sobre referencias en las probabilidades. Se conserva la referencia al pasar a un hijo en la inducción de proporciones, y el requisito de proximidad se debilita cuando la altura decrece. La prueba de [14, §§3–4] da por tanto al menos $h\ell^{-\eta}$ cortes a distancia $\ge \ell^{-\eta}w_h$ para $\eta>0$ arbitrariamente pequeño. En particular esta separación vale cuando el costo local ordinario se refiere a visitas completas, pues asignar la sustracción en todas las filas no cambia el óptimo en una caja con tiempos fijos.
### 4. Imponer un corte

Sea una raíz determinista de $M$ filas de pendiente $\lambda$, un padre determinista en filas de altura $\ell^{1+c_1}\le H\le H_*$ para $c_1>0$ fijo, con dos hijos deterministas de altura $\ge c H$, $c>0$ fijo. En cada franja se usan los cruces de la canónica raíz. Para una referencia $|\tau-\lambda|/\ell\le K M^{-1/3}$ y el intervalo $I$ de visitas de la raíz se usa
$$
 X^\tau=T_{I_1}^{\tau,1}+T_{I_2}^{\tau,2}-T_{I_P}^{\tau,P}\ge0      \tag{5}
$$
con intersecciones con las franjas. La desigualdad es por concatenación y aditividad entre los cortes de la canónica. Se ponen cero los incrementos en inviabilidad de alguna de las tres cajas. Con la altura mínima indicada ello sólo sucede en la excepción arbitraria. El rango en altura es esencial para (8). No se exime ninguna fila en las tres cajas de (5).

Se tienen simultáneamente en las selecciones de tiempos canónicos, en el evento de las cotas de §2 y de regularidad,
$$
 X^\tau\le C_\theta\ell^\theta B_H .
                                                                    \tag{6}
$$
En efecto la pendiente de cada una de las tres cajas es próxima a la referencia con error relativo $\le K H^{-1/3}$ por [08, (2)]. En media para cualquier $\epsilon>0$,
$$
 \mathbb E X^\tau\le C_{\epsilon,\theta}\ell^{2\theta+\epsilon}
                \left(1+q_H/s_H\right).                           \tag{7}
$$
Si $I$ contiene al padre, $X^\tau$ coincide exactamente con el incremento ordinario $X$ de [10, (3)], y se tiene en ese caso
$$
 \mathbb E X\le C_{\epsilon,\theta}\ell^{2\theta+\epsilon} q_H/s_H .
                                                                    \tag{8}
$$
Para el incremento ordinario (6) y (8) no requieren fijar una referencia, pues se puede usar $\lambda$. (7)–(8) son uniformes en las elecciones deterministas indicadas.

#### Anclas y filas ya visitadas

Se repite la elección de anclas de [14, §5] para $\pi$ y un óptimo de (1) del padre. Se usa la menor escala diádica $h=H,H/2,\ldots$ con dos anclas a distancias en filas entre $c'h$ y $h$ del corte, admitiendo los extremos ficticios en la mayor, con $0<c'<\min(c/2,1/8)$. Se detiene en $[\ell^\zeta,2\ell^\zeta)$ con $0<\zeta<1/20$ incluyendo ese tamaño como mínimo de la búsqueda. El tramo interior entre anclas tiene altura $\asymp h$, incluye las filas de las marcas reales y excluye las propias marcas conservadas, como en [10, §2.1]. Por ser marcas de $\pi$ sus tiempos quedan encerrados entre los cortes contiguos de las filas correspondientes. Las pendientes entre anclas y a ambos lados del corte de $\pi$ difieren de la de la raíz en un error relativo $O_{\log}(h^{-1/3})$ por [08, (2)]. La canónica es libre en la caja central por sustitución.

En el tramo interior se cobran **todas** las filas del intervalo original que pertenecen a él, incluidas las dos filas de las anclas si correspondieran. Se eximen de visitas únicamente las que tienen marca real congelada. La rival restringida minimiza entonces (1) con ese $E$. Al variar el tramo, la duración cargada en las partes exteriores de las filas de las anclas no cambia. El término constante por fila que se asignó al tramo no depende tampoco de la sustitución. Por tanto las diferencias de costos entre dos elecciones del interior coinciden exactamente con las diferencias de los costos en el padre. No se retira la sustracción de una fila entera por el mero hecho de que ya tenga una visita. Una ancla ficticia conserva también su exigencia de visita.

Se imponen dentro de las anclas los dos óptimos para (1) con las exigencias y exenciones intersecadas y el cruce intermedio fijado al de $\pi$. Se prolonga con los dos tramos exteriores de la rival. Su costo, menos el anterior, acota el incremento de (5) por arriba. Es la diferencia entre la suma de los dos $T$ locales y el central, gracias a la aditividad del libre central en el cruce de $\pi$. Por (2) se obtiene
$$
 X^\tau\le C_\theta\ell^\theta B_h .                             \tag{9}
$$
Para $h<\ell$ se usa el tope de tamaño pequeño de §2, que vale también a alturas hasta $4\ell$ por [06, §2], (SP) y el costo de duración acotado entre esos tiempos.

#### Precio al liberar un segundo cruce

Si $h$ no es la escala mínima de la lista, en algún lado el tramo de distancias $0.6 c'h$ a $0.9 c'h$ no tiene marcas comunes. Se elige cualquier corte de ese tramo y se conservan los tiempos de la rival en las anclas y en ese corte. Sea $b$ el déficit bruto en el tramo central y $b'$ el que queda al liberar las dos partes entre esos tiempos. Por §2 y $d<0$,
$$
 b\le C q_h+C_\theta\ell^\theta B_h .
$$
Si $h<\ell$ basta $b'\le b\le C_\theta\ell^\theta$. Si $h\ge\ell$, las dos partes son de alturas comparables con $h$ y tienen pendientes comparables por [08, (2)] en el tramo central con déficit $b$. Se tiene en efecto
$h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$, por $q_h/(\sqrt\ell\,h)=\ell^{-3/2}$ y $B_h/s_h\lesssim\ell^{-1/2}+h^{1/6}/\ell$. Denotando por $\Delta'$ el máximo de las diferencias relativas de ambas pendientes respecto de $\tau$, se tiene por [08, (2)] para $b'\le b$
$$
 \Delta'\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Por la misma identidad de liberación de §3 con dos tramos y por (2),
$$
 b'\le C_{\theta,\alpha}
      \big(\ell^\theta B_h+\ell^\alpha q_h \rho(\Delta')\big).
$$
Tomamos $\alpha<\theta/5$. La absorción de §2 con (3) da
$$
 b'\le C_\theta'\ell^\theta B_h .                                \tag{10}
$$
Prolongando con las marcas congeladas y con $\pi$ en el exterior se conserva el cruce de la rival en la raíz, al mismo déficit $b'$ frente al libre. La pérdida de las visitas no aparece dos veces.

#### Ensayos y suma

En $h\ge\ell^{39/20}$ se aplica la separación de §3 antes de liberar, en el tramo sin marcas comunes, con márgenes en la raíz $\gtrsim h$. Se obtiene para cualquier $\eta>0$ pequeño una multiplicidad $\gtrsim h\ell^{-\eta}$ de cortes separados a distancia $\gtrsim w_h\ell^{-\eta}$. Cada uno da después de liberar un testigo de (10). Se aplica [08, (4)] a escala comparable con $h\ell^{-3\eta/2}$ en los $O(h)$ candidatos. La separación conserva margen de potencia en el cociente de déficits, por la elección de $\theta$ y tomando $\eta$ pequeño según $Y$. Multiplicando por (9) y dividiendo por la multiplicidad necesaria, el gasto por escala es
$$
 K C_\theta\ell^{2\theta+3\eta/2} B_h^2/s_h
      \le K C_\theta'\ell^{2\theta+3\eta/2}q_h/s_h .               \tag{11}
$$
En $\ell\le h<\ell^{39/20}$ se obtiene lo mismo usando la malla de [08, §3] con el déficit bruto, pequeño frente a $s_h$ como en [14, §5]. Los gastos suman hasta $H$ por la progresión de $q_h/s_h$.

En $h<\ell$ con visitas parciales, la condición de omisión usada en [14] podría fallar porque la duración cobrada cambia con el cruce. Para (7) basta el tope de (9) en estas escalas, sin usar probabilidad pequeña. Si todas las filas del padre están exigidas, el óptimo del padre lo es para el déficit ordinario, también al restringir entre las anclas con las visitas ya realizadas exentas. La sustracción del tramo completo es constante. De modo que $X>0$ exige una omisión de la canónica allí. Se cobra el número de omisiones a distancia $\le h+2$ del corte de división por [08, (4)] en cada lado del ensayo de separación, exactamente como en [14, §5]. Se usa $H\ge\ell^{1+c_1}$ para los márgenes de [01, §5]. El gasto en tamaños menores que $\ell$ es a lo sumo
$$
 K C_\theta\ell^{2\theta}(\ell^{-1+\zeta}+\ell^{-5/6})
       \le K C_\theta'\ell^{2\theta}q_H/s_H .
$$
En la mínima escala se cobró la sola omisión. Las excepciones de regularidad del incremento se pagan por momentos de las marcas y la magnitud polinómica de los términos afines. Tomando $\eta$ pequeño según $\epsilon$ y absorbiendo logaritmos concluyen (7)–(8).

### 5. Dependencia en (D)

La formulación (1) se usa para tener una estimación de visitas parciales que hereda la duración de cada testigo específico. En (7) la constante por corte podrá absorberse cuando $H\gtrsim\ell^3$. En los incrementos de lectura local usados para construir centros se necesitan sólo visitas completas y por eso se dispone de (8). Siempre se aplica este resultado en una altura en que (D) ya está disponible. Al comienzo del procedimiento, hasta $\ell^3$ se puede tomar directamente [14, (7)] con [16] en los incrementos ordinarios, sin anticipar (A).

---

<a id="capitulo-23"></a>

## [23] Jerarquía afín de costos completos

Se identifican la media finita de [15, (1)] y su término lineal en la pendiente a partir de los costos localizados de [21], las correcciones de [10] y los incrementos de [22]. Se preserva la duración de cada tira completa entre los cruces de la canónica.

### 1. Hipótesis y conclusión

La ley y las convenciones son las de [22, §1]. Sean $3\le P<6$ fijo, $R=2^{\lfloor P\log_2\ell\rfloor}$, $B_h=1+\sqrt{h/\ell}$, $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$. El valor $P$ en esta nota controla la altura de un bloque y no limita el grado de la ventana polinómica. Se usa un centro previo $v_0$ para el cual
$$
 |D_{\rm total}-h v_0(\lambda)|\le C_\alpha\ell^\alpha B_h
           \quad(1\le h\le R)                                    \tag{1}
$$
simultáneamente en las cajas comparables de **cualquier** ventana polinómica, con los cuantificadores de [08], para todo $\alpha>0$. Se supone [22, (A)] para $v_0$ con $d(\lambda)=\kappa p'(\lambda)$, $p(\lambda)=(1+\sqrt\lambda)^{-2}$. Hay una excepción de arranque. Si $P=3$, se permite tomar el centro $v^{(3)}$ de [16], con su módulo de [15, (3)] y el control [16, (1)] para intervalos hasta $R$. A ese tamaño $h^{2/3}/\ell\le\sqrt{q_h}$ y (1) es consecuencia de [16]. No se presupone (A) en este arranque.

Definimos $v_R$ exactamente por [15, (1)], incluso para $R>\ell^3$, con la misma raíz auxiliar de $M_0=\lceil\ell^{120}\rceil$ filas, tiempo $M_0\lambda$, bloque central de $R$ y recorte en $\ell^{10}$. Entonces para todo $\epsilon>0$
$$
 \begin{split}
 0\le v_R(\lambda)\le C/\ell,\qquad
 \ell|v_R(\lambda)-v_0(\lambda)|\le
            C_\epsilon\ell^\epsilon/\sqrt{q_R},                  \end{split}\tag{2}
$$
$$
\begin{split}
 \ell|v_R(\mu)-v_R(\lambda)-d(\lambda)(\mu-\lambda)|
   &\le C_\epsilon\ell^\epsilon
         \rho((\mu-\lambda)/\ell),\qquad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.                           \end{split}\tag{3}
$$
Para cualquier tira $J$ de $n$ bloques de $R$ filas consecutivos con $u=nR\le\ell^6$, entre los cruces de una canónica madre de pendiente $\lambda$ y con márgenes de al menos $R$ filas en la madre,
$$
 \left|\sum_{i=1}^n D_i^\pi(R)-u v_R(\lambda)
                 -d(\lambda)(V_J-\lambda u)\right|
        \le C_\epsilon\ell^\epsilon B_u .                        \tag{4}
$$
Es simultánea en las tiras y las cajas de las ventanas anteriores. La duración $V_J$ es la del tramo completo de esa misma canónica. En consecuencia (1) vale también con $v_R$ y se tiene el signo alto
$$
 D_{\rm total}\le H v_R(\lambda)+C_\epsilon\ell^\epsilon B_H
                    \qquad(1\le H\le\ell^6) .                    \tag{5}
$$

### 2. Los puntajes del telescopado

Tomemos $\delta>0$ arbitrariamente pequeño según las precisiones a conseguir, como en [21]. Sea $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$, que divide $R$. En cada bloque de $R$ filas se divide en mitades hasta el tamaño $r$. Se emplean las siguientes reglas con los mismos parámetros en todas las ventanas, incluida la auxiliar.

* En los bloques de $r$ filas usamos $F$ de [10, (7)] con $L_r=\ell^\delta q_r$ y con los costos individuales localizados en radio $r$ de [20, §3] y su tope polilogarítmico. Es la diferencia truncada entre el defecto de las visitas completas en el bloque y la suma de esos costos en sus filas. Es un puntaje de lectura en $3r$ filas. Se tiene [12, (G)] con $g_r=q_r\ell^{-5/6}$ por [10, (11)]. El redondeo diádico de $r$ sólo cambia constantes. Para todo $\delta>0$ fijo pequeño se tiene $\ell^{1+c}\le r\le\ell^{3/2}$ para algún $c>0$. El recorte no actúa salvo excepción arbitraria por [06, (3)] y (SP), usando exponentes menores que $\delta$.
* En los bloques de $h=2r,4r,\ldots,R$ se toma $X_h$ el incremento ordinario por imponer el corte de la mitad, exigiendo todas las visitas, con tope $L_h=\ell^\delta B_h$. Se usa la regla de [15, §2] con lectura de $3h$ filas, cero en ausencia de marca para leer algún cruce o en inviabilidad, y el incremento recortado en los demás casos. La regla es siempre no negativa. Se tiene [12, (G)] con $g_h=q_h/s_h$ y el tope no actúa salvo fallo arbitrario.

Para justificar la última afirmación, con (A) se aplican [22, (6), (8)] con $\theta$ arbitrariamente pequeño frente a $\delta$ y a la pérdida requerida en (G). La hipótesis (D) de esa nota se pide en el padre y cajas de altura menor o igual, cubiertas por (1). La altura de los padres es $\ge\ell^{1+\delta}$ y las condiciones de su §4 valen para los vértices de los recortes deterministas de una banda de $9h$ filas, usando la pendiente de la raíz en cada caso. El incremento ordinario no depende de esa elección de referencia. Se aplica (TRm) al puntaje recortado como en [15, §2]. La lectura es estrictamente interior por los márgenes de los recortes. La no actuación del tope sigue de (6) de [22] en la madre verdadera, junto con [08, (2)] para la disponibilidad de marcas. En el arranque $P=3$ se usa [14, (7)] con $B_h$ de esa nota igual a $\ell^\theta B_h$ de ésta para $h\ge\ell$, y [16, (1)]. La suma diádica cuesta $\le C_\alpha\ell^{2\theta+\alpha}q_h/s_h$ pues $B_h^2\lesssim q_h$ allí y el término de tamaños pequeños se absorbe para $h\ge 2r$. Para el tope en el arranque se usa [16] en padre e hijos y el módulo de [15, (3)], con $q_h h^{-1/3}\le\sqrt{q_h}$.

En esta jerarquía se tiene para todos los tamaños considerados
$$
 0<g_h\le L_h,\qquad
 L_h\le C\ell^{2\delta} B_h,\qquad
 g_h L_h\le C\ell^{2\delta} q_h,\qquad
 g_h h^{1/3}/q_h\le C\ell^{-1/2+\delta/3}.                         \tag{6}
$$
En efecto para $h>r$ se usa $B_h/s_h\le C$ hasta $\ell^6$, y en $r$ se tiene $q_r\asymp \ell^\delta$. Estas cotas hacen que el efecto de los incrementos en la pendiente sea de orden menor que el de los costos individuales.
### 3. Alcance en la caja auxiliar y comparación de centros

Primero demostramos (2). Usar (1) sólo en el bloque central de (2) de esta nota y tomar el módulo de su cambio de pendiente daría en general un término $q_R R^{-1/3}$ demasiado grande. Se usa la cancelación en una tira macroscópica de la raíz auxiliar.

En esa raíz se comparan los costos de cualquier par de bloques de $R$ filas con márgenes $\ge M_0/5$. Para ello se puede usar una regla de [12] que lee el déficit completo entre cruces canónicos con tope $\ell^{10}$, en las $3R$ filas como en [15, §2]. Se asigna el tope en inviabilidad. Por [08, (2)] las búsquedas de cruces fallan con probabilidad de potencia arbitraria. Se usa (G) con $g=\ell^{10}$ por el propio truncamiento y se aplica [12, (2)] con test uno y retardo $\lfloor M_0/20\rfloor$. Las esperanzas de los dos costos truncados difieren en a lo sumo
$$
 C_\alpha\ell^{10+\alpha}(R/M_0)^{1/3}+O_A(\ell^{-A})
     \le \ell^{-26}
$$
tomando por ejemplo $\alpha=1$. Esto incluye el bloque que define $v_R$.

Sea $U$ una tira de $N$ bloques completos de $R$ dentro de esos márgenes con $NR\asymp M_0$. Se aplica (1) a cada uno **por separado** en el entorno de la madre. Si $\mu_i$ es su pendiente, por [08, (2)] se tiene $|\mu_i-\lambda|/\ell\le K R^{-1/3}$. Por (A) y [22, (3)] el costo crudo en cada bloque vale
$$
 R v_0(\lambda)+d(\lambda)R(\mu_i-\lambda)
                         +O_\alpha(\ell^\alpha B_R).
$$
En el arranque $v_0=v_R$ por definición y no se necesita compararlos. En el caso general el error admite cualquier $\alpha>0$ y el tope no actúa fuera de la excepción arbitraria. En el promedio de los $N$ bloques, por [08, (2)] en la tira entera,
$$
 \frac1N\left|d(\lambda)(V_U-\lambda NR)\right|
           \le K q_R M_0^{-1/3}.
$$
Se integra la igualdad para el promedio truncado, pagando las excepciones por el tope y los tamaños polinómicos. La comparación de medias da $|R(v_R-v_0)|\le C_\epsilon\ell^\epsilon B_R$, como se requería. El tamaño $0\le v_R\le C/\ell$ también se obtiene directamente por (1) en la subcaja central y $v_0\le C/\ell$.

Para identificar la parte no lineal escribimos $z_r$ para la media de [12] del puntaje $F$ y $z_h$ para las de los $X_h$, $h>r$, con la precisión de [12, (3)] fijada antes del horizonte, suficiente para [13] y menor que $\ell^{-100}$ en el residuo. Se tiene
$$
 \left|\ell\left(
 v_R(\lambda)-a_r(\lambda)-\frac{z_r(\lambda)}r+
        \sum_{h=2r,4r,\ldots,R}\frac{z_h(\lambda)}h\right)\right|
       \le \ell^{-22}.                                           \tag{7}
$$
En efecto el costo del bloque central es la suma de los costos individuales de radio $r$, más la suma de los $F$, menos todos los incrementos de los nodos internos, salvo la excepción común de §2 de probabilidad arbitraria. Es el telescopado de [10, (3)] con visitas completas y extremos de la misma canónica. En la caja auxiliar los costos individuales tienen la media de [21, (3)] a error $\le\ell^{-30}$. Para cada uno de los $R/h$ puntajes del tamaño $h$ se usa [12, (2)] con test uno. La suma de errores en las unidades de (7) es a lo sumo
$$
 \ell^{-29}+
 C_\alpha\ell^\alpha\sum_h(g_h/q_h)(h/M_0)^{1/3}
 +O_A(\ell^{-A}).
$$
Con (6) esto prueba (7). En particular la elección de $\delta$ no afecta al centro físico.

Por [21, (8)] y (7), para demostrar (3) sólo queda el módulo de la suma de los $z_h$. Con $\Delta=|\mu-\lambda|/\ell$ es a lo sumo, en unidades de (7),
$$
 C_\alpha\ell^\alpha\Delta\sum_h g_h h^{1/3}/q_h+\ell^{-50}
 \le C_\alpha'K\ell^{\alpha+\delta/3-1/2}\Delta+\ell^{-50},
$$
por [12, (3)] y (6). Se pueden elegir $\alpha,\delta$ arbitrariamente pequeños según $\epsilon$, comparando siempre el mismo $v_R$. Esto da (3), también en el arranque.
### 4. La tira y el costo superior

En una tira de $u=nR\le\ell^6$ filas con los márgenes requeridos se hace el mismo telescopado, ahora en los propios relojes. Por [21, (2)] la suma de los costos individuales de radio $r$ es
$$
 u a_r(\lambda)+d(\lambda)(V_J-\lambda u)
                       +O_\alpha(\ell^\alpha B_u)
$$
simultáneamente, eligiendo $\delta$ pequeño en función de $\alpha$. A cada tamaño $h$ se aplica [13, (1)] a la tira de $u/h$ puntajes. La suma de ellos (con el signo correspondiente al telescopado) difiere en módulo de la suma de sus centros con esos signos en a lo sumo
$$
 \begin{split}
 C_\alpha\ell^\alpha
       [L_h+\sqrt{(u/h)g_h L_h}+(u/h)^{2/3}g_h]
 &\le C_\alpha'\ell^{\alpha+2\delta}(B_u+q_u/s_u)\\
 &\le C_\alpha''\ell^{\alpha+2\delta} B_u.
 \end{split}
$$
Se usó (6) y $q_u/s_u\le\sqrt{q_u}$ hasta $\ell^6$. La suma en las alturas y (7) con $q_u\ell^{-22}\le\ell^{-17}$ dan (4). Se elige $\alpha$ pequeño frente a $\epsilon$ y luego $\delta$ pequeño frente a $\alpha$. Las reglas tienen parámetros deterministas aun cuando se seleccionen los tiempos de las tiras.

Hasta $R$ la cota (1) para $v_R$ se sigue de (2) porque $q_h/\sqrt{q_R}\le\sqrt{q_h}$. Para $R<H\le\ell^6$ se usan bloques de $R$ y, si el último resto es no vacío, se junta al bloque previo y se divide en dos partes de tamaños entre $R/3$ y $R$, como en [15, §4]. Se usan los cortes de la canónica en estas fronteras. Para la tira de bloques enteros con márgenes de al menos $R$ se aplica (4). En las a lo sumo cuatro piezas restantes de tamaño $\asymp R$ se usa (1) ya con $v_R$, cambiando la pendiente de pieza a la de la madre por (3). Con $u$ ahora la longitud de esa pieza, y $V$ su duración, el costo se acota por
$$
 u v_R(\lambda)+d(\lambda)(V-\lambda u)+C_\alpha\ell^\alpha B_u ,
$$
pues [08, (2)] da $|V/(u\ell)-\lambda/\ell|\le K u^{-1/3}$ y se emplea [22, (3)]. Todos los términos lineales se suman a cero. La concatenación admisible da (5). No se deduce de este signo la precisión del costo al poder cambiar los cruces, que se estudia en la etapa siguiente.

---

<a id="capitulo-24"></a>

## [24] Iteración de la comparación bilateral hasta todo exponente de altura menor que seis

Se itera el cambio de centro de [23] y la cota de incrementos de [22]. El enunciado que se pasa entre etapas exige las visitas de **todas** las filas. Las visitas de un intervalo dentro de una caja se controlan al restar una función afín de su duración efectiva. La referencia se mantiene fija al cambiar los extremos de la caja en una prueba de primera media.

### 1. Una etapa

Se usan los relojes, los dos lados en los tiempos de corte y los cuantificadores simultáneos de [08, §1]. Escribimos
$$
 q_h=h/\ell,\quad B_h=1+\sqrt{q_h},\quad s_h=\sqrt\ell h^{1/3},\quad
 w_h=s_h^2,\quad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.
$$
Sean $3\le P<6$ y
$$
                  P<Y<2+2P/3 .                                   \tag{1}
$$
En particular $Y<6$. Usamos $R=2^{\lfloor P\log_2\ell\rfloor}$. Bajo las hipótesis de [23, §1], incluido su caso de arranque para $P=3$, se tiene con el centro $v=v_R$ dado por [15, (1)]
$$
     \boxed{\quad |D_{\rm total}-H v(\lambda)|
                    \le C_\epsilon\ell^\epsilon B_H ,
                  \qquad 1\le H\le\ell^Y .\quad}                   \tag{2}
$$
Aquí $\lambda$ es la duración por fila. Para cada compacto de $\lambda/\ell$ en $(0,\infty)$, cada $\epsilon>0$, cada grado de ventana polinómica y cada $A>0$ fijos, la excepción simultánea en todas las cajas tiene probabilidad $\le C_A\ell^{-A}$. El centro es boreliano, pues se toma la esperanza de un funcional acotado de la palabra y los tiempos de una caja determinista. Satisface [22, (A)] por [23, (3)] con $d(\lambda)=\kappa p'(\lambda)$, $p(\lambda)=(1+\sqrt\lambda)^{-2}$.

Por [23, (4)–(5)] se dispone de (2) hasta $R$, del signo alto hasta $\ell^6$ y de la estimación de tiras en los cruces canónicos, todo ello con pérdida arbitraria. Fijemos
$$
 0<\eta<\min\left(\epsilon/2,\ 1/100,\
         (1-Y/6)/100,\ (1+P/3-Y/2)/100\right) .
$$
Supongamos (2) con pérdida $\ell^\eta$ hasta $R\le H_0\le\ell^Y$. Así está disponible [22, (D)] con $\theta=\eta$ hasta $H_0$. Las hipótesis de ventana y ampliaciones de compactos se preservan pidiendo la afirmación para todo compacto y toda ventana a cada paso, en número finito.

### 2. Recuperación de una primera media sin la pérdida fija

Sea una raíz determinista de $M\le H_0$ filas de pendiente $\lambda$, $J$ un intervalo determinista de sus filas y $\tau$ una referencia determinista tal que $|\tau-\lambda|/\ell\le K M^{-1/3}$, siempre en compactos comparables. El factor $K$ permite cualquier potencia fija del logaritmo. Para $T_J^\tau$ de [22, (1)] se tiene para cada $\alpha>0$
$$
             \mathbb E(-T_J^\tau)_+\le C_\alpha\ell^\alpha B_M .
                                                                    \tag{3}
$$
En inviabilidad se usa cero para la parte positiva. En efecto $d<0$ implica $(-T_J^\tau)_+\le C q_M$ sin restricciones del ambiente. Para $M\le R$ se usa [22, (2)] con pérdida arbitraria, disponible a esa altura, junto con [22, (3)].

Para $M>R$ usamos el árbol de [16, §2]. Dejamos bloques sucesivos de $R$ filas, juntando un eventual resto al bloque previo y repartiendo el grupo final en dos hojas de tamaños en $[R/3,R]$. En cada división del árbol partimos el número de hojas por mitades redondeadas. La profundidad es $O(\log M)$, las proporciones de las dos ramas son $\ge 1/9$ y las alturas de los padres son $\gtrsim R$. Usamos como extremos los cruces de la canónica de la raíz. Intersecamos $J$ con las filas de cada nodo, siempre con la referencia $\tau$.

Sea $U$ la suma de los $T^\tau$ de las hojas. Entonces para $\alpha'>0$ arbitrariamente pequeño se tiene salvo fallo de potencia arbitraria
$$
                         |U|\le C_{\alpha'}\ell^{\alpha'} B_M .    \tag{4}
$$
Las hojas no tocadas por $J$ cuestan cero. Las parciales, las irregulares finales y las que no tienen márgenes de $R$ filas en la raíz son en número acotado. Cada una se controla por [22, (2)] con altura máxima $R$ y pérdida arbitraria. En efecto por [08, (2)] su pendiente verdadera dista de $\tau$ en a lo sumo $K\ell R^{-1/3}$. Queda una tira, posiblemente vacía, de longitud $u$ múltiplo de $R$ y con todas sus visitas exigidas. Sus $T^\tau$ se suman como la suma de los defectos completos menos $C_\tau$ de [22, (1)] para la duración $V$ de la tira. Por [23, (4)] basta pasar en esa sustracción de $\lambda$ a $\tau$. Por (A), $|d'|\le C\ell^{-3}$ y $|V-\lambda u|\le K w_u$, el cambio en módulo es a lo sumo, para $\Delta=|\lambda-\tau|/\ell$,
$$
 C_\beta\ell^\beta q_u\rho(\Delta)
       +C K q_u\Delta u^{-1/3}\le C_\beta'K\ell^\beta B_u .
$$
Se usó $\Delta\le K u^{-1/3}$ y [22, (3)]. Tomar $\beta$ y las pérdidas anteriores suficientemente pequeñas da (4).

Se tiene $U-T_J^\tau=\sum X^\tau$ en el evento de viabilidad de todos los nodos por [22, (5)]. La viabilidad es simultánea salvo fallo arbitrario por la del costo completo y la regularidad de las pendientes. Por [22, (7)] aplicado a los padres de altura $H\gtrsim R$, con $q_H/s_H\gtrsim\ell^{1/2}$ y las convenciones de truncamiento en inviabilidad de esa nota,
$$
 \sum \mathbb E X^\tau\le
       C_\eta K\ell^{3\eta}\frac{q_M}{s_R}
       \le C_\eta' K\ell^{3\eta+Y/2-1-P/3} B_M=o(B_M).             \tag{5}
$$
En cada generación $\sum q_H\le q_M$. El signo de la potencia final usa (1). En la excepción se paga $Cq_M$ para la variable original. Esto prueba (3) con $\alpha$ arbitrariamente pequeño aunque la hipótesis simultánea use $\eta$ fija.

**Extremos en celdas.** Sea $v_b=2^{-8}$ y $J$ el centro de $M$ filas tras dejar $\lfloor v_bM\rfloor$ filas en cada extremo. Para $\ell^2\le M\le H_0$ y un par de celdas deterministas de longitud $\le w_M$ con diferencia de centros $M\tau+O_{\log}(w_M)$ se tiene
$$
     \mathbb E\sup_{x,y}(-T_J^\tau(x,y))_+
                 \le C_\alpha\ell^\alpha B_M .                    \tag{6}
$$
Se mantienen fijos $J$ y $\tau$. Se verifica la segunda recursión de [02, §2, (C)] con [07, (B3)]. Liberar los bordes exteriores de la testigo entre sus mismos cruces con el interior conserva la duración en $J$. Cuando hay encuentros en ambos bordes con los flancos, el argumento de la esquina de [02] conserva entre encuentros **todos los tiempos de cruce** que delimitan $J$, sus visitas y su duración. El déficit no aumenta al trasladar la testigo a los extremos de la geodésica de vértices. Si falta un encuentro se retira el borde ensayado, con los mismos datos de $J$ en la restricción, y de nuevo el déficit no aumenta. Por hallarse los bordes fuera de $J$ no se usa cota de variación de una duración escogida por el entorno.

En cada recorte la altura está en $[M/2,M]$ y la pendiente verdadera dista de $\tau$ en $O_{\log}(\ell M^{-1/3})$. Se aplica (3) para los vértices deterministas, con pérdida menor que $\alpha/2$. Los supremos son medibles por la partición finita en lados de marcas de [22, §1], incluyendo las fronteras de las celdas. El ensayo ampliado de tres caminos del borde retirado es independiente de los relojes en que se evalúa el supremo residual. Así los coeficientes y la iteración de [02, §2] no cambian, con tope $C q_M$ y costo polilogarítmico en (3), lo que da (6).
### 3. Subida de altura y localización de los cortes

Sea $0<\delta<\eta/100$, $0<\alpha<\delta/10$. Consideremos una caja de altura
$$
               H_0<H\le\min(\ell^Y,\ell^\delta H_0).
$$
Se usan partes enteras al tomar alturas de fila. Para el signo inferior basta una cadena $\gamma$ que visita todas sus filas, de déficit $b<H v(\lambda)\le Cq_H$. Se divide en $N=\lceil2\ell^\delta\rceil$ bloques de alturas equilibradas, y cada bloque se separa en su centro de márgenes $\lfloor v_b M\rfloor$ y los dos bordes, donde $M$ es su altura. Se itera en los bordes hasta la generación
$$
                  J_*=\left\lceil\frac{4\delta\log\ell}
                                      {\log(1/v_b)}\right\rceil,
$$
que se deja como hojas enteras. La generación $j$ tiene $N2^j$ nodos de alturas $\asymp H\ell^{-\delta}v_b^j$. Así $2^{J_*}\lesssim\ell^{\delta/2}$ y la partición fina de centros y hojas tiene $O(\ell^{3\delta/2})$ piezas de alturas en $[L,H_0]$, $L=cH\ell^{-5\delta}\ge\ell^2$ con una constante $c>0$. Todo corte que se usará es frontera de esas piezas.

Se fijan **todos** esos cortes de $\gamma$ y se optimizan libremente los interiores de las piezas. Sean $b'$ el déficit del resultado en la raíz y $\Delta$ el máximo de las distancias de las pendientes de las piezas a $\lambda$ dividido por $\ell$. Primero por [08, (2)] y $b\le C q_H$,
$$
 \Delta\le K L^{-1/3}+C\sqrt{b/(\sqrt\ell L)}
           \le K L^{-1/3}+C'\ell^{-3/4+5\delta/2}=o(1).
$$
Esto justifica usar (2) a la altura anterior en las cajas entre los cortes efectivos. En cada pieza de altura $u$ y pendiente $\mu$ el déficit ahorrado al liberar es al menos $u v(\mu)-C\ell^\eta B_u$. Al sumar, los términos lineales de (A) centrados en $\lambda$ se cancelan porque las duraciones se suman exactamente. Resulta
$$
 0\le b'\le C\ell^{\eta+3\delta/2}B_H+
             C_\alpha\ell^\alpha q_H\rho(\Delta),\qquad
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}.                   \tag{7}
$$
La segunda desigualdad usa [08, (2)] para la cadena ya liberada, con $b'\le b$.

Por [22, (3)], $q_H\rho(K L^{-1/3})\le C K'\ell^{10\delta/3}B_H$. El cuadrado del segundo término de la última cota de (7), multiplicado por $C_\alpha\ell^\alpha q_H$, es $\le C_\alpha'\ell^{\alpha-3/2+5\delta} b'$. El término lineal cumple
$$
 C_\alpha\ell^{\alpha-1/2}q_H\sqrt{b'/(\sqrt\ell L)}
 \le b'/4+C_\alpha'\ell^{2\alpha+5\delta}q_H\ell^{-5/2}.
$$
Como $H\le\ell^6$, el último sumando es $\le C_\alpha'\ell^{2\alpha+5\delta}B_H$. De ahí
$$
               b'\le C'\ell^{\eta+8\delta} B_H,\qquad
               b'/s_L\le \ell^{-\chi}                            \tag{8}
$$
para algún $\chi>0$ fijo. En efecto $B_H/s_H\le C H^{1/6}/\ell$ en este rango y $s_H/s_L\le C\ell^{5\delta/3}$.

Por [08, (2)] aplicado a la nueva cadena, las duraciones de nodos, centros y hojas de altura $M$ difieren de $\lambda M$ en a lo sumo $K w_M$, y los cortes de cada prefijo no vacío quedan a distancia $\le K w_H$ de las posiciones lineales. Los prefijos considerados tienen al menos $L$ filas. Son los tiempos de la testigo original. La prueba de (8) precede a la selección de las celdas de (6).

### 4. Amplificación simultánea

Se redondean ambos tiempos de la raíz a enteros, con error $\le1$, y se toma como $\tau$ la pendiente de esos datos. Por (A) y [22, (3)]
$$
        |C_\tau({\rm total},\lambda H)-H v(\lambda)|
                       \le C_\alpha K\ell^\alpha B_H.             \tag{9}
$$
En un nodo $U$ con los cortes de la testigo, centro $J_U$ y dos bordes $U_1,U_2$, sea $V_U$ su duración. Se tiene
$$
 \operatorname{def}(\gamma|_U)-C_\tau(U,V_U)
    \ge T_{J_U}^{\tau,U}
       +\sum_{i=1}^2\left(\operatorname{def}(\gamma|_{U_i})
                                 -C_\tau(U_i,V_{U_i})\right).     \tag{10}
$$
Aquí cada déficit se refiere al libre entre los extremos de la propia restricción. Al liberar los bordes en $U$ el déficit baja en la suma de los déficits de los bordes, se conservan las visitas y la duración del centro, y los términos afines son aditivos. Análogamente la suma de déficits en los $N$ bloques iniciales no supera el déficit total.

En una hoja de altura $M$ el término final de la iteración está acotado inferiormente por $-C\ell^\eta B_M$ por (2) a altura $H_0$, (A), [22, (3)] y la proximidad de su pendiente a $\tau$ en $K\ell M^{-1/3}$. El mismo tope en módulo para el $T$ del centro de un nodo interno es consecuencia de [22, (2)] en su altura. En ambos usos la proximidad se acaba de obtener en §3. Como $M\ge L\gg\ell$, se tiene $B_M/B_H\lesssim\sqrt{M/H}$. Las hojas sólo cuestan en total
$$
  C N 2^{J_*}\ell^\eta \ell^{-5\delta/2} B_H
                       =o(\ell^\eta B_H).
$$

Fijados los tiempos enteros extremos, las filas y la altura de la raíz, se cubren los posibles extremos de cada nodo interno de altura $M$ por
$$
          K(H/M)^{2/3}\le K'\ell^{10\delta/3}
$$
pares de celdas de tamaño $w_M$. La entrada está en un intervalo de radio $K w_H$ y luego la salida en uno de radio $K w_M$ por (8) y la regularidad de duración. El máximo de los supremos de (6) en esos pares, truncado en $C_1\ell^\eta B_M$, se denota por $X_U$. Domina $(-T_{J_U}^{\tau,U})_+$ en los tiempos efectivos en el evento anterior. Su definición sólo usa los datos deterministas y los relojes de $U$. Por (6),
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+10\delta/3+\delta/2}B_H
         \sum_{j\ge0}(2\sqrt{v_b})^j
                     =o(\ell^\eta B_H/J_*).
$$
En cada generación las variables son independientes por filas, y el tope común es $C_2\ell^{\eta-\delta/2}B_H$. Por la estimación exponencial de [13, §3], cada suma por generación excede $\ell^\eta B_H/(3J_*)$ con probabilidad $\le\exp(-c'\ell^{\delta/2}/J_*)$. Esto admite la unión sobre todos los datos redondeados, las franjas y las generaciones. Se agregan los fallos arbitrarios comunes de las cotas previas. En (9)–(10) se obtiene
$$
                    b\ge H v(\lambda)-\ell^\eta B_H
$$
simultáneamente para los tamaños nuevos. No se condicionó a la cadena que elige los tiempos. El signo alto ya estaba disponible. Esto prueba (2) hasta la nueva altura con la misma pérdida fija.

### 5. Iteraciones y alcance

Se comienza en $H_0=R$ y se itera §§2–4 hasta $\ell^Y$ en número acotado de pasos, por ejemplo aumentando al menos por $\ell^{\delta/2}$ excepto al final. Eligiendo primero $\eta$ como en §1 se obtiene la pérdida arbitraria de (2). Se completa la etapa para toda ventana polinómica y toda pérdida antes de volver a [23].

Tomemos $P_0=3$ y $P_{i+1}=P_i+(6-P_i)/6$. Entonces $P_i<P_{i+1}<2+2P_i/3$, y $P_i\uparrow6$. La primera etapa usa el arranque de [23, §1] a partir de [16]. Para cada etapa siguiente, (2) de la precedente cubre el tamaño de bloque nuevo con el centro anterior, que ya satisface (A). Se aplica [23] en ese tamaño y se repite. Así para **todo $3\le P<6$ fijo** se dispone de [23] en $R_P$ y de (2) hasta todo $Y$ que cumpla (1). En efecto se puede detener la sucesión en cuanto su altura final cubre $R_P$, y usar el centro de esa etapa como previo para $P$. No se requiere un límite de las constantes al variar el número de pasos.

La prueba exige $Y<6$ en (8), en la separación de [22] y en la recuperación de la media (5). En $H\asymp\ell^6$ la razón $\sqrt{q_H}/s_H$ es de orden uno. Para estimar el defecto a mayor altura sin asegurar proximidad al libre en escala de fluctuaciones se estudiará por separado la curvatura global.

---

<a id="capitulo-115"></a>

## [115] Arranque directo de la iteración afín y pendiente de apoyo física

Se separan la comparación de leyes y la comparación en los mismos relojes. La segunda requiere insumos adicionales. Precisamos cuáles se usan de [01]–[24] para la pendiente y cómo se evitan las etapas intermedias de [15]–[16]. Para identificar la pendiente sólo se requieren estimaciones estrictamente por debajo de $\ell^6$.

### 1. Entrada y conclusión

Conservamos $v,\beta,\kappa,v_2$ de [114, §1]. Denotemos
$$
 B_h=1+\sqrt{h/\ell},\quad q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},
 \qquad p(\lambda)=(1+\sqrt\lambda)^{-2},\quad d(\lambda)=\kappa p'(\lambda).
$$
Los grados polinómicos, los compactos de $\lambda/\ell$ en $(0,\infty)$ y las potencias de excepción en las estimaciones simultáneas son arbitrarios y fijos como en [08, §1]. $D_{\rm total}$ es el déficit al imponer todas las visitas respecto del libre de la misma caja, infinito en inviabilidad.

La entrada que basta tomar de la vía de los mismos relojes es la siguiente consecuencia de [24, (2), §5]. Para $3<Y<6$ existe una función determinista $v_0$ de la pendiente, que puede depender de $\ell,Y$, para la cual valen
$$
 \begin{split}
 &0\le v_0(\lambda)\le C/\ell,\qquad x=(\mu-\lambda)/\ell,\\ &
 \ell |v_0(\mu)-v_0(\lambda)-d(\lambda)(\mu-\lambda)|
  \le C_\alpha\ell^\alpha(x^2+\ell^{-1/2}|x|+\ell^{-10}),
\\
 &|D_{\rm total}-h v_0(\lambda)|
          \le C_\alpha\ell^\alpha B_h\quad(1\le h\le\ell^Y).
 \end{split}                                                       \tag{1}
$$
La última cota es simultánea con excepción $O_A(\ell^{-A})$ para cada $A>0$. Todas valen para cualquier $\alpha>0$. No se requiere una misma función para varios $Y$, ni siquiera una misma función para varias pérdidas $\alpha$ si se satisfacen ambas estimaciones conjuntamente.

De (1) y los resultados de la comparación de leyes se deduce para cada $\epsilon>0$, uniformemente en las pendientes comparables y en cualquier elección de apoyos,
$$
 \boxed{\qquad
    b_\lambda=1+\lambda^{-1/2}-\kappa p'(\lambda)
                      +O_\epsilon(\ell^{-5/2+\epsilon})
              =1+\lambda^{-1/2}+\kappa\lambda^{-2}
                      +O_\epsilon(\ell^{-5/2+\epsilon}).
 \qquad}                                                          \tag{2}
$$
Además (1) sigue valiendo para **el centro físico $v$** si se sustituye $\ell^{-10}$ por $\ell^{-5/2}$ en el módulo y se permite todo $h\le\ell^6$. El control más allá de esta altura se da en §4.

### 2. Acceso a (1) desde la estimación con dos términos

Se puede usar directamente [24, §5] con su arranque original. Damos una vía alternativa que utiliza de [06, (3)] sólo la estimación para las visitas completas. Para los demás ingredientes se necesitan [10], [12]–[14], [18], [20]–[22], incluidas las entradas señaladas allí. Del paso de [05, (N)] a $M\le C\ell^3$ en [18, §5] se usa el argumento de [11, §4]. De [15] se conservan las definiciones de las reglas locales y de la media y la partición determinista, de [16] únicamente la definición de un árbol. Ninguna conclusión de comparación de [15]–[16] hace falta para esta variante.

Tomemos $P=8/3$, $R=2^{\lfloor P\log_2\ell\rfloor}$. Para $h\le R$,
$$
     \frac{h\ell^{-11/6}}{\sqrt{q_h}}
                        =\sqrt h\,\ell^{-4/3}\le1 .
$$
Así [06, (3)] da [23, (1)] con $v_0=v_2$. Éste satisface [22, (A)], pues $v_2'(\lambda)-d(\lambda)=O(\ell^{-5/2})$, $|v_2''(\lambda)|=O(\ell^{-3})$ y $0\le v_2(\lambda)\le C/\ell$. Para fijar la altura máxima $H_*$ en [22] se puede tomar allí $Y=3$ sin pedir (D) más allá de $R$. Se aplica el caso ordinario de [23], con los siguientes alcances de su demostración.

* En [23, §2] el $r$ diádico de orden $\ell^{1+\delta}$ divide $R$. Los incrementos completos se leen a alturas de $2r$ a $R$ y se estiman por [22, (6), (8)] a tope $H_*=R$. Las reglas de los bloques pequeños, sus estimaciones de media por [10, (11)] y la transferencia a celdas no usan un mínimo para $P$ aparte de $R\ge r$. En [23, (6)] sólo se usa $h\le\ell^6$ para $B_h/s_h$ a esas alturas.
* En la raíz de $\lceil\ell^{120}\rceil$ filas, [23, §3] compara por [12, (2)] las esperanzas de los bloques truncados de tamaño $R$ sin usar (D) en la madre. La comparación de $v_R$ con $v_0$ emplea (A) en cada bloque y [22, (3)] con $l=R$. El residuo por duración macroscópica, en promedio por bloque, es $\le K q_R\ell^{-40}$. El telescopado de la media y su variación usan [21, (3), (8)] y [12, (2)–(3)] sólo en tamaños $\le R$. Reducir $R$ mantiene todos los márgenes en la raíz auxiliar.
* En [23, §4] los tamaños en [13, (1)] cumplen $u\le\ell^6$, $h\le R$, también para una tira más larga que $R$. Se usa la cota de [21, (2)] hasta $u$ sin una hipótesis previa de visitas completas a esa altura. Las piezas de borde se calculan con [23, (1)] ya transferida a $v_R$ en alturas de $R/3$ a $R$. Resultan [23, (2)–(5)] sin recurrir a la excepción de arranque.

Ahora se puede aplicar la demostración de [24, §§1–4] con $Y=7/2$ y este $P$. Las modificaciones se reducen a los siguientes exámenes de tamaños.

* El margen $1+P/3-Y/2=5/36$ es positivo. En [24, §2] el árbol tiene padres de altura $H\gtrsim R$ y $q_H/s_H\gtrsim\ell^{5/18}$ en lugar de $\ell^{1/2}$. Basta que domine uno para absorber el término constante de [22, (7)]. La potencia al final de [24, (5)] es $3\eta-5/36<0$ con la elección de [24, §1]. En los vértices de [24, (6)] de altura $\le R$ se usa la cota del paso previo y en los mayores el árbol.
* En [24, §3] la altura inferior $L=cH\ell^{-5\delta}$ sigue siendo al menos $\ell^2$ por $H>R$ y $\delta<\eta/100$. En (7)–(8) sólo importa además $Y<6$. En [24, §4] los topes en los nodos se toman a alturas entre $L$ y $H_0$, donde $H_0$ es la altura ya alcanzada, comenzando en $R$. Los exponentes $\alpha+10\delta/3+\delta/2<\eta$ y $\delta/2>0$ no dependen de $P$. La ampliación de compactos y el número acotado de pasos se mantienen al fijar $\eta,\delta$.

Así se tiene (1) hasta $\ell^{7/2}$ con el centro de esta etapa. Desde ahí se puede usar la iteración de [24, §5] con $P_0=3$ y la **hipótesis ordinaria** en [23], pues ya están disponibles tanto (A) como (D). Esto da (1) para todo el rango indicado. Las derivaciones siguientes también se leen exclusivamente bajo (1).

### 3. Eliminación del centro auxiliar

Fijemos $0<\delta<1$ y tomemos $Y=6-\delta$, $m=\lfloor\ell^Y\rfloor$. Por (1) en una caja de $m$ filas y duración $m\lambda$ determinista, con piso cero en las visitas como en [67, §1],
$$
 \left|\mathcal D_m(m\lambda)/m-v_0(\lambda)\right|
                        \le C_{\alpha,\delta}\ell^{-7/2+\delta/2+\alpha}.
$$
En efecto $B_m/m\asymp\ell^{-7/2+\delta/2}$ y en las excepciones usamos Cauchy–Schwarz con el total de marcas y $m v_0$ como en [114, §1]. El centro puede usarse en la misma orientación de las filas por la invariancia en ley de la condición de visitas completas, con extremos deterministas. Por [67, (1)] y [72, (1)] la diferencia entre esa media por fila y $v(\lambda)$ es $O_{\alpha,\delta}(\ell^{-4+2\delta/3+\alpha})$ para $0<\alpha<1/2$. Puesto que $\delta<1$,
$$
               |v(\lambda)-v_0(\lambda)|
                       \le C_{\alpha,\delta}\ell^{-7/2+\delta/2+\alpha}.
                                                                    \tag{3}
$$
Es una cota determinista uniforme en $\lambda$ por uniformidad de las medias puntuales. Usando la primera parte de (1) y (3) en dos pendientes, eligiendo $\delta,\alpha$ pequeños según $\epsilon$,
$$
 \ell |v(\mu)-v(\lambda)-d(\lambda)(\mu-\lambda)|
 \le C_\epsilon\ell^\epsilon
             (x^2+\ell^{-1/2}|x|+\ell^{-5/2}).                   \tag{4}
$$
En (4) tomemos $\mu=\lambda+\ell^{-1}$. Al dividir por el incremento de pendiente se acota la diferencia del cociente incremental de $v$ con $d(\lambda)$ por $C_\epsilon\ell^{-5/2+\epsilon}$. Por [64, (2)] con $H=3$ y [72, (1)] dicho cociente difiere de $1+\lambda^{-1/2}-b_\lambda$ en a lo sumo $C_\alpha\ell^{-3+\alpha}$. Concluimos (2) usando $p'(\lambda)=-\lambda^{-1/2}(1+\sqrt\lambda)^{-3}$. El uso de (4) es a un incremento determinado, sin derivar su resto.

Para uso posterior conviene registrar la consecuencia sin término constante. Por concavidad, $g$ es localmente absolutamente continua y diferenciable casi en todo punto del interior de su dominio, con derivada dada allí por el apoyo único. Así (2) se puede integrar a lo largo del intervalo de las dos pendientes. Con $v'_*(\lambda)=1+\lambda^{-1/2}-b_\lambda$, $|d'|\le C\ell^{-3}$, obtenemos
$$
 \left|v(\mu)-v(\lambda)-v'_*(\lambda)(\mu-\lambda)\right|
  \le C_\epsilon\ell^\epsilon
                 \big(\ell^{-3}|\mu-\lambda|^2+
                               \ell^{-5/2}|\mu-\lambda|\big).      \tag{5}
$$
Esto vale también para dos apoyos distintos en un mismo punto si se usa uno de ellos en la expresión. No concluye diferenciabilidad en todos los puntos.

### 4. Defecto exacto a cualquier altura polinómica

En las ventanas polinómicas y las pendientes comparables de §1, con probabilidad $\ge1-O_A(\ell^{-A})$ se tiene simultáneamente
$$
 \begin{split}
    |D_{\rm total}-h v(\lambda)|
      +\sup_{S\le G\le F}|L_h-B^{G,{\rm raw}}-h v(\lambda)|
      \le C_{\epsilon,A}\ell^\epsilon \min\{B_h,s_h\}.            \end{split}\tag{6}
$$
Aquí $L_h$ y el reinicio son de la misma caja y se usa la orientación original de [59, §1]. Incluimos cualquier lado de los extremos en el libre y las visitas, y los dos redondeos de [59, §2] y los desplazamientos de las puntas de tamaño $\le B_0\log(2+\ell)$ con $B_0$ fijado antes del supremo en los crudos, manteniendo la duración de referencia $h\lambda$.

Primero usamos (1) y (3) hasta $h=m$. Allí $h\ell^{-7/2+\delta/2}\le\sqrt{q_h}$ y $B_h\le C s_h$. La orientación de lectura de los relojes de (1) se puede invertir en tiempo y filas en toda la ventana si hace falta, lo que preserva los máximos de las cadenas libres y con todas las visitas. Para $h>m$ en toda la ventana basta [74, (3)] con pérdida $\alpha$ para las dos leyes puras. Al restar, la cota es $C\ell^\alpha s_h$. Como $s_h/B_h\le\ell h^{-1/6}\le C\ell^{\delta/6}$, se obtiene (6) eligiendo $\alpha+\delta/2<\epsilon$. Esto completa también el control con el centro físico hasta $\ell^6$ sin una estimación de separación en la altura crítica.

En estas cotas se pueden tomar primero extremos cerrados. Para extremos modificados en el libre tomamos su propio par de tiempos y lo encerramos en caso de lado abierto por extremos interiores y exteriores sin marcas a distancia arbitrariamente pequeña, disponibles por finitud local. Tanto en el libre como en las visitas, si se desplazan simultáneamente las dos leyes al mismo intervalo con duración cambiada en $O(\log(2+\ell))$, aplicamos la cota simultánea de defecto a esa caja. Al cambiar de nuevo el centro por el original el costo es $O(\ell^{-2}\log(2+\ell))$ por (2). En el libre cambiar solamente los lados cuesta a lo sumo dos marcas. Las visitas completas y todas las alturas originales de OSBD en **cualquiera** de las versiones de esas puntas distan entre sí en $O_A(\log(2+\ell))$ por [59, (4)] y [61, (1)], usando el intervalo que las contiene y el interior común con puntas estrictas. Esto permite en particular desplazar el libre sin las visitas, y viceversa, por triangulación con la cota de defecto en la caja desplazada. Los términos logarítmicos se absorben con pérdidas inicialmente menores. No se ha supuesto que una cadena libre pueda recoger sólo un número logarítmico de marcas al darle una franja temporal adicional en un número grande de filas.

La cota con el mínimo en (6) extiende al defecto con centro físico la precisión difusiva por debajo de la escala crítica. Para $h\gtrsim\ell^6$ no afirma que el defecto centrado sea pequeño en unidades $s_h$.

---

<a id="capitulo-116"></a>

## [116] Campos conjuntos hasta el exponente 6/7 y umbral de la pendiente libre

Consecuencia de [115, (2), (5)–(6)] bajo las entradas que allí se especifican. Aquí se usan los mismos relojes para comparar las observaciones de OSBD y del libre de Poisson. El único paisaje en la afirmación conjunta se obtiene del acoplamiento físico de [87]. La extensión al exponente $6/7$ es respecto de la prueba por productos intermedios de [109]–[110].

### 1. Dos perfiles de prueba

Fijemos $R_0\ge1$ y $\nu\ge1$. En las mismas $1\le m\le\ell^\nu$ filas de Poisson consideremos las puntas $u=x$, $v=m\ell+y$, $|x|,|y|\le R_0 w_m$, $w_m=2\ell m^{2/3}$. Pedimos $4R_0m^{-1/3}\le1/2$ salvo que se use sólo $(0,0)$, donde basta $m\ge1$. Sea $s_m=\sqrt\ell m^{1/3}$ y $B_m=1+\sqrt{m/\ell}$. Definimos
$$
 \begin{split}
  X(x,y)&=L_m(u,v)-m a_0(\ell)-\beta(y-x),\\
  Y(x,y)&=K_m^0(u,v)-m g(\ell)-b_\ell(y-x).
 \end{split}
$$
Se admite en $Y$ la altura de OSBD con piso cero y cualquier perfil entre semilla y plano. En cada caso también se pueden usar perturbaciones de las puntas de tamaño $\le B_0\log(2+\ell)$ con $B_0$ fijado antes del supremo y las inclusiones de [115, (6)], manteniendo los centros indicados.

Para cada $p\ge1$ fijo y $\epsilon>0$,
$$
 \left\|\sup_{x,y}|X(x,y)-Y(x,y)|\right\|_p
          \le C_{\epsilon,p,R_0,\nu}\ell^\epsilon\min(B_m,s_m).   \tag{1}
$$
En el supremo se incluyen las selecciones permitidas. La misma cota rige simultáneamente con excepción de potencia arbitraria para las versiones sin piso, ajustando la constante según la potencia. En particular, se tiene (1) para el módulo de la diferencia de los máximos contra cualquier mismo par de perfiles de prueba de [109, §1], incluso perfiles de máximos reales seleccionados con los relojes. Se entiende el supremo si en alguna convención no se alcanza el máximo, y se usa un mayorante medible simultáneo.

En efecto sea $\lambda=(v-u)/m$, de modo que $|\lambda-\ell|\le4R_0\ell m^{-1/3}$. Por [115, (6)] basta acotar
$$
      m|v_{\rm def}(\lambda)-v_{\rm def}(\ell)
                        -(\beta-b_\ell)(\lambda-\ell)|,
$$
donde $v_{\rm def}=a_0-g$ denota la función $v$ de [115]. Si $m\le\ell^6$, por [115, (5)] la expresión es
$$
   \le C_\epsilon\ell^\epsilon
       (m^{1/3}/\ell+m^{2/3}/\ell^{3/2})\le C'_\epsilon\ell^\epsilon B_m.
$$
Además $B_m\le C s_m$. Si $m>\ell^6$, usamos [64, (2)] con $H=\nu+1$ y la misma diferencia es $\le C s_m\le C'B_m$. La excepción de potencia arbitraria se integra para el semieje positivo con piso cero mediante los momentos polinómicos del total de marcas de la ventana y de los centros. El paso a perfiles de prueba se debe a la desigualdad de los dos supremos.

En particular la cota para el segundo momento en unidades $s_m^2$ es, ajustando $\epsilon$,
$$
       C_\epsilon\ell^\epsilon
       \min\left\{1,\frac{1}{\ell m^{2/3}}+
                         \frac{m^{1/3}}{\ell^2}\right\}.           \tag{2}
$$
A diferencia de una comparación marginal de distribuciones, el costo de (1) controla también la elección conjunta de los dos perfiles de prueba con ambas observaciones.

### 2. El campo en un dominio creciente

Se tienen las conclusiones de [110, (1)] para todo $1\le\nu<6$ fijo. En detalle, tomemos $K,\ell\to\infty$, $K\le\ell^\nu$, $T=K\ell$, con las escalas de [87, §1] y $B_0$ fijo. Sean $\mathcal H_{\ell,K},\mathcal P_{\ell,K}$ los campos de visitas y libre de [58, (1)] y [106, §1] sobre $(i,j]$ con sus centros y unidades exactas. En las columnas $i,\dots,j$ se usan en cambio $B_r^G,\mathcal P_r^{\,o}$ de [87, §1] y [106, §1], con los propios centros y las perturbaciones allí admitidas. Todos usan los mismos relojes sin pisos. Para algún $\eta>0$ según $\nu$ y $R=K^\eta$, sobre $\mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}$ se obtiene con probabilidad $\ge1-C_{\nu,B_0} R^{-100}$ en el acoplamiento de [87]
$$
 \begin{split}
 \sup_{\mathcal D_R}\max\big\{&
       |\mathcal H_{\ell,K}-\mathcal L|,
       |\mathcal P_{\ell,K}-\mathcal L|,\\
       &\sup_{G,r}|B_r^G-\mathcal L|,
       \sup_r|\mathcal P_r^{\,o}-\mathcal L|\big\}\le R^{-4}.     \end{split}\tag{3}
$$

Para verificarlo sea $M$ el número de filas en una u otra convención, $N=K(t-s)$ y $V$ la duración nominal. Se tiene $K/(2R)\le M\le3KR$, $|M-N|\le2$. Sea $\Delta=V-M\ell$ de modo que $|\Delta|\le C\ell R K^{2/3}$. Si $\eta<1/12$, la pendiente es comparable con $\ell$. Las cajas caben en una ventana polinómica determinista y, si pedimos $\nu(1+\eta)<6$, tienen $M\le\ell^6$ cuando $\ell$ es grande.

La diferencia de los dos centros que se quiere sustraer del defecto es $M v_{\rm def}(\ell)+(\beta-b_\ell)\Delta$ en la primera convención. En la segunda se cambia $M$ por $N$ en el primer término y $\Delta$ por $\tau(y-x)=V-N\ell$ en el segundo. El cambio cuesta $O(1/\ell)$ por [114, (2)] para el valor y [115, (2)] para la pendiente. Basta [103, (3)] para la cota del valor. Por [115, (5)] el resto para el valor exacto en $V/M$ está acotado por
$$
  C_\epsilon\ell^\epsilon
     \left(\frac{\Delta^2}{M\ell^3}+\frac{|\Delta|}{\ell^{5/2}}\right)
    \le C'_\epsilon\ell^\epsilon
         \left(R^3 K^{1/3}/\ell+ R K^{2/3}/\ell^{3/2}\right).
$$
Se emplea [115, (6)] para las puntas nominales y perturbadas, incluidas versiones diferentes en cada ley. Al dividir por $\sigma\asymp s_K$ o $s_K$, en los relojes originales obtenemos simultáneamente con excepción $O_A(\ell^{-A})$
$$
 \begin{split}
 \sup_{\mathcal D_R}\max\{|\mathcal P_{\ell,K}-\mathcal H_{\ell,K}|,
              \sup_{G,r,r'}|\mathcal P^{\,o}_r-B^G_{r'}|\}
 \le C_\epsilon R^3\ell^\epsilon
     \left(\ell^{-1/2}K^{-1/3}+K^{1/6}/\ell\right).
 \end{split}                                                       \tag{4}
$$
Se usaron $K^{1/6}/\ell\le1$ y $\ell^{-3/2}\le K^{1/6}/\ell$. El evento admite los dos redondeos.

Elijamos $0<\epsilon<\min(1/4,(1-\nu/6)/2)$. El último paréntesis multiplicado por $\ell^\epsilon$ es $O(K^{-c})$ con $c=\min(1/3,(1-\epsilon)/\nu-1/6)>0$. Tomamos $7\eta<c$ y además $\eta$ estrictamente menor que el exponente de [87, (1)]. En este dominio reducido, la cota de [87] y el lado derecho de (4) son $o(R^{-4})$. Aumentando $A$ queda (3), también con un mismo paisaje en una sucesión por [87]. Para escalas sólo equivalentes a las indicadas se obtiene la versión cualitativa en compactos como en [110, §1], por el cambio exacto de coordenadas y la continuidad del paisaje. Se cubre así $K=T^{a+o(1)}$ con todo $0<a<6/7$ fijo. (4) no identifica el límite conjunto cuando $K\asymp\ell^6$.

### 3. Umbral de la pendiente libre con valor físico exacto

Ahora tomemos cualquier grado fijo $\nu\ge1$, con escalas equivalentes como en [59] y $K\le\ell^\nu$. Sea $\bar B^G$ el campo de OSBD centrado por
$$
             K g(\ell)(t-s)+\beta\tau(y-x)
$$
y dividido por $\sigma$. Se permite toda la familia de perturbaciones de [87, §1]. Para $\xi=K^{1/3}\ell^{-3/2}=(K/T^{9/11})^{11/6}$, en el acoplamiento de [59] y su versión para perturbaciones obtenida de [61, (1)],
$$
       \bar B^G(z)=\mathcal L(z)+2\kappa\xi(y-x)
                             +o_{\mathbb P}(1+\xi).               \tag{5}
$$
La cota es simultánea en perfiles, versiones y compactos fijos de $s<t$ en el sentido de [59]. En efecto el cambio es $(b_\ell-\beta)\tau(y-x)/\sigma$ y se usa [115, (2)]. Si $\xi\to r<\infty$ resulta el paisaje con el término lineal $2\kappa r(y-x)$. Si $\xi\to\infty$, al dividir por $\xi$ se obtiene $2\kappa(y-x)$ uniformemente en probabilidad. En particular el centro propuesto da el paisaje en la normalización original si y sólo si $\xi\to0$. Para la necesidad basta una caja fija con $y\ne x$ y una subsucesión con $r\in(0,\infty]$. El uso de $\beta$ es exacto en este cambio sobre $x=y$, sin importar $K$.

Si se sustituye $\beta$ por $\beta+\kappa/\ell^2$ se obtiene el paisaje original para todo $\nu<6$ fijo por [115, (2)], pues el error adicional que queda es $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ en cada compacto. No se necesita una expansión a más términos de $g$ para identificar estos efectos de pendiente.

---

<a id="capitulo-117"></a>

## [117] Diferencias mixtas manteniendo las visitas previas

Punto de partida para estimar el error con signo más allá de $5/6$ relativo. La interacción de dos filas se calcula con otras exigencias presentes. Esto permite tratar los dos signos y respeta el contraejemplo de seis filas del primer problema. La segunda parte usa [01, (1)] con los reinicios comunes de su §2 y el tránsito enteramente exterior de su §3, además de [08, §§2–3], [112] y [06, (3)] para las visitas completas.

### 1. Una identidad que admite las dos orientaciones

En una palabra de filas sea $L_J$ la longitud máxima de una cadena débilmente creciente que visita todas las filas de $J$. Trabajamos en viabilidad de todas las filas. Sea $L=L_\varnothing$, $D_J=L-L_J$ y $c_i=D_{\{i\}}$. Para tres conjuntos disjuntos de filas $I,J,S$ escribamos
$$
 \begin{split}
 \delta(I,J\mid S)
    &=L_S+L_{S\cup I\cup J}-L_{S\cup I}-L_{S\cup J}\\
    &=D_{S\cup I}+D_{S\cup J}-D_S-D_{S\cup I\cup J}.
 \end{split}                                                       \tag{1}
$$
Usamos también índices sueltos en lugar de conjuntos unitarios. Si $I$ y $J$ se enumeran como $i_1,\ldots,i_p$ y $j_1,\ldots,j_q$, sea $I_a$ el conjunto de las primeras $a$ filas en la primera lista y $J_b$ su análogo. Entonces
$$
           \delta(I,J\mid S)=\sum_{a=1}^p\sum_{b=1}^q
     \delta(i_a,j_b\mid S\cup I_{a-1}\cup J_{b-1}).               \tag{2}
$$
Basta la doble telescopía. Al exigir sucesivamente las filas de un conjunto $U$, también se obtiene
$$
 \left|D_U-\sum_{i\in U}c_i\right|
       \le\sum_{i<j,\ i,j\in U}\max_{S\subset U\setminus\{i,j\}}
                                |\delta(i,j\mid S)| .             \tag{3}
$$
En efecto se suma el defecto de añadir cada fila menos $c_i$ y se aplica (2) con esa fila y el conjunto de las anteriores. En (2)–(3) la presencia de $S$ puede ser esencial. No se sustituye el máximo por la interacción con $S$ vacío.

Supongamos que todas las filas de $I$ preceden a las de $J$. Si $\delta(I,J\mid S)>0$, cualquier óptimo para $S$ y cualquier óptimo para $S\cup I\cup J$ son disjuntos en marcas en las filas estrictamente intermedias. Si $\delta(I,J\mid S)<0$, esto vale para cualesquiera óptimos de $S\cup I$ y $S\cup J$. En efecto un encuentro permitiría intercambiar las dos colas desde él sin alterar la suma, realizando los dos requisitos del lado menor de la desigualdad. Las visitas de $S$ están garantizadas en ambas cadenas, incluso en la fila del encuentro. En el caso $I=\{i\}$, $J=\{j\}$, cada una de las dos filas es omitida por algún óptimo del lado mayor. Para el signo positivo, si el óptimo de $S$ visitara $i$ entonces $L_S=L_{S\cup I}$ y el signo sería imposible, y análogamente para $j$. Para el signo negativo, si el óptimo de $S\cup I$ visitara $j$, entonces $L_{S\cup I}=L_{S\cup I\cup J}$ y tampoco se tendría el signo estricto. Análogamente para el otro óptimo.

### 2. Acumulación en un intervalo corto o en una franja retirada

Fijemos $0<\tau<1/100$, $M\asymp\ell^{1+\tau}$, duración $M\lambda$ con $\lambda\asymp\ell$, y filas independientes de Poisson de tasa uno. Fijamos los extremos de la caja. Todas las filas consideradas para las interacciones pertenecen al intervalo central $J_0$ obtenido retirando una proporción fija $\zeta\in(0,1/2)$ de cada lado. Para definir las variables incluso en inviabilidad de la caja completa ponemos entonces **todos** los $D_J$ y $\delta$ iguales a cero y también los $c_i$ de (3). Fuera de este párrafo podemos usar el costo individual convencional con cero en fila vacía, porque la inviabilidad total es de probabilidad menor que cualquier potencia y los costos individuales admiten momentos polinómicos.

Sea $\tau<d<1/10$, $b=\ell^d$, $S$ arbitrario sin las dos filas ensayadas y $W_{ij}=\max_S|\delta(i,j\mid S)|$. Se puede tomar el máximo sobre toda la caja. Para $i\in J_0$ y $1\le l\le M$ se cumple para cada $\epsilon>0$
$$
  \sum_{\substack{j\in J_0\\0<|i-j|\le l}}\mathbb E W_{ij}
      \le C_\epsilon b^{12}\ell^{-1-5/6+\epsilon}
          \left[\ell^{-1/24}+
           \begin{cases}
             (l/\ell)^{2/3},&l\le\ell,\\
             l/\ell,&l>\ell .
           \end{cases}\right]                                    \tag{4}
$$

Por [06, (3)] con pérdida menor que $d-\tau$ se tiene $D_{\rm total}\le b$ salvo fallo de potencia arbitraria y por tanto $0\le D_S\le b$ para **todo** $S$. Las excepciones se pagan con el total de marcas, incluso al maximizar sobre $S$. Por §1 si $W_{ij}>0$ son evitables ambas filas con presupuesto $b$, y se dispone de dos cadenas de ese presupuesto disjuntas en las filas intermedias. Se tiene $W_{ij}\le b$ por monotonía de los $D_S$.

Para $|i-j|\le C\ell^{1/8}$ basta la primera cota de [01, (1)], con costo total $K b^{11}\ell^{-2+1/8}$. En los demás pares tomamos una subfranja determinista de altura $h\asymp\min(|i-j|,\ell)$ en la parte central entre $i,j$, con $\ell^{1/8}\le h\le\ell$, eligiendo $C$ grande. Toda restricción de las dos cadenas conserva déficit $\le b$ respecto de sus propios cortes. Por [08, (2)] la duración es comparable y por [08, §3] hay separación $\ge w_h/\Lambda^3$ en algún corte de su malla determinista. En efecto $b/s_h$ es menor que cualquier potencia negativa del logaritmo y $h$ crece como potencia. Los cortes tienen márgenes $\ge\ell$ y distancia mayor que $100\lceil\Lambda^{12}\rceil$ a las filas ensayadas, con $\Lambda$ de [01, §1]. Aplicamos [01, (1)] **a la caja entera** para cada uno de esos cortes, con las filas fijas y sin condicionamiento en el conjunto de exigencias. Con $s_h=\sqrt\ell h^{1/3}$ se paga por par
$$
                 C_\epsilon b^{12}\ell^{-2+\epsilon}/s_h .
$$
Se usó margen en $\epsilon$ para las constantes polilogarítmicas y se admiten las comparabilidades de $\lambda,\ell$. Al sumar, para $l\le\ell$ se obtiene el factor $C l^{2/3}/\sqrt\ell$ en lugar de $1/s_h$ y para $l>\ell$ basta $C l/\ell^{5/6}$. Como $-2+1/8=-1-5/6-1/24$, concluimos (4).

### 3. Reducción a grupos separados

Damos una elección concreta de potencias. Todas las partes enteras en tamaños de bloques se redondean con error acotado. Sean
$$
 \begin{split}&\delta=10^{-6},\quad \alpha=20\delta,\quad
 \tau=24\delta,\quad d=50\delta,\quad
 a=1/500,\quad c=1/250,\\ &
 R\asymp\ell^{1+\alpha},\quad l_0=\lfloor\ell^{1-a}\rfloor,\quad
 m=\lfloor\ell^{1-c}\rfloor.\end{split}
$$
Sea $U\subset J_0$ un intervalo determinista de $R$ filas. Al dividirlo en mitades de tamaños lo más iguales posible hasta que la longitud sea $\le l_0$, consideremos los nodos internos $P$, con hijos $A_P,B_P$ de izquierda a derecha. Recortemos en $A_P$ sus últimas $4m$ filas y en $B_P$ sus primeras $4m$, formando $A'_P,B'_P$. Todos los recortes caben para $\ell$ grande. Con $q_R=R/\ell$,
$$
 \mathbb E\left| D_U-\sum_{i\in U}c_i+
           \sum_P\delta(A'_P,B'_P\mid\varnothing)\right|
                       \le C q_R\ell^{-5/6-2\delta}.              \tag{5}
$$
En efecto $D_P=D_{A_P}+D_{B_P}-\delta(A_P,B_P\mid\varnothing)$ en cada nodo, usando aquí $D_P$ para el conjunto de sus filas en la caja entera. En todas las hojas la suma de los errores de (3) se acota en media por (4) con $l=l_0$, pagando a lo sumo
$$
           C_\epsilon q_R\ell^{-5/6+\epsilon+12d}
                                   (\ell^{-1/24}+\ell^{-2a/3}).
$$
En cada nodo se usa (2) enumerando primero las filas retenidas en cada hijo. Así la diferencia con la interacción recortada está acotada por la suma de $W_{ij}$ para pares con al menos una fila retirada. Hay $O(R/l_0)$ nodos internos y por (4) con $l=R$ el costo de todas esas diferencias es a lo sumo
$$
             C_\epsilon q_R\ell^{-5/6+\epsilon+12d+a-c+\alpha}.
$$
Se obtiene (5) porque $12d+2\delta<\min(1/24,2a/3,c-a-\alpha)$.

La reducción con signo es la siguiente. Si uniformemente en estos grupos separados se demuestra
$$
             \left|\mathbb E\delta(A'_P,B'_P\mid\varnothing)\right|
                        \le C\ell^{-5/6-1/400},                  \tag{6}
$$
entonces
$$
        \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
                     \le C' q_R\ell^{-5/6-2\delta}.              \tag{7}
$$
Se usa $1/400-a>2\delta$ y $R/l_0\lesssim q_R\ell^a$. Esta deducción sólo exige el módulo **fuera** de la esperanza en (6). La identidad (1) y la cota (4) no lo proporcionan por sí solas.

---

<a id="capitulo-119"></a>

## [119] Anticoncentración conservando una testigo que no tiene por qué ser óptima

Complemento de [08, (4)] adaptado a la interacción entre dos grupos de visitas. La información que se conserva es una propiedad de existencia. No se elige una cadena distinguida y no se pide que la testigo sea una de las dos cadenas separadas.

### 1. Enunciados

Sean $M$ filas independientes de Poisson de tasa uno, $\ell^\gamma\le M\le\ell^P$, y una caja determinista de duración $T=M\lambda$, $\lambda\asymp\ell$. Fijamos $P,\gamma>0$ y un margen $0<\zeta<1/2$. Escribimos $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $\Lambda=\log(2+\ell)$ y $K$ permite constantes por potencias fijas de $\Lambda$. Un corte interior $k$ designa la frontera tras $k$ filas con $k,M-k\ge\zeta M$. Los extremos temporales admiten ambos límites laterales. Se puede cortar en el lado anterior o posterior de cualquier tiempo, asignando la marca si existe al intervalo correspondiente. Por finitud local, se puede realizar un lado en la celda vacía contigua. El máximo en una frontera es $L=\sup_z(C_k(z)+F_k(z))$, con $C_k$ el libre de las $k$ primeras filas hasta $z$ y $F_k$ el de las restantes desde $z$. Para las dos opciones en una marca se usa el mismo lado en ambas funciones.

Para $B\ge1$, sea $Z$ un suceso de la forma «existe una cadena de peso $\ge L-B$ que, con alguno de sus cortes, satisface una propiedad $\mathcal R$ en el prefijo hasta la frontera $k$». Precisamente $\mathcal R$ puede leer las marcas de las primeras $k$ filas, la restricción de la cadena a ellas, sus tiempos de corte hasta $k$ (incluida la salida en $k$) y datos auxiliares independientes prefijados. No puede leer el valor $L$ ni los relojes posteriores. Se suponen medibles los sucesos de existencia en el espacio completado. En las aplicaciones se usan desigualdades sobre listas finitas de marcas, tiempos y perfiles por tramos. En particular se admite exigir algo en una frontera anterior $f<k$. El prefijo puede completarse por el libre de la cara posterior.

Sea $\mathcal A_k(B,U)$ la existencia de dos cadenas de déficit $\le B$ con cortes en $k$ a distancia temporal al menos $U$. Si $1\le U\le w_M$, $B/\sqrt U\le\ell^{-\eta}$ con $\eta>0$ fijo, entonces
$$
        \Pr(Z\cap\mathcal A_k(B,U))
              \le K\frac B{\sqrt U}\Pr(Z)+O_A(\ell^{-A})           \tag{1}
$$
para todo $A>0$. Las constantes no dependen de $\mathcal R$.

Para una banda determinista $I$ de $h\ge\ell^{\gamma'}$ filas, $\gamma'>0$ fijo, con fronteras interiores, sea $\mathcal E_I(B)$ la existencia de dos cadenas de déficit $\le B$ disjuntas en marcas en $I$. Si $B/s_h\le\ell^{-\eta}$ y la propiedad sólo usa datos hasta una frontera anterior al interior de $I$, entonces
$$
           \Pr(Z\cap\mathcal E_I(B))
                    \le K (B/s_h)\Pr(Z)+O_A(\ell^{-A}).           \tag{2}
$$
Esto incluye $Z$ seguro y también la versión reflejada en que se conserva el sufijo. Todas las afirmaciones de probabilidad son para caja, banda y frontera deterministas.

### 2. Desplazar la cara que no contiene el test

Trabajemos en la regularidad simultánea de [08, (2)] y [07, (MC3)] con su alcance de corredor, usando [113, (10)] en la primera. Si $C_k(z)+F_k(z)\ge L-B$, entonces
$$
              |z-k\lambda|\le K w_M .
$$
En efecto las dos caras tienen alturas de proporción fija y $B\le s_M$. Se cubre el tiempo por celdas de longitud $l=U/10$. Las celdas que contienen tales $z$ tienen las dos vecinas completas y sus puntos en el corredor determinista de la cara posterior ampliado en $O(w_M)$. Al invertir tiempos y filas en ella se lee un perfil creciente. La regularidad de sus incrementos, con pendiente $1+\lambda^{-1/2}$, asegura para el total $n$ de saltos en las dos vecinas y el número $j$ en la primera en esa orientación
$$
                         n\asymp l,\qquad |2j-n|\le K\sqrt l .
$$
Si hace falta se subdividen las vecinas en un número acotado de piezas en unidades $w_{M-k}$. Se usó $l\gtrsim\ell^{2\eta}$.

En $Z\cap\mathcal A_k(B,U)$ tomemos la celda del corte de **una testigo de $Z$** en $k$. Una de las dos cadenas de la separación pasa a distancia $\ge U/2$ de ese corte y por tanto fuera de la terna. Al pagar el fallo de regularidad conservamos sólo la existencia en la celda y fuera de la terna, los límites de $n,j$ y el corredor. En particular no se requiere que la elección entre testigos sea canónica.

Para cada celda fijamos la cara anterior completa. En la cara posterior usamos [100, §2], cuya demostración condicional por RSK no requiere el rango de alturas de sus cotas de probabilidad. Se fijan las longitudes inferiores, la inserción terminal, el exterior de la terna en la primera longitud, los tiempos de los aumentos en la central sin la altura de base y $n$. Se generan dos listas de $n$ uniformes en las vecinas y se toman los primeros $j,n-j$, ordenándolos en cada una. El peso es binomial de parámetros $n,1/2$ multiplicado por el indicador de piso y normalizado. Se entiende la ley conjunta de reparto y listas, con el mismo normalizador para todos los repartos en los datos fijados.

Para $3B<d\le d_*=\lfloor\sqrt l/\Lambda^{C_1}\rfloor$ entero, con $C_1$ suficientemente grande, se aumenta $j$ en $d$. Hay $\gtrsim d_*$ elecciones. La masa binomial nueva es al menos una constante positiva por la antigua, por el producto de los $d$ cocientes sucesivos y la cota sobre $|2j-n|$. El perfil posterior aumenta exactamente en $d$ en la central y entre cero y $d$ en la terna, conservando el piso. No hay cambio fuera de la terna.

El nuevo máximo excede al antiguo en a lo sumo $d$ y en al menos $d-B$. La testigo de $Z$ mantiene su prefijo y sus cortes y puede usar el nuevo óptimo posterior desde el mismo corte, así que su déficit sigue siendo $\le B$. En particular $Z$ vale en la imagen. Todos los nuevos óptimos pasan por la terna.

Con los datos y las listas fijos, el supremo de $C_k+F_k$ en la central es afín en $j$ de pendiente uno y el de fuera de la terna es constante. En la fuente distaban a lo sumo $B$, dando $\le2B+3$ opciones al invertir desde cada imagen, pues el reparto inicial determina también $d$. Se paga así $K B/\sqrt U$ multiplicado por la probabilidad en la ley original de $Z$ junto con la condición de que todos los óptimos pasen en la terna. Esta última condición y $Z$ se leen sin los auxiliares de las listas. Al sumar sobre las celdas la multiplicidad en la imagen se acota por cuatro, tomando el corte de un óptimo cualquiera. Esto prueba (1).

Para (2), por [08, (2)] las duraciones de las restricciones a $I$ son comparables, pues $h^{-1/3}\sqrt{\Lambda+B/s_h}=o(1)$. Cada una tiene déficit local $\le B$ por sustitución. Por [08, §3] en el acierto simultáneo hay una separación $\ge c w_h/\Lambda^3$ en uno de $O(\Lambda)$ cortes deterministas de la banda. Basta (1) en esas fronteras con $\eta$ algo menor. Para intercambiar las caras se invierten los dos órdenes y los lados en el tiempo.

### 3. Número de celdas relevantes

Sea $k$ una frontera interior. Sobre una partición determinista en intervalos de longitud $1\le l\le w_M$, permitiendo recortes en los extremos, denotemos por $N_l(B)$ el número de celdas que contienen algún $z$ con $C_k(z)+F_k(z)\ge L-B$. Para $B\ge1$ y $B/\sqrt l\le\ell^{-\eta}$,
$$
                     \mathbb E N_l(B)^p\le C_{p,\eta}
                                       \quad (p\ge1).             \tag{3}
$$
La constante puede depender también de los parámetros de §1. La cota es uniforme en el origen de la partición. Verificamos la adaptación de [100, §4]. Se aumenta el exponente de excepción para pagar el número polinómico de celdas a la potencia $\lceil p\rceil$. En la misma regularidad de §2 las ternas de todas las celdas relevantes son completas y tienen las cotas de reparto de esa sección. En una clase de índices módulo ocho tomamos $j_0\le\lceil p\rceil$ celdas distintas y si son relevantes usamos los aumentos $d_*$ de la sección anterior en todas sus ternas a la vez. Las listas son independientes antes de los pisos y la normalización conjunta no cambia con los repartos. El perfil no varía entre ternas y todas las centrales escogidas pasan a superar al antiguo máximo. En la imagen las ternas elegidas son exactamente las $j_0$ de mayor supremo en la clase, estrictamente por encima de las no elegidas. La preimagen para una selección fija de índices es única a listas fijas, con costo de masas $\le C^{j_0}$. Integrando en la imagen y sumando selecciones se acotan los momentos factoriales hasta $\lceil p\rceil$, y después el momento de la suma de las clases. Los recortes del borde se pueden omitir en el acierto porque están fuera del corredor. Esto demuestra (3).

En particular si $u\le l/2$ cumple también $B/\sqrt u\le\ell^{-\eta}$, para una malla de paso $l$ de origen uniforme independiente en $[0,l)$,
$$
 \Pr\{\exists z:\ C_k(z)+F_k(z)\ge L-B,\ 
                    \operatorname{dist}(z,\text{malla})\le u\}
                              \le C u/l .                         \tag{4}
$$
Se cubre primero el conjunto de tales $z$ por las celdas relevantes de una partición **fija** de paso $u$. Cada una queda a distancia $\le u$ de la nueva malla con probabilidad $\le3u/l$. Se usa (3) con $p=1$ en la partición fija. Si se pide a la vez $\mathcal E_I(B)$ en una banda interior posterior a $k$, (2) se aplica para cada origen fijo de la nueva malla, tomando como propiedad la proximidad de la salida en $k$. Por tanto el lado derecho de (4) se puede sustituir en esa intersección por $K(u/l) B/s_h+O_A(\ell^{-A})$ bajo las hipótesis de (2).

---

<a id="capitulo-120"></a>

## [120] Aproximación local del cambio de una cara al imponer visitas

Estudiamos la diferencia mixta de [117, (6)]. Se comparan dos perfiles en un mismo corte. El cambio de uno de ellos se aproxima por constantes en celdas. Se controla el error sólo cuando el otro perfil detecta el cambio. Esta nota usa [119], [04, §3], [06, (3)], [07, (MC3)] y [08, §§2–4] con [113]. La cancelación en la esperanza se tratará por separado.

### 1. Escalas y funcional

Sean $\lambda\asymp\ell$, $M\asymp\ell^{1+\tau}$, $\tau=24\cdot10^{-6}$ y $b=\lceil\ell^d\rceil$, $d=50\cdot10^{-6}$. En una caja determinista de $M$ filas de Poisson independientes de tasa uno y duración $T=M\lambda$ tomamos dos conjuntos de filas $A,B$ y una frontera $f$ tras $f$ filas, todos deterministas. La frontera tiene márgenes de proporción fija en la caja. Pedimos
$$
 \max A\le f-4m,\qquad \min B\ge f+4m,\qquad
 m=\lfloor\ell^{0.996}\rfloor,\qquad r=\lfloor\ell^{0.966}\rfloor.
$$
Los conjuntos vacíos dan interacción cero y se omiten. Con $w_h=\ell h^{2/3}$, $s_h=\sqrt{w_h}$, definimos
$$
           l=w_r\ell^{-0.03},\qquad u=l\ell^{-0.012}.
$$
Como en [119], $K$ permite polilogaritmos y se pueden pedir fallos de cualquier potencia al establecer la regularidad simultánea. Para distinguir la pendiente de la escala se usa $\beta_\lambda=1+\lambda^{-1/2}$.

Sean $C(z),F(z)$ los libres hasta y desde la frontera $f$ al tiempo $z$, y $C_A(z),F_B(z)$ las mismas funciones exigiendo las visitas indicadas en cada cara, con $-\infty$ en inviabilidad. Los cortes $z$ recorren todo el intervalo $[0,T]$ con sus dos lados en las marcas. Equivalentemente se consideran las dos versiones de corte en todo punto, haya o no marca. Para perfiles auxiliares usamos las mismas versiones en saltos deterministas. Escribimos
$$
    F^b=\max(F_B,F-b),\qquad
    \Phi(Y)=\sup_z(Y(z)+F(z))-\sup_z(Y(z)+F^b(z)).
$$
Se tiene $0\le\Phi(Y)\le b$ para todo $Y$ acotado real. Ponemos $L=\sup(C+F)$. Llamamos relevante a un corte con $C(z)+F(z)\ge L-20b$. En cada máximo que define $\Phi(C+v)$ con $|v|\le b$ sólo importan los cortes relevantes.

Salvo excepción arbitraria, todos ellos verifican $|z-f\lambda|\le K w_M$ por [08, (2)]. El costo de todas las visitas en la raíz y en cada una de las dos caras en esos cortes es $\le b/10$ por [06, (3)] para $D_{\rm total}$ con pérdida menor que $d-\tau$. En efecto todos los tamaños son $\le M$ y las pendientes comparables, y usamos simultaneidad antes de elegir el corte. Si se cambia el lado de una punta se puede usar una punta sin marca en la celda vacía inmediatamente contigua y la misma cota. Así $F^b=F_B$ en la región relevante. Con $g(z)=\min(b,C(z)-C_A(z))$,
$$
              \delta(A,B\mid\varnothing)=\Phi(C)-\Phi(C-g)       \tag{1}
$$
en el acierto, pues en el segundo término el cambio de $C$ a $C_A$ es exacto donde se maximizan ambas expresiones. La variable de la izquierda se toma cero en inviabilidad total y tiene momentos polinómicos en la escala global.

**Cuándo se mide un error.** Sea $I_R$ la banda de las filas $f+2m+1,\ldots,f+3m$ y sea $\mathcal E_R=\mathcal E_{I_R}(20b)$ de [119, §1]. En el mismo acierto, para cualesquiera $v,v'$ de módulo $\le b$,
$$
 |\Phi(C+v)-\Phi(C+v')|
   \le b\,\mathbf1_{\mathcal E_R}
          \mathbf1_{\{\exists z\ {\rm relevante}:\ v(z)\ne v'(z)\}}.
                                                                    \tag{2}
$$
En efecto, para una diferencia positiva se toman maximizadores de $C+v+F$ y $C+v'+F_B$. Desde el prefijo libre hasta los respectivos cortes se obtienen cadenas de déficit $\le 3b$ en la caja. Si en $I_R$ comparten una marca, el intercambio de las dos colas realiza el requisito $B$ en la primera y libera la segunda, conservando los valores de $v,v'$ en sus puntos de salida de $f$. Esto contradice la diferencia estricta. Para el otro signo se invierten $v,v'$. Basta que los perfiles tengan máximos, como los perfiles por tramos que se usan. Para un supremo no alcanzado se eligen dos aproximaciones con error menor que el mínimo entre $b$ y un cuarto de la diferencia estricta, obteniendo déficit $\le4b$. Si $v,v'$ coinciden en la región relevante las dos expresiones ya coinciden. En particular [119, (2)] da $\Pr(\mathcal E_R)\le K b/s_m$.

### 2. El costo leído sin las últimas filas

En el corredor determinista $|z-f\lambda|\le K_0 w_M$ tomamos todas las celdas $J_j$ de una malla de paso $l$ que lo intersectan, completas y con origen uniforme en $[0,l)$ independiente de la caja. Se fija $K_0$, polilogarítmico, para que todos los cortes relevantes estén en el corredor salvo la excepción ya considerada. Para $\ell$ grande se está en el interior de $[0,T]$. Las fronteras de celda tienen un lado por cada celda adyacente. Para estimar errores se incluyen ambos lados en las celdas cerradas. Sea $z_j$ el centro de $J_j$ y $a_j=z_j-r\lambda$. Pongamos $k=f-r$. En el prefijo de $k$ filas sean $C_k,C_{k,A}$ los correspondientes libres sin y con visitas a $A$. Definimos
$$
        g_j=\min(b,C_k(a_j)-C_{k,A}(a_j)),\qquad
        \widetilde g=\sum_j g_j\mathbf1_{J_j}
$$
sin doble cuenta en las fronteras. Fuera de las celdas se usa cero. Al calcular $g_j$ ambos extremos son deterministas dada la malla.

Sea $Z_1$ la existencia de un corte relevante en alguna $J_j$ con $g(z)\ne g_j$. Entonces
$$
       \Pr(Z_1)\le K s_r/s_m,\qquad
       \Pr(Z_1\cap\mathcal E_R)\le K (b/s_m)s_r/s_m .             \tag{3}
$$
En efecto, para ese $z$ escribamos $V(a,z)$ para el libre en las $r$ filas que acaban en $f$, entre los dos tiempos indicados. Sea $a$ un corte en $k$ de un óptimo de $C(z)$ y $a'$ el de uno de $C_A(z)$. Al completar por $F(z)$ sus déficits en la raíz son $\le21b$. Por [08, (2)] los dos tiempos están a distancia $\le K w_r$ de $a_j$, y en ambos se puede aplicar la cota anterior de costo $\le b/10$ en el prefijo de $k$ filas, al igual que en $a_j$. Escribiendo $D(y)=C_k(y)-C_{k,A}(y)$, se tiene
$$
                D(a')\le g(z)\le D(a),\qquad D(a_j)=g_j.
$$
Las desigualdades se obtienen usando el corte del otro problema al maximizar con $V$. Entre los tiempos $y_1,y_2$ dados por $a,a_j$ o por $a_j,a'$ hay por tanto una diferencia estricta $D(y_1)>D(y_2)$. Un óptimo de $C_k(y_1)$ y otro de $C_{k,A}(y_2)$ son disjuntos en la banda $I_L$ de las filas $f-3m+1,\ldots,f-2m$. Si compartiesen allí una marca podríamos intercambiar los prefijos, ya que todo $A$ está antes de esa banda. Resultaría $C_{k,A}(y_1)+C_k(y_2)\ge C_k(y_1)+C_{k,A}(y_2)$.

Ambos se pueden prolongar a la raíz por los libres $V(y_i,z),F(z)$ con déficit $\le K s_r$. En efecto $z-y_i=r\lambda+O(K w_r)$ y [113, (10)] y la identidad de la tangente dan
$$
     V(y_i,z)=r a_0(\lambda)+\beta_\lambda(z-y_i-r\lambda)+O(Ks_r),
                     \qquad a_0(\lambda)=\lambda+2\sqrt\lambda .
$$
La misma fórmula vale en $a$. El incremento $C_k(y_i)-C_k(a)$ es $\beta_\lambda(y_i-a)+O(Ks_r)$ por [07, (MC3)] en el corredor, con todos los tiempos a distancia $\le K w_M$ de $k\lambda$. Se restan los dos cálculos y se usa $b\ll s_r$. Así $Z_1$ exige $\mathcal E_{I_L}(K s_r)$ salvo excepción arbitraria, con $s_r/s_m\asymp\ell^{-0.01}$. La primera cota de (3) se deduce de [119, (2)] sin test. Para la segunda se usa de nuevo [119, (2)], ahora en $I_R$ y con la propiedad de la testigo a su salida por $f$ dada por $g(z)\ne g_j$. Sólo se usa el lado izquierdo para evaluar esa propiedad. Se condiciona primero en la malla. Los sucesos auxiliares de regularidad se retiraron antes de este último paso.

### 3. Datos de inversión y mal comportamiento de una celda

Usamos la descomposición de [04, §3] en las $f$ filas anteriores, con notación $C_i$ para su perfil libre inicial hasta la fila $i$, $R_i$ para el contador de expulsiones de esa fila y $C=C_f$. Llamemos $L_{R_{k+1:f}}(z,y)$ al libre en los contadores expulsados de esos niveles, con el intervalo desde el corte $z$ hasta el corte $y$. Por inversión,
$$
 \begin{split}
      C_k(z)&=\min\bigg\{U_k(z),
              \inf_{y\ge z}\big(C(y)-L_{R_{k+1:f}}(z,y)\big)\bigg\},\\
      G_k(y)&= C(y)-\sup_{z\le y}
                       \big(C_k(z)+L_{R_{k+1:f}}(z,y)\big)\ge0 .
 \end{split}                                                       \tag{4}
$$
Aquí $U_k$ sólo usa los $R_i$ y los terminales $C_i(T)$, y se trabaja con los lados de corte que no cuentan dos veces ninguna marca. El término del ínfimo conserva la totalidad de esos lados. Al sustituir $C$ por una función $C'$ cualquiera, con los demás datos fijos, la primera función definida a la derecha cambia en norma uniforme a lo sumo $\|C-C'\|_\infty$, la segunda a lo sumo $2\|C-C'\|_\infty$.

Interpolamos $C$ linealmente en $J_j$ entre sus alturas extremas, dejando intacto el exterior. Denotemos por $C^0$ esa función y por $G_k^0$ la obtenida en (4). No se afirma que sean contadores. Sea $H=K_1\sqrt l$ para un polilogaritmo $K_1$ prefijado grande. En cada celda de la lista se puede exigir $\|C-C^0\|_\infty\le H/10$ salvo excepción arbitraria por [07, (MC3)]. El test bueno es
$$
                   \inf_{y\in J_j} G_k^0(y)>4H .                 \tag{5}
$$
Es legible en los terminales, los $R_i$ y el exterior de $C$ en la celda.

Si se cumple (5), para **cualquier** trayectoria de primera línea $C'$ que coincida en el exterior y en las puntas y difiera de $C^0$ en a lo sumo $H$ valen las siguientes propiedades.

* El ínfimo de (4) puede omitir $y\in J_j$ sin cambiar la función recuperada en el nivel $k$. En efecto $G'_k\ge2H$ en la celda, así que para cada $z$ todas las opciones del ínfimo allí superan al mínimo por al menos $2H$. El perfil de nivel $k$ queda determinado por los datos del test. En una realización legal, se recuperan también desde ese perfil todas las filas originales hasta $k$ por las inversiones inferiores.
* Si existe al menos una realización legal de la fibra con esa proximidad, en todas las candidatas que son contadores unitarios, sin tiempos comunes con los $R_i$, se respeta el piso de la primera línea. En efecto en esa realización $C_k$ domina el libre de las letras expulsadas de niveles $2,\ldots,k$ hasta cada tiempo, por [04, §3]. El perfil recuperado anterior es el mismo para todas. Por concatenación, el supremo en la segunda línea de (4) domina $L_{R_{2:f}}(0,y)$ y por tanto $C'$ lo domina en la celda. En el exterior ya era así. Por [04, §3] éste es el único piso para la ley de la primera línea. La condición de legalidad comprende también el extremo terminal fijo y el origen. En particular todos los $g_i$ se conservan al recorrer esas candidatas.

Sea $Z_2$ la existencia de algún corte relevante en una celda que falla (5). Entonces
$$
      \Pr(Z_2)\le K\sqrt l/s_r,\qquad
      \Pr(Z_2\cap\mathcal E_R)\le K (b/s_m)\sqrt l/s_r .           \tag{6}
$$
En efecto en dicha celda en la regularidad hay un $y$ con $G_k(y)\le5H$. Como existe un corte relevante a distancia $\le l$, por [07, (MC3)] en las dos caras y cancelación de las pendientes se tiene $C(y)+F(y)\ge L-K\sqrt l$. Usamos la duplicación de [04, §3] en la fila $C_k$ antes de las últimas $r$ filas de la cara izquierda. En este sistema, hasta $y$, las dos longitudes superiores son $C(y)$ y $C(y)-G_k(y)$. Esto se sigue del registro de las expulsiones en la segunda longitud colocando el par duplicado en orden decreciente en cada tiempo de salto de $C_k$. Por Greene se obtienen dos cadenas disjuntas, cada una de valor $\ge C(y)-G_k(y)$, pues ninguna supera $C(y)$. Se sustituyen los prefijos de las filas duplicadas por prefijos verdaderos que realizan $C_k$ hasta el cruce al resto. La sustitución no baja el valor, ya que las dos copias de un aumento no pueden tomarse en una misma cadena. Las dos cadenas se conservan disjuntas en las $r$ filas finales de la cara. Se añade el mismo sufijo óptimo desde $y$. Así la banda de esas $r$ filas exige el suceso de [119, (2)] con tolerancia $K\sqrt l$, y $\sqrt l/s_r=\ell^{-0.015}$. Para la segunda desigualdad se aplica [119, (2)] a $I_R$ como en (3), conservando la existencia de una salida en celda mala. El test (5) sólo usa la cara izquierda.

### 4. Fajas, comparación y suma de errores locales

Sea $Z_3$ la existencia de un corte relevante en las dos fajas extremas de longitud $u$ de alguna celda, incluyendo los extremos. Por [119, (4)] y la última afirmación de esa nota,
$$
 \Pr(Z_3)\le C u/l,\qquad
 \Pr(Z_3\cap\mathcal E_R)\le K (b/s_m) u/l .                     \tag{7}
$$
Se promedia sobre el origen aleatorio y se usa $20b/\sqrt u\le\ell^{-\eta}$ con $\eta>0$. En consecuencia
$$
 \begin{split}
 \mathbb E\left|\delta(A,B\mid\varnothing)
                   -\Phi(C)+\Phi(C-\widetilde g)\right|
       &\le K b^2 s_m^{-1}\ell^{-0.01},\\
 \Pr((Z_1\cup Z_2\cup Z_3)\cap\mathcal E_R)
       &\le K b s_m^{-1}\ell^{-0.01}. 
 \end{split}                                                       \tag{8}
$$
La primera cota sólo requiere (1)–(3). Para la segunda se usaron también (6) y (7). Si hay que pagar en esta última intersección un costo por cada celda relevante, el número de tales celdas está acotado por $\ell^\epsilon$ salvo excepción de potencia arbitraria por [119, (3)] para momentos suficientemente grandes. El total de celdas es determinísticamente $\le K w_M/l$. Esto permite multiplicar la última cota por $\ell^\epsilon$ para la esperanza de aquel número en la intersección, sin usar una condición de regularidad dentro de ningún cambio de ley.

En (8) las potencias decimales son exactas. Se tiene $s_m\asymp\ell^{5/6-1/750}$, de modo que $2d+1/750-0.01<-1/400$. Esta comparación deja por controlar la esperanza con signo de $\Phi(C)-\Phi(C-\widetilde g)$.

---

<a id="capitulo-121"></a>

## [121] Suma por partes en el reparto de los saltos de una cara

Mantenemos las convenciones y los parámetros de [120]. El efecto de desplazar el máximo sobre una celda se transfiere al peso de su ley. El peso resultante se lee sin observar la cara derecha. Se usa una función de corte continua en el número de saltos para evitar un término de frontera en la suma.

### 1. Resultado

Sean $A,B$ los conjuntos de exigencias de [120, §1] y $D_B$ el costo en la caja original, puesto cero en inviabilidad de las visitas completas. Sea $\mathcal W$ la información de los relojes de las primeras $f$ filas **solamente**, hasta el tiempo terminal determinista $T$. La malla de [120] es independiente y se denota por $\mathcal G$. Existe una variable $W$ medible respecto de $\mathcal W$ tal que
$$
  \begin{split}
  &\mathbb EW=0,\qquad |W|\le K\,\frac{w_M}l\,\frac b{\sqrt u},\\
  &\left|\mathbb E\delta(A,B\mid\varnothing)-\mathbb E[W D_B]\right|
       \le C_\epsilon\ell^\epsilon\frac{b^2}{s_m}\ell^{-0.01}
                                  \qquad(\epsilon>0).
  \end{split}                                                       \tag{1}
$$
Las constantes son uniformes en los dos conjuntos deterministas y los demás datos con las comparabilidades y márgenes prefijados. Para $W$ se fijan primero las precisiones usadas en la construcción. En (1) es suficiente incluso fijar una sola pérdida pequeña. En la escala de [120],
$$
 \frac{w_M}l=\ell^{0.052682\ldots+o(1)},\qquad
 \sqrt u\asymp\ell^{0.801},\qquad
               K\frac{w_M}l\frac b{\sqrt u}\le\ell^{-0.748}      \tag{2}
$$
para $\ell$ suficientemente grande. En particular el término con $W$ se deberá estimar con signo.

### 2. Datos y sumandos

Enumeramos las celdas $J_j$ de [120, §2] de izquierda a derecha. Sea
$$
      v_j=-\sum_{i<j} g_i\mathbf1_{J_i},\qquad
      P_j=\Phi(C+v_j)-\Phi(C+v_j-g_j\mathbf1_{J_j}).
$$
Entonces $\sum_j P_j=\Phi(C)-\Phi(C-\widetilde g)$. Consideramos cada sumando por separado, fijada la malla. En la primera línea $C$ de la cara izquierda se fijan, con los datos de [120, (4)], los terminales $C_i(T)$, los relojes expulsados $R_i$, la trayectoria exterior a $J_j$, los tiempos de los aumentos entre las dos fajas de $J_j$ sin su altura inicial y el total $n$ de aumentos en las dos fajas de longitud $u$. No se fija el total en cada faja. Las puntas de las celdas y fajas son casi seguramente libres de marcas.

La ley condicional se representa por dos listas de $n$ uniformes en las fajas respectivas y un reparto entero $a\in[0,n]$. Se usan los primeros $a$ de la primera y los primeros $n-a$ de la segunda, ordenados. El peso respecto de las dos listas independientes y la medida de conteo en $a$ es proporcional a
$$
             p_a\,\mathbf1_{\{\text{piso respetado}\}},
                 \qquad p_a=2^{-n}\binom n a.
$$
En efecto por [04, §3] la densidad en el simplex antes del piso es constante y los dos volúmenes son $u^a/a!$ y $u^{n-a}/(n-a)!$. Los auxiliares no usados se pueden generar dado el ambiente, permutando también uniformemente los tiempos usados de cada faja para formar los prefijos. Este procedimiento no usa la cara derecha y se puede extender a todas las celdas, aplicándolo condicionalmente a los relojes originales con auxiliares independientes en cada una. En cada cálculo marginal no se condiciona en los auxiliares de las demás celdas.

Llamamos $\mathcal H_j$ al dato que incluye también las dos listas completas de la celda, sin el reparto. Para esas listas sea $C^{(a)}$ la trayectoria de primera línea correspondiente, respete o no el piso. Si $a$ aumenta en $k$, el perfil aumenta en $k$ entre las fajas, en una cantidad entre cero y $k$ en las fajas y no cambia en el exterior. El mismo enunciado con signo opuesto vale para una disminución.

### 3. Un cambio admisible en cada reparto de la zona central

Sea $Q$ un polilogaritmo suficientemente grande. Por [07, (MC3)] en ambos intervalos de longitud $u$, salvo excepción de potencia arbitraria se tiene simultáneamente en las celdas
$$
             u\le n\le4u,\qquad |a-n/2|\le Q\sqrt u .
$$
Se usa $\beta_\lambda\to1$ y los intervalos están en el corredor de la primera línea. Como en [120], podemos exigir además $\|C-C^0\|_\infty\le H/10$ con $H=K_1\sqrt l$, donde $C^0$ es la interpolación en toda la celda. Podemos aumentar de antemano $Q,K_1$ según la potencia de excepción. Se cumple $Q\sqrt u=o(H)$ y $b=o(\sqrt u)$.

Definimos la condición $\mathcal B_j$ en $\mathcal H_j$ por los siguientes requisitos.

* Vale $u\le n\le4u$ y se cumple el test [120, (5)].
* Para todo $a'$ con $|a'-n/2|\le 4Q\sqrt u$, las listas producen un contador legal y $\|C^{(a')}-C^0\|_\infty\le H$.

En esta zona los índices son admisibles para $n$ en el rango indicado. En el acierto simultáneo del párrafo anterior, si vale el test de [120], entonces se cumple $\mathcal B_j$. En efecto la diferencia entre cualesquiera de esas trayectorias y la verdadera es a lo sumo $5Q\sqrt u$, y [120, §3] garantiza el piso y la legalidad por existencia de la trayectoria verdadera. Las coincidencias temporales en las listas se descartan por probabilidad nula. No se afirma que el acierto simultáneo sea medible en $\mathcal H_j$.

En $\mathcal B_j$ el vector **completo** $(g_i)_i$ y por tanto $v_j$ son los mismos para todos los repartos de la zona, por la recuperación de las primeras $f-r$ filas en [120, §3]. Se leen en $\mathcal H_j$, por ejemplo usando el reparto central redondeado. En esta sección se usan esos valores comunes. Escribamos
$$
     \psi(a)=\min\big(1,(2-|a-n/2|/(Q\sqrt u))_+\big).
$$
Con $a$ el reparto verdadero, definimos el sumando auxiliar
$$
     P'_j=\mathbf1_{\mathcal B_j}\psi(a)
           [\Phi(C^{(a)}+v_j)-\Phi(C^{(a-g_j)}+v_j)] ,           \tag{3}
$$
con valor cero si el factor inicial es cero. Sólo intervienen repartos de la zona indicada.

Si $\mathcal B_j$ y $\psi(a)=1$ rigen, el cambio en (3) coincide con el cambio en $P_j$ en la parte interior entre las dos fajas y fuera de la celda. Ambas perturbaciones tienen módulo $\le b$ pues se refieren a celdas disjuntas de las ya procesadas. Por [120, (2)] una diferencia requiere $\mathcal E_R$ y algún corte relevante en las fajas. Si falla $\mathcal B_j$ en la regularidad, se necesita una celda con fallo del test [120, (5)] y con un corte relevante para que $P_j$ no sea cero. En todos los casos de diferencia en el acierto la celda es relevante. Por [120, (6)–(8)] y la última observación de esa nota, sumando los módulos se obtiene
$$
            \sum_j\mathbb E|P_j-P'_j|
                  \le C_\epsilon\ell^\epsilon b^2\ell^{-0.01}/s_m. \tag{4}
$$
En las excepciones se pagan $2b$ por celda y un número polinómico de celdas. La probabilidad de faja se ha promediado con la malla antes de afirmar (4).

### 4. Integración sobre el reparto

Con la cara derecha y $\mathcal H_j$ fijas, en el segundo sumando de (3) hacemos el cambio de índice $a'=a-g_j$. Dondequiera que se evalúe $\psi(a)$ o $\psi(a+g_j)$ con valor no nulo, ambos repartos están en la zona de legalidad en $\mathcal B_j$. El peso es binomial con el mismo factor de normalización, incluso si hay repartos no admitidos fuera de la zona. Por ello, definiendo
$$
   W_j=\mathbf1_{\mathcal B_j}
            \left(\psi(a)-\frac{p_{a+g_j}}{p_a}\psi(a+g_j)\right), \tag{5}
$$
y usando cero en términos fuera de soporte, se obtiene
$$
    \mathbb E[P'_j\mid\mathcal G]
       =\mathbb E[W_j\Phi(C+v_j)\mid\mathcal G],
                  \qquad \mathbb E[W_j\mid\mathcal G]=0 .         \tag{6}
$$
En la derecha de (6) se puede tomar el vector original en $v_j$ porque en el soporte del peso coincide con el común. La segunda afirmación se obtiene haciendo el mismo cambio con el valor constante uno en lugar de $\Phi$. No se postula independencia entre $g_j$ y la forma de la primera línea fuera de la zona de repartos que intervienen en (5).

En esa zona el logaritmo de cada razón $p_{i+1}/p_i$ tiene módulo $\le C Q/\sqrt u$. Así para $0\le g_j\le b$ el cociente en (5) difiere de uno en $\le C Q b/\sqrt u$. Como $\psi$ es Lipschitz de constante $1/(Q\sqrt u)$,
$$
                  |W_j|\le K b/\sqrt u                           \tag{7}
$$
sin excepción. Éste es el motivo de no cortar bruscamente el reparto.

El número de celdas es a lo sumo $K w_M/l$. En (6) podemos cambiar $\Phi(C+v_j)$ por $\Phi(C)$ pagando en el total, por (7), [120, (2)] y la cota de $\Pr(\mathcal E_R)$,
$$
             K (w_M/l)(b/\sqrt u)\, b^2/s_m+O_A(\ell^{-A})
                 \le C b^2\ell^{-0.01}/s_m .
$$
Aquí se usó (2), que se verifica por
$$
      \tfrac23(1+\tau-0.966)+0.03+d-0.801<-0.748 .
$$
En el acierto de [120, §1], $\Phi(C)=D_B$ y en los demás casos hay momentos polinómicos del total de marcas para pagar la excepción. Por fin, $W=\mathbb E[\sum_j W_j\mid\mathcal W]$ satisface el módulo y la media de (1). El promedio sobre las listas y la malla puede tomarse antes de multiplicar por $D_B$, ya que dado el ambiente original esos auxiliares se generan usando sólo la cara izquierda y azar independiente. Así $\mathbb E[\sum_j W_j D_B]=\mathbb E[W D_B]$. Combinamos con (4) y [120, (8)] para obtener (1).

---

<a id="capitulo-122"></a>

## [122] Cancelación entre dos grupos de visitas separados por una franja libre

Se concluye la reducción de [117] empleando la suma por partes de [121] y el test sobre un prefijo de [12, (2)]. La estimación del error antes de la suma por partes está en [120]. Para cuantificar el costo individual local basta una versión algo más débil que la transferencia de supremos de [08, §5]. La deducimos directamente de [111].

### 1. Una regla local de radio corto

En los parámetros de [117, §3] y [120] sea $i$ una fila en el intervalo central $J_0$ y
$$
                    n=\lfloor\ell^{1/10}\rfloor.
$$
Usamos la canónica de menor etiqueta y últimos cruces del libre. En los relojes del intervalo de $9n$ filas que empieza tras $i-4n-1$ filas tomamos como regla $Z_i$ el costo siguiente en la canónica. Si la fila $i$ se visita ponemos cero. De otro modo tomamos el mínimo déficit al sustituir entre dos marcas suyas que encierren a $i$ y estén a lo sumo a $n$ filas de ella a cada lado. Se conservan ambas y es obligatorio **visitar $i$** en la sustitución. Se usa el tope $K_*=(\log(2+\ell))^{200}$, también si no hay candidato. Es la regla de [20, §3] ahora con radio más corto. La restricción canónica a la banda entre sus propios cruces da la misma regla, por herencia. Es invariante por traslación temporal, sin dependencia en $\lambda$, y se lee en un conjunto finito de alternativas dado el orden de las marcas. En caso de duración nula en la banda usamos cero como en [12], lo que cuesta una excepción arbitraria por [08, (2)].

Con $c_i$ el costo de la sola visita en la raíz,
$$
                \mathbb E|Z_i-c_i|\le K/(\ell s_n).               \tag{1}
$$
La media es para la caja determinista. En efecto se tiene $\Pr(O_i)\le K/\ell$ para la omisión canónica por [01, §5]. Por la inserción del mismo apartado $c_i<K_*$ salvo excepción arbitraria. En detalle, eligiendo el corte de la omisión se puede pasar a la primera marca de $i$ en tiempo logarítmico y retirar las recogidas en ese lapso. En los márgenes de la caja cabe ese tiempo por [08, (2)]. Las marcas perdidas pertenecen a lo sumo a $C\Lambda^{12}$ filas consecutivas por la misma duración, con $O(\Lambda)$ marcas cada una en ese lapso, $\Lambda\asymp\log(2+\ell)$.

En la omisión tomemos un óptimo de visita individual. Si entre sus dos encuentros con la canónica inmediatamente antes y después de $i$ cabe el injerto de la regla, vale $Z_i=c_i$. Esto se debe a que las pérdidas en los arcos restantes son no negativas y el arco que contiene $i$ ya es admisible por sí solo. Si un encuentro falta o queda demasiado lejos, hay una banda de altura $\asymp n$ disjunta en marcas, por ejemplo entre distancias $n/4$ y $n/2$ a uno de los dos lados de $i$. En ella los dos tramos son de déficit $\le K_*$ y se aplican [08, (2)] y [08, §3]. En alguna de $O(\Lambda)$ fronteras prefijadas se obtiene separación $\ge c w_n/\Lambda^3$. Usamos [08, (4)] con el indicador de omisión canónica, leído en la cara que contiene a $i$. Si se dispone de dos cortes separados distintos del corte canónico uno al menos está separado de éste por la mitad de la distancia, lo que basta también para esa cota. Se usan la altura de la banda para el ancho de la terna del reparto y la altura de la raíz para el corredor de los perfiles, como en [119, (1)]. La probabilidad es $\le K\Pr(O_i)/s_n$ tras la unión. Esto demuestra (1), pagando las excepciones por momentos del total de marcas. De manera equivalente, la comparación de [119, §2] conserva el último corte canónico al elevar la celda de ese corte, al igual que en [08, §4].

### 2. El precio de la regla en una banda privada

En las solas $9n$ filas y entre extremos en celdas deterministas de anchos $\le w_n$ y diferencia de centros $9n\lambda+O_{\log}(w_n)$, se tiene
$$
               \mathbb E\sup_{\rm extremos}|Z_i|
                          \le K n^{2/3}/\ell .                   \tag{2}
$$
He aquí una prueba sin el ensayo de tres brazos en esta altura. Fijemos la escala de la ventana polinómica. Para todas las elecciones de extremos, por [08, (2)] los cortes alrededor de la fila $i$ de un óptimo están en una ventana determinista de longitud $\le K w_n$. Se suman la incertidumbre en el origen, la variación permitida en la pendiente y el error de duración hasta $i$. El mismo enunciado vale al escoger una representación de la cadena que dé duración cero a la fila omitida, pues se pueden hacer coincidir sus dos cortes y la cadena sigue siendo óptima.

Si se omite $i$, sea $z$ ese tiempo común y tomemos en la malla de paso $\ell$ un intervalo de tiempo de longitud $3\ell$ que contenga $z$ en su tercio central. Se pueden fijar $O(K n^{2/3})$ intervalos posibles, todos interiores a la caja para $\ell$ grande, por los márgenes de proporción fija. Casi seguramente no hay marcas en las puntas de ninguno. En cada extremo del intervalo elegimos la fila activa de la representación por cortes. La primera etiqueta es estrictamente menor que $i$ y la última estrictamente mayor. Ambas distan de $i$ en a lo sumo $C\Lambda^{12}$ filas, pues un tramo completo de $\lceil\Lambda^{12}\rceil$ filas tendría duración $\gtrsim\ell\Lambda^{12}$ por [08, (2)]. La restricción entre esas dos etiquetas inclusivas y dentro del intervalo temporal es óptima libre por sustitución conservando los segmentos exteriores en las filas extremas. Se conserva el tiempo común de la fila $i$.

Unimos sobre las parejas de etiquetas polilogarítmicas, antes de condicionar en cualquier selección. Para cada rectángulo determinista aplicamos [111, (2)] con $w=1$ y umbral cero. La fila rápida es interior y el costo de la condición de regularidad que falta se hace de potencia arbitraria por Chernoff como en [112, §2]. Resulta $\le K/\ell$ por elección. Con el tope de la regla esto da (2), incluyendo los dos lados de las puntas. Se trata de una cota en el supremo, no de una probabilidad puntual para los extremos seleccionados.

### 3. Una estimación condicional para las visitas de la derecha

Sean $B\subset J_0$ y $f$ con los márgenes de [120]. Para cualquier $Y$ de módulo $\le1$ medible en los relojes de las primeras $f$ filas se tiene uniformemente
$$
             |\mathbb E[Y(D_B-\mathbb E D_B)]|\le C\ell^{-1/5}.
                                                                    \tag{3}
$$
La variable $D_B$ es la de [121] y se pone cero en inviabilidad total. La afirmación equivale a una cota en primera media de la diferencia de su media condicional con la media.

En efecto, por [117, (3)–(4)] con $l=M$, el costo en primera media de sustituir $D_B$ por $\sum_{i\in B}c_i$ es
$$
               \le C_\epsilon\ell^{2\tau+12d-5/6+\epsilon}.
$$
La sustitución siguiente por $\sum_{i\in B}Z_i$ cuesta $\le K\ell^\tau/s_n$ por (1). Valen para conjuntos no necesariamente contiguos. Ahora se aplica [12, (2)] a cada $i$, con $n$ como parámetro de radio en lugar de $r$ de esa nota, y $g=n^{2/3}/\ell$ por (2) de aquí. El margen derecho y el izquierdo de la banda son proporcionales a $M$, y el retardo se puede tomar igual a $m$ de [120], ya que $i\ge f+4m$ y $n=o(m)$. En particular $m$ es menor que la mitad del margen izquierdo y excede $n$ por un factor de potencia. El test $Y$ no lee la rejilla exterior del prefijo permitido. Por [12, (2)] para $Y$ y para el test uno,
$$
     \left|\mathbb E[Y(Z_i-\mathbb E Z_i)]\right|
            \le C_\epsilon\ell^\epsilon
                    \frac{n^{2/3}}\ell\frac{s_n}{s_m}.
$$
La regla se emplea con una misma elección de su horizonte auxiliar en ambos tests. Sumando en a lo sumo $M$ filas se paga
$$
               C_\epsilon\ell^{\epsilon+\tau+1/10-0.996/3}.
$$
Como $\tau+1/10-0.996/3<-1/5$, los tres errores, incluyendo los de centrado, dan (3). Se usó el signo en los costos pequeños. El control de las sumas absolutas sin centrado no daría este exponente.

### 4. Cancelación

Bajo las entradas citadas se tiene, en las condiciones de [120] y con $A,B\subset J_0$,
$$
                   |\mathbb E\delta(A,B\mid\varnothing)|
                             \le C\ell^{-5/6-1/400}.               \tag{4}
$$
En [121, (1)] aplicamos (3) con $Y=\ell^{0.748}W$, admisible por [121, (2)] para $\ell$ grande. Como $\mathbb EW=0$, el término $|\mathbb E[W D_B]|$ se acota por $C\ell^{-0.948}$. El resto de [121, (1)] se acota por
$$
                C_\epsilon\ell^{-5/6+1/750+2d-0.01+\epsilon},
$$
con $1/750+2d-0.01<-1/400$. Basta elegir $\epsilon$ suficientemente pequeño. Si los conjuntos están en orden inverso se intercambian sus nombres. En [117, §3] la frontera de los hijos antes del recorte da precisamente un $f$ admisible para cada pareja no vacía. Se concluye [117, (6)–(7)], en particular
$$
 \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
               \le C q_R\ell^{-5/6-2\cdot10^{-6}}                 \tag{5}
$$
para el intervalo interior de $R\asymp\ell^{1+20\cdot10^{-6}}$ filas en la caja determinista de $M\asymp\ell^{1+24\cdot10^{-6}}$ filas. Esta cota sólo controla la diferencia de las medias. La raíz tiene la orientación de los libres y las visitas completas. El paso al centro físico exigirá comparar el costo global del intervalo con el de imponer los cortes de su canónica.

---

<a id="capitulo-123"></a>

## [123] Transferencia de la diferencia de medias a la forma física

Separamos un enunciado de transferencia con parámetros libres de su aplicación a [122]. Los precios de fijar los cortes y de cambiar la altura de la caja madre son diferentes. Se paga el segundo sólo sobre el residuo de la suma de costos individuales locales.

### 1. Hipótesis en una caja intermedia

Sea $\ell$ grande, $\lambda/\ell$ en un compacto de $(0,\infty)$, $\pi$ la canónica inferior de últimos cruces en cajas de filas independientes de Poisson de tasa uno y duración igual al número de filas por $\lambda$. Escribimos $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$ y $K$ para polilogaritmos. Se usan $v,\kappa,b_P,v_2$ de [114, §1] y $\kappa_D$ de [03, (7)] para $D=\sqrt\lambda$. Fijemos
$$
 0<\alpha<1/2,\qquad \alpha<\tau<3\alpha/2,\qquad
 R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
 j=\lfloor(\tau-\alpha)\log_2\ell\rfloor,\quad M=3\cdot2^j R .
$$
Sea $U$ el intervalo central de $R$ filas en la raíz determinista de $M$ filas. Sea $D_U$ el déficit al imponer las visitas en $U$ dentro de la **raíz entera** y $c_i$ el déficit al imponer sólo la fila $i$. Para escribir esperanzas usamos la convención de [117, §2] en inviabilidad. Supongamos que para algún $\rho>0$ y todo $\epsilon>0$
$$
  \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
                  \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6-\rho}.       \tag{1}
$$
Con los insumos de [115] se obtiene
$$
 \begin{split}
  |v(\lambda)-\kappa_D p(\lambda)|+|v(\lambda)-v_2(\lambda)|
     &\le C'_\epsilon\ell^{-11/6-\gamma+\epsilon},\\
  \gamma&=\min\{\rho,\alpha-2\tau/3,(\tau-\alpha)/3\},
     \qquad p(\lambda)=(1+\sqrt\lambda)^{-2}.
 \end{split}                                                          \tag{2}
$$
La estimación es uniforme en los mismos compactos, con ampliaciones fijas para los insumos. No se está variando la pendiente en la hipótesis al elegir la canónica.

### 2. Fijación de los dos cortes

Denotemos por $D^\pi(U)$ el déficit por todas las visitas de $U$ entre sus dos cortes canónicos, con valor cero en inviabilidad y con ambos límites laterales. En esta sección siempre se usa la canónica raíz. Partiendo del intervalo entero de $3\cdot2^jR$ filas, de un intervalo central de tamaño $3\cdot2^kR$, $k\ge1$, se quita el cuarto de la izquierda y después otro cuarto del tamaño original a la derecha. Se itera en la mitad central. En tamaño $3R$ se quita el primer tercio y después el último tercio del tamaño original. Los vértices son enteros y cada división deja ambos hijos de tamaño al menos un cuarto del padre.

En cada división el hijo retirado tiene cero costo asociado al intervalo de visitas $U$. En el evento de viabilidad conjunta se tiene por telescopado
$$
                    D^\pi(U)-D_U=\sum_{P} X_P ,
$$
con los incrementos de [14, §5] para la intersección de $U$ con cada padre. Por [06, (3)] y [10, (1)], hasta $H_*=M$ se cumplen (H), (B), (V) de [14] con $v_*=v_2$ y $B_h=\ell^\eta(1+\sqrt{q_h})$, $\eta>0$ arbitrariamente pequeño. En efecto $M\lesssim\ell^{7/4}$, $q_h h^{-1/3}\le\sqrt{q_h}$ y $q_h\ell^{-5/6}\lesssim\sqrt{q_h}$. El módulo se satisface con $\omega=0$ y a tamaños inferiores a $4\ell$ rige la cota de [14, §1]. Se toman los compactos ampliados, pues [08, (2)] da error relativo $K R^{-1/3}$ en todas las cajas de esta partición. La inviabilidad conjunta y los defectos de regularidad sólo cuestan una excepción de potencia arbitraria, integrable por el segundo momento del total de marcas.

Todos los padres tienen altura $H\ge2R$, por lo que se puede tomar $c_4<\alpha$ en [14, §5]. Con $\zeta<1/20$ en [14, (7)] el término $\ell^{-1+\zeta}$ queda absorbido por $\ell^{-5/6}$. La suma desde $\ell$ hasta $H$ está acotada por $C\ell^{2\eta}q_H/s_H$ por serie geométrica. Aplicando (7) allí con pérdidas pequeñas y sumando las divisiones obtenemos
$$
 \mathbb E|D^\pi(U)-D_U|\le C_\epsilon\ell^\epsilon q_M/s_M
      \le C'_\epsilon\ell^\epsilon q_R
                     \ell^{-5/6-(\alpha-2\tau/3)}.                    \tag{3}
$$
No se aplicó [14] a una división con hijo de tamaño relativo $R/M$.

### 3. Traslado del residuo

Usemos en cada raíz la regla de [10, (7)] de radio $R$ en una banda de $9R$ filas centrada en $U$. Cada costo $\widehat c_i^{\,R}$ se define como en [20, §3], con visita obligatoria en $i$, el mismo tope logarítmico y los dos anclajes conservados. Sea
$$
        F=\left[D^\pi(U)-\sum_{i\in U}\widehat c_i^{\,R}\right]_{-L}^{L},
        \qquad L=\ell^\eta q_R
$$
con $\eta>0$ pequeño fijo y las convenciones de [10, §3] si no se lee un corte o las visitas son inviables. Por [10, (11)] se cumple [12, (G)] con $g_R=q_R\ell^{-5/6}$. El redondeo diádico en lugar del entero superior en [10] mantiene las comparaciones por factores fijos y el margen $c<\alpha$ de esa prueba. En ambas raíces [06, (3)] y [112, (2)] a la altura $R$ aseguran que el recorte no actúa salvo fallo arbitrario. En efecto las omisiones son recorridos de duración a lo sumo polilogarítmica por el vacío de su reloj, la cuenta es $\le K(1+q_R)$ y las marcas para leer los cortes existen por [08, (2)]. Se usan allí pérdidas menores que $\eta$. La regla depende de los relojes y la restricción canónica, es invariante al trasladar los tiempos y no usa $\lambda$. Los supremos sobre celdas son medibles por lectura de las palabras y de los lados de las marcas.

En la primera raíz, [20, (6)] da
$$
 \sum_{i\in U}\mathbb E|c_i-\widehat c_i^{\,R}|
           \le K q_R/s_R+O_A(\ell^{-A})                              \tag{4}
$$
para todo $A$, pues los márgenes son proporcionales y $R=o(M)$. Por (1), (3), (4) queda
$$
       |\mathbb E_M F|
       \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6-\gamma}
$$
ya que $1/s_R\lesssim\ell^{-5/6-\alpha/3}$ y $\gamma\le\alpha/3$.

Tomemos otra raíz determinista de $M_0=\lceil\ell^{120}\rceil$ filas, a la misma pendiente $\lambda$, y un intervalo cualquiera $U'$ de $R$ filas con márgenes $\ge M_0/5$. En ella se usa idéntica regla con $U'$ en lugar de $U$. Aplicamos [12, (2)] dos veces, con el test uno, el mismo horizonte y un retardo igual a la parte entera de un veinteavo de cada altura madre. La separación respecto del radio es de potencia positiva en ambos casos. Resulta
$$
 |\mathbb E_{M_0} F-\mathbb E_M F|
      \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6}(R/M)^{1/3}
      \le C'_\epsilon\ell^\epsilon q_R\ell^{-5/6-(\tau-\alpha)/3}.       \tag{5}
$$
Para cada fila de $U'$ se tiene por la cota por fila de la prueba de [20, (3)] con test uno y $m=\lfloor M_0/100\rfloor$, y por [21, (7)],
$$
       |\mathbb E_{M_0}c_i-\kappa_D p(\lambda)|\le\ell^{-30}.
$$
En [20] se puede tomar el margen $c_0=1/5$. La justificación del uso individual y del alcance en $M_0$ se da en [21, §5]. Con (4) ahora en la raíz auxiliar deducimos
$$
 \left|R^{-1}\mathbb E_{M_0}D^\pi(U')-\kappa_D p(\lambda)\right|
                     \le C_\epsilon\ell^{-11/6-\gamma+\epsilon}.      \tag{6}
$$
Se usaron las mismas dos raíces deterministas en todos los costos locales. El costo completo a extremos aleatorios no se ha tratado como si tuviese la ley a extremos fijados.

### 4. Paso a la forma

En la segunda raíz tomamos un intervalo central $U_3$ de $R_3=2^{\lfloor3\log_2\ell\rfloor}$ filas, redondeando una vez su posición. Por ser potencias de dos se parte en $R_3/R$ intervalos de longitud $R$ con un árbol de mitades exactas. En todos los nodos se exigen todas las visitas. Los incrementos son los de [22, (8)], iguales a los ordinarios. En [22, (A), (D)] usamos [115, (1)] con $Y=7/2$, $H_*=R_3$ y pérdida arbitrariamente pequeña. Así se conserva el residuo $\ell^{-10}$ de (A), sin sustituir prematuramente el centro auxiliar por el físico. La altura mínima de los padres es $2R$ y se pueden tomar $c_1<\alpha$ y referencia $\lambda$. Entre la media por fila del déficit en $U_3$ y el promedio de las medias por fila de las hojas hay una diferencia en módulo de a lo sumo
$$
  C_\epsilon\ell^\epsilon
       \sum_{h=2R,4R,\ldots,R_3} \frac1{\ell s_h}
       \le C'_\epsilon\ell^{-11/6-\alpha/3+\epsilon}.               \tag{7}
$$
En efecto hay $R_3/h$ nodos de altura $h$. El telescopado puede fallar en inviabilidad, pagada como en §2 en la raíz de altura polinómica $M_0$.

En $U_3$ la pendiente efectiva $\mu$ cumple $|\mu-\lambda|/\ell\le K R_3^{-1/3}$ por [08, (2)]. Por [115, (2)] integrado como en [115, §3] se obtiene $|v(\mu)-v(\lambda)|\le K\ell^{-1}R_3^{-1/3}$. Usando [115, (6)] en la subcaja escogida por la canónica e integrando con los topes de §2,
$$
 \left|R_3^{-1}\mathbb E_{M_0}D^\pi(U_3)-v(\lambda)\right|
    \le C_\epsilon\ell^\epsilon
             \left(\ell^{-1}R_3^{-1/3}+
                      (1+\sqrt{q_{R_3}})/R_3\right)
    \le C'_\epsilon\ell^{-2+\epsilon}.
$$
Las hojas satisfacen (6) uniformemente. Con (7) y [03, (13)] queda (2), ya que $\gamma\le\alpha/3<1/6$. En el paso a (7) sólo importa la media y no se supuso independencia entre incrementos.

### 5. Aplicación al intervalo de [122]

Para $\delta=10^{-6}$ tomemos $\alpha=20\delta$, $\tau=24\delta$. La hipótesis (1) es [122, (5)] con $\rho=2\delta$. Las dos pérdidas restantes de (2) dejan ganancias $4\delta$ y $4\delta/3$, respectivamente. Resulta
$$
       v(\ell)=\kappa\ell^{-1}-b_P\ell^{-3/2}
                   +O_\epsilon(\ell^{-11/6-4\delta/3+\epsilon}).      \tag{8}
$$
En el enunciado de [114, §4] con el centro $\chi_2$ y la pendiente libre $\beta=1+\ell^{-1/2}$, el nuevo error en el campo respecto del centro exacto, en unidades verticales, es a lo sumo
$$
       C_\epsilon\left(K^{2/3}\ell^{-7/3-4\delta/3+\epsilon}
                    +K^{1/3}\ell^{-3/2}\right).                     \tag{9}
$$
Aquí $K$ vuelve a denotar el parámetro de filas del campo, no un polilogaritmo. Se usa [115, (2)] en el segundo término y las escalas $\sigma\sim\sqrt\ell K^{1/3}$, $\tau_{\rm esp}\sim2\ell K^{2/3}$. En una altura con $\ell=t/k$ sólo aparece el primer término con $k$ en lugar de $K$. En consecuencia para $k,K\to\infty$, $\ell\to\infty$ con crecimiento en $\ell$ acotado por una potencia fija $\nu<7/2+2\delta$ se obtienen por [59, (1)–(3)] el paisaje en ley en la topología uniforme en compactos de $s<t$ para las interpolaciones y Tracy–Widom GUE para
$$
       \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell-b_P k/\ell^{3/2}}
                 {\sqrt t\,k^{-1/6}} .
$$
Para los campos crudos se tiene convergencia uniforme en probabilidad en cada compacto en el acoplamiento de [59] simultáneamente para todos los perfiles entre semilla y plano y con los dos redondeos. Para la ley en el espacio de funciones continuas se usan las interpolaciones multilineales de [59, §6] en mallas deterministas de paso tendiente a cero, con asignación de cero a vértices inválidos o no finitos. Se permite una selección medible de perfiles aun escogidos con los relojes y distinta en cada vértice. Para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$, $\ell=T/K$ en el segundo caso, alcanza todo
$$
                    0<a<\frac{7+4\delta}{9+4\delta},
$$
incluido $7/9$. Es una afirmación de suficiencia con dos correcciones explícitas. Con la forma y el apoyo físicos la prueba de [59] para todos los exponentes fijos $0<a<1$ es independiente de (1) y de la cancelación con signo. Tampoco (8) identifica un tercer coeficiente.

---

<a id="capitulo-124"></a>

## [124] Invariancia del déficit al variar la primera línea de RSK

El test de inversión de [04, §3] conserva los relojes iniciales y el último cruce de la canónica. Se demuestra que, con un margen en la brecha, conserva también **el perfil completo de los déficits truncados** al pedir visitas en esas filas iniciales. Incluye los puntos exteriores a la ventana que se cambia. La proposición es determinista.

### 1. Enunciado

Trabajamos con $f$ filas y palabras finitas. Dos realizaciones se escriben en una lista común de $N$ instantes que contiene todos sus tiempos de salto. En cada instante cada sistema tiene a lo sumo una marca, permitiendo el símbolo vacío. El corte $t$, $0\le t\le N$, incluye los primeros $t$ instantes. Se representan así los dos lados de cada tiempo. En cada realización el contador de la fila $i$ es $Y_i$ y el perfil libre de las primeras $i$ filas es $C_i$, con $C_0=0$. Por [04, §3],
$$
 K_i(t)=\max_{0\le s\le t}(C_{i-1}(s)-Y_i(s)),\qquad
 C_i=Y_i+K_i,\qquad R_i=C_{i-1}-K_i.
$$
La condición de que a lo sumo una fila tenga una marca en cada tiempo permite usar un mismo corte para la llegada y la salida. Se tiene
$$
 K_i(t)=\min\{K_i(N),\min_{u\ge t}(C_i(u)-R_i(u))\}.              \tag{1}
$$
En efecto $C_i(u)-R_i(u)=K_i(u)+Q_i(u)$ con $Q_i=C_i-C_{i-1}\ge0$. Si $K_i$ aumenta después de $t$, justo antes de su primer aumento $Q_i$ es cero. Si no aumenta se usa el terminal.

Fijamos $1\le k<f$ y definimos, a partir de $C_k$,
$$
 B_k=C_k,\quad B_i(t)=\max_{s\le t}\{B_{i-1}(s)+R_i(t)-R_i(s)\},
 \quad G_i=C_i-B_i\qquad (k<i\le f),
$$
con $G_k=0$. Se tiene $G_i\ge0$ por (1) o por inducción. $G_f$ es la cantidad llamada $G_k$ en [120, (4)], donde el subíndice indicaba el nivel de entrada. Aquí todos los subíndices de $G$ indican el de salida.

Sean dos realizaciones con los mismos $R_i$ y los mismos terminales $C_i(N)$ en todos los niveles. Una tilde denota la segunda realización. Dado un entero $b\ge1$, supongamos
$$
 C_f(t)\ne\widetilde C_f(t)
   \quad\Longrightarrow\quad
           \min(G_f(t),\widetilde G_f(t))\ge b+2.                 \tag{2}
$$
Para $A\subseteq\{1,\ldots,k\}$, sea $C_{i,A}$ el perfil que exige una visita en cada fila de $A$ para $i\ge k$, igual a $-\infty$ en inviabilidad, y
$$
            d_i(t)=\min\{b,C_i(t)-C_{i,A}(t)\}.
$$
Entonces coinciden los relojes hasta $k$ y, simultáneamente para todos los conjuntos $A$ y todos los cortes de la lista,
$$
                   d_i(t)=\widetilde d_i(t)\qquad(k\le i\le f).
                                                                    \tag{3}
$$
Además dentro de un intervalo de cortes donde $G_i>b$ el valor de $d_i$ es constante. Esto último vale con una sola realización.

### 2. Propagación hacia atrás

Por (1) e igualdad de terminales, si $C_{i-1}(t)<\widetilde C_{i-1}(t)$, entonces $K_i(t)<\widetilde K_i(t)$. En la primera realización hay un $u\ge t$ donde
$$
 K_i(t)=C_i(u)-R_i(u),\quad C_i(u)<\widetilde C_i(u).
$$
En particular $K_i$ es constante de $t$ a $u$ y $Q_i(u)=0$. De aquí y de las definiciones se deduce
$$
 G_i(u)\le G_{i-1}(t),\qquad G_i(u)\le G_i(t).                   \tag{4}
$$
Para la primera desigualdad se prueba $s=t$ en $B_i(u)$ y se usa $C_i(u)=R_i(u)+C_{i-1}(t)-R_i(t)$. Para la segunda, $B_i(u)\ge B_i(t)+R_i(u)-R_i(t)$ y $C_i(u)\le C_i(t)+R_i(u)-R_i(t)$.

Bajando desde (2), en todo punto donde difieren los dos perfiles $C_i$ la brecha $G_i$ de la realización **menor en ese punto** es $\ge b+2$. En efecto el paso de $i$ a $i-1$ usa (4) en el mismo sistema, y si el orden se invierte se intercambian los nombres. Esto implica $C_k=\widetilde C_k$ porque $G_k=0$ en ambas realizaciones. Por (1) se recuperan de forma única todos los relojes hasta $k$. Ahora $B_i=\widetilde B_i$ en cada nivel y el mismo margen de brecha vale también para la realización mayor donde $C_i$ difiere. Además
$$
 C_{i-1}(t)\ne\widetilde C_{i-1}(t)
       \quad\Longrightarrow\quad\min(G_i(t),\widetilde G_i(t))\ge b+2 .
                                                                    \tag{5}
$$
Si $C_i(t)$ difiere ya lo sabemos. Si coincide se usa la segunda desigualdad de (4) en el sistema que da el valor menor en $i-1$.

### 3. Cuándo puede variar el costo a lo largo del tiempo

Para $i>k$ y $t\ge1$ vale
$$
                   d_i(t-1)\ne d_i(t)\ \Longrightarrow\ G_i(t)\le b.
                                                                    \tag{6}
$$
En efecto tomemos en el corte con el mayor valor de $d_i$ un óptimo libre y en el otro un óptimo con las visitas de $A$, que allí es viable con déficit $\le b-1$. Si comparten una marca de las filas $k+1,\ldots,i$, intercambiamos los prefijos hasta esa marca. Se obtiene una cadena de visitas al corte de mayor déficit y una libre al otro con la misma suma de pesos, contradicción incluso si el primero era inviable. Así son disjuntas en esas filas.

Apliquemos la duplicación de [04, §3] en el nivel $k$. Se ponen antes de las filas $k+1,\ldots,i$ dos copias de $C_k$, con cada par de aumentos en orden decreciente de etiquetas. Las dos primeras longitudes de la palabra hasta $t$ son $C_i(t)$ y $B_i(t)$. Para comprobarlo, la entrada en el resto tras las dos copias es $C_k$, pues no se toman los dos aumentos de un par. En la palabra de las letras expulsadas de la primera línea aparece además de $R_{k+1},\ldots,R_i$ una copia de $C_k$ como letra menor. En cada par duplicado, si hay una expulsión en el resto ésta viene antes de la expulsión de la copia alta por la baja. Así el libre de la palabra expulsada cumple exactamente la recursión de $B_i$, ya que letras simultáneas en orden decreciente no se pueden acumular en una misma cadena. La primera longitud de la palabra expulsada es la segunda original por la inserción RSK.

En cada cadena anterior se sustituye el prefijo hasta $k$ por la lista de aumentos de $C_k$ hasta su cruce usando una copia distinta en cada una. Esto no baja los pesos, y deja las cadenas disjuntas en todo el sistema duplicado. Se miran ambas hasta $t$, sin necesidad de utilizar el último instante. La pérdida total respecto de $2C_i(t)$ es a lo sumo $b-1+1$, pues $C_i(t)-C_i(t-1)\le1$. Por Greene,
$$
                     C_i(t)+B_i(t)\ge2C_i(t)-b ,
$$
que da (6).

### 4. Propagación hacia adelante

Para $i>k$ la regla exacta en un instante es
$$
 d_i(t)=\min\{b,\ d_i(t-1)+K_i(t)-K_i(t-1),\ d_{i-1}(t)+Q_i(t)\}.
                                                                    \tag{7}
$$
Se separa el cruce a la última fila en $s=t$ o $s\le t-1$, y en este último caso se añaden las marcas de la fila $i$ del instante $t$. Al restar de $C_i(t)$ aparecen los dos cargos no negativos de (7). Por su signo se pueden truncar ya a $b$ los déficits de entrada. El mismo argumento comprende valores infinitos antes del truncamiento.

Inducimos en $i$ y luego en $t$. El nivel $k$ se conoce por §2 y en $t=0$ el dato sólo depende de si $A$ es vacío. Si coinciden $K_i(t),K_i(t-1),Q_i(t)$ en las dos realizaciones se usa (7). En caso contrario difieren $C_i(t)$, $C_{i-1}(t)$ o $C_{i-1}(t-1)$ porque $K_i=C_{i-1}-R_i$. En los dos primeros casos ambas brechas de nivel $i$ en $t$ son $\ge b+2$ por §2. En el último lo son en $t-1$ por (5) y por tanto en $t$ son $\ge b+1$. En efecto $B_i$ aumenta a lo sumo una unidad por instante por el orden de las expulsiones de §3. En todos estos casos (6) muestra que los dos déficits truncados conservan sus valores del instante anterior. Esto termina la inducción, incluyendo los instantes vacíos de uno de los sistemas.

### 5. Dos extensiones y control finito

Se puede sustituir $C_{k,A}(s)$ por $C_k(s)-e(s)$ para cualquier función común $e$ de los cortes con valores en los enteros no negativos o $+\infty$. Por definición se maximiza en el corte $s$ de entrada al resto y se usa ese pago, sin imponer visitas adicionales. La operación de §3 intercambia los datos de entrada junto con el tramo hasta la marca común y conserva la suma, y al sustituir por las copias de $C_k$ se usa $e(s)\ge0$. Por tanto (3), (6), (7) valen también en esta variante. Esto incluye exigir un solo corte de entrada al resto.

En los datos de [120, §3] basta tomar $k$ anterior a una banda libre de visitas y posterior o igual a la última exigencia de la cara. Con el test (5) de esa nota y $2H\ge b+2$ todas las realizaciones legales dentro del tubo de ese test tienen brecha $\ge b+2$ en la celda. Por (3) y (6) de aquí, el costo truncado exacto al nivel $f$ es **común en toda la fibra del tubo y en todos los cortes de la celda**. Fuera de la celda todo el perfil de costos truncados coincide entre realizaciones, sin exigir allí una brecha. La aplicación admite cualquier número finito de grupos de visitas a la vez. Esto evita la aproximación de [120, §2]. No se ha supuesto que la línea interpolada sea una realización de los relojes.

El programa de comprobación de la inversión sirvió para buscar un contraejemplo antes de la demostración. Con $k=1$ ensaya el desplazamiento de un aumento de primera línea a través de una expulsión, conservando **el tiempo de la expulsión** al alinear las dos listas. En cada entrada compara el costo de cruzar inmediatamente después del aumento elegido de la fila uno, incluyendo el corte cero. Recorre todas las palabras de nueve instantes con tres y cuatro letras, respectivamente, y dos muestras de palabras más largas. Entre los $14046+203153+94749+109001$ pares aceptados con brecha mínima positiva no se encontró un cambio de esos costos a profundidad estrictamente menor que la brecha. La verificación no se usa para reducir el margen de (2).

---

<a id="capitulo-125"></a>

## [125] Desplazamientos en una malla y momentos del peso

Usamos [124] para trasladar un perfil en los nodos de una malla. El reparto binomial en dos intervalos vecinos permite promediar el movimiento de un nodo sin fijar las posiciones interiores. La estimación de momentos usa que, en ese movimiento, se conserva el costo de visitas en **todos** los demás nodos. No se condiciona a un buen comportamiento del resto de la malla.

### 1. Ley y malla

Sean $f$ filas independientes de Poisson de tasa uno en $[0,T]$, $1\le k<f$. Usamos la notación de [124], con $C=C_f$ y $G_f=C-B_f$ para el nivel de entrada $k$. Todos los tamaños, tiempos y números de intervalos están acotados por potencias fijas de $\ell$. $K$ permite polilogaritmos de $\ell$. Tomamos una malla de nodos deterministas
$$
          x_0<x_1<\cdots<x_N<x_{N+1},\qquad x_i-x_{i-1}=d^2
$$
en $(0,T)$. Los $N$ nodos interiores se procesan en orden creciente. Para enteros $b,B$ y $\eta>0$ fijo pedimos
$$
                  1\le b\le B\le d\ell^{-\eta}.
$$
Si $I_j=[x_{j-1},x_{j+1}]$, $1\le j\le N$, sea $C_j^0$ el perfil interpolado linealmente entre las puntas de $I_j$, conservando el exterior. Usamos el siguiente supuesto de regularidad de la ley original. Para cada $A_0>0$ se puede elegir un polilogaritmo $Q\ge1$ tal que, salvo fallo $O_{A_0}(\ell^{-A_0})$, simultáneamente
$$
 \begin{split}
 n_j&=C(x_{j+1})-C(x_{j-1})\in[d^2,4d^2],\\
 a_j&=C(x_j)-C(x_{j-1}),\qquad
        |a_j-n_j/2|\le Qd,\qquad
              \|C-C_j^0\|_\infty\le Qd .                         \end{split}\tag{1}
$$
No hay marcas en los nodos casi seguramente. Se admiten ambos lados de cada tiempo de marca.

Sea $g_j\in[-b,b]\cap\mathbb Z$ función de los datos siguientes, por la misma o por distintas reglas deterministas.

* Los relojes hasta $k$, los terminales, los $R_i$ y los datos deterministas.
* Los déficits de [124, (3)] a tope $B$ al nivel $f$, en todos los puntos, para cualquier familia de conjuntos de visitas contenidos en $\{1,\ldots,k\}$.

Se toman funciones medibles de esos datos en tiempo físico, sin las posiciones de las marcas originales no determinadas por ellos. En particular los valores pedidos no leen la rejilla artificial de tiempos de [124]. Ponemos $g_0=g_{N+1}=0$ en los extremos.

### 2. Trayectoria desplazada

Sea $\Phi$ un funcional medible sobre perfiles por tramos, de módulo $\le b$. Puede depender también de datos aleatorios independientes de las $f$ filas. Fijada una lista $v=(v_0,\ldots,v_{N+1})$ de enteros de módulo $\le b$, nulos en los extremos, definimos $\Psi(v)$ como la **media auxiliar** de $\Phi(C^v)$ dada la realización original completa. El perfil $C^v$ se deja fijo fuera de la malla y en cada nodo tiene altura $C(x_i)-v_i$. En $(x_{i-1},x_i)$ el número de aumentos originales se modifica en
$$
                            v_{i-1}-v_i .
$$
Si el número debe disminuir se borra un subconjunto uniforme de la cantidad necesaria. Si debe aumentar se añaden tantos puntos uniformes independientes en el intervalo. Se conservan los puntos en los intervalos sin modificación. Se usan elecciones independientes entre intervalos. Si alguna cuenta efectiva fuera negativa se puede completar allí por un salto entero en el punto medio que realice la diferencia y extender $\Phi$ acotadamente. Esto no ocurre bajo (1) para $\ell$ grande. En todas las trayectorias así construidas con cuentas no negativas se tiene $\|C^v-C\|_\infty\le b$ por monotonía del cambio entre nodos, con los dos lados en las marcas.

Denotemos por $v^{(j)}$ la lista que toma $g_i$ en $i\le j$ y cero en el resto. Escribamos $\Psi_j=\Psi(v^{(j)})$, en particular $\Psi_0=\Phi(C)$. Los vectores utilizados dependen de la realización original. Aumentamos $Q$ hasta que $Q\ge\log^2(2+\ell)$. Fijemos $H=1000 Qd$. Llamemos bueno al nodo $j$ si $d^2\le n_j\le4d^2$, $\|C-C_j^0\|_\infty\le H$ y
$$
            \inf_{t\in I_j}\{C_j^0(t)-B_f(t)\}>4H .                \tag{2}
$$
El término $B_f$ de la definición se calcula con el $C_k$ verdadero. Sea $\mathcal B_j$ este suceso, que a priori podría depender del interior del intervalo.

### 3. Fórmula de cambio y estimaciones

En la notación $a=a_j$, $n=n_j$ sea $p_a=2^{-n}\binom n a$ y
$$
 \psi(a)=\min\{1,(2-|a-n/2|/(Qd))_+\},\qquad
 W_j=\mathbf1_{\mathcal B_j}
    \left(\psi(a)-\frac{p_{a+g_j}}{p_a}\psi(a+g_j)\right).         \tag{3}
$$
Se usa peso cero fuera del soporte. Entonces
$$
 \begin{split}
 |W_j|&\le K b/d,\qquad
 |\mathbb E W_j|\le C_A\ell^{-A},\\
 \left|\mathbb E\big[\mathbf1_{\mathcal B_j}\psi(a)
              (\Psi_{j-1}-\Psi_j)\big]-\mathbb E[W_j\Psi_{j-1}]\right|
    &\le C_A\ell^{-A}                                             \end{split}\tag{4}
$$
para cualquier $A>0$. Además, para todo entero $p\ge1$ y todo intervalo de índices internos $J$ no vacío,
$$
       \mathbb E\left|\sum_{j\in J} W_j\right|^{2p}
                 \le K_p |J|^p (b/d)^{2p}.                       \tag{5}
$$
Cada peso sólo lee las $f$ filas. Las estimaciones (4)–(5) no necesitan la probabilidad alta de (1). Basta el crecimiento indicado de $Q$ y $b/d\le\ell^{-\eta}$. La regularidad en (1) permitirá después contar los cambios que se descartan.

#### Ley en un par de intervalos

Fijamos el exterior de $C$ en $I_j$ con las dos alturas extremas, los terminales y los $R_i$. También se pueden fijar los datos independientes de $\Phi$. Por [04, §3] o [121, §2] la ley interior está dada por $n$ puntos uniformes independientes en el par de intervalos con el piso de la primera línea. Antes del piso el reparto es binomial de pesos $p_a$ y, dado $a$, las dos listas de $a$ y $n-a$ puntos son uniformes independientes. La densidad constante en el simplex se toma con los terminales fijos y sin fijar la lista de tiempos de las marcas originales.

En estos datos, si no hay realización legal en $\mathcal B_j$, los dos lados del cambio en (4) y el peso son cero. Si hay una, entonces toda trayectoria unitaria que una los extremos en $I_j$ y esté a distancia $\le H$ de $C_j^0$, sin coincidencias con los tiempos expulsados, es legal y pertenece a $\mathcal B_j$. En efecto para la primera realización $G_f>3H$ en $I_j$ por (2). Con los $R_i$ y los terminales fijos la inversión al nivel $k$ tiene la forma de [120, (4)]. Cada opción de su ínfimo con punto final en $I_j$ supera al mínimo en $>3H$. Una variación interior de tamaño $\le 2H$ no cambia el resultado de la inversión. Tampoco cambia $B_f$, que domina el piso $L_{R_{2:f}}(0,\cdot)$ por concatenación a partir de $C_k$ como en [120, §3]. La candidata domina $B_f$ en el intervalo, y en el exterior respeta el piso original. Se verifica así la legalidad, incluidos los terminales, y nuevamente la brecha $>3H$. Las existencias de realizaciones se entienden en la completación de la ley exterior. Pueden decidirse con palabras finitas y desigualdades entre tiempos y cuerdas.

Por [124, (3)] todo el vector $g$ es el mismo para esas trayectorias, pues $3H>B+2$. Lo mismo se cumple para cada $W_i$ con $|i-j|\ge2$. El interior de $I_i$ no cambia, las puntas permanecen fijas y los datos de (2) son invariantes por la igualdad de $C_k$. La cota sobre la desviación de cuerda en $\mathcal B_i$ tampoco cambia. Para las funciones medibles comunes se puede usar una versión dada por promediar en las realizaciones del tubo cuando existen.

#### Retirar el piso en la zona central

Para $n\in[d^2,4d^2]$ y $|a-n/2|\le4Qd$, antes del piso y dado $a$, la trayectoria se mantiene en el tubo de tamaño $H$ salvo probabilidad $O_A(\ell^{-A})$ para todo $A$. Su media lineal a trozos difiere de $C_j^0$ en a lo sumo $4Qd$. Para cada mitad se puede estimar la desviación en una malla de $n$ subintervalos iguales por las colas binomiales en los vértices. Entre ellos se usa la monotonía y el incremento esperado $\le1$. La cota total es $C(n+1)\exp(-cQ^2)$. Por el mismo argumento el reparto cae en la zona central con excepción de orden arbitrario. Por tanto en los datos con alguna realización buena, el normalizador del piso es $1-O_A(\ell^{-A})$. Para los sumandos de (4) se pueden usar los valores comunes y las dos listas uniformes **sin piso**, omitir el indicador de tubo y poner uno por el normalizador. La diferencia de esperanzas es $O_A(\ell^{-A})$, usando antes una potencia mayor. Se pueden extender los valores comunes a todas las trayectorias auxiliares. El primer módulo de (4) resulta de que donde interviene alguna de las dos evaluaciones de $\psi$ se tiene $|a-n/2|\le3Qd$ y
$$
 \left|\log(p_{a+g_j}/p_a)\right|\le C Q b/d,\qquad
          |\psi(a+g_j)-\psi(a)|\le b/(Qd).
$$
En particular todos los integrandos están acotados por polinomios y las regiones que se retiran no inflan los errores.

#### El desplazamiento de un nodo

En esas listas uniformes, después de las operaciones de §2, cada lista modificada es de puntos uniformes independientes para su cantidad efectiva. Vale tanto por borrado uniforme como por adición de puntos nuevos. Para $v^{(j)}$ las dos cuentas son
$$
          a+g_{j-1}-g_j,\qquad n-a+g_j.
$$
Son precisamente las cuentas de $v^{(j-1)}$ al reparto $a-g_j$. En la zona utilizada están dentro de los rangos viables porque $b=o(d)$. Las demás modificaciones son idénticas en ley, incluso con cambios de cuenta vecinos, pues el vector $g$ es común y las elecciones auxiliares se hacen independientemente entre intervalos. La altura inicial modificada de $I_j$ también es la misma. En particular no se afirma que las listas resultantes sean independientes de las originales.

Así la esperanza condicional de $\Psi_j$ al reparto $a$ con la medida de cálculo anterior es la de $\Psi_{j-1}$ al reparto $a-g_j$. Reindexar la suma con peso $p_a\psi(a)$ da (4). La misma cuenta con el funcional constante uno da la estimación para $\mathbb EW_j$, también condicionalmente a los datos exteriores. No es necesario que los $g_i$ tomen valores no negativos.

#### Momentos

Separemos en $J$ las dos paridades. Al desarrollar la potencia $2p$ en una paridad, si hay un índice $j$ de multiplicidad uno se fijan los datos exteriores correspondientes a $I_j$. Los otros factores son constantes en el tubo legal de $\mathcal B_j$ por la invariancia de arriba. Fuera de éste $W_j=0$. Por la estimación condicional de la media el producto tiene esperanza $O_A(\ell^{-A})$ para cualquier $A$. Los productos restantes contienen a lo sumo $p$ índices diferentes, hay a lo sumo $C_p |J|^p$ de ellos y se usa el primer módulo de (4). Las cantidades de índices y $d$ son de orden polinómico, por lo que se absorben los errores eligiendo $A$ grande. La desigualdad de la suma de dos potencias da (5).

En particular para todo $\epsilon>0$, salvo excepción de potencia arbitraria,
$$
        \max_{0\le u\le N}\left|\sum_{j=1}^{u} W_j\right|
                 \le \ell^\epsilon \sqrt N\, b/d .                 \tag{6}
$$
Basta Markov en (5) con $p$ suficientemente grande y la unión sobre extremos. En ningún punto se condicionaron los conteos de las dos paridades a ser simultáneamente independientes.

---

<a id="capitulo-126"></a>

## [126] Peso de la interacción con visitas en ambos extremos

Extensión de [120]–[121] por los perfiles invariantes de [124] y la malla de [125]. El tamaño de las perturbaciones se mide **después** de restar una constante por grupo. El número total de nodos entra con potencia $1/2$.

### 1. Hipótesis y conclusión

En la ley de [119, §1] de $M$ filas de Poisson y duración $T=M\lambda$, $\lambda\asymp\ell$, tomemos una frontera $f$ y $m$ filas libres de requisitos antes y después, con $f-m$ y $M-f-m$ al menos una proporción fija de $M$. Sean
$$
 A_0\subseteq A_1\subseteq[1,f-m],\qquad
 B_0\subseteq B_1\subseteq[f+m+1,M]
$$
conjuntos deterministas de filas. Los libres $C,F$ de [120] se cortan en $f$. Los perfiles $C_{A_i},F_{B_i}$ exigen respectivamente las visitas en cada cara. Escribamos $L=\sup(C+F)$ y $D_S=L-L_S$ para la pérdida al imponer $S$ en la caja entera. Usamos cero para todas estas pérdidas si son inviables las visitas completas. Sea
$$
 \delta_*=\delta(A_1\setminus A_0,B_1\setminus B_0\mid A_0\cup B_0)
$$
con el signo de [117, (1)]. Fijamos $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$. Para $\eta>0$ fijo pedimos
$$
 \ell^\eta\le m,\quad 1\le b\le B\le d\ell^{-\eta},
                 \quad d\le s_m\ell^{-\eta},                       \tag{1}
$$
con $b,B$ enteros. Supongamos que hay constantes enteras deterministas $a_i,e_i\in[0,B-b]$ tales que, salvo fallo de potencia arbitraria, en todo corte $z$ con $C(z)+F(z)\ge L-20B$,
$$
     |C(z)-C_{A_i}(z)-a_i|\le b,\qquad
     |F(z)-F_{B_i}(z)-e_i|\le b,\qquad i=0,1 .                    \tag{2}
$$
Pedimos también en la frontera $f+m$ **la cota inferior de la derecha**. En notación de perfiles de esa frontera, cuando $C_{f+m}+F_{f+m}\ge L-20B$ debe cumplirse $F_{f+m}-F_{f+m,B_i}\ge e_i-b$. Es suficiente el fallo de potencia prefijada tan grande como exijan las cotas, el grado de las cajas y la integración de los momentos. Las elecciones de márgenes y de $\eta$ no dependen de la caja particular. Para $Y$ de módulo $\le1$ legible en los relojes de las primeras $f$ filas, pongamos
$$
          \mathcal D=\sup_Y\big|\mathbb E[Y(Z-\mathbb E Z)]\big|,
                    \qquad Z=D_{B_1}-D_{B_0}.
$$
Entonces, para todo $\epsilon>0$,
$$
 |\mathbb E\delta_*|\le C_\epsilon\ell^\epsilon
   \left[
    \frac{b s_M}{d^2}\mathcal D
     +\frac{b^2}{s_m}\left(\frac d{s_m}+\frac{b s_M}{d^2}\right)
   \right] .                                                      \tag{3}
$$
Se incluyen los conjuntos vacíos. Se requiere control de los costos individuales de las caras como en (2), no una cota de déficits relativos $D_S$ para todo conjunto de exigencias previas.

### 2. Detección a la derecha y aproximación sobre nodos buenos

Escribamos $[u]_b=\max(-b,\min(b,u))$ con la convención correspondiente en infinito y
$$
  g_i(z)=[C(z)-C_{A_i}(z)-a_i]_b,\qquad
  h_i(z)=[F(z)-F_{B_i}(z)-e_i]_b .
$$
Sea
$$
 \Phi(Y)=\tfrac12\big\{\sup_z(Y(z)+F(z)-h_0(z))
                       -\sup_z(Y(z)+F(z)-h_1(z))\big\}.
$$
Se tiene $|\Phi|\le b$. En la regularidad de (2),
$$
      \delta_*=2(\Phi(C-g_0)-\Phi(C-g_1)),
       \qquad 2\Phi(C)=Z-(e_1-e_0).                               \tag{4}
$$
En efecto las exigencias sin truncamiento cuestan a lo sumo $2B$ en un corte óptimo libre, de modo que ningún máximo real utilizado en (4) requiere cortes con déficit libre mayor que $2B$. Los máximos truncados para $Y=C+u$, $\|u\|_\infty\le b$, sólo necesitan cortes **relevantes**, es decir con $C+F\ge L-20b$. Se ha usado viabilidad completa salvo excepción arbitraria como en [06, §2] o por la suma de $M$ exponenciales de tasa uno.

Sea $\mathcal E$ la existencia de dos cadenas de déficit $\le20b$ disjuntas en marcas en las $m$ filas posteriores a $f$. Si $\Phi(C+u)\ne\Phi(C+u')$, con módulos de las perturbaciones a lo sumo $b$, necesariamente ocurre $\mathcal E$ en la misma regularidad. Como en [120, §1] se toman los maximizadores del lado estrictamente mayor al multiplicar por dos y pasar los términos negativos al otro lado. Usando los sufijos con exigencias, compartir una marca en la banda permitiría intercambiar las colas conservando los requisitos de los dos máximos del lado menor, incluidos los dos cargos constantes. Esto da contradicción, pues en esos cortes los $h_i$ son los costos reales centrados. Por tanto los dos sufijos exigidos son disjuntos en la banda.

Para obtener testigos de $\mathcal E$ hay que recuperar los cargos $e_i$, que pueden ser mayores que $b$. Las cadenas formadas por los prefijos libres y esos sufijos reales cuestan $\le4b+e_i+b$ respecto de $L$ ya que la maximización perturbada pierde a lo sumo $4b$ en la comparación libre. En particular tienen déficit menor que $20B$. A su paso por $f+m$ se reoptimiza libremente todo el resto de cada cadena. Se gana al menos $e_i-b$ por la última hipótesis, al tiempo que se conservan los tramos disjuntos de las $m$ filas. Ambas cadenas pasan a tener déficit $\le6b$. Si se usan supremos basta aproximarlos con error menor que $b$ y que un cuarto de la diferencia estricta. Queda probada la detección. Por [119, (2)] se tiene $\Pr(\mathcal E)\le K b/s_m$.

Cubramos el corredor fijo $|z-f\lambda|\le K_0 w_M$ por una malla de paso $d^2$, con dos intervalos adicionales en cada extremo. Se elige $K_0$ polilogarítmico que contenga todos los cortes relevantes salvo fallo arbitrario por [08, (2)]. Los intervalos son interiores a $[0,T]$ para $\ell$ grande. En [125] tomamos $k=f-m$ y el número de nodos interiores es $N\le K w_M/d^2$. La regularidad (1) de esa nota se deduce de [07, (MC3)] en el corredor ampliado y de que $1+\lambda^{-1/2}\to1$. Fijamos las pérdidas de excepción tan grandes como hagan falta para todas las sumas de esta prueba. Se aplica [125] con desplazamientos en los nodos interiores iguales a $g_i(x_j)$ para un $i$ fijo. Estos son funciones de los déficits a tope $B$ incluso en inviabilidad, por $0\le a_i\le B-b$.

Sea $\mathcal Z$ la existencia de algún corte relevante en un $I_j$ de nodo malo, es decir que falla $\mathcal B_j$ de [125]. Entonces
$$
       \Pr(\mathcal Z)\le K d/s_m,\qquad
       \Pr(\mathcal Z\cap\mathcal E)\le K (b/s_m)(d/s_m).          \tag{5}
$$
En efecto, en la regularidad de (1) de [125] el fallo requiere un $y\in I_j$ con $G_f(y)\le6H$, $H=1000 Qd$ en esa nota. Por [07, (MC3)] en las dos caras, a distancia $\le2d^2$ de un corte relevante se tiene $C(y)+F(y)\ge L-Kd$, pues las pendientes se cancelan. La duplicación de [124, §3] y Greene dan dos cadenas de peso al menos $C(y)-G_f(y)$ cada una en el sistema duplicado. Como en [120, §3] se sustituyen las copias por prefijos reales, conservando la disjunción en las últimas $m$ filas antes de $f$, y se completa por el mismo sufijo libre. Se obtienen dos cadenas de déficit $\le Kd$ disjuntas en esa banda. Por [119, (2)] sin test y $Kd/s_m\le\ell^{-\eta/2}$ sale la primera cota. Para la segunda se conserva por [119, (2)] en la banda derecha una testigo de déficit $\le20b$ que pasa en $f$ por un intervalo de nodo malo. La prueba de mal comportamiento sólo lee la cara izquierda. Se retiraron las condiciones de regularidad de esa testigo antes de aplicar [119].

### 3. Suma y centrado

Con la notación de [125] en cada aplicación, para $i$ fijo, la trayectoria final $C^{v^{(N)}}$ da exactamente $\Phi(C-g_i)$ si se cumple la regularidad y no ocurre $\mathcal Z$. En efecto, si un intervalo de malla contiene un corte relevante, ambos nodos son interiores y buenos. Por (2) de [125] y el tubo de esa nota tenemos $G_f>3H>B$ en todo el intervalo. Por [124, (6)] el costo truncado a nivel $B$ es constante allí. En la construcción de [125, §2] las dos puntas reciben el mismo desplazamiento y se conservan todas las marcas del intervalo, con lo que se realiza el desplazamiento exacto en ambos lados de cada corte. Sin $\mathcal E$ ni siquiera se necesita esta igualdad de perfiles para la igualdad de funcionales.

En el telescopado de $\Psi_0-\Psi_N$, la variación en el paso $j$ es nula salvo que $I_j$ contenga un corte relevante y ocurra $\mathcal E$. Esto se ve haciendo las mismas modificaciones auxiliares en los otros intervalos. Por [119, (3)] la cantidad de $I_j$ que contienen cortes relevantes es $\le\ell^{\epsilon'}$ salvo fallo arbitrario para cualquier $\epsilon'>0$, pues $20b/d$ es pequeño como potencia. Así por (5), usando también $\psi(a_j)=1$ en la regularidad de [125, (1)],
$$
 \left|\mathbb E[\Phi(C)-\Phi(C-g_i)]
       -\mathbb E\sum_{j=1}^N\mathbf1_{\mathcal B_j}\psi(a_j)
                               (\Psi_{j-1}-\Psi_j)\right|
       \le C_{\epsilon'}\ell^{\epsilon'} K\, b^2 d/s_m^2.          \tag{6}
$$
Los costos en las excepciones se integran por los topes y los tamaños polinómicos.

Por [125, (4)] la suma ponderada en (6) tiene esperanza igual, salvo error arbitrario, a la de $\sum_j W_j\Psi_{j-1}$. Para sustituir allí $\Psi_{j-1}$ por $\Psi_0$, ponemos $S_u=\sum_{j\le u}W_j$ y usamos
$$
   \sum_j W_j(\Psi_{j-1}-\Psi_0)
       =\sum_{l=1}^{N-1}(S_N-S_l)(\Psi_l-\Psi_{l-1}).
$$
En la regularidad el módulo de la derecha queda acotado por $4b\ell^{\epsilon'}\mathbf1_{\mathcal E}\max_u|S_u|$. Por [125, (6)] con la misma pérdida, $\sqrt N\le K s_M/d$ y la probabilidad de $\mathcal E$, el costo integrado es a lo sumo
$$
                  C_{\epsilon'}\ell^{2\epsilon'} K\,
                          \frac{b^2}{s_m}\frac{b s_M}{d^2}.
$$
En particular no se paga un factor $N$ por los cambios de los sumandos anteriores.

Finalmente $S_N$ es legible en las primeras $f$ filas. En $\mathbb E[S_N\Psi_0]$ se puede sustraer la media de $\Phi(C)$ por [125, (4)] con un error menor que cualquier potencia. Se usa (4) de aquí y se trunca $S_N$ a módulo $\ell^{\epsilon'}\sqrt N\, b/d$ antes de usar $\mathcal D$. El costo del truncamiento es menor que cualquier potencia por [125, (6)] y los momentos polinómicos de las cantidades involucradas, incluidos los del total de marcas. El resultado en módulo es $\le C\ell^{\epsilon'} K(b s_M/d^2)\mathcal D$ salvo esos errores. Restamos los cálculos para $i=1$ e $i=0$ y usamos (4). Eligiendo $\epsilon'$ menor que $\epsilon/4$ se obtiene (3). Todos los tests se construyeron para una frontera y conjuntos deterministas.

### 4. Verificación de (2) para intervalos

Supongamos que los cuatro conjuntos son intervalos, posiblemente vacíos, de tamaños $\le H_0\le\ell^{3/2}$, y tomemos $b=\lceil\ell^\xi(1+\sqrt{q_{H_0}})\rceil$, $q_h=h/\ell$, con $\xi>0$ fijo. Se pueden tomar $a_i,e_i$ redondeando al entero más próximo los tamaños por $v_2(\lambda)$ y $B=b+\lceil C(1+q_{H_0})\rceil$ con $C$ suficientemente grande, siempre que (1) valga.

En efecto todos los cortes exigidos en §1 en cualquiera de las dos fronteras están en sus respectivos corredores por [08, (2)], pues $20B\le s_M$ para $\ell$ grande y hay márgenes de proporción fija. La pendiente de cada cara usada difiere de $\lambda$ en un relativo $\le K M^{-1/3}$. La prueba local de [10, (1)] con [06, (3)] sólo requiere la cota (D) para el tramo en que se imponen las visitas, con ampliación a altura polilogarítmica si es corto. En particular se aplica a cualquier altura madre de grado fijo, en los relojes simultáneos antes de elegir los cortes. Por $H_0\le\ell^{3/2}$ se absorben los términos $q_{H_0}\ell^{-5/6}$ y, usando si hace falta el tamaño efectivo $h\le\min(M,H_0)$, también $q_h M^{-1/3}\le\sqrt{q_h}$. El último término acota, salvo constante y polilogaritmos, el precio de usar $v_2(\lambda)$ en vez del centro en la pendiente efectiva ya que $|v_2'|\le C\ell^{-2}$. Basta pedir las pérdidas de potencia en [10] menores que $\xi$. Vale en particular la cota inferior que se requirió después de las $m$ filas.

---

<a id="capitulo-127"></a>

## [127] Dos omisiones de óptimos con visitas previas

Para los pares próximos de [117] separamos el presupuesto local en cada omisión del presupuesto global y del que se necesita en la separación. El orden de imposición importa para el último presupuesto.

### 1. Proposición

En el régimen de [117, §2] ampliemos el tamaño a $\ell^{1+c}\le M\le\ell^P$ con $c>0$ y $P$ fijos. Se usan la misma ley de Poisson, la misma comparabilidad de $\lambda/\ell$ y el mismo intervalo central $J_0$ con márgenes de proporción fija. Escribimos $s_u=\sqrt\ell\,u^{1/3}$, $q_u=u/\ell$, $B_u=1+\sqrt{q_u}$. Sea $U\subseteq J_0$ un intervalo determinista de $H\le\ell^{3/2-\zeta}$ filas con $\zeta>0$ fijo. Para $i<j$ en $U$ tomamos
$$
 W^U_{ij}=\max_{S_-,S_+}|\delta(i,j\mid S_-\cup S_+)|,
$$
donde $S_-\subset U\cap(-\infty,i)$ y $S_+\subset U\cap(j,\infty)$ son intervalos, admitiendo igualdad en las inclusiones y conjuntos vacíos. Rige la convención de cero en inviabilidad de la raíz. Para todo $\epsilon,\gamma>0$, uniformemente,
$$
 \mathbb E W^U_{ij}\le C_\epsilon\ell^{-2+\epsilon},
 \qquad
 \mathbb E W^U_{ij}\le C_{\epsilon,\gamma}\ell^{-2+\epsilon}
                        B_H/s_{j-i}\qquad (j-i\ge\ell^\gamma).
                                                                    \tag{1}
$$
El primer resultado permite todo conjunto de exigencias previas en $U\setminus\{i,j\}$, incluso con filas intermedias. Estas cotas no dan dos omisiones en la misma canónica.

### 2. Tres presupuestos

Trabajamos en el acierto simultáneo de los insumos de [01] y [10] en la ventana polinómica de la raíz. Escribimos $K$ para polilogaritmos que pueden cambiar. Todas las excepciones se pagan con el número total de marcas de momentos polinómicos y la potencia de fallo se fija antes de unir eventos. Se usan $D=\sqrt\lambda$ y $n_0=\lceil\Lambda^{12}\rceil$ de [01]. Podemos tomar $0<\theta<\min(\zeta/4,1/20)$ arbitrariamente pequeño.

**Presupuesto global.** Por [10, (1)] con [06, (3)], como en [126, §4],
$$
            0\le D_S\le D_U\le C q_H+C_\theta\ell^\theta B_H
                              =o(D)\qquad(S\subseteq U).
$$
Todos los óptimos invocados simultáneamente tienen duraciones comparables en cualquier banda de altura $\ge c_0 n_0$ por [08, (2)], para constantes positivas fijas $c_0$.

**Presupuesto de omisión.** Dentro de una banda de altura comparable con $n_0$, entre los propios cortes de uno de esos óptimos, se pueden exigir todas las visitas con pérdida respecto del libre local $\le K$. Basta la reparación de [06, §2] con huecos y cuentas uniformes y cobrando por todas las filas. Se usa la pendiente comparable en los extremos elegidos y, si se precisa una altura mínima en la reparación, se amplía el logaritmo de las bandas por una constante fija. Equivalentemente, en una canónica local con $O(n_0)$ filas se puede reservar un intervalo del orden de $K$ unidades de tiempo para cada fila vacía del recorrido, desplazando en total los cortes sólo un polilogaritmo. En detalle, para una banda de $n$ filas y duración $V$, sean $t_i$, $0\le i\le n$, los cortes relativos de un libre local. Se toman cortes
$$
           t'_i=(1-2nw/V)t_i+2iw,\qquad
                w=C_A\log(2+\ell^{2P+4})
$$
aumentando $C_A$ según la ventana y la potencia de fallo. Por $V\asymp n\lambda$, los intervalos nuevos tienen longitud al menos $2w$ y una marca interior de su fila. Cada extremo se mueve a lo sumo $2nw$, por lo que se pierde $\le K$ al sumar las cuentas de los intervalos retirados. Se respetan los dos extremos iniciales y sus lados. Esto da una prueba directa sin condición de altura mínima adicional.

Por optimalidad al sustituir en la banda, la restricción del óptimo con visitas tiene déficit local $\le K$. Lo mismo prueba que cada incremento al exigir una sola fila adicional en $U$ cuesta $\le K$, tomando una banda de este tamaño que la contenga. En particular $W^U_{ij}\le K$. El precio se aplica aun cuando el conjunto $S$ se elija después de ver los relojes.

**Presupuesto en el intervalo intermedio.** Supongamos ahora la geometría del máximo de (1) y $h=j-i\ge\ell^\gamma$. Sea $b_*=\lceil\ell^{2\theta} B_H\rceil$ con $\theta$ como arriba. Si $W^U_{ij}>0$, [117, §1] da dos óptimos de los cuatro problemas que son disjuntos en las filas intermedias. Cada uno de ellos omite o visita filas según sus propias exigencias. Entre los dos proporcionan una omisión de $i$ y otra de $j$, posiblemente en una sola cadena.

Cortemos uno de esos óptimos tras $i$ y antes de $j$. Reoptimicemos libremente el primer y el último tramo, sin cambiar los tiempos ni el tramo interior. Se recupera un peso de al menos
$$
              (|S_-|+|S_+|)v_2(\lambda)-C_\theta\ell^\theta B_H.
$$
En efecto por el presupuesto global ambos cortes tienen error relativo de pendiente en las caras $\le K M^{-1/3}$ por [08, (2)]. En cada cara se aplican [10, (1)] y la cota de la derivada de $v_2$ al intervalo $S_\pm$ correspondiente, olvidando si hay una exigencia adicional en $i$ o en $j$. El cambio de centro es $\le K q_H M^{-1/3}\le K B_H$. Por el mismo razonamiento en los dos cortes de la canónica libre, la pérdida del óptimo original era a lo sumo
$$
               (|S_-|+|S_+|)v_2(\lambda)+C_\theta'\ell^\theta B_H .
$$
Para esta cota se imponen primero $S_-$ y $S_+$ entre los cortes canónicos, conservando el medio, y después, si se requieren, $i,j$ mediante los incrementos de costo $\le K$. En consecuencia las dos nuevas cadenas tienen déficit $\le b_*$ respecto del libre de la raíz y siguen disjuntas entre $i$ y $j$. Como $b_*=o(D)$ y $h$ crece como potencia, [08, §§2–3] en el tercio central da en una malla determinista de $O(K)$ fronteras interiores $f$ al menos una en la que sus cortes distan $\ge c' w_h/\Lambda^3$ con $w_h=s_h^2$ y $c'>0$ fijo. Aquí se usa que la restricción del déficit a una banda no lo aumenta y que la pendiente de ésta es comparable. Todas esas fronteras distan más de $100 n_0$ de $i,j$.

### 3. Ensayos en las bandas y amplificación

Detallamos cómo se aplica la prueba de [01, §§2–4]. Para cualquier éxito de la diferencia mixta basta la siguiente información.

* Dos testigos de déficit $\le D$ omiten $i$ y $j$, respectivamente. Su déficit **local** en las bandas de [01, §2] es $\le K$. Se permiten el mismo testigo o dos distintos.
* Para la segunda cota hay además, en algún $f$ de la malla, una separación a la distancia anterior con déficit $\le b_*$ en cada una de dos cadenas. Estos testigos pueden ser distintos de los de omisión.

Para construir las listas de [01, §2] se usan bandas disjuntas de $2n_0+1$ filas o una sola de $12n_0$ si las filas están a distancia $\le4n_0$. Las listas cubren los cortes de todas las cadenas de déficit $\le 2D$, con momentos polilogarítmicos de todo orden. Esta parte no cambia. En cambio, al formar los ensayos necesarios dentro de las bandas, en los gradientes de llegada de [01, §2] se usa el presupuesto **local**, ampliado en una unidad, porque sólo se hacen sustituciones dentro de la banda. Las marcas a ambos lados y los tiempos necesarios de reinicio existen por la misma cota de duración con déficit global $\le D$. Los reinicios comunes de dos llegadas cercanas se realizan ya a los extremos comunes de ese cálculo. Por tanto el costo de [01, (2)] condicional al exterior de las bandas queda en
$$
                        K\, Z_1 Z_2\ell^{-2},                      \tag{2}
$$
donde $Z_1,Z_2$ son los tamaños de las listas. En (2) se puede también absorber en $\ell^\epsilon$ el uso de un umbral auxiliar $\ell^{\epsilon/30}$ en los gradientes. El cálculo de [01, §2] usa el umbral a potencia a lo sumo diez y no vuelve a usar el déficit global en el ensayo. Esto incluye un salto único que atraviesa las dos filas. Los fallos de regularidad se pagan en la ley original. Integrando y usando $W^U_{ij}\le K$ se obtiene la primera cota de (1). En este caso no se necesitó el presupuesto del intervalo intermedio ni la geometría de $S$.

Para la segunda cota, fijamos una de las fronteras $f$ de la malla y escribimos $T_f(x)$ para la separación en ella con déficit $\le x$. La banda de amplificación $V$ de $n_0$ filas inmediatamente posterior a $f$ es disjunta de ambas bandas de omisión. En [01, §3] el primer testigo de separación atraviesa la caja temporal $J_I$ de esa nota con entrada en la celda $I$. El otro atraviesa $V$ **enteramente fuera** de $J_I$, por $w_h/\Lambda^3\gg n_0\lambda$ y duración. Las celdas y las reservas están dentro de la duración física por los márgenes de la raíz. El ensayo de aumento del número de puntos en $V\times J_I$ tiene multiplicidad inversa a lo sumo $\lceil n_0^3 b_*\rceil$, pues el umbral de casi empate aquí es $b_*$. Como en [01, (3)], las $\lfloor D\rfloor$ imágenes por adición dejan válidos los ensayos internos de omisión. Los testigos conservan las marcas y los cortes con déficit a lo sumo $2D$ para las nuevas listas. En la imagen se exige también $T_f(2D)$. Se obtiene así, antes de sumar en $f$, la cota
$$
             K(b_*/D)\,\mathbb E[Z\mathbf1_{\mathcal B}
                              \mathbf1_{T_f(2D)}]+O_A(\ell^{-A}),
$$
donde $Z$ es la cuenta de celdas posibles de $V$ en la imagen y $\mathcal B$ el ensayo con (2). Tanto la monotonía como la estimación del cociente de masas de Poisson de [01, §3] valen para este $b_*$, que es menor que $D$.

Se truncan $Z,Z_1,Z_2$ a $\ell^\theta$ con error arbitrario por momentos. Tras retirar la condición sobre $Z$ se usa [01, §4] para reemplazar las bandas de omisión por copias independientes en el ensayo de separación. El nuevo ensayo con déficit $KD$ es necesario salvo fallo arbitrario en la ley conjunta. Dado el exterior, es independiente del ensayo interno antiguo. Con (2) y [119, (1)] sin test, a distancia $c'w_h/\Lambda^3$, la última esperanza queda acotada por
$$
                    K\ell^{3\theta-2}\,\frac D{s_h}
                         +O_A(\ell^{-A}).
$$
Se reduce la distancia por una constante si hace falta. Se tiene $KD/s_h\le\ell^{-\gamma/4}$ para $\ell$ grande. Esta aplicación permite $h>\ell$, pues los márgenes del corte son de proporción fija de la raíz. El resto de la prueba de [01, §§2–4] usa únicamente las bandas logarítmicas, que las listas cubran los cortes de déficit $2D$, y que la distancia sea mucho mayor que $n_0\lambda$. De ahí también la admisión de todo $h\ge\ell^\gamma$, sin el umbral $\ell^{1/8}$ de [01, (1)].

Sumando las fronteras y pagando $W^U_{ij}\le K$, se concluye la segunda cota de (1) con $\theta$ suficientemente pequeño. El máximo sobre $S$ no cuesta un factor de cardinalidad. Los ensayos y las listas no dependen de la elección de $S$.

---

<a id="capitulo-128"></a>

## [128] Cortes y costos interiores uniformes en la altura madre

Obtenemos una versión de [123, (3)] cuyo precio sólo depende del bloque interior. La usamos para comparar los costos de intervalos con la suma de efectos individuales y para trasladar una diferencia de medias a la forma física.

### 1. El primer bloque ampliado

Sea una raíz determinista de $M$ filas con $\ell^{1+c}\le M\le\ell^P$, $c>0$, $P$ fijos, con la ley de [117, §2] y $\lambda/\ell$ en un compacto de $(0,\infty)$. Usamos los márgenes fijos $c_0 M$ en ambos lados de un intervalo $U$ de $H$ filas y suponemos $H\le M\ell^{-c_1}$ para $c_1>0$ fijo. El intervalo $U$, los cortes en filas $f$ y las particiones en filas se fijan antes de ver los relojes. Como en [123], $D_U$ es el costo de imponer las visitas en la raíz y $D^\pi(U)$ el de imponerlas en su restricción a los cortes de la canónica. En esperanzas ponemos cero en inviabilidad, con los mismos convenios para los costos parciales. Sea $B_H=1+\sqrt{q_H}$, $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$. Para $\ell^{1+c_2}\le H\le\ell^{3/2}$, $c_2>0$ fijo, se tiene para todo $\epsilon>0$
$$
          \mathbb E|D^\pi(U)-D_U|\le C_\epsilon\ell^\epsilon q_H/s_H .
                                                                    \tag{1}
$$

En efecto tomemos $U^+$ con $H$ filas adicionales de cada lado. Sea $D^+$ el costo de exigir sólo $U$ dentro de $U^+$ entre los cortes de $\pi$. En viabilidad de los tres problemas
$$
                 D_U\le D^+\le D^\pi(U).
$$
Se usa optimalidad del libre entre los cortes y concatenación con el exterior. En la restricción a $U^+$ se impone primero el corte inicial de $U$ y después el final. Se aplica [14, (7)] como en [123, §2] a estos dos padres de altura $3H$ y $2H$ en la raíz determinista de $M$ filas. Basta (H) de [14] hasta $3H$ por [06, (3)] y [10, (1)], con $B_h$ de [14] igual a $\ell^\theta(1+\sqrt{q_h})$ para $\theta>0$ arbitrariamente pequeño. En particular el término de altura pequeña y la suma geométrica se absorben como en [123]. Se obtiene la cota de (1) para $\mathbb E|D^\pi(U)-D^+|$.

Para la otra diferencia, sea $\Gamma$ un óptimo de $D_U$. En el evento regular se tiene
$$
            |D_U-Hv_2(\lambda)|+|D^\pi(U)-Hv_2(\lambda)|
                           \le C_\theta\ell^\theta B_H .          \tag{2}
$$
Es [10, (1)] para el primer sumando y [06, (3)] para el segundo con el cambio de pendiente de [08, (2)]. Se usa $q_H H^{-1/3}\le B_H$ y la cota del módulo de $v_2$ de [115, §2]. El argumento de [10, §1] sólo requiere (D) hasta la altura del intervalo, además de la regularidad del libre en las cajas mayores. Aquí y en lo que sigue las constantes pueden depender de los márgenes fijos y de la potencia de fallo.

Reoptimicemos libremente $\Gamma$ en $U$ entre sus propios cortes. El costo que se recupera es $\ge Hv_2(\lambda)-C_\theta'\ell^\theta B_H$. En efecto por (2) con $\theta$ pequeño el déficit antes de reoptimizar es $\le C q_H+C_\theta\ell^\theta B_H=o(s_H)$ y [08, (2)] da un cambio relativo de pendiente $\le K H^{-1/3}$, con $K$ polilogarítmico. Se exigieron todas las visitas en $U$ entre esos cortes y se usa [06, (3)] simultáneamente. La nueva cadena tiene por tanto déficit $\le C_\theta''\ell^\theta B_H$.

Si $\Gamma$ comparte una marca con $\pi$ en cada franja adicional se puede usar entre esas marcas, dejando la canónica desde las puntas de $U^+$, y se obtiene $D^+=D_U$. En caso de desigualdad falta un encuentro en al menos una de las dos franjas, situación que se conserva tras la reoptimización en $U$. Por [119, (2)] sin test, la probabilidad es $\le K C_\theta''\ell^\theta B_H/s_H$ salvo excepción arbitraria. Multiplicamos por la cota de módulos de (2) y usamos $B_H^2\le4q_H$, con $\theta$ suficientemente pequeño. Las excepciones comunes y la inviabilidad se pagan por momentos del total de marcas. Se concluye (1), sin sumar cortes a alturas comparables con $M$.

### 2. Dos consecuencias para los intervalos

Con $1\le H\le\ell^{3/2}$ y las demás hipótesis de §1, para todo $\epsilon>0$
$$
        \mathbb E\left|D_U-\sum_{i\in U}c_i\right|
                         \le C_\epsilon\ell^\epsilon q_H\ell^{-5/6}.
                                                                    \tag{3}
$$
Si $H\ge\ell^{1+c_2}$ se toma en [10, (7)] radio $H$ y los topes de [123, §3], siempre con visita obligatoria en cada costo individual localizado. Se usan [10, (11)] y [12, (1)] con $g_H=q_H\ell^{-5/6}$ en la raíz de $M$ filas. El mismo argumento que en [123, §3] permite los redondeos, retira los topes del puntaje e integra las discrepancias individuales por [20, (6)] a precio $K q_H/s_H$. Esto y (1) dan (3).

Si $H<\ell^{1+c_2}$, con $0<c_2<\min(1/10,\epsilon/10)$, se usa [117, (2)] añadiendo las filas en orden creciente. En la expansión de $D_U-\sum c_i$ el sumando de $i<j$ es, con signo negativo, $\delta(i,j\mid\{u\in U:u<i\})$ y por tanto se aplica [127, (1)]. Las distancias menores que $\ell^{1/10}$ cuestan en total $C_{\epsilon'} H\ell^{1/10-2+\epsilon'}$. Para las demás el total es a lo sumo
$$
 C_{\epsilon'}H\ell^{-2+\epsilon'} B_H H^{2/3}/\sqrt\ell
            \le C'_{\epsilon'}q_H\ell^{-5/6+7c_2/6+\epsilon'} .
$$
Se escoge $\epsilon'$ pequeño. Éste es el único uso de [127] para (3).

Si además $U$ empieza al menos $m$ filas después de una frontera $f$, $\ell^{c_3}\le m\le\ell^{3/2}$ con $c_3>0$ fijo, para todo test $Y$ de módulo $\le1$ en los relojes hasta $f$ se tiene
$$
              |\mathbb E[Y(D_U-\mathbb E D_U)]|
                    \le C_\epsilon\ell^\epsilon q_H m^{-1/3}.      \tag{4}
$$
Por (3) basta la suma de costos individuales, pues $\ell^{-5/6}\le m^{-1/3}$. Tomamos el radio $n=\lfloor\ell^\xi\rfloor$ con $0<\xi<\min(c_3/4,\epsilon/4,1/10)$. Las pruebas de [122, §§1–2] dan, para la misma regla $Z_i$ de esa nota,
$$
   \mathbb E|c_i-Z_i|\le K/(\ell s_n),\qquad
   \mathbb E\sup_{\rm celdas}|Z_i|\le K n^{2/3}/\ell .
$$
La segunda esperanza se entiende para cualquier par fijo de celdas de [12, (G)], en las solas $9n$ filas. En la primera se necesitan los márgenes proporcionales de la fila en la raíz y que $n$ crezca como potencia, para [08, §§2–4]. En la segunda se usan $n\gg(\log\ell)^{12}$ para la ventana temporal de $3\ell$ de [111, (2)] y la duración de [08], con $O(K n^{2/3})$ ventanas. Ambas se mantienen al reducir $\xi$ y al tomar cualquier $M$ de las hipótesis.

En [12, (2)] puede usarse un retardo $\lfloor c' m\rfloor$ para $c'>0$ fijo pequeño según los márgenes. Este retardo es a lo sumo la mitad de la longitud del prefijo antes de la banda, deja leer los relojes hasta $f$ y supera a $n$ por un factor de potencia. Por [12, (2)] para $Y$ y para el test uno, el costo por fila tras centrar es
$$
       \le K/(\ell s_n)+C_{\epsilon'}\ell^{\epsilon'}
                     (n^{2/3}/\ell)(n/m)^{1/3}.
$$
Como $s_n\ge m^{1/3}$, eligiendo $\epsilon'$ pequeño y sumando se obtiene (4). En particular la cantidad $\mathcal D$ de [126, §1] para dos intervalos $B_0,B_1$ anidados está acotada por el doble del lado derecho de (4) con $H=|B_1|$ si se cumplen estas condiciones para $B_1$. Un intervalo vacío cuesta cero.

### 3. Transferencia mejorada

En (1) y (3) los parámetros de las pruebas pueden fijarse uniformemente en los tamaños intermedios. En [10, §3] se usa $r=H$ con cota inferior $H\ge\ell^{1+c_2}$ eligiendo de una vez el margen de exponente de su argumento estrictamente menor que $c_2$. La transferencia de celdas y la amplificación se usan a altura $\asymp H$, con el mismo grado y las mismas pérdidas para todos esos enteros.

En [123] se pueden tomar ahora
$$
       0<\alpha\le1/2,\qquad \alpha<\tau<1,\qquad
       R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},
       \qquad M\asymp\ell^{1+\tau}.
$$
No hace falta que $M$ sea múltiplo de $R$ ni que el bloque se encuentre exactamente en el centro, mientras tenga márgenes de proporción fija. Supongamos [123, (1)] en una de esas elecciones deterministas para todo $\ell$ grande. Entonces [123, (2)] vale con
$$
                   \gamma=\min\{\rho,\alpha/3,(\tau-\alpha)/3\}.  \tag{5}
$$
En efecto se usa (1) de aquí para $H=R$ en lugar de [123, (3)], con lo que el precio de fijar los cortes pasa a $C_\epsilon\ell^\epsilon q_R/s_R$. Para márgenes $c_0 M$ pequeños se toma en [123, §3] el retardo $\lfloor c'M\rfloor$ con $0<c'<c_0/8$. Las pruebas de [123, §§3–4] usan después $s_R^{-1}\lesssim\ell^{-5/6-\alpha/3}$, los márgenes y el cociente de los dos tamaños, sin otra dependencia de la elección de $M$. En el caso $\alpha=1/2$ los errores de calibración y de [03, (13)] de orden $\ell^{-2+\epsilon}$ quedan incluidos. Esto prueba (5). A diferencia de (3), la hipótesis de la transferencia se coloca sobre el módulo de la diferencia de esperanzas.

---

<a id="capitulo-129"></a>

## [129] Cancelación de medias y expansión con error de potencia 235/126

Combinamos [126]–[128]. En cada división en mitades dejamos una sola esquina de pares próximos, contada con valor absoluto por [127]. Los otros tres términos se calculan con signo antes de subdividir los grupos. Así se mantiene la ventaja sobre [117] sin un factor por el número de las filas recortadas.

### 1. Reducción a una interacción por intervalo

Sean $\lambda\asymp\ell$ y
$$
        \gamma=\frac2{63},\qquad \alpha=3\gamma,\quad\tau=6\gamma,
        \qquad R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
                         M=\lceil\ell^{1+\tau}\rceil .
$$
En la raíz determinista de [128, §1] de $M$ filas con duración $M\lambda$ y relojes de Poisson independientes de tasa uno, sea $U$ un intervalo de $R$ filas con márgenes $\ge M/5$. Todos los costos se definen en la raíz completa, con la convención de cero de [117] para la inviabilidad. Afirmamos
$$
         \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
            \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6-\gamma},
                 \qquad q_h=h/\ell .                             \tag{1}
$$
Las constantes son uniformes en la posición y en la comparabilidad de $\lambda/\ell$ en compactos fijos.

Dividimos cada intervalo en mitades hasta filas sueltas. Si $P$ tiene tamaño $H\ge2$ y sus dos mitades son $A,B$, en ese orden, entonces $D_P=D_A+D_B-\delta(A,B\mid\varnothing)$. En cada escala hay $R/H$ sumandos. Para (1) basta probar con pérdidas arbitrariamente pequeñas
$$
          |\mathbb E\delta(A,B\mid\varnothing)|
                     \le C_\epsilon\ell^\epsilon q_H\ell^{-5/6-\gamma}.
                                                                    \tag{2}
$$
Se usará $s_h=\sqrt\ell h^{1/3}$, $B_h=1+\sqrt{q_h}$. Para seguir las potencias en cada escala escribimos
$$
          x=\log_\ell H-1,\qquad p=\tfrac12\max(x,0).
$$
Así $-1<x\le3\gamma$, $q_H=\ell^x$, $B_H\asymp\ell^p$. No se necesita que $x$ sea fijo.

### 2. La esquina de pares que cruzan el corte

Sea $l\le H/2$ un entero. Quitamos de $A$ sus $l$ filas finales y de $B$ sus $l$ iniciales, obteniendo $A',B'$. Con $\delta(I,J)=\delta(I,J\mid\varnothing)$, vale la identidad exacta
$$
 \delta(A,B)=\delta(A',B)+\delta(A,B')-\delta(A',B')
       +\delta(A\setminus A',B\setminus B'\mid A'\cup B').         \tag{3}
$$
Es la diferencia de las cuatro sumas de [117, (2)] al enumerar $A$ en orden creciente y $B$ en orden decreciente. En el término final de (3) sólo intervienen parejas $i<j$ de la esquina de ancho $l$ con exigencias previas en dos intervalos estrictamente a la izquierda de $i$ y a la derecha de $j$. Se usa por tanto el máximo de [127, (1)] en el padre $P$. Hay a lo sumo $l$ filas $i$ y por cada una a lo sumo una $j$ a cada distancia $r\le2l$. Usamos la primera cota de [127, (1)] hasta $r\le\ell^{1/20}$ y la segunda desde ahí, con $\zeta=1/4$ en esa nota pues $H\le\ell^{1+3\gamma}$. Conclusión,
$$
 \mathbb E|\delta(A\setminus A',B\setminus B'\mid A'\cup B')|
        \le C_\epsilon\ell^\epsilon
               \left(H\ell^{-2+1/20}
                        + B_H l^{5/3}\ell^{-5/2}\right).            \tag{4}
$$
El primer término está dentro de (2) ya que $1/20<1/6-\gamma$.

Si $x\le-3\gamma/2$ se toma $l=H/2$. Entonces desaparecen los otros tres términos de (3), y el segundo término en (4), dividido por $q_H\ell^{-5/6}$, es $\lesssim\ell^{2x/3}\le\ell^{-\gamma}$. Se obtiene (2) para esos tamaños.

En el resto suponemos $-3\gamma/2<x\le3\gamma$ y tomamos
$$
            y=\tfrac35(x-p-\gamma),\qquad
            l=\lfloor\ell^{1+y}/16\rfloor .
$$
Se tiene $-3\gamma/2<y\le 3\gamma/10$ y $y\le x$, como se ve por separado para $x\le0$ y $x\ge0$. Por tanto $l$ es de orden $\ell^{1+y}$ con factores uniformes y cabe en cada hijo. Ahora
$$
             p+5y/3-x=-\gamma ,
$$
que da exactamente el precio de (2) para (4).

### 3. Los términos con signo

Para cada uno de los tres primeros términos de (3) hay al menos $l$ filas libres entre los dos intervalos. Usamos [126] con $A_0=B_0=\varnothing$, la frontera en medio del hueco y $m=\lfloor l/4\rfloor$. Los intervalos $A_1,B_1$ son los de ese término. Tomamos los topes de [126, §4] para $H_0=H$ con pérdida $\xi>0$ arbitrariamente pequeña, de modo que $b\lesssim\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$. Todas las caras tienen márgenes de proporción fija. Por [128, (4)] para el intervalo de la derecha y para toda pérdida $\xi>0$,
$$
                  \mathcal D\le C_\xi\ell^\xi q_H m^{-1/3}.
$$
Se puede usar $c_1=\gamma$ en [128] porque $H/M\le\ell^{-3\gamma}$, y $c_3=1/2$ porque $1+y>1-3\gamma/2$.

Elegimos $d=\ell^{5/6+z}$ en [126], con
$$
        z=-\gamma+x-2p+2y/3=\tfrac75x-\tfrac{12}5 p-\tfrac75\gamma.
$$
Las hipótesis de separación de [126, (1)] tienen margen uniforme. En efecto $z\ge-7\gamma/2$ y $2p\le3\gamma$. Además
$$
        z-y/3=\tfrac65(x-\gamma)-\tfrac{11}5p
                  \le -9\gamma/10 .
$$
La última cota usa $x\le3\gamma$ para $x\ge0$ y es inmediata si $x\le0$. Como $s_m\asymp\ell^{5/6+y/3}$, se puede tomar $\eta=\gamma/4$ para $\xi$ pequeño. En particular no se exige una versión de [126] con separaciones que sólo ganen logaritmos.

Al dividir el lado derecho de [126, (3)] por $q_H\ell^{-5/6}$, aparte de constantes y pérdidas arbitrariamente pequeñas, los tres exponentes son
$$
 \begin{split}
       E_1&=p-1/3+\tau/3-2z-y/3,\\
       E_2&=2p-x+z-2y/3,\\
       E_3&=3p-x-5/6+\tau/3-2z-y/3 .
 \end{split}
$$
Entonces $E_2=-\gamma$, $E_3-E_1=2p-x-1/2<0$, y
$$
 \begin{split}
 E_1+\gamma&=5p-2x-5y/3+3\gamma-(1-\tau)/3\\
            &=6p-3x+4\gamma-(1-\tau)/3\\
            &\le \tfrac{17}2\gamma-(1-6\gamma)/3=0 .
 \end{split}                                                       \tag{5}
$$
En efecto $6p-3x=0$ si $x\ge0$ y $-3x\le9\gamma/2$ si $x\le0$. La igualdad de exponentes es admisible porque se permite pérdida arbitraria en (2). Se usa $\xi$ suficientemente pequeña según $\epsilon$ al aplicar todas las entradas. Valen (2) y, sumando con pérdidas menores en (2) para absorber el logaritmo, (1).

### 4. Forma y centros explícitos

En [128, (5)] los tres números $\rho,\alpha/3,(\tau-\alpha)/3$ valen $\gamma$. De (1) y [123, (2)] en esa versión obtenemos
$$
       v(\ell)=\kappa/\ell-b_P/\ell^{3/2}
                      +O_\epsilon(\ell^{-235/126+\epsilon}),
              \qquad 235/126=11/6+2/63.                          \tag{6}
$$
Conservamos las constantes, escalas y signos de [114, §§1,3–4]. Con $k\to\infty$, $\ell=t/k\to\infty$, $k\le\ell^\nu$ para $\nu<149/42$, se tiene
$$
     \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell-b_P k/\ell^{3/2}}
               {\sqrt t\,k^{-1/6}}\ \Longrightarrow\ {\rm TW}_{\rm GUE}.
$$
En el campo de [59, (1)–(2)] con $K\to\infty$, $\ell=T/K\to\infty$, $K\le\ell^\nu$ para el mismo rango de $\nu$, y con
$$
   \sigma\sim\sqrt\ell K^{1/3},\qquad \tau_{\rm esp}\sim2\ell K^{2/3},
   \quad
   \chi_2(z)=K(a_0(\ell)-v_2(\ell))(t-s)
                    +(1+\ell^{-1/2})\tau_{\rm esp}(y-x),
$$
se conserva la convergencia al paisaje. En efecto el error de centros en unidades verticales sobre un compacto de $s<t$ es
$$
         \le C_\epsilon\left(K^{2/3}\ell^{-149/63+\epsilon}
                               +K^{1/3}\ell^{-3/2}\right)         \tag{7}
$$
por (6) y [115, (2)], con sólo el primer término en una altura, con $k$ por $K$. Se puede hacer tender a cero pues $(3/2)(149/63)=149/42<9/2$.

Como en [123, §5] para los crudos se usa el acoplamiento de [59] con convergencia uniforme en probabilidad en cada compacto, ambos redondeos del campo y simultáneamente todos los perfiles entre semilla y plano. La convergencia en ley en el espacio de funciones continuas con la topología uniforme en compactos corresponde a las interpolaciones multilineales en mallas deterministas de paso tendiente a cero, con cero en vértices no admisibles o no finitos. Las selecciones medibles de perfiles pueden usar los relojes, en una altura y en cada vértice por separado. Para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ esto incluye todos los exponentes
$$
                            0<a<149/191.
$$
El centro físico conserva el alcance de [59] en todo $0<a<1$ fijo por una demostración distinta. La estimación (6) no decide el valor del siguiente término ni la validez de estas dos correcciones en el borde $149/191$.

---

<a id="capitulo-130"></a>

## [130] Dos cadenas disjuntas con una salida común

El fallo del test de inversión cerca del máximo permite pedir más que una separación en la banda. Las dos cadenas llegan al mismo corte en el otro extremo. Obtenemos una cuarta potencia mediante la identidad de dos salidas de [08, §3], dos techos a escalas distintas y la amplificación con testigo de [119]. Se usan las longitudes RSK sin escalera, salvo en los cocientes de puentes.

### 1. Resultado

En la caja determinista de [119, §1] con $M$ filas, duración $T=M\lambda$, $\lambda\asymp\ell$, se toma una banda de $m$ filas que termina en la frontera $f$. A ambos lados de la banda hay al menos $cM$ filas para $c>0$ fijo. Suponemos para $\eta,P>0$ fijos
$$
         \ell^\eta\le m\le M\le\ell^P,\qquad
         \ell^\eta\le d\le s_m\ell^{-\eta},\qquad
         s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2.
$$
$K$ denota polilogaritmos en $\ell$, que pueden cambiar. Los umbrales escritos $Kd$ pueden elegirse con cualquier polilogaritmo prefijado. Los dos lados de cada tiempo de salto son cortes admisibles, como en [119].

Sea $\mathcal P$ la existencia de dos cadenas del libre de déficit a lo sumo $Kd$ cada una, disjuntas en marcas en la banda y con **el mismo corte** en $f$. No se exige un sufijo común ni disjunción antes de la banda. Afirmamos
$$
                       \Pr(\mathcal P)\le K(d/s_m)^4 .            \tag{1}
$$
También si el corte de salida $y$ es determinista, $|y-f\lambda|\le K w_M$, y sólo se usa la cara de las primeras $f$ filas con extremo $y$, para dos cadenas de déficit $\le Kd$ respecto de ese libre y disjuntas en la misma banda se tiene
$$
                       \Pr(\mathcal P_y)\le K(d/s_m)^2 .          \tag{2}
$$
La orientación reflejada tiene el mismo alcance. Como consecuencia, en [126, (5)] se podrá sustituir $d/s_m$ por $(d/s_m)^4$ **en las dos cotas**.

### 2. Una caja de extremos comunes

Escribamos $n=\lfloor m/2\rfloor$, $k=f-n$. Sean $A(t)$ el libre de las primeras $k$ filas hasta $t$, $F(y)$ el de las posteriores a $f$ desde $y$, y $V(t,y)$ el de las filas $k+1,\ldots,f$ entre esos dos cortes. Denotamos por $V_2(t,y)$ la segunda longitud de esta última palabra, igual a cero si no hay segunda fila. Usamos simultáneamente [08, (2)] y [07, (MC3)] con margen de potencia arbitraria para las excepciones. En $\mathcal P$, cada cadena tiene
$$
           |y-f\lambda|\le K w_M,\qquad |y-a-n\lambda|\le K w_m
$$
si $a$ es su entrada al bloque de $n$ filas. Es la estimación de duración con $Kd\ll s_n$. Para $\mathcal P_y$ la segunda afirmación sigue de la misma estimación con la pendiente $y/f$ de la cara, pues $n|y/f-\lambda|\le K w_m$.

Sean $a\le a'$ las dos entradas. Las dos restricciones al bloque son disjuntas en marcas y sus déficits respecto de sus propios libres son $\le Kd$. Al invertir filas y tiempo se obtienen dos cadenas de salida variable desde un origen común. Por [08, §3] o [07, §2] con un único bloque artificial, el máximo de sus sumas es
$$
           V(a,y)+V(a',y)-
                     \min_{a\le t\le a'}(V(t,y)-V_2(t,y)).
$$
La reflexión de la palabra no cambia la suma de las primeras $j$ longitudes por Greene, luego tampoco cambia las longitudes individuales. Usamos en el mínimo todos los cortes de la palabra, incluidos los extremos. Hay así un $t$ entre las entradas con
$$
                         V(t,y)-V_2(t,y)\le Kd .                  \tag{3}
$$

En $\mathcal P$ además
$$
        V(t,u)+F(u)\le V(t,y)+F(y)+Kd\qquad(|u-y|\le2w_m).        \tag{4}
$$
En efecto esto vale con $t$ sustituido por cada una de $a,a'$. Se mantiene el prefijo de su cadena y se reoptimiza desde la entrada, primero hasta $u$ y luego hasta el final. Como la cadena original tenía déficit $\le Kd$, se obtiene la desigualdad. Por cruce de cadenas, $V(t,u)-V(t,y)$ es no decreciente en $t$ para $u\ge y$ y no creciente para $u\le y$. Es la desigualdad cuadrangular del libre, pues se pueden intercambiar las colas de las dos conexiones con orden invertido en una fila y un tiempo común, asignando la marca de encuentro al mismo lado en los dos pasos. También se ve en el grafo de cortes de la palabra. Las dos entradas preceden a todos los $u$ ensayados ya que $n\lambda\gg w_m$. Se concluye (4) sin suponer que una de las cadenas eligió $t$.

Redondeamos $t,y$ a sendas mallas deterministas de paso $d^2$, escribiendo $t_0,y_0$ para los resultados y sin mover el corte $y$ de (2). Podemos exigir
$$
 \begin{split}
   &|y_0-f\lambda|\le K w_M,\qquad
                        |y_0-t_0-n\lambda|\le K w_m,\\
   &V(t_0,y_0)-V_2(t_0,y_0)\le Kd,\\
   &V(t_0,u)+F(u)\le V(t_0,y_0)+F(y_0)+Kd
                                      \qquad (|u-y_0|\le w_m).
 \end{split}                                                       \tag{5}
$$
La última línea sólo se pide en el problema con sufijo. La justificación de la malla es [07, (MC3)] al variar una punta por vez, con inversión de tiempo y filas en la entrada. Las dos primeras longitudes varían con la misma pendiente, salvo $K(1+\sqrt{d^2})$ en estos recorridos. En (4) se cancela la misma pendiente al variar la entrada en $V(t,u)$ y $V(t,y)$, y también al mover $y$ en $V(t_0,y)+F(y)$ por los signos opuestos. Podemos usar $\mu=1+\lambda^{-1/2}$ en todas estas estimaciones, pues los tiempos del bloque pertenecen al corredor de ancho $K w_m$ y los de las caras al de ancho $K w_M$. Una variación de pendiente de tamaño $K/s_m$ en la tasa cuesta a lo sumo $Kd$ en una distancia $d^2$. Para (MC3) simultáneo en el otro extremo variable basta aplicarlo en malla unitaria de anclajes, con uniones polinómicas y redondeo de los extremos. Las longitudes RSK son monótonas al extender cualquiera de las puntas, por inserción en una y por reflexión en la otra. Se incluyen ambos lados por límites.

### 3. Selección de una testigo sin conservar las dos cadenas

Fijamos los polilogaritmos de §2. Llamemos $\mathcal Z$ a la existencia de una cadena de déficit $\le Kd$ en la raíz, con cortes $a$ en $k$ y $y$ en $f$, y un par de malla $t_0,y_0$ que cumple (5) y
$$
                     |a-t_0|\le K w_m,\qquad |y-y_0|\le d^2 .
$$
En el caso sin sufijo se define $\mathcal Z_y$ con el umbral referido al libre de esa cara, omitiendo la última condición de (5). Son sucesos de testigo en la formulación reflejada de [119, §1]. Aparte del déficit de la testigo, las pruebas sólo usan los relojes posteriores a la frontera $k$ y los cortes de la testigo a partir de esa frontera. Se pueden fijar los polilogaritmos de las condiciones y las tolerancias de los déficits por adelantado. La regularidad simultánea que permitió obtenerlos no se agrega a las condiciones del test.

Además de esa testigo hay dos cadenas de déficit $\le Kd$ disjuntas en una banda determinista de altura $\asymp m$ antes de $k$, por ejemplo la comprendida entre distancias $3m/4$ y $7m/8$ de $f$, redondeando. Por [119, (2)] en orientación reflejada
$$
 \begin{split}
      \Pr(\mathcal P)&\le K(d/s_m)\Pr(\mathcal Z)+O_A(\ell^{-A}),\\
      \Pr(\mathcal P_y)&\le K(d/s_m)\Pr(\mathcal Z_y)+O_A(\ell^{-A}).
 \end{split}                                                       \tag{6}
$$
Para el uso en la segunda línea precisemos el alcance: la cara corta del corte en esa banda tiene $\asymp m$ filas en la caja de $f$ filas, no necesariamente una fracción fija de $f$. Se repite [119, §2] en la cara larga, que sí tiene $\asymp M$ filas. Por [08, (2)] con pendiente de referencia $y/f$, la cadena testigo tiene en cada corte de la malla de separación su tiempo en el corredor de la cara larga y a distancia $\gtrsim m\lambda$ de la punta corta. Por [08, §3] se pide separación $\gtrsim w_m/\Lambda^3$ a tolerancia $Kd$. Las celdas con dos vecinas del aumento de la cara larga tienen ancho $c' w_m/\Lambda^3$, con $c'$ pequeño fijo, caben en la duración total y [07, (MC3)] da los mismos controles de saltos que en [119]. Se eleva la celda de la testigo, conservando su propiedad legible desde el sufijo. El número de aumentos de orden hasta $\sqrt{w_m/\Lambda^3}/K$ y la multiplicidad inversa $\le Kd$ de [119, §2] dan $Kd/s_m$, contando los polilogaritmos. No se usa el tamaño de la cara corta para la desintegración en puentes. Este argumento es la versión con testigo del alcance de [08, (4)].

Para $\mathcal Z_y$ hay $O(K w_m/d^2)$ entradas de malla y la brecha en cada una tiene probabilidad $\le K(d/s_m)^3$ por [07, §3] o [113, §6], con desplazamiento de una unidad para la escalera. Se tiene $\Pr(\mathcal Z_y)\le K d/s_m$, lo que prueba (2).

### 4. Un segundo techo en la escala de la raíz

Para $\mathcal Z$ la primera línea de (5) da
$$
                   O\left(K\frac{w_M}{d^2}\frac{w_m}{d^2}\right)
$$
pares de malla. Fijado uno, la existencia de la testigo implica, salvo fallo arbitrario, el techo adicional
$$
       A(t_0+v)+F(y_0+v)\le A(t_0)+F(y_0)+K s_m
                                 \qquad (|v|\le4w_M).             \tag{7}
$$
En efecto la cadena testigo tiene peso $\le A(a)+V(a,y)+F(y)$, que difiere de $A(t_0)+V(t_0,y_0)+F(y_0)$ en a lo sumo $K s_m$ por (MC3) y cancelación de pendientes, pues $|a-t_0|\le K w_m$, $|y-y_0|\le d^2$. El mismo resultado para $V$ se obtiene por la tangente y [113, (10)] pues ambas duraciones difieren de $n\lambda$ en $O(Kw_m)$. En particular
$$
                L\le A(t_0)+V(t_0,y_0)+F(y_0)+K s_m .
$$
Las entradas y salidas trasladadas caben por los márgenes. Para cada $v$ la suma $A(t_0+v)+V(t_0+v,y_0+v)+F(y_0+v)$ es a lo sumo $L$ y el término intermedio varía en $\le K s_m$ por la cota simultánea a la misma duración. Se obtiene (7).

### 5. Precio de los dos techos

En el par fijo $t_0,y_0$, sobre la regularidad de las puntas que se detalla abajo, el precio de (5) y (7) juntos es a lo sumo
$$
                     K(d/s_m)^7(s_m/s_M)^2 .                      \tag{8}
$$
Las tres bandas que producen $A,V,F$ usan filas independientes. $A$ se lee en torno a $t_0$, $V(t_0,\cdot)$ y $F$ en torno a $y_0$. En cada una de las dos orientaciones desde los centros distinguimos las ventanas de distancias $[0,w_m]$ y $[w_m,4w_M]$. Pedimos el techo de (5) sólo en las interiores y el de (7) sólo en las exteriores. Fijemos las puntas en los centros y en las fronteras de las ventanas, el exterior y los pisos como en [08, §4]. En $A$ basta retener la primera línea en las ventanas exteriores, en $V$ las dos primeras líneas en las interiores y en $F$ la primera línea en todas ellas. No hace falta prolongar el proceso $V$ a las ventanas exteriores.

Las condiciones que conservamos de regularidad de puntas son:
* En la ventana interior los incrementos orientados de las tres líneas $V,V_2,F$ en cada lado difieren de $\mu w_m$ en a lo sumo $K s_m$. Se tiene la brecha central de (5).
* Los incrementos orientados de $A,F$ hasta distancia $w_m$ y hasta distancia $4w_M$ en cada lado difieren de la duración por $\mu$ en a lo sumo $K s_m$ y $K s_M$, respectivamente.

Aparte de la brecha se cumplen salvo fallo arbitrario por [07, (MC3)] en los correspondientes corredores. Para multiplicadores fijos de los anchos se subdivide en un número acotado de intervalos. La brecha central de $V$ tiene probabilidad a lo sumo $K(d/s_m)^3$. Sólo se fija aquí información exterior al interior de cada puente retenido. No se fija la regularidad de sus trayectorias.

Por [08, §4] las leyes condicionales en las ventanas son las de puentes de Poisson independientes, condicionados al orden y a los pisos respectivos, leyendo el tiempo en la orientación creciente de cada cara. Los eventos que se piden en los techos son decrecientes en las alturas físicas una vez fijadas las puntas. Podemos quitar los pisos, conservando el orden de $V,V_2$. Las cuatro ventanas son condicionalmente independientes para estos ensayos. En particular el puente de $F$ usado en un ensayo exterior no se usa en el interior, salvo por su altura extrema fijada.

En cada ventana interior el par con escalera $V_2,V+1$ debe quedar por debajo de la tercera línea $V(t_0,y_0)+F(y_0)+K d+3-F(u)$, ampliando y redondeando el umbral. Tras cambiar el signo, el perfil posterior es un puente creciente en la orientación común. Si el orden en los extremos falla, el ensayo cuesta cero en probabilidad. En otro caso hay diámetro $\le Kd$ en el centro y $\le K s_m$ en la otra punta. Todos los desplazamientos cruzados son comparables con $w_m$ pues $K s_m\ll w_m$. Por el cociente de tres puentes de [08, §4] el precio condicional es $\le K(d/s_m)^2$ en cada mitad, como en [05, §4]. Si se invierte la orientación se invierten orden y signo.

En cada ventana exterior se trata de dos puentes después de reflejar $F$ contra el techo de (7), agregando una unidad para el orden estricto. Los diámetros extremos son $\le K s_m$ y $\le K s_M$, los desplazamientos cruzados comparables con la duración $4w_M-w_m\asymp w_M$. Por reflexión el precio condicional es $\le K s_m/s_M$. Para verlo con distancias enteras $a,b>0$ entre los dos puentes en las puntas, primer desplazamiento $p$ en orientación creciente y orden de los puentes de abajo arriba, la probabilidad de orden estricto es
$$
                  1-\prod_{j=1}^a\frac{p-a+j}{p+b-a+j}
                          \le C ab/w_M .
$$
Los desplazamientos cruzados garantizan los denominadores. Las dos mitades dan el cuadrado del cociente de escalas.

Integrando contra la brecha central queda (8). Al sumar los pares de malla se cancela el factor del corredor mayor y se obtiene
$$
        \Pr(\mathcal Z)
             \le K\,\frac{s_M^2s_m^2}{d^4}
                       \left(\frac{d}{s_m}\right)^7
                       \left(\frac{s_m}{s_M}\right)^2
                  +O_A(\ell^{-A})\le K' (d/s_m)^3 .
$$
La primera línea de (6) demuestra (1). Esto explica el papel de la amplificación temprana. El techo pequeño y la brecha se examinaron en la mitad final de la banda de disjunción, de manera que se conservan al amplificar antes de la frontera $k$.

### 6. Aplicación a la malla de [126]

El suceso $\mathcal Z$ de [126, §2] tiene allí una definición distinta. En esa nota, un nodo malo y un corte relevante en su intervalo implican por duplicación dos cadenas de déficit $\le Kd$ disjuntas en las $m$ últimas filas de la cara izquierda y **completadas desde el mismo corte** $y$ al que se aplica Greene. Es exactamente el suceso $\mathcal P$ de aquí. Se admite, si el mínimo se expresa como ínfimo, una aproximación de una unidad en la brecha. Esto prueba la primera mejora de [126, (5)]. Para la segunda se sigue usando el test de [126], la existencia de un corte relevante en un intervalo de nodo malo, legible en la cara izquierda y el corte de una testigo. Sólo para su probabilidad sin condición se utilizó (1). Así [119, (2)] a la derecha conserva el factor $K b/s_m$. La prueba de [126, §§2–3] da entonces
$$
 |\mathbb E\delta_*|\le C_\epsilon\ell^\epsilon
   \left[\frac{b s_M}{d^2}\mathcal D+
       \frac{b^2}{s_m}
          \left(\left(\frac{d}{s_m}\right)^4+\frac{b s_M}{d^2}\right)
   \right] .                                                       \tag{9}
$$
No se multiplicó la probabilidad de dos sucesos de disjunción por una supuesta independencia.

---

<a id="capitulo-131"></a>

## [131] Salidas próximas y marca de una omisión

Usamos [130, (1)]. La primera aplicación tolera desplazar la fila de salida. La segunda incluye el costo de que una fila determinada sea omitida.

### 1. Dos salidas a distancia temporal pequeña

En la ley de [130, §1] cambiamos la definición de $\mathcal P$: permitimos dos cortes de salida en $f$ a distancia temporal $\le Kd^2$, incluso con lados diferentes de una marca. Las cadenas siguen teniendo déficit $\le Kd$ cada una en la raíz y son disjuntas en la banda de $m$ filas inmediatamente anterior a $f$. Sea $\mathcal P'$ esta existencia. Se tiene
$$
                    \Pr(\mathcal P')\le K(d/s_m)^4 .             \tag{1}
$$

En efecto usemos el sistema con dos copias del perfil $C_{f-m}$ de [124, §3] antes de las últimas $m$ filas de la cara, y denotemos por $G_f$ su brecha. Las dos cadenas hasta sus cortes de salida $y\le y'$ se llevan a dos cadenas disjuntas del sistema duplicado, usando una copia cada una y sin perder peso. Si $L$ es el libre de la raíz, $C=C_f$ y $F$ el sufijo, se tiene
$$
   C(y)+F(y),\ C(y')+F(y')\ \ge L-Kd .
$$
Además los déficits de los dos prefijos respecto de $C(y)$ y $C(y')$ son cada uno $\le Kd$. Por la identidad de dos salidas de [08, §3], válida para la palabra determinista del sistema duplicado,
$$
                       \min_{[y,y']}G_f\le Kd .
$$
Aquí se suprimen los cortes interiores a un par de copias simultáneas a precio de una unidad en la brecha. En efecto una letra aumenta a lo sumo una de las longitudes en una unidad y los extremos iniciales y finales son cortes de la palabra física. Se puede tomar un corte entre instantes completos en el intervalo. Para tal corte $u$ se tiene $C(u)+F(u)\ge L-K'd$ por [07, (MC3)] en ambas caras, con las pendientes opuestas. Los extremos están en el corredor requerido por [08, (2)] y la distancia es $\le Kd^2$. Las dos cadenas del argumento de Greene en [120, §3], terminadas en $u$ y prolongadas con un mismo sufijo libre, tienen déficit $\le K''d$ cada una y quedan disjuntas en las $m$ filas. Salvo la excepción de regularidad podemos aplicar [130, (1)]. Esto prueba (1) de aquí, también cuando los dos cortes tienen la misma coordenada temporal.

### 2. Variación de la frontera entre filas

Trabajamos ahora con $\ell^{1+c}\le M\le\ell^P$, $c>0$, y una frontera $h$ que tiene al menos $c_0 M$ filas a ambos lados. Las letras $D=\sqrt\lambda$, $K$ permiten los factores de comparabilidad y polilogaritmos anteriores. Tomemos $r\ge\ell^{c_1}$, $r\le c_0M/4$, $c_1>0$ fijo. Para
$$
      1\le n\le r^{2/3}\ell^{-\rho},\qquad d=D\sqrt n
$$
con $\rho>0$ fijo, sea $\mathcal A_{h,n,r}$ el suceso siguiente. Existe una frontera $i$ con $|i-h|\le 2n+2$ y dos cadenas de déficit $\le Kd$ cada una con el mismo corte en $i$, disjuntas en las $r$ filas inmediatamente anteriores a $i$ o en las $r$ posteriores. Se admiten redondeos de $n,r$ a enteros. Entonces
$$
                      \Pr(\mathcal A_{h,n,r})
                             \le K n^2 r^{-4/3} .                 \tag{2}
$$
Las constantes de $K$ pueden depender de todos los márgenes de potencia.

Para la disjunción anterior tomemos la frontera fija $h_-=h-\lceil 4n\rceil-4$. Las cadenas siguen disjuntas en $\lfloor r/2\rfloor$ filas anteriores a ella. Su duración desde $h_-$ hasta $i$ es $\le K n\lambda$: basta ampliar el tramo a $l=\lceil 10n\log^{C}(2+\ell)\rceil$ filas, donde $C$ se elige grande según el polilogaritmo del déficit. Para ese tamaño en [08, (2)] se tiene
$$
         l^{-1/3}\sqrt{\Lambda+Kd/s_l}
            \le l^{-1/3}\sqrt\Lambda
                       +K'\frac{n^{1/4}}{\sqrt l}=o(1).
$$
Se garantiza también $l\gtrsim\Lambda^{12}$ y $l=o(r)$. Los dos cortes en $h_-$ distan a lo sumo $K n\lambda=K d^2$ por la coincidencia en $i$. Se aplica (1) a esa frontera con $\lfloor r/2\rfloor$ filas, ya que $d/s_r\lesssim\ell^{-\rho/2}$. Para las disjunciones posteriores se invierten filas y tiempos usando $h_+=h+\lceil 4n\rceil+4$. Se obtiene (2) sin pagar por el número de posiciones de $i$.

### 3. Una fila omitida cerca de la frontera

Si $n$ es polilogarítmico y $j$ es una fila determinista a distancia polilogarítmica de $h$, para la omisión $O_j$ por la canónica inferior se cumple
$$
                 \Pr(O_j\cap\mathcal A_{h,n,r})
                   \le C_\epsilon\ell^\epsilon\ell^{-1} r^{-4/3}.
                                                                    \tag{3}
$$
En esta cota $K$ y las distancias polilogarítmicas se fijan antes de tomar la pérdida $\epsilon$. La orientación de la canónica se mantiene. Se prueba en la ley original antes de seleccionar ningún cruce.

Sea $B$ la banda de $2n_0+1$ filas con centro en $j$, donde $n_0=\lceil\Lambda^{12}\rceil$ como en [01]. Fijado su exterior, la prueba para una sola omisión de [01, §2 y §5] da un ensayo $\mathcal T$ que, fuera de la excepción arbitraria, es necesario para $O_j$ y satisface
$$
              \Pr(\mathcal T\mid\text{exterior})\le K Z/\ell ,
                  \qquad \mathbb E Z^p\le K_p\quad(p\ge1).
$$
Recordemos que $Z$ cuenta las celdas de la lista de entrada obtenida borrando las filas de $B$ y usando su tangente con las restricciones de duración. La llegada del salto de la canónica que cruza $j$ cae en una de $Z$ ventanas de longitud $K\lambda$. Cabe reiniciar a ambos lados al menos dos gradientes en cada lectura con tolerancia constante. La cuenta de Mecke de [01, §2] para una llegada cuesta $\le K\ell^{-2}$ por unidad de tiempo, también si el salto abarca más filas. Basta la unión en estas ventanas y en las posibilidades logarítmicas de filas. Se usa sólo el acierto de la regularidad en la ley original para deducir la necesidad.

Reemplacemos los relojes de $B$ por una copia independiente. En la ley conjunta y salvo fallo arbitrario, $\mathcal A_{h,n,r}$ implica en la nueva caja el suceso de (1) en una de dos fronteras fijas $h\pm L_0$ con $\lfloor r/2\rfloor$ filas y con tolerancias $K'D$ y $K'D^2$, respectivamente para los pesos y la distancia de los cortes. Aquí $L_0$ se elige polilogarítmico, mayor que la distancia de cualquier fila de $B$ y de cualquier $i$ ensayado a $h$, más dos. Para verificar la implicación se conserva la frontera anterior si hay disjunción anterior y la posterior en el otro caso. En esa frontera ya antes del cambio los cortes están próximos por la duración de §2, ampliando el tramo por un factor polilogarítmico según $L_0$. Se conservan los cortes y las marcas exteriores de los dos testigos al reoptimizar en $B$, por lo que continúa la disjunción en las filas indicadas. La duración de sus tramos en $B$ y la de la nueva canónica allí son $\le K\lambda$ por el mismo argumento de ampliación. Todos los libres de $B$ entre tales tiempos $v$ están en $v\pm KD$ en las dos realizaciones, por concentración de cuentas de las $2n_0+1$ filas y suma a lo largo de cualquier partición, como en [01, §§2 y 4]. Al pasar también la nueva canónica al ambiente antiguo se obtiene el cambio de óptimo $\le K D$. El déficit de los dos testigos en la copia es por tanto $\le K'D$. Las fronteras utilizadas son exteriores a la banda cambiada incluso si $i$ pertenecía a ella.

Llamemos $\mathcal T'$ a la unión de los dos sucesos nuevos. Por (1), $\Pr(\mathcal T')\le K r^{-4/3}$. Truncando $Z$ a $\ell^{\epsilon/2}$ por momentos y retirando las condiciones de regularidad, se usa independencia condicional entre $\mathcal T$ y $\mathcal T'$ dado el exterior. Así se obtiene
$$
 \Pr(O_j\cap\mathcal A_{h,n,r})
      \le K\ell^{-1+\epsilon/2}\Pr(\mathcal T')+O_A(\ell^{-A}),
$$
que prueba (3). No se afirmó la conservación del salto original de la canónica después del cambio.

---

<a id="capitulo-132"></a>

## [132] Influencia de una fibra espacial en los relojes lejanos

Trabajamos en los pivotes de [05, §§1–3]. Para una media con test en filas anteriores se pueden fijar también los tableaux de registro y los tiempos de los dos lados de la palabra. Si al cambiar las primeras longitudes del pivote se modifica un reloj lejano, la inversión de [04] da una brecha pequeña en un sistema duplicado con una salida próxima al pivote.

### 1. Corte temporal y variables de la fibra

Usamos la raíz de [131, §2], con $T=M\lambda$, $D=\sqrt\lambda$, $p=(1+D)^{-2}$. Fijamos $h$ con márgenes $\ge c_0 M$ y un tiempo $z$ en $(0,T)$, que casi seguramente no es marca. En el pasado de $z$ escribimos $A_i$ para el libre hasta la fila $i$. En el futuro escribimos $C_i$ para el libre desde la fila $i$ invirtiendo filas y tiempo. El libre de toda la raíz es $L=\max_i(A_i+C_i)$ por concatenación en el corte temporal. Se usa el pivote en $h$ de [05, §2]: $A_h>A_{h-1}$ y la inserción de una marca de $h$ en $z$ selecciona la etiqueta $h$ en la canónica inferior justo después de la inserción. En particular
$$
                         A_h+C_h\ge L-1.
$$
La medida $d\nu_{h,z}$ es la ley ordinaria de la raíz restringida al pivote, sin normalizar. Se escribe $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$.

Sea $n_0=\lceil\Lambda^{12}\rceil$ como en [05], con $\Lambda$ el logaritmo de la ventana. Para un radio entero $n_0\le n<M-h$, se usa la fibra de [05, §3] ampliando su información exterior $\mathcal O_n$ con lo siguiente.

* Se conservan los tiempos ordenados de las marcas en cada lado y los dos tableaux de registro completos.
* En los patrones de inserción se conservan **todas** las partes salvo las correspondientes a $U_j,V_j$, $1\le j<n$.

Denotamos esta información por $\mathcal F_n$. Disminuye al aumentar $n$. La ley de los recorridos, condicionada en $\mathcal F_n$ para $d\nu_{h,z}$, es uniforme con las mismas restricciones de [05, (5)]. En efecto dado el número de marcas y sus tiempos, todas las palabras de etiquetas son equiprobables. La forma terminal de cada lado se mantiene. En cada uno los tableaux de registro son uniformes dada la forma e independientes de la inserción. El pivote impone solamente las desigualdades de [05, §3] sobre las primeras longitudes. Fijados los datos retenidos no se introduce un peso adicional en
$$
 \begin{gathered}
 U_0=V_0=0,\qquad U_n=X,\quad V_n=Y',\\
 U_j\ge\alpha_j,\qquad V_j\le\beta_j,\qquad U_j\le V_j+1\quad (1\le j<n),
 \end{gathered}                                                     \tag{1}
$$
con los dos caminos no decrecientes, $\alpha_j=\lambda^{+,h+j+1}_2-A_h$, $\beta_j=C_h-\lambda^{-,M-h-j+2}_2$ en la notación de [05]. En el extremo se cumple $X\le Y'+1$.

En particular, en cada lado están fijadas la primera línea temporal completa del alfabeto entero y las listas de las letras expulsadas de esa primera línea con sus tiempos. Para ver lo segundo, las filas a partir de la segunda del tableau de inserción son el tableau de inserción de la palabra expulsada. Están fijadas pues las partes inferiores del patrón determinan sus contenidos letra por letra. El tableau de registro de esa palabra está determinado por las filas inferiores del de registro completo, renumerando en orden. Por la biyección RSK queda fijada la palabra expulsada y los tiempos se leen en los mismos índices. Esto identifica los datos de [04, §3], excepto los terminales intermedios que varían en (1).

En el **futuro** todos los relojes de las filas físicas $1,\ldots,h-1$ son fijos en la fibra. Al invertir [124, (1)] en el orden del alfabeto reflejado se empieza por la primera línea completa y los terminales hasta llegar al de la fila física $h$, que permanece fijo. Para recuperar una fila $i<h$ sólo se necesitan entre los terminales los correspondientes a $i$ y $i+1$ además de los datos ya recuperados desde las filas físicas menores. Ningún terminal variable está en esa parte.

### 2. Desenrollar la inversión del pasado

Escribimos $A_i(t)$, $0\le t\le z$, para el perfil del pasado, $A_i(z)=A_i$, y $R_i$ para las letras expulsadas de valor $i$. Denotamos por $L^R_{l+1:i}(t,u)$ el libre de $R_{l+1},\ldots,R_i$ entre los cortes $t,u$, contando los aumentos posteriores al corte $t$ hasta el corte $u$. Se trabaja en los cortes de la palabra, incluyendo ambos extremos. Para cada $l<M$ se tiene
$$
 \begin{split}
 A_l(t)=\min\bigg\{&
    \min_{l\le i<M}\{A_i(z)-L^R_{l+1:i+1}(t,z)\},\\
   &\min_{t\le u\le z}\{A_M(u)-L^R_{l+1:M}(t,u)\}\bigg\}.
 \end{split}                                                       \tag{2}
$$
En [124, (1)] el término terminal al pasar del nivel $i+1$ al $i$ da $A_i(z)-R_{i+1}(z)+R_{i+1}(t)$. El otro da el mínimo de $A_{i+1}(u)-R_{i+1}(u)+R_{i+1}(t)$ con $u\ge t$. Al iterar, la maximización de las cuentas descontadas a través de los cortes sucesivos es el libre indicado. La opción de parar en el terminal $A_i(z)$ contiene la fila expulsada $i+1$.

Fijemos $l\le h-r$ con $r\ge1$ y $l\ge1$. Dentro de la fibra de §1 tomemos dos realizaciones en las que
$$
       |U_j-jD|+|V_j-jD|\le H_1\qquad(0\le j\le n)                 \tag{3}
$$
con $H_1\ge D$. Si los relojes físicos hasta la fila $l$ difieren, por §1 el cambio está en el pasado. En cada realización estos relojes se recuperan de $A_l(\cdot)$ por las inversiones inferiores con los mismos terminales y los mismos $R$. Por tanto $A_l(\cdot)$ cambia y el mínimo en (2) difiere en algún $t$.

Veamos en la primera realización la consecuencia aun si su mínimo es el mayor. Si es el menor, alguna opción de terminal variable realiza el mínimo en ella. Si es el mayor, tomamos la opción que minimiza en la segunda. Es necesariamente de terminal variable y al volver a la primera su valor aumenta a lo sumo $2H_1$ por (3), por lo que está a esa distancia o menos del mínimo en la primera. En ambos casos existe $i$ con $h+1\le i\le h+n-1$ y un corte $t\le z$ con
$$
                  A_l(t)+L^R_{l+1:i+1}(t,z)\ge A_i(z)-2H_1 .
$$
En el sistema duplicado de [124] con entrada $l$ y salida $i+1$ esto implica
$$
 G_{i+1}(z)
   = A_{i+1}(z)-\max_{t\le z}\{A_l(t)+L^R_{l+1:i+1}(t,z)\}
                     \le D+4H_1                                  \tag{4}
$$
por (3). El mismo razonamiento vale en la otra realización.

Por Greene y la sustitución de las copias como en [120, §3], en el pasado hay dos cadenas de peso $\ge A_{i+1}-5H_1$ disjuntas en marcas de $l+1,\ldots,i+1$. Supongamos además en la realización ensayada que $h+n+2\le M$ y
$$
                  |C_{h+j}-C_h+jD|\le H_1\qquad (0\le j\le n+2).
                                                                    \tag{5}
$$
Entonces $A_{i+1}+C_{i+2}\ge L-1-D-2H_1$. Se añade el mismo sufijo desde $z$ en las filas que comienzan en $i+2$. Quedan dos cadenas de déficit $\le10H_1$, con un mismo corte $z$ tras $i+1$ y disjuntas en las últimas $r$ filas hasta esa frontera. Si $H_1=KD\sqrt n$ se ha obtenido $\mathcal A_{h,n,r}$ de [131, §2].

En particular si en la parte de la fibra que satisface (3) hay dos realizaciones con relojes diferentes hasta $l$, toda realización de esa parte que cumpla (5) da la conclusión. Se la compara con alguna otra de la misma parte en la que los relojes hasta $l$ difieran.

### 3. Regularidad y evento exterior malo

Sean $h$ y $r$ como en [131, §2], $1\le l\le h-r$ y
$$
               n_0\le n\le r^{2/3}\ell^{-\rho}
$$
con $\rho>0$ fijo. En los pivotes podemos exigir salvo fallo arbitrario
$$
   |z-h\lambda|\le K w_M,\qquad
   |A_{h+j}-A_h-jD|+|C_{h+j}-C_h+jD|
                      \le K D\sqrt n\qquad(-1\le j\le n+2).        \tag{6}
$$
Precisemos la uniformidad más allá del rango de [05, (10)]. Una cadena de déficit $\le1$ pasa por la fila $h$ al tiempo $z$ pues $A_h+C_h\ge L-1$. El corredor se sigue de [08, (2)] en los cortes de filas $h-1,h$ que encierran el tiempo. Para la variación de un perfil pasado de $a$ a $a+j$ filas evaluado en $z$, con $a$ y $a+j$ entre $h-1$ y $h+n+2$, $j>0$, la fórmula es
$$
     A_{a+j}-A_a=
       \max_{v}\{ A_a(z-v)-A_a(z)+L_j(z-v,z)\}.
$$
$L_j$ usa las $j$ filas añadidas. El tiempo $z$ está en el corredor de $a\lambda$ de ancho $K w_M$ por $n\le M^{2/3}$. Para un óptimo se tiene $v\le K n\lambda$ aplicando [08, (2)] al tramo final de $\max(j,n_0)$ filas. En ese rango de $v$ se tiene
$$
    A_a(z-v)-A_a(z)=-(1+1/D)v+O(KD\sqrt n)
$$
por [07, (MC3)], subdividiendo en un número polilogarítmico de trozos si hace falta. Por [08, (1)] o [113, (10)] el libre de las $j$ filas está acotado superiormente por $(1+1/D)v+jD+K D\sqrt n$. Para la cota inferior se elige $v=j\lambda$ y se usa el mismo valor central con el error opuesto por la cola inferior simultánea en pendientes comparables. Queda la estimación para el pasado y el futuro se invierte en ambos órdenes. Las cotas son simultáneas en los tiempos ordinarios $z$ con los márgenes indicados. También bastan excepciones de potencia arbitraria para cada tiempo fijo antes de integrar.

Eliminando la regularidad de los datos interiores, definimos un suceso **exterior** $\mathcal G_n$ por las condiciones siguientes, con $H_1=K_1D\sqrt n$, $K_1$ un polilogaritmo suficientemente grande.
$$
 \begin{split}
 |X-nD|+|Y'-nD|&\le H_1,\\
   \alpha_j&\le j X/n-H_1,\qquad
   \beta_j\ge j Y'/n+H_1\qquad(1\le j<n).
 \end{split}                                                       \tag{7}
$$
Agregamos que en la parte de la fibra que satisface (3) con ese $H_1$ los relojes físicos hasta $l$ sean idénticos en todas las realizaciones. Se permite la parte vacía. Es una prueba exterior porque se conocen las dos listas de tiempos y se puede invertir RSK sobre todas las alternativas finitas de (1).

En un pivote que cumple (6), eligiendo $K_1$ dominante, se tiene
$$
             \mathcal G_n^c\quad\Longrightarrow\quad
                        \mathcal A_{h,n,r}                         \tag{8}
$$
en la raíz original con umbral $K D\sqrt n$. En efecto (6) implica (3), (5) y la primera condición de (7). Si falla la condición de identidad de los relojes basta §2. En un fallo de la primera pared, la brecha en las dos primeras longitudes del pasado de $h+j+1$ filas es $\le K D\sqrt n$ por (6). En un fallo de la segunda pared lo mismo ocurre en el futuro desde $h+j-1$. Por Greene se tienen dos cadenas disjuntas en toda esa cara de déficit $\le K D\sqrt n$ respecto de su libre. En el primer caso se completan con un mismo sufijo libre desde $h+j+2$ al tiempo $z$ y en el segundo con un mismo prefijo libre hasta $h+j-2$. La pérdida adicional es $\le K D\sqrt n$ por (6) y el pivote. Se conserva la disjunción en las $r$ filas necesarias de la cara y ambas cadenas pasan por el mismo corte en la frontera elegida. Esto prueba (8) y no necesita herencia de paredes entre radios sucesivos.

---

<a id="capitulo-133"></a>

## [133] Correlación del conteo con duración y relojes anteriores

Al testar sólo contra relojes hasta una frontera anterior a los saltos ensayados, el cambio de estado en [05, §2] se evita desde la fórmula de Mecke. Se puede usar la media en la mayor fibra que deja leer esos relojes. El costo resultante es el del inverso de una longitud de orden $r^{2/3}$ salvo pérdidas, donde $r$ es el retardo en filas.

### 1. Resultado

Fijamos como en [131] una raíz determinista de $M$ filas, $\ell^{1+c}\le M\le\ell^P$, tiempo $T=M\lambda$, $\lambda\asymp\ell$, bajo la ley de Poisson independiente. Sea $J$ un intervalo determinista de $H\le\ell^{3/2}$ filas con márgenes $\ge c_0 M$. Sea $Y$ de módulo a lo sumo uno, legible en los relojes hasta una fila $l\ge1$, durante todo $[0,T]$. Pedimos que
$$
         \ell^{c_1}\le r\le\min(H,c_0 M/4),
                   \qquad l+r\le\min J
$$
para $c_1>0$ fijo. Con la canónica inferior de últimos cruces denotamos por $N_J$ el número de filas omitidas y por $V_J$ la duración de $J$. Escribimos $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $\mu=1+1/D$, $p'=dp/d\lambda=-p^2\mu$. Para todo $\epsilon>0$ se tiene
$$
 \left|\mathbb E\big[Y\{N_J-p H-p'(V_J-\lambda H)\}\big]\right|
                      \le C_\epsilon\ell^\epsilon q_H r^{-2/3},
                         \qquad q_H=H/\ell.                       \tag{1}
$$
La media absoluta y el módulo de la media con test anterior son problemas diferentes. (1) no estima el ruido local una vez vistos los relojes de $J$.

### 2. El precio de una fibra mala

Se usa $d\nu_{h,z}$, $\mathcal F_n$ y $\mathcal G_n$ de [132] para $h\in J$. Tomemos $n=2^j n_0$, $n_0=\lceil\Lambda^{12}\rceil$, hasta el mayor $n_*\le r^{2/3}\ell^{-\rho}$ para $\rho>0$ fijo suficientemente pequeño según $c_1,\epsilon$. Los parámetros polilogarítmicos se fijan según la potencia deseada de las excepciones. Aquí $K$ permite polilogaritmos y se integran para cada $h$ por separado las medidas no normalizadas.

Escribamos
$$
 W_j=\mathbf1_{\{U_j=V_j=0\}},\qquad
 W=\sum_{j=0}^{n_0}g_p(j)W_j,\qquad
             g_p(j)=(j-1)_+-2pj+p^2(j+1).
$$
En estas fórmulas $V_j$ es la variable de fibra de [132, §1]. La duración del intervalo se denota sólo por $V_J$. Tenemos
$$
 \begin{split}
 \int_0^T\!\!\int d\nu_{h,z}\,dz&\le K\ell ,\\
 \int_0^T\!\!\int\mathbf1_{\mathcal G_n^c}\,d\nu_{h,z}\,dz
           &\le K\ell\, n^2 r^{-4/3},\\
 \int_0^T\!\!\int |W|\mathbf1_{\mathcal G_{n_0}^c}\,d\nu_{h,z}\,dz
           &\le C_\alpha\ell^{-1+\alpha} r^{-4/3}
                         \qquad(\alpha>0).
 \end{split}                                                       \tag{2}
$$
En efecto por [05, §2] para $0\le j\le n_0$ el pivote con $W_j=1$ equivale a que insertar una marca de la fila $h+j$ en $z$ produzca un salto contado por la canónica desde $h$ a $h+j$ en esa marca. Se usa este enunciado para cada $j$ por separado. Mecke lleva la integral de la indicatriz a la esperanza del número de tales saltos, evaluando cualquier condición adicional en el ambiente al retirar la marca.

Si en la ley anterior a la inserción se da $\mathcal G_n^c$, por [132, (8)] se obtiene $\mathcal A_{h,n,r}$ salvo fallo arbitrario. La regularidad de [132, (6)] se retira **antes** de cambiar por Mecke, con costo de potencia arbitraria pues se integra a horizonte polinómico y $|W|\le K$. Las cadenas de ese suceso se conservan después de insertar una marca, ignorándola, con déficit aumentado a lo sumo en una unidad. Si un corte temporal es precisamente $z$, en la palabra antes de la inserción $z$ era ordinario, y ahora se puede usar el mismo lado en las dos cadenas. De este modo en el ambiente con la marca la condición de fibra mala requiere el mismo suceso geométrico con umbral aumentado, independientemente de cuál sea la marca que haya que retirar.

Para $j=0$ hay a lo sumo $K\ell$ saltos ensayados por $h$ salvo fallo arbitrario en el ambiente de salida, por duración en un bloque de $n_0$ filas y concentración simultánea por fila. Para $j\ge1$ hay a lo sumo un salto con predecesor $h$ y destino mayor. Esto y [131, (2)] prueban las dos primeras líneas de (2), usando $j=0$, $W_0=1$. En la última, a $j=0$ corresponde el factor $p^2$ y a $j=1$ un coeficiente de módulo $\le2p$, dando en ambos casos $K\ell^{-1}r^{-4/3}$ por $n_0$ polilogarítmico. Cada $j\ge2$ requiere la omisión de $h+1$ en el ambiente con la marca insertada. Se aplica [131, (3)] con esa fila y el mismo $n_0$. Sumando los factores polilogarítmicos con una pérdida menor se obtiene la última línea de (2). En las excepciones que quedan al contar saltos se usa el segundo momento del número de marcas.

### 3. Mayor radio admisible

Sea $\mathbb E_n$ la media en la fibra dada $\mathcal F_n$ bajo el pivote. En $\mathcal G_n$ vale
$$
                         |\mathbb E_n W|\le K p^2/n .             \tag{3}
$$
Es el cálculo de [05, (12)] con el alcance siguiente. Para precisar el alcance, la primera línea de [132, (7)] da $|X-nD|+|Y'-nD|\le K_1 D\sqrt n$. Elegimos $K_1$ que domina los factores de [132, (6)] pero con $K_1=o(\sqrt{n_0})$, o aumentamos $n_0$ a una potencia logarítmica mayor como se explica abajo. Entonces $X,Y'\asymp nD$ y se pueden quitar las paredes en (1) de esa nota a costo de potencia arbitraria por las cotas de desviación de dos composiciones uniformes de [05, §5] y por el costo $\le n$ de condicionar al orden. Se fija $K_1\gg\sqrt\Lambda$ con el margen necesario para esos fallos. El número de alternativas conserva el cociente $H_n$ de [05] pues los tiempos y los tableaux de registro fijados no cambian los pesos por [132, §1].

En efecto [05, §5] para $j=1,2,3$ da, con $v=n^2/((n+X)(n+Y'))$,
$$
            \mathbb E_n W_j=v^j(1+O(1/n))+O_A(\ell^{-A}),\qquad
                         |v-p|\le Kp/\sqrt n .
$$
La suma de los módulos desde $j=3$ está acotada en media por $Kp^3$. Sustituyendo los dos primeros valores se obtiene
$$
                \mathbb E_n W=(p-v)^2+O(K(p^2/n+p^3)).
$$
Como $n\le r^{2/3}\le H^{2/3}\le\ell$, esto prueba (3).

Para fijar las potencias de logaritmos, puede usarse desde el principio $n_0=\lceil\Lambda^a\rceil$ con $a\ge12$ suficientemente grande. La cota de (6) de [132] usa corredores determinados por [08, (2)] en alturas proporcionales a $M$, un número fijo o polilogarítmico de aplicaciones de [07, (MC3)] en ancho $O(n\lambda)$ y las cotas escalares. Sus factores se pueden fijar **antes** de $a$: la duración en la ampliación de tamaño $\max(j,n_0)$ es $\le C n\lambda$ con $C$ fijo para $a\ge12$, y $n\lambda\lesssim w_M$. Las comparaciones de las fibras utilizan después los $n_0$ elegidos y los mismos $K_1$. [131, (2)–(3)] admite todo radio polilogarítmico inicial, con las listas de la banda privada de omisión a la escala de [01]. Aumentar $a$ no exige agrandar el radio mínimo de esas listas. El truncamiento de saltos en [05, §§1–2] se usa aquí con esta elección de $n_0$.

Sea $I_n$ el indicador de que $n$ es el **mayor** radio con $\mathcal G_n$. Entonces $I_n$ es $\mathcal F_n$-medible. En ese caso se lee en esa información un valor $Y_n$ de módulo $\le1$ que coincide con $Y$ en la parte que cumple [132, (3)], por la constancia de los relojes. Por ejemplo se puede tomar la primera alternativa en un orden prefijado entre las finitas que cumplen la condición, y cero si no hay ninguna. Descartar la parte restante cuesta una excepción de potencia arbitraria en las integrales por [132, (6)]. No se exige la regularidad como condición de la media de la fibra.

La integral con $Y W I_n$ se calcula así con $Y_n I_n\mathbb E_n W$ salvo esos errores. Para el mayor radio de la lista se obtiene un módulo $\le K p^2\ell/n_*$. Para $n<n_*$, como $I_n$ implica $\mathcal G_{2n}^c$, las líneas segunda de (2) y (3) dan
$$
              K(p^2/n)\ell n^2 r^{-4/3}
                       \le K\ell^{-1} n r^{-4/3}.
$$
No se supone independencia entre las pruebas de dos radios. Si no hubo admisible se usa la última línea de (2). Por $n_*\asymp r^{2/3}\ell^{-\rho}$, con $\rho$ y las pérdidas menores que $\epsilon/4$, obtenemos por fila
$$
       \left|\int_0^T\!\!\int YW\,d\nu_{h,z}\,dz\right|
                    \le C_\epsilon\ell^{-1+\epsilon}r^{-2/3}.      \tag{4}
$$

### 4. Regreso a las omisiones

Denotemos por $Y_J^{\rm saltos}$ la suma de $g_p(j)$ sobre los saltos de [05, §1] con predecesor $h\in J$ y $j\le n_0$. La inserción de la fila $h+j$ no altera ningún dato del test $Y$. Por ello Mecke y (4) dan
$$
        |\mathbb E[Y\,Y_J^{\rm saltos}]|
                           \le C_\epsilon\ell^\epsilon q_H r^{-2/3}.
                                                                    \tag{5}
$$
En particular no se paga la variación de un test que leyera la etiqueta marcada de [05].

Controlamos en primera media lo que se pierde en las dos puntas de $J$. En la regularidad de duración el tramo de filas anterior a la primera marca recogida, el posterior a la última y todo salto positivo tienen longitud $\le n_0$ como en [05, §1], y $J$ está lejos de los dos extremos físicos. La suma de $(j-1)_+$ cuenta precisamente las filas omitidas interiores a los saltos positivos ensayados. Su diferencia con $N_J$ se acota por la cantidad de omisiones en $n_0+1$ filas a ambos lados de cada extremo de $J$, con media $\le K/\ell$ por [01, §5]. La suma de $j$ difiere de $H$ en $\le K$, error multiplicado por $p$ o $p^2$. El número de saltos ensayados difiere del número de marcas recogidas en $J$ a lo sumo en dos, porque se ensaya por predecesor en vez de por llegada. Así, escribiendo $L_J$ para el libre local entre los cortes canónicos de $J$,
$$
       \mathbb E|Y_J^{\rm saltos}-N_J+2pH-p^2(H+L_J)|\le K/\ell.
$$
Se pagaron las excepciones por momentos. Como $H\ge\ell^{c_1}$, por [08, §§1–2] y la tangente en la duración real se tiene
$$
    \mathbb E|L_J-(\lambda+2D)H-\mu(V_J-\lambda H)|
                                      \le K s_H .
$$
Se aplica el control simultáneo de duración y del libre en los extremos aleatorios. El número de marcas recogidas en $J$ es $L_J$ por sustitución. Como $p^2(1+\lambda+2D)=p$ y $p'=-p^2\mu$, el error en primera media al pasar de (5) a (1) es $\le K(\ell^{-1}+p^2 s_H)$. Ambos términos están acotados por $K q_H H^{-2/3}$, pues $p^2 s_H\lesssim\ell^{-3/2}H^{1/3}$. Esto termina la demostración.

---

<a id="capitulo-134"></a>

## [134] Duración del sufijo en la correlación con el peso

El exponente $2/3$ de [133] requiere centrar las omisiones por la duración efectiva. Aquí se usa el propio cambio de un nodo para controlar la duración al multiplicarla por el peso de [125]. Así se puede reservar el factor de los momentos de la malla para el residuo con media pequeña.

### 1. Una suma de costos ensayada en las filas anteriores

Sean los datos de [133, §1] con $J$ de $H$ filas, $M\ell^{-c_2}\ge H\ge r\ge\ell^{c_1}$, $H\le\ell^{3/2}$, $c_2>0$ y $r\le c_0 M/20$. Además de $p,p',D$ de allí, usamos $\kappa_D$ de [03, (7)]. Si $Y$ lee sólo los relojes de las primeras $l$ filas, $|Y|\le1$, $l+r\le\min J$, entonces
$$
 \left|\mathbb E\left[Y\big\{
       D_J-\kappa_D p H-\kappa_D p'(V_J-\lambda H)\big\}\right]\right|
       \le C_\epsilon\ell^\epsilon q_H
                               (r^{-2/3}+\ell^{-5/6}) .           \tag{1}
$$
Se usa la convención de cero para la pérdida en inviabilidad como en [128].

En efecto [128, (3)] permite sustituir $D_J$ por $\sum_{i\in J}c_i$ con el último término de error. Para cada fila $i$ se tiene
$$
       |\mathbb E[(c_i-\kappa_D\mathbf1_{O_i})Y]|
                    \le C_\epsilon\ell^\epsilon/(\ell s_r).       \tag{2}
$$
Aquí hace falta la **prueba por fila** de [20, (3)] ya usada en [21, §5] y [123, §3], con $m=\lfloor r/2\rfloor$. El test de relojes se detiene antes de $i-1-m$. Para $m<\ell$, que no está en el enunciado de [20, (3)], precisemos los alcances.

* El anclaje de la prueba del prefijo en [04, §3] se toma $m$ filas antes de la fila privada. La inversión y la duplicación son deterministas. La escala de la mayor ventana en [20, §2] se elige con $\sqrt{H_{\max}}=s_m\ell^{-\rho}$ y la menor con $\sqrt{H_{\min}}=\ell^\rho$, con $\rho>0$ suficientemente pequeño según $c_1,\epsilon$. Se cumplen los márgenes respecto de $w_m,w_M$ y las longitudes crecen como potencias. La regularidad del extremo temporal y los estimadores de prefijos de [03, §3] mantienen sus hipótesis. En particular estos últimos no exigen que $H_{\min}$ exceda $\ell$.
* [20, (4)–(5)] sólo exige los márgenes de la fila en la madre y las restricciones de radio que acabamos de verificar. La prueba de [04, (R1)] usa [07, (MC3)] en dos perfiles de alturas proporcionales a $M$ y repartos en intervalos de longitud de potencia $\ll w_m$ con margen. Los mismos repartos conservan la marca de brecha de [20, (5)] con el aumento del umbral allí indicado.
* En [04, (R2)] se ensaya la disjunción en una banda de altura proporcional a $m$ y en [04, (R3)] se usa además el vecindario de radio $m/100$ para las anclas. [08, §§2–4] aplica en ambos casos para $m\ge c\ell^{c_1}$, porque los umbrales de disjunción y de retorno allí empleados divididos por $s_m$ pierden una potencia. Si en el retorno falta una de las anclas cercanas se conserva una banda de altura proporcional a $m$ sin encuentro. Si están las dos, el test de sustitución de [04, §4] se lee en el vecindario como antes. Los costos canónicos de una cara en [08, (4)] sólo usan el lado permitido. Se puede redondear el radio a un múltiplo entero fijo con factor de comparabilidad.

Por tanto se conserva el costo por radio $C_\alpha K\ell^\alpha(1+\sqrt{W/H'})/(\ell s_m)$ de [20, §2] para radios temporales consecutivos $H'\le W$, con $\sqrt{W/H'}\le\ell^{2\rho}$. La potencia del costo sin radio admisible es la de [20] por la cota de omisión de una fila en la madre. La elección de pérdidas pequeñas da (2), uniformemente en $i$. Como $r\le\ell^{3/2}$, se tiene $1/s_r\le r^{-2/3}$. Sumando (2) y usando [133, (1)] se obtiene (1).

### 2. Probar la duración en un solo nodo

Tomamos las hipótesis de [126, §§1 y 4] con exigencias previas vacías, $A=A_1$ a la izquierda y $J=B_1$ a la derecha. Pedimos que sean intervalos y ambas longitudes estén en $[H/4,H]$, con $H$ como en §1, en particular $M\ge\ell^{1+c}$ y $H\le\min(M\ell^{-c_2},\ell^{3/2})$, y que haya por lo menos $m$ filas libres a cada lado de la frontera $f$. Suponemos $\ell^{c_1}\le m\le H/4$ y márgenes $\ge c_0M$ para los intervalos. En (1) se tomará $l=f$ y $r=\lfloor m/2\rfloor$, reduciendo $c_1$ y los márgenes si hace falta. En esta sección $b,B,d$ son los de [126] y $W_j$ los pesos de la malla de [125] para el costo centrado del grupo $A$. Con $S_N=\sum_j W_j$ se cumple
$$
      \left|\mathbb E[S_N(V_J-\lambda |J|)]\right|
                     \le C_\epsilon\ell^\epsilon w_H b/s_m .       \tag{3}
$$
En efecto para un perfil $Y_0$ en la frontera $f$ escogemos el último corte que maximiza $Y_0+F$, y desde allí la canónica del sufijo de las filas posteriores a $f$. Denotemos por $\Theta(Y_0)$ su duración en $J$ menos $\lambda |J|$, truncada en módulo a $L_H=K_0 w_H$ con $K_0$ polilogarítmico grande. Esta lectura se define para los perfiles por tramos del cambio de [125], con los dos lados de los saltos y el último extremo de la meseta en el lado que corresponda. Se puede extender por cero ante un dato no admisible. Es medible por maximización en las listas de cortes. No consulta la realización física a la izquierda de $f$ aparte del argumento funcional. Para $Y_0=C$ recupera la duración canónica por herencia y la regla de último cruce, y el recorte no actúa salvo fallo arbitrario por [08, (2)].

Si alteramos $C$ sólo en un intervalo $I_j$ de [125] en módulo $\le b$, todo maximizador está en la región relevante $C+F\ge L-20b$ de [126]. Si no hay tal corte en $I_j$ la lectura no puede cambiar. Y si los dos sufijos seleccionados tienen una marca común en las $m$ filas posteriores a $f$, sus colas desde esa marca son idénticas, por la regla canónica aplicada al mismo problema restante. En detalle, cada cola es óptima o se podría aumentar el peso. Entre las óptimas se puede reemplazar por la inferior conservando hasta la marca, así que ambas usan esa elección y los últimos cruces posteriores. El instante de entrada a $J$ también es posterior o igual al de la marca y queda determinado por esa cola, incluso si la marca es de la última fila previa a $J$. Por tanto una diferencia de $\Theta$ exige la disjunción de los sufijos en esa banda. Al anteponerles prefijos libres hasta sus cortes, se obtienen dos cadenas de déficit $\le2b$ en la raíz. Esto implica el suceso $\mathcal E$ de [126, §2].

Aplicamos [125, (4)] con funcional $\Theta/L_H$ y con desplazamientos nulos en todos los nodos salvo $j$. El peso de ese nodo no cambia, pues (3) de la misma nota usa sólo su propio desplazamiento. El primer término del cambio es $\Theta(C)/L_H$. La segunda trayectoria difiere sólo en $I_j$ y en a lo sumo $b$ en la regularidad. Por la detección anterior,
$$
    |\mathbb E[W_j\Theta(C)]|
       \le 2L_H\Pr(\mathcal E,\ I_j\text{ contiene un corte relevante})
                                                +O_A(\ell^{-A}).
$$
Sumamos esta desigualdad por [119, (3)] a ancho $d^2$, que permite limitar la cuenta de tales intervalos por $\ell^{\epsilon'}$ con fallo arbitrario. Como $\Pr(\mathcal E)\le K b/s_m$ y la retirada del recorte cuesta sólo errores arbitrarios por momentos, resulta (3). Aquí no se necesitó una estimación del tamaño de $S_N$ en una ley condicionada por los cortes.

### 3. Consecuencia para la interacción con signo

En [126, (3)] y su mejora [130, (9)] se puede sustituir
$$
       (b s_M/d^2)\mathcal D \quad\text{por}\quad
       (b s_M/d^2)q_H(m^{-2/3}+\ell^{-5/6})
                     +q_H H^{-1/3} b/s_m                         \tag{4}
$$
bajo las condiciones de §2. Precisamente, en el lado derecho final se conservan las pérdidas de potencia arbitrariamente pequeñas en todos los términos.

En efecto en [126, §3] para $A_0=\varnothing$ se toma $a_0=0$ y el desplazamiento es cero. En la otra aplicación se llega a $\mathbb E[S_N\Phi(C)]$ con $2\Phi(C)=D_J-e_1$ fuera de la excepción arbitraria, tomando $e_0=0$. Podemos sustraer cualquier constante de tamaño polinómico por [125, (4)]. Sustraemos también el término lineal de duración. Por (3) y $|p'|\le C\ell^{-2}$ su precio es
$$
               C_\epsilon\ell^\epsilon\ell^{-2}w_H b/s_m
                     =C_\epsilon\ell^\epsilon q_H H^{-1/3} b/s_m.
$$
El residuo se evalúa multiplicando (1) por el tope $\ell^{\epsilon'}\sqrt N\,b/d$ de [125, (6)] y tomando como test $S_N$ truncado y dividido por ese tope. Es legible en los relojes de las primeras $f$ filas y el truncamiento cuesta una excepción arbitraria por los momentos polinómicos. Como $\sqrt N\le K s_M/d$, resulta (4). Las comparabilidades de los tamaños permiten usar $H$ en lugar de $|J|$ en las cotas.

Se ha cambiado sólo el último producto de [126, §3]. Si se mejora por otro método el costo de los nodos malos en [126, (6)], la presente sustitución sigue siendo válida sin regularidad adicional dentro de las fibras de [125]. El uso de la duración del sufijo impide concluir una cota de orden $q_H m^{-2/3}$ para el costo sin corrección contra **cualquier** test.

---

<a id="capitulo-135"></a>

## [135] Transferencia a la escala de cada incremento

La diferencia de medias de [123, (1)] se traslada entre raíces con error $O_\epsilon(\ell^\epsilon q_R/s_R)$ siempre que la razón de alturas entre la raíz menor y el intervalo crezca como potencia. No se exige que crezca a una potencia fijada por la ganancia buscada.

### 1. Enunciado

Sean $0<\alpha\le1/2$, $\alpha<\tau<1$, $R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor}$ y $M\asymp\ell^{1+\tau}$. Usamos la ley y los márgenes de [128, §3] para un intervalo $U$ de tamaño $R$ en la raíz determinista. Escribamos
$$
         \Delta_M(U)=\mathbb E_M D_U-\sum_{i\in U}\mathbb E_M c_i,
              \qquad q_h=h/\ell,\quad s_h=\sqrt\ell h^{1/3}.
$$
Con las definiciones de [114, §1] y de [03, (7)] para $D=\sqrt\lambda$, se tiene uniformemente en compactos de $\lambda/\ell$,
$$
     \left|v(\lambda)-\kappa_D p(\lambda)-\Delta_M(U)/R\right|
                \le C_\epsilon\ell^\epsilon/(\ell s_R).
                                                                    \tag{1}
$$
Aquí $p(\lambda)=(1+\sqrt\lambda)^{-2}$. Por tanto [123, (1)] con exponente $\rho>0$ implica [123, (2)] con
$$
                           \gamma=\min(\rho,\alpha/3).             \tag{2}
$$

### 2. Descomposición del residuo en bloques canónicos

Trabajamos en la raíz de $M$ filas y en otra de $M_0=\lceil\ell^{120}\rceil$ filas a la misma pendiente. En la segunda usamos un bloque $U'$ de $R$ filas con márgenes $\ge M_0/5$. Para los bloques de cualquiera de las dos canónicas escribimos $D^\pi(P)$ para el costo de todas las visitas del bloque entre sus propios cruces. Como en [123, §3] usamos costos individuales $\widehat c_i^{\,h}$ de radio $h$ de [20, §3], siempre exigiendo la visita de $i$ entre las dos marcas conservadas y con el mismo tope logarítmico en ambas raíces y en todo radio.

Sea $0<\delta<\min(\alpha/2,\epsilon/10,1/20)$ y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$. Se subdivide el bloque de $R$ filas hasta tamaño $r$ por mitades. Denotemos $F_h(P)$ para $h=r,R$ el puntaje recortado de [10, (7)] en el bloque de $h$ filas con radio individual $h$ y tope $\ell^\delta q_h$. Denotemos por $X_h(P)$ para $h=2r,4r,\ldots,R$ la suma de costos de los dos hijos menos el del padre, entre los tiempos de la misma canónica y con visitas completas. En $X_h$ usamos la regla y convenciones de [15, §2] con tope $\ell^\delta(1+\sqrt{q_h})$. Escribimos $W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}$.

En la regularidad simultánea vale
$$
 F_R(U)=\sum_{|Q|=r} F_r(Q)
         -\sum_{h=2r,4r,\ldots,R}
           \left(\sum_{|P|=h}X_h(P)+\sum_{i\in U} W_{i,h}\right) . \tag{3}
$$
Se aplica la misma fórmula con $U'$. Las sumas sobre bloques se toman en el árbol de las divisiones deterministas, con sus posiciones originales. El primer telescopado usa que el costo del padre es la suma de los costos hijos menos el incremento. El segundo resta las diferencias de los costos individuales para terminar restando el radio mayor.

Para verificar la desaparición de los recortes de $F$ y las convenciones de lectura se usan [06, (3)], [112, (2)] y [08, (2)] como en [123, §3]. Para $X_h$ los tres costos tienen error respecto del tamaño por $v_2(\lambda)$ a lo sumo
$$
                  C_\xi K\ell^\xi (1+\sqrt{q_h})
$$
por [06, (3)], cambio de pendiente relativo $K h^{-1/3}$ y $h\le R\le\ell^{3/2}$, con $K$ polilogarítmico y $\xi$ arbitrariamente pequeño. Los centros se cancelan y se toma $\xi<\delta/2$. Todas las excepciones se integran por las cotas polinómicas. El cálculo se satisface incluso cuando la altura madre sobrepasa ampliamente el rango conocido de los defectos pequeños.

### 3. Cambio de raíz

En el lado derecho de (3) se cumple [12, (G)] con los siguientes precios, en cada caso para toda pérdida de potencia.
$$
    \begin{array}{c|ccc}
       & F_r & X_h & W_{i,h}\\ \hline
       g & q_r\ell^{-5/6} & q_h/s_h & 1/(\ell s_h)
    \end{array}
$$
Para $F_r$ basta [10, (11)], con el redondeo diádico discutido en [123, §3]. Para $W_{i,h}$ lo prueba [20, §3]. Las posiciones centrales en la banda de $9h$ se pueden redondear siempre del mismo lado. Para $X_h$ precisamos el argumento de [15, §2] en el rango presente, sin usar el arranque de esa nota. Todas las reglas sólo leen las $3h$ filas centrales a la escala correspondiente, son borelianas e invariantes por traslación temporal y no dependen de la pendiente. Para leer los cruces de $X_h$ se busca la primera marca posterior en filas y se toma su tiempo por la izquierda, poniendo cero si falta en el radio de lectura o en inviabilidad de los problemas implicados. El puntaje es no negativo y está acotado por el incremento sin tope con la misma convención de viabilidad.

En una banda de $9h$ y en los vértices de los recortes de [02, §2, (TRm)], consideremos $X_h$ para el padre central, con los cortes de la canónica de cada caja determinista. Por [14, (7)] se tiene $\mathbb E X_h\le C_{\xi'}\ell^{\xi'}q_h/s_h$ para todo $\xi'>0$. En efecto se toma $H_*=h$ con $B_u$ de [14] igual a $\ell^\xi(1+\sqrt{q_u})$ por [06, (3)] y [10, (1)], $\xi$ arbitrariamente pequeño. Los padres satisfacen $h\ge\ell^{1+c'}$ con $c'<\delta$ fijo y admiten la división exacta en dos. El término $\ell^{-1+\zeta}$ con $\zeta<1/20$ y $q_\ell/s_\ell$ quedan absorbidos por $q_h/s_h$, y la suma diádica de $B_u^2/s_u$ para $\ell\lesssim u\le h$ es $\le C\ell^{2\xi} q_h/s_h$. Como en [10, (11)] los recortes mantienen la lectura en las filas interiores. Coincidir allí en la canónica preserva el puntaje completo, incluidos los tiempos leídos y el tope. El supremo en ambas celdas es medible por las palabras finitas. Así (TRm) demuestra (G) con el precio indicado. Las constantes de estos argumentos se toman para las cotas fijas de los grados y para el margen de exponente fijado por $\delta$.

En cada tamaño se compara el sumando de la primera raíz con el homólogo de la segunda mediante [12, (2)] con el test uno, el mismo horizonte auxiliar y un retardo que es una fracción fija suficientemente pequeña de la altura respectiva. Dicha fracción se toma menor que un octavo del margen proporcional en cada raíz. Los radios son $\le R$, por lo que cada retardo supera a su radio por un factor de potencia. El costo de comparar las medias de cada par de sumandos es
$$
            C_{\xi'}\ell^{\xi'} g\,s_h/s_M
$$
usando $h=r$ en las hojas. El mismo horizonte es necesario dentro de cada par, sin comparar medias auxiliares de reglas distintas. A cada altura sobre las hojas el precio conjunto sin el factor de pérdida es
$$
     (R/h)(q_h/s_h)(s_h/s_M)+R(\ell s_h)^{-1}(s_h/s_M)
                           =2q_R/s_M .
$$
Para las hojas es $(R/r)q_r\ell^{-5/6}s_r/s_M\le C\ell^{\delta/3}q_R/s_M$. Tomando $\xi',\delta$ pequeños según $\epsilon$ y sumando se obtiene
$$
       |\mathbb E_M F_R(U)-\mathbb E_{M_0}F_R(U')|
                      \le C_\epsilon\ell^\epsilon q_R/s_M.        \tag{4}
$$

### 4. Identificación

Por [128, (1)] y [20, (6)], $\Delta_M(U)$ difiere de $\mathbb E_M F_R(U)$ en a lo sumo $C_\epsilon\ell^\epsilon q_R/s_R$. En la raíz auxiliar usamos la estimación por fila de [123, §3] en $U'$ con [20, (6)]. Se obtiene
$$
    \mathbb E_{M_0} F_R(U')=
        \mathbb E_{M_0}D^\pi(U')-R\kappa_D p(\lambda)
             +O_\epsilon(\ell^\epsilon q_R/s_R).
$$
Las afirmaciones son uniformes para todos los $U'$ con márgenes $\ge M_0/5$. Aplicamos [123, §4] al bloque central de tamaño $R_3=2^{\lfloor3\log_2\ell\rfloor}$ en la raíz auxiliar. Cada hoja de $R$ filas aporta la misma media $R\kappa_D p(\lambda)+\Delta_M(U)$ salvo $O_\epsilon(\ell^\epsilon q_R/s_R)$, por (4). La diferencia hasta el padre, en media por fila, es $O_\epsilon(\ell^\epsilon/(\ell s_R))$ por [123, (7)]. La calibración de altura $R_3$ cuesta $O_\epsilon(\ell^{-2+\epsilon})$ por fila. Como $s_R\le\ell$ concluimos (1). La implicación (2) usa además [03, (13)].

La regla en (4) es un residuo de costos localizados. El paso a (1) paga de nuevo el error de imponer los cortes y el de localizar las visitas de radio $R$. Por ello (4) sola no permite poner $s_M$ en el denominador de (1).

---

<a id="capitulo-136"></a>

## [136] Precio de dos omisiones en el error de la malla

Al recobrar el costo de la omisión a la derecha primero conservamos el casi empate y el ensayo de la izquierda. Sólo en la ley restaurada amplificamos el último ensayo. Usamos dos radios de remuestreo distintos.

### 1. Enunciado

En [126, §§1 y 4] sean $A_0=B_0=\varnothing$, $A_1=A$, $B_1=J$, con $A,J$ intervalos de longitudes $\le H\le\ell$, márgenes de proporción fija en la raíz de $M$ filas y al menos $m$ filas libres a cada lado de la frontera $f$. Usamos la ley determinista de [119, §1], $\lambda\asymp\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $q_h=h/\ell$, $D=\sqrt\lambda$, $\Lambda=\log(2+\ell)$ y $K$ para factores polilogarítmicos que pueden cambiar. Pedimos, para $\eta>0$ fijo,
$$
     m\ge\ell^\eta,\qquad D\ell^\eta\le d\le s_m\ell^{-\eta}.
$$
Podemos tomar $a_i=e_i=0$ y $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$. En efecto [126, §4] con pérdidas menores que $\xi$ da (2) de allí por ser $q_H\le1$, los centros acotados y la cota inferior posterior automática. Rigen las convenciones de las notas citadas, incluida la de inviabilidad.

En estas condiciones [130, (9)] admite la mejora
$$
 |\mathbb E\delta(A,J)|\le C_\epsilon\ell^\epsilon
   \left[\frac{b s_M}{d^2}\mathcal D+
       \frac{b^2}{s_m}\,q_H^2
          \left(\left(\frac{d}{s_m}\right)^4+\frac{b s_M}{d^2}\right)
   \right] .                                                       \tag{1}
$$
Se usa $\mathcal D$ de [126, §1] para $Z=D_J$. Si además se cumplen las condiciones de [134, §§1–2], incluyendo $M\ge\ell^{1+c}$ y $H\le M\ell^{-c_2}$ para $c,c_2>0$ fijos, se puede reemplazar $(b s_M/d^2)\mathcal D$ en (1) por
$$
           (b s_M/d^2)q_H(m^{-2/3}+\ell^{-5/6})
                    + q_H^2 H^{-1/3} b/s_m .                      \tag{2}
$$
En (2) se usa el mismo enunciado de [134, (1)] y una mejora del cobro de la duración. Las afirmaciones valen para todo $\epsilon>0$, eligiendo los fallos regulares suficientemente pequeños. La prueba permite según necesidad pérdidas arbitrariamente pequeñas frente a $\xi$.

### 2. Remuestreo de una banda privada

Sea $O_{i,r}(u)$ la existencia de una cadena con déficit $\le u$ en la raíz para la que la **canónica libre de la banda** de $9r$ filas centradas en $i$ (redondeo inferior a la izquierda) entre sus dos cortes omite $i$. Tomamos $r\ge\ell^{c}$ y $r/M\le\ell^{-c}$ para $c>0$ fijo, márgenes de proporción fija de la banda y $1\le u\le K s_r$. En el evento $Q(u)$ permitimos otras testigos, en número fijo, de déficit $\le u$, con una condición común que puede leer los relojes exteriores, las partes exteriores de esas cadenas y sus cortes incluidos los de entrada y salida de la banda. Sólo el presupuesto de las testigos consulta el peso de las cadenas y el libre de la raíz. En la aplicación se admite omitir $Q$. Para algún $K'$ polilogarítmico y todo $\epsilon,A_*>0$ se tiene
$$
      \Pr\{O_{i,r}(u),Q(u)\}\le
          C_\epsilon\ell^{-1+\epsilon}\Pr\{Q(K's_r)\}
                         +O_{A_*}(\ell^{-A_*}).                    \tag{3}
$$

Reemplazamos las filas privadas por una copia independiente. En la ley conjunta, las duraciones a través de la banda de todas las testigos originales y del nuevo óptimo están en $9r\lambda+[-K_1w_r,K_1w_r]$ por [08, (2)], con $K_1$ polilogarítmico, salvo excepción de potencia arbitraria. Simultáneamente a iguales cortes con esas duraciones los dos libres privados difieren a lo sumo en $K_2s_r$. En efecto son cajas de pendiente comparable, y [113, §1] permite redondeo interior y exterior en tiempo a paso uno y unión polinómica. Los lados se cubren por las mismas cotas. Al trasladar el nuevo óptimo al sistema antiguo reoptimizando sólo en la banda, el nuevo libre global no puede superar al viejo en más de $K_2s_r$. Trasladando las cadenas antiguas a la nueva caja por el mismo procedimiento, conservamos cortes y partes exteriores a déficit $\le K's_r$, con $K's_r\ge u+2K_2s_r$. Esto incluye la testigo de la omisión, sin exigir omisión en la copia.

En la caja nueva se listan las celdas de ancho $w_r\ell^\delta$ en la entrada de la banda por las que pasa alguna cadena a ese déficit. Para $\delta>0$ arbitrariamente pequeño respecto de $c$, por [119, (3)] son a lo sumo $\ell^\delta$ salvo excepción arbitraria, ya que $K'\ell^{-\delta/2}\le\ell^{-\delta/3}$. Se subdividen en celdas de ancho $\le w_r$, y para cada una se cubren las salidas a duración admitida por $K_3$ celdas de ancho $w_r$. Se puede usar el mismo $K_1$ en las duraciones, pues se preservaron los cortes. Se recorta la lista a $C K_3\ell^{2\delta}$ pares. La lista y $Q(K's_r)$ se leen en la caja nueva. Al retirar las regularidades conjuntas la banda antigua es independiente de esa caja, y debe cumplir en un par de la lista [08, (6)] con intervalo de una fila. Cuesta $\le K_4/\ell$ por par. Con $2\delta<\epsilon$ sale (3). No se ha impuesto que una testigo de déficit positivo sea canónica.

### 3. Condiciones de activación

Usamos la malla, la regularidad y la terminología de [126, §2]. Escribamos $g=[C-C_A]_b$, $h=[F-F_J]_b$, funciones no negativas, y sea $\mathcal E$ el evento de las dos cadenas de déficit $\le20b$ disjuntas en las $m$ filas a la derecha de $f$. Para $\iota=0,1$, sea $Z_\iota(u)$ la existencia de una cadena de déficit $\le u$ con corte en $f$ perteneciente a algún $I_n=[x_{n-1},x_{n+1}]$ donde se cumpla lo siguiente.

* En algún punto $t\in I_n$ se tiene $g(t)>0$.
* Para $\iota=1$ se exige además que el nodo $n$ sea malo, es decir que falle $\mathcal B_n$ de [125].

Excepto el presupuesto, el test sólo lee los relojes hasta $f$ y el corte de la testigo en $f$. Sea $Z_R$ la existencia de un corte relevante de [126], $C+F\ge L-20b$, en el que $h>0$. Probaremos, para $\iota=0,1$,
$$
 \begin{split}
  \Pr(Z_\iota(20b),\mathcal E,Z_R)
        &\le C_\epsilon\ell^\epsilon \frac{b}{s_m}
                     q_H^2 (d/s_m)^{4\iota},\\
  \Pr(Z_\iota(20b),\mathcal E)
        &\le C_\epsilon\ell^\epsilon \frac{b}{s_m}
                     q_H (d/s_m)^{4\iota}.
 \end{split}                                                       \tag{4}
$$

Primero explicamos la suficiencia. Toda diferencia entre lecturas $\Phi$ en los perfiles de [126, §3] exige $\mathcal E$ en la regularidad de allí. Exige también $Z_R$ pues de lo contrario ambas optimizaciones de $\Phi$ coinciden en todos los máximos relevantes. Si la variación en el paso $n$ puede ser no nula, el intervalo $I_n$ debe contener un corte relevante y $g(x_n)>0$. Se pueden acoplar idénticamente las modificaciones fuera de $I_n$ y en todas partes si $g(x_n)=0$. Esto exige $Z_0(20b)$ y, si se descarta ese paso en (6) de [126], también $Z_1(20b)$, pues $\psi=1$ en la regularidad. Queda la comparación entre el perfil final y $C-g$. En todo intervalo de malla con algún corte relevante las dos puntas son interiores. Si ambas son buenas se da el desplazamiento exacto por [126, §3]. Si hay una mala, su $I_n$ cubre todo el intervalo. Sin $Z_1(20b)$, $g$ es entonces idénticamente cero allí y también se da el desplazamiento exacto.

En consecuencia el costo de [126, (6)] se acota por $2b(1+N_*)$ sobre la primera intersección de (4) con $\iota=1$, donde $N_*$ cuenta los $I_n$ con corte relevante, y por cero fuera de ella, salvo excepciones. Se tiene $N_*\le\ell^{\epsilon'}$ salvo fallo arbitrario para cada $\epsilon'>0$ por [119, (3)]. Para el reemplazo de $\Psi_{n-1}$ por $\Psi_0$ se conserva la misma intersección con $\iota=0$ al usar [125, (6)] en el telescopado de [126, §3]. El tope para el máximo de las sumas de pesos es $\ell^{\epsilon'}\sqrt N\,b/d$, con $\sqrt N\le K s_M/d$. Así se obtiene (1). El término con $\mathcal D$ queda intacto.

Para (2) se aplica [134, §§2–3]. En el cambio de un único nodo $n$ de esa prueba tampoco puede variar $\Theta$ si $g(x_n)=0$. Se conserva $Z_0(20b)$ en la intersección de $\mathcal E$ con la existencia de corte relevante en $I_n$ **cuando se evalúa la diferencia de lecturas**. Nótese que para esta comparación no se exige $Z_R$. Sumando con $N_*$ acotado como arriba y la segunda cota de (4) con $\iota=0$, se obtiene el factor adicional $q_H$ en [134, (3)] y de ahí (2). En ningún caso se ha insertado un indicador de activación a modo de peso dentro de la identidad de cambio sobre la fibra.

### 4. La izquierda

Para cualquier $20b\le u\le d$ probamos
$$
           \Pr(Z_\iota(u))\le C_\epsilon\ell^\epsilon
                                     q_H (d/s_m)^{4\iota}.        \tag{5}
$$
En efecto el punto $t$ donde $g(t)>0$ está a distancia $\le2d^2$ del corte de la testigo. Por [07, (MC3)] como en [126, (5)] al cancelar las pendientes se tiene $C(t)+F(t)\ge L-Kd$. Los puntos de la malla están dentro del corredor ampliado de las dos caras y $d^2\le w_m$. Completando la canónica de $C(t)$ por un sufijo libre se obtiene por herencia $O_{i,r_1}(Kd)$ para alguna $i\in A$, con
$$
                     r_1=\lceil(d/\sqrt\ell)^3\rceil .
$$
En efecto $g(t)>0$ implica que esa canónica no recoge una marca en alguna de las filas requeridas. El radio $r_1$ crece como potencia, $r_1/m$ es pequeño como potencia y $s_{r_1}\asymp d$. La banda queda antes de las últimas $\lfloor m/2\rfloor$ filas de la cara.

Para $\iota=1$, como en [126, (5)] y [130, §6], el fallo del nodo en la regularidad de [125, (1)] da dos cadenas de déficit $\le Kd$ disjuntas en las $m$ últimas filas antes de $f$, con el mismo corte de salida. Aquí también se permite $u\le d$, pues en el punto donde falla la brecha se tiene $C+F\ge L-Kd$ por el mismo módulo. Ese punto puede diferir de $t$. En (3) conservamos como $Q$ la existencia de este par disjunto en las últimas $\lfloor m/2\rfloor$ filas y con salida común. Por [130, (1)] en la ley restaurada su probabilidad es $\le K(d/s_m)^4$. Si $\iota=0$ se omite el test. Sumando en $i$ sale (5). La segunda cota de (4) resulta de [119, (2)] para $Z_\iota(20b)$ y (5).

### 5. La derecha y el casi empate

En $Z_R$ completamos un prefijo libre por el sufijo canónico en un corte relevante con $h>0$. Esa canónica omite alguna $i\in J$. Por herencia se cumple $O_{i,r_0}(20b)$ con $r_0=\lceil\ell^\delta\rceil$, para $\delta>0$ arbitrariamente pequeño respecto de $\eta$. La banda de $i$ queda después de $f+\lceil3m/4\rceil$. En $\mathcal E$, [08, §§2–3] aplicado al tercio central da, salvo excepción arbitraria, una frontera $k$ de una lista determinista de tamaño $K$ en ese tercio con dos cadenas de déficit $\le20b$ cuyos cortes distan al menos $U=c w_m/\Lambda^3$. Designemos esta separación por $T_k(20b)$ y usemos $T_k(u)$ cuando se amplíe el presupuesto.

Fijados $i,k$, sea
$$
    R(u)=\{Z_\iota(u),T_k(u),O_{i,r_0}(u)\}.
$$
La primera amplificación se hace **antes** de remuestrear. Mostramos
$$
     \Pr(R(20b))\le C_{\epsilon'}\ell^{\epsilon'}(b/D)
                  \Pr(R(2D))+O_{A_*}(\ell^{-A_*}).                \tag{6}
$$
Tomamos $n_0=\lceil\Lambda^{12}\rceil$ filas tras $k$, disjuntas de la banda de $i$. En la regularidad de [08, (2)] la duración en ellas de ambas testigos de la separación está entre $n_0\lambda/2$ y $2n_0\lambda$. Para la primera entrada en $I=[z,z+n_0\lambda)$ en una partición fija, la segunda testigo atraviesa **esas filas enteras** fuera de $J_I=[z-n_0\lambda,z+4n_0\lambda]$, pues $U\gg n_0\lambda$. Ambas entradas están en el corredor y los intervalos necesarios son interiores.

Condicionamos en el exterior del rectángulo de $n_0$ filas y tiempos $J_I$. Con una lista de puntos uniformes como en [01, §3], usamos $n$ puntos con $n$ de Poisson de media $\mu=5n_0^2\lambda$. Sea $P_n$ el óptimo con entrada en $I$ y duración en el rango anterior, y $P_*$ el óptimo con tránsito íntegro fuera de $J_I$ en esas filas, fijo. Se requiere $|P_n-P_*|\le20b$. En el rango $|n-\mu|\le \Lambda\sqrt\mu$, salvo fallo arbitrario simultáneo de las listas,
$$
       P_{n+l}>P_n+40b,\qquad l=\lceil20 n_0^3 b\rceil.
$$
En efecto elegimos un óptimo restringido a partir de los $n$ puntos con cortes fijados. Cada punto entre los $l$ siguientes puede agregarse si está en la fila activa a su tiempo durante el cruce. La probabilidad es $\ge1/(10n_0)$ y todos los aciertos se agregan simultáneamente. Se usa Chernoff y unión polinómica. Las colas de $n$ cuestan fallo arbitrario. Por monotonía quedan a lo sumo $l$ índices de origen en el rango.

Usamos desde cada uno los $\lfloor D\rfloor$ índices imagen siguientes, con masa a razón acotada por debajo pues $D\Lambda/\sqrt\mu=o(1)$. El libre de la raíz aumenta a lo sumo $D$. Las antiguas cadenas y sus cortes siguen disponibles a déficit $\le2D$ para $\ell$ grande. Los tests en el prefijo, la separación y la canónica privada entre los mismos cortes subsisten. En particular se tiene $R(2D)$ y hay una cadena de déficit $\le2D$ con entrada en $I$. Para cada $I$ la multiplicidad al invertir a lista fija es $\le l$. Se vuelve a la ley original antes de sumar en $I$. El número de celdas posibles en la imagen es $\le C\ell^{2\delta'}$ salvo fallo arbitrario, para $\delta'>0$ suficientemente pequeño. En efecto basta [119, (3)] en $k$ a ancho $\lambda\ell^{\delta'}$ con presupuesto $2D$, truncar a $\ell^{\delta'}$ las celdas y subdividir a ancho $n_0\lambda$. El número total es siempre polinómico. Esto da (6) tomando $2\delta'<\epsilon'$.

Ahora (3) con $r_0$ conserva $Z_\iota$ y $T_k$, a presupuesto $u_0=K's_{r_0}$, en la ley nueva. En ella [119, (1)] en $k$ conserva $Z_\iota(u_0)$ pues su propiedad lee sólo el prefijo hasta $f$. Se tiene $u_0\le d$ y $u_0/\sqrt U\le\ell^{-c'}$ para algún $c'>0$ si $\delta$ es pequeño. Por (5) y (6),
$$
 \begin{split}
 \Pr(R(20b))
    &\le C_{\epsilon'}\ell^{3\epsilon'} K
        \frac bD\,\frac1\ell\,\frac{u_0}{\sqrt U}
                    q_H(d/s_m)^{4\iota}+O_{A_*}(\ell^{-A_*})\\
    &\le C_{\epsilon'}\ell^{3\epsilon'+\delta/3} K
        \frac{b}{\ell s_m}q_H(d/s_m)^{4\iota}
                                  +O_{A_*}(\ell^{-A_*}).
 \end{split}
$$
Al sumar por las $\le H$ filas y las $K$ fronteras, con $\delta,\epsilon'$ suficientemente pequeños, queda la primera cota de (4). Esto completa (1) y (2). El remuestreo de la izquierda sólo se aplicó a la ley original sin el test privado de la derecha.

---

<a id="capitulo-137"></a>

## [137] Dos correcciones explícitas hasta el exponente 15/19

Se combinan [127], [130] y [134]–[136]. El alcance con centro físico sigue siendo todo exponente fijo menor que uno. Esta nota se ocupa de la expansión del centro y de las dos conclusiones con las constantes explícitas de [114].

### 1. Ahorro colectivo con signo

Fijemos $0<\Gamma<1/6$, $\alpha=3\Gamma$, $\tau=3\Gamma+\theta$, donde $\theta>0$ será suficientemente pequeño en función de $\Gamma$. Sean $R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor}$ y $M=\lceil\ell^{1+\tau}\rceil$. En la raíz determinista de $M$ filas con ley de Poisson independiente de tasa uno y tiempo $M\lambda$, $\lambda/\ell$ en un compacto fijo de $(0,\infty)$, sea $U$ un intervalo determinista de $R$ filas con márgenes $\ge M/5$. Denotamos como en [129] por $D_U$ la pérdida al imponer las visitas de $U$ y por $c_i$ la de una sola fila $i$, con cero en inviabilidad de la raíz. Entonces para todo $\epsilon>0$
$$
          \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
            \le C_{\epsilon,\Gamma,\theta}\ell^\epsilon
                                  q_R\ell^{-5/6-\Gamma},
         \qquad q_h=h/\ell,\qquad s_h=\sqrt\ell h^{1/3}.          \tag{1}
$$
Las constantes son uniformes en $\lambda$ y la posición de $U$ en estas condiciones.

Como en [129, §1], por telescopado diádico basta probar en cada padre de tamaño $2\le H\le R$ con mitades consecutivas $A,B$ que
$$
           |\mathbb E\delta(A,B\mid\varnothing)|
                     \le C_\epsilon\ell^\epsilon q_H\ell^{-5/6-\Gamma}.
                                                                    \tag{2}
$$
La suma de los $q_H$ en cada generación vale $q_R$. Usamos las coordenadas
$$
             x=\log_\ell H-1,\quad p=\max(x,0)/2,\quad
             u=\min(x,0),\qquad 2p+u=x .
$$
Aquí $-1<x\le3\Gamma$. El parámetro $p$ de este cálculo es un exponente, no la probabilidad de [133].

Tomemos la descomposición [129, (3)] con esquina de ancho $l\le H/2$. En [127, (1)] se puede usar cualquier $\zeta\in(0,1/2-3\Gamma)$ y el umbral de distancia $\ell^{\gamma_0}$ con $0<\gamma_0<1/6-\Gamma$. Sus dos cotas para las parejas de la esquina dan como en [129, (4)]
$$
     C_\epsilon\ell^\epsilon
        \left(H\ell^{-2+\gamma_0}
                     +\ell^p l^{5/3}\ell^{-5/2}\right).           \tag{3}
$$
La primera parte cumple (2). Para $x\le-3\Gamma/2$ se usa $l=H/2$. Desaparecen los otros tres términos de [129, (3)] y el costo de la segunda parte dividido por $q_H\ell^{-5/6}$ tiene exponente $2x/3\le-\Gamma$, aparte de la pérdida arbitraria.

En $-3\Gamma/2<x\le3\Gamma$ usamos
$$
             y=\tfrac35(x-p-\Gamma),\qquad
             l=\lfloor\ell^{1+y}/16\rfloor,\qquad
             m=\lfloor l/4\rfloor .
$$
Se tiene $-3\Gamma/2<y\le3\Gamma/10$, $y\le x$, y $p+5y/3-x=-\Gamma$. Así la esquina cumple (2) y en cada una de las tres interacciones restantes hay dos intervalos de largos entre $H/4$ y $H$ sin exigencias previas. En medio de su hueco queda una frontera $f$ con al menos $m$ filas libres a ambos lados.

### 2. Costo de las interacciones separadas

Elijamos
$$
               d=s_m\ell^{-a_d},\qquad
               a_d=\tfrac14(\Gamma+u-y/3)+\theta .               \tag{4}
$$
Como $\Gamma+u-y/3$ vale $(6\Gamma+4x)/5$ para $x\le0$ y $6\Gamma/5-x/10$ para $x\ge0$, se cumple $\theta\le a_d\le3\Gamma/10+\theta$. En particular $d/\sqrt\lambda\gtrsim\ell^{1/3-4\Gamma/5-\theta}$ y $d/s_m\le\ell^{-\theta}$. Las hipótesis de [126, (1)] y [130, §1] se cumplen con $\eta>0$ fijo suficientemente pequeño. En efecto para $x>0$ tomamos los topes de [126, §4] con $b\lesssim\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$, donde $2p\le3\Gamma<1/2$. Para $x\le0$ tomamos los de [136, §1], $b=B=\lceil\ell^\xi\rceil$. Aquí y en lo sucesivo $\xi>0$ es arbitrariamente pequeño. Se dispone de [134] pues $M\ge\ell^{1+c}$, $H/M\le\ell^{-\theta}$, $m\asymp\ell^{1+y}$ con $1+y>3/4$ y $m/H\le1/64$. Se reducen las potencias de margen según las constantes de comparabilidad. Además $m^{2/3}\lesssim\ell^{5/6}$.

En las tres interacciones usamos [130, (9)] con [134, (4)] para $x>0$ y [136, (1)–(2)] para $x\le0$. El resultado para el módulo de cada esperanza es, con pérdida arbitraria y constante uniforme, a lo sumo
$$
   \frac{b s_M}{d^2}q_H m^{-2/3}
   +\frac{b^2}{s_m}\ell^{2u}
         \left[\left(\frac d{s_m}\right)^4+\frac{b s_M}{d^2}\right]
   +q_H\ell^u H^{-1/3}\frac b{s_m}.                               \tag{5}
$$
La sustitución de [134] se hace en el ensayo contra el peso de la malla. Es esencial conservar ahí el término de duración.

Tras dividir por $q_H\ell^{-5/6}$, usando $s_m\asymp\ell^{5/6+y/3}$ y $s_M\asymp\ell^{5/6+\tau/3}$ y dejando aparte pérdidas arbitrariamente pequeñas, obtenemos los exponentes
$$
 \begin{split}
   E_1&=p-\tfrac23(1+y)+\tau/3-2y/3+2a_d,\\
   E_2&=2p-x+2u-y/3-4a_d=-\Gamma-4\theta,\\
   E_3&=3p-x+2u-5/6+\tau/3-y+2a_d,\\
   E_4&=p+u-(1+x)/3-y/3 .
 \end{split}
$$
En particular se utilizó la distancia mínima $m$ en la potencia $-2/3$ de $E_1$. Para comprobar los máximos se sustituyen $a_d,y$ y se usa $2p+u=x$,
$$
 \begin{split}
   E_1+\Gamma
       &=\tfrac{19}{10}p+\tfrac12u-\tfrac9{10}x+
                  \tfrac{17}5\Gamma-\tfrac23+\tfrac73\theta
         \le 4\Gamma-\tfrac23+\tfrac73\theta,\\
   E_3+\Gamma
       &=\tfrac{37}{10}p+\tfrac52u-\tfrac{17}{10}x+
                  \tfrac{16}5\Gamma-\tfrac56+\tfrac73\theta
         \le \tfrac{73}{20}\Gamma-\tfrac56+\tfrac73\theta,\\
   E_4+\Gamma
       &=\tfrac65 p+u-\tfrac8{15}x+\tfrac65\Gamma-\tfrac13
         \le\tfrac75\Gamma-\tfrac13 .
 \end{split}
$$
La primera línea tiene su supremo al aproximarse a $x=-3\Gamma/2$ por la derecha. Las otras dos toman su máximo en $x=3\Gamma$. Los tres números son estrictamente negativos al escoger $\theta>0$ suficientemente pequeño. Podemos por ejemplo tomar $0<\theta<\min(\Gamma/10,(1/6-\Gamma)/10)$. Elegimos después $\xi$ y las pérdidas auxiliares para absorberlas, incluso tras la suma logarítmica de niveles. Quedan probadas (2) y (1).

### 3. Forma física, ley puntual y campo

Por [135, (1)] el costo de transferencia en la media por fila es $O_\epsilon(\ell^\epsilon/(\ell s_R))$. Se tiene $\alpha/3=\Gamma$, de modo que (1) da
$$
       |v(\lambda)-\kappa_D(1+D)^{-2}|
              \le C_{\epsilon,\Gamma}\ell^{-11/6-\Gamma+\epsilon},
                   \qquad D=\sqrt\lambda ,
$$
con $\kappa_D$ de [03, (7)] y $\theta$ ya elegido. Dado $\epsilon>0$ se toma primero $1/6-\Gamma<\epsilon/2$ y luego pérdidas menores que $\epsilon/2$. Por [03, (13)], uniformemente en la comparabilidad indicada,
$$
 \boxed{\quad
       |v(\lambda)-\kappa_D(1+D)^{-2}|+|v(\lambda)-v_2(\lambda)|
                           \le C_\epsilon\ell^{-2+\epsilon}.\quad} \tag{6}
$$
Aquí $v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda)$ con $g$ de [56, (2)] y $v_2(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}$ con las constantes de [114, §1].

Para $k\to\infty$ entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ con $\nu<15/4$ fijo, se deduce
$$
        \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell-b_P k/\ell^{3/2}}
                    {\sqrt t\,k^{-1/6}}\ \Longrightarrow\
                                          {\rm TW}_{\rm GUE}.     \tag{7}
$$
Para el campo de [59, (1)] con $\ell=T/K\to\infty$, $K\to\infty$, $K\le\ell^\nu$ con el mismo rango, se puede tomar
$$
 \begin{split}
      \chi_2(z)&=K(\ell+2\sqrt\ell-v_2(\ell))(t-s)
                                    +(1+\ell^{-1/2})\tau_{\rm esp}(y-x),\\
      \tau_{\rm esp}&\sim 2\ell K^{2/3},\qquad
                       \sigma\sim\sqrt\ell K^{1/3}.
 \end{split}                                                       \tag{8}
$$
En concreto, con $\Phi(x,s)=(Ts+\tau_{\rm esp}x,\lfloor Ks\rfloor)$, se centra y normaliza el campo crudo como
$$
       \frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_2(z)}{\sigma}.
$$
En efecto, por (6) y [115, (2)] la diferencia de centros respecto de [59] dividida por la escala vertical está acotada, sobre todo compacto de $s<t$, por
$$
          C_\epsilon(K^{2/3}\ell^{-5/2+\epsilon}
                               +K^{1/3}\ell^{-3/2}).
$$
En una altura sólo entra el primer sumando con $k$ por $K$. Se escoge $\epsilon>0$ según la separación de $\nu$ respecto de $15/4$, y ambos términos tienden a cero. Aplicamos [59, (2)–(3)]. Se conserva en el acoplamiento la convergencia uniforme en probabilidad de los campos crudos al directed landscape en cada compacto, ambos redondeos de tiempo y simultáneamente todos los perfiles entre semilla y plano. Para las interpolaciones multilineales en mallas deterministas de paso tendiente a cero, con cero en vértices inadmisibles o no finitos, se obtiene convergencia en ley en la topología uniforme sobre compactos. Valen las selecciones medibles de perfiles que usan los relojes, en una altura o vértice por vértice.

Para $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$ esto cubre $0<a<15/19$. No se determina con (6) el valor o la existencia del coeficiente de orden $\ell^{-2}$ ni el resultado con (8) en $a=15/19$. Con el centro físico de [59] no hay esa restricción.

---

<a id="capitulo-138"></a>

## [138] Márgenes de altura para controlar errores menores que el término cuadrático

Extendemos cuatro entradas de [137] por encima de la altura $\ell^{3/2}$. En particular un déficit bruto de orden $H/\ell$ puede superar $\sqrt\ell$. Para los tests en bandas privadas se reoptimiza primero a ambos lados de la zona de las dos filas sin tocar las marcas que certifican las omisiones. El centro de calibración se determina en una altura mayor.

### 1. Cotas simultáneas y precio de los cortes

Fijemos $0<\zeta<1$. Conservamos las leyes de [127]–[128], $q_h=h/\ell$, $B_h=1+\sqrt{q_h}$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, las ventanas de grado fijo, $\lambda/\ell$ en compactos de $(0,\infty)$ y $K$ para pérdidas polilogarítmicas. Usamos los relojes de Poisson de tasa uno, lados en los tiempos, márgenes y convenciones de inviabilidad de esas notas. Afirmamos lo siguiente.

* [128, (1)] y [128, (3)] siguen siendo válidas con el tope de $H$ sustituido por $\ell^{2-\zeta}$, manteniendo los demás márgenes de altura. En [128, (3)] no hay cota inferior de potencia para $H$.
* [126, §4] vale para intervalos de tamaños a lo sumo $H_0\le\ell^{2-\zeta}$ si se satisfacen [126, (1)] y los requisitos de [126, §1].
* [134, (4)] vale con las demás condiciones de [134, §§1–2] cuando $H\le\ell^{2-\zeta}$ y $m\le\ell^{6/5}$.

Para empezar, en cualquier caja comparable y para cualquier intervalo $I$ de $h\le 10\ell^{2-\zeta}$ filas se tiene simultáneamente con fallo de potencia arbitraria
$$
                 |D_I-hv_2(\lambda)|\le C_\xi\ell^\xi B_h           \tag{1}
$$
para todo $\xi>0$. Se usa [10, (1)] con [06, (3)] a la pendiente de la caja. El término $q_h\ell^{-5/6}$ se absorbe en $B_h$. La prueba de [10, §1] sólo requiere (D) hasta el tamaño de $I$ ampliado, en su caso, hasta altura polilogarítmica. Esto incluye los intervalos de las caras de una raíz mucho mayor.

En [126, §4] como $20B=o(s_M)$ por las separaciones con $d$, los cortes pedidos en ambas fronteras tienen variación relativa de pendiente $\le K M^{-1/3}$ en las caras usadas, por [08, (2)]. El cambio de centro en (1) cuesta $\le K q_h M^{-1/3}\le K B_h$, por $|v_2'|\le C\ell^{-2}$ y $h\le M$, $h\le \ell^{2-\zeta}$. Se mantienen los cargos enteros de [126] y se pide (1) con pérdida menor que la que define el tope. El argumento cubre la cota inferior en la frontera posterior.

Para la prueba de [128, (1)] tomamos (H), (B) y (V) de [14] con $H_*\le 3\ell^{2-\zeta}$ y error $\ell^\xi B_h$ en (H). En efecto $q_h h^{-1/3}\le\sqrt{q_h}$, $q_h\ell^{-3/2}\le B_h$ y $B_h/s_h$ pierde una potencia uniformemente en $\ell\le h\le H_*$. En alturas $\le4\ell$ basta (1), y el módulo sale de la derivada de $v_2$. Así, para cualquier padre de altura $h\in[\ell^{1+c'},3\ell^{2-\zeta}]$ con $c'>0$ fijo y dos hijos de proporciones acotadas inferiormente, entre los cortes de la canónica de una raíz determinista, [14, (7)] da para el incremento no negativo al fijar la división
$$
              \mathbb E X_h\le C_\epsilon\ell^\epsilon q_h/s_h.     \tag{2}
$$
Esto permite las visitas de un intervalo con las intersecciones de [14, §5]. Se suma $B_l^2/s_l\le4q_l/s_l$ para $\ell\le l\le h$ en progresión geométrica, se toma $\xi$ suficientemente pequeño y se absorbe el extremo de escalas inferiores a $\ell$ en $C\ell^{-5/6}$.

Resta en [128, §1] la comparación de $D_U$ y $D^+$ en el intervalo ampliado $U^+$. Para $H\in[\ell^{1+c_2},\ell^{2-\zeta}]$ se tiene $q_H/s_H=H^{2/3}\ell^{-3/2}\le\ell^{-1/6}$. Por ello el déficit original del óptimo que sólo visita $U$ es $o(s_H)$ por (1). Tanto en el tramo $U$ de este óptimo como en el de la canónica la pendiente varía en relativo a lo sumo $K H^{-1/3}$, que cuesta $\le K B_H$ en el centro. Reoptimizar libremente el tramo exigido deja déficit $\le C_\xi\ell^\xi B_H$ y conserva la falta de encuentro en al menos uno de los dos márgenes de $H$ filas cuando $D_U<D^+$. En efecto la existencia de marcas comunes en ambos permitiría copiar entre ellas todo el tramo exigido en la canónica. Como $D_U\le D^+\le D^\pi(U)$, la diferencia está acotada por $C_\xi\ell^\xi B_H$ por (1). Aplicando [119, (2)] con test seguro en cada margen se obtiene $C_\epsilon\ell^\epsilon q_H/s_H$ en primera media, usando $B_H^2\le4q_H$. Junto con (2) para los dos cortes de $U^+$ resulta [128, (1)].

Para $\ell^{3/2}<H\le\ell^{2-\zeta}$, subdividimos $U$ en mitades equilibradas hasta longitudes entre $\ell^{3/2}/3$ y $\ell^{3/2}$. Cambiamos $D_U$ por $D^\pi(U)$, usamos los incrementos (2) y en cada hoja $P$ volvemos de $D^\pi(P)$ a $D_P$ para aplicar [128, (3)] original. En cada generación la suma de los $q_h$ es $q_H$, y $1/s_h\lesssim\ell^{-1}$ en las escalas del árbol. Sumando también los errores de las hojas queda [128, (3)] con el nuevo tope. Las excepciones se pagan como en [128] por momentos del total de marcas. Sólo se usan intervalos de filas deterministas dentro de la raíz.

Para [134] con $H>\ell^{3/2}$ se aplica la misma partición al intervalo $J$ de la derecha si su tamaño excede $\ell^{3/2}$. Basta entonces [134, (1)] en cada hoja con $r=\lfloor m/2\rfloor$ y el mismo test. En efecto $r\le\ell^{6/5}$ es menor que toda hoja, se mantienen el margen posterior del test y la separación de grado entre el tamaño de la madre y el de la hoja. Las duraciones entre los cortes de la misma canónica son aditivas, incluida la elección de lados. Para volver de la suma de los $D_P$ a $D_J$ se usa el árbol anterior, pagando en primera media $\le C_\epsilon\ell^\epsilon q_H\ell^{-1}$, absorbible en el término con $\ell^{-5/6}$. Si $|J|\le\ell^{3/2}$ basta el resultado original en $J$. El argumento de [134, §2] no requiere ninguna cota superior de tamaño adicional para $J$. Usa [08, (2)] para su duración y un ensayo sobre un solo nodo, válidos con los mismos márgenes. Queda la sustitución [134, (4)] en la nueva escala.

### 2. Dos omisiones en bandas protegidas

En [127, §1] se pueden usar tamaños $H\le\ell^{2-\zeta}$ para la cota con $W^U_{ij}$ en las dos desigualdades (1) de esa nota, con $S_-,S_+$ intervalos exteriores a $[i,j]$. No se extiende en esta afirmación el máximo sobre conjuntos previos arbitrarios.

Para verlo fijamos las bandas privadas de [127, §3] que rodean a $i,j$, con $n_0=\lceil\Lambda^{12}\rceil$. Se eligen determinísticamente antes de tomar los óptimos, con la banda común de $12n_0$ filas si $j-i\le4n_0$. Sean $a,b$ la primera y la última fila de su envolvente. Sea $\Gamma$ un óptimo con visitas en $S_-\cup S_+$ y en cualquiera de los cuatro subconjuntos de $\{i,j\}$. En la regularidad simultánea y para cada $\xi>0$ pequeño su déficit está acotado por
$$
       (|S_-|+|S_+|)\,v_2(\lambda)+C_\xi K\ell^\xi B_H.            \tag{3}
$$

En efecto se puede imponer cada uno de los dos intervalos entre los propios cortes de la canónica, y exigir **todas** las visitas de las bandas privadas. Para no usar intervalos superpuestos, se quitan antes de los dos intervalos las intersecciones con dichas bandas. Si alguno queda dividido en varios intervalos usamos cada parte por separado. Para los tramos de al menos $n_0$ filas vale (1) a los cortes canónicos con duración comparable y cambio de centro $\le K B_H$ por [08, (2)]. Los extremos de menor tamaño se cubren ensanchando el tramo vecino, o imponiendo un tramo de $n_0$ filas sobre la canónica. De forma precisa, partimos de los componentes de la unión de los dos intervalos y de las bandas. Se amplían a longitud mínima $n_0$ los que no la tienen y se unen los intervalos que se toquen. Quedan a lo sumo cuatro componentes disjuntos de largo $\le H+O(n_0)$, de longitud total $\le|S_-|+|S_+|+O(n_0)$. La imposición en estos componentes prueba (3).

El lado derecho de (3) es $o(s_M)$ por $H\le M$ y el cálculo de §1. En cualquier corte de $\Gamma$ con márgenes de proporción fija las pendientes relativas de las dos caras cambian en $\le K M^{-1/3}$ por [08, (2)]. Reoptimizamos libremente antes de $a$ y después de $b$, conservando el tramo cerrado en filas $[a,b]$ y sus cortes exteriores. Entre ambos tramos exteriores recuperamos al menos
$$
        (|S_-|+|S_+|-C n_0)v_2(\lambda)-C_\xi' K\ell^\xi B_H .
$$
En efecto se perdieron a lo sumo $C n_0$ visitas del cómputo de $S_-,S_+$ y los restos son intervalos. Se aplica (1) en las caras respectivas y $q_H M^{-1/3}\le B_H$. Por tanto la nueva cadena tiene déficit a lo sumo $b_*=\lceil\ell^{2\xi}B_H\rceil=o(\sqrt\lambda)$ con $\xi<\zeta/8$. La misma operación conserva **todo** el tramo de las bandas privadas, incluso las marcas de llegada y la falta de marcas en las filas omitidas.

Por [08, (2)] en esa nueva cadena son comparables las duraciones de las bandas y las de cualquier subbanda de altura $\ge c_0 n_0$, para $c_0>0$ fijo. En la cadena original se tienen así las mismas duraciones. La reparación local de [127, §2] entre los mismos cortes impone todas las visitas en cada banda con pérdida $\le K$ respecto de su libre local. Por optimalidad las restricciones originales tienen déficit local $\le K$ y añadir la sola visita de $i$ o de $j$ cuesta a lo sumo $K$. No se necesita esta optimalidad en las partes que fueron reoptimizadas.

Ante una diferencia mixta no nula se procede así en los dos óptimos elegidos por [117, §1]. Las nuevas cadenas siguen disjuntas en las filas estrictamente intermedias y conservan las omisiones. Para $j-i\ge\ell^\gamma$ se tiene la separación de [127, §2] a déficit $b_*$, por [08, §§2–3] en el tercio central. Las dos condiciones de [127, §3] se verifican con los presupuestos requeridos, el local polilogarítmico y el global acotado por $\sqrt\lambda$. Así la selección por listas, el cobro de la separación y el remuestreo se aplican sin cambios. Los eventos no dependen de $S_-,S_+$ y el incremento se acotó por $K$. Esto demuestra las dos cotas afirmadas eligiendo $\xi$ arbitrariamente pequeño.

### 3. Calibrar por encima de la altura cúbica

En la ley y con la notación de [135, §1], la estimación
$$
 \left|v(\lambda)-\kappa_D p(\lambda)-\Delta_M(U)/R\right|
           \le C_\epsilon\ell^\epsilon/(\ell s_R),\qquad
           D=\sqrt\lambda,\qquad p(\lambda)=(1+D)^{-2}             \tag{4}
$$
vale para cualesquiera $0<\alpha<\tau<1$ fijos con
$$
        R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},
                              \qquad M\asymp\ell^{1+\tau}.
$$
La misma estimación, al sustituir $\kappa_D p$ por $v_2$, sólo se sigue de [03, (13)] hasta $\alpha=1/2$.

Se escoge $\zeta>0$ con $\alpha<1-\zeta$. En [135, §§2–3] las hojas de altura $r$ quedan con exponente $1+\delta<3/2$, y en los demás niveles se toman (1) para retirar topes y (2) para la primera media a extremos fijos de los incrementos. En ambos se conservan todos los márgenes en la raíz arbitrariamente alta. El argumento de [135] para los cambios de radio usa [20, §3], válido para los radios $\ge\ell$ de todo el árbol. Las reglas, sus topes y la verificación de [12, (G)] se mantienen con los mismos precios. En particular se mantiene [135, (4)]. Por §1 y [20, (6)] podemos usar las dos primeras comparaciones de [135, §4] hasta el nuevo $R$.

En la raíz auxiliar de $M_0=\lceil\ell^{120}\rceil$ cambiamos el padre de calibración de [123, §4] por uno de tamaño $R_4=2^{\lfloor4\log_2\ell\rfloor}$. Usamos [22, (8)] con [115, (1)] para $Y=9/2$, referencia $\lambda$ y tamaño mínimo de padre $2R$. Las visitas son completas en cada incremento y se usa el centro auxiliar de [115, (1)] para conservar (A). Como $R$ y $R_4$ son diádicos se tiene el mismo costo de telescopado por fila,
$$
   C_\epsilon\ell^\epsilon
       \sum_{h=2R,4R,\dots,R_4}1/(\ell s_h)
                \le C_\epsilon'\ell^\epsilon/(\ell s_R).
$$
Entre los cortes canónicos de $R_4$ la pendiente relativa cambia en $\le K R_4^{-1/3}$. Se integra [115, (2)] para la variación de $v$ como en [123, §4]. La distancia de la media por fila del padre a $v(\lambda)$ cuesta, por [115, (6)] y los momentos polinómicos,
$$
   C_\epsilon\ell^\epsilon\big(B_{R_4}/R_4+
                        \ell^{-1}R_4^{-1/3}\big)
                   \le C_\epsilon'\ell^\epsilon\ell^{-7/3}.
$$
Este error sí es absorbible en (4), pues $s_R\le\ell^{7/6}$. Las hojas de altura $R$ usan las mismas medias de la raíz auxiliar y la misma comparación contra $\Delta_M(U)$ que en [135, §4]. Así se concluye (4).

---

<a id="capitulo-139"></a>

## [139] Momentos del peso cuando hay pocos nodos activos

En [136], si el grupo de la izquierda tiene pocas filas y está cerca del corte, la mayoría de los desplazamientos son nulos. La prueba de momentos de [125] puede contar sus índices después de la cancelación. Esto evita una pérdida en la escala de $\ell^{3/4}$ filas.

### 1. Resultado

Trabajamos con [136, §§1 y 3], en particular $H\le\ell$, $A_0=B_0=\varnothing$, cargos cero y $b=B=\lceil\ell^\xi\rceil$. Pedimos además $H/M\le\ell^{-c}$ con $c>0$ fijo y que
$$
                      m\le f-i\le C_0 H\qquad(i\in A)
$$
con $C_0$ fijo. Sea $S_u=\sum_{j=1}^u W_j$ para el cambio de la cara izquierda, $g_j=[C(x_j)-C_A(x_j)]_b$, $C=C_f$ y la malla de [126, §2]. Escribimos $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, y $K$ para potencias de logaritmo, en la ley de [119, §1]. Si $m> C_0H$ el grupo es vacío y no se requieren estimaciones. Para todo $\epsilon>0$, salvo fallo de potencia arbitraria,
$$
       \max_{u\le N}|S_u|
          \le C_\epsilon\ell^\epsilon
                \frac{b s_M}{d^2}\sqrt{q_H+w_H/w_M}.               \tag{1}
$$
En consecuencia, en [136, (1)] y en su versión con [136, (2)], se puede multiplicar **cada factor** $b s_M/d^2$ del lado derecho por
$$
                         \sqrt{q_H+w_H/w_M}.                       \tag{2}
$$
No se requiere una hipótesis de independencia de los déficits en la malla.

### 2. Número de desplazamientos no nulos

En el corredor de los nodos $|x_j-f\lambda|\le K w_M$ tenemos $x_j/f=\lambda(1+O(K M^{-1/3}))$ pues $f$ posee márgenes de proporción fija. Si $g_j\ne0$ la canónica inferior hasta $x_j$ omite alguna fila de $A$. Para localizarla agrupamos las filas por $h=2^a m$, $a\ge0$ entero, con $h\le C_0 H$, $h\le f-i<2h$. Se usa la banda $P_h$ entre las fronteras $f-3h$ y $f-\lfloor h/2\rfloor$, con todos los índices de ese grupo interiores a distancia $\gtrsim h$ de los dos bordes. Todo cabe para $\ell$ grande.

Dividimos el corredor en celdas deterministas de longitud $w_h$ con centros $x$. Para una de esas celdas las entradas y salidas de las canónicas de sus nodos en $P_h$, salvo excepción de potencia arbitraria simultánea, están en los intervalos
$$
        x-3h\lambda+[-K_1 w_h,K_1 w_h],\qquad
        x-\lfloor h/2\rfloor\lambda+[-K_1 w_h,K_1 w_h].            \tag{3}
$$
En efecto se aplica [08, (2)] en los sufijos de la cara y se usa $\ell h M^{-1/3}\le C w_h$. Por herencia entre ambos cortes se obtiene la canónica libre de la banda.

Expliquemos cómo efectuar el ensayo de omisión en (3) con datos disjuntos para centros suficientemente separados. En la fila $l$ de la banda retenemos sólo los relojes en
$$
        [x-(f-l)\lambda-K_2 w_h,\ x-(f-l)\lambda+K_2 w_h] .       \tag{4}
$$
Aquí $K_2$ es un polilogaritmo determinista que se fija después de $K_1$. Todas las cadenas libres óptimas de $P_h$ entre extremos cualesquiera de (3) sólo usan esas marcas, en la regularidad simultánea de [08, (2)]. En efecto la duración de la banda en (3) le da una pendiente que difiere de $\lambda$ en relativo $\le K h^{-1/3}$. Para cada frontera interior se aplica la cota de duración en el más largo de los dos tramos hasta los extremos de la banda. Abarca al menos media banda. Los dos tiempos extremos del tránsito en una fila quedan entonces en (4) aumentando $K_2$, pues $\lambda\lesssim w_h$. Esto incluye las convenciones laterales. Al borrar el resto de las marcas la colección de cadenas óptimas en marcas es idéntica. La regla de últimos cruces en tiempo físico también lo es, ya que se pueden conservar todos los cortes óptimos de esas cadenas y no aparecen nuevos.

Sea $E_x$ la existencia, en los datos de (4), de una canónica libre entre extremos de (3) con una omisión en el grupo. El ensayo se lee sólo en (4), con ambas listas de extremos sin fijar. Bajo la ley marginal de estos datos,
$$
                  \Pr(E_x)\le K q_h+O_{A_*}(\ell^{-A_*})           \tag{5}
$$
para cualquier potencia de excepción prefijada, ajustando $K_2$. Se completa (4) por relojes independientes y se usa la coincidencia recién probada. Para las bandas completas, basta subdividir cada uno de los intervalos de (3) en $K$ celdas de anchura $w_h$ y aplicar [08, (6)] al intervalo interior del grupo. Es importante que el costo de coincidencia se aplique en la ley incondicional, antes de contar éxitos en celdas distintas. Todos los sucesos se pueden decidir con palabras finitas y los lados en los extremos.

Los ensayos $E_x$ son independientes en cada clase de índices de celda módulo $\lceil 3K_2+4\rceil$, pues en cada fila las ventanas temporales son disjuntas. El corredor contiene $\le K w_M/w_h$ celdas. Por el momento exponencial de la suma de indicadores independientes, para un grupo de filas de escala $h$ el número de celdas con éxito es simultáneamente
$$
                     \le K\big(1+q_h w_M/w_h\big)                 \tag{6}
$$
salvo fallo de potencia arbitraria. En efecto para media total $v$ en una clase la probabilidad de superar $2v+t$ es $\le e^{-t}$ y se toma $t$ múltiplo suficientemente grande de $\log(2+\ell)$.

Cada celda contiene a lo sumo $1+w_h/d^2\le C w_h/d^2$ nodos por $d\le s_m\ell^{-\eta}$ y $h\ge m$. Todo nodo de desplazamiento no nulo fuerza uno de los ensayos, salvo la excepción común. Por (6), sumando las escalas,
$$
          N_{\rm act}:=\#\{j:g_j\ne0\}
               \le K\frac{w_H+q_H w_M}{d^2}                       \tag{7}
$$
con fallo de potencia arbitraria. El máximo determinista de $N_{\rm act}$ es polinómico. Para cada momento fijo se obtiene la correspondiente cota de momento a partir de (7), porque $(w_H+q_H w_M)/d^2$ está acotado por abajo por una constante positiva.

### 3. Potencias pares

Fijamos un entero $p\ge1$ y un segmento determinista de índices. Desarrollamos la potencia $2p$ de la suma de pesos de una paridad. **Antes** de usar (7), el argumento de [125, §3] elimina con error menor que cualquier potencia total los productos que contienen algún índice de multiplicidad uno. En efecto se usa el tubo del nodo de esa aparición, donde los demás pesos de la misma paridad son constantes al variar el reparto, y se aplica la identidad de media de un peso. No se fija en esa identidad la cuenta de (7).

Cada producto restante implica a lo sumo $p$ índices distintos. Como $W_j=0$ para $g_j=0$, en cada realización hay a lo sumo $C_p N_{\rm act}^p$ de estos productos con valor no nulo. Su módulo está acotado por $(K b/d)^{2p}$ por [125, (4)]. Así, sumando las dos paridades,
$$
             \mathbb E |S_u|^{2p}
                 \le K_p (b/d)^{2p}
                          \left(\frac{w_H+q_H w_M}{d^2}\right)^p .
$$
Por Markov con $p$ suficientemente grande y unión en los índices se concluye (1).

En [126, §3] y [136, §3] se utiliza el máximo de las sumas de pesos para reemplazar las lecturas desplazadas por la original, y se trunca la suma final al aplicar el test de los relojes de la izquierda. En ambos pasos basta ahora el tope de (1). También sirve en el producto de [134, §3] contra el residuo corregido por la duración, sin cambiar la estimación por separado de esa duración. Los errores por las excepciones siguen admitiendo cualquier potencia por los momentos polinómicos. Se obtiene así (2).

---

<a id="capitulo-140"></a>

## [140] Reducción del residuo de la forma a intervalos cortos

Se puede pasar la barrera de la potencia dos en la contribución de todas las escalas grandes. Para ello se combinan [138], [139] y el balance de [137], cobrando en la esquina sólo los pares que efectivamente cruzan su frontera.

### 1. Enunciado

Sea $0<\rho\le 1/20$ fijo. Fijamos
$$
   \delta=\rho/5,\qquad \Gamma=1/6+\delta,\qquad
   \theta=\delta,\qquad \alpha=3\Gamma,\qquad \tau=3\Gamma+\theta .
$$
En [138, (4)] tomemos los tamaños
$$
 M=\lceil\ell^{1+\tau}\rceil,\qquad R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},
                   \qquad H_0=2^{\lfloor\rho\log_2\ell\rfloor}.
$$
Usamos una caja de $M$ filas de Poisson independientes de tasa uno y duración $M\lambda$, con $\lambda/\ell$ en un compacto de $(0,\infty)$. Sea $U$ un intervalo determinista de $R$ filas con márgenes $\ge M/5$. Sea $\mathcal Q$ la partición de $U$ en subintervalos consecutivos de $H_0$ filas. Todas las visitas se exigen en la **caja entera**. Escribimos $D_I$ para el costo de exigir $I$ en ella y $c_i=D_{\{i\}}$, con la convención de cero en inviabilidad de la raíz. Ponemos $\Delta_M(I)=\mathbb E D_I-\sum_{i\in I}\mathbb E c_i$.

Con las constantes de [138, (4)] se tiene uniformemente, para todo $\epsilon>0$,
$$
    \left|v(\lambda)-\kappa_D p(\lambda)
                    -\frac1R\sum_{Q\in\mathcal Q}\Delta_M(Q)\right|
                          \le C_{\epsilon,\rho}\ell^{-2-\delta+\epsilon}.
                                                                    \tag{1}
$$
No sustituimos $\kappa_D p$ por $v_2$ a este orden.

### 2. Divisiones con hijos de al menos $H_0$ filas

En cada padre $P$ del árbol diádico desde $U$ hasta las hojas de $\mathcal Q$ denotemos por $A,B$ las dos mitades y $H=|P|>H_0$. Se conserva la notación de [137, §§1–2] con los exponentes
$$
        x=\log_\ell H-1,\qquad p=\tfrac12\max(x,0),
                   \qquad u=\min(x,0).
$$
Como allí, $p$ sin argumento sólo denota un exponente. Buscamos
$$
         |\mathbb E\delta(A,B\mid\varnothing)|
                             \le C_\epsilon\ell^\epsilon
                                   q_H\ell^{-5/6-\Gamma}.          \tag{2}
$$
En $\delta(A,B\mid\varnothing)$ usamos la letra de [117] para la diferencia mixta, distinta de la constante $\delta=\rho/5$.

Apliquemos [129, (3)] con esquina de ancho $l$. Para cualquier distancia $h=j-i$ hay a lo sumo $h$ parejas de la esquina, pues $i,j$ deben estar a distintos lados de la frontera. En [138, §2] podemos usar $\zeta=1/3$ pues $1+\alpha\le1.53$. Las exigencias previas de la esquina son dos intervalos exteriores. Hasta $h\le\ell^\delta$ usamos la primera cota de [127, (1)] extendida allí, y desde esa escala usamos la segunda con $\gamma=\delta$. El precio en media absoluta queda en
$$
          C_\epsilon\ell^\epsilon
                    \left(\ell^{-2+2\delta}
                           +\ell^p l^{5/3}\ell^{-5/2}\right) .      \tag{3}
$$
En la segunda parte también se puede usar la cuenta de [129]. Como $H>H_0$ y $3\delta<\rho$, se tiene $\ell^{-2+2\delta}\le H\ell^{-2-\delta}=q_H\ell^{-5/6-\Gamma}$ para $\ell$ grande. La primera parte queda así absorbida, lo que no ocurriría con la cota de $H$ parejas a toda distancia.

Para $x\le-3\Gamma/2$ usamos $l=H/2$ y en el resto
$$
       y=\tfrac35(x-p-\Gamma),\qquad
       l=\lfloor\ell^{1+y}/16\rfloor,\qquad
       m=\lfloor l/4\rfloor.
$$
El cálculo de [137, §1] para el segundo término de (3) no usa $\Gamma<1/6$. El exponente después de normalizar por $q_H\ell^{-5/6}$ es $2x/3\le-\Gamma$ en el primer caso y $p+5y/3-x=-\Gamma$ en el segundo. Sólo en este segundo caso quedan las tres diferencias mixtas con grupos separados.

### 3. El término crítico en los pares separados

Para los tres grupos de [129, (3)] se usa [137, (4)] sin cambiar $a_d$ ni $d=s_m\ell^{-a_d}$. En efecto $-3\Gamma/2<y\le3\Gamma/10$, $\theta\le a_d\le3\Gamma/10+\theta$, y
$$
        d\gtrsim \ell^{5/6-4\Gamma/5-\theta}
                         \ge\ell^{2/3}.
$$
Los topes de [126] cumplen $B\lesssim\ell^{2p+\xi}$ con $2p\le3\Gamma\le0.53$ y $\xi$ arbitrariamente pequeño. Para $x\le0$ se usan los de [136]. Así $d$ supera tanto $B$ como $\sqrt\lambda$ con margen de potencia y $d/s_m\le\ell^{-\theta}$. Se tiene $H/M\le\ell^{-\theta}$ y $\ell^{7/10}\le m\le\ell^{6/5}$ para $\ell$ grande. Por [138, §1] la estimación [137, (5)] se mantiene en todo este rango. En ella el sumando $\ell^{-5/6}$ de [134, (4)] se absorbió en $m^{-2/3}$.

Para $x\le0$ todo el grupo izquierdo queda a distancia entre $m$ y $H$ de la frontera de la malla, y
$$
            w_H/w_M\lesssim\ell^{2(x-\tau)/3}
                         \le\ell^x=q_H
$$
pues $x\ge-3\Gamma/2>-2\tau$. Por [139] el primer término de [137, (5)] gana $\ell^{u/2}$, uniformemente en los dos casos de signo de $x$ (para $x>0$ este factor es uno). Dejamos sin usar la mejora en el tercer término.

Por consiguiente sólo hay que cambiar $E_1$ por $E_1+u/2$ en [137, §2]. La primera línea de la cuenta de máximos pasa a ser
$$
 \begin{split}
 E_1+u/2+\Gamma
   &=\tfrac{19}{10}p+u-\tfrac9{10}x
                  +\tfrac{17}5\Gamma-\tfrac23+\tfrac73\theta\\
   &\le\tfrac{71}{20}\Gamma-\tfrac23+\tfrac73\theta<0.
 \end{split}
$$

En efecto la parte que depende de $x$ es $x/10$ en $x\le0$ y $x/20$ en $x\ge0$. Las otras tres cantidades relativas al objetivo están acotadas por
$$
  -4\theta,\qquad \tfrac{73}{20}\Gamma-\tfrac56+\tfrac73\theta,
                  \qquad \tfrac75\Gamma-\tfrac13
$$
respectivamente. Todas son negativas. Para las tres comparaciones que aumentan con $\Gamma,\theta$ basta evaluar en $\Gamma=53/300$, $\theta=1/100$. Se eligen las pérdidas después de fijar $\rho$ y se obtiene (2).

En cada generación se suma $q_H$ a $q_R$ y el número de generaciones es logarítmico. La identidad $D_{A\cup B}=D_A+D_B-\delta(A,B\mid\varnothing)$ sigue siendo válida con los ceros convencionales en inviabilidad. Sumando hasta las hojas y absorbiendo el logaritmo se obtiene
$$
     \frac1R\left|\Delta_M(U)-\sum_{Q\in\mathcal Q}\Delta_M(Q)\right|
                 \le C_\epsilon\ell^{-11/6-\Gamma+\epsilon}.
$$
Como $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}=\ell^{-2-\delta}$ se concluye por [138, (4)]. El tamaño de la caja en (1) sigue siendo $M$. En particular no se puede reemplazar una hoja por una caja aislada de $H_0$ filas con duración $H_0\lambda$.

---

<a id="capitulo-141"></a>

## [141] Interacción de filas no consecutivas y tiempos de salto de las consecutivas

Una diferencia mixta no nula da dos cadenas de óptimos que se pueden comparar en una fila durante un intervalo posterior a un salto. Se reserva ese intervalo al cobrar las pruebas de gradientes. Si las dos filas no son consecutivas se transportan dos gradientes adicionales por lado para tiempos de llegada cercanos.

### 1. Resultado

Sea $M\in[\ell^{1+c},\ell^P]$, $c>0$ fijo. Usamos la ley de Poisson independiente de tasa uno en la caja de $M$ filas con tiempo $M\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$. Sea $Q$ un intervalo determinista de a lo sumo $\ell$ filas con márgenes de proporción fija en la caja. Sean $i<j$ filas de $Q$ y $S\subseteq Q\setminus\{i,j\}$ un conjunto **determinista**. Denotemos por $\delta(i,j\mid S)$ la diferencia mixta de [117, (1)], cero en inviabilidad de la caja. Se tiene uniformemente para todo $\epsilon>0$
$$
           \mathbb E|\delta(i,j\mid S)|\le
                            C_\epsilon\ell^{-5/2+\epsilon}
                       \qquad\text{si }j-i\ge2.                    \tag{1}
$$
Para $j=i+1$ la cota de [127, (1)] es $C_\epsilon\ell^{-2+\epsilon}$. Damos además una cota de cola para los tiempos de llegada en esta pareja.

Cuando $\delta\ne0$ tomamos los dos problemas del lado de mayor suma en [117, (1)]. Para $\delta>0$ elegimos óptimos de $S$ y $S\cup\{i,j\}$ y el primero omite las dos filas. Para $\delta<0$ elegimos óptimos de $S\cup\{j\}$ y $S\cup\{i\}$, que omiten respectivamente $i,j$. En las filas estrictamente intermedias las dos cadenas son disjuntas en marcas. Todo esto vale para elecciones cualesquiera por [117, §1].

En la cadena indicada para cada omisión marcamos el primer punto en fila estrictamente posterior a la omitida. Es la llegada del salto que la cruza. Para $j=i+1$ y $1\le L_0\le\lambda$, sea $E(L_0)$ la existencia de estas elecciones con $\delta\ne0$ y llegadas distintas a distancia temporal $\ge L_0$. Admitimos en $E$ la falta de una de las llegadas. Se tiene
$$
    \mathbb E\{|\delta(i,i+1\mid S)|\mathbf1_{E(L_0)}\}
                            \le C_\epsilon\ell^{-2+\epsilon}L_0^{-1/2}.
                                                                    \tag{2}
$$
Se distinguen (1)–(2) de una cota para un máximo sobre $S$. En el paso de anticoncentración se mantendrá fija la lista de exigencias.

### 2. Localizar las llegadas

Ponemos $\Lambda=\log(2+M^2\lambda)$, $n=\lceil\Lambda^{12}\rceil$, $D=\sqrt\lambda$ y $K$ para polilogaritmos de $\ell$ con exponentes fijos que pueden cambiar. Las equivalencias de las distintas elecciones de logaritmo se admiten eligiendo esta misma $\Lambda$ en las bandas de [01]. Se pueden ajustar las constantes de toda la regularidad simultánea para que falle con probabilidad $O_A(\ell^{-A})$ para cualquier $A$. Las excepciones se integran con el segundo momento del total de marcas. En el acierto se cumplen las condiciones siguientes.

* Los cuatro óptimos tienen déficit respecto del libre $\le D$ por [10, (1)] y [06, (3)] aplicados a todas las visitas de $Q$. Una sola visita suplementaria cuesta $\le K$ por [127, §2], incluidas las visitas previas arbitrarias. Así la diferencia entre los dos pesos elegidos es $\le K$ y $|\delta|\le K$. La restricción de cada óptimo a una banda de $O(n)$ filas entre sus cortes con duración comparable a $n\lambda$ tiene déficit local $\le K$ por la misma reparación.
* Para $j-i\le4n$ se usa la banda común de $12n$ filas de [01, §2], con márgenes $\ge3n$ para las filas marcadas. Para $j-i>4n$ se usan las dos bandas de $2n+1$ filas centradas en las respectivas filas. Por [08, (2)] todos los tránsitos de las cadenas elegidas en bandas de alturas comparables a $n$ tienen duración comparable a la altura por $\lambda$, incluso en subbandas de altura $\lfloor n/10\rfloor$. La primera y última marca alrededor de cada omisión existen y el salto tiene largo $<n/4$. En efecto, un segmento de $\lfloor n/10\rfloor$ filas sin marca recogida puede atravesarse en tiempo cero sin perder la cadena. Se contradice así la duración. En particular las llegadas quedan en las respectivas bandas, a distancia $\ge c_1n\lambda$ en tiempo de los cortes de entrada y salida de su testigo, para algún $c_1>0$ fijo.
* Las listas de [01, §2] leídas en el exterior de la unión de las bandas cubren las entradas a la primera y salidas de la última de todas estas testigos. Por la duración, para cada par de celdas de las listas, las dos llegadas están en sendas ventanas deterministas dado el exterior de longitud $\le K\lambda$. Para la banda común se toman dos celdas de la lista de entrada, una por testigo, con repetición. El número de pares ordenados se paga con el segundo momento de la lista. En $a\le\lambda$ se integra el tiempo anterior en su ventana y luego la diferencia de tiempos. En $a>\lambda$ se usa el área del producto. No hace falta que las dos ventanas sean vecinas. Para dos bandas usamos la entrada en la primera y la salida de la segunda, aunque las testigos sean distintas. Los números de celdas de las listas tienen momentos de todo orden acotados por polilogaritmos.

Pagada la excepción, fijamos el exterior y un par de celdas. En el interior de las bandas aplicamos Mecke a la marca de llegada si coincide para las dos omisiones y Mecke doble a las dos si son distintas. Las posibles etiquetas de las llegadas están en las bandas y sumarlas cuesta un polilogaritmo. En las pruebas de gradientes se retiran las marcas señaladas aumentando en dos las tolerancias. Para la comparación de los pesos se conservan ambas en los datos, a tiempos ahora fijos. Todas las regularidades usadas para deducir las condiciones necesarias se retiran antes de estimar su probabilidad. La única información aleatoria requerida del exterior en esta cuenta es la posición de las ventanas y su número. Las cotas condicionales que siguen son uniformes incluso en los demás relojes exteriores.

### 3. Banda común y gradientes transportados

En un salto de la fila $l$ a la fila $r$ al tiempo $t$, ambos perfiles libres de la banda leídos hasta ese tiempo y desde él satisfacen
$$
              A_r(t-)-A_l(t-)\le K,\qquad
                   C_l(t)-C_r(t)\le K .
$$
Son las condiciones de [01, §2] por sustitución en la banda con el déficit local, antes de retirar las marcas, incluyendo la unidad de la llegada en el segundo test. En cada orientación esto acota por $K$ cada gradiente de las aristas de filas $(a-1,a)$ con $l<a\le r$. Se admite reiniciar todos los gradientes a cero en tiempos más cercanos a la llegada en el sentido de lectura, por monotonía. Recordemos [D, (Par1)] de [01, §2]. En un intervalo de tiempo determinista de longitud $V\ge256N$ sobre $N$ filas se tiene, para un conjunto de índices distintos,
$$
  \Pr\big\{y_a\le b_a\ \text{para cada índice}\big\}
      \le\prod_a\min\{1,16(1+b_a)\sqrt{N/V}\}+C e^{-cN}.          \tag{3}
$$
Aquí los $y_a$ son los gradientes al final, con inicio a cero, en la orientación directa o inversa. El argumento de comparación estacionaria admite umbrales diferentes. Usamos $N$ comparable a $n$, de modo que el último sumando se absorbe en excepciones de potencia arbitraria. En particular el costo de dos gradientes de cota $K$ es $\le K'/(1+V)$ para cualquier longitud polinómica $V$, usando uno para los tamaños menores que $256 N$.

Si las dos omisiones tienen una única llegada y $j-i\ge2$, el salto tiene longitud al menos cuatro. En lecturas de duración $\lambda$ antes y después de la llegada se exigen cuatro gradientes en cada una. Por (3) e independencia, incluida la integral sobre el tiempo de la marca, el precio es $\le K\lambda\lambda^{-4}$. Esto basta para (1). Una llegada común no forma parte del evento de (2).

Sean ahora $u<v$ las llegadas distintas, $a=v-u$, $a_*=\min(a,\lambda)$. Para cada omisión de $i$ o $j$ usamos las dos aristas inmediatamente adyacentes a la fila omitida. La unión de los dos pares tiene tamaño $2+k$, con $k=2$ si $j-i\ge2$ y $k=1$ si $j-i=1$.

Si $a\le\lambda$, reiniciamos la lectura directa de ambas testigos en $u-\lambda$ y la inversa en $v+\lambda$. Los extremos elegidos están permitidos por los márgenes temporales de §2. Los gradientes directos en $u$ del primer par cuestan umbral $K$, los del otro par no incluidos en el primero cuestan allí umbral $K\sqrt{1+a}$. En efecto en cada nivel el incremento de altura entre $u$ y $v$ es $a+O(K\sqrt{1+a})$. La cota inferior usa sólo la propia fila y la superior añade al valor inicial el libre de $O(n)$ filas en esa duración, por monotonía de los valores iniciales en las filas. Las cotas simultáneas de Poisson por fila y suma de los errores en las particiones dan la estimación, con el mismo orden si se borran las marcas. Se restan niveles contiguos. En la lectura inversa en $v$ se intercambian los papeles. Si $a>\lambda$ sólo se exige el par de $u$ a la izquierda y el de $v$ a la derecha con los mismos reinicios. Por (3) el precio conjunto en $[u-\lambda,u)$ y $(v,v+\lambda]$ es
$$
            \le K\lambda^{-2}
                 \min\left(1,\frac{1+a}{\lambda}\right)^k.        \tag{4}
$$
En estas condiciones necesarias los gradientes transportados se ensayan sólo en los exteriores.

Se añaden los dos gradientes inversos de $u$ con reinicio en $u+a_*/8$, y los dos directos de $v$ con reinicio en $v-a_*/8$. Tienen umbrales $K$ y costo conjunto $\le K/(1+a_*)^2$ en dos intervalos disjuntos, distintos de los de (4). Así se ha dejado sin consultar toda la ventana
$$
                         I=(u+a_*/4,u+a_*/2).                     \tag{5}
$$

### 4. Un intervalo libre para comparar los máximos

Marcamos la cadena $\gamma$ de la primera llegada y llamamos $\gamma'$ a la otra cadena elegida. Si ambas omisiones están asignadas a $\gamma$, ésta es el óptimo de $S$ del caso positivo. Situamos $\gamma$ en la fila de la última marca recogida hasta cada tiempo, cambiando de fila en las llegadas. Entre dos marcas sucesivas no puede haber ninguna marca no recogida de la fila activa, pues se podría añadir sin violar ninguna exigencia.

Durante el intervalo (5) la fila de $\gamma$ permanece en la banda de su primera llegada. Esto se deduce de los márgenes de tiempo de §2 usando esos mismos cortes. Si $\delta>0$ está en filas estrictamente intermedias entre $i$ y $j$, pues ya pasó de $i$ y aún no tomó su primera marca posterior a $j$. Por disjunción en las filas intermedias, $\gamma'$ no recoge ninguna marca que $\gamma$ recoja allí. Si $\delta<0$ y la primera llegada cruza $i$, hasta $v$ la segunda cadena sólo usa filas menores que $j$ y la primera sólo filas mayores que $i$ desde $u$. Las filas en las que podrían compartir marcas son otra vez estrictamente intermedias. Si la primera llegada cruza $j$, las etiquetas están incluso separadas por el orden inverso. Por tanto en todos los casos ninguna de las marcas recogidas por $\gamma$ en (5) está en $\gamma'$.

Dividimos (5) en $4N$ subintervalos iguales, $N$ la altura de la banda de la primera llegada. Como las etiquetas de $\gamma$ son no decrecientes, hay un subintervalo abierto durante el cual permanece en una sola fila de la banda. Para alguno de los $\le4N^2$ pares de subintervalo $I'$ y fila $e$, la cadena $\gamma$ recoge todos los puntos de $\{e\}\times I'$ y $\gamma'$ ninguno. No hay marcas de Mecke en esa región. No se exige a la segunda cadena permanecer en una fila fija.

Para un par fijo y una de las asignaciones de problemas de §1, condicionamos en todos los datos salvo los puntos del rectángulo $\{e\}\times I'$ de área $t'$. Los ensayos de gradientes se han dejado enteros en esos datos. El máximo con requisitos de $\gamma$ y permanencia en $e$ en $I'$ vale, si la cuenta $Z$ es positiva,
$$
                                P_0+Z
$$
con $P_0$ fijo. En efecto se elige un prefijo hasta el principio del intervalo y un sufijo desde el final, en filas respectivamente $\le e$ y $\ge e$, cumpliendo entre ambos todos los requisitos salvo, eventualmente, $e$. El tránsito en $e$ satisface este último si se exige. El máximo para las exigencias de $\gamma'$ evitando todas las marcas del rectángulo vale $P'_0$ fijo. En el evento estudiado ambos máximos restringidos alcanzan los valores de los dos óptimos de la raíz. Si alguno de los problemas restringidos es inviable se omite el caso. Como los dos pesos distan a lo sumo $K$, la cuenta $Z$ ha de pertenecer a un conjunto de tamaño $\le2K+4$ determinado por los datos fijados, agregando el valor cero. La estimación por un átomo de Poisson y la unión sobre los pares y asignaciones dan el factor condicional
$$
                     K/\sqrt{1+a_*}                              \tag{6}
$$
pues $t'=a_* /(16 N)$. Se puede usar un mismo $K$ determinista para las tolerancias por la regularidad inicial. El condicionamiento se hace tras Mecke, con las dos marcas indicadas fijas y con los requisitos $S$ deterministas. No se ha condicionado a que los óptimos reales se comporten de este modo al variar la cuenta.

Para la banda común se integran (4), los dos ensayos interiores y (6). En $a\le\lambda$, aparte de la suma polilogarítmica de etiquetas, orientaciones y celdas, la cota es
$$
       K\lambda^{-1-k}
        \int_{a_0}^{\lambda}(1+a)^{k-5/2}\,da,
        \quad a_0=0\text{ si } k=2,\quad a_0=L_0\text{ si } k=1.
$$

En efecto la primera llegada se integra sobre longitud $\le K\lambda$. Para $k=2$ resulta $K\lambda^{-5/2}$ y para $k=1$ sale $K\lambda^{-2}L_0^{-1/2}$. Para $a>\lambda$ el área de integración está acotada por $K\lambda^2$, y el producto es $\le K\lambda^{-4-1/2}$. Esto concluye la estimación en banda común.

### 5. Bandas distintas

Ahora $j-i>4n$ y sólo hace falta (1). Una llegada única no puede pertenecer a ambas bandas. Por los márgenes de tiempo y la monotonía de reinicio se usan en cada llegada los dos pares de gradientes a ambos lados con duración $\lambda/8$. Cada pareja de filas y ventanas fijadas da precio conjunto $\le K\lambda^{-4}$ por (3). La independencia subsiste cualquiera que sea el orden de los tiempos, pues los ensayos de las dos llegadas están en bandas de filas disjuntas.

Para el intervalo de comparación se usa $I=(u+\lambda/4,u+\lambda/2)$, donde $u$ es la primera llegada. Si $v-u\ge\lambda$ la demostración de §4 vale sin cambio. Si $v-u<\lambda$, las cadenas de las dos llegadas son distintas. En efecto en todo el intervalo de comparación la cadena con llegada en $u$ está en su primera banda y la de la segunda llegada está en la otra, por los márgenes de duración de §2 en ambas direcciones. Para la lectura por última marca se pueden usar los cortes que cambian de etiqueta justo en cada llegada, completando las filas no visitadas con tránsito de duración cero. Luego la segunda cadena evita los puntos del rectángulo de la primera también en este caso. El ensayo de gradientes de la segunda banda puede leer tiempos de $I$, pero nunca esa fila. La cuenta de Poisson de §4 da por tanto $K/\sqrt\lambda$. El área de integración $\le K\lambda^2$ concluye otra vez el precio $K\lambda^{-5/2}$.

En todos los casos se vuelve a la ley original para sumar los pares de celdas de las listas usando sus momentos. Fuera de la excepción inicial $|\delta|\le K$. Absorbiendo los logaritmos en las pérdidas se obtienen (1) y (2).

---

<a id="capitulo-142"></a>

## [142] Reducción a las interacciones de dos filas vecinas sin otras visitas

Combinamos [140] con [141]. Al añadir una fila, desarrollamos primero la diferencia con la última de las anteriores. Así el término de dos vecinas se evalúa en la caja libre de todas las demás exigencias.

### 1. Identidad local y estimación bilateral

Sea $Q=[a,b]$ un intervalo de $h\le\ell$ filas enteras en la ley de [141, §1], con la misma convención de cero en inviabilidad. Para $a\le i<b$ pongamos
$$
                Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}.
$$
Usamos $D_\varnothing=0$. Para todo $\epsilon>0$ se tiene
$$
       \mathbb E\left|D_Q-\sum_{i\in Q} c_i+
                                  \sum_{i=a}^{b-1} Z_i\right|
                        \le C_\epsilon h^2\ell^{-5/2+\epsilon}.    \tag{1}
$$
En efecto, al añadir $j$ a $[a,j-1]$ se acumula $c_j-\delta([a,j-1],\{j\}\mid\varnothing)$. En [117, (2)] enumeramos la primera lista en orden decreciente. Resulta exactamente
$$
      D_Q-\sum_{i\in Q} c_i
        =-\sum_{j=a+1}^{b}\left(Z_{j-1}+
              \sum_{i=a}^{j-2}\delta(i,j\mid[i+1,j-1])\right).    \tag{2}
$$
Se aplica [141, (1)] con esas exigencias previas deterministas, también en el interior entre $i,j$, y se suma en valor absoluto. Se ha evitado tanto maximizar sobre conjuntos aleatorios como cambiar la convención de inviabilidad. En particular (1) controla en primera media los dos signos del residuo de (2).

### 2. La forma y la contribución de las vecinas

En [140] fijamos $\rho=1/20$, de modo que $\delta=1/100$, $\alpha=53/100$ y $\tau=54/100$. En la caja determinista de altura $M=\lceil\ell^{1+\tau}\rceil$ y duración $M\lambda$, sea $U$ cualquier intervalo determinista de $R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor}$ filas con márgenes $\ge M/5$. Escribamos
$$
  J_M(U)=\frac1R\sum_{i,\ i+1\in U}\mathbb E Z_i,\qquad
        D=\sqrt\lambda,\qquad p(\lambda)=(1+D)^{-2}.
$$
Entonces, uniformemente para $\lambda/\ell$ en un compacto de $(0,\infty)$,
$$
   \boxed{\quad
       v(\lambda)=\kappa_D p(\lambda)-J_M(U)
                         +O_\epsilon(\ell^{-2-1/100+\epsilon}).
         \quad}                                                   \tag{3}
$$
La caja de medida de $Z_i$ en $J_M(U)$ es la de $M$ filas, sin imponer otros requisitos.

En efecto el error de (1) en las hojas de [140], tras sumar y dividir por $R$, es $\le C_\epsilon H_0\ell^{-5/2+\epsilon}$. Para completar las parejas partidas entre hojas se aplica [127, (1)] **en el intervalo de las dos filas**, con costo $\le C_\epsilon H_0^{-1}\ell^{-2+\epsilon}$ al normalizar por $R$. Ambos errores son menores que el de [140, (1)] porque $H_0\asymp\ell^{1/20}$. La aplicación directa de esa fórmula da (3).

Por [141, (2)] se puede descartar en cada sumando de $J_M(U)$ el evento de llegadas distintas separadas por al menos $\ell^{1/50}$, con el mismo orden de error total que en (3). En el caso de ahorro negativo la omisión de cada fila la proporciona un óptimo que debe visitar la otra.

---

<a id="capitulo-143"></a>

## [143] Tercer término del costo individual

Calculamos el término cuadrático lateral del potencial de retorno de [03]. El valor obtenido corresponde a la contribución individual en [142, (3)]. Queda aparte el efecto de la interacción de dos filas vecinas.

### 1. Desarrollo

Con las constantes de [03, (7) y (13)] y [114, §1] escribimos
$$
 \begin{split}
 c&=\frac{\sqrt3}{2\pi},\qquad
 A=s_*+\frac16+\frac3{2\sqrt5},\\
 B&=-\frac56+\frac{13}{10\sqrt5}+5c,\\
 c_{\rm ind}&=3\kappa-2\kappa^2 A+\kappa^3 A^2-\kappa^2 B .
 \end{split}
$$
Para $D=\sqrt\lambda\to\infty$ se tiene
$$
      \frac{\kappa_D}{(1+D)^2}
          =\frac{\kappa}{\lambda}-\frac{b_P}{\lambda^{3/2}}
                +\frac{c_{\rm ind}}{\lambda^2}
                   +O\left(\frac{\log\lambda}{\lambda^{5/2}}\right).
                                                                    \tag{1}
$$
Numéricamente $c_{\rm ind}\simeq0.73587318$. La prueba sólo requiere las fórmulas de conteo y retorno de [03], sin los resultados sobre las interacciones.

Sea $x=D^{-1}$, $\mu=1+x$. En [03, §2] se define
$$
 G_\mu=\sum_{m\ge n\ge0}F(m,m,n)\frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}}
       =\int_0^\infty p_t^\mu\,dt .
$$
Escribimos $W_{m,n}$ para el sumando a $\mu=1$ y $d=m-n$. Además del valor $G=G_1=5/3-9c/2$ y de $G'_1=2/3-2G$ probaremos
$$
             G_{1+x}=G+xG'_1+\frac{x^2}2(8-28c)
                              +O(x^3\log(2/x)).                  \tag{2}
$$

Para legitimarlo, [03, (5)] sigue siendo válida para $r=3$ con la cota $C t^{-1}(1+x^2t)$ si $t\ge1$. En efecto la tercera derivada del producto de las dos masas de media $\mu t$ lo multiplica por
$$
      L^3-\frac{6m}{\mu^2}L+\frac{4m}{\mu^3},
                         \qquad L=2(m-\mu t)/\mu.
$$
El módulo del factor es $\le C(t^{3/2}+|m-\mu t|^3)$ para $1\le\mu\le3/2$. En $m<t/2$ se usa Chernoff. En el resto, al quitar una masa de Poisson a costo $Ct^{-1/2}$, se aplica el mismo cálculo de [03, §2] con momentos centrados hasta orden cinco. En $t\le1$ la suma de módulos de las derivadas está uniformemente acotada por momentos ordinarios. Integrando el resto de Taylor hasta $x^{-2}$ se obtiene $O(x^3\log(2/x))$. En $t>x^{-2}$, (5) de [03] con $r=0$ a $\mu=1+x$ y $r=0,1,2$ a $\mu=1$ da $O(x^3)$ al integrar por separado y aplicar los factores $x^r$. Los coeficientes de Taylor hasta orden dos se obtienen sumando e integrando los coeficientes de cada término en uno, por la estimación del resto anterior y las cotas integrables para la suma de módulos en uno. Derivando el sumando de $G_\mu$ dos veces y evaluando en uno, el coeficiente de $x^2/2$ es
$$
           \sum_{m\ge n\ge0} W_{m,n}
                   \left[\frac49(d^2-3d+2)-\frac23 m\right].     \tag{3}
$$
En efecto la derivada logarítmica vale $2(d-1)/3$ y su derivada es $-2m+4(2m+n+1)/9$.

### 2. Dos momentos del hueco en la salida superior

En la representación por tres relojes de tasa uno de [03, §4], pasamos a posiciones en orden estricto, partiendo de $(2,1,0)$, y se mata en la primera colisión. Las brechas sucesivas $a,b$ parten de $(1,1)$ y los tres tipos de salto las cambian en $(1,0),(-1,1),(0,-1)$. Por conteo de palabras de [03, (1)] o reflexión, la ocupación media del estado con coordenadas $(m+2,m+1,n)$ antes de morir es $W_{m,n}$. En ese estado $a=1,b=d+1$.

En todas las posiciones previas a la muerte las dos funciones
$$
                              b,\qquad b(2a+b)
$$
tienen generador libre nulo, por sustitución de los tres saltos. Ambas se anulan en $b=0$. En $a=0$ tras el salto de tipo dos sus valores son $d+2$ y $(d+2)^2$, respectivamente. Así al matarlas en ambas colisiones, los únicos términos del generador son los opuestos de estos valores a razón uno en $a=1$. La fórmula de Dynkin, primero a tiempo finito, da
$$
        \sum (d+2) W_{m,n}=1,\qquad
        \sum (d+2)^2 W_{m,n}=3.                                  \tag{4}
$$
Para el límite se usa como en [03, §4] la masa con supervivencia en $y_1>y_2>y_3\ge0$,
$$
        t^{-3}\prod_{i<j}(y_i-y_j)
                     \prod_i\Pr(\operatorname{Pois}(t)=y_i).
$$
Al multiplicar por cualquiera de los dos polinomios, el grado en diferencias es a lo sumo cinco. Por momentos centrados la esperanza con supervivencia es $O(t^{-1/2})$ para $t\ge1$. En horizonte acotado los momentos necesarios se dominan por los del total de saltos. En particular $\sum d W_{m,n}=1-2G$ y $\sum d^2 W_{m,n}=4G-1$.

### 3. Un momento de la posición en la salida y evaluación

Tomemos $A_m,b_m,F_m,C_m$ de [03, §4]. En particular
$$
 \begin{aligned}
 A_m&=\frac{\binom{2m}{m}}{2(m+1)4^m},
 & C_m&=\frac{(3m)!}{(m!)^3 27^m},\\
 b_m&=\frac{3m+1}{6(m+1)^2(m+2)}C_m,
 & F_m&=\Pr\{\operatorname{Bin}(3m+1,1/3)\le m\}.
 \end{aligned}
$$
Por [03, (11)] y el cálculo siguiente a esa fórmula,
$$
  \sum_{n=0}^m W_{m,n}=(A_m-A_{m+1})F_m+b_m,\qquad
              A_m(F_m-F_{m-1})=-b_{m-1}/9\quad(m\ge1).
$$
El cociente de $A_{m+1}$ y $A_m$ es $(m+1/2)/(m+2)$. Por tanto
$$
 \sum_{j\ge m}A_j=2(m+1)A_m,\qquad
    m(A_m-A_{m+1})=\tfrac32 A_m-2(A_m-A_{m+1}).
$$
La primera se comprueba por diferencia usando $m A_m\to0$. La suma por partes y $F_0=2/3$ dan
$$
 \sum_{m\ge0}A_m F_m
       =\frac23-\frac29 \sum_{m\ge0}(m+2)b_m .
$$
Por otro lado, directamente con el cociente de $C_m$,
$$
       (27m+9)C_m-(27m+36) C_{m+1}
                  =\frac{3m+1}{(m+1)^2}C_m=6(m+2)b_m .
$$
Como $m C_m\to c$, resulta $\sum(m+2)b_m=3/2-9c/2$. Todas las sumas son convergentes también en módulo porque $A_m=O((m+1)^{-3/2})$ y $b_m=O((m+1)^{-3})$. En consecuencia
$$
 \begin{split}
       \sum m W_{m,n}
       &=\tfrac32\sum A_m F_m-2G+\sum (m+2)b_m\\
       &=1-2G+\tfrac23\sum(m+2)b_m=6c-\tfrac43 .
 \end{split}                                                       \tag{5}
$$
Sustituyendo (4) y (5) en (3) sale $\frac49(12G-4)-\frac23(6c-4/3)=8-28c$, que prueba (2).

Finalmente, en [03, (7)] se usa $z(\mu)=1+(1+\sqrt{1+4\mu})/(2\mu)$ y $\kappa_D=(z(\mu)-\mu G_\mu)^{-1}$. Por Taylor, $z'(1)=-1/2-3/(2\sqrt5)$ y $z''(1)=1+13/(5\sqrt5)$. Con (2),
$$
        z(1+x)-(1+x)G_{1+x}
              =\kappa^{-1}-Ax+Bx^2+O(x^3\log(2/x)).
$$
Se invierte alrededor de la constante estrictamente positiva $\kappa^{-1}$ y se multiplica por $x^2/(1+x)^2$. El coeficiente de $x^3$ es $\kappa^2 A-2\kappa=-b_P$ y el de $x^4$ es $c_{\rm ind}$. Así se obtiene (1).

Si se aplica [142, (3)] a $\ell=\lambda$, la existencia del límite de $\lambda^2(v(\lambda)-v_2(\lambda))$ equivale a la del límite de $\lambda^2 J_M(U)$ para una elección determinista admitida en esa nota, y la suma de los límites sería $c_{\rm ind}$. Para evaluar la segunda cantidad hace falta estudiar la ley de la pareja.

---

<a id="capitulo-144"></a>

## [144] Cambiar la altura de la caja para dos vecinas

Localizamos el funcional con signo en los cortes de la canónica y después usamos la transferencia de [12]. Al comparar las dos diferencias mixtas se paga la rareza de las dos omisiones aun si la discrepancia procede sólo de uno de los cuatro máximos. Nos basta remuestrear una banda sin amplificar la casi igualdad de los pesos.

### 1. Enunciado

Tomamos la ley de [141, §1] en dos raíces deterministas, con el mismo $\lambda\asymp\ell$, de alturas $M,M'$ y márgenes de proporción fija a ambos lados de las respectivas parejas de filas consecutivas $i,i+1$ e $i',i'+1$. Escribimos $Z_i=\delta(i,i+1\mid\varnothing)$ en cada caja con la convención conjunta de [117, §2]. Sea $r$ entero con
$$
  r\ge\ell^{1+c},\qquad r\ell^{c'}\le M\wedge M',
  \qquad M\vee M'\le\ell^P
$$
para $c,c',P>0$ fijos. Para todo $\epsilon>0$, uniformemente,
$$
 \left|\mathbb E_M Z_i-\mathbb E_{M'} Z_{i'}\right|
     \le C_\epsilon\ell^{-2+\epsilon}
       \left(r^{-1/3}+\left(\frac r{M\wedge M'}\right)^{1/3}\right).
                                                                 \tag{1}
$$
En particular, eligiendo $r=\lceil\ell^{9/8}\rceil$, para cualquier $M'\ge M=\lceil\ell^{1.54}\rceil$ en ese rango y cualquier pareja interior determinista en ella, se tiene
$$
      J_M(U)=\mathbb E_{M'} Z_{i'}+
                         O_\epsilon(\ell^{-2-83/600+\epsilon}).    \tag{2}
$$
En (2) se usa $U$ como en [142, (3)]. La altura $M'$ se puede tomar de cualquier grado fijo suficientemente grande. No se requiere un acoplamiento de las dos raíces.

### 2. Restricción al entorno de una pareja

Tomemos una banda $B$ de $9r$ filas con la primera fila de la pareja en la posición $\lfloor9r/2\rfloor$ de $B$. A la izquierda y derecha de la pareja reservamos los bloques de filas
$$
         I_-=[i-2r,i-r],\qquad I_+=[i+1+r,i+1+2r].
$$
Sea $\pi$ la canónica inferior libre de la raíz. Como anclas tomamos su primera marca en $I_-$ y su última en $I_+$. Entre ellas, sin alterar las dos marcas, se maximiza libremente y con cada una de las tres exigencias de [117, (1)]. Se puede usar la fila de cada ancla otra vez, en tiempos estrictamente interiores. Las dos marcas se cuentan una sola vez o se excluyen de los cuatro pesos a la vez. Escribimos $\widehat Z_i$ para la combinación mixta de estos máximos. Se pone cero si falta un ancla, si no es posible visitar las dos filas entre ellas o si los datos no permiten la operación. Se trunca el resultado a $[-\ell,\ell]$. Esta regla se usa también entre los cortes de la canónica de $B$ para toda duración positiva.

Trabajaremos con pérdidas polilogarítmicas $K$ y excepción $O_A(\ell^{-A})$ para $A$ arbitrario. El precio de esta excepción se paga en la ley original por el segundo momento del total de marcas y el tope del puntaje. Incluimos en la excepción la inviabilidad de las visitas completas en la raíz por Chernoff para la suma de tiempos de espera de las primeras marcas sucesivas. Por [08, (2)] se encuentran las anclas, ya que de faltar alguna se podría atravesar el bloque en tiempo cero. El libre entre ellas es el segmento de $\pi$ por sustitución. En una banda central de altura comparable con $n_0=\lceil\log^{12}(2+M^2\lambda)\rceil$ alrededor de la pareja, la duración de $\pi$ es comparable con $n_0\lambda$. La reparación de [127, §2] allí permite imponer las dos visitas a costo $\le K$ manteniendo las anclas. Los segmentos de óptimos locales, completados con $\pi$, son así cadenas de la raíz de déficit $\le K$, con las visitas que se requirieron. También los óptimos globales tienen déficit $\le K$. El tope es inactivo. Estas afirmaciones de regularidad se usan antes de retirar las excepciones.

Si $\widehat Z_i\ne Z_i$, para al menos una exigencia no se realiza el valor global con las dos anclas y el exterior prescrito. Para esa exigencia cualquier óptimo global es disjunto en marcas de $\pi$ en uno de los bloques
$$
     I'_-=[i-\lfloor3r/4\rfloor,i-\lceil r/2\rceil],
   \qquad I'_+=[i+1+\lceil r/2\rceil,i+1+\lfloor3r/4\rfloor].
$$
En efecto, de tocar a $\pi$ en los dos bloques, se puede tomar el segmento de ese óptimo entre encuentros y usar $\pi$ antes y después. Las partes que se reemplazan no contienen requisitos y se conserva la optimalidad. Se realizaría el valor con las anclas y con el exterior prescrito.

Además una de $Z_i,\widehat Z_i$ es no nula. En el problema correspondiente, [117, §1] da dos omisiones, una de cada fila, por testigos quizá coincidentes. En el caso local se completan con $\pi$. Tenemos pues dos omisiones de déficit global $\le K$ y una disjunción del mismo presupuesto en una de dos franjas deterministas. Los testigos de ambas condiciones pueden ser distintos.

### 3. Pagar ambas condiciones

Usamos [127, §3, (2)] con la banda común de $12n_0$ filas de [01, §2], que denotamos $B_0$. Está separada de $I'_\pm$. El déficit local es también $\le K$ por sustitución libre. Dado el exterior $\mathcal E$ de $B_0$, el ensayo necesario $\mathcal B$ para las omisiones tiene precio condicional $\le K\ell^{-2}Z_1 Z_2$ con las listas de esa prueba. Admitimos reemplazar el producto por $(Z_1+Z_2)^2$. Las listas las determina $\mathcal E$, con momentos polilogarítmicos de cada orden. Se exige sólo el ensayo, después de haber descartado la irregularidad en la ley original. El argumento de [01, §2] permite testigos arbitrarios del presupuesto anterior, cualquiera sea la posición de las anclas.

Se vuelve a muestrear $B_0$ de modo independiente. Por [01, §4] las dos cadenas disjuntas se pueden reoptimizar allí con los mismos tiempos de los cortes de $B_0$ y quedan a déficit $\le KD$ del libre nuevo, $D=\sqrt\lambda$. En detalle, las duraciones en $B_0$ de las testigos y de la nueva canónica son $\le Cn_0\lambda$ por [08, (2)]. Los dos libres internos en cualquier intervalo de esas longitudes difieren de su duración en $\le KD$ por Chernoff por filas. Esto da las dos comparaciones necesarias y conserva la disjunción fuera de $B_0$. Las excepciones son arbitrarias en la ley conjunta. Denotando por $\widetilde{\mathcal E}_{I'}(KD)$ la disjunción en [119, (2)] para la caja nueva, basta acotar
$$
 \Pr(\mathcal B\cap\widetilde{\mathcal E}_{I'}(KD))
  \le K\ell^{-2+2\theta}\Pr(\widetilde{\mathcal E}_{I'}(KD))
                  +O_A(\ell^{-A})
  \le K'\ell^{-2+2\theta}r^{-1/3}+O_A(\ell^{-A}) .
$$
Para la primera desigualdad se truncan las listas en $\ell^\theta$, $\theta>0$ arbitrario, y se usa independencia condicional a $\mathcal E$. La segunda es [119, (2)] con test uno, pues $KD/s_r$ baja como una potencia. Con $|\widehat Z_i|+|Z_i|\le K$ en la regularidad obtenemos
$$
      \mathbb E_M|\widehat Z_i-Z_i|
                      \le C_\epsilon \ell^{-2+\epsilon}r^{-1/3}.    \tag{3}
$$

### 4. Comparar el puntaje en las dos raíces

La regla entre anclas es boreliana por inspección de palabras finitas, invariante por traslación temporal y no usa $\lambda$ para su definición. Por herencia la canónica entre los cortes de $B$ recoge las mismas marcas que la de la raíz. En particular, el puntaje de [12, §1] asociado a la regla es $\widehat Z_i$. Para su (G) tomamos $g=\ell^{-2}$. En las dos celdas de ancho $\le w_r$ se aplica (TRm) de [02, §2] en la versión integrada del tomo II. El soporte de lectura es el intervalo de filas de $I_-$ a $I_+$, incluidos ambos. Coincidir allí en las marcas de la canónica preserva las anclas y el puntaje, fijados los relojes, incluso si falta alguna. La regla sigue siendo la misma en los recortes. El supremo se detecta por listas finitas de marcas y lados de cortes. En los recortes se conserva la posición de la pareja en las etiquetas originales de $B$. En cada vértice requerido por (TRm) quedan márgenes proporcionales y altura comparable con $r$. El argumento de (3) vale sin cambio a esas alturas, pues sólo exige $r\ge\ell^{1+c}$ y que los bloques del soporte sean interiores. Por [127, (1)] para las dos filas en el vértice y por (3), la media del módulo es $\le C_\epsilon\ell^{-2+\epsilon}$. Esto prueba (G).

En [12, (2)] usamos el test constante y un retardo que es una proporción fija suficientemente pequeña de la respectiva altura. Las dos medias auxiliares coinciden tomando el mismo horizonte polinómico. La diferencia de medias de $\widehat Z$ queda acotada por $C_\epsilon\ell^{-2+\epsilon}s_r/s_{M\wedge M'}$. Aplicar (3) concluye (1). En [142] hay $R-1$ términos con divisor $R$. Se absorbe $R^{-1}\mathbb E_{M'}|Z_{i'}|$ por [127, (1)], y $(1.54-9/8)/3=83/600$ da (2).

---

<a id="capitulo-145"></a>

## [145] Una pareja de filas entre dos pares ordenados de Poisson

En una raíz de grado grande el problema de las vecinas se puede calcular alrededor de la última caída del máximo privado, con dos caras armónicas. Se trunca la ganancia respecto de la caja privada antes de aproximar la ley. El alcance en la forma se deduce usando [142] y [144].

### 1. Funcional en la raíz y su truncamiento

Usamos la ley de [141, §1], con $S=\varnothing$, $j=i+1$, y $\lambda=\ell$. En este capítulo elegiremos el parámetro auxiliar $\ell$ igual a la propia duración por fila, lo cual basta para desarrollar la función escalar $v(\lambda)$ cuando $\lambda\to\infty$. Definimos
$$
        L_0=\lambda^{1/50},\qquad
        b=\lceil\lambda^{1/40}\rceil,\qquad
        U=\lambda^{20},\quad V=\lambda^{40}.
$$
Conservamos las letras $K$ para polilogaritmos y $D=\sqrt\lambda$. Al borrar las dos filas se tiene el libre privado $L^\circ=\max(A+C)$, sin cambio de la duración, donde $A$ es el libre hasta la fila $i-1$ y $C$ desde la $i+2$ al final, crecientes cada uno en su sentido. En particular $C$ es decreciente en el tiempo original. Para cada sucesión no vacía de marcas de las dos filas en tiempo creciente y fila no decreciente, de tamaño $k$, primera en $u$ y última en $w$, su ganancia es
$$
                        A(u-)+k+C(w)-L^\circ.                       \tag{1}
$$
Las marcas de las dos filas y las de las caras no coinciden casi seguramente. Denotamos por $x,y,z$ las ganancias máximas en las clases que usan sólo $i$, sólo $j$ o ambas, respectivamente. Se usa $-\infty$ para el máximo vacío. En viabilidad
$$
 \begin{split}
 G&=\max(0,x,y,z)=L-L^\circ,\\
 Z_i&=G+z-\max(x,z)-\max(y,z).
 \end{split}                                                        \tag{2}
$$
Dada una ventana que contiene el último cruce óptimo privado, se puede usar (1) sólo para las marcas del interior de esa ventana. Para esta operación, en cualquier caso reemplazamos $x,y,z$ por su máximo con $-b$, cada uno por separado, y calculamos (2) con estos datos. Definimos $\Psi_b$ como el segundo resultado multiplicado por el indicador de que el primero es $\le b$. Así $|\Psi_b|\le4b$ incluso en inviabilidad.

En la ventana física total, para todo $\epsilon>0$,
$$
          \mathbb E|Z_i-\Psi_b|
                        \le C_\epsilon\lambda^{-2-1/100+\epsilon}. \tag{3}
$$
Primero, salvo fallo arbitrario, $L-L_{\{i,j\}}\le K$ por [127, §2]. Puesto que $L_{\{i,j\}}=L^\circ+z$, resulta $G-z\le K$. Por tanto $z\ge-K$ y el tope inferior no cambia (2). Los fallos se pagan por momentos del total. Para $Z_i>0$ un óptimo sin exigencias omite las dos filas por [117, §1], luego $G=0$.

Para $Z_i<0$ se tiene $x>z$ e $y>z$ por (2). Tomemos un óptimo $X$ de la primera clase y otro $Y$ de la segunda completados en la raíz. Sea $u$ la primera marca de $j$ en $Y$ y $v$ la primera marca en filas $>j$ de $X$. Son las llegadas de [141, (2)]. Basta el caso $|u-v|<L_0$ con ambas presentes, pues el resto, ponderado por $|Z_i|$, ya cuesta el lado derecho de (3). Los tiempos están en el corredor de $i$ de ancho $K w_M$ por [08, (2)] en las caras macroscópicas, aplicable con déficit $\le K$. Se usan las elecciones de cortes justo antes de las llegadas.

* Si $u<v$, el óptimo $X$ recoge $k_X$ marcas de $i$, de las cuales $p$ están en $(u,v)$, y $Y$ recoge $k_Y$ marcas de $j$, con $q$ en $[u,v)$, incluida la de $u$. Si $k_X=p$, entonces $x\le p$ por monotonía de las caras y la definición de $L^\circ$. Si $k_X>p$, enlazamos $X$ hasta antes de $u$ con $Y$ desde $u$ inclusive. El peso posterior a las marcas de $i$ en $X$ es $C(v-)$ por optimalidad, y el prefijo de $Y$ sin la primera marca de $j$ tiene peso $A(u-)$. Luego
$$
               z\ge x+y-p+L^\circ-A(u-)-C(v-)\ge x+y-p.
$$
  Como $z<y$ se tiene $x<p$. En la otra dirección, si $k_Y=q$ entonces $y\le q$. Si $k_Y>q$, tomamos $X$ hasta antes de $v$ y $Y$ desde después de $v$. Conservamos todas las marcas de $i$ y al menos una de $j$. La misma cuenta da $z\ge x+y-q$ y $y<q$. Cada uno de $p,q$ es $\le K(1+L_0)$ por Chernoff simultáneo en intervalos enteros ampliados.
* Si $v<u$, tomando el prefijo de $X$ anterior a $v$ y el sufijo de $Y$ desde $u$ se obtiene $z\ge x+y+L^\circ-A(u-)-C(v-)$. Por tanto $x,y\le C(v-)-C(u-)$. El módulo simultáneo de [07, (MC3)] en la cara derecha da $C(v-)-C(u-)\le K(1+L_0)$.

En ambos órdenes resulta $G\le b$ para $\lambda$ grande. Este argumento usa el precio de [141] para testigos óptimos del lado mayor, sin requerir control de las horas de llegada para testigos elegidos de un supremo de cajas. Así se prueba (3).

### 2. La ley de dos semiejes

Sea $\mu=1+1/\sqrt\lambda$. En cada uno de dos semiejes independientes se toman $P,Q$ como en [12, (10)], es decir dos relojes de Poisson independientes de tasa $\mu$ transformados por $P-Q+1$ con orden débil $P\ge Q$. En el tiempo físico medido desde cero,
$$
 \begin{array}{ll}
 A(-r)=-P^-(r), & C(-r)=Q^-(r),\\
 A(r)=Q^+(r), & C(r)=-1-P^+(r)
 \end{array}                                                       \tag{4}
$$
para $r>0$ fuera de saltos, con los límites laterales naturales y $\max(A+C)=0$ en $0-$. Tomamos dos filas de tasa uno independientes entre sí y de los semiejes. Escribimos $\mathbb E_* \Psi_b(U)$ para el funcional de §1 en $[-U,U]$ con estas caras y $L^\circ=0$. Se cumple
$$
             v(\lambda)=\kappa_D p(\lambda)-\mathbb E_* \Psi_b(U)
                      +O_\epsilon(\lambda^{-2-1/100+\epsilon}).     \tag{5}
$$
La ley de (4) usa la última caída, sin sesgo por longitud de meseta.

**Localización antes del cambio de ley.** Por [144, (2)] usamos la altura $M'=\lceil\lambda^{120}\rceil$ y $i=\lfloor M'/2\rfloor$ para el cálculo del término de [142, (3)]. Sólo en esta prueba denotamos esa altura por $N$. Sea $s$ el último cruce del máximo privado de la caja de $N-2$ filas de duración $N\lambda$, de pendiente $\theta=N\lambda/(N-2)$. Es una caída de $C$ con la convención de [12, §2], salvo fallo arbitrario por [08, (2)], y hay espacio físico para $[s-V,s+V]$ por esa misma cota.

En la raíz completa, para cada una de las cuatro optimizaciones de (2) bastan el libre y los tres problemas con visitas a $i$, a $j$ y a ambas. En estas dos primeras exigencias se admite visitar la otra. Cada óptimo tiene déficit $\le K$. Entre los cortes de entrada y de salida de las dos filas transcurre tiempo $\le K\lambda$ por [08, (2)] en una banda central de altura polilogarítmica. Para un óptimo que recoge al menos una marca en esas filas tomamos los cortes justo antes de la primera y justo después de la última marca en ellas, en tiempos $e,f$. En la caja privada se puede conservar el prefijo, usar la fila $i-1$ durante ese intervalo y luego pasar al sufijo. El peso baja a lo sumo $KD$. En efecto las dos partes en las filas retiradas usan intervalos disjuntos de longitud total $\le f-e$ y en cada fila las cuentas en cualquier intervalo de longitud $\le K\lambda$ difieren de su longitud en $\le K'D$ por Chernoff y unión polinómica. La pérdida unitaria de extremos se absorbe. El cruce privado así construido en $f$ tiene déficit $\le KD$, aumentando $K$, porque $L^\circ\le L$.

Si $|f-s|\ge U/2$, en esa caja privada se cumple el suceso de [119, (1)] a distancia $U/2$ con déficit $KD$. Su probabilidad es $\le K'D/\sqrt U+O_A(\lambda^{-A})$ con test uno, pues $U\le w_{N-2}$ y la razón decrece como potencia. Por tanto se pueden recortar las dos filas al intervalo $[s-U,s+U]$ para los cuatro problemas, pagando $O(\lambda^{-8})$ en media para el funcional acotado. En esta deducción el óptimo privado se conserva y al restringir no aumentan los máximos. Que las tres clases exactas puedan perder algún valor que no interviene en (2) es inocuo al truncar, pues se trunca también la tercera clase y se toma el máximo.

**La ley en la ventana recortada.** En la caja privada, sin condicionar por las dos filas borradas ni por su efecto, se fija en cada cara la segunda longitud como piso de la primera. Se fijan también $s$, los perfiles en el exterior de $(s-V,s+V)$ y los dos lados en $s$. Usamos la ley de puentes de [07, §1] o la desintegración de [12, §4] sin el test del prefijo. Concretamente, en la densidad de saltos se marca la única caída de $C$ elegible como último máximo y se integra su tiempo con medida de Lebesgue. Los incrementos desde ese punto, orientados como en (4), deben satisfacer en cada lado $P\ge Q$, ya que se reserva la unidad de caída en el futuro. Es la única condición interior además de los pisos y las puntas. Las dos parejas de puentes quedan independientes con esas restricciones. Las dos filas siguen siendo independientes de estos datos, también al trasladarlas por $s$.

Por el módulo de [07, (MC3)] y [08, (2)], salvo probabilidad arbitraria las puntas de los cuatro incrementos a distancia $V$ están a distancia $\le K\sqrt V$ de $\mu V$. Se usa $\sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|\le1$. Basta una cota para el fallo de que las cuatro cuerdas estén separadas de sus pisos por $\sqrt V$ veces un polilogaritmo prefijado. Cubrimos el corredor determinista del cruce de ancho $K w_{N-2}$ por malla de paso $V$. Por (MC3) para las dos líneas en cada cara, un fallo obliga a que la brecha en un centro a distancia $\le V$ de $s$ sea $\le K'\sqrt V$. La pendiente de referencia es común a las dos líneas y se resta del cálculo de las cuerdas y del piso en toda la ventana. En cada centro determinista, [113, (2)] da el precio $K''(\sqrt V/s_{N-2})^3$ en la ley sin condicionar, incluida la unidad de escalera. Uniendo los centros y caras basta pues
$$
          K\sqrt V/s_{N-2}+O_A(\lambda^{-A}).
$$
Se cumplen $V\ll w_{N-2}$ con margen de potencia y $s_{N-2}\asymp\lambda^{40+1/2}$.Se descartan esos fallos en la ley original. En los datos restantes los pisos se quitan en variación total con error de potencia arbitraria por Chernoff, pues el precio de condicionar por los órdenes es polinómico por [12, §3]. En los prefijos de radio $U$ la ley de cada par sin pisos difiere de la de (4) en variación total $\le K\sqrt{U/V}+O_A(\lambda^{-A})$ por [12, (12)]. Al multiplicar por $4b$ el error sigue siendo $O(\lambda^{-8})$. Sólo se leen las diferencias de los niveles desde $s$ porque el valor privado se resta en (1). Esto completa (5) por (3), [144] y [142].

El truncamiento en (5) es importante. El suceso que limita la ganancia por el nivel $b$ impone una condición sobre las dos caras y las dos filas, además del orden privado. Para tomar el límite hay que estudiar esa condición en la escala de su propia probabilidad.

---

<a id="capitulo-146"></a>

## [146] La función armónica de cuatro letras y el error de retorno

Extensión de [96, §§1–2] con una fila interna más y tasas desiguales. Usaremos un semieje. La letra $K$ en las estimaciones permite potencias fijas de $\log(2+\lambda)$ que pueden cambiar. La diferencia entre el orden del par exterior y la supervivencia de las cuatro letras es esencial para la normalización.

### 1. El proceso y su transformada

En la ley libre $\mathbb P_\mu$ tomemos $P,Q$ de Poisson de tasa $\mu\in[1,2]$ y $N_1,N_2$ de tasa uno, independientes, desde cero. Escribimos $q=\mu^{-1}$, y para procesos de conteo
$$
   (X\otimes Y)(t)=\max_{0\le u\le t}\{X(u)+Y(t)-Y(u)\},
   \qquad T_1=Q\otimes N_1,\qquad T_2=T_1\otimes N_2 .
$$
En los máximos se admiten los dos lados de una marca. Para un entero $l\ge0$, definimos
$$
      a=l+P-T_2,\quad b=l+P-T_1,\quad c=l+P-Q,\qquad
      E_l(t)=\{\min_{[0,t]}a\ge0\}.
$$
Hasta la muerte en $a=-1$ tenemos $0\le a\le b\le c$. El proceso parte de $(l,l,l)$. Una letra $P$ aumenta las tres coordenadas en uno. Una $N_2,N_1,Q$ disminuye en uno la primera, segunda o tercera respectivamente, y arrastra a las coordenadas anteriores que estén empatadas con la que disminuye. Se ve actualizando los dos máximos. Los empates corresponden a la propagación del incremento de $Q$ o de $T_1$ a las longitudes siguientes. Para todo estado ordenado no negativo ponemos
$$
 H_q(a,b,c)=\sum_{\substack{0\le u\le v\le w\\ u\le a,\ v\le b,\ w\le c}}q^v
     =\sum_{v=0}^b q^v m_v(c-v+1),\qquad m_v=\min(v,a)+1,            \tag{1}
$$
y cero tras la muerte. Escribimos $H_q[l]=H_q(l,l,l)$, en particular $H_1[l]=\binom{l+3}3$.

**Armonicidad.** Denotemos $H=H_q(a,b,c)$. Al disminuir la primera, la segunda o la tercera coordenada según la regla anterior, se pierden respectivamente
$$
 \sum_{v=a}^b q^v(c-v+1),\qquad
 q^b m_b(c-b+1),\qquad \sum_{v=0}^b q^v m_v.
$$
Las fórmulas valen también al arrastrar coordenadas y al morir. Por el cambio $v\mapsto v+1$,
$$
 \mu\{H_q(a+1,b+1,c+1)-H\}
  =\mu(c+2)-(\mu-1)H+\sum_{v=0}^b q^v(c-v+1).
$$
La suma de las tres pérdidas con sus tasas $1,1,\mu$ es exactamente esta expresión. En efecto, para $f_v=m_v(c-v+1)$ se tiene
$$
  (\mu-1)H=\mu f_0+\sum_{v=0}^{b-1}q^v(f_{v+1}-f_v)-q^b f_b,
  \qquad f_{v+1}-f_v={\bf1}_{v<a}(c-v+1)-m_{v+1}.
$$
Se usa $a\le b$ y $\mu\sum_{v=0}^b q^v m_v=\mu+\sum_{v=0}^{b-1}q^v m_{v+1}$. Esto prueba armonicidad con muerte.

Denotamos por $\mathbb R_{\mu,l}$ la ley en las cuatro letras cuya densidad en $[0,t]$ respecto de $\mathbb P_\mu$ es
$$
      {\bf1}_{E_l(t)} H_q(a(t),b(t),c(t))/H_q[l].                   \tag{2}
$$
Es consistente por la armonicidad, primero para el proceso discreto de letras y luego para tiempos continuos, tomando el mismo reloj superpuesto de tasa $2+2\mu$. Las letras que producen la misma transición siguen distinguiéndose. Se multiplica la probabilidad original de cada una por el cociente de los valores de $H_q$ tras el paso y antes de él.

### 2. Probabilidad de un retorno desde una hora grande

Uniformemente para $t\ge1$, $0\le l\le\sqrt t$, $(\mu-1)\sqrt t\le1$, entero $d\ge0$, se tiene
$$
     \mathbb R_{\mu,l}\{\inf_{r\ge t}a(r)\le d\}
                              \le C(d+1)/\sqrt t .                 \tag{3}
$$
El extremo superior de los tiempos del suceso es infinito, incluso cuando $\mu>1$. La restricción sobre $t$ sólo afecta al comienzo del test.

Para verlo, probamos primero
$$
   \mathbb E_\mu[{\bf1}_{E_l(t)}(1+c(t))^2]
                            \le C(l+1)^3 t^{-1/2}.                 \tag{4}
$$
En el orden de letras $Q,N_1,N_2,P$ el libre de la palabra vale
$$
            P(t)+\max_{0\le r\le t}(T_2(r)-P(r)).
$$
De ahí que $E_l(t)$ equivalga a que el libre exceda a $P(t)$ en a lo sumo $l$. Invertimos palabra y alfabeto como en [70, §2]. En la forma RSK de la nueva palabra, escribiendo $x_i$ para las cuatro longitudes y $z_i=x_i+4-i$, esto dice que la primera longitud del nivel uno de la tabla de entrelazamiento está en $[x_1-l,x_1]$. La tabla registra las formas de las subpalabras en los primeros $k$ símbolos del alfabeto. Por entrelazamiento las tres entradas superiores de los niveles uno, dos y tres tienen a lo sumo $(l+1)^3$ posibilidades en total. Las tres entradas restantes por debajo del nivel cuatro tienen a lo sumo $(1+z_1-z_4)^3$ posibilidades. Cada letra tiene cuenta entre $x_4$ y $x_1$, pues las columnas de altura cuatro contienen todas las letras y no hay repeticiones en una columna. Así $1+c(t)\le1+l+z_1-z_4$ en el suceso.

La densidad para pasar de tasas uno a las presentes es
$$
        e^{-2(\mu-1)t}\mu^{P(t)+Q(t)}
                    \le \exp(2|z_1-t|/\sqrt t).
$$
En [69, (4)] para cuatro letras a tasa uno, la probabilidad por tabla de inserción es $t^{-6}\Delta(z)\prod_i\pi_t(z_i)$, $\pi_t$ la masa de Poisson. Con $Y_i$ cuatro Poisson independientes de media $t$ y $R=\max_i|Y_i-t|/\sqrt t$, acotamos el lado izquierdo de (4) por
$$
             C(l+1)^3 t^{-6+(6+3+2)/2}
                  \mathbb E[e^{2R}(1+R)^{11}].
$$
La esperanza está acotada uniformemente en $t\ge1$ por la generatriz de Poisson aplicada a ambos signos con argumento $4/\sqrt t$. Esto prueba (4).

Sea $k=d+1$. Si a las tres coordenadas se les resta $k$, la evolución es la misma hasta que la primera baja de $k$. A partir de un estado en tiempo $t$ con $a\ge k$, la probabilidad bajo (2) de no bajar de $k$ hasta cualquier horizonte futuro es al menos
$$
       H_q(a-k,b-k,c-k)/H_q(a,b,c).
$$
En efecto, en la densidad al horizonte se puede minorar $H_q$ por la función trasladada, nula si se cruzó el nivel. Su esperanza libre es el numerador por armonicidad. Tomamos límite decreciente de sucesos. Si $a<k$ usamos cero en el numerador. La diferencia entre las dos funciones es a lo sumo $3k(c+1)^2$, contando las ternas de (1) perdidas en los tres bordes, con $q^v\le1$. Al integrar en (2) y aplicar (4) se obtiene (3) porque
$$
       H_q[l]\ge q^l\binom{l+3}3\ge e^{-1}\binom{l+3}3 .
$$

### 3. Normalización frente al par exterior

En este apartado $\mu=1+\lambda^{-1/2}$, $D=\sqrt\lambda$, $U=\lambda^{20}$ y $0\le l\le D$. Sea $\mathbb P_*$ la ley en un semieje de [145, (4)], con las dos letras interiores en cualquier orden prefijado. Su densidad respecto de $\mathbb P_\mu$ hasta $U$ es $(1+P(U)-Q(U)){\bf1}_{\mathcal O(U)}$ con
$$
                 \mathcal O(t)=\{\min_{[0,t]}(P-Q)\ge0\}.
$$
Para todo funcional medible $F$ de las cuatro letras hasta $U$, $|F|\le1$,
$$
 \left|\mathbb E_*[F{\bf1}_{E_l(U)}]
 -(1-q)^2 H_q[l]\,
        \mathbb E_{\mathbb R_{\mu,l}}[F{\bf1}_{\mathcal O(U)}]\right|
                          \le C\lambda^{-8}.                      \tag{5}
$$
En particular no se absorbe la condición de máximo privado $\mathcal O$ al pasar al orden extendido.

Por (1), en estados vivos,
$$
 \begin{split}
 0\le(c+1)-(1-q)^2H_q(a,b,c)
   &\le (1-q)^2\sum_{v\ge0}v(v+1)q^v\\
   &\quad +(c+1)(1-q)^2\sum_{v>a}(v+1)q^v\\
   &\le C D+C(c+1)e^{-c_0 a/D}
 \end{split}                                                       \tag{6}
$$
con $c_0>0$ absoluto, usando la suma geométrica y su derivada. En $\mathbb P_\mu$ se tiene $c(U)-a(U)=T_2(U)-Q(U)\le KD$ fuera de excepción de potencia arbitraria. En efecto, en cada subintervalo de longitud $s$ de $[0,U]$ las cuatro cuentas difieren de sus medias en $\le K(1+\sqrt s)$ por Chernoff en malla entera y monotonía. La mejora de reemplazar un sufijo de $Q$ de longitud $s$ por a lo sumo dos tramos de tasa uno es $\le -s/D+K'(1+\sqrt s)\le KD$.

Por (6), $|1+P(U)-Q(U)-(1-q)^2 H_q|\le K D$ en los estados vivos restantes. También
$$
     \mathbb P_\mu(E_l(U))
       \le\mathbb P_\mu\{\min_{[0,U]}(P-Q)\ge-l\}
       \le C(1+l)U^{-1/2}.
$$
La última cota se obtiene por reflexión del paseo simétrico al llegar a $-l-1$ y la cota del átomo máximo por $C/\sqrt U$, que sigue al condicionar por $Q(U)$. Al integrar las diferencias de densidades sobre $E_l(U)\cap\mathcal O(U)$, la excepción cuesta cualquier potencia por el segundo momento del total y (6). Esto da (5).

### 4. Comparación con tasas uno en un prefijo

Con los mismos parámetros y $W=\lambda^{1/2}$, para $0\le l\le\sqrt W$ la distancia en variación total en $[0,W]$ entre $\mathbb R_{\mu,l}$ y $\mathbb R_{1,l}$ es
$$
                       \le K\lambda^{-1/4}.                       \tag{7}
$$
En la ley libre de tasas uno o en la de tasas $\mu,1,1,\mu$, a tiempo $W$ están $P,Q$ a distancia $\le K\sqrt W$ de $W$ salvo fallo de potencia arbitraria. Se conserva este control en (2) por la cota por un polinomio en $l$ y el número de saltos. En los prefijos vivos restantes $c\le K\sqrt W$. El logaritmo de la razón de densidades libres tiene módulo $\le K[\sqrt W(\mu-1)+W(\mu-1)^2]$. En (1) el cociente $H_q/H_1$ está entre $q^c$ y $1$ y el correspondiente al punto inicial entre $q^l$ y $1$. Estas cotas y (2) dan (7).

---

<a id="capitulo-147"></a>

## [147] Existencia del coeficiente de interacción entre filas vecinas

La media de la diferencia mixta, multiplicada por el cuadrado de la duración por fila, tiene límite. Damos una fórmula por dos palabras críticas independientes y un error de potencia. El límite se define con los dos signos y su existencia se prueba incluso para cada parte positiva.

### 1. Enunciado y definición de la constante

Para $b\ge1$ entero tomamos en el pasado la ley $\mathbb R_{1,b}$ de [146, (2)] y en el futuro, independientemente, $\mathbb R_{1,b+1}$. Las letras $N_1,N_2$ de [146] designan en el pasado las filas $j,i$ respectivamente y en el futuro las filas $i,j$ respectivamente, $j=i+1$. Se usa [145, (4)] para leer las caras, con nivel de comparación $L^\circ=0$, y [145, (1)–(2)] para calcular $\Psi_b(r)$ en el intervalo simétrico de radio $r$. En las realizaciones que violan el orden exterior $\mathcal O^-(r)\cap\mathcal O^+(r)$ de [146, §3] se asigna valor cero al producto
$$
          F_b(r)=\Psi_b(r){\bf1}_{\mathcal O^-(r)\cap\mathcal O^+(r)}.
$$
Con la notación $\mathbb E_{1;b}$ para el producto de las transformadas anteriores, ponemos
$$
       J_b=\binom{b+3}{3}\binom{b+4}{3}\,\mathbb E_{1;b} F_b(\infty),
       \qquad J_*=\lim_{b\to\infty} J_b .                          \tag{1}
$$
Ambos límites, el de los funcionales cuando $r$ crece y el de las medias normalizadas cuando $b$ crece, existen. Se puede usar la misma definición con $F_b^+$ y $F_b^-$, donde $u^-=\max(-u,0)$, para obtener $J_*^+$ y $J_*^-$ no negativos con $J_*=J_*^+-J_*^-$. Esos dos símbolos designan los límites de las respectivas partes del funcional, sin tomar las partes del número $J_*$. Para todo $\epsilon>0$,
$$
 \begin{split}
     |J_b-J_*|&\le C_\epsilon b^{-2/5+\epsilon},\\
     \lambda^2\mathbb E_M Z_i
               &=J_*+O_\epsilon(\lambda^{-1/100+\epsilon}).
 \end{split}                                                       \tag{2}
$$
En la segunda línea $M=\lceil\lambda^{1.54}\rceil$ y la caja es determinista con las dos filas interiores como en [144], $\ell=\lambda$. La misma cota vale en cualquier altura determinista $\lceil\lambda^{1.54}\rceil\le M\le\lambda^P$ de grado prefijado. Estas afirmaciones valen igualmente para los funcionales de cada signo y los correspondientes $Z_i^\pm$.

### 2. Dos condiciones necesarias de supervivencia

Consideremos cualquier radio finito $r$ y cualquier par de palabras. Escribamos $l_-=b$, $l_+=b+1$ y $a^\pm=l_\pm+P^\pm-T_2^\pm$ como en [146], con la orientación de §1. Usamos $b$ para el nivel de truncamiento, sin relación con la segunda coordenada del estado de [146]. En cada lado exigimos
$$
                         E_{l_\pm}^\pm(r).
$$
Si vale el orden exterior, esta exigencia se cumple necesariamente cuando $G\le b$ en [145, (2)]. En efecto, la ganancia del libre de un solo lado que recoge al menos una marca en las dos filas se calcula por la palabra orientada desde el centro. Si la más lejana de sus marcas está a distancia $u$ y la más próxima a distancia $w$, la ganancia es
$$
            Q^\pm(w)+k-P^\pm(u)-{\bf1}_{\{\pm=+\}},
                                                                    \tag{3}
$$
donde $k$ es la cantidad de marcas recogidas en las dos filas. En el pasado se invierten tiempo y orden de las filas, por lo que se usa $j$ antes de $i$ en la lectura desde cero. En el futuro se resta una unidad por la caída privada. En particular el máximo de $T_2^\pm(u)-P^\pm(u)-{\bf1}_{\{\pm=+\}}$ en los prefijos sólo agrega la opción de no tomar ninguna de las letras interiores, que cuesta a lo sumo cero bajo el orden. Para verificarlo, al fijar las letras interiores en un prefijo se puede leer $Q$ hasta la primera de ellas, y al maximizar el prefijo se puede terminar en la última. Si $T_2$ escoge una palabra sin letras interiores se usa $Q\le P$. En consecuencia $F_b(r)$ está soportado en las dos supervivencias.

Hay también un control determinista bajo ambas supervivencias sin suponer el orden exterior. La ganancia de cualquier palabra en un lado es $\le b-a^\pm(u)$ por (3). Una palabra que atraviesa el origen con al menos una marca interior en cada semieje tiene ganancia a lo sumo la suma de las dos ganancias unilaterales de sus partes. En efecto al separarlas sólo se agregan los dos sumandos $Q^\pm(w)$, ambos no negativos. Esta afirmación incluye el caso de usar una sola de las filas en una parte o en toda la palabra. Así, si $r\ge W$ y
$$
             \inf_{W\le u\le r}a^\pm(u)>3b+2
                         \quad\text{en cada lado},               \tag{4}
$$
toda palabra que usa alguna marca exterior a la ventana de radio $W$ tiene ganancia menor que $-b$. Tampoco puede fallar el orden exterior después de $W$, ya que $P^\pm-Q^\pm\ge a^\pm-l_\pm$. Resulta $F_b(r)=F_b(W)$.

Bajo el producto $\mathbb E_{\mu;b}$ de las transformadas con tasas $\mu$ de [146], las dos supervivencias valen para siempre. Por [146, (3)], si $(b+1)^2\le W$ y $(\mu-1)\sqrt W\le1$,
$$
   \mathbb E_{\mu;b}\sup_{r\ge W}|F_b(r)-F_b(W)|
                                      \le C b^2/\sqrt W .         \tag{5}
$$
Aquí usamos el tope $4b$ y la definición en todo radio mediante las marcas, incluyendo una marca en el borde por su lado. Con $\mu=1$ (4) vale para todo $r\ge W$ a partir de algún $W$ finito casi seguramente, pues los sucesos de retorno decrecen a uno de probabilidad cero. Esto prueba la existencia de $F_b(\infty)$, incluso por estabilización, y permite en (5) incluir ese valor.

### 3. Comparar varios niveles en una misma raíz

Para $\lambda$ grande tomemos $U=\lambda^{20}$, $W=\lambda^{1/2}$, $\mu=1+\lambda^{-1/2}$, $q=\mu^{-1}$ y ahora **cualquier** entero
$$
                 \lambda^{1/40}\le b\le3\lambda^{1/40}.            \tag{6}
$$
Por (3) y [146, (5)] aplicado en los dos semiejes,
$$
 \mathbb E_* \Psi_b(U)
     =(1-q)^4 H_q[b] H_q[b+1]\,\mathbb E_{\mu;b}F_b(U)
                                     +O(b\lambda^{-8}).           \tag{7}
$$
Para la aplicación por productos se consideran las medidas restringidas de cada semieje. La primera tiene masa a lo sumo uno y la segunda, incluyendo el factor $(1-q)^2H_q[l]$, tiene masa a lo sumo $1+C\lambda^{-8}$ por [146, (5)] con test uno. Se integra la diferencia sucesivamente en las dos variables. En la izquierda el orden exterior está incluido en la ley. En la derecha se exige explícitamente por $F_b$.

En el lado derecho de (7), después de multiplicar por $\lambda^2$, el factor exterior es $\le C b^6$. Pasar a $W$ cuesta $C b^8/\sqrt W$ por (5). Pasar entonces a tasas uno cuesta $K b^7\lambda^{-1/4}$ por [146, (7)], con $K$ polilogarítmico. Los dos valores de $H_q$ pueden cambiarse por $H_1$ a costo relativo $O(b/\sqrt\lambda)$ por [146, (1)], y $\lambda^2(1-q)^4=1+O(\lambda^{-1/2})$. Volver al horizonte infinito con tasas uno cuesta de nuevo $C b^8/\sqrt W$. Usando (6),
$$
       |\lambda^2\mathbb E_*\Psi_b(U)-J_b|
         \le C b^8 W^{-1/2}+K b^7\lambda^{-1/4}
                          +C b^8\lambda^{-1/2}+ C b\lambda^{-6}
         \le C'\lambda^{-1/20}.                                  \tag{8}
$$

En la raíz de $N=\lceil\lambda^{120}\rceil$ filas, el argumento de [145] desde (3) hasta el final compara $\mathbb E_N Z_{\lfloor N/2\rfloor}$ con $\mathbb E_*\Psi_b(U)$ con error $O_\epsilon(\lambda^{-2-1/100+\epsilon})$, simultáneamente en el sentido de constantes uniformes en (6). En efecto, sólo requiere que $K(1+\lambda^{1/50})< b$ en el primer truncamiento y la cota $4b$ al recortar y cambiar de ley. Por tanto
$$
 \left|\lambda^2\mathbb E_N Z_{\lfloor N/2\rfloor}-J_b\right|
                       \le C_\epsilon\lambda^{-1/100+\epsilon}.   \tag{9}
$$
El primer término no depende de $b$.

### 4. El límite

Para $B$ entero grande usamos $\lambda=B^{40}$ en (9). Todos los enteros entre $B$ y $2B$ cumplen (6), de modo que
$$
      \sup_{B\le b\le2B}|J_b-J_B|\le C_\eta B^{-2/5+\eta}
$$
para cada $\eta>0$. Para $\eta<2/5$ aplicamos la cota en $2^j B$ y sumamos la serie geométrica. Esto controla todos los $b\ge B$ y prueba la existencia del límite y la primera línea de (2). Volviendo a (9) con $b=\lceil\lambda^{1/40}\rceil$ y tomando $\eta$ suficientemente pequeño se obtiene la segunda línea para $N$. Por [144, (1)] con $r=\lceil\lambda^{9/8}\rceil$ se obtiene también para cada $M$ declarado.

Finalmente [145, (3)] controla la media del módulo de la diferencia y las partes positiva y negativa son funciones de Lipschitz uno que se anulan en cero. El recorte y la comparación en variación total de [145, §2] valen para cada parte. Lo mismo vale en (5)–(9) y en la prueba de [144], que usa la media del módulo al localizar y el mismo tope y soporte para transferir. Esto justifica toda la afirmación de los dos signos.

La expresión (1) sólo usa letras equiprobables antes de la transformada armónica. Al paso discreto las probabilidades de cada letra en la transformada son racionales por [146, (1)–(2)], y las marcas se pueden leer por orden en cada semieje sin comparar sus tiempos absolutos entre los dos. La convergencia de (1) no establece por sí sola el signo de $J_*$ ni que sea distinto del coeficiente individual [143].

---

<a id="capitulo-148"></a>

## [148] Tercer coeficiente físico y campo con tres correcciones

Consecuencia de [142]–[147] para una altura y para el campo de [59]. El nuevo alcance concierne al centrado sin la forma completa. Con la forma y la pendiente físicas sigue rigiendo [59] para todo $0<a<1$ fijo.

### 1. Forma

Escribimos, con las notaciones de [114, §1], [143, §1] y [147, (1)],
$$
 \begin{split}
 c_{\rm fis}&=c_{\rm ind}-J_*,\\
 v_3(\lambda)&=v_2(\lambda)+c_{\rm fis}\lambda^{-2}
     =\kappa\lambda^{-1}-b_P\lambda^{-3/2}+c_{\rm fis}\lambda^{-2}.
 \end{split}                                                       \tag{1}
$$
Cuando $\lambda\to\infty$, para todo $\epsilon>0$,
$$
      v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda)
          =v_3(\lambda)+O_\epsilon(\lambda^{-2-1/100+\epsilon}).   \tag{2}
$$
Para verificarlo, en [142, (3)] usamos $\ell=\lambda$. Los $R-1$ sumandos de $J_M(U)$ tienen la estimación uniforme [147, (2)], con $U$ determinista y márgenes $\ge M/5$. El error al usar divisor $R$ en vez de $R-1$ es $O(\lambda^{-2}/R)$. El sumando individual tiene desarrollo [143, (1)] y la interacción se resta. Esto prueba (2) con la constante de (1), sin derivar el resto. La estimación es uniforme en $\lambda/\ell$ en compactos de $(0,\infty)$ al reemplazar $\lambda$ por cualquier argumento comparable con $\ell$, porque cada valor se estimó usando como parámetro auxiliar el propio argumento.

Para las pendientes de apoyo de $g$ mantenemos la estimación independiente [115, (2)],
$$
      b_\ell=\beta+\kappa\ell^{-2}
                 +O_\epsilon(\ell^{-5/2+\epsilon}),\qquad
                   \beta=1+\ell^{-1/2}.
$$

### 2. Una altura y el campo de OSBD

Sean $k\to\infty$ entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ para algún $1\le\nu<753/200$ fijo. En los relojes de Poisson independientes de tasa uno y para cualquier elección medible del perfil entre la semilla y el plano se tiene
$$
           \frac{h_G(t,k)-t-2\sqrt{tk}+k v_3(\ell)}
                         {\sqrt t\,k^{-1/6}}
                         \ \Longrightarrow\ {\rm TW}_{\rm GUE}.    \tag{3}
$$
Para el campo sean $K,\ell\to\infty$, $K\le\ell^\nu$ con el mismo rango de $\nu$, $T=K\ell$, $\sigma\sim\sqrt\ell K^{1/3}$, $\tau\sim2\ell K^{2/3}$, deterministas. Usamos la caja física con ambas columnas de [59, (1)] y los tiempos $[Ts+\tau x,Tt+\tau y)$, admitiendo los dos redondeos de [59, §2]. Para $z=(x,s;y,t)$, $s<t$, ponemos
$$
     \chi_3(z)=K(\ell+2\sqrt\ell-v_3(\ell))(t-s)+\beta\tau(y-x).
$$
En el acoplamiento de [59] con $\mathcal L$ el directed landscape se cumple, para cada compacto $\mathcal C\subset\{s<t\}$,
$$
  \sup_{z\in\mathcal C}\sup_{S\le G\le F}
     \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_3(z)}
                          {\sigma}-\mathcal L(z)\right|
                                   \xrightarrow{\mathbb P}0.      \tag{4}
$$
En el supremo se incluye el error infinito para valores no finitos. Para las interpolaciones multilineales en mallas deterministas de paso tendiente a cero con cero en vértices inválidos o no finitos, hay convergencia en ley en la topología uniforme sobre compactos de $\{s<t\}$. Las elecciones medibles de perfiles en los vértices pueden depender de los relojes.

**Prueba.** En la región $\mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}$ con $R\ge1$, la diferencia normalizada del centro respecto de [59, (1)] tiene módulo a lo sumo
$$
    C_\epsilon R\big(K^{2/3}\ell^{-251/100+\epsilon}
                               +K^{1/3}\ell^{-3/2}\big).            \tag{5}
$$
El primer término es consecuencia de (2) y el segundo de la cota de pendiente. En una altura sólo aparece el primero con $R=1$ y $k$ en vez de $K$. Puesto que $251/100-2\nu/3>0$ y $3/2-\nu/3>0$, para $\epsilon>0$ suficientemente pequeño la cota tiende a cero con $R$ fijo. Se aplican [59, (2)–(3)] y el argumento de interpolación en un compacto agrandado. Esto cubre $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$ con $0<a<753/953$ fijo.

Para las escalas, perturbaciones y tope $B_0$ fijo de [87, §1] también se conserva una tasa en (4). En efecto, para algún $\rho>0$ suficientemente pequeño y $R=K^\rho$ el lado derecho de (5) es $o(R^{-4})$ usando $\ell\ge K^{1/\nu}$. Se toma $\rho$ además estrictamente menor que el exponente de [87]. En el acoplamiento de esa nota el error de (4) para $\mathcal D_R$, incluso con las perturbaciones indicadas y el centro nominal, es $\le R^{-4}$ con probabilidad $\ge1-C R^{-100}$ para $K$ grande.

### 3. Las dos primeras correcciones en la ventana crítica

Mantenemos $K,\ell\to\infty$ para el campo y $k,\ell\to\infty$ en una altura. Si se usa $v_2$ en lugar de $v_3$, se suma exactamente $-c_{\rm fis} k^{2/3}\ell^{-5/2}$ al cociente de (3). Para el campo se suma $-c_{\rm fis}(t-s)K^{2/3}\ell^{-5/2}(\sqrt\ell K^{1/3}/\sigma)$. Por tanto si
$$
        K^{2/3}\ell^{-5/2}
                       =(K/T^{15/19})^{19/6}\longrightarrow r<\infty,
$$
el campo con ese centro converge a $\mathcal L(z)-c_{\rm fis}r(t-s)$ en el mismo sentido localmente uniforme. En una altura, con $k$ en lugar de $K$ y el tiempo total $t$ en lugar de $T$, el límite es $\mathrm{TW}_{\rm GUE}-c_{\rm fis}r$. En efecto la acotación del cociente implica que se puede fijar un $\nu$ estrictamente entre $15/4$ y $753/200$ en §2. La fórmula para $c_{\rm fis}$ no presupone que sea distinto de cero.

---

<a id="capitulo-149"></a>

## [149] El tercer coeficiente físico es estrictamente positivo

No necesitamos calcular las dos partes de la interacción para determinar el signo físico. La ganancia al permitir que se omitan simultáneamente las dos filas admite una fórmula regenerativa. El otro término entra con el signo favorable para esta cota.

### 1. La parte que se puede cobrar contra el máximo privado

Con la definición de [147, (1)] se tiene
$$
       J_*\le J_*^+\le\frac{1}{2+\sqrt3-G_4}
                         \le\frac{1}{3/2+\sqrt3}<0.310,
       \qquad c_{\rm fis}>0.425,                                  \tag{1}
$$
donde $G_4$ es la probabilidad ordinaria definida en §3. En particular el signo del desplazamiento en [148, §3] es estrictamente negativo si $r>0$.

En el funcional de [145] tomemos los tres máximos después del tope inferior $-b$. Para números reales $x,y,z$ se tiene la identidad
$$
 \begin{split}
  &\max(0,x,y,z)+z-\max(x,z)-\max(y,z)\\
  &\qquad=(-\max(x,y,z))_+-(\min(x,y)-z)_+.
 \end{split}                                                       \tag{2}
$$
Basta ordenar $x,y$ y distinguir si $z$ es menor que ambos. El primer sumando de la derecha, que llamaremos $U_b$, sólo es positivo si $G=0$, por lo que el indicador $G\le b$ no lo altera. El segundo sólo puede disminuir la suma. Para $1\le r\le b$ el evento $U_b\ge r$ equivale a que **toda** palabra que recoja alguna marca interior tenga ganancia $\le-r$, antes de truncar. La convención incluye el caso de ninguna palabra disponible.

En cada semieje definimos
$$
     J=P-T_2,\quad m(t)=\min_{\substack{u\le t\\
                          \Delta N_1(u)+\Delta N_2(u)=1}} J(u),
$$
con los órdenes de [147, §1], procesos desde cero y mínimo vacío infinito. Aquí $J$ no incluye ningún desplazamiento. En un salto de $N_2$ el máximo $T_2$ puede realizarse con una marca interior, pues aumenta en uno al leerlo. En un salto de $N_1$ puede usarse el máximo vía $T_1$ cuando éste alcanza al menos el valor anterior de $T_2$. Si el valor anterior es mayor, ya se alcanzaba con alguna letra interior, pues $T_1\ge Q$. En todos los casos el máximo vale para una palabra con alguna marca interior, posiblemente terminada antes del salto que se evalúa. Al acortar el prefijo hasta la última letra interior sólo puede disminuir $P$. A la inversa, toda palabra interior unilateral se estima por $T_2$ al terminar en su marca más lejana. Por [147, (3)] la máxima ganancia unilateral en las dos mitades es por tanto $-m^-(t)$ y $-1-m^+(t)$, respectivamente. Al partir una palabra transversal en cero la suma de ganancias no disminuye. Por consiguiente
$$
      \{U_b(t)\ge r\}=\{m^-(t)\ge r,\ m^+(t)\ge r-1\},
                  \qquad 1\le r\le b .                            \tag{3}
$$
No se exige ninguna condición de orden en esta identidad con nivel privado de comparación cero. Al agregar $\mathcal O(t)$ en la mitad correspondiente y $m(t)\ge0$, se tiene $J\ge0$ hasta $t$. En efecto un aumento de $T_2$ en letra $Q$ sólo ocurre cuando antes $Q=T_1=T_2$, con lo que $Q\le P$ basta en ese salto. Los otros dos aumentos están cubiertos por $m$. A la inversa $J\ge0$ implica $\mathcal O(t)$.

### 2. Retirar los desplazamientos

En la ley de cuatro letras críticas, sea $\mathbf d=(P-T_2,P-T_1,P-Q)$ y
$$
          p_r=\mathbb R_{1,0}\{m(\infty)\ge r\},\qquad p_0=1 .
$$
Para cada $l,r\ge0$ fijos, se tiene
$$
  \lim_{t\to\infty} H_1[l]\,
   \mathbb R_{1,l}\{\mathcal O(t),\ m(t)\ge r\}=p_r.               \tag{4}
$$
Por §1 en el evento de la izquierda la primera coordenada de $\mathbf d$ es no negativa hasta $t$, condición $E_0(t)$ de [146]. En la densidad, multiplicada por $H_1[l]$, queda entonces $H_1(\mathbf d(t)+l\mathbf 1)$. Al reemplazarla por $H_1(\mathbf d(t))$ se paga en la ley libre a lo sumo
$$
   C_l\mathbb E_1[{\bf1}_{E_0(t)}(1+P(t)-Q(t))^2]
                          \le C'_l t^{-1/2}
$$
para $t\ge1$, por el conteo de las tres caras perdidas en [146, §2] y [146, (4)] con $l=0$. El resto es $\mathbb R_{1,0}\{m(t)\ge r\}$ y converge por monotonía. El mismo cálculo da la probabilidad exacta, bajo la transformada crítica iniciada en $(r,r,r)$, de que la primera coordenada no baje nunca de $r$. Es $1/H_1[r]$, tomando $l=r$ y umbral cero para $m$ en (4).

Por (2)–(4), usando independencia entre los semiejes y tomando primero $t\to\infty$ para $b$ fijo,
$$
   H_1[b]H_1[b+1]\,\mathbb E_{1;b} F_b^+(\infty)
                \le\sum_{r=1}^b p_r p_{r-1}.                      \tag{5}
$$
El lado derecho es la contribución exacta de $U_b$ con ambos órdenes exteriores y la misma normalización.

### 3. Regeneración al volver a la diagonal

Bajo las letras libres de probabilidades $1/4$, desde $(0,0,0)$, definimos $G_4$ como la probabilidad de que el primer paso a primera coordenada negativa sea por una letra $Q$. Cuenta las palabras que sobreviven, terminan en $(0,0,0)$ y luego reciben $Q$. Esa letra sólo puede matar por el arrastre de las tres coordenadas empatadas. Como una primera letra $N_1$ o $N_2$ mata inmediatamente, $0\le G_4\le1/2$.

Ponemos $V_0=0,V_1=1,V_{n+1}=4V_n-V_{n-1}$. Entonces
$$
                p_r=(V_{r+1}-G_4 V_r)^{-1},\qquad r\ge0.          \tag{6}
$$
Para $r\ge1$, en el suceso $m(\infty)\ge r$ no se puede usar $N_1$ ni $N_2$ por debajo del nivel $r$ de $J$, porque en ambas letras $J$ no aumenta. La primera subida a $r$ es por tanto en la diagonal. Se produce casi seguramente en ese suceso por [146, (3)], que da además un tiempo finito a partir del cual $J$ permanece en $[r,\infty)$. Cada primera vuelta de $[r,\infty)$ a $r-1$ debe ser por $Q$ y desde $(r,r,r)$, pues las otras letras que podrían hacer bajar $J$ darían $m<r$. En consecuencia la nueva subida a $r$ se realiza otra vez en la diagonal.

En la ley libre, la probabilidad de subir a $r$ desde $(k,k,k)$ con $0\le k\le r$ sin morir ni usar letras interiores es $V_{k+1}/V_{r+1}$. En efecto satisface la ecuación de un paso $4f(k)=f(k+1)+f(k-1)$ con datos $f(-1)=0$ y $f(r)=1$, que determinan la solución. La probabilidad libre de una primera vuelta permitida hasta $r-1$ iniciada en $(r,r,r)$ es $G_4$, por traslación común hasta la salida.

Para cada prefijo legal hasta una subida designada, su probabilidad en la transformada de [146] desde cero es la libre multiplicada por $H_1[r]$. La continuación en $[r,\infty)$ tiene probabilidad $1/H_1[r]$ por §2 y garantiza la condición sobre las letras interiores posteriores. Al exigirla, los casos descompuestos por la última subida son disjuntos. La suma de los prefijos con sus continuaciones da
$$
        p_r=\frac1{V_{r+1}}\sum_{k\ge0}
                    \left(\frac{G_4 V_r}{V_{r+1}}\right)^k ,
$$
como se afirmó. Para $r=0$ la identidad es inmediata.

Si $D_r=V_{r+1}-G_4 V_r$, entonces $V_rD_{r-1}-V_{r-1}D_r=1$ por recurrencia. De aquí
$$
  \sum_{r=1}^b p_r p_{r-1}=\frac{V_b}{D_b}
                     \longrightarrow \frac{1}{2+\sqrt3-G_4}
$$
porque $2+\sqrt3$ es la mayor raíz de $x+x^{-1}=4$. Por (5) y [147, (2)] esto prueba las cotas sobre $J_*^+$.

Con las constantes de [143, §1] basta aritmética racional. Los encierros $1.732050<\sqrt3<1.732051$, $2.236067<\sqrt5<2.236068$, $3.141592<\pi<3.141593$ dan
$$
 \begin{split}
 &0.4562<\kappa<0.4563,\qquad 1.4113<A<1.4114,\qquad 0<B<1.1264,\\
 &c_{\rm ind}>
   3(0.4562)-2(0.4563)^2(1.4114)
         +(0.4562)^3(1.4113)^2-(0.4563)^2(1.1264)>0.735 .
 \end{split}
$$
El encierro de $\pi$ se obtiene, por ejemplo, por la identidad de Machin $\pi/4=4\arctan(1/5)-\arctan(1/239)$, comprobable por la tangente doble dos veces, y la serie alternada hasta grado once con su primera omisión. Por (1) de [148], $c_{\rm fis}>0.735-0.310$. Queda probada (1).

---

<a id="capitulo-150"></a>

## [150] Umbral exacto con dos correcciones al centro libre

La positividad de [149] decide el comportamiento de la normalización de [137] en todas las sucesiones polinómicas de [59].

### 1. Criterio y ventana crítica

Sean $K,\ell\to\infty$, $K\le\ell^\nu$, $1\le\nu<\infty$ fijo, $T=K\ell$, con el campo físico, los dos redondeos, las escalas deterministas equivalentes y el acoplamiento de [59, §§1–2]. Escribimos
$$
 \begin{split}
     \omega&=K^{2/3}\ell^{-5/2}=(K/T^{15/19})^{19/6},\\
     Y^G(z)&=\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_2(z)}{\sigma},\\
     \chi_2(z)&=K(\ell+2\sqrt\ell-v_2(\ell))(t-s)
                                         +(1+\ell^{-1/2})\tau(y-x).
 \end{split}
$$
Para cada compacto $\mathcal C\subset U=\{s<t\}$ se tiene
$$
    \sup_{z\in\mathcal C}\sup_{S\le G\le F}
       \frac{|Y^G(z)-\mathcal L(z)+c_{\rm fis}\omega(t-s)|}{1+\omega}
                         \xrightarrow{\mathbb P}0.                 \tag{1}
$$
Si $\omega\to r<\infty$ se obtiene el paisaje trasladado de [148, §3]. Si $\omega\to\infty$, $Y^G/\omega$ converge uniformemente en probabilidad sobre compactos y perfiles a $-c_{\rm fis}(t-s)$. En particular en todo compacto no vacío el supremo de $Y^G$ sobre ese compacto y todos los perfiles tiende a $-\infty$ en probabilidad, tomando valores finitos con probabilidad tendiente a uno.

En una altura sean $k,\ell=t/k\to\infty$ y $k\le\ell^\nu$ con el mismo convenio, usando $k$ en vez de $K$ en $\omega$. Para todos los perfiles aparece el mismo desplazamiento en la ley puntual
$$
 Y_{\rm pt}^G=\frac{h_G(t,k)-t-2\sqrt{tk}+k v_2(\ell)}
                              {\sqrt t\,k^{-1/6}} .
$$
Si $\omega\to r<\infty$, la ley límite es $\mathrm{TW}_{\rm GUE}-c_{\rm fis}r$. Si $\omega\to\infty$, $\sup_G|Y_{\rm pt}^G/\omega+c_{\rm fis}|\to0$ en probabilidad.

Por tanto para la ley puntual sin desplazamiento es necesario y suficiente $k=o(t^{15/19})$. Para la convergencia del campo al paisaje sin desplazamiento es necesario y suficiente $K=o(T^{15/19})$, incluso si sólo se pide convergencia en ley tras la interpolación de [59]. Se admiten elecciones medibles según los relojes. En particular el exponente $15/19$ del centro de dos términos es óptimo.

### 2. Demostración

En (1), al retirar el error respecto del centro físico de [59], basta controlar
$$
 \frac{K(v_2(\ell)-v(\ell))}{\sigma}+c_{\rm fis}\omega,\qquad
           (b_\ell-1-\ell^{-1/2})\tau/\sigma
$$
divididos por $1+\omega$. El primero es $o(\omega)$ antes de la división por [148, (2)] y el equivalente de $\sigma$. El segundo tiene módulo $O(K^{1/3}\ell^{-3/2})=O(\sqrt\omega\,\ell^{-1/4})$ por [115, (2)]. Como $|t-s|$ e $|y-x|$ son acotados en el compacto, esto y [59, (2)] dan (1). La norma del paisaje sobre un compacto es tensa por continuidad. Si $\omega\to\infty$, se usa además [149, (1)] y que $\min_\mathcal C(t-s)>0$ en un compacto no vacío.

Para una altura sólo interviene el primero de los dos términos con $\sigma=\sqrt\ell\, k^{1/3}$ y $K=k$. La altura centrada físicamente es asintóticamente tensa después de la normalización, simultáneamente para todos los perfiles, contando como fallo la posible falta de finitud de la semilla a índice finito, por el encierro de [59, (3)]. El mismo argumento da ambas conclusiones puntuales. En las interpolaciones multilineales con el convenio de ceros de [59] se usa (1) en un compacto agrandado. Los coeficientes de interpolación son convexos, la parte afín se reproduce exactamente y el error de interpolar el paisaje tiende a cero por continuidad uniforme en ese compacto. Los vértices allí tienen datos válidos y finitos en el acierto simultáneo de [59].

Por último, si el cociente $\omega$ no tiende a cero hay una subsucesión en la que converge en $(0,\infty]$. Si el límite es infinito se pierde la tensión, y si es finito y positivo se obtiene una traslación no nula, por [149]. Una probabilidad en la recta no puede ser invariante por tal traslación, como se ve particionando en intervalos semiabiertos de amplitud igual al módulo de la traslación. Para el campo basta evaluar en $(0,0;0,1)$. Esto prueba las dos necesidades.

---

<a id="capitulo-151"></a>

## [151] Correlación de los costos con relojes en ambos exteriores

Ampliamos el test de [134, (1)] a los relojes alejados en los dos sentidos. Luego sumamos a distintas distancias antes de imponer las visitas en todo un intervalo. En cada fibra sólo se fija la información que es idéntica en todas las realizaciones pertinentes de esa fibra.

### 1. Enunciado

Tomamos la ley determinista de [133, §1], con $M$ filas, tiempo $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^P$, y $J$ un intervalo de $H$ filas, con márgenes $\ge c_0M$. Sean $c,c_0,P,c_1,c_2,\zeta>0$ fijos. Suponemos
$$
   \ell^{c_1}\le H\le\min(M\ell^{-c_2},\ell^{2-\zeta}).
$$
Sean $l<\min J$ y $g>\max J$ filas deterministas. El test $Y$, de módulo $\le1$, es medible respecto de **todos los relojes de las filas $\le l$ y $\ge g$** en el intervalo total. Usamos la canónica inferior, último cruce en cada frontera, $V_J$ su duración en $J$, $D_J$ la pérdida por las visitas en $J$ impuestas en la caja entera con el cero conjunto en inviabilidad. Con $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $p'=dp/d\lambda$, $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$ y $\kappa_D$ de [03, (7)], se tiene
$$
  \left|\mathbb E\!\left[Y\left(
       D_J-\kappa_D p H-\kappa_D p'(V_J-\lambda H)
                         \right)\right]\right|
     \le C_\epsilon \ell^\epsilon q_H(H^{-2/3}+\ell^{-5/6}) .      \tag{1}
$$
No hace falta una separación de potencia de $l,g$ respecto de $J$. Conviene distinguir esta cota de la que tendría un test que pudiera leer marcas de $J$.

### 2. El conteo de omisiones con dos exteriores

En [133, (1)] usamos un intervalo $I$ de $h_I\le\ell^{3/2}$ filas y un retardo $r\le h_I$ que crece como potencia, con
$$
         l+r\le\min I,\qquad g-r\ge\max I,\qquad r\le c_0M/4 .
$$
Probaremos
$$
 \left|\mathbb E\big[Y\{N_I-p h_I-p'(V_I-\lambda h_I)\}\big]\right|
              \le C_\epsilon\ell^\epsilon q_{h_I} r^{-2/3}.        \tag{2}
$$

Fijemos $h\in I$ y el tiempo $z$ del pivote de [132]. Conservamos la fibra $\mathcal F_n$ y añadimos al test exterior $\mathcal G_n$ la identidad de los relojes desde $g$ inclusive en la parte de la fibra que cumple [132, (3)]. Se trata de la misma condición sobre la lista finita de alternativas de los tableaux, y no de un condicionamiento adicional sobre la alternativa realizada. La familia de informaciones $\mathcal F_n$ no cambia.

Veamos por qué [132, (8)] subsiste con este test. Los terminales variables en el pasado y en el futuro se limitan a las filas físicas $h+1,\ldots,h+n-1$. Como $n\le r^{2/3}\ell^{-\rho}$ con $\rho>0$, en el pasado se conocen por inversión todos los relojes desde $g$ ya que sólo se necesitan terminales con índice $\ge g-1\ge h+n$. En el futuro, se invierte en el orden de filas reflejado, con $C_i$ en vez de $A_i$. Los relojes desde $g$ se conocen a partir del perfil temporal completo desde $g$ y de los datos de inversión de terminales fijos de esas filas. Si esos relojes difieren entre dos alternativas con [132, (3)], sus perfiles desde $g$ difieren en algún corte.

En [132, (2)] reflejado, la opción de terminal variable en $i$, $h+1\le i\le h+n-1$, incluye la última fila expulsada de índice físico $i-1$. Como en [132, §2], en la realización ensayada una opción así está a distancia a lo sumo $2H_1$ del mínimo pues $|C_i-C'_i|\le2H_1$ entre las dos alternativas, $H_1=K_1D\sqrt n$. En consecuencia en la duplicación desde $g$ hasta $i-1$ la brecha en el extremo de la palabra futura, en tiempo físico $z$, es
$$
  G^{\rm ref}_{i-1}(z)\le C_{i-1}-C_i+2H_1\le D+4H_1.
$$
En efecto el término que se resta de $C_{i-1}$ en la brecha es el máximo del perfil desde $g$ más la longitud de las expulsadas $g-1,\ldots,i-1$ desde el corte hasta el final de la lectura, y la opción anterior da al menos $C_i-2H_1$ en ese máximo.

Por [124, §3] y Greene, como en [132, (4)], hay en el futuro dos cadenas de peso $\ge C_{i-1}-5H_1$ disjuntas en marcas desde $i-1$ hasta $g-1$. A ambas se les antepone un mismo prefijo hasta $i-2$ en el tiempo $z$. La regularidad [132, (6)], que incluye el índice $h-1$, da $A_{i-2}+C_{i-1}\ge L-1-D-2H_1$ por el pivote. Cada déficit es $\le10H_1$. La frontera $i-2$ está a distancia $\le2n+2$ de $h$ y la disjunción a su derecha abarca al menos $r'=\lfloor r/2\rfloor$ filas, pues $g-i+1\ge r-n+2$. Por tanto el fallo del test nuevo implica $\mathcal A_{h,n,r'}$ de [131, §2], también en la realización original si se cumplen sus regularidades. Para los fallos anteriores se reduce asimismo la longitud de disjunción a $r'$.

Usamos los radios de [133, §§2–3] con $r'$ en vez de $r$. Acabamos de probar la inclusión necesaria para [133, (2)] y se aplican [131, (2)–(3)] a la misma disyunción de lados que allí. El precio de los fallos se integra antes de elegir los relojes de prueba. En el mayor radio bueno el test $Y$ vale lo mismo en la parte de la fibra con [132, (3)] por las dos condiciones de identidad. Se lo prolonga con módulo uno a lo sumo exactamente como en [133, §3], luego se promedia en la fibra entera. Por ello [133, (3)–(4)] conserva su cota. El regreso de Mecke no altera el test porque la fila de la marca insertada está entre $h$ y $h+n_0<g$ y es $>l$. Los errores terminales en [133, §4] son en primera media y no usan la ley condicional dado el test. Queda (2).

### 3. Costo individual

Para cada $i$ con $l+r\le i\le g-r$ dentro de $I$ se tiene
$$
       |\mathbb E[(c_i-\kappa_D{\bf1}_{O_i})Y]|
                        \le C_\epsilon\ell^\epsilon/(\ell s_r).    \tag{3}
$$
Explicamos la modificación de [134, (2)]. En la desintegración temporal de [04, §3] con la fila $i$ omitida imponemos al elegir el radio bueno el test (F) en **ambas** caras. Se toma $m=\lfloor r/4\rfloor$ en las dos, con el ajuste entero permitido en [134, §1]. En la cara de $A$ se lee hasta $i-1-m\ge l$ y en la de $C$ se lee desde $i+1+m\le g$. La segunda aplicación de la fórmula de inversión es en los órdenes invertidos. Para esta lectura de relojes no se necesita trasladar el desempate de la canónica a la canónica inferior reflejada. Sólo se usa que el perfil recuperado fuera de la ventana queda fijo al poder omitir del ínfimo todos los instantes interiores. La unidad del salto privado en el centro se conserva en los datos.

Las letras expulsadas y los terminales de ambas caras ya están en los datos anidados de [04, §3]. Al fallar el nuevo test (F) en la cara derecha, la última prueba de esa sección reflejada da dos cadenas disjuntas en el tercio central de las primeras $m$ filas posteriores a $i$. Se completan por el mismo prefijo de la cara izquierda y se usa en $O_i$ la cancelación de pendientes de $A+C$ en torno a $s$, con error $K\sqrt W$ para radio temporal $W$ y una unidad en la caída. Es el mismo suceso geométrico de [04, (R2)–(R3)] al otro lado. En esas dos cotas se autoriza una banda a uno u otro lado, con el test canónico local de la omisión y, si las anclas existen, la sustitución entre ellas. No se usa un test exterior en dichas probabilidades y se mantienen la orientación de $O_i$ y su media originales. Se suman las dos posibilidades en el precio del fallo de (F). Las estimaciones de pisos y retornos de [20, (4)–(5)] son ya para las dos caras. Esto conserva el cálculo por radio y la contribución cuando no hubo ninguno admisible de [20, §2], con los márgenes y la extensión a retardos inferiores a $\ell$ de [134, §1]. Queda (3).

### 4. Descomposición por distancia al exterior

Para $I$ como en §2, de (2)–(3) se sigue
$$
 \left|\mathbb E\!\left[Y\left(
      \sum_{i\in I}c_i-\kappa_D p h_I-\kappa_D p'(V_I-\lambda h_I)
                             \right)\right]\right|
      \le C_\epsilon\ell^\epsilon q_{h_I}r^{-2/3}.                 \tag{4}
$$
En efecto $r\le h_I\le\ell^{3/2}$ implica $1/s_r\le r^{-2/3}$. En la suma de las filas se paga el término de duración una sola vez, con el mismo $Y$.

Sea $h_0=\lceil\ell^{c_1/4}\rceil$. Dividimos $J$ en dos mitades lo más iguales posible. Desde el borde exterior de cada mitad separamos primero $h_0$ filas, luego $h_0,2h_0,4h_0,\ldots$ filas, agregando al último bloque entero lo que sobre de la mitad. Para $\ell$ grande quedan varios bloques en cada mitad. Cada bloque después del inicial está a distancia al menos un tercio de su tamaño de ambos exteriores. Si su tamaño $h$ excede de $L_0=\lfloor\ell^{3/2}\rfloor$, lo subdividimos en $\lceil h/L_0\rceil$ piezas lo más iguales posible, de longitudes entre $L_0/3$ y $L_0$. En cada pieza, o en el bloque sin dividir, podemos usar (4) con $r=\lfloor h_I/4\rfloor$. La pérdida sumada por los bloques de tamaño $\le L_0$ es $\le C_\epsilon\ell^\epsilon H^{1/3}/\ell$ por suma geométrica. En los mayores es $\le C_\epsilon\ell^\epsilon q_H\ell^{-1}$.

En los bloques iniciales usamos $c_i\le K{\bf1}_{O_i}$ salvo fallo arbitrario, $\Pr(O_i)\le K/\ell$ y $|V_I-\lambda h_I|\le K\ell h_I$ por [01, §5] y [08, (2)]. Como $|p'|\le C/\ell^2$, esto cuesta $\le K h_0/\ell\le K' H^{1/3}/\ell$. Las excepciones son integrables por momentos del total. Las duraciones son aditivas con los cortes de la misma canónica. Así obtenemos (1) con $\sum_{i\in J}c_i$ en lugar de $D_J$. El precio en primera media del cambio a $D_J$ es $\le C_\epsilon\ell^\epsilon q_H\ell^{-5/6}$ por [128, (3)] en la extensión de [138, §1]. Esto prueba (1).

---

<a id="capitulo-152"></a>

## [152] Seleccionar los nodos de desplazamiento con los dos exteriores

El factor $s_M$ en los momentos de la suma de [125] refleja el ancho del corredor de la raíz. Para la media de la diferencia mixta se puede usar $s_H$, a la escala del grupo de visitas que se retira. La selección se hace antes de aprovechar [151] y queda fija en la fibra de cada nodo al que se aplica el cambio de medida.

### 1. Enunciado

Sean los datos de [134, §2] para $A=A_1$ y $J=B_1$, $A_0=B_0=\varnothing$, con la extensión de [138, §1]. Es decir, la raíz determinista tiene $M\ge\ell^{1+c}$ filas de Poisson de tasa uno, $M\le\ell^P$, tiempo $M\lambda$ y $\lambda\asymp\ell$. Los intervalos $A,J$ tienen tamaños entre $H/4$ y $H$, márgenes $\ge c_0 M$ y hay $m$ filas libres a ambos lados de la frontera $f$ que los separa, con $A$ a la izquierda. Exigimos
$$
  \ell^{c_1}\le m\le H/4,\qquad m\le\ell^{6/5},\qquad
  H\le\min(\ell^{2-\zeta},M\ell^{-c_2}),\qquad
  \max J-f\le C_0 H ,
$$
con exponentes y constantes positivos fijos. Usamos $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $q_h=h/\ell$, $D=\sqrt\lambda$ y los presupuestos de [126, §§1 y 4] y [138, §1], en particular para algún $\eta>0$,
$$
          1\le b\le B\le d\ell^{-\eta},\qquad d\le s_m\ell^{-\eta}.
$$
Si $H\le\ell$, usamos los cargos nulos y $b=B=\lceil\ell^\xi\rceil$ con $0<\xi<1/4$ y $D\ell^\eta\le d$ de [136]. En ambos casos los cargos de los conjuntos vacíos son nulos. Escribamos $Q_H=\min(1,q_H)$.

Con el convenio de cero en inviabilidad de la raíz, para todo $\epsilon>0$,
$$
 \begin{split}
 |\mathbb E\delta(A,J)|\le C_\epsilon\ell^\epsilon
  \bigg[ &\frac{b s_H}{d^2} q_H(H^{-2/3}+\ell^{-5/6})\\
         &+\frac{b^2}{s_m} Q_H^2
              \left\{\left(\frac d{s_m}\right)^4+\frac{b s_H}{d^2}\right\}
                 + q_H Q_H H^{-1/3} b/s_m\bigg] .                  \end{split}\tag{1}
$$
El primer término emplea a la vez la selección de nodos y la suma a diferentes distancias de [151]. El resultado concierne al módulo de la media.

### 2. Una lista calculada sin las filas del grupo derecho

En la notación de [126] tomamos $p=\max J-f$ y $T=M\lambda$, de modo que $H/4\le p\le C_0H$. Retiramos las $p$ filas posteriores a $f$ y adelantamos la cara restante en $p\lambda$. En $[0,T-p\lambda]$ el perfil a maximizar es
$$
           R(x)=C(x)+F^{\rm ext}(x+p\lambda),
$$
donde $F^{\rm ext}$ es el libre posterior a $f+p$ hasta el tiempo $T$. El máximo es $\bar L$ en una raíz de $M-p$ filas de pendiente $\lambda$. Los dos márgenes de la frontera son macroscópicos. El test sólo usa los relojes de las primeras $f$ filas y de las posteriores a $f+p$.

Simultáneamente para cada corte relevante $x$ de la raíz completa, donde $C(x)+F(x)\ge L-20b$, se cumple salvo fallo arbitrario
$$
             |x-f\lambda|\le K w_M,\qquad R(x)\ge\bar L-K s_H.    \tag{2}
$$
En efecto, como en [12, (6)], con $K$ polilogarítmico, la duración de las $p$ filas después de ese corte en una cadena testigo es $p\lambda+u$, $|u|\le K w_H$, por [08, (2)] pues $b=o(s_m)$. La misma cota en las caras de tamaño proporcional a $M$ da el corredor. Los pesos libres en esas $p$ filas y duraciones son
$$
            p(\lambda+2D)+(1+1/D)u+O(Ks_H)
$$
por las colas simultáneas y Taylor en la duración comparable. En $F^{\rm ext}$ ese incremento temporal contribuye $-(1+1/D)u+O(Ks_H)$ por [07, (MC3)] en el corredor ampliado. Al comparar con la cadena obtenida del máximo de $R$ usando las $p$ filas a duración exacta $p\lambda$ resulta (2), con ambos lados en cada corte. En esa concatenación se puede usar el libre con los dos extremos excluidos en las $p$ filas, lo que sólo cuesta a lo sumo dos. Todos los cortes usados caben en los dominios por los márgenes y las mismas cotas de duración.

Consideremos la malla de nodos $x_j$ e intervalos $I_j$ de [126, §2], de paso $d^2$, y dos particiones auxiliares con orígenes deterministas de celdas de longitud $w_H$ trasladadas entre sí por $w_H/2$. En cada partición tomamos las celdas que intersectan un corredor fijo $|x-f\lambda|\le K_{\rm aux}w_M$ con $K_{\rm aux}$ mayor que el prefactor del corredor original, suficientemente grande para contener los nodos y todos los máximos de $R$ en la regularidad. Se incluyen ambos extremos de esas celdas interiores a la duración reducida. Asignamos cada nodo a una sola de las dos particiones y a una celda en la que esté dentro de la mitad central. Se resuelven los empates en favor de la primera partición. Los nodos asignados a cada celda son consecutivos. Para cada uno, $I_j$ está estrictamente dentro de la celda, por $d^2/w_H\le\ell^{-2\eta}$.

En cada partición por separado seleccionamos una celda si en su extremo izquierdo $R$ dista a lo sumo $K_1s_H$ del máximo de $R$ en los puntos de división de **esa partición** en el corredor, incluyendo todos los extremos de las celdas consideradas. Aquí $K_1$ es un polilogaritmo prefijado suficientemente grande. Sea $e_j^\circ$ el indicador para la celda asignada a $j$. Se verifican tres propiedades.

1. Si $I_j$ contiene un corte relevante, $e_j^\circ=1$ en la regularidad. En efecto por [07, (MC3)] en las dos caras, la oscilación de $R$ en una celda de cada partición es $\le K s_H$, por cancelación de las pendientes. Se usa (2).
2. El número de celdas seleccionadas en las dos particiones es $\le\ell^\alpha$ con fallo de potencia arbitraria, para cada $\alpha>0$. Por el mismo módulo y el corredor del máximo de $R$, todo extremo izquierdo seleccionado satisface $R\ge\bar L-K_2s_H$. Tomamos $\omega>0$ menor que $\min(c_2/4,\alpha/4)$ y cubrimos la duración reducida por celdas de ancho $w_H\ell^\omega\le w_{M-p}$. Por [119, (3)] con umbral $K_2s_H$ en esa caja, el número de estas celdas que contienen un extremo así es $\le\ell^{\alpha/2}$ con fallo arbitrario, por momentos de todo orden. En cada una hay $\le C\ell^\omega$ extremos.
3. En la desintegración de [125, §3] para el nodo $j$, el indicador $e_j^\circ$ es constante dados el exterior de $C$ en $I_j$, los terminales y los datos de la cara derecha. En efecto los puntos de la partición usada para **ese** indicador son exteriores a $I_j$. No se pide que estén fijos los indicadores de los demás nodos.

### 3. La suma seleccionada

Para los pesos de [125, (3)] del desplazamiento $g_1$ de [126], ponemos
$$
                \widehat S_u=\sum_{j\le u}e_j^\circ W_j.
$$
Para todo $\alpha>0$, salvo fallo arbitrario,
$$
                  \max_{u\le N}|\widehat S_u|
                  \le C_\alpha\ell^\alpha b s_H/d^2.               \tag{3}
$$
En efecto por [125, (5)] y Markov con potencias suficientemente grandes se acota la suma **sin** los indicadores en cada segmento de índices de longitud $\le 2+w_H/d^2$ por $C\ell^{\alpha/3}b s_H/d^2$, simultáneamente por unión polinómica. Aplicamos luego la propiedad 2 con $\alpha/3$. Cada celda aporta un segmento, recortado eventualmente en $u$. No se están estimando los momentos de los pesos condicionados en la selección.

Para el cambio de [125, (4)] multiplicamos ambos integrandos por $e_j^\circ$ en el término $j$. La comparación condicional y la cota de la media de $W_j$ de [125, §3] siguen valiendo, por la propiedad 3. De ahí también $|\mathbb E\widehat S_N|\le C_A\ell^{-A}$ para todo $A$. El indicador se calcula en la trayectoria original. En particular no se requiere que la lista se conserve si se alteran todos los nodos simultáneamente.

Repetimos entonces [126, §3]. En (6) de esa nota se puede insertar $e_j^\circ$ en la suma de los cambios de lectura, porque en la regularidad cada diferencia $\Psi_{j-1}-\Psi_j$ no nula requiere un corte relevante en $I_j$. La pérdida por nodos malos es la de [130, §6] para $H>\ell$ y la de [136, §3] si $H\le\ell$. En ambos casos, con pérdida arbitraria, es
$$
               \frac{b^2}{s_m}Q_H^2(d/s_m)^4 .
$$

Al usar el cambio de cada nodo y reemplazar las lecturas por la inicial, se tiene la identidad
$$
 \sum_j e_j^\circ W_j(\Psi_{j-1}-\Psi_0)=
       \sum_{k=1}^{N-1}(\widehat S_N-\widehat S_k)(\Psi_k-\Psi_{k-1}).
$$
Hay a lo sumo $\ell^\alpha$ diferencias no nulas salvo fallo arbitrario, cada una de módulo $\le2b$, por [119, (3)] a ancho $d^2$ y la detección de [126]. Su existencia exige $\mathcal E$ de [126, §2] y, para $H\le\ell$, también $Z_0(20b)$ y $Z_R$ de [136, §3]. Se usa [119, (2)] o [136, (4)] con $\iota=0$ y (3) de aquí. Resulta el precio
$$
                    \frac{b^2}{s_m}Q_H^2\frac{b s_H}{d^2}
$$
con pérdida arbitraria. Los errores en las excepciones se pueden tomar de potencia arbitraria porque todos los pesos, topes y números de operaciones son de tamaño polinómico. El cambio correspondiente a $A_0$ es nulo.

### 4. Ensayar el costo y la duración

Queda por estimar $\mathbb E[\widehat S_N\Psi_0]$ con $2\Psi_0=D_J-e_1$ en la regularidad y con $e_1$ el cargo determinista de [126, §1]. Por la media de la suma seleccionada podemos restar cualquier constante de tamaño polinómico, con error arbitrario. Al restar el término de duración se tiene, para todo $\alpha>0$,
$$
 \left|\mathbb E[\widehat S_N(V_J-\lambda |J|)]\right|
                 \le C_\alpha\ell^\alpha w_H Q_H b/s_m .           \tag{4}
$$

En efecto, en la identidad de [134, §2] con sólo el desplazamiento del nodo $j$ y $\Theta$ la duración centrada y truncada, se incluye el indicador $e_j^\circ$ por la propiedad 3. El cambio sólo puede detectarse en el suceso de [134, §2], y cuando $H\le\ell$ se conserva $Z_0(20b)$ como en [136, §3]. La suma de las cotas de módulos de los cambios no aumenta al incluir el indicador y se obtiene (4) por [134, (3)] con el factor de [136] en el segundo caso. Esto utiliza la activación para estimar los cambios de lectura, sin condicionarlos en su presencia. Como $|p'|\le C\ell^{-2}$ y $\kappa_D$ está acotado, (4) produce el último término de (1).

Por construcción, $\widehat S_N$ sólo lee relojes hasta $f$ y desde $f+p+1$ inclusive. Truncando en (3) y dividiendo por el tope se obtiene un test permitido por [151, (1)] con $l=f$, $g=f+p+1$. Los márgenes de potencia para el tamaño de $J$ se conservan reduciendo $c_1$ si es necesario. Como $|J|\asymp H$, se obtiene el primer término de (1), con pérdida arbitraria, para el producto con
$$
             D_J-\kappa_D p(\lambda)|J|
                        -\kappa_D p'(\lambda)(V_J-\lambda |J|).
$$
Aquí $p(\lambda)=(1+\sqrt\lambda)^{-2}$ se distingue del entero $p$ de §2. Después de fijar las pérdidas menores que $\epsilon$ se combinan las cotas y queda (1).

---

<a id="capitulo-153"></a>

## [153] Comparar las palabras de la pareja a una escala por vez

Reforzamos [147, (2)]. En la comparación de las tasas de las cuatro letras se explota que una diferencia entre dos horizontes necesita un retorno al más corto. Antes del cambio de ley se controla la ganancia privada por la raíz de la separación de las llegadas.

### 1. Resultado

En las condiciones de [147, §1], con las constantes críticas de [147, (1)], se tiene para cada $\epsilon>0$
$$
 \begin{split}
      |J_b-J_*| &\le C_\epsilon b^{-1+\epsilon},\\
   |\lambda^2\mathbb E_M Z_i-J_*| &\le C_\epsilon\lambda^{-1/18+\epsilon}.
 \end{split}                                                       \tag{1}
$$
Vale también para los dos signos por separado en el sentido de esa nota. El segundo resultado se refiere a toda raíz determinista $\lambda^{1.54}\le M\le\lambda^P$ para cualquier $P$ fijo y márgenes proporcionales. Los procesos de [145]–[147] se usan con $\ell=\lambda$.

### 2. Empalmes con las cuentas centradas

Para $\eta$ pequeño fijo, $0<\eta<1/18$, usamos
$$
        L_0=\lambda^{1/9-2\eta},\qquad
                    \lambda^{1/18}\le b\le3\lambda^{1/18}
$$
con $b$ entero. La truncación [145, (3)] sigue valiendo con error $C_{\epsilon,\eta}\lambda^{-2-1/18+\eta+\epsilon}$. Para justificarlo, los costos de las excepciones y el caso $Z_i>0$ no cambian. Para $Z_i<0$ tomamos $u,v$ de esa prueba y aplicamos [141, (2)] al nuevo valor de $L_0$. Resta ver que en el caso $|u-v|=h<L_0$ se tiene
$$
                            G\le K(1+\sqrt h) .                    \tag{2}
$$

Si $u<v$, el costo $p$ de las últimas marcas de $X$ retiradas en el primer empalme de [145, §1] es a lo sumo $h+K(1+\sqrt h)$ por las cuentas simultáneas de Poisson en la fila $i$. El análogo $q$ en la fila $j$ cumple la misma desigualdad. Ahora se conserva el término
$$
    L^\circ-A(u-)-C(v-)
      \ge C(u-)-C(v-)\ge(1+1/D)h-K(1+\sqrt h)
$$
por [07, (MC3)] en la cara derecha en el corredor de esos tiempos, $D=\sqrt\lambda$. Esto da $x\le K(1+\sqrt h)$ cuando $k_X>p$ pues $z<y$, e $y\le K(1+\sqrt h)$ cuando $k_Y>q$ pues $z<x$. Cuando $k_X=p$, llamemos $u'$ a la primera marca de $i$ en $X$. Está en $[u,v)$ y
$$
  x\le N_i[u',v)-[C(u'-)-C(v-)]\le K(1+\sqrt h).
$$
Análogamente, cuando $k_Y=q$ tomamos la última marca $v'$ de $j$ en $Y$, en $[u,v)$, y
$$
  y\le N_j[u,v']-[C(u-)-C(v')]\le K(1+\sqrt h).
$$
En ambos casos las diferencias se acotan en su propia longitud y se incluyen los lados de los saltos. En el caso $v<u$ agregamos al empalme de [145, §1] todas las marcas de la fila $i$ entre $v$ y $u$. Puesto que en él se abandonó el sufijo de $X$ y $Y$ tiene su primera marca de $j$ en $u$, esto es compatible. Como $z<x,y$,
$$
       \max(x,y)
          \le C(v-)-C(u-)-N_i(v,u)
          \le h/D+K(1+\sqrt h)\le K'(1+\sqrt h).
$$
La última desigualdad usa $h\le\lambda$. Las cuentas de cada fila son en los relojes originales y la regularidad se pide antes de elegir las cadenas. Así resulta (2). Para $\lambda$ grande $K(1+\sqrt{L_0})<b$.

El argumento de [145, §2] recorta y pasa a la ley armónica con precios de variación total que se multiplican por $4b$. Como $b\le3\lambda^{1/18}$, se conserva el error $O(\lambda^{-8})$ allí. Por tanto en la raíz de $N=\lceil\lambda^{120}\rceil$ filas, con $i_0=\lfloor N/2\rfloor$ y $U=\lambda^{20}$, se tiene
$$
 \left|\mathbb E_N Z_{i_0}-\mathbb E_*\Psi_b(U)\right|
                  \le C_\epsilon\lambda^{-2-1/18+\epsilon},        \tag{3}
$$
eligiendo $\eta$ y la pérdida anterior menores que $\epsilon/3$.

### 3. Comparación telescópica

Sean $\mu=1+1/D$, $q=\mu^{-1}$. Para $r$ en $[(b+1)^2,\lambda]$, la razón de las densidades de los prefijos bajo $\mathbb E_{\mu;b}$ y $\mathbb E_{1;b}$ en las dos mitades satisface
$$
                |L_r-1|\le K\sqrt{r/\lambda}
             \qquad\text{si }r\le \lambda^{1-\alpha}               \tag{4}
$$
para $\alpha>0$ fijo, salvo excepción de potencia arbitraria en ambas leyes. En efecto basta variar la prueba de [146, (7)]. En cada semieje los contadores $P,Q$ están a distancia $\le K\sqrt r$ de $r$, por Chernoff en las dos leyes libres y la densidad de grado polinómico. El logaritmo de cada cociente de masas libres tiene módulo $O(K\sqrt{r/\lambda}+r/\lambda)$. El logaritmo del cociente de funciones armónicas está acotado en módulo por $K\sqrt{r/\lambda}$ porque la mayor holgura es $\le K\sqrt r$, y lo mismo para el estado inicial. Son los mismos prefijos vivos en ambos casos. El control del logaritmo implica (4) con una posible ampliación de $K$ para $\lambda$ grande.

Fijemos $0<\alpha<1/3$ y $W=\lambda^{1-\alpha}$. Desde $r_0=(b+1)^2$ se duplican los radios hasta $W$, recortando el último paso. En el primer radio comparamos las esperanzas de $F_b(r_0)$ con error $\le K b^2/\sqrt\lambda$ por (4) y el tope $4b$. Para un par sucesivo $r\le r'\le2r$ usamos (4) en el radio mayor y [147, (5)] en el menor, lo que da
$$
 \begin{split}
 &\left|(\mathbb E_{\mu;b}-\mathbb E_{1;b})
                         [F_b(r')-F_b(r)]\right|\\
 &\qquad \le K\sqrt{r'/\lambda}\ \mathbb E_{1;b}|F_b(r')-F_b(r)|
                 +O_A(\lambda^{-A})
            \le K' b^2/\sqrt\lambda .
 \end{split}
$$
En los complementos de (4) se han usado las cotas de probabilidad de excepción en ambas leyes. Sumamos los radios y aplicamos [147, (5)] desde $W$ hasta $U$ en la primera ley y hasta infinito en la segunda. Resulta
$$
      |\mathbb E_{\mu;b} F_b(U)-\mathbb E_{1;b}F_b(\infty)|
                     \le K b^2\lambda^{-(1-\alpha)/2}.
$$
En [147, (7)] el error de normalización se controla como allí por $Cb^8/\sqrt\lambda+Cb\lambda^{-6}$ después de multiplicar por $\lambda^2$, pues $b+1\le D$. Con $b^8\le C\lambda^{4/9}$, al tomar $\alpha$ arbitrariamente pequeño obtenemos
$$
           |\lambda^2\mathbb E_*\Psi_b(U)-J_b|
                          \le C_\epsilon\lambda^{-1/18+\epsilon}.  \tag{5}
$$

### 4. Conclusión

En (3) y (5) se puede usar la misma altura $N$ para los enteros de $[B,2B]$ con $\lambda=B^{18}$. Con pérdidas pequeñas a voluntad, todos los $J_b$ de ese intervalo se aproximan por un mismo número con error $O_\epsilon(B^{-1+\epsilon})$. Sumando a partir de $B$ por duplicaciones y usando la existencia de [147, (1)] se obtiene la primera línea de (1). Al tomar $b=\lceil\lambda^{1/18}\rceil$ en (3) y (5) se sigue la segunda línea para $N$. El precio de [144, (1)] con $r=\lceil\lambda^{9/8}\rceil$, una vez multiplicado por $\lambda^2$, es $O_\epsilon(\lambda^{-83/600+\epsilon})$ para todas las alturas anunciadas. Es absorbible. El razonamiento para cada signo de [147, §4] se conserva en los empalmes y en la comparación de radios, pues los cambios de las partes positiva y negativa están acotados por el módulo del cambio de todo el funcional.

---

<a id="capitulo-154"></a>

## [154] Tres correcciones hasta el exponente 23/29

Usamos la selección por las dos particiones de [152] y la comparación por radios de [153]. El error de las filas no sucesivas dentro de cada hoja queda estrictamente por debajo del error de la comparación de leyes locales.

### 1. Estimación de todas las escalas superiores a las hojas

Mantenemos la ley de [140] con los siguientes parámetros nuevos. Para $1/5<\Gamma<2/9$ fijo elegimos $0<\theta<\min(1/100,(2/9-\Gamma)/10)$ y ponemos
$$
 \begin{split}
   \delta&=\Gamma-1/6,\quad \alpha=3\Gamma,\quad\tau=\alpha+\theta,\\
   M&=\lceil\ell^{1+\tau}\rceil,\quad
   R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
   H_0=2^{\lfloor(\log_2\ell)/4\rfloor}.
 \end{split}
$$
Elegimos $\lambda=\ell$, con $U$ determinista de $R$ filas, márgenes $\ge M/5$ en la raíz de duración $M\lambda$. Todos los costos, también en las hojas, usan la raíz entera. Sea $\mathcal Q$ la partición en hojas de $H_0$ filas y $\Delta_M(I)=\mathbb E D_I-\sum_{i\in I}\mathbb E c_i$ como en [140]. Se tiene
$$
      \left|v(\lambda)-\kappa_Dp(\lambda)-
                         R^{-1}\sum_{Q\in\mathcal Q}\Delta_M(Q)\right|
                         \le C_{\epsilon,\Gamma}\ell^{-2-\delta+\epsilon}
                                                                    \tag{1}
$$
para todo $\epsilon>0$, tomando $\theta$ fijo según $\Gamma$, $D=\sqrt\lambda$, $p(\lambda)=(1+D)^{-2}$.

En un padre de tamaño $H>H_0$, con hijos $A,B$, sean $x=\log_\ell H-1$, $p=\max(x,0)/2$, $u=\min(x,0)$. El $p$ sin argumento designa un exponente. Como en [140, (2)] necesitamos
$$
       |\mathbb E\delta(A,B)|\le C_{\epsilon,\Gamma}\ell^\epsilon
                                    q_H\ell^{-5/6-\Gamma},
                           \qquad q_H=H/\ell .                    \tag{2}
$$
Se distinguen aquí la función $\delta$ de [117, (1)] y el exponente $\delta$. En la esquina de [129, (3)] de anchura $l$ usamos [138, §2] con $\zeta=1/4$, pues $H\le\ell^{5/3}$. Como en [140, §2], el precio hasta distancia $\ell^\delta$ y desde allí se acota, respectivamente, con pérdida arbitraria, por
$$
       \ell^{-2+2\delta},\qquad \ell^p l^{5/3}\ell^{-5/2}.
$$
La primera cota usa a lo sumo $h$ parejas a distancia $h$ y queda absorbida por $H\ell^{-2-\delta}$ pues $3\delta<1/4$. Para la segunda usamos $l=H/2$ si $x\le-3\Gamma/2$, y en otro caso
$$
           y=3(x-p-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,
                  \qquad m=\lfloor l/4\rfloor .
$$
La potencia relativa a $q_H\ell^{-5/6}$ es $2x/3\le-\Gamma$ o $p+5y/3-x=-\Gamma$, respectivamente. En el primer caso no queda ningún otro término. En el segundo, como $y\le x$, las tres interacciones de grupos separados de [129, (3)] tienen intervalos de longitudes entre $H/4$ y $H$ con distancia total en el padre a lo sumo $H$. Se elige para cada una una frontera en el centro del hueco dejando por lo menos $m$ filas libres a cada lado.

### 2. Grupos separados

Aquí aplicamos [152, (1)]. Fijamos
$$
   a_d=(\Gamma+u-y/3)/4+\theta,\qquad d=s_m\ell^{-a_d},
             \quad s_h=\sqrt\ell h^{1/3}.
$$
Se tiene $-3\Gamma/2<y\le3\Gamma/10$ y $a_d\ge\theta$ por la cuenta de [137, §2]. Usando $x=2p+u$ se obtiene
$$
                  d\asymp\ell^{5/6+p/4-\Gamma/2-\theta}.
$$
Así $m$ está entre $\ell^{2/3}$ y $\ell^{6/5}$ para $\ell$ grande con margen de potencia. También $B_{\rm tope}\lesssim\ell^{2p+\xi}$ y $b\lesssim\ell^{p+\xi}$ para los topes de [152], con $\xi$ arbitrariamente pequeño. Se verifica $2p\le3\Gamma<2/3$ y $5/6-\Gamma/2-\theta>2/3$. Por tanto $d$ supera tanto $B_{\rm tope}$ como $D$ con margen de potencia. Se tiene $H/M\le\ell^{-\theta}$, de modo que todas las hipótesis de [152] se satisfacen tomando sus márgenes de potencia suficientemente pequeños.

En (1) de esa nota $Q_H=\ell^u$. Enumerando los sumandos en el mismo orden, se obtienen las potencias siguientes después de dividir por $q_H\ell^{-5/6}$, sin contar pérdidas arbitrarias y usando $s_H\asymp\ell^{5/6+x/3}$.
$$
 \begin{split}
 E_{1a}&=p-\tfrac23(1+x)+x/3-2y/3+2a_d,\\
 E_{1b}&=p-\tfrac56+x/3-2y/3+2a_d,\\
 E_2&=2p-x+2u-y/3-4a_d,\\
 E_3&=3p-x+2u-5/6+x/3-y+2a_d,\\
 E_4&=p+u-(1+x)/3-y/3 .
 \end{split}
$$
En los intervalos $[-3\Gamma/2,0]$ y $[0,3\Gamma]$ las fórmulas son afines. La sustitución da
$$
 \begin{split}
 E_{1a}+\Gamma
   &=\tfrac32p-\tfrac56 x+\tfrac12u+2\Gamma-\tfrac23+2\theta
            \le\tfrac52\Gamma-\tfrac23+2\theta,\\
 E_{1b}+\Gamma
   &=\tfrac32p-\tfrac16 x+\tfrac12u+2\Gamma-\tfrac56+2\theta
            \le\tfrac{15}4\Gamma-\tfrac56+2\theta,\\
 E_2+\Gamma&=-4\theta,\\
 E_3+\Gamma&\le\tfrac{73}{20}\Gamma-\tfrac56+2\theta,\\
 E_4+\Gamma&\le\tfrac75\Gamma-\tfrac13 .
 \end{split}
$$
Para $E_3$ basta acotar $x/3\le\Gamma$ en el sumando del tamaño de la lista y repetir la tercera cuenta de [137, §2]. El máximo para $E_{1a}$ se alcanza en $-3\Gamma/2$, el de $E_{1b}$ en $3\Gamma$. Todas las cotas son estrictamente negativas por la elección de los parámetros. Esto prueba (2). Por [138, (4)] y la suma de las identidades del árbol como en [140, §3] se obtiene (1), pues $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$.

### 3. Consecuencia para la forma y el campo

Con las constantes de [148, (1)] tenemos, para todo $\epsilon>0$,
$$
      \boxed{\quad |v(\lambda)-v_3(\lambda)|
                             \le C_\epsilon\lambda^{-37/18+\epsilon} .\quad}
                                                                    \tag{3}
$$
En efecto en cada hoja se aplica [142, (1)] sin cambio de raíz. El residuo de parejas no consecutivas por fila es $\le C_\epsilon H_0\ell^{-5/2+\epsilon}$ y el costo de completar las parejas separadas entre hojas es $\le C_\epsilon H_0^{-1}\ell^{-2+\epsilon}$ por [127, (1)]. Ambos son $O_\epsilon(\ell^{-9/4+\epsilon})$. El término de las parejas se resta como en [142]. Tenemos $M\ge\lambda^{1.54}$ y usamos [153, (1)] uniformemente en los índices. El factor $(R-1)/R$ difiere de uno en $O(1/R)$. Por [143, (1)] queda solamente el error de (1) y el de [153], a los órdenes aquí considerados. Elegimos $0<2/9-\Gamma<\epsilon/2$ y pérdidas menores que $\epsilon/2$ para concluir (3).

Las conclusiones [148, (3)–(4)] con el mismo centro de tres correcciones valen ahora para todo $1\le\nu<23/6$ fijo. En efecto en la prueba de [148, §2] la nueva cota de diferencia de centros en $\mathcal D_R$ es
$$
          C_\epsilon R\left(K^{2/3}\ell^{-23/9+\epsilon}
                              +K^{1/3}\ell^{-3/2}\right),
$$
y en una altura basta el primer sumando con $R=1$, $K=k$. Los dos márgenes de potencia son estrictos. Se mantienen la tasa para las perturbaciones y unidades de [87, §1], la conclusión uniforme en probabilidad para los equivalentes deterministas y ambos redondeos de [59], todos los perfiles entre semilla y plano en los mismos relojes y la convergencia en ley para las interpolaciones de [148, §2]. En términos de $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$ esto cubre $0<a<23/29$ fijo.

---

<a id="capitulo-155"></a>

## [155] Centrar el residuo colectivo en presencia de dos exteriores

El precio en módulo de [128, (3)] paga las pequeñas escalas aun cuando tienen una media interior casi determinista frente al test. Al retirar esa media en cada escala se puede reemplazar el término $\ell^{-5/6}$ de [151, (1)] por $1/s_H$.

### 1. Enunciado

En las condiciones de [151, §1], con el mismo test $Y$ de módulo a lo sumo uno y para todo $\epsilon>0$,
$$
 \left|\mathbb E\!\left[Y\left\{
       D_J-\mathbb E D_J-\kappa_D p'(V_J-\mathbb E V_J)
                               \right\}\right]\right|
          \le C_\epsilon\ell^\epsilon q_H(H^{-2/3}+1/s_H).         \tag{1}
$$
El cambio de centro es importante. No se reemplaza la media de $D_J$ por $|J|\kappa_D p$ en (1). Aquí $q_h=h/\ell$ y $s_h=\sqrt\ell h^{1/3}$.

### 2. La parte individual en alturas mayores

En (2) de [151] se puede usar $h_I\le\ell^{2-\zeta}$ en lugar de $h_I\le\ell^{3/2}$. En efecto, repasando [133], la restricción numérica $n\le\ell$ de su §3 se usó para absorber el residuo de orden $p^3$ en $p^2/n$. Ahora $n\le r^{2/3}\le\ell^{4/3}$ y podemos retener una letra más. En las fibras buenas de [151, §2], con $v=n^2/((n+X)(n+Y'))$ como en [133], para $1\le j\le4$,
$$
      \mathbb E_n W_j=v^j(1+O(1/n))+O_A(\ell^{-A}),
                    \qquad |v-p|\le Kp/\sqrt n.
$$
Para $j=4$ la razón de los factores de orden $H_{n-j}/H_n$ es $1+O(1/n)$ por la derivada logarítmica de [05, §5] con los dos totales fijos. Para cada total $X$ la razón de los conteos libres de composiciones es $\prod_{i=1}^j(n-i)/(n+X-i)=(n/(n+X))^j(1+O(1/n))$, y análogamente para $Y'$. La retirada de paredes y la lectura de los relojes se mantienen. En efecto el rango de [131, §2] es $n\le r^{2/3}\ell^{-\rho}$ y la regularidad [132, (6)] usa $n\le M^{2/3}$, sin la restricción $n\le\ell$. Se elige el radio máximo como en [151] y el exponente del radio logarítmico según [133, §3].

Las cuentas de ceros son anidadas, así que los términos de índice $\ge4$ se acotan por $K W_4$, con $K$ polilogarítmico. Para $g_p$ de [133, §2],
$$
  \sum_{j\ge0}g_p(j)v^j=\frac{(v-p)^2}{(1-v)^2}.
$$
Queda $|\mathbb E_n W|\le K(p^2/n+p^4)\le K'p^2/n$, pues $g_p(1)=O(p)$ y $v\le2p$ para $\ell$ grande. Las estimaciones [133, (2)] siguen requiriendo [131, (3)] sólo a radio polilogarítmico. En las puntas de $I$, el error $K(\ell^{-1}+p^2s_{h_I})$ de [133, §4] se absorbe por $K'q_{h_I}h_I^{-2/3}$ para cualquier $h_I\ge1$. Esto prueba la extensión anunciada de [151, (2)].

Por [151, (3)] el segundo precio a retener en el lado derecho de [151, (4)] cuando $r$ es grande es $1/s_r$. La prueba de (3) usa $m=\lfloor r/4\rfloor$ a distancia de las dos puntas, con el alcance de [20, §2] en $m\ge\ell$ y de [134, §1] en $m<\ell$. No necesita la cota $h_I\le\ell^{3/2}$. Aplicando [151, §4] **sin** subdividir las piezas de tamaño superior a $\ell^{3/2}$ se obtiene
$$
 \left|\mathbb E\!\left[Y\left(
         \sum_{i\in J}c_i-\kappa_D p H-\kappa_D p'(V_J-\lambda H)
                          \right)\right]\right|
              \le C_\epsilon\ell^\epsilon q_H(H^{-2/3}+1/s_H).    \tag{2}
$$
En efecto $q_h/s_h=h^{2/3}\ell^{-3/2}$ es sumable en las mitades geométricas con el término mayor como cota, y las piezas de borde se pagan como allí. Aplicando (2) a $Y$ y al test uno se puede centrar por las medias reales tanto la suma como la duración.

### 3. Transferencia de un puntaje con un test de ambos lados

Usamos [12, §1] con el puntaje $Z$ soportado en la banda de $9r$ filas desde $f+1$, cumpliendo [12, (G)] con precio $g_Z$. Para un test $\mathcal Y$ de módulo $\le1$ legible en los relojes físicos hasta $f-m$ **y** desde $f+9r+m+1$ se tiene
$$
     |\mathbb E[\mathcal Y(Z-\mathbb E Z)]|
        \le C_\epsilon\ell^\epsilon g_Z\,s_r/s_m                 \tag{3}
$$
si $m\ge r\ell^{\gamma'}$ y $2m\le\min(f,M-f-9r)$, con los márgenes y potencias fijas de [12]. Sólo afirmamos (3) para los relojes, sin incluir en $\mathcal Y$ ningún segmento canónico.

En efecto, en los datos $\mathcal D_V$ de [12, §4] se fija ya el exterior temporal de ambas caras, incluidos los relojes fuera de la duración de la caja reducida en cada una. Exigimos el tercer test de bondad también en la cara posterior, invirtiendo filas y tiempo. Como en [151, §3] la inversión recupera los relojes en la parte pedida cuando se verifica la regularidad. Se mantiene la desintegración con el mismo último máximo privado y la misma unidad reservada a la derecha. Basta reconstruir todos los relojes que usa el test y asignar cero a datos inválidos. El valor $\mathcal Y_V$ así obtenido no depende de la banda retirada.

El fallo adicional implica disjunción por duplicación en el tercio central de las $m$ filas posteriores al corte en la caja reducida, a déficit $K\sqrt V$. Se completan las cadenas con un prefijo común, por la misma cancelación de tasas que en [12, §4]. La prueba de [12, (14)–(15)] vale en esa banda. Para (15), en ausencia de anclas próximas al corte se usa la disjunción de la canónica y la rival de retorno en una banda cercana. Con las dos anclas, se conserva al usar [08, (4)] el test local de sustitución del arco alrededor del cruce. Este test queda en la cara anterior de la frontera ensayada en el tercio posterior. La primera marca canónica después del corte de reinserción y la convención de último cruce son las originales, sin aplicar reflexión a la elección de la canónica. Se toma la unión de los dos fallos de inversión y de los fallos de piso. Todas las cotas se aplican en la ley reducida antes de elegir el radio. Se mantiene el anidamiento de las informaciones. El resto de [12, §5] usa sólo el módulo acotado del test y su reemplazo por el valor exterior en el radio elegido. El número auxiliar de [12, (2)] es el mismo para el test uno y el indicado, por lo que al restar se obtiene (3).

### 4. Descomposición del residuo

Escribamos $U_J=D_J-\sum_{i\in J} c_i$. Para terminar (1) basta
$$
       |\mathbb E[Y(U_J-\mathbb E U_J)]|
                           \le C_\epsilon\ell^\epsilon q_H/s_H.    \tag{4}
$$
Sea $0<\rho<\min(1/40,\epsilon/20)$. Si $H<\ell^{1+2\rho}$ alcanza [128, (3)] con [138, §1] porque $s_H\le\ell^{5/6+2\rho/3}$. Tomamos desde ahora $H\ge\ell^{1+2\rho}$. Por [128, (1)] en esa misma extensión podemos cambiar $D_J$ por $D^\pi(J)$ con el precio de (4), tanto en la media con test como en la media sin él.

Dividimos $J$ por mitades redondeadas hasta profundidad $\lfloor\log_2(H/\ell^{1+\rho})\rfloor$. Cada hoja $P$ tiene tamaño $r_P\asymp\ell^{1+\rho}$ y las alturas en cada profundidad difieren a lo sumo en uno. En los bloques $P$ no terminales ponemos $X(P)$ igual al incremento de costo al imponer el corte entre los hijos, como en [135, (3)]. En cada hoja se toma $F(P)$ de [10, (7)] con radio $r_P$. Para cada $i$ de esa hoja se usan los radios $r_P,2r_P,\ldots,h_i$, con $h_i$ el mayor de ellos $\le H$. Para cada duplicación se toma $W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}$ de [20, §3]. Con las reglas locales y los topes de [135, §2] (usando $\rho$ como exponente de los topes), en la regularidad se tiene
$$
 D^\pi(J)-\sum_{i\in J}\widehat c_i^{\,h_i}
     = \sum_{P\ {\rm hoja}} F(P)-
        \sum_{P\ {\rm interno}}X(P)-
        \sum_{i\in J}\sum_{h=2r_{P(i)},\ldots,h_i} W_{i,h},         \tag{5}
$$
donde $P(i)$ es la hoja de $i$ y la suma interior duplica el radio. Por [20, (6)] y $H/2<h_i\le H$ la izquierda difiere en primera media de $D^\pi(J)-\sum c_i$ a lo sumo en $K q_H/s_H$.

Señalamos las comprobaciones para (5). Para $X$ usamos la convención de cero en inviabilidad de [15, §2] y buscamos las marcas de los cortes en el bloque ampliado por su altura a cada lado. Hay marcas por [08, (2)], los hijos tienen proporciones acotadas inferiormente y todos los tramos tienen pendiente comparable. La desaparición de los topes en la raíz sigue de [138, (1)] y la variación de $v_2$ en pendientes de los tramos de altura $h$, de error agregado $K q_h h^{-1/3}\le K(1+\sqrt{q_h})$. Las visitas son viables simultáneamente en los tramos, por el control de los huecos de las filas a la escala logarítmica y las duraciones mínimas. En $F$ se usa [135, §2] en tamaños comparables con $\ell^{1+\rho}$. Los errores sobre las excepciones son de potencia arbitraria por momentos.

Cada uno de los puntajes de la derecha cumple [12, (G)] en una banda de $9h$ filas centrada en su soporte, con $h=|P|$ para $X,F$ y $h$ el radio mayor para $W$. Los precios son los de [135, §3],
$$
       g_X=q_h/s_h,\qquad
       g_F=q_h\ell^{-5/6}\le C\ell^{\rho/3}q_h/s_h,\qquad
       g_W=1/(\ell s_h).
$$
Para $F$ los factores de comparabilidad de las hojas conservan los márgenes de [10, (11)]. Para $X$ se usa (TRm) de [02, §2] en la banda, con [138, (2)] en cada vértice requerido. Tal aplicación mantiene sus márgenes, pues el padre ocupa sólo la parte central de la banda. Precisamos que la cota de [138, (2)] viene directamente de [14, (7)] con (H) hasta el tamaño del padre, y admite los dos hijos redondeados. Se cumplen los márgenes de esa prueba en cada caja determinista del recorte, y en [138, (1)] no se requiere que el padre sea una potencia menor que la caja. Para $W$ basta [20, §3]. Aun con radio inicial entero arbitrario se puede aplicar [20, (6)] por separado a los dos radios $h$ y $h/2$ y sumar las dos diferencias en módulo respecto del mismo costo individual en cada caja. El mismo tope logarítmico individual se usa en todos los radios. Se aplica [12, (1)] a todas estas reglas pues las bandas caben con márgenes proporcionales en la raíz por $H/M\le\ell^{-c_2}$.


### 5. Suma según la distancia al borde

En una generación de cortes o de hojas sea $h$ el tamaño mínimo. En una generación de radios para $W$ sea $h$ el mínimo radio superior, agrupando por el número de duplicaciones desde la hoja y excluyendo los índices que ya terminaron. En ambos casos todos los tamaños efectivos son comparables con $h$. Agrupamos los puntajes por la distancia de su centro al extremo más próximo de $J$, en intervalos $[jh,(j+1)h)$, $j\ge0$. Hay $O(1)$ términos $X$ o $F$ y $O(h)$ términos $W$ en cada grupo, con precios totales a lo sumo $C\ell^{\rho/3}q_h/s_h$.

Para $j\ge\ell^\rho$ se usa (3) con $m=\lfloor jh/100\rfloor$ y $\gamma'=\rho/2$. Sobran filas entre la banda y los dos exteriores del test aun descontando las anchuras de los soportes, y $m\le H$ da los márgenes de la raíz. Se obtiene el factor $C(j+1)^{-1/3}$ en el precio. Para los demás $j$ se usa [12, (1)] y la desigualdad triangular, que admiten el mismo factor con pérdida $C\ell^{\rho/3}$. Con el exponente auxiliar de las comparaciones a lo sumo $\rho$, el total por generación está acotado por
$$
      C_\rho\ell^{2\rho}\frac{q_h}{s_h}
         \sum_{j\le H/h}(1+j)^{-1/3}
          \le C'_\rho\ell^{2\rho}\frac{q_H}{s_H}.
$$
La suma de las generaciones pierde sólo un logaritmo. Esto prueba (4) y con (2) da (1). El argumento no estima el término constante del residuo, precisamente la cantidad que se está calculando a través de las diferencias mixtas.

---

<a id="capitulo-156"></a>

## [156] Cambios sucesivos en una malla de nodos

La pérdida al sustituir todas las lecturas por la inicial en [152] aún tiene el tamaño de una primera variación. Mostramos cómo repetir la sustitución. Se mantienen aparte las parejas vecinas, que se estiman con el precio de un solo nodo. Para cada orden fijo usamos un número finito de particiones auxiliares y se conserva la escala de las dos caras de [152].

### 1. Resultado

Tomamos exactamente los datos, topes y márgenes de [152, §1], escribiendo $Q_H=\min(1,H/\ell)$ y
$$
              T_H=b s_H/d^2,\qquad
              L_H=\frac{b^2}{s_m}Q_H^2 .
$$
Si $T_H\le1$, para cualquier entero fijo $n\ge1$ y todo $\epsilon>0$,
$$
 \boxed{\begin{aligned}
  |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\bigg[
       &T_H q_H\big(H^{-2/3}+1/s_H\big)\\
       &+L_H\big((d/s_m)^4+b/d+T_H^n\big)
         +q_H Q_H H^{-1/3} b/s_H \bigg].
 \end{aligned}}                                                       \tag{1}
$$
Se usa [155, (1)] para la primera línea. La estimación de la duración en la segunda línea también ha cambiado. Se cobra $1/s_H$ por el posible cambio de cola en lugar de $1/s_m$. La ley es la original en la raíz determinista. Todas las estimaciones a continuación admiten errores $O_A(\ell^{-A})$ con $A$ tan grande como se precise. Los topes de momentos y de sucesos auxiliares se fijan antes de evaluar las esperanzas.

### 2. Sumas de productos sin vecinos

Usamos $W_j,\psi(a_j),\mathcal B_j$ de [125] para los desplazamientos de $A$ en [126, §§2–3]. Sea $N$ el número de nodos interiores, y
$$
 S_r(I)=\sum_{\substack{j_1<\cdots<j_r\ {\rm en}\ I\\
                          j_{i+1}-j_i\ge2}} W_{j_1}\cdots W_{j_r},
 \qquad S_0(I)=1
$$
para un intervalo $I$ de índices, admitiendo el vacío. Escribimos $S_r(k:)=S_r([k,N])$ y $S_r=S_r(1:)$. Para la lectura $\Phi$ de [126, §2] y los desplazamientos $g=g_1$ de allí sean $\Psi_j$ las medias auxiliares de [125, §2] con el cambio de los primeros $j$ nodos. Usamos
$$
       \Delta_j=\Psi_{j-1}-\Psi_j,\qquad
       \beta_j=\mathbf1_{\mathcal B_j}\psi(a_j).
$$

Damos los detalles de la selección necesaria al estimar estas sumas **en esperanza**. Fijado $1\le r\le n$, escogemos $r+1$ particiones como en [152, §2], con orígenes separados módulo $w_H$ por $w_H/(r+1)$. Un nodo es admisible en una partición si su intervalo cerrado $I_j$ no toca ningún punto de división. Cada nodo es inadmisible en a lo sumo una partición porque $2d^2<w_H/(r+1)$. Asignamos cada conjunto de $r$ índices a la primera partición en la que todos son admisibles. Por inclusión y exclusión, la suma sobre los asignados a una partición $a$ se expresa así. Por cada subconjunto $V$ de particiones anteriores usamos signo $(-1)^{|V|}$ y la restricción a que todos los índices sean admisibles en $a$ y en cada partición de $V$. Son restricciones deterministas por índice.

En cada sumando de esta inclusión y exclusión se considera luego la lista seleccionada de [152, §2] en la partición $a$. La condición es la de esa nota sobre el valor del perfil reducido en el punto izquierdo, aplicada a toda la celda. Llamamos $e_i^a$ a su indicador para un índice admisible. Al ser admisibles todos los índices usados, todos los indicadores son constantes en cada una de las fibras de [125, §3] de esos índices. Las propiedades 1 y 2 de [152, §2] se mantienen. Sólo exigían que $I_i$ estuviera en la celda y que se controlara la oscilación del perfil en la celda por [07, (MC3)]. El corredor ampliado se usa para las $r+1$ particiones, tomando la unión finita de las excepciones.

Denotemos por $\widetilde S_r(I)$ cada suma resultante con las restricciones deterministas e insertando $\prod e_{j_i}^a$ en los productos. Para todo $\alpha>0$, simultáneamente en $I$ y en las listas utilizadas, salvo fallo arbitrario,
$$
                   |\widetilde S_r(I)|\le C_{\alpha,n}\ell^\alpha T_H^r .
                                                                    \tag{2}
$$
Probamos la cota con exponente $\alpha$ arbitrario, usando exponentes auxiliares menores. Para cualquier segmento de índices de longitud $\le 2+w_H/d^2$, con cualquiera de las restricciones deterministas, [125, (5)] da una cota sobre la suma simple de $W$ de $C\ell^{\alpha'} T_H$ por Markov y unión polinómica. El mismo argumento de momentos por paridades se aplica a cualquier subconjunto determinista. Por la cota de cantidad de celdas seleccionadas, la suma de pesos sobre cualquier intervalo recortado por la lista tiene módulo $\le C\ell^{2\alpha'}T_H$. Asimismo la suma de sus cuadrados es $\le C K\ell^{\alpha'} T_H^2$ por el tope individual $\le K b/d$ y la cantidad de índices.

Para justificar (2) con estas dos cotas, pongamos $z_i$ igual al peso con las restricciones y ceros fuera de la lista considerada. Si en todos los intervalos las sumas simples tienen módulo $\le D_0$ y $\sum_i z_i^2\le D_0^2$, las sumas separadas de orden $u$ tienen módulo $\le C_u D_0^u$. En efecto multiplicamos la suma simple por la de orden $u-1$. Los términos permitidos dan $u$ veces la de orden $u$. Para los términos prohibidos, el índice adicional $i$ está a distancia $\le1$ de al menos uno de los otros. Fijamos el menor de esos vecinos, $j$, permitiendo $j=i$. A su izquierda sólo se permiten índices $\le\min(j-2,i-2)$ y a su derecha índices $\ge j+2$. Por cada reparto de los $u-2$ índices restantes hay un producto de dos sumas de orden inferior en intervalos, de módulo $\le C_u' D_0^{u-2}$ por inducción. Como $\sum_{|i-j|\le1}|z_i z_j|\le 3D_0^2$, queda la inducción. Aplicándola con $2n\alpha'<\alpha$ suficientemente pequeño se obtiene (2). No hemos usado una ley condicional de los pesos dada la lista.

### 3. Cuándo se pueden insertar los selectores

Para un conjunto de índices separados por al menos dos, uno de ellos $i$, podemos multiplicar los dos integrandos de [125, (4)] por el producto de los $W$ de los otros índices y por cualquier combinación de los indicadores anteriores en la partición común $a$. También podemos multiplicar por $\beta_k$ o $1-\beta_k$ para un $k$ a distancia $\ge2$ de $i$. En efecto todos estos factores son fijos en el tubo bueno de $i$, como en [125, §3], y fuera de ese tubo tanto $\beta_i$ como $W_i$ se anulan. Las cotas polinómicas se absorben en los errores. La fórmula usada es, con $\mathcal P$ para esos factores,
$$
 \mathbb E[\mathcal P W_i \Psi(v)]=
 \mathbb E[\mathcal P\beta_i
               \{\Psi(v)-\Psi(v+g(x_i)\mathbf e_i)\}]
                         +O_A(\ell^{-A}),                          \tag{3}
$$
si $v$ usa sólo los desplazamientos de un segmento inicial que termina antes de $i$, incluso el vacío. Aquí $\mathbf e_i$ es el vector coordenado y $\Psi(v)$ la media para esa lista. Se ponen cero los demás cambios en [125]. Vale también para la lectura acotada de duración de [134, §2] y para constantes. Los $W$ multiplicadores siempre se calculan con sus propios desplazamientos originales.

En particular en las expectativas de los siguientes productos, la suma $S_r$ indicada puede sustituirse por la combinación finita de sumas $\widetilde S_r$ de §2, con error arbitrario:
$$
 \begin{array}{ll}
   S_r\Psi_0,\quad S_r,\quad S_r\Theta(C), &\\
   S_r(k+2:)\Delta_k,\quad
   S_r(k+2:)(1-\beta_k)\Delta_k,&\\
   S_r(k+3:) W_{k+1}\Delta_k.&
 \end{array}                                                       \tag{4}
$$
Aquí $\Theta$ es la duración centrada y truncada de [134, §2]. En la última línea la restricción y selección sólo se hace en los índices de $S_r(k+3:)$. La lista vacía no requiere ninguna selección. En cada sumando de la inclusión y exclusión, expandimos la diferencia por inserción sucesiva de los indicadores. Cada término de error contiene un factor $1-e_i^a$. Aplicamos (3) en ese $i$ a cada una de las lecturas. En los términos con $\Delta_k$ las dos listas de base terminan en $k-1$ y $k$, y los multiplicadores indicados son invariantes en la fibra. Fuera de la regularidad los errores son de potencia arbitraria. En la regularidad, $1-e_i^a\ne0$ implica que no hay corte relevante en $I_i$. Los cambios con y sin el nodo $i$ se acoplan idénticamente fuera de $I_i$ y todos los máximos usados siguen en cortes relevantes, incluyendo el último óptimo para $\Theta$. En consecuencia la diferencia del lado derecho de (3) es cero en ese caso. Esto prueba (4). La unión y la suma sólo recorren una cantidad polinómica de términos, con $n$ fijo.

Además, en cada combinación seleccionada el promedio de cada suma de orden positivo es de tamaño arbitrariamente pequeño en potencias, por (3) con la constante uno. En (4) se pueden pues centrar las lecturas por cualquier constante polinómica. Obsérvese que la partición común se necesita para pasar al complemento de cada selector, aunque se evalúen en la lista partes de una misma celda.

### 4. Expansión finita

Definimos, para $r\ge0$,
$$
                R_r=\mathbb E\sum_{k=1}^N S_r(k+2:)\Delta_k .
$$
Por [126, §§2–3] la mitad de $\mathbb E\delta(A,J)$ coincide con $R_0$ a un costo $\le C_\alpha\ell^\alpha L_H(d/s_m)^4$. Se usa el cotejo final con el desplazamiento exacto de los perfiles, con [130, §6] para $H>\ell$ y [136, §3] para $H\le\ell$. Esos mismos argumentos permiten descartar los pasos con $1-\beta_k$ distinto de cero.

En detalle, por [119, (3)] a ancho $d^2$ hay a lo sumo $\ell^{\alpha'}$ pasos no nulos en la regularidad y cada uno cuesta a lo sumo $2b$. Su existencia exige $\mathcal E$ de [126, §2] y, para $H\le\ell$, también $Z_0(20b)$ y $Z_R$ de [136, §3]. Si además $1-\beta_k\ne0$ y $\Delta_k\ne0$ se tiene un nodo malo con corte relevante, y se exige en la segunda situación $Z_1(20b)$ en lugar de $Z_0(20b)$. Por [119, (2)], [130, §6] y [136, (4)], la probabilidad conjunta es a lo sumo $C_{\alpha'}\ell^{\alpha'}(b/s_m)Q_H^2$ con factor adicional $(d/s_m)^4$ si se exige nodo malo en el paso no nulo. En (4) de aquí, después de insertar los selectores usamos los módulos, (2) simultáneamente en los cortes, y eligiendo $\alpha'$ pequeño obtenemos
$$
 \begin{split}
   |R_r|&\le C_{\alpha,n}\ell^\alpha T_H^r L_H,\\
   \left|R_r-\mathbb E\sum_k S_r(k+2:)\beta_k\Delta_k\right|
       &\le C_{\alpha,n}\ell^\alpha T_H^r L_H(d/s_m)^4 .
 \end{split}                                                       \tag{5}
$$
Aquí y abajo las afirmaciones se usan sólo hasta orden $n$ y $\alpha>0$ es arbitrario.

Para $0\le r<n$ la esperanza de la segunda línea se calcula con los pesos originales, por (3) en $k$. Salvo error arbitrario, da
$$
 \begin{split}
 \mathbb E\sum_k S_r(k+2:) W_k\Psi_{k-1}
       &=\mathbb E[S_{r+1}\Psi_0]-R_{r+1}\\
       &\quad-\mathbb E\sum_{l<N} S_r(l+3:) W_{l+1}\Delta_l .
 \end{split}                                                       \tag{6}
$$
En efecto $\Psi_{k-1}=\Psi_0-\sum_{l<k}\Delta_l$ y se separa $k=l+1$ del resto. El último término tiene módulo a lo sumo $C_{\alpha,n}\ell^\alpha T_H^r L_H b/d$ por la última línea de (4), el mismo argumento que (5) y $|W_{l+1}|\le K b/d$. No se ha invocado (3) en un índice vecino de un peso incluido en $\mathcal P$. Iterando hasta $R_n$ se han pagado todos los términos con $L_H$ de (1), pues $T_H\le1$. Queda acotar $\mathbb E[S_r\Psi_0]$ para $1\le r\le n$.

### 5. Duración hasta el primer encuentro

Para $1\le r\le n$,
$$
     |\mathbb E[S_r\Theta(C)]|
                  \le C_{\alpha,n}\ell^\alpha T_H^{r-1}
                         Q_H w_H b/s_H .                           \tag{7}
$$
Recordemos que $\Theta$ usa el último corte de máximo en $f$ y la canónica del sufijo, mide la duración en $J$ menos $\lambda |J|$ y la trunca a módulo $K_0 w_H$. Se usa el mismo $K_0$ suficientemente grande que en [134, §2].

Primero se hace la sustitución de (4). En cada producto se aplica (3) con $v=0$ al menor índice $i$, para la lectura de duración en lugar de $\Phi$. El indicador de $i$, la admisibilidad y la partición $a$ son los de ese sumando de inclusión y exclusión. Los multiplicadores restantes, sumados con $i$ fijo, tienen módulo $\le C\ell^{\alpha'}T_H^{r-1}$ por la prueba de (2) en el intervalo $[i+2,N]$ y con los mismos filtros. El cambio de lectura depende sólo del nodo $i$. Vamos a sumar sus módulos.

En la regularidad un cambio no nulo requiere un corte relevante en $I_i$ y un desplazamiento no nulo. Si $H\le\ell$, requiere en particular $Z_0(20b)$, de probabilidad $\le C_{\alpha'}\ell^{\alpha'}q_H$ por [136, (5)]. Los sufijos original y modificado, completados por los prefijos libres reales, dan dos cadenas de déficit $\le2b$. Si tienen una marca común hasta la última fila anterior a $J$, la duración no cambia, por la herencia de las colas de [134, §2]. En particular deben ser disjuntos en las primeras $m$ filas posteriores a $f$.

Sea $p=\max J-f\in[H/4,C_0H]$. Supongamos que la primera marca común dentro de las $p$ filas posteriores a $f$ se da en la fila $f+t$ de $J$, con $h<t\le2h$, $h$ en la lista $m,2m,4m,\ldots$ hasta $p$. El cambio de duración es $\le K w_h$. Para verlo, las colas posteriores a esa marca son iguales, con los mismos cruces últimos, de modo que el extremo final de $J$ es el mismo. Las duraciones desde el cruce de $f$ hasta la entrada de $J$ corresponden a $\min J-f-1$ filas, entre $m$ y $2h$. Las duraciones desde $f$ hasta la salida de la fila de la marca son de $t$ filas y terminan en el mismo corte. En ambos casos, para ambas cadenas, [08, (2)] da diferencias respecto de la duración por pendiente $\lambda$ de a lo sumo $K w_h$, pues $b=o(s_m)$. Esto acota la diferencia de los dos tiempos de entrada, aun si la parte de $J$ hasta la marca es muy corta. El tope no aumenta la diferencia.

En este caso se requiere $\mathcal E_I(20b)$ de [119] en las primeras $h$ filas posteriores a $f$. Si no hay marca común en las $p$ filas se cobra $2K_0w_H$ y se usa la misma condición con $h=p$. Para cada $h$ utilizado la probabilidad es $\le C_{\alpha'}\ell^{\alpha'}Q_H b/s_h$, incluyendo $Z_0(20b)$ si hace falta, por [119, (2)] con test seguro o con ese test de prefijo. Estas implicaciones valen para toda modificación auxiliar con cuentas efectivas y son condiciones sobre la ley original. La cantidad de $i$ con corte relevante se acota como en §4. Por tanto al sumar los cambios, la parte geométrica se controla por
$$
               \sum_{h=m,2m,\ldots\le p} w_h/s_h+w_H/s_p
                    \le C w_H/s_H ,
$$
ya que $w_h/s_h=s_h$. Esto prueba (7), tomando las pérdidas auxiliares apropiadas.

### 6. Conclusión

En la regularidad $2\Psi_0=D_J-e_1$ y la duración canónica coincide con $\Theta(C)+\lambda |J|$. Las excepciones sólo aportan errores de potencia arbitraria por los momentos del total de marcas y los tamaños polinómicos. En $\mathbb E[S_r\Psi_0]$ para $1\le r\le n$ aplicamos (4), retiramos los términos constantes y extraemos $\kappa_D p'(\lambda)(V_J-\mathbb E V_J)/2$, con $p(\lambda)=(1+\sqrt\lambda)^{-2}$. El producto de este término se estima por (7) y $C\ell^{-2}w_H=C q_H H^{-1/3}$ hasta constantes. Para el resto se aplica [155, (1)] a las sumas seleccionadas truncadas por (2) y divididas por ese tope. Son legibles hasta $f$ y desde $\max J+1$. Se usan exactamente los márgenes para el test de [152, §4]. Obtenemos
$$
 |\mathbb E[S_r\Psi_0]|\le C_{\alpha,n}\ell^\alpha\left[
     T_H^r q_H(H^{-2/3}+1/s_H)+
     T_H^{r-1} q_H Q_H H^{-1/3} b/s_H\right].
$$
Con $T_H\le1$, (5) y (6), esto termina la prueba de (1). Los cambios sucesivos sólo se han usado en leyes de una caja determinista. En particular la selección de nodos no condiciona la ley en que se aplican los resultados de disjunción.

---

<a id="capitulo-157"></a>

## [157] Reducir la forma a una sola pareja con error de orden veintiún décimos

Se acota la contribución de las escalas colectivas tras incluir la interacción de dos filas vecinas. Esta nota usa [155]–[156]. No supone ninguna tasa de convergencia de la constante crítica de dos filas.

### 1. Estimación

Para $\lambda\to\infty$, en una raíz determinista de $M'\in[\lambda^{1.54},\lambda^P]$ filas de Poisson de tasa uno y tiempo $M'\lambda$, sea $Z_{i'}$ de [142, §1] en cualquier pareja determinista con márgenes de proporción fija. Con $D=\sqrt\lambda$ y $p(\lambda)=(1+D)^{-2}$,
$$
 \boxed{\quad
   |v(\lambda)-\kappa_Dp(\lambda)+\mathbb E_{M'} Z_{i'}|
                    \le C_\epsilon\lambda^{-21/10+\epsilon}.
 \quad}                                                            \tag{1}
$$
La constante admite dependencia de $P$, de los márgenes y de $\epsilon>0$. Se usan $v$ de [114] y $\kappa_D$ de [143]. La ley de los relojes y la convención de inviabilidad son las mismas que en [144, §1].

Fijamos $\ell=\lambda$, $1/4<\Gamma<4/15$, $0<\theta<\min(10^{-3},(4/15-\Gamma)/10)$ y
$$
  \delta=\Gamma-1/6,\quad \alpha=3\Gamma,\quad \tau=\alpha+\theta,
 \quad M=\lceil\ell^{1+\tau}\rceil,\quad
  R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
  H_0=2^{\lfloor(\log_2\ell)/3\rfloor}.
$$
En la raíz de $M$ filas y tiempo $M\lambda$ usamos el intervalo determinista $U$ de $R$ filas con márgenes $\ge M/5$ y su partición $\mathcal Q$ en hojas de tamaño $H_0$. Vamos a demostrar [154, (1)] con estos parámetros. Basta demostrar [154, (2)], es decir, para las mitades $A,B$ de cada padre de tamaño $H>H_0$, para todo $\epsilon'>0$,
$$
           |\mathbb E\delta(A,B)|\le C_{\epsilon',\Gamma}
                      \ell^{\epsilon'}q_H\ell^{-5/6-\Gamma}.        \tag{2}
$$
En efecto $0<\alpha<\tau<1$, así que [138, (4)] a esta raíz y $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$ dan el precio del paso a la forma. La suma en el árbol consume sólo una pérdida arbitraria adicional. La función de conjuntos $\delta$ se distingue del exponente $\delta$.

### 2. Alcance de las cotas de grupos

Ponemos $x=\log_\ell H-1$, $p=\max(x,0)/2$ sin argumento y $u=\min(x,0)$. Por [129, (3)] la esquina de ancho $l$ admite el mismo tratamiento que en [154, §1] con $\zeta=1/6$ en [138, §2], pues $H\le\ell^{1+3\Gamma}<\ell^{11/6}$. Hay a lo sumo $h$ parejas de la esquina a distancia $h$. Hasta $h\le\ell^\delta$ cuesta a lo sumo $C_{\epsilon'}\ell^{-2+2\delta+\epsilon'}$ y a distancias mayores cuesta $C_{\epsilon'}\ell^{p+\epsilon'} l^{5/3}\ell^{-5/2}$. El primer costo se absorbe por $3\delta<1/3$ y $H>H_0$. Para $x\le-3\Gamma/2$ tomamos $l=H/2$ y el segundo costo tiene potencia relativa a $q_H\ell^{-5/6}$ a lo sumo $2x/3\le-\Gamma$, sin contar pérdidas. En este caso no quedan más términos.

Para $-3\Gamma/2<x\le3\Gamma$ fijamos
$$
 \begin{split}
   y&=3(x-p-\Gamma)/5,\qquad
      l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor,\\
   a_d&=(\Gamma+u-y/3)/4+\theta,\qquad d=s_m\ell^{-a_d}.
 \end{split}
$$
Como $p+5y/3-x=-\Gamma$, queda pagada también esa esquina. Las otras tres diferencias de [129, (3)] tienen intervalos de tamaño entre $H/4$ y $H$, con $m$ filas libres a ambos lados de una frontera entre ellos y con distancia máxima de ésta al grupo derecho a lo sumo $H$, porque $y\le x$.

Para esas diferencias se aplica [156] con $n=3$. Verificamos los márgenes. Tenemos $-3\Gamma/2<y\le3\Gamma/10$, $a_d\ge\theta$, $m$ entre $\ell^{1/2}$ y $\ell^{6/5}$ para $\ell$ grande y $H/M\le\ell^{-\theta}$. En los topes de [126, §4] con [138, §1] para $x>0$, o de [136] para $x\le0$, se toman $b\lesssim\ell^{p+\xi}$, $B_{\rm tope}\lesssim\ell^{2p+\xi}$ con $\xi>0$ arbitrariamente pequeño. Usando $x=2p+u$ sale
$$
    d\asymp\ell^{5/6+p/4-\Gamma/2-\theta},\quad
    \log_\ell(d/\ell^{2p})\ \ge\
              5/6-25\Gamma/8-\theta+O(1/\log\ell).
$$
El segundo miembro es estrictamente positivo para $\ell$ grande por la elección de $\Gamma,\theta$. También $d/\sqrt\ell$ crece como potencia. Finalmente $T_H=b s_H/d^2\lesssim\ell^{z+\xi}$ con
$$
           z=p/2+x/3-5/6+\Gamma+2\theta
                    \le 11\Gamma/4-5/6+2\theta<0 .
$$
Todas las separaciones se satisfacen con márgenes fijos positivos, reduciendo $\xi$ y los exponentes de margen cuando corresponda.

### 3. Balance y sustitución de la pareja

Dividimos los seis sumandos de [156, (1)] por $q_H\ell^{-5/6-\Gamma}$ y omitimos las pérdidas arbitrariamente pequeñas. El factor $L_H$ de esa nota, antes de tal división, tiene potencia $2p-5/6-y/3+2u$. Usamos $Q_H=\ell^u$ y $s_H=\ell^{5/6+x/3}$. En el orden de la fórmula, las potencias de los cocientes quedan acotadas por
$$
\begin{split}
 z+1/6-2x/3+\Gamma
      &\le 5\Gamma/2-2/3+2\theta,\\
 z-x/3+\Gamma
      &\le 11\Gamma/4-5/6+2\theta,\\
 u-y/3+\Gamma-4a_d&=-4\theta,\\
 u-y/3+\Gamma+3p/4-5/6+\Gamma/2+\theta
      &\le 101\Gamma/40-5/6+\theta,\\
 u-y/3+\Gamma+3z
      &\le 183\Gamma/20-5/2+6\theta,\\
 p+u-1/3-2x/3+\Gamma&\le\Gamma-1/3 .
\end{split}
$$
Para comprobar los máximos, en cada uno de $[-3\Gamma/2,0]$ y $[0,3\Gamma]$ las expresiones son afines. La primera alcanza su máximo en el extremo izquierdo, la segunda, cuarta y quinta en el extremo derecho y la última en cero. Todas las cotas son estrictamente negativas. Con las pérdidas suficientemente pequeñas se obtiene (2).

En las hojas de $\mathcal Q$ usamos [142, (1)]. Por fila, las parejas no consecutivas y el agregado de las parejas consecutivas que cruzan los bordes de hojas cuestan en conjunto, con pérdida arbitraria,
$$
        C(H_0\ell^{-5/2}+H_0^{-1}\ell^{-2})
                           \le C'\ell^{-13/6}.
$$
Se ha usado [127, (1)] para las últimas. Queda restar $R^{-1}\sum_{i,i+1\in U}\mathbb E_M Z_i$. En cada sumando se pasa a la pareja de (1) por [144, (1)] a radio $\lceil\ell^{9/8}\rceil$, con error $\le C_{\epsilon'}\ell^{-2-83/600+\epsilon'}$ pues $M,M'\ge\ell^{1.54}$. El factor $(R-1)/R$ cuesta a lo sumo $C_{\epsilon'}\ell^{-2+\epsilon'}/R$ en la sustitución. Elegimos $4/15-\Gamma$ y las pérdidas arbitrarias tan pequeños que su suma sea menor que $\epsilon$. Así se obtiene (1). Para utilizar (1) a pleno orden con el coeficiente $J_*$ se necesita aún la comparación local a precisión $\lambda^{-1/10+\epsilon}$ después de multiplicar por $\lambda^2$.

---

<a id="capitulo-158"></a>

## [158] Dos llegadas en cuatro relojes con exterior arbitrario

Una versión local de [141, §§3–4] sirve para las dos palabras de [145]. Se formula antes de imponer el orden de dos de los relojes o de aplicar una transformación armónica.

### 1. Ensayo local

Fijemos $\eta>0$, $1\le h\le\lambda^{1/2-\eta}$, $d=h^2$. En un intervalo determinista $I$ se leen, en ese orden, las cuatro filas $E,i,j,F$ de un problema de último pasaje libre por palabras no decrecientes. Sea $I_0$ un intervalo determinista de longitud $\le C_0d$, a distancia al menos $d$ de los extremos de $I$. En $I_1$, su ampliación de $d$ a cada lado, las filas son Poisson independientes, las dos exteriores de tasa $\mu\in[1,1+\lambda^{-1/2}]$ y las dos interiores de tasa uno. El resto de las marcas de $I$ está prefijado de cualquier modo, finito y sin coincidencias, sin usar los relojes de $I_1$. Se pueden fijar los lados de los extremos. Escribimos $K$ para constantes por potencias fijas de $\log(2+\lambda)$ que admitimos aumentar al pasar de línea.

Sea $L$ el máximo libre. Llamemos $X$ a una cadena óptima entre las que usan $i$ y omiten $j$, e $Y$ a una óptima entre las que usan $j$ y omiten $i$. El suceso a estimar requiere la existencia de tales elecciones con las siguientes condiciones.

* Sus dos pesos son $\ge L-K_0$, con $K_0\ge1$ determinista polilogarítmico.
* La primera marca de $j$ en $Y$ está en $u$ y la primera de $F$ en $X$ está en $v$, ambas en $I_0$.
* Se tiene $d\le|u-v|\le4d$. Si $h=1$ se permite también $|u-v|<1$.

Entonces la probabilidad en los datos indicados satisface
$$
                         \Pr(\text{suceso})\le K h^{-5}.            \tag{1}
$$
La constante de comparación y las pérdidas son uniformes en todos los datos exteriores. El control sigue valiendo si $I$ es un intervalo elegido sólo con esos datos, manteniendo $I_0,I_1$ deterministas e interiores como arriba.

### 2. Precio de los gradientes

Para $h=1$ basta la cota trivial. En otro caso pasamos primero a tasa uno en $I_1$. Bajo la ley con tasa exterior $\mu$, salvo error de potencia arbitraria, los dos conteos exteriores en $I_1$ distan de $\mu |I_1|$ en $\le K h$ por Chernoff. El logaritmo de la densidad respecto de tasas uno allí tiene módulo $\le K'(h/\sqrt\lambda+h^2/\lambda)=o(1)$, incluyendo el caso $\mu=1$. Basta así estimar a tasas uno. Usamos Mecke en los dos relojes distintos de las llegadas. El área de integración es a lo sumo $C_0^2 d^2$. Dados los dos tiempos se mantienen las dos marcas añadidas en las pruebas de optimalidad.

En $u$ se cruza de $E$ a $j$ y en $v$ de $i$ a $F$. Se puede considerar activa la fila $E$ antes de la primera marca de $Y$ aun si no se tomó ninguna marca de $E$. Si $l,r$ son los índices de salida y de llegada, $t$ la llegada y $A_a,C_a$ los libres hasta la fila $a$ y desde ella en $I$, respectivamente, entonces
$$
            A_r(t-)-A_l(t-)\le K_0,\qquad
                 C_l(t)-C_r(t)\le K_0+1 .
$$
Se reemplaza en la cadena todo el prefijo hasta antes de la llegada o todo el sufijo incluida la llegada por el mejor libre compatible con la otra parte. En el segundo caso se permite perder la unidad de la llegada. Esto sólo usa el déficit de cada cadena respecto de $L$.

Por monotonía de los gradientes como en [141, §3], en ambos sentidos se puede reiniciar a cero a distancia temporal $d/8$ de la marca y leer los dos gradientes contiguos de ese salto con el mismo umbral. Los intervalos abiertos de las cuatro lecturas son disjuntos y no contienen ninguna de las dos marcas añadidas. Para aplicar [141, (3)] sin el resto de altura fija se añaden filas ficticias **después** de las cuatro en la orientación de cada lectura hasta llegar a $N=\lceil\log^{12}(2+\lambda)\rceil+4$. No alteran ningún perfil en las primeras cuatro filas. Cada lectura, con $V=d/8$, cuesta a lo sumo $K/d$ por [141, (3)], usando uno si $V<256N$. Por independencia el precio es $K d^{-4}$. Los relojes centrales entre las dos llegadas aún no se consultaron.

### 3. La segunda cadena y la cuenta de un intervalo

Sea $r=\min(u,v)$ y dividamos $(r+d/4,r+d/2)$ en ocho intervalos iguales abiertos. Después de su primera llegada la cadena que llegó antes puede situarse en una misma fila $e$ durante alguno de esos intervalos $I'$, pues sólo hay cuatro filas y se sitúa la cadena en la última fila en que tomó una marca. En $u<v$ la primera está en $j$ o $F$ y la segunda aún está en $E$ o $i$. En $v<u$ la primera está en $F$ y la segunda en $E$. Por tanto la primera recoge todas las marcas de $e$ en $I'$ por optimalidad en su clase y la otra no recoge ninguna de ellas.

Para cada elección de $I',e$, fijemos todos los puntos salvo ese rectángulo, sin condicionar por el comportamiento de las cadenas. Los cuatro ensayos de §2 ya son legibles. El máximo en la clase de la primera cadena, con tránsito por la fila $e$ durante $I'$, es para un conteo $Z\ge1$ igual a $P_0+Z$, con $P_0$ fijo. En efecto se concatenan un prefijo que termina a nivel $\le e$, la fila $e$ en ese intervalo, y un sufijo que empieza a nivel $\ge e$, imponiendo la visita de la clase fuera de $I'$ si su fila exigida difiere de $e$. Se conserva también la prohibición de la fila omitida. El máximo en la otra clase evitando las marcas del rectángulo es un valor fijo $P'_0$. No se exige a los máximos restringidos la elección de las dos llegadas. En el suceso que se estima son iguales a los pesos de los respectivos óptimos, así que ambos son viables y
$$
                        |P_0+Z-P'_0|\le K_0 .
$$
Agregamos $Z=0$ a los valores permitidos. Por la cota del átomo máximo de la Poisson de media $d/32$ el costo es $\le K/\sqrt d$ después de sumar las elecciones de intervalo y fila. Integrando también los gradientes y los dos tiempos llegamos a $K d^2 d^{-4} d^{-1/2}=K h^{-5}$, como se quería.

---

<a id="capitulo-159"></a>

## [159] Un retorno y dos llegadas bajo las leyes armónicas

Para aplicar [158] a [147] se deben conservar el orden exterior y las dos restricciones de supervivencia. Los dos orígenes del factor asociado al orden serán la reflexión en tiempos alejados y la unicidad de la última caída del máximo privado en tiempos próximos.

### 1. Ley, muestras y afirmación

Fijemos $P_0>0$, $\eta>0$ y usemos
$$
 \begin{gathered}
       1\le h\le\lambda^{1/2-\eta},\quad d=h^2,\quad
       h\le b\le K_1 h,\quad b\ \text{entero},\\
       1\le\mu\le1+\lambda^{-1/2},\qquad q=\mu^{-1},\qquad
       128d\le t\le T\le\lambda^{P_0}.
 \end{gathered}
$$
Las constantes $K_0,K_1\ge1$ son polilogaritmos deterministas. Usamos $K$ para otros polilogaritmos que pueden aumentar y admiten dependencia de los parámetros fijos y de los anteriores. En el producto de [147, §§1–2] a tasas $\mu$, con $l_-=b,l_+=b+1$, multiplicamos la ley por $H_q[b]H_q[b+1]$. Llamamos $\mathcal M_{\mu,b}$ a esta medida finita. Hasta $T$ se calcula en dos palabras libres de [146, §1] con peso
$$
               \prod_{\pm}\mathbf1_{E_{l_\pm}^\pm(T)}
                                 H_q(\mathbf a^\pm(T)),             \tag{1}
$$
donde $\mathbf a=(a,a_2,c)$ designa las tres holguras ordenadas de esa nota. El proceso de letras se continúa después de una posible muerte para escribir las holguras sin restricción, conservando el indicador en el peso.

En tiempo físico en $[-T,T]$ las letras libres son cuatro relojes independientes $E,i,j,F$ en ese orden, con una marca **añadida** de $F$ en cero. Las tasas de $E,F$ son $\mu$ y las de $i,j$ son uno. En el pasado, contando desde cero, $P=E,Q=F,N_1=j,N_2=i$, y en el futuro $P=F,Q=E,N_1=i,N_2=j$, sin incluir en estas cuentas la marca añadida. Las funciones $A,C$ de [145, (4)] varían por $+1,-1$ en $E,F$, respectivamente, con $A(0-)=C(0-)=0$. El orden $\mathcal O^\pm(t)$ de [146, §3] en ambos semiejes equivale a que $A+C\le0$ en $[-t,t]$ y $A+C\le-1$ después de la caída en cero. Se incluyen los lados en cada marca.

Denotemos por $\mathcal B_h(t)$ el siguiente suceso, leído hasta $t$.

1. Se cumplen los dos órdenes $\mathcal O^\pm(t)$.
2. En las cuatro filas de $[-t,t]$ existen los óptimos $X,Y$ de las dos clases de [158, §1], ambos a déficit $\le K_0$ del libre de las cuatro filas. Las llegadas $u,v$ de esa nota existen y cumplen $d\le |u-v|\le4d$, admitiendo también $|u-v|<1$ si $h=1$.
3. Todas las marcas de las dos filas interiores que usan $X,Y$, y la marca de $F$ en $v$, están en $[-t/2,t/2]$.

Para $1\le R\le t/4$ sea $\mathcal R(R,T)$ el suceso de que, en alguno de los lados, $a(s)\le3b+2$ para algún $s\in[R,T]$. Se tiene
$$
 \begin{split}
       \mathcal M_{\mu,b}(\mathcal B_h(t))&\le K/h,\\
       \mathcal M_{\mu,b}(\mathcal B_h(t),\mathcal R(R,T))
                         &\le \frac K h\min(1,h/\sqrt R)
                                    \qquad (R\le\lambda).
 \end{split}                                                       \tag{2}
$$
En particular el segundo control no requiere que los óptimos ensayados se calculen hasta la hora terminal del peso.

### 2. Reglas para dominar el peso

En la ley libre, salvo fallo de potencia arbitraria, en todo intervalo de longitud $s\le100d$ los conteos de cada reloj difieren de $s$ en a lo sumo $K h$. Basta Chernoff en malla entera, aumentar los extremos por monotonía y usar $(\mu-1)d\le h$. Incluimos en esta regularidad también intervalos del proceso trasladado cuando se prolonga la ley libre en un tramo de longitud $d$ a cada lado. La unidad añadida no molesta. En todo uso de esta regularidad el peso (1) queda acotado por un polinomio en el conteo total y $b$, por [146, (1)]. Esto permite descartar las excepciones a cualquier potencia en los integrales. Las cotas necesarias de regularidad se retirarán antes de condicionar dentro de una ventana.

En tales intervalos la variación de cada coordenada de $\mathbf a$ es $\le K h$. En efecto los incrementos de $T_1,T_2$ de [146, §1] están entre el conteo de la última letra de su palabra y el libre en el intervalo sobre las letras que la componen, al ser no decrecientes los niveles de las longitudes. Ambos extremos son $s+O(Kh)$ por particiones en a lo sumo tres tramos. El mismo argumento vale desde un estado ordenado arbitrario, o directamente se inicializan los niveles $Q,T_1,T_2$ con diferencias que dan ese estado. Por otra parte la evolución libre desde vectores ordenados es monótona coordenada a coordenada y conmuta con traslaciones comunes. Para la monotonía, al bajar una coordenada por la letra elegida se baja también cada coordenada anterior empatada con ella. Si una coordenada del estado superior coincide con la del inferior y baja por un empate, se da el mismo empate en el inferior por el orden de los índices. La letra que suma uno a todas conserva el orden. Esto prueba las dos propiedades, aun atravesando cero sin matar.

Por ello, si en un instante determinista de un lado el estado vivo pertenece a $[0,L]^3$, $L=\lceil K_2 h\rceil$ suficientemente grande, se puede mayorar el peso restante de ese lado por el de una evolución libre desde $(L,L,L)$ en las mismas letras posteriores, con supervivencia hasta el fin y valor terminal de $H_q$. Usamos que $H_q$ es creciente en las tres entradas. La integral del nuevo peso sobre las letras posteriores es $H_q[L]\le K h^3$ por armonicidad. La distancia coordenada a coordenada entre los dos estados queda a lo sumo $L$ en el futuro. Luego si se exige además un retorno de la evolución original a $a\le3b+2$ a partir de una demora $\ge c_0R$, la integral del peso mayorante con la condición necesaria de retorno a $a\le3b+2+L$ cuesta a lo sumo
$$
                     K h^3\min(1,h/\sqrt R) .                      \tag{3}
$$
Basta aplicar [146, (3)] a la ley transformada desde $(L,L,L)$ con inicio del ensayo $c_0R$, para $0<c_0\le1$ y $R\le\lambda$. Si $c_0R<L^2$ o $c_0R<1$ se usa la cota total y se aumenta el polilogaritmo. Se admite cambiar $L$ y el umbral de retorno por otros múltiplos polilogarítmicos de $h$.

### 3. Llegadas alejadas

Primero, en el suceso ensayado, la coordenada $c$ en el lado de las llegadas es $\le K h$ cerca de éstas si $|u|\ge8d$. Damos la verificación. Con el orden exterior, al restar el libre de sólo $E,F$ en $[-t,t]$ se obtienen [145, (1)] y la primera línea de [145, (2)] con $L^\circ=0$. En particular $x,y\ge G-K_0$, $z\le G$. Se admite $z=-\infty$ si falta la clase de ambas visitas. Cada empalme que da una cota inferior para $z$ construye de hecho una palabra de esa clase. El prefijo de $Y$ antes de $u$ recoge todos los puntos de $E$ anteriores y el sufijo de $X$ desde $v$ recoge todos los de $F$ desde $v$ inclusive, por optimalidad en sus clases.

Si $v<u$ podemos unir el prefijo de $X$ anterior a $v$ y el sufijo de $Y$ desde $u$, agregando todos los puntos de $i$ en $(v,u)$. Así
$$
          z\ge x+y-A(u-)-C(v-)+N_i(v,u).
$$
Restando el incremento de $A$ sobre esa misma longitud, $A(v-)+C(v-)\ge-2K_0-Kh$. Si $u<v$ y $X$ tiene una marca de $i$ antes de $u$, se une $X$ hasta antes de $u$ e $Y$ desde $u$. Se pierden a lo sumo $N_i(u,v)$ marcas interiores y
$$
             A(u-)+C(v-)\ge x+y-z-N_i(u,v).
$$
Al recuperar $C(u-)-C(v-)$ resulta $A(u-)+C(u-)\ge-2K_0-Kh$. Si $X$ empieza a usar $i$ en $u'\in(u,v)$, tenemos
$$
   x\le A(u'-)+C(v-)+N_i[u',v).
$$
Se usa la cuenta en su propia longitud para obtener $A(u'-)+C(u'-)\ge-K_0-Kh$. En todos los casos $P-Q$ es el opuesto de $A+C$ salvo la unidad en el futuro y el convenio de lados. La variación en §2 prueba la afirmación.

Agrupemos en cada lado según $j_0=\lfloor |u|/d\rfloor\ge8$. Usamos como $I_0$ de [158] la franja de radios $[(j_0-4)d,(j_0+5)d]$ del lado correspondiente. Su ampliación $I_1$ tiene extremos radiales
$$
                   t_0=(j_0-5)d,\quad t_1=(j_0+6)d .
$$
Está dentro de $[-t,t]$ por la tercera condición de §1 y no toca el origen. En $t_0,t_1$ se tiene $c\le K h$ por lo que acabamos de probar. Antes de $I_1$ sólo conservamos $\mathcal O(t_0)$ y $P(t_0)-Q(t_0)\le Kh$. Bajo la ley libre su probabilidad es
$$
                     \le (K/h)\,(1+j_0)^{-3/2}.                   \tag{4}
$$
Para justificarlo, a tiempo $s\ge1$ la densidad de masa del paseo $P-Q$ con orden y extremo $r\ge0$ es $p_s(r)-p_s(r+2)$ por reflexión en $-1$, donde $p_s$ es la masa sin orden. Esa diferencia vale $(r+1)p_s(r+1)/(\mu s)$, restando en la serie $\sum_{a\ge0}e^{-2\mu s}(\mu s)^{2a+r}/(a!(a+r)!)$ después de trasladar el índice de la segunda masa. Además $\max_r p_s(r)\le C/\sqrt s$ por el átomo de Poisson. Sumar hasta $Kh$ y usar $t_0\ge c j_0d$ da (4). En el otro lado conservamos $\mathcal O(d)$ que cuesta $\le C/h$ por la misma reflexión sumando hasta infinito.

Desde $t_1$ en el primer lado y $d$ en el otro mayoramos por estados $(L,L,L)$ de §2. En efecto las tres coordenadas están entre cero y $c$, y para el otro lado basta la variación hasta $d$. El peso mayorante posterior y los dos ensayos previos recién indicados no leen el interior de $I_1$. El suceso necesario de [158] en $I=[-t,t]$ cuesta condicionalmente $\le K h^{-5}$. Retiramos todas las restricciones originales salvo las necesarias antes de integrar, incluyendo la regularidad usada para deducirlas. Resulta un precio por índice $j_0$ a lo sumo
$$
   (K/h)(1+j_0)^{-3/2}(C/h)\cdot K h^{-5}\cdot K h^6
                         \le (K'/h)(1+j_0)^{-3/2}.
$$
Esto suma para la primera línea de (2). Para la segunda basta tratar $R\ge 100d$. En $j_0d\ge R/2$, la suma de los factores $(1+j_0)^{-3/2}$ da el factor adicional $C h/\sqrt R$. En los demás, $t_1\le3R/4$ y $d\le R/4$. Se paga (3) en el lado del retorno, sumando las dos opciones. Esa restricción del mayorante tampoco lee el interior de la ventana y da el mismo factor con pérdida polilogarítmica.

### 4. Llegadas centrales y unicidad de la caída

Para $|u|<8d$ tenemos las dos llegadas en $[-12d,12d]$. Aquí no basta perder los dos factores del orden en (4) y en el lado opuesto. Los recuperamos juntos con Mecke.

En la integral (1) para este caso trasladamos todo el origen a $s$ y promediamos en $0\le s\le d$ con $ds/d$. Así las palabras se leen en $[s-T,s+T]$ y la marca añadida de $F$ está en $s$. Podemos realizar las cuatro filas libres en el intervalo fijo $[-T,T+d]$, con las mismas tasas y la orientación física común. La traducción no cambia la integral. Por Mecke el promedio es la integral en esas cuatro filas, **sin** marca añadida, de
$$
 \frac1{\mu d}\sum_{s\in F\cap[0,d]}
       \mathbf1_{\{\text{condiciones al tomar la caída en }s\}}\,
         \prod_{\pm}\mathbf1_{E_{l_\pm}^\pm(T)}
                           H_q(\mathbf a^\pm(T)).                  \tag{5}
$$
En cada término las holguras se leen desde $s$ sin la marca allí y la condición de las cadenas sí utiliza esa marca. Los fallos de regularidad se pueden quitar antes o después de este paso por momentos del total.

Hay **a lo sumo un término no nulo**. En efecto la función que gana uno en cada marca de $E$ y pierde uno en cada marca de $F$, con un origen de alturas común, debe alcanzar su máximo en el lado izquierdo de $s$ en $[s-t,s+t]$ y ser estrictamente inferior a él después de $s$ en ese intervalo. Dos elecciones $s_1<s_2$ se incluirían una a otra con los dos lados, por $t\ge128d$, en contradicción con esa desigualdad estricta.

Las condiciones implican para cualquier término no nulo el mismo ensayo de [158], en las palabras sobre el intervalo fijo
$$
                I=[-3t/4,3t/4],\qquad I_0=[-12d,13d].
$$
En efecto $I$ está dentro de $[s-t,s+t]$ y contiene $[s-t/2,s+t/2]$, así que al restringir $X,Y$ se conservan todas sus marcas interiores y ambas llegadas. Las partes que se pierden son exactamente todas las marcas de $E$ antes de $I$ y todas las de $F$ después de $I$ para las dos cadenas, por optimalidad. Cualquier mejora en la clase respectiva se extendería por esas mismas marcas, y también el libre de $I$ se puede extender agregándolas. Esto conserva la optimalidad de clase y el déficit $\le K_0$. Las llegadas filtradas en §1 satisfacen las condiciones de [158]. Por tanto el precio en el interior de $I_1=[-13d,14d]$ es $\le K h^{-5}$ con exterior arbitrario. En particular no se requiere aplicar esta cota después de elegir $s$.

Construimos un único peso mayorante para todos los posibles $s$, sin usar $I_1$. En cada lado usamos el tramo común de radios de tiempo físico entre $16d$ y $T-d$, es decir, desde $\pm16d$ hasta $\pm(T-d)$ en la orientación correspondiente. En la regularidad los estados vivos a la entrada de estos tramos tienen coordenadas en $[0,L_0]$ con $L_0=\lceil K_3 h\rceil$, por §2. Al final del tramo común queda una longitud de a lo sumo $2d$ hasta el extremo real, donde el cambio en cada holgura tiene módulo $\le L_0$, aumentando $K_3$. Desde el estado $(2L_0,2L_0,2L_0)$ al principio del tramo común, la evolución domina a la real allí por al menos $L_0$ y a lo sumo $2L_0$ en cada coordenada. Por monotonía de $H_q$ el peso de supervivencia y valor terminal en el tramo común domina así el peso de todo el lado hasta el extremo real. La integral de este mayorante en ambos lados es $\le K h^6$.

Para el retorno con $R\ge100d$ se puede exigir en uno de los dos tramos comunes que su primera coordenada baje hasta $\le3b+2+3L_0$ tras una demora de al menos $R/2$. En efecto, desde el origen trasladado hasta el comienzo del tramo común transcurre a lo sumo $17d$. Si el retorno se da en la parte sobrante al final, basta ensayar el final del tramo común, por la cota de variación y $T\ge t\ge4R$. De nuevo (3) da el precio adicional $\le K h/\sqrt R$, pues el mayorante sólo utiliza tramos de longitud fija y origen fijo.

En (5) usamos la unicidad, el ensayo en $I$ y este mayorante. El precio total es $\le(\mu d)^{-1} K h^{-5} K h^6\le K'/h$ sin retorno, y con retorno se conserva el factor adicional. Esto termina (2). La unicidad sirve en (5) después de pasar a una ventana y dos pesos comunes. Contar por separado cada origen potencial en una longitud $d$ perdería dos potencias de $h$.

---

<a id="capitulo-160"></a>

## [160] Precisión de raíz cuadrada en la ley de una pareja

Comparamos las tasas correspondientes a $\lambda$ y $2\lambda$, con la altura de la raíz suficientemente grande y el mismo truncamiento en ambas comparaciones. Para el signo negativo se divide según la separación de las dos llegadas. Esto permite que la probabilidad del ensayo y la de un retorno tardío se compensen con el precio de variar las tasas, usando [159, (2)].

### 1. Resultado y paso a las tasas físicas

Sea $N_\lambda=\lceil\lambda^{120}\rceil$, $i_\lambda=\lfloor N_\lambda/2\rfloor$ y
$$
          j(\lambda)=\lambda^2\mathbb E_{N_\lambda} Z_{i_\lambda},
$$
con la duración por fila igual a $\lambda$ y el convenio de [142, §1]. Con $J_*$ de [147, (1)], para todo $\epsilon>0$,
$$
                  |j(\lambda)-J_*|\le C_\epsilon
                                     \lambda^{-1/2+\epsilon}.      \tag{1}
$$
Vale también por partes positiva y negativa con las constantes respectivas de [147]. En particular, por [144, (1)] vale en cualquier raíz determinista de altura $M\in[\lambda^3,\lambda^P]$ de grado fijo con márgenes proporcionales, tomando el radio $\lceil\lambda^{3/2}\rceil$ para la comparación de las parejas. Esta última extensión se afirma para la media con signo.

Por [153, (1)] ya sabemos que $j(\lambda)\to J_*$, también con la correspondiente separación por signos. Nos bastará la estimación de $|j(\lambda)-j(2\lambda)|$ al orden indicado, pues podremos sumar en $\lambda,2\lambda,4\lambda,\ldots$ con $0<\epsilon<1/2$. Tomamos $0<\eta<1/10$ fijo, $m=\lfloor(1/2-\eta)\log_2\lambda\rfloor$ y usamos las escalas
$$
          h=1,2,4,\ldots,2^m,\qquad U=\lambda^{20},\quad V=\lambda^{40}.
$$
Para $\sigma=\lambda,2\lambda$ ponemos $\mu_\sigma=1+\sigma^{-1/2}$ y $q_\sigma=1/\mu_\sigma$. Todas las potencias y polilogaritmos de corte que siguen se eligen **comunes** a ambas tasas en función de $\lambda$. En particular usaremos enteros
$$
         b_0=\lceil K_0\rceil,\qquad b_h=\lceil K_1 h\rceil
                   \quad(h\ge1),\qquad K_1\ge 2 b_0 ,
$$
para polilogaritmos suficientemente grandes, que indicaremos en §2.

Definimos funcionales en las palabras físicas de [159, §1] leídas hasta $t$ desde el origen en ambos sentidos. Exigimos siempre el orden exterior en ambos lados hasta $t$, y en caso contrario damos valor cero. Para las ganancias $x,y,z,G$ de [145, (1)–(2)] con $L^\circ=0$ usamos estas dos reglas.

* $F_0(t)$ es $\Psi_{b_0}$ de [145, §1], incluyendo el indicador correspondiente.
* Para $h\ge1$ usamos $b_0<G\le b_h$, $G-z\le b_0$, $x>z$, $y>z$ y $Z=G+z-x-y<0$. Si se cumplen, elegimos en cada clase de $x,y$ la primera lista óptima de marcas interiores en orden lexicográfico de los tiempos, con prioridad a la lista más corta si una es prefijo de otra. Sea $u$ la primera marca de la lista de $y$ y $v$ la primera caída de $C$ después de la última marca de la lista de $x$. Exigimos que exista $v$, que ambas listas y $v$ estén en $[-t/2,t/2]$ y que
$$
             h^2\le |u-v|<4h^2 ,
$$
  omitiendo la cota inferior para $h=1$. Definimos $F_h(t)=Z$ si se satisfacen todos estos requisitos y cero en los demás casos.

Tenemos $|F_0|\le4b_0$ y $|F_h|\le b_0$ para $h>0$, pues $x,y\le G$. Cada $F_h(t)$ está soportado en las dos supervivencias de [147, §2] con nivel $b_h$ (incluido $h=0$). Además, para $h>0$ el suceso $\{F_h(t)\ne0\}$ implica $\mathcal B_h(t)$ de [159, §1] con umbral $b_0$. En efecto, los óptimos de clase se completan en las filas $E,F$ antes y después de cada lista. Sus déficits son $\le b_0$ y la primera caída de $C$ después de la lista de $x$ es la primera marca de $F$ en esa cadena. La marca añadida en cero se cuenta en este procedimiento.

### 2. Costo del truncamiento

Con $\mathcal M$ de [159, §1] afirmamos que para todo $\epsilon'>0$ y las dos elecciones de $\sigma$,
$$
 \left|j(\sigma)-q_\sigma^4\sum_{h\ge0}
                  \mathcal M_{\mu_\sigma,b_h}[F_h(U)]\right|
                   \le C_{\epsilon',\eta}
                                \lambda^{-1/2+\eta+\epsilon'}.     \tag{2}
$$
En esta suma y las siguientes $h\ge0$ indica cero y la lista diádica de §1.

Primero usamos los funcionales en la raíz física de $N_\sigma$ filas, trasladando al origen la última caída del máximo privado en el problema sin las dos filas. En el dominio temporal original completo no imponemos la condición de mitad interior. Las dos caras se restan en sus valores en el lado izquierdo de la caída, con lo cual se toma $L^\circ=0$. En la regularidad de [145, §1], simultánea a potencia de fallo tan grande como sea necesario, $G-z\le b_0$ para $K_0$ suficientemente grande. Así para $G\le b_0$ se recupera exactamente el valor de $Z_{i_\sigma}$ por $F_0$ y para $G>b_0$ sólo puede contribuir el signo negativo, con $x,y>z$.

Las llegadas $u,v$ de las listas elegidas en este caso son admisibles en [141, (2)]. Para $v$ sea $w$ la última marca de la lista en la fila $i_\sigma$. La primera caída de $C$ posterior a $w$ pertenece a un sufijo óptimo que comienza en esa marca de caída. En efecto el valor se mantiene desde $w$ hasta antes de la caída, y una cadena que lo realiza partiendo de allí debe usar esa marca, porque sin ella el valor baja. Sirve también desde $w$. Si no hay caída, se usa la ausencia de llegada. Se completan los otros tramos por optimización libre, pues $x,y$ son estrictamente mayores que $z$. Por [141, (2)] con $L_0=\lambda^{1-2\eta}\le\sigma$, la contribución, después de multiplicar por $\sigma^2$, de las ausencias y de las separaciones fuera de la lista es $\le C_{\epsilon',\eta}\lambda^{-1/2+\eta+\epsilon'}$. El límite superior excluido $4\cdot 2^{2m}$ supera $L_0$.

En cada intervalo de separaciones restante, [153, (2)] da $G\le K(1+\sqrt{|u-v|})\le b_h$ con $K_1$ suficientemente grande. Se usa la prueba de esa desigualdad, por empalmes y módulos simultáneos de las cuentas, válida para todas las distancias $\le\sigma$, pues $4\cdot2^{2m}\le\sigma$ para $\lambda$ grande. Los intervalos de separaciones son disjuntos. Así la suma recupera el funcional en el complemento de las excepciones indicadas.

Para el recorte a $[-U,U]$ repetimos [145, §2] con distancia de corte $U/8$ en la aplicación de [119, (1)]. Salvo probabilidad $\le K\sqrt{\sigma/U}+O_A(\lambda^{-A})$, **todo** óptimo de los cuatro problemas (libre, visita de cada fila y visita de ambas) que usa las filas retiradas tiene sus marcas interiores en $[-U/4,U/4]$. En efecto tienen todos déficit $\le b_0$, el tiempo en esas filas es $\le K\sigma$, y otra elección exigiría en la caja privada dos cruces a distancia al menos $U/8$ y déficit $K\sqrt\sigma$. Se conserva $F_0$ porque se preservan los máximos con exigencias. Para los otros funcionales se preservan también $G,z,\max(x,z),\max(y,z)$, de modo que se conservan las desigualdades estrictas $x>z$, $y>z$ y sus negaciones. Bajo ambas desigualdades, **todas** las listas de las clases de $x,y$ que realizan los máximos se conservan. Las elecciones son las mismas. La caída posterior a la última marca de la lista de $x$ ocurre antes de $U/2$ en coordenada trasladada, pues por [07, (MC3)] en el corredor la caída total en un intervalo de longitud $U/8$ es positiva. Se aplican los márgenes de [145, §2] con $\sigma\asymp\lambda$ y $U\ll w_{N_\sigma}$. Esto justifica la restricción de mitad interior, incluso en los casos de separación que iban a quedar fuera de la lista.

Los $F_h$ acotados se transfieren a la ley de [145, (4)] con tasa $\mu_\sigma$ por la desintegración de [145, §2]. En efecto las caras se usan sólo a través de sus incrementos desde el último máximo, y con alturas $N_\sigma$ los errores de variación total se mantienen $\le K\sqrt V/s_{N_\sigma-2}+K\sqrt{U/V}+O_A(\lambda^{-A})$. Las excepciones de los recortes y de la transferencia se pagan contra la suma de los topes, que es polilogarítmica. Las de regularidad de las ganancias originales se pagan por momentos antes de aplicar los topes.

Aplicamos ahora [146, (5)] a los dos semiejes como en [147, (7)] con cada funcional, pues por construcción está soportado en las dos supervivencias con $b_h+1\le\sqrt\sigma$. El precio por lado antes de la multiplicación por $\sigma^2$ es $\le K\lambda^{-8}$, usando $U=\lambda^{20}\asymp\sigma^{20}$ en la demostración de [146, (5)]. El orden exterior sigue incluido en el integrando. El prefactor del resultado en la medida $\mathcal M$ es $\sigma^2(1-q_\sigma)^4=q_\sigma^4$. Esto prueba (2).

### 3. Desde un horizonte hasta el siguiente

Fijamos $\mu=1$ o $\mu=\mu_\sigma$ y $b=b_h$. Sea $t_h=128(b_h+1)^2$. Para $t_h\le r\le r'\le U$ y $r\le\lambda$ se tiene
$$
 \begin{split}
   \mathcal M_{\mu,b}[|F_h(t_h)|]&\le K/(1+h),\\
   \mathcal M_{\mu,b}[|F_h(r')-F_h(r)|]&\le K/\sqrt r.
 \end{split}                                                       \tag{3}
$$
Aquí los polilogaritmos son uniformes en las escalas usadas. Para $h>0$ la primera desigualdad sigue de [159, (2)]. Para $h=0$ basta la masa total $H_q[b_0]H_q[b_0+1]\le K$.

En ambas supervivencias, si después de $r/4$ y hasta $r'$ ninguna primera coordenada baja hasta $3b+2$, la comparación de [147, §2] implica que toda palabra que use una marca interior fuera de $[-r/4,r/4]$ tiene ganancia menor que $-b$. Tampoco cambia el orden exterior entre $r$ y $r'$. En particular se conserva $F_0$ para su propio nivel. Para $h>0$ se conservan $G$ y el test $G-z\le b_0$ cuando $G>b_0$, pues se necesita $z>0$ en tal caso. Si además $x>z$ e $y>z$, las listas de óptimos permanecen idénticas y todas están en $[-r/4,r/4]$. Si falla alguna desigualdad estricta, tampoco puede pasar a cumplirse al agrandar la ventana sin un retorno. Para la hora $v$ basta que haya una caída de $C$ en $(r/4,r/2)$. La ausencia cuesta menos que cualquier potencia en $\mathcal M_{\mu,b}$, por la ley de Poisson en la medida libre, el peso (1) de [159] y $r\ge128(b_0+1)^2$ eligiendo $K_0\ge\log^2(2+\lambda)$. Así, salvo esa excepción, todo cambio necesita el retorno tras $r/4$.

Para $h>0$ una de las dos evaluaciones no nulas exige su ensayo $\mathcal B_h$. Aplicamos [159, (2)] con $T=r'$, $R=r/4$ a $t=r',r$ por separado, manteniendo para las dos la misma ley hasta $T$. Para $h=0$ usamos [146, (3)] con la masa total polilogarítmica y los niveles $b_0,b_0+1\le\sqrt{r/4}$. Esto demuestra la segunda línea de (3).

### 4. Variación de las tasas

Sea $W=\lambda^{1-\eta}$. Para $\lambda$ grande, todos los $t_h$ son menores que $W$. Entre $t_h$ y $W$ se aplica la estimación de densidades de [153, (4)] con los pesos **sin normalizar**. En concreto, sobre prefijos de longitud $s\in[t_h,W]$, salvo conjuntos de masa de potencia arbitraria para ambas medidas,
$$
 \left|\frac{d(q_\sigma^4\mathcal M_{\mu_\sigma,b_h})}
               {d\mathcal M_{1,b_h}}-1\right|
                             \le K\sqrt{s/\lambda}.                \tag{4}
$$
Para verlo, los dos prefijos vivos son los mismos y cada cociente de pesos finales es el de [146, (1)] en un mismo estado. Como $b_h+1\le\sqrt s$ y los dos contadores exteriores en cada lado distan de $s$ en $\le K\sqrt s$ fuera de las excepciones, la mayor holgura es $\le K'\sqrt s$. Esto acota en módulo los logaritmos de los cocientes de las funciones armónicas por $K\sqrt{s/\lambda}$. Lo mismo para las densidades de Poisson, por cancelación de la deriva lineal al desarrollar $\log\mu_\sigma$, y para el prefactor. El costo de las excepciones sigue siendo arbitrario por el grado polinómico de las densidades (1) de [159] respecto de sus propias medidas libres. Como $s\le W$, se obtiene (4).

Desde $t_h$ hasta $W$ duplicamos el horizonte, acortando el último paso. En el radio inicial la variación de la integral de $F_h(t_h)$ al cambiar las tasas según (4) es $\le K\sqrt{t_h/\lambda}/(1+h)\le K'/\sqrt\lambda$ por (3). En cada paso de $r$ a $r'\le2r$ aplicamos (4) al radio mayor sobre el incremento $F_h(r')-F_h(r)$. El costo es $\le K\sqrt{r'/\lambda}/\sqrt r\le K'/\sqrt\lambda$. Para pasar de $W$ a $U$ en la ley de tasa $\mu_\sigma$ usamos (3) con $r=W$, a costo $K/\sqrt W$. Sumando los radios y las escalas de separación se obtiene para cada $\sigma$ el mismo término de referencia,
$$
 \left|q_\sigma^4\sum_{h\ge0}\mathcal M_{\mu_\sigma,b_h}[F_h(U)]
                  -\sum_{h\ge0}\mathcal M_{1,b_h}[F_h(W)]\right|
                       \le K\lambda^{-1/2+\eta/2}.
$$
Esto usa sólo integrales finitas y no exige que el término de referencia converja por sí mismo. Con (2), eligiendo $\eta,\epsilon'$ menores que $\epsilon/3$ y sumando las diferencias como en §1 queda (1).

Las partes positiva y negativa se conservan en (2) por la disjunción de las clases en el cálculo físico y por los mismos precios absolutos de los términos descartados. Para los cambios de horizonte y de ley se usan respectivamente la propiedad de Lipschitz de ambas partes y el mismo tope de módulo. Esto demuestra también el enunciado por signos.

---

<a id="capitulo-161"></a>

## [161] Tres correcciones al centro hasta el exponente 39/49

Resultados para OSBD de Poisson de tasa uno. Distinguimos el rango con tres correcciones del rango con la forma física y una pendiente de apoyo exactas, que sigue siendo todo $0<a<1$ fijo por [59].

### 1. Forma y coeficiente

Sea $\ell\to\infty$. Escribimos, como en [148, (1)],
$$
 v_3(\ell)=\frac{\kappa}{\ell}-\frac{b_P}{\ell^{3/2}}
                   +\frac{c_{\rm fis}}{\ell^2},
 \qquad c_{\rm fis}=c_{\rm ind}-J_*>0.425,\qquad
        g_3(\ell)=\ell+2\sqrt\ell-v_3(\ell).
$$
Se usan $\kappa,b_P$ de [114, §1], $c_{\rm ind}$ de [143, §1], $J_*$ de [147, (1)] y el signo de [149, (1)]. Con $g$ de [56, §1], para cada $\epsilon>0$,
$$
                 |g(\ell)-g_3(\ell)|
                     \le C_\epsilon\ell^{-21/10+\epsilon}.         \tag{1}
$$
En efecto [157, (1)] en la raíz de [160, §1] da
$$
 \ell+2\sqrt\ell-g(\ell)
       =\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                      +O_\epsilon(\ell^{-21/10+\epsilon}).
$$
Por [143, (1)] y [160, (1)] la diferencia de los dos primeros términos del lado derecho respecto de $v_3(\ell)$ es $O_\epsilon(\ell^{-5/2+\epsilon})$. Se obtiene (1), también con error uniforme para argumentos comparables con $\ell$. Conservamos por [115, (2)] la cota de cualquier pendiente de apoyo, $b_\ell=\beta+\kappa\ell^{-2}+O_\epsilon(\ell^{-5/2+\epsilon})$ con $\beta=1+\ell^{-1/2}$. No se deriva el resto de (1).

### 2. Una altura

Para $k\ge1$ entero, $\ell=t/k$ suficientemente grande y $k\le\ell^\nu$, $\nu\ge1$ fijo, en cualquier perfil medible entre semilla y plano, se tiene para $0<\gamma<1/2$ y $\epsilon>0$ fijos
$$
 \sup_z\left|\Pr\left\{\frac{h_G(t,k)-k g_3(\ell)}{\sqrt t\, k^{-1/6}}
                                     \le z\right\}-F_{\rm GUE}(z)\right|
    \le C_{\nu,\gamma,\epsilon}
               \left(\ell^{-\gamma}+k^{-2/3}
                          +k^{2/3}\ell^{-13/5+\epsilon}\right).     \tag{2}
$$
Aquí $F_{\rm GUE}$ es la distribución de Tracy–Widom GUE. En efecto la traslación determinista normalizada por $\sqrt\ell k^{1/3}$ cuesta a lo sumo $C_\epsilon k^{2/3}\ell^{-13/5+\epsilon}$ por (1), y la función de distribución límite es de Lipschitz por [63, (1)] con $m=\infty$ y perfiles puntuales. Se usa [75, (1)] en el umbral trasladado. En particular hay convergencia para $k,\ell\to\infty$ con $1\le\nu<39/10$, escogiendo $\epsilon<13/5-2\nu/3$.

### 3. Campo reiniciado

Tomamos $K,\ell\to\infty$, $1\le\nu<39/10$ fijo, $K\le\ell^\nu$, $T=K\ell$ y escalas deterministas $\tau\sim 2\ell K^{2/3}$, $\sigma\sim\sqrt\ell K^{1/3}$. Sea $z=(x,s;y,t)$ con $s<t$. Tomamos las cajas de [59, §1] en los relojes originales, ambas columnas incluidas, desde $\Phi(x,s)=(Ts+\tau x,\lfloor Ks\rfloor)$ hasta $\Phi(y,t)=(Tt+\tau y,\lfloor Kt\rfloor)$ con intervalo temporal cerrado a izquierda y abierto a derecha. Se admiten ambos redondeos de tiempo de [59, §2]. Con
$$
           \chi_3(z)=K g_3(\ell)(t-s)+\beta\tau(y-x)
$$
en el acoplamiento de [59], para cada compacto $\mathcal C\subset\{s<t\}$,
$$
 \sup_{z\in\mathcal C}\sup_{S\le G\le F}
  \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_3(z)}{\sigma}
                              -\mathcal L(z)\right|
                                  \xrightarrow{\mathbb P}0 .       \tag{3}
$$
Incluimos el valor infinito del error en caso de falta de finitud. Las interpolaciones multilineales de malla determinista de paso tendiente a cero, asignando cero a los vértices inválidos o no finitos, convergen en ley en la topología uniforme en compactos, incluso eligiendo los perfiles según los relojes de manera medible en los vértices.

En efecto, en $\mathcal D_R$ de [87, §1] la diferencia normalizada de los centros tiene módulo a lo sumo
$$
         C_\epsilon R(K^{2/3}\ell^{-13/5+\epsilon}
                                    +K^{1/3}\ell^{-3/2}) .         \tag{4}
$$
El primer sumando viene de (1), el segundo de la pendiente. Las dos potencias tienen margen estricto para $\epsilon$ suficientemente pequeño. Se aplica [59, (2)] y para las interpolaciones se usa la continuidad del paisaje en un compacto agrandado como allí. Se conserva la convergencia conjunta al mismo paisaje que los campos libres de [116, §2] en esos relojes, ya que $\nu<6$.

Con las perturbaciones, unidades y $B_0$ fijo de [87, §1], se conserva la cota de error de [116, (3)] usando $\chi_3$ para OSBD y manteniendo los otros centros de esa fórmula. Basta elegir $\rho>0$ tal que para $R=K^\rho$ se tenga (4) de tamaño $o(R^{-4})$, con $\rho$ estrictamente menor que el exponente de [116, (3)]. En ese dominio reducido el otro error también es $o(R^{-4})$ con probabilidad al menos $1-C_{\nu,B_0}R^{-100}$ y se obtiene la cota $R^{-4}$ para la suma. Para equivalentes arbitrarios sólo se usa la conclusión cualitativa.

En términos de $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$, con $a$ fijo, $a/(1-a)<39/10$ equivale a $a<39/49$. Por consiguiente las conclusiones de convergencia de (2) y (3) cubren $0<a<39/49$. El error de (1) no determina si el centro de tres correcciones funciona en el extremo.

---

<a id="capitulo-162"></a>

## [162] Retorno de cuatro letras por tablas

Refinamos la estimación de la primera contribución en [149, (2)]. Los cálculos enteros se pueden reproducir con `python3 -B avances/verificar_pareja.py` desde el directorio de esta línea.

### 1. Una serie positiva

Tomamos los saltos de la palabra libre de cuatro letras de tasas uno en [146, §1], desde el estado cero. Las letras equiprobables son, en orden, $Q,N_1,N_2,P$. La muerte es el primer paso con $P-T_2<0$. Para $G_4$ de [149, §3], probabilidad de muerte por una letra $Q$, se tiene
$$
  G_4=\frac14\sum_{m\ge r\ge z\ge0}
     \frac{(r-z+1)\,f^{(m,m,r,z)}}{4^{2m+r+z}},\qquad
      f^\rho=|\rho|!\frac{\prod_{i<j}(y_i-y_j)}{\prod_{i=1}^4 y_i!},
                  \qquad y_i=\rho_i+4-i .                         \tag{1}
$$
En efecto, por la actualización de [146, §1] sólo se muere por $Q$ desde el estado $(0,0,0)$. Antes de esa letra final la palabra tiene libre igual a la cuenta de $P$ por [146, §2], y las cuentas de $P,Q$ coinciden. Recíprocamente si esas cuentas son $m$ y el libre vale $m$, hay supervivencia en todo el prefijo. Al final $Q\le T_1\le T_2\le P=Q$ y el estado es cero.

En la correspondencia de [69, §2], la forma tiene $m$ columnas, cada una con una letra $Q$ en el primer lugar y $P$ en el último. Las columnas son estrictas y cada letra extrema aparece $m$ veces. Por tanto la forma es $(m,m,r,z)$ con $0\le z\le r\le m$. Al quitar las dos letras extremas de cada columna queda una tabla semiestándar de forma $(r,z)$ en $N_1,N_2$. Hay $r-z+1$ posibilidades, según el número de letras $N_1$ entre las $r-z$ columnas de altura uno. La operación es reversible porque las alturas originales decrecen débilmente de izquierda a derecha. Al reponer $P$ en cada pie, sus apariciones en cada fila forman un segmento final. Por [69, (4)] hay $f^\rho$ tablas de registro posibles. Se multiplica la probabilidad de cada palabra por $1/4$ para la siguiente letra y se suman los tiempos disjuntos de muerte. Así se prueba (1).

### 2. Un encierro finito

Sea $n_k(e)$ la cantidad de palabras vivas de longitud $k$ con holguras $e=(a,b,c)$ al final, sin desplazamiento. Se inicia con un uno en $(0,0,0)$, todas las demás cuentas nulas. Por cada estado se añade la cuenta completa al sucesor de cada letra de [146, §1] con primera coordenada no negativa. El conteo con muerte previa por $Q$ se actualiza por
$$
                    d_0=0,\qquad d_{k+1}=4d_k+n_k(0,0,0).
$$
Se tiene, para cualquier $k$,
$$
               4^{-k}d_k\le G_4\le 4^{-k}\left(d_k+\sum_e n_k(e)\right).
$$
En efecto para morir después de $k$ pasos se requiere la supervivencia hasta $k$. No hay hipótesis de tasa de convergencia. La recurrencia entera, comprobando también los sumandos $n_k(0,0,0)$ con (1) para $0\le k<60$, da
$$
 \begin{split}
        d_{60}&=380046639885429356628282727276149252,\\
        \sum_e n_{60}(e)&=6532358949880308703638794600346620.
 \end{split}
$$
Así, con $p_1$ de [149, §2],
$$
 \begin{split}
     0.28591531&<G_4<0.29082972,\qquad
                    p_1=(4-G_4)^{-1}>0.269245,\\
     J_*^+&\le (2+\sqrt3-G_4)^{-1}<0.290595 .
 \end{split}                                                       \tag{2}
$$
Usamos [149, (5)–(6)] y $\sqrt3>1.732050$.

### 3. Una contribución positiva

Damos también una cota en la otra dirección,
$$
                           J_*^+\ge 5/1024 .                        \tag{3}
$$
Para un nivel entero $l\ge0$ escribimos $\mathcal M_l=H_1[l]\mathbb R_{1,l}$ en un solo semieje crítico. Trabajamos por saltos. Los tiempos no modifican el orden de las palabras y hay infinitos saltos casi seguramente en la ley transformada. Por [146, (2)] o la descripción de un paso, al restringir a un prefijo de $k$ letras su masa es $4^{-k}H_1(\mathbf d+l\mathbf 1)$ si sobrevivió con el desplazamiento $l$, donde
$$
               \mathbf d=(P-T_2,P-T_1,P-Q),
               \qquad \mathbf 1=(1,1,1).
$$
Tras un prefijo fijo de longitud $k$ legal a nivel $l$, la masa de requerir además $\mathbf d_1\ge r$ desde entonces para siempre es al menos
$$
                4^{-k}H_1(\mathbf d-r\mathbf 1)
                                 \qquad (r\ge-l).                   \tag{4}
$$
La función se pone cero en estados con primera coordenada negativa. Se exige la condición hasta cualquier número finito de letras posteriores y se minora el valor terminal por la función trasladada. El resultado es el lado derecho por armonicidad y la conmutación de las actualizaciones con las traslaciones comunes. Se toma límite decreciente bajo la medida finita. Esta comparación sólo necesita la legalidad con desplazamiento antes del tiempo elegido.

Pedimos en el pasado el prefijo $P,P,P,N_1,N_2$, con $N_1=j,N_2=i$, y desde entonces $P-T_2\ge1$. Al final del prefijo el estado sin desplazar es $(1,2,3)$, el orden exterior se cumple y la ganancia máxima unilateral es $-1$, alcanzada usando ambas letras interiores. El requisito posterior impide que sea superada por [147, (3)]. Su masa con $\mathcal M_b$ es al menos $4^{-5}H_1(0,1,2)=5/1024$. En el futuro pedimos desde el origen $P-T_2\ge0$, con masa al menos uno para $\mathcal M_{b+1}$ por (4). Ahí la ganancia unilateral es a lo sumo $-1$ por la caída en cero. También se cumple el orden exterior. Las palabras que usan marcas interiores en ambos semiejes no mejoran el valor por la partición de [147, §2]. Así para $b\ge1$ se tiene $G=0$, $z=-1$ y $x,y\le-1$ antes del piso, con lo que $F_b(\infty)=1$. Multiplicando las masas y pasando al límite de [147, (1)] se obtiene (3).

---

<a id="capitulo-163"></a>

## [163] Signo estricto de la interacción entre dos filas vecinas

Comparamos las dos partes de [147, (1)]. Una causa del signo negativo es que las dos omisiones por separado se pueden realizar con ganancia alta pero para pasar por ambas filas hay que recoger las marcas interiores en orden. Las dos optimizaciones que omiten una fila pueden usar el orden opuesto. Contaremos familias de estos sucesos con una estimación inferior para su prolongación a tiempo infinito.

### 1. Resultado

Con las convenciones de [147, §1], [148, §1] y [162, §3],
$$
       J_*^->0.33412,\qquad J_*<-0.0435,\qquad
                    c_{\rm fis}>0.7785.                           \tag{1}
$$
En la descomposición de [157, (1)] el término de las vecinas aumenta en consecuencia el costo medio por encima del centro individual a orden $\lambda^{-2}$. El signo en (1) concierne a $c_i+c_{i+1}-D_{\{i,i+1\}}$ después de normalizar y tomar el límite como en [160]. Por [162, (3)] las dos partes tienen masa estrictamente positiva.

Tomamos $\mathcal M_b\otimes\mathcal M_{b+1}$ de [162, §3], con $b$ entero suficientemente grande, en dos semiejes independientes. Usamos las leyes por saltos. Hay infinitas letras y bajo estas transformadas $P-T_2$ tiende a $+\infty$ casi seguramente en ambos lados por [146, (3)] a tasa uno. Se puede hablar así de las ganancias de palabras finitas de cualquier longitud en los semiejes y de $F_b(\infty)$ por [147, §2].

### 2. Clases unilaterales

En el orden desde el origen usamos $N_1=j,N_2=i$ en el pasado y $N_1=i,N_2=j$ en el futuro. En cada lado sean $U_1,U_2,U_{12}$ las ganancias máximas en las clases no vacías que usan sólo $N_1$, sólo $N_2$ o las dos en orden, con valor $-\infty$ si falta la clase. Para cada palabra interior de $k$ letras desde radio $s$ hasta radio $t$ la ganancia usada aquí es
$$
                         Q(s)+k-P(t).
$$
Se toman los límites desde el interior de la palabra en sus puntas, que son marcas de $N_1,N_2$. Se define también $V_1,V_2,V_{12}$ omitiendo el sumando $Q(s)$ en los mismos máximos. Así $V_e\le U_e$. No hemos descontado todavía la unidad del futuro.

Bajo el orden exterior en cada lado, las ganancias físicas $x,y,z$ de [145, §1] son los máximos entre palabras en el pasado, en el futuro con una unidad descontada, y las que atraviesan el origen. Si una palabra usa marcas interiores en ambos lados, las dos ganancias se suman **sin** los sumandos $Q$ y con una unidad descontada. Esto sigue sustituyendo [145, (4)] en [145, (1)]. Si además la palabra usa ambas filas, las dos partes terminan necesariamente en $N_2$ en sus orientaciones respectivas, pues la marca más temprana está en $i$ y la última en $j$. Por lo tanto
$$
        z\le\max\{U_{12}^-,U_{12}^+-1,
                                 V_*^-+V_*^+-1\},\qquad
                  V_*=\max(V_2,V_{12}).                            \tag{2}
$$
En el último máximo no es necesario que las dos elecciones sean compatibles. Aquí los superíndices $-,+$ designan los semiejes.

En el evento de los dos órdenes y $G\le b$, escribiendo $m=\min(x,y)$, tenemos
$$
               F_b^-(\infty)\ \ge\
                        \sum_{h=0}^5\mathbf1_{\{z<h\le m\}}.       \tag{3}
$$
En efecto si algún sumando vale uno, $m\ge0$ y aun con el piso $-b$ en $z$ el negativo del funcional es $m-\max(z,-b)$. Este número es al menos la cuenta de los enteros indicados, incluso cuando $z<0$. Las tres familias que usaremos para cada $h$ se separan sólo dentro de ese nivel.

### 3. Familias para un nivel entero

Se impone siempre el orden exterior del semieje correspondiente. Usamos los siguientes nombres para condiciones de un solo lado, con $U=\max_e U_e$, $V=\max_e V_e$.

* $A_h$ pide $U_1\ge h$, $U_2=h$ y $U_{12}<h$.
* $D_h$ pide $U_1\ge h$ y $\max(U_2,U_{12})<h$.
* $B_h$ pide $U\le h$ y $V\le0$.
* Para $h\ge1$, $C_h$ pide $U\le h-2$ y $V\le-1$.

En (3) se incluyen los siguientes productos, primero el pasado y después el futuro.
$$
  (A_h,B_h)\quad(0\le h\le5),\qquad
  (C_{h+1},A_{h+1})\quad(0\le h\le4),\qquad
  (D_h,D_{h+1})\quad(h=0,1).
$$
Se tomarán subeventos de $A,D$ con cota superior fija en las ganancias, de modo que $G\le b$ para $b$ grande. Verificamos la inclusión.

1. En $(A_h,B_h)$ las dos palabras puras del pasado dan $m\ge h$. En (2) los máximos de ambas visitas en cada lado dan a lo sumo $h-1$ después del descuento en el futuro, y $V_*^-\le h$, $V_*^+\le0$.
2. En $(C_{h+1},A_{h+1})$ las dos palabras puras del futuro dan $m\ge h$ después del descuento. Tenemos $U^-\le h-1$, $U_{12}^+\le h$, $V_*^-\le-1$, $V_*^+\le h+1$, así que también $z<h$.
3. En $(D_h,D_{h+1})$ el pasado proporciona la palabra de $j$ y el futuro la de $i$. Ambos valores son $\ge h$ con el descuento. En (2) se tiene $U_{12}^-\le h-1$, $U_{12}^+\le h$ y $V_*^-+V_*^+-1\le(h-1)+h-1\le h-1$ porque $h\le1$.

En el primer producto $U_2^-=h$ y en los otros dos $U_2^-<h$. En el segundo $U_2^+=h+1$ y en el tercero $U_2^+<h+1$. Esto prueba la disjunción por nivel. Las ganancias del futuro llevan un descuento de una unidad. Por ello el segundo producto del nivel $h-1$ usará la misma cota inferior de masa de $A_h$ que el primero del nivel $h$.

### 4. Una barrera adicional en el orden exterior

Escribimos $H=H_1$ para la función de [146, (1)]. En la evolución libre de [146, §1] desde un estado ordenado cualquiera $e=(a,a_2,c)$ imponemos dos restricciones para siempre,
$$
                        a\ge0,\qquad c\ge f ,
$$
con $f\ge0$ entero. La masa hasta el paso $n$ se obtiene multiplicando la probabilidad libre con las dos restricciones hasta ese paso por $H$ del estado terminal, antes de integrar. Equivale a multiplicar por $H(e)$ la probabilidad en la transformada desde $e$. Para todo $L\ge0$ la masa hasta infinito tiene cota inferior $R_L(e,f)$ computable así. Se da valor cero para $a<0$ o $c<f$ y en el resto
$$
 \begin{split}
   R_0(e,f)&=(H(e)-H[f-1])_+,\qquad H[-1]=0,\\
   R_{L+1}(e,f)&=\frac14\sum_{w\in\{Q,N_1,N_2,P\}}R_L(e^w,f),
 \end{split}                                                       \tag{4}
$$
donde $e^w$ es el sucesor. En efecto de la masa sin la segunda restricción sólo se pierde en la primera llegada a $c=f-1$ sin muerte. Allí $H$ está acotada por $H[f-1]$ y la suma de las probabilidades libres de esas primeras llegadas es a lo sumo uno. Se usa la armonicidad hasta cualquier horizonte finito para evaluar la continuación de cada pérdida y luego se pasa al límite. Esto prueba la cota en $L=0$ y se puede aplicar después de $L$ pasos legales. Para $f=0$ la fórmula da $H(e)$.

La comparación vale también como minoración en $\mathcal M_l$ tras un prefijo de $k$ letras viable con el desplazamiento $l$. Si el estado real desplazado domina coordenada a coordenada al estado $e$ de prueba, al continuar con las mismas letras se conserva esa dominación por [159, §2]. Por (1) de [146], en cualquier horizonte la masa que cumple las dos restricciones **del proceso de prueba** es al menos la del proceso de prueba multiplicada por $4^{-k}$. Se pasa al límite decreciente como en [162, (4)]. En particular basta multiplicar por $4^{-k}$ la cota (4) si las restricciones del proceso de prueba garantizan las condiciones deseadas en las letras originales.

### 5. Masa de los prefijos de $A_h,D_h$

Usamos $l=b$ o $b+1$, $N=27$, $L=35$ y $b\ge100$. Para cada longitud $0\le n\le N$ tomamos los prefijos que satisfacen $A_h$ o respectivamente $D_h$ **hasta** $n$, con estado sin desplazar $\mathbf d(n)=(a,a_2,c)$ de [162, §3] y $a=-h$. Agregamos una letra $P$ y exigimos desde allí $P-T_2\ge1-h$ y $P-Q\ge0$ para siempre. En consecuencia ninguna ganancia unilateral de una palabra con nuevas marcas interiores llega a $h$, pues al terminar dicha palabra su ganancia es a lo sumo $T_2-P$. Así se conservan las condiciones de $A_h,D_h$, y las ganancias no superan $N$ para los niveles usados. Los sucesos para prefijos de distinta longitud son disjuntos. El paso $n$ es la última visita de $a$ al nivel $-h$.

Tras el paso adicional, al sumar $h-1$ a las tres coordenadas sin desplazar se obtiene el estado de prueba
$$
                 e=(0,a_2+h,c+h),\qquad f=\max(0,h-1).
$$
Su primera coordenada no negativa equivale al requisito sobre $P-T_2$ y su tercera $\ge f$ garantiza el orden exterior. Para $h\ge2$ es importante exigir esta segunda condición. La primera por sí sola permitiría $P-Q<0$. Como el prefijo con el desplazamiento original $l$ es legal y el estado desplazado domina a $e$, por §4 cada prefijo aporta al menos
$$
                          4^{-n-1}R_L(e,f).                        \tag{5}
$$
Denotemos por $\alpha_h,\delta_h$ las sumas de (5) para $A_h,D_h$ respectivamente.

Explicamos las recurrencias del conteo, con reglas de descarte diferentes de la regla de muerte en [146]. Para $\delta_h$ se usa el estado $\mathbf d$ y una bandera inicialmente falsa. Se descarta todo paso a $c<0$, y toda letra $N_2$ que deje $a\le-h$. En cada $N_1$ se enciende la bandera si $a_2\le-h$ después del paso y en adelante se mantiene encendida. La prueba de aceptación es $a=-h$ y bandera encendida. En efecto en cualquier $N_1$ el nuevo $T_1$ es el mejor conteo de una palabra que usa esa letra precedida de letras de $Q,N_1$ en orden. Al llegar $N_2$ el nuevo $T_2$ es el mejor conteo de una palabra con esa marca final, haya o no usado $N_1$. Así se controlan exactamente $U_1$ y $\max(U_2,U_{12})$. No se descarta un prefijo por tener transitoriamente $a<-h$ tras $N_1$.

Para $\alpha_h$ se separan las clases. Con $c=P-Q$ se llevan tres déficits terminales $u,v,z'$ iniciados en $+\infty$. Cada uno es $P$ actual menos el mejor conteo con el prefijo de $Q$ permitido y marcas interiores de la clase $1,2,12$, en ese orden de variables. Se actualizan de la manera siguiente.

* $P$ suma uno a $c,u,v,z'$ y $Q$ resta uno sólo a $c$.
* $N_1$ pone $u=\min(c,u)-1$.
* $N_2$ pone $v=\min(c,v)-1$, $z'=\min(u,z')-1$.

Estas fórmulas provienen de adjuntar la marca al mejor prefijo de las clases admisibles. Se descarta $c<0$ y en los pasos de $N_2$ se descarta $v<-h$ o $z'\le-h$. Se ponen dos banderas permanentes al alcanzar $u\le-h$ en $N_1$ y $v=-h$ en $N_2$. Se acepta si ambas se encendieron y $a=-h$, donde
$$
                 a=\min(c,u,v,z'),\qquad a_2=\min(c,u).
$$
Así se controlan también las dos desigualdades diferentes de $A_h$ sobre las clases que terminan en $N_2$. Para cada uno de los conteos se parte con multiplicidad uno en el estado inicial y cada transición no descartada envía la multiplicidad completa al sucesor, aun si se aceptó el prefijo para el cálculo de (5).

### 6. Masas para el lado complementario

Para $B_h$ usamos el proceso de §4 desde $(0,0,h)$ con $f=h$. Su tercera coordenada es $P-Q+h$ y la primera es
$$
              P-\max\{T_2-h,\widehat T_2\},
$$
donde $\widehat T_2$ es el mejor conteo sin letras de $Q$, incluyendo el conteo cero. En efecto se inician los niveles de $Q,T_1,T_2$ en $-h,0,0$. Al maximizar se parte del primero con penalidad $h$ o de los otros sin penalidad, en cuyo caso sólo se leen las dos letras interiores. Esto da la fórmula, también verificable por actualización. Por lo tanto la legalidad en (4) da $B_h$ y se tiene masa al menos
$$
                     \beta_h=R_L((0,0,h),h)
$$
por la dominación inicial desde $(l,l,l)$.

Para $C_1$ se exige el orden y que toda ganancia unilateral con letras interiores sea $\le-1$, lo que da también $V\le-1$. Por [149, (3)–(4)] en un solo lado y [149, (6)] la masa es $p_1$. Usamos como cota inferior $\gamma_1=1/(4-d_{60}/4^{60})$ con el entero de [162, §2]. Para $h\ge2$ imponemos una primera letra $P$ y tomamos en las letras posteriores el proceso desde $(0,0,h-1)$ con $f=h-2$. Con los conteos sin esa primera letra esto garantiza $P-Q\ge-1$, ganancia unilateral a lo sumo $h-1$ y ganancia sin $Q$ a lo sumo cero. Al volver a incluir el primer $P$ se obtienen exactamente las desigualdades suficientes para $C_h$, pues se suma uno al primer hueco exterior $P-Q$ y se resta uno a todas las ganancias interiores. El estado original con desplazamiento después del primer $P$ domina al de prueba. Así usamos
$$
             \gamma_h=\tfrac14 R_L((0,0,h-1),h-2)
                         \qquad (2\le h\le5),\quad \gamma_0=0 .
$$

### 7. Suma exacta y límite

En cualquiera de los productos de §3 así restringido, $G\le 2N$ por la cota unilateral de cada lado y el descuento de las palabras que atraviesan el origen. Tenemos $2N\le b$. Por (3) y la independencia de los lados en la medida producto, para todo $b\ge100$,
$$
 H_1[b]H_1[b+1]\mathbb E_{1;b}F_b^-(\infty)
    \ge \delta_1(\delta_0+\delta_2)
                   +\sum_{h=0}^5\alpha_h(\beta_h+\gamma_h).       \tag{6}
$$
En la suma de los segundos productos se cambió el índice $h$ por $h+1$. No se mezclaron masas con desplazamientos distintos de los prescritos para cada lado. Cada cota inferior unilateral se estableció para ambos desplazamientos.

El cálculo de (4)–(5) se reproduce con `python3 -B avances/prefijos_pareja.py`. Para comprobarlo basta almacenar $4^L R_L$ en (4), y en (5), al aumentar $n$ en una unidad, multiplicar la suma acumulada por cuatro y añadir los valores enteros de los nuevos prefijos aceptados con sus multiplicidades. El divisor final es $4^{N+1+L}$. Los siguientes enteros son las cotas **hacia abajo** tras multiplicar por $10^7$.
$$
\begin{array}{c|rrr|r}
 h&\alpha_h&\beta_h&\gamma_h&\delta_h\\ \hline
 0&325690&10000000&0&1464499\\
 1&844069&16761780&2692453&2605941\\
 2&133620&22218193&5000000&1769940\\
 3&34337&26652975&7178199&\\
 4&9854&30131979&9043577&\\
 5&2819&32637859&10593668&
\end{array}
$$
Sustituidos con su escala en (6) dan $33412833769911/10^{14}>0.33412$. Primero se estableció la estimación para la continuación infinita, y sólo el costo de esa estimación se calculó con palabras de longitud acotada. Pasamos a $b\to\infty$ por [147, (1)] para obtener la primera parte de (1). La segunda usa $J_*=J_*^+-J_*^-$ con (2) de [162]. La última usa $c_{\rm ind}>0.735$ de [149, §3] y [148, (1)].
