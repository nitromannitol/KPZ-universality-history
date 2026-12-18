# Aproximar el proceso de pendientes por una lista de campos

Tomamos los campos de [semillas remotas](../campo/lejos.md). Trabajamos a pendiente central $\rho$ en un compacto interior bajo (CU), con los relojes y todos los equilibrios ordinarios a la vez. La letra $\xi$ indica la dirección en las unidades del paisaje y $\rho_\xi=\rho-2\sigma\xi/(\tau T^{1/3})$ la pendiente correspondiente. Para $A\ge1$ ponemos $\|f\|_A=\sup_{|y|,|t|\le A}|f(y,t)|$.

## 1. Una condición para cada intervalo

Sean $S=S_T$ de (PaisajeFuerte) y
$$
          1\le A\le S^{1/10^6},\qquad h=S^{-1/20},\qquad e=S^{-1/140}.
$$
En un intervalo determinista no degenerado $J\subset[-A,A]$ cerrado hacemos una partición uniforme de paso $\le h$ con $\lceil |J|/h\rceil$ tramos. Para $Y=V^T$ o $Y=V^{(T)}$, con costo de fallo $\le C S^{-1/170}$ se cumple para cada tramo $[a,b]$ de la partición la condición
$$
   a\le u\le v\le b\quad\Longrightarrow\quad
       \min\big(\|Y_u-Y_a\|_A,\ \|Y_v-Y_b\|_A\big)\le e.
 \tag{UnCambio}
$$
Se permiten los valores crudos de las alturas en OSBD. El enunciado es marginal en cada una de las dos leyes.

Será útil que, en dicho éxito, haya un punto de corte interior $s\in(a,b)$ tal que
$$
 \begin{aligned}
     \|Y_u-Y_a\|_A&\le 2e &&(a\le u<s),\\
     \|Y_u-Y_b\|_A&\le 2e &&(s\le u\le b).
 \end{aligned}
 \tag{FechaInterior}
$$
En ambas leyes se trabaja con versiones continuas por la derecha en el índice y sin saltos en los extremos deterministas casi seguramente. Para la versión cruda de OSBD esto vale en norma uniforme sobre la caja. Basta observar los valores iniciales relativos en el cono finito correspondiente a un instante anterior a la caja. Por finitud de las marcas y por orden entero sólo hay una lista finita de cambios en ese índice para esos valores iniciales. La resta del ancla en $(0,0)$ cancela la altura absoluta de la entrada. Para la referencia se usa [direcciones §1](../paisaje/direcciones.md).

Si hay $u$ con distancia a $Y_a$ mayor que $2e$, se toma el ínfimo de esos $u$. Está en el interior por continuidad por derecha en $a$ y por izquierda en $b$. Después de ese instante se aplica (UnCambio) y en el propio instante se usa continuidad por derecha. Si no lo hay se elige $s$ suficientemente cerca de $b$ por continuidad en $b$. Eso prueba (FechaInterior). Se puede usar la misma definición del ínfimo sobre una lista densa que incluya los extremos y en el segundo caso una elección entre puntos diádicos relativos al intervalo.

## 2. Un corte anterior en la ley discreta

Pongamos
$$
         l=\lceil C_0 A T^{2/3}\rceil,\qquad
         u_*=AT-2 l^{3/2},\qquad
         x_*=\lfloor cTA\rfloor .
$$
Con $C_0$ grande fijo todos los destinos y el ancla del problema en la caja están en $\mathcal V_{x_*}$ de [equilibrio local](../equilibrio_local.md), trasladada para terminar en $AT$ y de radio $l$. En efecto $l^{3/2}\ge2AT$ y la desviación transversal respecto de la recta central tiene módulo $\le \tau A T^{2/3}+2$.

Sea $Q=S^{1/10^6}$, así $1\le A\le Q$. Con fallo $\le C_p Q^{-p}$, para todos esos destinos, los orígenes elegidos a tiempo $u_*$ de los equilibrios en el intervalo de pendientes quedan en
$$
        W=\{i\in\mathbb Z:|i+2c l^{3/2}-x_*|\le C_1 Q^4 T^{2/3}\}.
 \tag{BaseComun}
