# Segunda lectura de las ramas y del criterio de curvatura

14 de diciembre de 2026, Santiago. Revisión adversarial de N098 y N102. Concedo únicamente los lemas anteriores de los capítulos 01–32 en el alcance enunciado. La comparación con otras lecturas y con el original se hizo después de reconstruir los argumentos. Las líneas remiten a las versiones del cuadro final.

**Dictamen.** Verificados (Paso-negativo), (Grupo), (Módulo-trayecto), (Ramas), (Orígenes) y (Sesgo-semilla), así como las equivalencias de N102. No encuentro una dependencia de (CU). La última suficiencia de N102 es condicional a un dato de convergencia. El traslado por palabra marcada queda fuera de N098. Incluyo una vía finita para la brecha de media que permite omitir los límites de campo y perfil en este paso.

En todo el informe $r$ recorre un compacto interior fijo, $c=v'(r)$, $j=v(r)$, $R_s=B_s^2$ en las unidades de N068. La uniformidad se refiere a constantes y sucesiones deterministas. Se usa la ley ordinaria de los relojes, y para el perfil estacionario la ley de gradientes $\mu_r$ en un tiempo fijo, independiente de los relojes subsiguientes. No se pondera por la presencia de una rama, una marca ni un desacuerdo.

## 1. Brecha de media en N098, líneas 7–24

Escribo $\mathcal H_s^+(i,k)=H^+_{0,s}(i,k)+r(k-i)-js$, con el piso aplicado antes de centrar. Si las celdas no están vacías y sus centros distan transversalmente $D R_s$, con $D$ acotado, se las traslada por un entero y se usa (Puentes) en un radio fijo ampliado. La segunda norma de $M=\max_{I\times J}\mathcal H_s^+/B_s$ es uniforme. Al tomar $\delta\downarrow0$, $s\to\infty$ por una sucesión adversa, se extraen a la vez el precio y la distancia orientada de centros con límite $w$. N073, líneas 54–67, permite pasar al límite de la evaluación en ambos extremos que se contraen, por continuidad del límite y aproximación uniforme sobre el compacto. El máximo converge a $L(0,w)$ y la segunda norma da convergencia de medias.

El párrafo de N090, líneas 13–18, se había escrito bajo una contradicción. Verifiqué qué hechos subsisten sin ella. Las líneas 29–35 sólo necesitan (Exceso-total) y la convergencia de los campos, las 39–46 usan el perfil, (Viaje) y (Poisson-cx). En 48–60 el recorte de los orígenes usa (Tránsito-propio), y el control al infinito usa el descuento lineal y el crecimiento del perfil. Así se obtiene en cualquier extracción el $Y$ de media cero en cero con $Y-Y(0)$ de la ley de $X$, de donde $\mathbb E Y(w)=0$. El perfil está anclado e independiente del campo. Si $\mathbb E L(0,w)=0$, la dominación $Y(w)\ge L(0,w)$ obliga a igualdad. La opción de entrada $1$ implica entonces
$$
 X(1)\le L(0,w)-L(1,w)\quad\text{casi seguramente}.
$$
Condicionado en el campo, la derecha es finita y la probabilidad de violación es estrictamente positiva por (Piso-límite). Esto excluye toda sucesión con $\liminf\mathbb E M\ge0$, que se habría obtenido si para cada $\delta=1/n$ y $s_0=n$ se pudiera llegar a media mayor que $-1/n$. La brecha es uniforme.

**Precisión sobre el piso en la línea 18.** La cantidad de tamaño $Cs/B_s$ en una pareja inaccesible es el valor absoluto con piso. Una diferencia con el crudo $-\infty$ no tendría ese tamaño. Para $D$ acotado, $r(k-i)-js=-sG(c)+O_D(R_s)$ es incluso negativo para $s$ grande, pues $G(c)\ge1$ y $R_s=o(s)$. La parte positiva del máximo con piso está así controlada por (Exceso-total). El pago del fallo de acceso en medias se hace con las variables finitas y Cauchy–Schwarz.

Para cualquier distancia, si $U$ es el máximo crudo normalizado y $\delta\le1$, la oscilación de cualquier camino admisible en unidades $R_s$ es al menos $D-1$. Cubrir el inicio por a lo sumo dos celdas de N078 da, para algún $\lambda_0>0$ y el coeficiente $k_0>0$ de (Exceso-total),
$$
 \mathbb E e^{\lambda_0 U}\le C e^{-\lambda_0 k_0(D-1)} .
