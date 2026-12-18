# Potencia uniforme en ventanas crecientes del campo

**15 de diciembre de 2026. Objetivo B.** En las escalas exactas la tasa para la semilla se puede tomar de potencia en el horizonte reducido $K=cT$. La misma comparación controla ventanas cuyo radio crece y donde la duración mínima tiende a cero como potencias de $K$. Para cada experimento el mismo acoplamiento sirve para todos los órdenes fijos de momento.

## 1. Resultado

Usamos el campo crudo $A$, el campo $A^+$ con piso antes del centrado y las convenciones de [381, (1)–(2), §5], [383, §1] y [388, §1]. En filas
$$
 \begin{gathered}
  i_s(x)=\lfloor\theta+Ks+\omega K^{2/3}x\rfloor,\qquad
  A^+(x,s;y,t)=
     \frac{H^+_{Ts,Tt}(i_s(x),i_t(y))
              +r(i_t(y)-i_s(x))-T(t-s)v(r)}{\sigma(c)T^{1/3}},\\
       r=-G'(c),\qquad K=cT,\qquad
       0<c\le c_0<1,\qquad 0\le\theta<1 .
 \end{gathered}
$$
Tomamos los relojes ordinarios bilaterales, fase y dirección deterministas. La uniformidad en ambas es exterior. Para $X\ge1$ sea
$$
  \mathcal W(X)=\{ |x|,|y|,|s|,|t|\le X,\quad t-s\ge 1/X\}.
$$
Existe $a_3>0$ tal que para cada $J\ge0$ fijo, con
$$
      \delta=1/1000,\qquad n=\lfloor K^{1/(a_3(J+8))}\rfloor,
                      \qquad X=n^\delta ,
$$
se pueden acoplar los relojes y un directed landscape $\mathcal L$ de manera que, para $K$ suficientemente grande,
$$
 \boxed{\begin{aligned}
   D_X&=\sup_{\mathcal W(X)}|A^+-\mathcal L|,\qquad
    D'_X=\sup_{\mathcal W(X)}
      \frac{|A^+-\mathcal L|}{1+(t-s)^{1/3}},\\
     \Pr\{D_X>n^{-3/10}\}&\le C_J n^{-J-6},\\
                     \|D'_X\|_p&\le C_{J,p}n^{-\min(3/10,(J+6)/(3p))}
                                    \qquad (1\le p<\infty).
 \end{aligned}}                                                       \tag{1}
$$
Están cubiertas simultáneamente las convenciones de inclusión de marcas en las puntas temporales. La falta de acceso de algún crudo en la ventana cuesta $\le C\exp(-d_0 M^2 K/X)$ con $M=c^{-1/2}$. Así las dos cotas de (1) valen también para los respectivos supremos crudos multiplicados por el indicador del acceso simultáneo, poniendo cero en el fallo. Para todo compacto de $s<t$ se obtiene en particular, con $J=0$,
$$
      \left\|\sup_{\mathcal C}|A^+-\mathcal L|\right\|_p
                    \le C_{p,\mathcal C} K^{-\rho_p},\qquad
                 \rho_p=\frac{\min(3/10,2/p)}{8a_3}>0 .             \tag{2}
$$
Todas las constantes pueden depender de $c_0$. Para una sucesión determinista con $K\to\infty$ se puede usar un solo paisaje.

Tomamos de N348 §9, N350 §9 y N357 §§9–10 de [393, §1], verificados en LW8–9, la estrategia de comparar todas las parejas de una malla en cada losa. Las estimaciones que siguen usan [361], [383] y [398], con el argumento de los dos lados de un corte de [388, §2]. Detallamos los cambios para el dominio creciente y la obtención de (1) sin elegir una nueva malla según $p$.

## 2. Control a duración variable

Elegimos $a_3$ tan grande que, para $a_2$ de [398],
$$
           S=K/n\ge n^{100+(J+8)a_2} .
