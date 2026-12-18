# Revisión independiente de [361] · Descuento cuadrático y lineal de todos los tramos

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [361, §§1–4](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md), SHA-256 d9cb2f87a2dffe7786f8eee4c46d64dd2919d7a8c914bfa6449bce21da7c10a8. Respecto de la versión 8eb971c710328258 se precisaron la referencia directa en §1 y el paso a los extremos en §3. Cotejé ambas modificaciones y reconstruí la huella anterior. Considero demostrado (1) con ambos pesos y con el descuento por oscilación de cada trayectoria. No queda una objeción matemática pendiente.

Para cada $0<c\le c_0<1$, $K\ge1$ y traslación deterministas hay un control medible de los relojes, con todas las normas fijas uniformes en esos parámetros. El mismo control sirve para todas las filas, épocas y trayectorias del marco, incluso escogidas con el ambiente. La uniformidad en ley al variar el marco o el precio no supone un supremo realizado en el continuo de esos parámetros. El premio es el crudo con $-\infty$ sin acceso.

## 1. Versiones y dependencia interior

Las demás huellas son prefijos SHA-256. Para la rama del eje usé [208, (3)–(5)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd, [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) 87629ecc0263d104, [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md) 3d1fa026e6cc9e0e, [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) 4357eff51d482a00, [286, §§2–4](286_cotas_simultaneas_de_tramos_con_reloj_variable.md) e6572efdd3fd8256 y [325, (3)–(4) y §5](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f. En particular el supremo temporal de [286, §2] usa [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md) 5fa9c61ca189ef26 en tiempo físico antes de dividir por la altura.

Contrasté [360, §2](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) b4cedc222cc6b988 en sólo lectura con estas fuentes interiores.

* [01, líneas 5–22](../../avances/auditoria_kpz/prueba/01_modelo.md) 93ea5f5cd5d0db5a, [03, líneas 12–28](../../avances/auditoria_kpz/prueba/03_equilibrio.md) cf6eb30e13fe82ad y [06, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md) 965f6e6cf985d751 dan camino, ley ordinaria y correspondencia $r=(v')^{-1}(c)$.
* [55, líneas 41–83](../../avances/auditoria_kpz/prueba/55_cocientes.md) a8f92a16dba8caee y [61, líneas 5–27](../../avances/auditoria_kpz/prueba/61_conversion.md) 82b19268d9721929 dan curvatura clásica y las cotas de dos puntos en una misma evolución de equilibrio. El [dictamen interior, §§1 y 3](../../avances/auditoria_kpz/DICTAMEN.md) d85706f6ab605333 y [el inventario de implicaciones](../../avances/auditoria_kpz/DEPENDENCIAS.md) 219169a49683d39a, J63–64 y U01–02, registran estas entradas como verificadas internamente.
* [60, líneas 22–79](../../avances/auditoria_kpz/prueba/60_compacidad.md) 8d40c343c8410f87 corresponde a K01–03 del mismo inventario, como ahora dice [361]. La [lectura histórica de compacidad, Parte I](../../avances/auditoria_kpz/lecturas/compacidad.md) 61580b5457ffcc7d trata otra ruta. Aquí se verificó directamente el cambio de pendiente en las cajas. La hipótesis de 60 para la caja de precio perturbado sólo daría una constante fija si $b_s|C(z)-1|$ estuviera acotado.

Durante la auditoría el dictamen y el inventario pasaron respectivamente a 7e4c91d50e65e9e4 y 3c7c51b76142c304. Cotejé también esos cortes. Mantienen la verificación interior de J63–64, U01–02 y K01–03, sin cambios de las huellas de los capítulos utilizados.

El cálculo usa el resultado interior U02 para tiempos deterministas y después prueba un supremo. No necesita una tasa del límite del campo ni la conclusión de convergencia de [360]. La rama del eje usa [286] con reloj adaptado antes de [325]. La mejora de la escala en [361] se hace después de [325], por lo que no se genera circularidad.

## 2. Precios móviles y unidades

Se tiene $C(z)=M^2v'(Mz)$, $V''(z)=M^3v''(Mz)$ y $C(p)=1$. Para $M$ por encima de un umbral fijo $M_*$, $p=-1+O(M^{-3})$ y se puede elegir la ampliación $|z-p|\le2\eta$ dentro de un compacto negativo fijo ampliable. Por [325, (3)] hay piso y techo uniformes para $V''$. Disminuyendo $\eta$, la cota $C(z)\asymp1$ también sigue de $C(p)=1$. En $c_0^{-1/2}\le M\le M_*$ la imagen de los precios centrales es compacta interior por (Inversas). Se disminuye una sola vez $\eta$ para que su ampliación física de radio $2M_*\eta$ siga siendo interior. Positividad y continuidad de $v',v''$ prueban (2) en ese rango. Las constantes de (2), $\eta$ y el descuento se eligen antes del orden de momento.

Para $M\ge M_q\ge M_*$, [286, (3)] cubre los dos puntos con el reloj propio de $z$. La cantidad $B_z(w)$ es $\le C(1+w)^{1/3}$ por [325, (4)] para duraciones grandes y monotonía con la meseta inicial de [285] en el resto. La identidad de alturas corregidas es exacta porque $M^{-1}(h_i^z(M^2s)-M^2s)+zi-sV(z)=Y_z(i,s)$. La cota temporal de [286, §2] cubre el supremo a duración dos. En esta rama la monotonía por sí sola en una unidad reducida perdería un factor $M$.

Para $M\le M_q$ la imagen física de toda la banda de precios es un compacto interior que admite las dos ampliaciones de 61. La inclusión en el interior ya está asegurada por la elección de $\eta$ anterior y la compacidad se usa con $M_q$ fijo. En (Dos-puntos) la duración es $M^2w$, el precio es $Mz$ y se divide por $M$. Resulta el mayorante
$$
 \frac{C_q}{M}\left((1+M^2w)^{1/3}
                       +\sqrt{1+|j-i-C(z)w|}\right)
 \le C'_q\left((1+w)^{1/3}+\sqrt{|j-i-C(z)w|}\right).
$$
La misma absorción de la unidad vale en la rama del eje. Para una fila fija la oscilación temporal desde $t$ hasta $t+2$ de la altura corregida se acota por el módulo de su incremento corregido total más $2M v(Mz)$ por monotonía de la altura bruta. En este compacto ese costo está acotado según $q,c_0$. Así se obtiene (3) para cada orden, con la misma banda de precios.

## 3. Oscilación de una caja con el precio de la pareja

Para un bloque desde $v$ uso los parámetros $(t,\zeta)\in[0,2]\times[0,1]$ y
$$
 u=v+st,\qquad i=\lfloor u+(l+\zeta)r_s\rfloor .
$$
Toda fila pedida está representada. Los vértices redondeados pueden quedar fuera de la caja en una fila, sin afectar (3). Para una arista temporal diádica de paso $\lambda$ el desajuste espacial es $\le1+s\lambda|1-C(z)|\le1+C_1\lambda h r_s$. Para una espacial basta $1+\lambda r_s$. En ambas, mientras $\lambda\ge1/(2s)$, la cota de (3) es
$$
 C_q b_s\sqrt{1+h}\,\lambda^{1/3}.
$$
Se usó $(s\lambda)^{1/3}\ge2^{-1/3}$ y $\sqrt\lambda\le\lambda^{1/3}$. Por los $O(\lambda^{-2})$ enlaces, incluidos los de cada vértice a su padre por un número acotado de aristas, se paga la serie de $\lambda^{1/3-2/q}$ para $q>6$.

En el último nivel $1/(2s)<\lambda\le1/s$ el conjunto determinista de filas por celda tiene cardinal $\le C(1+s\lambda+r_s\lambda)\le C'$. Se conecta cada una con un vértice al tiempo inferior y se usa allí el supremo temporal de (3). La unión en las $O(s^2)$ celdas cuesta $C_qs^{2/q}\le C_q b_s$ en norma $q$. Se cubren saltos y límites laterales. Para órdenes menores se usa una norma mayor. Las referencias de las dos cajas en el inicio del bloque distan a lo sumo $1+Dr_s$ filas. Con el mismo equilibrio en ambas y $h\le\kappa D$, la oscilación de la unión cuesta en total $C_qb_s\sqrt{1+D}$. Esto incluye el régimen saturado $D>b_s$.

## 4. Signos, descuentos y supremos

La evolución con entrada de equilibrio independiente del bloque y los mismos relojes da
$$
 Y_z(j,b)-Y_z(i,a)\ge H_{M^2a,M^2b}(i,j)/M+z(j-i)-M(b-a)v(Mz).
$$
Al restar el precio y centro buscados se obtiene el resto de [361, §3], pues $M(v(Mz)-v(r))=V(z)-V(p)$. El término convexo es positivo y a lo sumo $C_1h^2$ después de dividir por $b_s$, usando $b-a\le2s$ y $s=b_s^3$. Cuando $D\ge1$,
$$
 \operatorname{sgn}(e-l)(j-i-b+a)\ge(D-1)r_s .
$$
De aquí sale $-h(D-1)$ en los dos sentidos. Poniendo $L=\min(D,b_s)$ y $0<\kappa\le\min(\eta,1/(4C_1),1)$, para $D\ge2$ se obtiene
$$
 C_1\kappa^2L^2-\kappa L(D-1)\le-(\kappa/4)DL.
$$
Para $D=1$ basta una constante y en $D=0$ se usa $z=p$. La elección es interior incluso en $s=1$.

El suceso de exceso de $U_{le}$ depende de los relojes. Para cada pareja fija se agrega su propio equilibrio a precio determinista y se aplica la cota de la pareja. No se elige un precio después de observar un ganador. La probabilidad de exceder nivel $v$ en (4), para $v$ grande, se acota sumando con multiplicidad a lo sumo dos en $D$ y usando $D\min(D,b_s)\ge D$ para los enteros $D\ge1$. La suma
$$
 C_m\sum_{D\ge0}\frac{(1+D)^{m/2}}{(v+D)^m}\le C'_m v^{1-m/2}
$$
se obtiene separando en $D\le v$ y $D>v$. Es integrable a orden $q$ si $m>2q+2$. Esto vale fijando cualquiera de los dos índices y sin independencia de los bloques.

La composición vale simultáneamente en una evolución por los conos finitos al extremo derecho del bloque para cada fila terminal, intersectando sobre filas enteras. Para la medibilidad de los supremos crudos basta fijar las filas extremas. Las filas intermedias están entre ellas y tienen finitas marcas en el bloque. Cada lista admisible impone restricciones lineales en los tiempos y el premio corregido es afín al fijar la lista y sus cobros. Se agotan las desigualdades estrictas por márgenes positivos decrecientes y se toman supremos numerables sobre filas y listas. Se conserva $-\infty$ en el vacío. Las cotas de los equilibrios se usaron para las probabilidades, de modo que el control final sólo requiere los relojes.

## 5. Todas las escalas, ambos bordes y trayectorias

El supremo ponderado de (4) sobre bloques, niveles e índices fijos, con ambas orientaciones, da un único $Z_0$ al incluir el valor uno. A orden $q>100$ basta la suma
$$
 C_q\sum_{k\ge0}2^{k(1-q/100)}
                  \sum_{e\in\mathbb Z}(1+|e|)^{-q/20}<\infty.
$$
Para cada orden menor se puede usar uno superior en la misma variable. Los bloques finales pueden recortarse a la losa y estimarse por los extendidos. La menor escala disponible con $s\ge b-a$ satisface $(1+b-a)/2\le s\le2(1+b-a)$, incluso si $K=1$ o el tramo tiene duración menor que uno. El bloque que empieza en $s\lfloor a/s\rfloor$ cubre el tramo.

Sea $\rho=b_s/B$, de modo que $\delta\asymp\rho^3$. Por el redondeo del índice $e$, $1+|e|\le C\rho^{-2}(1+|y|)$, e igual para el peso inicial. El costo positivo lleva potencia $1/3-1/100-1/30=29/100>1/4$ de $s/K$. Por otro lado $|y-x|\le(D+1)\rho^2$. Para $D\ge1$,
$$
 |y-x|^2/\delta\le C\rho D^2,\qquad B|y-x|\le2\rho b_s D .
$$
Tomar el mínimo da la comparación requerida. Para $D=0$ el primer costo es $\le C\rho\le C'\delta^{1/4}$. Se absorbe en el control positivo. En filas sin normalizar el cambio de régimen ocurre en $|j-i-(b-a)|=1+b-a$.

La precisión añadida en §3 admite probar primero (1) para $(a,b]$. Para aproximar cualquiera de las inclusiones de bordes, se fijan las filas y se consideran las marcas en el intervalo finito de filas entre ellas. La finitud local conserva exactamente las marcas requeridas al aproximar los extremos por los lados apropiados. Los centros y ambos lados deterministas de la cota son continuos en esa aproximación. Se usa la cota global ya simultánea, lo que permite incluso cambiar de caja. Casi seguramente los bordes deterministas de la losa y los tiempos en que las paredes deterministas de las cajas cruzan una fila no tienen marcas, por numerabilidad. En particular basta el mismo control para todo el paso al límite.

Para la oscilación $V_*$ se elige un punto a distancia al menos $V_*/2$ del valor terminal, incluyendo las dos caras de los saltos. Los premios y centros se suman, con cada marca del corte asignada una vez. Para el lado previo de un salto se puede aproximar por cortes anteriores, para el posterior por cortes posteriores. Si el extremo inicial es el punto elegido basta el tramo completo. Si hay un salto en el inicio incluido se conserva la fila anterior al salto como origen y se aproxima desde tiempos anteriores. Para el peso inicial se hace la misma división desde el otro extremo y se conserva el descuento del prefijo. El acceso y la finitud local justifican los límites incluso si una parte tiende a duración cero.

En ambas orientaciones se pueden aumentar las dos duraciones en el mayorante a la total. El descuento conservado es al menos una constante por $\psi_{B,\delta}(V_*/2)\ge\psi_{B,\delta}(V_*)/4$. Si $V_*\ge1$, es además $\ge c V_*$ porque $\delta\le2$ y $B\ge1$. La parte positiva adicional se absorbe usando
$$
 C Z_0\delta^{1/4}V_*^{1/20}
 \le\varepsilon V_*+
      C_\varepsilon Z_0^{20/19}\delta^{5/19}
 \le\varepsilon V_*+C'_\varepsilon(1+Z_0)^2\delta^{1/4}.
$$
Se elige $\varepsilon$ para gastar a lo sumo la mitad del descuento conservado. Si $V_*<1$, se aumenta sólo la constante del peso. Con un $d_0$ común reducido y $Z=C(1+Z_0)^2$ se obtiene (1) en todas las versiones. Las traslaciones deterministas preservan las cuentas por estacionariedad y porque los pisos cuestan a lo sumo una fila.
