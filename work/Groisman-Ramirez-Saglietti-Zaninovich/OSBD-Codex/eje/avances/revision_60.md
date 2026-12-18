# Revisión adversarial de [60] · Centro físico, ley conjunta, momentos y omisiones

**13 de diciembre de 2026. Dictamen favorable a (1)–(4) y a §4** de [60](60_centro_fisico_y_topologia.md), versión SHA-256 c02097277fa71f3f52df065bce7214ddd0d5f65b0c85d4a40a50c50ac010420d. No encontré una implicación inválida. La convergencia casi segura se obtiene en un acoplamiento por sucesión. El control en momentos requiere el piso en la altura cruda si puede haber inviabilidad. La exclusión de omisiones es simultánea sobre los perfiles y las cajas de cada compacto.

Reviso estas deducciones tomando los enunciados de [55, §1 y (3)–(4)](55_comparacion_en_ley.md), [56, (1)–(3)](56_forma_de_visitas.md), [57, (1)–(2), (7) y §4](57_centro_de_forma.md), [58, (2)–(4)](58_campo_de_visitas.md) y [59, (2), (4)–(7)](59_transferencia_osbd.md). En particular la ley conjunta del límite en argumentos racionales es una entrada a través de [58]. La demostración de (1) procede de mi propia [revisión de 57, §6](revision_57.md). Para ese paso incluyo una segunda comprobación distinta a través de las medias de caja.

## 1. Centro común y dos medias finitas

En la notación de [57] el grado usado en [55] es $\nu+3$, mientras el máximo de alturas de la conclusión es $\ell^\nu$. Para $q=\lfloor\ell^{\nu+2}\rfloor$ se tienen las dos cotas que dan
$$
 |g(\mu)-A_q(\mu)|\le C\ell^{1/10}s_q(\mu)/q
                   \qquad(0.9\ell\le\mu\le1.1\ell).
$$
En la comparación de $\lambda$ con $\lambda\pm w_q(\lambda)/q$ se permanece en este intervalo y dentro de $J_q$. Los tres divisores en altura son comparables y en [43, (4)](43_consistencia_de_centros.md) la parte explícita y el error son acotados para $z=\pm1$. La secante con incremento positivo da una cota inferior para todo apoyo y la de incremento negativo una cota superior. Así $w_q|b_*-B_q|/s_q\le C\ell^{1/10}$. Transportar la pendiente entre $q$ y $d\in[m_0,\ell^\nu]$ cuesta $Ce_d$ por [55, (2)], y el error anterior entra con el factor $(d/q)^{1/3}$ porque $w_d/s_d=2\sqrt\lambda\,d^{1/3}$. Se absorbe $\ell^{1/10-2/3}=o(\ell^{-1/500})$. El término constante ya tiene el tamaño pedido en [57, (1)]. Para $d<m_0$ se usan los centros de la base y se disminuyen ambos factores de la norma.

Como control independiente de la prueba por secantes, apliquemos sólo la versión con raíz de [57, (1)] al coeficiente por medias $\bar B_q$ de [55, (3)] con grado de observación $\nu+2$. Da $w_q|b_*-\bar B_q|/s_q\le C_\nu$, pues el nuevo error es menor que uno. La definición de $\bar B_q$ con cero en inviabilidad es la misma para todos los grados. Por [55, (4)] en la aplicación original de grado $\nu+3$ se obtiene $w_q|b_*-B_q|/s_q\le C'_\nu$ para el $B_q$ de esa aplicación. Volver a $d$ por la misma comparación de alturas cuesta $Ce_d+C(d/q)^{1/3}\le C'e_d$. Así no se requiere identificar entre sí dos centros calibrados para grados distintos. El paso a las medias en $d\ge m_0$ usa de nuevo [55, (4)].

Para $d=\lfloor K\rfloor$ la variación de $\chi$ en el compacto, dividida por $\sigma$, es a lo sumo
$$
 C_{\mathcal C}\frac{s_d}{\sigma}
        \left(\frac Kd+\frac{\tau}{w_d}\right)\widetilde e_d
 =O_{\mathcal C}(\widetilde e_d).
