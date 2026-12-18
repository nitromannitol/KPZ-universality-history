# Segunda revisión integral del paisaje de referencia

15 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión matemática interna independiente de Codex. Reconstruí las implicaciones de 70 y 73, los usos en 72 y 75 y la alternativa del §7 antes de consultar las lecturas anteriores. Contrasté después con los originales, R01–R07, O7–O11, N015 y N169. Los teoremas externos se toman como insumos en las versiones indicadas. Revisé sus enunciados, convenciones y aplicabilidad. Esta lectura no certifica por sí sola la compacidad de OSBD, (IB) ni la curvatura.

## 1. Veredicto y versiones

**Verificado en esta lectura.** La referencia de 73 cumple (Adj) con el nivel absoluto para cada tiempo determinista positivo y todo test boreliano no negativo. También cumple la geometría, (Par) y (Est) de 70. El argumento browniano de 75 completa (Tubos). El uso de Dauvergne–Zhang 1.3 en 72 es válido bajo (Transición) y las hipótesis geométricas. No detecté un paso inválido que obligue a retirar estas conclusiones.

**Precisión editorial.** En 73 L26 conviene declarar la convención de Hausdorff y el error de interpolación de MQR. El §3.3 da un reemplazo breve mediante Dauvergne–Zhang 7.4 que obtiene directamente la salida continua orientada como en 70. No requiere agregar una hipótesis al modelo.

**Resultado nuevo candidato, pendiente de segunda lectura.** El §7 permite deducir (Adj) de las demás hipótesis de 70 mediante una versión de (TV) con tres factores independientes. En particular queda una ruta de comparación sin suponer (Adj) de ninguna de las dos leyes. Este resultado es separable del dictamen favorable sobre la prueba actual.

Los nombres de la primera tabla se refieren a `avances/auditoria_kpz/`. Las líneas son las de las fuentes Markdown, con líneas vacías contadas. Fechas de modificación locales. SHA-256 calculados sobre los archivos leídos.

| Archivo y líneas pertinentes | Fecha y hora | SHA-256 |
|---|---|---|
| [N002, prueba/70_interfaces.md](../prueba/70_interfaces.md) L5–60, 62–132 | 14/12/2026 18:03:43 | `1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b` |
| [N003, prueba/71_barreras.md](../prueba/71_barreras.md) L3–112 | 14/12/2026 18:06:35 | `34052a0a5bb94c282a69f42c080734bd3288ea45bb23774e04c2dc1e7c9f200a` |
| [N004, prueba/72_transicion.md](../prueba/72_transicion.md) L3–87 | 14/12/2026 18:11:30 | `facb095b5bc658a279856730dfd699876f64a15104b50397d5b04df805c2aa2c` |
| [N005, prueba/73_referencia.md](../prueba/73_referencia.md) L1–52 | 14/12/2026 18:21:05 | `f04608ef9a2e3e78118dbc4f881decff82bde52577fcacca983db6c2160b723a` |
| [N156, prueba/74_osbd.md](../prueba/74_osbd.md) L22–26, 43–75, sólo interfaz | 14/12/2026 22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| [N007, prueba/75_tubos.md](../prueba/75_tubos.md) L3–52, 60–72 | 14/12/2026 18:24:02 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| [N008, prueba/76_conclusion.md](../prueba/76_conclusion.md) L3–21, ley de referencia | 14/12/2026 18:24:09 | `831245e42aff766849e8485fa7cd3badda2027913a94c359cdd4d9510b59ca0f` |
| [N009, alternativas/referencia_geodesicas.md](../alternativas/referencia_geodesicas.md) L6–26 | 14/12/2026 18:21:05 | `c0929cb61411d1c567c9418f9ad7fd41ae8ca637f1434ef3466eb31f4efcabaf` |
| [N015, lecturas/referencia.md](referencia.md) §§1–6, contraste posterior | 14/12/2026 18:13:19 | `39511ecb3f973a3b8c142bd1a67bcc6b82611708908b12f1bdef43876a946619` |
| [N169, lecturas/integral_comparacion.md](integral_comparacion.md) L94–102, 178–211, 250–263, contraste posterior | 14/12/2026 23:04:15 | `b616b580261a8ea3e15cbf3f67c0027a6b74c17becd74bf998192f1004555963` |

Originales en `avances/objetivo_2/paisaje/`.

| Archivo | Fecha y hora | SHA-256 |
|---|---|---|
| [V287, referencia.md](../../objetivo_2/paisaje/referencia.md) L3–69 | 13/12/2026 19:39:59 | `7ac03f4db94275374229991c7f0622f8cef9f1f98caa95d51de2a929352a324e` |
| [V281, interfaces.md](../../objetivo_2/paisaje/interfaces.md) L7–20, 59–124 | 13/12/2026 21:08:04 | `a061de3661ad33578c871cb2520bf16d143ff3d8ce042e70414cd0dba9313df0` |
| [V280, identificacion.md](../../objetivo_2/paisaje/identificacion.md) L7–59, 61–139 | 13/12/2026 21:14:46 | `f3d9238ae5c7adb11bbbb6c574fbed48878ef47993f5ae6e11e91717e2b3e129` |

Fuentes primarias consultadas el 15/12/2026. Las páginas son las de las versiones PDF enlazadas y las líneas externas corresponden a la extracción de texto del lector web, numerada desde cero. Los rótulos matemáticos y páginas identifican los pasajes independientemente de esa extracción.

