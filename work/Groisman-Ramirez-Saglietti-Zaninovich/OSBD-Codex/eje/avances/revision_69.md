# Revisión independiente de las cotas superiores de borde

**13 de diciembre de 2026. Dictamen favorable a [69, (1)–(6)](69_bordes_colas_superiores.md).** No encontré una implicación inválida. La cuenta de preimágenes da la potencia $\ell^{-h/2}$, y la ley de las primeras llegadas da las dos bases exponenciales indicadas. Se pueden multiplicar las cotas incluso para una salida elegida con los relojes. La independencia se usa entre dos eventos que contienen las condiciones necesarias, definidos por uniones deterministas a lados opuestos del corte $t_0$. La tabla de §5 detalla las pérdidas.

Revisé la versión con prefijo SHA-256 ebda35bf0b91e533. Uso las convenciones de [59, §§1–2](59_transferencia_osbd.md) y las estimaciones de [61, (1)–(2) y §3](61_bordes_logaritmicos.md), previamente [revisadas](revision_61.md). Las cotas son superiores, en unidades crudas y con piso cero, en los mismos relojes de Poisson de tasa uno. El costo de retirar el piso se suma a la excepción. No se precisa comparación con el directed landscape ni una hipótesis de unicidad de las trayectorias.

## 1. Ley de las configuraciones entrelazadas

Para los extremos deterministas de [69, §2] hay casi seguramente finitud y tiempos distintos, sin marcas en las puntas. Al leer la palabra al revés y enviar cada letra $a$ a $n+1-a$, una subsecuencia débilmente creciente sigue siéndolo al recorrerla en orden inverso. Las últimas $n-h$ columnas se convierten en las primeras $n-h$. El número de marcas es Poisson de media $nt$ y dadas $m$ marcas sus letras ordenadas por tiempo son uniformes independientes. Cada palabra, también tras la reflexión, tiene masa $e^{-nt}t^m/m!$.

Comprobé la convención de RSK en particular con letras repetidas. En la inserción de $x$ se expulsa la primera $y>x$ en una fila. En la fila siguiente la posición donde se coloca $y$ queda a la izquierda o en la misma columna, pues debajo de la celda original de $y$ había una entrada mayor o faltaba la celda. La entrada superior nueva en la misma columna es $x$, y si se retrocede es $\le x$. Queda estrictamente por debajo de $y$ en valor en ambos casos. El mismo argumento permite añadir una casilla sin salir de la forma de partición. En sentido inverso, al sacar la esquina indicada por el mayor número del tableau estándar, la fila de arriba, si la hay, tiene una entrada menor en esa columna. Se sustituye la última menor, en esa posición o más a la derecha. Si la sustitución previa fue en la fila inferior, a su derecha las entradas eran al menos tan grandes como el valor entrante previo, estrictamente mayor que el que ahora se coloca. Se preserva el orden vertical. En cada paso la inserción directa de la letra extraída encuentra como primera estrictamente mayor la que acaba de ocupar su sitio. Esto justifica la biyección completa, incluida la sobreyectividad necesaria para aumentar las longitudes.

En la primera fila los menores finales posibles de subsecuencias de largos sucesivos se actualizan con esa misma regla. En efecto una letra nueva $x$ puede extender la subsecuencia más larga con final $\le x$ y no mejora los finales de las más cortas. La longitud de la primera fila es el libre. Al restringir a símbolos $\le r$, una letra entrante $>r$ deja la restricción intacta. Si una letra $\le r$ expulsa una $>r$, la inserción restringida termina en esa fila y a partir de ahí sólo se modifican entradas $>r$. Por inducción los libres anidados son las primeras partes de las formas restringidas. Cada paso de $r$ a $r+1$ añade una franja horizontal, que equivale al entrelazamiento de [69, §2]. Dada la secuencia, rotular cada casilla por el primer nivel en el que aparece recupera un único tableau de inserción.

Fijada esa secuencia, sean $z_i=\lambda_i^{(n)}+n-i$ y $m=|\lambda^{(n)}|$. Los tableaux estándar identifican los caminos de la escalera a $z$ por incrementos positivos unitarios de una coordenada, manteniendo el orden estricto. Al sumar sobre las permutaciones iniciales con signo, en la primera colisión hay una pareja única, pues antes las coordenadas eran distintas y se movió una sola en una unidad. Intercambiar sus historias hasta la colisión es una involución de signo opuesto. El orden final sólo puede alcanzarse sin colisión desde la escalera original. El conteo multinomial con signos da
$$
 m!\det\big[(z_i-n+j)!^{-1}\big]_{i,j=1}^n
 =m!\,\frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.