$$
Aquí $\tau/w_K\to1$, $\sigma/s_K\to1$ y $K/d\to1$. Para el centro a una altura se usa $d=k$. La media browniana que entra en [55, (3)] es la de duración finita, con término de deriva y media exacta de la línea superior. Sustituir esa media por la tangente requeriría controlar el cambio al orden de la fluctuación.

## 2. Forma del plano a pendiente temporal fija

Fijemos $\lambda$ grande, independiente de $m$. Se usan las $M=m$ o $m+1$ columnas de la caja de [59, §1], con entrada exterior $-\infty$ y alturas iniciales cero en las $M$ columnas. Una cadena no vacía recoge en un sufijo, y cada cadena de visitas de un sufijo se realiza iniciando en su primera columna. Los dos extremos de tiempo son deterministas, de manera que casi seguramente no son marcas, simultáneamente para esos $m$. El plano es exactamente el máximo de cero y los pesos de visitas viables de los sufijos. Es no negativo. El peso con cero para todas las columnas, dividido por $M$, converge en media a $g(\lambda)$ por [56, (2)] con pendiente determinista $m\lambda/M\to\lambda$. Esto controla la parte negativa del error del plano.

Para cada entero $J\ge1$ fijo usemos $D_j=\lceil jM/J\rceil$. Con $d$ y $D_j$ fijados antes de los relojes, el número de columnas por anteponer es $0\le r=D_j-d\le M/J+1$ para el menor $D_j\ge d$. Las primeras visitas en la extensión $[-2M/J,0)$ duran una suma de $r$ exponenciales independientes de media uno, por [56, §2]. Si $r>0$ el fallo cuesta a lo sumo $2^r e^{-M/J}$. Basta unir sobre $d$, con costo $\le2(M+1)e^{-(1-\log2)M/J}$. El uso de la extensión precede a la elección del ganador. No se requiere independencia entre candidatos. En el fallo, la altura del plano se acota por el libre de las $M$ columnas. Por [56, (3)] la segunda norma de ese libre dividido por $M$ está acotada según $\lambda$ y Cauchy–Schwarz hace despreciable su contribución.

Los $J$ pesos ampliados con cero, divididos por $M$, convergen en media a $x_jg((\lambda+2/J)/x_j)$, $x_j=j/J$. Aquí se usa la invariancia en filas y tiempo de la ley para cada caja determinista. También converge su máximo en media, pues el error de la lista está acotado por la suma de $J$ errores. El apoyo en $\lambda$ da
$$
 x_jg((\lambda+2/J)/x_j)-g(\lambda)
      \le -(1-x_j)(g(\lambda)-\lambda b_\lambda)+2b_\lambda/J.
$$
El primer término es no positivo por [57, (2)]. Luego el límite superior de la media de la parte positiva del error es $\le 2b_\lambda/J$. Enviar $J$ a infinito después de $m$, y usar $M/m\to1$, prueba (2) para ambos números de columnas. Esta identificación es con el plano en la caja de [59]. No se ha tomado un supremo sobre inicios en una semirrecta infinita de columnas.

## 3. Acoplamiento de los campos y recuperación de los relojes

Trabajemos con una sucesión determinista como en [59, §1]. Sea $F_n$ la interpolación de [58, §5], poniendo cero en vértices no admisibles o no finitos antes de interpolar. Es medible en $C(U)$ por las evaluaciones en un denso numerable y la construcción con vértices deterministas. El campo $\mathcal H$ y los dos campos de OSBD se calculan con **los mismos** relojes de ese índice.

En $C_j$ y para los cambios $|r_1|,|r_2|\le j$ se tienen las inclusiones simultáneas
$$
 [u+j+1,v-j-1]\subset [u+r_1,v+r_2)\subset [u-j-1,v+j+1]
