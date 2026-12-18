# Control independiente de la alineación y del centrado

**Dictamen favorable.** 15 de diciembre de 2026, Santiago de Chile. Revisé [alineacion.md](../fuentes/alineacion.md) v1, SHA-256 7c91c4c0bf06a2191b5574d09c5a94e34605b2135e90f2313f510cccacadc5d7. No hallé un salto matemático en (AL1)–(AL4), en las variantes de §4 ni en la conclusión para (744), (746), (747) de [102](../../avances/102_respuesta.md) v1 §§1–3. La variante de §4.1 y la primera de §4.2 juntas bastan antes de la estimación espacial (559). Con (559) se puede comparar a una sola edad mediante dos entradas de equilibrio inicialmente independientes evolucionadas en los mismos relojes. En ambos casos alcanza $L=\lfloor T^{1/6}\rfloor$ en (AL1). La optimización opcional al tamaño de (PS5) requiere la estimación más tardía de (667).

Verifiqué los insumos de la reconstrucción en [01](../capitulos/01_relojes.md) §§1–3, [03](../capitulos/03_equilibrio.md) §§1–3, [05](../capitulos/05_gradientes.md) §§1–3 y [06](../capitulos/06_separacion.md) §§1–4, huellas b51f213a0d4a, 3c3828d219f3, 1c6f73777765 y cbe9dd3ccd2a. Para las opciones posteriores usé (559) de [085](../../avances/085_exterior.md) v1 §§4–6 tras los contactos y examiné la extensión de la prueba de (667) de [092](../../avances/092_ramas.md) v1 §§3–4 con sus insumos geométricos.

**Procedencia.** Había contribuido a la versión anterior de respuesta en [browniano.md](../../revisiones/browniano.md) y controlado las ideas de [parejas simples](../../revisiones/parejas_simples.md) v2 §§6.4 y 8. No soy autor de la nueva redacción ni de sus variantes de §4. Volví a comprobar sus pasos sin usar los dictámenes anteriores. Consulté con el revisor de energía para precisar que la variante de una sola fecha es la del último párrafo de §4.2.

## 1. Ámbito y alineación por escaleras

BD clásico bilateral, evolución desde un equilibrio minimizante de gradiente medio $r$ interior, anclado al tiempo $-T$ e independiente de la losa futura. Los retornos reutilizan los relojes físicos. Si se ancla a tiempo cero sólo los incrementos iniciales, y no esa constante de anclaje, se han de considerar independientes del futuro. Las comparaciones son invariantes por esa constante. Se entiende $T\ge1$ para que $L\ge1$, $n\ge2$ como en (743) y $m\ge1$ para el argumento de la ventana. En una ventana unitaria (AL1) es tautológica porque la premisa ya da acceso. Las constantes son locales uniformes en $r$ y las probabilidades se toman antes de seleccionar testigos.

Sea $a=\lceil z\rceil+2$. Si $a/L>\delta_0$ la cota es trivial ajustando el prefactor. Para cada signo los gradientes iniciales inclinados están ordenados respecto de la base. Cada media se conserva por (1.2), primer momento y estacionariedad espacial de incrementos. El orden persiste por el mapa de gradientes de 01 §3. Así en una arista la distancia media final es exactamente $a/L$ entre base e inclinada. El error inicial de una escalera respecto de la inclinada está en un intervalo de largo $a$ que puede depender de la fase. Por comparación respecto de las dos traslaciones verticales, el error final queda en ese mismo intervalo.

En un tramo de destinos donde la inclinada tiene origen común $i$ la diferencia de alturas a cada destino $x$ es

$$
                 \max_k\{H^u_k-H^*_i+K_k(x)-K_i(x)\}.
