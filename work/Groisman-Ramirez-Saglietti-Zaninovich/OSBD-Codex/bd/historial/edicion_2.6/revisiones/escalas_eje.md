# Escalas por secantes y por niveles de coste en BD bilateral

Propuestas de transferencia para C. Actualización local de Santiago, 2026-12-15 00:50:47 -0300. Demostraciones candidatas sujetas a revisión independiente. Ninguna estimación de las otras líneas se usa como teorema para BD.

## Convenciones y mapa de la comparación

Usamos los relojes ordinarios de tasa uno en la recta, sin refrescarlos en retornos, y la adhesión lateral clásica de 001 v2. El premio de una permanencia propia es uno y el de entrar en una marca vecina es cero. $H_{a,b}(i,j)$ es el máximo entre extremos prescritos, $-\infty$ si falta acceso. El piso cero de $H^+$ se aplica al leer. Escribimos $W_t(r;y)=\max_i[H_{0,t}(i,y)+r(y-i)]$, con entrada $-ri$, y para una ruta $\pi$ de duración $\tau$ y desplazamiento con signo $\Delta$ ponemos
$$
                 Z_r(\pi)=H(\pi)+r\Delta-v(r)\tau .
$$
En particular la lectura del plano de la consigna es $W_T(0;0)$. Se usan la dualidad y las cotas de acceso de 002 v2, la diferenciabilidad interior de $g$ de 003b v2, el equilibrio de 007 v2 con los momentos de 010 v2 y la identidad del potencial de 016 v1 §2. El precio de una dirección es $R(c)=-g'(c)$. El precio $r$ recorre un compacto de $(-r_*,r_*)$, con margen para ampliar, y $c$ puede ser **cualquier** elemento de $\partial v(r)$. Distinguimos la medida $\lambda=d v'_+$, en precios, de $dR$, en direcciones. Las constantes son uniformes en esos compactos salvo mención expresa.

El perfil estacionario de gradientes $\nu^r$ se ancla en $h_0(0)=0$ y es independiente de los relojes futuros. Aquí
$$
 S_r(i)=h_i(0)+ri,\qquad S_r(i)-S_r(j)=h_i(0)-h_j(0)+r(i-j).
$$
Para $i>0$ nuestra $S_r(i)$ lleva el signo opuesto al de la suma de gradientes centrados de (168). Las leyes marginales de los perfiles con precios distintos alcanzan para los argumentos.

En la línea de eje, 282–284 ajustan una ventana a la secante de la velocidad y excluyen aumentos abruptos de su derivada mediante cruces de cajas. Allí entra una fluctuación browniana espacial. Las estimaciones de cajas de 285–287 y las comparaciones por franjas y réplicas de la línea a densidad fija sugieren separar dos cuestiones. Una es cuánto cuesta **superar** el plano tangente, simultáneamente en una caja. La otra es qué fluctuación espacial obliga a la secante a cambiar de escala. En BD podemos resolver la primera a escala logarítmica de concentración, y dar condiciones más débiles que el límite browniano para la segunda.

## Una estimación sin hipótesis espacial. Potencial de una lista arbitraria

Sea
$$
 B(t)=\sqrt{t/\log(2+t)}\qquad(t\ge2).
$$
En duraciones menores usaremos una constante. Por (441) de 072 v1 con (67), (74) se tiene, a extremos **deterministas** y en compactos de direcciones interiores,
$$
 \big\|H^+_{0,s}(i,j)-s g((j-i)/s)\big\|_p\le C_p B(s).
$$
El acceso falta con probabilidad $\le C e^{-d s}$ por (10). Para $s$ acotado se utilizan las cotas crudas del cono. En la prueba siguiente alcanza el primer momento negativo de la estimación de semilla.

Sea $A$ cualquier lista real de soporte finito no vacío, con $-\infty$ fuera del soporte. Escribamos
$$
 V_r(A)=\mathbb E_{\nu^r}\max_i(A_i+h_i(0)),\qquad
 M_s=V_r(A_s)-V_r(A)-v(r)s,
$$
donde $A_s$ se obtiene propagando hacia atrás durante $s$ sin recorte. Por 016 v1 §2, $M$ es una martingala de saltos no negativos acotados por $v(r)$. En efecto el incremento medio de $V_r$ por unidad de tiempo vale $v(r)$ para cada lista. Se deduce de la invariancia del gradiente y de la media de la corriente en cero. La suma de cuadrados de los incrementos posibles por unidad de tiempo es a lo sumo $v(r)^2$, lo que permite quitar la parada en el número de marcas efectivas. Estas identidades no dependen del tamaño de los precios $A_i$.

**Afirmación.** Para cada $k<\infty$ fijo, $T\ge2$ y toda lista de diámetro $\le T^k$,
$$
       \mathbb P\left\{\sup_{s\le T}|M_s|>a B(T)\right\}
                              \le C_k e^{-d_k a}\qquad (a\ge0).
$$
En el precio cero se puede omitir la condición de diámetro.

Para el primer momento fijemos $s\le T$ y un entero $l$ más próximo a $sc$. Dado el perfil de entrada, elegimos un $i$ que maximice $A_i+h_{i-l}(0)$ sin mirar los relojes. La media de ese máximo es $V_r(A)+rl$ por traslación. En acceso se dispone de
$$
 \max_j\{A_j+h_j(s)\}
           \ge A_i+h_{i-l}(0)+H_{0,s}(i-l,i).
$$
Condicionalmente en el perfil, el último premio con piso tiene el coste negativo esperado de un par fijo. La diferencia $s v(r)-r l-sg(l/s)$ es $O(1)$ por redondeo para $s$ grande. En fallo de acceso usamos la permanencia en $i$, con altura al menos $h_i(0)$. Al usar $H^+$ en la desigualdad anterior basta entonces añadir al coste $|h_{i-l}(0)-h_i(0)|$ por el indicador de fallo. La esperanza de este coste es a lo sumo $C e^{-ds}(s+1)\log(2+T)$ con constante dependiente de $k$. Se condiciona primero en el perfil y luego se usa la cola exponencial uniforme de un gradiente de 010 §2 y una unión sobre el soporte ampliado. Para $r=0$ se elige $c=0,l=0$ y ese coste desaparece.

Restamos el máximo inicial desplazado y aplicamos Jensen al promedio en la entrada. Así para $s$ grande se obtiene
$$
 \mathbb E M_s^- \le C B(s)+ C_k e^{-d s}(s+1)\log(2+T).
$$
Para $s$ acotado alcanza $M_s\ge-v(r)s$. Por centrado $\mathbb E|M_s|\le C_k B(T)$, usando $\log(2+T)\le C B(T)$. No se ha sumado la fluctuación del premio sobre todos los índices.

Para precisar el reinicio, detengamos la lista la primera vez que su diámetro exceda $T^{k+2}$, aumentando $k$ a por lo menos uno. En cualquier parada anterior, el incremento hasta el final de la martingala detenida tiene primer momento absoluto condicional a lo sumo $C_{k+2} B(T)$ por Markov fuerte, la estimación sin detención para la lista actual y Jensen condicional en la siguiente detención. El proceso de valores absolutos de los incrementos es submartingala. Su desigualdad maximal da probabilidad condicional $\le1/2$ de alcanzar un incremento en módulo de $2C_{k+2} B(T)$ durante el tiempo restante. Reiniciamos al alcanzar cada nivel, pagando exceso de salto $\le v(r)$. Esto da la cola geométrica indicada para la detenida.

