# Revisión integral adversarial de la comparación abstracta

14 de diciembre de 2026, Santiago de Chile, UTC−03. Revisión interna independiente de refutacion_global_1. Las líneas incluyen las vacías. Calculé las huellas de los archivos completos y contrasté las fechas y claves con [VERSIONES.tsv](../VERSIONES.tsv). Reconstruí el argumento a partir de estas tres versiones antes de contrastarlo con lecturas previas.

| Fuente | Líneas | Modificación local del 14 de diciembre | SHA-256 |
|---|---:|---|---|
| [N002, interfaces](../prueba/70_interfaces.md) | 1–133 | 18:03:43 | 1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b |
| [N003, barreras](../prueba/71_barreras.md) | 1–113 | 18:06:35 | 34052a0a5bb94c282a69f42c080734bd3288ea45bb23774e04c2dc1e7c9f200a |
| [N004, transición](../prueba/72_transicion.md) | 1–88 | 18:11:30 | facb095b5bc658a279856730dfd699876f64a15104b50397d5b04df805c2aa2c |

**Dictamen.** Verifico la implicación N002, líneas 5–40, a la igualdad de las transiciones individuales en N004, líneas 58–76. Si la referencia es el paisaje dirigido, también verifico N004, líneas 78–87, tomando como resultado externo la caracterización de Dauvergne y Zhang. No encontré una primera línea inválida bajo las hipótesis escritas. El dictamen distingue la prueba abstracta de la comprobación de los insumos para OSBD y para el paisaje, que queda fuera de este examen.

La comparación muestrea un browniano bilateral de varianza 2, más Lebesgue en altura, independiente de cada campo. El control del paso es en promedio sobre cuatro desplazamientos independientes, con supremo **exterior** sobre la posición temporal determinista. La estimación de barreras es uniforme en sus formas. La de sustitución puede depender de $T>0$ fijo, de cotas para los datos iniciales finitos y de los cuatro intervalos fijos. Si varían las leyes, la uniformidad requiere las correspondientes constantes comunes de N002. No se usa presión, curvatura, Palm ni autorreproducción del campo bajo los cambios de escala.

## 1. Hipótesis que efectivamente se transportan

En N002, líneas 5–15, la acción al tiempo cero es la identidad. Para duración positiva, $\ell=t^{2/3}$, $B(x;y)=P_t(\ell x;\ell y)/\sqrt{\ell}$ y $\widetilde\beta(x)=\beta(\ell x)/\sqrt{\ell}$, se tiene, incluso tras sumar una constante cualquiera al perfil,
$$
 P_t h(y)-h(y)=\sqrt{\ell}\,X_{\widetilde\beta}(y/\ell),
 \qquad h(y)=z+\beta(y).
$$
Se usan traslaciones simultáneas de los dos argumentos espaciales y estacionariedad de los incrementos brownianos. No se necesita estacionariedad de $\beta$ en nivel. La ley de $B$ puede depender de $t$.

N002, líneas 17–40, distingue cuatro cosas. (Par) controla los dos signos en toda caja unitaria y para cada duración. (Est) da la ley conjunta de incrementos de salida sin inclinar y la media de la corriente al inclinar. (Tubos) da una sola familia de auxiliares por lista, independiente del browniano completo, con independencia conjunta entre grupos separados y coincidencia exacta por coordenada salvo excepción. (Adj) sólo se pide a $R$ e identifica un par de perfiles con niveles. La independencia temporal de restricciones con interiores disjuntos permite separar tramos adyacentes y también un tramo de toda la historia anterior.

### Control en el infinito y dos clases de recorte

En N002, líneas 46–60, sea $Z$ el supremo ponderado de los errores de las cajas enteras. Para $p>8$,
$$
 \mathbb E Z^p\le C_p\sum_{i,j\in\mathbb Z}(1+|i|+|j|)^{-p/4}<\infty .
$$
Los órdenes inferiores se deducen de uno mayor. Al volver a las variables originales, el peso se convierte, salvo una constante, en $t^{1/6}(t^{2/3}+|x|+|y|)^{1/4}$. Para el browniano, el máximo hasta radio $2^{n+1}$ dividido por $2^{3n/4}$ tiene norma de orden $p$ a lo sumo $C_p2^{-n/4}$. Se puede sumar. En adelante $Z$ también designa mayorantes obtenidos por sumas y polinomios de estos controles, con momentos uniformes para cada tiempo por separado.

Centrando en el destino, el argumento de la corriente para una deriva determinista de constante de Lipschitz a lo sumo 2 queda dominado por
$$
 -x^2+2|x|+Z(1+|x|)^{3/4}.
$$
En cero vale al menos $-Z$. Fuera de $C(1+Z)^2$ queda estrictamente por debajo de ese valor. Así el radio de todos los ganadores y el módulo de la corriente tienen momentos de todo orden. Recortar el intervalo de entrada a radio $D$ y la corriente a $[-D,D]$ cuesta $O_j(D^{-j})$ para todo $j$. Este recorte depende del núcleo completo y sólo independiza incrementos brownianos exteriores. El reemplazo de (Tubos) se usa después para separar también grupos de auxiliares. La confusión de ambos recortes dejaría sin justificación la factorización.

