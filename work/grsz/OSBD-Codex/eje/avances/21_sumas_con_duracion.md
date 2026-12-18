# Dos sumas canónicas con su duración efectiva

**13 de diciembre de 2026.** Se amplifican [18, (1)] y [20, (8)]. El término de duración del conteo se conserva al transferir a extremos móviles. La suma de costos locales se separa en indicadores de omisión y una diferencia centrada que sólo se prueba contra el prefijo.

## 1. Enunciados

En las ventanas polinómicas de [08], con los dos límites laterales y canónica inferior de últimos cruces, escribimos
$$
 p(\lambda)=(1+\sqrt\lambda)^{-2},\quad D=\sqrt\lambda,\quad
 d(\lambda)=\kappa p'(\lambda),\quad
 B(u)=1+\sqrt{q_u},\qquad q_u=u/\ell,\quad s_u=\sqrt\ell\,u^{1/3}.
$$
Se usa la ley de filas independientes de Poisson de tasa uno. Para un intervalo $J$ de $u$ filas en la canónica de una caja de pendiente temporal $\lambda\asymp\ell$, sea $V_J$ su duración y $N_J$ la cuenta de omisiones. La altura de la caja madre puede ser de cualquier grado polinómico fijo. Sean
$$
 \begin{split}
 A(J;\lambda)&=N_J-p(\lambda)u-p'(\lambda)(V_J-\lambda u),\\
 Z(J;\lambda)&=\sum_{i\in J}
     (\widehat c_i^{\,r}-\kappa_D\mathbf1_{O_i}-\varphi_r(\lambda)).
 \end{split}
$$
En la segunda línea se usan las definiciones de [20, §3]. Se pide que $J$ ampliado en $r$ filas de cada lado permanezca en la caja madre para leer $Z$. Para $A$ se permiten también extremos en el borde de la madre.

Para todo $\epsilon>0$, con $\delta>0$ suficientemente pequeño según $\epsilon$ y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$, se tiene simultáneamente para $1\le u\le\ell^6$
$$
 |A(J;\lambda)|\le C_\epsilon\ell^\epsilon B(u),\qquad
 |Z(J;\lambda)|\le C_\epsilon\ell^\epsilon B(u).                   \tag{1}
$$
Las excepciones son de potencia arbitraria y la primera cota no depende de $r$. En particular, para $J$ con márgenes de lectura, sea
$$
 a_r(\lambda)=\kappa_D p(\lambda)+\varphi_r(\lambda).
$$
Entonces en el mismo sentido
$$
 \left|\sum_{i\in J}\widehat c_i^{\,r}
       -u a_r(\lambda)-d(\lambda)(V_J-\lambda u)\right|
       \le C_\epsilon'\ell^\epsilon B(u).                         \tag{2}
$$
Además, en la caja auxiliar de [15, (1)] con $M_0=\lceil\ell^{120}\rceil$, para toda fila con márgenes de proporción fija,
$$
 \left|\mathbb E\widehat c_i^{\,r}-a_r(\lambda)\right|\le\ell^{-30}.
                                                                    \tag{3}
$$
Se distinguirá la hipótesis sobre el tamaño de $J$ en (1)–(2) del cálculo de una media en (3).

## 2. Cambios de pendiente

Si $u\ge\Lambda^{12}$, por [08, (2)] simultáneamente
$|V_J-\lambda u|\le K\ell u^{2/3}$ con $K$ polilogarítmico ajustable. Se puede aumentar la potencia del mínimo de $u$ si fuera necesario. Para $u$ menor se acota $V_J$ por la duración de un intervalo ampliado a ese mínimo o la de toda la madre si es más corta. Esto da $V_J\le K\ell$ en ese caso. Además por [08, (5)] se tiene $N_J\le C_\alpha\ell^\alpha(1+q_u)$ para toda $\alpha>0$.

