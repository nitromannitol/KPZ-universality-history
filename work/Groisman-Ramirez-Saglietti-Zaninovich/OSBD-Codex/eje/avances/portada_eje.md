# Deposición balística unilateral cerca del eje

**Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape**

**Manuscrito de investigación · Tomo I · Revisión del 15 de diciembre de 2026**

## Resumen

Consideramos la deposición balística unilateral con relojes de Poisson independientes de tasa uno. Estudiamos la altura en la columna $k$ al tiempo $t$ cuando $k=t^{a+o(1)}$ para cualquier $0<a<1$ fijo. Con el centro dado por la forma física y escala $\sqrt t\,k^{-1/6}$, el límite puntual es Tracy–Widom GUE. El campo de todas las cajas reiniciadas converge al directed landscape uniformemente en compactos de tiempos estrictamente ordenados. En cada realización se admiten simultáneamente todos los perfiles comprendidos entre la semilla y el plano.

La prueba compara leyes de máximos contra datos en los dos extremos de una franja. Una comparación afín de las alturas elimina las dos contribuciones principales de una sustitución interior. Un argumento de puentes brownianos controla el resto con signo. La iteración resultante admite cualquier cota polinómica fija del número de filas en la duración por fila. Para la ley conjunta usamos [87], que construye un acoplamiento con tasa de potencia en dominios crecientes, mediante la reducción de varias entradas a un perfil común en los intervalos activos.

Calculamos además el primer término que distingue la forma física de la del modelo que permite omitir columnas. El coeficiente proviene de una cadena de Markov en dos coordenadas. Para identificarlo controlamos cuánto se puede ahorrar al reparar varias omisiones a la vez.

## Modelo y teorema principal

En la columna $i$ un reloj de Poisson de tasa uno actualiza
$$
                  h_i\ \leftarrow\ 1+\max(h_i,h_{i-1}).
$$
Los relojes son independientes, indexados por $\mathbb Z$, y están definidos en toda la recta de tiempo. En la caja de $(u,i)$ a $(v,j)$ usamos $i,\ldots,j$ y $[u,v)$. Al reiniciar se pone el vecino izquierdo externo a $-\infty$ y se asigna el perfil $G$ en orden desde $i$. Denotamos la última altura inmediatamente antes de $v$ por $B^{G,{\rm raw}}((u,i);(v,j))$. Los perfiles admisibles satisfacen
$$
             S=(0,-\infty,\ldots)\le G\le F=(0,0,\ldots).
$$
La altura a tiempo $t$ de la columna $k$ iniciando en $1$ se escribe $h_G(t,k)$. En una cadena que cambia de columna la marca pertenece a la columna de llegada.

**El centro.** Sea $K_d^0(0,V)$ el mayor número de marcas con tiempos estrictamente crecientes en $[0,V]$, columnas no decrecientes en $1,\ldots,d$ y al menos una visita a cada columna. Vale cero si no hay cadena de ese tipo. Para $\lambda>1$ definimos
$$
   g(\lambda)=\lim_{d\to\infty}\frac1d\mathbb E K_d^0(0,d\lambda),
   \qquad b_\lambda\in\partial^+ g(\lambda).
$$
El límite existe y es finito y cóncavo [56, (1)–(2)]. La pendiente de apoyo $b_\lambda$ puede ser la derivada derecha o cualquier elección determinista que cumpla $g(\mu)\le g(\lambda)+b_\lambda(\mu-\lambda)$ para todo $\mu>1$. Para $\lambda$ suficientemente grande $g(\lambda)$ es también la forma del perfil plano [60, (2)]. Se tiene $b_\lambda=1+\lambda^{-1/2}+o(\lambda^{-1/2})$ y $g(\lambda)-\lambda b_\lambda\sim\sqrt\lambda$ por [57, (2)]. En los límites se utilizan los valores completos de los centros. Hay una receta equivalente con dos medias a altura finita en [60, §1] y otra con alturas del plano en [66, §5].

**Teorema A. Una altura.** Sean $k\to\infty$ entero y $\ell=t/k\to\infty$, con $k\le\ell^\nu$ para algún $\nu\ge1$ fijo. Entonces
$$
               \frac{h_G(t,k)-k g(t/k)}{\sqrt t\,k^{-1/6}}
                       \ \Longrightarrow\ {\rm TW}_{\rm GUE}.    \tag{TW}
