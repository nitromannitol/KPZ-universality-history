# Calibración de los dos escalares de contacto

**13 de diciembre de 2026.** Se calcula la respuesta del modelo de [34] a una pendiente en el caso de la hoja de Airy. Esto permite ajustar ambas constantes exactamente para pares de leyes próximos a ella. La escala de la celda se mantiene fija cuando se aproximan las leyes. Se cuantifica el costo de la calibración al variar después la celda.

## 1. El escalar como diferencia de esperanzas

Usamos $E$ exponencial y $\delta$ fijo pequeño de [34]. Para un sistema $J$ de leyes de contacto formemos
$$
 \mathcal C_J(\zeta)=
 \sum_{j\ge1}\iint xy\, T^J_j(\zeta)(dx,dy),\qquad
 T=A+A*G*A+A*G*A*G*A+\cdots ,                                  \tag{1}
$$
donde $A=A^J(\zeta)$ es de [34, §1], ya integrado en el desplazamiento, y $G_j$ de [33]. Las estrellas incluyen la suma en las duraciones. Esta definición no supone independencia entre ventanas de la ley que dio origen a los $J_l$. Describe un modelo auxiliar con una muestra independiente por serie de celdas no libres. En el disco $|\zeta|\le1$ tenemos por [33]–[34]
$$
 \begin{split}
    |\mathcal C_J(\zeta)|&\le C,\qquad
    | \mathcal C_Q(\zeta)-\mathcal C_P(\zeta) |\le C_\alpha d ,
 \end{split}                                                     \tag{2}
$$
con la segunda cota bajo [34, (1)]. La diferencia es precisamente (5) de [34]. La holomorfía interior da las mismas cotas en $|\zeta|\le1/2$ para cada orden fijo de derivadas. En particular trasladar verticalmente el núcleo $D$ a $D+a$ cambia estas cantidades a lo sumo en $C|a|$ porque las pruebas son 1-Lipschitz en esa traslación. Sumar $b(v-u)$ al núcleo equivale a sustituir $\zeta$ por $\zeta-b/2$, por [34, §1] para argumentos reales y luego por continuación en la zona común.

Fijemos $n\ge2$ entero. Dados $B,W$ como en [34] con deriva adicional $4\theta$ en $W$, $\theta$ real y $|\theta|\le1/2$, iniciemos la brecha en $x\ge0$. Escribamos $S^J_n(x;\theta)$ para la probabilidad de los ensayos de [34, §3] sin marca, con todas las series de ley $J$, **incluidas** las condiciones de primera y última celda libres. Si no hay series, la probabilidad de la parte toda libre es $\int k_n(x,y)\,dy$ sobre $y\ge0$. Entonces
$$
 \int_0^\infty
     \left(S^J_n(x;\theta)-\int_0^\infty k_n(x,y)\,dy\right)dx
               =\tfrac12\mathcal C_J(\theta)+O(n^{-1/2}).        \tag{3}
$$
El error es uniforme en $J$.

En efecto, al integrar en ambas puntas resulta
$$
   \sum_{a+j+b=n\atop a,j,b\ge1}
            \iint L_a(u)L_b(v)\,T^J_j(\theta)(du,dv),
 \quad
      L_a(u)=2\Phi(u/(2\sqrt a))-1
              =\frac{u}{\sqrt{2\pi a}}+O(u^3 a^{-3/2}),
$$
donde $\Phi$ es la función de distribución normal estándar. Usamos reflexión y $0\le L_a(u)\le u/\sqrt{2\pi a}$. Para $r\ge2$, al sumar sobre $a+b=r$ resulta $uv/2$ con error $\le C e^{u+v} r^{-1/2}$. En efecto
$\sum_{a=1}^{r-1}(a(r-a))^{-1/2}=\pi+O(r^{-1/2})$ por comparación con la integral en ambas mitades monótonas. La suma con uno de los exponentes $3/2$ es $O(r^{-1/2})$.

Para terminar se tiene
$$
                 \iint e^{u+v}|T^J_j(\zeta)|(du,dv)\le C j^{-3/2}.
