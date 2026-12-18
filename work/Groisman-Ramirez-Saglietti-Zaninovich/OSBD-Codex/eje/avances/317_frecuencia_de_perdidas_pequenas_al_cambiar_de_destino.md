# Frecuencia de pérdidas pequeñas al cambiar de destino

**14 de diciembre de 2026. Objetivo B.** Conservamos $X,Y,(i,u),D,W$ y las escalas de [316], con el desempate inferior en el equilibrio ordinario. Probamos que una continuación de la rama derecha hacia el destino izquierdo pierde una fracción fija de la escala de altura a menudo, en un sentido cuantitativo con centro aleatorio.

## 1. Enunciado

Para $0<a<b<1/(2\Theta)$ y $\eta>0$ fijos, existen $\delta,\kappa>0$ tales que para todo $M,n$ suficientemente grandes, salvo probabilidad $O(n^{-\kappa})$,
$$
 \boxed{\begin{gathered}
           u+2^{bN}<0,\qquad N=\log_2 n,\\
  \#\{j\in[aN,bN]\cap\mathbb Z:\ D(u+S_j)<\delta B_j\}
                            \le\eta N .
 \end{gathered}}                                                   \tag{1}
$$
Las pérdidas están medidas en altura física dividida por $M$. La separación se toma en la ley ordinaria.

Adaptamos `../avances/auditoria_kpz/prueba/43_recuperar.md`, líneas 1–111, 7c0974aa60379367, con verificación en `lecturas/destino.md`, ff0d689924ae974e, §§3–5, consultadas el 14 de diciembre. Se usan [309], [311] y [316]. Es importante aquí la posición del uno en $1+D_j$, en altura reducida. Esto limita los niveles a los que se pide anticoncentración, manteniendo los pasos de [316, (6)] dentro de su rango uniforme. Los incrementos positivos de $D$ pueden ser arbitrariamente pequeños.

Con
$$
                  \gamma=(1/2-\Theta)/\Theta=3/7
$$
fijamos desde el inicio $\epsilon$ suficientemente pequeña para [316, (2)] y
$$
       0<\epsilon<\min\{(1/(2\Theta)-b)/2,\ \eta/4,\
                                            \theta\eta\gamma/200\}.
$$
Se fijan las constantes de [316] con ese presupuesto.

## 2. Precio de una lista

Tomamos una lista creciente de $k$ índices del rango de [316, (3)]. Con cada índice se fijan $w_j\ge w_0$, $l_j\ge1$ enteros con $2^{-w_j}B_j\ge1$. Para seleccionados consecutivos $j<j'$ imponemos
$$
                       j'-j\ge H,\qquad j+l_j\le j'-4,              \tag{2}
$$
con $H\ge6$ a fijar. Se consideran las listas de franjas $K_j$ de las mallas globales de [316, (5), §5], en losas disjuntas en ese orden. Basta considerar la unión finita de las listas posibles sobre los centros enteros allí prescritos. Usamos un ancla común en una época determinista anterior a todas las épocas de separación en [316, (2)] y ensayos posibles. La entrada en ese corte es causal por [306, §1].

Para una tal lista determinista sea $E$ el suceso de [316, (2)], éxito global de la preparación y regularidad de los seleccionados para el centro de la separación, con
$$
      1+D_j\le2^{-w_j}B_j,\qquad
      \tau_j=\min(0,u+2^{j+l_j}),\qquad D(\tau_j)>D_j              \tag{3}
$$
en cada índice. Exigimos además que $K_j$ sean las franjas elegidas según [316] en orden creciente. El rival en la primera es $X$ y en cada otra la continuación $W(t_+)$ desde la posición de $Y$ al final de la franja seleccionada anterior. En efecto por (2) el aumento anterior ocurrió antes de la fracción $0.2$ del nuevo ensayo y fue estricto incluso respecto de $D(t_+)$. Las continuaciones aún anteriores quedan a la izquierda en sentido amplio por orden de [316, §1]. Por tanto $X$ evita todas las franjas seleccionadas y la continuación desde cada una evita todas las posteriores.