$$
En los mismos relojes la diferencia entre las alturas del plano y la semilla, dividida por esa escala, converge a cero en probabilidad. Esto permite cualquier elección medible de $G$, incluso según los relojes. La masa en $-\infty$ se desvanece.

**Teorema B. El campo.** Sean $K\to\infty$ real y $\ell=T/K\to\infty$, con $K\le\ell^\nu$ para algún $\nu\ge1$ fijo. Definamos
$$
 \begin{split}
    U&=\{(x,s;y,t)\in\mathbb R^4:s<t\},\\
    \tau&\sim 2\ell K^{2/3},\qquad
    \sigma\sim\sqrt\ell\,K^{1/3},\\
    \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
    \chi(x,s;y,t)&=K g(\ell)(t-s)+b_\ell\tau(y-x).
 \end{split}
$$
Se admiten escalas deterministas positivas con esos equivalentes. En cada índice se usan los mismos relojes para todas las cajas. Hay un acoplamiento con un directed landscape $\mathcal L$, en la normalización parabólica de [DOV, Def. 1.4], tal que para todo compacto $\mathcal C\subset U$,
$$
 \sup_{z=(x,s;y,t)\in\mathcal C}\ \sup_{S\le G\le F}
 \left|
     \frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi(z)}{\sigma}
            -\mathcal L(z)
 \right|\xrightarrow{\mathbb P}0.                               \tag{DL}
$$
Se permite un perfil diferente en cada evaluación. Una caja no admisible o un valor no finito da error infinito en (DL). Para toda selección medible de perfiles en los vértices de mallas deterministas de paso tendiente a cero, las interpolaciones multilineales del campo centrado y escalado convergen en ley en $C(U)$ para la topología uniforme sobre compactos. Se usa cero en los vértices no admisibles o no finitos. La demostración para el campo crudo se da en [58]–[59]. El capítulo [60] precisa el acoplamiento casi seguro por sucesión y el resultado en momentos con piso cero.

Si $K=T^{a+o(1)}$ y $0<a<1$ es fijo, entonces $\ell\to\infty$ y $\log K/\log\ell\to a/(1-a)$, de modo que se puede fijar $\nu$ para aplicar (DL). La misma cuenta con $k,t$ prueba el alcance de (TW). El argumento no da uniformidad en grados $\nu$ divergentes ni un resultado a pendiente temporal acotada.

## Tabla de alcances

| Objeto | Afirmación y ley de muestreo | Prueba |
|---|---|---|
| Centro | Forma por visitas, forma del plano y elección de pendiente de apoyo | [56, §3], [57, §§4–5], [60, §1] |
| Una altura | Ley GUE de Tracy–Widom para cualquier perfil admisible | [59, (3)] |
| Signo inferior | Visitas en todas las columnas del intervalo interior, en los relojes originales | [59, (4)–(6)] |
| Signo superior | Mejor sufijo en el intervalo exterior, con exclusión simultánea de omisiones grandes | [59, §§3–5] |
| Campo de visitas | Una ley conjunta para todos los rectángulos, con redondeo de filas y enlaces cortos | [87, (1)], [58, §§4–5] |
| Campo de OSBD | Ambos signos y ambos redondeos temporales, uniforme en compactos y perfiles | [59, (1)–(2) y §6] |
| Modos de convergencia | Casi segura en un acoplamiento por sucesión. En momentos con piso cero antes de centrar | [60, §§2–3] |

La comparación con la referencia browniana es de leyes. En particular (DL) no afirma que el libre de Poisson y OSBD en los mismos relojes tengan diferencia determinista a la escala de fluctuaciones. El control gráfico de perfiles y reinicios sí es simultáneo.
## Estructura de la demostración

**1. El problema de la acumulación.** En el modelo de [GRSZ, (2)] cada avance exige una marca. Si se obliga a visitar todas las columnas se obtiene un núcleo que se compone exactamente por máximo de sumas al partir las columnas en bloques consecutivos [44, (2)]. En franjas cortas se aproxima a la percolación de último paso browniana con deriva uno. En altura $m$ y pendiente temporal $\lambda$, las unidades de espacio y altura de la comparación son
$$
           w_m=2\lambda m^{2/3},\qquad s_m=\sqrt\lambda\,m^{1/3}.
