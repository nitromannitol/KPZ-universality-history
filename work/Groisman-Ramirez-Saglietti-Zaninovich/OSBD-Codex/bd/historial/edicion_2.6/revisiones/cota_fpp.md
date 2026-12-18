# Cota de la semilla por segundas diferencias locales

15 de diciembre de 2026, Santiago. Investigación para la prioridad 2. Propuesta condicionada a (168) en compactos interiores de precios con margen y sus reflejados. En particular, la hipótesis incluye las cercanías del precio cero. No uso como teorema la demostración candidata de esa hipótesis. Los puntos de partida de BD son 001, 002, 003b, 007, 010, 013, 015, 030–032, 038 §1 y 072. Los usos de 079 se distinguen al final.

La escala del argumento, la elección de máximos del cociente, los dos extremos penalizados y el paso por una función límite determinista se inspiran en [el manuscrito de FPP del archivo de 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 715–1176. El paso delicado en BD es la identidad de derivadas. La propongo por un cruce de dos perfiles estacionarios en sentidos opuestos, aun cuando uno de los precios de prueba quede a distancia mucho mayor que el ancho natural de los precios de curvatura controlada. En las líneas 1483–1757 del mismo manuscrito se encuentra la segunda etapa de contracción de intervalos que discuto por separado. No se invocan resultados de FPP como hipótesis sobre los relojes de BD.

## Enunciado propuesto

Sea $K$ un intervalo compacto interior de direcciones en $\mathcal I$ con margen. Para simplificar se puede trabajar con compactos simétricos que incluyan cero cuando (168) se admita allí. Ampliamos $K$ a dos intervalos cerrados encajados estrictamente $K_0,K_1$ aún interiores, con todos los precios de apoyo y un margen en el dominio de (168). Sean
$$
   G(c)=-g(c),\qquad
   d_c(u)=\frac{G(c+u)+G(c-u)}{2}-G(c).
$$
Para usar radios arbitrarios prolongamos $G$ desde $K_1$ a los dos lados por semirrectas con pendientes respectivas $-C_0,C_0$, en módulo estrictamente mayores que las de $G$ en $K_1$. Es una extensión convexa Lipschitz y se emplea sólo para las escalas. En todas las aplicaciones locales se usa $G=-g$ sin cambios. Para $a\ge1,\ t\ge1,\ 0<\rho<1/2$ fijo definimos
$$
   t d_c\left(\frac{R_a(t,c)^2}{a^2 t}\right)=R_a(t,c)>0,\qquad
   \bar R_a(t,c)=\sup_{1\le s\le t}(t/s)^\rho R_a(s,c),\qquad
   L(t)=\log^{3/2}(2+t).
$$
Entonces, bajo (168), para cada $p_1<\infty$, $p_1\ge1$, se propone la cota
$$
  \sup_{m\in\mathbb Z,\ |m-tc|\le1}
  \|H^+_{0,t}(0,m)-tg(c)\|_{p_1}
       \le C_{p_1}\bar R_{L(t)}(t,c),\qquad c\in K,\ t\ge1 .
 \tag{S}
$$
El dato es la semilla de precio cero en un único origen, $-\infty$ en el resto. El piso se aplica al leer. Las comparaciones de caminos y máximos penalizados usan siempre $H$ sin piso. La ley de las losas es la ordinaria de tasa uno. Por traslación se puede cambiar el origen. El supremo es sobre normas para extremos fijos. No se pide una cota de masa superior de $v''$ ni de curvatura inferior de $G$.

### Cálculo de las escalas

Para $c\in K_0$ la función $d_c$ es convexa, par, nula en cero, $\le C u$ para $u>0$ y $\ge c_0 u$ para $u\ge C$ con $c_0>0$. El cociente entre la izquierda de la definición de $R_a$ y el candidato positivo crece al menos en el factor de dilatación una vez que es positivo. Se obtiene existencia, unicidad y
$$
 c_1 a^2\le R_a(t,c)\le C(a^2+a\sqrt t).
$$
Para $b,k\ge1$ se tiene
$$
 \begin{aligned}
  R_a(t,c)&\le R_a(kt,c)\le\sqrt k R_a(t,c),\\
  k^\rho\bar R_a(t,c)&\le\bar R_a(kt,c)\le\sqrt k\bar R_a(t,c),\\
  b\bar R_a(t,c)&\le\bar R_{ba}(t,c)\le b^2\bar R_a(t,c).
 \end{aligned}
$$
Para la primera se prueba el valor anterior y el anterior por $\sqrt k$ en la ecuación. Para la segunda se separan $s\le t$ y $t<s\le kt$. La tercera vale ya para $R$ probando los múltiplos $b,b^2$ del anterior. Se sigue $\bar R_a(t,c)\ge c_1a^2 t^\rho$.

Si $z=|c-c'|$, para $u\ge5z$ vale $d_{c'}(u)\ge(2/3)d_c(u-z)$. Se resta a $G$ un soporte en $c$. La función restante es no negativa y la suma en $c'\pm u$ es al menos $2 d_c(u-z)$. Uno de los dos términos es al menos seis veces el valor en $c'$ por convexidad sobre el rayo desde $c$ que contiene $c'$. Esto da la afirmación, incluyendo $z=0$ de manera directa. Probando un múltiplo suficientemente grande de $R_a(t,c)+a\sqrt{tz}$ en la ecuación de $c'$ y pasando a la mayorante,
$$
              \bar R_a(t,c')\le C(\bar R_a(t,c)+a\sqrt{tz}).
 \tag{A}
$$

## Elección de una escala en la que fallaría la primera media

Para $c$ en el interior de $K_0$ usemos $b(c)=\min(1,\operatorname{dist}(c,\partial K_0))$. Sea $A(t)$ el ínfimo de los $A\ge1$ tales que el lado izquierdo de (S) en primera media es $\le\bar R_{A L(t)/\sqrt{b(c)}}(t,c)$ para todos estos $c$. La continuidad en el prefactor asegura que el ínfimo es admisible. Por (441), (74) y redondeo la primera media es $\le C\sqrt t$ uniformemente en el intervalo, ajustando tiempos acotados por los conos. Así $A(t)\le C t^{1/4-\rho/2}$.

Si $A$ fuera no acotada, tomamos
$$
   1/4-\rho/2<\alpha<1/4,\qquad \gamma_0=1/2+2\alpha<1 .
$$
Existen $n\to\infty$ reales con $A(n)\to\infty$ y
$$
          A(s)\le 4 A(n)\max(1,(s/n)^\alpha)\qquad(s\ge1).
$$
En efecto se toma un punto donde $A$ es al menos la mitad de un máximo acumulado creciente y luego, en la semirrecta a su derecha, otro donde $A(s)/s^\alpha$ es al menos la mitad de su supremo. Éste es finito y tiende a cero al desplazar la semirrecta al infinito. El segundo punto sirve como $n$. Se elige $c=c_n$ y un entero $m$ con $|m-nc|\le1$ que atestigüen el fallo con $A(n)/2$. Con
$$
   Z=A(n)L(n)/\sqrt{b(c)},\qquad Q=\bar R_Z(n,c),
$$
obtenemos
$$
   \mathbb E|H^+_{0,n}(0,m)-ng(c)|>Q/4,\qquad
                c_1 Z^2 n^\rho\le Q\le C\sqrt n.
 \tag{B}
$$
Definimos $u,w,p,h$ por
$$
  nd_c(u)=Q,\qquad w=nu,\qquad p=\frac{G(c+u)-G(c-u)}{2u},
          \qquad h=Q/w .
$$
El radio positivo es único. Como $Q\ge R_Z(n,c)$ se obtiene
$$
 c_2 Q\le w\le Q^2/Z^2,\qquad
 u\le C b(c)/(A(n)^2 L(n)^2)=o(b(c)),\qquad
                  \sqrt w\,L(n)=o(Q).
 \tag{C}
$$
En particular $n b(c)\to\infty$. Ésta es la razón del peso de borde en $A(t)$. Todas las desviaciones de velocidad acotadas en unidades de $u$ se mantienen interiores a $K_0$ con $b(c')\ge b(c)/2$ eventualmente, sin recurrir a una simetría que intercambie tiempo y espacio. Por continuidad uniforme de $G'$ en un compacto interior, $h=d_c(u)/u\to0$ y $p-R(c)\to0$, donde ahora $R(c)=-g'(c)$ es el precio de apoyo. También $nh=Q/u\to\infty$.

Para $r>0$ fijo y $v_0$ en un conjunto acotado, en duración $s=rn$ y desplazamiento entero $k$ a distancia acotada de $cs+v_0 w$, vale
$$
 \limsup_{n\to\infty}\frac{\mathbb E|H^+_{0,s}(0,k)-s g(k/s)|}{Q}
 \le C\big(P(r)+\max(1,r^\alpha)\sqrt{|v_0|}\big),\qquad
 P(r)=\begin{cases}r^\rho&r\le1,\\r^{\gamma_0}&r\ge1.\end{cases}
 \tag{D}
$$
Para $v_0$ variable se entiende el límite superior del segundo miembro o la cota con su supremo. En efecto $L(rn)/L(n)\to1$ a $r$ fijo, y en (A) se usa el prefactor $C Z\max(1,r^\alpha)$. Para el término que no cambia de dirección se usan las reglas de dilatación y de tiempo. Para el otro basta $Z\sqrt{w|v_0|}/Q\le\sqrt{|v_0|}$, mientras $Z/Q=o(1)$ absorbe el redondeo. La constante final es independiente del $r$ y $v_0$ fijos, aunque el umbral de $n$ sí puede depender de ellos. El fallo de acceso tiene probabilidad exponencialmente pequeña para cada una de estas duraciones por (10) de 002.


## Perfiles estacionarios de comparación

Trabajamos a lo largo de (B), en una losa de duración $s=rn$, $r>0$ fijo. Escribimos $X=x/w$, $Y=(y-cs)/w$ para los sitios enteros de sus extremos y
$$
 L_0(X,Y)=\frac{H_{0,s}(x,y)+p(y-x-cs)-s g(c)}{Q},\qquad
 L_\lambda(X,Y)=L_0(X,Y)+\lambda(Y-X).
$$
La letra $L_0$ designa aquí el premio y $L(t)$ el factor logarítmico. Cada $L_\lambda$ es supermodular por cruce. Dos pares con extremos en orden invertido y premio finito dan acceso en los pares ordenados y su suma no disminuye al permutar extremos.

Definamos sobre las direcciones físicas $c+u z\in[-1,1]$
$$
 f_n(z)=\frac{-g(c+uz)+g(c)-puz}{Q/n},\qquad
 e_n(\lambda)=\frac{v(p+\lambda h)-g(c)-c(p+\lambda h)}{Q/n}
                    =\sup_z(\lambda z-f_n(z)).
$$
Aquí se usa la forma verdadera incluso lejos del compacto inicial. $f_n(0)=0$, $f_n(\pm1)=1$, $|f_n(z)|\le |z|$ en $[-1,1]$, $f_n(z)\ge|z|$ fuera. Por tanto $0\le e_n(\lambda)\le2$ si $|\lambda|\le1$. Pasando a una subsucesión, para todo racional $\lambda$ los valores $e_n(\lambda)$ convergen en $[0,\infty]$. Sea $J$ el interior de la envolvente convexa de los racionales de límite finito. Contiene $(-1,1)$. Por convexidad, en compactos de $J$ hay cota uniforme y convergencia local uniforme a una función convexa $e$. Para todo racional fuera de $\bar J$ la sucesión diverge a $+\infty$.

### Precios interiores a $J$

Fijemos $\lambda\in J$, $q=p+\lambda h$. Las secantes de $e_n$ en un entorno fijo de $\lambda$ son acotadas. Así para $0<\epsilon<\epsilon_\lambda$,
$$
   \sup_{|z-q|\le\epsilon h,\ c_z\in\partial v(z)}|c_z-c|\le C_\lambda u,\qquad
               \mu([q-\epsilon h,q+\epsilon h])\le C_\lambda u .
$$
El paso $\epsilon h$ cabe en el dominio de (182) al tomar $T=\max(1,r)n$ y $n$ grande. Si $B'$ es el coste allí, entonces
$$
       B'/Q\le C_r L(n)^2 w/(\epsilon Q^2)+C_{r,\lambda}\epsilon .
$$
Para cada $\epsilon$ fijo el primer término tiende a cero por (C). Las constantes de (182) sólo usan el compacto y (168), de modo que dejando después $\epsilon\downarrow0$ se obtienen tránsitos estacionarios y premios afines con error $o(Q)$ en cualquier norma fija respecto de sus centros propios. Al fijar un $\epsilon$ positivo se obtienen también radios de localización $O_{r,\lambda}(w)$ en probabilidad para todos los óptimos en un destino fijo. El cambio de centro de velocidad de $c_q\in\partial v(q)$ a $c$ cuesta $O_{r,\lambda}(w)$ en distancia.

Precisamos el uso de estos hechos para las dos orientaciones. Sea $h^q$ el equilibrio de gradientes a precio $q$ anclado en cero a tiempo cero e independiente de la losa. Sea $k$ otro equilibrio con precio $-q$ al comienzo de la lectura inversa. En la cara final tomamos su ancla en el entero $y_0$ más próximo a $cs$, fijando $k_{y_0}=q(y_0-cs)$, y usamos $b_y=(\mathcal B k)_y$ con el operador de (219). Se pueden tomar entradas independientes entre sí y de los relojes. Ponemos
$$
 \begin{aligned}
  \varepsilon_1(X)&=(h_x^q(0)+qx)/Q,\qquad
  \varepsilon_2(Y)=(b_y-q(y-cs))/Q,\\
  P_\lambda(Y)&=\max_X(L_\lambda(X,Y)+\varepsilon_1(X)),\\
  P_\lambda^*(X)&=\max_Y(L_\lambda(X,Y)+\varepsilon_2(Y)).
 \end{aligned}
$$
En ventanas acotadas de $X$ e $Y$, uniformemente,
$$
 \varepsilon_1,\varepsilon_2=o_{\mathbb P}(1),\qquad
           P_\lambda,\ P_\lambda^*=r e_n(\lambda)+o_{\mathbb P}(1).
 \tag{E}
$$
Para el primero de los dos máximos el numerador es $h_y^q(s)+q(y-cs)-s g(c)$. En $y_0$ se aplica el tránsito de (182), sumando la oscilación inicial entre el ancla cero y $y_0-\lfloor c_qs\rfloor=O(w)$. Para el segundo se usa (220), de modo que el numerador es $(\mathcal B\widehat k(s))_x-q x-s g(c)$, donde $\widehat k$ evoluciona desde $k$ con las marcas invertidas. En $x=0$ el tránsito usa el apoyo $-c_q$ para $-q$. La referencia inicial está a $O(w)$ del ancla $y_0$. En ambas cuentas las variaciones de las entradas y de las salidas dentro de ventanas $O(w)$ cuestan $o(Q)$ por (168) y (C). La corrección $\mathcal B$ es la actividad, cuyo máximo en esa cantidad de sitios cuesta $O(\log(2+w))$ en toda norma fija por la cola local. No hay que atribuir a $H$ la ley exacta de su traspuesto.

Los óptimos de los dos máximos de (E) tienen sus extremos libres acotados en probabilidad, simultáneamente si el otro extremo recorre una ventana acotada. En efecto basta comprobar los extremos de la ventana por monotonía de los óptimos mínimos y máximos. En sentido directo se aplica (182). En sentido inverso se usa además la última afirmación de 038 §1, pues todo óptimo se halla a distancia a lo sumo uno de un origen óptimo de una de tres lecturas inversas. Esto incluye todos los empates.

### Cualquier precio fijo en las unidades de $h$

Aun para $\lambda$ racional fuera de $\bar J$, $q=p+\lambda h$ queda en el compacto de (168) al crecer $n$. Se mantienen las dos cotas de $\varepsilon_i$ en ventanas acotadas, y
$$
  \operatorname{osc}_{|Y|\le D}P_\lambda(Y)+
  \operatorname{osc}_{|X|\le D}P_\lambda^*(X)=o_{\mathbb P}(1)
 \tag{F}
$$
para $D$ fijo, por las mismas variaciones espaciales finales. No se centra la altura de estos dos máximos mediante (182). Necesitaremos también
$$
 \sup_X\frac{|\varepsilon_1(X)|}{1+|X|}
       +\sup_Y\frac{|\varepsilon_2(Y)|}{1+|Y|}=o_{\mathbb P}(1).
 \tag{G}
$$
Se suman las primeras medias en radios $2^j w$ desde las respectivas anclas. Tras dividir por $2^j Q$, el coste por nivel es $\le C 2^{-j/2}(1+j)^{3/2}\sqrt w\,L(n)/Q$, más el término de las actividades, también sumable con suma $o(1)$. En la misma forma, para $\lambda\in J$,
$$
     P_\lambda(Y)\le r e_n(\lambda)+o_{\mathbb P}(1)(1+|Y|)
$$
simultáneamente en todo $Y$, midiendo ahora las oscilaciones desde $y_0$ a la salida. Por (E), (G) en $\lambda=\pm1/2$ obtenemos una cota global
$$
        L_0(X,Y)\le C_r-\tfrac12|Y-X|
                        +o_{\mathbb P}(1)(1+|X|+|Y|).
 \tag{H}
$$
El símbolo $C_r$ puede tomarse determinista, por ejemplo $2r+1$.

### Precios que escapan

Si $\lambda>\sup J$ es racional, todo óptimo de $P_\lambda^*(X)$ con $X$ en una ventana fija termina a la derecha de cualquier ventana fija con probabilidad tendiente a uno. Para la afirmación simétrica con $\lambda<\inf J$ todo óptimo de $P_\lambda(Y)$ comienza a la derecha de cualquier ventana fija. Las dos afirmaciones se refieren al mismo sentido espacial.

En el primer caso elegimos un racional $\lambda'\in(\sup J,\lambda)$. En $e_n(\lambda')$ el supremo se realiza en $z_n\to+\infty$, pues diverge, $f_n$ es convexa con valores acotados en $[-1,1]$ y $f_n(z)\ge|z|$ fuera. Para cualquier $D>1$ fijo, por convexidad entre cero y $z_n$ se tiene $f_n(D)\le \lambda' D$ eventualmente. Lo mismo vale si $D$ se altera en $O(1/w)$. Al menor $X$ de la ventana, que es determinista, le damos el destino entero con desplazamiento $cs+rDw+O(1)$. El premio $L_\lambda$ de esa cuerda tiene valor de forma al menos $r(\lambda-\lambda')D-o(1)$ y error en primera media, salvo la falta exponencial de acceso, $\le C_r(1+\sqrt D)$ por (D). Para $D$ fijo la corrección $\varepsilon_2$ es $o_{\mathbb P}(1)$. En cambio, sobre todos los $Y$ inferiores a un límite fijo, $L_\lambda(X,Y)+\varepsilon_2(Y)$ está acotado superiormente en probabilidad por (G) y (H), pues $\lambda>1$. Markov y luego $D\to\infty$ excluyen esos $Y$. La monotonía por cruce extiende la conclusión a la ventana completa de $X$. Si $\lambda<\inf J$ se elige $\lambda'\in(\lambda,\inf J)$, se usa $-D$ y se fija el menor $Y$ de la ventana. El desplazamiento $cs-rDw+O(1)$ obliga a un origen a la derecha y se obtiene la segunda afirmación. Reflejando el espacio se obtienen también las dos exclusiones a izquierda, invirtiendo el sentido de las semirrectas de precios.


