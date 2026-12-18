# Puentes simultáneos por dos equilibrios de comparadores

**Sin (CU).** Usamos las unidades de [escalas](escalas.md) a pendiente $r$. Para $D\ge1$ fijo consideramos a tiempos cero y $T$ las puntas
$$
                   |x|\le D R,\qquad |y-cT|\le D R .
$$
Se admiten traslaciones simultáneas. Para toda norma de orden $p\ge1$,
$$
       \left\|\max_{x,y}
               |H^+_{0,T}(x,y)+r(y-x)-jT|\right\|_p
                         \le C_{D,p}B .
 \tag{PuentesLibres}
$$
El fallo de algún acceso cuesta $\le C_D e^{-d_D T}$ para $T$ grande. Deducimos también el ajuste del módulo espacial simultáneo.

## 1. Cerrar una pareja cruzada

Para $a$ suficientemente grande según $D$, con $a\le B^\delta$ y $\delta>0$ suficientemente chico fijo, ponemos
$$
        A=\frac{w_{a/B}(r)}{w_{1/B}(r)},\qquad
        z_\pm=r\pm a/B,\qquad c_\pm=v'(z_\pm).
$$
Las constantes en esta prueba son uniformes en este rango. Por (RadiosRelativos), $d a^\alpha\le A\le C a^\beta$, y
$$
 \begin{aligned}
       |c_\pm-c|T&\asymp A R,\\
       B_\pm:=B_T(z_\pm)&\le C (1+A a^{-\alpha})^{1/2} B .
 \end{aligned}
 \tag{RadioInclinado}
$$
Para la segunda cota, en $b=C(1+A a^{-\alpha})^{1/2} B$ el incremento $w_{1/b}(z_\pm)$ es a lo sumo $C' a^{-\alpha} A w_{1/B}(r)$ por (PrecioVecino), así $t_{z_\pm}(b)\ge T$. Tomamos $\delta$ por ejemplo menor que $1/2$, de modo que $a/B$ sea pequeño y las pendientes permanezcan en la ampliación. Como $A\ge d a^\alpha$, $B_\pm^2\le C a^{-\alpha} A R$.

Usemos, hacia todas las salidas $y$, un equilibrio de pendiente $z_-$ a tiempo inicial independiente de los relojes. Para cada $y$ elegimos un óptimo con el mismo desempate mínimo hacia atrás. Con probabilidad al menos $1-C_{D,q}a^{-q}$ para cada $q>0$ todos sus orígenes $x'(y)$ satisfacen
$$
                d A R \le x'(y)\le C A R .
$$
En efecto por el orden de los orígenes basta controlar las dos salidas extremas y se usa [escalas §3](escalas.md) a $z_-$ con razón de radios $\ge d' a^\alpha$. Elegimos $a$ grande para absorber los $D R$ de las ventanas. Hay además un exponente $P$ fijo tal que en el mismo sentido de probabilidad los premios de esos caminos, a precio original $r$, son $\ge-C_D a^P B$. Para verlo, se controla el tránsito en una salida de referencia en escala $B_-$, y las oscilaciones de entrada y salida respecto de sus filas de referencia en radio $C A R$, con todas las normas fijas $\le C_q\sqrt A B$ por (DifusivoLibre). En el cambio de precio el término de desplazamiento respecto de $cT$ cuesta a lo sumo $C a A B$ y el de cambio de tangente es no negativo al volver de $z_-$ a $r$. Se puede tomar $P=3+\beta$. Estos controles no exigen una unión sobre las filas de la ventana.

Simultáneamente se puede salir de cada $x$ de entrada hacia alguna fila $y'(x)$ a distancia a la derecha de $cT$ entre $d A R$ y $C A R$, con el mismo piso de premio. Se aplica el argumento previo con signo opuesto, $z_+$, en los relojes reflejados negando espacio e invirtiendo tiempo, y destino $-x$. La pareja reflejada, de origen $i$ y destino $-x$, da un camino original desde $x$ hasta $-i$ o $-i-1$ por la inversión de [oscilación §3](oscilacion.md). El precio original es al menos el reflejado menos $|r|$, pues completar posibles cobros verticales sólo mejora la cota. Este costo es absorbible y el redondeo no afecta las ventanas tras un cambio de constantes. El equilibrio usado en la prueba reflejada puede sortearse independientemente. Sólo nos interesa la existencia de estas dos familias de caminos, propiedad de los relojes solos.

