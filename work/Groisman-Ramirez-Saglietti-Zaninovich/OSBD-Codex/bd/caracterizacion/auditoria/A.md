# Revisión A · Filas, columnas, cotas y composición

15 de diciembre de 2026. Revisión independiente del tramo inicial del Teorema 47.1.

**Dictamen del tramo.** La recuperación de ambas familias de marginales, el control espacial global de cada hoja determinista, la composición para toda terna determinista y la reducción a identificar una hoja completa se deducen de las hipótesis escritas. No encontré una implicación injustificada en este tramo. La igualdad conjunta de una hoja sigue siendo una tarea matemática aparte. Al final doy un ejemplo que descarta un atajo para ese paso.

Leí [§47, líneas 13–131](../../prueba_kpz/desarrollo/sections/47_horizon.tex#L13), [§48](../../prueba_kpz/desarrollo/sections/48_joint.tex) y las definiciones y estimaciones pertinentes de [§41](../../prueba_kpz/desarrollo/sections/41_fields.tex). El argumento siguiente parte exclusivamente del enunciado abstracto, con $R$ el paisaje de referencia. No evalúo la prueba de invariancia, las comparaciones brownianas ni la identificación conjunta ulterior.

## 1. Cuantificadores y leyes recuperadas

La desigualdad entre valores de $A$ se cumple en un solo evento de probabilidad uno para todos los argumentos reales. Se intersectan sus versiones racionales y se usa la continuidad en el dominio abierto de tiempos estrictamente ordenados. Para la independencia, dada una partición real **determinista**, se aproxima la partición entera por particiones racionales que preservan el orden. Se factoriza la esperanza del producto de pruebas continuas acotadas de listas finitas en cada intervalo y se pasa al límite. Las evaluaciones en $\mathbb Q^2$ generan la $\sigma$-álgebra de Borel de $C_{\rm loc}(\mathbb R^2)$, así que la independencia es conjunta para las hojas. Los intervalos disjuntos con huecos se incluyen en una partición completando los huecos. Este razonamiento no demuestra independencia para cortes aleatorios elegidos a partir del campo.

Para una única lista finita de picos, se aproximan en común tiempos, sitios, alturas y destinos. El máximo de un número fijo de reales es continuo. Pasar a las leyes de los vectores antes de evaluar sus funciones de distribución evita toda condición de ausencia de átomos.

* Un pico de altura cero en $x$ da la ley de la fila entera $A(x,s;\cdot,t)$.
* A destino fijo $y$, los sucesos $\bigcap_i\{A(x_i,s;y,t)\le b_i\}$ equivalen a $\{\max_i[A(x_i,s;y,t)-b_i]\le0\}$. Éste es un solo ensayo permitido. En un origen repetido se conserva el menor umbral. Se recuperan todas las funciones de distribución de la columna y, por continuidad, su ley sobre $C_{\rm loc}(\mathbb R)$.

El reflejo de $R$ lleva $(x,s;y,t)$ a $(-y,-t;-x,-s)$. Tras trasladar ambos tiempos por $t$, resulta la columna en la forma $(R(-y,0;-x,t-s))_x$. La inversión de ambos signos es correcta. De estas afirmaciones todavía no se obtiene la ley conjunta de dos filas completas distintas de $A$.

## 2. Control espacial y colas uniformes a tiempos fijos

Para $d=t-s>0$ determinista, escribo

$$
Z_{s,t}(x,y)=d^{-1/3}A(d^{2/3}x,s;d^{2/3}y,t)+(x-y)^2 .
$$

Las leyes de las secciones unidimensionales coinciden con las de la hoja corregida de $R$ entre 0 y 1. La corrección es esencial. A duración uno, las traslaciones espaciales comunes y la simetría de cizalla de $R$ trasladan separadamente los dos argumentos de la hoja corregida. Aplicando la Proposición 10.6 de DOV en la caja de radio 2 para un punto a duración uno, se obtiene $\mathbb P(|Z_{s,t}(x,y)|>u)\le C e^{-cu^{3/2}}$. Para una arista horizontal o vertical de longitud $h>0$, la ecuación (104) de DOV da

$$
\mathbb P(|\Delta Z_{s,t}|>u\sqrt h)\le C e^{-cu^2}.
$$

Esta cita directa simplifica el uso del Lema 10.4. Sus tiempos 0 y 1 son diádicos, $\tau=0$ y $\chi=h$. Sólo se aplica a una sección del campo de referencia. La desigualdad triangular en $L^p$ al recorrer dos aristas da la cota entre dos puntos generales.

En un cuadrado unitario cualquiera, el máximo $D_j$ de los incrementos absolutos sobre las aristas de malla $2^{-j}$ satisface $\|D_j\|_p\le C_p2^{2j/p-j/2}$ por suma de momentos. Cada vértice llega al nivel anterior en hasta dos aristas. El supremo es a lo sumo el valor absoluto en una esquina más $2\sum_{j\ge0}D_j$, por continuidad. La serie converge en $L^p$ para $p>4$ y se deducen los órdenes menores por monotonía. No hace falta independencia espacial.

También se obtiene una versión cuantitativa útil para el control simultáneo del apartado 5. Al imponer $D_j\le u\sqrt{j+1}\,2^{-j/2}$, el costo total para $u$ grande es a lo sumo $C\sum_{j\ge0}4^j e^{-cu^2(j+1)}\le C'e^{-c'u^2}$. Sumando el costo de la esquina se obtiene, para todo cuadrado unitario $Q$,

