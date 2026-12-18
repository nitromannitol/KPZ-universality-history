# Revisión adversarial de [48] · Productos en ventanas de cortes

**13 de diciembre de 2026. Dictamen favorable con las condiciones indicadas en la prueba.** Revisé [48](48_ventanas_en_productos.md) con SHA256 7e4691fbbcfeac6f2eda61477d3b40045183d32e830132768dce5b4b93a542ef. Acepto (4)–(10) y la reunión en el tope exterior, tomando [44](44_base_de_la_induccion.md), [45](45_momentos_por_franjas.md), [46](46_tubos_y_cortes.md), [39](39_pruebas_de_distancia.md) y [43](43_consistencia_de_centros.md) en sus respectivos alcances. No encontré una pérdida del factor $e$ en las ventanas intermedias ni al cambiar las dos copias.

Conviene explicitar tres condiciones al incorporar el resultado a un manuscrito.

* En §2 se conserva el **mismo centro crudo aditivo** en el grupo y en el núcleo que lo reemplaza. La cota del último tope es absoluta, $O_B(\ell^{-B})$ para todo $B$, y se absorbe en cualquier precisión polinómica con $e=e_{t_j}$ de [44]. No da por sí misma un error relativo a un $e$ arbitrariamente pequeño.
* Para dos copias, en (6) de [48] se puede tomar desde el principio $B_2\ge B_1$. En general la prueba da $B_2+C_H' B_1$ en el primer término, donde $C_H'$ sólo depende de las cotas de una sola ley y los exponentes fijados. La relación $B_2\ge B_1$ se usa expresamente en §4 de [48].
* En (9)–(10) primero se fijan las fracciones límite positivas, $T_0$ y las constantes de ensayo. Se puede estudiar después cómo dependen las cotas de esas fracciones. El umbral de $\ell$ para aproximar las pruebas en compactos no se afirma uniforme si las fracciones tienden a cero. En §6 de este dictamen doy una versión cuantitativa opcional con hipótesis adicionales sobre (B) en las pendientes de los flancos.

## 1. Coordenadas, ventanas y energía

La pendiente $\lambda$ mide duración física por fila y pertenece a cada $J_{t_i}$ por [44, §1]. En cada factor las coordenadas de ambas puntas se trasladan por el origen de la banda. Para una duración $t_i\lambda+w_t(y-x)$, el desplazamiento en unidades propias es $\tau_i^{-2/3}(y-x)$ y las alturas se multiplican por $\tau_i^{1/3}$ al pasar a unidades del producto. Por tanto $\pi_i=-(y-x)^2/\tau_i$ y el signo de la pérdida en (5) es el indicado. El intervalo necesario para (4) tiene longitud $2T\tau_i^{-2/3}$ en unidades propias. Para $T\le2W$ se tiene
$$
 8W\kappa^{2/3}\le 8\ell^{1/20000+1/90000}=o(R_e),\qquad
 R_e m_0^{-1/3}=o(\ell^{-1/1000}).
$$
Esto asegura duraciones comparables incluso para las dos puntas más alejadas. La misma cuenta vale en grupos reunidos, cuya fracción no es menor que la mínima original. Los cambios (3) contribuyen en unidades propias a lo sumo $A e_{t_i}(1+R_e)=o(1)$, con $A$ fijo. También están dentro de la tolerancia a diámetros crecientes de [45, §1] para el centro provisional. De [44, §4] y [45, (2)] se sigue
$$
 C_q\tau_i^{1/3}(2T\tau_i^{-2/3})^{\rho_0}
     \le C'_q\tau_i^{(1-2\rho_0)/3}T^{\rho_0}.
$$
La constante es independiente de los cocientes, del tope previo de centros y de $A$, para $\ell$ suficientemente grande según esos topes. La potencia de $\tau_i$ es positiva.

Poniendo $u_i=x_i-l_i$, se tiene $u_0=u_b=0$, $x_i-x_{i-1}=\tau_i(y-x)+u_i-u_{i-1}$. Los términos cruzados suman cero. En los dos lados de un corte interior $j$, Cauchy–Schwarz da costos al menos $u_j^2/r_j$ y $u_j^2/(1-r_j)$. Esto prueba (5) con cualquier partición, sin regularidad en los cocientes. Para las puntas en $[-R,R]$ la trayectoria recta siempre cabe en las ventanas usadas.

## 2. El último tope