A $a$ grande se tiene $x<x'(y)$ y $y<y'(x)$. Por planaridad las dos trayectorias se encuentran y se intercambian en un encuentro. La suma de premios se conserva. Por tanto, simultáneamente en $x,y$,
$$
           \mathcal H_T(x,y)\ge
              -2 C_D a^P B-\mathcal H_T(x'(y),y'(x)).
$$
El último premio está acotado por arriba por $a^P B$ salvo probabilidad $C_{D,q}a^{-q}$ para cada $q$, por [escalas §3](escalas.md) en $O(A+1)$ celdas de llegada sin restringir el origen. No se condiciona en $x',y'$. Esto da el piso simultáneo solicitado con probabilidad de fallo menor que cualquier potencia inversa de $a$. Para el exceso en las ventanas originales bastan $O_D(1)$ celdas.

El acceso se controla además por el cono de primeras llegadas, pues $R/T=o(1)$ y las direcciones tienen margen en $(0,1)$. Al integrar la cola del déficit con $H^+$, por encima del último umbral $C_D B^{\delta P} B$ se usa el tope determinista $C_D(1+T)$ y el fallo al valor $a=B^\delta$, que se puede tomar de orden arbitrariamente alto en $T$ por (Reloj). En el exceso en fallo de acceso basta el mismo costo crudo y la cota exponencial del fallo. Los tiempos acotados sólo requieren (Cam). Se obtiene (PuentesLibres).


## 2. Módulo espacial a cortes fijos

Con las mismas ventanas, las oscilaciones de $\mathcal H_T/B$ al variar una de las puntas en $\epsilon R$ son pequeñas en probabilidad uniformemente al crecer $T$ y luego hacer $\epsilon\downarrow0$. Es decir para todo $\lambda>0$ el límite superior en $T$ de la probabilidad de alguna oscilación $>\lambda$ tiende a cero. También se admite el convenio con $H^+$.

En efecto para variar la salida y mantener una entrada $x$ fija, elijamos $a$ grande pero fijo y usemos los dos equilibrios a $z_\pm$. Con probabilidad de fallo $\le C_{D,q}a^{-q}$ los orígenes de $z_+$ están estrictamente a la izquierda de todas las entradas y los de $z_-$ estrictamente a la derecha para todas las salidas, como en §1. Sean $y_1<y_2$. El incremento de $\mathcal H_T(x,\cdot)$ queda entre los incrementos de $h^{z_+}_y(T)+r y$ por abajo y $h^{z_-}_y(T)+r y$ por arriba. Por ejemplo al sumar la opción de $z_+$ hacia $y_2$ y el camino desde $x$ a $y_1$ se puede intercambiar y dar al equilibrio el destino $y_1$ y a $x$ el destino $y_2$. Se razona en el otro extremo con el otro signo. Así la oscilación dividida por $B$ para $|y_2-y_1|\le\epsilon R$ está acotada por $a\epsilon$ más las dos oscilaciones centradas del equilibrio. Para cada una, cubriendo por $O_D(1/\epsilon)$ intervalos de longitud $2\epsilon R+2$ y usando (DifusivoLibre) a orden $p>2$, el costo de superar $\lambda/4$ tiene límite superior $\le C_{p,D}\lambda^{-p}\epsilon^{p/2-1}$. Se toma primero $a$ grande y después $\epsilon$ pequeña.

Para variar la entrada se usa el campo con premios
$$
                   \max(H(x,y),H(x,y-1)).
$$
Coincide con el campo de máximos análogos en los relojes reflejados con las puntas $(-y,-x)$ en ese orden, por [presión §1](../presion.md), (Reflejar), que aquí es sólo una igualdad de listas de marcas. La distancia entre puntas en filas es grande para todas las parejas. La sustitución del campo por ese máximo cuesta $o_{\mathbb P}(B)$ uniformemente por el módulo en la salida ya obtenido, ampliando en una fila y absorbiendo el precio $|r|$. El módulo en la salida reflejada se aplica por traslación de las ventanas. Esto concluye.

En particular por interpolación y (PuentesLibres) todo campo de premios en los dos extremos a tiempo fijo en unidades propias es ajustado en compactos, incluyendo sucesiones de pendientes variables. Las versiones sin piso se entienden en el suceso de acceso simultáneo, cuya probabilidad tiende a uno. Los controles de [escalas §3](escalas.md) también muestran que los óptimos de todas las parejas en esas ventanas están simultáneamente en $|i(u)-cu|\le L R$ salvo costo $C_{D,q}L^{-q}$, $L\ge1$. Para ello se combina el piso de (PuentesLibres) con (CeldaPrevia) en su versión con desvío, usando el piso sólo para las parejas con acceso.

