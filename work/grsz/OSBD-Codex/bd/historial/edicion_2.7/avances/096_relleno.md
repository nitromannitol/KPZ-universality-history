# 096 · Relleno de una franja con un premio común

15 de diciembre de 2026, versión 1. BD clásico bilateral en $\mathbb Z$, adhesión lateral y relojes ordinarios de Poisson de tasa uno. Usamos 002 v2 §4, 086 v1 §6, 088 v1 §6, 089 v1 §§1–2 y 5, 090 v1 §§1–6, 091 v1 §§1–4 y 092 v1 §2. Se adapta la parte de una sola franja de revisiones/barreras_contacto.md del 15 de diciembre, junto a ../avances/auditoria_kpz/prueba/38_relleno.md y ../eje/avances/311_un_premio_local_y_el_cambio_de_perfil.md del 14 de diciembre. La ganancia en caja (640) permite usar una serie de pasos sin una pieza de retorno adicional.

## 1. Tiempo y alturas

En las unidades de 091 §1 a precio interior $r$, sean $S$ la duración de referencia, $B=B_S$, $R=B^2$, $t=\sigma S$ y $c=v'(r)$. Las posiciones $x,y$ se miden en unidades de $R$ transversalmente a esa velocidad. Para un camino completo en la losa de duración $t$ ponemos $D$ igual al diámetro transversal, $U=Z/B$ con premio físico corregido. Las afirmaciones al elegir $\sigma$ pequeño son uniformes en $r$ sobre un compacto interior y requieren después $S$ suficientemente grande según $\sigma$.

Definamos para $b$ grande $t_r(b)=b^2/U(r,1/b)$ usando el ancho angular de (619), de modo que $B_{t_r(b)}=b$. Para cada nivel $l>0$ de una lista finita fija tomamos
$$
            l B=t\, U(r,1/b_l)/b_l,\qquad
            N_l=l B/b_l=t/t_r(b_l).
 \tag{692}
