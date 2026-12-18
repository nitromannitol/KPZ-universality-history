# Geodésicas hacia un destino fijo

**14 de diciembre de 2026.** Mantenemos los tiempos y el destino deterministas. Describimos el conjunto de todas las geodésicas al variar la posición de partida. La ausencia de estrellas de tres brazos en el tiempo inicial excluye terceras posibilidades en las discontinuidades. También damos el índice de variación en norma uniforme de la aplicación que lleva la posición de partida a su trayectoria.

## 1. Las dos versiones

Fijemos $s<t$ y $y\in\mathbb R$. En esta nota las curvas se pueden leer en $[s,t]$ o mediante la parametrización común en $[0,1]$. Usamos $\|\cdot\|$ para la norma uniforme. Casi seguramente hay dos funciones de $x\in\mathbb R$, con valores en ese espacio de curvas,
$$
                x\longmapsto \Gamma_x^-,\qquad
                x\longmapsto \Gamma_x^+ ,
$$
no decrecientes punto a punto, tales que
$$
         \mathcal C_{(x,s;y,t)}(0)=\{\Gamma_x^-,\Gamma_x^+\}
                        \qquad\text{para todo }x.                 \tag{1}
$$
La segunda es continua a derecha y tiene como límite izquierdo la primera. La primera es continua a izquierda y tiene a la segunda por límite derecho. Para cada $x$ determinista ambas coinciden casi seguramente. En cada realización del acierto, los puntos de diferencia forman un conjunto numerable denso.

En efecto, para los orígenes racionales tomamos las geodésicas únicas $\Gamma_x$ de [183, §3], ordenadas por [195, §2]. Por compacidad simultánea según [183, (4), (6)] los límites por racionales a izquierda y a derecha en cada $x$ existen en norma uniforme. Toda subsucesión convergente debe dar el mismo límite puntual por monotonía. Son geodésicas por continuidad de $\mathcal L$ en las sumas de cada partición. Esto da las funciones del enunciado con las propiedades laterales indicadas, pues también sobre sucesiones de posiciones reales que se aproximan por un lado se pueden encerrar los valores por los de posiciones racionales de ese lado.

Toda geodésica desde $x$ queda entre esos límites. En efecto no puede cruzar una de origen racional diferente, porque tras el primer encuentro debe seguir todo su sufijo, por intercambio y unicidad para el racional. Hay otra consecuencia de [195, (2)]. En cada intervalo acotado de orígenes, para una sucesión determinista $h_j\downarrow0$ con $0<h_j<t-s$, las geodésicas de los orígenes racionales tienen sólo un número finito de posiciones en cada tiempo $s+h_j$, casi seguramente. Basta cubrir el intervalo por subintervalos de longitud $h_j^{2/3}$ y usar el conteo numerable de esa nota. Se toma un agotamiento numerable en el intervalo de orígenes.

Por tanto para todo $x$ y cada $j$ las dos versiones en $s+h_j$ coinciden, cada una, con alguna posición de una geodésica de origen racional. Desde ese tiempo hasta el final sus sufijos son los de esas geodésicas por unicidad para las racionales. En particular **cualquier** geodésica con el mismo destino que toque una de las versiones a tiempo estrictamente posterior a $s$ coincide desde ese instante con ella. Se toma $h_j$ anterior al contacto y se intercambia con la geodésica de origen racional correspondiente.

Si las dos versiones son distintas y existe una tercera geodésica diferente de ambas, en todo instante interior esta última está entre las dos. En algún instante debe ser estrictamente intermedia. En efecto si sólo tocara una u otra, al tocarlas en tiempos arbitrariamente próximos a $s$ y por la propiedad de sufijos tendría que coincidir con una de ellas en todo el intervalo. En un tiempo de posición estrictamente intermedia las tres geodésicas difieren y no pueden haberse tocado en ningún instante anterior estrictamente posterior a $s$. Esto contradice [204, §4] sobre los centros de tres brazos en el tiempo determinista $s$. Queda probado (1) simultáneamente.

