# Revisión independiente de [295] · Retorno con una cola vacía

**15 de diciembre de 2026 UTC. Dictamen favorable tomando [294, §2] como entrada.** Revisé [295](295_retorno_con_una_cola_vacia_en_el_vertice.md), SHA-256 602849bc200f87304ae01be45f4bda7741c06f620ade40b4ee327f6b57a9bdcf. Se sostienen (1)–(7) uniformemente para $0\le x\le1$, incluido el extremo crítico. No encontré una brecha en el conteo ni en el cambio de ley del sufijo. La ganancia adicional procede de dos condiciones necesarias sobre los relojes ordinarios. El orden de las operaciones para quitar el condicionamiento es importante. En §5 preciso el alcance de la frase inicial sobre la probabilidad de retorno sin vaciado.

## 1. Ley y conteo exacto

Tomé la construcción de [294, §2, (3)–(4)](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), c28b9e9480cf3a27, sometida a revisión separada. En esta nota bastan los tres relojes $P,E,N$ con tasas ordinarias $\mu,\mu,1$, la muerte en $j=-1$, la transformada por $H_q$ y el cuarto reloj $N'$ independiente de tasa uno. Se empieza con $i=j=0$ y cualquier longitud inicial de cola $y_0$ entera no negativa. La afirmación crítica usa la ley de la cadena a $q=1$. No hace falta condicionar en un átomo de masa positiva de la ley de [294, (1)] a ese valor.

Escribiendo $S_j=\sum_{v=0}^j q^v$ y $S_{-1}=0$ se tiene
$$
 H_q(i,j)=\sum_{h=0}^j S_h+i S_j,\qquad
 H_q(0,0)=1,\qquad
 1\le H_q(i,j)\le (j+1)^2(1+i).
$$
La suma de los incrementos ponderados por las tasas vale $(1+i)(\mu q^{j+1}-q^j)=0$. En la frontera $i=0$ la variación en $E$ es $-S_j$, como para $i>0$. Se asigna cero a la muerte. Así la transformada conserva la tasa superpuesta de las tres letras, $2\mu+1$, y el cociente de pesos es exacto en toda continuación de duración determinista. A $q=1$ coincide con [96, §1](96_ley_armonica_en_la_terna.md), 545722a6baa0a6fa.

Cotejé [03, (1)](03_puente_todas_las_escalas.md), b8acf0e67e56bfe0, y el determinante de [69, §2](69_bordes_colas_superiores.md), ebda35bf0b91e533. La $Q$ de [03] corresponde a $E$ aquí. Una verificación directa del conteo consiste en seguir las tres longitudes
$$
 a=P,\qquad b=a-j=E+i,\qquad w=N-i .
$$
En una palabra viva son no negativas, $a\ge b\ge w$ y $0\le i\le b-w$. Una $P$ aumenta $a$. Toda $N$ aumenta $b$. Una $E$ aumenta $b$ en $i=0$ y $w$ en $i>0$. Las restricciones se mantienen por inducción. Dada la trayectoria ordenada y el valor final admisible de $i$, se recupera cada letra hacia atrás.

* En un paso de $a$ se recupera $P$ conservando $i$.
* En un paso de $b$ con $i>0$ al final se recupera $N$ y el estado anterior es $i-1$. Si $i=0$ se recupera $E$ con estado anterior cero.
* En un paso de $w$ se recupera $E$ con estado anterior $i+1$.

La cota $0\le i\le b-w$ vale en cada predecesor por esas reglas y el orden previo de las longitudes. Por tanto a $i$ final fijo hay exactamente $F(a,b,w)$ palabras de los totales $a,b-i,w+i$, con $b=a-j$ y $0\le w\le a-i-j$. El número de pasos es $a+b+w$. Integrando los tiempos de salto, la probabilidad ordinaria de cada palabra de las tres letras hasta $t$ es
$$
 e^{-(2\mu+1)t}\frac{t^{a+b+w}\mu^{a+b-i}}{(a+b+w)!}.
