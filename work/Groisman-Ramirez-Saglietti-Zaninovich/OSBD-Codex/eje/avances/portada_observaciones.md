# OSBD en un mismo ambiente cerca del eje

**Direcciones, acoplamiento y leyes empíricas de las alturas y los campos**

**Manuscrito de investigación · Tomo III · 13 de diciembre de 2026**

## Resumen

En la deposición balística unilateral, una sola familia de relojes genera las alturas en todas las direcciones. Estudiamos cuándo las observaciones dan paisajes independientes en el límite y cuándo se leen en un mismo directed landscape. Consideramos todas las escalas $k=T^{a+o(1)}$ con $0<a<1$ fijo. Usamos la forma física exacta del primer tomo.

A tiempo físico común, observando desde un mismo origen, la separación natural en el número de columnas es $k^{2/3}$. Si se promedian $L$ columnas consecutivas desde $k$, en un intervalo contenido en $[K,2K]$ como en el teorema B, y los datos geométricos son deterministas, se recuperan en probabilidad las leyes de Tracy–Widom GUE y del paisaje si y sólo si $L/k^{2/3}\to\infty$. En la escala crítica se obtiene una medida aleatoria de ocupación de un único paisaje.

Para la altura demostramos que la convergencia casi segura uniforme en la localización de la muestra exige y admite exactamente $L/(k^{2/3}\log T)\to\infty$. Para el campo reiniciado completo damos una condición suficiente con el cuadrado del logaritmo y una obstrucción con un solo logaritmo. Las comparaciones admiten perfiles elegidos con los relojes.

## Modelo y teoremas

Un proceso de Poisson de tasa uno en la recta por cada columna entera, con independencia entre columnas, determina todas las observaciones. En cada marca de la columna $i$ se reemplaza su altura por $1+\max(h_i,h_{i-1})$. Dentro de una caja reiniciada la altura exterior izquierda vale $-\infty$. Entre las columnas extremas incluidas se usa un perfil $G$ entre la semilla $(0,-\infty,\ldots)$ y el plano de ceros. La duración nominal va de $u$ incluido a $v$ excluido. Se admiten también las perturbaciones de [87, §1] y ambos redondeos.

Para $\ell>1$ escribimos $g(\ell)=\lim_{m\to\infty}m^{-1}\mathbb E K_m^0(0,m\ell)$, con $K_m^0$ el mayor número de marcas en una cadena de tiempos estrictamente crecientes que visita las $m$ columnas en orden, usando cero en inviabilidad. La forma es cóncava y tomamos $b_\ell\in\partial^+g(\ell)$, por ejemplo su derivada por la derecha. Para una escala $K$ y $T=K\ell$ definimos
$$
    w_K=2\ell K^{2/3},\qquad s_K=\sqrt\ell\,K^{1/3},\qquad
    \Phi(x,s)=(Ts+w_Kx,\lfloor Ks\rfloor).
$$
Trasladamos por un origen de tiempo y fila. En $U=\{(x,s;y,t):s<t\}$ usamos el campo de [59, (1)] entre las dos puntas $\Phi$, con centro $K g(\ell)(t-s)+b_\ell w_K(y-x)$ y divisor $s_K$. En la altura puntual de $k$ columnas a tiempo $T$, $K=k$, el centro es $k g(T/k)$.

**Teorema A. Observaciones conjuntas.** Para dos campos completos con parámetros deterministas que cumplen $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu$ fijo común, el límite es producto de paisajes si y sólo si el parámetro de separación $D_{ab}$ de [165, (1)] tiende a infinito. Si queda acotada, a lo largo de subsucesiones con parámetros convergentes, el segundo campo se obtiene del primero por el cambio explícito de [166, (1)]. En una lista finita se aplica esta regla por clases, con un paisaje independiente por clase.

**Teorema B. Muestras.** Sean $n,K,L$ enteros positivos. Tomemos $T\in[n,n+1]$, $n^a\le K\le n^b$ con $0<a<b<1$ y una muestra de $L$ enteros consecutivos de $[K,2K]$. Para cada entero $k$ se usa la altura y el campo con su propia escala $k$ y pendiente $T/k$. La altura se divide, tras centrar, por $s_k=\sqrt T\,k^{-1/6}$. Los datos geométricos son el horizonte, el origen común y el intervalo de índices. Se usa una única realización para los diferentes $n$. El origen se admite en cualquier ventana polinómica fija. En [171]–[175], [179] y [182] se demuestran los resultados de la tabla. Los campos crudos tienen comparación en norma uniforme en cada compacto y las leyes empíricas de campos se formulan con interpolaciones continuas en la topología uniforme sobre compactos.