$$
Si se divide una franja en $n$ partes iguales, un error de una unidad propia por parte puede costar $n^{2/3}$ unidades del total. La suma de errores absolutos impide iterar esta aproximación hasta alturas polinómicas de grado arbitrario.

**2. Qué se compara.** Para cada par de perfiles deterministas $f,g_0$ en las dos puntas se toma el máximo $M$ de $f(x)+D(x,y)+g_0(y)$ sobre los puntos $x,y$ de un compacto. El ensayo básico mide la diferencia de las esperanzas de $(M-z)_+$ en ambas leyes, uniformemente en $z$ y en los perfiles [29, (1)]. Tres ensayos adicionales controlan colas, supresión de alternativas en desventaja y separación de grupos ordenados [39, §1]. Para el núcleo real de visitas se usa un piso finito después de maximizar. Su retiro en los productos se justifica por viabilidad simultánea. El centro real posee dos coeficientes, una altura por fila y una pendiente en la duración.

**3. Una sustitución interior.** Al cambiar una pieza entre dos franjas brownianas se observa la suma de los perfiles que llegan a sus dos caras. En la vecindad de su máximo interesa la distancia de cada línea superior a los pisos que restringen su remuestreo. [30]–[31] dan el costo de una separación pequeña junto a un valor próximo al máximo. [35, §4] escoge la mayor ventana apta para un remuestreo sin fijar el sitio del máximo. La ley condicionada se reduce a dos puentes con pisos. En una ventana de radio $q$ en celdas, tras quitar los pisos, la suma y la diferencia de los dos puentes permiten una descomposición en tramos libres y series de contactos.

En la expansión de las dos leyes se marca la serie en la que se hace la sustitución. La parte principal del núcleo de transición matado tiene rango uno [33, (4)]. Por ello quedan dos cantidades a igualar, un escalar de contacto y su derivada en la inclinación de la diferencia de los puentes. [36, (7)–(10)] obtiene un ajuste afín común a partir de las simetrías de la hoja de Airy. Con las dos anulaciones, [34, (7)] acota el costo signado por posición fija por $C d q^{-5/2}$ multiplicado por un factor de las puntas, polilogarítmico en [35, (12)]. Aquí $d$ mide la distancia entre leyes. Salvo polilogaritmos, la integración en el nivel cuesta a lo sumo $\sqrt q$ y la probabilidad de seleccionar la ventana junto con el evento exterior de [35, (8)] es a lo sumo $q^2/N^4$ para escala vertical relativa $N$ [35, (9)–(10)]. [41] permite hacer la cuenta con los núcleos completos conservando el factor $d$.

**4. La iteración.** Se busca en un intervalo de longitud $R$ una cota básica $e_m R^p$ con $p=10000$, $e_m=\ell^{-1/500}m^\xi$ y $\xi=1/(2000\nu)$. Los exponentes se eligen con holgura. Para cada $\nu$ fijo, $e_m\le\ell^{-3/2000}$ hasta $m=\ell^\nu$. El orden lógico de cada paso se indica en [55, §3].

* [44] inicia los cuatro ensayos. Con hipótesis en alturas menores, [45]–[46] y [47, §2] dan momentos, localización de cortes y oscilaciones. [47, §3] identifica una salida por vez cuando ya vale (B) en esa franja. [48] controla cambios de la ventana de cortes incluso en diferencias de esperanzas.
* [52]–[54] obtienen el ensayo básico en un compacto fijo. Unas franjas brownianas intermedias permiten controlar los términos con varias sustituciones por compacidad en variación total de la ley de una salida [28]–[29]. Los extremos y los separadores se pagan con una estimación que sólo exige una cara larga [42]. El costo interior de una pieza principal en un producto de $r$ piezas comparables es proporcional a $r^{-1}$ en unidades del total, con las pérdidas explícitas de [53, (3)]. Al sumar se gana la razón $e_u/e_m\le n^{-\xi}$ de la altura $u$ de cada pieza a la altura $m$ del producto entero. La elección del tamaño de celda conserva una potencia estricta de esta ganancia [54, (6)].
* [43] y [50] controlan los centros en altura usando sólo dos medias en la altura actual. La comparación en pendiente sale de medias en ventanas superpuestas. [51] propaga el ensayo básico a diámetros grandes mediante pruebas de intervalo [38] en tubos separados. [49] recupera los tres ensayos adicionales. El orden de elección de todas las constantes, antes del límite en $\ell$, se fija en [55, §2].