$$
Existe un único $b_l$ entre el umbral fijo para $t_r$ y $B_t$. En efecto $l B/B_t$ es grande por (654), $l B/t\to0$ al crecer $S$ a $\sigma$ fijo, y la función en $b_l$ a la derecha de la primera igualdad es continua estrictamente decreciente. Para $l'\ge l$ en ese dominio se tiene
$$
      d(l'/l)^{1+\omega}\le N_{l'}/N_l
                                  \le C(l'/l)^{2-\omega}
 \tag{693}
$$
para algún $\omega>0$. Por (619), $l'/l$ está entre $d(b_l/b_{l'})^{1+\alpha}$ y $C(b_l/b_{l'})^{1+\kappa}$ y la razón de los $N$ es $(l'/l)b_l/b_{l'}$. Comparando con el nivel $B_t/B$ de tasa uno se obtiene que $N_l$ y $B/b_l$ crecen entre potencias positivas de $1/\sigma$ al reducir $\sigma$. A $\sigma$ fija todos los $b_l$ tienden a infinito con $S$.

## 2. Un camino muy alto

Para cualquier pareja determinista de sitios de las caras de la losa con desplazamiento físico a distancia $\le 2R_t$ de $ct$,
$$
               \mathbb P\{\exists\pi\text{ entre ellos con } U\ge l\}
                                     \ge e^{-C N_l}.
 \tag{694}
$$
Sea $m=\lceil A N_l\rceil$ con $A$ grande y $s=t/m$. Dividimos en $m$ intervalos iguales y en los cortes interpolamos linealmente las dos posiciones físicas dadas, redondeando a la fila más próxima. El desplazamiento de cada paso dista de $cs$ a lo sumo $2R_t/m+1\le C R_s$ por $2\Theta<1$ en (654). Por (640) independientemente en los pasos, con probabilidad $\ge p^m$ se puede cobrar $\ge B_s$ en premio corregido en cada uno. Para ello $s$ es suficientemente grande al crecer $S$ después de fijar $\sigma$. Por (654) y (692),
$$
                 m B_s\ge d A^{1-\Theta} N_l b_l\ge lB
$$
para $A$ fijo grande, lo que prueba (694). La regla con adhesión y las dos direcciones de salto están incorporadas en (640).


## 3. Coste de tocar una celda y alejarse

Para una celda fija de ancho $R_t$ en la coordenada $i-cs'$ a fecha física $s'$ de la losa, cualquier $b$ entre el umbral fijo y $B_t$, $N=t/t_r(b)$ y $u\ge0$, se tiene con $k,C_0,d>0$ fijos
$$
 \begin{aligned}
    \mathbb P\{\exists\pi\text{ completa que toque la celda},\
               Z/b+k D R/b^2\ge C_0 N+u\}
                              \le C\exp(-d(N+u)).
 \end{aligned}
 \tag{695}
$$
Se parte el intervalo en $m=\lfloor N\rfloor$ pasos iguales de escalas comparables con $b,b^2$ por (654). En celdas de ancho $b^2$ transversales, para el paso de índice de posición $a$ a $a'$ se tiene por (656) con $\lambda,k>0$ pequeños
$$
    \mathbb E\exp\left(\lambda\sup_{\pi:a\to a'}
              (Z_{\rm paso}/b+kD_{\rm paso} R/b^2)\right)
                     \le C e^{-d|a-a'|}.
$$
Aquí $D_{\rm paso}$ se mide en las mismas unidades $R$ y se reserva una parte del descuento para el cambio de celda. Si exigimos el toque en ese paso, se reserva otra parte para pagar además $e^{-d\operatorname{dist}(a,I)}$ con $I$ el intervalo a tocar en las unidades de esas celdas. En efecto el diámetro mayorado en el exponente por el de (656) controla también esa distancia salvo una constante. Para el vacío se usa cero después de exponenciar. Multiplicamos sobre un itinerario fijo por independencia, liberando la compatibilidad dentro de las celdas. La suma del puntaje de los pasos domina el puntaje del camino por subaditividad del diámetro. Sumamos por la posición al principio del paso de toque y por las dos partes del itinerario, obteniendo en total, con la elección de ese paso,
$$
                C^m m(1+R_t/b^2)\le C^m m(1+C m^{2\Theta}).
$$
Markov exponencial con $C_0$ grande da (695).

Para $U\ge l$ elegimos $b=C_1 b_l$ con $C_1$ grande fijo, posible por $N_l\to\infty$ al reducir $\sigma$ y (654). Entonces $N\le N_l/C_1^2$ y $l B/b=N_l/C_1$. Resulta probabilidad $\le C e^{-dN_l}$ si se exige el toque. Además, para $\rho_*,C_*>0$ fijos, si se exige el toque de una banda de radio fijo en unidades de $R$,
$$
 \begin{aligned}
  \mathbb P\{\exists\pi\text{ con toque},\
             D\ge\rho_*,\ U\ge-C_*(1+D)\}
      &\le C e^{-d_{\rho_*}(B/b_l)^2}\\
      &=o_\sigma(1)e^{-M N_l}\quad\text{para cada }M>0 .
 \end{aligned}
 \tag{696}
$$
En efecto en (695) con $b=b_l$ el puntaje está acotado inferiormente por
$kD(B/b_l)^2-C_*(1+D)B/b_l$. Como $N_l=l B/b_l$ y $B/b_l$ crece al menos como una potencia de $1/\sigma$, se absorben tanto el umbral lineal en $N_l$ como la unión sobre $O(1+R/R_t)$ celdas para cubrir la banda.

## 4. Una marca común por pareja

Centramos las coordenadas en el eje de dos bandas $K_0,K_1$ de radios $\rho,10\rho$, $0<\rho<1$ fijo. Sean $p_l$ la probabilidad de tener un camino completo contenido en $K_0$ de $U\ge l$ y $q_l$ la de tenerlo con ambas puntas en $K_1$, permitiendo salir durante el recorrido. Entonces
$$
        e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},\qquad q_l\le C_2 p_l .
 \tag{697}
$$
Para el piso en (694) se usan las filas más próximas al centro en las dos caras y se descartan las excursiones por (696). Para el techo se usa el toque en la punta con una cobertura como en §3. Para comparar, se elimina $D\ge\rho/4$ por (696). Se cubre la ventana de entrada de $K_1$ por un número absoluto de intervalos de longitud $\le\rho/2$. Desde cada intervalo, los restantes caminos caben en una traslación entera prefijada de $K_0$, redondeando con error $\le1/R$. Se usa la invariancia por tal traslación. Los coeficientes son independientes de la lista y del radio, admitiendo que el umbral de $\sigma$ dependa de ambos.


Sea $a=6/5$. Para cada $l_*>0$ hay $J$ entre $l_*$ y $C_3 l_*$ en una lista geométrica fija, y $C_4>aC_3$ fijo, tales que
$$
                 q_J^2+q_{C_4 l_*}
                         \le C e^{-d' N_{l_*}}p_{aJ}.
 \tag{698}
$$
En efecto si $q_l^2>e^{-d'N_{l_*}}p_{al}$ para todos los pasos de esa lista, poniendo $x_l=-\log p_l$ tendríamos
$$
               x_{al}>2x_l-d'N_{l_*}-2\log C_2 .
$$
Tomando $d'<d/4$ con el $d$ de (697) y $\sigma$ pequeño, en $m$ pasos resulta $x_{a^m l_*}\ge 2^{m-1}d N_{l_*}$. Esto contradice la cota $C'a^{m(2-\omega)} N_{l_*}$ dada por (693) y (697) para cierto $m$ grande fijo. Luego por (693) podemos tomar $C_4$ suficientemente grande para pagar $q_{C_4l_*}$ para todos los $J$ posibles. La lista se determina antes de elegir $\sigma$ y la selección de $J$ puede depender de la ley pero es previa al muestreo.

## 5. Condicionar en el exterior de la banda menor

Sea $C\ge1$ fijo y $w(x)=(1+|x|)^{3/4}$. En (698) tomamos $l_*=100(C+1)$ y $H_*=C_4 l_*$. Para cada $h_0>0$, para $\sigma$ suficientemente pequeño y $S$ suficientemente grande, salvo probabilidad exterior $\le\sigma^{h_0}$, al rellenar $K_0$ con relojes ordinarios independientes se logran simultáneamente con probabilidad condicional $\ge p_*>0$ las siguientes propiedades de los caminos completos. El piso puede depender de $\sigma$.

1. Alguno en $K_0$ tiene $U\ge aJ$.
2. Dos caminos con puntas en $K_1$ y $U\ge J$ cada uno usan necesariamente alguna misma marca.
3. Todo camino que visite $K_0$ con alguna punta fuera de $K_1$ cumple $U<-10C(w(x)+w(y))$.
4. Todo camino con ambas puntas en $K_1$ cumple $U\le H_*$.
5. A cada salida en $K_1$ llega un camino desde una entrada de $K_1$ de premio $U\ge-H_*$.

La primera usa sólo el interior. La segunda falla con probabilidad $\le q_J^2$ por la ocurrencia disjunta de 086 §6, usando como certificados todas las marcas de cada camino, aun las de pago cero. La cuarta falla con probabilidad $\le q_{H_*}$. Para la tercera se usa (696) porque $D\ge9\rho$ y $|x|,|y|\le D+\rho$. Así en la ley completa la suma de costos de los fallos 2 a 4 es $\le C'e^{-d'N_{l_*}}p_{aJ}$ reduciendo $d'$ si hace falta. Por Markov el coste condicional de la unión es $\le p_{aJ}/4$ salvo probabilidad exterior $\le\sigma^{h_0}/2$.

Para la quinta se une cada salida con una fila inicial de coordenada transversal más próxima redondeando hacia dentro. Hay $O(1+R/R_t)$ celdas de ancho $R_t$, y en cada una por (622), (625) y la malla diádica de 092 §2 la pérdida máxima con piso cuesta $C_m B_t$ en norma $m$ para todo $m$ fijo. El fallo de acceso se paga por (10) y unión. Por (654) se tiene $B_t/B\le C'\sigma^\theta$ y $R/R_t\le C'\sigma^{-2\Theta}$. Así el coste de fallo de 5 es $\le\sigma^{h_0}/8$ tomando $m$ grande y luego $S$ grande. Salvo otra excepción exterior $\le\sigma^{h_0}/2$, el fallo condicional cuesta $\le1/4$. La primera y quinta son crecientes en las marcas de $K_0$. Por asociación como en 089 §5 su intersección tiene probabilidad condicional $\ge3p_{aJ}/4$. Restando las excepciones queda $p_{aJ}/2$, acotada inferiormente por (697) y (693) a $\sigma$ fijo. Las condiciones 3 y 4 se pueden pedir además en la muestra original ordinaria con coste de fallo menor que cualquier potencia prefijada de $\sigma$.


## 6. Efecto simultáneo sobre varias listas

Escribamos $h_-(x),h_+(y)$ para las alturas en las dos caras, corrigiendo en fecha $s'$ y fila $i$ por $ri-s'v(r)$ y dividiendo por $B$. La segunda es la evolución de la primera con premio $U$. Supongamos que en el ambiente original, para un ancla común $b$,
$$
          |h_-(x)-b|\le Cw(x),\qquad |h_+(y)-b|\le Cw(y).
 \tag{699}
$$
Sea $P$ una lista de continuación en la cara superior con $-\infty$ permitido. Supongamos máximos alcanzados, $F=\max_y(h_+(y)+P(y))$ real y
$$
               h_+(y)+P(y)\ge F-C \qquad(|y|\le \rho).
 \tag{700}
$$
Tras cambiar sólo $K_0$ y conseguir los cinco éxitos, se permite variar la entrada hasta una unidad en norma uniforme. El camino del primer éxito asegura al menos $F+aJ-5C-1$ tomando en cuenta (700) y $w\le 2^{3/4}$ en el núcleo. Evitar $K_0$ da a lo sumo $F+1$, pues ese camino ya estaba disponible. La condición 3 excluye a cualquier visitante con punta exterior a $K_1$ por $P(y)\le F-h_+(y)$. Si las dos puntas están en $K_1$, el valor sin el pago del tramo es $\le F+14C+1$ por $11^{3/4}<7$. Por tanto todos los ganadores visitan $K_0$, tienen puntas en $K_1$ y
$$
                    U\ge aJ-19C-2\ge J .
 \tag{701}
$$
Por 2 dos ganadores para cualesquiera dos listas que cumplan (700) usan una misma marca, con posición posterior física común. Se permite que uno o ambos pasos sean saltos de premio cero.

Si 3 y 4 valen además en la muestra original, para la misma entrada se cumple en toda la recta, con $h_+'$ la nueva salida,
$$
                       \|h_+'-h_+\|_\infty\le H_*+14 C .
 \tag{702}
$$
Para el aumento sólo se necesita considerar un ganador nuevo que visite el núcleo. Si una punta es exterior a $K_1$, su valor es menor que $h_+(y)$ por 3 y (699). En el resto bastan 4 y (699). Para la disminución, hacia toda salida exterior a $K_1$ había un ganador que evitaba $K_0$ por el mismo argumento con la condición 3 original. En $K_1$ bastan 5 y (699). Para varios cambios en intervalos de tiempo disjuntos, se usa (702) con la entrada original de cada losa y se suma la propagación de los errores anteriores por contracción de la evolución de máximos en norma uniforme. Se multiplica cada coste por el $B$ de su índice para volver a la altura física. Esta comparación no requiere que una entrada de equilibrio siga siendo estacionaria después de la intervención.
