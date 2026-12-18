# 17 · Ganancia uniforme y pisos de varianza

## 1. Repetir un desplazamiento favorable

Para $A,D>0$ fijos, trabajemos en la misma losa y escribamos $m_T=\lfloor cT\rceil$, $B=\sigma_T(q)$, $L=B^2$.

**Teorema 27.** Uniformemente en el compacto de precios, para todo $T$ suficientemente grande,
$$
 \mathbb P\left\{\min_{\substack{|i|\le A L\\|j-m_T|\le A L}}
              \big(H_{0,T}(i,j)+q(j-i)-Tv(q)\big)\ge D B\right\}\ge p_{A,D}>0 .
 \tag{17.1}
$$
Se permite una traslación entera determinista común de ambas ventanas. El núcleo se usa sin piso.

Por el lema 26 existen $A_1,\zeta,p_1>0$ fijos tales que para toda duración $t$ suficientemente grande y todo precio del compacto hay un desplazamiento entero determinista $l$ con
$$
 \begin{aligned}
             |l-ct|&\le A_1 L_t(q),\\
       \mathbb P\{H_{0,t}(0,l)+ql-tv(q)\ge\zeta\sigma_t(q)\}&\ge p_1 .
 \end{aligned}
 \tag{17.2}
$$
Si no, se podría elegir una sucesión con $A_1\to\infty$, $\zeta,p_1\downarrow0$ y extraer un límite de los campos del capítulo 16. En cada par racional el premio límite sería no positivo por traslación, acceso en la ventana, aproximación desde la malla y paso en abiertos. Por continuidad se contradice (16.1).

Sea $k$ un entero grande que vamos a fijar y tomemos
$$
                 t=T/(2k),\qquad n=\lfloor L/L_t(q)\rfloor.
$$
En el rango de (14.7), para $k$ grande, $n\le k$ porque $2\Theta<1$, y el mínimo de $n$ tiende a infinito con $k$. Desde el sitio $\lfloor cT/4\rceil$ a fecha $T/4$ repetimos $n$ veces el desplazamiento $l$ de (17.2) en losas sucesivas de duración $t$. Las puntas intermedias son deterministas. Con probabilidad $\ge p_1^k$ se gana en total, descontando la tangente,
$$
                    n\zeta\sigma_t(q)\ge (\zeta/\sqrt2)\sqrt n\,B .
$$
La desviación final de la característica es $\le 1+n A_1 L_t(q)\le1+A_1 L$ y quedan al menos $T/4$ unidades de tiempo.

En las dos losas de los extremos las escalas son comparables a $B,L$ por (14.7) con constantes independientes de $k$. Las conexiones pedidas desde la primera ventana a la punta inicial de la repetición y desde su punta final a la segunda ventana tienen en cada losa, simultáneamente, premio corregido $\ge-C_{A,A_1}B$ con probabilidad $\ge1/2$. En efecto hay acceso salvo fallo exponencial y se aplica (15.1) encadenando una cantidad acotada de ventanas y usando Markov. Fijamos $k$ para que el premio exigido a la repetición cubra ambas pérdidas y el nivel $D B$, y después $T$ suficientemente grande. La independencia temporal y la aditividad del premio corregido dan (17.1) con $p_1^k/4$.

## 2. Una cota en función del nivel

El mismo argumento permite una amplificación a escalas variables. Con constantes según $A$ y el compacto, para cada entero $k_0\le k\le d_0 T$,
$$
 \mathbb P\left\{\min_{\substack{|i|\le A L\\|j-m_T|\le A L}}
      \big(H_{0,T}(i,j)+q(j-i)-Tv(q)\big)
                       \ge d_1 k\sigma_{T/k}(q)\right\}\ge e^{-C k}.
 \tag{17.3}
$$
En la mitad central cortamos ahora $k$ losas de duración $s=T/(2k)$. Las posiciones en los cortes son los enteros más próximos a la característica. Aplicamos (17.1) en cada losa con, por ejemplo, $A=2,D=1$ y elegimos $d_0$ pequeño para que $s$ esté en el rango de validez. Cada desplazamiento difiere en a lo sumo dos de $m_s$. Se consigue un premio corregido de al menos $k\sigma_s(q)$ con probabilidad $\ge p_{2,1}^k$. Por (14.7) este nivel es comparable a $k\sigma_{T/k}(q)$ y domina $d k^{1-\Theta}B$. Los cuartos laterales se pagan como antes con coste $C_A B$, de modo que basta $k_0$ grande. Esto prueba (17.3).

