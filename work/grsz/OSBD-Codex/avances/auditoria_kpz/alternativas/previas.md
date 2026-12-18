# Ruta original de III.64–71 y III.75

Reconstrucción de contraste. Todas las pruebas de esta nota valen sin (CU). Las cotas son locales en la pendiente interior. Las versiones y las páginas de las fuentes se registran en el grafo. Tras la reconstrucción se cotejaron las cuentas con la [segunda lectura](../lecturas/preliminares.md) y con el control heredado de forma, sólo en estos capítulos. El núcleo usa una ruta más corta a través de (Balance-umbral) y (Dos-actividades). El método de bajas frecuencias de III.64, por ejemplo, sirve para la presión subcuadrática y no es premisa de la comparación temporal.

## 1. III.64. Energía en la codificación por bits

En una caja de lados $O(L)$, sea $B_D=1+N_D+\sup|\eta_i|$ en la celda unitaria de fila $i$ y tiempos $[k,k+1)$, incluyendo límites por izquierda. (Testigo) aplicado al comienzo y antes de las marcas de $i-1,i$ en las dos filas, con (Inserción), controla también el supremo. El módulo posterior a un salto se domina por la suma de los dos módulos previos más uno. Para todos los umbrales diádicos $z$ grandes agrupamos los ensayos y los excesos del conteo según el diádico superior $R$ de la mayor de las cantidades duración y $z$. Cada grupo tiene probabilidad $\le C e^{-dR^{2/9}}$ por unión sobre $O(1+\log R)$ umbrales, y se determina en la vecindad de radio $O(R)$ de la celda. Se obtiene
$$
 B_D^p\le C_p\left(1+\sum_R R^p\mathbf1_{E_R(D)}\right).
$$
Los errores nulos en consultas aleatorias se eliminan por (Inserción) usando la información estrictamente anterior a cada marca.

Sobre cadenas de celdas distintas, monótonas en ambas coordenadas elegidos sus sentidos, $CR^2m$ activas implican $m$ con recintos disjuntos por extracción sucesiva. La probabilidad está acotada por
$$
         [C(1+L/m)^2\sup_D\mathbb P(E_R(D))]^m
$$
contando listas monótonas con repeticiones de cada coordenada. Sea $P_0>p+3$. Hasta $L^{1/P_0}$ tomamos $m=\lceil L/R^{P_0}\rceil$. Por encima de una escala fija y hasta $L^{1/(2P_0)}$ la base es $\le1/2$ y $m\ge\sqrt L$. Después la base es menor que cualquier potencia inversa de $L$. Más allá de $L^{1/P_0}$ unimos sobre toda la caja. Las escalas fijas cuestan $O(L)$ por la longitud de la cadena. Las restantes suman $O(L\sum_R R^{p+2-P_0})$, salvo probabilidad menor que cualquier potencia inversa. El mismo cálculo permite añadir pesos locales de alcance fijo con momentos de cualquier orden usando Markov con orden arbitrario en la agrupación.


Para la martingala inversa $F=V(A_L)-V(A)-jL$ con soporte inicial de diámetro $\le L^K$, usemos los bits de una uniforme para el cuantil de Poisson en cada celda y de uniformes independientes para las posiciones. Invertimos uno por vez con diferencia $\partial_e$. Por simetría y Jensen se pagan a lo sumo dos veces las pérdidas positivas y sus cuadrados en el máximo antes de promediar la entrada independiente. La elección de un ganador de esa realización basta para todos los bits. Si al cambiar el bit el máximo baja, el ganador cobra en la celda, y la pérdida es a lo sumo la de borrar esa celda. Por contracción se pierde a lo sumo la suma de los incrementos originales allí, $\le B_D^2$.

