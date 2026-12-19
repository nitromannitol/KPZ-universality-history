# Competencia entre máximos de una corriente con primas arbitrarias

**Resultados parciales bajo (CU).** Se usa una potencia $2<p\le3$ de presión disponible en un compacto interior ampliable, con
$$
 \beta=\frac{2p}{p-1},\qquad
 \xi=1-\frac1\beta,\qquad \sigma=\frac1{2(\beta-1)}
             =\frac{p-1}{2(p+1)} .
$$
[G] (Pol) da alguna elección $p>2$. El muestreo es el de una corriente ordinaria de una fila en la recta, sin sesgo de Palm. Las constantes son localmente uniformes. Estudiamos el máximo de $B(y)+w(y)$, con $B$ una corriente hasta sumas constantes y $w$ una prima independiente, por ejemplo $w(y)=X(-y)$ para otra corriente ordinaria $X$. En las estimaciones condicionales con prima arbitraria las constantes son uniformes en esa función. Para evitar cuestiones de versiones basta tomar $w$ escalonada con un número finito de saltos en cada compacto. Se usan intervalos acotados y podemos incluir sus extremos. En la aplicación a dos corrientes independientes, sus marcas no se superponen casi seguramente.

En §1 la anticoncentración de [objetivo.md](objetivo.md) §33 se extiende a dos máximos. En §§2–3 elegimos las regiones de competencia después de observar los máximos y acotamos el número de empates. En §§4–5 estudiamos la probabilidad de un máximo en una celda dada cuando la prima procede de otra corriente ordinaria independiente. Al final explicitamos lo que falta para (DosCorrientes) de [ventana_entrada.md](ventana_entrada.md) §6.

## 1. Dos regiones dadas de antemano

Sea $I=[a,a+s]$ con $0\le s\le d/8$, $d\ge1$, y $J$ un intervalo a la izquierda de $I$ a distancia al menos $d$. Escribimos $M_I=\max_{y\in I}(B(y)+w(y))$ y análogamente $M_J$. Para toda $Z$ función de los incrementos de $B$ hasta $a-d$, de la prima y de auxiliares independientes de $B$,
$$
 \mathbb P\{|M_I-M_J-Z|\le h\mid w\}
                   \le C(1+h)d^{-\sigma}\qquad(h\ge0).
\tag{Concurso}
$$
Si se toma la prima aleatoria, los auxiliares y la prima en conjunto deben ser independientes de $B$. Para $d$ acotado es inmediato. Para $d$ grande se aplica la construcción de bandas de §33 con destinos $a,a+s,a-d$ en la fila de $B$, último tiempo $a+s$, separación temporal $T=d+s$ y proporción $s/T\le1/8$. Recordemos el argumento para precisar el caso del máximo.

Las bandas están a antigüedades entre $L_j=2^{-j}T^{1/\xi}$ y $2L_j$ respecto del último destino, hasta el último $j=J_*$ con $L_j\ge2T$. Se pide que los tres óptimos elegidos hacia esos destinos estén durante esa banda a distancia a lo sumo $(cT/32)2^{-j/4}$ de sus características, con $c=v'(\rho)$ para la pendiente $\rho$. Se elige el predecesor izquierdo en los empates. El fallo final cuesta $O(T^{-\sigma})$ por [G] (TubM). Para el primer éxito en $j>0$ se conserva un testigo en la losa anterior en tiempo físico, de probabilidad $C_q2^{-qj(\xi-1/4)}$ por (TestigoAnterior). En efecto los tramos anteriores terminan dentro de las ventanas permitidas en el borde común de ambas losas. Si los óptimos hacia sus extremos permaneciesen a distancia a lo sumo la mitad de la diferencia de radios de sus propias características, también lo harían los intermedios con el margen de la losa anterior. Se aplica (TubM) sólo a esos extremos, que son deterministas.

En la banda de índice $j$ variamos la intensidad en una región de volumen comparable a $T L_j$ y semiancho $cT/4$ centrada en la característica del último destino. Los óptimos hacia todos los tiempos de $I$ se mantienen dentro por monotonía y los de los tiempos hasta $a-d$ quedan fuera del lado opuesto. Para estos últimos basta usar sus tramos presentes en la losa. La propiedad de orden proviene de que al remontar una marca el mapa de predecesores es monótono. En dos intensidades exitosas ordenadas, al retirar las marcas sobrantes de la mayor se conservan $M_J$ y los datos de $Z$, usando ancla anterior y la misma historia. El valor de $M_I$ aumenta a lo sumo $2h$. En el primer éxito se fija **un solo** tiempo ganador de $I$ y su camino. Después de la parada, en un incremento $z$ de intensidad, se le pueden agregar todas las marcas nuevas que caen en la fila en que se encuentra, de conteo condicional $\operatorname{Pois}(z L_j)$. Hasta los empates se puede elegir el tiempo de forma medible por los intervalos de constancia y sus extremos. La ley de las marcas nuevas es la de Poisson por incrementos independientes en el parámetro de intensidad y parada por la primera configuración exitosa, como en §33.2. Integrando en $z$ y usando la mezcla de intensidades de radio comparable a $1/\sqrt{T L_j}$ resulta $C(1+h)\sqrt{T/L_j}$ dados los exteriores. El testigo anterior es exterior. Al sumar los productos se obtiene (Concurso).

## 2. Un máximo con un competidor en una celda lejana

Se permite ahora elegir las celdas después de ver los valores. Damos primero la estimación para una lista determinista. Sean $R$ grande, $r\ge1$, $I_i=[b_i-r,b_i]$ contenidos en un intervalo de longitud $R$, $1\le i\le m$, con $|b_i-b_j|\ge 3r$ si $i\ne j$. Sea
$$
 M=\max_{i\le m} M_{I_i},\qquad K_h=\#\{i\le m:M_{I_i}\ge M-h\} .
