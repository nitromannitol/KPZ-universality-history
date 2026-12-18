# Separación y cercanía a un máximo con dos parámetros

## 1. Cota

Sea $\mathcal L$ el paisaje dirigido de referencia con las unidades de [73](../prueba/73_referencia.md). Sean $0<s,w\le1$, $0<q\le1$, $r>0$, $\theta\ge0$, $x_i<x_j$, $y,z$ reales, todos deterministas. Ponemos
$$
 \begin{aligned}
    H_a(u)&=\mathcal L(x_a,0;u,s) \quad(a=i,j),\\
      G(u)&=\mathcal L(u,s;y,s+w),\\
    E&=\{\Delta_{[z,z+q]}(H_j-H_i)>0\},\\
    C_\theta&=\left\{\sup_{|u-z|\le r}
                  \{H_i(u)+G(u)-H_i(z)-G(z)\}\le\theta\right\},\\
    B&=2+s^{-1}+w^{-1}+r^{-1}+|x_i|+|x_j|+|y|+|z|,\\
    K&=B\big(1+\log(1/q)\big),\qquad b=\theta+\sqrt q .
 \end{aligned}
$$
El incremento $\Delta$ se toma de izquierda a derecha. La primera losa y la columna $G$ son independientes.

**Teorema.** Existen constantes absolutas $C,c$ positivas tales que
$$
                   \mathbb P(E\cap C_\theta)
                           \le C K^c \sqrt q\, b^3.
                   \tag{Cuarto orden}
$$
No se exige separación mínima entre los dos orígenes ni relación entre $q$ y $\theta$. Para el contacto con el origen mayor se obtiene la misma cota centrando en el extremo derecho y reflejando las abscisas de las dos losas por [Dauvergne y Virág v4, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108).


En particular para $\theta=O(\sqrt q)$ el costo es $q^2$ salvo un factor polinómico en $K$. La cota anterior de [N383](dos_huecos_inversos.md) para $\theta=c_0q^{0.49}$ tiene exponente $1.59$. Aquí el exponente para esa tolerancia es $1.97$ con el mismo tipo de prefactor en su régimen. No afirmamos una cota inferior.

Usamos el convenio de que $\lesssim$ permite un factor $C K^c$ que puede cambiar de una aparición a otra, siempre con exponentes absolutos. Todos los cortes probabilísticos de oscilación que siguen se podrán pagar con $C q^4$ en el límite superior, incluso tras uniones de orden $1+\log(1/q)$. Al final esto se absorbe porque $\sqrt q\, b^3\ge q^2$. En particular, no necesitaremos sacrificar una potencia fija de $q$ para hacer un corte.

La prueba descompone en intervalos diádicos según el último aumento del segundo máximo corrido. Cuando las dos primeras líneas se pueden remuestrear con buena probabilidad de orden en la escala elegida, se combinan dos costos de orden de esa escala, uno por dos huecos inversos y otro por los dos tramos exteriores de la prueba del máximo. En el caso de un hueco pequeño en el centro se usan la densidad del hueco libre y su supervivencia a ambos lados.

## 2. Herramientas para puentes

### 2.1. Dos o tres movimientos con distancias iniciales distintas

Sean dos o tres movimientos brownianos independientes de varianza dos por unidad, en orden creciente inicialmente. Para una duración $h>0$ supongamos que cada deriva multiplicada por $\sqrt h$ tiene módulo a lo sumo $A\ge1$. Las probabilidades de conservar el orden hasta $h$ están acotadas por


$$
       C A\,\frac{d_1}{\sqrt h},\qquad
       C A^3\,\frac{d_1 d_2(d_1+d_2)}{h^{3/2}}
                          \tag{Orden desigual}
$$
respectivamente, con $d_j$ los huecos sucesivos. Basta observar hasta $h/A^2$ y escalar a una unidad con derivas acotadas por uno. Con dos líneas la cota es la de reflexión en [72, (Dos-máximos)](../prueba/72_unicidad.md). Con tres líneas, si algún hueco reescalado supera uno, basta la cota de dos para la otra pareja.

Cuando ambos huecos reescalados son a lo sumo uno, trasladamos los puntos iniciales a $0=a_1<a_2<a_3\le2$. Sin deriva la densidad en los puntos finales ordenados $v_i$ bajo supervivencia, sin normalizar, es
$$
                \det\big(p(v_i-a_j)\big)_{i,j\le 3},
        \qquad p(v)=(4\pi)^{-1/2}e^{-v^2/4}.
