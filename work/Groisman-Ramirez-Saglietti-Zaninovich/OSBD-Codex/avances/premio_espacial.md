# Un premio espacial arbitrario independiente del equilibrio

**Resultado parcial bajo (CU).** Usamos una potencia de presión disponible $2\le p\le3$ en una ampliación del compacto de pendientes. Escribimos
$$
   \xi=(p+1)/(2p),\qquad \beta=2p/(p-1),\qquad
   \gamma=(p+1)/(p-1),
   \qquad \xi=1-1/\beta.
$$
La ley es la de las alturas $h_i=h_i(0)$ de un equilibrio ordinario de la recta, salvo una constante común. Los gradientes son $\eta_i=h_{i-1}-h_i$ con pendiente media $r$, y $c=v'(r)$. Las constantes son localmente uniformes en $r$ y pueden depender de la estimación de presión disponible. Por [G] (Pol) se dispone de algún $p>2$.

Sea $I$ un conjunto finito no vacío de sitios y $b_i$, $i\in I$, una familia de números reales deterministas. Escribamos
$$
       M=\max_{i\in I}(h_i+b_i),\qquad
       C_z=\{i\in I:h_i+b_i\ge M-z\},\qquad z\ge0 .
$$
Entonces, para cada $d>2\gamma$ y $m\ge0$ fijos,
$$
    \boxed{\displaystyle
      \sup_{a\in\mathbb Z}
       \mathbb E\sum_{i\in C_z}(1+|\eta_{i+a}|)^m
                   \le C_{K,d,m}(1+z)^d .}
    \tag{PremioEspacial}
$$
Se admite una prima aleatoria independiente del perfil, condicionando en la prima. La cota es uniforme en el número de sitios y en la forma de la prima. En particular sirve para la máscara de premios de una punta futura a cualquier duración, restringiendo al cono de acceso de sus relojes. La versión de [afinidad.md](afinidad.md) §8 considera dos perfiles estacionarios independientes en el anillo. Aquí la estacionariedad se usa en un solo perfil y se trabaja en la recta.

La idea es cobrar cada candidato cercano al máximo por la posibilidad de hacerlo ganar, o de llevar al ganador a su vecindad, aumentando la tasa en un tubo. Para evitar costos dependientes de $|I|$ se controlan primero los eventos raros recientes bajo el peso de los propios candidatos cercanos. Las constantes desconocidas se absorben sin suponer (PremioEspacial).

## 1. Cobro de un evento reciente

Durante la prueba fijamos $N\ge1$ y tomamos supremos sobre $|I|\le N$, todos los precios $b$ y $z\ge0$ y todas las traslaciones enteras $a$, con la pendiente fija. Ponemos
$$
 A_N=\sup\frac{\mathbb E|C_z|}{(1+z)^d},
 \qquad
 B_N(m)=\sup\frac{\mathbb E\sum_{i\in C_z}(1+|\eta_{i+a}|)^m}{(1+z)^d}.
$$
Son finitos por los momentos del equilibrio ordinario, y $1\le A_N\le B_N(m)$ para $m\ge0$. Elegimos $m>d+2$ arbitrariamente grande. Para cada $i$ sea $E_i$ un evento que sólo depende de los relojes en $(-L,0]$ en cualquier conjunto de filas, con $\mathbb P(E_i)\le\delta$ y $L\ge1$. Se tiene
$$
       \mathbb E\sum_{i\in C_z}\mathbf1_{E_i}
       \le C_{K,d,m}\sqrt{\delta}\,(1+L)^{d+2}
                        (1+z)^d B_N(m).
 \tag{RelojPremio}
$$
También se admite en los eventos un auxiliar independiente de todos los relojes y del estado inicial.

En efecto, para cada $i$ sea $P_i$ el máximo número de marcas que puede cobrar un camino hacia $(i,0)$ en la losa desde $-L$, con cualquier origen. Se cumple
$$
     \mathbb P(P_i\ge q)\le 2^q \mathbb P(\operatorname{Pois}(L)\ge q).
$$
Al recorrer hacia atrás se prescribe en cada cobro si se continúa en la misma fila o en la anterior. Para cada palabra de $q$ decisiones, usar la primera ocasión posible hacia atrás permite terminar al menos tan pronto como cualquier otro camino para la palabra, con $q$ esperas exponenciales independientes. Basta la unión sobre las palabras.

