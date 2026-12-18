# Muchas máscaras y posiciones coincidentes del máximo

**Obstrucción demostrada para corrientes auxiliares.** [competencia_uniforme.md](competencia_uniforme.md) §6 da momentos de todo orden del número de celdas casi ganadoras, uniformes en el premio exterior independiente. Mostramos que ni siquiera agregando estacionariedad, mezcla, el reloj de tasa uno y las cotas marginales de fluctuación temporal se deduce una ganancia de potencia en la probabilidad de que dos máximos tengan el mismo sitio. La obstrucción vale para un número arbitrario de máscaras independientes y para varias maneras de reunirlas. La corriente construida no se propone como un equilibrio del tándem. En particular no refuta (DosCorrientes) para OSBD, que sigue abierta.

## 1. Enunciado

Bajo (CU) tomemos una pendiente fija $r$ interior y una potencia $2<p_*<3$ disponible en una ampliación por [G] (Pol). Fijamos
$$
  2<p<p_*,\qquad \nu=\frac2{p+1}>\frac12,\qquad
                 \sigma=\frac{p-1}{2(p+1)} .
$$
Sea $v=v(r)>1$, con la desigualdad estricta por $v\ge1$ y $v'>0$ en un entorno. Hay un proceso bilateral $X$, anclado en $X(0)=0$, con las siguientes propiedades.

1. Sus incrementos son estacionarios y mezclantes. Se obtienen causalmente de relojes de Poisson independientes con marcas auxiliares. Sus marcas son las de un Poisson de tasa uno, con saltos enteros estrictamente positivos. Se tiene $\mathbb E X(u)=vu$ y para $q\ge1$ fijo
$$
              \|X(u)-vu\|_q\le C_q(1+|u|)^\nu .
\tag{MarginalMascaras}
$$
2. Se cumple (MomentosCandidatos) para $X$ con cualquier $\alpha<\sigma$, $\alpha>0$, incluidas las versiones condicionales para primas independientes y listas de [competencia_uniforme.md](competencia_uniforme.md) §§5–6. Esto incluye primas que sean funciones de cualquier cantidad finita de otras corrientes independientes de $X$.
3. Si $B_1,B_2,\ldots$ son copias independientes de $X$ e independientes de éste, y $R_k\to\infty$ es una sucesión adecuada, se tiene
$$
 \boxed{\displaystyle
 \mathbb P\!\left\{ \text{para todo }1\le j\le k:\
 X(1/2)+B_j(-1/2)=\sup_{|u|\le R_k}(X(u)+B_j(-u))\right\}
                    \ge R_k^{-1-o(1)} .}
\tag{CoincidenciaMascaras}
$$
En el mismo suceso el instante $1/2$ gana al emplear como prima cualquier promedio convexo de esas máscaras o cualquier estadístico de orden puntual, incluida la mediana.

Para toda cantidad fija de pruebas, la cota superior $C/R$ para que un ganador de la primera esté en la celda $[0,1]$ se obtiene por traslación y la propiedad 2, como en [competencia_uniforme.md](competencia_uniforme.md) §5. La tercera propiedad excluye aun una cota $O(R^{-1-\varepsilon})$ para dos pruebas, sea cual sea $\varepsilon>0$.

## 2. Una componente OSBD

Sea $A$ una corriente ordinaria de OSBD a pendiente $r$, con $A(0)=0$. Fijamos $\lambda\in(0,1/2)$ tan pequeña que $(1-\lambda)v>1$. Usaremos en $X$ la componente $A(\lambda u)$. Sus marcas son Poisson de tasa $\lambda$, la ley de sus incrementos es estacionaria, y es mezclante para traslaciones temporales. En efecto los incrementos son función equivariante de los relojes bilaterales por la construcción causal de [A] y [prediccion_fila.md](prediccion_fila.md) §2. Las funciones acotadas de los relojes se aproximan en segunda norma por funciones de un número finito de filas en un intervalo acotado, para las cuales la independencia a separaciones grandes es exacta.

Fijemos $2/(p_*+1)<\nu_0<\nu$. Afirmamos para cada $q\ge1$ fijo que
$$
               \|A(t)-vt\|_q\le C_q(1+|t|)^{\nu_0}.
\tag{BaseMascaras}
$$
Basta $t\ge1$ por estacionariedad de los incrementos, monotonía y los momentos locales. Para la cota inferior del valor a tiempo $t$ usamos el puente desde la fila $-\lfloor v'(r)t\rfloor$ a tiempo cero. La entrada centrada tiene normas de orden $O_q(t^{2/(p_*+1)})$ por [F] (EspP), y el déficit del premio inclinado en el puente en acceso es $O_q(t^{1/p_*})$ por [F] (Pu), (ParPu). Si no hay acceso, el déficit frente a $vt$ es a lo sumo $vt$ por monotonía y el fallo cuesta exponencialmente poco por el cono de Poisson.

