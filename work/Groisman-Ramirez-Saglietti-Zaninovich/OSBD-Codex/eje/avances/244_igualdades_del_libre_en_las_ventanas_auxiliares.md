# Igualdades del libre en dos ventanas auxiliares de OSBD

**14 de diciembre de 2026.** El error de alturas entre los dos modelos puede ser mayor que una discrepancia positiva. Para copiar las igualdades se conservan también columnas de paso en una malla.

## 1. Dos entradas laterales

Sean $M=\sqrt\ell\to\infty$, $m\to\infty$ entero, $K=(m/2)^{3/2}\le M^{1/1000}$, $T=M^2K$. Fijemos $0<\beta<1/100$. Definimos
$$
 \gamma=m^{-1/2+2\beta},\quad a=M(1-\gamma),\quad b=M(1+\gamma),
       \qquad d_+=T/a^2,\quad d_-=T/b^2,\quad
       I_\pm=\{i\in\mathbb Z: |i+d_\pm|\le m^{1+\beta}\}.
$$
Sean $f^\pm$ las entradas de [243, (1)], independientes de los relojes de $[0,T)$.

* Denotamos por $F^\pm$ las alturas del libre desde esas entradas en toda la recta. Escribimos $\xi_j=\nabla F^-_j(T)-\nabla F^+_j(T)$.
* Denotamos por $h^{\pm,*}$ las alturas de OSBD **en los mismos relojes** desde $f^\pm$ restringidas a $I_\pm$, poniendo $-\infty$ afuera. Escribimos $\omega_j^*=\nabla h^{-,*}_j(T)-\nabla h^{+,*}_j(T)$ donde haya acceso.

Para todo $p>0$ hay un evento de fallo de probabilidad $\le C_{p,\beta}m^{-p}+C M^{-1/25}$ tal que en su complemento, para los dos signos y todos los destinos enteros $0\le j\le 2m$, hay acceso y
$$
       0\le F^\pm_j(T)-h^{\pm,*}_j(T)\le M^{1/10}=E.              \tag{1}
$$
Además para $1\le j\le2m$ se cumple simultáneamente
$$
       0\le\omega_j^*,\qquad |\omega_j^*-\xi_j|\le4E,\qquad
          \mathbf1_{\{\omega_j^*>0\}}=\mathbf1_{\{\xi_j>0\}} .     \tag{2}
$$
La afirmación se refiere a la ley ordinaria de las entradas auxiliares y de los relojes. Las ventanas son deterministas y no se presupone que las pendientes originales de OSBD coincidan con esos datos.

## 2. Orígenes del libre y reparación de columnas

Para un signo escribamos $A=a$ o $b$, $d_0=T/A^2$ y $d_*$ un entero más próximo a $d_0$. El premio desde $j-d$ con $d\ge0$ se compara con el de $d_*$. Su centro, tomando diferencias respecto de la misma altura en $j$, es
$$
             T+2\sqrt{T(d+1)}-A d.
$$
La pérdida de este centro respecto del máximo real en $d_0-1$ es $A(\sqrt{d+1}-\sqrt{d_0})^2$. En $d_*$ es $O(M/K)$. Ponemos $D=m^{1+\beta}/2$. Para $D\le |d-d_*|=u$ y $K/2\le d\le 2K$, la pérdida relativa a $d_*$ es $\ge c M u^2/K$. Fuera de $[K/2,2K]$ es $\ge c M(K+d)$ para $m$ suficientemente grande.

En el primer rango el incremento de entrada sobre $u$ columnas, tras restar su media, tiene norma de orden $2q$ a lo sumo $C_q M\sqrt u$ para todo entero $q\ge1$ por [243] y expansión del momento, pues cada índice que aparece debe repetirse. El precio libre desde cada origen, sin la entrada, tiene alrededor de su centro norma de error de orden $2q$ a lo sumo $C_q M K^{1/3}$ por [113, (1)]. Los cocientes de la pérdida por esas dos escalas dominan respectivamente $c m^{3\beta/2}$ y $c m^{2\beta}$. Se suman los fallos sobre $O(mK)$ pares a orden arbitrariamente alto, incluyendo el ensayo en $d_*$.

En el segundo rango, si $d+1\le T$, basta la escala $M\sqrt K$ en [113, (1)]. Si $d+1>T$, se aumenta la duración del libre a $d+1$. Se puede prolongar el ambiente independientemente para esa cota marginal. El nuevo centro $3(d+1)-A d$ sigue por debajo del de $d_*$ en al menos $c M(K+d)$ y la escala $(d+1)^{1/3}$ es $\le C M\sqrt{K+d}$. En ambos casos la pérdida domina $c\sqrt{K+d}$ veces las escalas de error, incluyendo la del incremento de entrada. Así la suma de probabilidades sobre todos esos $d$ y destinos cuesta $\le C_{p,\beta}m^{-p}$. Se sigue que todo ganador parte de $I_\pm$, pues $2m+1+D\le m^{1+\beta}$. Todas las columnas de esos caminos están en $\Lambda=[-4K,4K]\cap\mathbb Z$ para $m$ grande.

