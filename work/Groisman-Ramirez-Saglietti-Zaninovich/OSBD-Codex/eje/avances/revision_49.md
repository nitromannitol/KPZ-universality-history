# Revisión adversarial de [49] · Propagación de (C), (U) y (S)

**13 de diciembre de 2026. Dictamen favorable bajo las entradas de [49, §1](49_propagacion_fuerte.md).** Revisé la versión con SHA256 73fe6a38795c0cee584f3396dea7dda4c81f1b746c62861a3107d957d177acf9. La separación con dos copias se cierra incluso si uno de los máximos internos está muy por debajo del otro. La cota de centros lineal en $C_*$ basta. En §6 dejo para revisión independiente una variante que admite cualquier potencia fija de $C_*$.

Entiendo la hipótesis a alturas anteriores para cada $m_0\le t<m$ y **todas** las pendientes de $J_t$, con la base de [44, §§1–3](44_base_de_la_induccion.md). En efecto, [45, §1](45_momentos_por_franjas.md) usa también otras pendientes para obtener (2). Las comparaciones de centros se entienden en las intersecciones de los intervalos. A la altura nueva hacen falta (B) hasta $R_c$ y la comparación de centros de [49, §1], sin ninguna de las tres pruebas fuertes. Tomo [48, §§1–4](48_ventanas_en_productos.md) como insumo, incluida la versión de dos copias. No se usa su §5 ni el refuerzo opcional de [revisión de 46, §6](revision_46.md).

## 1. Dominio y cambio de centro

Uso $\mathfrak m(f,g)=f\star p_0\star g$ para distinguir la referencia de la altura $m$. Con las notaciones de [39, §§1–2](39_pruebas_de_distancia.md), el intervalo que determina $R$ contiene conjuntamente todos los soportes de la prueba. Es lícita una misma traslación de entrada y salida. Se toman perfiles deterministas, o se fijan previamente perfiles y umbral conjuntamente independientes del producto. Las estimaciones son uniformes en esos datos.

Para $R_c\le R\le R_e$, [44, §4], [45, (2)] y [46, §5](46_tubos_y_cortes.md) dan las dos hipótesis de [39, §2] con $H\ge 2h+4$ y la de norma a todo nivel. En [39, (9)] basta $e R^p\ge C R^{\rho_0}$, que resulta de $e R_c^p\ge\ell^{8/1000}$ y $R_e^{\rho_0}\le\ell^{1/80000}$. Para $R\le R_c$ y $X=D/R^\rho\le\Lambda$, el costo de cada prueba fuerte es a lo sumo $3eR^p$ por (B) de la altura nueva. Para la cola baja se usa $(b-v)_+=(v-b)_+-v+b$ y para la separación se telescopa el producto de dos copias por [39, (5)]. Queda $X>\Lambda\ge1$.

Fijado $k$, las alturas equilibradas $t_i$ están entre $m_0$ y $m-1$ para $\ell$ suficientemente grande, porque $m_b/m_0\to\infty$. Se tiene $J_m\subset J_{t_i}$ y $\kappa=\max_i\tau_i^{-1}\le2k$, admisible en [48, (1)]. Además $8R_c<W$ y $16R_c(2k)^{2/3}<R_e$ eventualmente. Las ventanas intermedias cumplen $8W\kappa^{2/3}\le R_e$. Todos estos umbrales pueden depender de $k$.

Escribo $Q_i$ para la ley real de la pieza con centro propio, $Q_i'$ para la misma ley con el centro del padre y $P_i$ para la referencia, en las unidades de la pieza. En el cambio $Q_i\to Q_i'$ se agrega la función
$$
 \frac{t_i(A_{t_i}-A_m)+w_{t_i}(B_{t_i}-B_m)(y-x)}{s_{t_i}}.