Para $0<t\le1$, la corriente en cero tiene normas acotadas tras dividir por $t^{1/3}$, y los incrementos de $P_t\beta$ son brownianos por cambio de escala en (Est). Se sigue (Salida) sin pedir independencia del nivel respecto de esos incrementos. Para $T>1$ fijo, la dominación en compactos de $P_T\beta$ se obtiene directamente de (Global) y del competidor cero.

### Borelianos, incluidas formas con picos

Para entradas continuas sublineales, los supremos del núcleo más la entrada se obtienen sobre racionales por continuidad. Son finitos bajo (Global) y se restringen a compactos comunes para destinos en compacto. Las evaluaciones racionales dan la medibilidad de la salida continua. Para espigas finitas la acción se reduce a máximos finitos. El evento de (Global) para una duración fija admite una definición numerable y se puede fijar una salida arbitraria fuera de él.

En N003, líneas 15–36, 43–51 y 84–105, las formas pueden ser hipógrafos cerrados medibles. Para $J$ compacto, $\psi$ continua y $c$ real, la condición
$$
 \sup_{x\in J}\{f(x-a)-\psi(x)\}\ge c
$$
equivale a que exista $x\in J$ con $(x-a,c+\psi(x))$ en el hipógrafo de $f$. El máximo se alcanza si es finito. La distancia al cerrado es medible en éste y continua en el punto, como se ve probando intersecciones con bolas abiertas. Su mínimo sobre $J$ se calcula en una parte numerable densa de $J$, y debe ser cero. Esto incluye los intervalos con un solo extremo activo. Si se compactifica la altura puede usarse la misma prueba con la coordenada vertical comprimida. Los ínfimos se tratan con $-g$. Para toda la recta se agotan compactos. El primer punto de máximo es medible comparando el máximo global con el de las partes cerradas a la izquierda de cada racional. Para las restricciones a ventanas de N004, línea 33, basta usar estos mismos tests en las intersecciones con la ventana. En particular las decisiones de malla son borelianas y las formas exteriores se pueden fijar antes de aplicar las cotas. La selección de picos no se reemplaza por evaluar $f$ sólo en racionales.

## 2. Respuesta de la corriente y cociclo

N002, líneas 64–73. Escribo $S$ para el largo de cada uno de los dos intervalos de inclinación, llamado $L$ allí. Cada incremento tiene varianza $2S$. La normalización es $-S(p^2+q^2)$. En la serie $H_S$ los exponentes con corrientes sólo codifican momentos. A grado $r$ los coeficientes de la inclinación normalizada tienen norma $L^b$ a lo sumo $C_{r,b}S^{r/2}$, por escalamiento gaussiano. Para $S\le S'\le2S$ se recorta la misma corriente a radio $S$ en ambos casos. En la expresión recortada el excedente de inclinación es independiente y de media uno. Por Cauchy–Schwarz en el evento de cambio, a cada grado el error es menor que cualquier potencia inversa de $S$. La suma sobre duplicaciones y un último intervalo comparable da un límite coeficiente a coeficiente con ese mismo tipo de error. En particular $H(p,q;0)=1$.

La media diagonal exige justificar el paso de derivadas. Bajo $T_S(u,u)$ se añade la deriva $2u$ en $[-S,S]$, constante el desplazamiento fuera, con ancla cero. La primera derivada logarítmica es $Y=\Delta_{-S,S}\beta-4Su$, de ley centrada y varianza $4S$ bajo la medida cambiada. Para cada orden $j$, $T_S^{-1}\partial_u^jT_S$ es un polinomio en $Y,S$ de norma $L^b$ acotada por $C_{j,b}S^{j/2}$ bajo esa medida. A $S$ fijo se puede derivar por dominación gaussiana y Hölder. La diferencia de la derivada de la media verdadera y la recortada se estima bajo la medida inclinada por Hölder con órdenes $4,4,2$ para el polinomio, la diferencia de corrientes y la excepción. Ambas derivas truncadas a $S,S'$ son 2-Lipschitz para $|u|\le1$, de modo que se obtiene error rápido uniforme también para las derivadas. Las dos medias con recorte común son idénticas como funciones reales de $u$.

Hay por tanto convergencia con todas las derivadas, y en valores se puede extender la deriva a toda la recta por el mismo recorte. La identidad de (Est) da el límite real $u^2$. Evaluar cada derivada en cero da la identidad formal $\partial_z H(u,u;0)=u^2$. El intento de usar una segunda norma de $T_S$ bajo la ley original fallaría para $u$ fijo distinto de cero, pues esa norma es exponencial en $S$.

N002, líneas 75–84. En el intervalo $[x_{i-1},x_i]$ la inclinación de salida difiere de la de entrada por el exponente $p_i(X(x_i)-X(x_{i-1}))$. Al sumar quedan coeficientes $p_i-p_{i+1}$ en los vértices, con $p_0=p_{k+1}=0$. Su esperanza normalizada conjunta vale uno por (Est). A grado fijo se usa (Tubos) en una sola lista de $k+1$ puntos a distancia $S$, con radio $S/8$. Las inclinaciones se parten según incrementos disjuntos y el resto se integra a uno. Cada factor localizado se vuelve a comparar con el verdadero en su propia esperanza. No se exige que la ley de los auxiliares sea estacionaria. Basta que la verdadera corriente centrada con los incrementos cercanos lo sea.

En el límite, $F(p,q)=H(p,q;p-q)$ satisface
$$
 F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1.
