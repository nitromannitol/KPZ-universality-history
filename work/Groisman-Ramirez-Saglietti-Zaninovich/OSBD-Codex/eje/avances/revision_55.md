# Revisión independiente del cierre en ley a alturas polinómicas

**13 de diciembre de 2026. Dictamen favorable a (1)–(5) de [55](55_comparacion_en_ley.md)**, versión SHA-256 f17bab3835c13d276479c0fa929e7626f9572d25132fb9a2e8c8809dba3bf23d. Reconstruí la inducción en altura, incluidas las dependencias de las constantes y los pasos de límite entre subdivisiones. No encontré una implicación inválida en el ensamblado. En §7 demuestro además que los centros por medias conservan las cuatro pruebas con una ganancia de potencia en todo el rango, aplicando el resultado ya cerrado con un exponente de altura mayor.

El modelo es el de visitas obligatorias en filas de Poisson independientes de tasa uno, con puntas cerradas. La comparación es con filas brownianas independientes de varianza y deriva uno. Uso los lemas anteriores con las hipótesis que especifico abajo, incluyendo la aproximación browniana de [28, (1)] y la entrada sobre la hoja de Airy usada en [43, §5] y [44, §4]. Este dictamen revisa la composición de esos resultados. La ley puntual resultante se refiere a las visitas y la identificación de perfiles se hace de a uno.

## 1. Parámetros y dominio de las pruebas

Para cada $\nu\ge1$ fijo se verifican simultáneamente, con las elecciones de [55, §2],
$$
 \ell^{-1/500}\le e_d\le\ell^{-3/2000},\qquad
 e_dR_e^2\le\ell^{-13/10000},\qquad
 e_dR_c^p\ge\ell^{8/1000}.
$$
Además $R_e^3m_0^{-1/3}=o(1)$, $R_em_0^{-1/3}=o(r_0)$ con $r_0=\ell^{-1/1000}$ y $m_b/m_0\to\infty$. El margen de $J_j$ desde $J_d$ es $\ell r_0\log(d/j)$. Para $j\le3d/5$ absorbe tanto la extensión local de [45, §1] como los cambios de carta de sus §§3–5. Para $j$ apenas inferior a $d$ sólo se usa el anidamiento en la pendiente común.

Aquí $p=10^4$, $\sigma=\eta\le 5\cdot10^{-12}$, $\rho=\sigma/100$ y $\alpha=10^{-6}$ en [42]. Así $\rho<\min(\sigma/10,\alpha/6,10^{-5})$, $\alpha<1/(48p)$ y
$$
 h\ \ge\ \max\{100(p+1),10^4p,20(p+2)/\alpha,100(p+10)/\sigma\}.
$$
En particular $\lambda_h=(1-2p+(1-2\rho)h)/3>1$ en [48, (7)]. Tomar $H_*\ge2h+4$ cubre el traslado de [39, (8)], la saturación de [39, (9)] y el mínimo de exponentes de [41, (1) y §5]. En [34, (1)] el exponente de crecimiento se toma igual a $p$. Se fija el umbral de contacto $\delta$ para ese exponente en [33]–[36]. En la estimación por parejas de [35, §3] basta una cota absoluta de la deriva en una celda. Tras fijar los cocientes de los flancos se logra aumentando el parámetro de escala, pues la deriva en esas unidades es a lo sumo un polilogaritmo dividido por $N\epsilon$ en [41, §5]. Así se puede elegir $\delta$ antes que los bloques de borde.

Una ventana en [39, §1] se traslada en ambas coordenadas a la vez. En los productos de [48, (1)] se tiene $8W\kappa^{2/3}\le R_e$ porque $1/20000+2/(3\cdot60000)<1/10000$. Las franjas en coordenadas propias siempre tienen duración positiva en esas ventanas. Las desigualdades sobre esperanzas valen uniformemente en datos deterministas. No se toma el supremo sobre los perfiles dentro de una esperanza de diferencias de dos ambientes. En (S) cada término con dos copias se evalúa con copias independientes de la misma ley.

## 2. Qué se necesita antes de elegir el centro de altura $m$