$$
Multiplicar por $F$ da $q^i p_{\mu t}(a)p_{\mu t}(b)p_t(w)$ por la fracción de (3). Esa fracción es la proporción de palabras ordenadas con totales $a,b,w$. La supervivencia ya está contada y dividir la ley transformada por $H_q(i,j)$ da precisamente esa masa ordinaria. Queda comprobado el signo de la potencia de $q$.

Como control finito adicional, acumulé multiplicidades por la recurrencia directa en los totales originales y el estado final, conservando sólo los pasos vivos. Hasta longitud 36 inclusive coincidieron los 9289 estados con multiplicidad positiva con la fórmula de $F$, sin estados sobrantes. Para cada longitud $m$ y $\mu=1,11/10,3/2,2$ comprobé con racionales que la suma de las multiplicidades por $\mu^{P+E}H_q(i,j)$ da $(2\mu+1)^m$. La biyección anterior cubre todas las longitudes.

## 2. Dos cotas de la densidad

Tras mayorar la masa en $a-j$ por $C/\sqrt t$, en $a-j\ge t/2$ la fracción cuesta $C(1+j)t^{-3}(1+|a-w|)^2$. Sean $A,W$ independientes de medias $\mu t,t$ y leyes de Poisson. Con $Z=(A-W-xt)/\sqrt t$ y $r=(i+j-xt)_+/\sqrt t$,
$$
 (1+|A-W|)^2 {\bf1}_{A-W\ge i+j}
 \le C t(1+x^2t)(1+|Z|)^{L+2}(1+r)^{-L}.
$$
Los momentos de $Z$ son uniformes para $t\ge1$, por ejemplo acotando sus momentos exponenciales a parámetros $\pm1$ con la función generadora centrada. En la otra región $a-j<t/2$ se usa $p_{\mu t}(a-j)\le C e^{-dt}$, la fracción acotada por uno y la misma restricción sobre $A-W$. Así se retiene la cola en $r$ aun cuando $j$ sea grande. Resulta la primera línea de (4).

Si $x\sqrt t\le1$ basta sumar $(1+i)$ hasta $2\sqrt t$ y después usar $r\ge i/(2\sqrt t)$ con $L>2$. El costo es $O(t)$, incluso en $x=0$. Si $x\sqrt t>1$, $(1+x^2t)\sum_i(1+i)q^i\le 8t$. Ambas ramas dan la segunda línea de (4). Con el mayorante de $H_q$ basta sumar $(1+j)^3$ hasta $k$ para la primera línea de (1). Para (5) se usa la suma parcial $\sum_{i\le m}(1+i)\le C(1+m)^2$ en la primera línea de (4). El factor adicional es entonces $(1+m)^2(t^{-1}+x^2)$.

## 3. Cambio de ley del sufijo

Para $t\ge4$, $s=\min(t^{1/4},x^{-1/2})$ satisface $1\le s\le t/2$, $x\le s^{-2}$ y $s^2(t^{-1}+x^2)\le t^{-1/2}+x$. Se entiende $s=t^{1/4}$ en el extremo crítico. Por (5) se paga así la parte con $j(t)\le k$ e $i(t)\le\lceil12s\rceil$, incluida la primera opción para el vaciado. El costo cabe en el error pedido.

Sea $r=t-s$ y $\nu_{a,b}$ la ley condicional de $y(r)$ dados $i(r)=a,j(r)=b$ en la ley transformada. Para cualquier evento $G$ del estado inicial del sufijo y las letras en $(r,t]$ se tiene
$$
 \Pr^*(G)=\sum_{a,b\ge0} d_r(a,b)
 \int \nu_{a,b}(dy)\,
 \mathbb E^{\rm ord}_{a,b,y}
 \left[{\bf1}_{\rm vivo}{\bf1}_G H_q(i(t),j(t))\right].
