# El costo de cambiar las salidas en una lista de niveles

## 1. Resultado y parámetros

Retomamos [N348 §§2–8](potencia_campo.md), junto con [N340 §§3–5](../lecturas/potencia_matriz.md), para comparar una losa interior de OSBD con una del paisaje dirigido. Usamos su normalización y sus mismos parámetros
$$
 \begin{gathered}
       d=1/l,\quad\ell=d^{2/3},\quad v=\ell^{-\epsilon},\quad
       V=v^{610},\quad L=v^{600},\quad
       \gamma=d\lceil v^{-200}/d\rceil,\quad T\ge\ell^{-A_*},\\
       q=\ell^{0.998},\quad h=\ell^{0.992},\quad r_0=\ell^{0.974},\\
       \alpha=\ell^{0.497},\qquad
       \eta=\ell^{0.494},\qquad \beta=\ell^{0.485},\quad B=2\beta .
 \end{gathered}
$$
Aquí $T$ es la escala microscópica. La losa que se cambia es $[s,t]$, $t=s+d$, $\gamma\le s<t\le1-\gamma$. Admitimos $k\le v$ consultas deterministas en $[-v,v]^2$, en orden de origen, el test suavizado de N348 §3 y cualquiera de las fases admitidas allí. No se modifican las hipótesis sobre dirección ni los controles de las cartas. Denotamos por $e$ un costo $O(\ell^N)$ para el orden fijo necesario en el paso, eligiendo $l,A_*$ suficientemente grandes. Los exponentes de $v$ escritos como $C$ son fijos antes de elegir $\epsilon$ pequeño.


**Proposición.** Con esas convenciones el costo de la sustitución de §6 de N348, antes de enumerar listas, es a lo sumo
$$
                       C v^C\beta^4 + e .
                       \tag{Franja de niveles}
$$
El mismo mayorante vale para el paso interior completo, pues el resto de Taylor es de ese orden y los demás costos de N348 §§3–8 son menores. Así se puede sustituir la potencia $1.5057$ por $1.94$ en su §8. La suma de los pasos interiores es $O(v^C\ell^{0.44})$ para $\epsilon$ suficientemente pequeño y $A_*$ suficientemente grande con las mismas dependencias en los parámetros. La afirmación no convierte $0.44$ en un exponente de convergencia del campo en $T$.

## 2. La variación cerca de una altura competitiva

Para cada consulta $i$ se usan el pasado $H_i$ de referencia desde $x_i$, el futuro $G_i$ de OSBD hacia $y_i$ y $m_i=\sup(H_i+G_i)$ de N348. Llamemos $\mathcal B$ al evento de que en algún intervalo de longitud $\le C_0 r_0$ en $[-2L,2L]$ varíe $H_k-H_1$ y haya una puntuación $H_i+G_i$ a distancia $\le 10\beta$ de $m_i$ para algún $i$. Se admite el mayorante medible por celdas que sigue. Para $C_0$ fijo
$$
          \mathbb P(\mathcal B)\le C v^C\frac{\beta^3}{\sqrt{r_0}}+e
                    = C v^C\ell^{0.968}+e.
                         \tag{Variación}
$$


Cubrimos por las celdas de paso $r_0$ y longitud $Q=(C_0+2)r_0$ de N340 §4.2. Por cruce, para el índice $i$ considerado debe variar $H_k-H_i$ o $H_i-H_1$. Usamos como centro la punta izquierda en el primer caso y la derecha en el segundo. El corte de oscilación de N348 §2 en longitud $Q$ traslada el nivel perdiendo a lo sumo $\beta$. Se utiliza sólo la columna $G_i$ y el contacto restringido al radio $V^{-30}$. La transferencia (Columna) de N340 §4.1, dada la primera losa y conservando el indicador de variación, deja una columna de referencia independiente con tolerancia $11\beta+C\ell^2$. Aquella transferencia sirve para barreras fijas dado el pasado y tiene costo rápido en los órdenes elegidos, absorbible aun tras las uniones polinómicas de este paso.

Ahora se aplica [N407, (Cuarto orden)](contacto_cuarto.md) en cada orientación, tras mover temporalmente la columna a continuación de la primera losa por estacionariedad. La duración anterior y la posterior son al menos $\gamma$. El parámetro $K$ de esa estimación es polinómico en $v$, pues las posiciones son de ese tamaño, $V=v^{610}$ y $\log(1/Q)\le v$ para $\ell$ suficientemente pequeño a $\epsilon$ fijo. Como $\sqrt Q=O(\ell^{0.487})=o(\beta)$, resulta un costo $C v^C\sqrt{r_0}\beta^3$ por celda y por pareja. La unión es sobre $O(k(1+L/r_0))$ opciones, lo que da (Variación). No se condicionó en la posición del casi máximo.


## 3. Cuánto cambia el producto de las pruebas

En (Integral) de N348 §3 fijemos un monomio de grado $p\le3$ y un conjunto no vacío $S$ de índices cuyas salidas se prueban. Recordemos que el peso tiene módulo a lo sumo $C B^{p-|S|}$ y soporte en
$$
                       |a_i-b_i|\le B\qquad (i\in S).
