# Parejas con exigencias intermedias y borde exacto

**15 de diciembre de 2026. Objetivo A.** En una franja donde el costo total sigue por debajo de la raíz cuadrada de la pendiente, se puede combinar el casi empate con requisitos de [252] y los intervalos de llegada de [141] sin restringir la posición de las visitas previas. Esto permite separar la pareja vecina en el propio corte del árbol.

## 1. Cota por distancia

La raíz determinista tiene $M$ filas independientes de Poisson de tasa uno y duración $M\lambda$, con $\ell^{1+c}\le M\le\ell^P$, $c>0$, $P$ fijo y $\lambda/\ell$ en un compacto de $(0,\infty)$. Sea $Q$ un intervalo determinista de $H\le\ell^{3/2-\zeta}$ filas, $\zeta>0$ fijo, con márgenes de proporción positiva fija en la raíz. Sean $i<j$ en $Q$, $h=j-i$ y $S\subseteq Q\setminus\{i,j\}$ **determinista**. Usamos [117, (1)] y anulación conjunta en inviabilidad. Para todo $\epsilon>0$,
$$
       \mathbb E|\delta(i,j\mid S)|\le C_\epsilon\ell^\epsilon
       \begin{cases}
                 \ell^{-2},& h=1,\\
                 \ell^{-5/2}h^{-1/3},& h\ge2 .
       \end{cases}                                                 \tag{1}
$$
La constante admite dependencia de los márgenes y parámetros fijos. No se afirma una cota para el máximo en $S$ en la segunda línea.

