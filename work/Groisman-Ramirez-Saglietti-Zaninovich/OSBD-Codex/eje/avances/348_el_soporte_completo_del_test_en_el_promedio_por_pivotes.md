# El soporte completo del test en el promedio por pivotes

**15 de diciembre de 2026. Objetivo A.** Usamos [347, (6)] para conservar la probabilidad del soporte en todos los radios. Se gana un factor $\sqrt P$ frente al primer término de [249, (1)] y se absorbe el de las puntas cuando el test deja un margen de potencia en ambos lados.

## 1. Resultado

En la ley de [151, §1] con la extensión de [340, §3], tomamos $J$ de $H$ filas, con $\ell^{c_1}\le H\le\min(\ell^3,M\ell^{-c_2})$, márgenes de proporción fija en la raíz determinista de $M$ filas y tiempo $M\lambda$, $\lambda\asymp\ell$. Las columnas se leen como filas independientes de Poisson de tasa uno. Sean $l,g,m$ enteros deterministas y sea $|Y|\le1$ un test medible en los relojes hasta $l$ inclusive y desde $g$ inclusive, con
$$
           l+m\le\min J,\qquad g-m\ge\max J,\qquad m\ge\ell^{c_3}
$$
para $c_3>0$ fijo. Ponemos $P=\Pr(Y\ne0)$, $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $D=\sqrt\lambda$ y $p=(1+D)^{-2}$. Para todo $\epsilon>0$, con las convenciones de [151] sobre la canónica de últimos cruces y la inviabilidad,
$$
 \boxed{\displaystyle
 \left|\mathbb E Y
     \{D_J-\mathbb E D_J-\kappa_D p'(\lambda)(V_J-\mathbb E V_J)\}\right|
     \le C_\epsilon\ell^\epsilon q_H
                   \big(P H^{-2/3}+1/s_H\big).}                   \tag{1}
$$
El segundo término del lado derecho no lleva el factor $P$. La ley es ordinaria en la raíz. No se condiciona en el valor de $Y$.

## 2. Fallos de la lectura en una banda

Sea $I\subset J$ un intervalo de $h$ filas con retardo $r$ como en [339, §1], permitiendo $h\le\ell^3$. Así $r\le h$ crece como potencia fija, $l+r\le\min I$ y $\max I+r\le g$. Para cada $i\in I$ empleamos el pivote de [132, §1]. Con $\bar r=\lfloor r/2\rfloor$ y $n\le r^{2/3}\ell^{-\rho}$, $\rho>0$ pequeño fijo, consideramos $\mathcal A_{i,n,\bar r}$ de [131, §2] con umbrales polilogarítmicos fijos. Para todo $\alpha>0$ y $A_*>0$,
$$
  \Pr(\mathcal A_{i,n,\bar r},Y\ne0)
         \le C_\alpha\ell^\alpha P n^{3/2}/r+O_{A_*}(\ell^{-A_*}).
                                                                    \tag{2}
$$

En efecto el paso a fronteras fijas $i\pm\lceil4n\rceil\pm4$ de [131, §2] conserva la disjunción en $\lfloor\bar r/2\rfloor$ filas de uno de los lados, con cortes a distancia $\le K n\lambda$. El argumento determinista de [131, §1] con $d=D\sqrt n$ lleva a una salida común en esa frontera a presupuesto $K'd$. Se hace esto en cada orientación. Estas dos implicaciones se usan en la regularidad de la ley original con fallo arbitrario. Las dos franjas de [347, (6)] de altura $\lfloor\bar r/2\rfloor$ antes y después de la frontera están estrictamente entre $l$ y $g$, pues $n/r$ pierde una potencia. Se cumple $d/s_{\lfloor\bar r/2\rfloor}\le C\ell^{-\rho/2}$ y $d\ge c\sqrt\ell$. El test de soporte queda en el exterior. Esto da (2) tomando un margen menor en [347].

Si $n=n_0$ es el radio polilogarítmico inicial de [133, §2], para la omisión $O_{i+1}$ de la canónica obtenemos también
$$
 \Pr(O_{i+1},\mathcal A_{i,n_0,\bar r},Y\ne0)
       \le C_\alpha\ell^{-1+\alpha}P/r+O_{A_*}(\ell^{-A_*}).       \tag{3}
$$
Para ello repetimos [131, §3] en sus bandas polilogarítmicas. Se sustituye por una copia la banda de la omisión. El ensayo privado necesario para ella tiene precio condicional $\le K Z/\ell$, donde $Z$ se trunca a $\ell^{\alpha/4}$ con fallo arbitrario gracias a sus momentos de todo orden. En la ley de la copia la condición $\mathcal A$ da la disyunción de dos separaciones de cortes de [131, §3], en fronteras fijas a distancia polilogarítmica de $i$ y a presupuesto $K D$. Se trata de la disjunción en marcas a un lado con cortes a distancia $\le K\lambda$, permitiendo coincidencia. Al reoptimizar en la banda cambiada se preservan los cortes y la disjunción en esas filas como allí. El test no cambia al sustituir la banda. Por [131, §1] y [347, (6)] la disyunción en la copia intersectada con $\{Y\ne0\}$ tiene probabilidad $\le C_\alpha\ell^{\alpha/4}P/r$ más el error arbitrario. Los radios de las dos franjas siguen siendo $\asymp r$ y menores que $r/2$, por lo que no tocan los relojes leídos por $Y$. Dado el exterior, ese suceso no lee la banda privada antigua. Esto prueba (3) al multiplicar por el precio condicional truncado, retirando las regularidades y absorbiendo los polilogaritmos.

## 3. Pivote, media y radio doble

Usamos la medida sin normalizar $d\nu_{i,z}\,dz$ de [249, §2] que abreviamos a $d\nu$, los radios dobles desde $n_0$ hasta $n_*\asymp r^{2/3}\ell^{-\rho}$, con el retardo $\bar r$ de §2 en los fallos, y
$$
      W_j=\mathbf1_{\{U_j=V_j=0\}},\qquad
      W=\sum_{j=0}^{n_0}\big((j-1)_+-2pj+p^2(j+1)\big)W_j .
$$
Como en [249], $I_n$ indica que $n$ es el mayor radio bueno. Las variables $V_j$ de la fibra son distintas de las duraciones $V_I,V_J$. Para cada $i$ y toda potencia de fallo,
$$
 \begin{split}
  \int I_n\mathbf1_{\{Y\ne0\}}\,d\nu
      &\le C_\alpha\ell^{1+\alpha}P n^{3/2}/r+O_{A_*}(\ell^{-A_*})
                                             \qquad(n<n_*),\\
  \int I_{n_*}\mathbf1_{\{Y\ne0\}}\,d\nu
      &\le K\ell P+O_{A_*}(\ell^{-A_*}),\\
  \int |W|\mathbf1_{\{Y\ne0\}}\mathbf1_{\{\text{ningún radio bueno}\}}\,d\nu
      &\le C_\alpha\ell^{-1+\alpha}P/r+O_{A_*}(\ell^{-A_*}).
 \end{split}                                                       \tag{4}
$$
La segunda cota es [249, (2)]. Para la primera usamos el fallo del radio $2n$ y la implicación de [151, §2] de ese fallo a $\mathcal A$ en uno u otro lado, como en [133, (2)]. Se inserta por Mecke en la fila $i$, donde $W_0=1$. En la caja de salida ese suceso geométrico subsiste con umbral aumentado en una unidad, sin depender de la marca que se retire. Los saltos de desplazamiento cero son $\le K\ell$ salvo fallo arbitrario. La inserción no afecta al test, de modo que (2) basta. En la tercera cota se usa el fallo de $n_0$ y se inserta la marca de la fila $i+j$ para cada $W_j$. El término $j=0$ lleva $p^2$ y la misma cota de número de saltos. El de $j=1$ lleva $O(p)$ y a lo sumo un salto. Para $j\ge2$ el salto de la canónica omite $i+1$ y es único si existe para ese predecesor y ese desplazamiento. Así se aplican (2) y (3) con pérdidas menores, pues todas las marcas se insertan entre $l$ y $g$. Las excepciones de regularidad de la fibra se retiran como en [133, §2] antes del regreso por Mecke. Se paga con momentos del total de marcas cualquier excepción adicional al contar los saltos.

Sea $Y_n$ el representante constante en la fibra de [249, §2] en $I_n=1$. Su soporte coincide allí con el de $Y$ salvo en la parte de medida de potencia arbitraria de [132, (6)]. Las dos primeras cotas de (4) se mantienen para $Y_n$. Promediamos $W$ en la fibra entera como en [249, (3)], con la versión de cuatro letras de [340, §3] cuando $n>\ell$. Se tiene $n\le\ell^2$, y la media condicionada en la información de la fibra tiene módulo $\le Kp^2/n$ en $I_n$. Por tanto la contribución para $n<n_*$ es a lo sumo
$$
       C_\alpha K\ell^{-1+\alpha}P\sqrt n/r+O_{A_*}(\ell^{-A_*}).
$$
La suma geométrica usa $\sqrt{n_*}/r\le C r^{-2/3}$. El radio mayor cuesta $\le K\ell^{-1+\rho}P r^{-2/3}$ más la excepción por la segunda línea de (4). Al incluir la tercera línea y elegir $\alpha,\rho$ pequeños, para todo $\epsilon'>0$ obtenemos
$$
     \left|\int Y W\,d\nu\right|
        \le C_{\epsilon'}\ell^{-1+\epsilon'}P r^{-2/3}
                                          +O_{A_*}(\ell^{-A_*}). \tag{5}
$$
Los errores arbitrarios se mantienen aditivos, aunque $P$ sea muy pequeño. No se ha insertado la indicatriz del soporte dentro del promedio de $W$ en una fibra sin pasar primero al representante exterior.


## 4. Los dos bordes

En (5) sumamos sobre los predecesores $i\in I$, con el tiempo $z$ ya integrado. Tras Mecke no cambia $Y$ porque las filas de inserción son interiores a $(l,g)$. Al pasar de la suma de saltos a $N_I$, número de omisiones de la canónica en $I$, se obtiene
$$
 \left|\mathbb E\!\left[Y\{N_I-ph-p'(\lambda)(V_I-\lambda h)\}\right]\right|
       \le C_{\epsilon'}\ell^{\epsilon'} q_h P r^{-2/3}
                                   +O_{A_*}(\ell^{-A_*}).          \tag{6}
$$
En detalle, como en [133, §4] las omisiones que afectan las puntas están a distancia $\le n_0+1$ de ellas salvo fallo arbitrario. En [339, (2)] se usa para cada una la banda de nueve radios de tamaño $\lfloor r/30\rfloor$ contenida en $(l,g)$. Esto conserva el precio $C_{\alpha}\ell^{-1+\alpha}P$ más excepción. En efecto [136, (3)] sólo exige que el radio crezca como potencia y que su cociente por $M$ pierda una potencia. Los errores restantes de conteo y la tangente del libre en la duración real cuestan $K P(\ell^{-1}+p^2 s_h)$ en la regularidad, usando las cotas simultáneas de [08, §§1–2] con $K$ polilogarítmico. Este precio cabe pues $\ell^{-1}\le q_h h^{-2/3}$ y $p^2s_h\le C\ell^{-3/2}h^{1/3}$. Por momentos polinómicos podemos elegir la potencia del fallo final en (6).

Al pasar de $\kappa_D N_I$ a la suma de individuales $\sum_{i\in I}c_i$ se añade $C_{\epsilon'}\ell^{\epsilon'} q_h/s_r$ por [151, (3)] y [340, §3]. Aquí no se exige ganancia con $P$. Partimos $J$ en dos mitades redondeadas. Desde el borde exterior de cada mitad se asignan piezas de tamaños
$$
                 h_0,\ 2h_0,\ 4h_0,\ldots,
      \qquad h_0=\min(m,\lfloor H/8\rfloor),
$$
mientras quepan, añadiendo el sobrante a la última. Cada pieza de tamaño final $h$ admite $r=\lfloor h/8\rfloor$. En efecto, antes de la pieza que tenía tamaño $2^j h_0$ quedaban $m+(2^j-1)h_0$ filas de margen hasta el test, y el tamaño final es menor que $3\cdot 2^j h_0$. El margen al otro lado es al menos $\lfloor H/2\rfloor$. Todos estos retardos tienen una misma potencia inferior. Se suman $h^{1/3}$ y $h^{2/3}$ con costo $C H^{1/3}$ y $C H^{2/3}$ respectivamente, y las duraciones se suman en una sola canónica.

Así obtenemos (1) con $\sum c_i$ en lugar de $D_J$, centrando mediante el mismo cálculo para el test uno y $|\mathbb E Y|\le P$. La constante $\kappa_D$ está uniformemente acotada por [03]. Por [155, (4)] con [340, §3] el residuo centrado de $D_J-\sum c_i$ cuesta $C_\epsilon\ell^\epsilon q_H/s_H$, como se requería.

## 5. Aplicación a grupos separados cortos

En los datos de [152, §1] con $H\le\ell$, cargos nulos, $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, supongamos
$$
              m^3\ge H\ell^\omega,\qquad T_d=b s_H/d^2\le1
$$
para $\omega>0$ fijo. Sea $L_H=b^2q_H^2/s_m$. Para cada entero fijo $n\ge1$ se tiene
$$
 \boxed{\begin{split}
 |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\big[
      &T_d(d/s_m+T_d)q_H(q_H H^{-2/3}+1/s_H)\\
      &+L_H\big((d/s_m)^4+b/d+T_d^n\big)
                      +q_H^2 H^{-1/3} b/s_H\big].
 \end{split}}                                                       \tag{7}
$$
Usamos [156, §§2–6] con la selección de [339, §2] retirando $p_0=\max J-f+m$ filas. Se preservan [152, §2, propiedades 1–3] y la lista sigue fija en cada fibra buena de un nodo. En la prueba de [156, (4)] sólo se requiere que el selector sea fijo en la fibra y que, si $1-e_i^a\ne0$, no haya corte relevante en $I_i$. Entonces la diferencia de las lecturas con y sin $i$ de [156, (3)] es cero, incluso en las dos bases correspondientes a $\Delta_k$ y en la lectura de duración. Los demás filtros de admisibilidad de los productos no cambian. El número de índices seleccionados y de sus intervalos consecutivos mantiene las cotas de [156, §2] pues $p_0\asymp H$. Así se conservan [156, (5)–(7)], con la detección en los relojes de la raíz original. En particular la duración de orden $j$ se paga con un factor adicional $T_d^{j-1}$ respecto del último término de (7).

Toda suma seleccionada no nula de orden positivo requiere un nodo seleccionado de peso no nulo. Por [339, §2] y el mismo razonamiento de [250, §3] el suceso que cubre simultáneamente tales nodos tiene precio $C_\alpha\ell^\alpha q_H$. Para la suma simple se aplica [346, (6)] como en [345, §3] con $g$ prolongada por la misma regla interior. Para las de órdenes $2\le j\le n$ basta [156, (2)] pues $T_d^j\le T_d^2$. Los topes se aplican por truncado de la propia suma seleccionada, a pérdida arbitraria, conservando el soporte y su lectura hasta $f$ y desde $\max J+m+1$. Al dividir por el tope respectivo, (1) con $|J|\asymp H$ da la primera línea de (7) en [156, §6]. Se conserva el precio de media de potencia arbitraria al retirar las constantes por [156, (4)] y los momentos polinómicos. Esto prueba (7). $\square$
