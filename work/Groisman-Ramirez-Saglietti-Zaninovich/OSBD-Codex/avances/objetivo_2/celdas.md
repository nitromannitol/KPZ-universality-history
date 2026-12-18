# Celdas cercanas al máximo en la escala difusiva exacta

**Objetivo intermedio.** Usamos el equilibrio ordinario de OSBD en la recta a tiempo fijo y $\rho$ en un compacto interior $K$ de (CU). Para una lista finita no vacía de sitios con precios reales $b_x$, ponemos
$$
 Z_x(t)=h_x(t)+\rho x,\quad W_x=Z_x(0)+b_x,\qquad M=\max_x W_x.
$$
Partimos la recta en celdas enteras $I_i=[a+id,a+(i+1)d)$, de longitud $d\ge1$ entera y fase entera $a$ cualquiera. Sea $C_i(u)$ el evento de que la celda contenga un punto de la lista con $W_x\ge M-u\sqrt d$. Entonces, uniformemente en todos los datos deterministas,
$$
              \mathbb E\sum_i\mathbf1_{C_i(u)}\le C_K(1+u)^2,\qquad u\ge0.
 \tag{Celdas}
$$
Los precios y la lista pueden tomarse independientes del perfil, condicionando en ellos. Para ello basta integrar la estimación para datos deterministas respecto de su ley, sin condicionar la historia original de los relojes. Se trata de la tolerancia $\sqrt d$ para celdas de longitud $d$, en la malla original. Interesa la uniformidad incluso cuando el diámetro de la lista crece sin límite en comparación con $d$.

La pregunta está emparentada con [eje, 77](../../eje/avances/77_cuenta_de_salidas.md), 13 de diciembre de 2026, sobre salidas de un prefijo y con [competencia uniforme](../competencia_uniforme.md) sobre corrientes. Aquí la entrada a un corte anterior es estacionaria. Esto permite reintroducir exactamente el mismo problema con la lista trasladada. La mejora de un candidato a escala $\sqrt d$ se realiza con [Derecha](presion.md), sin una aproximación browniana. Usaremos [anticoncentración](anticoncentracion.md) §§1–3 para el acoplamiento en una caja y la cota de puentes. Se mantienen las convenciones $B_t=t^{1/3}$, $R_t=t^{2/3}$.

## 1. Dos cantidades auxiliares

Fijamos un cardinal máximo $N$ que finalmente se quitará. Basta $d\ge d_0(K)$, pues una celda más grande se divide cubriendo con una cantidad acotada de las menores si $d<d_0$. Para el borde izquierdo $x_i=a+id$ de cada celda definimos
$$
 O_i=\sup_{y\in\mathbb Z}
     \frac{|Z_y(0)-Z_{x_i}(0)|}{\sqrt d\,(1+|y-x_i|/d)^{3/4}} .
$$
Sus momentos de todo orden están uniformemente acotados por (EspP) y la cota maximal por coronas diádicas. Esto se refiere a una celda determinista. Usamos los supremos sobre los datos anteriores, $d\ge d_0$, y listas de cardinal a lo sumo $N$,
$$
 A=\sup\mathbb E\sum_i\mathbf1_{C_i(1)},\qquad
 D=\sup_{u\ge0,\,\mathrm{datos}}
          (1+u)^{-2}\mathbb E\sum_i \mathbf1_{C_i(u)}O_i^{32}.
$$
Son finitos a $N$ fijo. Al reagrupar las celdas en grupos de $\lceil(1+u)^2\rceil$, la nueva tolerancia a parámetro uno domina $u\sqrt d$. Luego
$$
           \mathbb E\sum_i\mathbf1_{C_i(u)}\le 2(1+u)^2 A.
 \tag{Reagrupar}
$$


## 2. Cargar una rareza reciente

