# 016 · Antepasados, predicción inversa y extinción

14 de diciembre de 2026, versión 1. BD bilateral lateral clásico en $\mathbb Z$ con entrada de equilibrio minimizante de gradientes $\nu_c$ de 007 v2, a pendiente media $r=R(c)$ en un compacto $K\subset(-r_*,r_*)$. Denotamos la ley por $\nu^r$, pues coincide en direcciones de igual pendiente. Los relojes posteriores son ordinarios de tasa uno, independientes de esa entrada. Todas las constantes son uniformes en $K$. Se usan 001 y 002 v2, 004 v1, 007 v2, 009 v2, 010 v2 §§1–2 y 013 v2 §1. El punto de partida es el método de avances/objetivo_2/forma/densidad.md de la carpeta superior, §§1–4, copia del 14 de diciembre. El control de todas las normas de las aristas por origen y el uso de la desigualdad de interpolación discreta permiten modificar la tasa.

## 1. Antepasados y resultados

Anclamos $h_0(0)=0$. Sea $I_y(t)$ el menor origen de un camino que realiza $h_y(t)=\max_i(h_i(0)+H_{0,t}(i,y))$. También se puede tomar el mayor, usando la misma regla en todos los sitios. Los antepasados son no decrecientes en el destino. En efecto, si dos orígenes elegidos invirtieran el orden, sus rutas se encuentran y el intercambio de continuaciones conserva la suma, por lo que ambas rutas nuevas son óptimas y se contradice una elección extrema. La regla se puede aplicar de manera consistente en distintos cortes. El menor antepasado se obtiene tomando en cada marca el predecesor más a la izquierda entre los que dan la altura actual. Sus antepasados anteriores son menores o iguales que los de otros predecesores por la monotonía que acabamos de demostrar. Análogamente para la derecha. Dos recorridos con la misma regla coinciden hacia el pasado tras encontrarse.

Con esa notación,
$$
 \lambda(t)=\mathbb P\{I_0(t)\ne I_1(t)\}
       =\mathbb P\{\exists y:\ I_y(t)=0\}
                 \le C(1+t)^{-1/6}.
 \tag{88}
$$
La igualdad se sigue por traslación. Cada origen elegido tiene un intervalo finito de destinos por el alcance hacia adelante, y lo asignamos al último de ellos. Cada cambio de origen corresponde a una asignación. Sumar la probabilidad de asignación desde cero a todos los destinos equivale a sumar sobre todos los orígenes que se asignan al destino cero. La función $\lambda$ es no creciente. Se puede realizar el proceso estacionario hacia tiempos negativos desde 007 §3 y mirar los dos destinos a tiempo cero, alargando hacia atrás los caminos con la elección consistente.

Sean $D_i^y(t)$ los incrementos al insertar una marca en $i$ inmediatamente después de la entrada y $p_i^y(t)$ sus medias **condicionales en los relojes posteriores hasta $t$**, promediando la entrada. Usamos esas mismas marcas para todos los destinos. Se obtiene
$$
 \left\|\sup_{y\in\mathbb Z}p_i^y(t)\right\|_{3/2}
                    \le C (1+t)^{-1/3}.
 \tag{89}
$$
Esta proyección promedia en el lado opuesto a la de (2). El supremo dentro de la esperanza condicional se controla por separado. Con $M(t)=\sup_y D_0^y(t)$ y $q\ge1$ fijo,
$$
       \mathbb E M(t)^q\le C_q(1+t)^{-1/6}\log^{q+2}(2+t).
 \tag{90}
$$

## 2. Energía de dos destinos

Para una lista determinista $A$ de soporte finito no vacío sea $V(A)=\mathbb E\max_i(A_i+h_i(0))$ en la entrada estacionaria. Para su transformación inversa $R_i A$ a una marca en $i$ como en 002 §2 sin escala,
$$
     p_i(A)=V(R_i A)-V(A)\ge0,\qquad
                          \sum_i p_i(A)=v(r)=:j.
$$
En efecto la media del máximo con el perfil directo a edad $s$ es $V(A)+js$, pues al restar la altura de cero se recupera la misma ley y la media de la corriente en cero es $js$. Derivar en cero da la igualdad. Sólo afectan los relojes en el soporte para la derivada directa y sus amplitudes tienen primeros momentos, con continuidad en primera media a tiempo cero por el cono y la estacionariedad. Para $A^y_i(t)=H_{0,t}(i,y)$ se tiene $p_i^y(t)=p_i(A^y(t))$. Además
$$
   p_i^y(t)\ge\mathbb P(I_y(t)=i\mid\text{relojes de la losa}),
$$
pues en empate o en victoria la inserción gana al menos uno.