La hipótesis inductiva contiene las cuatro pruebas de [39, §1] hasta $R_e$ y la consistencia de centros en todas las alturas menores, en sus dominios completos. En la base de [44, §§3–5] el centro es exactamente la tangente. En (B) la cota de acoplamiento en media es $O(\ell^{-1/8})$. Para las pruebas fuertes, si $D<\ell^{1/(100(h+1))}$ basta esa misma cota, pues el exponente adverso del lado derecho es a lo sumo $1/500+1/100<1/8$. Por encima de ese nivel se puede pagar el fallo con una potencia arbitraria de $\ell^{-1}$. La [variante de la revisión de 44, §§6–7](revision_44.md) y su [verificación en la revisión de 47, §§4–6](revision_47.md) dan una vía que prescinde de las cotas probabilísticas de [08] y [25]. Para la bisección corta de [46, §3] se usa directamente (R6) de esa variante con la transferencia por filas.

Por [43, (12)] desde $m_0$ se tiene en las alturas anteriores
$$
 \frac{|A_j-a|}{\sqrt\ell}+\sqrt\ell\,|B_j-b|
 \le C A_0 C_* e_{m_0} m_0^{-1/3}=o(\ell^{-1/200}).
$$
Esto vale para el centro provisional de [45, (1)] a la pendiente actual. Un cambio de norma $\le A e_m$ en unidades de $m$ añade a la izquierda $O(A e_m m^{-1/3})$, con $A$ fijo. Conserva [44, (7)] y cuesta $O(A e_m R_e)=o(1)$ en todo el cuadrado de trabajo. En particular queda cubierta la modificación de [54, §2] aun si $A$ depende de la subdivisión elegida. Para $m$ impar se compara con $\lfloor m/2\rfloor$ mediante [43, (12)], que admite esa razón de alturas.

Hay una cuestión de cuantificadores en los momentos. Para producir un orden fijo se puede rehacer [45, §§2–4] **en todas las alturas hasta $m$**. Se fija la potencia $P$ que absorbe las cajas de la amplificación mediante $1.10^{-P}$ y luego el nivel inicial que absorbe los términos con dos piezas grandes. La transferencia por (B) a niveles acotados sólo interviene en alturas menores. En la expansión de la ventana de [45, §5] ambas cartas se comparan usando el centro de la semialtura. Los datos del padre quedan así fuera de la hipótesis sobre momentos. [46, §§3–5] usa esos momentos para bisecciones en parejas deterministas y sumas sobre mallas. La versión simultánea para dos filas interiores de [46, (4)] usa las mallas ampliadas de su §5. Para los acoplamientos se conservan restricciones en tubos deterministas antes de observar los ambientes.

Por tanto los órdenes altos de [45]–[46] se pueden pedir sin una cadena de solicitudes de órdenes crecientes al retroceder por las alturas. Las constantes de estas cotas de una ley son independientes del tope previo $A_0 C_*$ una vez que se ha ajustado el umbral de $\ell$. La tensión de [47, (1)] sigue la misma dirección de dependencia. Para [47, (2)] se requiere además (B) en la propia franja, condición que en [52, §3] se exige sólo al flanco de altura estrictamente menor que $m$.

## 3. Fijación de $A_0,C_*,R_0$ mediante pasos condicionales

El orden para **elegir** constantes difiere del orden para **aplicar** las implicaciones en $m$. Revisé las tres dependencias posibles en sentido inverso.

**Centros en altura.** En [50, (2)] se trabaja para toda descomposición admisible $t=i+j\le m$, $t>m_b$, a pendiente fija de $J_m$. Los dos factores se ensayan en sus centros propios. En $[-32,32]$ basta (B) de las piezas con diámetros propios acotados por una constante, puesto que las fracciones pertenecen a $[1/5,4/5]$. Hasta $W$ se suman [48, (7)–(8)] con $B_1=1$, $B_2=C_*$ y $e=e_t$, incluida la inclinación de módulo a lo sumo uno. Por §2 el resultado es $C C_*e_t$ con $C$ independiente de $A_0,C_*$. La reunión de pesos crudos se comprueba separadamente con el centro común de $\lfloor t/2\rfloor$ por [48, §2] y viabilidad simultánea. En particular no se usa aditividad del piso ni la proximidad de los candidatos de $t=m$.

Para las pendientes de corrección $V_j=B_j-b$ el argumento efectivo es $q=w_t(V_i-V_j)/s_t=O(A_0 C_*e_t)$. Por [50, (2)–(3)] la respuesta media de las piezas en sus propios centros, a inclinación fija $v$, menos su valor en cero, es $\tau(1-\tau)v^2/4+o(1)$ con $\tau=i/t$. El paso a la recta usa los momentos en anillos y la estacionariedad con la parábola retirada de [43, §5]. La convergencia es uniforme por extracción de subsucesiones de $\tau$. Para $|q|\le v$ las secantes desde cero quedan entre las de $-v$ y $v$. Dividir la respuesta en $q$ por $e_t$, tomar límite superior y después $v\downarrow0$ da cero para cada tope $A_0 C_*$ fijo. Por eso el costo se puede hacer $\le e_t$ aumentando $\ell$, sin introducir ese tope en la constante del lado derecho de [50, (5)].