Sea $D$ un entero entre $16L$ y $16L+1$. Dividimos $P_i$ según $P_i\le D$ o $2^{j-1}D<P_i\le2^jD$ para $j\ge1$. En una clase con cota superior $u$ se tiene
$$
     h_i(0)\le h_i(-L)+u+u\max_{0\le k<u}|\eta_{i-k}(-L)|,
               \qquad M(0)\ge M(-L),
$$
pues todo origen accesible está entre $i-u$ e $i$. El ancla se mantiene fija y $M(-L)$ usa la misma prima. Si el máximo de gradientes de la derecha es $\le1$, se tiene $i\in C_{z+2u}(-L)$ para $i\in C_z(0)$. Si está en $(2^{l-1},2^l]$, $l\ge1$, se tiene $i\in C_{z+u(1+2^l)}(-L)$ y para algún $k<u$ la potencia $m$ del módulo de su gradiente excede $2^{m(l-1)}$. Estas condiciones en $-L$ son independientes de la clase de $P_i$ y del evento $E_i$ en conjunto. Por estacionariedad, la suma de probabilidades de las condiciones en $-L$ sobre $i$ y todos los $l$, usando el supremo sobre $a=-k$, es a lo sumo
$$
 B_N(m)\left[(1+z+2u)^d+
   u\sum_{l\ge1}2^{-m(l-1)}(1+z+u(1+2^l))^d\right]
 \le C B_N(m)(1+z)^d(1+u)^{d+1}.
$$
Multiplicamos por $\delta$ en la clase inicial y por $C\sqrt\delta\,e^{-c_1 u}$ en las demás, por la cota de $P_i$ y Cauchy–Schwarz. La suma da (RelojPremio).

### 1.1. Retirar los gradientes del mayorante

Para $w$ suficientemente grande el evento $\{|\eta_j(0)|>w\}$ está incluido, salvo conjuntos nulos, en una unión de testigos de relojes de duración a lo sumo $C L_0^{l+1} w$ y probabilidades a lo sumo
$$
          C(1+L_0^l w)^2\exp(-c_2 w\,2^l),\qquad l\ge0 ,
$$
con un número acotado por nivel. Es la prueba de (Local) de [palm_unidades.md](palm_unidades.md) §2 para un solo gradiente, antes de introducir cualquier peso. Usa la comparación (Orden) de esa nota con una perturbación de pendiente pequeña fija, longitud espacial uno y duración inicial proporcional a $w$. Se elige $L_0$ grande fijo para que el producto por la cuarta potencia de la razón de perturbaciones sea al menos dos. El paso desde los horizontes finitos al acoplamiento ordinario se recuerda también en §2 abajo.

Aplicamos (RelojPremio) a esos eventos trasladados a cada sitio $i+a$ y sumamos la serie, obteniendo
$$
     \mathbb E\sum_{i\in C_z}\mathbf1_{\{|\eta_{i+a}|>w\}}
                \le C e^{-c_3w}(1+z)^d B_N(m).
$$
Para integrar contra $m(1+w)^{m-1}$ desde $w_0$ grande, el coeficiente de $B_N(m)$ se hace menor que $1/2$. Hasta ese umbral usamos $A_N$. Tras tomar supremos y absorber,
$$
             B_N(m)\le C_{K,d,m} A_N .
 \tag{GradientePremio}
$$
En particular vale (RelojPremio) con $A_N$ en lugar de $B_N(m)$. Ningún factor de estas comparaciones depende de $N$.


## 2. Tubos bajo la suma sobre candidatos

Fijamos $\xi<\alpha<1$. Hay una constante $D$ tal que, si $F_i(T)$ es el fallo de que todos los óptimos del equilibrio desde el corte $-T$ hasta $(i,0)$ permanezcan en el tubo
$$
            |x-i+cu|\le D T^\alpha,\qquad
                     \text{en el tiempo }-u,\quad 0\le u\le T ,
$$
se cumple para $T$ entero suficientemente grande y $q$ arbitrario fijo
$$
   \mathbb E\sum_{i\in C_z}\mathbf1_{F_i(T)}
           \le C_q T^{-q}(1+z)^d A_N .
 \tag{TuboPremio}
