# Variación de las curvas al cambiar el déficit

**13 de diciembre de 2026.** Para puntas deterministas controlamos la probabilidad de que al bajar muy poco el déficit permitido se pierdan todas las aproximaciones a alguna curva. Esto permitirá comparar los problemas discreto y continuo con el mismo umbral. La prueba sólo inclina en dos tiempos cada vez. No supone que todo máximo local de la acción sea global.

## 1. Enunciado

Sean $B\ge2$, $D\ge1$ fijos y $z\in\mathcal D_B$ determinista. Usamos las familias $\mathcal C_z$ de [183, §1], la distancia de Hausdorff $d_{\rm H}$ para la norma uniforme y
$$
       N_*(m,r)=m^{3/4}r^{-3/2}\sqrt{\log(2m/r)},\qquad m\ge1 .
$$
Para $0<\delta\le q\le D$, $0<r\le1$, todos deterministas, escribimos
$$
          E(q,\delta,r)=
      \{d_{\rm H}(\mathcal C_z(q),\mathcal C_z(q-\delta))>r\}.
$$
Entonces, con constantes según $B,D$,
$$
 \begin{split}
     \Pr(E(q,\delta,r))&\le C\delta\exp(C r^{-3}\log(2/r)),        \tag{1}\\
     \Pr(E(q,\delta,r))&\le C e^{-c m^{3/2}}
                               +C\delta\exp(C N_*(m,r)).           \tag{2}
 \end{split}
$$
La primera conserva un factor lineal en $\delta$ a precisión fija. La segunda permite, por ejemplo, tomar $r=\log^{-1/2}(1/\delta)$ y $m=\log\log(1/\delta)$ cuando $\delta\downarrow0$. Con esos parámetros el lado derecho de (1) no tiende a cero.

