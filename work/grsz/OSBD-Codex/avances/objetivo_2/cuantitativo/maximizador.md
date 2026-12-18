# Posición del máximo y separación entre dos zonas

## 1. Clase de procesos

Consideraremos procesos continuos
$$
     X(x)=f(x)+\lambda \mathcal B(x)
                 +\sum_{i=1}^m t_i^{1/3}
                          U_i(e_i (x-b_i)/t_i^{2/3}),\quad x\in\mathbb R,
 \tag{SumasAiry}
$$
donde $m\ge1$ es fijo, $U_i$ son copias independientes de la primera línea parabólica, $\mathcal B$ es un browniano bilateral estándar independiente, $e_i\in\{1,-1\}$, $t_i>0$. Se trabaja con $t_i$ en un compacto de $(0,\infty)$ y con $|b_i|,|\lambda|$ acotados. Para el máximo en toda la recta, $f$ es determinista y Lipschitz con constante acotada. Una constante sumada a $f$ no afecta a las posiciones. Las cotas se entienden uniformes en estas restricciones.

Hay máximo alcanzado casi seguramente. Además, con excepción de probabilidad $\le C e^{-dD^3}$, todos los puntos de déficit a lo sumo uno respecto del máximo están en $[-C D,C D]$, para $D\ge1$. En efecto (CajaAiry) de [techos](techos.md) da un piso en cero y techos en toda la recta que al sumarse, y ajustar las constantes para $D$ grande, dan
$$
    X(0)\ge f(0)-CD^2,\qquad X(x)\le f(0)+CD^2-kD |x|.
$$
Se absorbe el browniano por la martingala exponencial con pendiente de orden $D$. Esto da también existencia y localización cuando la maximización se restringe a un cerrado que contiene cero. El valor máximo menos $f(0)$ tiene cola $\le C e^{-d u^{3/2}}$ en módulo a nivel $u\ge1$.

## 2. Una cota de densidad para el lugar del máximo

Para un intervalo $I$ de longitud $w\le1$, incluso en cualquier posición trasladada,
$$
          \mathbb P\{\text{algún máximo global de }X
                                  \text{ pertenece a }I\}\le C w .
 \tag{LugarAiry}
$$
De hecho basta que $I$ contenga un máximo de $X$ sobre la ampliación por una unidad a cada lado.

**Reducción a un browniano con deriva arbitraria.** Llamemos $J$ a esa ampliación y, para cada $U_i$ reescalado, apliquemos la liberación de [aire §2](aire.md) a un intervalo que contenga a $J$ en su mitad central. Puede tomarse centrado en el centro de $J$, de longitud fija suficientemente grande en las coordenadas originales de $X$. Se elige de modo que su longitud en cada coordenada Airy sea $\ge1$. El costo de quitar la aceptación es un factor constante porque las longitudes transformadas están acotadas y el número de curvas es fijo. Esta cota es uniforme en la posición del intervalo, por traslación afín. Tras condicionar en los datos exteriores de las leyes auxiliares independientes quedan puentes libres independientes, en cualquier orientación, de varianza dos en las unidades de $X$. Para un puente en un intervalo de largo $L$ con extremos fijados y deriva lineal $v$ dada por su cuerda, la ley de sus incrementos sobre $J$ de longitud $l\le L/2$ está dominada por $\sqrt{L/(L-l)}$ veces la de incrementos brownianos de la misma varianza con deriva $v$. En efecto, en la ley con tal deriva la densidad de completar el incremento exterior, dividida por la densidad del incremento total en su media, está acotada por ese factor. La condición de máximo sólo usa incrementos en $J$. Sumando los movimientos libres y el término browniano independiente basta por ello estudiar
$$
                 Y(x)=\sqrt V\,B(x)+v x+f(x),
                    \qquad V=2m+\lambda^2 ,
$$
con $B$ estándar y $v$ real arbitrario, uniformemente en $v$.


**Los dos lados de un intervalo.** Se traslada $I$ a $[0,w]$ y por reflexión se supone $v\ge0$. Sea $H$ la constante Lipschitz de $f$, $M=\max_I Y$, $a=M-Y(0)$ y $b=M-Y(w)$. Si $R$ es la oscilación de $\sqrt V B$ en $I$, entonces
$$
                 a\le R+(v+H)w,\qquad b\le R+H w .
$$
Dados los incrementos interiores, hacia afuera en cada lado hay movimientos brownianos independientes con derivas deterministas en valor de incremento al menos $-(v+H)s$ a la izquierda y $(v-H)s$ a la derecha, para distancia $s\in[0,1]$. Por tanto se multiplica la cota de que un movimiento de varianza $V$ y deriva $-(v+H)$ no supere $a$ hasta tiempo uno por la correspondiente a deriva $v-H$ con umbral $b$.

Para deriva $-d$, $d\ge0$, la probabilidad a nivel $z\ge0$ es a lo sumo $C(1+d)z$. Por reflexión con inclinación gaussiana es
$$
   \Phi((z+d)/\sqrt V)-e^{-2dz/V}\Phi((d-z)/\sqrt V)