$$
El denominador aditivo $K_i(x)$ es finito. Para $k\le i$ cada diferencia de núcleos es no creciente en $x$ por (1.4). Si faltase un acceso anterior desde $k$ pero hubiera uno posterior, el cruce con el anterior desde $i$ lo forzaría. Para $k\ge i$ vale el orden inverso. Ambas ramas incluyen $i$ y son finitas. Su máximo decrece y luego crece, con la posibilidad de una rama vacía en el recorrido. La variación es a lo sumo el doble de la oscilación del máximo. Para $N$ cambios del origen mínimo entre $M$ aristas, el coste total queda bajo $2a(N+1)+aN$. La hipótesis de frecuencia da $\mathbb EN\le CM/L^2$.

La traslación de índices permuta las fases salvo constantes aditivas, de modo que la suma de distancias de gradientes en las $L$ fases es estacionaria. El coste medio por arista de esa suma frente a la inclinada es $\le C a/L$ al dividir por $M$ y pasar a infinito. Para el máximo frente a la base el otro término $a/L$ sólo se carga una vez por signo. Las escaleras y la base tienen gradientes enteros a la salida, aunque la inclinada no los tenga. Markov y unión permiten pedir igualdad de gradientes finales de todas las escaleras en $J$ con fallo $\le Cma/L$. El origen mínimo común de la base falla con probabilidad $\le Cm/L^2$.

Si la fila testigo $k$ queda a la derecha del origen común $i_0$, la fase que salta al llegar a $k$ da ganancia mayor que la de cualquier fila menor que $k$, por $a>z$. Esa ganancia es constante en $J$. Por ello hacia el extremo izquierdo hay un ganador nuevo $i'\ge k$. Su ruta cruza la del origen antiguo a cualquier destino más a derecha. Entre $i_0$ e $i'$ hay entonces acceso desde todas las filas a todo $J$ por el intervalo retrospectivo.

Por Monge la diferencia de núcleos respecto del extremo izquierdo no decrece en la fila. En $i_0$ vale la diferencia final y en $i'$ no puede superarla pues gana hacia esa referencia en la escalera. En $k$ hay igualdad. Si $k<i_0$ se pone el salto descendente de $k$ a $k+1$ y se usan el extremo derecho y el sentido opuesto de Monge. Este evento único cubre todas las filas, incluidas las elegidas después de ver los relojes.

## 2. Las dos frecuencias admitidas

**Versión elemental de §4.1.** En $H_i+\delta i$ se conserva la estacionariedad espacial en gradientes. La fase uniforme al redondear la conserva también porque, dados los incrementos, trasladar el origen sólo rota la fase. El redondeo conmuta con la evolución por integralidad de los núcleos y a cada gradiente final le cuesta a lo sumo uno. Por orden y conservación, su primera norma es $\le 1+|\delta|+\mathbb E_{\nu^r}|\eta_0|$. Así en (5.7) el control de los niveles por dos pasados independientes dado el futuro sigue siendo uniforme. La proyección se toma con el perfil y la fase incluidos en el pasado a integrar.

El instante $u$ en (5.7) se elige determinísticamente por la energía, antes de consultar los relojes. La duración restante es $\ge T/2$. En el futuro las pruebas de techo y piso de la localización de 05 §3 usan los mismos precios en un compacto con brechas estrictas, para el $r$ original. Para todos los sitios necesarios en el corte, por (1.2) y unión sobre $O(T)$ sitios puede restringirse su consulta de la entrada a $[-C_0T,C_0T]$ salvo fallo exponencial. En esos sitios las alturas inclinadas redondeadas y las de la base difieren en $\le C_0|\delta|T+1$ por (1.3), con igual ancla inicial. Las diferencias de dos alturas cuestan el doble. Se toma $\delta_0$ suficientemente pequeño después de fijar la brecha y $C_0$, y se aplica (5.1) al perfil de la base en $u$. Los alcances excluyen el resto.