$$
Se mayoran las medidas por su variación ponderada, cada $G_j$ por $\sup_{u,v}e^{-u-v}k_j(u,v)\le C j^{-3/2}$, y se usa que la convolución de dos sucesiones $j^{-3/2}$ en los enteros positivos está dominada por $C'j^{-3/2}$ al separar las dos mitades. La cota sobre $A_l$ de [34, (3)] admite una constante tan pequeña como se quiera por la elección de $\delta$. Se suma geométricamente. Para la aproximación en (3) el tramo $j>n/2$ cuesta así $O(n^{-1/2})$ incluyendo la cola infinita, y en el resto el error es igual o menor. La expansión se obtuvo como en [34, §3] por los tramos libres. En particular la integral de la diferencia es finita.
## 2. Restricciones separadas de una hoja de Airy

Escribimos $\mathcal S$ para la hoja parabólica de escala uno, $\mathcal S_\epsilon(u,v)=\epsilon\mathcal S(u/\epsilon^2,v/\epsilon^2)$ y $J^\epsilon$ para sus leyes en intervalos de longitud $l$. Su parábola es $-(v-u)^2/\epsilon^3$. Usaremos [D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309), abreviado [DOV]. Dos consecuencias son las siguientes.

* En un cuadrado de argumentos de tamaño polinómico en $\epsilon^{-1}$ alrededor del origen se tiene
$$
       \sup_{u,v}\left|\mathcal S_\epsilon(u,v)
                               +(v-u)^2/\epsilon^3\right|
                       \le K\epsilon                              \tag{4}
$$
salvo probabilidad $\le C_A\epsilon^A$ para todo $A$, $K$ polilogarítmico en $\epsilon^{-1}$ según $A$ y el grado del polinomio. La norma en (4) también tiene momentos de orden fijo acotados por las correspondientes potencias de $K\epsilon$. Es [DOV, Prop. 10.6] a duración uno con el escalamiento indicado.
* Para $r$ intervalos compactos separados por al menos una unidad, la ley de las restricciones de $\mathcal S_\epsilon$ a los $r$ cuadrados se puede acoplar a la de $r$ copias independientes en esos cuadrados con probabilidad de diferencia $\le C r e^{-c\epsilon^{-6}}$.

Para la segunda afirmación pasemos a la escala uno, donde la separación vale al menos $\epsilon^{-2}$. En el modelo browniano de [DOV, Teo. 1.5], una porción de trayectoria en la fila $j$ a tiempo físico $s$ está en coordenada transversal $(j+ms)/(2m^{2/3})$ para el índice de aproximación $m$, con filas de $0$ a $-m$. Para cada intervalo con puntas $a,b$, tomemos las trayectorias entre $a$ y $a$, y entre $b$ y $b$, a tiempos del paisaje cero y uno. Por [DOV, Teos. 1.7 y 1.8] su desviación respecto de sus respectivas posiciones constantes es menor que $\epsilon^{-2}/4$, en límite inferior de probabilidad al menos $1-Ce^{-c\epsilon^{-6}}$ al crecer $m$. Se usa el módulo del Teo. 1.7 con incrementos desde ambas puntas de longitud a lo sumo $1/2$. La convergencia del Teo. 1.8 incluye, por límites laterales, los segmentos de salto de la trayectoria.

Se pueden escoger las trayectorias extremas derechas en todos los pares de puntas. El orden de las trayectorias óptimas en ambos extremos [DOV, Lema 3.6] confina simultáneamente una trayectoria para todo par en $[a,b]^2$ al tubo entre $a-\epsilon^{-2}/4$ y $b+\epsilon^{-2}/4$, cuando las dos extremas diagonales lo están. En efecto los tiempos de paso de cada fila quedan entre los de las trayectorias extremas y la coordenada transversal en la fila es creciente en el tiempo. Los tubos son disjuntos a cada fila. Tomar una copia independiente del ambiente para cada intervalo conservando en ella los incrementos originales en su tubo y usando incrementos independientes nuevos fuera de él. Estas copias son independientes por los incrementos brownianos en intervalos disjuntos. Cuando en ambas realizaciones correspondientes al cuadrado se da la contención, los dos máximos son iguales simultáneamente por restricción al tubo. La unión de los fallos cuesta $\le C r e^{-c\epsilon^{-6}}$ en límite superior. Se pasa al límite conjunto por tensión de los marginales en funciones continuas sobre los cuadrados y por ser cerrada la igualdad de las restricciones. Se mantuvo fijo el conjunto finito de intervalos al tomar $m\to\infty$. Esto prueba la afirmación para la hoja misma sin afirmar independencia exacta.
## 3. El máximo con datos brownianos

