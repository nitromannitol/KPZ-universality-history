# Anticoncentración de una entrada arbitraria con un nivel en la cola

**15 de diciembre de 2026. Objetivo A.** Al variar una línea de RSK en torno a un cruce no se pueden dar por fijos los relojes físicos que se leyeron antes en el sentido de la inserción. Usamos la inversión al mayor radio admisible. En la imagen de cada cambio de reparto se mantiene la señal de que el radio siguiente era demasiado grande.

## 1. Enunciado

Usamos la ventana de Poisson de [341, §1] de $n\ge\ell^c$ filas de grado acotado, $\lambda\asymp\ell$ y las escalas $s_n=\sqrt\ell\,n^{1/3}$, $w_n=s_n^2$. Fijemos una celda determinista $I$ de entradas de ancho $\le Cw_n$, un tiempo de salida determinista $z$ a distancia $n\lambda+O_{\log}(w_n)$ de su centro y dos fronteras $f,k$ tales que
$$
                 f,\ k-f,\ n-k\ge\alpha n
$$
con $\alpha>0$ fijo. Se tienen ambos lados de los tiempos. Con $L_{a,b}$ denotamos el premio libre en las filas $a+1,\ldots,b$ entre dos cortes y usamos $-\infty$ si están en orden imposible.

Sea $A$ un premio de entrada en $I$. Se permiten valores reales y $-\infty$, en funciones escalonadas con un número finito de piezas y con los lados que permiten alcanzar los últimos máximos. Concretamente, sobre la recta de cortes se pueden subdividir las celdas en un número finito de intervalos cerrados separados por los dos lados de un mismo instante. Se admite recortar $I$ cerrando ambos extremos en el orden de los cortes. Definimos
$$
   P_z=\max_{x\in I}\{A(x)+L_{0,n}(x,z)\}.
$$
Si es finito sea $v$ el último corte en $k$ de la canónica de este problema. Como en [341] los últimos cortes se pueden tomar simultáneamente incluido el de entrada, por la separabilidad del premio. Se permite un nivel $R(v)$, con valores reales o infinitos, función medible del corte. **Tanto $A$ como la función $R$** pueden leer las filas $1,\ldots,f$ y $k+1,\ldots,n$ y datos independientes de la caja. Pedimos medibilidad conjunta. Si $R(v)$ no es finito se declara falso el evento de nivel.

Para todo $\epsilon>0$ y todo $b\ge0$ determinista se tiene
$$
 \boxed{\displaystyle
        \Pr\{P_z\text{ finito},\ |P_z-R(v)|\le b\}
                 \le C_\epsilon\ell^\epsilon (1+b)/s_n .}         \tag{1}
$$
Es una cota en la ley original, uniforme en las reglas anteriores y en los datos independientes prefijados. No se está condicionando en los relojes de las filas posteriores a $k$.

## 2. Brecha cerca de un cruce libre de extremo variable

Escribimos $F(y)=L_{f,n}(y,z)$. En las filas $f+1,\ldots,n$ se lee en orden invertido de filas, tiempos y lados, partiendo de $z$. Tomamos $G(y)$ igual a la brecha de [124, §1] de $F$ con nivel de entrada tras las primeras $n-k$ filas de esa lectura. La banda duplicada termina con las $k-f$ filas del medio. Es una función de la sola cara de $F$, hasta cualquier horizonte determinista suficiente. Los tiempos se expresan en las coordenadas físicas originales.

Sean $\ell^\eta\le d\le s_n\ell^{-\eta}$, para $\eta>0$ fijo, y $K_0$ un polilogaritmo fijado. Denotamos por $\mathcal G(d)$ el suceso de que para algún $x\in I$ un óptimo **libre** de $x$ a $z$ tenga un corte $y$ en $f$ tal que
$$
             G(t)\le K_0d,\qquad |t-y|\le K_0d^2
$$
para algún corte $t$ en la cara. Entonces, con $K$ polilogarítmico,
$$
                      \Pr(\mathcal G(d))\le K(d/s_n)^4.            \tag{2}
$$

A $x$ fijo, [08, (2)] coloca el cruce en el corredor y [07, (MC3)] en las dos caras da $L_{0,f}(x,t)+F(t)\ge L_{0,n}(x,z)-Kd$ por cancelación de las dos pendientes. Se usa en ambas la pendiente de la caja de extremos $x,z$. Los dos cortes caben en los dominios por los márgenes y $d\ll s_n$. En el perfil duplicado dos cadenas de Greene a la salida común $t$ dan, tras prolongar con el mismo prefijo, dos cadenas de déficit $\le K'd$ y disjuntas en las filas $f+1,\ldots,k$. Es [130, §6] en la orientación reflejada, de modo que [130, (1)] da la cota. La altura de la banda es comparable a $n$ y se puede disminuir $\eta$ para los márgenes de esa nota.