$$
Aquí se integra la cola de $U+k_0(D-1)$ y el máximo vacío aporta cero. Se elige primero $D_0$ tal que a $D>D_0$ la cota sea $\le e^{-1}$. A $D\le D_0$, $\mathbb E[M^2e^{\lambda M^+}]\le C_{D_0}$ para $0<\lambda\le\lambda_0/2$, por la segunda norma del déficit y el momento exponencial positivo. Taylor da $\mathbb E e^{\lambda U}\le\mathbb E e^{\lambda M}\le1-d\lambda+C_{D_0}\lambda^2$ una vez fijada la brecha $d$. A $D>D_0$, Jensen sobre la potencia $\lambda/\lambda_0$ da $e^{-\lambda/\lambda_0}$. Esto produce un solo $\kappa>0$ para todas las posiciones.

### Variante finita de la brecha

Se puede prescindir de N073 y N090. Con $D\le D_0$, trasladamos un punto de $I$ a cero y fijamos $y\in J$. Usamos en un equilibrio ordinario
$$
 X_i=h_i(0)-h_0(0)+ri,\qquad Y_k=h_k(s)-h_0(0)+rk-js .
$$
Entonces $\mathbb E Y_y=0$ y $\|Y_y\|_2\le C_{D_0}B_s$ por (Tránsito-propio) y (Difusivo) desde $\lfloor cs\rfloor$ a tiempo final. Sea $O=\sup_{i\in I}|X_i|+\sup_{k\in J}|Y_k-Y_y|$. Por (Difusivo) a ambos lados de las referencias, $\mathbb E O\le C\sqrt\delta B_s$ si el diámetro es $\le\delta R_s$. Admitir un redondeo cuesta a lo sumo $O(1)$ adicional. En el evento $E$ de acceso total entre las ventanas, (Caminos) da $M\le (Y_y+O)/B_s$.

Tomamos $a=\lfloor R_s\rfloor$. Por (Puentes) existe $K$ fijo tal que, con probabilidad al menos $1/2$, todas las parejas de $(I\cup\{a\})\times J$ tienen acceso y $|\mathcal H_s^+|\le K B_s$. Este evento sólo mira la losa. Independientemente,
$$
             \mathbb P\{X_a>(2K+1)B_s\}\ge p_K>0 .
$$
En efecto $X_a$ tiene la ley de $-(S_a-ra)$. Para el test $(x-2K-1)^+$ sobre $X_a/B_s$, (Viaje) sustituye la suma por la corriente centrada con signo menos a tiempo $a/c$ con error $o(1)$ en media. (Poisson-cx) aplicado al test con signo cambiado minora por la Poisson centrada y reflejada a ese tiempo. En toda extracción de precios convergentes su límite para el test es el de una normal centrada de varianza $j_*/c_*>0$ por $a/B_s^2\to1$ y segunda norma acotada. Compacidad y Cauchy–Schwarz con (Difusivo) dan $p_K$. Es el cálculo de N066, línea 109, sin su hipótesis de inmovilidad.

En la intersección de ambos eventos, de probabilidad $\ge p_K/2$, la entrada $a$ asegura $Y_y/B_s-M\ge1$. En el resto de $E$ alcanza la pérdida $O/B_s$. En $E^c$ se aplica Cauchy–Schwarz a $Y_y/B_s-M$ con (Puentes). Por tanto
$$
 \mathbb E M\le -p_K/2+C\sqrt\delta+C_{D_0}e^{-ds}
$$
sin redondeo de diámetros. Fijar primero $K$, después $\delta$ y finalmente $s_0$ basta. Esta prueba evita seleccionar un equilibrio en función de un ganador de la losa.

## 2. Orden, cortes y certificados en N098, líneas 26–60

**Cortes físicos.** Una marca de $i$ permite los pares de filas antes y después $(a,a)$ para todo $a$, y $(i-1,i)$. El cobro es $\mathbf1_{\{\text{después}=i\}}$. Para dos pares en esta relación, ordenar las dos coordenadas por separado sólo puede intercambiar identidades en un empate. En efecto dos filas estrictamente ordenadas antes no pueden invertir el orden estricto en un solo salto unitario. Permanecen dos pares permitidos y se conserva la multiplicidad de $i$ en la cara posterior. Vale también recorriendo la relación al revés. El caso $(i-1,i),(i,i)$ es el peligroso. Las filas anteriores son distintas pero ambos caminos cobran la misma marca, por lo que separar sólo las caras anteriores sería insuficiente.

