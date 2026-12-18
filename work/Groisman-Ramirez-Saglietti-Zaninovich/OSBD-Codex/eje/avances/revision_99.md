# Revisión independiente de la masa de los dos empates

**13 de diciembre de 2026. Dictamen favorable** a [99, (1)–(8)](99_masa_de_los_dos_empates.md), prefijo SHA-256 8f999b3719c7, tomando como entradas [97, §§1–2 y 5–6](97_llegadas_de_la_canonica_y_datos_exteriores.md) y [98, (1)–(2)](98_incrementos_en_dos_direcciones.md). No encontré una implicación inválida. La estimación es de esperanzas en una caja determinista, uniforme para $\ell^{3/2}\le m\le\ell^2$ entero. La comparación de la suma de costos con el costo de visitas simultáneas sigue fuera de este resultado.

## 1. Las dos medidas y la posición del corte

A $t$ determinista el par de tableaux usa el pasado en el orden original y el futuro en el invertido, sin marca en $t$. Para cada $(i,t)\in\mathcal A$ la ley de partida del par es **la misma** al insertar después en $i$ o en $i+2$. Las dos intensidades de Mecke son $dt$. Para el test uno las medidas de [97, (2)] tienen pesos respectivos $\mathbf1_{E_i}$ y $\mathbf1_{E_i}\mathbf1_{W_{i,2}}$ sobre esa ley. También se cumple al testar sólo los dos tableaux sin la marca. En cambio el costo de §5 de [99] se lee con la convención específica de [97, §2]. Los dos índices de inserción están disponibles en toda $\mathcal A$ para $\ell$ grande.

En la caja ya marcada, las llegadas con predecesor positivo y desplazamiento cero son las $L$ marcas de la canónica menos la primera, si existe, y las transiciones positivas. Se descuentan a lo sumo $m$ por monotonía. La media de una fila es $T$ y [91, (1)](91_dos_tableaux_y_el_indice_del_salto.md) con $\lambda=1+\sqrt{m/u}$ da $\mathbb E L_m(u)\le u+2\sqrt{mu}$. En duración $T$ el error relativo es $2/D$. Cada intervalo extremo cuesta a lo sumo $T(\eta+2\sqrt{\eta/\ell})$. Todos estos errores, incluido $m$, son $O(\eta T)$.

Si la etiqueta anterior es $i<\eta m/4$ en un tiempo interior, se eligen los cortes en los instantes de salto. Las primeras $\lceil\eta m/4\rceil$ filas duran al menos hasta la llegada, incluso si ésta deja atrás varias filas en un mismo instante. Si $i>m-\eta m/4$, las últimas $\lceil\eta m/4\rceil+1$ comienzan a más tardar en ese instante. En ambos casos se exigiría duración $\ge\eta T$ donde [90, §2](90_costo_de_visitar_todas_las_filas.md) da $\le\eta T/2+O(\ell)$. El fallo se paga por Cauchy–Schwarz con la cuenta total de media $mT\le\ell^5$. Por otro lado cada llegada de tamaño dos con predecesor positivo omite una fila distinta y [92, (1)](92_cota_de_la_perdida_sin_logaritmos.md) da la segunda cota de [99, (3)] sin usar [99, (1)].

Volviendo a la caja **sin insertar**, $E_i$ da $M_i\ge\max_a M_a-1$. Concatenando los óptimos de las dos caras se obtiene una cadena de déficit a lo sumo uno. Sus cortes $s_{i-1},s_i$ tras las filas respectivas se pueden tomar con $s_{i-1}\le t\le s_i$ porque las etiquetas del pasado son $\le i$ y las del futuro $\ge i$. Los cuatro tamaños de prefijo y sufijo $i-1,i,m-i+1,m-i$ son $\ge\eta m/5$. El error relativo de [98, (1)] en esos cortes es a lo sumo
$$
 K\left((\eta m)^{-1/3}+\ell^{-1/60}
             +\sqrt{\ell^{1/4000}/(\eta m)}\right)=o(\ell^{-1/80}).
$$
Por encierro se obtiene la zona de [98, (2)] en $t$ para $X$ y en $T-t$ para $Y$. Los cambios de nivel de hasta $3H+1$ cuestan $O(H/(\eta m))=o(\ell^{-1/80})$, incluido el desplazamiento de uno al invertir las etiquetas. Se puede aplicar (2) a todos los incrementos de [99, (4)] porque $4H\le10H$ y las alturas superan $\ell^{1/4}$. Los fallos se descartan en la medida inicial, pagando a lo sumo $mT$ veces su probabilidad y eligiendo el grado de excepción en consecuencia. Para la suma de fibras basta retener las desigualdades de (4) sobre las longitudes a ese $t$, sin condicionar en el acierto simultáneo de [98].

## 2. Retiro de los pisos y multiplicidad en [99, (6)]

