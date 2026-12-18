# Revisión independiente de [399] · Potencia uniforme en ventanas crecientes del campo

**15 de diciembre de 2026. Dictamen favorable tomando [398, (1)] como lema.** Revisé [399, §§1–5](399_potencia_uniforme_en_ventanas_crecientes_del_campo.md), SHA-256 5a017b3b4496a8429938c5e5e79b9d2f5b93cde542c578c1864b41b5bc763a69. Obtengo (1) y (2) para la semilla en unidades y centro exactos. No encontré una brecha que exija modificar la prueba. La cota absoluta en probabilidad es para la ventana completa. La cota de momentos allí se formula con el divisor de $D'_X$. En compactos fijos se recupera el supremo ordinario.

## 1. Fuentes y normalización

Las huellas abreviadas son prefijos SHA-256. Usé [398, (1)](398_matrices_con_dimension_creciente_y_muchos_origenes.md) aa8ff055071b08c6fc56b975a9c65d0f2041ab79f615932c6389a72a2a05c13f como hipótesis, ya con [dictamen separado favorable](revision_398.md) ddcf6ee368905cb1, con la clase de tests de [396, inicio](396_una_fila_de_la_hoja_con_tasa_de_potencia_hasta_el_eje.md) 74301b059acbcab3 y la dualidad de [397, §1](397_columna_y_variacion_cerca_del_maximo_sin_cambiar_de_precio.md) 8f6b800feb300717. Son listas deterministas de parejas con repeticiones, con la norma máxima y una cota uniforme en la fase y la dirección.