$$
No sería suficiente aquí la probabilidad ordinaria de fallo en un sitio determinista. Precisamos cómo cubrir el fallo por pruebas en los relojes.

### 2.1. Testigos de diferencias de alturas

Sea $a=T^{\alpha-1}$. Para dos posiciones deterministas a distancia $1\le n\le 4T$ en el instante $-T$, consideramos la desviación de su diferencia de alturas respecto de la pendiente, con umbral
$$
                  C(a n+T a^2) .
$$
Hay una cobertura del evento de excedencia del módulo por fallos de pruebas en relojes hasta $-T$, salvo un conjunto nulo. Si $s=C_0\max(T,n/a)$, el fallo de nivel $j\ge0$ usa duración a lo sumo $L_0^{j+1}s$ y tiene probabilidad a lo sumo
$$
            C(1+L_0^j s)^2
                   \exp(-c_4 s a^\beta 2^j).
 \tag{TestigoPremio}
$$

En efecto, para la comparación (Orden) de [palm_unidades.md](palm_unidades.md) tomamos ahora $s_j=L_0^j s$, $a_j=\theta^j a$, con $\theta$ pequeña fija y $L_0\theta^\beta\ge2$. El número $C_0$ se elige para que $n\le k a_j s_j/4$ en todos los niveles, donde $k>0$ es la constante de la parábola inferior en (CU). [F] (OrdP) controla el paso en los horizontes consecutivos. Para recordar también el horizonte de cierre, si $s_j\le S'\le L_0s_j$ usamos la misma prueba con la perturbación larga igual a cero. El óptimo lineal corto de pendiente $r\pm a_j$ tiene desplazamiento que supera $c s_j$ o queda por debajo en al menos $3k a_j s_j/4$, por (CU) y [F] (ColPu) con tolerancia $\epsilon s_j a_j^2$. En el óptimo largo de pendiente $r$ la comparación del segmento final de desplazamiento $m'$ con las pendientes $r\pm\theta a_j$ da como mayorante para el premio de ese tramo inclinado por $r$
$$
   s_j v(r)+(K\theta^2+\epsilon)s_j a_j^2
                   -\theta a_j |m'-c s_j| .