Con las medias en $(0,0),(0,1)$, conocidas por inducción para $t<m$ y pedidas como entrada para $m$, [43, §4] da las dos aditividades aproximadas para $t(A_t-a)$ y $tV_t$. El error es cero en la base. Para cada altura superior $d\le m$ se reaplica la cuenta entera de [43, §3] con los errores de [50, (5)] hasta $d$. La condición $d\ge12m_0$ rige fuera de la base. Esta repetición recupera [43, (11)] con una constante $C_2 C_*$ independiente de $A_0$ incluso en las alturas antiguas. Se suman luego los pasos de duplicación con razones $2^{\xi-2/3}$ y $2^{\xi-1/3}$, estrictamente menores que uno. Se obtiene [43, (12)] con $C_3 C_*$. Basta fijar $A_0$ para absorber ambas constantes. Si se quiere (11) para un par $i,j\in[d/2,d]$ en todo $J_i\cap J_j$, se aplica primero en $\max(i,j)$ y se reserva también un factor $2^{2/3}$ al cambiar las unidades a $d$.

**Pruebas fuertes.** [49, §1] pedirá el centro ya comparado y (B) en $m$ hasta $R_c$. En cada pieza de altura $j$ la variación afín en diámetro $r$ cuesta en norma $\le A_0 C_* e_j r=o(1)$. [39, (8)] se suma al precio inductivo y da [49, (1)] con dependencia lineal en $C_*$. Para $D'<8L$, donde $L$ es la norma del traslado, basta $3L$ porque $D'/r^{\rho_0}$ está acotado. En (S) los dos grupos se localizan con el margen de cada máximo interno y se acoplan los ambientes exteriores antes de condicionar. En [49, §4] el margen $4(1/10)^2-2\cdot10^{-4}$ excede $10^{-2}$. Al pasar a la pieza se obtiene el factor $\tau^{\lambda_h}$, también para la supresión en las copias independientes mediante [39, (6)].

Así para $X=D/R^\rho>\Lambda$ el costo dividido por $C_* e_m R^p(1+X)^{-h}$ tiene cota
$$
 C_4 k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}+o(1).
$$
Las constantes escritas son independientes de $C_*$. Se toma $q=3h+10$, luego $k$, luego $\Lambda$ para hacer cada uno de los dos primeros términos menor que $1/4$. En $X\le\Lambda$ basta (B) y $C_*\ge3(1+\Lambda)^h$. Para $R_c\le R\le R_e$ se usa [39, (9)] pues $R_e^{\rho_0}=o(e_mR_c^p)$ y $H_*/2\ge h$. En todo el rango el precio exigido sin $C_*$ es al menos $2^{-h}\ell^{-1/500-2h/10000}$, de modo que los errores de reunión de [48, §2] tienen orden suficiente incluso tras la división.

**Diámetros grandes.** [51, §1] necesita los centros comparados y las pruebas fuertes sólo a alturas menores. Su $k=\lceil R^{12}\rceil$ permite $\kappa=O(R^{12})\le\ell^{1/60000}$, con piezas de tamaño $d\gtrsim\ell^{1/20-12/10^6}\gg m_0$. Se reúnen los flancos en $W$ antes de reducir a $8R$. Los diámetros $O(R^9)$ están bajo $R_e$ y las bandas terminales de alturas $8d,\lceil d R^{3/4}\rceil$ están entre $m_0$ y la mitad del flanco largo para $R$ grande.

En [51, (9)] se fijan el perfil anterior al tramo terminal y el del otro lado. Las copias terminales son entonces independientes, pues el acoplamiento se hizo en intervalos deterministas sin condicionar en su acierto. [38, (1)] admite las subcajas de lado uno con separación $O(R^{1/200})=o(L^{1/3})$ a altura terminal $L$. El precio browniano es $O(R^{-7/100}(\log R)^C)$ y el de transferencia es $O(R^{-1000+50+1/5})$. Se puede imponer la cota $1/2$ uniformemente. El nivel aleatorio se elimina por comparación con el primer ensayo. La aplicación posterior de [42, (1)] condiciona en exteriores a la pieza variada. Incluso en los fallos se conserva el factor $e_m$ por (B) en esa pieza. La cota final de [51, §5] tiene potencias $21+3p/4=7521<p$ y $-88$, además del error absoluto arbitrario en $\ell$. Esto fija $R_0$ dependiendo sólo de los parámetros ya elegidos.