$$
Son unidades formales. Con $J(p)=F(p,0)$ se obtiene $F(p,q)=J(p)/J(q)$. La **derivada parcial en el primer argumento antes de ir a la diagonal** da
$$
 J'(u)/J(u)=\partial_pH(u,u;0)+\partial_zH(u,u;0)=u^2.
$$
El primer sumando vale cero porque $H(p,q;0)=1$. Con $J(0)=1$ queda $F(p,q)=\exp((p^3-q^3)/3)$. La derivación total a lo largo de la diagonal habría dado cero.

## 3. Dos huecos, tests borelianos y variación total

N002, líneas 88–110. Sean $a\le b$, $n=|\mathcal Y|$ con ambos extremos incluidos y $S\ge8$. Al inclinar los incrementos de **salida** en $[a-S,a]$ y $[b,b+S]$ la esperanza de $\phi(W)$ queda igual a $\mathbb E\phi(W_0)$, porque los incrementos de salida de los dos huecos y del centro son independientes. Con $T$ la inclinación normalizada de entrada, el integrando se vuelve
$$
 T\,e^{-uX(a-S)+wX(b+S)}e^{uX(a)-wX(b)}\phi(W).
$$
Se localiza a radio $S/8$ toda la lista ampliada, también dentro de $W$. Si cada error individual es $O_h(S^{-h})$, la excepción tiene probabilidad a lo sumo $C_h(n+2)S^{-h}$. A grado $r$ las normas segundas de los factores desarrollados se acotan por $C_r S^r$ incluso con la cota determinista del recorte. Los incrementos del tramo largo $[a,b]$ sólo aparecen dentro del test acotado. El costo es a lo sumo $C_{r,h} S^{r-h/2}\sqrt{n+2}$ independientemente de $b-a$. Una pequeña perturbación en norma de $W$ no bastaría para un test discontinuo.

Los grupos exteriores usan incrementos y auxiliares separados del grupo central. Se integran las partes sobrantes de la inclinación y en la esperanza central se vuelven a completar los huecos de entrada con factores independientes de media uno. Restituir las corrientes verdaderas en las tres esperanzas por separado cuesta errores del mismo tipo. Los dos factores exteriores dan $F(0,u)F(w,0)=\exp((-u^3+w^3)/3)$. El central es
$$
 e^{-S(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)] .
$$
Despejar a cualquier grado fijo da (Huecos) con el signo $+(u^3-w^3)/3$. El argumento incluye $a=b$, cuando el centro de incrementos es trivial y las dos corrientes centrales son la misma variable.

N002, líneas 114–132. Ahora $Q\ge64$, $S=\sqrt Q$, $D=S/8$. En cualquier lista mayor ya acoplada se pueden sustituir sólo las corrientes centrales en los momentos de (Huecos). El costo usa la unión sobre esas $n$ coordenadas. Ningún auxiliar exterior de la prueba anterior necesita integrarse en este acoplamiento. El par $v=(\widehat U,\widehat V)$ y $\widehat W$ se miden con incrementos de $[a-S,b+S]$ y auxiliares centrales. Los dos incrementos que extienden los huecos de $S$ a $Q$ son independientes de todo ello y entre sí. Los auxiliares de la lista mayor sin usar se marginalizan.

Para el gaussiano bidimensional de densidad $g$ y covarianza $2(Q-S)I$, $\|\partial^\nu g\|_1\le C_\nu Q^{-|\nu|/2}$. Al desarrollar $g(z-v)$ a grado $m-1$ la traslación en el resto integral conserva la norma en $z$, dando $C_mQ^{-m/2}|v|^m$. Cada corriente localizada tiene momento $m$ acotado por el verdadero más $C_hD^{m-h}$. Así $\mathbb E|v|^m\le C_m S^{m/2}$ y el resto cuesta $C_mQ^{-m/4}$. Contra un test boreliano de módulo uno, integrar cada derivada de $g$ produce una función de $\widehat W$ de módulo a lo sumo $C_\nu Q^{-|\nu|/2}$. Los momentos mixtos que la multiplican se comparan por (Huecos). La parte principal coincide entre leyes. Para el error se obtiene
$$
 C_m Q^{-m/4}+C_{m,k}(1+n)Q^{-k/2}.
$$
Esto prueba (TV) para $m\ge4j$, $k\ge2j$. El argumento trabaja con dos coordenadas gaussianas para cualquier tamaño del centro. Si se desarrollara directamente a escala $S=Q$, se perdería la pequeña razón $\sqrt{S/Q}$.

Las elecciones son finitas. Para $j=4000$ sirven $m=16000$, $k=8000$. En las sustituciones previas de grado a lo sumo $m$, aun acotando los productos y el despeje por $C_m S^{2m}$, el exponente $h=100000$ en las excepciones deja $2m-h/2=-18000<-8000$. Los errores de recorte de la corriente verdadera se toman con órdenes libres por (Par). En cada producto separado sólo el factor central paga por el tamaño de la lista. Nunca se eleva $n$ a la potencia de desarrollo.

## 4. Probabilidad de contactos simultáneos

N003, líneas 3–28. Aquí $\ell=d^{2/3}$, $q=\ell^{0.99}$, $\alpha=q^{0.49}=\ell^{0.4851}$ y $L=Q=\ell^{-0.01}$ es el radio físico de trabajo. El largo corto de la sección anterior es $\sqrt Q$ en coordenadas normalizadas. El nivel se restringe en $x_0=-q\lceil L/q\rceil$, con $M=L^2$. El cambio $z_0=z+\beta(x_0)$ en Lebesgue a trayectoria fija muestra que $\mu_M$ tiene masa $2M$ y bajo la ley normalizada
$$
 h(y)=z_0+\beta(y)-\beta(x_0)