Como consecuencia, para cada $q>0$ determinista, casi seguramente $\mathcal C_z(q)$ es la clausura de la unión de $\mathcal C_z(q')$ con $0\le q'<q$. Daremos también una consecuencia simultánea para todos los $q$ de un conjunto determinista de medida nula.

## 2. Reducción a listas finitas y a un incremento

Sea $J\ge1$ entero. En la partición de $[s,t]$ en $2^J$ intervalos iguales usamos las coordenadas centradas $\xi$ de [186, §1], con cero en las dos puntas, y $F=P-Q$. Por [183, §2], el conjunto de posiciones centradas de las curvas de $\mathcal C_z(q)$ en esa partición es exactamente
$$
          A(q)=\{\xi:\ F(\xi)\ge\max F-q\}.
$$
La afirmación es para todas las particiones simultáneamente. Las listas se completan por geodésicas. Para las dos familias anidadas, la distancia de Hausdorff entre sus proyecciones en norma del máximo crece débilmente con $J$ hacia la distancia uniforme de Hausdorff. En efecto para cada curva de la familia mayor, al calcular su distancia a la menor se puede extraer por compacidad un límite de aproximantes minimizantes de las distancias proyectadas. En cada tiempo diádico fijo el error queda acotado por el límite de esas distancias. Se usa continuidad y luego se toma el supremo en la curva inicial. Basta probar (1) y (2) para las proyecciones con constantes uniformes en $J$.

Las listas de nivel $n$, $1\le n\le J$, se obtienen reteniendo los nodos de la subdivisión en $2^n$ intervalos iguales. Sea $\lambda$ la diferencia en dos nodos sucesivos de nivel $n$, en orden creciente. Hay $2^n$ pruebas en ese nivel. Si un $\xi$ de $A(q)$ está a distancia $>r$ de $A(q-\delta)$, dista más de $r$ de cualquier $\xi^*$ que maximice $F$. Comparando desde el extremo izquierdo por los niveles diádicos, para alguna de las pruebas
$$
            |\lambda(\xi)-\lambda(\xi^*)|>b_n,\qquad
                            b_n=c_* r/n^2,                        \tag{3}
$$
con $c_*$ absoluto tal que $\sum_{n\ge1} b_n<r$.

Fijada la prueba $\lambda$, sea $F_\theta=F+\theta\lambda$, $N(\theta)=\max F_\theta$ y $A_\theta(q)=\{\xi:\ F_\theta(\xi)\ge N(\theta)-q\}$. Para $|\theta|\le1$ se considera el evento de que existan
$$
      \xi\in A_\theta(q),\qquad \xi^*\in A_\theta(0)
$$
que cumplan (3) y $\operatorname{dist}(\xi,A_\theta(q-\delta))>r$. Por [186, §1] al completar cuadrados, la lista conjunta de conjuntos $A_\theta$ en todos esos umbrales tiene la ley de la de $A$ trasladada en $\theta v/2$, donde $v$ representa a $\lambda$ en el producto escalar de $Q$. En particular el evento tiene probabilidad constante en $\theta$ para cada $\lambda$ fija.

Todos estos eventos admiten integración. En dimensión finita las funciones $F_\theta$ son continuas, coercivas hacia $-\infty$ uniformemente en $|\theta|\le1$ para cada realización, con máximos medibles y conjuntos de nivel compactos. Se puede expresar la condición de distancia $>r$ como que el máximo de $F_\theta$ en la bola cerrada de centro $\xi$ y radio $r$ es estrictamente menor que $N(\theta)-q+\delta$. Este máximo es continuo en centro y parámetro y se puede tomar sobre un conjunto denso de desplazamientos. Las condiciones de máximo y pertenencia son cerradas, y las estrictas se agotan por condiciones con márgenes cerrados. Restringiendo las variables de existencia a cajas compactas crecientes, se prueba la existencia con esas condiciones por el mínimo cero de la suma de violaciones continuas no negativas en la caja. También se puede añadir la pertenencia de $\xi$ a una unión finita determinista de bolas cerradas.

## 3. Longitud del conjunto de inclinaciones

Fijado el paisaje y $\lambda$, supongamos que se buscan testigos $\xi$ en un conjunto fijo $U$ de diámetro $\le r$ en norma del máximo y de oscilación de $\lambda$ a lo sumo $b_n/2$. Si $U$ es no vacío, pongamos
$$
              G_U(\theta)=N(\theta)-\sup_{\eta\in U} F_\theta(\eta).
$$

Para $\theta$ con testigo en $U$, **todas** las listas de $U$ están fuera de $A_\theta(q-\delta)$ por la separación $>r$ del testigo. Por consiguiente
$$
                        q-\delta\le G_U(\theta)\le q.
$$
Si el testigo admite $\lambda(\xi^*)>\lambda(\xi)+b_n$, para todo $\theta'>\theta$ se tiene
$$
         G_U(\theta')\ge G_U(\theta)+(\theta'-\theta)b_n/2 .
$$
Se compara $N(\theta')$ usando $\xi^*$ y se acota el cambio del supremo en $U$ con la mayor pendiente posible en $U$. La diferencia de pendientes es al menos $b_n/2$. En consecuencia dos inclinaciones que tienen este tipo de testigo en $U$ distan a lo sumo $2\delta/b_n$. El caso del signo inverso da lo mismo hacia la izquierda. Para una celda $U$ el conjunto de inclinaciones admisibles tiene longitud exterior a lo sumo $4\delta/b_n$.

## 4. Promedio en la inclinación

Probamos primero (1). Por §2 y unión, basta acotar la esperanza de la suma de las longitudes de los conjuntos de inclinaciones en $[-1,1]$ para cada prueba y dividir por dos. Los conjuntos de testigos pueden cambiar con la inclinación. Para calcular cada longitud construiremos celdas como en §3 válidas simultáneamente para todas las inclinaciones de esa prueba.

Sea $m=\lceil M\rceil$, con $M$ de [183, (2)]. Si $\xi\in A_\theta(q)$, su déficit $d=\max F-F(\xi)$ cumple
$$
                     d\le D+|\lambda(\xi)|+|\lambda(\xi^0)|,
                                    \qquad \xi^0\in A(0).
$$
Al completar por geodésicas y usar [183, (4)] se obtiene $d\le D+C_B(1+M+\sqrt d)$ y de aquí $d\le C_{B,D} m$. Esto vale para todos los $\xi,\xi^*$ y todas las pruebas con $|\theta|\le1$.

Por [183, (6)] con las constantes ajustadas a $D$,
$$
                    |\lambda(\xi)|\le C m\,2^{-n/2}.
$$
Lo mismo vale para $\xi^*$. Para que se cumpla (3) es necesario $2^{n/2}\le C m n^2/r$ y por tanto $2^n\le C(m/r)^4$. El número total de pruebas posibles está acotado por un polinomio en $m/r$.

Por [188, (1)] todas las listas posibles de testigos están cubiertas por $\exp(C N_*(m,r))$ bolas de radio $r/4$ en norma del máximo después de centrar. Para cada prueba dividimos cada bola según los intervalos de longitud $b_n/2$ que ocupa $\lambda$ dentro de ella. Se necesitan a lo sumo $C(1+r/b_n)$ celdas por bola porque $\lambda$ es $2$-Lipschitz. Aplicamos §3 en cada celda. La suma de las longitudes sobre todas las pruebas es a lo sumo
$$
                           C\delta\exp(C N_*(m,r)).                \tag{4}
$$
Se absorbieron los factores polinómicos en $m/r$ y los factores $1/b_n$ en la exponencial, usando la restricción del número de niveles. Las coberturas pueden elegirse con el $m$ aleatorio porque se está acotando la longitud para **una realización fija** y para el intervalo completo de inclinaciones.

Por la cola de $M$ de [183, (2)],
$$
             \mathbb E\exp(C N_*(\lceil M\rceil,r))
                                  \le C'\exp(C' r^{-3}\log(2/r)).
$$
En detalle, para $m\le r^{-4}$ se usa $\log(2m/r)\le5\log(2/r)$ y $C N_*(m,r)\le \eta m^{3/2}+C_\eta r^{-3}\log(2/r)$ por el producto de dos factores. Para $m>r^{-4}$ se acota $N_*(m,r)\le C m^{9/8}\sqrt{\log(2m)}\le\eta' m^{3/2}+C_{\eta'}$. Tomamos los coeficientes del exponente $3/2$ suficientemente pequeños. Esto prueba (1).

