# 148 · Escalas de desviación sin fijar la curvatura

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta. Ley ordinaria de los Poisson independientes unitarios, con retornos a los mismos relojes. Usamos 001 v2 §1, 002 v2 §4, 088 v1 §6 y 091 v1 §§1–4. Para la entrada aleatoria usamos 142 v1 §1. Adaptamos 124 v1 §§1–4 y la propuesta (G8)–(G9) en la adenda del 15 a prueba_kpz/fuentes/ganancia.md. Esta nota no usa (795) ni las leyes límite.

## 1. La región de control

Fijemos un compacto interior de precios, $q$ en él, $c=v'(q)$ y $B_s=\sigma_s(q)$, $L_s=B_s^2$ de (620) y (654). Para $m\ge1$, $m\le d_*T$, ponemos
$$
       u=T/m,\qquad b=B_u,\qquad M=mb,\qquad W=m b^2 .
$$
Entonces $W/T=U(q,1/b)$, que se hace uniformemente pequeño al reducir $d_*$. Para una ruta de $i$ a $j$ en $[s,t]$ con premio $Q$, sea $\xi(i,s)=i-cs$, $D$ el diámetro de $\xi$ en la ruta y $Z=Q+q(j-i)-(t-s)v(q)$. Indicamos por $Z^*$ el máximo, conservando $-\infty$ sin acceso. Se permiten ambas caras de las marcas, cobrando cada marca a lo sumo una vez según los cortes. Fijemos $A\ge1$, $0<\delta<1$ y ancla transversal $a$ determinista.

Con fallo de probabilidad $\le C e^{-d m}$ se tiene simultáneamente en una losa de duración $T$ lo siguiente.

* Para toda ruta en un subintervalo con una punta en $|\xi-a|\le AW$,
$$
                  Z/M+k D/W\le C .
 \tag{1073}
$$
* Para todas las parejas de puntas en la misma ventana con duración $\ge\delta T$ hay acceso y
$$
                |Z^*|\le CM,\qquad
     D\le C(1+H)W\quad\text{si } Z\ge Z^*-HM,\quad H\ge0 .
 \tag{1074}
$$

Aquí y en lo que sigue las constantes son uniformes en el precio, $T$ grande y $d_*>0$ pequeño según los datos. La anchura $W$ frente a $L_T$ crece al menos en razón $d m^{1-2\Theta}$ por (654). Por ello no bastaría un control de puntas en un compacto fijo en unidades $L_T$. Basta probar las afirmaciones para $m$ entero, pues al redondear hacia abajo $M,W$ se conservan a factores constantes. La afirmación de diámetro se deduce restando las de premios.

## 2. Itinerarios de celdas

En una losa de $n$ bloques de duración $s$ fija suficientemente grande, con una de las puntas en una de $J$ celdas prescritas de longitud $L_s$ para la coordenada $\xi$ y la otra enteramente libre,
$$
   \mathbb P\{\text{existe ruta con } Z/B_s+kD/L_s\ge y\}
                             \le C J n^2 e^{C n-d y}.
 \tag{1075}
$$
Las épocas de ambas puntas son libres. En efecto para cada par de celdas de índices $i,j$ de la partición espacial en un bloque, el supremo de $Z/B_s+kD/L_s$ entre ellas tiene momento exponencial de parámetro $d>0$ a lo sumo $C e^{-c_1|j-i|}$. Basta tomar $2k$ a lo sumo el coeficiente de diámetro de (656) y usar $D/L_s\ge |i-j|-1$. Se admiten intervalos cerrados cubriéndolos con dos celdas.

Al cortar en los extremos de bloque, fechas deterministas sin marcas, se suman los techos por la subaditividad del diámetro. Para cada itinerario de celdas se multiplican los momentos por la independencia de los bloques. Hay a lo sumo $n^2$ intervalos de bloques y cada suma de índices desde la punta libre cuesta una constante. Markov prueba (1075), en cualquiera de las dos orientaciones. La medibilidad se obtiene como en 091 §3, por conos y listas finitas desde las puntas en la ventana, permitiendo ambas caras. Con $s=u$, $n=m$, $J\le C_A m$, $y=C'm$ y $C'$ grande obtenemos (1073).

## 3. Déficit en una caja