$$
con $z_0$ uniforme en $[-M,M]$, independiente de todos los incrementos. Restringir $z$ en el origen y después observar $h(x_0)$ no daría esta independencia.

N003, líneas 32–49. Fijar las formas, luego $x$ determinista. Con $z=x-a$ y el browniano trasladado y reanclado, la primera condición equivale a actividad en $J_z=[z,z+2q]$ y
$$
 \sup_y(f(y)-\beta(y))\le \sup_{J_z}f-\beta(z)+4\alpha.
$$
La ley del browniano trasladado es la misma para cada $a$. Se integra en $z$ contra una densidad acotada en un intervalo de largo fijo. A cada $z$ el fallo de oscilación $\alpha$ en $J_z$ tiene probabilidad a lo sumo $C\exp(-c q^{-0.02})$. Si no falla, todo punto de máximo de $f$ en $J_z$ queda a distancia vertical a lo sumo $5\alpha$ del máximo global de $f-\beta$ al evaluar allí esa diferencia.

Para cada una de $O(1+L/\alpha^2)$ celdas de largo $\alpha^2$, sumar al perfil $f-\beta$ una meseta de $6\alpha$ en la celda que baja linealmente a cero en las vecinas. La corrección en el ancla desplaza la función entera en una constante. Un punto casi máximo en la celda obliga a **todos** los ganadores modificados a estar en la unión $I^+$ de las tres. La energía de la modificación es $2(6\alpha/\alpha^2)^2\alpha^2=72$. La densidad de cambio de deriva sobre el browniano de varianza 2 tiene logaritmo de media $-18$ y varianza $36$ por el cociente gaussiano de las pendientes, con puentes inalterados. Su norma $p$ es $e^{18(p-1)}$. Con $Z_0$ el primer máximo original,
$$
 \mathbb P(I\text{ contiene un punto casi máximo})
 \le e^{18(p-1)}\mathbb P(Z_0\in I^+)^{1-1/p}.
$$
La multiplicidad de los $I^+$ es acotada incluso en los bordes cerrados. Sumando por Hölder queda $C_p(1+L/\alpha^2)^{1/p}$. Cada celda cuenta para un conjunto de $z$ de longitud $\alpha^2+2q\le3\alpha^2$. Esto da (Lugar), también para espigas aisladas o para un número arbitrario de componentes activas.

N003, líneas 51–55. A $a,b$ fijos, en una malla finita se escriben las diferencias $\beta(y)-\beta(x)$ como sumas de incrementos independientes orientados **desde $x$** hacia cada lado. La condición inferior es creciente en esas variables y la superior decreciente. Para una variable, el producto de las diferencias de los dos indicadores entre copias independientes es no positivo. La inducción condicionando en una coordenada da la cota por el producto de probabilidades. Se extiende a todo punto eligiendo, para cada intervalo cerrado de mallas que refinan, sendos máximos deterministas de $f_a$ y $-g_b$ si son activos. Para todo $y$ activo se aproximan puntos con valor de barrera al menos el de $y$ en el signo correspondiente. La continuidad de $\beta$ basta. Se pasa al límite de intersecciones decrecientes. Promediar en $a,b$ independientes da $C_p\alpha^4(1+L/\alpha^2)^{2/p}$. Esto vale tras condicionar conjuntamente en las formas, aun si son dependientes entre sí.

**Ataque con espigas coincidentes.** Si se forzara $a=b$ uniforme en $[-1,1]$ con $f=-g$ activa sólo en cero y de altura cero, para $x=0$ bastaría $a\in[0,2q]$ y $|\beta(a)|\le4\alpha$. La probabilidad es al menos $q(1-o(1))$. A $p=100$, la cota pretendida sería de orden $\ell^{1.920796}=o(q)$. La independencia de las traslaciones horizontales es decisiva. En la prueba se verifica de nuevo al tratar los dos campos exteriores.

## 5. Lectura adaptativa, decisiones y potencias

N003, líneas 59–78. Hay $N=2\lceil\ell^{-1}\rceil$ celdas y $H=1+N\lceil q/\ell^{10}\rceil=O(\ell^{-10.01})$ puntos. Los soportes trasladados están dentro del recorrido con al menos dos celdas libres a cada lado para $\ell$ suficientemente pequeño. Se acopla una vez por ley la lista **completa** de salidas normalizadas con radio $D=\sqrt Q/8$. Los puntos de entrada se leen exactamente. La sustitución de salidas en un historial cualquiera cuesta en probabilidad a lo sumo $C_j H D^{-j}$ por ley al unir sobre la lista original.

Para verificar el condicionamiento fijo un inicio en $a_0-q$ y un último punto de salida $b_0\ge a_0$. Sean $U_Q,W_Q,V_Q$ las tres componentes de (Trozo) en esos extremos reescalados por $\ell$. Con entrada conocida $c$ en $a_0-q$, las lecturas de salida y el retorno a entrada se reconstruyen por
$$
 c+\sqrt\ell\,[U_Q+W_Q(y/\ell)],\qquad
 c+\sqrt\ell\,[U_Q+W_Q(b_0/\ell)+V_Q].