## 4. Entrada en el compacto sin presuponer las medias nuevas

Fijado $R_0$, se toman $\theta,n,\omega$ en ese orden y después $\ell$ grande. Las franjas de [54, §1] tienen alturas $u$ y $v_j=\omega u+O(1)$, mayores que $m_0$ uniformemente porque $m>m_b$. Se pueden incluir las listas finitas de duraciones de [36, §6] y las ventanas de inserción de [53, §3] bajo $R_e$. En particular $\epsilon=n^{-\eta}$ queda fija al crecer $\ell$.

En las celdas de longitud $L=\epsilon^{-2}$ la prueba de [34, (1)] cuesta $e_u\epsilon^{1-2p}l^p$ para duración entera $l$ con $lL\le R_e$. Para las demás se admiten leyes auxiliares idénticas antes del ajuste. La proximidad a la hoja en la lista finita resulta de (B) en $u$ y la referencia en compactos fijos. Los cambios en la celda y en la pieza obedecen $a=a_c/\epsilon$, $b=\epsilon b_c$, lo que da $|a|+|b|\le C e_u\epsilon^{-2p-1}$. El signo en [53, (2)] es negativo porque se suma el cambio al núcleo ya centrado. Es esencial trasladar también el sistema auxiliar al verificar las anulaciones. Sirve cualquier solución de [36, (10)] con sus cotas uniformes, fijada una vez para toda la subdivisión y antes de los perfiles. Si se desea una regla determinista se puede tomar el menor cero en el intervalo compacto de [36, §6] y el correspondiente traslado vertical único.

Para ese centro, [43, (12)] a alturas menores da las dos cotas de [54, (3)]. El factor $(d/u)^{1/3}e_u\le e_d$ para $d\le u$ evita una pérdida inversa en $\omega$. Para la reunión de toda la altura basta comparar con $\lfloor m/2\rfloor$ como en §2 de este dictamen. El factor que aquí puede crecer como $n^{2/3}\epsilon^{-2p-1}$ entra en el umbral de $\ell$. No se usa como constante inductiva.

Comprobé las tres contribuciones a [54, (7)].

* Para $r\ge n^{10\eta}$ se tiene $\lfloor\theta r\rfloor\ge\theta r/2$ tomando $n$ grande según $\theta$. Cada borde tiene fracción en $[\theta/4,2\theta]$. Al variar los separadores de izquierda a derecha, la derecha completa aún es real y se reúne en $W$. [52, (3)] con $b_0=2n$, $c_0=\theta/4$ cubre las proporciones con límites positivos, incluido el requisito de fracción mínima. Tras dividir por $e_m$ el costo es $\le C_{\theta,n}\omega^{1/4}$ en límite superior.
* Una vez libres los separadores, [29, (3), (6)] se aplica a tope fijo con distancias $O_{\theta,n,\omega,T}(e_m)$ y variaciones totales $o(1)$ después de cada separador. [48, (7)–(8)] permite pasar al tope $W$ como en [52, §2], enviando $T$ a infinito después de tomar el límite superior. En cada sustitución individual se reúnen los flancos libres en $W$. Para las interiores $N=r^{1/3}$ cumple $N^{-1/2}\le\epsilon\le N^{-\sigma}$ y ambos flancos tienen fracción $\ge\theta/4$. [53, (3)] usa el módulo después de promediar las dos caras. El factor $r^{-1}$ se cancela al sumar. La división por **$e_m$ incluso en los subproductos propios** deja la cota $C_\theta\log^{C_\theta}(2+n)n^{-\xi+(4p+3)\eta}$ por $e_u/e_m\le n^{-\xi}$.
* Para cada borde se usa [52, (3)] con dos factores y $c_0=1/2$. La constante de $C\theta^{1/4}$ es independiente de $\theta,n,\omega$ gracias a la reunión previa. El precio se multiplica por $e_{t'}+J(t')$ del borde de altura $t'$. Sustituir aquí la cota gruesa de $J$ introduciría una potencia creciente de $n$.

