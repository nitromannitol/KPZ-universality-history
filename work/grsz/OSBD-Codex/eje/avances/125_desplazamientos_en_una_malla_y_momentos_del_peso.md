# Desplazamientos en una malla y momentos del peso

**13 de diciembre de 2026.** Usamos [124] para trasladar un perfil en los nodos de una malla. El reparto binomial en dos intervalos vecinos permite promediar el movimiento de un nodo sin fijar las posiciones interiores. La estimación de momentos usa que, en ese movimiento, se conserva el costo de visitas en **todos** los demás nodos. No se condiciona a un buen comportamiento del resto de la malla.

## 1. Ley y malla

Sean $f$ filas independientes de Poisson de tasa uno en $[0,T]$, $1\le k<f$. Usamos la notación de [124], con $C=C_f$ y $G_f=C-B_f$ para el nivel de entrada $k$. Todos los tamaños, tiempos y números de intervalos están acotados por potencias fijas de $\ell$. $K$ permite polilogaritmos de $\ell$. Tomamos una malla de nodos deterministas
$$
          x_0<x_1<\cdots<x_N<x_{N+1},\qquad x_i-x_{i-1}=d^2
$$
en $(0,T)$. Los $N$ nodos interiores se procesan en orden creciente. Para enteros $b,B$ y $\eta>0$ fijo pedimos
$$
                  1\le b\le B\le d\ell^{-\eta}.
$$
Si $I_j=[x_{j-1},x_{j+1}]$, $1\le j\le N$, sea $C_j^0$ el perfil interpolado linealmente entre las puntas de $I_j$, conservando el exterior. Usamos el siguiente supuesto de regularidad de la ley original. Para cada $A_0>0$ se puede elegir un polilogaritmo $Q\ge1$ tal que, salvo fallo $O_{A_0}(\ell^{-A_0})$, simultáneamente
$$
 \begin{split}
 n_j&=C(x_{j+1})-C(x_{j-1})\in[d^2,4d^2],\\
 a_j&=C(x_j)-C(x_{j-1}),\qquad
        |a_j-n_j/2|\le Qd,\qquad
              \|C-C_j^0\|_\infty\le Qd .                         \tag{1}
 \end{split}
$$
No hay marcas en los nodos casi seguramente. Se admiten ambos lados de cada tiempo de marca.

Sea $g_j\in[-b,b]\cap\mathbb Z$ función de los datos siguientes, por la misma o por distintas reglas deterministas.

* Los relojes hasta $k$, los terminales, los $R_i$ y los datos deterministas.
* Los déficits de [124, (3)] a tope $B$ al nivel $f$, en todos los puntos, para cualquier familia de conjuntos de visitas contenidos en $\{1,\ldots,k\}$.

Se toman funciones medibles de esos datos en tiempo físico, sin las posiciones de las marcas originales no determinadas por ellos. En particular los valores pedidos no leen la rejilla artificial de tiempos de [124]. Ponemos $g_0=g_{N+1}=0$ en los extremos.

## 2. Trayectoria desplazada

Sea $\Phi$ un funcional medible sobre perfiles por tramos, de módulo $\le b$. Puede depender también de datos aleatorios independientes de las $f$ filas. Fijada una lista $v=(v_0,\ldots,v_{N+1})$ de enteros de módulo $\le b$, nulos en los extremos, definimos $\Psi(v)$ como la **media auxiliar** de $\Phi(C^v)$ dada la realización original completa. El perfil $C^v$ se deja fijo fuera de la malla y en cada nodo tiene altura $C(x_i)-v_i$. En $(x_{i-1},x_i)$ el número de aumentos originales se modifica en
$$
                            v_{i-1}-v_i .
$$
Si el número debe disminuir se borra un subconjunto uniforme de la cantidad necesaria. Si debe aumentar se añaden tantos puntos uniformes independientes en el intervalo. Se conservan los puntos en los intervalos sin modificación. Se usan elecciones independientes entre intervalos. Si alguna cuenta efectiva fuera negativa se puede completar allí por un salto entero en el punto medio que realice la diferencia y extender $\Phi$ acotadamente. Esto no ocurre bajo (1) para $\ell$ grande. En todas las trayectorias así construidas con cuentas no negativas se tiene $\|C^v-C\|_\infty\le b$ por monotonía del cambio entre nodos, con los dos lados en las marcas.

