# Tránsitos en unidades del eje y escala local

**14 de diciembre de 2026. Objetivo B.** Trasladamos la franja y la comparación de réplicas de densidad fija. La variación de la velocidad determinará la escala de cada losa. La ley es siempre la ordinaria, a parámetros deterministas.

## 1. Coordenadas y enunciados

Fijamos un intervalo compacto de precios reducidos $p<0$, permitiendo ampliaciones compactas en ese semieje para los precios auxiliares. Para $M$ grande y $Mp$ precio físico escribimos
$$
 \begin{aligned}
 j_p&=v(Mp),\qquad V_M(p)=M(j_p-1),\qquad
              C_M(p)=V_M'(p)=M^2 v'(Mp),\\
 H_i^p(t)&=\frac{h_i(M^2t)-M^2t}{M},\\
 S_p(i,t)&=H_i^p(t)-H_0^p(t)+pi,\qquad m_t=\lfloor C_M(p)t\rfloor,\\
 X_p(t)&=H_{m_t}^p(t)-H_0^p(0)+p m_t-tV_M(p),\\
 Z_p(\pi)&=M^{-1}H(\pi)+p\Delta i-Mj_p t ,
 \end{aligned}                                                     \tag{1}
$$
donde $H(\pi)$ cuenta marcas en la trayectoria de duración física $M^2t$. Así una trayectoria sin marcas tiene puntaje corregido $-Mj_p t$ si es vertical. Los premios se suman al concatenar tramos, con el convenio habitual de una sola asignación de cada marca en el corte. Las velocidades reducidas están en un intervalo compacto positivo por [208] y [271]. Por [278]–[279], uniformemente en la ampliación y a cada orden $q\ge1$ fijo,
$$
 \left\|\max_{|i|\le n}|S_p(i,t)|\right\|_q\le C_q\sqrt n,\qquad
     \|X_p(t)\|_q\le C_q\sqrt{1+t},\qquad \mathbb E X_p(t)=0 .      \tag{2}
$$
En efecto el parámetro de [279] es $M_p=M/\sqrt{C_M(p)}\asymp M$, los incrementos espaciales a derecha e izquierda del ancla se obtienen por traslación y la cota temporal centrada sólo cuesta $C_q\sqrt{1+M^2t}/M$. En (2) se permite trasladar la referencia de las filas.

Sea $U_p(T)=1+\sup_{0\le t\le T}\mathbb E|X_p(t)|$. Para $0<h\le1$ con $[p-h,p+h]$ en el compacto ampliado y $w_h(p)=C_M(p+h)-C_M(p-h)$ se cumple
$$
   \boxed{\displaystyle \sup_{|z-p|\le h/2} U_z(T)
        \le C\big(h^{-1}+hT w_h(p)\big).}                          \tag{3}
$$
Sean $B=h^{-1}$, $R=B^2$ y $t\le T$ con $T w_h(p)\le R$. Para $|z-p|\le h/4$, $y$ determinista y todo $q\ge1$ fijo,
$$
 \begin{aligned}
 \|X_z(t)\|_q+
     \left\|\max_{\pi:\,\pi(t)=y} Z_z(\pi)\right\|_q &\le C_q B,\\
 \Pr\{\exists\pi\text{ óptima del equilibrio hacia }(y,t):
    \sup_{0\le u\le t}|\pi(t-u)-y+C_M(z)u|>aR\}&\le C_q a^{-q},
                   \qquad a\ge1 .                                 \tag{4}
 \end{aligned}
$$
En el primer renglón el origen del segundo máximo es libre. En el segundo se incluyen ambos lados de cada marca y todos los empates. Las constantes y el umbral de $M$ pueden depender de los compactos y del orden pedido, sin depender de $h,T,t$.

Adaptamos `../avances/auditoria_kpz/prueba/18_franja.md`, f982a5dbf48a4990, y `19_replicas.md`, fc1d77cac1e6a640, con [segunda lectura de la franja](../../avances/auditoria_kpz/lecturas/franja.md), 7f3cfec2d04189d7, consultadas el 14 de diciembre. Las identidades de (Masa) y (Martingala) se usan de 04, versión y revisión en [268]. El cálculo no usa curvatura puntual ni la identificación del paisaje. La sustracción de $M^2t$ en (1) exige vigilar las subidas de la martingala y la inversión de los cobros.

## 2. Una franja con un extremo temporal fijo

En una franja determinista $|i-b-c'u|\le R_0$, $0\le u\le T$, $R_0\ge1$, $0\le c'\le M^2$, consideremos el supremo positivo $P$ de $Z_p$ sobre todos los tramos con época final $T$ e inicial libre. Ambas filas son libres. También se admite fijar en cambio la época inicial en cero y dejar libre la final. Entonces
$$
           \Pr\{P>a(U_p(T)+\sqrt{R_0})\}\le C e^{-d a},\quad a\ge0. \tag{5}
