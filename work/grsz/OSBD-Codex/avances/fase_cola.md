# Fase de una sola función de la corriente y suma de costos por filas

**Resultado parcial bajo (CU).** Usamos la espera ordinaria $J$ y la identidad de fase de [objetivo.md](objetivo.md) §28 y la mezcla geométrica de [resolvente_entrada.md](resolvente_entrada.md) §§1–4. La parte antisimétrica puede probarse con **una sola función** de la corriente, aplicada a dos filas vecinas en dos tiempos deterministas. Al aumentar la distancia en filas la misma cantidad, con una corrección explícita, es la suma de términos no negativos. No demostramos aún el mayorante de la fase en el extremo.

## 1. Una observación a distancia geométrica

La entrada $A$ es una corriente ordinaria anclada en cero, de ley $\pi_r$, con pendiente $r$ en un compacto ampliable en la región de (CU). En las filas siguientes se itera [A] (Cola) con relojes completos independientes y se denota por $B_j$ la corriente tras $j$ pasos, de modo que $B_0=A$. En este texto $K$ como operador es la transición ordinaria de una fila, $K f(A)=\mathbb E[f(B_1)\mid A]$. Para $s$ real, $U_s f(A)=f(\theta_s A)$ usa traslación temporal y reanclaje. El operador $K$ conmuta con $U_s$ por invariancia temporal de los relojes independientes.

Con $0<\lambda\le1/2$, $a=1-\lambda$, escribimos
$$
 G=\lambda\sum_{m\ge0}a^m q_m,\qquad
 D=\lambda\sum_{m\ge0}a^m Y_m,\qquad d=\mathbb E D,\qquad W=JG,
$$
donde $Y_m(A)$ es la media condicional dada $A$ del tiempo de llegada de un corte iniciado a tiempo cero tras $m$ filas. La mezcla integra además la cantidad de filas, independiente del ambiente. Se escribe $\langle\cdot,\cdot\rangle$ para el producto de $L^2(\pi_r)$. Se cumple
$$
 U_xD-D=\int_0^x(U_sG-1)\,ds,\qquad
 D=a(KD+W),\qquad
 G=\lambda+a\mathsf T G,\quad \mathbb EG=1 .
\tag{DatosFase}
$$
En particular $\mathbb EW=\lambda d/a\le C_K$, usando $\mathbb E Y_m\le C_K m$ de §28.1. Estas propiedades se siguen de (TransporteTiempo) y la proyección de los cortes. La finitud a $\lambda>0$ en segunda norma se obtiene con la potencia inicial de [G] (Pol), (IterarEntrada) y (Viaje) de la nota de la resolvente. Para $W$ basta después la segunda identidad por linealidad y Tonelli. No se intercambia una evaluación en un reinicio con una observación en tiempo ordinario.

Dos consecuencias usadas en las estimaciones son
$$
 \|W\|_2\le C_K\|G\|_2,\qquad
 \left\|\int_0^1U_sG\,ds\right\|_2\ge c_K\|G\|_2 .
\tag{CostosFase}
$$
Para la primera se usa $Jq_m\le\mathbb E[L_m\mid A]$ de [objetivo.md](objetivo.md) §28.2, se suma con los pesos $\lambda a^m$ **antes de tomar la norma**, y se aplica la versión ponderada de (SumaEntrada) de [resolvente_entrada.md](resolvente_entrada.md) §4.1. Esa versión usa que los desplazamientos a la derecha con extensión por cero son contracciones en la norma que suma con pesos $\lambda a^m$. La segunda es (UnidadEntrada).

## 2. Una covarianza antisimétrica

Para $j\ge0$ sea
$$
 H_j(s)=\mathbb E[(D(A)-d)(D(\theta_s B_j)-d)] .
$$
Fijado $b\ge2$, denotemos por $\widehat G_b=(2b)^{-1}\int_{-b}^b U_sG\,ds$ y pongamos
$$
 C_\lambda(b)=\langle\widehat G_b,W\rangle .
$$
Entonces para cada $b\ge2$ fijo
$$
 c_{K,b}\|G\|_2^2-C_{K,b}\le C_\lambda(b)\le C_K\|G\|_2^2,\qquad
 \boxed{\displaystyle
 a C_\lambda(b)=\lambda d+
   a\,\frac{H_1(b)-H_1(-b)}{2b}.}
\tag{UnaFase}
$$
La potencia $2<p\le3$ de presión equivale por tanto, localmente, a
$$
 H_1(b)-H_1(-b)\le C_{K,b}\lambda^{-(5-p)/(2p)}
\tag{FaseGeometrica}
$$
a una sola elección fija de $b\ge2$. Basta la sucesión $\lambda=2^{-k}$, $k\ge1$. En particular no se requieren pruebas con distinta cantidad de filas en las dos funciones del producto.

**Prueba.** Para el mayorante se aplican Cauchy–Schwarz y (CostosFase). Para el minorante fijamos $\epsilon\in(0,1)$ y escribimos $\mathsf T_\epsilon G$ para el operador de [objetivo.md](objetivo.md) §27 que en el intervalo de reinicio posterior a la inserción sólo integra desde $\epsilon$. Entonces
$$
 \|\mathsf T G-\mathsf T_\epsilon G\|_2\le\sqrt\epsilon\,\|G\|_2,
 \qquad
 \int_0^2 U_s W\,ds\ge\epsilon\int_0^1 U_s\mathsf T_\epsilon G\,ds .
$$
El primer resultado es Cauchy–Schwarz y conservación de la primera media de $\mathsf T$ aplicada a $G^2$. Para el segundo, en el reloj ordinario se cobran las primeras $\epsilon$ unidades de cada intervalo completo entre reinicios que comienza en $[0,1]$ y se extiende por lo menos $\epsilon$. Cada tiempo de la parte del intervalo posterior a esas primeras unidades recibe una multiplicidad $\epsilon$. Se promedia por Mecke como en (DespuesReinicio). Es importante que los otros términos sean no negativos.

Sea $\bar G=\int_0^1U_sG\,ds$. En $0\le s\le2$ se tiene $U_s\widehat G_b\ge\bar G/(2b)$. Por traslación temporal en el producto y las dos desigualdades anteriores,
$$
 C_\lambda(b)\ge\frac{\epsilon}{4b}
 \left(\frac{\|\bar G\|_2^2-\lambda}{a}
       -\sqrt\epsilon\,\|G\|_2^2\right).
$$
Se usó $\mathbb E\bar G=1$ y (DatosFase). Elegimos $\epsilon$ pequeño fijo por (CostosFase). Para la identidad, $\widehat G_b-1=\mathcal D_b D$ donde $\mathcal D_b=(U_b-U_{-b})/(2b)$ tiene adjunto $-\mathcal D_b$. Por (DatosFase), $W=D/a-KD$. Se cancela $\langle\mathcal D_b D,D\rangle$ y se aplica el adjunto en el término con $K$ usando conmutación. Esto demuestra (UnaFase). El criterio se sigue de (ResolventeEntrada), con $\lambda d=O_K(1)$ y $a\ge1/2$.

## 3. La derivada en cero y una sola traslación de signo fijo

Podemos eliminar por completo la diferencia simétrica. Para $\mathsf T_x$ usamos el operador truncado anterior, con $x\ge0$. Para toda función no negativa $f$ se cumple la siguiente identidad de medidas condicionales, admitiendo valores infinitos,
$$
 \boxed{\displaystyle Jf=\int_0^\infty U_{-x}\mathsf T_x f\,dx .}
\tag{EdadFase}
$$
En efecto en la definición de $J$ partimos del reloj ordinario y de la integral desde cero al siguiente reinicio. La asignamos al **último** reinicio $w\le0$. También se puede sumar sobre todos los reinicios $w\le0$ integrando en el intervalo desde cero hasta el siguiente a $w$, con valor cero si éste queda antes de cero. Sólo contribuye el último. Insertando en $w$ por Mecke y centrando allí el registro obtenemos (EdadFase) con $x=-w$. El integrando $U_{-x}\mathsf T_x f$ incluye la condición de que la marca ensayada reinicie. Justo después de ella ya se usa la trayectoria con la marca. Tonelli justifica la suma y el alcance de las versiones para casi toda entrada, como en (OrigenEntrada).

En particular existe $h_0>0$ fijo, localmente uniforme, tal que
$$
 \inf_{|s|\le h_0} \langle G,U_s W\rangle
 \ \ge\ c_K\|G\|_2^2-C_K.
\tag{CercaFase}
$$
Para verificarlo usamos la estimación antes de (UnidadEntrada) en la prueba de §4.1 de [resolvente_entrada.md](resolvente_entrada.md). Con $L\ge1$ entero suficientemente grande y $0<h<1$ se tiene
$$
 \|(G-U_hG)^+\|_2
 \le C_K\lambda+(C_K e^{-\alpha L}+\sqrt h+\sqrt{hL})\|G\|_2 .
$$
Se trata de (PerdidaReinicio) para los pesos geométricos, que se conservan al sumar antes del cuadrado. Recordemos que al mover la inserción a la derecha sólo puede perderse la masa que pasa a la fila siguiente antes de $h$ o la que ve una marca propia adicional antes de $h$. En esta última parte se corta el paso a la siguiente fila en $L$, y la cola usa (SalirFila). Por positividad de $G$, igualdad de las normas bajo traslación y conmutatividad de las multiplicaciones reales,
$$
 \langle G,U_yG\rangle=\langle G,U_{|y|}G\rangle
 \ge \|G\|_2^2-\|G\|_2\|(G-U_{|y|}G)^+\|_2 .
$$
Elegimos $L$ grande y después $h_0$ pequeño para que el coeficiente que multiplica a $\|G\|_2$ en la primera estimación sea menor que $1/8$ si $0<h\le2h_0$, y $\sqrt{h_0}\le1/8$. Por Young, para $|y|\le2h_0$ se sigue $\langle G,U_yG\rangle\ge(3/4)\|G\|_2^2-C_K$.

Al usar (EdadFase) con $f=G$, para $|s|\le h_0$ se puede conservar sólo $0\le x\le h_0$ por positividad. En ese rango
$$
 \langle G,U_{s-x}\mathsf T_x G\rangle
 \ge a^{-1}(\langle G,U_{s-x}G\rangle-\lambda)
                    -\sqrt x\,\|G\|_2^2 .
$$
Esta desigualdad se obtiene aplicando la primera cota de §2 para el operador truncado y (DatosFase). Integrando resulta (CercaFase).