En los grupos de tamaño $u$ que crece como potencia se compararán dos pendientes $\lambda,\lambda'$ con $\Delta=|\lambda'-\lambda|/\ell\le K u^{-1/3}$ y una duración como la anterior. El cambio de $A$ sobre las mismas marcas y cortes es $\le K q_u u^{-2/3}$, pues $|p''|\le C/\ell^3$ y el término lineal se cancela. En detalle, para $x=V_J/u$, se compara $p(\lambda)+p'(\lambda)(x-\lambda)$ y la tangente en $\lambda'$ por sus dos restos contra $p(x)$. El cambio de $Z$ es, por [20, (2), (7)] y la cuenta anterior, a lo sumo
$$
 C_\alpha K\ell^{2\alpha}\big[1+q_u\ell^{-1/2}u^{-1/3}\big]
     \le C_\alpha'K\ell^{2\alpha} B(u),                            \tag{4}
$$
pues $q_u/s_u\le\sqrt{q_u}$ hasta $\ell^6$. También $q_u u^{-2/3}\le\sqrt{q_u}$ en este rango. Esta verificación usa la duración del mismo tramo de la canónica, no la de otra geodésica con los extremos redondeados.

## 3. Primera media recuperada bajo (1) anterior

Fijemos $\eta\in(0,\min(1/100,\epsilon/2))$, un paso $d_0\in(0,\eta/100)$ y $\delta<d_0/10$. Supongamos (1) simultánea hasta longitud $u_0$, con pérdida $C\ell^\eta$. Es suficiente pedir esa cota con un valor fijo de $\eta$ durante toda la inducción. Para $\ell^{1+d_0}\le u\le u_0$ tomamos una caja **determinista** de $M$ filas con $u\ge M/2$, tira $J$ de longitud $u$ y márgenes $\ge c_0M$, $c_0>0$ fijo. La media del módulo de $A$ vale $\le C_\alpha\ell^\alpha B(u)$ para todo $\alpha>0$ por [18, (1)] con $M\le2\ell^6$. Para el otro término se tiene
$$
 \mathbb E|Z(J;\lambda)|\le C'\ell^{3\eta/4} B(u).                 \tag{5}
$$

En efecto, numerando las filas de $J$ consecutivamente, sea $X_i$ el sumando de $Z$, $P_j$ su suma hasta $j$, cero antes de empezar. La cota de omisión de [08, §5], el tope polilogarítmico en [20] y (7) de esa nota dan
$$
 \sum_{i=1}^u\mathbb E(|X_i|+X_i^2)\le K q_u .
$$
En [20, (7)] se puede elegir el exponente tan pequeño que $|\varphi_r|\le C/\ell$. Para $a=\ell^{2\eta/3}B(u)$ y $\Phi(x)=\sqrt{a^2+x^2}$ usamos la misma descomposición de Taylor que en [13, §2]. El precio de segundo orden es $Kq_u/a$. Se acota el primer orden por la suma de los módulos de las esperanzas de $X_i$ multiplicado por
$$
 T_{i,k}=\Phi'(P_{i-k})-\Phi'(P_{i-2k}),
 \qquad k=1,2,4,\ldots,\quad k<u.
$$
Se recorta este factor a módulo $C\ell^\eta B(k)/a$ por la hipótesis simultánea sobre las sumas de hasta $k$ filas en la misma raíz y $\|\Phi''\|_\infty\le1/a$. La diferencia se paga en esperanza por los topes y la excepción arbitraria.

Si $k\ge\ell^{1+2\delta}$ se toma en [20, (8)] $m=\lfloor c_1 k\rfloor$ con $c_1>0$ suficientemente pequeño según $c_0$. Las filas requeridas llegan a lo sumo hasta $i-k+r$ en la numeración de la tira. Se satisfacen los requisitos de lectura incluso en los bordes de $J$, con $m\ge r\ell^{\delta/2}$. Se usa el test recortado dividido por su cota. El precio total a este $k$ es
$$
 C_\alpha\ell^{\eta+\alpha}\,(q_u/a)\, B(k)/s_k.
$$
Para los otros $k$ se usa la primera media de $|X_i|$ y $B(k)\le 2\ell^\delta$, con precio $\le C K\ell^{\eta+\delta}q_u/a$. Como $B(k)/s_k\le C$ hasta $\ell^6$, al sumar los términos y añadir $a$ y el precio de segundo orden se prueba (5), tomando $\alpha<d_0$. No se multiplicó el test por ningún indicador del evento de truncamiento global.
## 4. Transferencia y amplificación