## Traducción simultánea de dos centros penalizados

Para $M\ge1$, $\zeta>0$ fijos ponemos $\phi(v)=M\sqrt{\zeta^2+v^2}$ y
$$
 U_n(a,b)=\max_{X,Y}\{L_0(X,Y)-\phi(X-a)-\phi(Y-b)\}.
$$
Los máximos existen casi seguramente. A $n$ fijo los conos desde los destinos y los alcances crecen a lo sumo sublinealmente en el módulo del sitio al ir al infinito, por (3) y Borel–Cantelli, mientras la penalización crece linealmente. Hay una opción de precio finito por permanencia. Las funciones son $M$-Lipschitz en cada centro. Por (D) en la cuerda central y (H) son ajustadas para convergencia uniforme local, y todos los pares ganadores permanecen acotados en probabilidad para centros en un compacto. Para centros cero obtenemos de hecho
$$
   (M-1/2)(|X|+|Y|)\le 2M\zeta+M/w+J_n
 \tag{I}
$$
con probabilidad tendiente a uno y $J_n$ acotado en probabilidad independientemente de $M,\zeta$. Basta probar el par $x=0,\ y$ más próximo a $cs$ en acceso y exigir que el factor de error en (H) sea $\le1/2$.

### Localización sin estimar un máximo sobre todos los tiempos

