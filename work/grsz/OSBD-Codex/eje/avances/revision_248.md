# Revisión adversarial de [248] · Costo centrado en la entrada de la banda

**Dictamen favorable.** Revisé [248](248_centrar_antes_de_la_ultima_banda_libre.md), SHA-256 466963f942d4039bf7c2da7cdeaa07df74b83e1c48e0928fa078b3e53951f723. Se justifican (2), la igualdad exacta (3) en los cortes indicados y (1) con $2b\le d\ell^{-\eta}$ aunque $B$ exceda $d$. Inspeccioné los usos del tope en [124]–[126], [130], [134], [138], [152] y [155]–[156]. Son esenciales los dos controles en las entradas $f-m$ y $f+m$. El primero permite preservar un minimizador sin recortar y el segundo recuperar el cargo del sufijo antes de aplicar la cota de disjunción.

Mantengo la ley ordinaria de una raíz determinista de Poisson de tasa uno, con duración $M\lambda$ y $\lambda\asymp\ell$. Los intervalos, la frontera, las escalas y el orden $n$ se fijan antes de ver los relojes. La conclusión acota $|\mathbb E\delta(A,J)|$ sin otras visitas. El rango es $\ell<H\le\min(\ell^{2-\zeta},M\ell^{-c_2})$ con todos los márgenes de [152, §1]. No se obtiene aquí una mejora del primer término de [156, (1)] en los padres menores.

## 1. Uniformidad y tres fronteras

Sea $k=f-m$. Como $A\subseteq[1,k]$ y $J\subseteq[f+m+1,M]$ tienen márgenes macroscópicos, las fronteras $k,f,f+m$ los conservan. Se puede disminuir el exponente de margen en [119], [125] y [130] para incluir $m\ge\ell^{c_1}$, $d\ge2b\ell^\eta$ y absorber constantes y polilogaritmos. De hecho se tiene uniformemente
$$
 \frac{b}{s_M}\le\frac12\ell^{-2\eta},\qquad
 \frac{q_H}{s_M}\le H^{2/3}\ell^{-3/2}
              \le\ell^{-1/6-2\zeta/3}.
$$
Así el requisito $B=o(s_M)$ ya tiene margen de potencia.

Cada corte de [248, (2)] admite una cadena libre que pasa por él con déficit $\le50B$. Por [08, (2)] en las caras de tamaño comparable a $M$, el cambio de pendiente relativo es $\le K M^{-1/3}$. Sólo se necesita esta estimación para las caras grandes, aun cuando $B$ sea mayor que $s_m$. En [138, §1] hay que usar la fórmula simultánea (1), que proviene directamente de [10, (1)] y [06, (3)]. La extensión de [126, §4] en la lista inicial de [138] todavía exige [126, (1)] y por sí sola no bastaría. La cota simultánea para intervalos vale también si la última fila de $A$ es $k$ o la primera de $J$ es $f+m+1$.

El error de centro en una cara, con ambas opciones laterales, tiene módulo a lo sumo $K q_H M^{-1/3}$ porque $|v_2'|\le C\ell^{-2}$. Al dividir por $\sqrt{q_H}$ queda a lo sumo $K H^{1/6}\ell^{-1/2}$. La pérdida en [138, (1)] se escoge estrictamente menor que $\xi$. Quedan absorbidos este error, las constantes y el redondeo del cargo. Se obtiene (2) simultáneamente, antes de buscar los cortes. En la excepción de inviabilidad completa se anulan los costos globales $D_S$. En la definición de los perfiles auxiliares se conserva el $+\infty$ local prescrito en §2. Esto mantiene la lectura de $E$ en las primeras $k$ filas aun en las realizaciones excepcionales.

## 2. Propagación y recorte

En una lista común de instantes la banda usa los incrementos entre los cortes $s,t$, con el mismo lado en los dos problemas que se concatenan. Puede ocurrir $s=t$ y pasar sin recoger marcas en esa banda. Toda la exigencia $A$ queda en el prefijo. Por la regla de composición, al escribir $u_t(s)=C_f(t)-C_k(s)-P(s,t)$ se tiene $\min_{s\le t}u_t(s)=0$ y
$$
 D_f(t)=\min_{s\le t}\{u_t(s)+D_k(s)\},\qquad
 C_f(t)-C_f^E(t)=\min_{s\le t}\{u_t(s)+E(s)\}.
$$
El segundo mínimo está en $[0,2b]$ en toda realización. Puede probarse el minimizador libre para la cota superior, incluso si la visita exigida en el primer problema fuera inviable en ese corte. Restando $b$ se obtiene exactamente la segunda expresión de [248, §2] para $g^*$.