$$
Es importante que $K_h$ cuente celdas distintas y que las posiciones de las celdas ganadoras sean aleatorias. Si $\ell=\log(2+R)$ y $r\ge C_0\ell^\beta$, entonces
$$
 \boxed{\displaystyle
 \mathbb E[K_h\mid w]\le
       1+C(1+h)\left(\ell^\beta/r\right)^\sigma+ C R^{-3}}
\tag{CeldasGanadoras}
$$
siempre que $(1+h)(\ell^\beta/r)^\sigma$ sea menor que una constante positiva fija. Las constantes pueden aumentarse para pedir $O(R^{-D})$ en el último error con $D$ fijo. Una única celda no requiere prueba. El factor $\ell^\beta$ procede de escoger la celda ganadora entre muchas y permitir todas las observaciones del intervalo.

### 2.1. Confinamiento con error exponencial

Para cada $i$ consideramos la banda
$$
 \mathcal B_i=\left\{(k,z): b_i-2L<z<b_i-L,\
             |k-c(z-b_i+r/2)|\le 3cr/4\right\},\qquad
 L=\delta (r^\beta/\ell)^{1/(\beta-1)} .
$$
Primero se toma $\delta>0$ suficientemente pequeña según el compacto y el error polinómico que se pida. Después aumentando $C_0$ y el umbral de $R$ podemos suponer $L\ge4r$. Los volúmenes $V_i$ son comparables a $rL$, las bandas son disjuntas y todas se ubican después del tiempo inicial $s_*=\min_i b_i-2L$. Usamos el perfil ordinario en $s_*$ y anclamos allí las alturas.

Afirmamos que, salvo un suceso de probabilidad $O(R^{-D-1})$, para cada $i$ y cada $y\in I_i$ hay un óptimo hacia $(0,y)$ que pasa **toda** la losa temporal de $\mathcal B_i$ en esa banda y **no cobra** marcas en ninguna otra $\mathcal B_j$. Esta afirmación es simultánea y no usa $w$.

Detallamos los errores a partir de [F] (EspP) y (ColPu). Para duración determinista $u\ge1$, tolerancia $d\ge1$ y destino fijo al final, se tiene
$$
 \mathbb P\{\text{algún origen óptimo a distancia }>d
                       \text{ de su centro característico}\}
 \le C(1+u)\exp\{-c_1\min(d^\beta/u^{\beta-1},d)\}.
\tag{OrigenConcurso}
$$
Para $d\ge C_1 u$ se usa el cono de Poisson con $C_1$ suficientemente grande. En el resto se pueden excluir los desplazamientos mayores que $C_2u$, con costo exponencial en $u$. Ponemos $a=\epsilon_1 d/u$ con $\epsilon_1$ pequeño fijo. Comparamos el premio inclinado de cada desplazamiento $k$ con los máximos de rectas a pendientes $\rho,\rho\pm a$ en el destino. Por (ColPu), salvo el error de la fórmula, los tres máximos difieren de sus medias de forma $uv(\rho),uv(\rho\pm a)$ en a lo sumo $ad/16$. En efecto el coste exponencial de una desviación de orden $d^2/u$ es al menos una constante por $d^\beta/u^{\beta-1}$ en ese rango, usando $\beta=2p/(p-1)$. Por la parábola superior en (CU), cada candidato con $|k-cu|>d$ tiene, incluso antes de añadir el perfil inicial centrado, un déficit de al menos $ad/2$ respecto del máximo lineal central. Esto se obtiene con el signo de perturbación igual al de $k-cu$ y eligiendo $\epsilon_1$ para que el resto cuadrático sea a lo sumo $ad/8$.

En el perfil de entrada controlamos las diferencias centradas de alturas respecto del sitio a desplazamiento $\lfloor cu\rfloor$. Para el candidato lineal ganador el mismo argumento con tolerancia $d$ muestra primero que $|k-cu|\le d$. En la ventana de radio $2d+2$ se pide oscilación menor que $ad/8$. Fuera, a distancia entre $2^jd$ y $2^{j+1}d$ de $cu$ con $j\ge1$, el déficit es al menos $2^j ad/2$ y se admite oscilación de a lo sumo $2^jad/8$. Para un desplazamiento en el anillo de escala $2^j d$ el exponente de (EspP) con ese umbral es al menos una constante por
$$
 \min\!\left\{
  \left(\frac{2^j ad}{(2^j d)^{2/(p+1)}}\right)^{(p+1)/(p-1)},
         2^j ad\right\}
 \ge c_2\, 2^j d^\beta/u^{\beta-1}.
$$
Hay en total $O(1+u)$ desplazamientos a controlar. Se absorben redondeos aumentando constantes cuando $d$ es acotado. Esto prueba (OrigenConcurso).

Para cada $i$ basta verificar la afirmación de caminos en los dos extremos de $I_i$. Con el desempate de §1 los tramos hacia todo tiempo intermedio quedan entre ellos en sus tiempos comunes. Respecto de una banda $j$, si la distancia temporal entre extremos derechos es $\Delta=|b_i-b_j|$, necesitamos en los tiempos de esa banda una precisión $c(r+\Delta)/100$ respecto de la característica de cada extremo. Para $i=j$ alcanza para entrar en la banda. Para $i\ne j$ la separación de ejes es $c\Delta$ y ese margen deja el camino estrictamente fuera del lado correcto, aun pagando $cr/2$ por el extremo del intervalo. Cuando un tiempo de la banda es posterior a alguno de los extremos de $I_i$, sólo puede ser una banda de un intervalo más tardío. Para un destino intermedio que aún no haya terminado al atravesarla, basta entonces la cota del extremo final de $I_i$, cuyo camino se encuentra a la izquierda y ya queda fuera por la derecha de la banda tardía.