Fijemos $A'\ge1$. Para duración nominal $l$ grande y anclas $t_0,a_0$, una caja completa pide fechas a distancias $\le\epsilon l$ de $t_0,t_0+l$, respectivamente, y ambas posiciones en $|\xi-a_0|\le A'L_l$. El número $\epsilon>0$ se fijará pequeño. En esa caja sea
$$
           Y_l=\sup\big((t-s)v(q)-q(j-i)-H^+_{s,t}(i,j)\big)^+ .
$$
Se tiene $Y_l\le C l$ y la probabilidad de algún fallo de acceso es $\le C e^{-d l}$. En efecto para todos los pares de filas posibles, en número polinómico en $l$, basta conectar en el intervalo común de duración $(1-2\epsilon)l$ y esperar en ambas puntas. Elegimos $\epsilon$ pequeño según el margen respecto de $|c|=1$ y usamos $L_l=o(l)$ y (10). Por (657) a toda potencia y el techo determinista,
$$
                     \|Y_l/B_l\|_p\le C_p .
$$
Se integra el fallo hasta $\rho=1/l$ y se usa el techo determinista en la parte restante.


Probamos para algún $\lambda>0$ que
$$
                        \mathbb E e^{\lambda Y_l/B_l}\le2 .
 \tag{1076}
