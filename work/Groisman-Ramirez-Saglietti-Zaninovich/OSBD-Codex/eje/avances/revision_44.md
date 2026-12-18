# Revisión adversarial de [44] · Base de la comparación en ley

**13 de diciembre de 2026. Dictamen favorable.** Revisé [44](44_base_de_la_induccion.md) con SHA256 1d8832af33898024eb56c6dde5b1f5aadcb65c5c072d52f1a2606a5b10b86131. Acepto (2)–(6), las cuatro pruebas de [39, §1](39_pruebas_de_distancia.md) en la base hasta $R_e$, las dos estimaciones de [39, §2] para la referencia a toda altura y (8)–(9) bajo (7). En las cotas de leyes la ventana es determinista, con constantes uniformes en su traslación. La simultaneidad de las estimaciones de Poisson sobre cajas escogidas por los relojes se exige dentro de una ventana física de grado polinómico prefijado. Son alcances diferentes.

Los §§1–5 auditan la prueba escrita, tomando como entradas [08, §§1–2](08_geometria_minima.md) y [25, (1)–(3)](25_centro_y_curvatura.md), con sus respectivas revisiones [08, §1](revision_08.md) y [25, §§1–5](revision_25.md). Cotejé los enunciados brownianos con [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309), en adelante DOV. En §§6–7 doy una **variante independiente** para simplificar las dependencias de esta nota. Permite omitir [08] y [25] y da también el acoplamiento de [39, §2] para las visitas a todo nivel en la base. Esta variante queda separada para su propia revisión. No presupone las comparaciones a alturas superiores.

## 1. Parámetros, puntas y ley de muestreo

La pendiente es duración física por fila. De [43, (1)](43_consistencia_de_centros.md) se conserva $s_m=\sqrt\lambda\,m^{1/3}$ y **$w_m=2\lambda m^{2/3}$**. Para $m_0\le j\le(1-c)m$ el margen de cada punta de $J_j$ desde $J_m$ es $\ell^{1-1/1000}\log(m/j)\ge c\ell^{1-1/1000}$. La contracción total relativa es $O_\nu(\ell^{-1/1000}\log\ell)$. Son válidas las cuentas
$$
 \ell^{-1/500}\le e_m\le\ell^{-1/1000},\qquad
 e_mR_c^p\ge\ell^{-1/500+10000/10^6}=\ell^{8/1000},\qquad
 R_e^3m_0^{-1/3}\le\ell^{3/10000-1/150}=o(1).
$$
El cociente $m_b/m_0$ diverge y $\xi<1/3$. El uso de $\nu\ge1$ da un **tope** de altura. Esta base por sí sola no da una afirmación para $m<m_0$.

Trabajemos en una realización localmente finita sin dos marcas de igual tiempo, suceso de probabilidad uno simultáneo en ventanas acotadas. Para cualquier intervalo $[u,v]$ se tiene la representación
$$
  L_m(u,v)=\max_{u=t_0\le\cdots\le t_m=v}
             \sum_{i=1}^m\big(N_i(t_i)-N_i(t_{i-1}-)\big),       \tag{R1}
$$
con acumulados desde un origen anterior. Para $K_m^{\rm raw}$ se exige que cada sumando sea positivo. Toda cadena permite elegir cortes entre sus marcas, completando las filas vacías del libre con cortes iguales si hace falta. Recíprocamente, las listas completas de marcas por intervalo se concatenan en orden estricto. Un tramo $[t,t]$ puede aportar una marca y la aporta **una sola vez**. Las filas adyacentes no pueden recoger una marca al mismo tiempo. Esto prueba también la composición (2) en inviabilidad. La semicontinuidad superior y la medibilidad en la estructura de [29, §1](29_varias_sustituciones.md) se ven enumerando las subcadenas en la ventana, finitas, cada una admisible en un cerrado de puntas. Para los eventos de igualdad de restricciones se puede usar la igualdad de hipógrafos.