$$
El vacío da cero al tomar la parte positiva.

Para toda lista real $A$ de soporte finito no vacío, completada por $-\infty$, sea
$$
          F_p(A)=\mathbb E\max_i\{A_i+H_i^p(0)\},\qquad H_0^p(0)=0 .
$$
En la lectura inversa, al pasar la marca en $i$ se propaga la lista sumando $1/M$ a la entrada $i$ y llevando su valor aumentado al máximo en $i-1$. No se resta el tiempo en la lista. Si $A_s$ es la lista propagada sin recortes por $M^2s$ unidades físicas, por (Masa)
$$
                  F_p(A_s)-F_p(A)-M j_p s
$$
es una martingala. Cada aumento de $F_p$ es a lo sumo $j_p/M$, pues la suma de las medias de respuestas es $j_p$ en unidades físicas y cada término es no negativo. El cambio de reloj da tasa $M^2$ por fila en estas unidades. A horizonte finito el cono y los momentos de los incrementos dan integrabilidad, o se usa directamente (Martingala) para la lista $M A$, dividiendo por $M$.

Si la lista inicial o de reinicio tiene diámetro de soporte $\le 2R_0+6$, para $s\le T$ la primera norma de la martingala está acotada por
$$
     \mathbb E\max_{i:A_i>-\infty}
         |H_i^p(s)-H_{i-m_s}^p(0)+pm_s-s V_M(p)|
            \le C(U_p(T)+\sqrt{R_0}).
$$
En efecto, dados los relojes, se promedia el máximo contra una entrada de equilibrio independiente. El máximo de $A_i+H_{i-m_s}^p(0)$ tiene media $F_p(A)+pm_s$. Restamos y usamos Jensen. En el último miembro basta una referencia determinista del soporte y las dos oscilaciones de (2).

Restringimos la propagación a la franja ampliada en dos filas. Iniciamos con $A_i=pi$ en la sección final. Al salir un sitio lo eliminamos y toda incorporación se inicializa en $-\infty$. Se toman las secciones por la derecha en tiempo inverso. Los cortes deterministas de cambio de sección no contienen marcas casi seguramente. Con $\widehat A_s$ la lista recortada, por Jensen la variable
$$
        F_p(\widehat A_s)-Mj_p s
           \ge\max_i(\widehat A_s(i)-pi)-Mj_p s
$$
domina el supremo a esa duración en la franja original. Si la lista pierde todo el soporte se termina. El valor inicial es $\le C\sqrt{R_0}$ por (2) tras sustraer la altura corregida en una fila fija de la sección, de media cero. Una subida sobre el nivel de una parada con lista viable está dominada por la de la martingala reiniciada sin restricciones desde la lista de esa parada. Por Markov fuerte, el primer momento anterior y la desigualdad maximal de Doob, condicionalmente la probabilidad de subir $2C(U_p(T)+\sqrt{R_0})$ es $\le1/2$. Cada exceso al cruzar ese nivel cuesta a lo sumo $j_p/M\le C$ por el control de los saltos. Iterando las primeras subidas se obtiene (5). Esto no introduce un factor por la cantidad de marcas de la losa.

Para el extremo inicial fijo, se invierte la lista de cobros reflejando las filas. Una estancia entre cobros consecutivos se asigna en la inversión a la fila del siguiente cobro en el orden original, que difiere de la anterior en a lo sumo una fila. Se admiten las modificaciones de los extremos por una fila, como en (Oscilación) de 04 y en [268]. En particular en orden invertido se puede comenzar en la fila del último cobro y terminar en la del primero, con cambio de desplazamiento de a lo sumo una fila. Una trayectoria sin cobros se invierte verticalmente. El precio perdido tras la división es $\le |p|$, las marcas adicionales por estancia sólo aumentan el premio, y el término $Mj_p t$ es idéntico. Se amplía la franja en dos filas para la reflexión. Los límites laterales en los instantes de marcas se permiten aproximando desde el lado que incluya la marca, con el margen de la franja y a $M$ fijo antes del límite en la época. Esto completa (5).

## 3. Radio provisional y réplicas

Tomamos primero
$$
 b=h^{-1}+hT w_h(p),\qquad
 U=\max(b,U_{p-h}(T),U_p(T),U_{p+h}(T)),\qquad D=U/h.
$$
Se tiene $\sqrt D\le U$, $D\ge T w_h(p)$. Miramos una losa de duración $t\le T$ hacia $y$, con la entrada espacial relativa a la fila $y-m_t$,
$$
                  S(i)=H_i^p(0)-H_{y-m_t}^p(0)+p(i-y+m_t).