Para obtener esas precisiones se puede unir (OrigenConcurso) en edades enteras del camino, de cero hasta $2L+\Delta+2$, usando la mitad de la tolerancia. Entre las edades enteras se usa monotonía y el desplazamiento acotado de la característica. Si alguna edad supera la duración disponible desde $s_*$, se añade el instante inicial en vez del siguiente entero. Otra opción es extender el ambiente estacionario una unidad hacia atrás desde $s_*$, conservando todos los óptimos de las observaciones al restringirlos por la propiedad de composición. El exponente se minoriza, con constantes uniformes, por
$$
 c_3\min\!\left\{\frac{(r+\Delta)^\beta}{(2L+\Delta+2)^{\beta-1}},r+\Delta\right\}
    \ \ge\ c_4\min\{r^\beta/L^{\beta-1},r\} .
$$
Para $\Delta\le L$ basta conservar $r$ en el numerador y para $\Delta>L$ se usa la comparación con $\Delta$. Como $r^\beta/L^{\beta-1}=\delta^{1-\beta}\ell$ y $r\ge C_0\ell^\beta$, se puede pagar la unión sobre las parejas de intervalos y las edades consultadas, cuyo número y prefactores son polinómicos en $R$. En cada corte intermedio el prefijo de un óptimo es óptimo con las alturas en ese instante y su cola es un óptimo desde ese perfil, de ley ordinaria e independiente de las marcas posteriores. Esto prueba la afirmación.


### 2.2. Máximos independientes dados los relojes exteriores

Condicionamos en la prima, el perfil al tiempo inicial y todos los relojes fuera de la unión de las bandas. Para cada $I_i$ calculamos un máximo restringido $\widehat M_i$ desde ese perfil. Descartamos las marcas de todas las demás bandas y sólo admitimos los caminos que en la duración de su banda $\mathcal B_i$ se mantienen en ella. Se permite $-\infty$ si no hay acceso. Los máximos restringidos son independientes condicionalmente, cada uno es no decreciente en las marcas de su banda y en el éxito de §2.1 coinciden todos con los originales. Un camino de un máximo restringido se puede usar con todas las marcas, conservando su valor o mejorándolo por cobros verticales. Se usa un ancla al tiempo inicial común a todos los máximos y conocida dados los exteriores. Pasar a la corriente reanclada resta la misma constante y sólo se hace después de tomar diferencias.

Sea $q=\max(2,\ell)$, $\lambda_i=(q V_i)^{-1/2}/2$. Aumentando la constante mínima en el tamaño de $R$ se tiene $q\lambda_i\le1$ para todo $i$. Para cualquier umbral real $x$ fijo en los datos exteriores, y probabilidad condicional $\mathbb P_i$ en la banda, se tiene
$$
 \mathbb P_i\{x\le\widehat M_i\le x+h\}
   \le C(1+h)\sqrt{q r/L}\ 
             \mathbb P_i\{\widehat M_i\ge x\}^{1-1/q}.
\tag{ColaConcurso}
$$
Para verlo mezclamos uniformemente las intensidades $1+z$, $-\lambda_i\le z\le\lambda_i$. Como en §33.2, la mezcla domina la ley ordinaria por una constante absoluta. En efecto en la mitad del intervalo cuyo signo coincide con el de $N(\mathcal B_i)-V_i$, el logaritmo de la densidad es al menos $V_i(\log(1+z)-z)\ge-C$. En un acoplamiento creciente exploramos la banda desde la intensidad inferior. En la primera intensidad que alcanza $x$, si existe, elegimos un óptimo restringido. Se puede elegir entre una cantidad finita de listas a casi todo ambiente por el cono hacia los destinos y las marcas de las filas de la banda. Los intervalos de constancia de la prima y del premio permiten escoger el tiempo ganador. Se puede usar la parada en el primer éxito porque la configuración de la banda tiene sólo un número finito de saltos y se explora el parámetro de intensidad con continuidad a derecha.

Después de la parada, mientras el máximo no exceda $x+h$, el conteo de puntos nuevos sobre el camino elegido no puede superar $h$. En un aumento de intensidad $z'$ ese conteo tiene ley condicional $\operatorname{Pois}(z'L)$ por la permanencia de ese camino dentro de la banda. La propiedad de independencia después de la parada se obtiene también aproximándola por arriba en mallas finitas. La longitud esperada del conjunto de intensidades en el intervalo de premios pedido es a lo sumo
$$
 \frac{1+\lfloor h\rfloor}{L}\ 
           \mathbb P_{i,1+\lambda_i}\{\widehat M_i\ge x\}.
$$
Aquí se usó la probabilidad de que haya parada, igual por monotonía a la probabilidad con intensidad superior. La densidad $D_i$ de esta última ley respecto de la ordinaria verifica
$$
 \log\|D_i\|_q=\frac{V_i}q\big((1+\lambda_i)^q-1-q\lambda_i\big)
              \le C V_i q\lambda_i^2\le C .
$$
Hölder y la división por la longitud $2\lambda_i$ de la mezcla dan (ColaConcurso). El factor con la probabilidad de cola es lo que permite sumar sobre celdas aleatorias.

### 2.3. Suma sobre las celdas que compiten

Sea $\widehat K_h$ el número de máximos restringidos **finitos** a distancia a lo sumo $h$ del mayor de ellos, con valor cero si no hay ninguno finito. Dado el exterior, sea $K_*=\mathbb E[\widehat K_h\mid\text{exterior}]$. Hay a lo sumo una celda estrictamente superior a todas las demás. Para el resto condicionamos en las otras celdas y aplicamos (ColaConcurso) con $x$ igual al mayor de los otros máximos menos $h$, cuando es finito. El suceso $\widehat M_i\ge x$ equivale entonces a contribuir a $\widehat K_h$. Por concavidad y Hölder en la suma,
$$
 K_*\le 1+C(1+h)\sqrt{q r/L}\ m^{1/q}K_*^{1-1/q}.