Denotemos por $v^{(j)}$ la lista que toma $g_i$ en $i\le j$ y cero en el resto. Escribamos $\Psi_j=\Psi(v^{(j)})$, en particular $\Psi_0=\Phi(C)$. Los vectores utilizados dependen de la realización original. Aumentamos $Q$ hasta que $Q\ge\log^2(2+\ell)$. Fijemos $H=1000 Qd$. Llamemos bueno al nodo $j$ si $d^2\le n_j\le4d^2$, $\|C-C_j^0\|_\infty\le H$ y
$$
            \inf_{t\in I_j}\{C_j^0(t)-B_f(t)\}>4H .                \tag{2}
$$
El término $B_f$ de la definición se calcula con el $C_k$ verdadero. Sea $\mathcal B_j$ este suceso, que a priori podría depender del interior del intervalo.

## 3. Fórmula de cambio y estimaciones

En la notación $a=a_j$, $n=n_j$ sea $p_a=2^{-n}\binom n a$ y
$$
 \psi(a)=\min\{1,(2-|a-n/2|/(Qd))_+\},\qquad
 W_j=\mathbf1_{\mathcal B_j}
    \left(\psi(a)-\frac{p_{a+g_j}}{p_a}\psi(a+g_j)\right).         \tag{3}
$$
Se usa peso cero fuera del soporte. Entonces
$$
 \begin{split}
 |W_j|&\le K b/d,\qquad
 |\mathbb E W_j|\le C_A\ell^{-A},\\
 \left|\mathbb E\big[\mathbf1_{\mathcal B_j}\psi(a)
              (\Psi_{j-1}-\Psi_j)\big]-\mathbb E[W_j\Psi_{j-1}]\right|
    &\le C_A\ell^{-A}                                             \tag{4}
 \end{split}
$$
para cualquier $A>0$. Además, para todo entero $p\ge1$ y todo intervalo de índices internos $J$ no vacío,
$$
       \mathbb E\left|\sum_{j\in J} W_j\right|^{2p}
                 \le K_p |J|^p (b/d)^{2p}.                       \tag{5}
$$
Cada peso sólo lee las $f$ filas. Las estimaciones (4)–(5) no necesitan la probabilidad alta de (1). Basta el crecimiento indicado de $Q$ y $b/d\le\ell^{-\eta}$. La regularidad en (1) permitirá después contar los cambios que se descartan.

### Ley en un par de intervalos

Fijamos el exterior de $C$ en $I_j$ con las dos alturas extremas, los terminales y los $R_i$. También se pueden fijar los datos independientes de $\Phi$. Por [04, §3] o [121, §2] la ley interior está dada por $n$ puntos uniformes independientes en el par de intervalos con el piso de la primera línea. Antes del piso el reparto es binomial de pesos $p_a$ y, dado $a$, las dos listas de $a$ y $n-a$ puntos son uniformes independientes. La densidad constante en el simplex se toma con los terminales fijos y sin fijar la lista de tiempos de las marcas originales.

En estos datos, si no hay realización legal en $\mathcal B_j$, los dos lados del cambio en (4) y el peso son cero. Si hay una, entonces toda trayectoria unitaria que una los extremos en $I_j$ y esté a distancia $\le H$ de $C_j^0$, sin coincidencias con los tiempos expulsados, es legal y pertenece a $\mathcal B_j$. En efecto para la primera realización $G_f>3H$ en $I_j$ por (2). Con los $R_i$ y los terminales fijos la inversión al nivel $k$ tiene la forma de [120, (4)]. Cada opción de su ínfimo con punto final en $I_j$ supera al mínimo en $>3H$. Una variación interior de tamaño $\le 2H$ no cambia el resultado de la inversión. Tampoco cambia $B_f$, que domina el piso $L_{R_{2:f}}(0,\cdot)$ por concatenación a partir de $C_k$ como en [120, §3]. La candidata domina $B_f$ en el intervalo, y en el exterior respeta el piso original. Se verifica así la legalidad, incluidos los terminales, y nuevamente la brecha $>3H$. Las existencias de realizaciones se entienden en la completación de la ley exterior. Pueden decidirse con palabras finitas y desigualdades entre tiempos y cuerdas.