Una duración $\ge c m\ell$ da viabilidad por los huecos simultáneos de las filas, incluso si los extremos efectivos se eligen después de observarlas. Basta una malla de intervalos enteros de longitud $\lfloor c\ell/4\rfloor$ contenidos en los intervalos usados. El piso es esencial para los ensayos en esperanza. En extremos deterministas hay probabilidad positiva de inviabilidad y la media del crudo extendido es $-\infty$. No se compone con piso en (2).

Para pasar de $(u,v]$ a $[u,v]$, si $L^\circ,K^\circ$ son los máximos libre y con visitas en el primero, se tiene
$$
   0\le L_m-K_m^{\rm raw}\le 1+L^\circ-K^\circ.
$$
En efecto $L_m\le L^\circ+1$ y $K_m^{\rm raw}\ge K^\circ$. La afirmación vale incluso si $u$ es una marca elegida con los relojes. Esto basta en todos los usos de [25]. No se identifica una semilla con la cadena de visitas completas. Tampoco se necesita acotar la oscilación del máximo con visitas por el número de marcas retiradas, lo cual fallaría ya al retirar la única marca de una fila.

## 2. Construcción browniana de las cuentas

Para $Z\sim{\rm Pois}(1)-1$ las masas de $J$ suman $\mathbb E(Z+1)=1$. Si $\tau$ es la salida indicada, para $j\ge1$ la probabilidad de salida superior condicional es $1/(j+1)$. En $j=0$ la posición detenida es cero. Se recuperan así todas las masas $p_j$, $j\ge0$, y la restante en $-1$ es $\sum_{j\ge1}j p_j=p_{-1}$. La salida del intervalo simétrico de radio $1+j$ domina a $\tau$ y sus momentos se acotan por escalamiento y la cola geométrica en unidades de tiempo de orden $(1+j)^2$. La detención en las dos martingalas da $\mathbb E(\tau\mid J=j)=j$ y $\mathbb E\tau=\mathbb E[Z(Z+1)]=1$. Se usan umbrales independientes del movimiento y del pasado. Los pares sucesivos de posición incremental y duración son independientes por Markov fuerte, aun con duraciones nulas. **Dentro** de un par no se requiere independencia.

Pongamos $n\le C\ell^{21/20}$ y $T_i$ igual a la suma de las primeras $i$ duraciones. Para cada entero $q\ge1$ la expansión del momento y la unión dan
$$
 \Pr\{\max_{\text{filas},\,i\le n}|T_i-i|>\ell^{56/100}\}
 \le C_q m_b n^{q+1}\ell^{-112q/100}
 \le C'_q\ell^{11/10-7q/100}.
$$
La reflexión en una cubierta de intervalos solapados de longitud $2\ell^{56/100}$ cuesta un polinomio por $\exp(-c\ell^{6/100})$ al nivel $\ell^{31/100}$. Este suceso de oscilación se impone a la trayectoria completa antes de evaluar los tiempos aleatorios. En la malla entera el acumulado es $i+B(T_i)$, y entre enteros bastan la cuenta de una celda, la oscilación y una unidad de deriva. La inserción uniforme condicional conserva la ley Poisson de tasa uno. Se toman filas independientes en el orden de recorrido de [28, §1](28_suavizado_browniano.md). Los dos límites del acumulado quedan cubiertos y (R1) cuesta dos errores por fila, lo que da (4).

En $m\le m_b$, $m v_*=O(m/\ell)$ y $W_m=O(1)$ en [25]. Tomar pérdida $1/50$ en su (3) y aplicar §1 da el déficit invocado. Al dividir (4) por $s_m$ el peor exponente es $-19/100+1/30=-47/300<-1/8$. La pérdida de visitas es todavía menor. Los momentos de orden $2q$ de ambas normas son polinómicos en $\ell$, incluso en la excepción, por el piso, la cuenta total de marcas y los supremos de incrementos brownianos en el intervalo físico. Cauchy–Schwarz sobre la excepción, con su potencia elegida después de $q$, justifica el paso de (5) a $L^q$. La afirmación uniforme en la traslación significa que para **cada** intervalo determinista se puede elegir el acoplamiento con las mismas constantes. Un solo acoplamiento con ese error en toda la recta no se deduce.