$$
para todo $n$ suficientemente grande según $j$. Así el encierro por visitas completas y sufijos usa sólo dos cambios deterministas. En [59, §3] las coordenadas añadidas cuestan $O_j(1/w_K)$ en espacio, y en [59, (5)] el costo temporal es $O_j(1)$. Para las omisiones grandes caben en las mismas ventanas de [59, §5] aumentando la constante según $j$. No se necesita sumar probabilidades sobre los desplazamientos. En el acoplamiento de [58]–[59] se tiene entonces el límite en probabilidad de los dos errores de [60, (3)] hacia cero. Para $F_n$ se usan la convergencia de $\mathcal H$ en un compacto ampliado y el módulo de continuidad de $\mathcal L$. Como los errores sólo involucran a los relojes, esto prueba $Z_{n,j}\to0$ en probabilidad para sus leyes originales.

Los espacios de configuraciones localmente finitas y su producto numerable por filas son borelianos estándar. Las evaluaciones con las convenciones de puntas son conjuntamente medibles, por enumeración de marcas en cada caja acotada. Para los supremos, el evento de exceder un nivel es proyección de un boreliano al variar $z$ y los desplazamientos en dominios compactos. Se trabaja en la compleción y se eligen versiones borelianas de los $Z_{n,j}$. El relleno de los vértices para $F_n$ no elimina el error infinito asignado en (3) al campo original antes de truncar.

La convergencia de cada coordenada basta para la del vector de errores hacia cero en la métrica producto, truncando su cola determinista sumable. Junto a $F_n\Rightarrow\mathcal L$ se obtiene por Slutsky convergencia conjunta en $C(U)\times[0,1]^{\mathbb N}$. El espacio es polaco porque $U$ es abierto en $\mathbb R^4$ y admite el agotamiento compacto de §2 de [60]. La representación de Skorohod da convergencia casi segura para este par. Luego se extraen en cada índice los relojes según su distribución condicional original dado **todo el par** de ese índice. Así se conserva la ley de los relojes y la identidad de sus funciones borelianas con las variables acopladas, casi seguramente. Las versiones de los supremos coinciden con los verdaderos supremos fuera de un nulo común por numerabilidad de $n,j$. Si un error truncado tiende a cero, es finalmente menor que uno y coincide con el error sin truncar.

En cada compacto se recuperan así la finitud eventual y la convergencia simultánea. El supremo sobre perfiles se reduce a los dos extremos por monotonía, para los mismos relojes y desplazamientos. Para interpolar una selección se aplica primero esta conclusión en un compacto ampliado que contiene finalmente todos los vértices necesarios y después la continuidad del límite. La desigualdad por extremos vale trayectoria a trayectoria aun para elecciones por caja. Para hablar de la ley de una selección aleatoria se entiende que es medible. No se ha preservado una dependencia previamente especificada entre distintos índices de la sucesión.

## 4. Momentos de la franja con piso cero en todo un compacto

Denoto por $\mathcal H^0$ el campo de [58, (1)] con el peso crudo reemplazado por $K^0$ antes de centrar. Hay que retener los errores **aleatorios** de los enlaces, pues el fallo de probabilidad $O(\delta_{l_0}^2)$ de [58, (7)] a nivel inicial fijo no bastaría para esta afirmación de momentos.

Con $\delta_l=8^{-l}$ y $a_l=\delta_l^{2/3}$, sea $L$ el último nivel con $\delta_L\ge K^{-1/2}$. En cada enlace de [58, §4] la cantidad de filas $d$ satisface $K\delta_l/2\le d\le3K\delta_l$, de modo que $d\ge\sqrt K/2\to\infty$. La oscilación espacial requerida en unidades propias es $\le a_l(K/d)^{2/3}\le2^{2/3}$. Las duraciones son uniformemente $\ge d\ell/2$ para $K$ grande. Para $l<L$ contar todos los pares de las dos mallas cuesta a lo sumo $C\delta_l^{-10/3}$. En el nivel final hay $C\delta_L^{-5/3}$ celdas, y a lo sumo $CK$ elecciones de la fila móvil. Como $K<64\delta_L^{-2}$, ambas cuentas son $\le C\delta_l^{-4}$. A fila fija la punta espacial móvil recorre una ventana cubierta por **una** norma en [58, (3)]. Se ensaya esa norma antes de elegir la punta.