\tag{ContarCeldas}
$$
Tenemos $m^{1/q}\le C$ y
$$
 \sqrt{q r/L}\le C_\delta
                \ell^{1/2+1/(2(\beta-1))} r^{-1/(2(\beta-1))}
             = C_\delta(\ell^\beta/r)^\sigma .
$$
Para coeficiente suficientemente pequeño en (ContarCeldas) se obtiene primero $K_*\le2$ y después $K_*\le1+C(1+h)(\ell^\beta/r)^\sigma$. La cota es uniforme en el exterior. Al quitar el fallo de §2.1 se paga a lo sumo $m$ veces su probabilidad, que es $O(R^{-D})$. Se demuestra (CeldasGanadoras).

## 3. Consecuencias para los empates

Para un intervalo de longitud $R$ ponemos $\mathscr G_h=\{y:B(y)+w(y)\ge M-h\}$, con $M$ el máximo sobre el intervalo entero. Para $0<r\le R/10$,
$$
 \mathbb P\{\operatorname{diam}\mathscr G_h\ge 6r\mid w\}
       \le C(1+h)(\ell^\beta/r)^\sigma + C R^{-3}.
\tag{DiametroConcurso}
$$
En efecto cubrimos el intervalo por celdas consecutivas de longitud $r$, incluyendo una posible porción final. Usamos un número finito de listas de subintervalos separados para que toda pareja de celdas con distancia de índices al menos cinco figure en alguna lista. Se necesita dar cuenta de que una sola partición en residuos puede excluir una de ellas. Una forma que evita ese problema es elegir con monedas independientes cada índice con probabilidad $1/2$ y conservarlo sólo si fue elegido y ninguno de los otros cuatro índices a distancia uno o dos fue elegido. Cada pareja a distancia al menos cinco queda con probabilidad al menos $2^{-10}$. Se aplica (CeldasGanadoras) a la lista retenida. Para una celda incompleta se usa la banda de la celda completa y se restringe el conjunto de destinos, lo que sólo reduce las pruebas de §2.1. Si la pareja se retiene, ambos máximos están a distancia a lo sumo $h$ del máximo de la lista. Por tanto $K_h\ge2$. Se usa $\mathbb P(K_h\ge2)\le\mathbb E K_h-1$ para listas no vacías. Fuera del rango de pequeñez de (CeldasGanadoras) se aumenta la constante y se usa uno.

Sea $N_h(R)$ el número de celdas consecutivas de longitud uno que tocan $\mathscr G_h$, contando la última incompleta si la hay. Se obtiene además
$$
 \boxed{\displaystyle
 \mathbb E[N_h(R)\mid w]\le C(1+h)^{1/\sigma}\ell^\beta .}
\tag{CeldasUnidad}
$$
Para comprobarlo dividimos en celdas de longitud $r=C_1(1+h)^{1/\sigma}\ell^\beta$ con $C_1$ grande. Si supera $R$ usamos el conteo total. En caso contrario, para los índices en cada uno de los tres residuos módulo tres aplicamos (CeldasGanadoras). Una celda que toca $\mathscr G_h$ está a distancia a lo sumo $h$ del mejor valor en su residuo. El número esperado de tales celdas es por tanto acotado y cada una toca a lo sumo $r+3$ celdas unitarias. Las pruebas valen para la orientación reflejada de $B$ cambiando la variable temporal de signo, y para una malla de paso uno con cualquier origen fijo.

Para dos corrientes ordinarias independientes $X,B$ y $M_R=\sup_{|s|\le R}(X(s)+B(-s))$, por traslación,
$$
 \mathbb P\{\exists u\in[0,1]:X(u)+B(-u)\ge M_R-h\}
 \le C(1+h)^{1/\sigma}\frac{(\log(2+R))^\beta}{R}.
\tag{UnGanador}
$$
En efecto trasladamos la ventana y el evento por $j$ entero entre $-R/2$ y $R/2-1$. Cada prueba implica que la celda trasladada toca el conjunto de casi máximos del mismo intervalo $[-R/2,R/2]$. La suma se acota en media por (CeldasUnidad), condicionando en $X$ y cambiando la orientación de $B$. Las probabilidades de las pruebas originales son idénticas por estacionariedad de los incrementos independientes. No se requiere una distribución uniforme del ganador en una ventana con bordes.


## 4. Para el máximo exacto de dos corrientes se puede eliminar el logaritmo

Para $X,B$ dos corrientes ordinarias independientes a la misma pendiente, se tiene
$$
 \boxed{\displaystyle
 \mathbb P\{\exists u\in[0,1]:
       X(u)+B(-u)=\sup_{|s|\le R}(X(s)+B(-s))\}\le C/R .}
\tag{UnGanadorExacto}
$$
Esto incluye todos los empates. La prueba es distinta de la de (CeldasUnidad). Usa el corte espacial de [ventana_entrada.md](ventana_entrada.md) §6 y compara el número de celdas de espacio y tiempo visitadas por los óptimos con la medida de los sitios ganadores integrada en el tiempo. No se supone una velocidad acotada de cada óptimo dentro de una unidad de tiempo.

### 4.1. Un conjunto de óptimos que cruza una losa

Realizamos en los mismos relojes bilaterales las alturas ordinarias $h_i(s)$ directas y $a_i(s)$ reflejadas en espacio y tiempo, con las convenciones de §6.1 de la nota citada. Ponemos $b_i(s)=\max(a_i(s),a_{i+1}(s))$. A un tiempo determinista los perfiles de gradientes de $h$ y $a$ son independientes. Para cada sitio $x$, las trayectorias de $h_x$ y $a_{x+1}$ en incrementos son corrientes independientes en sus respectivas orientaciones porque la directa usa sólo las filas $\le x$ y la reflejada sólo las filas $\ge x+1$. Usamos anclas de altura fijas para cada orientación durante todo el cálculo. En las marcas leemos cada altura continua a derecha en su propia orientación.