$$
Al extraer $1/z_i!$ quedan factoriales descendentes de grados $n-j$, nulos si $z_i<n-j$, con el signo de Vandermonde indicado. Al multiplicar por la probabilidad de palabra se obtiene [69, (4)] con un solo Vandermonde. La secuencia entrelazada ya fijó el tableau de inserción.

## 2. Aumento de las primeras longitudes

El control de $z_1$ se puede imponer antes de elegir la subsecuencia. Por Chernoff en tiempos enteros hasta $\lceil t\rceil$ y monotonía entre ellos, fuera de un fallo $O(n(t+2)e^{-c\Lambda^2})$, en cada columna el conteo acumulado difiere de la duración en $O(\sqrt t\,\Lambda)$ simultáneamente. Una subsecuencia débilmente creciente se descompone en a lo sumo $n$ intervalos ordenados de duración total a lo sumo $t$. Con los dos lados de las puntas y la escalera resulta $z_1\le t+O(n\sqrt t\,\Lambda+n)\le t+\sqrt t\,\Lambda^3$ para $\ell$ grande.

Escribamos $k$ para el número fijo de niveles que se cambian, $1\le k<n$. Para cada secuencia original del evento de [69, (3)] se suman $e_1,\ldots,e_k$ a las primeras partes en los niveles $n-k+1,\ldots,n$, respectivamente, con $0\le e_1\le\cdots\le e_k\le J$. El orden de los incrementos asegura que la primera parte superior sigue dominando la inferior. La desigualdad de la primera parte inferior contra la segunda superior sólo mejora. Se conservan así todas las restricciones, incluso si alguna parte era cero. Sólo $e_k$ interviene en la forma del último nivel. Por [69, (4)] el cociente entre las masas nueva y original es
$$
 \prod_{i=2}^n\left(1+\frac{e_k}{z_1-z_i}\right)
      \prod_{l=1}^{e_k}\frac{t}{z_1+l}
 \ \ge\ \exp\!\left(-J\frac{\sqrt t\,\Lambda^3+J}{t}\right)
 \ \ge\ \exp(-\Lambda^{-1}-\Lambda^{-8}).
$$
Usé $J=\lfloor\sqrt t\,\Lambda^{-4}\rfloor$. La comparación es de masas sin condicionar en el número total de marcas, que puede cambiar.

Hay $\binom{J+k}{k}\ge J^k/k!$ elecciones. Al ver la imagen se conoce todavía $a_*=\lambda^{(n-k)}_1$. Las $k$ primeras longitudes originales desconocidas estaban todas en $[a_*,a_*+B]$. Una vez elegidas, la imagen determina cada incremento. Sean $p(\pi)$ la masa de un patrón, $\mathcal E$ los patrones de brecha $\le B$ con $z_1$ controlado y $T_e$ la modificación. Entonces
$$
 c\binom{J+k}{k}\sum_{\pi\in\mathcal E}p(\pi)
 \le \sum_{\pi\in\mathcal E}\sum_e p(T_e\pi)
 \le (1+\lfloor B\rfloor)^k \sum_{\pi'}p(\pi').
$$
La última suma vale uno e incluye imágenes fuera de $\mathcal E$. Sumando la excepción anterior queda [69, (3)]. En el uso con $B=O_A(\Lambda^3)$ se puede tomar la cota $C_{A,k}\Lambda^{7k}\ell^{-k/2}$ para cada $n$, uniformemente hasta $J_0$.

## 3. Del testigo elegido con los relojes a la segunda franja

Fijé $(i,b)$ y el grado $A$ de (1), después $H>2A+6$ entero y las constantes de [61]. Los eventos de [61] se imponen en la ventana polinómica ampliada, para $[u,v]$ exterior y $(u,v)$ interior con $B=0$. Valen también cuando $u$ o $v$ es una marca. En ese acierto hay visitas en el interior y todas las alturas del intervalo semiabierto son positivas. Toda cadena óptima del plano recoge marcas en un sufijo consecutivo. Una omisión de $m\ge C_2\Lambda$ columnas le costaría al menos $c_1m\sqrt\ell$ frente a las visitas cerradas, que exceden a las visitas abiertas en sólo $O_A(\Lambda)$. Se descarta incluso en caso de empate.