Las funciones $H_j$ son de clase $C^1$ por (DatosFase) y continuidad fuerte de $U_s$ en segunda norma. Para esta última basta aproximar por funciones acotadas y continuas de un número finito de incrementos a tiempos deterministas, usando que no hay saltos en esos tiempos y que las coordenadas racionales generan la ley anclada. Vale
$$
 \boxed{\displaystyle H_1'(0)=\langle G,W\rangle-\lambda d/a,\qquad
 c_K\|G\|_2^2-C_K\le H_1'(0)\le C_K\|G\|_2^2 .}
\tag{DerivadaFase}
$$
En efecto $H_1'(s)=-\langle G-1,KU_sD\rangle$ por la derivada simultánea de las dos corrientes. A tiempo cero usamos $KD=D/a-W$ y $\langle G-1,D\rangle=0$ por estacionariedad de $D^2$. Se aplican (CercaFase) y (CostosFase). Además
$$
 H_1''(s)=-\langle G-1,KU_s(G-1)\rangle,\qquad
 |H_1''(s)|\le \|G\|_2^2-1 .
$$
Por tanto, para cierta constante $h_1>0$ localmente uniforme, en **ambos signos** del único desfase $0<|h|\le h_1$ se obtiene
$$
 c'_K\|G\|_2^2-C_K\le
 \frac{H_1(h)-H_1(0)}{h}\le C'_K\|G\|_2^2 .
\tag{UnLadoFase}
$$
En (FaseGeometrica) se puede reemplazar la cantidad de la izquierda por $H_1'(0)$ o por esta última secante, incluso con $h$ dependiente de $\lambda$ y $r$ dentro del rango. En particular en un fallo de la potencia, para las sucesiones que violan (ResolventeEntrada) la derivada es positiva y grande en todo un intervalo alrededor del origen. El costo aditivo uniforme es necesario en la comparación dada aquí.

## 4. Propagación de la fase hacia otras filas y hacia el pasado

Para $j\ge0$ entero y $s$ real se cumple la identidad
$$
 \boxed{\displaystyle
 a^j H_j'(s)-H_0'(s)+(1-a^j)d
 =\sum_{i=0}^{j-1}a^{i+1}\langle G,K^i U_s W\rangle .}
\tag{FaseFilas}
$$
En efecto $(I-a^j K^j)D=\sum_{i<j}a^{i+1}K^i W$ por (DatosFase). Se traslada por $U_s$ y se multiplica por $G-1$. El término que viene del uno en la suma es $(1-a^j)d$ porque $\mathbb EW=\lambda d/a$. El resto se identifica por $H_j'(s)=-\langle G-1,K^j U_s D\rangle$. En particular el lado izquierdo es **no decreciente en $j$** para todo desfase fijo. Al pasar al límite en $j$ a $\lambda$ fijo desaparece $a^j H_j'(s)$ por Cauchy–Schwarz, así que
$$
 \sum_{i\ge0} a^{i+1}\langle G,K^i U_s W\rangle
 =d-H_0'(s).
$$
Para $s$ y $-s$ la suma de los dos resultados es exactamente $2d$ por simetría de $H_0$.

Para $j\ge1$ y $u\ge0$,
$$
 \boxed{\displaystyle
 a^j H_j'(-u)\ge c_K\|G\|_2^2-C_K(j+u) .}
\tag{PasadoFase}
$$
En efecto a $s=0$ se retiene la contribución de $i=0$ en (FaseFilas), se usa $H_0'(0)=0$, (DerivadaFase) y $(1-a^j)d\le j\lambda d=O_K(j)$. Para los desfases se aplica
$$
 H_j''(s)=1-\langle G,K^j U_sG\rangle\le1
$$
por la no negatividad de la densidad. La segunda derivada se justifica como en §3. Se integra desde $-u$ a cero. El signo negativo del desfase es relevante para esta comparación.

Por consiguiente, si $2<p\le3$ y $\beta=(5-p)/(2p)$, es suficiente para la presión a potencia $p$ probar para algún $C_*>0$ que
$$
 \inf_{\substack{j\ge1,\ u\ge0\\j+u\le C_*\lambda^{-\beta}}}
   \mathbb E\!\left[D(A)\big(G(\theta_{-u}B_j)-1\big)\right]
 \le C_K\lambda^{-\beta}
\tag{ElegirFase}
$$
para todo $\lambda$ diádico suficientemente pequeño. El conjunto no es vacío para esos valores del parámetro. Es también necesario porque permite $j=1,\ u=0$. Basta sustituir $H_j'(-u)$ por esa esperanza en (PasadoFase) y usar (ResolventeEntrada). Equivalentemente puede probarse para algún $j\ge1,\ u>0$ en el mismo rango
$$
 \frac{H_j(0)-H_j(-u)}u\le C_K\lambda^{-\beta}.
$$
La suficiencia se obtiene promediando (PasadoFase) en $[0,u]$ y para la necesidad se usa (UnLadoFase). Estas variantes dejan elegir la distancia de las corrientes y el desfase sin tener que probar la estimación en todo el intervalo.

En un fallo la fase no puede ser pequeña en **ningún** par de una región creciente. En efecto a lo largo de una sucesión con $\lambda^\beta\|G\|_2^2\to\infty$ se tiene simultáneamente
$$
 H_j'(-u)\ge c'_K\|G\|_2^2
 \qquad(j\ge1,\ u\ge0,\ j+u\le c''_K\|G\|_2^2),
$$
tomando $c''_K$ pequeño. La positividad y la regularidad en tiempos cortos aseguran este minorante en el fallo. No dan el mayorante que se necesita en (ElegirFase).


## 5. Dos formas de inclinar y el cambio de medida en el corte

En el mismo tándem de las $j$ filas, ponemos $X=X_j(0)$ para el viaje del corte desde cero y $Z=-\Lambda_j(0)$ para la antigüedad del origen de la salida a tiempo cero. Son las variables de [objetivo.md](objetivo.md) §29.4 y usamos las convenciones de primer reinicio estrictamente posterior y último inclusivo. Las probabilidades ponderadas por $G(A)$ o $G(B_j)$ están normalizadas. Para toda función boreliana no negativa $f$ se cumplen
$$
 \begin{aligned}
 \mathbb E\big[G(A)f(D(A)-D(B_j))\big]
 &=\mathbb E\big[G(B_j)f(D(A)-D(B_j))\big],\\
 \mathbb E\big[G(A) f(X+D(\theta_X B_j)-D(A))\big]
 &=\mathbb E\big[G(B_j)
       f(Z+D(B_j)-D(\theta_{-Z}A))\big].
 \end{aligned}
\tag{DosSesgosFase}
$$
La segunda igualdad incluye el cambio del origen temporal que interviene en (PesoInverso). En ella es esencial evaluar $D$ con su versión de (Primitiva), aplicable simultáneamente en todos los tiempos, por integrar los relojes nuevos condicionando en la corriente.

Para la primera basta tomar $f$ continua acotada y aplicar una primitiva a la diferencia $D(\theta_t A)-D(\theta_t B_j)$. Su esperanza no varía en tiempo y su derivada antes del promedio vale $f$ en esa diferencia por $G(\theta_t A)-G(\theta_t B_j)$. Se integra en $t\in[0,1]$ y se usa estacionariedad. Por igualdad de leyes se extiende a las funciones indicadas.

Para la segunda, usamos las coordenadas de tiempo $F_C(u)=u+D(\theta_u C)$ para una corriente $C$. Son absolutamente continuas de derivada $G(\theta_u C)\ge0$. Para $j=0$ la igualdad es inmediata. Para $j\ge1$ aplicamos una primitiva de $f$, de nuevo continua acotada en la prueba inicial para $f$, a
$$
 F_{B_j}(t)-F_A(\Lambda_j(t)).
$$
El argumento es estacionario en $t$ e integrable. Para lo último $Z$ tiene los momentos ordinarios del viaje en sentido directo por inversión, y
$$
 \mathbb E D(\theta_{-Z}A)=\mathbb E[q_j(A)D(A)]<\infty
$$
por (OrigenEntrada) y Cauchy–Schwarz. Se puede ver esta última identidad enviando desde cada tiempo de salida el valor de $D$ en su origen y cambiando por traslación el intervalo unidad de observación. La trayectoria de $\Lambda_j$ es escalonada con cantidad localmente finita de saltos. Entre sus saltos la derivada de la primitiva aporta en media el lado derecho de la segunda igualdad. En un salto de $\Lambda_j$ a tiempo $w$ se sustrae
$$
 \int_{\Lambda_j(w-)}^{\Lambda_j(w)}
      f(F_{B_j}(w)-F_A(u))\,G(\theta_u A)\,du .
$$
En ese intervalo de integración $w=X_j(u)$ para casi todo $u$ por inversión. Al tomar la media de la suma sobre $0<w\le1$ se puede usar en cambio $0<u\le1$, por el transporte de (PesoInverso) con el integrando mostrado. El costo de los módulos es a lo sumo $\|f\|_\infty\mathbb EG$ por unidad. Por estacionariedad el resultado es el lado izquierdo de (DosSesgosFase). La suma de las variaciones tiene esperanza cero. Se concluye como antes por igualdad de leyes.

**Intervalo entre los dos orígenes.** Una consecuencia útil para $j$ variable es la fórmula
$$
 \begin{aligned}
 A_j^*&=\mathbb E\left[G(A)\int_0^{X_j(0)}G(\theta_s B_j)\,ds\right]
       =\mathbb E\left[G(B_j)\int_{-Z}^{0}G(\theta_s A)\,ds\right],\\
 a^j A_j^*&=a^j H_j'(0)+(1-a^j)d
          -\lambda\sum_{k=0}^{j-1}a^k\langle G,Y_k\rangle .
 \end{aligned}
\tag{IntervaloFase}
$$
Para la primera igualdad se puede transportar directamente el producto de densidades en pares de tiempos $u,v$ que cumplen $u\le v<X_j(u)$. Intercambiando la coordenada del intervalo unidad, para $v=0$ queda $\Lambda_j(0)\le u\le0$ salvo extremos. Para la segunda igualdad observamos que condicionalmente en $A$,
$$
 \mathbb E\left[X_j(0)+D(\theta_{X_j(0)}B_j)\mid A\right]
 =\lambda\sum_{m\ge0}a^m Y_{m+j}(A)
 = a^{-j}\left(D(A)-\lambda\sum_{k<j}a^k Y_k(A)\right).
$$
En efecto se prolonga el viaje con una cantidad geométrica independiente de filas. La integral del primer miembro de (IntervaloFase) es $X_j(0)+D(\theta_{X_j(0)}B_j)-D(B_j)$ por (DatosFase). Promediando con peso $G(A)$, usamos $\langle G,D\rangle=d$ y $\langle G,K^j D\rangle=d-H_j'(0)$. Esto también verifica la finitud.

El costo sustraído en (IntervaloFase) es no negativo y a lo sumo $C_K\lambda j^2\|G\|_2$ por $\|Y_k\|_2\le C_K k$. Por (FaseFilas) el resto contiene al menos $a\langle G,W\rangle$ si $j\ge1$. En particular
$$
 a^j A_j^*\ge c_K\|G\|_2^2-C_K-C_K\lambda j^2\|G\|_2 .
$$
Para $\beta=(5-p)/(2p)$, sería suficiente hallar, para cada $\lambda$ diádico pequeño, algún entero
$$
 1\le j\le C_*\lambda^{-1/2-\beta/4},
 \qquad A_j^*\le C_K\lambda^{-\beta}.
$$
Se absorbe el término lineal en $\|G\|_2$ usando $\lambda^2j^4=O(\lambda^{-\beta})$. Para la necesidad basta $j=1$ por $A_1^*=\langle G,W\rangle$. Para $p=3$ el intervalo permitido llega a orden $\lambda^{-7/12}$. Es un criterio en producto de dos densidades, sin constante de centrado, aunque al aumentar $j$ el tiempo ordinario de tránsito también crece. No se dedujo un control superior de ese producto a partir del acoplamiento.


## 6. Un intervalo de salida de menor tamaño y distancias de orden $1/\lambda$

La longitud del intervalo en la primera expresión de (IntervaloFase) tiene media del orden de $j$ para $j$ grande por (Viaje). Podemos conservar sólo **la diferencia entre dos viajes que empiezan en filas vecinas**. El nuevo intervalo tiene longitud media acotada en promedio sobre $j$. Además se puede elegir la distancia de las dos corrientes en toda una ventana de orden $1/\lambda$.

Para precisar los dos viajes en un tándem ordinario escribimos $X_{i,j}(u)$ para el tiempo de llegada a la fila $j$ de un corte iniciado en la fila $i$ al tiempo $u$, con $X_{j,j}(u)=u$ y $X_{0,j}(u)=X_j(u)$. Usamos la misma entrada y los mismos relojes para los dos cortes. Para $j\ge1$ sea
$$
 \boxed{\displaystyle
 B_j^*(\lambda)=\mathbb E\left[
   G(A)\int_{X_{1,j}(0)}^{X_{0,j}(0)}
        G(\theta_s B_j)\,ds\right] .}
\tag{TramoFase}
$$
El intervalo está ordenado, pues $X_{0,j}(0)=X_{1,j}(X_1(0))$ y la aplicación de $X_{1,j}$ es no decreciente. La suma de sus longitudes medias desde $j=1$ hasta $N$ es $\mathbb E X_N(0)=O_K(N)$ por estacionariedad en filas. En cada término sólo se integra una densidad de la corriente de salida y se multiplica por la de la entrada.

**Criterio.** Para $2<p\le3$ y $\beta=(5-p)/(2p)$ existe $\delta\in(0,1/2)$ fijo, que puede depender del compacto y de $p$, tal que la potencia $p$ equivale localmente a
$$
 \boxed{\displaystyle
 \min_{1\le j\le\delta N} B_j^*(1/N)\le C_K N^\beta}
\tag{ElegirTramo}
$$
para $N$ diádico suficientemente grande. La necesidad vale incluso para el máximo hasta $j=N$. Por ejemplo basta estimar el promedio de (TramoFase) entre $j=1$ y $j=N$. En el fallo habrá una subsucesión con cota inferior de orden $\|G\|_2^2\gg N^\beta$ **simultáneamente** desde $j=1$ hasta $j=\lfloor\delta N\rfloor$.

**Prueba.** Para $f\ge0$ la identidad (OrigenEntrada) se extiende al transporte del peso $f$ de la corriente a la llegada. En concreto, dados $B_1$ y un intervalo de tiempos de salida seleccionado porque su tiempo de entrada en la fila uno pertenece a $[u,v)$, la media sobre las $j-1$ filas nuevas de la integral de $f(\theta_s B_j)$ sobre ese intervalo es
$$
 \int_u^v (\mathsf T^{j-1} f)(\theta_x B_1)\,dx .
$$
Se empieza por cero filas nuevas, y a cada paso se asigna la integral de la densidad al extremo izquierdo del intervalo entre reinicios. Mecke condicional en la entrada de esa fila da precisamente $\mathsf T$ aplicado a la función de peso, por la misma prueba de (OrigenEntrada). La igualdad se puede tomar simultánea en los intervalos por las medidas, primero para pruebas acotadas y luego por truncamiento monótono. En particular se usa tras revelar la fila uno con $u=0$ y $v=X_1(0)$, que quedan dados por el registro revelado. Se obtiene
$$
 B_j^*=\langle G,J\mathsf T^{j-1}G\rangle
 =\mathbb E\big[G(A)(X_{0,j+M}(0)-X_{1,j+M}(0))\big],
\tag{PesoTramo}
$$
donde $M$ es geométrica independiente de todos los relojes con pesos $\lambda a^m$. La última igualdad usa $G=\lambda\sum a^m q_m$ y (OrigenEntrada) en las filas posteriores a $j$ para las dos llegadas ya dadas. Por Tonelli y la serie geométrica,
$$
 a^{j-1}B_j^*
 =\langle G,JG\rangle
   -\lambda\sum_{k=0}^{j-2}a^k\langle G,Jq_k\rangle .
\tag{RestoTramo}
$$
En particular si $\lambda=1/N$ con $N\ge2$ y $j\le N$, se tiene $0\le B_j^*\le e\,C_K\|G\|_2^2$ por (CostosFase). Esto prueba la necesidad por (ResolventeEntrada).

Para la otra dirección supongamos el fallo en un compacto $K$. Usamos (MediaEntrada) de [resolvente_entrada.md](resolvente_entrada.md), que prueba que falla el control de la media de las densidades **antes de elevar al cuadrado**. Si hace falta se amplía interiormente el compacto para los récords. Escribimos
$$
 D_*(N)=\sup_{\substack{L\le N,\; L\ {\rm diádico}\\r\in K}}
     L^{-(1+\beta/2)}\left\|\sum_{k=0}^{L-1}q_k\right\|_2 .
$$
Este número es finito para cada $N$ por la potencia disponible y crece sin cota a lo largo de los diádicos. Tomamos los $N$ en que crece estrictamente y en la escala $N$ elegimos una pendiente con cociente al menos $D_*(N)/2$. Por positividad al tomar $\lambda=1/N$ tenemos
$$
 \|G\|_2\ge (2e)^{-1} N^{\beta/2}D_*(N).
$$
Para $1\le j\le\delta N$ con $\delta<1/2$ el resto de (RestoTramo) en módulo es a lo sumo
$$
 \frac{\|G\|_2}{N}
       \left\|\sum_{0\le k<j}Jq_k\right\|_2
 \le C_K\frac{\|G\|_2}{N}
       \left\|\sum_{0\le k<j}q_k\right\|_2
 \le C_{K,p}\,\delta^{\,1+\beta/2}\|G\|_2^2 .
$$
La primera desigualdad con constante usa $Jq_k\le\mathbb E[L_k\mid A]$ de §28.2 de [objetivo.md](objetivo.md), seguida de (SumaEntrada). Para la última se amplía $j$ al diádico siguiente, a lo sumo $2j$ y no mayor que $N$. Por (DerivadaFase), $\langle G,JG\rangle\ge c_K\|G\|_2^2-C_K$. Elegimos $\delta$ suficientemente pequeño, independiente del índice, y obtenemos el minorante simultáneo anunciado. Esto contradice (ElegirTramo). En el caso de una estimación del promedio hasta $N$ se suman sólo esos primeros índices, que son una fracción fija del total.

**Otra lectura.** Por la ley independiente de los relojes posteriores a cualquier fila $i$, al sumar la última representación de (PesoTramo) se tiene
$$
 \sum_{j=1}^N B_j^*
 =\mathbb E\sum_{i=0}^{N-1}
    G(B_i)\big(X_{i,N+M}(0)-X_{i+1,N+M}(0)\big).
\tag{ParticionFase}
$$
Aquí todos los cortes se pueden calcular en un tándem común y con la misma cantidad geométrica adicional independiente. Cada término usa la traslación espacial de la fórmula para $j=N-i$. Los intervalos de los incrementos contiguos son disjuntos salvo extremos y su longitud media total es $O_K(N)$ incluso con $M$ al tomar $\lambda=1/N$. Para la potencia tres se busca una cota de $C_K N^{4/3}$ para la esperanza ponderada de (ParticionFase). La media uno de cada $G(B_i)$ no permite factorizar la esperanza porque esos mismos datos alimentan los cortes.


## 7. La ocupación a lo largo de una trayectoria y las marcas de altura

**Nuevo resultado bajo (CU).** Demostraremos que la varianza de la predicción de una sola transición, observada en una **unidad de altura** en vez de un instante ordinario, también domina el costo de (ParticionFase). En §8 se la compara con una covarianza bajo la inclinación por $G$. Usamos $a=1-\lambda$, $0<\lambda\le1/2$ como antes. Las observaciones en los saltos siempre incluyen la marca y las observaciones ordinarias de la entrada son independientes de los relojes de las filas nuevas.

### 7.1. La partición y una sola trayectoria elegida

Fijado el destino en la fila cero al tiempo cero, retrocedemos eligiendo el último reinicio en cada fila como en [resolvente_entrada.md](resolvente_entrada.md) §8. Denotamos por $S_i$ el tiempo transcurrido al llegar a la fila $-i$, de modo que $S_0=0$. Escribiremos $h_i$ para las alturas ordinarias con un anclaje común y $B_i$ para sus corrientes ancladas. Entonces para $j\ge1$ se tiene
$$
 B_j^*=\mathbb E\left[
     G(B_0)\int_{-S_j}^{-S_{j-1}}G(\theta_s B_{-j})\,ds\right],
 \quad
 \boxed{\displaystyle
 \langle G,JG\rangle=
   \mathbb E\int_{-S_{M+1}}^{-S_M}G(\theta_s B_{-M-1})\,ds .}
 \tag{OcupacionFase}
$$
Aquí $M$ tiene ley geométrica $\lambda a^m$ independiente del ambiente ordinario. Para la primera identidad en (TramoFase) transportamos de tiempos de entrada $u$ a tiempos de salida $w$ bajo la condición
$$
 X_{1,j}(u)\le w<X_{0,j}(u) .
$$
Por inversión equivale a $\Lambda_{0,j}(w)\le u<\Lambda_{1,j}(w)$ salvo extremos, con $\Lambda_{i,j}$ la composición de últimos reinicios. Al centrar $w$ en cero y trasladar $j$ filas resulta la primera igualdad. Para la segunda aplicamos la primera con $j=1$ y (MezclaEdades) al peso $G(B_0)$. Se puede transportar todo dato no negativo de las filas pasadas desde la entrada seleccionada pues el núcleo condicionado de las filas nuevas sólo usa la corriente de esa entrada.

### 7.2. Una observación por salto de la corriente de entrada

Para una función $f$ de la corriente, usamos las medidas, sin normalizar,
$$
 \pi^{\rm mar} f=\mathbb E\sum_{0<s\le1:\ \Delta B_0(s)>0} f(\theta_s B_0),
 \qquad
 \pi^{\rm alt} f=\mathbb E\int_{(0,1]} f(\theta_s B_0)\,d h_0(s).
$$
Sus masas son $1$ y $v=v(r)$ respectivamente. La segunda dividida por $v$ es la Palm por unidad de altura. Para una entrada $A$, una salida $B$ y el primer reinicio $X$ estrictamente positivo ponemos
$$
 V(A)=\operatorname{Var}_N\big(X+D(\theta_X B)\mid A\big) .
$$
Utilizamos siempre las funciones dadas por el núcleo de filas nuevas. Para $\lambda$ fijo se pueden tomar versiones con evaluación simultánea a todos los tiempos de un intervalo compacto por (Primitiva), la monotonía del viaje entre extremos enteros y (Viaje) de la nota de la resolvente. La misma propiedad se conserva en ambas leyes de marca por invariancia del conjunto de trayectorias buenas bajo todas las traslaciones.

Se cumple
$$
 \boxed{\displaystyle
 \|G\|_2^2\le C_K(1+\pi^{\rm mar} V)
                 \le C_K(1+\pi^{\rm alt} V).}
 \tag{RuidoMarca}
$$
La segunda desigualdad usa la integralidad de los saltos. Para la primera comenzamos con dos tiempos $u<w$ fijos tras revelar una corriente completa $A$. Los tiempos previstos después de revelar también la primera fila son
$$
 Y_s=X_1(s)+D(\theta_{X_1(s)} B),\qquad s=u,w .
$$
La media de $Y_w-Y_u$ condicionada en $A$ es $a^{-1}\int_u^w(G(\theta_sA)-\lambda)\,ds$ por (DatosFase). Al no haber marcas nuevas en $(u,w]$ la diferencia se anula. Por Cauchy–Schwarz como en la prueba corta de (VarPrimera),
$$
 \left(\int_u^w(G(\theta_sA)-\lambda)\,ds\right)^2
 \le 2a^2(e^{w-u}-1)\big(V(\theta_u A)+V(\theta_w A)\big).
 \tag{EntreMarcas}
$$
La elección de tiempos puede depender de la entrada. La afirmación simultánea sobre las medias se obtiene también directamente con el núcleo de (DatosFase). Aplicaremos esto con $A$ reemplazada por la corriente de salida de una fila ya revelada.

Retomamos la inserción en cero de [objetivo.md](objetivo.md) §27 en la fila de salida $B=U_N A$, con salida modificada $B^+$, indicador de reinicio $\chi$ y primer reinicio posterior $\tau^+$. La ecuación de $G$ es
$$
 G(A)-\lambda
 =a\,\mathbb E_N\left[\chi\int_0^{\tau^+}G(\theta_s B^+)\,ds\mid A\right].
$$
Para cada $\epsilon>0$ existe un entero fijo $L\ge1$ tal que podemos limitar la integral a $s\le L$ y exigir $N(L,2L]>0$, a costo en segunda norma a lo sumo $C_{\epsilon,K}+\epsilon\|G\|_2$.

En detalle, para la porción $s>L$ la representación (EntradaPosterior) y (SalirFila) en la versión geométrica de (SumaEntrada) dan $C_K+C_K e^{-bL}\|G\|_2$. La representación se aplica restringiendo el tiempo de paso desde la fila de la marca, antes de proyectar en $A$. Para el término $q_0$ de $G$ se usa la segunda norma acotada de $\mathsf T 1=q_1$. En $s\le L$ el costo del suceso $N(L,2L]=0$ es incluso $\sqrt{L e^{-L}}\|G\|_2$ aplicando Cauchy–Schwarz condicional en el reloj y luego en tiempo. En efecto la segunda potencia restante se integra en $[0,\tau^+)$ con el indicador $\chi$ y da $\int\mathsf T(G^2)\,d\pi_r=\|G\|_2^2$. Elegimos $\epsilon$ pequeño para poder absorber.

Cuando se cumple la restricción, desde la marca añadida en cero hasta la primera marca $w>L$ hay un intervalo de longitud $\le2L$. Mayoramos el término retenido por $\int_0^w G(\theta_s B^+)\,ds$. Su cuadrado se acota por $C_L(1+V(B^+)+V(\theta_w B^+))$ gracias a (EntreMarcas). Para que la segunda evaluación tenga multiplicidad controlada al deshacer la inserción, imponemos además $N(0,2L]\le b$ para $b$ grande fijo. El costo es $\sqrt{L\,\mathbb P(\operatorname{Pois}(2L)>b)}\|G\|_2$ en la parte original que conserva $\chi$, por el cálculo anterior. Ahora en la evaluación a tiempo $w$ sólo son posibles como orígenes las $b$ marcas anteriores más cercanas. Por Mecke y transporte estacionario de la marca de partida a $w$, la esperanza con la restricción cuesta a lo sumo $b\pi^{\rm mar}V$. La evaluación en la marca añadida cuesta directamente $\pi^{\rm mar}V$. Jensen y la absorción de los dos errores prueban (RuidoMarca).


## 8. Conservación de altura y covarianza con el número de marcas

Usamos las variables de [resolvente_entrada.md](resolvente_entrada.md) §§5–8. La probabilidad $\mathbb P_\lambda$ tiene densidad $G(B)$ en la salida ordinaria $B=U_N A$ en la fila cero con entrada $A$ en $-1$. Ponemos
$$
 Z=-\Lambda_1(0),\qquad
 K_1=h_0(0)-h_{-1}(-Z)=1+N(-Z,0],\qquad
 W_1=K_1+r-vZ .
$$
$K_1$ es aquí un número de marcas y no el operador de transición. El reinicio en $-Z$ se cobra una vez y todas las marcas siguientes hasta cero mantienen la fila, por eso la fórmula vale también en presencia de empates.

**Resultado.** En el récord bilateral de (FalloEdad) con $\lambda\asymp1/t$ y $R^2=tH$ se tiene
$$
 \boxed{\begin{aligned}
 2\operatorname{Cov}_\lambda(K_1,D(B))&=\pi^{\rm alt}V+O_K(H),\\
 2\operatorname{Cov}_\lambda(W_1,D(B))&=\pi^{\rm alt}V-v\,\pi_r V+O_K(H).
 \end{aligned}}
 \tag{CorrienteFase}
$$
Las constantes admiten dependencia de los factores fijos en $\lambda\asymp1/t$. A potencia disponible $p_0\in(2,3]$ se obtiene en todo el compacto el mismo resultado con $t=1/\lambda$, $H=t^{1/p_0}$ y $R=\sqrt{tH}$. El primer resultado y (RuidoMarca) implican que **basta controlar la covarianza con el número de marcas**. El segundo identifica el error que subsiste al usar el telescopado de la altura centrada. A continuación se demuestra que este telescopado sí paga la correlación con el tiempo de viaje realizado.

### 8.1. El cambio de una predicción a un viaje realizado

Para una entrada genérica $B$ de ley $\pi_r$ ponemos
$$
 U=X_M(0)-M/c,\qquad
 F(B)=\mathbb E[U\mid B]= D(B)-\frac a{\lambda c},\qquad
 C(B)=\operatorname{Var}(U\mid B).
$$
Aquí $X_M$ usa filas nuevas a la derecha de $B$. Se tiene también el viaje retrospectivo desde el destino ordinario de §7.1, y escribimos
$$
 U_i^*=S_i-i/c,\qquad
 Q_i=h_0(0)-h_{-i}(-S_i)+ri-vS_i .
$$
De nuevo $M$ es independiente de las filas y tiene masas $\lambda a^m$. Por inversión, $U_M^*$ tiene la ley de $U$.

Sea $f$ una de las variables $Z,K_1,W_1$. Denotamos por $f_s$ su versión estacionaria a tiempo $s$ usando las dos mismas filas, continua a derecha. En la trayectoria retrospectiva escribimos $f^{[i]}$ para su lectura después de retroceder $i$ filas. En particular
$$
 Z^{[i]}=S_{i+1}-S_i,\qquad
 W_1^{[i]}=Q_{i+1}-Q_i .
$$
Por (MezclaEdades) con las filas anteriores, $f^{[M]}$ tiene la ley de $f$ bajo $\mathbb P_\lambda$. Entonces
$$
 \boxed{\displaystyle
 2\operatorname{Cov}_\lambda(f,D(B))
 =2\operatorname{Cov}\big(f^{[M]},U_M^*\big)
       +\mathbb E\int_{(0,1]} C(\theta_s B)\,df_s .}
 \tag{CambioFase}
$$
En particular se trata de una covarianza ordinaria en el primer término de la derecha. Las variables de esa covarianza se leen en una misma trayectoria.

**Prueba.** La derivada de $C$ en tiempo se calcula completando los saltos del viaje como en (GraficaCorte). Damos la justificación por tratarse aquí de una prueba que incluye la historia de las filas anteriores. Para $M=m$ sea $L(u)=X_m(u)-m/c$, y $\nu_L(du,dy)$ la medida de la gráfica completada, es decir, en cada salto se integra en $y$ desde $L(u-)$ hasta $L(u)$ y en el caso $m=0$ se usa $dy=du$ en la diagonal. Por cálculo en los tramos y los saltos,
$$
 d\,(L(u)-u)^2=
   2\int_{\mathbb R}(y-u)\nu_L(du,dy)-2(L(u)-u)\,du .
$$
Esto incluye el caso identidad. Promediando las filas nuevas y $M$ dados todos los datos hasta la fila cero obtenemos en el primer término una medida $2\mathcal R_B(du)$. El núcleo depende sólo de $B$. Es localmente finita en variación total y absolutamente continua, ya que la proyección de la medida positiva sin el factor $y-u$ es $G(\theta_u B)\,du$ por (OrigenEntrada). La finitud se ve en cada intervalo compacto acotando la variación de $L$ y sus módulos por los valores en sus extremos, de momentos finitos. Como la derivada de $F(\theta_u B)$ es $G(\theta_u B)-1$, al restar el cuadrado de esta media resulta
$$
 d C(\theta_u B)=2\mathcal R_B(du)-2F(\theta_u B)G(\theta_u B)\,du .
$$
Así se obtiene una versión absolutamente continua, con la igualdad de los valores en todo tiempo por el núcleo explícito y la fórmula en intervalos.

Transportando sobre la gráfica,
$$
 \mathbb E\int_{(0,1]} f_u\,\mathcal R_B(du)
                 =\mathbb E[f^{[M]} U_M^*] .
$$
En efecto se condiciona primero en $M=m$, se usa que $f_u$ está dado antes de generar las filas posteriores y se cambia el intervalo unidad desde $u$ hasta el tiempo de llegada $y+m/c$. Para casi todo tiempo de llegada, su origen es el antepasado elegido y $y-u$ es el viaje menos $m/c$. La traslación en filas y tiempo da exactamente el lado derecho. Todos los términos son integrables a $\lambda$ fijo. En particular el transporte con módulos usa (MezclaEdades), la segunda norma de $G$ y los momentos ordinarios de $S_1$ y de $N(-S_1,0]$, estos últimos por la cola de $S_1$ y las de Poisson. Para la variación de $f$ en un intervalo unidad basta además el conteo de sus marcas en ese intervalo. Las normas de $\sup_{0\le u\le1} C(\theta_u B)$ son finitas por el mismo control de $L$ entre extremos. La integración por partes del producto $C f$ no tiene corrección de saltos por continuidad de $C$. El término de borde tiene esperanza nula por estacionariedad. Como $\mathbb E_\lambda F(B)=\mathbb E U_M^*$ por (LeyesEdad), esto da (CambioFase).

### 8.2. El telescopado paga la covarianza con la edad realizada

En los dos regímenes anunciados al principio de §8,
$$
 \left|\operatorname{Cov}\big(f^{[M]},U_M^*\big)\right|\le C_K H
       \qquad (f=Z,K_1,W_1).
 \tag{RealizadaFase}
$$
Ponemos $\Delta U_i^*=U_{i+1}^*-U_i^*$. Usamos
$$
 \|U_M^*\|_2\le C_K R,\qquad
 \|\Delta U_M^*\|_2\le C_K,\qquad
 \|Q_M\|_2+\|Q_{M+1}\|_2\le C_K H .
$$
Las dos primeras son (Viaje) o su versión de récord y (LargoInclinado). Para la última se usa (PrefijoEdad) con la segunda norma. En detalle, para $i>C_*s_0$ de §8.2 de la nota de la resolvente, el reemplazo de $S_i$ por $i/c$ tiene costo a lo sumo $C_K(B_i+s_0)$ en segunda norma. En cada corona de radio $2^j R_i$ se aplica (OscTiempoEdad) al menos en cuarta norma, con costo $C_K(2^{2j/3} B_i+s_0)$, multiplicado por la raíz cuarta de la cola de cualquier orden de $|S_i-i/c|/R_i$. Se suma y se usa (CarBi) al tiempo determinista o su versión de potencia fija. Para $i\le C_*s_0$ basta el costo $C(1+i)$ también en segunda norma por (LargoEdad) y los momentos locales. Aquí $s_0=1$ en potencia fija y $s_0=t^{1/1000}$ en el récord. El promedio geométrico de los cuadrados está acotado por $C_K H^2$ pues $B_i\le H(1+i/t)^{1/2}$ y $s_0\le H$.

Para $f=Z$ se centra primero por $1/c$, obteniendo $\Delta U_M^*$. Como $U_0^*=0$, se cumple
$$
 \mathbb E\Delta U_M^*=\frac\lambda a\mathbb E U_M^*,\qquad
 2\mathbb E[(\Delta U_M^*)U_M^*]
 =\frac\lambda a\mathbb E(U_M^*)^2-\mathbb E(\Delta U_M^*)^2 .
$$
Esto cuesta $O_K(H)$ en la covarianza. Para $f=W_1$ usamos $Q_0=0$ y
$$
 \begin{aligned}
 \mathbb E[Q_{M+1}-Q_M]&=\frac\lambda a\mathbb E Q_M,\\
 \mathbb E[(Q_{M+1}-Q_M)U_M^*]
 &=\frac\lambda a\mathbb E[Q_M U_M^*]
                     -\mathbb E[Q_{M+1}\Delta U_M^*].
 \end{aligned}
$$
Por Cauchy–Schwarz la covarianza cuesta a lo sumo $C_K(\lambda H R+H)\le C'_K H$. El resultado para $K_1$ se sigue por linealidad. Esta prueba no reemplaza una probabilidad ordinaria por una de Palm en la cota del premio del prefijo.

### 8.3. El término de variación de la altura

El transporte de la masa de altura da
$$
 \mathbb E\int_{(0,1]} C(\theta_s B)\,d(K_1)_s
 =\pi^{\rm alt}
   \left(C-\mathbb E_N C(\theta_X B)\right),
 \tag{TransporteAltura}
$$
donde la función de la derecha se evalúa sobre la entrada $A$. En efecto $(K_1)_s=h_0(s)-h_{-1}(\Lambda_1(s))$. La primera parte de la diferencial da $\pi^{\rm alt} C$. La segunda asigna cada salto de altura de la entrada a su primer reinicio posterior en la salida, pues los dos relojes no tienen marcas simultáneas. Se cambia el intervalo unidad del reinicio al de la marca de entrada, con independencia del reloj nuevo y la corriente anterior vista desde esa marca. El mismo argumento con $Z_s=s-\Lambda_1(s)$ da $\pi_r$ en lugar de $\pi^{\rm alt}$.

Por (VarViaje), punto a punto en la entrada con las versiones de núcleo,
$$
 C(A)-\mathbb E_N C(\theta_X B)
       = V(A)+\frac{\lambda}{a^2} F(A)^2-\frac{\lambda}{a}C(A).
$$
La identidad se conserva en las evaluaciones por salto ya que la descomposición condicional se hace con filas nuevas para cada entrada, y los momentos son finitos también en esa ley. Para comprobar las cotas requeridas en ambos regímenes,
$$
 \pi^{\rm alt}(F^2+C)\le C_K R^2 .
$$
En efecto el integrando a un tiempo $s\in[0,1]$ es la media del cuadrado de $X_M(s)-s-M/c$ dadas las filas previas, y por monotonía el módulo está acotado por $1+|X_M(0)-M/c|+|X_M(1)-1-M/c|$. Se usa Cauchy–Schwarz con la altura ganada en una unidad de tiempo y los cuartos momentos de viaje de (Viaje) o de [resolvente_entrada.md](resolvente_entrada.md) §§6–7. Por tanto los dos últimos términos cuestan $O_K(\lambda R^2)=O_K(H)$, también para $\pi_r$. Se concluye (CorrienteFase) aplicando (CambioFase) y (RealizadaFase).

**Alcance.** Si falla la potencia tres, en la sucesión de (FalloEdad) se tiene, por (RuidoMarca) y la cota inferior de $\|G\|_2^2$ de [resolvente_entrada.md](resolvente_entrada.md) §§3 y 6,
$$
 \operatorname{Cov}_\lambda(K_1,D(B))
                 \ge c_K H^2 R/t\gg H .
$$
Basta por tanto una cota superior $C_K H$ para esta covarianza en esos récords. La conservación de altura paga la covarianza cuando se usa la edad realizada en lugar de la media pronosticada. En el reemplazo aparece el sesgo de la varianza por los saltos de altura. No se ha acotado todavía ese sesgo a la escala requerida.



## 9. La varianza en el extremo de un viaje de largo fijo

**Resultado bajo (CU).** Se conserva $V$ de §7.2. En [objetivo.md](objetivo.md) §29.4, $\mu_j$ es la ley de la corriente de la fila $j$ al llegar un corte iniciado en la fila cero a un tiempo ordinario. Para cada entero **fijo** $j\ge1$ se cumple, localmente en los compactos interiores,
$$
 \boxed{\displaystyle
 \|G_\lambda\|_2^2\le C_{K,j}\big(1+\mu_j V\big),
                 \qquad 0<\lambda\le1/2 .}
 \tag{RuidoViaje}
$$
La conclusión para cada ley singular $\mu_j$ se obtiene haciendo la prueba (EntreMarcas) en los dos extremos de un intervalo de constancia de $\Lambda_j$. La uniformidad en $j$ de esta comparación bastaría para concluir la potencia tres, como veremos al final. Las constantes de la prueba no son uniformes.

### 9.1. Una restricción sobre los relojes de las filas siguientes

Usamos filas $1,2,\ldots$ con entrada $A$ en la fila cero, y añadimos una marca en la primera a tiempo cero. Para $m\ge0$ y $s\ge0$ sea $I_m(s)$ el indicador de que la trayectoria elegida hacia la fila $m+1$ a tiempo $s$ en la realización con la marca añadida desciende de la posición en la fila uno justo después de esa marca. Se usa el mismo desempate que en (EntradaPosterior). Si $E$ depende sólo de los relojes de las primeras $n$ filas en $(0,D]$, $D\ge1$, entonces para cada $\epsilon>0$,
$$
 \left\|\mathbb E\left[\mathbf1_E
           \lambda \sum_{m\ge0} a^m\int_0^\infty I_m(s)\,ds
                                  \ \middle|\ A\right]\right\|_2
 \le C_{K,\epsilon,n,D}
     +\big(\epsilon+C_{K,\epsilon}(1+n+D)^3
                         \sqrt{\mathbb P(E)}\big)\|G\|_2 .
 \tag{RestriccionFase}
$$
Las constantes no dependen de $\lambda$ ni de los detalles del evento. Es importante que el término aditivo pueda depender de $D$, que se fijará antes de variar $\lambda$.

En efecto, se aplica la versión geométrica de (SumaEntrada) en [resolvente_entrada.md](resolvente_entrada.md) §§2 y 4.1, siguiendo la prueba de (SalirFila) para el evento común y usando Jensen desde el registro anterior a la inserción. Para explicitar la separación, los tiempos $s<D$ cuestan a lo sumo $D$. Se quitan las excepciones absolutas de [objetivo.md](objetivo.md) §26.4 con costo acotado, pues se está usando un peso geométrico de masa uno. En la región conservada, si la altura propia previa es al menos la de la entrada se aplica (RaroFila) con $Z_m(s)$, tiempo $D$ y $n$ filas. Con el orden contrario, para los niveles $\ell=b_0-a_0\le b$ de esa sección se usa (RaroFila) con $\bar Z_m(s)$ y multiplicador $\exp(\theta(1+b))$. Los niveles mayores cuestan a lo sumo $C_\theta\sum_{\ell>b}e^{\theta(1+\ell)-c\ell}\|G\|_2$ por (GradFila) y (SumaEntrada). Se elige $\theta<c/2$, después $b$ grande según $\epsilon$. Esto prueba la cota, incluida la independencia de $D$ del coeficiente de la suma de niveles altos.

### 9.2. Un test de relojes para terminar el intervalo de constancia

Necesitaremos un número $n>j$ fijo de filas. Escribimos $k=n-j+1$, de modo que el bloque final de $j$ filas es $k,\ldots,n$. En la realización con la inserción en cero, denotamos por $t_1=0<t_2<\cdots<t_n\le T$ una sucesión de marcas, una por fila, donde cada una reinicia en su fila y $t_{i+1}$ es anterior al siguiente reinicio de la fila $i$. $T\ge1$ es fijo. En la fila uno la restricción de reinicio puede conservarse. Las marcas siguientes a cero son todas ordinarias.

**Lema.** Para $n$ suficientemente grande según $j$, para todo $T$ fijo y todo $D$ suficientemente grande según $T,n$, existe un evento $E_D$ de los relojes de las $n$ filas en $(0,D]$ tal que
$$
 \mathbb P(E_D)\le C_{n,T}D^{-12},
 \qquad
 \Lambda_{k-1,n}(D)> t_k
 \quad\text{fuera de }E_D .
 \tag{TerminarFase}
$$
La segunda afirmación vale para **toda** sucesión del tipo descrito, sin condicionar en ella ni en la entrada. Los relojes de las primeras $k-1$ filas serán los que den la potencia alta.

**Prueba.** Sea $z$ la altura de la fila uno inmediatamente después de la inserción, y $N_i$ los relojes a tiempos positivos. Cada altura en su marca $t_i$ es al menos $z$. En particular a tiempo $T$ todas las filas tienen altura al menos $z$. Denotemos
$$
 L_i(u)=N_i(T,T+u]-u,\qquad A_i(u)=\sup_{0\le x\le u}|L_i(x)|,\qquad
 C_T=n+2\sum_{i=1}^n N_i(0,T].
$$
Un camino elegido hasta la fila $n$ a tiempo $T+u$ con origen $t_k$ en la fila $k-1$ tiene recompensa total, incluida la altura de partida, a lo sumo
$$
                 z+C_T+u+2\sum_{i=k}^n A_i(u).
 \tag{VerticalFase}
$$
En efecto la altura alcanzada en la marca $t_k$ está acotada desde $z$ por las entradas en las filas sucesivas y las marcas que se cobran permaneciendo entre $t_i$ y $t_{i+1}$, por la restricción entre reinicios. Desde $t_k$ el camino sólo usa las últimas $j$ filas, con el conteo hasta $T$ incluido en $C_T$. En el tiempo restante visita cada fila en un intervalo y el error de cada conteo respecto de su duración es a lo sumo $2 A_i(u)$, incluyendo la marca inicial del intervalo si corresponde por límite desde la izquierda.

Usamos los tiempos $s=2^l$ en $[\sqrt D,D/4]$, en cantidad $q\ge c_0\log D$ para $D$ grande. Salvo probabilidad menor que cualquier potencia inversa de $D$, $C_T\le D^{1/4}$ y, para cada $s$ y cada fila $i<k$, se puede avanzar desde $i$ a tiempo $T+s$ a la fila $n$ antes de $T+s+\sqrt s$. La primera afirmación es Poisson, la segunda se obtiene por una suma de a lo sumo $n$ exponenciales en cada prueba determinista. Elegiremos $h\ge1$ grande según $j$ y después $n$ grande. Basta hallar un nivel $l$ tal que
$$
 \max_{k\le i\le n} A_i(2s)\le h\sqrt s,\qquad
 \max_{1\le i<k} L_i(s)>(3+2jh)\sqrt s .
 \tag{CompetidorFase}
$$
Entonces a $u=s+\sqrt s$ la fila ganadora de la segunda prueba permite un premio de al menos $z+s+\max_{i<k} L_i(s)$, estrictamente mayor que (VerticalFase). A ese tiempo el origen ya es al menos $t_k$ por monotonía, pues era $t_k$ en $t_n$. Debe ser mayor, y lo sigue siendo en $D$.

Verificamos el costo de que no exista ese nivel. Para cada reloj las variables
$$
 B_{i,0}=A_i(1),\qquad
 B_{i,b}=2^{-b/2}\sup_{2^{b-1}\le u\le2^b}
                |L_i(u)-L_i(2^{b-1})|,\quad b\ge1,
$$
son independientes en $i,b$ y tienen un momento exponencial de parámetro positivo uniformemente acotado. Basta aplicar la desigualdad de maximal a las exponenciales positiva y negativa del conteo centrado en cada intervalo con parámetro $2^{-b/2}$, usando que el exponente de su media está uniformemente acotado. Además
$$
 2^{-l/2}A_i(2^{l+1})\le\sum_{b=0}^{l+1}2^{(b-l)/2}B_{i,b}.
$$
Al sumar sobre los $q$ niveles la suma de coeficientes de cada $B_{i,b}$ es acotada y hay a lo sumo $C q$ valores de $b$. De aquí, para un conjunto de $d$ filas,
$$
 \mathbb P\left\{\sum_{i\text{ en el conjunto}}\sum_l
       2^{-l/2} A_i(2^{l+1})>h d q\right\}
 \le \exp((C_1-c_1 h)d q).
$$
Con $d=j$ excluimos que falle la primera prueba de (CompetidorFase) en $q/4$ o más niveles, usando el umbral $h/(8j)$ en la última estimación. Con $d=k-1$ excluimos que en $q/4$ o más niveles haya menos de la mitad de las primeras $d$ filas con
$$
                        L_i(s/2)\ge-h\sqrt s ,
$$
usando el umbral $h/16$. Se elige $h$ grande fijo para que ambos errores sean $O(D^{-12})$.

En un nivel con al menos la mitad de esas filas disponibles al instante $s/2$, la segunda prueba de (CompetidorFase) falla con probabilidad condicional a lo sumo $(1-b_h)^{(k-1)/2}$ para cierto $b_h>0$ dependiente también de $j$. En efecto los incrementos en $(s/2,s]$ son independientes, y para cada uno la probabilidad de exceso sobre su media mayor que $(3+(2j+1)h)\sqrt s$ tiene un minorante positivo para $s$ grande por el límite normal de Poisson. En ausencia de nivel ganador y fuera de los dos errores, esta falla con suficientes filas disponibles sucede en al menos $q/2$ niveles. Para un subconjunto determinista se multiplica el costo por condicionamiento sucesivo en las escalas diádicas, sin imponer la condición sobre los últimos $j$ relojes. Una unión sobre a lo sumo $2^q$ subconjuntos cuesta $O(D^{-12})$ eligiendo $k-1$ suficientemente grande según $h,j$. Se toma $E_D$ como la unión de las excepciones de relojes y de la ausencia de (CompetidorFase), lo que prueba (TerminarFase).


### 9.3. Revelar las marcas intermedias

Definimos $\mathsf P_L$ como $\mathsf T$ con integral limitada a $[0,L]$ además de la restricción por el reinicio. Por Cauchy–Schwarz e invariancia de la integral por $\mathsf T$,
$$
 \|\mathsf P_L f\|_2\le \sqrt L\,\|f\|_2 .
$$
Por el argumento de §7.2,
$$
 \|(\mathsf T-\mathsf P_L)G\|_2\le C_K+C_K e^{-bL}\|G\|_2.
$$
Tomamos el $n$ fijo de §9.2. Iterando $G=\lambda+a\mathsf P_LG+a(\mathsf T-\mathsf P_L)G$ un total de $n$ veces y fijando luego $L$ grande según $n,K$, obtenemos
$$
 \tfrac34\|G\|_2\le C_{K,n,L}+a^n\|\mathsf P_L^nG\|_2 .
 \tag{MuchasFilasFase}
$$
En efecto se absorbe $C_K e^{-bL}\sum_{i<n}L^{i/2}$.

La siguiente representación de $\mathsf P_L^nG$ aclara por qué se pueden ensayar sucesos de todas esas filas a la vez. Usamos la inserción en cero sólo en la primera fila, y en las $n-1$ restantes relojes ordinarios. Para cada sucesión de marcas $t_1,\ldots,t_n$ de §9.2 imponemos $t_{i+1}-t_i\le L$ además de las condiciones de reinicio de ese párrafo. Incluimos el reinicio en cero. Sea $\tau_n$ el siguiente reinicio estricto después de $t_n$ en la fila $n$. Entonces
$$
 (\mathsf P_L^nG)(A)
 =\mathbb E\left[
      \sum_{\rm sucesiones}
          \int_{t_n}^{\min(t_n+L,\tau_n)}
             G(\theta_s B_n)\,ds \ \middle|\ A\right] .
 \tag{SucesionesFase}
$$
Aquí $B_n$ es la corriente de la fila $n$ con la sola inserción en cero en la primera. Para verlo se despliegan los operadores integrando en las diferencias $t_{i+1}-t_i$. La prueba con una marca añadida en cada uno de $t_2,\ldots,t_n$ se deshace por Mecke en los $n-1$ relojes independientes. Se usan las alturas resultantes de todas las marcas de la realización, como exige la fórmula de Mecke, y los anclajes al pasar de fila son irrelevantes. Las condiciones de acceso y de reinicio son precisamente las del despliegue. Las versiones simultáneas de las integrales y de las medias se conservan en el ambiente con una marca añadida por el transporte de [objetivo.md](objetivo.md) §27.1.

Si se restringe (SucesionesFase) a un evento $E$ como en (RestriccionFase), su costo después de multiplicar por $a^n$ se acota por la derecha de (RestriccionFase). En efecto, para una realización de las $n$ filas, cada tiempo $s$ de integración pertenece a una sola sucesión, la de los últimos reinicios desde la fila $n$. Al sustituir $G$ por su serie y promediar las filas nuevas de cada término $q_m$ mediante (OrigenEntrada), todos los destinos resultantes descienden de la inserción en la primera fila. Su distancia a esa fila es $m+n-1$. Como $a^{m+n}\le a^{m+n-1}$, la expresión de (RestriccionFase) los cubre, incluso reteniendo el evento común. La proyección original se hace sobre la entrada previa a las $n$ filas.

Fijamos $T=nL$ y luego $D>2T$ suficientemente grande, y descartamos el evento $E_D$ de (TerminarFase). Podemos descartar además los siguientes eventos en las $n$ filas entre cero y $D$.

* Hay más de $b$ marcas en total en $(0,D]$.
* Alguna de ellas ocurre antes de $\delta$ o dos de la misma fila tienen separación menor que $\delta$.

Aquí $b$ es grande fijo y $\delta>0$ pequeño fijo. El costo total de estos descartes en $a^n\mathsf P_L^nG$ es a lo sumo $C_{K,j}+\|G\|_2/4$. En efecto se usa (RestriccionFase) con $\epsilon$ pequeño, y $(1+n+D)^3\sqrt{\mathbb P(E_D)}$ se hace pequeño al aumentar $D$. A $D$ ya fijo las dos probabilidades adicionales se hacen arbitrariamente pequeñas por finitud y simplicidad de los relojes. Todas las elecciones dependen a lo sumo de $K,j$.

### 9.4. Los dos extremos vistos por el corte

Conservemos una sucesión que contribuya en el evento restante. La aplicación $w\mapsto\Lambda_{k-1,n}(w)$ es no decreciente, escalonada y continua a derecha. El intervalo en que vale $t_k$ es $[w_-,w_+)$, donde
$$
 t_k\le w_-\le t_n<w_+\le D .
$$
En efecto la composición en $t_n$ da $t_k$, los orígenes no están en el futuro y el extremo derecho existe por (TerminarFase). Toda la integral de la sucesión está en ese intervalo pues no cambia el último reinicio de la fila $n$ hasta $\tau_n$. En cada uno de los dos extremos hay un salto de $\Lambda_{k-1,n}$ de tamaño al menos $\delta$. Todas sus imágenes son marcas de la fila $k$, y $k\ge2$, por lo que $t_k\ge\delta$ y los demás valores anteriores o posteriores a él distan al menos $\delta$ en el rango consultado, aun cuando el anterior sea negativo.

Por (EntreMarcas) en la entrada $B_n$, el cuadrado de la integral de la sucesión es a lo sumo
$$
 C_D\big(1+V(\theta_{w_-}B_n)+V(\theta_{w_+}B_n)\big).
$$
Hay a lo sumo $b^{n-1}$ sucesiones conservadas para la marca inicial. Usamos Jensen en la esperanza condicional y Cauchy–Schwarz en la suma. Queda tomar esperanzas de los costos de los extremos.

Deshacemos ahora por Mecke la marca inicial, en una unidad de tiempo, y trabajamos con todas las filas ordinarias. Se transporta desde esa marca a cada extremo $w_-$ o $w_+$ de las sucesiones consideradas, contando multiplicidades. Para un extremo dado, cada marca de la sucesión se encuentra entre las $b+1$ anteriores o las $b+1$ posteriores más próximas en su fila, o coincide con el propio extremo. En efecto la ventana desde la marca inicial hasta $D$ unidades después contiene a la vez todo el conjunto de marcas de la sucesión y el extremo, con a lo sumo $b+1$ marcas en el conjunto de filas. Así la multiplicidad es a lo sumo $2(2b+3)^n$. Por el tamaño mínimo de los saltos, el costo en esperanza por unidad se acota por una constante fija por
$$
 \delta^{-1}\mathbb E\int_{(0,1]} V(\theta_w B_n)\,
                                    d\Lambda_{k-1,n}(w)
       =\delta^{-1}\mu_j V
$$
usando (PesoInverso) y traslación en filas. El costo del uno se acota por la cantidad de sucesiones. Con (MuchasFilasFase) y los descartes de §9.3 se deduce (RuidoViaje).

### 9.5. Por qué interesa la dependencia del largo

A lo largo del récord de §8 con $\lambda\asymp1/t$, se tiene
$$
 \lambda\sum_{j\ge0}a^j\,\mu_j V\le C_K H .
 \tag{PromedioViajeFase}
$$
En efecto, $\mu_0=\pi_r$ y desde una llegada el reloj siguiente es independiente, por lo que (VarViaje) de [resolvente_entrada.md](resolvente_entrada.md) §7 da
$$
 \mu_j C\ \ge\ a\mu_{j+1} C+a\mu_j V .
$$
Las funciones se evalúan con las versiones de núcleo. Se multiplica por $a^j$, se suma y se usa $\pi_r C\le C_K R^2$ por §8. Es una prueba en una sola escala geométrica. Si en (RuidoViaje) pudiéramos usar una constante común hasta $j\asymp1/\lambda$, se seguiría $\|G\|_2^2\le C_K(1+H)$, contradictorio con el fallo de la potencia tres. El argumento de §9.2 usa un número de filas que depende de $j$ y en §9.4 hay pérdidas por la longitud entre los dos extremos y por la multiplicidad de las sucesiones. No se obtiene aún una estimación uniforme.

En particular, en el fallo de la potencia tres para cada $j$ fijo se tiene $\mu_j V\gg H$ y al mismo tiempo el promedio de (PromedioViajeFase) es $O_K(H)$. La selección de una distancia con varianza pequeña exigiría por tanto que esa distancia se alejara de todo conjunto fijo.



## 10. Una pérdida a lo sumo exponencial en la cantidad de filas

Se puede precisar la dependencia en el largo de (RuidoViaje) sustituyendo las filas de §9.2 por una cantidad **lineal** en $j$ y haciendo un único corte de tiempo en vez de uno por marca. Existen $C_1,C_2$ localmente uniformes tales que para todo entero $j\ge1$ y $0<\lambda\le1/2$,
$$
 \boxed{\displaystyle
 \|G_\lambda\|_2^2\le C_1(1+j)^2+C_1 e^{C_2 j}\mu_j V .}
 \tag{LargoViajeFase}
$$
La pérdida exponencial procede en particular de (EntreMarcas), que utiliza un intervalo sin marcas del reloj de la fila siguiente, de longitud en esta prueba acotada por $C j$. No se controla el promedio requerido en (PromedioViajeFase).

### 10.1. Llegar a la última fila en tiempo lineal

Escribimos $G=\lambda\sum_{m<n}a^m q_m+a^n\mathsf T^nG$. La primera parte tiene norma $O_K(1+n)$ por (IterarEntrada) a la potencia inicial disponible y Cauchy–Schwarz con los pesos geométricos, pues su suma no excede uno y la suma no ponderada de segundas normas al cuadrado cuesta $O_K(n^{1+\beta})$ con $\beta<1$. En el segundo término usamos (SucesionesFase) **sin** las restricciones de largo $L$. Para cada $n$ la fórmula se obtiene por convergencia monótona. Existe $C_0$ localmente uniforme tal que, para $T=C_0 n$, el aporte con $t_n>T$, incluyendo el factor $a^n$, tiene norma a lo sumo
$$
                          C_K+C_K e^{-b n}\|G\|_2 .
 \tag{AlcanzarFase}
$$
En efecto, como en §9.3, cada llegada prolongada con $m$ filas nuevas da un descendiente de la primera inserción en la fila de desplazamiento $m+n-1$. Su camino desde la marca insertada es un óptimo libre entre esos dos extremos y a tiempo $T$ ha hecho menos de $n$ avances. Sólo hay que considerar destinos a tiempos $s>T$.

Precisamos el uso de los testigos de [objetivo.md](objetivo.md) §27.2 con este nuevo umbral. Se conservan la región $|m+n-1-cs|\le\delta s$, los descartes de costo absoluto, la pendiente $y=r-d_0$ y los parámetros de sus enlaces. El óptimo de desplazamiento prefijado termina más a la derecha que todos los libres a pendiente $y$, salvo la misma excepción individual en $s$. Si a tiempo $T$ tiene desplazamiento $<n$, existe entonces un óptimo libre a $y$ con esa propiedad. De lo contrario el libre estaría por delante a tiempo $T$ y por detrás al final. Se intercambian las partes iniciales hasta el encuentro, de igual premio. Este razonamiento se repite en cada enlace entre el óptimo largo y el corto, pues allí todo desplazamiento final corto es estrictamente menor que el desplazamiento del tramo inicial largo a la misma duración. Al llegar al primer horizonte $T$ se prueba directamente que todos los óptimos libres a pendiente $y-d_1$ tienen desplazamiento $\ge n$ fuera de un error exponencial en $T$. En efecto $v'(y-d_1)$ está separado de cero, $C_0$ se toma con $1/C_0$ menor que la mitad de ese mínimo y la comparación con una pendiente aún menor y (Gauss) excluyen todos los desplazamientos $<n$ a la vez. Este test se toma en el mismo cono truncado. Se obtienen así los mismos testigos comunes de duración a partir de $T$ que en (SalirFila). La suma por niveles de §27.2, en la versión geométrica de (SumaEntrada), prueba (AlcanzarFase). Para $n=1$ la restricción $t_1>T$ es vacía.

### 10.2. Un competidor que usa un número lineal de filas

Para $C_0$ fijado, existen enteros fijos $A_*,K_*$ grandes tales que si $n\ge A_* j$, $T=C_0 n$ y $D=T+(K_*+2)n$, se puede tomar en (TerminarFase)
$$
                           \mathbb P(E_D)\le C e^{-b n}.
 \tag{TerminarLineal}
$$
Los valores de $C,b$ son independientes de $n,j$. La cantidad de filas adicionales crece aquí linealmente con el largo del viaje ensayado.

**Mayorantes para dos segmentos.** En un intervalo de duración $u$, la probabilidad de que desde un sitio dado se puedan cobrar al menos $w$ marcas con exactamente $d$ avances es a lo sumo
$$
                 \frac{u^d}{d!}\,
                     \mathbb P\{\operatorname{Pois}(u)+d\ge w\}.
 \tag{ContarFase}
$$
En efecto se suman por Mecke las posibilidades de los $d$ tiempos de entrada en filas consecutivas. Dados esos tiempos, la suma de las marcas que se cobran permaneciendo en cada fila tiene ley de Poisson de media $u$. Para $d=0$ se usa la misma fórmula. Se puede fijar el destino en vez del origen, que está determinado por el desplazamiento.

Como en §9.2, sea $z$ la altura de la fila uno tras la inserción. Si el origen en la fila $k-1$ a tiempo final $D$ es $t_k$, el premio hasta $T$ en ese camino se puede realizar desde $z$ por las condiciones de la sucesión de reinicios. En efecto la altura en el paso a la fila $k$ proviene de esa sucesión y se puede usar la lista seleccionada después de dicho paso. Por (ContarFase) desde la fila uno a tiempo cero, salvo probabilidad $C e^{-b n}$ el premio adicional hasta $T$ no excede $C_3 n$, con $C_3$ fijo según $C_0$. Basta sumar para $0\le d\le n$, usar $\sum_d T^d/d!\le e^T$ y elegir $C_3$ grande en Chernoff.

Pongamos provisionalmente $K_*=K'$ y $u=(K'+2)n$. En el segundo segmento sólo se usan las $j$ filas finales. Dado $\alpha>0$ fijo y $K'$ fijo grande, para $A_*$ suficientemente grande la probabilidad de que un camino de desplazamiento $\le j$ hasta la fila $n$ en ese tiempo gane más de
$$
                           u+\alpha\sqrt{K'}\,n
$$
es a lo sumo $C e^{-b n}$. En efecto en (ContarFase) para $d\le j\le n/A_*$ la probabilidad de Poisson se acota por $e^{-b' n}$ con $b'>0$ independiente de $A_*$ a partir de un umbral. La suma de los prefactores es a lo sumo
$$
 (n+1)\exp\left(\frac{n}{A_*}\log(e(K'+2) A_*)\right)
$$
por $d!\ge(d/e)^d$ y monotonía del exponente en $d\le u$. Primero se fija $K'$ y después $A_*$.


**Minorante desde la fila uno.** A tiempo $T$ esa fila tiene altura al menos $z$. Para cada paso a la fila siguiente se utiliza un período de tiempo $K'$. En las dos mitades se puede cobrar la primera en la fila inicial y la segunda en la siguiente, siempre que la segunda tenga alguna marca en su mitad. También se puede elegir toda la primera mitad en la fila siguiente, contando desde la primera marca de entrada. Sean $P,Q$ los conteos de las dos filas en la primera mitad y $R'$ el de la fila siguiente en la segunda. Si $R'>0$ se garantiza un premio $\max(P,Q)+R'$ y se termina en la fila siguiente. Si $R'=0$ se toma la opción de permanecer en la fila inicial y se prolonga el período hasta la primera marca posterior de la fila siguiente. En este caso se garantiza al menos $P$ y se cumple el avance. Las opciones se seleccionan al final del período con los relojes hasta ese tiempo. Las duraciones resultantes son tiempos de parada. El algoritmo se repite en las filas sucesivas con incrementos independientes por la propiedad de Markov fuerte.

La media de cada premio garantizado es al menos $K'+c_4\sqrt{K'}$ con $c_4>0$ absoluto para $K'$ grande. En efecto los tres conteos son independientes de media $K'/2$, y la ganancia media respecto de $P+R'$ es $(1-e^{-K'/2})\mathbb E|Q-P|/2$. La segunda potencia de $Q-P$ tiene media $K'$ y la cuarta $3(K')^2+K'$, por lo que basta la interpolación de momentos. Los suplementos de tiempo se dominan por exponenciales independientes de tasa uno. Así para $K'$ fijo grande, salvo probabilidad $C_{K'}e^{-b_{K'} n}$, se llega en tiempo $u$ y se garantiza un premio total de al menos
$$
                       (K'+c_4\sqrt{K'}/2)(n-1)
