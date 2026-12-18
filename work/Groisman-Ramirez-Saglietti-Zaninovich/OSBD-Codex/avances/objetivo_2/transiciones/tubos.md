# Independencia aproximada de secciones separadas

## 1. Convenciones

Se trabaja a pendiente $r_0$ en un compacto interior, $c=v'(r_0)$ y $\sigma,\tau$ como en [entrada](../cuantitativo/entrada.md). Usamos (CU) o su demostración del tomo III. Para $s$ grande ponemos $\Delta_s=1/(\tau s^{2/3})$, y $P=D_s$ el núcleo de OSBD centrado a tiempo físico $s$, con desplazamiento central entero $m=cs+O(1)$ como en esa nota, o bien $P=R_1$ el del paisaje dirigido a tiempo uno. Cuando $P=D_s$, la variable espacial vive en $\Delta_s\mathbb Z$ y los precios sin acceso valen $-\infty$. En la referencia se usa toda la recta. Las traslaciones en cada enunciado que concierne al modelo discreto se toman en la red correspondiente. Se admite $1\le D\le d_0 s^{1/3}$ con $d_0>0$ suficientemente pequeño para el modelo discreto, y cualquier $D\ge1$ para la referencia.

## 2. Ventanas de radio proporcional a $D$

Para $J\ge1$ fijo y centros $b_1<\cdots<b_l$ a distancias mutuas $\ge N_J D$ con $N_J$ suficientemente grande, tomando $d_0=d_0(J)$ suficientemente pequeño como en (PisoCaja), definimos las secciones
$$
         U_i(x)=P(b_i;b_i+x),\qquad |x|\le JD .
$$
La ley conjunta de estas secciones y el producto de sus marginales distan en variación total
$$
                             \le C_J l e^{-d_J D^3} .
 \tag{SepararSecciones}
$$
En el continuo la afirmación es para las curvas enteras sobre el intervalo indicado. Para OSBD se entiende como control de todos los valores en los nodos.

**Prueba en OSBD.** Aplicando (PisoCaja) de [techos](../cuantitativo/techos.md) en la ventana de cada centro, todos los precios de su sección son al menos $-C_J D^2$ con el costo enunciado. Además para cada centro, salvo costo $Ce^{-dD^3}$, en todos los caminos desde esa fila inicial el precio normalizado más $kD$ veces la oscilación de la fila menos el desplazamiento característico, en unidades $\tau s^{2/3}$, es a lo sumo $C D^2$. Es el argumento de (TechoRecta) de la misma nota con una sola celda inicial, reteniendo la oscilación completa de (Multiescala). Por tanto todos los óptimos de la sección se mantienen en el tubo de radio $C'_J D$ en esas unidades alrededor de la característica del centro. Se elige $N_J>2 C'_J+4$. Los tubos tienen conjuntos disjuntos de marcas de relojes, incluidos los cobros en el borde y los saltos de una fila. Los supremos de los caminos restringidos a cada tubo dan así secciones independientes y coinciden con las originales excepto por el fallo descrito. Su ley producto también está a distancia $\le C_J l e^{-d_JD^3}$ del producto de las marginales originales, ya sea por suma de las distancias individuales o tomando ambientes independientes. La desigualdad triangular da (SepararSecciones).

**Paso al paisaje.** Fijamos $D,J,l$ y los centros reales, con un margen de una unidad en $N_J$ respecto del requerido en la prueba discreta. Redondeamos y usamos duraciones físicas tendiendo a infinito en una sola dirección interior. Por (Paisaje) de [OSBD](../paisaje/osbd.md) las secciones en cualquier lista finita de posiciones redondeadas hacia el interior convergen conjuntamente en ley, y también los productos independientes. Se puede usar $H^+$ en la comparación en variación total por aplicación de una función determinista de los precios en la red (se conoce en qué nodo ocurre cada valor ausente). Para las leyes de los vectores reales de observaciones, la distancia en variación total se acota en el límite por el límite inferior de las distancias, tomando el supremo sobre tests continuos acotados entre cero y uno por regularidad. Así la cota vale para todas las listas. Se agota una lista densa numerable del intervalo. Sus restricciones finitas generan los borelianos de las curvas continuas, y todo evento se aproxima en la suma de las dos medidas por eventos del álgebra de restricciones finitas. Esto da la cota para las secciones completas sin exigir independencia exacta de secciones del paisaje.

## 3. Variaciones del precio de una continuación larga

Sea $t\ge s$ y $B=t/s\ge1$. Medimos las posiciones y precios en unidades de $s$ y ponemos
$$
       Q(x;y)= B^{1/3} P_t(B^{-2/3}x;B^{-2/3}y),\qquad
       P_t=D_t\quad\text{o}\quad R_1 .
$$
La red de $Q$ en OSBD es $\Delta_s\mathbb Z$. Fijemos un centro $b$ y los destinos $|y-b|\le A B^{2/3}$ con $A\ge1$ fijo. Dado $\epsilon>0$, para $D$ suficientemente grande según $A,\epsilon$ y reduciendo $d_0$ según $\epsilon$, se tiene con excepción de probabilidad $\le C_\epsilon e^{-d_\epsilon D^3}$
$$
           Q(b;y)>-\infty,\qquad
           Q(x;y)-Q(b;y)\le D^2+\epsilon D|x-b|
                                 \quad\text{para todo }x,y
 \tag{Continuacion}
$$
en el rango de destinos. Para OSBD es (Futuro) de [futuro](../cuantitativo/futuro.md) tras trasladar al centro, convirtiendo $A$ por un factor $\tau$ y permitiendo el error acotado de redondeo. Para la referencia se puede tomar cualquier $B\ge1$ fijo y pasar al límite en la desigualdad en listas finitas como en §2, con acceso en esas listas de probabilidad tendiente a uno por las velocidades interiores. Se amplía $A$ una unidad ante redondeos, se pasa al cerrado de la desigualdad y se agota por continuidad. Las constantes son uniformes en $B$, pues las originales lo son y se tomó el límite a $B$ arbitrario.