La cadena es óptima de visitas para su sufijo en $[u,v)$, pues toda mejora de ese sufijo se realiza desde el plano. Su longitud en columnas $d\ge\ell^\delta-C_2\Lambda$ supera $2R$ para $R=\lceil C_4\Lambda\rceil$ de [61, §3]. La pendiente está entre $c\ell$ y $2C\ell$. El prefijo de $p\in[R,2R)$ columnas de [61, (5)] es propio, de modo que se acota el instante de una marca efectiva. Su última marca está al menos $c\ell p/2$ después de $u$. Esto excede $t_1-u\le\ell+L$ para cualquier $C_1$ fijo una vez que $\ell$ es grande. Por orden de la cadena, todas las marcas hasta $t_1$ están en las primeras $J_0=\lceil C_3\Lambda\rceil$ columnas si $C_3>C_2+2C_4+3$. Se puede elegir ahora $C_1$ sin circularidad y tomar $\ell$ suficientemente grande para $H\le J_0<M$ y $u<t_0<t_1<v$.

La demora de las primeras visitas desde $b+1$ excede $L-1$ con probabilidad $\le2^{J_0}e^{-(L-1)/2}$. Se elige $C_1$ según la potencia pedida. Por [56, (3)](56_forma_de_visitas.md) se puede tomar luego $C_5$ para acotar el libre hasta $t_0$ por $C_5\Lambda$. En la segunda franja la construcción de [44, (4a)](44_base_de_la_induccion.md) se aplica directamente. Con $D=C_A'\Lambda$ los cortes $s_j$ del libre se cambian a
$$
 t_0+(1-nD/\ell)(s_j-t_0)+jD.
$$
Cada desplazamiento es $\le nD$ y cada fila recibe al menos $D$, pues $nD<\ell$. Por vacío de Poisson y Chernoff en malla entera se obtiene simultáneamente una marca interior en cada intervalo de longitud $D$ y $O(nD)$ marcas en cualquier intervalo de longitud $\le nD$ por columna. Se pierden $O(n^2D)=O_A(\Lambda^3)$ marcas, uniformemente hasta $J_0$. Esto evita usar una hipótesis de pendiente $\asymp\ell$ en una franja donde la pendiente puede ser $\ell/n$.

Si el óptimo no recogiera ninguna marca antes de $t_0$, su primera columna $r\le J_0$ se alcanzaría por visitas desde $b+1$ antes de $t_0$ y se podrían añadir esas marcas al óptimo. En particular existen $a,n$ de [69, §3]. Si $r=1$ el testigo cumple todas las visitas. Si $r=2$ puede iniciar desde la semilla saltando a $2$ con su primera marca. Así $D_h\ge q\ge1$ implica $h+1\le r\le a\le n\le J_0$.

Sea $W$ el peso del testigo tras $t_1$ y $I_1=V_0$, $I_2=S_0$. Para cualquier entero $1\le k<a$ se tiene
$$
 F_0\le C_5\Lambda+L'_{n-k}+W,\qquad
 I_h\ge L_n-C_6\Lambda^3+W .
$$
La primera cota usa que todas las marcas del trozo medio están en $[a,n]\subset[k+1,n]$. Admite que el trozo sea vacío. Para la segunda se ignoran todas las marcas anteriores a $t_0$, se visita de $1$ a $n$ entre ambos cortes y se sigue la misma cola desde $n$. Los cortes deterministas no son marcas casi seguramente. En consecuencia
$$
 L_n-L'_{n-k}\le C_5\Lambda+C_6\Lambda^3-q .
$$
Esto comprueba el signo de (5) incluso con la ganancia $q$ que allí se descarta. Defino $E_k^+$ como la unión de (5) para $k<n\le J_0$, sólo en $(t_0,t_1)$. Si $a>H$ resulta $E_H^+$ y si $a\le H$ resulta $E_h^+$. Se unió sobre $n$ determinista después de deducir la inclusión, sin aplicar RSK a un número de columnas condicionado por el óptimo.

