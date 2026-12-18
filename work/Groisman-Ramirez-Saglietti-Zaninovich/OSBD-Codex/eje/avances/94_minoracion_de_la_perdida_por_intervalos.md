# Minoración del defecto en los mismos relojes

**13 de diciembre de 2026.** Combinamos el evento local de [93, §2] con una modificación en las filas recorridas por una trayectoria óptima. Aunque las filas se escogen con los relojes, en la nueva configuración su posición se determina con multiplicidad acotada. La pérdida se suma en intervalos disjuntos de un único óptimo.

## 1. Resultado

Con la notación y los parámetros de [92, (1)], para $2\le m\le\ell^\nu$, en una caja determinista y con $H_G$ la altura de [59, §1] con piso cero,
$$
     c_\nu(m/\ell+\ell^{-1/2})
       \le \mathbb E(L-H_G)\le \mathbb E(L-V)
       \le C_\nu(m/\ell+\ell^{-1/2}).                            \tag{1}
$$
Se admite todo perfil entre semilla y plano aun elegido según los relojes. Para $m=1$ los defectos son nulos. En particular
$$
                   c/\ell\le v(\ell)\le C/\ell                  \tag{2}
$$
para $\ell$ grande, por [67, (1)] como en [92, §1]. En (1) la estimación del defecto no precisa conocer la forma.

El extremo superior es [92, (1)]. Para el inferior basta usar el plano $F$ y por [93, (1)] podemos suponer $m\ge\sqrt\ell$. Consideramos un óptimo del plano en $[0,T]$, $T=m\ell$, obtenido por una selección medible determinista entre los maximizadores, por ejemplo con orden lexicográfico de las listas de índices de marcas. Fuera de las excepciones que precisaremos es una cadena no vacía que visita todas las filas desde su primera etiqueta hasta $m$ por [59, §2]. Representamos su etiqueta en función del tiempo como en [92, §1], partiendo de la primera etiqueta y conservando la última al final.

## 2. Cotas simultáneas para cortar o reconstruir un tramo

Usamos un evento $\mathcal R$ de probabilidad $1-O_D(\ell^{-D})$ con $D$ grande según $\nu$. Se obtiene con las propiedades siguientes.

* Se tiene $H_F\ge V\ge T+m\sqrt\ell$ por [90, §2] pues $m\ge\sqrt\ell$. Por [61, (2)] todo óptimo del plano omite al comienzo menos de $C_D\log(2+\ell)$ filas. En las filas restantes da un óptimo de visitas completas, pues el plano realiza cualquier cadena de ese sufijo.
* En todos esos sufijos, para todos los óptimos y sus cortes, cada grupo consecutivo de al menos $M$ filas tiene duración entre $\ell/3$ y $3\ell$ por fila, con $M=\lceil\log^{C_1}(2+\ell)\rceil$ y $C_1$ suficientemente grande. Es el argumento de [90, §2] tomando pendiente inicial $T/(m-h)$ con $h$ omisiones, que es $(1+o(1))\ell$. En [90, (3)] se usa sólo la cota superior en las partes y la inferior en el todo. Esta última es para las visitas sobre el intervalo abierto y se aplica ya que en el sufijo la trayectoria es óptima para las visitas con los cortes heredados. Cualquier reemplazo con las visitas a esas filas se puede concatenar. Se parte así de las mismas cotas simultáneas. En particular para $A>1$ fijo, en cualquier intervalo de longitud $\le 2A\ell$ la etiqueta va de $a$ a $d$ con $n=d-a+1\le M+2$ para $\ell$ suficientemente grande, pues las filas estrictamente interiores se atraviesan allí.
* Exigimos las cotas de huecos y cuentas de [44, (4a)] para $n\le M+2$. Con $u=C_D\log(2+\ell)$ suficientemente grande cada intervalo de longitud $u$ en cada fila tiene una marca interior y los de longitud $\le nu$ tienen a lo sumo $C n u$ marcas de esa fila. Las condiciones son simultáneas por Chernoff y vacío de Poisson.

En una franja de duración $b\ge A\ell$ y $n\le M+2$ filas, cualquier lista de cortes de tiempo que la reparta entre las filas se puede corregir para que recoja al menos una marca en cada fila con costo $\le C n^2 u$. En efecto se usa [44, §3] trasladando cada corte en a lo sumo $nu$ para que toda duración sea al menos $u$, lo que es posible ya que $b\ge nu$. Sólo se usó la tercera condición y no se requiere que la duración media por fila sea comparable a $\ell$. Conservamos las puntas temporales de la franja. Este costo es $o(\sqrt b)$ uniformemente.
## 3. Muchos intervalos de recorrido moderado