Se acopla **cada ley positiva** usando los mismos relojes o incrementos en las bandas originales y en el grupo reunido. En bandas disjuntas esto conserva independencia. El buen evento de viabilidad de [44, §2] se impone en la ventana física completa, para todas las bandas de visitas necesarias, antes de escoger las puntas y los cortes. Los centros comunes se suman exactamente en cada trayectoria. Así, en ese evento el producto restringido no supera al reunido por [44, (2)] sin piso. La identidad para el piso aplicado antes de componer no se usa.

Consideremos el producto tras reunir los grupos, contando también las bandas que quedaron solas. Por (4) y Minkowski la suma $N$ de sus normas de error en $[-W,W]^2$ satisface
$$
 \Pr\{N>W^2/100\}
   \le C_q(\kappa W^{\rho_0-2})^q,\qquad
 \kappa W^{\rho_0-2}\le
       \ell^{\,1/60000-(2-\rho_0)/20000}.
$$
El exponente de $\ell$ es menor que $-7/120000$. Si un óptimo reunido tuviera un corte restante de módulo $>W/3$, la comparación con la recta a sus mismas puntas costaría al menos $4(W/3-R)^2-2N>0$ para $\ell$ grande. Por tanto sus puntas de grupo están en $[-W/3,W/3]$, incluidas las exteriores. Si sólo queda un grupo basta $R=o(W)$.

Para un grupo de fracción $\sigma$ las dos parejas diagonales extremas están en coordenadas propias $\pm W/(3\sigma^{2/3})$ con igual desplazamiento en entrada y salida. Su pendiente física es exactamente $\lambda$. Por [46, (1)] con $i=0$, sus desviaciones respecto de las rectas son a lo sumo $C Z w_{t\sigma}(\lambda)$ en todas las filas, pues $d_{**}/(t\sigma)=o(1)$. La probabilidad de exceder el margen $2W w_t/3$ es $\le C_q(W\sigma^{-2/3})^{-q}$ más la excepción de viabilidad. Sumando a lo sumo $2\kappa$ ensayos el fallo sigue siendo menor que cualquier potencia de $\ell^{-1}$. El orden de [46, §2] encierra una óptima para cada pareja intermedia, simultáneamente. Se puede realizar el valor reunido en la ventana del producto original. La otra desigualdad ya se obtuvo.

En una excepción cada máximo $M$, con la banda reunida o descompuesta, satisface
$$
 |M-\max f-\max g|
    \le \sum_i\|D_i-\pi_i\|_{[-W,W]^2}+4b\kappa W^2.
$$
Para la cota inferior basta elegir puntas que realizan los máximos de los perfiles y cortes rectos. Esto da un segundo momento polinómico uniforme. Para dos copias con perfiles diferentes se usa
$$
 |\max(M_1,M_2)-\max(\widehat M_1,\widehat M_2)|
 \le \max_{a=1,2}|M_a-\widehat M_a|
$$
y se resta la constante propia de cada pareja dentro de su diferencia. No se requiere que las dos constantes sean parecidas. La propiedad 1-Lipschitz de la prueba y Cauchy–Schwarz dan $O_B(\ell^{-B})$ para cualquier $B$. El mismo costo se admite al restar dos esperanzas, con un número polinómico de usos y al dividir por $e_{t_j}\ge\ell^{-1/500}$. Para una expansión de $2^b$ términos con $b$ creciente habría que controlar aparte el número de usos.

**Límite del argumento.** La tolerancia (3) por sí sola no reemplaza la aditividad. En la base de [44] tómense dos mitades enteras del mismo tamaño $d$ con $2d\le m_b$, ambas de visitas. Súmese $e_d$ en las unidades propias de cada una. A umbral $-\infty$ el producto gana exactamente $2^{2/3}e_d$ frente al que usa los centros de la base. Reunirlo en el núcleo de $2d$ con el centro original sin ese incremento deja ese error, salvo $O_B(\ell^{-B})$. Se requiere trasladar también el centro del núcleo reunido. Los términos lineales en cortes internos permitidos en §3 de [48] tampoco se pueden retirar dentro de un grupo por la mera reunión.

## 3. Una sustitución y la potencia de la fracción

