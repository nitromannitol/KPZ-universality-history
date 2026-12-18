# Energía de las entradas y comparación simultánea del campo

Partimos de la [transición individual](finito_perfil.md), [el intercambio](../lecturas/intercambio_cuantitativo.md) y [la reducción al campo](finito_campo.md). Se mejora el costo de evaluar la hoja mediante perfiles de horizonte. La dificultad es simultánea. Un perfil distinto puede ganar en cada destino y los orígenes de dos de esos perfiles pueden estar arbitrariamente cerca. Usaremos el número de **orígenes distintos** y la longitud total de las porciones de una trayectoria, con la ponderación por filas de [la segunda lectura, §7](../lecturas/revisar_intercambio.md). En lugar de repetir un intervalo de pendiente grande por cada origen, acumularemos en la derivada unas funciones con singularidad de raíz inversa truncada.

## 1. Tasa para matrices

Con las convenciones de (Matriz) de VI, sea $n\ge2$. Sean $b,J,\eta>0$ fijos. Se consideran a lo sumo $n^b$ consultas de posiciones de módulo a lo sumo $Y$, $1\le Y\le n^b$. Sean $x_1<\dots<x_k$ sus $k$ abscisas iniciales distintas, que pueden depender de $n$ y del horizonte físico $T$. El destino de la consulta $e$ se escribe $y_e$ y el índice de su abscisa inicial es $i(e)$. Se admiten precios interiores en compactos y fases deterministas como en IV. Entonces, para $n$ suficientemente grande,
$$
 \begin{gathered}
  \log\log T\ \ge\ n^\eta(k^3+kY^3)\\[2mm]
 \Longrightarrow\quad
 d_{\rm BL}\left(\operatorname{Ley}\big((A^{\rm fin}_{0,1}(x_{i(e)};y_e))_e\big),
                  \operatorname{Ley}\big((R_{0,1}(x_{i(e)};y_e))_e\big)
           \right)\le C n^{-J}.
 \end{gathered} \tag{Matriz por orígenes}
$$
La norma es la máxima. La condición temporal depende del exponente de precisión y del número total de consultas sólo a través del umbral inferior para $n$. En la acción sobre perfiles se usa el núcleo sin piso, como en V.


## 2. Intercambio con derivas variables

Tomemos $B_j(t)=W_j(t)+a_j t$ con $W_j$ brownianos independientes de varianza dos, bilaterales anclados en cero. En esta sección $0\le a_1<\dots<a_k\le v$, donde $v$ es una cota auxiliar, distinta de la velocidad en función del precio. En (Horizonte) de [72](../prueba/72_unicidad.md) usamos
$$
 B[i,x]=\sup_{p_i\le\dots\le p_1=x}
     \left(B_i(p_i)+\sum_{j<i}(B_j(p_j)-B_j(p_{j+1}))\right),
 \qquad U_i(x)=B[i,x]-B[i,0].