$$
Aquí se incluye la diferencia cero en el primer punto. Si la lectura se detiene en salida, el último valor de entrada se genera y descarta. Puede estar fuera de la malla y sólo requiere incrementos del browniano. También cabe $b_0=a_0$.

Para extremos fijos hay separación de tres grupos. El prefijo requiere $z_0$, incrementos hasta $a_0-q$ y auxiliares de centros a lo sumo $a_0-2q$. El tramo requiere incrementos en $[a_0-q,b_0+q]$ y auxiliares centrados entre $a_0$ y $b_0$. Tras retornar se necesitan incrementos desde $b_0+q$ y centros a partir de $b_0+2q$. Las ventanas de incrementos usadas por los auxiliares caben dentro de sus respectivos intervalos, pues $\ell D=q/(8\sqrt Q)<q$. La distancia entre centros de grupos distintos es al menos $2q>2\ell D$. Las restricciones son conjuntamente independientes, y el nivel absoluto se transporta mediante las sumas escritas arriba. Esto también explica por qué el ancla en $x_0$ no filtra información del tramo por descubrir.

Para un prefijo fijo $p$ y final candidato $b_0$ sea $E_{p,b_0}$ el evento de decisiones que conduce a ese final en la ley del tramo completo $\nu_{a_0,b_0}^P$. La decisión de volver o parar se determina antes de ver el valor de retorno. La contribución al núcleo del siguiente paso es la imagen de
$$
 \mathbf1_{E_{p,b_0}}\nu_{a_0,b_0}^P
$$
por la reconstrucción del historial. El evento y la aplicación son comunes a ambas leyes. La diferencia en variación total queda acotada por la de las leyes completas. Estas medidas restringidas suman masa uno al sumar finales, pues para cada ley son las restricciones de una única realización localizada de la lista, con el prefijo dado como dato del procedimiento. La factorización a extremos deterministas demuestra, itinerario por itinerario, que la sucesión de estos núcleos reproduce el historial localizado. Las continuaciones desde entrada sólo necesitan el nivel transmitido, las decisiones previas y datos nuevos. Este argumento evita condicionar dos leyes en el suceso raro de elegir exactamente $b_0$.

Se paga a lo sumo $N+1$ por finales y $N+1$ por pasos, rellenando con identidades al detenerse. Para leyes de prefijo $\lambda_1,\lambda_2$ y núcleos $K_1,K_2$ se usa
$$
 \|\lambda_1K_1-\lambda_2K_2\|_{\rm TV}
 \le \|\lambda_1-\lambda_2\|_{\rm TV}+
 \sup_p\|K_1(p,\cdot)-K_2(p,\cdot)\|_{\rm TV}.
$$
Con la convención de tests de módulo a lo sumo uno el factor 2 por el desacoplamiento inicial se absorbe en las constantes. Los dos errores de (Lectura) son
$$
 O_j(\ell^{0.005j-10.01})+O_j(\ell^{0.01j-12.01}).
$$
Para $j=4000$ las potencias son $9.99$ y $27.99$. En particular sobra para obtener $\ell^4$. Toda esta cuenta es para procedimientos medibles que usan sólo la información indicada.

### Comparación de la prueba de malla con la continua

N003, líneas 82–92. Volviendo a las salidas verdaderas, en pares de celdas se pide oscilación de cada perfil a lo sumo $\alpha/4$ y diferencia en el extremo común a lo sumo $\alpha/2$. Esto implica la oscilación conjunta $\alpha$. El error browniano se controla por $C N e^{-c q^{-0.02}}$. Para las diferencias en extremos, Markov a orden $m$ cuesta $C_m N\ell^{0.0149m}$ porque $\sqrt\ell/\alpha=\ell^{0.0149}$. En las celdas finas el costo por oscilación superior a $\ell^3$ es $C H e^{-c\ell^{-4}}$. Estos costos son rápidos tomando $m$ libre, y ya $m=400$ deja potencia mayor que 4. No hay condicionamiento sobre decisiones.

Para cada subintervalo fino $I$ escribo $l_I$ para su extremo izquierdo. En el evento bueno, los umbrales continuos para $u,v$ difieren de los de malla en
$$
 \left|\inf(h-f_a)-\min_I\{h(l_I)-\sup_I f_a\}\right|\le\ell^3,\qquad
 \left|\sup(h'-g_b)-\max_I\{h'(l_I)-\inf_I g_b\}\right|\le\ell^3.
$$
El costo promediado es $O(\ell^3)$ por los dos umbrales globales, independientemente de $H$. Las celdas cerradas incluyen sus dos extremos, lo que conserva las espigas en fronteras.

La prueba del perfil no leído en la celda actual está certificada al llegar, inicialmente por vacío. Si es segura en la siguiente, se lee y comprueba el actual, conservándolo. Si no lo es, se exige seguridad del actual en ambas celdas antes de cambiar. Desde $z_j$ esta seguridad es válida por oscilación conjunta y margen $2\alpha$. La inducción llega a la última celda tomando vacía la siguiente. Toda aceptación en el evento bueno cumple las pruebas de malla.

### Pérdida cuando se rechaza una pareja válida

N003, líneas 94–112. Con prueba continua y de malla válidas, un rechazo exige falta de seguridad de ambos tipos en $J=[x_j,x_j+2q]$. Para $x=x_j$, $S=\sup_J f_a$ e $I=\inf_J g_b$ finitos, se tiene
$$
 I+v-2\alpha\le z_j\le S+u+2\alpha,\qquad |z_j-h(x)|\le\alpha.
