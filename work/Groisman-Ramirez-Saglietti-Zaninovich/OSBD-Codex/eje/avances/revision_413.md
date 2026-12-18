# Revisión independiente de [413] · Pagos en las dos puntas

**15 de diciembre de 2026. Dictamen favorable** para [413](413_pagos_en_las_dos_puntas_en_ventanas_crecientes.md) `09367d425d0071a3a9616258f1019f9e33213bda35d03f818d6c4dff34b14211`. Verifiqué (3), ambas inclusiones de §4 y la especialización a los datos de [362, §1]. No encuentro una laguna matemática. Verifiqué la precisión de §4 respecto de la versión `8c8af8ee77a9754b`. Los déficits de los candidatos discretos se miden en las unidades de (5), es decir dividiendo la diferencia de premios físicos por $a_T$.

**Entradas y versiones.** Prefijos SHA-256 de las fuentes locales.

- [360, (1)–(2)](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) `b4cedc222cc6b988`, con la identificación de [376, §4](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) `89ecd94953beeeac`, [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) `d9cb2f87a2dffe77` y [362, §1](362_entradas_simultaneas_en_la_semirrecta_hasta_el_eje.md) `48047a72342c59ec`.
- [381, (1)–(2)](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a`, [383, (1)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) `e0e5a99d5e110c98`, [399, (1)–(2)](399_potencia_uniforme_en_ventanas_crecientes_del_campo.md) `5a017b3b4496a842` y [406, (2)](406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) `677500df061e9c43`.

Uso el acoplamiento de [399] para cada $J$ fijo, en la ley ordinaria bilateral y las escalas exactas. Aumentar $a_3$ está permitido en su construcción de §2. Se toma ese mismo exponente al comparar con [399, (2)]. Sólo se usa de [406] la cota propia del paisaje, que por [383] no tiene restricción de dirección. La uniformidad en $c,\theta$ es exterior para esos parámetros deterministas.

## 1. Traslación y descuento

Se tiene $T=M^2K$, $a_T=M\alpha B$, $w_T=\omega B^2$, con $\alpha,\omega$ e inversas acotadas uniformemente. Para $m=m(u)$ y $l=m(v)$ la fila que da $x+m/w_T$ es exactamente $i+m$ incluso si $m<0$ o si el argumento del piso es entero. El centro variable lleva $+r[(j+l)-(i+m)]$. Por tanto al usar el centro de las filas nominales hace falta sumar $r(l-m)$ al premio. Esto verifica (5) sin redondear en el pago, para ambos signos de $r$.

En [361] pongo $F=2R$, horizonte reducido $FK$, escala $B'=F^{1/3}B$, traslación de filas $i_0=\lfloor\theta-RK\rfloor$ y tiempos $a=K(s+R)$, $b=K(t+R)$. Denotando por $x',y'$ las coordenadas de esa nota,
$$
 y'=\frac{\omega(y+v)+O(B^{-2})}{F^{2/3}},
 \qquad
 y'-x'=\frac{\omega(y-x+v-u)+O(B^{-2})}{F^{2/3}}.
$$
Las cotas del error de fila son absolutas para todo desplazamiento. La fase residual es menor que una unidad. Cuando $D\ge X/2$ y el pago es finito, $|v-u|\ge\delta_0D$ y $2R/D\to0$ uniformemente. Así $|y'-x'|\ge c_*D/F^{2/3}$, para $X$ grande según $\delta_0,c_0$.

La duración regularizada es $(1/K+t-s)/F\le2$. La conversión de altura multiplica por $F^{1/3}/\alpha$. El peso final queda dominado por $C R^{1/3}D^{1/20}$ pues $1+|y'|\le C D$. El descuento multiplicado por ese factor de conversión domina
$$
 c_*'\min\left(F^{1/3}D^2/F^{4/3},
                   F^{1/3}F^{1/3}BD/F^{2/3}\right)
 \ge d\min(D^2/R,BD).
$$
Se usan las cotas simultáneas en todas las filas y épocas del marco trasladado fijo de [361]. Los candidatos sin acceso, incluidos los de orden de filas imposible, satisfacen la cota del crudo.

Para transferir al paisaje se pueden tomar fase cero y una única dirección fija en [360, (2)]. Para $X,R$ fijos grandes y $N$ fijo, la imagen de las consultas al restringir $X/2\le D\le N$ y $|u-v|\ge\delta_0D$ es compacta con tiempos separados. Se evalúa la semilla auxiliar directamente en $x+u,y+v$, lo cual conserva el error $O(1)$ en filas. En el horizonte auxiliar $(K')^{1/3}\ge N$ la parte cuadrática es la menor. La cota de [361] conserva sus constantes y momentos al variar $K',X,N$. El funcional del campo que toma parte positiva, divide por $R^{1/3}D^{1/20}$ y maximiza en ese compacto de parámetros es continuo en norma uniforme en campos finitos. Por [360] su versión truncada a altura fija converge en probabilidad en el acoplamiento, incluyendo la excepción de no acceso con probabilidad tendiente a cero. Alternativamente basta aplicar el argumento a cada sublista finita de un denso y agotar el compacto por continuidad del paisaje. Por truncamiento de las potencias y monotonía en $N$ se obtiene el segundo control de (4). Es una afirmación marginal sobre el paisaje y se usa junto al primer control en el acoplamiento de [399] tomando su máximo. No se acoplaron simultáneamente los horizontes auxiliares con los relojes del problema.

## 2. Recorte, piso y momentos excepcionales

Para $D\ge X/2$ resulta $\min(D^2/R,BD)\ge X^{3/4}D/2$ porque $B\ge X$ y $R=X^{1/4}$. El pago está acotado por $(2+\sqrt X)D$, absorbido por $dX^{3/4}D/4$ para $X$ grande. Queda el techo
$$
 Z X^{1/12}D^{1/20}-(d/4)X^{3/4}D.
$$
Con $Z\le X$ la derivada del primer término vale a lo sumo $C X^{1+1/12-19/20}=C X^{2/15}$, por debajo de la pendiente del descuento. El techo en el borde cuesta a lo sumo $C X^{17/15}-c_*X^{7/4}$. Sin restricción sobre $Z$, maximizar $aD^{1/20}-bD$ da una cota $C a^{20/19}b^{-1/19}$, aquí $C Z^{20/19}X^{11/228}\le C(1+Z^2)X$. Esto da finitud superior incluso en la excepción del recorte.

Si $P_0(z)=[r(j-i)-T(t-s)v(r)]/a_T$ es la opción de piso, se tiene
$$
 A_f^+=\max(P_0,A_f),\quad P_0\le A^+(z)\le A_f^+(z),
 \qquad \mathcal L(z)\le\mathcal T_f(z).
$$
Las dos referencias inferiores se deben al pago nulo en $(0,0)$. La desigualdad para $P_0$ es unilateral y basta. Intentar acotar su módulo en lugar de su parte positiva introduciría el tamaño del centro. Con acceso en cero el premio de semilla es no negativo, por lo que el piso final es redundante aunque algún candidato con pago negativo tenga premio negativo.

Para $Y=R,X$, [406, (2)] y la norma de $D'_X$ de [399, (1)] implican
$$
 \left\|\sup_{\mathcal W(Y)}(|A^+|+|\mathcal L|)\right\|_p
 \le C_pY^6+C_{p,J}(1+(2Y)^{1/3})\le C'_{p,J}Y^6 .
$$
Para $Y=R$ se obtiene $O(X^{3/2})$. La excepción del umbral $X^{13/8}$ cuesta $C_q X^{-q/8}$ con $q$ arbitrario, suficiente para toda potencia inversa de $n$. También se paga así $Z>X$. En el acierto, $7/4>13/8$ asegura una brecha estrictamente mayor que uno frente a todo candidato exterior. Se recorta el discreto con piso y el continuo, y el crudo en presencia de acceso en cero.

En todo el espacio de probabilidad los candidatos crudos interiores están mayorados por $\sup_{\mathcal W(X)}|A^+|+C X^{3/2}$ aun si son inviables. El paisaje admite el mismo cálculo con su supremo. Junto al techo exterior y las referencias anteriores se obtiene la norma $\le C_{p,J}X^6$ del supremo de ambos módulos con piso en el discreto. Sobre fallos del recorte o acceso de probabilidad $O_N(n^{-N})$, el costo en norma $p$ es $\le C_{p,J,N}X^6 n^{-N/(2p)}$ usando el momento de orden $2p$. Basta elegir $N$ después de $p$. Esta parte necesita el piso, pues en ausencia de acceso el crudo podría valer $-\infty$.

## 3. Comparación de todos los candidatos interiores y tasas

Cuando $D\le X/2$, las dos parejas de argumentos tienen abscisas de módulo $\le R+X/2\le X$ y los mismos tiempos, con $t-s\ge1/R\ge1/X$. Las dos abscisas respectivas difieren en menos de $1/w_T$. En esta ventana completa la falta de acceso cuesta $\le C\exp(-d_3 M^2K/X)$ por [399, §1]. Esta cantidad es $O_N(n^{-N})$ para cualquier $N$ fijo uniformemente en la dirección. El acierto permite usar la semilla con piso en (5) antes de añadir $f$ y después retirar el piso final por el candidato en cero.

Para cada par de pago finito en ese rango, la diferencia de candidatos queda acotada por (6). No se mueve el punto en que se evalúa $f$. Para el módulo de ambas abscisas, [406, (2)] con $a=1/w_T$, desplazamiento temporal cero y $\epsilon=1/8$ da
$$
 C_p X^6 w_T^{-3/8}\le C'_p n^{6/1000} K^{-1/4}
 \le C'_p n^{6/1000-a_3(J+8)/4}\le C'_p n^{-2}.
$$
Para el umbral $n^{-3/10}$ basta por Markov un momento de orden $q>(J+6)/(2-3/10)$. Con la primera cota de [399, (1)] se obtiene el error $2n^{-3/10}$ y el fallo de (3). Incluye simultáneamente los crudos y los premios con piso.

En la estimación de momentos se conserva el divisor $1+(t-s)^{1/3}$ del primer término porque ninguna candidata cambia los tiempos. Se toma $D'_X$ en el suceso de recorte y acceso, sin restringir al éxito de la cota en probabilidad para $D_X$. Se suma la norma del módulo sin dividir y el costo de los fallos rápidos de §2. Resulta la potencia $\min(3/10,(J+6)/(3p))$. En compacto fijo el divisor está acotado y $n\ge K^{1/(a_3(J+8))}/2$ para $K$ grande. Con $J=0$ se recupera $\rho_p=\min(3/10,2/p)/(8a_3)$.

## 4. Pagos sin continuidad y casi máximos

Para el perfil de [362, §1] con fase cero, imponer $v=0$ y $u\ge0$ da por cada fila de entrada $i+m$ el pago físico
$$
 -rm+a_T\sup_{m\le w_Tu<m+1} f(u,0).
$$
La unión de esas celdas reproduce el supremo, sin suponer que se alcance el valor en cada una. Si $m>j-i$ se carece de acceso. La condición de separación es automática para una punta fija o desplazamientos de signos contrarios, incluida la igualdad cuando $\delta_0=1$. Para pagos conjuntos se requiere el soporte indicado en (1), incluso si se descomponen en una suma.

En el acierto conjunto sea $P$ el candidato de (5), $Q$ el continuo y $P_*,Q_*$ sus supremos. Ambos son finitos. Si $P_*-P\le h\le1$, el par es interior por el recorte, tiene pago finito y
$$
 Q_*-Q\le |Q_*-P_*|+(P_*-P)+|P-Q|\le h+2\eta .
$$
El intercambio de papeles se justifica porque también se recortaron los casi máximos continuos y hay acceso en toda la región interior. No hace falta volver a recortar a tolerancia $h+2\eta$. La comparación se refiere al mismo par de desplazamientos, sin una afirmación de unicidad ni de proximidad espacial de elecciones arbitrarias.

Los controles son simultáneos para las convenciones de inclusión de [399] y todos los pagos admisibles. Al usar pagos elegidos con el ambiente se mantiene el mismo pago en ambos lados y se admiten los mayorantes o supremos exteriores del enunciado. El paisaje común de una sucesión determinista se conserva por la construcción de [399, §5]. No se necesita un acoplamiento conjunto para el continuo de fases o direcciones.
