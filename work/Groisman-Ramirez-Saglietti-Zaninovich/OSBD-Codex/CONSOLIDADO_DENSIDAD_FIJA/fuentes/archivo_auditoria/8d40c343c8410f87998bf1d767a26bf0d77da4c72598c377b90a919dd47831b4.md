# Del equilibrio a la compacidad del campo

## Dos estimaciones suficientes

Damos una ruta que se apoya en los incrementos del equilibrio. En este capítulo sólo se usan (CU), la representación por caminos de OSBD, la ley ordinaria de equilibrio independiente de los relojes futuros y las dos estimaciones siguientes, para todo $p\ge1$. Si $c_z=v'(z)$ y $h^z$ se inicia en $\mu_z$, se supone
$$
 \begin{aligned}
 \|h^z_j(s)-h^z_i(s)+z(j-i)\|_p &\le C_p\sqrt{|j-i|},\\
 \|h^z_{i+m}(s+w)-h^z_i(s)+zm-wv(z)\|_p
                  &\le C_p(1+w)^{1/3},\quad m=\lfloor c_z w\rfloor .
 \end{aligned}
 \tag{Momentos-E}
$$
Aquí $s$ es un tiempo determinista, $w\ge0$, $i,j$ son filas deterministas y la pendiente $z$ pertenece a una ampliación compacta interior del compacto de trabajo. Tomamos $K\Subset K_1\Subset K_2$ en el intervalo interior, con las cotas uniformes en $K_2$. Las comparaciones para $r\in K$ usan pendientes en $K_1$, y para localizar orígenes en $K_1$ se usan auxiliares de $K_2$. Se admiten traslaciones del ancla. Los dos perfiles al restarse pertenecen a la misma evolución. Toda la argumentación admite parámetros deterministas variables en esos compactos.

Escribamos $r$ para la pendiente principal, $c=v'(r)$, $B=T^{1/3}$ y $R=T^{2/3}$. Para $a<b$ físicos denotemos
$$
 \mathcal H_r(i,a;j,b)=H_{a,b}(i,j)+r(j-i)-(b-a)v(r).
$$
Usaremos $\mathcal H_r^{\rm fin}$ con $H^+$ en el mismo centrado para momentos de una pareja y para interpolar. En concatenaciones y cotas superiores de trayectorias usamos siempre $\mathcal H_r$, que vale $-\infty$ sin acceso. Las estimaciones de compacidad se prueban en unidades $B,R$. Multiplicar estas unidades por factores acotados y separados de cero conserva los controles sobre compactos.

## Un mayorante simultáneo de los premios

Sea $[0,T]$ una losa determinista, por traslación, con $T\ge1$. Medimos $x=(i-ca)/R$, $y=(j-cb)/R$ y $\delta=(1+b-a)/T$. Para cualquier $A>0$ fijo y $\xi=1/20$ hay una variable $Z_T\ge1$ de los relojes, con momentos uniformes de todo orden, tal que simultáneamente para $0\le a<b\le T$ y todas las filas,
$$
 \frac{\mathcal H_r(i,a;j,b)}{B}
 \le Z_T\,\delta^{1/4}(1+|y|)^\xi-A\delta^{-1/3}|x-y|.
 \tag{Tramo}
$$
Cabe reemplazar $y$ por $x$ en el peso. Se puede trasladar el eje espacial por cualquier desplazamiento determinista fijo en las coordenadas físicas. Las constantes son independientes de tal desplazamiento. La simultaneidad se refiere a cada elección de ese eje. Daremos la prueba a partir de (Momentos-E).

**Oscilación en una caja.** Para escala $s\ge1$ pongamos $B_s=s^{1/3}$ y $R_s=s^{2/3}$. Usemos la altura corregida $Y_z(i,w)=h_i^z(w)+zi-wv(z)$ en un equilibrio. Por (Momentos-E) y la triangular, para $w_2\ge w_1$,
$$
 \|Y_z(j,w_2)-Y_z(i,w_1)\|_p
 \le C_p\{(1+w_2-w_1)^{1/3}
            +\sqrt{1+|j-i-c_z(w_2-w_1)|}\}.
 \tag{Dos-puntos}
