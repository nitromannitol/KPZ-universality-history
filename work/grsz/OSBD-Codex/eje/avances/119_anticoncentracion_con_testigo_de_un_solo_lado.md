# Anticoncentración conservando una testigo que no tiene por qué ser óptima

**13 de diciembre de 2026.** Complemento de [08, (4)] adaptado al problema de [118]. La información que se conserva es una propiedad de existencia. No se elige una cadena distinguida y no se pide que la testigo sea una de las dos cadenas separadas.

## 1. Enunciados

Sean $M$ filas independientes de Poisson de tasa uno, $\ell^\gamma\le M\le\ell^P$, y una caja determinista de duración $T=M\lambda$, $\lambda\asymp\ell$. Fijamos $P,\gamma>0$ y un margen $0<\zeta<1/2$. Escribimos $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $\Lambda=\log(2+\ell)$ y $K$ permite constantes por potencias fijas de $\Lambda$. Un corte interior $k$ designa la frontera tras $k$ filas con $k,M-k\ge\zeta M$. Los extremos temporales admiten ambos límites laterales. Se puede cortar en el lado anterior o posterior de cualquier tiempo, asignando la marca si existe al intervalo correspondiente. Por finitud local, se puede realizar un lado en la celda vacía contigua. El máximo en una frontera es $L=\sup_z(C_k(z)+F_k(z))$, con $C_k$ el libre de las $k$ primeras filas hasta $z$ y $F_k$ el de las restantes desde $z$. Para las dos opciones en una marca se usa el mismo lado en ambas funciones.

Para $B\ge1$, sea $Z$ un suceso de la forma «existe una cadena de peso $\ge L-B$ que, con alguno de sus cortes, satisface una propiedad $\mathcal R$ en el prefijo hasta la frontera $k$». Precisamente $\mathcal R$ puede leer las marcas de las primeras $k$ filas, la restricción de la cadena a ellas, sus tiempos de corte hasta $k$ (incluida la salida en $k$) y datos auxiliares independientes prefijados. No puede leer el valor $L$ ni los relojes posteriores. Se suponen medibles los sucesos de existencia en el espacio completado. En las aplicaciones se usan desigualdades sobre listas finitas de marcas, tiempos y perfiles por tramos. En particular se admite exigir algo en una frontera anterior $f<k$. El prefijo puede completarse por el libre de la cara posterior.

Sea $\mathcal A_k(B,U)$ la existencia de dos cadenas de déficit $\le B$ con cortes en $k$ a distancia temporal al menos $U$. Si $1\le U\le w_M$, $B/\sqrt U\le\ell^{-\eta}$ con $\eta>0$ fijo, entonces
$$
        \Pr(Z\cap\mathcal A_k(B,U))
              \le K\frac B{\sqrt U}\Pr(Z)+O_A(\ell^{-A})           \tag{1}
$$
para todo $A>0$. Las constantes no dependen de $\mathcal R$.

