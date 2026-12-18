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

## Índice de la demostración

### I. Perfiles brownianos y comparación de leyes

- [28 · Suavizado en variación total por una franja browniana](#capitulo-28)
- [29 · Cancelación de los términos con varias sustituciones separadas](#capitulo-29)
- [30 · Perfiles libres brownianos entre dos entradas estacionarias](#capitulo-30)
- [31 · Detección de la segunda línea cerca del máximo de dos perfiles](#capitulo-31)

### II. Contactos y sustituciones

- [33 · Factorización en el extremo interior de una franja de supervivencia](#capitulo-33)
- [34 · Leyes de contacto y un puente con una marca interior](#capitulo-34)
- [35 · Una inserción de alcance finito entre dos perfiles libres](#capitulo-35)
- [107 · Separación de cuadrados de la hoja por bisección de las filas](#capitulo-107)
- [36 · Calibración de los dos escalares de contacto](#capitulo-36)
- [38 · Probabilidad de intervalo para máximos con dos perfiles](#capitulo-38)
- [39 · Pruebas de distancia con supresiones y grupos separados](#capitulo-39)
- [41 · Primera variación sobre núcleos completos bajo las cuatro pruebas](#capitulo-41)
- [42 · Comparación con una sola cara larga](#capitulo-42)

### III. Centros, momentos y geometría de franjas

- [43 · Consistencia de los centros afines en pendiente y altura](#capitulo-43)
- [44 · Núcleos crudos y base de la inducción en ley](#capitulo-44)
- [45 · Momentos para la ley con visitas a partir de las comparaciones a alturas menores](#capitulo-45)
- [46 · Tubos de trayectorias y cortes próximos a un extremo](#capitulo-46)
- [47 · Regularidad de una franja y comparación cualitativa de perfiles](#capitulo-47)
- [48 · Ventanas de cortes para productos y para una sustitución](#capitulo-48)

### IV. Iteración en la altura

- [49 · Propagación de las tres pruebas con margen](#capitulo-49)
- [50 · Cierre de la comparación de centros a partir de dos medias](#capitulo-50)
- [51 · Propagación de la prueba básica en ventanas grandes](#capitulo-51)
- [52 · Productos con proporciones fijas y sustitución junto a un flanco largo](#capitulo-52)
- [53 · Calibración común y sustituciones interiores](#capitulo-53)
- [54 · El paso inductivo en un compacto fijo](#capitulo-54)
- [55 · Comparación en ley para toda altura polinómica en la pendiente](#capitulo-55)

### V. Forma, campo conjunto y transferencia a OSBD

- [56 · Forma de las visitas obligatorias y duraciones de media prescrita](#capitulo-56)
- [57 · Sustitución de los centros de caja por la forma y una recta de apoyo](#capitulo-57)
- [58 · Campo conjunto de visitas y extensión de la malla racional](#capitulo-58)
- [59 · Transferencia a OSBD, ambos perfiles extremos y todos los reinicios](#capitulo-59)
- [60 · El centro físico y el sentido de la convergencia](#capitulo-60)

### VI. Centros y estimaciones cuantitativas

- [61 · Costo logarítmico de los perfiles y de las convenciones de borde](#capitulo-61)
- [63 · Densidad uniforme para dos perfiles y probabilidad de una desviación inferior](#capitulo-63)
- [64 · Curvatura de la forma a distancias polinómicas y centrado por la duración de cada caja](#capitulo-64)
- [65 · Estimación global en la referencia GUE](#capitulo-65)
- [66 · Tasa puntual para OSBD y comparación cuantitativa con perfiles en dos extremos](#capitulo-66)
- [67 · El defecto medio frente al libre de Poisson](#capitulo-67)

### VII. Diferencias entre perfiles en los mismos relojes

- [69 · Colas de las diferencias de borde y permanencia de la elección inicial](#capitulo-69)
- [70 · Orden de las diferencias entre perfiles y constantes del máximo sobre reinicios](#capitulo-70)

### VIII. Aproximación escalar con tasa

- [71 · Aproximación fuerte elemental en una ventana polinómica](#capitulo-71)
- [72 · Casi media potencia en la comparación de esperanzas](#capitulo-72)
- [73 · Traslación vertical de una franja con una punta fija](#capitulo-73)
- [74 · Localización de cortes en una composición de dos leyes](#capitulo-74)
- [75 · Tasa de distribución con una punta fija](#capitulo-75)

### IX. Máximos con dos perfiles arbitrarios

- [76 · Traslación vertical de la hoja completa](#capitulo-76)
- [77 · Número de intervalos de salida cerca del máximo](#capitulo-77)
- [78 · Separación de los grupos de salidas](#capitulo-78)
- [79 · Tasa de distribución para dos perfiles variables](#capitulo-79)

### X. De la referencia browniana a la hoja de Airy

- [80 · Representación de la hoja por las líneas en dos semiejes](#capitulo-80)
- [81 · Conteo y brechas pequeñas en el borde GUE](#capitulo-81)
- [82 · Tasa en variación total hacia la hoja de Airy](#capitulo-82)

### XI. Acoplamiento simultáneo del campo

- [83 · Geometría de la sustitución para varias cajas](#capitulo-83)
- [84 · Coincidencia local de incrementos en las celdas activas](#capitulo-84)
- [85 · Reducción de una familia de máximos a un par de perfiles](#capitulo-85)
- [86 · Acoplamiento uniforme de una franja en sus dos argumentos](#capitulo-86)
- [87 · Tasa uniforme del campo en un dominio creciente](#capitulo-87)

### XII. Defecto físico y omisiones en el libre

- [89 · Omisión en una ventana que supera un umbral exterior](#capitulo-89)
- [90 · Costo de visitar todas las filas en los relojes del libre](#capitulo-90)
- [91 · Dos tableaux y el índice de un salto](#capitulo-91)
- [92 · Cota de la pérdida sin logaritmos](#capitulo-92)
- [93 · Una omisión forzada en tres filas](#capitulo-93)
- [94 · Minoración del defecto en los mismos relojes](#capitulo-94)

### XIII. La ley local de una omisión

- [96 · Ley armónica del costo en una terna](#capitulo-96)
- [97 · Llegadas de la canónica y datos exteriores en una transición rápida](#capitulo-97)
- [98 · Incrementos en filas y en tiempo cerca de un corte óptimo](#capitulo-98)
- [99 · Masa de las llegadas con dos empates](#capitulo-99)

### XIV. Ahorro colectivo y primer coeficiente

- [100 · Listas de cortes y casi empates en dos celdas alejadas](#capitulo-100)
- [101 · Precio de una omisión y de un casi empate fuera de su banda](#capitulo-101)
- [102 · Separación de dos cadenas sin marcas comunes en una franja corta](#capitulo-102)
- [103 · Ahorro colectivo y coeficiente de la forma cerca del eje](#capitulo-103)
- [104 · Umbral del centrado libre y primer término explícito](#capitulo-104)

### XV. Campos en los mismos relojes

- [105 · Rigidez por orden entre dos paisajes dirigidos](#capitulo-105)
- [106 · Identificación del límite conjunto en los mismos relojes](#capitulo-106)
- [108 · Error condicional al cambiar una franja intermedia](#capitulo-108)
- [109 · Segundo momento con dos perfiles y los mismos relojes](#capitulo-109)
- [110 · Dos campos centrados en los mismos relojes](#capitulo-110)

### XVI. Dispersión y colas de Charlier

- [111 · Ventanas múltiples con un presupuesto global de pérdida](#capitulo-111)
- [112 · Dispersión de pasos rápidos en todas las cadenas casi óptimas](#capitulo-112)
- [113 · Colas uniformes de las partículas extremas de Charlier](#capitulo-113)

---

<a id="capitulo-28"></a>

## [28] Suavizado en variación total por una franja browniana

Se prueba la compacidad de las leyes de perfiles de salida, incluida la altura absoluta. Se usa como referencia LPP browniano de un número finito de filas que tiende a infinito. La estimación es cualitativa, uniforme para ventanas transversales de tamaño acotado en las coordenadas propias de la franja.

### 1. Enunciado y entradas

Sean $B_1,\ldots,B_m$ brownianos estándar independientes de dos lados. Con la convención de [DOV] sea $L_m^B(u,v)$ el máximo de la suma de incrementos de esos caminos de tiempo $u$ a $v$, recorriendo las líneas $m,m-1,\ldots,1$ en ese orden, con saltos a la siguiente línea a tiempos no decrecientes. Escribimos
$$
  P_m(x,y)=m^{1/6}\left[L_m^B(2xm^{-1/3},1+2ym^{-1/3})
                -2\sqrt m-2(y-x)m^{1/6}\right].                  \tag{1}
$$
En compactos fijos de $x,y$ los tiempos están ordenados para $m$ grande. Por escalamiento browniano esto equivale a tiempos $2\lambda m^{2/3}x,\lambda m+2\lambda m^{2/3}y$, centro $2m\sqrt\lambda+2\sqrt\lambda\,m^{2/3}(y-x)$ y divisor $\sqrt\lambda\,m^{1/3}$. Para añadir deriva uno se resta también la duración. El factor dos en las coordenadas de (1) armoniza la ley con la convención del paisaje.

Para intervalos compactos no vacíos $I,J$ y un perfil $f:I\to[-\infty,\infty)$ semicontinuo superior con $\max_I f$ finito, denotemos
$$
          (f\star P_m)(y)=\max_{x\in I}\{f(x)+P_m(x,y)\},
                           \qquad y\in J .
$$
Tomamos la ley de esta función en $C(J)$, con la norma uniforme. Para un perfil aleatorio independiente de la franja basta usar la ley de su hipógrafo, con la altura compactificada, y la mezcla correspondiente. Dos perfiles que dan los mismos supremos contra funciones continuas son equivalentes para este paso.

**Teorema.** Si $m\to\infty$ y $\max_I f_m$ es una familia tensa de variables reales, con $f_m$ independiente de la franja, las leyes de $f_m\star P_m$ son relativamente compactas en **variación total**. En particular, si los hipógrafos de $f_m$ convergen en ley al de $f$ con máximo finito, entonces
$$
    \mathcal L(f_m\star P_m)\longrightarrow
                   \mathcal L(f\star\mathcal S)
                     \qquad\text{en variación total},             \tag{2}
$$
donde $\mathcal S(x,y)=\mathcal L_{\rm DL}(x,0;y,1)$ es una hoja de Airy independiente de $f$. La letra $\mathcal L$ sin subíndice en (2) denota ley. También vale la afirmación al invertir la franja y usar entradas por su otro lado. La conclusión se refiere a un perfil de entrada a la vez.

**Referencias.** En esta nota [DOV] es [D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309v7). Se usan los siguientes resultados de LPP browniano como entradas.

* La transformación $W$ a líneas ordenadas desde el origen y la preservación de todos los máximos de la línea $m$ a la $1$ para tiempos de entrada no negativos [DOV, Prop. 4.1]. Para la ley de las líneas usamos [BBO, Teo. 5.6 y (5.2)]. Partiendo de cero, el mapa de [DOV, (17)] sobre un par resta a la primera coordenada el mínimo acumulado de la diferencia y suma ese mínimo a la segunda. Es el operador de Pitman para la raíz $e_i-e_{i+1}$ en la cámara decreciente. La composición reducida de [DOV, (18)] corresponde a la permutación que invierte el orden. Por [BBO] el resultado es el proceso browniano matado en la frontera y transformado en el sentido de Doob por $h(x)=\prod_{i<j}(x_i-x_j)$, con entrada desde el origen. Si se trabaja en el hiperplano de suma cero se agrega la componente diagonal independiente, invariante por todos los operadores. Así se evita la incompatibilidad de signos entre los puntos iniciales $i\epsilon$ y el orden decreciente en la descripción de [DOV, §2.3, p. 14]. En una ventana interior sus primeras $k$ líneas, dadas las demás y el exterior, son puentes brownianos condicionados a estar ordenados por encima de la siguiente. Esto también se obtiene por la propiedad de Markov de los movimientos matados y su transformación por Vandermonde, cuyos factores terminales desaparecen al fijar las dos puntas. Para el punto de entrada común se aplica esta descripción lejos del tiempo inicial, donde los estados ya están en el interior.
* La convergencia de las líneas ordenadas en la escala de [DOV, Teo. 2.1] al conjunto de líneas de Airy parabólicas, con separación estricta. La convergencia de (1) en ley, uniformemente en compactos, a $\mathcal S$ [DOV, Teo. 1.3 y §8]. Para el factor dos en el término lineal se usa directamente el Teo. 1.3.
* El control de los tiempos de salto en la representación ordenada, [DOV, Lema 7.1, (47)]. Para $x>0$ y $y$ fijos, la última trayectoria óptima, al recorrerla desde $2xm^{-1/3}$ a $1+2ym^{-1/3}$, ha entrado en las primeras $k$ líneas antes de $1+2a m^{-1/3}$, $a<y$ fijo, con probabilidad que tiende a uno al tomar primero $m\to\infty$ y luego $k\to\infty$. En efecto el tiempo de salto de $k+1$ a $k$ en las coordenadas de [DOV, (47)] tiene término principal $-\sqrt{k/(2x)}$ con resto $o(\sqrt k)$ en el orden de límites de [DOV, (32)]. La conclusión de entrada anterior a un umbral fijo vale con cualquiera de los factores numéricos fijos de normalización del tiempo de salto. La monotonía de los tiempos de salto en ambos extremos [DOV, Lema 3.6 y §7] da el uso uniforme que se precisa abajo.

La reducción a un número finito de líneas se relaciona con la prueba de continuidad absoluta de [S. Sarkar y B. Virág, *Brownian absolute continuity of the KPZ fixed point with arbitrary initial condition*, §§4–5](https://arxiv.org/pdf/2002.08496v3). Damos el argumento adicional de compacidad en variación total incluyendo la altura y las entradas variables.

### 2. Una cantidad fija de líneas

Sean $a<b_0<b_1<b$, un entero $k$ fijo y $c_1\ge\cdots\ge c_k$ con $c_1$ real, admitiendo $-\infty$ en una cola. Para incrementos $W_i$ desde cero en $a$ definimos, omitiendo líneas de entrada $-\infty$,
$$
 X_i(t)=\max_{i\le j\le k}
    \big\{c_j+W[(a,j)\to(t,i)]\big\}.
$$
Las líneas omitidas no modifican las demás. Si $r$ es el último índice de valor inicial finito,
$$
 X_r=c_r+W_r,\qquad
 X_i(t)=W_i(t)+\max\{c_i,\sup_{a\le u\le t}(X_{i+1}(u)-W_i(u))\}.
                                                                    \tag{3}
$$
El perfil que interesa es $X_1$ sobre $[b_0,b_1]$.

Tomemos $W_i(t)=Z_i(t)-Z_i(a)$, con $Z_i$ puentes de varianza dos entre $p_i,q_i$ en $[a,b]$, condicionados a su orden estricto por encima de un piso continuo $F$. Se supone $p_1>\cdots>p_k>F(a)$ y $q_1>\cdots>q_k>F(b)$. Entonces la ley del perfil en $[b_0,b_1]$ es continua en variación total al variar $p,q,F,c$, con la norma uniforme en $F$, convergencia usual de $p,q$ y de $c_1$, y extendida en $c_i$, $i>1$.

#### Densidad de los caminos conductores

Las distribuciones de los incrementos $W$ en $[a,b_1]$ tienen densidades continuas en $L^1$ en los parámetros $p,q,F$, respecto de $k$ movimientos brownianos independientes de varianza dos. Sin el condicionamiento, la densidad es
$$
      \prod_i\frac{\phi_{b-b_1}(q_i-p_i-W_i(b_1))}
                         {\phi_{b-a}(q_i-p_i)}
$$
con $\phi_t$ la densidad normal de varianza $2t$. Se multiplica por el indicador de orden y piso en $[a,b_1]$, por la probabilidad de orden y piso en los puentes restantes, y se divide por la probabilidad de aceptación de los puentes completos. Esa probabilidad es positiva por soporte pleno entre puntas estrictas, eligiendo curvas separadas que superen el piso. Las igualdades de mínimo cero para las diferencias y la distancia al piso tienen probabilidad cero. Para comprobarlo se cubre el interior por intervalos cerrados estrictamente interiores, en cada uno de los cuales se puede separar en el puente un coeficiente gaussiano no degenerado con función igual a uno en el intervalo y cero en los extremos. Basta la proyección sobre una función lineal a trozos en el espacio de Cameron–Martin. Para un mínimo interior cero del intervalo completo, en alguna de esas ventanas el mínimo es cero, lo que es nulo condicionalmente a las demás componentes. En puntas internas fijas basta la densidad gaussiana. Con este argumento y los mismos puentes centrados para la parte restante se obtiene la continuidad por convergencia dominada, pues los denominadores están separados de cero localmente.

#### Sincronización después del inicio

Fijada una ley de los incrementos de densidad $L^1$, tomemos $c^{(n)}\to c$. Podemos retirar las entradas que tienden a $-\infty$ de todos los cálculos de $X_1$ con error de probabilidad que tiende a cero. En efecto el aporte de cualquier camino de las $k$ líneas está acotado en módulo por $2k\max_i\|W_i\|_\infty$. Quedan $r$ entradas finitas, y mirando los mismos incrementos todas las funciones $X_i^{(n)}, X_i$ distan a lo sumo $\epsilon_n=\max_{i\le r}|c_i^{(n)}-c_i|$.

Con la ley de Wiener, para $a<u<b_0$ fijo se tiene $X_i(u)>X_{i+1}(u)$ casi seguramente para $i<r$. En efecto $X_{i+1}=W_{i+1}+A$ con $A$ no decreciente. Se precisa que $A$ sea constante inmediatamente antes de $u$. Esto se cumple para $i+1=r$, y al subir se conserva por continuidad y separación estricta en (3). Si $X_i(u)=X_{i+1}(u)$ el máximo de $W_{i+1}-W_i$ en algún intervalo de extremo derecho $u$ se alcanzaría en ese extremo, lo que tiene probabilidad cero por oscilación browniana, usando extremos izquierdos racionales. Se ha probado la separación por inducción también bajo cualquier densidad $L^1$.

Para $0<d<b_0-u$ sumemos a $W_i$ para $i\le r$ una rampa nula hasta $u$, lineal en $[u,u+d]$ y constante después, con incremento
$$
                  X_i(u)-X_i^{(n)}(u).
$$
Denotemos esta transformación por $T_n$. Depende del pasado hasta $u$ y el módulo de la amplitud está acotado por $\epsilon_n$. Su efecto sobre la ley de Wiener en variación total es $O_k(\epsilon_n/\sqrt d)$, condicionando al pasado y cambiando sólo el vector gaussiano de los incrementos en el tramo. También $\|(T_n)_*(G\,d\mathbb W)-G\,d\mathbb W\|_{\rm TV}\to0$ para $d$ fijo y toda densidad $G\in L^1(\mathbb W)$. En efecto se aproxima $G$ en $L^1$ por una función continua acotada, se usa $T_nW\to W$ uniformemente y la estimación en la ley de Wiener.

Con probabilidad tan próxima a uno como se quiera bajo $G\,d\mathbb W$, eligiendo $d$ pequeño y luego $n$ grande, todas las separaciones del sistema de $c$ superan $5\epsilon_n$ en $[u,u+d]$. Esto se sigue de la separación en $u$ y continuidad, con el caso $r=1$ inmediato. En ese tramo los incrementos de los $X_i$ son los de $W_i$ porque no hay contacto. También para el sistema de $c^{(n)}$ con $T_nW$ basta sumar los incrementos a los valores de $X_i^{(n)}(u)$. Esos candidatos distan de los primeros en $\le\epsilon_n$ por interpolación y conservan el orden estricto. Al final de la rampa los dos vectores coinciden exactamente y los incrementos futuros son los mismos. La recursión (3) los conserva iguales hasta $b_1$. Tomando primero $n\to\infty$ y luego $d\downarrow0$ se obtiene la convergencia en variación total del perfil de salida. La continuidad en $L^1$ ya probada permite cambiar simultáneamente los demás parámetros por el triángulo.

### 3. Paso al número creciente de filas

Trasladando ambos argumentos en (1) por una constante fija, podemos suponer $I\subset(0,\infty)$, por estacionariedad de los incrementos originales. Elijamos $a<b_0\le\inf J\le\sup J\le b_1<b$, con $b_0<b_1$. Se trabaja con la representación $W B$ de [DOV]. Escribamos $A_i^{(m)}$ para las líneas de esa representación en las coordenadas
$$
 A_i^{(m)}(y)=m^{1/6}\big[(W B)_i(1+2ym^{-1/3})
                         -2\sqrt m-2ym^{1/6}\big].
$$
Las varianzas de los puentes son dos. Para $i=1,\ldots,k$ sea $c_i$ el máximo hasta el punto de coordenada $a$ en la línea $i$, con el perfil $f_m$, en las mismas unidades del núcleo (1). Es decir se sustituye $y$ por $a$, la llegada a $1$ por la llegada a $i$ y el ambiente por $W B$. Las $c_i$ son decrecientes en sentido débil por la posibilidad de subir líneas sin tomar duración al final. Sólo dependen de los datos hasta la coordenada $a$ y del perfil. Además
$$
          c_1=(f_m\star P_m)(a).
$$
Esta variable es tensa, porque su diferencia con $\max_I f_m$ está acotada por $\sup_{x\in I}|P_m(x,a)|$ y los núcleos convergen en ley uniformemente sobre compactos.

Si la trayectoria derecha de $(\max I,\max J)$ ya ha entrado en las primeras $k$ líneas en $a$, lo mismo ocurre para todas las trayectorias derechas de $I\times J$ por monotonía. En este evento, al partir en la coordenada $a$, el perfil buscado es en todo $J$ exactamente el de (3) con datos $c_1,\ldots,c_k$ e incrementos de $A_i^{(m)}$ desde $a$. Los términos lineales del centrado se suman al partir. La probabilidad de fallo tiene límite superior arbitrariamente pequeño al tomar $k$ fijo suficientemente grande, por [DOV, §7] en el alcance indicado en §1. Se aproxima por el perfil de $k$ líneas definido en **todo** el espacio de probabilidad. No se condiciona a que las trayectorias hayan entrado.

Con $k$ así fijo y $m>k$ se revela la entrada, las líneas inferiores y los tramos exteriores de las primeras $k$ líneas. La ley condicional en $[a,b]$ está dada por los puentes de §2 con $F=A_{k+1}^{(m)}$, $p_i=A_i^{(m)}(a)$, $q_i=A_i^{(m)}(b)$. El conjunto de parámetros aleatorios $(p,q,F,c)$ es tenso en el dominio de continuidad de §2. En efecto, los datos de líneas son tensos por [DOV, Teo. 2.1], y las brechas en los extremos de los puentes, incluida la de la última línea con su piso, están separadas de cero con probabilidad arbitrariamente alta al elegir el umbral pequeño. Para $c$ basta la tensión de $c_1$ y la compactificación por abajo de las demás entradas.

Así, por §2, salvo una masa arbitrariamente pequeña, la ley condicional del perfil truncado a $k$ líneas pertenece a un compacto en variación total. Las mezclas de un compacto de probabilidades forman una familia totalmente acotada en esa norma. En efecto se aproxima el compacto por una red finita y se usa el simplex de mezclas de esa red. Se puede reemplazar la parte de parámetros fuera del compacto por una sola ley con error a lo sumo su masa en la convención $\sup_E|\mu(E)-\nu(E)|$. Finalmente el fallo de entrada se acota por acoplamiento con la salida original. Eligiendo todas las precisiones para una tolerancia arbitraria y usando completitud se obtiene la compacidad relativa enunciada.

Si los hipógrafos convergen en ley, la independencia y la convergencia de (1) dan la convergencia débil de la salida a $f\star\mathcal S$. Para ver la continuidad determinista usada aquí, se aproxima por una sucesión de puntos del hipógrafo cada maximizador del límite para la cota inferior. Para la superior se extrae una subsucesión de maximizadores y se usa la inclusión de sus límites en el hipógrafo. El límite es finito por la hipótesis en el máximo y la compacidad. El módulo de continuidad de los núcleos en $y$ domina el de las salidas. Por tanto se obtiene la norma uniforme. La unicidad del límite débil y la compacidad relativa en variación total prueban (2). La inversión del tiempo, signo de los caminos e índices de filas lleva la ley al mismo problema con argumentos $(-y,-x)$.

**Cambio de escala.** Vale la misma compacidad para $a_m P_m(x/a_m^2,y/a_m^2)$, $0<c\le a_m\le C$ determinista. Se extrae una subsucesión con $a_m\to a_*>0$ y se repite la prueba. Se traslada $I$ al semieje positivo en las coordenadas comunes. Los puntos de entrada y salida para el uso de [DOV, §7] están en compactos fijos y se elige el punto extremo que domina a todos por monotonía. El umbral de entrada se toma antes de todos los $a/a_m^2$. Las líneas reescaladas $a_m A_i^{(m)}(y/a_m^2)$ conservan la varianza dos de sus puentes y convergen débilmente con las mismas propiedades de separación. Para la compacidad en variación total es relevante esa igualdad de varianzas. Sin ella, reparametrizar en tiempo una familia de leyes brownianas puede cambiar la variación cuadrática y producir singularidad.

### 4. Alcance

Se obtuvo compacidad en variación total para una salida en una ventana compacta fija, incluso con perfiles de entrada al azar independientes, con la condición de tensión de su altura máxima. Ninguna estimación cuantitativa en el ancho de ventana o en $m$ se desprende de la prueba. El suavizado permite tratar dos sustituciones separadas en una comparación de leyes. La aplicación precisa se da en [29, §2] y [52, §2].

---

<a id="capitulo-29"></a>

## [29] Cancelación de los términos con varias sustituciones separadas

Aplicamos [28] a productos de leyes. Se trabaja en ventanas de cortes compactas fijas y con un número fijo de factores. El término con una sola sustitución queda separado. La distancia usada es una seminorma sobre diferencias de leyes. No se presupone que identifique la ley conjunta de todos los valores de un núcleo.

### 1. Medición de las leyes

Para un intervalo compacto $I$ sea $\mathcal U(I)$ el espacio de perfiles semicontinuos superiores $f:I\to[-\infty,\infty)$ con $\max f$ real, con la estructura de Borel de sus hipógrafos compactificados. Se toman núcleos $D$ en $I\times J$, semicontinuos superiores a valores **reales** acotados, con $\mathbb E\|D\|_\infty<\infty$. Para cada núcleo aleatorio usamos su ley, y las composiciones de leyes usan factores independientes. La operación $\star$ es composición por máximo de la suma en la coordenada común. También se escribe $f\star D\star g$ para el escalar obtenido al maximizar sobre $I\times J$ con los dos perfiles. Se pueden usar intervalos reducidos a un punto. Los perfiles resultantes de aplicar un núcleo son de nuevo semicontinuos superiores por maximización compacta. Las operaciones son medibles para las leyes consideradas. En efecto el valor máximo con una de las variables en un subintervalo cerrado es semicontinuo superior en los datos al restringirse a conjuntos de cotas superiores comunes. Se extraen maximizadores y se usan los hipógrafos. Esas evaluaciones en intervalos de puntas en un denso numerable, incluidas las puntas del dominio, bastan para la medibilidad del hipógrafo resultante. Las cotas se retiran por unión numerable. En estas estructuras de Borel se puede restringir a núcleos acotados por hipótesis o usar la condición sobre el ínfimo detectada en un denso por semicontinuidad superior.

Para dos leyes $Q,P$ de esos núcleos, con $S=Q-P$, sea
$$
 \begin{split}
 \langle f,S,g;b\rangle
   &=\int (f\star D\star g-b)_+\, S(dD),\\
 \|S\|_{\rm max}
   &=\sup_{f\in\mathcal U(I),\,g\in\mathcal U(J),\,b\in\mathbb R}
                               |\langle f,S,g;b\rangle|.
 \end{split}                                                       \tag{1}
$$
Emplearemos las mismas expresiones para productos con factores signados por expansión multilineal. El funcional equivale a usar el máximo con $b$ en lugar de la parte positiva, porque la masa total es cero. Es finito y a lo sumo $\mathbb E\|D-D'\|_\infty$ para cualquier acoplamiento de los dos núcleos. Poner factores de probabilidad independientes a izquierda y derecha de $S$ sólo puede disminuir (1), por condicionamiento. Esta propiedad se refiere a unidades de altura **comunes**. Transformar una diferencia en unidades que son $c$ veces mayores multiplica la cota por $1/c$. Se permiten también las traslaciones deterministas de los perfiles.

La finitud de los núcleos es deliberada. Para $K$ con valores $-\infty$ en inviabilidad y $P$ viable en un punto, si $K$ tiene allí una probabilidad positiva de inviabilidad y primer momento positivo finito, (1) puede ser infinita tomando $b\to-\infty$ y perfiles de un solo punto en ambos extremos. En una aplicación con truncamiento se deben justificar la fidelidad del recorte y los fallos que puede producir al componer.

### 2. La variación total después de un factor libre

Tomamos una sucesión de leyes $Q_j,P_j$ en $I\times J$ y un factor independiente $R_j$ de $J$ a $K$, donde $I,J,K$ son compactos fijos. Para evitar confusión con una altura, sólo en esta nota $K$ designa un intervalo. Los $R_j$ son las franjas brownianas de [28, (1)] o su cambio de escala final, de alturas que tienden a infinito, con factores de escala acotados por arriba y separados de cero. Se supone
$$
 d_j=\|Q_j-P_j\|_{\rm max}\longrightarrow0,\qquad
                  \|P_j\|_\infty\quad\text{tensa}.                \tag{2}
$$
En la segunda condición se toma la norma de un núcleo de ley $P_j$. Se omite esta distinción en los productos. Entonces
$$
 \omega_j=\sup_{f\in\mathcal U(I)}
       \big\|\operatorname{Ley}(f\star Q_j\star R_j)
             -\operatorname{Ley}(f\star P_j\star R_j)\big\|_{\rm var}
            \longrightarrow0.                                    \tag{3}
$$
La norma $\|\cdot\|_{\rm var}$ es la masa total en módulo, dos veces el supremo sobre eventos para diferencias de probabilidades. Se compara en $C(K)$, pues aplicar $R_j$ produce una función continua. No se exige una tasa en (3).

En efecto por invariancia de la variación total al trasladar ambas salidas se puede fijar $\max f=0$. Consideremos cualquier sucesión $f_j$ con esa normalización. Por (2) los máximos de $f_j\star P_j$ son tensos, al estar acotados en módulo por $\|P_j\|_\infty$. Los de $f_j\star Q_j$ también son tensos. Para ver esto y el uso posterior, dos variables $X,Y$ con diferencias de esperanzas de $(\cdot-b)_+$ acotadas por $d$ para todo $b$ satisfacen
$$
     \Pr(X>b+u)\le \Pr(Y>b)+2d/u\qquad (u>0),                      \tag{4}
$$
y lo mismo con los papeles invertidos. Se resta el ensayo con $b+u$ del de $b$ y se divide por $u$. Para los máximos se usa $g=0$.

Por [28] ambas familias de leyes después de $R_j$ son relativamente compactas en variación total. Tomando una subsucesión con límites simultáneos basta ver que los límites coinciden. Para todo $g\in\mathcal U(K)$ se condiciona en $R_j$ en el funcional positivo de (1), con perfil derecho $R_j\star g$. Resulta una diferencia de esperanzas acotada por $d_j$ entre las pruebas de los dos escalares de salida maximizados contra $g$. Por (4) y la continuidad de maximizar contra $g$ en la norma uniforme, los límites tienen idéntica ley escalar para cada $g$. Basta aquí tomar $g$ de soporte finito. Dadas coordenadas $y_i$ y umbrales $u_i$, se toma $g(y_i)=-u_i$ y $-\infty$ fuera. El hecho de que el máximo sea $\le0$ da la función de distribución conjunta. Las evaluaciones numerables determinan la ley en $C(K)$. Esto demuestra la igualdad, luego (3) por el argumento de sucesiones. Se puede invertir la dirección de lectura por [28].

### 3. Expansión en productos con separadores

Sea una lista de $n$ pares $P_i,Q_i$, $S_i=Q_i-P_i$, y franjas independientes $R_i$ después de cada posición $i<n$. Se permiten más factores de probabilidad antes de la primera posición y después de la última. Se usan las mismas ventanas compactas en todas las composiciones que se comparan y los mismos separadores. Pongamos $d_i=\|S_i\|_{\rm max}$ y $\omega_i$ como en (3) para $S_i\star R_i$. Para $1\le i_1<\cdots<i_r\le n$, en el término del producto que usa $S_i$ en esas posiciones y $P_i$ en las demás se tiene
$$
       \left\|\cdots\star S_{i_1}\star\cdots
                       \star S_{i_r}\star\cdots\right\|_{\rm max}
             \le d_{i_r}\prod_{p=1}^{r-1}\omega_{i_p}.             \tag{5}
$$
Se entiende incluido el factor $R_i$ después de cada posición $i<n$.

En efecto se empieza con el perfil izquierdo fijo y se propaga su ley por los factores. Cada factor de probabilidad contrae la variación total de una medida signada. Un par $S_i\star R_i$ la multiplica a lo sumo por $\omega_i$, por (3) como definición del supremo sobre la entrada de la transición signada. Se itera hasta el factor anterior al último $S_{i_r}$. En el otro lado se fijan todos los factores de probabilidad restantes. Para cada uno de los perfiles recibidos de la izquierda basta la cota $d_{i_r}$ por (1), y se integra contra la medida signada. La cuenta es de esperanzas en la expansión del producto, no una hipótesis de independencia entre los perfiles seleccionados por un máximo.

En particular la diferencia de los productos de $Q_i$ y de $P_i$ menos la suma de los términos con **una única** sustitución tiene seminorma a lo sumo
$$
       \sum_{i=1}^n d_i
             \left(\prod_{j<i}(1+\omega_j)-1\right).              \tag{6}
$$
Con $n$ fijo y (2) en cada posición, esto es $o(1)\sum_i d_i$ por (3). No se necesitan derivadas ni regularidad de las diferencias de leyes en el tamaño del error. El factor $o(1)$ se usa únicamente con el número de posiciones y las ventanas fijos.

### 4. Precio de introducir los separadores

Supongamos que en vez de $R_i$ hay factores independientes $U_i$ en el producto objetivo, con las mismas ventanas. Por (1) y telescopado, reemplazarlos por los $R_i$ cuesta a lo sumo
$$
                 \sum_{i<n}\|U_i-R_i\|_{\rm max}.                 \tag{7}
$$
Se trata de cambiar los separadores en **un** producto de probabilidad. Si se cambian en los dos productos que se restan, la cota por el triángulo es el doble. En particular si miden $\delta m$ filas con escala de altura $\delta^{1/3}s_m$ y se dispusiera de una cota $D$ en sus unidades, el costo sería $\le (n-1)\delta^{1/3}s_m D$ en las unidades sin dividir por $s_m$. Esta implicación exige esa cota para las ventanas **efectivas**, que pueden ser grandes en unidades de $\delta m$. En [52, §3] se controla el costo al disminuir $\delta$ usando un único flanco largo hasta una punta, con las fracciones y el orden de límites allí indicados. La estimación se aplica también a bordes adyacentes que se hayan reunido en un solo separador libre, siempre que no haya un corte restringido dentro de la franja reunida que impida identificar su producto con [28].

El término de una única sustitución requiere otra estimación. Los capítulos [30]–[36] desarrollan las herramientas de puentes y contactos. Los capítulos [41]–[42] tratan las sustituciones entre dos franjas largas o junto a una sola, respectivamente.

---

<a id="capitulo-30"></a>

## [30] Perfiles libres brownianos entre dos entradas estacionarias

Se trabaja en los ambientes de referencia de [28], independientes a izquierda y derecha de una posible inserción. La estimación es uniforme en el perfil de entrada en un compacto y se toma primero el límite de número de filas en la franja. El segundo parámetro permitirá hacer grande el cociente de escalas.

### 1. Convenciones y conclusión

Sean $P_m$ de [28, (1)], $N\ge 2$ un parámetro, $\Lambda=\log(2+N)$ y $K$ factores acotados por $C\Lambda^C$ que pueden cambiar con los datos fijados. Todos los compactos transversales, incluidas las ventanas en las que se harán ensayos, están en $[-K_0,K_0]$ con $K_0$ uno de esos polilogaritmos fijado. Primero se fija $N$ y se toma $m$ suficientemente grande según $N$, luego se hace $N\to\infty$. Una excepción arbitraria significa que para cada $A>0$ se pueden ajustar constantes para tener probabilidad $\le C_A N^{-A}$ en ese orden. El factor $K$ en las estimaciones puede depender de $A$, sin depender de $m$. Los movimientos brownianos en la variable transversal normalizada tienen varianza dos por unidad.

Para $X,Y$ funciones en un intervalo, escribimos $X\preceq Y$ si $Y-X$ es no decreciente. Sea $A_1$ el perfil de una entrada puntual en $x_0$ y sea $H=f\star P_m$ para un perfil con máximo real y soporte a su derecha en el compacto, como en [28]. Se usa un mismo ambiente para estas dos salidas. Si hay dos franjas, las entradas en conjunto son independientes del par de ambientes y de los auxiliares, como en [31, §1]. Se puede condicionar en ambas entradas. No basta que cada entrada sea independiente de su propia franja por separado. Existe en un espacio ampliado un par de perfiles $L,U$ tal que, salvo excepción arbitraria, simultáneamente en las elecciones de las entradas y en el intervalo de salida,
$$
                         L\preceq A_1\preceq H\preceq U.           \tag{1}
$$
En ley de incrementos el par es
$$
 \begin{split}
       L&=W_-,\quad U=W_-+J,\quad
       J(z)=\sup_{v\le z}(W_+(v)-W_-(v)),
 \end{split}                                                       \tag{2}
$$
con $W_-,W_+$ movimientos de dos lados independientes de derivas $-D,D$, $D=K\ge1$. El perfil $U$ es browniano de deriva $D$ en ley de incrementos. Dado $z$ determinista, el pasado de incrementos de $U$ hasta $z$ es independiente de
$$
       J(z)-W_+(z)+W_-(z)
        \quad\text{y de los dos procesos de incrementos futuros de }W_-,W_+.
                                                                    \tag{3}
$$
La primera variable de (3) es exponencial de parámetro $D$ e independiente de los incrementos futuros. La independencia conjunta se refiere al par de representación (2), que se puede usar para los sucesos de $L,U$ aunque se haya construido el acoplamiento (1) por otra representación.

En particular un segundo ambiente independiente invertido, con perfil $C$ de entrada por la derecha, admite dos movimientos independientes $B^-,B^+$ desde cero, de deriva $-D'$ y varianza dos, $D'=K$, tales que, salvo excepción arbitraria,
$$
         C(z-u)-C(z)\ge B^-(u),\qquad
         C(z+u)-C(z)\ge B^+(u)                                    \tag{4}
$$
en cuanto los puntos indicados están en la ventana. Se toman, invirtiendo la coordenada si hace falta, el pasado de $U$ y el futuro de $L$ de la segunda cara. Esos dos movimientos son independientes de todo el ambiente de la primera. En (4) se fija $z$ de antemano.

### 2. La identidad de dos caminos

Usamos aquí movimientos de varianza común $v$ en tiempo sin normalizar. Para $B,X$ independientes de dos lados y derivas $\mu>\nu$, pongamos
$$
 J(t)=\sup_{s\le t}(B(s)-X(s)),\qquad U=X+J,\quad R=B-J.
$$
Entonces $U,R$ en ley de incrementos son independientes de las mismas varianzas y derivas $\mu,\nu$ respectivamente. El pasado de ambos hasta $t$ es independiente de $G(t)=J(t)-B(t)+X(t)$, de ley exponencial de parámetro $(\mu-\nu)/v$. También es independiente junto con $G(t)$ de los incrementos futuros de $B,X$.

He aquí una prueba por reversibilidad de la reflexión en cero. Sea $Z=B-X$ de deriva $d=\mu-\nu$ y varianza $2v$. Las diferencias hacia atrás de $Z$ tienen deriva $-d$, por lo que el supremo que define $G$ tiene la ley indicada por el cálculo de primera llegada con la martingala exponencial de parámetro $d/v$. $G$ es estacionario y evoluciona según $dG=-dZ+dJ$, con incremento de regulador sólo en cero. Es reversible respecto de esa ley. Para justificarlo, su generador es $v\partial_{xx}-d\partial_x$ con borde de Neumann por Itô, simétrico al integrar por partes contra la densidad exponencial. Para funciones suaves de soporte compacto y derivada cero en el origen esto identifica el semigrupo reversible. En detalle, para cada $\alpha>0$ y función suave de soporte compacto se resuelve $(\alpha-v\partial_{xx}+d\partial_x)u=f$ en la semirrecta con $u'(0)=0$ y decaimiento al infinito. Se puede resolver primero en toda la recta con una extensión de $f$ y la solución fundamental hecha de las dos exponenciales de raíces de $v r^2-dr-\alpha=0$ que decaen a cada lado, y añadir en la semirrecta la solución homogénea que decae para ajustar la derivada. Itô con descuento da el resolvente del proceso. Integrar por partes entre dos soluciones da la simetría del resolvente, y por unicidad de la transformada de Laplace la del semigrupo. Esto da la reversibilidad de las distribuciones conjuntas estacionarias.

El regulador se recupera de $G$ por tiempo local. En un intervalo $[s,t]$,
$$
                 J(t)-J(s)=
       \lim_{\epsilon\downarrow0}\frac{v}{\epsilon}
                 \int_s^t{\bf1}_{0\le G(u)<\epsilon}\,du
$$
en probabilidad por Tanaka y ocupación. Se usa la mitad del tiempo local derecho y que el tiempo de Lebesgue en cero es nulo. Esta fórmula es invariante al invertir el intervalo. En el proceso revertido el ruido reconstruido desde $t$ a duración $u$ es
$$
   G(t)-G(t-u)+J(t)-J(t-u)
       =(U-R)(t)-(U-R)(t-u).
$$
Por reversibilidad tiene ley de incrementos de $Z$ hacia adelante y es independiente de $G(t)$. El proceso de incrementos de $B+X=U+R$ es independiente del de $Z$ y de los reguladores, y tiene varianza $2v$. Sumar y restar los dos movimientos prueba las afirmaciones en cualquier semieje pasado y por tanto en toda la recta. La independencia de los futuros originales se sigue de la construcción con el pasado. Las constantes de origen carecen de efecto en los incrementos.

### 3. Una pareja estacionaria

Para un movimiento conductor $X$ y una entrada $B$ de deriva mayor denotemos por $\mathscr D(B,X)$ y $\mathscr R(B,X)$ los procesos $U,R$ de §2. El primero es la actualización por una fila libre. Si $B_+,B_-,X$ tienen derivas estrictamente decrecientes y son independientes de igual varianza, el par de entradas $B_-,\mathscr D(B_+,B_-)$ conserva su ley conjunta de incrementos al actualizarse por una misma fila $X$.

En efecto para $R=\mathscr R(B_-,X)$, $V=\mathscr D(B_-,X)$ se tiene
$$
 \mathscr D(\mathscr D(B_+,B_-),X)
             =\mathscr D(\mathscr D(B_+,R),V).
$$
El máximo de dos caminos consecutivos $B_-,X$ en **todo** intervalo $[s,t]$ coincide con el de $R,V$. Si $J$ de esa pareja no aumenta en $[s,t]$, ambas parejas tienen los mismos incrementos. Si aumenta, $\max_{[s,t]}(B_--X)=J(t)$ y $\max_{[s,t]}(R-V)=-J(s)$ por continuidad al llegar por primera vez al nivel $J(s)$ antes de superarlo. Al sumar el incremento terminal y restar el valor inicial de la primera fila se obtiene la igualdad. Se usa esta identidad en el supremo sobre $s\le t$, con la entrada $B_+(s)$. Por §2, $V,R$ tienen incrementos independientes y $\mathscr D(B_+,R)$ tiene los incrementos requeridos e independientes de $V$. Cualquier constante aleatoria aditiva en un conductor se cancela y en una entrada se traslada a la salida. Esto demuestra la invariancia del par. Al iterar por las $m$ filas las siguientes siguen independientes. Así se obtiene (2)–(3) al normalizar, con $v=2$ y diferencia de derivas $2D$.

### 4. Localización de las entradas y orden de perfiles

En las unidades originales de [28, (1)] elegimos las derivas de $B_\pm$ como $\sqrt m\pm D m^{1/6}/2$, ambas positivas para $m$ suficientemente grande según $N$. En (1) de [28] esto corresponde a entradas de derivas $\pm D$ una vez centradas, de varianza dos. Para cada una de las dos entradas estacionarias por separado, en un punto de salida $y$ de la ventana se maximiza sobre $x\le y+m^{1/3}/2$ la suma
$$
    W(x)+\eta x+P_m(x,y),\qquad \eta=\pm D,
$$
con $W$ de varianza dos y deriva cero, independiente de la franja. La expresión de $P_m$ en [28] tiene sentido hasta el límite indicado. Sea $d=x-y$, $t=1-2d m^{-1/3}$. La forma normalizada del libre es
$$
       -m^{2/3}(1-\sqrt t)^2=-\frac{4d^2}{(1+\sqrt t)^2}.
$$
Tomamos $D$ una potencia suficientemente grande de $\Lambda$, en particular $D\ge 100(1+K_0)$. Los factores constantes se ajustan según la potencia de fallo.

Si $\eta=D$ se descartan todos los $x\le K_0$ y si $\eta=-D$ todos los $x\ge -K_0$. Para verlo restamos $W(y)+\eta y$. En el punto de comparación $x=y+\eta/2$, para $m$ grande la contribución determinista es $\ge D^2/5$. El error browniano y el del libre en ese punto suman en módulo $\le D^2/50$ salvo excepción arbitraria por [DOV, Teo. 2.5] y escalamiento. Para el máximo sobre el lado a descartar se usa [DOV, Prop. 2.7], por inversión de tiempo y líneas, de modo que el libre en función de $t$ es la primera línea desde origen común. Salvo excepción arbitraria se acota el exceso sobre la forma simultáneamente por
$$
 C\sqrt t\left[\Lambda^2+
      \log^{2/3}(1+m^{1/3}|\log t|)\right]\quad(t>0).
$$
El incremento de $W$ está acotado por $C\sqrt{1+|d|}(\Lambda+\log(2+|d|))$ por reflexión y unión diádica. En $1/2\le t\le2$ el logaritmo del libre es a lo sumo $C\log(2+|d|)$ y la forma es $\le-cd^2$. En el lado a descartar se tiene $\eta d\le2D K_0$. Los errores se absorben en $cd^2/2+D^2/50$ tomando $D$ suficientemente grande. Cuando $t\notin[1/2,2]$, la penalización es $\ge c m^{2/3}(1+t)$ en módulo y absorbe todos los términos, incluido el lineal, para $m$ grande según $N$. Para $0<t<1/2$ se usa que $\sqrt t\log^{2/3}(1+|\log t|)$ está acotada. El caso $t=0$ es inmediato. Así los supremos son finitos, se alcanzan y los puntos prohibidos no ganan.

Por la desigualdad cuadrangular de LPP libre las entradas extremas que maximizan son no decrecientes en $y$, como se deduce cruzando dos trayectorias con orden inverso de los extremos. Por tanto para el perfil de deriva $-D$ se hace el ensayo en la salida más a la derecha y para $D$ en la más a la izquierda. Esto basta simultáneamente en el intervalo. Para comparar dos perfiles en $y_1<y_2$, si la entrada que maximiza el primero en $y_2$ está a la izquierda de la del segundo en $y_1$, esa misma desigualdad implica la comparación de incrementos. En los casos anteriores la entrada más tardía es también admisible para la salida más temprana de la comparación, y la otra entrada se puede prolongar. Se obtiene (1) para cualquier perfil, sin unión sobre sus valores. Las dos entradas originales de la pareja estacionaria sólo requieren sus propias leyes marginales e independencia del ambiente en este paso.

### 5. Dos ensayos locales

En estas unidades, para $N^{-B}\le r\le1$ con $B$ fijo y $z$ determinista con márgenes de al menos uno, se tiene
$$
 \Pr\{(H+C)(z)\ge\sup_{[z-1,z+1]}(H+C)-K_1r\}
                  \le K r^2 .                                    \tag{5}
$$
En efecto $H$ domina en incrementos desde $z$ hacia ambos lados dos movimientos independientes de derivas $-D$, como en (4), independientes a su vez de los de $C$. A cada lado la probabilidad de que su suma no supere $K_1r$ en $[0,1]$ es $\le K r$ por reflexión con deriva. Alternativamente se condiciona al valor terminal y se usa $1-e^{-2a(a-b)/v}\le 2a(a-b)/v$ para un puente de varianza $v$ a $b<a$ bajo el nivel $a$. Las excepciones se piden de orden menor que $r^2$.

Para otro ensayo sea $B^-$ un movimiento **independiente del ambiente y de los auxiliares de la primera cara**, con las entradas prefijadas, de varianza dos y deriva en $[-K_2,0]$ que corre desde cero hacia la izquierda. Si $z+T$ sigue en la ventana y $0<T\le K_2 r^2$,
$$
 \begin{split}
 &\Pr\left\{
 \sup_{0\le u\le1}[H(z-u)-H(z)+B^-(u)]\le K_1 r,\
               (H-A_1)(z+T)>(H-A_1)(z)\right\}
                                      \le K r^2 .
 \end{split} \tag{6}
$$
En el ensayo pasado se reemplaza $H$ por $U$ para una condición necesaria. Por (1) la variación futura requiere $U-L$ no constante. En (2) implica que el supremo de los incrementos de $W_+-W_-$ en $[z,z+T]$ supera la brecha exponencial de (3). La probabilidad es $\le D(C\sqrt T+2DT)$ por la media del supremo y la independencia, y este ensayo es independiente de los incrementos pasados de $U$. El primer ensayo con $U$ cuesta $K r$ por la misma reflexión de (5). Esto prueba (6), sin condicionar a la validez de la comparación. Se agregan los fallos de (1). En particular si en (4) se usa $B^-$, el movimiento opuesto $B^+$ queda independiente del suceso del lado izquierdo de (6).

Las potencias ocultas en $K_1,K_2$ se fijan antes de los ensayos. Estas cotas no dicen que el aumento en (6) sea independiente de las alturas futuras de $H$. Para aprovechar una condición en el futuro sobre ese perfil se necesita una estimación adicional.

---

<a id="capitulo-31"></a>

## [31] Detección de la segunda línea cerca del máximo de dos perfiles

La entrada en cada franja puede ser un perfil arbitrario en un compacto. Se controla la cercanía de la primera línea a las restricciones que impedirían remuestrearla como un puente.

### 1. El evento

Usamos las unidades y el orden de límites de [30, §1]. Las dos franjas libres brownianas son independientes. Se admiten distintas cantidades de filas suficientemente grandes según $N$, con la normalización de [28, (1)] en cada una. Los compactos se fijan en las coordenadas comunes. Los perfiles de entrada son deterministas, o bien independientes de los dos ambientes, con máximo real y soporte en los compactos. Se permiten las dependencias entre las entradas, condicionando en ambas. Sea $H$ el perfil de salida de la primera franja y $C$ el de la segunda en dirección opuesta. Se toma un punto determinista $z$ de margen al menos dos. Para $N^{-B}\le r\le1$ con $B$ fijado y factores $K_i$ polilogarítmicos, se define
$$
  \mathcal M_r(z)=\{(H+C)(z)\ge\sup_{[z-1,z+1]}(H+C)-K_1r\}.
$$

En la primera franja se traslada el origen de la transformación $W$ de [28] a la entrada $x_0$ situada a la izquierda de todas las entradas permitidas. Se trasladan los dos argumentos por igual. Sean $A_i$ las líneas ordenadas y centradas como en [28, §3], en esas coordenadas, y $X_i(u)$ el máximo en la representación ordenada con el perfil de entrada dado, terminando en el punto $u$ de la línea $i$. El centrado usa el mismo término afín para todas las líneas. Entonces $A_1$ es la salida de la entrada puntual $x_0$ de altura cero y $X_1=H$. Sólo se usa la preservación de los máximos con llegada a la primera línea. Los $X_i$ son continuos en la ventana, que está entera después de los tiempos de entrada. En dicha ventana
$$
  X_i\ge X_{i+1},\qquad X_i-A_i\ \text{es no decreciente},
$$
y, para $v\ge u$,
$$
  (H-A_1)(v)=\max\left\{(H-A_1)(u),\
                \sup_{u\le s\le v}\big(X_2(s)-A_1(s)\big)\right\}.
                                                                    \tag{1}
$$
Es la recursión de los últimos saltos. Escribimos
$$
                 g=A_1(z)-A_2(z),\qquad h=H(z)-X_2(z).
$$

**Proposición.** Se tiene
$$
        \Pr\{\mathcal M_r(z),\ \min(g,h)\le K_2 r\}\le K r^4.     \tag{2}
$$
Las constantes son uniformes en los perfiles indicados y el punto determinista. La afirmación simétrica se usa para $C$ tras invertir la coordenada. En la demostración sustitúyase la tolerancia en ambos eventos por $\rho=K_3 r$ con $K_3\ge\max(K_1,K_2,1)$ fijado. Si cualquier potencia fija del logaritmo por $r$ es mayor que una constante en algún paso, se puede usar la cota uno con $K$ mayor en (2) para esos parámetros.

### 2. Regularidad y puentes auxiliares

#### 2.1. Las primeras dos líneas

Se tiene $\Pr(g\le b)\le C b^3$ para $0<b\le1$ en el orden de límites indicado. Además, para un número polinómico en $N$ de intervalos deterministas de longitudes $0<t\le 2$ en la ventana, las oscilaciones de $A_1,A_2$ en cada uno son $\le K\sqrt t$ salvo excepción arbitraria.

Damos detalles de ambas entradas. Por [28, §1] y [BBO, Teo. 5.6] la ley de las líneas sin centrar es la del movimiento browniano sin intersecciones desde cero. Se puede usar su realización por los valores propios decrecientes de un browniano hermitiano, con entradas diagonales de varianza uno y componentes real e imaginaria fuera de la diagonal de varianza $1/2$. En efecto en espectro simple la fórmula de perturbación de una matriz hermitiana da para el valor propio $\lambda_i$ martingala de varianza uno y deriva $\sum_{j\ne i}1/(\lambda_i-\lambda_j)$, con covariaciones cruzadas cero. La primera derivada es la diagonal en la base propia y el término de segundo orden suma los cuadrados de los coeficientes no diagonales divididos por las diferencias. Por invariancia unitaria resulta el generador de la transformación de los movimientos matados por el Vandermonde armónico. Este último es armónico por alternancia y grado, y la transformación es conservativa por detención y momentos gaussianos. La unicidad en el interior por localización de la ecuación, y la ausencia de colisiones de la ley transformada, identifican las leyes desde estados estrictos. Se pasa al origen común por continuidad de los valores propios al sumar una diagonal de datos iniciales que tiende a cero.

En tiempo uno la densidad conjunta de los valores propios es proporcional a $\Delta(x)^2\exp(-\sum_i x_i^2/2)$ en la cámara. Esto se ve también haciendo tender a cero las puntas iniciales en la densidad de transición de la transformación, el determinante de gaussianas por el cociente de Vandermondes. Al extraer el factor cuadrático de la primera brecha, la densidad restante es logcóncava, pues los demás factores de diferencias positivas lo son en la cámara. Por marginalización, la brecha en unidades $m^{-1/6}$ tiene densidad $x^2 F(x)$ en $x>0$ con $F$ logcóncava. Por [DOV, Teo. 2.1] hay $0<a<b_0<\infty$ fijos con masa $\ge1/2$ en $[a,b_0]$ para $m$ grande. En algún $y$ de ese intervalo se tiene $F(y)\ge c>0$. Si $0<x<a/2$ y $F(x)>1$, la logconcavidad da $F((1-s)x+sy)\ge c' F(x)^{1/2}$ para $1/4\le s\le1/2$. Integrar la densidad en ese tramo acota $F(x)$ por una constante. Resulta la cota cúbica. La varianza temporal en el punto $z$ es $1+O(K_0m^{-1/3})$ y se absorbe por escalamiento. La densidad $x^2F(x)$ también es logcóncava y sus colas lo son por integración. La tensión y la masa en un compacto dan una cola superior exponencial uniforme usando dos cuantiles separados en probabilidad. Con [DOV, Teo. 2.5] se tiene por tanto en tiempo uno $|\lambda_i-2\sqrt m|\le K m^{-1/6}$ para $i\le2$ salvo excepción arbitraria.

Para los incrementos, sean $M_1,M_2$ matrices independientes de la ley a tiempo uno, $M(\theta)=M_1\cos\theta+M_2\sin\theta$. El par de matrices en tiempos $s<t$ cerca de uno tiene la ley de $\sqrt s M_1,\sqrt t M(\theta)$ con $\cos\theta=\sqrt{s/t}$. Los valores propios de $M(\theta)$ son Lipschitz en $\theta$ en cada realización, y para ángulo fijo su derivada es normal estándar porque $M'(\theta)$ es independiente de $M(\theta)$. Por Jensen aplicado a la integral de la derivada, el incremento tiene cola subgaussiana a escala $\theta\le C\sqrt{t-s}$. La parte que viene de cambiar $\sqrt s$ a $\sqrt t$ se centra por $2\sqrt m(\sqrt t-\sqrt s)$ y se acota con las colas puntuales anteriores. En las coordenadas de $A_i$, restar la tangente en uno en lugar de esa secante cuesta $\le C(1+K_0)|u-v|$ para puntos $u,v$ de la ventana. Se obtiene en distancia $l\le2$ una cota de incremento $C(\Lambda+j)^C\sqrt l$ con fallo $\le C\exp(-c C'(\Lambda+j))$ de constante $C'$ arbitraria ajustando el umbral. Ensayando los $2^j$ incrementos de longitud $2^{-j}t$ y sumando en $j$ se deduce la oscilación requerida. Este argumento sólo usa dos tiempos a la vez.

#### 2.2. Tres puentes con dos ya ordenados

Se usarán movimientos y puentes de varianza dos. Para un intervalo de longitud $l$ y tres puentes independientes de puntas ordenadas, condicionar los dos inferiores al orden y exigir además quedar por debajo del tercero cuesta a lo sumo
$$
          C(D_0 D_1/l)^2                                       \tag{3}
$$
en probabilidad, con $D_0,D_1$ los diámetros inicial y final. En caso de puntas desordenadas para la prueba el costo es cero. Para la fórmula se divide el determinante triple de reflexión por el del par y la transición del tercero, se trasladan las primeras alturas a cero, y se sacan los factores gaussianos comunes. Con puntas iniciales $0<a<b$ y finales $y_1<y_2<y_3$ queda el cociente
$$
  \frac{\Delta_{23}G-\Delta_{23}F\,\Delta_{12}G/\Delta_{12}F}
       {G(y_3)},\qquad F(y)=e^{ay/(2l)},\quad G(y)=e^{by/(2l)} .
$$
Aquí $\Delta_{ij}F=F(y_j)-F(y_i)$. Las dos razones de diferencias de $G$ y $F$ son promedios de $G'/F'$ en sus respectivos intervalos. La diferencia entre los promedios se acota por $D_1 (b/a)((b-a)/(2l))e^{(b-a)y_3/(2l)}$. Usar $\Delta_{23}F\le D_1(a/(2l))F(y_3)$ da (3). Las coincidencias se pueden tomar por límite cuando se parta de dos líneas de Dyson desde origen común.

Si el par se condiciona además por un piso inferior continuo, la cota sigue siendo válida. El evento de techo es decreciente en el par, y el piso creciente. La misma asociación permite quitar el piso para cualquier funcional decreciente acotado y medible del par.

Para justificarla, se fijan primero tiempos interiores de una malla finita y se penaliza el desorden en cada uno por $\exp(-M(x_2-x_1)_+)$, con $x_1$ la línea superior. La densidad conjunta $p$ en esos tiempos es estrictamente positiva y
$$
               p(x\wedge y)p(x\vee y)\ge p(x)p(y)
$$
para el orden coordenado. En efecto los factores gaussianos de transición y las penalizaciones son exponenciales del negativo de una función convexa de una diferencia, lo que da la desigualdad en sus dos coordenadas. Se multiplica entre factores. Esta condición da asociación por inducción en el número de coordenadas. En una coordenada se usa la identidad de covarianza con dos copias independientes. Al fijar la última coordenada, las leyes condicionales conservan la condición y al aumentarla el cociente de densidades nueva sobre anterior es creciente en las demás. Por asociación condicional, aplicable al cociente por truncamiento, las esperanzas condicionales de funciones crecientes son crecientes en esa última coordenada. La descomposición de la covarianza prueba el paso.

Se manda $M$ a infinito y luego se densifican las mallas anidadas, incluyendo cualesquiera tiempos de evaluación fijos. Por continuidad y probabilidad positiva del orden, se obtiene la desigualdad de asociación para funcionales crecientes continuos acotados de las trayectorias, aproximando por interpolación lineal. Vale también para indicadores de conjuntos crecientes borelianos. En efecto, por regularidad se aproxima cada uno por dentro con compactos y se toma su clausura por arriba en el orden, que sigue dentro del evento y es cerrada por compacidad del generador. La distancia uniforme a un conjunto cerrado creciente es decreciente, por lo que su indicador es límite de funciones continuas crecientes acotadas. Por integración en niveles queda la extensión a funcionales acotados. El mero toque para puentes de puntas estrictas tiene probabilidad cero por [28, §2].

#### 2.3. Puentes con separación inicial grande

En un intervalo de longitud $l$ revelemos los datos exteriores de las primeras dos líneas incluidas sus puntas, las líneas inferiores completas y los datos exteriores de cualquier puente independiente usado a la vez. Supongamos que la brecha inicial es $g\gg\Lambda^2 K_4\sqrt l$ y que la desviación de cada punta final respecto de su propia inicial es $\le K_4\sqrt l$, donde $K_4\ge1$ cubre la regularidad de §2.1. Sea $F$ un ensayo de valor en $[0,1]$ de los dos puentes, decreciente en la **segunda** curva con la primera y las puntas fijas. No se exige monotonía en la primera. Para estimar su media en el evento de regularidad, se puede usar como mayorante la media con ambos puentes ordinarios independientes aumentada por un factor $1+O_A(N^{-A})$.

En efecto fijando la segunda curva regular, la primera es un puente que debe superarla. El condicionamiento tiene probabilidad $\ge1-O_A(N^{-A})$ por la cuerda y las colas del puente. Se acota el ensayo por su integral libre en la primera curva, con el factor indicado. Esta integral es decreciente en la segunda. Se retira la condición de regularidad de la segunda antes de promediar con la verdadera ley marginal de esa curva. Por §2.2 se puede retirar su piso inferior manteniendo el orden del par, pues el funcional depende sólo de la segunda. Finalmente para los puentes libres entre las puntas dadas la probabilidad de orden mutuo también es $\ge1-O_A(N^{-A})$. Esto da la comparación. En todo uso, si las condiciones de puntas no se cumplen, la regularidad de la fuente falla, o bien no se aplica la comparación.

#### 2.4. Un ensayo de dos filas ante una tercera

Sean $\xi_1,\xi_2,\xi_3$ puentes independientes desde cero de duración $l$ con puntas de módulos $\le K_4\sqrt l$. Entonces
$$
 \Pr\left\{\sup_{0\le s\le u\le l}
  [\xi_2(s)+\xi_1(u)-\xi_1(s)+\xi_3(u)]\le 2\rho\right\}
             \le K\,\rho^2/l+O_A(N^{-A}).                        \tag{4}
$$
En $l'=l/\Lambda^c$ con $c$ suficientemente grande, se retienen realizaciones con valores en $l'$ de módulo $\le K_5\sqrt{l'}$ salvo excepción arbitraria por colas gaussianas. Se fija $K_5$ para esa precisión y $c$ después, haciendo $K_4/\Lambda^{c/2}\le1$. Respecto de tres movimientos independientes la densidad hasta $l'$ es entonces acotada por una constante por el cociente de gaussianas, tomando $c$ aún mayor que dos veces la suma de los grados de $K_4,K_5$. Para los movimientos, el máximo de las primeras dos filas hasta $u$, como proceso en $u$, tiene ley de la línea superior de dos movimientos ordenados desde origen común por [28, §1]. Se le exige quedar bajo el movimiento independiente $2\rho-\xi_3$. Basta hacerlo hasta $l'$. Si $\rho>\sqrt{l'}$ se usa uno. Si no, las puntas de las tres curvas en $l'$ están en diámetro $\le K\sqrt{l'}$ salvo excepción arbitraria por gaussianas y la ley de dos valores propios. Aplicar (3) con $D_0=2\rho$ y ese diámetro da (4). El uso de (3) en la entrada común se obtiene tomando el límite del par desde puntas distintas, con la ley de las dos líneas en $l'$ convergente y sus puentes condicionados. También se puede aumentar primero el techo arbitrariamente poco para pasar al evento por convergencia uniforme del proceso desde puntas separadas.

### 3. Costo en el pasado de la proximidad a la segunda línea

En todo lo que sigue se reemplazan los incrementos de $C$ por los dos movimientos independientes $B^-,B^+$ de [30, (4)] para obtener condiciones necesarias, pagando la excepción una vez. La condición pasada se relaja a
$$
        E_-=\left\{\sup_{0\le u\le1}
                     [H(z-u)-H(z)+B^-(u)]\le\rho\right\}.
$$
Se toma una potencia $K_6$ suficientemente grande. Se tiene
$$
                \Pr(E_-,h\le\rho,\ g>K_6\rho)\le K r^2.           \tag{5}
$$

Para probarlo fijamos $l_0=(K_7\rho)^2$ con $K_7$ un polilogaritmo suficientemente grande según $K_4$, y $K_6$ bastante mayor que $\Lambda^2 K_4 K_7$. Suponemos $K_6\rho\ll1$, pues el resto se cubre en (2) aumentando $K$. Si $H-A_1$ no aumenta en $[z,z+l_0]$ y $h\le\rho$, la condición necesaria por (1) y la monotonía de $X_2-A_2$ es
$$
 \sup_{0\le u\le l_0}
 [A_2(z+u)-A_2(z)-(A_1(z+u)-A_1(z))]\le\rho .
$$
Los datos de $E_-,h,g$ se leen en el pasado de las líneas ordenadas y en $B^-$. Fijando esos datos a través del exterior se aplica §2.3 al ensayo precedente. Para los dos puentes libres, la diferencia es un puente de varianza cuatro con punto final de módulo $\le 2K_4\sqrt{l_0}$. Por reflexión el costo es $\le C(1+K_4)\rho/\sqrt{l_0}$, menor que $1/3$ al elegir $K_7$ grande. Por tanto en la cuenta de (5) la alternativa sin aumento cuesta a lo sumo la mitad de la probabilidad allí buscada más el fallo de regularidad. La alternativa con aumento cuesta $K r^2$ por [30, (6)] con $T=l_0$. Absorbiendo se tiene (5). No se impone que una salida estacionaria esté fijada al desintegrar los puentes de la representación ordenada.

### 4. El futuro con la restricción del máximo

Sea
$$
        E_+=\left\{\sup_{0\le u\le1}
                  [H(z+u)-H(z)+B^+(u)]\le\rho\right\}.
$$
La ley de $B^+$ es independiente de $B^-$ y de toda la primera cara. La comparación con $C$ ya fue retirada al definir estos dos ensayos.

Si $g\le K_6\rho$, basta la probabilidad de esa brecha acotada por $C(K_6\rho)^3$ y el costo del futuro. En efecto, $E_+$ requiere
$$
           A_1(z+u)\le A_1(z)+\rho-B^+(u)\quad(0\le u\le1).
$$
Con las puntas fijas de los tres procesos y el exterior de las dos líneas superiores, se usa §2.2 con diámetro inicial $g+\rho$, diámetro final $\le K$ por regularidad. Si falta el orden en el extremo se descarta el ensayo. Así se paga a lo sumo $K r^2$ adicional. La contribución es $\le K r^5$.

Supongamos $g>K_6\rho$ y $h\le\rho$. Usamos $d=1$ para $g\ge1$ y clases diádicas $d\le g<2d$ para $g<1$. Sea
$$
                       l=d^2/\Lambda^{c_0},
$$
con $c_0$ suficientemente grande para §2.3 y $l<1/2$. En $[0,l]$ usamos incrementos $\xi_i(u)=A_i(z+u)-A_i(z)$, $i=1,2$, y $\xi_3=B^+$. Para $s\le u$, se puede seguir el óptimo hasta la segunda línea en $z$, continuar en esa línea hasta $z+s$ y acabar en la primera. Como $h\le\rho$, se necesita el ensayo (4) de §2.4. Es decreciente en la segunda curva. En $[l,1]$ basta imponer el techo anterior sobre $A_1$.

Se fijan el pasado de las líneas y $B^-$, las líneas inferiores, las puntas de los tres procesos en $0,l,1$ y los exteriores. La hipótesis de (5) está en los datos. Las dos ventanas de puentes son condicionalmente independientes. En la corta se usa §2.3 y luego (4), lo que da $K\rho^2/l+O_A(N^{-A})$ en la cuenta con regularidad. En la larga, para $d<1$ el diámetro de las tres alturas en $l$ es $\le K d$ ya que $g<2d$, $\rho\le 2d/K_6$ y los tres incrementos están acotados por $K\sqrt l$. En $1$ el diámetro es $\le K$. Por (3) se paga $\le K d^2$. Para $d=1$ basta uno en esa segunda ventana. La regularidad de los incrementos de $B^+$ se obtiene directamente de su ley. Las restricciones de regularidad nunca se usan como condicionamiento en un interior.

El producto cuesta $\le K r^2$ más errores arbitrarios en cada clase. Integrando sobre los datos, (5) paga $K r^2$ adicionales en total. Las clases caben en un número logarítmico, la suma de excepciones se hace con margen. Esto prueba (2). El argumento permite intervalos fijos de longitud positiva distinta de uno a ambos lados de $z$, cambiando constantes, por las mismas cuentas de puentes.

### 5. Paso de un sitio a una ventana

Como consecuencia, en cualquier intervalo determinista de longitud $\le K_8 r^2$ dentro de la ventana con márgenes de al menos dos se tiene
$$
 \Pr\left\{\begin{array}{l}
 \exists x\ \text{del intervalo con }\mathcal M_r(x),\\
 \exists y\ \text{del intervalo con }\
 \min\{A_1(y)-A_2(y), H(y)-X_2(y)\}\le K_2 r
 \end{array}\right\}\le K r^4 .                                   \tag{6}
$$
En efecto en su extremo derecho $z$ se conserva la cercanía al máximo en $[z-1/2,z+1/2]$, con el umbral ampliado a $K r$. La oscilación en la ventana cuesta $K r$ para $H,C$ por [30, (1)] y los módulos brownianos, y para $A_1,A_2$ por §2.1. Para $X_2$ basta $X_2(z)\ge X_2(y)+A_2(z)-A_2(y)$. Se aplica (2) en ese extremo. En particular si $H-A_1$ aumenta en el intervalo, la segunda línea de (6) se cumple por (1). Ninguna de estas afirmaciones supone máxima la entrada de una sola trayectoria determinista entre todas las fuentes.

Cubriendo un compacto de longitud $\le K$ por intervalos de longitud $r^2$, el precio agregado es $K r^2$. Este es un margen de orden cuadrático en la escala local de alturas, después de seleccionar el lugar próximo al máximo. Esta estimación de probabilidad no implica por sí misma una cota de primera variación para las diferencias signadas de [29].

---

<a id="capitulo-33"></a>

## [33] Factorización en el extremo interior de una franja de supervivencia

Marcar una serie de celdas en que se cambia la ley permite factorizar las dos caras por separado. Se mantienen **todas** las series anteriores al cambio en una de las leyes, y todas las posteriores en la otra. Así basta aproximar las dos funciones de entrada hasta un factor escalar.

### 1. Operadores

Sea $E$ el espacio complejo de funciones $C^1$ en $[0,\infty)$ de norma
$$
                  \|f\|=\sup_{x\ge0}\frac{|f(x)|+|f'(x)|}{(1+x)^8}.
$$
La función $v(x)=x$ pertenece a $E$. Usamos el dual lineal $E^*$, sin conjugación. Para $j\ge1$ sea $G_j:E^*\to E$ el operador
$$
 \begin{split}
   (G_j\mu)(x)&=\mu\big(k_j(x,\cdot)\big),\\
   k_j(x,y)&=\phi_j(x-y)-\phi_j(x+y),\qquad
                 \phi_j(x)=\frac{\exp(-x^2/(8j))}{\sqrt{8\pi j}} .
 \end{split}
$$
Es la densidad de transición del movimiento de varianza cuatro en el semieje, matado en cero. Para $a\ge0$ y $n\ge1$ escribimos $H_n=k_n(a,\cdot)\in E$.

Tomemos una sucesión de operadores $A_l:E\to E^*$, $l\ge1$, tales que
$$
                        \sum l^4\|A_l\|\le\eta .                \tag{1}
$$
Su orientación es $[A_l f](g)=\int f(x)g(y)A_l(dx,dy)$ en el caso de una medida. Pueden no ser simétricos. Pongamos
$$
 \begin{split}
    S&=\sum_{l,j\ge1} G_j A_l,\qquad h=(I-S)^{-1}v,\\
    F_n&=H_n+\sum_{l,j\ge1} G_j A_l F_{n-l-j},\qquad F_i=0\quad(i\le0).
 \end{split}                                                     \tag{2}
$$
La interpretación de $F_n$ es una transición hasta la serie marcada que comienza y termina con tramos libres de duración positiva. Se suman los distintos números de series intermedias.

**Proposición.** Existen constantes absolutas $\eta_0>0,C$ tales que si $\eta\le\eta_0$ se tiene $\|S\|\le1/2$ y existen escalares $p_n=p_n(a,A)$ con
$$
 \begin{split}
    |p_n|&\le C/n,\qquad |p_{n+1}-p_n|\le C/n^2,\\
    \|F_n-p_n h\|&\le C/n^2\qquad(n\ge1).
 \end{split}                                                     \tag{3}
$$
La cota es uniforme en $a\ge0$. Si los $A_l$ dependen holomórficamente de un parámetro en un disco y cumplen (1) allí, $h,F_n,p_n$ se pueden tomar holomorfos en ese disco. En un disco interior (3) se puede derivar a cualquier orden fijo con cambio de constante, derivando el producto entero en la segunda línea.

### 2. Estimaciones gaussianas

Si $V\mu=\mu(v)v$ y $c_*=(2\sqrt{8\pi})^{-1}$, se tiene
$$
 \begin{split}
   \|G_j\|&\le Cj^{-3/2},\quad
   \|G_{j+1}-G_j\|\le Cj^{-5/2},\quad
   \|G_j-c_*j^{-3/2}V\|\le Cj^{-5/2},\\
   \|H_n\|&\le Cn^{-1},\quad
   \|H_{n+1}-H_n\|\le Cn^{-2},\quad
   \|H_n-r_n v\|\le Cn^{-2},\\
   r_n&=c_* a n^{-3/2}\exp(-a^2/(8n)).
 \end{split}                                                     \tag{4}
$$
En efecto para tiempo real $t\ge1$, la derivada de $\phi_t$ de orden $i$ en espacio y $q$ en tiempo se acota por $C_{i,q}t^{-1/2-i/2-q}$ en toda la recta. El núcleo $k_t$ se anula en ambos ejes. La doble derivada mixta se acota por $Ct^{-3/2}$ y su derivada temporal por $Ct^{-5/2}$. En el origen la primera vale $c_*t^{-3/2}$ y su gradiente espacial es cero. Taylor acota la diferencia por $Ct^{-5/2}(x^2+y^2)$. Integrar en una o dos variables permite usar estos cálculos para el núcleo y todas las derivadas requeridas en la norma de operador. En detalle, el supremo del valor absoluto de cada $\partial_x^i\partial_y^j$, $i,j\in\{0,1\}$, dividido por $(1+x)^8(1+y)^8$, acota salvo factor absoluto la contribución correspondiente. Se puede derivar en $x$ en norma de $E$ de la otra variable por la misma regularidad gaussiana hasta una derivada adicional. Para $H$ se usa sólo la anulación en $y=0$, con $\partial_y k_t(a,0)=r_t$ y $\partial_{yy} k_t(a,0)=0$. La tercera derivada cuesta $Ct^{-2}$ uniformemente en $a$. Esto prueba (4).

### 3. Regularidad en la duración

Pongamos $U_s=\sum_{l+j=s}G_j A_l$ para $s\ge1$. Por (1) y (4),
$$
   \|U_s\|\le C\eta s^{-3/2},\qquad
   \|U_{s+1}-U_s\|\le C\eta s^{-5/2}.                            \tag{5}
$$
Para $l\le s/2$ se usan las estimaciones de los tramos libres. Para $l>s/2$ se acota la masa de los $A_l$ por $C\eta s^{-4}$, incluyendo el término nuevo con $j=1$. Se obtiene en particular la cota de $S$ de la proposición.

En sucesiones $Y_n\in E$ nulas para $n\le0$ usemos la norma completa
$$
     \sup_{n\ge1}\left(n\|Y_n\|+n^2\|Y_{n+1}-Y_n\|\right).
$$
La convolución $U*Y$ tiene norma a lo sumo $C\eta$ por la de $Y$. Para el valor se separan los términos $s\le n/2$, con costo $C\eta/n$ sobre la bola unidad, y los demás, con costo $C\eta n^{-3/2}\log(2+n)$. Para la diferencia se escribe
$$
 \begin{split}
   (U*Y)_{n+1}-(U*Y)_n
   ={}&\sum_{s=1}^{b} U_s(Y_{n+1-s}-Y_{n-s})
       +U_{b+1}Y_{n-b}\\
     &+\sum_{t=1}^{n-b-1}(U_{n+1-t}-U_{n-t})Y_t,\quad
                     b=\lfloor n/2\rfloor.
 \end{split}
$$
Los tres costos son $C\eta n^{-2}, C\eta n^{-5/2}$ y $C\eta n^{-5/2}\log(2+n)$. Por (4) se obtiene, tomando $\eta_0$ suficientemente pequeña,
$$
              \|F_n\|\le C/n,\qquad \|F_{n+1}-F_n\|\le C/n^2.    \tag{6}
$$
La solución en este espacio coincide con la recursiva ya que cada duración se determina por las anteriores.

### 4. La cola sólo cambia un escalar

De (2) se deduce
$$
  (I-S)F_n=H_n+\sum_{l,j\ge1}G_j A_l(F_{n-l-j}-F_n).             \tag{7}
$$
En el cociente de $E$ por el subespacio generado por $v$, $H_n$ cuesta $C/n^2$ y $G_j$ cuesta $Cj^{-5/2}$ por (4). Para $l+j\le n/2$ se tiene $\|F_{n-l-j}-F_n\|\le C(l+j)n^{-2}$. Si $l+j>n/2$ y $l>n/4$ basta la suma de los $\|A_l\|$ en esa cola por la cota uniforme de los $F$. En el resto se tiene $j>n/4$. El término con $F_n$ cuesta $C\eta n^{-5/2}$. El otro cuesta a lo sumo $C\eta n^{-5/2}\log(2+n)$ por (6) sumada para cada $l$. Así el miembro derecho de (7) está a distancia $C/n^2$ del subespacio. Tomar
$$
                            p_n=[(I-S)F_n](1)
$$
da esa misma precisión salvo constante, porque evaluar en uno es continuo y $v(1)=1$. Invertir da (3), y las dos cotas de los escalares se siguen de (6). Los asertos de holomorfía y derivación resultan de las sumas localmente uniformes, la serie de Neumann y las estimaciones de Cauchy. Para la suma en $l$ se usa (1) para la convergencia uniforme sin peso.

Esta prueba expone el papel de $j^{-3/2}$. Su primer momento diverge, pero en (7) desaparece en el cociente. Cargar ese término en valor absoluto antes de proyectar perdería la ganancia cuadrática en la escala de altura.

### 5. Aplicación a una sola serie marcada

Sean $A^P_l,A^Q_l$ familias como arriba. Sea $D_l=A_l^Q-A_l^P$ y supongamos $\sum l^4\|D_l\|\le d$. Sean $F^P,h^P$ como en (2) con datos $a,A^P$ y $F^{Q,-},h^{Q,-}$ con datos $b,(A^Q)^{\rm tr}$, donde $[A^{\rm tr}f](g)=[Ag](f)$. Para $n,m\ge1$ sea
$$
    M_{n,m}=\sum_{l\ge1}[D_l F_n^P](F_{m-l}^{Q,-}),\qquad
    c=\sum_l[D_l h^P](h^{Q,-}).
$$
El sitio marcado está a $n$ celdas del inicio. El número de celdas hasta el final es $m$ incluida la propia serie. Para $n,m\asymp q\ge1$,
$$
         |M_{n,m}-p_n^P p_m^{Q,-} c|\le C d q^{-3}.             \tag{8}
$$
En efecto para $l\le m/2$ sustituimos ambos factores por los de (3) y después $p^{Q,-}_{m-l}$ por $p^{Q,-}_m$, por un costo $\le C\|D_l\|(1+l)q^{-3}$. Para $l>m/2$ usamos directamente (6) y la cola de (1) para la diferencia. Se obtiene (8), con holomorfía y control de las derivadas como en la proposición si los pesos y cotas valen en un disco común.

Cuando los operadores de contacto provienen de medidas con integrabilidad suficiente para Fubini en todos los productos, el escalar $c$ es la diferencia de los dos funcionales $\mathcal C_Q-\mathcal C_P$ definidos en [36, (1)]. En efecto al expandir las dos funciones $h$ se obtienen todos los productos que tienen un $D_l$, todos los factores anteriores $A^P$ y todos los posteriores $A^Q$. Para cada número fijo de series es la identidad telescópica. Se suma por convergencia de las series de operadores. Si se usa la identificación con integrales de productos de medidas, basta que la hipótesis de pequeña norma (1) valga también con la variación de las medidas. $G_j$ tiene núcleo simétrico y el pasaje a la orientación inversa se verifica por integración ordinaria.

Por tanto, si $c$ y su derivada en cero se anulan, tanto $M_{n,m}$ como su primera derivada en cero son $O(d q^{-3})$. En una ventana con $O(q)$ posibles marcas, el costo de su suma en densidad de brecha es $O(d q^{-2})$. Este cálculo aún no condiciona por los extremos de un puente ni determina las dos constantes. La cota uniforme en $a,b$ es de densidades sin dividir por la transición entre ellos.

---

<a id="capitulo-34"></a>

## [34] Leyes de contacto y un puente con una marca interior

Se verifican las hipótesis de [33] para una descomposición del intervalo en tramos libres y series de contactos. El cálculo incluye el desplazamiento del segundo movimiento, las dos densidades del denominador y los extremos desiguales. Se tratan las leyes locales de la franja como datos. No se supone una tasa de aproximación en variación total.

### 1. Datos de una serie

Trabajamos con celdas de longitud uno y umbral $0<\delta<1$. Para una celda original de longitud $L$ se dividen el argumento por $L$ y la altura por $\sqrt L$. En cada intervalo $[0,l]$, $l\ge1$ entero, se dan dos leyes $P_l,Q_l$ de un núcleo $D$ independiente de los movimientos, con máximo medible frente a perfiles continuos. Se permiten pares prohibidos y valores iguales a $-\infty$ allí, exigiendo que el máximo frente a todo par de perfiles continuos sea real e integrable. Se pide para un $\alpha\ge0$ fijo y $d\ge0$
$$
 \sup_{f,g\ \mathrm{continuos},\, t\in\mathbb R}
     \left|(\mathbb E_{Q_l}-\mathbb E_{P_l})(f\star D\star g-t)_+\right|
                         \le d e^{\alpha l}.                    \tag{1}
$$
Aquí $f,g$ tienen dominio $[0,l]$. Se presupone la medibilidad conjunta de los máximos con los perfiles de entrada. No hace falta consistencia entre las leyes de distintos $l$ para el cálculo de esta nota.

Sean $B,W$ movimientos independientes desde cero de varianza cuatro, $X=x+B$. Una serie de $l$ celdas impone
$$
 \begin{split}
       &-2\delta\le\min_{[i-1,i]} X<0 \qquad (1\le i\le l),\\
       & 2D(u,v)\le 2\delta+X(u)+X(v)+W(v)-W(u)
                                      \qquad (u,v\in[0,l]).
 \end{split}                                                     \tag{2}
$$
Denotemos por $A_l^J(\zeta)$, $J=P,Q$, la medida en $x,y\ge0$ que resulta de integrar en $dx$, imponer $y=X(l)\ge0$, exigir (2) con $D$ de ley $J_l$, y multiplicar por
$$
                      \exp(\zeta W(l)-2\zeta^2l).
$$
Se usa la orientación de [33, §1]. En la medida inclinada para $\zeta$ real el movimiento $W$ tiene deriva $4\zeta$. En consecuencia (2) tiene la misma ley que con $\zeta=0$ y $D(u,v)$ cambiado por $D(u,v)-2\zeta(v-u)$.

**Lema.** Usemos ahora $E$ con peso exponencial, de norma
$$
                  \sup_{x\ge0} (|f(x)|+|f'(x)|)e^{-x}.
$$
Para todo $\eta>0$ y $\alpha$ fijado, si $\delta$ es suficientemente pequeño se tiene, uniformemente para $|\zeta|\le1$,
$$
 \begin{split}
  \sum_{l\ge1} e^{2l} \iint e^{x+y}|A_l^J(\zeta)|(dx,dy)&\le\eta,\\
  \sum_{l\ge1} e^{2l}\|A_l^Q(\zeta)-A_l^P(\zeta)\|_{E\to E^*}
                                                       &\le C_\alpha d .
 \end{split}                                                     \tag{3}
$$
Lo mismo vale para todo $\zeta=\theta+i\xi$, $|\theta|\le1,\xi\in\mathbb R$, si se reemplaza el factor de inclinación por $\exp(\zeta W(l)-2\theta^2 l)$. Los operadores originales son holomorfos en el interior del disco.

**Prueba.** Sean $m_i=\min_{[i-1,i]}B$. Fijos $B,W$, los valores admisibles de $x$ por la primera línea de (2) y por las puntas forman un intervalo $I$ de longitud $\le2\delta$. Si $I$ es no vacío, todos los $m_i$ están a distancia $\le 2\delta$ de $m_1$. Para $i\ge2$ esto cuesta condicionalmente a los incrementos anteriores $\le C\delta$ por reflexión del mínimo en una unidad de tiempo. Resulta $\Pr(I\ne\varnothing)\le (C\delta)^{l-1}$. En $I$ se tiene
$$
       x\le -m_1,\qquad y\le B(l)-m_l.
$$
Estas dos cotas tienen momentos exponenciales uniformes, aun si $l=1$. Luego
$$
 \mathbb E\left[{\bf1}_{I\ne\varnothing}\sup_{x\in I} e^{x+y}\right]
                          \le C(C\delta)^{(l-1)/2}.
$$
El promedio del módulo de la inclinación es a lo sumo $e^{2l}$ en los dos casos. Esto da la primera cota con un factor adicional $2\delta$.

Para la segunda, fijados los movimientos la prueba sobre $D$ es la función de distribución en $x+\delta$ del máximo con perfiles $(-B+W)/2,(-B-W)/2$. La integral de la diferencia de funciones de distribución en cualquier intervalo es $\le 2d e^{\alpha l}$ en módulo por (1), escribiéndola como diferencia de pruebas en las dos puntas. Para $f,g$ en la bola unidad de $E$, la norma uniforme de $f(x)g(x+B(l))$ en $I$ más su variación es a lo sumo $(1+4\delta)\sup_I e^{x+y}$. Integrar por partes da ahora la segunda cota, sin el factor $2\delta$ pero con $C d e^{\alpha l}$. La suma converge con la elección indicada de $\delta$. Para cada $l$ el dominio de integración antes de la inclinación no depende de $\zeta$. Los momentos gaussianos justifican holomorfía incluso en variación ponderada, y las series de operadores son localmente uniformes. Esto prueba el lema.

### 2. Corrección por las puntas de la brecha

La proposición de [33] y (8) allí valen con este $E$ y con la misma demostración, ya que los polinomios usados en [33, §2] quedan acotados tras multiplicar por el nuevo peso. Precisamos una versión más fuerte. Si $q\ge1,\ n\le q$ y $|\lambda|\le1/2$, cada una de las cotas de [33, (3)] se mantiene al multiplicar su lado izquierdo por
$$
                       e^{\lambda a-2\lambda^2 n}
$$
y su derecho por $C(1+|\lambda|\sqrt q)^C$ para $\lambda$ real. Para las diferencias se usa $n<q$.

En efecto, para $t\ge1$ real y $p,i\ge0$ la derivada $\partial_t^p\partial_u^i\phi_t(u)$ multiplicada por $\exp(\lambda u-2\lambda^2 t)$ está acotada por
$$
          C_{p,i}t^{-1/2-p-i/2}(1+|\lambda|\sqrt t)^{2p+i}.
$$
Se completa el cuadrado en $u-4\lambda t$. En $u=a\pm y$ al usar en cambio $\exp(\lambda a-2\lambda^2t)$ cuesta a lo sumo otro factor $e^{y/2}$, admisible para los argumentos de Taylor de [33, (4)]. Se obtienen así las mismas tres cotas sobre $H_n$ con los factores indicados, integrando también en $[n,n+1]$ para la diferencia. Las cotas de $G_j$ se dejan intactas. Al evaluar la convolución de [33, §3] en $n$ o su diferencia hacia adelante, el peso en $n$ es menor o igual que cualquiera de los pesos que acompañan las cotas previas del segundo factor en esa cuenta. Vale también para el término $Y_{n-b}$ y para las diferencias en el segundo factor. El argumento de contracción funciona en el espacio hasta $q$ con los nuevos pesos. En (7) de [33] y en la suma de diferencias para $l+j\le n/2$ se usa nuevamente que el peso es decreciente. Esto prueba la afirmación e incluye $\|F_n\|\le C(1+|\lambda|\sqrt q)^C e^{-\lambda a+2\lambda^2n}/n$.

En particular, en [33, (8)] para $n+m=q$ y $\gamma q\le n,m$ con $\gamma>0$ fijo, se puede multiplicar el lado izquierdo por
$$
                   e^{\lambda(a-b)-2\lambda^2q}                 \tag{4}
$$
con costo $C_\gamma(1+|\lambda|\sqrt q)^C$ en la cota de la derecha. Se usa $\lambda$ desde $a$ y $-\lambda$ desde $b$. Para $m-l$ el peso en $m$ es sólo menor. La misma demostración sin sustraer el término principal da la cota $C_\gamma d(1+|\lambda|\sqrt q)^C q^{-2}$ en lugar de la de orden $q^{-3}$.

### 3. Una prueba en dos puentes

Se imponen en $[0,q]$ las siguientes reglas. Las celdas libres son las de mínimo de $X$ no negativo. Se exigen libres la primera y la última. Cada serie maximal de $l\ge1$ celdas consecutivas no libres debe satisfacer (2) en sus coordenadas trasladadas, usando incrementos de $W$. Se extrae un núcleo independiente por serie. Fijado un entero $n$ entre $\gamma q$ y $(1-\gamma)q$ se exige que empiece una serie en $n$ (la primera celda de ella es $[n,n+1]$). Se usa $P$ para las series anteriores y $Q$ para las posteriores. Para la marcada se toma la **diferencia** $Q-P$. Sea $\mathcal B_n(a,b,w;q)$ el valor signado de esta prueba para dos puentes independientes $X:a\to b$ y $W:0\to w$ de duración $q$ y varianza cuatro. Las puntas $a,b$ son no negativas.

Con las dos familias $A_l^J(\zeta)$ de §1 y sus $h^P,h^{Q,-}$ de [33, §§1 y 5], formemos
$$
        c(\zeta)=\sum_{l\ge1}
         [(A_l^Q(\zeta)-A_l^P(\zeta))h^P(\zeta)](h^{Q,-}(\zeta)).
                                                                   \tag{5}
$$
Tomemos $\delta$ suficientemente pequeño en función de $\alpha$ para (3), [33] y la cota de frecuencias grandes de abajo.

**Teorema.** Si
$$
                              c(0)=c'(0)=0                       \tag{6}
$$
y $|a-b|\le 2q,\ |w|\le q/2$, entonces
$$
     |\mathcal B_n(a,b,w;q)|
      \le C_{\alpha,\gamma}\, d q^{-5/2}
                 \left(1+\frac{|a-b|+|w|}{\sqrt q}\right)^C .     \tag{7}
$$
El exponente $-5/2$ es por sitio determinista de comienzo de la serie. La suma en cualquier subconjunto del intervalo indicado cuesta $O(q^{-3/2})$ con los mismos factores.

**Prueba.** Escribamos $\lambda=(a-b)/(4q)$ y $\theta=w/(4q)$. El factor (4) es $\exp((a-b)^2/(8q))$. Trabajamos primero con la densidad conjunta en los dos extremos. En la transformada de Laplace del desplazamiento, normalizada por $\exp(-2\zeta^2 q)$, la expresión resultante es exactamente $M_{n,q-n}(\zeta)$ de [33, §5]. Cada tramo de celdas libres tiene densidad $k_j$ en la brecha y transformada normalizada uno para el desplazamiento. Cada serie tiene los operadores de §1 por independencia y traslado. Si se lee el lado derecho en sentido inverso se transpone la medida en los dos valores de la brecha pero se conserva la inclinación en el desplazamiento original. La multiplicación de densidades aquí se puede hacer también directamente para los puentes, dividiendo por $\phi_q(b-a)\phi_q(w)$. En particular la parte libre inicial y la final tienen duración positiva, de modo que para $W$ hay convolución contra una gaussiana de duración al menos dos. Esto identifica la versión de la fórmula por inversión para **todo** $w$. Para la brecha se usa reflexión en cada tramo libre, con valor nulo si una de las puntas exteriores vale cero. Estas fórmulas se obtienen condicionando los movimientos en los extremos de los tramos de cada partición y sumando el número finito de particiones.

En $|\zeta|\le1/2$ se tiene, por §2, [33, (8)], (3) y (6),
$$
 e^{(a-b)^2/(8q)} |M_{n,q-n}(\zeta)|
       \le C d(1+|\lambda|\sqrt q)^C
                   (q^{-3}+q^{-2}|\zeta|^2).                    \tag{8}
$$
En efecto $|c(\zeta)|\le C d$ en el disco unidad y por Cauchy se gana el cuadrado en el disco menor. Para $\zeta=\theta+i\xi$ con $|\xi|\le1/4$ la transformada sin normalizar contiene además un factor de módulo $\exp(2\theta^2q-2\xi^2q)$.

Para $|\xi|\ge1/4$ normalizamos en cambio sólo por $\exp(-2\theta^2 q)$, y llamamos $M^\#(\xi)$ al resultado. Todo tramo libre de $j$ celdas lleva ahora, salvo la fase de módulo uno $\exp(4i\theta\xi j)$, $\exp(-2\xi^2 j)G_j$, o $\exp(-2\xi^2 j)H_j$ en el exterior. Existe $c_0>0$ tal que
$$
     e^{(a-b)^2/(8q)} |M^\#(\xi)|
          \le C d(1+|\lambda|\sqrt q)^C e^{-c_0 q-\xi^2}.       \tag{9}
$$
Para verlo se extrae $e^{-\xi^2}$ de un tramo libre exterior. En cada tramo libre queda por lo menos el descuento $e^{-j/16}$. Se puede multiplicar cada duración total por $e^{c_0 q}$ usando $c_0<1/32$. Los factores exteriores reciben el peso de §2 en su propia duración, cuya pareja domina (4) pues la suma de esas duraciones no excede $q$. La suma sobre duraciones de sus normas es $\le C(1+|\lambda|\sqrt q)^C$ por el descuento restante. Para los tramos libres internos la suma de normas con descuento es una constante. La suma de las normas de los $A_l^J$ con $e^{c_0 l}$ y la normalización real es arbitrariamente pequeña por (3), y la de la diferencia con ese peso es $\le C d$. Soltando la condición de duración total, la serie en ambos lados de la diferencia es geométrica. Esto prueba (9).

Invertimos en la recta de parte real $\theta$. Después de extraer $e^{2\theta^2q-\theta w}=e^{-w^2/(8q)}$, la integral de bajas frecuencias se acota por (8) con el factor $e^{-2\xi^2q}$. Se usa
$$
   \int_{\mathbb R} e^{-2\xi^2q}
          (q^{-3}+q^{-2}(\theta^2+\xi^2))\,d\xi
                   \le C q^{-7/2}(1+w^2/q).
$$
El resto es exponencial por (9). Al dividir por las dos densidades gaussianas se cancelan los factores exponenciales y aparece un factor $8\pi q$. Queda (7).

### 4. Alcance

Se ha acotado una esperanza signada que incluye el indicador de **dos celdas exteriores libres**, sin dividir por la probabilidad de ese evento. Se usa el cambio en una única serie, la condición (6) sobre los núcleos y el test (1). Las celdas exteriores deben quedar a una distancia de la marca comparable con la longitud de la ventana. La desintegración se da en [35, §§4–5]. La verificación de (6) se desarrolla en [36, §6] y [53, §2]. El paso de las series independientes a una sola inserción se justifica en [41, §§3–5].

---

<a id="capitulo-35"></a>

## [35] Una inserción de alcance finito entre dos perfiles libres

Se prueba la estimación de primera variación para un modelo recortado, **bajo** las condiciones de ajuste de [34, (6)]. Se justifica la elección de las ventanas de remuestreo y la separación de las restricciones exteriores. Las escalas de las dos franjas se toman iguales en las unidades normalizadas. El uso posterior en [41, §5] sustituye el recorte por dos estimaciones para un producto auxiliar.

### 1. Hipótesis

Se usa $N$ grande, con $K$ factores polilogarítmicos distintos de una línea a otra como en [30, §1]. Primero se toma suficientemente grande el número de filas de cada franja según $N$. Las dos caras libres independientes de [31, §1] se escriben, en las unidades de la celda de [34],
$$
 H(x)=N H_0(x/N^2),\qquad C(x)=N C_0(x/N^2),\qquad
 Y=H+C,\quad W=H-C.
$$
Los perfiles de entrada de $H_0,C_0$ son los de [31], deterministas o condicionados de antemano, con soporte en las ventanas allí especificadas. Las dos primeras líneas y los máximos hasta la segunda se reescalan igual. Trabajamos en un intervalo $I$ con puntas enteras y longitud $\le K N^2$. Los datos de [30]–[31] estarán disponibles en una ampliación por $4N^2$ a ambos lados. Pedimos el siguiente margen terminal, que corresponde a colocar las puntas lejos de los maximizadores para los perfiles de interés,
$$
 \Pr\left\{\max_{\{x\in I:\ {\rm dist}(x,\partial I)\le 2N^2\}}Y(x)
                            \ge\max_I Y-2\right\}\le N^{-A}.      \tag{1}
$$
Basta tomar $A$ fijo suficientemente grande según los exponentes de la hipótesis de distancia más abajo. Alternativamente se puede considerar sólo la suma de los términos con marca a distancia $\ge 2N^2$ en §2, sin exigir (1).

Sean $P,Q$ dos leyes de núcleos $D$ en $\mathbb R^2$, independientes conjuntamente de ambas franjas y de sus entradas, e invariantes por traslación simultánea. En cada ensayo se conserva la ley elegida del núcleo al condicionar en las entradas y las dos franjas. Sus máximos sobre intervalos compactos son medibles frente a perfiles continuos. Supongamos

* $D(u,u)\ge-\delta/8$, $D(u,v)\le\delta/8$ y $D(u,v)=-\infty$ para $|u-v|>\rho$, con $0<\rho\le\log(2+N)^{-4}$. Las restricciones a cuadrados sobre intervalos separados por distancia $\ge 1$ son independientes conjuntamente para cualquier familia finita de tales intervalos.
* En todo intervalo de longitud entera $l\ge1$ se tiene [34, (1)] con lado derecho $d(1+l)^p$, $p\ge0$ fijo. Se usa [34] con $\alpha=p$ y $\delta>0$ fijo suficientemente pequeño para esa nota y §3 de la presente. Si se necesita, multiplicar $d$ por una constante según $p$. Las dos constantes de [34, (6)] se anulan para las leyes de las restricciones.

**Conclusión.** Uniformemente sobre umbrales reales $b$ y perfiles en estas condiciones,
$$
 \left|(\mathbb E_Q-\mathbb E_P)
       \left(\sup_{u,v\in I}(H(u)+D(u,v)+C(v))-b\right)_+\right|
                               \le K d\, N^{-2}.                 \tag{2}
$$
Las esperanzas incluyen ambas caras. Si las alturas de los perfiles de entrada son aleatorias y no integrables, se interpreta la diferencia condicionando primero en los perfiles. La constante puede depender de los exponentes fijos. Se toma por ejemplo $A>30+4p$ en (1).

### 2. Partición por la holgura y marca

Fijados los dos perfiles comparamos las funciones de distribución del máximo con nivel $t$, e integramos con signo opuesto en $t\ge b$. Sea
$$
                       X=t-Y-\delta.
$$
Así $H(u)+D(u,v)+C(v)\le t$ equivale a la segunda línea de [34, (2)]. Las celdas son los intervalos $[i,i+1]$ de extremos enteros dentro de $I$. La celda es libre si $\min X\ge0$ sobre ella. Las series son las componentes consecutivas de celdas no libres. Si $X<-2\delta$ en algún punto, el ensayo completo falla por la diagonal. En el resto cada serie satisface la primera línea de [34, (2)].

Exceptuando una probabilidad arbitrariamente pequeña en potencias de $N^{-1}$, se tiene
$$
           |W(v)-W(u)|\le \delta/2\qquad (|v-u|\le\rho).         \tag{3}
$$
En efecto por [30, (1)] basta el módulo de movimientos de varianza dos y derivas acotadas por $K/N$ en las unidades presentes. Se cubre por intervalos de longitud $2\log(2+N)^{-4}$ y se usa reflexión. En (3), para cualquier subintervalo compuesto de celdas completas, la función de distribución del máximo es el producto de las probabilidades de los ensayos internos a las series si $\min X\ge-2\delta$, y cero en caso contrario. Para ver esto, las series deben satisfacer $X\ge-\delta-\delta/8$ por la diagonal. Para un par con un punto libre y el otro cumpliendo esa condición, el miembro derecho del ensayo es $\ge 2\delta-\delta-\delta/8-\delta/2>\delta/4$. Dos series distintas están separadas por una unidad y usan restricciones independientes. El caso sin series da el producto vacío. Las celdas que se tocan sólo en un extremo son compatibles con esta lectura.

Telescopemos de izquierda a derecha en el sentido de dejar $P$ antes de la marca y $Q$ después. Definimos para **todos** los perfiles $\mathcal D_i(t)$ por las siguientes reglas. Es cero si $\min_I X<-2\delta$ o si no comienza una serie en $i$. En otro caso es el producto de probabilidades internas con las leyes anteriores y con la diferencia $Q-P$ en la serie que comienza en $i$. Sea
$$
                       V_i=\int_b^\infty\mathcal D_i(t)\,dt.
$$
Se tiene la cota determinista
$$
                      |V_i|\le C d(1+|I|)^{p+1}.                \tag{4}
$$
En efecto el nivel $t$ se particiona en a lo sumo $C(1+|I|)$ intervalos por los máximos de $Y$ en las celdas más $\delta$, por la condición global de mínimo y por $b$. En cada intervalo la partición en series es fija. Los factores de probabilidad restantes forman entonces una función monótona entre cero y uno, y la integral de la diferencia de funciones de distribución de la serie en cualquier subintervalo se acota por $2d(1+|I|)^p$ como en [34, §1]. Integrar por partes da (4). La misma cota, salvo el factor del número de cortes adicionales, sirve con restricciones en $t$ por intervalos o por clases de la partición. Todo $t$ que contribuya cumple además
$$
                \max_I Y-\delta\le t
                   <\max_{[i,i+1]}Y+\delta.                     \tag{5}
$$
El intervalo efectivo tiene longitud $\le2\delta$.

En (3) la suma de los $V_i$ da la diferencia buscada salvo el signo. En el complemento, para esa diferencia condicionada se usa $d(1+|I|)^p$ por hipótesis y para cada término (4). Esto cuesta $\le d N^{-4}$ eligiendo la potencia de fallo grande. También se pueden omitir las marcas con celdas dentro del margen (1) por (4)–(5). En el argumento que sigue basta que la celda restante tenga margen $2N^2-2$.

### 3. Control en una ventana muy corta

Con probabilidad de fallo arbitraria, para **todo** nivel $t$ ninguna serie con (5) y $\min X\ge-2\delta$ tiene más de $J=K$ celdas. Se puede tomar $J$ una potencia entera redondeada de $\log(2+N)$ tan grande como sea necesario. Probemos una versión más local. No existen $J$ celdas consecutivas con todos sus máximos de $Y$ en un intervalo de longitud $2\delta$.

Por [30, (1)] se puede escribir en el evento de comparación, usando los movimientos inferiores orientados en cada franja,
$$
                         Y=B_0+T_1+T_2
$$
salvo constantes, donde $B_0$ es browniano de varianza cuatro y deriva de tamaño $\le K/N$, y cada $T_i$ es monótono en alguna de las dos orientaciones. Las dos elecciones auxiliares son independientes entre franjas. No se necesita independencia entre los $T_i$ y $B_0$. En cualquier intervalo de $J$ celdas, la variación total de los $T_i$ juntos es a lo sumo $K'\sqrt J$ salvo fallo arbitrario, con $K'$ que se puede fijar antes de la potencia de $J$. En efecto se acota por los incrementos de las diferencias entre los movimientos superiores e inferiores de cada franja, usando colas gaussianas y una unión sobre los intervalos. El término de deriva $KJ/N$ es despreciable.

Agrupemos celdas en pares adyacentes disjuntos. En todos menos $K'\sqrt J/\delta$ de los pares la variación total de los $T_i$ es $\le\delta$. En esos pares los dos máximos de $B_0$ en celdas distintas deberían diferir en módulo a lo sumo $3\delta$. En cada par esto cuesta $\le C\delta$: dados los incrementos en la primera celda, el máximo relativo en la segunda tiene densidad acotada para $N$ grande por reflexión con deriva acotada. Los eventos de los pares son independientes, pues sólo usan sus respectivos incrementos. Para $J$ suficientemente grande al menos $J/3$ pares deberían pasar. La unión sobre subconjuntos cuesta $\le 2^J(C\delta)^{J/3}$ por intervalo. Tomando $\delta$ pequeño y $J$ grande resulta lo pedido.

Para perfiles que cumplen este control y (3) mejora (4) a
$$
                              |V_i|\le K d.                      \tag{6}
$$
En efecto, fijada la longitud $l\le J$ de la serie en $i$, los niveles que imponen esa serie, las dos celdas libres a sus lados cuando existen, $\min X\ge-2\delta$ y $t\ge b$ forman un intervalo. En él los productos de las series anteriores y posteriores se pueden leer como las funciones de distribución de los máximos correspondientes en la parte izquierda hasta $i$ y la parte derecha desde $i+l$, respectivamente. Las celdas libres adyacentes pertenecen a esas partes. Se usa (3) por separado en cada una. Se ponen factores uno para partes vacías. El producto es monótono en ese intervalo. Se paga $C d(1+l)^p$ por la integración de §2. Sumar en $l$ da (6). Esta mejora evita que el número de cambios lejanos en la partición cueste una potencia al tratar las ventanas fallidas.

### 4. Mayor ventana apta para el remuestreo

Fijemos una marca restante $i$. Usemos radios enteros $q=q_0,2q_0,4q_0,\ldots\le N^2/4$, con $q_0$ polilogarítmico suficientemente grande y $q_0\gg J$. Se detallan los tamaños necesarios en §5. Escribamos $I_q=[i-q,i+q]$. En cada cara, y en su orientación de lectura, sean $A_1,A_2,X_2$ los objetos de [31, §1] en las unidades actuales. Para la primera sea $U=H-A_1$ y sea $u$ su valor en el comienzo de $I_q$. Se dice que la cara pasa en $q$ si

1. $U$ es constante en $I_q$.
2. La cuerda de $A_1$ entre las puntas de $I_q$ está en todo ese intervalo a altura por lo menos $D_0\sqrt q$ sobre
$$
                         \max(A_2,X_2-u),
$$
con $D_0$ una potencia suficientemente grande del logaritmo.

Se hace la misma prueba en la otra cara, leyendo al revés y sustituyendo $H$ por $C$. Se selecciona el mayor $q$ en que ambas pasan, si existe.

#### 4.1. Ley condicionada

Para un radio determinista $q$ se fijan en ambas franjas todas las líneas desde la segunda, y la primera fuera del interior de $I_q$, incluidas sus puntas. Esto fija $X_2$ en las dos caras y $u$ en cada una, por la representación ordenada de [31]. Por [28, §1] y [31, (1)], la condición 1 se obtiene imponiendo a la primera línea el piso $X_2-u$ además de $A_2$. En la segunda condición sólo figuran los datos fijados. **Bajo** la condición 1, el perfil y el regulador $U$ fuera de $I_q$ se reconstruyen con el valor constante en la ventana y la recursión de máximos al salir. En la comprobación de cualquier radio mayor, la condición 1 se puede decidir entonces desde el exterior y las dos puntas, y la condición 2 también. Así el evento de selección de $q$ es, sobre las dos constancias, un evento exterior. No se condiciona en la ubicación del máximo ni en el resultado de ningún ensayo de nivel.

Resulta que dados los exteriores y la selección de $q$, las leyes internas son dos puentes independientes de varianza dos condicionados a los pisos indicados, más las constantes correspondientes para obtener $H,C$. Se usa un condicionamiento de probabilidad positiva cuando la cuerda tiene el margen prescrito. Los eventos de mero toque se pueden descartar como en [28, §2], o mantener la desigualdad débil para el segundo piso. La probabilidad de rechazo de los puentes sin pisos es $\le C e^{-cD_0^2}$ por reflexión. Al calcular $V_i$ podemos usar los dos puentes sin pisos con error $C d(1+|I|)^{p+1} e^{-cD_0^2}$ por (4). La cota se aplica incluso a los puentes rechazados en la comparación en variación total.

#### 4.2. Costo de seleccionar el radio

Podemos usar simultáneamente las oscilaciones $\le K_0\sqrt q$ en $I_q$ de $H,C$ y las dos primeras líneas de ambas caras, y en la celda marcada a escala uno, salvo fallo arbitrario. Se usan [30, (1)], [31, §2.1] y la unión polinómica. Si las dos caras no pasan en un radio, en alguna de ellas hay un punto del intervalo donde
$$
                    \min(A_1-A_2,H-X_2)\le K\sqrt q              \tag{7}
$$
o la correspondiente expresión para $C$. Si falta constancia se usa [31, (1)] para tener un punto de igualdad $H=X_2$. Si falla la cuerda bajo constancia, su diferencia con $A_1$ es $\le K_0\sqrt q$ y se usa el piso causante del fallo.

Si no hay selección y $V_i\ne0$, por (5) la celda marcada contiene un punto a distancia vertical $\le 2\delta$ del máximo. La falla en $q_0$ y (7) permiten usar [31, (6)] con $r=\sqrt{q_0}/N$, dando probabilidad $\le K q_0^2/N^4$ más fallos arbitrarios. El horizonte de una unidad de las coordenadas de [31] entra en $I$. Por (6), y por (4) para los fallos arbitrarios, el aporte esperado sin selección es $\le K d/N^4$.

Para una selección en $q$ pongamos $Y_-=Y(i-q)$ y exijamos, antes de remuestrear, las condiciones exteriores
$$
 \begin{split}
      &\max_{I\setminus{\rm int}(I_q)}Y\le Y_-+D_1\sqrt q,\\
      & |H(i+q)-H(i-q)|+|C(i+q)-C(i-q)|\le D_1\sqrt q,
 \end{split}                                                     \tag{8}
$$
con $D_1$ polilogarítmico mayor que $4K_0+4$. Si fallan y hay contribución, se ha perdido una de las cotas de oscilación por (5). Se descarta con (4) antes del cambio de ley. El evento de selección en $q$ y (8) tiene probabilidad
$$
                                \le K q^2/N^4 .                  \tag{9}
$$
Para el mayor radio de la lista basta uno. En los demás falla el ensayo en $2q$. Salvo las oscilaciones excepcionales, (8) pone $Y_-$ a $\le K\sqrt q$ del máximo global y existe el punto de (7) en $I_{2q}$. Se usa nuevamente [31, (6)] ahora en el intervalo $I_{2q}$ con $r=\sqrt q/N$. En particular $i-q$ tiene el margen de una unidad en las coordenadas normalizadas. Los intervalos de comparación se toman en la ampliación inicial, y las excepciones se absorben en (9).

La estimación (9) es sobre la ley de los datos **antes** de cambiar los puentes. No se multiplica una probabilidad de mala separación condicionada al máximo por otra probabilidad de puente tratándolas como independientes.

### 5. Ventana de dos puentes con exterior arbitrario

Fijemos los datos de (8) y usemos los puentes sin pisos de §4.1. Vamos a probar
$$
                     |\mathbb E_{\rm puentes} V_i|
                                 \le K d\,q^{-2}.                \tag{10}
$$
Esta estimación es uniforme en los perfiles exteriores. No se presupone (3) en los puentes nuevos. $V_i$ se definió en §2 aun sin esa condición.

Por (8) y las colas de los puentes se puede restringir a
$$
                        |t-Y_-|\le D_2\sqrt q                  \tag{11}
$$
con $D_2$ polilogarítmico suficientemente grande. En efecto fuera del fallo arbitrario de la oscilación $\le (D_2-2)\sqrt q$ de $Y$ en la ventana, (5) y $Y_-\le\max_I Y$ lo garantizan. El costo esperado de suprimir el complemento es $\le d N^{-6}$ por (4), con dos cortes adicionales en el umbral.

Elijamos $J'\le K$ grande. Entre las primeras $J'$ celdas de $I_q$ debe haber una libre, y lo mismo entre las últimas, salvo fallo arbitrario para los niveles que contribuyen. Si no, los máximos de $Y$ en una de esas listas pertenecen todos a una banda de longitud $2\delta$. Para un movimiento de varianza cuatro la cota por pares del §3 vale sin las correcciones monótonas. En los primeros $J'$ pasos del puente, la densidad respecto del movimiento con deriva igual a la pendiente de la cuerda es a lo sumo $\sqrt{2q/(2q-J')}$, por el cociente de las densidades de llegada al valor medio de la cuerda. La deriva es de tamaño $\le D_1/(2\sqrt q)$ por (8). Se aplica el mismo argumento desde el otro extremo. Basta $J'$ una potencia del logaritmo grande y $q_0>4J'$ con $q_0\gg D_1^2$. La contribución que se retira usa sólo clases de la partición de §2 y se paga con (4) por el fallo arbitrario.

Enumeremos las posiciones de la **primera** y la **última** celda libre en esas listas. Escribamos $[u,u+1]$ y $[v-1,v]$ para ellas. Para cada una de las $\le (J')^2$ elecciones, imponemos además
$$
                  |Y(u)-Y(v)|+|W(u)-W(v)|\le D_3\sqrt q          \tag{12}
$$
con $D_3$ polilogarítmico grande según $D_1$. La probabilidad de fallo antes de exigir libres las celdas es arbitrariamente pequeña. Para el costo usamos de nuevo (4) sobre las clases de la partición y (11), pues para $u,v$ fijos (12) no depende de $t$. Elegimos $q_0$ mucho mayor que $D_3^2$ y que las demás potencias necesarias. No hay dependencia circular. Las constantes de oscilación para §4 se obtienen uniformemente para todos los radios entre $1$ y $N^2/4$.

Ahora, para cada $t$ en (11) con $t\ge b$, fijamos las partes de los puentes exteriores a $(u,v)$. La condición de no haber celda libre en las listas antes de $u$ y después de $v$ sólo usa estas partes. Lo mismo vale para (12). Exigir que sean libres la primera y última celdas de $[u,v]$ se deja **dentro** de la esperanza de los puentes restantes. Esto separa las series exteriores incluso si atravesaban el extremo original de $I_q$. Sus restricciones de mínimos y probabilidades internas dan factores exteriores de módulo $\le1$. Si los valores $a=X(u), b'=X(v)$ no son ambos no negativos, la prueba vale cero. En otro caso, dadas las puntas, $X$ y $W-W(u)$ en $[u,v]$ son puentes independientes de varianza cuatro. El ensayo interior es exactamente $\mathcal B_{i-u}(a,b',W(v)-W(u);v-u)$ de [34, §3]. En particular las dos celdas libres son parte de ese ensayo, sin renormalización. La marca está a distancia comparable con $q$ de ambas puntas y $v-u\asymp q$. Por (12) se cumplen las condiciones sobre las puntas de [34, (7)]. La esperanza signada tiene módulo $\le K d q^{-5/2}$.

Se integra sobre un intervalo de longitud $\le 2D_2\sqrt q$ y se suman las elecciones de $u,v$. Las desintegraciones e integraciones son legítimas por la medibilidad de las pruebas y el intervalo de integración acotado. Para las estimaciones previas bastó la longitud en (5). Se deduce (10).

### 6. Suma y alcance

El error del cambio a puentes sin pisos, las excepciones de oscilaciones y las otras de potencia arbitraria suman $\le d N^{-4}$ por sitio, tomando márgenes suficientes. Para el resto, por (9) y (10), la selección en cada $q$ cuesta a lo sumo $K d/N^4$ en módulo. Se suma sobre un número logarítmico de radios y se añade el caso sin selección de §4.2. Los $\le K N^2$ sitios restantes dan (2).

Este argumento trata una ley de alcance y amplitud acotados en unidades de la celda. Una cota de cercanía en probabilidad entre el modelo real y un recorte a ese alcance no permite usar (2) al precio relativo $d$. El ajuste (6) de [34], el margen terminal (1) y el control de la distancia de las leyes en las ventanas requeridas siguen siendo datos del enunciado.

---

<a id="capitulo-107"></a>

## [107] Separación de cuadrados de la hoja por bisección de las filas

Damos una prueba de la segunda afirmación de [36, §2] que sólo necesita las leyes de los valores. Como entradas usamos la convergencia de la hoja browniana con momentos de [DOV, Teo. 1.3], la cota de una hoja a duración uno de [87, §6] y la cola de un punto de [DOV, Teo. 2.5]. La prueba de [87, §6] parte de las hojas a tiempos diádicos y es independiente de los argumentos de la comparación de leyes.

### 1. Una caja con entrada y salida alineadas

Sea $m$ potencia de dos. En $m$ movimientos brownianos estándar independientes, consideremos el máximo de la suma de incrementos desde tiempo físico cero hasta tiempo físico $m$, con un intervalo por fila y tiempos de corte $0=u_0\le\cdots\le u_m=m$. Para todo $D\ge1$ fijo,
$$
 \limsup_{m\to\infty}
 \Pr\left\{\exists\text{ óptimo con }
              \max_{0\le i\le m}|u_i-i|>D m^{2/3}\right\}
                                   \le C e^{-cD^3}.               \tag{1}
$$
Las constantes son numéricas. Se permiten intervalos de duración cero. En cada fila el máximo desvío a lo largo del intervalo, respecto del índice inicial o final de esa fila, agrega a lo sumo uno al máximo de los desvíos en sus extremos.

En una banda de $d$ filas sean $L_d^B(u,v)$ el máximo y $R_d(u,v)=L_d^B(u,v)-2\sqrt{d(v-u)}$. Las notaciones no indican el índice inicial de fila. Para dos intervalos deterministas de longitud $\le d^{2/3}$ con todas sus duraciones en $[d/8,5d]$ y $d$ suficientemente grande, se tiene
$$
       \Pr\{\sup_{u,v}|R_d(u,v)|>z d^{1/3}\}\le C e^{-c z^{3/2}},
                                  \qquad z\ge1.                  \tag{2}
$$
En efecto, sea $\lambda$ la duración entre los centros dividida por $d$. Trasladando el origen y usando [28, (1)], en las unidades $2\lambda d^{2/3},\sqrt\lambda d^{1/3}$ se está en un compacto fijo. El error al reemplazar el centro tangente por $2\sqrt{d(v-u)}$ es acotado en estas unidades, uniformemente por Taylor. En ese compacto [DOV, Teo. 1.3] da una cola $\le C e^{-c z^{3/2}}$ para la diferencia uniforme con la hoja. Para ésta vale la misma cota por [87, §6] a duración uno. Esto prueba (2).

Usaremos además que, con probabilidad tendiente a uno, en todas las bandas diádicas de $d\ge\sqrt m$ filas,
$$
        \sup_{\substack{0\le u\le v\le m\\v-u\le5d}}
                           |R_d(u,v)|=o(d),                       \tag{3}
$$
con un resto simultáneo determinista. En puntas enteras a distancia $V\le 5d+2$ usamos el escalamiento $\sqrt V L_d^B(0,1)$ y [DOV, Teo. 2.5] a nivel $\log^2 m$, con unión polinómica. El error se acota por $C d^{1/3}\log^2 m$. A puntas reales se prolonga hacia afuera para mayorar y desde el interior para minorar, con las filas primera y última. El máximo de las oscilaciones de una fila en intervalos de longitud dos es $O(\log m)$ uniformemente en esta ventana con probabilidad tendiente a uno por reflexión. Si no cabe un intervalo interior de puntas enteras se puede emplear una sola fila. Cambiar la duración en dos cuesta $O(\sqrt d)$ en el centro. Se sigue (3), también si $V=0$.

### 2. Ensayo simultáneo para las duraciones comparables

En el nivel $k\ge0$ tomemos los $2^k$ bloques consecutivos de $d=m/2^k$ filas, mientras $d\ge\sqrt m$. Sea $i$ el número de filas antes de un bloque. Para las dos puntas $u,v$ de la banda escribamos
$$
       p=\lfloor (u-i)/d^{2/3}\rfloor,\qquad
       q=\lfloor (v-i-d)/d^{2/3}\rfloor .
$$
Para $b\ge1$, fuera de una excepción de probabilidad $\le C e^{-c b^3}$ tenemos a la vez para todas las bandas citadas y $d/4\le v-u\le4d$
$$
 |R_d(u,v)|\le C d^{1/3}
       \left(b^3+k+\log(2+|p|)+\log(2+|q|)\right)^{2/3}.         \tag{4}
$$
Para cada $p,q$ que intervienen, los dos intervalos completos de las celdas cumplen las restricciones de (2) si $m$ es grande. Usamos (2) con el factor entre paréntesis a la potencia indicada y con constante suficientemente grande para que cada fallo cueste a lo sumo
$$
 C e^{-c b^3}4^{-k}(2+|p|)^{-2}(2+|q|)^{-2}.
$$
Sumamos en $p,q$ enteros, los $2^k$ bloques y el nivel. Esto prueba (4) sin elegir antes una trayectoria.

### 3. Interpolación de los cortes

Trabajamos en (3)–(4). Para cada trayectoria óptima fijemos $Z=\max_i|u_i-i|/m^{2/3}$, acotado a priori por $m^{1/3}$. En un bloque de altura $d$ del nivel $k$ que admita dos hijos de altura $d/2\ge\sqrt m$, sean $v_1,v_2$ sus duraciones hijas y $v=v_1+v_2$. Supongamos $v/d\in[1/2,2]$. La pérdida en la forma por la partición es
$$
  2\sqrt{dv}-2\sqrt{(d/2)v_1}-2\sqrt{(d/2)v_2}
                        \ge c (v_1-v/2)^2/d.                    \tag{5}
$$
Basta la concavidad estricta cuantitativa de la raíz en $[0,4]$ para las dos razones $2v_i/d$, pasando por continuidad a los extremos. La pérdida está acotada por la suma de los tres módulos de los residuos, pues la restricción de una trayectoria óptima al bloque y a sus dos hijos es óptima con las puntas heredadas.

Por (3) esto asegura $2v_i/d\in[1/4,4]$ para ambos hijos. Se puede ahora usar (4). En cada uno de los tres bloques los módulos de los índices de celda son a lo sumo $1+Z\,2^{2(k+1)/3}$. De (4) y (5) se obtiene
$$
  |v_1-v/2|\le C d^{2/3}
                   \big(b^3+k+\log(2+Z)\big)^{1/3}.             \tag{6}
$$
La condición sobre $v/d$ se conserva en todos los niveles para $m$ suficientemente grande según $b$. En efecto se parte de la razón uno y, hasta la primera salida, el cambio absoluto en la razón es a lo sumo dos veces (6) dividido por $d$. Usando $Z\le m^{1/3}$ y sumando en la rama se tiene una cota $C m^{-1/6}(b^3+C\log m)^{1/3}=o(1)$ para la variación total. Esto impide tal salida.

Al interpolar linealmente los cortes de un nivel, el cambio uniforme al pasar al siguiente es el mayor módulo de la diferencia en (6). En el último nivel la altura de cada bloque es menor que $2\sqrt m$, su duración a lo sumo $4\sqrt m$ y los cortes se mantienen entre sus extremos. La interpolación del nivel inicial era la identidad. Al sumar en los niveles y dividir por $m^{2/3}$ resulta
$$
 Z\le C\big(b+1+\log^{1/3}(2+Z)\big)+4m^{-1/6}.
$$
Se deduce $Z\le C' b$ para toda trayectoria óptima simultáneamente. Por (3)–(4) esto da (1), tomando $b=D/C'$ para $D\ge C'$ y aumentando la constante para los demás $D$.

### 4. Independencia aproximada de las restricciones

Para intervalos compactos $I_r=[a_r,b_r]$, $1\le r\le l$, separados por una distancia $H\ge1$ entre cualesquiera dos, la ley de las restricciones de la hoja de Airy a sus cuadrados y el producto de las leyes marginales admiten un acoplamiento con probabilidad de diferencia
$$
                           \le C l e^{-cH^3}.                    \tag{7}
$$
Lo demostramos primero en los movimientos de las $m$ filas, en las coordenadas $u_0=2m^{2/3}x$, $u_m=m+2m^{2/3}y$. A cada intervalo le asignamos en cada fila $i$ el tubo determinista
$$
             (i-1)+2m^{2/3}\big(I_r+[-H/4,H/4]\big).
$$
Son disjuntos por fila. En las dos puntas alineadas $x=y=a_r$ y $x=y=b_r$, el óptimo queda dentro del tubo con fallo de probabilidad en límite superior $\le C e^{-cH^3}$, por (1) trasladado y el margen para el desplazamiento unitario. Se usa, por ejemplo, $D=H/4$ para $H\ge4$, y la cota trivial para los $H$ acotados.

En cada par de puntas se puede elegir el óptimo mayor para el orden coordenado de los cortes. En efecto, tomar mínimos y máximos entre dos listas de cortes preserva la suma de pesos y la admisibilidad para las correspondientes puntas mínimas y máximas. Para puntas iguales se obtiene el mayor óptimo por compacidad y máximo coordenado entre los que alcanzan el mayor valor de cada corte. Para puntas ordenadas el máximo coordenado de óptimos también es óptimo para el par superior y por ello los mayores óptimos quedan ordenados. En consecuencia se confina un óptimo para **todo** $x,y\in I_r$ cuando los dos mayores óptimos diagonales están confinados. Todas las puntas están en orden temporal para $m$ suficientemente grande según la lista fija.

Formemos para cada $r$ una copia de las filas con los mismos incrementos en su tubo y con incrementos nuevos independientes fuera. Las copias son independientes y de la ley original, por independencia de incrementos en intervalos disjuntos y entre filas. Cuando para un cuadrado hay contención de sus óptimos diagonales tanto en el original como en la copia, se obtiene igualdad de todos sus valores en los dos ambientes por comparación de los máximos restringidos. La unión de los fallos tiene la cota de (7) en límite superior.

En las unidades de [28, (1)] se obtiene la convergencia de los dos marginales en los espacios de funciones continuas de esos cuadrados por [DOV, Teo. 1.3]. Para el primero se usa un único compacto que los contiene a todos, para el segundo la independencia. Por tensión conjunta tomamos un límite sobre una subsucesión. La igualdad es cerrada y por ello su probabilidad en el límite es al menos el límite superior a lo largo de esa subsucesión. Se prueba (7). Aplicándola a $H=\epsilon^{-2}$ se obtiene precisamente la segunda afirmación de [36, §2], sin requerir convergencia de trayectorias.

---

<a id="capitulo-36"></a>

## [36] Calibración de los dos escalares de contacto

Se calcula la respuesta del modelo de [34] a una pendiente en el caso de la hoja de Airy. Esto permite ajustar ambas constantes exactamente para pares de leyes próximos a ella. La escala de la celda se mantiene fija cuando se aproximan las leyes. Se cuantifica el costo de la calibración al variar después la celda.

### 1. El escalar como diferencia de esperanzas

Usamos $E$ exponencial y $\delta$ fijo pequeño de [34]. Para un sistema $J$ de leyes de contacto formemos
$$
 \mathcal C_J(\zeta)=
 \sum_{j\ge1}\iint xy\, T^J_j(\zeta)(dx,dy),\qquad
 T=A+A*G*A+A*G*A*G*A+\cdots ,                                  \tag{1}
$$
donde $A=A^J(\zeta)$ es de [34, §1], ya integrado en el desplazamiento, y $G_j$ de [33]. Las estrellas incluyen la suma en las duraciones. Esta definición no supone independencia entre ventanas de la ley que dio origen a los $J_l$. Describe un modelo auxiliar con una muestra independiente por serie de celdas no libres. En el disco $|\zeta|\le1$ tenemos por [33]–[34]
$$
 \begin{split}
    |\mathcal C_J(\zeta)|&\le C,\qquad
    | \mathcal C_Q(\zeta)-\mathcal C_P(\zeta) |\le C_\alpha d ,
 \end{split}                                                     \tag{2}
$$
con la segunda cota bajo [34, (1)]. La diferencia es precisamente (5) de [34]. La holomorfía interior da las mismas cotas en $|\zeta|\le1/2$ para cada orden fijo de derivadas. En particular trasladar verticalmente el núcleo $D$ a $D+a$ cambia estas cantidades a lo sumo en $C|a|$ porque las pruebas son 1-Lipschitz en esa traslación. Sumar $b(v-u)$ al núcleo equivale a sustituir $\zeta$ por $\zeta-b/2$, por [34, §1] para argumentos reales y luego por continuación en la zona común.

Fijemos $n\ge2$ entero. Dados $B,W$ como en [34] con deriva adicional $4\theta$ en $W$, $\theta$ real y $|\theta|\le1/2$, iniciemos la brecha en $x\ge0$. Escribamos $S^J_n(x;\theta)$ para la probabilidad de los ensayos de [34, §3] sin marca, con todas las series de ley $J$, **incluidas** las condiciones de primera y última celda libres. Si no hay series, la probabilidad de la parte toda libre es $\int k_n(x,y)\,dy$ sobre $y\ge0$. Entonces
$$
 \int_0^\infty
     \left(S^J_n(x;\theta)-\int_0^\infty k_n(x,y)\,dy\right)dx
               =\tfrac12\mathcal C_J(\theta)+O(n^{-1/2}).        \tag{3}
$$
El error es uniforme en $J$.

En efecto, al integrar en ambas puntas resulta
$$
   \sum_{\substack{a+j+b=n\\a,j,b\ge1}}
            \iint L_a(u)L_b(v)\,T^J_j(\theta)(du,dv),
 \quad
      L_a(u)=2\Phi(u/(2\sqrt a))-1
              =\frac{u}{\sqrt{2\pi a}}+O(u^3 a^{-3/2}),
$$
donde $\Phi$ es la función de distribución normal estándar. Usamos reflexión y $0\le L_a(u)\le u/\sqrt{2\pi a}$. Para $r\ge2$, al sumar sobre $a+b=r$ resulta $uv/2$ con error $\le C e^{u+v} r^{-1/2}$. En efecto
$\sum_{a=1}^{r-1}(a(r-a))^{-1/2}=\pi+O(r^{-1/2})$ por comparación con la integral en ambas mitades monótonas. La suma con uno de los exponentes $3/2$ es $O(r^{-1/2})$.

Para terminar se tiene
$$
                 \iint e^{u+v}|T^J_j(\zeta)|(du,dv)\le C j^{-3/2}.
$$
Se mayoran las medidas por su variación ponderada, cada $G_j$ por $\sup_{u,v}e^{-u-v}k_j(u,v)\le C j^{-3/2}$, y se usa que la convolución de dos sucesiones $j^{-3/2}$ en los enteros positivos está dominada por $C'j^{-3/2}$ al separar las dos mitades. La cota sobre $A_l$ de [34, (3)] admite una constante tan pequeña como se quiera por la elección de $\delta$. Se suma geométricamente. Para la aproximación en (3) el tramo $j>n/2$ cuesta así $O(n^{-1/2})$ incluyendo la cola infinita, y en el resto el error es igual o menor. La expansión se obtuvo como en [34, §3] por los tramos libres. En particular la integral de la diferencia es finita.

### 2. Restricciones separadas de una hoja de Airy

Escribimos $\mathcal S$ para la hoja parabólica de escala uno, $\mathcal S_\epsilon(u,v)=\epsilon\mathcal S(u/\epsilon^2,v/\epsilon^2)$ y $J^\epsilon$ para sus leyes en intervalos de longitud $l$. Su parábola es $-(v-u)^2/\epsilon^3$. Usaremos [D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309v7), abreviado [DOV]. Dos consecuencias son las siguientes.

* En un cuadrado de argumentos de tamaño polinómico en $\epsilon^{-1}$ alrededor del origen se tiene
$$
       \sup_{u,v}\left|\mathcal S_\epsilon(u,v)
                               +(v-u)^2/\epsilon^3\right|
                       \le K\epsilon                              \tag{4}
$$
salvo probabilidad $\le C_A\epsilon^A$ para todo $A$, $K$ polilogarítmico en $\epsilon^{-1}$ según $A$ y el grado del polinomio. La norma en (4) también tiene momentos de orden fijo acotados por las correspondientes potencias de $K\epsilon$. Es [DOV, Prop. 10.6] a duración uno con el escalamiento indicado.
* Para $r$ intervalos compactos separados por al menos una unidad, la ley de las restricciones de $\mathcal S_\epsilon$ a los $r$ cuadrados se puede acoplar a la de $r$ copias independientes en esos cuadrados con probabilidad de diferencia $\le C r e^{-c\epsilon^{-6}}$.

Para la segunda afirmación, al pasar a la escala uno los intervalos quedan a distancia al menos $\epsilon^{-2}$. Basta aplicar [107, (7)] con $H=\epsilon^{-2}$ y reescalar las copias.

### 3. El máximo con datos brownianos

Sea $H,C$ un par de movimientos de dos lados independientes de varianza dos y sin deriva, anclados en cero, independientes de la hoja. Pongamos
$$
 \begin{split}
       Y&=H+C,\quad Y_*=\sup_{[0,n]}Y,\qquad
       Y_\partial=\sup_{[0,1]\cup[n-1,n]}Y,\\
       M_\theta&=\sup_{u,v\in[0,n]}
          \{H(u)+\mathcal S_\epsilon(u,v)-2\theta(v-u)+C(v)\}.
 \end{split}
$$
En lo que sigue $n=\lceil\epsilon^{-L}\rceil$ para un $L>0$ fijo que se puede elegir tan grande como se necesite. Para todo $A>0$, con factores $K$ que pueden depender de $A,L$, afirmamos que
$$
 \tfrac12\mathcal C_{J^\epsilon}(\theta)
      =\mathbb E(Y_*+\delta-M_\theta)
               +O(K n^{-1/2})+O_A(\epsilon^A)
                    \qquad(|\theta|\le 1/2).                     \tag{5}
$$

Para ver esto, tomemos $B=-Y$ y $W=H-C+4\theta\,{\rm id}$, de modo que $B,W$ son los procesos de §1. La variable $x$ de (3) corresponde al umbral $t=x+\delta$. Fijados los movimientos y $x$, la condición de primera y última celda libres exige $t\ge Y_\partial+\delta$. Toda la parte libre ocurre si y sólo si $t\ge Y_*+\delta$. El integrando condicional de (3) es no negativo y se anula fuera de $[Y_*-\delta,Y_*+\delta]$ por la condición de mínimos de [34, (2)].

Salvo fallo arbitrario en potencias de $\epsilon$,
$$
 \begin{split}
     |M_\theta-Y_*|&\le\delta/4,\\
     H(u)+\mathcal S_\epsilon(u,v)-2\theta(v-u)+C(v)
                  &\le \min(Y(u),Y(v))+\delta/4
                             \qquad(u,v\in[0,n]).
 \end{split}                                                     \tag{6}
$$
En efecto (4) y el módulo browniano acotan el exceso sobre cualquiera de las dos alturas por
$$
         K\epsilon-r^2/\epsilon^3+K\sqrt{r+\epsilon^2}+r,
                          \qquad r=|u-v|,
$$
que es $\le K'\epsilon$ tomando $r=\epsilon^2 z$. Para el módulo se hace la unión sobre todas las parejas de puntos de la malla de paso $\epsilon^2$ en la ventana ampliada. Se exige por reflexión una oscilación entre ellos a lo sumo $K$ por la raíz de la longitud del intervalo. La unión es polinómica y toda pareja real queda encerrada por dos puntos de malla a distancia $\le r+2\epsilon^2$. Se usa la diagonal para la cota inferior. La misma cuenta funciona en $[-1,n+1]$. Los máximos en juego tienen segundos momentos acotados por un polinomio de $\epsilon^{-1}$, por las normas brownianas y (4) con la parábola, de modo que las excepciones cuestan una potencia arbitraria en esperanza reajustando el exponente.

Para $Y_*-\delta\le t<Y_*+\delta$, si hay condición libre en los dos extremos y la condición global $X\ge-2\delta$, comparemos el producto de ensayos internos de las series con el ensayo de una sola hoja en todo el cuadrado. Por §2 se puede sustituir el producto por las restricciones a las mismas series de una única hoja, a costo en probabilidad $\le Cn e^{-c\epsilon^{-6}}$ para cada $x$ y cada configuración de los movimientos. Esto es aplicable porque la partición depende sólo de ellos. En (6) todo par con algún extremo en una celda libre está por debajo de $t$. También lo está un par entre dos series separadas, por $r\ge1$ y la cota anterior con la parábola, ya que basta quedar por debajo de $Y_*-\delta$. Fuera del intervalo de integración señalado la comparación de la primera línea de (6) con $Y_*$ basta. Las excepciones de (6) se pagan en la integral sobre ese intervalo de longitud $2\delta$, y fuera por los momentos antes citados. Podemos así sustituir la izquierda de (3) por
$$
       \mathbb E(Y_*+\delta-\max(M_\theta,Y_\partial+\delta))
                                  +O_A(\epsilon^A).
$$
No hay término en el borde $x=0$ porque $Y_\partial\ge0$. Además, para cualquier $D\ge1$ fijo,
$$
           \Pr\{Y_\partial\ge Y_*-D\}\le C(D+1)n^{-1/2}.
$$
En el extremo inicial condicionamos hasta tiempo uno. El máximo futuro relativo al valor en uno tiene densidad $\le C/\sqrt n$ en el semieje positivo por reflexión, y la primera oscilación tiene media acotada. Para el otro extremo se revierte el proceso restando el valor terminal. En (6) por tanto retirar la restricción exterior cuesta $O(n^{-1/2})$ en esperanza, y (3) da (5).

### 4. Respuesta a la inclinación

Afirmamos que para todo $R>0$, uniformemente para $|\theta|\le 1/2$ real,
$$
 \mathcal C_{J^\epsilon}(\theta)
       =\mathcal C_{J^\epsilon}(0)-2\epsilon^3\theta^2
                  +O_R(\epsilon^R).                             \tag{7}
$$
Por la identidad de traslación de [DOV, Lema 9.1] con parámetro $\epsilon\theta$ se tiene como funciones
$$
  \mathcal S_\epsilon(u,v)-2\theta(v-u)
      \ \stackrel d=\ \mathcal S_\epsilon(u,v+s)+\epsilon^3\theta^2,
                    \qquad s=\epsilon^3\theta .
$$
Al cambiar variable de salida se puede escribir $C(v'-s)=\widetilde C(v')+C(-s)$, donde $\widetilde C$ es de nuevo browniano de dos lados independiente de $H$ y de la hoja. La posible dependencia entre $\widetilde C$ y $C(-s)$ no influye en la **esperanza**, pues se extrae este último sumando antes de promediar. Así
$$
         \mathbb E M_\theta=\epsilon^3\theta^2+
              \mathbb E M_0^{[s,n+s]},
$$
con la indicación superior para el dominio de la salida y sin cambiar el de la entrada.

El efecto de ese dominio es $\le K n^{-1/2}+C_A\epsilon^A$ en esperanza. En efecto se puede imponer (6) en $[-1,n+1]$ con $\theta=0$, y acotar por $K$ las oscilaciones de $Y$ en $[-1,1]$ y $[n-1,n+1]$ salvo fallo arbitrario. Los dos dominios admiten la diagonal en $[1,n-1]$. Los puntos ganados o perdidos en la salida sólo pueden mejorar el máximo si $Y_\partial\ge Y_*-2K-2$, por la cota con $Y(v)$ de (6) y la diagonal. En ese caso la diferencia de máximos es $O(K+1)$ al comparar también con la diagonal en $1,n-1$. Se aplica el cálculo de §3 que vale igualmente para $D$ creciente. Eligiendo $L>2R+2$ y $A$ suficientemente grande en (5) queda (7).

Por (2) las derivadas de orden fijo están uniformemente acotadas en un disco interior. Aplicar cocientes de diferencias centradas en cero en (7) con paso $\epsilon^{R+1}$ y error de función de orden $\epsilon^{4R+6}$ da
$$
 \mathcal C'_{J^\epsilon}(0)=O_R(\epsilon^R),\qquad
 \mathcal C''_{J^\epsilon}(0)=-4\epsilon^3+O_R(\epsilon^R) .       \tag{8}
$$
La estimación de curvatura usa derivadas en **inclinación**. No se deriva una aproximación en el parámetro de traslación vertical.

### 5. Monotonía cuantitativa en altura

Para un sistema $J$ denotemos por $J+a$ el traslado vertical de todos sus núcleos. Supongamos que en $[0,1]$ el núcleo es próximo a $\mathcal S_\epsilon$ para la prueba de [34, (1)], con error suficientemente pequeño. Para $\epsilon$ pequeño se tiene, con constantes positivas uniformes,
$$
 c_0(a_2-a_1)
     \le \mathcal C_{J+a_1}(\theta)-\mathcal C_{J+a_2}(\theta)
     \le C(a_2-a_1)                                              \tag{9}
$$
si $-\delta/8\le a_1<a_2\le\delta/8$, $|\theta|\le 1/4$ real.

El límite superior es (2). Para el inferior todos los términos son monótonos con el mismo signo por (2) de [34]. Basta el de una única serie de duración uno y ningún tramo intermedio. Con $B,W$ de §1 y $m=-\min_{[0,1]}B$, el intervalo de integración previo a la condición de $D$ es
$$
             [m-2\delta,m)\cap[0,\infty)\cap[-B(1),\infty).
$$
El umbral en $x$ de la condición de $D+a$ es $U+a-\delta$, con $U$ el máximo de $D$ contra $(-B+W)/2,(-B-W)/2$. Hay probabilidad acotada inferiormente de que $1\le m\le 2$, $|B(1)|\le1/4$ y $|U-m|\le\delta/4$. En efecto los dos primeros eventos juntos tienen probabilidad positiva por soporte, y para la hoja la tercera condición salvo $\delta/8$ tiene probabilidad que tiende a uno por (6) en longitud uno, uniformemente en $\theta$. Para $J$ se comparan después de fijar los movimientos las dos colas mediante las diferencias finitas de [29, (4)] con margen $\delta/8$ y la hipótesis de proximidad. En este evento ambos umbrales quedan dentro del intervalo y el peso $x(x+B(1))$ está separado de cero allí si $\delta$ es suficientemente pequeño. Tras integrar la diferencia se obtiene (9).

### 6. Ajuste exacto para leyes próximas

Sea $\epsilon$ suficientemente pequeño y fijo. Sean $P,Q$ sistemas como en [34] con la condición (1) de esa nota. Tomamos $\delta$ pequeño fijo en función de $\alpha$. Supongamos $d$ suficientemente pequeño según $\epsilon$ y $Q$ suficientemente próximo a $J^\epsilon$ en las pruebas de [34, (1)] para cada una de una lista finita de duraciones iniciales, con tolerancia y lista según $\epsilon$. Entonces existen $a,b$ tales que para $Q^*$ obtenido de $Q$ sumando $a+b(v-u)$ se tiene
$$
 \begin{split}
       \mathcal C_{Q^*}(0)&=\mathcal C_P(0),\qquad
       \mathcal C'_{Q^*}(0)=\mathcal C'_P(0),\\
       |a|&\le C_\alpha d,\qquad |b|\le C_\alpha \epsilon^{-3} d .
 \end{split}                                                     \tag{10}
$$
Se puede tomar $a=b=0$ si $d=0$. Las constantes no dependen de $\epsilon$. Si $\epsilon$ es una potencia negativa de un logaritmo, la pérdida en (10) es sólo polilogarítmica.

Por (2) y la suma exponencial de [34, (3)] se puede exigir que las dos primeras derivadas de $\mathcal C_Q$ en cero disten $\le\epsilon^{10}$ de las de $\mathcal C_{J^\epsilon}$. En efecto en los productos se telescopa con una diferencia de operadores, se paga una cola exponencial en la duración de dicha diferencia y se usa [34, §1] en las duraciones restantes de la lista. Las cotas en el disco permiten derivar en cero. Se incluye también la condición de §5. Por (8) podemos suponer
$$
            |\mathcal C'_Q(0)|\le 2\epsilon^{10},\qquad
                      \mathcal C''_Q(0)\le-3\epsilon^3.
$$
Elijamos $D$ suficientemente grande fijo según las constantes de (2) y (9). Para $|s|\le Dd/\epsilon^3$ tenemos $\mathcal C''_Q(s)\le-2\epsilon^3$ tomando $d$ pequeño según $D,\epsilon$ por la cota de tercera derivada. Además
$$
        |\mathcal C_Q(s)-\mathcal C_P(0)|
             \le C_\alpha d+2\epsilon^{10}|s|+C s^2 .
$$
Para $D$ fijo, $\epsilon$ suficientemente pequeño y luego $d$ suficientemente pequeño, los dos últimos términos suman $\le d$. Por (9) hay un único $a(s)$ en el intervalo de ese lema que iguala $\mathcal C_{Q+a(s)}(s)$ a $\mathcal C_P(0)$ y $|a(s)|\le C'_\alpha d$, con $C'_\alpha$ independiente de $D$. Es continuo por la monotonía estricta y la continuidad conjunta dada por (2).

En lo que sigue la prima designa la derivada parcial en la inclinación a traslado vertical fijo. La función continua
$$
                 \mathcal C'_{Q+a(s)}(s)-\mathcal C'_P(0)
$$
difiere de $\mathcal C'_Q(s)-\mathcal C'_Q(0)$ en a lo sumo $C''_\alpha d$ por (2) y su versión derivada. Por la curvatura, en los extremos del intervalo este último incremento tiene signos contrarios y módulo $\ge 2Dd$. Eligiendo desde el principio $2D>C''_\alpha$ resulta un cero. Con $b=-2s$ y $a=a(s)$ se obtiene (10). La demostración sólo usa continuidad, sin necesidad de una densidad en la ley del núcleo a ajustar.

La conclusión de (10) se refiere a las dos constantes del modelo auxiliar. Para una aplicación se necesitan las distancias de las leyes reales y el control de la diferencia entre los ensayos completos y los ensayos por series. No se está suponiendo que la hoja de Airy tenga alcance finito.

---

<a id="capitulo-38"></a>

## [38] Probabilidad de intervalo para máximos con dos perfiles

Se obtiene una potencia uniforme para perfiles arbitrarios a ambos lados de un núcleo browniano y de la hoja de Airy. Sólo se requiere un intervalo de anchura fija para cada soporte, y sus centros pueden ser diferentes.

### 1. Resultado

Sean $P_m$ el núcleo browniano de [28, (1)] y $P_\infty=\mathcal S$ la hoja de Airy en las mismas unidades. Para $0<u\le1/2$ pongamos $\Lambda=\log(2+1/u)$. Existen constantes $C,c>0$ tales que si $m\ge C\Lambda^c$, $f,g$ son perfiles semicontinuos superiores con máximos finitos y soportes en intervalos de longitud $\le1$ con centros $x_*,y_*$, y
$$
                    1/2\le1+2(y_*-x_*)m^{-1/3}\le2
$$
(con la convención habitual en infinito), se tiene
$$
       \sup_{v\in\mathbb R}\Pr\{f\star P_m\star g\in[v,v+u]\}
                           \le C\Lambda^c u^{2/5}.               \tag{1}
$$
La cota es uniforme para perfiles independientes conjuntamente del ambiente, por condicionamiento. En intervalos de longitudes $\le R\ge1$ se puede multiplicar la cota por $C R^2$ si la condición sobre los centros vale en los subintervalos usados de longitud $\le1$. Se escoge una cubierta por intervalos cerrados y se omiten perfiles restringidos con máximo $-\infty$. La pertenencia del máximo al intervalo implica la de al menos uno de los máximos restringidos.

Para el caso finito se pueden reducir los dos soportes a un compacto fijo alrededor del origen. Se traslada la entrada y se cambia el tiempo físico de referencia uno a $t_0=1+2(y_*-x_*)m^{-1/3}$. El cambio de las dos coordenadas es $(x,y)\mapsto((x-x_*)/t_0,(y-y_*)/t_0)$. Por escalamiento browniano, tras restar los centros correspondientes, queda el núcleo $P_m$ en esas coordenadas multiplicado por $\sqrt{t_0}$ más un término determinista afín en $x,y$. Éste se absorbe en $f,g$ y el umbral, y las longitudes y la anchura cambian a lo sumo por constantes.

### 2. Parámetros de [30] y [31]

Precisamos el orden de límites de esas notas para la cobertura de un solo compacto de tamaño polilogarítmico en $N=1/u$. Para todo grado fijo de los polilogaritmos iniciales, las cotas de [30] y [31] valen para números de filas mayores que $C\Lambda^c$ con $c$ suficientemente grande según esos grados, las potencias de excepción y el exponente inferior en $r\ge N^{-B}$.

En detalle, en [30, §§2–3] las identidades de incrementos son exactas. Para [30, §4] el término de desplazamiento de las derivas debe ser menor que la deriva física de referencia y los tiempos de las ventanas y ensayos deben ser positivos. Basta $m^{1/3}$ mucho mayor que $K_0+D+1$ en la notación de esa nota. En la zona $1/2\le t\le2$ del ensayo de localización, el único uso de una aproximación en $m$ es el punto $x=y+\eta/2$ donde basta $D m^{-1/3}$ pequeño. Fuera de la zona basta absorber $D m^{1/3}(1+t)$ y los errores de orden $(1+t)(\Lambda^2+\log(2+m)+\log^2(2+m))$ más los del movimiento de entrada en una fracción de $m^{2/3}(1+t)$. En efecto el factor $\sqrt t$ absorbe los logaritmos de $|\log t|$ cuando $t$ es pequeño y al crecer $t$ se usa el factor $1+t$. Para el movimiento de entrada se tiene $|d|=m^{1/3}|1-t|/2$, de modo que su cota de [30, §4] dividida por $1+t$ es $\le C (1+m^{1/6})(\Lambda+\log(2+m))$. Todo se cumple con el umbral indicado en $m$. Las colas puntuales y simultáneas de [DOV, Teo. 2.5 y Prop. 2.7] usadas en [30] son uniformes en el número de filas. [30, §5] ya no lo emplea.

En [31, §2.1] sólo se usa convergencia de la brecha en el punto a tiempo uno para fijar constantes absolutas $a,b_0$ de masa y cuantiles. Basta $m$ mayor que una constante, independiente de las probabilidades pequeñas que se estiman después mediante logconcavidad. Las cotas de incrementos por dos matrices son uniformes cuando los tiempos se mantienen en $[1/2,2]$. Todo el resto de [31] usa las mismas cotas de regularidad e identidades exactas de puentes, con márgenes polilogarítmicos. En particular no se usa en estos pasos el límite cualitativo de compacidad en variación total de [28]. Las referencias [DOV] son a [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309v7).

También se pueden usar las cotas de [31] en una coordenada espacial común para dos franjas de alturas comparables. Si en una de ellas se toma $H(x)=b H_0(x/b^2)$ con $b$ acotado por arriba y separado de cero, se conserva la varianza dos. Lo mismo vale para la otra franja invertida. Para (2) de [31] se usan las unidades de la cara cuya brecha se prueba. Las dos minoraciones para los incrementos de la otra cara siguen teniendo la varianza dos con derivas modificadas por factores acotados. El horizonte del ensayo se cambia por un factor acotado por arriba y separado de cero como al final de [31, §4]. Se conservan la representación de las líneas y las comparaciones de incrementos. Así vale también [31, (6)] con constantes uniformes para cocientes en un compacto de $(0,\infty)$.

### 3. Un máximo interior en un corte

Para $m$ finito, partamos las filas en dos grupos independientes de cantidades $\lfloor m/2\rfloor$ y $m-\lfloor m/2\rfloor$. Por composición exacta, con los perfiles de las dos puntas ya en un compacto fijo,
$$
                       f\star P_m\star g=\sup_z(H(z)+C(z)).
$$
El tiempo del corte es $\lfloor m/2\rfloor/m+2z m^{-1/3}$. Se resta en cada grupo la fracción correspondiente del centro $2\sqrt m$ y el término lineal correspondiente de [28, (1)]. Por escalamiento, las caras respecto a la variable $z$ son las del final de §2 con $b$ la raíz cúbica de la fracción de filas del grupo, trasladando y reescalando los perfiles de entrada. En el resto del dominio se toma el máximo sólo donde los tiempos de los dos grupos sean admisibles.

Salvo excepción de probabilidad $O(u^{10})$, hay un máximo en $[-K,K]$, $K$ polilogarítmico en $1/u$. Para verlo consideremos las trayectorias óptimas de los dos pares diagonales extremos de un compacto fijo que contiene ambos soportes. Para cada par la posición del corte está en ese intervalo salvo la excepción indicada por [DOV, Lema 9.3], con la traslación de los dos extremos por la misma coordenada. En efecto la función maximizada sobre el corte para un par diagonal es, salvo constantes y traslación, la suma de las primeras líneas desde origen común de dos ambientes independientes con uno de ellos invertido. El exponente $3/4$ en la cola del lema basta. Por [DOV, Lema 3.6], simultáneamente para cada par de puntos de los soportes se puede escoger la trayectoria extrema derecha con posición de corte entre las dos posiciones extremas. El ajuste aditivo del centrado no cambia la elección del corte. El máximo con los perfiles se alcanza por compacidad. Se dispone de ambas caras en una ampliación por margen diez de la ventana elegida por la condición sobre $m$, aumentándola si hace falta.

Pongamos $r=u^{1/5}$, suponiendo $u$ suficientemente pequeño para que $10r^2<1$. Cubramos $[-K,K]$ por $\le K' r^{-2}$ celdas cerradas de longitud $r^2$. Para cada celda ampliemos por $r^2$ a cada lado. En la **primera** cara escribamos $U=H-A_1$ como en [35, §4]. En el intervalo ampliado exigimos constancia de $U$ y que la cuerda de $A_1$ quede por encima de $\max(A_2,X_2-U_{\rm izq})$ con holgura al menos $D r$ para una constante $D$ grande, donde $U_{\rm izq}$ es el valor en la punta izquierda. Si falla la prueba y en la celda hay un máximo de la suma, se tienen las hipótesis de [31, (6)] en el intervalo ampliado, con umbral polilogarítmico por la oscilación de $A_1$. Es el mismo argumento de [35, (7)]. Su costo por celda es $\le K r^4$ más excepciones arbitrarias. Basta pues pagar $K r^2$ en total por las celdas fallidas que contienen un máximo.

### 4. Traslación gaussiana en la celda

En cada celda restante imponemos el ensayo de cuerda y constancia pero **no** la condición de máximo global. Basta que el máximo de $H+C$ restringido a la celda pertenezca al intervalo de longitud $u$. Fijando la segunda franja y los datos exteriores de la primera como en [35, §4.1], la primera línea en el intervalo ampliado tiene ley de puente de varianza dos condicionado a los dos pisos. La probabilidad de aceptación es $\ge1/2$ por el margen de la cuerda y reflexión, tomando $D$ grande. El valor de $U$ es conocido. Para una cota superior del ensayo de intervalo se paga entonces el doble de la probabilidad bajo el puente sin pisos.

En el puente ordinario, fijemos el proceso de incrementos sobre la celda desde su extremo izquierdo. El valor del puente en ese extremo, condicionalmente a esos incrementos, es gaussiano de varianza $r^2$. En efecto las dos partes exteriores de longitudes $r^2$ dejan para esa variable el producto de dos densidades gaussianas de varianza $2r^2$, una de ellas con el corrimiento fijado por el incremento de la celda. El máximo en la celda es un traslado de esa variable. El costo por celda es $\le C u/r$. Sumando, resulta
$$
              K(r^2+u/r^3)+O(u^{10})\le K' u^{2/5}.
$$
La cota para la hoja se obtiene pasando al límite de [28, (1)] en los dos soportes fijos. Maximizar frente a perfiles semicontinuos de máximos finitos es 1-Lipschitz en el núcleo. Para pasar una cota superior se usa un intervalo **abierto** ligeramente ampliado y luego se lo reduce. Esto prueba (1).

La estimación no exige que las dos entradas tengan un único sitio óptimo ni que el umbral se elija antes de muestrear perfiles independientes. Sí se debe mantener la independencia del núcleo respecto del par de perfiles y el umbral cuando se condiciona en ellos.

---

<a id="capitulo-39"></a>

## [39] Pruebas de distancia con supresiones y grupos separados

Definimos los cuatro ensayos de la inducción y probamos las reglas algebraicas y de acoplamiento utilizadas en ella. El capítulo [55] reúne su verificación para la ley de visitas.

### 1. Unidades y pruebas

Sea $Q,P$ un par de leyes de núcleos $K$ sobre un compacto de la recta, en las condiciones de [29, §1]. Usaremos la restricción a todo intervalo cerrado $I$ en que se pida la cota. Se admiten dominios mayores recurriendo a las restricciones. Trabajamos en unidades propias de una franja, con referencia $p_0(x,y)=-(y-x)^2$. Para perfiles $f,g$ como en [29] sea $M=M_K(f,g)=f\star K\star g$ y $m=m(f,g)=f\star p_0\star g$. Escribimos $\Delta$ para la esperanza bajo $Q$ menos la de $P$. Los umbrales $b$ son reales y se permite $b=-\infty$ interpretando la prueba $(M-b)_+$ en ese caso como $M$, por paso al límite en las diferencias. Siempre que se usan varias copias en un ensayo se extraen **todas con la misma ley** e independientemente, y se restan las dos esperanzas al final.

Sean $R\ge 1$ una cota de la longitud del intervalo que contiene todos los soportes de la prueba, $0<D\le R^2$ una desventaja vertical, $p\ge 1$, $h>0$, $0<\rho<1/2$ exponentes. Se estudiarán las siguientes cuatro estimaciones, de tamaño $e$ y constante $C_*\ge 2$,
$$
            F(R)=e R^p,\qquad
            T(R,D)= C_* e R^p (1+D/R^\rho)^{-h}.                 \tag{1}
$$
Se pueden usar intervalos de longitud menor que uno. Para una desventaja mayor que $R^2$ se puede aumentar $R$ a su raíz cuadrada. Una lista vacía de alternativas se representa por el perfil idénticamente $-\infty$ con $m=-\infty$, pero los dos perfiles finales de una prueba ordinaria tienen máximos reales.

* **Básica (B).** $|\Delta(M-b)_+|\le F(R)$.
* **Colas (C).** Si $b\ge m+D$, pedir $|\Delta(M-b)_+|\le T(R,D)$. Si $b\le m-D$ finito, pedir $|\Delta(b-M)_+|\le T(R,D)$.
* **Supresión (U).** Si $f=f_1\vee f_0$, $g=g_1\vee g_0$, con $m(f_0,g)\vee m(f,g_0)\le m-D$, pedir
$$
          |\Delta\{(M-b)_+-(M_K(f_1,g_1)-b)_+\}|\le T(R,D).       \tag{2}
$$
Se admiten alternativas superpuestas. En particular se puede bajar un perfil en posiciones donde las opciones retiradas tenían la desventaja indicada, incluyendo una disminución debida a caminos externos suprimidos. Si se comparan dos aumentos de un perfil base se exige la desventaja sobre las opciones añadidas en cada uno.
* **Separación (S).** Para $f=f_1\vee f_2$, $g=g_1\vee g_2$ con ambos pares internos no vacíos, supongamos que los soportes de $f_1,f_2$ están ordenados de izquierda a derecha a distancia $\ge\sqrt D$ y los de $g_1,g_2$ también en ese orden a distancia $\ge\sqrt D$. Supongamos
$$
                         m(f_1,g_2)\vee m(f_2,g_1)\le m-D .
$$
Sean $K_1,K_2$ muestras independientes. Se pide
$$
  \left|\Delta(M-b)_+-
     \Delta\big(\max_{j=1,2} M_{K_j}(f_j,g_j)-b\big)_+\right|
                                                     \le T(R,D). \tag{3}
$$
No están permitidos los cruces en el segundo máximo.

El soporte se puede tomar como la clausura de los argumentos de valor finito. Todas estas estimaciones se piden para perfiles deterministas. Se aplican también al condicionar en datos independientes del núcleo si se mantienen la ley, los márgenes y los soportes en el condicionamiento. Por (B) los lados izquierdos de (C), (U), (S) están acotados por $3F(R)$, mediante la identidad entre partes positivas y negativas, la desigualdad triangular y el telescopio de las dos copias independientes.

### 2. Hipótesis de probabilidad para una sola ley

Usaremos como hipótesis auxiliar, en los intervalos considerados, las cotas siguientes para **cada** una de las dos leyes, con un exponente $H$ que se podrá pedir grande y $\rho_0\in(0,\rho]$. Escribamos
$$
                      U(R,D)=C_H (1+D/R^{\rho_0})^{-H}.
$$
La primera pide
$$
               \Pr\{\|K-p_0\|_{I\times I}>D\}\le U(R,D).         \tag{4}
$$
La segunda pide, para dos pares de intervalos de extremos ordenados como en (S) y separados en los dos lados al menos por $\sqrt D$, un acoplamiento de las restricciones de un mismo $K$ a sus dos rectángulos con las de dos copias independientes, con probabilidad de diferencia $\le U(R,D)$. Los rectángulos son los productos del intervalo de entrada de un grupo por el de salida de ese grupo. **No** se requiere cubrir las combinaciones cruzadas con el acoplamiento. Para agrupaciones múltiples se usarán las envolventes convexas en cada lado.

De estas dos hipótesis se siguen versiones en probabilidad de los ensayos anteriores. Para colas, $|M-m|\le\|K-p_0\|$. En (U) el máximo coincide con el restringido cuando esa norma es menor que $D/2$. Para (S), bajo el acoplamiento, salvo fallo de probabilidad $\le U(R,D)+U(R,D/3)$ hay igualdad del máximo completo y el de las dos copias, pues los cruces no pueden ganar. En particular sus funciones de distribución difieren en variación a lo sumo en dos veces esa probabilidad y se puede usar la misma cota para el supremo de la diferencia. Si la norma disponible está truncada en el rango de $D$, basta el suceso de (4) al nivel menor efectivamente usado.

### 3. Copias independientes y otras alternativas

Dados $j$ pares internos de perfiles, $M_i=M_{K_i}(f_i,g_i)$ con muestras independientes, se tiene para $M^{\rm ind}=\max_i M_i$
$$
               |\Delta(M^{\rm ind}-b)_+|\le\sum_i F(R_i),        \tag{5}
$$
si se puede usar el diámetro $R_i$ para cada par por separado. En efecto se cambia un factor por vez, y dados los otros basta (B) con umbral el máximo de $b$ y sus valores. La igualdad de masas cancela las constantes.

Precisemos una regla útil. Si para un bloque de alternativas se compara un máximo $Z$ con $\widehat Z$, y para las dos leyes se pueden acoplar ambos con probabilidad de diferencia $\le\pi$, entonces al reunirlo con opciones independientes de máximo $V$ se cumple
$$
 \begin{split}
 &\left|\Delta(\max(Z,V)-b)_+
                  -\Delta(\max(\widehat Z,V)-b)_+\right|\\
 &\quad\le \sup_t\left|\Delta(Z-t)_+-\Delta(\widehat Z-t)_+\right|
                     +2\pi\sup_t|\Delta(V-t)_+|.
 \end{split} \tag{6}
$$
Se cambia primero la ley del bloque, condicionado en las otras opciones idénticas. En el término que cambia la ley de $V$, con la ley del bloque fija, se acoplan los dos umbrales $\max(Z,b)$ y $\max(\widehat Z,b)$. Sólo en la discrepancia se paga dos veces la cota para $V$. Esto demuestra (6), también cuando el bloque usa copias independientes en una de sus dos versiones. Sin otras opciones basta el primer término.

Sean ahora $j$ grupos ordenados con huecos $\ge\sqrt D$ en ambos lados. Supongamos la condición cruzada de (S) con **máximo local** para cada bipartición de cualquier sublista consecutiva en dos sublistas consecutivas. Es decir, los máximos cruzados están por debajo del máximo de esa sublista por al menos $D$. Para $M$ con todas las entradas y salidas reunidas y $M^{\rm ind}$ como arriba se obtiene
$$
 \left|\Delta(M-b)_+-\Delta(M^{\rm ind}-b)_+\right|
     \le j T(R,D)+C j^2 F(R)\{U(R,D)+U(R,D/3)\}.                  \tag{7}
$$
En efecto se desprende el primer grupo, luego el siguiente en el resto y así sucesivamente usando (6) con (3), §2 y (5). Una condición suficiente para el requisito de las sublistas es que cada $m_i=m(f_i,g_i)$ esté a distancia $\le D$ de $m$ y todos los cruces tengan desventaja $\ge 2D$ respecto de $m$. Al descartar primero algunos grupos habrá que justificarlo con (U) u otra estimación.

Finalmente, para un máximo de dos grupos **ya independientes**, si dentro de cada grupo se aplica (U) con respecto a su propio $m_i$, con desventaja $D$, el efecto conjunto en la diferencia de leyes es a lo sumo $2T(R,D)+4F(R)U(R,D/3)$. Basta (6) dos veces. Esta regla permite trabajar con la prueba (S) incluso cuando uno de los dos grupos no está cerca de la competencia en el máximo global.

### 4. Cambio de centro

Supongamos (4) y el acoplamiento de §2 para una ley $Q$, con $H\ge h$. Sea $Q'$ la ley tras sumar al núcleo una función determinista $a+b_1(y-x)$ de norma uniforme $\le L$ en $I^2$. Para la pareja $Q',Q$ se tiene (B) con lado derecho $L$. Las otras tres pruebas cuestan
$$
                   C L(1+D/R^{\rho_0})^{-H}                     \tag{8}
$$
cuando $L\le D/8$. El costo siempre es $\le3L$. En efecto para colas y supresión las dos versiones se pueden formar con el mismo núcleo. En $\|K-p_0\|\le D/4$ ni una cola puede activarse ni una opción suprimida puede ganar. En el complemento cada máximo cambia a lo sumo en $L$. Para separación se hace el mismo cambio simultáneo en el acoplamiento de restricciones y copias. Cuando además se da la igualdad de restricciones, ningún cruce gana y los dos máximos cambian en idéntica cantidad. Se paga $2L$ en la unión de los fallos. Esto prueba (8). Si $L\le C R^{\rho_0}$ con una constante fija, la misma cota vale ajustando su constante en $D<8L$. Por suma triangular se incorpora a una comparación previa de $Q,P$, incluso en (3) por telescopado en la **pareja de leyes completas**.

### 5. Cuando la cota básica alcanza el tamaño de la variable

Supongamos ahora que para cada ley se cumple (4) para todo nivel positivo y el acoplamiento de §2 en los parámetros usados en (S). Si $H\ge 2h+4$ entonces, sin suponer (B),
$$
 \begin{split}
  |\Delta(M-b)_+|&\le C R^{\rho_0},\\
  \text{lados izquierdos de (C), (U), (S)}
            &\le C R^{\rho_0}(1+D/R^{\rho_0})^{-H/2}.
 \end{split} \tag{9}
$$
En la primera línea se resta en ambas leyes la prueba evaluada en $m$ y se usa el primer momento de la norma del error. Para las colas y la supresión se usa además la coincidencia o anulación del §2 y Cauchy–Schwarz. En la supresión el valor determinista $m$ es el mismo después del cambio. En la separación, el mayor de los dos máximos deterministas internos es $m$ por la condición sobre los cruces. Se usa el acoplamiento y, en la discrepancia, el costo de los errores de las tres muestras respecto de la parábola. Cada segundo momento se acota por $C R^{2\rho_0}$ por integración de (4). Esto da (9).

En consecuencia, para $e R^p$ mayor que una constante por $R^{\rho_0}$ las cuatro pruebas resultan de estimaciones de una sola ley. Cuando $e R^p$ es pequeño las probabilidades de §2 por sí solas no dan el factor de cercanía en las diferencias.

---

<a id="capitulo-41"></a>

## [41] Primera variación sobre núcleos completos bajo las cuatro pruebas

Sustituimos las hipótesis de soporte, amplitud e independencia exacta en [35] por las de [39]. Los núcleos que dan las leyes de las series no tienen pares prohibidos. La prueba conserva el factor de distancia incluso para los errores que afectan una sola serie de una partición elegida con las dos caras. Es un resultado **condicional** sobre los núcleos insertados. El ajuste usa [36].

### 1. Enunciado

Las unidades de partida son las de [39, §1], con referencia $p_0(x,y)=-(x-y)^2$. Sean $b_1,b_2$ factores entre $cN$ y $C N$, $0<c<C$ fijos. Usamos dos franjas libres independientes con los perfiles resultantes
$$
            H(x)=b_1 H_0(x/b_1^2),\qquad
            C_r(x)=b_2 C_0(x/b_2^2),
$$
donde $H_0,C_0$ son las caras de [31, §1] en sus propias unidades. Usamos $C_r$ para evitar confusión con constantes. Los soportes de las dos entradas están en compactos fijos de esas coordenadas. Los números de filas de ambas franjas son suficientemente grandes según $N$. Todas las estimaciones son uniformes en esas entradas. Si son aleatorias se fija su valor de antemano. Los núcleos cambiados conservan cada uno su ley al fijar las dos franjas y las entradas.

Sean $p\ge1$, $0<\sigma\le1/2$ fijos. Tomemos
$$
 N^{-1/2}\le\epsilon\le N^{-\sigma},\qquad
 L=\epsilon^{-2},\qquad 0<\rho_0\le\rho<\sigma/10,\qquad
                 \min(h,H_*)\ge 100(p+10)/\sigma .              \tag{1}
$$
Se usa $H_*$ para el exponente de fallo llamado $H$ en [39, §2]. El intervalo determinista $I$ de observación tiene puntas en $L\mathbb Z$ y está contenido en $[-K N^2,K N^2]$, donde $K$ denota factores polilogarítmicos en $N$. Se supone el margen
$$
 \Pr\left\{\max_{\{x\in I:\ {\rm dist}(x,\partial I)\le 3N^2\}}Y(x)
                        \ge\max_I Y-2/\epsilon\right\}\le N^{-A},
           \qquad Y=H+C_r,                                     \tag{2}
$$
con $A$ suficientemente grande fijo según $p$, por ejemplo $100(p+10)$. Esta condición se obtiene tomando un intervalo simétrico suficientemente amplio. En efecto por [DOV, Lema 9.3] y el orden de trayectorias, el punto de unión de dos ambientes libres de alturas comparables en las mismas unidades físicas se localiza. Para el margen de valores, incluso sin esa identificación de los dos ambientes, basta la cota parabólica de la hoja a duración uno de [87, §6], usada en [36, (4)], con ventanas de tamaño polilogarítmico en $N$. Se traslada al modelo browniano por [DOV, Teo. 1.3] con $N$ fijo primero, absorbiendo una tolerancia uno en los valores. En el origen se ensayan los máximos de los dos datos de entrada. En las dos franjas marginales se paga una pérdida cuadrática que domina el error polilogarítmico tomando las puntas a una potencia suficientemente grande del logaritmo por $N^2$. Aquí se puede usar directamente [DOV, Prop. 10.6], con logaritmo del tamaño de la ventana y parámetro de cola una potencia de $\log N$. Las referencias [DOV] son a [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7).

Sean $Q,P$ sistemas de leyes de núcleos invariantes por traslación simultánea, en las condiciones de [39] con las cuatro pruebas de tamaño $e$ y las hipótesis de una sola ley de §2 de esa nota. Basta que valgan en $I$ y sus subintervalos para todo diámetro entre uno y $\max(1,|I|)$ o bien hasta $K' N^2$ con $K'$ suficientemente grande. Para definir las constantes de [34] tomamos en cada longitud entera $l$ la ley de
$$
                  D(u,v)=\epsilon K_J(Lu,Lv),\quad
                        0\le u,v\le l,\qquad J=P,Q ,             \tag{3}
$$
donde $K_J$ es una muestra del núcleo de ley $J$. Se usa un $\delta$ pequeño según $p$ como en [34] y [35]. Se pueden dar por separado las leyes para $lL>|I|$ sin pedir consistencia, requiriendo en ese caso la cota de [34, (1)] con $d=e\epsilon^{1-2p}$ y $\alpha=p$. Supongamos que para estas leyes de celda se cumple el ajuste [34, (6)]. Entonces para todo umbral $z$,
$$
      \left|\Delta\,\mathbb E_{\rm caras}
       \big(H\star K_J\star C_r-z\big)_+\right|
                 \le K e\,\epsilon^{-2p-2}N^{-2}.               \tag{4}
$$
Las estrellas restringen los dos argumentos a $I$. El signo de $\Delta$ es $Q-P$ y se interpreta como en [39].

### 2. La geometría una vez fijados los perfiles

Trabajamos en las unidades de partida hasta §5. Escribamos $B=\delta/\epsilon$, $Y_*=\max_I Y$ y $R=\max(1,|I|)$. Bajo (2) con $N$ grande, $|I|>6N^2$. Para cada nivel $t$ las celdas libres son las de longitud $L$ en la malla indicada con $\max Y\le t-B$ en la celda. Como en [35, §2], las series son las componentes de celdas restantes por adyacencia. Se impone la condición $t\ge Y_*-B$.

Salvo fallo arbitrario en potencias de $N^{-1}$, se tiene, para $x,y\in I$ y $a=|x-y|$,
$$
 \begin{split}
 H(x)+C_r(y)-(y-x)^2
          &\le \min(Y(x),Y(y))+K\sqrt{1+a}+Ka/N-a^2\\
          &\le \min(Y(x),Y(y))+B/20-a^2/2.
 \end{split} \tag{5}
$$
La primera cota resulta del encierro [30, (1)] por movimientos de varianza dos con derivas de tamaño $\le K/N$. Basta la unión polinómica sobre intervalos de puntas enteras ampliados una unidad en ambos extremos y reflexión. Para la segunda el supremo del término excedente sobre $-a^2/2$ es polilogarítmico y $B\ge\delta N^\sigma$.

Para una partición fija impuesta por $t$ con $t\ge Y_*-B$, todo par que toque una celda libre cuesta en altura determinista a lo sumo $t-19B/20$. Todo par que cruce entre series distintas cuesta a lo sumo $Y_*+B/20-L^2/2$, pues hay una celda libre intermedia. También
$$
                   Y_*\le m(H,C_r)\le Y_*+B/20 .
$$
Para un lado de una serie, es decir, el intervalo de todas las celdas anteriores o todas las posteriores, las mismas cotas de supresión respecto de $t$ son válidas sin exigir que el lado contenga el punto de máximo.

Las cuatro pruebas de [39] y (1) dan, para $D=B/4$,
$$
           T(R,D)\le C e N^{-20(p+10)},\qquad
           U(R,D/3)+U(R,D)\le C N^{-20(p+10)}.                 \tag{6}
$$
En efecto $R\le N^3$ y $D/R^\rho\ge c_\delta N^{7\sigma/10}$, suficiente incluso tras pagar $R^p$. Se pueden cambiar las fracciones constantes de $B$ ajustando constantes. Para brevedad denotemos por $\pi=N^{-20(p+10)}$.

### 3. Producto auxiliar y comparación signada

Sea $M_J=H\star K_J\star C_r$ y escribamos $F_J(t)$ para su función de distribución con las caras fijas. Sea $\widehat F_J(t)$ cero para $t<Y_*-B$, y en el resto el producto de las funciones de distribución en $t$ de los máximos restringidos a las series por separado, con producto vacío uno. No exigimos que esta función auxiliar sea monótona. La partición en series tiene a lo sumo $1+|I|/L$ cambios en el nivel. Sobre cada clase es fija salvo los extremos, irrelevantes en las integraciones. Afirmamos, en (5),
$$
 \sup_z\left|\int_z^\infty
      \big(F_Q-F_P-\widehat F_Q+\widehat F_P\big)(t)\,dt\right|
                                                   \le C e N^{-6}. \tag{7}
$$

Para $t<Y_*-B$, como el término auxiliar es cero, (C) inferior en los dos extremos de la integral da $\le2T(R,D)$. Se usa $\int_{-\infty}^z F_J(t)\,dt=\mathbb E(z-M_J)_+$. Para $t\ge Y_*+B$ todas las celdas son libres, el término auxiliar se cancela y basta (C) superior. Queda el intervalo intermedio.

Para cualquier clase de partición fija con $Y_*-B\le t\le Y_*+B/2$, hay una serie que contiene un máximo global de $Y$. Suprimir ambas coordenadas en las celdas libres tiene desventaja $\ge D$ por (5). Se cubre el dominio por los cerrados de las series y las celdas libres, admitiendo la doble inclusión en las fronteras en (U). Por (2) de [39], para la diferencia de esperanzas de las pruebas positivas a cualquier umbral se pierde a lo sumo $T(R,D)$. Quedan los grupos de series, con las dos coordenadas en la misma lista de intervalos. Sus huecos son $\ge L\ge\sqrt D$.

Para desacoplar no se requiere una hipótesis de cercanía al máximo de cada serie. Tomamos una serie que contiene un punto de altura $Y_*$. Mientras quede otra, desprendemos de uno de los extremos de la lista una serie distinta de la que se conserva. La sublista restante antes de cada separación permite el valor $Y_*$ y todos los cruces tienen valor $\le Y_*+B/20-L^2/2$. Para este corte se aplica [39, (3)] en la sublista y se usa [39, (6)] con $\pi$ multiplicada por una constante para las alternativas ya separadas. Si hay $j$ series, el costo total está acotado por
$$
                     j T(R,D)+C j^2 F(R)\pi .
$$
Se ha conservado un testigo determinista global en cada separación. El máximo de todas las series independientes tiene la función de distribución del producto. Por tanto para integrar la discrepancia de diferencias en la clase basta pagar el doble de las cotas de pruebas positivas, evaluándolas en las dos puntas de la intersección con el intervalo de integración.

Para $Y_*+B/2<t<Y_*+B$ en cada clase se paga (C) superior para el máximo completo, y el siguiente argumento para el producto. Si quedan series, para cada una su referencia determinista es $\le Y_*+B/20$, así que al telescopar en las copias independientes se aplica (C) superior, también cuando se sube el umbral con los otros máximos. El costo en cada extremo es $\le j T(R,D)$. Si no quedan series basta la cancelación directa. Todas las sumas de errores, incluidas las particiones, están cubiertas por (6) ya que $j\le N^3$ y $F(R)\le e N^{3p}$. Se obtiene (7).

### 4. La variación en los lados de una serie marcada

Telescopemos $\widehat F_Q-\widehat F_P$ por series, como en [35, §2]. Obtenemos los términos $\mathcal D_i(t)$ de esa nota con la posición $i$ de comienzo de cada serie en la malla de paso $L$. Si $t<Y_*-B$ son cero. Para el término integrado $V_i$ con umbral $z$, en las unidades actuales, los cambios de partición dan siempre la cota
$$
                     |V_i|\le C e R^p(1+R)
$$
por (B) e integración por partes en cada clase como en [35, (4)]. Esta cota y la básica de $M_J$ pagan el fallo arbitrario de (5), también en (7) al tomar esperanzas.

Para la mejora [35, (6)] se necesita controlar la variación de los factores que dejan las demás series. Fijemos la posición y longitud de la marcada. Los niveles que la imponen, exigen $t\ge Y_*-B$ y $t\ge z$ forman un intervalo. Las demás series se distribuyen a cada lado. En cada lado afirmamos que, dentro de ese intervalo, la función producto de probabilidades de las series respectivas tiene variación acotada por una constante absoluta. Consideremos una clase fija de partición completa en niveles. La ley conjunta de las restricciones a los cuadrados de las series del lado se puede acoplar a copias independientes con probabilidad de diferencia $\le C j\pi$ para $j$ series, por §2 de [39] y (6) de la presente nota. Se desprende una por vez, tomando para la parte restante su envolvente convexa. Se puede sumar el error en variación total de las leyes por la desigualdad triangular y usar el acoplamiento maximal en el espacio de restricciones.

Para todos los niveles de la clase a la vez, bajo ese acoplamiento y $\|K_J-p_0\|\le D/3$ en la versión con un solo núcleo, la prueba de las copias coincide con la función indicadora de que el máximo en **todo el lado** es $\le t$. Los pares suprimidos tienen holgura por (5) y el límite $t\ge Y_*-B$, también si no quedan series. El lado vacío se representa por el factor constante uno. Por lo tanto, en esa clase la diferencia del producto de probabilidades con la función de distribución del máximo en todo el lado está acotada en supremo y en variación por $C(1+j)\pi$. En efecto se integran dos funciones indicadoras monótonas de $t$ que coinciden salvo en el mismo evento malo para toda la clase. Los saltos de la diferencia entre clases cuestan a lo sumo la suma de los dos supremos correspondientes, usando límites interiores de cada clase. Los niveles aislados no se necesitan. Al sumar las $\le C(1+R)$ clases queda una cota de variación uniforme, puesto que la función de distribución de todo el lado es la misma en cada una, con variación a lo sumo uno.

Así para una longitud $l$ fija en celdas el producto de los dos lados permite integrar por partes la diferencia en la serie marcada a costo $\le C e(lL)^p$. Al sumar en $l\le K$ se obtiene
$$
                         |V_i|\le K e\epsilon^{-2p}.             \tag{8}
$$
Se requiere aquí el suceso de series cortas de [35, §3], cuya prueba sólo usa los dos perfiles y el tamaño de $\delta$. No se ha cargado la variación de una ley desconocida de la serie marcada.

### 5. Aplicación de las ventanas y calibración

Dividamos argumentos por $L$ y alturas por $\sqrt L=1/\epsilon$. En esas unidades las dos franjas se usan con parámetro $M=N\epsilon\ge\sqrt N$ y factores adicionales $b_i/N$ acotados por arriba y separados de cero. La adaptación de [30]–[31] en [38, §2] permite todos los ensayos de [35] con estos factores. En particular los radios polilogarítmicos se fijan con $\log(2+M)$ comparable con $\log(2+N)$. El margen (2) implica el de [35, (1)]. La condición $t\ge Y_*-B$ es exactamente la de mínimo $\ge-2\delta$ en la variable de [35]. Por (B), para una serie de $l$ celdas la distancia en sus unidades es $\le d l^p$ con $d=e\epsilon^{1-2p}$. Para los $l$ mayores que el intervalo basta la condición adicional de §1, usada sólo en [34].

Las hipótesis de alcance usadas en [35, §§2–3] se reemplazaron por (7) y (8). La cota determinista más burda para clases de niveles es también [35, (4)] en unidades de celda, directamente con $d$ y longitud $R/L$, por las mismas integraciones por partes, incluso para los puentes nuevos. El resto de la demostración de [35, §§4–6] sólo usa los ensayos de cada serie por separado, con producto auxiliar, y el ajuste [34, (6)]. En particular el requisito de dos celdas libres interiores usado al desintegrar los puentes ya separa las series **por la definición del producto auxiliar**. Se obtiene $K d M^{-2}$ en las unidades de celda. Al dividir por $\epsilon$ y añadir (7) y sus excepciones resulta (4).

**Consecuencia para un ajuste nuevo.** Si se parte de un par sin ajustar de tamaño $e$, con las proximidades a la hoja y la pequeñez requeridas en [36, §6] para las leyes (3), se pueden modificar sólo los núcleos $Q$ por una constante $a$ más $b(y-x)$ en las unidades de partida con
$$
           |a|\le C e\epsilon^{-2p},\qquad
           |b|\le C e\epsilon^{-2p-1}.                          \tag{9}
$$
En efecto la constante de [36, (10)] se divide por $\epsilon$ y el término lineal se multiplica por $\epsilon$. Para $N$ fijo y $e$ suficientemente pequeño, en todas las ventanas de diámetro $\le K'N^2$ la modificación es de norma $\le1$. Se conservan (4) de [39] con cambio de constante y el mismo acoplamiento de las restricciones. Tomamos $h'=\min(h,H_*)$ como exponente de las tres pruebas fuertes, que sigue cumpliendo (1). Por [39, §4] valen las cuatro pruebas con tamaño $C e\epsilon^{-2p-1}$ y cambio de constantes en (1) de esa nota, usando $p\ge1$ y que el cambio en longitud $r\ge1$ es $\le C e\epsilon^{-2p-1}r$. También se satisfacen las pruebas de [34] para las duraciones mayores, modificando de igual modo las leyes auxiliares y pagando en la celda el término lineal por $l$. En consecuencia en (4) se obtiene para el par ajustado la cota
$$
                          K e\,\epsilon^{-4p-3}N^{-2}.           \tag{10}
$$
Si se requiere una lista de proximidades o una pequeñez según $\epsilon$, se fija primero $N,\epsilon$ y se hace tender a cero el tamaño de error. No se asume una tasa para estas condiciones. El precio explícito del ajuste sí importa al elegir posteriormente la escala de dilatación.

---

<a id="capitulo-42"></a>

## [42] Comparación con una sola cara larga

Lemas para los bloques de borde y los separadores de [54]. Se condiciona en una entrada arbitraria independiente del flanco largo. El objetivo es pagar sólo una potencia pequeña del cociente de escalas en unidades de la pieza. No se usa la anulación de los escalares de [34] en este paso.

### 1. Regla determinista de cobertura

Con las convenciones de [39], sea
$$
        \mathcal A_D=\{(x,y): f(x)+g(y)+p_0(x,y)\ge m-D\}.
$$
Si se puede cubrir este conjunto por $j$ rectángulos cerrados $I_i\times J_i$, ordenados y separados en **ambos** argumentos por huecos de longitud $\ge\sqrt D$, entonces
$$
          |\Delta(M_K(f,g)-b)_+|
                     \le j T(R,D)+\sum_{i=1}^j F(R_i),           \tag{1}
$$
donde $R_i\ge1$ abarca los dos intervalos del rectángulo y $R$ la ventana original, $D\le R^2$. Damos el argumento para fijar también la convención en discontinuidades.

Omitimos los rectángulos que no tocan el conjunto. Retenemos $f,g$ sólo en las respectivas uniones de intervalos cerrados. Las alternativas retiradas se pueden escribir como
$$
          f_0(x)=\min\big(f(x),\,m-D-\max_y(p_0(x,y)+g(y))\big)
$$
y análogamente para $g_0$ con el $f$ original. Son semicontinuas superiores y junto con las retenidas dan el máximo original en cada perfil. No es preciso tomar la clausura de un conjunto abierto de puntos descartados que podría tener saltos de altura en su frontera. Se aplica (U) una vez. Todos los cruces entre rectángulos diferentes tienen desventaja $\ge D$ respecto del máximo global. Conservando un rectángulo que alcanza $m$, desprendemos un extremo distinto de él por (S). Para acotar la diferencia de la prueba del máximo de los dos grupos independientes basta la suma de las distancias básicas de ambos por [39, (5)]. Se cobra $F(R_i)$ para el desprendido y se repite el argumento en el otro, que contiene todavía el máximo $m$ y conserva los déficits de cruces. Se paga $T(R,D)$ cada vez y al final queda un rectángulo. Esto prueba (1) sin requerir acoplamientos con copias independientes de una sola ley.

### 2. Hipótesis sobre la cara

Sea $M$ un factor grande y $K$ un polilogaritmo en $M$, variable de línea en línea y con constantes según potencias de fallo y parámetros fijos. Se trabaja en un intervalo $I$ de longitud $\le K M^2$ con $R=\max(1,|I|, M^2)\le M^3$. La cara $A$ será una función semicontinua superior real acotada en $I$, aleatoria, independiente de la otra entrada $g$ con soporte en $I$. En el enunciado se puede condicionar en $g$. Suponemos un acoplamiento con $A^0$ y dos movimientos con los efectos siguientes, independientemente de $g$ o condicionalmente con las mismas cotas. Para toda potencia de fallo necesaria $a>0$, salvo probabilidad $\le C_a M^{-a}$, se tiene
$$
    \|A-A^0\|_\infty\le1,\qquad L\preceq A^0\preceq U,\qquad
    \text{donde }X\preceq Y\ \text{significa }Y-X\text{ no decreciente}.
                                                                    \tag{2}
$$
En ley de incrementos $L,U$ son movimientos de varianza dos con derivas de módulo $\le K/M$. Para cada sitio determinista $z$, $U(z-s)-U(z)$ y $L(z+s)-L(z)$ para $s\ge0$ en el dominio son movimientos independientes. La orientación se puede invertir reflejando el intervalo y las desigualdades. Las leyes e independencias se piden antes de imponer el acierto de (2). El acoplamiento puede depender de $a$. Las caras de [30, §1] reescaladas por $M$ en altura y $M^2$ en ancho verifican estas condiciones por (1)–(3) de esa nota si las ventanas de entrada y salida en sus propias unidades caben juntas en un intervalo de tamaño polilogarítmico, con número de filas suficientemente grande según $M$. También se pueden usar errores de probabilidad adicionales $o(1)$ con $M$ fijo haciendo crecer las alturas. El paso correspondiente se detalla en §6.

Fijemos $0<\alpha<1/10$, pongamos $D=M^\alpha$ y $S=D^2$. Sea
$$
        G(x)=\max_{y\in I}\{g(y)-(x-y)^2\},\qquad
                          m=\max_I (A+G).
$$
Este $G$ es continuo y finito. Cubrimos $I$ por celdas cerradas de longitud $S$ consecutivas, truncando la última. Una celda es activa si $\max_{\rm celda}(A+G)\ge m-D$. Consideramos grupos de celdas activas uniendo dos índices sucesivos de la lista si difieren en a lo sumo cuatro. Mostraremos

1. La esperanza del número de celdas activas es $\le M^{o(1)}$.
2. Salvo fallo arbitrario en potencias de $M^{-1}$, todos los grupos tienen diámetro a lo sumo $C D^6$. Además cada par de $\mathcal A_D$ para $f=A$ cumple $|x-y|\le C\sqrt D$.

El $o(1)$ es en el exponente al hacer grande $M$, uniforme en $g$. Basta tomar $M$ suficientemente grande para las comparaciones de potencias con $K$.

### 3. Cuenta de celdas activas

Elegimos en cada celda un representante $z_i$ donde $G$ es máximo, por ejemplo el menor de ellos. La elección es determinista dado $g$. Por (2) y reflexión, salvo fallo arbitrario,
$$
     |A(x)-A(y)|
                 \le K\big(\sqrt{1+|x-y|}+|x-y|/M\big)            \tag{3}
$$
en todo $I$, usando intervalos de extremos enteros ampliados una unidad. Así, si la celda $i$ es activa,
$$
               A(z_i)+G(z_i)\ge A(z_j)+G(z_j)-K_1 D
                               \quad\text{para todo }j.
$$
Para una condición necesaria se usa a la izquierda de $z_i$ la minoración por el movimiento $U$ hacia atrás, a la derecha la de $L$ hacia adelante, agregando el error dos de (2) al margen. Estos son dos movimientos independientes en varianza dos con deriva absoluta $\le K_2/M$. La excepción de comparación se paga después de calcular la probabilidad de esta condición necesaria para cada $i$ por separado.

Dividamos los representantes en listas deterministas de diámetro $\le M^2/(1+K_2)^2$ y separación mutua $\ge (K_1+3)^2 D^2$ dentro de cada lista. Bastan polilogarítmicamente muchas listas. En efecto se corta primero en intervalos de aquel diámetro y luego se usan clases de residuos del índice de celda con módulo $\lceil(K_1+3)^2\rceil+3$. En una lista, comparemos con los valores de un solo movimiento $B$ de varianza dos sin deriva, usando el primer sitio de la lista como origen. Si se usan las minoraciones desde $i$, para que $i$ sea máximo en la lista basta aumentar el valor en $z_i$ por $(K_1+2)D$ después de incorporar el margen dos. Este aumento aplicado a los movimientos de la condición necesaria convierte el evento necesario en un subconjunto del evento de máximo. La comparación de probabilidades es con el evento
$$
             E_i=\{B(z_i)+G(z_i)=\max_j(B(z_j)+G(z_j))\}
$$
para la lista. Para aclarar el cambio de ley, en los incrementos sucesivos entre representantes ordenados las dos minoraciones desde $i$ corresponden a gaussianas independientes con derivas de signo según el lado. La energía de las medias, suma de sus cuadrados divididos por las varianzas, es $\le C$ por la cota de diámetro. Al aumentar la altura de $i$ se modifican a lo sumo dos incrementos por una cantidad de módulo $(K_1+2)D$, con energía también acotada por la separación. Incluso si $i$ es la primera punta se usan sólo incrementos, pues el máximo relativo no cambia al trasladar en común. La densidad de esas gaussianas trasladadas respecto de las centradas tiene norma en $L^q$ a lo sumo $e^{Cq}$ por integración directa. Así
$$
          \Pr\{\text{celda }i\text{ activa}\}
               \le e^{Cq}\Pr(E_i)^{1-1/q}+C_a M^{-a}
$$
para $q>1$. Los $E_i$ suman probabilidad uno por la ausencia de empates entre sitios distintos. En una lista de $k$ representantes el costo total, salvo excepciones, es $\le e^{Cq}k^{1/q}$. Tomando $q=\sqrt{\log M}$ y $a$ grande se obtiene la primera conclusión.

### 4. Diámetro de los grupos

Si $(x,y)\in\mathcal A_D$, al compararlo con $(y,y)$ resulta
$$
                        |x-y|^2\le D+A(x)-A(y).
$$
Se usa (3) para obtener $|x-y|\le C\sqrt D$.

Si un grupo tiene diámetro $>C D^6$, contiene entre sus extremos un intervalo de longitud comparable con $D^6$ tal que en todo tramo de longitud $8S$ de su interior hay una celda activa completa. Basta una elección entre una familia polinómica de intervalos deterministas, por ejemplo a partir de la primera celda del grupo y con longitud $\lfloor D^4\rfloor S$, dejando al principio una celda de margen. En ese intervalo tomemos $k\asymp D^3$ pares de tramos deterministas de longitud $8S$, separados en cada par por distancia $D^3$ y con las envolventes de los pares disjuntas. Todos los máximos de $A+G$ en esos tramos deben estar en $[m-D,m]$.

En (2) se tiene $A^0=L+J$ con $J$ no decreciente y variación en el intervalo $\le K D^3$ salvo excepción arbitraria. En efecto se acota por el incremento de $U-L$ y se usa la cola de los dos movimientos sobre el intervalo, con $D^3\le M$. Por tanto en más de la mitad de los pares la variación de $J$ sobre la envolvente del par es $\le D$ para $M$ grande. En esos pares los dos máximos de $L+G$ deben distar a lo sumo $2D+2$. Los eventos relativos a $L+G$ son independientes entre pares, pues sólo usan los incrementos en sus envolventes. En cada par, al fijar los incrementos en los dos tramos, la diferencia de máximos es un traslado de la normal del hueco de varianza $2D^3$. La probabilidad es $\le C D^{-1/2}$. Por la unión sobre subconjuntos de pares, la necesidad anterior cuesta $\le 2^k(C D^{-1/2})^{\lfloor k/2\rfloor}$. Esto y la unión polinómica dan la segunda conclusión. No se usó independencia entre $J$ y $L$.

### 5. Consecuencias para la distancia y el centro

Supongamos las pruebas (B), (U), (S) de [39] a los diámetros usados en $I$, con
$$
                    \rho<\alpha/6,\qquad h\ge20(p+2)/\alpha .
$$
Se exige que las leyes de los núcleos se conserven al condicionar en $A,g$. Entonces para umbrales $b$ cualesquiera, incluso elegidos con los dos perfiles,
$$
        \mathbb E_{A,g}\big|\Delta(M_K(A,g)-b)_+\big|
                           \le e\, M^{6p\alpha+o(1)} .            \tag{4}
$$
En efecto, salvo las excepciones anteriores, construyamos un rectángulo por grupo. Para la entrada usemos la envolvente de sus celdas, para la salida la ampliación de esa envolvente por $C\sqrt D$ de cada lado intersecada con $I$. Los huecos son $\ge\sqrt D$ en ambos lados para $M$ grande, y $R_i\le C'D^6$. Todos los pares competitivos están cubiertos. En (1) $T(R,D)\le C e M^{3p-\alpha h/2}\le C e M^{-5}$ y $F(R_i)\le C_p e M^{6p\alpha}$. Se usa §3 en esperanza. Para las excepciones de §4 o (2) basta (B) con $R\le M^3$. Esto prueba (4). Si la cara larga procede del lado derecho, se puede invertir el orden de lectura, transponiendo las dos coordenadas y reflejándolas si corresponde. Las tres pruebas y el argumento de cobertura son invariantes con esta transformación.

También se puede trasladar sólo el núcleo de una de las leyes, sumándole $a_0+a_1(y-x)$ con $E=|a_0|+|a_1|\le1$. Supongamos la cota de una sola ley [39, (4)] con $\rho_0\le\rho$ y $H_*\ge20(p+2)/\alpha$. Entonces el costo adicional en el lado izquierdo de (4) es
$$
                                  \le C E\, M^{\alpha/2}.         \tag{5}
$$
En efecto, en el suceso (3) y $\|K-p_0\|\le D$, para un maximizador antes o después del cambio se obtiene por comparación con $(y,y)$
$$
            (x-y)^2\le A(x)-A(y)+2D+|a_1||x-y| .
$$
Basta por tanto $|x-y|\le C\sqrt D$. La desigualdad Lipschitz de la prueba positiva y la evaluación de la diferencia en los dos máximos dan (5) en el suceso. En el complemento se usa $E(1+R)$ y la probabilidad de fallo. No se requiere una estimación de la pendiente distinta de $E\le1$.

### 6. Lectura con un cociente fijo y alturas crecientes

Si en §2 y (3) las excepciones tienen un término adicional $o(1)$ con $M$ fijo, los resultados (4) y (5) tienen errores adicionales $o_M(e)$ y $o_M(E)$ al crecer las alturas de las franjas. Con $M$ fijo se usó un número finito de sitios y la cota básica incondicional, de tamaño $\le M^{3p}e$, o la de cambio de centro de tamaño $\le E(1+M^3)$.

En particular, si se aproxima el perfil de la cara en la norma uniforme con error que tiende a cero en probabilidad para cada $M$ fijo, basta que la comparación (2) se tenga para el perfil aproximante con un error menor o igual que $1/2$, o exacta en el caso browniano. Se pasa al acoplamiento con (2) por desintegración de las leyes y unión de excepciones, preservando la independencia de la entrada opuesta. Esto sólo pide una aproximación sin tasa para los perfiles en un compacto fijo. Cuando un perfil no es continuo debe justificarse la medibilidad de los acoplamientos que se usen, por ejemplo conservando sus hipógrafos y sus aproximantes continuos.

Así para $\alpha$ suficientemente pequeño con $6p\alpha<1/4$ la pérdida en la comparación es a lo sumo $M^{1/4}$ para $M$ suficientemente grande antes del paso a alturas grandes. En unidades de una franja con escala vertical $M$ veces mayor que la pieza, el costo en (4) es entonces $\le e M^{-3/4}$ más un término $o_M(e)$. La ley de la cara y las ventanas siguen siendo hipótesis del resultado.

---

<a id="capitulo-43"></a>

## [43] Consistencia de los centros afines en pendiente y altura

Dos reglas para comparar los centros de franjas de distintos tamaños y pendientes. La primera usa sólo comparaciones puntuales de medias en una altura. La segunda pasa de un control del promedio de dos piezas a las variaciones entre alturas. Quedan identificadas las entradas probabilísticas que hay que demostrar para usarla. Se mantiene el parámetro de crecimiento $\ell$ común a las alturas consideradas.

### 1. Centro de referencia y comparaciones puntuales

Para una pendiente $\lambda\asymp\ell$, altura $m$ y duración $V$, pongamos
$$
 \begin{split}
     s_m(\lambda)&=\sqrt\lambda\,m^{1/3},\quad
     w_m(\lambda)=2\lambda m^{2/3},\quad
     z=(V-m\lambda)/w_m(\lambda),\\
     a(\lambda)&=\lambda+2\sqrt\lambda,\qquad
     b(\lambda)=1+\lambda^{-1/2},\\
     \mathcal T_{m,\lambda}(V)&=m a(\lambda)+b(\lambda)(V-m\lambda),\\
     \mathcal Z_{m,\lambda}(V)&=m A_m(\lambda)+B_m(\lambda)(V-m\lambda),\\
     U_m(\lambda)&=A_m(\lambda)-a(\lambda),\qquad
     V_m(\lambda)=B_m(\lambda)-b(\lambda).
 \end{split}                                                     \tag{1}
$$
La notación $V_m$ sólo designa aquí el coeficiente de corrección lineal. La franja browniana libre con deriva uno en cada fila, de altura $m$ y duración $V>0$, tiene peso crudo $P_m^{\rm raw}(V)$ con media
$$
             V+\sqrt V\,\mathbb E L^B_m(0,1)
$$
por escalamiento, en la notación de [28]. En particular, **cualquier** carta $(m,\lambda)$ produce exactamente la misma referencia de media cruda. Su diferencia con $\mathcal T_{m,\lambda}(V)$ dividida por $s_m(\lambda)$ es la media de $P_m(0,z)$ de [28, (1)]. Se compone con otras franjas crudas al maximizar sobre los tiempos de corte.

Consideremos un peso aleatorio crudo $K_m^{\rm raw}(V)$ de media finita que tampoco depende de la carta, con extremos deterministas. Se permiten modificaciones de media de módulo $\le e_m s_m(\lambda)$ en lo que sigue, aumentando constantes. La condición de comparación en una pendiente es
$$
 \left|\mathbb E(K_m^{\rm raw}(V)-P_m^{\rm raw}(V))
     -mU_m(\lambda)-V_m(\lambda)(V-m\lambda)\right|
                   \le C e_m s_m(\lambda),\qquad |z|\le 1.       \tag{2}
$$
Se obtiene por ejemplo de (B) de [39] con perfiles puntuales, umbral $-\infty$ y $R=1$. La cota se exige sobre un intervalo de pendientes contenido en un compacto de $(0,\infty)$ por $\ell$, a altura fija.

### 2. Variación en la pendiente

Para $\lambda,\mu$ del intervalo y $Z=m^{1/3}|\mu-\lambda|/\ell$, (2) da
$$
 \begin{split}
 |V_m(\mu)-V_m(\lambda)|\,w_m(\lambda)
                        &\le C' e_m s_m(\lambda)(1+Z),\\
 m|U_m(\mu)-U_m(\lambda)-V_m(\lambda)(\mu-\lambda)|
                        &\le C' e_m s_m(\lambda)(1+Z)^2 .
 \end{split} \tag{3}
$$
En efecto para $m|\mu-\lambda|\le \min(w_m(\lambda),w_m(\mu))/4$, evaluemos ambas expresiones de (2) en $V=m\mu$ y $V=m\mu+w_m(\mu)/4$ para $m$ grande. Ambos valores caben en las dos cartas, pues las pendientes a esa distancia tienen cociente tendiente a uno. Restar las identidades en la primera duración da la segunda cota local, y sustraer la diferencia de esas identidades en las dos duraciones da la primera. Se cubre el segmento entre $\lambda,\mu$ por $\le C(1+Z)$ pasos de este tipo. La variación de la pendiente se suma. Para el valor se suman también los productos de cada paso por la variación de pendiente ya acumulada desde $\lambda$. El tamaño de cada paso multiplicado por $m$ es $\le C w_m(\lambda)$. Esto prueba (3). No se supuso regularidad inicial de los dos coeficientes.

En particular para $\mu=V/m$ en el intervalo, al recentrar un valor crudo de la carta de su propia duración en la carta de $\lambda$, el cambio determinista normalizado es
$$
 \frac{\mathcal Z_{m,\mu}(V)-\mathcal Z_{m,\lambda}(V)}{s_m(\lambda)}
          =-\frac{4z^2}{(1+\sqrt{\mu/\lambda})^2}
                               +O(e_m(1+|z|)^2).                \tag{4}
$$
Para la referencia esto es exacto sin el error. En efecto,
$$
       V+2\sqrt{mV}-\mathcal T_{m,\lambda}(V)
                      =-\frac{(\sqrt V-\sqrt{m\lambda})^2}{\sqrt\lambda}.
$$
Al racionalizar la diferencia de raíces y dividir por $s_m(\lambda)$ se obtiene el primer término de (4). A distancia $|z|\le R$ el error al sustituir el primer término por $-z^2$ es $\le C R^3 m^{-1/3}$. Para distancias mayores basta la penalización $-c z^2$ si $e_m$ es pequeño, con una constante aditiva $C e_m$.

### 3. Una cuenta determinista en enteros

Sea $F$ real sobre las alturas enteras entre $m_0$ y $m$, con $m\ge 12m_0$ suficientemente grande. Si
$$
       |F(i+j)-F(i)-F(j)|\le E
\quad(i,j\ge m_0,\ i+j\le m,\ 1/4\le i/j\le4),                 \tag{5}
$$
entonces
$$
 \sup_{m/2\le i,j\le m}
                 |F(i)/i-F(j)/j|\le C E/m .                     \tag{6}
$$
Sólo se usan en (5) sumas con sumandos $\ge\lfloor m/6\rfloor$.

En efecto para $u=\lfloor m/6\rfloor$ restemos la recta afín que interpola a $F$ en $u$ y $3u$. En cualquier entero $k\in[u,3u]$ eligiendo la punta más próxima $l$, el reflejado $2k-l$ está en el mismo intervalo. Por (5), $F(k)$ dista a lo sumo $E$ del promedio de $F(l)$ y $F(2k-l)$, usando dos descomposiciones de $2k$. El máximo del residuo en módulo en el intervalo es así $\le E$ más su mitad, luego $\le 2E$. Como $F(2u)$ está a lo sumo a $E$ de $2F(u)$, el término independiente de aquella recta tiene módulo $\le 3E$. Para $m/2\le j\le m$ descomponemos $j$ en tres enteros de diferencia a lo sumo uno. Están todos en $[u,3u]$. Se suman primero dos y luego el tercero, con cocientes admisibles. Así $F(j)$ dista de la parte lineal de la recta en $\le17E$. Dividir por $j$ prueba (6). La prueba evita cualquier error de redondeo de la pendiente de la recta.

### 4. Regla para dos piezas independientes

Sea $t=i+j$ con $i/j\in[1/4,4]$, $\lambda$ fijo y $z=0,1$. Tomamos las unidades de $t$ y un punto de corte de desplazamiento $x$, de modo que los dos argumentos de duración son $i\lambda+w_t x$, $j\lambda+w_t(z-x)$. Se maximiza sobre el conjunto de $x$ admisible. Se puede restringir la búsqueda a una ventana común, mientras se verifiquen las condiciones siguientes. Cada ambiente tiene sus propias dos piezas independientes.

Sea $F_t(x)$ la suma de los pesos crudos de las dos piezas reales menos sus respectivos centros $\mathcal Z_{i,\lambda},\mathcal Z_{j,\lambda}$ en esas duraciones, dividida por $s_t$. Sea $G_t(x)$ la análoga para la referencia con $\mathcal T$. Omitimos la dependencia en $i,j,z,\lambda$. Pongamos $\tau=i/t$ y
$$
      \Psi_t(q)=\mathbb E\sup_x\{F_t(x)+q(x-\tau z)\}.
$$
Las siguientes son **hipótesis** en esta regla, uniformes en los parámetros.

1. Se tiene (2) a altura $t$ en las dos duraciones indicadas. Al maximizar las sumas crudas de las piezas se recuperan las medias crudas de altura $t$ con error $\le C e_t s_t$ para los dos modelos.
2. Se tiene
$$
                  |\Psi_t(0)-\mathbb E\sup_x G_t(x)|\le C e_t .  \tag{7}
$$
Aquí se restaron los centros en las duraciones **efectivas de cada pieza** antes de optimizar.
3. Para cada $|q|\le1$ fijo, al crecer $\ell,t$ con $e_t\to0$ se tiene
$$
               \Psi_t(q)-\Psi_t(0)=\tfrac14\tau(1-\tau)q^2+o(1).
                                                                    \tag{8}
$$
4. Para las dos alturas menores se tiene $w_t |V_i(\lambda)-V_j(\lambda)|/s_t\le C_0 e_t$ con $C_0$ fijo. Se puede admitir una constante que dependa del tope inductivo. No se supone esa cota para la altura $t$.

Entonces
$$
 \begin{split}
 |tU_t-iU_i-jU_j|&\le C_1 e_t s_t,\\
 |tV_t-iV_i-jV_j|&\le C_1 e_t\, t s_t/w_t.
 \end{split} \tag{9}
$$
La constante $C_1$ depende de las constantes de las condiciones 1–2. Se puede tomar independiente de $C_0$ haciendo crecer suficientemente $\ell$ después de fijarlo.

En efecto $\Psi_t$ es convexa. Para $0<r\le1$ y $0<|q|\le r$, las pendientes secantes desde cero se encuentran entre las pendientes a $-r$ y $r$. Así (8) y después $r\downarrow0$ dan
$$
                  \Psi_t(q)-\Psi_t(0)=o(e_t)
                          \quad (|q|\le C_0 e_t).                \tag{10}
$$
El error es uniforme para cada $C_0$ fijo. Al devolver los centros crudos a la suma para el modelo real, la parte afín que no es común a las dos piezas tiene argumento
$$
          q=\frac{w_t}{s_t}(V_i-V_j)
$$
en (10). En efecto la parte debida a las dos pendientes en unidades crudas es
$$
 w_t(V_i x+V_j(z-x))
       =w_t z\,\frac{iV_i+jV_j}{t}+w_t(V_i-V_j)(x-\tau z).
$$
La referencia $\mathcal T$ es aditiva. Por (7), (10) y la primera condición queda
$$
   \left|tU_t-iU_i-jU_j+
       w_t z\left(V_t-\frac{iV_i+jV_j}t\right)\right|
          \le C' e_t s_t.
$$
Los dos valores de $z$ dan (9).

En el régimen uniforme de alturas y parámetros crecientes de arriba, con $e_t\to0$ uniformemente sobre los índices usados, si $e_t$ es no decreciente, (9) para las parejas de §3 da
$$
 \sup_{i,j\in[m/2,m]}
 \frac{m|A_i-A_j|+w_m|B_i-B_j|}{s_m}
                            \le C_2 e_m .                       \tag{11}
$$
Se aplica (6) a $tU_t$ y $tV_t$ por separado, observando que $s_t$ y $t s_t/w_t$ son crecientes en $t$. Para comprobar (11) por primera vez a altura $m$, en las condiciones 1–4 para las parejas de (5) utilizadas en §3 sólo se comparan pendientes de sumandos estrictamente menores que $m$. Se recupera la condición 4 desde (11) a alturas menores por un número acotado de pasos de razón a lo sumo dos. La constante inductiva puede ser mayor que $C_2$ si las cotas de las condiciones 1–2 no dependen de aquélla. Para cualquier $m_0\le i\le j$ en el rango con (11), si $e_j/e_i\le(j/i)^\xi$ para todas las parejas del rango, $\xi<1/3$ fijo, se tiene también
$$
             \frac{i|A_i-A_j|+w_i|B_i-B_j|}{s_i}
                                \le C_3 e_i .                   \tag{12}
$$
Se duplica $i$ sucesivamente truncando el último paso. Las sumas reciben factores $2^{-2k/3}$ y $2^{-k/3}$ respectivamente, contra el aumento $2^{(k+1)\xi}$ de $e$. Si se trabaja en intervalos de pendientes que se reducen con la altura, estas afirmaciones valen en la intersección de los intervalos usados.

### 5. La expresión cuadrática del límite

Una condición suficiente para (8) es la siguiente. En cada sucesión con $\tau\to\tau_0\in[1/5,4/5]$ la suma $F_t$ converge en ley en compactos, en el sentido de aproximación uniforme por funciones continuas, a
$$
    F(x)=\mathcal S_{\tau_0^{1/3}}(0,x)
           +\mathcal S'_{(1-\tau_0)^{1/3}}(x,z)
$$
con hojas de Airy independientes escaladas como en [36]. Las ventanas admiten eventualmente todo compacto. Para $|q|\le1$ fijo las esperanzas del máximo con inclinación en cada compacto que contiene el origen convergen y aproximan las globales al aumentar el compacto con error uniforme que tiende a cero en límite superior. En esta formulación las hipótesis se pueden verificar por integrabilidad uniforme y localización. De hecho basta lo correspondiente para los máximos sobre intervalos $[-R,R]$.

Por la identidad de traslación de [DOV, Lema 9.1] usada en [36] y la simetría en lectura invertida, la ley del proceso
$$
                 F(x)+\frac{x^2}{\tau_0}
                                +\frac{(z-x)^2}{1-\tau_0}
$$
es estacionaria. La suma que se agregó es $z^2+(x-\tau_0 z)^2/(\tau_0(1-\tau_0))$. Completar el cuadrado da que el supremo de $F(x)+q(x-\tau_0 z)$ en la recta tiene la ley del supremo sin inclinación más $\tau_0(1-\tau_0)q^2/4$. Estos supremos son integrables por la cota de [DOV, Prop. 10.6] en intervalos crecientes y la parábola negativa. Concretamente se puede sumar en anillos de radio $2^k$ la parte positiva por encima de la mitad de la penalización cuadrática usando la cola exponencial estirada con prefactor polinómico y las potencias de logaritmo del enunciado, y en el otro sentido basta evaluar en cero. Pasando a esperanzas en la condición suficiente resulta (8) por subsucesiones. No se precisan tasas ni la identificación de la ley de la geodésica para (10).

---

<a id="capitulo-44"></a>

## [44] Núcleos crudos y base de la inducción en ley

Se prueba la entrada simultánea de las cuatro distancias de [39] en un primer rango y se separan las cotas gruesas a cualquier altura. En esta versión se usan sólo el acoplamiento por filas, las cotas brownianas y argumentos de Poisson en cajas cortas. Ninguna comparación en el rango superior es hipótesis del capítulo.

### 1. Parámetros

Fijemos $\nu\ge1$ y hagamos $\ell\to\infty$. Usaremos las alturas enteras
$$
        m_0=\lceil\ell^{1/50}\rceil\le m\le\ell^\nu,\qquad
                              m_b=\lfloor\ell^{1/20}\rfloor,
$$
con base hasta $m_b$. Para la pendiente de duración por fila usemos
$$
 \lambda\in J_m=\ell\,[1/2+\ell^{-1/1000}\log(m/m_0),
                               2-\ell^{-1/1000}\log(m/m_0)].
$$
Todas las pendientes quedan comparables con $\ell$ y las cercanas a $\ell$ se conservan en todas las alturas. Para $j\le(1-c)m$ con $c>0$ fijo el margen en $J_j$ desde $J_m$ es $\ge c\ell^{1-1/1000}$. Se trabaja en ventanas físicas y de índices de filas de cualquier grado polinómico fijo en $\ell$. Una excepción arbitraria tiene probabilidad $O_A(\ell^{-A})$ para todo $A$ fijo, ajustando las constantes según ese grado y la potencia pedida. Los resultados por franja con centro de tiempo arbitrario usan invariancia por traslación.

Se fijan los siguientes exponentes, deliberadamente holgados en la base,
$$
 \begin{split}
        0<\xi&<1/(1000\nu),\qquad e_m=\ell^{-1/500}m^\xi,\\
        R_c&=\ell^{1/1000000},\qquad R_e=\ell^{1/10000},
                 \qquad p\ge 10000.
 \end{split}                                                     \tag{1}
$$
Así $e_m\le\ell^{-1/1000}$ y $e_m R_c^p\ge\ell^{8/1000}$. Se desean las pruebas de [39] al menos hasta $R_c$ y para componer se podrán usar hasta $R_e$ si se dispone del argumento de saturación de [39, §5] en diámetros grandes. Se fijan también $0<\rho_0\le\rho<1/2$ y $h$ finito arbitrariamente grande. En esta nota los exponentes y las constantes en la ley de probabilidad se fijan antes de aumentar $\ell$. La letra $K$ en errores numéricos permite potencias del logaritmo de $\ell$.

### 2. Modelo con puntas cerradas

Sobre $m$ filas consecutivas de procesos de Poisson independientes de tasa uno en la recta consideramos el máximo $K_m^{\rm raw}(u,v)$ del número de marcas en sucesiones de tiempos estrictamente crecientes en $[u,v]$, etiquetas no decrecientes y al menos una marca de cada fila. Los índices se ordenan según el recorrido de las visitas. Se asigna el valor $-\infty$ a la inviabilidad. En casi toda realización localmente finita sin coincidencias de tiempos existen los máximos cuando son viables. Como función de las dos puntas la altura es semicontinua superior, pues en un compacto se toma el máximo de un número finito de pesos sobre condiciones cerradas de pertenencia. También es medible por esta descripción o por enumeración de las marcas. El libre crudo de Poisson se define igual sin la exigencia de visitas.

Entre bandas disjuntas, con sus posiciones de filas sobrentendidas, vale
$$
               K_{i+j}^{\rm raw}(u,v)=
              \max_{u\le z\le v}(K_i^{\rm raw}(u,z)
                                     +K_j^{\rm raw}(z,v)).       \tag{2}
$$
Los dos lados cerrados no permiten repetir una marca, por separación de las filas y ausencia de coincidencias. Toda cadena se corta entre ambas bandas y toda pareja de cadenas admisibles se concatena. El mismo hecho da la maximización entre cualquier número finito de bandas y permite escoger el tiempo de corte en todo el intervalo entre la última marca de una y la primera de la siguiente.

En los ensayos de leyes se usa la versión finita
$$
       K_m^f(u,v)=\max(K_m^{\rm raw}(u,v),-\ell^{10+4\nu}).
$$
Este piso se aplica **después** de maximizar todas las visitas de la franja. No se usa (2) para el núcleo con piso sin justificar la retirada del piso. En un intervalo de duración $\ge c m\ell$ y extremos en una ventana polinómica, se tiene viabilidad simultánea de todas las franjas consideradas salvo excepción de probabilidad $O_A(\ell^{-A})$ para cualquier $A$. Por ejemplo, en cada fila todo subintervalo interior de longitud $c\ell/2$ contiene una marca salvo tal excepción, por huecos de Poisson y unión en una malla entera. Se usan intervalos sucesivos disjuntos para las visitas. Tanto para la viabilidad como para las cotas de peso se pueden trasladar todos los tiempos por un origen determinista común.

El núcleo de referencia crudo $P_m^{\rm raw}$ es el máximo de incrementos de $m$ movimientos brownianos estándar de dos lados con deriva uno a lo largo de una trayectoria con tiempos no decrecientes entre $u$ y $v$. La orientación de filas se toma en el orden de recorrido de [28]. Para $v\ge u$ vale (2) con estos pesos y sus incrementos en lugar de las marcas. En compactos de puntas admisibles el núcleo es continuo. Todas las muestras de distintos grupos de filas en un solo producto son independientes. No se imponen dependencias entre la ley real y la de referencia salvo al especificar acoplamientos.
Con $s_m,w_m,z,\mathcal T,\mathcal Z$ de [43, (1)] se toman en una franja los tiempos físicos $u=w_m x$, $v=m\lambda+w_m y$, eventualmente trasladados por un origen común, y los núcleos
$$
        Q_{m,\lambda}(x,y)=\frac{K_m^f(u,v)-\mathcal Z_{m,\lambda}(v-u)}{s_m},
 \qquad P_{m,\lambda}(x,y)=\frac{P_m^{\rm raw}(u,v)-\mathcal T_{m,\lambda}(v-u)}{s_m}.
                                                                    \tag{3}
$$
Se usa el mismo símbolo para la ley al aplicar [39]. Ambos son invariantes por traslación simultánea en los dos argumentos. La referencia es en ley $P_m$ de [28, (1)], sin dependencia en $\lambda$. Las ventanas de diámetro $\le R_e$ tienen duraciones comparables con $m\lambda$ ya que $R_e m_0^{-1/3}=o(1)$. En composición las coordenadas físicas se trasladan por $\lambda$ veces el desplazamiento en filas. Con centro común en todas las piezas, el término sustraído es aditivo.

### 3. Acoplamiento elemental para las primeras alturas

En $m\le m_b$ y en toda ventana de diámetro $\le R_e$ se pueden acoplar el libre de Poisson y el browniano con deriva uno de modo que para todas las puntas en ella, también sobre cualquier subintervalo de su intervalo físico abarcador,
$$
            |P_{\rm Pois}^{\rm raw}-P_m^{\rm raw}|\le C m\ell^{31/100}
                                                                    \tag{4}
$$
salvo fallo arbitrario en potencias de $\ell^{-1}$. Damos una construcción para no requerir una tasa en el teorema de aproximación fuerte.

Para una variable $Z$ de ley Poisson de media uno menos uno, sea $p_k=\Pr(Z=k)$, $k\ge-1$. Tomemos $J\ge0$ entero de masas $(j+1)p_j$ para $j\ge0$, normalizadas por la media de $Z+1$. Detengamos un movimiento estándar iniciado en cero a la primera salida de $(-1,J)$, con tiempo cero para $J=0$. Dado $J=j\ge1$, sale en $j$ con probabilidad $1/(j+1)$, y el tiempo tiene media $j$ por las martingalas del movimiento y de su cuadrado menos el tiempo. Todos sus momentos de orden $k$ están acotados por $C_k(1+j)^{2k}$ comparando con la salida del intervalo simétrico y usando la probabilidad positiva de salir en una unidad de tiempo en la escala uno. Por tanto la posición detenida tiene ley $Z$, el tiempo de detención tiene media $\mathbb E J=\mathbb E(Z(Z+1))=1$ y tiene momentos finitos de todo orden.

Se repite desde cada detención con umbrales independientes nuevos. Por Markov fuerte se obtienen pares de incrementos y tiempos independientes e idénticamente distribuidos. Al sumar uno a cada incremento del movimiento detenido se obtienen las cuentas de Poisson en los intervalos físicos sucesivos de duración uno. Condicionalmente a las cuentas se colocan las marcas en esos intervalos con puntos uniformes independientes. El movimiento original sin cambio de tiempo da la referencia browniana de la fila. Se puede comenzar en cualquier origen físico determinista y completar con incrementos independientes fuera de la región necesaria.

El intervalo abarcador requiere a lo sumo $C\ell^{21/20}$ pasos en la escala física. Para las sumas de los tiempos de detención centrados el momento de orden $2q$ hasta el paso $k$ está acotado por $C_q k^q$, expandiendo y omitiendo los índices de multiplicidad uno. Por tanto salvo fallo arbitrario todas las detenciones distan de sus índices en $\le\ell^{56/100}$, por unión sobre pasos y filas y elección de $q$. En un movimiento browniano la oscilación en pares a esa distancia o menor hasta tiempo $C'\ell^{21/20}$ es $\le C\ell^{31/100}$ con fallo arbitrario por reflexión y cubierta de intervalos. También todas las cuentas en intervalos unitarios tienen ese tope. Así el error del conteo acumulado respecto de la referencia con deriva, incluyendo ambos límites en las marcas, es $\le C\ell^{31/100}$. Se suman dos errores por fila en cada partición de tiempo. El libre de Poisson es el máximo sobre esas particiones, con omisiones permitidas, ya que las marcas son distintas en tiempo. Para intervalos degenerados se pueden incluir las marcas de ambos extremos sin repetir ninguna fila. Se obtiene (4).

En toda ventana física polinómica, para $1\le d\le m_b$ y $V\asymp d\ell$, el libre de Poisson $P_{\rm Pois}^{\rm raw}$ y las visitas obligatorias satisfacen simultáneamente, salvo excepción arbitraria,
$$
       0\le P_{\rm Pois}^{\rm raw}(u,u+V)-K_d^{\rm raw}(u,u+V)
                                          \le C_A d^2\log\ell .    \tag{4a}
$$
En efecto, tomando $L=C_A'\log\ell$ suficientemente grande, por una malla entera, vacío de Poisson y Chernoff, en cada fila todo intervalo de longitud $L$ contiene una marca interior y todo intervalo de longitud $\le dL$ contiene a lo sumo $C dL$ marcas. La unión es polinómica, también sobre $d$. Dados cortes óptimos $t_0=u,\ldots,t_d=u+V$ del libre se usan
$$
                 t'_i=u+(1-dL/V)(t_i-u)+iL .
$$
Se conservan ambas puntas y cada fila recibe duración $\ge L$. Cada corte se mueve a lo sumo $dL$. Son viables las visitas y se pierden a lo sumo $2C dL$ marcas por fila. La cuenta incluye los dos lados de los cortes y no hay coincidencias entre filas.

En la base $m_0\le m\le m_b$ fijemos $A_m=a$, $B_m=b$ de [43, (1)]. El costo de (4a) dividido por $s_m$ es $O_A(\ell^{-5/12}\log\ell)$. De (4), dividiendo por $s_m\ge c\ell^{1/2}m^{1/3}$, resulta en el acoplamiento
$$
           \|Q_{m,\lambda}-P_{m,\lambda}\|_{I^2}
                                \le \ell^{-1/8}                  \tag{5}
$$
con fallo arbitrario, uniformemente en $|I|\le R_e$. El exponente de $m^{2/3}\ell^{31/100-1/2}$ en $\ell$ es a lo sumo $-19/100+1/30<-1/8$. En (5) las normas de ambos núcleos tienen momentos de cada orden fijo acotados por un polinomio de $\ell$, por las sumas de cuentas, las oscilaciones de movimientos y el piso. En particular la norma de la diferencia tiene en todo $L^q$, $q$ fijo finito, cota $2\ell^{-1/8}$ para $\ell$ grande. Esto prueba de modo directo (B) en la base.

### 4. Cotas de una sola ley para la referencia

Para $P_{m,\lambda}$ de (3) y cualquier $m$ en el rango, se tiene [39, (4)] a todo nivel positivo, con cualquier exponente de cola fijado y parámetro $\rho_0>0$, en $1\le R\le R_e$. En cuadrados de lado uno alrededor de cero el error sobre la parábola tiene momentos uniformes de todos los órdenes. Basta [DOV, Teo. 1.3] para su aproximación en norma uniforme con momentos exponenciales estirados a la hoja y [DOV, Prop. 10.6] para la hoja. Las referencias son a [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7). Se puede usar cualquier lado constante en este argumento. Para una caja unitaria alrededor de $x_*,y_*$ arbitrarios en la ventana, se traslada el origen y se toma la carta centrada en $\mu=\lambda+w_m(\lambda)(y_*-x_*)/m$ de modo que los dos argumentos en ella quedan en un compacto fijo. Por (4) de [43] sin su término de error, al centrar la carta nueva se obtiene la parábola con error de Taylor $\le C R^3 m^{-1/3}$ en la ventana original, acotado por uno. Más explícitamente, para la duración efectiva $V$ se interpone la referencia $V+2\sqrt{mV}$ entre las dos tangentes. El residuo en la carta nueva es acotado por una constante al dividir por $s_m(\mu)$, y en la original vale $-z^2+O(R^3m^{-1/3})$ al dividir por $s_m(\lambda)$. Las escalas tienen cociente acotado. Una unión sobre $O((1+R)^2)$ cajas unitarias, usando momentos suficientemente altos según $\rho_0$ y el exponente pedido, da la cota afirmada. En efecto el momento de orden $q$ de la norma global elevado a $1/q$ es $\le C_q R^{2/q}$.

También vale el acoplamiento de [39, §2] para esa ley. Damos los detalles de localización. Para una pareja fija de extremos de argumentos $x,y$ en la ventana, la máxima desviación en unidades $w_m$ de la trayectoria óptima extrema derecha respecto del segmento recto tiene cola menor que toda potencia fijada. Aquí se comparan primero las posiciones físicas de corte con la interpolación lineal al salir de cada fila. Se usa [DOV, Lema 9.3] en la misma forma que [38, §3], evitando aplicarlo en puntas aleatorias.

Dividamos diádicamente el intervalo entero de filas en mitades redondeadas, hasta tamaño uno. Un nodo de tamaño $d$ en el nivel $k$ tiene $d\le 2m\,2^{-k}$. Fijemos $1\le r\le m^{1/12}$ y una constante $C_2$ grande. En las dos puntas de cada nodo ensayamos los puntos de una malla de paso $\lambda d^{2/3}$ a distancia $\le C_2 r w_m+2\lambda d^{2/3}$ de las posiciones del segmento recto **del intervalo original**. Son $\le C(1+r) 2^{2k/3}$ por punta. Para todas las parejas de estos puntos que abarquen una duración entre $\lambda d/4$ y $4\lambda d$, con $d\ge2$, el Lema 9.3 da en la mitad del nodo una desviación respecto de su propia interpolación $\le C r(k+1)^2\lambda d^{2/3}$ salvo fallo total $\le C_A r^{-A}$ para cualquier $A$. Se suman los pares, los $\le 2^k$ nodos y los niveles usando la cola $e^{-c r^{3/4}(k+1)^{3/2}}$. El umbral local se toma independiente de $C_2$.

Detenemos la subdivisión en cuanto $d<C_3 r^3(k+1)^6$. En los nodos anteriores se tiene por inducción de arriba hacia abajo una desviación de corte respecto de la interpolación **entre sus dos puntas reales** de a lo sumo
$$
                         C r (k+1)^2\lambda d^{2/3}.            \tag{6}
$$
En efecto al sumar el efecto de los desvíos de los ancestros sobre la duración por fila la cota es $C\lambda r (k+1)^2 d^{-1/3}$ por la progresión geométrica, menor que $\lambda/8$ con $C_3$ grande. La duración original por fila es $(1+o(1))\lambda$. Los dos redondeos simultáneos, ambos hacia abajo y ambos hacia arriba, quedan entonces en el rango de duraciones de las parejas ensayadas. El orden [DOV, Lema 3.6] para las trayectorias extremas derechas da (6), con el costo del paso de malla. Se usan restricciones de la extrema derecha original, que son extremas derechas entre las puntas reales por sustitución de un óptimo. La suma de (6) sobre los ancestros es $\le C r w_m\sum_{k\ge0}(k+1)^2 2^{-2k/3}$, por lo que se pudo fijar $C_2$ antes de la unión para mantener todas las puntas en el rango ensayado.

En los nodos detenidos la monotonía de los tiempos de corte acota cualquier desviación adicional por $C\lambda d$. Para $r\le m^{1/12}$ la cota $C\lambda r^3(1+\log m)^6$ es $\le C' r w_m$. Para $r>m^{1/12}$ basta usar el fallo en $m^{1/12}$ y aumentar la potencia, pues la desviación total nunca supera $C m^{1/3} w_m$. Así se prueba la cola polinómica arbitraria. También queda cubierta toda la porción horizontal de cada trayectoria en cada fila, ampliando la cota por un paso de la interpolación original.

Para dos rectángulos de argumentos separados por $\sqrt D$ en ambos lados y en el mismo orden, las líneas de interpolación de los dos haces de pares conservan una separación de al menos $\sqrt D$ en las unidades de $w_m$. En cada haz bastan las dos trayectorias de las esquinas diagonales por el mismo orden de las extremas. Se puede tomar un tubo alrededor de cada haz de margen $\sqrt D/4$ para $D$ grande, absorbido el paso por fila. Al conservar en copias nuevas sólo los incrementos del tubo pertinente y usar incrementos nuevos independientes fuera, como en [36, §2], se obtiene un acoplamiento con las restricciones independientes salvo fallo de orden $C_A D^{-A}$ para todo $A$. Para $D$ acotado se aumenta la constante. Ello basta para [39, §2].

#### 4.1. Dos estimaciones simultáneas para Poisson en bloques cortos

Usaremos $K_{\log}$ para factores acotados por $C_A\log^{C_A}\ell$ que pueden variar entre líneas. Sea $P_d^{\rm lib}$ el libre de Poisson. Para $1\le d\le m_b$, $\theta\asymp\ell$, $v\ge0$, $x=v/(\theta d)$, en toda ventana polinómica tenemos salvo excepción arbitraria simultáneamente
$$
 P_d^{\rm lib}(u,u+v)
   \le \mathcal T_{d,\theta}(v)
             -c\sqrt\theta\,d(\sqrt x-1)^2
                      +K_{\log}\sqrt\ell\,d^{1/3}.               \tag{6a}
$$
Asimismo si $v/d\asymp\ell$,
$$
 K_d^{\rm raw}(u,u+v)\ge v+2\sqrt{dv}-K_{\log}\sqrt\ell\,d^{1/3}.
                                                                    \tag{6b}
$$
Los factores de comparabilidad se fijan antes de las estimaciones.

En efecto, sea $T=\ell^{21/20}\log^2\ell$. En §3 la construcción de (4) admite una ventana de longitud $T+4$. La cantidad de pasos crece por un polilogaritmo, que se absorbe en el margen de potencia $56/100-(21/20)/2>0$ para los tiempos de detención y en el de la cota de oscilación browniana. Para dos puntas enteras fijas a distancia $v\le T+2$ y una banda fija, la referencia sin deriva tiene ley $\sqrt v L_d^B(0,1)$. Por [DOV, Teo. 1.3 y Prop. 10.6] en el origen, $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ tiene cola $\le C\exp(-c h^{3/2})$ a nivel $h\ge1$, uniformemente en $d$. Para los valores acotados de $d$ basta sumar las oscilaciones brownianas. Con (4) se obtiene
$$
          |P_d^{\rm lib}(u,u+v)-v-2\sqrt{dv}|
                   \le K_{\log}\sqrt v\,d^{-1/6}
                                    +C d\ell^{31/100}             \tag{6c}
$$
con fallo arbitrario. Se pasa a probabilidades de los relojes para cada par fijo antes de unir sobre las bandas y puntas enteras, en número polinómico. No se requiere un mismo movimiento browniano en todas las comparaciones.

Para $v\le T$ real se redondea el intervalo hacia afuera en la cota superior y hacia adentro en la inferior cuando $v/d\asymp\ell$. El cambio de forma es $O(1+\sqrt d)$ aun cerca de cero. Al restar la tangente de $\theta$ la forma deja $-\sqrt\theta\,d(\sqrt x-1)^2$. El error que depende de $v$ queda acotado por $K_{\log}\sqrt\theta\,d^{1/3}\sqrt x$ más el costo de redondeo. La parte con $|\sqrt x-1|$ se absorbe con media pérdida cuadrática y $K_{\log}\sqrt\theta\,d^{-1/3}$. Los demás errores, incluidos los de (4a) cuando se usa el límite inferior, son $o(\sqrt\ell\,d^{1/3})$. Se deducen (6a) y (6b) en este rango.

Para $v>T$ toda cuenta de una fila en un intervalo de longitud $a$ es a lo sumo $a+C_A(\sqrt{a\log\ell}+\log\ell)$ simultáneamente en la ventana, por Chernoff y redondeo exterior. Sumando sobre las filas de los cortes de cualquier trayectoria se obtiene $v+C_A(\sqrt{dv\log\ell}+d\log\ell)$ por Cauchy–Schwarz. Como $x\ge c'\log^2\ell$, el error es $o(v/\sqrt\theta)$ y se tiene (6a), por ejemplo con $c=1/2$. La pendiente $\theta$ en toda la argumentación puede insertarse después de las uniones.

### 5. Las cuatro pruebas en la base

Mostramos (C), (U) y (S) de [39] hasta $R_e$ con $C_*=2$ en la base. Por (5) y desigualdad triangular cada lado izquierdo cuesta $\le6\ell^{-1/8}$, incluso el máximo de dos copias independientes acoplando cada una con su referencia. Por tanto bastan los niveles $D\ge\ell^\zeta$ para $\zeta=1/(100(h+1))$. En efecto para $D<\ell^\zeta$ el lado derecho de [39, (1)] es al menos $2^{1-h}\ell^{-1/500-\zeta h}$.

Para los niveles restantes, (5) y §4 por unión de cajas unitarias dan para ambas leyes
$$
                      \|K-p_0\|_{I^2}\le D/4
$$
salvo fallo arbitrario en potencias de $\ell^{-1}$. Se usan momentos tan altos como sean necesarios según $\zeta$ y el grado de la unión sobre las cajas, sin depender de los perfiles. En (C) y (U) las pruebas de cola y la diferencia por supresión se anulan en este evento en cada ley por separado. Para (S) hace falta también el acoplamiento de una sola ley de [39, §2]. En la referencia ya se obtuvo en §4 con fallo arbitrario al nivel indicado.

Para el modelo con visitas en la base $m\le m_b$, $V/m=\theta\asymp\ell$, consideremos un prefijo de $j$ filas y duración $v$ de un óptimo con visitas. Por (6b) en la franja y (6a) en los dos trozos, usando la misma tangente de $\theta$ y descartando la segunda pérdida cuadrática,
$$
                     (\sqrt v-\sqrt{\theta j})^2/\sqrt\theta
                                 \le K_{\log}\sqrt\ell\,m^{1/3}.
$$
Por tanto $|v-jV/m|\le K_{\log}\ell m^{2/3}$ para todas las puntas y cortes simultáneamente. Basta multiplicar la cota de la diferencia de raíces por su suma, que es $\le2\sqrt V$. También se cubre la porción de trayectoria en cada fila ampliando por un paso de la recta. Para los rectángulos de (S) los tubos de ancho $\sqrt D\,w_m/4$ en torno a cada haz de segmentos encierran así los óptimos y están separados para $\ell$ grande con $D\ge\ell^\zeta$. Se copian los relojes en los tubos y se completa fuera con muestras independientes como en §4. Cuando el encierro se cumple en las tres realizaciones las restricciones coinciden en los dos rectángulos.

En el acoplamiento de (S) los dos máximos coinciden cuando además vale la cota anterior de $\|K-p_0\|$. Los tres costos excepcionales en esperanza son menores que cualquier potencia de $\ell^{-1}$, por Cauchy–Schwarz y los momentos polinómicos antes indicados, pues se puede restar el valor determinista de la prueba parabólica, común a las dos versiones por las condiciones de déficit. Así se obtienen las cuatro pruebas. Para las hipótesis de probabilidad de una sola ley en **todos** los niveles $D$ y alturas, se dará un argumento adicional, ya que el radio polilogarítmico en $\ell$ de la última localización no basta si $D$ aumenta lentamente.

### 6. Estimación gruesa en toda altura

Supongamos para una altura $m$ y pendiente $\lambda$ que el centro cumple
$$
       |U_m(\lambda)|/\sqrt\ell+\sqrt\ell\, |V_m(\lambda)|
                              \le C\ell^{-1/200},                \tag{7}
$$
usando los coeficientes de [43, (1)]. Esto se deduce de [43, (12)] con $i=m_0$, en caso de tenerlo, pues los coeficientes son cero en la base y $m_0^{-1/3}\le\ell^{-1/150}$. En toda ventana física de tamaño polinómico, para cualquier duración $V\ge0$, salvo fallo arbitrario,
$$
 \frac{K_m^{\rm raw}(u,u+V)-\mathcal Z_{m,\lambda}(V)}{s_m}
   \le C\log^C\ell+C\ell^{-1/200}m^{2/3}
              -c m^{2/3}(\sqrt{V/(m\lambda)}-1)^2 .             \tag{8}
$$
En efecto para $m\le m_b$ sirve (6a) con $\theta=\lambda$. Para $m>m_b$ dividimos en $\lceil m/m_b\rceil$ partes equilibradas, de alturas $m_b/3\le d_i\le m_b$. En los cortes de una trayectoria cualquiera usamos (6a) con la misma $\theta$ en cada parte. La suma de las tangentes da la tangente del total, y la convexidad de $x\mapsto(\sqrt x-1)^2$ da al menos la pérdida global por Jensen con pesos $d_i/m$. El error total antes de normalizar es
$$
      K_{\log}\sqrt\ell\sum_i d_i^{1/3}
      \le C K_{\log}\sqrt\ell\,m m_b^{-2/3}
                               =o(\sqrt\ell\,m\ell^{-1/200}).
$$
En los dos casos se sustituye la tangente por el centro de (7) con costo normalizado $\le C\ell^{-1/200}m^{2/3}(1+|V/(m\lambda)-1|)$. Se absorbe una fracción del cuadrado usando $|x-1|\le(\sqrt x-1)^2+2|\sqrt x-1|$. Para extremos del núcleo con piso en la ventana de (3) se tiene la misma cota por viabilidad.

Para $V=m\lambda$ la estimación inferior es
$$
 \frac{K_m^{\rm raw}(u,u+m\lambda)-\mathcal Z_{m,\lambda}(m\lambda)}{s_m}
                 \ge -C\log^C\ell-C\ell^{-1/200}m^{2/3} .        \tag{9}
$$
Basta (6b) si $m\le m_b$. Para $m>m_b$ se concatenan las mismas partes en los cortes deterministas proporcionales a sus alturas, con sus visitas completas. Las formas se suman exactamente y el error se estima igual que para (8). Se aplica (7) para cambiar el centro. La misma estimación inferior con respecto a $V+2\sqrt{mV}$, con error $\le C\ell^{-1/200}m\sqrt\ell+C s_m\log^C\ell$, vale siempre que $V/m\asymp\ell$ sin requerir (7). En (8)–(9) el exponente $1/200$ es mayor que el doble del exponente $1/1000$ de margen de pendientes. Así la curvatura en (8) vence al error grueso ya a distancias de un múltiplo fijo de ese margen y para $m\ge m_0$.

---

<a id="capitulo-45"></a>

## [45] Momentos para la ley con visitas a partir de las comparaciones a alturas menores

En el régimen de [44] se obtiene la primera cota de una sola ley de [39, §2]. Se usan ventanas de ancho proporcional a la raíz de la desviación buscada para no perder una potencia por la elección del corte. La inducción para las colas muy bajas se hace primero en un punto. Se pasa a la uniformidad con una construcción de caminos desde las dos puntas.

### 1. Hipótesis y orden de aplicación

Fijemos $m_b<m\le\ell^\nu$. Para cada $m_0\le j<m$ y $\lambda\in J_j$ supongamos la prueba básica (B) de [39] con $e_j$ en [44, (1)] hasta $R_c$ y las comparaciones de centros [43, (11)–(12)] para esas alturas, uniformemente sobre sus intervalos comunes de pendientes. Se usan los centros de [44] en la base. En particular se tiene [43, (2)] en esas alturas. Las constantes en la comparación de centros se fijan antes de hacer crecer $\ell$.

Para la altura nueva $m$ admitimos tanto los centros $A_m,B_m$ que satisfagan (11)–(12) de [43] con las alturas previas como el **centro provisional**
$$
                 A_{\lfloor m/2\rfloor},\quad
                 B_{\lfloor m/2\rfloor}.                         \tag{1}
$$
Para las estimaciones locales basta incluso un centro cuya diferencia con (1) en la norma de (11) sea $o(1)$ uniformemente y que cumpla [44, (7)]. Para (2) a diámetro creciente exigimos en esa variante que la diferencia en la norma de (11) sea $O(R_e^{-1})$ con producto por $R_e$ a lo sumo uno para $\ell$ grande. En las estimaciones locales se permiten en esta altura las pendientes a distancia $\le c_*\ell^{1-1/1000}$ de $J_m$ con $c_*=1/100$, empleando (1) en las pendientes adicionales. La inclusión en los dominios anteriores se usará para sumandos de altura $\le 3m/5$. La notación $Q_{m,\lambda}$ de [44] se ajusta al centro así elegido.

**Proposición.** Para cualquier $q\ge1$ fijo hay una constante $C_{q,\rho_0}$ tal que para un intervalo $I$ de longitud $R$, $1\le R\le R_e$, y $\lambda\in J_m$,
$$
      \big\|\ \sup_{x,y\in I}|Q_{m,\lambda}(x,y)+(x-y)^2|\
              \big\|_{L^q}\le C_{q,\rho_0} R^{\rho_0}
                       \qquad(\rho_0>0).                         \tag{2}
$$
Se puede tomar el mismo $C_{q,\rho_0}$ para cualquier altura hasta $m$, incluida la base. No depende de las constantes fijas en las hipótesis de centros, aunque el umbral de $\ell$ puede depender de ellas. En particular se obtiene (4) de [39] para el exponente de fallo que se elija. La prueba sólo usa (B) en ventanas de tamaño fijo para cada cota de momentos que se busque, además de las comparaciones puntuales de [43]. No se usa (B) en la altura nueva.

### 2. Las dos probabilidades que se amplifican

Fijemos $\gamma=10^{-6}$. Para $d\le m$ en el rango, $\lambda$ permitida y $u\ge1$, consideremos
$$
 \begin{split}
      p^+_{d,\lambda}(u)&=\Pr\{\sup_{|x|,|y|\le\gamma\sqrt u}
                                           Q_{d,\lambda}(x,y)>u\},\\
      p^-_{d,\lambda}(u)&=\Pr\{Q_{d,\lambda}(0,0)<-u\}.
 \end{split}                                                     \tag{3}
$$
En la primera se omiten puntos de duración negativa. Por invariancia simultánea en los dos argumentos valen las mismas probabilidades trasladando el centro de la caja. Probaremos para todo $P$ suficientemente grande, con $u_0=u_0(P)$ fijo suficientemente grande,
$$
       p^+_{d,\lambda}(u)+p^-_{d,\lambda}(u)\le u^{-P}
                 \qquad(u\ge u_0,\ d\le m).                     \tag{4}
$$
Se incluye para $d=m$ el intervalo ampliado anterior. Las alturas $d<m$ usan sólo $J_d$.
**Extremo grande de $u$.** Pongamos $r_0=\ell^{-1/1000}$. Para $u\ge r_0^2 d^{2/3}$ y $u\le \ell^{L_0}$, con $L_0$ un grado fijo grande, (4) con constante arbitrariamente pequeña se sigue de [44, (8)–(9)]. En efecto $d\ge m_0$ y $r_0^2d^{2/3}$ domina cualquier polilogaritmo y el error $\ell^{-1/200}d^{2/3}$. La ventana hasta ese tope tiene tamaño polinómico en $\ell$. La versión con piso para el signo alto no agrega una contribución, porque $\mathcal Z_{d,\lambda}(V)>0$ para $V\ge0$ por [44, (7)]. Para el signo bajo el piso sólo sube el valor.

Para $u>\ell^{L_0}$ el signo bajo es vacío con $L_0$ grande según $\nu$, por el piso. Para el signo alto, el número de marcas en el intervalo físico que abarca todos los extremos de (3) en las $d$ filas tiene ley de Poisson de media $\le C \ell(d^2+d^{5/3}\sqrt u)$. Esta media es $\le u/4$ fijando $L_0$ suficientemente grande. Se requiere al menos $u s_d\ge u$ marcas por la positividad del centro crudo. Por Chernoff se obtiene (4) con margen.

**Extremo acotado de $u$ en alturas anteriores.** Para $u\in[u_0/20,u_0]$ y $d<m$, (B) en (3), a umbrales de distancia uno hacia el interior de la cola, transfiere ambas cotas desde la franja browniana con error $\le C_{u_0}e_d$ por [29, (4)] y su aplicación a la cola baja. En efecto la prueba superior usa perfiles constantes en la caja de (3), y la inferior sólo un punto. Para el bajo se puede usar que las diferencias de esperanzas de la parte negativa cuestan a lo sumo el doble de (B). En ese intervalo los diámetros son fijos mientras crece $\ell$. En la referencia la probabilidad es $\le u^{-P}/4$ haciendo $u_0$ grande, por [44, §4] con momentos de orden arbitrario y, por ejemplo, $\rho_0=1/4$. Así vale (4) en la zona acotada anterior con holgura. No se pide esta transferencia para $d=m$.

**Base a todo nivel.** Para $d\le m_b$ y $u_0\le u\le r_0^2 d^{2/3}$ queda la posibilidad de diámetros mayores que $R_e$. El acoplamiento de [44, §3] con norma de error $\le\ell^{-1/8}$ sigue valiendo hasta ese tope, pues sólo se usó la longitud física $\le C\ell^{21/20}$ y duraciones comparables en la ventana abarcada. La referencia browniana se estima cubriendo la caja de (3) por $C(1+u)$ cajas unitarias y cambiando en cada una a la pendiente de su par central como en [44, §4]. Aunque la aproximación por la parábola ya no tenga error menor que uno, la forma $V+2\sqrt{dV}$ sigue por debajo de la tangente de la carta original. Al restar la forma en lugar de la tangente, los momentos locales del error son uniformes por ese argumento de [44] en la carta nueva. Una unión con potencia suficientemente grande da (4), aumentando $u_0$ y $\ell$ si hace falta. Para la cola baja basta el punto.

### 3. Amplificación en una división por mitades

Sea $d>m_b$ y $u_0\le u\le r_0^2 d^{2/3}$. Partimos en dos franjas independientes $d_1,d_2$ con diferencia a lo sumo uno. Trabajemos en las unidades de $d$ a pendiente $\lambda$ y escribamos $z$ para la posición del corte tras restar $d_1\lambda$ y dividir por $w_d$. Las dos duraciones de los tramos de una trayectoria son
$$
               V_1=d_1\lambda+w_d(z-x),\qquad
               V_2=d_2\lambda+w_d(y-z).
$$
Para la zona estudiada la duración total está entre $0.9d\lambda$ y $1.1d\lambda$. Todos los errores de probabilidad arbitraria en potencias de $\ell^{-1}$ de este paso pueden uniformarse en las ventanas físicas mediante [44]. El error al usar $\mathcal Z_{d_i,\lambda}$ en las piezas en lugar del centro común del padre, por pieza y en unidades de $s_d$, es
$$
                      o(1)(1+|z|+|x|+|y|),                     \tag{5}
$$
por [43, (11)–(12)] o la variante de §1. Los cocientes de alturas están acotados. Incluso para la extensión de $J_m$ se pueden usar esos centros en las alturas menores.

Si $|z|>10^{-3}r_0 d^{1/3}$, por [44, (8)] en las dos piezas, la suma centrada por la altura total no puede superar $u$ salvo excepción arbitraria. En efecto $|x|,|y|\le\gamma r_0 d^{1/3}$ y en todo el rango factible $V_i/(d_i\lambda)\le3$, de modo que la penalización es al menos $c z^2$ en módulo. Los errores de [44, (8)] son $o(r_0^2d^{2/3})$ por la elección de los exponentes y (5) es absorbible. En esta exclusión se usa el modelo crudo y la aditividad de peso en el corte. En la zona restante las duraciones son comparables y vale la viabilidad simultánea de [44, §2] para las dos piezas, por lo que el piso no interviene.

Para la cola alta dividimos el rango restante de $z$ en una parte $|z|\le\sqrt u$ con parámetro $v=u$, y anillos
$$
       a\le|z|\le 2a,\quad a=2^k\sqrt u,\quad
                      v=u+a^2/10,\quad k\ge0 .
$$
Se intersectan con el rango permitido. En cada parte cubrimos el espacio de $x,z,y$ con cajas de lado $\eta_1\sqrt v$ donde $\eta_1$ es una constante absoluta suficientemente pequeña. El número de cajas por parte es una **constante absoluta**, pues todos los lados tienen longitud $\le C\sqrt v$. Para cada caja escogemos como centro una terna determinista de la parte en ella, con duraciones $V_i^*$ y cartas auxiliares $\mu_i=V_i^*/d_i$. Se tiene $|\mu_i-\lambda|\le (1/20)\ell r_0$ para $\ell$ grande por los topes anteriores. En particular $\mu_i\in J_{d_i}$ dentro del margen de [44, §1]. Los argumentos reescalados de la franja $i$ para la caja, trasladados por las puntas centrales de esa franja, tienen módulo $\le C\eta_1\sqrt v$. Se elige $\eta_1$ tan pequeño que sea $\le\gamma\sqrt{v/20}$.

Sean $Z_i$ los supremos de la parte positiva del núcleo $Q_{d_i,\mu_i}$ en los respectivos cuadrados de radio $\gamma\sqrt{v/20}$ de esas coordenadas. Son independientes **para la caja determinista**. Se tiene la cota superior para cada pieza en la caja
$$
 \frac{K_{d_i}^f-\mathcal Z_{d_i,\lambda}(V_i)}{s_d}
     \ \le\ 0.80 Z_i-\tfrac12 \Delta_i^2
          +C\eta_1^2 v+o(1)v,\qquad
                   (\Delta_1,\Delta_2)=(z-x,y-z).               \tag{6}
$$
En efecto $s_{d_i}(\mu_i)/s_d(\lambda)\to2^{-1/3}<0.80$ uniformemente. El efecto de los centros de referencia se calcula interponiendo la forma $V_i+2\sqrt{d_i V_i}$. Al restar la tangente de $\lambda$ la pérdida en la forma es
$$
       \frac{4(d/d_i)}{(1+\sqrt{V_i/(d_i\lambda)})^2}\,\Delta_i^2
$$
en unidades del padre. Al restar la de $\mu_i$ la pérdida es $\le C\eta_1^2v$ por la anchura de la caja. Para el cambio en las correcciones de centros se aplica [43, (3)] entre $\lambda$ y $\mu_i$ en altura $d_i$, también al término de pendiente multiplicado por $V_i-V_i^*$. El costo es $\le C e_{d_i}(1+\sqrt v)^2=o(1)v$. Éste es un uso de comparaciones de medias de alturas estrictamente menores.

Por (5)–(6) y la elección de $\eta_1$, si se supera $u$ en el padre, en alguna caja debe cumplirse
$$
                          Z_1+Z_2>1.20 v.                       \tag{7}
$$
En efecto en la parte central los errores agregados son $\le v/100$ y en un anillo $\tfrac12(\Delta_1^2+\Delta_2^2)\ge(1-\gamma)^2 a^2$. La misma necesidad para la **cola baja puntual** se obtiene con $v=u$, $x=y=z=0$, reemplazando los $Z_i$ por las partes negativas de los dos valores puntuales de $Q_{d_i,\lambda}$. Se concatena por ese único corte y se usa (5). Esta última prueba no requiere unionar en anillos.

En (7) o bien algún término es $>1.10v$ o bien ambos son $>v/20$. Para cualquiera de las dos colas, la hipótesis a altura menor y la independencia dan costo por ensayo
$$
                          2(1.10v)^{-P}+(v/20)^{-2P}.            \tag{8}
$$
Los umbrales pertenecen al rango de (4) o a la zona acotada de §2, y los cuadrados de $Z_i$ están contenidos en los de (3) para los dos umbrales. Sumamos los ensayos de ambas colas. La suma de los $(u/v)^P$ sobre los anillos es acotada por una constante absoluta para $P\ge2$. Se elige $P$ tan grande que la contribución total del primer término de (8), incluido el número de cajas por anillo y los ensayos centrales, sea $\le u^{-P}/4$. Después se elige $u_0$ para que el segundo término cueste también $\le u^{-P}/4$. El resto de la cota paga las excepciones de potencia arbitraria, ya que $u$ es a lo sumo polinómico en $\ell$. Se cierra (4).

Usar para los $Z_i$ únicamente cuadrados de lado uno a todos los niveles de la desviación daría una pérdida creciente en $u$ en el término de una sola pieza grande. La anchura $\gamma\sqrt u$ en (3) es la que permite absorber toda la suma con $1.10^{-P}$.

### 4. Extremos variables para la cola baja

Primero acotamos todos los momentos de $\sup_{|x|,|y|\le C_0}|Q_{d,\lambda}(x,y)|$ para $C_0$ fijo, incluidas las pendientes adicionales de §1 cuando $d=m$. La parte superior se obtiene de (4) para $u\ge (C_0/\gamma)^2$ y la base de [44]. Para la inferior, a altura $d>m_b$ construimos una familia de cortes para **cada** pareja de puntas.

Sea $n_j=\lfloor d/2^{j+2}\rfloor$ hasta el último $j=J$ con $n_j\ge m_0$. En el corte tras $n_j$ filas usemos en las unidades del padre el desplazamiento $x_j$ obtenido redondeando $x$ hacia abajo al múltiplo de $2^{-2j/3}$ más próximo por ese lado. Queda sobrentendida la duración $\lambda n_j$ hasta el corte al formar su tiempo físico. En el corte a $n_j$ filas del final usamos el redondeo análogo $y_j$ de $y$, tomando como origen físico en él $(d-n_j)\lambda$. Hay un bloque intermedio de $d-2n_0$ filas, un bloque de $n_J$ filas en cada extremo, y bloques de alturas $n_j-n_{j+1}$ a ambos lados para $j<J$. Estos últimos son $\ge m_0$ y $\asymp d2^{-j}$. Los dos extremos son de altura entre $m_0$ y $2m_0+1$ y están en la base. Todos los argumentos de duración son comparables con la altura del bloque por $\ell$ para $\ell$ grande, pues los incrementos de los desplazamientos entre cortes consecutivos son $\le C_{C_0}2^{-2j/3}$, del orden de la anchura de ese bloque en unidades del padre. Por [44, §2] hay viabilidad simultánea salvo fallo arbitrario.

En cada bloque de altura $l$ se usan directamente las unidades de $l$ y la carta de $\lambda$ al leer el peso. El desplazamiento relativo entre sus puntas está acotado por una constante según $C_0$. En cada pareja **fija** de estas puntas hay momentos uniformes de la parte negativa del peso centrado en $\mathcal Z_{l,\lambda}$, al dividir por $s_l$. En efecto se pasa a la carta $\mu$ de la duración propia por [43, (4)] y se usa (4) de la presente nota en cero. Se tiene $\mu\in J_l$ pues $l\le 3d/5$ y $l^{-1/3}=o(r_0)$, incluso si se parte de la extensión en §1. Todos los $l$ son estrictamente menores que $d$. En los dos extremos con la punta original aún variable quedan intervalos de longitud acotada en unidades del bloque alrededor de cada redondeo. Aquí se usa (5) de [44] y su §4 para los momentos de la norma en tales ventanas de tamaño fijo.

Hay a lo sumo $C_{C_0}2^{4j/3}$ elecciones de parejas de redondeos en cada nivel, incluidos los intervalos extremos, y un número acotado en el centro. Se puede pagar el máximo de los costos negativos en norma $L^q$ por $C_q 2^{4j/(3q)}$. En el paso a los centros del padre se pierde además a lo sumo una constante en unidades de cada bloque, por [43, (12)] y §1. Para la variante $o(1)$ en el centro nuevo se observa que el costo de esa diferencia en el bloque es $o(1)$ multiplicado por $O((l/d)^{2/3}+(l/d)^{1/3})$, y la comparación con el centro provisional se hace por alturas menores en una pendiente común. Los momentos del costo agregado en unidades del padre son por tanto acotados por
$$
                      C_q\left(1+\sum_{j\ge0}
                            2^{-j/3+4j/(3q)}\right)<\infty
                              \quad(q>4)
$$
por Minkowski. Se usa la concatenación de (2) de [44] para una cota inferior y se pagan las excepciones de inviabilidad mediante el piso y cotas polinómicas deterministas para la parte negativa en el compacto. Se obtiene la afirmación para todo $q$ fijo por aumento del orden del momento.

### 5. Traslación de la carta de trabajo

Para $d=m$ y $\lambda\in J_m$ cubrimos el cuadrado de (2) por $O((1+R)^2)$ cuadrados unitarios. En cada uno cambiamos a la duración central $\mu$ como en [44, §4]. La carta está en el intervalo ampliado de §1 ya que $R_e m_0^{-1/3}=o(r_0)$. Para esa carta usamos **siempre** el centro provisional (1), aunque $\mu\in J_m$. Los cálculos de §§2–4 valen para cualquiera de las opciones de §1, independientemente de las demás, pues no necesitan estimaciones en el nuevo centro a otra pendiente de la misma altura.

Para comparar los centros se reemplaza primero en la carta original el centro real por (1). Por [43, (12)] con $i=\lfloor m/2\rfloor$ y $j=m$ (o dos usos de (11) pasando por $\lceil m/2\rceil$ si $m$ es impar) cuesta $\le C e_m(1+R)$ en las unidades de altura propias, luego $\le1$ para $\ell$ grande. Si sólo se asumiera cercanía $o(1)$ sin tasa a (1), este paso cuesta $o(1)(1+R)$. En ese caso la afirmación (2) en ventanas crecientes se usa únicamente para (1) o se exige además que el costo sea acotado hasta $R_e$. En las dos cartas provisionales la comparación de correcciones se hace por [43, (3)] en **altura anterior** $\lfloor m/2\rfloor$ a las dos pendientes. Usar $m$ en lugar de $\lfloor m/2\rfloor$ en los términos de (3) sólo multiplica por constantes. El costo de corregir la altura y la pendiente respecto de la referencia es $\le C e_m(1+R)^2$. El error de Taylor de la referencia para el paso a la parábola cuesta $\le C R^3 m^{-1/3}$ como en [44, §4]. Todos son acotados por una constante para $\ell$ grande. En consecuencia las normas en cada cuadrado unitario tienen momentos de todo orden uniformes. Al tomar el máximo y aumentar el orden del momento como en [44, §4] resulta (2). Para alturas $d<m$ se repite con $d$ como altura superior, y para la base se aplica directamente [44].

En [46] se aprovechan estas cotas sobre pesos para controlar la máxima desviación de una trayectoria, con el alcance en probabilidad de [39, §2].

---

<a id="capitulo-46"></a>

## [46] Tubos de trayectorias y cortes próximos a un extremo

Complemento geométrico de [45]. Deducimos el acoplamiento de [39, §2] para la ley con visitas y una versión de la localización en tramos cortos. Se usan las mismas hipótesis a alturas menores que en [45, §1]. Las estimaciones para la franja actual se obtienen sin usar sus distancias. Las medidas del ambiente se entienden siempre antes de seleccionar las trayectorias.

### 1. Enunciado

Usamos los parámetros, coordenadas físicas y centros de [44]. Para una franja de $m_0\le d\le m$ filas consideremos un par determinista de extremos $a,b$ con $\mu=(b-a)/d$ a distancia $\le\ell r_0/100$ de $J_d$, donde $r_0=\ell^{-1/1000}$. En particular para $\lambda\in J_d$ están cubiertas las puntas de [44, (3)] con $|x-y|\le R_e$ porque $R_e d^{-1/3}=o(r_0)$. En la referencia se admite el mismo rango. Sean
$$
        b_j=a+\mu j,\qquad 0\le j\le d,\qquad
                        w=2\mu d^{2/3}.
$$
Una trayectoria se especifica por los cortes físicos $t_j$ al terminar las primeras $j$ filas, incluidos $t_0=a,t_d=b$. Sean $d_*=\lceil\ell^{1/200}\rceil$ y $d_{**}=\lceil\ell^{1/100}\rceil$.

**Proposición.** Para todo $\zeta>0$ pequeño fijo existe una variable $Z$ con momentos uniformes de cada orden fijo, tal que simultáneamente para todas las trayectorias óptimas y todos $i,j$,
$$
        |(t_i-b_i)-(t_j-b_j)|
             \le Z w\left(\frac{|i-j|+d_{**}}{d}\right)^{2/3-\zeta}.
                                                                    \tag{1}
$$
Se usa el núcleo crudo con visitas en el evento de viabilidad y se declara excepcional la inviabilidad, de probabilidad menor que toda potencia fijada de $\ell^{-1}$. La misma afirmación vale en la referencia. En particular hay cola menor que toda potencia fija en el radio de un tubo de contención de una trayectoria óptima, en unidades $w$.

Para los usos en los que sólo se necesitan momentos de un orden fijado, las constantes son uniformes para $\ell$ suficientemente grande según el orden, los parámetros de [44] y las hipótesis de [45]. En (1) y las deducciones se puede aumentar la potencia de cola solicitada en [45]. Las constantes de momentos no dependen del tope fijo de la comparación previa de centros una vez elegido $\ell$ suficientemente grande.

### 2. Orden de los cortes

En el modelo con visitas el peso de una secuencia de cortes no decrecientes es la suma de las cuentas sobre $[t_{j-1},t_j]$ en cada fila, con cada cuenta positiva. Para dos secuencias viables, sus mínimo y máximo coordenados son viables. En cada fila la menor punta derecha tiene una marca desde la correspondiente punta izquierda y el mínimo de las puntas izquierdas sólo prolonga el intervalo. Para la mayor de las izquierdas ocurre lo análogo prolongando a la derecha. La suma de los dos pesos se conserva exactamente, porque la cuenta de un intervalo cerrado es una diferencia de dos funciones de las puntas tomadas en sus lados respectivos. No hay repeticiones entre filas por ausencia de coincidencias.

La viabilidad para puntas fijas es cerrada por la descripción mediante marcas de [44, §2] y los pesos son semicontinuos superiores. En caso viable hay trayectorias óptimas con valores simultáneamente máximos y mínimos de todos los cortes. En efecto cada coordenada alcanza su extremo en el conjunto compacto de óptimos, y se puede tomar el máximo o mínimo coordenado de los finitos testigos. Estas dos trayectorias son no decrecientes en ambas puntas cuando los dos problemas son viables. Tomando por ejemplo óptimas máximas para dos parejas de puntas ordenadas, al tomar el mínimo y el máximo los dos valores vuelven a ser óptimos, por la conservación de la suma y por tener los mismos problemas de frontera. De ello se sigue el orden de las máximas. Funciona igualmente para las mínimas, y para la referencia continua sin la condición de visitas. Además la restricción de una óptima a un subintervalo de filas es óptima con sus dos cortes, y la de una extrema es extrema en el mismo sentido, por sustitución y [44, (2)]. Las coordenadas extremas y el peso en los ensayos deterministas son medibles por maximización compacta, o directamente a partir de las listas de marcas.

### 3. Una bisección en puntas deterministas

En todo intervalo de $l\ge d_*$ filas con $l\le d$, fijemos dos puntas deterministas cuya pendiente $\lambda$ esté a distancia $\le\ell r_0/20$ de $J_l$ si $l\ge m_0$, y en $[\ell/3,3\ell]$ si $l<m_0$. Sea $z$ el desvío del corte tras $\lfloor l/2\rfloor$ filas respecto de la interpolación lineal, en unidades $w_l=2\lambda l^{2/3}$. Para todo $q$ fijo se tiene
$$
            \Pr\{\text{algún óptimo tiene }|z|>r\}
                                      \le C_q r^{-q},\quad r\ge1. \tag{2}
$$
La probabilidad de inviabilidad es de potencia arbitraria y se puede incluir hasta el máximo desvío posible $C l^{1/3}$. En la referencia (2) se sigue de [DOV, Lema 9.3] por escalamiento y la ley de la línea superior desde cada punta [38, §3].

Para $l>m_b$ usamos en la franja real las dos piezas de alturas $l_1,l_2$. Para no requerir una carta del padre ni siquiera en la pendiente indicada tomemos el **mismo** centro en ambas piezas, el de $l_1=\lfloor l/2\rfloor$ a pendiente $\lambda$. La inclinación común no cambia los óptimos al variar el corte. En la segunda pieza, el cambio respecto de su centro propio cuesta $\le C e_{l_2}(1+|z|)$ en unidades $s_l$ por [43, (12)]. El valor normalizado de la suma en el corte recto tiene parte negativa con momentos de todo orden por [45, (2)], exceptuando la inviabilidad. Para $|z|\ge 10^{-3} r_0 l^{1/3}$, la suma de los pesos menos los centros, dividida por $s_l$, es $\le-c z^2$ salvo fallo arbitrario. En efecto se aplican [44, (7)–(8)] a las piezas y los cocientes de duración por fila respecto de $\lambda$ no superan tres.

Queda $|z|\le 10^{-3} r_0 l^{1/3}$. Cubrimos por intervalos unitarios deterministas con punto de referencia $z_0$ en el rango. En cada pieza se toma la carta $\mu_i$ de la duración correspondiente a $z_0$. Tanto ésta como $\lambda$ pertenecen a $J_{l_i}$ pues el margen a altura menor es al menos $(\log(3/2)-1/20)\ell r_0$ y el cambio de pendiente es $\le \ell r_0/20$ para $\ell$ grande. La comparación de tangentes de [45, (6)] se aplica a ventanas unitarias, con error $C+C e_l(1+|z|)^2$ entre las dos cartas después de extraer la pérdida cuadrática. En detalle, interponer la forma $V+2\sqrt{l_i V}$ produce para la tangente de $\lambda$ una pérdida $\ge c z^2$, para la tangente de $\mu_i$ una pérdida acotada, y el cambio de correctores está acotado por [43, (3)]. En la carta de $\mu_i$ el peso restante varía en un compacto fijo y su norma tiene momentos uniformes por [45, (2)]. En conclusión, en cada intervalo unitario la suma centrada es $\le -c z^2+C+Y_{z_0}$ con $\|Y_{z_0}\|_{L^p}\le C_p$ para todo orden fijo, además de los fallos arbitrarios. Usamos el piso para una cota superior si fuera necesario. Para deducir (2) se coteja con el valor en cero, se separa el evento de que éste sea $<-c r^2/2$ y se suma el resto en los intervalos unitarios usando momentos de orden suficientemente alto. Las puntas de todos los ensayos de momentos se fijaron de antemano.

Cuando $d_*\le l\le m_b$ se toma la tangente de referencia en ambas piezas. Para $|z|\le c_1 l^{1/3}$ con $c_1$ suficientemente pequeño absoluto, las dos duraciones son comparables con las nominales. En la misma cubierta por intervalos unitarios se cambia a la pendiente central respectiva $\mu_i\asymp\ell$. Para cualquier pareja de alturas de las mitades, incluso bajo $m_0$, [44, (4), (4a)] da la comparación con la referencia con error $o(s_l)$ para las dos piezas en cada ventana con fallo arbitrario. En efecto las dos alturas son $\ge d_*/3$, toda la longitud física es $\le C\ell^{21/20}$ y $l^{2/3}\ell^{31/100-1/2}+l^{5/3}\ell^{-1/2}\log\ell=o(1)$. La comparación se usa sólo para transferir las probabilidades en cada ventana determinista. En el browniano los momentos en compactos son uniformes por [44, §4] que sólo usa que el número de filas tiende a infinito. Se utiliza la resta exacta de tangentes, sin correctores, con la misma cota $-c z^2+C+Y_{z_0}$ en cada intervalo. Para la minoración en el corte central basta el mismo argumento en cero. Para $|z|>c_1 l^{1/3}$ se aplica [44, (6a)] a los dos trozos con $\theta=\lambda$. La pérdida normalizada es $\ge c l^{2/3}$ en módulo porque los cocientes de duración por fila respecto de $\lambda$ son acotados y uno al menos se aparta de uno por una constante. El error de potencia logarítmica se absorbe por $l\ge d_*$. Se suman los intervalos como antes y se obtiene (2).

### 4. Todos los cortes por bisección

Tomemos $0<\beta<\min(\zeta,10^{-5}/\nu)$ y $1\le r\le\ell^{1/10000}$. Partimos las filas de $d$ en mitades redondeadas hasta detener cada nodo al quedar con menos de $d_*$ filas. Cada nodo interno en el nivel $k$ tiene longitud $l$ comparable con $2^{-k}d$. Ensayamos en sus dos puntas la malla de paso $\mu l^{2/3}$ dentro de distancia $C_0 r w+2\mu l^{2/3}$ de las dos posiciones de la recta original, respectivamente. Para todas las parejas de puntos de malla con pendiente a distancia $\le\ell r_0/20$ de $J_l$ cuando $l\ge m_0$, o entre $\ell/3$ y $3\ell$ cuando $l<m_0$, exigimos viabilidad y desvío en la mitad a lo sumo
$$
                         C r\, 2^{\beta k}\mu l^{2/3}.           \tag{3}
$$
La constante local $C$ se toma absoluta. El parámetro $C_0$ se elige grande después, como en [44, §4]. Hay $\le C'(1+r)2^{2k/3}$ puntos por malla y $\le2^k$ nodos. Por (2), para todo $q$ el fallo total cuesta $\le C_q r^{-q}$, pues en el nivel $k$ basta sumar
$$
               C_{p,C_0} r^{2-p} 2^{(1+4/3-p\beta)k}
$$
con $p$ suficientemente grande. La viabilidad simultánea tiene fallo de potencia arbitraria en $\ell^{-1}$.

En el acierto, para cualquier trayectoria óptima, el desvío en la mitad de cada nodo respecto de la recta entre sus puntas verdaderas queda acotado por (3) con una constante absoluta ampliada. La prueba se hace desde la raíz. Los desvíos de los ancestros suman a lo sumo $C' r w\sum_{j\ge0}2^{-(2/3-\beta)j}$, de modo que $C_0$ se puede fijar antes de la unión para cubrir todas las puntas y sus redondeos. El efecto sobre la pendiente del nodo de longitud $l$ es
$$
                 \le C'\mu r 2^{\beta k}l^{-1/3}=o(\ell r_0)
$$
al sumar la progresión de desvíos por fila. Se usaron $l\ge d_*$, $2^k\le C\ell^\nu$ y la elección de los exponentes. Redondear ambas puntas en el mismo sentido cambia la pendiente en $\le C\mu l^{-1/3}$, también $o(\ell r_0)$. Como $J_d\subset J_l$ cuando $l\ge m_0$, las dos parejas redondeadas son de las ensayadas. La menor de las trayectorias óptimas en la pareja inferior y la mayor en la pareja superior encierran todos los posibles cortes por §2. El costo del redondeo se absorbe en (3). Esto da el paso inductivo y no requiere que la trayectoria elegida sea extrema.

La interpolación lineal en los nodos terminales, en la variable de fila dividida por $d$, tiene tras descontar la recta original e ir a unidades $w$ un módulo $\le C r s^{2/3-\beta}$ en distancia $s$. En efecto la corrección de nivel $k$ es lineal por partes con norma $\le C r\, 2^{-k(2/3-\beta)}$ y pendiente acotada por $C r\,2^{k(1/3+\beta)}$. Sumando las cotas por pendiente hasta $2^k\le s^{-1}$ y las de norma después resulta el módulo. Dentro de un nodo terminal basta la monotonía de los tiempos de corte y la cota de la pendiente de su interpolación física por $C\mu$. Este último hecho se sigue del cálculo inductivo incluyendo el último desvío. Se paga $\le C d_*/d^{2/3}\le C(d_{**}/d)^{2/3-\beta}$ en unidades $w$. Esto explica el término adicional de (1) a distancias pequeñas.

Se tiene por tanto (1) con $Z\le C r$ salvo fallo de orden $C_q r^{-q}$ para todo $q$ en el rango fijado. Fuera de él basta tomar la potencia de fallo en $r=\ell^{1/10000}$ suficientemente grande, pues el lado izquierdo dividido por el factor determinista de (1) está acotado por un polinomio en $\ell$ por monotonía y el tope de alturas. Esto justifica los momentos de $Z$, por ejemplo tomando para él el menor valor que funciona en todos los cortes óptimos y cero en inviabilidad.

### 5. Uniformidad y copias independientes

Volvamos a una pendiente fija $\lambda\in J_d$ y a una ventana de argumentos $I$ de longitud $\le R$ con $1\le R\le R_e$. En las unidades $w_d(\lambda)$ pongamos
$$
           z_j=(t_j-j\lambda)/w_d(\lambda),\qquad
                     l_j(x,y)=(1-j/d)x+(j/d)y
$$
con $z_0=x,z_d=y$, descontando el origen común. Para todo $\chi>0$ pequeño se tiene simultáneamente en $x,y\in I$ y en todos los óptimos
$$
  |(z_j-l_j)-(z_i-l_i)|
       \le Z' R^\chi \left(\frac{|i-j|+d_{**}}d\right)^{2/3-\chi}
                                                                    \tag{4}
$$
con $Z'$ de momentos uniformemente acotados. Se puede pagar aparte el fallo arbitrario de viabilidad simultánea. En efecto ensayemos valores diádicos $s$ para acotar por arriba el argumento de la potencia en (4), hasta $s\asymp d_{**}/d$, incluyendo $s=2$. A cada nivel se redondean ambos extremos hacia arriba y hacia abajo en una malla de paso $s^{2/3}$, ampliando la ventana por ese paso. Para los $\le C R^2 s^{-4/3}$ pares se usa (1) con $\zeta<\chi/2$ y con $Z$ acotado por $Z' R^\chi s^{-\chi/2}$. Tal $Z'$ tiene los momentos pedidos por suma de potencias suficientemente altas sobre las mallas y los niveles. Las nuevas pendientes están en el intervalo de §1. El orden de §2 encierra los cortes de cada trayectoria entre los de las dos extremas de las parejas de malla. Para comparar incrementos en dos filas distintas no basta invocar sólo este encierro si las dos extremas pueden estar lejos en una de las filas. De forma inmediata el argumento da (4) cuando $i=0$ o $j=d$, pues en esa punta el error de posición está acotado por el paso de malla.

Para justificar la versión con dos filas interiores se procede como sigue. En vez de deducirla por resta entre extremas distintas, se aplica directamente el ensayo de §4 a la familia de extremos. En cada nodo se amplían las mallas para cubrir todas las interpolaciones posibles, agregando $C R w_d(\lambda)$ a los dos radios. El número de pares se multiplica a lo sumo por $C(1+R)^2$. Se toman en (3) y en el radio original $r R^{\chi'}$ en lugar de $r$, con $0<\chi'<\min(\chi,1/10)$, y se permite $1\le r\le\ell^{1/20000}$. El producto no supera $\ell^{1/10000}$ para $\ell$ grande. La suma de fallos usa $p$ suficientemente grande para pagar $R^2$ por $R^{-p\chi'}$. Se ensayan sólo los pares de pendientes admisibles como en §4, y las mallas tienen paso $\lambda l^{2/3}$ para todo el nodo, independiente de los extremos. El resto de la prueba funciona simultáneamente. Así (4) se tiene realmente para todos los pares de filas. Esta segunda prueba da también directamente el caso de una punta.

Para dos rectángulos de [39, §2] la constante en (4) no es necesaria. Tomemos en cada rectángulo las dos parejas diagonales de esquinas y sus trayectorias extremas exteriores. Basta aplicar (1) a esas cuatro parejas deterministas. Por §2 toda trayectoria óptima del rectángulo está entre las dos correspondientes, siempre que haya viabilidad. Los segmentos rectos de las dos familias están separados en todas las filas por $\sqrt D$ unidades de $w_d(\lambda)$. Un paso de la recta en tiempo físico dividido por $w_d$ cuesta $O(d^{-1/3})$. Por ello para $D$ mayor que una constante, salvo probabilidad $\le C_p D^{-p}$ para todo $p$ fijo, los tubos deterministas de margen $\sqrt D/4$ encierran también los intervalos recorridos en cada fila y están separados dentro de cada fila. Las excepciones de viabilidad se absorben pues $D\le R_e^2$.

Se conserva el ambiente de cada tubo y se completa fuera de él con muestras nuevas independientes, usando incrementos si es browniano y relojes si es Poisson. Hay dos copias independientes y, si las contenciones valen en el ambiente inicial y en la copia correspondiente, se conserva el máximo en todo el rectángulo usando sólo las trayectorias internas al tubo. También se conserva su versión con piso. Así se tiene el acoplamiento de [39, §2], incluso con fallo $C_p(1+D)^{-p}$ aumentando la constante para $D$ acotado. Para cualquier número finito de intervalos de entrada ordenados y de salida en el mismo orden se puede hacer lo mismo con tubos separados simultáneamente, sumando las probabilidades de fallo. Las afirmaciones de acoplamiento son para rectángulos fijados antes de muestrear los ambientes. Al usar una familia aleatoria se deberá mantener esa independencia o probar previamente un evento simultáneo sobre una cubierta determinista.

---

<a id="capitulo-47"></a>

## [47] Regularidad de una franja y comparación cualitativa de perfiles

Bajo las hipótesis a alturas menores de [45], se obtiene tensión espacial en un compacto para una franja de altura nueva. Al disponer además de la distancia básica se identifica la ley límite de cada perfil de salida por separado, como se necesita en [42, §6]. La identificación de la ley conjunta del núcleo requiere un paso adicional.

### 1. Ventanas y formulación

Se usan las coordenadas de [44, (3)] y las hipótesis de [45, §1] con el centro provisional (1) de esa nota o el centro que cumple las comparaciones con las alturas previas. Sea $D=Q_{m,\lambda}$ la franja en la altura nueva $m$ con $\lambda\in J_m$. Se permite también una diferencia $o(1)$ en las unidades del centro provisional en esta nota sobre un **compacto fijo** porque sólo cambia una función afín determinista. La versión de referencia es $P_{m,\lambda}$. Denotemos por $\omega_D(\delta)$ el supremo de las diferencias absolutas de valores con las dos coordenadas a distancia $\le\delta$ entre dos pares en un cuadrado compacto fijo. Para todo $\epsilon>0$ se tiene
$$
      \lim_{\delta\downarrow0}\limsup_{\ell\to\infty}
                     \Pr\{\omega_D(\delta)>\epsilon\}=0 .         \tag{1}
$$
Los límites son uniformes en los parámetros de altura y pendiente del enunciado. En la base y para $P$ se sigue de [44, (5)] y [DOV, Teo. 1.3]. Las constantes al fijar un compacto pueden depender de su tamaño.

### 2. Un corte cerca de la salida

Tomemos $m>m_b$, $0<t<1/4$ fijo y cortemos $l=\lfloor tm\rfloor$ filas antes del final. En las unidades de $m$, por [46, (4)] con $0<\chi<1/100$, salvo probabilidad $\le C_q t^q$ para cada $q$ fijo y $\ell$ suficientemente grande según $t,q$, **todos** los puntos de corte de los óptimos para parejas en el compacto están a distancia
$$
                          \le C t^{2/3-2\chi}
$$
de su salida. En efecto se toma $Z'\le t^{-\chi}$ y se suma el término de la interpolación, acotado por $C t$. Se incluyen las excepciones de viabilidad, que para $t$ fijo tienen probabilidad tendiente a cero más rápido que toda potencia de $\ell^{-1}$.

Si se mueve la salida en $\le t^{2/3}$, conservemos el primer tramo y el corte anterior, y usemos en las últimas $l$ filas el óptimo con la nueva salida. Las duraciones en ese tramo siguen siendo comparables con $\lambda l$ para $\ell$ grande con $t$ fijo. En las unidades de $l$ los argumentos necesarios caben en una ventana de tamaño $C t^{-2\chi}$ alrededor de la salida correspondiente. Para todos los argumentos posibles simultáneamente bastan $\le C t^{-2/3}$ traslaciones deterministas de ese intervalo, por una cubierta con paso $t^{2/3}$ en las unidades de $m$. Para cada una se tiene la cota de momentos de [45, (2)] con $\rho_0=1/4$, por ejemplo. Por Markov, con el orden del momento suficientemente grande y la unión sobre esas ventanas, salvo probabilidad $\le C_q t^q$,
$$
        \sup |Q_{l,\lambda}(x,y)+(y-x)^2|\le C t^{-2\chi}
$$
en todas ellas, usando la traslación física al inicio de las últimas $l$ filas. En particular la norma de ese núcleo es $\le C t^{-4\chi}$ en las ventanas. Al reemplazar su centro por el del padre, la corrección en las unidades del bloque es $\le C e_l(1+t^{-2\chi})$ por [43, (12)] y la convención de §1 para el centro provisional. Si el centro nuevo tiene el error adicional $o(1)$ se lo retira ya en todo el compacto como en §1. Se trabaja en el evento de viabilidad común para aplicar [44, (2)].

Al comparar los dos pesos se pierde así a lo sumo $C t^{1/3-4\chi}$ en las unidades del padre. Se invierten las dos salidas para la desigualdad opuesta. El mismo argumento al comienzo cambia la entrada, usando las primeras $l$ filas. Así
$$
        \limsup_{\ell\to\infty}\Pr\{\omega_D(t^{2/3})
                                 >C t^{1/3-4\chi}\}\le C_q t^q .
$$
Esto da (1). También hay tensión de la norma uniforme por [45]. Si se interpola en una malla determinista de paso tendiente a cero, las interpolaciones son tensas en funciones continuas y su distancia uniforme a los núcleos crudos con piso tiende a cero en probabilidad. Las normas y oscilaciones se pueden medir directamente por la descripción finita del peso crudo en términos de marcas, extendida por el centro afín.

### 3. Un perfil de salida a la vez

Supongamos además (B) en la propia altura $m$ en todo compacto fijo, con lado derecho tendiente a cero. Para intervalos compactos $I,J$ y todo perfil determinista $f$ de [29, §1] en $I$ hay acoplamientos de los perfiles de salida en $J$ tales que
$$
            \big\|f\star Q_{m,\lambda}-f\star P_{m,\lambda}\big\|_\infty
                         \longrightarrow 0\quad\text{en probabilidad}.
                                                                    \tag{2}
$$
El sentido uniforme es que se puede hacer para toda sucesión de los datos indicados, aun con $f$ variable y con intervalos de entrada variables dentro de un compacto fijo. Se pueden usar salidas en un compacto mayor que contenga todos los intervalos de observación. No se exige un acoplamiento común para todos los perfiles. Se permite también un cambio afín uniforme $o(1)$ en la ventana de trabajo en uno de los núcleos.

En efecto se normaliza $\max f=0$, y se extiende por $-\infty$ a un compacto común. Las restricciones a una malla y la interpolación lineal de los perfiles de salida tienen las cotas de tensión y aproximación de §2, pues la oscilación de la salida es a lo sumo la del núcleo en la segunda coordenada. Las alturas en norma están acotadas por las del núcleo. Para cualquier subsucesión se pueden así obtener límites simultáneos en ley de las interpolaciones en $C(J)$. Frente a un perfil fijo $g$ de soporte finito en $J$ se tienen las mismas leyes escalares en el límite por (B) y [29, (4)], usando que el máximo cambia a lo sumo en la distancia uniforme al interpolar. Como en [29, §2], tomando los negativos de los umbrales en sitios distintos se recuperan todas las funciones de distribución conjuntas de la salida. Por tanto las dos leyes límites coinciden.

La distancia de Prokhorov entre las dos leyes de las interpolaciones tiende entonces a cero por subsucesiones. Se pueden acoplar con distancia uniforme tendiente a cero en probabilidad, por el teorema de Strassen o por aproximación con particiones de continuidad de diámetro pequeño sobre compactos de probabilidad alta. Se desintegran las dos leyes originales dadas sus interpolaciones y se usa §2. Las variables originales pueden tomarse en los espacios de las filas, que son borelianos estándar. Los supremos de diferencias con una función continua son medibles para los hipógrafos de [29] usando los máximos y, para el otro sentido de la diferencia, un denso numerable por semicontinuidad. Así se justifica (2) sin exigir separabilidad de las funciones discontinuas en norma uniforme.

También vale la afirmación leyendo las franjas al revés. Otra entrada arbitraria independiente del par de perfiles acoplado se puede extraer sin alterar las probabilidades. En particular si los parámetros de la aplicación de [42] están fijos antes de aumentar $\ell$, se puede usar [30] en el perfil libre del acoplamiento y (2) para el error permitido en [42, §6]. Para los perfiles de entrada que dependan de otra parte del ambiente basta condicionar en ellos y usar la uniformidad de la cota resultante, siempre que la ley del núcleo después de condicionar siga siendo la de la franja.

---

<a id="capitulo-48"></a>

## [48] Ventanas de cortes para productos y para una sustitución

La retirada del último tope polinómico se paga en el acoplamiento de una sola ley. En las ventanas intermedias se conserva el factor de distancia mediante (U) de [39]. No se usa cercanía en variación total de los núcleos.

### 1. Unidades

Tomemos una altura total $t\le\ell^\nu$ en el régimen de [44], con pendiente $\lambda\in J_t$. Un producto usa una partición en $b$ bandas de alturas $t_i\ge m_0$ y fracciones $\tau_i=t_i/t$, en orden. Supondremos
$$
   b\le\kappa=\max_i\tau_i^{-1}\le\ell^{1/60000},\qquad
     W=\ell^{1/20000},\qquad R\le R_c.                           \tag{1}
$$
En particular $8W\kappa^{2/3}\le R_e$ para $\ell$ suficientemente grande. Se trabaja en las unidades $w_t,s_t$ de la altura total trasladando físicamente el origen de cada banda por $\lambda$ veces su posición en filas. El factor normalizado en esas unidades es
$$
     D_i(x,y)=\tau_i^{1/3}
      \widetilde D_i(\tau_i^{-2/3}x,\tau_i^{-2/3}y),
       \qquad \pi_i(x,y)=-(y-x)^2/\tau_i ,                       \tag{2}
$$
donde $\widetilde D_i$ es el núcleo en sus unidades, de ley $P$ o $Q$ de [44, (3)]. Para la ley $Q$ se permite la suma en sus unidades de un término afín $a_i+c_i(y-x)$ con
$$
                     |a_i|+|c_i|\le A e_{t_i}                    \tag{3}
$$
para $A$ fijo antes de $\ell$. Se usará también el caso del centro provisional de [45, §1] con la misma tolerancia $A e_t$ al considerar el producto reunido de toda la altura. Los factores de un producto son independientes. Las referencias $\pi_i$ se componen por máximo y suma para dar $p_0(x,y)=-(y-x)^2$.

Se supone la disponibilidad de [44, §4], [45, (2)] y [46, (1)] en las alturas correspondientes. Se usarán momentos de todo orden fijo con constantes independientes de $A$ (el umbral de $\ell$ puede depender de $A$), pues $A e_{t_i} R_e=o(1)$. Para $1\le T\le 2W$ se sigue de (2) que
$$
     \left\|\sup_{|x|,|y|\le T}|D_i(x,y)-\pi_i(x,y)|\right\|_{L^q}
       \le C_q\,\tau_i^{(1-2\rho_0)/3} T^{\rho_0}                 \tag{4}
$$
para $0<\rho_0<1/2$ fijo. Aquí y más abajo se puede usar cualquier $\rho_0>0$ suficientemente pequeño. La constante del cambio de radio para aplicar [45] en unidades propias se absorbe en $C_q$.

Sean $f,g$ de [29] en $[-R,R]$ con máximos reales, con $R\ge1$. Por traslación basta ese caso cuando los soportes caben en un intervalo de longitud $R$. En $M_T$ se maximiza la suma de los pesos de los factores y los perfiles con **cada** corte interno en $[-T,T]$, $T\ge R$. Para dos listas de leyes se prueba la diferencia de esperanzas de $\Phi_z(M_T)$ con $\Phi_z(v)=(v-z)_+$ para $z$ real o $\Phi_{-\infty}(v)=v$. Las cotas no dependen de traslaciones verticales de los perfiles ni del umbral.

En todo el argumento se usa la identidad de energía para $0=r_0<r_1<\dots<r_b=1$ con $r_i-r_{i-1}=\tau_i$, $x_0=x,x_b=y$, $l_i=(1-r_i)x+r_i y$,
$$
 \sum_{i=1}^b\frac{(x_i-x_{i-1})^2}{\tau_i}-(y-x)^2
      =\sum_{i=1}^b\frac{[(x_i-l_i)-(x_{i-1}-l_{i-1})]^2}{\tau_i}
      \ge\frac{|x_j-l_j|^2}{r_j(1-r_j)}                         \tag{5}
$$
para $0<j<b$, por desarrollo del cuadrado y Cauchy–Schwarz a cada lado del corte.

### 2. Reunir factores en el tope exterior

En $M_W$ se puede reunir cualquier grupo consecutivo de factores de la misma naturaleza en su núcleo completo si sus centros crudos son aditivos con los mismos dos coeficientes por fila y duración en el grupo, y si el núcleo reunido, con ese centro, satisface los supuestos de §1. Se pueden reunir varios grupos disjuntos. El error de cada esperanza es $O_B(\ell^{-B})$ para todo $B>0$ fijo. Lo mismo vale al pasar de todo un producto de una sola naturaleza al núcleo de altura $t$. Se incluye la versión con dos grupos de perfiles y dos productos independientes tomando el mejor de los dos máximos. Esta afirmación de probabilidad no requiere las pruebas de diferencia de leyes.

En efecto todos los intervalos de corte de las bandas originales y de las reunidas dentro del tope tienen duración comparable con la nominal por (1). Por [44, §2] se dispone de viabilidad simultánea salvo excepción arbitraria. Para los grupos reunidos, la suma de las desviaciones en (4) es $\le W^2/100$ salvo excepción arbitraria por Markov con orden alto, pues $\kappa W^{\rho_0}=o(W^2)$ con margen de potencia. En consecuencia en todo óptimo del producto reunido los cortes que aún se imponen están en $[-W/3,W/3]$. Basta comparar la trayectoria con las mismas puntas y cortes en línea recta mediante (5), pues $R=o(W)$. Si no quedan cortes esta afirmación se omite.

En cada factor reunido y para **todas** las parejas de puntas en $[-W/3,W/3]$, hay óptimos que realizan los cortes intermedios dentro de $[-W,W]$ salvo fallo arbitrario. Para ello basta aplicar [46, §§1–2] en las dos esquinas diagonales extremas de ese cuadrado y usar el orden. Los márgenes de desviación en unidades propias son $\gtrsim W$, de modo que se puede sumar sobre $\le\kappa$ factores. Por aditividad de los centros, todo máximo del producto reunido se realiza en el original, y la otra desigualdad se sigue de la composición cruda sin el piso en las ventanas. Esto da igualdad en el acierto. En el fallo, después de restar $\max f+\max g$, los módulos de los máximos tienen segundas normas acotadas por un polinomio en $\ell$ por (1), (2) y (4). Se aplica Cauchy–Schwarz al módulo de la diferencia y se usa que $\Phi_z$ es 1-Lipschitz, también al tomar el mayor de dos máximos. El evento de igualdad se ha obtenido simultáneamente para todas las entradas admitidas. No se está comparando un producto de leyes signadas por un acoplamiento de sus factores positivos y negativos.

### 3. Una sustitución al ampliar la ventana

Consideremos una posición $j$ de fracción $\tau$. Para ella supongamos, en sus unidades, (B) y (U) de [39] con cotas
$$
         e B_1 r^p,\qquad e B_2 r^p(1+D/r^\rho)^{-h}             \tag{6}
$$
respectivamente en todos los diámetros necesarios hasta $R_e$. Los otros factores tienen las mismas leyes en las dos expresiones. Usamos $e$ como cota del tamaño propio antes de cambiar unidades, y $B_1,B_2$ como constantes que **ya incluyen** los cambios de centro de esta posición. La función
$$
               L_j(T)=\Delta_j\,\mathbb E\Phi_z(M_T)
$$
indica cambio de un solo factor. Sean $4R\le T\le T'\le\min(2T,W)$. Entonces, con $p\ge1$, $0<\rho<1/2$,
$$
 \begin{split}
 |L_j(T')-L_j(T)|\le C_{p,h} e\big[
        B_2\,\tau^{\lambda_h} T^{p-(2-\rho)h}
       +B_1\,\tau^{(1-2p)/3}T^p\, \Pi_T\big],\\
 \lambda_h=(1-2p+(1-2\rho)h)/3,\qquad
              \Pi_T\le \min(1,C_q b^{q+1} T^{-(2-\rho_0)q}).
 \end{split} \tag{7}
$$
La misma cota se aplica a la esperanza del valor absoluto **después** de tomar la diferencia en el factor $j$, condicionando en todos los demás.

Para verlo fijamos los exteriores a la posición $j$. En la prueba de la ley en esa pieza se reciben perfiles $f',g'$ obtenidos por maximización en ambos lados. Al pasar al intervalo mayor, las alternativas nuevas se expresan por máximo con las anteriores. Incluimos como nuevas todas las que tocan $|x_i|\ge T$ en algún corte, incluso en una punta de $j$ si es interna. Todas las restricciones involucradas son cerradas. Las entradas y salidas del ensayo con intervalo menor se prolongan por $-\infty$ fuera. Si no hay opciones nuevas en algún lado se usa la alternativa vacía. La referencia de la pieza es $\pi_j$.

Basta que en la caja mayor **cada uno** de los otros factores esté a lo sumo a $T^2/(100b)$ por arriba de su parábola, y que en los cortes rectos de un testigo determinista del máximo $m(f,g)$ para $p_0$, cada uno esté a lo sumo a $T^2/(100b)$ por debajo. Este testigo se elige con las entradas antes de los factores. Por (5), el ensayo resultante con $\pi_j$ tiene entonces todas las nuevas alternativas con desventaja al menos $T^2/2$. El fallo de esas condiciones define $\Pi_T$ y se acota por (4). En la pieza se toman $r=4T\tau^{-2/3}$ y $D=T^2\tau^{-1/3}/2\le r^2$. El cambio de unidades multiplica el costo en (6) por $\tau^{1/3}$. Usamos (U) en el acierto y dos veces (B) en el fallo. Se obtiene (7).

Se permite asimismo añadir en una o varias posiciones de corte un término lineal determinista, siempre que la suma de los módulos de sus coeficientes en unidades del producto sea $\le 1$, si se exige $T\ge 20+4R$. Se reparte el término a un perfil lateral en cada comparación. En la prueba anterior el costo de los términos lineales adicionales entre dos elecciones es $\le4T$, absorbido en el margen de (5). En esta variante para el testigo de valores inferiores se mantienen las puntas y las posiciones rectas del ensayo **sin** términos adicionales. También se admite un número de factores igual a uno, en cuyo caso la ampliación no produce cambio.

### 4. Aplicación a dos máximos independientes y suma geométrica

La cota (7) con cambio de constante y $\Pi_T$ la suma de los dos fallos vale para
$$
    \Delta_{j,\otimes}\,\mathbb E
              \Phi_z\big(\max(M_T^{(1)},M_T^{(2)})\big)
$$
cuando los productos son independientes, las dos parejas de perfiles pueden ser distintas y se cambia la ley en la posición $j$ de **ambas** copias. Para comprobarlo se condiciona en los exteriores de ambas posiciones, se aplica a cada prueba la comparación de alternativas del §3 y en la transferencia de la otra ley se usa [39, (6)] para la copia independiente. En detalle, en el buen evento para ambos exteriores cada supresión tiene un costo de tipo (U) y, por (4) de [39] **para una sola ley en la pieza**, probabilidad de alterar el máximo
$$
            \le C_H(1+c T^{2-\rho_0}\tau^{-(1-2\rho_0)/3})^{-H}.
$$
Ésta acompaña en (6) de [39] la prueba básica de la otra copia. Si $H\ge h,\ \rho_0\le\rho$ se absorbe en el primer término de (7) usando $B_2\ge B_1$ y una constante según los parámetros fijos, incluido el momento de la cota de una sola ley. En el fallo se usa el telescopado trivial de las dos copias. Si se quiere una diferencia con prueba negativa $(z-M_T)_+$, basta la identidad de las dos partes y aplicar también (7) a la media.

Para $h$ y $q$ con $(2-\rho)h>p+1$ y $(2-\rho_0)q>p+1$ se puede sumar (7) desde cualquier $T_0\ge 4R$ hasta $W$, en pasos de razón dos con el último truncado. El primer término cuesta a lo sumo una constante por su valor inicial. El segundo se acota por
$$
 C_{p,q} e B_1 \tau^{(1-2p)/3}
                   b^{q+1} T_0^{p-(2-\rho_0)q} .                 \tag{8}
$$
Para el cambio simultáneo de todos los factores se puede telescopar uno por vez con esta misma regla. En especial con $b,\kappa,A,B_1,B_2$ fijos las colas en $T_0$ se hacen arbitrariamente pequeñas en relación a $e$. En cambio, para una comparación con $b$ creciendo y $T_0$ grande respecto de $b$, se conserva la dependencia explícita en (7)–(8).

### 5. Fallos de los flancos cuando se fijan primero sus fracciones

En algunas aplicaciones necesitamos que el término (8) no deje una pérdida de potencia de $\tau^{-1}$ al cortar en un polilogaritmo. Suponemos en este apartado que $b$ está acotado, que las fracciones tienen límites positivos al crecer las alturas y que en las leyes reales de los factores exteriores vale (B) con error tendiente a cero en cada compacto fijo. Esas fracciones se podrán enviar a cero **después**. Se mantienen los cambios (3). Para $T$ fijo se tiene, con constantes uniformes si $b$ está acotado,
$$
         \limsup_{\ell\to\infty}\Pi_T
                      \le C b(1+\kappa)^2(1+T)^2 e^{-c T^2}.      \tag{9}
$$
Aquí se puede usar una cota de $\kappa$ para el límite superior de los recíprocos de las fracciones. El umbral inicial de $T$ puede depender del tope del número de factores.

En efecto la condición superior de §3 en cada factor se comprueba en sus propias unidades sobre $O((1+T)^2\tau_i^{-4/3})$ cuadrados unitarios. En cada cuadrado con centro $x_0,y_0$ se resta la tangente de $p_0$ en el centro. El costo de pasar de la parábola a la tangente es a lo sumo cuatro en valor absoluto. Restar la tangente sólo agrega dos perfiles afines y una constante. La ley del máximo en esa prueba se aproxima a la de la referencia por [29, (4)] con margen uno, y la referencia converge a la prueba correspondiente de la hoja de Airy por [DOV, Teo. 1.3]. Las traslaciones de las dos coordenadas conservan la ley de la hoja **con la parábola restada**, por [DOV, Lema 9.1] e invariancia diagonal. Así se usa la cola en un cuadrado fijo de [DOV, Prop. 10.6] para el umbral $T^2/(100b\tau_i^{1/3})$ salvo los costos constantes y el error $o(1)$ de (3). La condición inferior en el testigo se trata por su valor puntual y la cola baja. Todo esto vale uniformemente para ensayos variables en un compacto fijo en unidades propias, por las cotas uniformes de (B) y la aproximación uniforme del núcleo de referencia en dicho compacto. Los cuadrados y el testigo son deterministas respecto de los factores del producto. Se suman las probabilidades. Como en [44], [DOV] designa el trabajo de [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7).

Para la suma del segundo término de (7) en $T=2^kT_0$ se puede usar (9) en el límite superior al crecer $\ell$ haciendo la suma hasta $W$. Para cada lista fija de fracciones se tiene la mayoración sumable de (8) a todos los niveles. El último paso de razón menor tampoco cambia la cota. Así, en lugar de (8), en el límite superior después de dividir por $e$ se obtiene para ese término
$$
        C B_1 \tau^{(1-2p)/3} (1+\kappa)^2 e^{-c' T_0^2}          \tag{10}
$$
con constantes según el tope de $b$ y los exponentes. El primer término sigue siendo el de (7) en $T_0$ salvo constante. En particular para $T_0$ una potencia alta del logaritmo de $\kappa+2$ se absorben en (10) todas las potencias fijas de $\kappa$. Se usó la probabilidad de los flancos únicamente en fallos con la distancia de la pieza variada disponible. No se estimó la diferencia signada por un error absoluto en la ley de un solo ambiente.

---

<a id="capitulo-49"></a>

## [49] Propagación de las tres pruebas con margen

Paso inductivo para (C), (U) y (S) de [39]. Se supone la prueba básica en la altura actual, que se deberá obtener por otro argumento. La cantidad de sumandos se elige en esta nota independientemente de la dilatación usada para esa prueba básica.

### 1. Enunciado y constantes

Sean $m_b<m\le\ell^\nu$, $\lambda\in J_m$, con los parámetros de [44]. Supongamos
$$
  0<\rho_0\le\rho<1/8,\qquad p\ge10000,\qquad h\ge100(p+1).
$$
En las cotas de una sola ley de [39, §2] se usarán exponentes $H$ tan grandes como sea necesario. Sean $e=e_m$ y $C_*\ge2$. Se piden

1. A todas las alturas menores, las cuatro pruebas de [39] con $e_j$ y $C_*$ hasta $R_e$, y [43, (11)–(12)] en el rango común de pendientes.
2. En la altura actual, (B) al menos hasta $R_c$ y [43, (11)–(12)] frente a alturas menores. Las constantes en las comparaciones de centros, incluyendo el punto anterior, están acotadas por $A_0 C_*$ con $A_0$ fijo **independiente de $C_*$**.

En esta formulación se usan [45]–[46] con los centros ya comparados. Basta un orden finito de momentos elegido según los exponentes de la prueba. Sus constantes se toman independientes de las constantes de centros, en el sentido de §1 de esas notas.

**Proposición.** Existe $C_{\min}$ según $A_0$ y los exponentes fijos, tal que para $C_*\ge C_{\min}$ se obtienen (C), (U), (S) con $e,C_*$ a altura $m$, para $\ell$ suficientemente grande después de fijar las constantes. Se recuperan las cuatro pruebas hasta $R_e$.

En efecto para $R\ge R_c$ hasta $R_e$ se usa directamente [39, (9)] con $H\ge2h+4$, por [44]–[46]. La potencia $e R_c^p\ge\ell^{8/1000}$ para el $p$ de [44] domina $C R_e^{\rho_0}$ y $\rho_0\le\rho$. Sólo falta $1\le R\le R_c$. Para $D\le R^2$ escribamos
$$
                 X=D/R^\rho,\qquad
           \mathcal E=C_* e R^p(1+X)^{-h}.
$$
Si $X\le \Lambda$ fijo, los tres costos son $\le3e R^p$ por (B). Tomaremos $C_{\min}\ge3(1+\Lambda)^h$ al final. En todo lo que sigue $X>\Lambda\ge1$ y las constantes de las estimaciones **relativas a $\mathcal E$** serán independientes de $C_*$.

### 2. Trabajo en una ventana de tamaño proporcional al soporte

Dividimos $m$ en $k$ partes enteras equilibradas, $k\ge2$ fijo por elegir. Con $\tau_j=t_j/m$ se tiene $1/(2k)\le\tau_j\le2/k$. En cada pieza real usamos el centro de $m$. En sus unidades la variación afín desde su propio centro tiene suma de módulos de coeficientes $\le A_0 C_* e_{t_j}$ por [43, (12)] y (1) de esa nota, con ajuste de constante si fuera necesario. La cota [39, (8)] y el acoplamiento de [46] implican para cada pieza todas las pruebas con tamaños
$$
       C_1 C_* e\,r^p,\qquad
       C_1 C_* e\,r^p (1+D'/r^\rho)^{-h}                        \tag{1}
$$
en sus unidades para (B) y las fuertes respectivamente, $D'\le r^2$ y $1\le r\le R_e$. Se usa que el cambio de centro tiene norma $\le A_0 C_* e_{t_j}r=o(1)$ en esas ventanas y se aplica (8) de [39] **sólo a ese cambio**, sumando el precio a las cotas anteriores. Por eso $C_1$ no depende de $C_*$ ni de $k$. En las pruebas de una sola ley se mantiene la constante uniforme salvo un factor absoluto a orden de momento fijo.

Traslademos los soportes a $[-R,R]$. Podemos reemplazar en todos los ensayos los núcleos completos por productos con cortes en $[-8R,8R]$, pagando, para todo $q$ suficientemente grande,
$$
       \mathcal E\left(C_2 k^{1-\lambda_h}
                          + C_{q,k}\Lambda^{h-q}\right)+o(\mathcal E),
       \qquad \lambda_h=(1-2p+(1-2\rho)h)/3 .                   \tag{2}
$$
En efecto se usa primero [48, §2] a tope $W$. El error es menor que cualquier potencia fijada, mientras que $\mathcal E$ es al menos una potencia fija de $\ell^{-1}$ en el rango de parámetros. Después se telescopa el cambio de leyes por piezas en cada producto. Para el segundo término de (S) se cambian a la vez las dos copias de la posición $j$, con los demás pares conservados. Se aplica [48, (7)–(8)] una vez por pieza, en las versiones para una o dos copias según corresponda. Para (C) inferior se incluye la prueba de media. El primer término relativo es $\le C k^{1-\lambda_h}$ ya que $(1+X)^h\le 2^h R^{(2-\rho)h}$. El segundo cuesta $\le C_{q,k} (1+X)^h R^{-(2-\rho_0)q}$, que da (2) pues $R^{2-\rho_0}\ge X$. Aquí y abajo $C_2$ y otras constantes sin índice $k$ no dependen de $k,\Lambda,C_*$.

### 3. Ingreso a una pieza y pérdida de margen

En el producto con cortes acotados telescopamos nuevamente en las leyes de las $k$ piezas. Fijada la posición $j$, se mantienen los factores anteriores de una ley y los posteriores de la otra, con el mismo orden en todos los términos de la prueba. Se condiciona en estos exteriores, o en un acoplamiento de ellos en (S) como se describe en §4. Las piezas $j$ permanecen independientes de los exteriores con las leyes prescritas.

Tomemos $\delta=1/10$ y $\gamma=10^{-4}$. Para cada realización exterior pedimos
$$
   \sup_{[-8R,8R]^2}|D_i-\pi_i|\le\gamma D/k
                          \qquad(i\ne j),                        \tag{3}
$$
en las unidades del padre, con [48, (2)]. El fallo tiene probabilidad $\le C_{q,k} X^{-q}$ por [48, (4)] aumentando los momentos si hace falta. En el fallo se cobra por término y por pieza la cota (B) de (1) y un factor constante, por [39, (5)] si corresponde. El diámetro en la pieza es $r=16R\tau_j^{-2/3}$, y al volver a las unidades del padre se multiplica por $\tau_j^{1/3}$. La contribución de todos estos fallos es $\le C_{q,k}\mathcal E\,\Lambda^{h-q}$.

En el acierto, el máximo de los perfiles recibidos al sustituir la pieza $j$ por $\pi_j$ difiere del determinista de las dos entradas globales en a lo sumo $\gamma D$. En efecto se suman (3) y, para la comparación inferior, todos los cortes de la recta están en la ventana. Vale lo mismo con un par de perfiles restringidos a opciones específicas en los extremos, cuando ambas entradas tienen máximo real. Si un perfil está vacío, todas sus alternativas son inviables.

* En (C) queda entonces margen $\ge (1-\gamma)D$ para el umbral de la prueba respecto del nuevo máximo de referencia, en el sentido requerido para el signo correspondiente.
* En (U) la operación de formar los perfiles recibidos distribuye sobre el máximo de las dos opciones de entrada y análogamente de salida, porque los otros factores se han fijado. Las alternativas a suprimir quedan con desventaja $\ge(1-2\gamma)D$ en ese ensayo. Se usa aquí el mismo exterior para los dos máximos de (2) de [39].

En ambos casos y en los usos de §4 bastará el margen
$$
                     D'=10^{-2}D\,\tau_j^{-1/3}                 \tag{4}
$$
en las unidades de la pieza $j$. Este valor es $\le r^2$. El costo de una prueba fuerte de (1) en unidades del padre es a lo sumo
$$
                       C_3 \mathcal E\,\tau_j^{\lambda_h}.        \tag{5}
$$
En efecto $D'/r^\rho=c_\rho X\tau_j^{-(1-2\rho)/3}$ y $1+X\le 2X$. De nuevo $C_3$ es independiente de $k,\Lambda,C_*$. Así se cubren (C) y (U).

### 4. Separación en ambos lados de la pieza

En (S) tenemos dos grupos $a=1,2$ con entradas y salidas $f_a,g_a$. Sean $I_a,J_a$ las envolventes cerradas de los soportes respectivos. En la posición fraccional $s_i=t^{-1}\sum_{l\le i}t_l$ con $t=m$, formemos los intervalos
$$
    B_i^a=\big((1-s_i)I_a+s_i J_a+[-\delta\sqrt D,\delta\sqrt D]\big)
                                                    \cap[-8R,8R].
$$
En las puntas extremas basta tomar los intervalos originales. El hueco entre $B_i^1$ y $B_i^2$ es al menos $(1-2\delta)\sqrt D$ por interpolación. En cada pieza exterior se acoplan las restricciones a los dos rectángulos $B_{i-1}^a\times B_i^a$ del ambiente único con las de dos copias independientes. Se toma producto independiente de los acoplamientos por posición, así las dos familias de copias son independientes. Este acoplamiento es anterior al condicionamiento. Por [44, §4] y [46, §5] el fallo cuesta a lo sumo $C_{q,k} X^{-q}$, puesto que los huecos de los rectángulos en unidades propias son $\ge(1-2\delta)\sqrt D\,\tau_i^{-2/3}$. Se exige además (3) en el ambiente único y en las dos copias. En cualquier fallo se procede como en §3.

En los ensayos de un solo grupo, limitemos **todos** los cortes externos a sus corredores $B_i^a$, incluidas las puntas de la pieza $j$ si son cortes internos. La parte izquierda recibió $f_a$ y la derecha $g_a$. Para el máximo con un único ambiente hacemos lo mismo con las opciones del grupo de la entrada a la izquierda y las del grupo de la salida a la derecha. En este segundo ensayo siguen presentes los cruces por la pieza $j$.

La limitación se hace por (U) en los perfiles de la pieza. Se conservan las trayectorias dentro de los corredores y se ponen como alternativas descartables las que tocan la clausura de la zona exterior en algún corte del lado correspondiente. Así se usa una descomposición por máximos de opciones cerradas, pudiendo haber doble inclusión en la frontera. Para un grupo con sus dos puntas en el mismo lado de la separación, cualquier trayectoria así descartable se aparta de la interpolación de sus dos puntas en al menos $\delta\sqrt D$. Por [48, (5)] se pierde al menos $4\delta^2 D$ de valor determinista. Se mantiene un testigo recto del máximo interno. Para cruces de grupos se pierde al menos $D$ por la hipótesis inicial de (S), respecto del máximo global. Luego en el ensayo de referencia de la pieza se conserva un déficit de al menos $(4\delta^2-2\gamma)D$ para las opciones descartables, en la versión conjunta respecto del máximo conjunto y en cada versión individual respecto del máximo de **su propio grupo**. Esto justifica (4), aun si uno de los grupos tiene un valor interno muy bajo.

En el ambiente único se paga una vez (5). En el par independiente se pagan dos supresiones y el término adicional de [39, §3] después de (7) por la alteración del umbral de la otra prueba. Este término cuesta a lo sumo una constante por (5), pues la probabilidad de que afecte una supresión se acota por [39, (4)] al nivel $D'/3$ en unidades de la pieza con $H\ge h$, $\rho_0\le\rho$. Queda multiplicada por la cota básica de (1), no se ha usado una probabilidad de una sola ley como cota absoluta para la diferencia.

Tras el recorte, los perfiles de cada grupo recibidos en la pieza $j$ son **idénticos** en la versión de ambiente común y en la copia que corresponde al grupo, por el acierto del acoplamiento de los exteriores fijados. Sus soportes están ordenados y separados por los huecos ya calculados, mayores que $\sqrt{D'}$ en las unidades de la pieza. El margen para los cruces sigue siendo $\ge (1-2\gamma)D$ en unidades del padre porque se conservan las rectas de los grupos. Así se puede aplicar (S) en la pieza $j$ con costo (5). La prueba compara la diferencia de ley en la pieza única con la diferencia de ley en las dos copias simultáneamente. No se hizo variar el acoplamiento exterior en función del resultado de muestrear la pieza.

### 5. Elección de constantes

Sumando en todas las posiciones y añadiendo (2), para cada prueba fuerte el cociente del costo por $\mathcal E$ es a lo sumo
$$
             C_4 k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}+o(1)
$$
en $X>\Lambda$. Tenemos $\lambda_h>1$. Primero elegimos, por ejemplo, $q=3h+10$ y momentos auxiliares según lo requerido antes. Fijamos después $k$ suficientemente grande para dejar el primer término por debajo de $1/4$, luego $\Lambda$ para lo mismo con el segundo. Esto fija $C_{\min}=3(1+\Lambda)^h$. Con $C_*\ge C_{\min}$ fijo hacemos crecer $\ell$ para los umbrales de todas las estimaciones. El caso $X\le\Lambda$ se resolvió en §1. Así se cierra el paso fuerte bajo las dos hipótesis de esta nota. En [50] se logra la comparación de centros a la altura nueva con constante a lo sumo lineal en $C_*$ sin emplear las pruebas fuertes de esa misma altura.

---

<a id="capitulo-50"></a>

## [50] Cierre de la comparación de centros a partir de dos medias

Verificación de las entradas probabilísticas de [43, §4]. El punto es la dependencia lineal respecto de la constante de las pruebas fuertes. Se conserva el factor de error de la pieza al estimar una esperanza, y se aprovecha sólo la ley límite para controlar la derivada de una función convexa.

### 1. Enunciado

Se mantienen los exponentes y las hipótesis de [49, §1] a alturas **estrictamente menores** que $m>m_b$. En cada altura menor $d$ se exige el dominio completo $J_d$ y las comparaciones se toman en las intersecciones. Fijamos las convenciones de [44, §§1–2] y sus centros de la base. Sea $\lambda\in J_m$. Para los dos coeficientes candidatos $A_m,B_m$ a altura $m$ sólo se supone
$$
     |\mathbb E Q_{m,\lambda}(0,z)-\mathbb E P_{m,\lambda}(0,z)|
                   \le e_m\qquad(z=0,1).                       \tag{1}
$$
No se exige por ahora ni la proximidad a los centros anteriores ni la validez de (B) con otros argumentos en esta altura.

**Proposición.** Se puede fijar $A_0$ según los exponentes sin dependencia de $C_*\ge2$ tal que, si [43, (11)–(12)] valen a alturas menores con constante $A_0C_*$ y se cumplen las demás hipótesis, se recuperan esas dos cotas incluyendo la altura $m$ a esta pendiente, con la misma constante para $\ell$ suficientemente grande. El umbral puede depender de los parámetros fijos. La afirmación es uniforme en la pendiente y la altura. Si además se dispone de (B) para los perfiles puntuales a distancia $\le1$ a altura $m$ en $J_m$, valen [43, (3)–(4)] allí por [43, §2].

### 2. Las dos piezas en sus centros respectivos

Tomemos $t=i+j\le m$ con $t>m_b$, $i,j\ge m_0$ e $i/j\in[1/4,4]$. Fijemos la pendiente anterior y $z=0,1$. Trabajamos en unidades de $t$, con $\tau=i/t$. Como en [43, §4] escribamos $F_t(x)$ para la suma del núcleo de $i$ entre $0,x$ y del de $j$ entre $x,z$, cada uno en su propio centro y con piso en el caso real, transformados por [48, (2)]. Sea $G_t$ la versión de referencia. Para $|q|\le1$ pongamos
$$
  \Psi_t(q)=\mathbb E\max_{|x|\le W}\{F_t(x)+q(x-\tau z)\},
    \qquad
  \Psi_t^B(q)=\mathbb E\max_{|x|\le W}\{G_t(x)+q(x-\tau z)\},
$$
con $W$ de [48, (1)]. Entonces
$$
                 |\Psi_t(q)-\Psi_t^B(q)|\le C C_* e_t .          \tag{2}
$$
La constante $C$ es independiente de $A_0,C_*$. En efecto, restringiendo primero a $|x|\le32$, se telescopan las dos leyes por separado. Se condiciona en la otra pieza e incorpora la inclinación en el perfil de la punta variable. Por (B) de [39, §1] en la posición variada, con umbral $-\infty$, el costo es $\le C e_t$ ya que las dos fracciones están en $[1/5,4/5]$. Al ampliar hasta $W$, se aplica [48, (7)–(8)] a cada variación, en la variante con inclinación de [48, §3]. Los parámetros de [48, (6)] son $e=e_t$, $B_1=1$, $B_2=C_*$ por (B) y (U) a las dos alturas menores. Se suman las series geométricas con orden del momento suficientemente alto. Las constantes de los momentos en [48, (4)] usados para los fallos son uniformes por [44, §4] y [45, §1]. Esto demuestra (2) sin haber tenido que trasladar ningún centro.

Al maximizar **los pesos crudos** de las dos piezas en esa misma ventana se recuperan las medias crudas de altura $t$ salvo $O_L(\ell^{-L})$ para todo $L$ en ambos modelos. En el caso real se entiende aquí la versión finita con piso después de la maximización en cada núcleo. Se puede usar [48, §2] con centro aditivo común en las dos piezas igual al de $\lfloor t/2\rfloor$, también en la altura reunida. Para ello [43, (11)–(12)] a alturas menores y la razón acotada entre las alturas de las piezas y la semialtura permiten [48, (3)] con constante fija. Se tienen [45] y [46] con ese centro provisional. Equivalentemente, [46, §1] en el par fijo de puntas da directamente un corte admisible en la ventana con fallo arbitrario, y [44, §§2 y 4] da la viabilidad y el análogo browniano. Los momentos crudos que se pierden en los fallos son a lo sumo polinómicos por las cuentas de marcas, el piso y las oscilaciones brownianas. Esta justificación es anterior a cualquier uso de los centros candidatos de $t=m$.

### 3. La inclinación

Para $|q|\le1$ fijo se tiene
$$
          \Psi_t^B(q)-\Psi_t^B(0)
                   =\tfrac14\tau(1-\tau)q^2+o(1).              \tag{3}
$$
En efecto en cualquier sucesión con $\tau\to\tau_0$ las dos piezas independientes convergen en los compactos fijos de sus argumentos a las hojas de Airy independientes por [DOV, Teo. 1.3], en las unidades de [28, (1)]. Los factores de cambio de escala convergen con $\tau$, acotados en ambos sentidos. Las esperanzas de los máximos en un compacto convergen por [48, (4)] y continuidad del máximo en norma uniforme.

Para pasar del compacto a la ventana entera, en $T\le |x|\le\min(2T,W)$, $T\ge32$, la diferencia de la suma de las parábolas con inclinación respecto del valor en $x=\tau z$ es
$$
            -\frac{(x-\tau z)^2}{\tau(1-\tau)}+q(x-\tau z)
                     \le -c T^2 .
$$
La parte positiva del exceso del máximo del anillo sobre ese testigo aleatorio tiene media a lo sumo $C_k T^{k\rho_0-2(k-1)}$ usando el momento de orden $k$ de los errores sobre las parábolas en [48, (4)]. Se suma en anillos diádicos con $k$ grande. La misma aproximación vale para las hojas por [43, §5]. Así se puede aplicar la cuenta de estacionariedad y completación del cuadrado de esa sección en la recta, lo que da (3) por subsucesiones.

Por (2) y (3) se obtiene [43, (8)] para $\Psi_t$, pues $C_*$ es fijo y $e_t\to0$ uniformemente. La convexidad de $\Psi_t$ da por [43, (10)]
$$
           \Psi_t(q)-\Psi_t(0)=o(e_t)
                    \qquad(|q|\le C_0 e_t)                     \tag{4}
$$
para cualquier $C_0$ fijo. Esta ganancia permite trabajar con $C_0$ proporcional a la constante inductiva sin trasladarla al siguiente paso.

### 4. Elección de la constante

En las notaciones de [43, (1)] tenemos
$$
        |w_t(V_i-V_j)/s_t|\le C A_0 C_* e_t
$$
por [43, (12)] entre las alturas menores, intercambiando $i,j$ si hace falta. El cociente de escalas es acotado. Las medias pedidas en [43, §4] para $t$ son (1) o las de (B) si $t<m$. La condición de suma cruda se verificó en §2. Con (2) en cero y (4) se sigue de [43, (9)]
$$
 \begin{split}
 |tU_t-iU_i-jU_j|&\le C_1 C_* e_t s_t,\\
 |tV_t-iV_i-jV_j|&\le C_1 C_* e_t\,t s_t/w_t.
 \end{split} \tag{5}
$$
En efecto se puede exigir que el módulo del error de (4) sea $\le e_t$ para $C_0=C A_0 C_*$, eligiendo $\ell$ después de las constantes. Así $C_1$ es independiente de $A_0,C_*$. Si $t\le m_b$ el lado izquierdo de ambas desigualdades es cero.

Aplicamos ahora [43, §3] a $tU_t$ y $tV_t$ por separado. Se cumple $m>m_b\ge12m_0$ para $\ell$ grande. Resulta [43, (11)] con constante $C_2 C_*$ a la altura actual. El mismo argumento a cada altura menor da esa cota con el mismo $C_2$ para todas ellas, por (5) en todo el rango y el caso exacto de la base. Es importante repetir esa conclusión antes de sumar en [43, (12)], pues sumar directamente las cotas de partida podría aumentar $A_0$. Finalmente la progresión de [43, §4] da (12) con constante $C_3 C_*$ ya que $\xi<1/3$. Se elige $A_0\ge\max(1,C_2,C_3)$, independiente de $C_*$. Las pendientes se conservan por el anidamiento de $J_t$. La prueba no requiere continuidad en $\lambda$ de los centros elegidos.

---

<a id="capitulo-51"></a>

## [51] Propagación de la prueba básica en ventanas grandes

Se propaga la comparación en el diámetro de los soportes en el régimen de [44]. Después de una sustitución quedan a los lados como máximo dos franjas puras. Usar una ventana proporcional al diámetro original permite controlar la pendiente de todas las trayectorias del flanco largo. En él se examina un conjunto de franjas terminales en tubos disjuntos. Las pruebas de intervalo se hacen antes de imponer la localización de las trayectorias.

### 1. Enunciado

Fijemos los parámetros de [44, §1], con
$$
   p=10000,\qquad 0<\rho_0\le\rho\le10^{-5},
                    \qquad h\ge 10^4 p .
$$
Se fijan $C_*,A_0$ como en [49]. Para $m_b<m\le\ell^\nu$, $\lambda\in J_m$ supongamos las cuatro pruebas de [39] en las alturas menores y [43, (11)–(12)] incluyendo la altura actual, con los dominios y las constantes de [49, §1]. No se supone (B) en la altura actual.

**Proposición.** Existe $R_0$ fijo según los parámetros y las constantes anteriores, tal que en la altura $m$ se cumple (B) con cota $e_m R^p$ para
$$
                         R_0\le R\le R_c .                      \tag{1}
$$
El resultado vale para $\ell$ suficientemente grande. Se entiende uniformidad en la altura, pendiente, entradas y umbral, y se pueden trasladar simultáneamente las dos coordenadas.

En lo que sigue una excepción de orden arbitrario en $R$ tiene probabilidad a lo sumo $C_A R^{-A}$ para cada $A$ fijo que se solicite. Las constantes y el umbral de $\ell$ pueden depender de $A$. La afirmación usa sólo un número finito de órdenes fijos. Las excepciones de orden arbitrario en $\ell$ tienen también esa propiedad en $R$.

### 2. Una sustitución con sus dos flancos

Trabajemos con ambos perfiles en $[-R,R]$. Partimos la altura $m$ en $k=\lceil R^{12}\rceil$ partes enteras de tamaños que difieren en a lo sumo uno. Para cualquier pieza de altura $d$, su fracción $\tau=d/m$ cumple
$$
     c R^{-12}\le\tau\le C R^{-12},\qquad
               d\ge c\ell^{1/20-12/10^6}\gg m_0.                \tag{2}
$$
Se cumplen [48, (1)] y sus demás condiciones. A cada franja real, reunida o separada, se le aplica el centro de $m$. Por [43, (12)] el cambio desde su propio centro cumple [48, (3)] con constante fija. En las piezas, las distancias básicas y fuertes, con el cambio aplicado sólo en la ley real, quedan acotadas respectivamente por
$$
          C e_m r^p,\qquad C e_m r^p(1+D/r^\rho)^{-h}
                 \quad (1\le r\le R_e,\ 0<D\le r^2).            \tag{3}
$$
En efecto se usa [39, (8)] como en [49, (1)]. Las cotas de una sola ley se tienen por [44]–[46], que admiten también el centro elegido. En las franjas de referencia se sustrae siempre la tangente común $\mathcal T$ de [43].

Por [48, §2] pasamos a los dos productos a tope $W$ con error $O_L(\ell^{-L})$ para cada $L$. Telescopamos con las piezas reales a izquierda y brownianas a derecha de la pieza que se varía. En cada término, también por [48, §2], se reúnen los factores a cada lado en un solo núcleo de la naturaleza correspondiente, omitiendo los lados vacíos. Por tanto quedan a lo sumo tres factores, con al menos un flanco de altura $\ge m/3$. La misma cota de error absoluto vale después de sumar estos costos, pues $k$ es a lo sumo una potencia fija de $\ell$.

Para cada sustitución en el producto reunido reducimos los cortes de $W$ a $T=8R$. El error en la diferencia de la prueba es $\le C e_m R^{-100}$, por (2)–(3) y [48, (7)–(8)] con $b\le3$. En efecto $\lambda_h>0$, el primer término pierde a lo sumo la potencia $R^{p-(2-\rho)h}$, y el segundo a lo sumo $R^{9p-(2-\rho_0)q}$ con $q$ arbitrariamente grande fijo. Es esencial hacer este paso para **la diferencia**.

En el término que queda pasemos a las unidades de la pieza variada, de altura $d$. Las dos variables de la pieza recorren
$$
       I=[-8R\tau^{-2/3},8R\tau^{-2/3}],\qquad
                         |I|\le C R^9.                          \tag{4}
$$
Si falta un flanco, su perfil inicial o final se prolonga por $-\infty$ en el resto. Tras condicionar en los exteriores se tienen perfiles $F,G$ sobre $I$ y un umbral en las unidades de la pieza. Tomemos $F$ el perfil que viene del flanco largo. Si está a la derecha, se invierte el orden de las filas, se refleja el tiempo y se intercambian las puntas con cambio de signo. La ley de los ambientes se conserva, las duraciones no cambian y las pruebas son invariantes. Así $F$ procede de una franja completa de altura $l\ge m/3$ de una u otra naturaleza, con perfil de entrada determinista en $[-R,R]$ en unidades del padre. Es real, acotado y semicontinuo superior. $G$ es independiente de esa franja, eventualmente con valores $-\infty$, con máximo real. Llamemos
$$
   H(x)=\max_{y\in I}\{G(y)-(x-y)^2\},\quad
   v=\max_{x\in I}\{F(x)+H(x)\},\qquad
   D=R^{1/20}.
$$
El conjunto de pares activos es
$$
     \mathcal A=\{(x,y)\in I^2:F(x)+G(y)-(x-y)^2\ge v-D\}.       \tag{5}
$$
A continuación se estudia sólo la probabilidad en los exteriores, sin muestrear la pieza variada.

### 3. Desplazamiento dentro de la pieza

Pongamos $\delta=1/200$. En el flanco largo examinemos sus últimas $L$ filas, con
$$
                 L=8d\quad\text{o}\quad L=\lceil d R^{3/4}\rceil .
$$
Para $R$ grande ambas longitudes son $\le l/2$. En cada corte se usa la coordenada física descontando el origen y $\lambda$ veces la posición en filas. Denotemos por $z$ la posición al comienzo de esas $L$ filas en unidades espaciales de $d$ y por $x$ la posición final en esas mismas unidades. Fuera de una excepción de orden arbitrario en $R$, para todas las puntas permitidas y todos los óptimos se tiene
$$
                  |z-x|\le R^{\delta/2}(L/d)^{2/3}.              \tag{6}
$$
Para probarlo tomemos unidades espaciales de $L$. El desplazamiento de la recta interpolante hasta el corte, medido desde la punta final, es $\le C R(L/m)^{1/3}$ por (4) en las unidades del padre y $l\ge m/3$. Es $o(1)$ por (2). Los errores sobre la recta se estiman con [46, (4)] en el flanco completo con radio $C R$ en unidades de $l$. En las unidades de $L$ dan $\le C Z' (R l/L)^\chi$ puesto que $L\gg d_{**}$ de [46]. Se puede tomar $\chi=10^{-5}$ y $Z'\le R^{1/1000}$ con la excepción señalada, pues $l/L\le C R^{12}$. Esto da (6). La viabilidad simultánea en todas las ventanas físicas empleadas debajo se incluye en los aciertos, con [44, §2]. En efecto las duraciones de cada banda estarán en un compacto de $(0,\infty)$ por $\lambda$ veces su altura. Las ventanas adicionales de argumentos a lo sumo $C R^9$ en unidades de cualquier banda utilizada son menores que $R_e$ por (1), y todas las alturas son $\ge m_0$.

Usemos $L=8d$ y el núcleo terminal en unidades de $d$, con los centros anteriores. Para todo $x,y\in I$ y $z$ a distancia $\le R^\delta$ de $I$, el peso de $z$ a $y$ difiere de $-(y-z)^2/8$ a lo sumo en $R^{1/100}$ fuera de otra excepción de orden arbitrario. En efecto en las unidades propias la ventana tiene diámetro $\le C R^9$, luego sirve [45, (2)] o [44, §4] con los cambios acotados de centro y $9\rho_0<1/100$. El mismo control vale para $x$.

Fijado $x$, elijamos una punta y un óptimo para $F(x)$. Conservemos la porción anterior a las últimas $8d$ filas y enviemos el tramo terminal desde su posición $z$ a $y$. El piso no interviene en los aciertos, y la aditividad de los centros y de los pesos crudos da por (6)
$$
        F(x)-F(y)\le (|x-y|+R^\delta)^2/8+2R^{1/100}.
$$
Para $(x,y)\in\mathcal A$ se tiene $|x-y|^2\le D+F(x)-F(y)$ por comparación con $(y,y)$. Absorbiendo el cuadrado se obtiene, para $R$ suficientemente grande,
$$
                       |x-y|\le R^{1/4}\quad((x,y)\in\mathcal A).
                                                                    \tag{7}
$$
Nada se exigió de las oscilaciones de $G$.

### 4. Un ensayo en varios intervalos

Sea ahora $L=\lceil d R^{3/4}\rceil$ y pongamos $S=R^{1/2}$, $a_L=(L/d)^{1/3}\asymp R^{1/4}$, $b_L=a_L^2\asymp S$. Tomemos una lista determinista de $n=\lfloor R^{1/10}\rfloor$ intervalos cerrados $J_i\subset I$ de longitud $10S$ con distancias mutuas $\ge R^{3/5}$. Entonces, salvo excepción de orden arbitrario,
$$
           \text{no todos los }\max_{J_i}(F+H)
                       \text{ pertenecen a }[v-D,v].             \tag{8}
$$
La probabilidad de excepción es uniforme en la lista, de modo que se podrá sumar sobre una familia polinómica.

Para probarlo ampliemos cada $J_i$ en $b_L R^\delta$ a cada lado para formar $J_i^+$. En la parte de $l-L$ filas anteriores del flanco, sea $F_0(z)$ el perfil obtenido desde la entrada original hasta la variable $z$ de (6), en unidades de $d$, para $z$ en esos intervalos ampliados. En la ley real se usa la versión con piso. Sea $D_L(z,x)$ el último núcleo de $L$ filas, en las mismas unidades de espacio y altura y con los mismos coeficientes de centro crudo que el flanco. Definimos ensayos
$$
      Y_i=\max_{z\in J_i^+,\,x\in J_i}
                          \{F_0(z)+D_L(z,x)+H(x)\}.
$$
Fuera de las excepciones de (6) y de viabilidad, $Y_i=\max_{J_i}(F+H)$ simultáneamente. En una dirección basta concatenar y en la otra se usa (6) en el óptimo de $F(x)$, sin exigir una cota especial al óptimo de $F_0$.

En las unidades de $L$ los rectángulos $J_i^+\times J_i$ tienen proyecciones dentro de intervalos respectivos de longitud $\le C R^\delta$ y huecos mutuos de tamaño $\ge c R^{1/10}$ en ambos lados. Por [46, §5] en cualquiera de las dos naturalezas se pueden acoplar las restricciones del último núcleo en todos ellos con las de copias independientes salvo excepción de orden arbitrario. Se usa la construcción simultánea por tubos y se suman $n$ probabilidades. La ventana total tiene longitud $\le C R^9$ y los rectángulos son deterministas. El acoplamiento se realiza independientemente de $(F_0,G)$. Sea $Y_i'$ el ensayo obtenido con la copia correspondiente. Hasta aquí sólo se han apartado probabilidades de fallo. En particular **no** se condiciona en ningún acierto.

Dado $(F_0,G)$, los $Y_i'$ son independientes. Para cada uno, al dividir por $a_L$, hay una prueba en el núcleo propio de $L$ con perfiles independientes de ese núcleo y de diámetros conjuntos $\le C R^\delta$, tras el cambio de coordenadas. Los cambios afines de centro, de haberlos, se incorporan en los perfiles. Un intervalo de longitud $2D$ para $Y_i'$ tiene longitud $\le C R^{-1/5}$ en esas unidades. Escribamos $u=C' R^{-1/5}$ con $C'$ mayor que esa constante. Por [38, (1)] para la referencia y, en la ley real, por (B) en la altura $L$ y [29, (4)], se tiene
$$
 \sup_b\Pr\{Y'_i\in[b,b+2D]\mid F_0,G\}
 \le C R^{2\delta}(\log R)^C u^{2/5}
                    + C e_L(C R^\delta)^p/u \le 1/2             \tag{9}
$$
para $R$ suficientemente grande. Para la transferencia se aplican las desigualdades de comparación de colas en ambos sentidos con margen $u$, ampliando el intervalo, si es cerrado, a longitud $\le5u$. [38] admite esa ampliación, pues $L$ crece más que las potencias fijas del logaritmo de $R$, y las subcajas de lado uno requeridas tienen separaciones de centros $\le C R^\delta=o(L^{1/3})$. Se usó $2\delta<2/25$ y $e_L\le\ell^{-1/1000}\le R^{-1000}$ con $\delta p=50$.

El evento de que todos los $Y'_i$ estén en algún intervalo común de longitud $D$ exige $|Y'_i-Y'_1|\le D$ para $i>1$. Condicionando además en $Y'_1$, (9) le da probabilidad $\le 2^{1-n}$. Esto resuelve la dependencia del nivel aleatorio $v$ en (8). Reuniendo las excepciones se prueba (8).

### 5. Cubierta y fin de la prueba

Partamos $I$ en celdas cerradas consecutivas de longitud $S$, truncando la última. Se llaman activas las que contienen alguna primera coordenada de un par de (5). Se agrupan en orden las celdas activas, iniciando un grupo nuevo cuando la diferencia de índices respecto de la anterior activa supera cuatro. Salvo excepción de orden arbitrario todos los grupos tienen diámetro $\le R^{3/4}$. En efecto, de lo contrario, a partir de la primera celda del grupo se puede elegir una lista como en §4 dentro de su envolvente. Basta comenzar una celda después del inicio y usar distancias entre inicios $2R^{3/5}$, pues $2nR^{3/5}+11S<R^{3/4}$ para $R$ grande. Todo intervalo elegido contiene una celda activa completa por la regla de agrupamiento. Se contradice (8) fuera de las excepciones, sumadas sobre a lo sumo $C R^9$ inicios deterministas posibles. La última celda incompleta no es necesaria en esta elección.

Por cada grupo usemos como intervalo de primeras coordenadas la envolvente de sus celdas y para las segundas la misma envolvente ampliada en $R^{1/4}$ por ambos lados, intersecada con $I$. Por (7) y la construcción hemos cubierto $\mathcal A$, con huecos de al menos $\sqrt D$ en ambas coordenadas y diámetros conjuntos por grupo $\le C R^{3/4}$. Se aplica [42, (1)] a la pieza variada con sus dos perfiles condicionados. Por (3)–(4) el costo en las unidades de $d$ es
$$
     \le C e_m R^9\left(
         R^{9p-(1/20-9\rho)h} + R^{3p/4}\right).                 \tag{10}
$$
En todas las excepciones se usa directamente (B) de (3) sobre $I$, con costo en esperanza $\le C_A e_m R^{9p-A}$. Sólo se usaron sucesos exteriores a la pieza. La multiplicación por $\tau^{1/3}\le1$ devuelve las unidades del padre.

El primer exponente dentro del paréntesis en (10) es negativo por las elecciones de §1. Sumando los $k$ términos y los costos de §2 resulta para la prueba de altura $m$
$$
       |\Delta(M-b)_+|
         \le C e_m\big(R^{21+3p/4}+R^{-88}\big)+O_L(\ell^{-L})
$$
tomando $A>9p+100$. Esto vale también para el umbral de media. Como $21+3p/4<p$, se elige primero $R_0$ grande y después $\ell$ grande, usando $e_m\ge\ell^{-1/500}$. Se obtiene (1).

Por sí sola la proposición no da la distancia en el compacto restante $1\le R\le R_0$. Su prueba permite elegir $R_0$ antes de cualquier subdivisión o calibración que se use para ese compacto.

---

<a id="capitulo-52"></a>

## [52] Productos con proporciones fijas y sustitución junto a un flanco largo

Reglas para el paso inductivo [54]. Incluyen el error de expansión con restricciones de corte crecientes y una cota de una sola sustitución uniforme al hacer pequeña después su proporción de filas.

### 1. Convenciones

Se trabaja con las escalas de [44], con $m>m_b$ la altura del paso inductivo actual, $\lambda\in J_m$, y las hipótesis de [49, §1] sólo a las alturas menores. Fijemos los exponentes de [51] y
$$
        0<\alpha<1/(48p),\qquad
        \rho<\alpha/6,\qquad h\ge20(p+2)/\alpha .
$$
Siempre admitimos los momentos de orden fijo suficientemente grande de [44]–[46]. Las pruebas y los acoplamientos de una sola ley de [39, §2] se toman con $H_*\ge2h+4$. Fijemos $R_0\ge2$. El producto será de altura $t\le m$ con una lista de $b$ factores de tamaños $d_i\in[m_0,m)$, $\tau_i=d_i/t$, en [48, (1)–(2)]. Las fracciones tienen límites positivos al hacer crecer $\ell$, mientras no se indique un paso posterior al límite en esas fracciones. También se pueden tomar en un compacto de fracciones positivas por subsucesiones. Las dos entradas exteriores son deterministas de [29], en $[-R_0,R_0]$ en unidades de $t$, posiblemente variables, al igual que el umbral $z$, que puede ser $-\infty$.

Cada factor se toma de ley $P_i$ o $Q_i$ de [44, (3)], con el cambio de centro siguiente en la ley real. Fijados dos coeficientes deterministas $A_i',B_i'$ en lugar de $A_{d_i},B_{d_i}$, sean en sus unidades
$$
      J_i=\frac{d_i|A_{d_i}-A_i'|+w_{d_i}|B_{d_i}-B_i'|}{s_{d_i}},
                    \qquad E_i=e_{d_i}+J_i .
$$
Llamamos $Q_i'$ a la nueva ley. Suponemos $J_i\le A e_{d_i}$ con $A$ fijo antes de $\ell$, que podrá depender de los demás parámetros, incluidas las proporciones de filas. Para el par $Q_i',P_i$ se tienen las pruebas de [39] hasta $R_e$ con tamaño $C E_i$ y constante fuerte fija, sin dependencia de $A$ en esas dos constantes. Es la aplicación de [39, (8)] a la función afín de norma $\le J_i r$ sobre un intervalo de longitud $r\ge1$. Se usa $J_i R_e=o(1)$ y $\rho_0\le\rho$, como en [49, §2]. Las cotas de una sola ley se conservan con constantes uniformes.

Escribimos $L_i(T)$ para la diferencia de esperanzas de $\Phi_z$ del máximo, con todos los cortes en $[-T,T]$, cambiando el factor $i$ de $P_i$ a $Q_i'$ y dejando las leyes exteriores iguales. Se aplican [48, (7)–(10)] con $e=E_i$, $B_1,B_2$ acotados por constantes independientes de $A$. En particular si $b$ está acotado por $b_0$ entonces
$$
               |L_i(W)|\le C E_i\,\tau_i^{(1-2p)/3}.             \tag{1}
$$
Basta cortar a $8R_0$ por [48, (7)–(8)] y allí usar (B) en la pieza $i$ con diámetro $16R_0\tau_i^{-2/3}$, condicionando en las demás. La constante de (1) depende de $b_0,R_0$ y de los parámetros generales, sin requerir una cota inferior fija sobre las fracciones en su valor. El umbral para $\ell$ sí puede depender de ellas.

### 2. Expansión con separadores libres

Supongamos una serie de posiciones que se varían, separadas cada dos consecutivas por una franja de referencia independiente no vacía con proporción de límite positivo. Se utilizan sólo factores de referencia en las demás posiciones. Denotemos por $\mathcal D(T)$ la diferencia de pruebas entre el producto con todas esas posiciones de ley $Q_i'$ y el de referencia, y ahora por $L_i(T)$ las sustituciones individuales con **todos** los demás factores de referencia. Entonces al tope $W$ de [48],
$$
              \mathcal D(W)-\sum_i L_i(W)=o(e_m).                \tag{2}
$$
La suma se restringe a las posiciones que se varían. La afirmación es para la lista y parámetros fijos antes del paso a $\ell$ grande. Se supone que inmediatamente después de cada posición variada salvo la última hay un separador de referencia.

En efecto, a tope fijo $T\ge8R_0$, las distancias $d_i$ de [29, (5)–(6)] (allí son seminormas, aquí las designamos por $\delta_i$ para distinguirlas de las alturas) satisfacen
$$
           \delta_i\le C E_i\, \tau_i^{(1-2p)/3}(2T)^p
                         \le C_{T,A,\{\tau_j\}} e_m .
$$
Se toman los intervalos comunes de cortes y las dos ventanas exteriores compactas en las unidades de $t$. El cambio en las coordenadas y alturas del separador es por $\tau^{2/3},\tau^{1/3}$, con $\tau$ su fracción, por lo que se está en [29, §2] con el escalamiento de [28]. Los números de filas de los separadores tienden a infinito. La referencia en cada posición que cambia tiene norma tensa por [44, §4]. Así los factores $\omega_i$ de [29, (6)] son $o(1)$ y el error de (2) a tope fijo es $o(e_m)$.

Para pasar a $W$ se telescopa $\mathcal D$ coherentemente a ambos topes, con una posición variada por vez, y se procede igualmente con los $L_i$ de referencia. Por [48, (7)–(8)] la diferencia entre los errores de la expansión a ambos topes, dividida por $e_m$, tiene límite superior acotado por
$$
            C_{A,b,\{\tau_j\}}\big(T^{p-(2-\rho)h}
                                      + T^{p-(2-\rho_0)q}\big),
$$
con $q$ suficientemente grande. Se hace $T\to\infty$ y resulta (2). No se exige una estimación en variación total de las transiciones en el intervalo creciente. Tampoco se usa la expansión para estimar el costo de cambiar los separadores reales por los libres.

### 3. Sustitución junto a un flanco que llega a un extremo

Supongamos $b\le b_0$ y que el factor que se cambia, de fracción $\tau=\tau_i$ con límite $\tau^0$, tiene a un lado un solo factor hasta la punta del producto, de fracción $\gamma$ de límite $\gamma^0\ge c_0>0$. Puede ser de referencia o real con el cambio de centro de §1. Al otro lado se permiten cualesquiera factores de §1, o ninguno. Supongamos que en el límite la fracción mínima de la lista es $\ge c_0\tau^0$. Uniformemente en estos datos, para $\tau^0$ suficientemente pequeño,
$$
          \limsup_{\ell\to\infty}\frac{|L_i(W)|}{E_i}
                                    \le C(\tau^0)^{1/4}.         \tag{3}
$$
Tanto la constante como el umbral de pequeñez para $\tau^0$ dependen de $c_0,b_0,R_0$ y los parámetros generales. No dependen de $A$ ni de las fracciones de la lista. El orden es primero el límite superior en $\ell$ para fracciones de límite positivo, después la comparación en $\tau^0$.

En efecto pongamos $M=(\gamma^0/\tau^0)^{1/3}$, $T=(\log(2+M))^4$ y tomemos $M$ suficientemente grande para $T\ge8R_0$. En [48, (7), (10)] podemos tomar $\kappa\le C_{c_0} M^3$ en el límite superior. Se verifican las hipótesis para (10) a todas las alturas de los factores exteriores por (B) a alturas menores y los cambios de centro de §1. Las colas al restringir de $W$ a $T$, después de dividir por $E_i$ y en límite superior, cuestan
$$
 C\left((\tau^0)^{\lambda_h} T^{p-(2-\rho)h}
     +(\tau^0)^{(1-2p)/3}(1+C_{c_0} M^3)^2 e^{-c T^2}\right)
                                                     \le C M^{-2}.
$$
Las potencias fijas del polilogaritmo no afectan a la segunda comparación.

Denotemos ahora por $F$ el perfil que viene del flanco único de altura $\gamma t$, y por $G$ el otro, en las unidades de la pieza de altura $\tau t$. Ambos son independientes entre sí y de la pieza. Se puede trabajar en
$$
       I=[-T\tau^{-2/3},T\tau^{-2/3}]
$$
en esas unidades, prolongando la entrada por $-\infty$ si está en la punta sin factores. El diámetro de $I$ es $\le K M^2$ con $K$ polilogarítmico en $M$ y constantes según $c_0$. Las ventanas de entrada y salida en unidades del flanco están en un intervalo de tamaño $\le C_{c_0}T$, ya que en las unidades de $t$ esas coordenadas están entre $-T$ y $T$. Si es real se aplica [47, (2)] al perfil completo en tal compacto fijo antes de crecer $\ell$, e igualmente al leer al revés. En las unidades de la pieza, el error sigue tendiendo a cero en probabilidad, pues el cociente de las escalas de altura tiende al número fijo $M$. El cambio de centro en el flanco se admite por [47, §3]. El acoplamiento se toma independiente de los otros factores. Si el flanco es libre se usa directamente su perfil.

Para ese perfil de referencia, [30, (1)–(3)] proporciona el encierro de incrementos e independencia exigidos por [42, (2)], en la orientación correspondiente. En efecto si $M_\ell=(\gamma/\tau)^{1/3}$, el cambio de variables en el perfil de referencia tiene forma $M_\ell H_0(x/M_\ell^2)$, con la entrada en las unidades del flanco. La varianza se conserva y las derivas se dividen por $M_\ell\sim M$. El tamaño de las ventanas y el cociente de los factores se absorben en el polilogaritmo y en constantes según $c_0$. Por [42, (4) y §6] para el par **ya trasladado** $Q_i',P_i$, de tamaño $C E_i$, el costo en las unidades de la pieza al promediar el valor absoluto de la diferencia condicional en $F,G$ es
$$
                  \le C E_i M^{6p\alpha+o(1)}+o_M(E_i).
$$
Aquí el primer $o(1)$ es al crecer $M$, y el segundo error es relativo a $E_i$ al crecer $\ell$ con $M$ y las fracciones límites fijos. El primer término usa constantes uniformes por §1, incluso si $J_i/e_{d_i}$ crece al cambiar $M$ después. Basta en los errores del acoplamiento de [47] la cota condicional (B) de tamaño $C E_i M^{3p}$ con $M$ fijo. La lectura desde la derecha está permitida por [42, §5].

Como $6p\alpha<1/4$, al volver a las unidades de $t$ se paga a lo sumo $C (\tau^0)^{1/3} M^{1/4}$ en límite superior relativo a $E_i$, que es $\le C(\tau^0)^{1/4}$. Esto y la cota de las colas prueban (3). En esta prueba el desplazamiento de centro se pagó dentro de las cuatro pruebas locales mediante [39, (8)], lo que evita una pérdida de diámetro en el cálculo final.

La hipótesis de una única franja hasta una punta permite usar un perfil **completo** de franja en [47]. Se puede obtener reuniendo factores en $W$ por [48, §2] si sus leyes y sus centros crudos lo permiten. No es lícito reunirlos por la misma razón en una ventana de cortes fija.

---

<a id="capitulo-53"></a>

## [53] Calibración común y sustituciones interiores

Aplicación de [36] y [41] con las leyes concretas de [44]. El mismo ajuste sirve en productos de distintos números de piezas. Los factores a ambos lados de la posición variada serán referencias completas.

### 1. Datos

Se conservan las hipótesis de [52, §1] y se exige
$$
     \eta=\xi/(10^4 p),\quad \sigma=\eta,\quad
      0<\rho<\sigma/10,\quad h\ge100(p+10)/\sigma.
$$
Para el modelo de [34] usamos el exponente de crecimiento $p$ y el umbral $\delta>0$ fijo suficientemente pequeño como en [41]. Sea $n$ un entero suficientemente grande, fijo antes de $\ell$. Se elige una altura $m_0\le u<m$, que usaremos como altura común de las piezas principales. Se mantiene $\lambda\in J_m$, donde $m$ es la altura actual de la inducción, y $m_b<m\le\ell^\nu$. Pongamos
$$
                  \epsilon=n^{-\eta},\qquad L=\epsilon^{-2}.
$$
El umbral de $\ell$ puede depender de $n$ y de los demás parámetros fijados. No se requieren estimaciones cuando $n$ crece con $\ell$.

**Ajuste.** Hay coeficientes reales deterministas $a,b$ tales que en las unidades de $u$ se pueda usar
$$
     Q'_u(x,y)=Q_{u,\lambda}(x,y)+a+b(y-x),\qquad
      |a|\le C e_u\epsilon^{-2p},\quad
      |b|\le C e_u\epsilon^{-2p-1},                              \tag{1}
$$
con el ajuste de [34, (6)] en las celdas de [41, (3)]. La constante $C$ no depende de $n$. En particular se obtienen coeficientes de centro crudo
$$
        A_*=A_u-a\,s_u/u,\qquad B_*=B_u-b\,s_u/w_u                \tag{2}
$$
que dependen sólo de las leyes y parámetros fijados en el ajuste, sin dependencia de los perfiles ni de la posición que vaya a cambiarse.

**Estimación interior.** Sea $c_0>0$ fijo y sea $r$ entero con
$$
           n^{10\eta}\le r\le n,\qquad r\le t/u\le2r,\quad t\le m.
$$
En un producto de altura $t$ con **tres** factores, tomemos el del medio de altura $u$, y a ambos lados factores de referencia de altura al menos $c_0t$. Usamos los perfiles en $[-R_0,R_0]$ de [52]. Para el cambio de la pieza central de $P_u$ a $Q'_u$ al tope $W$ se tiene
$$
        \limsup_{\ell\to\infty}\frac{|L_{\rm int}(W)|}{e_u}
              \le C_{c_0}\log^{C_{c_0}}(2+r)
                          \epsilon^{-4p-3}r^{-1}.                \tag{3}
$$
Las constantes pueden depender de $R_0$ y de los parámetros generales, pero no de $n,r$ ni de las proporciones de altura dentro de los rangos fijados. El umbral inicial de $n$ puede depender de $c_0$. La afirmación es para todas las posiciones y alturas pertinentes con la misma ley de la pieza. Los perfiles y el umbral de la prueba se fijan antes de revelar los factores.

### 2. Sistemas de leyes de las celdas

Para cada entero $l\ge1$ con $lL\le R_e$ tomemos en $[0,l]^2$ las leyes de
$$
                \epsilon K(Lx,Ly),\quad K=P_u,Q_{u,\lambda}.
$$
Por [44, §2] están bien definidas, son reales acotadas muestra a muestra y tienen las condiciones de medibilidad e integrabilidad de [34]. La invariancia por traslación simultánea permite usarlas también para intervalos con otro origen. Para $lL>R_e$ elijamos **en ambos sistemas** la ley de la hoja escalada $\mathcal S_\epsilon$ de [36, §2] restringida a ese cuadrado. En [34] no se pide consistencia entre longitudes. Las longitudes especiales no se usarán como restricciones del núcleo verdadero en la ventana de inserción.

La cota de [34, (1)] vale incluso con lado derecho $d l^p$, $d=e_u\epsilon^{1-2p}$, por (B) en $u$ al multiplicar las alturas por $\epsilon$. Para cada lista finita fijada según $\epsilon$ en [36, §6], la proximidad del sistema real a la hoja escalada en las mismas pruebas tiende a cero. Para la referencia es consecuencia de [DOV, Teo. 1.3] en el compacto fijo $[0,lL]^2$, en el acoplamiento con momentos, pues el error en esperanza es a lo sumo $\epsilon$ por la esperanza de la norma uniforme de la diferencia. Para la ley real se suma $d l^p\to0$. Esto vale uniformemente para $u\ge m_0$ y para $\lambda$ bajo consideración. Sólo hace falta una lista finita, aunque pueda depender de $n$.

[36, (10)] con $n$ suficientemente grande para la pequeñez de $\epsilon$ y luego $\ell$ suficientemente grande da en las unidades de la celda un traslado $a_c+b_c(y-x)$ del sistema real con
$$
                 |a_c|\le C d,\qquad |b_c|\le C \epsilon^{-3}d .
$$
Por [36, §1] la diferencia de los escalares de (1) de esa nota es [34, (5)] con su orden de productos, así que las dos igualdades de la calibración son [34, (6)]. Se traslada el sistema real en **todas** las longitudes, incluidas las auxiliares. Al volver a las unidades de $u$ se tiene $a=a_c/\epsilon$, $b=b_c/(\epsilon L)=\epsilon b_c$, de donde (1). En las leyes auxiliares el costo adicional de cada prueba en unidades de celda es $\le |a_c|+l|b_c|$, absorbible por $C e_u\epsilon^{-2p-1}\epsilon^{1-2p}l^p$ al ser $p\ge1$ y $\epsilon\le1$. Esto da la condición para las duraciones largas de [41, §1] después del ajuste. Las leyes en las ventanas verdaderas admiten [52, §1] con $J_u\le C e_u\epsilon^{-2p-1}$. Se ha elegido el tamaño de celda sin conocer el producto concreto de (3).

### 3. Restricción de los dos cortes e inserción

Escribamos $N=r^{1/3}$, $\tau=u/t$ y $b_1,b_2$ para las raíces cúbicas de las alturas de los flancos divididas por $u$ antes de extraer la raíz. Se tiene
$$
      c_0^{1/3}N\le b_i\le 2^{1/3}N,\qquad
          (2r)^{-1}\le\tau\le r^{-1},\quad
                 N^{-1/2}\le\epsilon\le N^{-\sigma}.
$$
Para la primera desigualdad de $\epsilon$ basta $r\ge n^{6\eta}$ y para la segunda se usa $N\le n$, $\sigma=\eta$. En las unidades de $u$ los perfiles de los flancos son $b_i H_i(\cdot/b_i^2)$ en la orientación correspondiente, con los datos de entrada en compactos fijos de tamaño según $c_0,R_0$ en sus unidades. Para el flanco derecho se entiende $H_2$ como función de su entrada desde la izquierda con los datos aplicados por la derecha, como en [31, §1]. Las dos franjas son independientes y la pieza central es independiente de ambas.

Fijemos $T_0=\log^B(2+N)$ con $B$ suficientemente grande fijo. En unidades de $u$ tomemos el intervalo $I=[-U,U]$ con
$$
             U=L\left\lceil T_0\tau^{-2/3}/L\right\rceil.
$$
La ventana correspondiente en unidades de $t$ tiene radio $T'=U\tau^{2/3}$ entre $T_0$ y $2T_0$ ya que $L\le N$. Para $n$ suficientemente grande se tiene $T_0\ge8R_0$ y para $\ell$ suficientemente grande, $2U\le R_e$, $2T_0<W$. Se puede sustituir $W$ por $T'$ con costo en límite superior dividido por $e_u$ a lo sumo
$$
 C_{c_0}\epsilon^{-2p-1}\left(
     r^{-\lambda_h} T_0^{p-(2-\rho)h}
           +r^{(2p-1)/3}(1+r)^2 e^{-c T_0^2}\right).
                                                                    \tag{4}
$$
En efecto se usa [48, (7), (10)] desde el tope **fijo** $T_0$ hasta $W$ y (7), (9) para el paso parcial desde $T_0$ hasta $T'$. En ese paso se puede usar el mismo fallo que en $[T_0,2T_0]$. En ambas aplicaciones se toma la distancia de §2 y hay tres factores con $\kappa\le C_{c_0}r$. El polinomio fijo extra en $T_0$ se absorbió en el exponencial. Se puede pasar a subsucesiones para los límites de las fracciones. (4) está acotado por $C_{c_0}\epsilon^{-2p-1}r^{-2}$.

En $I$ se verifican las condiciones de [41, §1]. Su longitud es a lo sumo $C T_0 N^2$, con puntas en $L\mathbb Z$. Verifiquemos el margen de [41, (2)]. La suma de los perfiles de los dos flancos en cero es al menos la suma de los máximos de sus entradas en unidades de $u$ menos $C N(1+E)$ si los errores sobre las parábolas en las dos ventanas, en sus unidades propias, tienen norma $\le E$. En las bandas a distancia $\le3N^2$ de las puntas, las coordenadas en las franjas propias tienen módulo $\ge c T_0$ y los soportes de entrada están en compactos fijos. Por tanto la misma suma de caras es a lo sumo la suma de los máximos de entrada menos $c N T_0^2$ más $C N E$. Las constantes admiten dependencia de $c_0,R_0$. Tomamos $E$ una fracción suficientemente pequeña de $T_0^2$. Por [DOV, Prop. 10.6] para las dos hojas y [DOV, Teo. 1.3] para la aproximación en cada compacto fijado antes de crecer $\ell$, el fallo es $\le N^{-100(p+10)}$ para $B$ y $N$ grandes y luego alturas suficientemente grandes. Para la uniformidad basta abarcar las ventanas en un compacto común de radio $C_{c_0,R_0} T_0$ y reservar una holgura de uno para la aproximación. El margen resultante domina $2/\epsilon$ ya que $1/\epsilon\le\sqrt N$. Las referencias son a [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7).

Por [41, (10)] la sustitución con los dos cortes restringidos a $I$ cuesta, en unidades de altura de $u$,
$$
               C_{c_0}\log^{C_{c_0}}(2+N)
                     e_u\epsilon^{-4p-3}N^{-2}.
$$
El umbral se ha transformado determinísticamente a esas unidades. Las entradas de esta aplicación eran fijas antes del muestreo, incluida la elección del intervalo de prueba. La estimación es del módulo **después** de promediar las dos caras. Multiplicamos por $\tau^{1/3}\le N^{-1}$ y agregamos (4), obteniendo (3). El traslado afín es el mismo de §2 en todos los usos, puesto que [41, §5] sólo requiere las dos anulaciones con las leyes de celda y sus cotas de tamaño, sin otra modificación según los flancos.

---

<a id="capitulo-54"></a>

## [54] El paso inductivo en un compacto fijo

Se combinan las sustituciones de [52]–[53] sobre los subproductos de una subdivisión. La recurrencia para los centros de los dos bloques extremos utiliza sólo dos medias de cada franja. Para los subproductos pequeños basta la comparación previa de centros en unidades de una pieza.

### 1. Proposición

Se usan las hipótesis de [52, §1] y [53, §1], en particular las cuatro pruebas de [39] y [43, (11)–(12)] en las alturas menores, con sus intervalos completos de pendientes. Fijemos $R_0\ge2$ y $m_b<m\le \ell^\nu$. Para cada $\lambda\in J_m$ se pueden elegir coeficientes deterministas $A_*,B_*$ tales que el núcleo $Q_m^*$ de [44, (3)] con estos coeficientes satisface
$$
      \sup_{f,g,z}
      \big|\mathbb E\Phi_z(f\star Q_m^*\star g)
                 -\mathbb E\Phi_z(f\star P_m\star g)\big|
                                                  \le e_m/2 ,    \tag{1}
$$
con soportes en $[-R_0,R_0]$ y las convenciones de [48, §1], para $\ell$ suficientemente grande. La afirmación es uniforme en $m,\lambda$ bajo las hipótesis. Da (B) para $1\le R\le R_0$, por traslación simultánea. No se usa (B) ni la comparación de centros en $m$.

Sean $0<\theta<1/8$, $n$ entero grande y $0<\omega<1/2$, fijados **en ese orden**, antes de hacer crecer $\ell$. Tomemos
$$
        u=\left\lfloor m/(n+(n-1)\omega)\right\rfloor .
$$
Dividamos $m$ en $n$ piezas principales de tamaño $u$, con un separador entre cada dos consecutivas. Los $n-1$ separadores reparten $m-nu$ con tamaños $v_j$ que difieren a lo sumo en uno, de modo que $v_j=\omega u+O(1)$ y $v_j/u\to\omega$ uniformemente cuando $\ell\to\infty$. Todas las alturas son $\ge m_0$ para $\ell$ suficientemente grande, por $m>m_b$. Se toman $A_*,B_*$ según [53, (2)] en $u$ con $\epsilon=n^{-\eta}$. Esta elección se usa en todas las franjas reales de la prueba, incluidos los separadores. En las de referencia se usa la tangente de [43, (1)]. En cada naturaleza la suma de los centros es aditiva.

Sea $I$ un intervalo de índices de las piezas principales. El subproducto de $I$ consta de sus $r=|I|$ piezas y sólo los separadores **entre** ellas. Denotamos por $t=t(I)$ su altura, $r u\le t\le 2r u$. Sea $D(I)$ el supremo de (1) para la franja completa de altura $t$ en sus unidades, siempre con $A_*,B_*$. Para $m_0\le d<m$ sea
$$
                   J(d)=\frac{d|A_d-A_*|+w_d|B_d-B_*|}{s_d}.
$$
Para todo subproducto propio, por (B) a la altura $t$ en su centro y las pruebas de $D(I)$ en los dos puntos $(0,0)$ y $(0,1)$ con umbral $-\infty$,
$$
                         J(t)\le 3(e_t+D(I)).                    \tag{2}
$$
En efecto el término constante y su suma con el lineal tienen módulo $\le e_t+D(I)$, lo que controla el lineal por el doble.

### 2. Cotas iniciales

Con constantes independientes de $n,\theta,\omega$, se tiene
$$
 \begin{split}
 J(d)&\le C (d/u)^{2/3}\epsilon^{-2p-1}e_u
                                  \qquad(u\le d<m),\\
 J(d)&\le C\epsilon^{-2p-1}e_d     \qquad(m_0\le d\le u).
 \end{split}                                                     \tag{3}
$$
La primera usa [43, (12)] para $u,d$ junto a [53, (1)], y pasa de las unidades de $u$ a las de $d$ con factores $(d/u)^{2/3},(d/u)^{1/3}$. En la segunda se usa [43, (12)] para $d,u$ y para el ajuste de $u$ se aplica $(d/u)^{1/3}e_u\le e_d$ porque $\xi<1/3$. Esto evita una potencia negativa de $\omega$ al cambiar el centro en los separadores.

Por tanto [48] y [52] se pueden aplicar con una constante $A$ finita según $n$ a los factores y a cualquier subfranja reunida de altura menor que $m$. Al reunir toda la altura se compara $A_*,B_*$ al centro provisional de [45, (1)] por la primera cota de (3) con $d=\lfloor m/2\rfloor$, y el cambio de unidades de razón acotada. En las unidades de $m$ el costo es $O_n(e_m)$, con $e_m R_e=o(1)$. En el lado izquierdo de [44, (7)] el costo adicional es $O_n(e_m m^{-1/3})=o(\ell^{-1/200})$ por $m>m_b$. Para el centro provisional ya se tiene (7) de [44] por [43, (12)] desde $m_0$. Esto da [48, (3)] en esa variante y permite las cotas [45]–[46] en $m$ con ese centro. Las probabilidades y momentos de una sola ley pueden usarse con constantes fijas haciendo crecer $\ell$ después de $n,\omega$.

Para $r<n^{10\eta}$, (3) basta para la recurrencia. En efecto, usando $e_u/e_m\le n^{-\xi}$,
$$
        \max_{I:\, r<n^{10\eta}} J(t(I))/e_m
           \le C n^{-\xi+(2p+1+20/3)\eta}.                      \tag{4}
$$
En particular es $\le1$ con $n$ grande. Este argumento evita aplicar en subproductos pequeños una estimación de borde que exigiría ambos bloques extremos no vacíos.

### 3. Separadores

Fijemos ahora $I$ con $r\ge n^{10\eta}$, incluidos los casos $r=n$. Sean $I_-,I_+$ los dos subintervalos extremos de $I$ de $r'=\lfloor\theta r\rfloor$ índices cada uno. Hacemos $n$ tan grande que $\theta r\ge2$. Dejamos en cada extremo un único factor, la franja completa de altura $t(I_\pm)$, y conservamos por separado las piezas principales centrales y los separadores que no son internos de esos dos bloques. Así cada dos factores principales sucesivos, incluidos los bloques extremos, tienen entre ellos un separador. Cada bloque extremo tiene fracción de altura en $[\theta/4,2\theta]$.

Para la diferencia de $D(I)$ a perfiles y umbral fijos podemos usar esos productos al tope $W$, con todas las leyes reales en el primero y todas de referencia en el segundo. Por [48, §2] el error es menor que cualquier potencia de $\ell^{-1}$ fijada. Se conservan los topes en las operaciones de este apartado.

En el primer producto cambiemos **sólo los separadores expuestos**, de izquierda a derecha, a franjas de referencia. En cada diferencia entre dos pasos, todo el tramo a la derecha del separador variado es real, de altura al menos $t(I_+)$ y menor que $m$. Se lo puede reunir en un solo factor con los centros comunes $A_*,B_*$ por [48, §2], en ambos términos de esa diferencia. Las leyes a la izquierda se conservan en sus posiciones, incluso si allí ya conviven las dos naturalezas.
Podemos aplicar [52, (3)] con $b_0=2n$ y $c_0=\theta/4$. En efecto el límite de la fracción de cada separador es $\omega/(r+(r-1)\omega)$ y ninguna fracción límite es menor. Se elige $\omega$ suficientemente pequeño según $\theta,n$. Por (3), $E_i=e_{v_j}+J(v_j)\le C\epsilon^{-2p-1}e_u$ en cada cambio. El costo total de esta etapa, en límite superior después de dividir por $e_m$, es a lo sumo
$$
                            C_{\theta,n}\omega^{1/4}.            \tag{5}
$$
Aquí y abajo se permite en las constantes la dependencia de $R_0$ y de los parámetros fijados antes de $\theta$. Ninguna otra dependencia de $\omega$ interviene en la constante de (5).

### 4. Expansión y dos clases de posiciones

Después de dichos cambios se usa [52, (2)] con los bloques extremos y las piezas principales interiores como posiciones variadas, separados por los factores libres. Resulta salvo $o(e_m)$ la suma de las sustituciones individuales, todas con los demás factores de referencia. En cada una se reúnen de nuevo los flancos completos al tope $W$, ahora ambos de referencia donde existen. Los errores de reunión son $o(e_m)$ por [48, §2]. Los $o(e_m)$ permiten dependencia de $\theta,n,\omega$ fijos.

Para cada pieza principal interior los dos flancos reunidos tienen alturas al menos $\theta t/4$. [53, (3)] con $c_0=\theta/4$ aplica al ensayo de esa posición con la misma elección (1) de [53]. La suma sobre a lo sumo $r$ posiciones tiene costo en límite superior relativo a $e_m$ a lo sumo
$$
                C_\theta\log^{C_\theta}(2+n)
                              n^{-\xi+(4p+3)\eta},               \tag{6}
$$
usando $\epsilon=n^{-\eta}$ y $e_u/e_m\le n^{-\xi}$. Al contrario de (5), en (6) la constante es independiente también de $n$.

Para cada extremo queda un producto de sólo dos factores, con la franja de referencia de fracción $\ge1/2$ junto al bloque variado, cuya fracción es $\le2\theta$. Se usa [52, (3)] con $b_0=2$, $c_0=1/2$, tomando $\theta$ suficientemente pequeño. Para cada extremo el costo en límite superior relativo a $e_{t(I_\pm)}+J(t(I_\pm))$ es a lo sumo $C\theta^{1/4}$, ahora con $C$ independiente de **los tres** parámetros $\theta,n,\omega$. En particular, la cota burda (3) sirvió para justificar la aplicación, pero no se la sustituye aún en el valor de ese costo. Las cotas de los tres tipos son uniformes en ambos perfiles y el umbral de la prueba.

### 5. Absorción

Consideremos cualquier sucesión de datos satisfaciendo las hipótesis, con $\ell\to\infty$ y elecciones fijas $\theta,n,\omega$ según lo anterior. Sean
$$
 \begin{split}
   X &=\limsup_{\ell\to\infty}
               \max_{I:\,r<n} J(t(I))/e_m,\\
   Y &=\limsup_{\ell\to\infty}
               \max_{I:\,r\ge n^{10\eta}} D(I)/e_m.
 \end{split}
$$
$X$ es finito por (3). Las elecciones de $I$ son finitas para $n$ fijo, y se pueden tomar perfiles y umbrales a distancia $o(e_m)$ del supremo para justificar los límites superiores. Por §§3–4 se tiene
$$
       Y\le C_{\theta,n}\omega^{1/4}
          + C_\theta\log^{C_\theta}(2+n)n^{-\xi+(4p+3)\eta}
          + C_0\theta^{1/4}(1+X).                               \tag{7}
$$
En particular $Y$ también es finito. Por (2) y (4),
$$
                         X\le 4+3Y .                            \tag{8}
$$
Elegimos $\theta$ suficientemente pequeño para §4 y $C_0\theta^{1/4}\le 1/100$. Se elige luego $n$ suficientemente grande para todas las exigencias anteriores y para que el segundo término de (7) sea $\le1/16$. Es posible pues $\xi>(4p+3)\eta$ y asimismo $\xi>(2p+1+20/3)\eta$. Por último se fija $\omega$ suficientemente pequeño para §3 y para que el primer término sea $\le1/16$. Los umbrales de $\ell$ se toman al final. Así $Y\le1/8+(5+3Y)/100$, que da $Y<1/4$.

La elección $r=n$ está incluida en $Y$ y no interviene en $X$. La cota estricta y el argumento de sucesiones dan (1) para todas las alturas y pendientes del enunciado, con $\ell$ suficientemente grande común. No se ha requerido ninguna estimación de la respuesta del bloque de altura $m$ respecto de los centros menores antes de este paso.

---

<a id="capitulo-55"></a>

## [55] Comparación en ley para toda altura polinómica en la pendiente

Cierre de la inducción. Este capítulo se refiere al modelo de visitas obligatorias. Se especifican los centros, el carácter uniforme de las comparaciones y los límites que se pueden deducir directamente de ellas. El paso a OSBD y la identificación conjunta de las franjas requieren otros argumentos.

### 1. Teorema

Sea $\nu\ge1$ fijo. Para $\ell$ suficientemente grande tomemos $m_0,m_b,e_d,R_c,R_e,J_d$ según [44, §1], con
$$
 \xi=1/(2000\nu),\qquad e_d=\ell^{-1/500}d^\xi,\qquad
             m_0=\lceil\ell^{1/50}\rceil\le d\le\ell^\nu .
$$
Para $\lambda\in J_d$, $\lambda\asymp\ell$, usamos $s_d=\sqrt\lambda\, d^{1/3}$, $w_d=2\lambda d^{2/3}$. La ley real es la del peso $K_d^f$ de [44, §2] en $d$ procesos de Poisson de tasa uno independientes, con una o más visitas a cada fila, puntas cerradas y piso $-\ell^{10+4\nu}$ después de maximizar. La referencia usa movimientos brownianos de varianza uno por fila con deriva uno, con todos los cortes no decrecientes. Los dos núcleos de [44, (3)] se centran por
$$
 \mathcal Z_{d,\lambda}(V)=d A_d(\lambda)+B_d(\lambda)(V-d\lambda),
 \qquad
 \mathcal T_{d,\lambda}(V)=d(\lambda+2\sqrt\lambda)
                     +(1+\lambda^{-1/2})(V-d\lambda)
$$
respectivamente, con $V=d\lambda+w_d(y-x)$. Se dividen por $s_d$.

**Teorema.** Hay coeficientes deterministas $A_d,B_d$ en los dominios indicados, iguales a los de $\mathcal T$ hasta $m_b$, y constantes $A_0,C_*$ independientes de $\ell,d,\lambda$, con las siguientes propiedades.

1. Para todos los perfiles semicontinuos superiores $f,g$ de [29] con máximos reales y soportes en un intervalo de longitud $R$, $1\le R\le R_e$, se tiene para $M_D=f\star D\star g$
$$
            |\mathbb E\Phi_z(M_Q)-\mathbb E\Phi_z(M_P)|
                                      \le e_d R^p               \tag{1}
$$
para todo umbral $z$, incluido el de media. Aquí $p=10000$. Se tienen también las pruebas (C), (U), (S) de [39] con $e_d,C_*$ en este rango. Las leyes en cada prueba son las prescritas en [39, §1].
2. Se cumplen [43, (3)–(4)] en el dominio de cada altura y [43, (11)–(12)] con constante $A_0 C_*$ en las intersecciones de los dominios. En particular, en todas las pendientes comunes para $m_0\le i\le j\le\ell^\nu$,
$$
           i|A_i-A_j|+w_i |B_i-B_j|\le C s_i e_i.               \tag{2}
$$
3. Para cada orden de momento fijo se tienen [45, (2)] y [46, (1), (4)] con constantes uniformes para $\ell$ suficientemente grande según el orden. En [45, (2)] y [46, (4)] se puede elegir cualquier exponente positivo suficientemente pequeño. La estimación de [47, (1)] vale en cualquier compacto fijo y se tiene [47, (2)] para un perfil de entrada por vez.

En particular $e_d\le\ell^{-3/2000}$. Las alturas y pendientes pueden variar arbitrariamente con $\ell$ en estos dominios. Las pruebas con perfiles deterministas son uniformes. Su extensión a datos aleatorios por condicionamiento requiere conservar la ley de la franja.

### 2. Parámetros y dependencias

Se puede usar
$$
  \eta=\xi/(10^4 p),\quad \sigma=\eta,\quad
  \alpha=1/(100p),\quad \rho=\eta/100,\quad \rho_0=\rho/2,
  \qquad h=\left\lceil\frac{10^5(p+10)}{\min(\sigma,\alpha)}\right\rceil.
$$
Aquí $\alpha$ es el exponente de [42] y se usa $p$ como exponente de crecimiento en [34]. Estas elecciones cumplen a la vez [49, §1], [51, §1], [52, §1] y [53, §1]. En las hipótesis de una sola ley fijamos $H_*\ge2h+4$ y se aumentan los órdenes auxiliares de momentos según se requiera. Fijamos el umbral $\delta$ de contacto para [33]–[36] y [41] como allí. Estos parámetros son independientes de los coeficientes que se buscan.

* Fijamos $A_0$ por [50], independiente del valor de $C_*$. Elegimos $C_*\ge2$ suficientemente grande según [49, §1], que permite esa dependencia lineal en las comparaciones de centros. En esta elección se ha fijado el entero de subdivisión de [49, §2].
* Fijamos $R_0\ge2$ según [51], una vez fijadas esas constantes. Se podrá aplicar [54] a este compacto, por grande que sea.
* Fijamos $\theta,n,\omega$ de [54, §5]. La subdivisión de [54] no es la de [49] y tampoco la de [51]. Sólo la de [54] interviene en la elección de los coeficientes.
* Se hace $\ell$ suficientemente grande para estas elecciones. La aproximación cualitativa de [28]–[29] se usa con número de piezas y proporciones fijos, y lo mismo vale para el acoplamiento de perfiles en [52] y la calibración de [53]. Las estimaciones de [45] y [46] a orden fijo no necesitan que se disponga inductivamente de cotas de momentos a órdenes mayores. Se deducen en cada paso de las **pruebas de distancia** a alturas menores y de las comparaciones de centros, por sus argumentos internos de amplificación y bisección. Para cada cota de momento solicitada se necesitan sólo órdenes auxiliares finitos en el modelo de referencia y potencias finitas de fallo en las cotas gruesas. Así el umbral de $\ell$ en la inducción no aumenta con el número de pasos.

### 3. Inducción

En la base, [44, §§3–5] da las cuatro pruebas y los centros son exactamente los de referencia. Los coeficientes de corrección son cero y satisfacen todas las comparaciones. Las estimaciones de [44, (4a), (6a)–(6c)] y [46, §3] se obtuvieron directamente en franjas cortas.

Supongamos que se han verificado las partes 1 y 2 del teorema en todas las alturas anteriores a $m>m_b$, en sus dominios completos. [45]–[46] dan además todas las estimaciones de una ley usadas en las alturas menores. En $m$ ya se tienen con el centro provisional de [45, §1]. Se cumple [44, (7)] en las alturas anteriores y con el centro provisional por (2) desde $m_0$, como en [44, §6]. En los usos de [48] para [54] se admite también la modificación de ese centro detallada en [54, §2].

Para cada $\lambda\in J_m$ se toman $A_m,B_m$ iguales a los coeficientes de [54, §1]. [54, (1)] implica (1) en $1\le R\le R_0$ y, en particular, las dos medias de [50, (1)]. Se obtiene de [50] la comparación de centros en altura con la misma constante $A_0 C_*$. Para los centros en pendiente basta (1) hasta $R=1$ para aplicar [43, §2]. Estas verificaciones se hacen antes de la propagación en diámetro. [51] da (1) hasta $R_c$. Por fin [49] proporciona las tres pruebas fuertes y las cuatro pruebas en el intervalo de saturación $[R_c,R_e]$. Se ha recuperado el enunciado sin aumentar ninguna constante inductiva.

Todas las verificaciones anteriores se hacen con umbral uniforme de $\ell$ bajo las hipótesis a las alturas menores. Más formalmente, si para una sucesión de $\ell\to\infty$ hubiese una primera altura con falla de este procedimiento, los lemas citados se aplicarían en esa altura a lo largo de la sucesión. [54] produce allí la cota con holgura y [50], [51] y [49] impiden las demás fallas para los índices suficientemente grandes. Se elige cualquier ajuste de [53] obtenido en su prueba y todos satisfacen las estimaciones empleadas. Esto prueba las partes 1 y 2. La parte 3 resulta ahora de [45]–[47], también para órdenes de momento que no hubieran intervenido en el paso de altura. Las familias de centros en este argumento se usan sólo en parámetros deterministas. Las comparaciones entre cartas dependen exclusivamente de las desigualdades uniformes y no de una elección aleatoria de rama en la calibración.

### 4. Centro determinista por dos medias y una consecuencia

Para separar el enunciado puntual de las decisiones del ajuste, sea $K_d^0=\max(K_d^{\rm raw},0)$ y sea
$$
   M_d(V)=\mathbb E K_d^0(0,V)-\mathbb E P_d^{\rm raw}(0,V).
$$
Con $a(\lambda),b(\lambda)$ de [43], defínanse
$$
 \begin{split}
  \bar A_d(\lambda)&=a(\lambda)+M_d(d\lambda)/d,\\
  \bar B_d(\lambda)&=b(\lambda)
             +\frac{M_d(d\lambda+w_d)-M_d(d\lambda)}{w_d}.
 \end{split}                                                      \tag{3}
$$
Son cantidades de caja finita con puntas deterministas, independientes de $\nu$ y de los parámetros auxiliares. Por (1) en dos puntos y la viabilidad de [44, §2],
$$
        d|\bar A_d-A_d|+w_d|\bar B_d-B_d|\le C e_d s_d .           \tag{4}
$$
El cambio del piso al cero cuesta en media menos que cualquier potencia fijada de $\ell^{-1}$ en esas duraciones. En consecuencia (2) y las cotas de [43, (2)–(4)] valen con los centros (3) y cambio de constantes, usando $w_i/s_i\propto i^{1/3}$, $i/s_i\propto i^{2/3}$ y $\xi<1/3$. No se reclama conservar el prefactor uno de (1) después de este cambio.

Por (1) y [29, (4)] en el origen, y el límite de la referencia [Dauvergne, Ortmann y Virág, Teo. 1.3](https://arxiv.org/pdf/1812.00309v7) con su definición de la hoja de Airy, se tiene
$$
            \frac{K_d^0(0,d\lambda)-d\bar A_d(\lambda)}{s_d}
                         \ \Longrightarrow\ {\rm TW}_{\rm GUE}.  \tag{5}
$$
Sirve también $K_d^{\rm raw}$ con su convención de inviabilidad o $K_d^f$, y el resultado es uniforme en las alturas y pendientes del teorema en el sentido de sucesiones. En (5) la ley límite no está centrada en su media. Se comparó la corrección de **medias crudas**, con el fin de conservar la media de la referencia después de sustraer su tangente. Por la parte 3 se tiene también integrabilidad uniforme de cualquier potencia fija de la versión finita. Las comparaciones de (1) no identifican por sí solas la ley conjunta del núcleo. En particular (5) aún concierne a las visitas obligatorias.

---

<a id="capitulo-56"></a>

## [56] Forma de las visitas obligatorias y duraciones de media prescrita

Se define un centro sin parámetros auxiliares en términos del modelo crudo de [44, §2]. Esta construcción no usa la comparación en ley de [55]. Se prueba aquí la existencia de la forma. El error al reemplazar el centro finito por ella se estudiará aparte.

### 1. Enunciado

Sea $K_r(0,V)$ el máximo crudo con visitas obligatorias en $r\ge1$ filas de procesos de Poisson independientes de tasa uno, con tiempos crecientes en $[0,V]$, valor $-\infty$ en inviabilidad. Escribamos $K_r^0=\max(K_r,0)$ y $P_r^{\rm lib}$ para el libre de Poisson. Para $\lambda>1$ pongamos
$$
  g(\lambda)
   =\sup_{r\ge1}\ \sup_T \frac{\mathbb E K_r(0,T)}{r},           \tag{1}
$$
donde $T\ge0$ es una variable medible, $\mathbb E T\le r\lambda$, y hay viabilidad casi segura. Puede usar todas las filas de la franja y una fuente independiente de aleatoriedad. No se pide que sea tiempo de parada. El conjunto y el valor de la optimización son deterministas.

**Proposición.** La función $g$ es finita, no decreciente y cóncava en $(1,\infty)$. Se tiene $g(\lambda)\ge\lambda$. Para cada $\lambda>1$,
$$
       K_d^0(0,d\lambda)/d\longrightarrow g(\lambda)
                 \quad\text{en }L^1,\qquad d\longrightarrow\infty . \tag{2}
$$
En particular las esperanzas de los lados izquierdos convergen al lado derecho. El límite en (2) sirve para cualquier sucesión determinista de pendientes que converge a $\lambda$.

### 2. Finitud y concatenación

Para $T_r$ el tiempo de completar la primera cadena de una visita por fila, eligiendo cada vez la primera marca posterior, se tiene la ley de suma de $r$ exponenciales estándar independientes. La construcción es mínima por inducción en el número de visitas realizadas. En particular $\mathbb E T_r=r$. Usando $T=T_r+r(\lambda-1)$ se completa la cadena y se recogen además las marcas siguientes en la última fila durante el tiempo añadido. Por independencia de los incrementos posteriores a la primera llegada en esa fila se obtiene $g(\lambda)\ge\lambda$.

Para todo $r$,
$$
  \Pr\left\{\sup_{V\ge0}\big(P_r^{\rm lib}(0,V)-C(r+V)\big)>z\right\}
                     \le C' e^{-r-z}\quad(z\ge0)                \tag{3}
$$
con constantes absolutas. En efecto, si $N=\lfloor V\rfloor$, redondeamos hacia abajo los cortes de una trayectoria entre las filas. Tomamos $0=n_0\le n_1\le\cdots\le n_r=N$. En la fila $i$ encerramos todas las marcas utilizadas en $[n_{i-1},n_i+1]$. Por cada secuencia fija, la cuenta total es de Poisson de media $N+r$. Hay a lo sumo $2^{N+r}$ secuencias por la cuenta de composiciones débiles. La exponencial de parámetro uno para las cuentas y la suma sobre $N$ dan (3) con $C$ grande. Es una estimación simultánea en la duración, por lo que vale también para toda elección de $T$ en (1). Resulta $g(\lambda)\le C(1+\lambda)+C'$.

Si en dos conjuntos disjuntos de filas se aplican sucesivamente dos reglas de (1), la segunda después de trasladar su origen por la duración de la primera, las parejas de duración y peso son independientes, de las leyes deseadas. En efecto, condicionalmente a todo lo usado en la primera regla, el ambiente de filas nuevas trasladado conserva su ley y se usa aleatoriedad auxiliar independiente. El peso con ambas duraciones sumadas en la franja conjunta domina a la suma por [44, (2)]. Esta concatenación se hace en filas consecutivas y no exige que la primera regla decida su duración mirando únicamente el pasado. Se pueden tomar versiones de las reglas sobre las configuraciones localmente finitas y una variable uniforme, con la traslación de los procesos de Poisson de la recta.

La monotonía de $g$ se deduce del conjunto admisible. Repitiendo las dos reglas tantas veces como sea necesario se pueden combinar sus cantidades de filas en cualquier proporción racional, pues si tienen longitudes $r,s$ podemos usar $a s$ copias de la primera y $b r$ de la segunda para la proporción $a/(a+b)$. Al tomar supremos se obtiene la desigualdad de concavidad para combinaciones racionales. Aproximando la proporción de modo que la combinación de pendientes sea menor o igual a la deseada se obtiene por monotonía la misma desigualdad para pesos reales. Así $g$ es cóncava y por finitud es continua en el intervalo abierto.

### 3. Volver a una duración determinista

Dada $\lambda>1$ y $\varepsilon>0$, tomemos $1<\mu<\lambda$ tal que $g(\mu)>g(\lambda)-\varepsilon$. Fijemos una regla de (1) de longitud $r$ y duración media $\le r\mu$ con peso medio por fila $\ge g(\mu)-\varepsilon$. Para $d=kr+j$, $0\le j<r$, concatenemos $k$ copias de la regla y luego las primeras visitas a las $j$ filas restantes. El último costo de tiempo está acotado en probabilidad, uniformemente en $d$, pues $r$ es fijo. Por la ley de los grandes números aplicada a los pares independientes de §2, con probabilidad que tiende a uno se respeta el presupuesto $d\lambda$ y se recoge un peso al menos $d(g(\lambda)-3\varepsilon)$. En el acierto también se tiene esa cota en el intervalo determinista, por inclusión. Esto prueba la cota inferior en probabilidad. La aleatoriedad auxiliar se elimina porque el evento de que el máximo determinista en duración cumpla la cota depende sólo de las filas.

En sentido contrario, a altura $d$ la duración
$$
                            \max(d\lambda,T_d)
$$
es admisible en (1) para $\lambda_d=\lambda+d^{-1}\mathbb E(T_d-d\lambda)_+$. Se tiene $\lambda_d\to\lambda$ por la ley de los grandes números en media para las exponenciales. El peso obtenido es al menos $K_d^0(0,d\lambda)$ incluso en el caso de inviabilidad del intervalo original. Por continuidad,
$$
         \limsup_{d\to\infty} d^{-1}\mathbb E K_d^0(0,d\lambda)
                                              \le g(\lambda).
$$
La parte negativa de $K_d^0/d-g(\lambda)$ es acotada y tiende a cero en probabilidad, luego en media. La cota superior sobre la media da lo mismo para la parte positiva, lo que demuestra (2). El caso de pendientes variables se sigue por encierro entre dos pendientes fijas y continuidad de $g$.

En particular la forma de (1) se puede definir enteramente por esperanzas de tiempos deterministas. La argumentación no divide una suma de pesos con valor $-\infty$ por el tamaño de la caja ni usa superaditividad de los pesos con piso.

---

<a id="capitulo-57"></a>

## [57] Sustitución de los centros de caja por la forma y una recta de apoyo

Se aprovecha la libertad de tomar en [55] una potencia mayor que la necesaria para la observación. Para comparar una altura polinómica grande con la forma de [56] se necesita un control uniforme al dejar crecer a infinito el número de franjas de esa altura. Sólo se cuentan las posiciones en que un exceso supera un nivel dado.

### 1. Enunciado

Fijemos $\nu\ge1$ y hagamos $\ell\to\infty$. Tomemos los parámetros y centros de [55] con exponente de altura **$\nu+3$**. Usamos $s_d,w_d,\mathcal Z_{d,\lambda}$ con esa convención. Para $1\le d<m_0$ extendemos los centros poniendo $A_d=a$, $B_d=b$ como en la base. Escribimos
$$
  g(\lambda)=\lim_{r\to\infty} r^{-1}\mathbb E K_r^0(0,r\lambda),\qquad
  \partial^+g(\lambda)
    =\{b_*:g(\mu)\le g(\lambda)+b_*(\mu-\lambda)\ \ (\mu>1)\}.
$$
La existencia de la forma y de pendientes de apoyo en todo punto interior resulta de [56] y la concavidad. Se puede tomar por ejemplo la derivada por la derecha.

**Proposición.** Para $1\le d\le\ell^\nu$, $0.95\ell\le\lambda\le1.05\ell$, $b_*\in\partial^+g(\lambda)$, con $\widetilde e_d=e_{\max(d,m_0)}$,
$$
   \frac{d|g(\lambda)-A_d(\lambda)|}{s_d}
        \le C\widetilde e_d,\qquad
   \frac{w_d|b_*-B_d(\lambda)|}{s_d}
        \le C\sqrt{\widetilde e_d}.                            \tag{1}
$$
Se puede usar asimismo (3) de [55] para $d\ge m_0$ por (4) de esa nota. En particular, sin exigir diferenciabilidad,
$$
           b_*=1+\lambda^{-1/2}+o(\lambda^{-1/2}),\qquad
           g(\lambda)-\lambda b_*=(1+o(1))\sqrt\lambda .          \tag{2}
$$
El resultado incluye los centros necesarios tanto para los valores centrales como para ventanas de desplazamiento acotado en las unidades $w_d$.

### 2. Exceso de una franja larga desde una punta entera

Pongamos $q=\lfloor\ell^{\nu+2}\rfloor$ y consideremos ahora $0.9\ell\le\lambda\le1.1\ell$. Abreviemos $A=A_q(\lambda)$, $B=B_q(\lambda)$, $Z(V)=q A+B(V-q\lambda)$. Por [55, (2)] desde la base, o [44, (7)],
$$
     1+c/\sqrt\ell\le B\le2,\qquad
                         A-\lambda B\ge c\sqrt\ell              \tag{3}
$$
para una constante absoluta $c>0$ y $\ell$ grande. En un bloque de $q$ filas con posición inicial entera $j$ definimos
$$
     X(j)=\frac{1}{s_q}
         \sup_{V\in\mathbb Z_{\ge0}}\big(K_q^{\rm raw}(j,j+V)-Z(V)\big)_+ .
$$
En inviabilidad la parte positiva es cero. Para todo $k\ge1$ fijo,
$$
             \Pr\{X(j)>x\}\le C_k\ell^{\nu+4} x^{-k}
                                     \qquad (x\ge1).             \tag{4}
$$
La ley no depende de $j$. Se dan los detalles porque el horizonte de $V$ no es polinómico.

* Si $\mu=V/q\in[3\ell/4,5\ell/4]$, tenemos $\mu,\lambda\in J_q$. Por [43, (4)] con $z=(V-q\lambda)/w_q$ se tiene
$$
              \mathcal Z_{q,\mu}(V)-Z(V)
                                  \le s_q(C e_q-c' z^2).
$$
[55, §1, parte 3] en la carta de $\mu$, en el origen, acota uniformemente el momento de orden $k$ de la parte positiva normalizada, pues el piso sólo puede aumentar el peso y $s_q(\mu)/s_q(\lambda)$ es acotado. Son $\le C\ell^{\nu+3}$ enteros.
* Para las demás duraciones hasta $\ell^{\nu+6}$, [44, (8)] elimina el exceso salvo fallo de orden arbitrario en $\ell$. En efecto la razón $V/(q\lambda)$ está alejada de uno y $q^{2/3}$ domina el polilogaritmo. La suma de todas las cuentas en las $q$ filas y esa ventana tiene momentos polinómicos en $\ell$. Por Cauchy–Schwarz el máximo del exceso en esas duraciones, normalizado por $s_q$, aporta a lo sumo uno al momento de orden $k$ para $\ell$ grande.
* Para $V>\ell^{\nu+6}$ hacemos la cuenta de [56, (3)] conservando la cota de cardinal $(V+1)^q$ de los redondeos. Para cada redondeo fijo la cuenta superior es de Poisson de media $V+q$. Aplicando la exponencial de parámetro $c_1/\sqrt\ell$ con $c_1>0$ pequeño, (3) y $e^z\le1+C z^2+z$ para $0\le z\le1$ dan
$$
       \Pr\{K_q^{\rm raw}(j,j+V)>Z(V)+s_q x\}
       \le \exp\{q\log(V+1)-c_2 V/\ell-c_1 q^{1/3}\sqrt{\lambda/\ell}\,x\}.
$$
En efecto el exceso lineal del umbral sobre la media incluye $c V/\sqrt\ell$ y el término de $q$ supera la corrección de la media. Para $\ell$ grande $q\log(V+1)\le c_2 V/(2\ell)$ en todo el rango. Se suma sobre $V$ y queda una cola exponencial en $x$ con prefactor acotado.

Los tres casos con Markov dan (4). Este argumento no utiliza estimaciones de los centros en alturas arbitrariamente grandes con $\ell$ fijo.

### 3. Selección de los bloques con exceso

A altura $nq$ con $n\ge1$ arbitrario usemos $n$ bloques disjuntos de $q$ filas. Sean $X_i(j)$ los excesos de §2 en el bloque $i$. Los campos de índices $i$ distintos son independientes. Dentro de cada uno no se supone independencia en $j$. Sea $N=\lfloor nq\lambda\rfloor$ y
$$
      L_n(x)=\max_{0\le j_1\le\cdots\le j_n\le N}
                            \sum_{i=1}^n{\bf1}\{X_i(j_i)>x\},
$$
donde las posiciones son enteras. Si $p_x=\Pr\{X(0)>x\}$, entonces para $1\le l\le n$,
$$
   \Pr\{L_n(x)\ge l\}
      \le \binom{n}{l}\binom{N+l}{l}p_x^l
      \le \big[C q\ell p_x(n/l)^2\big]^l .                      \tag{5}
$$
Sólo se seleccionan los $l$ índices marcados y sus posiciones ordenadas, que son deterministas en cada término. Es la independencia de los bloques distintos lo que permite el producto $p_x^l$.
Pongamos $a_x=(C q\ell p_x)^{1/2}$. Para $l\ge 2 n a_x$, (5) está acotado por $4^{-l}$. Si $n a_x\ge1/2$, sumando primero los términos menores con la cota uno obtenemos $\mathbb E L_n(x)\le C n a_x$. Si $n a_x<1/2$, la suma está acotada por $\sum_{l\ge1}(n a_x)^{2l}\le C (n a_x)^2$. En particular $\mathbb E L_n(x)/n\le C\min(1,a_x)$. Por integración y (4), para todo $\beta>0$ fijo
$$
  \frac1n\mathbb E
      \max_{0\le j_1\le\cdots\le j_n\le N}\sum_i X_i(j_i)
           \le\int_0^\infty \frac{\mathbb E L_n(x)}{n}\,dx
           \le C_\beta\ell^\beta .                             \tag{6}
$$
Por ejemplo se corta en $x=\ell^\beta$ y se integra después $C_k\ell^{(2\nu+7)/2}x^{-k/2}$ con $k$ suficientemente grande. Esta cota es uniforme en $n$.

Si una trayectoria de visitas de altura $nq$ es viable en $[0,nq\lambda]$, sean $t_i$ sus cortes entre bloques. Redondeemos $t_{i-1}$ hacia abajo a $j_i$ y $t_i$ hacia arriba. El intervalo mayor conserva todas las visitas del bloque y el costo adicional de su recta $Z$ es $\le2B$. Por aditividad del centro en las duraciones originales, también en el máximo elegido con los relojes,
$$
       K_{nq}^0(0,nq\lambda)
              \le nq A+2nB+s_q\max_{0\le j_1\le\cdots\le j_n\le N}
                                           \sum_i X_i(j_i).
$$
En la inviabilidad el lado izquierdo es cero y la desigualdad vale por (3). Así (6) y [56, (2)], haciendo $n\to\infty$ con $\ell$ fijo, prueban
$$
                   g(\lambda)\le A_q(\lambda)
                                    +C_\beta \ell^\beta s_q/q.  \tag{7}
$$

### 4. Comparación inferior y cambio de altura

Para el sentido contrario tomemos en (1) de [56] la regla $T=\max(q\lambda-1,T_q)$ con $T_q$ el tiempo de las primeras visitas. Es admisible para $\ell$ suficientemente grande, pues
$$
     \mathbb E (T_q-q\lambda+1)_+
                       \le 2^{q+1}\exp(-(q\lambda-1)/2)<1
$$
por la exponencial de parámetro $1/2$. El peso es al menos $K_q^0(0,q\lambda-1)$. En la carta de $\lambda$ el desplazamiento de ese valor es $-1/w_q$, y $K_q^0\ge K_q^f$. Por [55, §1, parte 3] en un compacto fijo y (3), $qg(\lambda)\ge q A_q(\lambda)-C s_q$.

De esta cota y (7) con $\beta=1/10$, usando [55, (2)] entre $d$ y $q$, se deduce para $m_0\le d\le\ell^\nu$
$$
    d|g(\lambda)-A_d(\lambda)|/s_d
        \le C e_d + C\ell^{1/10}(d/q)^{2/3}
        \le C' e_d .                                            \tag{8}
$$
En efecto $d/q\le 2\ell^{-2}$ y $e_d\ge\ell^{-1/500}$. Esta elección de la altura $q$ requiere disponer de [55] para un grado polinómico algo mayor que $\nu$. La cota es uniforme para $0.9\ell\le\lambda\le1.1\ell$.

### 5. Pendientes de apoyo

Tomemos ahora la pendiente en el intervalo de §1. Para $m_0\le d\le\ell^\nu$ pongamos $\Delta=\sqrt{e_d}\,w_d/d$ y $\mu_\pm=\lambda\pm\Delta$. Ambas pertenecen al intervalo de (8) para $\ell$ grande. Por (8) para $\mu_\pm$ y $\lambda$ y por [43, (4)] con $z=\pm\sqrt{e_d}$,
$$
       d|g(\mu_\pm)-g(\lambda)-B_d(\lambda)(\mu_\pm-\lambda)|
                                               \le C e_d s_d .
$$
La desigualdad de la recta de apoyo implica la cota inferior para $b_*$ con el incremento positivo y la superior con el negativo. Dividir por $d\Delta$ da la segunda cota de (1). Para alturas inferiores a $m_0$ usamos ambas cotas en $m_0$, ya que los coeficientes se mantienen y los dos factores $d/s_d,w_d/s_d$ decrecen al disminuir $d$. Finalmente (1) en $m_0$ da (2) por los coeficientes de la base.

La comparación de pendientes no supuso que la función de forma tuviera segunda derivada. Tomando grados $\nu$ mayores se deduce incluso que el diámetro del conjunto de pendientes de apoyo en $\lambda$ es $O_L(\lambda^{-L})$ cuando $\lambda\to\infty$, para cada $L>0$ fijo. En efecto en (1) se puede tomar $\ell=\lambda$, $d=\lfloor\ell^\nu\rfloor$ y $s_d/w_d=1/(2\sqrt\lambda\,d^{1/3})$. Esto por sí solo no excluye saltos pequeños a valores finitos de $\lambda$.

---

<a id="capitulo-58"></a>

## [58] Campo conjunto de visitas y extensión de la malla racional

**Nota de la revisión del 15 de diciembre.** El §3 conserva una ruta condicionada a [DZ, Teo. 1.3] cuya demostración tiene la reserva O91. El resultado conjunto de este capítulo se obtiene directamente de [87, (1)] en los dominios crecientes con las escalas exactas. En particular las leyes conjuntas en conjuntos numerables quedan determinadas por convergencia en toda lista finita. El capítulo 376 del tomo XX detalla la objeción. Para el encierro uniforme entre los valores de una malla finita bastan concatenaciones cortas y un solo sentido de la desigualdad de composición.

### 1. Escalas y enunciado

Tomemos $\ell\to\infty$, $K\to\infty$ real con $K\le\ell^\nu$ para algún $\nu\ge1$ fijo, y
$$
     w_K=2\ell K^{2/3},\qquad s_K=\sqrt\ell\,K^{1/3},\qquad
     b_\ell\in\partial^+g(\ell),\qquad c_\ell=g(\ell)-\ell b_\ell .
$$
La función $g$ es la de [56], $b_\ell$ determinista. Usamos los relojes de todas las filas de $\mathbb Z$ en $\mathbb R$, independientes, de Poisson de tasa uno. Escribimos $K^{\rm raw}_{(i,j]}(u,v)$ para el máximo con visitas a las $d=j-i$ filas $i+1,\ldots,j$ en ese orden, con tiempos estrictamente crecientes en $[u,v]$ como en [44, §2]. Definimos, para $z=(x,s;y,t)\in U=\{s<t\}$,
$$
 \begin{split}
        i&=\lfloor Ks\rfloor,\qquad j=\lfloor Kt\rfloor,\\
        u&=i\ell+w_K x,\qquad v=j\ell+w_K y,\\
   \mathcal H_{\ell,K}(z)
         &=\frac{K^{\rm raw}_{(i,j]}(u,v)-c_\ell(j-i)-b_\ell(v-u)}{s_K}.
 \end{split}                                                     \tag{1}
$$
Se da el valor $-\infty$ en inviabilidad o si $i\ge j$ o $u>v$. Las diferencias absolutas con funciones reales se interpretan como infinitas en esos casos. En los compactos de $U$ todas las duraciones son admisibles y todos los pesos finitos simultáneamente salvo fallo de probabilidad tendiente a cero, por [44, §2]. En efecto $d\asymp K$ y $V=v-u=(1+O(K^{-1/3}))d\ell$ uniformemente. En [55]–[57] se puede aumentar el grado fijo de altura para abarcar cualquier múltiplo fijo de $K$.

**Proposición.** En cada sucesión indicada hay un acoplamiento de las realizaciones de relojes y un directed landscape $\mathcal L$ tal que para todo compacto $\mathcal C\subset U$,
$$
              \sup_{z\in\mathcal C}
                   |\mathcal H_{\ell,K}(z)-\mathcal L(z)|
                                  \xrightarrow{\mathbb P}0 .      \tag{2}
$$
El acoplamiento conserva la ley de todos los relojes en cada índice. El resultado es sobre un campo común a todos los rectángulos. Los campos crudos pueden tener discontinuidades. Se explicita la interpretación de los supremos y de las interpolaciones en §5.

Se usa [DOV] para [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309v7), y [DZ] para [Dauvergne y Zhang, *Characterization of the directed landscape from the KPZ fixed point*, Teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5).

### 2. Franjas de extremos fijos en la dirección de las filas

Sea $d\to\infty$, $d\le\ell^{\nu'}$ para algún grado fijo, y usemos en las coordenadas propias de [44, (3)] el centro $c_\ell d+b_\ell V$. Para las estimaciones de momentos se toma el peso con el piso de [55], con el exponente de altura empleado para aplicar [57]. La franja normalizada así obtenida, denotada por $D_d$, satisface
$$
           \left\|\ \sup_{x,y\in I}|D_d(x,y)|\ \right\|_{L^p}
                           \le C_{p,R}
                   \qquad (p\ge1,\ |I|\le R,\ R\text{ fijo}).   \tag{3}
$$
Además en un compacto fijo las diferencias de pruebas (B) con la referencia $P_d$ de [44] tienden uniformemente a cero. La entrada y la salida en estas pruebas pueden ser perfiles de soporte finito y pueden variar con los parámetros. Por (1) de [57], cambiar desde el centro de [55] agrega sólo una función afín con norma $o(1)$ en cada ventana fija. Para $d\ge m_0$ sirven por tanto (1) y la parte 3 de [55], con [44, §4] para la referencia.

Para $d<m_0$ con $d\to\infty$ la prueba de [44, (4)–(5)] da la aproximación a la referencia en norma uniforme y con momentos sobre cada compacto fijo. Detallamos la exigencia de visitas en este uso. El intervalo físico abarcador tiene longitud $\le C\ell d$, y las duraciones son $\ge d\ell/2$. Con fallo menor que toda potencia pedida, en cada fila toda ventana de duración $L=C_A\log\ell$ contiene una marca y toda ventana de longitud $\le C dL$ contiene a lo sumo $C' dL$ marcas, por malla entera y colas de Poisson. Se toma un intervalo abarcador ampliado. En un óptimo del libre de Poisson, interpolar cada corte hacia la recta entre las puntas en proporción $2L/\ell$ hace que cada fila disponga de al menos $L$ de tiempo. Cada corte cambia a lo sumo en $C dL$ y el costo en marcas es $\le C' d^2 L$. Se obtiene una trayectoria con visitas. Dividiendo por $s_d$ este costo tiende a cero con una potencia de margen, y el error de [44, (4)] también. El piso y las cuentas dan cotas polinómicas en los fallos, como en [44, §3]. La referencia tiene (3) por [DOV, Teo. 1.3 y Prop. 10.6] para $d\to\infty$. Las cotas de (3) valen con constantes comunes para todo $d$ por encima de un umbral fijo suficiente según $R$ y $\ell$ grande. El uso de una ventana trasladada conserva la ley por invariancia de los incrementos.

### 3. Identificación en argumentos racionales

Consideremos las coordenadas de (1) en $U\cap\mathbb Q^4$, con el valor cero como sustituto en los casos no finitos para trabajar en un producto numerable de rectas. Cada conjunto finito de coordenadas es simultáneamente viable con probabilidad tendiente a uno. Para $s<t$ racionales fijos, $\tau=d/K\to t-s$ y la expresión con piso de la franja en (1) tiene ley
$$
          \tau^{1/3}D_d(\tau^{-2/3}x,\tau^{-2/3}y).               \tag{4}
$$
Las coordenadas son tensas por (3). Por tanto también las leyes del vector numerable son tensas, tomando intervalos compactos coordenada a coordenada con errores sumables. Sea $M(x,s;y,t)$ cualquier límite subsucesional.

Por §2, para todo perfil $f$ de soporte finito racional con alturas racionales finitas en el soporte, y para toda lista finita de salidas racionales $y_j$, la ley del vector
$$
                 \left(\max_x\{f(x)+M(x,s;y_j,t)\}\right)_j      \tag{5}
$$
es la correspondiente a la franja del directed landscape entre $s,t$. En efecto, en (4) la distancia de las pruebas con dos perfiles de soporte finito tiende a cero por el cambio acotado de escala. La referencia converge en compactos a la hoja de escala $(t-s)^{1/3}$ por [DOV, Teo. 1.3 y Def. 1.4]. Para cada segunda entrada con valores $-u_j$ en puntos distintos $y_j$ se deduce la igualdad en ley de los máximos escalares frente a ella, por [29, (4)] en ambos sentidos y paso a puntos de continuidad. Las versiones con piso y con sustituto cero en inviabilidad tienen los mismos límites en ley. Evaluando la distribución de esos máximos en cero con todos los $u_j$ se recuperan las distribuciones conjuntas. La igualdad de leyes escalares permite esta última evaluación sin suponer continuidad en cero.

Sobre el conjunto numerable de salidas, (5) tiene entonces la ley del perfil de salida continuo del punto fijo de KPZ según [DZ, (6)]. Así casi seguramente se extiende de manera única a una función continua, simultáneamente para los $s<t$ racionales y los $f$ indicados. La extensión es medible usando límites en compactos de interpolaciones sobre mallas racionales. Para cada entrada se tiene pertenencia a $\mathrm{UC}_0$ de [DZ, (2)], por la ley del perfil, o por la pérdida parabólica y [DOV, Prop. 10.6]. Denotemos este operador por $\mathcal K_{s,t} f$ y pongamos $\mathcal K_{s,s} f=f$. El perfil vacío no pertenece a $\mathrm{UC}_0$, de modo que sólo se usan soportes no vacíos.
Comprobemos las demás condiciones de [DZ, Teo. 1.3]. Los operadores para intervalos disjuntos son independientes, pues sus vectores racionales ya lo eran antes del límite, al proceder de conjuntos disjuntos de filas. Esto incluye intervalos adyacentes si se comparten sólo tiempos terminales. La suma de una constante racional a la entrada pasa a la salida por (5). Finalmente para todos los argumentos racionales $s<r<t$, $x,u,y$ se tiene casi seguramente
$$
         M(x,s;y,t)\ge M(x,s;u,r)+M(u,r;y,t).                   \tag{6}
$$
En el modelo finito con pesos viables, se concatena a la misma altura de fila $\lfloor Kr\rfloor$ y el mismo tiempo físico $\ell\lfloor Kr\rfloor+w_Ku$. Se suma exactamente el centro de (1). Las condiciones de viabilidad se tienen con probabilidad tendiente a uno para cada terna y se pasa al límite en la desigualdad cerrada. Si $g_0\le\mathcal K_{s,r}f$ para dos entradas admitidas, basta (6) para cada punto del soporte de $g_0$ y tomar máximos para dar $\mathcal K_{r,t}g_0\le\mathcal K_{s,t}f$ en las salidas racionales, luego en toda la recta. Para $s=r$ es la monotonía directa de (5).

Bajo [DZ, Teo. 1.3] los operadores racionales se pueden representar simultáneamente mediante un directed landscape. Las entradas puntuales de altura cero recuperan todas las coordenadas de $M$. Esto identifica la ley conjunta del límite subsucesional y da convergencia del vector numerable entero. Se usó la caracterización de los operadores precisamente porque la comparación (B) sólo da un perfil inicial por vez.

Por representación de Skorohod en el producto numerable se obtiene un acoplamiento con convergencia casi segura en esas coordenadas. El campo límite en $U$ se recupera por la única extensión continua de su restricción racional, que tiene la ley del directed landscape. Condicionalmente a cada vector de la sucesión se recuperan los procesos de Poisson con su ley condicional original, en el espacio boreliano estándar de las configuraciones de puntos localmente finitas en cada una de las filas. Se puede realizar esto para todos los índices por desintegración. Así quedan en el acoplamiento los campos crudos de (1) y todos los relojes. En listas racionales finitas la convergencia del campo crudo se tiene en probabilidad, por viabilidad con probabilidad tendiente a uno.

### 4. Enlaces cortos

Fijemos un rectángulo de puntos $p=(x,s)$ con $|x|,|s|\le M_0$ y pongamos, para $l\ge1$,
$$
 \begin{aligned} \delta_l&=8^{-l},\qquad a_l=\delta_l^{2/3}=4^{-l},\\
 x_l&=a_l\lfloor x/a_l\rfloor,\qquad s_l=\delta_l\lfloor s/\delta_l\rfloor,
 \\ p_l^-&=(x_l,s_l-\delta_l),\qquad p_l^+=(x_l,s_l+2\delta_l).\end{aligned}
$$
Son puntos racionales de una lista finita por nivel. Para $l_0$ fijo y $K$ suficientemente grande se tiene con probabilidad $\ge1-C_{M_0}\delta_{l_0}^2-o(1)$ simultáneamente para todos los puntos del rectángulo
$$
     \mathcal H_{\ell,K}(p_{l_0}^-;p)\ge-C\delta_{l_0}^{1/4},
     \qquad
     \mathcal H_{\ell,K}(p;p_{l_0}^+)\ge-C\delta_{l_0}^{1/4}.      \tag{7}
$$
El $o(1)$ es en el límite principal con $l_0$ fijo.

Para probarlo sea $L$ el mayor entero con $\delta_L\ge K^{-1/2}$. Para $l_0\le l<L$ consideremos los enlaces
$$
                  (p_l^-;p_{l+1}^-),\qquad(p_{l+1}^+;p_l^+)
$$
y al final $(p_L^-;p),(p;p_L^+)$. En cada nivel el incremento en tiempo del paisaje está en $[3\delta_l/4,2\delta_l]$, y el desplazamiento espacial es de módulo $\le a_l$. Por tanto la altura entera $d$ del enlace está entre $K\delta_l/2$ y $3K\delta_l$ para $K$ grande. En particular $d\ge\sqrt K/2$. La ventana necesaria en las unidades del enlace tiene tamaño acotado, pues $a_l(K/d)^{2/3}\le2^{2/3}$. El horizonte físico es comparable con $\ell d$ y se tiene viabilidad simultánea por [44, §2] salvo fallo $o(1)$ en una ventana polinómica abarcadora.
Para $l<L$ hay a lo sumo $C_{M_0}\delta_l^{-4}$ enlaces diferentes, incluso contando todos los pares de las dos mallas. Para el nivel final basta la misma cota de **pruebas**. En efecto hay $\le C_{M_0}\delta_L^{-1}a_L^{-1}$ elecciones de $s_L,x_L$ y $\le C K$ posibles filas de la punta móvil. Se tiene $K<64\delta_L^{-2}$. Para cada opción, la coordenada espacial de $p$ recorre una celda que, junto con la otra punta, se cubre por un solo intervalo de tamaño fijo en las unidades respectivas, trasladando ambas coordenadas. Es importante que en (1) el tiempo físico a fila fija sólo depende de la coordenada espacial. Así sirve una sola norma en (3) por opción.

Al dividir por $s_K$ en vez de $s_d$, la norma en cada prueba tiene momento de orden $k$ elevado a $1/k$ a lo sumo $C_k \delta_l^{1/3}$ por (3). En la versión con piso, la probabilidad de que en el nivel $l$ algún valor sea inferior a $-\delta_l^{1/4}$ es a lo sumo $C_{M_0,k}\delta_l^{k/12-4}$ por Markov. Basta $k\ge72$. Se suma desde $l_0$ hasta $L$ y se retira el piso en el evento común de viabilidad. Los enlaces por cada lado se concatenan por [44, (2)], con los centros de (1) aditivos. Como $\sum_{l\ge l_0}\delta_l^{1/4}\le C\delta_{l_0}^{1/4}$, se obtiene (7). La prueba aproxima todas las puntas, sin condicionar en una elección según los relojes.

### 5. Encierro y topología

Fijemos un compacto $\mathcal C\subset U$, con las dos puntas en el rectángulo de §4. Para $l$ grande fijo y $(p;q)\in\mathcal C$, los dos pares $(p_l^+;q_l^-)$ y $(p_l^-;q_l^+)$ pertenecen a un compacto ampliado de $U$ y distan del original en $\le C a_l$. En el acoplamiento de §3 se tiene por (7) y la concatenación de pesos crudos
$$
 \mathcal H_{\ell,K}(p_l^+;q_l^-)-2C\delta_l^{1/4}
   \le \mathcal H_{\ell,K}(p;q)
   \le \mathcal H_{\ell,K}(p_l^-;q_l^+)+2C\delta_l^{1/4}           \tag{8}
$$
simultáneamente en $\mathcal C$ salvo fallo $\le C_{M_0}\delta_l^2+o(1)$. Para la cota inferior se prolonga la trayectoria del par interior y para la superior se prolonga la trayectoria de la pareja consultada. Se tiene viabilidad de los pares interiores en la lista finita con probabilidad tendiente a uno. Esto evita todo control directo de la oscilación superior a tiempos muy cortos.

Por §3 los dos campos en la lista finita de puntas racionales de (8) distan del paisaje en $o_{\mathbb P}(1)$ con $l$ fijo. El supremo en (2) queda entonces acotado, fuera del fallo, por ese error más $2C\delta_l^{1/4}$ y el módulo de continuidad de $\mathcal L$ a escala $C a_l$ en el compacto ampliado. Tomando primero el límite principal y luego $l\to\infty$ se obtiene (2).

El campo crudo es conjuntamente medible en relojes y parámetros por [44, §2] y los redondeos de (1). En un compacto fijo el supremo se puede tomar en la compleción de la ley, por proyección de conjuntos borelianos en espacios borelianos estándar. También las cotas de (8) usan sólo fallos mayores medibles. Para una versión en $C(U)$ se interpola multilinealmente en mallas deterministas de $\mathbb R^4$ de paso tendiente a cero sustituyendo los vértices no admisibles o no finitos por cero. En cada compacto todos los vértices usados quedan en un compacto ampliado de $U$ y son finitos simultáneamente con probabilidad tendiente a uno. Allí la distancia al paisaje se acota por (2) en el compacto ampliado y su módulo de continuidad a la escala de la malla. Así las interpolaciones convergen en ley en $C(U)$ para la topología uniforme sobre compactos y su diferencia con los campos crudos tiende a cero localmente en probabilidad. No se requiere una ley boreliana en norma uniforme sobre un espacio de funciones discontinuas.

---

<a id="capitulo-59"></a>

## [59] Transferencia a OSBD, ambos perfiles extremos y todos los reinicios

Se trabaja en el tiempo original, con las marcas de las filas de llegada. El perfil plano permite iniciar en una columna intermedia. Para las omisiones iniciales grandes se agregan visitas en una extensión corta del intervalo y se usa el signo de la ordenada al origen de la recta de apoyo. Para las pequeñas se usa el campo de [58] en puntas ligeramente modificadas.

### 1. Modelo y enunciado

Sean $Q_i$, $i\in\mathbb Z$, procesos de Poisson independientes de tasa uno en la recta. En la caja entre $(u,i)$ y $(v,j)$, $u<v$, $i\le j$, se usan ambas columnas extremas y los tiempos en $[u,v)$. Antes de $u$ se inicia la caja con $h(i)=0$, $h(l)=G(l-i+1)$ para $i<l\le j$, con $-\infty\le G(k)\le0$ y $G(1)=0$. En una marca de la columna $l$ se pone
$$
               h(l)\ \leftarrow\ 1+\max(h(l),h(l-1)),
                    \qquad h(i-1)\equiv-\infty .
$$
Llamamos $B^{G,{\rm raw}}((u,i);(v,j))$ al valor en $j$ inmediatamente antes de $v$. Así $S\le G\le F$, entre la semilla con sólo la primera entrada finita y el plano de todas las entradas cero. Es la orientación de [GRSZ, (2)], con el reinicio y los extremos de tiempo indicados.

Sean $K\to\infty$ real, $\ell\to\infty$, $K\le\ell^\nu$ para algún $\nu\ge1$ fijo. Tomemos $T=K\ell$, $w_K,s_K,b_\ell,c_\ell$ de [58, §1], y escalas deterministas $\tau,\sigma>0$ con $\tau/w_K\to1$, $\sigma/s_K\to1$. Para $z=(x,s;y,t)\in U$ definamos
$$
 \begin{split}
     \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
     \chi(z)&=K g(\ell)(t-s)+b_\ell\tau(y-x),\\
     B^G(z)&=\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi(z)}
                       {\sigma}.
 \end{split}                                                     \tag{1}
$$
$g$ se define por [56, (1)–(2)] y $b_\ell$ es cualquier pendiente de apoyo determinista.

**Teorema.** En el acoplamiento de [58] con un directed landscape $\mathcal L$, para todo compacto $\mathcal C\subset U$,
$$
     \sup_{z\in\mathcal C}\ \sup_{S\le G\le F}
                  |B^G(z)-\mathcal L(z)|
                             \xrightarrow{\mathbb P}0 .          \tag{2}
$$
Los campos de la caja son admisibles simultáneamente en esos compactos para todos los índices suficientemente grandes y finitos allí con probabilidad tendiente a uno. Se incluyen los dos redondeos de los extremos de tiempo descritos abajo. Las interpolaciones multilineales de malla de paso tendiente a cero convergen en ley en $C(U)$ para toda selección medible de los perfiles, incluso dependiente de los relojes y de las puntas.

**Consecuencia puntual.** Si $k\to\infty$ es entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ para algún grado fijo, para la altura en la columna $k$ desde la primera columna,
$$
       \frac{h_G(t,k)-k g(t/k)}{\sqrt t\,k^{-1/6}}
                                  \Longrightarrow {\rm TW}_{\rm GUE}.
                                                                    \tag{3}
$$
En los mismos relojes la diferencia entre los dos perfiles extremos, dividida por esa escala, tiende a cero en probabilidad. Ambos resultados cubren $K=T^{a+o(1)}$ y $k=t^{a+o(1)}$, respectivamente, para cada $0<a<1$ fijo. En (1) se puede usar, en particular, la convención con $\beta=1+\ell^{-1/2}$, $\tau=w_K\beta^{1/3}$, $\sigma=s_K\beta^{2/3}$, con el nuevo centro $\chi$.

### 2. Encierro determinista y redondeos

Una cadena que inicia en la columna $r$ con su altura inicial puede recoger una marca en la misma columna o avanzar de una columna a la siguiente **recogiendo una marca de la nueva columna**. Se puede dejar pasar cualquier marca. El máximo de la altura inicial más el número recogido entre las cadenas que terminan en $j$ es la altura de OSBD. En efecto se verifica por inducción sobre las marcas, en ausencia de coincidencias temporales. Al procesar una marca la opción de no tomarla nunca supera la de tomarla desde la misma columna. El valor $-\infty$ se conserva si todas las opciones tienen ese valor. Esta descripción se aplica simultáneamente a los reinicios por finitud local.

Pongamos $(u,i)=\Phi(x,s)$, $(v,j)=\Phi(y,t)$ y
$$
      M=j-i+1=K(t-s)+O(1),\qquad V=v-u=T(t-s)+\tau(y-x).
$$
Para $0\le d\le M$, sea $K[d](u',v')$ el crudo de visitas a las últimas $d$ columnas, de $j-d+1$ a $j$, en el intervalo **cerrado** $[u',v']$ de [58], y $K[0]=0$. Toda cadena de visitas completas del intervalo original se realiza desde la semilla. Una cadena no vacía que viene del plano ha recogido marcas precisamente en un sufijo de las columnas, ya que sólo puede omitir su propia columna inicial antes del primer avance y todos los avances recogen marca. La cadena vacía da a lo sumo cero.

Por ejemplo, tomemos paso de tiempo $\Delta=1$ o cualquier paso determinista $0<\Delta\le1$. Sean
$$
  u^-=\Delta\lfloor u/\Delta\rfloor,\quad u^+=u^-+\Delta,\qquad
  v^+=\Delta\lceil v/\Delta\rceil,\quad v^-=v^+-\Delta .
$$
Entonces $[u^+,v^-]\subset [u,v)\subset[u^-,v^+]$ sobre el compacto para $K$ grande, incluso cuando una punta es una marca. Por tanto
$$
    K[M](u^+,v^-)\le B^{S,{\rm raw}}\le B^{G,{\rm raw}}
         \le B^{F,{\rm raw}}\le \max_{0\le h\le M}
                                      K[M-h](u^-,v^+).          \tag{4}
$$
Se usa el mismo encierro para los reinicios con puntas interiores o exteriores redondeadas en convención semiabierta, casi seguramente pues la malla fija numerable no contiene marcas. También basta ampliar ambos redondeos en un paso para hacer estrictas todas las inclusiones. De hecho el argumento siguiente admite cualquier variación acotada de esos tiempos en los dos lados de (4). La longitud de malla no se paga contando las marcas, y no se elimina ninguna de una cadena a la que todavía se le exigen visitas.

En lo que sigue se trabaja con divisor $s_K$. Usamos la notación $O_{\mathcal C}$ para constantes que admiten dependencia del compacto. Para $u',v'$ como en ambos lados de (4),
$$
   c_\ell(M-h)+b_\ell(v'-u')-\chi(z)
       =-c_\ell h +O_{\mathcal C}(\sqrt\ell+1) .                 \tag{5}
$$
En efecto el costo del redondeo de filas, incluida la fila adicional, es $c_\ell(M-K(t-s))$ y el de las puntas de tiempo es $O(|b_\ell|)$. Se aplica [57, (2)], en particular $c_\ell>0$. El término de error de (5) es $o(s_K)$.

### 3. Los sufijos que omiten pocas columnas

Sea $0\le h\le K^{1/2}$, $d=M-h$ y $l=j-d=i-1+h$. Tomemos en (1) de [58] las puntas
$$
      p'=\left(\frac{u'-l\ell}{w_K},\frac{l+1/2}{K}\right),
       \qquad q'=\left(\frac{v'-j\ell}{w_K},\frac{j+1/2}{K}\right).
$$
Sus imágenes físicas en [58] son exactamente los tiempos $u',v'$ y las filas $(l,j]$. La distancia de $(p';q')$ a $z$ es a lo sumo
$$
 C_{\mathcal C}\left(
   |\tau/w_K-1|+(1+h)K^{-2/3}+1/w_K+(1+h)/K\right)=o(1).
$$
En particular permanece en un compacto ampliado de $U$. Usando [58, (2)] en ese compacto, la continuidad de $\mathcal L$ y (5), se obtiene uniformemente en $z,h$ y los dos redondeos
$$
  \frac{K[M-h](u',v')-\chi(z)}{s_K}
       =\mathcal L(z)-\frac{c_\ell h}{s_K}+o_{\mathbb P}(1).     \tag{6}
$$
Se trata de una estimación simultánea en las coordenadas, así que puede aplicarse incluso si el sufijo se elige con los relojes. Para $h=0$ da en particular el límite del lado inferior de (4).

### 4. Cota por una recta de apoyo en ventanas de duración variable

Precisamos un corolario de [57]–[58]. Sea $d\asymp K$ una altura entera, $\mu\asymp\ell$, $u_0$ un origen determinista y
$$
                |u'-u_0|,\ |v'-u_0-d\mu|\le C w_K .
$$
En esas ventanas, con $V'=v'-u'$ y $K_d^{\rm raw}$ el núcleo sobre cualquier banda determinista de $d$ filas, se tiene, para cada $q\ge1$ fijo,
$$
 \left\|\sup_{u',v'}
      \left(\frac{K_d^{\rm raw}(u',v')-c_\ell d-b_\ell V'}{s_K}\right)_+
                                  \right\|_{L^q}\le C_q.        \tag{7}
$$
Las constantes dependen de los topes de comparabilidad, del ancho $C$ y del exponente fijo de crecimiento. En inviabilidad la parte positiva se define como cero.

Por [58, (3)] con parámetro de pendiente $\mu$ y altura $d$, trasladando el origen, vale la cota con centro $d g(\mu)+b_\mu(V'-d\mu)$ para una pendiente de apoyo determinista $b_\mu$. Las unidades en altura y espacio son comparables con $s_K,w_K$. Uniformemente se cumple
$$
        d g(\mu)+b_\mu(V'-d\mu)
                      \le d g(V'/d)+C s_K
                      \le c_\ell d+b_\ell V'+C s_K .             \tag{8}
$$
La segunda desigualdad es la de apoyo global en $\ell$. Para la primera tomamos [57] con parámetro de crecimiento $\mu$, que puede variar en un compacto de $(0,\infty)$ por $\ell$, y con grado fijo aumentado si hace falta. Tanto $\mu$ como $V'/d$ son pendientes del intervalo de [57, §1] para $d$ grande porque $V'/d=\mu(1+O(d^{-1/3}))$. Por [57, (1)] podemos sustituir las alturas de forma y la pendiente de apoyo por los correspondientes centros de [55] con error $o(s_K)$. Para $d\ge m_0(\mu)$ sirve [43, (4)] con desplazamiento acotado. Para $d<m_0(\mu)$ es la misma resta exacta de las tangentes de la referencia sin error de correctores. Se obtiene (8), luego (7). Así evitamos pagar globalmente la variación de la pendiente de apoyo entre dos razones de aspecto separadas.

### 5. Exclusión de las omisiones grandes

Pongamos $L=\ell^{1/4}$. En toda la ventana física necesaria, ampliada en tiempo por $C_{\mathcal C} K L+10$ en ambos sentidos, con probabilidad tendiente a uno todo intervalo de longitud $L$ en cada fila contiene una marca en su interior. Basta una malla entera con intervalos interiores de longitud $\ge L/2$ y usar el crecimiento polinómico fijo de la ventana. En este evento consideremos $h>K^{1/2}$, $h\le M$, y pongamos
$$
       r=\lfloor h/2\rfloor,\qquad d=M-h+r,\qquad
                  \widetilde u=u^--r L,\qquad \widetilde v=v^+ .
$$
Se tiene $d\asymp_{\mathcal C} K$ y se pueden anteponer $r$ visitas en filas consecutivas a toda cadena del sufijo de $M-h$ columnas, una marca interior en cada intervalo anterior de longitud $L$ en el orden correspondiente. Esto incluye el sufijo vacío. De aquí
$$
           K[M-h](u^-,v^+)\le K[d](\widetilde u,\widetilde v).
$$
Podemos omitir la ganancia de las nuevas marcas. Esta construcción sólo da una desigualdad, por lo que no requiere independencia entre el óptimo inicial y los intervalos añadidos.

Para cada terna de enteros $i,j,h$ usemos (7) con
$$
                    u_0=i\ell-rL,\qquad
                    \mu=(M\ell+rL)/d .
$$
Son parámetros deterministas en el ensayo de esa terna y $\mu\asymp\ell$ uniformemente. Se tiene $u_0+d\mu=(j+1)\ell$, de modo que para todas las puntas del compacto que producen esa terna se cumplen las condiciones de ventana de §4, con los dos errores espaciales $\le C_{\mathcal C}w_K$. También lo hacen si se cambian los redondeos por otros de error acotado. Hay $O_{\mathcal C}(K^3)$ ternas. Usando $q>48$ en (7), por Markov salvo fallo de probabilidad tendiente a cero se tiene simultáneamente
$$
       K[d](\widetilde u,\widetilde v)
                     \le c_\ell d+b_\ell(\widetilde v-\widetilde u)
                                                   +s_K K^{1/12}.
$$
Al restar $\chi(z)$ y aplicar (5) resulta
$$
   K[M-h](u^-,v^+)-\chi(z)
        \le -c_\ell(h-r)+b_\ell r L + O_{\mathcal C}(\sqrt\ell+1)
                                              +s_K K^{1/12}.
$$
El lado derecho dividido por $s_K$ tiende a $-\infty$ uniformemente, ya que $h-r\ge h/2$, $b_\ell\le2$, $L=o(\sqrt\ell)$, $c_\ell\sim\sqrt\ell$ y $h/K^{1/3}>K^{1/6}$. Quedan excluidas las omisiones grandes. La estimación conserva su fuerza para $K$ de crecimiento lento, al haber unido sólo un polinomio en $K$ de ensayos de (7).

### 6. Ley conjunta, perfiles y una altura

Por (4), (6) y §5 el límite es el mismo para semilla y plano, simultáneamente en el compacto, pues $\mathcal L$ tiene norma finita allí casi seguramente y $c_\ell>0$. La monotonía encierra toda elección de perfil, incluso con un perfil distinto en cada punto de evaluación. Esto demuestra (2) con $s_K$. Multiplicando por $s_K/\sigma\to1$ se obtiene (2) en la convención de (1).

El supremo sobre los perfiles en (2) se reduce al mayor de los errores para $S,F$. Las evaluaciones de estos dos campos son conjuntamente medibles en parámetros y relojes, por el algoritmo de marcas en la caja con sus convenciones en las puntas. El resto de las cuestiones de medibilidad y de interpolación se tratan como en [58, §5]. Concretamente, sobre un compacto ampliado, con probabilidad tendiente a uno todos los vértices son simultáneamente finitos para todo perfil. Sólo allí se emplea la monotonía para las interpolaciones, que fuera de ese evento podrían perder el orden al sustituir los valores no finitos por cero. En los vértices no admisibles o no finitos se interpola con el valor cero. La diferencia con el campo crudo sobre el compacto original tiende a cero en probabilidad, por (2) en el ampliado y la continuidad uniforme del límite allí. Las interpolaciones convergen en ley en $C(U)$ por agotamiento por compactos. Si las elecciones medibles de perfiles usan además otra fuente de información, basta comparar sus interpolaciones con las de la semilla en la ley original en los vértices. La diferencia está dominada por la de los extremos en el evento de finitud común. Así no hay que reconstruir en el acoplamiento información adicional a los relojes.

A tiempo determinista $t$ casi seguramente no hay marca, de modo que $h_G(t-,k)=h_G(t,k)$ para todos los perfiles. Para (3) se toman $K=k$, $T=t$, $\ell=t/k$, $\tau=w_K$ y $\sigma=s_K$. Tras trasladar las columnas a $0,\ldots,k-1$ usamos los puntos $(0,0)$ y $(\ell/w_K,(k-1)/k)$. La imagen física es exactamente $(0,0)$ y $(t,k-1)$ y el centro es
$$
           (k-1)g(\ell)+b_\ell\ell=k g(\ell)-c_\ell .
$$
Por (2), $c_\ell/s_K\to0$ y la continuidad de $\mathcal L$, el límite es $\mathcal L(0,0;0,1)$, de ley Tracy–Widom GUE por la normalización de [Dauvergne, Ortmann y Virág, Defs. 1.2 y 1.4 y Teo. 2.3](https://arxiv.org/pdf/1812.00309v7). Las dos alturas extremas convergen juntas a la **misma** variable y su diferencia normalizada tiende a cero en probabilidad en la ley gráfica. No se afirma integrabilidad de la altura de la semilla en caso de inviabilidad.

Si $K=T^{a+o(1)}$ con $0<a<1$ fijo, entonces $\ell\to\infty$ y $K=\ell^{a/(1-a)+o(1)}$, por lo que se puede fijar un grado $\nu$ suficientemente grande. La misma cuenta vale para $k$ y $t$. El argumento no da uniformidad en grados que divergen con $\ell$ ni cubre pendiente temporal acotada.

---

<a id="capitulo-60"></a>

## [60] El centro físico y el sentido de la convergencia

Reunimos consecuencias de [55]–[59]. El objetivo es precisar el centro de la altura original, obtener la convergencia casi segura en un acoplamiento y delimitar cuándo se pueden tomar momentos. Estas consecuencias son posteriores a los dos teoremas principales.

### 1. Dos descripciones del centro

En los parámetros de [57, §1] se puede reforzar [57, (1)] a
$$
       d|g(\lambda)-A_d(\lambda)|+w_d|b_*-B_d(\lambda)|
               \le C_\nu s_d\widetilde e_d
               \qquad(b_*\in\partial^+g(\lambda)).              \tag{1}
$$
Para $d\ge m_0$ esto vale asimismo con los dos coeficientes de medias de caja de [55, (3)]. En efecto, para $q=\lfloor\ell^{\nu+2}\rfloor$ se tiene
$$
     q|g(\mu)-A_q(\mu)|\le C\ell^{1/10}s_q(\mu)
                      \qquad(0.9\ell\le\mu\le1.1\ell)
$$
por [57, (7) y §4]. Usemos esta cota en $\lambda$ y $\lambda\pm w_q(\lambda)/q$, que están en ese intervalo. Por [43, (4)] a desplazamientos $\pm1$, las dos diferencias de valores de $g$ respecto de la recta por $g(\lambda)$ con pendiente $B_q(\lambda)$ son de módulo $\le C\ell^{1/10}s_q/q$. La desigualdad de apoyo en los dos sentidos da $w_q|b_*-B_q|/s_q\le C\ell^{1/10}$. Para $m_0\le d\le\ell^\nu$, [55, (2)] da entonces
$$
       \frac{w_d}{s_d}|b_*-B_d|
               \le C e_d+C\ell^{1/10}(d/q)^{1/3}\le C' e_d.
$$
Para $d<m_0$ se aplica la cota en $m_0$ y la monotonía de $w_d/s_d$ en $d$. Con la primera mitad de [57, (1)] resulta (1). Para los coeficientes de caja se usa [55, (4)].

En particular en [59, (1)] se puede usar en lugar del par $g(\ell),b_\ell$ el de medias de [55, (3)] con $d=\lfloor K\rfloor$ si $d\ge m_0$, y el par $\ell+2\sqrt\ell,1+\ell^{-1/2}$ si $d<m_0$. La variación del centro dividida por $\sigma$ en cualquier compacto es $O(\widetilde e_d)$ porque $K/d\to1$ y $\tau\sim w_K$. Para [59, (3)] se hace el mismo cambio con $d=k$. Estas recetas usan la media real con cero en inviabilidad y restan la media browniana sin sustituirla por su primer término asintótico.

Otra descripción usa directamente la altura del plano de [59]. Para toda $\lambda$ suficientemente grande,
$$
        \lim_{m\to\infty}\frac{h_F(m\lambda,m)}m=g(\lambda)
                                 \quad\text{en }L^1.             \tag{2}
$$
También vale con $m+1$ columnas y la misma duración y divisor. En particular se puede definir $b_\ell$ como la derivada derecha de esta forma del plano para $\ell$ grande. Aquí el límite de definición es a pendiente dada. El control cuando ésta varía con la altura procede de [57].

Para probar (2), sea $M=m$ o $m+1$. Los tiempos deterministas no son marcas casi seguramente. La altura del plano es el máximo de cero y los pesos de visita a las últimas $d$ columnas, $1\le d\le M$, sobre $[0,m\lambda]$. La desigualdad superior es la de [59, §2] y se alcanza cada peso viable iniciando en la primera columna de ese sufijo. El peso con cero en inviabilidad para $d=M$ da una minoración que, dividida por $M$, converge en $L^1$ a $g(\lambda)$ por [56, (2)].

Para mayorar fijemos $J\ge1$ entero y redondeemos cada $d$ hacia arriba al primer $D_j=\lceil jM/J\rceil$ que lo alcance, $1\le j\le J$. Las $r=D_j-d\le M/J+1$ visitas adicionales se pueden anteponer en $[-2M/J,0)$, salvo fallo para ese $d$ de probabilidad a lo sumo
$$
       2^r e^{-M/J}\le 2e^{-(1-\log 2)M/J}
$$
por la exponencial de parámetro $1/2$ de la suma de los tiempos de primeras visitas de [56, §2]. Para $r=0$ se omite el ensayo. Haciendo la unión sobre $d$ antes de escoger el sufijo, en el acierto el plano queda acotado por el máximo de los $J$ pesos con cero en inviabilidad de las últimas $D_j$ filas en $[-2M/J,m\lambda]$. En el fallo el plano dividido por $M$ tiene contribución a la media tendiente a cero por Cauchy–Schwarz y [56, (3)] para el libre.

Pongamos $x_j=j/J$. Con $J$ fijo cada peso de la lista dividido por $M$ converge en $L^1$ a $x_jg((\lambda+2/J)/x_j)$ por [56, (2)], y también converge el máximo de la lista al de sus límites. Por apoyo en $\lambda$,
$$
   x_jg((\lambda+2/J)/x_j)
       \le g(\lambda)-(1-x_j)c_\lambda+2b_\lambda/J
       \le g(\lambda)+2b_\lambda/J ,
$$
donde $c_\lambda=g(\lambda)-\lambda b_\lambda>0$ para $\lambda$ grande por [57, (2)]. Haciendo crecer $J$ se obtiene convergencia a cero en media de la parte positiva del exceso sobre $g(\lambda)$. La minoración previa y $M/m\to1$ concluyen la prueba.

### 2. Acoplamiento casi seguro con los relojes

A lo largo de cada sucesión de parámetros de [59] se puede elegir un acoplamiento en que las convergencias de [58, (2)] y [59, (2)] valen **casi seguramente en todo compacto**. Para [59] se incluye el supremo en los perfiles y, si se quiere, en cambios acotados de ambas puntas de tiempo físico, con el centro original. Se preserva la ley gráfica en cada índice de la sucesión. Se permite cambiar la dependencia entre índices.

En efecto, para $j\ge1$ tomemos $C_j=[-j,j]^4\cap\{t-s\ge1/j\}$ y, en la ley original de la realización de índice $n$, una interpolación continua $F_n$ de [58, §5] de malla de paso tendiente a cero. Para un cambio $r=(r_1,r_2)$ de los tiempos de [59] sea $B^G_{n,r}$ el campo con esas nuevas puntas y sin cambiar $\chi,\sigma$. Tomemos
$$
 \begin{split}
 Z_{n,j}=\min\Big(1,\max\Big\{
      &\sup_{C_j}|\mathcal H_{\ell,K}-F_n|,\ 
        \sup_{z\in C_j,\ |r_1|,|r_2|\le j,\ G=S,F}
                         |B^G_{n,r}(z)-F_n(z)|\Big\}\Big).
 \end{split}                                                      \tag{3}
$$
Las cajas no admisibles y los valores no finitos dan error infinito antes de truncar. Para $j$ fijo, $Z_{n,j}\to0$ en probabilidad por [58]–[59]. En efecto los extremos $S,F$ simultáneos para todos esos cambios se encierran usando los intervalos cerrados con ambas puntas desplazadas hacia adentro o hacia afuera en $j+1$, por [59, §§2–5]. Los supremos son medibles en la compleción de la ley de los relojes por la misma proyección de [58, §5], ahora incluyendo $r$. Tomamos versiones borelianas de los escalares.

Por convergencia en ley de las interpolaciones y convergencia en probabilidad del vector de errores para la topología producto,
$$
      (F_n,(Z_{n,j})_{j\ge1})\Longrightarrow
                  (\mathcal L,0)
             \quad\text{en } C(U)\times[0,1]^{\mathbb N}.
$$
Este espacio es polaco con la topología localmente uniforme en la primera componente. Aplicamos la representación de Skorohod y después recuperamos todas las filas en cada índice por desintegración como en [58, §3]. Las versiones elegidas coinciden con los verdaderos supremos casi seguramente para todos los $n,j$ por numerabilidad. En cada $C_j$ los errores antes de truncar tienden así a cero y los campos son finalmente finitos. La monotonía entre semilla y plano y el hecho de que todo compacto de $U$ está en algún $C_j$ dan la afirmación. La conclusión se transfiere a las interpolaciones de cualquier selección de perfiles en esos relojes por el módulo de continuidad del límite.

### 3. Momentos después de poner un piso en la altura cruda

Escribamos $B_+^G$ para [59, (1)] con $\max(0,B^{G,{\rm raw}})$ en vez de $B^{G,{\rm raw}}$, **antes del centrado**. Para todo $1\le p<\infty$ y compacto $\mathcal C\subset U$,
$$
       \left\|\sup_{z\in\mathcal C}\sup_{S\le G\le F}
                 |B_+^G(z)-\mathcal L(z)|\right\|_{L^p}
                              \longrightarrow0                  \tag{4}
$$
en el acoplamiento de §2 o en el de [59]. En el plano la modificación no tiene efecto. Para la semilla sin piso, a altura fija con más de una columna hay probabilidad positiva de inviabilidad. No se infieren momentos de esa versión.

Probemos primero que la norma en $\mathcal C$ del campo de [58, (1)] con $K^0$ en el numerador antes de centrar tiene momentos uniformes de todos los órdenes fijos para $n$ grande. En [58, §4] fijemos $l_0$ tal que los pares de puntas interiores y exteriores en [58, (8)] estén en un compacto ampliado de $U$. Denotemos por $Y_{n,l}$ el máximo de las normas absolutas centradas y divididas por $s_K$ de todos los enlaces de nivel $l$ con el piso negativo de [58, §2]. Por la cuenta de pruebas de [58, §4] y [58, (3)] se tiene
$$
             \|Y_{n,l}\|_{L^k}\le C_k\delta_l^{1/3-4/k}.
$$
Se usan las ventanas del último nivel también para la coordenada móvil. Para $k>12$ la serie de las cotas es sumable uniformemente. Con viabilidad simultánea de las cajas, de los enlaces y de los pares interiores y exteriores, [58, (8)] vale con error aleatorio $2\sum_{l=l_0}^L Y_{n,l}$ por la misma concatenación. Los valores de la lista finita del nivel inicial con piso negativo tienen momentos uniformes por [58, (3)–(4)]. En el evento considerado todos los pisos coinciden con el crudo. En el complemento, de probabilidad $O_A(\ell^{-A})$ para cada $A$ por [44, §2], bastan las cuentas en la ventana total y el tamaño polinómico del centro y del piso, por Cauchy–Schwarz. Por aumento de $k$ se obtiene la afirmación para cualquier orden.

Volvamos a [59, (4)] con divisor $s_K$. Para el lado inferior aplicamos el piso cero y para el superior lo da ya la rama vacía. El lado inferior y el máximo de los pesos con piso cero para $0\le h\le\sqrt K$ en el superior se controlan por la estimación recién probada en el compacto ampliado de [59, §3]. Para el superior sólo necesitamos la parte positiva del exceso sobre $\chi$, de manera que se descarta el término $-c_\ell h$ de [59, (5)]. En todos estos casos el resto determinista dividido por $s_K$ es acotado.

Para $h>\sqrt K$, en el evento de ausencia de huecos de [59, §5], la probabilidad de que alguna de esas ramas supere $\chi(z)+s_K x$ en algún $z\in\mathcal C$, con $x\ge0$, es a lo sumo
$$
                        C_q K^3(x+c K^{1/6})^{-q}.
$$
En efecto la penalización $c_\ell(h-\lfloor h/2\rfloor)$ menos el término de duración adicional y los errores de redondeo es $\ge c s_K K^{1/6}$ para $K,\ell$ grandes. Se aplica [59, (7)] uniendo sobre las mismas ternas deterministas. La integral contra $k x^{k-1}\,dx$ es $O(K^{3+(k-q)/6})$ con $q>k+18$. El evento de huecos tiene probabilidad menor que toda potencia fijada de $\ell^{-1}$ y se paga como antes por cuentas y centros. Esto prueba la acotación en momentos para la norma de $B_+^G$ incluso con el supremo en $G$, al usar $\sigma\sim s_K$.

La convergencia en probabilidad en (4) se tiene porque la semilla vale al menos cero en todo el compacto con probabilidad tendiente a uno. El límite tiene momentos de la norma de todos los órdenes por Fatou en una subsucesión casi segura. La integrabilidad uniforme obtenida aumentando el orden demuestra (4). En particular se obtiene la convergencia de todos los momentos puntuales de la altura con piso cero centrada y escalada como en [59, (3)], aplicando (4) en un compacto que contiene la sucesión de argumentos allí usada y la continuidad del límite.

### 4. Columnas omitidas al inicio

Para cada compacto y cada $\varepsilon>0$, con probabilidad tendiente a uno ninguna cadena que omita al menos $\varepsilon K^{1/3}$ columnas antes de su primera marca puede quedar a menos de $\eta_K s_K$ del óptimo del perfil que la admite, donde $\eta_K\ge0$ es determinista y tiende a cero. Se incluye la cadena vacía como omisión de todas las columnas. La estimación es simultánea en los perfiles.

En efecto [59, (6)] en el extremo inferior y en los superiores con $\varepsilon K^{1/3}\le h\le\sqrt K$ separa los valores, en unidades $s_K$, por al menos $\varepsilon c_\ell/\sqrt\ell-o_{\mathbb P}(1)$. Para las demás omisiones grandes la penalización tiende a infinito en esas unidades por [59, §5]. El valor inicial de una cadena es a lo sumo cero. El resultado limita la omisión de columnas en las cadenas casi óptimas, sin imponer que haya una marca en la primera columna de toda cadena de la semilla.

---

<a id="capitulo-61"></a>

## [61] Costo logarítmico de los perfiles y de las convenciones de borde

Damos una transferencia gráfica que requiere sólo las estimaciones cortas de [44, §§2–4.1] y el conteo de [56, (3)]. En particular las estimaciones de esta nota se prueban antes de la inducción de [55]. Un óptimo del plano no puede omitir muchas filas al comienzo. En los dos extremos se puede conservar el segmento central de la cadena e insertar las visitas faltantes en intervalos de longitud logarítmica.

### 1. Resultado

Sean $\ell\to\infty$, $\Lambda=\log(2+\ell)$. Fijemos $0<c<C<\infty$, $B\ge0$, un grado $P\ge1$ y una precisión $A>0$. En una misma realización de los relojes independientes de tasa uno consideremos todas las bandas de $M\ge1$ columnas consecutivas con índices en $[-\ell^P,\ell^P]$ y tiempos en esa misma ventana, con
$$
   c\ell M\le v-u\le C\ell M,\qquad
      u\le u'\le u+B\Lambda,\qquad v-B\Lambda\le v'\le v .
$$
Se pueden trasladar las ventanas por orígenes deterministas. Para un intervalo temporal $I$ escribimos $K[d](I)$ para el valor crudo de visitas a las últimas $d$ columnas de la banda, con $K[0]=0$. Las puntas que se admiten están indicadas por los corchetes. En particular $K[M]([u,v])$ es el núcleo de [44, §2]. Sea
$$
                  U=\max_{0\le h\le M} K[M-h]([u,v]).
$$
Hay constantes $C_A<\infty$ y $c_1>0$ tales que, con probabilidad $\ge1-O_A(\ell^{-A})$, simultáneamente en todos esos datos,
$$
  K[M]((u',v'))>-\infty,\qquad
            0\le U-K[M]((u',v'))\le C_A\Lambda,                 \tag{1}
$$
$$
  K[M-h]([u,v])\le K[M]([u,v])-c_1 h\sqrt\ell
                        \qquad(C_A\Lambda\le h\le M).            \tag{2}
$$
Las constantes admiten dependencia de los parámetros fijos del enunciado. El umbral de $\ell$ también puede depender de ellos.

Toda caja de OSBD entre esos dos intervalos, en cualquiera de las convenciones de inclusión de puntas y con $S\le G\le F$, queda entre los dos valores de (1). En efecto desde la semilla se puede tomar cualquier cadena de visitas completas, y desde el plano las columnas con marcas de una cadena no vacía forman un sufijo, por [59, §2]. El plano en el intervalo cerrado realiza $U$. La diferencia de dos alturas cualesquiera, incluso con perfiles y tiempos elegidos según los relojes, es por tanto de módulo $\le C_A\Lambda$ en el acierto. Por (1)–(2) una cadena que omita $h\ge C_A\Lambda$ columnas antes de su primera marca queda al menos a $c_1 h\sqrt\ell/2$ del óptimo del perfil que la admite, para $\ell$ suficientemente grande. Se cuenta como omisión de todas las columnas el caso de la cadena vacía.

### 2. Estimaciones en una sola realización

Usaremos en las pruebas bandas de $d$ columnas cualesquiera, y escribiremos $P_d^{\rm lib}$ para el máximo libre de Poisson con puntas cerradas. Las constantes $c',C'$ para pendientes comparables con $\ell$ se toman desde el comienzo con holgura suficiente, por ejemplo $c'=c/100$ y $C'=100C$. Todas las cotas de esta sección se imponen simultáneamente en una ventana polinómica ampliada, para bandas también en el orden revertido junto con la inversión de tiempo. La familia de relojes tiene la misma ley tras esta inversión. Hay sólo dos sentidos a ensayar.

Para $\theta\in[c'\ell,C'\ell]$, $0\le V\le 4d\theta$ y origen $w$, se tiene
$$
 \begin{split}
 P_d^{\rm lib}(w,w+V)
 &\le \mathcal T_{d,\theta}(V)
      -c_2 d\sqrt\theta\left(\sqrt{V/(d\theta)}-1\right)^2
      +C_A d\sqrt\ell\, E_d ,\\
 E_d&=(\Lambda/d)^{2/3}+\ell^{-1/200},\\
 \mathcal T_{d,\theta}(V)&=d\sqrt\theta+(1+\theta^{-1/2})V .
 \end{split}                                                     \tag{3}
$$
Para $V/d\in[c'\ell,C'\ell]$,
$$
              K_d^{\rm raw}((w,w+V))
             \ge V+2\sqrt{dV}-C_A d\sqrt\ell\, E_d .            \tag{4}
$$
Aquí $K_d^{\rm raw}$ denota las visitas a esa banda, con el intervalo abierto mostrado. La probabilidad del fallo conjunto de (3)–(4) es $O_A(\ell^{-A})$.

En efecto, si $d\le m_b=\lfloor\ell^{1/20}\rfloor$, para extremos enteros separados por $V\le 4C'd\ell+2$ se puede tomar el factor de la primera parte del error en [44, (6c)] igual a $C_A\Lambda^{2/3}$. La variable $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ tiene cola $\le C_3\exp(-c_3 a^{3/2})$ al nivel $a$, por [DOV, Teo. 2.5] y la ley de la línea superior. Se usa [44, (4)] para el error adicional $C d\ell^{31/100}$ y se suman fallos de potencia suficientemente alta sobre las bandas y pares enteros. Las longitudes necesarias caben en $O(\ell^{21/20})$. El paso a extremos arbitrarios usa intervalos mayores para (3) y estrictamente interiores para (4), con cambios de duración de a lo sumo cuatro. La variación de la forma $V+2\sqrt{dV}$ es $O(1+\sqrt d)$. Para la cota inferior en los intervalos interiores también vale [44, (4a)] con pérdida $O_A(d^2\Lambda)$. Ambos costos y $C d\ell^{31/100}$ son $o(\sqrt\ell\,d^{1/3})$ uniformemente para esas alturas. El primer error en (6c) es $\le C_A\Lambda^{2/3}\sqrt\ell\,d^{1/3}$. La identidad exacta al restar la tangente de [43, §2] da (3), y queda también (4).

Si $d>m_b$, se divide en $\lceil d/m_b\rceil$ bandas equilibradas de alturas entre $m_b/3$ y $m_b$. Se usa [44, (6a)] en los tiempos de corte de una trayectoria libre, que ahora podrían dar duraciones parciales arbitrarias. Se suma la tangente común y se aplica Jensen a $(\sqrt x-1)^2$ con pesos proporcionales a las alturas. Para la cota inferior se concatenan visitas completas con cortes proporcionales, aplicando (4) para las bandas cortas con su pendiente común. Los errores tras dividir por $d\sqrt\ell$ están acotados por un polilogaritmo por $m_b^{-2/3}$, que es $o(\ell^{-1/200})$. Esta prueba de (3) en altura grande funciona para el libre entero, incluidas las omisiones. Las uniones se hicieron en las estimaciones de los bloques cortos antes de tomar los cortes.

### 3. Duración de los extremos de un óptimo

En el acierto de (3)–(4), consideremos una cadena óptima de visitas completas en $d$ columnas con duración $V=d\theta$, $\theta\in[c\ell,2C\ell]$. Permitimos en esta sección cualquier convención en las puntas. Sea $R=\lceil C_4\Lambda\rceil$ con $C_4$ suficientemente grande según las constantes de (3)–(4). Dados $R\le h\le d$, al dividir sucesivamente el número de columnas por dos redondeando hacia abajo, sea $p$ la primera altura $<2h$ de la lista que empieza en $d$. Así $h\le p<2h$. Si $p<d$, el tiempo transcurrido hasta la última marca de las primeras $p$ columnas está entre
$$
                        c\ell p/2\quad\text{y}\quad 4C\ell p .    \tag{5}
$$
Si $p=d$ se usa toda la duración $V$ con esas mismas cotas. Desde el otro extremo se acota del mismo modo la duración $v-a_2$, donde $a_2$ es el primer tiempo en el orden cronológico original que la cadena eligió en las últimas $p$ columnas. Es la última marca de ese grupo al recorrer la cadena en tiempo invertido. Si $p=d$, se toma de nuevo la duración entera.

Para probarlo tomemos una etapa de altura $l\ge2h$ y pendiente actual $\theta_l$ en $[c\ell/2,4C\ell]$. Cortamos después de $i=\lfloor l/2\rfloor$ columnas, en el tiempo de la última marca de esas columnas, y sea $r$ el tiempo utilizado hasta ese corte desde la punta inicial. Este prefijo es óptimo en su intervalo, con la misma convención a la izquierda y punta derecha cerrada. Si se lo mejorara, la marca siguiente de la cadena original sería estrictamente posterior y se podría concatenar. En la primera etapa la optimalidad es la hipótesis, y en cada etapa siguiente se usa esta observación.

La altura de toda la etapa es al menos (4) en duración $l\theta_l$. Se mayora por (3) en las dos partes con la misma $\theta_l$, pudiendo usar puntas cerradas. Las duraciones no superan tres veces la nominal de cada parte. Al cancelar la tangente y retener la pérdida de la primera,
$$
      \left|\sqrt{\frac{r}{i\theta_l}}-1\right|
                  \le C_A\left[(\Lambda/l)^{1/3}
                                         +\ell^{-1/400}\right]. \tag{6}
$$
Las cotas de los cocientes se pueden multiplicar durante todas las divisiones. En detalle, la suma de los lados derechos es a lo sumo
$$
                C'_A\left[(\Lambda/h)^{1/3}
                                          +\Lambda\ell^{-1/400}\right]
$$
por la progresión geométrica de alturas y el número polinómico de columnas. Eligiendo primero $C_4$ y luego $\ell$ grande se hace menor que $1/10$. Ya en cada sublista, el producto de las razones de pendientes queda entre $1/2$ y $2$, usando $|\log(1+x)|\le2|x|$ para $|x|\le1/2$ y el cuadrado en (6). Esto valida en cada paso el rango usado para $\theta_l$ y prueba (5). La inversión simultánea de columnas y tiempo prueba la afirmación sobre el otro extremo.

### 4. Las omisiones grandes tienen un déficit estricto

Aumentemos $C_4$ si hace falta. Sea $R\le h\le M$ y $d=M-h$. Si $h>M/2$, el peso de cualquier sufijo de $d$ columnas es a lo sumo el libre en las últimas $d'=\lceil M/2\rceil$ columnas. Esto incluye el sufijo vacío. Usemos (3) con $\theta=(v-u)/M$ en esas $d'$ columnas y (4) en las $M$ columnas. La duración no supera $2d'\theta$. La diferencia a favor del intervalo completo es al menos
$$
                  (M-d')\sqrt\theta-C_A M\sqrt\ell\, E_M .
$$
Como $M\ge R$, $M-d'\ge M/3$ y $E_M\le C_4^{-2/3}+\ell^{-1/200}$, se obtiene (2) en este caso.

Si $h\le M/2$ y el sufijo es viable tomemos un óptimo de visitas en sus $d$ columnas, a pendiente $(v-u)/d\in[c\ell,2C\ell]$. Tomemos $p$ de §3 con el mismo $h$. Sea $r$ la duración de (5), usando $r=v-u$ si $p=d$. En las primeras $p$ columnas del sufijo el peso es a lo sumo el libre en tiempo $r$. En las primeras $p+h$ columnas de la banda original se pueden exigir todas las visitas en el mismo tiempo $r$. Las dos pendientes son comparables con $\ell$ en el rango de §2. Por (3) en la tangente propia y (4), esta sustitución gana al menos
$$
       2\sqrt r\,(\sqrt{p+h}-\sqrt p)
                          -C_A h\sqrt\ell\, E_h
                         \ \ge\ c_1 h\sqrt\ell .                 \tag{7}
$$
En efecto $p\in[h,2h)$ y la diferencia de raíces es $h/(\sqrt{p+h}+\sqrt p)$. El resto de la cadena se conserva, ya que (4) permite usar el intervalo abierto. El argumento de (7) sirve para cualquier óptimo elegido en el sufijo. Si es inviable, (2) es inmediata. La cota resulta simultánea en todos los $h\ge R$.

### 5. Recuperar las visitas en dos intervalos cortos

Fijemos $C_5$ suficientemente grande, después de $C_4$, y pongamos $L=C_5\Lambda$. Con probabilidad $\ge1-O_A(\ell^{-A})$ se cumplen ambas condiciones siguientes.

* En todo intervalo abierto de duración $L$ se pueden visitar en orden todas las columnas de cualquier banda de altura $\le3R$.
* El libre de Poisson en una banda de altura $\le3R$ y duración $\le L+B\Lambda$ es a lo sumo $C_6\Lambda$.

Para la primera condición tomamos subintervalos con punta inicial entera estrictamente interior y longitud $L-2$. La duración de las primeras visitas tiene ley de suma de a lo sumo $3R$ exponenciales de tasa uno por [56, §2]. La probabilidad de demora para cada prueba es a lo sumo $2^{3R}\exp(-(L-2)/2)$. Se aumenta $C_5$ para la unión polinómica. Para la segunda condición se redondea el origen hacia abajo y se usa [56, (3)] para toda duración hasta $L+B\Lambda+2$, aumentando $C_6$ para la misma unión. Se pueden sumar los fallos con los de §2.

Consideremos en esta realización una cadena que da $U$. Por §4 debe tener $h<R$ omisiones iniciales, con $d=M-h$ columnas visitadas. El valor de las visitas completas es finito por (4), por lo que la cadena es no vacía. Borremos de ella las marcas que no pertenezcan al intervalo cerrado
$$
                            [u'+L,v'-L].                         \tag{8}
$$
Este intervalo tiene longitud positiva para $\ell$ grande, incluso con $M=1$.

Si $d\ge2R$, la cadena era óptima para su sufijo, con pendiente en $[c\ell,2C\ell]$ porque $h<R$. Usamos §3 con parámetro $R$ en lugar de $h$. Las primeras y las últimas $p$ columnas del sufijo son disjuntas ya que $p\le\lfloor d/2\rfloor$, y $R\le p<2R$. La última marca de las primeras $p$ está después de $u'+L$ y la primera de las últimas $p$ está antes de $v'-L$, por (5). Estas dos marcas están en el orden indicado, así que ambas se conservan. En la izquierda todas las marcas borradas pertenecían a las primeras $p$ columnas del sufijo y en la derecha a las últimas $p$. Por tanto se borran a lo sumo $2 C_6\Lambda$ marcas. Quedan visitadas filas consecutivas y las que faltan en cada extremo son a lo sumo $h+p$ y $p$, respectivamente.

Si $d<2R$, se tiene $M<3R$. También en este caso se borran a lo sumo $2 C_6\Lambda$ marcas por la segunda condición. Si queda alguna, las columnas que conserva la cadena son consecutivas por ser un segmento temporal de la cadena original.

En los dos casos se pueden completar las visitas faltantes al comienzo en $(u',u'+L)$ y al final en $(v'-L,v')$, por la primera condición. Si no quedó ninguna marca, necesariamente $M<3R$ y alcanza el primer intervalo para completar todas las visitas. El orden temporal es estricto incluso cuando una marca conservada cae en una de las puntas de (8). Esto prueba (1). En particular se utilizó un costo del libre en una banda corta. Sumar las cuentas de todas sus columnas sin imponer el orden de tiempos daría una cota cuadrática en el logaritmo.

### 6. Aplicación al campo

Tomemos los parámetros de [59, (1)]. En cualquier compacto $\mathcal C\subset U$ de los teoremas del campo, las ventanas requeridas son polinómicas en $\ell$, hay $M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1\asymp K$ columnas y la duración por columna es comparable con $\ell$ uniformemente. Apliquemos (1) ampliando los dos extremos de tiempo para cubrir las convenciones y los redondeos, incluso todas las perturbaciones de ambos tiempos de módulo $\le B_0\Lambda$ para $B_0$ fijo. Se usa por ejemplo $B=2B_0+4$ en §1 y se amplía el compacto de pendientes para absorber el cambio de duración total.

Como consecuencia directa, el valor crudo de visitas completas con puntas cerradas en los tiempos nominales y cualquiera de las alturas de OSBD en esas cajas distan simultáneamente a lo sumo $C_A\Lambda$ con probabilidad $\ge1-O_A(\ell^{-A})$. Tras dividir por $s_K=\sqrt\ell\,K^{1/3}$ la cota tiende a cero. Para pasar de [58, (2)] a [59, (2)] basta así el cambio de argumentos de [59, (6)] con $h=0$ y (1) de esta nota. No se necesita la estimación sobre cajas más cortas de [59, (7)] en esta ruta.

También hay una comparación en momentos aplicando el piso cero a ambas alturas crudas. Para cualquier $q\ge1$ fijo, la norma en $L^q$ del supremo de la diferencia absoluta sin dividir es $O_q(\Lambda)$. En efecto, en los fallos las alturas con piso cero están entre cero y la cuenta total de marcas de la ventana ampliada, cuyos momentos fijos son a lo sumo polinómicos en $\ell$. Se toma $A$ suficientemente grande según el grado y $q$ y se usa Cauchy–Schwarz. El supremo en perfiles se reduce a los dos perfiles extremos y los supremos en parámetros se pueden leer en la compleción como en [58, §5]. Sin piso el valor $-\infty$ impide la conclusión de momentos.

---

<a id="capitulo-63"></a>

## [63] Densidad uniforme para dos perfiles y probabilidad de una desviación inferior

Se mejora [38, (1)] sin recurrir a la estimación de pisos en el máximo. El argumento usa logconcavidad de la función de distribución y asociación de las restricciones superiores en cajas de tiempos. El punto que requiere una cota nueva es la probabilidad de que **todas** las trayectorias den un valor bajo, uniformemente en el número de filas.

### 1. Enunciado

Sea $P_m$ de [28, (1)] y $P_\infty=\mathcal S$ la hoja de Airy parabólica. Sean $f,g$ semicontinuos superiores de máximos reales, admitiéndose el valor $-\infty$, con soportes en dos intervalos de longitud a lo sumo uno de centros $x_*,y_*$. Hay constantes absolutas $m_*,C$ tales que si $m\ge m_*$ y
$$
                  1/2\le 1+2(y_*-x_*)m^{-1/3}\le 2
$$
con $m^{-1/3}=0$ en el caso infinito, entonces para todo $u>0$,
$$
       \sup_v\Pr\{ f\star P_m\star g\in[v,v+u]\}\le C u .       \tag{1}
$$
La cota es uniforme incluso para perfiles aleatorios y umbral conjuntamente independientes del núcleo, por condicionamiento. Para soportes en intervalos de longitud $\le R$ con $R\ge1$ se puede tomar $CR^2 u$ si la condición sobre centros se verifica para las piezas de una cubierta por intervalos cerrados de longitud a lo sumo uno, a razón de a lo sumo $1+\lceil R\rceil$ por lado. Basta ensayar en qué par de piezas se realiza el máximo, omitiendo las restricciones vacías.

Una estimación usada en la prueba tiene interés por separado. Para todo $m\ge m_*$, incluido infinito, y todo $r\ge0$,
$$
        \Pr\{\sup_{[-1,1]^2}P_m\le-r\}
                    \ge \exp\{-C(1+r)^3\}.                       \tag{2}
$$
Las dos cotas se prueban primero para $m$ finito. Como en [38, §1] se reducen los dos intervalos de (1) a $[-1,1]$. En efecto normalizar el tiempo por la duración del par central lleva las coordenadas a $(x-x_*)/t_0,(y-y_*)/t_0$ con $t_0=1+2(y_*-x_*)m^{-1/3}$. El cambio de centro es afín y se reparte entre perfiles, y el núcleo nuevo está multiplicado por $\sqrt{t_0}$. Se puede restar a cada perfil su máximo ajustando el umbral. Así, en la demostración de (1) suponemos $\max f=\max g=0$ en el cuadrado fijo.

### 2. Control de una caja de una franja

Escribamos $\psi(z)=z^2/(1+|z|)$, convexa, par y nula en cero. Para $d$ filas definimos
$$
 Q_d(x,y)=P_d(x,y)+c_0\psi(y-x),\qquad
 T=1+2(y-x)d^{-1/3}.
$$
Tomamos $P_d=-\infty$ si $T<0$. Para $T=0$ el peso sin centrar es cero. Existen $c_0>0$, $d_0$ entero, $\delta\in(0,1)$ y $p_0>0$ tales que, en todo cuadrado $B$ de lados paralelos a los ejes, longitud $\delta$ y centro $(a,b)$, con $d\ge d_0$,
$$
 \begin{split}
       \Pr\{\sup_B Q_d\le -1\}&\ge p_0,\\
       \Pr\{\sup_B Q_d> -1+h\}&\le C_p(1+|b-a|+h)^{-p}
                                      \qquad(h\ge0,\ p\ge1).
 \end{split} \tag{3}
$$
Los supremos se restringen a la parte de duración no negativa. Una caja enteramente inviable no impone ninguna restricción.

Para abreviar escribamos $D=|b-a|$ y $T_*=1+2(b-a)d^{-1/3}$. La pérdida determinista en las unidades de [28, (1)] es
$$
 J_d(z)=d^{2/3}\left(\sqrt{1+2zd^{-1/3}}-1\right)^2
       =\frac{4z^2}{(1+\sqrt{1+2zd^{-1/3}})^2}\ge \psi(z) .
                                                                    \tag{4}
$$
La última desigualdad sigue de $(1+\sqrt T)^2\le2(1+T)$. El residuo sobre la forma es $P_d(x,y)+J_d(y-x)$, de ley $\sqrt T\,P_d(0,0)$ en cada punto admisible.

Si $D\le d^{1/3}/8$, todas las duraciones están en $[1/2,2]$ para $d$ grande y lado $\le1$. El supremo del módulo del residuo en la caja tiene momentos uniformes de todo orden fijo. En efecto, por traslación y cambio de tiempo, tiene la ley del supremo en las coordenadas
$$
 x'=(x-a)/T_*,\qquad y'=(y-b)/T_*
$$
del módulo de $\sqrt{T_*}(P_d(x',y')+J_d(y'-x'))$. La estimación en este compacto se sigue de [DOV, Teo. 1.3 y Prop. 10.6], como en [44, §4]. Con $c_0=1/4$, (4) da la segunda línea de (3), usando momentos y que $\psi(z)\ge |z|-1$.

Para $D>d^{1/3}/8$ extendemos todas las trayectorias de la caja al tiempo de entrada mínimo y al de salida máximo. Si la caja tiene parte admisible, la duración extendida $T_+$ es no negativa y corresponde a la diferencia $z_+=b-a+\delta$. La extensión se hace sólo en la primera y la última fila del recorrido. Por oscilación de esos dos brownianos,
$$
   \sup_B P_d\le -J_d(z_+)+\sqrt{T_+}\,\chi_d
                                      +4d^{1/3}+W .
$$
Aquí $\chi_d$ tiene la ley de $P_d(0,0)$ si $T_+>0$, y el término que la contiene se omite si $T_+=0$. La variación de la parte lineal del centro es a lo sumo $4\delta d^{1/3}$. La variable no negativa $W$ tiene momentos uniformes de todo orden pues los dos intervalos de oscilación tienen longitudes $\le2d^{-1/3}$ antes del factor $d^{1/6}$. No hace falta independencia.

Por (4), $J_d(z_+)\ge cD d^{1/3}$ en este rango si $d_0$ es grande. En efecto $|z_+|\ge D/2$ y el denominador es $\le C D d^{-1/3}$. Así los sumandos $4d^{1/3}$, $c_0\sup_B\psi(y-x)$ y la unidad se absorben en la mitad de $J_d(z_+)$ aumentando $d_0$. Como $\sqrt{T_+}\le C\sqrt{1+D}$ y $\chi_d$ tiene momentos uniformes por [DOV, Teo. 2.5], se obtiene la segunda línea de (3) con momentos de orden $2p$. La prueba vale para cualquier lado $\le1$.

Por esa cota, para $D$ mayor que una constante absoluta hay probabilidad al menos $1/2$ en la primera línea de (3). En el rango acotado restante, aumentando $d_0$ se tiene $1/2\le T_*\le 2$. En las coordenadas primadas basta que
$$
                \sup_{[-\delta,\delta]^2}(P_d+J_d)<-2 ,
$$
donde $J_d$ se evalúa en la diferencia de argumentos. En efecto (4) absorbe la penalización añadida y $2\sqrt{T_*}>1$. Por [DOV, Def. 1.2 y Teo. 2.3], $\mathcal S(0,0)$ tiene la ley GUE de Tracy–Widom. Que $\Pr\{\mathcal S(0,0)<-4\}>0$ se sigue por ejemplo de [TW, (24)], cuya integral es finita en todo punto real. Por continuidad, para $\delta$ suficientemente chico hay probabilidad positiva de que el supremo de $\mathcal S(x,y)+(y-x)^2$ en ese cuadrado sea menor que $-3$. Ahora se usan [DOV, Teo. 1.3] y la convergencia localmente uniforme de $J_d(z)$ a $z^2$. Esto fija $p_0$ y el último aumento de $d_0$ en (3).

### 3. Asociación y una restricción en toda la franja

Para $\varepsilon>0$ fijo y entero $k\ge1$, la probabilidad de que simultáneamente en todo $x,y$ se tenga
$$
       P_d(x,y)\le -1-c_0\psi(y-x)+\varepsilon\psi(x/k)          \tag{5}
$$
es al menos $\exp(-C_\varepsilon k)$ para cualquier $d\ge d_0$. En efecto, cubrimos el plano con los cuadrados de lado $\delta$ de centros $(a,b)\in\delta\mathbb Z^2$. En cada uno imponemos que $\sup_B Q_d\le-1+h$, tomando $h=\varepsilon\inf_B\psi(x/k)$. La probabilidad de éxito es al menos $p_0$, con fallo a lo sumo
$$
                    C_{p,\varepsilon}
                         (1+|b-a|+|a|/k)^{-p}.
$$
Se aplicó (3) junto con $\psi(z)\ge |z|-1$. Para $p>2$ la suma de los fallos es $\le C_\varepsilon k$, sumando primero en $b-a$ y luego en $a$.

Las restricciones están asociadas positivamente. Justificamos este uso pese a los extremos continuos y a los solapamientos. Para un número finito de cajas interpolamos linealmente cada browniano en una malla común de un compacto de tiempos que contenga todos los intervalos relevantes. Se puede restar el valor del movimiento en la primera punta de la malla. Un incremento a lo largo de un intervalo orientado hacia el futuro es combinación lineal con coeficientes no negativos de los incrementos de la malla, incluso en tiempos negativos. Cada supremo es por tanto creciente en el vector de incrementos independientes. Funciones acotadas del mismo sentido de monotonía tienen covarianza no negativa, por la fórmula con dos copias independientes en una coordenada e inducción condicionando en las demás. Se itera para productos de funciones no negativas decrecientes.

Aplicamos primero la desigualdad con funciones continuas decrecientes de cada supremo que interpolan entre uno en el umbral y cero un poco por encima. Las interpolaciones de caminos convergen uniformemente casi seguramente. El error en cualquier supremo no supera $2d$ veces el máximo error de los movimientos por $d^{1/6}$. Se pasa primero al límite en la malla y después en las aproximaciones de los indicadores cerrados por convergencia acotada. Se obtiene una minoración por el producto de las probabilidades, sin suponer que los supremos eviten átomos. Como $-\log p\le (1-p)/p_0$ para $p\ge p_0$, se puede agotar la familia numerable con el costo anunciado. Esto prueba la estimación de (5).

### 4. Composición de las restricciones y demostración de (2)

Si $m\ge2d_0 k$, dividamos las $m$ filas en $k$ grupos sucesivos de alturas equilibradas $d_i$ y escribamos
$$
    \beta_i=(d_i/m)^{1/3}=k^{-1/3}a_i,\qquad
               2^{-1/3}\le a_i\le 2^{1/3}.
$$
El tiempo del corte $i$ se escribe
$$
            \frac{d_1+\cdots+d_i}{m}
                  +2m^{-1/3} k^{-2/3} X_i ,
$$
incluidas las puntas $X_0=k^{2/3}x$ y $X_k=k^{2/3}y$. Al optimizar con cortes fijos el valor centrado es
$$
   k^{-1/3}\sum_{i=1}^k a_i
           P_{d_i}^{(i)}(X_{i-1}/a_i^2,X_i/a_i^2).              \tag{6}
$$
En efecto cada duración se mide con la unidad $d_i/m$, las partes constantes del centro suman $2\sqrt m$ antes de normalizar y las partes lineales telescopan. Los núcleos completos en (6) son independientes por disjunción de filas.

Imponemos (5) en cada grupo. Por §3 se paga probabilidad al menos $\exp(-C_\varepsilon k^2)$. Para $b$ en un compacto positivo, $\psi(bz)$ está entre $\min(b,b^2)\psi(z)$ y $\max(b,b^2)\psi(z)$. Luego la suma de (6) antes del factor $k^{-1/3}$ está acotada por
$$
       -c_1 k-c_2\sum_{i=1}^k\psi(X_i-X_{i-1})
                    +C_1\varepsilon\sum_{i=1}^k\psi(X_{i-1}/k).
$$
Los tres coeficientes son positivos y absolutos. Por convexidad y $\psi(2z)\le4\psi(z)$,
$$
 \begin{split}
 \psi(X_{i-1}/k)
    &\le 2\psi(X_0/k)+2\psi((X_{i-1}-X_0)/k)\\
    &\le 2+\frac2k\sum_{j<i}\psi(X_j-X_{j-1})
                               \qquad (|x|\le1).
 \end{split}
$$
Para la última línea se completó la lista de incrementos con ceros hasta longitud $k$. Fijamos $\varepsilon$ tan chico que la cota de (6) sea $\le -c_1 k^{2/3}/2$ para todos los cortes. Esto incluye tiempos parciales arbitrariamente largos respecto de la duración del grupo y duraciones nulas. Se elige $k=\lceil C_2(1+r)^{3/2}\rceil$ con $C_2$ suficiente. Resulta (2) cuando $m\ge2d_0 k$.

En el caso $m_* \le m<2d_0 k$, tomemos $m_*$ tal que $2m^{-1/3}\le1/8$. Toda trayectoria del cuadrado recorre el intervalo temporal $J=[1/4,3/4]$ en su totalidad. Proyectemos los movimientos $B_j$ sobre
$$
                 Z=(m|J|)^{-1/2}\sum_{j=1}^m
                                 (B_j(3/4)-B_j(1/4)).
$$
La variable $Z$ es normal estándar. El residuo es independiente de $Z$ y el aporte de la proyección al valor de cada trayectoria es $\sqrt{|J|}m^{-1/3}Z$, ya que la suma de las longitudes recorridas en $J$ es $|J|$. Por tanto el supremo de (2) tiene forma
$$
                    W_m+\sqrt{|J|}m^{-1/3}Z,\qquad W_m\perp Z.
$$
El supremo es tenso uniformemente en $m$ por [DOV, Teo. 1.3], así que $\Pr\{W_m\le C_3\}\ge1/2$ para una constante. Por la cola normal, integrando por ejemplo en un intervalo de longitud uno, la probabilidad de (2) está minorada por $\exp(-C m^{2/3}(1+r)^2)$. Esto basta porque $m\le C'(1+r)^{3/2}$. En todo el argumento se puede aumentar $m_*$ por una constante absoluta.

### 5. Logconcavidad de la distribución y demostración de (1)

Pongamos $M=f\star P_m\star g$ en el cuadrado fijo, con ambos máximos de perfil iguales a cero, y $F(v)=\Pr\{M\le v\}$. Por (2), $F$ es estrictamente positiva en toda la recta y
$$
                 -\log F(v)\le C(1+|v\wedge0|)^3 .
                                                                    \tag{7}
$$
Por otro lado, fijando como testigos sendos máximos de los perfiles,
$$
                 F(-r)\le C e^{-c r^{3/2}}\qquad(r\ge0)           \tag{8}
$$
por (4), la duración acotada por arriba y separada de cero y [DOV, Teo. 2.5].

La función $F$ es logcóncava. En efecto, en la interpolación por mallas de §3 el funcional $M_n$ es convexo en el vector $z$ de los incrementos puesto que es un supremo de funciones afines. Es real y continuo, por la cota de errores del mismo apartado. Si $\phi_n$ es la densidad gaussiana del vector, para cada $q>0$ la función
$$
             (z,v)\longmapsto
             \phi_n(z)\exp\{-q(M_n(z)-v)_+\}
$$
es logcóncava. Por marginalización lo mismo vale para su integral en $z$. Aquí basta la siguiente prueba del principio de Prékopa para densidades positivas continuas con mayorante gaussiana en las variables de integración. Se integra una coordenada por vez. Sean $A,B$ las secciones en dos puntos y $H$ la sección en su interpolado de peso $\theta\in(0,1)$ para el segundo punto. El transporte creciente $T$ entre las secciones normalizadas satisface
$$
             B(T(x))T'(x)=A(x)\frac{\int B}{\int A}
$$
por igualdad de las distribuciones acumuladas. El cambio de variable $y=(1-\theta)x+\theta T(x)$ recorre la recta y tiene derivada al menos $T'(x)^\theta$. Por logconcavidad,
$$
      \int H\ge\int A(x)^{1-\theta}B(T(x))^\theta T'(x)^\theta\,dx
                  =(\int A)^{1-\theta}(\int B)^\theta .
$$
Se itera usando continuidad por la mayorante. Tomando primero $n\to\infty$ y luego $q\to\infty$, la convergencia acotada de las esperanzas da $F$ como límite puntual de funciones logcóncavas, lo que prueba la afirmación.

Al ser finita y cóncava, $\log F$ es localmente Lipschitz. Casi en todo $v$,
$$
 0\le F'(v)
    \le F(v)\big(\log F(v)-\log F(v-1)\big)
    \le F(v)(-\log F(v-1))\le C
$$
por (7)–(8). Esto da (1) por continuidad absoluta local, sin presuponer la existencia de densidad. La logconcavidad se usa para perfiles deterministas, antes de tomar mezclas.

Por [DOV, Teo. 1.3], los funcionales de máximo con perfiles fijos en compactos convergen en ley al aplicarlos a $P_m$ porque son 1-Lipschitz en norma uniforme. En (1) se pasa por un intervalo abierto apenas mayor y se disminuye su longitud hasta $u$. En (2) se usa directamente el cerrado $(-\infty,-r]$. Queda incluido $m=\infty$.

La constante en (1) no depende de los módulos de continuidad ni de las formas de los soportes de los perfiles. Tampoco se ha usado que la ley conjunta de las alturas en una caja tenga una densidad. El costo de cubrir ventanas grandes es una unión sobre subcajas y los perfiles se mantienen independientes de la franja que aporta la regularización.

---

<a id="capitulo-64"></a>

## [64] Curvatura de la forma a distancias polinómicas y centrado por la duración de cada caja

De [43, §2], [55] y [60, (1)] se desprenden un control de la variación de **todas** las pendientes de apoyo y una estimación para el defecto de la tangente. No se presupone diferenciabilidad de la forma a pendiente fija. Aplicamos la estimación a la topología uniforme y precisamos los términos deterministas de redondeo.

### 1. Variación de las tangentes

Sean $g$ la forma de [56, (2)] y $b_\lambda\in\partial^+ g(\lambda)$ una pendiente de apoyo cualquiera, con la convención de [57, §1]. Fijemos
$$
                  0<\gamma<1/500,\qquad H>0 .
$$
Para $\lambda,\mu$ con $L=\min(\lambda,\mu)$ suficientemente grande y cualquier elección de los apoyos se tiene, con $C=C_{\gamma,H}$,
$$
  |(b_\lambda-b_\mu)-(\lambda^{-1/2}-\mu^{-1/2})|
   \le C L^{-\gamma}
        (|\lambda^{-1/2}-\mu^{-1/2}|+L^{-H-1/2}),               \tag{1}
$$
$$
  \begin{split}
  &\left|g(\lambda)+b_\lambda(\mu-\lambda)-g(\mu)
                 -\frac{(\sqrt\mu-\sqrt\lambda)^2}{\sqrt\lambda}\right|
   \\ &\le C L^{-\gamma}\left(
       \frac{(\sqrt\mu-\sqrt\lambda)^2}{\sqrt\lambda}
                                             +L^{1/2-2H}\right).
 \end{split} \tag{2}
$$
En (1) se permiten dos apoyos distintos en el mismo punto. A separaciones relativas $\ge L^{-H}$ las dos expresiones principales se obtienen por tanto con error relativo $O_{\gamma,H}(L^{-\gamma})$. En particular, para todo $A$ fijo,
$$
              \operatorname{diam}\partial^+ g(\lambda)
                                      \le C_A\lambda^{-A}.       \tag{3}
$$
Tampoco puede haber un segmento de afinidad desde $\lambda$ de longitud $\ge \lambda^{-A}$ para $\lambda$ suficientemente grande según $A$. En efecto se toma $H>A+1$ y un apoyo coincidente con la recta del segmento. Las cotas no excluyen singularidades o segmentos más pequeños que cualquier potencia.

#### Prueba a distancia relativa chica

Supongamos que $\max(\lambda,\mu)\le1.05L$. Tomemos en [57] y [60] el parámetro común $\ell=L$, una potencia $\nu$ grande y la altura auxiliar
$$
                  d=\lceil L^{3H+1}\rceil .
$$
Elegimos $\nu>3H+2$ de modo que
$$
       \frac{3H+2}{2000(\nu+3)}<\frac1{500}-\gamma .
$$
Así $m_0\le d\le L^\nu$ y, con el exponente de [55] para $\nu+3$, se tiene $e_d\le L^{-\gamma}$. Este uso de una potencia mayor sólo requiere el teorema para una potencia fija. Todas las pendientes intermedias están en el dominio de comparación.

Sean $a(\alpha)=\alpha+2\sqrt\alpha$, $b(\alpha)=1+\alpha^{-1/2}$ y pongamos
$$
        U(\alpha)=g(\alpha)-a(\alpha),\qquad
        V(\alpha)=b_\alpha-b(\alpha).
$$
Por [60, (1)], al sustituir $U_d,V_d$ de [43, (1)] por $U,V$ en [43, (3)], la variación del lado izquierdo de la primera desigualdad es $\le C s_d e_d$ y la de la segunda es $\le C s_d e_d(1+Z)$, donde $Z=d^{1/3}|\lambda-\mu|/L$ y $s_d=s_d(\lambda)$. Se usó $d|\lambda-\mu|\le C w_d(\lambda) Z$. Esto da
$$
 \begin{split}
 |V(\lambda)-V(\mu)|&\le
   C L^{-\gamma-1/2}(d^{-1/3}+|\lambda-\mu|/L),\\
 |U(\mu)-U(\lambda)-V(\lambda)(\mu-\lambda)|
    &\le C L^{1/2-\gamma}(d^{-2/3}+|\lambda-\mu|^2/L^2).
 \end{split}                                                     \tag{4}
$$
La comparación admite asimismo $\lambda=\mu$ con elecciones distintas, por la triangulación con $B_d$ en ese mismo punto. Por racionalización, $|\lambda^{-1/2}-\mu^{-1/2}|\asymp L^{-1/2}|\lambda-\mu|/L$ y $(\sqrt\mu-\sqrt\lambda)^2/\sqrt\lambda\asymp L^{1/2}|\lambda-\mu|^2/L^2$ en este rango. El defecto de la tangente de $a$ es exactamente este último cociente de raíces. Así resulta (1)–(2).

#### Prueba a las demás distancias

Si $M=\max(\lambda,\mu)>1.05L$, dividimos $[L,M]$ por los puntos $L(1.04)^j$ interiores y el extremo $M$. Al sumar (1) ya demostrado para vecinos, el error es $\le C L^{-\gamma-1/2}$ por la serie geométrica, incluso para una última pieza arbitrariamente chica. Es a lo sumo $C' L^{-\gamma}|\lambda^{-1/2}-\mu^{-1/2}|$. El mismo argumento muestra que para todo $s\in[L,M]$ se cumple $|V(s)-V(L)|\le C L^{-\gamma-1/2}$.

Para la tangente en $L$, se integra el control de $|V(s)-V(L)|$. En un compacto interior $g$ es absolutamente continua y su derivada coincide casi en todas partes con el único apoyo. Se obtiene un error $\le C L^{-\gamma}(M-L)/\sqrt L$, suficiente porque $(\sqrt M-\sqrt L)^2\ge c(M-L)$ en este rango. Para la tangente en $M$ necesitamos el control con peso variable. Empezando la comparación anterior en $s$ y terminándola en $M$, se tiene $|V(s)-V(M)|\le C s^{-\gamma-1/2}$, también cuando $M\le1.05s$ por (4). Su integral es $\le 2 C L^{-\gamma}(\sqrt M-\sqrt L)$, suficiente para (2) porque $1-\sqrt{L/M}\ge c>0$. Esto concluye la prueba con las dos orientaciones.

### 2. Centro en la duración efectiva

En la notación de [59, (1)] sean
$$
 \begin{split}
   \Delta&=t-s,\quad X=y-x,\quad \omega=\tau/w_K,\quad
   M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1,\quad r=M-K\Delta,\\
   V&=T\Delta+\tau X,\qquad \mu=V/M,\qquad
   \chi=K\Delta g(\ell)+b_\ell\tau X,\quad c_\ell=g(\ell)-\ell b_\ell.
 \end{split}
$$
En todo compacto $\mathcal C$ de $s<t$, para $K\to\infty$, $\ell\to\infty$, $K\le\ell^\nu$ con $\nu$ fijo y $\omega\to1$, se tiene uniformemente
$$
 \begin{split}
 \frac{M g(\mu)-\chi}{s_K}
     &=\frac{r c_\ell}{s_K}
       -\frac{\omega^2 X^2}{\Delta}
       +\frac{\omega^3 X^3}{K^{1/3}\Delta^2}
       +O_{\mathcal C,\nu,\gamma}(K^{-2/3}+\ell^{-\gamma}).
 \end{split}                                                     \tag{5}
$$
Los apoyos pueden ser cualesquiera en esta cuenta determinista. En el campo se mantiene la elección determinista de [59]. El término con $r$ incluye la columna inicial. En particular es $O(K^{-1/3})$ por [57, (2)]. Se permite un cambio en $V$ de módulo $O(\log(2+\ell))$ al evaluar $g$ en el lado izquierdo, manteniendo $\chi$ y las variables del lado derecho. La constante del error admite entonces dependencia de la cota para ese cambio.

En efecto $0<r<2$, $M\asymp K$, $\mu/\ell=1+O(K^{-1/3})$ y
$$
           z=\frac{V-M\ell}{2\ell M^{2/3}}
             =\omega(K/M)^{2/3}X-\frac{r}{2M^{2/3}}
$$
es acotado. Al aplicar (2) con $H>\nu/3+1$, el error por $M/s_K$ es $O(\ell^{-\gamma})$ porque $M\asymp K$ y $K^{2/3}\ell^{-2H}\le1$. La tangente de $M g$ es $\chi+r c_\ell$. El defecto principal, ahora en unidades $s_K$, vale
$$
 (M/K)^{1/3}\frac{4z^2}{(1+\sqrt{1+2M^{-1/3}z})^2}
    =(M/K)^{1/3}\big(z^2-M^{-1/3}z^3+O(M^{-2/3})\big).
$$
Sustituyendo el valor de $z$ y usando $M/K=\Delta+O(K^{-1})$ se obtiene (5). Si se cambia $V$ como se indicó, el incremento de $M g$ es $O(\log(2+\ell))$ por [57, (2)] en todas las pendientes intermedias, y ese incremento sobre $s_K$ se absorbe en $\ell^{-\gamma}$.

### 3. Límite tras sustraer la forma

En los acoplamientos de [59, (2)] y [60, §§2–3], bajo las mismas hipótesis en cada caso, se tiene en todo compacto $\mathcal C\subset U$
$$
 \sup_{\mathcal C}\ \sup_{S\le G\le F}
 \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-M g(V/M)}{\sigma}
              -\left(\mathcal L(x,s;y,t)+\frac{(y-x)^2}{t-s}\right)
       \right|\longrightarrow0 .                                \tag{6}
$$
La convergencia vale en probabilidad, o casi seguramente en el acoplamiento de [60, §2]. Para la versión de momentos de [60, §3] se aplica piso cero a la altura cruda. Basta sumar a los errores de aquellos resultados el error determinista de (5) junto con los cambios debidos a $\sigma/s_K\to1$ y $\omega\to1$. No se infiere de (5) una tasa para el error aleatorio de convergencia al paisaje. Incluso en la cuenta determinista la cota del resto en (5) sólo separa el término cúbico a escala $K^{-1/3}$ cuando $\ell^{-\gamma}=o(K^{-1/3})$. La resta afín de [59] da el paisaje parabólico de [DOV]. La resta por la duración de cada caja elimina su parábola.

---

<a id="capitulo-65"></a>

## [65] Estimación global en la referencia GUE

Obtenemos la tasa de la referencia puntual hasta Tracy–Widom GUE para todos los umbrales. El insumo asintótico sobre las funciones de Hermite es [JM, Prop. 1]. Su Teorema 1 enuncia la cota de distribución para $s\ge s_0$ con constante que depende de $s_0$. Aquí probamos la extensión que se necesita para no perder potencia a la izquierda. También estimamos la variación total con pesos. Esta nota se refiere sólo a la referencia continua.

### 1. Resultado y operadores

Sea $\pi_N$ la ley de $P_N(0,0)$ de [28, (1)] y $\pi_\infty$ la ley GUE de Tracy–Widom. Existen constantes $c,C>0$ tales que
$$
     \int_{\mathbb R} e^{c|s|}\,|\pi_N-\pi_\infty|(ds)
                               \le C N^{-2/3}\qquad (N\ge1).     \tag{1}
$$
Las barras designan la medida de variación. En particular las distribuciones acumuladas distan a lo sumo $C N^{-2/3}$ en norma uniforme y las medias difieren en $O(N^{-2/3})$.

Por [28, §1] y la realización matricial de [31, §2.1], la densidad de los valores propios sin escalar es proporcional al cuadrado del Vandermonde por $\exp(-\sum x_i^2/2)$ en la cámara. Tras dividir los valores propios por $\sqrt 2$ es la convención de [JM, §§1–2]. Así $\pi_N$ es la ley del mayor valor de [JM] menos $\mu=\sqrt{2N}$ y dividido por $\tau=2^{-1/2}N^{-1/6}$.

Denotemos por $\phi_j$ las funciones de Hermite de [JM, §2], con el factor $e^{-x^2/2}$, y por $A$ la función de Airy $\operatorname{Ai}$. Escribamos
$$
  \begin{aligned}
  p_+(s)&=\tau(2N)^{1/4}\phi_N(\mu+\tau s),\qquad
  p_-(s)=\tau(2N)^{1/4}\phi_{N-1}(\mu+\tau s),\\
  \varepsilon&=N^{-1/3},\qquad
  G=(p_++p_-)/2,\qquad D=(p_+-p_-)/2.
 \end{aligned}
$$
Para funciones reales $a,b$ pongamos en $L^2(0,\infty)$
$$
       (a\diamond_s b)(x,y)=\int_0^\infty a(x+s+z)b(y+s+z)\,dz .
$$
Por [JM, (18)–(25)], las dos distribuciones acumuladas en $s$ son respectivamente $\det(I-K_N(s))$ y $\det(I-K_\infty(s))$, donde
$$
 \begin{split}
    K_N(s)&=\tfrac12(p_+\diamond_s p_-+p_-\diamond_s p_+)
                       =G\diamond_s G-D\diamond_s D,\\
    K_\infty(s)&=A\diamond_s A .
 \end{split}                                                       \tag{2}
$$
Se trasladó el semieje $(s,\infty)$ al semieje positivo. La segunda igualdad de la primera línea es expansión bilineal directa. Conviene usarla para evitar una errata en [JM, p. 11] después de (26). En la expresión de $8(K_N-K_\infty)$ la contribución de $(p_+-p_-)\diamond_s(p_+-p_-)$ lleva coeficiente $-2$, donde allí se imprime $-1$. Se ve multiplicando por ocho la contribución $-D\diamond_s D$ de (2). El operador $K_N(s)$ es una contracción positiva por ser una compresión, con cambio unitario de escala, de la proyección sobre las primeras $N$ funciones de Hermite. La misma propiedad para $K_\infty(s)$ se deduce por convergencia en norma de traza para cada $s$ fijo, que se comprueba abajo.

### 2. De un semieje fijo a un extremo izquierdo móvil

Con $R_N=N^{1/32}$, las siguientes cotas valen para $N$ grande y $t\ge -R_N$,
$$
 \begin{split}
  |A(t)|+|G(t)|&\le C e^{-t_+/2},\\
  |D(t)|&\le C\varepsilon (1+t_-)^3 e^{-t_+/2},\\
  |G(t)-A(t)|&\le C\varepsilon^2 (1+t_-)^4 e^{-t_+/2}.
 \end{split}                                                       \tag{3}
$$
Aquí $t_+=\max(t,0)$, $t_-=\max(-t,0)$. Primero consideremos $t\ge-1$. Por [JM, Prop. 1] en el semieje desde $-2$, se puede sustituir $p_\pm(t)$ por $A(t+h_\pm)$ con error $\le C\varepsilon^2 e^{-t/2}$ y lo mismo para la primera derivada. Con $\mu$ exactamente como arriba, los desplazamientos valen
$$
     h_\pm=\frac{\mu-\sqrt{2N\pm1}}{\tau}
                 =\mp\varepsilon/2+O(N^{-4/3}).
$$
Por Taylor y [JM, (14)], esto da (3) para $t\ge-1$, y en $t=-1$ da las mismas cotas para las primeras derivadas. Para el resto de Taylor de la derivada basta $A'''=A+tA'$ cerca de $-1$.

En el lado izquierdo usamos la ecuación de Hermite [JM, (5)]. Para $1\le x\le R_N$, $u_\pm(x)=p_\pm(-x)$ satisface
$$
     u_\pm''+q_\pm u_\pm=0,\qquad
     q_\pm=x\pm\varepsilon/2-\varepsilon^2 x^2/4.
$$
En este intervalo $q_\pm\ge x/2$ y $q_\pm'\ge0$ para $N$ grande. Para una solución real de $u''+qu=0$ con tales coeficientes, $u^2+(u')^2/q$ es no creciente por derivación. Se obtiene una cota constante para $u_\pm$, y lo mismo para $A(-x)$ usando $q=x$.

Para $u''+xu=f$ en $x\ge1$ se tiene
$$
 \sqrt{u(x)^2+u'(x)^2/x}
       \le \sqrt{u(1)^2+u'(1)^2}+
                       \int_1^x\frac{|f(y)|}{\sqrt y}\,dy .
$$
Basta derivar el cuadrado, mayorar el término con $f$ y, antes de tomar la raíz, regularizar con una constante positiva que luego se envía a cero. Para $D(-x)$ el término derecho de la ecuación es $-\varepsilon G(-x)/2+\varepsilon^2 x^2 D(-x)/4$. La cota constante de las dos funciones ya obtenida da $|D(-x)|\le C\varepsilon(1+x)^3$. Para $G(-x)-A(-x)$ el término derecho es $-\varepsilon D(-x)/2+\varepsilon^2 x^2 G(-x)/4$, de módulo $\le C\varepsilon^2(1+x)^3$. Se obtiene la última línea de (3) y concluye la extensión. Las potencias de $1+x$ sólo se usan como mayorantes polinómicas.

### 3. Norma de traza y variación de determinantes

Escribamos $a_s(x)=a(s+x)$ para $x\ge0$. Se tiene
$$
   a\diamond_s b=\int_s^\infty a_v\otimes b_v\,dv,\qquad
       (a\diamond_s b)'=-a_s\otimes b_s
$$
en norma de traza, por continuidad de las traslaciones en $L^2$ y decaimiento a derecha. La norma de traza del producto exterior es el producto de las normas de $L^2$. De aquí, o de Cauchy–Schwarz en la integral, si
$$
     |a(t)|\le A_0 (1+t_-)^j e^{-t_+/2},\qquad
     |b(t)|\le B_0 (1+t_-)^l e^{-t_+/2}\qquad(t\ge s),
$$
entonces tanto la norma de traza del operador como la de su derivada son $\le C_{j,l}A_0B_0(1+s_-)^{j+l+2}e^{-s_+}$. En efecto $\int_s^\infty\|a_v\|_2^2\,dv=\int_s^\infty (t-s)|a(t)|^2\,dt$ y para la derivada se usa sólo $\|a_s\|_2$ y $\|b_s\|_2$.

De (2)–(3), para $s\ge-R_N$, resulta
$$
 \begin{split}
 \|K_N-K_\infty\|_1+\|K_N'-K_\infty'\|_1
                   &\le C\varepsilon^2(1+s_-)^8 e^{-s_+},\\
 \|K_\infty'\|_1   &\le C(1+s_-)^2 e^{-s_+}.
 \end{split}                                                       \tag{4}
$$
En efecto se desarrolla $G\diamond_s G-A\diamond_s A$ usando una diferencia en cada término. El otro producto contiene dos factores $D$. Para cada $s$ fijo se justifica así la afirmación sobre positividad y contracción de $K_\infty$. En todo el rango de (4) el primer mayorante es $o(1)$, pues $8/32<2/3$. Además
$$
 \operatorname{tr}K_\infty(s)=\int_s^\infty(t-s)A(t)^2\,dt
                                             \ge c_1 s_-
$$
para un $c_1>0$, integrando sobre $[0,1]$ cuando $s\le0$. Luego en el mismo rango
$$
  \min(\operatorname{tr}K_N,\operatorname{tr}K_\infty)
                                              \ge c_1 s_- -1 .   \tag{5}
$$

Precisamos la ventaja de la positividad. En dimensión finita, para una contracción autoadjunta positiva $B$ y $F(B)=\det(I-B)$ se tiene
$$
 \begin{split}
    |DF(B)[H]|&\le e^{1-\operatorname{tr}B}\|H\|_1,\\
    |D^2F(B)[H,J]|&\le e^{2-\operatorname{tr}B}\|H\|_1\|J\|_1 .
 \end{split}                                                       \tag{6}
$$
Por multilinealidad y descomposición en valores singulares basta probarlo con direcciones de rango uno $u v^*,w z^*$ de norma uno, con vectores unitarios. En una base que diagonaliza $B$, para la primera derivada se suman los productos $-u_i\overline{v_i}$ por $\prod_{j\ne i}(1-\lambda_j)$ con $\lambda_j$ los valores propios de $B$. Para la segunda derivada se suman sobre $i<j$ los productos
$$
   (u_i w_j-u_j w_i)\overline{(v_i z_j-v_j z_i)}
                           \prod_{k\not\in\{i,j\}}(1-\lambda_k) .
$$
Esto se obtiene extrayendo el coeficiente mixto en el determinante. Las sumas de módulos de los coeficientes vectoriales son $\le1$ por Cauchy–Schwarz y la cota de la norma del producto exterior de dos vectores unitarios. Los productos de valores propios complementarios se mayoran usando $1-\lambda\le e^{-\lambda}$ y omitiendo a lo sumo dos factores. Esto demuestra (6), incluso si hay un valor propio uno.

Para dos curvas diferenciables $B(s),C(s)$ de tales matrices y $m(s)=\min(\operatorname{tr}B,\operatorname{tr}C)$ se deduce
$$
  |(F(B)-F(C))'|\le e^{2-m(s)}
          \big(\|B'-C'\|_1+\|B-C\|_1\|C'\|_1\big).              \tag{7}
$$
Se aplica el primer renglón de (6) a la diferencia de derivadas y se integra el segundo en el segmento de $C$ a $B$, que sigue en las contracciones positivas.

### 4. Paso a las medidas

Tomamos las compresiones de $K_N,K_\infty$ en una sucesión común creciente de subespacios finitos con unión densa. Para cada $s$ las trazas convergen y los determinantes convergen a los de (2). En detalle, para cada operador positivo de traza finita las trazas de las compresiones convergen por suma en una base adaptada. Por el principio variacional, cada valor propio ordenado de la compresión es menor o igual que el correspondiente del operador. Completando con ceros, la suma de las diferencias es justamente el defecto de traza. Los productos de los factores $1-\lambda_i$ difieren a lo sumo en esa suma, por telescopía, y representan los determinantes de Fredholm.

En cualquier intervalo compacto de $[-R_N,\infty)$ integramos (7) para las compresiones y pasamos al límite. Las normas de traza de diferencias y derivadas están mayoradas por las del espacio original y el factor exponencial por $e^2$ antes de tomar el límite, lo que permite usar convergencia dominada en el mayorante. En el límite se pueden usar (4) y (5). Con $F_N,F_\infty$ las dos distribuciones acumuladas, queda para $-R_N\le a<b$
$$
 \begin{split}
  |(F_N-F_\infty)(b)-(F_N-F_\infty)(a)|
     &\le C N^{-2/3}\int_a^b
             (1+s_-)^{10} e^{-s_+-c_1s_-}\,ds\\
     &\le C' N^{-2/3}\int_a^b e^{-c_2|s|}\,ds
 \end{split}
$$
para $c_2>0$. En particular la diferencia es localmente absolutamente continua en este semieje y el último integrando con su prefactor acota su variación allí, excluyendo si se quiere la punta izquierda.

Para $s\le-R_N$, [DOV, Teos. 2.3 y 2.5] dan
$$
           (\pi_N+\pi_\infty)((-\infty,s])\le C e^{-c_3|s|^{3/2}}
$$
para $N$ grande. Al integrar con peso $e^{c|s|}$ en esta región se obtiene $o(N^{-2/3})$ por $R_N=N^{1/32}$. Usando $0<c<c_2$ en la región restante se concluye (1). El número finito de tamaños excluidos se incorpora por las mismas colas a ambas puntas. La ganancia en (7) evitó la dependencia creciente en la traza que produciría la estimación general para operadores sin signo.

---

<a id="capitulo-66"></a>

## [66] Tasa puntual para OSBD y comparación cuantitativa con perfiles en dos extremos

Se deduce una comparación con el núcleo browniano del mismo tamaño y una tasa de convergencia a Tracy–Widom GUE para la altura original. Las estimaciones distinguen el uso de perfiles de OSBD en las columnas, que sí se pueden escoger con los relojes, del uso de datos para probar la ley del núcleo.

### 1. Ley puntual

Fijemos $\nu\ge1$ y $0<\gamma<1/500$. Sean $1\le d\le \ell^\nu$ entero, $\ell$ suficientemente grande y $0.95\ell\le\lambda\le1.05\ell$. Usamos los relojes y la convención de [59, §1]. Con $s_d=\sqrt\lambda d^{1/3}$, sea
$$
    X_G=\frac{\max(0,h_G(d\lambda,d))-d g(\lambda)}{s_d},
       \qquad Z\sim {\rm TW}_{\rm GUE}.
$$
El perfil $S\le G\le F$ puede depender de los relojes en forma medible. Entonces
$$
  \sup_v|\Pr(X_G\le v)-\Pr(Z\le v)|
              \le C_{\nu,\gamma}(\ell^{-\gamma/2}+d^{-2/3}),    \tag{1}
$$
$$
  \sup_v|\mathbb E(X_G-v)_+-\mathbb E(Z-v)_+|
              \le C_{\nu,\gamma}(\ell^{-\gamma}+d^{-2/3}).      \tag{2}
$$
La primera estimación vale también para la altura cruda admitiendo $-\infty$. En (2) se incluye la diferencia de medias por paso al límite. Para todo $p\ge1$ fijo se tiene además
$$
 \begin{split}
 |\mathbb E(\pm X_G)_+^p-\mathbb E(\pm Z)_+^p|
                 &\le C_{\nu,\gamma,p}(\ell^{-\gamma}+d^{-2/3}),\\
 W_p^p(\operatorname{Ley}(X_G),\operatorname{Ley}(Z))
                 &\le C_{\nu,\gamma,p}(\ell^{-\gamma/2}+d^{-2/3}),
 \end{split}                                                       \tag{3}
$$
donde $W_p$ es la distancia de Wasserstein en la recta. Se mantienen ambos signos en la primera línea. Las constantes son uniformes en la selección del perfil. Por ejemplo para $d=k=t^{a+o(1)}$, $\ell=\lambda=t/k$ y $0<a<1$ fijo, la distancia de (1) es $O(t^{-\delta})$ para todo
$$
                      \delta<\min\{(1-a)/1000,\ 2a/3\}.
$$
Se elige primero un grado fijo $\nu>a/(1-a)$ al menos uno y luego $\gamma$ suficientemente próximo a $1/500$. Estas son cotas superiores, sin pretensión de optimalidad.

### 2. Una franja con extremos variables

Fijemos $R\ge1$, y en $[-R,R]^2$ usemos dos tiempos físicos
$$
                  u=w_d x,\qquad v=d\lambda+w_d y,\qquad
                                  w_d=2\lambda d^{2/3}.
$$
Se supone $d\ge d_R$ con $d_R$ una constante suficientemente grande para que todas las duraciones estén entre $d\lambda/2$ y $2d\lambda$ y se pueda aplicar [63, §1] en la cubierta unitaria. Se permite también el dominio reducido a $(0,0)$ para **cualquier** $d\ge1$. Usamos $d$ columnas consecutivas a partir de un índice determinista. Se pueden trasladar todos los tiempos por un origen determinista.

Sea $H(x,y)$ la altura cruda de OSBD en esa caja, con perfil $G_{x,y}$ entre semilla y plano. Se permiten las convenciones de puntas de [61, §1] y perturbaciones de ambos tiempos de módulo a lo sumo $B\log(2+\ell)$ con $B$ fijo. Se dejan los argumentos nominales en el centro. Definimos
$$
          Q(x,y)=\frac{\max(0,H(x,y))-d g(\lambda)
                            -b_\lambda w_d(y-x)}{s_d},
                  \qquad b_\lambda\in\partial^+g(\lambda)
$$
con elección determinista. Sean $f_1,f_2$ perfiles semicontinuos superiores con máximos reales como en [29, §1], en las coordenadas de las puntas. Escribamos
$$
       M_Q=\sup_{x,y}(f_1(x)+Q(x,y)+f_2(y)),\qquad
       M_P=f_1\star P_d\star f_2 .
$$
Se toma el supremo porque las elecciones en la caja pueden romper la semicontinuidad. Para $H$ se permiten selecciones conjuntamente borelianas de las convenciones, perturbaciones y $G_{x,y}$, incluso según los relojes. Los supremos se toman en la compleción, como en [58, §5]. Las dos funciones de prueba $f_1,f_2$ son deterministas. Entonces, con constantes que pueden depender de $\nu,\gamma,R,B$,
$$
  \sup_z|\mathbb E(M_Q-z)_+-\mathbb E(M_P-z)_+|
                                          \le C\ell^{-\gamma},  \tag{4}
$$
$$
  \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|     \le C\ell^{-\gamma/2}.
                                                                    \tag{5}
$$
En (4) se incluye de nuevo la diferencia de medias y en (5) se puede usar la versión cruda. También se admite condicionar en datos con respecto a los cuales se mantiene la ley de los relojes y de la referencia, usando perfiles de prueba y umbrales medibles en esos datos. No se necesita independencia entre los dos perfiles. Si sus máximos aleatorios no son integrables, antes de promediar (4) se resta $(\max f_1+\max f_2-z)_+$ a los dos integrandos. La diferencia en cada prueba queda entonces dominada en módulo por la norma del núcleo correspondiente, sin tener que restar dos esperanzas infinitas.

Por ejemplo, fijado $f_1$, para cualquier lista finita de salidas $y_i$ en el dominio y umbrales $z_i$, las probabilidades de las restricciones simultáneas
$$
               \sup_x(f_1(x)+Q(x,y_i))\le z_i
                               \qquad\text{para todo }i
$$
y de sus análogas brownianas difieren en $\le C\ell^{-\gamma/2}$ sin depender de la longitud de la lista. Se usa $f_2(y_i)=-z_i$ y $-\infty$ en el resto, conservando el menor umbral en caso de repetición. Se trata de un perfil de prueba común a las salidas. La comparación no identifica directamente los rectángulos de distribución para varias entradas distintas.

### 3. Demostración de la comparación

Tomemos un grado fijo $N>\nu$ tan grande que
$$
             \frac{\max(\nu,1)}{2000(N+3)}<1/500-\gamma .
$$
Se usa [60, (1)] con parámetro de altura $N$ y por tanto [55] para $N+3$. Se tiene $\widetilde e_d\le C\ell^{-\gamma}$ para todas las alturas consideradas. En la ventana de §2, el reemplazo de $\mathcal Z_{d,\lambda}(v-u)$ por $d g(\lambda)+b_\lambda w_d(y-x)$ cuesta en unidades $s_d$ a lo sumo $C_R\ell^{-\gamma}$. Para $d<m_0$ los coeficientes originales son los de la tangente browniana por la extensión de [57, §1].

En altura $d\ge m_0$, se usa [55, (1)] en el intervalo de longitud $2R$ o en el punto, con ley real de visitas a todas las filas y el piso negativo de aquella nota. La comparación de [55] da la cota de (4) antes del cambio de centro. Aplicar piso cero al peso de visitas crudo en lugar de aquel piso cuesta en esperanza de la norma uniforme menos que cualquier potencia de $\ell^{-1}$, por [44, §2] y el tamaño polinómico del piso. Para pasar de las visitas a $H$ usamos [61, (1) y §6] en toda la ventana, con el piso cero aplicado a ambos. La esperanza del supremo de la diferencia normalizada es a lo sumo
$$
              C\log(2+\ell)/s_d=O(\ell^{-\gamma}).
$$
En efecto la prueba de momentos de [61, §6] sólo requiere aquí que filas y tiempos pertenezcan a una ventana polinómica y que la duración por fila sea comparable con $\ell$. En cada realización, maximizar contra los perfiles y tomar la parte positiva sobre un umbral son operaciones 1-Lipschitz. Queda (4) en ese rango, con todas las selecciones permitidas.

En altura $d<m_0$, se hace el mismo cambio de centro y la misma comparación con $H$ desde las visitas. Para estas últimas se aplica el acoplamiento de [44, (4)–(4a)] en el intervalo abarcador, de longitud $O_R(d\ell)$. El error uniforme en las unidades indicadas es, salvo fallo arbitrario,
$$
          C_A(d\ell^{31/100}+d^2\log(2+\ell))/s_d
                                      =O(\ell^{-\gamma}).
$$
En los fallos los supremos tienen momentos segundos a lo sumo polinómicos antes de maximizar contra perfiles, por la cuenta total y las oscilaciones de los movimientos en el intervalo abarcador. Por Cauchy–Schwarz el mismo error se obtiene en media. Esto concluye la prueba de (4). Los argumentos de condicionamiento usan los dos encierros gráficos de [61] para $H$, de modo que no exigen construir una ley condicional de la selección con propiedades adicionales.
Por [63, (1)], $M_P$ tiene densidad acotada uniformemente con constante según $R$. En el punto único para los $d$ menores que el umbral absoluto de [63] se proyectan todos los movimientos sobre la coordenada gaussiana $d^{-1/2}\sum_j (B_j(1)-B_j(0))$. Cada trayectoria de $P_d(0,0)$ recibe ese desplazamiento multiplicado por $d^{-1/3}$ y el residuo es independiente. Se añade así una constante fija para esos tamaños. Por [29, (4)] en los dos sentidos, el lado izquierdo de (5) es $\le C(u+\ell^{-\gamma}/u)$ para todo $u>0$. Basta $u=\ell^{-\gamma/2}$. En el acierto de [61] todos los pesos son positivos simultáneamente, de modo que (5) admite el cambio a los crudos, con costo menor que toda potencia prefijada.

### 4. Tasa puntual, momentos y transporte

Para $Y_d=P_d(0,0)$ se tiene [65, (1)]. Por tanto las distribuciones acumuladas de $Y_d,Z$ difieren uniformemente en $O(d^{-2/3})$. La misma cota vale en la prueba de (2), pues se puede restar $(0-v)_+$ al integrando y el módulo restante es $\le |x|$. También vale para los momentos de cualquier potencia positiva fija de cualquiera de las partes. Por (4)–(5) en el dominio puntual se deducen (1)–(2).

Todos los momentos fijos de $X_G,Y_d$ están acotados uniformemente. Para $Y_d$ basta [DOV, Teo. 2.5]. Para $X_G$ se usa [55, §1, parte 3] en el punto, [60, (1)] y [61, §6] con el mismo cambio de piso de §3. En alturas $d<m_0$ se usa el acoplamiento de §3 en el punto, con momentos de orden mayor para los fallos. Los costos polinómicos en los fallos se absorben eligiendo la potencia de excepción según el momento pedido. Las constantes son uniformes en el perfil, incluso para $d$ que no tiende a infinito.

Para probar la primera línea de (3), elijamos $\gamma<\gamma'<1/500$ y usemos (4) con $\gamma'$ para $X_G,Y_d$. Con signo menos se escribe $(-x-v)_+=(x+v)_+-(x+v)$ y se usa la cota de medias. Para $p=1$ esto basta. Para $p>1$ integramos los ensayos usando
$$
                    x_+^p=p(p-1)\int_0^\infty
                                      v^{p-2}(x-v)_+\,dv.
$$
Hasta $L=\ell^\eta$ con $\eta>0$ tan chico que $\eta(p-1)<\gamma'-\gamma$, el error es $O_p(L^{p-1}\ell^{-\gamma'})$. El resto es $O_q(L^{p-q})$ para cualquier $q>p$ por los momentos. Eligiendo $q$ grande se obtiene el error de (3) entre $X_G,Y_d$ y luego la comparación con $Z$ como al comienzo del apartado.

Para la segunda línea usamos el acoplamiento de cuantiles de dos leyes de funciones de distribución $F_1,F_2$. Su costo de potencia $p$ es a lo sumo
$$
               p\,2^{p-1}\int_{\mathbb R}
                            |v|^{p-1}|F_1(v)-F_2(v)|\,dv .
$$
En efecto la integral de $|v|^{p-1}$ entre dos puntos de distancia $a$ es mínima en el intervalo centrado en cero, donde vale $a^p/(p\,2^{p-1})$. La probabilidad de separar los dos cuantiles al nivel $v$ es $|F_1(v)-F_2(v)|$ usando el mismo uniforme. Para $X_G,Y_d$ se aplica (5) con $\gamma'$ hasta $|v|\le L=\ell^\eta$ con $\eta p<(\gamma'-\gamma)/2$ y se usan momentos suficientemente altos afuera. Para $Y_d,Z$ la integral vale $O_p(d^{-2/3})$ por [65, (1)], integrando por cada lado hacia la cola correspondiente. Por la desigualdad triangular en el integrando queda (3). Ninguna conclusión de momentos aquí elimina el piso cero en perfiles arbitrarios, como muestra [60, §3].

### 5. Centro por dos medias del plano de OSBD

Sea $m_d=\mathbb E Y_d$. Definamos para $V>0$
$$
 \begin{split}
    D_d(V)&=\mathbb E h_F(V,d)
                  -V-\sqrt V(2\sqrt d+d^{-1/6}m_d),\\
    A_d^F&=\lambda+2\sqrt\lambda+D_d(d\lambda)/d,\\
    B_d^F&=1+\lambda^{-1/2}
               +\frac{D_d(d\lambda+w_d)-D_d(d\lambda)}{w_d}.
 \end{split}
$$
Para todo $1\le d\le\ell^\nu$ se cumple
$$
     d|A_d^F-g(\lambda)|+w_d|B_d^F-b_\lambda|
                          \le C_{\nu,\gamma}s_d\ell^{-\gamma}.   \tag{6}
$$
El segundo sumando de la definición de $D_d$ junto con el tercero es el negativo de la media de la referencia cruda con deriva uno. Para $d\ge m_0$ se aplican [55, (3)–(4)] y [60, (1)]. El cambio de la media de visitas con piso cero a la del plano en ambas duraciones cuesta $O(\log(2+\ell))$ por [61, (1) y §6]. Para $1\le d<m_0$ se usan (4) y (4a) de [44] en ambas duraciones, que están entre $d\lambda$ y $3d\lambda$. La media de visitas con piso cero difiere de la de la referencia en $\le C(d\ell^{31/100}+d^2\log(2+\ell))$ por el argumento de §3. Se usa de nuevo [61] y el hecho de que [60, (1)] compara directamente con los coeficientes brownianos en estas alturas. Esto prueba (6).

En las estimaciones de esta nota se puede reemplazar $g(\lambda),b_\lambda$ por $A_d^F,B_d^F$ en los centros. Para (3) se puede repetir la prueba con las mismas cotas de momentos. En el campo de [59] se toma $\lambda=\ell$ y $d=\lfloor K\rfloor$, con lo que el cambio determinista del centro en unidades $\sigma$ es $O_{\mathcal C,\nu,\gamma}(\ell^{-\gamma})$ en todo compacto. La receta usa dos cajas finitas para cualquier altura y evita la elección de una pendiente de apoyo. En la ley puntual basta una caja, pues $d A_d^F=\mathbb E h_F(d\lambda,d)-s_d m_d$. Puede sustituirse ahí $m_d$ por $\mathbb E Z$ con error normalizado $O(d^{-2/3})$ por [65, (1)] y con las mismas cotas de (1)–(3), usando la densidad acotada de $Z$ para (1).

---

<a id="capitulo-67"></a>

## [67] El defecto medio frente al libre de Poisson

Se compara el centro de las visitas con la forma exacta del libre. Se aprovecha que el argumento de comparación de leyes funciona también para éste. La identidad de su forma se incluye para evitar una entrada asintótica de integrabilidad. La estimación de las dos medias se refiere a las mismas filas de Poisson. Una afirmación de concentración de la diferencia en una escala menor exigiría un argumento adicional sobre la ley conjunta.

### 1. Resultado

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
                                     \le C s_d\ell^{-\gamma}.
 \end{split} \tag{1}
$$
Se puede sustituir $K_d^0$ por la altura del plano $h_F(V,d)$ o por cualquier $h_G(V,d)$ con piso cero. Se pueden usar en las dos medias selecciones diferentes, incluso con los relojes. Para el primer término de (1), la comparación con la forma se realiza en una duración determinista. La cota del segundo término exige proximidad en una ventana transversal y utiliza también la pendiente de apoyo.

### 2. Forma del libre de Poisson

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

### 3. Aplicación de la inducción al libre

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

### 4. Dos medias en una misma altura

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

### 5. Cota de fluctuación sin cambiar de relojes

Para $0<c<C<\infty$, $1\le d\le\ell^\nu$ y $c\ell\le\lambda\le C\ell$, se tiene en los mismos relojes para todo $p\ge1$ fijo
$$
 \left\|\sup_{S\le G\le F}\left|
      L_d(0,d\lambda)-\max(0,h_G(d\lambda,d))-d v(\lambda)
                          \right|\right\|_p\le C_p s_d .         \tag{7}
$$
La constante puede depender de $c,C,\nu$. En efecto para el libre se usa [55, §1, parte 3] con el cambio de (4) o el acoplamiento de la base. Para la altura con piso basta [66, (3)] en cada perfil extremo. Se suman los costos por desigualdad triangular. La estimación es puntual en el par de tiempos, uniforme en las pendientes y simultánea en los perfiles. El centrado en (7) se puede reemplazar por el defecto medio de (1).

En (7) la unidad de error es la de las fluctuaciones. Por (1) la diferencia de **medias** después de centrar es más pequeña que esa unidad por una potencia de $\ell$. Pasar de esta última cancelación a una diferencia de variables $o_{\mathbb P}(s_d)$ para los relojes comunes no se deduce de la comparación de leyes.

---

<a id="capitulo-69"></a>

## [69] Colas de las diferencias de borde y permanencia de la elección inicial

Estimamos la probabilidad de que el plano supere a la semilla, y de que supere a las visitas completas. Se estudian tanto una caja determinista como los reinicios de un compacto. La estimación logarítmica de [61] localiza la decisión inicial en pocas columnas. Se obtiene aquí la tasa exponencial en el tamaño del exceso, junto con una potencia de la pendiente temporal. Las cotas inferiores se dan por separado.

### 1. Enunciado

Trabajamos en la misma realización de relojes de Poisson de tasa uno de [59, §1], con columnas y tiempos en una ventana polinómica fija en $\ell$, y $\Lambda=\log(2+\ell)$. Usamos el intervalo temporal $[u,v)$ y todas las columnas de $i$ a $j$, con $M=j-i+1$. Escribamos $F_0,S_0$ para las alturas del plano y de la semilla y $V_0$ para el peso de visitas a todas las columnas en el mismo intervalo. A las tres variables se les aplica piso cero. Sean
$$
    D_1=F_0-V_0,\qquad D_2=F_0-S_0,\qquad
    \rho_1=2,\qquad \rho_2=(3+\sqrt5)/2 .
$$
Fijemos $\delta>0$, $\nu\ge\delta$ y $0<c<C$. Consideramos cajas con
$$
           \ell^\delta\le M\le\ell^\nu,\qquad
                   c\ell M\le v-u\le C\ell M .
$$
Para $b\in\mathbb Z$ e $i$ fijos se permite elegir $u\in[b,b+1)$ y cualquier $v,j$ en este dominio. Para cada $A>0$ hay constantes $C_A,p_A<\infty$ tales que para $h=1,2$ y $q\ge1$
$$
 \Pr\{\text{existe una caja así con }D_h\ge q\}
        \le C_A\Lambda^{p_A}\ell^{-h/2}\rho_h^{-q}
                                          +C_A\ell^{-A}.         \tag{1}
$$
Se admiten dependencias de los parámetros fijos. Salvo la excepción de potencia arbitraria, el piso es superfluo simultáneamente en todas las cajas. Se permiten traslaciones deterministas de las ventanas y los supremos se toman en la compleción de la ley, como en [58, §5].

Para los parámetros de [59, (1)] con $\ell^\delta\le K\le\ell^\nu$, sean $D_h(z)$ los costos anteriores en la caja de argumentos $z$. En todo compacto fijo $\mathcal C\subset U$ se tiene
$$
 \Pr\{\sup_{z\in\mathcal C}D_h(z)\ge q\}
     \le C_A\Lambda^{p_A} K^{5/3}\ell^{1-h/2}\rho_h^{-q}
                                           +C_A\ell^{-A}.        \tag{2}
$$
En efecto las condiciones sobre el número de columnas y las pendientes se mantienen al disminuir $\delta$ y aumentar $\nu$ y el compacto de pendientes. Para cada una de las $O(K)$ posibles columnas iniciales $i$, el tiempo inicial pertenece a $i\ell+[-C'\ell K^{2/3}, C'\ell K^{2/3}]$ porque $i=\lfloor Ks\rfloor$ y $\tau\sim2\ell K^{2/3}$. Bastan $O(\ell K^{5/3})$ pares deterministas $(i,b)$, y se elige la potencia de excepción de (1) antes de unir. El supremo de enteros, si alcanza el umbral, tiene un testigo. La ausencia del costo de una unión en la salida será importante para el exponente.

### 2. Dos libres con casi el mismo peso

Sean $L_n$ el libre de Poisson en $n$ columnas, $L_{n-h}'$ el libre en sus últimas $n-h$ columnas, con **los mismos** extremos temporales deterministas, de duración $t\asymp\ell$. Si $h$ es un entero fijo positivo, $h<n\le C_0\Lambda$ y $0\le B\le C_0\Lambda^{C_0}$, entonces
$$
              \Pr\{L_n-L_{n-h}'\le B\}
                               \le C\Lambda^p\ell^{-h/2}.        \tag{3}
$$
Los exponentes y constantes pueden depender aquí de $h,C_0$ y del intervalo de comparabilidad de $t/\ell$.

Para demostrarlo reflejamos el tiempo y el orden de las columnas en la palabra de las marcas. El segundo libre pasa a usar las primeras $n-h$ letras del alfabeto. Aplicamos la inserción por filas de Robinson–Schensted–Knuth, abreviada RSK, que preserva en la primera fila la longitud máxima de una subsecuencia débilmente creciente. Precisamos las identidades combinatorias necesarias.

* En el tableau de inserción las filas son débilmente crecientes y las columnas estrictas. Se inserta una letra en la primera fila sustituyendo la primera entrada estrictamente mayor, que pasa a la fila siguiente por la misma regla. Si no hay entrada mayor se añade al final y se termina. El índice de columna de cada sustitución o adición es a lo sumo el de la sustitución precedente por la estricta desigualdad vertical antes del paso. La entrada que se coloca supera a la de arriba, pues en caso de desplazarse a la izquierda esa celda superior precedía a la primera mayor de su fila. Esto mantiene las condiciones del tableau. Anotar en cada casilla nueva el paso de creación da un tableau estándar. Para invertir se elimina en orden inverso de creación la casilla correspondiente y se transporta su entrada hacia arriba sustituyendo en cada fila la última estrictamente menor. Tal entrada existe por la desigualdad vertical, y la columna de sustitución no disminuye hacia arriba. En caso de moverse a la derecha la entrada de abajo, si existe, es estrictamente mayor que la que se coloca por la regla de la última menor aplicada en el paso previo. Se conservan las condiciones y se invierte la inserción. Esto da la biyección con pares de tableaux de la misma forma.
* La entrada $j$ de la primera fila es el menor último símbolo de una subsecuencia débilmente creciente de longitud $j$ en el prefijo leído. La regla de sustitución en esa fila da esta propiedad por inducción. Restringir el tableau a los símbolos $\le r$ da el mismo tableau de inserción que suprimir en la palabra las letras mayores que $r$, porque cada letra expulsada que ya supera $r$ sólo altera letras mayores. Así las formas $\lambda^{(r)}$ de esas restricciones determinan el tableau y satisfacen
$$
              \lambda^{(r+1)}_i\ge\lambda^{(r)}_i
                                      \ge\lambda^{(r+1)}_{i+1}.
$$
Recíprocamente esos entrelazamientos de particiones, con a lo sumo $r$ partes en el nivel $r$, dan un tableau al poner la etiqueta $r$ en las casillas añadidas en ese paso. Tienen a lo sumo una adición por columna en cada paso. Obtenemos $L_n=\lambda^{(n)}_1$ y $L_{n-h}'=\lambda^{(n-h)}_1$ en la palabra reflejada.
* La probabilidad de cada palabra de longitud $m$ es $e^{-nt}t^m/m!$. Fijado el tableau de inserción, con $\lambda=\lambda^{(n)}$, $m=|\lambda|$ y $z_i=\lambda_i+n-i$, el número de posibles tableaux estándar es
$$
          m!\det\left[\frac{1}{(z_i-n+j)!}\right]_{i,j=1}^n
                   =m!\frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.
$$
Se usa cero para el factorial inverso de un entero negativo. En efecto se cuentan trayectorias de las longitudes de las filas más la escalera $(n-1,\dots,0)$, con un incremento unitario por paso y orden estricto. Al sumar con signo las trayectorias desde todas las permutaciones del inicio hasta $z$, las que tienen encuentro se cancelan intercambiando hasta el primer encuentro las dos coordenadas que se igualan. Sin encuentros sólo puede usarse el orden inicial, pues cada paso incrementa una sola coordenada en uno. Esto da el determinante por conteo multinomial. Se extraen $1/z_i!$ y quedan los polinomios factoriales mónicos de grados $n-1,\ldots,0$, dando el Vandermonde.

Por lo tanto la probabilidad de cada configuración de formas entrelazadas es
$$
        e^{-nt}t^{|\lambda|}
                    \frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.   \tag{4}
$$
Salvo excepción menor que cualquier potencia de $\ell^{-1}$ se tiene $z_1\le t+\sqrt t\,\Lambda^3$. En efecto en cada fila las oscilaciones del conteo menos la duración hasta $t$ son a lo sumo $C\sqrt t\,\Lambda$ salvo ese fallo, por Chernoff en tiempos enteros y redondeo monótono. Se suma sobre los $n$ intervalos de una trayectoria y se añade la escalera.

Sobre las configuraciones que además cumplen el evento de (3) aumentamos las primeras longitudes de los últimos $h$ niveles en
$$
      0\le e_1\le\cdots\le e_h\le J,\qquad
                        J=\lfloor\sqrt t\,\Lambda^{-4}\rfloor .
$$
Los entrelazamientos se conservan y cada nueva masa (4) es por lo menos una constante por la anterior. El Vandermonde no disminuye y la razón de los demás factores es $\prod_{l=1}^{e_h}t/(z_1+l)\ge c'>0$ por la cota sobre $z_1$. Hay al menos $J^h/h!$ elecciones. Cada imagen tiene a lo sumo $(\lfloor B\rfloor+1)^h$ preimágenes contando también las elecciones, pues las longitudes originales en esos $h$ lugares estaban entre $\lambda^{(n-h)}_1$ y $\lambda^{(n-h)}_1+B$, con el primer extremo sin modificar. Al sumar las masas se obtiene (3).

### 3. Dos cortes deterministas de un óptimo del plano

Numeramos las columnas desde $1$. Fijemos un grado de excepción $A$ y un entero $H>2A+6$, $H\ge4$. Se pueden aumentar estos parámetros antes de iniciar el argumento. Tomemos un entero $L=\lceil C_1\Lambda\rceil$ y dos tiempos deterministas
$$
                  t_0=b+L,\qquad t_1=t_0+\ell .
$$
Se tiene $u<t_0<t_1<v$ para $\ell$ grande. Trabajamos primero en un evento de fallo $O_A(\ell^{-A})$ sobre la ventana polinómica correspondiente. Se verifican las siguientes propiedades.

1. Todo óptimo del plano ha omitido antes de su primera marca a lo sumo $C_2\Lambda$ columnas. Todas sus marcas antes de $t_1$ están en las primeras $J_0=\lceil C_3\Lambda\rceil$ columnas. Para la primera afirmación se aplican [61, (1)–(2)] a la caja cerrada exterior y a su interior abierto. Para la segunda, una cadena óptima del plano es óptima para las visitas a su sufijo con las puntas originales, y su pendiente por columna está entre $c\ell$ y $2C\ell$ porque $M\ge\ell^\delta$. Por [61, §3] con el parámetro de bisección $R=\lceil C_4\Lambda\rceil$ de esa sección, la última marca de las primeras $p$ columnas de ese sufijo, $R\le p<2R$, ocurre al menos $c\ell p/2$ después de $u$. Para $\ell$ grande esto supera $t_1-u$. Basta elegir $C_3$ grande tras fijar $C_2,C_4$.
2. Se pueden visitar en orden las primeras $J_0$ columnas en $(b+1,t_0)$. En $[b,t_0]$ el libre de las primeras $J_0$ columnas tiene valor $\le C_5\Lambda$. Elegimos $C_1$ tras $C_3$ y luego $C_5$, por la cola de la suma de exponenciales y [56, (3)], igual que en [61, §5]. La primera propiedad no requiere que $C_3$ dependa de $C_1$, pues $L=o(\ell)$ para todo $C_1$ fijo.
3. Entre $t_0,t_1$ el libre de las primeras $n$ columnas excede a las visitas completas en a lo sumo $C_6\Lambda^3$ para todo $1\le n\le J_0$. En estas cajas la duración por columna puede ser de orden $\ell/\Lambda$. Para aplicar [44, (4a)] se toma como parámetro de crecimiento $\ell'=\ell/n$, con $n\le(\ell')^{1/20}$ y duración $n\ell'$. Los grados de la ventana se pueden ampliar y la potencia de excepción se elige antes de unir sobre $n$. También se puede aplicar directamente la construcción de [44, §3] con intervalos de longitud $C_A\Lambda$ porque $n C_A\Lambda<\ell$.

Podemos suponer que los tiempos deterministas empleados no son marcas. Si $D_h\ge q\ge1$, fijemos un óptimo del plano testigo. Debe usar al menos una marca antes de $t_0$, pues de lo contrario por las propiedades 1 y 2 se podría llegar a su primera columna con una cadena de visitas y continuar con el resto. Sean $r$ la primera columna en la que recoge marca, $a$ la de la última marca anterior a $t_0$, y $n$ la de la última marca anterior a $t_1$. Se tiene
$$
                      h+1\le r\le a\le n\le J_0.
$$
En efecto si $r=1$ la cadena ya visita todas, y si $r=2$ la puede imitar la semilla. La contribución hasta $t_1$ es a lo sumo $C_5\Lambda$ más el libre de las columnas $a,\ldots,n$ entre $t_0,t_1$. Un competidor para el perfil inferior puede visitar las columnas $1,\ldots,n$ en ese segundo intervalo y continuar por las mismas marcas posteriores del testigo, pues queda en su misma columna $n$ al corte. Por 3, para cada entero $l$ con $1\le l<a$ se obtiene, en la notación de §2 en ese segundo intervalo,
$$
                   L_n-L_{n-l}'\le C_5\Lambda+C_6\Lambda^3 .    \tag{5}
$$
Esta desigualdad sólo depende de las marcas entre $t_0$ y $t_1$ para $n,l$ deterministas. Por (3) y unión en $n$, el caso $a>H$ tiene probabilidad $O_A(\ell^{-A})$ tomando $l=H$. Para el resto usamos $l=h$ y el evento unión en $n$ de (5) tiene probabilidad $\le C\Lambda^p\ell^{-h/2}$. Falta una condición en los tiempos anteriores a $t_0$ que capture la magnitud $q$.

### 4. Encuentro con una cadena de primeras llegadas

En el caso $a\le H$ usemos hasta el primer encuentro con el óptimo del plano la siguiente cadena competidora.

* Para $h=1$ comienza en una posición ficticia $0$ sin reloj. Salta a $1$ en su primera marca a partir de $u$. En cualquier columna positiva recoge todas sus marcas hasta la primera marca de la siguiente columna, en la que salta recogiendo esa marca.
* Para $h=2$ comienza en $1$ con altura cero al reinicio. Usa el mismo procedimiento en las columnas positivas, incluyendo la posibilidad de saltar a $2$ antes de recoger una marca de $1$.

Representamos la cadena del plano como estacionada inicialmente en $r$, con valor inicial cero, y con saltos al recoger la primera marca de cada columna sucesiva. Esta representación realiza exactamente el mismo peso desde el plano. La competidora está estrictamente detrás hasta el encuentro. Este ocurre a más tardar en $t_0$ por la propiedad 2, el orden de las columnas y los saltos unitarios, porque sin detenerse la competidora alcanzaría $H$ antes de $t_0$. Al encontrarse ambas pueden continuar por la misma cola del plano. La marca del encuentro se usa a lo sumo una vez en cada cadena. Para $h=1$ la competidora ya visitó todas las columnas hasta la de encuentro y las restantes se visitarán en la cola. Para $h=2$ es una cadena de la semilla. Por tanto la diferencia entre el número de marcas recogidas por el plano y por la competidora hasta el encuentro, incluyéndolo, es al menos $q$.

Estimemos la probabilidad de esta condición usando sólo las primeras $H$ columnas entre $b$ y $t_0$. Dividimos ese intervalo en $L$ celdas de longitud uno. Registramos la columna $r$, la celda del encuentro y las celdas de todos los saltos de las dos cadenas hasta entonces. Se incluyen los saltos de la competidora desde $0$ si los hay. Hay a lo sumo $C_H L^{2H+2}$ registros, pues cada cadena efectúa a lo sumo $H$ saltos y se permiten repeticiones de celda.

Fijado un registro, tomamos como excepcionales la celda inicial, la del encuentro y todas las que contengan algún salto registrado. En estas $\le 2H+2$ celdas mayoramos la diferencia por la cuenta de todas las marcas de las primeras $H$ columnas. En una celda restante anterior al encuentro, las posiciones $s<f$ de la competidora y del plano son fijas por el registro. Con $N_j$ la cuenta de la celda en la columna $j$ y $N_0=0$, la diferencia es a lo sumo $N_f-N_s$ y es obligatorio $N_{s+1}=0$, pues de otro modo habría un salto de la competidora. Se ignoran las celdas posteriores al encuentro.

Si $s\ge1$ y $f>s+1$,
$$
 \mathbb E\!\left[\rho_h^{N_f-N_s}{\bf1}_{\{N_{s+1}=0\}}\right]
          =\exp\{\rho_h+\rho_h^{-1}-3\}\le1
$$
por la elección de las dos raíces. Si $s=0$, sólo posible para $h=1$, el exponente es $\rho_1-2=0$ para $f>1$. Si $f=s+1$ la exigencia de cero elimina el factor creciente y se mantiene la cota. En cada celda excepcional el momento exponencial de la cuenta superior es $\exp(H(\rho_h-1))$. Por independencia en celdas **del registro determinista**, la desigualdad exponencial de Markov y la unión sobre los registros, la condición del encuentro obliga a un evento de probabilidad
$$
                           \le C_H L^{2H+2}\rho_h^{-q}.          \tag{6}
$$
El evento así construido es anterior a $t_0$. Es independiente de la unión de las condiciones (5) con $l=h$ en el período siguiente. No se está condicionando en que una cadena dada sea óptima ni en el evento simultáneo de §3. Se multiplican las dos probabilidades y se añaden los fallos ya acotados. Esto demuestra (1) y por §1 también (2).

---

<a id="capitulo-70"></a>

## [70] Orden de las diferencias entre perfiles y constantes del máximo sobre reinicios

Se construyen reinicios en los que la ventaja inicial persiste y se calculan las constantes delante del logaritmo al tomar el supremo en un compacto. Se trata de un fenómeno en los relojes comunes, a una escala menor que la de fluctuaciones del campo.

### 1. Resultado

Usamos los supuestos de [69, §1]. En una misma caja escribimos $F_0,S_0,V_0$ para el plano, la semilla y las visitas completas, con piso cero. Consideramos
$$
              D_2=F_0-S_0,\qquad
        D_1=F_0-V_0\quad\text{o bien}\quad D_1=S_0-V_0.
$$
Los dos enunciados siguientes valen con cada convención para $D_1$. Usamos $\rho_1=2$, $\rho_2=(3+\sqrt5)/2$ y $\Lambda=\log(2+\ell)$.

**Una caja determinista.** Para $h=1,2$, $B>0$ fijo y enteros $1\le q\le B\Lambda$,
$$
     c'\Lambda^{-p}\ell^{-h/2}\rho_h^{-q}
         \le \Pr(D_h\ge q)\le C'\Lambda^p\ell^{-h/2}\rho_h^{-q}.
                                                                    \tag{1}
$$
Se mantiene la uniformidad sobre todos los datos deterministas de [69, §1]. En particular el plano y la semilla coinciden con probabilidad $1-\ell^{-1+o(1)}$. Con esa probabilidad todos los perfiles admisibles dan el mismo valor. La afirmación probabilística en (1) no es simultánea en los extremos.

**Campo.** Tomemos la carta de [59, (1)], $\ell^\delta\le K\le\ell^\nu$ con $0<\delta\le\nu$ fijos y
$$
              \mathcal C_0=\{(x,s;x,s+1):0\le x,s\le1\}.
$$
Para todo compacto fijo $\mathcal C\subset U$ que contenga $\mathcal C_0$,
$$
 \left\|\sup_{z\in\mathcal C}D_h(z)
      -\frac{(5/3)\log K+(1-h/2)\log\ell}{\log\rho_h}
        \right\|_{L^p}\le C_p\log(2+\Lambda)\qquad(p\ge1).       \tag{2}
$$
Las normas son para $p$ fijo. En particular, si $K=T^{a+o(1)}$ con $0<a<1$ fijo, se tiene
$$
       \frac{\sup_{\mathcal C}(F_0-S_0)}{\log K}
                 \longrightarrow\frac{5}{3\log((3+\sqrt5)/2)}
                                                           \tag{3}
$$
en probabilidad y en todos los momentos fijos. Por monotonía es también la máxima diferencia entre dos perfiles admisibles. Para las versiones en probabilidad se puede omitir el piso y asignar error infinito si hay inviabilidad en el compacto, por [61]. Las estimaciones de momentos usan el piso. El tamaño de la familia de reinicios importa para la cota inferior. En un compacto arbitrario sigue valiendo la estimación superior de [69, (2)].

### 2. Cuando el libre se logra en la última columna sola

En una franja de $n=h+1$ columnas de duración $t>0$ desde un origen determinista, sea $E_h(t)$ el suceso de igualdad del libre con la cuenta de la última columna. Esta igualdad implica las mismas igualdades hasta todo tiempo intermedio. En efecto, cualquier cadena libre inicial puede prolongarse recogiendo todas las marcas posteriores de la última columna. Se entiende que al cortar en una marca se toma el mismo lado para los dos pesos iniciales, con el lado complementario en la prolongación. Para $h=1,2$,
$$
        c(1+t)^{-h/2}\le\Pr(E_h(t))\le C(1+t)^{-h/2}.             \tag{4}
$$

Para verlo reflejamos la palabra como en [69, §2]. Con las formas de ese apartado la igualdad es $\lambda_1^{(n)}=\lambda_1^{(1)}$, y todas las primeras longitudes quedan fijas. Para $n=2$ dada la forma final hay una sola configuración posible de los niveles inferiores. Para $n=3$ queda por escoger la segunda longitud del nivel dos entre $\lambda^{(3)}_3$ y $\lambda^{(3)}_2$, con $z_2-z_3$ opciones, $z_i=\lambda^{(3)}_i+3-i$.

Sean $Y_1,\ldots,Y_n$ independientes Poisson de media $t$, $\Delta(Y)=\prod_{i<j}(Y_i-Y_j)$ y $P_2(Y)=1$, $P_3(Y)=Y_2-Y_3$. Al sumar [69, (4)] se obtiene
$$
   \Pr(E_h(t))=t^{-n(n-1)/2}\,
       \mathbb E\!\left[{\bf1}_{\{Y_1>\cdots>Y_n\}}
                               \Delta(Y)P_n(Y)\right].
$$
La escalera aporta la potencia de $t$ y toda lista estrictamente decreciente de enteros no negativos da una partición al retirarla. Para $t\ge1$ los momentos de orden $2$ y $4$ del conteo centrado son $t$ y $t+3t^2$. Así la esperanza es $\le C\sqrt t$ para $n=2$ y $\le C t^2$ para $n=3$ por Hölder. Para la cota inferior con $t$ grande se toman los $(Y_i-t)/\sqrt t$ en intervalos fijos estrictamente ordenados con separación positiva. Esto tiene probabilidad minorada por una constante por el teorema central del límite y da la misma potencia de $t$ por abajo. En duraciones acotadas basta la palabra vacía. Se obtiene (4).

### 3. Un ensayo que fuerza una diferencia de al menos $q$

Fijemos la potencia de fallo de [61] suficientemente grande, y sea
$$
                           T_0=C_0\ell\Lambda
$$
con $C_0$ constante grande. En el acierto de [61], toda cadena óptima de visitas completas y toda cadena óptima de la semilla han recogido una marca en la columna $h+1$ antes de $u+T_0$, para las cajas de (1) y las usadas en (2). Las columnas se numeran desde uno. En efecto las visitas son viables y la semilla sólo puede omitir la primera columna. La cadena de la semilla es óptima para las visitas en su sufijo con las mismas puntas, pues puede realizar toda cadena de visitas en ese sufijo. Se usa [61, (5)] para la duración de un prefijo de $p$ columnas de ese sufijo o de la caja de visitas, con $R\le p<2R$ y $R=\lceil C_4\Lambda\rceil$ de [61, §3]. El número de columnas de la caja es al menos una potencia de $\ell$, por lo que dichos prefijos incluyen la columna $h+1$ y las pendientes de los sufijos son comparables con $\ell$. La cota superior de [61, (5)] basta aumentando $C_0$. El acierto se pide antes de elegir las cajas.

Para un comienzo determinista $u$ imponemos una condición inicial en las primeras $h+1$ columnas. Sea $q\ge1$ entero.

* Si $h=1$, tomamos duración $b_q=q/2$. No hay marcas en la primera columna y hay exactamente $q$ en la segunda.
* Si $h=2$, tomamos duración $b_q=q/\sqrt5$ y $n_q=\lfloor b_q/\rho_2\rfloor$. Se piden $n_q,0,n_q+q$ marcas en las primeras tres columnas, respectivamente.

Denotando por $p_q$ la probabilidad de la condición inicial respectiva,
$$
                         p_q\ge c(1+q)^{-1}\rho_h^{-q}.          \tag{5}
$$
Para $h=1$, la probabilidad es $e^{-q}(q/2)^q/q!$. Para $h=2$ se tiene $\rho_2+\rho_2^{-1}=3$ y $\rho_2-\rho_2^{-1}=\sqrt5$. La probabilidad es exactamente $\rho_2^{-q}$ por el producto de las masas en la parte entera de sus medias de dos Poisson de medias $b_q/\rho_2,b_q\rho_2$. En efecto $\lfloor b_q\rho_2\rfloor=n_q+q$. La cota resulta en ambos casos por Stirling.

Se exige a continuación $E_h(T_0)$ en las mismas columnas durante el intervalo de duración $T_0$ que empieza en $u+b_q$, independientemente del período inicial. Llamamos $A_h(u,q)$ a la conjunción. En el acierto simultáneo anterior, $A_h(u,q)$ implica $D_h\ge q$. Para $h=1$ consideremos un óptimo de visitas. En el período inicial no puede recoger ninguna marca porque le falta la de la primera columna. Desde el final de ese período hasta su primera marca elegida en la segunda columna recoge a lo sumo la cuenta de la segunda en ese tramo por la propiedad de prefijos de $E_1$. La semilla puede recoger desde $u$ todas las marcas de la segunda columna hasta esa marca incluida y conservar la cola del óptimo de visitas, ganando al menos $q$.

Para $h=2$ consideremos un óptimo de la semilla. En el período inicial no puede llegar a la tercera columna porque le falta una marca en la segunda. Recoge a lo sumo $n_q$ marcas en esa primera etapa. Desde entonces hasta su primera marca elegida en la tercera columna, recoge a lo sumo la cuenta de la tercera en el tramo por $E_2$. El plano puede recoger todas las marcas de la tercera desde $u$ hasta aquella marca incluida y conservar la cola del óptimo. Gana al menos $q$. En ambos argumentos el tiempo de la marca de comparación está dentro del intervalo ensayado por la elección de $T_0$. Sólo se usan ensayos de inicios deterministas, con puntas sin marcas casi seguramente.

Para una caja determinista, (4)–(5) dan probabilidad de éxito al menos $c(1+q)^{-1}\rho_h^{-q} T_0^{-h/2}$. Restar el fallo de [61] es admisible tomando su potencia mayor que $h/2+B\log\rho_h+2$ antes de fijar $C_0$. Así se obtiene la cota inferior de (1). La superior es [69, (1)] con la misma elección de precisión y $S_0-V_0\le F_0-V_0$.

### 4. Reinicios próximos en un bloque

Sea
$$
            Q_h=\frac{(5/3)\log K+(1-h/2)\log\ell}{\log\rho_h}.
$$
Fijemos $B_0>0$ y tomemos
$$
               q=\lfloor Q_h-B_0\log\Lambda\rfloor .
$$
Para $\ell$ suficientemente grande $q\asymp\Lambda$, pues $\delta,\nu$ son fijos y positivos. Sólo nos interesan estos $q$ para la cota inferior de (2).

Fijada una familia de $h+1$ columnas iniciales, en un intervalo temporal determinista de longitud $3T_0$ probamos $m=\lfloor T_0/l\rfloor$ comienzos en su primer tercio, con separación $l=2(b_q+1)$. Todos los ensayos terminan dentro del bloque. Sean $A_i$ los eventos $A_h(u_i,q)$ de esos comienzos y $N=\sum_i{\bf1}_{A_i}$. Por (4),
$$
                \mathbb E N\asymp m p_q T_0^{-h/2}.
$$
Para $i<j$, la parte de $A_i$ que exige la condición inicial y la igualdad del libre con la última columna sólo hasta $u_j$ es independiente de $A_j$. Es necesaria para $A_i$ por §2, puesto que $u_j-u_i\le T_0$. Su duración de igualdad es $(j-i)l-b_q\ge (j-i)l/2$. Resulta
$$
        \Pr(A_i\cap A_j)\le
              C p_q((j-i)l)^{-h/2}\Pr(A_j).
$$
Para cada $j$ fijo y $h=2$ la suma sobre $i<j$ del primer factor es a lo sumo $C p_q\log(2+m)/l\le C'$ porque $l\asymp\Lambda$. Para cada $j$ fijo y $h=1$ es a lo sumo $C p_q\sqrt{m/l}\le C'\mathbb E N$ ya que $m\asymp T_0/l$. De aquí
$$
   \mathbb E N^2\le C\mathbb E N(1+\mathbb E N),\qquad
   \Pr(N>0)\ge c\min\left(1,\,
            \frac{T_0^{1-h/2}}{l(1+q)}\rho_h^{-q}\right).       \tag{6}
$$
Se usaron Cauchy–Schwarz y (5). La restricción de la primera igualdad al tiempo del segundo comienzo evita asumir independencia en intervalos superpuestos. La condición global de localización de óptimos no forma parte de $A_i$.

### 5. Bloques independientes y momentos del máximo

Tomemos $0\le i\le\lfloor K\rfloor$ entero, $s=i/K$ y $t=s+1$. Para $0\le x\le1$, $y=x$, los tiempos físicos son $u=i\ell+\tau x$ y $v=u+T$ con columnas inicial $i$ y final $i+\lfloor K\rfloor$. En la ventana $[i\ell,i\ell+\tau]$ de comienzos caben al menos $c K^{2/3}/\Lambda$ bloques disjuntos de §4 para $\ell$ grande. Se puede espaciar $i$ de tres en tres para que las columnas usadas en las condiciones de los ensayos sean disjuntas para índices diferentes. Así se tienen al menos $c K^{5/3}/\Lambda$ bloques con pruebas independientes. Aunque se superpongan el resto de las cajas de OSBD, los ensayos sólo se refieren a las primeras $h+1$ columnas en el intervalo temporal del bloque.

En (6) la segunda expresión dentro del mínimo es al menos
$$
   c K^{-5/3}\Lambda^{B_0\log\rho_h+1-h/2-2}
$$
por la elección de $q$, y esta última cantidad tiende a cero para todo $B_0$ fijo. Multiplicando por la cantidad de bloques, la probabilidad de que ninguno tenga un éxito está acotada por
$$
              \exp\{-c\Lambda^{B_0\log\rho_h-2-h/2}\}.
$$
Eligiendo $B_0$ suficientemente grande el exponente de $\Lambda$ supera uno. Por §3, para cualquier $A$ prefijado, con $C_0$ elegido según $A$ se obtiene
$$
       \Pr\{\sup_{\mathcal C_0}D_h<Q_h-B_0\log\Lambda-1\}
                                             \le C_A\ell^{-A}.  \tag{7}
$$
Aquí $B_0$ es fijo y se admite aumentar el umbral de $\ell$. El costo del fallo simultáneo de §3 se añade una sola vez.

Sea $Y=\sup_{\mathcal C}D_h$ con $\mathcal C\supset\mathcal C_0$. Como $Y\ge0$ y $Q_h=O(\Lambda)$, (7) da $\|(Q_h-Y)_+\|_p\le C_p\log(2+\Lambda)$. Para la otra dirección, en el evento de [61] para un grado de excepción grande según $p$ se tiene $Y\le C_A\Lambda$. El costo del complemento en norma $L^p$ es $o(1)$ por Cauchy–Schwarz y los momentos polinómicos de la cuenta total en una ventana polinómica, usando el piso. Sobre el acierto, integramos hasta $C_A\Lambda$ la cota
$$
           \Pr(Y\ge Q_h+x)
               \le C_A\Lambda^{p_A}\rho_h^{-x}+C_A\ell^{-A}
                      \qquad (x\ge0)
$$
de [69, (2)], con la cota uno hasta $x=C'\log(2+\Lambda)$ y $C'$ suficientemente grande. Resulta el mismo orden para $\|(Y-Q_h)_+\|_p$. Esto concluye (2) y (3). Para el supremo de diferencias entre todos los perfiles se usa que los dos perfiles extremos están incluidos y que el piso preserva su orden.

---

<a id="capitulo-71"></a>

## [71] Aproximación fuerte elemental en una ventana polinómica

Damos una versión suficiente del acoplamiento por cuantiles y subdivisión diádica para sustituir [44, (4)] cuando se busca una mejor tasa. La construcción es del tipo de Komlós, Major y Tusnády. Aquí basta un número fijo de potencias del logaritmo. Incluimos la demostración de la estimación usada.

### 1. Resultado

Fijado $P\ge1$, consideremos a lo sumo $\ell^P$ relojes independientes de tasa uno en un intervalo determinista de longitud $\le\ell^P$. Con $\Lambda=\log(2+\ell)$ se pueden acoplar con movimientos brownianos estándar independientes por fila, de modo que, con probabilidad $1-O_A(\ell^{-A})$ para todo $A>0$,
$$
       |N_i(I)-|I|-(B_i(v)-B_i(u))|\le C_P\Lambda^{11}          \tag{1}
$$
simultáneamente en las filas y todos los subintervalos $I$ de puntas $u\le v$, en cualquier convención. En (1), $N_i(I)$ denota la cuenta de marcas de la fila. La constante se puede fijar antes de la potencia de excepción.

### 2. Cuantiles escalares

Sea $X$ Poisson de media $n$ o binomial de parámetros $n,1/2$, donde $n$ es entero en $[0,\ell^{P'}]$, $P'$ fijo. Sean $\mu,\sigma$ su media y desviación estándar, $F$ su función de distribución y $\Phi,\phi$ la distribución y densidad normales estándar. Para $\ell$ suficientemente grande según $P'$,
$$
       |F^{-1}(\Phi(z))-\mu-\sigma z|\le C\Lambda^{10}
                                     \qquad (|z|\le\Lambda).    \tag{2}
$$
Usamos el cuantil inferior. Si $n\le\Lambda^{10}$ la cota es inmediata para la binomial. Para Poisson se usa $\Pr(X\ge C\Lambda^{10})\le\exp((e-1)n-C\Lambda^{10})$ y $1-\Phi(\Lambda)\ge\phi(\Lambda+1)$.

Sea $n>\Lambda^{10}$. Para $x_j=(j-\mu)/\sigma$ con $|x_j|\le5\Lambda$, Stirling da
$$
             \Pr(X=j)=\sigma^{-1}\phi(x_j)
                                  (1+O(\Lambda^3/\sigma)).
$$
En efecto para Poisson el exponente fuera del prefactor $(2\pi j)^{-1/2}$ es $-n[(1+v)\log(1+v)-v]+O(1/n)$ con $v=(j-n)/n$, por lo que difiere de $-x_j^2/2$ en $O(\Lambda^3/\sqrt n)$. Para la binomial se tiene $v=2(j-n/2)/n$ y exponente $-n[(1+v)\log(1+v)+(1-v)\log(1-v)]/2+O(1/n)$ con el prefactor $(2\pi j(n-j)/n)^{-1/2}$. La misma cota basta. Los dos prefactores cambian respecto de $(2\pi)^{-1/2}/\sigma$ en un factor $1+O(\Lambda/\sqrt n)$. Estas estimaciones están dentro de los soportes.

La suma de las probabilidades con $|x_j|>5\Lambda$ es $\le 2e^{-10\Lambda^2}$ para $\ell$ grande. Se aplica Chernoff en las dos direcciones con parámetro $5\Lambda/\sigma$ en valor absoluto. El logaritmo de la función generadora del conteo centrado es $n(e^v-1-v)$ para Poisson y $n\log\cosh(v/2)$ para la binomial al parámetro $v$, ambos con término principal $\sigma^2 v^2/2$ y resto $O(n|v|^3)$. La cola normal admite la misma mayoración. Para $|x_k|\le2\Lambda$ se deduce
$$
          |F(k)-\Phi(x_k)|\le C_1(\Lambda^3/\sigma)\phi(x_k).   \tag{3}
$$
En efecto para $x_k\le0$ se suma a izquierda incluyendo $k$ y para $x_k>0$ a derecha excluyéndolo. El error de la suma de Riemann de la densidad monótona en la semirrecta es $\le\phi(x_k)/\sigma$. La integral correspondiente es $\le C\phi(x_k)$, y las colas exteriores a $5\Lambda$ son despreciables incluso frente a $\phi(x_k)/\sigma$ pues $\sigma$ está acotada por una potencia fija de $\ell$.

Tomemos $k_\pm=\lfloor\mu+\sigma z\pm C_2\Lambda^3\rfloor$. Para $|z|\le\Lambda$ los dos $x_{k_\pm}$ están en el rango de (3), y la densidad normal entre ellos tiene cociente entre máximo y mínimo $1+o(1)$ por $\sigma\ge\Lambda^5/2$. Fijando $C_2>4(C_1+1)$, se tiene $F(k_-)<\Phi(z)<F(k_+)$. Esto demuestra (2), con sólo $O(\Lambda^3)$ en el caso grande.

### 3. Construcción en una fila

Traslademos y ampliemos el intervalo a $[0,2^m]$ con $m=O_P(\Lambda)$ y $2^m\le 2(1+\ell^P)$. En un árbol de mitades hasta longitud uno usamos normales estándar independientes, una para la raíz global y otra por nodo que se divide. En la raíz de longitud $n=2^m$ tomamos el incremento browniano $\sqrt n Z$ y mediante el cuantil de (2) con la misma $Z$ la cuenta de Poisson de media $n$. Para un nodo $I$ de longitud $l\ge2$, con cuenta $N_I$ e incremento $B_I$, se fija la mitad izquierda por
$$
       N_{I_-}=F^{-1}_{\operatorname{Bin}(N_I,1/2)}(\Phi(Z_I)),
       \qquad B_{I_-}=(B_I+\sqrt l\,Z_I)/2 .
$$
La otra mitad se determina por resta. El reparto condicional de Poisson en dos mitades y la descomposición gaussiana dan en cada ley las marginales exactas, iterando por las normales frescas. Las cuentas unitarias se completan con puntos uniformes independientes dados los totales y el movimiento con puentes ordinarios dados los incrementos. Se usan familias independientes en filas distintas. Los orígenes de los movimientos se pueden reajustar por constantes para realizar incrementos bilaterales.

Con fallo de potencia arbitraria se cumplen en todos los nodos y todas las filas las condiciones siguientes,
$$
        |Z|,|Z_I|\le\Lambda,\qquad
        |N_I-l|\le C(\sqrt l\,\Lambda+\Lambda^2),\qquad
                        |\sqrt{N_I}-\sqrt l|\le C'\Lambda .
$$
La segunda usa Chernoff para Poisson y una unión polinómica, por ejemplo con parámetros $\pm\min(1,\Lambda/\sqrt l)$ y $C$ suficientemente grande. Para la tercera se divide por $\sqrt l$ si $l\ge\Lambda^2$ y se usa la cota directa de ambas raíces en otro caso. En particular todas las cuentas caben en (2) con $P'=P+3$.

Con $E_I=N_I-l-B_I$, la construcción y (2) dan
$$
       |E_{I_\pm}|\le\tfrac12|E_I|
               +C\Lambda^{10}+\tfrac12|\sqrt{N_I}-\sqrt l|\,|Z_I|.
$$
También el error de la raíz es $\le C\Lambda^{10}$ por (2). Se obtiene esa cota con constante mayor en cada nodo. Todo prefijo entero es unión de a lo sumo $m+1$ nodos disjuntos. En los intervalos unitarios las cuentas son $O(\Lambda^2)$ y las oscilaciones brownianas $O(\Lambda)$ con el mismo tipo de excepción, por reflexión y unión. Se pasa así a todos los tiempos y luego por resta a todos los subintervalos, incluidos sus límites laterales. Esto demuestra (1).

### 4. Consecuencia para una franja

En la ventana considerada, simultáneamente para toda franja de $d$ filas, se tiene entre los libres crudos de Poisson y browniano con deriva uno
$$
          |P_{\rm Pois}^{\rm raw}(u,v)-P_d^{\rm raw}(u,v)|
                           \le C_P d\Lambda^{11}                \tag{4}
$$
en el acierto de (1), para cada par de puntas en dicha ventana. Basta comparar todas las particiones con cortes no decrecientes, una fila por intervalo, como en [44, §3]. En particular para tiempos entre $c\ell d$ y $C\ell d$ y $d\le\ell^{1/20}$, por [44, (4a)] el costo de sustituir la ley de visitas por la referencia se acota en unidades $s_d(\lambda)$, $\lambda\asymp\ell$, por
$$
            C_A\ell^{-1/2}(d^{2/3}\Lambda^{11}
                                            +d^{5/3}\Lambda).    \tag{5}
$$
Esto es una cota simultánea con fallo $O_A(\ell^{-A})$. Se puede imponer el piso de [44, §2] porque las visitas son viables en el acierto. Las versiones en norma $L^p$ del error con piso y en ventanas polinómicas se obtienen por el conteo y las oscilaciones, eligiendo la potencia de excepción según el orden y los grados de la ventana y del piso.

---

<a id="capitulo-72"></a>

## [72] Casi media potencia en la comparación de esperanzas

Ajustamos los parámetros de [44]–[55] usando [71] en la base. Las alturas auxiliares y las ventanas de cortes crecerán como potencias muy chicas de la pendiente temporal. Para conservar el cierre a diámetros grandes se aumenta el exponente de crecimiento del ensayo básico. El número de subfranjas en el paso compacto se fija después de esos cambios.

### 1. Resultado cuantitativo

Las conclusiones de [64, (1)–(6)], [66, (1)–(6)] y [67, (1), (5)–(7)] se mantienen para **todo**
$$
                          0<\gamma<1/2.                          \tag{1}
$$
En particular si $k\le\ell^\nu$ con $\nu\ge1$ fijo y $\ell=t/k$ suficientemente grande, para $S\le G\le F$ y $F_2$ la función de distribución GUE de Tracy–Widom,
$$
 \sup_{v\in\mathbb R}\left|
     \Pr\!\left\{\frac{h_G(t,k)-k g(\ell)}
                 {\sqrt\ell\, k^{1/3}}\le v\right\}-F_2(v)\right|
        \le C_{\nu,\epsilon}\big(\ell^{-1/4+\epsilon}+k^{-2/3}\big)
                   \qquad(\epsilon>0).                          \tag{2}
$$
El perfil de OSBD puede seleccionarse según los relojes. El límite con $k=t^{a+o(1)}$ tiene así error de distribución $O_\delta(t^{-\delta})$ para cada $0<\delta<\min((1-a)/4,2a/3)$. Para las medias y los momentos de las dos partes de la variable normalizada con piso cero en crudo, la primera potencia en (2) mejora a $\ell^{-1/2+\epsilon}$ a todo orden fijo $\ge1$. Las tasas de variación de [65] son sólo de la referencia. Los teoremas cualitativos del campo no exigen la nueva elección de exponentes.

### 2. Dos parámetros de tamaño

Basta demostrar las estimaciones con exponentes que tiendan a $1/2$. Fijemos un entero $J\ge2$ y escribamos
$$
                r=\ell^{1/J},\qquad N=J\nu,\qquad
                       r^N=\ell^\nu .
$$
Se distinguen los dos usos de $\ell$ en [44]–[55].

* En la pendiente física, en $s_m=\sqrt\lambda m^{1/3}$, $w_m=2\lambda m^{2/3}$, en las tangentes y en los cocientes de pendientes se mantiene $\lambda\asymp\ell=r^J$. Se conserva también el piso $-\ell^{10+4\nu}$ en la altura cruda. Toda ventana polinómica en $\ell$ es polinómica en $r$, y lo mismo ocurre con las cotas gruesas de momentos por conteos y piso. Una excepción de potencia arbitraria en $r$ sigue siéndolo en $\ell$ por tener $J$ fijo.
* Los exponentes para ventanas de cortes, alturas auxiliares y márgenes relativos se aplican a $r$. En particular
$$
 \begin{split}
   m_0&=\lceil r^{1/50}\rceil,\quad m_b=\lfloor r^{1/20}\rfloor,\quad
        r_0=r^{-1/1000},\\
   J_m&=\ell[1/2+r_0\log(m/m_0),\ 2-r_0\log(m/m_0)],\\
   R_c&=r^{1/10^6},\qquad R_e=r^{1/10000},\qquad W=r^{1/20000},\\
   d_*&=\lceil r^{1/200}\rceil,\qquad d_{**}=\lceil r^{1/100}\rceil .
 \end{split}                                                       \tag{3}
$$
Aquí $r^{1/10^6}$ significa $r^{1/1000000}$. En [48] se usa el límite de $r^{1/60000}$ para los tamaños de las listas y los cocientes de alturas que allí se restringen. Los parámetros locales de radio también llamados $r$ en otros capítulos son variables de ensayo, distintas del $r$ de (3).

En vez del primer término de [44, (1)] y el valor de $p$ de [55], usaremos
$$
   \xi=\frac1{2000N},\qquad p=10^6 J,\qquad
              e_m=r^{-J/2+1/4}m^\xi .                          \tag{4}
$$
En toda la inducción se tiene
$$
 \begin{split}
  r^{-J/2+1/4}\le e_m
      &\le r^{-J/2+1/4+1/2000}
          \le r^{-J/3},\\
  e_m R_c^p&\ge r^{J/2+1/4},\qquad e_m R_e=o(1).
 \end{split}                                                       \tag{5}
$$
El primer renglón usa $J\ge2$. En particular $e_m$ admite una cota inferior por una potencia fija de $r$ para retirar fallos arbitrarios. La razón entre tamaños sigue siendo $e_i/e_m=(i/m)^\xi$. Usamos [55, §2] con los cambios (3)–(4), es decir
$$
  \eta=\sigma=\xi/(10^4 p),\quad \alpha=1/(100p),\quad
  \rho=\eta/100,\quad \rho_0=\rho/2,\quad
  h=\left\lceil 10^5(p+10)/\min(\sigma,\alpha)\right\rceil .
$$
Se mantienen las reglas de elección de $H_*$, los umbrales de contacto y todos los órdenes auxiliares. Cada uno es finito y anterior al límite de $r$.

Afirmamos que [55, §1] vale con las sustituciones indicadas, entendiendo en (1) de ese teorema el nuevo $p$. Para verificarlo detallamos los usos de los tamaños que cambian.

### 3. Base y estimaciones de una sola ley

En [44, §3] se reemplaza (4) por [71, (4)]. En duración comparable con $d\ell$, hasta $m_b$ inclusive, [71, (5)] acota la norma de la diferencia de los dos núcleos, con fallo de potencia arbitraria, por
$$
       C_A r^{-J/2+1/12}\log^{11}(2+r)
                              =o(r^{-J/2+1/8}).
$$
Esto vale asimismo en media y en cualquier norma de orden fijo para la versión con piso negativo, pagando los fallos por momentos polinómicos. Hasta $m_b$ se conservan los dos coeficientes de la tangente browniana. La referencia en [44, §4] sólo requiere duraciones en cartas de pendiente comparable y $R_e^3m_0^{-1/3}=o(1)$ al aproximar su parábola. En [44, §4.1] la longitud $T=\ell^{21/20}\log^2\ell$ aún domina las duraciones nominales de la base. Para tiempos hasta $T$ el último error de (6c) se reemplaza por $C_A d\log^{11}(2+\ell)$, que se absorbe en $\sqrt\ell\,d^{1/3}$ pues $d\le r^{1/20}$. La prueba para tiempos mayores por Chernoff es la misma. Se obtienen así (6a) y (6b) de [44] con el factor físico $\sqrt\ell$.

Para [44, §5] tomemos $D<r^\zeta$ con $\zeta=1/(100(h+1))$. El lado derecho exigido en [39, (1)] con $C_*=2$ es al menos $2^{1-h}r^{-J/2+1/4-\zeta h}$, que domina el costo de comparación anterior incluso con un factor constante. Para $D\ge r^\zeta$ las colas de cualquier orden fijo por unión de cajas y el radio polilogarítmico de las trayectorias de la base dan excepciones de potencia arbitraria en $r$, exactamente como en [44, §5]. Comparan con un lado derecho al menos de potencia inversa fija porque $D\le R_e^2$. En (7)–(9) de [44] se usa $r^{-1/200}$ como error relativo, pues $m_0^{-1/3}=O(r^{-1/150})$ y $m_b^{-2/3}$ por todo polilogaritmo es $o(r^{-1/200})$. En (7) la razón de escala empleada al medir $U_m,V_m$ sigue conteniendo $\sqrt\ell$.

En [45, §§1–4] se tiene $r_0^2m_0^{2/3}$ mayor que todo polilogaritmo y $r^{-1/200}=o(r_0^2)$. Así [44, (8)–(9)] cubre la misma zona de colas grandes. Se elige el extremo polinómico superior en los niveles de cola mayor que los tamaños del piso y de las cuentas en las nuevas unidades. En el extremo acotado la transferencia usa $e_d C(u_0)^p=o(1)$ para cada $u_0$ fijo antes del límite. En la base a todo nivel se puede usar el nuevo acoplamiento en toda la duración abarcada. Los cambios de pendiente son relativos a $\ell$, con margen $c\ell r_0$ al pasar a una fracción de altura separada de uno. Por eso las diferencias de centros de [43, (3)–(4)] y la recurrencia de colas conservan sus pruebas. En el paso a ventanas de tamaño $R_e$ se tiene $R_e m_0^{-1/3}=o(r_0)$ y $e_d R_e=o(1)$.

En [46, §§3–5] el acoplamiento para los nodos de altura menor o igual que $m_b$, incluso bajo $m_0$, sigue teniendo error $o(1)$ en unidades propias. En la subdivisión se toma $\beta<\min(\zeta,10^{-5}/N)$ donde $\zeta$ es el exponente de regularidad de ese capítulo. Los factores $2^{k\beta}$ son $\le C r^{1/100000}$. En particular
$$
  r^{1/10000+1/100000}d_*^{-1/3}=o(r_0),
       \qquad d_*=o(d_{**}^{2/3}),\qquad d_{**}=o(m_0).
$$
Se mantiene el dominio de pendientes en los ensayos y el costo de detener las particiones. [47] usa las mismas estimaciones con parámetros de oscilación fijados antes del límite y las entradas de [28]–[29]. En particular no le hace falta una velocidad para la compacidad en variación total.

### 4. Ventanas y sustituciones

Verificamos los pasos que podrían limitar el nuevo $p$ o exigir un error mayor.

1. En [48, (1)] la cota de la mayor razón de alturas es $\kappa\le r^{1/60000}$. Se tiene $8W\kappa^{2/3}\le R_e$ y $W^{\rho_0}\kappa=o(W^2)$, por (3). El primer control de productos deja un error de potencia arbitraria en $r$ y se puede llevar por debajo de $e_t$ por cualquier potencia inversa fijada, por (5). La reducción posterior por [48, (7)–(8)] conserva el factor $e_t$ porque $(1-2p+(1-2\rho)h)/3>1$ y los órdenes de momentos usados en las excepciones se eligen después de $p,h$.
2. En [49] se tiene $p\ge10000$ y $h\ge100(p+1)$. Para $R\ge R_c$ se cumple $e_m R_c^p\gg R_e^{\rho_0}$ por (5). Para $R\le R_c$ el número de subdivisiones es fijo antes del límite, y la prueba usa [48] con el mismo $p$ tanto en la hipótesis como en la conclusión. La relación de los errores es exactamente la de [44]. Todas las absorciones por una potencia de la desventaja se conservan con $h$ como en §2. En [50] los errores de potencia arbitraria se hacen $o(e_t)$ y el paso de alturas de [43] usa $\xi<1/3$. Los coeficientes se eligen en el orden de [55, §2].
3. En [51, §§2–3] siguen siendo válidas las cotas de altura de las piezas, pues $12/10^6<1/60000$, $1/20-12/10^6>1/50$ y $9/10^6<1/10000$. Se mantienen $D=R^{1/20}$, $\delta=1/200$ y las otras potencias del radio $R$ de [51]. En [51, (9)] se necesita controlar $e_L(C R^\delta)^p/u$ con $u=C'R^{-1/5}$. Ahora, para $R\le R_c$,
$$
         e_L\le r^{-J/3}\le R^{-10^6 J/3},
                    \qquad \delta p+1/5=5000 J+1/5<10^6 J/3.
$$
Así el segundo término de aquella cota tiende a cero con $R$ uniformemente en $r$ y también el primero porque $2\delta<2/25$. Las cotas restantes requieren $p-(2-\rho)h<-100$, $9p-(1/20-9\rho)h<-100$ y $21+3p/4<p$, que se cumplen. En particular la prueba que usaba $p=10000$ funciona aquí con el valor mayor porque la comparación de intervalos usa simultáneamente el nuevo $e_L$.
4. En [52]–[54] se cumplen $\alpha<1/(48p)$, $\rho<\alpha/6$, $h\alpha\ge20(p+2)$ y $h\sigma\ge100(p+10)$. El centro auxiliar de [54, §2] cambia la parte izquierda de [44, (7)] en $O_n(e_m m^{-1/3})=o(r^{-1/200})$ y se conserva $e_m R_e=o(1)$. En el paso de altura sólo se piden $n,\omega$ fijos antes de tomar el límite, con las constantes de [41]–[42] para este $p$ fijo. En particular la pequeñez de $e_m$ permite primero todas las aplicaciones de [36, §6] y la comparación cualitativa de [28]–[29] se multiplica por la distancia de otra pieza. El uso de [54, (6)–(7)] conserva las ganancias, pues
$$
          (4p+3)\eta<\xi,\quad
          (2p+1+20/3)\eta<\xi,\quad 6p\alpha<1/4.
$$
Las potencias de los errores absolutos se eligen mayores que $J/2$ más los costos polinómicos del producto antes de tomar $r\to\infty$. Los términos $o(e_m)$ obtenidos al dejar las proporciones fijas siguen siendo relativos al nuevo $e_m$.

Con esto se aplica de nuevo el argumento de primera altura con falla de [55, §3], incluidas las pruebas a alturas menores sobre los intervalos completos $J_d$. Queda probada la afirmación al final de §2. También siguen valiendo las diferencias de medias de [55, (3)–(4)] con esos mismos coeficientes y errores. Las modificaciones del modelo sin obligatoriedad de visitas de [67, §3] se verifican sin cambios, pues [71, (4)] ya vale para el libre.

### 5. Paso a la forma y a las tasas

Para $d\le\ell^\nu$ se aplica lo anterior con $\nu+3$ en lugar de $\nu$ y el mismo $J$. El bloque de comparación de [57, §§2–4] conserva la altura $q=\lfloor\ell^{\nu+2}\rfloor$ y el grado físico de sus ventanas. Para evitar confusión, en esos apartados $q$ no es un orden de momento. La cota [44, (8)] vale para toda duración. El umbral $r_0$ al usarla en [45, §2] y [46, §3] se reemplaza por el de (3) y su cuadrado sigue venciendo al error relativo $r^{-1/200}$. En [57, §2] la separación relativa es incluso constante. En la estimación de [57, (4)] los costos de la unión en duraciones y de los supremos fuera de la ventana central son polinómicos en $\ell$ y las excepciones siguen siendo de potencia arbitraria en esa variable. [57, (6)] da pues de nuevo la cota $C_\beta\ell^\beta$ con $\beta=1/10$ admisible. Tanto para [57, (8)] como para el refuerzo de pendientes de [60, (1)] los errores adicionales son
$$
       O\!\left(\ell^{1/10}(d/q)^{2/3}
                 +\ell^{1/10}(d/q)^{1/3}\right)
         =O(\ell^{-17/30})=o(\ell^{-1/2}) .
$$
Se absorben por (5), que da $e_d\ge\ell^{-1/2}$, extendiendo a $d<m_0$ con $\widetilde e_d=e_{m_0}$. La cota inferior en el libre se obtiene igual que en [67, §3]. Se concluyen [60, (1)] y [67, (4)] con los centros y errores nuevos.

Finalmente
$$
           \widetilde e_d\le\ell^{-\gamma_J},\qquad
             \gamma_J=\tfrac12-\frac{1/4+1/2000}{J}.
$$
Si $0<\gamma<1/2$ se elige $J$ fijo con $\gamma_J>\gamma$. En [64, §1] se elige el grado $\nu$ suficientemente grande para las alturas auxiliares de (4) de ese capítulo y se utiliza la nueva cota en esas alturas. La antigua condición sobre $\nu$ que contenía $1/500-\gamma$ se reemplaza por $\gamma_J>\gamma$. La prueba de [64, §§2–3] sigue siendo determinista.

Para [66, §3] se hace lo mismo en todas las alturas. Bajo $m_0$ se usa [71, (5)] en lugar de [44, (4)] con el mismo margen de §3 de esta nota. En [61, §2] se conserva la prueba independiente con su altura de bloque física $\lfloor\ell^{1/20}\rfloor$, lo que mantiene el error relativo de allí. El cambio de perfil o convención por [61] cuesta a lo sumo $C\Lambda/s_d=O(\ell^{-\gamma})$ en esperanza del supremo. Los argumentos para los momentos en [66, §4] usan un $\gamma'$ estrictamente intermedio entre $\gamma$ y $\gamma_J$. Las mismas sustituciones bajo $m_0$ sirven para las dos medias de [66, §5] y [67, §4]. En pendientes comparables se puede tomar el parámetro físico de tamaño igual a $\lambda$ y aumentar el grado de altura por una constante como allí. Se obtienen (1) y (2) de esta nota y las demás afirmaciones. La elección de $J$ no se hace depender de $\ell$ y no se obtiene el extremo $\gamma=1/2$.

---

<a id="capitulo-73"></a>

## [73] Traslación vertical de una franja con una punta fija

Para pasar del ensayo con la parte positiva a la función de distribución usaremos una segunda franja independiente. El hecho útil es una cota de traslación de la ley de todo un perfil en variación total. El costo de la condición de orden se controla por la masa total después de la traslación.

### 1. Cota de traslación

Denotemos $\|\mu\|_{\rm var}=\sup_{|h|\le1}|\int h\,d\mu|$ para medidas con signo. Sean $d$ entero, $R\ge1$ con $R+1\le d^{1/3}/8$ y
$$
       H(v)=P_d(0,v),\qquad -R\le v\le R
$$
con la convención de [28, (1)]. Para todo $t\in\mathbb R$,
$$
   \|\operatorname{Ley}(H+t)-\operatorname{Ley}(H)\|_{\rm var}
                        \le C(1+R)|t| .                         \tag{1}
$$
Por inversión del tiempo y de las filas la misma cota vale para $P_d(v,0)$, ya que tiene la ley de $H(-v)$ en todo el intervalo. También vale para $d=\infty$ interpretando $P_\infty$ como la hoja. En efecto para $R,t$ fijos se puede pasar al límite por [28, §1] en cada ensayo continuo acotado, suficiente por regularidad de las leyes sobre $C([-R,R])$.

**Prueba finita.** Trabajamos primero en $[a,b]=[-R-1,R+1]$. Por la transformación a líneas ordenadas de [28, §1] desde el origen, el perfil se realiza como
$$
 A(v)=d^{1/6}\big(W_1(1+2v d^{-1/3})-2\sqrt d-2v d^{1/6}\big)
$$
en la primera línea. En efecto en las líneas ordenadas la mejor trayectoria desde tiempo cero puede subir de inmediato al primer nivel y permanecer allí. El valor inicial es común y todo salto demorado pierde una diferencia no negativa entre líneas. Condicionalmente al exterior y a las otras líneas, $A$ es un puente de varianza dos con puntas dadas, condicionado a superar estrictamente al segundo nivel en estas mismas coordenadas. La ventana queda separada del origen en tiempo browniano y la probabilidad de aceptación es positiva para casi todo dato exterior.

Sea $\psi$ la función continua igual a uno en $[-R,R]$, cero en $a,b$ y afín en los dos intervalos restantes. Para $t\ge0$ la transformación $T_t A=A+t\psi$ mantiene la condición de orden. Definamos
$$
 G(A)=\tfrac12\big(A(-R)-A(a)+A(R)-A(b)\big) .
$$
Bajo el puente libre $G$ tiene media cero y varianza uno. La densidad de la ley trasladada respecto de la ley original, para el puente **condicionado**, es
$$
  L(A)=\exp(tG(A)-t^2/2)\,
       \mathbf1\{A-t\psi\text{ supera al segundo nivel}\}.       \tag{2}
$$
Para el puente libre basta dividir las densidades de sus tres incrementos en la partición $a,-R,R,b$ con la suma fijada. La ley de los puentes internos se transporta por la interpolación afín entre las puntas. Al condicionar, el normalizador de la condición de orden se cancela y toda la masa de la imagen queda sobre trayectorias admisibles.

Denotemos por $\mathbb E_*$ la esperanza condicional original. Como $\mathbb E_* L=1$ y $G(T_t A)=G(A)+t$,
$$
 \begin{split}
 \mathbb E_*|L-1|&=2\mathbb E_*(L-1)_+
        =2\mathbb E_*\big(1-\exp(-tG(A)-t^2/2)\big)_+\\
        &\le 2t\mathbb E_*|G(A)|+t^2 .
 \end{split}
$$
En la segunda igualdad se integró $L(1-1/L)_+$ sobre $L>0$ por el cambio $T_t$. Así se evita toda cota sobre el inverso de la probabilidad de aceptación.

Falta integrar en los datos exteriores. Para $v\in[a,b]$ y $\theta=1+2v d^{-1/3}$, por escalamiento en un solo punto,
$$
  A(v)\ \stackrel{\rm ley}{=}\ \sqrt\theta\,P_d(0,0)-J(v),
           \qquad J(v)=\frac{4v^2}{(1+\sqrt\theta)^2}.
$$
La primera parte tiene momento absoluto de orden uno uniformemente acotado por [44, §4]. Se tiene $|J'(v)|\le C(1+R)$ en todo el intervalo. Luego $\mathbb E|G(A)|\le C(1+R)$. Restringiendo al intervalo central obtenemos (1) para $0\le t\le1$. Para $t>1$ basta la cota dos y para $t<0$ se usa la invariancia de la distancia por una traslación común.

### 2. Sustitución contra un umbral

Tomemos leyes $Q,P$ de núcleos en $I\times J$ como en [29, §1], con $\|Q-P\|_{\rm max}\le\delta$ en el sentido de [29, (1)]. Sea $F\in\mathcal U(I)$ y sea $H_0$ un perfil continuo aleatorio en $J$ independiente del núcleo, tal que
$$
 \|\operatorname{Ley}(H_0+t)-\operatorname{Ley}(H_0)\|_{\rm var}
                             \le D|t| .
$$
En tal caso, escribiendo $M_E=F\star E\star H_0$ para un núcleo de ley $E$,
$$
    \sup_{z\in\mathbb R}|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                          \le D\delta .                         \tag{3}
$$
El enunciado permite condicionar primero en $F$ si para cada elección de ley las tres variables $F$, núcleo y $H_0$ son conjuntamente independientes. También se pueden agregar perfiles fijos a $H_0$ en la maximización, admitiendo $-\infty$ con máximo real.

En efecto para $h$ continuo sea $U(h)$ la diferencia de las esperanzas de $(F\star E\star h-z)_+$ sobre los dos núcleos. Se tiene $|U(h)|\le\delta$. Para $t>0$,
$$
     \left|\mathbb E\frac{U(H_0)-U(H_0-t)}t\right|\le D\delta .
$$
El cociente de la parte positiva antes de promediar toma valores en $[0,1]$ y tiende al indicador de exceder estrictamente $z$. Por convergencia dominada resulta (3), sin hipótesis de momentos del máximo de $H_0$. La misma prueba vale con el perfil adicional fijo al incorporarlo al argumento del ensayo.

Si $H_0(y)=c H(\phi(y))+h_0(y)$, para $c>0$, $\phi$ continua con imagen en $[-R,R]$ y $h_0$ continua determinista, sirve $D=C(1+R)/c$ por (1). Además, para cualquier funcional medible real $V$ con $V(h+t)=V(h)+t$, se tiene
$$
        \Pr\{V(H_0)\in [z,z+u]\}\le D u \qquad(u\ge0).           \tag{4}
$$
Basta tomar diferencias de funciones de distribución para intervalos semiabiertos y ampliar por la izquierda. El argumento permite fijar primero variables independientes adicionales. En (3) importa la regularidad de la ley del perfil completo porque $U$ no depende en general de un único valor de $h$.

---

<a id="capitulo-74"></a>

## [74] Localización de cortes en una composición de dos leyes

Se estudia el máximo de la suma de un prefijo de Poisson y una franja final browniana, con una tangente propia para cada ley. Queremos localizar el corte en la escala de la franja corta aunque la razón de alturas sea grande. Usaremos estimaciones simultáneas antes de elegir cortes según los procesos.

### 1. Tangentes y pendientes efectivas

Fijemos $\nu\ge1$. Consideremos bandas de $1\le j\le\ell^\nu$ filas en una ventana de tiempos e índices de grado polinómico fijo en $\ell$. Se puede trasladar la ventana por un origen determinista y ampliarla en un grado fijo. Una banda pura usa una de las siguientes leyes crudas $D_j(u,v)$.

* Visitas completas de Poisson $K_j^{\rm raw}(u,v)$ de [44, §2], con puntas cerradas y $-\infty$ en inviabilidad. La forma es $g_D=g$ y el apoyo es $b_D(\theta)=b_\theta\in\partial^+g(\theta)$.
* Libre de Poisson $L_j(u,v)$ de [67, §1] o referencia browniana con deriva uno $v-u+L_j^B(u,v)$ de [28, §1]. Se usa $g_D=a$, $b_D=b$ con $a(\theta)=\theta+2\sqrt\theta$, $b(\theta)=1+\theta^{-1/2}$.

Para $V=v-u\ge0$, $\theta\asymp\ell$ pongamos
$$
 D_{j,\theta}(u,v)=D_j(u,v)-j g_D(\theta)-b_D(\theta)(V-j\theta),
 \qquad s_j(\theta)=\sqrt\theta\,j^{1/3},\qquad w_j(\theta)=2\theta j^{2/3}.
$$
Una vez fijado $\theta$ y el apoyo, las cantidades centradas se componen por maximización en las bandas de un mismo tipo por [44, (2)] y [67, §3] o por la definición browniana. Usaremos también sumas de cantidades centradas de distinto tipo en bandas sucesivas. En éstas la dependencia de los centros respecto del corte se conserva.

Fijemos $\eta>0$. Con probabilidad $1-O_A(\ell^{-A})$ para cualquier $A>0$, simultáneamente en las bandas, puntas y $\theta$ en el rango fijado, con $x=V/(j\theta)$, se tiene
$$
 D_{j,\theta}(u,v)\le C\ell^\eta s_j(\theta)
                             -c j\sqrt\theta (\sqrt x-1)^2,        \tag{1}
$$
y para $x\asymp1$,
$$
 D_{j,\theta}(u,v)\ge -C\ell^\eta s_j(\theta)
                             -C j\sqrt\theta (\sqrt x-1)^2 .       \tag{2}
$$
Las comparabilidades son con constantes positivas finitas prefijadas y se permite dependencia de los parámetros fijos en las cotas. Las afirmaciones abarcan todas las elecciones de apoyos.

**Duraciones comparables.** Primero, para $\mu=V/j\asymp\ell$,
$$
                 |D_j(u,v)-j g_D(\mu)|\le C\ell^\eta s_j(\mu).
                                                                    \tag{3}
$$
Para las dos leyes de Poisson y puntas enteras usamos [55, §1], en particular [45, (2)] a radio uno, y [60, (1)] o [67, (4)]. Se toma $\mu$ como parámetro de tamaño y como pendiente, aumentando el grado de altura en uno si hace falta, más el aumento para [60]. Así en ese único punto el error dividido por $s_j(\mu)$ tiene momentos de todos los órdenes fijos uniformemente, inicialmente con piso en las visitas. Se retira el piso por viabilidad simultánea de [44, §2]. Bajo el umbral $m_0$ correspondiente usamos [44, (6a)–(6b)] y [60, (1)] con centro de base. Por Markov de orden suficientemente alto y unión polinómica obtenemos (3) en los pares enteros. Se redondea por ambos lados y se usa monotonía en inclusión de intervalos. Los apoyos de las formas son acotados por [57, (2)], por lo cual el costo determinista es $O(1)$. Esto da (3) para tiempos reales. Restando la tangente, [64, (2)] con $H>\nu+1$ da (1) y (2) para estas dos leyes, pues $j\sqrt\ell\,\ell^{-2H}=o(s_j(\theta))$. Para $a$ la identidad del defecto es exacta.

**Fuera del rango comparable para Poisson.** Basta considerar $x\notin[1/2,2]$. En [44, (8)] se puede usar directamente como centro $j g_D(\theta)+b_D(\theta)(V-j\theta)$. Para $g$ se verifica [44, (7)] por [60, (1)] a la altura $m_0$ de la pendiente $\theta$, dado que los coeficientes de base son los de la referencia y $m_0^{-1/3}=O(\ell^{-1/150})$. Para $a$ la diferencia de coeficientes es cero. La prueba de [44, (8)] usa [44, (6a)] simultánea en $\theta$ y vale también para el libre. Por tanto se puede absorber el error $C\ell^{-1/200}j\sqrt\ell$ en una fracción del cuadrado por estar $x$ separado de uno. El término polilogarítmico cabe en (1).

**Ley browniana.** En puntas enteras a distancia $V$, la desviación de $V+2\sqrt{jV}$ es a lo sumo $C_A\log^C\ell\,\sqrt V\,j^{-1/6}$ salvo fallo de potencia arbitraria por el mismo argumento de un punto que en [44, (6c)], incluido $V=0$ por igualdad. Al redondear hacia afuera para una cota superior, se prolonga la trayectoria por la primera y la última fila en intervalos de longitud a lo sumo uno. Para la inferior en duración comparable se prolonga desde el intervalo interior. Las oscilaciones de los procesos en esos intervalos son a lo sumo polilogarítmicas por reflexión y unión. La variación de la forma es $O(1)$ si $x\in[1/2,2]$ y $O(1+\sqrt j)$ en general. En $x\notin[1/2,2]$ este último costo es $o(j\sqrt\theta(\sqrt x-1)^2)$ uniformemente. El error estocástico se acota por $C_A\log^C\ell\,s_j(\theta)(1+|\sqrt x-1|)$, del que se absorbe la parte lineal por medio cuadrado y $C'_A\log^{2C}\ell\,s_j(\theta)$. Esto da (1)–(3).

### 2. Corte desde un extremo de una banda pura

Fijemos $0<\kappa<1$ y $0<\eta<\kappa/100$. En el evento anterior, para una trayectoria óptima pura de altura $n$ y pendiente efectiva $\theta=V/n\asymp\ell$, sea $V_L$ la duración asignada a las últimas $L$ filas. Para todas las trayectorias y todos sus cortes admisibles, si $\ell^\kappa\le L\le n$,
$$
               |V_L-\theta L|\le C\ell^{\eta/2}w_L(\theta).
                                                                    \tag{4}
$$
También vale para las primeras $L$ filas.

En efecto todo subtramo de filas con las puntas heredadas es óptimo entre ellas. Las visitas son viables en la banda original por (2). Partimos del tramo de altura $n$ y bajamos desde el extremo final de altura $j$ a su parte final de altura $i=\max(L,\lceil j/2\rceil)$ mientras $j>L$. Denotemos por $\theta_j$ la pendiente efectiva del tramo actual y supongamos $\theta/2\le\theta_j\le2\theta$. Aplicando (2) al todo en $\theta_j$ y (1) a las dos partes en la misma tangente, se obtiene
$$
        c i\sqrt{\theta_j}(\sqrt{\theta_i/\theta_j}-1)^2
                         \le C\ell^\eta s_j(\theta_j).
$$
Se usó que los centros se suman y se descartó la otra penalización, incluso si $j-i$ es muy chico. Como $i\ge j/2$, resulta $|\theta_i/\theta_j-1|\le C\ell^{\eta/2}i^{-1/3}$. La suma de los lados derechos hasta $L$ es a lo sumo $C'\ell^{\eta/2}L^{-1/3}=o(1)$ por progresión geométrica, con a lo sumo un paso final adicional. Multiplicando las razones se verifica la hipótesis en todo paso y se deduce (4). El argumento desde el extremo inicial intercambia las partes que se conservan.

### 3. Incrementos del prefijo largo

Fijemos $0.95\ell\le\lambda\le1.05\ell$, abreviando $s_i=s_i(\lambda)$ y $w_i=w_i(\lambda)$. Sean $m=n+d\le\ell^\nu$, $d\ge\ell^\kappa$ y $n\ge d/2$. Supongamos $|u|\le R_0 w_m$ para $R_0$ fijo. Escribamos
$$
              t_0=n\lambda,\qquad t=t_0+w_d z,\qquad u\le t .
$$
Para una banda pura se tiene, simultáneamente en estos datos en la ventana,
$$
      D_{n,\lambda}(u,t)-D_{n,\lambda}(u,t_0)
                     \le C\ell^{2\eta} s_d(1+|z|)^{1/2}.          \tag{5}
$$
Se permite inviabilidad del primer valor. El segundo es finito por (2) ya que $|u|\le C w_n$.

Para probar (5) tomemos $L=\lceil d(1+|z|)^{3/2}\rceil$. Si $L\ge n/10$, (1) para $t$ y (2) para $t_0$ dan la cota $C\ell^\eta s_n$, suficiente por la elección de $L$. Si $L<n/10$ se tiene $|t-t_0|\le w_L$, de modo que $\theta=(t-u)/n=\lambda+O(w_n/n)$ es comparable. Tomemos una trayectoria óptima hacia $t$ y sea $p$ su corte antes de las últimas $L$ filas. Por (4),
$$
 \begin{split}
        |t-p-\lambda L|
          &\le C\ell^{\eta/2}w_L+(|u|+|t-t_0|)L/n
           \le C'\ell^{\eta/2}w_L,\\
        |t_0-p-\lambda L|&\le C''\ell^{\eta/2}w_L .
 \end{split}
$$
Aquí $w_n L/n\le w_L$ y $\ell^{\eta/2}L^{-1/3}=o(1)$. Podemos conservar el prefijo hasta $p$ y completar hacia $t_0$ por (2). Al restar cancelamos exactamente el prefijo en la tangente de $\lambda$. El valor centrado de las últimas $L$ filas hacia $t$ es a lo sumo $C\ell^\eta s_L$ por (1) y hacia $t_0$ al menos $-C\ell^\eta s_L$ por (2), pues el cuadrado de la desviación en unidades $w_L$ es $O(\ell^\eta)$. Esto da (5), incluso con $\ell^\eta$ en lugar de $\ell^{2\eta}$.

### 4. El corte entre dos leyes y el corte interior

Con los mismos $m,n,d,u$ y la misma $\lambda$, tomemos una banda pura $D$ seguida por otra pura $\widehat D$, de cualquiera de los tipos de §1, cada una con su propio centrado en $\lambda$. En la aplicación las bandas son independientes. En el máximo
$$
       \max_{u\le t\le m\lambda}
        \{D_{n,\lambda}(u,t)+\widehat D_{d,\lambda}(t,m\lambda)\}
                                                                    \tag{6}
$$
todo corte óptimo cumple
$$
                         |t-n\lambda|\le w_d\ell^{6\eta}.        \tag{7}
$$
En efecto el valor en $t_0=n\lambda$ es finito. Al comparar con éste, el aumento del prefijo se acota por (5). Para la segunda banda el aumento dividido por $s_d$ es, por (1)–(2), a lo sumo
$$
        C\ell^\eta-c d^{2/3}\big(\sqrt{1-2z d^{-1/3}}-1\big)^2
                   \le C\ell^\eta-c'\frac{z^2}{1+|z|}.
$$
Se racionaliza el cuadrado en el dominio $1-2z d^{-1/3}\ge0$. Para $|z|\ge\ell^{6\eta}$ esta pérdida domina $C\ell^{2\eta}(1+|z|)^{1/2}$, lo que da (7). El máximo existe por semicontinuidad en el compacto. La misma conclusión vale si se suma cualquier función semicontinua superior de $u$ con máximo real en su intervalo compacto y se maximiza también en $u$, pues la comparación conserva $u$.

Precisemos el uso con tres bandas de alturas $n,q,d$ y $m=n+q+d\le\ell^\nu$, con
$$
       \ell^\kappa\le d\le q\le2d,\qquad
                       n=0\ \text{o}\ n\ge q+d .
$$
En un caso las dos últimas bandas son del mismo tipo y se componen como banda pura, y en el otro son las dos primeras las que se componen como banda pura. Se considera una sola realización de las bandas puras por tipo, de modo que (1)–(5) valen también para las uniones puras utilizadas. Entonces en **cada** caso, para todo $|u|\le R_0 w_m$ y toda trayectoria óptima con salida $m\lambda$, los cortes $t_1,t_2$ en los niveles $n,n+q$ verifican
$$
           |t_1-n\lambda|\le w_q\ell^{8\eta},\qquad
           |t_2-(n+q)\lambda|\le w_q\ell^{8\eta}.                \tag{8}
$$
Para $n=0$ se lee $t_1=u$. Si las dos últimas se componen, (7) da la primera cota para $n>0$ con error $C w_q\ell^{6\eta}$ y para $n=0$ basta el tamaño de $u$. La pendiente de la unión final es comparable porque $\ell^{6\eta}q^{-1/3}=o(1)$. Se aplica (4) para las últimas $d$ filas y se suma el error de interpolación, a lo sumo el de la primera punta. Si las dos primeras se componen, (7) da la cota en $t_2$ con error $w_d\ell^{6\eta}$ y la pendiente de la unión inicial es comparable. En el corte $t_1$ usamos (4) para las últimas $q$ filas de esta unión y sumamos como error de la interpolación a lo sumo
$$
                |t_2-(n+q)\lambda|+\frac{q}{n+q}|u|
                              \le C w_q\ell^{6\eta}
$$
por $m\le2(n+q)$ y $q\le n+q$. Esto termina (8).

Todas las cotas se dedujeron del mismo evento de §1 con rangos de comparabilidad ensanchados por factores fijos. No se condiciona la ley de una pieza en que sus cortes óptimos hayan caído en las ventanas. Se puede comparar primero con máximos restringidos a las ventanas deterministas y pagar el fallo fuera del cálculo con leyes independientes.

---

<a id="capitulo-75"></a>

## [75] Tasa de distribución con una punta fija

Sustituimos sucesivamente franjas, dejando hasta la última comparación una banda browniana que llega a una punta fija. La longitud de esta banda se divide por dos en cada paso. Trabajamos en sus unidades para aplicar [73, (3)] sin una pérdida de potencia en la distancia entre leyes.

### 1. Enunciados

Fijemos $\nu\ge1$ y $0<\gamma<1/2$. Si $1\le k\le\ell^\nu$, $\ell=t/k$ suficientemente grande, para la altura de OSBD con $S\le G\le F$ y $Z$ de ley GUE de Tracy–Widom,
$$
  \sup_{z\in\mathbb R}
    \left|\Pr\!\left\{\frac{h_G(t,k)-k g(\ell)}{\sqrt\ell\,k^{1/3}}
                          \le z\right\}-\Pr\{Z\le z\}\right|
                   \le C_{\nu,\gamma}(\ell^{-\gamma}+k^{-2/3}).
                                                                    \tag{1}
$$
Se permite selección medible del perfil según los relojes y el valor crudo $-\infty$ en inviabilidad. Con piso cero en crudo para la altura, si $X_G$ es la variable normalizada de [66, §1] con $d=k$ y $\lambda=\ell$, se tiene para todo $p\ge1$ fijo
$$
 \begin{split}
   W_p^p(\operatorname{Ley}(X_G),\operatorname{Ley}(Z))
   +\sum_{\pm}|\mathbb E(\pm X_G)_+^p-\mathbb E(\pm Z)_+^p|
              \le C_{\nu,\gamma,p}(\ell^{-\gamma}+k^{-2/3}).
 \end{split}                                                       \tag{2}
$$
En particular si $k=t^{a+o(1)}$ con $0<a<1$ fijo, los errores de (1) y (2) son $O(t^{-\delta})$ para todo
$$
                  0<\delta<\min\{(1-a)/2,\ 2a/3\}.
$$
Se toma primero $\nu>a/(1-a)$ al menos uno y luego $\gamma$ cercano a $1/2$.

Más generalmente, en [66, §2] sea $m$ la altura que allí se llama $d$ y supongamos que una de las dos puntas es fija. Se conserva la definición de $M_Q,M_P$ y el mismo rango de $m$, con $m\ge m_R$ suficientemente grande según $R$ salvo en el par $(0,0)$ donde $m\ge1$. Una punta fija significa que uno de los dos perfiles de prueba vale $-\infty$ fuera de un solo punto. Entonces
$$
    \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                          \le C_{\nu,\gamma,R,B}\ell^{-\gamma}.  \tag{3}
$$
Se incluyen el piso cero y la versión cruda, las perturbaciones de tiempos de módulo $\le B\log(2+\ell)$ y todas las selecciones de [66, §2]. La constante es uniforme en los perfiles de prueba deterministas y los umbrales. Se puede condicionar en datos externos que mantengan las leyes de los procesos. También vale (3) para visitas completas y para el libre de Poisson sin perturbaciones, usando para el libre $a,b$ en vez de $g,b_\lambda$. Para pruebas en que ambas puntas varían arbitrariamente, [72, §1] da el exponente $\gamma/2$. La condición de punta fija en (3) se impone en el máximo que se prueba y no a cada trayectoria por separado.

### 2. Comparaciones en unidades de una banda

Usamos primero como ley real cruda una de las dos de Poisson de [74, §1], con su centro correspondiente. Mantenemos $\lambda/\ell\in[0.95,1.05]$. Escribimos $s_j=\sqrt\lambda j^{1/3}$ y $w_j=2\lambda j^{2/3}$. En altura $j$ denotemos por $Q_j$ el núcleo en $(w_j x,j\lambda+w_j y)$ centrado como en [74, §1], dividido por $s_j$, con piso cero antes de centrar. Se admiten traslaciones temporales deterministas. La referencia en las mismas unidades, con su centro, es $P_j$ de [28, (1)].

Fijemos un entero $J\ge2$ tan grande que
$$
          \gamma_J=1/2-(1/4+1/2000)/J>\gamma .
$$
Usamos [72, §§2–5] para alturas de observación hasta $\ell^\nu$, incluidos los aumentos de grado al tomar [60, (1)] y [67, (4)]. En particular $m_b=\lfloor\ell^{1/(20J)}\rfloor$, $p_0=10^6J$ es el exponente de [72, (4)] y $R_e=\ell^{1/(10000J)}$. Fijemos
$$
 \kappa=1/(30J),\qquad 0<\eta<\kappa/100,\qquad
  9\eta<1/(10000J),\qquad
      10(p_0+2)\eta<\gamma_J-\gamma .
$$
En cualquier intervalo centrado en cero de longitud $1\le R'\le R_e$, para $m_b/3\le j\le\ell^\nu$, por [55, (1)] en la versión de [72],
$$
       \|\operatorname{Ley}(Q_j)-\operatorname{Ley}(P_j)\|_{\rm max}
                            \le C\ell^{-\gamma_J}(R')^{p_0}.     \tag{4}
$$
En efecto $m_b/3>m_0$ al crecer $\ell$. El cambio de centro desde los dos coeficientes de [55] cuesta $\le C\ell^{-\gamma_J}(1+R')$ en la norma uniforme por [72, §5]. El cambio de piso desde el negativo cuesta menos que cualquier potencia inversa fijada en esperanza de la misma norma por [44, §2], ya que $R' j^{-1/3}=o(1)$. Las dos operaciones se pagan directamente por Lipschitz en la prueba de [29, (1)].

Para $1\le j\le m_b$ y una ventana de longitud $1\le R'\le R_e$ centrada en cero, restringida a los pares de duración entre $j\lambda/2$ y $2j\lambda$, tenemos en un acoplamiento, con fallo $O_A(\ell^{-A})$,
$$
          \sup |Q_j-P_j|\le C_A \ell^{-\gamma_J}(1+R') .         \tag{5}
$$
En efecto [71, (4)–(5)] cuesta a lo sumo $C_A\ell^{-1/2+1/(12J)}\log^{11}(2+\ell)$, absorbido por la cota indicada. Se suma el mismo cambio de centro de [72, §5] porque hasta $m_b$ los coeficientes son los brownianos en la inducción. El acoplamiento se puede tomar independiente de los procesos de las demás bandas.

### 3. Sustitución hasta la base

Por traslación diagonal fijamos la salida en $m\lambda$ y tomamos entradas $u=w_m x$ con $|x|\le R_0=2R$, sumando al valor **antes** de dividir por $s_m$ el término $s_m f(x)$, con $f$ semicontinua superior de máximo real. El valor finito del otro perfil se puede incluir en $f$. Para el caso inverso se invierten tiempo y orden de las filas de los dos núcleos puros. Este paso es para las visitas y el libre, antes de incorporar los perfiles de OSBD.

Si $m\le m_b$ aplicamos (5) en el compacto fijo de las puntas consideradas, o en el punto. Por [63, (1)] la referencia maximizada tiene densidad acotada uniformemente según $R$. En los tamaños menores del dominio puntual basta la proyección gaussiana de [66, §3]. Por tanto los valores de las funciones de distribución difieren en $O(\ell^{-\gamma_J})$, pagando además el fallo de potencia arbitraria. En esta prueba y las que siguen, si $|X-Y|\le h$ salvo fallo de probabilidad $p_1$ y $Y$ tiene densidad $\le D$, la diferencia uniforme es $\le p_1+D h$ por inclusión de sucesos.

Para $m>m_b$ consideremos, para cada $l$ entre cero y $m$, el máximo $M(l)$ con las primeras $m-l$ filas de ley real y las últimas $l$ brownianas. Las familias son independientes y se usan los centros de [74, §1] para cada parte, con $\lambda$ y los apoyos fijos. Se maximiza la suma de las partes crudas centradas y $s_m f(x)$ en $x$ y en el tiempo de corte entre $u$ y $m\lambda$. Se divide el resultado por $s_m$. Las partes vacías sólo identifican las puntas a sus lados. Se admite $-\infty$ si no hay trayectoria. Así $M(m)$ es el máximo browniano que buscamos y $M(0)$ el de la ley real sin piso. El uso de distintos centros en las dos piezas no pretende que la ley de la suma sea estacionaria en $l$.

Comenzamos en $l=m$. Mientras $l>m_b$ tomamos
$$
                  n=m-l,\qquad d=\lfloor l/2\rfloor,\qquad q=l-d
$$
y comparamos $M(l)$ con $M(d)$, procediendo después con $l=d$. Tenemos $d\ge m_b/3\ge\ell^\kappa$, $d\le q\le2d$ y $n=0$ o $n\ge l$. En ambas leyes escribimos la composición con tres bandas de alturas $n,q,d$. El corte $t_1$ entre la primera y la segunda y el $t_2$ entre la segunda y la tercera se restringen a
$$
             t_1=n\lambda+w_q z_1,\qquad
             t_2=(n+q)\lambda+w_q z_2,\qquad
                 |z_1|,|z_2|\le U=\ell^{8\eta} .
$$
Por [74, (8)] el máximo restringido da el mismo valor que el completo salvo fallo de potencia arbitraria. Si $n=0$, $t_1=u$ siempre cae en la ventana. De otro modo cada duración del prefijo es comparable con $n\lambda$ porque $m\le2n$ y $U q^{-1/3}=o(1)$. Las otras dos duraciones son también comparables con las nominales. Usamos entonces piso cero en cada pieza real por [44, §2] pagando un fallo de potencia arbitraria. Desde aquí trabajamos con las leyes **sin condicionar** de estas piezas restringidas.

Antes de la división por $s_m$ dividamos en cambio por $s_q$, ajustando el umbral por $s_m/s_q$. La primera pieza maximizada con $s_m f$ da un perfil $F$ semicontinuo superior en $z_1$ de máximo real, independiente de las otras. Para $n=0$ es $s_m f(w_q z_1/w_m)/s_q$, extendido por $-\infty$ fuera de su intervalo. La última pieza da
$$
             H_0(z_2)=\frac{s_d}{s_q}
                     P_d\big((q/d)^{2/3}z_2,0\big).
$$
Por [73, (1)] su ley satisface la hipótesis de [73, (3)] con $D\le C U$ porque $2^{2/3}U+1\le d^{1/3}/8$ para $\ell$ grande. La pieza intermedia tiene ley $P_q$ o $Q_q$. En particular el cambio de pendiente lineal al variar el corte ya está incluido en cada núcleo y no hay que desplazar aleatoriamente $H_0$. Usando (4) con $R'=2U\le R_e$ y después [73, (3)], obtenemos
$$
 \sup_z|\Pr(M(l)\le z)-\Pr(M(d)\le z)|
              \le C\ell^{-\gamma_J} U^{p_0+1}+O_A(\ell^{-A}).   \tag{6}
$$
El umbral puede ser arbitrario tras el cambio de unidades, por lo que no aparece la razón $s_m/s_q$ en esta cota.

### 4. Última banda y transferencia

Al detener la serie se tiene $m_b/3\le l\le m_b$ y $m-l\ge l$. Para comparar $M(l)$ con $M(0)$ conservamos un mismo prefijo y restringimos el corte a $(m-l)\lambda+w_l z_1$ con $|z_1|\le U$. Sirve [74, (7)] en ambos casos, pues el segundo admite la composición con dos bandas reales del mismo tipo. Los pisos de las piezas se cambian como en §3. Dividimos ahora por $s_l$ y acoplamos las dos opciones de última banda por (5), independientemente del prefijo. Al maximizar con el perfil producido por éste, la diferencia en valor es a lo sumo $C_A\ell^{-\gamma_J}U$ salvo fallo de potencia arbitraria. El valor con última banda browniana tiene densidad $\le C U$ por [73, (4)] condicionalmente al prefijo. Luego el costo en funciones de distribución es
$$
                     C_A\ell^{-\gamma_J} U^2+O_A(\ell^{-A}) .
$$
No se impone independencia entre la diferencia acoplada y el valor con última banda browniana.

Hay $O_\nu(\log(2+\ell))$ comparaciones en (6). La condición $10(p_0+2)\eta<\gamma_J-\gamma$ absorbe el costo de todas ellas y de la última en $O(\ell^{-\gamma})$. Se obtiene (3) para los núcleos puros, también con el piso cero por viabilidad simultánea. El enunciado para OSBD se deduce de [61, (1)] como en [66, §3]. En la ventana fija de los datos originales la diferencia con las visitas es a lo sumo $C_A\log(2+\ell)/s_m$ en norma uniforme salvo fallo de potencia arbitraria, con todas las selecciones admitidas. Se trasladan los dos umbrales y se usa la densidad acotada de la referencia maximizada por [63, (1)] o la proyección en tamaños chicos. Así se paga $O(\ell^{-\gamma})$ también en este último paso. La identidad por inversión que usamos para los núcleos de visitas con puntas cerradas no se requiere para el perfil de OSBD.

### 5. Ley puntual y centros

Aplicando (3) en el punto y [65, (1)] obtenemos (1). Para (2) basta el argumento de cuantiles de [66, §4]. En detalle, para $Y_k=P_k(0,0)$ usamos (3) con $\gamma<\gamma'<1/2$ y momentos de todos los órdenes de $X_G,Y_k$ uniformes por [66, §4]. Para las funciones de distribución $F_X,F_Y$ resulta
$$
   \int_{\mathbb R}|v|^{p-1}|F_X(v)-F_Y(v)|\,dv
          \le C\ell^{p\beta-\gamma'}+C_h\ell^{(p-h)\beta}
          =O(\ell^{-\gamma}),
$$
cortando en $\ell^\beta$ con $0<p\beta<\gamma'-\gamma$ y $h>p+\gamma/\beta$. La misma integral entre $Y_k,Z$ es $O(k^{-2/3})$ por [65, (1)]. La suma de ambas controla el costo en (2) por [66, §4] e integración de las dos colas.

Para OSBD y las visitas se pueden usar los centros de medias del plano de [66, §5] en (1)–(3), por [72, §5] y el mismo cambio de umbrales. Para el libre en (3) se conservan $a,b$, o se usan las medias de la propia ley libre por [67, (4)–(5)] y [72, §5]. En (2) el cambio determinista es $O(\ell^{-\gamma})$ en la variable normalizada y se usan momentos de orden superior para las dos potencias. Reemplazar en el centro de una sola caja la media $m_k$ de la referencia por $\mathbb E Z$ mantiene (1)–(2) por [65, (1)] y la densidad acotada de $Z$. Los errores en (1)–(3) son de leyes de valores escalares. No dan una tasa del error uniforme entre todo el campo y el paisaje en un acoplamiento.

---

<a id="capitulo-76"></a>

## [76] Traslación vertical de la hoja completa

Damos una versión de [73, (1)] para la ley del núcleo entero sobre un cuadrado. Para ello acotamos la probabilidad de que una trayectoria óptima aún no haya llegado a las primeras $k$ líneas ordenadas a corta distancia de la salida. Usamos la identidad de inversión de [DOV, Lema 5.3]. La cota de entrada es más burda en la posición que la asintótica de [DOV, Lema 7.1] y tiene un error explícito para alturas finitas.

### 1. Resultado

Consideremos $P_m$ de [28, (1)] sobre $[-R,R]^2$, con $R\ge1$ y $32(R+1)\le m^{1/3}$. En la convención de variación de [73, §1] vale
$$
  \|\operatorname{Ley}(P_m+t)-\operatorname{Ley}(P_m)\|_{\rm var}
                   \le C(1+R)^4 |t|,
                         \qquad t\in\mathbb R .                  \tag{1}
$$
Se incluye $m=\infty$ con la hoja de Airy parabólica. La traslación es por una constante común a todas las evaluaciones. Por imagen medible vale la misma cota en la ley de la salida de un perfil de prueba, e incluso en la ley de varias salidas trasladadas juntas.

Por traslación diagonal en ley podemos usar $[0,2R]^2$. Escribimos
$$
   \theta(v)=1+2v m^{-1/3},\qquad a=\theta(-1),\qquad z=\theta(2R).
$$
Para $m$ finito las entradas están en $[0,z-1]$ y las salidas en $[1,z]$ en tiempo original. Por [28, §1] realizamos todo el núcleo como último paso en las líneas ordenadas $W=W B$ desde cero, con los mismos centros y escalas. Para $1\le k\le m$ sea $Y_k$ el núcleo obtenido exigiendo que en tiempo $a$ la trayectoria ya esté en alguna de las primeras $k$ líneas. Exactamente, se corta el camino en $(a,i)$ para un $1\le i\le k$ y se maximiza en ambas partes y en $i$. Se permiten varios saltos simultáneos. Estos máximos existen y son continuos en las dos puntas, por parametrización de cada partición temporal en un simplex fijo y continuidad de los caminos. En este acoplamiento $Y_m=P_m$.

Probaremos que para $C_0$ suficientemente grande se tiene
$$
     \Pr(Y_k\ne Y_m)\le C\exp(-c k)
                 \qquad(C_0(1+R)^3\le k<m) .  \tag{2}
$$
La desigualdad de núcleos indica que hay alguna pareja de puntas con valores distintos. Para pasar de (2) a (1) controlaremos las diferencias de leyes entre restricciones consecutivas antes de sumar. Una aproximación por una única restricción con fallo pequeño fijo no sería suficiente al dividir por $t$.

### 2. Una cota de conteo para el borde GUE

Para todo $s>0$ fijo escribamos
$$
   Z_i(s)=m^{1/6}\big(W_i(s)/\sqrt s-2\sqrt m\big),\qquad
                     D_k(s)=-Z_k(s).
$$
Usaremos que $\mathbb E|Z_1(s)|^p\le C_p$ para todo orden fijo y que $\Pr(|Z_1(s)|>u)\le C e^{-c u^{3/2}}$ para $u\ge1$ por [DOV, Teo. 2.5]. Además
$$
             \Pr\{D_k(s)<c_* k^{2/3}\}\le C e^{-c k}           \tag{3}
$$
para cierto $c_*>0$.

Por [31, §2.1] las variables $W_i(s)/\sqrt s$ son los valores propios en la normalización con factor gaussiano $e^{-x^2/2}$. Si $0\le u\le m^{2/3}$, pongamos $x_0=2\sqrt m-u m^{-1/6}\ge\sqrt m$ y sea $N$ la cuenta en $[x_0,\infty)$. Denotemos por $\operatorname{He}_j$ el polinomio mónico de Hermite para la gaussiana estándar y
$$
 h_j(x)=(2\pi)^{-1/4}e^{-x^2/4}\operatorname{He}_j(x)/\sqrt{j!},
             \qquad K(x,y)=\sum_{j=0}^{m-1}h_j(x)h_j(y).
$$
El determinante de $K$ en $m$ puntos es el cuadrado del determinante de las $h_j$ y dividido por $m!$ da la densidad sin orden. En efecto se obtiene la densidad hasta constante por el Vandermonde y el normalizador por ortonormalidad. Integrando una variable en un determinante de orden $r$ se obtiene $m-r+1$ veces el determinante restante. Esto se ve expandiendo en permutaciones, pues el punto fijo da la traza $m$ y las $r-1$ inserciones en ciclos aportan con signo menos por $K^2=K$ como operador. Así
$$
 \mathbb E N=\int_{x_0}^\infty K(x,x)\,dx,\qquad
 \mathbb E\binom Nk\le (\mathbb E N)^k/k!
$$
por la desigualdad de Hadamard en el determinante de orden $k$.

Para $0<r<1$ usamos
$$
  \sum_{j\ge0}r^j h_j(x)^2
   =\frac{1}{\sqrt{2\pi(1-r^2)}}
                \exp\left(-\frac{1-r}{2(1+r)}x^2\right).
$$
En efecto $\operatorname{He}_j(x)=\mathbb E(x+iG)^j$ para $G$ normal estándar por la función generadora $e^{tx-t^2/2}$, que también da la ortogonalidad con norma al cuadrado $j!$. Para obtener la suma se promedia $\exp(r(x+iG)(x+iG'))$ con $G'$ copia independiente y se integra en $(G\pm G')/\sqrt2$. La expansión es integrable en valor absoluto por $r<1$.

Tomando $l=m^{-1/3}/(1+u)$ y $r=e^{-l}$ se acota $K(x,x)$ por $r^{-m}$ veces esa suma. Con $\tanh(l/2)\ge l/2-C l^3$ se tiene
$$
         ml-\tfrac12 x_0^2\tanh(l/2)
                       \le C(lu m^{1/3}+m l^3)\le C' .
$$
Al integrar en $x\ge x_0$ se gana un factor $C/(l x_0)$ y el prefactor es $O(l^{-1/2})$. Por tanto $\mathbb E N\le C(1+u)^{3/2}$. Con $u=c_* k^{2/3}$ y $c_*$ suficientemente chico es $\le k/(2e)$ para $k$ grande. Resulta (3) usando $\Pr(N\ge k)\le\mathbb E\binom Nk$ y aumentando la constante para los $k$ restantes.

### 3. Incrementos en las primeras líneas

Sea $W^*$ el conjunto de líneas ordenadas de los brownianos invertidos desde $z$, en la convención de [DOV, (26)]. Se restan las constantes iniciales en los conductores, lo que no cambia los incrementos. Tiene la misma ley de líneas desde cero y
$$
                     W_i^*(z)=W_i(z),\qquad 1\le i\le m .       \tag{4}
$$
En efecto las sumas de las primeras $i$ líneas son los máximos de $i$ caminos disjuntos de puntas comunes en $0,z$ por [DOV, (19)] y son iguales al invertir por [DOV, Lema 5.2]. Se resta la identidad para $i-1$. No se usa independencia de los dos conjuntos de líneas.

En ambos conjuntos, trabajemos en $a\le s\le z$ en coordenada $r=\log s$. Por [31, §2.1] los procesos $X_i(r)=e^{-r/2}W_i(e^r)$ son los valores propios de una matriz gaussiana estacionaria reversible. En efecto las entradas independientes en las coordenadas reales de la matriz hermitiana tienen correlación $e^{-|r-r'|/2}$. Los procesos satisfacen
$$
 dX_i(r)=dB_i(r)+\left(\sum_{j\ne i}\frac1{X_i-X_j}-X_i/2\right)\,dr
$$
con movimientos estándar independientes entre índices. Esto se obtiene por la misma perturbación de valores propios que en [31, §2.1], o cambiando tiempo en aquella ecuación. La ausencia de colisiones en el compacto justifica la integración de la deriva. Por reversibilidad el camino $X_i(-r)$ satisface la misma ecuación con otros movimientos $\widehat B_i$ independientes entre índices. Para verlos en la misma realización basta definirlos por diferencia entre los incrementos del camino invertido y la integral de su deriva. No se pide independencia entre los sentidos.

Al restar las dos ecuaciones integradas entre los tiempos correspondientes, las derivas se anulan. En particular, para $a\le v\le w\le z$,
$$
 \begin{split}
  Z_i(w)-Z_i(v)=\tfrac12 m^{1/6}\big(&B_i(\log w)-B_i(\log v)\\
                     &-\widehat B_i(-\log v)+\widehat B_i(-\log w)\big).
 \end{split}                                                       \tag{5}
$$
Es una identidad simultánea por continuidad. La misma fórmula vale para ambos conjuntos de líneas con sus movimientos respectivos.

Usaremos dos consecuencias que se cumplen salvo probabilidad $\le C e^{-c k}$ para los dos conjuntos de líneas a la vez.

1. $\sup_{a\le s\le z}|Z_i(s)-Z_i(z)|\le C\sqrt{kR}$ para cada $i\le k$. Se aplica reflexión a cada familia de (5) en un intervalo de longitud $\log(z/a)\le C R m^{-1/3}$ y unión en los índices.
2. Para una partición de $[a,z]$ o de $[1,z]$ asignemos a sus tramos índices monótonos de $\{1,\ldots,k\}$ en cualquiera de los dos sentidos. Simultáneamente para todas esas particiones y asignaciones,
$$
            \left|\sum_{[v,w]}\int_v^w\sqrt s\,d Z_{i(v,w)}(s)\right|
                                    \le C\sqrt{kR}.              \tag{6}
$$
Las integrales se definen por partes con factor determinista suave. Por (5) los incrementos integrados son $m^{1/6}/2$ veces la diferencia de los de dos familias brownianas, en el sentido hacia adelante y hacia atrás respectivamente. En efecto el factor en el primer tiempo logarítmico es $e^{r/2}$ y en el segundo $e^{-r/2}$, de modo que la varianza de cada integral sin el factor $m^{1/6}/2$ es $w-v$. Se conserva la independencia entre índices y en intervalos disjuntos para cada familia. La suma con cada familia se acota en ambos signos por máximos de último paso en $k$ filas de movimientos independientes, permitiendo cambios de signo, reflexión temporal y de los índices. Los extremos omitidos de la lista de filas se completan con tramos de longitud cero. Cada máximo tiene la ley de $\sqrt l\,L_k^B(0,1)$ con $l=z-a$ o $z-1$. Por [DOV, Teo. 2.5] es $\le C\sqrt{lk}$ salvo probabilidad $\le C e^{-c k}$, lo que demuestra (6). En particular no se aplicó una ley de incrementos independientes a una trayectoria ya optimizada.

### 4. Entrada en las primeras líneas

Basta estudiar el par de puntas más tardías $u=z-1$ y $z$, que tiene duración uno. Si ese par tiene una trayectoria óptima que cumple la restricción de $Y_k$, lo mismo vale para cualquier par más temprano en ambas puntas. En efecto en la intersección temporal de dos trayectorias se asigna a la de puntas tempranas el menor índice de línea de ambas y a la tardía el mayor. Se conservan la admisibilidad y la suma de pesos, pues en cada cruce se pueden intercambiar las dos colas y se permiten tramos de longitud cero. Con dos óptimos quedan dos óptimos. En el tiempo común $a$ el primero satisface la restricción deseada. Este argumento es también la monotonía de [DOV, Lema 3.6] para el camino extremo correspondiente.

Si la pareja tardía no satisface la restricción, una trayectoria óptima pasa por la línea $k$ en algún tiempo $s\in[a,z]$, admitiendo pasos instantáneos. Su peso crudo se acota por
$$
 \begin{split}
   &W[(u,m)\to(z,k)]-W_k(z)+W_k(a)+W[(a,k)\to(z,1)]\\
   &\quad= -W^*[(1,1)\to_{\rm f}(z,k)]
                 +W_k(a)+W[(a,k)\to(z,1)].
 \end{split} \tag{7}
$$
Para la cota se prolonga el prefijo desde $s$ hasta $z$ por la línea $k$ y se antepone al sufijo el tramo de esa línea desde $a$ hasta $s$. En la igualdad aplicamos [DOV, Lema 5.3] con $z-u=1$. La flecha con subíndice $\mathrm f$ denota el **ínfimo** entre trayectorias de índice no decreciente por las primeras $k$ líneas en el conjunto invertido.

Multipliquemos (7) por $m^{1/6}$ y separemos en cada línea
$$
         m^{1/6} W_i(t)=2m^{2/3}\sqrt t+\sqrt t\,Z_i(t)
$$
y lo mismo con asterisco. La primera parte da exactamente $2m^{2/3}$ en el lado derecho, por telescopado. Escribamos $D=D_k(z)$. Por (3) y [DOV, Teo. 2.5], salvo probabilidad $\le C e^{-c k}$, se tiene $D\ge c_* k^{2/3}$ y $Z_1(z)\le c_* k^{2/3}/4$. En el evento de §3, usando (4), para ambos conjuntos y para $i\le k$,
$$
            -D-C\sqrt{kR}\le Z_i(t)\le D/4+C\sqrt{kR} .
$$
En el incremento de $\sqrt t\,Z_i(t)$ sobre cada partición pagamos por (6) las integrales respecto de $Z_i$. En las integrales restantes, respecto de $\sqrt t$, la suma en la trayectoria de $a$ a $z$ es a lo sumo $(D/4+C\sqrt{kR})(\sqrt z-\sqrt a)$, y en la de índice creciente de $1$ a $z$ al menos $(-D-C\sqrt{kR})(\sqrt z-1)$. Además $\sqrt a\,Z_k(a)\le-\sqrt a D+C\sqrt{kR}$. Así (7) en las nuevas unidades es a lo sumo
$$
           2m^{2/3}-\big(1-\tfrac54(\sqrt z-\sqrt a)\big)D
                               +C\sqrt{kR} .
$$
El coeficiente dentro del paréntesis es al menos $1/2$. Para $k\ge C_0(1+R)^3$ el error es $\le c_* k^{2/3}/4$ tomando $C_0$ grande. El exceso respecto de $2m^{2/3}$ sería por tanto $\le-c_* k^{2/3}/4$. Pero el exceso del máximo libre de esa pareja tiene ley $P_m(0,0)$, de cola inferior acotada por [DOV, Teo. 2.5]. Pagando además los fallos anteriores resulta (2).

### 5. Traslación de las restricciones y suma

En las coordenadas $v$ de §1 escribamos
$$
    A_i(v)=m^{1/6}\big(W_i(\theta(v))-2\sqrt m-2v m^{1/6}\big)
                        \qquad (-1\le v\le2R+1).
$$
Para $0\le t\le1$ sea $T_{k,t}$ la traslación simultánea de estas primeras $k$ líneas por $t\psi$, con $\psi=1$ en $[0,2R]$, nula en las dos puntas exteriores y afín en los márgenes. Se deja todo lo demás fijo. Puesto que la entrada de cada trayectoria es anterior a $a$ y el tiempo de salida pertenece al intervalo donde $\psi=1$, para $j\le k$ queda
$$
                     Y_j\circ T_{k,t}=Y_j+t .                    \tag{8}
$$
En efecto todo camino admitido en $Y_j$ recorre sólo las primeras $j$ líneas desde $a$ y por eso todos los incrementos adicionales suman exactamente $t$.

Condicionadas en el exterior y en las restantes, las $k$ líneas son puentes de varianza dos condicionados al orden y al piso siguiente, cuando existe, según [28, §1]. La ley de todo el conjunto trasladado tiene respecto de la original densidad
$$
 \begin{split}
    L&=\exp(tG_k-kt^2/2)\,
            \mathbf1\{\text{la traslación inversa conserva el orden}\},\\
    G_k&=\tfrac12\sum_{i=1}^k
          (A_i(0)-A_i(-1)+A_i(2R)-A_i(2R+1)).
 \end{split}
$$
Se aplica el mismo cálculo de [73, (2)] a los $k$ puentes libres antes de condicionar. La imagen conserva el orden y $G_k\circ T_{k,t}=G_k+kt$.

Se tiene
$$
                   \|(G_k)_+\|_{L^2}\le C k(1+R).               \tag{9}
$$
En efecto en cada sumando se cancelan los términos afines, de modo que podemos usar $m^{1/6}W_i(\theta(v))$. En la combinación de las cuatro evaluaciones, reemplazar $Z_i(\theta(v))$ por $Z_i(z)$ cuesta a lo sumo $C\sqrt{1+R}$ en norma segunda por (5) aplicada en el intervalo ampliado, de nuevo cercano a uno. El coeficiente restante de $2m^{2/3}+Z_i(z)$ es
$$
                 1-\sqrt a+\sqrt z-\sqrt{\theta(2R+1)}
$$
antes del factor $1/2$. Es no negativo por concavidad y a lo sumo $C(1+R)m^{-2/3}$ por la derivada segunda. Para acotar por arriba se usa $Z_i(z)\le Z_1(z)$ y el momento de §2. Esto da (9) sin precisar una cota inferior para $Z_k(z)$.

Sea $E$ un evento que verifica $\mathbf1_E\circ T_{k,t}=\mathbf1_E$ casi seguramente. Como $\mathbb E[\mathbf1_E L]=\Pr(E)$, por el cambio de medida de [73, §1] y Cauchy–Schwarz,
$$
 \begin{split}
   \mathbb E[\mathbf1_E|L-1|]
      &=2\mathbb E[\mathbf1_E(1-e^{-tG_k-kt^2/2})_+]\\
      &\le C t k(1+R)\Pr(E)^{1/2}.
 \end{split}                                                       \tag{10}
$$
Tomemos $k_0=\min(m,\lceil C_0(1+R)^3\rceil)$. Para cualquier función de prueba boreliana $\varphi$ de módulo a lo sumo uno, (8) y (10) con el evento total acotan $|\mathbb E[\varphi(Y_{k_0}+t)-\varphi(Y_{k_0})]|$ por $C t k_0(1+R)$. Para $k_0< k\le m$ se usa $E=\{Y_k\ne Y_{k-1}\}$, invariante por (8). Puesto que la diferencia de las dos pruebas sin trasladar se anula fuera de $E$,
$$
 \begin{split}
 &|\mathbb E[\varphi(Y_k+t)-\varphi(Y_{k-1}+t)
                             -\varphi(Y_k)+\varphi(Y_{k-1})]|\\
 &\hspace{18mm}\le 2\mathbb E[\mathbf1_E|L-1|]
                                 \le C t k(1+R)e^{-c' k}.
 \end{split}
$$
Se usó que $Y_{k-1}\le Y_k\le Y_m$ y (2) para $k-1$. Sumando desde $k_0$ se obtiene (1). Para $t>1$ basta la cota dos, y para $t<0$ se invierte la traslación. Para el límite $m=\infty$ se pasa a ensayos continuos acotados por [DOV, Teo. 1.3] y luego a variación como en [73, §1].

**Otra vía para los incrementos.** Con una pérdida arbitraria en el exponente de $1+R$ se puede evitar la ecuación estocástica de §3. La interpolación entre dos matrices de [31, §2.1] por rotación da $\Pr\{|Z_i(s)-Z_i(v)|>u m^{1/6}\sqrt{|s-v|}\}\le 2\exp(-c u^2)$ uniformemente en el índice. En las mallas diádicas de $[a,z]$ se usa $u=C k^\delta\sqrt{j+1}$ en el nivel $j$, con $\delta>0$ fijo. Salvo fallo $\le C_\delta e^{-c_\delta k^{2\delta}}$, por suma geométrica y continuidad el módulo hasta distancia $l\le z-a$ es $\le C k^\delta m^{1/6}\sqrt{l\log(e(z-a)/l)}$ para las primeras $k$ líneas en ambos conjuntos. La suma de módulos en una partición de a lo sumo $k$ tramos cuesta $\le C k^\delta\sqrt{kR\log(e k)}$ por Cauchy–Schwarz y concavidad de $l\log(e(z-a)/l)$. Para las integrales de (6) se usa la misma cota por partes en cada tramo restando el valor inicial de $Z_i$. En §4 este costo es $o(k^{2/3})$ si $k\ge(1+R)^{3+\epsilon}$ y $0<\delta<1/6-1/(2(3+\epsilon))$. El fallo exponencial estirado sigue siendo sumable con el factor $k$ de (10). El argumento de (9) sólo pide la cota de dos puntos. Así se obtiene (1) con exponente $4+\epsilon$ por esta variante.

---

<a id="capitulo-77"></a>

## [77] Número de intervalos de salida cerca del máximo

Para extender [75, (3)] a dos perfiles variables se necesita controlar las posibles salidas a la escala de la franja que se sustituye. Primero se acota la esperanza del número de intervalos necesarios. La selección se hará con el ambiente del prefijo, antes de revelar las franjas finales.

### 1. Datos y resultado

Fijemos $\nu\ge1$, $J\ge2$ entero y usemos la notación de [75, §2], en particular
$$
 \kappa=1/(30J),\quad p_0=10^6J,\quad
 \gamma_J=1/2-(1/4+1/2000)/J,\qquad
 m_b=\lfloor\ell^{1/(20J)}\rfloor .
$$
Aquí y para las dos notas siguientes pedimos
$$
                0<10^6(p_0+100)(\nu+1)\eta<\kappa .             \tag{1}
$$
Tomamos $0.95\ell\le\lambda\le1.05\ell$, $s_j=\sqrt\lambda j^{1/3}$ y $w_j=2\lambda j^{2/3}$. Llamamos ley real a las visitas o al libre de Poisson con sus propias tangentes de [74, §1]. Para la ley real y la browniana usamos como coordenadas los **desplazamientos físicos** de los tiempos desde la recta de pendiente $\lambda$. En las filas entre los niveles $i$ e $i+j$ escribimos
$$
      C_{i,j}(u,v)=D_{j,\lambda}(i\lambda+u,(i+j)\lambda+v).
$$
Se trata de las cantidades centradas de [74, §1] sin dividir. Se usa $-\infty$ para tiempos en orden inadmisible. Con tilde se indica el piso cero en la altura cruda si los tiempos son admisibles y el núcleo es de visitas. La ley se precisará en cada aparición. Para $m_b/3\le j\le\ell^\nu$ en un intervalo de desplazamientos de longitud $L w_j$ con $1\le L\le\ell^{300\eta}$, la distancia de [29, (1)] entre las leyes de $\widetilde C_{i,j}/s_j$ real y $C_{i,j}/s_j$ browniana es
$$
                  \le C\ell^{-\gamma_J}L^{p_0}\le \ell^{-1/3}.
                                                                    \tag{2}
$$
Es [75, (4)] por traslación y escala en los argumentos, pues $300\eta<1/(10000J)$ y $\gamma_J-300p_0\eta>1/3$. Las duraciones son comparables a $\lambda j$ en todo el cuadrado.

En altura $m\le\ell^\nu$ consideramos datos semicontinuos superiores deterministas $f,g_0$ de máximos reales sobre $I_m=[-R w_m,R w_m]$, con $R\ge1$ fijo. Pueden valer $-\infty$. Sus alturas están en unidades físicas, sin dividir por $s_m$. Sea $l$ entero con $m_b/3\le l\le m/2$. En la ley real pongamos
$$
    F_{m-l}(y)=\max_{x\in I_m}
       \{f(x)+\widetilde C_{0,m-l}(x,y)\},\qquad
    A_l(y)=F_{m-l}(y)+g_0(y),\qquad a_l=\max_{y\in I_m} A_l(y).
$$
Las variables son finitas en los máximos por el piso y las duraciones comparables. Los intervalos cerrados $[j w_l,(j+1)w_l]\cap I_m$, $j\in\mathbb Z$, no vacíos, se llaman celdas de nivel $l$. Una celda $I$ es activa si
$$
             \max_I A_l\ge a_l-T s_l,\qquad T=\ell^{10\eta}.
                                                                    \tag{3}
$$
Se cuentan ambos intervalos en una frontera compartida. Si $N_l$ es el número de celdas activas,
$$
                         \mathbb E N_l\le C\ell^{600\nu\eta}.   \tag{4}
$$
La constante puede depender de $\nu,J,\eta,R$. La prueba también vale si el prefijo es browniano. Para cualquier potencia positiva prefijada en (4) se puede tomar $\eta$ suficientemente chico antes de aumentar $\ell$. Los conjuntos de celdas activas son medibles con las primeras $m-l$ filas por [29, §1].

### 2. Una comparación a dos escalas próximas

Trabajemos en unidades propias de una banda de altura $j\in[m_b/3,\ell^\nu]$. Los argumentos de entrada están en $[-\ell^{4\eta},\ell^{4\eta}]$ y los de salida en un intervalo cerrado $I\subset[-2,2]$. Tomemos perfiles de prueba $f_0,g_1$ en esos intervalos como en [29, §1]. Para el núcleo $D$ en esas unidades se considera
$$
             X_D(y)=(f_0\star D)(y)+g_1(y),\qquad M_D=\max_I X_D .
$$
Sea $\ell^{-1/15}\le r\le1$ y cortemos $I$ por una malla regular de paso $r$, admitiendo piezas cerradas truncadas. Con $D$ real con piso o browniano, afirmamos
$$
       \mathbb E\,\#\{I_i:\max_{I_i} X_D\ge M_D-T\sqrt r\}
                                      \le C\ell^{40\eta}.        \tag{5}
$$

**Caso browniano, con margen $2T\sqrt r$.** Usaremos el argumento de [42, §3] con pendientes auxiliares de tamaño $\ell^{5\eta}$. Justificamos primero la uniformidad en la altura finita. Para $D=P_j$ se compara $H=f_0\star D$ en orden de incrementos con los dos movimientos estacionarios $L\preceq H\preceq U$ de [30, (1)–(3)], de varianza dos y derivas $-D_0,D_0$ con $D_0=\ell^{5\eta}$. Para cada $y$ fijo, el pasado de $U$ y el futuro de $L$ son independientes en incrementos. Las igualdades en ley valen antes de imponer el acierto de la comparación.

En efecto la construcción estacionaria de [30, §§2–3] vale en cada $j$ y aquí $D_0=o(j^{1/3})$. En la prueba de orden de [30, §4] se usan $K_0=\ell^{4\eta}$, $\Lambda=\log(2+\ell)$. En los dos extremos de salida el punto de comparación con desplazamiento $\pm D_0/2$ da valor al menos $D_0^2/5$ en la parte determinista, pues $D_0/j^{1/3}=o(1)$. Las dos desviaciones allí son $o(D_0^2)$ con fallo $O_A(\ell^{-A})$ por las colas de [30, §4]. Para el lado a excluir y $1/2\le t\le2$, con $t=1-2(x-y)j^{-1/3}$ la duración relativa, la parte lineal es a lo sumo $2D_0 K_0=o(D_0^2)$. Las cotas simultáneas brownianas y de [DOV, Prop. 2.7] de ese apartado con la nueva $\Lambda$ se absorben en la mitad de la pérdida cuadrática y $o(D_0^2)$, ya que $|x-y|\le C j^{1/3}$ en este rango. Para $t$ fuera de ese intervalo la pérdida de orden $j^{2/3}(1+t)$ absorbe los errores y la parte lineal por $D_0/j^{1/3}=o(1)$ y $j\ge\ell^\kappa$. Esto incluye $t=0$ por la duración nula. Se obtiene así la comparación simultánea con fallo de potencia arbitraria en $\ell$.

Para cada $I_i$ con $\max_{I_i}g_1$ finito sea $z_i$ el menor maximizador de $g_1$ allí. Los demás intervalos se omiten. Salvo fallo de potencia arbitraria la oscilación de $H$ en cada celda es $\le C\ell^{6\eta}\sqrt r$ por comparación, reflexión en ambos movimientos y unión en $O(1/r)$ tramos. Si el intervalo está a distancia de altura $\le2T\sqrt r$ del máximo, se requiere
$$
           H(z_i)+g_1(z_i)\ge H(z_j)+g_1(z_j)-3T\sqrt r
                               \qquad\text{para todo }j .
$$
En los incrementos desde $z_i$ hacia los otros puntos se usan las minoraciones por $U$ hacia el pasado y por $L$ hacia el futuro. Para cada $i$ son dos movimientos independientes con deriva $-D_0$ al alejarse de $z_i$. Se calculan las probabilidades para esta condición necesaria sin imponer el evento del encierro.

Agrupamos los representantes en listas de diámetro a lo sumo $D_0^{-2}$ y separación mutua al menos $\ell^{22\eta}r$. Bastan $C\ell^{32\eta}$ listas por división en intervalos de ese diámetro y clases de residuos de los índices de malla módulo $\lceil\ell^{22\eta}\rceil+3$. En una lista con $k$ puntos, sea $E_i$ el evento de que $z_i$ maximiza $B(z_j)+g_1(z_j)$ en la lista para un movimiento de varianza dos sin deriva. Las probabilidades suman uno por la ausencia de empates. En los incrementos gaussianos ordenados de la lista se agrega la deriva con el signo correspondiente a cada lado de $z_i$ y se aumenta el valor en $z_i$ por $3T\sqrt r$. La condición necesaria implica la de máximo tras ese aumento. La suma de los cuadrados de los cambios en las medias de los incrementos divididos por las varianzas es $\le C$, pues la deriva se paga por $C D_0^2$ por el diámetro y sólo a lo sumo dos incrementos cambian además en $3T\sqrt r$. El costo de éstos es $\le C T^2/\ell^{22\eta}$. Por Hölder con exponente $b>1$ y la densidad gaussiana trasladada se obtiene en la lista una suma de probabilidades a lo sumo
$$
              e^{Cb}\sum_i\Pr(E_i)^{1-1/b}\le e^{Cb} k^{1/b}
$$
más el costo de las excepciones. Con $b=\sqrt{\log\ell}$ esto es $\ell^{o(1)}$ porque $k\le C\ell^{1/15}$. La unión en las listas da (5) con margen doble.

**Ley real.** Para cada celda se sube $g_1$ en $2T\sqrt r$ sobre ese intervalo cerrado, obteniendo $M_D^{(i)}$. Este cambio conserva la semicontinuidad superior, también en los puntos de borde. Si se cumple la condición en (5) se tiene $M_D^{(i)}-M_D\ge T\sqrt r$. Por (2) las medias de ambos máximos cambian en $\le\ell^{-1/3}$ cada una al pasar a la ley browniana, usando el límite de umbrales hacia $-\infty$. Para la referencia el aumento es a lo sumo $2T\sqrt r$ por el indicador de la condición con margen doble. Por tanto la esperanza en (5) se acota por el doble de la ya estimada más
$$
                C\ell^{-1/3}/(T r^{3/2})=o(1).
$$
Esto prueba (5) uniformemente en los datos de ambos lados. A diferencia del cambio por un cociente de distribución, aquí se usó la prueba de medias con el dato aumentado en cada celda.

### 3. Relación entre niveles y filtración

Trabajamos con estimaciones simultáneas de [74] con $\kappa/4$ en lugar de $\kappa$ y la misma $\eta$ de (1). Se cubren las duraciones comparables y los grados de ventana que se usan a continuación. Los fallos cuestan $O_A(\ell^{-A})$ para todo $A>0$. En el acierto se pueden omitir los pisos en todas las ventanas con duración comparable por [74, (2)].

Si $m/2\le n<m$ y $\ell^\kappa\le d\le m-n$, para $x,y\in I_m$ tomemos el máximo
$$
       V(x,y)=\max_u \{ C_{0,n}(x,u)+\widehat C_{n,d}(u,y)\},
$$
donde cada franja es pura y puede ser de un tipo distinto. El segundo sumando se centra en la tangente de su ley. Entonces
$$
        |V(x,y)-C_{0,n}(x,y)|\le C\ell^{4\eta}s_d.              \tag{6}
$$
En efecto con $u=y$ basta [74, (2)] para el signo bajo. Para el alto se usa [74, (5)] con tiempos trasladados por $y$ y con entrada $x-y$. Se tiene $|x-y|\le C_R w_{n+d}$ por $n\ge m/2$. La segunda banda da la pérdida cuadrática de [74, §4]. El aumento total en unidades $s_d$ es a lo sumo, para $v=|u-y|/w_d$,
$$
         C\ell^{2\eta}\sqrt{1+v}+C\ell^\eta-c v^2/(1+v)
                              \le C'\ell^{4\eta}.
$$
El cálculo es simultáneo y también permite maximizar en $x$ sumando $f$ en ambas expresiones.

Tomemos dos niveles $l,h$ con $m_b/3\le l$, $2l\le h\le\min(m/2,\ell^{1/10}l)$. Aplicamos (6) con $n=m-h$ y $d=h-l$ a franjas de la misma ley real. Se obtiene
$$
                 \sup_{y\in I_m}|F_{m-l}(y)-F_{m-h}(y)|
                                 \le C\ell^{4\eta}s_h .         \tag{7}
$$
Por ello cada $y$ que atestigua (3) en el nivel $l$ también atestigua la actividad de toda celda que lo contiene en el nivel $h$. Aquí se usa $T s_l+2C\ell^{4\eta}s_h\le T s_h$ porque $s_l/s_h\le2^{-1/3}$.

Fijemos ahora una celda $I$ del nivel $h$ y veamos en cuántos intervalos de la malla de nivel $l$ que la cortan puede haber un testigo en $I$. Para todos los $y\in I$ representamos $F_{m-l}(y)$ por composición con las $d$ filas nuevas. Podemos restringir el corte $u$ al intervalo $I$ ampliado por $\ell^{2\eta}w_d$ por cada lado. En efecto para cada $x\in I_m$ se aplica [74, (4)] a las últimas $d$ filas de la banda pura. El desvío nominal desde $y$ en la interpolación es
$$
                    |x-y|\,d/(m-l)\le C_R w_d .
$$
La restricción retiene un óptimo, y se puede usar $\widetilde C$ en las dos piezas por viabilidad simultánea en todo el rectángulo. Los tiempos en el prefijo son comparables pues $m-h\ge m/2$, $d\le m/2$ y $\ell^{2\eta}m^{-1/3}=o(1)$.

Formamos siempre esta versión restringida con pisos en las piezas, incluso fuera del acierto. Condicionalmente a las primeras $m-h$ filas, la entrada es $F_{m-h}$ dada en el intervalo ampliado, extendiendo su fórmula en $y$ fuera de $I_m$ cuando sea necesario. Se deja el dominio de $x$ en $I_m$. En unidades $w_d,s_d$ con origen espacial en el centro de $I$, la entrada queda en $[-\ell^{4\eta},\ell^{4\eta}]$, la salida en $[-2,2]$ porque $w_h/w_d\le2^{2/3}$. Se añade $g_0/s_d$ en la salida, omitiendo $I$ si el máximo de $g_0$ allí es $-\infty$. Si un punto de la celda chica cumple (3), en el acierto también lo hace respecto del máximo restringido a $I$ y con margen $T s_l/s_d$ en unidades propias. El paso de las celdas chicas es $r=w_l/w_d\in[\ell^{-1/15},1]$, con $s_l/s_d=\sqrt r$. Se aplica (5) a la ley condicional de las filas nuevas sin imponer el acierto, y se multiplica por el indicador de actividad de $I$ en el nivel $h$, ya conocido en las primeras $m-h$ filas.

Sumando en $I$ y pagando el fallo global mediante el número determinista de celdas se obtiene, para cualquier $A>0$,
$$
                 \mathbb E N_l\le C\ell^{40\eta}\mathbb E N_h
                                           +O_A(\ell^{-A}).
$$
Basta contar una vez cada celda chica activa y el procedimiento puede sobrecontar en las fronteras. Si $l>m/4$, $N_l\le C_R$. En otro caso elegimos $h=\min(\lfloor m/2\rfloor,\lfloor\ell^{1/10}l\rfloor)$ y repetimos con $h$ en lugar de $l$. Para $\ell$ grande hay a lo sumo $\lceil11\nu\rceil+1$ pasos, pues en cada paso salvo el último se multiplica al menos por $\ell^{1/11}$. Esto da (4). En todo el argumento se condiciona en filas anteriores sólo para estimar una cantidad local que ya se definió sin imponer el evento de localización.

---

<a id="capitulo-78"></a>

## [78] Separación de los grupos de salidas

En [77] se acotó el número medio de celdas activas. Para calcular probabilidades de máximos usaremos copias independientes en grupos separados. Mostramos que cada grupo cabe en una ventana pequeña, con probabilidad de fallo de potencia arbitraria.

### 1. Datos y enunciado

Sean los de [77, §1], incluyendo la condición [77, (1)]. En el nivel $l$ llamamos consecutivos a dos índices de celdas activas si son consecutivos en la lista creciente de índices activos. Los unimos si su diferencia es a lo sumo
$$
                          L=\lceil\ell^{12\eta}\rceil .
$$
Los grupos son las componentes de esta relación de vecindad. Denotemos por $J_G$ la envolvente convexa de las celdas de un grupo $G$. Así $J_G$ es un intervalo cerrado y
$$
                   \operatorname{dist}(J_G,J_{G'})\ge L w_l
                           \qquad(G\ne G').
$$
Para cualquier $A>0$,
$$
      \Pr\{\text{algún }G\text{ cumple }|J_G|>\ell^{128\eta}w_l\}
                                           \le C_A\ell^{-A}.     \tag{1}
$$
Las constantes se toman uniformes en las alturas permitidas, datos de prueba y pendientes de [77]. El resultado aplica al prefijo real o al browniano.

### 2. Copias en franjas disjuntas de tiempo por fila

Detallamos un acoplamiento que también se usará con los grupos ya elegidos. Trabajamos en coordenadas de desplazamientos como en [77, §1]. Para $m_b/3\le j\le\ell^\nu$ y un intervalo cerrado $I$ de longitud $\le\ell^{300\eta} w_j$, en la banda de altura $j$ queremos realizar el núcleo en todo $I^2$. Sólo se usarán centros de $I$ en ventanas físicas de grado polinómico fijo. Salvo fallo de potencia arbitraria, todos los tramos horizontales de los óptimos están, en cada fila $i+h$, $1\le h\le j$, en la región
$$
         (i+h)\lambda+I+[-\ell^{2\eta}w_j,\ell^{2\eta}w_j] .     \tag{2}
$$
El nivel inicial es $i$. El evento se toma simultáneo en los intervalos y las bandas de cada tipo de [74]. Para visitas crudas hay viabilidad en el mismo evento.

En efecto, la pendiente efectiva es $\lambda+O(\lambda\ell^{300\eta}j^{-1/3})\asymp\ell$. Tomamos [74, (4)] con parámetro de altura mínima $\kappa/4$ y exponente $\eta$. Toda salida de una fila a distancia $\ge \ell^{\kappa/4}$ del nivel inicial está a distancia $\le C\ell^{\eta/2}w_j$ de la interpolación entre las puntas por la estimación para la parte inicial. La misma cota vale para las demás salidas por la versión para la parte final de la trayectoria, ya que $j\ge\ell^\kappa$. Cada desplazamiento interpolado está en $I$. En la fila entera sólo se agrega el costo de la diferencia nominal entre dos niveles contiguos, $\lambda=o(w_j)$. Esto da (2) para todo el intervalo entre los dos cortes de cada fila, incluso en las filas vacías del libre.

Si tenemos una familia de tales $I$ cuyas ampliaciones de (2) son disjuntas, damos a cada uno una copia completa del ambiente de esa banda, común con el original en su propia región (2) y completada por procesos independientes afuera. En la ley browniana se copian incrementos, extendiendo con incrementos de nuevos movimientos independientes y fijando el origen aditivamente. Por independencia de intervalos disjuntos de cada proceso y de las filas se obtienen copias independientes entre intervalos. Si los intervalos se escogen según datos independientes de la banda, la afirmación de independencia es condicional a esos datos. En el uso posterior los grupos de celdas tienen un conjunto finito de posibles intervalos y las regiones son deterministas una vez fijos los datos.

Con fallo de potencia arbitraria el núcleo original y cada copia correspondiente coinciden en todos los pares de su $I$. En efecto se aplica la localización tanto en el original como en las copias. Los óptimos restringidos a las regiones comunes se pueden transportar en los dos sentidos con el mismo peso, sin precisar unicidad. Para un número polinómico de copias basta unión con una potencia de fallo mayor, también tras condicionar en los datos independientes que fijaron los intervalos. Primero se usa la localización para comparar con las copias. En las pruebas que aplican la independencia se usan después las leyes completas de las copias sin imponerla como condición de muestreo.

### 3. Probabilidad de varios intervalos a la misma altura

Si $2R w_m\le\ell^{128\eta}w_l$, el evento en (1) es imposible. En otro caso $m/l\ge c_R\ell^{192\eta}$. Tomemos
$$
        b=\lceil l\ell^{90\eta}\rceil,\qquad n=m-l-b .
$$
Por tanto $n\ge m/2$ para $\ell$ suficientemente grande y $w_b\asymp\ell^{60\eta} w_l$. Se utilizarán las últimas $b$ filas del prefijo que determina la actividad en el nivel $l$.

Fijemos un entero $q\ge2$ independiente de $\ell$. Consideremos $q$ intervalos cerrados deterministas $U_i$ en $I_m$ de longitudes $\le\ell^{13\eta}w_l$ separados dos a dos al menos por $\ell^{70\eta} w_l/2$. Afirmamos que
$$
 \Pr\{\max_{U_i} A_l\ge a_l-Ts_l\text{ para todo }i\}
           \le \ell^{-12\eta(q-1)}+O_P(\ell^{-P})
                       \qquad(P>0\text{ arbitrario}).             \tag{3}
$$
Si en un intervalo $g_0$ es idénticamente $-\infty$ la afirmación es inmediata.

Para la prueba, en todas las salidas de $U_i$ se representa el valor del prefijo mediante composición en el corte tras las primeras $n$ filas. Se restringe el corte a
$$
                     I_i=U_i+[-\ell^{2\eta}w_b,\ell^{2\eta}w_b] .
$$
En efecto por [74, (4)] en la banda pura de $m-l$ filas la desviación en el corte de su interpolación es $\le C\ell^{\eta/2}w_b$, y la corrección lineal desde la salida es $\le 2R w_m b/(m-l)\le C_R w_b$. Esto vale para cada entrada del dominio de $f$. Se admite el piso cero en las dos piezas en caso de visitas por viabilidad simultánea de [74, (2)]. Las duraciones de la primera pieza son comparables con $n\lambda$, dado que $n\ge m/2$, y las de la segunda con $b\lambda$ por el diámetro de $I_i$.

Los $I_i$ tienen longitud $\le\ell^{3\eta}w_b$ y sus ampliaciones de (2) en altura $b$ son disjuntas. Por §2 se reemplazan los últimos núcleos por los de copias independientes. Así con fallo $O_P(\ell^{-P})$ cada máximo en (3) coincide con
$$
       Z_i=\max_{u\in I_i,\,y\in U_i}
      \{ F_n(u)+\widetilde C^{(i)}_{n,b}(u,y)+g_0(y)\}.
$$
Se define $F_n$ por la misma fórmula de [77, §1], para todo $u\in I_i$ y manteniendo $x\in I_m$. Los $Z_i$ son independientes dadas las primeras $n$ filas y son máximos contra dos perfiles semicontinuos superiores fijos tras ese condicionamiento.

Para un intervalo de alturas de longitud $2Ts_l$ la probabilidad condicional de que $Z_i$ esté en él es a lo sumo $\ell^{-12\eta}$. En efecto en unidades $s_b$ esa longitud es $\le 2\ell^{-20\eta}$. La referencia maximizada con las mismas pruebas tiene densidad $\le C\ell^{6\eta}$ por [63, (1)] en una ventana de longitud $\le\ell^{3\eta}$ en unidades $w_b$, válida pues $\ell^{3\eta} b^{-1/3}=o(1)$. Para el real se usa [77, (2)] y [29, (4)] en ambos sentidos con ancho $\ell^{-1/6}$. La diferencia uniforme en funciones de distribución es $\le C(1+\ell^{6\eta})\ell^{-1/6}$. Sumando los errores en ambos extremos del intervalo, por límites laterales si hace falta, se obtiene
$$
              C\ell^{-14\eta}+C(1+\ell^{6\eta})\ell^{-1/6}
                                      \le\ell^{-12\eta}
$$
para $\ell$ grande. Si se cumple el evento de (3) y las sustituciones acertaron, cada $Z_i$ pertenece a $[Z_1-Ts_l,Z_1+Ts_l]$. Fijando además $Z_1$ y usando las cotas de las leyes independientes restantes obtenemos (3). En particular se evitó condicionar en el valor global $a_l$.

### 4. Del conteo a la separación

Si se produce el evento de (1) y $j$ es el primer índice del grupo, el último índice es mayor que $j+\ell^{128\eta}-1$. Para cada $r=0,\ldots,q-1$ tomemos los $3L$ índices seguidos a partir de
$$
                      j+r\lceil\ell^{70\eta}\rceil .
$$
Para $q$ fijo y $\ell$ suficientemente grande estos bloques están entre el primer y el último índice. Como los saltos entre activos en el grupo son a lo sumo $L$, en cada uno hay un índice activo. Las uniones respectivas de celdas son intervalos cerrados que satisfacen las longitudes y separaciones exigidas en §3. Para cada $j$ posible son deterministas. Aplicamos (3) a cada lista y unimos en los $O_R(1+\ell^{2\nu/3})$ posibles $j$. Elegimos $12\eta(q-1)>A+2\nu/3+1$ y $P>A+2\nu/3+1$ antes de aumentar $\ell$. Esto da (1). Es una cota para una lista escogida por el ambiente, deducida de comparaciones en listas deterministas.

---

<a id="capitulo-79"></a>

## [79] Tasa de distribución para dos perfiles variables

Aplicamos la traslación de la hoja y la separación de salidas a la serie de sustituciones de [75]. Se conserva la potencia de la estimación con salida fija incluso para dos perfiles semicontinuos superiores arbitrarios.

### 1. Resultado

En todo el dominio de [66, §2], para $0<\gamma<1/2$ y $\nu\ge1$ fijos se tiene
$$
      \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                                 \le C_{\nu,\gamma,R,B}\ell^{-\gamma}.
                                                                    \tag{1}
$$
Las dos puntas pueden variar. La cota es uniforme en los dos perfiles de prueba de [66, §2]. Para el núcleo de OSBD se conservan las selecciones, convenciones, duraciones y centros de ese capítulo, incluidas las perturbaciones y el uso de la altura cruda. Como en [75, §1] se incluyen las visitas y el libre de Poisson con sus propias tangentes, sin perturbaciones. Para la estimación de leyes los dos perfiles de prueba se fijan de antemano o condicionando en datos que conservan la ley de cada ambiente. Los perfiles de reinicio de OSBD entre semilla y plano admiten selección medible con los relojes.

Por ejemplo, para toda lista finita de salidas $y_i$ y umbrales $z_i$ y una entrada común $f_1$, la diferencia de probabilidades de
$$
               \sup_x(f_1(x)+Q(x,y_i))\le z_i
                                       \quad\text{para todo }i
$$
y de las mismas condiciones para $P$ es $O_{\nu,\gamma,R,B}(\ell^{-\gamma})$, sin costo por la longitud de la lista, por [66, §2]. El resultado también cubre infinitas salidas con un perfil de umbrales cuyo negativo es semicontinuo superior con máximo real. No se comparan en (1) rectángulos de distribución para datos iniciales distintos en cada salida.

### 2. Serie de sustituciones y selección de celdas

Tomemos $J$ de [75, §2] con $\gamma_J>\gamma$ y elijamos $\eta$ como en [77, (1)], exigiendo además
$$
        10^4(p_0+\nu+1)\eta<\gamma_J-\gamma .                   \tag{2}
$$
Escribimos $m$ para la altura de observación y trabajamos con $I_m$, los perfiles $f(x)=s_m f_1(x/w_m), g_0(y)=s_m f_2(y/w_m)$ y los núcleos en desplazamientos físicos de [77, §1]. Comenzamos con las visitas o el libre de Poisson como ley real. Para $m\le m_b$ se aplican [75, (5)] al cuadrado fijo y [63, (1)], o la proyección de [66, §3] para el dominio de un solo par a alturas chicas, como en [75, §3]. La restricción de una punta fija no se usa en ese paso.
Para $m>m_b$ consideramos $M(l)$ como en [75, §3] admitiendo la segunda punta variable. Explícitamente,
$$
   M(l)=\frac1{s_m}\max_{x,y\in I_m,\,u}
     \{f(x)+ C_{0,m-l}(x,u)+ P^{\rm c}_{m-l,l}(u,y)+g_0(y)\}.
$$
El primer núcleo es real crudo centrado, el segundo browniano centrado en las mismas coordenadas físicas. Se exigen tiempos no decrecientes y una pieza de altura cero identifica sus dos extremos, con valor cero. Se usan realizaciones independientes de las filas de ambos tipos. Se permiten las inviabilidades. El máximo se realiza en los dominios compactos de puntas y cortes dentro de una ventana de tamaño polinómico. Para ver la medibilidad se separa por los números de marcas y su orden temporal conjunto fuera del nulo de coincidencias. En cada caso hay una lista finita de cadenas posibles con condiciones cerradas de pertenencia a los intervalos. El último paso browniano es continuo en las puntas y conductores por parametrización en un simplex fijo. Por extracción de maximizadores se tiene semicontinuidad superior dentro de cada caso, incluyendo el valor $-\infty$.

Partimos de $l=m$, pasamos de $l>m_b$ a $d=\lfloor l/2\rfloor$ y al llegar a $l\le m_b$ pasamos a cero. Escribamos $n=m-l$. En cada sustitución con $l>m_b$ se toma $q=l-d$ y se escribe todo en tres bandas de alturas $n,q,d$. Se conserva el prefijo real de altura $n$, se cambia la banda de altura $q$ de browniana a real y se deja la última browniana. Si $n>0$ tenemos $n\ge l$, en particular $n\ge m/2$. En el paso final a cero se cambia toda la banda de altura $l$. Siempre $l\ge m_b/3$ y en las comparaciones de tres bandas $d,q\ge m_b/3$.

Fijemos primero una comparación con $n>0$. Revelamos el prefijo de $n$ filas y formamos las celdas activas de [77, (3)]. Salvo fallo de potencia arbitraria, **en los dos términos de la comparación** el máximo se obtiene con salida $y$ en la unión de las celdas activas. Para $M(l)$, por [77, (6)] y la viabilidad simultánea, antes de la división por $s_m$ el valor optimizado con $y$ fijo y sin sumar $g_0$ difiere de $F_n(y)$ en $\le C\ell^{4\eta}s_l$. Para $M(d)$ se aplica primero esa misma cota con prefijo $n+q$ y altura $d$, y luego con prefijo $n$ y altura $q$ en la ley real pura. Para $M(0)$ en el paso final se usa directamente la ley real pura. Así cada valor finito con $y$ fijo, después de sumar $g_0$, difiere de $A_l(y)$ en $\le C'\ell^{4\eta}s_l$. Esto da la afirmación porque $2C'\ell^{4\eta}<T$. Las estimaciones son simultáneas para las puntas de entrada y salida en el compacto y cubren los prefijos elegidos en la construcción.

Para $n=0$ omitimos esta selección y usamos todo $I_m$ como único grupo de salidas. No hay datos de prefijo.

### 3. Grupos y copias

Formamos los grupos $G$ de [78, §1]. Podemos retirar el evento en que alguno de sus intervalos $J_G$ supera $\ell^{128\eta}w_l$ por [78, (1)]. Este evento depende sólo del prefijo. Para el grupo único en $n=0$ el control es determinista para $\ell$ grande. En cada grupo se permite la salida $y$ en todo $J_G$ y se restringen los desplazamientos de los cortes interiores tras $n$ y $n+q$ filas al intervalo
$$
                       I_G=J_G+[-\ell^{9\eta}w_l,\ell^{9\eta}w_l] .
$$
En el cambio final sólo existe el corte tras $n$ filas. Si $n=0$, la primera entrada está en $I_m$.

Salvo fallo de potencia arbitraria, maximizar sobre los grupos con estos dominios da el máximo original. Por §2 basta retener una trayectoria óptima con salida en algún $J_G$. En el caso de tres bandas, para cada $x,y$ originales se puede trasladar el origen por $y$ y aplicar [74, (8)] simultánea, pues $|x-y|\le 2R w_m$. Los dos cortes están a desplazamientos de $y$ de módulo $\le\ell^{8\eta}w_q$. Para el cambio final se usa [74, (7)] con $d=l$ en ambos productos. El conjunto ampliado de salidas $J_G$ sigue dentro del dominio original. La restricción no agrega trayectorias y retiene las requeridas. Se usa ahora el piso cero en las piezas reales. En efecto en el prefijo si está presente se tiene $n\ge m/2$ y $I_G\subset I_m+[-\ell^{9\eta}w_l,\ell^{9\eta}w_l]$, luego las duraciones son comparables con $n\lambda$. En las restantes bandas de altura $j=q,d$ o $l$ según el paso, se tiene $j\ge l/3$ y
$$
                      |I_G|/w_j\le \ell^{130\eta}=:U .
$$
Por tanto las duraciones también son comparables con las propias, y sirve [74, (2)] para pagar la inviabilidad en todas las piezas simultáneamente.

En las bandas posteriores al prefijo aplicamos [78, §2] sobre los intervalos $I_G$ para reemplazar los núcleos por copias independientes de grupo a grupo. Las ampliaciones de [78, (2)] son disjuntas pues $\operatorname{dist}(J_G,J_{G'})\ge \ell^{12\eta}w_l$ y $w_j\le w_l$. Tras fijar el prefijo las listas son deterministas e independientes de estas bandas. Hay a lo sumo un número polinómico de grupos, así que el costo es de potencia arbitraria. Cada una de las leyes de la comparación se aproxima por separado. En los cálculos siguientes usamos las nuevas leyes sin condicionar en los sucesos de que las restricciones o las copias hayan dado el resultado correcto.

### 4. Comparación condicional

Fijemos el prefijo en que se cumple la cota de diámetros y un grupo $G$. En las tres bandas pasamos a las unidades $s_q,w_q$ con origen espacial en el centro de $I_G$. La entrada para la pieza que se sustituye es la dada por $F_n$ en $I_G$ en las nuevas unidades, o por $f$ extendido por $-\infty$ desde $I_m$ cuando $n=0$. Para $n>0$ se toma $F_n(u)=\max_{x\in I_m}\{ f(x)+\widetilde C_{0,n}(x,u)\}$ en todo $I_G$, incluso para $u$ fuera de $I_m$. La última pieza produce en $I_G$ el perfil obtenido de maximizar en $J_G$ sumando $g_0$, también pasado a las unidades nuevas. Es continuo y finito pues cada grupo contiene al menos una salida con $g_0$ finito. En unidades $s_d,w_d$ el núcleo que lo produce tiene ley $P_d$, en un cuadrado de lado $\le U$. Puesto que $32(U+1)\le d^{1/3}$, su ley al sumar una constante $t$ varía en $\le C U^4 |t|$ por [76, (1)]. Por imagen y cambio de unidades, la ley del perfil final en unidades $s_q$ varía al trasladarlo por $t$ en
$$
                          \le C U^4 (s_q/s_d)|t|\le C' U^4 |t| .
$$
El perfil es independiente de la pieza que se cambia. La ley de ésta cambia en distancia de [29, (1)] en a lo sumo $C\ell^{-\gamma_J} U^{p_0}$ por [77, (2)], usando su primera desigualdad. Por [73, (3)] la diferencia condicional de funciones de distribución del máximo de este grupo es a lo sumo
$$
                            C\ell^{-\gamma_J} U^{p_0+4}.        \tag{3}
$$
El cambio de unidades del umbral es común a ambos términos y no influye en la cota uniforme.

En la última comparación se acoplan los dos núcleos de la banda de altura $l$ en unidades $s_l,w_l$ por [75, (5)] independientemente del prefijo. En el cuadrado del grupo el costo uniforme es $\le C_A\ell^{-\gamma_J} U$ salvo fallo de potencia arbitraria. Por [63, (1)] el máximo de la referencia contra los perfiles en el grupo tiene densidad $\le C U^2$, ya que $U l^{-1/3}=o(1)$. El costo de distribución se acota de nuevo por (3) con una constante mayor y un fallo $O_A(\ell^{-A})$.

### 5. Suma

En las copias, tras fijar el prefijo, la función de distribución del máximo global restringido es el producto de las funciones de distribución de los grupos. La diferencia entre dos productos de números en $[0,1]$ es en módulo a lo sumo la suma de los módulos de las diferencias. Para cada comparación se puede por tanto pagar (3) por el número de grupos del mismo prefijo. Al retirar el condicionamiento usamos [77, (4)] y reincorporamos las excepciones de §§2–4. El costo total para visitas o libre de Poisson es
$$
 C\log(2+\ell)\,\ell^{-\gamma_J+130(p_0+4)\eta+600\nu\eta}
                         + O_A(\ell^{-A})=O(\ell^{-\gamma})
$$
por (2). Se mantuvo la independencia condicional dentro de cada comparación. No se requiere realizar todas las sustituciones en un mismo acoplamiento.

Esto demuestra (1) para las leyes reales puras con o sin piso cero. Para el paso a OSBD se aplica [61, (1)] en toda la ventana y se usa la cota de densidad de [63, (1)] contra los **dos** perfiles originales, con la misma traslación de umbrales de [75, §4]. El costo en (1) es $O_A(\log(2+\ell)/s_m)+O_A(\ell^{-A})=O(\ell^{-\gamma})$. Se pueden usar los centros de medias del plano para OSBD o visitas como en [75, §5]. La transferencia es simultánea para los perfiles de reinicio. La uniformidad en los datos de prueba en (1) es una cota sobre las leyes comparadas para cada par de datos.

---

<a id="capitulo-80"></a>

## [80] Representación de la hoja por las líneas en dos semiejes

La inversión de [DOV, Lema 5.3] se puede aplicar justo antes de la primera salida. La función de los datos invertidos que interviene en los pesos es también una función del pasado de las líneas ordenadas originales. Condicionando en las alturas al corte se obtiene una fórmula en ley para toda la hoja en un cuadrado en términos de un solo conjunto de líneas cerca del tiempo central.

**Antecedente.** La fórmula es la de [D. Dauvergne y F. Syed, *Down-the-middle isometries for the Airy and KPZ sheets*, Teo. 1.1, (1.2)](https://arxiv.org/pdf/2609.26902v1#page=4). En efecto $-I_j(A;x)$ en (1) abajo es el máximo de $(0,j)$ a $(x,1)$ en las curvas $A_i(-\,\cdot)$. Véanse también [DS, (4.6)–(4.8) y Lema 4.10] para la versión finita, [DS, Lema 4.9] para tensión y el final de [DS, prueba del Teo. 1.6, p. 45] para la cola exponencial en el límite. Incluimos una derivación por [DOV, Lema 5.3] y el argumento de [76], para disponer del error explícito de la truncación en las leyes **finitas** en (4) y (7).

### 1. La fórmula

Sea $R\ge1$. Para un conjunto de curvas reales continuas $A_i$ en $[-2R,2R]$ y $0\le x,y\le2R$, definamos
$$
 \begin{split}
  I_j(A;x)&=\min_{-x=t_0\le\cdots\le t_j=0}
            \sum_{i=1}^j (A_i(t_i)-A_i(t_{i-1})),\\
  L_j(A;y)&=\max_{0=t_0\le\cdots\le t_j=y}
            \sum_{i=1}^j (A_{j+1-i}(t_i)-A_{j+1-i}(t_{i-1})),\\
  \Gamma_k(A)(x,y)&=\max_{1\le j\le k}
                 \{ A_j(0)-I_j(A;x)+L_j(A;y)\}.
 \end{split}                                                       \tag{1}
$$
Los índices crecen en el mínimo y decrecen en el máximo. El mapa toma valores en $C([0,2R]^2)$ por parametrización en símplices compactos. Es Lipschitz de constante $\le 4k+1$ para la norma uniforme sobre las primeras $k$ curvas.

Sea $\mathcal A$ el conjunto de líneas de Airy **con** la parábola, en la normalización de [DOV, Teo. 2.1]. La ley de la hoja de Airy $\mathcal S$ de [28, §1] en el cuadrante $x,y\ge0$ es la de
$$
                      \sup_{k\ge1}\Gamma_k(\mathcal A)(x,y).
                                                                    \tag{2}
$$
En cada cuadrado $[0,2R]^2$ la expresión se estabiliza simultáneamente para todas las puntas a partir de un índice finito aleatorio. Si $k\ge C_0(1+R)^3$,
$$
  \Pr\{\Gamma_k(\mathcal A)\ne\sup_{j\ge1}\Gamma_j(\mathcal A)
                        \text{ en el cuadrado}\}\le C e^{-ck}.    \tag{3}
$$
Aquí y más abajo se trata de la ley conjunta en el cuadrado, sin exigir una identificación con un acoplamiento preexistente de la hoja y las líneas. Por traslación diagonal basta el cuadrante para tratar en ley cualquier compacto. El centro del corte no se traslada dentro de una misma realización de (1).

### 2. Versión finita

Con $32(R+1)\le m^{1/3}$ y $W$ las líneas ordenadas desde cero de [28, §1], sea
$$
 A_i^{(m)}(v)=m^{1/6}\big(W_i(1+2v m^{-1/3})-2\sqrt m-2v m^{1/6}\big).
$$
Para $1\le k<m$ formamos $\mathcal Y_k$ como $Y_k$ de [76, §1], salvo que el corte está en tiempo físico **uno** en vez de $1-2m^{-1/3}$. En particular se exige haber llegado a las primeras $k$ líneas a más tardar al pasar por ese tiempo. Para $m$ tomamos $\mathcal Y_m=P_m$ en la realización ordenada. Aumentar el tiempo de corte amplía el conjunto de caminos permitidos. Por [76, (2)],
$$
       \Pr\{\mathcal Y_k\ne P_m\}\le C e^{-ck}
                        \qquad(C_0(1+R)^3\le k<m).              \tag{4}
$$
Afirmamos la igualdad conjunta
$$
         (\mathcal Y_k)_{1\le k<m}
                     \ \stackrel{\rm ley}{=}\
           (\Gamma_k(A^{(m)}))_{1\le k<m}.                       \tag{5}
$$
No necesitaremos la identidad de primer paso de [DOV] con $k=m$.

**Condicionamiento en el corte.** Para $u=2x m^{-1/3}$ sea
$$
           F_j(x)=W[(u,m)\to(1,j)] .
$$
La familia $F=(F_j)_{j<m}$ es medible respecto de la restricción de $W$ hasta tiempo uno. En particular es condicionalmente independiente de la trayectoria futura de $W$ dado el vector $W(1)$, por la ley de Dyson de [28, §1]. En la construcción de $W$ desde los movimientos libres originales, sea $W^*$ el conjunto de líneas invertidas desde tiempo uno, con la normalización de [76, §3]. Por [DOV, Lema 5.3], para todos los $x$ y $j<m$,
$$
             F_j(x)=W_j(1)-W^*[(1-u,1)\to_{\rm f}(1,j)] .        \tag{6}
$$
Las dos familias de líneas satisfacen $W^*(1)=W(1)$ por la conservación de las sumas de los máximos disjuntos de [76, (4)] y tienen la misma ley en $[0,1]$. Por tanto el par $(F,W(1))$ tiene la misma ley que $(F',W(1))$, donde
$$
             F'_j(x)=W_j(1)-W[(1-u,1)\to_{\rm f}(1,j)] .
$$
Como $F'$ también se lee en el pasado de $W$, los triples que se obtienen agregando la restricción futura de $W$ a esos dos pares tienen la misma ley. Se usa esta independencia condicional para las funciones $F,F'$ del pasado ordenado. No se presupone que los movimientos originales hasta tiempo uno sean condicionalmente independientes del futuro de $W$ dado $W(1)$.

**Cálculo de las unidades.** Para calcular $\mathcal Y_k$ se maximiza en $j\le k$ la suma de $F_j(x)$ y el último paso de $(1,j)$ a $(1+2y m^{-1/3},1)$ por las primeras $j$ líneas. Podemos sustituir simultáneamente las $F_j$ por las $F'_j$ en ley. Al multiplicar por $m^{1/6}$, $W_j(1)$ aporta $2m^{2/3}+A^{(m)}_j(0)$. La parte afín del mínimo que se resta aporta $-2x m^{1/3}$ y la del máximo que se suma $2y m^{1/3}$. Juntas son exactamente las correcciones de [28, (1)] tras el término constante. El resto es (1) de esta nota. Esto prueba (5).

### 3. Estabilización y consecuencia en variación

Para $k<j$ fijos y $k\ge C_0(1+R)^3$ se aplica [DOV, Teo. 2.1] en las primeras $j$ líneas al hacer $m\to\infty$. El evento de diferencia entre las dos imágenes por $\Gamma_k,\Gamma_j$ es abierto por continuidad. Por (4)–(5), monotonía de los máximos restringidos y la desigualdad para abiertos,
$$
                  \Pr\{\Gamma_k(\mathcal A)\ne\Gamma_j(\mathcal A)\}
                                                \le C e^{-ck}.
$$
Al aumentar $j$ los eventos son crecientes, lo que da (3). Haciendo $k\to\infty$ se obtiene estabilización casi segura en cada cuadrado, simultáneamente en los de radio entero por intersección numerable. La función límite es continua. Para todo ensayo continuo de módulo $\le1$, las esperanzas en $P_m$ y $\Gamma_k(A^{(m)})$ difieren en $\le2 C e^{-ck}$ por (4)–(5). Pasando al límite en $m$ por [DOV, Teos. 1.3 y 2.1] y después en $k$ resulta (2).

Más generalmente para alturas $M\ge m$ y $C_0(1+R)^3\le k<m$, denotemos por $\mathcal P_j$ la ley de $P_j$ en $[0,2R]^2$ y por $\mathcal B_{j,k}$ la ley de las primeras $k$ líneas $A^{(j)}$ en $[-2R,2R]$. Se admite $M=\infty$ con los límites mencionados. Entonces
$$
  \|\mathcal P_m-\mathcal P_M\|_{\rm var}
     \le C' e^{-ck}+\|\mathcal B_{m,k}-\mathcal B_{M,k}\|_{\rm var}.
                                                                    \tag{7}
$$
Basta aplicar (1) a las dos leyes de líneas y usar (3)–(5) para los términos retirados. Las constantes son independientes de $m,M,R,k$. Para variación se requiere una aproximación en esa norma de la ley de las líneas interiores. Una aproximación uniforme con alta probabilidad da directamente una estimación para la norma de la diferencia de las imágenes en un acoplamiento, por la constante de Lipschitz de (1), pero el paso a variación de (7) requiere un argumento adicional.

---

<a id="capitulo-81"></a>

## [81] Conteo y brechas pequeñas en el borde GUE

Se preparan cotas uniformes para comparar puentes condicionados de dos tamaños. Necesitaremos que dentro de una banda de anchura creciente alrededor del borde haya suficientes valores propios y que la probabilidad de una brecha chica entre cualesquiera dos valores de la banda tenga orden cúbico en la tolerancia.

### 1. Enunciado

Sea $Z_i=m^{1/6}(W_i(1)-2\sqrt m)$ como en [76, §2], ordenados en forma decreciente. Para ciertas constantes absolutas $C,c>0$ y $C\le U\le m^{2/3}$, $0<\delta\le1$,
$$
 \begin{split}
     \Pr\{\exists i<j:\ Z_i,Z_j\in[-U,U],\
                      Z_i-Z_j\le\delta\}
                           &\le C U^3\delta^3 ,\\
     \Pr\{Z_1>U\}+\Pr\{Z_{\lfloor cU^{3/2}\rfloor}<-U\}
                           &\le C e^{-c U^{3/2}} .
 \end{split}                                                       \tag{1}
$$
Se elige el umbral de $U$ de manera que el índice sea positivo. Se puede por tanto usar la primera cota, más el fallo de la segunda, para todas las brechas de los primeros $\lfloor cU^{3/2}\rfloor$ valores. Las constantes no dependen del tamaño.

### 2. Diagonal y derivada del núcleo

Sean $h_i,K$ las funciones de Hermite y la proyección de [76, §2]. Para $l>0$, $r=e^{-l}$, la misma integración gaussiana de aquella prueba con dos argumentos da
$$
 G_l(x,y)=\sum_{i\ge0}r^i h_i(x)h_i(y)
 =\frac{\exp\left(-\dfrac{(1+r^2)(x^2+y^2)-4rxy}{4(1-r^2)}\right)}
                  {\sqrt{2\pi(1-r^2)}} .
$$
Las derivadas término a término en compactos para $r<1$ se justifican por la misma representación con dos gaussianas, dominando por una función polinómica multiplicada por $\exp(r|x+iG|\,|y+iG'|)$, de esperanza finita. En particular
$$
      \sum_{i\ge0}e^{-li} h_i'(x)^2
       =G_l(x,x)\left(\frac{r}{1-r^2}
                   +\left(\frac{1-r}{2(1+r)}\right)^2 x^2\right).
$$
Sea $x=2\sqrt m+m^{-1/6}v$ y pongamos
$$
                  H(v)=\big(m^{-1/12}h_i(x)\big)_{0\le i<m}.
$$
El núcleo en la coordenada del borde es el producto escalar de dos de esos vectores. Para $|v|\le U$ tomamos $l=m^{-1/3}/U$. Por el cálculo de [76, §2] con $x\ge2\sqrt m-U m^{-1/6}$,
$$
 e^{lm}G_l(x,x)\le C l^{-1/2},\qquad
                  l^2 x^2\le C m^{1/3}U^{-2}\le C/l .
$$
Se deduce
$$
          |H(v)|^2\le C U^{1/2},\qquad
          |H'(v)|^2\le C U^{3/2}.                              \tag{2}
$$
La intensidad de parejas distintas en $(v,w)$ es el determinante de Gram de $H(v),H(w)$ por la integración de determinantes en [76, §2]. Al restar el primer vector al segundo se conserva el determinante, y por (2) queda acotado por $C U^2|v-w|^2$ en el cuadrado. La integración da la primera desigualdad de (1).

### 3. Cota inferior de la intensidad

Damos una deducción a partir de la misma suma gaussiana. Para $u$ mayor que una constante absoluta y $u\le m^{2/3}$, sea $x=2\sqrt m-u m^{-1/6}$. Se tiene
$$
             \tfrac34 u m^{1/3}\le m-x^2/4\le u m^{1/3}.
$$
Tomemos $l=A/(u m^{1/3})$ con $A$ constante grande, restringiendo $u\ge 2A$. En la suma $G_l(x,x)$, los índices $i\ge m$ aportan una fracción a lo sumo
$$
     \frac{e^{-lm/2}G_{l/2}(x,x)}{G_l(x,x)}
         \le C\exp\big(-l(m-x^2/4)/2\big)
         \le C e^{-3A/8}.
$$
Se usó $\tanh(l/2)-\tanh(l/4)\le l/4$. Por otra parte los índices $i<m-B/l$ aportan una fracción a lo sumo
$$
 \frac{e^{lm-B}G_{2l}(x,x)}{G_l(x,x)}
     \le C \exp\{l(m-x^2/4)-B+C m l^3\}
     \le C'\exp(A-B).
$$
Aquí se usa $\tanh(l)-\tanh(l/2)\ge l/2-C l^3$ y $m l^3\le1$. Eligiendo primero $A$ y luego $B$ fijos suficientemente grandes, queda al menos la mitad de la suma en $m-B/l\le i<m$. Al quitar los pesos en estos índices,
$$
   K(x,x)\ge\tfrac12 e^{lm-B}G_l(x,x)\ge c l^{-1/2}.
$$
La segunda cota usa $\tanh(l/2)\le l/2$ en la fórmula de $G_l$. Así $|H(-u)|^2\ge c\sqrt u$. En particular, si $N$ cuenta los $Z_i$ en $[-U,\infty)$, integrar para $U/2\le u\le U$ da $\mathbb E N\ge c_1 U^{3/2}$ para $U\ge4A$.

Finalmente sea $M$ la matriz de Gram de las primeras $m$ funciones $h_i$ restringidas al semieje en la coordenada original de la cuenta $N$. Desarrollando los dos determinantes de la densidad sin orden e integrando con el factor $e^{-1}$ para cada punto de ese semieje se tiene
$$
          \mathbb E e^{-N}=\det(I-(1-e^{-1})M)
                             \le \exp(-(1-e^{-1})\mathbb E N).
$$
En efecto $0\le M\le I$ y $\operatorname{tr} M=\mathbb E N$. Markov da $\Pr\{N<c_2 U^{3/2}\}\le e^{-c_2 U^{3/2}}$ para $2c_2\le(1-e^{-1})c_1$. Con la cola de $Z_1$ de [DOV, Teo. 2.5] se concluye (1). Esta prueba de la cota inferior usa sólo la suma de Hermite y la estructura de proyección.

---

<a id="capitulo-82"></a>

## [82] Tasa en variación total hacia la hoja de Airy

Comparamos las leyes de los núcleos brownianos enteros, incluyendo la altura absoluta. Usamos la idea de Landon de conducir con los mismos ruidos los procesos de Dyson de tamaños distintos. Damos aquí la comparación necesaria para $\beta=2$ a partir de rigidez en tiempo fijo y un principio del máximo. El paso a variación total se hace comparando puentes interiores de varianza exactamente igual, con control de las brechas de [81].

### 1. Resultado

Para cada $0<p<2/405$ fijo y $m$ suficientemente grande, en $[-m^p,m^p]^2$ se tiene
$$
     \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
                                              \le C_p m^{-20p}.  \tag{1}
$$
Más precisamente, para $m$ suficientemente grande, $1\le R\le m^{2/105}$ y $\varepsilon>0$ en $[-R,R]^2$,
$$
     \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
                    \le C_\varepsilon (1+R)^7 m^{-2/15+\varepsilon}.
                                                                    \tag{1a}
$$
Los dos núcleos llevan las coordenadas de [28, (1)–(2)] y se comparan como variables en el espacio de funciones continuas en ese cuadrado. La convención de variación es la de [73, §1]. El resultado incluye todas las evaluaciones conjuntamente y, por imagen, todas las pruebas medibles de la hoja restringida. La cota de (1a) puede ser trivial en el extremo superior del intervalo de radios. Esta nota concierne a la referencia browniana. En particular la comparación con las alturas enteras de OSBD en [79] no es en variación total.

Basta $0<\varepsilon<1/30$. Probamos primero la cota entre dos tamaños finitos $M\ge m$. Definamos
$$
 \begin{split}
   \Lambda&=\log m,\qquad k=\lceil C_0'(1+R)^3\Lambda\rceil,\\
   U&=C'_1(1+R)^2\Lambda,\qquad \delta=m^{-2/15+\varepsilon/2},
       \qquad h=\delta^2/\Lambda^2,\\
   I&=[-2R,2R],\qquad I^+=[-2R-1,2R+1].
 \end{split}                                                       \tag{2}
$$
Elegimos $C_0'$ suficientemente grande para que [80, (4)] cueste $O(m^{-2})$, y luego $C'_1$ suficientemente grande. Para $m$ grande,
$$
  k+1\le\lfloor m^{2/5}/8\rfloor,\qquad k+1\le c(U/2)^{3/2},
      \qquad U\le m^{2/3},\quad 32(R+1)\le m^{1/3}
$$
con $c$ de [81, (1)]. Por [80, (7)] y traslación diagonal de los núcleos basta comparar en variación las primeras $k$ líneas de los tamaños $m,M$ en $I$. Comenzaremos en $I^+$.

### 2. Comparación en la misma escala de tiempo

Para $j=m,M$ escribamos $W^{(j)}$ para las líneas ordenadas desde cero del tamaño $j$ y
$$
    X_i^{(j)}(t)=j^{1/6}e^{-t/(2j^{1/3})}
                W_i^{(j)}(e^{t/j^{1/3}})-2j^{2/3}.
$$
Para todo $0<\xi<2/15$ se pueden acoplar los dos procesos de modo que, salvo fallo $O_D(m^{-D})$ para cada $D>0$,
$$
     \max_{i\le\lfloor m^{2/5}/8\rfloor}\ \sup_{|t|\le m/2}
      |X_i^{(m)}(t)-X_i^{(M)}(t)|\le C_\xi m^{-2/15+\xi}.        \tag{3}
$$
La constante de la cota puede fijarse independientemente del grado de la excepción.

**Referencia y normalización.** Un enunciado con potencias positivas no especificadas es [B. Landon, *Edge scaling limit of Dyson Brownian motion at equilibrium for general* $\beta\ge1$, Teo. 1.1](https://arxiv.org/pdf/2009.11176v1#page=1), que abreviaremos [Lan]. El proceso $-X_i^{(j)}-2j^{2/3}$ tiene la normalización de [Lan, (1.1)–(1.2)] en orden creciente para $\beta=2$. En [Lan, (3.14)](https://arxiv.org/pdf/2009.11176v1#page=7) aparece un factor $j^{-2/3}$ adicional en la tolerancia de rigidez de las variables ya reescaladas. Con ese factor [Lan, Lema 3.2] falla literalmente. En el primer índice a tiempo cero exige una partícula en un intervalo de longitud $2j^{\xi-2/3}$ a distancia acotada del borde en nuestras unidades. Para $0<\xi<2/3$ esto tiene probabilidad tendiente a cero por [81, (2)] a radio fijo y la primera intensidad. La objeción afecta al lema así impreso y no refuta el enunciado del teorema. Para (3) no invocaremos ninguno de los dos resultados.

Por [76, §3 y (5)] cada $X_i^{(j)}$ es estacionario, con incrementos representados como semidiferencia de los de dos movimientos estándar en sentidos contrarios. En efecto en estas unidades la varianza del ruido es $j^{1/3}j^{-1/3}=1$. Por reflexión se tiene, en cualquier intervalo determinista de longitud $l$,
$$
         \Pr\{\operatorname{osc} X_i^{(j)}>b\}
                   \le C\exp(-c b^2/l)\qquad (b>0) .             \tag{4}
$$
Esta cota marginal precede a (3). No requiere independencia entre los dos sentidos ni entre los tamaños.

#### 2.1. Ruidos comunes y rigidez

Escribamos $x_i^{(j)}=-X_i^{(j)}$, en orden creciente. En todos los tamaños se pueden usar los mismos conductores independientes $B_i$, con estados iniciales estacionarios en $-j$ independientes de los ruidos, para resolver
$$
 dx_i^{(j)}=dB_i+
 \left(j^{1/3}-\frac{x_i^{(j)}}{2j^{1/3}}
          +\sum_{r\ne i}\frac1{x_i^{(j)}-x_r^{(j)}}\right)dt .
$$
En efecto el cambio de escala en [76, §3] da el coeficiente uno para la repulsión, y el término de confinamiento antes de la traslación es $-(x_i^{(j)}-2j^{2/3})/(2j^{1/3})$. La deriva es localmente Lipschitz en la cámara abierta. La solución estacionaria sin colisiones dada por el cambio de escala de los valores propios de [31, §2.1] implica por unicidad en compactos de la cámara que la construcción con los ruidos dados existe en cada intervalo finito y tiene esa misma ley marginal. Los procesos se pueden prolongar fuera de los tiempos usados por leyes condicionales separadas.

Consideremos primero un par de tamaños $n,j$ con $n\le j\le 2n$. Sea $\gamma$ la función cuantil de la ley semicircular en $[-2,2]$, con los extremos tomados por continuidad. Definimos
$$
 a_j(r)=j^{2/3}(2+\gamma(r/j)),\qquad
       \widehat r_j=\min(r,j+1-r)\quad (r=1,\ldots,j).
$$
En ambos tamaños, salvo fallo de potencia arbitraria en $n$, simultáneamente para $-n\le t\le n$,
$$
        |x_r^{(j)}(t)-a_j(r)|\le C_\xi n^\xi
                                     \widehat r_j^{-1/3}.           \tag{4a}
$$
Para un tiempo fijo aplicamos [Erdős, Yau y Yin, *Rigidity of Eigenvalues of Generalized Wigner Matrices*, Teo. 2.2, (2.25)](https://arxiv.org/pdf/1007.4652v7#page=8) a los valores $j^{-2/3}x_r^{(j)}-2$ de GUE normalizada. En efecto las entradas independientes en el triángulo superior tienen media cero y varianza compleja $1/j$ o real $1/j$ en la diagonal. La matriz de varianzas es la proyección sobre las constantes y se cumplen [sus (2.2)–(2.4)](https://arxiv.org/pdf/1007.4652v7#page=5) y [la cola (2.17)](https://arxiv.org/pdf/1007.4652v7#page=7). Con el parámetro de ese teorema igual a $\lceil A_0\log\log j\rceil$ la pérdida es $j^{o(1)}$ y el fallo menor que toda potencia inversa. Se multiplica por $j^{2/3}$ al volver a estas unidades. Se usa una malla temporal de paso $n^{-4}$ y se pagan oscilaciones superiores a $n^{-1}$ por (4) en $O(n^6)$ ensayos.

Pongamos $K=\lfloor n^{2/5}\rfloor$, $L=\lfloor K/8\rfloor$, $T_j=4j^{2/3}$, $g_j(v)=\sqrt{(1-v/T_j)_+}$ para $v\ge0$ y $a=(3\pi K/2)^{2/3}$. En la coordenada $v=a_j(r)$ vale
$$
      dr=\pi^{-1}\sqrt v\,g_j(v)\,dv .
$$
Luego $a_j(r)\ge(3\pi r/2)^{2/3}$ y para $r\le K$ la diferencia es $O(r^{4/3}j^{-2/3})$. En particular, en el evento (4a) las partículas con $i\le L$ están en $[-a/2,a/2]$ porque $8^{-2/3}=1/4$. Las del intervalo $L<i\le K$ satisfacen
$$
       |x_i^{(n)}-x_i^{(j)}|
           \le C_\xi (n^\xi K^{-1/3}+K^{4/3}n^{-2/3})
           \le C'_\xi n^\xi K^{-1/3}=:b .              \tag{4b}
$$

#### 2.2. Las partículas posteriores a $K$

Para $|s|\le a/2$, sea la contribución exterior a la deriva
$$
 F_j(t,s)=j^{1/3}-\frac{s}{2j^{1/3}}
                  -\sum_{r=K+1}^{j}\frac{1}{x_r^{(j)}(t)-s}.
$$
Uniformemente en esos $s,t$ afirmamos
$$
\begin{split}
 |F_j(t,s)-H(s)|&\le C_\xi n^\xi K^{-2/3},\\
 H(s)&=\frac{2\sqrt a}{\pi}
             -\frac{s}{\pi}\int_a^\infty\frac{dv}{\sqrt v(v-s)} .
\end{split}                                                       \tag{4c}
$$
La función $H$ es común a los dos tamaños. En efecto, para $r>K$ ambos denominadores antes y después de reemplazar por el cuantil son $\ge c r^{2/3}$. El costo por (4a) es a lo sumo
$$
 C_\xi n^\xi\sum_{r=K+1}^{j}\widehat r_j^{-1/3}r^{-4/3}
                     \le C'_\xi n^\xi K^{-2/3},
$$
separando en $j/2$. Pasar de la suma en los cuantiles a la integral entre $K$ y $j$ cuesta $O(K^{-2/3})$ por monotonía. Con $a_*=a_j(K)=a+O(a^2/T_j)$ y
$$
             j^{1/3}=\frac1\pi\int_0^\infty g_j(v)v^{-1/2}\,dv ,
$$
queda por comparar con $H(s)$ la expresión
$$
  \frac1\pi\int_0^{a_*}\frac{g_j(v)}{\sqrt v}\,dv
    -s\left(\frac{1}{\sqrt{T_j}}+
           \frac1\pi\int_{a_*}^\infty
               \frac{g_j(v)}{\sqrt v(v-s)}\,dv\right).
$$
Cambiar ambos cortes a $a$ y reemplazar $g_j$ por uno en la integral inicial cuesta $O(a^{3/2}/T_j)$ en total. En la segunda integral se necesita la cancelación exacta
$$
      \frac1\pi\int_0^\infty (1-g_j(v))v^{-3/2}\,dv
                     =\frac{1}{\sqrt{T_j}} .
$$
Se integra por partes y se usa $\int_0^1 (u(1-u))^{-1/2}du=\pi$. Dado que $0\le1-g_j(v)\le v/T_j$, se tiene
$$
 \left|\frac1\pi\int_a^\infty
      \frac{1-g_j(v)}{\sqrt v(v-s)}\,dv-\frac{1}{\sqrt{T_j}}\right|
 \le C\left(\frac{\sqrt a}{T_j}
                +\frac{|s|}{T_j\sqrt a}\right).
$$
El primer costo proviene del tramo omitido hasta $a$, el segundo de reemplazar $1/v$ por $1/(v-s)$ arriba de $a$. Tras multiplicar por $|s|$ el error es $O(a^{3/2}/T_j)=O(Kn^{-2/3})=O(K^{-2/3})$. Esto demuestra (4c).

#### 2.3. Principio del máximo

Se tiene $H'(s)=-\pi^{-1}\int_a^\infty \sqrt v\,(v-s)^{-2}dv\le-cK^{-1/3}$ para $|s|\le a/2$. Sean $w_i=x_i^{(n)}-x_i^{(j)}$ y $V(t)=\max_{i\le L}|w_i(t)|$. Los $w_i$ son de clase $C^1$ porque el ruido es común y las partículas de cada sistema no chocan. Para $i\le L$,
$$
 w_i'=-\sum_{\substack{1\le r\le K\\r\ne i}}
   \frac{w_i-w_r}{(x_i^{(n)}-x_r^{(n)})(x_i^{(j)}-x_r^{(j)})}
       +F_n(t,x_i^{(n)})-F_j(t,x_i^{(j)}).
$$
Cuando $V>b$, cada índice que realiza $V$ domina en módulo también a las diferencias de $L<r\le K$ por (4b). La suma con su signo negativo, al multiplicar por el signo de $w_i$, es no positiva pues cada denominador es positivo. Por (4c) y la derivada de $H$, casi en todo tiempo
$$
          ((V-b)_+)'\le -cK^{-1/3}(V-b)_+
                                  +C_\xi n^\xi K^{-2/3}.
$$
La función es absolutamente continua y sobre el conjunto donde se anula, su derivada vale cero casi en todas partes. En $-n$ basta $V\le C_\xi n^\xi$ por (4a) y la expansión de los cuantiles. Integrando, para todo $|t|\le n/2$,
$$
        V(t)\le b+C_\xi n^\xi
                     (K^{-1/3}+e^{-cnK^{-1/3}/2})
              \le C'_\xi n^{-2/15+\xi}.
$$
Para $M\ge m$ se encadenan las alturas $m,2m,\ldots$ terminando en $M$ con última razón de a lo sumo dos. Los intervalos de índices y tiempos pedidos en (3) están en todos los de la cadena. Los errores en la norma y las probabilidades de fallo se suman por series geométricas. Esto demuestra (3). La prueba usa la rigidez global marginal y el signo de la interacción, sin aplicar estimaciones inversas de brechas seleccionadas.

#### 2.4. Regreso a las líneas de la hoja

Para $v\in I^+$ sea
$$
   \theta_j=1+2v j^{-1/3},\qquad t_j(v)=j^{1/3}\log\theta_j .
$$
Las líneas de [80, §2] satisfacen
$$
  A_i^{(j)}(v)=\sqrt{\theta_j}\,X_i^{(j)}(t_j(v))
                               -\frac{4v^2}{(1+\sqrt{\theta_j})^2}.
                                                                    \tag{5}
$$
Se tiene $|t_j(v)-2v|\le C R^2 m^{-1/3}$ y $|t_j(v)|\le8R\le m/2$. Salvo probabilidad menor que toda potencia inversa de $m$, para ambos tamaños e $i\le k+1$ en $[-8R,8R]$,
$$
       \sup|X_i^{(j)}|\le U,\qquad
       \operatorname{osc}_{h} X_i^{(j)}\le\delta/10,\qquad
                            h=\delta^2/\Lambda^2.                      \tag{6}
$$
La oscilación con subíndice es el supremo de las diferencias absolutas para tiempos distantes a lo sumo $h$. Para la primera cota, en tiempo cero se usa [81, (1)] a radio $U/2$, dado que $k+1\le c(U/2)^{3/2}$ para $m$ grande. El resto se cubre por (4) en el intervalo completo, con $U^2/R\ge c\Lambda^2$. Para la segunda basta aplicar (4) en $O(R/h)$ intervalos solapados de longitud $2h$ que cubran todos los pares y usar $\delta^2/h=\Lambda^2$. Los factores de unión son potencias fijas de $m$.

Aplicamos (3) con $\xi=\varepsilon/4$. Como $C R^2 m^{-1/3}=o(h)$ por $4/105-1/3=-31/105<-4/15$, (3), (5) y (6) dan en el acierto
$$
 \max_{i\le k+1}\| A_i^{(m)}- A_i^{(M)}\|_{I^+}\le\delta .        \tag{7}
$$
En efecto el costo adicional de los factores multiplicativos y el cambio de parábola es $O((R U+R^3)m^{-1/3})=o(\delta)$. En la misma ventana todas las líneas consideradas tienen módulo $\le C U$ salvo fallo menor que cualquier potencia inversa de $m$ por (5)–(6).

### 3. Brechas en toda la ventana

Para cada tamaño en su propia ley se cumple
$$
  \Pr\left\{\inf_{v\in I^+}\min_{1\le i\le k}
        (A_i^{(j)}(v)-A_{i+1}^{(j)}(v))\le 4\delta\right\}
                                 \le C(1+R)^7\Lambda^5\delta.                 \tag{8}
$$
En efecto la diferencia de líneas en (5) sólo se multiplica por $\sqrt{\theta_j}\ge1/2$. Por (6), una brecha $\le 4\delta$ implica una brecha $\le 9\delta$ de las $X_i^{(j)}$ en alguna posición de una malla de paso $h$ en $[-8R,8R]$, con los valores en $[-U,U]$. Las posiciones son deterministas y cada evaluación tiene la ley estacionaria de [81]. El costo por punto es $\le C U^3\delta^3$. La unión da la cota pues
$$
         (R/h)\, U^3\delta^3
                 \le C(1+R)^7\Lambda^5\delta.
$$
La brecha de la línea $k$ al piso $k+1$ está incluida. Sólo hemos usado las brechas en leyes marginales.

### 4. Comparación de puentes con puntas y pisos distintos

Usamos del acoplamiento de §2 los datos $e_j$ formados por las dos puntas de cada una de las primeras $k$ líneas en $I^+$ y la línea $k+1$ en todo ese intervalo. Dada sólo esa información en el sistema de tamaño $j$, la ley interior de las primeras $k$ líneas es la de $k$ puentes independientes de varianza dos entre las puntas dadas, condicionados al orden estricto por encima de la línea siguiente, por [28, §1]. En efecto la ley condicional conocida fijando todo el exterior depende de los datos elegidos únicamente. La varianza se obtiene de $j^{1/3}2j^{-1/3}=2$ y el centrado es afín. Con puntas estrictas la aceptación es positiva por soporte de los puentes, pues se pueden sumar al piso las interpolaciones lineales de las diferencias con él en las dos puntas. Construir desde puentes de puntas nulas da la medibilidad de las leyes que siguen. Denotemos por $\mu_j$ la ley de puentes libres, por $E_j$ su restricción de orden y piso, por $p_j=\mu_j(E_j)>0$ y por $\nu_j$ la ley condicionada. Se escriben estas cuatro cantidades como funciones de $e_j$. Las leyes de líneas buscadas son las mezclas de las proyecciones de $\nu_j$ a $I$ según las marginales de $e_j$. No se impone que $\nu_j$ sea la ley condicional del interior en el acoplamiento original al fijar **los dos** datos.

Supongamos que $e_m,e_M$ distan a lo sumo $\delta$ en norma uniforme. En cada línea trasladamos los caminos de $\mu_m$ por una función determinista igual a cero en $I$, con valor en cada punta exterior igual a la diferencia de las dos puntas correspondientes, destino $M$ menos origen $m$, y afín en los dos márgenes. Este mapa $T$ es la identidad al restringir a $I$. Las dos leyes en el espacio con los extremos de $e_m$, $\mu_m$ y $(T^{-1})_\#\mu_M$, son equivalentes. Para
$$
             L=\frac{d (T^{-1})_\#\mu_M}{d\mu_m}
$$
se tiene
$$
                  |\log L|\le C k U\delta                       \tag{9}
$$
en los caminos de norma $\le C_1 U$ de todas las líneas, para $C_1$ fijo suficientemente grande. Para verlo basta evaluar en los dos extremos de $I$. Los puentes internos se identifican por el mapa afín en cada uno de los tres tramos dados esos valores. Para puntas $a,b$ y valores internos $x,y$ el cociente entre densidades se lee en
$$
             \frac{\phi_1(x-a)\phi_{4R}(y-x)\phi_1(b-y)}
                           {\phi_{4R+2}(b-a)},
       \qquad \phi_l(r)=(4\pi l)^{-1/2}e^{-r^2/(4l)} .
$$
El factor central se cancela. Mover $a,b$ en $\le\delta$ cambia el logaritmo por $\le C U\delta$ y se suma en las líneas.

Si $p_m\ge p_M$, en un camino de $\nu_m$ de norma $\le C_1 U$ y brechas todas mayores que $4\delta$, incluido el piso, el trasladado cumple $E_M$. En ese conjunto la densidad de $(T^{-1})_\#\nu_M$ respecto de $\nu_m$, restringiendo ambas al conjunto, es $L p_m/p_M\ge e^{-C k U\delta}$. Así se pierde a lo sumo $C k U\delta$ más la probabilidad bajo $\nu_m$ del complemento al tomar la masa común de las dos medidas. Si $p_M>p_m$ se usa el mapa inverso y se intercambian los papeles. En ambos casos, como en $I$ los caminos no cambian, la variación entre las proyecciones es a lo sumo
$$
             C k U\delta+2\nu_m(B_m)+2\nu_M(B_M),
$$
donde $B_j$ denota la violación de la cota de norma o de la separación en el sistema correspondiente. Se usó que la variación de la diferencia de dos probabilidades es dos veces uno menos su masa común.

Integramos en la ley acoplada de $(e_m,e_M)$ y usamos la cota dos fuera de la proximidad de datos, cuyo fallo es $O_D(m^{-D})$ para cada $D>0$ por (7). Al integrar $\nu_j(B_j)$ basta la marginal de $e_j$, luego §§2–3 dan $O((1+R)^7\Lambda^5\delta)$. Como $k U\delta\le C(1+R)^5\Lambda^2\delta$,
$$
      \|\mathcal B_{m,k}-\mathcal B_{M,k}\|_{\rm var}
                     \le C (1+R)^7\Lambda^5\delta.              \tag{10}
$$
Las leyes son las de [80, §3]. En particular el costo no contiene el inverso de las probabilidades de orden. En (9) es esencial conservar la misma varianza de los puentes a las dos alturas.

### 5. Conclusión

Por [80, (7)] con $k$ de (2) el mismo error, más $O(m^{-2})$, sirve para $\mathcal P_m,\mathcal P_M$. Para $m$ fijo el cuadrado es fijo y se hace $M\to\infty$ en ensayos continuos acotados por [DOV, Teo. 1.3]. La regularidad de las leyes en el espacio de funciones continuas permite tomar variación total como en [73, §1]. Por traslación diagonal y $\Lambda^5\le C_\varepsilon m^{\varepsilon/2}$ se obtiene (1a). Para (1) se elige $0<\varepsilon<2/15-27p$. Esto da una tasa para una franja de la referencia. Para una familia de franjas que se superponen en filas se necesita además cuidar su ley conjunta.

---

<a id="capitulo-83"></a>

## [83] Geometría de la sustitución para varias cajas

Queremos una tasa de aproximación simultánea en los dos argumentos del núcleo. La idea de comparar leyes de campos mediante sustituciones locales y controlar las bifurcaciones se inspira en [Dauvergne y Zhang, §§3–4](https://arxiv.org/pdf/2412.13032v3#page=9). Usaremos entradas arbitrarias en los ensayos de [29], un perfil común construido por intervalos y un desarrollo de Taylor en un número creciente de coordenadas. Primero se establecen las estimaciones geométricas. No suponen acoplamiento cercano de las dos leyes.

### 1. Parámetros, leyes y convenciones

Fijemos $\nu\ge1$, $0.95\ell\le\lambda\le1.05\ell$. En las notas [83]–[86] tomamos
$$
 \ell^{1/100}\le m\le\ell^\nu,\qquad
 0<p\le10^{-5},\qquad \omega=\frac{10^{-12}p}{\nu+1},\qquad
 H=m^\omega,\qquad L=H^\eta,\qquad 0<\eta<10^{-8}.                \tag{1}
$$
En [84] se fijará una cota superior adicional para $\eta$ independiente de $m,\ell$. Elegimos $p$ de modo que [82, (1)] valga con ese exponente. Se puede disminuir. Una excepción arbitraria tendrá probabilidad $O_A(H^{-A})$ para cada $A>0$, con constantes que pueden depender además de los parámetros fijos. Aquí $\ell$ y $m$ están acotados por potencias fijas de $H$.

Usamos los desplazamientos físicos de [77, §1]. Abreviamos
$$
 s_j=\sqrt\lambda\,j^{1/3},\qquad w_j=2\lambda j^{2/3}.
$$
Escribiremos $B_{i,j}(u,v)$ para la cantidad centrada browniana en las $j$ filas posteriores al nivel $i$, con tiempos $i\lambda+u$ y $(i+j)\lambda+v$. Usaremos $Q_{i,j}$ para las visitas y, alternativamente, para el libre de Poisson. En cada aplicación se fija una de estas dos leyes reales. El centro en los tres casos es el de [74, §1] en la tangente de $\lambda$, con un mismo apoyo $b_\lambda$ en todas las piezas de visitas. No se divide todavía por $s_j$. Usamos $\widetilde Q_{i,j}$ para indicar piso cero en crudo a duración no negativa como en [77, §1]. En dominio temporal inválido el valor es $-\infty$. Usaremos la letra $C_{i,j}$ para cualquiera de los núcleos puros sin piso. En particular $B_{i,j}(w_j x,w_j y)/s_j$ tiene ley $P_j(x,y)$, y $\widetilde Q_{i,j}(w_j x,w_j y)/s_j$ tiene la ley real de [75, §2].

Se pueden trasladar los tiempos en cualquier banda por una constante determinista. Todas las ventanas de tiempos y filas usadas tienen tamaños de grado polinómico fijo en $\ell$. Trabajamos en dos familias independientes de filas, una real y otra browniana. Se usa una misma familia para todas las bandas de cada tipo, de modo que dos bandas adyacentes de la misma ley se componen exactamente sin el piso. En una suma de leyes distintas mantenemos el centro de cada pieza con la dependencia completa en el corte.

Salvo excepción arbitraria valen [74, (1)–(4)] simultáneamente con $\kappa=1/1000$ y con cada $\ell^{\eta_0}$ de esas cotas reemplazado por $L$, pues podemos tomar $\eta_0=\omega\eta/200$. En particular se puede poner o quitar el piso en cualquier banda de duración comparable a la nominal. El umbral $\ell^\kappa$ en [74, (4)] corresponde a la altura de la subbanda desde un extremo. Todos los máximos de sumas de un número acotado de piezas con piso en ventanas de duración comparable tienen momentos de cualquier orden fijo acotados por una potencia fija de $H$ si los demás datos sumados también tienen esas cotas en norma uniforme. Basta la cuenta total, el máximo de las oscilaciones brownianas multiplicado por el número de filas y los centros deterministas. La misma observación sirve para valores sin piso en los que se restringe a viabilidad. Esto permite pagar en esperanza los fallos de potencia arbitraria, por Cauchy–Schwarz, especificando por separado qué valor finito usar si no hay trayectoria.

Para las franjas de altura $m/H^2\le j\le m$, en cualquier cuadrado de desplazamientos sobre un intervalo de longitud $\le H^2w_j$, tras normalizar por $s_j$ se tiene
$$
 \begin{split}
 \|\operatorname{Ley}(\widetilde Q_{i,j}/s_j)
          -\operatorname{Ley}(B_{i,j}/s_j)\|_{\rm max}&\le H^{-200},\\
 \|\operatorname{Ley}(P_j)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
                                      &\le H^{-200}.
 \end{split}                                                      \tag{2}
$$
En la segunda línea se traslada el centro del intervalo a cero y se divide el argumento por $w_j$. Las ventanas para (2) son deterministas, o fijadas por datos que preservan la ley de la banda. La primera línea usa [75, (4)] con $J=100$, $\gamma_J=0.497495$, $p_0=10^8$. En efecto $j\ge\ell^{(1-2\omega)/100}$, $H^2\le\ell^{1/(10000J)}$ y $C\ell^{-\gamma_J} H^{2p_0}\le H^{-200}$. La segunda usa [82, (1)] puesto que $j^p\ge H^{20}$ para $m$ grande. En la primera se puede agrandar el intervalo a longitud al menos $w_j$. Las duraciones en todo el cuadrado son comparables a $j\lambda$ porque $H^2=o(j^{1/3})$.

### 2. Aumento de una banda larga y unión con una corta

En el evento de §1, sean $\ell^{1/1000}\le d\le n\le m$, $|x-y|\le 10Lw_n$. Entonces
$$
 C_{i,n}(x,y+w_d z)-C_{i,n}(x,y)
                           \le C L^2 s_d\sqrt{1+|z|} .            \tag{3}
$$
Se permite cualquier $z$ en la ventana, incluido un primer valor $-\infty$. La misma afirmación vale al variar la entrada.

En efecto, $L\ll n^{1/3}$. Si $j=\lceil d(1+|z|)^{3/2}\rceil\ge n/10$, basta la cota superior de [74, (1)] y la inferior de [74, (2)] en la segunda punta, donde la pérdida es $\le C L^2 s_n$. Si $j<n/10$, el desplazamiento añadido es $\le w_j$. En una trayectoria óptima de la primera caja se conserva el prefijo hasta antes de las últimas $j$ filas. El corte allí tiene desplazamiento a distancia $\le C L w_j$ de $y+w_d z$ por [74, (4)] y
$$
             (10Lw_n+w_j)j/n\le(10L+1)w_j .
$$
La pendiente de toda la caja es comparable a $\lambda$. Las dos terminaciones desde este corte tienen también duraciones comparables, pues $L=o(j^{1/3})$. Sus valores centrados tienen diferencia acotada por $C L^2s_j$ por [74, (1)–(2)], cancelando el prefijo común en la tangente de $\lambda$. Es la cota buscada. Desde la otra punta se conserva el sufijo y se emplea la otra versión de [74, (4)].

Tomemos una banda larga de altura $n$ seguida de una corta de altura $d$ con los mismos datos y
$$
 V(x,y)=\max_v\big\{C_{i,n}(x,v)+\widehat C_{i+n,d}(v,y)\big\}.
$$
La ley de cada parte es pura, pudiendo diferir. El dato es simultáneo para toda elección de puntas en el rango. Tenemos
$$
 \begin{split}
 |V(x,y)-C_{i,n}(x,y)| &\le C L^4s_d,\\
 C_{i,n}(x,v)+\widehat C_{i+n,d}(v,y)\ge V(x,y)-L^4s_d
                    &\ \Longrightarrow\ |v-y|\le C L^4w_d .
 \end{split}                                                       \tag{4}
$$
También vale en el orden corta, larga, con $C_{i+d,n}(x,y)$ como referencia larga y $|v-x|$ en la segunda línea. Para verlo, en el orden inicial, la prueba $v=y$ pierde a lo sumo $C L s_d$ por [74, (2)]. Con $z=(v-y)/w_d$ la cota superior para el aumento respecto del valor largo, en unidades $s_d$, es
$$
          C L^2\sqrt{1+|z|}+C L-c\,z^2/(1+|z|).
$$
Se usó (3) y la racionalización de [74, §4]. El supremo está acotado por $C' L^4$ y para $|z|>C''L^4$ con $C''$ grande la expresión es menor que $-L^4-C L$. En el orden opuesto se usa (3) para la entrada y se cambia el signo de $z$ en la duración de la banda corta. La comparación también sirve si hay una separación de niveles entre las dos bandas y se identifica el desplazamiento en el corte, conservando los tiempos que corresponden a cada una en sus filas. En efecto sólo se usaron estimaciones individuales en esos desplazamientos.

### 3. Orden de los cambios y recorte

Dividamos las $m$ filas en $\lfloor H\rfloor$ bloques enteros cuyas alturas difieren a lo sumo en uno. Agrupamos en una sola pieza los primeros $\lceil H^{31/32}\rceil$ bloques y en otra los últimos $\lceil H^{31/32}\rceil$. Se sustituyen las piezas de izquierda a derecha, pasando de todo real a todo browniano. Para $|x|,|y|\le Lw_m$ se considera tras cada paso la maximización en el corte entre el prefijo browniano y el sufijo real con los centros de §1. En los dos casos puros se usa el núcleo completo. Si algún máximo vale $-\infty$, se le asigna cero **en centrado** sólo para disponer de una variable integrable en los pasos intermedios. En los extremos puros se usa piso cero en crudo en las visitas. En el acierto los valores y maximizadores son los de las sumas sin piso. Todos los cortes posibles quedan en una ventana física de tamaño polinómico por el orden de los tiempos.

En los cambios de los dos extremos cada una de las dos opciones tiene una pieza larga común de altura $m-d$ y una de altura $d\asymp mH^{-1/32}$. Por (4) se tiene simultáneamente
$$
 \sup_{|x|,|y|\le Lw_m}
    |\text{valor después}-\text{valor antes}|
                              \le C L^4 H^{-1/96}s_m.             \tag{5}
$$
El resultado usa el máximo sobre **todos** los cortes físicamente admisibles. Cuando ambas piezas son del mismo tipo se usa composición pura. La misma cota con constante mayor vale en esperanza por §1. Precisemos la medibilidad, pues la asignación de cero en centrado al fallar todos los cortes no conserva en general la semicontinuidad superior. En la ventana determinista se enumeran las finitas cadenas posibles del sufijo real. Si $X=x$, $Y=m\lambda+y$ y las marcas extremas de una cadena no vacía son $\alpha,\beta$, se requiere $X\le\alpha,\ \beta\le Y$ y se optimiza en el tiempo del corte en $[X,\alpha]$. Es el máximo de una función continua de las puntas y el corte, continuo en las puntas dentro de ese cerrado por parametrización de la variable libre en $[0,1]$. Para el libre se agrega la cadena vacía con intervalo $[X,Y]$. Los casos puros se obtienen por la misma enumeración sin corte o por continuidad. Cuando $x_r\uparrow x,\ y_r\downarrow y$, las cadenas admisibles en el límite siguen disponibles y las demás quedan excluidas finalmente. Se obtiene así convergencia de los valores simultáneos incluso en inviabilidad. Basta un denso numerable con los extremos para el supremo de (5). Las cuentas, oscilaciones y centros de §1 también controlan todas las duraciones admisibles de estos cortes por la ventana abarcadora.

En un cambio interior denotemos las alturas del prefijo, la pieza a sustituir y el sufijo por $n,d,h$, respectivamente. Entonces
$$
         n+d+h=m,\quad d\asymp m/H,\quad
                    \min(n,h)\ge c m H^{-1/32}.                 \tag{6}
$$
Se puede restringir simultáneamente los dos desplazamientos de corte $u,v$ al intervalo
$$
                  I=[-L^{40}w_m,L^{40}w_m]                     \tag{7}
$$
en ambas opciones de la pieza intermedia. En efecto una de las dos uniones adyacentes es pura. Entre las dos bandas que quedan, la más larga tiene altura $\ge m/2$, y $|x-y|\le10L$ veces su anchura. El corte entre ellas tiene desplazamiento $\le C L^4w_m$ en módulo por (4). La banda pura que se desdobla tiene pendiente comparable pues $L^4w_m=o(\lambda \min(n,h))$. El corte en su interior satisface [74, (4)] desde el extremo correspondiente a las $d$ filas, y la interpolación da para el segundo desplazamiento también módulo $\le C' L^4w_m$. Más precisamente
$$
       |u-v|\le C Lw_d+C L^4w_m\,d/\min(n+d,h+d)\le C'Lw_d .
$$
Aquí $w_m d/(w_d\min(n+d,h+d))=O(H^{-1/3+1/32})$. En todo $I^2$ las tres duraciones son comparables a las nominales, incluida la central pues $L^{40}w_m=o(\lambda d)$. Por tanto se puede tomar piso en cada pieza en el máximo restringido. Se paga el fallo en esperanza como en (5) y a continuación se puede usar la ley original de las tres piezas independientes.

También consideraremos un máximo sin la pieza intermedia, identificando los desplazamientos a través de los niveles que omite. Sean
$$
     F_x(u)=B_{0,n}(x,u),\qquad G_y(v)=\widetilde Q_{n+d,h}(v,y),
       \qquad b_{x,y}=\max_{v\in I}\{F_x(v)+G_y(v)\}.
$$
En el acierto,
$$
 v\in I,\quad F_x(v)+G_y(v)\ge b_{x,y}-L^4s_d
                          \ \Longrightarrow\ |v|\le C L^4 w_m.  \tag{8}
$$
Para (8) basta el argumento de (4) con corta de altura $\min(n,h)$, que es mayor que $d$. Las puntas están a distancia $\le10L$ veces la anchura de la larga pues $\max(n,h)\ge m/3$. La prueba de cota inferior está dentro de $I$, el piso es inactivo allí y en todo $I$, y sólo se pide proximidad al máximo restringido. El suceso (8) se puede exigir usando sólo las dos bandas exteriores. Su probabilidad de fallo es de potencia arbitraria.

---

<a id="capitulo-84"></a>

## [84] Coincidencia local de incrementos en las celdas activas

Una suma directa de errores de amplitud de las piezas de [83] no da una potencia decreciente. El problema para probar simultáneamente varias cajas con [29, (1)] es que los datos de la derecha y de la izquierda están emparejados. Controlamos cuándo se pueden unificar los incrementos por la izquierda en las regiones donde ese emparejamiento importa.

### 1. Marcas y rama común

Tomemos un paso interior de [83, (6)] y las notaciones de [83, (1), (7)–(8)]. Sea
$$
 (x_i,y_i)\in[-Lw_m,Lw_m]^2,\qquad 1\le i\le D
$$
una lista determinista. Escribamos $F_i=F_{x_i}$, $G_i=G_{y_i}$, $b_i=b_{x_i,y_i}$. Aquí $F_i$ es continuo y $G_i$ semicontinuo superior. Tomemos el conjunto compacto no vacío
$$
        E_i=\{v\in I:F_i(v)+G_i(v)\ge b_i-L^4s_d\}.
$$
Cubramos $I$ por celdas cerradas consecutivas $J$ de longitud $a_0=L^3w_d$, salvo un posible último resto de longitud menor. Usamos sus puntos medios $z=z_J$ y las ampliaciones $J^+=\{v\in I:\operatorname{dist}(v,J)\le2a_0\}$. Marcamos $i$ en $J$ si $E_i$ corta $J^+$. Todo esto se determina en las dos bandas exteriores sin leer la pieza a sustituir.

Para todo $\eta>0$ suficientemente chico hay un evento $\mathcal C$, medible en esas bandas exteriores, tal que
$$
 \begin{split}
   \Pr(\mathcal C^c)&\le C D H^{-1/2+1/100},\\
   \text{en }\mathcal C,\quad
   i,j\text{ marcados en }J&\ \Longrightarrow\
                  F_i-F_j\text{ es constante sobre }J.
 \end{split}                                                       \tag{1}
$$
Se puede tomar para $\mathcal C$ el evento de la segunda línea. Es medible por [29, §1], las pruebas de marca en cerrados y la continuidad de los $F_i$. La probabilidad incluye la selección de las celdas después de observar las bandas exteriores. El precio sólo crece linealmente con la longitud de la lista.

Pongamos
$$
        q=\lfloor m H^{-1/8}\rfloor,\qquad
        r=(d/q)^{1/3}\asymp H^{-7/24},\qquad
        w_d/w_q=r^2,\quad s_d/s_q=r.                             \tag{2}
$$
Para $m$ grande, $q\le\min(n,h)/2$. En una celda con $|z|\le L^6 w_m$, consideremos el perfil común de las últimas $q$ filas del prefijo desde una única entrada
$$
              A_J(v)=B_{n-q,q}(z-2L^5w_q,v).
$$
Basta estimar la probabilidad de que $i$ esté marcado y $F_i-A_J$ sea no constante en $J$. Por [83, (8)] salvo excepción arbitraria todas las celdas con marcas cumplen la restricción indicada sobre $z$. Para las celdas con esa restricción se tiene $[z-3w_q,z+3w_q]\subset I$.

### 2. Dos franjas exteriores de igual tamaño

Para $v\in[z-2w_q,z+2w_q]$ representamos $F_i(v)$ por composición a través del nivel $n-q$ y $G_i(v)$ a través del nivel $n+d+q$, restringiendo en ambos casos los desplazamientos de corte a $[z-L^5w_q,z+L^5w_q]$. Estas representaciones con pisos concuerdan con los perfiles originales en la ventana, simultáneamente, salvo excepción arbitraria. En efecto por [74, (4)] el costo geométrico desde $v$ en unidades $w_q$ está acotado por
$$
              C L + C L^6\,\frac{w_m q}{w_q \min(n,h)}
                         \le C L+C'L^6 H^{-1/96}.
$$
El primer término corresponde al desvío desde la interpolación y el segundo al desplazamiento interpolado. Las pendientes de las cajas originales son comparables a $\lambda$ y en todos los dominios recortados también, pues $L^6w_m=o(\lambda q)$. Se puede poner piso cero en crudo en las visitas por [74, (2)] y componer en la tangente propia de cada lado.

Trabajemos en los mismos dominios recortados **sin imponer la localización**. En las unidades $s_q,w_q$, con origen de desplazamientos en $z$, escribamos $T=[-2,2]$, $U=[-L^5,L^5]$, $J_0=(J-z)/w_q$, $J_1=(J^+-z)/w_q$. Son intervalos cerrados, $J_0\subset J_1\subset[-1/2,1/2]$ y $|J_1|\le5 L^3 r^2$ para $m$ grande. Condicionando en lo anterior a las últimas $q$ filas del prefijo y lo posterior a las primeras $q$ filas del sufijo, los perfiles recortados de $i$ tienen la representación en ley
$$
 \begin{split}
       F(t)&=\max_{u\in U}\{f(u)+P_q(u,t)\},\qquad
       A(t)=P_q(-2L^5,t),\\
       G(t)&=\max_{v\in U}\{D_q(t,v)+g_0(v)\},\qquad t\in T .
 \end{split}                                                       \tag{3}
$$
El perfil $A$ corresponde a $A_J$ en las mismas unidades. Los datos $f,g_0$ son los perfiles exteriores condicionados, semicontinuos superiores con máximo real sobre $U$. En $P_q$ se usa una única realización para $F,A$. El núcleo $D_q$ es el real con piso en la escala de $P_q$, independiente de los otros datos. Para acotar la probabilidad de §1 alcanza el evento
$$
 \mathcal B=\{F-A\ \text{no es constante en }J_0\},\qquad
 \mathcal M(c)=\{\max_{J_1}(F+G)\ge\max_T(F+G)-c\} ,
 \qquad \mathcal B\cap\mathcal M(L^4r).                           \tag{4}
$$
En efecto, si hay marca, el testigo de $E_i$ en $J^+$ cumple la condición de cercanía respecto de toda la ventana menor contenida en $I$. La reducción es una inclusión en el acierto. No se fija la posición del testigo.

Pongamos $c=L^4 r$. Fijada también la realización de la primera franja de (3), subimos $F$ en $2c$ sobre $J_1$, conservando la semicontinuidad superior. El aumento del máximo en $T$ es al menos $c$ en $\mathcal M(c)$ y a lo sumo $2c$ por el indicador de $\mathcal M(2c)$. La primera línea de [83, (2)] controla por $H^{-200}$ la diferencia de esperanzas del máximo con $D_q$ o con una segunda franja browniana independiente del mismo tamaño, tanto antes como después del cambio. Se usa [29, (1)] mandando el umbral a $-\infty$, con los perfiles extendidos por $-\infty$ en el resto de un intervalo común. Por ello
$$
 \Pr_{\rm real}(\mathcal B\cap\mathcal M(c))
            \le 2\,\Pr_{\rm br}(\mathcal B\cap\mathcal M(2c))
                           +2 H^{-200}/c .                       \tag{5}
$$
Se ha multiplicado por el indicador de $\mathcal B$ conocido en la primera franja antes de promediar en ella. La notación de ley en (5) se refiere sólo a la opción de la segunda franja. Los perfiles $f,g_0$ quedan fijados en ambas expresiones.

### 3. Aplicación de la estimación de contacto

Afirmamos, con un $B<\infty$ absoluto que puede aumentarse,
$$
             \Pr_{\rm br}(\mathcal B\cap\mathcal M(2c))
                                  \le C L^B r^4+ C H^{-200}.      \tag{6}
$$
El punto de medir $\mathcal B$ por constancia, en lugar de incluir directamente una segunda línea auxiliar, es que los eventos de (4) son funciones medibles **de los dos núcleos completos** en $[-2L^5,2L^5]^2$. Se puede usar la segunda línea de [83, (2)] en ambos y luego [82, (1)] en tamaños arbitrariamente grandes, por desigualdad triangular y ley producto. Así en (6) cuesta $O(H^{-200})$ reemplazar las franjas por $P_M,P'_M$ independientes, tan grande $M$ como se desee según todos los parámetros presentes. Los datos y las escalas de (4) quedan fijos.

Fijemos $N=\lceil\exp(L)\rceil$ para el uso de [30] y [31]. El parámetro $L$ es comparable a $\log(2+N)$, y para $m$ suficientemente grande según $\eta$ se tiene $N^{-1}\le r\le1$. Todas las ventanas, la tolerancia dividida por $r$ y la longitud de $J_1$ dividida por $r^2$ están acotadas por potencias fijas del logaritmo de $2+N$ con exponentes independientes de $\eta$. En la primera franja de tamaño $M$ se hace la transformación ordenada con origen en $-2L^5$ según [31, §1]. Su primera línea es precisamente $A$ para ese tamaño. Si $F-A$ no es constante sobre $J_0$, [31, (1)] da un punto allí en que $F=X_2$. Se toma donde se alcanza el supremo que hace aumentar la diferencia, usando continuidad. Si además se cumple $\mathcal M(2c)$, hay un punto $t$ de $J_1$ con la condición de máximo de [31, §1], ya que $[t-1,t+1]\subset T$. La segunda franja se lee en sentido opuesto por inversión de tiempos y filas. Se pueden tomar ventanas con margen al menos dos en [31] extendiendo el dominio de cálculo de las salidas hasta $[-4,4]$. La hipótesis de cercanía sólo se requiere en $[t-1,t+1]$.

Se aplica [31, (6)] en $J_1$ con esos dos puntos posiblemente distintos. Se obtiene $C L^B r^4$ para todo $M$ suficientemente grande según $N$ y los parámetros fijados. El exponente se elige con las potencias de las ventanas y las tolerancias recién especificadas y con el límite inferior $N^{-1}$, de modo que es independiente de $\eta$. Al regresar a $q$ resulta (6). Este paso respeta el orden de los límites en [31].

Finalmente hay a lo sumo $C L^{40}H^{2/3}$ celdas deterministas. Usamos (5)–(6) por cada una e índice, retiramos el condicionamiento y sumamos también los fallos de localización. Como $r\asymp H^{-7/24}$, el producto de las potencias de $H$ de la cuenta de celdas y de $r^4$ es $H^{-1/2}$. Eligiendo $\eta$ de modo que
$$
                        (B+100)\eta<1/100,                      \tag{7}
$$
se obtiene (1). El evento buscado no exige que haya pocas celdas activas. Exige la coincidencia exacta de incrementos en cada celda con varias marcas.

---

<a id="capitulo-85"></a>

## [85] Reducción de una familia de máximos a un par de perfiles

En cada cambio de franja queremos información sobre varios máximos con el mismo núcleo aleatorio en su interior. Usaremos la coincidencia de incrementos de [84] para comparar funciones de distribución conjuntas. Si esa coincidencia falla, conservamos un control de las medias condicionales.

### 1. Variables de un cambio interior

Usamos [83]–[84] con $\eta$ como en [84, (7)], una lista de $D\le H^{1/100}$ pares y los dominios de [83, (7)]. Condicionemos en las dos bandas exteriores, con los perfiles $F_i,G_i$, los valores $b_i$ y los conjuntos $E_i$ de [84, §1]. Sea $T$ uno de $\widetilde Q_{n,d},B_{n,d}$ independiente de estos datos, en el cuadrado $I^2$. Pongamos
$$
 \begin{split}
     X_i(T)&=\max_{u,v\in I}\{F_i(u)+T(u,v)+G_i(v)\},\\
     Z_i(T)&=(X_i(T)-b_i)/s_d .
 \end{split}                                                       \tag{1}
$$
Usaremos $\mathbb E_Q,\Pr_Q$ y $\mathbb E_B,\Pr_B$ para los promedios y probabilidades condicionales con la opción real y la browniana. Para cualquier dato exterior,
$$
                     |\mathbb E_Q Z_i-\mathbb E_B Z_i|
                                                   \le H^{-200}.  \tag{2}
$$
En efecto $|I|/w_d=2 L^{40}(m/d)^{2/3}\le H^2$. Se aplica [83, (2)] al par de perfiles correspondientes a $i$, dividiendo por $s_d$ y mandando el umbral a $-\infty$ en [29, (1)]. La sustracción de $b_i$ es idéntica en ambos casos.

Probaremos que en un evento $\mathcal O$ de los datos exteriores con excepción arbitraria, para ambas opciones
$$
        \Pr_T\{\max_i|Z_i|>L^4\}=O_A(H^{-A})\quad(A>0),           \tag{3}
$$
donde $\Pr_T$ designa la probabilidad en la franja interior. Además, en $\mathcal O\cap\mathcal C$ con $\mathcal C$ de [84, (1)], se tiene
$$
    \sup_{t\in\mathbb R^D}
       |\Pr_Q\{Z_i\le t_i\ \forall i\}
                   -\Pr_B\{Z_i\le t_i\ \forall i\}|\le H^{-80}. \tag{4}
$$
Las excepciones en (3) se pagan bajo las leyes originales de la franja central, sin condicionar en un máximo obtenido al componerla con el exterior.

### 2. Incrementos en la escala de la pieza

Tomamos para $\mathcal O$ el evento
$$
     |F_i(u)-F_i(v)|\le C Ls_d
         \qquad(i\le D,\ u,v\in I,\ |u-v|\le w_d).               \tag{5}
$$
Para verlo, sea $v_0$ el desplazamiento del corte antes de las últimas $d$ filas de una trayectoria óptima de $F_i(v)$. La pendiente de la banda entera es comparable. Por [74, (4)] y [83, (6)],
$$
       |v_0-v|\le C L^{1/2}w_d+2 L^{40}w_m\,d/n
                                       \le C'L^{1/2}w_d.
$$
Se usó $L^{40}H^{-1/3+1/32}=o(1)$. La diferencia entre las dos terminaciones desde $v_0$ hacia $v,u$ es $\le C Ls_d$ por [74, (1)–(2)] en la misma tangente, pues $L^{1/2}d^{-1/3}=o(1)$ y ambas pérdidas cuadráticas están acotadas por $C Ls_d$. Al conservar el prefijo esto acota $F_i(v)-F_i(u)$ por arriba. Se intercambian los puntos para el otro sentido. Todo el argumento usa sólo las filas del prefijo y estimaciones simultáneas. Se obtiene (5) salvo excepción arbitraria.

En $\mathcal O$, si $F_*$ es cualquier función continua que en cada celda $J$ tiene los incrementos de un $F_i$ fijo en esa celda, entonces para $F=F_*$ o cualquier $F_i$ se tiene
$$
        |F(u)-F(v)|\le C' L s_d(1+|u-v|/w_d).                    \tag{6}
$$
Basta subdividir primero en intervalos de longitud $\le w_d$. Cada uno toca en longitud positiva a lo sumo dos celdas, pues el único posible resto corto es terminal. Los extremos comunes se pueden usar desde ambos lados por continuidad.

Para cada opción de $T$, salvo excepción arbitraria **sólo de esa pieza**, simultáneamente en $I^2$,
$$
   T(u,v)/s_d\le C L-c(|u-v|/w_d)^2,\qquad T(v,v)/s_d\ge-C L . \tag{7}
$$
Esto es [74, (1)–(2)] en duraciones comparables y con piso inactivo. El cuadrado es válido en todo el dominio pues $|I|=o(d\lambda)$, y la ley del acierto es independiente de las dos bandas exteriores.

En el acierto de (7) y $\mathcal O$, consideremos para cada $i$ y $F$ como en (6)
$$
            Y_i(F,T)=\max_{u,v\in I}
      \{F_i(v)+G_i(v)+F(u)-F(v)+T(u,v)\}.
$$
La prueba sobre la diagonal en un maximizador de $b_i$ da $Y_i\ge b_i-C Ls_d$. Con $z=|u-v|/w_d$ el aumento sobre $F_i(v)+G_i(v)$ en unidades $s_d$ es a lo sumo
$$
                      C' L(1+z)+C L-cz^2.
$$
Su máximo es $\le C'' L^2$ y para $z>L^3$ es menor que $-C L$ al crecer $H$. Así $|Y_i-b_i|\le L^4s_d$ y todo maximizador tiene $v\in E_i$ y $|u-v|\le a_0=L^3 w_d$. Con $F=F_i$ tenemos $Y_i=X_i$. Esto prueba (3).

### 3. Un solo perfil por la izquierda

Fijados los datos exteriores en $\mathcal O\cap\mathcal C$, formemos $F_*$ desde la punta izquierda de $I$ tomando allí valor cero y copiando en cada celda los incrementos del $F_j$ de menor índice marcado, o los de $F_1$ si la celda carece de marcas. Se fija por continuidad el valor en cada extremo común. Esta elección es medible. Para cada $i$, si $v\in E_i$ y $|u-v|\le a_0$, todas las celdas que corta el segmento de $u$ a $v$ tienen la marca de $i$. En efecto $v$ pertenece a cada ampliación. Sumando incrementos y usando [84, (1)] se obtiene
$$
                     F_*(u)-F_*(v)=F_i(u)-F_i(v).                \tag{8}
$$
Los máximos $Y_i(F_*,T)$ y $Y_i(F_i,T)$ se realizan en este mismo dominio restringido cuando se cumple (7). Así coinciden, sin imponer que los puntos que maximizan se conozcan al fijar los incrementos de $F_*$.

Para $t\in\mathbb R^D$ sea
$$
     G^t(v)=\max_{1\le i\le D}
                   \{G_i(v)+F_i(v)-F_*(v)-b_i-s_d t_i\}.
$$
Es semicontinuo superior con máximo real. Por (8), en el acierto de (7) se tiene, para todos los umbrales a la vez,
$$
         \max_i\{Z_i(T)-t_i\}
                       =s_d^{-1}(F_*\star T\star G^t).            \tag{9}
$$
En efecto el máximo en $i$ en el lado derecho se puede tomar por fuera de los de $u,v$. Para cada $i$ queda exactamente $(Y_i(F_*,T)-b_i)/s_d-t_i$.

Para ver (4) comparamos primero las probabilidades de que el lado derecho de (9) sea $\le0$ bajo las leyes completas de cada $T$. Con los perfiles exteriores fijos, por [83, (2)] las esperanzas de la parte positiva sobre cualquier umbral difieren a lo sumo en $H^{-200}$. Por [63, (1)] bajo la ley browniana el escalar tiene densidad acotada por $C H^4$. Aquí ambos intervalos tienen longitud $\le H^2$ en las unidades propias y todas las duraciones relativas están en $[1/2,2]$ con margen. Si $a>0$, la función $((x)_+-(x-a)_+)/a$ está entre los indicadores de $x>a$ y $x>0$. Usando ésta y la trasladada en $-a$ se obtiene una diferencia absoluta de probabilidades a lo sumo
$$
                            2H^{-200}/a+C H^4 a .
$$
Tomamos $a=H^{-100}$ y pagamos en cada ley la excepción de (7). Esto da (4), incluida la posibilidad de átomos en la ley real. La comparación de la derecha de (9) se hizo con los datos exteriores fijados, sin seleccionar la ley central según el acierto de (7).

### 4. Momentos mixtos recortados

Sea $\chi(z)=(-L^4)\vee (z\wedge L^4)$. Para $1\le l\le3$, con índices que pueden repetirse, en $\mathcal O\cap\mathcal C$ vale
$$
 \left|\mathbb E_Q\prod_{j=1}^l\chi(Z_{i_j})
                 -\mathbb E_B\prod_{j=1}^l\chi(Z_{i_j})\right|
                                         \le C L^{4l}H^{-80}.     \tag{10}
$$
En efecto $\chi(z)=L^4-\int_{-L^4}^{L^4}{\bf1}_{z\le t}\,dt$. En cada producto de indicadores, si hay repeticiones se usa el menor umbral para el mismo índice, y los índices ausentes se incorporan con umbral tendiente a $+\infty$. Expandir e integrar (4) da (10) con constante independiente de $D$. Al retirar recortes en esperanzas no condicionadas, en $\mathcal O$ se puede pagar la excepción de (3) por los momentos polinómicos de [83, §1]. En el término lineal es mejor usar directamente (2), que sigue disponible cuando $\mathcal C$ falla.

---

<a id="capitulo-86"></a>

## [86] Acoplamiento uniforme de una franja en sus dos argumentos

Pasamos de las comparaciones escalares a la ley conjunta en una malla y después a la norma uniforme en una ventana creciente. El paso decisivo será aprovechar [85, (2)] también en el evento complementario de [84, (1)]. Su costo se multiplica por una varianza local en la estimación de los términos de orden al menos dos.

### 1. Resultado

Sea $\nu\ge1$ fijo, $0.95\ell\le\lambda\le1.05\ell$ y sea $m\to\infty$ entero con $m\le\ell^\nu$. Usemos $H=m^\omega$, $L=H^\eta$ de [83, (1)] con [84, (7)], ahora incluso si $m<\ell^{1/100}$. Denotemos en las unidades propias
$$
          Q_m(x,y)=\widetilde Q_{0,m}(w_m x,w_m y)/s_m.
$$
Tomamos las visitas completas o bien el libre de Poisson, con sus respectivos centros de [83, §1]. Existe un acoplamiento de los relojes y los movimientos de las filas, con las leyes producto originales en cada familia, tal que
$$
       \mathbb E\sup_{|x|,|y|\le L}|Q_m(x,y)-P_m(x,y)|
                                                   \le C H^{-1/1000}. \tag{1}
$$
Se lo puede prolongar por una hoja de Airy $\mathcal S$ de [28, (2)] tal que
$$
          \Pr\{P_m\ne\mathcal S\ \text{en }[-L,L]^2\}
                                                    \le C H^{-200}. \tag{2}
$$
En particular la probabilidad de error uniforme mayor que $H^{-1/2000}$ entre $Q_m$ y la hoja es $\le C H^{-1/2000}$. Se puede exigir esta conclusión en probabilidad también para la versión sin piso, y, cuando se tomaron visitas, para todas las alturas de OSBD en las $m$ columnas con $S\le G\le F$ de [59], con los centros de visitas y las mismas puntas. Se permiten las dos convenciones de marcas y perturbaciones de los tiempos de módulo $\le B\log(2+\ell)$, con $B$ fijo, conservando el centrado original. Se pueden elegir con los relojes. La ley de la hoja es única como marginal, sin especificar unicidad de su acoplamiento.

La estimación (1) trata la franja **completa**, como proceso en sus dos puntas. En (2) la igualdad se refiere exclusivamente al núcleo browniano y a la hoja. Las cotas no se aplican a la ley de las alturas originales en variación total.

### 2. Pruebas suaves de una lista de puntas

Supongamos primero $m\ge\ell^{1/100}$. Para cualesquiera $1\le D\le H^{1/100}$ y $(x_i,y_i)\in[-Lw_m,Lw_m]^2$ deterministas, escribamos $\mathbf Q,\mathbf B$ para las listas de valores $\widetilde Q_{0,m}(x_i,y_i)/s_m$ y $B_{0,m}(x_i,y_i)/s_m$. Para $f:\mathbb R^D\to\mathbb R$ de Lipschitz uno en la norma del máximo afirmamos
$$
                  |\mathbb E f(\mathbf Q)-\mathbb E f(\mathbf B)|
                                             \le C H^{-1/1000}.  \tag{3}
$$
Podemos tomar $f(0)=0$. Con $\zeta=H^{-1/1000}$ suavicemos $f$ por convolución con el producto de $D$ copias de una misma densidad suave soportada en $[-\zeta,\zeta]$, obtenida por cambio de escala de una fija. Llamemos $f_0$ al resultado. Tiene la misma cota de Lipschitz, $\|f_0-f\|_\infty\le\zeta$ y para $1\le l\le4$
$$
       \sup_{i_1,\ldots,i_l}\|\partial_{i_1}\cdots\partial_{i_l}
                                   f_0\|_\infty\le C_l\zeta^{1-l}.
$$
Se pasan $l-1$ derivadas a los factores correspondientes del producto, pagando sus normas en $L^1$, y se usa la cota de Lipschitz para el último cociente incremental. Las constantes son independientes de $D$, también para índices repetidos. El suavizado se paga una vez, después de sumar las sustituciones.

### 3. Taylor en cada cambio

Usamos la cadena de [83, §3] y tomamos $f_0$ de las listas de valores divididos por $s_m$. Por (5) de esa nota los dos pasos extremos cuestan en conjunto $\le C L^4H^{-1/96}$. En un paso interior se puede usar [85, (1)] en cada opción pagando $O_A(H^{-A})$ en esperanza por la localización de [83, §3] y las cotas de momentos de [83, §1]. La lista en esta representación es
$$
               \mathbf b+\alpha\mathbf Z,\qquad
   \mathbf b=(b_i/s_m)_{i=1}^D,\qquad
            \alpha=s_d/s_m\le C H^{-1/3}.
$$
La base $\mathbf b$ es la misma para ambas opciones al fijar las bandas exteriores. Desarrollamos $f_0$ hasta orden tres en esa base. La diferencia de esperanzas del término lineal cuesta
$$
                          \le C D\alpha H^{-200}                  \tag{4}
$$
por [85, (2)], sin excepción de los datos exteriores.

Para los términos de grados $l=2,3$, se puede imponer $\mathcal O$ y reemplazar cada $Z_i$ por su recorte a $[-L^4,L^4]$, a costo de potencia arbitraria en las esperanzas totales. En efecto $\mathcal O$ falla con probabilidad de potencia arbitraria, y en $\mathcal O$ el fallo del recorte tiene esa misma cota por [85, (3)]. Los momentos de $\|\mathbf Z\|_\infty$ están acotados por potencias fijas de $H$ por [83, §1], y los factores de derivación y de sumación también. En $\mathcal O\cap\mathcal C$ se aplica [85, (10)] y en $\mathcal O\setminus\mathcal C$ se usa $L^{4l}$ en cada ley. Los coeficientes de Taylor son medibles en las dos bandas exteriores. Por [84, (1)] el costo de la diferencia de esperanzas de cada grado es entonces, salvo el error de potencia arbitraria,
$$
          \le C_l\zeta^{1-l}D^l\alpha^l L^{4l}
                          (H^{-80}+D H^{-1/2+1/100}).            \tag{5}
$$
La parte de orden cuatro en cada ley se paga en valor absoluto por
$$
          C\zeta^{-3}D^4\alpha^4 L^{16}+O_A(H^{-A}) .            \tag{6}
$$
Aquí se usa Taylor unidimensional en el segmento en dirección $\mathbf Z$ y el mismo control del fallo. No se requiere comparar las leyes condicionales de los puntos de máximo.

Se suma (4)–(6) a lo sumo $H$ veces. El exponente máximo de $H$ de (5) ya sumado es, para $l=2$,
$$
          1+1/1000+3/100-2/3+8\eta-1/2+1/100<-1/10 ,
$$
y para $l=3$ se agrega $1/1000+1/100-1/3+4\eta<0$. El exponente de (6) sumado es $1+3/1000+4/100-4/3+16\eta<-1/4$. Los pasos extremos cuestan $O(H^{-1/1000})$. Al volver a $f$ se obtiene (3). En esta cuenta, multiplicar directamente la probabilidad de falla de $\mathcal C$ por el tamaño de la fluctuación de la franja no habría alcanzado. El término lineal se estimó por separado aun para las configuraciones que bifurcan.

### 4. Del vector a la norma uniforme

Tomemos en $[-L,L]^2$ el producto de dos mallas deterministas que incluyan los extremos y tengan paso a lo sumo $H^{-3/1000}$ y cardinales por eje a lo sumo $2+2L H^{3/1000}$. El número total de puntos es $\le H^{1/100}$ para $m$ grande. Usamos (3) en estos pares tras multiplicar los argumentos por $w_m$. Por dualidad de Kantoróvich–Rubinstein para $W_1$ con la norma del máximo, existe un acoplamiento de los dos vectores con esperanza de su distancia $\le C H^{-1/1000}$. Ambos tienen primer momento finito. Se realiza la ley conjunta en las familias completas de filas por desintegración de cada una dada su vector. Son espacios de Borel estándar de medidas puntuales localmente finitas o de trayectorias continuas, y las evaluaciones son medibles.

Para cada marginal pura usemos [83, (3)] con $n=m$ y
$$
                  d_0=\lceil m H^{-9/2000}\rceil .
$$
Se cumple $d_0\ge\ell^{1/1000}$, $w_{d_0}\ge H^{-3/1000} w_m$ y $s_{d_0}/s_m\le C H^{-3/2000}$. Moviendo una punta por vez y usando (3) de esa nota en los dos sentidos, la diferencia entre el valor en cualquier par y en el vecino de malla es en las unidades propias $\le C L^2 H^{-3/2000}$ salvo fallo de potencia arbitraria, con piso inactivo por [74, (2)]. La misma cota vale en esperanza por los momentos polinómicos. Estos sucesos se imponen separadamente en cada marginal del acoplamiento. La norma uniforme es medible, por ejemplo usando semicontinuidad superior para el máximo de la diferencia real menos continua y una lista densa para su ínfimo. El máximo sobre los hipógrafos es medible como en [29, §1]. Por desigualdad triangular se obtiene (1) para $m\ge\ell^{1/100}$.

Si $m<\ell^{1/100}$ usamos directamente [71, (4)–(5)] en la ventana, cuyas duraciones son comparables a $m\lambda$ para $m$ suficientemente grande. En [60, (1)] con los parámetros originales de [55] se tiene $m<m_0$, $A_m=a,B_m=b$ y $\widetilde e_m\le C\ell^{-3/2000}$. Por tanto el costo esperado uniforme en las unidades propias, incluyendo el cambio determinista del centro en las visitas, es
$$
  \le C\ell^{-1/2}\big(m^{2/3}\log^{11}(2+\ell)
                      +m^{5/3}\log(2+\ell)\big)
                  +C(1+L)\ell^{-3/2000}.
$$
La cota es $O(H^{-1/1000})$ por $H=m^\omega$ y (1) de [83]. Los fallos se pagan ahora con momentos polinómicos y potencias arbitrarias en $\ell$. En el libre no hay costo de cambio del centro.

Finalmente [82, (1)] da (2) por acoplamiento maximal en el espacio de funciones continuas del cuadrado y prolongación condicional. Se conserva el acoplamiento anterior al usar la ley condicional de la hoja dado el núcleo browniano restringido. Aquí $L\le m^p$ y $m^{-20p}\le H^{-200}$. La acotación en probabilidad de §1 se sigue por Markov. Para la transferencia gráfica de las visitas a OSBD se usa [61, (1)] simultáneamente en una ventana de grado polinómico en $\ell$, ampliando por ambos extremos para cubrir las perturbaciones. El costo normalizado es $\le C_A\log(2+\ell)/s_m=o(H^{-1/2000})$ salvo excepción arbitraria en $\ell$. Se puede tomar la mitad del umbral al aplicar Markov. El acierto gráfico no depende del perfil ni del par seleccionado y cubre también la viabilidad. Para una familia de selecciones sin hipótesis conjuntas de medibilidad, la cota se entiende mediante un mismo evento medible que las cubre a todas.

---

<a id="capitulo-87"></a>

## [87] Tasa uniforme del campo en un dominio creciente

Componemos [86] en una partición común de las filas para acoplar el campo de cuatro argumentos. En particular dos consultas con filas compartidas usan la misma realización en la intersección. Se obtendrá también un margen al acercarse a la diagonal temporal. Este camino al límite no usa la caracterización de operadores de [58, §3].

### 1. Enunciados y parámetros

Sean $\nu\ge1$ fijo, $K\to\infty$ real y $K\le\ell^\nu$. Usamos los centros y escalas de [58, (1)] y [59, (1)], incluyendo la columna adicional en OSBD. Fijemos $B_0<\infty$. Para la estimación con tasa en [59, (1)] suponemos
$$
       |\tau/w_K-1|+|\sigma/s_K-1|\le B_0\ell^{-1/2},\qquad
         w_K=2\ell K^{2/3},\qquad s_K=\sqrt\ell K^{1/3}.
$$
Esto incluye la elección exacta de las dos unidades y las correcciones con $\beta=1+\ell^{-1/2}$ de [59, §1]. En las cajas de OSBD se permite desplazar los dos tiempos físicos en cantidades de módulo $\le B_0\log(2+\ell)$, con cualquiera de las inclusiones de marcas en las puntas, dejando intacto el centro original. Escribimos $B^G_r$ para estas versiones y $r$ para la elección de extremos. Se admiten selecciones según los relojes.

Para $R\ge1$ pongamos
$$
               \mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}.
$$
Hay $\epsilon>0$ según $\nu$ tal que con $R=K^\epsilon$ existe un acoplamiento de todos los relojes con un directed landscape $\mathcal L$ en el que, con probabilidad al menos $1-C_{\nu,B_0}R^{-100}$, se cumple
$$
 \sup_{z\in\mathcal D_R}
     \max\left\{|\mathcal H_{\ell,K}(z)-\mathcal L(z)|,\
            \sup_{r,\ S\le G\le F}|B^G_r(z)-\mathcal L(z)|\right\}
                                                   \le R^{-4}.   \tag{1}
$$
Las cajas de (1) son finitas en el acierto sin usar pisos. El primer campo es el de visitas completas de [58, (1)], con sus tiempos nominales y sus filas $(i,j]$. El segundo usa las columnas $i,\ldots,j$ y los tiempos físicos $Ts+\tau x,Tt+\tau y$ antes de las perturbaciones, $T=K\ell$. Los dos redondeos de [59, §2] están incluidos si se aumenta $B_0$ a uno. Para cualquier sucesión se puede usar el mismo paisaje en todos los índices. No se prescribe independencia entre índices distintos de la sucesión.

En particular, para $K=T^{a+o(1)}$ y $0<a<1$ fijo, el error uniforme y su probabilidad de exceso en (1) decrecen con potencias de $T$, en un dominio creciente que agota $\{s<t\}$. Aquí se obtiene una potencia de existencia. En escalas sólo equivalentes a $w_K,s_K$ se conserva la convergencia de [59], sin afirmar esa misma velocidad.

Tomemos $\nu'=3\nu+3$, y $\omega,\eta$ como en [83, (1)] y [84, (7)] para $\nu'$ en vez de $\nu$. Fijamos
$$
   \epsilon=\omega\eta/10^4,\qquad R=K^\epsilon,\qquad
    q=\lfloor K R^{-20}\rfloor,\qquad \Delta=q/K.                 \tag{2}
$$
En particular $q\ge K^{0.99}$ y $\Delta\in[R^{-20}/2,R^{-20}]$ para $K$ grande. En la prueba una excepción arbitraria costará $O_A(R^{-A})$ para cada $A>0$. Usaremos $R^{1000}=o(K^{1/10})$ y $R^{1000}=o(\ell^{1/10})$, que se siguen de $\epsilon$ y de $K\le\ell^\nu$.

### 2. Elección de un campo intermedio

Para $i<j$ enteros, sea
$$
 V(i,x;j,y)=C_{i,j-i}(w_K x,w_K y)/s_K
$$
con parámetro $\lambda=\ell$ y sin piso en la notación de [83, §1]. Usaremos los índices $|i|,|j|\le 5KR$. Si $K\ge\ell^{1/100}$ tomamos las visitas completas, de manera que $\mathcal H_{\ell,K}(x,s;y,t)=V(\lfloor Ks\rfloor,x;\lfloor Kt\rfloor,y)$. Si $K<\ell^{1/100}$ tomamos la referencia browniana con su propia tangente, en una única familia de movimientos. En ese caso podemos añadir los relojes de modo que, salvo excepción arbitraria,
$$
 \sup_{\substack{|i|,|j|\le 5KR,\ j-i\ge K/(5R)\\ |x|,|y|\le4R}}
   \left|\frac{Q_{i,j-i}(w_K x,w_K y)}{s_K}
                               -V(i,x;j,y)\right|\le R^{-10}.     \tag{3}
$$
Aquí $Q$ son las visitas completas sin piso y con la tangente de $g$. En efecto, para $d=j-i$ en este rango las duraciones son comparables a $d\ell$ por $R^2 K^{-1/3}=o(1)$ y $d\le10KR<\ell^{1/50}$ para $\ell$ grande. Aplicamos [71, (5)] a la ventana abarcadora entera y [60, (1)] con los parámetros originales de [55]. El costo en unidades $s_K$ es a lo sumo
$$
 C_A R^{1/3}
 \left[\ell^{-1/2}\big((10KR)^{2/3}\log^{11}(2+\ell)
                      +(10KR)^{5/3}\log(2+\ell)\big)
        + (1+C R^{5/3})\ell^{-3/2000}\right] =o(R^{-10}).
$$
Se usó $R w_K/w_d\le C R^{5/3}$. La excepción en $\ell$ se puede pedir de potencia arbitraria. En este régimen se podrá realizar (3) condicionalmente a los movimientos empleados para $V$, usando la ley condicional de los relojes en el acoplamiento de [71]. Así se mantienen sus marginales y la probabilidad indicada sin interferir en la construcción que sigue.

Para ambos campos $V$ usaremos [74, (1)–(4)] con pérdida $R$ en (1)–(2) y $R^{1/2}$ en (4), para los grados de ventana necesarios y con umbral de subbanda en (4) a lo sumo $q$. En el régimen de visitas sirven los parámetros $\kappa=1/1000$ y $\eta_0=\epsilon/200$, pues $K\ge\ell^{1/100}$. El grado $\nu'$ cubre filas y tiempos, aumentando el grado de ventana si hace falta. En el régimen browniano se puede aplicar [74] con parámetro de tamaño y pendiente nominal ambos iguales a $K$, $\kappa=1/1000$ y $\eta_0=\epsilon/2$. En efecto multiplicar todos los tiempos físicos por $K/\ell$ y reescalar los incrementos de los movimientos por $\sqrt{K/\ell}$ deja invariantes las leyes conjuntas de las variables normalizadas, con las unidades y tangente correspondientes. La deriva uno se cancela exactamente. En estas nuevas coordenadas la ventana es polinómica en $K$ y $q\ge K^{1/1000}$. Las cotas geométricas se traducen de vuelta con el mismo factor en todos los tiempos. En ambos regímenes se tienen las estimaciones simultáneas salvo excepción arbitraria.

### 3. Una misma partición para todos los rectángulos

Tomemos los bloques consecutivos de $q$ filas entre múltiplos enteros de $q$ cubriendo $[-4KR,4KR]$, incluidos los dos que pueden sobresalir. Hay $\le C R^{21}$ bloques y están dentro de $[-5KR,5KR]$. Para cada uno, de niveles $i,i+q$, usamos de un mismo paisaje la hoja
$$
     S_i(u,v)=\Delta^{-1/3}\mathcal L(\Delta^{2/3}u,i/K;\
                              \Delta^{2/3}v,(i+q)/K).
$$
Por [DOV, Def. 1.4](https://arxiv.org/pdf/1812.00309v7#page=5) estas hojas son independientes, todas con ley $\mathcal S$. En el caso de visitas se aplica el acoplamiento de [86, §1] a cada bloque. En el caso browniano sólo necesitamos [82, (1)] por acoplamiento maximal y prolongación condicional a los movimientos. En cada caso se realizan las filas del bloque según su ley condicional dada $S_i$, con aleatoriedad auxiliar independiente entre bloques, y el resto de las filas con su ley producto independiente. Se usa la hoja entera como variable condicionante, prolongándola primero desde la ventana por su ley condicional usual si se había acoplado sólo la restricción. La construcción preserva la independencia original entre grupos de filas, pues las $S_i$ son independientes. Se agrega (3) en el caso que corresponde. En las visitas se retiran los pisos en las ventanas por [74, (2)].

Tenemos, simultáneamente para todos estos bloques, salvo fallo $O(R^{-100})$,
$$
 \sup_{|x|,|y|\le R^4}
   |V(i,x;i+q,y)-\mathcal L(x,i/K;y,(i+q)/K)|\le R^{-1000}.    \tag{4}
$$
En efecto $R^4\Delta^{-2/3}\le q^{\omega\eta}$ y $q^{-\omega/2000}\le R^{-2000}$ por (2) y $\eta<10^{-8}$. El factor $\Delta^{1/3}$ al volver a las unidades del campo sólo disminuye el error. Se pueden unir los fallos de [86] para todos los bloques. En las ventanas usadas para retirar pisos las duraciones son comparables a $q\ell$, pues $R^4 w_K=o(q\ell)$.

Para componer (4), consideremos pares $i,j$ en esa malla con $|i|,|j|\le 4KR$, $j-i\ge K/(5R)$ y $|x|,|y|\le4R$. Todos los cortes óptimos en los niveles intermedios de la malla de una trayectoria que realiza $V(i,x;j,y)$ caen en $[-R^4,R^4]$ en las coordenadas de (4), salvo excepción arbitraria. En efecto la pendiente total es comparable a la nominal. En un corte a distancia $d'$ en filas desde el primer extremo se tiene $d'\ge q$. El desplazamiento interpolado tiene módulo a lo sumo $4R$, y el error es a lo sumo $C R^{1/2}(d'/K)^{2/3}\le C'R^{7/6}$ por [74, (4)] con las convenciones de §2. La trayectoria es viable por [74, (2)]. El principio de composición de la ley pura da así el valor exacto al maximizar en todos los desplazamientos de malla restringidos a $[-R^4,R^4]$. Cualquier lista de estos desplazamientos es temporalmente admisible.
Para $\mathcal L$ se puede hacer la misma restricción con excepción arbitraria. Precisamos los detalles para todas las puntas de módulo a lo sumo $4R$ de la composición. Por [DOV, Def. 10.1, III](https://arxiv.org/pdf/1812.00309v7#page=54) se tiene la composición por máximo simultáneamente en cada corte. Por §6, con $p=(x,s;y,s+h)$ y norma euclídea,
$$
 |\mathcal L(p)+(x-y)^2/h|
       \le C_* h^{1/3}
       \log^{4/3}\!\left(\frac{2(\|p\|+2)}h\right)
                          \log^{2/3}(\|p\|+2) .                  \tag{5}
$$
Se puede pedir $C_*\le R$ con excepción arbitraria por la cola exponencial en la potencia $3/2$. Para las puntas originales de la composición, de módulo $\le4R$ y separación temporal $\ge1/(5R)$, el valor es por lo menos $-C R^3$. Si en un corte intermedio se usa una posición $z$ con $|z|\ge R^4$, la suma a través de ella es a lo sumo
$$
                   -c z^2/R+C R^{4/3}\log^2(2+|z|).
$$
Para esta cota basta $h\le8R$ en cada una de las dos piezas y, cuando $h<1$, que $h^{1/3}|\log h|^{4/3}$ esté acotado. La última expresión es menor que $-C R^3$ uniformemente para $R$ grande. Al iterar la composición, cualquier lista óptima debe dar en cada corte un óptimo entre los dos extremos originales, por la desigualdad de composición para las demás piezas. Hay al menos una lista óptima por iteración de los máximos. Queda probada la restricción.

Se comparan por tanto las dos maximizaciones en el mismo producto de intervalos. Los centros de $V$ se suman exactamente y no se cambia de ley dentro de $V$. Por (4) y el número de bloques obtenemos
$$
          |V(i,x;j,y)-\mathcal L(x,i/K;y,j/K)|\le R^{-900}       \tag{6}
$$
simultáneamente para los pares de malla especificados, al crecer $K$.

### 4. Extremos arbitrarios y ambos redondeos

Consideremos ahora índices enteros $i<j$ cualesquiera, $|i|,|j|\le 3KR$, $j-i\ge K/(3R)$ y $|x|,|y|\le3R$. Sea $i^-$ el mayor múltiplo de $q$ a lo sumo $i-q$, e $i^+$ el menor múltiplo de $q$ al menos $i+q$. Análogamente definimos $j^-,j^+$. Los cuatro enlaces en los dos extremos se toman conservando la misma posición espacial en unidades del campo en cada uno de ellos. Tienen entre $q$ y $2q$ filas y pendiente nominal exacta. Por [74, (2)] su valor en $V$ es al menos $-C R\Delta^{1/3}$. La concatenación con los centros aditivos da
$$
 \begin{split}
 V(i^+,x;j^-,y)-2C R\Delta^{1/3}
                &\le V(i,x;j,y)\\
                &\le V(i^-,x;j^+,y)+2C R\Delta^{1/3}.
 \end{split}                                                       \tag{7}
$$
En efecto se prolonga una trayectoria interior para la primera cota y la consultada para la segunda. Los pares de malla satisfacen las restricciones de (6) para $K$ grande. No se introduce ningún intervalo de tiempo nulo.

Usamos el módulo simultáneo de §6 con radio $4R$ y separación temporal mínima $1/(5R)$. Para pares $p,p'$ de ese dominio con distancias $\xi$ entre coordenadas espaciales y $\rho$ entre coordenadas temporales, si $\rho\le C\Delta$ y $\xi\le C\Delta$ con $C$ fijo, tenemos
$$
 \begin{split}
  |\mathcal L(p)-\mathcal L(p')|
    &\le C'R\left(\rho^{1/3}\log^{2/3}(1/\rho)
                 +\xi^{1/2}\log^{1/2}(16R/\xi)\right)\\
    &\quad+C'(R^4\rho+R^2\xi)=o(R^{-5}).
 \end{split}                                                       \tag{8}
$$
Se entienden por continuidad los términos de distancia cero. Se acota la constante aleatoria de §6 por $R$ con excepción arbitraria. El segundo renglón usa las derivadas de la parábola en el dominio convexo. El término de tiempo lleva $R\Delta^{1/3}\log^{2/3}(1/\Delta)=o(R^{-5})$.

Por (3), (6)–(8) se obtiene en los índices y posiciones del comienzo de §4
$$
  \left|\frac{Q_{i,j-i}(w_K x,w_K y)}{s_K}
                    -\mathcal L(x,i/K;y,j/K)\right|
                                             \le C R^{-5}.       \tag{9}
$$
Aquí se usa siempre la ley de visitas sin piso. Para el primer campo de (1), $i=\lfloor Ks\rfloor,j=\lfloor Kt\rfloor$ y otra aplicación de (8) paga el redondeo.
Para el segundo, con los mismos $i,j$ y tiempos sin perturbar $u=Ts+\tau x,\ v=Tt+\tau y$, tomamos los niveles $i-1,j$ y las coordenadas
$$
                    x'=(u-(i-1)\ell)/w_K,\qquad
                    y'=(v-j\ell)/w_K .
$$
La distancia temporal a las puntas originales es $O(1/K)$ y la espacial es $\le C(K^{-2/3}+R\ell^{-1/2})$, ambas $o(\Delta)$. Estas puntas caben en (9) y tienen duración comparable a $(j-i+1)\ell$. Por [61, (1)] simultáneamente en toda la ventana polinómica, la diferencia en crudo entre la altura de OSBD de cualquiera de las cajas y las visitas en $[u,v]$ es $\le C_A\log(2+\ell)$ salvo excepción arbitraria. Se aplica allí la estimación entre un intervalo exterior que engloba todas las perturbaciones y uno interior a todas ellas, aumentando la constante del ancho. Para el centro de [59, (1)] se tiene exactamente
$$
  c_\ell(j-i+1)+b_\ell(v-u)-\chi(z)
                          = c_\ell(j-i+1-K(t-s)).
$$
El lado derecho dividido por $s_K$ es $O(K^{-1/3})$ por [57, (2)]. En el acierto de (5) el paisaje en las puntas usadas tiene norma $\le C R^3$, de modo que el costo de pasar al divisor $\sigma$ es $O_{B_0}(R^3\ell^{-1/2})$ además de un factor acotado en los otros errores. Sumando (8)–(9) y estos términos, el error total es $o(R^{-4})$ por (2). Se obtiene (1) con la probabilidad anunciada.

### 5. Sentido de la tasa

Como en [58, §5] se pueden tomar los supremos en la compleción de la ley. Para las elecciones de perfil basta semilla y plano en cada intervalo y para las perturbaciones sirven los dos intervalos de [61, (1)]. Todos los eventos anteriores son simultáneos o admiten mayorantes medibles del fallo. Para una sucesión, se toma un mismo paisaje y se realizan las demás variables en cada índice según su ley condicional dado éste. La construcción da (1) con las mismas probabilidades marginales. El acoplamiento casi seguro cualitativo de [60, §2] es una afirmación separada.

En cada compacto fijo $\mathcal D\subset\{s<t\}$ y para $1\le p<\infty$, se sigue además en este acoplamiento
$$
 \left\|\sup_{z\in\mathcal D}\sup_{r,\ S\le G\le F}
      |B^G_{+,r}(z)-\mathcal L(z)|\right\|_{L^p}
                       \le C_{\mathcal D,p,\nu,B_0}
                                         (R^{-4}+R^{-50/p}).   \tag{10}
$$
Se toma piso cero antes del centrado, como en [60, §3]. En el acierto construido las visitas interiores de [61, (1)] son viables y la altura cruda es positiva. En el fallo basta Hölder con los momentos de orden $2p$ uniformes de las normas. Para el paisaje sirven (5) y su cola. Para los perfiles sin perturbación es [60, §3], y el cambio por todas las perturbaciones con piso cuesta en $L^{2p}$ a lo sumo $C_A\log(2+\ell)/s_K$ más una potencia arbitraria de $\ell^{-1}$ por [61, (1)], pues las cuentas y el centro tienen momentos polinómicos en la ventana completa.

En las interpolaciones de [59, §6] de paso a lo sumo $R^{-20}$ entre vértices de las cuatro coordenadas, sobre cualquier compacto fijo se tiene la cota $2R^{-4}$ salvo fallo $O(R^{-100})$. Se aplica (1) en los vértices del compacto ampliado y (8) a la interpolación del paisaje. La cota en los vértices es simultánea para toda elección de los datos. Para una malla arbitraria de paso tendiente a cero basta el módulo de continuidad en el compacto ampliado para el resultado cualitativo.

### 6. Cotas simultáneas del paisaje

Damos una deducción de (5) y (8) desde las hojas, independiente del argumento de continuidad de [DOV, Prop. 10.5]. Se puede partir del objeto en tiempos diádicos de [DOV, Lema 10.3], construido por composición de hojas independientes mediante [DOV, Prop. 9.2]. Tiene continuidad espacial en todos esos pares de tiempos, leyes de hojas reescaladas e identidad de composición. Definamos, para $p=(x,s;y,t)$ y $h=t-s>0$,
$$
                J(p)=\mathcal L(p)+(x-y)^2/h.
$$
En tiempos fijos, como proceso en $y$ con $x$ fijo, $J$ tiene la ley de
$h^{1/3}(\mathcal A_1(v)+v^2)$ con $v=(y-x)/h^{2/3}$ por [DOV, Def. 1.2]. Para la otra punta se usa la inversión de [DOV, Lema 9.1]. Por [DOV, Teo. 2.3 y Lema 2.4] el cociente $|J(p)|/h^{1/3}$ tiene cola $\le Ce^{-c u^{3/2}}$ a nivel $u\ge1$. El módulo del incremento de $J$ al mover una punta espacial en una distancia $d>0$ tiene cola $\le Ce^{-c u^2}$ a nivel $u\sqrt d$, para todo $d$. El factor de escala se cancela en esta última estimación.

**Comparación en una recta.** Para una función afín $\phi$ pongamos $X_{ab}=J(\phi(a),a;\phi(b),b)$ con $a<b$. Si $a<b<c$, $d_1=b-a,d_2=c-b$, la composición da
$$
 X_{ac}-X_{ab}-X_{bc}
  =\sup_{z\in\mathbb R}
       \left(Y(z)-(d_1^{-1}+d_2^{-1})z^2\right)\ge0.             \tag{11}
$$
Aquí $Y(z)$ es la suma de los dos incrementos de $J$ al mover la posición común en $b$ de $\phi(b)$ a $\phi(b)+z$. El término lineal en $z$ se anula por la pendiente común. Para $d=d_1$ o $d_2$, el lado derecho dividido por $d^{1/3}$ está acotado por el supremo de $\widehat Y(w)-w^2$, con $\widehat Y(w)=d^{-1/3}Y(d^{2/3}w)$. Por unión, los incrementos de $\widehat Y$ a distancia $l>0$ tienen cola $\le Ce^{-c u^2}$ a nivel $u\sqrt l$. La oscilación en todo intervalo unitario fijo tiene la misma cota a nivel $u$ cambiando constantes. En efecto, se imponen umbrales $u(k+1)2^{-k/2}$ en los $2^k$ enlaces vecinos de paso $2^{-k}$ en cada nivel $k\ge0$. Sus fallos suman $\le C e^{-c'u^2}$ para $u\ge1$ y las cotas a lo largo de las aproximaciones a cada punto suman $O(u)$. Se usa continuidad espacial.

En cada intervalo $n\le |w|\le n+1$, $n\ge0$ entero, usamos esta oscilación y el incremento de $0$ a $\pm n$. Como $\widehat Y(0)=0$, para $m\ge1$
$$
 \Pr\left\{\sup_w(\widehat Y(w)-w^2)>m\right\}
   \le C\sum_{n\ge0}\exp\left(-c\frac{(m+n^2)^2}{1+n}\right)
   \le C'e^{-c' m^{3/2}},
$$
separando $n\le\sqrt m$ y $n>\sqrt m$. Por (11) y la cota de un punto, agregar un tramo de duración $d$ a cualquiera de los extremos de una recta cambia $X$ en módulo a lo sumo $u d^{1/3}$ salvo probabilidad $\le Ce^{-c u^{3/2}}$.

Dados $p,p'$ de tiempos diádicos, sea $\phi$ la recta por las dos puntas de $p'$. Sean $\rho$ la distancia euclídea de los pares de tiempos y $e=\|(x,y)-(\phi(s),\phi(t))\|_2$. Se mueven las puntas espaciales de $p$ a la recta y se amplía cada intervalo sobre ésta al menor intervalo que contiene a ambos. Cada tramo agregado tiene duración a lo sumo $\rho$, incluso si los intervalos son disjuntos. Por unión, para todo $u,v\ge1$,
$$
 \Pr\{|J(p)-J(p')|>u\rho^{1/3}+v e^{1/2}\}
       \le C e^{-c u^{3/2}}+C e^{-c v^2}.                       \tag{12}
$$
Se omiten los términos de distancia cero y su costo en probabilidad.

**Mallas.** Sean $b=2^j$, $j\ge1$, $\delta=2^{-n}$, $n\ge0$, $N=j+n$. En $[-2b,2b]^4$ hacemos los siguientes ensayos sólo para duraciones positivas. Hay una variable $M\ge1$ con $\Pr(M>m)\le Ce^{-c m^{3/2}}$ que da las tres cotas a la vez para todos los $j,n$.

1. En la malla de paso $\delta$, $|J(p)|\le M h^{1/3}N^{2/3}$.
2. En la misma malla, para pares a distancia máxima $\le4\delta$ y ambas duraciones $\ge b\delta^{1/3}$, la diferencia de $J$ en módulo es $\le M\delta^{1/3}N^{2/3}$.
3. En la malla de paso $\delta^2$, para pares con los mismos tiempos y distancia máxima $\le4\delta$, la diferencia de $J$ en módulo es $\le M\delta^{1/2}N^{1/2}$.

En el segundo ensayo $e\le C\delta(1+b/(b\delta^{1/3}))\le C'\delta^{2/3}$ y $\rho\le C\delta$. En el tercero $e\le C\delta$. Por las colas de un punto y (12), el fallo de cada ensayo individual con $m$ en vez de $M$ cuesta $\le Ce^{-c m^{3/2}N}$ para $m$ grande. A $j,n$ fijos hay $\le C(b/\delta^2)^8\le C2^{16N}$ ensayos. La unión para todo $N$ cuesta a lo sumo $C\sum_{N\ge1} N 2^{16N}e^{-cm^{3/2}N}\le C'e^{-c'm^{3/2}}$. Basta el supremo numerable de cocientes y uno.

Para $p\in[-b,b]^4$ con $b\delta^{1/3}\le h/8$, sea $p_n$ el redondeo de cada coordenada al múltiplo más cercano de $\delta$, con desempate fijo. A niveles sucesivos $k>n$ ambos redondeos consecutivos pertenecen a la malla fina, a distancia máxima $\le(3/2)2^{-k}$, y tienen duraciones entre $h/2$ y $3h/2$. Para puntos diádicos en las cuatro coordenadas el ensayo 2 da
$$
     |J(p)-J(p_n)|\le M\sum_{k>n}2^{-k/3}(j+k)^{2/3}
                    \le C M\delta^{1/3}(j+n)^{2/3}.              \tag{13}
$$
En cada compacto separado de la diagonal, tomando $\delta$ entre la distancia máxima de dos puntos próximos y el doble, (13) y el ensayo 2 entre los redondeos dan continuidad uniforme en los puntos diádicos. Se obtiene la extensión continua a $s<t$ por agotamiento. Es medible por sus evaluaciones diádicas y coincide con el objeto inicial por continuidad espacial en tiempos diádicos. Vale (13) también para puntos reales por la misma suma y continuidad.

**Cota global y composición.** Tomemos $r=2+\|p\|_2$, $r\le b<2r$ y $\delta$ la mayor potencia de dos a lo sumo $(h/(8b))^3$. Por el ensayo 1 y (13) queda
$$
     |J(p)|\le C M h^{1/3}(j+n)^{2/3},\qquad
     j+n\le C'\big(\log r+\log(2r/h)\big).
$$
Como $h\le\sqrt2\,r$ ambos logaritmos están separados de cero. Se deduce (5) con $C_*=CM$. También se obtiene para la hoja de duración uno una cota $CM\log^{2/3}(2+\|(x,y)\|_2)$ sobre el módulo del residuo parabólico, suficiente en todos los usos de [DOV, Prop. 10.6] en los capítulos previos.

Para pasar a la composición en tiempos reales, aproximamos una terna de tiempos estrictamente ordenados por ternas diádicas en un compacto de orden estricto. Con las puntas espaciales fijas, la suma a través de $z$ es $\le -c z^2+C(1+M)\log^2(2+|z|)$ para $|z|$ grande, uniformemente en la aproximación por (5). En cero hay una cota inferior por continuidad. El máximo se restringe entonces a un mismo compacto y se pasa al límite. Este argumento es simultáneo para todas las ternas y puntas. Para una familia finita de intervalos abiertos disjuntos se usan intervalos interiores disjuntos de extremos diádicos aproximantes. Por continuidad hay convergencia conjunta en compactos espaciales y las leyes producto de hojas reescaladas convergen a las de las duraciones límite. Se recuperan así todas las propiedades de [DOV, Def. 10.1]. La ley es única por restricción diádica y continuidad.

**Módulo local.** Para (8) tomamos $4R\le b<8R$. Cambiamos primero los tiempos, después las posiciones, usando como punto intermedio $(x,s';y,t')$. Para $\rho>0$ elegimos $\rho\le\delta<2\rho$. Como $b\delta^{1/3}=O(R^{-17/3})\le1/(40R)$, (13) y el ensayo 2 entre los redondeos cuestan en total $CM\rho^{1/3}\log^{2/3}(1/\rho)$. Para la distancia espacial $\xi>0$ tomamos $\xi\le\delta<2\xi$ y redondeamos todo a paso $\delta^2$. Los tiempos quedan iguales en el par y la distancia máxima es $\le2\delta$. El ensayo 3 cuesta $CM\xi^{1/2}\log^{1/2}(16R/\xi)$ y (13) a nivel $2n$ agrega $CM\xi^{2/3}\log^{2/3}(16R/\xi)$, absorbible porque $\xi\log(16R/\xi)=o(1)$ uniformemente. Se omiten los movimientos nulos. Retirando la parábola y pidiendo $CM\le R$ obtenemos (8).

---

<a id="capitulo-89"></a>

## [89] Omisión en una ventana que supera un umbral exterior

Estudiamos la existencia de un óptimo libre que salta por encima de una fila en un intervalo corto de tiempo físico con un número polilogarítmico de filas. La ganancia necesaria es conservar como factor la probabilidad de que el libre supere un umbral arbitrario. Para ello retiramos una ventana aún más corta en el ensayo del umbral y recuperamos el valor perdido con un pequeño aumento de las intensidades.

### 1. Resultado

Sean $\ell$ grande, $\Lambda=\log(2+\ell)$, $C_0\ge1$ fijo y $1\le n\le\Lambda^{C_0}$. En $n$ filas de Poisson independientes de tasa uno en $[0,3\ell]$ sea $L_n$ el libre, es decir, el mayor número de marcas de una cadena de tiempos estrictamente crecientes y filas no decrecientes. Las filas disponibles son $1,\ldots,n$. Consideremos el suceso $\mathcal A$ de que en **alguna** cadena óptima haya dos marcas consecutivas de etiquetas $i,j$ con $j-i\ge2$ y tiempo de la segunda en $[\ell,2\ell]$. Fijado $A>0$, para cierto $C$ dependiente sólo de $A,C_0$ se cumple para todo $b\in\mathbb R$
$$
        \Pr(\mathcal A,\ L_n\ge b)
          \le C \Lambda^C\ell^{-1}\Pr(L_n>b)+ C\ell^{-A}.        \tag{1}
$$
Importa el sentido estricto de la desigualdad a la derecha, aunque $L_n$ tenga átomos. Se puede aplicar la cota condicionalmente a un umbral que sea independiente del conjunto de relojes en la caja y también con umbral $-\infty$. La longitud fija $3\ell$ y el tercio central se usan para que las comparaciones temporales queden interiores.

### 2. Una condición local necesaria

Fijemos
$$
       \rho=\ell\Lambda^{-B},\qquad B=10(C_0+10).
$$
Dividamos $[\ell,2\ell]$ en intervalos de longitud $\rho$, salvo el último de longitud $\le\rho$. Para uno de ellos $J$ sea $U$ la ampliación en $\rho$ por cada lado, de longitud $T_U\in[2\rho,3\rho]$. Las puntas de toda esta lista determinista no son marcas casi seguramente.

Si hay un salto como en §1 a la marca $(t,j)$ con $t\in J$ desde una marca anterior de etiqueta $i\le j-2$, en $[t-\rho,t)$ el peso de esa porción de la cadena es a lo sumo el libre en $1,\ldots,i$. También se puede usar cualquier cadena en $1,\ldots,j$ en ese intervalo si es compatible con las marcas anteriores a $t-\rho$. Por eso, para la comparación de prefijos, sea $l$ la etiqueta de la última marca elegida antes de $t-\rho$, o uno si no hay ninguna. Entonces $l\le i$ y
$$
       L_{[l,j]}([t-\rho,t))=L_{[l,i]}([t-\rho,t)).
                                                                    \tag{2}
$$
Aquí los intervalos de índices son enteros e inclusivos. En efecto, todo lo ya elegido en ese intervalo es una cadena de $[l,i]$ y un competidor en $[l,j]$ puede pegarse desde $l$ y continuar en la marca $(t,j)$. Si mejora la contribución se contradice optimalidad. En el otro sentido sea $k$ la etiqueta de la primera marca elegida después de $t+\rho$, o $n$ si no hay ninguna. En $(t,t+\rho]$ la parte de la cadena después de la llegada usa sólo $[j,k]$. Al retirar la llegada una cadena en $[i,k]$ es compatible con el pasado anterior a $t$ y el futuro posterior a $t+\rho$. Por tanto
$$
     L_{[i,k]}((t,t+\rho])-L_{[j,k]}((t,t+\rho])\le1.            \tag{3}
$$
Se incluyen los casos de porciones sin marcas. Casi seguramente no hay dos marcas en toda la caja a distancia temporal exactamente $\rho$.

Sea $\mathcal A_J^0$ el evento que pide una marca $(t,j)$ en $J$ y **algunos** $l\le i\le j-2<j\le k$ con (2)–(3). Depende sólo de los relojes en $U$ y
$$
                       \Pr(\mathcal A_J^0)\le C\Lambda^C/\ell.    \tag{4}
$$
Para verlo, al contar las marcas testigo se integra por Mecke en $t$ para cada $j$. Esto también se obtiene fijando el número de marcas de esa fila, eligiendo una de ellas e integrando en su tiempo uniforme, lo cual deja la ley original de Poisson para las demás. La marca distinguida no se usa en los intervalos de (2)–(3). Fijados los cuatro índices y $t$, ambos ensayos son independientes. En cada uno se puede retirar únicamente dos filas de la caja mayor en vez de todas las retiradas, por monotonía, e invertir filas y tiempos para retirar las dos primeras si hace falta. Cada ensayo cuesta a lo sumo $C\Lambda^C/\rho$ por la cuenta de [69, (3)] con $h=2$ y tolerancia uno.
Detallamos el aumento del rango polilogarítmico respecto del enunciado de [69, (3)]. Para un libre de $a\le n$ filas de duración $\rho$, con fallo menor que toda potencia inversa de $\ell$ las cuentas centradas en cada fila sobre todos los subintervalos son $\le C\sqrt\rho\,\Lambda$ en módulo. Basta Chernoff en malla entera y monotonía para redondear. Al sumar en las filas se obtiene para la longitud superior con escalera $z_1\le\rho+C\sqrt\rho\,\Lambda^{C_0+1}+n$. En la fórmula [69, (4)] se aumentan las primeras longitudes de los últimos dos niveles en enteros $0\le e_1\le e_2\le\lfloor\sqrt\rho\,\Lambda^{-C_0-3}\rfloor$. El Vandermonde no disminuye y el factor $\prod_{l'=1}^{e_2}\rho/(z_1+l')$ es al menos una constante por la cota en $z_1$. Los entrelazamientos se conservan. Por la tolerancia uno hay a lo sumo cuatro preimágenes, incluidas las elecciones. Así se obtiene la cota indicada por el número de aumentos. La integración de los dos ensayos independientes cuesta entonces $C\Lambda^C |J|/\rho^2$ por cuádrupla, suficiente para (4).

### 3. Pago del umbral

Definamos $L^0$ por la misma maximización sobre particiones temporales que el libre, reemplazando en $U$ los conteos de cada fila por su duración. En forma equivalente, para cada fila se suma la medida del intervalo asignado, usando Lebesgue en $U$ y el conteo original fuera. Usamos intervalos cerrados para la partición con cortes no decrecientes. Las marcas no se duplican porque las filas no tienen coincidencias y cada fila recibe un solo intervalo. Así $L^0$ es independiente de $\mathcal A_J^0$. Poniendo
$$
                       a_0=n\sqrt\rho\,\Lambda^2
$$
se tiene $|L_n-L^0|\le a_0$ salvo fallo de potencia arbitraria en $\ell$ por la misma cota de oscilaciones de los conteos en $U$. En particular,
$$
 \Pr(\mathcal A_J^0,L_n\ge b)
       \le \Pr(\mathcal A_J^0)\Pr(L_n\ge b-2a_0)+O_D(\ell^{-D})
                         \qquad(D>0).                             \tag{5}
$$
Se aplicó el costo de la oscilación antes de separar los dos factores y otra vez al volver desde $L^0$. Basta probar
$$
         \Pr(L_n\ge b-2a_0)\le C\Pr(L_n>b)+O_D(\ell^{-D}).       \tag{6}
$$

Agreguemos independientemente a cada fila en la caja entera un Poisson de tasa $\delta=2a_0/\ell$. Fijemos en el ambiente inicial una partición óptima, escogida por una regla medible, por ejemplo con cortes en puntos medios entre marcas a partir de la primera subsecuencia óptima en orden lexicográfico. En las filas e intervalos de esa partición, la suma de marcas adicionales es condicionalmente de Poisson con media $3\ell\delta=6a_0$. Con probabilidad $\ge1-\exp(-c a_0)$ supera $2a_0$. La misma partición es admisible en el libre aumentado. Por tanto la probabilidad del lado izquierdo de (6) está acotada por la de $\{L_n>b\}$ a tasa $1+\delta$ más un error de potencia arbitraria.

Si $N$ cuenta las marcas originales de todas las filas, la razón de densidades de la ley aumentada respecto de la inicial es
$$
                        e^{-3n\ell\delta}(1+\delta)^N.
$$
En $N\le3n\ell+\sqrt{n\ell}\,\Lambda^2$ está acotada por $\exp(\delta\sqrt{n\ell}\,\Lambda^2)\le C$, ya que $n^{3/2}\Lambda^{4-B/2}=o(1)$. El complemento tiene probabilidad de potencia arbitraria bajo la ley aumentada por Chernoff, pues la media adicional $3n\ell\delta=o(\sqrt{n\ell})$. Esto da (6), uniformemente en $b$. Usando (4)–(6) y sumando sobre $O(\Lambda^B)$ intervalos se obtiene (1). El incremento de intensidad sólo se usó para pagar el umbral, después de haber aislado la condición local de salto.

---

<a id="capitulo-90"></a>

## [90] Costo de visitar todas las filas en los relojes del libre

Estimamos por arriba la pérdida en una caja determinista al exigir una visita a cada fila. Se habilita una comparación contra competidores de filas disjuntas sólo en el intervalo de tiempo examinado. La cota conserva la probabilidad de ser el ganador, lo que evita pagar el número de posiciones posibles.

### 1. Enunciado

Sean $1\le m\le\ell^\nu$ entero, $\nu\ge1$ fijo, $\ell$ grande y $\Lambda=\log(2+\ell)$. Usamos los mismos relojes independientes de tasa uno en $m$ filas y el tiempo $[0,m\ell]$ de puntas deterministas. Sean $L$ el libre y $V$ las visitas completas con cero en inviabilidad, como en [67, §1]. Sea $N$ el máximo número de filas omitidas entre todas las cadenas que alcanzan $L$. Entonces
$$
               \mathbb E (L-V)+\mathbb E N
                        \le C\Lambda^C(1+m/\ell).                \tag{1}
$$
Las constantes pueden depender de $\nu$. Vale también para la pérdida respecto de OSBD con cualquier perfil entre semilla y plano con piso cero por el encierro entre $V$ y $L$. Para la segunda esperanza se considera siempre la ley del óptimo libre. La cota no se enuncia condicionando en una caja elegida con los relojes.

### 2. Duraciones de subintervalos de filas

Fijemos $A>0$ grande. En el mismo ambiente salvo fallo $O_A(\ell^{-A})$, para $d\le m$, $\theta\in[\ell/4,4\ell]$, todas las bandas de $d$ filas y todos los subintervalos de tiempo en la caja de duración $v\ge0$, con $x=v/(d\theta)$, el libre satisface
$$
 \begin{split}
   L_d&\le v(1+\theta^{-1/2})+d\sqrt\theta
    -c d\sqrt\theta(\sqrt x-1)^2+C_A d\sqrt\ell\,e(d),\\
      e(d)&=\Lambda^{C_A}(d^{-2/3}+\ell^{-1/30}).
 \end{split}                                                      \tag{2}
$$
Para $v/d\in[\ell/4,4\ell]$ el valor de visitas completas, incluso en el intervalo abierto, es al menos $v+2\sqrt{dv}-C_A d\sqrt\ell\,e(d)$. Para $d\le m_b=\lfloor\ell^{1/20}\rfloor$ ambas cotas son [44, (6a)–(6b)], redondeando estrictamente al interior para la segunda, como en [61, §2]. Para $d>m_b$ se divide en $\lceil d/m_b\rceil$ partes equilibradas. Se aplica la primera cota en los cortes de un óptimo libre con la misma $\theta$ y se usa convexidad de $(\sqrt x-1)^2$. Para la segunda se imponen cortes de duraciones proporcionales y se concatenan visitas. El error por fila en unidades $\sqrt\ell$ es a lo sumo $C_A\Lambda^{C_A}m_b^{-2/3}$. Esto da las cotas simultáneas, tomando el exponente de fallo suficientemente grande en las franjas cortas.

En cada óptimo libre escojamos cortes no decrecientes entre filas, con los tiempos de todas las marcas elegidas en sus intervalos cerrados de fila. Existe tal elección, incluso para las filas sin marcas elegidas. Cualquier subintervalo de filas con sus tiempos heredados es óptimo libre en esas filas, pues se podría reemplazar en caso contrario y no hay dos marcas simultáneas. Afirmamos que para
$$
                     M_0=\lceil\Lambda^{C_1}\rceil
$$
con $C_1$ suficientemente grande según $A,\nu$, todo subintervalo de $d\ge M_0$ filas de cualquier óptimo con cualquiera de estos cortes tiene duración entre $d\ell/2$ y $2d\ell$.

Para verlo, si en una banda de $j$ filas y duración $j\theta$, $\theta\in[\ell/4,4\ell]$, se conserva un subintervalo de $i\ge j/4$ filas con pendiente efectiva $\theta_i$, se usa (2) en las hasta tres partes, omitiendo las vacías, y la cota inferior en el todo. Las tangentes cancelan y $\sum_l d_l e(d_l)\le3j e(j)$ para las alturas positivas de las partes. Por tanto
$$
                    |\sqrt{\theta_i/\theta}-1|
                                      \le C_A\sqrt{e(j)}.         \tag{3}
$$
Desde las $m$ filas bajamos hacia el intervalo deseado de altura $d$. Mientras $j>4d$, se puede elegir entre el primer y el último bloque de $\lceil3j/4\rceil$ filas uno que contenga al deseado. Al llegar a $d\le j\le4d$ se usa (3) directamente para $i=d$. En total se paga en las raíces de las razones a lo sumo
$$
        C'_A\Lambda^{C_A/2}\big(d^{-1/3}+\Lambda\ell^{-1/60}\big)=o(1)
$$
por suma geométrica y elección de $C_1$. Empezando en $\theta=\ell$ la multiplicación de las razones conserva las hipótesis y prueba la afirmación.

### 3. Comparación con las bandas disjuntas

Dividimos la duración en $m$ intervalos de longitud $\ell$. Para el intervalo número $l$, $2\le l\le m-1$, consideramos la ventana de longitud $3\ell$ que agrega los dos adyacentes. Las marcas de un óptimo libre dentro de esa ventana, si existen, están en un intervalo de menos de $M_0+2$ filas en el acierto de §2. En efecto todas las filas estrictamente entre la primera y la última etiqueta allí elegidas tienen sus intervalos de corte totalmente en la ventana, y $M_0\ell/2>3\ell$.

Pidamos además que todos los intervalos de longitud $\ell/2$ en cada fila tengan alguna marca, lo cual cuesta un fallo de potencia arbitraria por malla y vacío de Poisson. Entonces entre dos marcas consecutivas de un óptimo el tiempo es a lo sumo $\ell/2$, pues se podría intercalar una de la misma fila que la anterior. También hay una marca elegida dentro de los primeros y los últimos $\ell/2$ de la caja. Por tanto si un óptimo tiene un salto sobre una o más filas con llegada en el intervalo número $l$, ambas marcas están dentro de la ventana de tres intervalos.

Para esta ventana fija y cada intervalo de filas $I=[a,b]$ de longitud entera $\le M_0+2$, sea $X_I$ el libre sólo en esas filas dentro de la ventana. Sean $P_a$ el libre en $[1,a]$ antes de la ventana y $S_b$ el libre en $[b,m]$ después, con valor cero cuando no haya tiempo disponible. Los tiempos de las divisiones son deterministas, sin marcas casi seguramente. Toda suma
$$
                           Y_I=P_a+X_I+S_b
$$
es realizable en la caja completa, también si la cadena en la ventana no utiliza las filas extremas. Si el óptimo que tiene el salto usa en la ventana $a$ y $b$ como primera y última etiquetas, alcanza $Y_I=L$ y su parte en la ventana da el evento $\mathcal A_I$ de [89, §1].
Agrupemos los intervalos $I$ por longitud $n$ y por el residuo de su primera etiqueta módulo $n$. Hay $O(M_0^2)$ clases y dentro de cada clase los intervalos son disjuntos. Para cada $I$ de la clase sea
$$
          B_I=\max_{I'\ne I\ {\rm de\ la\ clase}}Y_{I'}-P_a-S_b
$$
con valor $-\infty$ si la lista es vacía. Es independiente de todos los relojes que generan $X_I,\mathcal A_I$. Así, para cada $D>0$, por [89, (1)]
$$
 \begin{split}
 \sum_{I\ {\rm de\ la\ clase}}\Pr(\mathcal A_I,\ X_I\ge B_I)
    &\le C\Lambda^C\ell^{-1}
                  \sum_{I\ {\rm de\ la\ clase}}\Pr(X_I>B_I)
                       +C_D m\ell^{-D}\\
    &\le C\Lambda^C\ell^{-1}+C_D m\ell^{-D}.
 \end{split}                                                       \tag{4}
$$
Se tomó $C_0$ en [89] según $C_1$ de §2 y las constantes pueden depender de $D$. La última suma de probabilidades es a lo sumo uno porque quien supera estrictamente a los otros es único. En la primera suma se conservan los empates. Esta distinción permite cubrir todos los óptimos, aun tras elegir uno según los relojes. La estimación no se condicionó en las cotas de duraciones ni de huecos de las filas.

### 4. Número de omisiones y reparación

Supongamos primero $m\ge2M_0$. En el acierto de §3, para cualquier óptimo se pagan a lo sumo $C M_0$ omisiones iniciales, finales y de saltos con llegada en el primer o último intervalo. En efecto las filas sin marcas elegidas antes de la primera y después de la última quedan en duraciones $\le\ell/2$. En el primer intervalo las etiquetas previas a toda llegada se leen desde el origen de la caja. En el último, el tiempo de la marca anterior es al menos $(m-2)\ell$. Por §2 estos grupos sólo pueden abarcar $O(M_0)$ filas. Para los demás intervalos se pagan a lo sumo $M_0+2$ filas por intervalo con un salto y se usa (4) sumada sobre las clases. Con $D$ grande se obtiene
$$
     \mathbb E[N\,{\bf1}_{\rm acierto}]
                  \le C M_0+C M_0^3 m \Lambda^C/\ell.
$$
El fallo se cobra por $m\ell^{-A}$ con constante. Si $m<2M_0$ basta $N\le m$.

Para la pérdida en peso, dividamos las filas en bloques de alturas entre $M_0$ y $2M_0$ cuando $m\ge M_0$, tomando un solo bloque si $m<M_0$. Conservamos los tiempos de corte de un óptimo libre. Por §2 todas las duraciones son comparables a la nominal, incluyendo la caja completa a alturas pequeñas. Por [44, (4a)] simultáneamente se pueden imponer visitas en cada bloque que tenga alguna omisión con pérdida $\le C_A M_0^2\Lambda$ en cada uno. Se conserva la trayectoria en los otros bloques. Son factibles las concatenaciones pues sólo se unen bandas de filas disjuntas y no hay coincidencias temporales. Hay a lo sumo $N$ bloques reparados. El fallo de [44, (4a)] se puede unir a los previos y en la excepción basta la cuenta total y Cauchy–Schwarz. Eligiendo $A$ según $\nu$ desde el comienzo se obtiene (1).

Como primera consecuencia, para $\ell$ grande
$$
                  0\le v(\ell)=\ell+2\sqrt\ell-g(\ell)
                                         \le C\Lambda^C/\ell .    \tag{5}
$$
El signo bajo resulta del orden y las dos formas de [56, (2)] y [67, (2)]. Para el alto aplicamos (1) con $m=\lfloor\ell^4\rfloor$ y [67, (1)] con cualquier $0<\gamma<1/500$. El error por fila es $O(\ell^{1/2-\gamma}m^{-2/3})=o(\ell^{-1})$. Esta estimación de forma usa el resultado de comparación de leyes en una caja. La prueba de (1) sólo usó las cotas elementales de la base y el conteo de [69, §2].

---

<a id="capitulo-91"></a>

## [91] Dos tableaux y el índice de un salto

Obtenemos una cota sumada en las posiciones de una transición rápida del óptimo libre. Se trabaja en toda la caja a ambos lados del intervalo estudiado. La primera longitud de cada tableau se aumenta en ciertos niveles para que la posición sometida a prueba sea recuperable en la imagen. El uso de dos aumentos para recuperar el índice surge de la revisión de [89]. Se permite aquí que los alfabetos de ambos lados tengan tamaños distintos y que una de las dos duraciones sea muy corta.

### 1. Un mayorante del libre

Sea $L_d(u)$ el máximo número de marcas con tiempos estrictamente crecientes y letras no decrecientes en $d\ge1$ filas de Poisson independientes de tasa uno en $[0,u]$. Para $u>0$ hay un acoplamiento tal que
$$
     L_d(u)\le Z+\sum_{j=1}^d Q_j,\qquad
       Z\sim{\rm Pois}(\lambda u),\qquad
       \Pr(Q_j=k)=(1-\lambda^{-1})\lambda^{-k},
       \quad k=0,1,\ldots,                                      \tag{1}
$$
para cualquier $\lambda>1$. Los $Q_j$ son independientes entre sí. No se pide independencia entre ellos y $Z$.

Para verlo añadimos en la izquierda un contador $F_0$ de Poisson de tasa $\lambda$, iniciado en cero. Ponemos $F_i(0)=\sum_{j=1}^i Q_j$ con estos datos y los relojes mutuamente independientes. En $F_i$ se suma uno en cada marca de la fila $i$ y se toma el máximo con el valor nuevo de $F_{i-1}$ cada vez que éste aumenta. Se hacen las actualizaciones de izquierda a derecha. Por inducción sobre las marcas, $F_d(u)$ domina al libre. En efecto los valores no decrecen en la fila ni en el tiempo y cada marca recogida en su fila aumenta el valor en uno.

Por inducción en $i$, los aumentos de $F_{i-1}$ son Poisson de tasa $\lambda$ independientes de $Q_i$ y del reloj de la fila $i$. La diferencia $F_i-F_{i-1}$ aumenta con tasa uno, disminuye con tasa $\lambda$ si es positiva y recibe una marca sin cambio con tasa $\lambda$ en cero. La ley de $Q_i$ es reversible por balance detallado. También lo es el camino en un intervalo fijo si retenemos las marcas sin cambio. En efecto en la densidad de una lista de transiciones interviene el factor de espera $e^{-(1+\lambda)u}$ y el producto de las tasas por la masa inicial. La identidad de balance en cada paso da el mismo resultado al invertir tiempos y transiciones, incluyendo las de cero a cero. Los aumentos de $F_i$ son los pasos hacia arriba y las marcas sin cambio. Al invertir se convierten en los pasos hacia abajo y las marcas sin cambio, que juntos forman el reloj de tasa $\lambda$. Esto cierra la inducción. Basta tomar $Z=F_d(u)-F_d(0)$.

Sean $D=\sqrt{du}+d$ y $z=L_d(u)+d-1$. Para constantes numéricas $c,C>0$ vale
$$
                \mathbb E\exp\{c (z-u)_+/D\}\le C.               \tag{2}
$$
Tomamos $\lambda=1+\sqrt{d/u}$. Así $\lambda u=u+\sqrt{du}$ y $\lambda u\le D^2$. La transformada exponencial de $(Z-\lambda u)/D$ en $2c$ está acotada por $\exp(C'c^2)$ para $0<c<1/4$. Para la suma de las geométricas la transformada en $2c/D$ es
$$
     \left(1-\frac{e^{2c/D}-1}{\lambda-1}\right)^{-d}
                \le(1-4c/d)^{-d},
$$
pues $D(\lambda-1)\ge d$. Se concluye con Cauchy–Schwarz tomando $c$ suficientemente chico. Para $u=0$ se usa $L_d(0)=0$.

### 2. Suceso de cruce

En $m$ filas y duración $T$ borremos un intervalo determinista $[s,t]\subset[0,T]$. Usemos las filas $1,\ldots,r$ a la izquierda y $l,\ldots,m$ a la derecha, con $1\le l\le r\le m$. Sean
$$
 \begin{split}
    X_a&=L_{[1,a]}([0,s)),\qquad
     Y_a=L_{[a,m]}((t,T]),\qquad l\le a\le r,\\
    w_-&=\sqrt{s/r},\qquad w_+=\sqrt{(T-t)/(m-l+1)},\qquad
        w=\max(w_-,w_+).
 \end{split}
$$
Aquí $L_I(U)$ denota el libre en las filas $I$ y el tiempo $U$. Fijado el entero $h\ge1$, para $l\le i\le r-h$ y un entero $b\ge0$ definimos
$$
              G_i(b)=\{\max_{l\le a\le r}(X_a+Y_a)
                                     \le X_i+Y_{i+h}+b\}.
$$
Existen $c_h,C_h>0$ tales que si $w\ge C_h$ y $0\le b\le c_h w$ entonces
$$
       \sum_{i=l}^{r-h}\Pr(G_i(b))
              \le C_h\frac{(1+b)^{2h}}
                  {(1+w_-)^h(1+w_+)^h}.                          \tag{3}
$$
No hay parámetro de corte en el número de filas. Si un óptimo de la caja entera usa filas $\le i$ antes del intervalo y filas $\ge i+h$ después, con a lo sumo $b$ marcas en el intervalo, necesariamente se cumple $G_i(b)$. Cada $X_a+Y_a$ es realizable omitiendo el intervalo. La prueba de necesidad admite que alguna de las dos listas de marcas sea vacía.

### 3. Prueba de (3)

La inversión de tiempos y letras permite suponer $w_+\ge w_-$. Usamos los dos tableaux de inserción de [69, §2], el de la derecha en el orden invertido de tiempos y letras. Sus configuraciones de formas son independientes. Las primeras longitudes a niveles $a$ y $m+1-a$ son respectivamente $X_a$ e $Y_a$, la primera no decreciente y la segunda no creciente en $a$. En $G_i(b)$, poniendo $j=i+h$, se tiene
$$
              0\le X_j-X_i\le b,\qquad 0\le Y_i-Y_j\le b.       \tag{4}
$$
Basta ensayar $j$ e $i$ en el máximo.

Fijemos $\delta>0$ chico según $h$ y pongamos $J_\pm=\lfloor\delta w_\pm\rfloor$. Aumentando $C_h$ y disminuyendo $c_h$ se tiene $J_+\ge1$ y $b\le J_+$. Para cada índice con el evento de (4) y $G_i(b)$, hacemos los siguientes cambios sólo en primeras longitudes.

* En el tableau de la izquierda, el aumento es cero hasta el nivel $i$. Se eligen sus $h$ incrementos sucesivos, en los niveles $i+1,\ldots,j$, en $[0,J_-]$.
* A derecha el aumento es cero hasta el nivel $m+1-j$ inclusive. Sus $h$ incrementos sucesivos se eligen en $[0,J_+]$ salvo el último, al llegar a la etiqueta $i$, que se elige en $[(h+3)J_+,(h+4)J_+]$.
* En cada tableau se prolonga el aumento final a todos los niveles posteriores.

Las elecciones son enteras e independientes como opciones de la transformación. Se conservan los entrelazamientos de [69, §2] al ser no negativo y no decreciente el aumento dentro de cada tableau. Denotemos por $S'_a$ las sumas $X_a+Y_a$ en la imagen y por $f$ el aumento en la derecha en la etiqueta $i$. Para $a\le i$ el aumento de la suma es $f$. Para $a>i$ el aumento es a lo sumo $f-3J_+$, pues $hJ_-\le hJ_+$. La suma original en $i$ estaba a distancia a lo sumo $b$ del máximo. Por tanto
$$
             i=\max\{a\in[l,r]:
                        S'_a\ge\max_{l\le d\le r}S'_d-b\}.       \tag{5}
$$
En particular no hace falta que el máximo se alcance sólo en $i$. Con $i$ recuperado, las longitudes originales $X_i,Y_j$ están intactas. Por (4) hay a lo sumo $(1+b)^{2h}$ posibilidades para las longitudes iniciales modificadas en los $h$ niveles de cada lado. Éstas y la imagen fijan los incrementos y también las dos prolongaciones constantes. La multiplicidad incluye tanto la configuración como el índice y la lista de elecciones.

Consideremos un lado de duración $u$, alfabeto de tamaño $d$, $w_0=\sqrt{u/d}$ y aumento final $e\le (2h+4)\delta w_0$. Denotemos por $z'$ la primera coordenada final de la imagen, incluida la escalera como en [69, (4)]. Si $e>0$, entonces $w_0\ge1$ para $\delta\le1$. Por [69, (4)] el cociente de la masa inicial por la de la imagen es a lo sumo
$$
     (z'/u)^e\le
       \exp\!\left( (4h+8)\delta
                     \frac{(z'-u)_+}{\sqrt{du}+d}\right).
$$
En efecto, el Vandermonde sólo aumenta y $w_0(\sqrt{du}+d)/u\le2$. Si $e=0$ se usa la cota uno, también para $u=0$. La esperanza en la ley original de tableaux del producto de ambos mayorantes evaluados en la variable de imagen está acotada por (2) y la independencia, eligiendo $(4h+8)\delta\le c$. Así, al sumar las masas iniciales con todas las opciones y acotar por las imágenes, se obtiene
$$
   (1+J_-)^h(1+J_+)^h\sum_i\Pr(G_i(b))
                               \le C^2(1+b)^{2h}.
$$
Como $1+J_\pm\ge c_\delta(1+w_\pm)$, queda (3). Si $w_->w_+$, se refleja todo el problema y se aplica el mismo argumento.

Una consecuencia para un solo tableau es, si $d>h$ y $0\le b\le c_h\sqrt{u/d}$,
$$
         \Pr\{L_d(u)-L_{d-h}'(u)\le b\}
                    \le C_h(1+b)^h(1+\sqrt{u/d})^{-h}.          \tag{6}
$$
El libre menor usa sólo las primeras o sólo las últimas $d-h$ filas. Aumentamos la primera longitud de los $h$ últimos niveles del tableau en el orden correspondiente, con incrementos enteros de cero a $\lfloor\delta\sqrt{u/d}\rfloor$. No hay índice por distinguir. La misma comparación de masas se usa con multiplicidad $(1+b)^h$, que corresponde a esos $h$ niveles. Este argumento también da (6) con cualquier $b\ge0$.

---

<a id="capitulo-92"></a>

## [92] Cota de la pérdida sin logaritmos

En las cajas deterministas de [90, §1] mejoramos la cota para el costo de las visitas y el número de filas que pueden faltar en un óptimo libre. Sólo usaremos [90, §2], [91] y la reparación por bloques de [44, (4a)]. En particular no usamos la prueba con umbrales de [89].

### 1. Cota y convenciones

Con $1\le m\le\ell^\nu$, $T=m\ell$, $\nu\ge1$ fijo y $\ell$ grande, para los mismos relojes de Poisson de tasa uno,
$$
                 \mathbb E(L-V)+\mathbb E N
                         \le C_\nu(m/\ell+\ell^{-1/2}).          \tag{1}
$$
Se escribe $L$ para el libre en $m$ filas y duración $T$, $V$ para el peso de las visitas completas con cero en inviabilidad, $N$ para el máximo número de filas que faltan entre todas las cadenas que dan $L$. La pérdida de OSBD frente al libre queda acotada de igual manera para todo perfil entre semilla y plano con piso cero en esas puntas deterministas, incluso al elegir el perfil con los relojes. Por [67, (1)] con $m=\lfloor\ell^4\rfloor$ se obtiene como en [90, (5)]
$$
                      0\le v(\ell)=\ell+2\sqrt\ell-g(\ell)
                                               \le C/\ell.       \tag{2}
$$

Fijamos $A$ suficientemente grande según $\nu$. Sea $\Lambda=\log(2+\ell)$ y sea $M=M_0$ como en [90, §2]. Trabajamos en el acierto simultáneo de las cotas de duraciones de ese apartado y de [44, (4a)] en todas las bandas de hasta $2M$ filas y pendientes de duración en $[\ell/4,4\ell]$. Tomemos $D=\lceil C_A\Lambda\rceil$ con $C_A$ suficientemente grande. Pedimos además que en cada fila todo intervalo de longitud $D/10$ tenga una marca interior y todo intervalo de longitud $\le 4D$ tenga a lo sumo $C'D$ marcas, con $C'$ suficientemente grande. Esto se obtiene por malla entera, vacío de Poisson y Chernoff. El fallo total tiene probabilidad $O_A(\ell^{-A})$ y se pagará al final. No se condicionan los relojes a este acierto.

Toda cadena óptima libre es entonces no vacía. Representamos su fila como función del tiempo, comenzando en la primera etiqueta elegida y saltando a cada nueva etiqueta en el instante de su primera marca elegida. Se conserva al final la última etiqueta. Fijamos los cortes de las filas en cada salto en ese instante, incluidos cortes repetidos para las filas saltadas. Los cortes exteriores por filas omitidas son cero al inicio y $T$ al final. Tomamos realizaciones sin marcas simultáneas ni en los extremos deterministas considerados.

### 2. Cruces de dos y tres niveles

Para cada entero $0\le n<T$ estudiamos los saltos con llegada en $[n,n+1)\cap[0,T]$. Para una ventana determinista
$$
      U=[s,t]\subset[0,T]\cap[n-D,n+1+D]
$$
que contenga ese intervalo de llegadas salvo posibles puntas sin marcas, usemos en [91, §2]
$$
      r=\min(m,M+2+\lceil 2t/\ell\rceil),\quad
      l=\max(1,m-M-1-\lceil 2(T-s)/\ell\rceil).
$$
En el acierto, si la etiqueta de una cadena óptima pasa en $U$ de $a$ a $d$, se tiene
$$
             l\le a\le d\le r,\qquad d-a\le M+1.                 \tag{3}
$$
En efecto, las $d-1$ primeras filas ya se han atravesado a tiempo $t$ y las $m-a$ últimas tienen toda su duración a partir de $s$. Las $d-a-1$ intermedias, si las hay, se recorren dentro de $U$. Se aplica la cota inferior de duración a todo grupo de al menos $M$ filas entre los así obtenidos. En particular el peso de la cadena en $U$ es a lo sumo $B=\lceil C'D(M+2)\rceil$.

Para $h=2,3$ y $b\in[0,B]$ entero se deduce de [91, (3)] que
$$
 \begin{split}
         \sum_{i=l}^{r-h}\Pr(G_i(b))&\le C(1+b)^{2h} F_h(n),\\
          F_h(n)&=\ell^{-h}+
               \ell^{-h/2}\left(1+\frac{\min(n,T-n)}{M+D}
                                           \right)^{-h/2}.
 \end{split}                                                     \tag{4}
$$
En efecto si $n\le T/2$ entonces $w_+\ge c\sqrt\ell$, y
$1+w_-\ge c(1+\min\{\sqrt\ell,\sqrt{n/(M+D)}\})$
por el valor de $r$, distinguiendo $n\le2D$ del resto. Si $n>T/2$ se intercambian los dos lados con el ajuste de una unidad en los redondeos. La hipótesis de pequeñez de $b$ se verifica para $\ell$ grande. De aquí
$$
       \sum_{0\le n<T} F_h(n)\le C m\ell^{1-h}
                                  +C\Lambda^C\ell^{-h/2}.         \tag{5}
$$
En el segundo sumando de (4) se usa la serie armónica hasta una altura a lo sumo polinómica. Si existe algún óptimo con $d-a\ge h$ en $U$ y se cumple el acierto, tenemos $G_a(B)$ por [91, §2]. Así la probabilidad conjunta está acotada por $C\Lambda^C F_h(n)$. Este uso del máximo no elige una distribución de los relojes a lo largo de la trayectoria.

### 3. Inclusión de las omisiones aisladas

Consideremos los enteros con $n\ge4D$ y $n+1\le T-4D$. Si la cadena examinada salta sobre alguna fila con llegada en la unidad de $n$ y el cruce total de $[n-D,n+1+D]$ es menor que tres, sólo hay un salto en esa ventana. Pasa de $i$ a $i+2$ en un tiempo $\tau\in[n,n+1)$. Sea $q$ el menor entero positivo con alguna marca de $i+1$ en $[n-q,n]$. Se tiene $q\le D/2$ en el acierto. Insertamos la última de estas marcas y eliminamos las marcas elegidas de $i$ posteriores a ella. Se conserva la etiqueta $i$, pues en $[n-D,n-D/2]$ debe recoger todas las marcas de esa fila por maximalidad. Se conserva toda la cola desde $\tau$.

Cobramos por esta operación, incluida la fila omitida en la cadena original, a lo sumo $1+H_{i,q}$ donde $H_{i,q}$ cuenta todas las marcas en las tres filas de $i$ a $i+2$ en $U_q=[n-q,n+1]$. En este intervalo se tiene, con sus propios $l,r$, necesariamente
$$
       G_i(H_{i,q}),\qquad H_{i,q}\le B,\qquad
          \#\{\text{marcas de }i+1\text{ en }[n-q+1,n]\}=0.
$$
El evento de la derecha se llama $Z_{i,q}$. Para $q$ fijo, las variables $(H_{i,q},{\bf1}_{Z_{i,q}})$ son independientes del par de tableaux exterior a $U_q$ y de la misma ley para todo $i$. Se suman los costos sobre todos los $i,q$ que verifican estas condiciones, aun si algunos no se realizan en un óptimo. Por (4), sumando primero en $i$ para cada valor de $H_{i,q}$, la esperanza para la unidad de $n$ es a lo sumo
$$
       C F_2(n)\sum_{1\le q\le D/2}
             \mathbb E[(1+H_{1,q})^5{\bf1}_{Z_{1,q}}]
                                      \le C' F_2(n).             \tag{6}
$$
La referencia a la primera terna sólo se usa si $m\ge3$. El vacío tiene probabilidad $e^{1-q}$ y la cuenta condicionada por él es Poisson de media a lo sumo $3(q+1)$. El control no depende de cuál de los óptimos se use.

Las omisiones al comienzo se tratan de la siguiente forma. Si la primera etiqueta es $2$ y la cadena permanece allí hasta el tiempo $2D$, insertamos la primera marca de $1$ y eliminamos las marcas elegidas de $2$ anteriores a ella. Se conserva la fila $2$ por el mismo argumento de maximalidad. Para cobrar una unidad más las marcas eliminadas tomamos el menor entero $q\ge1$ con alguna marca de $1$ hasta $q$, que satisface $q\le D/2$. Si $H$ es la cuenta de las dos filas en $[0,q]$, el libre en todas las filas en $[q,T]$ supera al de las filas $2,\ldots,m$ allí en a lo sumo $H$. En efecto se puede ignorar todo el intervalo inicial como alternativa. La probabilidad sobre los relojes de $[q,T]$, fijado $H$ en la parte inicial, es a lo sumo $C(1+H)\ell^{-1/2}$ por [91, (6)]. Como en (6), al cobrar $1+H$ e imponer el vacío de $1$ hasta $q-1$ queda un total en esperanza de a lo sumo $C\ell^{-1/2}$.

En la salida, si la última etiqueta es $m-1$ y la cadena permanece allí desde $T-2D$, se inserta la última marca de $m$ y se eliminan las marcas elegidas de $m-1$ posteriores a ella. Se obtiene la misma cota ensayando en $[T-q,T]$ y usando [91, (6)] en el prefijo. Los argumentos usan sólo las etiquetas presentes durante esos tramos y la ausencia de coincidencias. En particular no es necesario que la convención de tiempos de salto sea invariante por inversión.

### 4. Resto y concatenación

En el acierto, llamemos residuales a las filas omitidas que no se trataron en §3. Se cuentan con las siguientes cotas uniformes sobre todas las cadenas óptimas.

* Si hay omisión inicial residual, la fila a tiempo $2D$ es al menos $3$. Análogamente una omisión final residual requiere a tiempo $T-2D$ una fila a lo sumo $m-2$. En la primera situación el libre en todas las filas sobre $[2D,T]$ supera al restringido a las últimas $m-2$ en a lo sumo $B$ por (3) aplicado al tramo inicial, o directamente por la misma cota de duraciones y cuentas. En la segunda situación se usa $[0,T-2D]$ y las primeras $m-2$. Por [91, (6)] con $h=2$, cada probabilidad conjunta con el acierto es $\le C\Lambda^C/\ell$, con a lo sumo $M+2$ omisiones en cada extremo.
* En las $O(D)$ unidades excluidas en §3 se cobra la existencia de un cruce de tamaño al menos dos en esa unidad con la cota de (4) y $b=B$, con a lo sumo $M+1$ omisiones por unidad. El costo esperado en filas es $\le C\Lambda^C/\ell$.
* En las otras unidades todo salto residual sobre una o más filas exige un cruce de al menos tres niveles en la ventana ampliada. Por (3)–(5) el número total de estas omisiones está acotado en esperanza, con el indicador del acierto, por $C\Lambda^C(m/\ell^2+\ell^{-3/2})$.

Las operaciones del §3 son simultáneamente realizables en la cadena examinada. Si dos unidades interiores reciben una intervención sus índices distan más de $D$, pues de lo contrario uno de los saltos estaría en la ventana ampliada del otro. Los intervalos que efectivamente se cambian son disjuntos y están separados de los dos extremos. Incluso si una fila se usa en dos intervenciones, el tramo que garantiza que conserva alguna marca no se elimina en la otra. En efecto, en dos saltos interiores consecutivos el segundo recorta sólo el final de su fila de partida, y el primero conserva todas las marcas desde su llegada. Las filas inicial y final reparadas disponen de sus propios tramos de duración al menos $D$ antes de la primera intervención interior y después de la última, respectivamente. Con los cortes adoptados basta mover a la marca insertada el corte de entrada en la fila recuperada, o el de salida de la primera fila si se la agrega al comienzo. Cada corte cambia en a lo sumo $D$ y los demás quedan donde estaban.

Ahora dividimos las filas en bloques de entre $M$ y $2M$ filas, con un solo bloque si $m<M$. Las duraciones para los cortes nuevos son comparables a las nominales en $[\ell/4,4\ell]$ por fila, por [90, §2] y la cota del desplazamiento, o por la duración total. En cada bloque que conserva una omisión reemplazamos el recorrido por las visitas completas locales. Por [44, (4a)] se pierden a lo sumo $C M^2\Lambda$ marcas respecto del libre local, que domina el peso modificado. Los intervalos se concatenan por filas disjuntas y sin coincidencias de tiempos. El número de bloques así reparados es a lo sumo el de omisiones residuales.

Sumando (5)–(6), las intervenciones de las puntas y el costo de las omisiones residuales, tanto para la pérdida como para las filas omitidas, queda la cota
$$
            C(m/\ell+\ell^{-1/2})+
                          C\Lambda^C(m/\ell^2+\ell^{-1}).
$$
Se absorbe el segundo término. En el fallo basta acotar $N$ por $m$ y $L-V$ por la cuenta total en la caja y aplicar Cauchy–Schwarz eligiendo $A$ grande según $\nu$. Esto prueba (1).

---

<a id="capitulo-93"></a>

## [93] Una omisión forzada en tres filas

Damos dos estimaciones inferiores en tiempos deterministas. Una fuerza la omisión de la última fila por todo óptimo libre de la caja. La otra prepara en tres filas consecutivas una pérdida estricta si se exige la visita de la fila intermedia. El precio de preparar la segunda configuración se acota para las tres filas fijas. El tratamiento de la selección de esas filas en la caja grande se separa de este cálculo.

### 1. Extremo de la caja

En las condiciones de [92, (1)], si $m\ge2$, sea $H_F$ la altura del plano en esas filas y tiempos, con la convención de [59, §§1–2]. Entonces
$$
                 \Pr(L-H_F\ge1)\ge c\ell^{-1/2}.                \tag{1}
$$
De hecho con al menos esa probabilidad ningún óptimo libre alcanza la última fila.

Fijemos primero la duración $u=T-1$. En las primeras $i$ filas denotemos por $F_i(x)$ el libre hasta $x$, $0\le x\le u$. Es no decreciente en $i$. Las diferencias $W_i=F_i-F_{i-1}$ para $i\ge2$ suben en las marcas de $i$ y bajan, con reflexión en cero, en los aumentos de $F_{i-1}$. A su vez $F_i$ aumenta en las marcas de $i$ y en los aumentos de $F_{i-1}$ que encuentran $W_i=0$. Es la recurrencia de [91, §1] con ninguna entrada externa y valores iniciales nulos.

En particular la ley de $W_i(u)$ decrece estocásticamente con $i\ge2$. Comparando en las mismas filas un sistema desde la primera y uno desde la segunda, los aumentos de la salida en la segunda del que empieza antes incluyen todos los del otro. Si se tiene esta inclusión para la entrada de una fila, en ella la diferencia del sistema que empieza antes es menor o igual en todo instante por la recurrencia con reflexión. Se obtiene entonces la inclusión de los aumentos para la salida. Por inducción se compara $W_i$ del primero con la diferencia en la misma fila del segundo de ley $W_{i-1}$ para $i\ge3$. Usando [91, (1)] con $\lambda=1+\sqrt{m/u}$, se sigue
$$
       \mathbb E W_m(u)\le\frac{\mathbb E F_m(u)-u}{m-1}
                  \le\frac{2\sqrt{mu}}{m-1}\le4\sqrt\ell.
$$
Usemos [69, §2] en el orden original, sin reflejar tiempos ni etiquetas. En el tableau de inserción condicionemos en todas las longitudes salvo la primera del penúltimo nivel. Por [69, (4)] las posibilidades son equiprobables, y las desigualdades de entrelazamiento dan todo un intervalo de enteros cuyo extremo superior es $F_m(u)$. Así $W_m(u)$ es condicionalmente uniforme en $\{0,\ldots,D\}$ para cierto $D$. Por Jensen,
$$
              \Pr(W_m(u)=0)=\mathbb E\frac1{1+D}
                       \ge\frac1{1+2\mathbb EW_m(u)}.
$$
Independientemente, con probabilidad constante hay en el último intervalo unitario una marca de $m-1$ y ninguna de $m$. Una cadena que ya alcanza el libre en las primeras $m-1$ filas hasta $u$ puede sumar una marca. Toda cadena que alcanza la última fila tiene peso a lo sumo $F_m(u)$, ya que no puede recoger ninguna marca en el tramo final. El plano se representa por las visitas en un sufijo o la cadena vacía, por [59, §2]. Esto prueba (1).

### 2. Suceso de tres filas

Sean tres relojes independientes y de tasa uno en $[0,b]$, $b$ grande, con etiquetas $1,2,3$. Sean $I_1=[0,b/4]$, $I_3=[3b/4,b]$ e $I_2=\varnothing$. Permitimos fijar cualquier constante $J\ge1$. Hay una constante numérica $C_*$ independiente de $J$ y un evento de probabilidad al menos $c_J/b$ en el cual valen las siguientes propiedades.

* Para cada $r=1,2,3$ y todo subintervalo $U$ con cualquier convención de puntas, el conteo $N_r$ cumple
$$
     \left|N_r(U)-|U|-\frac{4J}{\sqrt b}|U\cap I_r|\right|
                                                      \le C_*\sqrt b . \tag{2}
$$
* En cualquier cadena que recoja una marca en la primera fila en $I_1$ y otra en la tercera fila en $I_3$, y visite la fila intermedia, se puede ganar al menos una unidad si se permite omitir la intermedia. Se conservan las dos marcas especificadas y todo lo exterior al tramo entre ellas. La cadena nueva usa la primera fila y luego la tercera en ese tramo.

### 3. Construcción de la preferencia estricta

Tomemos todas las unidades $[n,n+1]$ con $n$ entero contenidas en $[b/3,2b/3]$. Para cada una imponemos estos tres sucesos independientes en los relojes originales.

* En la unidad hay exactamente dos marcas en total, una de la primera fila en la primera mitad y una de la tercera en la segunda.
* Sobre $[0,n]$, en toda cola $[x,n]$ el libre coincide con la cuenta de la primera fila.
* Sobre $[n+1,b]$, en todo prefijo $[n+1,y]$ el libre coincide con la cuenta de la tercera fila.

Las puntas interiores variables de las colas y prefijos admiten ambos lados. En efecto la condición de cada lado equivale a la del intervalo completo, prolongando con las marcas de la fila extrema o anteponiéndolas. Por [70, (4)] con $h=2$, invirtiendo tiempo y letras a izquierda, la probabilidad conjunta está entre $c/b^2$ y $C/b^2$. Para cualquier subintervalo que abarque la unidad, el libre se obtiene recogiendo todas las marcas de la primera fila antes, las dos especiales y todas las de la tercera después. Todo óptimo ha de recoger las dos especiales, ya que cada lado está bloqueado por separado. Esto hace incompatibles los sucesos de unidades distintas al considerar la caja entera. Además ninguna cadena que recoja ambas marcas especiales puede visitar la fila intermedia dentro de la caja. El reemplazo sobre el subintervalo entre las dos marcas de §2, con ellas incluidas, da la segunda propiedad. El suceso para una unidad se conserva si se añaden marcas de la primera fila en $I_1$ y de la tercera en $I_3$. En cada lado la cota superior para cualquier cadena aumenta a lo sumo en la cantidad añadida, y la cuenta de la fila elegida aumenta en toda esa cantidad.

### 4. Control de las oscilaciones y de las intensidades

Dado el ensayo favorable de una unidad, con probabilidad condicional al menos $1/2$ todas las cuentas en cualquier subintervalo se apartan de sus duraciones en a lo sumo $C_0\sqrt b$ para una constante numérica. Para justificarlo basta tratar un lado de longitud $v\asymp b$, orientado desde la unidad, y el condicionamiento $E_2(v)$ de [70, §2]. Partimos ese lado en intervalos $[w,2w]$ con $w=v/2^j$, $j=1,\ldots,\lfloor\log_2 v\rfloor$, y un resto inicial de longitud en $[1,2)$. En un intervalo diádico, el condicionamiento exige $E_2(w)$, que es independiente de los incrementos del intervalo. Al mayorar la probabilidad de un suceso de estos incrementos bajo el condicionamiento, se paga por tanto a lo sumo $C v/w$ por [70, (4)]. Para cada fila, por la desigualdad de Doob en cuarto momento aplicada al conteo centrado, la probabilidad condicional de que la oscilación centrada exceda $K\sqrt v(w/v)^{1/8}$ está acotada por
$$
               C\frac vw\,\frac{w+w^2}{K^4 v^2(w/v)^{1/2}}
                              \le C'K^{-4}(w/v)^{1/2}.
$$
El resto se trata con $w=1$ en la estimación y costo $Cv$ por condicionar. Sumamos las probabilidades en todos los intervalos, filas y lados, tomando $K$ grande. La suma de los umbrales es a lo sumo $C K\sqrt v$ por lado. Dentro de la unidad especial la oscilación es acotada. Se obtienen las cotas para ambos límites en cada marca tomando límites laterales. Por incompatibilidad, la unión de los ensayos favorables con estas cotas tiene probabilidad al menos $c/b$.

Añadamos, independientemente, Poisson de tasa $4J/\sqrt b$ en la primera fila en $I_1$ y en la tercera en $I_3$. Sus oscilaciones centradas sobre cualquier subintervalo son $\le\sqrt b$ con probabilidad tendiente a uno para $b\to\infty$ a $J$ fijo, por Doob en segundo momento. Así bajo las intensidades aumentadas se obtiene la unión de los sucesos de §3 con (2) con probabilidad al menos $c'/b$ para $C_*=C_0+2$. Si $N=N_1(I_1)+N_3(I_3)$, la densidad de esta ley respecto de la original es
$$
                   e^{-2J\sqrt b}(1+4J/\sqrt b)^N .
$$
En (2) se tiene $N\le b/2+2(J+C_*)\sqrt b$, por lo cual la densidad es a lo sumo $\exp(8J(J+C_*))$. Volviendo a la ley inicial se concluye §2.

---

<a id="capitulo-94"></a>

## [94] Minoración del defecto en los mismos relojes

Combinamos el evento local de [93, §2] con una modificación en las filas recorridas por una trayectoria óptima. Aunque las filas se escogen con los relojes, en la nueva configuración su posición se determina con multiplicidad acotada. La pérdida se suma en intervalos disjuntos de un único óptimo.

### 1. Resultado

Con la notación y los parámetros de [92, (1)], para $2\le m\le\ell^\nu$, en una caja determinista y con $H_G$ la altura de [59, §1] con piso cero,
$$
     c_\nu(m/\ell+\ell^{-1/2})
       \le \mathbb E(L-H_G)\le \mathbb E(L-V)
       \le C_\nu(m/\ell+\ell^{-1/2}).                            \tag{1}
$$
Se admite todo perfil entre semilla y plano aun elegido según los relojes. Para $m=1$ los defectos son nulos. En particular
$$
                   c/\ell\le v(\ell)\le C/\ell                  \tag{2}
$$
para $\ell$ grande, por [67, (1)] como en [92, §1]. En (1) la estimación del defecto no precisa conocer la forma.

El extremo superior es [92, (1)]. Para el inferior basta usar el plano $F$ y por [93, (1)] podemos suponer $m\ge\sqrt\ell$. Consideramos un óptimo del plano en $[0,T]$, $T=m\ell$, obtenido por una selección medible determinista entre los maximizadores, por ejemplo con orden lexicográfico de las listas de índices de marcas. Fuera de las excepciones que precisaremos es una cadena no vacía que visita todas las filas desde su primera etiqueta hasta $m$ por [59, §2]. Representamos su etiqueta en función del tiempo como en [92, §1], partiendo de la primera etiqueta y conservando la última al final.

### 2. Cotas simultáneas para cortar o reconstruir un tramo

Usamos un evento $\mathcal R$ de probabilidad $1-O_D(\ell^{-D})$ con $D$ grande según $\nu$. Se obtiene con las propiedades siguientes.

* Se tiene $H_F\ge V\ge T+m\sqrt\ell$ por [90, §2] pues $m\ge\sqrt\ell$. Por [61, (2)] todo óptimo del plano omite al comienzo menos de $C_D\log(2+\ell)$ filas. En las filas restantes da un óptimo de visitas completas, pues el plano realiza cualquier cadena de ese sufijo.
* En todos esos sufijos, para todos los óptimos y sus cortes, cada grupo consecutivo de al menos $M$ filas tiene duración entre $\ell/3$ y $3\ell$ por fila, con $M=\lceil\log^{C_1}(2+\ell)\rceil$ y $C_1$ suficientemente grande. Es el argumento de [90, §2] tomando pendiente inicial $T/(m-h)$ con $h$ omisiones, que es $(1+o(1))\ell$. En [90, (3)] se usa sólo la cota superior en las partes y la inferior en el todo. Esta última es para las visitas sobre el intervalo abierto y se aplica ya que en el sufijo la trayectoria es óptima para las visitas con los cortes heredados. Cualquier reemplazo con las visitas a esas filas se puede concatenar. Se parte así de las mismas cotas simultáneas. En particular para $A>1$ fijo, en cualquier intervalo de longitud $\le 2A\ell$ la etiqueta va de $a$ a $d$ con $n=d-a+1\le M+2$ para $\ell$ suficientemente grande, pues las filas estrictamente interiores se atraviesan allí.
* Exigimos las cotas de huecos y cuentas de [44, (4a)] para $n\le M+2$. Con $u=C_D\log(2+\ell)$ suficientemente grande cada intervalo de longitud $u$ en cada fila tiene una marca interior y los de longitud $\le nu$ tienen a lo sumo $C n u$ marcas de esa fila. Las condiciones son simultáneas por Chernoff y vacío de Poisson.

En una franja de duración $b\ge A\ell$ y $n\le M+2$ filas, cualquier lista de cortes de tiempo que la reparta entre las filas se puede corregir para que recoja al menos una marca en cada fila con costo $\le C n^2 u$. En efecto se usa [44, §3] trasladando cada corte en a lo sumo $nu$ para que toda duración sea al menos $u$, lo que es posible ya que $b\ge nu$. Sólo se usó la tercera condición y no se requiere que la duración media por fila sea comparable a $\ell$. Conservamos las puntas temporales de la franja. Este costo es $o(\sqrt b)$ uniformemente.

### 3. Muchos intervalos de recorrido moderado

Elijamos una constante grande $A$, pongamos $p=\lfloor m/A\rfloor$ y dividamos $[0,T]$ en $p$ tramos de duración $b=T/p$ entre $A\ell$ y $2A\ell$. Con probabilidad tendiente a uno, al menos $c_0p$ tramos de la cadena elegida tienen las dos propiedades siguientes para constantes fijas $B,K,c_0>0$.

* Entre las etiquetas de sus extremos, ambas incluidas, hay $n$ filas con $3\le n\le B$.
* En cada una de esas filas, en todo subintervalo del tramo, la cuenta difiere de la duración en a lo sumo $K\sqrt b$.

Lo demostramos por conteo sobre todas las listas no decrecientes $a_0,\ldots,a_p$ de etiquetas de frontera. Hay a lo sumo $\binom{m+p}{p+1}\le(C A)^{2p}$ posibilidades. Fijada la lista, tomemos $n_j=a_j-a_{j-1}+1$ y sea $L_j$ el libre sobre esas $n_j$ filas en el tramo $j$. Son independientes para la lista fija, por usar intervalos de tiempo disjuntos, y $\sum n_j\le m+p$. Basta ensayar listas con $n_j\le M+2$ en virtud de §2.

Por [91, (1)] para constantes numéricas $\alpha>0,C$ se tiene uniformemente para $1\le n\le b$,
$$
             \mathbb E\exp\!\left(\alpha
            \frac{L_n(b)-b-2\sqrt{nb}}{\sqrt b}\right)\le C.     \tag{3}
$$
En ese mayorante tomamos $\lambda=1+\sqrt{n/b}$. El Poisson tiene media $b+\sqrt{nb}\le2b$ y la suma de las geométricas tiene media $\sqrt{nb}$. El logaritmo de la transformada del Poisson centrado en $x=2\alpha/\sqrt b$ es $\lambda b(e^x-1-x)\le C'\alpha^2$. Para la suma centrada es
$$
 n\{-\log(1-y)-x/(\lambda-1)\},\qquad y=(e^x-1)/(\lambda-1).
$$
Se tiene $y\le C'\alpha/\sqrt n\le1/2$ con $\alpha$ chico y $n(y^2+x^2/(\lambda-1))\le C''\alpha^2$. Se concluye por Cauchy–Schwarz. Por (3) y unión sobre las listas, salvo probabilidad $e^{-p}$,
$$
          \sum_j (L_j-b)/\sqrt b
                    \le 2\sum_j\sqrt{n_j}+C_2 p\log(2A)         \tag{4}
$$
simultáneamente para las listas ensayadas, con $C_2$ numérico.
Para la cadena elegida el lado izquierdo es al menos $m\sqrt{\ell/b}=p\sqrt{m/p}\ge p\sqrt A$ en $\mathcal R$, pues la parte recogida en cada tramo está acotada por $L_j$. Tomemos $A$ tan grande que $C_2\log(2A)+2\sqrt2\le\sqrt A/2$. Si $q$ es el número de $j$ con $n_j\ge3$, se tiene $\sum\sqrt{n_j}\le\sqrt2 p+\sqrt{q(m+p)}$. Por (4), $q\ge c_3 p$ para una constante numérica $c_3>0$. Se escoge $B$ grande para que $(m+p)/B\le c_3 p/4$. En un tramo fijo con $n_j\le B$, por Doob en segundo momento la probabilidad de violar la segunda propiedad es $\le C B/K^2$. La probabilidad de violarla en al menos $c_3p/2$ de esos tramos de una lista fija se acota por $2^p(C B/K^2)^{c_3p/2}$ para $K$ grande. Otra unión sobre las listas, escogiendo $K$ después de $A,B$, prueba la afirmación con $c_0=c_3/4$.

### 4. Remuestreo y comparación física

Fijemos un tramo $j$ y un índice $i$ de $1$ a $m-2$. Denotemos por $D_{ji}$ el evento de $\mathcal R$ en que este tramo satisface las dos propiedades del §3 y su etiqueta inicial elegida es $i$. Remuestreamos los relojes completos de las filas $i,i+1,i+2$ sólo en el tramo, independientemente de todo el ambiente anterior. Denotemos por primas al ambiente y a los valores nuevos. Exigimos el evento de [93, §2] en las tres filas nuevas con $J$ grande a elegir, y también $\mathcal R'$.

Afirmamos que todo óptimo del plano en el nuevo ambiente recoge una marca de la fila $i$ en el primer cuarto del tramo y una de la fila $i+2$ en el último cuarto. Para demostrarlo supongamos $D_{ji}$ en el ambiente inicial.

Primero, conservemos el óptimo inicial fuera del tramo. Su peso anterior dentro es a lo sumo $b+BK\sqrt b$ sumando las cotas del §3 sobre una partición de tiempo en sus $n$ filas. En el ambiente nuevo asignemos un tercio a cada una de las tres primeras filas y duración cero a las restantes hasta la etiqueta de salida. Se recogen al menos $b+(2J-3C_*)\sqrt b$ marcas por [93, (2)], antes de exigir todas las visitas. Por §2 en $\mathcal R'$ se pueden incluir todas las filas de la franja perdiendo $o(\sqrt b)$. Se conserva el sufijo de columnas visitadas y así
$$
              H'_F\ge H_F+(2J-3C_*-BK-o(1))\sqrt b .             \tag{5}
$$
Ahora consideremos un óptimo nuevo que no recoja alguna de las dos marcas requeridas. En su propia franja de filas, de altura $\le M+2$ por $\mathcal R'$, tomemos la partición del tramo según sus cortes. Usemos la misma partición en el ambiente anterior. Para una de las tres filas cambiadas, en su intervalo de duración $x$ recogía a lo sumo $x+(J+C_*)\sqrt b$ en el ambiente nuevo y se puede recoger al menos $x-K\sqrt b$ en el anterior. El término $J$ se usa sólo en las filas primera y tercera si se recogió alguna marca en el cuarto correspondiente. Si no se recogió, basta usar [93, (2)] sobre lo que queda del intervalo quitando ese cuarto, de duración a lo sumo $x$. En la fila intermedia no hay tal término, y una fila ausente de la franja nada cuesta. En todas las otras filas permanecen los mismos relojes. Así el exceso del peso nuevo sobre el peso anterior obtenible con esa partición es a lo sumo $(J+3(C_*+K))\sqrt b$. Al corregir la partición en el ambiente anterior y concatenar con el exterior de esa cadena nueva se realizan todas las visitas de su sufijo. Esto da
$$
              H'_F\le H_F+(J+3(C_*+K)+o(1))\sqrt b,              \tag{6}
$$
contradiciendo (5) para $J>6C_*+(B+3)K+1$ y $\ell$ grande. Las comparaciones valen aunque las dos trayectorias visiten sufijos diferentes o empiecen a recoger marcas dentro del tramo.

### 5. Regreso a la ley original y suma

En un ambiente cualquiera definimos $B_{ji}$ como el evento en que se cumple [93, §2] en la terna del tramo, y el óptimo del plano elegido por la regla fija recoge ambas marcas requeridas. Para $j$ fijo la etiqueta de ese óptimo en el centro del tramo se encuentra en $[i,i+2]$ en cada $B_{ji}$, de modo que
$$
           \sum_{i=1}^{m-2}{\bf1}_{B_{ji}}\le
                   3{\bf1}_{\bigcup_i B_{ji}} .
$$
Si no hay marca elegida se toman todos estos eventos falsos. Por §4 y [93, §2],
$$
       \Pr(B_{ji})=\Pr(B'_{ji})\ge (c_J/b)\Pr(D_{ji})
                                           -\Pr((\mathcal R')^c).
$$
Se usó que el evento local de los relojes nuevos es independiente del ambiente anterior y que para $i,j$ deterministas el nuevo ambiente tiene la ley original. No se impuso independencia a $\mathcal R'$.
En cada tramo con algún $B_{ji}$, la cadena elegida necesariamente visita $i+1$ entre las marcas requeridas, por las visitas consecutivas de [59, §2]. Aplicamos el segundo punto de [93, §2] en una de esas ternas por tramo. Los reemplazos ocurren en subintervalos disjuntos y todos se realizan en una sola cadena libre, conservando su orden. Así
$$
       L-H_F\ge\sum_{j=1}^p{\bf1}_{\bigcup_i B_{ji}} .
$$
Tomando esperanzas, usando que $\sum_{j,i}\Pr(D_{ji})\ge c_0 p(1-o(1))$ por §3 y escogiendo $D>\nu+3$ en §2 se deduce
$$
       \mathbb E(L-H_F)\ge
             \frac{c_J c_0p}{3b}(1-o(1))-O_D(pm\ell^{-D})
                                            \ge c' m/\ell .
$$
Esto completa la prueba de (1) y (2).

---

<a id="capitulo-96"></a>

## [96] Ley armónica del costo en una terna

Calculamos el costo en el modelo local de dos lados alrededor de una transición que salta una fila. La función armónica se obtiene contando las longitudes iniciales compatibles con el empate final. Damos un argumento de conteo para el coeficiente de esta ley. No se supone todavía que la ley local describa una omisión en una caja grande.

### 1. El peso de las dos longitudes

Sean $P,N,Q$ tres contadores independientes de Poisson de tasa uno desde cero. Para $x\ge0$ pongamos
$$
    T(x)=\max_{0\le z\le x}\{Q(z)+N(x)-N(z)\},
    \qquad I=T-Q,\qquad J=P-T,\qquad
          E(x)=\{\min_{[0,x]}J\ge0\}.
$$
Podemos usar tiempos continuos con ambos límites en las marcas. $T$ es el libre en las dos filas de orden $Q,N$. El suceso $E(x)$ es el de [70, §2] en las filas de orden $Q,N,P$. En efecto, el libre se logra con $P$ si y sólo si esto vale en todos los prefijos, o equivalentemente $P$ domina a $T$ en ellos.

Se leen estas marcas en orden temporal inverso sobre un intervalo de duración $x$, con filas en orden $P,N,Q$. Las alturas iniciales para la recurrencia libre son $a,a+u,a+v$ con $0\le u\le v$ enteros. Entonces las tres alturas terminales son iguales si y sólo si
$$
                E(x),\qquad u\le J(x),\qquad v\le J(x)+I(x).    \tag{1}
$$
En efecto, la primera termina en $a+P(x)$. La tercera es el mayor entre $a$ más el libre en las tres filas, $a+u+T(x)$ y $a+v+Q(x)$, al invertir orden y tiempo. Entre ellas queda la segunda por monotonía. El número de posibilidades para $(u,v)$ en (1) es por tanto
$$
     {\bf1}_{E(x)} h(I(x),J(x)),\qquad
                       h(i,j)=(1+j)(1+i+j/2).                   \tag{2}
$$

En el orden temporal original una letra $P$ aumenta $J$, una $N$ aumenta $I$ y disminuye $J$, y una $Q$ disminuye $I$ si $I>0$ y en otro caso disminuye $J$. Los movimientos tienen una unidad en las coordenadas que cambian. Se mata la trayectoria al bajar $J$ de cero. El polinomio $h$ es armónico para la cadena de letras equiprobables, asignando cero al estado muerto. En efecto para $i\ge1$
$$
       h(i,j+1)+h(i+1,j-1)+h(i-1,j)=3h(i,j),
$$
y para $i=0$ se sustituye el último sumando por $h(0,j-1)$, igual a $h(-1,j)$ por la fórmula. Con $h(0,0)=1$, (2) define una densidad consistente en todo horizonte. Se puede condicionar en la cantidad de letras para ver la propiedad de martingala en tiempo continuo. Denotemos por $\mathbb P^h$ la ley así definida. Los tiempos superpuestos siguen siendo de Poisson de tasa tres y en $(i,j)$ una letra que lleva a $(i',j')$ tiene probabilidad $h(i',j')/(3h(i,j))$. Si además se registra el par de (1) a horizonte fijo, se lo elige uniformemente entre los admitidos.

### 2. Control del extremo lejano

Para $x\ge1$ vale
$$
             \mathbb E^h\frac{1}{1+J(x)}\le C x^{-1/2}.          \tag{3}
$$
Por (2) el lado izquierdo es $\mathbb E[{\bf1}_{E(x)}(1+I(x)+J(x)/2)]$. En $E(x)$ se tiene $I+J=P-Q\ge0$. La probabilidad ordinaria del evento es $\le C/x$ por [70, (4)]. Bajo ese evento $\mathbb E[|P(x)-Q(x)|\mid E(x)]\le C\sqrt x$ por [93, §4]. En detalle, allí el fallo de la cota de oscilación de las cuentas centradas por $C K\sqrt x$ en el lado de duración $x$ se acota por $C' K^{-4}$ para $K\ge1$, integrable en $K$. Esto prueba (3).

En particular, para el par uniforme de (1) y $B\ge0$,
$$
     \mathbb P^h\{\min(J(x)-u,J(x)+I(x)-v)\le B\}
                                 \le C(1+B)x^{-1/2}.             \tag{4}
$$
Dados $I=i,J=j$, los pares con holgura chica son a lo sumo $(1+B)(2j+i+2)$. Se divide por $h(i,j)$ y se usa (3).

### 3. Cola del costo

Denotemos por $m_x$ el mínimo de los valores de $J$ inmediatamente después de las letras $N$ hasta $x$, con mínimo vacío infinito. Sea $m_\infty=\lim_{x\to\infty} m_x$ y $q_r=\mathbb P^h(m_\infty\ge r)$, $r\ge0$ entero. Entonces
$$
        0\le\mathbb P^h(m_x\ge r)-q_r\le C r x^{-1/2}.           \tag{5}
$$
Para $j\ge r$ la probabilidad bajo la ley transformada de no bajar nunca de $r$ desde $(i,j)$ es al menos $h(i,j-r)/h(i,j)$. Para cada horizonte finito se integra la densidad de la transformada en la supervivencia por encima de $r$, y se minora el numerador por la función armónica trasladada, de media $h(i,j-r)$. Se toma límite decreciente. La probabilidad complementaria es a lo sumo $C r/(1+j)$, cota que también vale para $j<r$. Aplicando Markov en $x$ y (3) queda (5).

Desde $(0,r)$ la probabilidad de no bajar nunca de $r$ es exactamente $1/h(0,r)$. En el cálculo anterior, trasladando desde ese estado, el exceso del numerador sobre la función trasladada es en promedio
$$
 \mathbb E\left[{\bf1}_{E(x)}
       \big(h(I(x),J(x)+r)-h(I(x),J(x))\big)\right]
                                  \le C_r x^{-1/2}.
$$
Se usó la misma estimación que en (3) y se deja $x\to\infty$ con $r$ fijo.

Para $r\ge1$, en $\{m_\infty\ge r\}$ se sube a $J=r$ con $I=0$ antes de la primera $N$. En efecto una $N$ por debajo de ese nivel está prohibida, y la probabilidad transformada de evitar $N$ durante las primeras $n$ letras es a lo sumo $C(1+n)^2(2/3)^n$ por la densidad. Cada primera bajada a $r-1$ tras una subida a $r$ en ese evento ocurre por $Q$ desde $(0,r)$, y la subida siguiente vuelve a $(0,r)$. Casi seguramente sólo hay un número finito de esas vueltas por la propiedad de Markov y la probabilidad positiva de permanecer desde allí arriba de $r-1$. La posibilidad de evitar $N$ indefinidamente después de un prefijo finito también tiene probabilidad cero.

### 4. Conteo de los prefijos

Consideremos en la ley ordinaria de letras la probabilidad de llegar por primera vez al nivel $r$ desde cero sin morir ni usar $N$. Es $1/U_{r+1}$, donde
$$
            U_0=0,\qquad U_1=1,\qquad U_{j+1}=3U_j-U_{j-1}.
$$
Desde $J=l$, $0\le l\le r$, con $I=0$, es $U_{l+1}/U_{r+1}$, resolviendo la ecuación de un paso con valores cero en $-1$ y uno en $r$. Para bajar desde $(0,r)$ legalmente por primera vez a $r-1$, la trayectoria trasladada es una palabra que sobrevive y termina en $(0,0)$, seguida de $Q$. Su masa total es
$$
   G=\sum_{a\ge c\ge0}
       \frac{(2a+c)!}{3^{2a+c+1}a!a!c!}
                     \frac{(a-c+1)(a-c+2)}{(a+1)^2(a+2)}.        \tag{6}
$$
En efecto al final $P=Q=a$, $N=c$, pues $I=J=0$, y $c\le a$ por $T\ge N$. En RSK para las letras $Q,N$ la primera longitud en cada prefijo es $T$. El tableau de inserción final de forma $(a,c)$ es único con estos totales, con la primera fila de letras $Q$ y la segunda de letras $N$. Por la biyección de [69, §2], el registro y las posiciones de $P$ equivalen a una trayectoria de tres longitudes débilmente ordenadas hasta $(a,a,c)$, imponiendo $P\ge T$. Se aplica el determinante de ese apartado en tamaño tres y se multiplica por $3^{-2a-c-1}$, incluido el último $Q$. Esto da (6). La serie es una probabilidad, en particular $G\le1$.

Cada prefijo hasta la última subida a $r$ en §3 tiene bajo la ley transformada su probabilidad ordinaria multiplicada por $h(0,r)$. La probabilidad de la continuación requerida cancela este factor exactamente. Cada vuelta y nueva subida aporta $G U_r/U_{r+1}$. El caso $r=0$ es inmediato. Sumando los prefijos disjuntos con su continuación resulta
$$
                   q_r=(U_{r+1}-G U_r)^{-1}.                    \tag{7}
$$
La cola es exponencial pues la raíz mayor de $z+z^{-1}=3$ es $z=(3+\sqrt5)/2>1$ y $G\le1$.

### 5. La constante

Con dos copias independientes de la ley $\mathbb P^h$ y $C_x=\min(m_x^-,1+m_x^+)$ se tiene para enteros $k\ge1$,
$$
     \left|\mathbb E^h(C_x\wedge k)-\kappa\right|
                      \le C k^2 x^{-1/2}+C e^{-c k},
       \qquad \kappa=\frac1{(3+\sqrt5)/2-G}.                     \tag{8}
$$
Por (5) al sumar hasta $k$ se incurre en el primer error. La suma infinita de $q_r q_{r-1}$ para $r\ge1$ se calcula por (7). Si $D_r=U_{r+1}-G U_r$, se tiene $U_rD_{r-1}-U_{r-1}D_r=1$ por la recurrencia. Así la suma hasta $k$ es $U_k/D_k$ y su límite es $1/(z-G)$ con error exponencial.

Incluimos la evaluación de (6). Sean
$$
  \begin{aligned}
   p_a(c)&=\binom{2a+c}{c}(2/3)^{2a+1}3^{-c},& F_a&=\sum_{c=0}^a p_a(c),\\
   A_a&=\frac{\binom{2a}a}{2(a+1)4^a},& b_a&=\frac{(3a+1)!}{6(a+2)!(a+1)!\,a!\,27^a}.
  \end{aligned}
$$
Al restar $3(a+1)/2$ a $(a-c+1)(a-c+2)$ queda
$c f(c)-(2a+c+1)f(c+1)/3$ con $f(c)=3(c-a-2)/2$. Sumando con $p_a(c)$ entre $0$ y $a$, los términos de diferencia aportan $(3a+1)p_a(a)/2$. Sustituyendo en (6) se obtiene
$$
              G=\sum_{a\ge0}((A_a-A_{a+1})F_a+b_a).
$$
Por el tiempo del éxito $2a+1$ en ensayos de parámetro $2/3$, se tiene $F_a=\Pr({\rm Bin}(3a+1,1/3)\le a)$. Para $a\ge1$, agregando tres ensayos a $X\sim{\rm Bin}(3a-2,1/3)$,
$$
 F_a-F_{a-1}=\frac{8\Pr(X=a)-7\Pr(X=a-1)-\Pr(X=a-2)}{27}
                              =-\frac{\Pr(X=a-1)}{9a}.
$$
Al multiplicar por $A_a$ se obtiene $-b_{a-1}/9$. Como $A_a\to0$ y $F_0=2/3$, la suma por partes da $G=1/3+(8/9)\sum b_a$. Pongamos
$$
           C_a=\frac{(3a)!}{(a!)^3 27^a},\qquad
           R_a=\frac{243a}{8}+\frac{27}{4}+\frac9{4(a+1)}.
$$
Del cociente $C_{a+1}/C_a=(a+1/3)(a+2/3)/(a+1)^2$ se verifica $R_a C_a-R_{a+1}C_{a+1}=6 b_a$. Por Stirling, $a C_a\to\sqrt3/(2\pi)$ y $R_0=9$. Concluimos
$$
                        G=\frac53-\frac{9\sqrt3}{4\pi}.          \tag{9}
$$

---

<a id="capitulo-97"></a>

## [97] Llegadas de la canónica y datos exteriores en una transición rápida

Describimos la ley de los dos lados de un salto de tamaño dos de la cadena libre que retrasa los cruces. El error se mide en la esperanza de la suma sobre tales saltos. Se usan [69, (4)], [91]–[92] y el cálculo local [96]. La regla de lectura se justifica a continuación.

### 1. La cadena y la medida de las llegadas

Sea $L$ el libre de $m$ filas de relojes independientes de Poisson de tasa uno y duración $T=m\ell$. En un corte $t$ que divide las marcas en pasado y futuro, sean $X_a$ el libre en las primeras $a$ filas pasadas e $Y_a$ el de las filas futuras de $a$ a $m$. Ponemos $X_0=0$. La etiqueta canónica es el menor índice donde $X_a+Y_a$ es máximo, cambiándolo a cero si su altura pasada es cero. Al cortar junto a una marca especificamos a qué lado pertenece. Todas las sumas son realizables y su máximo es $L$.

Consideremos una marca de fila $r$ y usemos $X,Y$ excluyéndola de ambas partes. Sean $M_a=X_a+Y_a$, $M=\max_a M_a$, $z=X_r+1+Y_r$ y sea $d$ el primer índice $a\ge1$ con $X_a=X_r$. El libre con la marca es $\max(M,z)$. Justo después de la marca, los candidatos al menor índice se obtienen del primero que da $M$ si $M\ge z$ y de $r$ si $z\ge M$. Justo antes se cambia este último candidato por $d$ si $z\ge M$. En efecto para usar la marca se debe poder acceder a $r$ con altura $X_r$, y desde la marca se puede recoger $Y_r$. El primer índice que da $M$ no pertenece a $(d,r]$ si $d<r$, por monotonía de $Y$. Así, si después el menor índice es $r$, se recoge la marca y el anterior es $d$ con la convención de cero. En los demás casos no se recoge y la etiqueta se conserva. En particular la altura pasada en la etiqueta aumenta en uno en cada marca recogida, y se conserva en las demás. De cero al inicio llega a $L$ al final y las etiquetas de las marcas recogidas son no decrecientes. Esto construye una cadena óptima $\pi$ aun en presencia de empates.
Para $1\le i\le m$, a tiempo determinista $t$, definamos el evento
$$
 \begin{split}
   E_i&=\{X_i>X_{i-1},\quad M_a\le M_i\ (a<i),\quad
                                  M_a\le M_i+1\ (a>i)\},\\
   W_{i,h}&=\{X_{i+h}=X_i,\quad Y_{i+h}=Y_i\}
                       \qquad(0\le h\le m-i).
 \end{split}                                                     \tag{1}
$$
La inserción de una marca en $i+h$ produce una marca recogida con etiqueta anterior $i$ si y sólo si se cumple $E_i\cap W_{i,h}$. En efecto se necesita que $i$ sea el inicio de la meseta pasada y que $z$ gane estrictamente a todo $M_a$ para $a<i+h$. Para $h>0$, ensayar $a=i$ fuerza $Y_{i+h}=Y_i$ por integralidad. Luego basta (1) también para los índices intermedios, y el caso $h=0$ es directo.

Escribamos $\langle F\rangle_h$ para
$$
       \int_0^T\sum_{i=1}^{m-h}
                  \mathbb E[{\bf1}_{E_i\cap W_{i,h}} F(i,t)]\,dt. \tag{2}
$$
Para un test sobre la caja con la marca, $F(i,t)$ se evalúa **tras** insertar la marca, manteniendo $X,Y$ para las dos partes sin ella. (2) es la esperanza de la suma del test en $\pi$ sobre las llegadas de desplazamiento $h$ con predecesor positivo. Es la fórmula de Mecke, inmediata al condicionar en el número de puntos en la fila, distinguir uno en su lista uniforme y cancelar el factor de la elección con el factorial de la masa de Poisson. Por [92, (1)], $\langle 1\rangle_2\le C_\nu(m/\ell+\ell^{-1/2})$ pues cada llegada tal omite una fila distinta.

### 2. Dominio y test local

En lo que sigue fijamos
$$
  \ell^{3/2}\le m\le\ell^2,\quad D=\sqrt\ell,\quad
    q=m/\ell,\quad R=\ell^{1/10},\quad \Lambda=\log(2+\ell),
             \quad k=\lceil\Lambda^2\rceil,\quad B=\ell^{3/100}.
$$
Se entenderá siempre en (2) que $m$ es entero. En $h=2$ ponemos $j=i+2$ y restringimos por ahora las sumas e integrales a
$$
 \mathcal A=\{(i,t): 2\le i,\ j\le m-1,\ 
                T\ell^{-1/50}\le t\le T(1-\ell^{-1/50})\}.
$$
Se puede restringir más $\mathcal A$ a cualquier subconjunto determinista medible. Usaremos el subíndice $2,\mathcal A$ para (2) en esa región.
En la terna de $i$ a $j$ desde $t$ hacia el pasado, en una ventana de duración $R$, tomemos $P,N,Q$ en orden $i,i+1,j$. Hacia el futuro usamos $j,i+1,i$. Las dos lecturas excluyen la marca insertada. Con las variables de [96, §§1–3] denotemos por
$$
                 c=\max(0,\min(k,m_R^-,1+m_R^+))
$$
el costo truncado. Se aplica el piso cero también en las llegadas malas, donde las dos lecturas aisladas podrían tener mínimos negativos. En la ley armónica y en las llegadas buenas el piso no cambia el valor. Se usará ese test en cada llegada efectiva quitando su propia marca para hacer las dos lecturas. Afirmamos
$$
   \left|\langle c\rangle_{2,\mathcal A}
                    -\kappa\langle1\rangle_{2,\mathcal A}\right|
                           \le C q\ell^{-1/100}.                  \tag{3}
$$
Habrá además una clase de llegadas buenas, con masa de las restantes en $\mathcal A$ a lo sumo $C q\ell^{-1/100}$. En la caja con la marca, para cada llegada buena se cumplen las siguientes condiciones.

* La canónica está en $i$ desde $t-3R$ hasta justo antes de $t$, y en $j$ desde $t$ hasta $t+3R$. Recoge alguna marca de $i$ en $[t-3R,t-R)$ y de $j$ en $(t+R,t+3R]$.
* En $[t-R,t+R]$, entre las filas $i$ y $j$, el costo de exigir una marca en $i+1$ respecto del libre local es exactamente $c$. La canónica alcanza el libre local.
* Toda cadena de la caja de déficit respecto de $L$ a lo sumo $B$ pasa por $i$ a tiempo $t-R$ y por $j$ a tiempo $t+R$. Se permite cualquier etiqueta de corte compatible, es decir con las filas anteriores menores o iguales y las posteriores mayores o iguales.

Cada afirmación es sobre la trayectoria y los relojes de una caja determinista. No se afirma que la ley en una llegada escogida a posteriori sea la ley armónica.

### 3. Márgenes en los dos tableaux

Para un $t$ fijo en el rango indicado apliquemos [69, §2] al pasado y al futuro en orden reflejado, respectivamente, con $m$ letras en ambos. Sean $X^{[2]}_a,Y^{[2]}_a$ las segundas longitudes en los niveles correspondientes a $X_a,Y_a$ (cero si faltan). Salvo un conjunto de masa $\le C q\ell^{-1/4}$ bajo (2) con $h=2$ en $\mathcal A$, son mayores que $1000R$ todos los números
$$
 \begin{gathered}
 M_i-\max_{a<i}M_a,\qquad M_i-\max_{a>j}M_a,\qquad
       X_{j+1}-X_j,\quad Y_{i-1}-Y_i,\\
              X_i-X^{[2]}_{j+1},\qquad Y_j-Y^{[2]}_{i-1}.
 \end{gathered}                                                   \tag{4}
$$
En el suceso sumado son inicialmente $\ge-1$ por (1) y los entrelazamientos. Los dos primeros también dan márgenes en $X_i-X_{i-1}$ e $Y_j-Y_{j+1}$, respectivamente.
En cada tableau de duración $u$ el primer valor terminal con escalera $z$ satisface $z\le u+\Lambda^2(\sqrt{mu}+m)$ salvo fallo de potencia arbitraria por [91, (2)]. Se descarta ese fallo antes de sumar en índices e integrar, a costo despreciable pues $mT$ es polinómico. Para cada $i$ que verifica (1) con $h=2$ y tenga el margen ensayado $\le1000R$ hacemos un cambio con parámetro entero $1\le e\le\lfloor\ell^{47/100}\rfloor$.

* Para el primer o quinto margen se aumenta en $e$ la primera longitud $X_a$ en todos los $a\ge i$. Para el segundo o sexto se aumenta $Y_a$ en todos los $a\le j$.
* Para el tercero se aumenta $X_a$ en $a\ge j+1$ e $Y_a$ en $a\le j$, ambos en $e$. Para el cuarto se aumenta $Y_a$ en $a\le i-1$ y $X_a$ en $a\ge i$.

Se mantienen los entrelazamientos, $E_i$ y $W_{i,2}$. En el segundo caso de la lista todas las sumas aumentan por igual. El margen ensayado crece exactamente en $e$. Por [69, (4)] la masa de la imagen es al menos una constante por la de partida ya que
$$
                 e(\Lambda^2(\sqrt{mu}+m)+e)/u=o(1)
$$
para cada lado y el Vandermonde aumenta. En la imagen se mantiene como dato el índice $i$ de la suma. El intervalo de márgenes iniciales de longitud $1000R+1$ da a lo sumo $C R$ preimágenes contando el parámetro. Por (2), la cota para la masa total se obtiene multiplicando $\langle1\rangle_{2,\mathcal A}\le C q$ por $C R\ell^{-47/100}$ y agregando las excepciones. Esto prueba (4).

### 4. Borrar dos intervalos

Usaremos simultáneamente en $a=1,\ldots,m$ que los incrementos de los libres de prefijos y de sufijos en el sentido creciente, entre $t-3R$ y $t+3R$, excluida la marca, son a lo sumo $20R$ salvo fallo de potencia arbitraria. Lo justificamos para los prefijos, aplicando a los sufijos la inversión de tiempo y filas. En el mayorante estacionario de [91, §1] tomemos $\lambda=2$. A tiempo $v=t-3R$ el valor estacionario en cualquier $a$ es al menos la entrada $F_0(v)$ de media $2v$. Todo competidor que parte de un valor inicial en las filas tiene peso $\le\sum_{l\le m}Q_l+L_m(v)$, de orden a lo sumo $v+o(v)$ con el fallo admitido por [91, (2)], la cola de las geométricas y $v\gg m$. Luego simultáneamente existe una trayectoria estacionaria óptima que entra por la fuente en cada uno de esos extremos.

La trayectoria de la fuente a $(v,a)$ se cruza con una trayectoria libre desde el origen a $(v',a)$ para $v'=t+3R$. En efecto la primera empieza por entrar en la primera fila más tarde y acaba antes. En una fila, los dos intervalos cerrados de las particiones de tiempo tienen un punto en común, pues los tiempos de corte pasan de uno a otro orden. Intercambiando las colas obtenemos
$$
               L_a(v')-L_a(v)\le F_a(v')-F_a(v).
$$
En esta operación se pueden usar cortes sin marcas interiores de frontera salvo en la salida de la fuente, tomando ambos límites en una marca para asignarla exactamente una vez por recorrido que la recoge. Más explícitamente se puede dividir el tiempo en las posiciones antes y después de las marcas de la palabra superpuesta, incluyendo las de la fuente, con aristas de peso uno en su fila y cero en las demás. Los cambios de fila tienen peso cero. Los caminos en esa rejilla se encuentran en un vértice y el intercambio conserva el peso total. El lado derecho es Poisson de media $12R$ por [91, §1]. Chernoff y unión dan el resultado.
Sea $\mathcal R$ este evento de incrementos. Podemos incluir en él que cada reloj tenga marcas en todo intervalo de longitud $C_0\Lambda$, y a lo sumo $C_1\Lambda$ en cualquier intervalo de esa longitud, con fallo $O_A(\ell^{-A})$ para $A$ arbitrario fijado de antemano. Consideraremos como evento aparte $\mathcal C$ que cada reloj de la terna en cada mitad de duración $R$ tenga a lo sumo $2R$ marcas, con fallo exponencial en $R$.

Ponemos $X^0_a$ para las primeras longitudes justo antes de $t-R$ e $Y^0_a$ para las del futuro después de $t+R$. La segunda longitud de cada restricción exterior se indica con el mismo superíndice $0$. En cada tableau fijamos todas las longitudes salvo
$$
             X^0_{i+1},X^0_j \quad\text{e}\quad
             Y^0_{j-1},Y^0_i
$$
respectivamente. Se requiere que los datos fijados sean de alguna configuración admisible. Con $x=X^0_i$, $y=Y^0_j$, impongamos a esos datos el evento $\mathcal D_i$ siguiente,
$$
 \begin{gathered}
    x+y-\max_{a\notin[i,j]}(X^0_a+Y^0_a)>500R,\qquad
    X^0_{j+1}-x>500R,\quad Y^0_{i-1}-y>500R,\\
            x\ge X^{0,[2]}_{j+1},\qquad y\ge Y^{0,[2]}_{i-1}.
 \end{gathered}                                                   \tag{5}
$$
En el evento sumado en (2) con (4) y $\mathcal R$ se cumple (5), pues las segundas longitudes sólo pueden crecer al agregar tiempo en el sentido de lectura y cada primera longitud varía en a lo sumo $20R$. Cada suma disminuye entre cero y $40R$, de modo que el primer margen puede caer en a lo sumo $40R$. Por monotonía, (5) implica además $x-X^0_{i-1}>500R$ e $y-Y^0_{j+1}>500R$.

En (5), por los entrelazamientos, todas las elecciones
$$
 (X^0_{i+1},X^0_j)=(x+u^-,x+v^-),\quad
 (Y^0_{j-1},Y^0_i)=(y+u^+,y+v^+),\qquad 0\le u^\pm\le v^\pm\le 3R
                                                                    \tag{6}
$$
son legales, con exactamente la misma masa por [69, (4)] pues no se varía ningún nivel terminal. Si se cumple el empate $W_{i,2}$, en $\mathcal R$ los incrementos en (6) son a lo sumo $20R$ antes de usar $\mathcal C$. La fila $i$ a izquierda sólo aumenta con sus propias marcas ya que la anterior permanece por debajo de $x$. Lo mismo pasa en $j$ a derecha. Así en $\mathcal C$ el empate implica incluso $v^\pm\le2R$.

### 5. Identificación de la medida

En $\mathcal D_i\cap\mathcal R\cap\mathcal C$, la conjunción $E_i\cap W_{i,2}$ equivale a las dos condiciones [96, (1)] para las lecturas de §2 con sus propias diferencias exteriores $u^\pm,v^\pm$. En efecto, las ternas evolucionan sin entrada de la fila anterior por el margen de §4. La condición de los dos empates se reduce entonces a [96, (1)]. Si se cumplen ambos empates, los competidores en $a\notin[i,j]$ están en desventaja por (5) y $\mathcal R$. También $X_i>X_{i-1}$. Esto da la equivalencia.

Denotemos por $\mathcal T_i$ el evento de las dos condiciones de [96, (1)], calculadas sólo con las dos ternas y las cuatro diferencias. El evento
$$
                     \mathcal D_i\cap\mathcal C\cap\mathcal T_i    \tag{7}
$$
es por tanto equivalente al sumado en (2) con $h=2$ salvo las excepciones de (4), $\mathcal R$ y $\mathcal C$. Se reemplazan los indicadores en la medida **sin condicionar** dentro de la integral y suma. La masa total de sus diferencias absolutas es $\le C q\ell^{-1/4}$ por §3 y la cota polinómica de $mT$.

Dado el exterior de (5), el peso condicional de cada elección de (6) tiene un factor común $\omega$ que sólo depende de ese exterior. Los dos tríos de relojes interiores en los intervalos abiertos son independientes entre sí y del exterior. En (7), por $\mathcal C$ las opciones requeridas en $\mathcal T_i$ tienen $v^\pm\le2R$. Se suman todas dentro del rango de (6). Por (2) de [96] el resultado sobre cualquier test de los dos tríos y las diferencias es $\omega$ por su integral en dos copias independientes de la ley armónica con sus pares uniformes, con el indicador de $\mathcal C$. El fallo de $\mathcal C$ bajo esa ley también es exponencialmente chico en $R$, por Chernoff y el crecimiento polinómico de la densidad [96, (2)] en las cuentas. Se puede descartar antes de sumar sobre $i$ e integrar en $t$, pues $\omega\le1$. Al comparar con el test uno, la masa total del factor exterior es $\langle1\rangle_{2,\mathcal A}+O(q\ell^{-1/4})\le C q$.

Así cualquier test de módulo $\le k$ de esos datos locales, el mismo en todas las llegadas, tiene integral en (2) con $h=2$ sobre $\mathcal A$ igual a $\langle1\rangle_{2,\mathcal A}$ por su media en las dos leyes armónicas, con error de módulo $\le C k q\ell^{-1/4}$. Aplicando [96, (8)] queda (3). Por [96, (4)] podemos retener además en ambas lecturas las holguras
$$
                J(R)-u>B,\qquad J(R)+I(R)-v>B                  \tag{8}
$$
con costo en masa a lo sumo $C q((1+B)/\sqrt R+\ell^{-1/4})$. Llamamos buenas en $\mathcal A$ a las llegadas que verifican (7), $\mathcal R$ y (8), en el ambiente con la marca distinguida quitada. Esto da la cota anunciada para la masa restante.

### 6. Significado de una llegada buena

Pongamos de nuevo la marca en $j$. En la caja completa el peso máximo es
$$
                    x+P^-(R)+1+P^+(R)+y.                       \tag{9}
$$
Por (5) y $\mathcal R$, entre $t-3R$ y $t+3R$ cualquier corte en una fila $a\notin[i,j]$ tiene peso total a lo sumo $x+y-500R+40R+1$, aun contando la marca insertada. Ninguna cadena de déficit $\le B$ admite tal etiqueta. La canónica pasa de $i$ a $j$ justo en la marca y por monotonía permanece en esas filas en los tramos indicados en §2. La convención de etiqueta cero antes de recoger una marca no interviene porque, por el acierto de huecos, una cadena óptima no puede esperar tanto para recoger su primera marca. Las marcas de los dos tramos de duración $2R$ a los lados se recogen por maximalidad.

En el corte $t-R$, si se elige la etiqueta $i+1$ o $j$, la parte de la cadena hasta justo antes de $t$ tiene peso a lo sumo
$$
                     x+\max(u^-+T^-(R),v^-+Q^-(R)).
$$
Aquí se usó que la cadena permanece en la terna, y $T^-$ es la función de dos relojes de [96, §1]. Por (8) ese peso es menor que $x+P^-(R)-B$. El resto vale a lo sumo $1+P^+(R)+y$ por el empate futuro. Se contradice la tolerancia en (9). El argumento reflejado obliga a la etiqueta $j$ en el corte $t+R$. Esto prueba la última propiedad en §2.

El libre local en la terna a través de los dos intervalos vale $P^-(R)+1+P^+(R)$. Las dos cotas de [96, §1] y la marca insertada dan la mayoración y se alcanza permaneciendo en $i$ hasta saltar en esa marca a $j$. Para visitar la fila intermedia hay dos posibilidades.

* Si se la usa antes de $t$, sea $z$ la distancia al centro de la primera marca que se recoge en ella. Antes de esa marca se recogen a lo sumo $P^-(R)-P^-(z)$, y desde ella hasta el centro, a lo sumo $T^-(z)$. Se alcanzan ambas cotas, pues en la lectura inversa el libre de dos filas $Q,N$ que termina en una marca de $N$ necesariamente la usa. Se recoge luego la marca insertada y todas las de $j$ en la segunda mitad. Usar la intermedia en ambas mitades no puede mejorar el peso, por la cota de la segunda mitad.
* Si sólo se la usa después de $t$, la marca insertada se pierde. Tomando la última marca usada en la fila intermedia a distancia $z$ se obtiene la pérdida $1+J^+(z)$ por el mismo razonamiento en la otra lectura.

Al minimizar se obtiene el costo sin truncar de §2. La primera marca de $N$ a distancia $O(\Lambda)$ en la lectura pasada da costo $O(\Lambda)$ por las condiciones de $\mathcal R$. Por tanto el truncamiento no actúa y se prueba la propiedad restante. En particular los intervalos centrales $[t-R,t+R]$ de dos llegadas buenas son disjuntos.

---

<a id="capitulo-98"></a>

## [98] Incrementos en filas y en tiempo cerca de un corte óptimo

Encerramos los incrementos de un libre de Poisson entre dos sistemas estacionarios de pendientes próximas. La comparación usa las cotas de [90, §2], con las pendientes de las filas de entrada elegidas para ventanas mucho menores que la altura total. Servirá tanto para variar primeras longitudes de los tableaux como para desplazar épocas de salto a lo largo de un perfil.

### 1. Enunciado

Supongamos $\ell^{3/2}\le m\le\ell^2$, $T=m\ell$, $\Lambda=\log(2+\ell)$. Definimos
$$
 \begin{gathered}
 D=\sqrt\ell,\qquad H=\lfloor\ell^{1/100}\rfloor,\qquad
    B_0=D\ell^{1/4000},\qquad
       e=\ell^{-1/80},\qquad \beta=1+1/D .
 \end{gathered}
$$
Sean $X_a(t)$ el libre en las primeras $a$ filas en $[0,t]$ e $Y_a(t)$ el de las filas $a,\ldots,m$ en $[t,T]$, con las dos convenciones laterales en $t$. El déficit de una cadena es el libre total menos su peso. Escribimos $K$ en las cotas por una constante por una potencia fija de $\Lambda$, que puede cambiar entre fórmulas. Para todo $A>0$ las siguientes propiedades se verifican simultáneamente salvo fallo de probabilidad $O_A(\ell^{-A})$.

* En cualquier cadena de déficit $\le B_0$, todo grupo de $d\ge H/2$ filas consecutivas tiene, para cualquier elección compatible de los cortes como en [90, §2], una duración $v$ con
$$
 \left|\frac v{\ell d}-1\right|\le
      K\left(d^{-1/3}+\ell^{-1/60}+\sqrt{B_0/(d D)}\right).     \tag{1}
$$
La afirmación vale también para $d\ge M_0=\lceil\Lambda^{C_0}\rceil$ si el déficit es $\le D\Lambda^{C'}$ para $C'$ fijo y $C_0$ suficientemente grande según $A,C'$, sustituyendo $B_0$ por esa tolerancia.
* Para $a\ge\ell^{1/4}$ y $t$ en la zona $|t/(\ell a)-1|\le e$, se tiene
$$
  \left|X_{a+n}(t)-X_a(t)-nD\right|
          \le K D\sqrt n,\qquad 1\le n\le 10 H,\quad a+n\le m,   \tag{2}
$$
$$
  \left|X_a(t+u)-X_a(t)-\beta u\right|
          \le K(1+\sqrt u),\qquad 0\le u\le \ell H,\quad t+u\le T.
                                                                    \tag{3}
$$
En $Y$ se usa la misma afirmación en orden inverso en las filas y el tiempo. La zona en (2)–(3) admite la multiplicación de $e$ por cualquier constante fija ajustando las constantes en la prueba. En particular en un corte tras $a$ filas de una cadena de déficit $\le B_0$, si $a,m-a\ge 2\ell^{1/4}$, el tiempo de corte se encuentra en la zona de ambas caras $X_a,Y_{a+1}$ por (1).

### 2. Cadenas con déficit pequeño

En cualquier grupo de filas con sus cortes heredados el déficit respecto del libre local está acotado por el de la cadena entera, por reemplazo. Volvemos a [90, (3)] tomando una tolerancia $B$ igual a la de cada afirmación. Se comparan con la tangente de la duración media del tramo de $j$ filas las partes que deja el de $i\ge j/4$ filas y el tramo de $j$ entero. Se agrega $B$ en la desigualdad del peso inferior del tramo entero. El error en $|\sqrt{\theta_i/\theta}-1|$ pasa a ser
$$
                  K(j^{-1/3}+\ell^{-1/60})+C\sqrt{B/(jD)}.
$$
Por la misma sucesión de grupos decrecientes en razón geométrica, la suma de estos errores hasta el grupo deseado queda acotada por el lado derecho de (1), con $B$ en vez de $B_0$. Es $o(1)$ en ambos rangos para $C_0$ grande en el segundo. Las pendientes permanecen en el dominio de las tangentes y la multiplicación de los cocientes prueba (1).

### 3. Forzar la salida por el eje apropiado

En los mismos relojes de las filas ponemos los dos sistemas $F^\pm$ de [91, §1] con parámetros
$$
                  \lambda_\pm=1+(1\pm C_2 e)/D
$$
para $C_2$ fijo suficientemente grande. En esa construcción los incrementos temporales de cada salida son Poisson de la tasa correspondiente. En un tiempo determinista las diferencias entre filas sucesivas son independientes y de ley geométrica como en [91, (1)]. Para recordarlo, en la prueba por inversión el reloj de aumentos de $F_i$ hasta el tiempo fijado es independiente de la diferencia terminal $F_i-F_{i-1}$, que en orden invertido es el estado inicial. Por inducción la historia de los aumentos de $F_{i-1}$ es independiente de las diferencias terminales hasta esa fila. Con la diferencia inicial y el reloj nuevos, ambos independientes, se conserva la independencia al agregar la fila. Esto da también la afirmación para $i=1$ partiendo de la fuente de Poisson y coincide con [67, §2].

Para todos los $a\ge\ell^{1/4}$ y los tiempos $t$ de la malla entera completada con $T$ con $|t/(\ell a)-1|\le C_3 e$, $C_3$ fijo suficientemente grande y $C_2\ge 10(C_3+1)$, tenemos, salvo fallo de potencia arbitraria,
$$
     F_a^\pm(t)\ge\lambda_\pm t+a/(\lambda_\pm-1)
                                       -K D\sqrt a.
$$
En efecto se suman la altura inicial y el conteo de la salida, sin pedir su independencia, y se usa Chernoff y unión. Las estimaciones usadas para una suma de $r$ geométricas de media $1/(\lambda_\pm-1)$ tienen error $\le C_A D(\sqrt{r\Lambda}+\Lambda)$ con el fallo pedido. Esto se deduce de la cota $C D^2 x^2$ para el logaritmo de la transformada de una geométrica centrada en $|x|\le c/D$, como en [94, (3)]. Denotando por $\mathcal T(t)=\beta t+aD$ la tangente, el exceso de la parte determinista es
$$
        \lambda_\pm t+a/(\lambda_\pm-1)-\mathcal T(t)
         =aD\left(\pm C_2 e\left(\frac{t}{a\ell}-1\right)
                              +\frac{C_2^2 e^2}{1\pm C_2 e}\right)
         \ge c C_2^2 e^2 a D.                                   \tag{4}
$$

Una trayectoria de $F^+$ que empieza con el valor inicial en la fila $j$ vale a lo sumo
$$
       \frac{jD}{1+C_2 e}+K D\sqrt a+\beta t+(a-j+1)D
                      +K D(a^{1/3}+a\ell^{-1/30}).
$$
Se usaron las cuentas iniciales y [90, (2)] sin la pérdida cuadrática. Esto es $\le\mathcal T(t)+o(e^2 aD)$ por los exponentes. Para $F^-$, una trayectoria que usa la fuente hasta tiempo $v\le t$ vale a lo sumo
$$
       \lambda_-v+K D\sqrt a+\beta(t-v)+a D
                        +K D(a^{1/3}+a\ell^{-1/30})
           \le\mathcal T(t)+o(e^2 a D).
$$
La cuenta de la fuente es simultánea por Chernoff en tiempos enteros y redondeo. La representación como máximo de esas dos clases de trayectorias se sigue de la recurrencia de [91, §1], permitiendo recorrer tiempo en la fuente y entrar en las filas sin costo, o tomar un valor inicial y continuar en las filas. Comparando con (4), se fuerza la entrada desde la fuente para $F^+$ y desde los valores iniciales para $F^-$.

### 4. Cruce y estimaciones

Para $a,a+n$ enteros y $t$ en la malla anterior en la zona ampliada de §3, intercambiando colas en un encuentro,
$$
      F^+_{a+n}(t)-F^+_a(t)\ \le X_{a+n}(t)-X_a(t)
                             \le F^-_{a+n}(t)-F^-_a(t).
$$
En efecto una trayectoria de $F^+$ a $a+n$ comienza en la fuente por debajo de la libre a $a$ y termina encima, mientras una de $F^-$ a $a$ comienza en una fila a altura mayor o igual a la de origen de la libre a $a+n$ y termina debajo. Son comparaciones en la rejilla de marcas descrita en [97, §4]. La misma regla, con el orden de los extremos intercambiado, da para dos tiempos de la malla en la zona
$$
       F^-_a(t+u)-F^-_a(t)\ \le X_a(t+u)-X_a(t)
                               \le F^+_a(t+u)-F^+_a(t).
$$
Para la desigualdad derecha se cruza la trayectoria de la fuente a $(t,a)$ con la libre a $(t+u,a)$, para la izquierda la que entra desde los valores iniciales y llega a $(t+u,a)$ con la libre a $(t,a)$.

Por las leyes del §3 y Chernoff con unión polinómica tenemos errores $K D\sqrt n$ en las diferencias de filas de $F^\pm$ frente a $nD/(1\pm C_2e)$ y $K(1+\sqrt u)$ en las de tiempo frente a $\lambda_\pm u$, simultáneamente para los datos de la malla de (2)–(3), ampliando por dos unidades los rangos temporales. Las diferencias de medias respecto de las propuestas en (2)–(3) son $O(nDe)$ y $O(ue/D)$, absorbibles porque $e\sqrt H=o(1)$. Todos los datos pertenecen a la zona ampliada, pues $H/a=o(e)$. El redondeo entero en ambos sentidos completa el resultado por monotonía en el tiempo. En particular la oscilación en una unidad es $O(K)$ allí. Como se trata de eventos expresados sólo con los libres originales, las estimaciones de fallo valen en su propia ley.

---

<a id="capitulo-99"></a>

## [99] Masa de las llegadas con dos empates

Calculamos la esperanza del número de saltos de tamaño dos de [97, §1]. El conteo final se hace por reflexión. Para retirar los pisos de la ley de las primeras longitudes usamos dos intervalos de incrementos de un mismo tableau, aumentando las alturas en el medio y conservando exactamente las condiciones de empate.

### 1. Resultado

Sean $\ell^{3/2}\le m\le\ell^2$, $T=m\ell$, $D=\sqrt\ell$, $q=m/\ell$, $\Lambda=\log(2+\ell)$ y
$$
     n=\lfloor\ell^{1/400}\rfloor,\qquad H=\lfloor\ell^{1/100}\rfloor,
                   \qquad \eta=\ell^{-1/50}.
$$
Usamos $\pi$, $E_i,W_{i,h}$, $\langle\cdot\rangle_h$ de [97, (1)–(2)], incluidas las reglas de desempate y de predecesor positivo. Restringimos las sumas e integrales por
$$
      \mathcal A=\{(i,t):\eta m/4\le i\le m-\eta m/4,\quad
                                      \eta T\le t\le T-\eta T\}.
$$
Para $m$ entero, uniformemente en ese rango se tiene
$$
       \langle 1\rangle_{2,\mathcal A}
                       =q(1+O(\ell^{-1/1000})).                  \tag{1}
$$
La esperanza del número de filas omitidas por $\pi$ que no corresponden a una llegada buena de [97, §§2 y 5] en $\mathcal A$ es $O(q\ell^{-1/200})$. Por lo tanto el número medio de omisiones de $\pi$ y la suma media de los costos de las llegadas buenas en esa región son respectivamente
$$
                   q+O(q\ell^{-1/1000}),\qquad
             \kappa q+O(q\ell^{-1/1000}).                         \tag{2}
$$
Esta afirmación se refiere a una caja determinista. Todavía hay que comparar la suma con las visitas simultáneas.

### 2. Masas totales y posiciones

Como el número de desplazamientos positivos en la canónica es a lo sumo $m$ contando la primera llegada, por [91, (1)] y el conteo en una fila,
$$
          T-m\le\mathbb E L-m\le\langle1\rangle_0
                       \le \mathbb E L\le T+2m D .
$$
En cada intervalo extremo de longitud $\eta T$ la cadena recoge a lo sumo el libre allí en todas las filas, de esperanza $\le\eta T+2\sqrt{m\eta T}$ por el mismo mayorante. En los demás tiempos, en el acierto de [90, §2], la etiqueta inmediatamente anterior a toda llegada con predecesor positivo está entre $\eta m/4$ y $m-\eta m/4$. En efecto si es menor, las primeras $\lceil\eta m/4\rceil$ filas tendrían duración $\ge\eta T$ contra la cota superior de [90]. Para una etiqueta mayor, usamos las últimas $\lceil\eta m/4\rceil+1$ filas. Se aplican los cortes a la llegada o sus límites laterales. Así
$$
         \langle 1\rangle_{0,\mathcal A}=T(1+O(\eta)),\qquad
                       \langle1\rangle_{2,\mathcal A}\le Cq,     \tag{3}
$$
la segunda por [92, (1)]. En la excepción de potencia arbitraria se usó la cuenta total.

En un tiempo $t$ fijo antes de insertar, empleamos los dos tableaux de [97, §3]. El evento $E_i$ implica la existencia de una cadena de déficit $\le1$ con etiqueta de corte $i$ en $t$, pues $M_i\ge\max_a M_a-1$. Podemos poner el corte tras $i-1$ a más tardar en $t$ y el de $i$ a partir de $t$. Por [98, (1)] para los prefijos y sufijos, en $\mathcal A$ el tiempo $t$ está en las zonas de [98, §1] para todos los niveles de etiquetas entre $i-3H$ e $i+3H$ en ambos tableaux. En efecto las alturas de las dos caras son $\ge\eta m/5$ y cambiar $O(H)$ filas varía la pendiente relativa en $O(H/(\eta m))$. Luego salvo una excepción de potencia arbitraria, siempre que $E_i$ se cumple, los incrementos totales en $r\le 4H$ niveles sucesivos de esa zona, en la orientación creciente de cada tableau, son
$$
                            rD+O(KD\sqrt r),                     \tag{4}
$$
con $K$ una potencia de $\Lambda$ por una constante. Al usar (4) bajo la integral se olvidan primero los fallos en la medida de origen. Sólo cuestan un factor polinómico $mT$ en la estimación de excepción.

### 3. Elevar la primera longitud alrededor de una posición marcada

Las segundas longitudes se indican como en [97, §3]. Definamos la condición
$$
               X_i\ge X^{[2]}_{i+n},\qquad
                            Y_{i+n}\ge Y^{[2]}_i .                \tag{5}
$$
Para $h=0,2$ afirmamos que el fallo de (5) tiene masa en $\langle\cdot\rangle_{h,\mathcal A}$ a lo sumo
$$
      C K'\frac{n}{\sqrt H}\langle1\rangle_{h,\mathcal A}
                                                +O_A(\ell^{-A})  \tag{6}
$$
para una potencia logarítmica $K'$. En particular la misma reducción vale ponderando por el evento de los dos empates.

Consideremos una de las desigualdades en el sentido de niveles crecientes de su tableau. Sea $Z_a$ la primera longitud en el nivel $a$ y $Z^{[2]}_a$ la segunda. Se debe comparar $Z_b$ con $Z^{[2]}_{b+n}$, para $b=i$ en el pasado o $b=m+1-i-n$ en el futuro. Fijemos todos los niveles del otro tableau, todas las longitudes a partir de la segunda en el elegido y la primera fuera del intervalo abierto de niveles $(b-H,b+n+H)$. Fijemos además los incrementos de la primera longitud entre $b$ y $b+n$. Entonces queda fija la suma $S$ de los totales $u,v$ de los dos grupos de $H$ incrementos entre $b-H$ y $b$, y entre $b+n$ y $b+n+H$. La forma terminal está fija, de modo que las opciones permitidas tienen la misma masa por [69, (4)].

Para cada $u$ con $0\le u\le S$, antes de exigir entrelazamiento con las segundas longitudes, hay
$$
            w(u)=\binom{u+H-1}{H-1}\binom{S-u+H-1}{H-1}
$$
posibilidades para los grupos. Se pueden muestrear las dos composiciones uniformes de forma acoplada para todos los $u$. En cada grupo se toman $H$ espaciamientos de $H-1$ uniformes ordenados independientes en $[0,1]$ y una lista independiente de nuevos uniformes. Para total $a$ se cuentan los primeros $a$ elementos en cada espacio. La ley de la composición es uniforme, pues al ordenar ambas listas se tiene la distribución uniforme de las posiciones de los separadores. Usamos datos independientes para los dos grupos.

Al aumentar $u$ en $d$ y disminuir $v$ en $d$, con los mismos datos, la primera longitud sube en $d$ en todo $[b,b+n]$ y en cantidades entre cero y $d$ en los grupos laterales. Dentro del primero sólo se añaden puntos y en el segundo se eliminan a lo sumo $d$. Se conserva el entrelazamiento si se cumplía inicialmente. Se conserva también $E_i\cap W_{i,h}$. En efecto las sumas $M_a$ suben a lo sumo lo que sube $M_i$, el incremento $X_i-X_{i-1}$ no disminuye y los dos valores igualados en cada lado siguen iguales.
En las configuraciones iniciales retenemos (4), de modo que $u,v=HD+O(KD\sqrt H)$ y $Z_{b+n}-Z_b\le 2nD$. Si falla la desigualdad de (5) ensayada, entonces
$$
                    -2nD\le Z_b-Z^{[2]}_{b+n}<0 .
$$
Como $Z_b=Z_{b-H}+u$, hay a lo sumo $2nD+1$ valores iniciales de $u$. Por otro lado tomamos todos los $1\le d\le d_*=\lfloor D\sqrt H/\Lambda^{C_4}\rfloor$ con $C_4$ grande según $K$. El cociente
$$
       \frac{w(u+1)}{w(u)}
        =\frac{1+(H-1)/(u+1)}{1+(H-1)/(S-u)}
$$
tiene logaritmo en módulo $\le C K/(D\sqrt H)$ en todo ese rango de valores intermedios por la cota sobre $u,v$. En particular $w(u+d)\ge c w(u)$. A datos uniformes fijos se suman las masas de los $u$ iniciales con las $d_*$ opciones, y cada valor imagen $u+d$ se cuenta a lo sumo $2nD+1$ veces. La imagen sólo necesita ser legal y satisfacer $E_i\cap W_{i,h}$. Al integrar en los datos, obtenemos (6) en cada lado, agregando el costo de descartar (4). El procedimiento se hace para un $i$ fijo y luego se suman los mismos índices a ambos lados.

### 4. Reflexión y cociente de masas

Fijemos ambos tableaux salvo las primeras longitudes en etiquetas entre $i+1$ e $i+n-1$ inclusive, en los niveles que corresponden a cada uno. Escribamos
$$
         U_j=X_{i+j}-X_i,\qquad V_j=Y_i-Y_{i+j},\qquad
                         X=U_n,\quad Y=V_n .
$$
La condición (5) y los valores $X,Y$ son exteriores. Con (5) los entrelazamientos individuales sólo exigen que $U,V$ sean no decrecientes entre los extremos fijos. Las segundas longitudes son no decrecientes en el orden de sus niveles. Por (1) de [97], bajo $E_i$ queda la condición adicional $U_j\le V_j+1$ y la ley es uniforme. Podemos restringir a $X,Y=nD+O(KD\sqrt n)$ porque se trata sólo de una parte exterior de (4), y exigir $X\le Y+1$.

Denotemos por $A_n(X,Y)$ el número de pares no decrecientes de $0,0$ a $X,Y$ en $n$ incrementos con ese orden. Entonces
$$
   A_n(X,Y)=\binom{X+n-1}{n-1}\binom{Y+n-1}{n-1}
                          -\binom{X+n-2}n\binom{Y+n}{n-2}.       \tag{7}
$$
Representamos $U$ por un camino en la rejilla desde $(0,0)$ hasta $(n-1,X)$, usando aristas unitarias hacia arriba y derecha con el $j$-ésimo incremento vertical en la abscisa $j-1$. Para $V$ se traslada el origen a $(-1,2)$ y el final a $(n-2,Y+2)$. En la abscisa $j-1$, $1\le j<n$, las alturas superior del primero e inferior del segundo son $U_j$ y $V_j+2$. El primer fallo del orden produce un encuentro, y de cumplirse no hay encuentro. Las parejas que se encuentran se cuentan intercambiando las colas desde el primer vértice común. Toda pareja con los finales intercambiados se encuentra, pues al comienzo del solapamiento de abscisas el inferior debe empezar abajo y al terminar debe estar arriba ya que $X<Y+2$. Los dos conteos son los de (7).
El cociente de (7) por el primer producto es
$$
       H_n=1-(1-1/n) f_n,\qquad
         f_n=\frac{X(X-1)(Y+n)}{(Y+1)(Y+2)(X+n-1)}.
$$
Para $X\ge2$, $X\le Y+1$, se tiene $0\le f_n\le (X-1)/(Y+2)$ por $(Y+n)/(X+n-1)\le(Y+1)/X$. Así $H_n\ge1/n$ y $n|H'_n|\le C H_n$ tratando $n$ como real al menos dos con totales fijos. En efecto
$$
        n|f'_n|=f_n\frac{n(Y+1-X)}{(X+n-1)(Y+n)}
                         \le\frac{Y+1-X}{Y+2}\le 1-f_n .
$$
Con $W_{i,2}$ se fijan en cero los dos primeros incrementos de ambos caminos. Su probabilidad condicionada en el exterior bajo $E_i$ es
$$
 \begin{split}
       \frac{A_{n-2}(X,Y)}{A_n(X,Y)}
       &=\frac{H_{n-2}}{H_n}
           \prod_{Z\in\{X,Y\}}^{\rm con\ multiplicidad}
                    \frac{(n-1)(n-2)}{(Z+n-1)(Z+n-2)}\\
       &=\ell^{-2}\big(1+O(K/\sqrt n+1/D)\big).
 \end{split} \tag{8}
$$
En efecto $H_{n-2}/H_n=1+O(1/n)$ y se usan los extremos retenidos. En los exteriores omitidos se acota la masa con (6) y los fallos de (4) en cada una de las dos medidas. Al integrar (8), por (3), resulta
$$
    \left|\langle1\rangle_{2,\mathcal A}
                       -\ell^{-2}\langle1\rangle_{0,\mathcal A}\right|
          \le C q K'\left(n/\sqrt H+n^{-1/2}+D^{-1}\right)
$$
aumentando la potencia de $K'$. Como $T/\ell^2=q$ se prueba (1).

### 5. Contribuciones restantes

En el acierto de [92, §§1–2] hay a lo sumo $O(\Lambda^C)$ omisiones de las puntas sin salto. Para los saltos de tamaño al menos tres, en cada unidad de tiempo se usa [92, (3)–(5)] con $h=3$, umbral polilogarítmico y ventana de esa unidad. Con el máximo número polilogarítmico de omisiones en una unidad, la esperanza total de las filas que se saltan de ese modo es $\le C\Lambda^C(m/\ell^2+\ell^{-3/2})$ más el costo del fallo. Para las llegadas de tamaño dos en los dos intervalos extremos del §2 basta sumar [92, (4)] con $h=2$ sobre las unidades que los tocan. El término constante $\ell^{-2}$ de $F_2$ se paga sólo $O(\eta T)$ veces. Resulta la cota $C\Lambda^C(\eta q+\ell^{-1})$ más la excepción anterior. Las llegadas del resto del tiempo tienen los índices del §2. Se concluye con la cota para las llegadas malas de [97, §§2 y 5] y el hecho de que $q\ge\ell^{1/2}$. En (2), la suma de costos se calcula por [97, (3)], cobrando a lo sumo $\lceil\Lambda^2\rceil$ por llegada mala. Se absorben los logaritmos con las holguras de potencias.

---

<a id="capitulo-100"></a>

## [100] Listas de cortes y casi empates en dos celdas alejadas

Usamos un desplazamiento de marcas en el régimen de [98]. Se prueban aquí las dos estimaciones de corte que se necesitan para el coeficiente sin pedir la conservación de un test de la canónica en el cambio de variables.

### 1. Resultado

Sea $2\ell^{1/4}\le f\le m-2\ell^{1/4}$ un entero fijo, $T=m\ell$ y $\ell^{3/2}\le m\le\ell^2$. Escribimos $D=\sqrt\ell$, $\Lambda=\log(2+\ell)$, $H=\lfloor\ell^{1/100}\rfloor$, $B_0=D\ell^{1/4000}$. Consideramos
$$
        M(v)=X_f(v)+Y_{f+1}(v),\qquad 0\le v\le T,
$$
con las dos caras de [98] en tiempos cerrados. No hay coincidencias de marcas. Cada valor se realiza con corte en $v$ y el supremo es el libre $L$ de la caja. Un corte en $v$ de cualquier cadena de déficit $\le b$ implica $M(v)\ge L-b$.

* Para $p>0$ y $r\ge1$ entero fijos, se puede tomar $C_0$ suficientemente grande de modo que, dividiendo $[0,T]$ en celdas de longitud $l=\ell\Lambda^{C_0}$ y una última de longitud $\le l$, el número $Z_f$ de celdas con $\sup M\ge L-D\Lambda^p$ cumple
$$
                            \mathbb E Z_f^r\le C_{p,r}.           \tag{1}
$$
* Para $W=\ell H^{2/3}\ell^{-1/400}$ tenemos
$$
 \Pr\{\exists v,v'\in[0,T]:\ |v-v'|\ge W,\
                       \min(M(v),M(v'))\ge L-B_0\}
                                  \le C\ell^{-1/700}.            \tag{2}
$$
Los parámetros pueden incluir factores numéricos fijos en $W,B_0$ cambiando constantes. La probabilidad es para $f$ determinista y los instantes se eligen con los relojes.

### 2. Ley condicional del primer renglón a lo largo del tiempo

Aplicamos RSK en las primeras $f$ filas a la palabra temporal completa en $[0,T]$. El tableau de inserción terminal y las épocas de crecimiento de cada una de las longitudes determinan todas las épocas y etiquetas de origen. En efecto las épocas de crecimiento asignan el registro, y se usa la biyección de [69, §2]. La densidad por palabra de longitud $N$ en épocas ordenadas es $e^{-fT}$, ya que condicional al total las letras son equiprobables y los tiempos son los estadísticos de orden de $N$ uniformes. Por tanto, fijando la inserción terminal y todas las épocas de crecimiento a partir del segundo renglón, la ley de las épocas de crecimiento de $X_f$ es Lebesgue en el simplex de su orden, normalizada y restringida por la condición de que $X_f$ permanezca sobre la segunda longitud o coincida con ella. Ésta es la única restricción restante para un registro legal.

En particular tomemos una celda completa y sus dos vecinas completas. Fijemos además las épocas de crecimiento del primer renglón fuera de las tres celdas, las épocas de aumento en la central (sin la altura izquierda), el número total $n$ de aumentos en las vecinas y toda la cara $Y_{f+1}$. La ley restante se representa con una cantidad binomial $j$ de parámetros $n,1/2$ para la vecina anterior y $n-j$ para la posterior, y dos listas independientes de $n$ puntos uniformes en cada vecina. Se usan los primeros $j$ y $n-j$ ordenándolos. Se incluye en el peso el indicador de la condición del piso y se normaliza el conjunto. En efecto los volúmenes no restringidos de las dos listas ordenadas son $l^n/(j!(n-j)!)$. Para varias ternas de celdas disjuntas la misma descripción usa variables auxiliares independientes antes de imponer los pisos. El valor total de los aumentos en cada terna queda fijo.

### 3. Cambio de reparto

Trabajemos inicialmente en el acierto de [98, (1)–(3)] con precisión suficientemente alta. Para el segundo punto del §1 usamos celdas de longitud $l=W/8$. Para ambos puntos tenemos $3l\le\ell H$. Si la central tiene un corte a distancia $\le b$ del máximo, con $b$ una de las dos tolerancias, las dos celdas vecinas están completas, y sus tiempos están en la zona de [98, (3)]. En efecto el corte da una cadena de ese déficit. Las pendientes de las dos caras en ese corte difieren de $\ell$ en una fracción $o(\ell^{-1/80})$ por [98, (1)]. El tiempo varía en las celdas en una fracción $O(H/f)$ de la duración nominal del prefijo. En particular la central misma es completa, pues ambas caras tienen duración mucho mayor que $l$. Los supremos se pueden tomar en celdas cerradas y no hay marcas en los extremos de la malla casi seguramente.

Por [98, (3)], en la notación de §2 se tiene
$$
              n\asymp l,\qquad |2j-n|\le K\sqrt l ,
$$
donde $K$ es una potencia de $\Lambda$ con constante. Para $1\le d\le d_*=\lfloor\sqrt l/\Lambda^{C_1}\rfloor$, $C_1$ suficientemente grande, el peso binomial en $j+d$ es al menos una constante positiva por el de $j$. Basta multiplicar los cocientes $(n-j-a+1)/(j+a)$ para $1\le a\le d$, cuyo logaritmo tiene módulo $\le C K/\sqrt l$. Con las listas fijas y el nuevo reparto, $X_f$ aumenta exactamente en $d$ en la central y en una cantidad entre cero y $d$ en las dos vecinas. Fuera de la terna no hay cambio. Por tanto el piso se conserva.

El acierto usado para elegir los pesos se puede retirar en cuanto se tienen las cotas de $n,j$ y la existencia del corte. No dependemos de que el acierto sea medible en los datos fijados por el cambio de reparto. En (1) se fija primero el exponente de fallo $A$ para pagar hasta la potencia $r$ del número total de celdas, acotada por $O((1+T)^r)$. De ahí salen $K,C_1$ sin utilizar $C_0$. Se toma finalmente $C_0$ tan grande que $d_*>2D\Lambda^p+2$. En (2) se tiene $d_*\gg B_0$ para todo $C_1$ fijo.

### 4. Prueba de las dos cotas

Para (1) separamos las celdas por su índice módulo ocho. En una clase y para una lista de $s\le r$ índices distintos cuya celda está en la lista de $Z_f$, hacemos el cambio de §3 con $d=d_*$ para todos ellos. Los repartos tienen preimagen única a lista de índices y datos auxiliares fijos, y el costo en masas es $\le C^s$. En la imagen el máximo en cada central modificada supera el máximo original, y fuera de las ternas no hubo cambio. Por tanto cada terna seleccionada tiene máximo estrictamente mayor que el de toda terna no seleccionada de la clase. Esta condición, legible en el perfil de imagen, identifica los $s$ índices sin orden. Tras integrar las listas auxiliares de cada ensayo, la medida de imagen que se usa es la ley original del perfil con esta condición necesaria. Se pueden sumar las estimaciones sobre las elecciones de índices con multiplicidad a lo sumo $s!$. Esto acota todos los momentos factoriales hasta $r$ en la clase, con el indicador del acierto. Sumando las ocho clases y pagando el fallo se prueba (1).
Para (2) elegimos la celda de $v$ y exigimos que el supremo en la central y el de fuera de la terna estén ambos a distancia $\le B_0$ del máximo, condición necesaria por la separación. El primero depende de $j$ de manera afín con pendiente uno y el segundo es constante, por lo que hay a lo sumo $2B_0+3$ valores iniciales de $j$. Usando todos los enteros $B_0+1<d\le d_*$ obtenemos al menos $c d_*$ imágenes por valor inicial. Cada imagen tiene a lo sumo $2B_0+3$ preimágenes incluyendo la elección de $d$, y en ella todos los maximizadores están dentro de la terna. Al sumar sobre las celdas centrales basta una multiplicidad de cuatro, por ejemplo usando un maximizador fijo de la imagen. Se obtiene
$$
    C\frac{B_0+1}{d_*}+O_A(\ell^{-A})
          \le C'\Lambda^{C_1}
              \ell^{1/4000-1/300+1/800}+O_A(\ell^{-A})
          \le C''\ell^{-1/700}.
$$
Esto da (2) con los dos tiempos sin prefijar.

---

<a id="capitulo-101"></a>

## [101] Precio de una omisión y de un casi empate fuera de su banda

Aislamos las filas que deben permitir una omisión y las reemplazamos por relojes independientes. En la copia se leen las celdas posibles del salto original por [100, (1)]. Distinguimos el costo de cambiar los relojes para una cadena óptima del que se admite para una competidora.

### 1. Resultado

Sean $T,m,D,H,\Lambda,W$ como en [100, §1], $q=m/\ell$, $\eta=\ell^{-1/50}$ y
$$
        \mathcal I=\{i\in\mathbb Z:\eta m/8\le i\le m-\eta m/8\},
      \qquad b=D\ell^{1/5000}.
$$
Para cada $i\in\mathcal I$ sea $O_i$ el evento de que alguna cadena óptima libre omite la fila $i$. Introducimos $Z=\sum_{i\in\mathcal I}{\bf1}_{O_i}$. En una caja determinista se tiene
$$
                          \mathbb E Z^2\le K q^2,                \tag{1}
$$
donde $K$ permite potencias de $\Lambda$ por constantes, cambiando de una cota a otra. Para un corte de filas tras $f$ denotemos por $A_f(b)$ el evento de [100, (2)] con tolerancia $b$ en lugar de $B_0$. Entonces, uniformemente para $i\in\mathcal I$ y $2\ell^{1/4}\le f\le m-2\ell^{1/4}$ con $|i-f|\ge H/4$,
$$
             \Pr(O_i\cap A_f(b))\le K\ell^{-1-1/1400}.           \tag{2}
$$
No se exige que las cadenas de los dos eventos sean las mismas.

### 2. Cambio de una o dos bandas

Tomamos $M$ una potencia suficientemente grande de $\Lambda$ redondeada al entero superior y la banda de filas $I_i=[i-M,i+M]$ para un índice $i\in\mathcal I$. Admitimos una segunda banda $I_j$ con $|i-j|>2M$. Volvemos a muestrear todos los relojes de estas bandas en $[0,T]$ de forma independiente, sin cambiar los demás. Usamos una tilde para la copia. Fijamos $A$ arbitrariamente grande antes de las constantes.

En el acierto simultáneo de [90, §2] en ambos ambientes, para $M$ mayor que el umbral allí, toda trayectoria óptima libre pasa en cada banda tiempo $\le 2(2M+1)\ell$ para cualquier elección de cortes. En una trayectoria de déficit $\le b$ admitimos tiempo $\le 2 d_*\ell$, con $d_*=\lceil\ell^{1/4000}\rceil$. En efecto se contiene la banda en $d_*$ filas. La prueba de [98, §2] con la tolerancia $b$ se aplica hasta esa altura porque $\sqrt{b/(d_*D)}=o(1)$ y los otros dos errores en la suma son $o(1)$. Las alturas sucesivas se toman desde las $m$ filas de la caja completa.

En cada ambiente, simultáneamente para todos los intervalos de longitud $x$ de cada fila, la cuenta difiere de $x$ en a lo sumo $C_A(\sqrt{x\Lambda}+\Lambda)$ salvo excepción de probabilidad $O_A(\ell^{-A})$ por malla entera y Chernoff. El costo de mantener todos los cortes al cambiar de ambiente y recoger las marcas nuevas en los intervalos asignados es a lo sumo $K D$ en una trayectoria óptima y $K D\sqrt{d_*}$ en una de déficit $\le b$, por el número polilogarítmico de filas cambiadas. Se trata de cotas sobre la posible pérdida, incluso si la cadena anterior no recogía todo lo disponible. Los intervalos cerrados compatibles siguen permitiendo la concatenación, en realizaciones sin coincidencias.

Pasando ambas óptimas de un ambiente al otro, se obtiene $|L-\widetilde L|\le K D$. Por lo tanto en el acierto se tienen dos implicaciones.

* El tiempo de corte tras $i$ en cualquier óptimo anterior pertenece a la lista de celdas de [100, (1)] de la copia con $f=i$ y $p$ suficientemente grande. Lo mismo vale para $j$ en caso de dos bandas. El costo se fijó antes de escoger el largo de la celda. Tomamos el mismo $C_0$ de [100] para las dos con $r=2$.
* En la comparación con una banda, $A_f(b)$ implica $\widetilde A_f(B_0)$ con $B_0=D\ell^{1/4000}$ por el precio $b+K D(1+\sqrt{d_*})<B_0$ al pasar las dos cadenas con los mismos cortes.

### 3. Un ensayo en la banda original

Supongamos que falta $i$. Tomamos en el óptimo testigo el salto de una fila $a<i$ a otra $d>i$ a tiempo $t$. El salto existe en el acierto. Una omisión inicial o final hasta allí contradice [90, §2] con los cortes que dan tiempo cero al grupo omitido. Usamos cortes a la primera llegada en la fila siguiente visitada, dando valor $t$ al corte tras $i$. Los $M$ niveles inmediatamente anteriores a ese corte y los $M$ siguientes tienen duración $\ge M\ell/2$ por [90, §2]. En todo el intervalo $[t-2\ell,t+2\ell]$ las marcas de la cadena son por tanto de la banda $I_i$. En el acierto de huecos de [92, §1] dos marcas consecutivas de un óptimo no distan más de $C_A\Lambda$, pues se podría insertar una en la misma fila que la anterior. Vale análogamente para las puntas. En particular la última marca elegida antes de $t-\ell$ y la primera después de $t+\ell$ tienen etiquetas $l,k$ de la banda, con $l\le a<i<d\le k$.

En la banda original es necesario, en la notación de [91, §2],
$$
 \begin{split}
    L_{[l,d]}([t-\ell,t))&=L_{[l,a]}([t-\ell,t)),\\
    L_{[a,k]}((t,t+\ell])&\le 1+L_{[d,k]}((t,t+\ell]).
 \end{split}                                                      \tag{3}
$$
En efecto a izquierda se puede cambiar toda la porción en ese intervalo usando cualquier fila entre $l$ y $d$ y conservar la marca de llegada. A derecha se permite retirarla y usar las filas entre $a$ y $k$. Las dos comparaciones son contra un óptimo con ambas porciones fijadas en su exterior. Casi seguramente no hay coincidencias ni pares de marcas a distancia exactamente $\ell$.

Para cualquier celda determinista de la lista, de longitud a lo sumo $\ell\Lambda^{C_0}$, la probabilidad de encontrar en ella una marca de llegada a tiempo $t$ con las condiciones (3) para algunos $l,a,d,k$ en la banda es a lo sumo $K/\ell$, exigiendo $[t-\ell,t+\ell]\subset[0,T]$. Se suman las $O(M^4)$ opciones y se integra por Mecke en el tiempo de la marca de $d$. Fuera de la marca los dos intervalos son independientes. En cada uno, por [91, (6)] retirando sólo dos de las filas de la diferencia por monotonía, la probabilidad es $\le C M/\ell$. Esto prueba la cota, usando sólo los relojes de la banda en el ambiente anterior.

### 4. Promedio sin condicionar al acierto

Con $\widetilde Z_i$ la cardinalidad de la lista de celdas del §2 en la copia, se deduce
$$
 \begin{split}
 \Pr(O_i)&\le (K/\ell)\mathbb E\widetilde Z_i+O_A(\ell^{-A}),\\
 \Pr(O_i\cap O_j)&\le(K/\ell^2)\mathbb E[\widetilde Z_i\widetilde Z_j]
                                  +O_A(\ell^{-A})\quad (|i-j|>2M),\\
 \Pr(O_i\cap A_f(b))&\le (K/\ell)\,
        \mathbb E[\widetilde Z_i{\bf1}_{\widetilde A_f(B_0)}]
                                                  +O_A(\ell^{-A}).
 \end{split}
$$
En cada línea se tomó la copia correspondiente. En la segunda los testigos de $O_i,O_j$ pueden ser distintos. Se descartó el fallo conjunto en la ley original y de la copia, y luego se retiró la condición del acierto antes de aplicar (3) sobre las celdas de la copia. Las bandas originales son independientes entre sí en el caso de dos y en todos los casos independientes del ambiente nuevo entero.

Por Cauchy–Schwarz y [100, (1)–(2)] las dos primeras esperanzas son acotadas y la tercera es $O(\ell^{-1/1400})$. Esto da (2). Para (1) se suman los pares lejanos y se usa la primera línea para los $O(m M)$ restantes. Se obtiene a lo sumo $K(q^2+q)$ más el fallo despreciable. Como $q\ge\ell^{1/2}$, se concluye (1).

---

<a id="capitulo-102"></a>

## [102] Separación de dos cadenas sin marcas comunes en una franja corta

Para el uso de [101] basta la separación a una altura pequeña respecto de la duración por fila. Acoplamos los relojes con movimientos brownianos y ordenamos las filas ocupadas. La prueba usa sólo repulsión de valores propios gaussianos, sin necesitar la ley de las brechas de los tableaux discretos.

### 1. Enunciado

Tomemos los parámetros de [100, §1], en particular
$$
  D=\sqrt\ell,\qquad H=\lfloor\ell^{1/100}\rfloor,\qquad
  W=\ell H^{2/3}\ell^{-1/400},\qquad B_0=D\ell^{1/4000},
             \qquad \Lambda=\log(2+\ell).
$$
Para cada grupo de $H$ filas consecutivas fijemos una partición determinista en $N=\lceil\Lambda\rceil$ partes equilibradas de alturas que difieren a lo sumo en uno. Salvo fallo de probabilidad $O_A(\ell^{-A})$ para todo $A>0$, valen simultáneamente las siguientes implicaciones, en una caja de $\ell^{3/2}\le m\le\ell^2$ filas y duración $T=m\ell$.

Si dos cadenas de déficit $\le B_0$ respecto del libre no comparten marcas dentro del grupo, entonces para cualesquiera elecciones compatibles de sus tiempos de corte deben diferir en al menos $W$ en alguna de las fronteras de la partición, contando las dos exteriores. Los cortes son entre filas y su tiempo puede ser una marca. No se impone ninguna regla de desempate.

### 2. Máximo doble en movimientos brownianos

En $d\ge2$ filas de movimientos brownianos estándar independientes consideramos trayectorias de entrada $x$ y salida $y$ con tiempos $x=u_0\le\cdots\le u_d=y$, recogiendo en la fila $k$ el incremento en $[u_{k-1},u_k]$. Sean $P_1(x,y)$ el máximo y $P_2(\mathbf x,\mathbf y)$ el máximo de la suma de dos trayectorias para $x_1\le x_2<y_1\le y_2$, con
$$
                       u_{1,k}\le u_{2,k-1}\quad(1\le k\le d).
$$
Así pasan por filas distintas mientras ambas están presentes, con la convención de contactos de duración cero. Invertimos el orden de las filas de [DOV, §2.1](https://arxiv.org/pdf/1812.00309v7#page=11). Permitimos saltar varias filas al mismo tiempo, incluso al entrar. Con esta convención se puede imponer entrada repetida. En lo que sigue emplearemos directamente las desigualdades entre los cortes.

Para $p=1,2$, tomando entradas y salidas ordenadas, si $\mathbf x\le\mathbf x'$ y $\mathbf y\le\mathbf y'$ coordenada a coordenada y todas las entradas preceden a todas las salidas, se tiene
$$
 P_p(\mathbf x,\mathbf y')+P_p(\mathbf x',\mathbf y)
       \le P_p(\mathbf x,\mathbf y)+P_p(\mathbf x',\mathbf y').   \tag{1}
$$
Se toman los mínimos y máximos coordenados de las tablas de cortes de las dos familias de la izquierda. Las desigualdades de recorrido y separación se mantienen y en cada fila la suma de las dos diferencias de valores del movimiento no cambia. Vale (1) tras restar cualquier pendiente común por la suma de las duraciones.
Escribamos $Z_1\ge Z_2$ para las dos primeras líneas de la transformación browniana desde un origen $a$, en función del tiempo de salida. Para entradas comunes y $a<y_1\le y_2$,
$$
  P_1(a,y)=Z_1(y),\qquad
  P_2((a,a),(y_1,y_2))
          =Z_1(y_1)+Z_1(y_2)-\min_{y_1\le z\le y_2}(Z_1-Z_2)(z).
                                                                    \tag{2}
$$
Justificamos la isometría de [DOV, Prop. 4.1] con estas convenciones, en particular para entradas repetidas. Traslademos el origen a cero y anclemos cada movimiento en cero. En dos líneas adyacentes $f$ superior y $g$ inferior, escribamos $h=g-f$ y $M(t)=\max_{[0,t]}h$. El operador de Pitman cambia las líneas a $f+M,g-M$. El máximo escalar local
$$
      F(x,y)=f(y)-g(x)+\max_{[x,y]}h
$$
queda invariante porque
$$
      \max_{[x,y]}(h-2M)=\max_{[x,y]}h-M(x)-M(y).
$$
Si $M(x)=M(y)$ basta sacar la constante. En otro caso el primer contacto con $M(x)$ desde $x$ da el máximo $-M(x)$ del lado izquierdo por continuidad y $h\le M$. El lado derecho toma el mismo valor.

Para dos trayectorias fijemos todos los cortes salvo los dos saltos entre esas líneas. Sean $x_1\le x_2$ sus tiempos de entrada en ellas e $y_1\le y_2$ los de salida. Si $y_1\le x_2$, se suman los máximos escalares. Si $x_2\le y_1$, por las dos condiciones de separación en esas líneas, los saltos deben ocurrir en $[x_1,x_2]$ y $[y_1,y_2]$ respectivamente. Durante $[x_2,y_1]$ se recogen ambas líneas. El máximo es
$$
          F(x_1,x_2)+(f+g)(y_1)-(f+g)(x_2)+F(y_1,y_2).
$$
Ambas fórmulas son invariantes, incluidas las igualdades. Las demás restricciones dependen sólo de los cortes fijados. Al optimizar en ellos se prueba la isometría para una operación y de ahí para el producto reducido que invierte el orden, el de [28, §1]. La ley de las líneas se obtiene por [BBO, Teo. 5.6] como allí.

En las líneas ordenadas que nacen en cero el peso de una trayectoria desde el origen hasta $y$ es $Z_1(y)$ menos la suma de las brechas $Z_r-Z_{r+1}$ evaluadas en cada salto de $r+1$ a $r$, por telescopía incluso en saltos múltiples. La segunda trayectoria no puede pasar a la primera línea antes de $y_1$. La pérdida total es al menos la brecha mínima de (2). Se alcanza subiendo de inmediato a las líneas $1,2$ y dando el último salto en un minimizador. Para una sola trayectoria se alcanza $Z_1$ subiendo de inmediato. Es (2), también si $y_1=y_2$.

### 3. Oscilación en ventanas deterministas cortas

Sea $d\asymp H/N$, $v\asymp d\ell$, y tomemos ventanas de entrada $I=[a,a+4W]$ y salida $J=[a+v,a+v+4W]$. Escribamos
$$
         s_d=Dd^{1/3},\qquad w_d=s_d^2,\qquad \mu=\sqrt{d/v}.
$$
Para $p=1,2$ tenemos, simultáneamente en los extremos en esas ventanas, salvo fallo de potencia arbitraria,
$$
 \left|P_p(\mathbf x,\mathbf y)-P_p(\mathbf a,\mathbf a+\mathbf v)
           -\mu\sum_{i=1}^p(y_i-x_i-v)\right|\le K\sqrt W.     \tag{3}
$$
Las letras negritas constantes representan el vector de longitud $p$ con todas las coordenadas iguales. $K$ permite potencias de $\Lambda$ por constantes, fijando las comparabilidades. Se cumple $W/w_d\to0$ como potencia.

Basta controlar las líneas de (2) desde cada uno de tres orígenes fijos. En (1), la diferencia del valor centrado al mover todas las entradas desde $\mathbf a$ a $\mathbf x$ queda entre las dos diferencias con salidas constantes en el extremo izquierdo o en el derecho de $J$. Estas últimas se leen en sentido temporal inverso, invirtiendo las filas y usando movimientos de incrementos invertidos. La ley vuelve a ser la misma y se invierte el orden de las dos trayectorias. Después se mueve la salida con entrada común $\mathbf a$. Por (2) es suficiente, para cada uno de esos orígenes, que las oscilaciones de $Z_i(t)-\mu t$, $i=1,2$, sobre la correspondiente ventana de salidas sean $\le K\sqrt W$. En efecto la oscilación de la brecha controla los cambios del mínimo en (2).
Midamos los tiempos positivos desde el origen considerado. Todos los necesarios están a distancia $O(W)$ de $v$. En una malla unitaria ampliada por $2w_d$ a ambos lados, y agregando los tiempos a distancia $w_d$ de los de esa malla en la ventana, las dos líneas verifican
$$
             |Z_i(t)-2\sqrt{dt}|\le K s_d
$$
por la ley GUE de [28, §1] y [81, (1)] tomando $U=\Lambda^2$ y uniendo en un conjunto polinómico de instantes. Al restar $\mu t$, la parte determinista oscila en esa ampliación en $O(s_d)$ por Taylor. Éstas son estimaciones en puntos y no bastan por sí solas para (3).

Para $k=1,2$, pongamos $S_k=\sum_{i=1}^k Z_i$. En un intervalo fijo con extremos positivos, dada la frontera y las líneas inferiores, las primeras $k$ líneas son puentes brownianos independientes condicionados al orden y al piso como en [28, §1]. En la ley de puentes antes de condicionar, la suma es un puente de varianza por unidad $k$ independiente de las diferencias entre líneas. Dadas también estas diferencias en el intervalo, el orden entre ellas está decidido y el piso impone a la suma una condición creciente. Su valor en un tiempo interior domina estocásticamente al del puente sin condición en ese tiempo. En efecto al condicionar el puente de la suma por su valor en ese tiempo, se pueden usar los mismos dos puentes centrados para cualquier valor, y aumentar el valor eleva ambas medias interpoladas. Así el peso por la condición de piso es no decreciente. El argumento se aplica para datos con probabilidad condicional positiva y luego se integra.

Tomemos tiempos de malla $z<z'$ a distancia $u\le 4W+2$ en la ventana ampliada por una unidad. El puente en $[z,z'+w_d]$ da una cota inferior para $S_k(z')$ respecto de la interpolación de los extremos, con error $K\sqrt u$ salvo fallo de potencia arbitraria por cola normal. El de $[z-w_d,z']$ da de la misma manera una cota inferior en $z$. Al imponer además el evento de las cotas en los extremos, sin condicionar en él, se deduce
$$
       |S_k(z')-S_k(z)-k\mu u|
                       \le K(\sqrt u+u s_d/w_d)\le K'\sqrt W .
$$
La unión sobre los pares sigue siendo polinómica. Para los puntos entre tiempos de malla, $S_k$ es el máximo de $k$ trayectorias con origen y final comunes por (2). Acortar en a lo sumo una unidad puede hacerse restringiendo las trayectorias a ese tiempo, con los últimos saltos instantáneos. Prolongar se hace manteniendo las filas superiores distintas durante el tramo nuevo, retrasando hasta el nuevo final los saltos instantáneos finales que lo requieran. Para dos trayectorias la segunda no pasa tiempo en la última fila antes de la salida común. La variación se acota por $2d$ veces la mayor oscilación de un movimiento en una unidad, que cuesta $O(Kd)=o(\sqrt W)$ por reflexión y unión. Restando las dos sumas se demuestra la oscilación pedida para cada línea y con ello (3).

### 4. Dos cadenas en una pieza

En $d$ filas de Poisson y para $I,J$ deterministas como en §3, consideremos el evento de que existan dos cadenas disjuntas en marcas, con entradas en $I$ y salidas en $J$, cada una de déficit a lo sumo $B_0$ frente al libre en sus **propios** extremos. Su probabilidad es a lo sumo
$$
               K(W/w_d)^{3/2}.                                  \tag{4}
$$
Probamos el paso al máximo doble sin imponer que las cadenas fueran ya disjuntas en intervalos de ocupación.

Suprimamos las marcas recogidas en cualquiera de los cuatro tiempos extremos, perdiendo a lo sumo cuatro en total. En cada cadena completamos el recorrido por filas activas no decrecientes que pasan por la fila de cada marca recogida. Los cambios pueden hacerse entre marcas. Cuando ambas están activas sean $l\le r$ sus filas ordenadas. Las reemplazamos por las dos filas
$$
                       \min(l,d-1),\qquad \min(d,\max(r,l+1)).
$$
Son distintas, no decrecientes en el tiempo y contienen todas las filas originales presentes. La mayor pertenece al camino que entró primero y saldrá primero. Cuando aparece el segundo, el primero sólo puede subir. Cuando sale el primero, el que queda sólo puede subir al retomar la única fila activa original. En intervalos de coincidencia de filas, cada marca sólo necesita recogerse una vez por la disjunción inicial. Así se obtiene un par con las entradas y salidas ordenadas, con al menos el peso conjunto restante. Los cambios se pueden colocar en los huecos, respetando $u_{1,k}\le u_{2,k-1}$ porque mientras ambas recorren las filas la que sale primero está estrictamente arriba. Se admiten cortes de duración cero, incluidos los necesarios en las puntas.

Aplicamos [71, (1)] en la pieza, con movimientos independientes. En una trayectoria dada, la suma de cuentas en sus intervalos de fila menos la duración difiere del peso browniano en a lo sumo $K d$. Se permite el costo de los extremos por el acoplamiento simultáneo, y los extremos de la trayectoria se pueden elegir después de observar el ambiente. En el máximo escalar de cada par de tiempos vale la misma cota porque toda cadena admite cortes y toda partición permite recoger las marcas de sus intervalos. En la comparación doble sólo se precisa mayorar el peso de la pareja obtenida con el orden de filas. Si los puntos de entrada o salida de las ventanas exceden la caja, se pueden extender los relojes de forma independiente.
Por (3) aplicado en cada uno de los pares originales y al doble ordenado, y porque la suma de duraciones no cambia con el orden, el evento de dos cadenas exige
$$
     2 P_1(a,a+v)-P_2((a,a),(a+v,a+v))
         \le 2 B_0+4+K(d+\sqrt W)\le K'\sqrt W
$$
salvo fallo de potencia arbitraria. Se usó $\sqrt W/D\asymp\ell^{1/300-1/800}\gg\ell^{1/4000}$. El lado izquierdo es la brecha $Z_1-Z_2$ en la salida común por (2). En unidades $\sqrt v\,d^{-1/6}\asymp s_d$, la tolerancia es $O(K'\sqrt{W/w_d})=o(1)$. Con $U=\Lambda^2$ en [81, (1)], la pertenencia al intervalo de borde cuesta fallo despreciable y la brecha da (4). Los eventos de existencia en la caja discreta se pueden leer en las marcas de la pieza, comparando los órdenes de los extremos con una lista finita de tiempos.

### 5. Unión sobre las fronteras de la partición

En el acierto de las tangentes de [90, (2)], por la misma suma de [98, §2] hasta altura $d\asymp H/N$, en las piezas de la primera cadena se tiene
$$
                         |v_d-d\ell|\le K\ell d^{2/3}
$$
para cada duración $v_d$. En efecto $\ell^{-1/60}+\sqrt{B_0/(d D)}=o(d^{-1/3})$ en ese rango y la suma de errores es $o(1)$. La prueba no necesita que $d\ge H/2$ cuando se verifica directamente esa pequeñez.

Anotemos para cada tiempo de frontera de la primera cadena su celda de una malla de longitud $W$. Dada una celda, para la siguiente quedan a lo sumo $K\ell H^{2/3}/W=K\ell^{1/400}$ opciones. Si la separación del §1 no ocurre, los dos tiempos correspondientes quedan en la misma ampliación de la celda de longitud $4W$. En cada pieza se tienen dos cadenas disjuntas de déficit $\le B_0$ respecto de sus propios libres por reemplazo en las filas de la pieza, con los cortes efectivos. Las ventanas ampliadas de las dos fronteras de la pieza están en el dominio del §3 por la cota de duración.

Para una sucesión fija de celdas que verifica esas restricciones, los eventos del §4 son independientes por filas disjuntas. No se condiciona en la regularidad de las duraciones. La cota de (4) en cada pieza es $\le K\ell^{-3/800}$ ya que $W/w_d\asymp N^{2/3}\ell^{-1/400}$. Al sumar sobre posiciones de la franja y celda inicial se paga sólo un polinomio. La probabilidad de fallo en el acierto inicial queda acotada por ese polinomio por
$$
              (K\ell^{1/400}\ell^{-3/800})^N
                        =(K\ell^{-1/800})^N,
$$
menor que cualquier potencia de $\ell^{-1}$. Esto demuestra el enunciado.

---

<a id="capitulo-103"></a>

## [103] Ahorro colectivo y coeficiente de la forma cerca del eje

Se compara el costo total de las visitas con una suma de costos locales en la canónica de la misma caja. Los tramos usados para demostrar que se paga cada costo pueden superponerse. Las ventanas donde se cobra el costo se mantienen disjuntas. Usamos [96]–[102] y sus entradas.

### 1. Enunciado y parámetros

Tomemos $\ell\to\infty$, $m$ entero y $T=m\ell$. Usemos los relojes de Poisson independientes de tasa uno, $L$ el libre de la caja determinista de $m$ filas en $[0,T]$, $V$ las visitas completas con piso cero y $H_G$ el valor de OSBD de [59, §§1–2] también con piso cero. Sean
$$
 \begin{split}
        &D=\sqrt\ell,\qquad q=m/\ell,\qquad
        \Lambda=\log(2+\ell),\qquad \delta=1/10000,\\
        &\ell^{3/2}\le m\le\ell^{3/2+\delta},\qquad
        H=\lfloor\ell^{1/100}\rfloor,\qquad R=\ell^{1/10}.
 \end{split}
$$
Sea $\Sigma$ la suma de los costos $c$ de las llegadas buenas de [97, §5] en la región $\mathcal A$ de [99, §1] en la canónica de la caja. Se tienen por separado
$$
 \begin{split}
      \mathbb E[(L-V-\Sigma)_+]&\le C q\,\ell^{-1/250},\\
      \mathbb E[(\Sigma-(L-V))_+]&\le C q\,\ell^{-1/30000}.
 \end{split}                                                       \tag{1}
$$
En particular con $\kappa$ de [96, (8)–(9)],
$$
 \mathbb E(L-H_G)=\kappa q+O(q\ell^{-1/30000}),\qquad
          \kappa=\left(\frac{3+\sqrt5}{2}-\frac53+
                            \frac{9\sqrt3}{4\pi}\right)^{-1}.      \tag{2}
$$
Ambas partes de (1) con $H_G$ en lugar de $V$ cumplen las mismas cotas simultáneamente en los perfiles $S\le G\le F$ en el sentido de esperanza de los supremos. No se afirma que la suma $\Sigma$ pueda reemplazarse por su media en (1).

Como consecuencia, para la forma física $g$ de [56],
$$
      v(\ell)=\ell+2\sqrt\ell-g(\ell)
                     =\kappa/\ell+O(\ell^{-1-1/30000}).          \tag{3}
$$
La prueba de (1) es en los mismos relojes. Para (3) se usa además la comparación de medias por el método de leyes [67, (1)] con [72, (1)].

### 2. Realización de la suma

Fijemos una precisión $A$ suficientemente grande para todas las estimaciones simultáneas de excepción de potencia arbitraria. En el fallo, en ambos signos, se puede pagar la cuenta total de la caja más $m\lceil\Lambda^2\rceil$ por $\Sigma$, y usar Cauchy–Schwarz porque sus momentos son polinómicos. Usaremos $K$ por potencias fijas de $\Lambda$ con constantes. En el acierto se tiene viabilidad de las visitas y ausencia de huecos de longitud $K$ en toda fila con $K$ suficientemente grande.

En la canónica $\pi$ de [97, §1], tomemos cada llegada buena de la suma. Sea $i$ su predecesor, $j=i+2$ la etiqueta de llegada y $t$ su tiempo. Por [97, §6] la ventana $[t-R,t+R]$ tiene como libre de esas tres filas el peso recogido allí por $\pi$. Exigir al menos una marca de la fila intermedia cuesta $c$ en esa ventana. Tomemos un óptimo de tal exigencia y reemplacemos la porción original. Se puede hacer a la vez en todas las ventanas, pues dos llegadas buenas distan más de $3R$ por la permanencia de las etiquetas de [97, §2]. Los tramos $[t-2R,t-R)$ y $(t+R,t+2R]$ permanecen intactos y contienen respectivamente marcas elegidas de $i$ y $j$ por los huecos y la maximalidad de $\pi$. No se destruye entonces ninguna visita de la cadena.

En los cortes compatibles de [92, §1] se pueden conservar todos los tiempos salvo las dos fronteras con la fila $i+1$, inicialmente de tiempo $t$. Los nuevos cortes se pueden tomar dentro de la ventana, incluso si la nueva porción sólo usa la intermedia. De este modo cada corte cambia en a lo sumo $R$. Como en [92, §4] se dividen las filas en bloques de alturas entre $M_0$ y $2M_0$ del acierto de [90, §2]. Las duraciones nuevas tienen tiempos medios por fila en $[\ell/4,4\ell]$. En los bloques donde aún faltan visitas se usa [44, (4a)] con esos cortes obteniendo todas las visitas con pérdida adicional $\le K$ por bloque. La trayectoria ya modificada cuesta exactamente $\Sigma$ antes de esta corrección y su peso en cada bloque es a lo sumo el libre en él.

El número de bloques a corregir es a lo sumo el de filas faltantes de $\pi$ que no se pagan en $\Sigma$, con esperanza $\le C q\ell^{-1/200}$ por [99, §§1 y 5]. Así resulta la primera cota de (1) tras absorber $K$.

### 3. Qué costos no puede ahorrar una trayectoria de visitas

En el acierto fijemos una cadena óptima $\rho$ para $V$. Para la llegada del §2, escribamos $r=i+1$ y consideremos los grupos de $H$ filas
$$
                       [r-2H,r-H-1],\qquad [r+H+1,r+2H].
$$
Están dentro de la caja por la región de [99, §1]. Llamemos acompañada a la llegada si en cada grupo hay una marca común de $\pi$ y $\rho$.

Para una llegada acompañada, tomemos dos de esas marcas, una en cada grupo, con etiquetas $p_1,p_2$ y tiempos $u_1,u_2$. La porción de $\pi$ entre ellas, incluyéndolas, es libre óptima en $[p_1,p_2]\times[u_1,u_2]$, y la de $\rho$ lo es para las visitas a esas filas. En efecto cada óptimo local debe incluir las marcas extremas, pues se le podrían agregar si faltaran. La porción de $\rho$ ya incluye toda fila estrictamente intermedia por monotonía y visitas. Se puede reemplazar el tramo entre marcas conservando el resto de la cadena en cada problema.

La duración $u_2-u_1$ está entre $\ell/4$ y $4\ell$ por fila en esas $d=p_2-p_1+1$ filas por [90, §2] en $\pi$, usando para la cota inferior las $d-2$ filas estrictamente intermedias y para la superior las $d$ completas. Por [44, (4a)] simultáneo en esas puntas, al cambiar en $\pi$ ese tramo por el de $\rho$ se obtiene una cadena en la caja entera de déficit a lo sumo
$$
                   C d^2\Lambda\le C'H^2\Lambda<B=\ell^{3/100}.
$$
Estamos dentro de $d\le\lfloor\ell^{1/20}\rfloor$ para $\ell$ grande. La ventana $[t-R,t+R]$ es estrictamente interior al tramo, pues $\pi$ permanece en las filas $i,j$ a distancia $3R$ del salto en los lados correspondientes.

Por la propiedad de [97, §§2 y 6] aplicada a esa cadena, $\rho$ pasa por $i$ y $j$ en los dos extremos de la ventana. En particular debe visitar $r$ en su interior. Al reemplazar en $\rho$ sólo la parte de esa ventana por el libre local, se ganan al menos $c$ marcas. Estos reemplazos pueden hacerse todos juntos en $\rho$ pues las ventanas son disjuntas y las etiquetas en sus extremos están en el orden de $\pi$. No se concatenan los tramos entre marcas comunes. El resultado es una cadena libre y por ello
$$
      L-V\ \ge\sum_{\text{llegadas acompañadas de }\Sigma}c .
                                                                    \tag{4}
$$

### 4. Costo esperado de las llegadas no acompañadas

Sea $Z$ el de [101, §1]. Toda llegada de $\Sigma$ da una fila distinta en $Z$, pues $r\in\mathcal I$ y $\pi$ la omite. Con $b=D\ell^{1/5000}$, por Markov y [92, (1)],
$$
                 \Pr(L-V>b)\le C q/b\le C\ell^{-1/10000}.
$$
En este evento la esperanza de la masa de $\Sigma$ queda acotada por
$$
    \lceil\Lambda^2\rceil\,\|Z\|_2\Pr(L-V>b)^{1/2}
                                \le K q\ell^{-1/20000}            \tag{5}
$$
por [101, (1)]. No se usa aquí una hipótesis de concentración del costo sobre su media.

En $L-V\le b$, ambas cadenas están dentro de la tolerancia $B_0$ de [102]. Toda llegada no acompañada requiere disjunción en marcas en alguno de los grupos del §3. Por [102, §1], en el acierto simultáneo, en alguna de sus $\lceil\Lambda\rceil+1$ fronteras deterministas hay separación temporal de al menos $W$ en la notación de ese capítulo. Así para cada $r$ se necesita $O_r\cap A_f(b)$ en la notación de [101] para alguno de esos $f$. Se tiene $|f-r|\ge H/4$ y las distancias de $f$ a los bordes son mayores que $2\ell^{1/4}$. Los grupos y sus particiones se fijan por cada entero $r$ antes de usar las probabilidades. Por (2) de [101] y unión, la esperanza de los costos de estas llegadas es a lo sumo
$$
      K m(\lceil\Lambda\rceil+1)\lceil\Lambda^2\rceil
                         \ell^{-1-1/1400}\le K' q\ell^{-1/1400}.
$$
Esto, (4) y (5) dan la segunda cota de (1) porque $1/30000<1/20000$.

### 5. Perfiles y forma

En las puntas deterministas los extremos cerrados y semiabiertos dan los mismos valores casi seguramente. Por [61, (1)] y [59, §2] se tiene simultáneamente $0\le H_G-V\le K$ salvo el fallo admitido. El costo esperado es $O(K)$ también tras tomar el supremo sobre perfiles y pagar la excepción por las cuentas totales. Queda absorbido en (1) porque $q\ge\ell^{1/2}$. La fórmula (2) se deduce ahora de [99, (2)].

Para [67, (1)] tomemos $m=\lfloor\ell^{3/2+\delta}\rfloor$ y $\gamma=1/2-1/100000$ permitido por [72, (1)]. Su error por fila se acota por
$$
         C \ell^{1/2-\gamma}m^{-2/3}
             \le C'\ell^{-1-2\delta/3+1/100000}
             =o(\ell^{-1-1/30000}).
$$
Usando (2) para la media se prueba (3). No se deriva el resto respecto de la pendiente. Las estimaciones que identifican $v$ y una pendiente de apoyo en [67] tienen precisiones y usos diferentes.

---

<a id="capitulo-104"></a>

## [104] Umbral del centrado libre y primer término explícito

La estimación [103, (3)] permite determinar el efecto de usar el centro libre en los límites de OSBD. Para la pendiente hace falta controlar la variación del defecto en escalas pequeñas. Se usa [64, (2)] con [72, (1)].

### 1. Pendiente de la forma

Denotemos por
$$
     a_0(\ell)=\ell+2\sqrt\ell,\qquad
     \beta=1+\ell^{-1/2},\qquad \xi=1/30000.
$$
Para todo $0<\xi'<\xi/2$, cada $b_\ell\in\partial^+g(\ell)$ satisface
$$
                |b_\ell-\beta|\le C_{\xi'}\ell^{-3/2-\xi'}.      \tag{1}
$$
En efecto para $h=\ell^{1/2-\xi/2}$ y $0<\gamma<1/2$ se tiene, por el resto de tangente citado con parámetro de distancia $2$,
$$
 \left|v(\ell+h)-v(\ell)-(\beta-b_\ell)h\right|
             \le C_\gamma\ell^{-\gamma}
                    (h^2\ell^{-3/2}+\ell^{-7/2}).
$$
Por [103, (3)] la diferencia de $v$ es $O(h/\ell^2+\ell^{-1-\xi})$. Dividiendo por $h$ y tomando $1/2-\gamma<\xi/2-\xi'$ se obtiene (1). La precisión no permite interpretar el término $\kappa/\ell^2$ como una corrección ya identificada para $b_\ell$.

### 2. Efecto en el campo

Usemos las coordenadas y escalas de [59, (1)] con $K\to\infty$, $\ell\to\infty$, $K\le\ell^\nu$ de grado fijo, $\tau\sim2\ell K^{2/3}$ y $\sigma\sim\sqrt\ell K^{1/3}$. Sea $\mathcal L$ el paisaje acoplado allí. Para $z=(x,s;y,t)$, consideremos el campo $B^G_{\rm lib}$ de las mismas alturas de OSBD centradas por
$$
            \chi_{\rm lib}(z)=K a_0(\ell)(t-s)+\beta\tau(y-x)
$$
y divididas por $\sigma$. Definimos el factor $\rho=K^{2/3}/\ell^{3/2}$. En la misma realización de todas las cajas, uniformemente en compactos de $s<t$ y simultáneamente en los perfiles, se tiene
$$
    B^G_{\rm lib}(z)=\mathcal L(z)-\kappa\rho(t-s)
                         +o_{\mathbb P}(1+\rho).                 \tag{2}
$$
En efecto la diferencia frente a [59, (1)] es exactamente
$$
       -K v(\ell)(t-s)/\sigma+(b_\ell-\beta)\tau(y-x)/\sigma .
$$
En cada compacto la segunda contribución tiene módulo a lo sumo
$C K^{1/3}\ell^{-1-\xi'}=C\sqrt\rho\,\ell^{-1/4-\xi'}=o(1+\rho)$.
El primer término tiene la expansión de (2) con error $o(\rho)$ por [103, (3)]. Se admiten los redondeos de [59, §2] por el mismo cálculo, con los mismos centros.
Así si $\rho\to r<\infty$, el límite uniforme es $\mathcal L(z)-\kappa r(t-s)$. Si $\rho\to\infty$, al dividir el campo ya centrado por $\rho$ se obtiene $-\kappa(t-s)$ uniformemente en probabilidad. En particular el supremo en todo compacto no vacío tiende a $-\infty$ en probabilidad sin esta última división. Estas conclusiones caracterizan por subsucesiones el alcance del centrado libre. La convergencia al paisaje en su normalización original exige y admite $\rho\to0$, por la ley no invariante bajo traslaciones de una altura a tiempo positivo.

### 3. Una altura

Sean $\ell=t/k$ y $\rho=k^{2/3}/\ell^{3/2}=(k/t^{9/13})^{13/6}$ en el régimen de [59, (3)]. De (3) de [103] y [59, (3)] resulta
$$
   \frac{h_G(t,k)-t-2\sqrt{tk}}{\sqrt t\,k^{-1/6}}
       \ \Longrightarrow\ {\rm TW}_{\rm GUE}-\kappa r
                                  \qquad\text{si }\rho\to r<\infty .
                                                                    \tag{3}
$$
Si $\rho\to\infty$ el lado izquierdo dividido por $\rho$ converge en probabilidad a $-\kappa$. Así, para $k=t^{a+o(1)}$, el centro libre es suficiente si $0<a<9/13$ y da divergencia negativa si $9/13<a<1$. A $a=9/13$ interesa el cociente real de las escalas, al igual que en el campo. Se conserva la uniformidad en los perfiles por el encierro de [59].

### 4. Dos recetas intermedias

* En la altura se puede centrar por $k(a_0(\ell)-\kappa/\ell)$ si $k=o(\ell^{9/4+3\xi/2})$, usando la misma escala de (3). En el campo se admite $\chi_{\rm lib}-K\kappa(t-s)/\ell$ si $K=o(\ell^{9/4+3\xi/2})$. La diferencia del término de valor con el centro exacto, en unidades de altura, es $O(\rho\ell^{-\xi})=o(1)$ y la de pendiente también se desvanece por (1).
* Con el término de valor exacto $K g(\ell)(t-s)$ se puede tomar $\beta$ en vez de $b_\ell$ en la pendiente si $K\le\ell^\alpha$ con $\alpha<3+3\xi/2$ fijo. Basta tomar $\xi'<\xi/2$ suficientemente próximo a ese límite en (1), pues $K^{1/3}\ell^{-1-\xi'}=o(1)$.

En los exponentes restantes siguen valiendo [59] y las recetas de calibración por dos medias de [60] y [66]. Las cotas de esta nota son de cambio de centros en las leyes. No se ha usado aquí una estimación de la diferencia aleatoria entre OSBD y el libre centrados por sus respectivas formas.

---

<a id="capitulo-105"></a>

## [105] Rigidez por orden entre dos paisajes dirigidos

Combinamos la independencia conjunta en intervalos disjuntos con una desigualdad unilateral entre dos procesos que tienen la misma ley marginal. Así se puede reconocer un límite diagonal sin controlar la varianza del defecto antes del límite.

### 1. Enunciado

Sean $A,B$ dos directed landscapes en una misma realización, en la normalización de [DOV, Def. 10.1]. Supongamos que para toda partición determinista $s=t_0<t_1<\cdots<t_n=t$ son independientes las parejas de hojas
$$
 (A_i,B_i)=\big(A(\cdot,t_{i-1};\cdot,t_i),
               B(\cdot,t_{i-1};\cdot,t_i)\big),\qquad 1\le i\le n .
$$
No se pide independencia de las dos componentes de una pareja. Si para alguna constante finita $C\ge0$ se tiene casi seguramente
$$
        A(x,s;y,t)\ \ge\ B(x,s;y,t)-C(t-s),\qquad s<t,           \tag{1}
$$
simultáneamente en las cuatro coordenadas, entonces $A=B$ casi seguramente. Basta imponer las hipótesis en tiempos racionales y (1) con posiciones racionales, por continuidad.

Más generalmente, fijados $M>0$ y $s<t$ racionales, tomemos la partición uniforme con $h=(t-s)/n$. Basta en lugar de (1) que para todas estas elecciones
$$
    \sum_{i=1}^n \mathbb E
     \sup_{u,v\in[-M,M]}(B_i(u,v)-A_i(u,v))_+
            =o\left(n^{1/3}/\log^{2/3}(2+n)\right).             \tag{2}
$$
En particular sirve el error unilateral $C h^\alpha$ para cualquier $\alpha>2/3$, incluso con $C$ aleatorio integrable común a todas las posiciones de $[-M,M]$ y tiempos de $[s,t]$, para duraciones arbitrariamente pequeñas. En (1) basta que $C$ sea una variable aleatoria finita con un momento de orden $p>2/3$, como se verá en §3.

### 2. Sustituciones con el exterior fijo

Fijemos $(x,s;y,t)$ racional y $M\ge 1+\max(|x|,|y|)$. Para una lista $D_1,\ldots,D_n$ de núcleos continuos en $[-M,M]^2$ definimos
$$
   F(D_1,\ldots,D_n)=f\left(\max_{z_1,\ldots,z_{n-1}\in[-M,M]}
               \sum_{i=1}^n D_i(z_{i-1},z_i)\right),
 \qquad z_0=x,\quad z_n=y,
$$
con $f$ estrictamente creciente de constante de Lipschitz uno y valores en $[0,1]$, por ejemplo $f(a)=1/2+\arctan(a)/\pi$. Es una función medible y no decreciente de cada núcleo, de constante de Lipschitz a lo sumo uno en cada uno por separado para la norma uniforme.

Sea $U_i=F(A_1,\ldots,A_i,B_{i+1},\ldots,B_n)$ para $0\le i\le n$ y $D_i^*=U_i-U_{i-1}$ para $1\le i\le n$. Denotemos por $X_i$ el valor de $F$ con todas las hojas de $A$ salvo la $i$-ésima, reemplazada por el núcleo determinista $-(u-v)^2/h$. Dadas las parejas exteriores a $i$, las dos hojas interiores tienen la misma ley y $X_i$ está fijada. Se sigue
$$
 \mathbb E[X_iD_i^*]=0,\qquad
 \mathbb E(U_n-U_0)^2
     =2\mathbb E\sum_{i=1}^n(U_n-X_i)D_i^*.                     \tag{3}
$$
En la segunda igualdad usamos $\mathbb E U_n^2=\mathbb E U_0^2$ y telescopía. Por monotonía y acotación se tiene a la vez
$$
 \begin{split}
   \sum_i|D_i^*|
      &\le 1+2\sum_i\min\{1,\sup_{[-M,M]^2}(B_i-A_i)_+\},\\
   \max_i|U_n-X_i|
      &\le\max_i\sup_{[-M,M]^2}|A_i(u,v)+(u-v)^2/h|.
 \end{split}                                                       \tag{4}
$$
En efecto $|D_i^*|=D_i^*+2(-D_i^*)_+$ y el primer término se suma con su signo. La primera cota es $1+2C(t-s)$ bajo (1).

Por [87, §6] a duración uno y la ley de cada hoja reescalada hay constantes según $M,s,t$ tales que, con probabilidad $\ge1-O(n^{-4})$,
$$
          \max_i|U_n-X_i|
                   \le C_{M,s,t} n^{-1/3}\log^{2/3}(2+n).        \tag{5}
$$
Detallamos el exponente del logaritmo. Se usa la estimación conjunta en $j,n$ de los ensayos 1 y 2 de [87, §6], con **un único radio** $b$ diádico de orden $2+Mh^{-2/3}+n$ para cada hoja de duración uno. Sea $j=\log_2 b$. Se toman las mallas a partir del menor $k_0$ con $b2^{-k_0/3}\le1/8$, hasta todos los niveles $k\ge k_0$. El fallo de esos ensayos con constante fija $m_0$ suficientemente grande es, por hoja, a lo sumo
$$
          C\sum_{k\ge k_0}2^{16(j+k)}e^{-c m_0^{3/2}(j+k)}
                         \le C b^{-6}.
$$
La cota de un punto en la primera malla y [87, (13)] dan $C(j+k_0)^{2/3}$ para el supremo del residuo sobre las puntas de módulo $\le Mh^{-2/3}$ a tiempos $0,1$. Al reescalar se multiplica por $h^{1/3}$. La unión sobre las $n$ hojas prueba (5). Usar sólo la versión de (5) de [87] con una constante aleatoria truncada por una potencia del logaritmo daría una pérdida logarítmica innecesaria en (2).

En (3), el costo en el fallo de (5) es $O(n^{-3})$ por la acotación de $f$. Por (2), (4) y (5) se llega a $\mathbb E(U_n-U_0)^2\to0$ para $M$ fijo.

### 3. Retiro de la restricción espacial

Casi seguramente existe $M_*<\infty$ tal que para $M\ge M_*$ y **toda** partición se tiene
$$
             U_n=f(A(x,s;y,t)),\qquad U_0=f(B(x,s;y,t)).
$$
En efecto en cualquiera de los dos paisajes el máximo de la composición en cada corte $r\in(s,t)$ se localiza en una misma ventana acotada. Por [87, (5)] la suma de los dos tramos a través de $z$ tiene cota superior $-c z^2+C_*\log^2(2+|z|)$ para $|z|$ grande, con $C_*$ finita y uniforme en $r$, pues $d^{1/3}\log^{4/3}(1/d)$ está acotado para $0<d<1$. La altura directa es finita. Al iterar la composición por máximos, cada lista óptima debe maximizar también a través de cada uno de sus cortes por separado, exactamente como en [87, §3]. Basta incluir esas ventanas para ambos paisajes.

Por tanto la esperanza del cuadrado de la diferencia de las dos evaluaciones con $f$ es a lo sumo $\limsup_n\mathbb E(U_n-U_0)^2+\Pr(M_*>M)$. Podemos tomar $M_*$ medible usando la constante de [87, (5)] y las dos alturas, o por los cortes racionales en cuestión. Dejando $M\to\infty$ se obtiene igualdad casi segura por inyectividad. El argumento en el conjunto numerable de puntas racionales y la continuidad prueban la afirmación.

Si en (1) se usa $C$ aleatorio con $\mathbb E C^p<\infty$ y $2/3<p\le1$, en la primera línea de (4) basta $\mathbb E\min(1,Ch)\le h^p\mathbb E C^p$. Así la suma de esperanzas truncadas satisface el orden pedido en (2) y vale la misma conclusión. Para $p>1$ basta la integrabilidad. Por separado, en (2) el error integrable de orden $h^\alpha$ con $\alpha>2/3$ da $O(n^{1-\alpha})$.

---

<a id="capitulo-106"></a>

## [106] Identificación del límite conjunto en los mismos relojes

Aplicamos la rigidez de [105] en el umbral del centrado libre. Separamos la coincidencia de los valores centrados y el límite del costo sin centrar. La identificación conjunta de esta nota utiliza sólo la cota superior del defecto de la forma y una cota de pendiente. El valor explícito del costo se añade al final.

### 1. Convenciones y afirmaciones

Tomemos $\ell,K\to\infty$ con
$$
                \rho=K^{2/3}\ell^{-3/2}=O(1).
$$
La escala admite $K\asymp\ell^{9/4}$ sin pedir que el cociente converja. Sean $w_K,s_K,\mathcal H_{\ell,K},i,j,u,v$ como en [58, (1)], $a_0,\beta$ como en [104, §1]. En las mismas filas $(i,j]$ y los mismos tiempos $[u,v]$, con los mismos relojes, pongamos
$$
   \mathcal P_{\ell,K}(z)=
    \frac{L_{(i,j]}(u,v)-(j-i)a_0(\ell)-\beta w_K(y-x)}{s_K},
$$
con $L$ el libre de Poisson de [67]. Para cada compacto $\mathcal C\subset U=\{s<t\}$ se tiene
$$
 \sup_{z\in\mathcal C}
       |\mathcal P_{\ell,K}(z)-\mathcal H_{\ell,K}(z)|
                                     \xrightarrow{\mathbb P}0.     \tag{1}
$$
En coordenadas de OSBD usemos [59, (1)] con $\tau\sim w_K$, $\sigma\sim s_K$, $T=K\ell$, centro $\chi$ y campos $B^G_r$ de [87, §1], permitiendo también estos equivalentes arbitrarios en las escalas. El libre correspondiente $\mathcal P^{\,o}_r$ usa las columnas $i,\ldots,j$ y los tiempos $Ts+\tau x,Tt+\tau y$, con perturbaciones y convenciones de marcas $r$ como las de OSBD. Su centro es $\chi_{\rm lib}=K a_0(\ell)(t-s)+\beta\tau(y-x)$ y se divide por $\sigma$. Para cada $B_0$ fijo se admiten perturbaciones de módulo $\le B_0\log(2+\ell)$. Entonces
$$
 \sup_{z\in\mathcal C}\sup_{G,r,r'}
       |\mathcal P^{\,o}_r(z)-B^G_{r'}(z)|
                                      \xrightarrow{\mathbb P}0.    \tag{2}
$$
Tanto $G$ entre semilla y plano como las dos versiones de puntas pueden elegirse con los relojes y por separado en cada evaluación. Como en [87] el enunciado se interpreta mediante un evento medible simultáneo. El costo en las alturas crudas correspondientes, libre menos OSBD, dividido por $\sigma$, es
$$
                    \kappa\rho(t-s)+o_{\mathbb P}(1)               \tag{3}
$$
con la misma uniformidad y $\kappa$ de [103, (2)]. Se entienden siempre errores infinitos ante puntas no admisibles o alturas no finitas. En una altura se toma $K=k$, $T=t$ y la caja con $k$ columnas y duración $t$, como se precisa en §3.

### 2. Límite conjunto

Para las visitas se tiene [87, (1)]. La misma construcción acopla $\mathcal P_{\ell,K}$ a un paisaje con la misma cota de fallo. En efecto en el régimen $K\ge\ell^{1/100}$ en [87, §§2–4] tomamos siempre el libre en vez de las visitas con $a_0,\beta$ en lugar de $g,b_\ell$. El acoplamiento de una pieza es [86, (1)–(2)] para esa elección, las estimaciones simultáneas (1)–(4) de [74] incluyen el libre y la composición es [67, §3]. En el otro régimen basta [71, (4)] sin el costo de exigir las visitas y sin cambio de centro. En (7) de [87] los cuatro enlaces tienen la misma cota inferior por [74, (2)]. Así se llega a [87, (9)] con el libre, y se redondea en (8).

En cada índice adjuntamos ambos paisajes a los relojes originales, usando por separado las leyes condicionales dadas las filas completas en esos acoplamientos. Sea $(A_K,B_K)$ la pareja que aproxima al libre y a las visitas respectivamente. Todas sus leyes son tensas en $C(U)^2$ con la convergencia localmente uniforme, por tener dos marginales fijas en un espacio polaco. Sea $(A,B)$ cualquier límite en ley de una subsucesión. Son dos paisajes. Sobre una lista finita de puntas racionales, los dos campos de los relojes convergen conjuntamente en ley a sus evaluaciones por la aproximación en probabilidad. Si se precisa una versión real en esa lista, se pone cero en cada evaluación no finita. La probabilidad de que se use tiende a cero.

Para tiempos de partición racionales, las parejas de evaluaciones en cada intervalo dependen exclusivamente de sus filas $(\lfloor Ks\rfloor,\lfloor Kt\rfloor]$. Tales grupos son disjuntos. La independencia conjunta entre intervalos pasa al límite en cada lista finita, luego a las hojas por continuidad y generación de su sigma-álgebra por evaluaciones racionales. No se usó independencia entre los paisajes adjuntos tras desintegrar.

Por [92, (2)] se tiene $0\le v(\ell)=a_0(\ell)-g(\ell)\le C/\ell$. En la estimación de tangente de [64, (2)] con [72, (1)] tomemos la distancia $\sqrt\ell$, parámetro de ventana $2$ y exponente $3/8$, de modo que
$$
 |\beta-b_\ell|\le C\ell^{-3/2}+C\ell^{-11/8}.
$$
En efecto los dos valores de $v$ tienen suma $O(1/\ell)$ y el resto de tangente es $O(\ell^{-7/8})$ antes de dividir por $\sqrt\ell$. En cada punto fijo de $U$, por orden en crudo,
$$
 \mathcal P_{\ell,K}(z)-\mathcal H_{\ell,K}(z)
  \ \ge\ -\frac{(j-i)v(\ell)}{s_K}
            -(\beta-b_\ell)\frac{w_K}{s_K}(y-x)
  \ \ge\ -C'(t-s)-o(1).                                         \tag{4}
$$
Usamos $K/(\ell s_K)=\rho$ acotado y $w_K/s_K=2s_K=O(\ell^{5/4})$. La constante no depende del punto. La desigualdad para las versiones reales se impone sólo en viabilidad. Por paso al límite en conjuntos cerrados, con tolerancias positivas que luego se hacen tender a cero, vale $A\ge B-C'(t-s)$ casi seguramente en todos los puntos racionales y de ahí en todo $U$. Se aplica [105, (1)]. Cada límite es diagonal y la norma de $A_K-B_K$ en el compacto tiende a cero en probabilidad por continuidad de esa norma. Se obtiene (1) por las dos aproximaciones. La afirmación de probabilidad se refiere sólo a los relojes.

### 3. Vuelta a las columnas

Con $p=Ts+\tau x,\ q=Tt+\tau y$ se aplican los campos de (1) en los argumentos
$$
        \left(\frac{p-(i-1)\ell}{w_K},\,\frac{i-1}K\ ;\
              \frac{q-j\ell}{w_K},\,\frac jK\right).
$$
Estas coordenadas convergen uniformemente a las originales y permanecen en un compacto ampliado de $U$. El costo en [58, (1)] de usar $\chi$ en lugar del centro correspondiente a las nuevas puntas es $O(\sqrt\ell)$ por la identidad con $c_\ell$ de [87, §4]. Para el libre la misma identidad usa $a_0(\ell)-\ell\beta=\sqrt\ell$. Los costos divididos por $\sigma$ son $O(K^{-1/3})$ y el factor común $s_K/\sigma$ tiende a uno.

Por [61, (1)] la comparación entre las visitas en $[p,q]$ y todas las variantes de OSBD cuesta $O_A(\log(2+\ell))$ en crudo con fallo de potencia arbitraria, como en [87, §4]. Para el libre basta encerrar todos los intervalos perturbados entre dos con puntas cerradas y desplazamientos de $(B_0+1)\log(2+\ell)$ en ambos sentidos. El libre es monótono por inclusión. Para cada uno de los dos intervalos se hace la sustitución de coordenadas anterior con sus tiempos modificados, a distancia espacial adicional $O(\log(2+\ell)/w_K)$ y con costo adicional de centro $O(\log(2+\ell))$. La diferencia de las dos evaluaciones de $\mathcal P_{\ell,K}$ tiende uniformemente a cero en probabilidad por §2 y continuidad uniforme en el compacto ampliado de un paisaje de ley fija. Se prueba (2). Por la identidad de centros
$$
    (\chi_{\rm lib}-\chi)/\sigma=\kappa\rho(t-s)+o(1)
$$
por [103, (3)] y la estimación bilateral de la pendiente anterior a (4), queda (3). Todas las inclusiones y comparaciones se imponen antes de las selecciones.

En una altura, con la ley de $k$ columnas desde $1$ y duración $t=k\ell$, se usa directamente (1) en $(0,0;0,1)$, donde aparecen las $k$ columnas $(0,k]$, y [61, (1)]. Así para $k^{2/3}\ell^{-3/2}=O(1)$ y $k,\ell\to\infty$,
$$
   \sup_{S\le G\le F}
        \frac{|L_k(0,t)-h_G(t,k)-\kappa k/\ell|}{s_k}
                                      \xrightarrow{\mathbb P}0.
$$
Con piso cero en la altura se tiene además convergencia en $L^p$ para cada $p\ge1$ finito. En efecto los dos extremos de OSBD centrados por la forma y divididos por $s_k$ tienen momentos acotados de orden $2p$ por [60, §3], también leyendo $k$ columnas como en [59, (3)]. Para el libre sirven [67, §§3–4] y las cotas de momentos de [45] con su cambio de centro o, por debajo de la base, [71, (4)] y la cota de un punto de la referencia. El desplazamiento determinista adicional en unidades $s_k$ permanece acotado. Esto da integrabilidad uniforme de la potencia $p$ de la diferencia.

---

<a id="capitulo-108"></a>

## [108] Error condicional al cambiar una franja intermedia

Se cambia un intervalo de filas en un producto de tres núcleos. Los otros dos usan el libre o visitas completas, con los centros de sus propias leyes. La cota de la diferencia de medias se medirá en las unidades de la franja que se cambia, aun cuando la ventana total sea mucho más ancha. Esto permitirá telescopar los errores condicionales en varias escalas al estudiar los mismos relojes.

### 1. Datos

Sean $\nu\ge2$, $R\ge1$, $0<\gamma<1/2$ fijos, $\ell\to\infty$, $m\le\ell^\nu$. Usemos los desplazamientos de [77, §1] con $\lambda=\ell$, $s_j=\sqrt\ell\,j^{1/3}$, $w_j=2\ell j^{2/3}$. Para $0\le i<i+j\le m$, $C_{i,j}(u,v)$ es el libre de Poisson o las visitas completas en las filas $(i,i+j]$ a tiempos $i\ell+u,(i+j)\ell+v$, con puntas cerradas y sin piso. Se resta
$$
         j g_D(\ell)+b_D(\ell)(v-u)
$$
según la elección $D=L,V$ en [74, §1], con un mismo apoyo determinista para las visitas de todas las bandas. Se escribe $-\infty$ para tiempos inválidos o visitas inviables. Una banda de altura cero es el núcleo identidad, que vale cero en la diagonal y $-\infty$ fuera. Todas las leyes de Poisson se realizan con los mismos relojes de cada fila, independientes de tasa uno.

Escribamos $m=n+d+r$ con $d\ge\ell$ entero y $n,r\ge0$ enteros. Sean $f,g_0$ datos deterministas semicontinuos superiores sobre $I_m=[-Rw_m,Rw_m]$, cada uno de máximo cero, permitiéndose $-\infty$. Elegimos dos leyes puras $P,S$ para prefijo y sufijo respectivamente. En esta nota $P$ no denota la referencia browniana. Con la composición de [29, §1] sea
$$
 \begin{split}
    U_D^{\rm raw}
       &= f\star C^P_{0,n}\star C^D_{n,d}
                     \star C^S_{n+d,r}\star g_0,\\
    U_D&=\max\{-\ell^{3\nu+5},U_D^{\rm raw}\},\qquad D=L,V .
 \end{split}
$$
La palabra «crudo» en el superíndice sólo indica la ausencia de piso, una vez restados los centros. La maximización es sobre las dos puntas de $I_m$ y todos los tiempos intermedios. Las duraciones no negativas obligan a los cortes a permanecer entre las dos puntas físicas. Los máximos existen y son medibles por el argumento de [79, §2], también si se condiciona en los perfiles exteriores. Para todo $p$ fijo, $U_D$ tiene norma $L^p$ acotada por un polinomio en $\ell$ uniforme en las elecciones, por las cuentas totales en las ventanas y el piso.

Sea $\mathcal F$ la información de los relojes de todas las filas salvo las $d$ centrales. Entonces
$$
          \mathbb E\left|\mathbb E[U_L-U_V\mid\mathcal F]\right|
                                  \le C s_d\ell^{-\gamma}.        \tag{1}
$$
La constante puede depender de $\nu,\gamma,R$. El mismo resultado vale para $\max(b,U_L)-\max(b,U_V)$ con $b$ real $\mathcal F$-medible, sin pedir integrabilidad de $b$. Se condiciona en la diferencia. Una cota punto a punto para todas las realizaciones del exterior no forma parte de (1).

Además para cualquier $\alpha>0$ fijo, con fallo $O_A(\ell^{-A})$ para cada $A>0$, se tiene en ambos productos, para todo par $u,v$ de desplazamientos óptimos antes y después de la pieza central,
$$
                 |u-v|\le\ell^\alpha w_d.                       \tag{2}
$$
El piso no interviene en el acierto. Si se reemplaza la pieza central por otra cualquiera de las dos leyes en una copia independiente de sus relojes, el cambio en $U_D$ tiene módulo $\le C\ell^\alpha s_d$ con igual tipo de excepción.

### 2. Variación del dominio de las celdas activas

Tomamos $J$ como en [77, §1] con $\gamma_J>\gamma$. Elegimos $\eta>0$ cumpliendo [77, (1)] y
$$
       10^4(\nu+p_0+1)\eta<\gamma_J-\gamma,\qquad 100\eta<\alpha .
$$
En lo que sigue una excepción arbitraria es de probabilidad $O_A(\ell^{-A})$ para cada $A$ fijo. Usaremos [74] con umbral de altura $\ell^{\kappa/4}$ y exponente $\eta$, y también con exponente $\eta/100$ cuando se indique.

Para las celdas de [77, §1] con altura total $m'$ y nivel $l$ en el rango $m_b/3\le l\le m'/2$ podemos permitir
$$
        1\le R'\le\ell^{\eta/8}
$$
en lugar del radio fijo $R$. Siguen valiendo la cota $\mathbb E N_l\le C\ell^{600\nu\eta}$ y [78, (1)] con las demás definiciones intactas. Verificamos los cambios de uniformidad.

* En [74, (5)] basta que el desplazamiento inicial sea $\le C\ell^{\eta/8}w_{n+d}$ en módulo. La pendiente de la primera pieza sigue siendo comparable cuando se usa (2) de ese capítulo. En el caso $L\ge n/10$ de su prueba, la pérdida en el punto $t_0$ por la parábola a lo sumo cuesta $C\ell^{\eta/4}s_n$, absorbida por $C'\ell^\eta s_n$. En el otro caso las dos desviaciones finales en unidades $w_L$ llevan una contribución adicional de orden $\ell^{\eta/8}$, menor que $\ell^{\eta/2}$. Así se mantienen [74, (5) y (7)] y [77, (6)–(7)].
* En [77, §3] y [78, §3] los desplazamientos de interpolación del tipo $|x-y|d/(m'-l)$ son a lo sumo $C\ell^{\eta/8} w_d$ cuando $d$ es la altura que se separa del prefijo largo. Junto a $C\ell^{\eta/2} w_d$ caben en la misma ampliación $\ell^{2\eta}w_d$. Las ventanas de aplicación de [77, (5)] y de comparación con copias de [78, §2] conservan exactamente sus tamaños. La prueba de [77, (5)] está en unidades de la banda recién revelada y no usa el radio original.
* En la cuenta recursiva al final de [77] se parte de $N_l\le C\ell^{\eta/8}$ cuando $l>m'/4$. La potencia resultante está acotada por $(40(\lceil11\nu\rceil+1)+1/8)\eta<600\nu\eta$. En [78, §3], si el evento de (1) allí no es imposible por longitud, se tiene $m'/l\ge c\ell^{(128-1/8)3\eta/2}\ge\ell^{190\eta}$, suficiente para separar las $\lceil l\ell^{90\eta}\rceil$ últimas filas. En la unión de [78, §4] hay ahora $O(\ell^{\eta/8+2\nu/3})$ comienzos deterministas. El margen uno del exponente de fallo sigue siendo suficiente.

### 3. Restricción de los cortes

Se pueden invertir filas y tiempo físico en el intervalo determinista de referencia $[0,m\ell]$, reflejando todos los relojes en la recta, intercambiando los dos perfiles con reflexión de sus argumentos y mandando $(u,v)$ a $(-v,-u)$. La duración y el centro de cada pieza se conservan. Las leyes y la sigma-álgebra condicionante se transportan a los datos invertidos. Podemos por tanto tomar $n\ge r$.

Usamos primero [74, (1)–(2)] con pérdida $\ell^{\eta/100}$ para todas las bandas y tiempos en las ventanas polinómicas necesarias. Elegimos dos puntos $x_*,y_*$ donde los perfiles valen cero. Hay al menos una banda con altura $\ge m/3$. Le asignamos todo el cambio de $x_*$ a $y_*$, manteniendo desplazamientos constantes en las otras dos.
Se obtiene $U_D^{\rm raw}\ge-C_R\ell^{\eta/100}s_m$. Por la cota superior de las tres bandas y los perfiles no positivos, en cada pieza de altura $j>0$ de un óptimo, con duración $V$, es necesario
$$
           j\sqrt\ell\,(\sqrt{V/(j\ell)}-1)^2
                                     \le C_R\ell^{\eta/100}s_m.
$$
Por la identidad $x-1=2(\sqrt x-1)+(\sqrt x-1)^2$ esto implica
$$
 |V-j\ell|\le C_R\ell\left(\ell^{\eta/200}\sqrt j\,m^{1/6}
                           +\ell^{\eta/100}m^{1/3}\right).
$$
En particular ambos cortes cumplen $|u|,|v|\le \ell^{\eta/20}w_m$ para $\ell$ suficientemente grande.

Si $d>n$, tenemos $d\ge m/3$. Se restringen determinísticamente los dos cortes a la ventana anterior, de longitud $\le\ell^\eta w_d$. En el caso $n\ge d$ se usa en cambio como dominio para $v$
$$
           I'=[-\ell^{\eta/8}w_{n+d},\ell^{\eta/8}w_{n+d}],
$$
que contiene la ventana anterior y $I_m$, porque $n+d\ge m/2$. Para cada $v\in I'$ y $x\in I_m$, en la composición de las dos primeras bandas con entrada $x$ y salida $v$, se tiene por el primer punto de §2 y [74, (7)]
$$
                       |u-v|\le \ell^{6\eta}w_d
$$
para todo corte óptimo. En efecto corresponde trasladar por $v$, quedando desplazamiento de entrada $x-v$. La elección $u=v$ es viable y los tiempos en el prefijo son comparables a $n\ell$. Esto prueba (2) en ambos casos.

En todos los cortes así localizados la duración de la pieza central es comparable a $d\ell$, y su valor centrado está acotado en módulo por $C\ell^{12\eta}s_d$ usando [74, (1)–(2)]. Esto vale también para una copia, con las mismas restricciones impuestas a los dos ambientes. Evaluando en cada uno los cortes óptimos del otro se demuestra la última afirmación de §1.

Supongamos $n\ge d$. Para $v\in I'$ pongamos
$$
         F_n(v)=(f\star\widetilde C^P_{0,n})(v),\qquad
         G(v)=(C^S_{n+d,r}\star g_0)(v).
$$
La tilde usa piso cero en la altura de la banda antes de centrar, como en [77]. Extendemos $f$ a $I'$ por $-\infty$. El perfil $G$ se conserva crudo. Si es idénticamente $-\infty$ se lo sustituye en el ensayo de celdas por el perfil cero. Esto ocurre sólo en excepción arbitraria, por la prueba en $v=y_*$ de duración $r\ell$ o por identidad para $r=0$. Este perfil es independiente del prefijo. Por [77, (6)] en la versión de §2, al maximizar las dos primeras bandas con $f$ a salida fija $v$ el valor queda a distancia $\le C\ell^{4\eta}s_d$ de $F_n(v)$, a la vez para todos esos $v$ y las dos elecciones centrales. Se retiene siempre el valor $-\infty$ de $G(v)$ en los puntos que no pueden servir como corte.

Formamos las celdas de [77] en altura $m'=n+d$ y nivel $l=d$, con $F_n+G$ como función de actividad. Sólo se usa el exterior de la pieza central. Con $T=\ell^{10\eta}$ de [77, (3)], todo $v$ óptimo en cualquiera de las dos alternativas está en una celda activa, porque $2C\ell^{4\eta}<T$. Tras condicionar en el sufijo, §2 da
$$
                   \mathbb E N_d\le C\ell^{600\nu\eta}
$$
y, salvo excepción arbitraria, la cota de longitud $\ell^{128\eta}w_d$ para cada grupo formado según [78, §1].

### 4. Comparación de las medias condicionadas

En el caso $n\ge d$, a cada grupo $a$ con envolvente $J_a$ de celdas le asignamos
$$
                 I_a=J_a+[-\ell^{7\eta}w_d,\ell^{7\eta}w_d].
$$
En ese grupo se restringe $u\in I_a$, $v\in J_a$. Se incluyen todos los cortes óptimos por §3. En el caso $d>n$ se usa un único grupo, con $I_a=J_a$ la ventana determinista de §3. Si falla la cota de longitud de los grupos, suceso $\mathcal F$-medible, se puede omitir la comparación y pagar ambos términos por los momentos polinómicos y Cauchy–Schwarz.

En los grupos restantes tomamos los perfiles exteriores **crudos** $f\star C^P_{0,n}$ sobre $I_a$ y $C^S_{n+d,r}\star g_0$ sobre $J_a$, extendido el segundo por $-\infty$ a $I_a$. Se omiten los grupos donde alguno es idénticamente $-\infty$. Se admiten dominios puntuales y perfiles con puntos no viables. En la franja central usamos la versión con piso cero en crudo. En efecto, los intervalos $I_a$ son de longitud $\le\ell^{130\eta}w_d$ y las duraciones en cada cuadrado son comparables a la nominal. Así la franja central es viable simultáneamente en todos esos cuadrados salvo excepción arbitraria. Por [78, §2] se puede dar a cada grupo una copia independiente de esa franja conservando en el acierto el núcleo entero sobre el cuadrado. Las ampliaciones de los $I_a$ por $\ell^{2\eta}w_d$ son disjuntas gracias a la separación de $\lceil\ell^{12\eta}\rceil w_d$ entre los $J_a$. Se fijan los grupos antes de realizar esas copias, condicionalmente a $\mathcal F$. Se pueden usar los mismos relojes de la copia para sus dos elecciones $L,V$.

Para cada alternativa se toma el máximo entre los resultados de los grupos y el piso $-\ell^{3\nu+5}$, conservando además $b$ cuando corresponda. Se obtiene la diferencia original salvo excepción arbitraria. El costo de esta sustitución en el lado izquierdo de (1) se acota por la esperanza del error absoluto entre las diferencias. Es de orden arbitrariamente pequeño en potencias de $\ell^{-1}$ por los momentos polinómicos, también para el máximo de las copias, pues son a lo sumo polinómicamente muchas. Si se introduce $b$ se usa que la aplicación $x\mapsto\max(b,x)$ es de constante de Lipschitz uno. Esto evita usar momentos de $b$ o de las partes negativas de los perfiles.

Dados los datos exteriores se telescopan las copias independientes, cambiando una a la vez. Condicionando además en todas las demás, queda el máximo escalar de [29, (1)] con dos perfiles semicontinuos superiores de máximos reales y un umbral real. En las unidades $s_d,w_d$, por [77, (2)] en cada ley de Poisson respecto de la misma referencia, el costo en unidades físicas es
$$
                      \le C s_d\ell^{-\gamma_J+130p_0\eta}.
$$
Se usó la traslación por el centro del intervalo y se permite agrandar el cuadrado hasta longitud $w_d$ si fuera más corto, extendiendo los perfiles por $-\infty$. El umbral incluye el piso y, si hace falta, $b$. En el caso de umbral no integrable la telescopía se hace con las diferencias, integrables como se explicó arriba. Al multiplicar por el número medio de grupos, acotado por $1+C\ell^{600\nu\eta}$, queda (1) por la elección de $\eta$. En esta prueba ninguna comparación de leyes se hizo condicionando en la localización de un óptimo que dependiera de la franja sustituida.

---

<a id="capitulo-109"></a>

## [109] Segundo momento con dos perfiles y los mismos relojes

Descomponemos una covarianza en diferencias a varias escalas. En el nivel más fino se usa un signo de la comparación en los mismos relojes. En los demás niveles se utiliza el error condicional de la media de [108]. La diferencia de las dos alturas centradas se estima antes de calcular su varianza y sin suponer independencia de los óptimos.

### 1. Resultado

Tomemos $R\ge1,\nu\ge2$ fijos, $\ell\to\infty$ y $m\le\ell^\nu$. Sean $s_m=\sqrt\ell\,m^{1/3}$, $w_m=2\ell m^{2/3}$. En las mismas $m$ filas de Poisson consideramos los dos máximos
$$
        X=f\star\widetilde C^L_{0,m}\star g_0,\qquad
        Y=f\star\widetilde C^V_{0,m}\star g_0
$$
en la notación de [108, §1]. Las visitas llevan piso cero en la altura antes de centrar. Se resta la propia tangente en $\ell$ de cada una de las dos leyes. Los dos perfiles de prueba son semicontinuos superiores, de máximos reales, en $[-R w_m,R w_m]$. Los mismos perfiles deterministas se usan en los dos máximos, o bien se condiciona en datos independientes de los relojes que los fijan. Tomamos $m\ge m_R$ de modo que $4R m^{-1/3}\le1/2$, salvo para el par de puntas $(0,0)$ donde basta $m\ge1$.

Para todo $0<\gamma<1/2$ hay una constante uniforme en tales elecciones, con
$$
          \frac{\mathbb E(X-Y)^2}{s_m^2}
              \le C\ell^{-\gamma}\left(1+\frac{m^{1/3}}{\sqrt\ell}\right).
                                                                    \tag{1}
$$
En particular si $m\le\ell^\alpha$ con $\alpha<3$ fijo se tiene convergencia a cero con una potencia de $\ell^{-1}$ para la diferencia en $L^2$ en unidades $s_m$. En el par $(0,0)$, escribiendo $H_G$ para la altura de OSBD con piso cero en esas columnas en $[0,m\ell]$ y $v(\ell)=\ell+2\sqrt\ell-g(\ell)$, se obtiene también
$$
    \mathbb E\sup_{S\le G\le F}
          |L_m(0,m\ell)-H_G-m v(\ell)|^2
            \le C s_m^2\ell^{-\gamma}\left(1+\frac{m^{1/3}}{\sqrt\ell}\right).
                                                                    \tag{2}
$$
En (1) las unidades de los perfiles son físicas. La uniformidad de la cota en esos perfiles es exterior a la esperanza. En (2) el perfil de reinicio puede ser elegido por los relojes. Las fórmulas dan una comparación para $m$ filas en una caja determinista. Más adelante se trata la uniformidad en las puntas.

### 2. Normalizaciones y estimación de un solo signo

Podemos restar a los perfiles sus máximos, obteniendo la convención de [108]. Sea $0<\delta$ tan chico que $\gamma+10\delta<1/2$. Usaremos [108] con exponente $\gamma_1=\gamma+6\delta$ en (1) de allí y $\alpha=\delta$ en (2). Fuera de un evento de probabilidad $O_A(\ell^{-A})$ para todo $A>0$, [74, (1)–(2)] implica
$$
                         |X|+|Y|\le C_R\ell^\delta s_m,           \tag{3}
$$
pues las duraciones son comparables y la pérdida por curvatura es $O_R(s_m)$. Se evalúa en los máximos de los perfiles para la cota inferior. En el punto $(0,0)$ se aplica el mismo argumento sin imponer la restricción sobre $m_R$. En los fallos se usan momentos polinómicos como en [108, §1].

Por [75, (4)–(5)] respecto de una misma referencia para el libre y para las visitas, con $J$ de modo que $\gamma_J>\gamma_1$, tenemos
$$
   \sup_b \left|\mathbb E(X-b)_+-\mathbb E(Y-b)_+\right|
                  +|\mathbb E X-\mathbb E Y|
                                \le C s_m\ell^{-\gamma_1}.         \tag{4}
$$
En la base de [75, (5)] se usa que la prueba es de constante de Lipschitz uno en el núcleo y se pagan los fallos por momentos polinómicos, incluyendo los de la referencia por el máximo de las oscilaciones en las filas. El término de medias se deduce enviando el umbral a $-\infty$ en la diferencia. La misma cota sirve para $(-X-b)_+$ frente a $(-Y-b)_+$ por la identidad entre partes positiva y negativa. Integrando las dos cotas en $b$ desde cero hasta $C_R\ell^\delta s_m$ y usando (3) para las colas, resulta
$$
          |\mathbb E X^2-\mathbb E Y^2|
                             \le C s_m^2\ell^{\delta-\gamma_1}.   \tag{5}
$$

Con $a_0,\beta$ como en [104], por [92, (2)] y [64, (2)] con [72, (1)],
$$
     0\le v(\ell)\le C/\ell,\qquad
     |\beta-b_\ell|\le C_\delta\ell^{-3/2+\delta}.               \tag{6}
$$
En efecto se toma distancia $\sqrt\ell$, $H=2$ y exponente $1/2-\delta$ en el resto de la tangente de $v$, como en [106, §2] cambiando el exponente. No se necesita el primer coeficiente de [103].

Sea $h=\lfloor\ell^{3/2}\rfloor$. Si $m<2h$, comparando en las mismas puntas la altura cruda del libre con la de visitas con piso cero, tenemos
$$
             Y-X\le m v(\ell)+2R w_m|\beta-b_\ell|
                                  \le C_R s_m\ell^{-1/2+\delta}.
$$
Para el segundo paso usamos $m/(\ell s_m)=m^{2/3}\ell^{-3/2}$ y $w_m/s_m=2\sqrt\ell\,m^{1/3}$. De (4) y la identidad $|X-Y|=X-Y+2(Y-X)_+$ se obtiene $\mathbb E|X-Y|\le C s_m\ell^{-\gamma_1}$. Multiplicando en el acierto por (3) y usando los momentos en el fallo queda (1) para este rango.

### 3. Productos intermedios y árbol de intervalos

Supongamos $m\ge2h$. Sea $H_i$ el producto contra $f,g_0$ de las primeras $i$ filas en la ley libre y las $m-i$ restantes en visitas, con los centros correspondientes en $\ell$, usando las dos piezas sin piso y tomando sólo al final el máximo con $-\ell^{3\nu+5}$. Los productos se componen exactamente al dividir cualquier pieza en dos del mismo tipo antes de aplicar el piso. Las alturas $H_m,H_0$ coinciden respectivamente con $X,Y$ fuera de una excepción arbitraria. En particular $H_0$ usa un piso diferente, pero hay viabilidad simultánea y se cumple (3). Esas excepciones tienen costo de potencia arbitraria en todas las esperanzas de productos de orden fijo de estas variables.

Partimos de $I_*=(0,m]$ en los índices de fila. En cada intervalo entero de longitud $d\ge2h$ separamos la primera mitad de longitud $\lfloor d/2\rfloor$ y el resto. Los intervalos terminales tienen longitud en $[h,2h)$. Para un nodo $I=(i,i+d]$ sea
$$
                 D_I=H_{i+d}-H_i,\qquad
                 \mathcal F_I=\sigma(\text{relojes fuera de }I).
$$
La suma de las dos diferencias hijas es la diferencia del padre. Para todo nodo, (1) de [108] da
$$
          \mathbb E|\mathbb E[D_I\mid\mathcal F_I]|
                              \le C s_d\ell^{-\gamma_1}.          \tag{7}
$$
En efecto se usa $n=i$, $r=m-i-d$ y el producto con tres piezas, manteniendo exactamente la dependencia de los centros en los cortes.

Para todo nodo terminal se tiene además
$$
                         \mathbb E|D_I|\le C s_d\ell^{-\gamma_1}. \tag{8}
$$
Para verlo usemos un óptimo de $H_i$, con visitas en la pieza que se cambia. Por [108, (2)], antes y después de esa pieza los desplazamientos $u,u'$ verifican $|u-u'|\le\ell^\delta w_d$ fuera de una excepción arbitraria y se puede tomar el óptimo sin piso. Con esos mismos cortes y las mismas filas, el peso crudo al pasar al libre sólo puede aumentar. Por (6),
$$
    -D_I\le d v(\ell)+\ell^\delta w_d |\beta-b_\ell|
                                   \le C s_d\ell^{-1/2+2\delta}.
$$
Usando los momentos en los fallos y (7) para la media se obtiene (8). Durante esta comparación el perfil de reinicio de OSBD no interviene.

### 4. Descomposición de la covarianza

Añadamos para cada nodo $I$ una copia independiente de sus relojes, independiente de todo el ambiente y de las otras copias. Sea $X_I$ el mismo $X$ calculado tras reemplazar en el libre sólo esas filas por las de su copia. Tiene ley de $X$. Por la última afirmación de [108, §1] con leyes libres en las tres bandas,
$$
                     |X-X_I|\le C\ell^\delta s_d                 \tag{9}
$$
fuera de excepción arbitraria. Se intercambia el piso final por la viabilidad y (3). La unión de todas las excepciones conserva el mismo alcance. También se puede imponer (3) en cada copia.

Denotemos por $\widehat I$ el padre de $I\ne I_*$. Se tiene la identidad
$$
 \begin{split}
      X(H_m-H_0)
        &=X_{I_*}D_{I_*}
          +\sum_{I\ne I_*}(X_I-X_{\widehat I})D_I\\
        &\quad+\sum_{I\ {\rm terminal}}(X-X_I)D_I .
 \end{split}                                                      \tag{10}
$$
En efecto se puede distribuir cada diferencia de un intervalo sobre las diferencias terminales que contiene y sumar los coeficientes a lo largo de cada rama.

En el primer término $X_{I_*}$ es independiente de $D_{I_*}$. Por (3) y (7) el módulo de su esperanza es a lo sumo $C s_m^2\ell^{\delta-\gamma_1}$. En los términos intermedios ambos coeficientes $X_I,X_{\widehat I}$ se conocen al fijar $\mathcal F_I$ y todas las copias. La media condicional de $D_I$ respecto de estos datos adicionales sigue siendo $\mathbb E[D_I\mid\mathcal F_I]$. Por (9), $|X_I-X_{\widehat I}|\le C'\ell^\delta s_d$ salvo excepción arbitraria, ya que el padre tiene a lo sumo $3d$ filas. Por tanto
$$
         |\mathbb E[(X_I-X_{\widehat I})D_I]|
                              \le C s_d^2\ell^{\delta-\gamma_1}.
$$
Primero se sustituye $D_I$ por su media condicional dentro de la esperanza. Sólo después se aplica (9), pagando el fallo por Cauchy–Schwarz y los momentos polinómicos, válidos también para las medias condicionadas por Jensen. Esto impide que un indicador de acierto dependiente de las filas de $I$ altere (7). En el último sumando de (10) ya no se condiciona. Por (8)–(9) se obtiene la misma cota por término.

El costo de sumar los $s_d^2$ sobre el árbol es
$$
       \sum_I s_{|I|}^2
        =\ell\sum_{j=1}^m\sum_{I\ni j}|I|^{-1/3}
        \le C\ell m h^{-1/3}=C s_m^2(m/h)^{1/3}.
$$
Para cada fila se usa una serie geométrica recorriendo su rama desde abajo. Con (10), el costo despreciable de los pisos y (5) obtenemos (1) de
$$
             \mathbb E(X-Y)^2
                   =2\mathbb E[X(X-Y)]+\mathbb E(Y^2-X^2).
$$
Finalmente, para el par $(0,0)$, $X-Y$ es el defecto de visitas menos $m v(\ell)$. Por [61, (1)] la diferencia con el defecto de OSBD con piso cero vale $O_A(\log(2+\ell))$ simultáneamente en los perfiles salvo excepción arbitraria. Las cuentas permiten pagar el fallo. Como $\log^2(2+\ell)=o(s_m^2\ell^{-\gamma})$, se obtiene (2).

### 5. Alcance de la suma

La cota para una única sustitución no se suma con un factor $s_m$. En (10) se la multiplica por $s_d$ a la escala de la propia sustitución. Así el costo normalizado crece como $(m/h)^{1/3}$ en vez de $(m/h)^{2/3}$. El equilibrio en $h\asymp\ell^{3/2}$ viene de igualar $h/(\ell s_h)$ con $\ell^{-1/2}$. Si se cambia sólo $h$, con las mismas entradas, la suma incluye los dos términos
$$
              (m/h)^{1/3}\big(\ell^{-1/2}+h^{2/3}\ell^{-3/2}\big)
$$
hasta pérdidas arbitrariamente pequeñas en los exponentes. El mínimo es de orden $m^{1/3}/\ell$. Este cálculo no demuestra una barrera para la diferencia real en los mismos relojes.

---

<a id="capitulo-110"></a>

## [110] Dos campos centrados en los mismos relojes

Damos la consecuencia uniforme de [109]. La identificación se hace mediante estimaciones puntuales en una malla y los módulos de dos paisajes auxiliares. En este argumento no se necesitan ni la rigidez de [105] ni el primer coeficiente de [103].

### 1. Un único paisaje para el libre y OSBD

Fijemos $2\le \nu<3$, $K,\ell\to\infty$, $K\le\ell^\nu$, con $K$ real. Sean $\mathcal H_{\ell,K}$ y $\mathcal P_{\ell,K}$ los campos de visitas y libre de Poisson en las filas $(i,j]$ de [58, (1)] y [106, §1]. Sean $B^G_r$ el campo de OSBD de [87, §1] y $\mathcal P^{\,o}_r$ el libre de [106, §1] en las columnas $i,\ldots,j$. Se toman las versiones crudas y los centros respectivos, todas las perturbaciones y convenciones de [87], y las escalas con la precisión de [87, §1]. Los cuatro campos usan los mismos relojes. Para algún $\epsilon>0$ según $\nu$, con $R=K^\epsilon$ y $\mathcal D_R$ de [87, §1], hay un acoplamiento con un único paisaje $\mathcal L$ de modo que, con probabilidad al menos $1-C R^{-100}$,
$$
 \begin{split}
  \sup_{\mathcal D_R}\max\big\{&
       |\mathcal H_{\ell,K}-\mathcal L|,
       |\mathcal P_{\ell,K}-\mathcal L|,\\
      &\sup_{G,r}|B^G_r-\mathcal L|,
       \sup_{r}|\mathcal P^{\,o}_r-\mathcal L|\big\}
                                             \le R^{-4}.
 \end{split} \tag{1}
$$
Se puede escoger un mismo paisaje para una sucesión, con las mismas probabilidades marginales.

En particular la diferencia entre el libre y OSBD con sus propios centros tiende a cero uniformemente en compactos en probabilidad en los relojes originales. Se admiten también escalas sólo equivalentes para esta conclusión sin tasa, pues se puede evaluar (1) con las escalas exactas en las coordenadas espaciales multiplicadas por $\tau/w_K$, y luego multiplicar por $s_K/\sigma$. El centro afín se transforma exactamente y para el paisaje se usa la continuidad en el compacto ampliado. Es un resultado conjunto adicional a los límites marginales. Aquí se cubre $K=T^{a+o(1)}$ con $0<a<3/4$, mientras que [87] para el campo físico por sí solo cubre cada $0<a<1$ fijo.

### 2. Comparación en una malla

Elegimos $\nu/6<\gamma<1/2$ y $\alpha=\gamma-\nu/6>0$. Sea $\epsilon_0$ la potencia de [87] para $\nu$. Tomemos
$$
              0<\epsilon<\min\{\epsilon_0/4,\alpha/(500\nu),10^{-5}\}.
$$
En $[-3R,3R]^4$ con $t-s\ge1/(3R)$ se tienen, en la notación de [58, (1)],
$$
 \begin{split}
    d&=j-i\in[K/(4R),7RK],\\
    \lambda&=(v-u)/d=\ell+w_K(y-x)/d,\qquad
    |\lambda/\ell-1|\le C R^2 K^{-1/3}=o(1).
 \end{split}
$$
Primero consideremos un punto determinista y usemos el piso cero en las visitas. Por traslación temporal, [109, (1)] con un único par de puntas en la pendiente $\lambda$ y con grado de altura $\nu+1$ da
$$
 \begin{split}
 &s_K^{-2}\,\mathbb E\left|L_{(i,j]}(u,v)-K^0_{(i,j]}(u,v)
                           -d v_0(\lambda)\right|^2\\
 &\qquad\le C R^{2/3}\ell^{-\gamma}
          \left(1+(KR)^{1/3}\ell^{-1/2}\right)
                           \le C R\ell^{-\alpha},
 \end{split} \tag{2}
$$
donde $v_0=a_0-g$, para distinguirlo de la punta física $v$. En efecto $\nu/3-1/2\le\nu/6$ y $s_d(\lambda)/s_K\le C R^{1/3}$. La diferencia entre los centros de los dos campos es $d(v_0(\ell)+(\beta-b_\ell)(\lambda-\ell))$. Por [64, (2)] con $H=4$ y [72, (1)], su distancia a $d v_0(\lambda)$, dividida por $s_K$, es a lo sumo
$$
 \begin{split}
  C\ell^{-\gamma}\frac{d\sqrt\ell}{s_K}
          \big((\lambda/\ell-1)^2+\ell^{-8}\big)
    &\le C\ell^{-\gamma}\left(R^2 K/d+R K^{2/3}\ell^{-8}\right)\\
    &\le C'\ell^{-\gamma}R^3.
 \end{split}
$$
En particular el cuadrado de este error es $\le C R\ell^{-\alpha}$. El dominio contiene sólo cajas viables simultáneamente salvo una excepción de potencia arbitraria en $\ell$ por [74, (2)]. Se retira así el piso después de aplicar (2).

En el dominio indicado tomemos la malla regular de paso $R^{-20}$ en las cuatro coordenadas. Todo punto de $\mathcal D_{2R}$ está a distancia máxima $\le R^{-20}$ de un punto de esa malla para $K$ grande. Son a lo sumo $C R^{84}$ puntos. Por (2), la cuenta de centros y Markov, el máximo de la diferencia en módulo en la malla es $\le R^{-6}$ con fallo de probabilidad a lo sumo
$$
           C R^{97}\ell^{-\alpha}+O_A(\ell^{-A})=O(R^{-100}).
$$
Se usó $R^{500}\le\ell^\alpha$. Las cajas de esta comparación se fijan antes de observar los relojes.

### 3. Acoplamiento y variación de las puntas

Adjuntamos a los relojes los dos paisajes de [106, §2] para el libre y las visitas. La construcción de ese apartado para cada ley por separado vale para cualquier grado de altura fijo por [87]. Sólo el paso por el orden en [106, (4)] requiere la restricción sobre $\rho$. En la construcción de las visitas se incluyen las variantes de OSBD de [87, (1)]. Denotemos el paisaje correspondiente por $\mathcal L$ y el que aproxima al libre por $\mathcal L'$. La cota marginal en $\mathcal D_{K^{\epsilon_0}}$ es $K^{-4\epsilon_0}=o(R^{-6})$ con fallo $O(K^{-100\epsilon_0})$. En la malla del §2 la diferencia de los paisajes es entonces $\le 2R^{-6}$, salvo los fallos permitidos. Por [87, (8)] en ambos paisajes, con $\Delta=R^{-20}$ y $R$ como aquí, el costo adicional al volver de la malla a $\mathcal D_{2R}$ es $o(R^{-5})$, con fallo de potencia arbitraria en $R$. Así en ese dominio $\mathcal P_{\ell,K}$ se aproxima también a $\mathcal L$ con error $o(R^{-5})$.

Para las columnas $i,\ldots,j$ en $\mathcal D_R$ se usan los dos intervalos deterministas para cada caja del encierro de [106, §3]. Las puntas en las coordenadas nuevas pertenecen a $\mathcal D_{2R}$ y sus distancias a las originales son
$$
 O\left(K^{-1}+K^{-2/3}+R\ell^{-1/2}
                         +\log(2+\ell)/w_K\right)=o(R^{-20}).
$$
El cambio de centro dividido por $\sigma$ cuesta $O(K^{-1/3}+\log(2+\ell)/s_K)$. Aplicando de nuevo [87, (8)] y usando $\sup_{\mathcal D_{2R}}|\mathcal L|\le C R^3$ por [87, (5)] fuera de los fallos permitidos, el cambio de divisor agrega $O(R^3\ell^{-1/2})$ y un factor acotado en los errores.
Todo es $o(R^{-4})$. Quedan incluidas todas las convenciones de tiempo. En cuanto a las visitas y OSBD, ya se tiene la estimación de [87]. Esto prueba (1). La posibilidad de tomar un único paisaje en una sucesión se obtiene como en [87, §5].

En las alturas originales, sean $L_r^{\,o}$ y $H^G_{r'}$ los dos valores crudos de §1, con cualquiera de las variantes permitidas. Restando los campos de (1) y volviendo a las unidades físicas obtenemos en particular
$$
    L_r^{\,o}-H^G_{r'}
          = K v_0(\ell)(t-s)+(\beta-b_\ell)\tau(y-x)
                                  +o_{\mathbb P}(\sigma)          \tag{3}
$$
uniformemente en cada compacto y simultáneamente en los perfiles. En (3) se permite suprimir el término de pendiente para este rango $\nu<3$, pues [109, (6)] con $\delta$ suficientemente chico da $|\beta-b_\ell|\tau/\sigma=O(K^{1/3}\ell^{-1+\delta})=o(1)$. Esta es una estimación sobre una diferencia en los relojes originales, aunque el paso del enrejado al continuo haya empleado dos acoplamientos auxiliares. Para la interpretación medible de los supremos basta el encierro por semilla, plano y los dos intervalos extremos de [106, §3].

---

<a id="capitulo-111"></a>

## [111] Ventanas múltiples con un presupuesto global de pérdida

Queremos contar saltos y pasos rápidos de una trayectoria casi óptima entre posiciones elegidas con los relojes. En una ventana pequeña haremos aumentar el valor del libre en casi $\sqrt\ell$ unidades al retirar la condición de paso rápido. En una lista de ventanas ese aumento permite pagar un único presupuesto de déficit, en lugar de la tolerancia completa en cada una.

### 1. Un paso rápido

Sea $\ell\to\infty$, $D=\sqrt\ell$, $\Lambda=\log(2+\ell)$, $c_0\ge1$ fijo, $n\le M=\lceil\Lambda^{c_0}\rceil$. En $[0,3\ell]$ consideremos $n$ filas de Poisson independientes de tasa uno. El libre $X$ es el de [89]. Usamos como trayectorias las listas de tiempos
$$
            0=u_0\le u_1\le\cdots\le u_n=3\ell.
$$
El peso suma las cuentas de la fila $j$ entre $u_{j-1}$ y $u_j$, incluyendo las puntas. Con probabilidad uno los tiempos de marcas de la caja son distintos, de modo que estas cuentas forman una cadena. Se permiten intervalos nulos y en ese caso se puede recoger una marca en el punto. Toda cadena está contenida en la de alguna lista, y el máximo de pesos es $X$.

Fijamos $c_1\ge1$ y llamamos regular a la caja si para cada fila y todo intervalo $I$ de duración $a$, con cualquier convención,
$$
                        |N(I)-a|\le\Lambda^{c_1}(1+\sqrt a).
                                                                    \tag{1}
$$
Se toman $c_1$ y $\ell$ suficientemente grandes cuando interese la probabilidad de regularidad. Para $w\ge1$ sea $A_w$ el evento de regularidad y existencia de una lista de peso $\ge X-w$ con una fila $j$ estrictamente interior que verifica
$$
          u_{j-1}\in[\ell,2\ell],\qquad 0\le u_j-u_{j-1}\le w^2 .
$$
Todas estas condiciones son medibles, por la lista de marcas y la compacidad de los sistemas de desigualdades de los cortes para las subcadenas posibles.

Tomemos
$$
       e=c_0+c_1+5,\qquad J=\lfloor D\Lambda^{-2e}\rfloor,\qquad
       1\le w\le D\Lambda^{-10e}.
$$
Para todo $b\in\mathbb R$, incluso con desigualdad estricta en ambos lados o con $b=-\infty$, afirmamos
$$
       \Pr(A_w,\ X\ge b)
           \le \delta_w\Pr(X\ge b+J),\qquad
             \delta_w=\Lambda^{14e}\frac{w^2}{\ell}.              \tag{2}
$$
El factor $w^2$ resulta de cuatro diferencias pequeñas entre longitudes y de elegir el tiempo en una malla de paso $w^2$.

### 2. Aumento de la primera longitud en dos tableaux

Si $n\le2$ el evento es vacío. En otro caso tomemos la malla de puntos $s=\ell+k w^2$ con $k\ge0$ entero y $s\le2\ell$. Para una lista testigo usemos el último $s\le u_{j-1}$. Se tiene $u_j-s\le2w^2$. En $[s,u_j]$ podemos retirar la porción de la cadena y recorrer sólo la fila $j+1$, a costo $\le \Lambda^e w-w$ por (1). En efecto las duraciones de los segmentos retirados suman $u_j-s$ y el costo es a lo sumo $(n+1)\Lambda^{c_1}(1+\sqrt2 w)$, permitiendo ambas inclusiones de las puntas. No hay marca en $s$ casi seguramente. Al pegar lo nuevo no contamos dos veces una marca de $j+1$ en $u_j$.

Sean $X_a$ el libre en las primeras $a$ filas hasta $s$ e $Y_a$ el de las filas $a,\ldots,n$ después de $s$. Escribimos $S_a=X_a+Y_a$. Vale $X=\max_a S_a$ por composición a tiempo fijo con omisiones permitidas. Si $i=j-1$ y $B=\lceil\Lambda^e w\rceil$, se tiene
$$
              X_i+Y_{i+2}\ge X-B,\qquad B\le J.                 \tag{3}
$$
Bajo (1), por suma de desviaciones en las filas de cada óptimo,
$$
       X_n\le s+\Lambda^e D,\qquad
       Y_1\le 3\ell-s+\Lambda^e D .
$$
Conservamos sólo estas condiciones sobre los dos tableaux del corte en $s$, junto con (3) y $X\ge b$. Aquí se ha retirado cualquier información restante sobre la lista y la regularidad. Las leyes de los dos tableaux son las de [69, (4)] a sus duraciones, el de la derecha con la inversión de tiempo y letras. Son independientes.

Procedemos como en [91, §3] con $h=2$ y un tamaño $J$ común. En el tableau izquierdo aumentamos la primera longitud mediante dos incrementos enteros arbitrarios en $[0,J]$ en los niveles $i+1,i+2$. En el derecho, avanzando hacia etiquetas menores, usamos un incremento en $[0,J]$ al llegar a $i+1$ y otro en $[5J,6J]$ al llegar a $i$. Los aumentos se acumulan, empezando en cero y conservando el total después del último incremento de cada lado. Se mantienen los entrelazamientos. Las nuevas sumas $S'_a$ aumentaron en la misma cantidad $f\ge5J$ para $a\le i$ y en $\le f-3J$ para $a>i$. Por (3),
$$
    X'=\max S'_a\ge X+J,\qquad
                    i=\max\{a:S'_a\ge X'-B\}.
$$
La recuperación del índice se entiende para cada tiempo de malla fijo, sin necesidad de recuperar el tiempo. En efecto el máximo previo era a lo sumo $B$ mayor que $S_i$, y el nuevo valor en $i$ supera a todos los de la derecha en al menos $3J-B>B$. Conocido $i$, se leen $X_i,Y_{i+2}$ sin cambios y por (3) las cuatro longitudes originales en los niveles de incremento admiten a lo sumo $(1+B)^4$ opciones. Éstas fijan todos los cambios restantes.

Al aumentar la primera longitud final en $q\le 7J$ en un lado de duración $t_0$, la primera coordenada con escalera de la imagen es $z'\le t_0+2\Lambda^e D$. Por [69, (4)] el cociente de masa inicial por masa final es a lo sumo $(z'/t_0)^q$, ya que aumenta el Vandermonde. Es acotado por una constante numérica porque $t_0\ge\ell$ y $J\le D\Lambda^{-2e}$. Contando las $(1+J)^4$ elecciones por original y la multiplicidad en la imagen, la probabilidad en ese tiempo se acota por
$$
       C(1+B)^4(1+J)^{-4}\Pr(X\ge b+J).
$$
El mismo conteo sirve para $X>b$. Sumando en los $\le 2\ell/w^2$ puntos de malla da (2) por $C\Lambda^{12e}\le\Lambda^{14e}$. La restricción de regularidad es necesaria en esta prueba para acotar la razón de masas sin condicionar en el valor del umbral.

### 3. Una lista de ventanas con elección de filas

Consideremos ahora $m$ filas en un intervalo determinista que contenga $p\ge1$ ventanas deterministas de duración $3\ell$, con interiores disjuntos y colocadas en orden temporal. En cada una se ofrecen los intervalos enteros de filas $I=[a,b]\subset[1,m]$ de longitud $1\le b-a+1\le M$. Para cada ventana $j$ y cada oferta $I$ sea $X_{j,I}$ el libre en esas filas y esa ventana. El evento $A_{j,I}$ es el de §1 en esa caja.

Usamos tuplas $\mathbf I=(I_1,\ldots,I_p)$ de ofertas compatibles, lo que significa $\max I_j\le\min I_{j+1}$ para $j<p$. Sea $Z_{\mathbf I}$ la suma de los libres fuera de las ventanas con esas restricciones de etiquetas. Antes de la primera se usan las filas $1,\ldots,\min I_1$, entre dos ventanas las de $\max I_j$ a $\min I_{j+1}$ inclusive, después de la última las de $\max I_p$ a $m$. Las duraciones vacías aportan cero. Casi seguramente no hay marcas en las divisiones. Si $L$ es el libre de toda la caja, se tiene por concatenación
$$
                 Y_{\mathbf I}:=Z_{\mathbf I}
                            +\sum_{j=1}^p X_{j,I_j}\le L .
$$
Para todo presupuesto determinista $b_*\ge0$, con $q=\min(p,\lfloor b_*/J\rfloor)$ se cumple
$$
 \begin{split}
 &\Pr\{\exists\mathbf I\ {\rm compatible}:
      Y_{\mathbf I}\ge L-b_*,\quad A_{j,I_j}\text{ para todo }j\}\\
 &\hspace{18mm}\le (M^2\delta_w)^p
                           \sum_{l=0}^q\binom pl m^{2l}.
 \end{split} \tag{4}
$$
En particular para $b_*<J$ el último factor es uno. Todos los elementos de la tupla pueden elegirse con los relojes. Para una trayectoria de peso $\ge L-b_*$ cuyos intervalos de filas en esas ventanas son ofertas compatibles, el requisito sobre $Y_{\mathbf I}$ es automático cuando la restricción de la trayectoria a cada tramo exterior está en las filas permitidas.

**Prueba.** Clasificamos los intervalos de cada ventana por su longitud $k$ y el residuo de su primera fila módulo $k$. Hay a lo sumo $M^2$ clases y las ofertas de una clase tienen filas disjuntas. Fijada una clase por ventana, basta comparar las tuplas compatibles de esas clases entre sí. En efecto $Y_{\mathbf I}\ge L-b_*$ implica $Y_{\mathbf I}\ge Y_{\mathbf I'}-b_*$ para todas las otras tuplas de esa lista.

Para una tupla fija $\mathbf I$, condicionemos en todos los relojes exteriores a sus $p$ rectángulos. Cada $Z_{\mathbf I'}$ y todo $X_{j,I'_j}$ con $I'_j\ne I_j$ están fijados. El resto de cada desigualdad es función no decreciente de cada $X_{j,I_j}$ al pasar la diferencia de puntajes a la izquierda. En particular, fijando las otras coordenadas, el conjunto permitido para una coordenada es vacío, la recta o una semirrecta superior.

Aplicamos (2) en las $p$ coordenadas independientes, una a la vez. En cada paso se retira un evento $A_{j,I_j}$, se paga el factor $\delta_w$ y se evalúa la condición creciente en $X_{j,I_j}-J$ en lugar de $X_{j,I_j}$. Se conserva el sentido de monotonía. Tras integrar los datos exteriores, el costo para la tupla $\mathbf I$ es a lo sumo $\delta_w^p$ por la probabilidad, en el mismo modelo original, de las condiciones
$$
       Y_{\mathbf I}-Y_{\mathbf I'}\ge
              J\,d(\mathbf I,\mathbf I')-b_*
                              \qquad\text{para toda }\mathbf I',
$$
donde $d$ cuenta las posiciones distintas. Si dos tuplas satisfacen estas condiciones, al sumar las dos desigualdades cruzadas resulta $Jd\le b_*$. Fijando cualquiera de ellas, las demás están por tanto entre las $\le\sum_{l\le q}\binom pl m^{2l}$ que difieren en a lo sumo $q$ coordenadas, por haber a lo sumo $m^2$ ofertas en cada ventana. Esta cota es determinista para todas las tuplas sobrevivientes en una realización, incluso en los empates. Se suma sobre tuplas tomando la esperanza de ese número, y luego sobre elecciones de clases. Resulta (4).

---

<a id="capitulo-112"></a>

## [112] Dispersión de pasos rápidos en todas las cadenas casi óptimas

Aplicamos el aumento de umbrales de [111] a listas de ventanas elegidas con una trayectoria. Además de los óptimos libres se admiten todos los presupuestos de déficit, y se cuentan carreras de varias filas consecutivas. Las pérdidas son sólo polilogarítmicas.

### 1. Resultado simultáneo

Sean $P>0$, $0<c<C<\infty$, $r\ge1$ entero y $A>0$ fijos. Consideremos filas de Poisson independientes de tasa uno en una ventana determinista de filas y tiempos de diámetro a lo sumo $\ell^P$ en cada coordenada. Pongamos $D=\sqrt\ell$, $\Lambda=\log(2+\ell)$. Usaremos $K$ para constantes por potencias de $\Lambda$ según esos parámetros. Con probabilidad $1-O_A(\ell^{-A})$ vale simultáneamente la siguiente afirmación.

Tomemos cualquier caja de $m\ge1$ filas consecutivas, con tiempos $s<t$ de duración en $[c m\ell,C m\ell]$. Se admiten ambos lados en cada punta. Sea $L$ el libre de esa caja. Numeremos las filas de $1$ a $m$, y sean
$$
                   s=u_0\le u_1\le\cdots\le u_m=t
$$
cortes compatibles con una cadena de peso $\ge L-b$, $b\ge0$. Compatibilidad significa que cada marca elegida de la fila $i$ tiene tiempo en $[u_{i-1},u_i]$. Se admiten cortes de duración cero. Para todo intervalo de $h$ filas $I\subset[1,m]$ y $a\ge0$, sea
$$
 N_r(I,a)=\#\{i:[i,i+r-1]\subset I,\quad u_{i+r-1}-u_{i-1}\le a^2\}.
$$
Entonces, con $a_*=\max(1,a)$,
$$
    N_r(I,a)\le K\left[
          1+h\left(\frac{a_*^2}{\ell}\right)^r+
                   \left(\frac{h b^{2r}}{\ell^r}\right)^{1/(2r+1)}
                     \right].                                    \tag{1}
$$

El número de posiciones en $I$ donde una cadena omite $r$ filas consecutivas admite la cota (1) con $a=0$. En efecto se le pueden asignar cortes con duración cero en todas las filas omitidas, prolongando las filas visitadas en los huecos. Si no se eligió ninguna marca podemos asignar toda la duración a una sola fila, con costo de hasta $r$ posiciones adicionales en la cuenta. En particular para todo óptimo, incluso elegido con el ambiente, se obtiene
$$
           N_r(I,0)\le K(1+h/\ell^r)                             \tag{2}
$$
y lo mismo para las omisiones. No se está contando la unión de las filas omitidas por óptimos distintos.

### 2. Ventana local y cuenta de tuplas

Usamos la ventana de $3\ell$ de [111, §1]. El exponente $c_0$ de $M$ se podrá fijar suficientemente grande según la geometría de §3, antes de las elecciones siguientes. En (1) de [111] fijamos $c_1$ suficientemente grande. Ahora en $A_w$ se exige que $r$ filas interiores consecutivas tengan duración **total** a lo sumo $w^2$ y que el primer corte de entrada a ellas esté en el tercio central. El déficit local debe ser $\le w$ como antes. Afirmamos que [111, (2) y (4)] valen para este suceso si ponemos
$$
 \begin{split}
   e&=c_0+c_1+5,\qquad J=\lfloor D\Lambda^{-2e}\rfloor,\qquad
          1\le w\le D\Lambda^{-20e(r+1)},\\
          \delta_w&=\Lambda^{8e(r+1)}(w^2/\ell)^r .
 \end{split}                                                       \tag{3}
$$

En efecto, con $l=r+1$, si la primera fila rápida es $i+1$, el argumento de la malla de [111, §2] da
$$
         X_i+Y_{i+l}\ge X-B,\qquad B=\lceil\Lambda^e w\rceil\le J.
$$
Se usa únicamente la fila $i+l$ desde el tiempo de malla hasta el corte que termina la carrera. En [91, §3] se eligen los $2l$ incrementos en $[0,J]$, salvo el último a derecha en $[(l+3)J,(l+4)J]$. El aumento de la suma en $i$ es al menos $(l+3)J$ y supera en $3J$ o más todos los aumentos a la derecha. Como en [111], el índice se recupera y quedan a lo sumo $(1+B)^{2l}$ preimágenes, incluidas las elecciones. La razón de masas es acotada porque el aumento total en cada lado es $O_r(J)$ y se conservan las cotas terminales de [111, §2] al retirar la información de la lista. La ganancia de peso en el máximo es al menos $J$. Sumando en la malla, el factor de comparación es a lo sumo
$$
          C_r(\ell/w^2)\big((1+B)/(1+J)\big)^{2l}
              \le C'_r\Lambda^{6el}(w^2/\ell)^{l-1}
              \le \delta_w .
$$
La prueba de tuplas de [111, §3] no cambia.

Para cualquier caja fija de $m$ filas y duración entre constantes fijas por $m\ell$, partimos el tiempo desde la punta inicial en intervalos de longitud $\ell$ y un posible sobrante final. Tomamos ventanas de tres intervalos completos consecutivos con cada uno de los tres residuos posibles del índice inicial módulo tres, separadamente. En cada familia disjunta hay a lo sumo $C' m$ ventanas. Para un presupuesto $b_*\ge1$ y $w$ como en (3), queremos que ninguna selección de $p$ de esas ventanas admita la tupla de [111, (4)].

Para una familia y $p\le C'm$, la probabilidad de que exista tal selección es a lo sumo
$$
 \binom{\lfloor C'm\rfloor}{p}
       (M^2\delta_w)^p \sum_{j=0}^{\min(p,\lfloor b_*/J\rfloor)}
                              \binom pj m^{2j}
    \le \left(\frac{C'' m M^2\delta_w}{p}\right)^p
                       \exp(C_P\Lambda b_*/J).                  \tag{4}
$$
Aquí $m\le\ell^P$ y usamos $1+\sum_{j=1}^q(pm^2)^j\le(1+pm^2)^q$. Si
$$
               p\ge \Lambda^2 (1+m M^2\delta_w+b_*/J),
$$
la cota es menor que cualquier potencia inversa de $\ell$ para $\ell$ grande. Sumamos sobre $p$, las tres familias y todos los $b_*,w$ que sean potencias de dos de exponentes no negativos dentro de los rangos necesarios. Para $b_*$ basta llegar a $4(1+mD)$ porque usaremos la cota trivial $m$ frente a presupuestos mayores. Así, salvo fallo de potencia arbitraria, toda selección de una de esas familias que tenga la propiedad de [111, (4)] cumple
$$
        p\le K\left(1+m(w^2/\ell)^r+b_*/D\right).               \tag{5}
$$
Este paso admite simultáneamente todas las cajas de una lista determinista de tamaño polinómico. Las ventanas pueden estar en posiciones distintas en cajas distintas. La independencia sólo se usó dentro de cada ensayo de [111, (4)].

### 3. Duraciones atípicas y costo de cubrirlas

Trabajamos en el acierto simultáneo de [90, (2)] y de la cota inferior de ese apartado. Usamos un compacto de pendientes ampliado por constantes fijas que contenga todas las pendientes nominales de las cajas y sus múltiplos por factores entre $1/4$ y $4$. Los argumentos de [90, §2] valen para este compacto. En las bandas cortas se aplica [44, (6a)–(6b)] con el parámetro de tamaño multiplicado por constantes fijas cubriendo el compacto. Para evitar cualquier cambio del umbral de alturas se puede usar como altura de división una constante pequeña por $\ell^{1/20}$. Para alturas mayores el argumento de partición de [90] es idéntico. Las ventanas físicas se pueden ampliar en un grado polinómico y las cotas valen para todo intervalo de tiempos con cualquier convención en las puntas. Pedimos también (1) de [111] en toda fila y subintervalo de las ventanas de tiempo que se usarán, con $c_1$ grande, por redondeo en una malla entera y concentración de Poisson. Todo ello tiene fallo $O_A(\ell^{-A})$.

En un tramo de $j$ filas de pendiente $\theta$ en el compacto, con cortes y peso restringido, sea $\Delta_j$ la diferencia entre el libre de esa caja con las puntas heredadas y dicho peso. En las fronteras internas entre filas se usan tiempos cerrados. En los extremos de la caja original se conserva la exclusión de una marca si corresponde, también en tramos que alcanzan ese extremo por una duración cero. Entonces para tramos disjuntos en filas la suma de sus déficits es a lo sumo $b$. Basta reemplazarlos simultáneamente por los óptimos, dejando las demás filas intactas. La ausencia de marcas simultáneas permite esta operación también en cortes iguales. La estimación de [90, (3)] da ahora en cualquier subtramo de $i\ge j/4$ filas con pendiente efectiva $\theta_i$
$$
    |\sqrt{\theta_i/\theta}-1|^2
        \le C\left(\Lambda^{C_A}(j^{-2/3}+\ell^{-1/30})
                               +\frac{\Delta_j}{j D}\right).      \tag{6}
$$
En efecto la diferencia en el todo entre el peso usado y la cota inferior del libre cuesta a lo sumo el déficit, y en las hasta tres partes se conservan las mismas tangentes superiores. Esto explica también que no se necesita comparabilidad previa en el subtramo.

Fijemos $m_0=\lceil\Lambda^{c_2}\rceil$ con $c_2$ suficientemente grande según (6), de modo que el primer término de la derecha sea $o(\Lambda^{-4})$ para $j\ge m_0$. Si $m\ge m_0$, bisequemos en filas, redondeando a los dos enteros vecinos, mientras $j\ge2m_0$. Si en alguno de los dos hijos se tiene $|\sqrt{\theta_i/\theta}-1|>\Lambda^{-2}$, declaramos malo al padre entero y no lo dividimos. Los demás tramos terminales son buenos, de tamaños entre $m_0$ y $2m_0$. En todos los tramos examinados como padres o terminales la pendiente es comparable con la nominal, pues hasta llegar a ellos se multiplican $O(\Lambda)$ razones con raíces a distancia $\le\Lambda^{-2}$ de uno. Así (6) se aplica en cada padre malo y el conjunto de ellos es disjunto en filas. En particular
$$
        \sum_{\text{terminales malos}} j
                    \le C\Lambda^4 b/D .                         \tag{7}
$$
La suma de sus duraciones es a lo sumo $C'\ell$ por el lado derecho. Todo terminal, bueno o malo, tiene duración al menos $c' m_0\ell>10\ell$ para $\ell$ grande.

Tomemos $c_0$ de §§1–2 tan grande que $M\ge10m_0+10r$ por encima de un umbral. Si $m<m_0$ basta la cota trivial. Los parámetros de (3) y el costo de (5) se fijan después de $c_0$. Ni (6) ni (7) requieren la estimación de tuplas.

### 4. Conteo en una caja de la lista

Probemos primero (1) en las $m$ filas completas para una lista determinista de cajas de tamaño polinómico y pendientes comparables. Podemos suponer $b\le mD$, pues en otro caso el último término domina $m$. Sea $b_*$ la menor potencia de dos mayor o igual a $\max(1,b)$. Elijamos otro diádico entero $w$ en (3) con $w\ge a_*$. Usamos la partición temporal de §2.

Asignemos cada carrera contada a la ventana cuyo tercio central contiene el tiempo de entrada a su primera fila, con desempate fijo en las divisiones. Fuera de la unión de estos tercios sólo se pierden comienzos en los primeros o últimos $3\ell$ de tiempo. Omitimos además todos los comienzos en ventanas que tocan un tramo terminal malo de §3. En total se omiten así
$$
                         \le K(1+b/D)
$$
carreras. En efecto los tiempos de entrada recién descartados caen en terminales malos o en alguno de los terminales buenos inmediatamente vecinos a ellos, o en los dos terminales extremos. Cada terminal bueno tiene a lo sumo $2m_0$ filas. Los malos se cuentan por (7), sus vecinos a lo sumo dos por malo. Aquí usamos que cada terminal dura más que $10\ell$ y que una carrera se cuenta una sola vez por fila inicial.

Para cada ventana de las restantes, los índices de fila alcanzados a lo largo de ella quedan en a lo sumo dos terminales buenos. Como etiqueta en una división temporal interna $z$ tomemos el mayor $i$ con $u_{i-1}\le z$. En la punta inicial de la caja se permite tomar uno y al final $m$. Esta convención monótona da una oferta de filas en la ventana, del primer índice al último, de longitud $\le M$. En efecto no hay marcas en las divisiones deterministas y la convención sólo reparte los posibles saltos instantáneos entre intervalos vecinos. Toda marca elegida en la ventana se encuentra entre esas etiquetas. Las carreras que le asignamos son interiores a la oferta, pues comienzan después del inicio de la ventana y terminan antes del final al ser $w^2=o(\ell)$.

En cada familia disjunta, la suma de los déficits locales de la cadena en sus ofertas es a lo sumo $b$. Se pueden insertar a la vez los libres de esas ofertas, pues se mantienen las etiquetas de frontera y las divisiones no tienen marcas. De ahí que a lo sumo $b/w$ ventanas tengan déficit local mayor que $w$. En las demás con una carrera se cumple $A_w$ en la oferta. Basta restringir los cortes a la ventana para obtener una lista que recoge al menos el peso usado y que conserva las duraciones de la carrera. Para las ventanas así seleccionadas, las restricciones de etiqueta entre ellas se cumplen por monotonía, de modo que vale el requisito $Y_{\mathbf I}\ge L-b_*$ de [111, §3]. Por (5) y la cota determinista de $M$ comienzos por ventana, sumando en las tres familias,
$$
       N_r([1,m],a)\le K\big(1+b_*/D+b_*/w+m(w^2/\ell)^r\big).   \tag{8}
$$
Todos los ensayos probabilísticos de §2 preceden a la elección de las ventanas.

Tomemos el primer diádico entero $w$ mayor o igual a
$$
               w_*=\max\{a_*,(b_*\ell^r/m)^{1/(2r+1)}\}.
$$
Si está fuera del rango de (3), $m(w_*^2/\ell)^r$ domina $m$ salvo un factor polilogarítmico, y usamos la cota trivial. En el otro caso $b_*/D\le b_*/w$ y el término $b_*/w$ es a lo sumo $(m b_*^{2r}/\ell^r)^{1/(2r+1)}$. Con $b<1$ el costo de usar $b_*=1$ se absorbe por $1+m/\ell^r$. Esto demuestra (1) para todas las cajas de la lista en sus filas completas y todos los presupuestos y umbrales reales.

### 5. Todos los extremos y todos los subintervalos

Tomemos cualquier cadena de §1 con sus cortes y un intervalo de $h$ filas. Si $h<m_0$ o $b\ge hD/\Lambda^6$, el lado derecho de (1) permite la cota trivial $h$ ajustando $K$. En otro caso su duración heredada está entre $c h\ell/2$ y $2C h\ell$. Para verlo bajamos desde el todo hasta el intervalo como en [90, §2], conservando uno de los dos subtramos extremos de altura $\lceil3j/4\rceil$ que lo contiene cuando $j>4h$, y luego el intervalo mismo. En cada paso (6) da un desvío en la raíz de la razón de las pendientes $\le C'\Lambda^{-2}$, pues $\Delta_j\le b$ y $j\ge h\ge m_0$. Hay $O(\Lambda)$ pasos y el producto conserva la comparabilidad con margen en todas las etapas. El argumento es simultáneo. La cadena restringida tiene déficit a lo sumo $b$ en la subcaja por reemplazo.

Fijemos una ventana ampliada en una unidad en cada punta temporal y una malla determinista de paso $\ell^{-B}$ con $B>A+3P+10$. Con fallo $O_A(\ell^{-A})$, cada intervalo entre puntos consecutivos de malla tiene a lo sumo una marca en el total de las filas. Por unión el costo es $O(\ell^{P+B}\ell^{2P-2B})$. Podemos extender la ventana con procesos independientes si es preciso. Redondeamos la duración heredada extendiendo a izquierda y derecha hasta los dos puntos de malla vecinos, conservando todos los cortes internos. Se incluyen ahora ambas puntas. El libre aumenta a lo sumo en dos al agregar las dos porciones, incluso si había marcas excluidas en los tiempos anteriores. La misma cadena es compatible con los cortes nuevos y tiene déficit a lo sumo $b+2$. Sólo las carreras que incluyen la primera o la última fila pueden dejar de cumplir su restricción de duración, a lo sumo dos posiciones.

Aplicamos §4 a la lista determinista de todas las parejas de malla y todos los intervalos de filas con razón entre $c\ell/3$ y $3C\ell$. Su cardinal es polinómico y no entra en la elección de $c_2$. La prueba de (5) da fallo de potencia arbitraria antes de la unión. Las condiciones de geometría de §3 ya valen en toda la ventana, sin unir en la lista de malla. El paso de $b+2$ a $b$ se paga como al final de §4. Queda demostrado (1).

En particular para $r=1$ los costos de permitir un déficit $b$ y de pedir duración $\le a^2$ entran por separado como $(h b^2/\ell)^{1/3}$ y $h a_*^2/\ell$. Esta distinción se pierde si se usa la tolerancia $b$ en cada ensayo de (3). Para los óptimos, (2) incluye los intervalos que llegan a cualquier borde de la caja.

---

<a id="capitulo-113"></a>

## [113] Colas uniformes de las partículas extremas de Charlier

Estudiamos las primeras líneas del libre de Poisson. Aquí se da una prueba no asintótica, desde la biyección de [69, §2], sin usar límites de distribuciones ni regularidad de la forma física. El argumento de adelgazamiento da cotas superiores e inferiores de la diagonal del núcleo. La identificación de la palabra poissonizada con el ensamble de Charlier es clásica, véase [Joh, Prop. 1.5].

### 1. Resultado

Fijemos $n$ filas de Poisson independientes de tasa uno y una duración determinista $t\ge n\ge1$. Sean $\lambda$ la forma RSK de su palabra, $X_i=\lambda_i+n-i$ sus partículas estrictas, $e=(\sqrt t+\sqrt n)^2$ y $s=\sqrt t\,n^{-1/6}$. Para $J$ fijo, $1\le J\le n$, y todo $y\ge1$,
$$
 \begin{split}
  \Pr\{X_1\ge e+y s\}&\le C\exp[-c\min(y^{3/2},y n^{1/3})],\\
  \Pr\{X_J\le e-y s\}&\le C_J\exp[-c_J y^{3/2}].
 \end{split}                                                       \tag{1}
$$
En particular $L_n=\lambda_1$ tiene cola exponencial en la escala $s$ a ambos lados de $t+2\sqrt{tn}$ de manera uniforme. Las primeras $J$ partículas a un tiempo admiten la siguiente estimación adicional. Para $1\le i<J$ sea $G_i=X_i-X_{i+1}$. Para $1\le d\le f\le c_J s$ se tiene
$$
 \begin{split}
   \Pr\{G_i\le d\}&\le C_J (d/s)^3,\\
   \Pr\{G_i\le d,G_{i+1}\le f\}&\le C_J(d/s)^3(f/s)^5
                                    \qquad (i+2\le J).
 \end{split}                                                       \tag{2}
$$
La primera desigualdad vale para todo $d\ge1$ por ajuste de constante. El argumento para la cola inferior en (1) sólo pretende dar el exponente indicado.

### 2. Ley finita y diagonal de una transición

En la notación de [69, §2], $x_i=\lambda_i+n-i$, $\Delta(x)=\prod_{i<j}(x_i-x_j)$. El número de patrones de inserción con esta fila superior es $\Delta(x)/\prod_{j=0}^{n-1}j!$. En efecto en la fila inmediatamente inferior las coordenadas $z_i$ recorren los enteros $x_{i+1}\le z_i<x_i$. El cociente para esa fila es el determinante de $\binom{z_i}{n-1-j}$, $1\le i,j\le n-1$, por los coeficientes líderes. Sumando sus filas por separado quedan diferencias consecutivas de $\binom{x_i}{n-j}$. Es el determinante de orden $n$ para $x$, restando a cada una de las primeras $n-1$ filas la siguiente original y desarrollando por la última columna. Así se prueba la afirmación por inducción desde $n=1$. Multiplicando por la masa del patrón de [69, (4)] obtenemos en $x_1>\cdots>x_n\ge0$ la ley
$$
     \frac{\Delta(x)^2\prod_i\pi_t(x_i)}
          {\prod_{j=0}^{n-1}t^j j!},\qquad
                          \pi_t(x)=e^{-t}t^x/x!.                  \tag{3}
$$
Sea
$$
 e^{-t u}(1+u)^x=\sum_{j\ge0}P_j(x)u^j,\qquad
       \phi_j(x)=\sqrt{j!\,\pi_t(x)/t^j}\,P_j(x),\qquad
       K_n(x,z)=\sum_{j<n}\phi_j(x)\phi_j(z).
$$
Estas funciones forman una base ortonormal en $\ell^2(\mathbb N_0)$. La ortogonalidad y la norma se obtienen multiplicando dos generatrices y promediando, lo que da $\exp(tuv)$. Si $b$ es ortogonal a todas las funciones, $\sum b(x)\sqrt{\pi_t(x)}z^x$ es entera por Cauchy–Schwarz y, después de sustituir $z=1+u$ y multiplicar por $e^{-tu}$, tiene serie de Taylor nula. Esto da completitud.

Por los grados y coeficientes líderes, (3) es el cuadrado del determinante de las primeras $n$ funciones. Si $A$ es finito, $N_A$ cuenta las partículas en él y $K_{n,A}$ es la matriz restringida, entonces
$$
 \mathbb E z^{N_A}=\det(I+(z-1)K_{n,A}),\qquad
 \Pr\{N_A<J\}\le e^J\exp[-(1-e^{-1})\operatorname{tr} K_{n,A}].  \tag{4}
$$
La identidad sigue por Cauchy–Binet al multiplicar la masa de cada sitio de $A$ por $z$ y usar la igualdad de los determinantes de $I+UV$ e $I+VU$. Se puede truncar la suma y pasar al límite por convergencia de las matrices de Gram. En la cota se toma $z=e^{-1}$ y se usa que los autovalores están en $[0,1]$ por ser una compresión de una proyección. Las probabilidades de ocupación simple y doble son $K_n(x,x)$ y $K_n(x,x)K_n(z,z)-K_n(x,z)^2$ para $z\ne x$, aplicando la identidad en uno y dos sitios.

Sea $\theta>0$, $p=e^{-\theta}$, $r=1-p$ y $Y=\operatorname{Bin}(x,p)+\operatorname{Pois}(tr)$ con sumandos independientes. La transición $x\mapsto Y$ conserva $\pi_t$ y es reversible por la representación en equilibrio con un Poisson común de media $tp$ y dos independientes de media $tr$. Actúa por contracción en el espacio de cuadrado integrable de $\pi_t$. Al promediar la generatriz se ve que $P_j$ tiene autovalor $p^j$. Por conjugación con $\sqrt{\pi_t}$ y completitud,
$$
 T(\theta,x):=e^{n\theta}\Pr_x\{Y=x\}
      =\sum_{j\ge0} e^{(n-j)\theta}\phi_j(x)^2\ge K_n(x,x).        \tag{5}
$$

### 3. Dos cotas para el retorno

Pongamos $q=\sqrt{x/t}\ge1$, $D(x)=t(q-1)^2$ y $u=n-D(x)$. Para $0<\theta\le1$,
$$
 T(\theta,x)\le\frac{C}{\sqrt{t\theta}}
       \exp\{n\theta-D(x)(r+r^2/2)\}.                             \tag{6}
$$
En efecto, ponderamos por $q^Y$. Bajo la nueva ley $Y=x-A+B$, donde $A$ es binomial con $x$ ensayos y probabilidad $r/(q-r(q-1))$, y $B$ es Poisson de media $\mu=trq$, independientes. La máxima masa de $B$ es $\le C/\sqrt{\mu}$ por Stirling. El logaritmo del factor fuera de la probabilidad inclinada es
$$
 n\theta+x\log(1-r(q-1)/q)+tr(q-1).
$$
Los dos primeros términos no constantes del logaritmo dan (6).

Si $t\le x\le e$ y $1/n\le\theta\le n^{-1/3}$, valen además
$$
 \frac{c}{\sqrt{t\theta}}e^{u\theta}\le T(\theta,x)
                  \le\frac{C}{\sqrt{t\theta}}e^{u\theta}.         \tag{7}
$$
En este caso $1\le q\le2$, $x((q-1)/q)^3\le D(x)\le n$, $\theta-r-r^2/2=O(\theta^3)$ y $n\theta^3\le1$. Por tanto el logaritmo difiere de $u\theta$ en $O(1)$ en ambas direcciones. Se tiene $\mu\asymp t\theta\gtrsim1$ y
$$
  \mathbb E A=\frac{\mu}{1-r(q-1)/q},\qquad
  \frac{|\mathbb E A-\mu|}{\sqrt\mu}
                      \le C\sqrt{n\theta^3},\qquad
  \operatorname{Var} A\le C\mu .
$$
Con probabilidad al menos $1/2$ se tiene $|A-\mu|\le C'\sqrt\mu$ para $C'$ absoluto. En todos los enteros no negativos de ese intervalo la masa de $B$ es $\ge c'/\sqrt\mu$ por Stirling, con ajuste en $\mu$ acotada. Esto prueba (7).

### 4. Diagonal por debajo y por encima del borde

Si $t\le x\le e$ y $u\ge2a n^{1/3}$ para una constante absoluta $a$ suficientemente grande, tomamos $\theta=a/u$. Entonces
$$
                      K_n(x,x)\ge c\sqrt{u/t}.                    \tag{8}
$$
Aquí (7) vale en $\theta/2,\theta,2\theta$, pues $u\le n$ y $a\ge2$. En (5) los sumandos con $j\ge n$ aportan a lo sumo $T(\theta/2,x)$, y los de $n-j>3u$ a lo sumo $e^{-3a}T(2\theta,x)$. Por (7) la suma de ambos está acotada por $C(e^{-a/2}+e^{-2a})T(\theta,x)$ y se elige $a$ para que el coeficiente sea menor que $1/2$. Los términos restantes pesan a lo sumo $e^{3a}$ veces su peso en $K_n$. Esto da (8), con $a$ ya fijado.

Para todo $x\ge e$,
$$
 K_n(x,x)\le\frac C{\sqrt{t\theta}}
           \exp\{C n\theta^3-c\theta (x-e)\sqrt{n/t}\},
                       \qquad 0<\theta\le1.                      \tag{9}
$$
En efecto $D(e)=n$, $D'(e)=\sqrt{n/t}/(1+\sqrt{n/t})$, $D$ es convexa y $r+r^2/2\ge c\theta$. Por (5) y (6) se obtiene (9). También para $|x-e|\le C_0s$ se tiene $K_n(x,x)\le C_{C_0}/s$. Para $x\ge t$ se usa la misma recta de apoyo en (6) con $\theta=n^{-1/3}$. Si $x<t$ en esa ventana, $2n^{2/3}\le C_0$, y en (5) basta acotar por la masa máxima del sumando Poisson original.

### 5. Las dos colas

Sumamos (9) sobre $x\ge e+ys$, con $\theta=c_0\min(1,\sqrt y\,n^{-1/3})$ y $c_0$ pequeño. La razón geométrica da un prefactor a lo sumo $C/(\sqrt n\,\theta^{3/2})\le C'$ y el exponente es $\le C n\theta^3-c y n^{1/3}\theta\le -c' y n^{1/3}\theta$. Esto prueba la primera cota de (1).

Para $C_1\le y\le n^{2/3}/2$, tomamos los sitios $A$ entre $e-3ys/4$ y $e-ys/2$. Se tiene $x\ge t$ y $u\asymp y n^{1/3}$, pues $D'$ en el intervalo hasta $e$ es comparable con $\sqrt{n/t}$. Tomamos $C_1$ de modo que valga (8). Hay $\gtrsim y s$ sitios y la suma de la diagonal es $\gtrsim y^{3/2}$. El suceso de la segunda cota de (1) implica $N_A<J$, y basta (4). Hasta $y=8 n^{2/3}$ se prolonga la cota por monotonía, ajustando constantes si $n^{2/3}/2<C_1$.

Finalmente para $y\ge8n^{2/3}$ se restringe la palabra a las primeras $J$ letras. Por entrelazamiento $X_J\ge X_J^{(J)}+n-J$, donde se usa la escalera de tamaño $J$ en la palabra restringida. Por tanto el suceso implica $X_J^{(J)}\le t-ys/2$. En (3) con $n$ reemplazado por $J$ el peso respecto de $J$ variables Poisson independientes tiene segundo momento acotado según $J$, uniformemente en $t\ge1$. En efecto todas las diferencias se dividen por $\sqrt t$ y $(\operatorname{Pois}(t)-t)/\sqrt t$ tiene momentos acotados de cualquier orden por su generatriz. Por Cauchy–Schwarz y Chernoff el costo es a lo sumo $C_J\exp(-c y^2 n^{-1/3})$ o cero si el umbral es negativo. En este rango $y^2 n^{-1/3}\ge y^{3/2}$. Esto completa (1).

### 6. Diferencias y marginales

Damos el argumento de positividad que se usa a continuación. Una masa no negativa $F$ en un producto de cadenas es MTP$_2$ si $F(x)F(y)\le F(x\wedge y)F(x\vee y)$ con mínimo y máximo por coordenadas. Se conserva por producto, fijación de coordenadas y por suma en una coordenada. Para la última operación basta agrupar índices $a<b$ y escribir
$$
 U=F(x,a)F(y,b),\quad V=F(x,b)F(y,a),\quad
 W=F(x\wedge y,a)F(x\vee y,b),\quad Z=F(x\wedge y,b)F(x\vee y,a).
$$
Se tiene $U,V\le W$, $UV\le WZ$ por las desigualdades de nivel fijo. Así $U+V\le W+Z$, usando $(W-U)(W-V)\ge0$ si $W>0$ y directamente para $W=0$. Los índices iguales se tratan por la desigualdad de nivel fijo. Se pasa de intervalos finitos a numerables por monotonía. En particular una función logcóncava en enteros con soporte intervalo aplicada a una diferencia da un factor MTP$_2$ por monotonía de cocientes. Esto incluye los indicadores de orden débil o estricto.

Sea $p_i(g)=\Pr(G_i=g)$. La sucesión $p_i(g)/g^2$, $g\ge1$, extendida por cero fuera del semieje, es logcóncava. En efecto en (3) trasladamos a $v_j=x_j+b$, con $b$ entero variable, y retiramos el cuadrado de la diferencia correspondiente, conservando el orden. El producto tiene factores MTP$_2$ en las $v_j$ y en $b$, incluidos $\pi_t(v_j-b)$. Se retienen $v_i,v_{i+1}$ y se suma en todas las demás coordenadas y en $b$. Para $v_i-v_{i+1}=g$ cada configuración original con esa brecha aparece una vez. La marginal es MTP$_2$ y depende de la diferencia, lo que da la logconcavidad. La masa es positiva en todos los enteros $g\ge1$.

Por (1) se elige $C_0$ tal que las primeras $J$ partículas estén en $[e-C_0s,e+C_0s]$ con probabilidad al menos $7/8$. La probabilidad de alguna pareja ocupada en ese intervalo a distancia $\le d$ entre sitios distintos es $\le C_{C_0}d/s$ por la fórmula de dos sitios y la cota de §4. Para $c_0$ pequeño, con probabilidad al menos $3/4$ todas las $J-1$ brechas pertenecen a $[c_0s,2C_0s]$. En particular en ese intervalo existe $m$ con $p_i(m)\ge c/s$. Si $1\le j\le c_0s/4$, escribamos $F(g)=p_i(g)/g^2$. Se tiene $s^3F(m)\ge c'$. En caso de $s^3F(j)\ge1$, la logconcavidad da $s^3F(k)\ge c''(s^3F(j))^{1/4}$ para $m/2\le k\le3m/4$. Pues el peso de $j$ en la interpolación es al menos $1/4$. La suma de $k^2F(k)$ es a lo sumo uno y en ese intervalo hay $\gtrsim m$ enteros para $m\ge4$. Concluimos $F(j)\le C/s^3$. Al sumar se obtiene la primera cota de (2).

Para $p(g,h)=\Pr(G_i=g,G_{i+1}=h)$ se retira en cambio el cuadrado de $v_i-v_{i+2}$ y se fija $v_{i+1}=0$. La marginal MTP$_2$ en $v_i=g,v_{i+2}=-h$ es $p(g,h)/(g+h)^2$. Así para $g\le d$, $h\le f$, $g',h'\ge c_0s$ y $d\le f\le c_0s$,
$$
 p(g,h)p(g',h')\le
 \left(\frac{(g+h)(g'+h')}{(g+h')(g'+h)}\right)^2 p(g,h')p(g',h)
 \le C(f/s)^2 p(g,h')p(g',h).
$$
Se suma y se aplican las marginales cúbicas y la probabilidad al menos $3/4$ para la pareja grande de la izquierda. Se obtiene (2).

### 7. Uso simultáneo y pendientes exteriores

En una ventana temporal y de filas de grado polinómico fijo en $\ell$, sea $\Lambda=\log(2+\ell^{2P+4})$ con $P>0$ fijo. Para $d$ filas consecutivas, duración $v$ y $\theta\asymp\ell$, todas las cajas, todos los límites laterales y todas las pendientes del compacto reescalado satisfacen simultáneamente, salvo fallo $O_A(\ell^{-A})$,
$$
 \begin{split}
 L_d&\le (1+\theta^{-1/2})v+d\sqrt\theta
       -\frac{(\sqrt v-\sqrt{d\theta})^2}{2\sqrt\theta}
       +C_A\sqrt\ell\,(\Lambda d^{1/3}+\Lambda^2 d^{-1/3}),\\
 L_d&\ge v+2\sqrt{dv}-C_A\Lambda\sqrt\ell\,d^{1/3}
                                         \qquad(v/d\asymp\ell).
 \end{split}                                                       \tag{10}
$$
Para la primera, encerramos por intervalos de extremos enteros de duración entre $\max(v,d)$ y $\max(v,d)+2$. Para $v\ge d$ por (1) el error sobre $v+2\sqrt{dv}$ es $\le C_A(1+\Lambda\sqrt v\,d^{-1/6})$. Sustituyendo $\sqrt v=\sqrt{d\theta}+(\sqrt v-\sqrt{d\theta})$ se absorbe el término en la diferencia por medio cuadrado y el último sumando del error de (10). El cuadrado total es exactamente la pérdida sobre la tangente. Si $v<d$ la cota es $C_A(d+\Lambda d^{1/3})$, que es menor que $d\sqrt\theta/2$ para $\ell$ grande. Para la segunda redondeamos estrictamente al interior perdiendo a lo sumo dos unidades de duración. La pendiente sigue siendo comparable y basta (1). Se unen sólo sucesos escalares para intervalos enteros antes de usar $\theta$.

Así (10) da la tangente simultánea para todo $d$, incluso las alturas pequeñas. Ninguna unión sobre instantes aleatorios está implícita en (2). Las pruebas con un pivote aleatorio seguirán requiriendo la desintegración o la conservación de los datos de una cara.