## 2. Variación

Para un intervalo compacto $I$ de longitud positiva y $p\ge1$ sea
$$
        V_p(I)=\sup_{\pi}\sum_{i}
              \|\Gamma_{x_i}^+-\Gamma_{x_{i-1}}^+\|^p,
$$
con las particiones de $I$ en orden. Se usa la suma de potencias, sin tomar la raíz. Sean $J(x)=\|\Gamma_x^+-\Gamma_x^-\|$ y $D=\{x:J(x)>0\}$. Entonces, casi seguramente, en todo intervalo de longitud positiva,
$$
        \sum_{x\in D\cap I} J(x)=\infty,\qquad
        V_p(I)<\infty\quad(p>1),\qquad V_1(I)=\infty.              \tag{2}
$$
Para la finitud de $V_p$ se entiende que el intervalo es compacto. Para cada compacto determinista, $V_p$ para $p>1$ tiene momentos finitos de todo orden.

Primero, en cada $s+h_j$ la función $x\mapsto\Gamma_x^+(s+h_j)$ es escalonada con un número finito de valores en un intervalo acotado, por §1. Sus saltos son
$$
             \Gamma_x^+(s+h_j)-\Gamma_x^-(s+h_j).
$$
Todo $x$ con $J(x)>0$ es un punto de salto en alguna de esas secciones, por coincidencia de los sufijos tras un contacto. Esto prueba la numerabilidad. Para cualquier $a<b$, la suma de los saltos de la sección en $(a,b]$ es
$$
                 \Gamma_b^+(s+h_j)-\Gamma_a^+(s+h_j)
                                  \longrightarrow b-a .
$$
Cada sumando, entendido como cero si no hay salto en la sección, tiende a cero para $x$ fijo porque las dos curvas salen de la misma posición. Si los $J(x)$ fueran sumables en $(a,b]$, el límite de la suma sería cero por convergencia dominada en la lista numerable. Esto prueba la divergencia y la densidad. La variación total domina la suma sobre cualquier conjunto finito de saltos interiores, usando límites por la izquierda. Luego $V_1(I)=\infty$.

Para $I=[a,b]$ determinista se puede calcular $V_p$ en la lista numerable de racionales interiores y los extremos, por continuidad a derecha. En esa lista las geodésicas son únicas casi seguramente. Para $0<r\le1$ sea $N(r)$ el supremo del número de incrementos de norma $>r$ en una partición de la lista. Dividimos $I$ con paso $r/4$ usando un último trozo posiblemente más corto. A lo sumo $C(1+(b-a)/r)$ incrementos tienen en su interior un punto de división. El número de los demás se acota sumando los $N_r$ de [196, (4)] en los trozos, ampliando el último a longitud $r/4$. Se toma en cada trozo la lista determinista correspondiente con sus dos puntas. Para todo $q\ge1$,
$$
                             \|N(r)\|_{L^q}\le C_{q,I}/r.
$$
Sólo necesitamos $r$ diádico y uno. Por monotonía puntual la norma de cualquier incremento es a lo sumo $Z=\|\Gamma_b^+-\Gamma_a^+\|$, con momentos de todo orden por [183, (4)]. Por tanto
$$
          V_p(I)\le Z^p N(1)
                           +\sum_{j\ge0}2^{-pj} N(2^{-j-1}).
$$
La desigualdad triangular y Cauchy en el primer producto dan los momentos afirmados para $p>1$. La finitud simultánea en todo compacto y todo $p>1$ se sigue por agotamiento y por exponentes racionales que bajan a uno, separando los incrementos mayores que uno. La misma prueba intercambiando los lados de los límites sirve para $\Gamma^-$.

Todos los resultados tienen versiones con origen común y posición de destino variable por [195], [196] y [204] en el sentido inverso. Se trata de la variación respecto de una punta espacial, dejando fija la otra, no de la variación de una geodésica en su propio tiempo.