$$
Elegimos $N$ entero grande. Por (654), para $l/(2N)\le l'\le 2l/N$ y $l$ suficientemente grande,
$$
                B_{l'}\le\gamma B_l,\qquad
                 L_{l'}\ge(8/N)L_l,\qquad \gamma<1 .
$$
Aquí se usa $\theta>0$ y $2\Theta<1$. Reducimos $\epsilon$ a menos de $1/(4N)$. En los $N-1$ cortes interiores prefijados de la división en $N$ partes iguales, asignamos a cada consulta las filas más próximas a las interpolaciones lineales de las dos posiciones transversales por el índice de corte. Los desplazamientos transversales en cada pieza son de módulo $\le 2A'L_l/N+1$. Cada par de puntas de pieza se incluye en alguna de una cantidad fija de cajas hijas con longitudes nominales en el intervalo indicado. Para las piezas interiores usamos $l'=l/N$. Para la primera y la última cubrimos la banda de fecha variable por centros a paso $\le\epsilon l/(2N)$ dentro de la banda, conservando el primer o último corte interior y usando como $l'$ la distancia al centro elegido. Para las posiciones basta una malla de centros a paso $A'L_l/N$ en el intervalo inicial ampliado en una unidad a cada lado. Por la holgura en $L_{l'}$, el centro más próximo al promedio de las dos posiciones sirve.


Restringimos cada hija en las fechas de corte que la delimitan. Los $N$ máximos $Y^{(j)}$ de los déficits restringidos en cada pieza son independientes, pues el conjunto que se maximiza en cada una es determinista y sólo usa sus marcas. Los momentos marginales se comparan con las cajas completas, que pueden solaparse. Si (1076) vale en las duraciones menores, para $X=Y^{(j)}/B_l$ se tiene $\mathbb E e^{\lambda X/\gamma}\le C$ sumando las cotas de las hijas, y $\|X\|_{1/(1-\gamma)}\le C$. Así
$$
              \mathbb E e^{\lambda X}
        \le 1+\lambda \mathbb E(Xe^{\lambda X})\le1+C'\lambda .
$$
Salvo fallo de acceso en las hijas se tiene $Y_l\le\sum_j Y^{(j)}$ por concatenación. Sin condicionar, el momento buscado es por tanto a lo sumo
$$
             (1+C'\lambda)^N+C\exp(-d'l+C\lambda l/B_l).
$$
Tomamos un umbral grande y luego $\lambda$ pequeño, para que la suma sea $\le2$ y que valga (1076) directamente en las duraciones iniciales acotadas, por el techo determinista. El descenso en duraciones termina en un número finito de pasos. Esto prueba (1076) sin exigir que las escalas se contraigan por un factor conocido en la bisección.


## 4. Malla de centros e interpolación

Para (1074) cubrimos las consultas por $O_{A,\delta}(m^4)$ parejas de cajas de puntas. Sus fechas nominales distan $l\in[\delta T/2,2T]$, con tolerancia $\epsilon\delta u/4$ en cada una. Sus anclas transversales $a_1,a_2$ distan $\le (2A+2)W$, con tolerancia $b^2$ en cada una. Basta una malla con esos pasos. Sea $n$ la mayor potencia de dos $\le m$ y $h=l/n$, de modo que
$$
           \delta u/2\le h\le4u,\qquad B_h\asymp_\delta b .
$$
Interpolamos linealmente **las anclas** entre $a_1,a_2$ en las $n+1$ fechas nominales, sin mirar las puntas reales de la consulta. Cada caja de los extremos de una de las $n$ piezas está contenida en una caja completa de §3 con $A'$ fijo suficientemente grande según $A,\delta$. En efecto la diferencia de anclas por paso es $\le(4A+4)b^2$ y la tolerancia temporal es $\le\epsilon h$. Para esta elección fijamos (1076) y reducimos $d_*$ de modo que $h$ supere el umbral.

Agrupamos las piezas en un árbol binario. En cada nodo de duración nominal $r=2^j h$ conservamos sólo las dos anclas extremas interpoladas y las tolerancias originales, restringiendo a la fecha exacta toda punta interior a la división inicial en $n$ piezas. Para todas esas consultas el fallo de acceso cuesta $\le C e^{-d_1r}$. En efecto el desplazamiento transversal tiene módulo $\le C_{A,\delta} r b^2/u$ y $b^2/u$ es uniformemente pequeño. Sirve el argumento del intervalo común de §3, tras la elección de $\epsilon$ y de $d_*$. El déficit con piso de cualquier nodo es $\le C r$.


Al pasar a las hijas se usa en el corte la fila más próxima al ancla correspondiente, que cae en la tolerancia. Sea $F_j$ el máximo en el nivel del momento exponencial del supremo de déficits con piso de un nodo, al mismo parámetro $\lambda/B_h$ en todos los niveles. Tenemos $F_0\le2$. Las dos hijas son independientes. Sin condicionar y usando el coste de acceso en las hijas se obtiene
$$
            F_j\le F_{j-1}^2+C\exp(-d_1 r/2+C\lambda r/B_h)
                                   \le C' F_{j-1}^2 .
 \tag{1077}
$$
Se puede disminuir $\lambda$. Por iteración, el momento en la raíz es $\le e^{C'' n}$. El fallo de un piso $-C M$ sin truncación cuesta entonces $\le C'e^{-d m}$ por Markov y la cota de acceso de la raíz, absorbiendo la cantidad de cajas en el umbral. Esto termina (1074). La cuenta usa la probabilidad de un fallo en una hija para pagar el coste del padre. Una unión de los sucesos de fallo de acceso en las $n$ hojas podría costar mucho más que $e^{-dm}$.

## 5. Partida libre

Supongamos que la losa comienza a tiempo cero y el perfil $f$ independiente de ella es la recta de precio $q$ a edad determinista arbitraria o el equilibrio minimizante. Sean $i_0$ el entero más cercano a $a$, $S_i=f_i-f_{i_0}+q(i-i_0)$. Por (1024), para cualquier constante $\alpha>0$ y $C_\alpha$ suficientemente grande,
$$
           |S_i|\le C_\alpha M+\alpha |i-i_0|/b\qquad(i\in\mathbb Z)
 \tag{1078}
$$
salvo fallo de probabilidad $\le C e^{-d m}$. En el radio $W$ y los radios $2^jW$ basta tomar como umbrales $C_\alpha M$ y $\alpha 2^{j-1} M$ para $j\ge1$, pues $M^2/W=m$ y $M\ge m$. Se suman los fallos.

Para toda llegada en la ventana con $t\ge\delta T$ el máximo de $S_i+Z$ está entre $-CM$ y $CM$ y las rutas a distancia de premio $\le HM$ tienen $D\le C(1+H)W$, con el mismo tipo de fallo. Basta (1074) desde $i_0$ y (1073) con $\alpha=k/2$ en (1078), ampliando $A$ en uno y usando $|i-i_0|\le D+AW+1$. La estimación es simultánea en las llegadas para una sola entrada, con la edad y el precio fijos, y se conserva para una familia de cardinal acotado de entradas sin exigir independencia entre ellas.