Sea $H,C$ un par de movimientos de dos lados independientes de varianza dos y sin deriva, anclados en cero, independientes de la hoja. Pongamos
$$
 \begin{split}
       Y&=H+C,\quad Y_*=\sup_{[0,n]}Y,\qquad
       Y_\partial=\sup_{[0,1]\cup[n-1,n]}Y,\\
       M_\theta&=\sup_{u,v\in[0,n]}
          \{H(u)+\mathcal S_\epsilon(u,v)-2\theta(v-u)+C(v)\}.
 \end{split}
$$
En lo que sigue $n=\lceil\epsilon^{-L}\rceil$ para un $L>0$ fijo que se puede elegir tan grande como se necesite. Para todo $A>0$, con factores $K$ que pueden depender de $A,L$, afirmamos que
$$
 \tfrac12\mathcal C_{J^\epsilon}(\theta)
      =\mathbb E(Y_*+\delta-M_\theta)
               +O(K n^{-1/2})+O_A(\epsilon^A)
                    \qquad(|\theta|\le 1/2).                     \tag{5}
$$

Para ver esto, tomemos $B=-Y$ y $W=H-C+4\theta\,{\rm id}$, de modo que $B,W$ son los procesos de §1. La variable $x$ de (3) corresponde al umbral $t=x+\delta$. Fijados los movimientos y $x$, la condición de primera y última celda libres exige $t\ge Y_\partial+\delta$. Toda la parte libre ocurre si y sólo si $t\ge Y_*+\delta$. El integrando condicional de (3) es no negativo y se anula fuera de $[Y_*-\delta,Y_*+\delta]$ por la condición de mínimos de [34, (2)].

Salvo fallo arbitrario en potencias de $\epsilon$,
$$
 \begin{split}
     |M_\theta-Y_*|&\le\delta/4,\\
     H(u)+\mathcal S_\epsilon(u,v)-2\theta(v-u)+C(v)
                  &\le \min(Y(u),Y(v))+\delta/4
                             \qquad(u,v\in[0,n]).
 \end{split}                                                     \tag{6}
$$
En efecto (4) y el módulo browniano acotan el exceso sobre cualquiera de las dos alturas por
$$
         K\epsilon-r^2/\epsilon^3+K\sqrt{r+\epsilon^2}+r,
                          \qquad r=|u-v|,
$$
que es $\le K'\epsilon$ tomando $r=\epsilon^2 z$. El módulo se obtiene por reflexión en todos los intervalos de la malla de paso $\epsilon^2$, ampliados un paso de cada lado, con umbral $K$ por la raíz de su longitud y unión polinómica. Se usa la diagonal para la cota inferior. La misma cuenta funciona en $[-1,n+1]$. Los máximos en juego tienen segundos momentos acotados por un polinomio de $\epsilon^{-1}$, por las normas brownianas y (4) con la parábola, de modo que las excepciones cuestan una potencia arbitraria en esperanza reajustando el exponente.

Para $Y_*-\delta\le t<Y_*+\delta$, si hay condición libre en los dos extremos y la condición global $X\ge-2\delta$, comparemos el producto de ensayos internos de las series con el ensayo de una sola hoja en todo el cuadrado. Por §2 se puede sustituir el producto por las restricciones a las mismas series de una única hoja, a costo en probabilidad $\le Cn e^{-c\epsilon^{-6}}$ para cada $x$ y cada configuración de los movimientos. Esto es aplicable porque la partición depende sólo de ellos. En (6) todo par con algún extremo en una celda libre está por debajo de $t$. También lo está un par entre dos series separadas, por $r\ge1$ y la cota anterior con la parábola, ya que basta quedar por debajo de $Y_*-\delta$. Fuera del intervalo de integración señalado la comparación de la primera línea de (6) con $Y_*$ basta. Las excepciones de (6) se pagan en la integral sobre ese intervalo de longitud $2\delta$, y fuera por los momentos antes citados. Podemos así sustituir la izquierda de (3) por
$$
       \mathbb E(Y_*+\delta-\max(M_\theta,Y_\partial+\delta))
                                  +O_A(\epsilon^A).
$$
No hay término en el borde $x=0$ porque $Y_\partial\ge0$. Además, para cualquier $D\ge1$ fijo,
$$
           \Pr\{Y_\partial\ge Y_*-D\}\le C(D+1)n^{-1/2}.