$$
usando $n-1$ períodos. Se aplica Chernoff a las sumas de duraciones y a la cola inferior de los premios. Si el tiempo disponible se agota, se declara fallo en ese mismo instante, de modo que la prueba es medible hasta $D$. Un acceso anticipado se prolonga permaneciendo en el destino.

Tomamos $\alpha=c_4/8$ y $K'$ suficientemente grande para que $(c_4/2-\alpha)\sqrt{K'}>C_3+3$. Para $n$ grande el competidor supera entonces la suma de los dos mayorantes. Finalmente se elige $A_*$. Como el origen a tiempo $t_n$ era $t_k$, por monotonía en $D$ sólo puede haber pasado a un valor estrictamente mayor. La unión de los fallos de los tres testigos constituye $E_D$, y sus probabilidades prueban (TerminarLineal), ajustando el prefactor para $n$ acotado.

### 10.3. Multiplicidad de los extremos y conclusión

Tomamos $n=\lceil A_*j\rceil+n_0$ con $n_0$ suficientemente grande fijo. Conservamos las sucesiones con $t_n\le T$ y descartamos $E_D$. Descartamos que haya más de $C_5 n$ marcas en la fila $n$ en $(0,D]$, o que en la fila $k$ haya una marca antes de $e^{-n}$ o dos a distancia menor que $e^{-n}$ en ese intervalo. Para $C_5$ grande fijo la probabilidad total es $O(e^{-b'n})$ con $b'>0$, por (TerminarLineal), Poisson y Mecke para las parejas. El costo de (RestriccionFase) queda acotado por
$$
                     C_K(1+n)+\tfrac14\|G\|_2 .
$$
En efecto en la prueba de esa estimación el único costo aditivo que crece es $D=O(n)$ de los tiempos iniciales. Se usa allí un $\epsilon$ fijo pequeño y $n_0$ grande para que la exponencial domine el factor cúbico. Por (AlcanzarFase) y la primera parte de la serie geométrica, basta estimar las integrales conservadas.

Un detalle permite evitar una multiplicidad exponencial en el número de filas. **Cada $t_n$ determina todas las marcas previas** aplicando los últimos reinicios en la realización con todas las marcas. Por lo tanto hay a lo sumo $C_5 n$ sucesiones por marca inicial en el conjunto conservado. Incluso tras deshacer esa inserción, para cada extremo $w_-,w_+$ sólo pueden contribuir las $C_5 n$ marcas más cercanas de la fila $n$ en cada dirección y la del propio extremo, pues el extremo y $t_n$ están en el mismo intervalo de longitud $D$ desde $t_1$. Cada $t_n$ sigue determinando su marca inicial. El transporte de §9.4 tiene así multiplicidad $O(n)$. Los saltos de $\Lambda_{k-1,n}$ en los dos extremos son por lo menos $e^{-n}$ y la separación entre extremos está acotada por $D$. Para cada sucesión el intervalo $[t_n,\tau_n)$ está incluido en $[w_-,w_+)$, pues hasta el siguiente reinicio no cambia la primera decisión de la composición inversa.

En la integral de la función $G$ se separa $\lambda$ antes de aplicar (EntreMarcas). Los intervalos de integración de las distintas sucesiones son disjuntos salvo extremos, todos contenidos en $[0,D]$. Por tanto el costo total de la parte constante es $\le D$ antes del cuadrado. En el resto se aplica (EntreMarcas) en $[w_-,w_+]$ con costo $2 e^D$ por la suma de las dos varianzas. Se utiliza Jensen, se paga $C_5 n$ en Cauchy–Schwarz y el transporte anterior cuesta a lo sumo $C n e^n\mu_j V$. La suma de los costos al cuadrado es $\le C_K(1+n)^2+C_K n^2 e^{D+n}\mu_j V$. Se absorben las partes pequeñas fijando $n_0$ grande. Como $D=O_K(n)$ y $n=O_K(1+j)$, esto demuestra (LargoViajeFase).



## 11. Acortar la ventana y eliminar la multiplicidad de los saltos

**Mejora de §10 bajo una potencia disponible.** Sea $2<p_0\le3$ una potencia disponible en un compacto ampliado, $\xi_0=(p_0+1)/(2p_0)$, $\beta_0=(5-p_0)/(2p_0)$. Fijemos $\xi_0<\alpha<1$. Se puede tomar la potencia inicial de [G] sin suponer la conclusión buscada. Vamos a probar, para $j\ge1$ y $0<\lambda\le1/2$,
$$
 \boxed{\displaystyle
 \|G_\lambda\|_2^2\le
 C\left(1+\lambda^2 j^{2+\beta_0}\right)+C e^{C j^\alpha}\mu_j V.}
 \tag{VentanaViajeFase}
$$
Las constantes dependen del compacto, de la potencia utilizada y de $\alpha$. El cambio de muestreo usará dos viajes desde tiempos **deterministas** en la fila de partida, sin seleccionar por tamaño de salto de $\Lambda_j$.

### 11.1. Localizar dos pasos intermedios en la prueba ponderada

Usamos las filas $1,\dots,n$ con $n=A_*j$, $A_*\ge2$ entero fijo a elegir y $k=n-j+1$. El origen en la fila cero es un tiempo ordinario, sin marca insertada. Sea $\bar G=\int_0^1G\circ\theta_u\,du$. De (OrigenEntrada) con peso $G$ se deduce
$$
 \bar G(A)=
 \lambda\sum_{m<n}a^m\int_0^1 q_m(\theta_u A)\,du
    +a^n\mathbb E\left[
        \int_{X_{0,n}(0)}^{X_{0,n}(1)}G(\theta_s B_n)\,ds
             \ \middle|\ A\right].
 \tag{DosCortesFase}
$$
El primer término cuesta $C_K\lambda n^{1+\beta_0/2}$ en segunda norma por (MediaEntrada). En el segundo, los tiempos de paso $t_i$ se obtienen desde $s$ retrocediendo por últimos reinicios, con $t_1\in(0,1]$ salvo extremos. En particular $t_n$ es el último reinicio de la fila $n$ hasta $s$ y el paso en $t_i$ es una entrada a la fila $i$.

Para $n$ grande podemos limitar el segundo término a
$$
       |t_i-(i-1)/c|\le C_0 n^\alpha,\qquad i=k,n ,
 \tag{DosPasosFase}
$$
a costo en segunda norma
$$
 C(1+\lambda n^{1+\beta_0/2})+o(1)\|G\|_2 .
 \tag{ErrorPasosFase}
$$
Aquí y en adelante $o(1)$ es uniforme en $\lambda$ y en el compacto al crecer $n$. En la misma prueba puede retirarse para cada marca inicial $t_1$ un evento de los relojes de las $n$ filas entre $t_1$ y $t_1+C_* n$, de probabilidad menor que cualquier potencia inversa de $n$, siempre que se defina en coordenadas relativas a $t_1$, sin usar los relojes anteriores y sin mirar la marca en ese instante. $C_*$ es cualquier constante fija. Demostramos ambos controles.

**Despliegue y tiempos cortos.** Expandimos $G$ en la integral por su serie y aplicamos (OrigenEntrada) hacia las filas posteriores a $n$. Esto equivale a medir los tiempos de llegada en la fila $b$ para todo $b\ge n$ con pesos $\lambda a^b$, y a conservar aquéllos con origen en $(0,1]$. Para las estimaciones se usa Mecke en la marca $t_1$, se centra allí la observación y se aplica Minkowski en $t_1$. Tras el centrado los tiempos de llegada se denotan por $S$ y las inserciones se leen como en (RestriccionFase), conservando $\chi$. Elegimos $T=C_*n$ con $C_*$ suficientemente grande para que $cT/2>n$ y para los eventos fijos adicionales. Para $S\le T$ los términos con $b\le 4T+2$ cuestan $O_K(\lambda n^{1+\beta_0/2})$ por (MediaEntrada), pues antes de restringir y después de proyectar en la entrada dan $q_b$ por (EntradaPosterior). Para $b>4T+2$ el costo es exponencial en $T$ por el cono de acceso desde la marca. Este argumento no multiplica ninguna excepción en registros ocultos por el valor máximo de $G$.

**Extremo de la lista.** Para $S>T$ y $d=b-1$ restringimos a $|d-cS|\le S^\alpha$. El costo es acotado uniformemente. En efecto para $d>3S$ se usa el cono. Si $d\le3S$ y $y=|d-cS|>S^\alpha$, el premio de la semilla desde la fila uno, corregido por $rd$, queda por debajo de $Sv$ en al menos $c_1 y^2/S$ salvo error de toda potencia inversa de $S$. Se compara la recta de pendiente $r+\epsilon(d-cS)/S$ en el destino y se usa (CU), [A] (Sand) y la presión a parámetro $S^{-1/p_0}$. La pérdida frente a la escala típica crece por una potencia porque $2\alpha-1>1/p_0$. En cambio la altura ordinaria en el destino menos la inicial en la fila uno, con corrección $rd-Sv$, tiene norma de orden $l$ a lo sumo
$$
                  C_l(S^{1/p_0}+(1+y)^{2/(p_0+1)})
$$
por la estimación característica y (EspP), separando el tramo espacial al final como en [objetivo.md](objetivo.md) §26.4. Ambas escalas son menores que $y^2/S$ por una potencia de $S$, pues $\alpha>\xi_0$. La ganancia inicial de la inserción tiene momentos locales de todo orden. La condición de descender de ella exigiría que la semilla alcanzara la altura ordinaria con esa ganancia. Por Markov a orden alto el error vuelve a ser menor que cualquier potencia inversa, lo que basta para sumar las normas e integrar sobre $S$. Se usa Jensen al proyectar una indicadora de error de cada par $d,S$.


**Confinamiento entre los extremos.** Usamos la prueba de (LineaFija) de [afinidad.md](afinidad.md) §5.1 en la recta. Para cualquier $\epsilon>0$ fijo y $u$ grande, salvo probabilidad menor que toda potencia inversa de $u$, en cada desplazamiento $d$ con $|d-cu|\le 2u^\alpha$ todos los óptimos desde la fila uno después de $t_1$ y hasta esa fila de destino a duración $u$ permanecen a distancia $\le\epsilon u^\alpha$ del segmento entre los extremos. Este test sólo consulta los relojes de las primeras $O(u)$ filas en la losa. En efecto para cada desplazamiento se toma $r'$ con $v'(r')=d/u$ en el compacto ampliado. Se utiliza el déficit de [F] (Pu) en el acceso, la cota exponencial del fallo de acceso y el mayorante de premio a través de cada sitio intermedio mediante las pendientes $r'\pm b u^{\alpha-1}$ en el primer tramo, con $b>0$ pequeño, y $r'$ en el segundo. El margen $\epsilon' u^{2\alpha-1}$ supera la escala $u^{1/p_0}$ por una potencia. Las comparaciones a tiempos enteros bastan por monotonía de los desplazamientos y se suman sólo polinómicamente muchas pruebas de [A] (Sand). Es la misma demostración sin la necesidad de (Clon) para el mayorante.

Aplicamos primero esta afirmación a $u=S$, a costo absoluto sumable como en el párrafo anterior. Después se usa en las losas de duraciones $u_l=2^l T\le S$ que empiezan todas en la misma marca inicial. Se elige $\epsilon$ con $(1+\epsilon)2^\alpha<2$, de modo que $(1+\epsilon)u_l^\alpha<2u_{l-1}^\alpha$ para $l>0$. Así en el mayor nivel se tiene desviación $\le2u_l^\alpha$ por el segmento hasta $S$ y, de nivel a nivel, se conserva esa tolerancia por la prueba del nivel mayor. Todo prefijo es óptimo entre sus extremos. En la última aplicación con duración $T$ la trayectoria queda a distancia $\le(2+\epsilon)T^\alpha$ de la recta característica en todo $[0,T]$. Esto fuerza la entrada a las filas $k,n$ antes de $T$ y da (DosPasosFase) por $c$ separado de cero y $t_1\in(0,1]$.

Los posibles errores de las losas $u_l$ se cobran sólo en destinos $S\ge u_l$ mediante (RaroFila). Para ver la sumabilidad con la norma geométrica, se repite (RestriccionFase) en la región conservada de §26.4 de [objetivo.md](objetivo.md), donde ya se quitaron los defectos de costo absoluto una única vez. En la fila con entrada superior se truncan sus niveles $\ell$ en $\lceil\log u_l\rceil$, de modo que el costo de los niveles mayores es $C u_l^{-b}\|G\|_2$ por (GradFila) para algún $b>0$ al tomar $\theta$ fijo pequeño. En los niveles inferiores el multiplicador $e^{\theta(1+\ell)}$ es polinómico y los testigos cuestan menos que toda potencia inversa por (RaroFila), pues están en $O(u_l)$ filas. Con la altura previa superior se usa directamente la versión con $Z_m$. Se suma en $l$, quedando $o(1)\|G\|_2$. Un evento adicional como el del enunciado se paga en la primera losa por la misma prueba. Así queda justificado (ErrorPasosFase).

### 11.2. Encerrar todos los tiempos de salida por dos cortes deterministas

Ponemos
$$
 u_\pm=(k-2)/c\ \pm M n^\alpha,\qquad
 w_\pm=(n-1)/c\ \pm L n^\alpha,
 \qquad Y_\pm=X_{k-1,n}(u_\pm)
$$
con $M>C_0+1$ y $L$ grande fijo según $M$. En una realización que conserva alguna llegada de (DosCortesFase) tras los descartes de §11.1 y los que especificaremos ahora, se cumple
$$
    w_-\le Y_-\le s<Y_+\le w_+ .
 \tag{EncerrarFase}
$$
En particular **los mismos** dos viajes de largo $j$ en las últimas filas encierran todas las llegadas conservadas. Para el orden intermedio basta (DosPasosFase) y $\Lambda_{k-1,n}(s)=t_k$, pues el centro de $u_\pm$ difiere de $(k-1)/c$ en $1/c$, absorbido por $(M-C_0)n^\alpha$ para $n$ grande. Para el orden exterior probaremos que los orígenes en la fila $k-1$ al tiempo $w_\pm$ no están en $[u_-,u_+]$. Como a tiempo $t_n\in(w_-,w_+)$ el origen es $t_k$, la monotonía y la inversión darán el resultado.

**Comparaciones deterministas de premios.** Escribimos $P_n=n^{2\alpha-1}$. Para una semilla de duración $y$ y desplazamiento $d$ cercano al característico, las siguientes cotas rigen para la recompensa $H_{x,x+y}$ de la semilla con los sitios implícitos,
$$
 -C\frac{(d-cy)^2}{y}-P_n
 \le H_{x,x+y}+rd-vy
 \le -c_1\frac{(d-cy)^2}{y}+P_n .
 \tag{BandaFase}
$$
Se usarán en dos rangos, de la fila uno a la fila $n$ y de la fila $k-1$ a la fila $n$, con $d=n-1$ o $d=j$, respectivamente. Las duraciones son $d/c+O(n^\alpha)$, con constantes fijas, de modo que $y\asymp n$ para cada elección de $A_*$. Las constantes $C,c_1$ pueden tomarse independientes de $A_*,M,L$ para $n$ suficientemente grande según ellos. En efecto para la pendiente $\rho$ tal que $v'(\rho)=d/y$, (CU) acota entre constantes positivas por $(d-cy)^2/y$ la pérdida
$$
               y(v(r)-v(\rho))+(\rho-r)d .
$$
En esa pendiente el déficit en acceso cuesta $O_l(y^{1/p_0})$ en cada norma por [F] (Pu), con probabilidad exponencial de falta de acceso. El exceso tiene cola exponencial en esa escala por la comparación con la recta al destino y [A] (Sand). Por $2\alpha-1>1/p_0$ las excepciones cuestan menos que toda potencia inversa de $n$.

Requerimos (BandaFase) simultáneamente con tiempo inicial $x=t_1$ en la primera pareja de filas, y $x\in[u_-,u_+]$ en la segunda, y tiempo final entre $w_-$ y $w_+$ en las dos. Este control se obtiene en coordenadas relativas a $t_1$ ampliando los intervalos por dos unidades, aplicando las pruebas con tolerancia $P_n/2$ en la malla entera y luego encajando cada intervalo entre los dos redondeados, con pérdida determinista acotada. La recompensa de una semilla es no decreciente al ampliar el intervalo porque se puede permanecer al inicio o al final. Las duraciones son positivas y los redondeos de $x\in[u_-,u_+]$ quedan después de $t_1$ para $n$ grande. El test sólo usa las filas $1,\ldots,n$ en la losa posterior a la primera marca y el costo se admite en §11.1.


**El origen en los dos tiempos de prueba.** En la sucesión conservada la altura en la fila $n$ a tiempo $t_n$ se realiza desde la altura $z=h_1(t_1)$, pues en cada una de las marcas intermedias se reinicia y hasta la siguiente entrada no hay otro reinicio en esa fila. Usando primero el mayorante de (BandaFase) entre las filas uno y $n$ y luego su minorante desde $k-1$ en cualquier $x\in[u_-,u_+]$ hasta $n$ en $t_n$, se obtiene
$$
 h_{k-1}(x)\le z+v(x-t_1)-r(k-2)
                           +(2+C_2 A_* M^2)P_n .
$$
Aquí $|(t_n-x)-j/c|\le (C_0+M)n^\alpha$, y $t_n-x\ge j/(2c)$ para $n$ grande. Si el origen a tiempo $w_\pm$ fuese uno de esos $x$, el tramo posterior a $x$ añadiría un premio de desplazamiento $j$ con $|(w_\pm-x)-j/c|\ge (L-M)n^\alpha$. La marca de entrada en la fila $k$ en $x$ **sí** se cobra. Para el mayorante se usa la semilla que empieza en la fila $k-1$ en un punto de malla estrictamente anterior a $x$ a distancia a lo sumo dos, quedándose hasta poder seguir el mismo tramo. Este ajuste sólo cambia constantes aditivas. Por la segunda pareja de pruebas,
$$
 h_n(w_\pm)\le z+v(w_\pm-t_1)-r(n-1)
          +(4+C_2 A_* M^2-c_2 A_* (L-M)^2)P_n .
$$
En cambio desde la fila uno a tiempo $t_1$ se tiene el minorante
$$
 h_n(w_\pm)\ge z+v(w_\pm-t_1)-r(n-1)
                                -(1+C_3 L^2)P_n .
$$
Las constantes $C_2,C_3,c_2>0$ dependen sólo de los márgenes de (CU) y de $c$. Fijamos $A_*$ con $c_2A_*>4C_3$, y luego $L$ suficientemente grande según $A_*,M$ para hacer incompatibles esas cotas. Esto prueba (EncerrarFase). No se condicionó en la altura absoluta $z$ ni en un perfil exterior para obtener los testigos.

### 11.3. Aplicación de la varianza

En (DosCortesFase), el aporte conservado es a lo sumo
$$
 \mathbb E\left[
  \mathbf1_{\{Y_+-Y_-\le2L n^\alpha\}}
             \int_{Y_-}^{Y_+}G(\theta_s B_n)\,ds\ \middle|\ A\right].
$$
La afirmación se aplica también cuando se hicieron restricciones después de expandir $G$ en filas posteriores. Para cada término de esa serie, toda llegada conservada tiene tiempo de paso $s$ en la fila $n$ dentro del intervalo indicado. Se pueden retirar entonces las restricciones y promediar las filas posteriores a $n$ por independencia, recuperando $G$. Usamos Jensen, separamos la parte $\lambda$ de costo a lo sumo $2L\lambda n^\alpha$, y aplicamos (EntreMarcas) en los dos extremos. Ambos tienen ley marginal $\mu_j$ para la corriente vista desde la llegada, porque $u_\pm$ son deterministas y la entrada en la fila $k-1$ es ordinaria cuando se retiran las restricciones. El resto cuesta en norma a lo sumo $2e^{L n^\alpha}\sqrt{\mu_j V}$. Combinamos con (ErrorPasosFase), (CostosFase) para $\bar G$ y $n=A_* j$. Se absorbe el término $o(1)\|G\|_2$ para $n$ grande y se usa §9 para $j$ acotado. Esto prueba (VentanaViajeFase).

El término exponencial es el costo de pedir silencio en una fila en todo un intervalo de longitud transversal. La localización evita pagar por el número de marcas y por la separación entre dos orígenes próximos. No justifica que dos puntos de entrada a esa distancia tengan probabilidad uniformemente positiva de llegar juntos a través de una sola fila.



## 12. Predicción desde el exterior de varios intervalos

**Aplicación de [objetivo.md](objetivo.md) §33.** Se puede proteger a la vez el pasado y el futuro de la corriente dejando libre un intervalo, o ambos lados de una ventana espacial. La concentración condicional se acota en cada norma finita. La misma prueba admite un vector de observaciones separadas y el muestreo de un tándem desde una llegada aleatoria en una fila anterior. Usamos (CU) y una potencia disponible $2<p_0\le3$ en el compacto ampliado. Sean
$$
       \xi=\frac{p_0+1}{2p_0},\qquad
       \sigma=\frac{1/\xi-1}{2}=\frac{p_0-1}{2(p_0+1)} .
$$
Todas las constantes son locales en la pendiente. Las observaciones se toman primero en el equilibrio ordinario. La extensión del muestreo está en §12.4.

### 12.1. Variables y enunciado

Fijamos $d\ge1$ entero. Para $T\ge1$ consideramos una de las dos familias siguientes. En la familia espacial $T$ es entero. $x$ es una fila fija, y $i=1,\ldots,d$.

* **Temporal.** Los centros son $s_i=4(i-1)T$ en la fila $x$. Observamos $F_i=h_x(s_i)-h_x(-T)$. Admitimos también sustituir la primera altura por su promedio sobre $[s_i-\epsilon_i T,s_i]$ para cualquier $0<\epsilon_i\le1/8$. La información exterior $\mathcal H$ contiene toda la trayectoria $h_x(s)-h_x(-T)$ para
$$
             s\notin\bigcup_{i=1}^d(s_i-T,s_i+T).
$$
* **Espacial.** Los centros son $x_i=x+4(i-1)T$ a tiempo cero. Observamos $F_i=h_{x_i}(0)-h_{x-T}(0)$. La información exterior contiene todas las diferencias $h_y(0)-h_{x-T}(0)$ para
$$
             y\notin\bigcup_{i=1}^d(x_i-T,x_i+T).
$$

Aquí $\mathcal H$ es la sigma-álgebra generada por los datos indicados. Incluye, en particular, la diferencia de alturas **entre los dos bordes de cada intervalo**. La referencia que se resta se puede cambiar por cualquier combinación medible de observaciones exteriores usando las mismas diferencias. También se puede añadir a $\mathcal H$ el registro completo de las filas $\le x-\lceil 5T^{1/\xi}\rceil$, con sus relojes, corrientes y gradientes en todos los tiempos.

Para una probabilidad condicional tomamos el núcleo usual de la ley de $F=(F_1,\ldots,F_d)$ dada $\mathcal H$. Dadas las tolerancias $b_i\ge0$, sea $\mathcal Q$ la mayor masa condicional de un rectángulo $\prod_i[z_i-b_i,z_i+b_i]$, entendida como supremo. Para todo $1\le q<\infty$ se tiene
$$
 \boxed{\displaystyle
        \|\mathcal Q\|_q
          \le C_{K,d,q}\prod_{i=1}^d
                        \min\{1,(1+b_i)T^{-\sigma}\}.}
 \tag{VentanasExterior}
$$
El alcance es en norma de la concentración condicional. No se obtiene una cota para cada realización de los datos exteriores. Para la medibilidad se puede aproximar el supremo por centros racionales y radios $b_i+1/l$, pasando primero al supremo para cada $l$ y después al límite en $l$. El límite es el supremo original. Si la masa límite es positiva, centros aproximadamente óptimos tienen una subsucesión acotada porque una probabilidad en dimensión finita es ajustada y luego una convergente. Los rectángulos quedan dentro de cualquier ampliación del rectángulo límite a partir de algún índice. Esto da el sentido menos inmediato de la igualdad.

### 12.2. Testigos antes de la intervención

Damos los detalles que cambian en la prueba de §33. Para la familia temporal consideramos como destinos de prueba los centros, los extremos de cada promedio y los tiempos extremos de cada hueco, en la fila $x$. Para la espacial se usan los centros y los dos sitios extremos de cada hueco. Denotemos por $\mathcal V$ la lista de destinos, con a lo sumo $4d$ elementos. Para $v=(y,s)$ su recta a tiempo $-u$ es $l_v(u)=y-c(u+s)$, $c=v'(r)$. En el intervalo $0\le j\le J$ ponemos
$$
 L_j=2^{-j}T^{1/\xi},\quad b'_j=(cT/32)\,2^{-j/4},
 \qquad J=\max\{j:L_j\ge 10d T\}.
$$
Basta $T$ grande según $d$. Elegimos los caminos óptimos coherentes con el desempate por el predecesor izquierdo. Sea $E_j$ el evento de que, en $L_j\le u\le2L_j$, los caminos hacia todos los destinos de prueba queden a distancia $\le b'_j$ de sus rectas. Para $j\ge1$ se usa $D_j$ de (TestigoAnterior) para toda esta lista. Es la unión de los fallos de la prueba hacia los dos extremos enteros exteriores a $l_v(2L_j)\pm b'_j$ a tiempo $-2L_j$, con tolerancia $(b'_{j-1}-b'_j)/2$ en la losa anterior de duración $2L_j$. Ponemos $D_0$ seguro.

Por el mismo argumento de orden y [G] (TubM) tenemos $E_{j-1}^c\cap E_j\subset D_j$ y, para todo $l$ fijo,
$$
              \mathbb P(E_J^c)\le C_l 2^{-lJ},
       \qquad \mathbb P(D_j)\le C_l 2^{-lj} .
 \tag{MuchosTestigos}
$$
En efecto los radios divididos por $L_j^\xi$ son de orden $2^{j(\xi-1/4)}$, se permite elegir el orden del momento suficientemente alto y todas las duraciones de las pruebas son comparables con $L_j$ en su nivel respectivo. El redondeo cuesta a lo sumo uno y $\min b'_j\to\infty$.

En $L_j<u<2L_j$, para cada centro se toma la banda de radio $cT/4$ alrededor de su recta. Las bandas son disjuntas. En $E_j$, los caminos a todos los puntos observados de cada componente quedan dentro de su propia banda y fuera de las demás. Para los promedios se usa el orden de los caminos hacia distintos tiempos en la misma fila. Los caminos a todos los datos exteriores permanecen fuera de todas las bandas mientras cruzan la losa. Esto sigue por orden desde las dos puntas de cada región protegida. En particular en tiempos posteriores al último hueco, el camino hacia un destino posterior en la misma fila pasa a la altura temporal del último borde por un sitio a su izquierda o igual, por lo que durante la losa queda al mismo lado. Para tiempos anteriores basta comparar en el tramo común, o bien el destino es ya anterior a toda la losa. En el caso espacial se usa el orden de los sitios en un mismo tiempo. Para una historia de tiempos completa se puede trabajar primero con racionales y con los bordes deterministas. Las afirmaciones se extienden a toda la historia por continuidad a derecha. Todas las bandas usan sólo filas estrictamente posteriores al registro adicional permitido en §12.1.


### 12.3. Variación en varias bandas y concentración condicional

Sea $C$ un evento de los datos exteriores $\mathcal H$. Aquí se pide una cota que retenga una potencia de $\mathbb P(C)$. Tomemos predictores $Z_i$ medibles en esos datos. Condicionamos en todo el ambiente fuera de la unión de bandas de un mismo nivel $j$, incluido el estado y el pasado antes de la losa. No se está condicionando en las observaciones protegidas. En las $d$ bandas tomamos medidas de Poisson auxiliares independientes con parámetro de intensidad. En la banda $i$ de volumen $V_i\asymp_K T L_j$ se deja variar $z_i\in[-\delta_i,\delta_i]$ con $\delta_i=1/(2\sqrt{V_i})$ y se retienen los puntos de parámetro a lo sumo $1+z_i$. Por §33.2 la mezcla uniforme producto domina la ley ordinaria con un factor a lo sumo $C^d$.

Llamemos éxito a que en el ambiente de parámetro $(z_i)_i$ ocurra
$$
                     C,\quad E_j,\quad |F_i-Z_i|\le b_i\quad(1\le i\le d).
$$
Separamos primero los ambientes mínimos, de parámetros $-\delta_i$. Dado el exterior de las bandas y lo revelado hasta esos mínimos, los puntos posteriores son independientes de una banda a otra. Para un éxito simultáneo ocurren los siguientes hechos.

1. En el ambiente mínimo se verifica $C$. De hecho todos los datos de $\mathcal H$ coinciden con los del éxito. Se borran marcas que los óptimos hacia esos datos no utilizaban. Las funciones de la información protegida se fijan en versiones comunes. Las leyes a parámetros deterministas son absolutamente continuas respecto de la ordinaria.
2. Para cada $i$, dejando sólo su parámetro en $z_i$ y los restantes en los mínimos, la observación $F_i$ conserva su valor y su predictor también. Las trayectorias escogidas hacia los destinos de la componente $i$ utilizaban sólo esa banda. Tras las supresiones permanecen óptimas y en la banda $i$. Para evitar cualquier discusión sobre desempate, en la prueba de una sola banda se puede pedir sólo que **existan** trayectorias óptimas que permanezcan en ella, para todos los tiempos del promedio si lo hay.

En la prueba de una sola banda del punto 2 usamos como referencia la altura a restar y el predictor del ambiente mínimo, ya dados al condicionar. Pedimos que la **altura** objetivo, o su promedio, difiera de esa suma fija en a lo sumo $b_i$, y la existencia de los óptimos descritos. El éxito original proyecta dentro de este conjunto unidimensional. La observación se calcula con ancla anterior a la losa. Esta precisión permite prescindir de que en otros parámetros de la prueba unidimensional la referencia se conserve.

Como en (DosIntensidades), al primer éxito de esa prueba se eligen los óptimos dentro de la banda y se siguen agregando marcas sólo en ella. El primer éxito es una parada en la coordenada de intensidad por la finitud del número de saltos. Se puede seleccionar mediblemente por las listas en el cono finito, incluyendo en los promedios los tramos de observación de altura constante. Si hay un nuevo éxito a un incremento $w$, el aumento del promedio no supera $2b_i$ mientras cada trayectoria seleccionada admite al menos el conteo de las nuevas marcas en su fila a lo largo de la losa. Este conteo tiene ley condicional $\operatorname{Pois}(w L_j)$. Por Fubini y Markov, la probabilidad de otro éxito se acota por $2\mathbb P\{\operatorname{Pois}(wL_j)\le4b_i\}$, incluyendo el caso $b_i=0$. La fracción esperada del intervalo de parámetros con éxito es a lo sumo $C_K(1+b_i)\sqrt{T/L_j}$.

Las pruebas unidimensionales son independientes dados los datos mínimos y el ambiente exterior a las bandas, porque en cada una las otras bandas se dejan en el mínimo y la referencia ya está fijada. Así se puede multiplicar el costo, sin suponer independencia de los óptimos en el ambiente simultáneo. Como $D_j$ se conoce antes de la losa,
$$
 \mathbb P\{C,D_j,E_j,\ |F_i-Z_i|\le b_i\ \forall i\}
 \le C_{K,d}\Big(\frac{T}{L_j}\Big)^{d/2}
          \prod_i(1+b_i)\ \mathbb P_{\min,j}(C\cap D_j),
 \tag{ProductoBandas}
$$
donde $\mathbb P_{\min,j}$ es la ley con las intensidades mínimas del nivel. El argumento sólo necesita que los datos protegidos en el ambiente mínimo coincidan con los de cada éxito, sin monotonicidad de los predictores.

El cociente de densidades de $\mathbb P_{\min,j}$ respecto de la ordinaria tiene todos los momentos positivos acotados uniformemente en $j,T$ para $d$ fijo. En efecto cada factor tiene momento de orden $l$ igual a $\exp\{V_i((1-\delta_i)^l-1+l\delta_i)\}$, acotado por definición de $\delta_i$. Para todo $0<\theta<1/2$ se deduce por Hölder
$$
        \mathbb P_{\min,j}(C\cap D_j)
          \le C_{\theta,d}\,\mathbb P(C)^{1-2\theta}
                                   \mathbb P(D_j)^\theta .
$$
Si se cumple $E_J$ usamos el primer nivel exitoso de localización, para el cual ocurre $D_j$. El resto cuesta a lo sumo $\mathbb P(C)^{1-2\theta}\mathbb P(E_J^c)^{2\theta}$. Al sumar (ProductoBandas) y usar (MuchosTestigos) con $l$ suficientemente grande según $d,\theta$, se obtiene
$$
 \mathbb P\{C,\ |F_i-Z_i|\le b_i\ \forall i\}
 \le C_{K,d,\theta}\,\mathbb P(C)^{1-2\theta}
                   T^{-d\sigma}\prod_i(1+b_i).
 \tag{EventoExterior}
$$
Se usa $T/L_j=2^j T^{-2\sigma}$ y $2^J\asymp_d T^{2\sigma}$. Para obtener los mínimos en (VentanasExterior) se retienen sólo las pruebas con $(1+b_i)T^{-\sigma}\le1$. Los mismos destinos protegidos quedan fuera de todas las bandas retenidas.

Finalmente se escogen predictores entre una colección finita de centros racionales, maximizando la probabilidad condicional de acierto, con radios ampliados por uno. Por agotamiento y convergencia monótona, $\mathbb E[\mathbf1_C\mathcal Q]$ queda acotada por la derecha de (EventoExterior), con los mínimos y una constante ajustada. Tomando $C=\{\mathcal Q>y\}$ se obtiene una cola de potencia $1/(2\theta)$ en unidades del producto del lado derecho de (VentanasExterior). Elegimos $\theta$ con $1/(2\theta)>q$ e integramos. Esto termina la prueba en la ley ordinaria.


### 12.4. Llegadas y orígenes en la entrada de un tándem

Supongamos $x\ge\lceil5 T^{1/\xi}\rceil$. En la fila cero y las anteriores sea $\mathcal M(ds)$ una medida positiva estacionaria de intensidad uno, covariante ante traslaciones temporales del ambiente y función de los relojes de esas filas. Se puede permitir dependencia de $T$. Para una constante uniforme $C_*$ supongamos
$$
                        \|\mathcal M((0,T])\|_2\le C_* T .
 \tag{MasaExterior}
$$
Usamos la ley de Palm definida por
$$
              \mathbb E_{\mathcal M} F
         = \mathbb E\int_{(0,1]}F\circ\theta_u\,\mathcal M(du),
$$
donde se traslada el ambiente temporal completo. En esta ley se mantiene (VentanasExterior), permitiendo que la información exterior contenga todas las filas $\le0$. La constante puede depender de $C_*$. No se requiere continuidad absoluta de $\mathbb P_{\mathcal M}$ respecto de la ley ordinaria.

En efecto dadas las filas hasta cero, todos los relojes de filas positivas en el registro trasladado tienen su ley independiente ordinaria. Esto se ve promediando primero en esos relojes y usando su invariancia temporal para cada desplazamiento. Las decisiones en las bandas de §12.3 sólo usan relojes de filas positivas. También se puede condicionar en el resto del ambiente exterior a las bandas y en el estado anterior a la losa, por causalidad en tiempo. Por tanto basta verificar (MuchosTestigos) en la ley de Palm. No podemos aplicar (TubM) directamente en ella.

**Control de los testigos desplazados.** Si $E$ es un evento de fallo de una de las pruebas de nivel $j$, por estacionariedad,
$$
 \mathbb P_{\mathcal M}(E)=\frac1T
     \mathbb E\int_{(0,T]}\mathbf1_E\circ\theta_s\,\mathcal M(ds)
     \le C_*\,\mathbb P(\text{algún fallo para }0<s\le T)^{1/2}.
$$
Se puede usar en la derecha el evento medible que lo cubre en el argumento siguiente. Así se incluyen incluso los tiempos de salto. Cada prueba fija consiste en una desviación de un camino seleccionado hacia una fila $y$ a un tiempo $s_0+s$, con tolerancia $a$ comparable a $b'_j$ y duración $\le C_d L_j$. Las filas finales de los testigos $D_j$ tampoco cambian al trasladar en tiempo la prueba. Usamos la regla coherente de antepasados en todas las consultas. En una malla de $[0,T]$ con paso $\le a/10$ y $O(1+T/a)$ puntos pedimos la tolerancia $a/2$ en todo el camino hacia cada tiempo de la malla, prolongando hacia atrás su duración por $a/10$ si es necesario. Todas las duraciones siguen siendo $O_d(L_j)$.

Para cada tiempo intermedio, en la parte común, su camino queda entre los dos de los tiempos de malla vecinos, con el de tiempo posterior a izquierda. El corrimiento de sus características es a lo sumo $ca/10$. En el intervalo que va del tiempo de malla anterior al tiempo intermedio basta, para el límite a la derecha, que el camino nunca rebase la fila final, que está a distancia a lo sumo $ca/10$ de la característica en ese intervalo. Para el límite a izquierda sigue disponible el camino de tiempo posterior. Por (TubM) y la unión sobre los $O_d(1+2^{j/4})$ destinos de la malla se conserva toda potencia inversa de $2^j$, incluso al tomar la raíz. Esto prueba (MuchosTestigos) bajo $\mathbb P_{\mathcal M}$ y basta para todo el argumento de §12.3.

**Ejemplos.** En cada uno de los siguientes casos (MasaExterior) se cumple localmente, para cada $C_0$ fijo en las restricciones de parámetros.

* Para la ley ordinaria, la Palm por marca y la Palm por unidad de altura se usan respectivamente $ds$, el conteo de marcas de la fila cero, y $dh_0(s)/v$. Bastan los segundos momentos locales y la suma en intervalos unidad.
* Para la entrada ponderada por $q_m$ se toma $\mathcal M(ds)=q_m(\theta_s B_0)\,ds$ con $m\le C_0 T^{1/\xi}$. Por (TransporteTiempo) su masa es $T+Y_m(\theta_T B_0)-Y_m(B_0)$. La segunda norma de $Y_m-m/c$ es $\le C(1+m)^\xi$ por (Viaje). El argumento admite $G_\lambda$ si $1/\lambda\le C_0 T^{1/\xi}$ por promedio geométrico, o directamente por (DatosFase).
* Para el muestreo en una llegada de un corte tras $j\le C_0 T^{1/\xi}$ filas anteriores a la de entrada, se usa $\mathcal M(ds)=d\Lambda_{-j,0}(s)$, por (PesoInverso). La masa del intervalo es $T$ más la diferencia de dos edades de viaje de $j$ filas, y cada una centrada por $j/c$ tiene segunda norma $\le C(1+j)^\xi$ por (Viaje) e inversión. Esto da (MasaExterior) para la ley singular $\mu_j$.

Así se acota la capacidad de predicción a partir de una fila anterior completa, aun en los dos muestreos que se comparan en §§7–11. La cota atañe a la corriente de las filas nuevas y no permite reemplazar los dos muestreos en la varianza $V$ de una sola transición.

### 12.5. Consecuencias

Tomando $d$ copias condicionalmente independientes de un solo incremento dado su exterior, la probabilidad de que todas estén a distancia $\le b$ de la primera es a lo sumo $C_{K,d}(1+b)^{d-1}T^{-(d-1)\sigma}$ para $d\ge2$. Se condiciona también en la primera copia y se aplica (VentanasExterior) con dimensión uno y norma $d-1$. En la aplicación al tándem, las réplicas con el mismo registro hasta la fila cero y filas posteriores independientes se tratan igualmente tomando como datos sólo ese registro previo, por contracción de las normas condicionales.

También para cualquier $\sigma'<\sigma$ positiva y cualquier $l>0$ fijo, la probabilidad de que una trayectoria completa de alturas de duración $S$ esté a distancia uniforme $\le S^{\sigma'}$ de una función predicha a partir de sus alturas exteriores es $O_{K,l,\sigma'}(S^{-l})$. Las alturas se restan de la altura en el primer extremo de la trayectoria. En efecto se toman $d$ fijo con $d(\sigma-\sigma')>l$ y $T=S/(4d)$, y se trasladan los $d$ centros para que sus huecos queden dentro del intervalo. El exterior de la trayectoria completa está contenido en los datos admitidos. Se usa (VentanasExterior) con $q=1$ en la ley ordinaria. La misma conclusión vale en un segmento espacial de longitud $S$ por redondeo de $T$ hacia abajo. Son cotas de anticoncentración a una escala menor que la de las fluctuaciones que se busca demostrar.



### 12.6. Varianzas condicionales y propagación del ruido

Hay un minorante en probabilidad para la varianza condicional, uniforme en las leyes precedentes. Si $\Sigma$ es la matriz de covarianzas condicionales de las $d$ observaciones dada $\mathcal H$ y $\lambda_{\min}(\Sigma)$ su menor autovalor, para todo $q<\infty$ positivo se cumple
$$
 \boxed{\displaystyle
 \mathbb E\left[
    \left(\frac{T^{2\sigma}}{1+\lambda_{\min}(\Sigma)}\right)^q
       \right]\le C_{K,d,q}.}
 \tag{MatrizExterior}
$$
Para las observaciones en §12.4 basta la existencia de los segundos momentos, que sigue de (MasaExterior) y los momentos locales de los supremos en la traslación sobre un intervalo acotado. En efecto a parámetros fijos se puede aplicar Cauchy–Schwarz al producto de la masa local y el supremo del cuadrado de las observaciones. Este último tiene segunda norma finita por los momentos de todos los órdenes de los gradientes y de las ganancias de cada fila en tiempo acotado.

En una dimensión, si $W$ es la varianza condicional, el evento $W\le y$ requiere que la máxima masa condicional de un intervalo de radio $2\sqrt y$ sea al menos $3/4$, por Chebyshev en torno a la media condicional. Para $y=0$ se usa la concentración puntual. Por (VentanasExterior) a orden $l$ se obtiene
$$
 \mathbb P(W\le y)\le C_l(1+\sqrt y)^l T^{-l\sigma}.
$$
Aplicamos a $y=T^{2\sigma}/u$ para $1\le u\le T^{2\sigma}$ y elegimos $l>2q$. Integrando resulta (MatrizExterior).

Para cada índice $i$ usamos ahora el exterior completo de su propio hueco, que incluye los datos de los otros $d-1$ centros. Los centros pueden quedar trasladados en tiempo o en espacio en hasta $4dT$. La prueba de una sola banda se conserva con la misma tolerancia, aumentando el umbral inferior de $L_J$ a $20dT$. En el caso de Palm no se invoca invariancia temporal de la ley de Palm. Se desplaza la lista determinista de destinos en la definición de los testigos. Las bandas continúan en las filas permitidas para $T$ grande según $d$ y la prueba de malla en §12.4 es la misma. Sea $W_i$ la varianza del dato $i$ en esa información ampliada. Para cualquier vector unitario $a$ medible en $\mathcal H$, elegimos un índice de máximo módulo de sus coordenadas y aplicamos la regla de varianza total a su combinación lineal, condicionando primero en el exterior de ese hueco. Dado que las otras coordenadas están reveladas,
$$
            a^\top\Sigma a\ge
           \frac1d\min_i\mathbb E[W_i\mid\mathcal H].
$$
Se puede tomar el ínfimo primero en una familia numerable densa. El resultado sigue por convexidad de $(1+x)^{-q}$ y suma de los $d$ minorantes escalares en la estimación de momentos inversos.

**Aplicación a la energía de una fila.** Sea $K$ la cadena ordinaria del tándem sobre las corrientes hasta cero, como en [pasado_simetrico.md](pasado_simetrico.md) §7, y $g=g_{T,\epsilon}$ la diferencia de los dos promedios de duración $\epsilon T$ de esa nota. Escribimos
$$
        d_f(A)=K(f^2)(A)-(Kf(A))^2 .
$$
Para $0<\epsilon\le1/4$, $n\ge5T^{1/\xi}$ entero y la corriente de entrada $A$ en la fila cero, se cumple
$$
 \boxed{\displaystyle
 \mathbb E_{\mathcal M}\left[
 \left(\frac{T^{1/\xi-1}}{1+
       \sum_{i=0}^{n-1}K^i d_{K^{n-i-1}g}(A)}\right)^q
                              \right]\le C_{K,q,C_*}.}
 \tag{EnergiaExterior}
$$
El muestreo puede ser cualquiera de §12.4. Las funciones se toman en la versión por integración de los relojes siguientes, también en las observaciones de Palm. Para la verificación se usa una ventana temporal de radio $T'=5T/8$ centrada en $-\epsilon T/2$. El primer promedio queda entre el centro menos $T'/5$ y el centro más $T'/5$. La prueba de §12 admite cualquier promedio dentro de ese intervalo, usando sus dos extremos en lugar del centro como destinos de prueba, pues $1/5+1/32<1/4$. El segundo promedio está íntegramente en el exterior izquierdo, por $-T+\epsilon T\le -\epsilon T/2-T'$. Los corrimientos deterministas se tratan como en el párrafo anterior y (MasaExterior) a radio $T'$ se sigue de la cota a radio $T$. La varianza de $g$ dada la información exterior es por tanto la del primer promedio restado de la referencia, con el control de momentos inversos recién probado.

Reducimos ahora los datos a toda la corriente de entrada hasta cero usando varianza total y Jensen. Condicionada en esa corriente, la salida tras las $n$ filas se obtiene por los relojes independientes en las filas siguientes, también en el muestreo de Palm. Sólo se usan los incrementos anteriores al tiempo de la observación por causalidad. La varianza condicional se escribe
$$
 K^n(g^2)-(K^n g)^2=\sum_{i=0}^{n-1}K^i d_{K^{n-i-1}g},
$$
por telescopado. Esto demuestra (EnergiaExterior). En particular, para la ley ordinaria y $n=\lceil5T^{1/\xi}\rceil$,
$$
              \frac1n\sum_{i=0}^{n-1}\mathcal D(K^i g)
                              \ge c_K/T
$$
para $T$ grande, por estacionariedad y la cota con $q=1$. El minorante se compara con el costo de la primera transición, de orden $1/(\epsilon T)$ para $\epsilon T\ge1$ por (EnergiaIntervalos). No se ha obtenido el mayorante acumulado necesario para la presión.