Al remontar en $b$ una marca de la fila $i$, $b_i$ pasa a $1+b_i$ y $b_{i-1}$ a $\max(b_{i-1},1+b_i)$, con los valores del tiempo inmediatamente posterior a la marca en tiempo directo. Esto se comprueba sustituyendo $a_i$ por $1+\max(a_i,a_{i+1})$ en la definición de $b$. Es la trasposición exacta de la evolución de $h$. Así se puede prolongar en sentido directo desde una fila $y$ en tiempo $s$ hasta un corte posterior $s'$, cobrando por el tramo todas las marcas del camino y tomando la prima $b$ en $s'$. El mejor valor equivale a $b_y(s)$. Los cortes deterministas usados a continuación no son tiempos de marca casi seguramente.

Fijamos $N$ entero grande, $L=20N$, $I=[-L/2,L/2]\cap\mathbb Z$,
$$
 M=\max_{|y|\le L}(h_y(0)+b_y(0)),\quad
 W(s)=\{y\in I:h_y(s)+b_y(s)=\max_{j\in I}(h_j(s)+b_j(s))\},
 \qquad 0\le s\le N .
$$
En cada tiempo determinista
$$
                       \mathbb E|W(s)|\le v .
\tag{AnchoGanador}
$$
En efecto dada una máscara determinista $w$ en $I$, la esperanza de $\max_{i\in I}(h_i(s)+w_i)$ aumenta en $v$ por unidad de tiempo porque al restar una altura de referencia queda una función de los gradientes estacionarios. La suma esperada de los incrementos posibles de ese máximo al insertar una marca en cada sitio es entonces $v$ por compensación y estacionariedad, con integrabilidad por los momentos locales en $I$ finito. Cada sitio ganador aporta al menos uno a esa suma. Se condiciona en $b(s)$, o en su perfil módulo constantes, usando independencia.

Elegimos $K$ grande fijo para que $c K/2>25$ en el compacto. Salvo un suceso de probabilidad $O_D(N^{-D})$ para todo $D$ fijo, se cumplen las tres afirmaciones siguientes.

1. Todos los óptimos directos hacia $(y,0)$, $|y|\le L$, parten de una fila menor que $-N-2$ en $-KN$. Toda fila $|y|\le L$ dispone de una continuación óptima para $b_y(0)$ que llega a la derecha de $N+2$ en $KN$.
2. Para todo $s\in[0,N]$ y $y\in I$ los caminos directos que alcanzan $(y,s)$ vienen de $[-L,L]$ a tiempo cero.
3. Todo camino dirigido que atraviese una fila $|x|\le N$ durante $[0,N]$ está contenido en $I$ durante esa losa.

Para la primera afirmación directa usamos [G] (OriM) en duración $KN$ con desviación admitida $c KN/2$, y unión en los destinos. Para la reflejada puede partirse de un óptimo de la máscara en la trasposición. Más explícitamente, al desplegar $b_y(0)$ elegimos la mejor de las primas $a_y(0),a_{y+1}(0)$ y un óptimo de la evolución reflejada que da ese valor. Al leer sus marcas hacia el tiempo directo, la primera lista de cobros empieza en $y$ o $y+1$, y cada siguiente cobro está en la misma fila o en la siguiente. Desde $y$ se pueden realizar esos cobros, y en la punta se puede usar $b$ en el sitio de la última marca. En efecto la prima terminal de la lista reflejada es $a$ en ese sitio o en el siguiente, dominada por $b$. Por la identidad de trasposición el resultado no puede superar $b_y(0)$, luego alcanza la igualdad. Por (OriM) en la orientación reflejada, los orígenes de ambos candidatos avanzan hacia la derecha al menos $c KN/2$. Quedan excluidas listas vacías y, si el sitio de la última marca difiere en uno del origen, sigue sobrando margen. Para 2 y 3 basta el cono de Poisson. Prolongando verticalmente hacia cualquiera de los extremos temporales según corresponda, se descartan más de $8N$ avances posibles desde o hacia cada una de las $O(N)$ filas consultadas en duración $N$. La probabilidad de fallo es exponencial.

En ese éxito, para cada $|x|\le N$ vale
$$
 M\le\sup_{|u|\le KN}\{h_x(u)+a_{x+1}(u)\}.
\tag{CruceTemporal}
$$
En efecto se elige un ganador $y$ de $M$ y se concatenan pasado y continuación óptima del punto $(y,0)$. La primera propiedad asegura un avance desde $x$ hacia $x+1$ en una marca a tiempo $u$ de la fila $x+1$. El prefijo antes de la marca vale a lo sumo $h_x(u)$ y el resto, incluyendo esa marca, vale a lo sumo $a_{x+1}(u)$ por la actualización reflejada. No hay marcas simultáneas en esas dos filas. En la comparación opuesta, para $0\le s\le N$ determinista y $y\in I$ se tiene
$$
                        h_y(s)+b_y(s)\le M.
\tag{CruceEspacial}
$$
Se remonta un óptimo directo hasta cero, donde su origen está en $[-L,L]$ por 2, y se acotan el premio de la cola y $b_y(s)$ por el valor de la máscara en ese origen. Se puede usar simultáneamente en todo corte sin marcas por composición, o a tiempos racionales y por continuidad entre marcas de las filas de interés.

Para $0\le j<N$ entero y $|x|\le N$ consideramos el evento de que $h_x(u)+a_{x+1}(u)$ tenga un ganador en $[j,j+1]$ en la ventana $|u-j|\le(K+1)N$. Puede escogerse el tiempo ganador en $(j,j+1)$ sin marcas. En efecto no hay saltos en los extremos deterministas, y en un salto interior el valor de la suma coincide con uno de los dos valores laterales, pues los relojes de las dos filas son disjuntos. Por (CruceTemporal) el valor es al menos $M$, mientras que $a_{x+1}\le b_x$ y (CruceEspacial) dan la cota opuesta. Concatenando un óptimo directo hasta el punto elegido y un óptimo de la máscara que continúa desde él hasta $N$ se obtiene, por 3, un camino en $I$ durante $[0,N]$. En cualquier corte sin marcas el valor de $h+b$ en el sitio que ocupa ese camino es al menos $M$ porque las dos partes del camino son candidatas. Por (CruceEspacial) el sitio pertenece a $W(s)$.

