# Revisión independiente de [305] · Contactos, perfil y curvatura

**Dictamen favorable como implicación condicional.** Revisé [305](305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md), SHA-256 b475554bbd3bd30125ee83d21e93ed9e8f094340a3f24ee42d1cbc69b9fbf590. Dadas las afirmaciones de [304](304_transporte_de_ventanas_a_precios_reducidos.md), 570a3d53be911229, y las dos cotas uniformes de [305, (1)], obtengo (2)–(5), [285, (9)] incluso con $A=25$ y las consecuencias enunciadas. No encuentro una laguna. La prueba de [305, (1)] queda pendiente y la comparación con el interior de [292, §2] conserva sus hipótesis propias.

Uso la ley de equilibrio ordinaria en un corte determinista. Fijo $P_0\ge40$ y un compacto de precios reducidos negativos dentro de la ampliación de (1), con margen para los precios auxiliares. Las constantes pueden depender de estos datos fijos. Es esencial que en (1) sean comunes en $M$, en los precios de la ampliación, en todas las distancias indicadas y en la lista finita de filas. Los tamaños $n,N,D,D'$ son enteros según [304] y [285]. Los códigos breves son prefijos SHA-256.

## 1. Normalizaciones y primera comparación

En [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, se usa
$$
 S_p(i,0)=\frac{h_i-h_0+ri}{M},\qquad r=Mp,\qquad
 c'=C_M(p)=M^2 c,\quad c=v'(r).
$$
En [279, (1) y §3](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, el parámetro de las normas es $M_p=c^{-1/2}=M/\sqrt{c'}\asymp M$. Por traslación y cambio del sentido del intervalo, para los órdenes fijos usados aquí
$$
  \|Y(A)\|_q\le C_q M\sqrt{|A|},\qquad
  \|S_p(i,0)-S_p(j,0)\|_q\le C_q\sqrt{|i-j|}
$$
en intervalos y sitios enteros. Basta tomar el umbral de $M$ para los órdenes requeridos. La cota de incrementos se extiende a la interpolación por linealidad dentro de una celda y por partición en los dos fragmentos extremos y la parte entera en el resto.

A $M,p$ fijos, comparar $D$ con un $D''\ge D$ por dobles y un paso final da el error
$$
 C\sum_{s\ge0} L_{2^sD}^{-1024}\le C' L_D^{-1023},
 \qquad D\ge M^{P_0}.
$$
La cota es independiente de $D''$ y prueba el límite sin elegir una clase diádica. Por [304, (1)] y $j=v(r)\ge1$, $1/2\le\mathfrak m_\infty\le C$. Como $c'$ está en un compacto positivo, la raíz positiva de $2\mathfrak m_\infty/c'$ tiene ambas cotas de (2). Esta amplitud depende de $M,p$ y es la misma en todas las longitudes usadas a esos parámetros.

## 2. Trasladar una lista y controlar las parejas

Sea $A_i=(a_i,a_i+l]$. Para $i\in J$ el numerador del incremento de $Q_i$ es
$$
 h_{a_i+l+1}-h_{a_i+1}+rl=-Y(A_i+1).
$$
Al multiplicar por $n$ y sustituir $A_i+1$ por $A_i$ se obtiene $T_i$ con costo en primera norma $C\sqrt n/l$, por dos gradientes centrados. Antes de multiplicar, el incremento tiene segunda norma $\le C/\sqrt{l n}$. Cauchy–Schwarz en cada par de incrementos da para el segundo orden de Taylor, tras multiplicar por $c'n$, costo $C D_G/l$ incluso con solapamiento completo. Se preserva así el signo de [304, (4)].

Cada $\phi=\partial_iG$ es invariante y de clase $C_b^2$. La suma en $i\in J$ de los tres costos de derivación de [304] queda dentro de $D_G$. Para $\Theta=7/20$, $\epsilon=1/40$, $l=\lfloor n^{9/10}\rfloor$, $M\le n^{1/(2P_0)}\le n^{1/80}$, los dos términos más sensibles tienen órdenes
$$
 \sqrt n\,l^{\Theta-1}=O(n^{-17/200}),\qquad
 M l^{\Theta-1/2+\epsilon}=O(n^{-1/10}).
$$
El resto es $O(n^{-1/2}+l^{-1})$. Esto justifica el $n^{-1/13}$ indicado, uniformemente en la dimensión.

En cada par de ventanas hay a lo sumo $l(2\lceil n^{4/5}\rceil+1)$ pares de sitios cercanos. La diagonal tiene signo cero. El error de sustituir el contacto por su límite en el resto de esos pares es $O(n^{-1/10}\|\partial_{ij}G\|_\infty)$ por la positividad del contacto y [304, (1)]. Para los alejados,
$$
 M^{P_0}\le n^{4/5}\le D\le 8n,\qquad
 8n\le D^2
$$
para $n$ grande. Ordenar los dos sitios conserva $\mathcal I$ por simetría y se retiene por fuera el signo original. Tras trasladar la menor fila a cero, toda la lista cabe en el radio de (1). El cambio en los términos afines $rz$ es común a todas las medias y cualquier cambio de ancla también desaparece.

Para $F=\partial_{ij}G(Q)$, una altura física en la fila $z$ cuesta a lo sumo
$$
 \frac1{lM\sqrt n}\sum_{h:z\in A_h}\|\partial_{ijh}G\|_\infty.
$$
Al sumar sobre filas, cada ventana aporta $l$ veces, aun cuando se identifiquen filas repetidas. El factor de (1) se reduce a $\sqrt{D/n}\le\sqrt8$. Como $L_D\asymp L_n$, sumar en $i,j$ gasta sólo las derivadas segundas y terceras incluidas en $D_G$. Las medias con $l^{-2}$ absorben el conteo de sitios. Los costos que son potencias negativas de $n$ se absorben en $O(L_n^{-1023})$ con una constante fija. Esto verifica (3).

## 3. Signo del generador y apertura

Por antisimetría de $s_{ij}$ y simetría de $\partial_{ij}G$ se cancelan las parejas internas de $J$. A hueco al menos $l$, incluso en igualdad, toda fila de la derecha excede estrictamente a cada fila de la izquierda. Por tanto la suma de (3) se reduce a
$$
 -\sum_{i\in J,j\notin J}\partial_{ij}G
   =\sum_{i,j\in J}\partial_{ij}G=\partial_J^2G .
$$
Se usó $\sum_j\partial_{ij}G=0$. El coeficiente al dividir es $\mathfrak m_\infty/(c'n)=\Gamma(p)^2/(2n)$. El resto de Taylor gaussiano usa $\|\partial_J^3 G\|_\infty\le D_G$ y vale $O(D_G n^{-3/2})$. A hueco menor basta $O(D_G/n)$ para el error tras la división.

El número de pasos es $a_m-a_1\le6n$. Para cada hueco sólo sus primeros $l$ pasos pueden costar el error mayor. Los centros intermedios se mantienen entre los extremos y se admiten repeticiones. El promedio de los pasos posteriores es un test determinista que conserva la invariancia y tiene costo de derivadas a lo sumo el inicial. En el telescopio, cada hueco recibe una suma independiente de normales de varianza total $\Gamma(p)^2(a_{i+1}-a_i)/n$. El vector de incrementos tiene así la ley del browniano bilateral escalado, incluso si algún intervalo atraviesa cero. La traslación común inicial se elimina punto a punto. Esto prueba (4), también para una lista de un solo sitio por invariancia.

## 4. De las listas a la distancia de Wasserstein

Con $U_n(t)=S_p(nt,0)/\sqrt n$ en $[-1,1]$, los incrementos tienen octava norma $\le C|s-t|^{1/2}$. Lo mismo vale para $\Gamma(p)\mathcal B$. A nivel diádico $b$ la primera norma del máximo de los incrementos vecinos es $\le C 2^{-3b/8}$, por la suma de octavas potencias. La serie con peso $2^{b/4}$ converge y controla la seminorma de Hölder por el encadenamiento determinista de los caminos continuos. El supremo tiene cuarta norma acotada por [279] y el correspondiente control gaussiano. La dualidad de $W_1$ se aplica en el espacio separable de funciones continuas con momentos de orden uno. Para un test 1-Lipschitz anulado en cero, recortar el rango a $[-U,U]$ cuesta a lo sumo $C/U$ en ambos lados por las segundas normas del supremo.

Se puede tomar la malla $a_i=\lfloor jn/P\rfloor$, $-P\le j\le P$, enumerada de izquierda a derecha. Para $n$ grande, $P=o(n)$ asegura el paso pedido, con extremos y cero exactos. La interpolación paga $O(P^{-1/4})$. Restar la coordenada cero antes de interpolar da un test invariante de constante dos en supremo. El cambio a $Q_i$ desde el valor puntual sin anclar cuesta en media por nodo a lo sumo
$$
 \frac C{l\sqrt n}\sum_{d=1}^l\sqrt d \le C'\sqrt{l/n}.
$$
La suma en los nodos controla también el cambio del ancla.

La convolución conserva la invariancia y cuesta $O(mP^{-2})$ en supremo. Una derivada de orden total $e\le3$ de la densidad producto tiene norma integral $\le C_e P^{2e}$ porque los factores sin derivar integran uno. Esto cubre derivadas repetidas y no introduce constante exponencial en $m$. Hay $m^e$ listas ordenadas y resulta $D_G\le C U P^9$. Con $U=L_n^{30}$ y $P=\lceil L_n^{100}\rceil$, los errores de (5) quedan acotados por una constante por
$$
 L_n^{-30}+L_n^{-25}+L_n^{100}n^{-1/20}
    +L_n^{-100}+L_n^{-93}+L_n^{1030}n^{-1/10}.
$$
La cota $C L_n^{-25}$ es uniforme para los tamaños especificados. El argumento trata tests Lipschitz sin cota previa de supremo mediante el recorte. Esta distinción permite obtener $W_1$.

## 5. Varianza, cambios de precio y criterio de [285]

La identidad $S_p(n,0)=-(h_0-h_n-rn)/M$ fija el signo y la escala. A $M,p$ fijos, (5) y la integrabilidad uniforme de los cuadrados por cuarta norma dan
$$
 \chi(Mp)=\lim_n\frac{\operatorname{Var}(h_0-h_n)}n
     =M^2\Gamma(p)^2=2\mathfrak m_\infty/c .
$$
En particular $0\le c\chi(Mp)-j\le C\epsilon_{c^{-1/2}}$ por [304, (1)].

Con $\log N\ge R(M)$ se tiene $\log \lfloor N^{1/4}\rfloor\ge R(M)/4-O(1)>2P_0\log M$ para $M$ suficientemente grande. Es esencial que $P_0$ sea fijo. A longitud $n=\lfloor N^{1/4}\rfloor$, el acoplamiento ordenado de gradientes de [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, como en [271, §2](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, da costo medio $nM|z-p|$ para la suma de gradientes sin centrar. La división por $M$ cancela ese factor y el cambio de centro cuesta otro $n|z-p|$. Este orden entre sólo dos precios no requiere el acoplamiento polinómico al horizonte de [212, (1)].

Evaluar el valor absoluto en uno es 1-Lipschitz y su media gaussiana es $\sqrt{2/\pi}\,\Gamma$. Por ello la diferencia de amplitudes cuesta $O(L_n^{-25}+\sqrt n\,N^{-1/4})=O(L_N^{-25})$. A tamaño $N$, usar un mismo browniano para comparar las dos amplitudes cuesta esa cota por la primera norma de su supremo. El resultado es uniforme en $|z-p|\le N^{-1/4}$, con $\gamma=\Gamma(p)$ común en la caja. Es un supremo de distancias entre leyes. No se requiere acoplar simultáneamente todas las pendientes.

Se obtiene así [285, (9)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00. El exponente $24$ supera $2(3/2+8)=19$ y permite por ejemplo $q=5/2$ en [285, §3], pues $(5/2)(3/2+8)=95/4<24$. La elección $\beta=3/2$ usa [285, (3)] anterior al criterio. Las escalas de [284, §§2–5](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), c4a94a736373f5e1, quedan cubiertas y el costo de comparación de radios es sumable. Se recuperan la regularidad clásica y el equivalente de curvatura de [285, §3] en el interior del compacto considerado. En $p_M\to-1$, $c=M^{-2}$, se obtiene $v''(r(c))\sim2/M^3$, $G''(c)\sim-M^3/2$, $\chi(r(c))\sim M^2$, $\sigma(c)\sim M^{1/3}$ y $\tau(c)\sim2M^{-4/3}$.

Por [292, §1](292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md), 42a3b49bbff0fb89, esto basta para usar $B=K^{1/3}$ sin restricción en [291, (5)–(6)](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md), 7986eed44eba5379, con perfiles, tolerancias y centros de esa nota. No se invoca la comparación interior para un compacto físico variable. Cotejé en lectura las fuentes de la adaptación, 52, líneas 11–111, da6a27a6cc741510, 53, líneas 4–49, b9b1539a47cf693c, y su dictamen 6d142f9c97972021 en la auditoría de densidad fija. La estimación de listas crecientes se toma aquí de la hipótesis explícita (1). Una versión para cardinal fijo con constantes dependientes del cardinal dejaría abierto ese paso.
