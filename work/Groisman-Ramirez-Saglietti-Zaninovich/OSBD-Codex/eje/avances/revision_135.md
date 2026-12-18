# Revisión de [135] · Cambio de raíz a la escala del incremento

**13 de diciembre de 2026. Dictamen favorable a (1)–(4)** en [135](135_transferencia_a_la_escala_de_cada_incremento.md), prefijo SHA-256 8dc746dabf92a7c5. No encontré una laguna en la descomposición, la transferencia ni la identificación. La cancelación de [123, (1)] sólo se necesita para deducir (2). La conclusión (1) de [135] vale con los insumos previos sin suponer esa cancelación.

La uniformidad es de medias para intervalos **deterministas en filas**, con constantes comunes para el compacto de $\lambda/\ell$, los márgenes proporcionales, las constantes de comparabilidad de $M$ y los exponentes fijos. Los tiempos de los cortes interiores sí dependen de los relojes. Elegir $U$ o $U'$ después de observarlos excedería el alcance de la prueba. La conclusión uniforme de (2) requiere [123, (1)] uniforme en el mismo compacto. Una hipótesis en una sucesión determinista de pendientes se transfiere en esa sucesión. El argumento permite cualquier $\tau-\alpha>0$ fijo, sin uniformidad al hacerlo tender a cero.

## 1. Ley, escalas y telescopado

Usé [128, §§1 y 3](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) y el convenio de [117, §2](117_diferencias_mixtas_con_exigencias_previas.md). Cada raíz de $N=M,M_0$ filas tiene relojes independientes de Poisson de tasa uno, duración determinista $N\lambda$ y canónica inferior de últimos cruces. Se admiten los lados de cada marca. En la raíz, $D_U$ y $c_i$ imponen las visitas en la caja entera. La convención de cero en inviabilidad total es compatible en media con la de cero en fila vacía para el costo individual. La inviabilidad total cuesta a lo sumo $N e^{-\lambda}$ al reservar un intervalo sucesivo de longitud $\lambda$ por fila. Se pueden pagar por Cauchy–Schwarz todas las excepciones con el total de marcas de segundo momento polinómico y los topes, aun en $M_0=\lceil\ell^{120}\rceil$ y tras las sumas. Se fija el grado de ventana incluyendo el tiempo de orden $\ell^{121}$ y las ampliaciones, y se pide una potencia de excepción suficientemente grande. No se integra ningún costo infinito.

Se tiene
$$
 \ell^{1+\alpha}/2<R\le\ell^{1+\alpha},\qquad
 \ell^{1+\delta}\le r<2\ell^{1+\delta}.
$$
Para $\ell$ grande $r$ divide a $R$, $2r\le R$ y $r\in[\ell,\ell^2]$. Los bloques, sus mitades y todas las fronteras en filas se fijan de antemano. Cada raíz usa su misma canónica en todo el árbol. Su restricción entre sus cortes es libre y hereda el desempate, pues cualquier mejora de peso o de último cruce se podría sustituir en la raíz. En viabilidad, concatenar los dos óptimos de visitas en el corte común da
$$
 X_h=D^\pi(P_L)+D^\pi(P_R)-D^\pi(P)\ge0.
$$
Por otro lado, los pares de anclas admisibles para la misma fila crecen al aumentar el radio. Se conservan ambas marcas, se exige visitar la fila y se usa el mismo tope $K_*$, incluso a falta de candidato. Así $W_{i,h}\le0$. La suma de estos últimos términos en $h$ es $\widehat c_i^{\,R}-\widehat c_i^{\,r}$. Al restar de la suma de las hojas tanto la suma de los $X_h$ como esta última diferencia por fila se obtiene exactamente el signo de (3).

Comprobé cuándo desaparecen las convenciones excepcionales. Por [112, (2)](112_dispersion_en_todas_las_cadenas_casi_optimas.md), en su afirmación sobre omisiones con carrera de una fila, hay $\le K(1+q_h)$ omisiones de la canónica en cualquier tramo de $h$ filas. En particular ninguna ventana de lectura de $h\ge r$ filas carece de marcas recogidas. Los cortes verdaderos se siguen tomando en el lado anterior de la primera marca recogida en filas posteriores. La marca de entrada queda disponible para el bloque y la que define la salida queda fuera. La cuenta de omisiones no requiere cambiar esos cruces.

