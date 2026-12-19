# 012 · Concentración gaussiana moderada para entradas Lipschitz

14 de diciembre de 2026, versión 2. Ley ordinaria del BD lateral en la recta. Usamos 001 y 002 v2, 004 v1, 005 v2, 009 v2 y el argumento de 010 v1 §2 que permite situar el árbol de pendientes por encima de cualquier $p<r_*$. El esquema de listas traduce el de notas/E §4 y avances/objetivo_2/forma/subcuadratica.md §§1–3 de la carpeta superior, copia del 14 de diciembre. Aquí la entrada es determinista, puede no ser afín y los bloques sucesivos tienen potenciales distintos. Nos interesa el centro exacto en tiempo finito y ambos signos del exponente.

## 1. Resultado

Sea $0\le p<r_*$. Se admite cualquier perfil determinista finito en cada sitio $f:\mathbb Z\to\mathbb R$ con $|f_{i+1}-f_i|\le p$. Escribimos $h^f_i(u)$ para las alturas que parten de ese perfil. Sean $A_i$ precios deterministas reales en un conjunto finito no vacío $J$, iguales a $-\infty$ fuera. Sea
$$
    M_t(A)=\max_i(A_i+h_i^f(t)),\qquad V_t(A)=\mathbb E M_t(A).
$$
Para $T\ge2$, $|J|\le T^k$ con $k$ fijo positivo y ambos signos,
$$
    \log\mathbb E e^{\theta(M_T(A)-V_T(A))}
       \le C\,\frac{\theta^2 T}{\log(2+T)},\qquad |\theta|\le T^{-1/3}.
 \tag{67}
$$
Las constantes sólo dependen de $p,k$. No se requiere controlar la distancia entre destinos. En los recintos de la prueba se usa $|J+[-b,b]|\le(2\lfloor b\rfloor+1)|J|$ para $b\ge0$, con la ampliación tomada en la recta entera. Se admiten $f,A$ variables con $T$ y, condicionalmente, entradas y precios conjuntamente independientes de la losa, centrando entonces en la media condicional dado el par. La uniformidad en precios no significa simultaneidad para una elección hecha después de observar la losa. El cociente $1/3$ del rango se puede reemplazar por cualquier $\epsilon>0$ fijo ajustando las constantes.

Por el orden de 001 §4 y las dos rectas de pendientes $\pm p$, todos los gradientes de $h^f$ se hallan entre los de esas rectas a la misma edad. En particular se tienen (24) y los testigos (25) para $h^f$ con constantes uniformes. El perfil inicial no exige estacionariedad espacial. El uso de un horizonte largo previo al bloque no altera los radios de los testigos, pues los parámetros de 004 §4 son uniformes en la edad y los fallos sólo consultan las cajas especificadas allí.

## 2. Una losa con futuro ya elegido

Fijemos $L\ge2$, $s\ge0$, $|J|\le L^a$ con $a>0$ fijo. Tomemos un ambiente de duración $s$ y una losa independiente de duración $L$. Al procesar hacia atrás la segunda losa desde $A$ se obtiene la lista $R_L A$ de 002 §2 en unidades sin escalar. Por composición
$$
         U=V_s(R_L A)=\mathbb E[M_{s+L}(A)\mid\text{segunda losa}],
          \qquad \mathbb E U=V_{s+L}(A).
$$
Mostramos que uniformemente en $s,A,f$,
$$
                       \operatorname{Var}U\le C_a L/\log(2+L).
 \tag{68}
$$

Usamos los bits de 005 §2 sólo en la segunda losa y medimos los tiempos de sus celdas desde el comienzo de ésta. En (25) se permite este cambio de origen de la malla por el mismo argumento de Mecke, mirando también el pasado anterior a la losa. Para $M=M_{s+L}(A)$ en el ambiente completo, sea $D_z=M-M^{[z]}$ para el borrado de la celda de la segunda losa. Si es positivo, todo óptimo elegido para $M$ usa allí una marca y la pérdida es a lo sumo $N_z(1+U_z)$ con las amplitudes de 005, donde el subíndice distingue el peso de gradientes de la variable $U$. Se trabaja con el mismo perfil al comienzo de esta losa. Para $l\ge1$ fijo,
$$
               \mathbb E\sum_z(1+K_z)D_z^l\le C_{a,l} L .
 \tag{69}