Por [124, (3)] todo el vector $g$ es el mismo para esas trayectorias, pues $3H>B+2$. Lo mismo se cumple para cada $W_i$ con $|i-j|\ge2$. El interior de $I_i$ no cambia, las puntas permanecen fijas y los datos de (2) son invariantes por la igualdad de $C_k$. La cota sobre la desviación de cuerda en $\mathcal B_i$ tampoco cambia. Para las funciones medibles comunes se puede usar una versión dada por promediar en las realizaciones del tubo cuando existen.

### Retirar el piso en la zona central

Para $n\in[d^2,4d^2]$ y $|a-n/2|\le4Qd$, antes del piso y dado $a$, la trayectoria se mantiene en el tubo de tamaño $H$ salvo probabilidad $O_A(\ell^{-A})$ para todo $A$. Su media lineal a trozos difiere de $C_j^0$ en a lo sumo $4Qd$. Para cada mitad se puede estimar la desviación en una malla de $n$ subintervalos iguales por las colas binomiales en los vértices. Entre ellos se usa la monotonía y el incremento esperado $\le1$. La cota total es $C(n+1)\exp(-cQ^2)$. Por el mismo argumento el reparto cae en la zona central con excepción de orden arbitrario. Por tanto en los datos con alguna realización buena, el normalizador del piso es $1-O_A(\ell^{-A})$. Para los sumandos de (4) se pueden usar los valores comunes y las dos listas uniformes **sin piso**, omitir el indicador de tubo y poner uno por el normalizador. La diferencia de esperanzas es $O_A(\ell^{-A})$, usando antes una potencia mayor. Se pueden extender los valores comunes a todas las trayectorias auxiliares. El primer módulo de (4) resulta de que donde interviene alguna de las dos evaluaciones de $\psi$ se tiene $|a-n/2|\le3Qd$ y
$$
 \left|\log(p_{a+g_j}/p_a)\right|\le C Q b/d,\qquad
          |\psi(a+g_j)-\psi(a)|\le b/(Qd).
$$
En particular todos los integrandos están acotados por polinomios y las regiones que se retiran no inflan los errores.

### El desplazamiento de un nodo

En esas listas uniformes, después de las operaciones de §2, cada lista modificada es de puntos uniformes independientes para su cantidad efectiva. Vale tanto por borrado uniforme como por adición de puntos nuevos. Para $v^{(j)}$ las dos cuentas son
$$
          a+g_{j-1}-g_j,\qquad n-a+g_j.
$$
Son precisamente las cuentas de $v^{(j-1)}$ al reparto $a-g_j$. En la zona utilizada están dentro de los rangos viables porque $b=o(d)$. Las demás modificaciones son idénticas en ley, incluso con cambios de cuenta vecinos, pues el vector $g$ es común y las elecciones auxiliares se hacen independientemente entre intervalos. La altura inicial modificada de $I_j$ también es la misma. En particular no se afirma que las listas resultantes sean independientes de las originales.

Así la esperanza condicional de $\Psi_j$ al reparto $a$ con la medida de cálculo anterior es la de $\Psi_{j-1}$ al reparto $a-g_j$. Reindexar la suma con peso $p_a\psi(a)$ da (4). La misma cuenta con el funcional constante uno da la estimación para $\mathbb EW_j$, también condicionalmente a los datos exteriores. No es necesario que los $g_i$ tomen valores no negativos.

### Momentos

Separemos en $J$ las dos paridades. Al desarrollar la potencia $2p$ en una paridad, si hay un índice $j$ de multiplicidad uno se fijan los datos exteriores correspondientes a $I_j$. Los otros factores son constantes en el tubo legal de $\mathcal B_j$ por la invariancia de arriba. Fuera de éste $W_j=0$. Por la estimación condicional de la media el producto tiene esperanza $O_A(\ell^{-A})$ para cualquier $A$. Los productos restantes contienen a lo sumo $p$ índices diferentes, hay a lo sumo $C_p |J|^p$ de ellos y se usa el primer módulo de (4). Las cantidades de índices y $d$ son de orden polinómico, por lo que se absorben los errores eligiendo $A$ grande. La desigualdad de la suma de dos potencias da (5).

En particular para todo $\epsilon>0$, salvo excepción de potencia arbitraria,
$$
        \max_{0\le u\le N}\left|\sum_{j=1}^{u} W_j\right|
                 \le \ell^\epsilon \sqrt N\, b/d .                 \tag{6}
$$
Basta Markov en (5) con $p$ suficientemente grande y la unión sobre extremos. En ningún punto se condicionaron los conteos de las dos paridades a ser simultáneamente independientes.
