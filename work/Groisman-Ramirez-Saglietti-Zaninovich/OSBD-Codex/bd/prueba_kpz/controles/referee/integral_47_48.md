# Revisión independiente de las secciones 47 y 48

15 de diciembre de 2026, Santiago de Chile. Revisé el corte [articulo_20261215_1311](../../historial/articulo_20261215_1311/) sin consultar notas de investigación, planes ni dictámenes. Leí [§47](../../historial/articulo_20261215_1311/sections/47_horizon.tex), [§48](../../historial/articulo_20261215_1311/sections/48_joint.tex) y las dependencias que indico abajo. Cotejé el texto con las páginas impresas 160–166 del [PDF](../../historial/articulo_20261215_1311/BD_KPZ.pdf) y verifiqué todos los archivos de SHA256.txt. Los identificadores abreviados de las dos fuentes y el PDF son respectivamente `03bff30f0518`, `44c522520ee7` y `f28781231fdc`.

## Dictamen y alcance

**La identificación conjunta de §§47–48 se sostiene bajo los insumos declarados.** No encontré un resultado falso ni una laguna que requiera una reparación en los lemas 47.1 y 47.2, la proposición 48.1 o la deducción del teorema 48.2. Los cálculos que siguen son verificaciones independientes. Al final distingo unas ampliaciones expositivas opcionales.

La conclusión matemática que revisé se puede formular sin el modelo discreto. Sea \(A\) continuo en \(s<t\), con composición, independencia conjunta de hojas en intervalos deterministas de interiores disjuntos, la envolvente (41.3) en cada intervalo a escala unitaria y la ley (46.2) **como perfil de salida completo para una entrada**. Para esto último bastan listas finitas de picos y las dos extensiones del teorema 46.1. Entonces \(A\) tiene la ley del paisaje dirigido \(R\). Se admite traslación temporal como en §41 para pasar de duración fija a intervalos dados. En particular esta deducción no presupone que \(A\) preserve un horizonte vectorial.

Para aplicar el criterio a BD se necesitan la compacidad y el control del campo sin piso de §19, la composición de §20, la normalización de §39 y los insumos de §§41–46. Leí la cadena de comparación de §§41–46 para verificar qué leyes, estimaciones e independencias proporciona. No certifico por esta revisión toda la cadena microscópica que desemboca en los resultados de esas secciones. Tampoco extiendo el teorema 48.2 a las afirmaciones adicionales sobre perfiles y trayectorias de la parte VII.

## 1. Dependencias y reducción a una columna

El teorema 19.1 suministra independencia en intervalos adyacentes por paso al límite de listas de lecturas crudas. La interpolación a través del tiempo común no conserva literalmente esa independencia a malla fija. El error local que desaparece en probabilidad permite usar las lecturas crudas. El teorema 20.2 proporciona la composición simultánea. El orden lógico importa, porque la independencia de las evaluaciones en intervalos que **se solapan** sería falsa incluso para \(R\).

En §41 la cota (41.3) es uniforme en la duración y en **ambos** centros de los cuadrados. El cambio de precio de (41.8) cancela \(m^2+2m(y_0-x_0)\) del cuadrado total, dejando \((x_0-y_0)^2\). La equivalencia de unidades usa \(\ell^2=2a\sigma\) y \(\ell\chi=2\sigma^2\). Para una altura reescalada y un desplazamiento transversal de \(d^{2/3}\), la escala vertical correspondiente es \(d^{1/3}\). Sumando en cuadrados de lado uno los momentos de orden \(p>8\) con peso \((1+|i|+|j|)^{-p/4}\) se obtiene (41.6). Para un orden menor se usa uno mayor. Al deshacer la escala en (41.7) queda \(d^{1/3}d^{-1/6}=d^{1/6}\) en el término espacial. Basta uniformidad de momentos en cada duración determinista. No se requiere una única variable con esos momentos que controle todos los intervalos aleatorios.