Se fija el ambiente exterior a $j$ común a las dos expresiones y a las dos ventanas. Las entradas pueden ser cualesquiera perfiles de [29, §1](29_varias_sustituciones.md) fijados antes de muestrear los factores. La maximización de la izquierda hasta $x_{j-1}$ y de la derecha desde $x_j$ produce perfiles en las puntas de la pieza. El perfil de ventana pequeña se extiende por $-\infty$ fuera del intervalo. En cada lado se añade por máximo el perfil de trayectorias que tocan algún $|x_i|\ge T$ en ese lado, contando la punta de $j$ si es un corte interno. El conjunto de esas trayectorias es cerrado en el compacto de cortes. Los perfiles son semicontinuos superiores, incluida la alternativa vacía. La posible superposición en $|x_i|=T$ está permitida en [39, (2)]. En una banda extrema la punta externa conserva su perfil. Si $b=1$ no hay diferencia por la ventana.

Sea $m$ el máximo frente a $p_0$ de los perfiles originales. En el evento sobre los exteriores especificado en [48, §3], el ensayo grande con $\pi_j$ vale al menos $m-T^2/100$ por el testigo recto. Cualquier alternativa añadida, **incluso contra el perfil entero del otro lado**, cuesta a lo sumo
$$
      m-4(T-R)^2+T^2/100 .
$$
La desventaja es por tanto $\ge(9/4-2/100)T^2$ para $T\ge4R$. Los términos lineales adicionales de §3 cuestan a lo sumo $4T$ entre dos elecciones porque $T'\le2T$ y la suma de los módulos de los coeficientes es $\le1$. Queda desventaja $\ge T^2/2$ en el rango indicado. Si un término se evalúa en una punta de $j$, se coloca en el perfil correspondiente antes de aplicar (U). El testigo inferior se elige para $m$ sin esos términos lineales.

El fallo exterior se puede acotar por la norma de (4) sobre $[-2T,2T]^2$, pues $T\le W$. Así
$$
 \Pi_T\le\min\left(1,\ C_q b^q T^{-(2-\rho_0)q}
                  \sum_{i\ne j}\tau_i^{(1-2\rho_0)q/3}\right).
$$
La suma se acota por $b$, como en (7). Incluso es $\le1$ si $(1-2\rho_0)q/3\ge1$. Para esta cota polinómica serviría exigir también el lado inferior en toda la caja. Para (9) se conserva el evento original con lado inferior sólo en el testigo determinista.

En unidades propias de la pieza hay que dividir los perfiles, el umbral y la desventaja por $\tau^{1/3}$ y las coordenadas por $\tau^{2/3}$. En efecto $\Phi_z(\tau^{1/3}v)=\tau^{1/3}\Phi_{z/\tau^{1/3}}(v)$, también en el extremo $-\infty$. El intervalo total de puntas tiene longitud a lo sumo $r=4T\tau^{-2/3}\le R_e$. Se tiene
$$
 D=\tfrac12T^2\tau^{-1/3},\qquad
 \frac D{r^2}=\frac{\tau}{32},\qquad
 \frac D{r^\rho}=\frac{1}{2\cdot4^\rho}
             T^{2-\rho}\tau^{-(1-2\rho)/3}.
$$
Esto verifica el dominio de [39]. Escribamos
$$
 F=\tau^{1/3} e B_1r^p,\qquad
 U=\tau^{1/3} e B_2r^p(1+D/r^\rho)^{-h}.
$$
En el buen evento exterior el módulo de la diferencia condicional de las dos ventanas cuesta $U$ por (U). En el complemento cuesta $2F$ por dos pruebas (B) a los mismos exteriores. El evento es medible **sin** la pieza sustituida. Tomando esperanza del módulo resulta $U+2F\Pi_T$. Ahora
$$
 F=4^p e B_1 T^p\tau^{(1-2p)/3},\qquad
 U\le 4^p(2\cdot4^\rho)^h e B_2
       T^{p-(2-\rho)h}\tau^{(1-2p+(1-2\rho)h)/3}.
$$
Se obtiene (7) y su versión en módulo condicional. Ninguna elección de la constante depende de una cota inferior de $\tau$. Es crucial que el módulo se tome después de integrar la diferencia de leyes de la pieza. Un módulo previo no está estimado por (6).

## 4. Dos copias

Fijados los exteriores de las dos copias, escribamos $X_a^+$ y $X_a^-$ para los máximos de la copia $a=1,2$ en ventana grande y pequeña, usando la misma muestra de su pieza al comparar ventanas dentro de una ley. En el evento bueno para los dos exteriores cada copia cumple
$$
 \sup_s|\Delta_j\mathbb E[\Phi_s(X_a^+)-\Phi_s(X_a^-)]|\le U,
 \qquad
 \sup_s|\Delta_j\mathbb E\Phi_s(X_a^\pm)|\le F.
