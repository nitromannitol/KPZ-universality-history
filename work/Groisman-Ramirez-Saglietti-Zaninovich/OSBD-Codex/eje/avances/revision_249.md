# Revisión independiente de [249] · Test exterior de soporte pequeño

**14 de diciembre de 2026. Dictamen favorable.** Revisé [249](249_test_exterior_de_soporte_pequeno.md), SHA-256 abreviado ddaf3d3136cedcc1. Se sostiene (1) con los dos exteriores de [151, §1] y $P$ en la ley ordinaria de la raíz. El factor $\sqrt P$ afecta al término $H^{-2/3}$, sin aplicarlo a $H^{-1}$ ni a $s_H^{-1}$. No encontré una implicación inválida. Las precisiones de parámetros y de lectura que siguen mantienen el enunciado.

## 1. Alcance y medida de la inserción

La raíz, $J,l,g$ se fijan determinísticamente como en [151](151_costos_con_relojes_en_ambos_exteriores.md), fe22fac5798d5dff. El test es una función medible de los relojes exteriores sobre la duración total $T=M\lambda$, de módulo a lo sumo uno. Se puede escoger una versión medible en esos datos sin completar. Los intervalos auxiliares $I$, los retardos y los radios ensayados se fijan antes de leer la raíz. Se selecciona después el mayor radio que pasa su prueba. No se supone ninguna independencia entre el soporte, los óptimos y los fallos de esas pruebas.

Fijemos $h\in I$ y un corte ordinario $z$. En las notaciones de [05, §§1–2](05_conteo_interior.md) y [132, §1](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md), el pivote requiere $A_h>A_{h-1}$, $A_i+C_i\le A_h+C_h$ para $i<h$ y $A_i+C_i\le A_h+C_h+1$ para $i>h$. En efecto, al insertar en $h$ se exige vencer estrictamente a los índices menores y se admiten empates con los mayores. Los otros índices que suben con $h$ ya satisfacen $A_i=A_h$ y $C_i\le C_h$.

Para insertar en $k=h+j$ con $j>0$ y obtener un salto de predecesor $h$ hace falta que $A_k=A_h$ y que el último incremento positivo hasta $k$ esté en $h$. Vencer estrictamente a $h$ exige $C_k=C_h$, por integralidad. Con las dos mesetas, los índices intermedios quedan vencidos y las otras comparaciones son las del pivote. Para $j=0$ es el propio pivote. Por ello, si $Z_{h,j}$ es el número de saltos contados de $h$ a $h+j$ de la canónica, para todo test exterior acotado $F$ y $0\le j\le n_0$,
$$
 \mathbb E[FZ_{h,j}]
   =\int_0^T\int F(\omega+\delta_{(h+j,z)}) W_j(\omega)\,
                       d\nu_{h,z}(\omega)\,dz
   =\int F W_j\,d\nu .
$$
Aquí $l<h\le h+j<g$ porque $n_0$ es polilogarítmico y $r$ crece al menos como una potencia fija. La tasa es uno. El peso de la restricción al pivote ya está incluido en $\nu$. No se divide por su masa ni se introduce otra ley de muestreo.

Con $F=\mathbf1_{\{Y\ne0\}}$ y $j=0$, $W_0=1$. En el ambiente de salida $Z_{h,0}\le K\ell$ salvo excepción de potencia arbitraria. En efecto, la duración asignada por la canónica a una banda de $n_0$ filas que contiene a $h$ es $\le C n_0\lambda$ por [08, (2)] con déficit cero. Los conteos de una fila en esos intervalos están acotados simultáneamente por $K\ell$ por redondeo exterior y Chernoff sobre la ventana polinómica. El total de marcas tiene segundo momento polinómico y paga la excepción por Cauchy–Schwarz. Se obtiene (2) incluso si $P$ es menor que cualquier potencia. No sería lícito omitir el error aditivo mediante una cota de momentos ordinarios.

Como control finito auxiliar enumeré en memoria todas las palabras de hasta cinco letras en cinco filas. Hallé la cadena con etiquetas mínimas en todos los cortes por enumeración de las subsecuencias óptimas de cada palabra aumentada. En 112305 inserciones y 336915 ensayos de predecesor positivo comprobé la equivalencia con pivote y $W_j=1$, incluidos 25910 aciertos de desplazamiento cero. La justificación general es la comparación de etiquetas anterior.