Los bits relevantes del cuantil se cuentan por el logaritmo inverso de la distancia al borde del intervalo, que dada la cuenta $n$ tiene longitud $e^{-1}/n!$ y posición uniforme. En las posiciones de una marca se requiere poder alterar su orden con otra de la propia fila o las dos vecinas en la unidad. La separación mínima inferior a $2^{-q}$ cuesta $\le 2m^2 2^{-q}$ dado el conteo total $m$ de las tres celdas. El número relevante $K_D$ tiene entonces momentos de cualquier orden y alcance fijo. Las dos energías sumadas se pagan sobre una sola cadena con peso $C(K_D^2+B_D^8)$. Al tomar hasta $O(1+L^K)$ cajas de radio $3L$ alrededor de posibles destinos sirven las estimaciones anteriores y en su fallo la norma dos de la suma sobre las cajas enteras es polinómica. Para radios de alcance entre $mL$ y $(m+1)L$, $m\ge3$, la misma suma sobre las cajas ampliadas tiene norma dos polinómica en $m,L$ y la probabilidad es $\le C(1+L^K)e^{-dmL}$. Cauchy–Schwarz da
$$
                  \sum_e\mathbb E(|\partial_e F|+|\partial_e F|^2)\le C_K L.
$$

## 2. Traslación y transferencia de la varianza

Al vaciar una celda, la pérdida media se calcula integrando de cero a uno el costo de inserción a intensidad variable, por la serie de Poisson, primero para un máximo truncado y luego por monotonía de las diferencias al elevar el techo. La densidad de la ley a intensidad menor es $\le e$ respecto de la original. A intensidad uno, dado lo revelado hasta el instante de prueba en la lectura inversa, el incremento medio por inserción es $p_i$ por cancelación de las derivas futuras. Para una banda temporal unitaria la suma de los costos de vaciar las celdas es por tanto $\le e j$ por (Masa). La primera norma del efecto de cada bit se acota por dos veces el costo de su celda por la misma comparación de pérdidas.