Sean $\mathcal O$ los relojes fuera de la unión de esas franjas y $\widehat E=\{\Pr(E\mid\mathcal O)>0\}$. Vamos a probar
$$
              \Pr(E)\le\Pr(\widehat E)
                           \prod_j C_* 2^{-\gamma w_j}.            \tag{4}
$$
Para ir al destino cero en el ensayo $j$ prohibimos tocar cualquiera de las franjas posteriores. Llamemos $F_0$ al máximo que evita además la franja actual y $F_1$ al que permanece dentro de ésta durante su losa, usando la entrada común anterior. En $E$, $F_0=F$ por $X$ y $F_1\le F_0$. Siguiendo a $Y$ hasta $t_+(j)$ y luego a $W(t_+(j))$ se obtiene un testigo del segundo problema. Tiene costo $D(t_+(j))\le D_j<B_{s_{w_j}}$ y cruza en el tercio central con los pasos efectivos moderados de [316, §5].

Conservamos sólo que $F_0$ es finito, $F_1\le F_0$ y existe un testigo de valor $>F_0-B_{s_{w_j}}$ con ese cruce y moderación. La prueba ya no usa el punto de separación ni los éxitos geométricos. Tampoco lee los relojes de ninguna franja posterior porque la prohibición incluye ambas caras de los saltos. Condicionando fuera de la franja presente, $F_0$ es conocido y el costo del ensayo es $\le C m_{w_j}^{-(1/2-\Theta)}\le C_*2^{-\gamma w_j}$ por [309, (4)]. Se integra de la última a la primera, reteniendo siempre $\mathbf1_{\widehat E}$ y las pruebas de índices menores, exteriores a la franja que se integra. Como $E\subseteq\widehat E$ salvo nulos, se obtiene (4).

## 3. Recuperar las franjas en el nuevo ambiente

A los mismos índices, pesos y retrasos, variando las ubicaciones de las franjas, se tiene
$$
             \sum_{(K_j)}\Pr(\widehat E)\le p_*^{-k}
                                            \prod_j C_2 2^{l_j}.   \tag{5}
$$
Como la información $\mathcal O$ varía con la lista, construiremos un procedimiento único que enumera las listas a partir de los relojes de llegada sin conocer los de partida.