Para una banda determinista $I$ de $h\ge\ell^{\gamma'}$ filas, $\gamma'>0$ fijo, con fronteras interiores, sea $\mathcal E_I(B)$ la existencia de dos cadenas de déficit $\le B$ disjuntas en marcas en $I$. Si $B/s_h\le\ell^{-\eta}$ y la propiedad sólo usa datos hasta una frontera anterior al interior de $I$, entonces
$$
           \Pr(Z\cap\mathcal E_I(B))
                    \le K (B/s_h)\Pr(Z)+O_A(\ell^{-A}).           \tag{2}
$$
Esto incluye $Z$ seguro y también la versión reflejada en que se conserva el sufijo. Todas las afirmaciones de probabilidad son para caja, banda y frontera deterministas.

## 2. Desplazar la cara que no contiene el test

Trabajemos en la regularidad simultánea de [08, (2)] y [07, (MC3)] con su alcance de corredor, usando [113, (10)] en la primera. Si $C_k(z)+F_k(z)\ge L-B$, entonces
$$
              |z-k\lambda|\le K w_M .
$$
En efecto las dos caras tienen alturas de proporción fija y $B\le s_M$. Se cubre el tiempo por celdas de longitud $l=U/10$. Las celdas que contienen tales $z$ tienen las dos vecinas completas y sus puntos en el corredor determinista de la cara posterior ampliado en $O(w_M)$. Al invertir tiempos y filas en ella se lee un perfil creciente. La regularidad de sus incrementos, con pendiente $1+\lambda^{-1/2}$, asegura para el total $n$ de saltos en las dos vecinas y el número $j$ en la primera en esa orientación
$$
                         n\asymp l,\qquad |2j-n|\le K\sqrt l .
$$
Si hace falta se subdividen las vecinas en un número acotado de piezas en unidades $w_{M-k}$. Se usó $l\gtrsim\ell^{2\eta}$.

En $Z\cap\mathcal A_k(B,U)$ tomemos la celda del corte de **una testigo de $Z$** en $k$. Una de las dos cadenas de la separación pasa a distancia $\ge U/2$ de ese corte y por tanto fuera de la terna. Al pagar el fallo de regularidad conservamos sólo la existencia en la celda y fuera de la terna, los límites de $n,j$ y el corredor. En particular no se requiere que la elección entre testigos sea canónica.

Para cada celda fijamos la cara anterior completa. En la cara posterior usamos [100, §2], cuya demostración condicional por RSK no requiere el rango de alturas de sus cotas de probabilidad. Se fijan las longitudes inferiores, la inserción terminal, el exterior de la terna en la primera longitud, los tiempos de los aumentos en la central sin la altura de base y $n$. Se generan dos listas de $n$ uniformes en las vecinas y se toman los primeros $j,n-j$, ordenándolos en cada una. El peso es binomial de parámetros $n,1/2$ multiplicado por el indicador de piso y normalizado. Se entiende la ley conjunta de reparto y listas, con el mismo normalizador para todos los repartos en los datos fijados.

Para $3B<d\le d_*=\lfloor\sqrt l/\Lambda^{C_1}\rfloor$ entero, con $C_1$ suficientemente grande, se aumenta $j$ en $d$. Hay $\gtrsim d_*$ elecciones. La masa binomial nueva es al menos una constante positiva por la antigua, por el producto de los $d$ cocientes sucesivos y la cota sobre $|2j-n|$. El perfil posterior aumenta exactamente en $d$ en la central y entre cero y $d$ en la terna, conservando el piso. No hay cambio fuera de la terna.

El nuevo máximo excede al antiguo en a lo sumo $d$ y en al menos $d-B$. La testigo de $Z$ mantiene su prefijo y sus cortes y puede usar el nuevo óptimo posterior desde el mismo corte, así que su déficit sigue siendo $\le B$. En particular $Z$ vale en la imagen. Todos los nuevos óptimos pasan por la terna.

Con los datos y las listas fijos, el supremo de $C_k+F_k$ en la central es afín en $j$ de pendiente uno y el de fuera de la terna es constante. En la fuente distaban a lo sumo $B$, dando $\le2B+3$ opciones al invertir desde cada imagen, pues el reparto inicial determina también $d$. Se paga así $K B/\sqrt U$ multiplicado por la probabilidad en la ley original de $Z$ junto con la condición de que todos los óptimos pasen en la terna. Esta última condición y $Z$ se leen sin los auxiliares de las listas. Al sumar sobre las celdas la multiplicidad en la imagen se acota por cuatro, tomando el corte de un óptimo cualquiera. Esto prueba (1).

Para (2), por [08, (2)] las duraciones de las restricciones a $I$ son comparables, pues $h^{-1/3}\sqrt{\Lambda+B/s_h}=o(1)$. Cada una tiene déficit local $\le B$ por sustitución. Por [08, §3] en el acierto simultáneo hay una separación $\ge c w_h/\Lambda^3$ en uno de $O(\Lambda)$ cortes deterministas de la banda. Basta (1) en esas fronteras con $\eta$ algo menor. Para intercambiar las caras se invierten los dos órdenes y los lados en el tiempo.

## 3. Número de celdas relevantes

Sea $k$ una frontera interior. Sobre una partición determinista en intervalos de longitud $1\le l\le w_M$, permitiendo recortes en los extremos, denotemos por $N_l(B)$ el número de celdas que contienen algún $z$ con $C_k(z)+F_k(z)\ge L-B$. Para $B\ge1$ y $B/\sqrt l\le\ell^{-\eta}$,
$$
                     \mathbb E N_l(B)^p\le C_{p,\eta}
                                       \quad (p\ge1).             \tag{3}
$$
La constante puede depender también de los parámetros de §1. La cota es uniforme en el origen de la partición. Verificamos la adaptación de [100, §4]. Se aumenta el exponente de excepción para pagar el número polinómico de celdas a la potencia $\lceil p\rceil$. En la misma regularidad de §2 las ternas de todas las celdas relevantes son completas y tienen las cotas de reparto de esa sección. En una clase de índices módulo ocho tomamos $j_0\le\lceil p\rceil$ celdas distintas y si son relevantes usamos los aumentos $d_*$ de la sección anterior en todas sus ternas a la vez. Las listas son independientes antes de los pisos y la normalización conjunta no cambia con los repartos. El perfil no varía entre ternas y todas las centrales escogidas pasan a superar al antiguo máximo. En la imagen las ternas elegidas son exactamente las $j_0$ de mayor supremo en la clase, estrictamente por encima de las no elegidas. La preimagen para una selección fija de índices es única a listas fijas, con costo de masas $\le C^{j_0}$. Integrando en la imagen y sumando selecciones se acotan los momentos factoriales hasta $\lceil p\rceil$, y después el momento de la suma de las clases. Los recortes del borde se pueden omitir en el acierto porque están fuera del corredor. Esto demuestra (3).

En particular si $u\le l/2$ cumple también $B/\sqrt u\le\ell^{-\eta}$, para una malla de paso $l$ de origen uniforme independiente en $[0,l)$,
$$
 \Pr\{\exists z:\ C_k(z)+F_k(z)\ge L-B,\ 
                    \operatorname{dist}(z,\text{malla})\le u\}
                              \le C u/l .                         \tag{4}
$$
Se cubre primero el conjunto de tales $z$ por las celdas relevantes de una partición **fija** de paso $u$. Cada una queda a distancia $\le u$ de la nueva malla con probabilidad $\le3u/l$. Se usa (3) con $p=1$ en la partición fija. Si se pide a la vez $\mathcal E_I(B)$ en una banda interior posterior a $k$, (2) se aplica para cada origen fijo de la nueva malla, tomando como propiedad la proximidad de la salida en $k$. Por tanto el lado derecho de (4) se puede sustituir en esa intersección por $K(u/l) B/s_h+O_A(\ell^{-A})$ bajo las hipótesis de (2).
