# Proyección por ocupación y pérdida de una potencia de la altura

**13 de diciembre de 2026.** Ensayo descartado como mejora uniforme de [38, (1)]. Se obtiene una estimación lineal en la anchura para alturas finitas, con una pérdida en el número de filas. La idea es proyectar el ruido sobre bandas deterministas y conservar en la cota de densidad una potencia de la probabilidad de ocupar la banda. La única estimación geométrica de entrada es [DOV, Lema 9.3].

## 1. Resultado

Sea $P_m$ de [28, (1)] para $m$ finito. Sean $f,g$ semicontinuos superiores de máximos reales y soportes en intervalos de longitud a lo sumo uno con centros $x_*,y_*$. Se permiten valores $-\infty$. Hay constantes absolutas $m_*,C$ tales que si $m\ge m_*$ y
$$
            1/2\le 1+2(y_*-x_*)m^{-1/3}\le2 ,
$$
entonces para todo $v\in\mathbb R$, $u>0$,
$$
          \Pr\{f\star P_m\star g\in[v,v+u]\}\le C m^{1/6} u .           \tag{1}
$$
En particular la ley tiene densidad acotada por $C m^{1/6}$. El resultado vale por condicionamiento para perfiles conjuntamente independientes de la franja. Para intervalos de longitud $\le R$ con $R\ge1$ se puede usar $C R^2 m^{1/6} u$ si la condición sobre centros se cumple en los subintervalos de longitud a lo sumo uno de una cubierta ordinaria. En efecto se toma una cubierta por $\le 1+\lceil R\rceil$ intervalos cerrados por lado y se ensaya cada pareja de restricciones no vacías. Un máximo en el intervalo de valores tiene que darse en alguna subcaja. No se supone independencia entre subcajas.

En el caso finito, trasladar por el tiempo de la entrada central y escalar por $t_0=1+2(y_*-x_*)m^{-1/3}$ lleva los soportes a $[-1,1]$ en las coordenadas $(x-x_*)/t_0,(y-y_*)/t_0$. Por escalamiento browniano se obtiene $\sqrt{t_0}$ por el núcleo de [28, (1)] más un término determinista afín en los dos argumentos. Se absorbe ese término en los perfiles y el umbral. Así basta el caso de dos soportes en $[-1,1]$ en las coordenadas de [28].

## 2. Ocupación lejos de la recta

Tomemos $m$ suficientemente grande para que $2m^{-1/3}\le1/8$. Reetiquetamos los movimientos $B_1,\ldots,B_m$ en el orden de recorrido. Una trayectoria está dada por tiempos
$$
  t_0=2xm^{-1/3}\le t_1\le\ldots\le t_m=1+2ym^{-1/3}.
$$
En adelante $t_0$ designa el primer tiempo de esta trayectoria. En la fila $j$ se recorre $[t_{j-1},t_j]$. El máximo normalizado con los dos perfiles es $M=f\star P_m\star g$. Existe por compacidad de los parámetros de trayectorias, continuidad de los movimientos y semicontinuidad superior. Toda trayectoria que lo realiza es óptima para sus dos puntas.

Para $J=[1/4,3/4]$, $r\ge4$ y $1\le j\le m$ definimos
$$
      D_j(r)=J\cap[(j-1)/m-rm^{-1/3},\, j/m+rm^{-1/3}].
$$
Para una familia de borelianos $D=(D_j)_{j=1}^m$ contenidos en $J$, la ocupación de la trayectoria es
$$
       O_D=\sum_j |[t_{j-1},t_j]\cap D_j|,
$$
con longitud de Lebesgue. Es continua en los parámetros de la trayectoria. En particular $O_{(J,\ldots,J)}=1/2$.

Existe una variable medible $L_r\ge0$ que domina simultáneamente el tiempo en $J$ fuera de $D(r)$ de cualquier trayectoria óptima para cualesquiera puntas $x,y\in[-1,1]$, con
$$
                       \mathbb E L_r\le C e^{-c r^{3/4}}.        \tag{2}
$$
En efecto para una trayectoria óptima del par diagonal $x=y=a$, $a=\pm1$, y un índice determinista $1\le i<m$, se tiene
$$
 \Pr\{\exists\ \text{óptimo diagonal con }\
        |t_i-i/m-2a m^{-1/3}|\ge z m^{-1/3}\}
                                \le C e^{-c z^{3/4}}\quad(z\ge1).
                                                                    \tag{3}
$$
Tras trasladar el tiempo se usa [DOV, Lema 9.3] con $n=m$, $t=i/m$, tomando si hace falta el radio $z/2$ en el lema. En efecto el peso optimizado con corte prescrito es la suma de dos primeras líneas de ambientes independientes de $i$ y $m-i$ filas, una con lectura invertida. La ley desde el origen es la de [28, §1]. El factor $\min(t,1-t)^{1/3}$ en el radio del lema sólo mejora el alcance de (3).

Los tiempos de toda óptima entre puntos de los soportes están encerrados por los de la mínima diagonal de $-1$ y la máxima diagonal de $1$. Para dos trayectorias de puntas ordenadas, el mínimo y el máximo coordenados de los cortes conservan el orden temporal y la suma de ambos pesos, al ser cada incremento diferencia de valores en sus puntas. Por eso si ambas son óptimas, lo son el mínimo y el máximo para sus respectivas puntas. La compacidad y la operación de máximo o mínimo en las coordenadas dan las extremas y el encierro, incluyendo los empates.

