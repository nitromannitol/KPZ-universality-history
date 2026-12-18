# Revisión adversarial independiente de [394] · Pruebas exactas de las diferencias de la hoja

**15 de diciembre de 2026. Dictamen favorable** para [394](394_pruebas_exactas_para_las_diferencias_de_la_hoja_de_airy.md), SHA-256 `59b55d2e36f0b7bb8f849e546ba3e71872dfeca1fad4cc5daf385b759233e8f0`. Verifiqué (1)–(4) en la versión que explicita el acoplamiento bilateral, la posición del punto inicial respecto de todas las ventanas y el alcance de los umbrales variables. No encuentro una laguna pendiente. La reducción es exacta para las listas deterministas indicadas en la nota y en la ley del ensamble verdadero.

## 1. La operación sobre funciones y la selección medible

Fijo un intervalo compacto no vacío $I$. En $C(I)^{\mathbb N}$, con las coordenadas dotadas de la norma uniforme, cada mapa $F\mapsto\max_B F_n$ es continuo para $B$ cerrado no vacío. El límite superior $d_B$ es boreliano con valores extendidos. La hipótesis excluye $+\infty$ en cualquiera de las celdas. Para $d_B$ finito, cada vecindad del límite superior contiene infinitos términos. Se puede elegir el primer $n_k>n_{k-1}$ que verifica la desigualdad estricta de la nota mediante una búsqueda numerable medible. Para un índice fijo, el evento de que el maximizador más a izquierda sea $\le x$ coincide con la igualdad del máximo en $B\cap(-\infty,x]$ y el de $B$, tomando el máximo vacío como $-\infty$. La selección sigue siendo medible al sustituir $n_k$, y también su límite inferior. Los indicadores de retención en una enumeración determinista de celdas codifican la lista, incluso si está vacía.

Para cada celda retenida, $z_B$ pertenece a $B$ y es límite de una subsucesión de los maximizadores elegidos. En ella $F_{n_k}(u_k)\to d_B$. Por continuidad de $f$, sin hipótesis de equicontinuidad de los $F_n$,
$$
 d_B-f(z_B)\le L(f):=\limsup_n\max_I(F_n-f).
$$
En sentido inverso, a profundidad fija $p$ la partición es finita, luego el límite superior del máximo es el máximo de los límites superiores. Cada celda omitida aporta $-\infty$ porque $f$ es acotada. Para las demás,
$$
 \limsup_n\max_B(F_n-f)\le d_B-\min_B f
 \le d_B-f(z_B)+\omega_f(2^{-p}|I|).
$$
Tomando el supremo sobre todas las celdas retenidas y dejando crecer $p$ se obtiene (1). Si no se retiene ninguna celda, $L(f)=-\infty$. Si $I$ es puntual basta una celda. Un prefijo finito puede cambiar los representantes elegidos y no cambia la identidad. La misma lista funciona para **toda** $f$ continua. En particular no hay que elegir la subsucesión en función de la curva que se remuestrea.

## 2. Fuente primaria, signos y niveles absolutos