En el orden de niveles del tableau escogido se tiene $b=i$ en el pasado y $b=m+1-i-n$ en el futuro. El tramo de $b$ a $b+n$ corresponde en ambos casos exactamente a las etiquetas $i,\ldots,i+n$. Los dos grupos laterales y el tramo central son interiores y están cubiertos por (4). Fijados los datos de [99, §3], la suma
$$
    S=Z_{b+n+H}-Z_{b-H}-(Z_{b+n}-Z_b)
$$
queda fija. Por [69, §2, (4)](69_bordes_colas_superiores.md) todas las completaciones legales tienen igual masa, pues se fijan ambas formas terminales. Para dividir la suma según $u$ hay que contar primero las dos composiciones débiles sin pisos, con multiplicidad $w(u)$, e imponer legalidad por indicador.

Los separadores y los puntos de cada lista de uniformes dan posiciones de separadores uniformes al ordenar, con una sola posición conjunta por cada composición. La independencia entre los grupos da la masa auxiliar $1/w(u)$ a cada pareja para ese $u$. Al pasar a $u+d$, el primer grupo sólo agrega puntos y el segundo sólo los quita. En este último la primera longitud en cada nivel gana $d$ menos el número de puntos eliminados hasta ese nivel, entre cero y $d$. Los incrementos siguen siendo no negativos. En particular la legalidad se conserva aun donde la ganancia desciende, pues el orden de primeras longitudes lo dan los incrementos nuevos y las restricciones de las segundas son cotas inferiores fijas.

La ganancia de $M_i$ es $d$ y ninguna suma gana más. $X_i-X_{i-1}$ no disminuye y ambas etiquetas de $W_{i,2}$ están dentro de la meseta de ganancia constante de la cara alterada. Por ello se conserva el peso de llegada en el sentido de que $E_i\cap W_{i,h}$ sigue siendo cierto, para $h=0,2$. No hace falta retener (4) en la imagen.

En los originales con (4), $u,v=HD+O(KD\sqrt H)$ y $Z_{b+n}-Z_b\le2nD$ porque $K/\sqrt n=o(1)$. En el fallo ensayado,
$$
        Z^{[2]}_{b+n}-2nD\le Z_{b-H}+u<Z^{[2]}_{b+n}.
$$
Así hay a lo sumo $2nD+1$ valores iniciales de $u$ para los datos fijados. Todos admiten $1\le d\le d_*$ pues $v\ge HD/2$ y $d_*=o(HD)$. Para $u\le s<u+d_*$, $s+1$ y $S-s$ son comparables a $HD$ y difieren en $O(KD\sqrt H)$. La derivada de $\log(1+(H-1)/x)$ es de módulo $\le C/(HD^2)$ allí. Aplicando esto a la razón de [99, §3] y sumando los logaritmos, el costo es $O(Kd_* /(D\sqrt H))=O(1)$ con $C_4$ elegido tras $K$. En particular $w(u+d)\ge c w(u)$.

Para precisar la recuperación, a datos auxiliares comunes fijos sean $I_u$ el indicador de original legal con $E_i\cap W_{i,h}$, (4) y el fallo ensayado, y $J_y$ el de legalidad y $E_i\cap W_{i,h}$ en el reparto $y$. Se tiene puntualmente
$$
 \begin{split}
   d_* \sum_u w(u) I_u
        &\le C \sum_u\sum_{d=1}^{d_*}w(u+d) I_u J_{u+d}\\
        &\le C (2nD+1)\sum_y w(y) J_y .
 \end{split}
$$
En la suma doble se omiten los términos con $I_u=0$. Para cada $y$ y $u$ se recupera $d=y-u$. Al integrar, los factores $w$ cancelan las masas auxiliares y se recuperan las cuentas de las completaciones legales en cada miembro. Se multiplica por la masa común de cada completación, se suma en los datos fijados y finalmente en los mismos $(i,t)$ de ambas medidas. No se afirma una inversión determinista de las composiciones a partir de la imagen sola. El cociente $(2nD+1)/d_*$ es $O(\Lambda^{C_4} n/\sqrt H)$. La unión de los dos fallos y la excepción inicial dan (6) en cada medida por separado.

## 3. Fibras de reflexión y extremos

En [99, §4] los datos fijados son otros. Son exteriores (5), $X,Y$ y la condición $X,Y=nD+O(KD\sqrt n)$. Sólo se retiene esta última parte de (4). La condición (5) implica en cada tableau que su primera longitud inicial domina la mayor segunda longitud de todo el tramo, incluida la final. Así se satisfacen todos los pisos $Z_a\ge Z^{[2]}_{a+1}$ para cualquier camino no decreciente de los extremos dados. Las demás restricciones individuales ya se cumplen en una fibra admisible. Dentro de $E_i$, los límites para $a<i$, el incremento estricto en $i$ y los límites para $a\ge i+n$ son exteriores. Queda $U_j\le V_j+1$ en $1\le j<n$, con $X\le Y+1$. Por [69, (4)] el peso es uniforme en esa fibra.

En la columna $j-1$, $1\le j<n$, los dos segmentos verticales tienen alturas en
$$
           [U_{j-1},U_j],\qquad [V_j+2,V_{j+1}+2].