En la situación de §3, para celdas de extremos de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}\big(|A(J;\lambda_0)|+|Z(J;\lambda_0)|\big)
       \le C''\ell^{4\eta/5} B(u),                                \tag{6}
$$
donde se leen en la canónica entre $x,y$ **todos** los tiempos que entran en $V_J$. Para que sea un puntaje local incluso en los recortes, se busca en la tira ampliada en $r$ filas la primera marca recogida después de cada corte de borde, en el sentido de las filas. Si falta alguna, se puede usar cero para $A$. En el evento simultáneo de [08, (2)] se encuentran ambas, pues en un tramo de $r$ filas sin marcas se podría completar una subfranja con duración cero. La excepción se paga en el supremo por los topes polinómicos de cuentas de filas omitidas, tiempos de la ventana y reglas truncadas. Se usa (TRm) como en [13, §2], con pérdida polilogarítmica y [07, (B3)]. Cada recorte conserva márgenes proporcionales mayores que $r$, $u\ge M'/2$ para la altura recortada $M'$, y la pendiente de cada vértice cumple la hipótesis de (4) con $\lambda_0$. Se aplican §3 y (4) con $\alpha$ pequeño. Cambiar el parámetro en el **mismo** vértice no requiere conocerse los cruces de otra caja.

Para el inicio de la inducción hasta $u\le\ell^{1+3d_0}$ se usan (SP), las duraciones de §2 y $|X_i|\le K\mathbf1_{O_i}+C/\ell$. Dan (1) con exponente $\eta$, eligiendo la potencia de (SP) menor que $\eta/4$. Desde $u_0\ge\lfloor\ell^{1+3d_0}\rfloor$ se trata $u_0<u\le \min(\ell^{d_0}u_0,\ell^6)$. Se divide la tira en $b_0=\lceil2\ell^{d_0}\rceil$ grupos equilibrados de alturas $u_i\asymp u/b_0$ con $\ell^{1+d_0}\le u_i\le u_0$. Los grupos de los extremos se pagan por la cota anterior al costo $O(\ell^\eta b_0^{-1/2} B(u))$ pues $B(u_i)\le C b_0^{-1/2}B(u)$ en este rango. Se usan las duraciones auténticas de la madre. La aditividad de $A$ resulta de que las duraciones se suman exactamente, incluso si uno de los extremos es físico.

En los grupos interiores se toma una ampliación de $\lfloor u_i/4\rfloor$ filas a cada lado para la caja de (6). Las lecturas están dentro de ella. Se redondea la entrada a la tira a la malla unitaria y la pendiente de la madre a paso $\ell^{-P-3}$ con $P$ un grado que domina todos los tamaños. El costo agregado de redondear la pendiente en los puntajes es despreciable frente a $B(u)$ por (2) y (7) de [20], las cotas de §2 y el paso de malla. En concreto se puede usar la cota polinómica del número de filas y $V_J\le K\ell u$ en la tira, y sumar las discrepancias de ambos términos. El residuo $\ell^{-100}$ de [20] se aplica a $u\le\ell^6$. Como en [13, §3], fijados los datos redondeados, se cubre la entrada de cada ampliación en un radio $K w_u$, y la salida en un radio $K w_{u_i}$ dada la entrada. Se necesitan $\le K b_0^{2/3}$ pares de celdas de (6). Todo esto es simultáneo por [08, (2)]. Se usa herencia de la canónica entre los cortes de la ampliación.

Se toma en cada ampliación el máximo de los supremos de (6), recortado en $C_1\ell^\eta B(u_i)$. Para los términos reales ese tope basta por la hipótesis en la caja madre a tamaño $u_i$ y el redondeo de pendiente. Por (6) la suma de las esperanzas es $\le C K b_0^{5/3}\ell^{4\eta/5}B(u)=o(\ell^\eta B(u))$. El tope común es $C'\ell^\eta b_0^{-1/2}B(u)$. En cada clase módulo tres las ampliaciones tienen filas disjuntas, y los máximos recortados son independientes con los datos redondeados fijos. El argumento exponencial de [13, §3] da fallo $\le\exp(-c b_0^{1/2})$ para el umbral $\ell^\eta B(u)/6$ por clase. Se toma la unión polinómica como allí y se agregan los fallos simultáneos previos. Esto prueba la hipótesis en la altura siguiente y por iteración finita prueba (1).

