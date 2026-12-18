# Signo estricto de la interacción entre dos filas vecinas

**13 de diciembre de 2026.** Comparamos las dos partes de [147, (1)]. Una causa del signo negativo es que las dos omisiones por separado se pueden realizar con ganancia alta pero para pasar por ambas filas hay que recoger las marcas interiores en orden. Las dos optimizaciones que omiten una fila pueden usar el orden opuesto. Contaremos familias de estos sucesos con una estimación inferior para su prolongación a tiempo infinito.

## 1. Resultado

Con las convenciones de [147, §1], [148, §1] y [162, §3],
$$
       J_*^->0.33412,\qquad J_*<-0.0435,\qquad
                    c_{\rm fis}>0.7785.                           \tag{1}
$$
En la descomposición de [157, (1)] el término de las vecinas aumenta en consecuencia el costo medio por encima del centro individual a orden $\lambda^{-2}$. El signo en (1) concierne a $c_i+c_{i+1}-D_{\{i,i+1\}}$ después de normalizar y tomar el límite como en [160]. Por [162, (3)] las dos partes tienen masa estrictamente positiva.

Tomamos $\mathcal M_b\otimes\mathcal M_{b+1}$ de [162, §3], con $b$ entero suficientemente grande, en dos semiejes independientes. Usamos las leyes por saltos. Hay infinitas letras y bajo estas transformadas $P-T_2$ tiende a $+\infty$ casi seguramente en ambos lados por [146, (3)] a tasa uno. Se puede hablar así de las ganancias de palabras finitas de cualquier longitud en los semiejes y de $F_b(\infty)$ por [147, §2].

## 2. Clases unilaterales

En el orden desde el origen usamos $N_1=j,N_2=i$ en el pasado y $N_1=i,N_2=j$ en el futuro. En cada lado sean $U_1,U_2,U_{12}$ las ganancias máximas en las clases no vacías que usan sólo $N_1$, sólo $N_2$ o las dos en orden, con valor $-\infty$ si falta la clase. Para cada palabra interior de $k$ letras desde radio $s$ hasta radio $t$ la ganancia usada aquí es
$$
                         Q(s)+k-P(t).
$$
Se toman los límites desde el interior de la palabra en sus puntas, que son marcas de $N_1,N_2$. Se define también $V_1,V_2,V_{12}$ omitiendo el sumando $Q(s)$ en los mismos máximos. Así $V_e\le U_e$. No hemos descontado todavía la unidad del futuro.

Bajo el orden exterior en cada lado, las ganancias físicas $x,y,z$ de [145, §1] son los máximos entre palabras en el pasado, en el futuro con una unidad descontada, y las que atraviesan el origen. Si una palabra usa marcas interiores en ambos lados, las dos ganancias se suman **sin** los sumandos $Q$ y con una unidad descontada. Esto sigue sustituyendo [145, (4)] en [145, (1)]. Si además la palabra usa ambas filas, las dos partes terminan necesariamente en $N_2$ en sus orientaciones respectivas, pues la marca más temprana está en $i$ y la última en $j$. Por lo tanto
$$
        z\le\max\{U_{12}^-,U_{12}^+-1,
                                 V_*^-+V_*^+-1\},\qquad
                  V_*=\max(V_2,V_{12}).                            \tag{2}
$$
En el último máximo no es necesario que las dos elecciones sean compatibles. Aquí los superíndices $-,+$ designan los semiejes.

En el evento de los dos órdenes y $G\le b$, escribiendo $m=\min(x,y)$, tenemos
$$
               F_b^-(\infty)\ \ge\
                        \sum_{h=0}^5\mathbf1_{\{z<h\le m\}}.       \tag{3}
$$
En efecto si algún sumando vale uno, $m\ge0$ y aun con el piso $-b$ en $z$ el negativo del funcional es $m-\max(z,-b)$. Este número es al menos la cuenta de los enteros indicados, incluso cuando $z<0$. Las tres familias que usaremos para cada $h$ se separan sólo dentro de ese nivel.

## 3. Familias para un nivel entero

Se impone siempre el orden exterior del semieje correspondiente. Usamos los siguientes nombres para condiciones de un solo lado, con $U=\max_e U_e$, $V=\max_e V_e$.