$$
En un bloque temporal de longitud $2s$ y una caja $i-cw\in[dR_s,(d+1)R_s]$ con $d$ entero, si $|c_z-c|\le C/B_s$, el supremo de las diferencias en módulo dentro de la caja tiene norma $p$ a lo sumo $C_p B_s$.

En efecto, parametricemos por tiempo dividido por $s$ desde el comienzo del bloque y por $(i-cw)/R_s-d$, tomando pisos para representar las filas. En las mallas diádicas del rectángulo $[0,2]\times[0,1]$, hasta paso comparable con $s^{-1}$, una arista de paso $\eta$ cuesta $C_p B_s\eta^{1/3}$ por (Dos-puntos). Se usó que el desajuste de filas es $O(1+\eta R_s)$, y que $B_s\eta^{1/3}$ está separado de cero. Hay $O(\eta^{-2})$ aristas, luego los máximos se suman en norma $p$ si $p>6$. Cada vértice se enlaza con el nivel anterior en un número acotado de aristas. En la última malla quedan diferencias de tiempo y de fila acotadas. En cada rectángulo se toman las filas posibles, en número acotado, y en cada una se acota la altura intermedia por las de los tiempos extremos por monotonía de $h_i^z$ en el tiempo. El centrado añade un costo acotado. Comparar ambas con un vértice por (Dos-puntos) y unir sobre $O(s^2)$ rectángulos cuesta $C_p s^{2/p}\le C_p B_s$ para $p>6$. Aumentar $p$ cubre cualquier orden. El argumento incluye límites laterales en los tiempos de marcas.

**Dos cajas separadas.** En un bloque de longitud $2s$, para $d,e$ enteros, consideremos cualquier par en las cajas $d,e$ al inicio y al final de su tramo, con tiempos arbitrarios en el bloque. La variación $Y_z(j,b)-Y_z(i,a)$ tiene supremo en módulo de norma $p$ a lo sumo $C_p B_s\sqrt{1+|e-d|}$. En efecto, se unen las dos cajas en el tiempo inicial del bloque mediante una diferencia espacial entre sus filas de referencia, y se usa dos veces la oscilación precedente. Los redondeos modifican el número de filas en una cantidad acotada. La representación variacional da, para toda pareja,
$$
 \begin{aligned}
 \mathcal H_r(i,a;j,b)
 &\le Y_z(j,b)-Y_z(i,a)\\
 &\quad+(b-a)[v(z)-v(r)-(z-r)c]-(z-r)[j-i-c(b-a)] .
 \end{aligned}
 \tag{Dominar}
$$
Elijamos $z=r+\operatorname{sgn}(e-d)K_0/B_s$, con $K_0>0$ fijo que luego haremos grande. Para $s\ge s_0(K_0)$ esta pendiente pertenece a la ampliación y satisface el requisito de la caja. Por (CU) el último renglón dividido por $B_s$ es a lo sumo $C(K_0)-K_0|e-d|$.

Sea $U_{de}$ el supremo de $\mathcal H_r/B_s$ para esos tramos. Para cada $e$,
$$
 \left\|\left(\sup_d\{U_{de}+(K_0/2)|e-d|\}\right)_+\right\|_p\le C_p,
 \tag{Cajas}
$$
y lo mismo intercambiando el índice fijo. En efecto, a nivel $l\ge 2C(K_0)+1$ la probabilidad se acota por
$$
 C_m\sum_d\frac{(1+|e-d|)^{m/2}}{(l+|e-d|)^m}
 \le C'_m l^{1-m/2}\qquad(m>2).