Para (2), sumar los dos controles con factor $\kappa_D$ en el primero da el término de duración con coeficiente $\kappa_D p'$. Cambiarlo a $d$ cuesta por [20, (2)] y §2
$$
 K\big(1+\ell^{-1/2} q_u u^{-1/3}\big)\le K B(u).
$$
Se ajusta la potencia de entrada en (1) para obtener (2) con la pérdida pedida.

## 5. La caja auxiliar de gran altura

En $M=M_0$ probamos primero que para cada fila de márgenes $\ge c_0 M$,
$$
 \left|\Pr(O_i)-p(\lambda)\right|\le \ell^{-33}.                 \tag{7}
$$
Para ello se necesita una cota más débil que (1) en una tira central **determinista** de longitud $\lceil M/2\rceil$. En [18] se detiene en el mayor $n_*\le M^{1/3}$ de la lista. Todas las comparaciones de §3 y §4 de esa nota valen pues $n_*\le M^{5/12}$, y se suma la serie completa de $g_p$. El costo de martingala y los costos de energía de la fibra inicial y por escala dan $K\sqrt q$ en primera media, $q=M/\lambda$. El precio del mal tubo de inicio es $\le C_\alpha\ell^\alpha K q\ell^2 M^{-5/3}$ y los cambios de indicador cuestan $\le C_\alpha\ell^\alpha K q M^{5/6-5/3}$ por [18, §5]. Queda $Kq/n_*$ y la corrección lineal de tamaño $K q M^{-1/3}$. Con $\alpha<1$ y el número logarítmico de términos esto da
$$
 \big|\mathbb E N_J/|J|-p\big|\le\ell^{-37}
$$
para la mitad central y $\ell$ grande. Este argumento no extrapola el enunciado de [18] de error $\sqrt q$ más allá de su rango.

Para trasladar la media se usa [12] para el indicador de omisión en la fila central de una banda de $9\lceil\ell\rceil$ filas. Se tiene (G) con $g=1/\ell$ por [08, (6)]. Tomando el test uno y un retardo igual a una fracción pequeña fija de $M_0$, todas las probabilidades de omisión de la mitad central y las de las filas de márgenes $c_0 M_0$ difieren de la misma media en
$$
 C_\alpha\ell^\alpha \ell^{-1}(\lceil\ell\rceil/M_0)^{1/3}.
$$
Esto prueba (7).

Para usar [20, (8)] por fila observamos que su **prueba**, además de la conclusión agregada, da la cota $C_\alpha\ell^\alpha/(\ell s_m)$ individualmente para $Y_i=1$. En efecto en [20, §2] cada término de la prueba de (3) ya es $\le C_\alpha\ell^\alpha/(\ell s_m)$ en cada fila con esos márgenes, y en [20, §3] cada discrepancia tiene la cota por fila allí indicada. Se toma $m$ una fracción pequeña de $M_0$, admisible en [20, (8)]. Por (7) y la acotación de $\kappa_D$, se deduce (3).

**Regularidad del centro parcial.** Para $\Delta=|\lambda-\lambda'|/\ell$ se tiene por [20, (2), (7)] y las dos derivadas de $p$
$$
 \ell\left|a_r(\lambda')-a_r(\lambda)
                -d(\lambda)(\lambda'-\lambda)\right|
 \le C_\alpha\ell^\alpha
           \left(\Delta^2+\ell^{-1/2}\Delta+\ell^{-10}\right).
                                                                    \tag{8}
$$
En efecto se usa la expansión de $\kappa p$ y se cobra la variación de $(\kappa_D-\kappa)p$ por la diferencia de cada factor por separado. El módulo restante de $\varphi_r$ ya tiene la ganancia $\ell^{-1/2}$. La potencia de precisión de [20] se fijó antes del horizonte en [12].