**5. Del núcleo al campo.** Para comparar con la forma se permiten en [55] alturas de grado mayor que el solicitado. Al dejar crecer el número de bloques a pendiente dada se cuentan únicamente los bloques que superan cada nivel y sus posiciones ordenadas [57, (5)]. Para la identificación conjunta se usa directamente [87, (1)] con las escalas exactas de [58] y [59]. La ruta original de [58, §3] se conserva como antecedente. La objeción O91 afecta a la demostración citada de [DZ, Teo. 1.3]. Los capítulos 376 y 377 del tomo XX explican la reparación para los límites continuos. La prueba de grado fijo de [87] incluye las marcas de llegada y los dos extremos físicos.

## Resultados cuantitativos y diferencias entre perfiles

Las partes I a V preparan los teoremas A y B. El argumento conjunto se completa con [87, (1)] en la parte XI. Las partes VI a XI desarrollan las tasas y el control de los perfiles en los mismos relojes.

**Tasa puntual.** Sea $F_2$ la función de distribución de Tracy–Widom GUE. Con $\ell=t/k$, $1\le k\le\ell^\nu$, $\nu\ge1$ fijo, y para todo $0<\gamma<1/2$, se tiene
$$
 \sup_{v\in\mathbb R}
 \left|\Pr\!\left\{\frac{h_G(t,k)-k g(\ell)}
                              {\sqrt\ell\,k^{1/3}}\le v\right\}
                                      -F_2(v)\right|
                \le C_{\nu,\gamma}
                        \big(\ell^{-\gamma}+k^{-2/3}\big).
$$
La cota es uniforme en las selecciones medibles de $G$ [75, (1)]. Para las medias y los momentos de las partes positiva y negativa de la variable normalizada se aplica primero el piso cero en crudo. La tasa correspondiente es $O_{\nu,\gamma,p}(\ell^{-\gamma}+k^{-2/3})$ a cada orden fijo $p\ge1$ por [75, (2)]. La referencia usa un control de densidad para dos perfiles [63] y un control global de variación de la ley GUE en una altura [65]. La comparación escalar frente a la referencia conserva la tasa $O(\ell^{-\gamma})$ en máximos con dos perfiles de prueba arbitrarios en un compacto [79, (1)].

**Centro finito y curvatura.** En el límite puntual se puede sustituir $kg(\ell)$ por
$$
               \mathbb E h_F(t,k)
                        -\sqrt\ell\,k^{1/3}\mathbb E Z,
             \qquad Z\sim{\rm TW}_{\rm GUE},
$$
con la misma tasa. [66, §5] da además dos coeficientes para el campo a partir de dos medias del plano y la referencia de tamaño finito. [67, (1)] compara el defecto medio frente al libre de Poisson con la diferencia de formas. [64, (2)] acota el error del defecto de la tangente a distancias relativas que pueden decrecer como una potencia cualquiera de la pendiente temporal. En particular al sustraer en cada caja la forma de su propia duración el límite es $\mathcal L(x,s;y,t)+(y-x)^2/(t-s)$.

**Perfiles en los mismos relojes.** En un compacto, el costo de cambiar el perfil, la convención de puntas y aun los dos tiempos en $O(\log\ell)$ es $O(\log\ell)$ en unidades crudas con fallo menor que cualquier potencia prefijada [61]. Para $K=T^{a+o(1)}$, $0<a<1$ fijo, en una caja determinista del campo la probabilidad de que el plano supere a la semilla es $\ell^{-1+o(1)}$. En cambio en el compacto $\mathcal C_0=\{(x,s;x,s+1):0\le x,s\le1\}$,
$$
 \frac{1}{\log K}\sup_{z\in\mathcal C_0}
              \big(H^F(z)-H^S(z)\big)
           \xrightarrow{\mathbb P}\frac{5}{3\log((3+\sqrt5)/2)} .
