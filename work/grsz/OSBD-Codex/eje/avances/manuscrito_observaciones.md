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

## Índice de la demostración

### I. Direcciones en un mismo ambiente

- [164 · Estabilidad al reemplazar relojes en pocas franjas](#capitulo-164)
- [165 · Independencia asintótica de campos en ventanas separadas](#capitulo-165)
- [166 · Ley conjunta de observaciones cercanas y separadas](#capitulo-166)

### II. Estimaciones logarítmicas

- [167 · Desviaciones logarítmicas simultáneas en la pendiente efectiva](#capitulo-167)
- [168 · Tangentes para toda duración y cortes de trayectorias casi óptimas](#capitulo-168)
- [169 · Incrementos en tiempo físico y al añadir filas](#capitulo-169)

### III. Medidas empíricas y tasas

- [170 · Copias independientes por separación en el número de columnas](#capitulo-170)
- [171 · Ley empírica de la altura en una sola realización](#capitulo-171)
- [172 · Ley empírica del campo reiniciado](#capitulo-172)
- [173 · Ventana crítica para las medidas empíricas](#capitulo-173)

### IV. Desviaciones de las muestras

- [174 · Una franja inicial que sesga a la vez todas las alturas](#capitulo-174)
- [175 · Una barrera logarítmica para la convergencia casi segura](#capitulo-175)

### V. Umbrales de longitud

- [176 · Un evento local medible en un tubo de radio variable](#capitulo-176)
- [177 · Suma de errores en bandas de filas y direcciones separadas](#capitulo-177)
- [178 · Energía de los cortes y aproximación por las filas exteriores](#capitulo-178)
- [179 · Umbral casi seguro para la medida empírica de la altura](#capitulo-179)
- [180 · Error medio en todas las posiciones de corte](#capitulo-180)
- [181 · Estabilidad media de todas las cajas al sustituir el centro](#capitulo-181)
- [182 · Promedios de campos y compactos separados de la fila cero](#capitulo-182)

---

<a id="capitulo-164"></a>

## [164] Estabilidad al reemplazar relojes en pocas franjas

Usamos la convergencia cuantitativa de [87] para aislar los relojes que necesita un campo completo en un compacto. El argumento admite franjas de ancho relativo que decrece arbitrariamente despacio. Para controlar incluso el primer tiempo en que una cadena abandona el tubo, añadimos dos tramos cortos al exterior de la caja y permitimos que una fila figure en los dos problemas de una cota superior.

### 1. Dos realizaciones

Sean $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu\ge1$ fijo, $T=K\ell$, $w=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$. Usamos las visitas completas $\mathcal H$ de [58, (1)] con centro $c_\ell(j-i)+b_\ell(v-u)$ y las alturas reiniciadas $B^G$ de [59, (1)] con centro $K g(\ell)(t-s)+b_\ell\tau(y-x)$. En ambas leyes $b_\ell\in\partial^+g(\ell)$ es determinista y $c_\ell=g(\ell)-\ell b_\ell$. Escribimos $\mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}$. Todo lo que sigue se puede trasladar por un origen determinista de tiempo y por un número entero de columnas, efectuando los cálculos en coordenadas relativas al origen.

Hay $\rho>0$ según $\nu$ tal que para $R\to\infty$, $R\le K^\rho$, podemos usar el tubo y el ancho
$$
 \begin{split}
    \mathcal T_R&=\{(v,r)\in\mathbb R\times\mathbb Z:
                   |r|\le5KR,\ |v-r\ell|\le 2 w R^4\},\\
     q&=\lceil K R^{-30}\rceil .
 \end{split}                                                       \tag{1}
$$
Tomemos dos familias de relojes, cada una con ley de Poisson independientes de tasa uno, en cualquier acoplamiento. Sin exigir independencia entre las familias, en un evento de probabilidad al menos $1-C R^{-100}$ vale la siguiente implicación. Si en $\mathcal T_R$ las dos familias coinciden salvo en una unión de a lo sumo $R$ intervalos de a lo sumo $q$ filas consecutivas cada uno, entonces
$$
 \sup_{\mathcal D_R}\max\left\{
      |\mathcal H-\widetilde{\mathcal H}|,
      \sup_{G,G',a,a'}|B^G_a-\widetilde B^{G'}_{a'}|
                         \right\}\le R^{-6}.                       \tag{2}
$$
Todos los campos son finitos allí en el mismo evento. Los perfiles pueden elegirse por separado entre semilla y plano. Los índices $a,a'$ indican las perturbaciones de tiempos con inclusiones de [87, §1], para un $B_0$ fijo, sin alterar el centro. En particular se admiten los dos redondeos. Para la estimación **entre** las dos versiones se admiten $w/2\le\tau\le2w$, $s_K/2\le\sigma\le2s_K$, idénticos en ambas. No se afirma con esos factores arbitrarios que cada versión tenga la normalización de [87]. El evento se puede elegir conociendo sólo los dos sistemas, antes de determinar qué franjas se exceptúan.

### 2. Localización en una sola realización

Fijamos el exponente $\epsilon$ de [87, (1)] reducido en caso necesario a menos de $10^{-3}$ y ponemos $E=K^\epsilon$, $\rho=\epsilon/100$. El cambio sólo reduce el dominio y debilita la precisión requerida. En un acoplamiento de la primera familia con un paisaje, pedimos el éxito de [87, (1)] para $\mathcal H$ en $\mathcal D_E$ con error $E^{-4}$ y [87, (5)] para $\mathcal L$ con constante a lo sumo $R$. La probabilidad de fallo es $\le C R^{-100}$. Para dos enteros $i<j$ y tiempos $u=i\ell+w x,v=j\ell+w y$, escribimos
$$
                V(i,x;j,y)=\mathcal H(x,i/K;y,j/K).
$$
En todo el rango
$$
         |i|,|j|\le4KR,\quad j-i\ge K/(4R),\qquad |x|,|y|\le4R,   \tag{3}
$$
se tiene $V\ge-C R^3$ por [87, (5)], y el óptimo de visitas es viable.

Consideremos cualquier cadena que visita todas las filas con déficit a lo sumo $R^3 s_K$ del óptimo en (3). En cada fila $p=i+1,\ldots,j$ se eligen cortes consecutivos $v_{p-1},v_p$ que encierran entre ellos las marcas de la cadena en esa fila, $v_i=u,v_j=v$. Se interpola el recorrido por el segmento a tiempo $v_{p-1}$ desde el nivel $p-1$ al nivel $p$ y luego en el nivel $p$ hasta el tiempo $v_p$. Afirmamos que en todo punto $(v_*,p_*)$ de ese recorrido,
$$
                            |v_*-p_*\ell|\le w R^4.                 \tag{4}
$$

Si no, por continuidad hay un punto de igualdad. Dividimos allí la cadena en dos partes, permitiendo una parte vacía. En el segmento a tiempo constante se separan filas completas antes y después del paso a $p$. En el segmento de una fila $p$ se asignan a la izquierda sus marcas hasta $v_*$ y a la derecha las restantes, usando una sola vez una posible marca en el corte. El prefijo usa exactamente las filas $(i,p_-]$, el sufijo las filas $(p_+,j]$ con
$$
       |p_\pm-p_*|\le1,\qquad p_--p_+\in\{0,1\}.
$$
La diferencia uno sólo aparece cuando ambas partes usan marcas en la fila $p$. Sea $X_\pm=(v_*-p_\pm\ell)/w$, de modo que $||X_\pm|-R^4|\le\ell/w$.

Añadimos al principio un óptimo en $(i-q,i]$ con posiciones espaciales $x,x$ y al final otro en $(j,j+q]$ con posiciones $y,y$. El valor centrado y escalado de cada tramo añadido es a lo menos $-C R(q/K)^{1/3}\log^2 R-E^{-4}=o(1)$ por la comparación con el paisaje. Los tiempos son compatibles con la cadena original, aun si una de las partes era vacía. Como no hay marcas simultáneas en filas distintas casi seguramente, los extremos cerrados no plantean conflictos. Las dos concatenaciones dan
$$
 \begin{split}
   V(i-q,x;p_-,X_-)+V(p_+,X_+;j+q,y)
       &\ge V(i,x;j,y)-R^3-o(1)\\
       &\quad -(p_--p_+)c_\ell/s_K\ \ge -C'R^3 .
 \end{split}                                                       \tag{5}
$$
El término extra por la fila es éste porque el tiempo total se ha partido sin superposición de longitudes. Se tiene $|c_\ell|/s_K=O(K^{-1/3})$ por [57, (2)].

Los dos valores de la izquierda están en el dominio de la comparación, pues sus alturas divididas por $K$ están en $[R^{-30},10R]$, sus posiciones espaciales tienen módulo $\le2R^4$ y $E\ge R^{100}$. Por la parábola y [87, (5)] la izquierda es a lo sumo
$$
                       -c R^7+C R^{4/3}\log^2 R+2E^{-4},
$$
en contradicción con (5). Esto prueba (4). La comparación sólo se aplicó hasta la primera distancia prohibida. No se requirió ninguna cota del paisaje para posiciones posteriores a un posible escape.

### 3. Sustituir los tramos

Pedimos la misma comparación para la segunda realización con su propio paisaje. Se pueden usar ambas simultáneamente mediante las leyes condicionales de los paisajes dados los relojes en sus acoplamientos respectivos. Sólo se pagan las dos probabilidades marginales de fallo. En particular, para intervalos de $d$ filas en los índices de (3) con $q\le d\le Rq$, puntas espaciales $X,Y$ de módulo $\le R^4$ y $h=d/K$, en ambas realizaciones
$$
    |V(p,X;p+d,Y)+(X-Y)^2/h|
             \le E^{-4}+C R h^{1/3}\log^2 R.                      \tag{6}
$$
Se tiene $R^{-30}\le h\le 2R^{-29}$ para $K$ grande. En (6) se pide sólo la cota $4KR$ en los índices de fila, sin el mínimo de altura de (3). Todos esos problemas son viables. En efecto sus coordenadas están en $\mathcal D_E$ y se usa [87, (1)] sin piso.

Supongamos ahora la coincidencia en (1) salvo las franjas de §1. Para cada caja de (3), intersectamos las franjas con $(i,j]$ y ampliamos cada intervalo no vacío a longitud $q$ dentro de $(i,j]$. Es posible porque $j-i\ge K/(4R)$. En la unión tomamos las componentes de filas consecutivas. Hay a lo sumo $R$ componentes y cada una tiene entre $q$ y $Rq$ filas.

En una cadena óptima original fijamos los cortes antes y después de cada componente. Las posiciones correspondientes tienen módulo $\le R^4$ por (4). Fuera de las componentes se conservan las marcas porque están en el tubo, y dentro se sustituye la cadena por la óptima de la segunda realización a esos mismos cortes. El tramo original era óptimo entre los cortes, por sustitución, aunque bastaría mayorarlo por ese óptimo. Como los centros son idénticos en los dos cálculos y la parábola es la misma, por (6) la pérdida total dividida por $s_K$ es a lo sumo
$$
               2R(E^{-4}+C R(2R^{-29})^{1/3}\log^2 R)=o(R^{-6}).
$$
No se exigen vínculos entre las dos realizaciones en las componentes. Dentro de cada una la ley original y la ley de reemplazo no se condicionaron a los cortes elegidos. Se invierten los papeles, así que la diferencia tiene esta cota absoluta en todo (3), lo cual incluye la afirmación para $\mathcal H$.

La comparación simultánea entre las realizaciones se sostiene en el evento en que valen la viabilidad usada, (4) y (6) en cada una. Son propiedades de los relojes. En ventanas deterministas acotadas se expresan mediante las listas finitas de marcas y pruebas sobre los extremos, los cortes y las interpolaciones en las filas. Para la medibilidad en la completación basta la proyección de los datos de una violación con esas variables en espacios euclídeos. Así la cota de probabilidad en el acoplamiento auxiliar da la cota anunciada para los relojes solos.

### 4. Altura en los relojes originales

Para $z=(x,s;y,t)\in\mathcal D_R$ tomamos $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$. La pareja de niveles para las visitas de comparación es $i-1,j$, con posiciones
$$
       X=\frac{Ts+\tau x-(i-1)\ell}{w},\qquad
       Y=\frac{Tt+\tau y-j\ell}{w}.
$$
Incluso con las unidades más generales de §1 se cumplen los márgenes de (3) para estos datos. La duración nominal es comparable con $(j-i+1)\ell$ y todas las cajas nominales y perturbadas están en una ventana de grado fijo en $\ell$ después de trasladar el origen. En cada realización se aplica [61, (1)] como en [87, §4] entre intervalos exterior e interior a las perturbaciones. El costo en crudo para pasar de cualquier perfil a las visitas en las puntas nominales cerradas es a lo sumo $C\log(2+\ell)$ con probabilidad de fallo $O_A(\ell^{-A})$ simultáneamente, para todo $A>0$ fijo eligiendo la constante. Este precio dividido por $\sigma$ es $o(R^{-6})$. Al comparar las dos realizaciones se cancela incluso la diferencia determinista entre los centros de las visitas y del campo reiniciado. Usando el resultado de §3 y $s_K/\sigma\le2$ se obtiene (2).

---

<a id="capitulo-165"></a>

## [165] Independencia asintótica de campos en ventanas separadas

Consideramos varias observaciones de los mismos relojes de OSBD, con escalas de altura, direcciones y orígenes que pueden diferir. Damos una condición de separación que incluye cualesquiera exponentes distintos en el problema cerca del eje. La condición se puede satisfacer también a distancias que divergen arbitrariamente despacio en las unidades del paisaje.

### 1. Coordenadas relativas y enunciado cuantitativo

Una observación $a$ está especificada por el origen $(U_a,I_a)\in\mathbb R\times\mathbb Z$, la escala de filas $K_a$ y la duración por fila $\ell_a$, todas deterministas. Sean
$$
            T_a=K_a\ell_a,\qquad w_a=2\ell_a K_a^{2/3},
                            \qquad s_a=\sqrt{\ell_a} K_a^{1/3}.
$$
Se usa $\Phi_a(x,s)=(U_a+T_a s+w_a x,I_a+\lfloor K_a s\rfloor)$, el centro $K_a g(\ell_a)(t-s)+b_{\ell_a}w_a(y-x)$ de [59, (1)] y el divisor $s_a$ para el campo reiniciado $B_a^G$. El subíndice $a$ indica la observación y se suprime la perturbación de las puntas en la notación. Se admiten las de [87, §1] con $B_0$ fijo y centro nominal. Denotamos por $\mathcal H_a$ las visitas completas de [58, (1)] con su propio centro, la misma traslación y sus tiempos sin perturbar. Todos los campos usan una única familia original de procesos de Poisson independientes de tasa uno.

Para $a,b$ ordenados definimos
$$
 \begin{split}
    r&=K_b/K_a,\quad d=(I_b-I_a)/K_a,\\
    e&=(U_b-U_a-\ell_a(I_b-I_a))/w_a,\qquad
    v=K_b(\ell_b-\ell_a)/w_a,\\
    p&=w_b/w_a=r^{2/3}+2v r^{-1/3}K_a^{-1/3},\\
    D_{ab}&=\max(r,r^{-1},|d|,|e|,|v|).
 \end{split}                                                       \tag{1}
$$

Fijado $\nu\ge1$ existe $\rho>0$ con la siguiente propiedad. Sea $R\to\infty$, y considérense $1\le m\le R$ observaciones, con
$$
       K_a\le\ell_a^\nu,\qquad R\le\min_a K_a^\rho,\qquad
               D_{ab}\ge R^{50}\quad(a\ne b).                     \tag{2}
$$
Entonces hay un acoplamiento de la familia de relojes con $m$ directed landscapes **independientes** $\mathcal L_a$, tal que con probabilidad al menos $1-C_{\nu,B_0}R^{-99}$,
$$
      \max_{1\le a\le m}\sup_{\mathcal D_R}
        \max\{|\mathcal H_a-\mathcal L_a|,
                 \sup_G |B_a^G-\mathcal L_a|\}\le R^{-5}.          \tag{3}
$$
Se incluyen todas las perturbaciones indicadas, la elección de perfiles entre la semilla y el plano según los relojes y los dos redondeos de tiempo. Se admite que en $B_a^G$ las unidades sean las $\tau_a,\sigma_a$ de [87, §1] con el mismo $B_0$, cambiando también el factor $w_a$ de su centro por $\tau_a$. Las cantidades (1) y los tubos se siguen calculando con las unidades nominales.

### 2. Intersección de los tubos

Tomamos $\rho$ como en [164], disminuyéndolo en caso necesario, de modo que $K_a\ge R^{1000}$ y $K_a^\epsilon\ge R^{100}$ para el exponente de [87] en todas las observaciones. Ordenamos por $K_a$ creciente, desempatando de forma determinista, y usamos los tubos $\mathcal T_a$ de [164, (1)], trasladados a los respectivos orígenes. Para $b$ anterior a $a$ la proyección en filas de $\mathcal T_a\cap\mathcal T_b$ cabe dentro de un intervalo de a lo sumo $q_a=\lceil K_a R^{-30}\rceil$ filas.

En efecto en (1) tenemos $r\le1$. Para $r\le R^{-40}$ basta la longitud del tubo anterior, que usa a lo sumo $10K_b R+1$ filas. En otro caso, si hay una fila común $n$ en la que se tocan los intervalos de tiempo de los tubos, con $z=(n-I_b)/K_b$ se tiene
$$
                   |d|\le10R,\quad |z|\le5R,\quad
                              |e+v z|\le2R^4(1+p).
$$
La última desigualdad compara los tiempos de los ejes de los dos tubos a nivel $n$. Si $|v|\le R^{40}$, por (1) se tiene $p\le2$ para $R$ grande y $|e|\le 6R^4+5R^{41}$. Contradice (2). Para $|v|>R^{40}$, las filas posibles se encuentran en un intervalo que contiene a lo sumo
$$
        1+\frac{4K_b R^4(1+p)}{|v|}
          \ \le\ 1+8 K_b R^4
              (R^{-40}+r^{-1/3}K_a^{-1/3})\ \le\ q_a
$$
enteros. Esto prueba la afirmación sin acotar por separado el cociente de las duraciones por fila.

### 3. Construcción simultánea

En la observación $a$ conservamos los relojes originales en el conjunto determinista
$$
                   \mathcal T_a\ \setminus\
                     \bigcup_{b\ {\rm anterior\ a}\ a} \mathcal T_b .
$$
En el complemento tomamos una familia nueva de relojes, independiente de la original y de todas las demás familias nuevas. Al unir las restricciones de cada observación se obtiene una familia de relojes de Poisson independientes en todas las filas y tiempos por independencia de las restricciones disjuntas. Y las familias así construidas para las $m$ observaciones son mutuamente independientes, porque los conjuntos originales conservados son disjuntos. Esta afirmación se refiere a los datos completos de los relojes antes de escoger cualquier perfil.

Por §2 en el tubo de $a$ sólo se han sustituido relojes en a lo sumo $m-1\le R$ intervalos de a lo sumo $q_a$ filas cada uno. Aplicamos (2) de [164] entre la familia de $a$ y la original, simultáneamente por unión en $a$. Para cada familia construida se aplica [87, (1)] con radio $K_a^\epsilon$. Usamos leyes condicionales de los paisajes dadas las familias, con aleatoriedad auxiliar independiente. Así se preserva la independencia de los paisajes. Dado que $R^{-6}+K_a^{-4\epsilon}\le R^{-5}$ para $R$ grande y se pagan a lo sumo $2m$ fallos de probabilidad $\le C R^{-100}$, se obtiene (3).

### 4. Consecuencias en el límite

Para cualquier lista finita fija basta que todos los $K_a,\ell_a$ tiendan a infinito con $K_a\le\ell_a^\nu$ y que $D_{ab}\to\infty$ para cada par ordenado distinto. Se puede elegir $R$ en (2) tendiendo a infinito tan despacio como sea necesario. Se obtiene convergencia conjunta localmente uniforme en probabilidad en un acoplamiento con paisajes independientes, uno por observación y simultáneamente para todos los perfiles en cada una. En una sucesión, se usan los mismos paisajes en todos los índices realizando los relojes condicionalmente a ellos a partir de cada acoplamiento. Los espacios de configuraciones y de funciones continuas son borelianos estándar como en [58, §3]. Se conserva en cada índice la ley común de **una sola** familia de relojes para las observaciones que se comparan.

También se pueden usar determinísticamente $\tau_a\sim w_a$, $\sigma_a\sim s_a$ en las alturas reiniciadas. Se aplica (3) con unidades exactas y se reemplazan $x,y$ por $\tau_a x/w_a,\tau_a y/w_a$ antes de multiplicar el valor centrado por $s_a/\sigma_a$. Es el cambio exacto para el centro nominal y los tiempos físicos. Se conservan los redondeos y las perturbaciones. Por continuidad de los paisajes en compactos agrandados resulta la conclusión cualitativa. Como en [59, §1], las interpolaciones multilineales en mallas deterministas de paso tendiente a cero con la convención de cero en los vértices inválidos o no finitos convergen conjuntamente en ley para la topología uniforme sobre compactos, incluso con selección medible de perfiles según los relojes.

Por ejemplo, para un tiempo $T$ común y $K_a=T^{\alpha_a+o(1)}$ con exponentes fijos distintos $0<\alpha_a<1$ se cumplen (2) para algún $R=T^\delta$, $\delta>0$ fijo, cualesquiera sean los orígenes deterministas. En efecto las razones de escalas o sus inversas crecen como potencias y el grado $\nu$ se puede elegir común para toda la lista. A alturas enteras $K_a=k_a$ y $\ell_a=T/k_a$, desde la misma columna inicial y en la misma familia de relojes, se obtiene en particular
$$
       \left(\frac{h_{G_a}(T,k_a)-k_a g(\ell_a)}
                             {\sqrt T\, k_a^{-1/6}}\right)_{a=1}^m
               \ \Longrightarrow\
                   {\rm TW}_{\rm GUE}^{\otimes m}.                  \tag{4}
$$
Aquí $m$ es fijo. Se usa $\Phi_a$ desde $(0,0)$ hasta $(\ell_a/w_a,1-1/k_a)$, para incluir exactamente las $k_a$ columnas y el tiempo $T$. El centro del campo es $k_a g(\ell_a)-c_{\ell_a}$, cuya diferencia normalizada con el de (4) es $O(k_a^{-1/3})$ por [57, (2)]. La ley marginal de $\mathcal L_a(0,0;0,1)$ es la de [59, (3)]. La independencia del límite no exige independencia en la selección de los $G_a$.

---

<a id="capitulo-166"></a>

## [166] Ley conjunta de observaciones cercanas y separadas

Damos el complemento de [165]. Las observaciones que se mantienen a distancias acotadas en las coordenadas relativas se leen en un mismo paisaje. Esto identifica los límites conjuntos sobre los mismos relojes para toda lista finita de observaciones, tras extraer los parámetros que determinan los cambios de coordenadas. Se incluye una estimación uniforme dentro de cada familia de parámetros acotados.

### 1. Un cambio determinista

Mantenemos (1) de [165] en el orden $a,b$, y la notación de las puntas y centros de esa nota. Si $D_{ab}\le C_0$ fijo, sea $\omega=\ell_b/\ell_a$, de modo que
$$
     \omega=1+\frac{2v}{r K_a^{1/3}},\qquad
     \phi_{ab}(x,s)=(e+p x+v s,d+r s).
$$
Es una identidad exacta que $\Phi_a\circ\phi_{ab}=\Phi_b$. En la segunda coordenada se usa que $I_b-I_a$ es entero y en la primera que $T_a=K_a\ell_a$. En particular estas aplicaciones afines se componen exactamente, $\phi_{ac}=\phi_{ab}\circ\phi_{bc}$, por sus fórmulas antes de redondear las filas. Escribimos $\phi z$ cuando se aplica $\phi$ a ambas puntas.

Para describir los límites usamos
$$
 \begin{split}
   \psi(x,s)&=(e+r^{2/3} x+v s,d+r s),\\
   (\mathcal U_{r,d,e,v} L)(z)
     &= r^{-1/3}L(\psi z)+v^2 r^{-4/3}(t-s)
                                   +2v r^{-2/3}(y-x) .
 \end{split}                                                       \tag{1}
$$
En particular, si se escribe $J(z)=L(z)+(y-x)^2/(t-s)$, la correspondiente función en (1) tras sumar la misma parábola es $r^{-1/3}J(\psi z)$. Esto comprueba directamente la composición de los términos de corrección para las aplicaciones $\psi$ en los parámetros límite. A escala finita la composición física exacta usa $\phi$.

Con posiciones de OSBD en las unidades nominales, excepto la posible perturbación común de los tiempos físicos, se tiene
$$
 B_b^G(z)=\frac{s_a}{s_b}B_a^G(\phi_{ab}z)
                            +P_{ab}(t-s)+Q_{ab}(y-x),              \tag{2}
$$
donde
$$
 \begin{split}
  P_{ab}&=\frac{K_b}{s_b}
     (g(\ell_a)+b_{\ell_a}(\ell_b-\ell_a)-g(\ell_b)),\\
  Q_{ab}&=\frac{w_b}{s_b}(b_{\ell_a}-b_{\ell_b}).
 \end{split}                                                       \tag{3}
$$
En efecto el valor crudo es idéntico para el mismo perfil con los mismos tiempos físicos y decisiones de extremos. Al cambiar el centro se usa $p w_a=w_b$ y $v w_a=K_b(\ell_b-\ell_a)$. Las perturbaciones de módulo $\le B_0\log(2+\ell_b)$ se pueden admitir en la primera observación con $2B_0$ por comparabilidad. Las pendientes de apoyo se pueden elegir libremente en las dos observaciones.

Para las visitas obligatorias $\mathcal H_b$ se tiene la identidad análoga con $\mathcal H_a$ en lugar de $B_a^G$ al hacer **únicamente** los siguientes cambios en la derecha. En cada posición espacial de $\phi_{ab}$ se sustituye $v s$ por $v\lfloor K_b s\rfloor/K_b$ y análogamente para $t$, manteniendo las coordenadas temporales de la imagen. En el término con $P_{ab}$ se sustituye $t-s$ por $(\lfloor K_b t\rfloor-\lfloor K_b s\rfloor)/K_b$. En efecto se recuperan así exactamente los tiempos físicos de [58, (1)]. En las dos cartas el número de filas es $\lfloor K_b t\rfloor-\lfloor K_b s\rfloor$ y la diferencia de centros se calcula usando la duración nominal con ese número.

### 2. Diferencia de centros

Para $\nu\ge1$ fijo, $K_a\le\ell_a^\nu$, hay $\zeta>0$ según $\nu$ tal que, uniformemente para $D_{ab}\le C_0$ y $K_a$ suficientemente grande,
$$
  \left|\frac{s_a}{s_b}-r^{-1/3}\right|
      +|P_{ab}-v^2 r^{-4/3}|+|Q_{ab}-2v r^{-2/3}|
                        \le C_{\nu,C_0} K_a^{-\zeta}.             \tag{4}
$$
Para el primer término se usa $s_a/s_b=r^{-1/3}\omega^{-1/2}$ y $|\omega-1|\le C K_a^{-1/3}$. Para los otros dos aplicamos [64, (1)–(2)] con $\gamma=1/1000$ y $H=\nu+1$. Las partes principales de $P_{ab}$ y $Q_{ab}$, en el mismo orden, son
$$
 \begin{split}
    \frac{K_b^{2/3}}{\sqrt\omega}(\sqrt\omega-1)^2
           &=\frac{4v^2r^{-4/3}}{\sqrt\omega(1+\sqrt\omega)^2},\\
    2 K_b^{1/3}(\sqrt\omega-1)
           &=\frac{4v r^{-2/3}}{1+\sqrt\omega}.
 \end{split}
$$
El resto total de aquellas cotas queda acotado por
$$
      C\ell_a^{-\gamma}
         (1+K_b^{2/3}\ell_a^{-2H}+K_b^{1/3}\ell_a^{-H}).
$$
Esto da (4), incluso para $v=0$, tomando $\zeta=\gamma/\nu$. El signo positivo de las correcciones en (1) procede de restar en la nueva caja su propio centro.

### 3. Comparación uniforme dentro de cada grupo

Fijemos $C_0\ge1$, $\nu\ge1$ y $B_0<\infty$. Tomamos una lista de $m$ observaciones principales $a$ como en [165]. Para algún $\rho_1>0$ según $\nu$ pedimos
$$
 R\longrightarrow\infty,\qquad 1\le m\le R,\qquad
 K_a\le\ell_a^\nu,\qquad R\le\min_a K_a^{\rho_1},\qquad
 D_{aa'}\ge R^{100}\ \ (a\ne a').
$$
Entonces hay paisajes independientes $\mathcal L_a$ acoplados con los relojes comunes de modo que, con probabilidad al menos $1-C_{\nu,C_0,B_0} R^{-100}$, **para cada observación principal y todas las observaciones $b$ con $D_{ab}\le C_0$** se tiene, con los parámetros de (1) calculados en el par,
$$
 \sup_{\mathcal D_R}\max\left\{
       |\mathcal H_b-\mathcal U_{r,d,e,v}\mathcal L_a|,
       \sup_G |B_b^G-\mathcal U_{r,d,e,v}\mathcal L_a|
                \right\}\le R^{-6}.                               \tag{5}
$$
Se usan las escalas nominales y se incluyen en $B_b^G$ las perturbaciones y los dos redondeos de [165, §1]. No hace falta acotar la cantidad de observaciones secundarias. El enunciado proporciona un evento medible antes de escogerlas y permite elecciones con los relojes para las cuales las variables de interés sean medibles.

Para probarlo tomamos $S=R^2$, $\rho_1\le\min(\rho/2,\zeta/100,1/500)$ con $\rho$ de [165]. Usamos [165, (3)] en las principales con radio $S$ y tope de perturbaciones aumentado para incluir las de $b$ y los redondeos. Esto da error $S^{-5}$ y probabilidad de fallo $O(S^{-99})$. Se elige en cada principal una pendiente de apoyo fija para esa comparación. Para $z\in\mathcal D_R$, las tres imágenes usadas, $\phi_{ab}z$, su corrección para las visitas y $\psi z$, están en $\mathcal D_S$ para $R$ grande por la cota en (1) de [165]. Las distancias entre ellas son a lo sumo $C R K_a^{-1/3}$ por (1) de esa nota y por el error de las partes enteras.

Para cada paisaje principal pedimos las cotas de [87, §6] usadas en (5) y (8) de esa nota con radio $S$. Cuestan fallo de potencia arbitraria, incluso tras sumar los $m$ casos. Así el paisaje tiene norma a lo sumo $C S^3$ en $\mathcal D_S$. El módulo entre las imágenes es $o(S^{-5})$ pues $R K_a^{-1/3}=o(S^{-20})$. El precio de (4) en el producto y las dos traslaciones se acota por $C K_a^{-\zeta}(S^3+R)$ y el del redondeo temporal del término con $P_{ab}$ por $C/K_b$. En conjunto, al aplicar (2) y su versión para las visitas, el error es a lo sumo $C' S^{-5}=o(R^{-6})$. Esto prueba (5). Se hizo una sola comparación de campos por principal. Las restantes son identidades y cotas simultáneas en los parámetros.

### 4. Todas las listas finitas

Para una lista finita de observaciones deterministas en los mismos relojes supongamos $K_a,\ell_a\to\infty$ y $K_a\le\ell_a^\nu$ para algún grado fijo común. De toda sucesión se puede extraer otra en la cual, para cada par ordenado,

* los cuatro parámetros $(r,d,e,v)$ de (1) de [165] convergen a valores finitos con $0<r<\infty$, o bien
* $D_{ab}\to\infty$.

Basta extraer sucesivamente en los pares, usando la compacidad de los conjuntos $D_{ab}\le C$. El primer caso es una relación de equivalencia en la lista. En efecto en ese caso $p\to r^{2/3}$, la inversa afín se mantiene acotada en los parámetros y la composición de dos aplicaciones con parámetros convergentes tiene la misma propiedad. Se usa la fórmula exacta para $\phi_{ab}$, con inversa $\phi_{ba}$ y composición como en §1.

Elegimos una principal $a$ en cada clase y tenemos la siguiente ley conjunta en el límite,
$$
    (\mathcal H_b,B_b^{G_b})\quad\longrightarrow\quad
       (\mathcal U_{r,d,e,v}\mathcal L_a,\
                         \mathcal U_{r,d,e,v}\mathcal L_a)          \tag{6}
$$
para cada $b$ de su clase, donde se utilizan los parámetros límite del par $a,b$ y los paisajes de las distintas clases son independientes. Se incluye $b=a$ con transformación identidad. La convergencia es localmente uniforme en probabilidad en un acoplamiento con un mismo vector de paisajes a lo largo de la sucesión extraída. Es simultánea para todos los perfiles y perturbaciones de [165]. En efecto se elige $R\to\infty$ suficientemente lento en §3, se usan las leyes condicionales como en [165, §4] y se aplica continuidad uniforme en compactos a las transformaciones de (1). Si los parámetros ya tienen esos comportamientos se usa la sucesión entera. La ley descrita no depende de la elección de representantes puesto que se obtuvo como límite de la misma ley conjunta. Cada copia transformada tiene ley de directed landscape por la marginal de [87, (1)].

El mismo argumento de cambio de unidades de [165, §4] conserva (6) cuando en $B_b$ se usan escalas deterministas $\tau_b\sim w_b$, $\sigma_b\sim s_b$ y sus centros ajustados. Para las interpolaciones de los dos campos en mallas deterministas de paso tendiente a cero con la convención de [58, §5] se obtiene convergencia conjunta en ley en la topología uniforme sobre compactos. En particular, para dos campos reiniciados enteros la convergencia de esas interpolaciones a una ley producto de paisajes ocurre **si y sólo si** $D_{ab}\to\infty$. La divergencia en un sentido implica la del otro por la fórmula de la inversa en toda subsucesión acotada. Si falla hay una subsucesión con transformación finita e invertible en (6). El segundo campo es una función medible del primero y es no degenerado en un punto, lo cual impide la independencia. Se trata de campos completos y no de una afirmación de necesidad para dos valores aislados.

### 5. Lectura a tiempo final común

Si las observaciones tienen origen común y $T_a=T_b=T$ entonces
$$
        d=e=0,\qquad v=\frac{K_a-K_b}{2K_a^{2/3}} .
$$
Por tanto si $|K_a-K_b|/K_a^{2/3}\to\infty$ se obtiene independencia en el límite, aun cuando el cociente de las escalas tienda a uno. Si $v\to v_0$ finito, necesariamente $r\to1$. Para $K_a,K_b$ enteros aplicamos las mismas puntas que en [165, (4)] y obtenemos en la normalización de esa fórmula, en el orden $a,b$,
$$
     \big(\mathcal L(0,0;0,1),\
                    \mathcal L(0,0;v_0,1)+v_0^2\big) .
$$
Esta descripción vale conjuntamente para una lista finita de desplazamientos con límites finitos al usar el mismo campo principal. El signo de la coordenada $v_0$ viene de mantener fijo el tiempo físico al aumentar o disminuir el número de columnas.

---

<a id="capitulo-167"></a>

## [167] Desviaciones logarítmicas simultáneas en la pendiente efectiva

La potencia arbitrariamente pequeña de [74, (3)] se puede sustituir por la potencia $2/3$ del logaritmo, manteniendo el fallo de orden arbitrario. Usamos [87] para obtener una estimación de probabilidad pequeña en una sola ventana y una amplificación por subbandas disjuntas. Se evita multiplicar una pérdida de discretización en cada generación.

### 1. Las dos cotas

Fijemos $\nu,P\ge1$, $0<c<C$, $A>0$. Tomemos las visitas completas $D_m=K_m^{\rm raw}$ de [44, §2] en $1\le m\le\ell^\nu$ filas consecutivas con índices y puntas en una ventana de radio $\ell^P$. Se puede trasladar la ventana por un origen determinista. Sean $\Lambda=\log(2+\ell)$ y $s_m(\lambda)=\sqrt\lambda\,m^{1/3}$. En un evento de probabilidad al menos $1-O_A(\ell^{-A})$, simultáneamente para todas las bandas y las puntas reales $u,v$ con $\lambda=(v-u)/m\in[c\ell,C\ell]$,
$$
         |D_m(u,v)-m g(\lambda)|
                     \le C_A \Lambda^{2/3}s_m(\lambda) .          \tag{1}
$$
Los valores son crudos, con extremos cerrados, y la estimación implica viabilidad. También vale para las alturas de OSBD en esas $m$ columnas, con todos los perfiles de [59, §1] y las perturbaciones de tiempos de [87, §1] con un $B_0$ fijo, dejando intacto el centro. Para el libre de Poisson y para la referencia browniana con deriva uno se usa $a(\lambda)=\lambda+2\sqrt\lambda$ en lugar de $g$ y las puntas nominales.

Empezamos por visitas. Basta probarlo para puntas enteras en la ventana ampliada en dos unidades y en pendientes $[c\ell/2,2C\ell]$, ajustando las constantes. En efecto por inclusión se redondea por los dos lados y $m g$ varía en $O(1)$ por [57, (2)]. Esta convención de ampliación se usará tácitamente, llamando de nuevo $c,C$ a los límites para las puntas enteras. La constante genérica $C_A$ puede depender también de los demás parámetros fijos.

### 2. Una caja determinista con las dos puntas móviles

Pongamos $b=1/100$. Para $m\le\ell^b$ basta [44, (4a), (6c)] en una pareja de puntas enteras, usando en el primer sumando de (6c) $C_{A'}\Lambda^{2/3}$ como $K_{\log}$ por la cola $\exp(-c' h^{3/2})$ allí indicada. El costo $C_A m^2\Lambda+C m\ell^{31/100}$ es $o(s_m(\lambda))$. Como $m<\lceil\lambda^{1/50}\rceil$ para $\ell$ grande, el centro de base es $a$ y $m|g(\lambda)-a(\lambda)|=o(s_m(\lambda))$ por [57, (1)]. Tomamos $A'$ tan grande como exija la unión polinómica.

Para las bandas más largas utilizaremos el siguiente hecho. Sea $d$ una altura entre $\ell^{b/2}$ y $\ell^\nu$ con una banda determinista y puntas centrales deterministas $u_*,v_*$ con $\theta=(v_*-u_*)/d\in[c\ell/4,4C\ell]$. Definimos
$$
 W_d(u',v')=\frac{D_d(u',v')-d g(\theta')}{s_d(\theta')},
                      \qquad \theta'=(v'-u')/d .
$$
Para ciertas constantes $\alpha>0$ y $B_0'>0$ independientes de $A$, si $w_d(\theta)=2\theta d^{2/3}$, se cumple
$$
    \Pr\left\{\sup_{\max(|u'-u_*|,|v'-v_*|)\le w_d(\theta)}
                       |W_d(u',v')|>B_0'\Lambda^{2/3}\right\}
                          \le\ell^{-\alpha}.                     \tag{2}
$$
En efecto los cocientes $\theta'/\theta=1+O(d^{-1/3})$ se mantienen cerca de uno. Por [64, (2)] con $H>\nu+1$ el paso del centro en $W_d$ a la tangente en $\theta$ cuesta $O(s_d(\theta))$ en crudo. En [87, (1)] tomamos $K=d$, parámetro de tamaño $\theta$ y grado $\nu+1$, trasladando el origen a la punta izquierda central y al nivel anterior a la banda. Con tiempos del campo $0,1$ y posiciones en $[-1,1]$ se obtiene la comparación uniforme con el paisaje salvo probabilidad $O(d^{-\alpha_0})$ para algún $\alpha_0>0$. El supremo del paisaje en ese compacto tiene cola $C'\exp(-c' h^{3/2})$ a nivel $h\ge1$ por [87, (5) y §6]. Esto da (2), reduciendo $\alpha$ si hace falta. Cada evento de la izquierda está determinado por las filas de su propia banda. Por ejemplo se expresa con las listas de marcas y las puntas en la ventana acotada, en la completación como en [58, §5]. No se usa independencia de acoplamientos auxiliares.

### 3. Extraer muchas bandas independientes

Sea $D$ fijo tal que haya a lo sumo $\ell^D$ elecciones enteras de la banda raíz y sus dos puntas. Fijemos un entero $p$ con $\alpha p/2>A+D+1$. Usaremos un $\eta>0$ tan pequeño que
$$
          1000\eta<\min(\alpha,b/4).
$$
Trabajamos en el evento de [74, (3)–(4)] con exponente $\eta$ y $\kappa=b/4$ en una ventana de grado algo mayor y pendientes efectivas entre $c\ell/4$ y $4C\ell$. La probabilidad descartada es $O_A(\ell^{-A})$. En ese evento cada $|W_d|$ en el rango de pendientes es a lo sumo $C'\ell^\eta$.

Consideremos una raíz de altura $m\ge\ell^b$, con $\lambda=(v-u)/m$ como en §1, y el árbol determinista de sus mitades redondeadas, hasta profundidad
$$
                    h=\lfloor 24\eta\log\ell\rfloor .
$$
Las alturas de los nodos son $\ge m2^{-h}-1\ge m\ell^{-18\eta}\ge\ell^{b/2}$ para $\ell$ grande. Asignamos los tiempos a todos los bordes del árbol de una de dos maneras.

* Para estudiar la desviación positiva, fijamos cualquier óptimo de la raíz y cortes admisibles entre sus filas. Cada subtramo es óptimo por [44, (2)]. En todo borde de fila que se usa, a distancia $r$ del inicial, el tiempo difiere de $u+r\lambda$ a lo sumo en $C'\ell^\eta w_m(\lambda)$ por [74, (4)], pues cada prefijo no vacío tiene al menos $\ell^{b/2}$ filas.
* Para la desviación negativa tomamos los tiempos exactos $u+r\lambda$.

Por tanto la pendiente efectiva de cada nodo difiere relativamente de $\lambda$ en $O(\ell^{19\eta}m^{-1/3})=o(1)$ y (3) de [74] se aplica a todos ellos. Para un nodo sea $Z$ la parte positiva de $W_d$ en el primer caso y la parte negativa en el segundo. Si $Z_1,Z_2$ son las correspondientes cantidades en sus dos hijos, se tiene
$$
                         Z\le 0.81(Z_1+Z_2).                     \tag{3}
$$
En efecto en el primer caso la suma de los dos centros es a lo sumo el centro del padre por concavidad. En el segundo caso los centros se suman exactamente y el óptimo del padre es al menos la suma a ese corte. Las razones de las escalas de los hijos a la del padre son $2^{-1/3}+o(1)$.

Supongamos $Z>B\Lambda^{2/3}$ en la raíz con $B=10^p B_0'$. En cada nodo retenido con $Z>t$ retenemos un hijo a umbral $1.10t$ si alguno lo supera, y en caso contrario los dos a umbral $t/10$. En efecto $1.20\cdot0.81<1$ en (3). Continuamos dividiendo una hoja a la vez hasta tener $p$ hojas. Antes de ese instante hay menos de $p$ bifurcaciones en todo el árbol retenido. No se puede alcanzar profundidad $h$ con esa restricción puesto que el umbral sería al menos
$$
                 10^{-p} B\Lambda^{2/3}(1.10)^{h-p}
                                       > C'\ell^\eta
$$
para $\ell$ grande. Así se obtienen $p$ hojas disjuntas en filas y en todas ellas $Z>B_0'\Lambda^{2/3}$. No se ha usado independencia para hojas escogidas a partir del óptimo.

### 4. Precio de la selección y otras leyes

Para cada raíz y nodo deterministas de altura $d$ usamos alrededor de las dos puntas de la recta la malla de paso $w_d(\lambda)/4$ en cada argumento, hasta distancia $C'\ell^\eta w_m(\lambda)+w_d(\lambda)$. Hay a lo sumo $C''\ell^{13\eta}$ elecciones por argumento, pues $m/d\le\ell^{18\eta}$. En cada pareja central la pendiente $\theta$ es $(1+o(1))\lambda$, así que las ventanas de (2) cubren todas las puntas del nodo que se admitieron. El número de nodos es $\le 2^{h+1}$. Para $\ell$ grande tenemos a lo sumo $\ell^{50\eta}$ ensayos de (2) por raíz, antes de conocer los relojes.

Por §3 en caso de una desviación en la raíz hay $p$ de esos ensayos en bandas disjuntas en filas con el evento de (2). Para cada tal lista determinista la probabilidad es a lo sumo $\ell^{-\alpha p}$ por independencia, sin condicionar en [74] ni en el árbol retenido. La unión total cuesta a lo sumo
$$
            \ell^{D+(50\eta-\alpha)p}\le\ell^{-A-1}.
$$
Junto con las excepciones ya descontadas, esto prueba (1).

Para OSBD se usa [61, (1)] entre intervalos abiertos y cerrados que encierran las perturbaciones y el intervalo nominal, como en [164, §4]. Se agrega a lo sumo $C_A\Lambda$ en crudo. Para el libre de Poisson en la base se omite (4a) de [44]. Para $m\ge\ell^b$ basta aplicar [113, (1)] con $t=v-u$ en cada pareja entera. La traslación entre la primera partícula y la primera parte de la forma da un error de una unidad y, a nivel $C_{A'}\Lambda^{2/3}$, el mínimo de esa cota es el término de potencia $3/2$. Para la referencia browniana se usa la misma estimación en el origen de [44, §4] que se utilizó en la base. Al pasar de puntas enteras a reales se prolonga el camino hasta puntas exteriores o desde puntas interiores, con costo $O_A(\sqrt\Lambda)$ en las dos filas extremas por reflexión y unión polinómica. Para ambas leyes la variación del centro cuesta $O(1)$ en el rango comparable. En todos los casos la unión se hace antes de la selección de las puntas.

---

<a id="capitulo-168"></a>

## [168] Tangentes para toda duración y cortes de trayectorias casi óptimas

Aplicamos [167] para refinar la localización de [74, §§1–2]. Incluimos subtramos interiores y déficit de optimalidad. Para una sola fila y tiempos de longitud no acotada por un múltiplo de la duración nominal se necesita un término adicional.

### 1. Las leyes puras

Conservamos el rango, las ventanas y la convención de probabilidad $1-O_A(\ell^{-A})$ de [167, §1]. Usamos las tres leyes puras de [74, §1], visitas completas $K^{\rm raw}$, libre de Poisson y referencia browniana con deriva uno. Escribimos $g_D$ para su forma, $b_D(\theta)$ para cualquier pendiente de apoyo y
$$
       D_{m,\theta}(u,v)=D_m(u,v)-m g_D(\theta)
                                  -b_D(\theta)(v-u-m\theta).
$$
Usamos $\theta\asymp\ell$ con límites fijos, $V=v-u\ge0$, $x=V/(m\theta)$, $\Lambda=\log(2+\ell)$,
$$
       E_m=\sqrt\ell\,(\Lambda^{2/3}m^{1/3}+\Lambda).
$$
Simultáneamente en todos los datos, hay $c_1>0$ y $C_A<\infty$ tales que
$$
       D_{m,\theta}(u,v)
          \le C_A E_m-c_1 m\sqrt\theta\,(\sqrt x-1)^2 .           \tag{1}
$$
Para $x\asymp1$ rige además
$$
     -C_A\Lambda^{2/3}s_m(\theta)-C m\sqrt\theta\,(\sqrt x-1)^2
          \le D_{m,\theta}(u,v) ,
                                                                    \tag{2}
$$
y se puede usar $C_A\Lambda^{2/3}s_m(\theta)$ en lugar de $C_A E_m$ en (1). Se sobreentiende en (1) el valor $-\infty$ de visitas en inviabilidad.

### 2. Estimaciones fuera del rango comparable

Para $x$ en un compacto de $(0,\infty)$ usamos [167, (1)] y [64, (2)] con $H>\nu+1$ como en [74, §1]. La corrección de tangente para la forma $a$ es exacta. Queda $x\notin[1/2,2]$, donde para $m\ge\ell^{1/100}$ sirve (1) de [74] con $\eta=1/1000$. En efecto $\ell^\eta m^{1/3}=o(m)$ y el error se absorbe en una fracción del cuadrado.

Sea $\Lambda\le m<\ell^{1/100}$. Para la referencia se tiene con $V\ge0$, simultáneamente,
$$
     D_m(u,v)\le V+2\sqrt{mV}
          + C_A\Lambda^{2/3}\sqrt V\,m^{-1/6}
          + C_A\Lambda^{2/3}(1+\sqrt m).
                                                                    \tag{3}
$$
Para puntas enteras usamos la cola de [44, §4] empleada en (6c) de esa nota y unión polinómica. Para las reales prolongamos hasta puntas exteriores a costo $O_A(\sqrt\Lambda)$, las raíces de las duraciones varían en una constante y la variación de la forma es $O(1+\sqrt m)$.

Para el libre de Poisson se tiene la misma estimación con el sumando adicional $C m\ell^{31/100}$ hasta $V\le T=\ell^{21/20}\log^2\ell$, por [44, (6c)] y redondeo exterior. En las visitas usamos ese mismo límite superior. Para las tres leyes el error que depende de $V$ en (3) es
$$
                  C_A s_m(\theta)\Lambda^{2/3}\sqrt x .
$$
Al restar la tangente de $a$ se gana $m\sqrt\theta(\sqrt x-1)^2$. La parte con $|\sqrt x-1|$ del error se absorbe en un cuarto del cuadrado más $C'_A\sqrt\theta\,m^{-1/3}\Lambda^{4/3}$, que es $O_A(s_m(\theta)\Lambda^{2/3})$ por $m\ge\Lambda$. Los demás errores en crudo son $o(s_m(\theta))$.

Para $V>T$ en las dos leyes de Poisson se usa el último argumento de [44, §4]. La cuenta máxima es a lo sumo $V+C_A(\sqrt{mV\Lambda}+m\Lambda)$ por las cuentas individuales en todos los intervalos y Cauchy–Schwarz. El error es $o(V/\sqrt\theta)$ y $x\to\infty$ uniformemente, así que se sigue teniendo (1) con la tangente de $a$. En todos los usos del libre para las visitas se sustituye la tangente de $a$ por la de $g$ con costo $o(m\sqrt\theta(1+x))$ por [57, (2)]. Como $x\notin[1/2,2]$ esto sólo disminuye la constante positiva de la penalización.

Por último, para $m<\Lambda$ concatenamos $q=\lceil\Lambda\rceil$ filas al final desde $v$ hasta $v+q\theta$. Ampliamos las ventanas y el grado de altura en las estimaciones ya probadas, con todos los extremos permitidos. La cota (2) permite restar el tramo añadido a costo $O_A(\sqrt\ell\Lambda)$, pues se concatena en un corte fijo y el centro se suma. El término de pérdida de (1) para el total domina el deseado salvo un cambio de constante, ya que
$$
   |\sqrt{V/\theta}-\sqrt m|
     \le|\sqrt{V/\theta+q}-\sqrt{m+q}|+2\sqrt q .
$$
Esto prueba (1) en todos los tamaños.

**Necesidad de un error para duraciones libres.** Incluso para $m=1$, tomando $\theta=\ell$, una ventana de radio $\ell^3$ y una sola fila de Poisson, con probabilidad tendiente a uno el máximo de $D_{1,\ell}$ supera $c_2\sqrt\ell\Lambda$ para algún $c_2>0$. En efecto tomamos intervalos disjuntos de longitud $V=\ell\Lambda/20$. Para una Poisson de media $V$, la probabilidad de valer $j=\lceil V+2V/\sqrt\ell\rceil$ es
$$
     \exp\{-V[(j/V)\log(j/V)-j/V+1]-\tfrac12\log V+O(1)\}
                              =\ell^{-3/5+o(1)}
$$
por Stirling y Taylor. Hay al menos $\ell$ ensayos independientes. El exceso de $j$ respecto de la tangente en esa duración es $(1+o(1))V/\sqrt\ell$ por [57, (2)] o por la fórmula de $a$. La cuenta es viable en las visitas y las puntas deterministas no tienen marcas casi seguramente. Esta observación impide usar para toda duración sólo el término $\sqrt\ell\,\Lambda^{2/3}m^{1/3}$.

### 3. Duración de todo subtramo

En el mismo sentido de probabilidad, consideremos cualquier banda de $n$ filas de una ley pura, con duración $n\theta$ de pendiente efectiva $\theta\asymp\ell$. Sea una trayectoria de peso al menos el óptimo menos $\Delta\ge0$ en crudo. Se entiende una trayectoria admisible con sus cortes entre filas, con tiempos no decrecientes y, en las visitas, al menos una marca por fila. Las puntas de la banda corresponden a los cortes extremos. Si $V_L$ es la duración entre dos cortes separados por $L\ge1$ filas y $d=\Delta/\sqrt\ell$, entonces simultáneamente
$$
        |V_L-\theta L|\le
            C_A\ell\big(\Lambda^{1/3} L^{2/3}
                               +\sqrt{d L}+\Lambda+d\big).        \tag{4}
$$
No se fija la posición del subtramo y se puede elegir $\Delta$ a posteriori.

En efecto toda subtrayectoria entre cortes es óptima salvo a lo sumo $\Delta$, pues se podría sustituir conservando la trayectoria exterior. Para Poisson no se repiten marcas en filas distintas y no hay empates de tiempo entre ellas. Para los brownianos no hay costo de empalme. Tomemos $L\ge C_0(\Lambda+d)$ para una constante grande y bajemos desde la banda total a la de interés. En cada paso desde una banda de $j>L$ filas elegimos una subbanda de $i=\max(L,\lceil j/2\rceil)$ filas que contenga la deseada, conservando todos los cortes. Llamemos $\theta_j$ y $\theta_i$ a sus pendientes efectivas. Si $\theta/2\le\theta_j\le 2\theta$, se aplica (2) al total y (1) a la subbanda y las a lo sumo dos bandas exteriores con la misma tangente en $\theta_j$. Al descartar las otras pérdidas se obtiene
$$
       c_1 i\sqrt{\theta_j}
                   (\sqrt{\theta_i/\theta_j}-1)^2
           \le C_A\sqrt\ell\,(\Lambda^{2/3}j^{1/3}+d).
$$
Así $|\theta_i/\theta_j-1|\le C'_A((\Lambda/i)^{1/3}+\sqrt{d/i})$ para $C_0$ grande. La suma en las alturas sucesivas es a lo sumo $C''_A((\Lambda/L)^{1/3}+\sqrt{d/L})$ por la progresión geométrica con a lo sumo un paso final adicional. La hacemos menor que $1/4$ eligiendo $C_0$, lo cual justifica inductivamente la comparabilidad de todas las pendientes y da (4) por multiplicación.

Si $L<C_0(\Lambda+d)$, se toma una banda mayor que la contenga de altura $\lceil C_0(\Lambda+d)\rceil$ si ésta cabe. Por lo anterior su duración es $O_A(\ell(\Lambda+d))$. Si no cabe se usa la duración total. La monotonía de los cortes da la misma cota para $V_L$, suficiente para concluir.

En particular una trayectoria óptima tiene subtramos de una sola fila de duración $O_A(\ell\Lambda)$. Se puede también prolongar (4) a pares de puntos del recorrido en las filas extremas del subtramo añadiendo ese error en el caso óptimo y $O_A(\ell(\Lambda+d))$ en general, por (4) en las filas extremas. Para OSBD esta última afirmación se aplica directamente al camino de visitas de un sufijo una vez identificada su banda y su déficit, siempre que el sufijo sea no vacío y su pendiente efectiva comparable con $\ell$. Las omisiones iniciales quedan fuera del cálculo. No se ha impuesto a OSBD la obligación de visitar todas las filas.

---

<a id="capitulo-169"></a>

## [169] Incrementos en tiempo físico y al añadir filas

Damos un control simultáneo del cambio de una altura al mover una o las dos puntas. A distancias de tiempo físico menores que $\ell\log\ell$ se usa la inversión de [61] para evitar el costo aditivo de una franja entera de [168, (1)].

### 1. Enunciados

Conservamos los parámetros de [167, §1] y las convenciones de [168, §1]. Para $D$ se admite cualquiera de las tres leyes puras. En las visitas completas también se puede poner, en cada término por separado, una altura de OSBD sobre las mismas columnas, con los perfiles y perturbaciones de [167]. $m$ es el número de columnas utilizadas, incluidas ambas extremas en OSBD. Las unidades en los enunciados son crudas.

En una ventana polinómica, con probabilidad $1-O_A(\ell^{-A})$, valen simultáneamente las siguientes dos estimaciones. Las constantes pueden depender de las comparabilidades fijas.

* Sean $(u,v)$ y $(u',v')$ dos parejas de puntas en la misma banda de $m$ filas, con $V=v-u$, $V'=v'-u'$, $V/m=\theta\asymp\ell$, $V'/m\asymp\ell$, $H=\max(|u-u'|,|v-v'|)$. Entonces
$$
    |D_m(u',v')-D_m(u,v)-b_D(\theta)(V'-V)|
       \le C_A\left(\Lambda+\sqrt{H\Lambda}
                          +\frac{H^2}{m\ell^{3/2}}\right).
                                                                    \tag{1}
$$
* Se añaden $q\ge1$ filas consecutivas al final y se prolonga la duración en $q\lambda$, con $\lambda\asymp\ell$ y $m+q\le\ell^\nu$. Para $\theta=(v-u)/m\asymp\ell$,
$$
   |D_{m+q}(u,v+q\lambda)-D_m(u,v)-qg_D(\lambda)|
      \le C_A\sqrt\ell\left(
         \Lambda+\Lambda^{2/3}q^{1/3}+q(\lambda/\theta-1)^2\right).
                                                                    \tag{2}
$$
También se admite añadir las filas al principio y sustituir $u$ por $u-q\lambda$. La dirección del orden de las marcas se conserva.

Por [61, (1)] como en [167, §4], el paso de OSBD a las visitas con extremos nominales cerrados cuesta a lo sumo $C_A\Lambda$ simultáneamente. Para las leyes puras siempre podemos usar también el evento correspondiente a la inversión de filas y tiempos. Para Poisson el tiempo cambia de signo y se invierte el orden de las marcas, conservando ambos extremos cerrados. Para el browniano de dos lados se usa la familia invertida y reflejada $t\mapsto-B(-t)$, que conserva los incrementos al orientar de nuevo el intervalo. Se trabajará con estos eventos desde el comienzo.

### 2. Una prolongación corta

Sea $0\le h\le\ell\Lambda$ y supongamos que las duraciones de $(u,v)$ y $(u,v+h)$ por fila son comparables con $\ell$. Afirmamos que
$$
      |D_m(u,v+h)-D_m(u,v)-h|
                          \le C_A(\Lambda+\sqrt{h\Lambda}).        \tag{3}
$$
La cota inferior se obtiene prolongando en la última fila. Para una cuenta en $(v,v+h]$ o para el correspondiente incremento browniano con deriva, la desviación respecto de $h$ es $O_A(\Lambda+\sqrt{h\Lambda})$ simultáneamente por Chernoff o la cola gaussiana en tiempos enteros y redondeo interior y exterior. En el caso browniano se pagan las oscilaciones de longitud hasta dos por reflexión.

Para la superior cortamos un óptimo de la caja más larga en el tiempo $v$. Sea $p$ la última fila en que se tomaron marcas hasta $v$ incluido, con $p=0$ si no se tomaron. En la versión browniana se usa una fila cuyo intervalo contiene $v$. El peso del prefijo es a lo sumo $D_m(u,v)+C_A\Lambda$. Para las visitas, el prefijo cubre las primeras $p$ filas y se aplica [61, (1)] en tiempo y filas invertidos, con el prefijo vacío incluido en el máximo. Para los libres no cuesta nada completar filas con incrementos nulos.

Si $0<p<m$, en Poisson fijamos el corte tras $p$ en el máximo de $v$ y la última marca tomada en la fila $p$ en toda la cadena. Las marcas posteriores de otras filas son posteriores a ese corte. Se pueden elegir todos los cortes siguientes en $[v,v+h]$, moviendo los de filas vacías en el libre. La parte de la fila $p$ que queda después de $v$ se cuenta aparte en el sufijo. Si $p=0$ sólo es necesario que las $m-1$ últimas filas dispongan de tiempo $\le h$, lo que se logra moviendo el primer corte hasta al menos $v$. Para el browniano las filas posteriores a $p$ ya están en ese intervalo. En todos los casos quedan tras $v$ a lo sumo $C_A\Lambda$ filas disponibles para el peso restante, incluyendo la posible fila de cruce. En efecto, si $L$ filas consecutivas entre cortes tienen duración $\le\ell\Lambda$, por [168, (4)] en la trayectoria óptima
$$
                 c L\le\Lambda+C_A(\Lambda^{1/3}L^{2/3}+\Lambda)
$$
y entonces $L=O_A(\Lambda)$. Esto se aplica a $L=m-p$ si $p>0$ y a $m-1$ si $p=0$, omitiendo alturas nulas.

El sufijo está dominado por el libre de $r=\lceil C'_A\Lambda\rceil$ filas terminando en la última, a las mismas puntas $v,v+h$, agregando si hace falta filas anteriores de tiempo cero. Para Poisson ese libre es
$$
                   \le h+C''_A(\Lambda+\sqrt{h\Lambda}) .
$$
En tiempos enteros a distancia $h\ge r$ se usa [113, (1)] a nivel $C_{A'}\Lambda^{2/3}$ y unión polinómica, ya que $2\sqrt{rh}+\Lambda^{2/3}\sqrt h\,r^{-1/6}=O_A(\sqrt{h\Lambda})$. Para duraciones menores se amplía hasta $r$, redondeando al exterior. El browniano admite la misma cota para toda duración por el argumento de tiempos enteros de [168, (3)] con $r\asymp\Lambda$. Se conserva aquí el error de redondeo $O_A(1+\sqrt r+\sqrt\Lambda+\Lambda^{2/3}r^{-1/6})$ antes de mayorarlo como en esa fórmula. Los eventos para las bandas de $r$ filas se piden después de fijar la constante para el control de $L$, sin condicionar en dicho control. Esto prueba (3). Como $|b_D(\theta)-1|\le C/\sqrt\ell$ por [57, (2)] y la fórmula de $a$, se puede centrar en (3) con cualquier $b_D(\theta)h$ de pendiente comparable.

### 3. Escalas mayores

Primero variamos el extremo derecho entre $v_1$ y $v_2$ con $h=|v_2-v_1|>\ell\Lambda$. Denotemos por $\theta_i$ las pendientes efectivas correspondientes. Para cada $i=1,2$ probaremos una cota superior para
$$
    D_m(u,v_i)-D_m(u,v_j)-b_D(\theta_i)(v_i-v_j),
                              \qquad j=3-i ,
$$
con el lado derecho de (1) en $H=h$. Sea
$$
                r=\left\lceil C_0(h/\ell)^{3/2}\Lambda^{-1/2}
                                                   \right\rceil
$$
con $C_0$ grande. Si $r\ge m$, por [167, (1)] y [64, (2)] con $H$ de esa fórmula mayor que $\nu+1$, el error es a lo sumo
$$
             C_A\left(s_m(\theta_i)\Lambda^{2/3}
                                 +h^2/(m\ell^{3/2})\right),
$$
suficiente porque $s_r(\theta_i)\Lambda^{2/3}=O_A(\sqrt{h\Lambda})$. El sumando cuadrático es la pérdida entre la tangente en $\theta_i$ y la forma en $\theta_j$. Para $a$ la identidad es exacta.

Si $r<m$, sea $p$ el tiempo antes de las últimas $r$ filas en un óptimo hacia $v_i$. Por [168, (4)]
$$
                  |v_i-p-r\theta_i|
                          \le C_A\ell\Lambda^{1/3} r^{2/3}.
$$
También $h\le C_0^{-2/3}\ell\Lambda^{1/3}r^{2/3}$. Las dos duraciones desde $p$ hasta $v_i,v_j$ son comparables con $r\ell$ eligiendo $C_0$ suficientemente grande, pues $r\ge C_0\Lambda$. Se conserva el prefijo, se estima la última banda hacia $v_i$ por arriba y hacia $v_j$ por abajo mediante [168, (1)–(2)] con tangente en $\theta_i$. El costo de la pérdida cuadrática es a lo sumo $C_A s_r(\theta_i)\Lambda^{2/3}$ igual que los errores. Esto da la cota requerida. Se fijan de antemano comparabilidades algo más amplias en [168] y se escoge después $C_0$.

Las pendientes de apoyo de dos cajas de la misma altura con $|\theta_i-\theta_j|\le 2H/m$ difieren, por [64, (1)] con exponente de precisión $\nu+2$, a lo sumo en
$$
                   C H/(m\ell^{3/2})+C\ell^{-\nu-3/2}.
$$
Al multiplicar por $H$ se absorbe el segundo término en el error de (1) por la desigualdad del producto. Esto vale también para $a$ y permite aplicar las dos cotas con un mismo apoyo. Así queda probado el caso de una sola punta, por (3) y la inversión.

**Dos puntas.** Fijemos $c>0$ con $V,V'\ge c m\ell$. Si $H\le c m\ell/2$ se cambia una punta a la vez, con pendientes efectivas aún comparables y el cambio de apoyo ya estimado. Si $H>c m\ell/2$ y $m\ge\Lambda$, basta usar [167, (1)] en las dos cajas y el costo de la tangente de [64, (2)]. En efecto $\sqrt\ell\,m^{1/3}\Lambda^{2/3}\le m\sqrt\ell\le C H^2/(m\ell^{3/2})$.

Para $H>c m\ell/2$ y $m<\Lambda$, el argumento del libre en §2 ampliando el número de filas hasta $\lceil\Lambda\rceil$ da
$$
                       |D_m(u,v)-V|\le C_A(\Lambda+\sqrt{V\Lambda})
$$
para la parte superior, y lo mismo con las otras puntas. Para el signo inferior basta la primera fila en los libres. En las visitas se resta además $C_A m^2\Lambda$ por [44, (4a)], costo $o(\sqrt{V\Lambda})$ en este rango. Entonces las dos raíces cuadradas son $O(\sqrt{H\Lambda})$ y $|b_D(\theta)-1||V'-V|\le C H/\sqrt\ell\le C'H^2/(m\ell^{3/2})$. Con esto queda probado (1).

### 4. El cambio de filas

Comenzamos con $\lambda=\theta$. La cota inferior de (2) resulta de concatenar en $v$ y usar [167, (1)] en las $q$ últimas filas. Si $q\ge m$ o $m\le C_1\Lambda$ con $q<m$, el signo superior resulta de [167, (1)] en las dos alturas. Para $q<m$ y $m>C_1\Lambda$, cortamos un óptimo de la banda larga entre las dos bandas en tiempo $v'$ con
$$
              H_0=|v'-v|\le C_A\ell(\Lambda+\Lambda^{1/3}q^{2/3})
$$
por [168, (4)]. Eligiendo $C_1$ suficientemente grande, la primera duración por fila sigue siendo comparable con $\ell$. Usamos (1) para estimar el valor de las $m$ primeras filas hasta $v'$ y [168, (1)] para las últimas $q$ desde allí. Los términos lineales con $b_D(\theta)$ se cancelan. El error cumple
$$
    \sqrt{H_0\Lambda}+\frac{H_0^2}{m\ell^{3/2}}
                  \le C'_A\sqrt\ell\,(\Lambda+\Lambda^{2/3}q^{1/3})
$$
pues $m\ge\max(q,\Lambda)$. Queda demostrado (2) en la pendiente de partida.

Para cambiar $\theta$ por $\lambda$ aplicamos (1) en la banda larga a distancia $q|\lambda-\theta|$, con apoyo en $\theta$. Escribiendo $e=|\lambda/\theta-1|$, el término lineal cambia el centro agregado a $q(g_D(\theta)+b_D(\theta)(\lambda-\theta))$, distinto de $q g_D(\lambda)$ en $O(\sqrt\ell(1+qe^2))$ por [64, (2)] con precisión $\nu+2$. La parte cuadrática del error en (1) es $O(\sqrt\ell\,qe^2)$ y se usa además
$$
      (\Lambda q e)^{1/2}
        =(\Lambda^{2/3}q^{1/3})^{3/4}(qe^2)^{1/4}
        \le\Lambda^{2/3}q^{1/3}+qe^2 .
$$
Esto prueba (2), incluida la otra punta por inversión.

---

<a id="capitulo-170"></a>

## [170] Copias independientes por separación en el número de columnas

Observamos los mismos relojes desde un origen común durante un tiempo físico común. Construimos aproximaciones independientes a separaciones prescritas. Para la altura puntual usamos que la trayectoria parte del origen y admitimos un tubo más estrecho en las primeras filas. Para los campos se requiere controlar a la vez todas las cajas de un compacto.

### 1. Datos de la comparación

Fijemos $0<a<b<1$, $B\ge2$, $B_0,P,A>0$. Sean $n$ un entero grande, $\Lambda=\log(2+n)$,
$$
    n^a\le K\le n^b,\quad K\le k\le 2K,\qquad
    \ell=n/K,\quad \ell_k=n/k,\quad
    w_k=2\ell_k k^{2/3},\quad s_k=\sqrt{\ell_k}\,k^{1/3}.
$$
$K,k$ son enteros. El origen común es $(U,I)\in\mathbb Z^2$ con $|U|,|I|\le n^P$. Las dos observaciones canónicas son
$$
 \begin{split}
      X_k&=\frac{K^{\rm raw}_{(I-1,I+k-1]}(U,U+n)
                             -k g(\ell_k)}{s_k},\\
      Y_k(z)&=\mathcal H_{\ell_k,k}(z)
                     \quad\text{con origen } (U,I).
 \end{split}                                                       \tag{1}
$$
Así $X_k$ utiliza exactamente las $k$ columnas desde $I$ inclusive. En $Y_k$ se usa [58, (1)] con un apoyo fijo en cada pendiente. Como variables reales se les asigna cero en la escala normalizada en caso de invalidez o no finitud. Todo lo que estimamos a continuación se verifica en eventos de finitud simultánea sin usar esa convención. Para el campo escribimos $\|Y\|_B=\sup_{z\in\mathcal D_B}|Y(z)|$, con $\mathcal D_B=[-B,B]^4\cap\{t-s\ge 1/B\}$.

Usaremos también observaciones en los relojes originales a cualquier $T\in[n,n+1]$, origen $(U',I)$ con $|U'-U|\le1$, y pendiente nominal $\ell_k'=T/k$. Se permite

* en $X_k'$ la altura de OSBD en las $k$ columnas desde $I$ en el intervalo nominal de origen $U'$ y duración $T$, centrada en $k g(\ell_k')$ y dividida por $\sqrt{\ell_k'} k^{1/3}$,
* en $Y_k'$ las visitas completas de [58, (1)] o la altura reiniciada de [59, (1)], siempre con los centros, columnas y escalas de la opción elegida a esos nuevos parámetros.

En ambas alturas de OSBD se admiten los perfiles y las perturbaciones temporales de [87, §1] para $B_0$ fijo. En el campo de OSBD se admiten también las unidades con desviaciones relativas $\le B_0(\ell_k')^{-1/2}$ de [87, §1], ajustando el centro según la unidad espacial. Los apoyos admitidos son arbitrarios. La finitud y las comparaciones que siguen valen aun para elecciones de estos datos según los relojes.

### 2. Conclusiones

Para todo entero $S$ con
$$
            C_0\Lambda^{1/3}\le l=S/K^{2/3}\le K^{1/3}
                                                                    \tag{2}
$$
construiremos $X_{k,S},Y_{k,S}$ con las leyes marginales de $X_k,Y_k$ respectivamente. Se toma $C_0$ suficientemente grande según los parámetros fijos. Para cada $n,K,U,I,S_*$ deterministas, en una familia de índices $k$ a distancias mutuas $\ge S_*$, los vectores
$$
                         (X_{k,S}: S\le S_*)
$$
son independientes entre distintos $k$, restringiendo los índices $S$ a (2). Lo mismo vale por separado para los vectores de $Y_{k,S}$. En el campo basta entender la independencia de los sistemas de relojes que lo producen y, en particular, la de cualquier lista numerable de evaluaciones o interpolaciones. No se presupone independencia al seleccionar los índices según el resultado.

Para cada $n$ la construcción conjunta con una única familia de relojes originales verifica, con probabilidad $\ge 1-O_A(n^{-A})$, simultáneamente en todos los parámetros de §§1–2,
$$
 \begin{split}
    |X_k-X_{k,S}|&\le C_A\Lambda/l,\\
    \|Y_k-Y_{k,S}\|_B&\le C_A\Lambda^{7/9}l^{-1/3},
 \end{split}                                                       \tag{3}
$$
y
$$
 \begin{split}
    |X_k'-X_k|&\le C_A\Lambda/s_k,\\
    \|Y_k'-Y_k\|_B&\le C_A(\Lambda K^{-1/3}
                                      +\sqrt\Lambda\,\ell^{-1/4}).
 \end{split}                                                       \tag{4}
$$
En particular se mantiene una ley común de los originales si se realizan las construcciones para todo $n$ a la vez. La primera y segunda línea de (3) usan diferentes zonas del plano de filas y tiempos y no se pide una ley conjunta dada entre esas dos copias.

### 3. Tubos para la altura

En todos los usos de [61], [167]–[169] elegimos los grados suficientemente grandes en el parámetro $\ell$. En efecto $n^{1-b}\le\ell\le n$ y $\log(2+\ell)\asymp\Lambda$. Las ventanas contienen todos los orígenes, tiempos y filas requeridos, con margen. Los índices enteros de todos los sistemas a construir son de cardinal polinómico. Se fija un exponente de fallo suficientemente grande para que baste una unión para todos ellos. En la elección de constantes se puede contar de antemano todo $1\le S\le K$. Las propiedades que pedimos se aplican a cada sistema por su ley marginal.

Para la primera línea de (3) numeramos las filas $I-1+r$, $1\le r\le k$ y escribimos $t$ para el tiempo físico menos $U$. Usaremos el tubo
$$
       |t-r\ell_k|\le M\ell(\Lambda^{1/3}r^{2/3}+\Lambda).
                                                                    \tag{5}
$$
Con una constante $M$ suficientemente grande, (5) contiene las marcas de toda trayectoria óptima de la caja puntual en el evento de [168, (4)]. Se estiman los cortes de prefijo de $r$ y $r-1$ filas y se incluye el extremo inicial.

Pongamos $q=\lceil M_1 K\Lambda/l^3\rceil$ con $M_1$ suficientemente grande según $M$. Por (2) se tiene $M_1\Lambda\le q\le K/2$ haciendo grande $C_0$. En el sistema para $X_{k,S}$ copiamos los relojes originales en la parte de (5) con $r>q$ y fuera usamos otros relojes de Poisson independientes de los originales, privados para cada $k$. Se puede usar el mismo sistema privado en todos los $S$ de cada $k$. Las restricciones se hacen en conjuntos deterministas, preservando la ley. Entre $k,k'$ separados al menos $S_*$ la distancia entre los centros de los tubos en una fila común es
$$
       r|\ell_k-\ell_{k'}|\ge\ell r S_*/(4K).
$$
En las partes copiadas para $S\le S_*$ se tiene $r>M_1 K\Lambda/(S_*/K^{2/3})^3$. Así $\ell r S_*/(4K)> 2M\ell(\Lambda^{1/3}r^{2/3}+\Lambda)$ para $M_1$ grande. Esto prueba la independencia de §2 para los vectores de alturas, por incrementos independientes de Poisson, antes de imponer cualquier evento de acierto.

Fijemos un óptimo de la caja original y su corte tras $q$ filas. Por (5) y la cota de prefijo, la duración hasta ese corte es comparable con $q\ell$ aumentando $M_1$. Se conservan las marcas de las filas posteriores y se sustituye el tramo inicial por un óptimo de las nuevas filas entre las mismas puntas. Por [167, (1)] en ambos sistemas, como los centros a esa duración son idénticos, el costo dividido por $s_k$ es a lo sumo
$$
         C_A\Lambda^{2/3}(q/K)^{1/3}\le C_A'\Lambda/l .
$$
La sustitución inversa vale igual. Se concatenan en el sistema de destino, con marcas distintas en filas distintas, sin condicionar en el corte.

### 4. Tubos para el campo

Numeramos ahora las filas $I+r$. Para $Y_k$ todas las cajas de $\mathcal D_B$ parten y terminan a distancia $O_B(\ell K^{2/3})$ de la recta $t=r\ell_k$, con $m\asymp_B K$ filas y pendientes efectivas comparables con $\ell$. Por [168, (4)] en todos los prefijos óptimos y la interpolación de las dos puntas, el tubo
$$
          |r|\le (2B+2)K,\qquad
          |t-r\ell_k|\le M\ell\Lambda^{1/3} K^{2/3}
$$
contiene las marcas de todos esos óptimos. En esta ocasión conservamos relojes originales sólo en la parte del tubo con
$$
                 |r|>q,\qquad q=\lceil M_1 K\Lambda^{1/3}/l\rceil .
$$
Con sistemas privados como en §3 y las constantes aumentadas, las zonas copiadas de los distintos $k$ con separación al menos $S_*$ y $S\le S_*$ son disjuntas. En efecto la separación de centros es al menos $\ell |r|S_*/(4K)$, mayor que la suma de los dos radios.

La intersección de las filas exceptuadas con cada caja es vacía o se puede ampliar dentro de la caja a una banda de $2q+1$ filas porque $q\le K/(10B)$ al elegir $C_0$. En una cadena óptima los cortes que delimitan esa banda tienen desviaciones temporales respecto de la recta acotadas por $M\ell\Lambda^{1/3}K^{2/3}$, aumentando $M$ desde el principio. Por $l\le K^{1/3}$ se tiene $q\ge M_1 K^{2/3}\Lambda^{1/3}$, así que la duración de la banda es comparable con $q\ell$. Reemplazamos en los dos sentidos como en §3, con costo a lo sumo
$$
         C_A\Lambda^{2/3}(q/K)^{1/3}\le C_A'\Lambda^{7/9}l^{-1/3}.
$$
Se obtiene (3) sin restringir el número de cajas. En el caso de intersección vacía el costo es cero.

### 5. Redondeo de los datos externos

Para $X_k'$ comparamos los pesos crudos por [61, (1)] a costo $C_A\Lambda$. El centro cambia en $O(1)$ por [57, (2)], y el divisor tiene variación relativa $O(1/n)$. Esta última se multiplica por una variable acotada por $C_A\Lambda^{2/3}$ en el evento de [167]. Resulta (4) porque $s_k\le\sqrt n$.

Consideremos $Y_k$ en $z=(x,s;y,t)\in\mathcal D_B$, con $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$, $m=j-i$ y duración $V$. Las primeras y últimas filas son $I+i+1,I+j$. Para comparar con $Y_k'$ si éste representa OSBD, primero añadimos al principio la fila $I+i$ y movemos el tiempo inicial en $-\ell_k$. Se suman $g(\ell_k)$ y un error de módulo $\le C_A\sqrt\ell\,\Lambda$ por [169, (2)] con $q=1$, pues $V/m=\ell_k(1+O_B(K^{-1/3}))$. Para visitas no se agrega fila. Escribamos $m'=m+1$ y $V_*=V+\ell_k$ en el primer caso, $m'=m$ y $V_*=V$ en el segundo.

Las puntas físicas así obtenidas difieren de las nominales de $Y_k'$ en
$$
                   H\le C_{B,B_0}(\ell+\sqrt\ell K^{2/3}).
$$
Aquí se usaron los pisos de $ks,kt$, $|T-n|,|U'-U|\le1$ y la hipótesis sobre la unidad espacial. Aplicamos [169, (1)] con $m'$ filas para ese cambio. Se admite la sustitución final por cualquiera de los pesos de OSBD por [61]. Podemos usar la pendiente $b_{\ell_k}$ en el término lineal, con error adicional $O_B(H/(\sqrt\ell K^{1/3}))$ según [64, (1)] para $V_*/m'$ y $\ell_k$, con exponente de precisión suficientemente grande según $a,b$.

Si $V'$ es la nueva duración nominal, hasta aquí del segundo peso crudo se ha restado
$$
                    m'g(\ell_k)+b_{\ell_k}(V'-m'\ell_k).
$$
El centro pedido usa $d=m'$ en las visitas, $d=k(t-s)$ en OSBD, y la expresión $d g(\ell_k')+b_{\ell_k'}(V'-d\ell_k')$. Cambiar primero $m'$ por $d$ cuesta $O(\sqrt\ell)$ por [57, (2)], porque $|m'-d|\le2$. Cambiar después $\ell_k$ por $\ell_k'$ cuesta $O(1)$ por [57, (2)] y [64, (1)], ya que $|\ell_k'-\ell_k|\le1/k$, $|V'-d\ell_k'|\le C_B w_k$ y $|b_{\ell_k'}-b_{\ell_k}|\le C/(\sqrt\ell\,n)$.

Los errores anteriores divididos por $s_k$ quedan acotados por
$$
       C_A\left(\Lambda K^{-1/3}+
       \frac{\sqrt{\Lambda H}}{\sqrt\ell K^{1/3}}
           +\frac{H^2}{\ell^2 K^{4/3}}
           +\frac{H}{\ell K^{2/3}}\right)
             \le C_A'(\Lambda K^{-1/3}+\sqrt\Lambda\,\ell^{-1/4}).
$$
Por (1)–(2) de [168], $\|Y_k\|_B\le C_A\Lambda^{2/3}$ en el evento elegido, pues el error de pendiente relativa es $O_B(K^{-1/3})$. La variación relativa $O(\ell^{-1/2})$ en el divisor cabe en la última cota. Esto completa (4).

---

<a id="capitulo-171"></a>

## [171] Ley empírica de la altura en una sola realización

El límite puntual en ley se puede recuperar casi seguramente sin repetir el experimento con relojes nuevos. A un mismo tiempo físico promediamos sobre columnas de llegada consecutivas. Se permite escoger la ventana y el origen después de ver los relojes. Combinamos [170] a varias escalas usando que para un mismo índice las copias tienen una ley marginal idéntica.

### 1. Resultado

Tomemos los datos de [170, §1], en particular $n^a\le K\le n^b$, $0<a<b<1$, $T\in[n,n+1]$, $\ell=n/K$, $\Lambda=\log(2+n)$. Para $k\in[K,2K]\cap\mathbb Z$ usaremos las variables
$$
              X_k'=\frac{h_{G_k}(T,k)-k g(T/k)}
                                      {\sqrt T\,k^{-1/6}} ,
$$
desde cualquier origen común de tiempo y fila permitido en [170]. La familia de relojes es única para todos los tiempos y todas las columnas. Se admiten todos los perfiles, las perturbaciones y los redondeos de [170], incluso diferentes según $k$. El apoyo común de los tiempos físicos de las cajas se entiende antes de las perturbaciones.

Sea $I_0\subset[K,2K]\cap\mathbb Z$ un intervalo de $L$ enteros consecutivos. Definimos la medida empírica y el parámetro
$$
         \mu_{I_0}=\frac1L\sum_{k\in I_0}\delta_{X_k'},\qquad
                   Q=\frac{L}{K^{2/3}\Lambda^2}.
$$
Escribimos $\pi$ para la ley de Tracy–Widom GUE, con función de distribución $F_2$, y fijamos $0<\gamma<1/2$. Para $Q\ge1$, simultáneamente en todos esos datos, salvo probabilidad $O_A(n^{-A})$ para cualquier $A>0$, se tiene finitud sin piso y
$$
   \sup_z|\mu_{I_0}((-\infty,z])-F_2(z)|
      \le C_A\left(\ell^{-\gamma}+K^{-2/3}
                                    +\frac{1+\log Q}{\sqrt Q}\right).
                                                                    \tag{1}
$$
Para cada función de prueba fija $f:\mathbb R\to[-1,1]$ con constante de Lipschitz a lo sumo uno, bajo los mismos cuantificadores,
$$
       |\mu_{I_0} f-\pi f|
                    \le C_A(\ell^{-\gamma}+ Q^{-1/2}).             \tag{2}
$$
En (2) el evento puede depender de $f$. El origen debe ser común en cada muestra, pero puede elegirse con los relojes. No se da una velocidad simultánea sobre todas las funciones de Lipschitz.

En particular casi seguramente, para $Q\to\infty$, se tiene convergencia de la ley empírica a $\pi$ en distancia de Kolmogorov, uniforme en los demás parámetros indicados. Es una afirmación sobre todas las elecciones en una misma realización, incluso ventanas y tiempos aleatorios. Basta tomar $A>1$ y aplicar Borel–Cantelli en $n$. Se puede tomar una intersección numerable en $a,b$ racionales y $P,B_0$ enteros para abarcar todo exponente fijo estrictamente entre cero y uno.

### 2. Pruebas con una escala de independencia

Usamos las copias de $X_k$ de [170]. Para $n,K$ admisibles sea
$$
                  S_0=\lceil K^{2/3}\Lambda\rceil,\qquad
               S_j=2^j S_0,\quad Z_{k,j}=X_{k,S_j}
$$
hasta el mayor $j$ con $S_j\le K$. Se cumple [170, (2)] desde $S_0$ para $n$ grande. Así todos los $Z_{k,j}$ son, con probabilidad de fallo de orden arbitrario,
$$
                 |Z_{k,j}-X_k|\le C_A2^{-j}                      \tag{3}
$$
simultáneamente. A igual $k$ tienen la misma ley, y para $k$ en una clase de residuos módulo $S_j$ son independientes entre distintos $k$ los vectores de todas las escalas hasta $j$. Estas dos propiedades de ley se usan sin condicionar en (3).

Para $0<\gamma_1<1/2$, con $\beta=\ell^{-\gamma_1}+K^{-2/3}$, se tiene
$$
     \sup_z|\Pr\{X_k\le z\}-F_2(z)|\le C\beta .                   \tag{4}
$$
En efecto usamos [75, (1)] en las mismas columnas y [170, (4)] con un perfil fijo. El error $C_A\Lambda/s_k=O(\ell^{-\gamma_1})$ en el argumento de $F_2$ se absorbe por [63, (1)] para un punto, que da Lipschitz. Elegimos suficientemente grande el exponente de fallo de [170] para absorber también la convención en invalidez.

Recordamos el cálculo de concentración que usaremos. Para $m$ variables independientes centradas de módulo $\le M$, con segundo momento $\le v$ cada una, salvo probabilidad $2e^{-x}$ el promedio tiene módulo a lo sumo
$$
                     C(\sqrt{vx/m}+Mx/m) .                        \tag{5}
$$
En efecto si $0<t\le1/M$ la esperanza exponencial de cada una a parámetro $t$ es $\le\exp(Ct^2v)$ por Taylor. Se aplica Markov al producto con $t=\min(1/M,\sqrt{x/(mv)})$ y se repite para las opuestas. Los casos degenerados son inmediatos.

Tomemos $J=\lfloor\log_2\sqrt Q\rfloor$. Como $L\le K+1$, para $n$ grande se tiene $S_J\le K$, y hasta $J$ cada clase de residuos módulo $S_j$ dentro de $I_0$ tiene
$$
                    m\ge L/(2 S_j)\ge c\Lambda Q\,2^{-j}
$$
elementos. Usamos $x=C_A'\Lambda$ en (5). Todas las opciones de $n$ fijo en las que se aplicará (5) son de cardinalidad polinómica en $n$, incluidos los orígenes enteros, intervalos, escalas, residuos y los umbrales de la malla de §3. Se elige $C_A'$ según esa unión. El promedio de los distintos residuos ponderado por sus tamaños conserva la cota uniforme obtenida en cada uno.

### 3. Los dos signos de la distribución empírica

Para $j=0$ y $f_z(x)=\mathbf 1_{\{x\le z\}}$ aplicamos (5) a $f_z(Z_{k,0})$ centrada por su media, con $M=v=1$. El error es $O_A(Q^{-1/2})$. Para $1\le j\le J$ se aplica a
$$
                   f_z(Z_{k,j})-f_z(Z_{k,j-1}) .
$$
Su media es cero, $M=1$, y se puede tomar $v=C_A(2^{-j}+\beta)$. En efecto, si difieren los indicadores, fuera de la excepción de (3) debe ser $|X_k-z|\le 2C_A2^{-j}$. Usamos (4), la continuidad Lipschitz de $F_2$ y un exponente de fallo suficientemente grande. Esta estimación es marginal incondicional. Así, para cada umbral ensayado, la suma de los errores de los incrementos de los promedios se acota por
$$
 \begin{split}
     C_A\sum_{j=1}^J
          \left(\sqrt{(2^{-j}+\beta)2^j/Q}+2^j/Q\right)
        &\le C_A'\left(\frac{1+J}{\sqrt Q}
                                  +\sqrt\beta\, Q^{-1/4}\right)\\
        &\le C_A''\left(\frac{1+\log Q}{\sqrt Q}+\beta\right).
 \end{split}                                                       \tag{6}
$$
En particular vale esa última cota para la diferencia entre el promedio de $f_z(Z_{k,J})$ y $F_2(z)$, por telescopía y (4).

Usamos como umbrales deterministas puntos de cuantiles $i/n$, $1\le i<n$, de $F_2$. Por continuidad se escogen con valor exacto de la función de distribución. Por monotonía, añadiendo los extremos infinitos, la cota vale para todo $z$ a costo adicional $1/n$. En el evento de [170, (4)] y (3) se tiene $|X'_k-Z_{k,J}|\le C_A(\ell^{-\gamma_1}+Q^{-1/2})$ simultáneamente. El promedio de $f_z(X_k')$ queda entre las dos versiones del promedio para $Z_{k,J}$ desplazando el umbral en ambos sentidos por este monto. El costo en $F_2$ es del mismo orden. Tomando $\gamma_1=\gamma$ resulta (1). La probabilidad estimada en la extensión por relojes auxiliares vale también para los originales, ya que la conclusión sólo los involucra. Se puede tomar como evento de los originales aquel en que las condiciones uniformes de [170, (4)] y finitud se cumplen y en que los promedios canónicos de $X_k$ tienen la cota deducida del mismo encaje. Es medible en la completación, usando sólo cuantiles para estos últimos.

### 4. Pruebas de Lipschitz

En (4) elegimos $\gamma<\gamma_1<1/2$. Por [167, (1)] y la cola puntual de [87, (5) y §6], la masa de ambas leyes fuera de $[-C_A\Lambda^{2/3},C_A\Lambda^{2/3}]$ es $O_A(n^{-A})$ para la constante apropiada. Integrando (4) contra la derivada de $f$ en ese intervalo y acotando las colas se deduce
$$
     |\mathbb E f(X_k)-\pi f|\le C\Lambda^{2/3}\beta+C_A n^{-A}
                              \le C'(\ell^{-\gamma}+ Q^{-1/2}) .
$$
Aquí se toma $A$ grande, se usa $\ell\ge n^{1-b}$ y $Q\le 2K^{1/3}/\Lambda^2$.

Se repite el cálculo con las mismas escalas. Para $j\ge1$ truncamos la diferencia $f(Z_{k,j})-f(Z_{k,j-1})$ al intervalo $[-3C_A2^{-j},3C_A2^{-j}]$, por proyección al punto más próximo. Por (3) las variables truncadas coinciden simultáneamente con las originales salvo probabilidad de orden arbitrario. Sus medias son $O_{A'}(n^{-A'})$ para un exponente suficientemente grande prefijado, pues las diferencias originales tienen media cero y módulo a lo sumo dos. La truncación se hace sobre cada diferencia, preservando la independencia por residuos en la ley no condicionada. Después de centrar podemos usar $M=C'_A2^{-j}$ y $v=M^2$ en (5). El costo de todas las escalas más el de la escala inicial es a lo sumo
$$
       C_A\sum_{j=0}^J 2^{-j}\big(\sqrt{2^j/Q}+2^j/Q\big)
                                  \le C_A' Q^{-1/2}.
$$
Las medias de la truncación tienen suma despreciable. Por la propiedad de Lipschitz se vuelve de $Z_{k,J}$ a $X_k'$ con el mismo costo que en §3. Ello prueba (2).

---

<a id="capitulo-172"></a>

## [172] Ley empírica del campo reiniciado

Establecemos para la ley del directed landscape una versión en una sola realización de los relojes. La prueba incluye la uniformidad en las puntas y en los perfiles. Distinguimos una estimación cuantitativa para una prueba fija de la convergencia débil de las medidas empíricas como tales.

### 1. Enunciado

Conservamos los parámetros de [170, §1] y la muestra de [171, §1], con intervalo $I_0$ de $L$ índices. Escribimos
$$
                   Q_f=\frac{L}{K^{2/3}\Lambda^{10/3}},
                \qquad \Lambda=\log(2+n),\qquad
                   U_*=\{(x,s;y,t):s<t\}.
$$
Para el campo $Y_k'$ de [170] sea $\widehat Y_k'$ su interpolación multilineal en la malla $k^{-1}\mathbb Z^4$, asignando a los vértices inválidos o no finitos el valor cero en la escala normalizada. Se interpola en todo el espacio y se restringe a $U_*$. Para $Y_k$ y $Y_{k,S}$ se usa la misma convención. Las medidas
$$
                 \mu^f_{I_0}=\frac1L\sum_{k\in I_0}
                                      \delta_{\widehat Y_k'}
$$
viven en $C(U_*)$ con la topología uniforme en compactos. Sea $\mathcal L$ un directed landscape con la convención de [87].

Para cada $B\ge2$ fijo y función fija $F:C(\mathcal D_B)\to[-1,1]$ con constante de Lipschitz a lo sumo uno en norma uniforme, existe $\zeta>0$ según $a,b$ tal que para $Q_f\ge1$, salvo probabilidad $O_A(n^{-A})$,
$$
         |\mu^f_{I_0} F-\mathbb E F(\mathcal L)|
                     \le C_A\big(n^{-\zeta}+Q_f^{-1/3}\big).
                                                                    \tag{1}
$$
Se entiende la restricción a $\mathcal D_B$ en ambos términos. La cota es simultánea para todas las muestras de ese $n$ con los parámetros fijos indicados en [170, §1], tanto con $Y_k'$ de visitas como con el de OSBD. Se permite elegir el origen común, $T$, los intervalos, el tipo de campo y los perfiles según los relojes. El tipo y los perfiles pueden depender también de $k$, y los perfiles y las perturbaciones de las puntas. Todo es finito en el compacto sin piso en el acierto. En el mismo sentido se cumple
$$
          \max_{k\in I_0}\|Y_k'-\widehat Y_k'\|_B
            \le C_A\big(\Lambda K^{-1/3}
                                  +\sqrt\Lambda\,\ell^{-1/4}\big).
                                                                    \tag{2}
$$

Casi seguramente para $Q_f\to\infty$, uniformemente en esos datos,
$$
             \mu^f_{I_0}\ \Longrightarrow\ \operatorname{Ley}(\mathcal L)
                             \quad\text{en }C(U_*).                \tag{3}
$$
Se pueden usar en (3) mallas de paso tendiente a cero y unidades de OSBD sólo equivalentes a las nominales, con equivalencias uniformes en los índices de la muestra y los centros ajustados. Vale asimismo la convergencia conjunta de las medidas empíricas de cualquier número finito de opciones emparejadas para cada $k$ en la misma muestra, con el mismo $n$, origen e índices al vector de copias idénticas de $\mathcal L$.

### 2. Control del campo sin interpolar

Para $z,z'\in\mathcal D_{2B}$ denotemos por $\rho$ la distancia máxima entre coordenadas temporales y por $\xi$ la análoga espacial. Para el campo canónico de [170, (1)] afirmamos que con las mismas convenciones de probabilidad de (2) se tiene
$$
           |Y_k(z)-Y_k(z')|\le C_A\left(
                  \Lambda K^{-1/3}+\Lambda^{2/3}\rho^{1/3}
                                      +\sqrt{\Lambda\xi}\right). \tag{4}
$$
Si $\rho\ge1/(8B)$ basta la cota $C_A\Lambda^{2/3}$ para el supremo de $|Y_k|$ de [170, §5]. En otro caso cambiamos primero una coordenada temporal y luego la otra, de modo que las separaciones temporales se mantienen por encima de $1/(4B)$. Este cambio equivale a añadir o retirar una banda de $q\le1+k\rho$ filas con duración $q\ell_k$ y cambio de centro $qg(\ell_k)$ en módulo. Los casos $q=0$ no cuestan nada. Todas las pendientes efectivas involucradas son $\ell_k(1+O_B(k^{-1/3}))$. Por [169, (2)] el error en unidades del campo es a lo sumo
$$
       C_A\left(\Lambda k^{-1/3}+\Lambda^{2/3}(q/k)^{1/3}+q/k\right)
$$
por cambio.

Para el cambio espacial se aplica [169, (1)] con $H=w_k\xi$. La diferencia entre el apoyo efectivo y el del centro del campo cuesta $O_B(\xi)$ en unidades normalizadas, por [64, (1)] como en [170, §5]. Los otros errores dan $C_A(\Lambda/s_k+\sqrt{\Lambda\xi}+\xi^2)$. Los dos términos en $\xi,\xi^2$ se absorben al estar $\xi$ acotado. Esto demuestra (4) por unión polinómica sobre $k$ y los demás parámetros enteros.

Los vértices que intervienen en la interpolación sobre $\mathcal D_B$ están en $\mathcal D_{2B}$ para $n$ grande, y sus distancias al punto no superan $1/k$ en cada coordenada. Por (4) y convexidad el error del campo canónico es $O_A(\Lambda K^{-1/3})$. Por [170, (4)] sobre el compacto ampliado, aplicado al punto y a los vértices, se concluye (2).

### 3. Estimación de los promedios

Por [87, (1)] con $\nu$ suficientemente grande según $a,b$,
$$
        |\mathbb E F(\widehat Y_k)-\mathbb E F(\mathcal L)|
                                     \le C n^{-\zeta_0}             \tag{5}
$$
para cierto $\zeta_0>0$ y $n$ grande. En efecto se acopla el campo con el paisaje y se usa el error uniforme de [87] sobre $\mathcal D_B$ más el error de interpolación de §2, con el costo dos en las excepciones. El evento de §2 usa sólo la ley de los relojes.

En la construcción de [170] con $2B$ en lugar de $B$ sean ahora
$$
    S_0=\lceil K^{2/3}\Lambda^{7/3}\rceil,\qquad
    S_j=2^j S_0,\qquad 0\le j\le J=\lfloor\log_2 Q_f\rfloor .
$$
Para $n$ grande se cumple (2) de esa nota, pues $S_J\le2L/\Lambda\le K$. Sea $Z_{k,j}=F(\widehat Y_{k,S_j})$. Por (3) de la misma nota y convexidad en la interpolación,
$$
                |Z_{k,j}-F(\widehat Y_k)|\le C_A2^{-j/3}            \tag{6}
$$
conjuntamente con fallo de orden arbitrario. En la ley sin condicionar cada $Z_{k,j}$ tiene la media de $F(\widehat Y_k)$.

Aplicamos el cálculo de [171, §4]. En cada clase de residuos módulo $S_j$ hay al menos $c\Lambda Q_f/2^j$ términos, independientes entre índices distintos para los vectores de escalas hasta $j$. A escala cero se centran las variables acotadas por uno. En las siguientes escalas se truncan las diferencias $Z_{k,j}-Z_{k,j-1}$ a módulo $3C_A2^{-j/3}$, antes de restar sus medias. El truncamiento no las altera en (6), y cambia cada esperanza en una cantidad de orden arbitrario por ser las variables originales acotadas y la excepción del orden elegido. Aplicamos [171, (5)] con $x=C_A'\Lambda$ y $M=C_A''2^{-j/3}$, $v=M^2$ como en esa nota. El costo total para el promedio hasta la última escala, incluyendo la inicial, es a lo sumo
$$
         C_A\sum_{j=0}^J 2^{-j/3}
                    \left(\sqrt{2^j/Q_f}+2^j/Q_f\right)
                                \le C_A' Q_f^{-1/3}.
$$
Se ha hecho la unión polinómica en todos los parámetros enteros y clases, con exponente suficientemente grande para absorber también los cambios de esperanza. La diferencia de la última escala con $F(\widehat Y_k)$ se acota por (6) y la de éste con $F(\widehat Y_k')$ por [170, (4)]. Con (5) queda (1), tomando por ejemplo $\zeta<\min(\zeta_0,a/3,(1-b)/4)$. Al proyectar a los relojes originales se pueden conservar los eventos de (2), [170, (4)] y las estimaciones de promedios de $F(\widehat Y_k)$, todas en esos relojes.

### 4. Medidas empíricas como objetos aleatorios

El espacio $C(U_*)$ es polaco para la métrica dada por la suma en enteros $B\ge2$ de $2^{-B}\min(1,\|\cdot\|_B)$ en las diferencias. Se identifica con el cerrado de familias de restricciones compatibles en el producto de los $C(\mathcal D_B)$, pues los interiores de esos compactos agotan $U_*$. Hay por tanto una base numerable de abiertos dada por bolas de cada restricción, con centros en un conjunto denso numerable de su espacio y radios racionales. Para una bola $V$ de centro $h$ y radio $r$ en la restricción $B$, usamos las funciones de $g\in C(U_*)$
$$
               f_{V,j}(g)=\min(1,j(r-\|g-h\|_B)_+),\qquad j\ge1.
$$
Toda máxima finita de estas funciones es de Lipschitz sobre el compacto mayor involucrado y se le aplica (1) previa división por una constante. Hacemos la intersección numerable de los sucesos casi seguros de convergencia por Borel–Cantelli. Para cualquier abierto se aproxima su indicador por abajo por máximos finitos crecientes de las funciones de bolas contenidas en él. El límite inferior para su masa empírica en toda sucesión $Q_f\to\infty$ domina la correspondiente probabilidad límite por convergencia monótona. Por el criterio de los abiertos para la convergencia débil se obtiene (3), simultáneamente en todas las elecciones. La uniformidad puede leerse en cualquier distancia que metriza la convergencia débil, por contradicción mediante una sucesión. Con selecciones medibles, las medidas empíricas son aleatorias por la medibilidad de los vértices y de la interpolación.

Para extender el resultado tomemos una realización del evento simultáneo y cualquier sucesión admisible. Los campos canónicos interpolados forman medidas empíricas convergentes en $C(U_*)$ y por tanto una familia tensa. Para cada $\epsilon>0$ un mismo compacto de funciones contiene una proporción al menos $1-\epsilon$ de esos campos en cada muestra de la sucesión. Sus restricciones a $\mathcal D_{2B}$ son equicontinuas y uniformemente acotadas para cada $B$.

En [59, (1)] con unidades equivalentes, se evalúa el campo de unidades nominales en $x,y$ multiplicados por la razón de las unidades espaciales, y se multiplica la altura centrada por la razón inversa de las unidades verticales. Es el cambio exacto, incluidas las perturbaciones de las puntas y el centro. En el compacto ampliado el campo crudo nominal está uniformemente próximo al canónico interpolado por (2) y [170, (4)], para toda selección de perfiles. Cambiar las posiciones por $o(1)$ y los valores por un factor $1+o(1)$ cuesta entonces $o(1)$ en $\mathcal D_B$ para los índices en el compacto de funciones. Lo mismo vale al interpolar en cualquier malla de paso $o(1)$ por la equicontinuidad en los vértices vecinos. Para las visitas sólo se necesita este último argumento. Los índices restantes tienen proporción $\le\epsilon$. Truncando primero la suma que define la métrica y haciendo luego $\epsilon\downarrow0$, el promedio de la distancia al campo canónico interpolado tiende a cero. El mismo razonamiento vale para la distancia en un producto finito al vector diagonal de dicho campo. Esto da las extensiones de (3) mediante pruebas acotadas de Lipschitz.

---

<a id="capitulo-173"></a>

## [173] Ventana crítica para las medidas empíricas

Para datos geométricos deterministas podemos identificar el umbral exacto de convergencia en probabilidad. En la escala crítica aparece una medida aleatoria dada por un solo paisaje. La identificación se hace también para campos completos.

### 1. Enunciado y ley puntual de referencia

En [171, §1] y [172, §1] tomemos $T$, el origen y el intervalo de índices $I_0=\{j,\ldots,j+L-1\}$ deterministas. Aquí no se exige $Q\ge1$ ni $Q_f\ge1$. Sea
$$
                           D=L/j^{2/3}.
$$
Los perfiles y las perturbaciones pueden seguir siendo funciones medibles de los relojes. Tomemos la medida empírica **conjunta** en $\mathbb R\times C(U_*)$
$$
              \Pi=\frac1L\sum_{k\in I_0}
                              \delta_{(X_k',\widehat Y_k')}.
$$
En caso de no finitud usamos la convención de [170, §1]. Esto es irrelevante en el límite. Se usa convergencia débil de medidas de probabilidad, y los siguientes límites para esas medidas aleatorias:

* Si $D\to\infty$, $\Pi$ converge en probabilidad a la ley de $(\mathcal L(0,0;0,1),\mathcal L)$.
* Si $D\to d<\infty$, $\Pi$ converge en distribución a la medida aleatoria
$$
     \int_0^1
       \delta_{(\mathcal L(0,0;v,1)+v^2,\ 
                    \mathcal U_{1,0,0,v}\mathcal L)}\,du ,
                          \qquad v=-d\,u/2,                          \tag{1}
$$
con la notación de [166, (1)]. Aquí $v$ es el producto de $-d/2$ y la variable de integración $u$.

En particular, para la marginal puntual sola y para la de campos sola, la convergencia en probabilidad a la ley determinista correspondiente tiene lugar si y sólo si $D\to\infty$. La primera convergencia vale en distancia de Kolmogorov. Usamos la malla y unidades de [172, §1], con la misma extensión cualitativa a mallas decrecientes y unidades equivalentes uniformes de esa nota.

Recordamos aquí un hecho que permitirá distinguir los límites y estimar una cola en la próxima aplicación. Con ciertas constantes $c,C>0$,
$$
                      1-F_2(y)\ge c\exp(-C y^{3/2})
                                      \qquad(y\ge1).              \tag{2}
$$
En efecto, por [65, (2)] la distribución es el determinante de $I-A\diamond_y A$ con $A=\operatorname{Ai}$. Esta función no trivial satisface $A''(x)=xA(x)$ y decae en el semieje positivo por [65, (3)]. No se anula allí, pues en un cero una derivada no nula obligaría a alejarse de cero por convexidad o concavidad y si ambas se anulan hay unicidad de la solución nula. Cambiando el signo si hace falta, tomamos $A>0$. Para $x\ge1$, $u(x)=\exp(-x^{3/2})$ cumple $u''\ge xu$, así que $A(x)\ge A(1)u(x)/u(1)$ por el principio del mínimo. La diferencia es cero en $1$ y tiende a cero en infinito, y en un mínimo negativo su segunda derivada sería estrictamente negativa.

El operador es el cuadrado del simétrico de Hilbert–Schmidt con núcleo $A(y+x+z)$ en $x,z\ge0$, por lo que tiene traza $\int_0^\infty t A(y+t)^2\,dt$. Ésta tiende a cero por la cota superior de [65], pero es al menos $c\exp(-C y^{3/2})$ integrando en $[1,2]$. Para $y$ grande los autovalores están en $[0,1)$ y el determinante es a lo sumo la exponencial de menos la traza. Se deduce (2) para $y$ grande y por monotonía en todo el rango ajustando $c$.

### 2. Identificación en ventanas acotadas

Para todo $k$ se puede leer $X_k'$ en el campo de OSBD con origen común, unidades nominales $w_k(T)=2(T/k)k^{2/3}$ y $s_k(T)=\sqrt{T/k}\,k^{1/3}$, en
$$
                z_k=(0,0;1/(2k^{2/3}),1-1/k).
$$
A la evaluación del campo se le resta $c_{T/k}/s_k(T)=O(k^{-1/3})$ por [165, §4] y [57, (2)]. El cálculo usa las perturbaciones y el perfil que correspondan en la altura, aunque sean distintos de los usados en $\widehat Y_k'$.

Si $D$ está acotado, en [166, (5)] tomamos $j$ como observación principal a tiempo $T$. Los parámetros relativos de $k$ son
$$
     r=k/j=1+o(1),\qquad d_{jk}=e_{jk}=0,\qquad
                           v_k=(j-k)/(2j^{2/3}).
$$
La primera aproximación es uniforme y los $v_k$ permanecen acotados. Podemos acoplar con un mismo paisaje a lo largo de la sucesión, con el significado de [165, §4]. Por [166, (5)] y continuidad uniforme en compactos ampliados, el error de aproximar cada par por
$$
        \big(\mathcal L(0,0;v_k,1)+v_k^2,\
                           \mathcal U_{1,0,0,v_k}\mathcal L\big)
$$
tiende a cero en probabilidad uniformemente en $k$ en la métrica producto, con la del campo de [172, §4]. En efecto, en cada compacto fijo se aplican las fórmulas de [166, (1)] a los vértices vecinos, a las cajas puntuales y a las que se obtienen por el cambio de unidades de [165, §4]. Sus imágenes están en un compacto común y las transformaciones dependen continuamente de los parámetros. Se trunca luego la suma de la métrica. La afirmación en ley no exige compatibilidad de estos acoplamientos entre índices $n$ con la realización original común.

Si $d>0$ entonces $L\to\infty$ y se obtiene (1) por las sumas de Riemann para la función continua del parámetro $v$. Para $d=0$ todos los $v_k$ tienden uniformemente a cero, aunque $L$ sea acotado. En ambos casos se puede usar la métrica acotada de Lipschitz de medidas, pues para dos promedios con el mismo número de puntos basta acotar las distancias de los puntos emparejados. Para la integral se aplica lo mismo emparejando cada sumando con su propio subintervalo de integración.

Casi seguramente la proyección real de (1) tiene soporte compacto por continuidad. En cambio $\pi$ tiene soporte no acotado por (2). Lo mismo distingue la ley aleatoria de campos de la ley del paisaje, evaluando en $(0,0;0,1)$. Las medidas límite son genuinamente aleatorias porque su esperanza es la correspondiente ley determinista, por [166, §4] en cada $v$ e integración, y no coinciden con ella casi seguramente.

### 3. Ventanas de longitud relativa divergente

Sea $f$ una prueba continua acotada del par y $c_f$ su esperanza en el límite determinista de §1. Para $k,k'\in I_0$ con $|k-k'|/j^{2/3}\to\infty$, los dos pares convergen en ley a copias independientes de ese límite por [165, §4], [166, §5] y la identificación en $z_k$ de §2. La observación de altura y la de campo en cada $k$ se leen en un mismo paisaje. Esto también vale con las selecciones permitidas según los relojes, por la simultaneidad de los acoplamientos. Por tanto la esperanza del producto de las dos pruebas menos $c_f$ en cada factor tiende a cero.

En particular la convergencia a cero es uniforme para $|k-k'|\ge\sqrt D\,j^{2/3}$ cuando $D\to\infty$, pues cualquier sucesión infractora se podría tomar como el par anterior. Las demás parejas son de proporción $O(D^{-1/2}+L^{-1})$. Se obtiene $\mathbb E|\Pi f-c_f|^2\to0$. Como en [172, §4] se usa una colección numerable de pruebas que determina convergencia débil, ahora en el espacio producto. De toda subsucesión se extrae diagonalmente otra con convergencia casi segura para todas ellas por la convergencia en probabilidad, y por tanto con convergencia débil casi segura de las medidas a la misma ley. Esto equivale a la convergencia en probabilidad anunciada. Para la proyección puntual la continuidad de $F_2$ da la distancia de Kolmogorov, por una malla finita de cuantiles como en [171, §3].

Si $D$ no tiende a infinito hay una subsucesión convergente a un $d$ finito. Por §2 no hay convergencia en probabilidad a la ley determinista en esa subsucesión, ni para la altura ni para el campo.

---

<a id="capitulo-174"></a>

## [174] Una franja inicial que sesga a la vez todas las alturas

Una desviación positiva en una banda inicial puede elevar un promedio sobre muchas columnas. Demostramos una cota inferior de su probabilidad. La optimización de la longitud de la banda tiene en cuenta las diferencias de centros entre todas las direcciones de la muestra.

### 1. Resultado

Fijemos $0<a<b<1$, $n\le T\le n+1$ y $n^a\le j\le 2n^b$. Tomemos desde un mismo origen determinista las $k$ columnas iniciales, $j\le k<j+L$, en los mismos relojes, con $1\le L\le j$ y
$$
                       D=L/j^{2/3}.
$$
Escribamos $X_k$ para la altura normalizada de visitas completas de [170, (1)] tomando el tiempo $T$ en vez de $n$. En esta nota en inviabilidad se conserva $-\infty$. Ponemos $f(x)=\tanh x$ con $f(-\infty)=-1$ y $\pi$ la ley de Tracy–Widom GUE.

Hay constantes $c,C,\epsilon_0>0$ según $a,b$ tales que para $0<\epsilon<\epsilon_0$ fijo, si
$$
                      \epsilon(1+D)\le c\log n ,
$$
para todo $n$ suficientemente grande según $\epsilon$ se tiene
$$
      \Pr\left\{\frac1L\sum_{k=j}^{j+L-1} f(X_k)
                              \ge\pi f+c\epsilon\right\}
                       \ge c\epsilon\exp[-C\epsilon(1+D)] .        \tag{1}
$$
Se pueden reducir $c$ y aumentar $C$ en las distintas apariciones para usar una sola pareja. Se trata de una probabilidad para cada muestra determinista. La afirmación se extiende, ajustando constantes, a las alturas reiniciadas con los perfiles y perturbaciones de [170], aun exigiéndola simultáneamente para todos ellos.

### 2. La banda común y el costo de cambiar de dirección

Por traslación tomamos tiempo inicial cero, $\lambda=T/j$, $\theta_k=T/k$ y
$$
                  m=\left\lfloor\frac{\epsilon j}{(1+D)^2}
                                                        \right\rfloor.
$$
Para $n$ grande es $\ge\epsilon j/(2(1+D)^2)$ por las hipótesis. Pedimos $\epsilon_0<1/4$. En las $m$ primeras filas usamos el intervalo de tiempo $[0,m\lambda]$. Sean $W$ su valor de visitas menos $m g(\lambda)$ dividido por $s_m(\lambda)=\sqrt\lambda\,m^{1/3}$ y $Z_k$ el análogo en las siguientes $k-m$ filas, en $[m\lambda,T]$ con su propia pendiente $\mu_k=(T-m\lambda)/(k-m)$. Son cajas deterministas y $W$ es independiente del vector de todos los $Z_k$.

Pongamos
$$
   H_k=k g(\theta_k)-m g(\lambda)-(k-m)g(\mu_k).
$$
Se cumple para alguna constante $C_1$ independiente de $\epsilon$,
$$
                 0\le H_k\le C_1\epsilon s_k(\theta_k).           \tag{2}
$$
En efecto, $\theta_k$ es la media ponderada de las dos pendientes, y
$$
          \lambda/\theta_k-1=(k-j)/j\le D j^{-1/3},\qquad
         \mu_k-\theta_k=-\frac m{k-m}(\lambda-\theta_k).
$$
Usamos concavidad y [64, (2)] en $\theta_k$ hacia ambas pendientes con $H$ de esa fórmula suficientemente grande según $a,b$. Los términos lineales se cancelan y el lado superior en crudo es a lo sumo
$$
           C\sqrt{\theta_k}\left(
             (m+m^2/(k-m))D^2 j^{-2/3}+k\theta_k^{-2H}\right).
$$
Al dividir por $s_k(\theta_k)$ se obtiene (2), absorbiendo un $o(1)$ uniforme para $n$ grande según $\epsilon$.

Por concatenación y (2),
$$
     X_k\ge
       \frac{s_m(\lambda)}{s_k(\theta_k)}W
                    -C_1\epsilon+r_k Z_k,\qquad
           r_k=\frac{\sqrt{1-m/j}}{(1-m/k)^{1/6}}.
$$
Interpretamos la cota como trivial si una pieza es inviable. Se tiene $1-\epsilon\le r_k\le1$ y
$$
      \frac{s_m(\lambda)}{s_k(\theta_k)}
         =(k/j)^{1/6}(m/j)^{1/3}
            \ge 2^{-1/3}\epsilon^{1/3}(1+D)^{-2/3}.
$$
Por tanto, fijada una constante $M>0$, si
$$
                 W\ge 2^{1/3}(M+C_1)
                             \epsilon^{2/3}(1+D)^{2/3},           \tag{3}
$$
entonces simultáneamente $X_k\ge M\epsilon+r_k Z_k$.

### 3. Probabilidades

Escribamos $Z\sim\pi$. Para $M\epsilon\le1$ hay un $c_0>0$ independiente de $M,\epsilon$ tal que
$$
 \begin{split}
        \mathbb E f(M\epsilon+r_k Z)
           &\ge\mathbb E f(M\epsilon+Z)-\epsilon\mathbb E |Z|\\
           &\ge\pi f+(c_0 M-\mathbb E |Z|)\epsilon .
 \end{split}                                                       \tag{4}
$$
En efecto $c_0$ se puede tomar como la esperanza del mínimo de $f'(Z+u)$ en $0\le u\le1$. Es estrictamente positiva y $\mathbb E|Z|<\infty$ por [87, §6]. Fijamos $M$ para que $c_0 M-\mathbb E|Z|\ge4$ y reducimos $\epsilon_0$ para garantizar $M\epsilon_0\le1$.

Las leyes de $Z_k$ y $W$ distan de $\pi$ en Kolmogorov a lo sumo $C_\epsilon n^{-\delta}$ con $\delta>0$ según $a,b$. En efecto las alturas son al menos $n^{a/2}$ para $n$ grande y las pendientes al menos $n^{(1-b)/2}$. Basta [75, (1)] y [61, (1)] con [63, (1)] puntual, como en [171, (4)] para cada caja, permitiendo la inviabilidad con su valor crudo. Por integración de la prueba creciente de variación dos, (4) implica $\mathbb E f(M\epsilon+r_k Z_k)\ge\pi f+3\epsilon$ uniformemente para $n$ grande. La media de esas pruebas sobre $k$ es a lo sumo uno y al menos $-1$. En consecuencia supera $\pi f+\epsilon$ con probabilidad al menos $\epsilon$. Esto no requiere independencia entre sufijos.

Por [173, (2)] y por monotonía cuando el nivel es menor que uno, la probabilidad de (3) es al menos
$$
       c'\exp(-C'\epsilon(1+D))-C_\epsilon n^{-\delta}.
$$
Tomamos la constante de la hipótesis en §1 menor que $\delta/(2C')$ para conservar al menos la mitad del primer término. Por independencia del prefijo con todos los sufijos y monotonía de $f$ obtenemos (1).

Para la versión de OSBD, por [61, (1)] la variación en todas las alturas crudas a la vez es $O_A(\log n)$ salvo excepción de orden arbitrario, respecto de las visitas con las puntas nominales. Se usa aquí una ventana trasladada al origen elegido y la viabilidad simultánea. Tras normalizar el error es $o(1)$, y como $f$ es de Lipschitz se absorbe en la mitad del margen de (1). La excepción se resta de la probabilidad sin alterar el orden de la cota inferior.

---

<a id="capitulo-175"></a>

## [175] Una barrera logarítmica para la convergencia casi segura

Pasamos de la desviación de una muestra de [174] a un enunciado casi seguro sobre una familia de relojes. Se mantiene fijo el origen. Usamos ventanas disjuntas dentro de un horizonte, y también una ventana determinista por horizonte a lo largo de todos los tiempos enteros.

### 1. Dos consecuencias

Empleamos una única realización de los procesos de Poisson independientes de tasa uno, siempre desde el origen $(0,0)$. Para un tiempo entero $n$, $k$ columnas desde la columna cero inclusive y $\ell_k=n/k$, sean
$$
           X_{n,k}'=\frac{h_{G_k}(n,k)-k g(\ell_k)}
                                      {\sqrt{\ell_k}\,k^{1/3}},
                \qquad E_{n,k}'=\widehat Y_k'(0,0;0,1)
$$
con $Y_k'$ el campo reiniciado de OSBD de [172, §1] en esas escalas, mismo origen. Los perfiles y perturbaciones pueden elegirse por separado como en [170, §1] con $B_0$ fijo y se incluyen las unidades de esa nota. Sea $f=\tanh$ y $\pi$ la ley de Tracy–Widom GUE. Fijemos $C_0>0$.

**Ventanas elegidas en un tiempo.** Para $0<a<b<1$ fijos hay $\eta>0$ tal que, casi seguramente para todo $n$ grande, para todos los enteros
$$
          n^a\le K\le n^b,\qquad
            1\le L\le C_0 K^{2/3}\log(2+n),
$$
existe un entero $j$ con $[j,j+L-1]\subset[K,2K]$ para el cual
$$
    \frac1L\sum_{k=j}^{j+L-1} f(V_{n,k})\ge \pi f+\eta
                       \qquad(V=X',\ E').                        \tag{1}
$$
El acierto en ese intervalo es simultáneo para ambas opciones y para todos los perfiles y perturbaciones admitidos.

**Una ventana prefijada por tiempo.** Para $0<\alpha<1$ fijo tomemos $j_n=\lfloor n^\alpha\rfloor$ y una sucesión determinista de longitudes enteras
$$
                   1\le L_n\le C_0 j_n^{2/3}\log(2+n).
$$
Hay $\eta>0$ tal que, casi seguramente para todo $N$ grande, existe $n\in[N,2N]$ entero para el cual se cumple (1) con $j=j_n,L=L_n$ y la misma simultaneidad. El evento de probabilidad uno puede depender de la sucesión de longitudes. En particular ni siquiera la convergencia débil casi segura a las leyes deterministas de [171] y [172] vale en general con longitudes de ese orden. Cuando además $L_n/j_n^{2/3}\to\infty$, por [173] sí vale la convergencia en probabilidad para esas muestras prefijadas.

### 2. Muchas muestras en direcciones separadas

Fijemos $0<a<b<1$, $K\in[N^a,N^b]$, $\ell=N/K$, $\Lambda=\log(2+N)$. Consideremos $p$ muestras deterministas con
$$
             n_i\in[N,2N],\qquad K\le j_i\le 3K,\qquad
             1\le L_i\le C_2 K^{2/3}\Lambda,\qquad
                  N^\delta\le p\le N^2
$$
para $\delta>0$ fijo. Los tiempos, inicios y longitudes son enteros. Supongamos que para $i\ne i'$ se cumple
$$
       |n_i/j_i-n_{i'}/j_{i'}|\ge c_0\ell K^{-1/3}\Lambda^2        \tag{2}
$$
con $c_0>0$ fijo. Afirmamos que para alguna $\eta>0$ según los parámetros fijos se tiene (1) en al menos una muestra con fallo $O_A(N^{-A})$ para todo $A$.

En cada muestra las direcciones $n_i/k$, $j_i\le k<j_i+L_i$, distan a lo sumo $C\ell K^{-1/3}\Lambda$ de $n_i/j_i$. Por tanto entre muestras se conserva (2) con $c_0/2$ en lugar de $c_0$. Sean $X_{n_i,k}$ las variables canónicas de visitas completas de [170, (1)] con esas duraciones y desde la columna cero. Construiremos una copia de la **muestra entera** de cada $i$, con las mismas dependencias internas de los $X_{n_i,k}$ en todos sus índices.

Usamos la construcción de [170, §3] con las siguientes modificaciones. El sistema para la muestra $i$ conserva los relojes originales en la unión, para todos sus $k$, de las regiones
$$
 \begin{split}
        &q< r\le k,\qquad
          |t-r n_i/k|\le M\ell(\Lambda^{1/3} r^{2/3}+\Lambda),\\
        &q=\lceil M_1 K/\Lambda^5\rceil ,
 \end{split}                                                       \tag{3}
$$
donde $r=1$ es la columna cero y $t$ es tiempo físico. Fuera de la unión se usan relojes nuevos comunes a la muestra y privados para ella. Por (2) esas uniones son disjuntas para $M_1$ grande según $M,c_0$, pues para $r>q$,
$$
        (c_0/2)r K^{-1/3}\Lambda^2
                       >2M(\Lambda^{1/3}r^{2/3}+\Lambda).
$$
Por tanto las copias son independientes entre muestras.

Para un $A$ dado se fija primero $M$ suficientemente grande por [168, (4)], en los sistemas original y copiados. Con fallo $O_A(N^{-A})$ las cadenas óptimas están en los tubos indicados sin la restricción $r>q$, y el tiempo hasta el corte tras $q$ filas es comparable con $q\ell$ porque $q/\Lambda\to\infty$. Mediante [167, (1)] en el tramo inicial entre los mismos cortes y en los dos sentidos, todas las alturas canónicas de las copias difieren de las originales normalizadas a lo sumo en
$$
                  C_A\Lambda^{2/3}(q/K)^{1/3}\le C_A'/\Lambda .
$$
Se han elegido los grados y exponentes de fallo para la unión polinómica, como en [170, §3]. La sustitución es válida porque para cada $k$ la región conservada contiene todo su propio tubo fuera de las $q$ primeras filas. No se pide que los tubos sean disjuntos dentro de la muestra.

Como $L_i/j_i^{2/3}\le C_2\Lambda$, por [174, (1)] cada copia tiene probabilidad al menos $N^{-\delta/2}$ de que la media de $f$ en sus variables canónicas supere $\pi f+c\epsilon$, para un $\epsilon>0$ fijo suficientemente pequeño. En efecto se aplica aquella nota con exponentes $a'<a$, $b'>b$ en $(0,1)$ y se elige $\epsilon$ de modo que se satisfaga su hipótesis y que $C\epsilon(1+C_2\Lambda)\le(\delta/4)\log N$ para $N$ grande. El factor fijo $c\epsilon$ se absorbe en otra potencia $N^{-\delta/4}$. Por independencia la probabilidad de que ninguna alcance esa cota es a lo sumo $\exp(-N^{\delta/2})$.

### 3. Altura y campo con un mismo origen

[170, (4)] compara $X_{n,k}$ con $X_{n,k}'$ a costo $o(1)$ simultáneo en los originales, con la misma convención de fallo arbitrario. Se toma [170] con el parámetro $n=n_i$, el entero de escala $K'=j_i$ y los exponentes $a',b'$ ya ampliados. Para las alturas de campo con unidades nominales se usa el mismo cálculo de [173, §2] en
$$
                   z_k=(0,0;1/(2k^{2/3}),1-1/k).
$$
En efecto, allí el campo nominal de OSBD equivale a una de las $X_{n,k}'$ más $c_{n/k}/s_k(n/k)=O(k^{-1/3})$. Por [170, (4)] se puede pasar al campo canónico en $z_k$, cambiar el punto a $z=(0,0;0,1)$ por [172, (4)] y volver por [170, (4)] a cualquier versión del campo reiniciado permitida. El módulo de [172] se puede pedir sobre todo $[j_i,2j_i]$. Los tres costos son $o(1)$ simultáneos con fallo de orden arbitrario, pues $\rho=1/k$ y $\xi=1/(2k^{2/3})$ en [172]. El punto $z$ es vértice de la malla de interpolación de [172, §1]. Esto justifica el uso del mismo origen en (1), a pesar de la columna extra de la caja en $z$.

Con $f$ de Lipschitz, las pérdidas de §§2–3 se absorben tomando $\eta=c\epsilon/2$ para $N$ grande. Hemos probado la afirmación de §2. Su evento en los originales se puede expresar pidiendo una desviación de una media canónica y la comparación simultánea de §3, sin usar copias en la definición final.

### 4. Elección de las muestras

Para la primera afirmación tomamos $N=n$. Para $K,L$ fijos en el rango, en $[K,2K-L+1]$ tomamos una progresión de $j_i$ de paso $\lceil K^{2/3}\Lambda^2\rceil$ empezando en $K$ y hasta el último término posible. Se cumple (2) con $c_0=1/4$ por la diferencia de los recíprocos. Hay al menos $N^{a/4}$ términos para $N$ grande. Basta aplicar §2, unir los fallos sobre los posibles $K,L$ y sumar en $n$.

Para la segunda tomamos $0<a<\alpha<b<1$, $K=\lfloor N^\alpha\rfloor$ y usamos tiempos enteros en progresión desde $N+1$ para $N$ entero con paso $\lceil N K^{-1/3}\Lambda^2\rceil$ hasta $2N$. Hay al menos $N^{a/4}$ términos. Con $j_i=\lfloor n_i^\alpha\rfloor$ se cumplen los límites de §2 para cierto $C_2$. Además
$$
                n_i/j_i=n_i^{1-\alpha}+O(N^{1-2\alpha}).
$$
La derivada de $x^{1-\alpha}$ en $[N,2N]$ está minorada por $c_\alpha N^{-\alpha}$. De ahí (2), pues el error de piso es $o(\ell K^{-1/3}\Lambda^2)$. Aplicamos la conclusión de §2 y sumamos los fallos en $N$. Si $N$ es real se usa $[m+1,2m]\subset[N,2N]$ con $m=\lfloor N\rfloor$ en este último cálculo. No se requiere independencia entre diferentes valores de $N$.

---

<a id="capitulo-176"></a>

## [176] Un evento local medible en un tubo de radio variable

Preparamos el estudio de la distancia entre la condición suficiente de [171] y la obstrucción de [175]. Para combinar desviaciones sobre bandas disjuntas necesitamos eventos medibles únicamente en la parte de los relojes que se somete a prueba. Una cota sobre una trayectoria elegida mirando todos los relojes no da por sí sola esa propiedad.

### 1. Estimación en una banda

Fijemos $\nu\ge1$, $0<\varepsilon<1$ y $C_0<\infty$. Sean $m,\lambda$ grandes con $m\le\lambda^\nu$, $w=2\lambda m^{2/3}$, $s_m=\sqrt\lambda\,m^{1/3}$. En las filas $1,\ldots,m$ de Poisson tomamos las visitas completas de [44, §2] desde el tiempo $w x$ hasta $m\lambda+w y$. Se puede trasladar toda la construcción por un origen determinista. Para cada cadena admisible $\gamma$ definimos
$$
     Z(\gamma)=\frac{\#\gamma-mg(\lambda)
                         -b_\lambda w(y-x)}{s_m},\qquad
     R(\gamma)=\max_{(t,r)\in\gamma}|t-r\lambda|/w.
$$
Aquí $(t,r)$ recorre las marcas, $b_\lambda$ es un apoyo determinista y $Z^a(x,y)$ es el máximo de $Z$ bajo $R(\gamma)\le a$, con $-\infty$ en inviabilidad.

Pongamos $H_0=32$. Para $1\le u\le C_0\log^{2/3}(2+m)$ sea $\mathcal G(u)$ el evento de que para todos $|x|,|y|\le\sqrt u$ se cumplen
$$
             |Z^{H_0\sqrt u}(x,y)+(y-x)^2|\le\varepsilon u,       \tag{1}
$$
$$
          H_0\sqrt u/2<R(\gamma)\le H_0\sqrt u
                      \quad\Longrightarrow\quad
                   Z(\gamma)\le-(y-x)^2-u                         \tag{2}
$$
para toda cadena admisible. Entonces
$$
           \Pr(\mathcal G(u)^c)\le C\exp(-c u^{3/2})               \tag{3}
$$
con constantes positivas según los parámetros fijos. El evento está en la sigma álgebra completada de las restricciones a
$$
          1\le r\le m,\qquad |t-r\lambda|\le H_0 w\sqrt u .
$$
En efecto (1)–(2) usan exclusivamente las marcas de esa región determinista. En las listas finitas de marcas una violación es una proyección boreliana con parámetros $x,y$ y un número finito de desigualdades una vez fijadas las longitudes de las listas. Por tanto se puede trabajar en la completación. Se conserva la independencia para regiones disjuntas.

### 2. Probabilidad de una cota uniforme

Usaremos el acoplamiento de [87, (1)] con $K=m$, $\ell=\lambda$. Consideramos primero el campo sin restricción $\mathcal H$ de visitas de [58, (1)], en todas las puntas con
$$
    -1\le s<t\le2,\quad t-s\ge1,\qquad
                |x'|,|y'|\le (H_0+2)\sqrt u .
$$
En ese dominio se cumple
$$
      \left|\mathcal H(x',s;y',t)
                          +\frac{(y'-x')^2}{t-s}\right|
                                     \le\varepsilon u             \tag{4}
$$
salvo probabilidad $C\exp(-c u^{3/2})$.

Para verlo, la comparación de [87] cuesta menos de $\varepsilon u/2$ para $m$ grande, con fallo $O(m^{-\delta})$ para un $\delta>0$. Por el tope de $u$ ese fallo cabe en (3) reduciendo $c$. Para el paisaje usamos $J=\mathcal L+(y'-x')^2/(t-s)$. Con probabilidad de fallo $O(\exp(-c' u^{3/2}))$ la variable $M$ de [87, §6] es a lo sumo $u$. Aproximamos cada argumento por su redondeo diádico de paso $\delta_0\asymp u^{-6}$ y tomamos el radio diádico $b$ de esa sección entre $C\sqrt u$ y $2C\sqrt u$, con $C$ suficientemente grande. Para $u$ grande, $b\delta_0^{1/3}\le 1/8$. Por [87, (13)] el error uniforme para $J$ es
$$
              O(u\delta_0^{1/3}\log^{2/3}(2+u))=o(u).
$$
Hay sólo un número polinómico en $u$ de puntos redondeados, con separaciones temporales entre $1/2$ y $4$. En cada uno, $|J|$ tiene cola $\le C'e^{-c' v^{3/2}}$ a nivel $v\ge1$ por el comienzo de [87, §6]. La unión a nivel $\varepsilon u/4$ es a lo sumo $C''e^{-c''u^{3/2}}$. Ampliando la constante para $u$ acotado se obtiene la cota de fallo para (4). El redondeo se hizo únicamente en el paisaje.

### 3. Salida por la frontera

Trabajamos en (4). Ante una cadena con $R(\gamma)>16\sqrt u$ elegimos cualesquiera cortes admisibles y el recorrido continuo de [164, §2] que pasa por las marcas. En un punto de primera igualdad con la frontera
$$
                      |t_*-r_*\lambda|=16 w\sqrt u
$$
separamos las marcas hasta el corte de las posteriores asignando una posible marca en el corte una sola vez. El prefijo usa $(0,p_-]$, el sufijo $(p_+,m]$ con $|p_\pm-r_*|\le1$ y $p_--p_+\in\{0,1\}$, incluso si una parte es vacía. Para un corte entre filas se separan las bandas. Dentro de una fila ésta puede contribuir a ambas partes, o sólo a una. Las nuevas posiciones espaciales $X_\pm=(t_*-p_\pm\lambda)/w$ cumplen $15\sqrt u\le|X_\pm|\le17\sqrt u$.

Añadimos primero un óptimo de las filas $(-m,0]$ en las posiciones $x,x$ y al final otro de las filas $(m,2m]$ en las posiciones $y,y$. Los dos valores normalizados son al menos $-\varepsilon u$ por (4). Los prefijos y sufijos extendidos caben en las cajas de (4), de duraciones reescaladas entre uno y dos y posiciones $(x,X_-)$ y $(X_+,y)$ respectivamente. Sumando y usando [57, (2)] como en [164, (5)] resulta
$$
    Z(\gamma)\le
         -\tfrac12(X_--x)^2-\tfrac12(X_+-y)^2
               +4\varepsilon u+ |c_\lambda|/s_m
                 \le -190u
$$
para $m$ grande. El término con $c_\lambda$ absorbe la fila que puede figurar dos veces. Por (4) el óptimo sin restringir entre las puntas originales tiene valor al menos $-5u$. Por tanto todo óptimo está dentro del tubo de (1) y la misma cota da (2). Como (4) implica (1)–(2), se prueba (3) en la ley de los relojes de la región de §1. Ni los enlaces exteriores ni el paisaje forman parte del evento local.

### 4. Lectura simultánea en radios diádicos

Sean $1\le u_0\le u_1\le C_0\log^{2/3}(2+m)$ con $u_1/u_0$ potencia de dos y consideremos todos los niveles $u=2^l u_0$ hasta $u_1$. Sea
$$
       P=\max(\{u_0\}\cup\{u:\mathcal G(u)\text{ falla}\}).
$$
Supongamos $\mathcal G(u_1)$ y $|x|,|y|\le\sqrt{u_1}$. El menor nivel $u$ que es al menos $\max(x^2,y^2)$ y estrictamente mayor que todos los niveles fallidos satisface $u\le2(P+x^2+y^2)$. Hay una cadena con $R\le H_0\sqrt u$ y
$$
             Z(\gamma)\ge -(y-x)^2-2\varepsilon(P+x^2+y^2).      \tag{5}
$$
Para cualquier cadena con $R\le H_0\sqrt{u_1}$ se tiene
$$
             Z(\gamma)\le -(y-x)^2+2\varepsilon(P+x^2+y^2).      \tag{6}
$$
La primera afirmación y el caso $R\le H_0\sqrt u$ de la segunda son (1). Para el resto tomamos el primer nivel $v>u$ que cubre las marcas. Entonces $R>H_0\sqrt{v/2}$ y se aplica (2) a ese nivel. No se infiere de un acierto local ninguna cota para una cadena que no entre en el mayor tubo.

---

<a id="capitulo-177"></a>

## [177] Suma de errores en bandas de filas y direcciones separadas

En una banda a distancia de su orden de altura desde el origen, una desviación de tamaño $u$ en sus propias unidades cuesta probabilidad exponencial en $u^{3/2}$. El número de direcciones a las que puede afectar un tubo de radio $\sqrt u$, multiplicado por la desviación en unidades globales, tiene ese mismo orden. Lo usamos para estimar una suma de errores sin separar las colas en niveles con pérdidas crecientes.

### 1. Bandas, parámetros y error local

Conservamos $n,K,\ell,\ell_k,w_k,s_k,\Lambda$ de [170, §1], con $0<a<b<1$. Numeramos $r=1$ la primera fila desde un origen común determinista y medimos los tiempos desde ese origen. Tomemos un conjunto $\mathcal J$ de $J$ índices enteros $k$ de $[K,2K]$ mutuamente separados por al menos $K^{2/3}$. Se suponen deterministas tanto los índices como los parámetros de la construcción.

Sea $M$ la mayor potencia de dos $\le K/4$, así $K/8<M\le K/4$. En la dirección $k$ consideremos la siguiente lista de bandas de filas, con etiqueta de tamaño $d$.
 
* La banda exterior $(M,k]$ tiene $d=1$.
* Para $m=M/2,M/4,\ldots,q$ la banda $(m,2m]$ tiene $d=m/K$.

Aquí $q$ es una potencia de dos en $[K^{1/2}, M/2]$. Las bandas de igual etiqueta, al variar $k$, se encuentran dentro de un mismo conjunto de filas disjunto de los de las demás etiquetas. Para cada banda $(p,p+h]$ de la lista se tiene $p\asymp h\asymp dK$. Usamos [176] con $m$ de esa nota igual a $h$, pendiente $\lambda=\ell_k$ y origen físico trasladado al nivel $p$ y tiempo $p\ell_k$. Se utiliza un apoyo determinista $b_{\ell_k}$ común a todas las bandas de $k$.

Fijemos $0<\varepsilon<1$ para [176] y tomemos los niveles diádicos desde $1$ hasta $U$, la primera potencia de dos $\ge B_1\Lambda^{2/3}$, con $B_1$ fijo. Esta elección se admite porque $\log(2+h)\asymp\Lambda$ y $h\le\ell_k^\nu$ para cierto grado fijo. Sean
$$
      P_{k,d}=\max\big(\{1\}\cup
             \{u\text{ de la lista}:\mathcal G_{k,d}(u)
                                                \text{ falla}\}\big),
       \qquad
      W_k(D)=\sum_{d\le D}d^{1/3}P_{k,d},\quad 0<D\le1 .
$$
Se incluyen en estas sumas sólo etiquetas presentes. Para $B_1$ dado existen constantes $c,C>0$ independientes de $n,\mathcal J,q,D$ tales que, para todo $t>0$,
$$
   \Pr\left\{\sum_{k\in\mathcal J} W_k(D)>
         C J D^{1/3}(1+|\log D|)^{2/3}+t\right\}
                               \le e^{-c t}.                       \tag{1}
$$
Las constantes pueden depender también de $a,b,\varepsilon$. Además, para cualquier $A>0$ podemos fijar $B_1$ suficientemente grande según $A,a,b,\varepsilon$ para que
$$
             \Pr\{\text{falla algún }\mathcal G_{k,d}(U)\}
                                          =O_A(n^{-A}) .           \tag{2}
$$
En (2) se admiten también todos los orígenes en una ventana de grado fijo, con dependencia adicional de ese grado. La elección de $B_1$ se realiza **antes** de fijar las constantes de (1).

### 2. Selección en una sola banda

Ordenemos $\mathcal J$ crecientemente y escribamos $k_i$ para el índice de rango $i$. El evento de [176] a nivel $u$ sólo mira, en las filas de la banda, el intervalo
$$
               |t-r\ell_{k_i}|\le C\ell(dK)^{2/3}\sqrt u
$$
en cada fila $r$, usando ahora $t$ para el tiempo físico. Para $i,i'$ distintos en una fila común la distancia entre centros es al menos
$$
                  c dK\,\ell\, |i-i'| K^{-1/3}
$$
por la separación en $k$ y $r\ge c dK$. Por tanto los dos tubos son disjuntos si lo son los intervalos en la recta de rangos
$$
     [i-R_d(u),i+R_d(u)],\qquad
       R_d(u)=C_1 d^{-1/3}\sqrt u,
$$
y el correspondiente a $i',u'$, tomando $C_1$ suficientemente grande. Una lista determinista de fallos en intervalos disjuntos tiene probabilidad a lo sumo el producto de las cotas de [176, (3)].

En esta banda pongamos
$$
          v_d=C_2(1+|\log d|)^{2/3},\qquad
          T_d=\sum_i d^{1/3}P_{k_i,d}
                                  \mathbf1_{\{P_{k_i,d}>v_d\}} .
$$
Haremos grande la constante $C_2\ge1$. Para cada término que contribuye consideramos el intervalo de radio $R_d(u)$ en $i$ para $u=P_{k_i,d}$. Éste corresponde a un fallo en ese nivel. Por orden decreciente de $u$, con desempate fijo, elegimos cada intervalo que no intersecta a los ya elegidos. Cada centro descartado está a distancia $\le2R_d(u)$ de algún centro elegido en un nivel $u$ al menos tan grande como el descartado. Se le asigna a uno de ellos. El número de centros así asignados a una elección, incluyéndola, es a lo sumo $C_3 d^{-1/3}\sqrt u$, contando los enteros en el intervalo agrandado. Por tanto, para la lista $\mathcal B$ elegida,
$$
                         T_d\le C_3\sum_{(i,u)\in\mathcal B}u^{3/2}.
                                                                    \tag{3}
$$

Por [176, (3)] haciendo grande $C_2$ cada fallo involucrado tiene probabilidad $\le e^{-c_2 u^{3/2}}$. La lista se escogió viendo los relojes. Se suma sobre todas las listas deterministas disjuntas, incluida la vacía, usando como condición necesaria los fallos de todos sus miembros. Para $\rho=c_2/(2C_3)$ esto da
$$
 \begin{split}
       \mathbb E e^{\rho T_d}
            &\le\sum_{\mathcal B\text{ disjunta}}
                      \prod_{(i,u)\in\mathcal B}e^{-c_2 u^{3/2}/2}\\
            &\le \prod_i\left(1+
                         \sum_{u>v_d} e^{-c_2 u^{3/2}/2}\right)
                \le \exp(C_4 J d).
 \end{split}                                                       \tag{4}
$$
Para la segunda desigualdad se suprimió la restricción de disjunción **después** de aplicar independencia, manteniendo a lo sumo una elección por índice. La suma en $u$ es diádica. Se hace $\le C_4 d$ al elegir $C_2$ suficientemente grande, independientemente del último nivel $U$.

Los $T_d$ son independientes entre etiquetas por las filas. Se multiplican (4) y se aplica Markov. Como $\sum_{d\le D}d\le C D$ y
$$
        \sum_{d\le D} d^{1/3}v_d
                         \le C D^{1/3}(1+|\log D|)^{2/3}
$$
por progresión geométrica, al añadir las contribuciones por debajo del umbral resulta (1). No aparece un factor igual al número de escalas en el exponente de la cola.

### 3. Acierto simultáneo en el último nivel

No basta en (2) aumentar $B_1$ en la cota de [176, (3)], porque su constante exponencial también puede cambiar. Para obtener (4) de [176] en el nivel $U$ usamos en cambio [167, (1)] con grado y exponente de fallo grandes según $a,b,A$ y la ventana. Las bandas de los dos enlaces exteriores se incluyen en una ventana de grado fijo. En cada una de las consultas de [176, (4)] el número de filas es $h'=h(t-s)+O(1)$, donde $s,t$ son los tiempos reescalados de aquella fórmula. Se cumple $1\le t-s\le3$ y con $\theta$ la pendiente efectiva,
$$
           \theta=\ell_k+
                  \frac{2\ell_k h^{2/3}(y'-x')}{h'},
                    \qquad
      |\theta/\ell_k-1|=O(\sqrt U h^{-1/3})=o(1).
$$
El residuo al centrar en la forma a esa pendiente se acota, en unidades $s_h(\ell_k)$, por $C_A\Lambda^{2/3}$ simultáneamente, con constante independiente de $B_1$. Se ha fijado de antemano un rango holgado de pendientes y el umbral de $n$ puede depender de $B_1$.

Para pasar al centro de la tangente, por [64, (2)] con exponente de precisión mayor que $\nu+1$, el término a restar en las mismas unidades es
$$
     \frac{4h(y'-x')^2}{h'(1+\sqrt{\theta/\ell_k})^2}+o(1)
                        =\frac{(y'-x')^2}{t-s}+o(1).
$$
El error en la primera igualdad asintótica procede de una potencia negativa de $\ell_k$ por $O(1+U)$, y en la segunda se usa $U^{3/2}h^{-1/3}+U/h=o(1)$. Así se tiene [176, (4)] en ese nivel con error $\varepsilon U$ con sólo elegir $B_1>2C_A/\varepsilon$ y $n$ grande. Por [176, §3] esto basta para todos los eventos de (2). Los cálculos son uniformes en las puntas, sin condicionar en las consultas realizadas.

---

<a id="capitulo-178"></a>

## [178] Energía de los cortes y aproximación por las filas exteriores

Para una altura desde un origen fijo sustituimos una fracción inicial de las filas por el costo parabólico hasta un único corte. En el resto sólo usamos los relojes de un tubo fijo en la escala de la caja. Demostramos una probabilidad exponencial de que el error afecte a una fracción positiva de direcciones separadas, además de un fallo de orden arbitrario. Los dos costos tienen papeles distintos.

### 1. El funcional exterior

Conservamos los parámetros de [177, §1], incluyendo $\mathcal J$ de cardinal $J$, origen común determinista y $r=1$ para la primera fila. Sea $X_k$ la variable de visitas de [170, (1)]. Abreviamos $\theta=\ell_k$, $b_\theta\in\partial^+g(\theta)$, $c_\theta=g(\theta)-\theta b_\theta$. En las coordenadas de $k$ una punta a nivel $r$ y posición $e$ tiene tiempo $r\theta+w_k e$ desde el origen. El valor de un tramo de $h$ filas y duración $V$ se centra restando
$$
                    h c_\theta+b_\theta V
$$
y se divide por $s_k$. Se denomina valor normalizado del tramo, con aditividad exacta en las concatenaciones.

Para $0<\delta<1/16$ fijo elegimos $p$ como la mayor potencia de dos $\le\delta K$ y ponemos $\tau=p/k$. Sea $R\ge1$ fijo. Para cada $z$ con $|z|\le R\sqrt\tau$ consideremos desde $(p,z)$ hasta $(k,0)$ las visitas completas en $(p,k]$ que usan únicamente marcas con
$$
                          |t-r\theta|\le R w_k,
                                                                    \tag{1}
$$
donde $t$ es el tiempo desde el origen y $r$ la fila. Sea $V_k^R(z)$ su máximo normalizado con valor $-\infty$ en inviabilidad. Pongamos
$$
          A_k=\sup_{|z|\le R\sqrt\tau}
                            \left(-z^2/\tau+V_k^R(z)\right).        \tag{2}
$$
Se le asigna cero a $A_k$ si falta toda cadena admisible. Es medible en las restricciones (1) con $p<r\le k$. En efecto hay una lista finita de cadenas y para cada una los $z$ que la admiten forman un intervalo cerrado posiblemente vacío, con extremos determinados por la primera marca y el intervalo de búsqueda. El valor normalizado menos $z^2/\tau$ es continuo en ese intervalo.

**Proposición.** Para todo $A>0$ y $0<\xi<1$ existen $\delta,R$ como arriba y $c>0$ según los parámetros fijos, con
$$
    \Pr\big\{ \#\{k\in\mathcal J:|X_k-A_k|>\xi\}>\xi J\big\}
                    \le 2e^{-cJ}+O_A(n^{-A}).                    \tag{3}
$$
Se puede incluir en el desacierto del índice la inviabilidad de cualquiera de las dos variables. Los datos geométricos de la proposición se fijan antes de ver los relojes. Los $A_k$ de cualquier sublista separada por al menos $C R\delta^{-1}K^{2/3}$ son independientes. En efecto la distancia de centros en (1) para una fila común es $\ge p\ell |k-k'|/(4K)$ y $p>\delta K/2$, suficiente para la disjunción con una constante absoluta $C$ grande.

### 2. Cortes y centros

Sea $q$ la mayor potencia de dos $\le K\Lambda^{-6}$, de modo que $q\ge K^{1/2}$, $q<p$ para $n$ grande. Usamos los cortes
$$
       0=r_0<r_1=q<r_2=2q<\cdots<r_{l-1}=M<r_l=k .
$$
Llamamos $h_i=r_i-r_{i-1}$, $t_i=h_i/k$. Las bandas con $i\ge2$ son las de [177], con etiquetas $d_i\asymp t_i$ uniformemente. Para cualquier sucesión de posiciones $e_0=0,e_1,\ldots,e_l=0$ sea
$$
              E=\sum_{i=1}^l (e_i-e_{i-1})^2/t_i .
$$
Con una constante absoluta $C_H$ se tiene
$$
      |e_j|^2\le (r_j/k) E,\qquad
          \sum_{i=1}^l(e_i^2+e_{i-1}^2)/t_i\le C_H E .            \tag{4}
$$
También se cumple en cualquier prefijo de la lista con su propia energía y sin condición en su punto final. La primera cota es Cauchy–Schwarz. Para la segunda escribimos $a_j=(e_j-e_{j-1})/\sqrt{t_j}$. En $e_i/\sqrt{t_i}$ el coeficiente de $a_j$ para $j\le i$ es $\sqrt{t_j/t_i}\le 2\cdot 2^{-(i-j)/2}$ por duplicación de las alturas salvo las dos primeras iguales y el paso final de razón al menos dos. Lo mismo vale en $e_{i-1}/\sqrt{t_i}$ omitiendo $j=i$. Sumando las normas euclídeas de las traslaciones de $(|a_j|)_j$ multiplicadas por esos coeficientes mayorantes resulta (4).

Aplicaremos [177] para dos valores fijos de la precisión $\varepsilon$ de [176]. Detallamos las consecuencias deterministas para cada valor y abreviamos $P_i=P_{k,d_i}$, $W_k=W_k(1)$ en esa aplicación. En el acierto de [177, (2)] y para $i\ge2$ se aplica [176, §4] con
$$
       x=e_{i-1}t_i^{-2/3},\qquad y=e_i t_i^{-2/3},\qquad
                    s_{h_i}(\theta)/s_k=t_i^{1/3}.
$$
En particular, si $|x|,|y|\le\sqrt U$, donde $U$ es el nivel superior de esa aplicación, toda cadena con marcas dentro del tubo de nivel $U$ satisface
$$
        Z_i\le -\frac{(e_i-e_{i-1})^2}{t_i}
              +2\varepsilon\left(t_i^{1/3}P_i+
                                      \frac{e_{i-1}^2+e_i^2}{t_i}\right),
                                                                    \tag{5}
$$
donde $Z_i$ es su valor normalizado en las unidades de §1. Hay además una cadena que da la cota inferior con signo menos delante del error.

Se obtiene un dato adicional sobre **todo óptimo** de la banda entre esas puntas cuyas marcas estén en el tubo superior. Con el $u\le2(P_i+x^2+y^2)$ de [176, §4], si tuviera una marca fuera del tubo de ese nivel, en el primer nivel mayor $v$ que cubre la cadena se aplicaría [176, (2)], dando a lo sumo $-(y-x)^2-v$ en las unidades locales. Esto contradice [176, (1)] **en el nivel $u$**, que permite un valor $\ge -(y-x)^2-\varepsilon u$. Por ende todas sus marcas tienen
$$
        \frac{|t-r\theta|^2}{w_k^2}
                    \le 2 H_0^2(t_i^{4/3}P_i+e_{i-1}^2+e_i^2).
                                                                    \tag{6}
$$

### 3. Controles auxiliares de probabilidad alta

Por [168, (4)], para cualquier óptimo que realiza $X_k$, en cada corte después de $r\ge q$ filas su posición en las unidades de §1 está acotada en módulo por
$$
                         C_A\Lambda^{1/3}(r/k)^{2/3}.
                                                                    \tag{7}
$$
En efecto se usa el prefijo con déficit cero y $q\gg\Lambda$. Lo mismo vale con constante ampliada para cualquier marca en una fila $r>q$ por los dos cortes adyacentes.
Como $r_i\le 2h_i$ para $i\ge2$, eligiendo el parámetro $B_1$ de [177] suficientemente grande después de la constante de (7), para cada una de las dos precisiones, se verifican los requisitos de (5) y (6) en todos esos tramos. La optimalidad en la banda se hereda por sustitución. Las cotas de [168] incluyen viabilidad en la raíz.

Para el primer tramo de altura $q$ se tiene directamente, para todo $|e_1|\le C_A\Lambda^{1/3}t_1^{2/3}$, con constante de (7) ampliada si hace falta,
$$
              \left|Z_1^{\max}+\frac{e_1^2}{t_1}\right|
                         \le C'_A t_1^{1/3}\Lambda^{2/3}=o(1).     \tag{8}
$$
Se usa [167, (1)] con la tangente de $\theta$, como en [177, §3]. En unidades locales la posición de llegada tiene módulo $\le C_A\Lambda^{1/3}$, la pendiente efectiva es $\theta(1+O_A(\Lambda^{1/3}q^{-1/3}))$ y el costo de sustituir la pérdida de tangente por el cuadrado es $o(1)$ en esas unidades. Se multiplica luego por $t_1^{1/3}$.

Los eventos auxiliares de esta sección y los de [177, (2)] para las dos precisiones tienen fallo agregado $O_A(n^{-A})$. Las hipótesis de acierto no requieren condicionamiento al elegir los cortes.

### 4. Primera precisión y elección del tubo

Fijemos $\varepsilon_0$ con $2 C_H\varepsilon_0\le1/2$, $0<\varepsilon_0<1$. Ponemos superíndice $(0)$ en sus variables de [177]. Por (5), (8) y (4) en un óptimo de $X_k$ con energía $E$ se obtiene
$$
           X_k\le -E/2+C\varepsilon_0 W_k^{(0)}(1)+o(1).
$$
Para una cota inferior se toman todas las posiciones iguales a cero, usando (8) y el signo inferior que acompaña a (5). Los tramos se concatenan aun en puntas elegidas con los relojes por la ausencia de marcas simultáneas entre filas distintas. Así
$$
           X_k\ge-C\varepsilon_0 W_k^{(0)}(1)-o(1),\qquad
                    E\le C'(1+W_k^{(0)}(1)).
$$
Por (6), (4) y $t_i^{4/3}P_i\le C W_k^{(0)}(1)$, para todas las marcas de cualquier óptimo en filas posteriores a $q$ resulta
$$
           |t-r\theta|^2/w_k^2\le C''(1+W_k^{(0)}(1)).             \tag{9}
$$

Usamos (1) de [177] para esta precisión y $D=1,t=J$. Salvo probabilidad $\le e^{-c_0 J}$ tenemos $\sum_k W_k^{(0)}(1)\le C_0 J$. Por ello para todos los índices menos a lo sumo $\xi J/2$ se tiene $W_k^{(0)}(1)\le 2 C_0/\xi$. Fijamos $R$ suficientemente grande para que en esos índices $E\le R^2$ y el lado derecho de (9) sea $\le R^2$. Esta elección se hace antes de fijar $\delta$ y la segunda precisión.

### 5. Segunda precisión y sustitución de las filas iniciales

En los índices de §4 que cumplen los topes fijados, la posición $z$ en el corte $p$ de un óptimo de $X_k$ satisface $|z|\le R\sqrt\tau$ por (4). El sufijo usa sólo el tubo (1). Para los prefijos hasta $p$ necesitamos dos pruebas, una sobre ese óptimo y otra sobre las posiciones
$$
           e_i=z r_i/p \quad(r_i\le p),\qquad |z|\le R\sqrt\tau .
$$
En el primer caso la energía del prefijo es $\le R^2$ y en el segundo es $z^2/\tau\le R^2$. Para las posiciones de la recta se cumplen las condiciones sobre las puntas de (5) y (8) para $n$ suficientemente grande. En efecto,
$$
       |e_i|t_i^{-2/3}\le 2 R t_i^{1/3}/\sqrt\tau
                                             \le C R\delta^{-1/2}
$$
y la punta inicial de cada tramo tampoco supera ese módulo en las mismas unidades, mientras que $\Lambda^{1/3}\to\infty$. Para el prefijo óptimo las condiciones están verificadas por §3.

Tomemos una segunda precisión $\varepsilon_1>0$ con $2C_H\varepsilon_1 R^2\le\xi/4$, $\varepsilon_1<1$. Elegimos el nivel superior según [177, (2)] y §3. Por (4), (5) y (8), el prefijo óptimo tiene valor normalizado a lo sumo
$$
      -z^2/\tau+\xi/4+C\varepsilon_1 W_k^{(1)}(\delta)+o(1).
                                                                    \tag{10}
$$
Se usó que toda energía entre las puntas es al menos $z^2/\tau$ y que las etiquetas del prefijo están bajo $\delta$. Para todo $|z|\le R\sqrt\tau$, se puede concatenar sobre la recta un prefijo con valor al menos el término principal de (10) menos los mismos errores, usando el signo inferior.

Fijemos $b_*>0$ pequeño tal que $C\varepsilon_1 b_*\le\xi/4$ en (10). Finalmente elegimos $\delta$ tan pequeño que
$$
             C_1\delta^{1/3}(1+|\log\delta|)^{2/3}
                                             \le b_*\xi/4 ,
$$
con la constante de [177, (1)] para esta segunda aplicación. Usando $D=\delta$, $t=b_*\xi J/4$, salvo probabilidad $\le e^{-c_1 J}$ se tiene $W_k^{(1)}(\delta)\le b_*$ con a lo sumo $\xi J/2$ excepciones. El parámetro $q$ y los niveles se eligieron sin depender de $\delta$ y los requisitos $q<p$ y las condiciones de la recta se cumplen a partir de un umbral de $n$ que sí puede depender de ella.

Para todos los índices que pasan ambos topes, el óptimo de $X_k$ tiene un sufijo admisible en (2). Por (10) se obtiene $X_k\le A_k+\xi$. Recíprocamente para cada opción admisible en (2) el prefijo que se construyó sobre la recta permite concatenar ese sufijo con pérdida a lo sumo $\xi$ respecto del funcional de (2). Por tanto $X_k\ge A_k-\xi$. La suma de los dos fallos exponenciales y los fallos auxiliares da (3).

---

<a id="capitulo-179"></a>

## [179] Umbral casi seguro para la medida empírica de la altura

La obstrucción de [175] es precisa en orden para la convergencia casi segura uniforme en intervalos de columnas. El resultado refina cualitativamente [171] en las ventanas más cortas. Aquella estimación conserva la ventaja de una tasa explícita en las largas.

### 1. Teorema

Con los datos de [171, §1], $n^a\le K\le n^b$, $0<a<b<1$, en una sola realización de los relojes, sea $I_0$ un intervalo de $L$ columnas de llegada en $[K,2K]$, $\mu_{I_0}$ su medida empírica de alturas normalizadas con la forma exacta y
$$
     d_{\rm K}(\mu,\pi)=
          \sup_z|\mu((-\infty,z])-F_2(z)|,\qquad
                       \pi=\operatorname{Ley}({\rm TW}_{\rm GUE}).
$$
Para cada $A>0$ y $\eta>0$ existe una constante $C$ según estos parámetros y los fijos de [170, §1] tal que, salvo probabilidad $O_A(n^{-A})$,
$$
        L\ge C K^{2/3}\log(2+n)\quad\Longrightarrow\quad
                           d_{\rm K}(\mu_{I_0},\pi)\le\eta .        \tag{1}
$$
El evento es simultáneo en todos los datos permitidos, con los tiempos reales $T\in[n,n+1]$, los orígenes en las ventanas de [170], los perfiles entre semilla y plano y las perturbaciones, incluyendo los dos redondeos. Se conserva el requisito de origen común dentro de cada muestra.

Por tanto casi seguramente se tiene convergencia en Kolmogorov uniforme para
$$
                        \frac{L}{K^{2/3}\log(2+n)}\to\infty .      \tag{2}
$$
La condición es necesaria si se pide uniformidad en la localización del intervalo de longitud dada en $[K,2K]$, aun al restringir al origen fijo, tiempos enteros y un solo perfil. Es decir, en un mismo evento de probabilidad uno, para toda sucesión de $K,L$ con $1\le L\le K+1$, el supremo del error para esos intervalos tiende a cero si y sólo si (2) se cumple. No se afirma necesidad para una localización prefijada en una subsucesión arbitrariamente rala de tiempos.

### 2. Una clase de residuos

Fijemos inicialmente $n,K,I_0$ y un origen entero. Trabajamos con $X_k$ de [170, (1)] con la convención finita y con [178] para una precisión $0<\xi<1$ que se elegirá. Sea $\mathcal J$ una clase de residuos módulo $S=\lceil K^{2/3}\rceil$ en $I_0$. Si $L\ge 2S$, su cardinal es $J\ge L/(2S)$. Tomamos los funcionales $A_k$ de [178, (2)] con exponente de fallo $A'$ suficientemente grande para todas las uniones posteriores. Por (3) de esa nota,
$$
   \frac1J\sum_{k\in\mathcal J}\Pr\{|X_k-A_k|>\xi\}
                       \le \xi+2e^{-cJ}+O_{A'}(n^{-A'}).          \tag{3}
$$
Esto se deduce tomando esperanza de la fracción, separando según sea o no mayor que $\xi$. También el número de errores mayores que $\xi$ es a lo sumo $\xi J$ salvo probabilidad $2e^{-cJ}+O_{A'}(n^{-A'})$.

Sea $G$ la media de las funciones de distribución de los $A_k$ en la clase. Usamos [171, (4)] sin suponer nada sobre la longitud del intervalo, pues esa estimación es marginal. Por (3) y la cota Lipschitz de [63, (1)] para $F_2$ a un punto, si $C_F$ es su constante, entonces
$$
   \sup_z|G(z)-F_2(z)|
        \le (1+C_F)\xi+2e^{-cJ}+O_{A'}(n^{-A'})
                                      +C(\ell^{-1/4}+K^{-2/3}).    \tag{4}
$$
En efecto se comparan las funciones de distribución de $A_k$ con las dos de $X_k$ a umbrales desplazados por $\pm\xi$, con las probabilidades de (3) como error. No se necesita un conjunto de índices buenos fijo antes de la observación.

Por [178, §1] hay un entero $m_*$ fijo tal que al ordenar la clase y separar sus rangos módulo $m_*$, los $A_k$ de cada subclase son independientes. Con $J\ge2m_*$ las subclases contienen al menos $J/(2m_*)$ términos. Por [171, (5)] en cada una y promediando con sus tamaños, para cualquier $z$ determinista el error entre la frecuencia de $A_k\le z$ en la clase y $G(z)$ es a lo sumo $\xi$, salvo probabilidad $\le 2m_* e^{-c' J}$ con $c'>0$ según $\xi,m_*$. Se usó independencia antes de imponer la comparación con los originales.

Tomamos una malla determinista de cuantiles de $F_2$ con incrementos a lo sumo $\xi$, de cardinal $O(1/\xi)$, agregando ambos extremos infinitos. Por (4) en la malla y monotonía, para $n,J$ suficientemente grandes la distancia en Kolmogorov de la distribución empírica de los $A_k$ a $\pi$ es a lo sumo $(4+C_F)\xi$ salvo probabilidad $C' e^{-c' J}$. Al volver a los $X_k$, para no más de $\xi J$ índices podemos tener un error mayor que $\xi$ fuera de la excepción de §2. Los dos encajes de umbrales añaden $\le(1+C_F)\xi$ a la distancia. Así, con fallo $\le C'' e^{-c'' J}+O_{A'}(n^{-A'})$, la clase de los $X_k$ tiene error $\le (5+2C_F)\xi$.

### 3. Ventanas y necesidad

Fijamos $\xi$ suficientemente pequeño para que $(6+3C_F)\xi\le\eta$. Para cada $n$ el total de elecciones de $K$, origen entero, intervalo y clase es polinómico, digamos $\le n^{P_*}$ con un grado que se fija previamente y que puede depender del grado de la ventana de orígenes. Se elige $A'>A+P_*+1$ y después de fijar todas las constantes de §2 se elige $C$ en (1) tan grande que las excepciones exponenciales por clase sean $\le n^{-A-P_*-1}$. Es posible porque $J\ge(C/4)\log(2+n)$ bajo esa hipótesis. Los errores en el intervalo son promedios ponderados de los de las clases.

Finalmente se usa [170, (4)] con error menor que $\xi$ para $n$ grande al cambiar de $X_k$ a $X_k'$ en los relojes originales, con la simultaneidad indicada en §1. Los encajes de umbrales agregan a lo sumo $C_F\xi$, probando (1). Todas las conclusiones sobre los datos no numerables se deducen de los eventos en los orígenes enteros y de la cota simultánea de [170].

Tomando $A>1$ y una sucesión numerable de $\eta$ hacia cero, Borel–Cantelli da la suficiencia de (2). Si (2) falla hay una subsucesión en que el cociente está acotado por un entero positivo. Se aplica [175, §1] en el evento común para todos esos enteros, obteniendo intervalos que violan la convergencia para la prueba $f=\tanh$. Como la variación total de $f$ es dos, el error en esa prueba es a lo sumo dos veces la distancia de Kolmogorov, por integración de las funciones de distribución. Así el supremo del error no tiende a cero.

---

<a id="capitulo-180"></a>

## [180] Error medio en todas las posiciones de corte

La selección de [177] usa una recta por dirección con el mismo origen. Cuando la fila cero queda en el interior de la caja, el tiempo de paso por esa fila es variable. En este caso cubrimos todas las posiciones de un intervalo. En la cota obtenida se distingue el costo de cubrir ese intervalo del de localizar cada trayectoria entre sus puntas.

### 1. Sistema de coordenadas

Mantenemos $n,K,k,\Lambda,\ell,\ell_k,w_k,s_k$ de [170], $0<a<b<1$ fijos, y un mismo origen determinista de filas y tiempo. Escribiremos los índices y tiempos físicos respecto de ese origen. Sea $\mathcal J\subset[K,2K]\cap\mathbb Z$ un conjunto fijo de $J\ge1$ índices a distancias mutuas de al menos $K^{2/3}$.

Para cada $k$ trabajamos en un sistema de relojes de Poisson de tasa uno. Se admite que todos sean el mismo, o que se copien las restricciones de un sistema común en regiones deterministas arbitrarias, completando cada sistema con relojes independientes privados en las regiones restantes. En ambos casos, para una lista de regiones deterministas **disjuntas en filas y tiempos físicos** (es decir, como conjuntos de pares), las restricciones de los respectivos sistemas a esas regiones son independientes. En particular no se condiciona en una estimación de acierto.

Dados niveles enteros $i<j$ y posiciones $x,y$, usamos las visitas de las filas $(i,j]$ a tiempos entre $i\ell_k+w_k x$ y $j\ell_k+w_k y$, extremos cerrados. Su valor centrado restando $(j-i)g(\ell_k)+b_{\ell_k} w_k(y-x)$ y dividido por $s_k$ se denota $V_k(i,x;j,y)$. Elegimos un apoyo por $k$. Para $h=j-i$ usaremos el residuo
$$
              Z_k(i,x;j,y)=V_k(i,x;j,y)+\frac{(y-x)^2}{h/k}.
$$

Fijemos $C_0\ge4$, $A>0$ y $C_1\ge1$. Usamos los enteros $m$ potencias de dos en $[K/(2\Lambda^6),K]$ y $d=m/K$. Para $1\le R\le C_1\Lambda^{1/3}$ definimos
$$
     Z_{k,d}(R)=\sup |Z_k(i,x;j,y)|
$$
sobre todos los datos
$$
      m\le h\le 4m,\qquad
      m\le|r|\le C_0m\quad(i<r\le j),\qquad
                    |x|,|y|\le R .                                \tag{1}
$$
Se fija $+\infty$ para el módulo en inviabilidad y cero para un supremo vacío. Sea
$$
            E_k(D,R)=\sum_{d\le D}Z_{k,d}(R),
                                      \qquad 0<D\le1 .
$$

**Proposición.** Con fallo $O_A(n^{-A})$ se cumple para todo $D$ y para $R$ en el rango indicado
$$
  \begin{split}
       \frac1J\sum_{k\in\mathcal J} E_k(D,R)
          \le C_A\bigg(&D^{1/3}\big(1+\log(R/D)\big)^{2/3}
                       +(R\Lambda^2/J)^{1/3}\\
                         &+D^{1/9}\Lambda^{8/9}J^{-2/3}\bigg).
  \end{split}                                                       \tag{2}
$$
Las constantes pueden depender de $C_0,C_1,a,b$. Se permite fijar el mismo $C_A$ al considerar un número polinómico de muestras y orígenes, según el grado, aumentando el exponente de fallo. Cuando $J\gg\Lambda^2$, para $R$ fijo se puede hacer arbitrariamente pequeña la media sobre las franjas con $d\le D$ eligiendo $D$ pequeño fijo.

### 2. Una banda a la vez

Basta usar $R$ diádicos hasta $2C_1\Lambda^{1/3}$ y redondear hacia arriba. Con fallo de orden arbitrario tenemos simultáneamente para todos los datos de (1)
$$
         Z_{k,d}(R)\le C_A' d^{1/3}\Lambda^{2/3}.                  \tag{3}
$$
En efecto se emplea [167, (1)] para las puntas indicadas, cuyas pendientes efectivas están en $(1+o(1))\ell_k$. En unidades de la banda $h$ las posiciones tienen módulo a lo sumo $C R d^{-2/3}$, polilogarítmico en $n$. El cambio de centro en [177, §3] cuesta el término parabólico aquí indicado más un error $o(1)$ en esas unidades. La misma afirmación para radios polilogarítmicos se sigue de la propia cuenta de esa sección, con $h\ge K/(2\Lambda^6)$ y $h/k$ comparable con $d$. Las ventanas de filas y tiempos usadas son polinómicas en $\ell$.

Por [168, (4)] entre las puntas de cada una de esas cajas, simultáneamente todo óptimo está contenido en
$$
       m\le |r|\le C_0m,\qquad
                 |t-r\ell_k|\le w_k\left(
                            R+C'_A d^{2/3}\Lambda^{1/3}\right).
                                                                    \tag{4}
$$
La recta entre las puntas ya está dentro del radio $R$ en esas unidades, y el error respecto de ella se obtiene con la cota de prefijo, incluyendo un paso de fila para cubrir las marcas. Se puede ampliar $C_A'$ para ambas estimaciones.

Sea $\widetilde Z_{k,d}(R)$ el supremo de §1 con el reloj restringido a (4), truncado por arriba al lado derecho de (3), incluso en inviabilidad. Es medible en esa región determinista, por la misma descripción que en [176, §1] y unión sobre las bandas. Coincide con $Z_{k,d}(R)$ en los aciertos de (3)–(4), pero se utilizará sin condicionar en ellos.

Afirmamos que para $u\ge1$
$$
      \Pr\{\widetilde Z_{k,d}(R)>d^{1/3}u\}
             \le C (R/d)^{C}\exp(-c u^{3/2}).                     \tag{5}
$$
Por el tope basta $u\le C_A'\Lambda^{2/3}$. Los costos $O(n^{-\alpha})$ con $\alpha>0$ fijo se absorben reduciendo $c$ según $C_A'$ y $\alpha$. Esto permite usar $Z$ en lugar de $\widetilde Z$ por (3)–(4). Para el valor sin restricción se aplica [87, (1)] con $K$ de esa fórmula igual a $m$, pendiente $\ell_k$ y grado fijo según $a,b$. En efecto (1) usa tiempos reescalados $i/m,j/m$ de módulo $\le C_0+1$, separación en $[1,4]$ y posiciones espaciales $x(k/m)^{2/3},y(k/m)^{2/3}$ de módulo $\le C R d^{-2/3}$. El residuo de §1 dividido por $(m/k)^{1/3}$ es exactamente el del campo en esas coordenadas después de sumar su parábola. En todo el dominio la comparación con el paisaje cuesta $o(1)$ con fallo de una potencia fija de $n^{-1}$, pues el radio es polilogarítmico.

En el paisaje usamos el argumento de redes de [176, §2]. Para detallar la dependencia en el radio pongamos $b_0=2+C_0+R/d+u$, tomemos el radio diádico del argumento comparable con un múltiplo grande de $b_0$ y paso diádico comparable con $b_0^{-12}$. En [87, (13)] con $M\le u$ el error es $O(u b_0^{-4}\log^{2/3}b_0)$, menor que cualquier fracción fija de $u$ para $u$ suficientemente grande. Los tiempos redondeados siguen teniendo separación entre $1/2$ y $5$. Hay a lo sumo $C b_0^C$ puntos y las colas puntuales y la de $M$ son exponenciales de potencia $3/2$ por [87, §6]. Absorbiendo el polinomio en $u$ en una reducción de la constante de la cola y ajustando para $u$ acotado se obtiene (5).

### 3. Clases de independencia y coste total

Ordenamos $\mathcal J$ y separamos los rangos módulo
$$
       N_d=\min\{J,\lceil C_A''(R/d+d^{-1/3}\Lambda^{1/3})\rceil\}.
$$
A $d,R$ fijos los supremos con tilde son independientes en cada clase. Si $N_d<J$, la separación entre centros de (4) a una distancia de rangos $N_d$ es al menos $c m\ell N_d K^{-1/3}$ en cada fila común. Esto es mayor que la suma de los radios eligiendo $C_A''$ suficientemente grande. Si $N_d=J$ las clases son unitarias.

Por (5) la variable $W_{k,d}=d^{-1/2}\widetilde Z_{k,d}(R)^{3/2}$ tiene momento exponencial a parámetro $c/2$ acotado por $C (R/d)^C$. En cada clase $\mathcal B$, por independencia y Markov, con fallo $O_{A'}(n^{-A'})$,
$$
             \sum_{k\in\mathcal B} W_{k,d}
              \le C_{A'}\left(|\mathcal B|(1+\log(R/d))
                                                   +\Lambda\right).
$$
Sumamos tras una unión sobre las clases, los niveles y radios. Eligiendo $A'$ suficientemente grande y usando la concavidad de la potencia $2/3$ resulta
$$
    \frac1J\sum_k\widetilde Z_{k,d}(R)\le
       C_A d^{1/3}\left((1+\log(R/d))^{2/3}
                                    +(N_d\Lambda/J)^{2/3}\right).
                                                                    \tag{6}
$$

El primer término da el primero de (2) por suma geométrica. Para el segundo separamos las dos contribuciones a $N_d$. De la primera obtenemos
$$
       \sum_{d\le D} d^{1/3}\min(J,R/d)^{2/3}
                              \le C J^{1/3} R^{1/3},
$$
sumando según $d\le R/J$ o $d>R/J$. La otra contribución a esa suma está acotada por
$$
                   C\Lambda^{2/9}\sum_{d\le D} d^{1/9}
                          \le C'\Lambda^{2/9}D^{1/9}.
$$
Se multiplican por $(\Lambda/J)^{2/3}$. En el evento de (3)–(4) se retiran las tildes. Esto prueba (2).

**Limitación.** Para $R$ fijo el gasto dominante de (6) cerca de $d=R/J$ usa clases de tamaño acotado y admite todas las posiciones $[-R,R]$ a la vez. Reemplazar en $N_d$ el término $R/d$ por el segundo término solamente, como si se conociera un origen transversal común a los óptimos, no está justificado. Si $r$ es del orden de $dK$, dos direcciones separadas por orden $1/d$ en unidades $K^{2/3}$ pueden hacer coincidir sus tiempos en $r$ eligiendo dos posiciones distintas de orden uno en las unidades $w_k$. Este es el motivo geométrico del costo adicional.

---

<a id="capitulo-181"></a>

## [181] Estabilidad media de todas las cajas al sustituir el centro

Controlamos el efecto de cambiar los relojes en un entorno de la fila cero para todas las cajas de un compacto. La comparación tiene en cuenta que el valor del corte en la zona común puede depender de la dirección y de la caja. En la primera parte sólo localizamos los cortes de una partición, sin interpolar toda la trayectoria.

### 1. Estimación

En [180, §1] fijemos $B\ge2$, $A>0$ y sigamos con $J$ direcciones de $\mathcal J$. Tomemos dos familias de sistemas de ese tipo, la primera con todos los relojes originales comunes y la segunda completando con relojes privados. Usamos $Y_k$ de [170, (1)] y su versión $\widetilde Y_k$ en el segundo sistema de la misma dirección. Dado $0<\xi<1$ existe una elección de constantes $0<\delta<1/(100B)$, $M>0$, $C>0$ según los parámetros fijos, tal que si para cada $k$ se conservan los relojes originales al menos en
$$
        \delta K<|r|\le (2B+2)K,\qquad
          |t-r\ell_k|\le M w_k \Lambda^{1/3},                      \tag{1}
$$
con regiones de copia deterministas, se tiene para $J\ge C\Lambda^2$,
$$
       \#\{k\in\mathcal J:\|Y_k-\widetilde Y_k\|_B>\xi\}
                                   \le \xi J                      \tag{2}
$$
salvo probabilidad $O_A(n^{-A})$. En el acierto hay finitud en $\mathcal D_B$ para todos los campos crudos involucrados.

En particular podemos conservar exactamente (1). En ese caso las copias de índices con separaciones mutuas al menos $C'K^{2/3}\Lambda^{1/3}$ son independientes, con $C'$ fijo suficientemente grande según $M,\delta$. En efecto la distancia de las rectas en una fila común es al menos $|r|\ell |k-k'|/(4K)$.

### 2. Partición de las consultas

Cada consulta $Y_k(x,s;y,t)$ del compacto tiene niveles inicial y final $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$. Para $n$ grande
$$
         j-i\ge K/(2B),\quad |i|,|j|\le (2B+1)K,\qquad
                            |x|,|y|\le B .
$$
Sean $q,H$ las mayores potencias de dos a lo sumo $K/\Lambda^6$ y $K/(100B)$ respectivamente. Para $n$ grande $q<H$. Partimos las filas de la recta entera con los cortes
$$
      \pm q,\ \pm 2q,\ \ldots,\ \pm H,\ 
                   \pm 2H,\ \pm 3H,\ \ldots ,
$$
donde entre $q$ y $H$ se usan las potencias de dos. Se trata de bandas de filas abiertas a izquierda y cerradas a derecha, también en el lado negativo. Intersectamos la partición con $(i,j]$. Si la primera o la última pieza es incompleta, se la une con la pieza siguiente o anterior respectivamente. Las dos uniones nunca interfieren porque las alturas son $\le \max(H,2q)$ antes de unir y $j-i\ge 50H$.

Hay a lo sumo una pieza que usa parte de $(-q,q]$. La llamamos central y su altura está entre $q$ y $4q$. Cada otra pieza verifica (1) de [180] con $m$ igual al menor tamaño de las bandas de la partición original que intervienen en ella, y $C_0$ según $B$. En efecto las alturas consecutivas están a razón entre $1/2$ y $2$, se conserva al menos una completa, y todas las filas de la pieza tienen módulo entre $m$ y $C_0m$ por construcción. Para cada etiqueta $d=m/K$ hay a lo sumo $C_B$ piezas por consulta. Si una pieza no central usa una fila de módulo $\le\delta K$, su etiqueta es $\le\delta$.

Con fallo de orden arbitrario se cumplen las siguientes condiciones simultáneamente en todas las consultas y sistemas, usando [167, (1)] y [168, (4)] en ventanas de grado adecuado.

* Cada consulta es viable y todos los cortes de sus óptimos y todas sus marcas están en $|t_*-r_*\ell_k|\le M w_k\Lambda^{1/3}$, para la correspondiente fila o nivel $r_*$ y tiempo físico $t_*$. Se usa la recta por las puntas de la consulta, a distancia $\le B w_k$ de la recta central. La pendiente efectiva por fila es comparable con $\ell$.
* En cualquier pieza central, para todas las posiciones de las puntas de módulo $\le 4M\Lambda^{1/3}$, se tiene para el residuo de [180, §1]
$$
             |Z_k|\le C_A\Lambda^{2/3}(q/K)^{1/3}
                                   = O_A(\Lambda^{-4/3}).         \tag{3}
$$
En efecto sólo la localización por anillo de [180, (1)] podría faltar. La prueba de [180, (3)] usa únicamente la altura de la banda y el rango de posiciones, de modo que se aplica directamente. Usamos $M\ge B+1$ fijado en la primera condición.

### 3. Localización de los cortes de la partición

Para una consulta con posiciones $x,y$ y una sucesión de posiciones en los cortes, definimos la energía como en [178] por
$$
                \sum_{l=1}^p
                     \frac{(e_l-e_{l-1})^2}{(i_l-i_{l-1})/k}
$$
con $i_0=i,i_p=j,e_0=x,e_p=y$. Cuando todas las posiciones tienen módulo $\le R$, $B\le R\le 4M\Lambda^{1/3}$, la suma de los valores óptimos normalizados entre esas puntas difiere de menos esa energía en módulo a lo sumo
$$
               C_B E_k(1,R)+C_A\Lambda^{-4/3},                   \tag{4}
$$
con $E_k$ de [180, §1] en cada sistema. Se usa (3) y el número de piezas por etiqueta. Los fallos de viabilidad se excluyen simultáneamente por [180, (3)] y (3) de esta nota. El valor de la consulta es al menos la suma a través de las posiciones de la recta entre sus puntas, cuya energía es $\le C_B'$, y para los cortes heredados de una trayectoria óptima hay igualdad con la suma a través de ellos.

Tomemos $R_0$ grande según $B$ y todos los $R=2^l R_0$, $l\ge0$, hasta el primer término $\ge M\Lambda^{1/3}$. Si en los cortes de una trayectoria óptima hay un módulo mayor que $R_0$, elegimos el primer $R$ que cubre todos sus módulos. Hay un corte que dista más de $R/2-B$ de $x$. Por Cauchy–Schwarz y la cota superior de $(j-i)/k$, la energía es $\ge c_B R^2$ para $R_0\ge4B$. Comparando con la recta en (4), se necesita para ese $R$
$$
                          E_k(1,R)\ge c'_B R^2                    \tag{5}
$$
si $R_0$ era suficientemente grande.

Si $J\ge\Lambda^2$, por [180, (2)] con $D=1$ y $C_1=4M$, en su evento de acierto la proporción de índices para los cuales (5) ocurre en alguno de los dos sistemas y algún nivel es a lo sumo
$$
                  C_A''\sum_{R=2^lR_0,\ l\ge0}
                \frac{(1+\log R)^{2/3}+R^{1/3}+1}{R^2}.
$$
Eligiendo $R_0$ suficientemente grande se hace $\le\xi/2$. La estimación de [180] se usó con parámetros independientes de $R_0$. Para $n$ grande el rango de radios incluye $R_0$.

### 4. Sustitución en ambos sentidos

Para los restantes índices, todos los cortes de las particiones elegidos en cualquier óptimo de cualquiera de los dos sistemas tienen módulo $\le R_0$. Si una pieza no usa ninguna fila de módulo $\le\delta K$, las marcas de la trayectoria óptima del primer sistema están en la parte común (1). Se mantienen. En las otras piezas usamos un óptimo del segundo sistema a través de los mismos cortes, concatenando en el sistema de destino sin marcas simultáneas en filas distintas. Los centros y los términos de energía son iguales. Con la misma construcción en el sentido opuesto obtenemos simultáneamente
$$
    \|Y_k-\widetilde Y_k\|_B
        \le C_B\left(E_k(\delta,R_0)+\widetilde E_k(\delta,R_0)\right)
                                               +C_A'\Lambda^{-4/3}.
                                                                    \tag{6}
$$
Para la pieza central se usó (3), y para las demás, la condición sobre sus etiquetas de §2. El último sumando se puede incluir también cuando la pieza central no aparece.

Con $J\ge C\Lambda^2$ la media del lado derecho, calculada sobre todos los índices, es por [180, (2)] a lo sumo
$$
     C_A'''\left(\delta^{1/3}(1+\log(R_0/\delta))^{2/3}
                        +(R_0/C)^{1/3}
                        +\delta^{1/9} C^{-2/3}\Lambda^{-4/9}
                        +\Lambda^{-4/3}\right).
$$
Las estimaciones de cada sistema se aplican con constantes independientes de las regiones conservadas. Por tanto, con $M,R_0$ ya fijados, podemos elegir $\delta$ suficientemente pequeño y $C$ suficientemente grande para hacer esa media $\le\xi^2/2$ para $n$ grande. Esto añade a lo sumo $\xi J/2$ excepciones con error $>\xi$. Se deduce (2), con suma de fallos de orden arbitrario tras ajustar los exponentes iniciales.

---

<a id="capitulo-182"></a>

## [182] Promedios de campos y compactos separados de la fila cero

Mejoramos la condición suficiente para el límite empírico de [172]. En compactos que no cruzan ni tocan el nivel del origen el costo se reduce más. En ambos resultados el origen es común en los relojes originales.

### 1. Dos condiciones suficientes

Usamos $\mu^f_{I_0}$ de [172, §1] y la notación de [170]. Sean $B\ge2$ y $F:C(\mathcal D_B)\to[-1,1]$ fija de constante de Lipschitz $\le1$. Para todo $A>0$ y $\eta>0$ hay $C$ según los parámetros fijos tal que, con fallo $O_A(n^{-A})$,
$$
             |\mu^f_{I_0}F-\mathbb E F(\mathcal L)|\le \eta
               \qquad\text{si}\qquad L\ge C K^{2/3}\Lambda^2.
                                                                    \tag{1}
$$
Para $0<\rho<1$ fijo pongamos
$$
     \mathcal D_{B,\rho}=\mathcal D_B
                             \cap(\{t\le-\rho\}\cup\{s\ge\rho\}).
$$
Con $F$ de la misma clase en las restricciones a $\mathcal D_{B,\rho}$ basta
$$
                           L\ge C K^{2/3}\Lambda                  \tag{2}
$$
con posible dependencia adicional de $C$ en $\rho$. En ambas afirmaciones los datos permitidos de la muestra y la simultaneidad son los de [172, §1]. La prueba fija puede depender del compacto, y el acierto puede depender de la prueba.

En particular, en una única realización de los relojes casi seguramente valen (2)–(3) de [172], para todos los datos de esa nota, bajo la condición más débil
$$
                         \frac{L}{K^{2/3}\log^2(2+n)}\to\infty .
                                                                    \tag{3}
$$
Para convergencia sobre compactos de $\{s<t<0\}\cup\{0<s<t\}$ basta un solo logaritmo en (3).

### 2. El compacto general

Tomamos los índices de cada intervalo de la muestra en clases de residuos módulo $\lceil K^{2/3}\rceil$. Su número de elementos $J$ es al menos $L/(4K^{2/3})$ en el rango indicado para $n$ grande. En cada clase usamos [181] con $2B$ y una precisión $0<\xi<1$ a fijar, conservando en cada copia exactamente la región de (1) de esa nota. Al interpolar sobre $\mathcal D_B$ basta el control de los vértices en $\mathcal D_{2B}$. Por tanto los promedios de $F$ en las interpolaciones canónicas y en las de las copias difieren en módulo a lo sumo en $3\xi$ salvo probabilidad $O_{A'}(n^{-A'})$ cuando $J\ge C_1\Lambda^2$. Fijamos $A'$ antes de aplicar [181] suficientemente grande para permitir las uniones polinómicas de [179, §3].

Ahora separamos los rangos en la clase módulo $\lceil C_2\Lambda^{1/3}\rceil$ para asegurar independencia de las copias en cada subclase por [181, §1]. En cada una hay al menos $c_2 J/\Lambda^{1/3}$ índices. Usando [171, (5)] con $x=C_3\Lambda$ para las pruebas acotadas, restando sus medias, todo promedio en las subclases difiere de su media a lo sumo en $\xi$ salvo probabilidad de orden arbitrario eligiendo $C_3$ grande y después $n$ grande. En efecto $J/\Lambda^{1/3}\ge C_1\Lambda^{5/3}$ y no se condicionó en la comparación de los originales y las copias. Las medias de las pruebas en las copias de un mismo índice son las canónicas, y difieren de $\mathbb E F(\mathcal L)$ en $o(1)$ por [172, (5)].

Se hacen las uniones finitas sobre las escalas $K$, intervalos, residuos, subclases y orígenes enteros en sus rangos polinómicos. El resultado para los promedios canónicos depende sólo de los relojes originales. Se usan [170, (4)] e interpolación para las selecciones permitidas, a costo $o(1)$ simultáneo. Se deduce (1) eligiendo inicialmente $5\xi<\eta$, y $C$ suficientemente grande después de las constantes de [181].

### 3. Una sola escala de filas lejos del origen

Para las interpolaciones en $\mathcal D_{B,\rho}$ trabajaremos sobre $\mathcal D_{2B,\rho/2}$ en los vértices. Las visitas canónicas de esa región en la dirección $k$ tienen $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$ con
$$
       j-i\ge k/(4B),\quad |i|,|j|\le(2B+1)k,\qquad
       \rho k/3\le|r|\le(2B+1)k\quad(i<r\le j).
$$
Tomemos $R_0$ suficientemente grande según $B,\rho$ y $R=2^lR_0$, $l\ge0$, hasta alcanzar por primera vez $C_{A'}\Lambda^{1/3}$. Para cada nivel conservamos los relojes de la dirección $k$ en
$$
           \rho k/3\le|r|\le(2B+1)k,\qquad
                            |t_*-r\ell_k|\le R w_k.                \tag{4}
$$
Se usa $t_*$ para tiempo físico relativo al origen. El evento malo en esa dirección y nivel es que para alguna consulta del dominio ampliado falte toda cadena en el tubo, o exista una cadena óptima entre las confinadas a (4) que use una marca con $|t_*-r\ell_k|> R w_k/2$. Esto se mide sólo con los relojes de (4) como en [176, §1].

Fijamos $C_{A'}$ suficientemente grande para que por [168, (4)] con fallo $O_{A'}(n^{-A'})$ todos los óptimos estén en el tubo del último nivel y haya viabilidad por [167]. En cada nivel la probabilidad del evento malo satisface
$$
                              \Pr(\mathrm{malo})\le C e^{-cR^3}.    \tag{5}
$$
En efecto se usa (4) de [176] para el campo sin restricciones en las posiciones $|x|,|y|\le R+2$, con error $\varepsilon R^2$, tiempos de módulo $\le 2B+3$ y separación entre $1/(4B)$ y $4B+5$. La misma prueba cubre estas constantes, pues la red sigue siendo de cardinal polinómico en $R$, las colas de $J$ de [87, §6] tienen constantes que dependen sólo del rango de duraciones y $R^3\le C\log k$. Aquí y sólo en esa referencia $J$ denota el paisaje con parábola sumada.

Si una cadena sale del radio $R/2$, se corta en la primera igualdad como en [176, §3], añadiendo $k$ filas al inicio y $k$ al final con las mismas posiciones de las puntas respectivas. Las dos posiciones en el corte tienen módulos $\ge R/2-1$ y las puntas originales módulos $\le 2B$. Los dos tramos extendidos tienen duraciones normalizadas entre $1$ y $4B+5$. Así el valor original centrado y escalado de esa cadena es a lo sumo
$$
             -2(R/2-1-2B)^2/(4B+5)+4\varepsilon R^2
                                                   +O(k^{-1/3}).
$$
El óptimo sin restringir tiene valor al menos $-64 B^3-\varepsilon R^2$. Eligiendo primero $\varepsilon$ pequeño y después $R_0$ grande se excluyen esas cadenas del óptimo. Por tanto el óptimo restringido existe y coincide con el no restringido, sin óptimos que usen marcas fuera del radio $R/2$. Esto prueba (5), sin usar los enlaces externos en el evento malo.

### 4. Frecuencia de las salidas

En una clase de $J$ índices como en §2, a nivel $R$ separamos sus rangos módulo $\lceil C_{\rho} R\rceil$, de modo que las regiones (4) sean disjuntas dentro de cada subclase por la distancia de sus rectas. Para $R_0$ grande, si $I$ indica un evento malo, (5) da
$$
                \mathbb E e^{c R^3 I/2}\le
                                  \exp(C'e^{-c R^3/2}).
$$
Aplicando independencia y Markov en cada subclase y sumando las cotas, con fallo de orden arbitrario el número de índices con un evento malo a nivel $R$ es a lo sumo
$$
               C'e^{-c R^3/2}J+C_{A'}'\Lambda/R^2 .
$$
Se hizo una unión polinómica sobre todos los datos enteros, incluyendo los radios de la lista geométrica. Al sumar en $R$ se obtiene una proporción a lo sumo $\xi$ tomando $R_0$ suficientemente grande y después $J\ge C''\Lambda$.

Para los restantes índices, en el acierto del último nivel, todo óptimo original está en el tubo de radio $R_0$. En efecto es óptimo en la restricción mayor y, al no darse el evento malo, cabe en la siguiente restricción de radio mitad, donde sigue siendo óptimo. Se repite hasta el primer nivel. Esto prueba igualdad de los valores en todas las consultas del dominio ampliado entre el campo original y el restringido al primer tubo.

Aplicamos el mismo argumento a una familia que conserva los originales en los primeros tubos y completa con relojes privados e independientes fuera de ellos para cada $k$. Los eventos de nivel $R$ siguen siendo independientes en las subclases indicadas, por la observación sobre restricciones disjuntas de [180, §1]. La comparación con las copias es por tanto exacta en el dominio ampliado salvo en una proporción $\le 2\xi$ de índices. Los promedios de pruebas de las interpolaciones cuestan a lo sumo $4\xi$ al pasar a las copias.

Las copias son independientes por rangos módulo $\lceil C_\rho R_0\rceil$, número ahora fijo. Por el mismo argumento de §2 los promedios concentrados dan la precisión requerida con fallo de orden arbitrario para $J\ge C'''\Lambda$ si la constante es suficientemente grande y $6\xi<\eta$. Se usan luego [170, (4)] y los promedios ponderados de clases, lo que demuestra la suficiencia de (2).

### 5. Convergencia casi segura

Se usan $A>1$, las pruebas numerables y el argumento de [172, §4]. En el segundo caso los compactos $\mathcal D_{B,1/B}$, $B$ entero grande, tienen interiores que agotan el dominio indicado, y se trabaja en sus ampliaciones con $B$ mayor. La interpolación y el cambio de unidades usan también el módulo de [172, (4)], deducido para todas las cajas y todos los $k$ sin ninguna condición sobre $L$. Así la cota de [172, (2)] se conserva con sus hipótesis de unidades y malla. Para la convergencia débil se mantienen las extensiones cualitativas de esa nota.
