# N361 · Lectura adversarial de la traslación de la hoja

15 de diciembre de 2026, Santiago. Lectura independiente de [N361](../alternativas/trasladar_hoja.md), con [N348, §§1 y 9](../alternativas/potencia_campo.md) tomado como premisa solamente para OSBD. Las referencias a líneas locales son del corte identificado en §7.

## 1. Fallo y límites

**Dictamen interno favorable** para (Traslación) en $C(D)$, (Nivel uniforme), (Franja) con $0<\nu<1$ y la deducción de (Rectángulos del campo) desde N348. No encontré una objeción sustantiva. El orden de las líneas, los saltos múltiples y la restricción del cambio a partes disjuntas son esenciales. En tiempos variables doy en §5 el argumento de independencia de los datos exteriores cuando sus intervalos se superponen entre sí. La última frase de N361, línea 241, señala correctamente el límite de esa unión para ínfimos.

Esta lectura no acredita una comparación en variación total del campo de OSBD con el paisaje, ni traslaciones por funciones arbitrarias de las dos coordenadas. Tampoco presupone una ley de paisajes condicionada al punto de maximización. La eventual mejora a exponente uno en tiempos variables queda fuera de este dictamen.

## 2. Proceso en todo el intervalo, líneas 24–75

**La palabra de RSK.** Para dos funciones desde cero, $m(t)=\min_{[0,t]}(f-g)$, [DOV (17)–(18)](https://arxiv.org/pdf/1812.00309v7#page=22) transforma $(f,g)$ en $(f-m,g+m)$. Según [O'Connell y Yor (4)–(8)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=3), $\Gamma_2(f,g)=(g+m,f-m)$. Si $h_1=f_1$ y $h_j=h_{j-1}\otimes f_j$, después del barrido cronológico $1,\ldots,n-1$ queda al fondo $h_n$ y en la posición $j-1$ queda $f_j+h_{j-1}-h_j$ para $2\le j\le n$. Es exactamente la lista a la que O'Connell y Yor aplican $\Gamma_{n-1}$. Iterando se obtiene la lista final de $\Gamma_n$ invertida. Los barridos de longitudes $n-1,n-2,\ldots,1$ invierten la lista de etiquetas usando tantas transposiciones como inversiones. Si la composición se escribe de derecha a izquierda, también la palabra invertida es reducida para la misma permutación.

La preservación de los valores para *todas* las parejas escalares se ve directamente. Para $(f,g)$, sea $M(t)=\max_{[0,t]}(g-f)$ y $m_{xy}=\max_{[x,y]}(g-f)$. En las líneas transformadas el máximo del nuevo hueco inferior menos superior es
$$
  \max_{[x,y]}(g-f-2M)=m_{xy}-M(x)-M(y).
$$
Cuando $M$ es constante en el tramo la identidad es inmediata. Si aumenta, el primer regreso a $M(x)$ realiza el máximo $-M(x)$ y $m_{xy}=M(y)$. Las correcciones de los valores extremos se cancelan al sumar incrementos. En cada barrido se optimiza en esas dos líneas entre su entrada y su salida, permitiendo tiempos iguales. Así se recupera el caso escalar de [DOV, proposición 4.1 y lema 4.2](https://arxiv.org/pdf/1812.00309v7#page=23). El reescalado de N361 coincide con [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3), que da el acoplamiento uniforme en compactos, también en el rectángulo extendido hasta $X'$.

**La ley de curvas.** En [DOV p. 14](https://arxiv.org/pdf/1812.00309v7#page=14), los datos iniciales $i\epsilon$ son incompatibles con el orden decreciente impreso. Es correcto evitar esa descripción. En [O'Connell y Yor, (2)–(3)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=2) la cámara es creciente. Su [teorema 7 y ecuaciones (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9) identifican la ley del proceso. Las fórmulas de entrada se leen sobre esa cámara, donde se define la transformada. El indicador de cámara importa, pues integrar el cuadrado de Vandermonde sobre todo el espacio libre contaría $n!$ copias. A tiempo $u>0$ pesa $C_u h(B(u))^2$. La trayectoria desde allí hasta $v$ pesa $h(B(v))/h(B(u))$ por supervivencia estricta hasta $v$. El producto sobre los brownianos originales, tras invertir las coordenadas, es
$$
 C_u\Delta(B(u))\Delta(B(v))
 \mathbf1_{\{B_1>\cdots>B_n\ \text{en }[u,v]\}}.
$$
La expresión vale para eventos de toda la trayectoria en ese intervalo, aunque recurran a los óptimos anteriores a la rampa. La traslación común inicial de $D$ garantiza $u=\bar x_0>0$ en cada $n$. No se necesita una cota uniforme para $C_u$.

**Concentración.** En cada malla, el producto de Vandermondes restringido al orden estricto tiene logaritmo cóncavo en su soporte. Para una evaluación lineal $U$, completar cuadrados usa el vector $\operatorname{Cov}_0(B,U)$ y $s^2=\operatorname{Var}_0(U)$ de la ley libre. Integrando la gaussiana desplazada por el vector multiplicado por $\lambda$ contra el peso se obtiene una función logcóncava de $\lambda$. En efecto la integración por cuantiles de N361 es válida en cada sección de masa positiva, continua en el interior de su intervalo. El soporte sigue siendo convexo tras proyectar y la gaussiana domina el crecimiento polinómico en cada integración. La tangente en cero del logaritmo da
$\log\mathbb E e^{\lambda U}\le\lambda\mathbb E U+s^2\lambda^2/2$.
En mallas anidadas se llega al orden débil excepto por la posibilidad de igualdad en un nodo, nula para una unión numerable de tiempos fijos. El primer contacto interior de dos líneas libres sin cruce posterior es nulo por Markov fuerte y reflexión. También lo es el contacto en los extremos. El límite del denominador es positivo a $n$ fijo por la probabilidad positiva de separación inicial seguida de oscilaciones pequeñas. La dominación gaussiana con factores polinómicos y exponenciales permite pasar también los primeros momentos.

## 3. Prueba de profundidad y empates, líneas 76–135

Codifico cada óptimo por su vector de tiempos de cruce de $j+1$ a $j$, con tiempos coincidentes admitidos. El premio es continuo en el simplex compacto. Para dos óptimos, mínimo y máximo coordenada a coordenada son factibles y la suma de ambos premios no cambia, por la fórmula de los huecos o sumando las partes comunes. Para dos parejas ordenadas en ambos extremos siguen siendo factibles respectivamente para la primera y la segunda. Por tanto ambos son óptimos en sus respectivos problemas. En una misma pareja se puede escoger un óptimo que maximice cada tiempo y tomar el máximo de esos finitísimos vectores. Se obtiene el mayor vector de salto, que en cada tiempo presenta el mayor índice después de efectuar los saltos de ese instante. Es el óptimo derecho de [DOV, lemas 3.5–3.6](https://arxiv.org/pdf/1812.00309v7#page=19). Esto cubre orígenes o salidas repetidos y el caso de un rectángulo degenerado. La igualdad de los máximos con y sin la restricción cerrada sobre un tiempo prueba la medibilidad usada en N361.

En particular con los saltos ya efectuados, $K_n>k$ obliga a cruzar de $k+1$ a $k$ después de $\hat a$. Incluso si la trayectoria salta sobre $k$ o cruza al tiempo final, puede pasar por $k$ durante un intervalo nulo. Sea $z$ el tiempo reescalado de cruce. Al prolongar el prefijo por la línea $k$ o anticipar el sufijo en la misma línea, se obtienen
$$
 \begin{aligned}
 S_n(X,Y)&=F_k^n(X,z)+G_k^n(z,Y)
       \le F_k^n(X,Y)+G_k^n(a,Y),\\
 G_k^n(a,Y)&\le S_n(X',Y)-F_k^n(X',a).
 \end{aligned}
$$
En la segunda desigualdad se concatena un prefijo desde $X'$ que cabe para todo $n$ suficientemente grande, fijando $X'>X$. Los términos afines de $F+G$ suman $-2n^{2/3}-2(y-x)n^{1/3}$, el centro de $S_n$.

Verifiqué en [DOV v7, (32) y proposición 6.1](https://arxiv.org/pdf/1812.00309v7#page=30) la definición de $F_k^n$ y el orden de los cuantificadores. Con $\beta=2\sqrt{2}(\sqrt{X'}-\sqrt X)>0$, el incremento de los dos $F$ tiene término principal $\beta\sqrt k$ y resto determinista $2aX'-2YX$. Tomo tolerancia $\beta\sqrt{k}/8$ en cada $F$. Para todo $k$ grande, salvo dos errores cuyas probabilidades límite superior suman en $k$, queda
$$
 S_n(X',Y)-S_n(X,Y)\ge \tfrac12\beta\sqrt k
       \quad\text{si }K_n>k.
$$
El último suceso de diferencia tiene límite superior acotado por la probabilidad en el cerrado del límite, de orden $k^{-2}$ por su cuarto momento según [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58). Se obtiene exactamente
$$
 \sum_k\limsup_n\mathbb P(K_n>k)<\infty,\qquad
 \sup_m\limsup_n\mathbb E(K_n\wedge m)<\infty.
$$
No se requiere $\limsup_n\mathbb E K_n<\infty$. El argumento evita depender del factor dos en la notación de tiempos que precede a DOV (47).

## 4. Cambio adaptativo y costo, líneas 118–185

Para una trayectoria que entra en las $k$ primeras curvas al tiempo reescalado $z_*$ y acaba en $y$, el incremento en unidades de $S_n$ es exactamente $\psi(y)-\psi(z_*)$. Se considera la entrada en el origen si empieza dentro, y $\psi=0$ antes de $a$. La fórmula vale porque los índices son no crecientes y cada tramo añadido termina donde empieza el siguiente. Como $\psi\ge0$, ningún competidor gana más que $f(y)$. Si $K_n=k$, todos los óptimos de todas las parejas terminan de entrar a más tardar en $a$. Todos ganan $f(y)$ y ningún camino subóptimo alcanza el máximo. En particular $K_n$ se recupera de la imagen, aunque haya saltos simultáneos en $a$ o intervalos de pendiente cero. Las imágenes para $k$ distintos son disjuntas. Cada traslación fija es un homeomorfismo del espacio ambiente de curvas y sus imágenes de borelianos siguen siendo borelianas.

La parte de puente entre los nodos de la función lineal a trozos permanece invariante bajo el corrimiento de la cuerda. En una pieza de longitud $h$ en coordenadas $z$, la varianza libre en altura reescalada es $2h$. Si el incremento libre vale $d$ y el corrimiento es $h\psi'$, el logaritmo del cociente de las densidades en la imagen y el origen es
$$
 -\frac{(d+h\psi')^2-d^2}{4h}
      =-\frac12\psi'd-\frac14 h(\psi')^2.
$$
La pendiente determinista de $A_i^n$ desaparece al sumar por $\int\psi'=0$. La separación estricta entre $k$ y $k+1$ se conserva porque se sube la primera de esas dos y el resto de los huecos es idéntico. Los factores en $u,v$ se mantienen. Se obtiene (Densidad) con los dos signos negativos, sobre cualquier conjunto ordenado, sin pedir que la imagen cubra la cámara.

El costo lineal $V_k$ tiene varianza libre $k\eta^2/2$. Según [DOV, teorema 2.5](https://arxiv.org/pdf/1812.00309v7#page=16), el orden y la inversión con negación de la ley de cámara, $m_i=\mathbb E W_i(1)$ satisface $|m_i|\le C\sqrt n$. La ley a tiempo fijo da $\mathbb E W_i(t)=m_i\sqrt t$. Derivando dos veces el término correspondiente de $\mathbb E A_i^n(z)$ resulta $-m_i n^{-1/2}\hat z^{-3/2}$. Restando una constante a la primera derivada en la integral contra $\psi'$ se obtiene $|\mathbb E V_k|\le C_D k\eta$. Además para $\eta>0$,
$$
 \mathbb P\left\{\max_{1\le k\le n}
       ((V_k-\mathbb E V_k)/\eta-k)>t\right\}
 \le\sum_{k\ge1}e^{-(t+k)^2/k}\le C e^{-2t},\qquad t\ge0 .
$$
No hay condicionamiento por $K_n$. Restringir primero a $K_n\le m$, aplicar el cambio en cada parte y usar $(1-e^{-s})_+\le s_+$ cuesta a lo sumo
$$
 \mathbb P(K_n>m)+C_D(\eta+\eta^2)(1+\mathbb E(K_n\wedge m)).
$$
Se acota un signo de la diferencia, y el complemento acota el otro. A $m$ fijo se pasa a tests continuos en $[0,1]$ por integración de capas y a la hoja por convergencia débil. Luego $m\to\infty$ elimina el primer término por §3. El supremo sobre tests continuos da la variación total por regularidad de las dos leyes en $C(D)$. El caso $\eta>1$ usa la cota uno. Para $f$ de signo arbitrario, las dos variaciones crecientes cuestan a lo sumo $|f(Y_0)|+\sqrt{|J|}\|f'\|_2$ en la suma de sus supremos y $\sqrt2\|f'\|_2$ en derivadas. Trasladar ambas leyes por la misma función permite restar la variación negativa. La interpolación por cuerdas converge uniformemente y Jensen controla las normas de derivada. El intervalo puntual requiere sólo las dos rampas. Para intercambiar extremos se usa inversión espacio-temporal y traslación del tiempo por [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54).

## 5. Familias, tiempos y desintegración, líneas 187–230

Un funcional boreliano real equivariante $F$ satisface
$\mathbb P(b<F\le b+h)=\mathbb P(F+h>b+h)-\mathbb P(F>b+h)$.
Así (Traslación) basta incluso si $F$ no es continuo. El supremo sobre un gráfico arbitrario de puntos y niveles acotados inferiormente es 1-Lipschitz y finito por compacidad y no vacuidad. Si los niveles descienden a $-\infty$, ningún campo continuo pasa todos los techos y la franja es vacía. La estacionariedad de la hoja compensada bajo dos corrimientos independientes de posición se sigue de la traslación común y de la inclinación de [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54). Su corrección determinista se incorpora a los niveles. Para duración $d$, un cuadrado de lado $d^{2/3}$ recibe el costo $C h d^{-1/3}$.

Como $\inf_{\mathcal K}(t-s)>0$, hay una partición en una cantidad fija de grupos con cortes $u<v$ y márgenes positivos uniformes. En cada grupo puede haber muchos intervalos $(s_i,u)$ solapados y otros tantos $(v,t_i)$. Para una lista finita se ordenan los tiempos distintos, incluidos $u,v$, y se usan las hojas de los intervalos consecutivos. Son conjuntamente independientes por [DOV, definición 10.1, II](https://arxiv.org/pdf/1812.00309v7#page=54). Las hojas exteriores completas requeridas se recomponen usando sólo las hojas consecutivas de su propio lado por el apartado III. Estas composiciones son medibles mediante supremos sobre posiciones racionales y evaluaciones en densos numerables. La hoja $(u,v)$ permanece independiente de *toda* la información exterior así generada. No se requiere independencia entre los grupos. La extensión a familias arbitrarias usa un subconjunto numerable denso del gráfico de consultas y niveles de cada grupo y continuidad de los campos. También se puede tomar el límite creciente de los máximos de listas finitas, pues los indicadores de pertenencia a $(b,b+h]$ convergen para una sucesión creciente incluso al alcanzar los extremos del intervalo.

En las tres duraciones del grupo, acotadas superior e inferiormente, [DOV, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) da directamente un control simultáneo del error parabólico por $Z(1+|p|+|r|)^{1/4}$, con $Z$ de todos los momentos. Para $R=\max(|p|,|r|)$ el premio antes de restar los niveles es a lo sumo $C-cR^2+CZ(1+R)^{1/4}$ y en $(0,0)$ al menos $-C(1+Z)$. Para necesitar $R>D$ con $D$ grande hace falta $Z\ge c'D^{7/4}$. Se paga ese fallo una sola vez por grupo, por la ley incondicional, antes de fijar los exteriores. En particular no se incluye el suceso de buen recorte entre los datos condicionados.

Al fijar los exteriores en el problema recortado, sus valores son acotados sobre los parámetros relevantes por continuidad y los márgenes. En cada uno de los $O_{\mathcal K}(D^2)$ cuadrados queda un máximo equivariante de la hoja central. La franja del máximo de una cantidad finita de números implica la franja de al menos uno de ellos. La unión no revela el punto de maximización ni divide por ninguna probabilidad de aceptación. Resulta
$$
 C_mD^{-m}+C_{\mathcal K}D^2 h\le C_{\mathcal K,\nu}h^\nu
$$
para $0<h\le1$, $D=h^{-(1-\nu)/2}$ y $m\ge 2\nu/(1-\nu)$. Esta cuenta es uniforme en el tamaño de la lista. Para el ínfimo de máximos, el rectángulo que realiza cada máximo puede variar con la consulta, lo que impide aplicar esa misma unión.

## 6. Consecuencias bajo N348, líneas 197–241

En el acoplamiento de [N348](../alternativas/potencia_campo.md), con ley ordinaria de los relojes, precio determinista en compactos interiores y fase determinista común, el error de los eventos de techo simultáneo se acota por
$$
 C T^{-p\rho_p}h^{-p}+C_{\mathcal K,\nu}(2h)^\nu .
$$
El primer sumando controla la norma uniforme. Si la norma es a lo sumo $h$, una discrepancia exige que el supremo de la referencia respecto de sus niveles caiga en $(-h,h]$. La elección $h=T^{-p\rho_p/(p+\nu)}$ da el exponente $p\nu\rho_p/(p+\nu)$. En una sola hoja se puede poner $\nu=1$, y en tiempos variables N361 toma $\nu=1/2$. Para $p=1$ salen $\rho_1/2$ y $\rho_1/3$ respectivamente. La interpolación y la lectura finita con piso $H^+$ se controlan en el mismo acoplamiento. Para el crudo se paga a lo sumo la excepción de acceso simultáneo en el compacto, $Ce^{-cT}$. Condicionar a un evento de acceso $E$ de probabilidad positiva modifica la probabilidad de cualquier prueba en a lo sumo $\mathbb P(E^c)$ por descomposición en $E,E^c$. Esta cláusula atañe a la ley de OSBD. Las familias infinitas mantienen los requisitos de medibilidad de N361 para las lecturas no continuas. No hay control simultáneo en una realización que recorra todos los precios.

## 7. Versiones cotejadas

| Fuente local | Modificación en Santiago | SHA-256 |
|---|---|---|
| [N361, líneas 1–242](../alternativas/trasladar_hoja.md) | 2026-12-15 05:45:26 −03 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| [N348, §§1 y 9](../alternativas/potencia_campo.md) | 2026-12-15 05:13:37 −03 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |

Las huellas web se refieren al **texto extraído de las líneas identificadas**, consultado el 15 de diciembre de 2026. El lector inicia en cero. Se concatenan los rangos inclusivos en el orden indicado, sin las etiquetas de línea y página, uniendo con espacios, reduciendo secuencias de blancos a un espacio y quitando blancos extremos. Se calcula SHA-256 del UTF-8 sin salto final. Estas huellas dependen del extractor y no identifican los bytes de los PDF.

| Fuente primaria | Fecha de versión | Líneas del lector web | SHA-256 del extracto |
|---|---|---|---|
| [Dauvergne, Ortmann y Virág, The directed landscape, arXiv v7](https://arxiv.org/pdf/1812.00309v7) | 2022-10-12 | 117–127, 622–642, 734–742, 904–932, 1055–1085, 1110–1119, 1385–1397, 1566–1595, 1600–1624, 3465–3484, 3493–3520, 3728–3741, 3836–3866 | `8be8d43fe2456cb71f7b967c60b65e0756fbfb21130cd2112f397d8c22f7d936` |
| [O'Connell y Yor, A representation for non-colliding random walks, ECP 7, pp. 1–12](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf) | Versión final aceptada 2001-07-28, publicada en 2002 | 68–76, 88–108, 392–428 | `098751cb7a7c280df6353db2a2201dc31c66e07f4e4d734479c00c5dbdefeafd` |