$$
Basta elegir $m>2p+2$. Para $1\le s<s_0$ usamos que cualquier camino con destino determinado en la caja puede prolongarse verticalmente a ambos extremos del bloque. El inicio y el final de tal prolongación conservan sus filas y el costo en el centrado es acotado. Hay un número acotado de filas finales posibles. Desde una de ellas, hacia atrás, la probabilidad de una lista de al menos $n$ cobros se acota por $2^n(2s_0)^n/n!$ por las opciones de paso y los momentos factoriales. El avance no excede los cobros y $|d-e|$ es a lo sumo una constante más ese avance. Si se fija la caja inicial se cuentan listas hacia adelante, con dos opciones de fila por marca cobrada. Esto da (Cajas) a cualquier descuento también en los bloques cortos. Todos los supremos crudos son funciones de los relojes. Los equilibrios auxiliares sólo se emplean para estimar probabilidades. Para la medibilidad se pueden usar truncaciones de filas y listas finitas de marcas, con los valores laterales y los bordes deterministas de las cajas.

**Reunión de escalas.** Usemos $s=2^{-m}T$ hasta la última escala en $[1,2)$ y bloques solapados de longitud $2s$ que empiezan cada $s$. Se pueden extender los relojes si hace falta en los extremos. Hay $O(2^m)$ bloques. El supremo de las variables positivas de (Cajas) divididas por $2^{m/100}(1+|e|)^\xi$, también para la versión con índice inicial fijo, tiene momentos uniformes de todo orden. Se suman las potencias de orden mayor que 100 sobre bloques, niveles e índices fijos. Para un tramo de duración $b-a$ elegimos la menor escala disponible con $s\ge b-a$, de modo que cabe en un bloque y $s/T\asymp\delta$. Se tiene
$$
 1+|e|\le C(T/s)^{2/3}(1+|y|),\qquad
 |d-e|\ge (T/s)^{2/3}|x-y|-1 .
$$
Al pasar de $B_s$ a $B$, el término positivo lleva la potencia $1/3-1/100-2\xi/3>1/4$ de $s/T$ y el descuento la potencia $-1/3$. El redondeo cuesta $O(K_0 B_s/B)$. Elegir $K_0$ según $A$ da (Tramo). Las versiones para un intervalo temporal de longitud constante por $T$ valen cambiando las constantes. En un marco trasladado en tiempo se traslada el eje espacial correspondientemente.

Para una trayectoria que termina en $y$, sea $D$ la oscilación de su coordenada transversal normalizada en el tramo. Cortando en un punto de distancia a $y$ al menos $D/2$ o en una sucesión que alcanza ese límite, aplicamos (Tramo) a las dos partes. En el sufijo se gana al menos $(A/2)\delta^{-1/3}D$. Los términos positivos cuestan a lo sumo $2Z_T\delta^{1/4}(1+|y|+D)^\xi$. Absorber el término en $D^\xi$ con la mitad del descuento deja, aumentando el control por un polinomio y eligiendo inicialmente el descuento mayor,
$$
 \frac{H(\pi)+r\Delta i-(b-a)v(r)}{B}
 \le Z_T\delta^{1/4}(1+|y|)^\xi-A\delta^{-1/3}D .
 \tag{Trayectoria}
$$
Si el punto elegido es un extremo se usa directamente el tramo entero. Se admiten límites de cortes interiores para el valor anterior a una marca. La versión con peso en el inicio se obtiene cortando desde ese extremo.

## Orígenes, cruces y piso de los puentes

Consideremos un destino $j$ a tiempo $T$ en un equilibrio de pendiente $r$. Sea $i_0=j-\lfloor cT\rfloor$ y anclemos al comienzo en $i_0$. Por (Momentos-E) tiene momentos uniformes de todo orden el máximo
$$
 \max_i\left\{
       \frac{h_i(0)-h_{i_0}(0)+r(i-i_0)}B+
       \frac{\mathcal H_r(i,0;j,T)}B
       \right\}.