Con $X,Y$ de [54, §5], $X$ es finito por la comparación gruesa. La cota para $Y$ con $X$ finito se obtiene antes de absorber. Para $r<n^{10\eta}$ el cociente $J(t)/e_m$ está acotado por $C n^{-\xi+(2p+1+20/3)\eta}$, eventualmente menor que uno. Para los demás subproductos propios se usan sus dos medias y [54, (2)], de donde $X\le4+3Y$. Los dos exponentes de $n$ antes indicados son negativos. Tras elegir $\theta,n,\omega$ como en [54, §5] queda
$$
 Y\le1/8+(5+3Y)/100,\qquad Y\le35/194<1/4 .
$$
El producto entero participa en $Y$ y queda fuera de $X$. Esto recupera [54, (1)] con holgura, sin pedir un $J(m)$ previo.

## 5. Uniformidad y orden de aplicación

Para la altura nueva se aplica §2 y luego §4. Se eligen los candidatos en todo $J_m$. La prueba en $[-R_0,R_0]$ cubre por traslación los soportes de longitud $\le R_0$ y las medias en $(0,z)$ para $|z|\le1$. Las dos de $z=0,1$ bastan para [50, §4]. En [43, §2] se comparan cartas a duración fija con el mismo peso finito $K_m^f$ en ambas. Se recupera [43, (3)–(4)] en $J_m$ sin suponer regularidad de la elección de raíces. Recién entonces se aplica [51] y por último [49]. En particular el tamaño de $R_0$ se decidió sin usar [54] y la calibración de [54] funciona para cualquier $R_0$ fijo.

Si hubiera primeras alturas de falla al crecer $\ell$, se podría recorrer el argumento anterior a lo largo de esa sucesión. Toda fracción fija necesaria en [52]–[54] tiene límite positivo o se extrae por subsucesión, con un número fijo de piezas. Los supremos sobre perfiles y umbrales se pueden ensayar con datos deterministas a distancia $o(e_m)$ del supremo. La parte con cantidad de piezas creciente en [51] dispone de las cotas cuantitativas de §3. Así las conclusiones rigen simultáneamente para todos los índices al final de la sucesión, en contradicción con la falla. Ningún paso requiere una unión probabilística sobre las pendientes ni una nueva potencia de momentos por altura. Una vez cerradas las partes 1 y 2 del teorema, [45, (2)], [46, (1), (4)] y [47, (1)–(2)] dan la parte 3 para cada orden fijado, incluido uno mayor que los utilizados en la inducción.

## 6. Centro por medias y límite puntual

Sea $V_z=d\lambda+w_d z$ y pongamos
$$
 \mathfrak r_z=M_d(V_z)-d(A_d-a)-w_d z(B_d-b),\qquad z=0,1 .
$$
A cada fila se le puede asignar un subintervalo consecutivo de longitud $\lambda$ dentro de $[0,V_z]$. El costo de inviabilidad es $\le d e^{-\lambda}$. El cambio de $K_d^f$ a $K_d^0$ añade exactamente $\ell^{10+4\nu}$ en inviabilidad y cero en los demás casos. Por la prueba de media en (1),
$$
 |\mathfrak r_z|\le e_ds_d+\ell^{10+4\nu}d e^{-\lambda},\qquad
 d(\bar A_d-A_d)=\mathfrak r_0,\qquad w_d(\bar B_d-B_d)=\mathfrak r_1-\mathfrak r_0.
$$
Se obtiene (4) con factor $3+o(1)$. Al bajar de las unidades de $j$ a las de $i\le j$, las dos componentes se multiplican por $(i/j)^{2/3}$ y $(i/j)^{1/3}$. Ambas absorben $e_j/e_i=(j/i)^\xi$. Esto conserva (2). Para [43, (2)] a $|z|\le1$ la misma prueba vale con coste de inviabilidad $\le d e^{-\lambda/2}$ y se puede repetir [43, §2] para (3)–(4).

Las cantidades de [55, (3)] son deterministas e incluso analíticas en $\lambda>0$ para $d$ fijo. En efecto, dado que hay $k$ marcas en las $d$ filas en $[0,V]$, las etiquetas de fila ordenadas por tiempo son independientes uniformes. El máximo con piso cero depende sólo de esa palabra de etiquetas. Por tanto su esperanza condicional $c_{d,k}$ es independiente de $V$ y está en $[0,k]$. La serie
$$
 \mathbb E K_d^0(0,V)=e^{-dV}\sum_{k\ge0} c_{d,k}(dV)^k/k!
$$
converge localmente uniformemente incluso para $V$ complejo. La media de referencia es $V+\sqrt V\,\mathbb E L_d^B(0,1)$. La segunda corrección de (3) es una diferencia finita. No se necesita identificarla con una derivada.