Para reparar los caminos, sea $L=\log^2 M$. Salvo costo $O_q(M^{-q})$ para todo $q>0$, cada intervalo de longitud $L$ dentro de $[0,T)$ en cada columna de $\Lambda$ tiene al menos una marca y a lo sumo $C L$. Basta usar una malla de paso $L/4$, los intervalos enteros de malla para la cota inferior y los que tocan el intervalo para la superior, incluyendo el resto final. Se usan las colas de Poisson y una unión polinómica en $M$.

Un camino libre desde $j-d$ se representa por tiempos no decrecientes $0\le s_1\le\cdots\le s_d\le T$ de entrada en las columnas sucesivas, incluso para columnas omitidas, ubicando cada cobro en su columna. Los avances pueden realizarse entre marcas. Para $1\le k\le d$ tomamos una marca de la nueva columna en
$$
     [r_k,r_k+L),\qquad r_k=(1-(d+1)L/T)s_k+kL .
$$
Son marcas en orden estricto, a distancia $\le(d+2)L$ de las entradas anteriores. Ahora se avanza cobrando esas marcas y se cobra todo lo posible en las permanencias. Los cobros de la cadena original que se pierden están en los intervalos barridos por los dos bordes de la permanencia respectiva, incluidos sus extremos. Por la cota uniforme de cuentas, se pierden a lo sumo $C(d+1)^2 L$ en total. Esto también vale para $d=0$. Por [59, §2] la nueva cadena es admisible en OSBD y $C(K+1)^2 L\le E$ para $M$ grande. La cota opuesta es la inclusión de cadenas. Queda probado (1).

## 3. Dos avances en un intervalo pequeño

Partimos $[0,T]$ en $J=\lceil K M^{1/4}\rceil$ intervalos de longitud $h=T/J\asymp M^{2-1/4}$. Sean
$$
                 H=M^{2-1/8},\qquad B=M^{1/256}.
$$
Afirmamos que con fallo $\le C M^{-1/25}$, ningún óptimo de ninguna de las dos entradas libres, con trayectoria en $\Lambda$ y destino a tiempo $T$, puede avanzar dos columnas en un intervalo de la malla. Basta probarlo para trayectorias representadas como en §2, asignando en cada nodo una columna compatible con los cobros. Los nodos deterministas no contienen marcas casi seguramente. En particular se admite escoger en los extremos las columnas de origen y destino.

Para cada nodo izquierdo $t$ y columna $i$ de $\Lambda$, denotemos por $P_i(u,v)$ la cuenta de Poisson en $[u,v)$. Pedimos que las oscilaciones de la cuenta compensada desde $t$ hasta $t+h$ sean $\le B\sqrt h$ y hasta $\min(t+H,T)$ sean $\le B\sqrt H$. Se puede incluir ambas lecturas en cada marca. La excepción es $O_q(M^{-q})$ para todo $q>0$ por la desigualdad maximal para el Poisson compensado a cualquier orden fijo suficientemente grande y la unión polinómica. En efecto, a orden $2k$ la norma de la cuenta centrada para duración $v\ge1$ es $\le C_k\sqrt v$ por expansión de su función generadora $\exp(v(e^s-1-s))$.

Supongamos que un óptimo está en $i$ en $t$ y en una columna $\ge i+2$ en $t+h$. Usamos el mismo signo y lo omitimos. En el evento de oscilaciones acotadas,
$$
              0\le F_{i+2}(t)-F_i(t)\le C B\sqrt h .              \tag{3}
$$
Hasta alcanzar $i+2$ la trayectoria usa sólo las tres columnas. Compararla con partir del óptimo en $i+2$ a tiempo $t$ y permanecer allí hasta el encuentro da la cota, porque las duraciones suman lo mismo. Se puede cortar al entrar en $i+2$ antes de su primer cobro. Si llega además a $i+3$ antes de $\min(t+H,T)$, o en ese extremo, el mismo argumento con cuatro columnas da
$$
                    0\le F_{i+3}(t)-F_{i+2}(t)\le C B\sqrt H.    \tag{4}
$$

Si $t+H\le T$ y no llega a $i+3$ hasta entonces, permanece en $i+2$ entre $t+h$ y $t+H$. Para cada $v$ en ese intervalo se compara con partir de $F_{i+1}(t)\ge F_i(t)$, cobrar en $i+1$ hasta $v$ y saltar a $i+2$ en $v$ para copiar el resto. Como antes el error de oscilaciones hasta $t+h$ es $\le C B\sqrt h$. Resulta
$$
          \sup_{t+h\le v\le t+H}
          (P_{i+1}(t+h,v)-P_{i+2}(t+h,v))\le C B\sqrt h .         \tag{5}