Para variar $x$, hacemos el recorte de [341, §3] sólo por el lado inicial, dejando $z$ fijo. El borde y el número de pasos se toman allí con el margen $\alpha$ de §1. Si una testigo libre encuentra en el borde a una de las dos canónicas desde los vértices de su pieza a $z$, podemos usar desde el encuentro la testigo hasta $z$ para ese vértice, por optimalidad hasta el mismo destino. Se conserva exactamente su cruce en $f$ y también $G$ pues no varían las filas de esa cara. En el fallo, las tres restricciones son óptimas, ordenadas y disjuntas. La condición de $G$ y la del cruce persisten al quitar las filas de ese borde, y la recursión de [341, §3] usa el mismo factor $K\delta^{1/8}$ de [07, (B3)]. Al aplicar la cota determinista en cada recorte, $k-f$ y las otras dos anchuras siguen con márgenes de proporción fija y la pendiente nueva sigue siendo comparable. La iteración con tope uno prueba (2). No se requiere que la testigo elegida para un $x$ dado sea canónica.

## 3. Fibra y cruce que se conservan

Sea
$$
         C(y)=\max_{x\in I}\{A(x)+L_{0,f}(x,y)\}.
$$
En el evento de (1) denotamos por $y_*$ el último maximizador de $C+F$. Es un cruce libre entre alguna entrada $x$ y $z$. Desde $y_*$ se usa la canónica libre a $z$ para determinar $v$. Fijemos $d$ como en §2 y una partición determinista de paso $d^2$ en el tiempo. Consideremos la celda que contiene $y_*$ y sus dos vecinas. Llamamos buena a esa terna si
$$
                   G(t)>4\qquad\text{en toda la terna}.          \tag{3}
$$
Podemos atribuir lados en puntos de división por una regla fija. En la regularidad todas las ternas usadas caben en el corredor ampliado de $F$ por [08, (2)] en los pares $x,z$. Por [07, (MC3)] con pendiente de referencia $\lambda$, el total $N$ de aumentos de $F$ en las dos vecinas, en la lectura invertida, y el número $j$ de ellos en la primera vecina en ese orden, satisfacen
$$
                     N\asymp d^2,\qquad |2j-N|\le K_1d.          \tag{4}
$$
Se emplean ternas deterministas, con unión en sus posiciones y en las escalas de §4. Tomamos el horizonte sobre el que se lee $F$ hasta antes de todas las entradas de $I$. Se pueden fijar los relojes fuera del horizonte, independientes de los de dentro.

En cada terna se hace la desintegración de [119, §2] en $F$, fijando los terminales y las expulsadas de [125, §3], las filas hasta $f$, los datos independientes y el exterior de la primera línea. Fijamos además los tiempos de aumento en la central sin su altura de base y el total $N$. La ley restante usa las dos listas uniformes, con $j$ de peso binomial $(N,1/2)$ y el piso de [100, §2]. Es la misma densidad condicional de [125, §3], pues dividir el intervalo con esas puntas en tres y fijar los tiempos interiores de la central deja los volúmenes de los dos simplex de las vecinas. Antes del piso se usa una lista de $N$ puntos por vecina y se ordenan los prefijos de longitud $j,N-j$. El normalizador se refiere conjuntamente al reparto y las listas, con los datos fijados. No se han fijado los relojes posteriores a $k$.

Si la fuente satisface (3)–(4), pasamos a $j+a$ para
$$
             1\le a\le a_0=\lfloor d/K_2\rfloor
$$
con $K_2$ polilogarítmico suficientemente grande según $K_1$. La masa binomial es al menos una constante positiva por la anterior, pues la pérdida logarítmica del producto de cocientes sucesivos es $\le C a(K_1d+a+1)/N$. El aumento de $F$ vale $a$ en la central y entre cero y $a$ en las vecinas, con los mismos valores fuera. Se conserva el piso.