$$
\mathbb P\left(\sup_Q|Z_{s,t}|>u\right)\le C e^{-cu^{3/2}}\qquad (u\ge1).
\tag{A.1}
$$

Las constantes son uniformes en la posición de $Q$, el tiempo inicial y la duración determinista. El mismo argumento sobre las aristas finas da un módulo espacial de orden $\sqrt{\rho\log(e/\rho)}$ para $0<\rho\le1$ con coeficiente de cola gaussiana en cada cuadrado. Para dos puntos a distancia $\rho$, se proyectan a la malla $2^{-j}\in[\rho,2\rho)$, se unen las proyecciones por un número acotado de aristas y se suman las colas de los dos refinamientos.

Para un ancla determinista $(a,b)$, cubro el plano por cuadrados unitarios con vértices en $(a,b)+\mathbb Z^2$. El supremo de los máximos divididos por $(1+|i|+|j|)^{1/4}$ tiene momento de orden $p>8$ uniformemente acotado, pues $\sum_{i,j}(1+|i|+|j|)^{-p/4}<\infty$. Esto da todos los momentos finitos de un mismo control $V$ y la cota de §41 en el plano entero. En unidades originales con ancla cero,

$$
\left|A(x,s;y,t)+\frac{(x-y)^2}{d}\right|
\le Vd^{1/6}(d^{2/3}+|x|+|y|)^{1/4}.
\tag{A.2}
$$

En particular las normas de $V$ son uniformes para cada elección determinista de los tiempos. No se intercambia aquí un supremo sobre tiempos con la esperanza. El apartado 5 prueba por separado una versión simultánea.

## 3. Perfiles, condicionamiento y último intervalo

El conjunto de perfiles continuos de crecimiento a lo sumo lineal es boreliano, por la descripción $\bigcup_{m\ge1}\bigcap_{q\in\mathbb Q}\{|f(q)|\le m(1+|q|)\}$. La cota (A.2) hace que la oferta tienda a $-\infty$ cuando $|x|\to\infty$, uniformemente para destinos en un compacto. El máximo se alcanza y la salida es continua. También crece a lo sumo linealmente, usando $x=y$ para la cota inferior y $|x|\le |y|+|x-y|$ para absorber el exceso en la parábola para la superior.