## 2. Lectura en la fibra y masa del soporte

Cotejé [133, §§2–3](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md), 8ce5392a19b997ad, con [132, §§1–3] y la ampliación de [151, §2]. Se retienen los tiempos, registros y partes de los patrones salvo las primeras longitudes intermedias en $h+1,\ldots,h+n-1$. Los tiempos y registros fijos asignan el mismo peso a cada alternativa por la biyección RSK. Las restricciones individuales y el orden $U_j\le V_j+1$ de [132, (1)] se conservan bajo el pivote. La constancia de los relojes en **ambos** exteriores se ensaya sobre las alternativas que satisfacen [132, (3)] dentro de la fibra. La media $\mathbb E_n$ usa la fibra completa.

Sea $r'=\lfloor r/2\rfloor$. Para concretar el $\asymp$ de [249] se toma por $n_*$ el último radio doble $\le (r')^{2/3}\ell^{-\rho}$. Con $r\ge\ell^\delta$ basta elegir $0<\rho<\delta/3$, reduciéndolo además según la pérdida final. Todos los dobles empleados satisfacen así la hipótesis de [131, (2)] con $r'$. El margen de la madre garantiza espacio a ambos lados. La falta de constancia a la izquierda implica [132, (8)]. A la derecha, en la lectura futura reflejada un terminal variable $i$ incorpora la expulsada $i-1$. La duplicación hasta $i-1$ y el prefijo común hasta $i-2$ de [151, §2] dan disjunción a la derecha de esa frontera en al menos $g-i+1\ge r-n+2\ge r'$ filas. La regularidad de [132, (6)] incluye $i-2=h-1$ si $i=h+1$. En ambos lados basta $\mathcal A_{h,n,r'}$ con el umbral polilogarítmico de [131]. Antes de insertar se retira la excepción de regularidad. Al insertar, los testigos sobreviven ignorando la marca y el déficit aumenta a lo sumo en uno.

Con esto se conservan los tres precios de (3).

- En una fibra buena [05, §5] con [133, §3] da $|\mathbb E_n W|\le K(p^2/n+p^3)$ por la cancelación de $p^2-2pv+v^2$ y $|v-p|\le Kp/\sqrt n$. Se toma $n_0$ con potencia de logaritmo bastante alta para que el margen de los extremos sea $o(nD)$. Como $n\le H^{2/3}\le\ell$, el término $p^3$ se absorbe. Aquí se usa el cálculo combinatorio de [05], sin suponer la cota de altura de su teorema global.
- Para $n<n_*$, $I_n=1$ implica el fallo del doble. El caso $j=0$ de Mecke con el recuento anterior y [131, (2)] a $2n$ da masa $\le K\ell n^2 r^{-4/3}$. Basta una inclusión geométrica después de insertar. No se necesita que el fallo de fibra sea invariante bajo la inserción.
- Si no hay radio admisible falla $n_0$. Allí los saltos $j=0$ pagan $p^2K\ell$, los de $j=1$ pagan $O(p)$ por unicidad del avance positivo desde $h$, en ambos casos junto a la probabilidad de [131, (2)]. Para $j\ge2$ la canónica en la palabra aumentada omite $h+1$ y se usa [131, (3)] a radio polilogarítmico. Esto da el tercer término de (3), sin rareza adicional del test.

Las informaciones $\mathcal F_n$ decrecen al crecer $n$. Por eso $I_n$ es $\mathcal F_n$-medible, aunque no se exija herencia de las pruebas buenas. Se puede leer $Y_n$ en la primera alternativa regular según un orden fijo, con cero si no hay ninguna. En $I_n=1$ la coincidencia con $Y$ es exacta en [132, (3)], y por ello vale también para los indicadores de soporte, incluso si $Y$ toma valores no nulos arbitrariamente pequeños. El complemento en la medida integrada cuesta $O_A(\ell^{-A})$ por [132, (6)], ajustando las potencias para $T$, el número de radios y $|W|\le K$. Tanto la sustitución de $Y I_n$ antes de promediar $W$ como la del indicador al estimar la masa son válidas.

La masa de $I_n\mathbf1_{\{Y_n\ne0\}}$ queda dominada por cada una de las dos cotas, con sus errores aditivos. Así para $n<n_*$
$$
 \frac{Kp^2}n\ell\min(P,n^2 r^{-4/3})
       \le K\ell^{-1}\sqrt P\,r^{-2/3}.
$$
Para $n_*$ se paga $K\ell^{-1+\rho}P r^{-2/3}$. Hay $O(\log\ell)$ radios. Tomando $\rho,\alpha$ menores que la pérdida prescrita y usando $P\le\sqrt P$ queda (4). El sumando independiente de $P$ absorbe también los errores arbitrarios, uniformemente aun cuando $P=0$.

## 3. Cierre y centrado

Por la identidad de Mecke con $F=Y$ se vuelve a la suma de $g_p(j)$ sobre los saltos de predecesor en $I$. La truncación en $n_0$ no pierde saltos salvo excepción arbitraria por [08, (2)]. La suma de $(j-1)_+$ difiere de $N_I$ en omisiones a distancia polilogarítmica de los extremos, con costo medio $K/\ell$ por [01, §5]. La suma de $j$ es $h_I+O(n_0)$ y su error lleva factor $O(p)$. El número de saltos difiere en a lo sumo dos del número $L_I$ de marcas de la canónica en $I$. Por [133, §4] queda
$$
 N_I-2p h_I+p^2(h_I+L_I)+O_{L^1}(K/\ell).
$$
El libre entre los cortes canónicos satisface
$$
 L_I=(\lambda+2D)h_I+(1+1/D)(V_I-\lambda h_I)+O_{L^1}(K s_{h_I})
$$
por las cotas simultáneas de duración y peso. Así $p^2(1+\lambda+2D)=p$ y $p'=-p^2(1+1/D)$ dan el signo de (5). Se tiene $p^2s_{h_I}\le C\ell^{-7/6}$. [151, (3)] permite el reemplazo por costos individuales a precio $C_{\epsilon'}\ell^{\epsilon'}q_{h_I}/s_r$ y [03, (7), (13)] acota $\kappa_D$.

Se elige primero $\omega$ como en §3 de [249]. En las piezas no iniciales, incluso agregando el resto de cada mitad a su último bloque, la distancia a cada exterior supera $h_I/4$ para $\ell$ grande. Se permite $r=\lfloor h_I/4\rfloor\ge\ell^{\omega/2}$ y $r\le c_0M/4$. Las pérdidas intermedias se eligen después de fijar esta potencia inferior. Por suma geométrica los tres precios principales, sin las pérdidas arbitrariamente pequeñas, son
$$
 \frac{\sqrt P}{\ell}\sum_I h_I^{1/3}
 +\frac1\ell\sum_I h_I^{-1/3}
 +\frac1{\ell^{3/2}}\sum_I h_I^{2/3}
 \ \lesssim\ \frac{H^{1/3}\sqrt P}{\ell}+\frac1\ell+
                 \frac{H^{2/3}}{\ell^{3/2}} .
$$
Las puntas de (5) suman $K/\ell$ y los dos bloques iniciales cuestan $K\ell^{-1+\omega}$ por [151, §4]. Los cortes de una misma canónica dan aditividad exacta de las duraciones. [128, (3)] se usa una sola vez en $J$ en su rango original, y $\ell^{-5/6}\le 1/s_H$ porque $H\le\ell$. La convención de cero conjunta es compatible, pues aun la inviabilidad completa cuesta a lo sumo $M e^{-\lambda}$ reservando un intervalo por fila.

Finalmente, con $R_J=D_J-\kappa_D pH-\kappa_D p'(V_J-\lambda H)$ el lado izquierdo de (1) es $|\mathbb E(Y R_J)-\mathbb E Y\,\mathbb E R_J|$. Al aplicar el cálculo al test uno se toma soporte de masa uno y se multiplica por $|\mathbb E Y|\le P$. Esto conserva el factor $\sqrt P$ en el único término que lo exige. El resultado es uniforme sobre tests exteriores en la ley indicada y no da una estimación condicional al soporte ni un control en media del módulo del residuo.