Para $t=\tau d^{3/2}$, $\tau\ge1$, escribimos $\mathcal F_{-t}$ para la sigma álgebra de los gradientes y los relojes del pasado hasta $-t$. En cada comparación se toma $h_0(-t)=0$ y se propaga la misma entrada en las versiones consideradas. Los sucesos de candidatos son invariantes por constantes, así que el ancla puede renovarse en cada corte sin cambiar la torre. Se permiten pruebas $E_i$ distintas por celda, con variables auxiliares y probabilidad condicional a lo sumo $\delta\le1$ dadas $\mathcal F_{-t}$. A tiempos anteriores se mantiene esa cota por la torre. Afirmamos
$$
 \sum_i\mathbb P(C_i(u),E_i)
      \le C_K(1+u)^2\tau^4\delta^{1/4}(A+D).
 \tag{Reciente}
$$

Sea $m=\lfloor ct\rfloor$. Trasladamos los sitios, las celdas y los precios en $-m$ al tiempo $-t$. Denotamos por $M^-,C_i^-(\cdot),O_i^-$ los datos correspondientes. Para la parte superior de cada celda existe $V_i\ge0$ de todos los momentos acotados dados $\mathcal F_{-t}$ tal que para todo $x\in I_i$ y todo origen $y$,
$$
 H_{-t,0}(y,x)+\rho(x-y)-tv
 \le\sqrt d\,[C_K\tau+V_i-|x-y-ct|/d] .
 \tag{MaxCelda}
$$
En efecto se usan las dos pendientes $\rho\pm d^{-1/2}$ y (CU). En cada una, para el máximo centrado de entrada libre sobre los destinos de la celda se prolonga el ganador hasta una fila fija tras duración adicional $d^{3/2}$ con desplazamiento característico a esa pendiente salvo $O(d)$. Por (Pu) y (ParPu) la pérdida es $O(\sqrt d)$ con probabilidad condicional al menos $1/2$. Por (Sand) y (PresionFinal) en duración $t+d^{3/2}$ a parámetro $d^{-1/2}$ la cola a altura $(C_K\tau+z)\sqrt d$ es $\le C_K e^{-z}$ para $z\ge0$, tomando $C_K$ grande. Todo el cálculo es en relojes independientes del pasado.

Por la definición de $O_i^-$ y $\sup_{b\ge0}[a(1+b)^{3/4}-b]\le C(1+a^4)$, (MaxCelda) da
$$
 Z_x(0)-tv-Z_{x-m}(-t)
       \le\sqrt d\, [C_K\tau+V_i+C(O_i^-)^4]\qquad(x\in I_i).
 \tag{Arriba}
$$
Se comparan $y$ y $x-m$ con $x_i-m$ y se usa $|y-(x_i-m)|\le |x-y-ct|+d+1$.

Para el minorante del máximo elegimos un ganador de $M^-$ con el pasado y lo conectamos al sitio correspondiente en la lista actual, a desplazamiento $m$. Sea $G(t)$ el acceso de ese puente. Su fallo tiene probabilidad condicional $\le C e^{-kt}$, y en el éxito
$$
                 M-tv\ge M^--\sqrt d\,\tau^{1/3}V_*,
$$
con $V_*\ge0$ de momentos uniformes dados $\mathcal F_{-t}$, por (Pu) y (ParPu), definiendo $V_*=0$ en el fallo. Así, en $G(t)$,
$$
            C_i(u)\ \Longrightarrow\ C_i^-(u+Q_i),\qquad
 Q_i=C_K[\tau+V_i+\tau^{1/3}V_*+(O_i^-)^4].
