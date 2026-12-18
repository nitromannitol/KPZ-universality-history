## De las transiciones a la ley del campo

Damos una prueba de este paso para los campos de la comparación. Nos basamos en el intercambio de intervalos y la entrada estacionaria de [Dauvergne y Zhang, versión 3, §§2–4](https://arxiv.org/pdf/2412.13032v3#page=15). Usaremos un test con dos derivadas. En un intervalo donde dos datos podrían requerir elecciones incompatibles, sus contribuciones de primer orden se cancelan por la igualdad de transiciones individuales. Bastará estimar la cercanía de **un** máximo al lugar donde se separan dos perfiles estacionarios. Al concentrar simultáneamente las entradas en espigas, compararemos las listas completas de tiempos de paso.

Sea $R$ el paisaje dirigido. Además de las hipótesis geométricas del teorema de comparación en ambos campos, usamos ahora sólo (Transición) para todo tiempo positivo. Probaremos
$$
                                A\ \stackrel{\rm ley}=R .
 \tag{Unicidad-campo}
$$
La referencia se verifica por separado. La prueba de este paso no necesita la caracterización general de los operadores del punto fijo.

Basta identificar la ley de cada hoja $A_{s,t}$, es decir, del núcleo completo a esos tiempos, en la topología uniforme en compactos espaciales. En efecto, en cualquier lista finita de consultas se ordenan los tiempos distintos y se toman las hojas entre tiempos consecutivos. Son conjuntamente independientes y las demás consultas se obtienen por composición. Los supremos en un número finito de posiciones intermedias se pueden tomar sobre racionales por continuidad. Se concluye usando un conjunto numerable denso de consultas y la continuidad de ambos campos. Por traslación y cambio a las unidades de la duración a estudiar, basta considerar la hoja de cero a uno. Ese cambio conserva composición, independencia en intervalos disjuntos, (Par) y la igualdad de las leyes de transición a cada duración, ya que en (Transición) se pueden cambiar simultáneamente las posiciones y alturas de las espigas en ambas leyes. La referencia reescalada tiene la ley del paisaje dirigido.


### Dos consecuencias de las transiciones individuales

Primero, a cada duración positiva la igualdad se extiende a un dato continuo de crecimiento a lo sumo lineal y a un dato continuo en un intervalo compacto, inactivo fuera de él. Basta aproximar el supremo por listas finitas crecientes de abscisas densas en el dominio activo, incluyendo los extremos finitos. Se obtiene igualdad para toda lista de evaluaciones de salida y por continuidad para el perfil completo. En efecto, en el primer caso (Global) restringe la optimización a un compacto común para destinos acotados. La extensión vale a dato fijado y por tanto al condicionar en cualquier dato exterior independiente.

Segundo, para un destino $y$ y $w>0$ el proceso hacia atrás
$$
                  x\longmapsto A(x,1-w;y,1)
$$
tiene la ley del mismo proceso de $R$. Una prueba de que sus valores en $x_j$ son a lo sumo $b_j$ es la prueba de que el valor de salida en $y$ desde espigas de alturas $-b_j$ es a lo sumo cero. Se usa de nuevo la continuidad. Por [DOV, definiciones 8.1, 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54), el proceso de referencia tiene la ley de
$$
              w^{1/3}\mathfrak A((y-x)/w^{2/3}),
$$
con $\mathfrak A$ la curva superior **parabólica** de Airy. Usamos la simetría que cambia los signos espaciales al invertir los tiempos. El proceso $\mathfrak A(u)+u^2$ es estacionario.


Para tratar los contactos con $G(x)=A(x,1-w;y,1)$ basta una comparación para **barreras superiores** de sus incrementos. La misma estimación vale para la columna de $R$. Dado $z$, fijemos $D=w^{2/3}$ y levantemos la ley de $G$ a la del ensamble de líneas parabólicas de Airy por la representación anterior. Sólo se usa la ley de esta columna y se puede hacer la construcción independientemente de todas las variables auxiliares independientes de ella. Sean
$$
     m_\pm=\frac{G(z\pm D)-G(z)}D.
$$
Fijamos el exterior a la primera línea en $(z-D,z+D)$, incluidas las líneas inferiores, y el valor $G(z)$. Si $B_-,B_+$ son dos brownianos independientes anclados en cero de varianza dos por unidad, para cualesquiera barreras continuas $b_\pm$ fijas se cumple
$$
 \begin{aligned}
 &\mathbb P\{G(z\pm t)-G(z)\le b_\pm(t),\quad 0\le t\le D/2
                              \mid \text{datos fijados}\}\\
 &\qquad\le 2\,\mathbb P_B\{B_\pm(t)+m_\pm t\le b_\pm(t),
                                    \quad 0\le t\le D/2\}.
 \end{aligned}
 \tag{Columna}
$$
Se piden ambos signos a la vez. También se admiten intervalos de prueba más cortos.

Por [Corwin y Hammond, versión 2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12), antes de fijar el centro la primera curva en ese intervalo tiene ley de puente browniano entre los dos extremos condicionado a permanecer estrictamente sobre la segunda. En esa referencia se multiplica la curva parabólica por $2^{-1/2}$ para usar varianza uno. En nuestras unidades la varianza es dos y se conserva al cambiar las escalas por $w^{1/3},w^{2/3}$ e invertir el eje. Al fijar el centro quedan dos puentes independientes sometidos cada uno a la correspondiente condición inferior.

Para ver que se puede quitar esa condición en un mayorante, en cada malla finita los valores del puente se generan de izquierda a derecha por interpolación entre el último valor y el extremo final, más normales independientes con coeficientes positivos. Son funciones crecientes de esas normales. Dos pruebas crecientes de variables independientes tienen covarianza no negativa por inducción, empezando con la fórmula de covarianza con dos copias de una variable. Una creciente y otra decreciente tienen covarianza no positiva. Pasando a un conjunto numerable denso y escribiendo la separación estricta de la segunda línea como unión de márgenes uniformes positivos se obtiene la desigualdad también para las pruebas continuas en tiempo. La prueba superior de (Columna) es decreciente y la condición inferior es creciente. Queda por comparar los puentes libres. En su primera mitad leída desde $z$, el puente con deriva de la cuerda tiene densidad a lo sumo $\sqrt 2$ respecto del browniano con esa deriva. Es el cociente de la densidad de alcanzar el extremo en la mitad restante por la inicial en el tiempo total, evaluada esta última en la media. El producto da (Columna).

Separadamente, para $K(x)=G(x)+(x-y)^2/w$,
$$
 \mathbb P\left\{\sup_{|x-z|\le h}|K(x)-K(z)|>b\sqrt h\right\}
       \le C e^{-c b^2},\qquad h>0,\quad b\ge1.
 \tag{Módulo-columna}
$$
En efecto, [DOV v7, (104)](https://arxiv.org/pdf/1812.00309v7#page=57) en la escala de la duración da la misma cota entre dos puntos con $h$ su distancia, con constantes absolutas. El cambio de escala en altura cancela la raíz del espacial. En ambas mitades del intervalo se suman los fallos en las aristas de paso $2^{-n}h$ a tolerancia $C_0(b+\sqrt n)2^{-n/2}\sqrt h$. Hay $O(2^n)$ aristas por nivel. Basta tomar $C_0$ grande y sumar los incrementos a lo largo de las mallas, ajustando después las constantes.


### Datos simultáneos estacionarios

Sean $k\ge1$, $y_1,\ldots,y_k$ deterministas y $0<a_1<\cdots<a_k<1$. Sean $B_i$ brownianos bilaterales independientes de varianza dos, con derivas $a_i$ y anclados en cero. Para una lista de funciones $b$ ponemos
$$
 \begin{aligned}
 |p|_b&=b_i(p_i)+\sum_{j=1}^{i-1}\{b_j(p_j)-b_j(p_{j+1})\},\\
 b[i,x]&=\sup_{p_i\le\cdots\le p_1=x}|p|_b,\qquad
 U_i(x)=B[i,x]-B[i,0].
 \end{aligned}
 \tag{Horizonte}
$$
Los valores antes de restar la constante son finitos. En efecto
$$
 |p|_B=B_1(x)+\sum_{j=2}^i(B_j-B_{j-1})(p_j),
$$
y cada sumando de la suma tiende a menos infinito al ir su argumento a menos infinito. Los supremos son medibles y los perfiles continuos por maximización sucesiva.

Por [Busani, Seppäläinen y Sorensen, versión 8, definición D.1 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=63), $(U_i)$ tiene la ley del horizonte estacionario de parámetros $\xi_i=a_i/2$ y, si se lo toma independiente de $R$,
$$
       (R_{0,s}U_i-(R_{0,s}U_i)(0))_{i\le k}
                       \ \stackrel{\rm ley}=\ (U_i)_{i\le k}.
 \tag{Horizonte-estacionario}
$$

Para comprobar la convención, el mapa $\Phi(f,g)$ de ese trabajo es el anclaje en cero de $f(x)+\sup_{z\le x}(g(z)-f(z))$. Al aplicar la recursión, las constantes restadas antes de la última operación desaparecen al reanclar. Desplegar los supremos da exactamente las listas de (Horizonte). Cada componente tiene la ley de $B_i$. En particular para cada $i<j$ la pareja de perfiles reanclados tiene la ley del anclaje de
$$
                 C_1(x),\qquad C_1(x)+\sup_{z\le x}(C_2-C_1)(z)
 \tag{Pareja}
$$
con $C_1,C_2$ independientes de las leyes de $B_i,B_j$. Aquí se usa la proyección del horizonte a esos dos parámetros. No se pide una representación de todas las parejas mediante las mismas dos curvas.

Probaremos la igualdad en ley
$$
 \left(B,\big((A_{0,1}U_i)(y_i)\big)_{i\le k}\right)
 \ \stackrel{\rm ley}=\ 
 \left(B,\big((R_{0,1}U_i)(y_i)\big)_{i\le k}\right).
 \tag{Acciones}
$$
En ambos miembros $B$ es independiente del campo correspondiente. En la comparación permitimos un factor boreliano de $B$ de módulo a lo sumo uno, además de un test $\varphi$ de las $k$ alturas con valor, derivadas primeras y derivadas segundas continuos y acotados por uno. Estos tests bastan por reescalado, usando por ejemplo las partes reales e imaginarias de las funciones características.


### Un paso y sus máximos relevantes

Tomemos $B,R,A$ independientes. Interpolamos entre las dos leyes de (Acciones) usando $R$ en $[0,s]$ y $A$ en $[s,1]$, por composición, con identidad en duración cero. Para un paso de $s$ a $t=s+d\le1-\gamma$ fijamos primero $0<\gamma<1/2$. Sean
$$
 H_i=R_{0,s}U_i,\qquad G_i(z)=A(z,t;y_i,1),\qquad
 m_i=\max_z\{H_i(z)+G_i(z)\}.
$$
Condicionamos en el exterior formado por $B$, la primera hoja y la última. Los dos vectores que se quieren comparar, manteniendo ese exterior, tienen componentes
$$
          V_i(P)=\max_z\{(P H_i)(z)+G_i(z)\},
              \qquad P=A_{s,t},\ R_{s,t}.
$$
Las dos leyes de la losa son independientes del exterior. Los máximos existen por (Global) y el crecimiento a lo sumo lineal de los $H_i$. Dados los datos exteriores, $V_i(P)$ tiene la misma ley en ambos casos para cada $i$, por la primera consecuencia de (Transición). La igualdad de sus medias es válida por las cotas de momentos que siguen.

Escribamos
$$
 \ell=d^{2/3},\quad u=\ell^{-1/1000},\quad L=u^{10},\quad
        q=\ell u^3,\qquad \alpha=\sqrt\ell\,u^4 .
$$
En este paso una excepción rápida tiene probabilidad a lo sumo $C_{b,\gamma}\ell^b$ para todo $b>0$, con constantes que pueden depender de las listas. Denotemos por $Z$ un control con todos los momentos uniformemente acotados, que puede aumentar a lo largo de las estimaciones.


Por (Horizonte-estacionario), reflexión browniana y (Global), para $w=1-t\in[\gamma,1]$ se tiene
$$
 \begin{aligned}
 |H_i(x)-H_i(0)|&\le |x|+Z(1+|x|)^{3/4},\\
 |G_i(z)+(z-y_i)^2/w|&\le Z(1+|z|)^{1/4},\\
 |P(x;z)+(x-z)^2/d|&\le Z(1+|x|+|z|)^{1/4}.
 \end{aligned}
$$
Así $m_i-H_i(0)$ y $V_i(P)-H_i(0)$ tienen todos los momentos uniformes. Para la cota superior se absorben las potencias subcuadráticas en los descuentos de $|x-z|^2$ y $|z-y_i|^2$. Para la inferior basta $x=z=0$. La misma cuenta muestra que para $Z\le u$ y $u$ grande no intervienen puntos con $|x|>2L$ o $|z|>L$ en dichos máximos ni en el conjunto
$$
          E_i=\{z:H_i(z)+G_i(z)\ge m_i-\alpha\},
$$
donde sólo se usa la restricción en $z$. En efecto, fuera de las cajas $|x-z|^2+|z-y_i|^2$ domina por un factor que crece los costos de orden $C_\gamma(1+|x|+|z|+u(1+|x|+|z|)^{3/4})$. Para $H_i(0)$ se obtienen también momentos uniformes aplicando (Global) y el crecimiento browniano a la primera hoja, o usando $U_i(0)=0$ si $s=0$.


Sobre $[-3L,3L]$ exigimos también
$$
 \begin{aligned}
 |P(x;z)+(x-z)^2/d|&\le\sqrt\ell\,u,\\
 |H_i(x)-H_i(z)|&\le\sqrt\ell\,u\qquad(|x-z|\le\ell).
 \end{aligned}
 \tag{Celda-corta}
$$
La primera cota usa (Par) en las cajas de lado $\ell$. La segunda usa la ley browniana con deriva en los intervalos de longitud $2\ell$ de una red de paso $\ell$. La unión sobre un número polinómico en $\ell^{-1}$ de cajas o intervalos cuesta una excepción rápida, al igual que $Z>u$ por momentos de orden arbitrario.

Para $|z|\le L$ la maximización de $H_i(x)+P(x;z)$ se puede restringir a $|x|\le 2L$ por el mismo argumento de descuento, comparando con $x=z$. Dentro de esta caja, a distancia $b\ell$ de $z$ el incremento de $H_i$ cuesta a lo sumo $(1+b)\sqrt\ell\,u$ por subdivisión y el descuento es $b^2\sqrt\ell$. Como $q/\ell=u^3$, los optimizadores distan menos de $q$ de $z$ y
$$
              |(P H_i)(z)-H_i(z)|\le C\sqrt\ell\,u^2<\alpha/3
$$
para $\ell$ pequeño. Así
$$
 |V_i(P)-m_i|\le\alpha,\qquad
 V_i(P)=\max_{z\in E_i}\{(P H_i)(z)+G_i(z)\}
 \tag{Recorte-paso}
$$
salvo excepción rápida. No se requiere la validez de estas cotas después de condicionar en datos excepcionales.


### Pegado sobre una partición común

Usamos las celdas cerradas de la malla $q\mathbb Z$ que tocan $[-2L,2L]$, incluyendo las completas en los extremos. A cada una se le asignan como índices activos aquellos $i$ con $\operatorname{dist}(E_i,\text{celda})\le q$. Llamamos incompatible al exterior si alguna celda tiene dos índices activos $i<j$ con $H_j-H_i$ no constante allí. Esta definición sólo utiliza el exterior. Se mide por supremos de funciones continuas en compactos, pues la actividad equivale a alcanzar el umbral $m_i-\alpha$ en la celda engrosada.

En cada celda con índices activos copiamos los incrementos de $H_i$ para el menor índice activo. En las demás ponemos incrementos cero. Se obtiene una función $F$ continua en la unión de las celdas fijando el valor en el extremo izquierdo igual a cero y sumando esos incrementos, e inactiva fuera de dicha unión. En un exterior compatible los incrementos de $F$ coinciden con los de $H_i$ en $[z-q,z+q]$ para todo $z\in E_i\cap[-L,L]$. En efecto, todas las celdas tocadas tienen $i$ activo y se conserva la continuidad en los extremos. En cualquier intervalo de longitud $\ell$ se usan a lo sumo dos piezas con interior no vacío. Por (Celda-corta) el módulo a ese paso es a lo sumo $2\sqrt\ell\,u$ en el soporte activo. La cuenta con el descuento $b^2$ se aplica por tanto también a $F$.


En un exterior compatible y con las cotas anteriores tenemos entonces
$$
 V_i(P)=\max_{z\in E_i\cap[-L,L]}
        \{(P F)(z)-F(z)+H_i(z)+G_i(z)\}.
 \tag{Dato-pegado}
$$
Para definir el lado derecho siempre, usamos $m_i$ si el conjunto de maximización es vacío. Su vector tiene exactamente la misma ley para ambas losas a exterior fijo. En efecto, es una función del mismo dato de salida $P F$ y del exterior. Se aplica (Transición) extendida a $F$. Para la medibilidad se puede aproximar la maximización en el compacto por umbrales abiertos $H_i+G_i>m_i-\alpha-1/n$ y usar una lista densa con extremos. En exteriores compatibles, la comparación de los tests acotados a través de (Dato-pegado) cuesta por tanto en la esperanza total sólo las excepciones rápidas.

### Proximidad de una separación a un máximo

Veremos que, para $\ell$ pequeño,
$$
                   \mathbb P\{\text{incompatibilidad}\}
                           \le C_\gamma\ell^{0.9}.
 \tag{Separación}
$$
Fijemos una celda de extremo derecho $z$ y un par $i<j$. Para el mayorante pedimos sólo que $i$ esté activo y $H_j-H_i$ varíe en la celda. Usamos (Pareja) para las diferencias de valores de ambos perfiles. Podemos tomar $C_1,C_2$ independientes de $G_i$, ya que la pareja reanclada lo es. La actividad de $i$ no depende de su constante de anclaje.


En $[z-2q,z+q]$ las oscilaciones de $C_1,C_2,G_i$ son a lo sumo $\alpha$ salvo excepción rápida. Para $C_1,C_2$ basta reflexión. Considérese $D=w^{2/3}$. Para $G_i$ aplicamos (Módulo-columna) con $h=2q$ y $b=u$, usando $w\ge\gamma$. El costo de la parábola es $O_\gamma((1+L)q)=o(\alpha)$ y $\alpha/\sqrt q=u^{5/2}$. En $h=D$ con el mismo $b$ resulta además $|m_\pm|\le C_\gamma(1+L+u)$ salvo excepción rápida.

La actividad da un punto a distancia a lo sumo $2q$ de $z$ en $E_i$. La variación de la diferencia implica un récord de $C_2-C_1$ dentro de la celda, por la fórmula de máximo corrido. Por consiguiente se deben cumplir, con las oscilaciones indicadas,
$$
 \begin{aligned}
 C_1(x)-C_1(z)+G_i(x)-G_i(z)&\le 3\alpha
                                      &&(x\in\mathbb R),\\
 C_2(x)-C_2(z)-C_1(x)+C_1(z)&\le 2\alpha
                                      &&(x\le z).
 \end{aligned}
 \tag{Dos-máximos}
$$
Para la segunda desigualdad, el máximo sobre todo el pasado hasta $z$ se alcanza en la celda porque el máximo corrido ha aumentado.


Restrinjamos estas condiciones a $|x-z|\le u^{-28}<D/2$. Se pagan los fallos del módulo y de las pendientes en la ley original. Para el resto basta la prueba superior de (Dos-máximos), conservando la segunda desigualdad y la cota de las pendientes. A $C_1,C_2$ fijados se puede aplicar (Columna) a la primera desigualdad. En ese mayorante, dados el exterior de la columna y su centro, $C_1,C_2$ siguen siendo los brownianos independientes originales y los incrementos sustitutos de $G_i$ usan dos nuevos brownianos independientes con las derivas $m_\pm$. En cada rama reescalamos el tiempo a duración uno y multiplicamos las alturas por $u^{14}$. Las derivas resultantes son acotadas, ya que $L=u^{10}$. Pongamos $h=4\alpha u^{14}$, que tiende a cero. En la rama derecha basta una prueba de máximo de un browniano con deriva acotada, de varianza cuatro, contra $h$. En la rama izquierda, con las ramas recorridas desde $z$ e incluyendo el reescalado, se requiere
$$
                   C_2^--h<C_1^-<-G_i^-+h
                         \quad\text{durante una unidad de tiempo}.
$$
Denotamos aquí por el superíndice menos los incrementos hacia la izquierda. Hay independencia de las dos ramas en el mayorante browniano a pendientes fijadas. Las cotas siguientes son uniformes sobre los datos permitidos y se promedian después de multiplicarlas. Las probabilidades son a lo sumo $C_\gamma h$ y $C_\gamma h^3$, respectivamente.

Para comprobar las dos cotas basta considerar dos o tres brownianos independientes de varianza dos iniciados a distancias sucesivas $h$ y exigir que mantengan su orden. En el primer caso se toma la diferencia de los dos. Para $n=2,3$ los puntos iniciales se pueden trasladar a $(j-1)h$, $1\le j\le n$. Sin deriva, la densidad de llegada a $b_1<\cdots<b_n$ sin colisión es
$$
             \det\big[p(b_i-(j-1)h)\big]_{i,j\le n},
                  \qquad p(v)=(4\pi)^{-1/2}e^{-v^2/4}.
$$

En la suma alternada de las permutaciones de destinos se cancelan los caminos con colisión intercambiando las continuaciones de dos etiquetas en la primera colisión, por la propiedad fuerte de Markov. Se elige el primer par en un orden fijo en caso de empate. Sólo queda el orden original en ausencia de colisiones. Extrayendo las gaussianas en los extremos queda el determinante de Vandermonde en $e^{h b_i/2}$. Para $h\le1$ cada diferencia cuesta a lo sumo $C h(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$. Las derivas acotadas sólo multiplican la densidad por un factor a lo sumo $C_\gamma e^{C_\gamma\sum_i |b_i|}$, por cociente de densidades y conservación de puentes. Integrando se obtiene $C_\gamma h^{n(n-1)/2}$.

El costo por celda y por par es así $\le C_\gamma\ell^2 u^{72}$ más una excepción rápida. Hay $O(L/q)=O(\ell^{-1}u^7)$ celdas y un número fijo de pares. La suma cuesta $O_\gamma(\ell u^{79})$, que implica (Separación). No se usó una estimación condicional para un segundo destino dado un contacto del primero.


### Cancelación y suma

En los exteriores incompatibles, expandimos $\varphi(V(P))$ en torno al mismo vector $m$. Para los dos términos de orden cero y uno,
$$
             \varphi(m)+\sum_{i\le k}\partial_i\varphi(m)(V_i(P)-m_i),
$$
la esperanza condicional es independiente de la elección de $P$. En particular la diferencia de estos términos desaparece aun multiplicando por el indicador de incompatibilidad y el factor de $B$. El resto tiene módulo a lo sumo $C_k\max_i |V_i(P)-m_i|^2$. En (Recorte-paso) se acota por $C_k\alpha^2$. Fuera de ese evento se aplica Cauchy–Schwarz con los momentos uniformes de orden cuatro. Por (Separación) y la comparación en los exteriores compatibles, el costo en esperanza de todo el paso es a lo sumo
$$
           C_\gamma\{\ell^{0.9}\alpha^2+\ell^2\}
                         \le C'_\gamma\ell^{1.89}.
 \tag{Paso-hoja}
$$
No se multiplica una probabilidad condicional de excepción por el inverso de la masa de los exteriores incompatibles.

Tomamos $d=(1-\gamma)/n$. Al sumar $n$ pasos el costo total es $O_\gamma(\ell^{0.39})\to0$. Para el intervalo final de longitud $\gamma$, comparemos ambas elecciones con el vector $\big(H_i(y_i)\big)_{i\le k}$ en $s=1-\gamma$. Cada diferencia $(P H_i)(y_i)-H_i(y_i)$ tiene norma uno a lo sumo $C\gamma^{1/3}$. En unidades de ese intervalo los incrementos de entrada son brownianos con deriva $a_i\gamma^{1/3}$, independientes de $P$. Basta el control de la corriente tras (Global), trasladando el ancla a $y_i$. El costo para el test tiende a cero con $\gamma$. Esto prueba (Acciones).


### Concentración simultánea en espigas

Fijemos posiciones $x_1\le\cdots\le x_k$, con repeticiones permitidas, aplicando la misma permutación a los $y_i$. Para $W>0$ sea $\phi_j$ la función continua nula a la izquierda de $x_j-1$, de pendiente $jW$ en $[x_j-1,x_j]$, de pendiente $-2W$ en $[x_j,x_k+1]$ y constante después. En la ley de $B$ agregamos la función $\phi-\phi(0)$, componente a componente. Para cada $W$ esta ley es absolutamente continua respecto de la original. Basta cambiar las medias de los finitos incrementos gaussianos entre los puntos de quiebre y el cero, conservando los puentes e incrementos exteriores. Como la igualdad (Acciones) incluye $B$, se mantiene después de ponderar por esa densidad. Por independencia es la igualdad para las entradas transformadas $U_i^W$ calculadas con $B+\phi$. El anclaje de las funciones añadidas no importa en (Horizonte), pues sólo queda la constante de la fila $i$ y se cancela al reanclar.

El punto es que para **toda** lista $p_i\le\cdots\le p_1=x$,
$$
 \begin{aligned}
 r_p&=\max\{(x_i-p_i)_+,(p_1-x_i)_+\},\\
 |p|_\phi&\le iW-W\min\{r_p,1\}.
 \end{aligned}
 \tag{Rampas}
$$
La lista constante en $x_i$ tiene valor $iW$. Para ver la desigualdad, leamos $|p|_\phi$ como la integral de las pendientes, primero en la fila $i$ hasta $p_i$ desde menos infinito y luego en las filas decrecientes hasta llegar a $x$.

Las porciones recorridas con pendiente positiva tienen longitud total a lo sumo uno. En efecto, si la primera de esas porciones pertenece a la fila $j$, todas se encuentran entre $x_j-1$ y $x_j$, ya que las filas posteriores tienen sus picos a la izquierda o en el mismo punto. En la fila $i$ se recorre a pendiente positiva longitud a lo sumo $1-\min\{(x_i-p_i)_+,1\}$. En las demás filas las pendientes positivas son a lo sumo $(i-1)W$. Se pierde por tanto al menos $W\min\{(x_i-p_i)_+,1\}$. Además todo lo recorrido entre $x_i$ y $x_i+1$ tiene pendiente $-2W$ cualquiera que sea la fila. Se obtiene (Rampas). No se exige que las rampas anteriores sean crecientes a la izquierda inmediata de $x_i$.

Sea $P=A_{0,1}$ o $R_{0,1}$. En cada muestra se cumple
$$
 \begin{aligned}
 \sup_{p_i\le\cdots\le p_1}
        \{|p|_B+P(p_1;y_i)\}&<\infty,\\
 \sup_{p_i\le\cdots\le p_1=x_i}|p|_B&<\infty.
 \end{aligned}
$$
En efecto $B[i,x]=U_i(x)+B[i,0]$ tiene crecimiento a lo sumo lineal y rige (Global). Nos restringimos aquí y en lo que sigue al evento de probabilidad uno de estas propiedades y la continuidad.

Al añadir $|p|_\phi-iW$ en ambos supremos, la lista constante conserva las puntuaciones $B_i(x_i)+P(x_i;y_i)$ y $B_i(x_i)$, respectivamente. Por (Rampas), a cada $\epsilon>0$ fijo las listas con $r_p\ge\epsilon$ dejan de contribuir para $W$ grande. En las restantes, todos los tiempos están a menos de $\epsilon$ de $x_i$. La contribución original difiere de la de la lista constante en una cantidad que tiende a cero con $\epsilon$ por continuidad y por ser $k$ fijo. Así los dos supremos modificados convergen a las puntuaciones de aquella lista. Restándolos se tiene simultáneamente
$$
        (P U_i^W)(y_i)-U_i^W(x_i)\ \longrightarrow\ P(x_i;y_i)
                         \qquad(1\le i\le k).
$$
Los términos restados son funciones de los datos iniciales. La igualdad de leyes con esos datos para cada $W$ y el límite dan la igualdad de las distribuciones conjuntas pedidas. Esto prueba (Unicidad-campo).

