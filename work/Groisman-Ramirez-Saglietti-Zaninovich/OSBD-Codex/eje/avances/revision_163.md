# Revisión independiente de [163] y del cálculo de prefijos

**Dictamen favorable.** Se justifican $J_*^->0.33412$, $J_*<-0.0435$ y $c_{\rm fis}>0.7785$. Cotejé la prueba con [145, (1), (2), (4)], [146, §§1–2], [147, §§1–2], [149, §§1–3] y [162, §§2–3]. Rehice el cálculo con una implementación independiente en memoria y confronté los resultados racionales con [el programa de prefijos](prefijos_pareja.py) y las rutinas que importa de [verificar_pareja.py](verificar_pareja.py). La cota certifica la media con signo en el límite. Las dos partes de la interacción tienen masa positiva.

## 1. Ganancias físicas y empalme en cero

En [147, §1] se muestrean los dos semiejes independientemente con desplazamientos $l_-=b$ y $l_+=b+1$. Para cada $b$ fijo, [146, (3)] a tasa uno, aplicada sucesivamente a cada nivel entero, implica $P-T_2\to+\infty$ casi seguramente. El reloj superpuesto conserva tasa cuatro. Los máximos de ganancias relevantes se pueden leer en las palabras infinitas y el funcional con piso se estabiliza como en [147, §2].

En el pasado la primera marca en tiempo físico es la más lejana al origen. Por [145, (4)], las caras aportan $-P^-(t)+Q^-(s)$ a una palabra unilateral de radios extremos $s\le t$, y el orden saliente es $j,i$. En el futuro aportan $Q^+(s)-1-P^+(t)$, con orden $i,j$. Si hay marcas interiores en las dos mitades, aportan exactamente $-P^-(t_-)-1-P^+(t_+)$. Los dos $Q$ desaparecen porque la primera marca pertenece al pasado y la última al futuro. La ausencia de marcas interiores simultáneas con otras letras vale también bajo las transformadas por la densidad en cada horizonte finito.

Antes del piso, con los superíndices de semieje de [163, §2], obtuve las fórmulas exactas
$$
\begin{split}
 x&=\max(U_2^-,U_1^+-1,V_2^-+V_1^+-1),\\
 y&=\max(U_1^-,U_2^+-1,V_1^-+V_2^+-1),\\
 z&=\max\big(U_{12}^-,U_{12}^+-1,V_2^-+V_2^+-1,
                         V_{12}^-+V_2^+-1,V_2^-+V_{12}^+-1\big).
\end{split}
$$
En efecto, para las dos filas, al atravesar el origen hay que empezar físicamente en $i$ y terminar en $j$. En cada lectura desde cero se termina en $N_2$. Usar la clase $12$ en ambos lados exigiría volver de $j$ a $i$ al cruzar cero. [163, (2)] agrega esa opción incompatible a un máximo superior. La desigualdad puede ser estricta, como se ve con la palabra saliente $N_1,N_2$ a ambos lados, que da $z=2$ y cota tres. Es el sentido correcto para garantizar $z<h$.

## 2. Niveles y multiplicidades

Si $z<h\le m=\min(x,y)$ con $h\ge0$, se tiene $x,y\ge0$ y $\bar z=\max(z,-b)<h$ para $b\ge1$. En ambos órdenes y con $G\le b$, [145, (2)] da $F_b^-=m-\bar z$. El número de enteros seleccionados es a lo sumo el de $(\bar z,m]$, incluso si falta la clase de ambas visitas. Esto verifica [163, (3)] sin perder el nivel cero ni pagar dos veces la misma unidad de ganancia.

En los tres productos de [163, §3] las dos clases puras alcanzan $h$ por el pasado, por el futuro descontado o por $j$ en el pasado e $i$ en el futuro, respectivamente. Cada $U_{12}$ descontado cuando corresponde es $\le h-1$. El término transversal de (2) tiene las cotas respectivas
$$
       h+0-1,\qquad -1+(h+1)-1,\qquad (h-1)+h-1.
$$
La tercera vale $\le h-1$ para $h=0,1$ como se requiere. A nivel fijo el primer producto se distingue por $U_2^-=h$ y entre los otros dos el segundo se distingue por $U_2^+=h+1$. La disjunción entre niveles sería falsa en general. Por ejemplo, los prefijos salientes $N_1$ y $N_1,N_1$ cumplen la tercera condición tanto a cero como a uno. El cobro de ambos niveles está cubierto por (3).

El $G$ de [145] es $\le 2N$ en los subeventos finalmente usados. Dentro de un prefijo de longitud $n$ se tiene $Q(s)+k\le n$ por tratarse de letras distintas, y el test de continuación deja las nuevas ganancias por debajo de $h$. En los lados complementarios las cotas son de a lo sumo cinco. Las fórmulas anteriores y $V_e\le U_e$ controlan también las clases puras transversales. Así $b\ge100$ basta con $N=27$.