$$
Para cada una de las leyes de la pieza se tiene además
$$
 \Pr\{X_a^+\ne X_a^-\}\le
   \pi=C_H(1+D/(3r^{\rho_0}))^{-H},
$$
pues con norma parabólica $\le D/3$ en unidades propias el déficit de las opciones nuevas no se invierte. Vale [39, (4)] por los momentos de [44] y [45], también para el cambio (3), con constantes uniformes según §1.

Intercalemos el par $(-,+)$ entre $(+,+)$ y $(-,-)$. En el primer paso sean $\mu_J^+,\mu_J^-$ las leyes de $X_1^+,X_1^-$ y $\nu_J$ la de $X_2^+$, para $J=P,Q$. La medida signada de la diferencia de diferencias es exactamente
$$
 [(\mu_Q^+-\mu_P^+)-(\mu_Q^--\mu_P^-)]\otimes\nu_P
  +(\mu_Q^+-\mu_Q^-)\otimes(\nu_Q-\nu_P).
$$
Contra $\Phi_z(\max(x,y))=\Phi_z(y)+\Phi_{\max(z,y)}(x)$ el primer término cuesta $U$. En el segundo, invirtiendo los papeles en la identidad, se comparan dos umbrales para la prueba de la copia 2. Coinciden salvo fallo $\pi$ del acoplamiento de la copia 1 en la ley $Q$, y cuesta a lo sumo $2F$ en la discrepancia. Es [39, (6)] en esta situación. La segunda intercalación intercambia las copias. Resulta
$$
       2U+4F\pi
$$
en el acierto de los dos exteriores. En el fallo, telescopar las dos leyes independientes a ventana fija cuesta $2F$ por ventana. El costo total esperado se acota por $2U+4F\pi+4F(\Pi_T^{(1)}+\Pi_T^{(2)})$. La suma de probabilidades se puede truncar en uno. Con $\rho_0\le\rho$ y $H\ge h$, $\pi\le C_H3^H(1+D/r^\rho)^{-h}$. Esto prueba la versión de (7) para dos copias con la precisión inicial sobre $B_2$ y verifica dónde intervienen las constantes de una sola ley. La prueba negativa usa $(z-v)_+=\Phi_z(v)-v+z$ y la misma estimación para la media.

La hipótesis de independencia es la de dos productos completos. Se necesita conservarla al condicionar en sus exteriores y compartir los mismos exteriores en la comparación de ventanas. En particular no basta acoplar por separado dos comparaciones marginales e inferir que la diferencia de los máximos de las copias es lineal en la ley sustituida.

## 5. Suma hasta $W$ y constantes en (9)–(10)

Sean $4R\le T_0\le W$ y $T_k=2^kT_0$ mientras $T_k<W$. El paso usa $T'=\min(2T_k,W)$, por lo que el último término satisface exactamente la misma cota que los demás. Si $T_0=W$ la suma es vacía. Las dos series en $T_k$ con exponentes $p-(2-\rho)h$ y $p-(2-\rho_0)q$ son geométricas con suma $\le2$ veces el primer término bajo los supuestos de §4 de [48]. Esto da (8). Al telescopar todas las sustituciones se **suman** esas cotas con sus propias fracciones, errores y constantes. En particular la mera sumabilidad en $T$ no implica $\lambda_h>0$. Para ganar una potencia de la fracción en el primer término se necesita $(1-2\rho)h>2p-1$.

En §5 de [48] se toma primero $b$ acotado, cada $\tau_i\to\bar\tau_i>0$, y $T$ fijo. Si hace falta se extrae una subsucesión con $b$ constante. En cada factor exterior usemos las coordenadas propias y el umbral
$$
                     u_i=T^2/(100b\,\tau_i^{1/3}).
$$
Hay $O((1+T)^2\tau_i^{-4/3})$ cuadrados unitarios de prueba. En uno de centro $(x_*,y_*)$ sea $d_*=y_*-x_*$. La tangente $L=d_*^2-2d_*(y-x)$ cumple $L-p_0=(y-x-d_*)^2$, acotado por cuatro allí. Si el error superior excede $u_i$, el máximo del núcleo menos $L$ excede $u_i-4$. Es una sola prueba de máximos con perfiles afines en los dos intervalos, extendidos por $-\infty$ fuera. En el régimen fijo ambos intervalos caben en un compacto común en unidades propias, aunque sus centros difieran mucho. La aproximación (B) necesaria es para ese compacto común.