Los dos frentes extremos sólo pueden expandirse por marcas en el borde actual. El número de expansiones del diámetro tiene saltos de tamaño a lo sumo dos y tasa a lo sumo dos. Por lo tanto la detención antes de $T$ cuesta $\le C e^{-d T^{k+2}}$, suficiente para $a\le T$. Para $a>T$ usamos directamente que $\exp(\pm M_s-C s)$ es una supermartingala positiva para $C$ uniforme. El compensador queda acotado por la suma de $e^{\pm u}-1\mp u\le C'u^2$ en los saltos posibles $0\le u\le v(r)$. Se localiza y se aplica Fatou. Para $T$ grande, $a B(T)-C T\ge a B(T)/2$ si $a>T$, y para $T$ acotado se ajusta la constante. En cero el reinicio puede hacerse sin detener el diámetro. Esto prueba la afirmación.

## Escala de anchura y ventanas completas

Para $t$ grande usemos las magnitudes de 072 §2,
$$
 C_r(a)=v(r)-g(a)-ra,\qquad
 I_t(r)=\{a\in[-1,1]:C_r(a)\le B(t)/t\},\qquad
 w_t=|I_t(r)|,\quad L_t=tw_t,\quad q_t=B(t)/L_t .
$$
Se omite $r$ en las tres últimas. La letra $L$ indica una distancia, para reservar $R$ a la pendiente. Para $s_0\le s\le t$,
$$
 \frac{s}{t}\le \frac{L_s}{L_t}\le\frac{B(s)}{B(t)},
 \qquad q_s\ge q_t,\qquad q_t\longrightarrow0 .
$$
La primera desigualdad proviene de la inclusión de los subniveles. La segunda se obtiene contrayendo $I_s$ hacia $c$ por el factor $sB(t)/(tB(s))$ y usando convexidad. El límite es uniforme por (443), o por la continuidad uniforme de $R$ y el crecimiento de $C_r$ desde su mínimo a un extremo de $I_t$. La estimación (444) da para $|z-r|\le q_t$
$$
 0\le v(z)-v(r)-(z-r)c\le B(t)/t,\qquad
      C_z(a)\le 3 B(t)/t\quad(a\in I_t).
$$
No se requiere que $c$ sea el centro de $I_t$.

**Ventana estacionaria.** Para cada $A$ fijo se tiene
$$
 \mathbb E_{\nu^z}\max_{|i|\le A L_t} S_z(i)\le C_A B(t),
                    \qquad |z-r|\le q_t .
$$
En efecto sobre un intervalo de diámetro $\le L_t/3$ que contiene cero se toma el sitio $i$ que maximiza $S_z$. Escogemos un destino fijo $y$ que garantice $(y-i)/t\in I_t$ para todos los sitios. Es posible porque $L_t\to\infty$. La lectura estacionaria $h_y(t)+zy$ tiene media $tv(z)$. En acceso vale
$$
           h_y(t)+zy\ge S_z(i)+H_{0,t}(i,y)+z(y-i).
$$
La parte negativa centrada del último tramo tiene coste esperado $\le C B(t)$ por la estimación de semilla, condicionando en la elección del sitio. Para el fallo se compara con la permanencia en $y$ como antes. El coste adicional es exponencialmente pequeño. Esto da la afirmación en ese intervalo. Para cubrir $[-A L_t,A L_t]$ se dividen los dos lados en intervalos consecutivos y se suman los máximos de los incrementos desde el borde más próximo al origen. Se usa traslación, sin independencia.

En particular cada incremento individual a dicha distancia tiene primera norma $\le 2C_A B(t)$ por centrado. Para distancias $\le A\delta L_t$ se puede usar $s=\delta t\ge s_0$, pues $L_s\ge\delta L_t$ y $q_s\ge q_t$. Así se ahorra $B(\delta t)/B(t)$, que para $t\to\infty$ a $\delta>0$ fijo tiende a $\sqrt{\delta}$. La cota de la ventana es sobre el máximo positivo. El centrado de cada incremento no justifica sustituirlo directamente por el máximo absoluto.

**Rutas con un extremo temporal fijo.** Sea $J$ un intervalo entero determinista de diámetro $\le A L_t$. Simultáneamente sobre todas las rutas de duración $\tau\le t$ que terminan en $J$ a un tiempo fijo, o en la otra versión que parten de $J$ a un tiempo fijo,
$$
 \mathbb P\left\{\sup_\pi Z_z(\pi)>a B(t)\right\}
           \le C_A e^{-d_A a}\qquad
             (|z-r|\le q_t,\ a\ge0).
$$
Aquí se fija $z$ al tomar la probabilidad. En la versión de destino fijo tomamos la lista $A_j=zj$ en $J$. Su potencial inicial es $\le C_A B(t)$ por la ventana estacionaria y la traslación. Por Jensen $V_z(A_s)\ge\max_i(A_s(i)-zi)$, que domina todos los premios corregidos por el desplazamiento antes del centrado por tiempo. Aplicamos la martingala del apartado anterior. No se restringe el extremo espacial opuesto ni se exige confinamiento.

Para el inicio fijo se reflejan el tiempo y el espacio como en 030 v1 §2. Si la ruta empieza en $i_0$ y usa marcas en $i_1,\ldots,i_n$, la reflejada empieza en $-i_n$, cobra una permanencia al usar la primera marca reflejada y termina en $-i_1$. Las parejas sucesivas conservan sus premios. El nuevo desplazamiento difiere del antiguo en a lo sumo uno y el premio no disminuye. La ventana del extremo fijo se amplía una unidad. Se incluye la lista vacía y los límites a ambos lados de una marca. Esta inversión usa la regla bilateral y conserva íntegros los relojes.

**Todos los tiempos de una losa.** Fijemos una losa $[0,T]$, una referencia espacial $x_0$ y una trayectoria en un subintervalo $[a,b]$. Pongamos
$$
 l=b-a,\qquad u=\max\{l,s_0\},\qquad
 X(s)=\pi(s)-x_0-cs,\quad D=\sup_{s\in[a,b]}|X(s)-X(b)|.
$$
Suponemos $T\ge 2s_0$ y se incluyen los dos lados de los saltos. Existe una variable $Y\ge1$ de cola $\mathbb P(Y>y)\le C e^{-d y}$, uniforme en $T,r,c,x_0$, tal que simultáneamente para todas esas rutas
$$
 \boxed{\quad Z_r(\pi)+\tfrac12 q_u D
       \le C B(u)\left(Y+\log(T/u)
                        +\log(1+|X(b)|/L_T)\right).\quad}
$$
También vale anclando en $X(a)$ y tomando el desvío respecto de ese extremo. En particular para los subintervalos contenidos en un tubo transversal de radio $A L_T$ hay un exceso superior de orden $B(u)(1+\log(T/u))$ en toda norma fija, sin multiplicar por el número de sitios ni de posibles tiempos de corte.