Al revelar los relojes hacia atrás desde dos destinos vecinos a tiempo cero, la diferencia de los dos potenciales $V$ para las listas retrospectivas de edad $t$ es la esperanza condicional de $\eta_1(0)$. Se integran los gradientes anteriores independientes con ancla común a edad $t$. Las dos derivas son $j$ y los saltos de la diferencia son las diferencias de los $p_i$. Para cada duración fija las listas tienen la misma ley conjunta que las $A^y(t)$ anteriores. Por la isometría de 001 §3, con $E(t)=\mathbb E\sum_i(p_i^0(t)-p_i^1(t))^2$,
$$
                    \int_0^\infty E(t)\,dt\le
                        \operatorname{Var}_{\nu^r}\eta_1\le C .
 \tag{91}
$$
Se puede detener a número fijo de marcas efectivas, pues los soportes crecen sólo en unidades. La suma de cuadrados de saltos potenciales está acotada por $4j^2$, lo que permite retirar la parada a horizonte fijo por isometría. La varianza estacionaria es finita uniformemente por (24), su extensión a rectas de pendientes en $K$ de 010 §2 y el límite (39).

## 3. Un supremo en los destinos

Para una sucesión no negativa $x_y$ de soporte finito sea $N=\sum_y x_y$, $B=\sum_y(x_{y+1}-x_y)^2$ y $S=\sup_y x_y$. Telescopando los cuadrados desde la izquierda y usando Cauchy se tiene $S^2\le 2 B^{1/2}(SN)^{1/2}$. Así $S^3\le4NB$. Para $x_y=p_0^y(t)$ el soporte es finito por el cono desde cero. Por traslación y Tonelli, $\mathbb E N=j$ y $\mathbb E B=E(t)$. Se obtiene
$$
      \mathbb E S^{3/2}\le2\sqrt{j E(t)},\qquad
                         \|S\|_{3/2}^3\le4j E(t).
$$

Al alargar la losa hacia el futuro con el mismo origen, $S$ es no creciente camino por camino en los relojes. Fijemos $t<t'$ y un destino $z$ a tiempo $t'$. Si es inaccesible desde cero, su respuesta es nula. Si tiene acceso, tomamos un $y$ que maximice
$$
          H_{0,t}(0,y)+H_{t,t'}(y,z)=H_{0,t'}(0,z).