* $A_h$ pide $U_1\ge h$, $U_2=h$ y $U_{12}<h$.
* $D_h$ pide $U_1\ge h$ y $\max(U_2,U_{12})<h$.
* $B_h$ pide $U\le h$ y $V\le0$.
* Para $h\ge1$, $C_h$ pide $U\le h-2$ y $V\le-1$.

En (3) se incluyen los siguientes productos, primero el pasado y después el futuro.
$$
  (A_h,B_h)\quad(0\le h\le5),\qquad
  (C_{h+1},A_{h+1})\quad(0\le h\le4),\qquad
  (D_h,D_{h+1})\quad(h=0,1).
$$
Se tomarán subeventos de $A,D$ con cota superior fija en las ganancias, de modo que $G\le b$ para $b$ grande. Verificamos la inclusión.

1. En $(A_h,B_h)$ las dos palabras puras del pasado dan $m\ge h$. En (2) los máximos de ambas visitas en cada lado dan a lo sumo $h-1$ después del descuento en el futuro, y $V_*^-\le h$, $V_*^+\le0$.
2. En $(C_{h+1},A_{h+1})$ las dos palabras puras del futuro dan $m\ge h$ después del descuento. Tenemos $U^-\le h-1$, $U_{12}^+\le h$, $V_*^-\le-1$, $V_*^+\le h+1$, así que también $z<h$.
3. En $(D_h,D_{h+1})$ el pasado proporciona la palabra de $j$ y el futuro la de $i$. Ambos valores son $\ge h$ con el descuento. En (2) se tiene $U_{12}^-\le h-1$, $U_{12}^+\le h$ y $V_*^-+V_*^+-1\le(h-1)+h-1\le h-1$ porque $h\le1$.

En el primer producto $U_2^-=h$ y en los otros dos $U_2^-<h$. En el segundo $U_2^+=h+1$ y en el tercero $U_2^+<h+1$. Esto prueba la disjunción por nivel. Las ganancias del futuro llevan un descuento de una unidad. Por ello el segundo producto del nivel $h-1$ usará la misma cota inferior de masa de $A_h$ que el primero del nivel $h$.

## 4. Una barrera adicional en el orden exterior

Escribimos $H=H_1$ para la función de [146, (1)]. En la evolución libre de [146, §1] desde un estado ordenado cualquiera $e=(a,a_2,c)$ imponemos dos restricciones para siempre,
$$
                        a\ge0,\qquad c\ge f ,
$$
con $f\ge0$ entero. La masa hasta el paso $n$ se obtiene multiplicando la probabilidad libre con las dos restricciones hasta ese paso por $H$ del estado terminal, antes de integrar. Equivale a multiplicar por $H(e)$ la probabilidad en la transformada desde $e$. Para todo $L\ge0$ la masa hasta infinito tiene cota inferior $R_L(e,f)$ computable así. Se da valor cero para $a<0$ o $c<f$ y en el resto
$$
 \begin{split}
   R_0(e,f)&=(H(e)-H[f-1])_+,\qquad H[-1]=0,\\
   R_{L+1}(e,f)&=\frac14\sum_{w\in\{Q,N_1,N_2,P\}}R_L(e^w,f),
 \end{split}                                                       \tag{4}
$$
donde $e^w$ es el sucesor. En efecto de la masa sin la segunda restricción sólo se pierde en la primera llegada a $c=f-1$ sin muerte. Allí $H$ está acotada por $H[f-1]$ y la suma de las probabilidades libres de esas primeras llegadas es a lo sumo uno. Se usa la armonicidad hasta cualquier horizonte finito para evaluar la continuación de cada pérdida y luego se pasa al límite. Esto prueba la cota en $L=0$ y se puede aplicar después de $L$ pasos legales. Para $f=0$ la fórmula da $H(e)$.

La comparación vale también como minoración en $\mathcal M_l$ tras un prefijo de $k$ letras viable con el desplazamiento $l$. Si el estado real desplazado domina coordenada a coordenada al estado $e$ de prueba, al continuar con las mismas letras se conserva esa dominación por [159, §2]. Por (1) de [146], en cualquier horizonte la masa que cumple las dos restricciones **del proceso de prueba** es al menos la del proceso de prueba multiplicada por $4^{-k}$. Se pasa al límite decreciente como en [162, (4)]. En particular basta multiplicar por $4^{-k}$ la cota (4) si las restricciones del proceso de prueba garantizan las condiciones deseadas en las letras originales.