$$
El primer sumando está en módulo acotado simultáneamente por $Z(1+|i-i_0|/R)^{3/4}$ con $Z$ de todos los momentos uniformes. Se usa el máximo espacial en radios $2^m R$, de norma $p$ a lo sumo $C_p2^{m/2}B$ por encadenamiento diádico de la primera cota de (Momentos-E), y se suma con pesos $2^{-3m/4}$. Para el segundo sumando se aplica (Tramo) en el eje que termina en $j$. Así todos los orígenes óptimos $I$ satisfacen
$$
       \left\|\sup_I |I-i_0|/R\right\|_p\le C_p .
 \tag{Origen-E}
$$
En efecto la pérdida lineal domina la potencia $3/4$ fuera de un radio polinómico en los controles y en el módulo del valor del máximo. Esta prueba no condiciona en qué origen gana.

Probaremos, para todo $D$ fijo y $|i|\le DR,\ |j-cT|\le DR$,
$$
 \left\|\max_{i,j}|\mathcal H_r^{\rm fin}(i,0;j,T)|\right\|_p\le C_{D,p} B .
 \tag{Puente-E}
$$
Se admiten traslaciones comunes de las ventanas. El exceso se controla con (Tramo) en acceso. En estas ventanas la probabilidad de un fallo de acceso es exponencialmente pequeña, por el cono de Poisson y unión. En tal fallo el valor con piso, una vez centrado, cuesta a lo sumo $C_D T$.

Fijemos $a_0(D)\le a\le \epsilon B$, con $\epsilon$ pequeño para no salir de la ampliación interior, y $z_\pm=r\pm a/B$. Por (CU),
$$
       k aR\le |c_{z_\pm}-c|T\le C aR .
$$
A pendiente $z_-$ tomamos, para todas las salidas $j$ de la ventana, caminos de equilibrio con origen óptimo mínimo $i'(j)$. Estos orígenes son crecientes en sentido amplio. Si estuvieran invertidos en dos salidas, los caminos se encontrarían por pasos unitarios y ausencia de marcas simultáneas. Intercambiar las ramas desde el encuentro conserva la suma de los premios con la entrada. La optimalidad fuerza optimalidad de las dos nuevas opciones, en contradicción con la elección mínima en la menor salida. Por (Origen-E) en las dos salidas extremas, salvo probabilidad $C_{D,q}a^{-q}$ para cada $q>0$, todos los orígenes están entre $k'aR$ y $C'aR$ y estrictamente a la derecha de la ventana inicial. Todos esos caminos tienen premio centrado a $r$ al menos $-C_D a^2 B$, con el mismo tipo de excepción. En efecto, al precio $z_-$ se restan las alturas corregidas de entrada a las de salida. El tránsito de referencia tiene normas de orden $B$ y los dos máximos espaciales a radio $C aR$ de orden $\sqrt a B$. Al volver a $r$ se paga a lo sumo $C a^2 B$ por la variación de tangente y los desplazamientos.

Para cada $i$ de la ventana inicial hagamos la construcción a precio $z_+$ en los relojes reflejados en tiempo y con filas negadas, hacia la salida $-i$. Sus orígenes son $-cT-[k'aR,C'aR]$ ajustando constantes. Al reflejar de vuelta las listas de marcas cobradas, en orden temporal inverso y negando índices, obtenemos caminos de $i$ a filas $j'(i)$ a la derecha de la ventana final, a distancia $O_D(aR)$ de su centro. En efecto, una lista desde $l$ hacia $-i$ comienza con una marca de $l$ o $l+1$ y termina en $-i$. Es no vacía en este evento. Su reflejo parte de una marca de $i$ y termina en $-l$ o $-l-1$. Se completan los cobros verticales. El precio cambia desfavorablemente a lo sumo en $|r|$ y se conserva el piso anterior aumentando la constante.

Para cada $i,j$, las trayectorias $i\to j'(i)$ e $i'(j)\to j$ se cruzan, de modo que
$$
 \mathcal H_r(i,0;j,T)
 \ge -2 C_D a^2 B-\mathcal H_r(i'(j),0;j'(i),T).
