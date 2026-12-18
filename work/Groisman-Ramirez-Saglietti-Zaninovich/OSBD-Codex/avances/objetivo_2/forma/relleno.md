# Premios y relleno en una losa corta con escala variable

**Sin (CU).** Probamos los enunciados de [relleno §§1–2](../relleno.md) y [premios locales §1](../premios_locales.md) en las unidades de [escalas](escalas.md), y deducimos directamente (PuntoComun). Usamos $S$ como duración grande de referencia, $R=R_S$, $B=B_S$. Las posiciones $x,y$, la oscilación $D$ y los premios $U=Z/B$ se dan aquí en las unidades de la losa de referencia.

## 1. Por qué el desvío es más caro que un premio alto

Tomamos $t=\sigma S$ con $\sigma>0$ pequeña. Para $l>0$ fijo, sea $b_l$ el de (TasaPropia) de [derecha](derecha.md) a tiempo $t$ y umbral $l B$. Ponemos $N_l=N_t(l B)=l B/b_l$. Siempre se entiende primero $S$ suficientemente grande según $\sigma$, con estimaciones uniformes a partir de ese umbral. En efecto $l B/B_t$ crece al reducir $\sigma$ por (Reloj), y $l B/t\to0$ al crecer $S$ a $\sigma$ fijo. En particular $N_l$ está entre dos potencias de $1/\sigma$ con constantes que pueden depender de $l$, con exponente inferior positivo. Lo mismo vale para $B/b_l$. Para toda pareja $l'\ge l$ se tiene
$$
              d(l'/l)^{1+\omega}
                    \le N_{l'}/N_l\le C(l'/l)^{2-\omega}.
 \tag{TasaBreve}
$$
Se usan listas finitas fijas de umbrales y las constantes de esta última cota son independientes de las listas.

Para $r_0>0$ fijo y $C_0$ fijo, la existencia de un camino de duración $t$ que toque la banda $|x|\le C_0$, con
$$
          D\ge r_0,\qquad U\ge-C_0(1+D),
$$
tiene probabilidad
$$
              \le C_{r_0,C_0}\exp(-d_{r_0,C_0}(B/b_l)^2)
                    =o_\sigma(1)\exp(-M N_l)
                    \qquad(M>0).
 \tag{ExcursionBreve}
$$
También puede desplazarse la banda y puede pedirse simplemente una punta en ella. Se cubre la banda de toque con $O_{C_0}(1+R/R_t)$ celdas propias y se aplica (Multiescala) a duración $t$, subdividiendo a $b_l$. El término de oscilación es $k D(B/b_l)^2$, que domina la pérdida $C_0(1+D) B/b_l$ y el término $C N_l$. El factor polinómico de la unión se absorbe en la exponencial. La notación $o_\sigma(1)$ significa que la razón se hace arbitrariamente pequeña al reducir $\sigma$ uniformemente para $S$ suficientemente grande según $\sigma$.

## 2. Separación de niveles

Sean $K_0,K_1$ las bandas de radios $r_0$ y $10r_0$ respecto de un centro, $r_0$ fijo pequeño, y $p_l,q_l$ las probabilidades de algún camino con $U\ge l$ confinado en $K_0$, o con puntas en $K_1$, respectivamente. Se obtiene para una lista finita de $l>0$ fijos
$$
               e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},
                        \qquad q_l\le C_1 p_l
 \tag{CostosLibres}
$$
con constantes independientes de $r_0$ y la lista. Para el minorante se usan las filas más cercanas al centro en las dos puntas, (DerechaLibre) y (ExcursionBreve) para exigir el confinamiento. Para el mayorante se cubre $K_1$ por celdas de salida y se usa la cota con extremo libre de [derecha §3](derecha.md) absorbiendo el polinomio. Para la comparación se excluye la oscilación de radio $r_0/4$ en (ExcursionBreve) y se cubren las posiciones iniciales de $K_1$ por un número absoluto de intervalos de longitud $\le r_0/2$. Desde cada uno el camino queda en una traslación entera fija de $K_0$. El error es absorbible en $p_l$.

