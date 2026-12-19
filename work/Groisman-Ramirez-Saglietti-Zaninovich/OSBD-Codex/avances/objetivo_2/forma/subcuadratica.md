# Presión y varianza del máximo contra la entrada media de equilibrio

**Sin (CU), localmente uniforme en $r<r_*$, $c=v'(r)$.** [Encaje](encaje.md) permite aplicar los métodos de [E, §§3–4](../../../notas/E/OSBD_limite_singular.md) sin suponer curvatura. Precisamos el argumento para registrar su uniformidad. En particular, para $b>0$ suficientemente pequeño,
$$
 \boxed{\quad 0\le L_c(b)-b g(c)\le P(b,r)-bv(r)\le C b^2/\log(1/b).\quad}
 \tag{SCInterior}
$$
El primer cero se justifica por (PuenteForma), y el primer mayorante por $H(t,m)+rm\le W_t^m(r)$ con contribución nula en la exponencial de una trayectoria inaccesible. Aquí $L_c$ denota la presión puntual y $P$ la afín de [A]. Las cotas puntuales valen también como cotas para el límite inferior y superior si no se usa de antemano la existencia de $L_c$.

## 1. Control a lo largo de cadenas

En una celda $D=\{i\}\times[k,k+1)$ ponemos
$$
      B_D=1+N_D+\sup_{k\le u<k+1}|\eta_i(u-)| .
$$
Para $p\ge1$, en cajas de lados $\le C_0 L$, con probabilidad de fallo $\le C_{a,p}L^{-a}$ a todo orden $a$, se tiene
$$
               \max_{\mathcal A}\sum_{D\in\mathcal A}B_D^p\le C_p L,
 \tag{Cadenas}
$$
para conjuntos de celdas ordenadas en ambas coordenadas, en cualquiera de los dos sentidos de cada coordenada.

En efecto, por (LocalExp) y §4 de [encaje](encaje.md), para cada nivel diádico $z\ge1$ suficientemente grande, $|\eta_i|>C+z$ a tiempo prefijado queda cubierto salvo nulo por pruebas locales de duración $R$ y radio espacial $O(R)$ con costos $\le C e^{-d z(R/z)^\alpha}$, con $\alpha=2/9$ o menor. Aquí $R$ está entre constantes por $z$ en la primera prueba y es $C_\delta(2+z)C_*^{(3/2)^{k+1}-1}$ en la prueba de índice $k$. Se toma $\delta$ fija y se absorben las constantes de estas expresiones. Las pruebas usan sólo relojes anteriores al instante de la consulta. Para el supremo en una celda se controla el valor al comienzo y los valores justo antes de las marcas de $i$ e $i-1$, en las dos filas. Tras una actualización basta una suma de esos valores absolutos más uno por la fórmula de las transferencias. Por Mecke y predictibilidad las pruebas en esos instantes cuestan a lo sumo un múltiplo absoluto de las probabilidades deterministas. Se agrega el conteo de la celda. Al agrupar por el primer diádico mayor o igual a la duración y a $z$, incluyendo conteos, se obtiene
$$
 B_D^p\le C_p\left(1+\sum_{R\ \text{diádico}} R^p\mathbf1_{E_R(D)}\right),\quad
     \mathbb P(E_R(D))\le C e^{-d R^{\alpha}}, 
$$
ajustando constantes, pues hay sólo un número polinómico de parejas por grupo. La dependencia de cada $E_R$ tiene alcance $O(R)$. Para la dominación basta un diádico $z$ comparable al supremo si éste es grande, o al conteo de marcas en su caso.