$$
con $\Phi$ la distribución normal estándar. Se acota por la diferencia de los dos términos con factor exponencial uno, más $2dz/V$. Para deriva $d\ge0$ basta inclinar en el extremo final en el evento donde el máximo del movimiento sin deriva es $\le z$, de modo que la probabilidad es a lo sumo $C z e^{dz/V-d^2/(2V)}$.

Si $0\le v\le 2H+1$ basta entonces $C\mathbb E[(R+Cw)^2]\le C'w$. Si $v>2H+1$, con $d=v-H$, el producto que hay que promediar se acota por
$$
      C (1+v)(R+(v+H)w)(R+Hw)
                     e^{-d^2/(4V)+(R+Hw)^2/V}.
$$
Se usó $d b\le d^2/4+b^2$. El factor gaussiano en $d$ absorbe los polinomios en $v$. Para $w$ menor que una constante fija la esperanza de $(R+w)^2 e^{(R+Hw)^2/V}$ es $O(w)$ por escalamiento y la cola gaussiana de la oscilación en tiempo uno. Para $w$ mayor basta la cota uno ajustando la constante. Esto prueba (LugarAiry). Por cubrimiento la ley de cualquier selección de máximo global tiene densidad acotada.


## 3. Diferencia de máximos separados

Sean $A\ge1$, $0<\delta\le1$, $E\subset[-A,z]$, $F\subset[z+\delta,A]$ dos conjuntos compactos no vacíos. Para $M_E=\max_{x\in E} X(x)$ y análogamente $M_F$ se tiene
$$
        \mathbb P\{M_F-M_E\in [a,a+h]\}
              \le C h(1+A+\delta^{-1/2})\quad(h\ge0).
 \tag{DosZonas}
$$
Esta estimación y (UnNivel) valen para $X=V+G$ con $V$ la primera línea reescalada que se define abajo, siempre que **todo el sumando restante** $G$ sea independiente de $V$ y los supremos sean finitos y medibles. En particular vale con valores deterministas arbitrarios sobre una red finita. Se tiene asimismo
$$
          \mathbb P\{M_E\in[a,a+h]\}\le C(1+A)h
 \tag{UnNivel}
$$
por (NivelAiry) de [aire](aire.md), tras condicionar en los demás sumandos y reescalar.

Para la segunda estimación sólo se necesita un corrimiento plano. Para la primera, llamemos $V(x)=t_1^{1/3}U_1(e_1(x-b_1)/t_1^{2/3})$. La corrección $V^\circ(x)=V(x)+(x-b_1)^2/t_1$ es estacionaria en ley. Para todo $p>0$ fijo y $0<l\le1$,
$$
          \mathbb E\exp\left(
              p\frac{|V^\circ(x+l)-V^\circ(x)|}{\sqrt l}\right)
                              \le C_p .
 \tag{IncrementoAiry}
$$
En efecto basta trasladar $x$ a $b_1$ en la ley corregida. Liberamos la línea en un intervalo fijo centrado en $b_1$ que contenga ambos puntos y sea de longitud al menos uno en la escala Airy. Restando la cuerda definida por los extremos de la ventana, los incrementos del resto en la ley auxiliar son gaussianos centrados de varianza $\le2 l$. En la ley aceptada sus momentos exponenciales a esa escala se pagan a lo sumo con el factor constante de aceptación de §2. Para la cuerda misma en la ley aceptada se usa (CajaAiry) en sus dos extremos fijos y la longitud $l$ del incremento. La corrección determinista es $O(l)$. Se aplica Cauchy–Schwarz.

Como en [aire §4](aire.md), levantamos $V$ por una función igual a $t$ en $[z+\delta,A]$, cero a la izquierda de $z$ y a la derecha de $A+1$, lineal en los dos intervalos intermedios. La condición de Gibbs de varianza dos se conserva por el reescalado y la orientación. En el conjunto aceptado la densidad de la ley levantada está dominada por
$$
       \exp(t L),\qquad
          L=\tfrac12\big[(V(z+\delta)-V(z))/\delta+V(A)-V(A+1)\big],
$$
pues se puede omitir el costo cuadrático negativo. Si $z+\delta=A$ se usa una única punta levantada y la misma fórmula. Por (IncrementoAiry) y el costo de la parábola, con $B=1+A+\delta^{-1/2}$ se tiene $\mathbb E e^{|L|/B}\le C$. El levantamiento aumenta $M_F-M_E$ exactamente en $t$. Integrando para $0\le t\le1/B$ como en (NivelAiry) resulta (DosZonas).

En particular hay unicidad casi segura del máximo global de (SumasAiry). Dos máximos distintos producirían un empate entre dos subintervalos cerrados racionales separados de algún compacto, y basta la unión numerable de (DosZonas) a $h=0$. Se obtiene también para cada compacto fijo y $0<\delta\le1$ una cota $C_A h\delta^{-3/2}$ para la probabilidad de que dos puntos a distancia al menos $\delta$ tengan ambos déficit a lo sumo $h$ frente al máximo del compacto. Se usan $O_A(1/\delta)$ huecos de ancho $\delta/3$ en una red de paso $\delta/3$, tomando a ambos lados el resto del compacto. Un par de tales puntos deja uno de los huecos entre ellos y los dos máximos correspondientes difieren en módulo a lo sumo $h$.