Veamos por qué estos aumentos preservan los datos de (1) distintos del precio. En [124, §2], si los perfiles a la salida sólo cambian hacia arriba, para la propagación hacia atrás basta la brecha de la **fuente** en los cortes modificados. En efecto la fórmula del ínfimo [124, (1)] ordena de la misma forma todos los perfiles anteriores, dados los terminales y las expulsadas. En cada paso descendente la primera desigualdad [124, (4)] lleva a los puntos de cambio del nivel inferior la cota de brecha en el sistema menor. Al llegar al nivel $n-k$ la brecha sería cero. Así coincide el perfil en ese nivel, y por inversión todos los relojes físicos de $k+1,\ldots,n$. La segunda línea duplicada calculada con ese perfil y las expulsadas tampoco cambia. La brecha en la imagen es por tanto $G$ más el aumento de $F$. Esto verifica las hipótesis de [124, (2)] a tope uno en ambas realizaciones. En particular $A,C$ y la función $R$ permanecen fijas.

En la central, el último corte en $k$ de la canónica libre desde $y$ a $z$ es el mismo para todos los $y$ de la celda y para la fuente y la imagen. En efecto, como en [336, §2], en la lectura invertida se pregunta por cada corte $s$ de entrada a la banda, pagando cero allí e infinito en los demás. El déficit truncado a uno indica si $s$ es admisible en algún óptimo. [124, §5] da la invariancia entre realizaciones y la constancia en la celda de brecha mayor que uno. Se pueden añadir tiempos vacíos a la lista común para comparar cualquier par de cortes. Se toma el último $s$ en el orden físico. El maximizador $y_*$ sigue siendo el último, pues el valor en él aumentó por $a$ y ningún valor aumentó más. Por consiguiente en la imagen
$$
                    P'_z=P_z+a,\qquad v'=v,\qquad
                    R'(v')=R(v).                                 \tag{5}
$$
En realidad para (5) sólo se necesita la invariancia de las respuestas para el mismo $y_*$. Se han admitido aumentos en las dos vecinas, pero todo maximizador en la imagen está dentro de la terna, dado que $a>0$.

## 4. Suma en la imagen

Tomemos $0<\eta<1/20$ y los radios $d=2^j\ell^\eta$, $j\ge0$, hasta el mayor $d_*\le s_n\ell^{-\eta}$. En cada uno se usa una malla prefijada del paso correspondiente. Elegimos en la fuente el mayor radio con terna buena en $y_*$. La regularidad para (4) y los corredores se descuenta sólo en la fuente. Si no hubo tal radio, se tiene $\mathcal G(\ell^\eta)$ de §2, con precio $K(\ell^\eta/s_n)^4\le K/s_n$. Si el elegido es $d<d_*$, en el radio $2d$ falló (3). Entonces en un punto $t$ a distancia $\le 12d^2$ de $y_*$ la brecha era a lo sumo cuatro. En la imagen de §3 en el radio $d$, la brecha en ese punto es $\le4+a_0$. Se conserva el mismo cruce óptimo en $f$ para el máximo con entrada $A$. Como la entrada efectiva de cualquier tal óptimo da también un óptimo libre a extremos fijos, queda $\mathcal G(d)$ en la imagen. Se elige $K_0$ en §2 para incluir estas constantes.

A datos y listas fijos, una terna y un reparto imagen dados admiten a lo sumo $2b+2$ repartos fuente pertinentes. Por (5) el entero $a$ debe satisfacer $|P'_z-R'(v')-a|\le b$ y determina el reparto anterior. En particular esta cuenta no requiere que $R$ sea continuo o que se conozca antes de la inversión. Cada reparto fuente tiene $a_0$ imágenes de masa comparable. Al integrar se puede quitar el resto de las condiciones de fuente. En la ley original de la imagen se conserva, para cada terna, el suceso de que todos los óptimos cruzan en ella y, cuando corresponda, $\mathcal G(d)$. Al sumar sobre la posición de la celda la multiplicidad está acotada por cuatro, considerando un solo óptimo de la imagen finita. Los repartos se usan a cada posición por separado, sin fijar los datos de las otras ternas.

Con (2), salvo un error arbitrario, obtenemos así la cota
$$
 \frac{K}{s_n}+ K(1+b)
      \left(\frac1{d_*}+
          \sum_{d<d_*}\frac{1}{d}\left(\frac d{s_n}\right)^4\right)
          \le K'(1+b)\ell^\eta/s_n .
$$
En la cota a extremos deterministas de §2 se puede usar un margen menor que $\eta$ para los radios extremos. Tomando $\eta$ menor que $\epsilon$ y absorbiendo los polilogaritmos queda (1). $\square$