Por [29, (4)] con margen uno se transfiere la cola alta a la referencia con error $o(1)$. Para el lado inferior basta la prueba de una pareja de puntos, usando las diferencias de partes negativas acotadas por dos veces (B). La perturbación (3) es $o(1)$ en el compacto. La aproximación uniforme del [Teorema 1.3 de DOV](https://arxiv.org/pdf/1812.00309#page=3) permite cambiar a la hoja pagando otro margen fijo y $o(1)$ en probabilidad, sin hipótesis de ausencia de átomos. Por [DOV, Lema 9.1](https://arxiv.org/pdf/1812.00309#page=46) e invariancia diagonal, $\mathcal S(x,y)+(y-x)^2$ es estacionaria bajo traslaciones de las dos coordenadas por constantes distintas. Por [DOV, Prop. 10.6](https://arxiv.org/pdf/1812.00309#page=58) se puede por tanto usar la cola de un cuadrado fijo. Las aplicaciones son a ensayos deterministas, incluso cuando los perfiles varían con $\ell$. La prueba inferior usa un testigo de la parábola elegido antes de los factores. No se necesita convergencia del núcleo real como campo.

Para $T$ suficientemente grande según el tope de $b$, el costo por cuadrado en límite superior queda de hecho acotado por
$$
 C\exp[-c\,T^3 b^{-3/2}\bar\tau_i^{-1/2}].
$$
La unión da (9), pues $\bar\tau_i^{-4/3}\le(1+\kappa)^2$ para una cota $\kappa$ de los recíprocos límite. Incluso se puede absorber ese factor y el de $(1+T)^2$ en el exponencial, usando $x^{8/3}e^{-cT^3x}\le C_c e^{-cT^3/2}$ para $x=\bar\tau_i^{-1/2}\ge1$ y $T\ge1$. Queda $\limsup\Pi_T\le C_{\bar b}e^{-c_{\bar b}T^3}$, donde $\bar b$ acota $b$. Esta mejora no cambia el orden de límites usado en [48].

Para pasar a (10) se extiende por cero la serie truncada en $W$. Tras dividir por $e$, el segundo término de (7) en cada nivel es acotado, a fracciones límite positivas fijas, por una constante finita por $T_k^{p-(2-\rho_0)q}$. Es una mayoración sumable uniforme en $\ell$ suficientemente grande, con constante que puede depender de las fracciones para este paso. Se puede tomar el límite superior término a término por truncación de la cola. Aplicando (9) se suma
$$
 \sum_{k\ge0} T_k^p(1+T_k)^2 e^{-cT_k^2}
       \le C_p e^{-c'T_0^2}.
$$
Se obtiene (10) con $\tau=\bar\tau_j$ y constantes independientes de los cocientes salvo los factores mostrados. La cota mejorada anterior permite reemplazar $(1+\kappa)^2e^{-c'T_0^2}$ por $C_{\bar b,p}e^{-c''T_0^3}$. En ambos casos **subsiste** la potencia $\bar\tau_j^{(1-2p)/3}$ de la pieza cambiada. En (10) se absorbe cualquier potencia fija de $\kappa$ si $T_0=(\log(\kappa+2))^\gamma$ con $\gamma>1/2$, aumentando $T_0$ para respetar $4R$ o $20+4R$. El límite superior se toma después de dividir por el $e$ de esa pieza. La exposición no autoriza a quitar el factor $e$ usando sólo la probabilidad de un mal flanco.

## 6. Variante cuantitativa opcional para los flancos

Separo del dictamen una versión útil si se desean cocientes variables. **Hipótesis adicional.** Para cada factor real exterior supongamos (B) con la cota de [44, (1)] en todas sus pendientes $J_{t_i}$, para diámetros fijos hasta diez, con los centros propios sin la perturbación (3). Basta una constante fija multiplicando esa cota. Esto permite [43, (3)] a su propia altura por las pruebas puntuales. Supongamos $b\le\bar b$ fijo y $T\ge C_{\bar b}$, $T\le W$. Entonces para todo $\ell$ suficientemente grande se tiene la estimación
$$
        \Pi_T\le C_{\bar b,p}\left(e^{-c_{\bar b}T^3}
                                         +e_t\kappa\right).       \tag{R1}
$$
Aquí $e_t$ es el parámetro de [44, (1)] en altura total. Se distingue del $e$ de (6) para la posición variada. En (R1) no se presupone (B) de esa altura total.

En efecto para $b=1$ no hay fallo exterior. Si $b\ge2$, $\tau_i\le1-1/\kappa$ para todo factor. Desde $J_t$ el margen hasta el borde de $J_{t_i}$ es al menos $\ell^{1-1/1000}/\kappa$. En un cuadrado unitario del argumento de §5, en coordenadas propias, usemos la carta
$$
 \mu=\lambda+2\lambda t_i^{-1/3}(y_*-x_*).
$$
La variación relativa es $O(W\kappa^{2/3}m_0^{-1/3})=o(\ell^{-1/1000}/\kappa)$ por (1) y los exponentes de [44]. Por tanto $\mu\in J_{t_i}$ incluso en el peor margen. Con un origen físico trasladado, las nuevas coordenadas son $x'=(\lambda/\mu)(x-x_*)$, $y'=(\lambda/\mu)(y-y_*)$, ambas en $[-2,2]$.

Sea $d=t_i$. A las mismas puntas físicas, por la tangente exacta de [43, (4)] para la referencia y [43, (3)] para los correctores se tiene, en el cuadrado,
$$
 \widetilde D_i(x,y)-p_0(x,y)=
       \frac{s_d(\mu)}{s_d(\lambda)}
          [D'_{d,\mu}(x',y')-p_0(x',y')]+E,
$$
con $D'_{d,\mu}$ el núcleo propio sin perturbación y
$$
 |E|\le C\big(R_e^3m_0^{-1/3}+e_d(1+R_e)^2
                                   +A e_d(1+R_e)\big)=o(1).
$$
Para verificar el cambio determinista se interpone $V+2\sqrt{dV}$ entre las dos tangentes a la duración efectiva. En cada carta el residuo normalizado es la parábola con error $O(R_e^3 m_0^{-1/3})$. Para los correctores, la diferencia de los términos constantes trasladados al tiempo $d\mu$ se acota por la segunda línea de [43, (3)] con $Z=O(R_e)$. El resto es la diferencia de pendientes por $V-d\mu=O(w_d(\mu))$, acotada por la primera línea de esa fórmula. El crudo con piso es el mismo para ambas cartas. En la referencia no se necesitan correctores.

En este compacto fijo la cola de la norma parabólica browniana es $\le C e^{-c u^{3/2}}$ al nivel $u\ge1$, uniformemente para $d$ grande, por el Teorema 1.3 y la Proposición 10.6 de DOV citados en §5. La condición superior de fallo implica que el máximo de $D'_{d,\mu}$ sobre el cuadrado fijo excede $c u_i$ si $T$ es suficientemente grande, porque $p_0$ allí es acotada y la razón de escalas está entre $1/2$ y dos. Para el lado inferior se prueba el valor puntual. Por [29, (4)] con margen $c u_i/2$ y su versión inferior, el costo por ensayo es
$$
               C e^{-c' u_i^{3/2}}+C_p e_d/u_i .
$$
Se suman las cajas como en §5. El primer término da el exponencial de (R1) y el segundo, por factor, cuesta a lo sumo $C_{\bar b,p}e_d\tau_i^{-1}\le C_{\bar b,p}e_t\kappa$. Ésta es (R1).

Combinando (R1) con la cota polinómica de (7), para $0<\alpha<1$ y cualquier $N>0$ se obtiene para la suma de los segundos términos de (7) hasta $W$
$$
 C_{\alpha,N,\bar b,p}\, e B_1\tau^{(1-2p)/3}
         \big[e^{-c'T_0^3}+(e_t\kappa)^\alpha T_0^{-N}\big].     \tag{R2}
$$
Basta acotar el mínimo de $e_t\kappa$ y $C_q T^{-(2-\rho_0)q}$ por su media geométrica con pesos $\alpha,1-\alpha$ y tomar $(1-\alpha)(2-\rho_0)q>p+N+1$. El primer término de (7) se conserva. En particular (R2) admite cocientes polilogarítmicos en $\ell$ con $T_0$ suficientemente grande respecto de $\log(\kappa+2)$ si las constantes de ensayo están controladas. Para cocientes polinómicos la potencia externa de $\tau^{-1}$ puede seguir siendo restrictiva. Esta variante no afirma pequeñez uniforme en todo (1) tras dividir por $e$.
