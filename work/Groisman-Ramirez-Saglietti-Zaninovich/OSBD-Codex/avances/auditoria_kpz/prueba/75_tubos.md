## Una prueba de localización para los dos modelos

Probamos (Tubos) por un mismo argumento para el paisaje de referencia y cada campo límite de OSBD, en sus unidades naturales. Emplearemos un criterio de salida que evita recurrir a convergencia de caminos. Sea $P$ cualquiera de estos **campos completos**, en una escala en la que la losa estudiada tiene tiempo inicial 0 y duración 1. Ya se dispone de continuidad, composición, estacionariedad temporal y (Par) en todas las duraciones. No hace falta la ley identificada del campo candidato.

Para $y\in\mathbb R$, $D\ge4$, pongamos $I_y=[y-D/4,y+D/4]$ y $E_y=\{z:D\le|z-y|\le D+1\}$. Definamos
$$
 \begin{aligned}
 \Phi(P)=\max_{\substack{x\in I_y,\ z\in E_y\\0\le u\le1}}
 \big\{&P(x,-1;z,u)+P(z,u;y,2)\\
      &-P(x,-1;x,0)-P(x,0;y,1)-P(y,1;y,2)\big\}.
 \end{aligned}
$$
Las cinco duraciones están entre uno y dos. El funcional es continuo para la convergencia local uniforme. Afirmamos que
$$
             \mathbb P\{\Phi(P)\ge0\}\le C_jD^{-j}\qquad(j>0),
 \tag{Cinco}
$$
uniformemente en $y$ y el campo.

Para dominar el tiempo de salida variable, pongamos $\eta_m=2^{-m}$ y
$$
 U_m=\max_{0\le k<2^m}\sup_{z\in E_y}
      |P(z,k\eta_m;z,(k+1)\eta_m)|,\qquad S=\sum_{m\ge0}U_m .
$$
Por (Par) en cajas de lado $\eta_m^{2/3}$, la diagonal de los dos intervalos de longitud uno de $E_y$ se cubre con $O(2^{2m/3})$ cajas. No hay término parabólico en esa diagonal. Sumando también en tiempo se obtiene
$$
 \mathbb E U_m^p\le C_p2^{-m(p-5)/3}.
$$
Minkowski con $p>5$ da a $S$ todos los momentos. Para $u$ diádico se descompone cada uno de $[0,u]$ y $[u,1]$ en intervalos diádicos con a lo sumo uno por escala. Al componer manteniendo la posición $z$ se obtiene, para duraciones positivas, $P(z,0;z,u),P(z,u;z,1)\ge-S$, simultáneamente para $z\in E_y$. La continuidad extiende las cotas y se deduce
$$
 P(x,-1;z,u)\le P(x,-1;z,1)+S,\quad
 P(z,u;y,2)\le P(z,0;y,2)+S .
$$
En los extremos donde el tramo auxiliar tendría duración cero la correspondiente desigualdad es inmediata.

Sea $V$ el máximo en módulo de los residuos parabólicos de los dos campos de duración dos en el lado derecho y los tres de duración uno restados en $\Phi$, en los dominios indicados. Por (Par) se tiene $\mathbb E V^p\le C_p(1+D)$, pues en los pares $(x,x)$ basta cubrir la diagonal y en $(x,z)$ la segunda variable recorre sólo dos intervalos unitarios. La pérdida parabólica es al menos
$$
 \tfrac12[(z-x)^2+(z-y)^2]-(x-y)^2
 \ge \big\{\tfrac12[(3/4)^2+1]-1/16\big\}D^2
 =23D^2/32 .
$$
Luego $\Phi(P)\le 5V+2S-23D^2/32$. Markov a orden $p>5$ arbitrario prueba (Cinco).

**Criterio en las aproximaciones.** Si un óptimo de $(x,0)$ a $(y,1)$ con $x\in I_y$ visita $(z,u)$ con $z\in E_y$, se lo prolonga por dos óptimos, desde $(x,-1)$ al inicio y desde el final a $(y,2)$. Cortar la trayectoria prolongada en $(z,u)$ y mayorar las dos partes por sus óptimos fuerza que la expresión de los cinco premios crudos sea no negativa. Basta la desigualdad de concatenación para los premios con acceso y la aditividad de los centrados. Si falta alguna de las conexiones externas se paga su fallo en el compacto. Si el error de aproximación por una función continua en los cinco dominios es a lo sumo $\varepsilon$, entonces el funcional de esa función es al menos $-5\varepsilon$. Por Portmanteau para este cerrado y luego $\varepsilon\downarrow0$, el límite superior de la probabilidad de alguna de esas visitas queda acotado por (Cinco). Se fija $D,y$ antes de tomar el límite. El argumento abarca simultáneamente todos los orígenes intermedios. También se puede usar directamente el evento medible de que el funcional aproximante sea menor que $-5\varepsilon$ y haya buena aproximación en los compactos.