$$
La elección sólo usa los relojes de la losa larga. Con cualquier perfil de entrada la altura original en $z$ es al menos $h_y(t)+H_{t,t'}(y,z)$. El término competidor desde la inserción en cero usa exactamente el premio por ese $y$. Por (1) se tiene $D_0^z(t')\le D_0^y(t)$. Al promediar en la entrada independiente, $p_0^z(t')\le p_0^y(t)$. Tomar supremos y usar (91) demuestra (89) por monotonía, incluyendo tiempos acotados por $S\le j$.

## 4. Cuántas aristas permiten cambiar de origen

Tomemos $d_0<d_1<1$ positivos con $\max_{r\in K}|r|<R(d_0)$ y $[-d_1,d_1]\subset\mathcal I$. Para cada destino determinista $y$ a $t$ grande todos sus orígenes óptimos están en $|y-i|\le d_0t$ salvo probabilidad $\le Ce^{-bt}$. En efecto para $y-i\ge d_0t$ se compara el premio corregido por $r(y-i)$ con el libre a una pendiente $p$ estrictamente entre $\max_K|r|$ y $R(d_0)$ como en (55). Se pierde una cantidad lineal uniforme frente a $tv(r)$ salvo fallo exponencial por (9). La izquierda se refleja. En $|i-y|\le2t$ el aporte del perfil de entrada, descontando $h_y(0)+r(y-i)$, es menor en módulo que cualquier cantidad lineal fija con ese tipo de error por (72). Más allá de ese radio se usa el alcance de Poisson. Para una ruta que alcanza el valor necesario se elige un $c$ con $R(c)=r$, necesariamente $|c|<d_0$. El desplazamiento más cercano a $ct$ da por (10) la cota inferior a cualquier error lineal fijo, de nuevo con (72) para la entrada.

Para $i,y$ con $|y-i|\le d_1t$, sea $b_{iy}$ el indicador de que son finitos los cuatro premios siguientes y
$$
       H(i,y)+H(i+1,y+1)-H(i,y+1)-H(i+1,y)\ge1 .
$$
En el resto se pone cero. Aquí $H=H_{0,t}$. Si se tienen los cuatro accesos, la expresión es entera no negativa por el cruce. Para cada $q\ge1$,
$$
                    \left\|\sum_y b_{iy}\right\|_q\le C_q .
 \tag{92}
$$
En efecto con probabilidad al menos $1-Ce^{-dt}$ hay acceso en todas las parejas de esa banda para $i$ fijo por (10), pues se puede ampliar levemente $[-d_1,d_1]$ dentro de $\mathcal I$. En ese éxito, sumando las diferencias no negativas se telescopa a las dos diferencias de $H$ entre los orígenes $i,i+1$ en los extremos de la banda de destinos. Sus módulos, sustituyendo por $H^+$ en esas parejas, tienen norma $q$ acotada por (57). En la excepción basta $2d_1t+1$. Esto demuestra (92).

Para $R\ge1$ entero, definamos $a_{ky}=\mathbf1_{\{\sum_{i=k}^{k+R-1}b_{iy}>0\}}$. Así $\|\sum_y a_{ky}\|_3\le C R$ por (92). Consideremos el cambio $I_0(t)=k<I_1(t)=l$ con $l-k\le R$. Salvo el fallo exponencial de localización y acceso, todos los $i$ entre ellos tienen los dos accesos y están en la banda de $b_{i0}$. Al comparar las dos opciones en los dos destinos, una desigualdad es estricta por el desempate común. La suma de los precios de entrada se cancela y
$$
             H(k,0)+H(l,1)-H(k,1)-H(l,0)\ge1.
$$
Por telescopía sobre los orígenes, $a_{k0}=1$. Por otro lado $\mathbb E(I_1-I_0)=1$ por traslación y el cono. De la cota del §2 y del hecho de que $a_{k0}$ sólo usa los relojes resulta
$$
 \begin{aligned}
 \lambda(t)&\le Ce^{-bt}+1/R+\mathbb E\sum_k a_{k0}p_k^0(t)\\
   &= Ce^{-bt}+1/R+\mathbb E\sum_y a_{0y}p_0^y(t)\\
   &\le Ce^{-bt}+1/R+C R (1+t)^{-1/3}.
 \end{aligned}
$$
En la última línea se aplicaron Hölder con exponentes $3$ y $3/2$ y (89). Elegimos $R=\lceil(1+t)^{1/6}\rceil$ y obtenemos (88).

## 5. Una marca y todos sus descendientes

El máximo $M(t)$ de respuesta es no creciente en $t$ por contracción de las alturas con relojes comunes y está acotado por la amplitud inicial. Promediamos la inserción en la columna cero en tiempos $s\in[-1,0]$ con lectura fija en $u=t-1$ para $t\ge3$. Por estacionariedad y monotonía, $\mathbb E M(t)^q$ está acotado por la integral en $s$ de esas medias de potencia $q$. Por Mecke esa integral es la esperanza de la suma sobre las marcas reales de la columna cero durante la unidad de las potencias $q$ de la pérdida máxima al retirar cada marca.

Cuando la pérdida es positiva, para algún destino en $u$ todos los óptimos originales deben usar esa marca. De lo contrario se conservaría el valor al borrarla. En particular el camino con el desempate mínimo pasa al corte cero por algún sitio de $[-l,l]$, salvo que el alcance desde cero a tiempo $-1$ hasta ese corte exceda $l$ en algún sentido. Tomamos $l=\lceil\log(2+t)\rceil$. La probabilidad de cualquier pérdida positiva en la suma está acotada por $C(2l+1)(1+u)^{-1/6}$ más un error menor que toda potencia por los dos alcances de Poisson y (88). Sólo se usó una unión sobre sitios en el corte. No se condiciona el entorno en que alguno de ellos es el elegido.

La suma de pérdidas a potencia $q$ está mayorada por la suma de las amplitudes originales a esa potencia. El conteo de la unidad es Poisson y la probabilidad de que alguna amplitud exceda $w$ es $\le Ce^{-dw}$ por Mecke, estacionariedad y (24). Tomando $w=C_q'\log(2+t)$ con constante grande, se puede restringir tanto el conteo como el máximo de amplitudes a $w$, con error de esperanza $O((1+t)^{-2})$ por Cauchy y los momentos de ambos. El costo restante es a lo sumo $w^{q+1}$ por la probabilidad de pérdida positiva. Esto prueba (90).

Una consecuencia es que la probabilidad de que el origen cero a tiempo cero sea **algún** antepasado óptimo de algún destino a tiempo $t$, aun permitiendo todos los empates, es $\le C(1+t)^{-1/6}\log^3(2+t)$. En efecto ese suceso implica $M(t)\ge1$. Por monotonía e integridad de $M$, la perturbación se extingue en tiempo finito casi seguramente. Esto no da por sí solo una tasa para la suma de los cuadrados de las respuestas de (2), donde la condición conserva el pasado y la suma recorre todos los sitios de prueba.