$$
En efecto basta usar las dos pendientes correspondientes a $\xi=\pm Q$ por orden, con sus árboles ordinarios. En (Corte) de [equilibrio local §2](../equilibrio_local.md) se usa tiempo de referencia $Q^3 T$ y parámetro $u=2\sigma Q^2/\tau$. Se tiene $u/(Q^3 T)^{1/3}=2\sigma Q/(\tau T^{1/3})$, $l/(Q^3 T)^{2/3}\le C/Q$, $u$ grande y la inclinación admitida. La prueba del corte anterior al recinto vale en ese rango, antes de la restricción adicional de los ensayos diádicos de §3 de aquella nota. Da radio $C u l\le C' Q^3 T^{2/3}$. Por el orden en una lista densa y continuidad lateral se pueden evaluar todas las alturas relativas de interés usando solamente las entradas en $W$ desde $u_*$. Para las lecturas en marcas los dos lados se incluyen como en (Corte).

## 3. Salto dominante en la base

Sea $n$ la diferencia de las filas extremas de $W$. Para un tramo de la partición correspondiente a un salto físico de pendiente $\delta=2\sigma(b-a)/(\tau T^{1/3})$, se tiene
$$
           z=\delta\sqrt n\le C h Q^2 .
$$
Aplicamos (SaltoDominante) de [masa](masa.md) en el tiempo fijo $u_*$. Salvo fallo $\le C z^{9/8}$, al retirar un salto de la lista de gradientes en $W$ el total de las masas restantes entre los dos extremos es $\le2 z^{1/6}\sqrt n$. El salto se puede tomar interior casi seguramente si existe. La orientación de $\xi$ invierte el orden de la pendiente y los saltos de esa versión se toman con continuidad por derecha. Si no hay salto se puede elegir el punto medio.

Antes del salto todo perfil restringido difiere del perfil de $a$, salvo constantes, en oscilación $\le2 z^{1/6}\sqrt n$. Desde el salto sucede lo mismo respecto de $b$. En efecto cada gradiente cambia en un mismo sentido, y la diferencia acumulada en cualquier subintervalo espacial es menor o igual que la masa total de su lado. La diferencia entre dos máximos con los mismos precios se encuentra entre el mínimo y el máximo de las diferencias de entrada. Al restar la lectura del ancla, la diferencia de las funciones de toda la caja queda acotada por esa oscilación. La corrección afín es idéntica en todas las pendientes. Se obtiene (UnCambio) por
$$
     \frac{2 z^{1/6}\sqrt n}{\sigma T^{1/3}}
                      \le C h^{1/6} Q^{7/3}\le e.
$$
El costo de la unión es
$$
                  C (1+Q/h) h^{9/8} Q^{9/4}
                                \le C S^{-1/170}.
$$
Se toma el orden $p$ suficientemente grande en (BaseComun), que no se condicionó para aplicar la comparación en equilibrio.

## 4. El proceso del paisaje

Para evitar cotas asintóticas sin control del tamaño de la caja, se fijan $S,Q,A,h,e$ y la partición en los rangos de §1 y se hace crecer un tamaño auxiliar $T'\to\infty$. Las pruebas de §§2–3 se repiten con $T'$ en vez de $T$ en las coordenadas y en la elección de los radios y tiempos, manteniendo fijas las cantidades anteriores. La razón $l/(Q^3 T')^{2/3}$ sigue siendo $\le C/Q$ y $u$ queda fijo suficientemente grande. El fallo mantiene la cota de §1.

Pedimos (UnCambio) primero para una lista finita de $u,v$ deterministas y con normas tomadas en conjuntos finitos de puntos. Es una condición cerrada sobre los valores. Se pasa por (Bilateral) en [direcciones](../paisaje/direcciones.md) y ausencia de saltos en índices fijos en el límite. La convergencia en esas listas vale también para las lecturas crudas. Se aumentan las listas y se toman las dos normas sobre los mismos conjuntos finitos crecientes de puntos. Los sucesos decrecen y se intersectan sobre densos numerables del índice y de las coordenadas de la caja, con los extremos incluidos. Por continuidad espacial y temporal, y continuidad por derecha en el índice con valores en esas funciones continuas, resulta (UnCambio) en la ley de $V$. Ésta es la de $V^{(T)}$ en el acoplamiento. No se usó una tasa del teorema de convergencia de los procesos.
