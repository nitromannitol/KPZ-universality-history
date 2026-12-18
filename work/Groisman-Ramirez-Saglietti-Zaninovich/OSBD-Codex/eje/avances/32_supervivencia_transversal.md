# Primera variación y supervivencia transversal

**13 de diciembre de 2026. Plan de trabajo.** [28]–[29] permiten separar en condiciones compactas los términos de orden superior de [27]. [30]–[31] estudian cuándo los dos perfiles libres cerca del máximo se pueden remuestrear por puentes. Se describe aquí un cálculo propuesto para el término lineal, con una hipótesis provisional de dependencia de alcance finito en la coordenada transversal. Se usarán primero alturas de franja arbitrariamente grandes y después cocientes de escalas grandes. Los pasos pendientes son parte del problema.

## 1. Escalas

Tomemos como unidad la escala de altura de la franja a insertar, y como unidad transversal la de [28, (1)], con factor dos. Dos franjas que la flanquean tienen en el modelo más sencillo $N^3$ veces sus filas. Se desea ganar por inserción un factor
$$
                             N^{-2+o(1)}
$$
en la seminorma de [29, (1)], tras ajustar dos términos afines en el núcleo. Sumando $N^3$ contribuciones y dividiendo por $N$ quedaría una pérdida de potencia arbitrariamente pequeña. Si hay flancos desiguales, se piensa en tomar $N^3$ comparable con el más corto, pues la pérdida de borde sería sumable. Es necesario controlar los desplazamientos de la trayectoria entre las bandas así como la elección de centro a distintas alturas.

Sean $H,C$ los perfiles de entrada y salida libres, $D$ la inserción independiente. Frente a un umbral $z$, la cuestión es si
$$
                  H(u)+D(u,v)+C(v)\le z\quad\text{para todo }u,v.
$$
Se integra en $z$ sobre una semirrecta para las pruebas de [29]. Sobre una ventana de puentes brownianos de varianza dos, las coordenadas
$$
                  Z=z-H-C,\qquad W=H-C
$$
son puentes independientes de varianza cuatro. Sólo interesan los incrementos de $W$. Las restricciones sobre $D$ son
$$
               2D(u,v)\le Z(u)+Z(v)+W(v)-W(u).                 \tag{1}
$$
Con entradas estacionarias de derivas opuestas, la deriva de $W$ controla la inclinación del camino. La de $Z$ entra sólo a través de los valores de borde del puente.

## 2. Modelo recortado

Para el ensayo supongamos que las leyes $Q,P$ de $D$ son invariantes por traslación simultánea, que se usan únicamente pares $|u-v|\le R$, que $D\le R,\ D(u,u)\ge-R$, y que restricciones a intervalos separados por más de $R$ son independientes. Sea $K$ un factor polilogarítmico en $N$, variable de línea en línea. Tomar $R\le K$ y $B\le K$ mucho mayor que $R$ y que las oscilaciones de $W$ a distancia $R$ salvo excepción de probabilidad menor que cualquier potencia fijada de $N^{-1}$. Si una celda entera cumple $Z\ge B$ se llama libre. Cualquier punto con $Z<-B$ impide (1) por la diagonal. Si $Z\ge-B$ este argumento no garantiza por sí solo libertad para un par con un punto de la celda libre. Se usa en el otro punto la condición necesaria $Z\ge-R$. En el evento de oscilaciones moderadas, toda prueba con un punto libre pasa entonces automáticamente o el sistema completo ya ha fallado.

Tomar una longitud de celda $L\gg B^2$ todavía polilogarítmica. Reescalar tiempo transversal por $L$, alturas por $\sqrt L$, y usar la brecha
$$
                     X=(Z-B)/\sqrt L .
$$
Cada celda libre es una unidad de supervivencia en $[0,\infty)$. Cada serie maximal de $l\ge1$ celdas no libres exige mínimos en ellas entre $-2B/\sqrt L$ y cero. Impone además las restricciones (1) internas para la ley correspondiente. Dos series distintas quedan separadas por al menos una celda libre. Una vez fijados los perfiles las restricciones en series distintas son independientes. Los sucesos de oscilación excepcionales deben pagarse con un factor de la distancia entre las leyes. Al no depender de la ley cambiada, para la suma completa se dispone de la prueba de [29, (1)] condicionada. Para las pruebas fraccionadas hay que comprobar una cota análoga.

## 3. Expansión en el número de celdas

En el interior, con extremos $x,y\ge0$ para $X$, la transición de $j\ge1$ celdas libres es
$$
 G_j(x,y,w)=k_j(x,y)\phi_j(w),\quad
 k_j(x,y)=\phi_j(y-x)-\phi_j(y+x),\quad
 \phi_j(t)=\frac{e^{-t^2/(8j)}}{\sqrt{8\pi j}},
