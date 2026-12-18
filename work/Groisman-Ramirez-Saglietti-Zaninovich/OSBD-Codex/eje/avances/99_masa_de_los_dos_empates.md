# Masa de las llegadas con dos empates

**13 de diciembre de 2026.** Calculamos la esperanza del número de saltos de tamaño dos de [97, §1]. El conteo final usa la reflexión de [05, (12)]. Para retirar los pisos de la ley de las primeras longitudes usamos dos intervalos de incrementos de un mismo tableau, aumentando las alturas en el medio y conservando exactamente las condiciones de empate.

## 1. Resultado

Sean $\ell^{3/2}\le m\le\ell^2$, $T=m\ell$, $D=\sqrt\ell$, $q=m/\ell$, $\Lambda=\log(2+\ell)$ y
$$
     n=\lfloor\ell^{1/400}\rfloor,\qquad H=\lfloor\ell^{1/100}\rfloor,
                   \qquad \eta=\ell^{-1/50}.
$$
Usamos $\pi$, $E_i,W_{i,h}$, $\langle\cdot\rangle_h$ de [97, (1)–(2)], incluidas las reglas de desempate y de predecesor positivo. Restringimos las sumas e integrales por
$$
      \mathcal A=\{(i,t):\eta m/4\le i\le m-\eta m/4,\quad
                                      \eta T\le t\le T-\eta T\}.
$$
Para $m$ entero, uniformemente en ese rango se tiene
$$
       \langle 1\rangle_{2,\mathcal A}
                       =q(1+O(\ell^{-1/1000})).                  \tag{1}
$$
La esperanza del número de filas omitidas por $\pi$ que no corresponden a una llegada buena de [97, §§2 y 5] en $\mathcal A$ es $O(q\ell^{-1/200})$. Por lo tanto el número medio de omisiones de $\pi$ y la suma media de los costos de las llegadas buenas en esa región son respectivamente
$$
                   q+O(q\ell^{-1/1000}),\qquad
             \kappa q+O(q\ell^{-1/1000}).                         \tag{2}
$$
Esta afirmación se refiere a una caja determinista. Todavía hay que comparar la suma con las visitas simultáneas.
## 2. Masas totales y posiciones

Como el número de desplazamientos positivos en la canónica es a lo sumo $m$ contando la primera llegada, por [91, (1)] y el conteo en una fila,
$$
          T-m\le\mathbb E L-m\le\langle1\rangle_0
                       \le \mathbb E L\le T+2m D .
$$
En cada intervalo extremo de longitud $\eta T$ la cadena recoge a lo sumo el libre allí en todas las filas, de esperanza $\le\eta T+2\sqrt{m\eta T}$ por el mismo mayorante. En los demás tiempos, en el acierto de [90, §2], la etiqueta inmediatamente anterior a toda llegada con predecesor positivo está entre $\eta m/4$ y $m-\eta m/4$. En efecto si es menor, las primeras $\lceil\eta m/4\rceil$ filas tendrían duración $\ge\eta T$ contra la cota superior de [90]. Para una etiqueta mayor, usamos las últimas $\lceil\eta m/4\rceil+1$ filas. Se aplican los cortes a la llegada o sus límites laterales. Así
$$
         \langle 1\rangle_{0,\mathcal A}=T(1+O(\eta)),\qquad
                       \langle1\rangle_{2,\mathcal A}\le Cq,     \tag{3}
$$
la segunda por [92, (1)]. En la excepción de potencia arbitraria se usó la cuenta total.

En un tiempo $t$ fijo antes de insertar, empleamos los dos tableaux de [97, §3]. El evento $E_i$ implica la existencia de una cadena de déficit $\le1$ con etiqueta de corte $i$ en $t$, pues $M_i\ge\max_a M_a-1$. Podemos poner el corte tras $i-1$ a más tardar en $t$ y el de $i$ a partir de $t$. Por [98, (1)] para los prefijos y sufijos, en $\mathcal A$ el tiempo $t$ está en las zonas de [98, §1] para todos los niveles de etiquetas entre $i-3H$ e $i+3H$ en ambos tableaux. En efecto las alturas de las dos caras son $\ge\eta m/5$ y cambiar $O(H)$ filas varía la pendiente relativa en $O(H/(\eta m))$. Luego salvo una excepción de potencia arbitraria, siempre que $E_i$ se cumple, los incrementos totales en $r\le 4H$ niveles sucesivos de esa zona, en la orientación creciente de cada tableau, son
$$
                            rD+O(KD\sqrt r),                     \tag{4}
$$
con $K$ una potencia de $\Lambda$ por una constante. Al usar (4) bajo la integral se olvidan primero los fallos en la medida de origen. Sólo cuestan un factor polinómico $mT$ en la estimación de excepción.
## 3. Elevar la primera longitud alrededor de una posición marcada