Para una enumeración de $\mathbb Q$, los máximos sobre sus primeros $n$ puntos y alturas $f(q)$ suben a la salida. Las leyes de todos los vectores de destinos coinciden a cada $n$ y en el límite. El mapa conjunto de perfil y hoja a cada evaluación es un supremo numerable de funciones borelianas. Para salidas continuas basta tomar destinos racionales. Se puede asignar la salida cero fuera del conjunto boreliano de hojas que satisfacen (A.2) con alguna constante entera, condición comprobable en los pares racionales. Si el exterior es independiente de la hoja y $H$ es un perfil medible respecto de él, se integra la identidad para cada perfil fijo contra la ley del exterior. Esto justifica tanto el condicionamiento de §48, líneas 40–51, como aplicar una función dependiente del exterior a **una** salida entera. No aporta la ley conjunta de las salidas de $H_1,\ldots,H_k$.

En §48, líneas 88–99, la cantidad de cuadrados para la hoja es $O((1+L/\lambda)^2)=O(\lambda^{-2.02})$. Como $d^{1/3}=\sqrt\lambda$, (A.1) con umbral $u=\lambda^{-1/1000}$ absorbe toda potencia. También basta el argumento de momentos del texto, eligiendo $p>1000(j+2.02)$ para costo $O(\lambda^j)$.

En el último intervalo de duración $\gamma$, suponiendo la ley de incrementos invocada en §48, se ancla la hoja en $(y_i/\gamma^{2/3},y_i/\gamma^{2/3})$. El perfil centrado en $y_i$ y reescalado tiene varianza dos por unidad y deriva $a_i\gamma^{1/3}$. Para su parte browniana $\beta$ el supremo de $|\beta(z)|/(1+|z|)^{3/4}$ tiene todos los momentos por la cota maximal en anillos diádicos. La oferta centrada y reescalada está acotada superiormente por $-z^2+|z|+V'(1+|z|)^{3/4}$ e inferiormente en $z=0$ por $-V'$. El máximo tiene primera norma acotada uniformemente, dando $O(\gamma^{1/3})$ en unidades originales. Esta aplicación no presupone estacionariedad espacial conjunta de $A$.

## 4. Composición y reducción

Con $s<r<t$ y $x,y$ fijos, el supremo sobre $z$ es una función medible de una fila y una columna en intervalos independientes. Por continuidad se puede tomar sobre $\mathbb Q$. Su ley es la de la misma función de las dos secciones de $R$, por independencia en ambos casos. La composición de $R$ identifica esta ley con la de $R(x,s;y,t)$ y un pico la identifica con la de $A(x,s;y,t)$. La desigualdad inicial ordena las dos variables en la misma realización de $A$. Si la desigualdad fuera estricta con probabilidad positiva, algún umbral racional separaría ambas con probabilidad positiva, contradiciendo la igualdad de las distribuciones.

A tiempos fijos, (A.2) en los dos intervalos confina los maximizadores a un compacto común cuando $(x,y)$ varía en un compacto, por comparación con $z=0$. El máximo depende continuamente de los extremos. Intersectar sobre extremos racionales da igualdad simultánea en los extremos para esa terna. Es suficiente para §48, donde todos los cortes son deterministas. Sólo se necesitan finitas ternas para cada partición.

Una vez identificada la ley completa de cada hoja determinista, las hojas de intervalos consecutivos de una partición tienen la misma ley producto en ambos campos. Para reconstruir una evaluación entre dos tiempos de la partición se toma el supremo de la suma de los valores consecutivos sobre tuplas racionales de posiciones intermedias. La operación es medible y sirve simultáneamente a una familia finita de evaluaciones. Las evaluaciones en un denso numerable determinan la ley del campo continuo entero.

El cambio de intervalo de longitud $T$ lleva un pico $(x,b)$ a $(T^{2/3}x,T^{1/3}b)$ en las coordenadas originales y multiplica toda salida por $T^{-1/3}$. La extensión previa a datos reales resuelve la posible irracionalidad. Sólo $R$ necesita la simetría de escala. Una vez demostrada la identificación en $[0,1]$ para todo candidato se aplica al candidato transformado.