$$
Las sumas con $j<i$ comienzan en $j=1$. La expresión entre paréntesis se denota por $|p|_B$. Es también $B_1(x)+\sum_{j=2}^i(B_j-B_{j-1})(p_j)$. La ley estacionaria del horizonte, (Pareja) y la ley individual de los $U_i$ como brownianos de deriva $a_i$ se mantienen para todos estos parámetros por [BSS v8, teorema 2.1 y definición D.1](https://arxiv.org/pdf/2203.13242v8#page=7), con parámetros $a_i/2$. Ninguna constante de un cálculo de colas de $B[i,0]$ es necesaria para el intercambio.

Se mantienen la estimación (Horizonte finito) de V y el error $Cu^{-1/5}$ con $k$ filas y a lo sumo $v\le u^{1/10}$ consultas, de coordenadas de módulo $\le v$, usando $U_{i(e)}$ en la consulta $e$. El test depende mediblemente de $B$, tiene módulo y constante Lipschitz a lo sumo uno y segundas derivadas de módulo $\le C v^2$. Para detalle, usemos de nuevo
$$
 d=1/l,\quad \ell=d^{2/3},\quad u=\ell^{-1/1000},\quad
 L_0=u^{10},\quad q=\ell u^3,\quad \alpha=\sqrt\ell\,u^4
$$
para el entero $l$ de V. El tiempo requerido es $T\ge\exp(l^a)$ para algún $a$ fijo. Damos las modificaciones y las comprobaciones de uniformidad.


1. La primera parte exterior sigue siendo un horizonte propagado por $R$ en duración $s$, con curvas $H_i$ y anclajes $\bar H_i$. Se usa $|\bar H_i(x)|\le 2u^{1/10}|x|+u$ en lugar de la primera línea de (Control), salvo probabilidad de cualquier potencia inversa en $l$. El peso contra $B$ se toma en módulo al pagar esas excepciones. Para la columna futura $G_e$ con duración $w\ge\gamma=\lceil l/u\rceil/l$ basta
   $$
         G_e(z)\le C u-32u^{1/10}|z-y_e|,\qquad
         G_e(y_e)\ge-Cu .
   $$
   Usamos (Ventana) de [la estimación de semilla](semilla_tasa.md) en la escala de $w$, con parámetro $u^{1/2}$ allí y eje por el destino. La abscisa relativa es $(z-y_e)/w^{2/3}$. Una traslación común sólo cambia el entero de las filas y la fase determinista. El descuento disponible es al menos $c u^{1/4}w^{-1/3}$ y la tolerancia de altura $C u^{1/2}w^{1/3}$. El horizonte físico $Tw$ cumple la condición que se necesita sobre el parámetro, aumentando $a$.
2. En la tercera línea de (Control) para la losa central se usa $-32 u^{1/10}|x-z|$ para todo $x,z$. En OSBD basta conservar el factor $(d+1/T)^{-1/3}$ de (Tramo), que domina ese coeficiente. En el paisaje se usa la parábola con costo $O(d u^{1/5})$ en el intercepto. Las dos últimas líneas locales de (Control) en $|z|\le L_0$ siguen iguales. El recorte a $L_0/2$ de V resulta del mayorante global con los dos descuentos aumentados. El piso en la diagonal pierde a lo sumo $C u$ pues $u^{1/10}|y_e|\le u^{1/5}$. Para $x$ fuera de la región de pegado y $|z|\le L_0$ se usa $8/\sqrt\ell\gg u^{1/10}$.

3. En cada celda de ancho $q$, la deriva de cualquier perfil contribuye a lo sumo $u^{1/10}q=o(\sqrt q\,u)$. Así (Celda), (Destino) y (Una entrada) siguen valiendo. Basta la versión de IV para todos los datos acotados dentro de un compacto, con cotas polinómicas, al restar los anclajes. Se considera la actividad de las consultas. Si dos comparten fila, copian los mismos incrementos, aunque sus destinos difieran. Sólo una pareja de índices de fila distintos puede ser incompatible.
4. Para tal pareja se usa (Dos salidas) de V con el destino de la consulta cuyo índice de fila es menor. La nueva cota de crecimiento del primer browniano y el descuento aumentado de la columna mantienen el recorte de sus dos evaluaciones a $[-l^2,l^2]$. La probabilidad de separación se estima otra vez sustituyendo una sola columna por la de la referencia mediante las dos medias. En radio $u^{-28}$ la deriva de la columna en la comparación browniana sigue acotada por $Cu^{11}$ en unidades originales, que domina las dos derivas iniciales. Se mantiene el costo $C\ell^2 u^{72}$ y el total $C\ell^{0.9}$ por la unión sobre $\le v^2$ pares y $O(\ell^{-1}u^7)$ celdas. La ley de la pareja estacionaria sólo se usa para perfiles reanclados y sucesos invariantes por traslaciones verticales individuales.
5. El costo cuadrático de Taylor sigue multiplicado por un factor $\le C v^4$, ya que el número total de consultas es $\le v$. La cancelación de medias individuales con recorte es la misma y la suma de errores es $O(\ell^{0.39})$. En la última franja $\gamma$ las derivas reescaladas son $\le v\gamma^{1/3}\le1$ para $u$ grande. Se conserva su costo $O(u^{-1/3+1/20})$.

En consecuencia para $Y_P=((P U_{i(e)})(y_e))_e$, $P=A_{0,1},R_{0,1}$, y los tests descritos se obtiene
$$
       \mathbb E_B|\mathbb E_A\varphi_B(Y_A)
                    -\mathbb E_R\varphi_B(Y_R)|
          \le C u^{-1/5}. \tag{Intercambio amplio}
$$


## 3. Cambio de ley de las curvas independientes

Fijemos $0<\xi<\min(1/100,\eta/16)$ y
$$
 L=8(Y+k^{2/3}+1),\qquad a_j=j/\sqrt L,\qquad
 M=n^{4\xi},\qquad \rho=n^{-4(J+b+3)}.
$$
Dentro de $[-L,L]$ ponemos
$$
 Q_i(t)=(|t-x_i|+\rho)^{-1/2},\qquad Q_*(t)=\max_{i\le k}Q_i(t)
$$
y modificamos la deriva **total** en la fila $j$ a
$$
 d_j(t)=
 \begin{cases}
 M\big(L+\sqrt k Q_*(t)+\sum_{a=1}^j Q_a(t)\big),&t<x_j,\\
 -M\big(L+\sqrt k Q_*(t)\big),&t\ge x_j .
 \end{cases}                                                  \tag{Cúspides}
$$
Fuera de $[-L,L]$ se conserva la deriva $a_j$. Denotemos por $\widehat B_j(t)$ el browniano $W_j$ más la integral orientada desde cero de $d_j$. Las pendientes $a_j$ son estrictamente crecientes y a lo sumo $L$.

La energía determinista satisface
$$
 \begin{aligned}
 E&=\sum_{j=1}^k\int_{\mathbb R}(d_j(t)-a_j)^2\,dt\\
  &\le C M^2\left(k L^3+k^3\log(1+2L/\rho)\right)
     \le C n^{9\xi}(kY^3+k^3).
 \end{aligned}                                                 \tag{Energía}
$$
En efecto, en una fila, $kQ_*^2\le k\sum Q_i^2$ y el cuadrado de cualquier suma parcial cuesta a lo sumo lo mismo por Cauchy. Cada $Q_i^2$ tiene integral $\le 2\log(1+2L/\rho)$ en la ventana. Se usaron $kL^3=O(kY^3+k^3)$ y las cotas polinómicas.


La densidad $Z$ del cambio de ley en las curvas $B$ existe y tiene $\|Z\|_2=e^{E/4}$. Para comprobarlo, para $g_j=d_j-a_j$ función escalonada se multiplica la razón de densidades de los incrementos en los intervalos constitutivos, incluyendo cero entre los cortes. Resulta
$$
     Z_g=\exp\left(\tfrac12\sum_j\int g_j\,dW_j
                     -\tfrac14\sum_j\|g_j\|_2^2\right).
$$
El producto de dos densidades de este tipo para $g,f$ tiene media $\exp(\sum_j\langle g_j,f_j\rangle/2)$. Aproxímense los $g_j$ en norma dos en el mismo intervalo por funciones escalonadas. La identidad muestra que las densidades convergen en segunda norma. Las primitivas convergen uniformemente por Cauchy. Así el límite da la ley modificada en toda lista de tiempos y por continuidad en todo el espacio de curvas. Esta inclinación conserva la independencia de las curvas respecto de cada campo.

## 4. Controles previos a evaluar las trayectorias

Se trabaja en la ley de los $W_j$ originales y de los campos, ahora con las modificaciones **deterministas** ya sumadas. En este bloque los costos de excepción son $C_m n^{-m}$ para cualquier $m$ fijo. Las afirmaciones se piden a la vez para todas las consultas y filas. Basta la condición temporal de §1. Las constantes pueden depender de los parámetros fijos de allí.

**Brownianos.** En $[-L,L]$ tenemos
$$
 |W_j(t)-W_j(s)|\le C n^\xi(\sqrt{|s-t|}+\sqrt\rho).
 \tag{Oscilación}
$$
Se cubre a escalas diádicas desde una comparable a $\rho$ hasta $4L$ por intervalos solapados de longitud constante por la escala, con todos los pares de distancia a lo sumo esa escala en alguno. Hay sólo una cantidad polinómica de intervalos. Se usa reflexión con tolerancia $n^\xi$ veces la raíz de la escala. Vale también
$$
 |U_i(x)|\le (L+1)|x|+n^\xi\quad(x\in\mathbb R)
$$
por la ley individual y las rectas contra las dos ramas, para los perfiles **sin modificar**.


Para $t=0,-L$ y $2\le j\le k$, poniendo $D_j=B_j-B_{j-1}$,
$$
 \sup_{s\le t}\{D_j(s)-D_j(t)\}\le n^\xi \sqrt L.              \tag{Pasado}
$$
La diferencia mirando hacia atrás desde $t$ es un browniano de varianza cuatro con deriva $-1/\sqrt L$, por lo que la martingala exponencial con parámetro $1/(2\sqrt L)$ da el costo $e^{-n^\xi/2}$. No se condiciona por el valor en el corte. En particular $B[i,0]\le k n^\xi\sqrt L$. También $|B_i(x_i)|\le C n^\xi L^2$ por (Oscilación). En lo que sigue podemos usar $k\sqrt L\le L^2$.

**Campos.** A precio fijo y con la misma convención de excepciones, para $P=A_{0,1}$ y $R_{0,1}$, $i=i(e)$,
$$
 \begin{aligned}
   P(x;y_e)&\le C n^\xi L^2-4(L+1)|x| &&(x\in\mathbb R),\\
   P(x_i;y_e)&\ge-C n^\xi L^2,\\
   |P(x;y_e)-P(x_i;y_e)|
       &\le C n^\xi\left(L|x-x_i|+\sqrt{|x-x_i|}+\sqrt\rho\right)
                &&(|x|\le L).
 \end{aligned}                                                 \tag{Oscilación de la hoja}
$$
En la última línea el acceso es simultáneo. Las dos primeras se obtienen de (Ventana) con parámetro $u=C_0 n^\xi L^2$ en aquella fórmula, aumentando $C_0$. Para la última, recubrimos por ventanas unitarias superpuestas. En la referencia se trabaja con la hoja compensada, usando (104) de [DOV v7](https://arxiv.org/pdf/1812.00309v7#page=57) y encadenamiento, o su proposición 10.5, absorbiendo el logaritmo a distancias mayores que $\rho$ y usando el módulo de paso $\rho$ debajo. La derivada de la parábola cuesta $O(L)$.


En OSBD se aplica el cambio de precio de VI §4 en cada ventana alrededor de $(x_0,y_e)$ con $c'=c+\tau T^{-1/3}(y_e-x_0)$. Las coordenadas locales son acotadas y Lipschitz y el retorno al precio original paga $O(L(|x-x_i|+T^{-2/3}))$ en un mismo parche para las abscisas comparadas. (Ventana) a $u=n^{2\xi}$ en ese eje permite el paso $\Delta\le\rho$ para $n$ grande y da el módulo en distancias $\le1$. Se encadenan las ventanas unitarias para distancias mayores. Se ha sumado una cantidad polinómica de excepciones. Las dos aplicaciones de (Ventana) cumplen $u\le\sqrt{\log T}$.

## 5. Pérdida a lo largo de una trayectoria

Fijemos una consulta, escribiendo $i=i(e)$, $y=y_e$. Frente a la lista constante en $x_i$ queremos la desigualdad simultánea
$$
  |p|_{\widehat B}-\widehat B_i(x_i)+P(x;y)-P(x_i;y)
      \le C n^{-J},\qquad p_i\le\dots\le p_1=x.                 \tag{Concentración}
$$
Con $x=x_i$ da también el control sin campo. Todos los argumentos que siguen se hacen bajo los controles de §4.

### 5.1. Extremos exteriores

Si $x\notin[-L,L]$, la contribución **sin** cambio de ley respecto de la lista constante, incluido el campo, es a lo sumo $C n^\xi L^2$. En efecto $|p|_B\le U_i(x)+B[i,0]$, y el descuento del campo absorbe el crecimiento en $|x|$. Para calcular el incremento determinista que añade la modificación se integran $d_j-a_j$ en la fila activa, primero en la fila $i$ desde $-\infty$ hasta $p_i$, luego en filas decrecientes hasta $x$. Se resta el mismo incremento para la lista constante. Cambiar la base de las primitivas al extremo izquierdo no afecta esta diferencia. Las contribuciones con $a_j$ dentro del recorte cuestan $O(L^2)$ por la longitud total a recorrer.


En $[-L,x_i]$ ninguna fila activa $j\le i$ tiene $d_j>d_i$ salvo en extremos irrelevantes para la integral. Si $x<-L$ se pierde en toda esa longitud como mínimo $M L$ por unidad. Si $x>L$ se pierde en toda la longitud $[x_i,L]$ también al menos $M L$ por unidad, pues toda fila activa ya pasó su pico. En ambos casos se gana un margen de orden $M L^2$, suficiente.

### 5.2. El costo del pasado a izquierda de la ventana

Ahora $|x|\le L$. Pongamos $p'_j=p_j\vee(-L)$ y sea $m$ el número de $p_j<-L$ con $j\ge2$. Por la expresión con diferencias entre vecinos de §2, el exceso de $|p|_{\widehat B}$ sobre $|p'|_{\widehat B}$ se acota por $m n^\xi\sqrt L$, ya que antes de $-L$ no cambiaron las derivas y vale (Pasado).

Sea $\mathcal D$ la pérdida determinista de la lista $p'$ frente a la diagonal para las derivadas **totales** $d_j$ en $[-L,L]$. Si termina antes de $x_i$ extendemos con pendiente cero hasta $x_i$. Hasta ese punto siempre se pierde o empata frente a $d_i$, y después de él sólo se pierde frente a cero. Sobre $[-L,-L/2]$, la fila activa, mientras existe, es $j\le i-m$ y estamos antes de todos los picos. La pérdida por unidad es al menos
$$
 M\sum_{a=j+1}^i Q_a(t)\ge c M m/\sqrt L .
$$
Tras el final de la lista se pierde al menos $ML$ por unidad en ese intervalo, también suficiente porque $m\le k\le L^{3/2}$. Así $\mathcal D\ge c M m\sqrt L$. Se absorbe el costo del pasado con $\mathcal D/3$ para $n$ grande. Esta cuenta cubre también saltos múltiples en $-L$ y $m=0$.

### 5.3. Tramos de la lista en la ventana

En lo sucesivo escribimos $p$ para la lista recortada. Pongamos $r=(x_i-p_i)_+$ y $r_+=(x-x_i)_+$. Si $p_i<x_i$, el intervalo $[p_i,x_i]$ consta de dos partes sucesivas.


- Primero se recorren porciones de filas $j<i$ antes de su propio pico. Sea $l_j$ la longitud de cada una de ellas, cero si la fila no aporta. Sea $S_1=\sum_{j<i}(i-j)l_j$.
- Después se recorren sólo filas a la derecha de su pico o ya terminó la lista. Es un tramo terminal de longitud $r_0$. En efecto, los picos en el orden de visita son no crecientes mientras el tiempo de recorrido aumenta.

Si $r=0$ ponemos estas cantidades iguales a cero. Siempre $r=r_0+\sum_{j<i}l_j$. En la primera parte, para $j<a\le i$ se tiene $t\le x_j\le x_a\le x_i$, de donde $Q_a(t)\ge 1/\sqrt{r+\rho}$. La pérdida por unidad en esa fila es $\ge M(i-j)/\sqrt{r+\rho}$. En el tramo terminal la pérdida por unidad es al menos $M(L+\sqrt k Q_i(t))$. Lo mismo vale a derecha de $x_i$ hasta $x$ si $x>x_i$. Integrando,
$$
 \mathcal D/M\ \ge\
 \frac{S_1}{\sqrt{r+\rho}}+L|x-x_i|
       +2\sqrt k\,[\sqrt{r_0+\rho}+\sqrt{r_++\rho}-2\sqrt\rho].
       \tag{Pérdida}
$$
Aquí para $x<x_i$ la longitud $x_i-x$ está contenida en el tramo terminal. Esta cuenta incluye $i=1$ sin intervalos de filas anteriores.

Pongamos
$$
     Q=\sqrt r+\sqrt{S_1}+\sqrt{k r_0}+\sqrt{k r_+}+L|x-x_i|.
$$
Se sigue
$$
             Q\le C(\mathcal D/M+\sqrt{k\rho}).                   \tag{Pago}
$$
En efecto $\sqrt{r_0},\sqrt{r_+}$ se pagan restableciendo $\sqrt\rho$ en cada diferencia. Si $r\le \rho$ o $r_0\ge r/2$ queda también controlada $\sqrt r$. En los demás casos $S_1\ge r-r_0\ge r/2$, suficiente para ese término. Por último $\sqrt{S_1}\le (S_1/\sqrt{r+\rho}+\sqrt{r+\rho})/2$.


### 5.4. Pago de las oscilaciones

La diferencia browniana entre la lista recortada y la constante empieza con $W_i(p_i)-W_i(x_i)$. A izquierda esto cuesta una raíz de $r$ en la cuenta de (Oscilación). Si $p_i>x_i$ se incluye el primer incremento en la parte a derecha. En los tramos de longitudes $l_j$ se usa
$$
 \sum_{j<i}\sqrt{l_j}
       \le \sqrt{S_1}\left(\sum_{j<i}\frac1{i-j}\right)^{1/2}
       \le C\sqrt{S_1\log(2k)} .
$$
Los intervalos restantes se subdividen en $x_i$ y en el inicio del tramo terminal a izquierda cuando los atraviesan. La suma de las raíces de sus longitudes es $\le C(\sqrt{k r_0}+\sqrt{k r_+})$ por Cauchy. En todos estos usos hay $O(k)$ intervalos. La parte del campo se paga con (Oscilación de la hoja), pues $\sqrt{|x-x_i|}\le\sqrt r+\sqrt{r_+}$. Por tanto las contribuciones aleatorias a la ventaja son a lo sumo
$$
 C n^\xi\big(\sqrt{\log(2k)} Q+k\sqrt\rho\big)
          \le C n^{2\xi}(\mathcal D/M+k\sqrt\rho).
$$
El primer término se absorbe con otro tercio de $\mathcal D$ y $n^{2\xi}k\sqrt\rho\le C n^{-J}$. Sumando §5.2 resulta (Concentración). No se multiplicó la raíz de la longitud total por el número de filas.

## 6. Lectura de la matriz

La lista constante es admisible en ambos supremos al haber acceso en la ventana. Por (Concentración),
$$
  \left|(P\widehat U_i)(y)-\widehat U_i(x_i)-P(x_i;y)\right|
       \le C n^{-J}
$$
en todas las consultas, con $\widehat U_i$ calculado a partir de las curvas modificadas. En efecto se resta el supremo de las listas de extremo fijo $x_i$ sin campo al de las listas de extremo libre con campo. El anclaje se cancela. El valor con piso coincide en ese suceso.


Fijemos
$$
  v=n^{b+J+3},\qquad
  l=\lceil\exp(n^{12\xi}(k^3+kY^3))\rceil .
$$
Entonces $v\le u^{1/10}$ para $n$ grande y están en rango los $a_j$ y las consultas. La condición temporal de §1 garantiza $T\ge\exp(l^a)$ para cualquier $a$ fijo a $n$ suficientemente grande. Dado el test acotado Lipschitz de la matriz, se suaviza a radio $n^{-J}$ por convolución producto como en V §7. El error es $\le n^{-J}$ y las segundas derivadas cuestan a lo sumo $C n^{2J}$, sin factor de dimensión. En (Intercambio amplio) trasladamos el argumento del test suavizado por el vector $-(U_{i(e)}(x_{i(e)}))_e$ conocido con $B$. Sea $\Delta_B$ la diferencia de medias condicionales. Por §3 y $|\Delta_B|\le 2$,
$$
 \left|\mathbb E_B Z\Delta_B\right|
       \le C e^{E/4}u^{-1/10}
       = C\exp(E/4-(\log l)/15000)
       \le C n^{-J}.
$$
La última desigualdad resulta de (Energía) y $9\xi<12\xi$. Esta diferencia corresponde ya a las dos leyes con las curvas modificadas. Sustituimos las lecturas por las evaluaciones de matriz restando los perfiles modificados como acabamos de probar. El costo es $O(n^{-J})$ por (Concentración) y por la probabilidad de las excepciones en la ley de las curvas **con la modificación construida**. Retiramos también la suavización. Así queda (Matriz por orígenes). Ni el costo de esa sustitución ni el de suavizar están multiplicados por la norma de la densidad.


## 7. Consecuencia para las cuatro variables

Para todo compacto interior $\mathcal K$ de las cuatro coordenadas, todo $p$ fijo, $1\le p<\infty$, y todo $0<\theta<1/24$ se deduce
$$
     W_p\big(\operatorname{Ley}(\widetilde A|_{\mathcal K}),
                    \operatorname{Ley}(R|_{\mathcal K})\big)
              \le C_{p,\theta,\mathcal K}(\log\log T)^{-\theta}.
 \tag{Campo por orígenes}
$$
Se mantienen las uniformidades y conclusiones sobre datos crudos de VI.

En efecto en VI la hoja elemental tiene horizonte físico $T/n$, $k=O(n^{8/3+\delta})$ orígenes y $Y=2n^{2/3+\delta}$. Aunque las matrices completas requieren hasta $O(n^{16/3+2\delta})$ parejas, aquí basta
$$
             k^3+kY^3\le C n^{8+3\delta}.
$$
Fijemos $J>2+p/3$ y $b=8$. El costo truncado de las matrices acopladas en VI §5 es ahora $C n^{-J}$ por intervalo, cuantizando a error esperado $n^{-J}$. El resto de VI §§2–5 se conserva, con probabilidad excepcional $O(n^{1-J})$ en §5 y costo en norma $p$ de orden $n^{-1/3+\delta}$. Tomando
$$
             n=\lfloor(\log\log T)^{1/(8+3\delta+2\eta)}\rfloor
$$
se satisface la condición temporal de §1 para $T/n$ a $T$ grande y también el crecimiento suficiente para (Elemental) de VI. Basta elegir $\delta,\eta$ positivos suficientemente pequeños. Se usa un mismo acoplamiento de las consultas sobre el compacto para cada $T$ y $p$ fijados.