$$
Aquí $H^G(z)$ denota la altura cruda en la caja de (DL) con piso cero. La demostración [69]–[70] usa una restricción sobre los tableaux de inserción de las marcas, el encuentro con una cadena de primeras llegadas y un segundo momento para reinicios superpuestos. El resultado también vale en compactos que contienen $\mathcal C_0$.


**Tasa del campo.** Escribamos $w_K=2\ell K^{2/3}$ y $s_K=\sqrt\ell K^{1/3}$. Supongamos
$$
               |\tau/w_K-1|+|\sigma/s_K-1|=O(\ell^{-1/2}).
$$
Para algún $\epsilon>0$ según $\nu$ y $R=K^\epsilon$, hay un acoplamiento para el cual el supremo de (DL) en $[-R,R]^4\cap\{t-s\ge1/R\}$ es a lo sumo $R^{-4}$ con probabilidad al menos $1-C R^{-100}$. Se incluyen perturbaciones de ambos tiempos físicos de tamaño $O(\log\ell)$ y todas las convenciones de puntas con el centro original [87, (1)]. La potencia no se optimiza.

| Objeto | Estimación empleada | Prueba |
|---|---|---|
| Leyes escalares | Comparación de medias y de distribuciones, con una punta fija y luego con dos perfiles | [72], [75], [79] |
| Núcleo browniano | Variación total en un cuadrado de radio $R$ de orden $O_\delta((1+R)^7 m^{-2/15+\delta})$ en el rango indicado | [80]–[82] |
| Varias entradas | Coincidencia local de incrementos en celdas marcadas y comparación de momentos mixtos | [84]–[85] |
| Una franja | Error de potencia en la norma uniforme en los dos argumentos, en un acoplamiento | [86, (1)–(2)] |
| Campo completo | Partición común y control de los dos extremos entre niveles de malla | [87, §§2–5] |

**Por qué hace falta otra comparación.** El ensayo (B) por sí solo no identifica el vector de valores de un núcleo con un dato distinto para cada salida. En [83]–[85] se sustituye una franja interior y se observan, en las filas exteriores, las celdas que podrían contener un máximo para cada par de puntas. Si dos pares marcan una misma celda, es improbable que sus perfiles de la izquierda tengan incrementos distintos allí. Para demostrarlo se detecta un contacto con la segunda línea en un sitio próximo al máximo, aplicando de nuevo [31]. Cuando los incrementos coinciden se los copia por celdas y se absorben las constantes de cada entrada en el perfil derecho correspondiente. Queda un ensayo con un solo par de perfiles.

En el evento de fallo sigue valiendo la comparación de la media condicional de cada coordenada. Al desarrollar hasta tercer orden una prueba suave del vector, la probabilidad de fallo se multiplica así por un factor del orden del segundo momento de la variación local. Esto permite sumar los cambios de franja y acoplar el campo entero sobre una malla creciente.

## El costo frente al libre

**Teorema C. Forma cerca del eje.** Sean $a_0(\ell)=\ell+2\sqrt\ell$, $\beta=1+\ell^{-1/2}$, $\xi=1/30000$ y
$$
              \kappa=\left(\frac{3+\sqrt5}{2}-\frac53+
                                      \frac{9\sqrt3}{4\pi}\right)^{-1}.
$$
Para $\ell\to\infty$ y $0<\xi'<\xi/2$, uniformemente en la elección de pendiente de apoyo,
$$
  a_0(\ell)-g(\ell)=\kappa/\ell+O(\ell^{-1-\xi}),\qquad
        b_\ell-\beta=O_{\xi'}(\ell^{-3/2-\xi'}).                \tag{F}
$$
La prueba combina una medición en los mismos relojes a altura finita con la comparación de medias. Sea $L$ la longitud máxima de una cadena de marcas en $m$ columnas y duración $m\ell$, permitiendo que falten columnas. Denotemos por $V$ y $H_G$ los valores de visitas y de OSBD con piso cero en esa caja determinista. Sea $\Sigma$ la suma de los costos de reparar los saltos aislados de tamaño dos de [97, §5] en la región de [99, §1], sobre una única cadena libre que retrasa los cruces.