En los accesos pertinentes sigue valiendo el signo de (5.8), pues sólo usa la comparación con la diferencia de ofertas futuras. El nivel testigo cuesta un entero gracias al redondeo. Los cambios de los dos extremos entre destinos siguen teniendo distancia media uno por orden, traslación e integrabilidad del alcance. La cuenta de niveles usa (5.4) de una semilla sola. Se obtiene como en 05 §3 el fallo $\le CT^{-1/3}$ para los dos extremos redondeados. Todo origen óptimo real es óptimo redondeado. Si ambos extremos se conservan entre destinos, por cruce las filas intermedias acceden a ambos con iguales diferencias de núcleos. Los orígenes reales coinciden en ambos destinos. Así vale la versión elemental en la inclinada sin recurrir a (559).

**Opción a escala adaptada.** Para $r'=r-\delta$ los incrementos del dato centrados por $r'$ son los del equilibrio a $r$ centrados por $r$. La prueba de (668) en [092] §4 se mantiene con los momentos de (559) de ese dato, la independencia de la losa y los controles de núcleo al precio $r'$. La comparación por una misma fila en la ventana usa esos mismos momentos y el módulo del núcleo. Un origen mínimo distinto produce rutas sin encuentros por coherencia de los prefijos. Por ello se les aplica (664) con los precios de entrada ya descartados, cobrando el fallo de tubo aparte. Así la esperanza del número de orígenes en $1+\lfloor B_T(r')^2\rfloor$ destinos es acotada y por orden y traslación la probabilidad de cambio en un vecino es $\le C/B_T(r')^2$. No se presupone que el perfil inclinado sea de equilibrio a $r'$.

## 3. La edad inicial y los premios reales

El adjunto de cada marca conmuta con el máximo finito con premios. La propiedad de clases ordenadas sigue de la separación de los soportes y (1.4), comparando las etiquetas ganadoras en una presunta inversión. Para la cuenta de (6.2)–(6.3) alcanza el orden y el envío por máximo. Las vacantes se conservan como $-\infty$ y una única clase da contribución nula.

Los precios relativos prohibidos se pueden incluir en $\bigcup_{x,y}(b_y-a_x+\mathbb Z)$ por integralidad de los gradientes de equilibrio y de los núcleos. Son nulos en Lebesgue. Los empates dentro de una clase no afectan a las ofertas. A $T,n$ y premios fijos, el cono de todas las etiquetas y las columnas vecinas basta para integrar los saltos, por (1.2), (5.1) e independencia entre incrementos y futuro. En la cara terminal el valor es $\max(F,G^+-z)$, que da (AL2). El desplazamiento de un grupo en una columna cambia su media por $-r$ incluyendo el cambio del ancla, luego $\mathbb EY=\mathbb EX$.

Al retirar el traslado en (6.1) se recupera $\max(F,G-z)$. El traslado altera este máximo y también $G$ en a lo sumo $V$. Si $X>z+2V$ los ganadores de $G_1$ tenían defecto $\le2V$ en $G$, pertenecen a derecha y $R=G_1-z$. Si $X<z-2V$ se mantiene $F$ y $R=F$. En la banda queda (AL3). Bajo (AL1) a déficit $4V$ toda fila próxima a un máximo de grupo tiene el mismo defecto o uno menor en su destino testigo. Sumando las ofertas de las demás etiquetas se deduce $Q_i-P_i=X$ en esa fila. Por ello, si $X>z$, todo competidor izquierdo que alcance a $G_1-z$ tendría defecto $\le V$ en $F$ y estaría a derecha. Si $X<z$, cualquier rival derecho que alcance a $F$ tendría defecto $\le V$ en $G$ y estaría a izquierda. Esto anula el error. Para $V$ aleatorio no se aplica la cota probabilística de (AL1) condicionando en $V$, se emplean los umbrales deterministas de §§3 o 4.2.

## 4. Traslaciones e integración en el precio

A $T\ge(2+n)^2$ el número esperado de filas viables es $\le C n^2(1+T)$ y su lista está fijada por el futuro de $-T$.

Por (559), la cola de $U/\sqrt P$ está acotada por ese factor multiplicado por $Ce^{-ct}$. Por (5.1), para $V_*$ se añade sólo el factor $P$. Esto da las cuartas normas anunciadas y fallo superpolinómico del corte en $P/4$. Se pide (AL1) a nivel $P$ y el fallo total es $\le C n^2 T^{-1/12}$. Todo ganador después de trasladar hasta $P$ tenía defecto $\le2U$ antes, pues la componente $-rj$ del traslado es común a todas las ofertas. En el éxito, su incremento en el destino ganador también está disponible en cada otro destino por (AL1). Aplicado a cada ganador esto prueba simultáneamente $X_j=X$.

A $j$ fijo, reanclar en $H_j$ muestra la identidad en ley de $(D_j,X_j)$ con $(D_0,X)$, incluso dados los relojes de la losa. Tras restar $a_0$ a $X_j$ la máxima oscilación del perfil final compensado en $J$ domina el resto y vale $\|X_j-a_0\|_4\le Cn$ por (559). Por Hölder con exponentes $4,4,2$, el coste en $L^1(dz)$ de cada cambio de indicador es
$$
 \le(\|V_*\|_4+|r|)\|X_j-X\|_4\sqrt{\mathbb P(\mathrm{fallo})}
                    \le C n^2(\log T) T^{-1/24}.
$$
Se usó que la integral de la diferencia absoluta de indicadores vale la distancia de los umbrales. El término telescópico tiene media cero y módulo $\le U$, pues $G_P-G+rP$ compara las mismas ofertas en el perfil antiguo. Restar $\mathbf1_{\{a_0>z\}}$ da el coste adicional $Cn(\log T)/\sqrt P$. En (AL3) la integración de su banda de largo $4V$ da $\le8\mathbb E[V^2\mathbf1_{\rm fallo}]$, acotada por $C n(\log T)^2 T^{-1/24}$.


El signo de la corrección es positivo en (744) porque se resta $D_0$ cuya media es $-r$. El cambio $t=z+r$ deja el triángulo indicado, no negativo para ambos signos, de área $r^2/2$ y soporte a distancia $\le|r|$ de $X$. Al despejar la diferencia de partes positivas en (747) se **resta** su aporte. Con prueba Lipschitz el coste del reemplazo por la masa en $X$ es $\le |r|^3\operatorname{Lip}(\phi)/(2s)$. La integrabilidad sobre la recta se ve restando las partes afines a la izquierda en la diferencia de esperanzas de igual media, incluso tras cambiar el origen de integración a $a_0$. Los errores son uniformes en los premios. La integral de respuestas es no decreciente con el horizonte por no negatividad y la ley estacionaria de los cortes. Su convergencia en primera norma identifica así el límite casi en todo precio, y la masa de las edades mayores que $T$ coincide con el error de primera norma. No se infiere una igualdad en un precio excepcional prefijado.

## 5. Centrado de §4.2 y una sola fecha

En el acoplamiento común de las dos rectas a edades $T,2T$ la más joven tiene origen mínimo común en $M+1$ sitios salvo fallo $\le CM T^{-1/3}$. En ese éxito la variación de la diferencia de alturas es a lo sumo el doble de su oscilación en el bloque por las dos ramas de §1 de este control. Ya no se necesita acotar la oscilación del dato antes de la losa. Por (6.6) en cada edad, la cuarta norma del máximo de los incrementos de largo $\le 2M2^{-j}$ de la partición a nivel $j$ cuesta $C 2^{j/4}\sqrt{M2^{-j}}\log(2+T)$. Sumando se obtiene $C\sqrt M\log(2+T)$ para la oscilación final. En el fallo el coste por arista es $\le C\sqrt M T^{-1/6}$ por Cauchy y (5.1). Dividir el coste del éxito por $M$ y tomar $M=\lceil T^{1/6}\rceil$ da la cota del texto.

En el pasado común de 03 §3 las edades $2^jT$ forman una sola sucesión acoplada y la diferencia con el equilibrio del mismo pasado converge a cero en primera norma por (3.3). La suma de las cotas de edades sucesivas es $\le CT^{-1/12}\log(2+T)$, lo que prueba (AL4).

Condicionando en la losa, $G_1-H_1$ y $G-H_0$ tienen la misma media y $\mathbb E(H_1-H_0\mid\mathrm{losa})=-r$, luego $\mathbb E[D_0+r\mid\mathrm{losa}]=0$. El contraste $\widehat X$ de la recta sólo depende de la losa. El cambio de indicador cuesta en la integral $\le\mathbb E[(V+|r|)|X-\widehat X|]$. En efecto la diferencia de contrastes queda bajo la oscilación de la diferencia de perfiles en $J$ y por tanto bajo la suma de discrepancias absolutas de gradientes. Su primera norma es $\le C n^2 T^{-1/12}\log(2+T)$ y su segunda $\le C n^2$ por (5.1). En $V\le C_1\log T$ basta la primera y fuera se usa $\|(V+|r|)\mathbf1_{\{V>C_1\log T\}}\|_2\le CT^{-2}$ tomando $C_1$ grande por la cola exponencial y el número esperado de filas. Para (AL3) con (AL1) al umbral $4 C_1\log T$ resulta $\le C n^2(\log T)^3 T^{-1/6}+O(T^{-2})$. Por ello esta vía cumple al menos la tasa de §3.

**Una fecha con (559).** Se sortean dos perfiles independientes de ley $\nu^r$ a la misma fecha $-T$, ambos independientes de los relojes posteriores, y se comparten esos relojes. En la comparación sobre el bloque basta (5.6) para el primer perfil y ésta es precisamente su ley en equilibrio.

Ambos perfiles finales tienen marginal de equilibrio. Su diferencia tiene oscilación de media $\le C\sqrt M$ por (559), sin independencia final. La cuenta da $CT^{-1/12}$ por arista a esa fecha. Se toma $\widehat X$ del segundo perfil. Dada la losa y ese segundo dato inicial sigue siendo cero la media de $D_0+r$, porque sólo interviene el primer perfil en $D_0$ a losa fija. Esto basta para el cambio de indicador, sin mezclar fechas, sin suponer independencia entre los contrastes finales y sin recurrir a la suma de edades de (AL4).

**Conclusión.** Las dos alternativas del texto funcionan en sus dominios de insumos. Para un argumento breve después de (559) bastan §1, §2, §4.1 y la variante de fecha única de §4.2, conservando el paso al límite en el precio del final de §3.

---

## Adenda opcional. Un exponente mejor con los mismos insumos

Se puede mejorar $T^{-1/12}$ a $T^{-1/6}$ en la discrepancia de gradientes en bloque, conservando el logaritmo en (AL4) y sin él en la variante de fecha única. Basta bisecar los bloques donde falta un origen mínimo común. Escribamos $\rho=T^{-1/3}$ y tomemos $M$ potencia de dos entre $1/\rho$ y $2/\rho$. Sea $D$ la diferencia final de alturas y $A=\log(2+T)$ en la comparación de rectas, $A=1$ en la de equilibrios. En cada bloque determinista de $l$ aristas,
$$
            \|\operatorname{osc}D\|_4\le C A\sqrt l
$$
por la malla anterior o por (559). Un bloque con origen común se detiene y paga variación $\le2\operatorname{osc}D$. Si falla se divide en dos, salvo a tamaño uno, cuando se paga la oscilación misma. Se distribuyen las aristas en dos mitades y se comparte sólo el sitio de unión.

La raíz paga en media a lo sumo $C A\sqrt M$. Cada candidato a detenerse de tamaño $l<M$ requiere el fallo de su padre, de probabilidad $\le C l\rho$ por (5.6) y unión. Por Hölder sin condicionar y división por $M$ la primera norma por arista queda bajo
$$
       C A M^{-1/2}+
       C A\!\!\sum_{l=1,2,4,\ldots,M/2}\!\!l^{-1/2}(l\rho)^{3/4}
                       \le C' A\sqrt\rho .
$$
Esta mejora no se necesita para el dictamen y no altera el fallo de (AL1).
