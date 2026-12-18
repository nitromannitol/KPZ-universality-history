# Sustitución de una corona espacial ante el exterior observado

## 1. Una sucesión de vectores finitos

Tomemos los exponentes de [pesos](pesos.md) y elijamos
$$
              0<\beta<\min(1-\delta,\gamma,\theta)/200.
$$
En cada tamaño diádico $r=2^j$, $j\ge0$, dividimos los intervalos $[-2r,-r]$ y $[r,2r]$ cada uno en $\lceil r^\beta\rceil$ intervalos con extremos enteros, de longitudes que difieren a lo sumo en uno. Sea $\mathcal I_r$ la lista de estos intervalos, ordenados de izquierda a derecha. A $I=[u,v]\in\mathcal I_r$ le corresponden
$$
 \begin{gathered}
        X_I=h_v-h_u+\rho(v-u),\qquad
        Z_I=\sqrt\chi\,(\mathcal B(v)-\mathcal B(u)),\\
        U_I=X_I+r^{1/2-2\beta}N_I,\qquad
        V_I=Z_I+r^{1/2-2\beta}N'_I .
 \end{gathered}
$$
La primera ley es la de equilibrio ordinario con ruidos $N_I$ normales estándar independientes entre sí y del perfil. En la segunda $\mathcal B$ es browniano bilateral estándar con $N'_I$ también normales estándar independientes entre sí y de $\mathcal B$. Usamos $U_r,V_r$ para los vectores y $U_{>n}$ para la sucesión de tamaño estrictamente mayor que $n$. La ley de todos los $V_I$ es producto.

Para $n$ diádico se tiene
$$
 d_{\rm TV}\big(\mathcal L(U_n,U_{>n}),
                   \mathcal L(V_n)\otimes\mathcal L(U_{>n})\big)
                       \le C n^{-4\beta}.
 \tag{CoronaExterior}
$$
Se conserva el exterior **con su ruido de observación**, y la comparación controla simultáneamente las dos mitades del anillo. No se afirma independencia aproximada respecto de todos los gradientes enteros exteriores.

## 2. Un test del exterior a resolución variable

Trunquemos el exterior a tamaños $\le M$ con $M\ge n$ diádico finito. Sean $a_i$ las posiciones distintas ordenadas de todos los extremos de las celdas con $n\le r\le M$. Las celdas son exactamente las brechas consecutivas excepto la central $[-n,n]$. Sea $F$ una función medible de los vectores observados con valores en $[0,1]$. Se define para $z\in\mathbb R^m$
$$
       G(z)=\mathbb E F\big(
        (\sqrt n(z_{i+1}-z_i)+r^{1/2-2\beta}N_I)_{I=[a_i,a_{i+1}]}
                         \big),
$$
usando sólo las celdas y su tamaño $r=r(I)$. Al mover las posiciones se mantienen las etiquetas de los vértices y de cada celda. El test $G$ sigue siendo el mismo aunque se igualen algunas posiciones. Al colocar $z_i=(h_{a_i}+\rho a_i)/\sqrt n$ se obtiene el test deseado tras integrar el ruido.

Usamos (PesosDerivadas) con
$$
       w_i=\sum_{I:\ a_i\ {\rm extremo\ de}\ I}
                    \sqrt n\, r(I)^{-1/2+2\beta}.
$$
Cada derivada es una suma de derivadas en las variables de las celdas incidentes con factor $\sqrt n$. Las normas integrales de las derivadas gaussianas, incluso para derivadas repetidas, prueban las cotas con $C_e$ universales. La invariancia es inmediata. Por sumación geométrica
$$
 \begin{aligned}
       W&\le1+C\sqrt n\sum_{r\ge n}r^{-1/2+3\beta}\le C n^{3\beta},\\
 \sum_{|a_i'|>n^{1+\theta}}w_i
       &\le C\sqrt n\sum_{r\ge n^{1+\theta}/4}r^{-1/2+3\beta}
             \le C n^{-\theta/2+3\beta(1+\theta)}
             \le n^{-\theta/4}
 \end{aligned}
$$
para $n$ grande y $|a_i'-a_i|\le 4n$. Los tamaños en estas sumas son diádicos. Se obtiene la misma verificación si se dejan de observar las celdas de tamaño $n$ manteniendo todos los vértices.

## 3. Abrir sólo las celdas del anillo

Consideremos la configuración de vértices en la que **todas** las brechas correspondientes a celdas de tamaño $n$ valen cero. La brecha central conserva su longitud $2n$, las de tamaños mayores conservan las suyas y mantenemos fijo el primer vértice. Para llegar a las posiciones originales se abren las brechas de tamaño $n$ una unidad por vez con los traslados de [pesos](pesos.md). Son $2n$ unidades en total, con a lo sumo $2\lceil n^\beta\rceil l$ pasos que parten de brecha menor que $l$. En todo momento $|a'_i-a_i|\le2n$.

Con los promedios $Q_i(a')$ en los vértices, telescopamos (AbrirConPesos) desde la lista original hacia la contraída. En cada paso se usa el test convolucionado por las normales ya introducidas. El costo acumulado es
$$
                    C n^{9\beta}(n^{-\gamma}+n^\beta l/n).
$$
En cada extremo del telescopio se pueden reemplazar los promedios por los valores puntuales a costo $C W\sqrt{l/n}$ por los momentos difusivos y las primeras derivadas. En la lista contraída las diferencias en el anillo son cero. Cada traslación gaussiana de un grupo derecho sólo suma al incremento de la celda correspondiente en la lista de **diferencias consecutivas**. Por ende las brechas abiertas quedan con incrementos $Z_I$ independientes, independientes también de los incrementos exteriores que se evalúan en sus posiciones contraídas. Los ruidos de prueba se mantienen. Se obtiene el primer producto con ese exterior trasladado.

Para reponer la distribución exacta del exterior, repetimos el telescopio omitiendo del test las observaciones del anillo, con el mismo $F$ integrado ahora en $V_n$ independiente. Todas las aperturas gaussianas actúan como la identidad en este nuevo test. Esto compara las dos leyes exteriores al mismo costo. Las tres cantidades $n^{9\beta-\gamma},n^{10\beta+\delta-1},n^{3\beta+(\delta-1)/2}$ son $O(n^{-4\beta})$. Se demostró (CoronaExterior) para cada $M$ con cota independiente de $M$. Finalmente se aproxima un evento de la sucesión por cilindros en primera norma para la suma de las dos leyes, o se usa convergencia de martingalas. Esto prueba la comparación para todo el exterior.