$$
En efecto (26) es uniforme sobre caminos que terminan en cualquier sitio de $J$. En el paso de alta probabilidad basta la unión sobre $\le1+L^a$ terminales, con costo menor que toda potencia inversa, y la suma interior sigue acotada por la misma constante por $L$. Para integrar el error se usa la suma de cotas de segunda norma de los supremos por terminal. Es polinómica por la última estimación de 005 §1, aplicando Minkowski en cada recinto, y los momentos de la longitud máxima en cada terminal. Tal prueba usa los gradientes de la evolución desde tiempo cero con testigos locales en todo el ambiente, sin condicionarla en el perfil a edad $s$.

Por Jensen en el ambiente anterior y la simetría de cada inversión,
$$
     \sum_e\mathbb E|\Delta_e U|^l\le C_{a,l} L,\qquad
     \sum_{i}\mathbb E D_{(i,j)}\le C_a L^{1/8}
$$
para cada banda temporal $j$ de duración a lo sumo uno. La primera sigue de (69) como en (28). Para la segunda, en la banda la ruta elegida usa en media a lo sumo $C_a\log(2+L)$ marcas. Se aplica la cola del cono para una duración uno en todos los destinos del recinto $J+[-C_0 L,C_0 L]$, y se integra el fallo de salir de ese recinto usando las longitudes máximas de los caminos de la losa hacia $J$. Hölder con $l=16$ en (69) da la afirmación como en (60).

Para $0\le j<m=\lfloor L^{1/4}\rfloor$ trasladamos simultáneamente los precios y el perfil inicial $j$ sitios a la derecha, en los mismos relojes, y llamamos $U_j$ al potencial resultante. Tiene la misma ley que $U$. Al comparar las dos lecturas antes de promediar en la primera losa, el cambio de dato inicial cuesta a lo sumo $pj$ por contracción uniforme de alturas. El cambio de destinos cuesta a lo sumo $j$ por el mayor módulo de gradiente en las posiciones intermedias. Esa máxima variable tiene norma dos $\le C_a\log(2+L)$ por (24) y unión. Así
$$
 \|U_j-U\|_2\le C_a j\log(2+L).
$$
Por convexidad, para $\bar U=m^{-1}\sum_{j=0}^{m-1}U_j$ se mantienen las cotas de energías. En un bit de una celda $z$, $\mathbb E|\Delta_e U|\le2\mathbb E D_z$. Devolver las traslaciones a los sitios originales da $m$ celdas diferentes de la misma banda, luego $\sup_e\mathbb E|\Delta_e\bar U|\le C_a L^{-1/8}$. La integral de 005 §3 y la cota $\|\bar U-U\|_2^2\le C_a L^{1/2}\log^2(2+L)$ prueban (68).

## 3. Control del resto de Taylor

Sea $Q$ el máximo de las longitudes de listas de la segunda losa que terminan en $J$. Por 001 §1,
$$
            \mathbb P(Q\ge n)\le(1+L^a)(3L)^n/n!.
$$
A segunda losa fija, el crecimiento de una lectura respecto de $h_i^f(s)$ en un sitio $i\in J$ está entre cero y $Q$ más $Q$ veces el mayor módulo de gradiente a tiempo $s$ en $J+[-Q-1,Q+1]$. Por (24) y unión, el promedio de ese máximo en la primera losa es a lo sumo $C_a\log(2+L+Q)$. Se sigue
$$
          0\le U-V_s(A)\le C_a Q\log(2+L+Q).
$$
Es importante que ya se tomó la esperanza en la ventana inicial. De este modo no se calcula el exponencial de un producto de dos variables no acotadas.