Las segundas longitudes se indican como en [97, §3]. Definamos la condición
$$
               X_i\ge X^{[2]}_{i+n},\qquad
                            Y_{i+n}\ge Y^{[2]}_i .                \tag{5}
$$
Para $h=0,2$ afirmamos que el fallo de (5) tiene masa en $\langle\cdot\rangle_{h,\mathcal A}$ a lo sumo
$$
      C K'\frac{n}{\sqrt H}\langle1\rangle_{h,\mathcal A}
                                                +O_A(\ell^{-A})  \tag{6}
$$
para una potencia logarítmica $K'$. En particular la misma reducción vale ponderando por el evento de los dos empates.

Consideremos una de las desigualdades en el sentido de niveles crecientes de su tableau. Sea $Z_a$ la primera longitud en el nivel $a$ y $Z^{[2]}_a$ la segunda. Se debe comparar $Z_b$ con $Z^{[2]}_{b+n}$, para $b=i$ en el pasado o $b=m+1-i-n$ en el futuro. Fijemos todos los niveles del otro tableau, todas las longitudes a partir de la segunda en el elegido y la primera fuera del intervalo abierto de niveles $(b-H,b+n+H)$. Fijemos además los incrementos de la primera longitud entre $b$ y $b+n$. Entonces queda fija la suma $S$ de los totales $u,v$ de los dos grupos de $H$ incrementos entre $b-H$ y $b$, y entre $b+n$ y $b+n+H$. La forma terminal está fija, de modo que las opciones permitidas tienen la misma masa por [69, (4)].

Para cada $u$ con $0\le u\le S$, antes de exigir entrelazamiento con las segundas longitudes, hay
$$
            w(u)=\binom{u+H-1}{H-1}\binom{S-u+H-1}{H-1}
$$
posibilidades para los grupos. Se pueden muestrear las dos composiciones uniformes de forma acoplada para todos los $u$. En cada grupo se toman $H$ espaciamientos de $H-1$ uniformes ordenados independientes en $[0,1]$ y una lista independiente de nuevos uniformes. Para total $a$ se cuentan los primeros $a$ elementos en cada espacio. La ley de la composición es uniforme, pues al ordenar ambas listas se tiene la distribución uniforme de las posiciones de los separadores. Usamos datos independientes para los dos grupos.

Al aumentar $u$ en $d$ y disminuir $v$ en $d$, con los mismos datos, la primera longitud sube en $d$ en todo $[b,b+n]$ y en cantidades entre cero y $d$ en los grupos laterales. Dentro del primero sólo se añaden puntos y en el segundo se eliminan a lo sumo $d$. Se conserva el entrelazamiento si se cumplía inicialmente. Se conserva también $E_i\cap W_{i,h}$. En efecto las sumas $M_a$ suben a lo sumo lo que sube $M_i$, el incremento $X_i-X_{i-1}$ no disminuye y los dos valores igualados en cada lado siguen iguales.
En las configuraciones iniciales retenemos (4), de modo que $u,v=HD+O(KD\sqrt H)$ y $Z_{b+n}-Z_b\le 2nD$. Si falla la desigualdad de (5) ensayada, entonces
$$
                    -2nD\le Z_b-Z^{[2]}_{b+n}<0 .
$$
Como $Z_b=Z_{b-H}+u$, hay a lo sumo $2nD+1$ valores iniciales de $u$. Por otro lado tomamos todos los $1\le d\le d_*=\lfloor D\sqrt H/\Lambda^{C_4}\rfloor$ con $C_4$ grande según $K$. El cociente
$$
       \frac{w(u+1)}{w(u)}
        =\frac{1+(H-1)/(u+1)}{1+(H-1)/(S-u)}
$$
tiene logaritmo en módulo $\le C K/(D\sqrt H)$ en todo ese rango de valores intermedios por la cota sobre $u,v$. En particular $w(u+d)\ge c w(u)$. A datos uniformes fijos se suman las masas de los $u$ iniciales con las $d_*$ opciones, y cada valor imagen $u+d$ se cuenta a lo sumo $2nD+1$ veces. La imagen sólo necesita ser legal y satisfacer $E_i\cap W_{i,h}$. Al integrar en los datos, obtenemos (6) en cada lado, agregando el costo de descartar (4). El procedimiento se hace para un $i$ fijo y luego se suman los mismos índices a ambos lados.

## 4. Reflexión y cociente de masas

Fijemos ambos tableaux salvo las primeras longitudes en etiquetas entre $i+1$ e $i+n-1$ inclusive, en los niveles que corresponden a cada uno. Escribamos
$$
         U_j=X_{i+j}-X_i,\qquad V_j=Y_i-Y_{i+j},\qquad
                         X=U_n,\quad Y=V_n .