En un corte relevante de $f$, el número $v=D_f(t)-a$ es finito y $v\le b$. Recortar $D_k(s)-a$ a $[-b,b]$ en cada candidato nunca lo lleva por debajo de $v$ después de sumar $u_t(s)$. Si se recorta por arriba, incluso desde $+\infty$, queda $u_t(s)+b\ge b$ y si se recorta por abajo sólo se aumenta el candidato. Para la otra desigualdad hace falta más que el control de $v$. En cualquier minimizador real $s_0$ se tiene
$$
 0\le u_t(s_0)=D_f(t)-D_k(s_0)\le D_f(t)\le a+b\le B.
$$
En el libre se puede usar la banda óptima de $s_0$ a $t$ y el mejor sufijo desde $t$, por lo que
$$
 C_k(s_0)+F_k(s_0)\ge C_f(t)+F_f(t)-u_t(s_0)
                       \ge L-20b-B\ge L-21B .
$$
Ahora (2) en $k$ garantiza que el candidato de $s_0$ queda intacto. Esto demuestra (3), incluidos los empates en los mínimos y la saturación en $\pm b$. No se requiere controlar la duración de la banda con déficit $B$.

## 3. Inversión en toda la fibra

Denoto $H_{\rm tubo}=1000Qd$ como en [125, §2]. En la desintegración del nodo $j$ se fijan el exterior de $C_f$ en $I_j$, las puntas, los $R_i$ y los terminales. La demostración de legalidad del tubo de [125, §3] por [120, (4)] sólo usa el perfil libre. Si hay una realización buena, las candidatas del tubo tienen brecha $G_f>3H_{\rm tubo}$ en $I_j$. Fuera del intervalo las primeras líneas coinciden. Como $3H_{\rm tubo}>2b+2$, [124, §§1–2] recupera el mismo $C_k$ y por inversión todos los mismos relojes hasta $k$.

En consecuencia el pago entero $E\in[0,2b]$ es común como función de tiempo físico. Al agregar a la lista un instante de la otra realización, en ausencia de marca de las primeras $k$ filas el pago es el mismo antes y después. La versión de [124, §5] permite propagar precisamente $C_k-E$. Para verificar que sirve aun si la función de entrada no es monótona, la recursión [124, (7)] distingue entrar en la última fila en el instante actual o haber entrado antes. En $t=0$ el déficit de los niveles superiores es $E(0)$ en ambas realizaciones. En [124, (6)] el intercambio de prefijos por una marca común en las filas posteriores a $k$ transporta también el corte de entrada y su pago. Al pasar a las copias de $C_k$ quitar ese pago sólo aumenta el peso porque $E\ge0$. Por tanto la inducción de [124, §4] se aplica a tope $2b$. El déficit resultante ya pertenece a $[0,2b]$. Se preserva **todo** $g^*$, también en las demás celdas, y en cada intervalo con brecha $>2b$ es constante en una misma realización.

En [125, §1] se debe ampliar la lista de funciones admitidas como lo hace [248]. La prueba de [125, §3] usa la invariancia del vector de desplazamientos en el tubo para comparar los repartos $a_j$ y $a_j-g^*(x_j)$. Los dos conteos efectivos en la zona central son viables por $b=o(d)$, y la razón binomial y el corte de $\psi$ sólo cuestan $K b/d$. Los demás $W_i$ y $\beta_i$ con $|i-j|\ge2$ son fijos por la invariancia del vector, de $C_k$ y de la trayectoria exterior a $I_j$, incluidas las puntas si hay contacto. Con esto subsisten el argumento por paridades y los multiplicadores separados de [156, (3)]. La regularidad (2) de la nota nueva puede fallar dentro del tubo. No se la condiciona ni se necesita (3) allí.

## 4. Máximos, recuperación y nodos malos

Sea $h=[F_f-F_{f,J}-e]_b$. Para $i,j\in\{0,1\}$ denoto por $L_{ij}$ el máximo real con exigencias $A$ si $i=1$ y $J$ si $j=1$. En la regularidad se verifica
$$
 \max_t\{C_f(t)-i g^*(t)+F_f(t)-j h(t)\}=L_{ij}+ia+je.
$$
En efecto en un corte libre óptimo las exigencias cuestan a lo sumo $2B$. Todo corte de un óptimo real tiene así déficit libre $\le2B$, y por (2) allí y en el óptimo libre los costos reales difieren de $ia+je$ en $\le2b$. Volviendo a comparar se obtiene déficit libre $\le4b$ en el óptimo real. La misma última cota para el máximo truncado es inmediata por los módulos de $g^*,h$. De este modo se puede aplicar (3) donde se calculan ambos máximos, sin usarla a distancia $2B$ del máximo libre. Al tomar las diferencias se obtienen los signos de [126, (4)] y $2\Phi(C_f)=D_J-e$.