$$
Estas desigualdades dan la cota inferior de $u$ y la superior de $v$. Evaluando $h\ge F$ y $h'\le G$ en puntos de máximo y mínimo de las respectivas barreras en $J$ se obtienen las otras dos. Resulta
$$
 u\in[h(x)-S-3\alpha,h(x)-S+\alpha],\qquad
 v\in[h(x)-I-\alpha,h(x)-I+3\alpha].
$$
Además $h(y)-h(x)\ge f_a(y)-S-3\alpha$ y $h(y)-h(x)\le g_b(y)-I+4\alpha$ en los respectivos soportes. Se usó $h(y)\le h'(y)+\alpha$ en el segundo. Fuera de los soportes las condiciones son inactivas.

Así las dos condiciones de (Opuestos) sólo usan incrementos de entrada y traslaciones horizontales. Los intervalos para $u,v$ se conocen dadas las formas, $h,a,b$. Se puede borrar el historial y la salida antes de acotar el costo en cada $x_j$ determinista. Las dos longitudes de $4\alpha$ aportan $C\alpha^2$ por la independencia vertical, incluso con $z_0$ restringido. Al sumar los rechazos, errores de malla y de lectura de ambas leyes y restituir $2M$, la cota es
$$
 C M\left[\ell^3+\ell^4+N\alpha^6(1+L/\alpha^2)^{2/p}\right]+O(\ell^3).
$$
Para $p=100$ las potencias de los primeros dos términos son $2.98,3.98$. La de contactos es
$$
 6(0.4851)-1-0.02-\frac{2}{100}(0.01+0.9702)=1.870996.
$$
Queda margen sobre $9/5$ y sobre $3/2$, la potencia espacial que se consume al sumar los pasos. Perder una de las dos longitudes verticales sin otra compensación bajaría este cálculo a $1.385896$. La dependencia entre formas no cambia la estimación pues se fijan las dos antes de integrar las cuatro traslaciones.

## 6. Inversión, forma aleatoria y telescopio

N004, líneas 3–29. Para $f,-g$ de listas finitas no vacías e independientes del núcleo, a datos fijos y a trayectoria $\beta$ fija la integración en $z$ recorre el intervalo
$$
 \sup_x(f(x)-\beta(x))\le z\le \inf_y(g(y)-P_t\beta(y)).
$$
Se promedia su longitud positiva. Los extremos son integrables por la cota de compacto. Para barreras fijas se tiene $P_t h\le G$ exactamente cuando $h\le -P_t^\top(-G)$. Bajo (Adj), $\{-R_t(-k)\ge F\}$ equivale a $k(y)\ge F(x)+R_t(y;x)$ para todos $x,y$, por lo que
$$
 K_t(R;F,G)=\mathbb E\mu\{R_t^\top F\le k\le G\}.
$$
Aquí se invierte con la medida vertical entera. Una identidad sólo de incrementos o aplicar (Adj) a la ley ya truncada en $x_0$ no daría este paso.

Para comprobar ambos signos y el sentido temporal se pueden realizar independientemente dos tramos iniciales $A_0,R_0$ de largo $d$ y dos finales $A_1,R_1$ de largos $T-s-d,s$. Las acciones completas son $A_1A_0,R_1R_0$. La trasposición invierte el orden, como se ve intercambiando los dos supremos. Fijar $F=R_1^\top f$ y $G=-A_1^\top(-g)$. Entonces
$$
 \begin{aligned}
 J(s)&=\mathbb E\mu\{F\le h\le -A_0^\top(-G)\}
       =\mathbb E K_d(A;F,G),\\
 J(s+d)&=\mathbb E\mu\{R_0^\top F\le h\le G\}
       =\mathbb E K_d(R;F,G).
 \end{aligned}
$$
La igualdad es de esperanzas. Para la pareja basta tomar los campos exteriores con su ley conjunta producto y los núcleos del paso independientes de esa pareja. La descomposición se obtiene de estacionariedad, composición e independencia de los tramos adyacentes. El caso de duración exterior cero se interpreta con la identidad. Con $s=0$ y $s=T$ en la definición de $J$ se recuperan los dos $K_T$, el segundo por inversión. La finitud se verifica a continuación antes de restar.

N004, líneas 31–44. Para cada $a,b,u,v$ fijos, la pareja de formas obtenida a partir de los datos desplazados tiene la ley de $(F(\cdot-a)+u,G(\cdot-b)+v)$. En el primer término basta trasladar simultáneamente los dos argumentos de $R_1$. En el segundo se hace lo propio en $A_1$ y la doble negación conserva el signo de $v$. La independencia de los campos exteriores permite trasladarlos **por separado**. La igualdad en ley para cada parámetro vale dentro de las esperanzas de $J$. Tras ella se aplica Jensen en esas formas y se integran los parámetros con su ley producto. No se afirma una identidad simultánea de perfiles desplazados en una realización fija.

Se cortan $F,-G$ en $[-L/2,L/2]$ en sus coordenadas sin desplazar. Conservan semicontinuidad superior y al menos un punto finito para $\ell$ pequeño. A duración exterior $w>0$, para una espiga original se obtiene la pérdida $-(x-x_i-a)^2/w\le-(|x|-C)_+^2/T$ y un error a lo sumo $Z(1+|x|)^{1/4}$. El máximo sobre las espigas mantiene esta cota, uniformemente en $w$ por (Global). En la diagonal de cualquiera de ellas hay valor al menos $-Z$. Lo mismo vale para $-G$ y, por inspección, para las espigas de duración cero.