$$
La condición (5) y los valores $X,Y$ son exteriores. Con (5) los entrelazamientos individuales sólo exigen que $U,V$ sean no decrecientes entre los extremos fijos. Las segundas longitudes son no decrecientes en el orden de sus niveles. Por (1) de [97], bajo $E_i$ queda la condición adicional $U_j\le V_j+1$ y la ley es uniforme. Podemos restringir a $X,Y=nD+O(KD\sqrt n)$ porque se trata sólo de una parte exterior de (4), y exigir $X\le Y+1$.

Denotemos por $A_n(X,Y)$ el número de pares no decrecientes de $0,0$ a $X,Y$ en $n$ incrementos con ese orden. Entonces
$$
   A_n(X,Y)=\binom{X+n-1}{n-1}\binom{Y+n-1}{n-1}
                          -\binom{X+n-2}n\binom{Y+n}{n-2}.       \tag{7}
$$
Representamos $U$ por un camino en la rejilla desde $(0,0)$ hasta $(n-1,X)$, usando aristas unitarias hacia arriba y derecha con el $j$-ésimo incremento vertical en la abscisa $j-1$. Para $V$ se traslada el origen a $(-1,2)$ y el final a $(n-2,Y+2)$. En la abscisa $j-1$, $1\le j<n$, las alturas superior del primero e inferior del segundo son $U_j$ y $V_j+2$. El primer fallo del orden produce un encuentro, y de cumplirse no hay encuentro. Las parejas que se encuentran se cuentan intercambiando las colas desde el primer vértice común. Toda pareja con los finales intercambiados se encuentra, pues al comienzo del solapamiento de abscisas el inferior debe empezar abajo y al terminar debe estar arriba ya que $X<Y+2$. Los dos conteos son los de (7).
El cociente de (7) por el primer producto es
$$
       H_n=1-(1-1/n) f_n,\qquad
         f_n=\frac{X(X-1)(Y+n)}{(Y+1)(Y+2)(X+n-1)}.
$$
Para $X\ge2$, $X\le Y+1$, se tiene $0\le f_n\le (X-1)/(Y+2)$ por $(Y+n)/(X+n-1)\le(Y+1)/X$. Así $H_n\ge1/n$ y $n|H'_n|\le C H_n$ tratando $n$ como real al menos dos con totales fijos. En efecto
$$
        n|f'_n|=f_n\frac{n(Y+1-X)}{(X+n-1)(Y+n)}
                         \le\frac{Y+1-X}{Y+2}\le 1-f_n .
$$
Con $W_{i,2}$ se fijan en cero los dos primeros incrementos de ambos caminos. Su probabilidad condicionada en el exterior bajo $E_i$ es
$$
 \begin{split}
       \frac{A_{n-2}(X,Y)}{A_n(X,Y)}
       &=\frac{H_{n-2}}{H_n}
           \prod_{Z\in\{X,Y\}}^{\rm con\ multiplicidad}
                    \frac{(n-1)(n-2)}{(Z+n-1)(Z+n-2)}\\
       &=\ell^{-2}\big(1+O(K/\sqrt n+1/D)\big).                 \tag{8}
 \end{split}
$$
En efecto $H_{n-2}/H_n=1+O(1/n)$ y se usan los extremos retenidos. En los exteriores omitidos se acota la masa con (6) y los fallos de (4) en cada una de las dos medidas. Al integrar (8), por (3), resulta
$$
    \left|\langle1\rangle_{2,\mathcal A}
                       -\ell^{-2}\langle1\rangle_{0,\mathcal A}\right|
          \le C q K'\left(n/\sqrt H+n^{-1/2}+D^{-1}\right)
$$
aumentando la potencia de $K'$. Como $T/\ell^2=q$ se prueba (1).
## 5. Contribuciones restantes

En el acierto de [92, §§1–2] hay a lo sumo $O(\Lambda^C)$ omisiones de las puntas sin salto. Para los saltos de tamaño al menos tres, en cada unidad de tiempo se usa [92, (3)–(5)] con $h=3$, umbral polilogarítmico y ventana de esa unidad. Con el máximo número polilogarítmico de omisiones en una unidad, la esperanza total de las filas que se saltan de ese modo es $\le C\Lambda^C(m/\ell^2+\ell^{-3/2})$ más el costo del fallo. Para las llegadas de tamaño dos en los dos intervalos extremos del §2 basta sumar [92, (4)] con $h=2$ sobre las unidades que los tocan. El término constante $\ell^{-2}$ de $F_2$ se paga sólo $O(\eta T)$ veces. Resulta la cota $C\Lambda^C(\eta q+\ell^{-1})$ más la excepción anterior. Las llegadas del resto del tiempo tienen los índices del §2. Se concluye con la cota para las llegadas malas de [97, §§2 y 5] y el hecho de que $q\ge\ell^{1/2}$. En (2), la suma de costos se calcula por [97, (3)], cobrando a lo sumo $\lceil\Lambda^2\rceil$ por llegada mala. Se absorben los logaritmos con las holguras de potencias.