## 4. Primer encuentro, saltos y costo exponencial

Supongamos $a\le H$. La cadena del plano puede esperar en $r$ desde $u$ con altura inicial cero, aunque en su descripción previa hubiese iniciado en $r-1$. Se la hace saltar al recoger por primera vez cada columna siguiente. La competidora de [69, §4] empieza en $0$ para visitas y en $1$ para semilla. Antes de $t_0$ llegaría a $H$ si no se detuviese, por minimalidad de las primeras llegadas y la cadena disponible desde $b+1>u$. En cada salto se avanza exactamente una columna. Desde posiciones diferentes no pueden saltar ambas a la vez, por ausencia de coincidencias entre relojes distintos. La competidora empieza estrictamente detrás, y la cadena del plano está a lo sumo en $H$ hasta $t_0$. Por tanto hay un primer encuentro.

Se comparan los dos números de marcas recogidas **hasta el encuentro inclusive** y se usa para ambas la cola estrictamente posterior del plano. Si la marca del encuentro fue usada por ambas se cuenta una vez en cada una. En el caso de visitas, al encuentro ya se visitaron todas las columnas desde la primera hasta la actual y la cola cubre las restantes. Para la semilla es lícito haber saltado a la segunda sin tomar marcas de la primera. Como el peso así construido es $\le I_h$, la diferencia de conteos al encuentro es $\ge D_h\ge q$. Esta implicación vale aunque el instante del encuentro y la trayectoria del plano usen los relojes futuros.

Para hacer determinista la cota, cada registro especifica $r$, la celda del encuentro y las dos listas por separado de celdas de saltos, con multiplicidad. Basta considerar registros compatibles con $0\le s<f\le H$ en las celdas ordinarias anteriores al encuentro. Hay $O_H(L^{2H+2})$ registros. Se incluyen entre las excepcionales la celda $[b,b+1)$, que contiene a $u$ aun si es marca, la del encuentro y las de saltos. Son a lo sumo $2H+2$. En cada una se usa la cuenta completa en las primeras $H$ columnas.

En una celda ordinaria las posiciones $s,f$ son las iniciales más los saltos de celdas anteriores. La competidora recoge todas las marcas de $s$ si $s>0$ y sólo puede permanecer allí si no hay marcas de $s+1$. Denoto por $T$ la suma de las cuentas excepcionales y las diferencias $N_f-N_s$ de las celdas ordinarias anteriores al encuentro, con $N_0=0$. Sea $B_*$ la intersección de las condiciones $N_{s+1}=0$ en esas últimas celdas. Un testigo con este registro implica $B_*$ y $T\ge q$. Para una celda ordinaria, la contribución a $\log\mathbb E[\rho^T{\bf1}_{B_*}]$ es

| Posiciones | Logaritmo del factor |
|---|---:|
| $s\ge1$, $f>s+1$ | $\rho+\rho^{-1}-3$ |
| $s\ge1$, $f=s+1$ | $\rho^{-1}-2$ |
| $s=0$, $f>1$ | $\rho-2$ |
| $s=0$, $f=1$ | $-1$ |

Si $f=s+1$, imponer cero elimina el factor positivo de $N_f$. En las últimas dos filas sólo se necesita $\rho_1=2$, y de hecho $f=1$ es imposible. En la primera fila se obtiene $-1/2$ con $\rho_1$ y cero con $\rho_2=(3+\sqrt5)/2$. Cada celda excepcional aporta $H(\rho-1)$. Por independencia de incrementos para el registro fijo,
$$
 \Pr(B_*,T\ge q)
 \le \rho_h^{-q}\exp\big((2H+2)H(\rho_h-1)\big).
$$
No se impuso como condición que las cadenas realicen el registro. Sea $E_h^-(q)$ la unión de esos eventos mayores sobre los registros. Se obtiene [69, (6)], usando sólo los relojes en $[b,t_0)$ de las primeras $H$ columnas. En particular $E_h^-(q)$ es independiente de $E_h^+$.

## 5. Tabla de costos y paso al campo

Si $G$ reúne las propiedades simultáneas de §3, la inclusión probada es
$$
 \{\exists\text{ caja admisible con }D_h\ge q\}
 \ \subset\ G^c\ \cup\ E_H^+\ \cup\big(E_h^-(q)\cap E_h^+\big)