Los máximos directos $G,G'$ con el mismo soporte y su trasladado una fila a la derecha satisfacen $(1-e^{-1})\mathbb E(G-G')^+\le j$ porque, si suena el vecino derecho del ganador en la unidad siguiente, el segundo máximo alcanza al primero. El incremento medio en esa unidad es $j$ y $\mathbb E(G-G')=r$. Por Jensen y telescopía, $\|F_l-F\|_1\le C|l|$ para una traslación de $l$ posiciones, incluyendo los centros. Sea $f$ el promedio de $m=\lfloor L^{1/4}\rfloor$ traslaciones consecutivas desde cero. Interpolando con la cuarta norma $O(\sqrt L)$ de (Techo) resulta $\|F-f\|_2^2\le C m^{2/3} L^{2/3}$. A cada bit la primera norma del cambio en $f$ es $\le2e j/m$ porque las $m$ contribuciones corresponden a celdas distintas de una misma banda. Así
$$
        \sum_e\|\partial_e f\|_1^2\le C_K L/m,\qquad
        \sum_e\|\partial_e f\|_2^2\le C_K L .
$$
En Walsh el operador con multiplicador $3^{-|S|/2}$ lleva $L^2$ a $L^4$ con norma uno. En un bit se comprueba por $\mathbb E(a+\epsilon b/\sqrt3)^4\le(a^2+b^2)^2$ para un signo simétrico. Se aplica en el último bit, luego triangular en segunda norma a la suma de cuadrados e inducción en los demás. Por aproximación y dualidad sirve de $L^{4/3}$ a $L^2$ en el producto numerable. La inversión del bit da factor dos para $e\in S$. En consecuencia
$$
 4\sum_{1\le|S|\le q}\widehat f(S)^2\le
  3^q\sum_e\|\partial_e f\|_1\|\partial_e f\|_2\le C_K3^q L/\sqrt m.
$$
La cola cuesta $O_K(L/q)$ por la segunda energía. Tomamos $q\sim\log m/(4\log 3)$ y obtenemos $\operatorname{Var}F\le C_K L/\log L$. Se cotejó el antecedente de [Benjamini, Kalai y Schramm, v5, §§3–4, (13)](https://arxiv.org/pdf/math/0203262v5) para la interpretación del multiplicador, aquí deducida directamente.


Sean $P(b,r)$ la presión del máximo afín $W_t$ y $L_c(b)$ la del premio puntual, en ambos casos con peso exponencial $e^{bH}$ que vale cero en inaccesibilidad, $b>0$. Se tiene $P=\sup_t t^{-1}\log\mathbb E e^{bW_t}$ por concatenar óptimos y límites por superaditividad, usando la cota de (Martingala) por Jensen, ya que $W_t\le V(A_t)$ con lista terminal de una sola fila cero. Para $L_c$ se toma primero el supremo sobre la recta de pares $(n/c,n)$ y después se encierra cualquier secuencia mediante extensiones hacia y desde la recta de duración asintótica $\epsilon t$, con razón de avances tendiente a $c$. Los complementos tienen peso medio al menos la probabilidad de acceso, tendiente a uno. Es [A], líneas 1247–1256.

Para $L=\lceil b^{-1}\rceil$, $t=L^4$, Taylor, la sexta norma y el techo exponencial a $2b$ dan $\log\mathbb E e^{bF}\le C_K(b^2 L/\log L+b^3 L^{3/2})$ para diámetro $\le L^K$. Con $K=6$ caben todas las listas mientras el alcance desde el destino no supere $2t$. El alcance crece al leer hacia atrás. En cada losa se quita la última restricción sobre el alcance conservando la del inicio de esa losa y se aplica la cota condicional. Para pasar del tiempo $t$ a la presión usamos la suma de momentos afines sobre todos los avances enteros, submultiplicativa por descomponer según el punto intermedio y que domina el momento del máximo. Por iterar, esa suma es al menos $e^{tP}$. A tiempo $t$ la suma se paga por el momento del máximo con factor interno uno más el alcance. En la excepción de alcance mayor que $2t$, Cauchy–Schwarz con el techo a $2b$ y la cola de Poisson dan $O(e^{-dt})$ para la suma centrada. Se obtiene
$$
      0\le L_c(b)-bG(c)\le P(b,r)-bv(r)
        \le C b^2/\log(1/b)+t^{-1}\log(2t+2)
$$
a $b$ pequeño. El primer cero usa la probabilidad tendiente a uno en (Forma). La última adición se absorbe en el primer término.


## 3. III.65. Energía de una diferencia

La regla de orígenes de (Balance-umbral) es la original. La proyección de $\eta_1$ en los relojes de antigüedad $\le t$ es $V(A^0_t)-V(A^1_t)$, con listas de premios hacia los dos destinos. Las derivas se cancelan y por isometría
$$
 E(t)=\mathbb E\sum_i (p_i^0-p_i^1)^2,\qquad
 \int_0^\infty E(t)\,dt\le\operatorname{Var}\eta_1 .
$$
Además $p_i^y$ domina la probabilidad condicional de que gane $i$ para $y$ porque en ese caso la actualización agrega al menos uno al máximo.

Dentro de una franja fija $0<u\le (y-i)/t\le v<1$ que contiene las velocidades con margen, una arista estricta de índices $i,y$ exige los cuatro accesos y
$$
              H(i,y)+H(i+1,y+1)-H(i,y+1)-H(i+1,y)>0.
$$
La media del número de tales $i$ con $y=0$ es acotada. Para $t$ grande se subdivide en intervalos de ancho $\le\zeta<\min(u,1-v)/10$ y se promedia en $1\le y\le\lfloor\zeta t\rfloor$. Para cada subfranja el rectángulo de ambos índices, incluyendo los desplazados en uno, aún tiene todos los cocientes en un compacto interior. Con probabilidad $1-O(t^2 e^{-dt})$ hay acceso en todo él. Por integralidad y cruce, la suma de indicadores en el éxito está dominada por la suma de diferencias mixtas en todo el rectángulo de aristas. Se reduce a cuatro premios de norma uno $O(t)$ sobre el éxito por (Palabras). En el fallo basta el número de pares $O(t^2)$, y se divide por el número de destinos.

Sea $a_{ky}$ el indicador de que en $[k,k+R-1]$ hay tal arista hacia $y,y+1$, $M_k=\sum_y a_{ky}$. Entonces $\mathbb E M_0=\mathbb E\sum_k a_{k0}\le CR$. Si se pasa de origen $k$ a otro mayor a distancia $\le R$ y todos los orígenes intermedios están en la franja con ambos accesos, $a_{ky}=1$ por suma de las dos comparaciones de óptimos, una estricta por la regla de desempate. La probabilidad condicional $q_k^y$ de ese cambio es a lo sumo $a_{ky}p_k^y$. Para cualquier $k$, $\sum_y q_k^y\le1$ pues se pierde a lo sumo una vez. La alternativa de distancia $>R$ cuesta $\le1/R$ por la media de la separación. Salir de la franja o carecer de acceso dentro cuesta $O(e^{-dt^{1/4}})$ por (Origen) y unión.


La parte con $M_k>B$ cuesta $\le CR/B$ por traslación del costo a $k=0$ y Markov. En el resto se promedian los $p_k^l$, $1\le l\le L$, en vez de $p_k^0$. El resultado cuesta $\le jB/L$ al trasladar a destino cero y sumar los $a_{k,-l}$. El error cuesta $\le C\sqrt R L\sqrt{E(t)}$ por Cauchy–Schwarz con $\mathbb E\sum_k a_{k0}$ y la telescopía en norma dos de $p_k^l-p_k^0$ en ambiente y fila. Elegimos $B=R^2$, $L=R^3$, promediamos en $[T/2,T]$ y tomamos $R=\lceil T^{1/9}\rceil$. Entonces $\lambda_1(T)\le C T^{-1/9}$ por monotonía. El cálculo de retirada de (Extinción) con ese exponente da $O(T^{-1/12})$ al usar Hölder con norma diez y absorber el logaritmo.

## 4. III.66. Dos bloques

A tiempos terminales iguales, $F=h_0$, $G=h_m$, $Q=F-G-rm$, (Potenciales) con test $Q$ da exactamente
$$
    \mathcal P_F=Q A_F-\Psi(A_F,A_G),\qquad
    \Psi(a,b)=\tfrac12(b^2-a^2-((b-a)^+)^2).
$$
Por tanto el potencial de salida tiene media $C_m+M/2$ con $C_m=\mathbb E f_0 Q$, $M=\mathbb E f_0^2$. En (Rutas) la resta del segundo destino deja $I_{FG}$ con signo positivo y $I_{GF}=0$ por (Orden-X). Ésta reproduce también la fórmula con la marca real repuesta del original. Tomando $b=\lceil C_0\log(2+T)\rceil$ en (Niveles) a horizonte $T$ y pagando las excepciones como en (Dos-actividades), la integral cuesta $O(\log^3(2+T))$ para $1\le m\le T$. Si las amplitudes en los dos conos en $-T$ son $\le b$, la suma del costo de $\Psi$ es a lo sumo $Cb(L_0+L_m)$, en media $O(b)$ por (Masa). En el fallo de probabilidad a lo sumo $CT^{-20}$ basta $C(L_0+L_m)^2$ y (Masa-cruda). Así
$$
                  |C_m-\mathbb E Q L_0|\le C\log^3(2+T).
$$


Sean $T_i=\eta_i-r$, $w_i=\mathbf1_{1\le i\le n}-\mathbf1_{n<i\le2n}$, $Y=\sum_i w_i T_i$, $X=\sum_i w_i(f_i-j)$. El generador en los productos de gradientes a distancia $l\ge2$ da para $a_l=\mathbb E f_0T_l$ la constancia de $a_l-a_{1-l}$, cuyo límite es cero por aproximación en bandas de relojes. En el cuadrado de un gradiente da $a_0-a_1=M$. Así, con $\Gamma(l)=\sum_i w_i w_{i+l}$, $b_l=\Gamma(l)+\Gamma(l-1)$,
$$
     \mathbb E XY=M\Gamma(0)+\sum_{l=1}^{2n} b_l a_l,\qquad
     \sum_{l=1}^{2n} b_l=(\textstyle\sum_i w_i)^2=0 .
$$
Además $\sum|b_l|\le C n^2$ y $\sum|b_l-b_{l+1}|\le Cn$ por la variación cuatro de $w$. A $T=(2+n)^{200}$ la suma por partes con la cota de $C_m$ cuesta $O(n\log^3(2+n))$ más la esperanza de $L_0\sum b_l T_l$. Promediamos traslaciones $1\le y\le m=(2+n)^5$. Volver de $L_y$ a $L_0$ cuesta $C n^2 m\log T\, T^{-1/12}$ por la variación de las respuestas y la tasa de §3, bajo el corte a $C_1\log T$ de los gradientes. Lo que queda es $L_0\sum b_l m^{-1}\sum_y(T_{l+y}-T_y)$, con costo $O(n^3\log T/m)$ por los bordes y la media de $L_0$. En ambos el fallo de probabilidad $O(T^{-20})$ cuesta $O(n^2 T^{-9})$ por Hölder con las dos normas cuartas. Se obtiene $|\mathbb E XY|\le C n\log^3(2+n)$.


Para $D(t)=\int_0^t(X-cY)$, $0\le t\le n$, se tiene $\|D(t)\|_2\le C n^2$ por la cota cruda y $\mathbb E|D(t)|\le Cn^{3/2}\sqrt{\log(2+n)}$. En efecto con $k=\lfloor ct\rfloor$, $Z_i=h_i(t)-h_{i-k}(0)-jt+rk$,
$$
 J_i(t)-jt=\sum_{l=0}^{k-1} T_{i-l}(0)+Z_i,\quad
 T_i(t)=T_{i-k}(0)+Z_{i-1}-Z_i .
$$
Como $\mathbb E Z_i=0$, la comparación por la parte negativa con la semilla da $\mathbb E|Z_i|\le C\sqrt{(1+t)\log(2+t)}$. Se usa (Puntual), $G$ localmente Lipschitz y, en el fallo de acceso, $J_i\ge0$ e independencia del perfil de entrada. A duraciones acotadas basta integrabilidad. La sustitución de la integral de $X$ por las corrientes centradas ponderadas cuesta $O(\sqrt{nt})$ en segunda norma por compensación. En la integral de $cY$ la variación de $w$ deja los errores de $Z$ en orden $O(t\sqrt{(1+t)\log(2+t)})$ en primera norma. Las sumas iniciales se cancelan en $D$ salvo la fracción de paso final de costo $O(n)$.

El producto $D(t)Y(t)$ y la compensación de los saltos dan
$$
 n\mathbb E[(X-cY)Y]=\mathbb E D(n)Y(n)-\int_0^n\mathbb E D(t)\mathcal L Y(t)\,dt.
$$
Los momentos locales a $n$ fijo justifican la media nula de la integral martingala. Tanto $Y/n$ como $\mathcal L Y=\sum_i(w_{i+1}-w_i)(f_i-j)$ tienen colas exponenciales locales uniformes por Jensen. Truncar estas dos variables a $C_2\log(2+n)$, pagando $D$ en primera norma y sólo en el fallo en segunda, da $\mathbb E Y^2\le C n^{3/2}\log^{3/2}(2+n)$ pues $c$ está separado de cero. Para $V_n=\operatorname{Var}S_n$, $\mathbb E Y^2=4V_n-V_{2n}$. Se telescopa hacia tamaños mayores con $V_m/m^2\to0$ a cada pendiente por densidad e integrabilidad uniforme y resulta $V_n\le Cn^{3/2}\log^{3/2}(2+n)$ por suma de la serie con razón geométrica $2^{-1/2}$ y factor polinómico.


## 5. III.67–68. Etiquetas y olvido

Verifiqué el argumento de área de [A] §4 incluso para los primeros momentos bajo sus hipótesis enteras. Para una caja de adelantamientos de lados $N,N$ y anclas iniciales en cero, las fronteras $K_i^a/N,K_i^b/N$ de (Adelantamientos) en $(\lfloor Nx\rfloor,Nt)$ convergen en probabilidad a $\alpha(x-u_a t),\beta(x-u_b t)$ por la ley temporal de corrientes en cero y la densidad en el corte a tiempo fijo. Es uniforme sobre compactos por las dos monotonías y una malla finita. En una caja algo mayor se invierten las fronteras para todas las etiquetas de módulos $\le CN$. Así las posiciones divididas por $N$ para las etiquetas $k,l$ de ambas clases distan uniformemente $o_{\mathbb P}(1)$ de $x+u_a t,z+u_b t$ con $x=k/(\alpha N),z=l/(\beta N)$. Las etiquetas participantes están en ese rango con alta probabilidad para $C$ fijo grande, por evaluación de las fronteras en los bordes.

Todo par contado está a distancia $o_{\mathbb P}(1)$ de la imagen del cuadrado unidad por $(y,t)\mapsto(y-u_a t,y-u_b t)$ y cumple $z\le x+o_{\mathbb P}(1)$ por el orden inicial. Si $u_b\le u_a$ sólo cabe una banda evanescente alrededor de la diagonal. Si $u_b>u_a$, todos los puntos de la malla en la imagen de $[\delta,1-\delta]^2$ cambian de orden entre $t-\epsilon$ y $t+\epsilon$ con alta probabilidad simultánea, con $0<\epsilon<\delta/(2+2u_a+2u_b)$ fijo. Las posiciones están dentro con margen y por su monotonía también el adelantamiento. Un par se cobra a lo sumo una vez. Por áreas, dejando $\delta\downarrow0$, el conteo $C_N/N^2$ converge en probabilidad a $c_*=\alpha\beta(u_b-u_a)_+$. Al truncar cada celda unitaria en $M$ la esperanza del promedio es $\mathbb E(C_1\wedge M)\le\mathbb E[(C_N/N^2)\wedge M]$. Luego $\mathbb E C_1\le c_*$ y al retirar el corte la diferencia media es $\mathbb E(C_1-M)_+$ uniformemente. Esto prueba igualdad, y por compensación $\mathbb E B_0 a_1=c_*$.


Por las dos densidades hay una banda fija de masa positiva con una $b$ a la izquierda de una $a$. Fijamos los gradientes de la banda y la fila precedente en un cilindro positivo. Congelamos la fila de la $a$ y la anterior a la banda ampliada. En cada paso, empezando en la $b$, hacemos sonar su vecina izquierda hasta tener gradiente positivo en la primera copia en el sitio de la $b$, y luego su propio reloj. Cada transferencia ordinaria aporta al menos uno y la $b$ avanza a cada paso. La palabra finita fuerza un adelantamiento de probabilidad positiva. Así $c_*>0$ y la identidad rige con la diferencia sin parte positiva. En la prueba principal se puede alternativamente promediar la identidad del generador en $N$ trasladando $\mathbb E b_0 A_N=\mathbb E A_0 b_{-N}$ y usando la densidad espacial en segunda norma en los dos semiejes.

Para la elección anterior $n=\lceil C_0 h^{-4}\log^3(2/h)\rceil$, $T=C_1n^9$, el coste de desviación en los cuatro bloques de III.67 es $\le C\log^{3/2}(2+n)/(h^2\sqrt n)$ por §4 y el de antepasados distintos es $\le 2Cn T^{-1/9}$ por §3. Tomando las constantes sucesivamente grandes, (Adelantamientos) da $u_b-u_a\ge n/(8T)\ge d h^{32}\log^{-24}(2/h)$. A un precio medio entre los dos precios extremos esto da un módulo inverso de exponente $1/33$ por convexidad.

Para III.68 se usa el argumento de (Olvido) con $m=\lceil s^{1/12}\rceil$ y las estimaciones de §§3–4. El costo es $\le C[m^{-1/4}\log^{3/4}(2+m)+(m s^{-1/9})^{3/4}]\le C s^{-1/60}$ a $s\ge1$. La tercera copia independiente y la sustitución de relojes del semieje izquierdo dan (Lejana) con esa potencia, incluso sin estacionariedad conjunta del acoplamiento de las dos entradas.

## 6. III.69–70 y III.75. Comparar con una fila distante

La presentación principal usa sólo tiempos distintos en la misma fila. Verifiqué también la de los originales. Con $p,n_*,D,T,b,F,G$ como en (Pasado), ahora $R=h_D(t)$. En $-T$ el costo de la diferencia entre potenciales en la parte truncada es
$$
              \le [C(1+t)b^2]^{p-1} C D(1+T+t)^{-1/12}
$$
por la respuesta de §3. En el fallo basta la misma cuenta de (Masa-cruda) a orden $2p$. En la salida el potencial de $R$ es $\mathbb E f_D(t)Y_t^{p-1}$ y sustituir $f_D$ por $j$ cuesta $\le C[Cp^2(1+t)]^{p-1}D^{-1/120}$ por (Lejana) de §5 y las dos normas cuartas del producto. Todos estos costos son acotados con las elecciones indicadas.


Para $u<0$ se mantienen todos los destinos a la derecha del corte y se aplica (Niveles-peso). Para $0<u<t$ sólo cabe el par $F,R$ en cualquiera de los dos órdenes. Un área positiva exige $i\le0$ y al menos $D-i-1$ avances para alcanzar $R$ desde $i$ o $i+1$. Luego al sumar las raíces de las probabilidades se paga $\le C e^{-dD}$ por la cola de Poisson. Los bordes en cero y en $t$, el recorte de $m_i,K_i$ y las colas de los conos se pagan como en (Pasado), usando $[-4(T+t+D),D]$ para las filas próximas. Así se obtiene directamente la cota para la actividad centrada, con $C p b^3\mathbb E(|Y_t|+4b)^{p-2}$ más una constante. La inducción, la elección de $b$, los dos signos espaciales y el encadenamiento de (Orden) reproducen III.70 y III.75 con las potencias de $p$ expresas. En particular el vacío de discrepancias ordinario a longitud $n$ y separación $\delta$ obliga a una desviación $\ge n\delta/2$ en alguna de las dos sumas. Markov a orden $q$ fijo da
$$
              \mathbb P\{J_\delta>n\}\le
               C_q\left(\frac{\log^{3/2}(2+n)}{\delta\sqrt n}\right)^q .
$$
Cortar en $n_0=\lceil\delta^{-2}\log^3(2+1/\delta)\rceil$ y después en $2^k n_0$ con $q>2p$ controla la norma de orden $p$ de la primera distancia por $C_p n_0$, para $0<\delta\le1$.

## 7. III.71. Mejora para vecinos

La mejora adicional de un sitio tampoco es necesaria para el núcleo. Con dos entradas condicionalmente independientes dadas las mismas marcas desde $-s$,
$$
      \sum_l R_l(s)=\tfrac12\mathbb E|\eta_1^1-\eta_1^2|.
$$
Se cuentan los niveles en los que discrepan los dos indicadores al tiempo final. Si $\lambda_1(s)\le C(1+s)^{-a}$, usemos $n=\lceil(1+s)^a\rceil$. Separamos las listas de $0$ a $n$ al cambiar cualquiera de las dos etiquetas de origen, dejando la diferencia entre destinos sucesivos de tal cambio como un gradiente aislado. Resultan $K$ tramos, con $\mathbb E K\le1+4n\lambda_1(s)$.


En cada tramo la suma de módulos de discrepancias es el módulo de la diferencia de las sumas por cruce, como en (Olvido). El máximo $B$ de las desviaciones de sumas en intervalos no vacíos de ambas copias normalizadas por la raíz de la longitud tiene segunda norma $\le C_\epsilon n^\epsilon$ por unión y (Orden) a un orden fijo grande. La suma de módulos en todo el intervalo es $\le 2B\sqrt{nK}$. Por Cauchy–Schwarz y traslación, dividiendo por $n$, la esperanza por sitio es $\le C_\epsilon(1+s)^{-a/2+\epsilon}$. Se trunca la suma de raíces de los $R_l$ a $C'\log(2+s)$ usando (Gradiente) en el resto y Cauchy–Schwarz dentro. El resultado es $\le C_\epsilon(1+s)^{-a/4+\epsilon}$. En (Balance-umbral) con $R=\lceil t^{(1+a/2)/3}\rceil$ se llega a cualquier exponente menor que $(1+a/2)/3$. Iterar desde $1/3$ da todos los menores que $2/5$. La tasa para el olvido queda en todos los menores que $1/5$ y para la extinción en media en todos los menores que $2/5$, usando en la retirada momentos de orden arbitrario. La aplicación a bloques de tamaño creciente se verifica directamente en (Bloque-umbral).