$$
La última cantidad que se resta está acotada por $C_D a^2 B$ salvo probabilidad $C_{D,q}a^{-q}$ por (Tramo), simultáneamente, ya que ambos extremos transversales están en radio $C_D a$. Esto da el piso con cola arbitraria hasta $a=\epsilon B$. Para pérdidas mayores se usa el tope determinista $C_D T$ para la parte negativa con piso y la probabilidad de fallo en $a=\epsilon B$ a orden arbitrario. Integrando la cola se obtiene (Puente-E). Los tiempos acotados se incluyen mediante la cuenta de palabras y el piso.

## Dos semiejes desde un único destino

Trabajemos en un compacto de coordenadas $x,s,y,t$ con $s<t$. Las filas son $i=\lfloor cTs+Rx\rfloor$, $j=\lfloor cTt+Ry\rfloor$. Denotemos por $F_T(x,s;y,t)$ el valor de $\mathcal H_r^{\rm fin}(i,Ts;j,Tt)/B$. Sus normas de todo orden son acotadas por (Puente-E), pues la duración es comparable con $T$. Tomemos
$$
              T^{-1/10}\le\delta\le\delta_0,\qquad
              z_\pm=r\pm a/B,\qquad a=\delta^{-1/3}
$$
con $\delta_0$ suficientemente pequeño para el compacto. Elegimos estas dos pendientes en la ampliación y dos equilibrios que evolucionan con los mismos relojes de la losa. Por (Origen-E) hacia $j$ al tiempo $Tt$, con error de probabilidad $\le C_q\delta^q$ para todo $q$, un origen de equilibrio al tiempo $Ts$ de pendiente $z_-$ está estrictamente a la derecha de $i$, y uno de pendiente $z_+$ estrictamente a la izquierda. En efecto el desplazamiento de sus centros tiene orden $aR$, con signo dado por (CU), mientras el desfase de $i$ desde la característica de $j$ a pendiente $r$ es $O(R)$. Basta usar en (Origen-E) momentos de orden superior a $3q$. Incluimos en la excepción la falta de acceso de $i$ a $j$.

En este único evento bueno, para toda fila $k$,
$$
 H_{Ts,Tt}(i,k)-H_{Ts,Tt}(i,j)
 \le h^z_k(Tt)-h^z_j(Tt),
 \qquad
 z=\begin{cases}z_-,& k\ge j,\\ z_+,& k<j.\end{cases}
 \tag{Semiejes}
$$
Si $k$ es accesible, el camino de semilla hacia $k$ y el de equilibrio hacia $j$ se encuentran. Intercambiando los finales se obtiene la cota. En falta de acceso de $k$ el lado izquierdo es $-\infty$. La comparación en todos los destinos cuesta sólo dos orígenes de equilibrio.

**Variación del destino.** Si $|k-j|\le C(1+\delta R)$ aplicamos (Semiejes) primero hacia $j$ y luego hacia $k$ para la desigualdad inversa. La cota de la variación corregida, en norma $p$ sobre el éxito, dividida por $B$, es
$$
 C_p\left(\frac{\sqrt{1+\delta R}}B+
                   \frac{a(1+\delta R)}{B^2}\right)\le C'_p\delta^{1/2}.
$$
Usamos (Momentos-E), sin condicionar en el evento. En el fallo aplicamos Hölder con las normas de orden $2p$ de ambos campos con piso y el costo de fallo de cualquier orden. Esto da la misma estimación sin restricción.

**Extensión del tiempo final.** Sea $t'=t+\delta$ y $j'$ a distancia acotada de $j+cT\delta$. Por concatenación desde $j$, el incremento inferior, después del centrado, se controla con el puente de duración $T\delta$ por (Puente-E), de norma $C_p\delta^{1/3}$ en unidades de $B$. Se incluyen en la excepción los fallos de acceso de ambos puentes y del par total. Para el mayorante, al cortar un óptimo largo en $Tt$ y aplicar (Semiejes) a su fila de corte, se obtiene
$$
 H_{Ts,Tt'}(i,j')-H_{Ts,Tt}(i,j)
 \le\max_{z=z_\pm}\{h^z_{j'}(Tt')-h^z_j(Tt)\}.
 \tag{Extender}
