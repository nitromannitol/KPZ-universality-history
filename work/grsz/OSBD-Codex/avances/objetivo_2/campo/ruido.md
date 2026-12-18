# El umbral de ruido inicial en la cola izquierda

## 1. Dos regímenes y una ventana intermedia

Con $F_b(s)$ de [colas](colas.md) sea $0\le b=b(s)\le A$ una amplitud determinista que puede tender a cero, y
$$
           \kappa_s=b(s)s^{3/4},\qquad I_s=-s^{-3}\log F_{b(s)}(s).
$$
Entonces
$$
        \kappa_s\to0\ \Longrightarrow\ I_s\to1/6,\qquad
        \kappa_s\to\infty\ \Longrightarrow\ I_s\to1/12.
 \tag{UmbralRuido}
$$
En la ventana $\kappa_s\to\kappa\in(0,\infty)$ se tiene
$$
 \begin{aligned}
     \inf_{0\le z\le z_0}\left[
         \frac{(1-z)^3}{6}+\frac{z^2}{2\kappa^2\sqrt{1-z}}\right]
       &\le\liminf I_s\le\limsup I_s\\
       &\le \inf_{0\le\theta\le1}\left[
           \frac{1-\theta}6+\frac\theta{12}
                                 +\frac{c_*\theta^2}{\kappa^2}\right],
             \qquad c_*=\frac{2\sqrt2}{3}.
 \end{aligned}
 \tag{VentanaRuido}
$$
Aquí $z_0=1-2^{-1/3}$, de modo que $(1-z_0)^3/6=1/12$. El lado izquierdo es estrictamente mayor que $1/12$ y el derecho estrictamente menor que $1/6$. En efecto en el primero el costo cuadrático sólo se anula en $z=0$ y el mínimo se alcanza. En el segundo la derivada en cero es negativa. Así la ventana no puede atribuirse a una de las dos constantes extremas. Estas desigualdades por sí solas no prueban existencia del límite intermedio.

## 2. Dos propiedades de la sección de Airy

Para conjuntos compactos y barreras continuas, los sucesos $U\le g$ sobre cada compacto están positivamente correlacionados entre sí. Además
$$
              g\longmapsto \mathbb P\{U\le g\text{ en }K\}
