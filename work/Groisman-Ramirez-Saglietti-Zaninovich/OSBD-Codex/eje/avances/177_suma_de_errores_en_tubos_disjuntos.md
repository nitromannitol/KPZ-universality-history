# Suma de errores en bandas de filas y direcciones separadas

**13 de diciembre de 2026.** En una banda a distancia de su orden de altura desde el origen, una desviación de tamaño $u$ en sus propias unidades cuesta probabilidad exponencial en $u^{3/2}$. El número de direcciones a las que puede afectar un tubo de radio $\sqrt u$, multiplicado por la desviación en unidades globales, tiene ese mismo orden. Lo usamos para estimar una suma de errores sin separar las colas en niveles con pérdidas crecientes.

## 1. Bandas, parámetros y error local

Conservamos $n,K,\ell,\ell_k,w_k,s_k,\Lambda$ de [170, §1], con $0<a<b<1$. Numeramos $r=1$ la primera fila desde un origen común determinista y medimos los tiempos desde ese origen. Tomemos un conjunto $\mathcal J$ de $J$ índices enteros $k$ de $[K,2K]$ mutuamente separados por al menos $K^{2/3}$. Se suponen deterministas tanto los índices como los parámetros de la construcción.

Sea $M$ la mayor potencia de dos $\le K/4$, así $K/8<M\le K/4$. En la dirección $k$ consideremos la siguiente lista de bandas de filas, con etiqueta de tamaño $d$.
 
* La banda exterior $(M,k]$ tiene $d=1$.
* Para $m=M/2,M/4,\ldots,q$ la banda $(m,2m]$ tiene $d=m/K$.

Aquí $q$ es una potencia de dos en $[K^{1/2}, M/2]$. Las bandas de igual etiqueta, al variar $k$, se encuentran dentro de un mismo conjunto de filas disjunto de los de las demás etiquetas. Para cada banda $(p,p+h]$ de la lista se tiene $p\asymp h\asymp dK$. Usamos [176] con $m$ de esa nota igual a $h$, pendiente $\lambda=\ell_k$ y origen físico trasladado al nivel $p$ y tiempo $p\ell_k$. Se utiliza un apoyo determinista $b_{\ell_k}$ común a todas las bandas de $k$.

Fijemos $0<\varepsilon<1$ para [176] y tomemos los niveles diádicos desde $1$ hasta $U$, la primera potencia de dos $\ge B_1\Lambda^{2/3}$, con $B_1$ fijo. Esta elección se admite porque $\log(2+h)\asymp\Lambda$ y $h\le\ell_k^\nu$ para cierto grado fijo. Sean
$$
      P_{k,d}=\max\big(\{1\}\cup
             \{u\text{ de la lista}:\mathcal G_{k,d}(u)
                                                \text{ falla}\}\big),
       \qquad
      W_k(D)=\sum_{d\le D}d^{1/3}P_{k,d},\quad 0<D\le1 .
$$
Se incluyen en estas sumas sólo etiquetas presentes. Para $B_1$ dado existen constantes $c,C>0$ independientes de $n,\mathcal J,q,D$ tales que, para todo $t>0$,
$$
   \Pr\left\{\sum_{k\in\mathcal J} W_k(D)>
         C J D^{1/3}(1+|\log D|)^{2/3}+t\right\}
                               \le e^{-c t}.                       \tag{1}
$$
Las constantes pueden depender también de $a,b,\varepsilon$. Además, para cualquier $A>0$ podemos fijar $B_1$ suficientemente grande según $A,a,b,\varepsilon$ para que
$$
             \Pr\{\text{falla algún }\mathcal G_{k,d}(U)\}
                                          =O_A(n^{-A}) .           \tag{2}
$$
En (2) se admiten también todos los orígenes en una ventana de grado fijo, con dependencia adicional de ese grado. La elección de $B_1$ se realiza **antes** de fijar las constantes de (1).

## 2. Selección en una sola banda

Ordenemos $\mathcal J$ crecientemente y escribamos $k_i$ para el índice de rango $i$. El evento de [176] a nivel $u$ sólo mira, en las filas de la banda, el intervalo
$$
               |t-r\ell_{k_i}|\le C\ell(dK)^{2/3}\sqrt u
$$
en cada fila $r$, usando ahora $t$ para el tiempo físico. Para $i,i'$ distintos en una fila común la distancia entre centros es al menos
$$
                  c dK\,\ell\, |i-i'| K^{-1/3}
$$
por la separación en $k$ y $r\ge c dK$. Por tanto los dos tubos son disjuntos si lo son los intervalos en la recta de rangos
$$
     [i-R_d(u),i+R_d(u)],\qquad
       R_d(u)=C_1 d^{-1/3}\sqrt u,
$$
y el correspondiente a $i',u'$, tomando $C_1$ suficientemente grande. Una lista determinista de fallos en intervalos disjuntos tiene probabilidad a lo sumo el producto de las cotas de [176, (3)].