## 5. Masa de los prefijos de $A_h,D_h$

Usamos $l=b$ o $b+1$, $N=27$, $L=35$ y $b\ge100$. Para cada longitud $0\le n\le N$ tomamos los prefijos que satisfacen $A_h$ o respectivamente $D_h$ **hasta** $n$, con estado sin desplazar $\mathbf d(n)=(a,a_2,c)$ de [162, §3] y $a=-h$. Agregamos una letra $P$ y exigimos desde allí $P-T_2\ge1-h$ y $P-Q\ge0$ para siempre. En consecuencia ninguna ganancia unilateral de una palabra con nuevas marcas interiores llega a $h$, pues al terminar dicha palabra su ganancia es a lo sumo $T_2-P$. Así se conservan las condiciones de $A_h,D_h$, y las ganancias no superan $N$ para los niveles usados. Los sucesos para prefijos de distinta longitud son disjuntos. El paso $n$ es la última visita de $a$ al nivel $-h$.

Tras el paso adicional, al sumar $h-1$ a las tres coordenadas sin desplazar se obtiene el estado de prueba
$$
                 e=(0,a_2+h,c+h),\qquad f=\max(0,h-1).
$$
Su primera coordenada no negativa equivale al requisito sobre $P-T_2$ y su tercera $\ge f$ garantiza el orden exterior. Para $h\ge2$ es importante exigir esta segunda condición. La primera por sí sola permitiría $P-Q<0$. Como el prefijo con el desplazamiento original $l$ es legal y el estado desplazado domina a $e$, por §4 cada prefijo aporta al menos
$$
                          4^{-n-1}R_L(e,f).                        \tag{5}
$$
Denotemos por $\alpha_h,\delta_h$ las sumas de (5) para $A_h,D_h$ respectivamente.

Explicamos las recurrencias del conteo, con reglas de descarte diferentes de la regla de muerte en [146]. Para $\delta_h$ se usa el estado $\mathbf d$ y una bandera inicialmente falsa. Se descarta todo paso a $c<0$, y toda letra $N_2$ que deje $a\le-h$. En cada $N_1$ se enciende la bandera si $a_2\le-h$ después del paso y en adelante se mantiene encendida. La prueba de aceptación es $a=-h$ y bandera encendida. En efecto en cualquier $N_1$ el nuevo $T_1$ es el mejor conteo de una palabra que usa esa letra precedida de letras de $Q,N_1$ en orden. Al llegar $N_2$ el nuevo $T_2$ es el mejor conteo de una palabra con esa marca final, haya o no usado $N_1$. Así se controlan exactamente $U_1$ y $\max(U_2,U_{12})$. No se descarta un prefijo por tener transitoriamente $a<-h$ tras $N_1$.

Para $\alpha_h$ se separan las clases. Con $c=P-Q$ se llevan tres déficits terminales $u,v,z'$ iniciados en $+\infty$. Cada uno es $P$ actual menos el mejor conteo con el prefijo de $Q$ permitido y marcas interiores de la clase $1,2,12$, en ese orden de variables. Se actualizan de la manera siguiente.

* $P$ suma uno a $c,u,v,z'$ y $Q$ resta uno sólo a $c$.
* $N_1$ pone $u=\min(c,u)-1$.
* $N_2$ pone $v=\min(c,v)-1$, $z'=\min(u,z')-1$.