Elijamos una constante grande $A$, pongamos $p=\lfloor m/A\rfloor$ y dividamos $[0,T]$ en $p$ tramos de duración $b=T/p$ entre $A\ell$ y $2A\ell$. Con probabilidad tendiente a uno, al menos $c_0p$ tramos de la cadena elegida tienen las dos propiedades siguientes para constantes fijas $B,K,c_0>0$.

* Entre las etiquetas de sus extremos, ambas incluidas, hay $n$ filas con $3\le n\le B$.
* En cada una de esas filas, en todo subintervalo del tramo, la cuenta difiere de la duración en a lo sumo $K\sqrt b$.

Lo demostramos por conteo sobre todas las listas no decrecientes $a_0,\ldots,a_p$ de etiquetas de frontera. Hay a lo sumo $\binom{m+p}{p+1}\le(C A)^{2p}$ posibilidades. Fijada la lista, tomemos $n_j=a_j-a_{j-1}+1$ y sea $L_j$ el libre sobre esas $n_j$ filas en el tramo $j$. Son independientes para la lista fija, por usar intervalos de tiempo disjuntos, y $\sum n_j\le m+p$. Basta ensayar listas con $n_j\le M+2$ en virtud de §2.

Por [91, (1)] para constantes numéricas $\alpha>0,C$ se tiene uniformemente para $1\le n\le b$,
$$
             \mathbb E\exp\!\left(\alpha
            \frac{L_n(b)-b-2\sqrt{nb}}{\sqrt b}\right)\le C.     \tag{3}
$$
En ese mayorante tomamos $\lambda=1+\sqrt{n/b}$. El Poisson tiene media $b+\sqrt{nb}\le2b$ y la suma de las geométricas tiene media $\sqrt{nb}$. El logaritmo de la transformada del Poisson centrado en $x=2\alpha/\sqrt b$ es $\lambda b(e^x-1-x)\le C'\alpha^2$. Para la suma centrada es
$$
 n\{-\log(1-y)-x/(\lambda-1)\},\qquad y=(e^x-1)/(\lambda-1).
$$
Se tiene $y\le C'\alpha/\sqrt n\le1/2$ con $\alpha$ chico y $n(y^2+x^2/(\lambda-1))\le C''\alpha^2$. Se concluye por Cauchy–Schwarz. Por (3) y unión sobre las listas, salvo probabilidad $e^{-p}$,
$$
          \sum_j (L_j-b)/\sqrt b
                    \le 2\sum_j\sqrt{n_j}+C_2 p\log(2A)         \tag{4}
$$
simultáneamente para las listas ensayadas, con $C_2$ numérico.
Para la cadena elegida el lado izquierdo es al menos $m\sqrt{\ell/b}=p\sqrt{m/p}\ge p\sqrt A$ en $\mathcal R$, pues la parte recogida en cada tramo está acotada por $L_j$. Tomemos $A$ tan grande que $C_2\log(2A)+2\sqrt2\le\sqrt A/2$. Si $q$ es el número de $j$ con $n_j\ge3$, se tiene $\sum\sqrt{n_j}\le\sqrt2 p+\sqrt{q(m+p)}$. Por (4), $q\ge c_3 p$ para una constante numérica $c_3>0$. Se escoge $B$ grande para que $(m+p)/B\le c_3 p/4$. En un tramo fijo con $n_j\le B$, por Doob en segundo momento la probabilidad de violar la segunda propiedad es $\le C B/K^2$. La probabilidad de violarla en al menos $c_3p/2$ de esos tramos de una lista fija se acota por $2^p(C B/K^2)^{c_3p/2}$ para $K$ grande. Otra unión sobre las listas, escogiendo $K$ después de $A,B$, prueba la afirmación con $c_0=c_3/4$.

## 4. Remuestreo y comparación física

Fijemos un tramo $j$ y un índice $i$ de $1$ a $m-2$. Denotemos por $D_{ji}$ el evento de $\mathcal R$ en que este tramo satisface las dos propiedades del §3 y su etiqueta inicial elegida es $i$. Remuestreamos los relojes completos de las filas $i,i+1,i+2$ sólo en el tramo, independientemente de todo el ambiente anterior. Denotemos por primas al ambiente y a los valores nuevos. Exigimos el evento de [93, §2] en las tres filas nuevas con $J$ grande a elegir, y también $\mathcal R'$.