**Convención de escala.** La ley puntual es la de $\mathcal L(0,0;0,1)$ y la parábola de una hoja de duración uno es $-(x-y)^2$. El factor dos de $w_K$ corresponde a esa convención. En los campos, para niveles $i,j$ fijos, las visitas usan $(i,j]$ y OSBD incluye también la columna $i$. En la comparación puntual de [170, §5] las visitas y la altura reiniciada usan las mismas $k$ columnas.

## Tabla de alcances

Escribimos $D=L/K^{2/3}$ y $\Lambda=\log(2+n)$. En las afirmaciones uniformes la localización puede elegirse con los relojes. Las leyes límite son las de Tracy–Widom GUE para la altura y del directed landscape para el campo.

| Observación | Hipótesis y conclusión | Prueba |
| --- | --- | --- |
| Datos geométricos fijos | $D\to\infty$ es necesario y suficiente para convergencia en probabilidad, tanto de la altura como del campo. | [173, §§1–3] |
| Ventana crítica | Si $j$ es el inicio y $L/j^{2/3}\to d<\infty$, la medida conjunta converge en distribución a la medida aleatoria de [173, (1)]. | [173, (1)] |
| Altura, uniformidad casi segura | $D/\Lambda\to\infty$ es necesario y suficiente para el supremo del error en Kolmogorov sobre la localización. | [175], [179] |
| Campo, uniformidad casi segura | $D/\Lambda^2\to\infty$ es suficiente en $U$. Es necesario $D/\Lambda\to\infty$. | [175], [182] |
| Campo lejos de la fila cero | En $\{s<t<0\}\cup\{0<s<t\}$ basta $D/\Lambda\to\infty$ para la convergencia casi segura uniforme de las medidas. | [182, §§3–5] |
| Un intervalo por tiempo | Si $j_n=\lfloor n^\alpha\rfloor$, $0<\alpha<1$, para cada sucesión determinista de longitudes con $D=O(\Lambda)$ hay en los tiempos enteros desviaciones en todo $[N,2N]$ grande. | [175, §§1 y 4] |

Las afirmaciones uniformes se refieren a un límite débil de medidas en un espacio de funciones para el campo y a la distancia de Kolmogorov para la altura. El acoplamiento de observaciones individuales del teorema A puede variar con el índice. La convergencia casi segura de los promedios del teorema B se establece en los relojes originales.

**Un ejemplo.** Para $j=\lfloor n^\alpha\rfloor$ con $0<\alpha<1$, $T=n$, un origen fijo, la malla de [172] y $L=\lceil j^{2/3}\log n\rceil$ se obtiene en probabilidad la ley de Tracy–Widom GUE y la del paisaje. En los mismos relojes las medias de $\tanh$ de las alturas y de la evaluación de los campos en $(0,0;0,1)$ se alejan de sus valores límite para tiempos arbitrariamente grandes casi seguramente. Se usan [173, §3] y [175, §1]. Estas dos afirmaciones distinguen los modos de convergencia incluso sin elegir el intervalo según las marcas.

## Direcciones y desviaciones simultáneas

**Un cambio afín.** Sean $T$ y el origen comunes a dos observaciones de escalas $K_a,K_b$. La variación que permanece en el límite al pasar de la primera a la segunda se mide por
$$
                      v=\frac{K_a-K_b}{2K_a^{2/3}} .
$$
Para $v$ convergente y finito se traslada la posición espacial a tiempo $t$ en $vt$. Hay que cambiar a la vez el centro de cada campo. Para dos alturas puntuales normalizadas el par límite es, denotando el límite del parámetro por la misma letra,
$$
           \big(\mathcal L(0,0;0,1),\ 
                           \mathcal L(0,0;v,1)+v^2\big).
$$
Si $|v|\to\infty$ las dos variables límite son independientes. El criterio de [165] incluye además traslaciones en tiempo y en fila y cocientes de escalas que se van a cero o a infinito.