## 5. Refuerzo opcional para todos los tiempos en un mismo evento

Este argumento adicional permite obtener una envolvente global en espacio y tiempo y composición simultánea **antes** de identificar la ley de la hoja. La formulación de §47, líneas 107–131, sólo usa tiempos deterministas.

Pongo $d=t-s$ y

$$
\ell=\log\left(e+|\log d|+\frac{|s|+|t|}{d}
                       +\frac{|x|+|y|}{d^{2/3}}\right).
$$

Existe una variable $W$ con $\mathbb P(W>u)\le C e^{-cu^{3/2}}$ para $u\ge1$ tal que, simultáneamente para todo $s<t$ y $x,y\in\mathbb R$,

$$
\left|A(x,s;y,t)+\frac{(x-y)^2}{d}\right|
\le W d^{1/3}\ell^{2/3}.
\tag{A.3}
$$

**Malla temporal y espacial.** Tomo $h=2^n$, $n,m\in\mathbb Z$, e intervalos $I=[mh,(m+b)h]$ con $b=1,2$. En las coordenadas unitarias de cada intervalo tomo los cuadrados $Q_{ij}=[i,i+1]\times[j,j+1]$, $i,j\in\mathbb Z$. Por (A.1), el supremo sobre todos estos índices de

$$
\frac{\sup_{Q_{ij}}|Z_I|}{\log^{2/3}(e+|n|+|m|+|i|+|j|)}
$$

tiene cola $C e^{-cu^{3/2}}$. En efecto, para $u$ grande la suma de las probabilidades queda acotada por una constante por $e^{-cu^{3/2}/2}$ multiplicada por la suma de potencias de exponente menor que $-4$ en $\mathbb Z^4$. Llamo $W_0$ a ese supremo. El argumento no usa independencia.

**Extensión por rectas.** Para los extremos reales elegidos, defino $\xi(v)=x+(v-s)(y-x)/d$. Elijo $h$ diádico con $d\le h<2d$, $S=h\lfloor s/h\rfloor$ y $T=S+2h$. Entonces $[s,t]\subset[S,T]$, $T-S<4d$ y $|\xi(v)|\le C(|x|+|y|)$ en $[S,T]$. Para $S\le a<b\le T$ defino

$$
F(a,b)=A(\xi(a),a;\xi(b),b)+(b-a)(y-x)^2/d^2 .
$$

La corrección es aditiva en la recta, luego $F$ es superaditiva. Para cada intervalo de la malla incluido en $[S,T]$ de longitud $\delta$, el control previo implica

$$
|F(a,b)|\le C W_0\,\delta^{1/3}
           \big(\ell+\log_+(d/\delta)\big)^{2/3}.
$$

En efecto $|n|\le C(1+|\log d|+|\log(\delta/d)|)$, $|m|\le C(|s|+4d)/\delta$ y $|i|+|j|\le C(1+(|x|+|y|)/\delta^{2/3})$. Como $\delta\le4d$, el argumento del logaritmo de la malla es a lo sumo $Ce^\ell\max(1,d/\delta)$. Aquí $\log_+ z=\max(0,\log z)$.

Para un subintervalo de $[S,T]$ con extremos diádicos se usan sus subintervalos diádicos maximales. Hay a lo sumo dos de cada longitud, pues el padre de uno maximal cruza uno de los dos bordes. Por superaditividad y la convergencia de $\sum_{k\ge0}2^{-k/3}(1+k)^{2/3}$ se obtiene en él la cota inferior $F(a,b)\ge-CW_0d^{1/3}\ell^{2/3}$. Aproximar por extremos diádicos interiores extiende esta cota a todo subintervalo no degenerado por continuidad. Por último,

$$
F(s,t)\le F(S,T)-F(S,s)-F(t,T)
$$