Cotejé [Dauvergne y Virág, v4, teorema 14.2, (14.3)–(14.4), pp. 108–110](https://arxiv.org/pdf/2104.08210v4#page=108). La primera curva es la parabólica, según [§3, pp. 30–31](https://arxiv.org/pdf/2104.08210v4#page=30). La fuente acopla la hoja entera con un ensamble. Para $a>0$ racional usa partida $(-\sqrt{n/(2a)},n)$. Para $-a$ usa la misma partida con las líneas $\mathcal A_i^*(x)=\mathcal A_i(-x)$ y los destinos reflejados. La identificación conjunta de esas líneas es parte de la prueba de (14.7)–(14.8). La mera igualdad de la primera curva con $S(0,\cdot)$ no garantizaría por sí sola ese acoplamiento. La versión dictaminada exige expresamente el del teorema.

Por [DV, v4, (2.1)–(2.3), pp. 25–26](https://arxiv.org/pdf/2104.08210v4#page=25), los índices se recorren de $n$ hacia uno y los tiempos de salto son débiles. En una curva continua, el tramo final desde $x$ hasta $u$ aporta $H(u)-H(x)$, aun cuando $x=u$. La puntuación hasta $(x,2)$ usa todas las líneas desde $n$ hasta dos. Es $Y_n(x)$, calculable con las líneas inferiores. La optimización en un simplex compacto fijo de tiempos reparametrizados da una función continua de $x$ y medible de las líneas. Así la fórmula del máximo corrido para $D_n$ lleva signo menos ante $H(x)$. Se omiten las profundidades con $n<2$ o partida posterior al punto inicial. Para cada pareja de racionales, (14.3) estabiliza las diferencias de las últimas pasadas completas. Al descontar $H$ se obtiene la convergencia de los incrementos de $D_n$ a los de $M_a$. Un mismo evento vale para los racionales y el encierro monótono entre racionales da la convergencia para destinos reales, por continuidad de la hoja.

El promedio de (14.4) en la fuente es bilateral. La adaptación unilateral de [394] es válida por la mezcla de la curva compensada, explicitada al [final de la prueba de DV, p. 110](https://arxiv.org/pdf/2104.08210v4#page=110) y comprobada también en [Corwin y Sun, v2, definición 1.11 y proposición 1.13, p. 4](https://arxiv.org/pdf/1405.0464v2#page=4). En particular las traslaciones de pasos uno y menos uno son ergódicas. Hay integrabilidad por [DV, teorema 6.8, p. 53](https://arxiv.org/pdf/2104.08210v4#page=53). Para $X_a(x)=S(a,x)+(x-a)^2$ el promedio en la nota es
$$
 S(a,t_0)-N^{-1}\sum_{k=1}^N X_a(-k)\longrightarrow S(a,t_0)-m_0.
$$
El signo de la parábola y el de $m_0$ al despejar son correctos. Se desechan los finitos términos con $-k>t_0$. Para cada $k$ restante se recupera la diferencia por (14.3) tomando primero la profundidad suficiente para esa pareja. Sólo se consulta la primera curva hasta $t_0$, que precede a todas las ventanas. No se precisa una profundidad simultánea para $k$ sin cota. Esto prueba la mensurabilidad exterior del nivel inicial. Para un $t_0$ real determinista anterior se puede usar continuidad desde racionales anteriores y para un origen positivo real se pasa por continuidad en el origen.

En la lectura negativa, el promedio avanza hacia $+\infty$ en la variable física. El término del tramo final es $H(-u)-H(-x)$ en la variable reflejada. Al regresar se mantienen la resta de $H$ en el máximo y la desigualdad inferior para $H$ en (4). No se invierte el signo de una línea ni se toma una copia independiente. Para duración $s>0$, en [DV, (6.6) y definición 6.6, p. 52](https://arxiv.org/pdf/2104.08210v4#page=52) el parámetro de escala es $s^{1/3}$. Con origen base $x_*$, las abscisas vuelven a $x_*+s^{2/3}z$ y las alturas se multiplican por $s^{1/3}$, que es positivo.

## 3. Del límite superior a la lista exterior

Sea $a>0$ racional y $t_0\le r\le t$ en el orden de lectura. La resta $F_n=Y_n-D_n(t_0)$ es exterior como variable en $C([r,t])$, incluso si $r,t$ están dentro de las ventanas. La cota necesaria es
$$
 \sup_{[r,t]}F_n\le D_n(t)-D_n(t_0)+\max_{[r,t]}H.
$$
Aunque se use $H$ para demostrarla, el suceso de que $\limsup_n\max_{[r,t]}F_n<+\infty$ pertenece al exterior por su propia definición. Su probabilidad es uno. Se puede dar una versión vacía en el fallo y usar, donde corresponda, versiones medibles de los límites racionales. Al separar el máximo corrido en el tramo hasta $r$ y la parte en $[r,t]$, el primer incremento converge. El límite superior del máximo de ambos es el máximo del límite del primero y el límite superior del segundo. Con (1) aplicada a la curva real se obtiene (3), incluido el caso en que la segunda contribución sea $-\infty$. Esto comprende $r=t$.

Para verificar el cruce, sean $0<a_1<a_2$ racionales y $t_0\le u$ racionales. A profundidad común grande, las partidas están en el mismo nivel y la de $a_1$ está a la izquierda. Los caminos desde la primera hasta $u$ y desde la segunda hasta $t_0$ se tocan al invertir el orden de sus extremos. Intercambiar colas conserva la suma. Por (14.3) y continuidad en los argumentos,
$$
 S(a_1,u)-S(a_1,t_0)\le S(a_2,u)-S(a_2,t_0).
$$
El mismo sentido vale para los incrementos de $M$ pues se resta la misma diferencia de $H$. Tomando $a_n\uparrow a$ racionales positivos los incrementos en $r$ y en $t$ llegan a los respectivos incrementos buscados por supremo. El supremo en $n$ del máximo de (3) se separa en los dos supremos. El nivel que se suma a **todas** las listas es $M_a(t_0)$, incluido para $a$ irracional. Usar $M_{a_n}(t_0)$ por separado exigiría una monotonía de niveles absolutos que aquí no se ha supuesto. La unión numerable da exactamente (2). Para $a<0$ se aproxima $|a|$ desde abajo en la lectura reflejada. Con $a=0$ todo incremento es cero y basta la lista vacía.

En una colección numerable determinista se consideran los pares y las sucesiones racionales necesarios en una intersección numerable. Si no hay punto anterior común se usa uno por par. En un tramo exterior, la evaluación de $H$ en los $z_j$ exteriores aleatorios es medible por continuidad de la restricción. El segundo argumento de (2) es entonces exterior, aunque el primer argumento pueda depender de una ventana anterior.

## 4. Umbrales e interpretación de la prueba

Con $r=t_0$ anterior a la consulta y a todas las ventanas, en el evento de (2) se tiene para cada nivel real $u$
$$
 \{M_a(t)\le u\}
 =\{M_a(t_0)\le u\}\cap\bigcap_j\{H(z_j)\ge e_j-u\}.
$$
La equivalencia usa la desigualdad débil y conserva igualdades aunque ningún índice realice el supremo. Las listas no dependen de $u$. Eventuales umbrales distintos por consulta, incluidos todos los puntos de una partición prefijada, se pueden insertar después de fijar el evento de probabilidad plena. Se tienen condiciones exteriores y barreras fijas al condicionar cuando el umbral es fijo o exterior, o al tratarlo como parámetro adicional. Si se sustituye un umbral que lee la parte interior, subsiste la igualdad puntual y ya no se garantiza esa mensurabilidad. Tener sólo $t_0$ en una brecha entre ventanas tampoco garantizaría que el nivel inicial sea exterior. La redacción final distingue ambos asuntos.

La identificación se obtiene para la ley verdadera. Una posterior expansión de medidas puede operar en las pruebas ya codificadas. El argumento no requiere que la identidad de la hoja se mantenga en trayectorias arbitrarias tomadas de una medida auxiliar.

## 5. Procedencia local

Para el antecedente de [393, §1](393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) consulté en lectura [N340, §7](../../avances/auditoria_kpz/lecturas/potencia_matriz.md) `8a0facb392489219`, [N349, §5](../../avances/auditoria_kpz/lecturas/revisar_matriz.md) `9c9462615b84e521` y la fila LZ6 de [DEPENDENCIAS.md](../../avances/auditoria_kpz/DEPENDENCIAS.md) `91d9639fcf0bcb80`. LZ6 corresponde a los niveles, el máximo corrido, la propagación y la aproximación en probabilidad del corte anterior. La selección medible de (1) y la unión por orígenes ordenados que da ahora (4) exacta se verificaron aquí de manera independiente.