$$
En el extremo inicial condicionamos hasta tiempo uno. El máximo futuro relativo al valor en uno tiene densidad $\le C/\sqrt n$ en el semieje positivo por reflexión, y la primera oscilación tiene media acotada. Para el otro extremo se revierte el proceso restando el valor terminal. En (6) por tanto retirar la restricción exterior cuesta $O(n^{-1/2})$ en esperanza, y (3) da (5).
## 4. Respuesta a la inclinación

Afirmamos que para todo $R>0$, uniformemente para $|\theta|\le 1/2$ real,
$$
 \mathcal C_{J^\epsilon}(\theta)
       =\mathcal C_{J^\epsilon}(0)-2\epsilon^3\theta^2
                  +O_R(\epsilon^R).                             \tag{7}
$$
Por la identidad de traslación de [DOV, Lema 9.1] con parámetro $\epsilon\theta$ se tiene como funciones
$$
  \mathcal S_\epsilon(u,v)-2\theta(v-u)
      \ \stackrel d=\ \mathcal S_\epsilon(u,v+s)+\epsilon^3\theta^2,
                    \qquad s=\epsilon^3\theta .
$$
Al cambiar variable de salida se puede escribir $C(v'-s)=\widetilde C(v')+C(-s)$, donde $\widetilde C$ es de nuevo browniano de dos lados independiente de $H$ y de la hoja. La posible dependencia entre $\widetilde C$ y $C(-s)$ no influye en la **esperanza**, pues se extrae este último sumando antes de promediar. Así
$$
         \mathbb E M_\theta=\epsilon^3\theta^2+
              \mathbb E M_0^{[s,n+s]},
$$
con la indicación superior para el dominio de la salida y sin cambiar el de la entrada.

El efecto de ese dominio es $\le K n^{-1/2}+C_A\epsilon^A$ en esperanza. En efecto se puede imponer (6) en $[-1,n+1]$ con $\theta=0$, y acotar por $K$ las oscilaciones de $Y$ en $[-1,1]$ y $[n-1,n+1]$ salvo fallo arbitrario. Los dos dominios admiten la diagonal en $[1,n-1]$. Los puntos ganados o perdidos en la salida sólo pueden mejorar el máximo si $Y_\partial\ge Y_*-2K-2$, por la cota con $Y(v)$ de (6) y la diagonal. En ese caso la diferencia de máximos es $O(K+1)$ al comparar también con la diagonal en $1,n-1$. Se aplica el cálculo de §3 que vale igualmente para $D$ creciente. Eligiendo $L>2R+2$ y $A$ suficientemente grande en (5) queda (7).

Por (2) las derivadas de orden fijo están uniformemente acotadas en un disco interior. Aplicar cocientes de diferencias centradas en cero en (7) con paso $\epsilon^{R+1}$ y error de función de orden $\epsilon^{4R+6}$ da
$$
 \mathcal C'_{J^\epsilon}(0)=O_R(\epsilon^R),\qquad
 \mathcal C''_{J^\epsilon}(0)=-4\epsilon^3+O_R(\epsilon^R) .       \tag{8}
$$
La estimación de curvatura usa derivadas en **inclinación**. No se deriva una aproximación en el parámetro de traslación vertical.

## 5. Monotonía cuantitativa en altura

Para un sistema $J$ denotemos por $J+a$ el traslado vertical de todos sus núcleos. Supongamos que en $[0,1]$ el núcleo es próximo a $\mathcal S_\epsilon$ para la prueba de [34, (1)], con error suficientemente pequeño. Para $\epsilon$ pequeño se tiene, con constantes positivas uniformes,
$$
 c_0(a_2-a_1)
     \le \mathcal C_{J+a_1}(\theta)-\mathcal C_{J+a_2}(\theta)
     \le C(a_2-a_1)                                              \tag{9}
$$
si $-\delta/8\le a_1<a_2\le\delta/8$, $|\theta|\le 1/4$ real.

El límite superior es (2). Para el inferior todos los términos son monótonos con el mismo signo por (2) de [34]. Basta el de una única serie de duración uno y ningún tramo intermedio. Con $B,W$ de §1 y $m=-\min_{[0,1]}B$, el intervalo de integración previo a la condición de $D$ es
$$
             [m-2\delta,m)\cap[0,\infty)\cap[-B(1),\infty).
