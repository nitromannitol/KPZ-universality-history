# Revisión adversarial de [259] · Diferencias por envolvente

**14 de diciembre de 2026. Dictamen favorable a (1)–(4) y a la programación dinámica.** Revisé [259](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), SHA-256 abreviado ec151407a3e9dedd. Hay que distinguir explícitamente dos convenciones para $Z_i$ en inviabilidad. Además, si «a toda distancia» incluye $j-i=1$, la tabla requiere un complemento de una línea. Doy los dos ajustes abajo. Ninguno cambia las estimaciones. El resultado controla el cálculo en volumen finito y el error de cambiar de piso. Sigue abierta la suma asintótica de las interacciones en la raíz creciente.

## 1. Inversión y convención en inviabilidad

Para cualquier función $A\mapsto D_A$ en los subconjuntos de $[m]$, el coeficiente de $D_A$ en $\sum_{T\subseteq U}u(T)$ es $\mathbf1_{\{A\subseteq U\}}(1-1)^{|U\setminus A|}$ con $0^0=1$. En la diferencia de cuatro intervalos de (1) el coeficiente de $u(T)$ para $T\subseteq[i,j]$ es $\mathbf1_{\{i,j\in T\}}$. Esto da el signo menos de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md), ae6c38970910ce94, incluyendo $S=\varnothing$. En particular
$$
 D_{[m]}=\sum_{i=1}^m D_{\{i\}}-\sum_{1\le i<j\le m}\delta(i,j\mid[i+1,j-1]).
$$
Todos los máximos siguen evaluados en la palabra completa. Sólo se limita el conjunto de letras exigidas.

**Precisión de §1, línea 23.** [142, §1](142_reduccion_a_una_pareja_de_vecinas.md), b6e1f399152abcd5, hereda de [141, §1](141_interaccion_de_filas_no_consecutivas.md), 3278f133bd31a67e, la anulación en inviabilidad de la caja completa. La frase «con la convención de [142]» es falsa si se refiere a esos valores en vez de al signo. Para $m=2$ y palabra $2\,1$, $L=L_{\{1\}}=L_{\{2\}}=1$ y $L_{\{1,2\}}=-\infty$. En [259] resulta $u(\{1,2\})=1$ y $Z_1=-1$. El $Z_1$ con anulación conjunta sería cero. Basta decir «La contribución de las envolventes de dos filas es $-Z_i$, donde $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ se calcula con los pisos de esta nota». Así la identidad algebraica de [142, (2)] sigue vigente palabra por palabra, como se afirma inmediatamente después. La comparación de valores en media se hace correctamente en §4.

## 2. Anulación

En viabilidad completa, el primer criterio anula por pares los sumandos de $u(T)$ pues $L_A=L_{A\cup\{i\}}$. En el segundo, fijada la misma marca de fila $p$, para cada $A\subseteq T$ se tiene
$$
 L_A=L^{\rm izq}_{A\cap[1,p-1]}+1+L^{\rm der}_{A\cap[p+1,m]} .
$$
El primer máximo usa el prefijo estricto en posiciones y filas $\le p$ y el segundo el sufijo estricto en posiciones y filas $\ge p$. La hipótesis da una descomposición óptima y cualquier par de competidores concatena. Cada término omite al menos una de las dos variables extremas de $T$, así que se anula su diferencia mixta. Esto admite $p\in T$ y varias copias de la misma letra a ambos lados.

Para la envolvente basta la condición de los dos encuentros. Se intercambian las porciones estrictamente posteriores a la marca común. Los requisitos de $S$ por debajo de esa fila se cumplen antes, los superiores después y la propia fila queda visitada. El primer intercambio da $L_S+L_{S\cup\{i,j\}}\le L_{S\cup\{i\}}+L_{S\cup\{j\}}$ y el segundo la inversa. Sirven óptimos y marcas distintos en las dos comparaciones.

## 3. Ejemplos y distancias

En $1\,2\cdots m\,1^a$, $a>m$ entero, la pérdida para cada subconjunto no vacío de $T_0$ es la misma constante $a+1-m$. La transformada de esa constante con el valor en vacío sustituido por cero da $(-1)^{|T|+1}(a+1-m)$. Los términos con $1\in T$ se anulan por el primer criterio. Quedan exactamente $2^{m-1}-1$ términos no nulos. Con interior no vacío y ambas puntas en $T_0$, las cuatro pérdidas de (1) son iguales.

Para toda la tabla supuse $d\ge1$, $a\ge3$ enteros. En $U\,i\,U$ una cadena que cobre $i$ conserva a lo sumo la segunda $U$ además de $i$. Si omite $i$, sólo una letra puede repetirse al pasar de la primera $U$ a la segunda. El máximo $d+1$ se alcanza por $i\,U$ incluso para $d=1$.