$$
Podemos tomar $Q_i\ge1$. Si $E$ tiene probabilidad condicional a lo sumo $\delta'$ en ese mismo corte, entonces
$$
 \mathbb P(E,\ Q_i\ge b\mid\mathcal F_{-t})
       \le C_K(\delta')^{1/2}\tau^4 b^{-4}(1+(O_i^-)^{16})
       \quad(b\ge1)
$$
por Cauchy–Schwarz y el momento octavo. Se particiona $Q_i$ en $[b,2b)$ con $b$ diádico, se usa $C_i^-(u+2b)$ ya medible en el corte, y se suma sobre celdas con (Reagrupar) y la definición de $D$. La serie $\sum_b b^{-4}(1+u+2b)^2$ sobre diádicos cuesta $O((1+u)^2)$.

Para incluir fallos de acceso se usan los cortes $t_l=2^l t$, con sus listas trasladadas respectivas. Casi seguramente alguno tiene éxito. En el primero se usa $\delta'=\delta$. Si el primero exitoso es $l\ge1$, usamos como prueba $E_i\cap G(t_{l-1})^c$, de probabilidad condicional en $-t_l$ a lo sumo $\min(\delta,Ce^{-kt_{l-1}})$ por la torre. Su raíz se mayora por $C\delta^{1/4}e^{-kt_{l-1}/4}$. Esto permite sumar $(2^l\tau)^4$ y prueba (Reciente).

La misma prueba en el primer corte, restringida a $G(t)$, permite exigir además $O_i^->b_0$ con $b_0\ge1$, a costo
$$
 \sum_i\mathbb P(C_i(u),G(t),O_i^->b_0)
 \le C_K b_0^{-16}(1+u)^2\tau^4 D.
 \tag{Entrada}
$$
En efecto $(1+w^{16})\mathbf1_{w>b_0}\le2 b_0^{-16} w^{32}$. Es importante mantener aquí la restricción $G(t)$.


## 3. Pruebas que sólo usan una duración determinada de relojes

Damos dos hechos en la ley ordinaria. Sus excepciones se cubren por sucesos de relojes recientes para poder aplicar (Reciente). Por $v$ y $c$ se entienden $v(\rho)$ y $v'(\rho)$.

**Localización hacia atrás.** Fijemos un destino determinista $b$ en tiempo cero. Para tiempos
$t_j=2^j t_0$ y radios $a_j=2^{3j/4}a_0$, supongamos $t_0$ grande, $a_0/t_0$ suficientemente pequeño en función de $K$ y $a_0/R_{t_0}$ grande. Si un óptimo de equilibrio hacia $b$ no está en $b-ct_0\pm a_0$ a tiempo $-t_0$, salvo un conjunto nulo se da alguna de las siguientes pruebas, indexadas por $j\ge0$. La prueba $j$ sólo utiliza los relojes de $[-t_{j+1},0]$ y tiene probabilidad
$$
                  \le C_{K,q}(2^{j/12}a_0/R_{t_0})^{-q}
                      \qquad(q>0).
 \tag{HaciaAtras}
$$
En efecto por (OriM) a potencia tres, unión y Borel–Cantelli, todos los orígenes están en sus franjas eventualmente, para un destino fijo. Si se usa (OriM) para los extremos de la lista de maximizadores basta acotar ambos extremos. Los óptimos hacia $b$ se pueden prolongar hacia atrás a cada horizonte por prefijos óptimos desde el equilibrio. Por tanto alguna vez se pasa de estar dentro a tiempo $-t_{j+1}$ a estar fuera a tiempo $-t_j$, avanzando hacia el destino. Para excluir esto basta probar los puentes al destino desde las dos posiciones extremas de la franja anterior. Se utiliza acceso y la permanencia de todos sus óptimos a distancia menor que $\epsilon a_j$ de su propia interpolación. Por ordenamiento de caminos la restricción en el corte intermedio se extiende a todos los orígenes intermedios y todos sus óptimos, pues de salirse alguno se podría empujar un óptimo extremo hasta esa misma posición o más allá. En el punto medio el desplazamiento transversal de la recta es a lo sumo $a_{j+1}/2+1$, que deja el margen para $\epsilon$ fijo pequeño. A las direcciones exactas se aplica (Tubo) de [anticoncentración](anticoncentracion.md) §1 dentro de la ampliación. Esto da (HaciaAtras), ya que $a_j/R_{t_j}=2^{j/12}a_0/R_{t_0}$.

**Oscilación.** Para cada intervalo determinista de longitud $L\ge d_0$ y $z$ grande, la excepción a
$$
         \operatorname{osc}_{[b,b+L]} Z(0)\le z\sqrt L
$$
se cubre por pruebas que sólo usan las últimas $2^{j+1}z L^{3/2}$ unidades de relojes y tienen probabilidades $\le C_{K,q} z^{-q}2^{-jq}$ para todo $q$ y $j\ge0$. Para ello se usa (HaciaAtras) para los dos extremos con
$$
              t_0=z L^{3/2},\qquad a_0=z^{5/6}L .
$$
Los cocientes son $a_0/t_0=z^{-1/6}/\sqrt L$ y $a_0/R_{t_0}=z^{1/6}$. Por el mismo ordenamiento, para todos los destinos del intervalo bastan los orígenes a distancia $\le 2a_0$ de $b-ct_0$. Pedimos además que todos los puentes entre estos orígenes y destinos tengan acceso y premio centrado de módulo menor que $z\sqrt L/3$. Esta prueba adicional entra en el término $j=0$. En efecto se cubre el rango de orígenes por $O(1+z^{1/6})$ bloques de ancho $R_{t_0}$. Para cada bloque se centra a la dirección exacta entre los centros. En ella, en ventanas de radio $2R_{t_0}$, el máximo del módulo del error en unidades de $B_{t_0}$ tiene momentos de todo orden con $H^+$. Se usa [G] (Todos) para el déficit y (CeldaUna) para la parte positiva en acceso. En (Todos) basta la prueba por árboles de [G] con (PresionFinal), margen de velocidad fijo y (Pu) en todas las duraciones desde un múltiplo de $\sqrt{t_0}$ hasta $t_0$. El fallo de acceso en la ventana cuesta un polinomio por $e^{-k t_0}$. Al regresar a la tangente de $\rho$, el costo es $O_K(a_0^2/t_0)=O_K(z^{2/3}\sqrt L)$, y $B_{t_0}=z^{1/3}\sqrt L$. Aumentando el orden de los momentos se obtiene la probabilidad requerida. Con esos controles, los máximos que dan $Z_x(0)$ usan una lista común de valores iniciales y premios centrados de módulo $\le z\sqrt L/3$, lo que da la oscilación.

**Última losa de un óptimo.** Para $t=d^{3/2}$, un destino fijo $b$ y $H$ grande, la excepción a que todos los óptimos de equilibrio permanezcan en $b-cu\pm Hd$ a tiempos $-u$, $0\le u\le t$, se cubre por pruebas que usan las últimas $2^{j+1}H^{5/4}d^{3/2}$ unidades de relojes, con probabilidades $\le C_{K,q} H^{-q}2^{-jq}$. Se usa (HaciaAtras) con $t_0=H^{5/4}d^{3/2}$ y $a_0=Hd/4$. Se agrega para $j=0$ el fallo de los dos puentes extremos hasta cero en (Tubo) con tolerancia $Hd/3$ respecto de sus propias rectas. Los cocientes relevantes son $a_0/t_0=H^{-1/4}/(4\sqrt d)$ y $a_0/R_{t_0}=H^{1/6}/4$. La prueba vale para toda la duración menor indicada, sin discretizar los tiempos de cruce.


## 4. Los momentos con el peso de un candidato

En cada corona de distancias a $x_i$ comparables a $2^l d$, $l\ge0$, el suceso $O_i>w$ por un punto en esa corona obliga a una oscilación del §3 con $L=2^{l+1}d$ y $z=k w 2^{l/4}$ para una constante $k>0$. Se incluye el centro en la primera corona. Al aplicar (Reciente) a cada prueba del recubrimiento, $\tau\le C2^j z\,2^{3l/2}$ y la probabilidad decrece más rápido que cualquier potencia de $2^j z$. Por suma geométrica para todo $p$ fijo y $w$ grande,
$$
 \sum_i\mathbb P(C_i(u),O_i>w)
          \le C_{K,p}(1+u)^2 w^{-p}(A+D).
$$
Por integración desde un umbral fijo grande, tomando por ejemplo $p=40$, se paga a lo sumo $(1+u)^2(A+D)/2$ en la cola del momento de orden $32$. Hasta ese umbral se usa (Reagrupar). Al tomar el supremo se concluye
$$
                               D\le C_K A .
 \tag{OscElegida}
$$
Ahora (Reciente) y (Entrada) se pueden escribir con sólo $A$ a la derecha.

## 5. Mejorar una celda y no favorecer a sus rivales lejanos

Usamos $t=d^{3/2}$ y las notaciones de §2. Se puede elegir $J$ grande y después $d_0$ suficientemente grande de modo que salvo un costo sumado a lo sumo $A/4$, en las celdas de $C_i(1)$ se tenga
$$
             Z_x(0)-tv-Z_{x-m}(-t)\le J\sqrt d
                              \qquad(x\in I_i).
 \tag{SinExceso}
$$
En efecto (Reciente) descuenta el fallo de $G(t)$ con factor $C_K e^{-k' d_0^{3/2}}$ y $V_i$ grande con factor arbitrariamente pequeño. En el éxito de $G(t)$ se aplica (Entrada) para $O_i^-$ grande y luego (Arriba). Las constantes hasta aquí son uniformes en $d_0$ sobre un umbral fijo, aunque los supremos $A,D$ se definan con el mismo $d_0$. Se puede aumentar ese umbral y volver a aplicar las estimaciones.

En un experimento por celda $i$, cambiamos sólo los relojes de una caja de radio $D_0 d$ en torno a la recta de velocidad $c$ hacia $x_i$ en la última losa. Usamos la ley condicionada en que para todo $x\in I_i$ haya un puente dentro de la caja desde $x-m$ con ganancia centrada al menos $(J+3)\sqrt d$. Por [anticoncentración](anticoncentracion.md) §2 el evento tiene probabilidad $\ge p>0$ para $D_0$ fijo grande según $J$ y $d_0$ suficientemente grande. Usamos el acoplamiento creciente de su §3, con aleatoriedad auxiliar independiente del pasado, y escribimos prima para el ambiente resultante. En el éxito de (SinExceso),
$$
                      Z'_x(0)\ge Z_x(0)+3\sqrt d
                                      \qquad(x\in I_i).
$$

Tomemos $H$ grande respecto de $D_0$. Exigimos que en el ambiente nuevo los óptimos hacia los dos sitios $x_i\pm\lceil 3Hd\rceil$ permanezcan en sus respectivos tubos de radio $Hd$ en la última losa. El costo sumado del fallo junto con $C_i(1)$ es a lo sumo $C_{K,p,q}H^{-q}A$ para todo $q$ fijo. En efecto usamos la última parte de §3 para cada uno de los dos destinos. Las pruebas de relojes recientes se leen en el ambiente nuevo. En el original, cada una de ellas junto con la aleatoriedad auxiliar sólo usa la duración indicada, que incluye toda la caja. Su probabilidad condicional dado el pasado anterior a esa duración es a lo sumo $1/p$ veces la ordinaria. Los nulos siguen siendo nulos por absoluta continuidad. Aplicamos (Reciente) y sumamos en $j$ aumentando el orden. No se estima la probabilidad condicional después de elegir un candidato.

En el éxito, todas las alturas finales a distancia mayor que $\lceil3Hd\rceil$ de $x_i$ quedan iguales en los dos ambientes. En efecto para cada destino exterior se puede elegir un óptimo del ambiente nuevo que quede por el lado exterior del óptimo al sitio de control de ese lado. Se aplica ordenamiento de caminos con la misma entrada en $-t$, usando el mínimo y el máximo de los dos óptimos. El óptimo exterior así obtenido evita todas las adiciones, por lo que ya era viable en el ambiente original con el mismo premio. La desigualdad opuesta se debe a la monotonía.

Por tanto si $C_i(1)$ y los dos éxitos se cumplen, en el ambiente nuevo todo ganador de la lista está a distancia a lo sumo $\lceil3Hd\rceil$ de $x_i$. La probabilidad de esta conclusión para cada $i$ es a lo sumo $1/p$ veces la ordinaria, por la densidad del ambiente nuevo. En la misma realización ordinaria fijamos un único ganador de toda la lista, con una regla determinista de desempate. Está en a lo sumo $6H+5$ de esos intervalos ampliados. Escogiendo $H$ para pagar a lo sumo $A/4$ en los últimos fallos, obtenemos
$$
        \mathbb E\sum_i\mathbf1_{C_i(1)}\le A/2+(6H+5)/p .
$$
Al tomar el supremo queda una constante independiente de $N$. Se quita el corte de cardinalidad, se aplica (Reagrupar) y se incluyen $d<d_0$ por cobertura. Esto prueba (Celdas).


## 6. Diámetro en una lista arbitraria

Escribimos $\mathcal G_h=\{x:W_x\ge M-h\}$. Para $0<\gamma<1/2$ y $R\ge1$,
$$
 \boxed{\displaystyle
 \mathbb P\{\operatorname{diam}\mathcal G_h\ge R\}
       \le C_{K,\gamma}\left(\frac{1+h}{\sqrt R}\right)^\gamma .}
 \tag{Diametro}
$$
Primero observamos que se puede sustituir el orden $32$ de $D$ por cualquier orden fijo $p\ge32$. En (Reciente) se conserva la potencia $16$ del momento requerido en el pasado, en (Entrada) se obtiene $b_0^{16-p}$ y en §4 se integra usando cualquier exponente mayor que $p$. La prueba de (OscElegida) vale a cada uno de esos órdenes. Aquí (Celdas) ya se probó con $32$.

Sea $\zeta=(1+h)/\sqrt R$, suficientemente pequeña. Tomamos $\epsilon>0$ pequeña, a lo sumo $1/10$, $d=\lfloor R\zeta^\epsilon\rfloor$, $t=d^{3/2}$ y $H=\zeta^{-\epsilon/4}$. Así $d\to\infty$, $h\le\sqrt d$ y $Hd=o(R)$ al bajar $\zeta$. En este apartado un error rápido cuesta $\le C_{K,\epsilon,q}\zeta^q$ por cada $q$ fijo. Todos los errores siguientes se descuentan **sumando sobre las celdas de $C_i(1)$**, no multiplicando por la longitud de la lista.

* Por §2 y §4 podemos exigir $G(t)$ y $Q_i\le C H$. Se usan (Reciente) para el acceso y las colas de $V_i,V_*$ y (Entrada) de orden grande para $(O_i^-)^4$. Las celdas en cuestión pertenecen así al conjunto
$$
                \mathcal I=\{i:C_i^-(1+CH)\},\qquad
                \mathbb E|\mathcal I|\le C_K H^2 ,
$$
determinado por el pasado al inicio de la losa.
* Por §3 y (Reciente), como al final de §5 pero sin cambios de ley, los óptimos hacia la celda $I_i$ se pueden elegir en el tubo de radio $2Hd$ centrado en la característica de $x_i$. Basta solicitar la confinación a radio $Hd$ en los dos sitios extremos y ordenar los caminos. También se pueden elegir óptimos hacia **todos** los destinos a distancia $\ge R/2$ de $x_i$ que eviten el tubo de radio $5Hd$. Para ello basta pedir la confinación a radio $Hd$ hacia los sitios $x_i\pm\lceil 8Hd\rceil$ y elegir los óptimos exteriores por orden. Ambos controles tienen fallo rápido tras la suma.

Fijamos $i$ y el pasado. En la losa definimos el máximo local para la lista en $I_i$ computando desde todas las alturas iniciales, con trayectorias confinadas al tubo de radio $5Hd$. Definimos el máximo exterior para los sitios de la lista a distancia $\ge R/2$, con trayectorias que evitan el mismo tubo. Se usan las mismas alturas absolutas para ambos, con ancla cero en la fila cero al inicio de la losa, sin volver a anclar en el tiempo final. El máximo exterior se determina sin los relojes del tubo. Si el diámetro es $\ge R$, para una celda con uno de los dos candidatos extremos, fuera de los fallos anteriores, los máximos son finitos y a distancia a lo sumo $h$. Además hay un ganador local realizable en el tubo de radio $2Hd$. Se trata aquí del ganador de toda la celda, cuya altura es al menos la del candidato de la celda.

Sea $z$ el máximo exterior, fijado con el pasado y el exterior. Para la comparación basta considerar $z$ finito. Usamos el argumento de [anticoncentración](anticoncentracion.md) §§2–4 dentro del tubo. Dividimos la duración $t$ en
$$
        m_1=\left\lfloor t/[s_2(1+h)^3]\right\rfloor,\qquad
        s=t/m_1,\qquad B_s>3h
$$
con $s_2$ fijo grande. En particular $m_1\asymp \zeta^{-3+3\epsilon/2}$. Salvo error rápido todo óptimo de equilibrio hacia los extremos de $I_i$ o su interior, confinado al tubo de radio $2Hd$, tiene al menos $m_1/2$ pasos con desplazamiento de celdas y premio efectivo acotados como en (Moderado). Para comprobarlo se aplica (Itinerario) uniendo los $O(Hm_1^{2/3})$ índices iniciales. Al condicionar en el exterior se pueden usar las cotas con los premios de celda restringidos al tubo de radio $5Hd$, dominados en ley por los irrestrictos, pues sólo se usan sus incrementos positivos en la unión. Alternativamente se descuentan los fallos de los itinerarios ordinarios **antes** de fijar el exterior, multiplicando la probabilidad fresca por $\mathbb E|\mathcal I|$. Es esta segunda opción la que usaremos.


Para el piso requerido por (Itinerario), en las celdas consideradas se puede pedir $O_i^-\le C H^{1/4}$ por la inclusión $C_i^-(1+CH)$ y la restricción previa sobre $Q_i$, o directamente por (Entrada). Desde el origen $x-\lfloor ct\rfloor$ a cada $x\in I_i$ hay un puente con pérdida centrada $\le H\sqrt d$ salvo error rápido por [G] (Todos), con los parámetros de §3 y acceso. Este último error se descuenta antes de revelar el exterior, usando de nuevo $\mathbb E|\mathcal I|$. Cualquier inicio del tubo de radio $2Hd$ difiere en altura centrada de ese origen en a lo sumo $C H\sqrt d$ por definición de $O_i^-$. Por optimalidad, el tramo ganador tiene premio centrado sin entrada al menos $-C H\sqrt d\ge -m_1 B_s$, pues $m_1 B_s=m_1^{2/3}\sqrt d$. La restricción a $Q_i$ se usa sólo para la inclusión de sucesos, sin condicionar en ella.

Después de fijar el exterior, probamos únicamente que el máximo local es $\le z+h$ y hay en el tubo central un camino de valor con entrada y precios $\ge z-h$, con al menos $m_1/2$ pasos moderados en el sentido de su propio premio. Este evento es del interior. Como en [anticoncentración](anticoncentracion.md) §6, los acoplamientos de tasa $1/m_1$ para $O(H m_1^{5/3})$ cajas interiores en las clases sorteadas dan una probabilidad condicional a lo sumo $C H^{1/2}m_1^{-1/6}$. La mejora preserva el máximo exterior y lleva el local por encima de $z+h$. Se une sobre las celdas de $\mathcal I$ que se había fijado con el pasado, con costo total
$$
          C_K H^{5/2}m_1^{-1/6}\le C_{K,\epsilon}
                          \zeta^{1/2-7\epsilon/8}.
$$
Se toma $\epsilon$ suficientemente pequeña para (Diametro). Para $\zeta$ separada de cero basta aumentar la constante.

En particular desde una lista arbitraria de precios independientes, los casi óptimos de tolerancia $h$ en el equilibrio están localizados en probabilidad a escala $(1+h)^2$. Esta afirmación no acota la media del diámetro a esa escala.