**De un compacto a una ventana de relojes.** La comparación cuantitativa de [87, (1)] da probabilidad de fallo pequeña para las dos puntas en un compacto. Para un grado fijo del tamaño de las ventanas de relojes necesitamos fallos de cualquier potencia. [167] parte las filas en mitades y extrae del suceso de una desviación grande un número fijo de desviaciones en bandas disjuntas. Para una desviación superior se sigue un óptimo y para una inferior se fijan los cortes según la recta. Las posibilidades de cada banda seleccionada se cuentan a partir de la recta de la raíz, usando [74, (4)].

Se obtiene así una cota $C_A\log^{2/3}(2+\ell)\sqrt\ell\,m^{1/3}$ para el módulo de la desviación en una caja de $m$ filas y duración $m\ell$, simultáneamente en cajas de ventanas polinómicas y con fallo de orden arbitrario. En [168] y [169] se estudian las tangentes, la dispersión transversal, los tramos interiores y los incrementos en las puntas físicas. Hay dos escalas pequeñas distintas. Si se estima una tangente en toda duración, una sola fila puede producir un error de orden $\sqrt\ell\log(2+\ell)$. Si se prolonga el tiempo físico en $h\le\ell\log(2+\ell)$ dentro del rango comparable, la variación centrada cuesta sólo
$$
                    C_A\big(\log(2+\ell)+\sqrt{h\log(2+\ell)}\big).
$$

## Muestras y tasas

**Concentración.** En los mismos relojes las alturas consecutivas son dependientes. Para cada separación entre columnas de llegada se conservan las marcas de un tubo por dirección y se reemplazan las restantes por otras privadas. La disjunción de las regiones que se conservan da independencia. La localización de las trayectorias y la comparación uniforme con la forma a la pendiente de cada corte dan el costo del reemplazo. Las condiciones se imponen antes de conocer las puntas o perfiles que se consultarán.

Con $Q=D/\Lambda^2\ge1$ y $\ell=n/K$ el error puntual en distancia de Kolmogorov es, para todo $0<\gamma<1/2$ y cualquier $A>0$,
$$
          O_A\left(\ell^{-\gamma}+K^{-2/3}
                           +(1+\log Q)Q^{-1/2}\right)
$$
salvo probabilidad $O_A(n^{-A})$. Para una prueba fija de Lipschitz acotada se elimina el logaritmo de $Q$. Se suman las diferencias de observaciones entre escalas diádicas de separación. En cada incremento la esperanza se cancela porque las copias tienen la misma ley. La varianza en los indicadores de semiejes se estima usando la tasa de [75] y la cota de concentración de [63]. Para las pruebas de Lipschitz se controla directamente el tamaño del incremento. Véase [171, §§2–4].

Para el campo se usa la interpolación multilineal de paso $1/k$ a partir de los valores normalizados, con valor cero en los vértices inválidos o no finitos. En compactos de $U$ no se usa esa convención en el acierto simultáneo. Para $Q_f=D/\Lambda^{10/3}\ge1$ y una prueba fija de Lipschitz acotada sobre un compacto se tiene error
$$
                       O_A\left(n^{-\zeta}+Q_f^{-1/3}\right)
$$
para algún $\zeta>0$ según $a,b$, con el mismo tipo de fallo. La velocidad de [172, (1)] usa las unidades de [87]. Para la convergencia cualitativa se admiten unidades equivalentes y otras mallas de paso que tiende a cero, en ambos casos uniformemente en los índices de la muestra.

Los resultados de [179] y [182] extienden las conclusiones a ventanas más cortas sin exigir una tasa explícita en función de la precisión. Se refieren a los mismos centros y al mismo muestreo.

## Umbrales para una sola realización

**La obstrucción.** Una banda inicial de todas las direcciones de una muestra puede tener una desviación positiva común sin que la suma de pérdidas de tangente la compense. Eligiendo su longitud del orden de $\epsilon K/(1+D)^2$, con $\epsilon$ pequeño fijo, la probabilidad de una desviación de orden $\epsilon$ en el promedio de una misma prueba acotada es por lo menos
$$
                      c\epsilon e^{-C\epsilon(1+D)}
$$
en el rango precisado en [174]. Para convertirla en una obstrucción casi segura se copian muestras enteras en regiones disjuntas y se conserva la dependencia interna de cada muestra. Se pueden usar muchos intervalos a tiempo fijo o muchos tiempos en una sucesión dada de intervalos.