En esta banda pongamos
$$
          v_d=C_2(1+|\log d|)^{2/3},\qquad
          T_d=\sum_i d^{1/3}P_{k_i,d}
                                  \mathbf1_{\{P_{k_i,d}>v_d\}} .
$$
Haremos grande la constante $C_2\ge1$. Para cada término que contribuye consideramos el intervalo de radio $R_d(u)$ en $i$ para $u=P_{k_i,d}$. Éste corresponde a un fallo en ese nivel. Por orden decreciente de $u$, con desempate fijo, elegimos cada intervalo que no intersecta a los ya elegidos. Cada centro descartado está a distancia $\le2R_d(u)$ de algún centro elegido en un nivel $u$ al menos tan grande como el descartado. Se le asigna a uno de ellos. El número de centros así asignados a una elección, incluyéndola, es a lo sumo $C_3 d^{-1/3}\sqrt u$, contando los enteros en el intervalo agrandado. Por tanto, para la lista $\mathcal B$ elegida,
$$
                         T_d\le C_3\sum_{(i,u)\in\mathcal B}u^{3/2}.
                                                                    \tag{3}
$$

Por [176, (3)] haciendo grande $C_2$ cada fallo involucrado tiene probabilidad $\le e^{-c_2 u^{3/2}}$. La lista se escogió viendo los relojes. Se suma sobre todas las listas deterministas disjuntas, incluida la vacía, usando como condición necesaria los fallos de todos sus miembros. Para $\rho=c_2/(2C_3)$ esto da
$$
 \begin{split}
       \mathbb E e^{\rho T_d}
            &\le\sum_{\mathcal B\text{ disjunta}}
                      \prod_{(i,u)\in\mathcal B}e^{-c_2 u^{3/2}/2}\\
            &\le \prod_i\left(1+
                         \sum_{u>v_d} e^{-c_2 u^{3/2}/2}\right)
                \le \exp(C_4 J d).
 \end{split}                                                       \tag{4}
$$
Para la segunda desigualdad se suprimió la restricción de disjunción **después** de aplicar independencia, manteniendo a lo sumo una elección por índice. La suma en $u$ es diádica. Se hace $\le C_4 d$ al elegir $C_2$ suficientemente grande, independientemente del último nivel $U$.

Los $T_d$ son independientes entre etiquetas por las filas. Se multiplican (4) y se aplica Markov. Como $\sum_{d\le D}d\le C D$ y
$$
        \sum_{d\le D} d^{1/3}v_d
                         \le C D^{1/3}(1+|\log D|)^{2/3}
$$
por progresión geométrica, al añadir las contribuciones por debajo del umbral resulta (1). No aparece un factor igual al número de escalas en el exponente de la cola.

## 3. Acierto simultáneo en el último nivel

No basta en (2) aumentar $B_1$ en la cota de [176, (3)], porque su constante exponencial también puede cambiar. Para obtener (4) de [176] en el nivel $U$ usamos en cambio [167, (1)] con grado y exponente de fallo grandes según $a,b,A$ y la ventana. Las bandas de los dos enlaces exteriores se incluyen en una ventana de grado fijo. En cada una de las consultas de [176, (4)] el número de filas es $h'=h(t-s)+O(1)$, donde $s,t$ son los tiempos reescalados de aquella fórmula. Se cumple $1\le t-s\le3$ y con $\theta$ la pendiente efectiva,
$$
           \theta=\ell_k+
                  \frac{2\ell_k h^{2/3}(y'-x')}{h'},
                    \qquad
      |\theta/\ell_k-1|=O(\sqrt U h^{-1/3})=o(1).
$$
El residuo al centrar en la forma a esa pendiente se acota, en unidades $s_h(\ell_k)$, por $C_A\Lambda^{2/3}$ simultáneamente, con constante independiente de $B_1$. Se ha fijado de antemano un rango holgado de pendientes y el umbral de $n$ puede depender de $B_1$.

Para pasar al centro de la tangente, por [64, (2)] con exponente de precisión mayor que $\nu+1$, el término a restar en las mismas unidades es
$$
     \frac{4h(y'-x')^2}{h'(1+\sqrt{\theta/\ell_k})^2}+o(1)
                        =\frac{(y'-x')^2}{t-s}+o(1).
$$
El error en la primera igualdad asintótica procede de una potencia negativa de $\ell_k$ por $O(1+U)$, y en la segunda se usa $U^{3/2}h^{-1/3}+U/h=o(1)$. Así se tiene [176, (4)] en ese nivel con error $\varepsilon U$ con sólo elegir $B_1>2C_A/\varepsilon$ y $n$ grande. Por [176, §3] esto basta para todos los eventos de (2). Los cálculos son uniformes en las puntas, sin condicionar en las consultas realizadas.