## 3. Escala browniana, orden y subdivisión

La deriva uno se suma a la duración $V$. Al dividir el tiempo por $m\lambda$ y el peso browniano sin deriva por $\sqrt{m\lambda}$, la resta de la tangente da exactamente [28, (1)]. En un compacto fijo, [DOV, Teo. 1.3 y Prop. 10.6](https://arxiv.org/pdf/1812.00309) a duración uno proporcionan momentos de todos los órdenes, incluso una cola $C\exp(-c u^{3/2})$ para la norma centrada por la parábola y $u\ge1$. Para una caja unitaria de centro $(x_*,y_*)$ las coordenadas nuevas son $(\lambda/\mu)(x-x_*,y-y_*)$ con $\mu=\lambda+w_m(y_*-x_*)/m$. Esta pendiente sigue siendo comparable y la referencia se define aunque $\mu$ salga de $J_m$. Para $z=y-x$,
$$
 \frac{V+2\sqrt{mV}-\mathcal T_{m,\lambda}(V)}{s_m}
      =-\frac{4z^2}{(1+\sqrt{V/(m\lambda)})^2}.
$$
En la carta centrada en $\mu$ la expresión análoga es acotada. En la original difiere de $-z^2$ en $O(R^3m^{-1/3})=o(1)$. La unión de $O(R^2)$ cajas da norma en $L^q$ a lo sumo $C_q R^{2/q}$. Para [39, (4)] con potencia $H$ basta $q\ge\max(H,2/\rho_0)$, separando $D<R^{\rho_0}$.

Para la localización tomemos una pareja fija de extremos. En un nodo de $d$ filas con extremos **deterministas** y duración $V'\in[\lambda d/4,4\lambda d]$, el corte después de $a=\lfloor d/2\rfloor$ filas maximiza la suma de dos libres independientes con el segundo invertido en tiempo y filas. Tras reescalar a duración uno son las dos primeras líneas de los conjuntos ordenados de [DOV, Lema 9.3](https://arxiv.org/pdf/1812.00309#page=47). El centro es $a/d$, también si $d$ es impar. El lema controla todos los máximos. Al volver a tiempo físico la escala de desviación es $\le V'd^{-1/3}\le4\lambda d^{2/3}$. El exponente de cola $3/4$ sirve para todos los nodos ensayados.

Explicito el orden en tiempos de corte para evitar una inversión al etiquetar las filas. El peso browniano es una suma de diferencias de valores en cortes consecutivos. Dados dos vectores de cortes, el mínimo y el máximo coordenada a coordenada conservan juntos la suma de pesos. Si los extremos están ordenados y ambos vectores eran óptimos, el mínimo y el máximo son óptimos para los extremos menores y mayores, respectivamente. En el conjunto compacto de óptimos, tomar máximos sucesivos de un óptimo por cada coordenada máxima produce un óptimo mayor que todos los demás. Estos óptimos mayores están ordenados en las dos puntas, de acuerdo con [DOV, Lemas 3.5–3.6](https://arxiv.org/pdf/1812.00309#page=19). Cada restricción del mayor a una subfranja con sus cortes es el mayor entre esos cortes, pues en caso contrario se podría sustituir por uno mayor.

En el nivel $k$, para cada nodo no vacío, $d$ es un redondeo de $m2^{-k}$ y $d\asymp m2^{-k}$. Por ello el número de parejas por nodo es $\le C(C_2)(1+r)^2 2^{4k/3}$. La probabilidad de fallo de toda la malla se acota por
$$
 C(C_2)(1+r)^2\sum_{k\ge0}2^{7k/3}
           \exp[-c r^{3/4}(k+1)^{3/2}]\le C_A r^{-A}.
$$
El umbral de cada ensayo se fija antes de $C_2$. Al pasar de un padre de tamaño $D'$ a un hijo se divide el error del corte por al menos $D'/3$ para estimar el cambio de pendiente. Sumando los ancestros se obtiene $C\lambda r(k+1)^2d^{-1/3}$. En los nodos activos es $\le C\lambda C_3^{-1/3}$ y el paso de malla dividido por $d$ es $\lambda d^{-1/3}$. Con $C_3$ grande ambos pares redondeados están en el rango ensayado. El orden recién probado encierra el corte real entre sus dos versiones redondeadas. Sus interpolaciones distan a lo sumo un paso de la real. Esto da (6) sin condicionar en las puntas aleatorias. Al comparar con la recta original los errores de los ancestros se suman con factores a lo sumo uno. La serie de [44, §4] converge y fija $C_2$ sin circularidad.

En un nodo detenido la duración por fila sigue siendo $O(\lambda)$, pues el último cambio se controló en el padre activo. El cociente del error residual con $r w_m$ es $O(r^2(1+\log m)^6m^{-2/3})=O(m^{-1/2}(1+\log m)^6)$ para $r\le m^{1/12}$. Para $m^{1/12}<r\le C m^{1/3}$ basta la potencia $4A$ en el umbral $m^{1/12}$, ajustando constantes. Más allá la desviación es imposible.

En la fila $i$ se puede tomar el tubo como la envolvente de las interpolaciones del haz en los dos cortes $i-1,i$, ampliada por el margen. La pérdida de separación al incluir la porción horizontal es $O(\lambda)=o(w_m)$. Las dos trayectorias diagonales mayores encierran una óptima de cada par del rectángulo. Los tubos son deterministas y disjuntos fila por fila. Para cada copia se conservan los incrementos dentro de su tubo y se usan movimientos nuevos independientes fuera, anclando por incrementos. Las copias son independientes entre sí. Se exige contención en el original y en la copia correspondiente, lo que da las dos desigualdades de pesos para **todas** las puntas de cada rectángulo. Tomar $r=c\sqrt D$ con $c$ suficientemente chico da el fallo de [39, §2] al aumentar la potencia. Para $D$ acotado basta la cota uno.

## 4. Las cuatro pruebas para perfiles arbitrarios

La operación de maximizar contra los perfiles de [29, §1] es 1-Lipschitz en norma uniforme, al igual que la parte positiva con umbral fijo. Para (B) basta $2\ell^{-1/8}\le e_m$. En (U) se pagan a lo sumo dos errores y en (S) tres, usando dos acoplamientos independientes para el término separado. Para $D<\ell^\zeta$,
$$
 T(R,D)\ge 2^{1-h}\ell^{-1/500-\zeta h},\qquad
 1/500+\zeta h< 3/250<1/8.
$$
Así se obtiene $C_*=2$ para $h$ fijo. Si el rango grande de $D$ es vacío no se requiere más. Si no, $\ell^\zeta\le D\le R^2\le\ell^{2/10000}$. En este rango basta un error menor que toda potencia de $\ell^{-1}$ porque $T(R,D)\ge 2^{1-h}\ell^{-1/500-2h/10000}$. Para la norma parabólica a nivel $D/4$ se usa la unión de las cajas **unitarias**, a costo $C_q R^2D^{-q}$ y la excepción de (5). Usar sólo un exponente fijo en [39, (4)] sin comparar $D$ y $R^{\rho_0}$ no bastaría.

En el modelo de visitas cada restricción de un óptimo de déficit $b$ frente al libre tiene déficit $\le b$ frente a su propio libre, ya que la mejora en la restricción se puede inyectar en el libre global por (R1). Definiendo $\Lambda$ como en [08, §1], para $j\ge c_0\Lambda^{12}$ se tiene $b/(\sqrt\ell j^{1/3})=O(\ell^{-12/25})$ y $j^{-1/3}\sqrt{\Lambda+b/(\sqrt\ell j^{1/3})}=o(1)$. Vale [08, (2)] con pendiente $V/m$. Para prefijos más cortos basta el extremo del primer prefijo de $\lceil c_0\Lambda^{12}\rceil$ filas, que existe pues $m_0$ crece como potencia. Así los cortes y las marcas en cada fila están en un radio $K w_m$, donde $K$ es polilogarítmico. Esto basta para $\sqrt D\ge\ell^{\zeta/2}$. Se usa la misma construcción de tubos de §3 con relojes independientes fuera y viabilidad en las tres realizaciones. La justificación se hace sobre el evento simultáneo de [08] y [25] antes de escoger la trayectoria.

Para cada ley, en norma de error $\le D/4$ las colas de (C) se anulan y las alternativas suprimidas de (U) no ganan. En (S) los cruces tampoco ganan y el acoplamiento de restricciones identifica los dos máximos. En la excepción se resta la prueba determinista sobre la parábola, común a ambas versiones en (U) y (S) por las condiciones de desventaja. El módulo del residuo está acotado por la suma de a lo sumo tres normas de error, también si $b=-\infty$ donde se admita. Los momentos polinómicos y Cauchy–Schwarz cierran las esperanzas uniformemente en los perfiles y el umbral. La prueba escrita no usa un acoplamiento de las visitas a niveles de separación que crezcan más despacio que toda potencia.

## 5. Estimaciones gruesas

De [43, (12)] con $i=m_0$ y centros base exactos se deducen $|U_m|/\sqrt\ell\le C e_i i^{-2/3}$ y $\sqrt\ell |V_m|\le C e_i i^{-1/3}$ en la intersección de pendientes. Esto implica (7). Si aún no se tiene aquella comparación de alturas, (7) queda como hipótesis.

Con $x=V/(m\lambda)$, la mitad del cuadrado de [08, (1)] dividida por $s_m$ es $m^{2/3}(\sqrt x-1)^2/2$, incluso cuando $V=0$, y el error es polilogarítmico. El término de cambio de centro cuesta $C\ell^{-1/200}m^{2/3}(1+|x-1|)$. Como $|x-1|\le 1+2(\sqrt x-1)^2$, se absorbe una fracción del cuadrado, obteniendo (8). Para (9) se puede redondear el libre al interior de una malla entera en duración comparable, con error de forma $O(1)$. La contribución de las visitas dividida por $m\sqrt\ell$ es a lo sumo
$$
 C\ell^{-3/2}
 +C_\eta\ell^\eta\left((m\sqrt\ell)^{-1}
                 +(\ell\sqrt m)^{-1}+\ell^{-4}\right).
$$
El primer término es el centro $m v_*$. Esto da (9) con margen y la afirmación relativa a la forma para $V/m\asymp\ell$. Al alejarse una fracción fija de $\ell^{-1/1000}$ en pendiente relativa, la penalización es al menos $c m^{2/3}\ell^{-2/1000}$. Domina tanto el error de centro como el polilogaritmo, pues $m_0^{2/3}\ell^{-2/1000}\ge\ell^{1/75-1/500}$.

## 6. Variante para (5), los tubos grandes y (8)–(9) sin [08] ni [25]

Para estos resultados basta (4), el control browniano puntual de §3 y estimaciones elementales de Poisson. En esta sección $K$ permite potencias fijas de $\log\ell$ y puede cambiar en cada aparición. Se exige simultaneidad en toda ventana física polinómica prefijada con excepción $O_A(\ell^{-A})$ para cada $A$.

**Visitas en una caja corta.** Sea $1\le d\le m_b$ y $V\asymp d\ell$. Fijemos $L=C_A\log\ell$ con constante suficientemente grande según la ventana. Por comparación con intervalos de puntas enteras, la probabilidad de vacío y Chernoff, en cada fila todo intervalo de longitud $L$ contiene al menos una marca y todo intervalo de longitud $\le dL$ contiene como máximo $C dL$ marcas. Las cotas son simultáneas en $d$. Para un óptimo libre de (R1) reemplacemos los cortes por
$$
 t'_i=u+(1-dL/V)(t_i-u)+iL,\qquad 0\le i\le d.
$$
Las puntas quedan fijas, cada fila recibe duración al menos $L$ y $|t'_i-t_i|\le dL$. El cambio pierde a lo sumo $2CdL$ en cada fila, incluyendo los lados cerrados. Así
$$
          0\le L_d-K_d^{\rm raw}\le C' d^2 L.                    \tag{R2}
$$
Esta cota es más débil que la de [25] en la base, pero $d^2L/(\sqrt\ell d^{1/3})\le C_A\ell^{-5/12}\log\ell$. Por ello (4) conserva (5) y sus consecuencias en esperanza.

**Tangente para bloques cortos.** Sea $T=\ell^{21/20}\log^2\ell$. El argumento de §2 sigue dando (4) en un intervalo de longitud $T+4$, pues el costo de unión añade $O_q((\log\ell)^{2q+2})$ al factor $\ell^{11/10-7q/100}$. Para todo par fijo de extremos enteros de duración $v\le T+2$ y toda banda de $d\le m_b$ filas, el peso browniano sin deriva tiene ley $\sqrt v L^B_d(0,1)$. Por §3, $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ tiene cola $\le C\exp(-c u^{3/2})$ al nivel $u\ge1$ uniformemente en $d$. Los $d$ acotados se cubren aumentando las constantes por la suma de las oscilaciones brownianas. Por el acoplamiento, la desigualdad
$$
 |L_d(u,u+v)-v-2\sqrt{dv}|
       \le K\sqrt v\,d^{-1/6}+C d\ell^{31/100}                   \tag{R3}
$$
vale a esas puntas con fallo arbitrario. Se transfiere primero a la ley de Poisson de la caja fija y después se unen todas las cajas enteras, en número polinómico. No se precisa un acoplamiento simultáneo con el mismo movimiento en las cajas de la unión.

Para una duración real $v\le T$ se redondea al exterior para el alto y al interior para el bajo cuando $v/d\asymp\ell$. El cambio de la forma cuesta $O(1+\sqrt d)$ incluso cerca de cero. Sea $\theta\asymp\ell$ y $x=v/(\theta d)$. Restando la tangente, la forma deja $-\sqrt\theta\,d(\sqrt x-1)^2$. El primer error en (R3) cuesta $K\sqrt\theta\,d^{1/3}\sqrt x$, y su parte en $|\sqrt x-1|$ se absorbe con media pérdida cuadrática y $O(K^2\sqrt\theta\,d^{-1/3})$. El error del acoplamiento es $o(\sqrt\ell\,d^{1/3})$. Por tanto
$$
 L_d(u,u+v)\le \mathcal T_{d,\theta}(v)
     -c\sqrt\theta\,d(\sqrt x-1)^2+K\sqrt\ell\,d^{1/3}.          \tag{R4}
$$
Para $v>T$ se aplica la cota simultánea por fila $N_i([a,b])\le b-a+C_A(\sqrt{(b-a)\log\ell}+\log\ell)$ por Chernoff y redondeo exterior. Sumando (R1) y usando Cauchy–Schwarz se obtiene
$$
 L_d(u,u+v)\le v+C_A(\sqrt{dv\log\ell}+d\log\ell).
$$
Como $x\ge c'\log^2\ell$, el error es $o(v/\sqrt\theta)$ y vale (R4) también aquí, por ejemplo con $c=1/2$. La pendiente $\theta$ se puede insertar después de las uniones. Por (R2)–(R3), cuando $v/d\asymp\ell$,
$$
 K_d^{\rm raw}(u,u+v)\ge v+2\sqrt{dv}-K\sqrt\ell\,d^{1/3}.        \tag{R5}
$$

**Tubo de §4 de este dictamen.** Para $m$ en la base y $V/m=\theta\asymp\ell$, sean $v$ y $V-v$ las duraciones de un prefijo de $j$ filas y del resto de un óptimo con visitas. Por (R5) en la raíz y (R4) en los dos trozos, descartando el segundo cuadrado,
$$
  \frac{(\sqrt v-\sqrt{\theta j})^2}{\sqrt\theta}
         \le K\sqrt\ell\,m^{1/3}.
$$
Al multiplicar la cota de la diferencia de raíces por su suma $\le2\sqrt V$, se obtiene $|v-jV/m|\le K\ell m^{2/3}$ para todos los prefijos de una vez. Se recupera el tubo usado en (S) a niveles $D\ge\ell^\zeta$. Esta prueba evita necesitar el control más fino en $j$ de [08, (2)].

**Todas las alturas.** Para $m>m_b$ se usan $\lceil m/m_b\rceil$ piezas equilibradas con $m_b/3\le d_i\le m_b$. Para el alto se toman los cortes de una cadena cualquiera y se suman (R4) con $\theta=\lambda$. La convexidad de $x\mapsto(\sqrt x-1)^2$ en $[0,\infty)$ da al menos la penalización global por Jensen con pesos $d_i/m$. Para el bajo con $V/m\asymp\ell$ se concatenan las piezas de (R5) en los cortes proporcionales a sus alturas. Las formas se suman exactamente. En los dos signos el error total es
$$
     K\sqrt\ell\sum_i d_i^{1/3}
       \le K'\sqrt\ell\,m\,m_b^{-2/3}
       =o(\sqrt\ell\,m\,\ell^{-1/200}).
$$
Para $m\le m_b$ se usa directamente (R4) o (R5). Al cambiar la tangente por el centro como en §5 resultan (8)–(9) bajo (7). Así se obtienen las conclusiones necesarias de [44] sin emplear ninguna comparación global previa entre las visitas y el libre de Poisson.

## 7. Complemento opcional para [39, §2] en la base a todo nivel

El tubo de radio polilogarítmico de la prueba escrita no da por sí mismo el acoplamiento si $D$ aumenta lentamente. En la base se puede obtener una cola uniforme de separación. El punto es que hay orden también para las visitas y que la comparación en peso se necesita sólo en parejas fijas de la malla diádica.

### 7.1. Orden y cortes casi óptimos en la referencia

Para dos vectores de (R1) con todas las visitas, el mínimo y el máximo coordenada a coordenada conservan las visitas. En el mínimo, el intervalo de cada fila contiene al intervalo original que da su extremo derecho. En el máximo contiene al que da su extremo izquierdo. Los dos pesos juntos se conservan por la expresión de acumulados. El conjunto admisible es cerrado para cada realización localmente finita. Por el mismo argumento que en §3 existe un óptimo mayor, es monótono en las puntas viables y se restringe al óptimo mayor entre los cortes de cada subfranja. Estas propiedades se afirman para el crudo viable.

Sean $d\ge2$, $a=\lfloor d/2\rfloor$, $t=a/d\in[1/3,2/3]$. Escribamos $B_j(x)=L_j^B(0,x)$ sin deriva y tomemos una copia independiente $B'_{d-a}$. Definamos
$$
 H(x)=B_a(x)+B'_{d-a}(1-x),\qquad
 Z=\max_{0\le x\le1}H(x)\ \stackrel{\rm ley}= B_d(1).
$$
Para $r\ge1$ se tiene
$$
 \Pr\{\exists x\in[0,1],\ |x-t|\ge r d^{-1/3},\
                H(x)\ge Z-d^{-1/6}\}\le C e^{-c r^3}.            \tag{R6}
$$
Aquí se necesita tolerancia de peso, que no forma parte del enunciado de DOV, Lema 9.3. Doy la prueba.

La pérdida de forma en $x$ es
$$
  2\sqrt d-2\sqrt{a x}-2\sqrt{(d-a)(1-x)}
   =\sqrt d\big[(\sqrt t-\sqrt x)^2+
                (\sqrt{1-t}-\sqrt{1-x})^2\big]
   \ge \tfrac12\sqrt d\,(x-t)^2.
$$
Para $r$ grande podemos excluir $Z<2\sqrt d-r^2d^{-1/6}/8$ a costo $C e^{-cr^3}$ por la cola puntual de §6. En $x\in[\delta,1-\delta]$ con $\delta=1/100$ dividimos a cada lado de $t$ en intervalos $j\le d^{1/3}|x-t|\le j+1$. En cada intervalo, la norma de $d^{1/6}(B_a(x)-2\sqrt{a x})$ tiene cola $\le C e^{-c u^{3/2}}$ al nivel $u\ge1$, uniformemente. En efecto se toma un punto $x_0$ del intervalo interior, se divide el tiempo por $x_0$ y se aplica [28, (1)] en el compacto de argumentos $(0,a^{1/3}(x-x_0)/(2x_0))$. La diferencia entre la forma y su tangente, tras normalización, es $O_\delta(1)$ por Taylor. El cociente $d/a$ es acotado. Se usa §3 y para un número acotado de filas se suman las oscilaciones directamente. Vale lo mismo para la segunda franja invertida. Si $j\ge\lfloor r\rfloor$, el suceso buscado exige en una de las dos franjas un exceso normalizado $\ge c' j^2$ para $r$ grande. Sumar $C\exp(-c j^3)$ da la cota.

Para el extremo $x\le\delta$ se pueden usar los máximos de las dos franjas hasta tiempos $\delta$ y $1$. Para una franja sin deriva, todo $b$ y $T>0$,
$$
  \Pr\{\sup_{0\le z\le T}B_j(z)\ge b\}
       \le 2\Pr\{B_j(T)\ge b\}.
$$
Al primer alcance, que es una detención para las $j$ filas, basta prolongar en la última fila. Con probabilidad condicional al menos $1/2$ el incremento restante es no negativo. La suma de las formas terminales en este extremo es $2\sqrt d(\sqrt{t\delta}+\sqrt{1-t})\le 2\sqrt d(1-c_0)$ con $c_0>0$ absoluto. Al excluir $Z<2\sqrt d-c_0\sqrt d/2$ y aplicar la cota de los máximos, el coste es $Ce^{-c d}$ por las colas puntuales a escala normalizada de orden $d^{2/3}$. Para el otro extremo se intercambian las franjas. Si $r>d^{1/3}$ el suceso es vacío, y en el resto $e^{-c d}\le e^{-c r^3}$. Aumentando la constante para $r$ acotado se prueba (R6).

### 7.2. Transferencia y acoplamiento

Fijemos una pareja determinista de la malla de §3 para $d\le m_b$ filas y $V'\in[\lambda d/4,4\lambda d]$. Apliquemos (4) en la banda completa y en sus dos partes, para todos los cortes, usando las mismas filas acopladas. La estimación fila por fila de §2 proporciona precisamente esa simultaneidad. Por (R2) en la banda entera, si $x$ es la fracción de duración de la primera parte de cualquier óptimo con visitas, el libre browniano obligado a cortar allí dista en peso de su máximo a lo sumo
$$
 C d\ell^{31/100}+C_A d^2\log\ell
       =o(\sqrt{V'}\,d^{-1/6}).
$$
Para la parte obligada basta que cada peso con visitas esté dominado por el libre de Poisson, aun en duraciones muy cortas. Al retirar la deriva común y dividir por $\sqrt{V'}$, (R6) controla la posición de ese corte. En la ley de Poisson, la probabilidad de inviabilidad o de desviación mayor que $C r\lambda d^{2/3}$ es por tanto $\le C e^{-c r^3}+O_A(\ell^{-A})$ para cada pareja fija.

Se repite la subdivisión de §3 con umbral local $r(k+1)^2$. El costo exponencial se suma como allí. El número de ensayos es polinómico en $\ell$ para $1\le r\le m^{1/12}$ y se puede absorber la suma de los $O_A(\ell^{-A})$ en cualquier potencia de $r^{-1}$. En esa unión se trabajan exclusivamente probabilidades de los relojes. Las puntas reales de los nodos son viables por restricción, las redondeadas por los ensayos. El orden de §7.1 permite el mismo encierro. Para los rectángulos de [39, §2] se añade la viabilidad de todas las puntas en las tres realizaciones, con fallo arbitrario en $\ell^{-1}$. Se aplica el argumento de las esquinas y tubos de §3 conservando ahora los relojes. Como $D\le R_e^2$, el coste residual se absorbe en $C_H(1+D/R^{\rho_0})^{-H}$ para todo $H$ fijo.

La otra cota de [39, §2], la de norma a todo nivel, ya resulta en la base de (5) en $L^q$ y §3 por desigualdad triangular. El complemento de este apartado se refiere sólo a $m_0\le m\le m_b$. No aporta por sí solo la inducción de una sola ley en las alturas mayores, ni identifica la ley de un campo por las cuatro pruebas.