A cada escala, de $C R^2 m$ celdas con el indicador activo en la cadena se extraen $m$ a distancias mayores que el alcance de dependencia. Las listas de las dos coordenadas dan costo $\le[C'(1+L/m)^2\sup_D\mathbb P(E_R(D))]^m$. Con $P_0>p+3$, para $R\le L^{1/P_0}$ se toma $m=\lceil L/R^{P_0}\rceil$. En las escalas mayores que una constante fija y hasta $L^{1/(2P_0)}$ el corchete es $\le1/2$ y $m\ge\sqrt L$. Más arriba el corchete mismo es menor que cualquier potencia de $L^{-1}$. Para $R>L^{1/P_0}$ basta unir sobre la caja entera. En las escalas acotadas basta contar $O(L)$ celdas de una cadena. Así se paga $O(L\sum_R R^{p+2-P_0})$ en los restantes niveles y se deduce (Cadenas). El mismo argumento incluye variables adicionales locales de todos los momentos y dependencia de alcance fijo, usando entonces colas menores que toda potencia en $R$.

## 2. Bits y traslaciones

Para $V$ como en [conectores §1](conectores.md), $j=v(r)$, y una lista $A$ de soporte viable finito no vacío en una ventana de longitud $L^K$, sea $A_s$ la evolución inversa y
$$
              F=F_L(A)=V(A_L)-V(A)-jL .
$$
Usamos $L\ge2$ entero. Es la terminal de una martingala con incrementos $p_i\in[0,j]$, $\sum_i p_i=j$. La cuenta de (UnDestino) antes de Jensen da para todo $\theta$ real
$$
                \log\mathbb E e^{\theta F}\le L(e^{\theta j}-1-\theta j)
 \tag{MGInterior}
$$
por convexidad también para $\theta<0$. La media es cero por evolución directa y estacionariedad. En particular $\|F\|_q\le C_q\sqrt L$. Afirmamos que
$$
                         \operatorname{Var} F\le C_K L/\log L .
 \tag{VarInterior}
$$

Cada celda de la losa se codifica por bits independientes justos, usando una uniforme para el cuantil del número de marcas y uniformes independientes para las posiciones. Sea $\partial_e$ la diferencia al invertir el bit $e$. Se tiene
$$
          \sum_e\mathbb E(|\partial_e F|+|\partial_e F|^2)\le C_K L .
 \tag{Energia}
$$
Se evalúa el máximo en la representación directa contra el mismo perfil de equilibrio en la comparación de cada bit. Por Jensen y simetría del cambio basta sumar las disminuciones positivas y sus cuadrados antes del promedio del perfil. Para una realización y un óptimo fijo medible, una disminución sólo es posible si el óptimo cobra en esa celda. Suprimir toda la celda da una pérdida a lo sumo $B_D^2$, pues se paga a lo sumo la suma de los incrementos originales y los demás pasos contraen en norma uniforme. El número de bits capaces de afectar un resultado en $D$ se acota por una variable $K_D$ local de todos los momentos. Para el cuantil sólo importan bits de peso al menos la distancia al extremo más próximo del intervalo de cuantil, cuya longitud condicional a $N_D=n$ es $\mathrm e^{-1}/n!$. El logaritmo de la distancia relativa tiene cola exponencial en módulo. Para las posiciones sólo importan bits que permitan cruzar alguna marca en la misma fila o en una de las dos vecinas, por conmutación en las otras. Dado el total $m$ en las tres celdas, la probabilidad de separación menor que $2^{-q}$ entre dos marcas es a lo sumo $2m^2 2^{-q}$, lo que basta para sumar el número de bits pertinentes de las $N_D$ posiciones.

Así se paga sobre una cadena un múltiplo de $K_D^2+B_D^8$. Si el desplazamiento máximo desde los posibles destinos es menor que $3L$, las cadenas están en una de a lo sumo $C L^K$ cajas de lados $O(L)$ y se aplica (Cadenas). En el fallo la norma dos de la suma sobre todas las celdas de esas cajas es polinómica por (GradExp) y la cota de §1, luego basta Cauchy–Schwarz y un orden de probabilidad grande. Para desplazamiento entre $mL$ y $(m+1)L$, $m\ge3$, el error de probabilidad cuesta $C L^K e^{-d mL}$ por los conos, y la misma norma dos en las cajas ampliadas crece sólo polinómicamente en $m,L$. Esto verifica (Energia).

Al vaciar la celda $D$ denotamos el resultado por $F^{[D]}$. Para cada banda temporal de longitud uno,
$$
                  \sum_{D\text{ de la banda}}\mathbb E(F-F^{[D]})\le \mathrm e j .
$$
En efecto se interpola la tasa en la celda de cero a uno. El incremento medio es la integral del costo esperado de una inserción por diferenciación de la serie de Poisson, legítima por monotonía e integrabilidad (o primero truncando los valores por arriba). La densidad relativa es a lo sumo $\mathrm e$. A tasa uno, condicionalmente en lo revelado hasta la inserción en la lectura inversa, el costo medio de la marca es $p_i(A_{u-})$ porque la deriva futura de $V$ es la misma para ambas listas. Se suman las filas a tiempo fijo y se integra. Así $\mathbb E|\partial_e F|\le2\mathbb E(F-F^{[D]})$ para un bit de la celda.

Si $F_l$ corresponde a trasladar el soporte $l$ filas con los mismos precios, $\mathbb E|F_l-F|\le C|l|$. Para una fila basta usar $G=\max_i(A_i+h_i(L))$ y $G'=\max_i(A_i+h_{i+1}(L))$ en la representación directa. Condicionados hasta $L$, el vecino derecho del ganador de $G$ suena en la siguiente unidad con probabilidad $1-\mathrm e^{-1}$, llevando el nuevo máximo trasladado al menos hasta $G$. El incremento medio de éste es $j$. Así $(1-\mathrm e^{-1})\mathbb E(G-G')^+\le j$ y $\mathbb E(G-G')=r$. Se promedia en el perfil, se incluye el centrado y se itera.

Con $m=\lfloor L^{1/4}\rfloor$ y $f=m^{-1}\sum_{l=0}^{m-1} F_l$ resulta por interpolación con la norma cuarta
$$
     \mathbb E|F-f|^2\le C m^{2/3}L^{2/3},\qquad
     \sum_e\|\partial_e f\|_1^2\le C_K L/m,\qquad
     \sum_e\|\partial_e f\|_2^2\le C_K L .
$$
Para el segundo control usamos que $\|\partial_e f\|_1\le2\mathrm e j/m$ por la suma sobre una banda al llevar cada traslación a su origen. Los otros factores se suman por (Energia).

## 3. Varianza y transferencia

El operador $T$ que multiplica los coeficientes de Walsh de conjunto $S$ por $3^{-|S|/2}$ satisface $\|Tg\|_2\le\|g\|_{4/3}$. Por dualidad basta $L^2$ a $L^4$ para el mismo operador. En un bit se usa $\mathbb E_\epsilon(a+\epsilon b/\sqrt3)^4\le(a^2+b^2)^2$ y se itera con la triangular en $L^2$ para la suma de cuadrados. La aproximación por cilindros extiende al producto numerable. Así
$$
 4\sum_{1\le|S|\le q}\widehat f(S)^2
    \le3^q\sum_e\|T\partial_e f\|_2^2
    \le3^q\sum_e\|\partial_e f\|_1\|\partial_e f\|_2
    \le C_K 3^q L/\sqrt m .
$$
La cola de niveles $>q$ cuesta $C_K L/q$ por Parseval para las diferencias. Tomar $q$ proporcional a $\log L$ con factor pequeño da (VarInterior) incluyendo el error de traslación.

Por último $L=\lceil b^{-1}\rceil$, $t=L^4$. Por Taylor, (MGInterior) y (VarInterior), para diámetros $\le3t$ (tomar por ejemplo $K=6$),
$$
       \log\mathbb E e^{bF_L(A)}
            \le C b^2 L/\log L+C b^3 L^{3/2}
            \le C' b^2 L/\log L .
$$
Para el resto basta el sexto momento y (MGInterior) a $\pm 2b$. Desde la lista con único valor cero en el origen concatenamos losas de longitud $L$. Si $D_t\le2t$ con $D_t$ el alcance de Poisson al tiempo $t$, los diámetros a todo tiempo previo son $\le2t$. Se itera la desigualdad condicional quitando en cada paso la última restricción de alcance y conservando la de la losa anterior. El momento del máximo afín centrado está dominado por el de la martingala por Jensen. La suma de momentos de los candidatos centrados se acota por el momento del máximo multiplicando dentro por $1+D_t$. Sobre $D_t>2t$ se paga $O(e^{-d t})$ por Cauchy–Schwarz, (MGInterior) y la cola de Poisson. Como la suma de momentos sin centrar es submultiplicativa y domina al máximo, es al menos $e^{tP(b,r)}$. La presión del máximo existe por supermultiplicatividad de su momento al concatenar óptimos y la cota (MGInterior). De aquí
$$
          \Delta_b(r)\le C b^2/\log L+t^{-1}\log(2t+2).
$$
Esto da (SCInterior) con las constantes uniformes indicadas.

Como en [E, §4.4](../../../notas/E/OSBD_limite_singular.md), esta prueba usa el método de traslación y bajas frecuencias de Benjamini, Kalai y Schramm. El uso de (VarInterior) con listas aleatorias se hace siempre antes de revelar los relojes de la losa.