| Alcance | Resultado | Prueba |
|---|---|---|
| $2\le m\le\ell^\nu$ | $\mathbb E(L-H_G)\asymp_\nu m/\ell+\ell^{-1/2}$ | [92, (1)], [94, (1)] |
| $\ell^{3/2}\le m\le\ell^2$ | $\mathbb E\Sigma=(\kappa+O(\ell^{-1/1000}))m/\ell$ | [96]–[99] |
| $\ell^{3/2}\le m\le\ell^{3/2+1/10000}$ | $\mathbb E\lvert L-V-\Sigma\rvert\le C(m/\ell)\ell^{-\xi}$ y lo mismo con $H_G$ en lugar de $V$ | [100]–[103] |
| Valor y pendiente | Paso de la caja finita a (F) por [67] y [72] y control de la pendiente por [64, (2)] | [103, §5], [104, §1] |

La posibilidad de cambiar de cadena para reparar muchas omisiones a la vez requiere una cota inferior para el costo total. Para cada reparación se buscan dos marcas comunes a los óptimos libre y de visitas, una de cada lado. Bajo el corte de déficit de [103, §4] y fuera de la excepción de [102], la ausencia de marcas comunes exige una separación entre dos competidoras. Se controla este evento junto con la omisión. Para los saltos restantes se certifica la pérdida entre las dos marcas y se cobra en ventanas disjuntas.

**Consecuencia para el centrado.** Mantenemos las hipótesis de (TW) y (DL). Si $k/t^{9/13}\to d<\infty$, al reemplazar el centro en (TW) por $t+2\sqrt{tk}$ el límite se traslada en $-\kappa d^{13/6}$. Si el cociente tiende a infinito, la altura así normalizada tiende a $-\infty$ en probabilidad. En (DL), si $K/T^{9/13}\to d<\infty$, reemplazar $g,b_\ell$ por $a_0,\beta$ agrega la deriva $-\kappa d^{13/6}(t-s)$. Las afirmaciones precisas y dos alternativas de centrado se dan en [104, §§2–4]. Los teoremas A y B no requieren (F).

## Convenciones de lectura

Los números entre corchetes identifican capítulos y conservan las claves de las notas de investigación. Las fórmulas y secciones tienen numeración local. Las discontinuidades de la lista corresponden a notas exploratorias que no se requieren para esta prueba. En los lemas condicionales se indican las hipótesis y en la aplicación se verifican para los núcleos concretos. Los nombres de los parámetros auxiliares son locales. En particular $K$ puede denotar factores polilogarítmicos en los cálculos intermedios y la escala de columnas en los teoremas del campo.

| Convención | Significado |
|---|---|
| Altura de una franja | Número de filas recorridas. En OSBD esas filas son columnas físicas. |
| Pendiente temporal | Duración física dividida por el número de filas. |
| $K^{\rm raw}$, $K^f$, $K^0$ | Visitas obligatorias con valor $-\infty$ en inviabilidad, con piso negativo o con piso cero, respectivamente. |
| $P$, $Q$ en la inducción | Ley browniana de referencia y ley de visitas normalizada en [44, (3)]. |
| $f\star D\star g_0$ | Máximo de la suma con ambos perfiles. Entre núcleos se maximiza sobre la coordenada común. |
| (B), (C), (U), (S) de [39] | Ensayos básico, de colas, de supresión y de separación. La letra (B) dentro de la inducción designa el ensayo básico. |
| Acoplamientos | En un producto independiente, fijar los demás factores conserva la ley del factor ensayado. Los acoplamientos preservan las marginales indicadas. Las elecciones adaptativas usan uniformidad simultánea o desintegración. |

**Lecturas complementarias.** En [105] se prueba una propiedad de rigidez de dos paisajes con incrementos conjuntamente independientes en intervalos disjuntos. En [106] se aplica a OSBD. Los capítulos [108]–[110] comparan los campos del libre y de OSBD centrados por sus propias formas en los mismos relojes, para $K\le\ell^\nu$, $\nu<3$. La cota de segundo momento de [109] permite dos perfiles de prueba arbitrarios.

En [111]–[112] se controla la cantidad de filas atravesadas rápidamente en cada cadena del libre, admitiendo un déficit respecto del máximo y extremos escogidos con los relojes. En particular, para toda cadena óptima el número de omisiones en un intervalo de $h$ filas tiene cota simultánea $C\log^p(2+\ell)(1+h/\ell)$, incluso en los bordes. El capítulo [113] obtiene las dos colas de las primeras partículas de Charlier y estimaciones de repulsión a partir de la diagonal de un semigrupo discreto.