Para cualesquiera extremos en $|X|,|Y|\le D$ con acceso, hay al menos una trayectoria óptima entre ellos confinada a $|i(t)-ct|\le Cw$ con probabilidad tan grande como se quiera al aumentar $C$ después de fijar $D,r$. Esta afirmación es simultánea en los pares y basta para los máximos penalizados. Elegimos dos pares extremos con orígenes enteros a distancia $\le1$ de $\pm(D+2)w$ y desplazamiento entero más cercano a $cs$. Por (D) los dos pares tienen acceso y premios a lo sumo $O_{\mathbb P}(Q)$ por debajo de $sg(c)$. La corrección afín a precio $p$ sólo cuesta $O(1)$ por redondeo y $s(v(p)-g(c)-pc)=O_r(Q)$.

Aplicamos (171) de 030 para la recta a precio $p$ en un apoyo $c_p$ de $p$. Para precisar sus parámetros se usa (182) en $p$ con radio $h/2$, $T=\max(1,r)n$ y $\omega\le C u$. Para el paso de (171) se toma $h/8$. Los tres precios de (169) están cubiertos por (182) con el mismo centro $c_p$. Se obtiene $U_*\le C_r Q$ para la escala provisional de 030 y se toma en (171) el multiplicador $A Q/U_*\ge1$ con $A$ fijo grande. Así el radio efectivo es $O(Aw)$ y el umbral negativo $-A Q$. Como $|c_p-c|s\le C_r w$, las dos rutas extremas pueden elegirse dentro del radio deseado respecto de la línea de velocidad $c$ salvo una probabilidad arbitrariamente pequeña.

