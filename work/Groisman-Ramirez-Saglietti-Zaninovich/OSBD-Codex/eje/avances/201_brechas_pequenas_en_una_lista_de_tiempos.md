# Brechas pequeñas en una lista de tiempos

**14 de diciembre de 2026.** Acotamos el suceso de que en una ventana de tiempo se acerquen sucesivamente pares de líneas RSK dados. Se admite que los tiempos de las brechas coincidan. Cada familia de tiempos muy próximos fuerza varias brechas pequeñas en un mismo tiempo, donde se puede usar [200]. Esto evita perder una potencia al sumar sobre la posición relativa de las pruebas.

## 1. Listas de índices

Sean $k\ge2$ fijo y $F\subseteq\{1,\ldots,k-1\}$. Definimos
$$
 \begin{split}
    Q(F)&=\#\{(p,q):1\le p<q\le k,\
                             \{p,\ldots,q-1\}\subseteq F\},\\
    B(F)&=|F|+2 Q(F).
 \end{split}
$$
Así $B(F)$ es el grado del producto $\mathcal P_F$ de [200, (1)]. Si las componentes de $F$ en el orden entero tienen longitudes $b_j$, entonces $Q(F)=\sum_j b_j(b_j+1)/2$.

Sea $\omega=(i_1,\ldots,i_m)$ una lista de índices de $\{1,\ldots,k-1\}$, $m\ge1$. Para toda sublista contigua no vacía $D$ de la lista, escribimos $m_D$ para su longitud, $F_D$ para el conjunto de sus índices distintos y $B_D=B(F_D)$. Suponemos que
$$
                         m_D\le Q(F_D)                            \tag{1}
$$
para toda $D$, incluida la lista entera. Por ejemplo $(1,2,1)$ cumple (1) con $B_\omega=8$. En general $m\le k(k-1)/2$.

## 2. Enunciado y redondeo

Tomamos $0<\alpha<1/2$, $L=\log(2/\alpha)$, $n,\lambda,S,W,I$ y $A$ como en [199, §1], en particular $\log n\ge L^{14}$. Fijemos $A'\ge1$ y una ventana determinista $J_0\subset I$ de longitud $\le fW$, $\alpha^2\le f\le1$. Buscamos tiempos $t_1\le\cdots\le t_m$ en $J_0$ tales que
$$
                       G_{i_j}(t_j)\le L^{A'}\alpha S
                                   \quad(1\le j\le m).
$$
Se admiten límites laterales. La probabilidad de que existan se acota por
$$
                      L^C\alpha^m f^{(B_\omega-m)/2},             \tag{2}
$$
con $C$ fijo según $k,A,A'$. Vale la misma cota para una ventana de longitud $\le L^{A'} fW$ cambiando $C$. En particular para $(1,2,1)$ el precio es $L^C\alpha^3 f^{5/2}$.