## Bibliografía

* **[GRSZ]** Pablo Groisman, Alejandro F. Ramírez, Santiago Saglietti y Sebastián Zaninovich. [*GUE Fluctuations Near the Axis in One-Sided Ballistic Deposition*](https://arxiv.org/pdf/2504.15837v2), 2025. El modelo y los perfiles se fijan en §1, fórmula (2).
* **[BBO]** Philippe Biane, Philippe Bougerol y Neil O'Connell. [*Littelmann paths and Brownian paths*](https://arxiv.org/pdf/math/0403171v2), versión 2, 2005. El teorema 5.6 y la fórmula (5.2) se usan en [28, §1] para identificar la ley de las líneas ordenadas.
* **[DOV]** Duncan Dauvergne, Janosch Ortmann y Bálint Virág. [*The directed landscape*](https://arxiv.org/pdf/1812.00309v7), Acta Mathematica 229 (2022), 201–285. Se usa la numeración de la versión 7. En particular se utilizan los teoremas 1.3, 2.1, 2.3 y 2.5, los lemas 2.4, 3.6, 5.3, 7.1, 9.1, 9.3 y 10.3 y las proposiciones 2.7, 4.1, 9.2 y 10.6. Las estimaciones de la proposición 10.6 usadas aquí se deducen también de [87, §6] desde las hojas a tiempos fijos.
* **[DZ]** Duncan Dauvergne y Lingfu Zhang. [*Characterization of the directed landscape from the KPZ fixed point*](https://arxiv.org/pdf/2412.13032v3), versión 3, 2025. En [58, §3] se citan (2), (6) y el teorema 1.3. Para la conclusión conjunta se usa [87] por la reserva sobre la prueba de ese teorema. Las secciones 3 y 4 motivan la comparación de varias entradas en [83]–[86].
* **[SV]** Sourav Sarkar y Bálint Virág. [*Brownian absolute continuity of the KPZ fixed point with arbitrary initial condition*](https://arxiv.org/pdf/2002.08496v3), versión 3, 2020. Antecedente de la reducción a líneas finitas de [28], §§4–5 del artículo.
* **[MZ]** Sam McKeown y Xinyi Zhang. [*Near-the-Axis Universality in Last Passage Percolation*](https://arxiv.org/pdf/2509.25059v1), 2025. Antecedente sobre percolación de último paso cerca del eje.
* **[TW]** Craig A. Tracy y Harold Widom. [*Airy Kernel and Painlevé II*](https://arxiv.org/pdf/solv-int/9901004v2), versión 2, 2000. Se usa (24) en [63, §2].
* **[JM]** Iain M. Johnstone y Zongming Ma. [*Fast approach to the Tracy–Widom law at the edge of GOE and GUE*](https://arxiv.org/pdf/1110.0108v2), Annals of Applied Probability 22 (2012), 1962–1988. Se usan la Proposición 1 y las identidades (5), (14), (18)–(25) en [65].
* **[DS]** Duncan Dauvergne y Fardin Syed. [*Down-the-middle isometries for the Airy and KPZ sheets*](https://arxiv.org/pdf/2609.26902v1), 2026. El teorema 1.1 contiene la representación de [80]. Véanse también los lemas 4.9 y 4.10.
* **[Lan]** Benjamin Landon. [*Edge scaling limit of Dyson Brownian motion at equilibrium for general* $\beta\ge1$](https://arxiv.org/pdf/2009.11176v1), 2020. Antecedente del acoplamiento con ruidos comunes de [82, §2].
* **[EYY]** László Erdős, Horng-Tzer Yau y Jun Yin. [*Rigidity of Eigenvalues of Generalized Wigner Matrices*](https://arxiv.org/pdf/1007.4652v7), versión 7, 2011. La rigidez a tiempo fijo del teorema 2.2 se usa en [82, §2.1].
* **[Joh]** Kurt Johansson. [*Discrete orthogonal polynomial ensembles and the Plancherel measure*](https://arxiv.org/pdf/math/9906120v3), versión 3, 2004. La proposición 1.5 identifica la ley de la forma de una palabra uniforme poissonizada. En [113, §2] se incluye una derivación.