## 3. Continuación infinita con dos barreras

En una palabra libre de $m$ pasos desde $e$, sea $\tau$ la primera muerte por $a<0$ y $\xi$ el primer cruce de $c<f$. Para $e$ legal y $f\ge1$, la masa perdida por la segunda restricción hasta $m$ es
$$
 \mathbb E_e[\mathbf1_{\{\xi\le m<\tau\}} H(e_m)]
   =\sum_{r=1}^m\mathbb E_e[\mathbf1_{\{\xi=r<\tau\}}H(e_r)]
   \le H[f-1].
$$
La igualdad usa la armonicidad con muerte de [146, §1] durante $m-r$ pasos. Al primer cruce vivo las tres coordenadas son $\le f-1$, y los tiempos de primera salida son disjuntos bajo la ley libre. Una muerte simultánea aporta cero. Para $f=0$ no se pierde masa adicional. Al restar de $H(e)$ y tomar parte positiva se obtiene $R_0$. Se puede imponer primero la doble barrera durante $L$ pasos y repetir la cota desde el estado alcanzado. Esto da [163, (4)] hasta cualquier horizonte $m\ge L$ y luego hasta infinito por continuidad decreciente bajo la medida finita de la transformada.

En la comparación tras un prefijo fijo legal de $k$ letras, cada continuación libre de longitud $m$ que satisface el ensayo aporta a $\mathcal M_l$ el peso $4^{-k-m}H(e_m^{\rm real})$. Las actualizaciones de [146, §1] son crecientes en el vector de holguras, incluso las de arrastre, que se escriben con mínimos. El proceso real domina al de prueba en cada instante por [159, §2]. De ahí que siga vivo y que el peso domine $4^{-k-m}H(e_m^{\rm prueba})$. Se suma y se pasa al límite para $l$ fijo. Queda exactamente $4^{-k}R_L(e,f)$ como minoración, sin otro factor de normalización ni comparación entre probabilidades condicionales de dos transformadas distintas.

Para $A_h,D_h$, hasta $n\le27$ la primera coordenada sin desplazar nunca puede ser inferior a $-27$. El desplazamiento original garantiza legalidad. Desde $a(n)=-h$, la letra adicional $P$ y el traslado común $h-1$ dan $(0,a_2(n)+h,c(n)+h)$. La diferencia con el estado real desplazado es $(l+1-h)\mathbf 1$ a favor de éste. El ensayo impone $P-T_2\ge1-h$ y, al exigir $c^{\rm prueba}\ge\max(0,h-1)$, también $P-Q\ge0$. Para $h\ge2$ se necesita la segunda barrera. Para $h=0$ la primera implica incluso $P-Q\ge1$. Toda palabra con marca nueva tiene una última marca saliente nueva y su ganancia se acota allí por $T_2-P\le h-1$. El paso $n$ queda como última visita a $-h$. Por ello las continuaciones cobradas para dos longitudes diferentes son disjuntas, aunque se siga propagando la multiplicidad de un prefijo aceptado.

## 4. Lados complementarios

Al inicializar $(Q,T_1,T_2)$ en $(-r,0,0)$, el nuevo $T_2$ es $\max(T_2-r,\widehat T_2)$. Al comenzar por $Q$ se descuenta $r$, y empezando por cualquiera de las otras dos longitudes se permite exactamente la subpalabra sin $Q$, incluida la vacía. Esto se conserva con las cuatro actualizaciones. La supervivencia desde $(0,0,r)$ da por tanto $U\le r$ y $V\le0$ al evaluar en cada última marca. Para $B_h$ se toma $r=f=h$. Para $C_h$, $h\ge2$, una primera $P$ deja en la cola $r=h-1,f=h-2$, que permite $P-Q\ge-1$. Reponer la primera $P$ garantiza el orden, baja las dos cotas en uno y cuesta un factor $1/4$. La dominación del estado de prueba se cumple para ambos $l$.

Para $C_1$, $U\le-1$ implica $V\le-1$. Con el orden exigido, [149, (3)–(4), (6)] da la masa $p_1=1/(4-G_4)$. Verifiqué además la minoración de forma directa. Desde el origen sin desplazamiento se pide $P$, y a partir de la diagonal uno se ensaya el proceso trasladado a cero hasta su primera muerte. Si muere por $Q$ en alguno de los primeros 60 pasos, vuelve el proceso original a la diagonal cero, pues esa muerte exige las tres coordenadas trasladadas iguales a cero justo antes de la caída. Se puede repetir este ciclo y terminar con $P$ seguido de $P-T_2\ge1$ para siempre. En las marcas interiores siempre se tiene $P-T_2\ge1$, y en todas las marcas $P-Q\ge0$. Los casos con distinto número de ciclos son disjuntos por la última visita a cero. La continuación final tras $P$ se minora por el ensayo desde cero de masa uno. La suma da al menos
$$
       \frac14\sum_{j\ge0}
             \left(\frac{d_{60}}{4^{61}}\right)^j
                   =\frac1{4-d_{60}/4^{60}}=\gamma_1.