## 3. Predicción a partir de la entrada

Consideremos las siguientes lecturas de la regla clásica.

* La altura compensada $Y=h_y(T)-f_{l_0}+q(y-l_0)$ del corolario 23. Esto incluye la recta, el plano y el tránsito en equilibrio en la característica. El sitio $l_0$ es un entero más próximo a $y-cT$.
* La semilla $Y=H_{0,T}^+(x,y)+q(y-x)$, $|y-x-cT|\le A_0 L$.

Sea $\mathcal G$ la información de entrada, trivial en la semilla. Se puede permitir en la primera lectura cualquier entrada independiente de la losa que tenga la cota de incrementos centrados desde $l_0$ del corolario 15 con $A=C_p$ a todo orden fijo.

**Teorema 28.** Uniformemente en los parámetros indicados y $T$ grande se tiene
$$
 \begin{aligned}
   \|Y-Tv(q)\|_p&\le C_p B\qquad(1\le p<\infty),\\
   \inf_{Z\ \mathcal G\text{-medible}}\mathbb E|Y-Z|&\ge d B,\\
   d^2 B^2\le\mathbb E\operatorname{Var}(Y\mid\mathcal G)
                 &\le\operatorname{Var}(Y)\le C B^2 .
 \end{aligned}
 \tag{17.4}
$$
Para $0<\gamma<1$ y $T$ suficientemente grande según $\gamma$, se cumple incluso fuera de entradas de probabilidad $\le\gamma$ que
$$
                  \inf_{z\in\mathbb R}\mathbb E(|Y-z|\mid\mathcal G)
                              \ge d_\gamma B .
 \tag{17.5}
$$

La primera línea resulta de (8.9) y (15.1). Por Markov la media condicional $b$ es $\le Tv(q)+C_\gamma B$ fuera de la excepción indicada. Aplicamos (17.1) con nivel $C_\gamma+1$ a la semilla dada o a la única oferta desde $l_0$ hacia $y$, trasladando las ventanas. En esta oferta la contribución del dato inicial se cancela exactamente. Dada la entrada los relojes tienen su ley ordinaria, por lo que
$$
                  \mathbb P(Y\ge b+B\mid\mathcal G)\ge p_\gamma>0 .
$$
Para cada $z$, por triangularidad, la primera norma condicional de $Y-z$ domina la mitad de la de $Y-b$. Esto prueba (17.5). Integrar y aplicar Jensen y la descomposición de la varianza da (17.4).
Si las lecturas se centran por $Tv(q)$ y se dividen por $B$, toda sucesión tiene subsucesiones convergentes en ley. En cada una convergen todos los momentos de orden fijo por integrabilidad uniforme y la varianza límite es positiva. En particular no se necesita unicidad de una ley límite para la no degeneración.

## 4. El sesgo desde la recta

Para una recta recién iniciada,
$$
                  d B\le Tv(q)-\mathbb E W_T(q;0)\le C B .
 \tag{17.6}
$$
Para la semilla ya se tiene (15.6). El techo en (17.6) es (14.8). Para el piso usamos que una suma de copias independientes fluctúa en escala raíz del número de sumandos y $\Theta<1/2$.

Sea $D_T=Tv(q)-\mathbb E W_T(q;0)\ge0$. En $m$ losas consecutivas de duración $T$, elijamos primero el menor origen óptimo de la recta hacia cero en la última losa y después el menor hacia ese sitio en la anterior. Repetimos hasta la primera. Los premios corregidos por $q$ veces el desplazamiento son independientes con ley $W_T(q;0)$. En efecto al fijar el futuro de una losa su llegada ya está determinada, sus relojes son ordinarios y se aplica traslación. Por concatenación
$$
             W_{mT}(q;0)-mTv(q)\ge\sum_{j=1}^m X_j-mD_T
$$
para $X_j$ copias independientes de $W_T(q;0)-\mathbb E W_T(q;0)$.

Por (17.4) la suma tiene segunda norma $\ge d\sqrt m B$ y cuarta norma $\le C\sqrt m B$ por expansión y centrado. Por interpolación también tiene primera norma $\ge d'\sqrt m B$, y la media de su parte positiva es la mitad. El lado izquierdo cuesta $C m^\Theta B$ en primera norma por (14.7) y (17.4). Por tanto $mD_T\ge(d'\sqrt m/2-Cm^\Theta) B$. Fijamos un solo $m$ grande y queda (17.6).