El mínimo y el máximo de dos caminos preservan la suma de precios, avances y cobros. Sus salidas son las dos salidas ordenadas y cada valor está acotado por el óptimo respectivo, luego ambos son óptimos. Con salidas iguales y posibilidades finitas esto construye los extremos puntuales. Aplicándolo a salidas ordenadas, el inferior hacia la primera está debajo del inferior hacia la segunda, y análogamente para los superiores. Los conos de N017 aseguran la finitud cuando hay infinitas entradas y una salida física fija.

Una sustitución de prefijo en el sentido de lectura se hace en la misma fila **y la misma cara**. Si se corta después físicamente de la marca, el tramo físico izquierdo incluye el cobro y el derecho lo excluye. Antes de la marca se invierte ese reparto. En lectura hacia el pasado el prefijo es el tramo físico derecho y el premio mantiene su definición física. Un prefijo mejor, o un óptimo más extremo, contradice entonces la elección hacia la salida. El extremo es único como trayectoria y los prefijos de dos elegidos hasta un punto común coinciden. Si dos posiciones difieren en el corte, todos los puntos posteriores en el sentido de lectura permanecen separados, incluidas ambas caras de las marcas interiores. En particular se separa la cara posterior física aunque se esté leyendo hacia atrás. La restricción adicional en la línea 60 necesita precisamente la consistencia indicada allí. Si sólo se conoce esta propiedad y se toman caminos que no se encuentran, el orden entre ellos se conserva por saltos unitarios.

**BK e itinerarios.** Para cortes temporales deterministas no hay marcas en los cortes casi seguramente. Se particiona cada sección del tubo en a lo sumo $N_m$ celdas disjuntas, con orden de filas, pues $R_T/R_s\le C m^{2\Theta}$. Para $k$ trayectorias ordenadas hay $\binom{k+N_m-1}{N_m-1}$ listas débiles por corte como máximo. Cada lista de listas fija los $k$ itinerarios incluso si algunos se repiten. Para uno solo, el ensayo creciente exige que la suma de los $m$ máximos crudos, permitiendo elegir filas distintas dentro de la misma celda de un corte, alcance $-A B_T$. La independencia entre losas y Markov a $\lambda/B_s$ dan
$$
       \exp\{\lambda A B_T/B_s-\kappa m\}.
$$
Si un camino sirve, **todos sus cobros** constituyen un certificado. Incluyen cada salto y conservarlos mantiene la trayectoria con su premio, aun eliminando las otras marcas. Un certificado vacío también es admisible. Los máximos del ensayo no necesitan alcanzarse en el camino certificado. El recinto de cada ensayo es finito en medida porque las filas físicas de cada paso son monótonas entre las dos ventanas. El producto para $k$ caminos usa (BK) de N017, líneas 121–134, sobre los ensayos fijos. Sólo después se suman las listas. Esta separación permite elegir los $k$ testigos tras observar el ambiente. No se condiciona la ley de los relojes en una selección de caminos.

Para $m=\lceil\sqrt k\rceil$, $A,D\le C_0 k^{1/4}$, el logaritmo del costo combinatorio es
$$
 O\big((m+1)N_m\log(k+1)\big)=O(k^{3/4+\Theta}\log(k+1))=o(km).
$$
El término de premio es $O(k^{5/4+\Theta/2})=o(km)$ porque $\Theta<1/2$. Ambos márgenes son estrictos. Si $k\le C_1(1+R_T)$, entonces $s=T/m\ge d k^{1/(2\Theta)-1/2}$ para $k$ grande. Las mismas cuentas valen para duración comparable con $T$, luego el costo es $\le e^{-d k^{3/2}}$ en el uso de (Grupo).

**Trayectorias elegidas.** Se resta $\max f$. Cuando hay acceso total entre ventanas, para toda salida se puede partir de una fila de precio cero y el elegido tiene precio de entrada $\le0$. Por (Puentes), con el costo indicado en la línea 48, $Z_{\rm total}\ge-LB_T$ simultáneamente. (Exceso-total) sobre las $O_D(1)$ celdas de cada extremo da $Z_{\rm total}/B_T+k_0 D_{\rm osc}\le C_D L$ y los techos $C_D L B_T$ para cualquier prefijo o sufijo. Aquí $D_{\rm osc}$ denota la oscilación en unidades $R_T$. Por sustracción queda el piso en **cada** subintervalo, con reparto aditivo de las marcas en los cortes. En (Todos-tramos) a $\rho=(1+s)/T\le2$, la posición inicial del subtramo tiene módulo $\le C_D L$ en unidades $R_T$. Con $V\le L$,
$$
 k_0'\rho^{-\theta} D_{\rm osc,sub}\le C_D L+C_D L^{1+\xi}\rho^{3\theta/4}\le C_D' L^2 .