**La cota superior puntual.** En una franja inicial con altura proporcional a $dK$, situada a distancia comparable del origen, se prueba la estimación de la parábola para todas las puntas de un tubo con una probabilidad de fallo $\le C\exp(-c u^{3/2})$ a nivel $u$ en las unidades de esa franja. La prueba local es medible en el tubo. Si su radio es de orden $\sqrt u$ en las unidades transversales de la franja, el número de direcciones vecinas que pueden tener tubos superpuestos es de orden $d^{-1/3}\sqrt u$ al tomar una dirección por cada $K^{2/3}$ columnas. El error en unidades de la raíz es $d^{1/3}u$. El producto de los dos es $u^{3/2}$.

La selección de intervalos disjuntos de [177] usa esa cuenta para acotar la suma de errores. En [178] los cortes de la trayectoria tienen energía controlada por dicha suma y se puede sustituir todo el prefijo por la parábola en la mayoría de las direcciones. Los funcionales restantes admiten una separación fija en las unidades de la raíz.

**El campo.** Las posiciones de corte en el origen pueden variar libremente en una caja que lo atraviesa. Al permitir un intervalo fijo de posiciones aparece un término de orden $1/d$ en el número de direcciones que se deben separar. El cálculo de [180]–[182] localiza los cortes de una partición antes de comparar los pesos. En compactos que evitan la fila cero basta una sola escala de filas.

## Dependencias y convenciones

Los resultados de este tomo usan los del primero [Vol]. No se requiere la expansión de la forma del segundo tomo. Los números de las notas se conservan. Las referencias a capítulos de [28] a [113] se leen en [Vol] y sus enlaces en el PDF llevan a su ficha bibliográfica. Los demás números remiten a capítulos de este tomo. Los números de fórmula sin referencia de capítulo son locales.

**Lectura de las leyes.** En la convergencia conjunta de direcciones las escalas y los orígenes primarios son deterministas. Los perfiles admitidos dentro de cada observación pueden depender de todas las marcas. El acoplamiento con un vector de paisajes a lo largo de una sucesión conserva en cada índice la ley de una sola realización común a las observaciones del índice. En cambio, para las leyes empíricas casi seguras se mantiene la familia de relojes original incluso al recorrer la sucesión de tiempos. Las copias adicionales sólo intervienen al probar una cota de probabilidad.

**Lectura de las probabilidades.** Para promedios empíricos en ventanas polinómicas se fija el grado de la ventana y se elige después el exponente del fallo de las estimaciones internas. Los apoyos de las formas pueden tomarse deterministas antes de todo cálculo. Las estimaciones uniformes que admiten apoyos distintos usan el control de todas las pendientes de [64]. La comparación de tiempos entre un horizonte entero y los reales de su intervalo no necesita continuidad de la realización. En [170, §5] se usa el módulo crudo, se separa la columna adicional y se ajusta el centro.

**Cuestión abierta.** Para el campo completo sobre todos los compactos, las condiciones casi seguras de [175] y [182] dejan por determinar si basta un logaritmo o se necesita una longitud mayor.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I, diciembre de 2026. Los teoremas físicos están en los capítulos 56 a 60, los controles de medias en 64 a 75, el acoplamiento con tasa en 87 y las estimaciones discretas de Charlier en 113.

* **[DOV]** Duncan Dauvergne, Janosch Ortmann y Bálint Virág. [*The directed landscape*](https://arxiv.org/pdf/1812.00309v7), Acta Mathematica 229 (2022), 201–285. Se usa la numeración de la versión 7. En particular se utilizan los teoremas 1.3, 2.1, 2.3 y 2.5, los lemas 2.4, 3.6, 5.3, 7.1, 9.1, 9.3 y 10.3 y las proposiciones 2.7, 4.1, 9.2 y 10.6. Las estimaciones de la proposición 10.6 usadas aquí se deducen también de [87, §6] desde las hojas a tiempos fijos.

* **[JM]** Iain M. Johnstone y Zongming Ma. [*Fast approach to the Tracy–Widom law at the edge of GOE and GUE*](https://arxiv.org/pdf/1110.0108v2), Annals of Applied Probability 22 (2012), 1962–1988. Se usan la Proposición 1 y las identidades (5), (14), (18)–(25) en [65].

* **[TW]** Craig A. Tracy y Harold Widom. [*Airy Kernel and Painlevé II*](https://arxiv.org/pdf/solv-int/9901004v2), versión 2, 2000. Se usa (24) en [63, §2].
