# Revisión independiente de [244] · Igualdades en las ventanas auxiliares

**14 de diciembre de 2026. Dictamen favorable para (1) y (2).** Revisé [244](244_igualdades_del_libre_en_las_ventanas_auxiliares.md), SHA-256 6a2dd357460bff13. No encontré una implicación inválida. Los extremos de la malla, incluidos el primer y el último intervalo, admiten los mismos argumentos con las convenciones detalladas abajo.

Uso [243, §§1 y 3](243_dos_perfiles_geometricos_en_el_libre.md), versión 136a7227baa848b6, como lema de revisión separada. Se necesitan existencia de máximos libres, composición, ley producto de los gradientes de cada signo a tiempo determinista, independencia de los relojes posteriores y la ley conjunta de un gradiente de cada signo en (2) de esa nota. No hace falta la renovación bilateral. El resultado de [244] es simultáneo bajo la ley ordinaria de las entradas auxiliares y sus relojes para las ventanas deterministas indicadas. Por sí solo no identifica la ley de una discrepancia del equilibrio de OSBD.

## 1. Todos los orígenes y los errores de altura

Para cada signo el precio relativo a $f(j)$ es $f(j-d)-f(j)+L_{d+1}(T)$, con ambas columnas extremas contadas. En [113, (1)], $X_1=L_{d+1}+d$. Al restar $d$ al borde queda $T+2\sqrt{T(d+1)}+1$. La unidad adicional cabe en la escala $\sqrt T(d+1)^{-1/6}\ge1$ cuando $T\ge d+1$. Las dos colas dan momentos de todo orden fijo.

El centro de [244, §2] es
$$
 T+T/A+A-A(\sqrt{d+1}-\sqrt{d_0})^2 .
$$
En $d_*$ se pierde $O(M/K)$ porque $|d_*+1-d_0|\le3/2$. Para $d\in[K/2,2K]$ y $u=|d-d_*|\ge D$ queda una pérdida neta $\ge cMu^2/K$. Se compara con $M\sqrt u$ para la diferencia de entradas centrada y con $MK^{1/3}$ para cada uno de los dos precios del libre. La primera escala resulta de expandir el momento $2q$ de la suma de $u$ geométricas centradas de un mismo perfil. Sobreviven a lo sumo $q$ índices distintos y el momento de cada término es $O_q(M^{2q})$. Los dos cocientes son al menos $c m^{3\beta/2}$ y $c m^{2\beta}$. Markov y la unión, incluyendo empates con el precio en $d_*$, cuestan $O_q(mK m^{-3q\beta})$.

Fuera de ese rango de $d$ la pérdida es $\ge cM(K+d)$ por $d_0/K\to1$. Si $d+1>T$, el libre aumentado hasta duración $d+1$ tiene centro con entrada $3(d+1)-Ad$ y mantiene esa separación para $M$ grande. Sólo interesa la cota superior de ese competidor. En ambos casos todas las escalas de error quedan bajo $CM\sqrt{K+d}$. La suma exterior cuesta $O_q(m\sum_{d\ge0}(K+d)^{-q})=O_q(mK^{1-q})$ para $q>1$. Se elige $q$ según $p,\beta$, sin hipótesis de independencia entre competidores. Queda $|j-d+d_0|\le 2m+D+1\le m^{1+\beta}$ eventualmente para cada $\beta>0$ fijo. Ambas ventanas enteras y todos los destinos están en $\Lambda$.

### Reparación de las visitas

La malla de paso $L/4$ requiere $O(K(1+T/L))$ pruebas con costo individual $O(e^{-cL})$. Todo intervalo de longitud $L$ contiene una celda completa interior y toca un número acotado de celdas, incluido en su caso el resto final para la cota superior. Se controlan así también los intervalos elegidos por la trayectoria. Para cada cadena libre se pueden poner tiempos de paso no decrecientes entre cobros consecutivos, incluso varios iguales al omitir columnas.

Con $(d+1)L<T$ se tiene $r_1\ge L$, $r_{k+1}-r_k\ge L$ y $r_d+L\le T$. Las marcas elegidas en los intervalos semiabiertos están en orden estricto, incluso para $s_k=0,T$ o pasos simultáneos. Cada borde se desplaza a lo sumo $(d+2)L$. Los dos bordes de una permanencia barren en total a lo sumo $C(d+1)L$ marcas de esa columna por la cota uniforme, contando también las puntas. Para $d=0$ basta quedarse. La pérdida total es $O((K+1)^2\log^2 M)=o(E)$. La inducción por marcas de [59, §2] vale con alturas iniciales finitas arbitrarias en la ventana y $-\infty$ fuera. La nueva cadena cobra cada avance en la columna de llegada. En el otro sentido toda cadena restringida de OSBD es libre desde su mismo origen. Esto da acceso y (1).

## 2. Exclusión de dos avances

Un óptimo aquí maximiza en toda la recta. Que su trayectoria quede en $\Lambda$ permite usar el evento de oscilaciones en esas columnas. El competidor puede usar cualquier origen del libre. En cada nodo se toma una columna compatible con la trayectoria no decreciente. Si se quieren contar además los pasos gratuitos exactamente en los bordes de un intervalo cerrado, se usa la lectura anterior a los del borde izquierdo y posterior a los del derecho. Los nodos deterministas carecen de marcas casi seguramente. Esto permite también fijar el origen en cero temporal y el destino en $T$.