$$
Para cada signo se usa la evolución completa del mismo equilibrio en la extensión, maximizando sobre todas las filas de corte. El desfase de la extensión respecto de $c_z$ es $O(1+a\delta R)$. La corrección determinista al volver a $r$ es $O(a^2\delta B+a/B)$ por (CU). Por (Dos-puntos), al dividir por $B$ la cota en norma es
$$
 C_p\big(\delta^{1/3}+B^{-1}+\sqrt{a\delta}
                         +a^2\delta+a/B^2\big)\le C'_p\delta^{1/3}.
$$
Nuevamente el fallo se absorbe por Hölder. En particular el control temporal usa las alturas estacionarias a dos tiempos sin estudiar la distribución condicional del corte ganador.

**Variación de la entrada.** Para tiempos deterministas se invierten las listas como antes. Si $j>i+1$, con primas para los relojes reflejados por $(l,u)\mapsto(-l,-u)$, vale
$$
 \begin{aligned}
 &\max\{H_{Ts,Tt}(i,j),H_{Ts,Tt}(i,j-1)\}\\
 &\hspace{15mm}=\max\{H'_{-Tt,-Ts}(-j,-i),H'_{-Tt,-Ts}(-j,-i-1)\}.
 \end{aligned}
 \tag{Reflejar}
$$
Ambos lados maximizan largos de listas que se corresponden por reflexión. En el lado izquierdo se inicia en $i$ o $i+1$, se termina en $j-1$ o $j$ y los pasos de fila son cero o uno. Al completar cobros el máximo es el mismo. Se puede usar el piso en ambos máximos. Por la estimación espacial de salida, cambiar el valor en una pareja por este máximo, con el centrado de la primera opción, cuesta $C_p\delta^{1/2}$ en las unidades de $F_T$, incluyendo $|r|/B$. Lo mismo ocurre en el ambiente reflejado. En cada primera opción los avances y duraciones coinciden tras la transformación. Se puede así aplicar a la entrada lo probado para la salida. Los redondeos cambian a lo sumo en dos unidades. Se requiere esta inversión únicamente para pares de tiempos deterministas.

## De la malla a tiempos reales