$$
El resto del premio desde el perfil lineal, anclado en el extremo de ese resto, es a lo sumo $(S'-s_j)v(r)+\epsilon s_j a_j^2$ para cada $m'\le3s_j$ y el premio largo total es al menos $S' v(r)-\epsilon s_j a_j^2$, salvo el error de (TestigoPremio). En estas cotas [F] (ColPu) da exponente al menos una constante por $s_j a_j^\beta$ para duraciones entre $1$ y $L_0s_j$ con el umbral elegido, ya que $\beta=2p/(p-1)$. Para duración menor que uno basta el conteo factorial de caminos para la cota superior y para $m'>3s_j$ se usa el cono. Se eligen $\theta$ y luego $\epsilon$ tales que $K\theta^2+3\epsilon<k\theta/4$. Así $|m'-c s_j|\le k a_j s_j/4$. Comparar los óptimos corto y largo desde los dos extremos en orden opuesto fuerza el cruce y da la comparación de sus diferencias por intercambio de tramos, como en (OrdP).

En el horizonte inicial, para cada uno de los perfiles lineales de pendientes $r\pm a$ basta controlar las dos alturas centradas por sus propias formas dentro de $s a^2$ por (ColPu). Queda error a lo sumo $a n+2s a^2$ en la diferencia respecto de $rn$, absorbible con el umbral indicado. El redondeo del perfil inicial largo, con fase uniforme, cambia las diferencias en a lo sumo dos, también absorbibles. Agrupamos este fallo inicial con el de nivel cero.

Para la inclusión en el equilibrio, se fijan los primeros $J$ niveles, se toma un horizonte arbitrario mayor que $s_J$ y se compara hasta su último nivel completo, usando el cierre anterior. La suma de errores desde $J$ está mayorada por la cola correspondiente de (TestigoPremio) uniformemente en ese horizonte. Promediando el horizonte y usando [A] §3, en el corte a distancia $s_J$ antes de la observación se obtiene la ley ordinaria. Los primeros $J$ fallos y el inicial sólo usan relojes posteriores a ese corte, independientes del perfil allí. Para el paso conjunto basta truncar el cono de acceso de los dos extremos y usar la convergencia de las distribuciones de los gradientes enteros en cada caja finita. El error de truncamiento tiende a cero por el cono. Luego se hace $J\to\infty$. Esto da la cobertura afirmada.

### 2.2. De los testigos al tubo

Por traslación tomamos extremo cero. En el corte $-T$ sea $j_*=-\lfloor cT\rfloor$. Por §2.1, fuera de fallos cubiertos por (TestigoPremio), simultáneamente para $-3T\le j\le0$,
$$
    |h_j(-T)-h_{j_*}(-T)+r(j-j_*)|
                   \le C_1(Ta^2+a|j+cT|).
 \tag{PerfilPremio}
$$
Falta una cantidad polinómica de pruebas que sólo miran la losa $(-T,0]$. Primero pedimos el cono de acceso hacia atrás de longitud a lo sumo $3T$. Para cada corte entero $-u$ entre $-T$ y cero usamos máximos lineales desde $-u$ hacia cero y desde $-T$ hacia cada $x\in[-3T,0]$ en $-u$. Se inclinan por $r+\lambda a$ con $\lambda$ en una lista fija finita que se especifica a continuación. En todos estos máximos se pide error superior respecto de la forma de a lo sumo $Ta^2$ y en el máximo lineal total desde $-T$ de pendiente $r$ se pide también el error inferior. [F] (ColPu) da error de probabilidad $C(1+T)^C\exp(-c_5 T a^\beta)$, omitiendo las duraciones nulas. El término $T a^\beta=T^{1-\beta(1-\alpha)}$ crece como potencia estricta.

Para cualquier camino desde $j$ a cero por $x$ a tiempo $-u$, ponemos $e_1=x-j-c(T-u)$ y $e_2=-x-cu$. Si $G$ es su premio en la losa completa,
$$
       G-rj\le T v(r)+C_2 T a^2
                       -D_1 a(|e_1|+|e_2|)
$$
al tomar en cada tramo $\lambda=D_1$ o $-D_1$ según el signo de su error de desplazamiento, con $D_1>C_1+1$. Se usa la parábola superior en (CU) y se incluye además $\lambda=0$ en la lista. En particular el óptimo lineal de pendiente $r$ de la losa completa tiene $|j+cT|\le C_3Ta$, por su cota inferior y $e_1+e_2=-j-cT$. Sustituyendo ese camino en el perfil ordinario y usando (PerfilPremio) se obtiene una altura al menos
$$
     h_{j_*}(-T)+r j_*+T v(r)-C_4 T a^2.
$$
A su vez por (PerfilPremio) la cota superior para cualquier camino con la altura ordinaria de entrada es
$$
     h_{j_*}(-T)+r j_*+T v(r)+C_5 T a^2-a|e_2|.
$$
Así todo óptimo cumple $|e_2|\le C_6 Ta$ en los cortes enteros y la monotonía de su posición da el tubo completo al aumentar $D$.

En todas las pruebas de la losa aplicamos (RelojPremio) y (GradientePremio) con duración $T$. En las pruebas de (PerfilPremio) la duración desde cero es a lo sumo $T+L_0^{j+1}s$ al nivel $j$, con $s$ acotado por un polinomio de $T$. La suma de los costos es menor que cualquier potencia inversa de $T$ por (TestigoPremio), aun sumando sobre todos los sitios del cono relativo al extremo. Esta afirmación usa la multiplicidad de pruebas **por extremo** y (RelojPremio) ya hace la suma sobre los extremos elegidos. Se obtiene (TuboPremio).


## 3. Elevar un candidato y localizar el máximo resultante

Elegimos ahora $\xi<\alpha<1$ y $\kappa>2/(1-\alpha)$ de forma que $\alpha\kappa<d$, posible porque $2\xi/(1-\xi)=2\gamma$. Ponemos
$$
 T=\lceil T_*(1+z)^\kappa\rceil,\qquad
 \lambda=8(1+z)/T,\qquad
 \mathcal B_i=\{(x,-u):0<u<T,\ |x-i+cu|\le D T^\alpha\}
$$
con $D$ de §2. El parámetro $T_*$ se fijará grande independientemente de $N$ y de $z$. En un experimento por cada $i$ añadimos puntos de Poisson independientes de tasa $\lambda$ en la banda $\mathcal B_i$. La densidad del ambiente aumentado respecto del ordinario es
$$
      Z_i=\exp(-\lambda V)(1+\lambda)^{\mathcal N(\mathcal B_i)},
                  \qquad V=|\mathcal B_i|\asymp T^{1+\alpha},
$$
donde $\mathcal N(\mathcal B_i)$ indica el conteo de relojes. Para todo $q$ fijo,
$$
      \mathbb E Z_i^q\le C_q,\qquad
      \mathbb P(Z_i>2)\le C\exp(-c_7T^\chi)
 \tag{DensidadPremio}
$$
para algún $\chi>0$. En efecto $\lambda^2V\le C T^{\alpha-1+2/\kappa}$ y $\lambda\le C T^{1/\kappa-1}$ decrecen con potencias estrictas. La transformada de Poisson da la primera cota y $\log Z_i\le\lambda(\mathcal N(\mathcal B_i)-V)$ permite aplicar Chernoff con exponente al menos una constante por $\min(\lambda^{-1},(\lambda^2 V)^{-1})$.

En el ambiente ordinario, si $i\in C_z$ y no ocurre $F_i(T)$, elegimos un óptimo hacia $i$ por una regla de desempate fija en esos relojes. El número de marcas nuevas que se pueden cobrar en el sitio ocupado por ese camino es condicionalmente Poisson de media $\lambda T$, porque permanece en la banda toda la losa. Se pueden insertar sin modificar los avances del camino. Con probabilidad condicional al menos $1/2$ se cobra más de $z$, por la elección de $\lambda$. Entonces el máximo con la misma prima supera estrictamente el máximo ordinario, con ancla común antes de la losa. En particular, hacia el nuevo ganador, cualquier óptimo debe cobrar alguna de las marcas añadidas. Ningún camino que sólo cobra las marcas originales superaría el máximo original.

Denotemos por $k$ un ganador global elegido en un ambiente por desempate fijo y por $P_k^*$ un óptimo hacia ese ganador desde $-T$, seleccionado también en ese ambiente. Sumando el argumento anterior sobre $i$ y pasando a la ley ordinaria mediante $Z_i$ obtenemos
$$
 \tfrac12 \mathbb E|C_z|
 \le C_q T^{-q}(1+z)^d A_N
    +\mathbb E\sum_{i\in I} Z_i
           \mathbf1_{\{P_k^*\text{ toca }\mathcal B_i\}} .
 \tag{ElevarPremio}
$$
En el último término se ha olvidado qué marcas se añadieron. Tanto $k$ como el camino y las densidades se evalúan en los mismos relojes ordinarios.


### 3.1. Los términos de densidad grande y los trayectos excepcionales

Primero consideramos $|i-k|\le 8T$. El aporte de $Z_i\mathbf1_{\{Z_i>2\}}$ en este rango, aun quitando la condición de tocar la banda, es
$$
   \le\sum_{|a|\le 8T}
     \mathbb E\sum_{j\in C_0}Z_{j+a}\mathbf1_{\{Z_{j+a}>2\}}
   \le C_q T^{-q} A_N
$$
para cada $q$ fijo. En efecto, para cada $a$ aplicamos (RelojPremio) con $z=0$ y (GradientePremio) a los eventos $\{Z_{j+a}>x\}$ e integramos en $x$ desde dos, incluyendo el término de borde. La probabilidad de cada evento es a lo sumo el mínimo de $C e^{-c_7 T^\chi}$ y $C_8 x^{-8}$ por (DensidadPremio). La raíz de ese mínimo es integrable con error menor que toda potencia tomando la media geométrica antes de integrar. Sólo se pagan factores polinómicos de $T$.

Con densidad acotada por dos, si no ocurre $F_k(T)$ el número de bandas que puede tocar $P_k^*$ es a lo sumo $1+4D T^\alpha$ por el tubo. Cuando ocurre $F_k(T)$ se cobra la cota cruda $O(T)$ para estos índices y se usa (TuboPremio) con $z=0$ porque $k\in C_0$. Así el aporte total para $|i-k|\le8T$ es a lo sumo
$$
                   C T^\alpha+C_q T^{-q}A_N .
$$

Para $|a|=|i-k|>8T$, tocar la banda desde el extremo $k$ exige que el cono de acceso de ese extremo tenga longitud al menos $|a|/2$, tomando $T_*$ suficientemente grande. La probabilidad correspondiente para un extremo determinista $j$ es $\le C e^{-c_8 |a|}$. Para cada $a$ otra vez se suma sobre $j\in C_0$ usando (RelojPremio) y (GradientePremio), ahora con los eventos de ese cono y $Z_{j+a}>x$ simultáneos. La probabilidad es a lo sumo el mínimo de $C e^{-c_8 |a|}$ y $C_8 x^{-8}$ para $x\ge1$. Integrando desde cero se obtiene por desplazamiento un costo $C (1+T)^{d+2}e^{-c_9|a|}A_N$. La suma cuesta a lo sumo $C_q T^{-q}A_N$.

### 3.2. Absorción

Por (ElevarPremio) y las estimaciones anteriores,
$$
     \frac{\mathbb E|C_z|}{(1+z)^d}
         \le C\frac{T^\alpha}{(1+z)^d}+C_q T^{-q}A_N
         \le C T_*^\alpha+C_q T_*^{-q} A_N.
$$
Fijamos $q=1$ y luego $T_*$ suficientemente grande para que el último coeficiente sea menor que $1/2$, antes de tomar el supremo que define $A_N$. Sale $A_N\le C'$ independiente de $N$. Por (GradientePremio) también $B_N(m)$ queda acotado para todo $m>d+2$ y por monotonía para todo $m\ge0$. Esto concluye (PremioEspacial).

El mismo razonamiento da dos variantes útiles. En (RelojPremio) puede retirarse el factor $B_N(m)$ aumentando la constante. En (TuboPremio) puede retirarse $A_N$. Ambas variantes valen también para una prima aleatoria y un conjunto finito aleatorio independientes de todos los relojes hasta el tiempo cero, si los fallos se definen mediante esos relojes. En particular, para la prima de la evolución hacia una punta futura se obtiene el control de la cantidad de orígenes a déficit $z$ con todos los momentos fijos de un gradiente en un desplazamiento prescrito. El precio de (RelojPremio) todavía depende de la antigüedad cuando se quiere observar una condición mucho antes del perfil. La cota no da por sí sola el control de dos evoluciones parcialmente remuestreadas de [objetivo.md](objetivo.md) §35.


## 4. Eventos en una caja a cualquier antigüedad

La dependencia de la antigüedad en (RelojPremio) desaparece para eventos localizados en espacio y tiempo. Adaptamos el reemplazo de la última caja con fallo de [competencia_uniforme.md](competencia_uniforme.md) §§3–4. Para cada $i\in I$ fijamos un sitio $x_i\in\mathbb Z$ y un tiempo $s_i\le0$, ambos deterministas, sin imponer compatibilidad entre elecciones para sitios distintos. Sea $L\ge1$ y $E_i$ un evento de los relojes en
$$
       [x_i-L,x_i+L]\times(s_i-L,s_i],\qquad
                       \sup_i\mathbb P(E_i)\le\delta.
$$
Entonces para cualquier $\epsilon\in(0,1)$ se cumple
$$
    \boxed{\displaystyle
      \mathbb E\sum_{i\in C_z}\mathbf1_{E_i}
          \le C_{K,d,\epsilon}(1+z)^d
                  (1+L)^{3d}\delta^{1-\epsilon}.}
 \tag{CajaPremio}
$$
En particular para $w\ge0$,
$$
    \boxed{\displaystyle
      \mathbb E\sum_{i\in C_z}\mathbf1_{\{|\eta_{x_i}(s_i)|>w\}}
          \le C_{K,d}(1+z)^d e^{-c_{10}w}.}
 \tag{PasadoPremio}
$$

### 4.1. Cajas y fallos

Tomamos $T_j=2^j\lceil L+T_{\min}\rceil$, $j\ge0$, con $T_{\min}$ constante grande, y
$$
        D_{i,j}=[x_i-T_j,x_i+T_j]\times(s_i-T_j,s_i] .
$$
Construimos eventos $B_{i,j}$ de los relojes en $D_{i,j}$ de probabilidad $\le C_q T_j^{-q}$ para todo $q$ fijo positivo. Primero incluimos el suceso de que el conteo de la caja exceda $T_j^3$, con costo exponencialmente pequeño.

Para cada $j$, con $T=T_j$, pedimos que el cono hacia atrás desde $(x_i-T-1,s_i)$ durante $T$ unidades avance a lo sumo $10T$ filas. El fallo se agrega en $B_{i,j+5}$ detectándolo al intentar el avance adicional. Cuesta exponencialmente poco y sólo usa el rectángulo mayor. En el instante $s_i-T$ pedimos además que los gradientes de $[x_i-12T,x_i+T]$ tengan módulo $\le T^2$. Por los testigos de §1.1 con umbral $T$ se cubre la excepción por eventos de probabilidad a lo sumo $C(1+L_0^l T)^2\exp(-c_2T2^l)$ por sitio y nivel $l\ge0$, en intervalos de duración $\le C L_0^{l+1}T$ antes de $s_i-T$. Se localizan también espacialmente las pruebas de rectas de §1.1, declarando fallo al intentar avanzar más de cuatro veces ese horizonte mayor desde sus extremos, con costo exponencial en el horizonte. Se puede tomar $L_0=2^k$ con $k$ entero grande fijo. Para un entero fijo $k_0\ge1$ suficientemente grande caben en $D_{i,j+k_0+kl}$ y se agregan al evento de ese índice. Siguen costando menos que cualquier potencia inversa de su tamaño, porque $T_j2^l\ge c_* T_{j+k_0+kl}^{1/k}$ y la cantidad de pruebas reunidas en un nivel es polinómica en su tamaño.


Si ningún evento de índice **estrictamente mayor** que $j$ ocurre, podemos reemplazar los relojes de $D_{i,j}$ por unos frescos con a lo sumo $T_j^3$ marcas, con cambio en todas las alturas a tiempo cero de a lo sumo $C T_j^3$ en módulo. Usamos una ancla común antes del reemplazo. En efecto la oscilación inicial en $[x_i-12T,x_i+T]$ es a lo sumo $13T^3$. La altura en la fila $x_i-T-1$ durante la caja está entre el mínimo inicial de esas filas y el máximo inicial más $T_{j+5}^3$ por el cono y el conteo en el rectángulo mayor. Es común a ambas realizaciones. En las filas de la caja se agrega a esa cota superior a lo sumo otro $T_{j+5}^3$ en cualquiera de las dos realizaciones, aun si el conteo original excedía $T_j^3$. Las filas más a la izquierda no cambiaron y hacia la derecha la diferencia está acotada por la máxima diferencia en la frontera de la caja en el intervalo, por la regla del máximo con los mismos relojes. Tras $s_i$ se conserva la cota por contracción. Los argumentos en infinitas filas se aplican en el cono finito de cada observación.

### 4.2. Reemplazo y suma

Por sumabilidad hay sólo una cantidad finita de fallos para cada $i$ casi seguramente. Si no hay ninguno o si el último tiene índice cero usamos la caja de índice cero. Si el último es $j\ge1$ usamos la de índice $j$. Para cada caso fijo sorteamos relojes nuevos independientes en la caja indicada. Tienen probabilidad al menos $1/2$ de respetar el límite de conteo, tomando $T_{\min}$ grande. En ese caso, si $i\in C_z$ originalmente, en el ambiente con el reemplazo pertenece a $C_{z+C T_j^3}$ con una constante ajustada por las dos alturas que se comparan.

Quitando la condición sobre los índices superiores tras esta implicación, el ambiente reemplazado es ordinario e independiente de $E_i$ y de $B_{i,j}$ porque ambos sólo usan la caja original. Así
$$
  \mathbb E\sum_{i\in C_z}\mathbf1_{E_i}
  \le 2\delta\,\mathbb E|C_{z+C T_0^3}|
   + 2\sum_{j\ge1}
       \min(\delta,C_qT_j^{-q})\,\mathbb E|C_{z+C T_j^3}|.
$$
La suma en $i$ usa la ley ordinaria de cada ambiente reemplazado por separado. No se afirma independencia simultánea de los distintos índices. Se aplica (PremioEspacial) y $\min(\delta,C_qT_j^{-q})\le C_q^\epsilon\delta^{1-\epsilon}T_j^{-\epsilon q}$ con $\epsilon q>3d$. Se prueba (CajaPremio).

Finalmente para (PasadoPremio) usamos en $(x_i,s_i)$ los testigos de §1.1 con umbral $w$ grande y la misma localización espacial de §4.1. Aplicamos (CajaPremio) a cada nivel con $L=C L_0^{l+1}w$ y $\epsilon=1/2$. Las potencias de $L$ quedan absorbidas por el costo exponencial en $w2^l$. Esto da (PasadoPremio) tras sumar y ajustar las constantes para $w$ acotado.


## 5. Varias inserciones en tiempos anteriores a la marca

Sea $Q=\{(y_l,t_l):1\le l\le a\}$ una lista determinista de marcas en tiempos distintos estrictamente anteriores a cero. Para cada $i\in I$ usamos una versión $h^{Q,i}$ con todas ellas añadidas en $(i+y_l,t_l)$. En cada versión escribimos
$$
    p_i^{Q,i}=M(\Phi_i h^{Q,i},b)-M(h^{Q,i},b)
$$
con $M(f,b)=\max_{j\in I}(f_j+b_j)$, y $\Phi_i$ la marca en $i$. Para todo $q\ge1$ fijo,
$$
   \boxed{\displaystyle
        \mathbb E\sum_{i\in I}(p_i^{Q,i})^q
           \le C_{K,d,q}(1+a)^{d+q}.}
    \tag{InsertarPremio}
$$
No se requiere que las versiones modificadas para los distintos $i$ tengan la misma realización de las marcas adicionales.

Tomemos la misma ancla antes de la primera inserción. Definimos en la realización ordinaria
$$
     D_i=1+|\eta_i(0)|+
                \sum_{l=1}^a (1+|\eta_{i+y_l}(t_l-)|).
$$
Agregando las marcas desde la más reciente hasta la más antigua, cada cambio tiene norma supremo en las alturas a tiempo cero acotada por su sumando en $D_i$. En efecto al agregar una marca su estado anterior aún es el ordinario y las evoluciones posteriores, incluidas las marcas ya añadidas, son contractivas. Por monotonía todo perfil modificado es mayor o igual que el ordinario. Por tanto $p_i^{Q,i}\le D_i$ y para un aumento positivo es necesario que $i\in C_{D_i}$ en el ambiente ordinario, pues el candidato en $i$ tras la marca adicional a tiempo cero tiene altura a lo sumo $h_i(0)+D_i$.

Para cada $m>d+q$, Jensen en los $a+1$ sumandos y (PasadoPremio) dan
$$
       \mathbb E\sum_{i\in C_z}
           (D_i/(1+a))^m\le C_{K,d,m}(1+z)^d.
$$
Se agrupa según $2^l\le D_i/(1+a)<2^{l+1}$ con $l\ge0$, usando $z=2^{l+1}(1+a)$ y Markov. La serie de costos tras dividir por $(1+a)^{d+q}$ se acota por $C\sum_{l\ge0}2^{l(d+q-m)}$. Esto demuestra (InsertarPremio).

Como aplicación, con $Y(Q)$ de [grados_cortos.md](grados_cortos.md) §1 se tiene
$$
          \boxed{\displaystyle
            \mathbb E Y(Q)\le C_{K,d}(1+a)^{d+1}}
          \qquad\text{uniformemente en el horizonte }s\ge0 .
 \tag{TotalPremio}
$$
En efecto se traslada cada destino a la fila cero, de modo que la marca de prueba recorre los sitios $i$ y las marcas de $Q$ se trasladan en la misma cantidad. Las medias de las respuestas pueden sumarse en el mismo ambiente ordinario, por traslación y Tonelli. Dadas las marcas futuras, el conjunto $I$ de orígenes accesibles desde el corte de tiempo cero y los premios $b$ desde éstos hasta el destino quedan fijos e independientes de todo el pasado. Las filas fuera de $I$ no dan respuesta. Basta aplicar (InsertarPremio) a $q=1$ y luego integrar. Por ello se puede omitir el factor logarítmico en la primera norma para inserciones en el pasado en el cálculo de grados de esa nota. Esta prueba no estima el costo cuando las marcas de $Q$ se sitúan entre la marca de prueba y el destino.

