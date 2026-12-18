# Revisión independiente de la ley armónica en la terna

**13 de diciembre de 2026. Dictamen favorable** para [(1)–(9) de 96](96_ley_armonica_en_la_terna.md), versión de SHA-256 con prefijo `545722a6baa0a6fa`. El cálculo vale para la ley local que se define allí. §3 ya incorporó la precisión sobre la **primera bajada a $r-1$ tras haber alcanzado $r$** que requiere §4. La transferencia a un pivote en la caja grande queda separada.

## 1. Alturas, orientación y medida de los pares

Tomo una palabra finita, con cortes antes o después de cada letra. En orden $Q,N,P$ el libre hasta $x$ vale
$$
              P(x)+\max_{s\le x}\{T(s)-P(s)\}.
$$
El máximo incluye cero en el origen. Al invertir el tiempo y el orden del alfabeto, la contribución desde la primera altura inicial a la tercera final sigue siendo ese libre más $a$. Desde la segunda se obtiene $a+u+T(x)$, desde la tercera $a+v+Q(x)$. La primera final es $a+P(x)$ y la segunda queda entre las otras dos. Esto comprueba (1) con $a$ común finito, sin alimentación exterior durante la palabra. Cada corte usa una marca a lo sumo una vez. En $E(x)$ hay $\sum_{u=0}^j(i+j-u+1)=h(i,j)$ pares.

Para precisar el muestreo, se multiplica la ley ordinaria de la palabra por la **medida de conteo** en $0\le u\le v$ y por el indicador del empate. El resultado tiene masa uno. Su marginal de palabra es la transformada y la condicional del par es uniforme a horizonte fijo. Si se fijan $u,v$ de antemano y se condiciona el empate, la densidad es proporcional al indicador de (1). En particular con $u=v=0$ se condiciona en $E(x)$ solo. Una condición adicional en la altura final absoluta puede sesgar $P(x)$, pues esa altura es $a+P(x)$.

Hay una verificación independiente del conteo. En la lectura física $P,N,Q$ hacia el empate, actualizando las diferencias respecto de la primera altura tras cada letra, las tres aplicaciones sobre pares son
$$
  (u,v)\mapsto ((u-1)_+,(v-1)_+),\qquad
  (u,v)\mapsto (u+1,\max(v,u+1)),\qquad
  (u,v)\mapsto (u,v+1).
$$
Cada par de destino tiene tres preimágenes contando las letras. Las multiplicidades respectivas son $(1,1,1)$ en $0<u<v$, $(2,0,1)$ en $0=u<v$, $(1,2,0)$ en $0<u=v$ y $(3,0,0)$ en el origen. Así el núcleo promedio preserva la medida de conteo y el empate tiene masa uno a todo número de pasos. Al acortar la ventana, el par que se conserva es el actualizado hasta el nuevo extremo.

## 2. Probabilidades de transición y control del extremo

Leyendo desde el empate hacia afuera, $T$ aumenta siempre en $N$ y en $Q$ sólo cuando $I=0$. El cambio de $h$ en las tres letras $P,N,Q$ es respectivamente
$$
                        i+j+2,\qquad -i-1,\qquad -j-1 .
$$
Esto incluye las muertes con valor final cero. Los cambios suman cero. Un prefijo vivo de longitud $n$ desde $(i,j)$ hasta $(i',j')$ tiene probabilidad $3^{-n}h(i',j')/h(i,j)$. Esto prueba las transiciones de §1 y la consistencia. Condicionando en todos los tiempos superpuestos hasta un horizonte determinista, la densidad tiene esperanza uno y las transiciones no dependen de esos tiempos. Se puede construir el proceso con un reloj de tasa tres independiente de la cadena de letras transformada.

El uso de [93, §4](93_una_omision_forzada_en_tres_filas.md) en (3) es válido. La suma de las colas diádicas es $O(K^{-4})$ también para un único lado condicionado en $E(x)$, y el resto inicial tiene la misma cota. Doy además una comprobación de la estimación necesaria sin condicionar las oscilaciones. En la palabra reflejada de [70, §2](70_bordes_orden_exacto.md), con forma final $\lambda$, en $E(x)$ se tiene $P=\lambda_1$ y $Q\ge\lambda_3$ por la tercera fila del tableau. Por [69, §2, (4)](69_bordes_colas_superiores.md), al sumar las $z_2-z_3$ opciones del segundo nivel, con $z=\lambda+(2,1,0)$, se obtiene para $Y_1,Y_2,Y_3$ independientes de Poisson de media $x$
$$
 \mathbb E[{\bf1}_{E(x)}(1+P-Q)]
 \le x^{-3}\mathbb E\big[
 {\bf1}_{Y_1>Y_2>Y_3}
 (Y_1-Y_2)(Y_1-Y_3)^2(Y_2-Y_3)^2\big]=O(x^{-1/2}).