Para cada bloque de altura $u$ del árbol, [08, (2)](08_geometria_minima.md) da pendiente efectiva $\mu$ con $|\mu-\lambda|/\ell\le K u^{-1/3}$. Por [06, (3)](06_puntaje_y_campo.md) para visitas completas simultáneamente y $|v_2'|\le C/\ell^2$,
$$
 |D^\pi(P)-u v_2(\lambda)|
 \le C_\xi\ell^\xi(1+\sqrt{q_u}+q_u\ell^{-5/6})+K q_u u^{-1/3}
 \le C'_\xi K\ell^\xi(1+\sqrt{q_u}).
$$
En efecto $u\le\ell^{3/2}$ y las razones de los dos últimos errores a $\sqrt{q_u}$, sin pérdidas, son $\sqrt{q_u}\ell^{-5/6}$ y $u^{1/6}/\sqrt\ell$. La misma estimación garantiza viabilidad en el acierto. Los centros aditivos se cancelan en $X_h$ y $\xi<\delta/2$ basta para su tope. Para $F_r,F_R$ se usa además $u v_2(\lambda)=O(q_u)$ y $\sum_{i\in P}\widehat c_i^{\,u}\le K K_*(1+q_u)$, con $q_u\ge1$. Queda (3) en ambas raíces con error integrado de potencia arbitraria. Las estimaciones de precisión se usaron sólo a alturas de los bloques.

## 2. Verificación de las tres medias móviles

Se necesita [12, (G)](12_reinsercion.md) en las solas $9h$ filas, con $h=r$ en las hojas. Las reglas de [10, §3](10_cortes_canonicos.md), [15, §2](15_centro_canonicidad.md) y [20, §3](20_pisos_y_costos.md) leen a lo sumo las $3h$ filas centrales. Para $W_{i,h}$ se puede poner $i$ en la fila central redondeada siempre hacia abajo y caben las $2h+1$ filas de lectura. Los injertos entre anclas quedan también entre sus tiempos. Para los otros dos puntajes, la marca que fija cada cruce se busca en el radio de lectura, incluso al atravesar varias filas sin marca. Si falta, se asigna cero al puntaje entero. Si se leen los cruces y falla la viabilidad se satura $F_r$ por arriba o se pone cero en $X_h$. En una banda de duración nula se usa el cero de [12], situación excepcional en las raíces. Las palabras finitas en compactos y los dos lados en cada salto dan la medibilidad conjunta y la de los supremos. Las reglas son invariantes por traslación temporal y no usan $\lambda$. Sus topes son polinómicos.

* Para $F_r$, [10, (11)] da $g_r=q_r\ell^{-5/6}$. El redondeo permite elegir un margen de exponente $c<\delta$ en toda su prueba. Los vértices de recorte tienen altura $\asymp r$, entre $\ell^{1+c}$ y $\ell^2$ para $\ell$ grande, y dejan más de $2r$ de margen. El uso de [02, §5](02_induccion_cajas.md) para el bloque interior se hace tras disponer de (U) para todos los intervalos, como en [10, (9)]. No se pide la hipótesis de media (I) a una tira menor que media caja. El tope $\ell^\delta q_r$ puede quedar fijo al pedir cualquier pérdida de potencia en (G).
* Para $W_{i,h}$, ambos radios son $\ge\ell$ y la lista de [20, §3] incluye todos los tamaños requeridos. En cada vértice de recorte la fila dista más de $2h$ de ambas puntas y tiene márgenes proporcionales. Aplicando [20, (6)] dos veces contra el mismo costo individual de ese vértice se obtiene $K(\ell s_h)^{-1}$, pues $s_{h/2}=2^{-1/3}s_h$. La transferencia al módulo da $g_h=1/(\ell s_h)$.
* Para $X_h$ se usa únicamente la regla local de [15]. Su proposición con tamaño superior $\ge\ell^{5/2}$ no se requiere. En la banda y todos los vértices de los recortes se aplica [14, (7)](14_separacion_visitas.md) con $H_*=h$, padre de altura $h$, hijos iguales, todas las visitas, $\beta=1$, $0<c_4<\delta$ y $0<\zeta<1/20$. La madre determinista puede superar $H_*$. El puntaje con tope está dominado por el incremento no recortado con la misma convención de viabilidad.

