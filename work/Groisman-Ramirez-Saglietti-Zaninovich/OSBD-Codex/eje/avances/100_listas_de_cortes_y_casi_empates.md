# Listas de cortes y casi empates en dos celdas alejadas

**13 de diciembre de 2026.** Usamos el desplazamiento de marcas de [01, §2] y [08, §4] en el régimen de [98]. Se prueban aquí las dos estimaciones de corte que se necesitan para el coeficiente sin pedir la conservación de un test de la canónica en el cambio de variables.

## 1. Resultado

Sea $2\ell^{1/4}\le f\le m-2\ell^{1/4}$ un entero fijo, $T=m\ell$ y $\ell^{3/2}\le m\le\ell^2$. Escribimos $D=\sqrt\ell$, $\Lambda=\log(2+\ell)$, $H=\lfloor\ell^{1/100}\rfloor$, $B_0=D\ell^{1/4000}$. Consideramos
$$
        M(v)=X_f(v)+Y_{f+1}(v),\qquad 0\le v\le T,
$$
con las dos caras de [98] en tiempos cerrados. No hay coincidencias de marcas. Cada valor se realiza con corte en $v$ y el supremo es el libre $L$ de la caja. Un corte en $v$ de cualquier cadena de déficit $\le b$ implica $M(v)\ge L-b$.

* Para $p>0$ y $r\ge1$ entero fijos, se puede tomar $C_0$ suficientemente grande de modo que, dividiendo $[0,T]$ en celdas de longitud $l=\ell\Lambda^{C_0}$ y una última de longitud $\le l$, el número $Z_f$ de celdas con $\sup M\ge L-D\Lambda^p$ cumple
$$
                            \mathbb E Z_f^r\le C_{p,r}.           \tag{1}