Fijamos $P=100(k+1)^3$ en [199], agrandando $A$ si hace falta para dejar margen de una unidad $W$ alrededor de la ventana. Redondeamos los tiempos por defecto a una malla de paso $\alpha^2 W$. Se conserva el orden y el número de valores posibles es $\le C L^{A'} f/\alpha^2$. En [199, (2)] el error en la brecha al redondear es $\le L^C\alpha S$ simultáneamente salvo fallo $O(\exp(-P L))$. Para aplicar [199] con una lista de ventanas nos bastarán centros en esta malla y parámetros de semilongitud con $O(L)$ escalas distintas en $[\alpha,1]$ para $\rho$ en [199, (1)]. Todo ello se fija antes de observar el proceso.

## 3. Árbol de una lista de tiempos fijos

Fijemos la lista de malla resultante, todavía llamada $t_1,\ldots,t_m$. Tomamos como escalas $\alpha,2\alpha,4\alpha,\ldots$ hasta antes de uno, y uno. Para un salto de tiempo $d\ge0$ denotemos por $r(d)$ la mayor escala que no excede
$$
                    \min(1,\max(\alpha,\sqrt{d/W})).
$$
Sobre la lista completa se forma un árbol binario de sublistas contiguas. Cada nodo $D$ de longitud al menos dos se divide en la mayor separación $t_{j+1}-t_j$ interna, tomando la primera en caso de empate. Al nodo se asigna $r_D=r(t_{j+1}-t_j)$ y a cada hoja se asigna $\alpha$. La escala no aumenta hacia los descendientes. Todas las ramas, longitudes e índices están fijados por los datos deterministas de la lista de malla.

El representante de $D$ es su primera posición en la lista, digamos $j$. Por el módulo [199, (2)], en su evento simultáneo la búsqueda exige
$$
                     G_i(t_j)\le L^C r_D S\quad(i\in F_D).        \tag{3}
$$
Si $r_D<1$ la distancia entre dos tiempos de $D$ es a lo sumo $4m r_D^2 W$. Para $r_D=1$ es a lo sumo $C L^{A'}W$. En ambos casos se aplica el módulo a una brecha sumando los errores de las dos líneas, con cancelación de sus pendientes, y subdividiendo si la distancia supera $W$. Queda una potencia fija de $L$. Para una hoja basta la prueba en su tiempo redondeado.

Los nodos representados por $j$ están anidados. Llamemos $D(j)$ al mayor de ellos, y $p_j$ a la escala de su padre, con $p_1=1$ si $D(j)$ es la raíz. Para $j>1$, $D(j)$ es hijo derecho y se tiene
$$
              p_j=r(t_j-t_{j-1}).
$$
En particular si $p_j>\alpha$ entonces $t_j-t_{j-1}\ge p_j^2 W$.

## 4. Precio a tiempos fijos

Para cada $i\in F_{D(j)}$ sea $r_{j,i}$ la menor escala de los nodos representados por $j$ que contienen ese índice. Por (3) se pide $G_i(t_j)\le L^C r_{j,i}S$. Conservamos estas pruebas y descartamos el evento de módulo. Se tratan los representantes $j=m,m-1,\ldots,1$ en ese orden.

Cuando $p_j=\alpha$, todas las razones $r_{j,i}/p_j$ son uno y se puede descartar la prueba. En otro caso se aplica [200, (2)] con centro $t_j$ y parámetro $\rho=p_j$. Las condiciones aún no examinadas están en los tiempos $t_b$ con $b<j$, exteriores a la semiventana por la separación de §3. Así como factor del precio de las pruebas restantes se obtiene
$$
               L^C\,\mathcal P_{F_{D(j)}}
                       \big((r_{j,i}/p_j)_{i\in F_{D(j)}}\big),
$$
además del error aditivo $C\exp(-P L)$. Las potencias de $L$ en los umbrales se han absorbido usando el grado acotado del producto. No se exige disjunción entre las ventanas usadas en distintos pasos, pues la prueba ya estimada se elimina de la probabilidad que se tratará a continuación.

Se escribe $p_D$ para la escala del padre de $D$, igual a uno en la raíz. El producto de los factores $\mathcal P$ es exactamente
$$
           \prod_D(r_D/p_D)^{B_D}
                  =\alpha^{3m}\prod_{D\ {\rm interno}}
                                      r_D^{B_D-B_{D_-}-B_{D_+}},  \tag{4}
$$
con $D_-,D_+$ los dos hijos. Para comprobarlo consideremos la rama de nodos representados por $j$, de $D(j)$ a la hoja $j$. En el primer producto de [200, (1)], la razón de cada índice es el producto de las razones sucesivas $r_D/p_D$ hasta el último nodo de la rama cuyo soporte contiene el índice. 

Para un par $p<q$ de partículas conectado en $D(j)$, el máximo de las razones de los índices $p,\ldots,q-1$ corresponde al último nodo de la rama en que se conservan **todos**. Así se obtiene el mismo producto de razones de escalas para el par, con potencia dos. Cada nodo $D$ contribuye con exponente total $|F_D|+2Q(F_D)=B_D$, y cada hoja tiene $B_D=3$. Esto prueba (4), incluyendo la rama de un solo nodo y los casos de escalas iguales.

## 5. Suma sobre las listas

Fijadas la forma del árbol y las escalas de los nodos internos, hay a lo sumo
$$
         L^C(f/\alpha^2)\prod_{D\ {\rm interno}}(r_D/\alpha)^2
$$
listas de tiempos. En efecto la primera posición tiene $O(L^{A'}f/\alpha^2)$ posibilidades y cada uno de los $m-1$ saltos determina el corte de un nodo interno. Si su escala es $r_D<1$, la separación de tiempos es $\le4r_D^2 W$ y se admiten los ceros. Si vale uno hay a lo sumo $C L^{A'}/\alpha^2$ posibilidades. Hay sólo $L^{O_k(1)}$ asignaciones de escalas y de forma de árbol.

Multiplicamos por (4). Para una asignación obtenemos, aparte de las potencias de $L$ y errores aditivos,
$$
              \alpha^m f\prod_{D\ {\rm interno}}r_D^{c_D},
               \qquad c_D=2+B_D-B_{D_-}-B_{D_+}.
$$
Los exponentes individuales no tienen por qué ser positivos. Pero la suma de los exponentes sobre el subárbol de todo nodo interno $D$, contándolo a él, es
$$
        2(m_D-1)+B_D-3m_D=B_D-m_D-2\ge0.                         \tag{5}
$$
La desigualdad usa (1) y $Q(F_D)+|F_D|\ge2$. Como las escalas no aumentan hacia las hojas, cada cociente de escala de un nodo interno distinto de la raíz por la de su padre se puede acotar por uno en el producto, usando como exponente esa suma de subárbol.

La escala raíz es $\le C L^{A'/2}\sqrt f$ y queda elevada a la potencia $B_\omega-m-2$. Se obtiene (2). Si $m=1$ el producto es vacío y $B_\omega-m-2=0$, con el mismo resultado. Los errores $C\exp(-P L)$ pagados en la iteración y el fallo inicial son absorbibles incluso al sumar en todas las listas. En efecto hay a lo sumo $L^C\alpha^{-2m}$ listas, cada iteración tiene longitud $m$, cada precio adicional sin errores es $\le L^C$ y el lado sin logaritmos de (2) es $\ge\alpha^{B_\omega}$.

El cálculo cubre todos los empates de tiempos. La condición combinatoria (1) es suficiente. En la demostración sólo se requiere (5) en los nodos internos y una cota fija de la longitud.