Sea $X=U-\mathbb E U$. Para $|\theta|\le L^{-3}$ y $L$ grande,
$$
         \mathbb E |X|^3 e^{|\theta X|}
             \le C_a L^3\log^3(2+L).
$$
En efecto la media de la cota anterior es $O_a(L\log(2+L))$ por la cola factorial. En $Q\le D L$ esto basta también para el resto exponencial. Para $n>DL$ con $D$ grande se tiene $\log(n/(3\mathrm e L))\ge1$. Además $C_a L^{-3}\log(2+L+n)\le \tfrac12\log(n/(3\mathrm e L))$ uniformemente en ese rango para $L$ grande. Se suma entonces una cola exponencial tras multiplicar por el polinomio requerido. Taylor, el centrado y (68) implican
$$
              \log\mathbb E e^{\theta X}
                    \le C_a\,\theta^2 L/\log(2+L)
                    \quad(|\theta|\le L^{-3},\ L\text{ grande}).
 \tag{70}
$$

## 4. Las losas en orden inverso

Para una $\epsilon>0$ fija tomemos $0<\beta<\min(1,\epsilon/3)$, $n=\lceil T^{1-\beta}\rceil$ y $L=T/n$. Sea $A_0=A$ y $A_j$ la lista tras explorar las $j$ últimas losas en orden inverso. En la filtración de esta exploración,
$$
               V_{T-jL}(A_j)-V_T(A),\qquad 0\le j\le n ,
$$
es la martingala de la lectura centrada, cuyo valor final es $Z=M_T(A)-V_T(A)$. Cada diferencia tiene condicionalmente la forma de $X$ en §3, con $s=T-jL$ para la diferencia que lleva a $j$. Sólo se condiciona en las losas posteriores.

Sea $Q_T$ el máximo de las longitudes en todo el horizonte hacia $J$. Se detiene la martingala en el primer $j$ para el que el soporte de la lista sale de $J+[-D T,D T]$, o al final. Se incluye el incremento que produce la salida. Antes de cada incremento no detenido el cardinal es $\le (2DT+1)T^k\le L^a$ para $T$ grande con $a$ fijo suficientemente grande según $k,\beta,D$. Por (70), ya que $T^{-\epsilon}\le L^{-3}$, el valor final detenido $\widetilde Z$ verifica
$$
              \mathbb E e^{\theta\widetilde Z}
              \le\exp\big(C_{p,k,\epsilon}\theta^2 T/\log(2+T)\big)
             \qquad(|\theta|\le T^{-\epsilon}).
$$
Se itera la estimación condicional, usando uno para el momento del incremento nulo.

La salida requiere $Q_T>D T$. Además $0\le M_T(A)-V_0(A)\le(1+p)Q_T$ por el perfil inicial Lipschitz, así que $|Z|\le C_{p,k}T+(1+p)Q_T$. Ambas martingalas están centradas. Restamos uno y el término lineal en ambas exponenciales y en el evento de salida descartamos el resto no negativo del valor detenido. Esto da
$$
 \mathbb E e^{\theta Z}-\mathbb E e^{\theta\widetilde Z}
 \le \tfrac12\theta^2\mathbb E[Z^2 e^{|\theta Z|}
                                       \mathbf1_{\{Q_T>DT\}}]
 \le C\theta^2 e^{-d T}
$$
por la cola factorial con $D$ fijo grande y $T$ grande. El término es absorbible. El rango acotado de tiempos se cubre con el mismo mayorante de $|Z|$ y Taylor. Queda probado (67) y su variante para $\epsilon$.

En particular por Chernoff en ambas direcciones,
$$
 \mathbb P\{|M_T(A)-V_T(A)|>u\}
       \le2\exp\{-d\min(u^2\log(2+T)/T,\ uT^{-\epsilon})\}.
 \tag{71}
$$
La forma de (67) también permite controlar un máximo sobre una familia polinómica de lecturas con error $O(\sqrt T)$ frente al máximo de sus medias, a probabilidad de fallo menor que cualquier potencia prefijada, ajustando la constante al grado de la familia y al error.