* **DOV**, Dauvergne, Ortmann y Virág, [The directed landscape, 1812.00309v7, 12/10/2022](https://arxiv.org/pdf/1812.00309v7). (1) p. 2, teoremas 1.5, 1.7–1.8 pp. 7–8, 2.3 p. 15, definición 8.1 p. 40, definición 10.1, lema 10.2, proposición 10.6, corolario 10.7, teorema 10.9 pp. 53–60, (112) y teorema 11.1 pp. 60–61, teorema 13.5 p. 73. L33–47, 280–296, 342–375, 701–724, 2431–2435, 3465–3529, 3728–3741, 3836–3866, 3898–3954, 4668–4689.
* **MQR**, Matetski, Quastel y Remenik, [The KPZ fixed point, 1701.00018v3, 11/10/2020](https://arxiv.org/pdf/1701.00018v3). (2.1) y dinámica p. 4, (3.1), §§3.1–3.2 pp. 13–15, teorema 3.8 p. 19, definición 3.12 y teorema 3.13 p. 20, teorema 4.5 p. 23, (4.14) p. 26. L187–208, 1607–1642, 1664–1668, 1700–1751, 1810–1819, 2565–2584, 2797–2823, 3191–3226, 3507.
* **DZ**, Dauvergne y Zhang, [Characterization of the directed landscape from the KPZ fixed point, 2412.13032v3, 09/08/2025](https://arxiv.org/pdf/2412.13032v3). (1)–(2) p. 2, (6), teoremas 1.1, 1.3 y observación 1.4 pp. 4–5, §2.1 pp. 11–12, §7, (39), teoremas 7.1 y 7.4 pp. 36–39. L55–77, 156–195, 217–239, 526–535, 581–593, 2319–2378, 2475–2525.
* **NQR**, Nica, Quastel y Remenik, [One-sided reflected Brownian motions and the KPZ fixed point, 2002.02922v3, 27/08/2021](https://arxiv.org/pdf/2002.02922v3#page=8), (4.1), (4.2), corolario 4.2 pp. 8–9, L880–925 y 1076–1088.
* **TW**, Tracy y Widom, [solv-int/9901004v2, 25/11/2000](https://arxiv.org/pdf/solv-int/9901004v2#page=7), (24) p. 7, L473–480.

## 2. Geometría, control global y recorte

Escribo $R_t(x;y)=\mathcal L(x,0;y,t)$ y $(R_t h)(y)=\sup_x\{h(x)+R_t(x;y)\}$. El browniano bilateral $\beta$ tiene varianza 2 por unidad, $\beta(0)=0$, y es independiente de todo el campo. La medida $\mu$ es la de $z+\beta$ con $dz$ Lebesgue. Los cálculos son para esta ley producto ordinaria.

En [DOV, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=53) la independencia se refiere a núcleos sobre intervalos abiertos disjuntos. Para obtenerla sobre las restricciones enteras, fijar varias losas con interiores disjuntos y una lista finita de evaluaciones internas en cada una, incluso con extremos en los bordes. Ordenar los extremos temporales de las evaluaciones en cada losa. Las evaluaciones son funciones de los núcleos consecutivos de esa partición por composición simultánea. Los supremos de las sumas continuas en los puntos intermedios se toman sobre vectores racionales. Los conjuntos de núcleos elementales de distintas losas son conjuntamente independientes. Las evaluaciones en subconjuntos densos numerables generan los borelianos de las restricciones continuas. El [teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60) habilita las simetrías del lema.

Con $q=t^{1/3}$, el núcleo $B(x;y)=t^{-1/3}R_t(t^{2/3}x;t^{2/3}y)$ tiene la ley de $R_1$. A tiempos 0 y 1, la cizalla de parámetro $b-a$ seguida de la traslación espacial $a$ lleva la hoja corregida $R_1(x;y)+(x-y)^2$ a la misma hoja en $(x+a,y+b)$ en ley. En el cuadrado unidad, [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) con $b=2$ en su notación y duración uno da una cota por $C\log^{4/3}(8)$ con $\mathbb P(C>m)\le c\,2^{12}e^{-dm^{3/2}}$. Luego (Par) vale con el mismo $C_p$ para todo cuadrado y toda duración normalizada.

Si $Z_{ij}$ es el supremo en módulo del residuo de $B$ en el cuadrado de vértice $(i,j)$, el momento de orden $p>8$ de $\sup_{ij}Z_{ij}(1+|i|+|j|)^{-1/4}$ es a lo sumo
$$
C_p^p\sum_{m\ge0}4(m+1)(1+m)^{-p/4}<\infty .
$$
El orden ocho no alcanza en esa suma. Por inclusión de normas se obtienen todos los órdenes, y por cambio de variables
$$
\left|R_t(x;y)+(x-y)^2/t\right|
\le Z_t t^{1/3}(1+(|x|+|y|)t^{-2/3})^{1/4}
\le C_T Z_t(1+|x|+|y|)^{1/4}.
$$
Aquí $\sup_{0<t\le T}\mathbb E Z_t^p<\infty$. No se necesita $\mathbb E\sup_t Z_t^p$. El control es simultáneo en $x,y$ para cada duración considerada. El máximo browniano diádico da $|\beta(x)|\le Z_\beta(1+|x|)^{3/4}$ con momentos de todo orden, pues la norma $p$ del máximo en radio $2^{j+1}$ crece como $2^{j/2}$.

Para una entrada $\beta+d$ con $d$ determinista de Lipschitz a lo sumo 2, trasladar el destino al origen y restar el valor inicial en él. El argumento del supremo para la corriente queda entre un competidor de valor $\ge-Z$ en cero y la mayorante
$$
-x^2+2|x|+Z(1+|x|)^{3/4}\le-\tfrac12x^2+C(1+Z^{8/5}).
$$
Así todos los maximizadores quedan en radio $C(1+Z)$ y la corriente tiene módulo $\le C(1+Z^2)$. La probabilidad de que cambie al restringir a radio $D$ y truncar a $[-D,D]$ es $\le C_jD^{-j}$ para todo $j$, uniformemente en destino, duración normalizada y deriva. Esto incluye las derivas detenidas en los dos largos comparados en 70 L73. La misma coercividad con destino en un compacto y entrada en una bola de $\mathcal C_*$ da un compacto común de maximización y continuidad de la acción hacia $C_{\rm loc}$. La medibilidad conjunta sigue de tomar supremos racionales. Las entradas de soporte activo finito usan máximos finitos.

## 3. Inversión microscópica y paso al límite

### 3.1. Anillo y recta

En [MQR, (2.1)](https://arxiv.org/pdf/1701.00018v3#page=4), $H(i)-H(i-1)=2\eta(i-1)-1$ para la ocupación de TASEP. Este signo local no define la pendiente $r$ de OSBD. El salto desde $i-1$ a $i$ intercambia los signos $+,-$ por $-,+$ y baja sólo la altura $H(i)$ en dos unidades.

En el anillo de $2N\ge4$ sitios, con $N$ signos de cada tipo, la tasa total de entrada a un estado es su número de pares $-,+$, igual al número de pares $+,-$ que determina la tasa de salida. La medida uniforme es estacionaria. El adjunto de la cadena de signos invierte cada intercambio con su misma tasa uno. Negar cada signo devuelve la regla original y preserva la medida. El rótulo del vértice alterado está determinado por la arista dirigida de estados y se conserva bajo la transformación. La trayectoria de pendientes determina el número $N_0(s)$ de cambios **aceptados** en cero.

Con $H_s^\circ=H_s-H_s(0)$ y $C_s=H_s(0)-H_0(0)=-2N_0(s)$, la trayectoria transformada $-H_{s-v}+H_s(0)$, con la convención lateral adecuada en los saltos, parte de $-H_s^\circ$ y termina en $-H_0^\circ+C_s$. Por tanto
$$
(H_0^\circ,H_s^\circ,C_s)\overset d=(-H_s^\circ,-H_0^\circ,C_s).
\tag{1}
$$
Cambiar el signo de $C_s$ en (1) sería falso. En la recta su esperanza es $-2s/4=-s/2$ por estacionariedad y compensación de las marcas aceptadas.

Para pasar a la recta se fija primero $s<\infty$. En una caja fija las probabilidades de patrones de $k$ sitios con $a$ signos positivos son $(N)_a(N)_{k-a}/(2N)_k\to2^{-k}$, con factoriales descendentes. Se acoplan en ella signos y relojes. Una influencia desde distancia $m$ requiere una cadena en el grafo de dependencias de al menos $m-O(1)$ actualizaciones ordenadas, con un número acotado de elecciones en cada paso. El promedio de las listas temporales para una sucesión fija de $j$ rótulos es $s^j/j!$ por los momentos factoriales, aun para rótulos repetidos. Para el conteo en cero basta incluir como último punto de la cadena cualquier intento en cero, ya integrado en la lista de marcas. La probabilidad de alguna influencia es a lo sumo $C_0\sum_{j\ge m-O(1)}(Cs)^j/j!$. Esto da (1) para toda lista fija y la estacionariedad de signos iid simétricos en la recta. El argumento no requiere uniformidad en $s$ creciente con el tamaño del anillo.

### 3.2. La ruta escrita en 73 L19–33

Fijemos $t>0$, $s=2\varepsilon^{-3/2}t$ y usemos interpolación lineal. Las variables a las que se aplica (1) son
$$
B_\varepsilon(x)=\sqrt\varepsilon H_0^\circ(2x/\varepsilon),\qquad
D_\varepsilon(x)=\sqrt\varepsilon H_s^\circ(2x/\varepsilon),\qquad
X_\varepsilon=\sqrt\varepsilon(C_s+s/2).
$$
La salida completa $Y_\varepsilon=D_\varepsilon+X_\varepsilon$ tiene exactamente el centrado de [MQR, (3.1)](https://arxiv.org/pdf/1701.00018v3#page=13). Cada paso de espacio $\varepsilon/2$ aporta varianza $\varepsilon$. Donsker en ambas ramas independientes da $B_\varepsilon\Rightarrow\beta$ localmente. Para $0<\varepsilon\le1$, la desigualdad maximal cuadrática aplicada a lo sumo a $\lceil 2^{j+2}/\varepsilon\rceil$ pasos por rama da
$$
\mathbb P\!\left(\sup_{|x|\ge2^J}|B_\varepsilon(x)|/(1+|x|)>\eta\right)
\le C\eta^{-2}\sum_{j\ge J}(2^j+\varepsilon)2^{-2j}
\le C'\eta^{-2}2^{-J}.
$$
La misma cota vale para el límite. Para cada $\varepsilon$ se deduce sublinealidad casi segura por intersección numerable en $\eta$. Multiplicando por un corte continuo que vale uno hasta $2^J$ y cero fuera de $2^{J+1}$, la convergencia compacta implica la de los perfiles cortados en $\|\cdot\|_*$. La cota de cola elimina el corte al probar contra funciones acotadas Lipschitz. Así $B_\varepsilon\Rightarrow\beta$ en el espacio polaco $\mathcal C_*$ de 72 L60–65.

Realícese la convergencia casi segura en ese espacio por Skorokhod sobre cualquier sucesión, agregando relojes independientes. Para cada realización convergente $b_\varepsilon\to b$ hay una mayorante $A(1+|x|)$ común y convergencia uniforme en cada compacto. Los hipógrafos restringidos convergen en la distancia de Hausdorff, incluso con la métrica vertical de [MQR §3.1](https://arxiv.org/pdf/1701.00018v3#page=14), pues se comparan las secciones a una misma abscisa usando $|e^{b_\varepsilon(x)}-e^{b(x)}|$. En esa página las inclusiones impresas para la vecindad de radio $\delta$ están invertidas. Leídas literalmente fallan hasta para dos copias del perfil cero. El texto identifica expresamente la distancia de Hausdorff y da además la caracterización secuencial, que aquí se satisface con recuperación en la misma abscisa. En [MQR §3.2](https://arxiv.org/pdf/1701.00018v3#page=15) se usa también una versión escalonada semicontinua superior. En cada celda las dos alturas vecinas difieren en $\sqrt\varepsilon$, de modo que esa elección y la lineal tienen error uniforme a lo sumo $\sqrt\varepsilon$ tanto al inicio como al final.

[MQR 3.8](https://arxiv.org/pdf/1701.00018v3#page=19) y [definición 3.12](https://arxiv.org/pdf/1701.00018v3#page=20) dan directamente distribuciones finitas a tiempo positivo para cada sucesión determinista de entradas que converge así. La ley obtenida coincide con la de $R_t b$ por [DZ (6)](https://arxiv.org/pdf/2412.13032v3#page=4) y [§2.1](https://arxiv.org/pdf/2412.13032v3#page=12), que identifica las transiciones de MQR sobre datos de crecimiento a lo sumo lineal. Como contraste primario, en [NQR (4.2) y corolario 4.2](https://arxiv.org/pdf/2002.02922v3#page=8) se resta la parábola de la hoja corregida. Si se siguen literalmente sus variables obteniendo la traspuesta, $Jb(x)=b(-x)$ y las simetrías 1 y 3 del lema 10.2 de DOV dan $R_t^\top b\overset d=J R_t(Jb)$. Aplicar la identidad a $Jb$ y reflejar el resultado mediante [MQR 4.5(v)](https://arxiv.org/pdf/1701.00018v3#page=23) da el orden de DZ.

Para un test continuo acotado de una lista de entrada y una lista de salida, la lista de entrada es determinista dada la realización anterior. El producto de su masa puntual y la ley condicional de la lista de salida converge débilmente para esa realización. La convergencia dominada después de condicionar identifica la ley conjunta límite con $\beta$ y $R_t\beta$ construidos con los factores $\beta,R$ independientes. Incluyendo el cero entre las observaciones finales resulta
$$
(B_\varepsilon,D_\varepsilon,X_\varepsilon)\Longrightarrow
(\beta,\gamma,X),\qquad X=(R_t\beta)(0),\qquad \gamma=R_t\beta-X
$$
en listas finitas. Ello basta para pasar (1) y luego determinar la ley en $C_{\rm loc}^2\times\mathbb R$ por las evaluaciones racionales de los perfiles continuos. El original V287 L26–30 usa 3.13 y un argumento adicional de ajuste. La convergencia en hipógrafos por sí sola admite una depresión triangular de profundidad uno en cero y ancho tendiente a cero. La versión de 73 evita evaluar directamente ese límite.

### 3.3. Sustitución directa de 73 L26

Hay una vía más corta para obtener la ley conjunta, con el mismo TASEP y sin pasar por la identificación de convenciones de NQR. Tras la representación en $\mathcal C_*$, aplicar [DZ §7, (39)](https://arxiv.org/pdf/2412.13032v3#page=36) y [teorema 7.4](https://arxiv.org/pdf/2412.13032v3#page=38) a cada sucesión determinista realizada. Se elige $p(1)=1$, $p(-1)=0$, acoplamiento básico $(a_\varepsilon,b_\varepsilon)=(1,1)$, una entrada y el conjunto de tiempos $\{t\}$. Ambos productos con $\sqrt\varepsilon$ tienden a cero. La regla en alturas se obtiene de $\Delta H(i)=2\eta(i-1)-1$ de §7. La descripción verbal de máximos y mínimos de p. 2 tiene los signos intercambiados, por lo que uso la dinámica de partículas de §7, compatible con MQR (2.1).

La función $b_\varepsilon$ tiene malla $\varepsilon/2$, pendientes $\pm2\varepsilon^{-1/2}$ y ancla cero en $2\sqrt\varepsilon\,\mathbb Z$. Pertenece a $\mathrm{SRW}_\varepsilon$ de p. 36. El límite pertenece a $UC$ y es finito. Para la métrica de [DZ §2.1](https://arxiv.org/pdf/2412.13032v3#page=11) las secciones verticales transformadas son intervalos de extremo inferior común $-e^{-|x|}$ y extremo superior $e^{-|x|}\phi(b(x))$, donde $\phi(v)=v/(1+|v|)$ es 1-Lipschitz. Por eso
$$
d_{H,\rm loc}(b_\varepsilon,b)\le
\sup_x e^{-|x|}|b_\varepsilon(x)-b(x)|\le\|b_\varepsilon-b\|_* .
$$
Existe la cota lineal común exigida por 7.4. Si se desea una familia definida para todo $\varepsilon>0$, basta probar (1) en el límite por $\varepsilon_n=1/n$. Para $1/(n+1)<\varepsilon\le1/n$ extender por $\sqrt{n\varepsilon}\,b_{1/n}(x/(n\varepsilon))$. Es el mismo paseo con la nueva escala y conserva una envolvente lineal común porque $n\varepsilon>1/2$. Para $\varepsilon>1$ sirve un paseo alternado anclado en cero, de Lipschitz a lo sumo 2 en esa escala.

El centro de (39) es $2\sqrt\varepsilon\lfloor\varepsilon^{-3/2}t/2\rfloor$, cuya diferencia con $t/\varepsilon$ es menor que $2\sqrt\varepsilon$. La conclusión de 7.4 da por tanto $Y_\varepsilon\Rightarrow b\diamond\mathcal L_{0,t}=R_t b$ en $C_{\rm loc}$. Integrar los tests acotados continuos como en §3.2 da convergencia conjunta en $C_{\rm loc}^2$, suficiente para restar el valor en cero con una aplicación continua. Éste es un uso de un teorema sobre TASEP con una entrada dada. No requiere convergencia previa de OSBD.

## 4. El adjunto con nivel global y la respuesta a la deriva

De (1) y cualquiera de los dos pasos al límite,
$$
(\beta,\gamma,X)\overset d=(-\gamma,-\beta,X).
\tag{2}
$$
En particular $\gamma$ tiene la ley de $\beta$. La ley de ambos incrementos por separado sería insuficiente para (2). Por ejemplo, para $\beta,\gamma$ brownianos independientes y $X=\beta(1)$ se tendría $\mathbb E[X\beta(1)]=2$ pero $\mathbb E[-X\gamma(1)]=0$. El argumento de 73 conserva el desplazamiento junto con ambos perfiles.

Sea $\Psi\ge0$ boreliano sobre pares de perfiles continuos. Tonelli, (2) y la traslación $w=z+X$ para cada realización dan
$$
\begin{aligned}
\int\mu(dh)\,\mathbb E\Psi(h,R_t h)
 &=\mathbb E\int dz\,\Psi(z+\beta,z+X+\gamma)\\
 &=\mathbb E\int dz\,\Psi(z-\gamma,z+X-\beta)\\
 &=\int dw\,\mathbb E\Psi(w-R_t\beta,w-\beta).
\end{aligned}
$$
La última expresión usa exactamente la medida $dw\,d\mathbb P_\beta\,d\mathbb P_R$, porque la traslación actuó sobre toda la recta en cada fibra. Bajo esa medida $k=w-\beta$ tiene medida $\mu$ en producto con la ley de $R$ y $w-R_t\beta=-R_t(-k)$. Es (Adj). Recíprocamente (Adj) implica (2) tomando como test el indicador $h(0)\in[0,1)$ por una función boreliana acotada no negativa de $(h-h(0),k-k(0),k(0)-h(0))$. En la inversión el intervalo vertical se traslada y conserva longitud uno.

**Dos controles de borde.** Una restricción previa de ambos niveles de integración al mismo intervalo no es transportada en general. Ya la traslación determinista $h\mapsto h+c$, $0<c<M$, verifica (Adj) para la medida completa y falla con $|h(0)|\le M$ a izquierda y $|k(0)|\le M$ a derecha, usando $\Psi(h,k)=\mathbf1_{\{h(0)> M-c/2\}}$. Además, para las barreras efectivas de 72 L12–29 el orden produce $k(y)\ge F(x)+R_t(y;x)$ para todo par, es decir $k\ge R_t^\top F$. Con los tramos adyacentes de duración $d$ se compone primero la traspuesta del tramo final. La identidad vale también si una barrera es una lista de espigas por duración exterior cero. En la prueba escrita los recortes se hacen después de esta transformación.

Por §2, $m_t=\mathbb E(R_t\beta)(0)$ es finita. Al componer una losa de duración $s$ y otra de duración $t$, se suma a la altura de la primera en cero la salida en cero de la segunda desde el primer perfil reanclado. El perfil reanclado es browniano por (2) e independiente de toda la segunda losa. Se deduce $m_{s+t}=m_s+m_t$. Por escala simultánea de entrada y núcleo, $m_t=t^{1/3}m_1$. Ya $s=t=1$ obliga $m_1=0$. Con $K(x)=R_1(x;0)+x^2$,
$$
(R_1(\beta+2u\,\mathrm{id}))(0)
=u^2+\beta(u)+\sup_z\{\beta(u+z)-\beta(u)+K(u+z)-z^2\}.
$$
La estacionariedad de los incrementos y de $K$, con independencia entre ambos procesos, identifica la ley del supremo con la de $(R_1\beta)(0)$. No se separa probabilísticamente el supremo de $\beta(u)$. La media es $u^2$, y por escala vale (Est) en todas las duraciones normalizadas, en particular para $0<t\le1$, $|u|\le1$. Con la cota en cero y los incrementos brownianos se obtiene (Salida) de 70 L55–60. Si se usa el §7, la sola marginal browniana para empezar este cálculo se obtiene también de [MQR 4.5(ii)](https://arxiv.org/pdf/1701.00018v3#page=23) y la representación de §3.2.

## 5. Tubos para la referencia

La tercera hipótesis de 70 L27–32 exige una familia conjunta en cada lista finita determinista, independiente del browniano entero, con independencia **entre grupos** separados por más de $2D$. El error es por destino, uniforme en la lista. Coincidir sólo en ley o a distancia pequeña de la corriente verdadera sería insuficiente para el test boreliano de 70 L95–110.

Por escala basta la losa de 0 a 1. Rehice 75 L5–44. Para $D\ge4$, $I_y=[y-D/4,y+D/4]$, $E_y=\{z:D\le|z-y|\le D+1\}$ y $\eta=2^{-m}$, el máximo $U_m$ del módulo en la diagonal $z\in E_y$ sobre las $2^m$ losas diádicas de duración $\eta$ satisface
$$
\mathbb E U_m^p\le C_p\,2^m\eta^{-2/3}\eta^{p/3}
=C_p2^{-m(p-5)/3}.
$$
Se cubren dos intervalos de largo uno en la diagonal. No se paga el cuadrado del número de cajas. Por Minkowski, $S=\sum U_m$ tiene todos los momentos tomando $p>5$ arbitrario. Mantener la posición en la descomposición diádica de $[0,u]$ y $[u,1]$, con a lo sumo un tramo por escala en cada una, da cota inferior $-S$ en ambos tramos positivos. Primero para $u$ diádico, luego por continuidad, sin evaluar la diagonal temporal en duración cero. Así, de los dos premios que pasan por $(z,u)$ cada uno se puede mayorar por el extendido a duración dos más $S$.

Si $V$ es el máximo absoluto de los residuos parabólicos de esos dos premios extendidos y los tres premios fijos restados en 75 L9–10, entonces $\mathbb E V^p\le C_p(1+D)$. Basta cubrir $I_y$ en una coordenada y dos intervalos unitarios o una diagonal en la otra. El funcional de cinco premios queda acotado por
$$
5V+2S-\left(\frac{(z-x)^2+(z-y)^2}{2}-(x-y)^2\right)
\le 5V+2S-\frac{23}{32}D^2.
$$
La constante es $(9/16+1)/2-1/16$. La probabilidad de no negatividad es $\le C_p(1+D)D^{-2p}$, suficiente para todo orden requerido.

[DOV 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) y [(112), 11.1](https://arxiv.org/pdf/1812.00309v7#page=60) usan la posición $s+2xn^{-1/3}$ y fila $-\lfloor ns\rfloor$. En una fila $i$ a posición $a$, el par $u=-i/n,\ z=(i+na)/(2n^{2/3})$ devuelve $(a,i)$ exactamente. Se incluyen los tramos horizontales y las filas intermedias de cada salto, de cobro cero. Entre filas sucesivas $z$ varía en $1/(2n^{2/3})$. Toda salida desde un origen en $I_y$ cruza $E_y$ para $n$ grande. Los incrementos brownianos sobre una fila se suman al cortar en ella. También se suman los centrados $2\sqrt n(t-s)+2(y-x)n^{1/6}$. Prolongar a tiempos $-1$ y 2 por óptimos desde y hacia los puntos diagonales respectivos fuerza la no negatividad del funcional discreto. Las duraciones de sus cinco pares son al menos uno y a lo sumo dos, por lo que el acceso es simultáneo para $D,y$ fijos y $n$ grande. Un error uniforme $\epsilon$ de los premios implica que el funcional límite es $\ge-5\epsilon$ en el acoplamiento de DOV. Primero $n\to\infty$, después $\epsilon\downarrow0$. La cota de salida obtenida es para el límite superior, uniforme en $y$ tras ese paso.

Para cada destino retener de cada fila $0,\ldots,-n$ los incrementos en el intervalo determinista $|z-y|\le D$, completar con incrementos privados independientes e integrar desde cero. Los dos bordes son filas enteras del nuevo ambiente al prolongarlo. Si dos grupos distan más de $2D$, los intervalos retenidos son disjuntos entre grupos, lo que da la independencia conjunta de las copias. El criterio anterior se aplica marginalmente a la copia y al original. Con error de límite superior $\le C_jD^{-j}$ por destino, ambos máximos se calculan con los incrementos retenidos para **todos** los orígenes en $I_y$. Las secciones coinciden exactamente en ese caso.

En una red numerable densa, aumentada con las secciones de la lista, hay ajuste conjunto por ajuste marginal y finitud de la familia. Asignar valores auxiliares donde aún no hay acceso es inocuo a cada coordenada fija. La igualdad de todas las coordenadas de una sección en $I_y$ es cerrada. Portmanteau conserva la cota **inferior** de probabilidad de igualdad. Las leyes marginales continuas permiten extender las redes y la independencia de grupos pasa por las leyes producto. Se toma todo esto independiente de $\beta$. Calcular la corriente de la copia usando sólo $I_y$, restando $\beta(y)$ y truncando a $[-D,D]$, cumple (Tubos) por §2 y el evento de igualdad. Para $D$ acotado bastan auxiliares constantes. Ninguna suma en el tamaño de la lista entra en la cota individual.

En V287 L63–65 y N009 la alternativa con óptimas extremas también funciona si se usa de [DOV 1.7](https://arxiv.org/pdf/1812.00309v7#page=8) sólo la unicidad y el módulo canónico. Su fórmula impresa para extremos arbitrarios intercambia los tiempos, lo cual ya es visible en $r=0$ para $x\ne y$. Para duración uno la cizalla corrige cada incremento por $2c\,\Delta x+c^2\Delta t$, cuya suma depende sólo de los extremos, de modo que la fluctuación respecto de la recta tiene la ley canónica. [DOV 13.5](https://arxiv.org/pdf/1812.00309v7#page=73) se usa tras extraer convergencia casi segura en compactos en 11.1. Las filas intermedias quedan entre los dos valores laterales, incluyendo los extremos dados. La mediana de tres listas de tiempos de paso de fila es admisible, y ordenar simultáneamente las tres conserva la suma de premios porque conserva entradas y salidas como multiconjuntos por fila. Por optimalidad individual, las tres listas nuevas son óptimas. La mediana queda entre las dos extremas originales aun si éstas se cruzan. El argumento de 75 evita esta dependencia de la convergencia de geodésicas.

## 6. Aplicación de DZ y ley de una espiga

En 72 L80–87, supuesta (Transición) para cada soporte activo finito determinista y cada duración positiva, basta el [teorema 1.3 de DZ](https://arxiv.org/pdf/2412.13032v3#page=5). Su dominio $NW$ consta de perfiles con conjunto activo finito de racionales, alturas racionales allí y $-\infty$ fuera. El conjunto activo es no vacío por pertenencia a [$UC_0$ de (2)](https://arxiv.org/pdf/2412.13032v3#page=2). Para $s<t$ racionales,
$$
K_{s,t}f(y)=\max_{x\in\operatorname{supp}_{\rm act} f}\{f(x)+A(x,s;y,t)\},\qquad K_{s,s}f=f.
$$
Para duración positiva la salida es real continua, con cociente por $y^2$ tendiendo a $-1/(t-s)$ por (Global) y finitud de la lista. La aplicación a $UC$ es medible por convergencia compacta de continuas y la métrica de §3.3, cortando las colas en $2e^{-|y|}$. A duración cero es determinista. Se trabaja simultáneamente para la familia numerable de entradas y tiempos. Las cuatro condiciones se comprueban de la siguiente manera.

1. (Transición), estacionariedad temporal y [DZ (6)](https://arxiv.org/pdf/2412.13032v3#page=4) identifican para cada entrada la ley del perfil a un tiempo, incluida la identidad en duración cero.
2. Son operadores medibles de las respectivas restricciones. La independencia conjunta para interiores disjuntos cubre la requerida para intervalos cerrados disjuntos.
3. Para $s<r<t$ y $g\le K_{s,r}f$, la comparación puntual da $K_{r,t}g(y)\le\sup_z\{K_{s,r}f(z)+A(z,r;y,t)\}=K_{s,t}f(y)$ por composición. En $r=s$ basta el orden. La expresión intermedia usa el núcleo en todos los puntos sin exigir $K_{s,r}f\in NW$.
4. Para toda constante racional $c$, sumar $c$ conserva el dominio y pasa a través del máximo.

La conclusión (7) del teorema es simultánea. Las espigas de altura cero recuperan todas las cuádruplas racionales y la continuidad identifica la ley del campo completo. La marginal de una sola espiga en un tiempo no alcanzaría para el teorema 1.1 de DZ, que pide varios tiempos desde un mismo origen. El atajo de 1.3 es adecuado.

Para 76 L13–21, por [DOV 8.1](https://arxiv.org/pdf/1812.00309v7#page=40) y 10.1 la sección desde el origen a tiempo uno es la primera curva parabólica, que tras sumar $y^2$ es el proceso Airy 2 de [MQR (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26). [DOV 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) da la ley GUE de Tracy–Widom en cero. La continuidad de la distribución resulta de [TW (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7), usando continuidad local de la solución y su decaimiento en $+\infty$. En OSBD se necesita además el paso al campo y la estimación de acceso. Con $c=(k-1)/T$ se usa la igualdad exacta $Tv(r)-r(k-1)=TG(c)$, $c=v'(r)$ y $r=-G'(c)$. El premio crudo mantiene $-\infty$ en falta de acceso y $H^+$ vale cero allí. La equivalencia asintótica para estos dos convenios exige que el fallo tienda a cero, localmente uniforme si se varía la dirección.

## 7. Candidata independiente para deducir (Adj) de las otras hipótesis

**Alcance.** Sea $P$ un solo campo con las hipótesis de 70 L5–32, sin suponer (Adj). Para cada $T>0$ sea $\nu_T$ la medida del par $(h,P_T h)$ bajo $\mu(dh)$ y campo independiente. Propongo que $\nu_T$ es invariante bajo
$$
\theta(h,k)=(-k,-h).
\tag{3}
$$
Esto es (Adj) por la simetría de $\mu$. La prueba usa (Huecos) de 70 L86–110, el cálculo de contactos de 71 y el recorte exterior de 72. Ninguno de esos insumos necesita (Adj). El cambio central consiste en comparar las dos orientaciones de los historiales contra una misma ley construida con celdas independientes. Detallo la factorización, la elección del nivel, la regla adaptativa y la suma para que esta variante pueda revisarse por separado.

### 7.1. Una forma de (TV) con tres factores independientes

Sean $B$ un núcleo de losa normalizada de duración original $0<d\le1$, $Q\ge64$, $l=\sqrt Q$ y $D=l/8$. La letra $l$ aquí designa el largo corto llamado $L$ en 70 L114. Escribamos $h'=B\beta$ y $\widehat h=\beta+\widehat X$ en una lista completa de (Tubos). Para $a\le b$ y $\mathcal Y\subset[a,b]$ parte de la lista, con $a,b\in\mathcal Y$, definamos
$$
\begin{aligned}
\widehat U_r&=\widehat h(a)-\beta(a-r),&
\widehat V_r&=\beta(b+r)-\widehat h(b),\\
\widehat W&=(\widehat h(y)-\widehat h(a))_{y\in\mathcal Y},&
W_0&=(\beta(y)-\beta(a))_{y\in\mathcal Y}.
\end{aligned}
$$
Sea $Z$ de ley $h'(0)-\beta(-l)$ tomada en un experimento nuevo y sea $\rho_Q=\operatorname{Ley}(Z)*N(0,2(Q-l))$. Es una probabilidad auténtica para cada $Q$. Denotemos por $\check\rho_Q$ su reflejo bajo $z\mapsto-z$. Afirmo que para cada $j>0$,
$$
d_{\rm TV}\left(
 \operatorname{Ley}(\widehat U_Q,\widehat W,\widehat V_Q),
 \rho_Q\otimes \operatorname{Ley}(W_0)\otimes\check\rho_Q
\right)\le C_j(1+|\mathcal Y|)Q^{-j}.
\tag{4}
$$
Se usa la distancia por tests de módulo a lo sumo uno. Las constantes son uniformes en la losa, el largo $b-a$, la lista y los acoplamientos permitidos. Sirve también para $a=b$.

**Demostración.** Para cada grado total fijo $m$ y cada $k>0$, (Huecos) con la lista unitaria y $w=0$ da, coeficiente a coeficiente hasta grado $m$,
$$
\mathbb E e^{uZ}=\exp(lu^2+u^3/3)+O_{m,k}(l^{-k}).
$$
Para $Z'$ copia independiente, la fórmula de $-Z'$ lleva $-w^3/3$. Los coeficientes de cada factor crecen a lo sumo polinómicamente en $l$ a grado fijo. Multiplicando con un orden de error inicial mayor se ve que los momentos de $(Z,-Z')$ contra todo test acotado por uno de $W_0$ independiente de ambos coinciden con los de $(\widehat U_l,\widehat V_l)$ contra el mismo test de $\widehat W$, con error $\le C_{m,k}(1+|\mathcal Y|)l^{-k}$. En efecto, 70 L95–110 da el término común
$$
e^{l(u^2+w^2)+(u^3-w^3)/3}\,\mathbb E\phi(W_0).
$$
El reemplazo de las corrientes verdaderas en la lista central por las localizadas en la lista completa cuesta a lo sumo una potencia de $l$ por la raíz de $C_h|\mathcal Y|D^{-h}$ a cada grado, por Cauchy–Schwarz y coincidencia exacta de los tests en el evento bueno. Tomar $h$ suficientemente grande lo absorbe en el error anterior. Se usan sólo series formales. No se exige que la exponencial cúbica sea la función generadora de una probabilidad.

Las dos extensiones de $l$ a $Q$ son incrementos gaussianos independientes del centro localizado, pues éste usa sólo incrementos de $\beta$ en $[a-l,b+l]$ y auxiliares de la lista independientes de todo $\beta$. Con $g$ la densidad de $N(0,2(Q-l)I_2)$, se comparan dos convoluciones en los escalares, para $v=(\widehat U_l,\widehat V_l)$ y para $v=(Z,-Z')$. En ambas $\mathbb E|v|^m\le C_m l^{m/2}$ por (Recorte) y el truncamiento a $D$ en la excepción de (Tubos). El resto de Taylor a grado $m-1$ de $g(z-v)$ tiene norma $L^1(dz)\le C_m Q^{-m/2}|v|^m$. Cada término de grado $e<m$ integrado contra un test arbitrario de los tres datos deja un test del centro de norma $\le C_m Q^{-e/2}$ que multiplica el correspondiente monomio de $v$. Por los momentos anteriores, la diferencia total se acota por
$$
C_m Q^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
$$
Elegir $m\ge4j$, $k\ge2j$ da (4). La proyección permite omitir cualquiera de los escalares. La ley $\rho_Q$ puede incluso tomarse de un único núcleo fijo que cumpla las hipótesis, porque el término común de (Huecos) es universal.

### 7.2. Dos orientaciones, dos recortes y una ley de observaciones

Adoptar las escalas de 71 L3–13,
$$
\ell=d^{2/3},\quad q=\ell^{0.99},\quad Q=L=q/\ell,\quad
\alpha=q^{0.49},\quad M=L^2,\quad x_0=-q\lceil L/q\rceil .
$$
Sean $\nu_d^+=\nu_d$ y $\nu_d^-=\theta_\#\nu_d$. Llamemos $I,O$ a los dos perfiles en el orden en que se presentan al procedimiento. Para **cada** orientación restringir a $|I(x_0)|\le M$ y dividir por $2M$. Integrando primero el nivel absoluto, las dos probabilidades normalizadas se representan con $z_0$ uniforme en $[-M,M]$ independiente de $\beta,P$ y $Y=P_d\beta$ según
$$
\begin{array}{c|cc}
 & I(x) & O(x)\\ \hline
+ & z_0+\beta(x)-\beta(x_0) & z_0+Y(x)-\beta(x_0)\\
- & z_0-Y(x)+Y(x_0) & z_0-\beta(x)+Y(x_0).
\end{array}
\tag{5}
$$
En la segunda fila $z_0=-z-Y(x_0)$ a $\beta,P$ fijos. El recorte original de esa fila es $|(P_d h)(x_0)|\le M$. Usar $|h(x_0)|\le M$ en las dos muestras originales introduciría un sesgo. En (5), $O-I=Y-\beta$ en ambas filas y ambos perfiles tienen incrementos brownianos en ley por (Est). La segunda fila no exige construir la transición a partir de su primer perfil como un núcleo independiente.

En la malla de $N=O(\ell^{-1})$ celdas y $H=O(\ell^{-10.01})$ puntos de 71 L59, aplicar (Tubos) de una sola vez a toda la lista de centros $x/\ell$, con $D=\sqrt Q/8$. El acoplamiento del núcleo y los auxiliares se toma independiente de $\beta,z_0$. Usando el browniano $u\mapsto\beta(\ell u)/\sqrt\ell$, sustituir $Y(x)$ por $\beta(x)+\sqrt\ell\,\widehat X(x/\ell)$. En la segunda fila se sustituye también $Y(x_0)$ en **ambas** columnas de (5), manteniendo $I(x_0)=z_0$. El costo de cualquier cambio de historial es a lo sumo $C_jHD^{-j}$ por orientación.

Definir una ley auxiliar de historiales para el mismo procedimiento medible de 71 L61, iniciado en $I$ con valor $z_0$. Tras cada decisión, se dan datos nuevos independientes de todos los anteriores según las reglas siguientes.

* Si se lee una celda sin cambiar de perfil, se entregan los incrementos de un browniano de varianza 2 en la malla de esa celda.
* Si se salta de $I$ a $O$, se suma al último nivel $\sqrt\ell$ por una muestra de $\rho_Q$. Si se salta de $O$ a $I$, se usa $\sqrt\ell$ por una muestra de $\check\rho_Q$.
* Si se detiene la lectura se termina el historial.

Esta ley define las observaciones efectivamente solicitadas. No se necesita que defina dos perfiles completos consistentes con todas las decisiones contrafácticas.

### 7.3. Comparación adaptativa con la ley auxiliar

En cada fila de (5) agrupamos las observaciones relativas al perfil que usa $Y$, llamado aquí perfil de salida original aun si aparece negado en la primera columna. El otro perfil tiene incrementos de $\beta$ o $-\beta$ y lo llamaremos perfil de entrada original. En la fila $+$ se empieza en la entrada original. En la fila $-$ se empieza en la salida original negada.

Para un tramo que visita la salida original desde $a_0$ hasta $b_0$, los dos saltos eventuales y los datos internos relativos son, en unidades $\sqrt\ell$, con $a=a_0/\ell$, $b=b_0/\ell$,
$$
\begin{array}{c|ccc}
 &\text{entrada original a salida original}&
   \text{dentro de la salida original}&
   \text{salida original a entrada original}\\ \hline
+ &\widehat U_Q&\widehat W&\widehat V_Q\\
- &-\widehat U_Q&-\widehat W&-\widehat V_Q .
\end{array}
$$
En la fila $+$ los dos saltos van respectivamente de $I$ a $O$ y de $O$ a $I$. En la fila $-$ van de $O$ a $I$ y de $I$ a $O$. Por (4) y la simetría de $W_0$ se obtienen exactamente los signos de las leyes auxiliares en los dos casos. Si el tramo es inicial en la fila $-$ se omite el salto de llegada y se comienza con $z_0$. Si se detiene el procedimiento en la salida original se omite el último salto. Son proyecciones de (4), que permite prolongar ficticiamente el browniano fuera del dominio observado. En particular se admite un único vértice $a_0=b_0$ y cambio inmediato de vuelta.

Queda justificar el costo cuando los extremos se eligen según lo observado. Para un inicio y final deterministas, el tramo usa sólo incrementos en $[a_0-q,b_0+q]$ y auxiliares de centros en $[a_0,b_0]$. Un prefijo que llega a iniciar ese tramo usa, además de $z_0$, sólo incrementos hasta $a_0-q$ y auxiliares de centros a lo sumo $a_0-2q$. Después del regreso los incrementos nuevos comienzan en $b_0+q$ y los nuevos centros de salida original son al menos $b_0+2q$. No se vuelve a consultar el desplazamiento absoluto $Y(x_0)$ de (5). Cada nivel posterior se reconstruye sumando los incrementos y cruces al valor ya observado. Los tres grupos son independientes a posiciones fijas por (Tubos), $2\ell D<2q$, y por disjunción de interiores de los incrementos. Para el primer tramo de la fila $-$ el prefijo se reduce a $z_0$.

Formalmente, desde un historial fijo previo al tramo y para cada final posible, se restringe la ley conjunta del tramo por el indicador de que las decisiones internas conducen a ese final y al tipo de terminación indicado. El indicador se reconstruye de los datos hasta ese final, sin consultar un salto de regreso aún no decidido. El costo en variación de las dos medidas así restringidas y transportadas al espacio de historiales es a lo sumo el de (4). No se divide por la masa de la restricción. Para la ley localizada, la suma sobre los finales es un núcleo de probabilidad para cada prefijo fijado, pues las proyecciones de todos esos tramos provienen de la misma lista completa. Para la auxiliar se puede igualmente sortear de antemano una familia independiente de datos por celda y decisión. Cada itinerario fijo tiene en la ley verdadera localizada la ley producto de los tramos y de las lecturas en la entrada original, restringida por sus decisiones, por la independencia que se acaba de verificar. De ahí que concatenar estos núcleos reproduzca la ley del historial. En la ley auxiliar, cualquiera de las dos agrupaciones reproduce las mismas reglas por celda, ya que los incrementos brownianos de las celdas interiores son independientes entre sí y de los saltos.

Hay a lo sumo $2(N+1)$ elecciones de final y tipo de terminación por inicio, y $N+1$ pasos agrupados al completar con pasos inertes. La contracción de la variación por núcleos de probabilidad y la suma telescópica de los cambios de núcleo dan por orientación una distancia a la ley auxiliar a lo sumo
$$
C_j\{HD^{-j}+(N+1)^2(1+H)Q^{-j}\}.
\tag{6}
$$
La desigualdad triangular compara las dos orientaciones aunque usen agrupaciones distintas. En particular $j=4000$ da $O(\ell^4)$ pues $D^{-j}=8^j\ell^{0.005j}$ y $Q^{-j}=\ell^{0.01j}$. La estimación es uniforme en los parámetros externos de una misma regla medible de lectura.

### 7.4. Barreras en orientaciones opuestas

Sea $K_{d,M}^{\pm}(F,G)$ la masa bajo $\nu_d^\pm$ de $I\ge F,\ O\le G,\ |I(x_0)|\le M$. Para las formas y las cuatro traslaciones independientes de 71 L15–28 se obtiene
$$
\mathbb E_*|K_{d,M}^{+}(F,G)-K_{d,M}^{-}(F,G)|\le C d^{6/5}.
\tag{7}
$$
Explico la transferencia de 71 L30–55 y 80–112, en especial lo que allí depende de identificar el primer perfil como entrada. Volvemos a las parejas verdaderas de (5). En cada una, los dos perfiles por separado tienen incrementos brownianos de varianza 2 por unidad y el módulo de su diferencia en cualquier vértice tiene norma $p$ a lo sumo $C_p\sqrt\ell$. Por las cotas de máximo browniano y Markov a orden arbitrario, salvo una probabilidad menor que toda potencia de $\ell$, ambos perfiles conjuntamente oscilan a lo sumo $\alpha$ sobre cada par de celdas consecutivas y por separado a lo sumo $\ell^3$ sobre cada subintervalo de malla. Se usan $\alpha/\sqrt q=q^{-0.01}$, $\alpha/\sqrt\ell=\ell^{-0.0149}$ y paso de malla a lo sumo $\ell^{10}$. Las uniones son sobre listas deterministas polinómicas.

Para las formas $F=f(\cdot-a)+u$, $G=g(\cdot-b)+v$, la prueba de malla con supremos de $F$ e ínfimos de $G$ en subintervalos cerrados y valores de perfil en el extremo izquierdo cambia en $\le\ell^3$ cada uno de los **dos** umbrales globales de $u,v$ en el evento bueno. Integrar en los dos desplazamientos verticales cuesta $C\ell^3$ más la excepción. Usar la regla de 71 L86–92 en el par presentado $(I,O)$. En un extremo de celda con nivel observado $z_j$ se declara segura la prueba inferior si $z_j>\sup F+2\alpha$ en la celda y la superior si $z_j<\inf G-2\alpha$. Si es segura la del otro perfil en la siguiente celda, se lee el actual y se verifica su prueba aquí. Si falla esa seguridad, sólo se permite saltar y cambiar de perfil cuando es segura la prueba del actual en las dos celdas. El otro perfil en la celda presente ya está certificado por la decisión anterior, inicialmente por vacío. Las oscilaciones garantizan todas las certificaciones. Cualquier aceptación implica las restricciones de malla.

Para un rechazo pese a la verdad de las pruebas continuas y discretas en el evento bueno, falla una seguridad de cada tipo para $J=[x,x+2q]$, $x=x_j$. Con $S=\sup_J f(\cdot-a)$ y $B_0=\inf_J g(\cdot-b)$, ambos finitos, se tiene
$$
B_0+v-2\alpha\le z_j\le S+u+2\alpha,\qquad |I(x)-z_j|\le\alpha .
$$
Evaluando las pruebas en los puntos extremos de las barreras y usando las oscilaciones resulta
$$
\begin{aligned}
I(x)-S-3\alpha&\le u\le I(x)-S+\alpha,\\
I(x)-B_0-\alpha&\le v\le I(x)-B_0+3\alpha.
\end{aligned}
$$
Por $I\ge F$ e $I\le G+\alpha$ en los soportes respectivos, para todo $y$ se requieren además
$$
 f(y-a)-S-4\alpha\le I(y)-I(x)
 \le g(y-b)-B_0+4\alpha.
$$
Estas condiciones sólo usan incrementos de $I$ y los dos desplazamientos horizontales. En la fila $-$ de (5) la ley de esos incrementos es browniana y sigue independiente de los desplazamientos y formas. Por tanto (Opuestos) de 71 L51–55 es aplicable sin condicionar en el historial ni en el segundo perfil.

Para recordar la cota, al trasladar la primera desigualdad al sistema de $f$, la oscilación browniana en un intervalo de largo $2q$ desde su extremo fijo excede $\alpha$ con probabilidad menor que toda potencia de $\ell$. Fuera de esa excepción el intervalo toca un punto de $f$ menos el browniano a distancia vertical $\le5\alpha$ del máximo. En una celda de longitud $\alpha^2$ elevar esa diferencia en $6\alpha$ con rampas lineales en las dos vecinas obliga al nuevo máximo a caer en la terna si la celda contenía tal punto. La traslación del browniano, reanclada en cero, tiene energía 72 y densidad de norma $p$ igual a $e^{18(p-1)}$ por la fórmula gaussiana en los dos incrementos de las rampas. Hölder y el solapamiento acotado de las ternas dan un número medio de celdas tocables a lo sumo $C_p(1+L/\alpha^2)^{1/p}$. Cada una cuesta longitud $\le\alpha^2+2q$ al integrar la traslación. Lo mismo vale con signos cambiados para la otra condición. Para $a,b$ fijos las dos condiciones son de monotonía opuesta en los incrementos independientes orientados hacia afuera de $x$, por lo que su probabilidad conjunta es a lo sumo el producto. Para pasar de listas finitas a todos los puntos se toman maximizadores deterministas de las dos barreras en intervalos cerrados de mallas refinadas y se usa continuidad del browniano. Integrando $a,b$ independientemente se obtiene $C_p\alpha^4(1+L/\alpha^2)^{2/p}$.

Los dos intervalos verticales añaden un factor $C\alpha^2$ a esta cota por celda. Aplicando (6) a la regla común, sumando en los $N$ extremos fijos, restituyendo la masa $2M$ y poniendo $p=100$ se obtiene
$$
C M\{\ell^3+\ell^4+N\alpha^6(1+L/\alpha^2)^{2/p}\}.
$$
El último exponente es $6(0.4851)-1-0.02-0.02(0.01+0.9702)=1.870996>9/5$. Como $\ell^{9/5}=d^{6/5}$, resulta (7). Las dos formas pueden ser aleatorias conjuntamente, independientes de la pareja, de su localización y de las cuatro traslaciones, mediante condicionamiento. La constante no depende de los niveles de las barreras.

### 7.5. Telescopio sin usar (Adj)

Sea $K_T(P;f,g)=\nu_T\{I\ge f,\ O\le g\}$ para $f,-g$ de soporte activo finito no vacío con niveles reales. Sean $P^{(1)},P^{(2)}$ dos copias independientes del campo. Definamos
$$
J(s)=\mathbb E\mu\{h\ge(P_s^{(1)})^\top f,\,
                    h\le-(P_{T-s}^{(2)})^\top(-g)\},\qquad 0\le s\le T .
$$
Usar las identidades a duración cero. Para $s\le T-d$ pongamos $F=(P_s^{(1)})^\top f,\ G=-(P_{T-s-d}^{(2)})^\top(-g)$ y usemos una losa central $P_d$ independiente de las dos formas. Si $K_d^\pm$ indica la masa como en §7.4 sin recorte vertical, entonces
$$
\begin{aligned}
J(0)&=K_T(P;f,g),& J(T)&=K_T(P;-g,-f),\\
J(s)&=\mathbb E K_d^+(F,G),&
J(s+d)&=\mathbb E K_d^-(F,G).
\end{aligned}
\tag{8}
$$
En efecto, la traspuesta de una composición actúa primero con el tramo final. Extraer la losa inicial de la segunda copia da $h\ge F,\ P_d h\le G$. Extraerla de la primera da $h\ge P_d^\top F,\ h\le G$. Esta última pareja de condiciones es equivalente, al escribir $h=-k$, a $-P_d k\ge F,\ -k\le G$. La simetría de $\mu$ basta. El mismo cálculo en $s=T$ da el segundo extremo. Se usaron composición, traslación temporal e independencia de los intervalos adyacentes. Las afirmaciones son de esperanzas, sin elegir una misma losa para todos los pasos.

Trasladar $f,g$ por los cuatro parámetros independientes de 71 para formar $J_*$. Por estacionariedad espacial, conmutación con constantes e independencia de las dos copias exteriores, para cada elección fija de parámetros las formas trasladadas tienen la ley de $F(\cdot-a)+u,\ G(\cdot-b)+v$. En (8) se pueden sortear las traslaciones después de las formas. Cortar las formas a $[-L/2,L/2]$ **antes** de trasladarlas. Las cotas de 72 L33–43 valen para las dos orientaciones. En detalle, por (Global) se tiene para las formas trasladadas
$$
F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2,
$$
y cada una de $F_*,-G_*$ tiene un punto preservado en un compacto fijo con valor al menos $-Z$, por el competidor diagonal de una espiga. Se incluyen las duraciones exteriores cero. En la fila $+$, con $h=z+\beta$, los perfiles son $z+\beta,z+Y$ y en la fila $-$ son $-z-Y,-z-\beta$. Las dos pruebas en aquellos puntos obligan en ambas filas a $|z|\le Z$ por (Salida) y la cota browniana, aumentando $Z$ sin hacerlo depender de $z$. Lo mismo sin losa central da finitud de $J(s)$.

Si la suma de controles es $\le L^{1/2}$, fuera del recorte domina la parábola de las barreras sobre $CL^{1/2}(1+|x|)^{3/4}$ y $|I(x_0)|\le C L^{5/4}<M$, también para $I=-z-Y$. En la excepción se pierde a lo sumo $2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]\le 2\mathbb E[Z^m]\ell^{(m-1)/200}$ por término, para $m>1$ arbitrario. Cada momento es uniforme en las duraciones individuales, incluso las de los pasos extremos. Por Jensen sobre las formas exteriores y (7) se sigue
$$
\sup_{0\le s\le T-d}\mathbb E_*|J_*(s)-J_*(s+d)|\le C_{T,f,g,*}d^{6/5}.
$$
Sumar para $d=T/n$, $n$ suficientemente grande, da $C_{T,f,g,*}T d^{1/5}$ para la diferencia media absoluta de los extremos. Los extremos son independientes de $n$. En ambos, integrar primero el nivel vertical da la esperanza de la longitud positiva entre los dos umbrales de las listas finitas. Son funciones continuas de los desplazamientos por continuidad de los perfiles y dominación integrable en compactos. Tomando los cuatro intervalos con cero interior obtenemos
$$
K_T(P;f,g)=K_T(P;-g,-f).
\tag{9}
$$

Esta igualdad da (3) en las intersecciones finitas de restricciones racionales inferiores para $I$ y superiores para $O$, con al menos una de cada signo. Para pasar a todos los borelianos, restringir a $\{I(0)\ge-n,\ O(0)\le n\}$. Ambas medidas son finitas allí por la fórmula de longitud, el conjunto es invariante por $\theta$ y las intersecciones con él forman una clase estable por intersección que genera la traza. La unicidad de medidas finitas y la unión creciente en $n$ dan $\nu_T=\theta_\#\nu_T$. La igualdad de integrales para todo test no negativo es exactamente (Adj), con la altura completa.

**Dependencias y estado.** La candidata usa L00–L05 para (4), reemplaza L06 por (4) y L09 por (6), conserva L07–L08 y el mecanismo de L10–L12 en (7), y sustituye L13 por (8) antes de sumar como L14. El uso de (Est) es previo a esta ruta. No se introduce R04 al empezar. Con dos campos distintos puede tomarse $P^{(1)}=R$, $P^{(2)}=A$ en (8) y la misma $\rho_Q$ en (4). Resulta $K_T(A;f,g)=K_T(R;-g,-f)$ y (9) para $R$ recupera la igualdad usual. Para incorporar esta variante conviene una revisión adversarial de (4), de la primera excursión en la fila $-$ de (5), de la compatibilidad de los núcleos en (6) y del recorte de salida en (8). Hasta entonces la ruta de 73 verificada en §§2–4 sigue disponible por separado.