En el uso de [58, (3)] se toma el piso negativo polinómico y un grado fijo suficientemente grande para todas las alturas. Se admite el caso $d<m_0$ por [58, §2]. El cambio de divisor da $s_d/s_K=(d/K)^{1/3}$. Acotando la potencia del máximo por la suma de potencias, sin pedir independencia, resulta
$$
             \|Y_{n,l}\|_k\le C_k\delta_l^{1/3-4/k}.
$$
Para $k>12$ la suma en $l$ queda acotada uniformemente por Minkowski. En el nivel inicial se fija $l_0$ tal que los pares interiores y exteriores permanezcan en un compacto de $U$. Sus valores con piso negativo forman una lista finita de normas acotadas en $L^k$ por [58, (3)–(4)].

En la ventana física abarcadora hay viabilidad simultánea de las cajas, los enlaces y esa lista salvo fallo $O_A(\ell^{-A})$ para cada $A$. Basta exigir una marca interior en toda ventana de longitud $\ell/4$ de cada fila, usando una malla entera y que el tamaño físico total es polinómico. Para trayectorias con duración $\ge d\ell/2$ se asignan $d$ intervalos sucesivos en orden. En el acierto, (8) de [58] se obtiene por aditividad de los centros y composición cruda con error $2\sum_{l=l_0}^L Y_{n,l}$ en cada sentido. En particular se acota el supremo de $|\mathcal H^0|$ por el máximo de los valores absolutos de la lista y ese error. En el fallo las cuentas de todas las marcas, el piso y los centros tienen momentos de cualquier orden acotados por polinomios de $\ell$. Para cada orden buscado se elige $A$ después de la cota de orden doble y se usa Cauchy–Schwarz. Quedan momentos uniformes de todos los órdenes fijos aumentando $k$ si hace falta.

## 5. Momentos de la altura de OSBD y límite puntual

Trabajemos primero con divisor $s_K$. Por [59, (4)] y monotonía de la parte positiva **antes de centrar**, el extremo inferior con piso cero usa visitas completas. En el superior se pueden poner ceros en todas las inviabilidades porque se admite el sufijo vacío. Para $h\le\sqrt K$, [59, (5)] y las puntas de [59, §3] dan para cada peso con cero
$$
      \frac{K[M-h]^0(u',v')-\chi(z)}{s_K}
       =\mathcal H^0(p';q')-\frac{c_\ell h}{s_K}
                      +O_{\mathcal C}((\sqrt\ell+1)/s_K).
$$
Todos los pares están en un compacto ampliado común. En el extremo inferior $h=0$ controla la parte negativa. Para la parte positiva del extremo superior se descarta el término no positivo $-c_\ell h/s_K$. Se puede aplicar §4 sin sumar sobre $h$.

Para $h>\sqrt K$ se usan $L'=\ell^{1/4}$, $r=\lfloor h/2\rfloor$ y $d=M-h+r$ como en [59, §5]. En el evento de ausencia de huecos se anteponen las visitas en forma simultánea, también en el caso vacío. Una rama con peso cero por inviabilidad no puede superar $\chi(z)+s_K x$ para $x\ge0$, pues $\chi>0$ finalmente en el compacto. Se tiene
$$
     c_\ell(h-r)-b_\ell r L'-C_{\mathcal C}(\sqrt\ell+1)
       \ge c h\sqrt\ell\ge c s_K K^{1/6}
$$
para $K,\ell$ grandes por $c_\ell\sim\sqrt\ell$ y $b_\ell\le2$. Para cada terna de enteros $i,j,h$ se usa [59, (7)] con parámetros deterministas $u_0=i\ell-rL'$ y $\mu=(M\ell+rL')/d$. Se tiene $d\asymp K$, $\mu\asymp\ell$ y $u_0+d\mu=(j+1)\ell$. Las puntas ampliadas en esa terna caben en las ventanas deterministas de la estimación. Por Markov y unión sobre $O_{\mathcal C}(K^3)$ ternas, la probabilidad de que en el acierto alguna rama de este rango supere $\chi+s_K x$ es
$$
                     \le C_qK^3(x+cK^{1/6})^{-q}.
