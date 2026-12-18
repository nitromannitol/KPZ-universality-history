# Transferencia a la posición elegida y al premio

## 1. De rectángulos al máximo y su argumento

Sea $X$ de (SumasAiry) de [maximizador](maximizador.md), con $|f(0)|$ acotado. Para $T$ grande consideremos una malla $x_i$ de paso $\asymp T^{-2/3}$ en la recta y un proceso $Y_i$ en ella, con valores permitidos $-\infty$. Sea
$$
      R=\nu(\log T)^{1/3},\qquad
      I=\{i: |x_i|\le R\}
$$
para $\nu>0$ fijo. Supongamos para algún $a>0$ las dos condiciones siguientes.

1. Para todo rectángulo superior en $I$, la diferencia de probabilidades para $Y_i$ y $X(x_i)$ es $\le C T^{-a}$.
2. Salvo probabilidad $\le C T^{-a}$ el máximo global $M_T$ de $Y$ es finito, se alcanza, y todos los puntos de déficit a lo sumo uno están en $|x_i|\le R/2$.

Sea $Z_T$ cualquier selección medible de punto con déficit $\le T^{-a}$ en el suceso de la segunda condición. Se permite definir arbitrariamente el par en la excepción. Sean $M,Z$ el máximo global y su posición para $X$. Para algún $a'>0$ se tiene
$$
      \sup_{v,z\in\mathbb R}
       |\mathbb P\{M_T\le v,Z_T\le z\}
                    -\mathbb P\{M\le v,Z\le z\}|\le C T^{-a'} .
 \tag{Elegido}
$$
La uniformidad incluye mallas trasladadas y las familias de parámetros de [maximizador](maximizador.md). La conclusión admite reemplazar $M_T$ por el premio del punto elegido, reduciendo el exponente. Se admite también que la condición sobre el déficit de la elección falle con probabilidad $O(T^{-a})$.


**El premio.** Disminuimos $a$ si hace falta. Por [maximizador §1](maximizador.md) el máximo de $X$ está en $[-R/2,R/2]$ con el costo de la segunda condición, ajustando $D$ allí a un múltiplo pequeño de $R$. El máximo de $X$ en la malla de $I$ está a distancia $\le T^{-1/4}$ del continuo salvo probabilidad $O(T^{-a})$. En efecto se aplica (ModuloCaja) de [módulo](modulo.md) a distancia $C T^{-2/3}$ en cada una de las coordenadas de la referencia, con $D=C_1(\log T)^{1/3}$ y $u=C_1\sqrt{\log T}$. Se usa la misma cota de oscilación para el sumando browniano por el máximo gaussiano y unión. El costo de los cambios de umbral se controla por (UnNivel) en $[-R,R]$ y la localización. La primera condición da por tanto error de potencia en la marginal del premio, incluso con un cambio de umbral de tamaño $T^{-a}$. Además en toda la malla de $I$ tenemos $|X(x_i)|\le C R^2$ salvo probabilidad $O(T^{-a})$, disminuyendo $a$ por (CajaAiry) con $D$ de orden $R$ y el máximo browniano. La misma cota sirve para el máximo de $Y$ en cualquier subconjunto determinista no vacío de $I$, con fallo $O(T^{-a})$ por subconjunto, por la primera condición.

**La posición.** Tomemos $0<b<\min(a/3,1/8)$ y $h=T^{-b}$. Para $|z|\le R/2$ usamos los conjuntos de malla
$$
               L=\{i\in I:x_i\le z\},\qquad
               J=\{i\in I:x_i\ge z+h\}.
$$
Si $M_T\le v$ y $Z_T\le z$, salvo el fallo permitido, el máximo de $Y$ en $I$ es $\le v$ y el de $J$ no supera al de $L$ en más de $h$. Partimos el rango $[-C R^2,C R^2]$ del máximo de $L$ en intervalos de largo $\le h$, disjuntos de tipo abierto por la izquierda y cerrado por la derecha, ensanchando el rango en los extremos. En cada uno con extremo derecho $w$ pedimos para el máximo de $J$ sólo la cota $w+h$. Esta condición, la del máximo de $L$ en el intervalo y la del máximo de $I$ se calculan por resta de dos rectángulos, aunque se solapen las familias de nodos. Por tanto
$$
 \begin{split}
 \mathbb P\{M_T\le v,Z_T\le z\}
    &\le \mathbb P\{M_I(X)\le v,\ M_J(X)\le M_L(X)+2h\}\\
    &\hspace{9mm}+C(1+R^2/h)T^{-a},
 \end{split}
$$
donde los subíndices en $M$ indican máximos sobre la malla correspondiente.


Por la estimación del premio se puede pedir $M\le v$ en el primer evento pagando una potencia. Si $Z>z+2h$, en las buenas oscilaciones y la localización anteriores tenemos $M_J(X)\ge M-T^{-1/4}$ por aproximación por el nodo más cercano. Sería entonces necesario $|M_J(X)-M_L(X)|\le 3h$, que cuesta $C h(1+R+h^{-1/2})$ por (DosZonas) con separación $h$. La alternativa $z<Z\le z+2h$ cuesta $O(h)$ por (LugarAiry). Esto da la cota superior de (Elegido). De manera simétrica se acota por arriba la probabilidad de $M_T\le v,Z_T>z$, usando los conjuntos a la derecha de $z$ y a la izquierda de $z-h$ y pagando por $Z$ en $[z-2h,z]$. Restando de la marginal se obtiene la cota inferior. Fuera del rango $|z|\le R/2$ basta la localización y la marginal. El cambio del premio hacia el elegido sólo exige la tolerancia de la primera parte.

Si las coordenadas consideradas tienen momentos uniformes de todo orden, (Elegido) implica error de potencia en las medias de cualquier polinomio fijo de las dos coordenadas. Basta el argumento de integración de [módulo §3](modulo.md) truncando a radio $T^\epsilon$ para $\epsilon>0$ suficientemente pequeño según el grado y usando momentos altos en la cola. Asimismo por (LugarAiry) y la localización el centro elegido admite
$$
             \sup_z\mathbb P\{Z_T\in[z,z+w]\}
                                \le C(w+T^{-a'})
                         \qquad(w\ge0),
$$
incluido el caso $w=0$.


Hay además control de **todas** las elecciones posibles. Salvo el costo de la segunda condición, el diámetro de los puntos con déficit $\le T^{-a}$ es $O(T^{-b_1})$ excepto con probabilidad $O(T^{-b_1})$ para algún $b_1>0$. En efecto elegimos el mínimo y el máximo de esos puntos en el éxito y los ponemos ambos en cero en el fallo. Son variables ordenadas de soporte en $[-R,R]$. La integral de la diferencia de sus funciones de distribución es la esperanza de su diferencia, a lo sumo $C R T^{-a'}$ por (Elegido). Se usa Markov. Esta prueba no exige unicidad en el modelo discreto.


## 2. Presupuesto variable de déficit

Bajo las mismas condiciones, para $0\le q\le1$, sea $d_T(q)$ el diámetro de las posiciones con premio a distancia $\le q$ del máximo, con valor infinito en la excepción de la segunda condición. Con algún $a_0>0$, para $0<h\le1$,
$$
            \mathbb P\{d_T(q)>h\}
                     \le C(1+R)^2 h^{-3/2}(q+T^{-a_0}).
 \tag{Diametro}
$$
En efecto en el éxito del recorte cubrimos el evento por $O((1+R)/h)$ parejas como al final de [maximizador](maximizador.md), con zonas izquierda y derecha en $I$ a distancia al menos $h/3$. Se omiten las parejas con una zona vacía. Los dos máximos restringidos deben diferir en módulo a lo sumo $q$. Partimos el rango del primero en intervalos de largo $\le T^{-a/2}$ como en §1, utilizando el exponente ya disminuido para las colas de estos máximos. Se permite en el segundo toda la ampliación de ese intervalo por $q$ en cada lado, que se puede ensanchar otro $T^{-a/2}$ para usar intervalos abiertos por la izquierda. Por inclusión y exclusión y la primera condición, al transferir la unión disjunta se paga $C(1+R)^2 T^{-a/2}$, incluyendo el posible fallo del rango. La probabilidad transferida se acota por (DosZonas) con ancho $C(q+T^{-a/2})$. Esto da (Diametro) al sumar y reducir a $a_0<a/2$ para absorber un factor $1+R$ en el costo de transferencia.