Fijemos $\lambda_0>0$ y $\gamma=1.2$. Hay $C_2,C_3$ fijos independientes de $\lambda_0,r_0$, y un umbral $J\in[\lambda_0,C_2\lambda_0]$ en una lista fija tal que
$$
           q_J^2+q_{C_3\lambda_0}
                  \le C e^{-d' N_{\lambda_0}}p_{\gamma J}.
 \tag{NivelesBreves}
$$
Basta la lista geométrica de razón $\gamma$. Si $q_J^2> e^{-d' N_{\lambda_0}}p_{\gamma J}$ en cada par, con $x_l=-\log p_l$ resulta
$$
                  x_{\gamma J}>2 x_J-d' N_{\lambda_0}-2\log C_1 .
$$
Tomamos $d'<d/4$ para el $d$ de (CostosLibres). Iterar obligaría $x_{\gamma^m\lambda_0}\ge 2^{m-1} d N_{\lambda_0}$ para $\sigma$ suficientemente chica. Esto contradice el mayorante $C' \gamma^{m(2-\omega)} N_{\lambda_0}$ a un $m$ fijo grande, pues $\gamma^2<2$. Después se aumenta $C_3$ por la cota inferior de (TasaBreve). Todas las listas se fijan antes de tomar $\sigma$ chica. La elección efectiva de $J$ puede depender de la losa determinista y de la pendiente.


## 3. Sustituir una franja y conservar las comparaciones con el exterior

Con $C\ge1$ fijado como en [relleno §1](../relleno.md), tomamos $\lambda_0=100(C+1)$. En el ambiente de la losa imponemos el éxito de $K_0$ a umbral $\gamma J$. Se excluyen dos caminos de puntas en $K_1$ y cobros disjuntos a nivel $J$, todo premio de puntas en $K_1$ mayor que $C_3\lambda_0$, y todo camino que visite $K_0$ con alguna punta fuera de $K_1$ y
$$
                 U\ge-10C[(1+|x|)^{3/4}+(1+|y|)^{3/4}],
$$
midiendo las dos posiciones desde el centro. El fallo conjunto de las exclusiones cuesta $\le C'e^{-d'N_{\lambda_0}}p_{\gamma J}$ por (Disjuntos), (NivelesBreves) y (ExcursionBreve), porque los testigos de la última exclusión tienen $D\ge9r_0$ y $|x|,|y|\le D+r_0$. Por Markov en el exterior de $K_0$, para todo $a>0$ elegido de antemano y salvo probabilidad $\le \sigma^a/2$ allí, el fallo condicional cuesta $\le p_{\gamma J}/4$. El éxito del núcleo usa sólo sus propios relojes.

Incluimos también el requisito de una conexión para cada sitio de salida de $K_1$ desde algún sitio de entrada de $K_1$ a premio $\ge-M$ con $M$ fijo grande. Se usa el desplazamiento característico redondeado hacia el interior y (PuentesLibres) en $O(1+R/R_t)$ celdas, de modo que el costo de fallo es menor que cualquier potencia de $\sigma$ a $S$ grande por (Reloj), un orden de momento grande y la unión de accesos. Salvo otro fallo exterior $\le\sigma^a/2$, el costo condicional de ese fallo es $\le1/4$. Es un requisito creciente, de modo que por Harris con el éxito de $K_0$ y el descuento anterior el éxito de todas las condiciones tiene probabilidad condicional al menos $p_{\gamma J}/2$, con una cota inferior positiva uniforme en $S$ a $\sigma$ fijo por (CostosLibres) y (TasaBreve).

Esto da los cuatro requisitos de [relleno](../relleno.md) y la conexión adicional. Su §2 es determinista en unidades $R,B$. Si las alturas centradas a los dos cortes con la misma ancla difieren de una constante en a lo sumo $C(1+|x|)^{3/4}$, y las continuaciones desde cada punto de salida en $K_0$ son casi óptimas con costo $C$ para dos destinos, todo ganador después del relleno visita $K_0$ con puntas en $K_1$ y premio $\ge J$, incluso variando la entrada a lo sumo una unidad de altura en supremo. Así cada pareja cobra una marca común. Para controlar la alteración de todo el perfil de salida desde la entrada original se pide también en el original la exclusión de excursiones y el techo $M$ en $K_1$, aumentando $M\ge C_3\lambda_0$. En el original estos dos fallos también cuestan menos que cualquier potencia de $\sigma$. Las cotas deterministas de aquel §2 dan entonces cambio supremo $\le M+14C$ en unidades de altura, control que se propaga por contracción.


## 4. Premios prescritos

Se conservan (Premios) e (Inactivo) de [premios locales](../premios_locales.md) con $0<\xi<\theta/8$ fijo. En concreto, para una o dos posiciones en un compacto separadas por $10r_0$ y alturas fijadas entre $H_0,H_{\max}$, se obtienen caminos activos dentro de los radios $r_0$ con el premio pedido a tolerancia $\varepsilon$, el techo del mismo premio más $\varepsilon$ para todos los activos, un cobro común por parejas de activos del mismo centro a altura al menos la pedida menos uno, y el techo
$$
              U\le\varepsilon(1+|x|)^\xi-L D
$$
para los demás, con cualquiera de las puntas como referencia. Se puede fijar $H_0$ grande uniforme y todos los otros parámetros como en aquella nota. Para cada $\sigma$ suficientemente chica y $S$ suficientemente grande según $\sigma$, la condición local $E$ usa sólo los radios $r_0$, tiene probabilidad $\ge p>0$ uniforme en $S$ a $\sigma$ fijo y se tiene $\mathbb P(G^c\mid E)\le\pi$ para la exigencia complementaria y $\pi>0$ elegido de antemano. Detallamos los cambios en la construcción, usando las mismas letras locales que en sus §§2–5.

1. En cada componente de duración $\alpha S$ y banda de control de radio $b$ se usan §§1–2 de esta nota con fracción $\alpha$, radio de núcleo $b/10$ y $\lambda_0=20$ o $\varepsilon/(100C_3)$. Por (NivelesBreves) se retiene el evento del núcleo a nivel $1.2J$, se excluyen dos certificados disjuntos a $J$ de caminos enteramente contenidos en la banda de control y se prescribe el máximo de un camino en la banda que visite el núcleo en un intervalo de longitud $\lambda$ entre $1.2J$ y $C_3\lambda_0+\lambda$. La fracción de la probabilidad del núcleo que se conserva es positiva uniformemente en $\alpha,b,S$, a $\lambda,\lambda_0$ fijos, por partición finita. Esto da un componente grande con ganancia sobre $J$ de al menos cuatro y componentes pequeños con premios representativos entre $1.2\lambda_0$ y $\varepsilon/100$. Para los omitidos se pide el puente de aquel §2 con probabilidad $\ge1/2$ por (PuentesLibres) y confinamiento.


2. Se escogen primero $H_0>20C_3+2$, el número $m$ de componentes y la tolerancia $\lambda$ como en su §3, después $\sigma$ pequeña, $b$ pequeño y por último $\alpha<\sigma/(2m)$ pequeña. Los $m-1$ conectores tienen duración comparable a $\sigma S/(m-1)$. Tomamos $b\le d(\sigma/(2m))^{2\Theta}$ para que todas las parejas de la banda de control estén en una ventana de radio propio acotado. La unidad de altura del conector vale a lo sumo $C\sigma^\theta B$ y su radio es a lo sumo $C\sigma^{2\theta}R$. Por (PuentesLibres) y confinamiento, con probabilidad $\ge1/2$ se unen todas las parejas dentro del radio $r_0$ con pérdida $\le\lambda$. Esto permite el mismo apilamiento del primer componente y un prefijo de los pequeños, hasta alcanzar la altura pedida. La lista de representantes se puede elegir antes de pedir esa altura.

3. Para el fondo se usa (Tramos). En un trozo de duración $a S$ con $a$ pequeño fijo, en unidades $R,B$ la cota es
$$
           C V a^{\,\theta(1-2\xi)}(1+|x|)^\xi-k a^{-\theta}D
 \tag{TrozoBreve}
$$
con $V$ de normas uniformes. En efecto a la escala del trozo se toma la duración completa y se usa $(B_{a S}/B)(R/R_{a S})^\xi=(B_{a S}/B)^{1-2\xi}$. Al completar con relojes frescos los núcleos designados y conservar los demás relojes, la densidad condicional dada $E$ del fondo completado está acotada por una constante fija, independiente de $\alpha,b,\sigma,S$. Como en [premios locales §4](../premios_locales.md) se olvida la condición más fuerte salvo el suceso del núcleo, perdiendo a lo sumo la inversa de la fracción retenida, y para cada conector o componente omitido se pierde a lo sumo un factor dos. Reduciendo $\sigma$ y luego $\alpha$ se tiene (Fondo) con error $e$ arbitrariamente pequeño y penalización $L'$ arbitrariamente grande, para todos los caminos que no visitan núcleos designados, con el costo condicional deseado.


4. Para un camino que visite un núcleo designado y tenga $D\ge b/2$, el fallo de (Fondo) cuesta en la ley ordinaria del componente $o_\alpha(1)e^{-M N_l}$ a todo $M$ fijo por (ExcursionBreve), con cualquier $l>0$ fijo y $N_l$ calculado en ese componente. Éste absorbe el inverso de la probabilidad de los sucesos locales de ambos centros, por (CostosLibres) y porque los umbrales quedan en listas finitas fijas. Así se puede incluir también ese control en $G$.

Con estas cuatro verificaciones valen los cálculos deterministas de [premios locales §5](../premios_locales.md). En particular se pueden imponer $mb\le r_0/10$ y $L'\ge 10 L+100(2H_{\max}+2\varepsilon+3)/r_0$. La clasificación de cobros localizados sólo usa la visita y la oscilación. Cada activo que supera el umbral de la altura pedida menos uno ha usado el primer componente a nivel al menos $J$, lo que fuerza la intersección incluso cuando se comparan dos ambientes que comparten los relojes locales. Para el uso condicional al exterior sigue valiendo el costo $\sqrt\pi$ por Markov.


## 5. Una losa con encuentro común

Para todo radio $D_0$ de puntas y $J_0>0$ fijos hay probabilidad $\ge p_*>0$ uniforme a duración $S$ suficientemente grande de que todas esas parejas tengan premio centrado $\ge J_0 B$ y de que cualesquiera dos de sus caminos a tolerancia $B$ de sus respectivos máximos compartan una marca en el tercio medio. Se conserva por ello (PuntoComun) de [coalescencia §5](../coalescencia.md), incluso la existencia de un punto común a todos los óptimos exactos.

Tomamos en el centro temporal una losa breve de duración $\sigma S$, $\sigma<1/3$, con un núcleo en cero de radio fijo $r_0<1/10$. En las dos losas exteriores, de duraciones comparables a $S$, exigimos que entre las puntas exteriores de radio $D_0$ y todas las del radio $10r_0$ interior haya acceso y premio en $[-C,C]$ en unidades de $B$. También que hacia o desde las ventanas exteriores los premios con la otra punta libre en $x$ sean $\le C-k|x|$, para cierto $k>0$. Esto tiene probabilidad $\ge3/4$ para $C$ grande fijado antes de $\sigma$, por (PuentesLibres), (ExcesoTotal) y (Reloj).

Para la losa breve y los caminos que evitan el núcleo pedimos $U\le1+k |x|$ con $x$ la posición inicial. Este suceso sólo usa el exterior del núcleo y tiene probabilidad tendiente a uno al reducir $\sigma$ por (TrozoBreve). Se intersecta con el éxito exterior de §3, usando allí $C$ aumentado para absorber $J_0$ y $J\ge100(C+J_0+1)$. Se rellena el núcleo con los éxitos de §3. La independencia temporal y su probabilidad condicional positiva uniforme dan probabilidad positiva uniforme al conjunto. Entonces todas las parejas alcanzan $\gamma J-2C$ en unidades de $B$. Un camino que evita el núcleo da a lo sumo $2C+1$ y uno que lo visita con alguna punta fuera de $K_1$ da a lo sumo $2C$. Cualquier camino a distancia $\le1$ de su máximo tiene en la losa breve las puntas en $K_1$ y premio $\ge\gamma J-4C-1\ge J$. Dos tales caminos deben cobrar una marca común, como se quería. Para la afirmación simultánea se toma un encuentro del óptimo mínimo de las puntas mínimas y el máximo de las máximas. Todo otro óptimo entre puntas intermedias queda entre ambos en cada tiempo por el mínimo y el máximo de caminos. Todos pasan por el sitio de esa marca justo después de ella.