$$
En el primer fallo del orden, $U_{j-1}\le V_j+1$ y $U_j\ge V_j+2$, luego hay vértice común. En ausencia de fallo están estrictamente separados en todas las columnas comunes. La última desigualdad en $j=n$ está impuesta desde el exterior. Tras intercambiar finales, toda pareja factible se encuentra. En efecto, si fueran disjuntos los caminos, el que parte de $(0,0)$ permanece debajo en todas las columnas comunes por continuidad de los pasos horizontales. Esto contradice su altura final $Y+2>X$ en $n-2$. El intercambio de colas en el primer encuentro, ordenado por suma de coordenadas, es involutivo. Las distancias horizontal y vertical de los recorridos intercambiados son $(n-2,Y+2)$ y $(n,X-2)$, dando exactamente el producto restado en (7). Si $X<2$ el segundo recorrido es imposible y la resta es cero.

El cociente del producto restado por el libre es $(1-1/n)f_n$ de [99]. Para $X\ge2$ la diferencia $(Y+1)(X+n-1)-X(Y+n)=(n-1)(Y+1-X)$ prueba la cota sobre $f_n$. Para $n$ real, con totales fijos, se obtiene
$$
    n|f'_n|=f_n\frac{n(Y+1-X)}{(X+n-1)(Y+n)}
           \le\frac{Y+1-X}{Y+2}\le1-f_n,
$$
pues $n\le Y+n$ y $X-1\le X+n-1$. Así,
$$
         n|H'_n|\le f_n/n+1-f_n=H_n,\qquad H_n\ge1/n .
$$
Integrando la derivada logarítmica desde $n-2$ hasta $n$ para $n\ge4$ se obtiene $H_{n-2}/H_n=1+O(1/n)$ incluso en $X=Y+1$.

Por monotonía $W_{i,2}$ equivale a anular los dos primeros incrementos de **cada** camino. Al retirarlos se conserva el orden y los totales, de modo que el numerador es $A_{n-2}(X,Y)$. Para $Z=X$ y de nuevo para $Z=Y$, aun si son iguales, el cociente individual de binomiales es
$$
 \frac{(n-1)(n-2)}{(Z+n-1)(Z+n-2)}
       =D^{-2}\big(1+O(n^{-1}+K/\sqrt n+D^{-1})\big).
$$
Los dos factores dan $D^{-4}=\ell^{-2}$, con el error relativo de (8).

## 4. Integración y contribuciones restantes

Sean $B_h=\langle1\rangle_{h,\mathcal A}$ y $b_h$ la masa que se excluye por (5) o por los dos totales fuera del rango. Por (6) y la excepción de (4) se tiene $b_h\le CK'n B_h/\sqrt H+O_A(\ell^{-A})$. Aplicando (8) sólo al exterior retenido resulta
$$
 |B_2-\ell^{-2} B_0|
   \le b_2+\ell^{-2} b_0+
         C\ell^{-2}B_0(K/\sqrt n+D^{-1}).
$$
Aquí es indispensable la estimación de $b_2$ con su propia medida. Por (3), $B_2=O(q)$ y $\ell^{-2}B_0=q(1+O(\eta))$. Los pisos enteros conservan $n/\sqrt H=O(\ell^{-1/400})$ y $1/\sqrt n=O(\ell^{-1/800})$. Ambas potencias absorben los logaritmos hasta $\ell^{-1/1000}$, lo que da (1).

En [92, §§1–2] los parámetros $M,D$ de esa nota son polilogarítmicos. En el acierto, las filas sin visitas antes de la primera y después de la última etiqueta son $O(M)$ por los cortes exteriores. Las restantes corresponden a saltos con predecesor positivo. En una unidad, la suma de las filas omitidas en esos saltos está acotada por el cruce total de etiquetas, a lo sumo $M+1$. Por (3)–(5) de [92] con $h=3$, los de tamaño al menos tres cuestan en esperanza $C\Lambda^C(m/\ell^2+\ell^{-3/2})$. Para $h=2$ en las unidades que tocan los extremos se suma el término constante de $F_2$ a lo sumo $2\eta T+O(1)$ veces. El otro término se puede sumar sobre todas las unidades, a costo $O(\Lambda^C/\ell)$ por la serie armónica. Esto da $C\Lambda^C(\eta q+\ell^{-1})$ con las multiplicidades. Se paga el fallo por $m$ veces su probabilidad. Por §1 todas las demás llegadas de tamaño dos están en $\mathcal A$.

Esta región es un subconjunto determinista de la permitida en [97, §2]. La masa de las malas allí es $O(q\ell^{-1/100})$. Como $q\ge\ell^{1/2}$, la suma de los costos anteriores en filas es $O(q\ell^{-1/200})$. Cada llegada buena omite una fila y su costo coincide con el test truncado por [97, §6]. Al aplicar [97, (3)] a toda la región se descuentan a lo sumo $\lceil\Lambda^2\rceil$ unidades de costo por mala. Con (1) y la constante finita de [96, (8)](96_ley_armonica_en_la_terna.md) se obtienen las dos fórmulas de (2).