Si dos perturbaciones de módulo $\le b$ dan valores distintos de $\Phi$, en los dos máximos del lado de suma mayor se pueden usar los sufijos reales por (2). Una marca común entre $f+1$ y $f+m$ permitiría intercambiar las colas y mantener la suma en el otro lado, incluidos los cargos. Al anteponer prefijos libres a los dos sufijos se tienen déficits $\le 5b+je\le5B$. Por tanto sus cortes en $f+m$ permiten aplicar (2) a la derecha y recuperar al menos $je-b$ por reoptimización, preservando la disjunción en las $m$ filas. Los déficits quedan en $\le6b$.

En particular [119, (2)] se usa con $20b$ para la disjunción derecha $\mathcal E$. El número de nodos con algún corte relevante se controla por [119, (3)] a ancho $d^2$, por $20b/d\le10\ell^{-\eta}$. En una celda que contiene tal corte y cuyos dos nodos son buenos, los dos desplazamientos coinciden con la misma constante $g^*$ en toda la celda. Las cuentas interiores quedan intactas en la trayectoria final de [125, §2]. Si un nodo malo contiene un corte relevante en $I_j$, la duplicación de [126, §2] se hace con el $C_k$ libre y el perfil de expulsiones, a costo $Kd$. Por [130, (1), §6] la probabilidad de ese suceso $\mathcal Z$ es $\le K(d/s_m)^4$. El test preservado para [119, (2)] en la derecha pide sólo la existencia de un corte de déficit $\le20b$ en un intervalo malo, y la maldad se lee a la izquierda. Resulta
$$
 \Pr(\mathcal Z\cap\mathcal E)
 \le K(b/s_m)(d/s_m)^4+O_A(\ell^{-A}).
$$
Esto paga con $L_H(d/s_m)^4$ tanto la comparación final como los pasos descartados, salvo pérdidas arbitrarias. Aquí se usa $d/s_m\le\ell^{-\eta}$. En ningún punto hay que pedir $B/s_m$ pequeño.

## 5. Selección, iteraciones y cierre

* **[152, §2] y [156, §§2–3].** Para retirar las $p=\max J-f\asymp H$ filas posteriores basta $b=o(s_m)$ en la duración de las cadenas relevantes y $d^2/w_H\le\ell^{-2\eta}$ para las particiones. Los selectores de la partición común se leen en los puntos de división externos a cada $I_j$ admisible. Esa es la razón de su invariancia. La ausencia de corte relevante en $I_j$ garantiza que al cambiar ese nodo no varían los funcionales de máximos y duración, usando las mismas modificaciones fuera de $I_j$. Se conservan así [156, (2)–(4)] con los nuevos pesos, sin condicionar los momentos en la selección.
* **[156, §4].** En [156, (5)] se conserva el factor $T_H^r$ por la suma seleccionada y $b^2/s_m$ por detección y tamaño del cambio. El término vecino de (6) se acota por el módulo $K b/d$ de un peso, con los demás índices a distancia suficiente. Como $T_H\le1$, al iterar hasta $n$ se pagan los tres términos multiplicados por $L_H$ en (1).
* **[134, §2] y [156, §5].** Se usa la definición de $\Theta$ por último cruce y canónica del sufijo. El cambio individual sigue teniendo módulo de perturbación $\le b$. Al anteponer prefijos libres el déficit de las dos cadenas es $\le2b$. La primera marca común y los casos sin encuentro se cobran en las escalas $m\le h\le p$ con $b/s_h$ por [119, (2)]. No se usa el cargo $a$ ni hay que detectar una omisión izquierda porque $Q_H=1$. La suma geométrica de $w_h/s_h=s_h$ cuesta $O(s_H)$, incluyendo $w_H/s_p$. Así subsiste [156, (7)].
* **[155, (1)] y [156, §6].** Los pesos leen hasta $f$ y la selección añade sólo los relojes desde $\max J+1$. Es un test exterior admisible tras truncar y dividir por el tope. El producto con la duración cuesta $O_\epsilon(\ell^\epsilon q_H H^{-1/3}b/s_H)$ por [156, (7)] y $|p'(\lambda)|w_H\lesssim q_H H^{-1/3}$. La esperanza del producto con el residuo centrado cuesta $O_\epsilon(\ell^\epsilon T_H q_H(H^{-2/3}+1/s_H))$. Se restan las constantes por [156, (3)] con lectura uno. Los momentos del total de marcas y las cotas polinómicas para $n$ fijo absorben las excepciones.

Como comprobación de que la ampliación tiene contenido, con redondeos enteros admisibles se pueden tomar $M\asymp\ell^2$, $H\asymp\ell^{19/10}$, $m\asymp\ell$, $d=\ell^{4/5}$ y $\eta=\xi=1/100$, con grupos centrales separados por $2m$ filas y $\zeta=c_2=1/20$. Se tiene $b\asymp\ell^{23/50}$, $T_H\asymp\ell^{-1/150}$, $B/d\asymp\ell^{1/10}$. En este ejemplo $B$ supera incluso $s_m$. La prueba emplea el tope completo sólo para el costo en las caras grandes, y la cota en la fibra corresponde a $2b$.