Fijemos $s\in J$. Si en la fila $j$ una óptima pasa por $s>j/m+r m^{-1/3}$, entonces $i=\lfloor m(s-rm^{-1/3})\rfloor$ está en $[1,m-1]$, es $\ge j$ y el corte $i$ de la máxima diagonal de $1$ es $\ge s$. Su desvío respecto del centro diagonal es al menos $(r-2)m^{-1/3}$. Si pasa en cambio por $s<(j-1)/m-rm^{-1/3}$, usamos $i=\lceil m(s+rm^{-1/3})\rceil\le j-1$ y la mínima diagonal de $-1$, cuyo corte $i$ es $\le s$. También aquí $1\le i<m$ y el desvío en módulo es al menos $(r-2)m^{-1/3}$. Para cada $s$ los dos índices son deterministas y un índice fuera de rango se ignora.

Tomemos para $L_r$ la integral sobre $J$ del indicador de la unión de estos dos sucesos de corte diagonal. Es medible porque las coordenadas extremas son medibles por optimización compacta y los índices son funciones escalonadas de $s$. Para cada trayectoria los intervalos de las filas tienen interiores disjuntos. Por el encierro, $1/2-O_{D(r)}\le L_r$ simultáneamente. Integrando (3) en $s$ se obtiene (2). En particular el costo de la estimación no contiene el número de filas.

## 3. Proyección sobre una banda determinista

Sea $D$ como antes, de volumen $V_D=\sum |D_j|>0$, y sea $E_D(a)$ el suceso de que **alguna** trayectoria óptima del máximo con perfiles tenga ocupación $O_D\ge a$, con $a>0$. Es medible, pues es la igualdad con el máximo restringido al cerrado de ocupación al menos $a$. El máximo sobre un cerrado vacío se interpreta como $-\infty$. Probaremos
$$
   \Pr\{M\in[v,v+u],\ E_D(a)\}
      \le C u\,\frac{\sqrt{V_D}}{a m^{1/6}}\,
                                       \Pr(E_D(a))^{1/2}.        \tag{4}
$$

Separamos de los movimientos la coordenada gaussiana estándar
$$
           Z=V_D^{-1/2}\sum_j \int_{D_j} dB_j(s).
$$
El resto, obtenido restando a $B_j(t)$ la función $Z V_D^{-1/2}\int_0^t{\bf1}_{D_j}(s)\,ds$, es independiente de $Z$ por ortogonalidad gaussiana. Fijo el resto, la puntuación de cada trayectoria con datos finitos, incluido el centrado, es afín en $Z$ con pendiente $m^{1/6}O_D/\sqrt{V_D}$. Los perfiles se fijaron antes de la proyección. La familia de trayectorias admisibles no varía.

Dados $z_1<z_2$, las pendientes de dos óptimas elegidas en esos valores son no decrecientes al pasar de $z_1$ a $z_2$, por suma de las dos desigualdades de optimalidad. De aquí que $E_D(a)$ sea una semirrecta superior en $Z$, admitiendo el vacío o toda la recta. Si $z_1$ pertenece al suceso, evaluar en $z_2$ la trayectoria testigo de $z_1$ da
$$
      M(z_2)-M(z_1)\ge (z_2-z_1)m^{1/6}a/\sqrt{V_D}.
$$
Así dentro de la semirrecta la preimagen de $[v,v+u]$ tiene diámetro $\le u\sqrt{V_D}/(a m^{1/6})$.

Para cualquier semirrecta superior $H$, la densidad normal estándar restringida a $H$, sin renormalizar, tiene supremo a lo sumo $C\Pr\{Z\in H\}^{1/2}$. Para un origen $z\ge0$ basta minorar la masa por la integral entre $z$ y $z+1$, y para el otro signo usar la masa de la semirrecta positiva. Se aplica esta cota condicional con el diámetro anterior y se promedia por Cauchy–Schwarz. Esto da (4). El factor de probabilidad distingue esta estimación de la de truncar el ambiente a un tubo de radio dependiente de $u$.

## 4. Suma sobre las bandas

Sean $r_k=4\cdot2^k$ para $k\ge0$, $D^0=D(r_0)$ y $D^k=D(r_k)\setminus D(r_{k-1})$ por fila para $k\ge1$. Tomemos $a_k=1/(8(k+1)^2)$. Las ocupaciones suman $1/2$ y $\sum a_k<1/2$. Por tanto siempre ocurre alguno de los sucesos $E_{D^k}(a_k)$, omitiendo bandas de volumen cero. Además
$$
  V_{D^k}\le1+2r_k m^{2/3},\qquad
   \Pr(E_{D^k}(a_k))\le C a_k^{-1}e^{-c r_{k-1}^{3/4}}
                                     \qquad(k\ge1)
$$
por (2) y Markov. En la primera cota se debe contar el ancho temporal de la banda **en cada fila**. En (4) entra sólo la raíz de ese volumen dividida por $m^{1/6}$. El balance es
$$
  \frac{\sqrt{1+2r_k m^{2/3}}}{m^{1/6}}
          \le C \sqrt{r_k}\,m^{1/6}.
$$
La suma de (4) está acotada por
$$
   C u m^{1/6}\left(1+
       \sum_{k\ge1}\sqrt{r_k}\,a_k^{-3/2} e^{-c' r_{k-1}^{3/4}}\right),
$$
lo cual prueba (1). La primera implicación inválida de la estrategia uniforme era tratar el cociente del último volumen como $O(\sqrt{r_k})$. La banda central ya tiene volumen de orden $m^{2/3}$, pues hay orden $m$ filas con centro bien interior a $J$. La cota por ocupación ahorra frente al uso de todas las filas sin localización, que cuesta $m^{1/3}$, pero no permite pasar a la hoja con constante fija. Esto no implica una cota inferior para la verdadera densidad. La estimación de [38, (1)] y las aplicaciones que usan ésta son independientes del ensayo.