$$
es logcóncava a compacto $K$ fijo. Verificamos las dos propiedades por la [aproximación de Dauvergne, Ortmann y Virág, teorema 1.5](https://arxiv.org/pdf/1812.00309#page=7). Primero tomamos listas finitas de argumentos. En LPP browniano antes del límite cada premio centrado y escalado es un supremo de formas afines de los incrementos brownianos, con factores de escala positivos. Restringimos las posiciones de salto a un denso finito creciente de una malla que incluye los extremos deterministas de todas las consultas, ajustando los puntos de salto por orden. Por continuidad de las líneas esto aproxima simultáneamente los supremos sin restricción. En esa malla cada forma es no decreciente en los incrementos de cada línea entre puntos consecutivos, que son gaussianos independientes. Entonces la correlación no negativa resulta de la desigualdad de Harris para productos, aplicada a eventos decrecientes. La logconcavidad resulta de la de la densidad gaussiana multiplicada por el indicador del convexo en incrementos y barrera definido por todas las desigualdades afines, e integración por el teorema de Prékopa.

Al liberar la malla los premios suben y los eventos decrecen, con las puntas de la lista incluidas. Al pasar al paisaje basta la convergencia conjunta de los precios, pues las marginales GUE trasladadas carecen de átomos. Para los compactos se agota por densos numerables y continuidad. La desigualdad de correlación se extiende de esta forma también a exigir una barrera continua en un exterior cerrado no acotado.

Para cada $D>1$ fijo, $L=D\sqrt s$, se tiene
$$
     \mathbb P\{U(x)\le-s\text{ para todo } |x|\ge L\}\to1.
$$
En efecto fuera de esa ventana $x^2-s\ge(1-D^{-2})x^2$, y basta sumar las colas por celdas de [colas §3](colas.md). Por correlación, para $0\le a\le1$ se deduce
$$
         \mathbb P\{\sup_{[-L,L]}U\le-a s\}
                                  \le(1+o(1)) F_0(a s).
 \tag{PlanoDentro}
$$
Aquí extendemos la notación de $F_0$ a cero. En efecto intersectar con la condición exterior a nivel $-s$ implica la condición global a nivel $-as$.

## 3. El costo necesario

Siempre tenemos $F_b(s)\le G(s)$. Si $\kappa_s\to\infty$, usamos (BarreraGaussiana) con amplitud inicial uno y final $b(s)$, con $\epsilon$ fijo. La penalización adicional en el logaritmo es $O((1+b^{-2})s^{3/2})=o(s^3)$ por (ColaReferencia), además del logaritmo de un polinomio. Se elige $K$ grande fijo para absorber la excepción. Así $I_s\to1/12$.

Para el otro extremo y la ventana, fijemos $D>1$. Para $0\le z\le z_0$ pongamos
$$
     L_z=D\sqrt{(1-z)s},\qquad
     Q_z=\frac1s\sup_{0\le x\le L_z}
                \left(-\frac{\sqrt2 b}2 [B(x)+B(-x)]\right).
$$
Como $Q_z$ es no creciente y el valor interior es un browniano de varianza por unidad $b^2$, para $u>0$ tenemos
$$
      \mathbb P\{Q_z\ge u\}
            \le 2\exp\left(-\frac{u^2 s^3}{2 D\sqrt{1-z}\,\kappa_s^2}\right),
$$
con lectura cero si $b=0$.

Dado $B$, la probabilidad de la condición global está dominada por la de la barrera para $U$ en $[-L_z,L_z]$. Esta última sólo aumenta si en la barrera se promedia $B(x)$ con $B(-x)$. En efecto la barrera reflejada tiene igual probabilidad por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). Se aplica la logconcavidad del §2 en esa ventana simétrica. Por tanto si $Q_z\le z$, la probabilidad condicional está acotada por
$$
       \mathbb P\{\sup_{[-L_z,L_z]}U\le-(1-z)s\}
                            \le(1+o(1))F_0((1-z)s)
$$
por (PlanoDentro) con profundidad $(1-z)s$ y $a=1$.

Partimos $[0,z_0]$ en una malla finita fija. Si el primer punto con $Q_z\le z$ es $z>0$ de predecesor $z'$, usamos la última cota y pagamos además la probabilidad de $Q_{z'}>z'$. Si es cero pagamos sólo la cota plana en cero de la malla. Si no hay tal punto usamos $G(s)$ por la condición en el origen y el costo de $Q_{z_0}>z_0$. Para $\kappa_s\to\kappa>0$ finito, pasamos primero a los exponentes por (ColasAmplitud) con malla fija, luego a paso nulo y por último a $D\downarrow1$. Se obtiene el primer miembro de (VentanaRuido). Si $\kappa_s\to0$ basta separar según $Q_z\le z$ para $z>0$ fijo y luego tomar $z\downarrow0$. Resulta $\liminf I_s\ge1/6$.

## 4. Una barrera determinista de energía controlada

Fijemos $\eta>0$ y $D>1$. Para $s$ suficientemente grande existe $f=f_s$ en $[-D,D]$ absolutamente continua, $f(0)=0$, tal que
$$
 \begin{aligned}
          \tfrac14\int_{-D}^D |f'|^2
                     &\le C_\eta:=c_*(1+3\eta)^{3/2}+\eta,\\
      \log\mathbb P\{U(x)+s f(x/\sqrt s)\le -(1+2\eta)s,\
                                                   |x|\le L\}
                     &\ge -\left(\frac{(1+3\eta)^3}{12}+o(1)\right)s^3 .
 \end{aligned}
 \tag{BarreraEnergia}