$$
salvo el nulo de coincidencias y cortes deterministas. Para cada par inicial $(i,b)$ se obtienen los siguientes costos en probabilidad, con constantes dependientes de los parámetros fijos.

| Evento | Cota |
|---|---:|
| $G^c$ | $O_A(\ell^{-A})$ |
| $E_H^+$ | $O_A(\Lambda^{7H+1}\ell^{-H/2})=O_A(\ell^{-A})$ |
| $E_h^+$ | $O_A(\Lambda^{7h+1}\ell^{-h/2})$ |
| $E_h^-(q)$ | $O_A(\Lambda^{2H+2}\rho_h^{-q})$ |
| $E_h^-(q)\cap E_h^+$ | $O_A(\Lambda^{2H+7h+3}\ell^{-h/2}\rho_h^{-q})$ |

El exponente $+1$ de cada unión posterior procede del rango de $n$. El término de excepción admite el caso $a>H$ porque $H>2A+6$. Así en (1) sirve por ejemplo $p_A=2H+17$ para los dos valores de $h$. La probabilidad de la intersección se calcula bajo la ley original de los relojes, antes de imponer $G$. Tampoco se necesitan uniones sobre $q$ ni sobre las salidas para obtener la cota con constantes uniformes.

Para [69, (2)] en un compacto fijo de $\{s<t\}$, $M=K(t-s)+O(1)$ y $(v-u)/(\ell M)=1+O_{\mathcal C}(K^{-1/3})$ por [59, (1)]. Se pueden tomar por ejemplo $\delta/2,\nu+1$ para las nuevas potencias. Con $i=\lfloor Ks\rfloor$ se tiene
$$
 u-i\ell=\ell(Ks-i)+\tau x=O_{\mathcal C}(\ell K^{2/3}).
$$
Hay $O_{\mathcal C}(K)$ índices $i$ y $O_{\mathcal C}(\ell K^{2/3})$ enteros $b$ por índice. Se usa (1) con $A'>A+1+5\nu/3$ antes de unir, escogiendo $H$ con $A'$ y admitiendo el consiguiente cambio en $p_A$. Queda el factor $K^{5/3}\ell^{1-h/2}$ de (2). La finitud local y la codificación de las cadenas dan alturas borelianas en los parámetros. La existencia de un testigo es medible en la compleción por proyección, como en [58, §5](58_campo_de_visitas.md). Los costos con piso son enteros acotados por la cuenta total en la ventana, de modo que el supremo sobre un compacto no vacío tiene testigo aunque haya discontinuidades. Las cotas no afirman independencia entre reinicios ni una cota inferior para ese supremo.

## 6. Pruebas finitas auxiliares

Como control de orientación enumeré las 97 742 palabras de longitud de cero a ocho en alfabetos de una a cuatro letras. Para cada una comparé las longitudes de las primeras filas de RSK tras la doble reflexión con los libres por programación dinámica en cada sufijo original. Las frecuencias de los 5037 patrones entrelazados coincidieron con el número de tableaux estándar. Sobre patrones de palabras de largo hasta cinco ensayé todos los $1\le k<n$, $B=0,1,2,3$, $J=3$ y todos los incrementos ordenados para las brechas admitidas. Verifiqué en 39 712 transformaciones que la imagen aparecía en la enumeración y que la multiplicidad para cada $(n,k,B)$ no superaba $(1+B)^k$.

Por separado recorrí las 177 989 palabras de longitud entre dos y diez para dos o tres columnas y entre dos y ocho para cuatro. Para cada palabra en la que se alcanzaba la última columna por primeras visitas antes del final, enumeré las cadenas óptimas del plano por la recursión de [59, §1], conservando ambas ramas en empates. Cuando $D_h>0$ probé la desigualdad de conteos al primer encuentro. Hubo 10 761 casos para visitas y 1789 para semilla. Probé también todos los cortes con la primera franja capaz de visitar todas las columnas y la segunda capaz de visitar hasta la columna del testigo en el segundo corte. Usando como errores el libre efectivo de la primera y la diferencia efectiva libre menos visitas de la segunda, se verificó la desigualdad de §3 con $q=D_h$ en 1721 y 104 ensayos respectivamente. Estos controles sólo detectan fallos finitos. Las estimaciones uniformes descansan en §§1–5.