$$
Es la cancelación después del primer encuentro de [72](../prueba/72_unicidad.md). Un contacto sin cruce antes del extremo final tiene probabilidad cero. Las derivas multiplican la densidad por un factor a lo sumo $C e^{C\sum_i |v_i|}$, pues las leyes de puente a extremos fijados son las mismas.


Con $F(a)=(p(v_i-a))_i$, al restar la primera columna de la segunda y la segunda original de la tercera se extraen los dos huecos. Las columnas modificadas son promedios de $F'$ en los dos intervalos. Su diferencia es acotada, coordenada a coordenada, por $a_3\sup_{0\le a\le2}|F''_i(a)|$. Las entradas de cada fila y sus derivadas hasta ese orden están acotadas por $C e^{-c v_i^2}$. Restando las dos columnas modificadas e integrando resulta el factor adicional $a_3$. Esto prueba (Orden desigual), incluso con orden débil por límite al agrandar los huecos.

### 2.2. Puentes y asociación

Recordamos las comparaciones usadas después.

1. En un puente de varianza dos y longitud $T$, los incrementos en un intervalo interior de longitud $a\le T/2$ tienen densidad a lo sumo $\sqrt 2$ frente a los de un movimiento de la misma varianza y deriva de la cuerda. Se condiciona el movimiento en terminar en la media y se acota la densidad del incremento restante. Se puede leer el intervalo en ambos sentidos desde un punto interior, dando en el mayorante dos movimientos independientes con derivas opuestas.
2. En tres puentes libres independientes sobre $[z-2L,z+2L]$, dados todos sus incrementos en $[z-R,z+R]$, $R\le L$, la diferencia de dos valores en $z$ tiene densidad a lo sumo $C/\sqrt L$. En cada línea quedan los incrementos libres de dos tramos de longitud $2L-R$, con su suma dada. El primero tiene varianza condicional $2L-R$, y las tres líneas siguen siendo independientes bajo ese condicionamiento.


3. En un puente condicionado a superar una barrera inferior continua con extremos estrictamente admisibles, para un suceso creciente $D$ y uno decreciente $C$ de las clases que intervienen se tiene
$$
            P_{\rm cond}(D\cap C)
                     \le P_{\rm cond}(D)\,P_{\rm libre}(C).
                    \tag{Signos}
$$
Primero se usa la asociación bajo el condicionamiento y luego se elimina la restricción inferior en el segundo factor por asociación del puente libre. Sirve también para el producto de puentes independientes. Véase [N326 §5](../lecturas/separacion_airy.md). Para precisar la extensión a restricciones débiles, en una malla el puente condicionado por pisos fijos se genera por transiciones crecientes en el valor precedente. La razón de densidades a valores precedentes ordenados, mayor frente a menor, es creciente en el nuevo valor por el cociente de los dos núcleos gaussianos. El factor de continuación y los pisos son comunes. El orden de razones implica orden estocástico por comparación a ambos lados del cruce de las densidades. Los cuantiles con uniformes independientes dan la asociación, empezando por la desigualdad de covarianza para dos funciones crecientes de una variable y luego por inducción.

En mallas crecientes densas se pasa primero con pruebas cilíndricas fijas, pues los indicadores de piso decrecen al de orden débil, igual casi seguramente al estricto en las condiciones indicadas por la descomposición triangular del puente de [N386 §6](bilateral_finita.md). Se pasa luego a intersecciones numerables de cotas coordenadas y a uniones crecientes de tales pruebas. Esto incluye un máximo bajo un techo, estricto o débil, con los extremos fijos. Las pruebas crecientes y decrecientes de (Signos) serán de este tipo.


## 3. Preparación a dos escalas