En el origen, por escalamiento browniano,
$$
 P_{d,\lambda}(0,0)\ \stackrel{\rm ley}{=}
 d^{1/6}\big(L_d^B(0,1)-2\sqrt d\big).
$$
[29, (4)] en ambos sentidos con margen $\sqrt{e_d}$ da error de probabilidad $\le2\sqrt{e_d}$ en la comparación de colas desplazadas. Como $d\ge m_0\to\infty$, el límite de la referencia citado en [55, §4], la viabilidad y (4) prueban (5) por sucesiones. La media normalizada con $\bar A_d$ y $K_d^0$ coincide exactamente con la media de la última variable browniana. Esto explica el límite $\mathrm{TW}_{\rm GUE}$ con su media original. Para integrabilidad uniforme de una potencia fija se toma otra mayor en [45, (2)] y se usa el costo del cambio de piso en ese momento. La versión cruda con $-\infty$ admite el enunciado de convergencia en ley. En duraciones finitas tiene probabilidad positiva de inviabilidad y queda excluida de las afirmaciones de integrabilidad.

## 7. Consecuencia adicional para los cuatro ensayos en todo el rango

Una vez probado [55] para cada exponente fijo, los centros (3) permiten una mejora uniforme incluso en $1\le R\le R_e$. Para $K_d^0$ o $K_d^f$ de parámetro $\nu$, con centro $(\bar A_d,\bar B_d)$ y la misma referencia, los cuatro costos de [39, §1] son a lo sumo
$$
 \begin{array}{ll}
 C_\nu d^{-\xi/2}e_d R^p &\text{en (B)},\\[2mm]
 C_\nu d^{-\xi/2}e_d R^p(1+D/R^\rho)^{-h}
                  &\text{en (C), (U), (S)} .
 \end{array}                                                     \tag{R1}
$$
En particular se recupera el prefactor uno para $\ell$ suficientemente grande. Este argumento es posterior al cierre y no interviene en sus elecciones.

En efecto, apliquemos [55] con $\nu'=2\nu$ en el rango original. No cambian los $J_d,m_0,m_b,R_c,R_e,p$ ni las escalas físicas. Cambian $\xi'=\xi/2$, $e'_d=d^{-\xi/2}e_d$, $\rho'=\rho/2$ y $h'\ge h$. Primero se mantiene el piso de $\nu'$. El precio fuerte de esa aplicación es $\le C_{\nu'}e'_d R^p(1+D/R^\rho)^{-h}$ porque $R\ge1$. Por (4) de esa misma aplicación el cambio a los centros por medias, idénticos para ambos parámetros, tiene norma $L\le C_{\nu'}e'_d R=o(1)$ en el cuadrado. Para (B) se paga $L$. Para las otras tres pruebas se usa [39, (8)] con las cotas de una ley de la aplicación a $\nu'$ y $H_*\ge2h'+4$. El descuento domina el requerido en (R1), también si $D<8L$ usando $3L$ y ajustando la constante.

Para cambiar el piso en **todo** el cuadrado tomemos la intersección de los intervalos físicos entre extremos de la ventana. Su longitud es al menos $d\lambda-w_d R_e\ge d\lambda/2$. Asignando partes consecutivas de esa intersección a las filas hay viabilidad simultánea salvo probabilidad $\le d e^{-\lambda/2}$. Con el mismo ambiente, el costo de pasar al piso de $\nu$ o a cero en cualquiera de los ensayos es a lo sumo
$$
 C \ell^{10+8\nu}d e^{-\lambda/2}/s_d
$$
pues los máximos son 1-Lipschitz en la norma uniforme y basta sumar sobre las copias. Es despreciable aun frente a $e'_d R^p(1+D/R^\rho)^{-h}$ por la cota inferior polinómica de §3. Esto prueba (R1). El factor $d^{-\xi/2}\le\ell^{-\xi/100}$ tiende uniformemente a cero.

También (2) para los centros por medias mejora a $C_\nu s_i e_i i^{-\xi/2}$ por la misma aplicación a $2\nu$ y el transporte de §6. Si se exige la igualdad exacta con la tangente en la base se puede conservar allí $(a,b)$ y usar las dos medias por encima de $m_b$. El cambio respecto de los centros del teorema con $2\nu$ es entonces cero en la base y conserva las cotas anteriores. Estas mejoras se refieren a los ensayos de [39] y a los centros. La ley conjunta del núcleo y el paso a OSBD siguen requiriendo argumentos adicionales.