$$
Esto prueba (Módulo-trayecto) también para cortes escogidos después de ver los relojes.

Para $N\ge k$ se toman $k$ salidas con posiciones distintas en el corte. En el evento bueno con $L=k^{1/4}$, sus tramos restantes sirven para (Grupo) con las unidades de $(1-\beta)T$ y $A,D'\le C_{D,\beta}k^{1/4}$. Hay a lo sumo $C_D(1+R_T)$ salidas, de modo que, para $k$ grande,
$$
 \mathbb P(N\ge k)\le C_{D,q} k^{-q/4}+C_D e^{-d_DT}+e^{-d' k^{3/2}} .
$$
Al sumar con peso $k^{p-1}$ basta $q>4p$. El segundo término cuesta a lo sumo $C(1+R_T)^p e^{-d_DT}$. La variante con restricción previa y tramos finales ya buenos sólo necesita el tercer costo y la misma cota de cardinal. Los tubos finales son fijos en posición y unidades antes de observar los relojes. Para la familia sin restricciones incluso se puede controlar simultáneamente $\beta$ en un compacto, pues por prefijos comunes la cuenta es no decreciente y basta el extremo mayor. Con ventanas fijas el mismo evento bueno sirve para **todos** los datos $f$ a la vez. Para conservar la ley original al condicionar en $f$ se usa su independencia, tal como pide N098.

**Límite del argumento.** La uniformidad en la traslación determinista de la línea 3 no permite buscar un tubo ganador en toda la recta. Para $T=n/c$, en un tubo suficientemente ancho se pueden prescribir $k$ caminos separados inicialmente por tres filas, con el salto número $j$ cerca de $(j-1/2)/c$, $1\le j\le n$, en ventanas temporales cortas y disjuntas. Se pide además una cantidad finita suficientemente grande de marcas verticales antes del primer salto en cada fila inicial. Esto da el piso de premio y mantiene la separación de filas incluso durante los saltos. El evento tiene probabilidad positiva y se repite independientemente en traslaciones con recintos disjuntos. Para $k$ grande se puede tomar $T$ bastante grande para alojarlos en radio $R_T$ y tener $T/m\ge s_0$. La existencia en algún traslado tendría probabilidad uno. N098 restringe la traslación a un eje determinista. También se admite un eje independiente por condicionamiento.

## 3. Familias ordinarias en N098, líneas 62–75

Para $l\le1+R_T$ se consultan sólo los dos destinos extremos en (Tránsito-propio). Por orden todos los elegidos quedan en el tubo de radio $C L R_T$ salvo error $C_q L^{-q}$. Para el piso del premio puede usarse la fila determinista más próxima al eje inicial y (Puentes) en las ventanas de radio fijo, con error $C_q L^{-q}+Ce^{-dT}$. La oscilación del dato centrado entre esa fila y los orígenes elegidos queda acotada por el máximo en radio determinista $C L R_T+2$, de norma $2q$ a lo sumo $C_q\sqrt L B_T$. El costo de superar $C L B_T$ es $\le C_q L^{-q}$. Ninguna estimación se aplica a una pareja seleccionada sin pagar la selección. Diferentes orígenes fuerzan disjunción en toda la losa. Aplicar (Grupo) con $k\le l$ y la suma de §2 prueba la cota de momentos de $K_l$.

Sea $p(n)=\mathbb P(I_0\ne I_n)$. Por traslación y orden, $\mathbb E K_l=1+(l-1)p(1)$. Para $R_T\ge2$ se toma $l=1+\lfloor R_T\rfloor$, y en el resto basta ajustar constantes. Entonces $p(n)\le\min(1,Cn/R_T)$. Para $l'=\lceil C_0 R_T\rceil$ con $C_0$ grande, se toman dos tubos deterministas hacia los extremos con secciones iniciales disjuntas y radio fijo en unidades $R_T$. Por (Tránsito-propio) ambos contienen sus óptimos con probabilidad conjunta $\ge1/2$ si se fijó primero el radio suficientemente grande. Como $p$ es no decreciente,
$$
 1/2\le p(l')\le\lceil l'/n\rceil p(n).
$$
Esto prueba el otro sentido para todo $n\ge1$, incluso $n\ge l'$. Finalmente, para cada origen utilizado el conjunto de destinos que lo eligen es un intervalo de enteros por orden, acotado inferiormente por la propia fila física. Sea $M(i,z)$ el indicador de que $z$ es el primero de ese intervalo para $i$. Cada cambio entre $z-1,z$ recibe una unidad y sólo él la recibe. Por Tonelli y traslación
$$
 \mathbb P\{0\text{ es usado}\}=\sum_z\mathbb E M(0,z)
     =\sum_i\mathbb E M(i,0)=p(1).
$$
Esta es supervivencia de una fila determinista con un desempate extremo común.

## 4. Criterio de N102, líneas 5–29

En $T=m/c$, $-TG(c)=rm-jT$ exactamente por N017 y N030. Así $F_m$ es el premio centrado **con piso**. En la pareja unitaria el argumento de §1 y (Puentes) dan
$$
 dB_T\le-\mathbb E F_m\le\|F_m\|_p\le C_p B_T .
$$
La primera desigualdad usa la brecha antes de retirar el piso. Por Cauchy–Schwarz,
$$
 dB_T\le dB_T/2+C_2 B_T\,\mathbb P(F_m\le-dB_T/2)^{1/2}.
$$
Queda una masa uniforme $b\ge d^2/(4C_2^2)$ a la izquierda de $-a B_T$ con $a=d/2$. El uso directo de una desigualdad exponencial para el crudo, sin tratar los fallos de acceso, no daría por sí solo esta deducción sobre la media finita.

Escriba $q=B_T/T^{1/3}$ y $U=F_m/T^{1/3}$. Para $m$ suficientemente grande, uniformemente en el compacto,

* $d q\le-\mathbb E U\le C_1 q$. La cota superior de la media cambiada de signo equivale a acotar $q$ por arriba. Esa cota da ajuste de $U^-$ por Markov. Si $q$ no está acotado a $m$ grande, una sucesión con $q\to\infty$ viola el ajuste por la masa $b$.
* Un piso $q\ge d'>0$ equivale a un piso positivo de $-\mathbb E U$ e implica $\mathbb P(|U|\ge a d')\ge b$. Recíprocamente $\mathbb P(|U|\ge a')\ge b'$ fuerza $C_1 q\ge\mathbb E|U|\ge a'b'$.

La malla $m/c$ depende de $r$. Para cualquier $T$ grande a ese mismo precio, use $T_-=\lfloor cT\rfloor/c$ y $T_+=\lceil cT\rceil/c$. Ambos cocientes con $T$ tienden a uno uniformemente. Como $B_{T_-}\le B_T\le B_{T_+}$ las cotas de ambos tipos se trasladan separadamente a todos los tiempos grandes. La monotonía se usa sólo a precio fijo. En $T=t_r(1/h)$, N068, líneas 31–45, da
$$
 q^3=\frac{h^{-3}}{h^{-2}/w_h(r)}=\frac{w_h(r)}h .
$$
La equivalencia entre tiempos grandes y radios pequeños es uniforme por (Reloj) y la compacidad del intervalo ampliado. En N068, líneas 13–19, cada incremento unilateral en valor absoluto es comparable con $w_h(r)$. Se obtiene así cada una de las dos desigualdades de (CU) por separado para radios pequeños y por partición en todo compacto intervalar. Recíprocamente cada desigualdad de (CU) en una leve ampliación da su correspondiente comparación para $w_h(r)$ sumando ambos incrementos.

Si toda sucesión con $m\to\infty$ y precios en el compacto admite una subsucesión de convergencia en ley a una variable real de **ley distinta de $\delta_0$**, no puede fallar el ajuste. En caso contrario hay $\varepsilon>0$ fijo y una sucesión con $\mathbb P(|U|>n)\ge\varepsilon$ en el término $n$, sin subsucesión ajustada. Si falla la masa uniforme fuera de cero se elige $m_n\ge n$ con $\mathbb P(|U|\ge1/n)<1/n$, y todos sus límites son $\delta_0$. Esto también cubre leyes límite con un átomo de tamaño menor que uno en cero. Para la versión condicional en acceso la distancia en variación total con la ley ordinaria de $U$ es a lo sumo la probabilidad de fallo $Ce^{-dT}$. La convergencia por precio fijo no proporciona el cuantificador móvil requerido.

**Contraste posterior.** V186, líneas 3–53, coincide en las conclusiones de ramas para la parte considerada. N040, líneas 54–56 y 209, emplea además separación y transferencia, ausentes de la presente verificación. N099, línea 97, partía de una cola positiva de N092 y de la hipótesis marginal móvil. La sustitución por la masa negativa de N102 permite el criterio más débil sobre límites subsecuenciales y no requiere (Subir), (Derecha), (IB) ni la identificación del paisaje. Este criterio no establece aquí la convergencia a escala $T^{1/3}$.

## 5. Versiones

Archivos matemáticos consultados, con las líneas pertinentes, fecha de modificación en Santiago y SHA-256 calculado sobre el archivo completo. Las dos últimas entradas son contexto de convenciones.

| Clave | Archivo | Líneas | Fecha local | SHA-256 |
|---|---|---|---|---|
| N098 | [prueba/33_ramas.md](../prueba/33_ramas.md) | 3–75 | 2026-12-14T21:31:57-03:00 | `023e6156988263b03328b879c8fd8825830dd5fa67d4fbd0d8d36a2e94d83be8` |
| N102 | [alternativas/reloj_semilla.md](../alternativas/reloj_semilla.md) | 3–29 | 2026-12-14T21:33:28-03:00 | `7c351f61809bef914692f14ef3f2dceed1b6d39bbabf9ee32b2a256562af148b` |
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 5–22, 31–39, 121–134 | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 131–138 | 2026-12-14T18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N030 | [prueba/06_velocidad.md](../prueba/06_velocidad.md) | 198–204 | 2026-12-14T18:54:04-03:00 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| N048 | [prueba/13_bandas.md](../prueba/13_bandas.md) | 55–63 | 2026-12-14T19:23:27-03:00 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 3–10, 63–68 | 2026-12-14T19:30:53-03:00 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N062 | [prueba/18_franja.md](../prueba/18_franja.md) | 3–18 | 2026-12-14T20:38:10-03:00 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N066 | [prueba/20_inmovilidad.md](../prueba/20_inmovilidad.md) | 103–109 | 2026-12-14T20:42:53-03:00 | `66f91f32d30bd314517935d7e616684939586aa220e09c4dc0e4689b02138665` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 5–52 | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [prueba/23_puentes.md](../prueba/23_puentes.md) | 3–11, 51–60, 74–84 | 2026-12-14T20:56:07-03:00 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 3–19 | 2026-12-14T20:50:43-03:00 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [prueba/25_excesos.md](../prueba/25_excesos.md) | 3–9 | 2026-12-14T20:56:08-03:00 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N073 | [prueba/26_cuatro.md](../prueba/26_cuatro.md) | 3–25, 54–72 | 2026-12-14T20:54:22-03:00 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N090 | [prueba/31_positivos.md](../prueba/31_positivos.md) | 13–18, 29–60 | 2026-12-14T21:16:09-03:00 | `655732728d093296a093e396145badc4f9f2683f93999b1d576c6581c9a46f96` |
| N092 | [prueba/32_derecha.md](../prueba/32_derecha.md) | 3–15, 66–77 | 2026-12-14T21:18:07-03:00 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| N099 | [lecturas/presion_celdas.md](../lecturas/presion_celdas.md) | 95–98 | 2026-12-14T21:32:07-03:00 | `c66e0b3a3f5d3d10c9308e9ba7a329d2ccd060ac0dbfaa1816ebd15e6c7daca5` |
| N040 | [lecturas/curvatura.md](../lecturas/curvatura.md) | 54–56, 209 | 2026-12-14T19:06:45-03:00 | `bb3860563e56af82205834ef83e6a13989e07c9a7217399a8a6454f3acfd26d0` |
| V186 | [avances/objetivo_2/forma/ramas.md](../../../avances/objetivo_2/forma/ramas.md) | 3–53 | 2026-12-13T23:11:15-03:00 | `de201c171f1935e4ff0f5ea01648ca61c6d51deac0ea758dd39324b548cff1cc` |
| V420 | [notas/I/OSBD_varias_lineas.md](../../../notas/I/OSBD_varias_lineas.md) | 1538–1549, 2130–2146 | 2026-12-12T18:36:08-03:00 | `24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70` |
| V412 | [notas/A/OSBD_integrabilidad_bulk.md](../../../notas/A/OSBD_integrabilidad_bulk.md) | 432–446 | 2026-12-12T18:36:08-03:00 | `0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197` |