omitiendo términos de longitud cero. El intervalo exterior pertenece a la malla con $b=2$. Su cota superior y las dos inferiores recién probadas dan (A.3) con $W=CW_0$. El evento utilizado sólo exige continuidad, la desigualdad simultánea y el control de una familia numerable.

Ahora, sobre cada compacto de parámetros $(x,s,r,y,t)$ con $s<r<t$, la oferta de la composición tiende a $-\infty$ cuando $|z|\to\infty$ uniformemente por (A.3). El máximo es continuo conjuntamente en los cinco parámetros. La igualdad sobre las tuplas racionales del apartado 4 se extiende a todas las reales en el mismo evento. Esto tampoco convierte en independientes los incrementos a tiempos aleatorios.

## 6. Prueba adversarial contra una reducción más fuerte

Las salidas de una sola entrada a la vez pueden ocultar información conjunta incluso entre núcleos continuos estrictamente Monge con perturbación parabólica acotada. Sean $J_i=[i-1/10,i+1/10]$, $i=0,1$, y $b_i$ funciones suaves de soporte en $J_i$, con $0\le b_i\le1$ y $b_i(i)=1$. Considérese

$$
K(x,y)=-(x-y)^2+\varepsilon U b_0(x)b_1(y)
                    +\varepsilon V b_1(x)b_0(y).
$$

Se comparan $V=U$ y $V=-U$ para $U$ uniforme en $\{-1,1\}$. Tomo $0<\varepsilon<1/2$ suficientemente pequeño para que $\partial_x\partial_y K>0$. Cada fila y cada columna dependen de a lo sumo un signo, y conservan su ley. Si $f$ es una lista de picos o un perfil de crecimiento lineal, sean $F_i=\sup_{J_i}f$. Si ambos son $-\infty$, las perturbaciones no intervienen. Si $F_0\ge F_1$ y $F_0$ es finito, para $y\in J_0$ las ofertas desde $J_1$ tienen supremo a lo sumo $F_1-0.64+\varepsilon<F_0-0.04$, mientras que las provenientes de $J_0$ alcanzan al menos ese último valor en supremo. Por lo tanto la salida entera ignora $V$. Si $F_1\ge F_0$ se intercambian los papeles. Para cada entrada determinista la salida entera tiene la misma ley en ambos modelos. Sin embargo $(K(0,1),K(1,0))$ distingue las leyes.

El ejemplo descarta deducir la ley conjunta directamente del argumento de funciones de distribución del apartado 1. Carece de la estructura temporal y de las marginales de referencia requeridas por el Teorema 47.1. Por eso no contradice el tramo revisado.

## Fuentes primarias comprobadas

Usé Dauvergne, Ortmann y Virág, *The directed landscape*, [arXiv:1812.00309v7](https://arxiv.org/abs/1812.00309v7), la versión indicada en la bibliografía del manuscrito.

* [Definición 10.1, pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=53) y [Lema 10.8 y Teorema 10.9, p. 60](https://arxiv.org/pdf/1812.00309v7#page=60) dan para $R$ continuidad, incrementos independientes, composición simultánea y existencia y unicidad en ley. No se invoca unicidad sobre $A$ antes de conocer sus hojas completas.
* [Lema 10.2 y (101), pp. 54–55](https://arxiv.org/pdf/1812.00309v7#page=54) fijan traslaciones, reflejo, cizalla y escala. La corrección tiene signo positivo.
* [Lema 10.4, p. 56](https://arxiv.org/pdf/1812.00309v7#page=56) y [ecuación (104), p. 57](https://arxiv.org/pdf/1812.00309v7#page=57) justifican la cola gaussiana de los incrementos puramente espaciales.
* [Proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) se aplica aquí sólo a la referencia en una caja fija y a duración uno. La estimación para $A$ se reconstruye a partir de secciones y encadenamiento.

La mejora (A.3) y el ejemplo del apartado 6 son desarrollos de esta revisión. El juicio favorable se limita a los apartados 1–4 del presente informe.