$$
donde $w$ es el incremento de $W$ reescalado. Escribimos $A_l$ para la transición de la serie de $l$ celdas no libres con pruebas internas. Se espera una cota geométrica en $l$ con razón $O(B/\sqrt L)$ por reflexión. Con convolución en duración, posición intermedia y desplazamiento $w$, la suma de series, con sus separaciones obligatorias, es
$$
              T=A+A*G*A+A*G*A*G*A+\cdots .                     \tag{2}
$$
Se adjuntan dos transiciones libres exteriores, admitiendo duración cero si procede. Para extremos en la escala de la raíz de la longitud habrá que controlar cuándo éstos quedan muy cerca de cero y los efectos de las restricciones que llegan del exterior. La cota signada de $A^Q-A^P$ se piensa obtener al trasladar toda la brecha verticalmente. Integrar en esta variable la diferencia de indicadores de (1) es precisamente un ensayo de [29, (1)], con pesos que admitan integración por partes.

Para el desplazamiento de $W$ al cabo de $n$ celdas, tras integrar las partes libres queda una densidad
$$
                       \phi_{n-l}(w-u)
$$
si las series no libres suman duración $l$ y desplazamiento $u$. Con $l,|u|\le K, |w|\le K\sqrt n$, su cociente con $\phi_n(w)$ vale $1+wu/(4n)+O(K/n)$. En la expansión se integran entonces en $w$ los $A_l$ y se estudia también la derivada que inserta su primer momento en una serie a la vez. Los tramos libres no entran en la derivada. Es el mismo cálculo que una inclinación por deriva constante en $W$.

## 4. Dos condiciones para los centros

Escribamos $T_j$ ahora sólo para la brecha, después de integrar en desplazamiento. Pongamos
$$
           b_j=\iint xy\, T_j(x,y)\,dx\,dy,\qquad
           c=\sum_{j\ge1} b_j .                                 \tag{3}
$$
La conjetura de cancelación es que hay que igualar $c$ entre las leyes y también su primera derivada en la inclinación anterior. Se usarían dos parámetros en el núcleo $D(u,v)+a+b(v-u)$. El efecto del segundo se relaciona por (1) con una deriva de $W$. Queda demostrar la calibración y su estabilidad uniforme. Se espera una respuesta cuadrática a las pendientes por la curvatura de la referencia.

La razón de (3) es la expansión
$$
       k_j(x,y)=c_* xy\,j^{-3/2}
                 + O\big(xy(x^2+y^2) j^{-5/2}\big),\qquad
                     c_*=(2\sqrt{8\pi})^{-1}.
$$
En (2), un solo tramo muy largo daría $b_j=c_* c^2 j^{-3/2}+O(Kj^{-2})$, con la misma cota de error multiplicada por la distancia para las diferencias. Igualar $c$ suprime también la cola de orden $j^{-3/2}$. Si los dos tramos exteriores tienen duración de orden $n$, su expansión al primer orden en los extremos internos da tras sumar sobre sus duraciones una función $F_{n-j}$ de orden $1/n$, con derivada de orden $1/n^2$. En la suma contra $\Delta b_j$ se puede restar $F_n$. Así quedaría un error de orden $K d/n^2$ para la densidad en brecha, $K d/n^{3/2}$ para la probabilidad condicionada a extremos en la escala $\sqrt n$, y $K d/n$ al integrar sobre los umbrales. El término lineal en $w$ ya tiene un factor $K/\sqrt n$. Para él bastaría la igualdad de las sumas de las derivadas. Aquí $d$ mide la distancia en la franja insertada.

## 5. Hipótesis que aún no se han obtenido

* Un recorte con pérdida $N^{-A}$ en la **probabilidad** de una ley no da $d N^{-A}$ cuando $N$ se fija antes de mandar a cero $d$. Hace falta controlar la diferencia signada frente a pruebas lejanas, grandes valores y restricciones a ventanas. Vale también para los bordes de [29, (7)].
* Una ventana elegida después de saber dónde cae el máximo sesga los puentes. Habrá que localizar la contribución de la inserción con una descomposición que preserve el cálculo de (2)–(3), incluyendo los extremos. [31] sugiere utilizar ventanas de longitudes decrecientes alrededor de los lugares de contacto con (1), ya que la probabilidad agregada de tener que reducir la ventana desde longitud $s$ es del orden $K s/N^2$.
* Se necesita un cálculo uniforme con fronteras arbitrarias y flancos desiguales, con conversión de los términos afines de cada etapa a una sola forma en el enunciado final. La compacidad en variación total de [28] es cualitativa. No se puede elegir aquí un cociente de escalas creciente a una tasa prescrita.

Se estudiará primero la cancelación cuantitativa en (2)–(3), separada de estas cuestiones.