$$
En efecto $1+P-Q\le z_1-z_3$, y el sexto momento centrado de cada Poisson es $O(x^3)$ para $x\ge1$. Esto da (3) porque $I+J=P-Q$. En (4) las dos franjas cuentan a lo sumo $(1+B)(i+j+1)$ y $(1+B)(j+1)$ pares. Al dividir por $h(i,j)$ basta $4(1+B)/(j+1)$.

## 3. Barrera y límites

Para $j\ge r$, sobre la supervivencia hasta $x$ por encima o en $r$, restar $r$ a $J$ da exactamente la cadena ordinaria matada desde $(i,j-r)$. La integral del peso trasladado es $h(i,j-r)$ a todo horizonte finito. El peso real es mayor o igual. Tomando límite decreciente de sucesos bajo la transformada, la probabilidad de alguna bajada por debajo de $r$ es a lo sumo
$$
  1-\frac{h(i,j-r)}{h(i,j)}
   \le \frac r{1+j}+\frac r{2+2i+j}\le\frac{2r}{1+j}.
$$
La última cota cubre también $j<r$. Desde el origen, por Markov en $x$ y (3),
$$
       \mathbb P^h\{\exists s\ge x:\ J(s)<r\}\le Cr/\sqrt x .
$$
Esto implica (5) y, tomando todos los niveles enteros fijos, $J(s)\to\infty$ casi seguramente. Para la igualdad desde $(0,r)$, el exceso de peso tras trasladar vale $r(I+J+3/2)+r^2/2$ en $E(x)$. Su integral ordinaria allí es $O_r(x^{-1/2})$ por §2. La probabilidad de permanencia resulta exactamente $1/h(0,r)$. Ninguno de estos límites requiere integrabilidad uniforme de la martingala en tiempo infinito.

## 4. Primera bajada, última subida y masa de los prefijos

Fijemos $r\ge1$. Evitar $N$ para siempre, incluso tras cualquier prefijo finito, tiene probabilidad cero por la cota polinómica del peso frente a $(2/3)^n$. En $\{m_\infty\ge r\}$ la primera subida a $r$ empieza por un tramo sin $N$ y termina en $(0,r)$. Desde allí la primera caída por debajo de $r$ sólo puede ser por $Q$ desde $(0,r)$. Hasta la subida siguiente se proscribe $N$ y $I$ sigue nulo. Son posibles otras visitas a $r-1$ desde abajo en ese tramo. Por ejemplo para $r=2$ el prefijo $PPQQPP$ seguido de permanencia en $J\ge2$ tiene probabilidad positiva y visita $1$ por $P$ tras la bajada. Esto explica la precisión incorporada en §3 de [96].

La probabilidad ordinaria de la subida sin $N$ desde $(0,l)$ es la solución de $3p_l=p_{l-1}+p_{l+1}$ con $p_{-1}=0,p_r=1$, igual a $U_{l+1}/U_{r+1}$. Para la primera bajada se permiten **todos** los retornos traducidos al origen antes de la $Q$ de caída, incluso el retorno vacío. Los cilindros que incluyen esa $Q$ son disjuntos por el instante de primera salida. Antes de la $Q$, los totales son $P=Q=a,N=c\le a$. En RSK de la subpalabra $Q,N$, la forma final es $(a,c)$ y todas las $Q$ llenan la primera fila. El tableau de inserción es único. La trayectoria ordenada de las tres longitudes registra en la primera coordenada las posiciones de $P$ y en las otras dos el tableau estándar de la subpalabra. Recíprocamente estos datos reconstruyen la palabra y garantizan $P\ge T$ en todos los prefijos. La escalera de [69, §2] lleva a $(a+2,a+1,c)$, luego hay
$$
        \frac{(2a+c)!(a-c+2)(a-c+1)}{(a+2)!(a+1)!c!}
$$
posibilidades. El peso por palabra, incluida la salida, es $3^{-2a-c-1}$, lo que da (6).