En una realización de $E$ renovamos sólo los relojes de las franjas fijadas con Poisson ordinario independiente. Con probabilidad condicional al menos $p_*^k$ valen en todas los cinco requisitos de [311, §3], pues cada ensayo de [316, §5] sólo involucra su losa y se conservan los exteriores de los núcleos dentro de ellas. En ese caso el error de perfil de entrada en cada ensayo $j$ en altura física dividida por $M$ es en norma supremo a lo sumo
$$
    (H_0'+14C)\sum_{i'<j,\ i'\ {\rm seleccionado}}B_{i'}
      \le (H_0'+14C)B_j\sum_{l\ge1} C' 2^{-\theta H l}\le B_j ,    \tag{6}
$$
eligiendo $H$ suficientemente grande. Se usaron [307, (1)], [311, (9)] con las entradas originales, el éxito original de los requisitos 3 y 4 y la contracción por evolución.

En orden decreciente, ya propuestos todos los $K_{j'}$ posteriores al actual, consideramos en el ambiente renovado los dos problemas siguientes usando la misma entrada anterior. No se requiere la ubicación de $K_j$.

1. Hacia el destino cero a tiempo cero prohibimos tocar las franjas posteriores propuestas.
2. Hacia $n$ a tiempo cero si $j$ es el mayor, sin prohibiciones. Si sigue otro índice $j'$, sustituimos este destino por una fila auxiliar a tiempo $t_-(j')$ de coordenada transversal absoluta $2r_0 R_{j'}$ a la derecha del centro de la franja de $j'$, redondeando hacia arriba en filas.

Se toman los elegidos inferiores. Se descartan propuestas sin acceso o con tiempos inconsistentes. Verifiquemos las consecuencias cuando todas las propuestas posteriores son correctas.

**Datos de continuación.** En el ambiente original el primer elegido sigue siendo $X$ por evitación. Para la fila auxiliar el elegido original coincide con $Y$ hasta $0.3$ de $j'$, posterior a $0.9$ de $j$. En efecto en $t_-(j')$ esa fila supera a $Y$ y dista a lo sumo $(2+1/3)r_0 R_{j'}+1\le20r_0R_{j'}$ de ella. Basta la estabilidad de prefijos de [316, §4] en $j'$. En el mayor índice se usa $Y$ directamente.

Desde cualquier fila a distancia $\le10r_0R_j$ del centro de la franja actual en su corte de salida, la continuación inferior original hacia cero coincide desde $0.8$ con $W(t_+(j))$ por [316, §4]. Evita todas las prohibiciones posteriores, sin perder valor ni cambiar la elección. En la salida del núcleo ambos problemas cumplen [311, (7)] por [316, (4)] incluyendo la versión para el destino auxiliar.

Desde la salida de la losa actual los datos futuros con las respectivas restricciones son idénticos en ambos ambientes. El primero evita toda modificación posterior. El segundo termina al comienzo del siguiente ensayo si lo hay, en una época de la malla determinista sin marcas casi seguramente. Se usa la intersección de estos éxitos en la malla numerable. Por (6), [316, §3] y [311, (8)] los dos nuevos ganadores visitan la franja, tienen ambas puntas en su radio $10r_0R_j$ y cobran una marca en común en la losa. No se necesita que esa marca esté dentro del núcleo.

**Último encuentro.** Desde $0.8$ de $j$ el primer elegido nuevo sigue a $W(t_+(j))$. Por (3) y $D(t_+(j))\le D_j$ queda estrictamente a la izquierda de $Y$ desde $\tau_j$. Para el segundo elegido nuevo con destino $n$ se usa la estabilidad hacia $n$ desde la nueva salida. Para el destino auxiliar consideremos desde el nuevo punto de salida la continuación inferior original hacia $n$. Coincide desde $0.8$ con $Y$. Al cortarla en el tiempo del destino auxiliar termina a su izquierda y es el óptimo inferior entre sus puntas. Por orden desde el mismo origen, el inferior hacia la fila auxiliar queda a su derecha en sentido amplio. Éste es el tramo final del segundo elegido nuevo, ya que allí no hay modificaciones.

Por (2), $\tau_j$ es posterior a $0.8$ del actual y, si hay ensayo siguiente, anterior al destino auxiliar. Desde $\tau_j$ hasta el segundo destino los dos elegidos nuevos están separados, también si $\tau_j=0$. El supremo $s'$ de los tiempos de coincidencia hasta ese destino, admitiendo límite por izquierda, es observable en el nuevo ambiente. Por el cobro común y $t_-(j)>u$,
$$
                t_-(j)\le s'\le\tau_j,\qquad
                       0\le s'-t_-(j)\le2^{l_j}S_j .              \tag{7}
$$

**Enumeración.** Se descartan ramas sin coincidencia. Leyendo $s'$ hay a lo sumo $2+2^{l_j}/\omega$ comienzos posibles de la malla global por (7). En cada uno la posición del primer elegido nuevo determina el centro transversal salvo $10r_0R_j$. Con paso $r_0R_j/20$ hay a lo sumo $402$ posibilidades. Se retienen todas y se pasa al índice menor incluyendo en cada rama la prohibición ya propuesta. El número de listas completas es a lo sumo $\prod_j C_2 2^{l_j}$. En el éxito de las renovaciones se incluye a la verdadera. El procedimiento sólo usa la realización de llegada, los índices y retrasos y los parámetros globales. Las elecciones son medibles por mallas numerables y conos finitos.

Para cada lista sea $e=\Pr(E\mid\mathcal O)$ y sea $q$ la probabilidad de que el procedimiento la incluya en un nuevo muestreo ordinario dado ese exterior. Por dos sorteos independientes condicionados en $\mathcal O$, el éxito de todos los rellenos en el segundo cuando se tuvo $E$ en el primero da $e q\ge e p_*^k$. Luego $q\ge p_*^k\mathbf1_{\widehat E}$. Integramos cada $q$ en su exterior y sólo después sumamos. Las probabilidades integradas son las de inclusión por un mismo procedimiento en una misma ley ordinaria. La cota determinista del número de listas prueba (5).

## 4. Selección de las escalas

Con $H$ fijado queda libre aumentar un entero $w_*\ge\max(w_0,8/\gamma)$. Tomamos $\delta=2^{-w_*-2}$. En (2) de [316] y el éxito de la preparación, si se viola (1), hay más de $(\eta-\epsilon)N$ índices regulares del rango completo (3) de [316] con $1+D_j\le2^{-w_*}B_j$. En efecto $B_j\ge d n^{a\theta}$ en ese rango y se toma $n$ grande después de $w_*$.

Agrupamos los índices consecutivos con $D_j$ constante, incluidos los irregulares. En cada grupo con $m\ge1$ regulares que cumplen la condición tomamos el último de esos $m$ con
$$
 w_j=\lfloor\log_2(B_j/(1+D_j))\rfloor
     \ge\max\{w_*,w_*+\theta(m-1)-C\}\ge\theta m
$$
por [307, (1)] desde el primero y $w_*$ grande. El retraso $l_j$ es la distancia al primer índice posterior con aumento estricto. Para el grupo que llega al final del rango se usa como extremo $\lceil\log_2 T_n+\epsilon N\rceil+1$, que da $\tau_j=0$ en [316, (2)] y por tanto aumento estricto. Tras el elegido, dentro de su grupo y del rango sólo puede haber irregulares por monotonía de $B_j$. Luego
$$
                         \sum_j(l_j-1)\le3\epsilon N+3 .
$$
Se eliminan los grupos con $l_j>\gamma w_j/4$. Allí $l_j\ge2$ y el peso eliminado es a lo sumo $(8/\gamma)(3\epsilon N+3)\le\theta\eta N/4$ para $n$ grande. Del inicial $\ge\theta(\eta-\epsilon)N$ queda al menos $\theta\eta N/2$. Numeramos los restantes en orden y elegimos la clase módulo $H$ de mayor peso. La suma seleccionada es $\ge\theta\eta N/(2H)$. Entre dos seleccionados quedan al menos $H-1$ grupos intermedios, luego se cumple (2) incluyendo la distancia desde el primer aumento estricto al siguiente seleccionado. Las franjas de §2 se pueden seleccionar en orden creciente.

Para índices, pesos y retrasos fijos, (4)–(5) acotan la probabilidad unida sobre las franjas por
$$
              \prod_j C_3' 2^{l_j-\gamma w_j}
                     \le\prod_j C_3'2^{-3\gamma w_j/4}.
$$
Retiramos el factor $2^{-\gamma\theta\eta N/(8H)}$ dado por un tercio del exponente. Quedan por índice la opción de omitirlo y para cada peso $w\ge w_*$ a lo sumo $Cw$ retrasos. La suma de los productos restantes queda acotada por
$$
                \left(1+\sum_{w\ge w_*} C_4 w2^{-\gamma w/2}
                     \right)^{C_5 N}.
$$
Las constantes preceden a $w_*$. Se lo elige para que el logaritmo en base dos de este último costo sea $\le\gamma\theta\eta N/(16H)$. La potencia inversa de $n$ resultante más los fallos de [316, §2] prueban (1). $\square$