$$
Aquí $b_i$ es la altura del máximo en la malla gruesa, con el recorte de N348 §3, y $a_i$ es el nivel de integración. Los $b_i$ dependen de la muestra pero son independientes del parámetro de integración en el sentido de que se calculan sin usar $a$. Trabajamos antes de codificar, con la lista verdadera de una a $M$ marcas de N348 §4. La lista puede depender de todo $a$.

En los controles buenos de N348 §2 y para una lista de ese tamaño, el error de omitir actualizaciones en los intervalos $J_j$ está acotado por
$$
             W_J=\sum_j\Delta_{J_j}(H_k-H_1)
                  \le C_M v^C\sqrt{r_0}=:\omega.
$$
Se usa sólo el módulo del pasado de referencia a longitud $C_M r_0\ge q$ y $M$ fijo. No hace falta el módulo del futuro en esta desigualdad. Por (Omitir) de N348 §5 cada diferencia tiene el signo que da, para $i\in S$ y $z\in C\cap J_j$,
$$
   0\le (P H_i)(z)-\{(P H)(z)+\overline M_{ij}\}
                              \le W_J .
                         \tag{En la lista}
$$


En efecto, ambas acciones de $P$ se calculan usando sólo $|x-z|<q$, dentro de $J_j$ por construcción de $C$ y $q=o(h)$. En ese tramo el error del perfil respecto a $H+\overline M_{ij}$ está entre cero y $W_J$. La misma desigualdad se conserva al tomar los supremos, para cualquiera de los dos núcleos. En la notación de N348 el índice de $H$ es el de la consulta base de $S$.

Si cambia el producto de indicadores al pasar a (Pruebas reducidas), la versión reducida vale uno y la original vale cero. Existe $i\in S$ con $X_i(P)>a_i$. Sin embargo en $C$ su puntuación verdadera es $\le a_i+\omega$ por (En la lista). En $[-L,L]\setminus C$ todas las pruebas verdaderas se cumplen en los controles buenos, por el nodo visitado sin marca a distancia $\le h'$ y el margen $\eta$ de N348 §4. El máximo verdadero se localiza en $[-L/2,L/2]$. Por tanto
$$
                     X_i(P)-\omega\le a_i<X_i(P).
                     \tag{Franja}
$$
Además debe ocurrir $\mathcal B$ si el peso es distinto de cero. De hecho ha de tenerse $W_J>0$, y cada componente con variación contiene una marca con puntuación al menos $b_i-B-\eta\ge m_i-4\beta$ para alguna etiqueta de $S$, eventualmente distinta. Es aquí donde se conserva la lista verdadera de N348 §6.


A muestra fija, $X_i(P)$ no depende de $a$, aunque la marca y la componente sí pueden hacerlo. La unión sobre $i\in S$ de (Franja) dentro del soporte del peso tiene volumen a lo sumo $|S|\omega(2B)^{|S|-1}$. En cada $a$ hay a lo sumo una lista verdadera. Así el costo de cambiar el producto, integrado en $a$ con la derivada acotada como en N348, es a lo sumo
$$
                   C v^C\omega B^{p-1}\mathbf1_{\mathcal B}.
$$
Esto se usa para $p\ge2$. En $p=1$ no hay cambio del producto, pues $S$ contiene sólo al índice base.

Para todo $p\ge1$ el cambio de la derivada de $\psi(b)$ a $\psi(\bar b)$ tiene módulo a lo sumo $Cv^C\omega$ por (Omitir) y la cota Lipschitz de N348 §3. Si es no nulo y el peso está activo también se necesita $\mathcal B$. Se usa la integral del peso completo, $\le C B^p$, pues $W(b_S,a)$ se mantiene con sus alturas verdaderas. Esto da a lo sumo $C v^C\omega B^p\mathbf1_{\mathcal B}$.

Ambas cuentas pueden hacerse con la realización del pasado de [N386 §7](bilateral_finita.md) para el índice base fijado. Esa realización sirve simultáneamente para todas las listas en el mismo monomio. Los malos controles se pagan con el módulo de las derivadas y la integral del peso verdadero, antes de desintegrar por lista.


## 4. Resultado de la integración

Sumando sobre los $O(k^3)$ términos, usando $B=2\beta$ y (Variación), el costo en esperanza de los dos cambios está acotado por
$$
       C v^C\omega\beta\,\mathbb P(\mathcal B)+e
         \le C v^C\sqrt{r_0}\,\beta\,\frac{\beta^3}{\sqrt{r_0}}+e
         = C v^C\ell^{1.94}+e.
$$
Así se cancela el factor inverso de la raíz de la longitud. Si se empleara (Variación) con el argumento previo de N348 §6 sin aprovechar la franja, se obtendría $C v^C\ell^{1.938}+e$.

Para incorporar el resto del paso se usan sin cambios los costos de N348 §§3–4 y 7–8. El resto de Taylor es $C v^C B^4$. El costo de las listas demasiado largas es $C v^C\ell^2+e$. La elección $N>D_1+D_4+30$ en N348 §7.2 deja la suma de errores de los códigos en $O(\ell^{N-D_1})$. La estimación en la ley verdadera precede a esa codificación y no se multiplica por su cantidad de casos. El número de pasos interiores es a lo sumo $\ell^{-3/2}$. Esto demuestra la proposición. La parte de los extremos, el suavizado y la transferencia a la norma uniforme conservan las pérdidas de la prueba de N348.