$$
Fijamos tiempos de malla $j/n$ que cubren $[-X-1,X+1]$ con sus dos siguientes extremos exteriores. Para los extremos de la consulta redondeamos sólo los tiempos, en $\le1/n$. Consideramos la ventana ampliada de tiempos y posiciones de módulo $\le 2X$ y duraciones $\ge 1/(2X)$. Por fallo rápido entenderemos probabilidad $\le C_m n^{-m}$ para cada orden fijo $m$, admitiendo constantes según $J$. Los aciertos marginales se usan en cualquier acoplamiento.

En la ventana ampliada ponemos
$$
 U_A=A^+-\Phi(y-x,t-s),\qquad
 U_{\mathcal L}=\mathcal L+(y-x)^2/(t-s)
$$
con la función de [383]. Se cumplen para $P=A,\mathcal L$ y cada $\xi>0$, $p\ge1$ fijos
$$
                  \left\|\sup\frac{|U_P|}{(t-s)^{1/3}}\right\|_p\le C_{\xi,p} n^\xi .    \tag{3}
$$
En efecto dividimos las duraciones en escalas diádicas $w\le t-s\le 2w$, desde $w=1/(2X)$ hasta cubrir el máximo. Cubrimos los orígenes temporales a paso $w$ y en cada caja trasladamos el origen de tiempo, absorbiendo su fila entera y la fase. En unidades de esa losa dividimos abscisas por $w^{2/3}$, alturas por $w^{1/3}$. La forma de [383] se transforma con los mismos factores por su definición, pues el cociente que fija la dirección efectiva se conserva. El radio $R_w=1+4X w^{-2/3}$ es $\le C X^{5/3}$, muy inferior a $(wK)^{1/3}$. En [383, (1)] con parámetro temporal ocho, el costo en unidades totales es $\le C_{p',\epsilon}w^{1/3}R_w^\epsilon$. Al dividir por $(t-s)^{1/3}$ desaparece el factor $w^{1/3}$. Se cuentan $O(X^2+\log X+1)$ cajas. Elegimos $\epsilon$ suficientemente pequeño y $p'\ge p$ suficientemente grande para que las pérdidas en $R_w^\epsilon$ y en el número de cajas a la potencia $1/p'$ queden dentro de $n^\xi$. Se obtiene (3). El acceso en la ventana ampliada cuesta $\le C e^{-d_0 M^2 K/X}$ en probabilidad de fallo uniendo la estimación de [383] en esas cajas. Al quitar el divisor de (3) se puede perder $C X^{1/3}$, de ahí el peso de (1).

En las mismas cajas redondear los tiempos en $\le 1/n$ con las posiciones fijas cambia ambos campos en a lo sumo $n^{-0.32}$ salvo fallo rápido. En efecto para $A^+$ y el paisaje se aplica el módulo de [383, (1)] a las parejas de puntos con diferencias de tiempo $\le1/(nw)$, usando ahora $\epsilon=1/1000$. Para cada caja el costo en toda norma fija es
$$
       C w^{1/3} R_w^\epsilon
        \big((wK)^{-(1-\epsilon)/3}
               +(\sqrt{R_w/(nw)}+(nw)^{-1/3})^{1-\epsilon}\big)
                     +C w^{1/3}R_w^2/(nw).                         \tag{4}
$$
Se usó [383, (2)] para la parte determinista en la caja. El cambio de tiempo y el redondeo de filas están incluidos en el módulo con fase común. Aquí $\sqrt{R_w}\,(nw)^{-1/6}\le C X n^{-1/6}$, y (4) es $\le C n^{-0.33}$ por los rangos de $w,R_w$. Basta Markov a orden alto y la unión sobre las cajas. Para los tiempos ya redondeados por la cota de alturas (3) y [383, (2)], todas las consultas de la ventana ampliada tienen valor al menos $-C X^4$ en las dos leyes salvo fallo rápido. En efecto la parte determinista cuesta $\le C X^3$, y la fluctuación queda dentro de $X^2$ con ese costo en probabilidad.

## 3. Restricción de la composición

Tomamos los pares de tiempos de malla de la ventana ampliada, abscisas de consulta de módulo $\le2X$ y duración $\ge 1/(2X)$. Ponemos $Y=n^{1/12}$. Basta calcular la composición de crudos con todas las posiciones intermedias de módulo $\le Y$, salvo fallo rápido, simultáneamente para esas consultas.

Para comprobarlo, consideramos un corte en $z$ entre dos intervalos no vacíos, de duraciones $w_1,w_2\ge 1/n$. Aplicamos a los valores directos del prefijo y del sufijo de la cadena el techo
$$
     C n^\delta X^{1/3}(1+|z|+X)^{1/4}
                 -d_1\min\big\{|z-z_0|^2/X,\ K^{1/3}|z-z_0|\big\},    \tag{5}
$$
donde $z_0$ es el extremo fijo respectivo. Para OSBD usamos [361, (1)] en un intervalo determinista de longitud $8X$ que contiene todos los tiempos, tomando en la traslación la parte entera de la fila central del nuevo inicio. La duración regularizada en la unidad original es $w_i+1/K\le 2w_i$. Las dos filas efectivas difieren de las coordenadas continuas en $O(K^{-2/3})$ en la unidad original de abscisa. El descuento para una separación de ese orden es acotado incluso en la duración más corta. Al volver a la unidad original el prefactor de altura es a lo sumo $C X^{1/3}$, y el término lineal de descuento tiene coeficiente comparable con $K^{1/3}$. Se usan las cotas bilaterales de escala de [381, §1]. Esto da (5), tomando el umbral $n^\delta$ para la variable de momentos de todo orden. Para el paisaje se aplica la estimación de [388, (3)] en lo que concierne sólo a la referencia. Directamente, en la losa de duración $w_i$ se suman las colas del supremo compensado en pares de intervalos unitarios con el peso $(1+|j|+|j'|)^{1/4}$ de sus índices. Tienen momentos uniformes de todo orden por [289, (2)]. Se vuelve multiplicando alturas por $w_i^{1/3}$ y dividiendo abscisas por $w_i^{2/3}$, de modo que el crecimiento del peso cuesta a lo sumo el de (5). La parábola cubre el descuento. Las uniones de los fallos sobre tiempos de malla son polinómicas.

Si $|z|>Y$ el descuento de (5) es $\ge d_2 |z|$ en valor absoluto para $n$ grande, y supera tanto los techos positivos como $C X^4$ con margen creciente. El valor de una cadena con tal corte es estrictamente inferior al valor de la consulta por un margen uniforme. Esto prueba la restricción por composición exacta de las dos leyes, sin elegir las posiciones intermedias mediante ninguna regla.

## 4. Una matriz por paso

Dentro de $[-Y,Y]$ usamos una malla determinista con extremos y $\lceil 2Yn^3\rceil$ divisiones. Redondeamos a ella los dos extremos de cada consulta ya redondeada en tiempo. Los conjuntos de cadenas con posiciones intermedias en $[-Y,Y]$ se redondean del mismo modo. A la inversa, para representar una cadena de la malla basta devolver los dos extremos a la posición de la consulta dejando fijos los interiores. La comparación se hace con todos los valores de un paso disponibles en la caja.

En unidades propias de cada paso el radio es $Yn^{2/3}=n^{3/4}$ y el desplazamiento en cada extremo es $\le n^{-7/3}$. Por [383, (1)–(2)] con $\epsilon=1/1000$ la norma fija del supremo del cambio de un paso, aún en unidades propias, cuesta a lo sumo
$$
       C n^{3\epsilon/4}( S^{-(1-\epsilon)/3}
                          +n^{-7(1-\epsilon)/6})+C n^{3/4-7/3}.
$$
Es $\le C n^{-1.16}$, y el acceso simultáneo en la caja falla con probabilidad exponencial en $M^2 S$. Por tanto con fallo rápido el costo es $\le n^{-1.1}$ en todos los pasos. Se suman $\le C n X$ costos con factor $n^{-1/3}$ al volver a las unidades totales. La diferencia entre la consulta de tiempos de malla y la composición discreta es así $\le C n X n^{-1/3-1.1}$, salvo los fallos de §§2–4. En los mismos controles se puede calcular dicha composición con valores con piso porque hay acceso en todos sus pares.

En la matriz de cada paso hay $\le C Y^2 n^6\le n^7$ casillas. Por [398, (1)] con $u=n^{J+8}$ y el mismo $S$ y por dualidad como en [397, §1], se acoplan las dos matrices a costo esperado $\le C n^{-J-8}$ en la norma máxima de la diferencia truncada a uno, en unidades de la losa. Usamos el producto de estos acoplamientos en los pasos. En cada ley las matrices tienen las distribuciones marginales conjuntas correctas por independencia de las losas de interiores disjuntos, con las fases inducidas en todos los tiempos de malla. Se levanta el acoplamiento a los campos completos desintegrando los respectivos relojes y el paisaje en la colección finita de matrices. No hace falta independencia entre piezas tras condicionar. Los tiempos deterministas de la malla casi seguramente no tienen marcas en ninguna fila.

Por Markov la suma de las distancias truncadas es menor que uno salvo probabilidad $\le C n X n^{-J-8}$. Entonces todas las diferencias se cuentan sin truncamiento y toda cadena en la malla cambia en $\le n^{-1/3}$ en las unidades totales. Lo mismo vale para los máximos. Al juntar los errores de tiempo, de espacio y de matrices queda
$$
         D_X\le 2n^{-0.32}+C n X n^{-1/3-1.1}+n^{-1/3}\le n^{-3/10}
$$
con probabilidad de fallo $\le C_J n^{-J-6}$ para $n$ grande. Para los supremos se admiten los mayorantes medibles de [383]. Sólo se usaron aciertos marginales de cada ley y el del acoplamiento de matrices.

## 5. Momentos con el mismo acoplamiento

En la ventana original se tiene para todo $\xi>0$
$$
      \sup_{\mathcal W(X)}
       \frac{|\Phi(y-x,t-s)+(y-x)^2/(t-s)|}{1+(t-s)^{1/3}}
                                            \le C_\xi n^\xi .      \tag{6}
$$
En efecto el lado izquierdo es determinista. Por (3) para ambas leyes y por el éxito en probabilidad de §4 hay probabilidad positiva de que $D_X\le n^{-3/10}$ y a la vez los dos supremos compensados de (3) sean $\le C_\xi n^\xi$, aumentando la constante. Basta la desigualdad triangular en ese evento para deducir (6). Esta forma de acotar el cambio determinista sólo se usa para momentos, después del control en probabilidad.

Por (3) y (6) se obtiene $\|D'_X\|_{2p}\le C_{\xi,p} n^\xi$. En el fallo de §4 el costo en norma $p$ es entonces a lo sumo $C_{\xi,p,J} n^{\xi-(J+6)/(2p)}$ por Hölder. Tomando $\xi=(J+6)/(6p)$ queda (1). El acoplamiento se construyó sin usar $p$ ni $\xi$. En un compacto fijo el peso está acotado y se obtiene (2) por la elección de $n$. Para cada sucesión determinista podemos desintegrar los acoplamientos en el paisaje y tomar el producto condicional de las leyes de los relojes dado un único paisaje. No se requiere independencia entre experimentos. $\square$

El resultado se refiere a la semilla con centro exacto y unidades exactas en cada dirección. La conversión de las escalas y la acción de perfiles de entrada se deben cobrar por separado. La cota de probabilidad de (1) es absoluta incluso para duraciones crecientes. En la norma de momentos el denominador sólo se necesita aquí para el alcance a duraciones arbitrariamente grandes dentro de la ventana.