$$
El peso $H_q(a,b)$ de la ley inicial transformada se cancela con el denominador del cociente de continuación. La ley $\nu_{a,b}$ puede depender de ambas coordenadas. Sólo se la integra a uno una vez que se han obtenido condiciones necesarias independientes de $y(r)$.

Sea $m_*$ el total de $P,E,N$ en $(r,t]$. En el caso $m_*>10s$ y $j(t)\le k$, dados los incrementos ordinarios, $b\le k+m_*$ y $1+i(t)\le(1+a)(1+m_*)$. Al ignorar la condición de vaciado y aplicar la segunda línea de (4) se obtiene el mayorante
$$
 C(1+k)^2(1+m_*)(1+k+m_*)^2 t^{-3/2}.
$$
Bajo la ley ordinaria $m_*$ es Poisson de media $(2\mu+1)s\le5s$. El tercer momento polinómico restringido a $m_*>10s$ cuesta $Ce^{-ds}$ por Chernoff y Cauchy–Schwarz. Se conserva $t^{-3/2}$ incluso si $s$ está acotado.

En $m_*\le10s$ e $i(t)>12s$ la cola $i$ es $>2s$ en todo el sufijo y $a\ge i(t)/6$. Al fijar $j(t)=l$ se tiene, con conteos desde el final,
$$
 j(t-v)=l+N_v-P_v,\qquad
 y(t)=y(t-v)+N'_v-\#\{\text{disminuciones por }P\text{ en las últimas }v\}.
$$
Se usan los lados correspondientes en los cortes. La primera igualdad fija $b=l+N_s-P_s$ y obliga a $P_v\le N_v+l$. La segunda, con $y(t)=0$, obliga a $N'_v\le P_v$. Puede haber más requisitos para un valor dado de $y(r)$, pero éstas son condiciones necesarias para todos. El peso final se acota por $6(1+k)^2(1+a)$. Para cada $l$ hay **un solo** $b$ posible dados los incrementos. Por (4) la suma en $a$ cuesta $C(1+b)t^{-3/2}$ después de extraer $6(1+k)^2$. Como $1+b\le1+l+|N_s-P_s|$, queda (7). Se puede descartar ahora la restricción de $m_*$ y la de los demás estados, e integrar el reloj $E$. No queda un puente de totales fijados ni un condicionamiento de supervivencia sobre la esperanza de (7).

## 4. Los dos órdenes y el primer acceso tardío

En (7) los tres procesos leídos desde el final son Poisson independientes con tasas $\mu,1,1$ para $P,N,N'$. Condicionalmente a toda la trayectoria de $P$, las dos barreras usan $N$ y $N'$ independientes. Las probabilidades condicionales de la primera y la segunda son respectivamente decreciente y creciente en los incrementos de $P$ sobre una malla finita. La desigualdad de covarianza de signos opuestos en producto da el mayorante por el producto de las dos probabilidades marginales. Al densificar la malla se detecta toda violación por la finitud local, los límites laterales y la ausencia de marcas simultáneas casi seguramente. Esta multiplicación sólo se aplica a la probabilidad conjunta de las dos barreras sin el peso de (7).

Se escribe $P=P_1+P_x$ con tasas uno y $x$ independientes. Para la primera barrera quitar $P_x$ agranda el evento. Para la segunda, se paga además la probabilidad $\le xs$ de alguna marca extra. Por reflexión, si $p_s^\Delta$ es la masa de una diferencia de dos cuentas de tasa uno en $s$, la supervivencia desde $l\ge0$ es $\sum_{h=-l}^{l+1}p_s^\Delta(h)$, como en [293, §3](293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md), 88223dc73b50c656. El máximo de las masas es $O(s^{-1/2})$ por convolución. Con $xs\le s^{-1}$ resulta un producto $\le C(1+l)/s$. El peso de (7) tiene cuarta norma $\le C(1+l)\sqrt s$ por centrado de ambas cuentas y $xs\le1$. Hölder da
$$
 C(1+l)\sqrt s\,\big(C(1+l)/s\big)^{3/4}
 \le C'(1+l)^2 s^{-1/4}.