Afirmamos que todo óptimo del plano en el nuevo ambiente recoge una marca de la fila $i$ en el primer cuarto del tramo y una de la fila $i+2$ en el último cuarto. Para demostrarlo supongamos $D_{ji}$ en el ambiente inicial.

Primero, conservemos el óptimo inicial fuera del tramo. Su peso anterior dentro es a lo sumo $b+BK\sqrt b$ sumando las cotas del §3 sobre una partición de tiempo en sus $n$ filas. En el ambiente nuevo asignemos un tercio a cada una de las tres primeras filas y duración cero a las restantes hasta la etiqueta de salida. Se recogen al menos $b+(2J-3C_*)\sqrt b$ marcas por [93, (2)], antes de exigir todas las visitas. Por §2 en $\mathcal R'$ se pueden incluir todas las filas de la franja perdiendo $o(\sqrt b)$. Se conserva el sufijo de columnas visitadas y así
$$
              H'_F\ge H_F+(2J-3C_*-BK-o(1))\sqrt b .             \tag{5}
$$
Ahora consideremos un óptimo nuevo que no recoja alguna de las dos marcas requeridas. En su propia franja de filas, de altura $\le M+2$ por $\mathcal R'$, tomemos la partición del tramo según sus cortes. Usemos la misma partición en el ambiente anterior. Para una de las tres filas cambiadas, en su intervalo de duración $x$ recogía a lo sumo $x+(J+C_*)\sqrt b$ en el ambiente nuevo y se puede recoger al menos $x-K\sqrt b$ en el anterior. El término $J$ se usa sólo en las filas primera y tercera si se recogió alguna marca en el cuarto correspondiente. Si no se recogió, basta usar [93, (2)] sobre lo que queda del intervalo quitando ese cuarto, de duración a lo sumo $x$. En la fila intermedia no hay tal término, y una fila ausente de la franja nada cuesta. En todas las otras filas permanecen los mismos relojes. Así el exceso del peso nuevo sobre el peso anterior obtenible con esa partición es a lo sumo $(J+3(C_*+K))\sqrt b$. Al corregir la partición en el ambiente anterior y concatenar con el exterior de esa cadena nueva se realizan todas las visitas de su sufijo. Esto da
$$
              H'_F\le H_F+(J+3(C_*+K)+o(1))\sqrt b,              \tag{6}
$$
contradiciendo (5) para $J>6C_*+(B+3)K+1$ y $\ell$ grande. Las comparaciones valen aunque las dos trayectorias visiten sufijos diferentes o empiecen a recoger marcas dentro del tramo.

## 5. Regreso a la ley original y suma

En un ambiente cualquiera definimos $B_{ji}$ como el evento en que se cumple [93, §2] en la terna del tramo, y el óptimo del plano elegido por la regla fija recoge ambas marcas requeridas. Para $j$ fijo la etiqueta de ese óptimo en el centro del tramo se encuentra en $[i,i+2]$ en cada $B_{ji}$, de modo que
$$
           \sum_{i=1}^{m-2}{\bf1}_{B_{ji}}\le
                   3{\bf1}_{\bigcup_i B_{ji}} .
$$
Si no hay marca elegida se toman todos estos eventos falsos. Por §4 y [93, §2],
$$
       \Pr(B_{ji})=\Pr(B'_{ji})\ge (c_J/b)\Pr(D_{ji})
                                           -\Pr((\mathcal R')^c).
$$
Se usó que el evento local de los relojes nuevos es independiente del ambiente anterior y que para $i,j$ deterministas el nuevo ambiente tiene la ley original. No se impuso independencia a $\mathcal R'$.
En cada tramo con algún $B_{ji}$, la cadena elegida necesariamente visita $i+1$ entre las marcas requeridas, por las visitas consecutivas de [59, §2]. Aplicamos el segundo punto de [93, §2] en una de esas ternas por tramo. Los reemplazos ocurren en subintervalos disjuntos y todos se realizan en una sola cadena libre, conservando su orden. Así
$$
       L-H_F\ge\sum_{j=1}^p{\bf1}_{\bigcup_i B_{ji}} .
$$
Tomando esperanzas, usando que $\sum_{j,i}\Pr(D_{ji})\ge c_0 p(1-o(1))$ por §3 y escogiendo $D>\nu+3$ en §2 se deduce
$$
       \mathbb E(L-H_F)\ge
             \frac{c_J c_0p}{3b}(1-o(1))-O_D(pm\ell^{-D})
                                            \ge c' m/\ell .
$$
Esto completa la prueba de (1) y (2).