$$
Por [43, (12)](43_consistencia_de_centros.md) su norma en el cuadrado de un intervalo de longitud $\le r$ es $\le L=A_0 C_* e_{t_i}r$ para $1\le r\le R_e$. Se puede imponer $L\le1$ simultáneamente pues $e_{t_i}R_e\le\ell^{-9/10000}$. Así [39, (8)] cuesta $\le C L(1+D'/r^\rho)^{-h}$ con $C$ independiente de $A_0,C_*,k$. Para $D'<8L$ se usa $3L$ y $1+D'/r^\rho\le9$. Para $D'\ge8L$ se usa directamente (8). La norma de una sola ley en la pieza desplazada gana a lo sumo una unidad y la igualdad de restricciones del acoplamiento se conserva.

Para (S) se interpone la **ley completa** $Q_i$ tanto en el término de una muestra como en el de dos, pasando por $Q_i^{\otimes2}$. Por suma con las hipótesis anteriores y $e_{t_i}\le e$ se obtiene [49, (1)] con $C_1\le C(1+A_0)$. Cada comparación lleva un solo factor $C_*$. La pérdida en el cambio de centro se suma a la cota inductiva.

## 2. Ventanas y tamaño relativo de los errores

En el producto real con piezas $Q_i'$ se restan en crudo los mismos dos coeficientes que en la altura total. También se suman exactamente las tangentes de la referencia. Esto verifica la aditividad requerida en [48, §2] para reunir el producto de una sola naturaleza. Los pisos se retiran en ese paso sobre el evento simultáneo de viabilidad de dicha sección. En las comparaciones dentro de la ventana se trabaja siempre con núcleos finitos. El error absoluto $O_B(\ell^{-B})$ del tope $W$ es $o(\mathcal E)$, ya que
$$
 \mathcal E=C_*eR^p(1+X)^{-h}
 \ge C_*2^{-h}\ell^{-1/500-(2-\rho)h/10^6}.
$$
No hace falta reunir los productos mixtos de la telescopía.

Para bajar de $W$ a $8R$, en [48, (6)–(8)] se puede tomar $B_1=B_2=C_1C_*$. La cota para dos copias usa precisamente $B_2\ge B_1$. Se cambia simultáneamente el par de la posición $j$ en esa versión. Para (U) y (S) se unen los errores de los dos términos respectivos. Para (C) inferior se añade el de la media. Dividido por $\mathcal E$, el primer costo por posición es a lo sumo
$$
 C\tau_j^{\lambda_h}R^{-(2-\rho)h}(1+X)^h\le C'\tau_j^{\lambda_h},
 \qquad \lambda_h=\frac{1-2p+(1-2\rho)h}{3},
$$
pues $X\le R^{2-\rho}$. En el segundo se permite dependencia en $k$ y queda
$$
 C_{q,k}R^{-(2-\rho_0)q}(1+X)^h\le C'_{q,k}\Lambda^{h-q}
 \qquad(q>h).
$$
Todos los costos aquí relativos son independientes de $C_*$. En particular el factor de una sola ley que aparece al variar dos copias en [48, §4] acompaña a $B_1e$ y tiene constante uniforme. Sumando $\sum_j\tau_j^{\lambda_h}\le2^{\lambda_h}k^{1-\lambda_h}$ se obtiene [49, (2)].

## 3. Qué se condiciona en cada posición

Escribo $\Phi_b(v)=(v-b)_+$ y $\Phi_{-\infty}(v)=v$. La telescopía común cambia primero las posiciones anteriores a $j$ a su ley $Q_i'$ y deja las posteriores en $P_i$. En (S) sean $E^0$ el exterior de un único producto y $E^1,E^2$ los de dos productos independientes. Para cada $i\ne j$ se acoplan los tres factores de esa posición, con las dos copias independientes entre sí. Se toma el producto de estos acoplamientos en $i$. El exterior $E^0$ tiene la ley producto correcta y el par $(E^1,E^2)$ también, aunque $E^0$ pueda depender de ese par. Los rectángulos del acoplamiento se fijan por los perfiles iniciales y las fracciones de altura, antes de muestrear los exteriores. [44, §4] y [46, §5] construyen las copias completas.

Sea $Z^0(K)$ el máximo conjunto en la ventana, usando $E^0$ y un núcleo variable en la posición $j$. Sean $Z^a(K)$ los máximos de los dos grupos por separado con sus respectivos $E^a$, $a=1,2$. Entiendo aquí incluidos los cambios de unidades de [48, (2)]. El sumando de (S) es la esperanza sobre el triple exterior de
$$
 \int \Phi_b(Z^0(K))\,d(Q_j'-P_j)(K)
 -
 \iint \Phi_b(\max(Z^1(K_1),Z^2(K_2)))\,
          d\big((Q_j')^{\otimes2}-P_j^{\otimes2}\big)(K_1,K_2).
                                                                    \tag{R1}
$$
La identidad resulta de telescopar los dos productos de leyes por separado y usar el acoplamiento sólo para integrar los sumandos de una misma posición. No hace falta un acoplamiento común a todas las posiciones. Fijado el triple exterior, en cada una de las cuatro integrales se conservan las leyes indicadas, con independencia de las dos muestras cuando corresponda. Los aciertos de [49, (3)] y del acoplamiento en los corredores están determinados por el triple exterior.

En cada exterior pedimos [49, (3)] en la ventana completa. Por [48, (4)] y Markov el fallo para cada $i\ne j$ cuesta
$$
 C_q\left(\frac{k\,\tau_i^{(1-2\rho_0)/3}R^{\rho_0}}{\gamma D}\right)^q
 \le C_{q,k}X^{-q}.
$$
En (S) se añade el fallo del acoplamiento calculado en §4. En cualquier fallo, los perfiles recibidos siguen siendo admisibles. Por [49, (1)] y [39, (5)] el módulo condicional de (R1) se acota por $3 C_1 C_*e\,\tau_j^{1/3}r^p$ con $r=16R\tau_j^{-2/3}$. El mismo presupuesto cubre las otras pruebas. Dividir por $\mathcal E$, multiplicar por la probabilidad del fallo y sumar en $j$ cuesta $\le C_{q,k}\Lambda^{h-q}$. Sería insuficiente usar esa probabilidad como costo absoluto.

Para los aciertos, al sustituir en la posición $j$ el núcleo por $\pi_j$, la suma de errores frente a la energía determinista cuesta a lo sumo $(k-1)\gamma D/k\le\gamma D$. Todo par de puntas se puede unir en línea recta dentro de la ventana, y [48, (5)] da la otra desigualdad. Así el máximo de referencia de los perfiles recibidos difiere de $\mathfrak m(f,g)$ en a lo sumo $\gamma D$. Para (C) esto deja al menos $(1-\gamma)D$ de margen en el sentido de cada cola. Para (U) se usa el mismo exterior en los dos máximos. Recibir el máximo de dos perfiles da el máximo de los dos perfiles recibidos. Comparando cada opción a suprimir contra el otro perfil completo queda margen $(1-2\gamma)D$. Los perfiles retenidos no pueden ser vacíos pues su par realiza $\mathfrak m(f,g)$ en la prueba inicial. Una opción a suprimir puede ser idénticamente $-\infty$.

## 4. Corredores y margen de (S)

Tomemos $s_i=\sum_{l\le i}\tau_l$, $\delta=1/10$ y $\gamma=10^{-4}$. Los $B_i^a$ de [49, §4] para $0<i<k$ están en $[-(1+\delta)R,(1+\delta)R]$ porque $\sqrt D\le R$. El recorte a $[-8R,8R]$ no elimina el margen. Los huecos inicial y final de las envolventes son $\ge\sqrt D$, luego en cada corte el hueco es $\ge(1-2\delta)\sqrt D$. Para el acoplamiento de la posición exterior $i$ se pueden usar
$$
 r_i=16R\tau_i^{-2/3},\qquad
 D_i^{\rm sep}=(1-2\delta)^2 D\tau_i^{-4/3}\le r_i^2 .
$$
Se tiene $D_i^{\rm sep}/r_i^{\rho_0}\ge cX$. Por [39, §2] aplicado a esa ley, el fallo agregado cuesta $\le C_{q,k}X^{-q}$ eligiendo $H\ge q$. Se exigen las igualdades de las restricciones en los dos rectángulos internos, sin exigencia para las combinaciones cruzadas.

**Precisión de frontera.** Sólo pueden producir una opción descartable los cortes internos del producto. A la izquierda de $j$ son $1,\ldots,j-1$, a la derecha $j,\ldots,k-1$. En la punta inicial se usa $I_a$ y en la final $J_a$ sin declarar descartables sus bordes. Este detalle importa con perfiles puntuales. Para $j=1$ no hay descarte a la izquierda, y para $j=k$ no lo hay a la derecha. En cada lado conservamos las trayectorias con todos esos cortes en sus corredores y ponemos en otra opción las que tienen al menos uno en la clausura del complemento de su corredor. La unión es total y se admite solapamiento. Son restricciones cerradas en un compacto, con perfiles semicontinuos superiores y medibles por [29, §1](29_varias_sustituciones.md). En el ensayo conjunto la etiqueta de cada lado viene de su propia punta. En particular se mantienen los cruces por la pieza $j$.

Sea $\mathfrak m_a=\mathfrak m(f_a,g_a)$ y $\mathfrak m=\max_a\mathfrak m_a$, que es la referencia global por la hipótesis cruzada. En una combinación interna del grupo $a$, un corte descartable tiene distancia $\ge\delta\sqrt D$ de la recta entre sus puntas. El exceso de energía de [48, (5)] es al menos $\delta^2 D/[s_i(1-s_i)]\ge4\delta^2D$. La trayectoria recta de un par que realiza $\mathfrak m_a$ permanece admisible. Así, usando $\pi_j$ en la posición a variar, se tienen las cotas
$$
 \begin{aligned}
 \text{máximo interno retenido}&\ge \mathfrak m_a-\gamma D,\\
 \text{opción interna descartable}&\le\mathfrak m_a-4\delta^2D+\gamma D,\\
 \text{cualquier cruce en el ensayo conjunto}&\le\mathfrak m-D+\gamma D.
 \end{aligned}
$$
Las dos primeras valen en cada exterior correspondiente, sin comparar aún un exterior con otro. La tercera rige incluso cuando una opción de un solo lado es descartable y la opuesta sigue completa. Hay por tanto margen $\ge(4\delta^2-2\gamma)D=0.0398D$ en (U) frente al máximo de cada grupo para las copias y frente al global para la muestra común. Así se puede cobrar (U) en el grupo débil sin presuponer que los dos máximos internos difieran en $O(D)$.

En unidades propias se dividen los perfiles recibidos y el umbral por $\tau_j^{1/3}$, y las coordenadas por $\tau_j^{2/3}$. El margen $D'=0.01D\tau_j^{-1/3}$ satisface $D'\le r^2$. Escribo $F_j,T_j$ para las dos cotas de [49, (1)] a $r,D'$ en esas unidades. La supresión en el ambiente común cuesta $T_j$. En el par de copias cuesta a lo sumo
$$
          2T_j+4F_j\,C_H(1+D'/(3r^{\rho_0}))^{-H}.             \tag{R2}
$$
En efecto se usa [39, (6)] dos veces. Para una copia se acoplan su versión completa y la restringida usando el mismo núcleo. Sus valores coinciden si la norma del error parabólico es $\le D'/3$. En la discrepancia, cambiar el umbral en la otra copia puede costar dos veces su cota básica condicional. El primer término de [39, (6)] usa (U) uniformemente en el umbral. El segundo término de (R2) es $\le C T_j$ para $H\ge h$ y $\rho_0\le\rho$.

En el acierto exterior, los perfiles restringidos del grupo $a$ en $E^0$ y en $E^a$ son idénticos en toda la ventana por igualdad de restricciones en cada pieza recorrida. Se extienden por $-\infty$ fuera de los corredores. Los soportes de las entradas en la pieza están en $B_{j-1}^a$ y los de las salidas en $B_j^a$, con huecos normalizados
$$
 (1-2\delta)\sqrt D\,\tau_j^{-2/3}
          \ge 0.1\sqrt D\,\tau_j^{-1/6}=\sqrt{D'} .
$$
La desventaja cruzada sigue siendo al menos $(1-2\gamma)D$ en unidades del padre por las rectas retenidas. Ahora (R1) con las supresiones efectuadas es precisamente (S) en la pieza, multiplicada por $\tau_j^{1/3}$. Su costo en unidades propias es $T_j$. Todas estas pruebas se aplican a datos ya fijados antes de integrar en la pieza $j$.

## 5. Elección no circular de las constantes

Al volver a las unidades del padre,
$$
 \frac{\tau_j^{1/3}T_j}{\mathcal E}
   = C_1 16^p \tau_j^{(1-2p)/3}
      \left(\frac{1+X}{1+0.01\,16^{-\rho}X\tau_j^{-(1-2\rho)/3}}\right)^h
   \le C\tau_j^{\lambda_h}.
$$
La constante contiene $C_1$ y puede depender de $A_0$ y los exponentes, pero es independiente de $k,\Lambda,C_*$. La suma sobre las posiciones y el costo de §2 dan el cociente anunciado en [49, §5]. Los exponentes garantizan a la vez $\lambda_h>1$ y $(2-\rho)h>p+1$. Con $q=3h+10$ se cumplen $q>h$ y $(2-\rho_0)q>p+1$. Se pueden fijar de antemano $H\ge\max(q,2h+4)$ y los órdenes mayores requeridos para los insumos de momentos y el error del tope $W$.

Con $A_0$ fijado antes de $k$, se elige $k$ para que el costo constante por $k^{1-\lambda_h}$ sea menor que $1/4$. Sólo entonces se elige $\Lambda$ para que $C_{q,k}\Lambda^{h-q}<1/4$. Con $C_{\min}=3(1+\Lambda)^h$ queda cubierto el rango complementario por (B). Finalmente se fija $C_*\ge C_{\min}$ y se eleva el umbral de $\ell$. Así [49] da las tres pruebas fuertes sin usar en su deducción ninguna de ellas a la altura actual. No demuestra por sí sola (B) ni la comparación de centros a esa altura.

## 6. Variante para revisión independiente · Dependencia polinómica en los centros

Se puede reemplazar $A_0 C_*$ en la hipótesis de comparación de centros por $A_0 C_*^\theta$ con **cualquier $\theta\ge1$ fijo**, manteniendo la misma conclusión. El parámetro $\theta$ se fija antes de elegir los momentos. La razón es que el cambio afín en una pieza admite en [39, (8)] cualquier exponente de descuento, mientras que la parte propiamente inductiva de la diferencia de leyes sólo tiene $h$.

Para cada posición, manteniendo exactamente los mismos exteriores de §3, descompóngase
$$
 Q_j'-P_j=(Q_j-P_j)+(Q_j'-Q_j),
 \qquad
 (Q_j')^{\otimes2}-P_j^{\otimes2}
 = (Q_j^{\otimes2}-P_j^{\otimes2})+
     ((Q_j')^{\otimes2}-Q_j^{\otimes2}).
$$
Se aplica la misma descomposición en el cambio de ventanas de §2. Aunque el núcleo intermedio $Q_j$ use su propio centro, sólo se reúne al tope el producto original con centro aditivo. Ningún paso ulterior exige que un producto mixto pueda reunirse. Los exteriores siguen teniendo las cotas uniformes porque $A_0 C_*^\theta e_{t_i}R_e=o(1)$ para cada $C_*$ fijo.

Para el primer par de diferencias se usa el argumento anterior con prefactor $C_*e$ y potencia $h$. Para el segundo se fija $u>\theta h$, se escribe $\lambda_u=(1-2p+(1-2\rho)u)/3$ y se usan como cotas básica y fuerte
$$
 C A_0 C_*^\theta e r^p,\qquad
 C A_0 C_*^\theta e r^p(1+D'/r^\rho)^{-u}.
$$
Se siguen del cálculo de §1 con [39, (8)] aplicado únicamente a la pareja $Q_j',Q_j$ y $H\ge u$. Para fijar los demás momentos tómese $q>u$ y $H\ge\max(q,2u+4)$. En [48, §§3–4] para esta pareja se usan (B) y (U) con exponente $u$ y prefactores iguales, y la probabilidad de una sola ley para el costo del umbral de la segunda copia. Estas entradas también están disponibles para la comparación de dos versiones reales. Los aciertos de los exteriores y el recorte de §4 son los mismos para ambas diferencias.

En el cociente por $\mathcal E$, los costos de acierto de la segunda pareja llevan, en lugar de $\tau_j^{\lambda_h}$, a lo sumo
$$
 C A_0 \tau_j^{\lambda_u} C_*^{\theta-1} X^{h-u}.
$$
Para el cambio de ventanas esto se deduce de $R^{2-\rho}\ge X$, y para el ensayo dentro de la ventana de la fórmula inicial de §5 con $u$ en el denominador y $h$ en el numerador. Los fallos llevan a lo sumo $C_{q,k}A_0 C_*^{\theta-1}X^{h-q}$ tras sumar. De este modo la cota relativa en $X>\Lambda$ es
$$
 C k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}
 + C' A_0 k^{1-\lambda_u} C_*^{\theta-1}\Lambda^{h-u}
 + C'_{q,k} A_0 C_*^{\theta-1}\Lambda^{h-q}+o(1).
$$
El primer término ya es independiente de $A_0$. Fíjese $k$ para ese término y luego, para cada $C_*$ grande, úsese $\Lambda=(C_*/3)^{1/h}-1$. El rango $X\le\Lambda$ queda cubierto exactamente por (B). Los dos términos con $C_*^{\theta-1}$ son respectivamente $O(C_*^{\theta-u/h})$ y $O(C_*^{\theta-q/h})$, que tienden a cero. Se obtiene un umbral $C_{\min}$ según $A_0,\theta$ y los exponentes fijos, y después el de $\ell$ según $C_*$. Los cálculos no dan libertad para tomar un exponente $\theta$ que crezca con $C_*$ ni para usar las conclusiones fuertes de la altura nueva en las hipótesis de centros.