## 5. Condición de cubrimiento a escala fija

Para (2) se fija ahora $m$ determinista y se paga una vez el fallo $M>m$. En $M\le m$, a inclinación cero, basta buscar los testigos para $2^n\le C(m/r)^4$ y en uniones de a lo sumo $\exp(C N_*(m,r))$ bolas deterministas de radio $r/8$ de [188], con el mismo centrado. Quitamos después la condición sobre $M$ y consideramos sólo los eventos con esas restricciones de niveles y bolas.

Para cada prueba, la probabilidad a inclinación cero con $\xi$ en la unión es igual a la probabilidad a inclinación $\theta$ con $\xi$ en la unión trasladada en $\theta v/2$ por §2. El conjunto de todas esas traslaciones para $|\theta|\le1$ se cubre por $C_B/r$ bolas de radio $r/8$ en norma del máximo. En efecto $\|v\|_\infty\le\sqrt{(t-s)Q(v)}$ por Cauchy y $Q(v)\le t-s$ por [186, (2)] y su prueba. Por consiguiente, para una prueba dada los testigos a todas las inclinaciones caen en una misma unión determinista de bolas de radio $r/4$ de cardinal a lo sumo $(C_B/r)\exp(C N_*(m,r))$. La primera traslación es de la familia de centros por el vector común a todas las listas en la ley inclinada. No se supone que el evento $M\le m$ quede invariante.

Se usa el argumento de celdas de §4 y se obtiene (4) con $m$ determinista para esas búsquedas, absorbiendo también $C_B/r$. Se añade la cola de $M$ y se obtiene (2).

## 6. Niveles de discontinuidad

En el evento de compacidad de [183], $q\mapsto\mathcal C_z(q)$ es continua por la derecha para la distancia de Hausdorff por compacidad de los conjuntos anidados en un intervalo acotado y porque su intersección al bajar hacia $q$ es $\mathcal C_z(q)$. En $q>0$ el límite izquierdo es la clausura de la unión inferior, por la misma compacidad. Hay un salto en $q$ precisamente cuando existe una curva de déficit $q$ que es un mínimo local, en sentido no estricto, del déficit en la norma uniforme. En efecto hay salto si y sólo si alguna curva de $\mathcal C_z(q)$ está a distancia positiva de todas las de déficit estrictamente menor que $q$.

Para todo conjunto determinista $S\subset(0,\infty)$ de medida de Lebesgue cero, con probabilidad uno **no hay saltos en $S$**. Para verlo se restringe $S$ a $[1/j,j]$ y se fijan $j\ge1$ entero y $0<r\le1$. Se cubre la restricción por intervalos abiertos $(q_i-\delta_i,q_i)$ de suma de longitudes arbitrariamente pequeña, con extremos en $(0,j+1)$. Un salto de tamaño $>r$ en la restricción implica alguno de los eventos $E(q_i,\delta_i,r)$ por inclusión. Aplicando (1) y luego tomando la unión numerable en $j$ y en $r$ racional se obtiene la afirmación. Así los posibles valores positivos de mínimos locales evitan simultáneamente cualquier conjunto nulo prefijado.

El argumento trata puntas deterministas y no excluye saltos en niveles aleatorios. Las dos probabilidades de (1) y (2) son uniformes en los parámetros deterministas indicados.