$$
Tomemos $s'=(1+3\eta)s$ y la probabilidad condicional $p$ de $Z_1\le-s'$ dado $U$. Como en [colas §3](colas.md), $p$ se anula fuera de $\{U(0)\le-s'\}$. Por (ColaReferencia)
$$
        \mathbb P\{p\ge e^{-C_\eta s^{3/2}}\}
                \ge F_1(s')-G(s')e^{-C_\eta s^{3/2}}
                \ge F_1(s')/2 .
$$
Fijado $U$ en ese suceso, sea $m(x)$ la media de $\sqrt2 B(x)$ dado el evento de $Z_1$ a nivel $-s'$. Es continua por Cauchy–Schwarz y $p>0$, y $U+m\le-s'$. En toda partición de $[-L,L]$ que incluya cero la prueba gaussiana de [colas §3](colas.md) da
$$
             \sum_i\frac{|m(x_i)-m(x_{i-1})|^2}{4(x_i-x_{i-1})}
                          \le\log(1/p)\le C_\eta s^{3/2}.
$$
Por tanto $v\mapsto m(\sqrt s\,v)/s$ pertenece a la bola de energía de (BarreraEnergia). En efecto los interpolantes lineales tienen derivadas acotadas en $L^2$ con esa cota tras escalar y convergen uniformemente. Se usa convergencia débil a lo largo de una subsucesión para identificar la derivada.

Esa bola anclada es compacta en norma uniforme por Cauchy–Schwarz, Arzelà–Ascoli y el mismo argumento de clausura. Una red de radio $\eta$ con $N_{\eta,D}$ elementos de la bola, independiente de $s$, da una de las barreras anunciadas para cada muestra favorable. Así la unión finita de los eventos de la segunda línea de (BarreraEnergia) tiene probabilidad al menos $F_1(s')/2$. Alguno tiene probabilidad al menos $F_1(s')/(2N_{\eta,D})$, lo que prueba la afirmación con una barrera determinista.

## 5. Interpolar con el dato plano

Para $0\le\theta\le1$, por logconcavidad del §2 y (BarreraEnergia),
$$
 \begin{aligned}
   \log\mathbb P\{U(x)+\theta s f_s(x/\sqrt s)
                                \le -(1+2\eta)s,\ |x|\le L\}
   \ \ge\
   -s^3\left(
      \frac{(1-\theta)(1+2\eta)^3}6+
      \frac{\theta(1+3\eta)^3}{12}+o(1)\right).
 \end{aligned}
$$
Se interpoló con la probabilidad del dato plano restringido, que es al menos $F_0((1+2\eta)s)$. Independientemente exigimos en esa ventana
$$
       \sup_{|x|\le L}
                  |\sqrt2\, b B(x)-\theta s f_s(x/\sqrt s)|\le\eta s .
$$
Cuando $b>0$, su probabilidad es al menos
$$
        \tfrac12\exp(-\theta^2 C_\eta s^{3/2}/b^2).
$$
En efecto el desplazamiento cuesta la mitad de su energía en el browniano estándar, que se acota por el exponente escrito. Por Cameron–Martin el factor lineal exponencial tiene media al menos uno en la bola centrada por simetría y Jensen. La bola centrada tiene probabilidad tendiente a uno por escala y $b\le A$. Para $\theta=0$ basta la cota $1/2$ aun si $b=0$.

La intersección implica la condición a nivel $-s$ en toda la ventana. Para pasar a toda la recta usamos ahora correlación positiva de los eventos decrecientes de barrera para **la suma** $U+\sqrt2 b B$. En la prueba del §2 sólo hay que añadir incrementos gaussianos independientes de $B$ en las dos ramas, medidos desde cero hacia afuera, que aparecen con coeficientes no negativos. Intersectamos la condición interior de la suma con la correspondiente condición exterior. Esta última tiene probabilidad tendiente a uno por la estimación de §2 con la mitad de la tolerancia $x^2-s$ para cada sumando y reflexión para el browniano. Por tanto el límite superior de $I_s$ se acota para $\kappa>0$ por
$$
        \frac{(1-\theta)(1+2\eta)^3}6+
        \frac{\theta(1+3\eta)^3}{12}+\frac{\theta^2 C_\eta}{\kappa^2}.
$$
Bajando $\eta$ a cero y tomando ínfimo obtenemos (VentanaRuido). Para $\kappa_s\to0$ tomamos sólo $\theta=0$, que da $\limsup I_s\le1/6$. Esto termina (UmbralRuido).