Para este último paso verifiqué (H), (B), (V) de [14]. En $u\in[\ell,h]$ se puede tomar $v_*=v_2$, $\omega=0$, $B_u=\ell^\xi(1+\sqrt{q_u})$ con $\xi>0$ arbitrariamente pequeño. (H) sigue de [06, (3)] y [10, (1)] para intervalos usando pérdida menor que $\xi$. Hasta $4\ell$ basta $D_I\le D_{\rm total}\le C_\eta\ell^\eta$. El módulo es el de $v_2$. En (B) se tienen $q_u(u^{-1/3}+\ell^{-3/2})\lesssim\sqrt{q_u}$ y
$$
 \frac{B_u}{s_u}=\ell^\xi\left(\frac1{s_u}+\frac{u^{1/6}}{\ell}\right)
        \lesssim \ell^{-3/4+\xi}.
$$
Por tanto puede elegirse $\chi=1/2$ para $\xi$ pequeño. Como $q_u/s_u=u^{2/3}\ell^{-3/2}$, la suma diádica de $B_u^2/s_u$ desde tamaños comparables con $\ell$ hasta $h$ es $\lesssim\ell^{2\xi}q_h/s_h$. Además $\ell^{-1+\zeta}\le q_\ell/s_\ell=\ell^{-5/6}\le q_h/s_h$. Esto da la primera media a extremos fijos con cualquier pérdida.

Para pasar a las celdas, en la recursión de [02, §2] se puede recortar de a $\lfloor3h/(8\lceil\Lambda\rceil)\rfloor$ filas, hasta $\lceil\Lambda\rceil$ pasos. Se preserva todo el soporte y la pendiente en los vértices sigue en el compacto ampliado. En caso de encuentros con los flancos, el orden y la herencia conservan la canónica entre encuentros en una esquina, incluidas las marcas que definen los tres tiempos de $X_h$. Así se conserva también el cálculo de visitas con esos tiempos. En fallo de un borde, se amplía su salida a la ventana determinista por duración y se retira la condición global antes de usar independencia de las filas restantes. Como en [08, §5, (6)], [07, (B3)](07_tres_brazos.md) da para la subdivisión de parámetro $\delta_0=\Lambda^{-B}$ el factor $K \delta_0^{9/8}$ por pieza. Se unen $K/\delta_0$ piezas de un solo extremo. La potencia de $K$ es independiente de $B$, de modo que se puede contraer por $\Lambda^{-2}$, suficiente para absorber el tope polinómico final. Las pérdidas de los vértices son polilogarítmicas. Resulta (G) con $g_h=q_h/s_h$. Todas las pérdidas pueden escogerse de una vez para el rango de alturas indicado.

## 3. Comparación y suma de los errores