Estas fórmulas provienen de adjuntar la marca al mejor prefijo de las clases admisibles. Se descarta $c<0$ y en los pasos de $N_2$ se descarta $v<-h$ o $z'\le-h$. Se ponen dos banderas permanentes al alcanzar $u\le-h$ en $N_1$ y $v=-h$ en $N_2$. Se acepta si ambas se encendieron y $a=-h$, donde
$$
                 a=\min(c,u,v,z'),\qquad a_2=\min(c,u).
$$
Así se controlan también las dos desigualdades diferentes de $A_h$ sobre las clases que terminan en $N_2$. Para cada uno de los conteos se parte con multiplicidad uno en el estado inicial y cada transición no descartada envía la multiplicidad completa al sucesor, aun si se aceptó el prefijo para el cálculo de (5).

## 6. Masas para el lado complementario

Para $B_h$ usamos el proceso de §4 desde $(0,0,h)$ con $f=h$. Su tercera coordenada es $P-Q+h$ y la primera es
$$
              P-\max\{T_2-h,\widehat T_2\},
$$
donde $\widehat T_2$ es el mejor conteo sin letras de $Q$, incluyendo el conteo cero. En efecto se inician los niveles de $Q,T_1,T_2$ en $-h,0,0$. Al maximizar se parte del primero con penalidad $h$ o de los otros sin penalidad, en cuyo caso sólo se leen las dos letras interiores. Esto da la fórmula, también verificable por actualización. Por lo tanto la legalidad en (4) da $B_h$ y se tiene masa al menos
$$
                     \beta_h=R_L((0,0,h),h)
$$
por la dominación inicial desde $(l,l,l)$.

Para $C_1$ se exige el orden y que toda ganancia unilateral con letras interiores sea $\le-1$, lo que da también $V\le-1$. Por [149, (3)–(4)] en un solo lado y [149, (6)] la masa es $p_1$. Usamos como cota inferior $\gamma_1=1/(4-d_{60}/4^{60})$ con el entero de [162, §2]. Para $h\ge2$ imponemos una primera letra $P$ y tomamos en las letras posteriores el proceso desde $(0,0,h-1)$ con $f=h-2$. Con los conteos sin esa primera letra esto garantiza $P-Q\ge-1$, ganancia unilateral a lo sumo $h-1$ y ganancia sin $Q$ a lo sumo cero. Al volver a incluir el primer $P$ se obtienen exactamente las desigualdades suficientes para $C_h$, pues se suma uno al primer hueco exterior $P-Q$ y se resta uno a todas las ganancias interiores. El estado original con desplazamiento después del primer $P$ domina al de prueba. Así usamos
$$
             \gamma_h=\tfrac14 R_L((0,0,h-1),h-2)
                         \qquad (2\le h\le5),\quad \gamma_0=0 .
$$

## 7. Suma exacta y límite

En cualquiera de los productos de §3 así restringido, $G\le 2N$ por la cota unilateral de cada lado y el descuento de las palabras que atraviesan el origen. Tenemos $2N\le b$. Por (3) y la independencia de los lados en la medida producto, para todo $b\ge100$,
$$
 H_1[b]H_1[b+1]\mathbb E_{1;b}F_b^-(\infty)
    \ge \delta_1(\delta_0+\delta_2)
                   +\sum_{h=0}^5\alpha_h(\beta_h+\gamma_h).       \tag{6}
$$
En la suma de los segundos productos se cambió el índice $h$ por $h+1$. No se mezclaron masas con desplazamientos distintos de los prescritos para cada lado. Cada cota inferior unilateral se estableció para ambos desplazamientos.

El cálculo de (4)–(5) se reproduce con `python3 -B avances/prefijos_pareja.py`. Para comprobarlo basta almacenar $4^L R_L$ en (4), y en (5), al aumentar $n$ en una unidad, multiplicar la suma acumulada por cuatro y añadir los valores enteros de los nuevos prefijos aceptados con sus multiplicidades. El divisor final es $4^{N+1+L}$. Los siguientes enteros son las cotas **hacia abajo** tras multiplicar por $10^7$.
$$
\begin{array}{c|rrr|r}
 h&\alpha_h&\beta_h&\gamma_h&\delta_h\\ \hline
 0&325690&10000000&0&1464499\\
 1&844069&16761780&2692453&2605941\\
 2&133620&22218193&5000000&1769940\\
 3&34337&26652975&7178199&\\
 4&9854&30131979&9043577&\\
 5&2819&32637859&10593668&
\end{array}
$$
Sustituidos con su escala en (6) dan $33412833769911/10^{14}>0.33412$. Primero se estableció la estimación para la continuación infinita, y sólo el costo de esa estimación se calculó con palabras de longitud acotada. Pasamos a $b\to\infty$ por [147, (1)] para obtener la primera parte de (1). La segunda usa $J_*=J_*^+-J_*^-$ con (2) de [162]. La última usa $c_{\rm ind}>0.735$ de [149, §3] y [148, (1)].