Doob a orden $2k$ y el momento centrado del Poisson dan, sumando los dos horizontes, fallo $O_k(KJ B^{-2k})$ de las oscilaciones. Es menor que cualquier potencia inversa prescrita al elegir $k$ grande. Las subpermanencias pueden elegirse después de ver los relojes porque su error se controla por dos valores de la misma cuenta compensada.

Si la trayectoria parte de $i$ en $t$ y alcanza $i+2$ a tiempo $\sigma\le t+h$, el prefijo hasta allí vale a lo sumo
$$
 F_i(t)+(\sigma-t)+CB\sqrt h .
$$
Al permanecer en $i+2$ desde $t$ se consigue al menos $F_{i+2}(t)+(\sigma-t)-CB\sqrt h$ y se puede copiar el sufijo. Se corta antes del primer cobro en la columna alcanzada. Si un paso se ubica en el último cobro de la columna anterior, incluir ese extremo cuesta a lo sumo una unidad, absorbida en el error. Esto prueba (3) aun para pasos instantáneos. El mismo razonamiento hasta $i+3$ da una cota sobre $F_{i+3}(t)-F_i(t)$, suficiente para (4) por monotonía.

Si $t+H\le T$ y falta ese tercer paso hasta $t+H$, la trayectoria está en $i+2$ entre $t+h$ y $t+H$. Para cada $v$ de ese tramo, la optimalidad exige
$$
 F_{i+1}(t)+h-CB\sqrt h+P_{i+1}(t+h,v)
 \le F_i(t)+h+CB\sqrt h+P_{i+2}(t+h,v).
$$
En efecto, a la izquierda se llega a $i+2$ por un paso gratuito en $v$ antes de copiar el sufijo. Bastan tiempos racionales y extremos deterministas. Como $F_{i+1}(t)\ge F_i(t)$, sale (5) con el signo impreso. Condicional al número total de marcas en las dos columnas en $[t+h,t+H)$, la diferencia recorre un paseo simple simétrico. Por reflexión en $\lfloor x\rfloor+1$ la probabilidad de máximo $\le x$ a $s$ pasos es a lo sumo $C(1+x)/\sqrt{s+1}$. Con $H-h\asymp H$ y la cola inferior del Poisson, el costo de (5) es $O(B\sqrt{h/H})$.

En cada signo (3) exige dos huecos independientes pequeños y (4) exige un tercero. En la otra alternativa (5) sólo usa relojes futuros respecto de $t$. Se multiplican las cotas de estos sucesos necesarios en ley ordinaria. Condicionar en la trayectoria ganadora o en las oscilaciones podría invalidar el producto. Los testigos dependen de $i,t$ y del signo, sin índice de destino. En los $O(H/h)$ últimos intervalos se cobra sólo (3). Con $h\asymp M^{7/4}$, ambos cocientes $\sqrt H/M$ y $\sqrt{h/H}$ son de orden $M^{-1/16}$. Los exponentes de la unión son a lo sumo
$$
 \frac1{1000}+\frac2{256}-\frac18=-\frac{1859}{16000},
 \qquad
 \frac2{1000}+\frac3{256}-\frac1{16}=-\frac{1561}{32000}.
$$
Ambos son estrictamente menores que $-1/25$.

## 3. Columna común y ceros exactos

En un nodo interior fijo la composición de [243, §3] da el precio forzado $F_i(t)+L_{t,T}(i,j)$. Aquí $L_{t,T}$ es el máximo número de cobros de una cadena libre entre esas columnas. Dadas las dos continuaciones, la diferencia de prefijos para $i<i'$ tiene, salvo signo, ley de suma de geométricas de un mismo perfil. Su mayor átomo es $\le C/M$. El riesgo de distancia $\le2E$ entre los dos precios es $O((1+E)/M)$. Hay $O(JmK^2)$ pruebas en total, de costo conjunto $O(M^{-323/500})$ o menor. Esta unión se realiza antes de elegir el nodo de encuentro.

Para una columna usada por un óptimo de OSBD, el precio forzado libre está entre la altura de ese óptimo y el máximo libre. Por (1), todos los precios así usados y los de los óptimos libres están a distancia mutua $\le E$. La separación en la malla obliga a una única columna para cada signo, destino y nodo interior, aunque haya múltiples trayectorias.

Las ventanas están estrictamente ordenadas porque $2\gamma K=m^{1+2\beta}/\sqrt2\gg m^{1+\beta}$. Para el par de destinos $j,j-1$ la diferencia de posiciones del signo $+$ menos el $-$ comienza negativa y termina en uno. Sus pasos en la malla tienen módulo a lo sumo uno. Por ello hay coincidencia en un nodo estrictamente interior, incluso si el último cambio ocurre en el último intervalo. El intercambio en OSBD mantiene las entradas de cada signo y da $\omega_j^*\ge0$.

Cuando $\xi_j=0$, el intercambio libre conserva la suma exacta de los dos máximos para los destinos invertidos. Cada nueva cadena alcanza su propio máximo porque ambos déficits son no negativos y suman cero. La columna común se transfiere para esos otros dos problemas de OSBD en el mismo nodo. Intercambiar allí da $\omega_j^*\le0$. Para el sentido restante, (1) da la cota $4E$ de (2) y [243, (2)] da
$$
 \Pr(0<\xi_j\le4E)\le p_*\,\frac{\lfloor4E\rfloor}{1+b}\le CE/M .
$$
La unión cuesta $O(mE/M)=O(M^{-1349/1500})$. Los destinos $0$ y $2m$ están incluidos en las pruebas de alturas y de columnas, como se requiere para los dos gradientes extremos. Sumando los fallos queda exactamente el alcance de [244, §1].