$$
Es una cota para la intersección de sucesos. En particular [59, (7)] no se aplicó en una ley condicionada por la ausencia de huecos. Integrar contra $kx^{k-1}dx$ da $O(K^{3+(k-q)/6})$ por cambio de variable $x=K^{1/6}y$. Se puede tomar $q>k+18$. La probabilidad del fallo de huecos está acotada por un polinomio de $\ell$ por $e^{-c\ell^{1/4}}$, que permite pagar las cuentas y el centro incluso si $K$ crece lentamente. Con $\sigma/s_K\to1$ se obtienen momentos uniformes de orden arbitrario para la norma de $B_+^G$ con ambos supremos.

En el acoplamiento del §3 o en el de [59], la semilla es finita y entonces no negativa antes de centrar en todo el compacto con probabilidad tendiente a uno. Por ello el error de (4) tiende a cero en probabilidad. Por Fatou en una subsucesión casi segura la norma del paisaje tiene momentos de cada orden fijo. Aplicar la cota anterior con un orden estrictamente mayor que $p$ asegura integrabilidad uniforme de la potencia $p$ del error. Se sigue (4).

En el argumento puntual $K=k$, $\ell=t/k$, el par $(0,0;\ell/w_K,(k-1)/k)$ converge a $(0,0;0,1)$ dentro de un compacto de $U$. Su centro es $kg(\ell)-c_\ell$ y $s_K=\sqrt t\,k^{-1/6}$. Para pasar al centro $kg(\ell)$ se resta $c_\ell/s_K=o(1)$. La continuidad del paisaje y la dominación por la norma del compacto permiten también ese paso en $L^p$ en el acoplamiento. El tiempo determinista $t$ no es marca casi seguramente. La conclusión para momentos se refiere a la altura con piso cero. En la semilla a tiempo finito con varias columnas hay probabilidad positiva de no poder llegar a la última, por ejemplo cuando su fila no tiene marcas.

## 6. Cadenas casi óptimas

Para una cadena no vacía que omite inicialmente $h$ columnas antes de recoger su primera marca, todas sus marcas pertenecen al sufijo de $M-h$ columnas y se visita cada una. La altura inicial de la cadena es $\le0$. Su peso queda mayorado por la rama exterior de [59, (4)] de ese sufijo. Para toda entrada permitida el óptimo queda minorado por el mismo peso interior de visitas completas desde la semilla. Estos dos extremos son simultáneos en las elecciones de perfil y en las cajas.

Si $\varepsilon K^{1/3}\le h\le\sqrt K$, restar los dos usos de [59, (6)] cancela el **mismo** paisaje en el **mismo** $z$. La diferencia entre el óptimo y la cadena, dividida por $s_K$, es al menos $\varepsilon c_\ell/\sqrt\ell-o_{\mathbb P}(1)$ uniformemente. Para $h>\sqrt K$, incluido $h=M$ en la cadena vacía, la cota superior centrada tiende uniformemente a $-\infty$ en esas unidades por [59, §5], mientras el extremo inferior es tenso en el compacto. En consecuencia el margen supera a $\eta_K\to0$ con probabilidad tendiente a uno. La simultaneidad resulta del encierro y se puede formular sobre el evento medible de éxito de esos extremos. Si se expresa la falla como existencia de perfil y cadena, también es medible en la compleción por proyección, enumerando las cadenas finitas y usando el espacio producto de coordenadas de perfil.

La omisión se cuenta hasta la primera marca recogida. El argumento permite que una cadena de semilla avance primero con una marca de la segunda columna. No prueba presencia obligatoria de marca en la primera columna ni acota la omisión por una constante.