Para la prueba se usan los intervalos diádicos de $[0,T]$ hasta la última duración $s=T2^{-j}\in[s_0,2s_0)$. En cada intervalo de longitud $s$ y tiempo final $v$ se divide la recta de $i-x_0-cv$ en celdas $[k L_s,(k+1)L_s)$, $k\in\mathbb Z$. Para cada celda aplicamos el resultado anterior en $z=r\pm q_s$, junto con (444) para la duración $s$. La unión con pesos sumables sobre los $2^j$ intervalos, los niveles y las celdas da, con un mismo $Y$ de la cola indicada,
$$
  Z_r(\pi')+q_s|\Delta'-cs|
              \le C B(s)(Y+j+\log(1+|k|))
$$
para toda ruta $\pi'$ que atraviese el intervalo y termine en la celda. En el último nivel se admite cualquier subintervalo interior, con $\Delta'-c\tau'$ en lugar del desvío a tiempo completo. Para este caso, la celda se define respecto de la transversal al tiempo de llegada de la ruta, de modo que los destinos posibles están en un conjunto de tamaño acotado. Se acota el número de marcas que puede usar la ruta a partir de ese extremo. Para $n$ marcas basta una unión sobre $\le C3^n$ palabras, con esperanza de cadenas de marcas en orden a lo sumo $(2s_0)^n/n!$ por palabra, incluyendo repeticiones de una misma columna. El desplazamiento cuesta a lo sumo ese número de marcas. Esto cubre los dos tiempos libres en la escala final.

Cortamos la ruta en un punto de máximo desvío, con la marca del corte asignada al lado correcto. Descomponemos cada una de las dos partes en intervalos diádicos máximos completos y los dos restos del último nivel. Hay a lo sumo dos intervalos completos por escala y por lado. Para las piezas completas $s\le u$ y $q_s\ge q_u$. Para los restos se usa $q_{s_0}$ ajustando la constante de la cota cruda. La suma de los módulos de los desplazamientos transversales domina $D$ por el lado que alcanza $X(b)$. En cada pieza, usando $L_s/L_T\ge s/T$, vale
$$
 \log(1+|k|)\le C+j+\log(1+(|X(b)|+D)/L_T).
$$
Se suma usando $B(s)/B(u)\le C(s/u)^{1/3}$ para $s\le u$, y comparabilidad para el último nivel. El resultado previo a absorber tiene el lado izquierdo $Z_r+q_u D$ y el derecho enmarcado con $|X(b)|+D$ en lugar de $|X(b)|$. Como $L_u\le L_T$ y $B(u)=q_uL_u$, se absorbe $C B(u)\log(1+D/L_T)$ por $\frac12 q_uD+C'B(u)$. La misma prueba ancla el inicio. Todos los supremos se pueden leer con tiempos racionales y límites laterales por la finitud local y el cono.

## Conectores simultáneos sin regularidad de la curvatura

Sea $d$ el punto medio de $I_t$ y sean $J_0,J_1$ dos intervalos deterministas de diámetro a lo sumo $L_t/128$, con centros $m_0,m_1$ que satisfacen
$$
          |m_1-m_0-td|\le L_t/8.
$$
Para cada $p<\infty$, uniformemente,
$$
 \left\|\max_{\substack{x\in J_0\cap\mathbb Z\\ y\in J_1\cap\mathbb Z}}
  \big|H^+_{0,t}(x,y)+r(y-x)-t v(r)\big|\right\|_p\le C_p B(t).
$$
La probabilidad de que falte algún acceso es $\le C e^{-d_1t}$ por (10) y una unión polinómica. El supremo sobre el vacío se toma cero. La parte superior es inmediata por la cota de rutas en ventana y esa estimación de acceso. La inferior requiere evitar una unión directa de errores de tamaño $B(t)$.

Consideremos $s_j=t2^{-j}/4$. Para cada intervalo se lo parte en $2^j$ subintervalos iguales y se denota por $m_j(x)$ el centro correspondiente a un extremo $x$ de ese intervalo, eligiendo una convención anidada. En el lado inicial se prescriben a tiempos $s_j$ los enteros más cercanos a $m_j(x)+s_j d$. En el final se prescriben a tiempos $t-s_j$ los enteros más cercanos a $m_j(y)-s_j d$. Detenemos en el mayor $J$ tal que
$$
                s_J\ge \max\{\log^2(2+t),\,128 t/L_t\}.
$$
Existe para $t$ grande pues $L_t\ge C^{-1}B(t)$. Cada arista de nivel $j$ a su padre, en el orden cronológico, tiene dirección en $I_t$. En efecto en una duración $s_{j+1}=t2^{-j}/8$ el error transversal es $\le L_t2^{-j}/128+1$, menor que $w_t s_{j+1}/2$. Las conexiones desde o hacia cada extremo individual en duración $s_J$ cumplen la misma condición. En la mitad central de duración $t/2$ el error respecto de $d$ es $\le L_t/8+1$ en desplazamiento. Por construcción todos los precios están en el mismo compacto interior.

Se piden accesos para todas las aristas. El fallo cuesta $\le C t^2 e^{-d_1\log^2(2+t)}$ y en ese fallo para el déficit con piso basta $Ct$. En éxito se concatenan los segmentos. Por (441), (74), el coste negativo de una arista de longitud $s$ con piso tiene norma $p$ acotada por
$$
             C_p B(s)+s B(t)/t\le C'_p B(s).
$$
Hay $\le C2^j$ aristas al nivel $j$ antes del último enlace. Tomando un orden $p\ge 6$ o aumentándolo, la suma de los máximos por nivel tiene norma a lo sumo $C_p B(t)\sum_{j\ge0}2^{j/p-j/3}$. En el último enlace hay $\le Ct$ aristas y $s_J\le C\sqrt{t\log(2+t)}$. Aumentando el orden a $p\ge 12$, $t^{1/p}B(s_J)\le C B(t)$. Esto prueba la afirmación para todas las normas fijas. Las aristas no tienen por qué ser independientes.

En particular, en la vertical $I_t$ es simétrico y se pueden unir dos sitios cualesquiera de una ventana de diámetro $L_t/128$ en tiempo $t$ con coste simultáneo $O_{L^p}(B(t))$. A tiempo $\delta t$ se puede tomar diámetro $\delta L_t/128$. Aunque en otros precios $c$ pueda ser un extremo de $I_t$, los conectores de esta prueba se construyen alrededor de su punto medio $d$. Reemplazar $d$ por $c$ sin margen exigiría una estimación adicional.

Combinando las dos cotas, para cada $a\ge1$ salvo probabilidad $\le C_p a^{-p}+C e^{-d_1 t}$ existen simultáneamente esas conexiones con $Z_r\ge-a B(t)$ y confinamiento transversal de radio $C a L_t$ respecto del sitio final transportado a velocidad $c$. En efecto se aplica la cota superior de desvío a todo óptimo, centrando la referencia en la ventana final. Los fallos de acceso son el único motivo para añadir el segundo término. Para $W_t$ el fallo de acceso no aparece y por (441), (67) el mismo confinamiento vale para todos los óptimos hacia un destino fijo. En ambos casos las copias restringidas de tubos disjuntos son independientes por la independencia de las restricciones de Poisson a regiones deterministas disjuntas.

## Cola de orden dos para tránsitos estacionarios por selección de intervalos

Esta consecuencia del centrado es **incondicional** y no usa la hipótesis espacial del apartado siguiente. Se da la prueba porque la selección a posteriori de los tiempos puede producir pérdidas logarítmicas si se condiciona en los huecos.

Fijemos $t\ge2$ y $c\in\partial v(r)$. Para $m=\lfloor ct\rfloor$ consideremos
$$
         X=h_m(t)-h_0(0)+rm-tv(r).
$$
Es el tránsito centrado de 030 en ley. Para cada $a\ge1$ se tiene
$$
 \mathbb P(X>a B(t))\le C a^{-2},\qquad
                 \|X^-\|_q\le C_q B(t)\quad(1\le q<\infty).
$$
Además si $p$ es la probabilidad del exceso con un redondeo fijo, se puede retener el factor $\log(2+t)/\log(2+t/p)$ en la cota de $p$. En particular $\|X\|_q\le C_q B(t)$ para todo $q<2$. No se pide derivabilidad de $v$.

La cota negativa proviene del ensayo de la semilla con desplazamiento $m$, por (441) y (74), con error de centro $O(1)$. Si falta acceso, por la permanencia en $m$ se paga a lo sumo $Ct+|h_m(0)-h_0(0)|$ y se usa (10) con los momentos de los gradientes. El mismo argumento vale entre los cortes $it,jt$ con sitios $x_i=\lfloor ict\rfloor,x_j=\lfloor jct\rfloor$, pues $|x_j-x_i-(j-i)ct|\le1$. En particular para
$$
      Z_{i,j}=h_{x_j}(jt)-h_{x_i}(it)+r(x_j-x_i)-(j-i)t v(r)
$$
se tiene $\mathbb E Z_{i,j}=0$ y $\|Z_{i,j}^-\|_q\le C_q B((j-i)t)$. Estos incrementos se suman exactamente. El perfil pasado es estacionario en gradientes y los relojes siguientes son independientes de él.

Sea $N$ potencia de dos. Marquemos, después de ver el proceso, cada $i\in\{0,\ldots,N-1\}$ con $Z_{i,i+1}>a B(t)$. Denotemos por $M$ la cantidad marcada y $\bar p_N=\mathbb E M/N$. El complemento de las unidades marcadas se cubre con los intervalos diádicos máximos disjuntos que no las tocan en su interior. En la escala $s=2^j\le N$ se usan a lo sumo $\min\{2(M+1),N/s\}$ intervalos, pues cada hueco tiene a lo sumo dos de esa longitud. Por aditividad y centrado,
$$
   a B(t)\mathbb E M
       \le \sum_{s=2^j\le N}\sum_{I:\,|I|=s}
                   \mathbb E[{\bf1}_{I\text{ usado}} Z_I^-] .
$$
Aquí el segundo índice recorre la **partición determinista** de $[0,N)$ a esa escala. Por Hölder a orden $q>2$ y la cota de la cantidad seleccionada, dividiendo por $N$ se obtiene
$$
 a B(t)\bar p_N \le C_q\sum_{s=2^j\le N}
         B(st)s^{-1/q}\min\{\bar p_N+1/N,1/s\}^{1-1/q}.
$$
Con $\delta=\min\{1,\bar p_N+1/N\}$ la suma es $\le C\delta B(t/\delta)$. En efecto, en $s\le1/\delta$ se usa $B(st)/B(t/\delta)\le C(s\delta)^\xi$ con $1/q<\xi<1/2$, y en $s\ge1/\delta$ se usa $(s\delta)^{1/2}$. Son dos sumas geométricas. Si $\bar p_N+1/N>1$ basta la misma cuenta con $\delta=1$.

Pasamos a un límite de $\bar p_N$ con $N\to\infty$. Si $p_*>0$ es dicho límite, se obtiene
$$
       p_*\log(2+t/p_*)\le C a^{-2}\log(2+t).
$$
La misma desigualdad vale con límite cero. Para trasladarla al redondeo inferior en todos los incrementos, a cada $Z_{i,i+1}$ se le cambia la llegada a $x_i+\lfloor ct\rfloor$. Por traslación su nueva ley es la de $X$ y el cambio absoluto cuesta un gradiente centrado a lo sumo, de cola exponencial. Para $p=\mathbb P\{X>2a B(t)\}$ resulta $p\le p_*+Ce^{-d a B(t)}$. Si el primer término es el mayor, por monotonía de $x\log(2+t/x)$ se conserva la cota salvo constantes. En caso contrario basta la exponencial y la misma monotonía. Cambiar $2a$ por $a$ y ajustar constantes da la afirmación. No interviene independencia entre los incrementos ni un límite ergódico.

**Versión para listas.** En $r=c=0$, para cualquier lista determinista finita $A$ se puede sustituir $h_{x_j}(jt)$ por $\Psi_A(jt)=\max_i\{A_i+h_i(jt)\}$ en toda la prueba. La esperanza de sus incrementos viene de la invariancia de los gradientes y es $v(0)$ por la duración. Para su déficit se ensaya la semilla vertical en un ganador al comienzo de cada intervalo determinista de la partición. La elección es independiente de las marcas siguientes y hay acceso por permanencia. Resultan las mismas cotas, uniformes en el diámetro de $A$ y en sus valores. Esto se aplica asimismo a una lista aleatoria independiente del proceso observado. Esta afirmación concierne a la lectura con entrada de equilibrio muestreada, mientras que la martingala anterior promediaba la entrada.

**Consecuencia de segunda norma.** Para la corriente vertical estacionaria $J^0(t)=h_0(t)-h_0(0)$ a pendiente cero se tiene
$$
 \operatorname{Var}J^0(t)\le
         C B(t)^2 \log\log(\mathrm e^{\mathrm e}+t).
$$
En efecto (137) de 024 da $\|(J^0(t)-v(0)t)/B(t)\|_4\le C\log^2(2+t)$. Hasta nivel $\log^4(2+t)$ integramos la cola de orden dos. Encima basta el cuarto momento dividido por el cuadrado del umbral. La pérdida $\log\log$ proviene de integrar la cola en los niveles intermedios.

Para $n\ge1$ y $0<d$ en un intervalo compacto de direcciones interiores junto con cero, se deduce
$$
 \|S_0(n)\|_2\le C B(n/d)
       \sqrt{\log\log(\mathrm e^{\mathrm e}+n/d)}+
                                   C n\frac{v(0)-g(d)}{d}.
$$
Para $1\le q<2$ se tiene la misma cota en norma $q$ sin el factor de doble logaritmo. En efecto con $t=n/d$ se ensaya el trayecto desde el sitio inicial a distancia $n$ hasta el origen en la corriente vertical. En acceso
$$
          S_0(n)\le J^0(t)-t v(0)+t g(d)-H_{0,t}(n,0)
                                         +t(v(0)-g(d)).
$$
La falta de acceso cuesta exponencialmente poco aun multiplicando por la norma cruda de $S_0(n)$. Por reflexión y traslación $S_0(n)$ es simétrica en ley. En particular para cada $\varepsilon>0$ fijo, $n\le L_t/2$ y $t$ grande se tiene $\|S_0(n)\|_{2-\varepsilon}\le C_\varepsilon B(t)$ si $2-\varepsilon\ge1$ y $\|S_0(n)\|_2\le C B(t)\sqrt{\log\log(\mathrm e^{\mathrm e}+t)}$. Es un control puntual, y sigue dependiendo de la geometría a través de $L_t$.

## Criterio por secantes con un solo orden espacial

Esta parte es **condicional**. Admite precios con varias velocidades de apoyo. Separa el uso de una cota superior de perfil y el de una fluctuación inferior. Se comparan 030 v1, eje 282–283 y `../avances/auditoria_kpz/prueba/18_franja.md` a `21_duplicacion.md`.

Sea $\omega:[1,\infty)\to[1,\infty)$ continua creciente, con $\omega(x)/x$ estrictamente decreciente a cero y
$$
  C^{-1}(y/x)^\alpha\le \omega(y)/\omega(x)\le C(y/x)^\beta
                 \qquad(y\ge x\ge1),\qquad 0<\alpha\le\beta<1.
$$
Para $h>0$ pequeño se definen
$$
            h=\omega(L)/L,\qquad B=\omega(L)=hL,\qquad
            w_h(p)=\lambda([p-h,p+h]).
$$
En este apartado $B,L$ dependen sólo de $h$ y la función elegida. Los símbolos no designan la escala logarítmica anterior. Por convexidad, si $c\in\partial v(p)$, para $z,z'\in[p-h,p+h]$,
$$
          |v(z')-v(z)-(z'-z)c|\le |z'-z|\,w_h(p).
$$
El ancho se toma con intervalos cerrados para incluir posibles átomos.

**Hipótesis superior.** En un compacto ampliado de precios y uniformemente en $n\ge1$ supongamos que para un solo $p_0$ con $\rho=p_0(1-\beta)>1$ vale
$$
           \left\|\max_{|i|\le n} S_z(i)\right\|_{p_0}
                                                  \le C\omega(n).
$$
Sólo se pide el máximo **positivo**, pues $S_z(0)=0$. Un incremento individual de cualquier signo tiene la misma cota en módulo con constante doble, ya que $-S_z(i)$ tiene la ley de $S_z(-i)$. Si además $p_0\alpha>1$, basta la cota de incrementos individuales. La descomposición en intervalos diádicos hasta $2^j\asymp n$ acota la norma del máximo por $C\sum_{k=0}^j2^{k/p_0}\omega(2^{j-k})\le C'\omega(n)$, usando traslación.

**Conclusión temporal a partir de la hipótesis superior.** Para $c\in\partial v(p)$ común y los tránsitos $X_z(t,y;c)$ de 030, sea $U_z(T;c)=1+\sup_{t\le T}\mathbb E|X_z(t,0;c)|$. Entonces, para todo $T>0$,
$$
 \sup_{|z-p|\le h/2} U_z(T;c)\le C\{B+hT w_h(p)\}.
$$
Para $|z-p|\le h/4$, $a\ge1$, $t\le T$, poniendo $b=B+hT w_h(p)$, se tiene
$$
 \begin{split}
 \mathbb P\{|X_z(t,y;c)|>ab\}
 +\mathbb P\{|W_t(z;y)-t v(z)|>ab\}
 &\le C a^{-\rho},\\
 \mathbb P\{\exists\text{ óptimo hacia }(y,t)
       \text{ con desvío }>a b/h\}&\le C a^{-\rho}.
 \end{split}
$$
Se incluyen todos los empates, con entrada afín o estacionaria, y el desvío es el máximo respecto de $y-cu$ en tiempo retrospectivo $u$. En particular si $\rho>2$ se controla la varianza de la recta por $C b^2$ sin pedir todas las normas de (168).

### Prueba de la conclusión temporal

Rehacemos el argumento de franjas indicando los cambios por usar un solo momento. Si se recorta la lista inversa a un tubo determinista de radio $d$ como en 030 §2, la cola del máximo positivo de $Z_z$ en la franja, con un extremo temporal fijo y el otro libre, es exponencial en unidades
$$
                            C\{U_z(T;c)+\omega(2d+10)\}.
$$
Para verificar el primer momento necesario para Doob, una lista $A$ de diámetro $\le2d+8$ y un $j$ que maximiza $A_j-zj$ satisfacen $V_z(A)\ge A_j-zj$. A edad $s$ se tiene, con $m=\lfloor cs\rfloor$,
$$
 \max_i(A_i+h_i(s))
     \le A_j+h_{j-m}(0)-zm+s v(z)+X_z(s,j;c)
                         +\max_{i\in\operatorname{supp}A}
                              (h_i(s)-h_j(s)+z(i-j)).
$$
Promediando en la entrada para relojes dados y tomando la parte positiva del incremento del potencial respecto de $V_z(A)+sv(z)$, basta la primera norma de $X_z$ y la del máximo positivo en el corte final. Para el valor absoluto se usa centrado de la martingala sin recorte. Desde cada reinicio de la lista recortada, ésta queda dominada hasta el final por la correspondiente propagación sin restricciones. Se termina si el soporte se vacía. El argumento de primeras subidas de 030 se aplica con la nueva escala y con exceso de salto $\le v(z)$. La inversión espacial y temporal ya explicada da la otra orientación.

Para $z$ en el intervalo de precios y paso $d>0$ tal que $[z-d,z+d]\subset[p-h,p+h]$, sea $B_d=\omega(L_d)=dL_d$ y
$$
 U=\max\{B_d+dT w_h(p),\,U_z(T;c),\,U_{z-d}(T;c),\,U_{z+d}(T;c)\},
                    \qquad D=U/d.
$$
Entonces $D\ge L_d$ y para $a\ge1$ se tiene
$$
                  \omega(C_0aD)\le C a^\beta B_d^{1-\beta}U^\beta
                                                \le C a^\beta U .
$$
Fijemos una ruta con desvío entre $sD$ y $2sD$. Cortamos en un punto del desvío máximo. El prefijo a precio $z$ y el sufijo a precio $z+d$ o $z-d$ con el signo del exceso de desplazamiento dominan conjuntamente
$$
                              Z_z(\pi)+sU-dT w_h(p).
$$
Ambas partes quedan en el tubo de radio $2sD$. Las dos opciones de sufijo y la de prefijo tienen colas superiores exponenciales en unidades $C s^\beta U$. En la entrada de equilibrio, la contribución positiva sobre los orígenes del tubo, medida desde $y-\lfloor ct\rfloor$, tiene norma $p_0$ a lo sumo $C s^\beta U$. Para $s\ge C_0a$, si el premio con o sin entrada centrada alcanza $-aU$, algún término debe superar $sU/8$ tomando $C_0$ grande. La unión sobre $s=C_0a2^k$ cuesta $\le C a^{-\rho}$. En la banda central de radio $C_0aD$ las mismas cotas a precio $z$ dan el coste $C a^{-\rho}$ de superar $aU$. Esto prueba las colas superiores y la salida para caminos de coste acotado.

Escribamos $P_y$ para el máximo afín centrado en la franja de radio $C_0aD$, con origen libre y destino $y$. La primera norma de $X_z$, la cota de salida y el máximo positivo de la entrada dan
$$
                          \mathbb P(P_y<-aU/2)\le C/a .
$$
Para mejorar esta cola en el tránsito, elijamos $k>\rho$ destinos a distancias sucesivas $\lceil4C_0aD\rceil$, incluido $y$. Las $k$ franjas consultan relojes independientes. Los tránsitos de un mismo equilibrio difieren entre destinos en dos incrementos individuales a distancia $O_k(aD)$. Su norma $p_0$ es $\le C_k a^\beta U$. Al ensayar un ganador de $P_{y'}$ donde exista, el incremento de la entrada en su origen tiene esa misma cota **condicionando en los relojes**, pues se eligió sólo por ellos. Por tanto, salvo coste $C a^{-\rho}$, las diferencias de tránsitos y las pérdidas de entrada de los ensayos son $\le aU/8$ en módulo. Si $X_z(t,y;c)<-aU$, deben fallar los $k$ ensayos al nivel $-aU/2$ y se paga además $(C/a)^k$. Volviendo a $P_y$ por el óptimo de equilibrio queda también su cola inferior a orden $\rho$. Esto controla la lectura libre y prueba la localización de todos los óptimos usando la cota de salida. No se requirió controlar el mínimo simultáneo de la entrada.

Con dos destinos y $P_{y_i}$ truncados a $[-aU,aU]$ (piso en vacío), denotemos los resultados por $V_i$. Los $V_i$ son independientes de la misma ley. Para los tránsitos $X_i$ correspondientes,
$$
        \mathbb E|X_i-V_i|\le C\omega(C'aD)+C a^{1-\rho}U,\qquad
        \mathbb E|X_1-X_2|\le C\omega(C'aD).
$$
En efecto se trunca primero también $X_i$, pagando su cola integrada. En fallo de localización se pierde $\le2aU$ después de truncar. En éxito la comparación por arriba usa el máximo positivo de la entrada y por abajo el incremento individual en el ganador de la franja elegido por los relojes. Por centrado de $X_i$, simetrización de $V_i$ y Jensen,
$$
 \mathbb E|X_1|\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-V_2|
                   \le C a^\beta B_d^{1-\beta} U^\beta
                                             +C a^{1-\rho}U .
$$
Elegimos $a$ grande y después aplicamos Young al primer término. Por absorción, para cualquier $\theta>0$ fijo,
$$
  U_z(T;c)\le C_\theta(B_d+dT w_h(p))+
                    \theta\max\{U_{z-d}(T;c),U_{z+d}(T;c)\}.
$$
Partiendo de $|z-p|\le h/2$ y tomando como paso la mitad de la distancia al borde, en el paso $j$ vale $d\ge2^{-j-2}h$. De la cota superior de escala se deduce $B_d/B\le C(h/d)^{\beta/(1-\beta)}$. Elegimos $\theta<2^{-1-\beta/(1-\beta)}$ y sumamos. El resto tiende a cero a $T$ fijo por la primera norma cruda $O(1+T)$ de la corriente más los incrementos de entrada. Esto prueba la estimación uniforme de $U_z$. Para las colas se vuelve a tomar $d=h/4$ cuando $|z-p|\le h/4$. Las unidades $U,D$ son entonces $\le Cb,Cb/h$, respectivamente.

## Duplicación con una prueba espacial por signo

Bajo la hipótesis superior anterior, supongamos constantes $d_0\in(0,1)$ y $\delta>0$ tales que para $n=\lceil d_0L\rceil$,
$$
                \min_{\sigma=\pm1}\mathbb P_{\nu^p}
                      \{S_p(\sigma n)>100d_0 B\}\ge\delta
$$
uniformemente en el compacto y $h$ pequeño. Para cada precio y cada $h$ se usa una sola longitud. Basta $\mathbb E|S_p(n)|\ge b_0\omega(n)$ para todo $n$ grande con $b_0>0$ uniforme. Por centrado se tiene la mitad en cada parte positiva, $\omega(\lceil d_0L\rceil)\ge C^{-1}d_0^\beta B$ y se elige $d_0$ pequeño antes de aplicar Hölder con $p_0>1$.

**Conclusión geométrica.** Con ambas hipótesis $w_{2h}(p)\le C w_h(p)$ uniformemente. Para acotar sólo el exceso de $v(p+3h)$ se necesita la cola de $S_p(-n)$ y para $v(p-3h)$ la de $S_p(n)$. La cota inferior del perfil entra sólo en la exclusión de cruces entre celdas distintas.

### Losas cortas en unidades de velocidad

Sea una sucesión $h\downarrow0$ con $p$ variable en el compacto, $c\in\partial v(p)$ y $T>0$ tales que $T w_h(p)/L\to0$. Hasta duración $NT$ con $N$ fijo, las conclusiones temporales dan escala $CB$ de altura y $CL$ de desvío, con constantes independientes de $N$ desde un índice que puede depender de $N$. Escribimos $m=\lfloor cT\rfloor$.

Para $\varepsilon,\eta>0$ fijos, con probabilidad tendiente a uno hay un camino a tiempo completo $T$ de origen libre que acaba a distancia $\le\eta L$ de $m$ y cumple $Z_p\ge-\varepsilon B$. Si la ausencia tuviera probabilidad $\ge b>0$ en una subsucesión, en $N$ losas consecutivas tomemos un óptimo afín hacia $\lfloor cNT\rfloor$. Con probabilidad $\ge9/10$ queda en el tubo $|\pi(s)-cs|\le A L$ y tiene $Z_p\ge-AB$ para $A$ grande independiente de $N$. Todos los prefijos y sufijos en ese tubo quedan bajo $A'B$ con probabilidad $\ge9/10$ por la cota de franjas a horizonte $NT$, con $A'$ también independiente de $N$. La sección final de cada losa se cubre con $k=k(A,\eta)$ traslaciones enteras de la celda. La ausencia de camino como el buscado es decreciente al añadir marcas. La asociación de Poisson, primero en cajas finitas y luego por el cono, da probabilidad $\ge b^k$ para la ausencia en toda la sección. Las losas son independientes. Elegimos $l$ con $l\varepsilon>A+2A'$ y después $N$ fijo suficientemente grande para que haya $l$ ausencias consecutivas con probabilidad mayor que $1/2$. El óptimo largo tendría premio menor que $-AB$ en una intersección de probabilidad positiva. Contradicción.

### El origen barato no se mueve. Prueba por dos precios

Por diagonalización tomemos $\eta=\varepsilon=\varepsilon_i\to0$ en lo anterior, con $i$ el índice de la sucesión. En éxito elegimos un camino mediante una regla medible que conmute con traslaciones del problema, por ejemplo ordenando orígenes por distancia al sitio de referencia y después por índice y palabras. Sea $D_i$ su origen, cero en fallo. Afirmamos $D_i/L\to0$ en probabilidad. Aquí se reemplaza el primer uso de la oscilación browniana de eje 283 §3.

En $k$ losas, partiendo de $x_k=km$, elegimos hacia atrás con centro final $x_j$ y ponemos $x_{j-1}=x_j-m+D_{i,j}$, con $D_{i,j}$ copias independientes de $D_i$. El centro de cada losa lo fija su futuro y se traslada el problema completo. En éxito el camino de la losa $j$ parte de $x_{j-1}$ y llega a $y_j$ con $|y_j-x_j|\le\varepsilon_i L$. Se tiene $x_0=\sum_{j=1}^k D_{i,j}$. Las llegadas pueden diferir de los centros.

Para $z_\pm=p\pm h/4$ ensayamos esos caminos con sus respectivos equilibrios independientes de los relojes al comienzo del ensayo. Sea $X_\pm^{(k)}=h_{km}^{z_\pm}(kT)-h_0^{z_\pm}(0)+z_\pm km-kT v(z_\pm)$. Por las cotas de tránsitos y el redondeo de a lo sumo $k$ sitios, $\limsup_i\mathbb E|X_\pm^{(k)}|/B\le C$ con $C$ independiente de $k$, tomando $k$ fijo antes del límite. Al pasar de $y_j$ a $x_j$ se pierde a lo sumo
$$
 O_{j,\pm}=
    \max_{|u-x_j|\le\varepsilon_i L+1}
       \{h_u^{z_\pm}(jT)-h_{x_j}^{z_\pm}(jT)+z_\pm(u-x_j)\}.
$$
Como $x_j$ es independiente del perfil en ese corte, $\mathbb E O_{j,\pm}=o(B)$ por la hipótesis superior. El signo aún está fijo. En el éxito conjunto $E$, para cada uno de los dos signos,
$$
 \begin{split}
 X_\pm^{(k)}\ \ge\ &S_{z_\pm}(x_0)-(z_\pm-p)x_0
      -k\varepsilon_i B-\sum_{j=1}^k O_{j,\pm}\\
    &-\tfrac h4 k(1+\varepsilon_i L)
      -\tfrac h4 kT w_h(p).
 \end{split}
$$
Se usó $\sum_j(y_j-x_{j-1})=km-x_0+\sum_j(y_j-x_j)$. Ahora se elige el signo que vuelve positivo $-(z_\pm-p)x_0$. Dadas las losas, la media del término de entrada elegido es cero incluso al multiplicar por $\mathbf1_E$. Los demás costes se acotan sumando ambos signos. Resulta
$$
                \limsup_i\mathbb E[{\bf1}_E |x_0|/L]\le C'
$$
independientemente de $k$. La integrabilidad a índice fijo se sigue de los conos y de los momentos de los gradientes.

Para $k=1$ se obtiene ajuste de $D_i/L$, pues el fallo tiene probabilidad tendiente a cero. En cualquier límite $D$, el paso al límite con truncamientos acotados da $\mathbb E|D_1+\dots+D_k|\le C'$ para copias independientes y todo $k$. Las funciones características $\phi(u)^k$ de las sumas son equicontinuas en cero. Si $|\phi(u)|<1$ en puntos arbitrariamente próximos a cero esto falla al enviar $k$ a infinito. La unidad de $|\phi|$ en un entorno obliga a $D$ constante, usando dos frecuencias inconmensurables y una copia independiente. El ajuste de las sumas obliga a que sea cero.

### Barreras y coste de los cruces

Para $|z-p|\le h/4$ se tiene $\mathbb E|X_z(T,m;c)|=o(B)$. El camino anterior tiene $Z_z\ge-o_{\mathbb P}(B)$ por su desplazamiento y $hT w_h(p)=o(B)$. El incremento de la entrada en $D_i$ es $o_{\mathbb P}(B)$ condicionando en las marcas y restringiendo primero a $|D_i|\le\eta L$ para $\eta>0$ fijo, después $\eta\downarrow0$. En el extremo final basta el máximo positivo de radio $\varepsilon_i L+1$ al comparar con $m$. La parte negativa del tránsito dividida por $B$ tiende a cero en probabilidad y por la cola de orden $\rho>1$ también en media. Se usa centrado.

En una celda terminal fija de radio $o(L)$ el mayor exceso positivo de $Z_z$ hacia ella sobre todos los sufijos es $o_{\mathbb P}(B)$. Para la lista terminal $zj$ sin recorte, el potencial inicial es $o(B)$ y la primera norma de la martingala a tiempo $T$ es $o(B)$ por la comparación con un sitio de referencia de la prueba temporal, ahora sólo para $s=T$. Doob da la conclusión y la inversión da la de prefijos desde una celda inicial.

Se aplican esas cotas en $p,p\pm h/4$ a celdas deterministas de radios $o(L)$ que contengan ambos extremos del camino barato con probabilidad tendiente a uno. Como $Z_p$ completo es $\ge-o_{\mathbb P}(B)$, tanto en prefijos como en sufijos $|Z_p|=o_{\mathbb P}(B)$ simultáneamente. Los cambios de precio de los prefijos dan
$$
           (h/4)|\pi(u)-\pi(0)-cu|
                      \le o_{\mathbb P}(B)+(h/4)T w_h(p)
$$
para todo corte. Así hay $\eta_i\downarrow0$, $\eta_i L\ge2$, tales que con probabilidad tendiente a uno existe una ruta en $|\pi(u)-cu|\le\eta_i L$ con $|Z_p|\le\eta_i B$ en todo prefijo y sufijo. La existencia de esta barrera es medible por los relojes de ese tubo.

Si una celda de radio $2\eta_i L$ en $\sigma n$ a tiempo cero pudiera conectarse a la de igual radio en $m$ a tiempo $T$ con $Z_p\ge-50d_0 B$ con probabilidad no evanescente, el ensayo en equilibrio de precio $p$ daría
$$
             X_p(T,m;c)\ge S_p(\sigma n)-50d_0 B-o_{\mathbb P}(B)
$$
en ese éxito. La posición de inicio se elige por las marcas independientemente de la entrada y basta el coste de un incremento individual a distancia $\le2\eta_i L$. Para la llegada se usa el máximo positivo en esa celda. La independencia de la conexión y el perfil inicial, junto con la hipótesis inferior en ese signo, contradice $X_p/B\to0$ en probabilidad. Por tanto la probabilidad de tal conexión tiende a cero.

### Muchos pares de barreras

Ponemos centros $jn$ en la entrada y $jn+m$ en la salida con celdas de radio $2\eta_i L$. Sea $Y_j$ la parte positiva del supremo de $Z_p/B$ hacia la celda final $j$ a tiempo completo, con origen libre. Se tiene $Y_j=o_{\mathbb P}(1)$ uniformemente por traslación y la prueba anterior de Doob. Además, para $A\ge1$,
$$
 \mathbb P(Y_j>A)+\mathbb P\{\exists\pi\text{ a esa celda}:
    Z_p(\pi)\ge-50d_0B,\ \sup_s|\pi(s)-jn-cs|>AL\}
                      \le C\exp(-d_1 A^{1-\beta}).
$$
En efecto para desvío entre $sL$ y $2sL$ el sufijo desde su máximo permite descontar $(s-2)B/4-(h/4)T w_h(p)$ usando $p\pm h/4$. Los máximos de prefijos y sufijos en el tubo tienen cola exponencial en unidades $Cs^\beta B$ por la cota de franjas. Se suma sobre $s=A2^k$, ajustando $A$ pequeños. Para $Y_j$ se añade la banda central $AL$. En particular $\mathbb E Y_j=o(1)$.

Para $\sigma=\pm1$ y $l\ge0$ tomemos $j=\sigma(2l+1)$, $j'=\sigma(2l+2)$. Sea $G_l^\sigma$ el indicador de que existen barreras como antes en los dos centros y falta conexión de la celda inicial $j'$ a la final $j$ con $Z_p\ge-50d_0 B$. Su media tiende a uno. Para
$$
          V_l^\sigma=Y_j+Y_{j'}+4\eta_i-50d_0 G_l^\sigma
$$
resulta $\mathbb E V_l^\sigma\le-40d_0$ desde cierto índice.

La suma centrada $D_k^\sigma$ de los $V_l^\sigma$ con $l<k$ tiene norma $q\ge2$ fija a lo sumo $C_q\sqrt{k}$. Para verificarlo se recortan los caminos de cada par a la unión de los dos tubos de radio $AL$ con $A\ge4$. Las barreras se conservan y el error en norma $q$ de cada variable queda bajo $C_q\exp(-d_q A^{1-\beta})$ por las estimaciones de desvío y Hölder. Los recortes son independientes dentro de cada clase módulo $\lceil4 A/d_0+8\rceil$. Para una clase con $m$ términos centrados independientes de norma de orden par $2j\ge q$ a lo sumo $b$, expandir la potencia par de la suma da norma $\le C_j\sqrt m\,b$, pues cada índice debe repetirse. Se usa primero $A=4$, luego las diferencias de recortes con $A$ diádico y centrado en cada etapa. La suma sobre las clases cuesta a lo sumo $C A/d_0$ por escala, absorbido por la exponencial de las diferencias. Se pasa al límite a $k$ fijo.

Para una ruta desde $x$ hasta $m$ sea $\sigma$ el signo de $x$ y $k=\max(0,\lfloor(|x|/n-1)/2\rfloor)$, con signo arbitrario en cero. Entonces simultáneamente
$$
                  Z_p/B\le Y_0+\sum_{l<k}V_l^\sigma .
$$
En efecto se conservan sólo los pares buenos. Sus barreras están estrictamente ordenadas, la ruta empieza por fuera de todas y termina del otro lado. Se encuentran desde la más lejana a la más cercana por los saltos unitarios, sin cruces simultáneos en relojes distintos. En un encuentro por salto se corta después de la marca y se la asigna al primer tramo. Completando cada tramo entre encuentros con el prefijo de la primera barrera y el sufijo de la segunda se pierden a lo sumo $2\eta_i$ en unidades $B$. Dentro de un par se paga así $2\eta_i-50d_0$ y entre pares $2\eta_i+Y_j$ en el índice de llegada. Inicial y finalmente alcanza un solo complemento, con coste $\eta_i+Y_j$ y $\eta_i+Y_0$. Cada $Y_j$ se usa a lo sumo una vez y el coste fijo es $4\eta_i$ por par conservado. Si no hay pares basta $Y_0$. Los sumandos omitidos son no negativos.

Se tiene $\mathbb E F\le C$ para
$$
       F=Y_0+\sum_{\sigma=\pm1}\sum_{k\ge1}(D_k^\sigma-10d_0 k)^+,
$$
pues a orden $q>4$ cada esperanza de sumar vale a lo sumo $C_q k^{1-q/2}$. Como $n/L\le2d_0$ para índices grandes y $|x|/L\le d_0(4k+6)$ se obtiene
$$
                  Z_p/B\le F-30d_0 k\le F+36d_0-6|x|/L.
$$
Si sólo se probó la cola espacial en un signo, se conserva esta cota para $x$ de ese signo y la cota $Y_0$ en el otro.

### Deducción y exponentes

En $z=p\pm3h$ se tiene $\mathbb E\sup_x(S_z(x)/B-|x|/L)\le C$. Al radio $L$ se suman coronas de radio $2^jL$ donde la parte positiva cuesta a lo sumo $C2^{j(1-\rho)}$. Por la media exacta de equilibrio hacia $m$,
$$
      T(v(z)-v(p))-(z-p)m
       =\mathbb E\max_{x,\pi:x\to m}
             \{S_z(x)+Z_p(\pi)-(z-p)x\}\le C B .
$$
Basta la cota de barreras para el signo de $x$ opuesto a $z-p$. Al sumar ambos precios externos resulta
$$
            hT w_{2h}(p)\le T\int_0^{3h}w_u(p)\,du\le2 C B .
$$
Los átomos de los extremos no alteran la identidad integral. Si la duplicación fallara a lo largo de una sucesión, elegiríamos $T=L/\sqrt{w_h(p)w_{2h}(p)}$. Las masas son positivas por la estricta convexidad interior de $v$, que se sigue de la unicidad de $R(c)$ en los apoyos interiores. Se cumpliría $T w_h(p)/L\to0$ mientras $hT w_{2h}(p)/B\to\infty$, contradicción.

La duplicación uniforme en un intervalo con margen implica ausencia de átomos. En efecto, un intervalo de centro a distancia $3h/2$ de un átomo y radio $h$ tiene masa tendiente a cero, mientras el de radio doble incluye el átomo. Intervalos adyacentes de igual longitud pequeña tienen masas comparables por dos duplicaciones desde el centro de cada uno. Aplicándolo a las mitades del intervalo central y las mitades exteriores contiguas se obtiene $w_{2h}(p)\ge(1+a)w_h(p)$ con $a>0$ uniforme. La iteración da potencias $c h^\kappa\le w_h(p)\le C h^\gamma$ con $0<\gamma<1<\kappa$ al reducir o aumentar los exponentes si hace falta. La masa de un radio fijo pequeño admite piso uniforme por compacidad y positividad en abiertos. El precio cero en el interior de ese compacto tendría $c_*=0$.

Para $\omega(L)=L^\chi$ y $\rho>2$ la elección $L=T^{1/(1+\gamma(1-\chi))}$ da
$$
           \operatorname{Var}W_T(p;0)
                       \le C T^{2\chi/(1+\gamma(1-\chi))}.
$$
Hay ahorro de potencia si $\chi<(1+\gamma)/(2+\gamma)$. En particular para $\chi=1/2$ basta un orden $p_0>4$ de la hipótesis superior junto con el piso descrito. Una función comparable a $\sqrt L\log^b(2+L)$ para $L$ grande, $b$ fijo, también da ahorro bajo las dos hipótesis correspondientes, eligiendo $\beta$ apenas mayor que $1/2$ y tolerando una potencia de logaritmo en la conclusión. Sólo se necesita que $\omega(L)/L$ decrezca en el rango grande, ajustando su definición en compactos.

## Alcance de la transferencia y dificultad de una discretización

La escala de coste de 072, la cola de la martingala, el control en todos los subintervalos, los conectores simultáneos y la selección de huecos no exigen (168). La duplicación anterior es una implicación condicional. Los datos de BD disponibles aquí no permiten sustituir la hipótesis inferior por (199) de 034. Por ejemplo, si $w_h$ fuese comparable a $h$ y $h\asymp n^{-1/2}$, el piso de desviación típica de ese mecanismo sería de orden $n^{1/4}$ salvo logaritmos, insuficiente para una prueba a altura proporcional a $\sqrt n$. Por otra parte la cola de orden dos obtenida por huecos no alcanza el requisito estricto $p_0(1-\beta)>1$ de la absorción cuando $\beta\ge1/2$.

Se ensayó también una discretización para mejorar la potencia sin información del perfil. En la vertical, sea una losa de duración $s$, con una entrada $f$ y precios terminales $g$ determinados por las demás losas de un tránsito plano de duración total $T$. Se divide el espacio en celdas de diámetro $\delta L_s/256$. Para cada par de celdas $I,J$ se considera
$$
            \max_I f+\max_{x\in I,y\in J}H_s(x,y)+\max_J g .
$$
Su máximo $\widehat F$ domina la lectura real $F$. Ensayando el par y los extremos ganadores en un ambiente con dos conectores frescos de duración $\delta s$ antes y después de esa losa se obtiene, cuando $\delta s$ es grande,
$$
  0\le \mathbb E(\widehat F-F)
     \le C B(\delta s)+ D(T,0)-D(T+2\delta s,0)
                           + C(1+T)^C e^{-d\delta s},
$$
donde $D(T,0)=T v(0)-\mathbb E W_T(0;0)$. En efecto $L_{\delta s}\ge\delta L_s$ y los dos desplazamientos caen en la ventana central. Los conectores tienen el coste indicado por (441) y la selección previa es independiente. La falta de acceso se paga por Cauchy, usando que el número de celdas alcanzables con óptimos finitos se controla por los conos desde el destino, ampliados dos diámetros de celda. Para ver el coste polinómico basta restringir el máximo de las longitudes de las listas de las tres losas a una caja de radio $A(1+T)$ y después sumar en $A$ con la cola factorial. Esta cota en media permite promediar la diferencia de sesgos sobre $T$, por ejemplo si $s$ se mantiene fijo al variar $T$ en un intervalo de longitud comparable a $T$ y la losa considerada sigue contenida.

La cota no controla por sí sola la suma de **cuadrados** de las pérdidas al volver a muestrear una celda, incluso si se conserva una cuantización de todos esos máximos entre celdas. Para recuperar la trayectoria original con los otros relojes intactos haría falta controlar la pérdida de unir las entradas y salidas cercanas **dentro** del tiempo asignado. Insertar duraciones frescas da una comparación de medias con un horizonte más largo. En particular, la cota superior de desvío permite posiciones separadas por una constante por $L_s$, mientras el coste real $s C_0(d)$ para un desplazamiento $sd$ apenas fuera de $s I_s(0)$ puede no ser comparable con $B(s)$. La reducción a un número fijo de bits por caja y una ganancia logarítmica aplicada a esas cajas quedaría sin justificar. No se usa esta ruta en los resultados anteriores.

## Extensión inmediata si se verifica 079

En la rama de faceta de 079 v1, la selección de huecos transforma (494) en cotas de **todas** las normas fijas para la corriente de pendiente cero y la rugosidad. En efecto reemplacemos $B(t)$ por $t^\theta$, con $0<\theta<1/2$, y usemos (494) para el déficit a orden $q>1/\theta$. La suma diádica de la prueba de los huecos queda acotada por $C\delta(t/\delta)^\theta$. Por tanto
$$
          \mathbb P\{J^0(t)-jt>a t^\theta\}\le C a^{-1/\theta}.
$$
La misma conclusión vale para $\Psi_A(t)-\Psi_A(0)-jt$ uniformemente en la lista. Para cada $p,\gamma$ fijos se elige $\theta<\min(1/p,\gamma)$ y se integra. El ensayo hacia el origen en duración $t=n/b$, $0<b<c_*$, da lo mismo para $S_0(n)$ por la cota de semilla en (494) y la reflexión. Para el máximo se toma primero un orden $p'>\max(p,2/\gamma)$ y $\theta<\min(1/p',\gamma/2)$ y se suma sobre $2n+1$ sitios. En resumen se obtendría
$$
  \|J^0(t)-jt\|_p+\left\|\max_{|i|\le t}|S_0(i)|\right\|_p
                                       \le C_{p,\gamma}t^\gamma
$$
para todo $t\ge2$, incluso sustituyendo la primera lectura por la de lista descrita. La prueba usa 079 sólo en este apartado. Esta mejora sigue siendo condicional a la existencia de una faceta y no demuestra por sí misma que la faceta sea imposible.