Cotejé [361, (1)–(2)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77, [381, (1)–(2), §5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a, [383, (1)–(2)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) e0e5a99d5e110c98 y [388, §§1–2](388_tasa_del_campo_por_cortes_adaptativos.md) 08ab770af0269c3f. La aplicación de [289, (1)–(2)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) 9b4c417df89128ae al paisaje está justificada en [290, §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) 4fbb368284592d60 por el régimen de grado uno, conservado en [376, §4](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) 89ecd94953beeeac. Esa entrada evita usar la caracterización objetada del cierre original de [290].

En la auditoría superior, con las rutas de [393, §1](393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) d08bd260af7289fa, consulté N348 §9, alternativas/potencia_campo.md e86719265f23ff2d, N350 §9, lecturas/revisar_potencia_campo.md c8e53f5e4572e34e, y N357 §§9–10, lecturas/impugnar_campo.md 798d7ef2e2a9096b. LW8–9 figuran verificados en DEPENDENCIAS.md f45121f6e11c9119. Esos argumentos dan el esquema para un compacto interior. A continuación verifico el incremento de dominio y los costos en las unidades locales con $c$ arbitrariamente pequeño.


Con $B=K^{1/3}$ y $M=c^{-1/2}$ se tiene $T=M^2K$, $\sigma(c)T^{1/3}=M\alpha B$, $\tau(c)T^{2/3}=\omega B^2$ y $r=Mp$. El incremento entero se multiplica por $+r$ y el flujo temporal por $-T(t-s)$. Ambos se suman exactamente al compartir una fila de corte. Si el origen del tiempo se traslada a $s_0$ y la unidad temporal es $w$, se restan $\lfloor\theta+Ks_0\rfloor$ filas y la nueva fase es $\{\theta+Ks_0\}$. Con $s'=(s-s_0)/w$, $x'=x/w^{2/3}$ se recupera exactamente el piso en la escala $wK$. Al volver, la altura se multiplica por $w^{1/3}$. El precio central permanece fijo.

Se puede tomar $a_3=a_2+13$ con $a_2>0$. En efecto $S=K/n\ge n^{a_3(J+8)-1}$ y $13(J+8)-1\ge103$ para $J\ge0$. Los márgenes siguientes admiten este mismo $a_3$ para todo $p$. En los cálculos $p$ en una norma indica el orden de momento, distinto del precio reducido de [381].

## 2. Ventana ampliada, acceso y tiempo

Para $d=t-s$ y $l=y-x$,
$$
 \frac{l/w^{2/3}}{(wK)^{1/3}(d/w)}
       =\frac{l}{K^{1/3}d},\qquad
 \Phi_K(l,d)=w^{1/3}\Phi_{wK}(l/w^{2/3},d/w).
$$
La primera igualdad conserva el precio inclinado de [383] y la segunda usa su prefactor. La dirección efectiva en la ventana ampliada difiere de uno en unidades reducidas a lo sumo $C X^2/K^{1/3}$. Las constantes $\omega,\alpha$ y sus inversas están acotadas por [381]. No se requiere un compacto fijo para el precio físico cuando $c$ tiende a cero.

Para duraciones de $w$ a $2w$ y orígenes en un intervalo de longitud $w$, las coordenadas temporales locales están entre cero y tres. Las parejas redondeadas conservan $|s'|,|t'|\le8$ y duración $\ge1/8$, pues $nw\ge n/(2X)$. El radio $R_w\le C X^{5/3}$ satisface $R_w/(wK)^{1/3}\le C X^2/K^{1/3}=o(1)$. Así [383, (1)] cubre aun los cambios de convención en las puntas. Hay $O(1+X/w)$ cajas por escala y $O(1+X^2+\log X)$ en total. El costo de (3) es a lo sumo $C n^{5\delta\epsilon/3+2\delta/p'}$ eligiendo $p'\ge p$, y los dos exponentes se pueden hacer arbitrariamente pequeños. El acceso de las consultas se paga a horizonte reducido $\ge K/(2X)$. El conteo polinómico se absorbe en $C\exp(-d_0M^2K/X)$ disminuyendo $d_0$. El acceso de los pasos breves se estima aparte a horizonte $K/n$.


En (4), $\sqrt{R_w}(nw)^{-1/6}\le C X n^{-1/6}=o(1)$. El término variable del módulo queda acotado por $C n^{-(1-\epsilon)/3+2\delta\epsilon}=C n^{-0.332998}$. El costo de la derivada de la forma es $\le C n^{-1}X^4=C n^{-0.996}$ y el término de malla temporal física es menor por la elección de $K$. Esto da el umbral $n^{-0.32}$ con fallo de cada potencia fija, pues los momentos se pueden pedir a cualquier orden. Además (3) con $\xi=\delta$ permite el umbral $X^2$ para la fluctuación sin peso por el mismo argumento. La parte determinista cuesta $C X^3$ y el piso $-C X^4$ es válido para el crudo sobre el acceso.

## 3. Ambos lados de cada corte

Puse $F=8X$. En [361, (1)] con horizonte $FK$ la duración regularizada es $(w_i+1/K)/F$ y la separación entre filas normalizada es $\omega F^{-2/3}(z-z_0+e)$, salvo el signo, con $|e|\le C K^{-2/3}$. Al multiplicar por $F^{1/3}/\alpha$ el descuento domina a constante fija
$$
 \min\big\{|z-z_0+e|^2/(w_i+1/K),\ K^{1/3}|z-z_0+e|\big\}.
$$
Si $|z-z_0|\ge2|e|$ basta reducir la constante. En el resto el costo de quitar $e$ es $O(n K^{-4/3})$ por $w_i\ge1/n$. La duración satisface $w_i+1/K\le2w_i\le8X$ y el peso de [361] cabe en (5). Esto incluye tiempos negativos mediante un marco trasladado determinista.

Para la referencia la suma de $(1+|j|+|j'|)^{-q/4}$ converge para $q>8$. Por [289, (2)] se puede elegir $q$ tan grande como requiera el fallo después de unir sobre $O(n^2 X^2)$ intervalos. La vuelta da
$$
 w_i^{1/3}\big(1+(|z|+2X)/w_i^{2/3}\big)^{1/4}
          \le C X^{1/3}(1+|z|+X)^{1/4}.
$$
La parábola deja el descuento de (5). Esta cuenta amplía el argumento de [388, §2] sin usar su constante de compacto fijo sobre un compacto creciente.

Para $|z|>Y=n^{1/12}$ vale $|z-z_0|\ge|z|/2$. El descuento es al menos de orden $|z|$. Respecto de esa cantidad, los techos positivos son $O(n^{4\delta/3-1/16})$ y el costo del candidato es $O(n^{4\delta-1/12})$. Ambos tienden a cero. Cada cadena que sale del radio pierde contra el valor directo, usando el prefijo y el sufijo completos en un solo corte. La comparación usa composición cruda con fase común, sobre todas las filas intermedias. Vale para supremos sin exigir una selección de óptimos.

## 4. Mallas y acoplamiento conjunto

La malla temporal requerida para las consultas originales y sus redondeos cabe en la ampliación. Incluso usando todos los puntos de malla de $[-2X,2X]$ habría $O(nX)$ pasos. La malla espacial tiene $O(Y n^3)$ nodos y se consultan todas las parejas. En las unidades del paso son $\le C n^{37/6}\le n^7$ casillas en radio $n^{3/4}$, con movimientos de tamaño $\le n^{-7/3}$. Tanto el radio como la cantidad caben en $u=n^{J+8}$ y $S\ge u^{a_2}$. No se aplica [398] a posiciones decididas por las realizaciones.

El costo fluctuante de mover un paso tiene exponente de decaimiento $7(1-\epsilon)/6-3\epsilon/4=1.16475$ para $\epsilon=1/1000$, además del término despreciable de malla de filas. El determinista tiene exponente $7/3-3/4=19/12$. El umbral $n^{-1.1}$ es por tanto simultáneo salvo fallo rápido. Para pasar a la red se redondea cada posición una sola vez, común a los dos pasos incidentes. Para regresar basta devolver las dos puntas y conservar las posiciones interiores. El acceso en todo el cuadrado de cada paso justifica también esa vuelta y el paso al piso en las matrices. En ambos sentidos el costo global es $O(n^{-1297/3000})$ al sumar $O(nX)$ errores multiplicados por $n^{-1/3}$.

Para la distancia $1\wedge\|\cdot\|_\infty$ todo potencial 1-Lipschitz anclado en cero es admisible en [398, (1)]. La dualidad de transporte en el espacio euclídeo de cada matriz da costo esperado $\le C n^{-J-8}$, sin otro factor de dimensión. El producto de esos acoplamientos preserva la ley conjunta de las matrices en cada lado. Los intervalos elementales tienen interiores disjuntos y casi seguramente ninguna fila tiene marca en sus puntas deterministas. Los relojes en filas numerables y el paisaje continuo son variables en espacios borelianos estándar. Sus leyes condicionales dadas sus respectivas listas finitas restituyen las leyes completas, incluidos los valores fuera de la malla. Todos los controles geométricos se pagan en esas marginales.

La suma de las distancias truncadas falla al umbral uno con probabilidad $O(n^{-J-7+\delta})$. Si la suma es menor que uno las distancias son las verdaderas y toda cadena cambia a lo sumo $n^{-1/3}$. El paso al máximo no pierde la cantidad de cadenas. Con los errores de redondeo se obtiene $D_X\le n^{-3/10}$ salvo probabilidad $\le C_Jn^{-J-6}$. El acoplamiento se escoge antes de fijar el orden de momento.


## 5. Momentos, mensurabilidad y alcance

El paso a (6) no es circular. Para cualquier $\xi>0$, por (3) a orden uno se pueden acotar los dos supremos compensados por $C_\xi n^\xi$ con probabilidad conjunta mayor que $3/4$. Para $n$ grande la intersección con el éxito anterior tiene probabilidad positiva. Allí
$$
 \Phi+(y-x)^2/(t-s)=(A^+-\mathcal L)-U_A+U_{\mathcal L}.
$$
Dividir por $1+(t-s)^{1/3}$ permite usar los tres controles. El supremo del lado izquierdo con ese divisor es determinista. Se concluye (6) antes de volver a tomar momentos en todo el espacio. El costo en norma $p$ del fallo es a lo sumo $C_{\xi,p,J} n^{\xi-(J+6)/(2p)}$ por Hölder con $2p$. La elección indicada de $\xi$ da $-(J+6)/(3p)$. En un compacto fijo con $J=0$ entra toda la consulta para $K$ grande, el divisor es acotado y el piso entero de $n$ sólo altera la constante de (2).

Los mayorantes medibles de [383] bastan para las cotas. También se pueden tratar directamente los supremos. A parámetros fijos hay un conjunto finito de filas relevantes y casi seguramente finitas marcas en la franja temporal. Fijados el conteo y los órdenes se separan celdas por los pisos y las comparaciones con los tiempos de marcas, incluidas las igualdades. En cada celda el premio sin centro es constante. Sobre un compacto determinista se reemplazan las desigualdades estrictas por márgenes cerrados $1/j$ y se toma la unión numerable. En cada problema cerrado, las restricciones dependen continuamente de los parámetros de las marcas y la función a maximizar del paisaje y los argumentos. La proyección de las restricciones cerradas sobre los datos es cerrada por compacidad de las consultas. Esto da también mensurabilidad del acceso y del supremo con cada convención.

Finalmente la desintegración en un paisaje común y el producto condicional numerable permiten una sucesión determinista de experimentos. Cada uno conserva su ley ordinaria. La uniformidad en dirección y fase es exterior. Los supremos crudos están cubiertos con el indicador de acceso simultáneo y la definición cero en su complemento. Los perfiles, las conversiones a otras escalas y el acoplamiento simultáneo en distintas direcciones quedan fuera del resultado de [399].