$$
El umbral en $x$ de la condición de $D+a$ es $U+a-\delta$, con $U$ el máximo de $D$ contra $(-B+W)/2,(-B-W)/2$. Hay probabilidad acotada inferiormente de que $1\le m\le 2$, $|B(1)|\le1/4$ y $|U-m|\le\delta/4$. En efecto los dos primeros eventos juntos tienen probabilidad positiva por soporte, y para la hoja la tercera condición salvo $\delta/8$ tiene probabilidad que tiende a uno por (6) en longitud uno, uniformemente en $\theta$. Para $J$ se comparan después de fijar los movimientos las dos colas mediante las diferencias finitas de [29, (4)] con margen $\delta/8$ y la hipótesis de proximidad. En este evento ambos umbrales quedan dentro del intervalo y el peso $x(x+B(1))$ está separado de cero allí si $\delta$ es suficientemente pequeño. Tras integrar la diferencia se obtiene (9).
## 6. Ajuste exacto para leyes próximas

Sea $\epsilon$ suficientemente pequeño y fijo. Sean $P,Q$ sistemas como en [34] con la condición (1) de esa nota. Tomamos $\delta$ pequeño fijo en función de $\alpha$. Supongamos $d$ suficientemente pequeño según $\epsilon$ y $Q$ suficientemente próximo a $J^\epsilon$ en las pruebas de [34, (1)] para cada una de una lista finita de duraciones iniciales, con tolerancia y lista según $\epsilon$. Entonces existen $a,b$ tales que para $Q^*$ obtenido de $Q$ sumando $a+b(v-u)$ se tiene
$$
 \begin{split}
       \mathcal C_{Q^*}(0)&=\mathcal C_P(0),\qquad
       \mathcal C'_{Q^*}(0)=\mathcal C'_P(0),\\
       |a|&\le C_\alpha d,\qquad |b|\le C_\alpha \epsilon^{-3} d .
 \end{split}                                                     \tag{10}
$$
Se puede tomar $a=b=0$ si $d=0$. Las constantes no dependen de $\epsilon$. Si $\epsilon$ es una potencia negativa de un logaritmo, la pérdida en (10) es sólo polilogarítmica.

Por (2) y la suma exponencial de [34, (3)] se puede exigir que las dos primeras derivadas de $\mathcal C_Q$ en cero disten $\le\epsilon^{10}$ de las de $\mathcal C_{J^\epsilon}$. En efecto en los productos se telescopa con una diferencia de operadores, se paga una cola exponencial en la duración de dicha diferencia y se usa [34, §1] en las duraciones restantes de la lista. Las cotas en el disco permiten derivar en cero. Se incluye también la condición de §5. Por (8) podemos suponer
$$
            |\mathcal C'_Q(0)|\le 2\epsilon^{10},\qquad
                      \mathcal C''_Q(0)\le-3\epsilon^3.
$$
Elijamos $D$ suficientemente grande fijo según las constantes de (2) y (9). Para $|s|\le Dd/\epsilon^3$ tenemos $\mathcal C''_Q(s)\le-2\epsilon^3$ tomando $d$ pequeño según $D,\epsilon$ por la cota de tercera derivada. Además
$$
        |\mathcal C_Q(s)-\mathcal C_P(0)|
             \le C_\alpha d+2\epsilon^{10}|s|+C s^2 .
$$
Para $D$ fijo, $\epsilon$ suficientemente pequeño y luego $d$ suficientemente pequeño, los dos últimos términos suman $\le d$. Por (9) hay un único $a(s)$ en el intervalo de ese lema que iguala $\mathcal C_{Q+a(s)}(s)$ a $\mathcal C_P(0)$ y $|a(s)|\le C'_\alpha d$, con $C'_\alpha$ independiente de $D$. Es continuo por la monotonía estricta y la continuidad conjunta dada por (2).

La función continua
$$
                 \mathcal C'_{Q+a(s)}(s)-\mathcal C'_P(0)
$$
difiere de $\mathcal C'_Q(s)-\mathcal C'_Q(0)$ en a lo sumo $C''_\alpha d$ por (2) y su versión derivada. Por la curvatura, en los extremos del intervalo este último incremento tiene signos contrarios y módulo $\ge 2Dd$. Eligiendo desde el principio $2D>C''_\alpha$ resulta un cero. Con $b=-2s$ y $a=a(s)$ se obtiene (10). La demostración sólo usa continuidad, sin necesidad de una densidad en la ley del núcleo a ajustar.

La conclusión de (10) se refiere a las dos constantes del modelo auxiliar. Para una aplicación se necesitan las distancias de las leyes reales y el control de la diferencia entre los ensayos completos y los ensayos por series. No se está suponiendo que la hoja de Airy tenga alcance finito.