$$
Se puede usar $(1+k)^5$ en (1) y (2) tras sumar en $l$. La identidad $s^{-1/4}=\max(t^{-1/16},x^{1/8})$ y la absorción de $e^{-ds}$ y $t^{-1/2}+x$ completan (1). Para $1\le t\le4$ basta la cota uno.

En la cadena transformada, incluyendo $N'$, la tasa superpuesta es $2\mu+2\le6$. En el primer acceso desde $u$ la probabilidad de un intervalo de duración uno sin marcas es al menos $e^{-6}$ por Markov fuerte. La esperanza del tiempo de ocupación desde $u$ es entonces al menos $e^{-6}\Pr^*(\text{acceso desde }u)$. Los estados izquierdos a partir de $u$ ya se observan a la derecha en un intervalo precedente, salvo una marca exactamente en $u$ de probabilidad cero. Por Tonelli e integración los dos términos temporales cuestan $(16/9)u^{-9/16}$ y $2x^{1/8}u^{-1/2}$. Esto verifica (2). Sin el vaciado se usa la primera línea de (1). La intersección numerable de los sucesos de último retorno finito para cada $k$ prueba $j(t)\to\infty$ casi seguramente.

## 5. Alcance de «de orden inverso de raíz»

El cuerpo de [295] demuestra las cotas superiores enunciadas, suficientes para la comparación de probabilidades. Para evitar una lectura bilateral de la primera frase bastaría «El retorno a un nivel bajo de la brecha admite por sí solo una cota de orden inverso de raíz del horizonte». Si se quiere conservar el sentido bilateral para $k$ fijo, doy la verificación adicional siguiente, independiente de la ganancia de (2).

En (3) con $j=0$ tomemos $a$ entre $\mu t+\sqrt t$ y $\mu t+2\sqrt t$, $w$ entre $t-\sqrt t/2$ y $t$ e $i$ entre cero y $\min(\sqrt t,1/x)$, con $1/x=\infty$ si $x=0$. Se cumple $a-w\ge xt+\sqrt t\ge i$. Por Stirling cada una de las tres masas es al menos $c/\sqrt t$ para $t$ grande, y hay al menos $ct$ pares $(a,w)$. La fracción de (3) es al menos $c(1+x^2t)t^{-2}$. Además $q^i\ge e^{-1}$ y $H_q(i,0)=1+i$. Sumando,
$$
 \Pr^*\{j(t)=0\}\ge c t^{-5/2}(1+x^2t)\min(t,x^{-2})
                         \ge c t^{-3/2}.
$$
Desde $(i,1)$ la probabilidad transformada de permanecer en $j\ge1$ para siempre es al menos $H_q(i,0)/H_q(i,1)$. A cada horizonte finito basta minorar el peso terminal por $H_q(i(t),j(t)-1)$ en la supervivencia trasladada, usar la armonicidad y pasar a la intersección decreciente. Desde $(i,0)$, la probabilidad de que la primera de las tres letras llegue antes de una unidad, sea $P$ y después no se vuelva a cero es al menos
$$
 (1-e^{-(2\mu+1)})\,\frac{\mu H_q(i,1)}{(2\mu+1)H_q(i,0)}
                 \frac{H_q(i,0)}{H_q(i,1)}
 \ge (1-e^{-3})/3.
$$
Para los enteros $n\ge\lceil u\rceil$, los eventos de tener $j(n)=0$ y realizar esa última salida antes de $n+1$ son disjuntos. Su suma desde $n$ suficientemente grande da una cota inferior $c u^{-1/2}$ para el retorno a cero. Esta comprobación sólo concierne al retorno sin exigir vaciado. Las cotas de [295] con vaciado no afirman optimalidad de exponentes.