La última subida **no es un tiempo de parada**. Se enumeran las palabras finitas que terminan en la subida número $n+1$ tras $n$ bajadas legales, y a cada cilindro se le añade permanencia posterior en $J\ge r$. Estos sucesos completos son disjuntos y agotan el evento salvo nulos por §3. Para cada palabra su factor terminal $h(0,r)$ se cancela con la probabilidad de esa permanencia, usando Markov al final del prefijo finito. La suma es
$$
       \frac1{U_{r+1}}\sum_{n\ge0}
                 \left(G\frac{U_r}{U_{r+1}}\right)^n .
$$
Converge por $G\le1$ y $U_{r+1}>U_r$. Se obtiene (7), incluido $q_0=1$ por separado.

## 5. Evaluación y costo

En (6) el factor que queda fuera de $p_a(c)(a-c+1)(a-c+2)$ es $B_a=\binom{2a}a/(2\cdot4^a(a+1)^2(a+2))$. Con $(c+1)p_a(c+1)=(2a+c+1)p_a(c)/3$ la identidad de diferencias de §5 da el término de borde positivo $(3a+1)p_a(a)/2$. Al multiplicar por $B_a$, el término principal da $(A_a-A_{a+1})F_a$ y el de borde da $b_a$. Para $X$ de [96, §5], las masas en $a$ y $a-2$ relativas a la de $a-1$ son $(2a-1)/(2a)$ y $(a-1)/a$. Por tanto el cambio de $F$ tiene el signo negativo indicado, también para $a=1$. La suma por partes hasta $M$ da
$$
 \sum_{a=0}^M((A_a-A_{a+1})F_a+b_a)
   =\tfrac13-A_{M+1}F_M+\tfrac89\sum_{a=0}^{M-1} b_a+b_M.
$$
Además $6b_a/C_a=(3a+1)/((a+1)^2(a+2))=R_a-R_{a+1}C_{a+1}/C_a$. El término de borde al infinito en esta segunda suma es $243\sqrt3/(16\pi)$. Resultan $G=5/3-9\sqrt3/(4\pi)\simeq0.426176652$ y $\kappa\simeq0.456234073$.

Para las dos copias independientes, la cola a nivel $r\ge1$ de $C_x$ es el producto de las colas de $m_x$ en $r,r-1$. Por (5) el error de la suma hasta $k$ es $O(k^2/\sqrt x)$. Con $D_r$ de [96, §5], la identidad $U_r^2-U_{r-1}U_{r+1}=1$ da $q_rq_{r-1}=U_r/D_r-U_{r-1}/D_{r-1}$. El límite y el error exponencial de (8) siguen de $U_r=(z^r-z^{-r})/(z-z^{-1})$. La truncación es esencial a horizonte finito. Con probabilidad al menos $e^{-6x}$ ambos lados carecen de marcas y $C_x=+\infty$.

Para la interpretación local, si se fijan las filas exteriores de entrada y salida y se añade una marca central de la última fila, el libre en la terna se alcanza tomando las filas favorecidas en cada lado y esa marca. Si sólo se visita la intermedia a izquierda, se puede conservar la marca central. Una visita a derecha obliga a perderla. En cada lado en orden $Q,N,P$ desde el centro, fijada la $N$ más alejada a distancia $s$, la mejor cuenta es $T(s)+P(x)-P(s)$, pues $T$ aumenta en esa $N$. Así se pierde $J(s)$ en ese lado. Visitar en ambos lados no mejora el mínimo dado que ambas pérdidas son no negativas. Si se admiten entradas con otros valores iniciales, la posibilidad de sustituir la entrada o la salida debe controlarse aparte. En particular [95, §1](95_programa_del_coeficiente_por_dos_tableaux.md) aún requiere justificar en su propia ley la masa de los pares admisibles, la ausencia de competencia exterior y la independencia tras seleccionar el pivote.

Como control finito adicional recorrí las 29 524 palabras de longitud hasta nueve y sus 1 483 606 elecciones de $0\le u\le v\le n$ para palabras de longitud $n$. Actualicé hacia el empate las alturas en orden temporal inverso, aumentando la altura de la letra y propagando el máximo hacia las filas posteriores. Coincidieron (1), la masa total $3^n$ de los pesos a longitud $n$ y el recuento de retornos de (6). También comprobé con fracciones exactas las identidades de las sumas para $0\le a\le89$. Las pruebas generales son las anteriores.