Por las dos diagonales conservadas, si se satisfacen las barreras aun después del corte, $h=z+\beta$ debe cumplir $|z|\le Z$. Para la superior se usa (Salida) sobre $P_d\beta$ y para la inferior el control de $\beta$. Para $J(s)$ se usa $\beta$ en ambas, lo que prueba finitud. El control $Z$ se elige sin usar $z$. Si $Z\le L^{1/2}$ y $|x|\ge L/2-C$, la pérdida cuadrática domina $C L^{1/2}(1+|x|)^{3/4}$. Ninguna condición omitida puede fallar en el intervalo vertical posible. También $|h(x_0)|\le C L^{5/4}<M$. En el evento complementario, la discrepancia integrada queda acotada por la longitud $2Z$ del mismo intervalo. Por cada ley se paga a lo sumo
$$
 2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]
 \le 2\mathbb E Z^m\,\ell^{(m-1)/200}.
$$
Con $m=401$ la potencia es 2. La estimación vale hasta el primer y el último paso. El control puede variar con $s$, manteniendo las cotas de momentos por separado.

N004, líneas 44–54. El resultado de la suma de estos costos y (Barreras) condicional en las formas recortadas es, para $d$ suficientemente pequeño,
$$
 \sup_{0\le s\le T-d}\mathbb E_*|J_*(s)-J_*(s+d)|
 \le C_{T,f,g,*}\ell^{9/5}=C_{T,f,g,*}d^{6/5}.
$$
Para $d=T/n$ se conservan los mismos parámetros en todos los $J_*$ del telescopio, y se integra la desigualdad triangular. La diferencia absoluta media de los dos extremos es a lo sumo $CTd^{1/5}$. El lado izquierdo es independiente de $n$ y por tanto nulo. En cada extremo los umbrales de la longitud son máximos o mínimos finitos de evaluaciones de $\beta,P_T\beta$ en puntos trasladados. Hay dominación integrable local y continuidad en los cuatro parámetros. Tomando los cuatro intervalos con cero interior se recupera igualdad para los datos exactos. El orden de límites conserva los intervalos fijos hasta obtener error cero.

## 7. De las integrales de barrera a datos deterministas

N004, líneas 56–67. Para $T$ fijo y $g$ con lista activa y valores racionales, tomar la medida de densidad $\mathbb P(P_T h\le g)$ respecto de $\mu$. Sobre $C_n=\{h(0)\ge-n\}$ es finita por (Longitud) con barrera inferior de una espiga en cero. No se necesita finitud de $\mu(C_n)$. Los cilindros de cotas inferiores racionales en puntos racionales restringidos a $C_n$ incluyen a $C_n$, se intersectan combinando límites por máximos y generan su traza boreliana. Coinciden las medidas de las dos leyes en esos cilindros por la igualdad ya establecida. Unicidad de medidas finitas, unión creciente y unicidad de densidades dan igualdad para $\mu$-casi todo $h$. Intersectando los conjuntos plenos de la familia numerable de $g$ se identifican las distribuciones de todas las listas racionales de salida, y por continuidad las leyes en $C_{\rm loc}$.

El espacio $\mathcal C_*$ con norma $\|h\|_*=\sup_x |h(x)|/(1+|x|)$ es isométrico a $C_0(\mathbb R)$ al dividir por el peso. Por separabilidad y cálculo de la norma en racionales, sus borelianos están generados por las mismas evaluaciones. El crecimiento browniano concentra $\mu$ allí. Para una bola de centro $h_*$ y radio $\eta$ se elige $D$ grande con $|h_*(x)|\le\eta(1+|x|)/8$ en las dos colas. En $[-D,D]$ se aproxima con error $<\eta/8$ con masa positiva, situando el nivel en cero, los incrementos de una poligonal fina y los puentes en vecindades abiertas adecuadas. Los puentes se mantienen pequeños con probabilidad positiva por escala en intervalos suficientemente cortos. Los incrementos exteriores independientes del interior quedan bajo $\eta(1+|x|)/4$ en módulo desde los bordes, con probabilidad tendiente a uno por la suma diádica browniana. En las colas se suman el error de borde, el centro en el borde y en el punto y el incremento exterior, quedando estrictamente dentro de la bola. Así el conjunto de igualdad de leyes es denso.

En toda bola de entradas y para destinos en compacto, la cota lineal de las entradas y (Global) dejan un compacto común de orígenes al comparar con el origen cero. La acción es continua desde la norma ponderada a la uniforme local, para cada núcleo en un evento de probabilidad uno. Por tests continuos acotados, la ley depende débilmente de la entrada de modo continuo. La igualdad pasa a todo $\mathcal C_*$. Usar sólo soporte en la topología uniforme local permitiría picos que escaparan al infinito con altura superior al costo cuadrático.

N004, líneas 67–76. Las funciones
$$
 h_m(x)=\max\{-m,\max_i(f_i-m|x-x_i|)\}