Para la cota superior usamos el máximo inclinado desde la recta, cuya desviación positiva cuesta $O_q(t^{1/p_*})$ por [F] (ColPu), y la mayor desviación de la entrada centrada en el cono. Hasta desplazamiento $4t$ la norma de ese máximo es $O_{q'}(t^{2/(p_*+1)+1/q'})$ usando (EspP) y sumando las potencias de orden $q'\ge q$. Elegimos $q'$ grande para que el exponente sea menor que $\nu_0$. Para desplazamientos mayores basta multiplicar cada norma por la probabilidad de acceso a la potencia $1/q$ y sumar, por independencia de la entrada y el cono de los relojes posteriores. Esta cola cuesta exponencialmente poco. Así se demuestra (BaseMascaras).

## 3. Una componente adicional con máximos localizados

Tomemos un entero $M>v$, pesos positivos $a_j=a_*10^{-3j}$ y $a_*>0$ pequeño para que $\sum_j a_j<\min(1,(1-\lambda)v-1,(1-\lambda)(M-v))$. Fijaremos por inducción escalas $L_j=16R_j$. Para cada $j$ partimos de un Poisson en la recta de tasa $1/L_j$, independiente de los demás y de $A$. Retenemos la marca $t$ si no hay otra en $(t-4L_j,t)$ y colocamos un centro en $t+L_j$. Denotamos por $\Xi_j$ los centros resultantes. Los centros de una misma escala están separados por al menos $4L_j$ y su intensidad es $e^{-4}/L_j$, por la fórmula de inserción del Poisson. Definimos
$$
 F_j(s)=\sum_{c\in\Xi_j}\Big[(1+L_j)^\nu-(1+|s-c|)^\nu\Big]^+,\qquad
           g(s)=\sum_{j\ge1}a_j F_j'(s).
$$
En los puntos sin derivada elegimos valor cero para esa derivada. Los soportes de los sumandos de $F_j$ son disjuntos y su máximo coincide con su suma. Cada sumando tiene constante de Hölder uno a exponente $\nu$ porque el módulo de la diferencia de dos potencias de ese exponente en argumentos no negativos se acota por la potencia de su distancia. El máximo conserva esa constante. Las derivadas tienen módulo a lo sumo uno y la serie de $g$ converge uniformemente. Se cumple
$$
 G(u):=\int_0^u g(s)\,ds
    =\sum_j a_j\{F_j(u)-F_j(0)\},\qquad
 |G(u)-G(w)|\le \Big(\sum_j a_j\Big)|u-w|^\nu .
\tag{OscilacionCentros}
$$
La contribución de una marca retenida comienza en el instante de esa marca, por lo que $g$ es causal. Los valores en puntos sin derivada pueden fijarse usando sólo la información hasta ese instante.

En un nuevo Poisson bilateral de tasa $1-\lambda$, independiente de los procesos de centros y de $A$, damos a la marca en $s$ tamaño $M$ con probabilidad $(v-1+g(s)/(1-\lambda))/(M-1)$ y tamaño uno en el resto. Se usan uniformes independientes por marca. La corriente resultante $Z$, anclada en cero, tiene media condicional $(1-\lambda)vu+G(u)$ dados los centros. En cada intervalo de longitud $t$ el incremento centrado condicionalmente tiene norma de orden $q$ a lo sumo $C_q(1+t)^{1/2}$, uniforme en los centros. Esto se comprueba por la transformada exponencial del Poisson marcado, cuyo logaritmo al centrar se acota por $C z^2 t$ para $|z|\le1/M$ por Taylor.

Ponemos
$$
                              X(u)=A(\lambda u)+Z(u).
$$
La superposición de los relojes independientes, la estacionariedad de los centros y (OscilacionCentros) junto con (BaseMascaras) prueban la propiedad 1. En efecto $\mathbb E G(u)=0$ por estacionariedad de cada $F_j$ e intercambio por convergencia dominada en la serie de diferencias. La construcción es causal y equivariante en tiempo en un producto de relojes de Poisson independientes con colores auxiliares independientes por marca. El reescalamiento determinista del tiempo en la primera componente equivale a usar relojes de tasa $\lambda$ en toda su construcción. Se obtiene la mezcla por la aproximación de §2.