Usamos
$$
              L=s^{2/3},\quad L'=w^{2/3},\qquad
         R=\min\{r,L/4,L'/4,1/8\}\ge 1/(8B).
$$
Para $q\ge R/8$ la conclusión es trivial por $q^2\gtrsim 1$. Restrinjamos la prueba del contacto al radio $R$.

### 3.1. La losa finita

Trabajamos con la pareja de [N383 §3](dos_huecos_inversos.md) en el mismo ambiente de movimientos brownianos. En variable física escribimos, para $l=1,2,3$,
$$
  u'=(u-x_i)s^{-2/3},\quad A_l(u)=s^{1/3} A_l^n(u'),\qquad
  U_l(u)=s^{1/3} F_l(u').
$$
Con $n$ suficientemente grande, los intervalos utilizados están a la derecha del segundo origen en el problema finito. Las curvas $A_l$ son las líneas de Dyson reescaladas y centradas por una función afín. La pareja $(A_1,A_1+U_1)$ converge en ley a $(H_i,H_j)$ en la ventana y por separado las tres $A_l$ convergen conjuntamente a las tres líneas parabólicas de Airy vistas en $u'$ con factor $s^{1/3}$ en altura. Se usan los teoremas 1.3 y 2.1 de [DOV v7](https://arxiv.org/pdf/1812.00309v7).


Los $U_l$ sólo usan líneas desde $l$ hacia abajo hasta el punto de evaluación. Son continuos y no decrecientes. Para $l=1,2$,
$$
  g_l=A_l-A_{l+1},\qquad D_l=g_l+U_l-U_{l+1}\ge0,\qquad
  U_l(e)=\max\left\{U_l(d),\max_{[d,e]}(U_{l+1}-g_l)\right\}.
$$
En particular, si $U_l(e)>U_l(d)$, entonces $D_l(e)\le \operatorname{osc}_{[d,e]}g_l$. Es (Último salto). Por (Huecos inversos) y (Dos huecos) de N383 §§2 y 3, en cualquier punto determinista $u$ utilizado y para $a_1,a_2>0$,
$$
 \begin{aligned}
      \limsup_{n\to\infty}\mathbb P\{D_1(u)\le a_1,D_2(u)\le a_2\}
                                  &\lesssim a_1a_2,\\
      \limsup_{n\to\infty}\mathbb P\{D_1(u)\le a_1\}
                                  &\lesssim a_1 .
 \end{aligned}
 \tag{En una sección}
$$
En efecto se usa el mismo ensamble invertido para los dos excesos. Se requieren los dos mínimos de huecos, o sólo el primero, debajo de umbrales $s^{-1/3}a_l$ en un intervalo de longitud $(x_j-x_i)s^{-2/3}$. Se pasa al límite por cerrados, con el costo para una sola entrada dado también en N383 §2 al hacer una sola parada. Longitud y cambio de alturas son de tamaño polinómico en $B$.


### 3.2. Cortes de oscilación y reducción de la columna

Fijamos $\Lambda=C K^c\ge 1$ con constantes absolutas suficientemente grandes. Pediremos para los tres $A_l$ las cotas
$$
       \operatorname{osc}_{[z-2h,z+2h]}A_l\le\Lambda\sqrt h
                    \qquad (h=q,R,L)
$$
y para cada escala adicional en $[q,R]$ de la lista diádica de §4. En $G$ pedimos que las pendientes de sus dos cuerdas desde $z$ a distancia $L'$ tengan módulo a lo sumo $\Lambda$.

La probabilidad de fallo conjunto tiene límite superior $\le C q^4$. Se aplica Portmanteau para los cerrados de mala oscilación a parámetros fijos. Por [N371 §2, (Incrementos libres)](trasladar_paisaje.md), en cada línea límite compensada por la parábola, en las mallas diádicas de paso $4h\,2^{-j}$, los incrementos exceden en módulo $C_0(K+\sqrt j)\sqrt{h\,2^{-j}}$ con probabilidad por arista a lo sumo $C\exp(-c C_0^2(K^2+j))$. Se suma en las $2^j$ aristas y después en $j$ y en las $O(1+\log(1/q))$ escalas. La suma de los umbrales controla la oscilación por continuidad. Las parábolas en esa caja tienen pendientes de tamaño polinómico en $B$ y $1/\sqrt{L'}\lesssim 1$. Para la columna se usa también [72, (Módulo-columna)](../prueba/72_unicidad.md). Los costos se entienden antes de todo condicionamiento.


Sea $E_n=\{U_1(z+q)>U_1(z)\}$. Sólo con la oscilación en $q$, este aumento implica $D_1(z+q)\le 2\Lambda\sqrt q$. Por (En una sección) y el abierto de incremento positivo se tiene $\mathbb P(E)\lesssim\sqrt q$. Así, para $b^2\ge R/8$ terminamos. En lo restante $q\le b^2<R/8$.

Tomemos dos movimientos $B_\pm$ de varianza dos desde cero, independientes entre sí y de la primera losa. Pongamos
$$
 \mathcal B(z\pm t)=B_\pm(t)-\Lambda t,\qquad
 C^n=\left\{\sup_{|x-z|\le R}
               \big(A_1(x)-A_1(z)+\mathcal B(x)\big)\le b\right\}.
$$
Entonces
$$
       \mathbb P(E\cap C_\theta)
          \le 2\limsup_{n\to\infty}\mathbb P(E_n\cap C^n)+C q^4.
                  \tag{Columna libre}
$$
En efecto, agrandamos la tolerancia a $b>\theta$ con desigualdad estricta y aplicamos Portmanteau al abierto conjunto, con $G$ ya en su ley límite independiente. A $n$ fijo condicionamos en la primera losa y, en la segunda, en los datos de [72, (Columna)](../prueba/72_unicidad.md) a radio $L'$. La prueba es decreciente en ambas ramas, el centro está fijado y $R\le L'/2$. Con las pendientes admitidas bajamos las dos derivas a $-\Lambda$. Se retiran los datos condicionados, con costo de excepción sólo para las pendientes excluidas. Esta liberación se hace antes de trasladar la prueba del máximo a otros centros.


En el mayorante agregamos los cortes $\sup_{|x-z|\le h}|\mathcal B(x)|\le3\Lambda\sqrt h$ para las mismas escalas $h\le R$ por reflexión y unión, con costo $O(q^4)$. Al usar los cortes sólo retendremos las consecuencias indicadas en cada paso.

### 3.3. Dos tramos exteriores

Sean $z-R/4\le a\le z\le c\le z+R/4$. En $[z-R,a]$ y $[c,z+R]$ se pide
$$
    A_1(x)-A_1(p)+\mathcal B(x)-\mathcal B(p)\le \lambda,
    \quad\text{con }p=a,c\text{ respectivamente},\qquad \lambda>0 .
$$
Escribamos $T_\lambda$ para las dos condiciones y $P$ para la restricción de que las dos cuerdas de $A_1$ en esos tramos tengan desplazamientos en módulo a lo sumo $\Lambda\sqrt R$. Sea $D$ una prueba de la primera losa creciente en la primera línea con todo lo demás fijo, incluidas las puntas y la primera línea fuera del interior de esos tramos, como en §2.2. Entonces a $n$ finito
$$
                \mathbb P(D\cap P\cap T_\lambda)
                       \lesssim \lambda^2\,\mathbb P(D).
                        \tag{Dos tramos}
$$


Para demostrarlo se trabaja con **las líneas ordenadas de Dyson** en una ventana determinista que empieza en el segundo origen $\bar X>0$ en las coordenadas brownianas de N383 §3 y llega más allá de todos los tramos. En esa ventana se revelan las líneas desde la segunda, y la primera salvo en los dos abiertos de la prueba. Permanecen ocultos los movimientos originales, el ensamble invertido y los valores de los máximos que requieran leer partes no reveladas. Se usa [N361 §2, (Orden de Dyson)](trasladar_hoja.md). Los factores de los extremos están fijos. La ley interior es un producto de puentes sobre la segunda línea. A $\mathcal B$ fijo se aplica (Signos) a $D$ y $T_\lambda$. En el segundo factor, ya con puentes libres, basta probar hasta la mitad de cada tramo desde su punta interior. Promediamos en los dos incrementos exteriores de $\mathcal B$. Por §2.2.1 y la independencia, con factor dos basta la supervivencia bajo $\lambda$ de dos movimientos de varianza cuatro, uno por tramo, con derivas en módulo a lo sumo $\Lambda+2\Lambda/\sqrt R$. Es una diferencia de dos movimientos libres de varianza dos con esas derivas repartidas. Cada supervivencia cuesta $\lesssim\lambda$ por (Orden desigual) y $R^{-1}\lesssim 1$. Al promediar el primer factor se obtiene la afirmación. El primer factor conserva su ley condicionada por el piso.

## 4. Partición por el último aumento

Tomamos $h_j=2^j b^2$ desde $j=0$ hasta el primer $J$ con $H=h_J>R/8$, de modo que $H\le R/4$. Es una lista de $O(1+\log(1/q))$ escalas. Para el evento $E_n\cap C^n$ y con los cortes de §3.2 separamos tres casos.


1. $U_2(z+q)>U_2(z-h_0)$.
2. $U_2$ es constante en $[z-H,z+q]$.
3. Para una escala $\delta=h_j$, $j<J$, con $u=z-\delta$, se tiene
$$
 U_2(u)>U_2(z-2\delta),\qquad U_2 \text{ constante en }[u,z+q].
$$
La exhaustividad se sigue comparando los valores en los extremos por monotonía.

### 4.1. Aumento hasta la primera escala

Sea $D$ la intersección de $E_n$ y la condición del caso 1, sin cortes ni restricción de contacto. Entonces
$$
                     \limsup_n\mathbb P(D)\lesssim \sqrt q\, b .
$$
En efecto por §3.1 y los cortes en $q,h_0$, salvo un fallo de límite superior $C q^4$, se necesitan $D_1(z+q)\le2\Lambda\sqrt q$ y $D_2(z+q)\le2\Lambda b$. Se usa (En una sección).

Para $(a,c)=(z,z+q)$ la prueba $D$ es creciente en la primera línea libre de (Dos tramos). El segundo aumento está fijado. El primero dice que el máximo de $U_2-g_1$ en la celda supera el máximo corrido hasta $z$. El máximo en la celda queda fijo, el anterior sólo puede disminuir al elevar la primera línea a la izquierda. Por $C^n$ y los cortes en $R,q$ se necesitan $P$ y $T_{6\Lambda b}$, trasladando la restricción a derecha de la celda a la altura en $z+q$. Se aplica (Dos tramos) con el $D$ sin cortes. El costo en límite superior de esta rama es $\lesssim b^2\sqrt q\,b$.


### 4.2. Órdenes necesarios en un intervalo sin aumento de la segunda línea de máximos

En cada uno de los otros casos, con $\delta=H$ en el caso 2, $U_2$ es constante desde $u=z-\delta$ hasta $z+q$. El aumento de $U_1$ implica que en $[u,z]$ el hueco $g_1$ es al menos su mínimo sobre la celda. Por la oscilación en $q$, $g_1(x)\ge g_1(z)-2\Lambda\sqrt q$ allí. Escribimos $A_i^\pm(t)=A_i(z\pm t)-A_i(z)$. Así hacen falta
$$
 \begin{array}{ll}
 A_2^-(t)-2\Lambda\sqrt q\le A_1^-(t)\le -\mathcal B(z-t)+b,
                                      &0\le t\le\delta,\\
 A_1^+(t)\le-\mathcal B(z+t)+b,        &0\le t\le R .
 \end{array}
                    \tag{Órdenes centrales}
$$
Para incrementos libres independientes con derivas cuyo módulo por la raíz de la duración está acotado por un polinomio fijo en $K$, la primera prueba en duración $\delta$ o $\delta/2$ cuesta
$$
                 \lesssim \frac{\sqrt q\, b^2}{\delta^{3/2}}.
$$
Es (Orden desigual), pues el producto de los dos huecos por su suma es $2\Lambda\sqrt q\, b(2\Lambda\sqrt q+b)$. Para la segunda prueba el costo en duración $d$ es $\lesssim b/\sqrt d$. En particular para ambas en las dos mitades desde $z$ de duración $\delta/2$ el producto es $\lesssim\sqrt q\, b^3/\delta^2$.


## 5. Una ventana grande

Para el caso 2 y una parte del caso 3 sólo retendremos condiciones cerradas sobre $A_1,A_2,A_3,\mathcal B$, incluidas las de desplazamientos de las tres cuerdas en $[z-2L,z+2L]$ por §3.2. Pasamos primero al límite superior y usamos la ley de las tres líneas de Airy a la escala indicada, independientes de $\mathcal B$. Se dan las demás curvas y el exterior de la ventana. Por Gibbs se usan tres puentes libres independientes en la ventana, se mayoran los numeradores conservando sólo condiciones necesarias y se divide por la probabilidad $Z$ de orden completo sobre la cuarta curva. Se tiene
$$
                           \mathbb E(1/Z)\le C
$$
por [N328 §6.1, (Aceptación) y (A3)](../lecturas/disjuntas.md), o (Ventanas) con una ventana. En la ley sin reescalar la longitud es cuatro y la traslación del centro cambia la ley por una función afín común.

Para pruebas sólo de incrementos en $[z-R,z+R]$ usamos §2.2.1 en cada uno de esos puentes, con derivas de cuerda de módulo $\le \Lambda/(4\sqrt L)$. Tras los cortes de puntas, las cotas que se dan para esos movimientos son uniformes en los datos exteriores. El factor $1/Z$ se promedia al final.

### 5.1. Caso 2

Sólo se retienen (Órdenes centrales) hasta $H/2$ por lado y las cotas de las cuerdas. En los movimientos libres, los dos lados son independientes. Por §4.2 el costo en límite superior es $\lesssim\sqrt q\, b^3/H^2\lesssim\sqrt q\, b^3$.


### 5.2. Caso 3 con un hueco pequeño

En la escala $\delta$ supongamos que $g_l(z)\le 20\Lambda\sqrt\delta$ para $l=1$ o $2$. Fijemos ese $l$ y sumemos al final. Además de los cortes de las cuerdas grandes, retenemos sólo las siguientes condiciones cerradas.

- $0\le g_l(z)\le20\Lambda\sqrt\delta$.
- (Órdenes centrales) en toda su extensión.
- $g_l(x)-g_l(u)\ge-24\Lambda\sqrt\delta$ en $[z-R,u]$ y $g_l(x)-g_l(z)\ge-24\Lambda\sqrt\delta$ en $[z,z+R]$.

Las últimas pruebas son necesarias por el orden y la oscilación en $\delta$. Ya no hace falta mirar los excesos finales.

En los tres puentes libres de la ventana grande, dados los incrementos de $[z-R,z+R]$ y $\mathcal B$, la primera condición cuesta $\lesssim\sqrt\delta$ por §2.2.2. Las otras dos sólo usan tales incrementos y $\mathcal B$. Se pasa a movimientos independientes con las derivas mencionadas y se calcula por tramos.

- De $u$ hacia $z-R$, la supervivencia de la diferencia iniciada a altura $24\Lambda\sqrt\delta$ cuesta $\lesssim\sqrt\delta$, pues $R-\delta\ge3R/4$.
- De $z$ hacia $u$, la primera prueba de (Órdenes centrales) cuesta $\lesssim\sqrt q\, b^2/\delta^{3/2}$.

- De $z$ hacia $z+R$, la prueba de contacto cuesta $\lesssim b$ y la supervivencia de la diferencia $\lesssim\sqrt\delta$. Si $l=2$ son independientes en el mayorante. Si $l=1$, dado el primer movimiento se usan dos movimientos independientes para las dos pruebas. Las probabilidades condicionales son decreciente y creciente respectivamente en el primer movimiento. Por asociación de sus valores, la intersección cuesta a lo sumo el producto también en ese caso.

Multiplicando gracias a los incrementos independientes en tramos disjuntos y promediando $1/Z$ obtenemos
$$
        \lesssim\sqrt\delta\cdot\sqrt\delta\cdot
         \frac{\sqrt q\,b^2}{\delta^{3/2}}\cdot b\sqrt\delta
                      =\sqrt q\, b^3 .
$$
El uso de la densidad en el centro precede al reemplazo de los incrementos por movimientos libres.

## 6. Caso 3 con dos huecos grandes

Queda $g_1(z),g_2(z)>20\Lambda\sqrt\delta$. Trabajamos a $n$ finito y escribimos $v=z+\delta$.

### 6.1. Pruebas que quedan fuera de la ventana interior

Se necesita el suceso
$$
          D_{\rm pas}=\{D_1(u)\le 4\Lambda\sqrt\delta,\quad
                         D_2(u)\le 4\Lambda\sqrt\delta\}.
$$
En efecto $U_1(u)\le U_2(z+q)-\min_{[z,z+q]}g_1$ por el primer aumento, y $U_2(z+q)=U_2(u)$. Para $D_2(u)$ usamos el aumento en $[z-2\delta,u]$. Ambos controles siguen de la oscilación en $\delta$. Por (En una sección)
$$
                   \limsup_n\mathbb P(D_{\rm pas})\lesssim\delta.
$$


En los dos tramos exteriores con $(a,c)=(u,v)$ necesitamos $P$ y $T_{6\Lambda\sqrt\delta}$ por los cortes y $b\le\sqrt\delta$, trasladando el nivel desde $z$ a cada una de esas dos puntas interiores.

Por último, las cuerdas de $A_1,A_2$ en $[u,v]$ tienen desplazamientos en módulo $\le\Lambda\sqrt\delta$, la superior excede a la inferior y ésta a la curva $A_3$ en todo el intervalo por al menos $5\Lambda\sqrt\delta$. Cada cuerda difiere de la altura de su línea en $z$ en a lo sumo $\Lambda\sqrt\delta$ y lo mismo vale para $A_3$ respecto de su propio valor central. Denotamos por $Q$ sólo estas restricciones de desplazamiento y de separación de las cuerdas entre sí y de la tercera curva. Son medibles sin conocer los interiores de las dos primeras curvas.

### 6.2. Primero el centro

En la ventana determinista del §3.3 damos las líneas de Dyson desde la tercera y las dos primeras salvo sus interiores en $(u,v)$. Se mantienen las mismas exclusiones de información que en §3.3. Damos también los incrementos de $\mathcal B$ en los dos tramos exteriores. Quedan fijos $D_{\rm pas},P,T_{6\Lambda\sqrt\delta}$ y $Q$. No se dan los valores de $\mathcal B$ en $u,v$, sólo los incrementos exteriores. En el centro de $[u,v]$ exigimos (Órdenes centrales) hasta $\delta/2$ a ambos lados y descartamos las demás condiciones interiores, incluidos los cortes y los dos huecos en $z$.


Por (Orden de Dyson) la ley de las dos curvas se obtiene condicionando dos puentes libres al orden sobre la tercera. En $Q$ la probabilidad de aceptación está acotada inferiormente por una constante universal, pues bastan desviaciones a las cuerdas menores que $\sqrt\delta$ en dos puentes de varianza dos y longitud $2\delta$. Dividimos por esa cota, quitamos el orden en el numerador y pasamos a movimientos independientes para los incrementos en $[z-\delta/2,z+\delta/2]$ por §2.2.1. Las derivas por $\sqrt\delta$ están acotadas por $\Lambda$. Los incrementos centrales de $\mathcal B$ son independientes de los datos. Por §4.2, tras promediar y descartar $Q$ se ha obtenido el mayorante
$$
        C K^c\,\frac{\sqrt q\,b^3}{\delta^2}\,
         \mathbb P\left(D_{\rm pas}\cap P\cap T_{6\Lambda\sqrt\delta}\right).
                  \tag{Después del centro}
$$

### 6.3. Luego el exterior

La probabilidad que queda es bajo la ley original de la primera losa finita y $\mathcal B$. Podemos desintegrarla de nuevo, ahora como en (Dos tramos). Al variar la primera línea en los dos abiertos exteriores, $D_2(u)$ es fijo y $D_1(u)$ no aumenta si elevamos la primera línea. En efecto están fijos $g_1(u),U_2(u)$ y $U_1(u)$ es un máximo corrido de $U_2-g_1$ hasta $u$. Así $D_{\rm pas}$ es una prueba creciente. La última probabilidad en (Después del centro) cuesta
$$
                  \lesssim \delta\,\mathbb P(D_{\rm pas}).
$$

Resulta un costo en límite superior $\lesssim (\sqrt q\, b^3/\delta^2)\delta^2$ por escala. La extracción del factor interior fue uniforme sobre $Q$. No se ha usado independencia entre el aumento en la celda y el pasado.

Sumando los tres casos sobre la lista finita para $q,b,R$ fijos, el factor $O(1+\log(1/q))$ se incorpora a $K^c$. Se suman los errores de §3.2 y se aplica (Columna libre). Queda probado (Cuarto orden).

## 7. Primera consecuencia para la comparación de operadores

En [N395 §§6–7](identificar_espigas.md) al pedir la separación en una celda de longitud $3q$ y la cercanía a un máximo con tolerancia $C\alpha$, $\alpha=q^{0.49}$, se puede pagar $C V^C q^{1.97}$ en lugar de $C V^C q^{1.59}+e_V$. En efecto $K$ es polinómico en $V$ pues $r=V^{-30}$ y $\log(1/q)\le V$. La unión en $O(V/q)$ celdas cuesta $C V^C q^{0.97}$. El exponente en la suma de losas con los parámetros de esa prueba pasa, antes del gasto en $V=\ell^{-\epsilon}$, a
$$
                 0.99(0.98+0.97)-1.5=0.4305.
$$
Esto mejora la comparación interna para dos evoluciones continuas. No se estima aquí la velocidad de convergencia del campo microscópico.