$$
* Para $W=\ell H^{2/3}\ell^{-1/400}$ tenemos
$$
 \Pr\{\exists v,v'\in[0,T]:\ |v-v'|\ge W,\
                       \min(M(v),M(v'))\ge L-B_0\}
                                  \le C\ell^{-1/700}.            \tag{2}
$$
Los parámetros pueden incluir factores numéricos fijos en $W,B_0$ cambiando constantes. La probabilidad es para $f$ determinista y los instantes se eligen con los relojes.

## 2. Ley condicional del primer renglón a lo largo del tiempo

Aplicamos RSK en las primeras $f$ filas a la palabra temporal completa en $[0,T]$. El tableau de inserción terminal y las épocas de crecimiento de cada una de las longitudes determinan todas las épocas y etiquetas de origen. En efecto las épocas de crecimiento asignan el registro, y se usa la biyección de [69, §2]. La densidad por palabra de longitud $N$ en épocas ordenadas es $e^{-fT}$, ya que condicional al total las letras son equiprobables y los tiempos son los estadísticos de orden de $N$ uniformes. Por tanto, fijando la inserción terminal y todas las épocas de crecimiento a partir del segundo renglón, la ley de las épocas de crecimiento de $X_f$ es Lebesgue en el simplex de su orden, normalizada y restringida por la condición de que $X_f$ permanezca sobre la segunda longitud o coincida con ella. Ésta es la única restricción restante para un registro legal.

En particular tomemos una celda completa y sus dos vecinas completas. Fijemos además las épocas de crecimiento del primer renglón fuera de las tres celdas, las épocas de aumento en la central (sin la altura izquierda), el número total $n$ de aumentos en las vecinas y toda la cara $Y_{f+1}$. La ley restante se representa con una cantidad binomial $j$ de parámetros $n,1/2$ para la vecina anterior y $n-j$ para la posterior, y dos listas independientes de $n$ puntos uniformes en cada vecina. Se usan los primeros $j$ y $n-j$ ordenándolos. Se incluye en el peso el indicador de la condición del piso y se normaliza el conjunto. En efecto los volúmenes no restringidos de las dos listas ordenadas son $l^n/(j!(n-j)!)$. Para varias ternas de celdas disjuntas la misma descripción usa variables auxiliares independientes antes de imponer los pisos. El valor total de los aumentos en cada terna queda fijo.
## 3. Cambio de reparto

Trabajemos inicialmente en el acierto de [98, (1)–(3)] con precisión suficientemente alta. Para el segundo punto del §1 usamos celdas de longitud $l=W/8$. Para ambos puntos tenemos $3l\le\ell H$. Si la central tiene un corte a distancia $\le b$ del máximo, con $b$ una de las dos tolerancias, las dos celdas vecinas están completas, y sus tiempos están en la zona de [98, (3)]. En efecto el corte da una cadena de ese déficit. Las pendientes de las dos caras en ese corte difieren de $\ell$ en una fracción $o(\ell^{-1/80})$ por [98, (1)]. El tiempo varía en las celdas en una fracción $O(H/f)$ de la duración nominal del prefijo. En particular la central misma es completa, pues ambas caras tienen duración mucho mayor que $l$. Los supremos se pueden tomar en celdas cerradas y no hay marcas en los extremos de la malla casi seguramente.

Por [98, (3)], en la notación de §2 se tiene
$$
              n\asymp l,\qquad |2j-n|\le K\sqrt l ,
$$
donde $K$ es una potencia de $\Lambda$ con constante. Para $1\le d\le d_*=\lfloor\sqrt l/\Lambda^{C_1}\rfloor$, $C_1$ suficientemente grande, el peso binomial en $j+d$ es al menos una constante positiva por el de $j$. Basta multiplicar los cocientes $(n-j-a+1)/(j+a)$ para $1\le a\le d$, cuyo logaritmo tiene módulo $\le C K/\sqrt l$. Con las listas fijas y el nuevo reparto, $X_f$ aumenta exactamente en $d$ en la central y en una cantidad entre cero y $d$ en las dos vecinas. Fuera de la terna no hay cambio. Por tanto el piso se conserva.

El acierto usado para elegir los pesos se puede retirar en cuanto se tienen las cotas de $n,j$ y la existencia del corte. No dependemos de que el acierto sea medible en los datos fijados por el cambio de reparto. En (1) se fija primero el exponente de fallo $A$ para pagar hasta la potencia $r$ del número total de celdas, acotada por $O((1+T)^r)$. De ahí salen $K,C_1$ sin utilizar $C_0$. Se toma finalmente $C_0$ tan grande que $d_*>2D\Lambda^p+2$. En (2) se tiene $d_*\gg B_0$ para todo $C_1$ fijo.

## 4. Prueba de las dos cotas

Para (1) separamos las celdas por su índice módulo ocho. En una clase y para una lista de $s\le r$ índices distintos cuya celda está en la lista de $Z_f$, hacemos el cambio de §3 con $d=d_*$ para todos ellos. Los repartos tienen preimagen única a lista de índices y datos auxiliares fijos, y el costo en masas es $\le C^s$. En la imagen el máximo en cada central modificada supera el máximo original, y fuera de las ternas no hubo cambio. Por tanto cada terna seleccionada tiene máximo estrictamente mayor que el de toda terna no seleccionada de la clase. Esta condición, legible en el perfil de imagen, identifica los $s$ índices sin orden. Tras integrar las listas auxiliares de cada ensayo, la medida de imagen que se usa es la ley original del perfil con esta condición necesaria. Se pueden sumar las estimaciones sobre las elecciones de índices con multiplicidad a lo sumo $s!$. Esto acota todos los momentos factoriales hasta $r$ en la clase, con el indicador del acierto. Sumando las ocho clases y pagando el fallo se prueba (1).
Para (2) elegimos la celda de $v$ y exigimos que el supremo en la central y el de fuera de la terna estén ambos a distancia $\le B_0$ del máximo, condición necesaria por la separación. El primero depende de $j$ de manera afín con pendiente uno y el segundo es constante, por lo que hay a lo sumo $2B_0+3$ valores iniciales de $j$. Usando todos los enteros $B_0+1<d\le d_*$ obtenemos al menos $c d_*$ imágenes por valor inicial. Cada imagen tiene a lo sumo $2B_0+3$ preimágenes incluyendo la elección de $d$, y en ella todos los maximizadores están dentro de la terna. Al sumar sobre las celdas centrales basta una multiplicidad de cuatro, por ejemplo usando un maximizador fijo de la imagen. Se obtiene
$$
    C\frac{B_0+1}{d_*}+O_A(\ell^{-A})
          \le C'\Lambda^{C_1}
              \ell^{1/4000-1/300+1/800}+O_A(\ell^{-A})
          \le C''\ell^{-1/700}.
$$
Esto da (2) con los dos tiempos sin prefijar.