Para la propiedad 2 condicionamos además en la trayectoria entera de $Z$, independiente de la componente OSBD. Tras el cambio de variable $u=s/\lambda$ la nueva prima es $w(s/\lambda)+Z(s/\lambda)$ y la malla pasa de longitud $d$ a $\lambda d$. Para $d$ grande se aplica (MomentosCandidatos) con $\alpha<\alpha'<(p_*-1)/(2(p_*+1))$ y $h\le d^\alpha\le(\lambda d)^{\alpha'}$. Se conservan los índices de las celdas y se absorbe $\lambda^{-\alpha'}$ en la constante. Para $d$ acotado basta subdividir una malla fija mayor y usar el momento sin indicador de cola, también para deducir la estimación con indicador aumentando la constante. Las versiones de §5 de la nota citada siguen siendo aplicables, pues la nueva prima tiene finitos saltos en compactos si la original los tiene.


## 4. Prueba de (CoincidenciaMascaras)

Numeramos por $0$ las componentes de $X$ y por $j\ge1$ las de $B_j$. Ponemos
$$
          \mu_j(u)=G_0(u)+G_j(-u),\qquad 1\le j\le k .
$$
Es la media condicional de $X(u)+B_j(-u)$ dados los centros. La parte lineal se ha cancelado.

### 4.1. Elección de escalas y centros

Elegidos $L_1,\ldots,L_{k-1}$, tomamos un entero grande $D_k\ge100$ tal que
$$
             2\sum_{l<k}a_l L_l^\nu
                         \le a_k D_k^\nu/100 .
$$
Lo aumentaremos aún por las condiciones de probabilidad de §4.2, independientes de $L_k,L_{k+1},\ldots$. Tomamos después $R_k>10D_k$ con
$$
             \log R_k\ge k^5(1+D_k)\log(2+kD_k)
$$
y crecimiento estricto.

Pedimos que haya un centro de índice $k$ de la trayectoria cero en $[1/3,2/3]$. En las trayectorias $1,\ldots,k$ pedimos en cambio que en la escala $k$ no haya ninguna marca del Poisson inicial capaz de colocar un centro en $[-R_k-L_k,R_k+L_k]$. En este segundo caso la función de escala $k$ es nula en toda la ventana $[-R_k,R_k]$. No se restringen las otras escalas. El costo de estos pedidos es una probabilidad
$$
                \frac{e^{-4}}{3L_k}\exp\{-2k(1+R_k/L_k)\}.
$$
En el primer factor usamos que por la separación hay a lo sumo un centro en el intervalo consultado, de modo que su probabilidad de ocupación coincide con su conteo esperado.
Bajo esos pedidos, para $D_k\le|u|\le R_k$,
$$
                     \mu_j(u)\le -a_k|u|^\nu/2
                               \qquad(1\le j\le k).
\tag{CaidaMascaras}
$$
En efecto en la componente cero la contribución del centro pedido es a lo sumo $a_k(2-|u|^\nu)$ pues en toda la ventana se usa el mismo centro. El costo de las escalas anteriores está acotado por la elección de $D_k$ y el de las posteriores por $2|u|^\nu\sum_{l>k}a_l\le a_k|u|^\nu/100$. Ésta es una cota uniforme en todos los demás centros.

### 4.2. Fluctuaciones exteriores e intervalo central

Abreviamos $D=D_k$, $\epsilon=a_k/(1000(k+1))$. Pedimos para las $k+1$ corrientes OSBD a la vez
$$
 |A_j(\lambda u)-v\lambda u|\le \epsilon |u|^\nu
                       \qquad(|u|\ge D,\ 0\le j\le k)
$$
y ausencia de marcas de esas componentes en $[0,1]$ de la variable $u$ para $j=0$, en $[-1,0]$ para $j>0$. Esto tiene probabilidad al menos $e^{-\lambda(k+1)}/2$ tomando $D$ grande. Para verificarlo, el segundo pedido solo tiene probabilidad $e^{-\lambda(k+1)}$. Por (BaseMascaras) la probabilidad de fallo del primero se hace arbitrariamente pequeña por unión en enteros con umbral $\epsilon |u|^\nu/2$ y una norma de orden $q$ tal que $q(\nu-\nu_0)>2$. Entre enteros basta la monotonía de las alturas y el costo adicional acotado de la recta. La cota en $\pm D$ da un control $C_1 D$ de los valores en todo $[-D,D]$, con $C_1$ fijo independiente de $k$. No se condicionaron las trayectorias OSBD en los centros.

Para los $Z_j$ pedimos control de sus incrementos exteriores a $[-D,D]$ descontando sus medias condicionales. Para todo $|u|\ge D$ con $u_0=D\operatorname{sgn}u$, exigimos
$$
 \left|Z_j(u)-Z_j(u_0)-(1-\lambda)v(u-u_0)-G_j(u)+G_j(u_0)\right|
                    \le \epsilon |u|^\nu \qquad(0\le j\le k).
$$
Uniformemente en los centros esto tiene probabilidad al menos $1/2$ por el mismo argumento de unión, usando ahora $q(\nu-1/2)>2$ y la pendiente acotada de la media. Dados los centros, la prueba es independiente de los Poisson interiores de $Z_j$ con sus marcas y de todas las componentes OSBD. Estas elecciones de $D$ son las de §4.1.

En $[-D,D]$ exigimos exactamente $n=\lceil C_2 k D\rceil$ marcas de $Z_0$ en $[0,1/4]$ y ninguna otra, y para cada $Z_j$ con $1\le j\le k$ exactamente $n$ marcas en $[-1,-3/4]$ y ninguna otra. No se restringen los tamaños. El costo condicional de todas estas pruebas es
$$
             \left(e^{-2(1-\lambda)D}\frac{((1-\lambda)/4)^n}{n!}\right)^{k+1}
                   \ge \exp\{-C_3(k+1)^2D\log(2+kD)\}.
$$
El valor de $C_2$ se fija grande según $v,a_*$ y $C_1$.

En $[0,1]$ las componentes OSBD no cambian. La trayectoria cero adicional cobra todas sus marcas antes de $1/2$ y las reflejadas sólo decrecen por sus marcas después de $1/2$. Así $1/2$ es un máximo simultáneo en $[0,1]$. Fuera de ese intervalo y hasta $|u|\le D$, el premio adicional $Z_0(u)+Z_j(-u)$ queda al menos $n$ por debajo del de $1/2$. Al pagar las dos componentes OSBD queda una pérdida de al menos $n-2C_1D$.

Para $D\le|u|\le R_k$, la parte adicional centrada en el borde $u_0$ da el mismo margen $n$ con respecto a $1/2$, antes de incorporar los incrementos exteriores. Al añadir éstos y las dos componentes OSBD, el premio total menos el de $1/2$ es a lo sumo
$$
                -n+\mu_j(u)-\mu_j(u_0)+4\epsilon |u|^\nu .
$$
Se usó que las dos componentes OSBD ancladas en cero valen cero en el punto de prueba en sus respectivas orientaciones y que sus dos partes lineales se cancelan. Por (OscilacionCentros), $|\mu_j(u_0)|\le 2(\sum_l a_l)D^\nu$. Así (CaidaMascaras) y la elección grande de $C_2$ dan una diferencia negativa.

Las probabilidades obtenidas dan un minorante
$$
     \frac{e^{-4-2k(1+1/16)}}{48 R_k}\,\frac{e^{-\lambda(k+1)}}4
            \exp\{-C_3(k+1)^2D_k\log(2+kD_k)\}
                     =R_k^{-1-o(1)} .
$$
Esto prueba (CoincidenciaMascaras). Como para cada $u$ todas las componentes $X(u)+B_j(-u)$ están dominadas por sus respectivos valores en $1/2$, los promedios convexos y los estadísticos de orden también lo están. Ambos tipos de operaciones conmutan con añadir $X(u)$ a todas las componentes.

## 5. La coincidencia persiste al atravesar tándems arbitrariamente largos fijados de antemano

Usamos ahora exactamente la regla $U_N$ de [A] (Cola) con relojes nuevos. Sobre cada corriente $X_j$ de §4, $X_0=X$ y $X_j=B_j$ para $j\ge1$, montamos un tándem independiente de relojes de tasa uno y escribimos
$$
 Y_{j,0}=X_j,\qquad
 Y_{j,l}(s)=U_{N_{j,l}}Y_{j,l-1}(s)
  =\sup_{w\in N_{j,l},\,w\le s}
            (Y_{j,l-1}(w)+1+N_{j,l}(w,s]).
$$
No se vuelve a anclar a lo largo del tándem. Los anclajes no afectan las preguntas de maximización. Para todo largo finito el supremo es finito y se alcanza. En efecto $\lim_{|u|\to\infty} X_j(u)/u=v$ por (MarginalMascaras), Markov, sumabilidad a orden alto en los enteros y monotonía. En cualquier reloj fijo el conteo anclado en cero es $u+o(|u|)$ en los dos sentidos. Si la entrada vale $vu+o(|u|)$, en el supremo con $w\le s$ se pierde $(v-1)(s-w)$ respecto de $vs$ antes de los errores. Para todo $\delta>0$ pequeño los errores quedan acotados por $C_\delta+3\delta|s|+2\delta(s-w)$, lo que da la cota superior de la misma pendiente y la finitud para $s$ fijo. La última marca anterior a $s$ queda a distancia $o(|s|)$ casi seguramente, por la ley de los grandes números del conteo. Da la cota inferior. Se itera en las filas.

**Afirmación.** Haciendo las elecciones de constantes y escalas de §4 como se precisa abajo, en el mismo ejemplo
$$
 \mathbb P\!\left\{\begin{array}{l}
 \text{para todo }1\le j\le k,\ 0\le l,l'\le k,\ \text{el instante }1/2\\
 \text{maximiza }Y_{0,l}(u)+Y_{j,l'}(-u)\text{ en }[-R_k,R_k]
 \end{array}\right\}\ \ge R_k^{-1-o(1)} .
\tag{TandemMascaras}
$$
La afirmación es para la coincidencia. No se usa (MomentosCandidatos) para los procesos después del tándem. En §7 se comprobará por separado la cota de momentos para la primera salida.

### 5.1. Control de los relojes adicionales

En cada uno de los $k(k+1)$ relojes con $0\le j\le k$, $1\le l\le k$, usamos el conteo bilateral $C_{j,l}$ anclado en cero. Se pide que no haya otras marcas en $[-1,1]$ salvo una en un subintervalo de largo $1/(4k)$, el $l$-ésimo de la partición de $[1/4,1/2]$ en la trayectoria cero y el $l$-ésimo de $[-3/4,-1/2]$ en las demás. El orden es creciente en ambas listas. Tiene probabilidad $(e^{-2}/(4k))^{k(k+1)}$. Además pedimos
$$
           |C_{j,l}(s)-s|\le\epsilon |s|^\nu\qquad(|s|\ge D).
$$
Se aumenta $D=D_k$ al elegirlo en §4 para que el fallo de esta condición en algún reloj tenga probabilidad menor que la mitad del costo anterior. Es posible por la suma de colas de Poisson a orden alto como en §4.2. Así la prueba conjunta de los relojes adicionales cuesta al menos la mitad de ese costo y es independiente de las pruebas de §4. En todo tiempo resulta por monotonía
$$
                 |C_{j,l}(s)-s|\le 3D+\epsilon |s|^\nu .
$$

### 5.2. Una comparación determinista con la entrada

En todos los éxitos anteriores hay una constante $C_4$, independiente de $k,D,n$, tal que
$$
     Y_{j,l}(s)\le X_j(s)+C_4 kD+(4k+4)\epsilon |s|^\nu
                              \qquad(s\in\mathbb R,\ 0\le l\le k).
\tag{CompararTandem}
$$
Para comprobarlo, primero se tiene para $w\le s$,
$$
 X_j(w)-X_j(s)
 \le -v(s-w)+C_5D+C_5(s-w)^\nu
                              +2\epsilon(|w|^\nu+|s|^\nu).
\tag{RectasTandem}
$$
En efecto se descompone $X_j(u)$ como $vu+G_j(u)$, más los saltos de $Z_j$ interiores a $[-D,D]$ en conteo anclado en cero, más un error acotado por $C_6D+2\epsilon|u|^\nu$. Dentro de la ventana esto usa la cota de la componente OSBD y fuera las dos cotas de fluctuación de §4.2 y el costo de las medias en el borde de la ventana. Los saltos interiores definen una función no decreciente y se pueden retirar en la diferencia en ese orden, cualquiera sea su cantidad o tamaño. Se usa (OscilacionCentros) para el resto.

Al desarrollar el supremo de $l$ filas, un término se obtiene entrando en la primera en $w$, tomando marcas a tiempos intermedios hasta llegar a la última en tiempo $\le s$, y terminando en $s$. Los $l$ unos y los conteos en los intervalos consecutivos suman a lo sumo
$$
       (s-w)+l+6lD+2l\epsilon(|s|^\nu+(s-w)^\nu),
$$
pues cada tiempo $u$ entre $w$ y $s$ verifica $|u|^\nu\le |s|^\nu+(s-w)^\nu$. Al sumar con (RectasTandem) y restar $X_j(s)$, el término en la duración queda acotado por el supremo sobre $x\ge0$ de
$$
                 -(v-1)x+(C_5+2+2k\epsilon)x^\nu .
$$
Es finito y uniforme en $k$ por $\nu<1$ y la elección de $\epsilon$. Esto prueba (CompararTandem).

### 5.3. Verificación del ganador simultáneo

En la trayectoria cero toda fila $1\le l\le k$ en $1/2$ tiene altura entre $X(1/2)$ y $X(1/2)+C_4kD+4(k+1)\epsilon$. Para la cota inferior seguimos la lista de marcas ordenadas, empezando después de que $X$ cobró todas sus marcas del intervalo central. Análogamente en las otras trayectorias, en $-1/2$ la altura en toda fila es al menos $B_j(-1/2)$. Dentro de $[0,1]$ la primera fila escogida es no decreciente hasta $1/2$ y constante desde allí, y la otra leída en sentido inverso es constante hasta $1/2$ y no creciente después. Esto incluye la fila cero por §4.

Para $|u|\le D$ fuera de $[0,1]$ el premio de las entradas perdía al menos $n-2C_1D$ respecto de $1/2$. El error adicional de las dos cotas (CompararTandem) se absorbe tomando $C_2$ suficientemente grande en $n=\lceil C_2 kD\rceil$. Para $D\le|u|\le R_k$ la pérdida anterior se estima como en §4.2. Además de $2C_4kD$, el costo total de las fluctuaciones ahora es a lo sumo $(8k+12)\epsilon |u|^\nu$, todavía menor que $a_k |u|^\nu/2$. Se obtiene el ganador deseado en todos los casos. Las elecciones adicionales de $C_2,D_k$ se hicieron antes de fijar $R_k$, y el costo de los relojes adicionales tiene logaritmo de módulo $O(k^2\log(2+k))$. Queda probado (TandemMascaras).

## 6. Por qué no es un punto fijo de la cola

Hay una prueba observable que separa la ley de $X$ de la de $U_N X$. En el reloj de la propia corriente pidamos ausencia de marcas en $(-T,0]$ y observemos si la primera posterior a cero tiene tamaño uno. Para $X$, condicionalmente en el silencio, la probabilidad de tamaño uno queda uniformemente separada de cero. En efecto el próximo reloj es el de $Z$ con probabilidad $1-\lambda$ y allí la probabilidad de tamaño uno está minorada por una constante positiva, cualesquiera sean los centros.

Para $U_N X$, el silencio es exactamente el del reloj independiente $N$. Dado ese silencio, $U_N X$ conserva en cero su altura de $-T$. La ley de $X(-T)-U_N X(-T)$ es fija y ajustada por estacionariedad de los incrementos, y la del incremento $X(0)-X(-T)$ corresponde a la duración $T$, de media $vT$ con fluctuaciones $o(T)$ por (MarginalMascaras). Ambas leyes se conservan al imponer el silencio por independencia de los relojes de $N$ en $(-T,0]$ respecto de la entrada y los relojes previos. Por tanto $X(0)-U_N X(0)$ tiende a infinito en probabilidad bajo ese condicionamiento. En la primera marca posterior la entrada es aún mayor o igual que en cero. Por (Cola) el tamaño de ese salto es uno más la parte positiva de la diferencia entre la entrada y la salida inmediatamente antes de la marca. La probabilidad de tamaño uno tiende a cero.

En el ejemplo el centro gana contra muchas máscaras porque la corriente común presenta un máximo de su parte centrada en una ubicación aleatoria. Cada prueba puede tener muy pocos competidores y a la vez compartir esa ubicación. (MomentosCandidatos) sigue siendo válido para la entrada incluso después de condicionar en los centros y en la componente entera $Z$ de la corriente común, que quedan absorbidas en la prima independiente de $A$. La validez de (Cola) en un tramo finito de filas por sí sola tampoco elimina la coincidencia. Para emplear este método en OSBD faltaría aprovechar la invariancia de la ley a través del tándem u otra propiedad del equilibrio completo.


## 7. Transferencia de los momentos al atravesar cualquier tándem fijo

**Lema.** En el ejemplo de §§1–5 se cumple (MomentosCandidatos) también para cada $Y_{j,m}$ a longitud $m\ge1$ fija, con los mismos exponentes y constantes que pueden depender de $m$. La ley es ordinaria. Como en la entrada, se permite condicionar en la lista y la prima cuando son independientes de la salida. El control en $m$ no se afirma uniforme.

Escribimos $Y=Y_{0,m}$, $N_1,\ldots,N_m$ para los relojes y $X$ para la entrada. En este apartado los conteos de celdas casi ganadoras se denotan por $C_d^Y(h)$ y $C_d^X(h)$ para evitar confundirlos con los relojes. Basta una lista finita no vacía $S$ de tiempos objetivo con primas deterministas $w$ y se escribe
$$
 M_Y=\max_{y\in S}(Y(y)+w(y)).
$$
Un camino a $y$ entra en las filas sucesivas en las marcas $s=s_1<\cdots<s_m\le y$. Su premio es
$$
          X(s)+m+\sum_{l=1}^m N_l(s_l,s_{l+1}],\qquad s_{m+1}=y.
$$
En particular los incrementos de los relojes cobrados por permanecer en una fila usan intervalos disjuntos en tiempo. El supremo es un máximo por §5. Dado $N_1,\ldots,N_m$, agrupamos las opciones de todos los $y$ por su marca inicial $s$, dando a $X(s)$ la mejor de las primas más los premios de camino desde esa marca. La nueva lista es numerable, independiente de $X$ junto con sus primas y tiene máximo alcanzado. Siempre que $y$ tenga costo $\le h$ respecto de $M_Y$, toda marca inicial de un óptimo para $y$ tiene costo $\le h$ respecto del concurso en $X$. En lo sucesivo $C_d^X(h)$ se refiere a esta lista aleatoria. Disponemos de (MomentosCandidatos) y de (SeparadosUniformes) de [competencia_uniforme.md](competencia_uniforme.md) §7 condicionalmente en los relojes, por §3 y la misma deducción que allí.

### 7.1. Costo de una permanencia larga en una celda candidata

Para la celda $[i,i+1)$ escribimos $A_i(h)$ si contiene un candidato de costo $\le h$ para $Y$. Sea $B_i(h,T)$ la exigencia adicional de que para alguno de esos candidatos $y$ haya un óptimo con $T\le y-s\le2T$. Para $T$ suficientemente grande y constantes fijas según $m$ y la ley de la entrada probaremos
$$
 \mathbb P(B_i(h,T))
    \le C\sum_{a\ge0} e^{-c2^a T}
                         \mathbb P(A_i(h+C2^a T)).
\tag{ColaEnCandidata}
$$
La constante $c$ aquí es positiva y no representa la velocidad característica. La comparación con la probabilidad de ser candidata permite sumar aun con una lista de diámetro arbitrario.

Por la elección de $\lambda$ y los pesos de §3, **sólo la componente $Z$** tiene tasa media de masa condicional en sus centros acotada inferiormente por $1+\gamma$ para cierto $\gamma>0$. Tomemos $\theta,\delta>0$ fijos pequeños tales que
$$
                (1+\gamma)\theta+(m+1)\delta<\gamma/2.
$$
En todos los intervalos $(a,b]$ de extremos enteros de $[i-2T-3,i+3]$ pedimos
$$
 N_l(a,b]\le b-a+\delta T\quad(1\le l\le m),\qquad
 Z(b)-Z(a)\ge(1+\gamma)(b-a)-\delta T.
\tag{RangosLocales}
$$
Se entienden celdas unitarias de origen cero para la notación, pudiendo trasladar los extremos de prueba con cualquier origen fijo. En cualquier subintervalo de $[i-2T,i+1]$ estas cotas siguen valiendo con un error aditivo fijo por redondeo exterior para $N_l$ e interior para $Z$.

Si hay éxito de (RangosLocales), el camino de $B_i(h,T)$ tiene premio a lo sumo
$$
                          X(s)+(y-s)+m(\delta T+3).
$$
De haber una cadena de entradas en las $m$ filas dentro de $[y-\theta T,y]$, comenzando en $s'$, se podría obtener al menos $X(s')$. Por monotonía de $A$ en la entrada $X$, esto es como mínimo
$$
            X(s)+(1+\gamma)(y-s-\theta T)-\delta T-2(1+\gamma),
$$
estrictamente mayor para $T$ grande. Por lo tanto en el éxito de (RangosLocales) falta esa cadena.

### 7.2. Exceso en un reloj o defecto en la entrada

Primero cobramos cada fallo de (RangosLocales) en presencia de $B_i(h,T)$. El número de pruebas es $O_m((1+T)^2)$ y se absorberá en los exponentes.

**Exceso.** Sea $n=N_l(a,b]>b-a+\delta T$. Separamos por $2^j\delta T\le n<2^{j+1}\delta T$, $j\ge0$. Se tiene $n\ge(1+\delta_1)(b-a)$ para cierto $\delta_1>0$ fijo, pues $b-a\le 3T$ para $T$ grande. Adelgazamos únicamente ese reloj en ese intervalo, conservando cada marca con probabilidad $1-\rho$ para $\rho>0$ pequeño fijo. Dada la configuración original elegimos un testigo de $B_i(h,T)$ y su camino. Con probabilidad al menos $1/2$, para $T$ grande, se conserva la marca de entrada en esa fila si está en el intervalo, y el conteo restante $n'$ es al menos $(1-2\rho)n$. Se usa la cola binomial y una unión con el único riesgo de perder la entrada.

En este evento el premio del camino se pierde a lo sumo en $n$ y ningún máximo aumenta, por lo que en el nuevo ambiente ocurre $A_i(h+2^{j+1}\delta T)$. La densidad de la ley adelgazada respecto de la ordinaria vale
$$
              \exp\{\rho(b-a)\}(1-\rho)^{n'}\le e^{-c_1 2^j T}
$$
sobre los conteos resultantes. En efecto allí $n'\ge(1-2\rho)\max\{2^j\delta T,(1+\delta_1)(b-a)\}$ y se elige $(1-2\rho)(1+\delta_1)>1$. Tras la comparación de leyes obtenemos el sumando de (ColaEnCandidata). La marca que se protege fue elegida en el ambiente original, sin condicionar la ley marginal del adelgazamiento.

**Defecto.** En el fallo de la segunda desigualdad de (RangosLocales), los saltos de $Z$ en ese intervalo suman a lo sumo $C T$. El fallo cuesta $\le C e^{-c_2T}$ condicionalmente en todos los centros, por la cota de transformada de §3 y la cota inferior de la media condicional. Reemplazamos únicamente el Poisson marcado de $Z$ en ese intervalo por uno fresco con las mismas probabilidades condicionales de tamaños. Con probabilidad al menos $1/2$ también la suma fresca queda acotada por $C'T$. En ese caso cada valor de $X$ cambia en a lo sumo $C''T$ aun si se vuelve a anclar en cero. La misma cota sirve en toda la salida por la fórmula de caminos. Entonces en la nueva configuración ocurre $A_i(h+2C''T)$. Dadas las demás variables y los centros, la prueba fresca ignora por completo el fallo anterior, y su ley sin restringir el conteo es la ordinaria condicional. Multiplicando por la cota uniforme de fallo e integrando se obtiene el costo de (ColaEnCandidata) para $a=0$.

### 7.3. Llenar un intervalo vacío

Queda el caso de éxito en (RangosLocales) y ausencia de cadena desde $y-\theta T$. Desde $t_{m+1}=y$ elegimos hacia atrás $t_l$ última marca de la fila $l$ hasta $t_{l+1}$. Se tiene $t_1<y-\theta T$, y para el camino de $B_i(h,T)$ se cumple $s_l\le t_l$ en toda fila. En particular algún intervalo $(t_l,t_{l+1})$ de longitud al menos $\theta T/m$ no tiene marcas del reloj $N_l$. Contiene entonces un intervalo $J$ de extremos enteros, largo al menos $\theta T/(2m)$, con clausura estrictamente interior. Hay $O_m((1+T)^2)$ elecciones deterministas del par $(l,J)$ sobre las que podemos unir.

**Afirmación de comparación.** Al agregar cualquier cantidad finita de marcas en $J$ de esa fila, sin simultaneidades, la salida nueva $Y'$ cumple
$$
       Y'(z)-Y(z)\le Y'(y)-Y(y)+C_m T
                         \qquad(z\in S).
\tag{LlenarHueco}
$$
Para verlo basta que un camino ganador nuevo a $z$ cobre marcas agregadas. Tomemos la última de ellas, de tiempo $r\in J$, y su valor acumulado $U$ en la fila $l$ hasta esa marca incluida. Desde allí se puede llegar a $y$ con las marcas $t_{l+1},\ldots,t_m$, de modo que $U\le Y'(y)$. Además $Y(y)\le X(s)+C_m T$ por (RangosLocales) y el premio del testigo. El viejo camino a $y$ ingresaba en la fila $l$ a tiempo $s_l\le t_l<r$. Puede permanecer allí hasta $r$, conservando al menos $X(s)$, y tomar la cola del nuevo óptimo a $z$ después de $r$, que no cobra ninguna otra marca agregada. Esta cola es admisible en el ambiente original incluso si $z<y$. Se obtiene
$$
          Y'(z)-Y(z)\le U-X(s)\le Y'(y)-Y(y)+C_m T .
$$
Si el nuevo camino no cobra marcas agregadas no hay aumento en $z$. Esto prueba (LlenarHueco).

Por consiguiente al llenar $J$ el mismo $y$ sigue a costo $\le h+C_m T$ del máximo de la lista, con las mismas primas. Para el intervalo fijo exigimos sólo que esté vacío en el ambiente original y lo llenamos con un Poisson fresco de tasa uno. La inclusión probada permite retirar el resto de las condiciones originales. Al integrar en los datos exteriores se paga
$$
                 e^{-|J|}\mathbb P(A_i(h+C_m T)).
$$
Más explícitamente, se reemplaza todo el intervalo aunque no esté vacío. La configuración después del reemplazo es independiente del evento de vacío y con ley ordinaria. Se usó la inclusión sólo en el evento original. La unión sobre los pares $(l,J)$ y los costos de §7.2 prueban (ColaEnCandidata).

### 7.4. Sumar en las celdas

Sea $\alpha<\alpha'<\sigma$. Para listas de hasta $n$ puntos sea $K_n$ el supremo de $\mathbb E C_1^Y(h)/(1+h)^{1/\alpha'}$ sobre ellas, sobre las primas deterministas, los orígenes de malla y $h\ge0$. Es finito pues $K_n\le n$. Si $B(h,T)$ cuenta las celdas de $B_i(h,T)$, al sumar (ColaEnCandidata) se obtiene
$$
           \mathbb E B(h,T)\le C e^{-c_3T}K_n(1+h)^{1/\alpha'}
$$
con $c_3>0$, absorbiendo el costo polinómico de las nuevas tolerancias. Los candidatos con $y-s\le T_0$ tocan a lo sumo $(T_0+3)C_1^X(h)$ celdas, por la comparación de listas a la entrada. Los demás se cuentan con $B(h,2^jT_0)$, $j\ge0$. Eligiendo $T_0$ grande fijo, dividiendo por $(1+h)^{1/\alpha'}$ y tomando el supremo queda
$$
                          K_n\le C_{T_0}+\tfrac12 K_n .
$$
Aquí se usó el primer momento en la entrada, uniforme en la lista condicional. Se deduce la cota uniforme en $n$.

Para todo $q\ge1$ fijo se tiene ahora
$$
           \|B(h,T)\|_q\le C_{q,\alpha,\alpha'} e^{-c_q T}(1+h)^{1/\alpha}.
\tag{MomentoCola}
$$
En efecto determinísticamente $B(h,T)\le(2T+3)C_1^X(h)$ y por tanto tiene a cualquier orden fijo $b>q$ norma $\le C_b(2T+3)(1+h)^{1/\alpha'}$. La probabilidad de $B(h,T)>0$ se acota por la cota de primera media anterior con $K_n$ ya acotada. Aplicando Hölder se obtiene el exponente $(1+1/q-1/b)/\alpha'$ en $1+h$ y una exponencial en $T$. Elegimos $b$ suficientemente próximo a $q$ para que ese exponente no exceda $1/\alpha$. Se usa (MomentosCandidatos) al entero superior para acotar la norma de orden $b$ de la entrada. La suma diádica como para el primer momento da la cota a orden $q$ de $C_1^Y(h)$ con potencia $1/\alpha$ en la norma.

Finalmente tomemos $h\le d^\alpha$ con $d$ grande. Los candidatos cuyos óptimos tienen $y-s\le d$ tocan a lo sumo $2C_d^X(h)$ celdas usando la misma malla. Los de edad mayor tocan a lo sumo $2\sum_{j\ge0}B(h,2^jd)$ de ellas, porque cada celda unitaria toca a lo sumo dos de longitud $d$. Por (MomentoCola) la norma de este último sumando es exponencialmente pequeña en $d$ para todo orden fijo y el primero tiene momentos acotados por las estimaciones de entrada. Si $C_d^Y(h)>100\ell$ y no hay candidatos de edad mayor que $d$, elegimos $\ell+1$ celdas ocupadas cuyos índices difieren al menos en cuatro. Los orígenes elegidos están entonces separados por al menos $d$. Por (SeparadosUniformes) a exponente $\alpha'$ la probabilidad de tal suceso se acota por
$$
                C_\ell ((1+h)d^{-\alpha'})^\ell .
$$
La excepción de las edades largas tiene probabilidad exponencialmente pequeña. Hölder con un momento suficientemente alto del conteo a escala $d$ da
$$
 \mathbb E[(C_d^Y(h))^\ell\mathbf1_{\{C_d^Y(h)>100\ell\}}]
                  \le C_{\ell,\alpha}((1+h)d^{-\alpha})^\ell ,
$$
pues se puede escoger el exponente $a$ del momento para que $\alpha'(1-1/a)>\alpha$. Los $d$ acotados se tratan por subdivisión. Así se concluyen las tres cotas de (MomentosCandidatos), con el paso a intervalos o listas numerables con máximo alcanzado como en [competencia_uniforme.md](competencia_uniforme.md) §5. La construcción cubre a la vez todos los largos fijos del tándem, con un costo que depende del largo.