Sea $c_*=\min(c_0,1/5)$, con $c_0M$ el margen en la primera raíz. Cada banda centrada en un bloque o una fila deja en la raíz de altura $N$ márgenes $\ge c_*N-5R-1\ge c_*N/2$ para $\ell$ grande. Para $m_N=\lfloor c'N\rfloor$, $0<c'<c_*/8$, se tiene $m_N\le f/2$ si la banda empieza tras $f$ filas. Además $m_N\ge h\ell^{\gamma'}$ para cualquier $0<\gamma'<\tau-\alpha$ fijo. Los precios de §2 están entre potencias fijas. Se aplica [12, (2)] con test uno usando la misma pendiente, el mismo horizonte auxiliar y los mismos parámetros de ventana y regla en cada par. La media auxiliar se cancela sólo entre los dos términos homólogos. El costo es
$$
 C_\nu\ell^\nu g\,s_h(s_{m_M}^{-1}+s_{m_{M_0}}^{-1})
       \le C'_\nu\ell^\nu g\,s_h/s_M .
$$
No se requiere independencia de los puntajes solapados ni un acoplamiento de las dos raíces.

Hay $R/h$ incrementos de corte y exactamente $R$ diferencias de radio en cada nivel. Multiplicando por sus precios se obtiene $q_R/s_M$ por cada familia antes de pérdidas. Las $R/r$ hojas dan en conjunto
$$
 \frac{q_R}{s_M}\ell^{-5/6}s_r
       =\frac{q_R}{s_M}(r/\ell)^{1/3}
       \le 2^{1/3}\ell^{\delta/3}\frac{q_R}{s_M}.
$$
La suma tiene $O(\log\ell)$ niveles. Elegir $\delta<\epsilon/10$ como en [135] y después $\nu<\epsilon/3$ absorbe ambos factores. Esto prueba (4) por (3). En particular el radio $R$ del residuo no se cobra a todas las hojas.

## 4. Regreso a los costos originales y al centro físico

En [128, (1)] se puede tomar $H=R$, $c<\tau$, $0<c_1<\tau-\alpha$, $0<c_2<\alpha$. Los márgenes para [20, (6)] superan $2R$ en ambas raíces. Se obtiene
$$
 |\mathbb E_M F_R(U)-\Delta_M(U)|
 \le \mathbb E_M|D^\pi(U)-D_U|
      +\sum_{i\in U}\mathbb E_M|\widehat c_i^{\,R}-c_i|
      +O_A(\ell^{-A})
 \le C_\epsilon\ell^\epsilon q_R/s_R.
$$
En $M_0$ se usa la cota **por fila de la prueba** de [20, (3)] con test uno, margen $1/5$ y $m=\lfloor M_0/100\rfloor$, que satisface $\ell\le m\le M_0/50$. El precio es $C_\nu\ell^\nu/(\ell s_m)$, de orden $\ell^{-41-1/2+\nu}$. La justificación individual figura en [21, §5](21_sumas_con_duracion.md). Dividir la cota agregada por el número de filas no sería válido. Por [21, (7)] y la acotación de $\kappa_D$, el error en $\mathbb E_{M_0}c_i-\kappa_D p(\lambda)$ es $\le\ell^{-30}$ para $\ell$ grande. Junto con (4) y $s_M\ge s_R$, esto da uniformemente en cada posición determinista admitida
$$
 \mathbb E_{M_0}D^\pi(U')
       =R\kappa_Dp(\lambda)+\Delta_M(U)
             +O_\epsilon(\ell^\epsilon q_R/s_R).
$$
El coeficiente de $\Delta_M(U)$ en esta igualdad es $+1$. No se presupone un signo para la diferencia de medias.

Para el último árbol de [123, §4](123_transferencia_de_la_diferencia_de_medias_a_la_forma.md), $R$ divide a $R_3=2^{\lfloor3\log_2\ell\rfloor}$ y todas las hojas del bloque central tienen el margen requerido en $M_0$. En [22, (8)](22_visitas_afines.md) se toma referencia $\lambda$, $H_*=R_3$, $Y=7/2$ y $c_1<\alpha$. Se usa el centro auxiliar de [115, (1), §2](115_arranque_directo_y_pendiente_de_apoyo.md), con el residuo $\ell^{-10}$ de (A). En particular el centro construido en la etapa $P=8/3$ permite todas las pérdidas. Los hijos son mitades y se exigen todas las visitas, de modo que los términos afines se cancelan por aditividad de las duraciones y alturas. El costo de los incrementos, después de dividir por $R_3$, queda acotado por
$$
 C_{\theta,\nu}\ell^{2\theta+\nu}
        \sum_{h=2R,4R,\dots,R_3}(\ell s_h)^{-1}
 \le C_\epsilon\ell^\epsilon/(\ell s_R)
$$
con $\theta$ admisible en [22] y $2\theta+\nu<\epsilon$. Esta parte del argumento admite también $\alpha=1/2$.

La pendiente $\mu$ de la caja de $R_3$ filas cumple $|\mu-\lambda|/\ell\le K R_3^{-1/3}$. Por [115, (2), §3] se tiene $|v(\mu)-v(\lambda)|\le K\ell^{-1}R_3^{-1/3}$ integrando el control de las pendientes de apoyo. [115, (6)] es simultánea en las subcajas elegidas y cuesta $C_\epsilon\ell^\epsilon(1+\sqrt{q_{R_3}})/R_3$ por fila. Ambos errores son $O_\epsilon(\ell^{-2+\epsilon})$, absorbidos porque $s_R\le\ell$. Esto acredita (1).

Finalmente $q_R/R=1/\ell$, $s_R\asymp\ell^{5/6+\alpha/3}$ y [03, (13)](03_puente_todas_las_escalas.md) con $D=\sqrt\lambda$ da $\kappa_Dp(\lambda)=v_2(\lambda)+O(\ell^{-2})$. La hipótesis de [123, (1)] para la elección de [128, §3] da así ambos módulos de [123, (2)] con $\gamma=\min(\rho,\alpha/3)\le1/6$. La estimación de (4) a precio $q_R/s_M$ corresponde al residuo localizado. Al identificarlo vuelven a intervenir la fijación de cortes y la localización individual a precio $q_R/s_R$, exactamente como señala [135, §4].