$$
son continuas acotadas y decrecen a la lista singular con valor $-\infty$ fuera. El mayorante $h_1$ y el competidor $f_1+P_T(x_1;y)$ dan un compacto común de orígenes para destinos en compacto. A $y$ fijo, una subsucesión de ganadores converge a $x_*$. Comparar primero con $h_j$ fijo para $m\ge j$ y después hacer $j\to\infty$ acota el límite superior por $f(x_*)+P_T(x_*;y)$. La desigualdad contraria para el máximo se obtiene probando los puntos activos. El límite continuo da convergencia uniforme en compactos por monotonía. Resulta la igualdad de ley de salidas para cada lista determinista finita, incluso con niveles reales. Todavía se trata de la ley de una salida por entrada.

## 8. Caracterización y comprobación independiente del paso multitemporal

Verifiqué en la fuente [Dauvergne y Zhang, arXiv:2412.13032v3, versión registrada el 9 de agosto de 2025](https://arxiv.org/abs/2412.13032v3) la [ecuación (2), p. 2](https://arxiv.org/pdf/2412.13032v3#page=2), la [representación (6), p. 4](https://arxiv.org/pdf/2412.13032v3#page=4), el [teorema 1.3 y la observación 1.4.2, p. 5](https://arxiv.org/pdf/2412.13032v3#page=5) y la [topología de §2.1, p. 11](https://arxiv.org/pdf/2412.13032v3#page=11). N004, líneas 80–87, usa el enunciado pertinente.

Para tiempos racionales, el dominio $NW$ consta de las combinaciones finitas no vacías de espigas en posiciones racionales y alturas activas racionales. A tiempo igual se usa la identidad. A tiempo positivo (Global) deja salidas continuas reales con límite superior del cociente por $x^2$ a lo sumo cero en los dos infinitos. La inclusión de perfiles continuos desde $C_{\rm loc}$ en la topología de hipógrafos usada allí es medible. De hecho la diferencia de alturas comprimidas de los hipógrafos se controla por la uniforme en $[-D,D]$ y fuera de él por $2e^{-D}$. Los tiempos y el dominio requeridos son numerables.

1. La representación (6) usa $R(y,0;x,t)$ al evaluar la salida en $x$. La igualdad de transición de la sección anterior y estacionariedad temporal dan la ley pedida para cada pareja de tiempos y cada $f\in NW$.
2. Los operadores son funciones medibles de las restricciones correspondientes y tienen independencia conjunta en intervalos de interiores disjuntos.
3. Si $g\le K_{s,u}f$, entonces en la misma realización
$$
 K_{u,t}g(y)\le \sup_x\{K_{s,u}f(x)+A(x,u;y,t)\}=K_{s,t}f(y).
$$
La igualdad usa composición y el intercambio del máximo finito con el supremo. Incluye $u=s$ con la identidad.
4. Sumar una constante racional a $f$ la suma a cada competidor.

El teorema 1.3 realiza todos esos operadores con un único paisaje. Al aplicar a las espigas racionales de altura cero se identifica la restricción racional de $A$. Las evaluaciones en esas cuádruplas determinan el boreliano de la topología uniforme sobre compactos en el dominio abierto $s<t$ por continuidad y separabilidad.

**Comprobación alternativa.** Para descartar que la lectura dependa de una independencia condicional implícita en la [demostración de DZ, pp. 29–30](https://arxiv.org/pdf/2412.13032v3#page=29), también se llega directamente al [teorema 1.1 de DZ, p. 4](https://arxiv.org/pdf/2412.13032v3#page=4). Desde una espiga fija, observar la salida en una lista creciente de tiempos racionales posteriores. Tras la primera observación, el perfil $h$ es continuo y tiene cota superior cuadrática negativa por (Global). La losa siguiente es independiente de la restricción entera anterior. Por composición, el siguiente perfil se obtiene aplicando esa losa a $h$.

Para cada $h$ fijo de esta clase, sea $h^{[n]}$ su restricción a los primeros $n$ puntos de una enumeración de los racionales y $-\infty$ en los restantes. La ley de salida de cada $h^{[n]}$ coincide por (Transición) con alturas reales. Las salidas aumentan hasta la acción sobre $h$ por continuidad del argumento del supremo y densidad de los racionales. Son finitas con límite continuo por (Global), luego convergen uniformemente en compactos. La aplicación conjunta es medible por este supremo numerable. Esta aproximación es necesaria porque el perfil de cola cuadrática negativa puede quedar fuera de $\mathcal C_*$. Se puede integrar así la misma ley condicional dada toda la historia en ambos campos. La inducción identifica la ley multitemporal desde cada espiga, con las traslaciones a origen por estacionariedad. Se cumplen además la desigualdad triangular por composición y la independencia conjunta de incrementos. Esto verifica directamente las premisas del teorema 1.1 y evita deducir una ley multitemporal de la marginal de una sola espiga.

## 9. Resultado de los intentos de refutación

El contraste posterior con [O1–O7](../OBJECIONES.md), [la segunda lectura de los originales](losa.md) y [la lectura de la caracterización](referencia.md) no cambió el cálculo. Entre los ataques que atraviesan más de un apartado, la filtración por el ancla se evita gracias al cambio de Lebesgue antes de la lectura, el sesgo del final elegido se evita usando restricciones sin normalizar, la correlación de los desplazamientos se evita separando los campos exteriores y la salida cuadrática de una espiga se admite mediante aproximación finita si se verifica la vía multitemporal. Ninguno exige reforzar N002. Las dos vías de identificación del campo utilizan un teorema externo de DZ. Este examen comprueba la cita y sus hipótesis de aplicación, sin certificar desde cero la prueba interna de su teorema 1.1.