**Aproximación de la referencia.** Por [DOV, teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7), en el modelo de último paso browniano el punto $(x,s)$ corresponde a la posición horizontal $s+2xn^{-1/3}$ y fila $-\lfloor ns\rfloor$. Al premio de $(x,s)$ a $(y,t)$ se resta $2\sqrt n(t-s)+2(y-x)n^{1/6}$ y se multiplica por $n^{1/6}$. El teorema da en un acoplamiento una aproximación uniforme en probabilidad sobre los compactos requeridos por un paisaje dirigido. Los pares de esos compactos son accesibles para todo $n$ grande.

En una fila $i$ y posición horizontal $a$ del trayecto central usemos
$$
                    u=-i/n,\qquad z=(i+na)/(2n^{2/3}).
$$
La transformación de puntos del teorema devuelve exactamente $(a,i)$. Se recorren los tramos horizontales y se incluyen las filas intermedias de cada salto en la misma posición horizontal, con cobro cero en esas filas. El cambio transversal entre filas sucesivas es $1/(2n^{2/3})$. Por tanto una salida de $|z-y|\le D$ atraviesa $E_y$ para $n$ grande. El premio son incrementos brownianos por fila, que se suman incluso si se subdivide un tramo horizontal. Los centrados son aditivos en estas coordenadas. Así se aplica el criterio, sin evaluar el campo límite en duraciones que se acercan a cero.

**Aproximación de OSBD.** En duración física $S$, al tiempo $w$ en fila $i$ pongamos
$$
            u=w/S,\qquad z=(i-cw)/(\tau S^{2/3}).
$$
La prescripción con piso devuelve exactamente $i$. El error de posición inicial y el salto transversal por marca son a lo sumo $1/(\tau S^{2/3})$. Entre marcas la coordenada es continua. Para $S$ grande, toda salida desde un origen de $I_y$ atraviesa $E_y$. Si el corte es en una marca se usa la posición posterior al cobro y se asigna esa marca sólo a la primera parte. Se cortan trayectorias verdaderas. Las correcciones afines se suman exactamente. El ajuste y la aproximación de crudos con acceso simultáneo sobre los compactos se aplican al campo completo en la escala $S$, extendiendo los relojes a ambos lados de la losa.

**Remuestreo y límite.** Para una lista finita determinista de destinos conservamos, en la copia para $y$, las fuentes originales en $|z-y|\le D$ de la losa central. Se completa el resto de cada ambiente con fuentes privadas independientes. En el modelo browniano se retienen **incrementos** en el intervalo horizontal determinista de cada fila correspondiente a esa desigualdad. Se integran con los incrementos privados del complemento, anclando en cero. En OSBD se retienen las marcas de Poisson del conjunto determinista. Cada copia tiene la ley original y las copias de grupos separados por más de $2D$ son conjuntamente independientes, por disjunción de las fuentes retenidas. Los ambientes se prolongan con fuentes privadas fuera de la losa. En el caso browniano cada realización mantiene íntegras sus filas de borde $0,-n$ al prolongar y añade únicamente las filas de índice positivo o menor que $-n$. El corte en una fila de borde suma incrementos contiguos de ese mismo browniano. El criterio de salida se aplica marginalmente en el original y la copia.

Con error de probabilidad de límite superior $C_jD^{-j}$ por destino, el máximo en cada ambiente para todos los $x\in I_y$ es el máximo restringido al tubo. En efecto, excluimos las visitas del criterio y los fallos de acceso. Dentro del tubo el premio restringido usa sólo los incrementos o marcas retenidos, incluyendo los cobros de llegada en OSBD. Por tanto coinciden exactamente las secciones de ambos ambientes en todo $I_y$.

Extraemos una ley límite conjunta de los núcleos de duración uno originales y sus copias en una red numerable densa de pares, que incluya para cada destino $y$ una red densa de su sección. El ajuste se sigue del marginal y se pueden asignar valores finitos auxiliares en fallos de acceso de probabilidad tendiente a cero. Las marginales continuas determinan las extensiones. La independencia entre grupos se conserva por convergencia de leyes producto. La coincidencia de las secciones de la red es un evento cerrado, de modo que por Portmanteau y continuidad hay un acoplamiento con
$$
 \mathbb P\{P^{[y]}_1(x;y)=P_1(x;y)\ \text{para todo }x\in I_y\}
                    \ge1-C_jD^{-j}.
 \tag{Copias}
$$
La cota es por destino, y la extracción puede depender de la lista y $D$.

Tomemos todo el acoplamiento independientemente de $\beta$. Para $\xi_y=P^{[y]}_1$ se calcula la corriente con esa copia restringiendo los orígenes a $I_y$ y truncando la corriente a $[-D,D]$. Por (Copias) y los momentos del radio y del valor de la corriente verdadera en el recorte, la corriente obtenida coincide con la verdadera salvo probabilidad $C_jD^{-j}$. Para $D$ acotado bastan auxiliares constantes y aumentar las constantes del error. Esto demuestra (Tubos).