En consecuencia, dos vértices vecinos de la malla de paso $\delta$ en el compacto satisfacen
$$
 \|F_T(P)-F_T(P')\|_p
 \le C_p\begin{cases}
          \delta^{1/2},&\text{arista espacial},\\
          \delta^{1/3},&\text{arista temporal}.
         \end{cases}
 \tag{Malla-E}
$$
Se admiten pasos espaciales de longitud a lo sumo $C\delta$. Es suficiente que los vértices y las filas usadas estén en una pequeña ampliación del compacto, con duración macroscópica separada de cero.

Usamos mallas diádicas hasta paso $\delta_* \in [T^{-1/10},2T^{-1/10})$, interpolación multilineal al último nivel y valores cero en vértices fuera de $s<t$. Estos últimos no afectan al compacto para $T$ grande. Se puede interpolar directamente en las unidades espaciales y verticales del teorema, cambiando $R$ por $\tau R$ en las filas y $B$ por $\sigma B$ en el denominador. Para esta variante se exige además que los factores sean positivos y estén acotados junto con sus inversas, como se verificará en la aplicación. Bajo esa condición (Malla-E) sigue válida. Denotemos la interpolación por $\widetilde F_T$ en las unidades elegidas.

En el nivel $l$ hay $O(2^{4l})$ aristas en una caja fija. Su máximo absoluto de incrementos tiene norma $p$ a lo sumo $C_p 2^{-l(1/3-4/p)}$. Para $p>12$ se suma la serie. Enlazar cada vértice con uno del nivel previo por a lo sumo cuatro aristas de su nivel acota las diferencias con la interpolación de una malla más gruesa por un múltiplo de la cola de la serie. También se puede comparar en cada celda gruesa con sus dieciséis vértices y usar convexidad de la interpolación. Como las evaluaciones en una malla fija tienen normas uniformes, se deducen ajuste en la topología localmente uniforme y cotas uniformes de todo orden de los supremos sobre compactos. Basta cubrir el compacto por cajas pequeñas dentro de $s<t$ y usar mallas suficientemente finas para las comparaciones.

Para el control de los valores crudos sea $(x,s;y,t)$ en ese compacto. Encajemos el intervalo entre uno de malla interior y otro exterior, a distancias entre $\delta_*$ y $2\delta_*$ en cada extremo. Redondeemos las coordenadas espaciales al punto de malla más próximo. Cada conector tiene duración física comparable con $\delta_*T$ y desplazamiento a distancia $O(1+\delta_* R)$ del característico para **su** duración. En particular es una pareja de (Puente-E) en unidades de esa duración.

Con probabilidad tendiente a uno todos los conectores tienen acceso y premio centrado al menos $-C\delta_*^{1/4}B$. En efecto, acortamos por dentro a tiempos físicos enteros dejando las filas fijas. El costo del centrado y la perturbación adicional en el desplazamiento son acotados. Se conserva cualquier conexión al extender verticalmente. Hay $O(T^4)$ cuádruplas de filas y tiempos enteros en la región. El acceso falla en cada una de las pertinentes con probabilidad exponencialmente pequeña en $\delta_*T$. En acceso (Puente-E) y Markov a orden $p$ cuestan $C_p\delta_*^{p/12}$ por pareja. Basta $p>480$. También todas las parejas de la malla en la ampliación tienen acceso con probabilidad tendiente a uno por la misma unión, usando tiempos de malla deterministas.

En este evento concatenar el puente interior con sus conectores da acceso simultáneo y una cota inferior para el valor crudo. Concatenar el puente crudo con los conectores exteriores da la superior. Los errores centrados son aditivos y cuestan $O(\delta_*^{1/4})$ en las unidades del campo. Por el ajuste del módulo de las interpolaciones la diferencia uniforme en el compacto entre valor crudo y $\widetilde F_T$ tiende a cero en probabilidad. La misma afirmación para el premio con $-\infty$ se entiende incluyendo cualquier falta de acceso en el evento de fallo. El argumento da además una cota exponencial $C e^{-kT}$ para el fallo de acceso simultáneo en el compacto si se acortan directamente las parejas originales a tiempos físicos enteros, pues las duraciones son comparables con $T$ y las velocidades quedan en un compacto interior.

De hecho en esta malla, para el campo con piso y cada compacto interior $C$,
$$
   \left\|\sup_C|F_T-\widetilde F_T|\right\|_p\le C_{p,C}T^{-1/40}.
 \tag{Interpolación}
$$
En el evento bueno se suma al error de los conectores un múltiplo del máximo de aristas del último nivel, pues los vértices interior y exterior sólo distan un número acotado de pasos de los de la celda de interpolación. Basta tomar $q\ge\max(p,48)$ para tener $1/3-4/q\ge1/4$. Fuera del evento, la norma $2p$ del supremo crudo con piso es a lo sumo $C_{p,C}(1+T^{2/3})$ por (Tramo), el piso y las cotas de posiciones y tiempos. El costo del fallo es de cualquier potencia inversa tomando el orden de los conectores suficientemente alto. Se aplica Hölder. La estimación es para la diferencia con la interpolación del mismo modelo.

Para la medibilidad del supremo sobre cajas cerradas se pueden tomar listas densas que incluyan los bordes, aproximando desde la derecha para estabilizar pisos y las marcas en los intervalos abiertos a izquierda. En un compacto arbitrario se separa por filas y por la lista de marcas entre ellas, finita en la caja. En cada celda se reemplazan las condiciones estrictas por márgenes cerrados $1/n$ y se toma unión sobre $n$. La existencia de un punto del compacto con las condiciones cerradas y umbral cerrado para la diferencia es medible por maximización sobre el compacto, usando las funciones continuas que describen las desigualdades en cada celda.

## Composición simultánea, independencia y traslaciones

Sea $A$ un límite en ley a lo largo de una subsucesión. Consideremos un compacto de $(x,s;z,u;y,t)$ con $s<u<t$, o de las cinco variables distintas de $z$ cuando $z$ se deja libre. A nivel crudo, sin piso, se tiene para todo punto intermedio la desigualdad de composición, con igualdad al maximizar sobre las filas de corte, pues se cobra cada marca una vez. En las variables centradas los términos afines se suman exactamente. Cada fila del corte se representa por una coordenada real $z$. Para $z$ en un compacto, la aproximación uniforme con acceso pasa al límite la desigualdad
$$
 A(x,s;y,t)\ge A(x,s;z,u)+A(z,u;y,t)
$$
primero en una lista densa y luego simultáneamente por continuidad.

Para la igualdad fijemos un compacto de las cinco variables y usemos (Tramo) en una losa determinista que cubra todos sus tiempos. Con pesos en los dos extremos exteriores, la suma de los dos términos crudos de la derecha está acotada superiormente por $Z_T-k|z|$ para todo $z$ y todos los puntos de ese compacto, con $k>0$ y $Z_T$ de todos los momentos uniformes. Sólo se usan conexiones con acceso. Por la aproximación en compactos, la cota se transmite al límite en el siguiente sentido. Para $M$ fijo aplicamos la convergencia al supremo, sobre el compacto y $|z|\le M$, de la suma interpolada más $k|z|$. Por Portmanteau en el abierto donde ese supremo supera $l$, su probabilidad límite es a lo sumo $C_p l^{-p}$ para $l\ge1$ usando el control crudo con umbral $l/2$. La constante es independiente de $M$, así que se puede hacer crecer $M$. En particular el lado derecho límite decae en el infinito localmente de manera uniforme.

En los campos crudos, el competidor $z=0$ es accesible simultáneamente y su valor está acotado inferiormente en probabilidad de manera uniforme en ese compacto. Por tanto, para cada $\varepsilon>0$ un $M$ determinista grande asegura, salvo probabilidad de límite superior $\le\varepsilon$, que todos los máximos se consigan en $|z|\le M$. En dicho compacto se usa de nuevo la aproximación. El supremo del defecto absoluto entre el campo completo y la composición restringida es un funcional continuo. Por Portmanteau para cada umbral positivo, y luego al bajarlo a cero, la probabilidad de defecto no nulo en el límite es a lo sumo $\varepsilon$. Como ya se tiene la desigualdad para todos los $z$, la igualdad con el máximo irrestricto vale casi seguramente en el compacto al hacer $\varepsilon\downarrow0$. Por una exhaustión numerable obtenemos simultáneamente
$$
 A(x,s;y,t)=\max_z\{A(x,s;z,u)+A(z,u;y,t)\},
 \qquad s<u<t .
 \tag{Composición}
$$

Las restricciones a intervalos de tiempo de interiores disjuntos son conjuntamente independientes. Para listas deterministas finitas se usa la independencia de las marcas de los intervalos, la convención abierta a izquierda y cerrada a derecha y la aproximación a las evaluaciones crudas. La continuidad permite recuperar cada restricción sobre una familia densa numerable. Para traslaciones espaciales y temporales fijas $(a,b)$ en las unidades finales del teorema se trasladan los tiempos físicos por $Tb$ y las filas por $\lfloor cTb+\tau R a\rfloor$. La diferencia con la traslación deseada en las filas prescritas es de una fila como máximo, que se absorbe por el módulo espacial y la aproximación uniforme. Las diferencias de filas en el centrado siguen siendo las de cada pareja verdadera. La ley límite es estacionaria bajo ambas traslaciones.