- En la primera palabra, bajo el requisito de $S$, usar algo del bloque $p^a$ da como máximo $d+a+1$ por $U\,p^a\,p$ y excluye ambas puntas. Fuera de ese bloque se logran $d+3$ aun con ambas puntas por $i\,U\,j\,p$. Resulta $\delta=a-2$.
- En la segunda, usar alguno de los primeros $j,p$ excluye $i$ y la segunda $U$. En ese caso, después de la primera $U$ hay a lo sumo $a+3$ cobros, pues la última $j$ es incompatible con la primera $p$ y el bloque $p^a$. Se alcanza $d+a+3$ con la primera $j$, la primera $p$ y todas las $p$ posteriores. Sin el primer par $j,p$, después de $U\,i\,U$ se añaden a lo sumo $a+1$ cobros libres o dos al exigir la última $j$. Ambos topes se alcanzan tras $i\,U$. Así el máximo con $i$ es $d+a+2$ y con ambas puntas es $d+3$. Resulta $\delta=1-a$.

**Alcance del título.** La tabla cubre $j-i=d+1\ge2$. La primera fila no se extiende sustituyendo $d=0$, pues ahora $i$ es compatible con el bloque $p^a$. Para $i=1,j=2,m=3$ y $S=\varnothing$ bastan las palabras viables $3\,3\,3\,1\,2\,3$ y $2\,2\,2\,1\,2\,1\,1\,1\,3$. En el orden de las cuatro columnas de (2) dan $(4,3,3,3)$ y $(5,5,5,3)$, respectivamente. En la primera, cobrar una punta excluye las tres primeras letras. En la segunda, el único $2$ posterior a un $1$ fuerza la cadena $1\,2\,3$ si se piden ambas puntas. Los dos signos son $+1$ y $-2$ para $\delta$. Cada palabra concreta de longitud $x$ tiene probabilidad $e^{-mV}V^x/x!>0$ cuando $V>0$. Esto no da una cota asintótica inferior significativa.

## 4. Recurrencia, sumas y errores

Con $A$ fijo, tras cada prefijo el estado $F_p$ es la mejor longitud acabada en $p$ que cumple $A\cap[1,p]$. Se inicializa $F_0=0$, $F_p=-\infty$ para $p>0$. Sea $b_v=\max(\{0\}\cup(A\cap[1,v-1]))$. Al leer $v$ sólo cambia
$$
 F_v^{\rm nuevo}=\max\left(F_v,\ 1+\max_{b_v\le p\le v}F_p\right).
$$
El lado derecho usa estrictamente el prefijo anterior, también para $p=v$. Al retirar $v$ de una subsecuencia que la usa al final, su predecesor no puede saltar ninguna obligación de $(p,v)$. Recíprocamente cada estado finito de ese rango admite añadir $v$ y satisface cualquier obligación en $v$. Esto prueba el invariante y $L_A=\max_{p\ge\max(A\cup\{0\})}F_p$. El piso se aplica después de esta salida. Quedan cubiertas la palabra vacía, filas ausentes y repeticiones. Bastan $m(m+1)/2$ intervalos no vacíos y el vacío por palabra. La enumeración directa de palabras a conteo fijo aún tendría $m^x$ términos.

Como control auxiliar, comparé esa recurrencia con la enumeración de todas las subsucesiones para toda palabra de longitud $0$ a $6$ en $1$ a $4$ filas y de $0$ a $5$ en $5$ filas. Coincidieron los 221634 valores de $L_A$ en 10594 palabras, 571 de ellas viables. Verifiqué además la inversión, las envolventes y las anulaciones aplicables. Contrasté las dos filas de (2) para $d\in\{1,\ldots,60,101,255,512\}$ y $a\in\{3,4,5,8,15,60,100\}$. La verificación general es la de §§1–3.

La ley condicionada al conteo se obtiene por superposición independiente a tasas iguales. La suma absoluta de los términos individuales de la transformada se acota por $x\sum_T2^{|T|}=3^m x$. Para las envolventes basta incluso $mx+2x\binom m2=m^2x$. Puesto que $\mathbb E[X\mathbf1_{\{X>h\}}]=\mu\Pr(X\ge h)$, Markov con $e^X$ da (4), también para $h=0$. El factor uno corresponde a la suma total con signos, incluidos los términos unitarios, pues ésta es $D_{[m]}\le X$.

Por [56, §2](56_forma_de_visitas.md), 86a13225ca7f4fb1, el tiempo mínimo de viabilidad es suma de $m$ exponenciales de tasa uno. Su momento exponencial a $1/2$ es $2^m$. En el fallo basta Cauchy–Schwarz con $\|X\|_2=\sqrt{\mu^2+\mu}$, sin independencia del fallo y $X$. Con $\mu=m^2\lambda$, ambas cotas de cambio quedan bajo
$$
 C\lambda m^4\exp\{-m(\lambda/4-\log(3\sqrt2))\}.
$$
Para $\lambda$ suficientemente grande esto es $\le C'\lambda e^{-\lambda/8}$ uniformemente en $m\ge1$, absorbiendo $m^4$ en $e^{(m-1)\lambda/8}$. Así se justifica la uniformidad final. Las cotas disponibles no implican sumabilidad absoluta por tamaño en volumen infinito ni control del resto asintótico al truncar la distancia.