$$
El máximo $X$ de $Z_p+S$ tiene la ley de $X_p(t)$. Para $a\ge1$, el suceso de que una trayectoria tenga desvío desde la punta al menos $C_0a D$ y puntaje $Z_p+S\ge-aU$ cuesta $\le C_q a^{-q}$ para cualquier $q$ fijo. En efecto para desvío máximo entre $lD$ y $2lD$ cortamos en un instante de máximo, admitiendo cualquiera de los lados de una marca. La desviación del avance del sufijo respecto del avance característico es al menos $lD$ en módulo. Al usar precio $p\pm h$ según su signo, el descuento en su premio a precio $p$ es al menos
$$
                       hlD-hT w_h(p)\ge(l-1)U,
$$
por convexidad de $V_M$. Los máximos positivos en el prefijo y el sufijo, con las dos elecciones posibles, se pagan con (5) en la franja ligada a $y$ de radio $2lD$ en unidades $\le C\sqrt l\,U$. La entrada en esa franja cuesta en norma $q$ a lo sumo $C_q\sqrt l\,U$ por (2). Con $l=C_0a2^k$, $C_0\ge8$, para la ocurrencia se debe alcanzar $lU/8$ en alguno de esos términos. Sumamos en $k\ge0$ usando orden de momento suficientemente alto. Incluyendo también la banda central se obtiene $\Pr(X>aU)\le C_q a^{-q}$. Las dos conclusiones sin entrada valen con $Ce^{-d\sqrt a}$ por (5).

Sea $W_y(a)$ el máximo de $Z_p$ a duración completa restringido al desvío $\le C_0aD$, con $-\infty$ en el vacío. Por la cota de primera norma de $X$ y la de salida, existe un óptimo de equilibrio en esa franja con $X\ge-aU/4$ salvo costo $C/a$. Por (2), salvo el mismo costo podemos retirar la entrada con pérdida $\le aU/4$. Resulta $\Pr(W_y(a)<-aU/2)\le C/a$.

Elegimos $k>q$ destinos, incluido $y$, a pasos $\lceil4 C_0 aD\rceil$. Las listas de relojes de las franjas deterministas son disjuntas con margen, luego los máximos restringidos son independientes e idénticos. En un solo equilibrio las diferencias de los tránsitos entre esos destinos son diferencias de incrementos centrados en los dos cortes, de norma $l$ a lo sumo $C_{k,l}\sqrt{aD}$. También se controlan así las entradas en las franjas. Salvo costo $C_q a^{-q}$, cada una de estas cantidades es $\le aU/8$ en módulo por Markov a orden alto. Si $X<-aU$, al ensayar en ese mismo equilibrio los caminos restringidos, los $k$ máximos satisfacen $W<-aU/2$, a costo $\le(C/a)^k$. Se obtiene $\Pr(X<-aU)\le C_q a^{-q}$. Volviendo al costo del déficit de $W_y(a)$, se puede pues usar $C_q a^{-q}$ en lugar de $C/a$. Integrando las dos colas, el tránsito y el máximo afín libre tienen norma $q$ a lo sumo $C_q U$. La cota de salida y la de déficit del tránsito dominan conjuntamente el fallo de confinamiento para todos los óptimos.

## 4. Cerrar el radio

En dos de esas franjas truncamos los máximos restringidos al intervalo $[-aU,aU]$, eligiendo el piso en el vacío, y los llamamos $V_1,V_2$. Con $X_1,X_2$ los tránsitos correspondientes,
$$
     \mathbb E|X_i-V_i|\le C\sqrt{aD}+C_q a^{-q}U,\qquad
     \mathbb E|X_1-X_2|\le C\sqrt{aD}.
$$
Para el primer costo se truncan ambos en el mismo intervalo. Si algún óptimo está dentro de la franja, la diferencia se acota por la oscilación centrada de entrada, y en el resto basta $2aU$ con las cotas a orden alto. Retiramos luego el truncamiento de $X_i$ por sus momentos. Por centrado, independencia de $V_1,V_2$ y Jensen,
$$
  \mathbb E|X_1|\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-V_2|
                       \le C\sqrt{a U/h}+C_q a^{-q}U.
$$
Fijando $a$ grande y absorbiendo una fracción pequeña de $U$ a costa de $C/h$ resulta
$$
             U_p(T)\le C b+\tfrac14
                       \max\{U_{p-h}(T),U_{p+h}(T)\}.
$$
La unidad en $U_p$ se absorbe en $b$. Desde $|z-p|\le h/2$ iteramos hacia el vecino de mayor costo tomando siempre como paso la mitad de la distancia al borde de $[p-h,p+h]$. En la iteración $k$ el paso es $\ge2^{-k-2}h$ y la variación de velocidad no supera $w_h(p)$. Se suma $C\sum_{k\ge0}4^{-k}(2^k/h+hT w_h(p))$. El resto tiende a cero por (2) a $T$ fijo. Esto prueba (3). Para (4) repetimos §3 centrado en $z$ con paso $h/4$. Por (3) las unidades $U,D$ resultantes son a lo sumo $CB,CR$, respectivamente. Los factores fijos se absorben en las constantes. $\square$