$$

## 5. Recurrencias y verificación independiente

En la rutina de $D_h$, un paso $N_1$ incrementa $T_1$ y su nuevo valor se alcanza usando esa letra. Un paso $N_2$ hace lo mismo con $T_2$ y cubre exactamente las dos clases que terminan en $N_2$. Por eso en el primero se registra el éxito con $a_2\le-h$, y en el segundo se descarta con $a\le-h$. Descartar con ese último criterio también en $N_1$ excluiría testigos legítimos. Para $A_h$, los tres déficits terminales separados conservan las clases incluso en empates. En $N_2$ se incorpora la marca a $Q$ o la clase $2$ para el valor puro, y a $1$ o $12$ para el mixto. Los descartes $v<-h$ y $z'\le-h$ tienen la desigualdad correcta. Las dos banderas conservan los éxitos anteriores aunque luego suba $P$. El infinito del programa se usa sólo para clases ausentes. Todos los valores finitos son enteros.

Reproduje la salida con `python3 -B avances/prefijos_pareja.py`. Hice también dos controles independientes.

* Enumeré todas las parejas de palabras de longitud total a lo sumo ocho con los dos órdenes exteriores. Invertí la palabra pasada y su alfabeto, agregué la caída distinguida y enumeré directamente todas las subsecuencias físicas no decrecientes, separadas por las filas interiores usadas. Hubo 224049 casos. Coincidieron las tres fórmulas exactas del §1, las inclusiones y la disjunción dentro del nivel. En 3080 casos la cota superior de $z$ era estricta y en 1451 se cobraba más de un nivel. Comprobé la desigualdad ponderada con pisos $-1,-4,-100$ cuando $G\le b$.
* Recalculé todas las masas conjuntamente para $A,D$ con un estado de siete componentes. Guardé $P-Q$, los tres mejores conteos de clase menos el $P$ actual y los tres máximos históricos de ganancia. Para la selección de niveles reemplacé cada máximo histórico $u$ por $\max(u,-1)$ y además apliqué el tope superior cinco al de la clase $1$. Estos cambios preservan las comparaciones con los umbrales de aceptación. Descarté si el orden se rompía, si la clase $2$ había superado cinco o si $12$ había alcanzado cinco. Los niveles se seleccionaron al leer cada prefijo, sin banderas específicas de $A,D$. En la longitud 27 quedaron 2547496 estados. A cada estado de prueba aceptado le acumulé la multiplicidad por $4^{27-n}$ y propagé las masas **hacia adelante** por las cuatro letras durante 35 pasos con las dos barreras. Al final usé $(H-H[f-1])_+$ y dividí por $4^{63}$. Para $B,C$ usé sus estados iniciales, con los divisores respectivos y el cálculo separado de $\gamma_1$.

Para este cálculo usé, separando [146, (1)] en $v\le a$ y $v>a$,
$$
 H(a,d,c)=(c+1)\binom{a+2}{2}-2\binom{a+2}{3}
      +(a+1)\frac{(d-a)(2c+1-a-d)}2 .
$$
La propagación desde cero hasta longitud 60 con $f=0$ reprodujo los dos enteros de [162, §2] y dio $4^{60}$ como suma de los pesos armónicos antes de normalizar. Las veinte entradas no nulas de [163, §7] coincidieron con la implementación original antes del redondeo. La suma de las minoraciones racionales antes de redondearlas quedó entre $0.33412878509875$ y $0.33412878509877$.

## 6. Cierre y alcance del signo

Al integrar por niveles se obtienen $\alpha_h\beta_h$, $\gamma_{h+1}\alpha_{h+1}$ y $\delta_h\delta_{h+1}$ en los rangos de [163, §3]. Se aprovecha la independencia de las palabras bajo la medida producto. En la última frase de §3 «la misma masa» puede precisarse como «la misma cota inferior de masa». Es la minoración común para ambos desplazamientos la que se usa en (6), como aclara §7.

Tras truncar cada factor hacia abajo a siete decimales obtuve exactamente $33412833769911/10^{14}$. Es una minoración de la integral con las continuaciones infinitas para todo $b\ge100$. Se pasa después al límite de [147, (1)]. Con [162, (2)], $J_*<0.290595-0.33412=-0.043525$. De [149, §3] y [148, (1)] se sigue $c_{\rm fis}>0.7785$. En [157, (1)] la interacción se resta del costo individual, de modo que la corrección a ese costo es positiva a orden $\lambda^{-2}$ por [160, (1)]. La corrección correspondiente en la altura de forma tiene signo opuesto.