### 4.2. Tiempo ocupado y número de celdas visitadas

Para cada evento exitoso anterior se escoge un camino como el construido. Si no hay éxitos se toma la colección vacía. Consideramos la unión de todas las celdas $(i,j)$ de sitio $i\in I$ y tiempo $(j,j+1)$ en que alguno de los caminos permanece durante un intervalo de duración positiva. Llamamos $V$ a esa unión discreta. Cada evento exitoso aporta su celda a $V$. Cada componente conexa de $V$ para la vecindad horizontal y vertical en la cuadrícula tiene al menos $N$ celdas, pues cada trayectoria sólo avanza una fila por salto, no tiene saltos en tiempos enteros y recorre toda la losa.

Fijamos una constante $\delta\in(0,1/4)$ pequeña. Una celda $(i,j)$ se declara mala si se verifica alguna de estas condiciones.

- Hay una marca de $i$ en el último tramo de longitud $\delta$ del intervalo o una de $i+1$ en el primero de esa longitud.
- Hay en la celda temporal una marca de $i$ y otra de $i+1$ a distancia temporal menor que $\delta$.

Cada celda es mala con probabilidad a lo sumo $4\delta$ por los conteos esperados. A paridad fija del sitio son eventos independientes entre celdas distintas, porque las restricciones de los relojes son disjuntas. En una celda buena visitada por un camino, éste permanece al menos $\delta$ unidades en el sitio durante la celda. Si atraviesa ambos bordes de tiempo es inmediato. Si entra tarde o sale temprano visita el sitio desde una marca de $i$ o hasta una de $i+1$ y las dos condiciones excluyen una duración menor.

Con probabilidad al menos $1-C e^{-c_4 N}$ **todo** conjunto conexo de al menos $N$ celdas en el rectángulo tiene al menos la mitad buenas. Para verlo, para cada tamaño $k$ hay a lo sumo $C N^2\, 4^{2k}$ conjuntos conexos, recorriendo un árbol generador desde una raíz. Si al menos la mitad son malas, hay $k/4$ o más malas de una misma paridad. La probabilidad para el conjunto fijo es a lo sumo $2^{k+1}(4\delta)^{k/4}$. Se elige $\delta$ suficientemente pequeña y se suma en $k\ge N$. Esta estimación es previa a la elección de los caminos.

En el éxito simultáneo, al sumar en las componentes,
$$
                  |V|\le\frac2\delta\int_0^N|W(s)|\,ds .
$$
En cada celda buena basta un solo camino testigo. Se cuentan sitios por tiempo y no multiplicidades de caminos. En el fallo de cualquiera de las pruebas se usa la cota determinista $O(N^2)$ para el número de eventos. La estimación (AnchoGanador) muestra que la suma de las probabilidades de los eventos es $O(N)$. Hay $(2N+1)N$ de ellos, cada uno con la misma probabilidad por traslación de espacio y tiempo, y la ley de las dos corrientes es la de la pregunta en (UnGanadorExacto). Se concluye tomando $N=\lfloor R/(K+1)\rfloor$ y aumentando la constante para $R$ acotado.


## 5. Ganadores con rivales y dos réplicas

Llamemos $H_0(y)=X(y)+B(-y)$ al concurso de dos corrientes de §4 y $M_R=\sup_{|y|\le R}H_0(y)$. Sea $G_R$ el evento de que en $[0,1]$ se alcance ese máximo. Un rival de tolerancia $z\ge0$ es un tiempo $u$ con $H_0(u)\ge M_R-z$. Fijemos $\lambda\in(0,1/20)$ y $k\ge0$ entero fijo. Sea $E_k$ el evento $G_R$ junto con la existencia de $k$ rivales en los dos intervalos
$$
                  \lambda R\le |u|\le R/5
$$
a distancias mutuas de al menos $\lambda R$. El caso $k=0$ es $G_R$. Para dos pruebas con $X$ común y $B_1,B_2$ corrientes independientes entre sí y de $X$, denotamos los eventos por $E_k^{(1)},E_l^{(2)}$. Se cumple
$$
 \boxed{\begin{aligned}
 \mathbb P(E_k)&\le C_{\lambda,k} R^{-1}
                     \big((1+z) R^{-\sigma}\big)^k,\\
 \mathbb P(E_k^{(1)}\cap E_l^{(2)})&\le C_{\lambda,k,l} R^{-1}
                     \big((1+z) R^{-\sigma}\big)^{k+l}.
 \end{aligned}}
\tag{VariosRivales}
$$
Las cotas son uniformes localmente en la pendiente. El coste por rival no tiene factores logarítmicos.

### 5.1. Anticoncentración simultánea con un peso de ganadores

En la versión espacial los perfiles $h,a$ son los de un tiempo determinista de §4 y $b_i=\max(a_i,a_{i+1})$. En un intervalo espacial $I$ finito escribimos $M_I=\max_{i\in I}(h_i+b_i)$ y $W_I$ para la cantidad de ganadores en él. Dados intervalos $I,J_1,\ldots,J_k$ de diámetro total $O(R)$ y separados entre sí por lo menos $\eta R$, con $\eta>0$ fija, se tiene
$$
 \mathbb E\left[W_I\prod_{d=1}^k
       \mathbf1_{\{|M_{J_d}-M_I|\le z\}}\right]
       \le C_{\eta,k}(1+z)^k R^{-k\sigma}.