$$
Bastan los tiempos racionales del intervalo y las lecturas extremas. La probabilidad ordinaria de (5) es $\le C B\sqrt{h/H}$. Condicionando por el total de ambas cuentas hasta $t+H$ desde $t+h$, el recorrido es simple simétrico. A $n$ pasos la probabilidad de máximo $\le x$, $x\ge0$, es $\le C(1+x)/\sqrt{n+1}$ por reflexión en $\lfloor x\rfloor+1$ y la cota del mayor coeficiente binomial normalizado. Se integra usando la cola inferior del Poisson de media $2(H-h)$.

Por [243], (3) obliga a dos huecos geométricos independientes de medias comparables a $M$ a estar debajo de $C B\sqrt h$. El costo es $\le C B^2 h/M^2$. Exigir (4) multiplica la cota por $C B\sqrt H/M$, y exigir (5) en lugar de (4) la multiplica por $C B\sqrt{h/H}$ por independencia de los relojes posteriores a $t$. **No** se condiciona en el acierto de las oscilaciones. Para $t+H>T$ usamos sólo (3). Hay $O(T/h)$ nodos y $O(H/h)$ de estos últimos. Sumando sobre columnas y signos obtenemos, además de los fallos de oscilación,
$$
 C K B^2\left(\frac H{M^2}
           +K B\left(\frac{\sqrt H}M+\sqrt{\frac hH}\right)\right)
           \le C M^{-1/25}.
$$
Esto prueba la afirmación. Sumar sólo (3) sobre toda la duración no habría dado una potencia pequeña.

## 4. Columnas de paso y copia exacta

En cada nodo intermedio determinista $t$ y para un signo y destino $j$ fijos, los valores libres forzando el paso por $i\in\Lambda$, $i\le j$, son
$$
                      F_i(t)+L_{t,T}(i,j)
$$
donde $L$ cuenta las marcas en la caja restante del libre. Para $i<i'$ la diferencia de las primeras sumandas en valor absoluto es una suma de geométricas independientes, independiente de las segundas sumandas. Su mayor átomo es $\le C/M$ por convolución con uno de los huecos. Por ello la probabilidad de que **algún** par de esos valores difiera en módulo a lo sumo $2E$, uniendo sobre ambos signos, los destinos y los nodos, es
$$
                 \le C K^4 M^{1/4}(1+E)/M\le C M^{-1/25}.
$$
Es una prueba por cada signo, sin condicionar en el otro. En el acierto de §2 todo óptimo de OSBD desde las entradas restringidas, considerado como cadena libre, queda dentro de $E$ del máximo libre. Así pasa por la misma columna que cualquier óptimo libre en cada nodo intermedio, para el mismo signo y destino. Todos esos caminos quedan en $\Lambda$ por §2 y la restricción de orígenes de OSBD.

Fijemos $1\le j\le 2m$. Las ventanas iniciales están estrictamente ordenadas, pues
$$
         d_+-K,\ K-d_-=(1+o(1))\,2\gamma K
                    =(1+o(1))\,m^{1+2\beta}/\sqrt2
$$
para ambas expresiones. Tomamos un óptimo libre del signo $+$ hacia $j$ y otro del $-$ hacia $j-1$. En el origen el primero está estrictamente a la izquierda y al final estrictamente a la derecha. Por §3 las posiciones en nodos consecutivos aumentan cero o uno. Hay un nodo intermedio de coincidencia. Por §4 la coincidencia vale también para los dos óptimos de OSBD con las mismas etiquetas. Intercambiando sufijos en ese nodo en OSBD se obtiene
$$
             h^{+,*}_{j-1}(T)+h^{-,*}_{j}(T)
                        \ge h^{+,*}_{j}(T)+h^{-,*}_{j-1}(T),
$$
es decir $\omega_j^*\ge0$.

Si $\xi_j=0$, intercambiar en el libre esos sufijos produce dos óptimos para los destinos opuestos. En efecto se conserva la suma, que bajo la igualdad ya es la suma de los dos máximos opuestos. Los nuevos óptimos pasan por el mismo nodo común. Aplicando otra vez la unicidad en malla para cada signo y destino, los óptimos de OSBD del $+$ hacia $j-1$ y del $-$ hacia $j$ también coinciden en él. El intercambio da la desigualdad opuesta en OSBD y por tanto $\omega_j^*=0$. Por (1) basta excluir $0<\xi_j\le4E$ para terminar. El costo total es $\le C m E/M$ por [243, (2)]. Esto prueba (2), sin ninguna hipótesis sobre la probabilidad de una masa pequeña en OSBD.