Escribimos $D=\sqrt\lambda$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $\Lambda=\log(2+M^2\lambda)$, $m_0=\lceil\Lambda^{12}\rceil$ y $K$ para polilogaritmos variables de $\ell$. Salvo una excepción de potencia arbitraria, el presupuesto global y el de omisión de [127, §2] dan para todo $S'\subseteq Q$
$$
  0\le D_{S'}\le D_Q\le
    C H/\ell+C_\theta\ell^\theta(1+\sqrt{H/\ell})=o(D),
     \qquad 0<\theta<\min(\zeta/4,1/20).
$$
Se tienen duraciones comparables en las bandas de altura comparable a $m_0$ por [08, (2)]. En cada banda se pueden imponer todas sus visitas entre los cortes del óptimo con pérdida frente al libre local de a lo sumo $K$, por la reparación explícita de [127, §2]. Así los déficits locales de los óptimos y los incrementos de costo por una exigencia más están acotados por $K$. En particular $|\delta|\le K$. Las excepciones se integran usando los momentos polinómicos del total de marcas.

Para $h=1$ sirve [127, (1)] con su extensión a $S$ arbitrario. Si $h\ge2$ se tiene
$$
          \mathbb E|\delta(i,j\mid S)|\le C_\eta\ell^{-5/2+\eta}
                            \qquad(\eta>0) .                       \tag{2}
$$
En efecto en [141, §2] la única aplicación de $H\le\ell$ es la cota $D_Q\le D$ del primer punto, que acabamos de comprobar. El resto de §2 sólo usa los márgenes de la raíz, duraciones y listas a déficit $D$. En las dos bandas o la banda común quedan los déficits locales $K$ y la distancia de pesos $\le K$ entre los óptimos del lado mayor de [117, (1)], que son disjuntos en las filas intermedias y proporcionan las dos omisiones. Los gradientes de [141, §3] usan sólo ese presupuesto local. En la comparación de [141, §§4–5] se mantienen fijos todos los requisitos, incluido el de la fila del intervalo reservado si lo hay. El máximo obligado a permanecer en esa fila aumenta como constante más la cuenta cuando ésta es positiva. El otro máximo, que evita la región, queda fijo. El número de problemas en la comparación no crece con $|S|$. Por tanto valen los precios (4) y (6) de esa nota y la misma integración da (2). Para $2\le h<\ell^\gamma$ esto basta tomando $\eta=\epsilon/2$ y $0<\gamma<\min(\epsilon,1/10)$.

## 2. Amplificación en presencia de requisitos interiores

Queda $h\ge\ell^\gamma$. Si la diferencia es no nula usamos los mismos dos óptimos para los dos fines de [252, §2]. En efecto ambos satisfacen $S$ y están a distancia $\le K$ de $L_S$. Ambos tienen déficit libre $o(D)$ en la raíz. Por restricción entre sus propios cortes conservan este último presupuesto en el tercio central, donde tienen pendiente comparable y son disjuntos en marcas. Por [08, §§2–3] como en [127, §2], hay una frontera $f$ de la malla determinista de $O(K)$ cortes internos con separación $\ge a w_h/\Lambda^3$ para una constante $a>0$. No hace falta reoptimizar ni retirar ninguna de las visitas de $S$. Las bandas de omisión y la de amplificación $V$ de $m_0$ filas inmediatamente posterior a $f$ son disjuntas.

Fijados $f$ y una celda $I$ de entrada de ancho $m_0\lambda$, usamos los máximos $P_n,P_*$ de [252, §3] con **todo** $S$. La otra cadena atraviesa $V$ fuera de la ampliación $J_I$ por la separación y las duraciones. Ambas son admisibles en sus clases y los máximos están entre $L_S-K$ y $L_S$. Aun si $S$ exige todas las filas de $V$, en el acoplamiento por prefijos de la lista uniforme en $V\times J_I$ de longitud poissoniana de media $5m_0^2\lambda$, se tiene lo siguiente.

* El problema que evita $J_I$ es independiente de la cuenta. El máximo con entrada en $I$ y duración en $[m_0\lambda/2,2m_0\lambda]$ es no decreciente. Al añadir puntos en la fila activa de un óptimo existente se preservan todos los requisitos, sin mover cortes. Los aciertos tienen probabilidad condicional al menos $1/(10m_0)$ por punto. Así con $l_0=\lceil m_0^3 K\rceil$ y la misma unión de Chernoff que en [252, §3], hay a lo sumo $l_0$ índices en el rango central con $|P_n-P_*|\le K$ y ambos finitos, fuera de fallo de potencia arbitraria.
* Para cada uno de los $\lfloor D\rfloor$ incrementos se conservan los dos testigos de separación con déficit libre $\le2D$, porque el libre sube a lo sumo en el número de puntos nuevos. En las bandas de omisión se conservan los testigos con los mismos cortes y déficits locales. Las listas de la imagen por tanto sirven. En este paso se comparan los **libres**, sin postular una cota para el aumento del máximo con requisitos al retirar puntos.

El cociente de masas y la multiplicidad por índice imagen dan exactamente [252, (4)] con el ensayo de [127, (2)]. Tras truncar las tres listas a $\ell^\rho$, el ensayo de omisiones cuesta $\le K\ell^{-2+2\rho}$ dado el exterior de sus bandas. La cuenta de celdas de entrada cuesta $\ell^\rho$. Remuestreadas las dos bandas, la separación se conserva con déficit $KD$ salvo fallo arbitrario conjunto. La separación en la copia es condicionalmente independiente del ensayo antiguo y cuesta sin condicionar $\le KD/s_h$ por [119, (1)]. Como en [252, §4], esto acota la esperanza en [252, (4)] por $C_\rho K\ell^{-2+4\rho}D/s_h$ más una excepción arbitraria. Multiplicando por $C l_0/D$, sumando sobre $f$ y pagando el tope de $|\delta|$ se obtiene (1) al fijar $0<\rho<\epsilon/8$.

## 3. Sumas y signo del borde

Sea $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$. Si $Q$ se divide en dos intervalos consecutivos $A,J$ no vacíos, $r=\max A$, entonces
$$
 \begin{aligned}
    \delta(A,J)-Z_r &=
        \sum_{\substack{i\in A,\ j\in J\\j-i\ge2}}
                    \delta(i,j\mid[i+1,j-1]),\\
   \mathbb E|\delta(A,J)-Z_r|&\le C_\epsilon\ell^{-5/2+\epsilon}
                                      |A||J|H^{-1/3}.             \tag{3}
 \end{aligned}
$$
En efecto en [117, (2)] se empieza por $r,r+1$ y se recorren las dos listas hacia afuera. Para cada fila de la lista más corta la suma de $h^{-1/3}$ es $\le C H^{2/3}$, y la larga tiene al menos $H/2$ filas. Por [142, (2)], que es algebraica, o telescopando el mismo cálculo,
$$
   \mathbb E\left|D_Q-\sum_{i\in Q}c_i+
                       \sum_{i,i+1\in Q}Z_i\right|
       \le C_\epsilon\ell^{-5/2+\epsilon}H^{5/3}.                  \tag{4}
$$
En (4) basta sumar a lo sumo $H$ términos por distancia. Las igualdades valen también con la anulación conjunta.

En el árbol de [369] se puede por tanto bajar hasta hojas unitarias conservando el borde exacto en los padres con $H\le\ell$. Para cualquier $0<\Gamma<2/3$ y $H=\ell^{1+x}$, la razón del precio de (3) a $P_H=H\ell^{-11/6-\Gamma}$ es $\le C_\epsilon\ell^{\epsilon+2x/3+\Gamma}$. Hasta $x=-3\Gamma/2$ se tiene el costo requerido. Para alturas mayores se debe volver a controlar la interacción por otros medios. Al soltar allí el borde se paga por fila $O(\ell^{-2}/H)$ bajo las medias de [265, §2]. Esto cabe para $x\ge-3\Gamma/2$ si $\Gamma\le7/15$, pues $2+1-3\Gamma/2\ge11/6+\Gamma$. El cálculo sólo retira la obstrucción de las hojas de [369], sin mejorar por sí mismo el resto de la forma. $\square$