\tag{PesoConcurso}
$$
En la versión temporal los intervalos son de tiempos y los máximos son de $B(y)+w(y)$ como en §1. Entonces
$$
 \mathbb P\{\forall d:\ |M_{J_d}-M_I|\le z\mid w\}
       \le C_{\eta,k}(1+z)^k R^{-k\sigma}.
\tag{VariosConcursos}
$$
Las constantes pueden depender del múltiplo que acota el diámetro total. No hay restricción de orden relativa de los intervalos. Para el caso espacial agrandamos por un sitio a la derecha las listas de posiciones de $a$ para cubrir el máximo de vecinos.

**Bandas.** En la versión espacial aplicamos [G] (TubM) al reflejado $a$ en sus coordenadas de evolución, con espacio invertido, para los extremos de las listas a tiempo cero. En la temporal se usa el proceso de $B$ y los extremos de los intervalos en la fila de observación. Se traslada el último tiempo a cero. En ambos casos en la coordenada $i+cu$ a antigüedad $u$ la característica de $(y,s)$ tiene centro $y-cs$. Las imágenes de las listas están separadas por al menos $\eta_1 R$, con $\eta_1>0$ uniforme.

Usamos $L_j=2^{-j}R^{1/\xi}$ hasta el último $J$ con $L_J\ge C_* R$, con $C_*>2$ mayor que el doble del diámetro temporal dividido por $R$. Para cada $j$ usamos $k$ bandas de relojes de antigüedad $L_j<u<2L_j$ con $i+cu$ a distancia a lo sumo $\eta_1 R/4$ de la imagen de $J_d$, una por $d$. Son disjuntas y de volumen comparable a $RL_j$. La región $I$ no tiene banda propia. Como en §1 el evento $A_j$ exige para los extremos de todas las listas, incluida $I$, una desviación a lo sumo $(\eta_1R/32)2^{-j/4}$ respecto de sus características en la losa de prueba. Por monotonía todos los destinos de $I$ tienen entonces un óptimo que evita las bandas y los de $J_d$ uno que permanece toda la losa en su propia banda.

Para $j\ge1$ se tiene el testigo $D_j$ de §1 para $A_{j-1}^c\cap A_j$, exterior a la losa y de probabilidad $\le C_{\eta,k,q}2^{-qj(\xi-1/4)}$. Se consultan los dos extremos posibles en $-2L_j$ para cada destino ensayado, con tolerancia la mitad de la diferencia de radios. El mismo mayorante vale para $\mathbb P(A_J^c)$ con $j=J$ por (TubM). Ponemos $D_0$ seguro. En la prueba espacial todos estos testigos y fallos sólo miran el sistema de $a$, independiente de $h$.


**Condicionamiento.** Fijamos los relojes exteriores a la unión de las bandas de índice $j$, los datos de entrada a esa losa y el perfil $h$ en el caso espacial o $w$ en el temporal. Se ancla la altura perturbada antes de la losa. Usamos en $I$ el máximo y el conteo $\bar M_I,\bar W_I$ calculados suprimiendo todas las marcas de las bandas, con peso uno en el caso temporal. Para $J_d$ suprimimos sólo las otras bandas y exigimos permanencia en la propia banda durante su duración. En falta de acceso se toma $-\infty$. Para el máximo con $b$ se despliegan ambas opciones $a_i,a_{i+1}$, exigiendo la restricción al camino de la opción elegida. Los $k$ máximos restringidos son independientes dados los exteriores. En $A_j$ coinciden todas las cantidades con las originales por los óptimos testigo y la monotonía.

Cada máximo restringido pertenece a $[\bar M_I-z,\bar M_I+z]$ con probabilidad condicional a lo sumo $C(1+z)\sqrt{R/L_j}$ por la mezcla y primera intensidad de éxito de §2.2 con $q=2$ y sin el factor de cola. En particular, al agregar sobre el óptimo las marcas nuevas se respetan las restricciones. El aporte de $A_j\cap D_j$ es a lo sumo
$$
 C^k(1+z)^k(R/L_j)^{k/2}\mathbb E[\bar W_I\mathbf1_{D_j}].
$$
En la versión espacial, dado todo el sistema reflejado, la máscara resultante en $I$ es independiente de $h$. Por (AnchoGanador) para una máscara arbitraria, $\mathbb E[\bar W_I\mathbf1_{D_j}]\le v\mathbb P(D_j)$. También se paga el fallo final con $v\mathbb P(A_J^c)$ usando la máscara original. En la temporal basta el peso uno. Se suma por el primer éxito con $q(\xi-1/4)>k/2$ y se usa $2^J\asymp R^{1/\xi-1}$, lo que demuestra (PesoConcurso) y (VariosConcursos).

### 5.2. Pasar los rivales de tiempos a sitios

Cubrimos los intervalos de búsqueda de rivales en $[-R/5,R/5]$ por una malla de paso $\lambda R/100$ restringida a ellos. Basta trabajar con una elección fija de $k$ subintervalos $U_1,\ldots,U_k$ cuyas distancias entre sí y al origen son al menos $9\lambda R/10$. Toda selección de rivales del enunciado cabe en una de las $O_{\lambda,k}(1)$ elecciones. Para cada $U_d$ sea $u_d$ su punto medio.

Repetimos §4 con $N=\lfloor c_{\min}\lambda R/1000\rfloor$, $c_{\min}>0$ cota inferior de $c$ en el compacto, $|x|\le N$ y $0\le j<N$ entero. El evento trasladado a $(x,j)$ pide un ganador en $[j,j+1]$ de la suma $h_x(u)+a_{x+1}(u)$ en $|u-j|\le R$ y un rival en cada $j+U_d$. Para el máximo inicial $M$ de §4 usamos ahora $L=\lfloor cR/2\rfloor$. Usamos además el intervalo central $I=[-10N,10N]\cap\mathbb Z$ y las regiones espaciales
$$
 J_d=\{y\in\mathbb Z:\ |y+c u_d|\le c\lambda R/10\}.