La comparación de §§42–46 usa la lectura local exacta, el flujo y la estacionariedad para una entrada browniana. El factor cúbico de §43 proviene de \(F(p,q)=J(p)/J(q)\) y \(J'/J=u^2\), a nivel de coeficientes. Las lecturas de §44 se iteran con indicadores de decisión sobre itinerarios fijos. La estimación de §45 da \(O(d^{6/5})\) **después** de restaurar la masa \(2M\). En §46 el intercambio de forma traspuesta suma ese error, y el soporte pleno de la medida de perfiles con nivel de Lebesgue permite ensayar una entrada determinista. La extensión a perfiles linealmente acotados se hace mediante picos crecientes en un conjunto denso. En ninguna de estas inferencias se invoca la ley conjunta para varias entradas. En particular, el argumento de §48 puede usar la **misma** salida en varios puntos sólo cuando ha construido una única entrada.

Para el reescalamiento de §47.1, si \(f_T(v)=T^{1/3}f(T^{-2/3}v)\), entonces

\[
 (\overline A_{s,t} f)(y)
 =T^{-1/3}(A_{s_0+Ts,s_0+Tt} f_T)(T^{2/3}y).
\]

Las tres clases de entradas son estables por esta transformación. La ley en el lado de referencia se reduce por traslación y escala de \(R\). La cota (41.3) pasa con duración original \(T(t-s)\). Esto no supone invariancia por cambio de escala de \(A\).

Para umbrales en una columna, el evento conjunto es \(\max_i\{G(x_i)-b_i\}\le0\). Es una sola salida de picos, usando en sitios repetidos el menor \(b_i\). El giro espacio-temporal de \(R\) da \(R(-y,-1;-x,w-1)\), y la traslación de tiempo por \(1\) da (47.1). La continuidad extiende las listas finitas al proceso. No se deduce aquí ninguna ley para dos destinos diferentes.

Verifiqué en [Dauvergne, Ortmann y Virág, arXiv:1812.00309v7, pp. 53–55](https://arxiv.org/pdf/1812.00309v7#page=53) la definición 10.1 y el lema 10.2, en particular el signo del giro y las potencias del cambio de escala. La condición de existencia y unicidad del lema queda satisfecha por el [teorema 10.9, p. 60](https://arxiv.org/pdf/1812.00309v7#page=60). La [proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) controla el campo con la parábola sumada, con las potencias y la cola usadas en §41.

## 2. Horizonte, proyección e independencia de las ramas

Con \(p_1=x\), reagrupar en (47.2) da

\[
 |p|_B=B_1(x)+\sum_{j=2}^i(B_j-B_{j-1})(p_j).
\]

Las diferencias tienen deriva positiva hacia la derecha, luego tienden a \(-\infty\) a la izquierda. Para \(x\) en un compacto, los demás sumandos tienen cotas superiores comunes y la lista constante da un piso común. Basta que una coordenada escape a la izquierda para descartar la oferta. El supremo se alcanza en un compacto y es continuo por maximización sucesiva de funciones continuas con límite \(-\infty\) a la izquierda en cada diferencia acumulada. La medibilidad también se ve aproximando las listas ordenadas por listas en un denso.

La fórmula (D.1), la recursión de \(\Phi^k\), la definición D.1 y la observación D.2 de [Busani, Seppäläinen y Sorensen, arXiv:2203.13242v8, p. 63](https://arxiv.org/pdf/2203.13242v8#page=63) dan exactamente la operación \(f(x)+\sup_{r\le x}(g-f)(r)\) seguida de reanclaje. En la recursión, una constante sumada a la segunda entrada sólo suma esa constante antes de reanclar. El desarrollo desde la última fila produce (47.2). El parámetro es \(a_i/2\), el coeficiente de difusión es \(\sqrt2\) y la varianza por unidad es \(2\). Proyectar a los índices \(i<j\) usa la consistencia de esa ley, no la identificación de las filas \(B_i,B_j\) originales con las dos filas de la representación marginal.

El [teorema 2.1, parte de invariancia, p. 7](https://arxiv.org/pdf/2203.13242v8#page=7) requiere independencia entre horizonte y evoluciones del paisaje de referencia. La afirmación finita está escrita también en [(3.2)–(3.3), p. 11](https://arxiv.org/pdf/2203.13242v8#page=11). Se cumple para una copia independiente de \(R\), incluso si sólo se construye la marginal finita del horizonte, pues el operador actúa coordenada por coordenada con la misma hoja. Se usa para un tiempo determinista. No identifica las constantes de las salidas ni su ley condicional dado \(B\).

Para un corte determinista \(z_0\), si \(D=C_2-C_1\), el incremento de la segunda salida hacia \(x\le z_0\) es

\[
 C_1(x)-C_1(z_0)+
 \sup_{r\le x}(D(r)-D(z_0))-
 \sup_{r\le z_0}(D(r)-D(z_0)).
\]

Todo depende de incrementos a la izquierda, incluso si \(z_0<0\). Los incrementos de la primera salida a la derecha son los de \(C_1\) allí. Esas dos familias son independientes. El enunciado fallaría en general sustituyendo incrementos por niveles anclados en cero o intercambiando las dos ramas sin otra prueba.

## 3. Lema 47.1

En la aproximación browniana de [DOV v7, (112)–(113) y teorema 11.1, pp. 60–61](https://arxiv.org/pdf/1812.00309v7#page=60), la abscisa es \(s+2xn^{-1/3}\) y la fila es \(-\lfloor ns\rfloor\). Para extremos fijos y duración positiva las cuatro conexiones son posibles para \(n\) grande. Los tramos horizontales de dos caminos en cada fila son intervalos, posiblemente puntos. Si nunca se cortaran conservarían el orden al pasar a la fila siguiente, pues la abscisa de salida es la de entrada en la fila siguiente. Esto contradice los extremos cruzados. Intercambiar colas conserva la suma de incrementos y los centrados se cancelan. Se obtiene (47.6) con el signo \(\ge\) por convergencia de listas fijas y continuidad.

Para los orígenes incorrectos de \(Y_\pm\), escribí \(b_*=v\pm w\Lambda/2\), \(r=|b-b_*|\). Con \(p=-y\), \(|v+z|\le1\), el término \(8u^{10}+1\) es menor que \(\gamma\Lambda/4\) al crecer \(u\). En el lado incorrecto \(r\ge\gamma\Lambda/4\). En \(Z\le u\) la suma de errores en \(b,b_*\) es a lo sumo \(C_\gamma u r^{3/4}\) pues \(1+|v|+|b_*|\le C\Lambda\). El cociente con la pérdida \(r^2/w\) es \(O_\gamma(u\Lambda^{-5/4})=O_\gamma(u^{-14})\). Esto controla también los orígenes arbitrariamente lejanos. Los momentos de \(Z\) son uniformes por (41.7) y por las marginales brownianas una vez retiradas sus derivas.

Con \(v_0=-z\) y \(v\ge v_0\), la diferencia \(M(b,v)-M(b,v_0)\) es no decreciente en \(b\). Un optimizador de \(Y_-(v)\) da la cota inferior del incremento de \(M(p,\cdot)\). Un optimizador de \(Y_+(v_0)\) da la superior. Para \(v\le v_0\) se invierte la monotonía. Por la reflexión, las cotas inferiores en la coordenada \(x\) son

\[
 D_+(r)=Y_+(v_0-r)-Y_+(v_0),\qquad
 D_-(r)=Y_-(v_0+r)-Y_-(v_0).
\]

Tienen deriva \(-\Lambda\) y son independientes por la sección anterior. Su ley browniana se afirma bajo la medida completa. No hay independencia requerida respecto de \(G\), entre las cotas superiores ni entre acoplamientos para celdas distintas.

## 4. Lema 47.2 y costo de las incompatibilidades

Fijé una sola celda determinista \(I=[z-q,z]\). El evento es insensible a constantes sumadas a \(H_i,H_j\). Puedo por tanto representar sus incrementos con \(C_1,C_2\) independientes y tomar, en producto con ellos, el acoplamiento del lema 47.1 para la única columna \(G\). El extremo de toda celda ensayada satisface \(|z|\le2L+q\), suficiente para ese lema. También entra cualquier destino fijo si \(\lambda\) es suficientemente pequeño.

La distancia al conjunto compacto de competidores \(E_i\) garantiza un punto en \([z-2q,z+q]\). La oscilación de cada proceso allí se controla exigiendo desplazamientos de a lo sumo \(\alpha/2\) desde \(z\). Las razones relevantes son

\[
 \frac{\Lambda q}{\alpha}=\sqrt\lambda\,u^{11}=u^{-489},
 \qquad \frac{\alpha}{\sqrt q}=u^{5/2}.
\]

Las dos cotas de (47.5) y las colas máximas brownianas dan probabilidad de fallo menor que cualquier potencia de \(\lambda\), eligiendo el orden en \(u^{-j}\) suficientemente alto. La oferta en \(z\) pierde a lo sumo \(3\alpha\) respecto del máximo de \(H_i+G\). Además \(H_j-H_i\) es, salvo constante, el máximo corrido de \(C_2-C_1\). Si cambia en la celda, su nuevo máximo hasta \(z\) se alcanza en ella. La pérdida de \(C_2-C_1\) en \(z\) frente a ese máximo es a lo sumo \(2\alpha\). Se obtienen las dos desigualdades de (47.9).

Al sustituir el incremento de \(G\) por la cota inferior y restringir a \(|x-z|\le u^{-28}\) se obtiene una **condición necesaria**. Se descartan los sucesos de buen acoplamiento y pequeña oscilación antes de calcular su probabilidad. Multiplicar las probabilidades después de condicionar por el éxito del acoplamiento sería injustificado. Con tiempo \(r=u^{-28}t\) y factor vertical \(u^{14}\), la varianza por unidad sigue siendo \(2\). Las derivas en valor absoluto están acotadas por \(\Lambda u^{-14}=u^{-2}\). Para \(h=4\alpha u^{14}\) la condición necesaria se debilita a los órdenes estrictos

\[
 C_1^+<-D^++h,\qquad C_2^--h<C_1^-<-D^-+h
 \quad(0\le t\le 1).
\]

Las dos familias son independientes. En cada familia los movimientos son independientes entre sí. La tercera curva de la izquierda es esencial para la potencia obtenida.

Para comprobar la estimación de no colisión, trasladé las posiciones iniciales a \(c_j=(j-1)h\). Sin deriva, el intercambio tras la primera colisión empareja las permutaciones de llegada de signos opuestos. En la cámara \(b_1<\cdots<b_n\) la densidad superviviente es

\[
 (4\pi)^{-n/2}\exp\!\left(-\frac14\sum_j(b_j^2+c_j^2)\right)
 \prod_{\ell<j}\big(e^{hb_j/2}-e^{hb_\ell/2}\big).
\]

Cada diferencia pierde un factor \(h\) con peso integrable contra la gaussiana para \(0<h\le1\). Para derivas \(\mu_j\) de módulo a lo sumo uno se multiplica por \(\exp(\sum_j \mu_j(b_j-c_j)/2-\sum_j\mu_j^2/4)\). Es válido porque los puentes condicionados a ambas puntas no cambian. Así la derecha cuesta \(O(h)\), la izquierda \(O(h^3)\). En total,

\[
 h^4=4^4\lambda^2u^{72},\qquad
 \# I=O(\lambda^{-1}u^7),\qquad
 \mathbb P(\text{alguna celda})=O_\gamma(\lambda u^{79})
 =O_\gamma(\lambda^{0.921}).
\]

Los fallos rápidos conservan esa propiedad al unir sobre un número polinómico de celdas. Para (48.6) se descarta la condición de que \(j\) también esté activo y se usa sólo \(G_i\) para \(i<j\). Se suma sobre los pares de una lista fija. No hace falta acoplar columnas de destinos distintos, ni condicionar el lema por los datos brownianos iniciales.

## 5. Proposición 48.1

### 5.1. Qué se condiciona

En el producto de \(A,R,B\) independientes, defínase

\[
 X_i(s)=(A_{s,1}(R_{0,s}U_i))(y_i),\qquad
 \mathcal E=\sigma(B,R_{0,s},A_{t,1})
\]

con identidad en duración cero. La composición da \(X_i(s)=V_i(A_{s,t})\) y \(X_i(t)=V_i(R_{s,t})\). Las dos hojas centrales son independientes de \(\mathcal E\) por incrementos temporales independientes y el producto de campos. \(H_i,G_i,m_i,E_i\) son exteriores. Dado ese exterior, el teorema 46.1 se aplica a \(H_i\) tomado individualmente, pues es continuo y de crecimiento a lo sumo lineal casi seguramente. El funcional \(f\mapsto\sup_z(f(z)+G_i(z))\) es medible por supremos racionales. Así se obtienen las leyes condicionales marginales de \(V_i\). La ley conjunta aún queda por identificar.

En este uso del teorema 46.1, para cada perfil determinista admisible se integra contra la ley fija de la hoja. Las aplicaciones del núcleo se leen en un denso por continuidad, también cuando la entrada tiene dominio compacto e incluye sus extremos. Esto da funciones medibles de hoja y entrada y permite integrar después en \(\mathcal E\). No se necesita un evento de igualdad trayectoria por trayectoria simultáneo para todas las entradas.

### 5.2. Envolventes y localización

Los controles en (48.3) son para duraciones deterministas y tienen todos sus momentos uniformemente acotados. Al sustraer \(H_i(0)\) se puede ensayar \(x=z=0\) para la cota inferior, con pérdida controlada en función de \(\gamma\) y de los destinos fijos. Para la superior se usa

\[
 \frac{(x-z)^2}d+\frac{(z-y_i)^2}{w}
 \ge (x-z)^2+(z-y_i)^2
 \ge (x^2+z^2)/6-y_i^2 .
\]

La última desigualdad resulta de \(x^2+z^2\le 2(x-z)^2+3z^2\). El crecimiento lineal y los errores sublineales se absorben con costo polinómico en \(Z\). Para \(m_i\) basta poner \(x=z\). El mismo cálculo en \(R_{0,s}U_i(0)\), ensayando cero y usando la parábola de duración \(s\le1\), controla la constante \(H_i(0)\). A \(s=0\) vale cero. Se justifican existencia de máximos y los cuartos momentos necesarios más adelante.

Con \(Z\le u\), para \(r=|x|+|z|\ge L=u^{10}\) los términos \(O_\gamma(1+r+u(1+r)^{3/4})\) son \(o(r^2)\) uniformemente. Se descarta esa región en la maximización conjunta y en \(E_i\). Para \(|z|\le L\) en la maximización separada se descarta \(|x|>2L\) mediante \(|x-z|\ge |x|/2\) y la oferta \(x=z\).

Para (48.4) los cuadrados de lado \(\lambda\) son \(O((L/\lambda)^2)=O(\lambda^{-2.02})\). El fallo por la primera desigualdad está acotado en total por \(C_p\lambda^{-2.02+p/1000}\), con \(p\) arbitrario fijo. La segunda se obtiene en intervalos dobles por la marginal browniana de \(H_i-H_i(0)\) y el tamaño \(O(\lambda)\) de la deriva. En ningún paso se requiere independencia entre los tests.

Si \(|x-z|=b\lambda\), la pena parabólica es \(b^2\sqrt\lambda\). La subdivisión en tramos de longitud \(\le\lambda\) produce la cota superior \(\sqrt\lambda[(b+2)u-b^2]\) respecto de \(H_i(z)\), mientras la oferta diagonal da \(-\sqrt\lambda u\). Para \(b\ge u^3\) la primera es menor que la segunda. Maximizar la cuadrática da \(2u+u^2/4\), que es menor que \(u^4/3\) para \(u\) grande. Por eso \(|PH_i-H_i|<\alpha/3\) en \([-L,L]\). Fuera de \(E_i\) se pierde más de \(2\alpha/3\) respecto de \(m_i\), mientras en un máximo anterior se pierde a lo sumo \(\alpha/3\). Ésta es (48.5).

### 5.3. Una sola entrada en el caso compatible

La actividad de un índice en una celda se comprueba por el máximo de \(H_i+G_i\) en la celda ampliada en \(q\). La incompatibilidad se comprueba por las oscilaciones de diferencias. Ambas decisiones son exteriores. Para \(z\in E_i\cap[-L,L]\), cada celda que cruza \([z-q,z+q]\) tiene activo a \(i\). En un exterior compatible, copiar los incrementos del menor índice activo copia también los de \(i\) en esa celda. La suma por concatenación cancela todas las constantes, aun cuando cambie el índice elegido y aunque \(z\) sea un extremo compartido.

El soporte de \(F\) es un intervalo compacto que contiene esas ventanas y está en \([-3L,3L]\). Como \(q>\lambda\), para una distancia de a lo sumo \(\lambda\) se atraviesan a lo sumo dos porciones de longitud positiva. La nueva cota es \(\sqrt\lambda[(2b+3)u-b^2]\) respecto de \(F(z)\). También obliga a maximizar dentro de \(q\). Así se deduce (48.7) sin precisar una cota uniforme sobre el nivel absoluto de \(F\).

El lado derecho de (48.7) se define incluso si fallan los controles. Para el máximo restringido, los niveles abiertos \(m_i-\alpha-1/n\) permiten tomar supremos sobre un denso del intervalo. Por compacidad, cualquier límite de puntos casi óptimos satisface el nivel cerrado original. El caso vacío se decide separadamente. El vector completo es función exterior de **un único perfil de salida** \(PF\). Se compara su ley condicional completa y fuera del buen evento sólo se paga dos veces la probabilidad de fallo por test acotado. Sería incorrecto aplicar la ley de una entrada condicionando también por (48.4), que inspecciona la hoja central.

### 5.4. Cancelación y suma de errores

Sea \(I\) el evento exterior de incompatibilidad, \(D(P)=V(P)-m\) y \(J\) el buen evento que incluye los controles de ambas hojas. En el desarrollo de orden uno alrededor de \(m\) se tiene exactamente

\[
 \mathbb E\!\left[
 \psi(B)\mathbf1_I\sum_i\partial_i\varphi(m)
 \big(D_i(A_{s,t})-D_i(R_{s,t})\big)\right]=0 .
\]

Los coeficientes son exteriores y las primeras esperanzas condicionales son iguales por separado. Esta identidad no lleva \(\mathbf1_J\). No hay una hipótesis de que \(I\) sea independiente de \(B\), ni de que las componentes de \(D\) tengan segundos momentos mixtos iguales entre campos.

El resto está acotado por \((k^2/2)\|D(P)\|_\infty^2\). En \(I\cap J\) basta \(\alpha^2\mathbb P(I)\) y en \(I\setminus J\) basta \((\mathbb E\|D(P)\|_\infty^4)^{1/2}\mathbb P(J^c)^{1/2}\). Este segundo costo es \(O_\gamma(\lambda^2)\) o mejor. Con \(\alpha=\lambda^{0.496}\) el primero tiene potencia \(0.9+0.992=1.892\). Así (48.8) con \(1.89\) es conservadora. Un cálculo que usara sólo la primera potencia de \(\alpha\) daría \(1.396<1.5\) y no alcanzaría para sumar.

Se telescopan esperanzas de \(\psi(B)\varphi(X(s))\) en \(n=(1-\gamma)\lambda^{-3/2}\) intervalos. No se itera una probabilidad condicionada a que todos los pasos anteriores hayan tenido éxito. La suma es \(O_\gamma(\lambda^{0.39})\). En el intervalo final el incremento

\[
 \gamma^{-1/3}\big(H_i(y_i+\gamma^{2/3}x)-H_i(y_i)\big)
\]

tiene ley browniana de varianza \(2\) por unidad y deriva \(a_i\gamma^{1/3}\), independiente de la correspondiente hoja final. La envolvente de §41.2 acota por \(C\gamma^{1/3}\) la diferencia en primera norma entre cada salida y \(H_i(y_i)\). Al sumar en \(i\), queda \(O_k(\gamma^{1/3})\) para los tests por la cota de la primera derivada. Primero se envía \(n\) a infinito con \(\gamma\) fijo, después \(\gamma\) a cero. Las partes real e imaginaria de exponenciales, divididas por constantes adecuadas según la frecuencia, son tests admisibles. Al variar \(\psi\) entre indicadores borelianos se obtiene (48.1) incluyendo **todo \(B\)**.

## 6. Cambio de medida y concentración de la lista

Incluí cero y todos los puntos de quiebre en una partición finita sin repeticiones. En cada tramo \(\ell\) de longitud \(t_\ell\) sea \(s_{j\ell}\) la pendiente de \(\phi_j\). Bajo la ley original de las filas, la densidad de las filas trasladadas por \(\phi_j-\phi_j(0)\) es

\[
 \exp\left\{\frac12\sum_{j,\ell}s_{j\ell}
 (\Delta_\ell B_j-a_jt_\ell)
 -\frac14\sum_{j,\ell}s_{j\ell}^2t_\ell\right\}.
\]

Es el cociente de densidades para normales de varianza \(2t_\ell\), también a tiempos negativos. Los puentes y los incrementos de las colas exteriores no cambian. La masa es uno para cada \(W<\infty\). Tras ponderar (48.1), las hojas conservan su ley e independencia respecto de las filas transformadas por la construcción en producto. Se pondera una igualdad exacta ya obtenida. No hace falta uniformidad de las densidades cuando \(W\to\infty\). Una constante por fila sólo modifica \(|p|_b\) en la constante de la fila \(i\), que se cancela al reanclar.

La desigualdad de las rampas admite la versión más fuerte

\[
 \frac{|p|_\phi}{W}\le i-A-2D,\qquad
 A=\min((x_i-p_i)_+,1),\qquad D=\min((p_1-x_i)_+,1).
\]

En efecto, los tramos recorridos desde \(-\infty\) a \(p_1\) son consecutivos con índices decrecientes. Si el primer tramo positivo aparece en la fila \(j\), todas las partes positivas quedan dentro de \([x_j-1,x_j]\) por el orden de los picos. Si no hay ninguno, su longitud total es cero. La longitud positiva \(\ell_i\) en la fila \(i\) es a lo sumo \(1-A\). La contribución positiva total en unidades \(W\) es a lo sumo \(i\ell_i+(i-1)(1-\ell_i)\le i-A\). En \([x_i,x_i+1]\) toda fila utilizada tiene pendiente \(-2W\) salvo los puntos de quiebre, pues su pico ya pasó y \(x_k+1\ge x_i+1\). Se atraviesa longitud \(D\) allí. Esta prueba incluye \(i=1\) y picos coincidentes. Como \(A+2D\ge\min(r_p,1)\), da (48.9). La lista constante en \(x_i\) da igualdad \(iW\).

Como búsqueda adicional de contraejemplos comprobé exactamente esta versión reforzada en 407.940 máximos por extremos, sin violaciones. Usé \(W=2\), coordenadas en unidades de \(1/2\), \(1\le i\le6\), picos ordenados con repeticiones en \(\{-4,-2,-1,0,1,2,4\}\), último pico \(x_k\ge x_i\) en la misma malla y coordenadas de lista en los enteros de \(-7\) a \(7\) en esas unidades. Para reproducir el cálculo, fijar \(p_i\), inicializar \(T_i(p_i)=\phi_i(p_i)\) y \(-\infty\) en los demás puntos. En orden decreciente tomar

\[
 T_j(t)=\phi_j(t)+\max_{r\le t}\{T_{j+1}(r)-\phi_j(r)\}.
\]

Comparar cada valor finito \(T_1(p_1)\) con la cota. Este control finito es auxiliar. La prueba por longitudes cubre el continuo.

Para la primera optimización de §48.5 el supremo sin perturbación es \(B[i,0]+\sup_x(U_i(x)+P(x;y_i))<\infty\) por la parábola y el crecimiento lineal de \(U_i\). El segundo vale \(B[i,x_i]\). En ambos, la oferta de la lista constante sobrevive intacta tras añadir \(|p|_\phi-iW\). Para \(r_p\ge\varepsilon\) el supremo original menos \(W\min(\varepsilon,1)\) cae por debajo de esa oferta cuando \(W\) es suficientemente grande en cada realización. Para \(r_p<\varepsilon\), el orden asegura que **todas** las coordenadas se hallan a distancia menor que \(\varepsilon\) del pico. Por continuidad y finitud de la lista, las oscilaciones de las ofertas originales allí tienden a cero. La perturbación restante es no positiva. Al restar ambos supremos se cancelan las constantes y los términos \(B_i(x_i)\), quedando (48.10). Es legítimo restar \(U_i^W(x_i)\) en la comparación en ley porque (48.1) ponderada retiene las filas de las que depende.

## 7. Identificación completa, fuentes y límites del dictamen

Ordenar los orígenes sólo permuta los pares. La prueba admite destinos en cualquier orden, repetidos o no. La convergencia simultánea de (48.10) para una lista finita y \(W\) entero identifica todas las distribuciones finitas de cada hoja. La continuidad identifica su ley en \(C_{\rm loc}(\mathbb R^2)\). Para una lista de consultas de cuatro variables, se ordenan los tiempos distintos \(\tau_0<\cdots<\tau_m\). El vector de hojas consecutivas tiene ley producto en ambos campos. Cada consulta entre \(\tau_a\) y \(\tau_b\) se obtiene aplicando a esas hojas el funcional medible

\[
 \sup_{z_{a+1},\ldots,z_{b-1}\in\mathbb Q}
 \sum_{\ell=a}^{b-1}P(z_\ell,\tau_\ell;z_{\ell+1},\tau_{\ell+1}),
 \qquad z_a=x,\quad z_b=y .
\]

La composición y la continuidad permiten ese supremo racional. Esto resuelve también intervalos anidados o cruzados sin atribuirles independencia. La separabilidad en el dominio \(s<t\) identifica la ley del campo continuo. Por el teorema 19.1, toda subsucesión admite extracción convergente y se pueden extraer además precios convergentes en el compacto. La única ley límite posible es la de \(R\).

El alcance de (48.11) es convergencia en ley localmente uniforme a duraciones positivas en las cuatro coordenadas del mismo entorno, para cada secuencia determinista de precios en un compacto interior. El campo crudo puede valer \(-\infty\) y su error se mide en probabilidad con costo infinito si falta acceso. El piso \(H^+\) interviene en la interpolación y en los controles de momentos. No se obtiene un límite simultáneo indexado por el precio, una estimación uniforme hasta duración cero ni un momento finito del error crudo en presencia de inaccesibilidad.

Contrasté la atribución de la estrategia con [Dauvergne y Zhang, arXiv:2412.13032v3, §2.3](https://arxiv.org/pdf/2412.13032v3#page=15), [§§3.2–3.4](https://arxiv.org/pdf/2412.13032v3#page=18) y [§4](https://arxiv.org/pdf/2412.13032v3#page=24). Allí se emplean el horizonte, la interpolación temporal, la compatibilidad cerca de máximos y una perturbación de los datos. El manuscrito de BD da su propio control de la variación cerca de un competidor y usa cancelación de primer orden. No necesita importar la proposición 3.11 ni el teorema de caracterización de esa fuente. Son suficientes las propiedades de referencia de DOV y BSS cotejadas arriba.

**Ampliaciones opcionales.** En §47.3 añadiría el cociente \(C_\gamma u^{-14}\) para hacer explícita la uniformidad en orígenes no acotados. En §48.1 escribiría \(X_i(s)\) y sus dos expresiones consecutivas para que se vea directamente qué se telescopa. En §48.4 indicaría las potencias \(1.892\) y \(1.396\) para exhibir por qué la cancelación es necesaria con las estimaciones usadas. En §48.5 la cota reforzada \(i-A-2D\) permite revisar por separado el costo de cada extremo. Ninguna de estas ampliaciones altera el resultado.