Para un par interior y su óptima, se la puede recortar primero por abajo con la ruta del par inferior y luego por arriba con la superior. En cada encuentro se intercambian colas de modo de seguir el máximo o el mínimo espacial de las dos trayectorias según corresponda. Los pares ordenados conservan sus extremos y la suma de premios. Por optimalidad ambas rutas resultantes siguen siendo óptimas. Para verlo incluso con empates, cada intercambio se hace en un estado común, dejando el premio de llegada en su prefijo y respetando todas las decisiones de uso de marcas de las dos listas. La primera transformación asegura la cota inferior de posición, la segunda no la pierde porque la propia trayectoria superior está dentro del radio. Con ello se obtiene una elección interior común de recinto para todos los pares. Esta prueba no afirma que un empate jamás pueda tener otra trayectoria fuera del recinto.

### Argumento de las dos derivadas

A lo largo de una subsucesión con $U_n\Rightarrow U$ localmente uniforme, para casi todo par $a,b$ la función límite es casi seguramente diferenciable allí por Rademacher y Fubini. Fijemos uno de esos pares y un ganador elegido mediblemente $(X,Y)$. Si
$$
   A_n=\phi'(X-a),\qquad B_n=\phi'(Y-b),
$$
entonces $(U_n,A_n,B_n)$ converge en ley a $(U,A,B)$ con $A=-\partial_aU$, $B=-\partial_bU$. Para justificarlo se prueba el mismo ganador en $(a+s,b+t')$ y se obtiene una minorante para el incremento por $-s A_n-t'B_n-C(s^2+(t')^2)$. Se pasa al límite en los desplazamientos racionales e identifica cualquier límite conjunto mediante diferenciabilidad. No se presupone un desempate continuo.

Afirmo $A+B=0$ casi seguramente. De haber masa en $A+B>0$, se podría fijar un racional $\lambda$ que no sea un extremo de $J$, y $\gamma>0$, de manera que
$$
                  A_n-\lambda> 2\gamma,\qquad B_n+\lambda>2\gamma
 \tag{J}
$$
con probabilidad separada de cero en una subsucesión. Restringimos además $|X|,|Y|\le D$ para un $D$ fijo grande. Sea $\delta>0$ suficientemente pequeño según $\gamma$ y la cota de $\phi''$. Tomamos $\delta_n=\lfloor w\delta\rfloor/w>0$, $X'=X-\delta_n$, $Y'=Y-\delta_n$. Los dos nuevos sitios son enteros en las mallas respectivas.

Pongamos $a_1(v)=\phi(v-a)-\lambda v$ y $a_2(v)=\phi(v-b)+\lambda v$. El máximo original es de $L_\lambda-a_1-a_2$. En (J) las derivadas de las dos penalizaciones corregidas son al menos $\gamma$ en los intervalos entre los sitios antiguos y nuevos. Por optimalidad,
$$
 \begin{aligned}
     L_\lambda(i,Y')&\le L_\lambda(X,Y)-\gamma\delta_n
                                      &&(X'\le i\le X),\\
     L_\lambda(X',j)&\le L_\lambda(X,Y)-\gamma\delta_n
                                      &&(Y'\le j\le Y).
 \end{aligned}
 \tag{K}
$$
Las desigualdades permiten falta de acceso.

Sea $I$ un origen de $P_\lambda(Y')$ y $J_1$ un destino de $P_\lambda^*(X')$. En (J), salvo probabilidad que tiende a cero, necesariamente
$$
                            I<X',\qquad J_1<Y'.
 \tag{M}
$$
Para el primer orden, $I\in[X',X]$ queda descartado por (K), comparando $P_\lambda(Y')$ con el candidato $X$ de $P_\lambda(Y)$ por (F) y los errores de entrada en esa ventana. Si $I>X$, por cruce de $(X,Y)$ con $(I,Y')$ se tiene acceso en $(X,Y')$ y
$$
   P_\lambda(Y)-P_\lambda(Y')
       \ \ge\ L_\lambda(I,Y)-L_\lambda(I,Y')
       \ \ge\ L_\lambda(X,Y)-L_\lambda(X,Y')\ \ge\ \gamma\delta_n .
$$
Se cancela el valor de la entrada en $I$ aunque esté muy lejos. Esto contradice nuevamente (F). La demostración del otro orden es idéntica intercambiando la función y su traspuesta, usando el segundo renglón de (K).

Si $\lambda>\sup J$ el segundo orden contradice la exclusión de precios que escapan. Si $\lambda<\inf J$ contradice el primero. Queda $\lambda\in J$. En este caso $I,J_1$ están acotados en probabilidad por (E) y su localización, con lo cual
$$
 L_\lambda(I,Y')=r e_n(\lambda)+o_{\mathbb P}(1),\qquad
 L_\lambda(X',J_1)=r e_n(\lambda)+o_{\mathbb P}(1).
$$
Asimismo $L_\lambda(I,J_1)$ y $L_\lambda(X,Y)$ son a lo sumo $r e_n(\lambda)+o_{\mathbb P}(1)$ por (E) en una ventana suficientemente grande. Las dos rutas de (M) tienen orden invertido y al intercambiar extremos dan
$$
 L_\lambda(X',Y')\ge L_\lambda(I,Y')+L_\lambda(X',J_1)-L_\lambda(I,J_1)
                    \ge L_\lambda(X,Y)-o_{\mathbb P}(1).
$$
Pero al bajar ambos extremos las penalizaciones se reducen en al menos $2\gamma\delta_n$. Esto contradice la elección de $(X,Y)$. Las restricciones a ventanas para $I,J_1$ se hacen con fallo menor que cualquier fracción prefijada de la probabilidad de (J), y se pasa al límite sólo después de fijarlas.

El caso $A+B<0$ sigue reflejando la columna, $c,p,\lambda$ y los centros, o aumentando en vez de disminuir los dos sitios y cambiando los sentidos de las desigualdades. Queda probado $A+B=0$.

### Consecuencias para el límite

En casi toda realización la Lipschitzianidad y Fubini en las rectas paralelas a $(1,1)$ implican $U(a+s,b+s)=U(a,b)$, primero en casi toda recta y luego en todas por continuidad. Para probar determinismo fijemos dos centros y restrinjamos el máximo a trayectorias en radio $D w$ alrededor de la línea de velocidad $c$. Por la localización, el truncamiento da el mismo valor salvo probabilidad que se hace arbitrariamente pequeña al aumentar $D$ después de tomar $n$ grande. En la ventana trasladada por $\lceil4Dw\rceil$ sitios, trasladando ambos centros por la correspondiente cantidad en unidades de $w$, los dos valores restringidos son independientes, por disjunción de los relojes a cada instante. Sus valores no restringidos tienen la misma ley y en el límite coinciden casi seguramente por la invariancia simultánea. Aplicando una transformación acotada estrictamente creciente como arco tangente, cuya extensión en $-\infty$ cubre el truncamiento vacío, la varianza límite es a lo sumo una constante por el fallo del truncamiento. Al enviar $D$ a infinito resulta cero. Se usan centros racionales y continuidad para concluir conjuntamente.

Finalmente la penalización negativa como núcleo de dos variables es supermodular por convexidad de $\phi$. El máximo de sumas al componer dos núcleos supermodulares conserva la supermodularidad. Se comprueba tomando dos pares óptimos en posiciones cruzadas y permutando los dos índices intermedios en el factor que los vea cruzados, o dejándolos iguales si coinciden. Por tanto $U(a,b)=J_0(b-a)$ para una función determinista cóncava. La concavidad resulta de la desigualdad de puntos medios al aplicar supermodularidad con incrementos iguales.


## Cierre de la contradicción

### La media de la cuerda central

Afirmamos $J_0(0)\ge-2M\zeta$. En duración $k r n$ con $k$ entero fijo grande tomemos una trayectoria óptima desde cero al entero más próximo a $ckrn$. En acceso podemos elegirla con todas sus posiciones transversales acotadas en probabilidad en unidades $w$, mediante (171) como antes a horizonte $\max(1,kr)n$ o usando directamente esa prueba para el par de extremos dado. La falta de acceso es exponencialmente pequeña.

Cortamos en $k$ losas de duración $rn$. Para cada pieza se acota su $L_0$ por la función penalizada de la losa en los centros de sus dos extremos más $2M\zeta$. Las funciones de las $k$ losas tienen el mismo límite determinista localmente uniforme. Al trasladar la referencia inicial de la losa al sitio entero más próximo, las dos coordenadas tienen el mismo cambio de fase de módulo $\le1/w$. No se necesita independencia entre los centros elegidos y las funciones. Por concavidad y el desplazamiento transversal total $O(1/w)$, el premio reducido total queda acotado superiormente en probabilidad por
$$
                   k[J_0(0)+2M\zeta]+o_{\mathbb P}(1).
$$
En cambio, (D) a $r'=kr$ muestra que con probabilidad al menos $1/2$ ese premio es $\ge-C(kr)^{\gamma_0}$ a $n$ grande. La constante es uniforme en $k$ al tomar primero el límite en $n$. Por consiguiente $k[J_0(0)+2M\zeta]\ge-C(kr)^{\gamma_0}$. Dejando $k\to\infty$ se obtiene la afirmación.

### De los centros a la semilla

Tomamos $r=1-2\tau$ para $0<\tau<1/4$ fijo y usamos la losa central, dejando dos losas frescas de duración $\tau n$. En el centro se toma la referencia inicial en el entero más próximo a $c\tau n$, lo que sólo introduce errores espaciales $O(1/w)$ en las posiciones de corte. Por ajuste y la afirmación precedente, el premio reducido de la ruta elegida en el máximo penalizado con centros cero es $\ge -2M\zeta-o_{\mathbb P}(1)$, en el sentido de que la probabilidad de quedar más de cualquier cantidad positiva por debajo tiende a cero. Toda subsucesión tiene una ulterior con el mismo control. Por (I), dados $\tau$ y una tolerancia de fallo, podemos pedir $|X|+|Y|\le\tau/4$ eligiendo primero $M$ grande y luego $\zeta$ pequeño. También $M\zeta$ puede ser tan pequeño como se desee.

Se conectan los extremos efectivamente elegidos a cero y al $m$ de (B) en las dos losas exteriores. Éstas son independientes de la selección. El desvío de cada desplazamiento respecto de $c\tau n$ es $\le(\tau/4)w+O(1)$. En las unidades de (D), el error de forma del premio reducido es a lo sumo $\tau$ porque $|f_n(z)|\le|z|$ para $|z|\le1$. El error aleatorio respecto de su propia forma cuesta $C(\tau^\rho+\sqrt\tau)$ en primera media uniformemente, y las faltas de acceso cuestan probabilidad exponencialmente pequeña. Basta Markov condicional en la elección central. No se exige un control de los conectores después de observar sus propios relojes.

Para cada umbral positivo se toma $\tau$ pequeño según el umbral y la tolerancia de fallo, luego $M$ grande, $\zeta$ pequeño y finalmente $n$ grande. La corrección afín del desplazamiento total es $O(1/Q)$. Así
$$
                 (ng(c)-H^+_{0,n}(0,m))^+/Q\to0
                          \qquad\text{en probabilidad}.
 \tag{N}
$$

### Integrabilidad uniforme y órdenes superiores

La parte negativa respecto de la forma tiene todos sus momentos fijos acotados en unidades de $Q$ en (B). En efecto para $1\le s\le n$ la primera media de
$$
   D_s(k)=(sg(c)-H^+_{0,s}(0,k))^+,\qquad |k-cs|\le1
$$
es $\le C Q(s/n)^\rho$ por la elección de $A(n)$ y el crecimiento temporal de la mayorante a precio $Z$. Para $s$ grande dividimos en dos mitades iguales y desplazamientos enteros $k_i$ obtenidos redondeando $k/2$ hacia abajo y arriba. Se conserva $|k_i-cs/2|\le1$. En acceso de ambas mitades, $D_s(k)$ se acota por la suma de dos déficits independientes con esos desplazamientos. En el fallo se usa $js$ con probabilidad $\le C e^{-bs}$ uniforme al estar $K_0$ dentro del intervalo de direcciones. Para $l>\max(2,1/\rho)$ entero,
$$
 (a+b)^l\le(1+\epsilon)(a^l+b^l)+C_{l,\epsilon}(ab)^{l/2}\qquad (a,b\ge0).
$$
Basta comparar en los cocientes extremos y el compacto restante. La independencia e interpolación de las normas $l/2$ entre uno y $l$, seguidas de Young, acotan el momento $l$ por $2+3\epsilon$ veces el mayor momento de las mitades, más $C_{l,\epsilon}[Q(s/n)^\rho]^l$ y el coste del fallo. Este último se absorbe pues $Q\ge c n^\rho$. Se toma $(2+3\epsilon)2^{-\rho l}<1$ y se itera hasta tiempo acotado. Esto establece la integrabilidad uniforme requerida en (N) y también en la prueba posterior de órdenes arbitrarios.

Por (84) de 015, $\mathbb E H^+_{0,n}(0,m)\le ng(c)+O(1)$ al redondear. La primera media del módulo es entonces a lo sumo dos veces la media de la parte de déficit más $O(1)$. Esto contradice (B). Se obtiene la primera media de (S) en el interior de $K_0$ con el peso de borde, que en $K$ es acotado. Las reglas de dilatación permiten retirar toda constante fija del prefactor de $\bar R$. La iteración de mitades aplicada ahora con $Q=\bar R_{L(n)}(n,c)$ da todas las normas del déficit.

Para la parte positiva puede usarse (72) de 013 junto con la concentración de 072 cuando $Q\ge c\sqrt n$, o directamente (441) y (74). En caso contrario se toma $Q=\bar R_{L(n)}(n,c)\le\sqrt n$ y se definen $u,w,p,h$ como antes. Uniformemente en $K$ se tiene $u\le L(n)^{-2}$, $h\to0$, $nh\to\infty$, $L(n)^2 w\le Q^2$ y $\mu([p-h/2,p+h/2])\le C u$ por las dos secantes. Por (182) con paso $h/2$, $W_n(p;y)-n v(p)$ tiene todas las normas fijas $O(Q)$ y $n(v(p)-g(c)-pc)\le2Q$. Acotar la semilla por esa recta en acceso y observar que en fallo la parte positiva es cero concluye (S).

## Consecuencia de potencia y qué falta para la uniformidad

Si en la dirección $c$ se sabe $d_c(v)\ge b v^P$ cerca de cero con $P>1$, eligiendo $\rho\le\theta=(P-1)/(2P-1)$ se obtiene
$$
 \bar R_{L(n)}(n,c)\le C\big(L(n)^2 n^\rho+
              L(n)^{2P/(2P-1)} n^\theta\big).
$$
En efecto para un radio de la definición inferior al umbral fijo se despeja directamente la ecuación, y por encima se usa la cota lineal inferior por convexidad. Para $\rho<\theta$ se absorbe el primer término en el segundo. Por (A), a dirección $c'$ próxima se suma a esa cota $C L(n)\sqrt{n|c'-c|}$. Esto incluye el criterio unilateral de tener suficiente aumento de la derivada en **alguno** de los dos lados a cada radio. No se requiere cota inferior en ambos lados por separado ni la elección del mismo lado en todos los radios.

En la vertical se tiene $d_0(v)=\Delta(v)=j-g(v)$. Si vale ese piso, la conclusión incluye el plano con los mismos órdenes por (182) o por la dominación del déficit plano por el de la semilla y la parte positiva de la recta. En este caso $p=0$ por simetría y las dos secantes son opuestas. Así
$$
   \operatorname{Var} B_n\le
      C n^{\,1-1/(2P-1)} \log^{6P/(2P-1)}(2+n).
$$
Por dualidad en cero el requisito de potencia equivale a $v(h)-v(0)\le C |h|^{1+\alpha}$ con $\alpha=1/(P-1)$, reduciéndola si hace falta, y a la cota local de (282) con constantes ajustadas. Esta aplicación por sí sola no rebasa aquella condición en la vertical. En el caso opuesto de una faceta horizontal auténtica, 079 da ya el control menor que cualquier potencia en el interior. Queda una posible tangencia de orden superior a toda potencia a lo largo de una sucesión, con $c_*=0$.


## Qué oscilación falta en la segunda parte y cómo cerraría

La obstrucción a una zona casi plana se simplifica para BD. Sea $q$ un precio, $0<\beta<1$ un radio de precios, y sean $s_-<s_+$ dos direcciones interiores con $|R(s)-q|\le\beta$ para $s_-\le s\le s_+$. Supongamos que en algún punto intermedio $R$ vale $q$ y escribamos $u=s_+-s_-$. En duración $n$ tomemos $m_\pm$ los enteros más próximos a $ns_\pm$ y $k=m_+-m_-$. Para un equilibrio de precio $q$ anclado en cero ambos
$$
           Z_\pm=h^q_{m_\pm}(n)+q m_\pm-nv(q)
$$
tienen media cero. En acceso cada uno está minorado por $H(0,m_\pm)+q m_\pm-nv(q)$. El coste determinista en esa expresión es $\le n\beta u+O(1)$ integrando la deriva respecto del apoyo $q$. La falta de acceso se trata por el cono, los momentos crudos y Cauchy con el fallo exponencial. La ley de $Z_--Z_+$ es la de $S_k^q$. Por tanto
$$
  \mathbb E|S_k^q|
       \le C\left(1+n\beta u+\bar R_{L(n)}(n,s_-)
                                     +\bar R_{L(n)}(n,s_+)\right).
 \tag{O}
$$
En particular es suficiente una cota inferior espacial de **primera media para un incremento**, sin necesitar imponer por separado una oscilación ni una varianza mínima de todas las semillas. Para la vertical basta $q=0$. En ese caso también podría usarse el máximo espacial $(T)$ de *vertical_centrado.md* con conectores refinados, pero (O) sólo necesita dos destinos fijos.

### Criterio suficiente de potencia uniforme

Si se admiten (i) la versión de (168) sin logaritmos en un compacto con margen y (ii) $\mathbb E|S_k^q|\ge c\sqrt k$ para $k$ grande en el precio estudiado, se sigue un control de potencia tipo (282) en ese precio. Las constantes son uniformes cuando los insumos lo sean. En (i) basta la estimación a todos los órdenes fijos, no una cola exponencial. Se prueba (S) entonces con $L(t)=1$ para todas las escalas. En (170)–(174) de 030 las oscilaciones pasan a $C_p\sqrt{d}$ en radio $d$. El coste $\ell(T)^3/h$ se reemplaza por $1/h$, pues $\sqrt{U/h}\le U$ y en el cierre con dos copias se absorbe $C\sqrt{U/h}$ de la misma manera. Es la modificación de 056 §1, aquí sin restricción de radio. En (182) se suma el coste nuevo y se obtiene $1/h+Th\omega$. Con ello (E) y (171) en la prueba de primera media permanecen válidas, pues en las escalas que fallarían $w/Q^2\le b(c)/A(n)^2=o(1)$. Para los momentos tras el cierre, si $Q\ge\epsilon\sqrt n$ se aplica (441). Si $Q<\epsilon\sqrt n$ cabe $u\le\epsilon^2$ en el compacto y $h$ es suficientemente pequeño, eligiendo $\epsilon$ fijo según los márgenes. Así (O) vale con $\bar R_1$.

Precisamos la contracción de los niveles de precio. Tomemos $\rho=1/10$, $l$ grande y
$$
 \begin{aligned}
 I(l)&=\{s:|R(s)-q|\le e^{-l}\}=[s_-(l),s_+(l)],\\
 U(l)&=|I(l)|,\qquad V(l)=\sup_{l_0\le j\le l}e^{j-l}U(j).
 \end{aligned}
$$
Las direcciones quedan en los compactos requeridos aumentando $l_0$, por el margen interior de los precios y monotonía de $R$. Los extremos tienen precios exactos $q\pm e^{-l}$ por continuidad. Por (184) en un compacto ampliado, $U(l)\ge c e^{-2l}(1+l)^{-6}$, pues contiene toda la variación del subgradiente para precios en $[q-e^{-l}/2,q+e^{-l}/2]$. Esta cota basta también al usar los supuestos más fuertes.

Afirmamos $U(l)\le(1-\epsilon)V(l-D)$ para $D$ fijo grande y $\epsilon>0$ fijo pequeño. Si falla, con $u=U(l)$ y $\eta=2\epsilon$ se tiene
$$
 U(l-D)-u\le\eta u,\qquad
 U(j)\le2 e^{l-D-j}u\quad(l_0\le j\le l-D).
$$
Tomamos $n=e^{2l-D}/u$, $w=nu$, $Q=\sqrt w=e^{l-D/2}$. Se tiene $\log n\asymp l$ y $k=w+O(1)$ en (O). En cualquiera de los dos extremos $s=s_\pm(l)$, para $v_0\ge2\eta u$ se cumple $d_s(v_0)/v_0\ge c e^{D-l}$. La derivada cambia ese orden en el lado exterior antes de recorrer $\eta u$ y se integra sobre el resto con el otro lado no negativo tras restar el soporte. Análogamente, para $l_0\le j\le l-D$ y $v_0\ge2U(j)$ la cota inferior es $c e^{-j}$. La extensión convexa usada para las escalas no altera estas minoraciones.

Para $1\le s'\le n$ ponemos $R=R_1(s',s)$ y $v_0=R^2/s'$. Entonces
$$
          R=v_0/d_s(v_0),\qquad
          (n/s')^\rho R=(n v_0)^\rho R^{1-2\rho}.
$$
Si $v_0\le2\eta u$ basta $\sqrt{2\eta}Q$ por la identidad $R=\sqrt{s'v_0}$. Si $2\eta u<v_0\le4u$ la cota es $C(nu)^\rho e^{(l-D)(1-2\rho)}$. Para $v_0>4u$ tomamos $j=\max(l_0,l-D+\log(4u/v_0))$. Se tiene $2U(j)\le v_0$ y $R\le C e^{l-D}u/v_0$, también cuando $j=l_0$ por $v_0\le C$ y $e^{l-D}u\ge c$ de la cota de $U(l_0)$. El resultado del rango precedente se multiplica por $(u/v_0)^{1-3\rho}\le1$. Al tomar la mayorante, (O) dividido por $Q$ da
$$
              c\le C\big(\sqrt\eta+e^{-(1-2\rho)D/2}\big)+o(1).
$$
Es imposible eligiendo $\epsilon$ pequeño y $D$ grande. Se sigue $V(l+1)\le\max(e^{-1}V(l),U(l))\le(1-\epsilon)V(l-D)$, de donde $U(l)\le C e^{-\alpha l}$ para algún $\alpha>0$. Ésta es la condición de potencia para $\mu([q-h,q+h])$, ya que la variación total de los apoyos a esos precios está acotada por el ancho. Si el insumo inferior sólo es puntual en $q=0$, los otros insumos uniformes siguen permitiendo aplicar el argumento allí. No se usó una condición (282) en los precios vecinos para obtener los controles sin logaritmos. Invocar 055 con esa condición todavía por probar sería circular.

### Pérdida concreta si sólo se tiene (168)

Con el coste de (168) la ecuación de escala lleva $a=L(n)$, y para $v_0=R_a(s',s)^2/(a^2s')$ se tiene $R_a=a^2 v_0/d_s(v_0)$, $(n/s')^\rho R_a=(a^2 n v_0)^\rho R_a^{1-2\rho}$. El régimen $v_0\le2\eta u$ ya cuesta $C L(n)\sqrt\eta Q$. Si el piso disponible fuese sólo $c\sqrt k/\log k$, la comparación forzaría elegir $\eta$ a lo sumo del orden de $(\log n)^{-5}$ para poder contradecirlo en este régimen. Ajustar $D$ no elimina ese término y la suma de contracciones así obtenida en índices $l$ sería finita. Incluso un piso puro no elimina por sí mismo la pérdida de $L(n)$.

Por tanto la cota de la semilla (S) es adaptable sin ninguna oscilación inferior, mientras que para la deducción de la potencia uniformemente en un precio muy irregular se identifica una necesidad adicional en esta prueba. Una vía suficiente sería eliminar el coste logarítmico de las oscilaciones usadas en (E), (G) y (171), y obtener un piso puro de primera media en (O). No afirmo que esos insumos sean necesarios para el teorema de potencia por otros métodos.