$$
Separamos los roles del centro y de las listas de rivales. Todos estos intervalos están dentro de $[-cR/3,cR/3]$ y separados por al menos $c_{\min}\lambda R/2$ para $R$ grande.

Con fallo de orden $O_D(R^{-D})$ para todo $D$ fijo, valen simultáneamente las siguientes propiedades.

- Para cada $x,j$, $M$ está acotado por el máximo temporal en $|u-j|\le R$. En la prueba de (CruceTemporal) se usan los extremos $\pm 3R/4$ y tolerancia $cR/10$ en (OriM), de modo que los caminos desde el intervalo inicial cubren holgadamente todas las filas ensayadas.
- Vale (CruceEspacial) para $0\le s\le N$ en todos los intervalos $I,J_d$, por el cono de Poisson con margen de al menos $cR/6-1$ en desplazamiento. Los caminos a través de una fila $|x|\le N$ en esa duración quedan dentro de $I$, de nuevo por el cono.
- Para cualquier $u\in j+U_d$ sin marcas y $0\le s\le N$ sin marcas,
$$
 h_x(u)+a_{x+1}(u)\le
                       \max_{y\in J_d}(h_y(s)+b_y(s)).
\tag{RivalEspacial}
$$

Para esta última propiedad si $u>N$ remontamos un óptimo directo desde $(x,u)$ al tiempo $s$. La trasposición permite usar $b_x(u)\ge a_{x+1}(u)$ y trasladar la cola a $b_y(s)$ en su origen $y$. Para los dos extremos del intervalo de $u$ aplicamos (TubM) hasta cero con tolerancia $c\lambda R/100$. Las duraciones son de orden $R$ y el cociente frente a la anchura natural crece como una potencia. Por monotonía se puede usar para todos los tiempos intermedios un camino entre los de los extremos. Sus orígenes a tiempo $s$ están dentro de $J_d$, pues los centros de los extremos son $x-c(u-s)$ y $|x|+c|s-j|\le 2N$.

Si $u<0$ partimos en cambio de la evolución reflejada hacia $(x+1,u)$ y la remontamos en sus coordenadas hasta el tiempo directo $s$. Al leer las marcas en tiempo directo desde la fila $x$, se pueden cobrar como en la prueba de (CruceTemporal), y la prima terminal es a lo sumo $b_y(s)$ en el sitio de la última marca. Ese sitio difiere en a lo sumo uno del origen reflejado. Para los extremos y todos los tiempos intermedios, (TubM) reflejado hasta tiempo directo $N$ y la monotonía dejan esos orígenes dentro de $J_d$ con margen mayor que dos, pues los centros son $x+1+c(s-u)$. Esto excluye también listas vacías. Los dos casos agotan los intervalos por la separación temporal elegida. Sólo se unieron errores de orden arbitrario en una cantidad polinómica de extremos deterministas. Se pueden escoger los tiempos de rival sin marcas por la misma observación de §4 para un ganador, pues los extremos de las celdas son deterministas.


Si ocurre un evento trasladado, el ganador central da como en §4 un camino en $I$ durante toda la losa, que en cada corte sin marcas verifica $h_y(s)+b_y(s)=M=M_I(s)$. En particular el máximo temporal es $M$. Además por (RivalEspacial) y (CruceEspacial) se tiene $M-z\le M_{J_d}(s)\le M$ en todos los cortes para cada $d$. Al aplicar el conteo de celdas de §4.2 a la unión de esos caminos, el número de eventos trasladados es a lo sumo
$$
 \frac2\delta\int_0^N W_I(s)
          \prod_{d=1}^k\mathbf1_{\{|M_{J_d}(s)-M_I(s)|\le z\}}\,ds
$$
fuera de los errores indicados y de la excepción exponencial del conteo de conjuntos conexos. Por (PesoConcurso) la esperanza del mayorante es a lo sumo $C N(1+z)^k R^{-k\sigma}$. Las excepciones se controlan usando el número total $(2N+1)N$ y tomando $D$ grande. Por traslación espacial y temporal y la unión finita en las listas $U_d$ queda la primera desigualdad de (VariosRivales).

Para la segunda, dada $X$, se aplica (VariosConcursos) a la segunda prueba con prima $w(y)=X(-y)$ y los intervalos reflejados de $[0,1]$ y $U_d$. Se amplía el evento pidiendo sólo que los máximos en las partes estén a distancia a lo sumo $z$ del de $[0,1]$. Después de la unión en las listas queda una cota uniforme $C_{\lambda,l}(1+z)^l R^{-l\sigma}$. La segunda prueba es independiente de la primera dada $X$, lo que permite multiplicar por la primera desigualdad y concluye la prueba.

### 5.3. Qué parte de (DosCorrientes) queda

Para $p>2$ disponible se tiene $\sigma>1/6$. Por tanto, para tolerancia $z$ fija, la parte de (DosCorrientes) en que se pueden elegir **al menos tres rivales en total** con la separación interna declarada en cada réplica es $O(R^{-1-3\sigma})=o(R^{-3/2})$. Se permite incluso $z=R^\omega$ con $0<\omega<\sigma-1/6$. No se exige que los rivales de réplicas distintas estén separados entre sí. Si se piden dos en total, el exponente de la cota a $z$ fijo es $1+2\sigma=2p/(p+1)$. Para un solo rival es $1+\sigma$.

La primera desigualdad para $k=0$ demuestra el orden $O(R^{-1})$ para una sola prueba, incluyendo empates. No se ha acotado por $O(R^{-3/2})$ la probabilidad de coincidencia cuando hay a lo sumo dos rivales separados en total. En particular las estimaciones no excluyen que la coincidencia provenga de dos máximos aislados en esas escalas. La anticoncentración de la diferencia entre máximos restringe los concursos de valores próximos y deja abierto el coste de la coincidencia de posiciones sin ese requisito.

