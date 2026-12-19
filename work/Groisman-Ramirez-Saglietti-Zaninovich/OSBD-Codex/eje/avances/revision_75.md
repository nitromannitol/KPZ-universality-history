# Revisión independiente de [75]. Sustituciones con una punta fija

**13 de diciembre de 2026. Dictamen favorable a [75, (1)–(3) y (6)](75_tasa_puntual.md).** Para todo $\nu\ge1$ y $0<\gamma<1/2$ fijos se obtiene la tasa indicada de Kolmogórov, de $W_p^p$ y de momentos de ambas partes con el piso indicado. Verifiqué los pasos de [73] y [74] que usa esta prueba, tomando como entradas las comparaciones previas de franjas, el ensamble ordenado y la referencia GUE. No encontré una pérdida de potencia en el cambio de unidades ni una dependencia circular. Hay dos precisiones que conviene incorporar.

* La cita de [71, (4)–(5)] en [75, (5)] justifica ventanas de grado polinómico fijo. La frase que enuncia (5) sólo pone $R'\ge1$. Basta agregar allí $R'\le R_e$, como ya se anuncia para los usos. En §1 doy también una prueba si se quiere conservar el alcance literal sin tope.
* En la última parte de [75, §5], el reemplazo por las medias del plano en (3) corresponde a OSBD y a las visitas. Para la variante del **libre de Poisson** deben conservarse $a,b$ o emplearse las medias propias del libre. En §6 detallo el problema de extender la frase al libre.

## 1. Tamaños, centros y comparación inicial

Trabajo con la pendiente física $\lambda\in[0.95\ell,1.05\ell]$, $m\le\ell^\nu$, $s_j=\sqrt\lambda\,j^{1/3}$ y $w_j=2\lambda j^{2/3}$. La comparación de [72, §§2–5](72_potencia_casi_media.md) vale con $\gamma_J=1/2-(1/4+1/2000)/J$ una vez fijado $J$. Aunque la conclusión general de esa nota se formula para exponentes estrictamente menores que $1/2$, el mayorante $\widetilde e_j\le\ell^{-\gamma_J}$ se tiene efectivamente para ese $J$, también tras trabajar con el grado $\nu+3$. El cambio de grado modifica $\xi$ y conserva $m_b$, $p_0=10^6J$ ni $R_e$. La cadena de desigualdades necesaria es
$$
 m_0=\lceil\ell^{1/(50J)}\rceil\ll\ell^\kappa\ll m_b/3,\qquad
 \kappa=1/(30J),\qquad R_e(m_b/3)^{-1/3}=o(1).
$$
En las alturas de (4), la comparación de [55, (1)](55_comparacion_en_ley.md) en la versión de [72] abarca los perfiles de [29, (1)](29_varias_sustituciones.md) en la ventana entera. Por [60, (1)](60_centro_fisico_y_topologia.md) para visitas y [67, (4)](67_defecto_medio.md) para el libre, ambas en la versión mejorada, pasar a la forma y a su pendiente cuesta a lo sumo $C\ell^{-\gamma_J}(1+R')$ en norma uniforme normalizada. El término lineal lleva la diferencia de las dos coordenadas. El costo de cambiar el piso por cero para visitas está acotado por el piso crudo en módulo, dividido por $s_j$, multiplicado por el indicador de alguna inviabilidad. [44, §2](44_base_de_la_induccion.md) permite hacerlo despreciable en esperanza. En el libre el piso es inoperante. Queda (4) sobre el cuadrado completo.

En (5) con $1\le j\le m_b$ y $R'\le R_e$, [71, (4)–(5)](71_acoplamiento_diadico.md) da en el dominio comparable el costo
$$
 C_A\ell^{-1/2+1/(12J)}\log^{11}(2+\ell)=o(\ell^{-\gamma_J}),
$$
pues $1/12<1/4+1/2000$. En estas alturas los coeficientes de la comparación son exactamente los de la tangente browniana, también bajo $m_0$ por [57, §1](57_centro_de_forma.md). Se agrega el mismo cambio de centro. El acoplamiento se puede realizar independientemente de las demás bandas.

**Si se desea (5) para todo $R'\ge1$.** Hasta $R'=\ell^3$ se usa un solo acoplamiento de [71] en una ventana de grado fijo. Se completan los ambientes fuera de ella por incrementos independientes. Para $S\le R'\le 2S$ con $S=2^i\ell^3$, $i\ge0$, bastan $O(S)$ intervalos unitarios de entrada. En cada uno, por la condición sobre la duración, todas las puntas físicas quedan en un intervalo determinista de longitud $w_j+2j\lambda\le4j\lambda$. El supremo del módulo de la diferencia, por cuentas de Poisson, oscilaciones brownianas por fila y los dos centros, tiene en ese intervalo norma $L^h$ a lo sumo
$$
 C_h\frac{j^2\ell+j\sqrt{j\ell}+j\ell}{s_j}\le C_h\ell
                     \qquad(j\le m_b).
$$
El piso cero evita cualquier infinitud. El fallo al nivel $\ell^{-\gamma_J}S$ se acota por $C_h S(\ell^{1+\gamma_J}/S)^h\le C_h2^{i(1-h)}\ell^{3-3h/2}$. Sumando y eligiendo $h$ grande según $A$ se recupera incluso simultaneidad en los radios. Esta extensión no interviene en (6).

## 2. Traslación de la última banda

En [73, §1](73_traslacion_vertical.md) se usa la primera línea desde un único origen de [28, §1](28_suavizado_browniano.md). El tramo $[-R-1,R+1]$ se observa a tiempos positivos, pues $1+2v d^{-1/3}\ge3/4$. La varianza en la nueva coordenada es dos. Si $I_1,I_3$ son los incrementos sobre los dos intervalos exteriores de longitud uno, $G=(I_1-I_3)/2$ es normal centrada de varianza uno en el puente libre, pues es independiente del incremento total antes de fijarlo. Para sumar $t\ge0$ en la meseta se trasladan esos incrementos por $t,-t$ respectivamente. El cociente de densidades en la imagen es $\exp(tG-t^2/2)$. La imagen de toda trayectoria aceptada sigue superando al piso. La densidad con el indicador del camino inverso en [73, (2)] conserva masa uno con el mismo normalizador de aceptación. En la imagen se tiene $G(T_t A)=G(A)+t$, de modo que el cociente inverso allí es $\exp(-tG(A)-t^2/2)$. Esto verifica ambos signos del cálculo de variación y evita pagar un normalizador pequeño. La media de $|G|$ tras promediar en los exteriores es $O(1+R)$ por los momentos puntuales de la primera línea y la variación de $J(v)$ en intervalos de longitud uno.

En [73, §2] la diferencia de los ensayos positivos en un perfil fijo está acotada en módulo por la seminorma $\delta$. Integrar contra la diferencia de la ley del perfil final y su traslación por $-t$ cuesta a lo sumo $Dt\delta$. El cociente hacia atrás converge al indicador de **exceder estrictamente** el umbral, incluido el valor cero en la igualdad. Al pasar a las funciones de distribución con $\le$ se invierte el signo y se conserva la cota absoluta $D\delta$. Por su parte (4) de [73] sólo necesita equivariancia ante traslaciones verticales del perfil continuo. En ambos usos se puede fijar una entrada independiente de la pareja completa. La construcción de [75] asegura esa independencia conjunta.

## 3. Validez de la localización en los dos productos

En [74, §1](74_cortes_con_dos_leyes.md) basta la versión original de los resultados de una ley. Para duraciones comparables, [55, §1, parte 3], [60, (1)] y [67, (4)] dan momentos uniformes en las cartas de la duración propia sobre la malla entera, con el grado aumentado para pendientes comparables. Bajo la altura inicial de esa versión se tienen las estimaciones simultáneas de [44, (6a)–(6b)] y los centros de base. El redondeo exterior e interior cuesta $O(1)$ en las formas para duraciones comparables. Los órdenes de momentos se pueden elegir después de fijar $\eta$ y el grado de la ventana. Al sustraer la tangente, el resto aditivo de [64, (2)](64_curvatura_de_la_forma.md) tras dividir por $s_j$ es $O(j^{2/3}\ell^{-2H})$ aun omitiendo su factor de ganancia. El resto relativo se absorbe en una fracción de la penalización. Fuera de la zona comparable se usa [44, (8)] con sus bloques y error originales, absorbible por estar el cociente de duraciones separado de uno. Para el browniano se redondea prolongando la trayectoria en las filas extremas. El costo $O(1+\sqrt j)$ en la forma cerca de duración cero se absorbe en la pérdida de orden $j\sqrt\ell$. Esto da los sucesos de [74, (1)–(3)] antes de escoger ningún corte.

La bisección de [74, §2] suma un error relativo de pendientes $O(\ell^{\eta/2}L^{-1/3})=o(1)$ para $L\ge\ell^\kappa$. Sirve aun si la última parte desechada tiene una sola fila, pues la cota superior se tiene para toda duración. Para (5) de esa nota, $L=\lceil d(1+|z|)^{3/2}\rceil$ satisface $w_L\ge w_d|z|$ y $s_L\le C s_d(1+|z|)^{1/2}$. Si $L\ge n/10$ la misma última cota vale para $s_n$. Si $L<n/10$, el tramo terminal de un óptimo hacia $t$ se puede reenviar desde el mismo corte hacia $t_0$. El error de interpolación procedente de la primera punta cabe por $|u|\le Cw_n$ y $w_n L/n\le w_L$. Ambos tramos tienen duración comparable. Al usar la misma tangente en las dos alternativas se cancela el resto del prefijo. Esta cancelación impide perder $(n/d)^{1/3}$ cuando el prefijo es muy largo.

En [74, (6)–(7)] la duración relativa de la cola es $1-2z d^{-1/3}$ con $t=n\lambda+w_d z$. La pérdida, tras racionalizar, es al menos $c z^2/(1+|z|)$. Domina $C\ell^{2\eta}(1+|z|)^{1/2}$ para $|z|\ge\ell^{6\eta}$. El testigo $t_0$ conserva **la misma entrada** $u$, incluso al maximizar también contra un perfil. Para (8), en $M(l)$ se juntan las últimas $q+d$ filas brownianas y se controla el corte interior por las últimas $d$ de esa unión. En $M(d)$ se juntan las primeras $n+q$ filas reales. El error de interpolar desde $u$ en el corte de las últimas $q$ de esa unión cuesta a lo sumo $q|u|/(n+q)\le Cw_q$, por $m\le2(n+q)$. Si $n=0$, el primer corte es $u$. Así se admiten ambos productos, incluidas las tangentes distintas a uno y otro lado del corte mixto.

## 4. Sustituciones y balances de potencia

Al trasladar la punta fija de salida $y_*$ a cero, la entrada se mueve a $x-y_*$ y la duración no cambia. Si se fija la entrada, la inversión de tiempo y filas lleva $(x,y)$ a $(-y,-x)$, con la misma diferencia $y-x$. En el browniano se invierte también el signo del movimiento al invertir el tiempo para conservar los incrementos hacia delante. Estas operaciones se hacen sobre los núcleos puros de puntas cerradas. En $m\le m_b$ las duraciones admitidas por [66, §2](66_estimaciones_osbd.md) caben en (5) y la distancia de distribuciones se controla por [63, (1)](63_densidad_uniforme.md) con la cubierta unitaria original. En el punto aislado y alturas pequeñas la componente gaussiana independiente tiene desviación $m^{-1/3}$ por [66, §3].

Para $m>m_b$ y $l>m_b$, con $n=m-l$, $d=\lfloor l/2\rfloor$ y $q=l-d$, se tiene $m_b/3\le d\le q\le2d$ y $n=0$ o $n\ge q+d$. Esto último vale incluso tras el primer redondeo hacia abajo. Con $U=\ell^{8\eta}$ se cumplen
$$
 2U\le R_e,\qquad U d^{-1/3}\le\ell^{8\eta-\kappa/3}=o(1).
$$
Para $n>0$, las desviaciones de las duraciones de las tres piezas respecto de $n\lambda,q\lambda,d\lambda$ son respectivamente
$$
           w_q z_1-u,\qquad w_q(z_2-z_1),\qquad -w_q z_2.
$$
Divididas por la duración propia son uniformemente $o(1)$ para $|z_i|\le U$, pues $m\le2n$ y $|u|\le2R w_m$. Si $n=0$ el argumento $z_1=u/w_q$ está acotado por una constante según $R$. En toda la ventana restringida se puede maximizar sin imponer otras desigualdades entre los cortes. Por [74, (8)] y [44, §2] se apartan los fallos de localización y viabilidad en cada ley por su probabilidad. Se pone el piso cero en las bandas reales restringidas **después** de usar la composición cruda en los aciertos. Se comparan entonces las distribuciones sin condicionar en esos sucesos. En los fallos no se necesita una cota de la altura cruda.

En unidades $s_q$, para $n>0$, el perfil izquierdo es
$$
 F(z_1)=s_q^{-1}\max_x\{s_m f(x)+D_{n,\lambda}^{0}(w_m x,n\lambda+w_qz_1)\},
$$
donde el superíndice pone piso cero antes de centrar. Es semicontinuo superior de máximo real por [29, §1]. Para $n=0$ queda el perfil reescalado y prolongado por $-\infty$ de [75, §3]. El perfil derecho es
$$
 H_0(z_2)=(d/q)^{1/3}P_d((q/d)^{2/3}z_2,0).
$$
La pieza intermedia recibe exactamente las coordenadas $(z_1,z_2)$ y la tangente de su propia ley en la duración escrita arriba. No queda una inclinación aleatoria del perfil derecho. Las tres piezas tienen ley producto. Fijando $F$ solamente, [73, (1)] da para $H_0$ la constante de traslación $C(q/d)^{1/3}(1+(q/d)^{2/3}U)\le C'U$, admisible por $2^{2/3}U+1\le d^{1/3}/8$. El umbral se convierte en $z s_m/s_q$ y [73, (3)] es uniforme sobre esa recta entera. Aplicar (4) de [75] con diámetro $2U$ da (6), con el factor $2^{p_0}$ absorbido en la constante de $J$ fijo.

En el último paso $m_b/3\le l\le m_b$, $m-l\ge l$. [74, (7)] funciona tanto para el par mixto como para las dos piezas reales con centro común. Se usan unidades $s_l$. Se acopla la banda final por (5) independientemente del prefijo. Dado éste, el máximo restringido con la banda final browniana es un funcional que sube en $t$ al sumar $t$ a todo el perfil final. Por [73, (4)] su probabilidad de intervalo de longitud $h$ es $\le C U h$. Con $h=C_A\ell^{-\gamma_J}U$ basta la inclusión de sucesos en cada sentido, sin condicionar en el acierto del acoplamiento. Se paga $O_A(\ell^{-\gamma_J}U^2+\ell^{-A})$.

Finalmente $8(p_0+1)\eta<\gamma_J-\gamma$ y $16\eta<\gamma_J-\gamma$ por la condición con $10(p_0+2)$. Las desigualdades son estrictas. La suma sobre a lo sumo $1+\nu\log_2\ell$ posiciones, con excepciones de orden arbitrario, es $O(\ell^{-\gamma})$. Incluso si $J$ resulta enorme para el $\gamma$ pedido, se fija antes de $\eta$ y de hacer crecer $\ell$.

## 5. Transferencia y ambos signos

Para $\Delta=B\log(2+\ell)$ se usan el intervalo exterior $[u-\Delta,v+\Delta]$ y el interior $(u+\Delta,v-\Delta)$ en [61, (1)](61_bordes_logaritmicos.md) con parámetro $2B$. Las columnas, ambos sentidos de perturbación y los perfiles $S\le G\le F$ quedan cubiertos por el mismo evento. Se mantienen los centros nominales. El supremo de [66, §2] puede no alcanzarse para las selecciones de OSBD, pero sigue siendo 1-Lipschitz en el núcleo sobre el evento de valores finitos. La caja nominal de visitas y cada elección quedan allí a distancia $\le C_A\log(2+\ell)/s_m$. Las dos inclusiones para los umbrales usan la comparación ya probada de las visitas y la cota de intervalo de la **referencia**. El costo adicional es $O(\ell^{-\gamma})$ pues $\gamma<1/2$. La semilla puede valer $-\infty$ en el fallo, admisible para las distribuciones. Por [59, §§1–2](59_transferencia_osbd.md) se cuentan $k$ columnas para la altura puntual y se usa $s_k=\sqrt\ell\,k^{1/3}=\sqrt t\,k^{-1/6}$. No se hace una corrección de una columna.

La selección de $G$, de las perturbaciones y de las convenciones puede usar los relojes por ese encierro simultáneo. Para las funciones de prueba, el sitio fijo y el umbral se necesita fijar datos que preserven la ley de cada ambiente completo, con la independencia entre filas dentro de él. Las leyes mixtas de la demostración se pueden construir como productos auxiliares tras fijar esos datos. La cota es uniforme en pruebas deterministas. No se ha construido un evento de cercanía para toda prueba elegida con el núcleo.

Al pasar de $Y_k=P_k(0,0)$ a $Z$, [65, (1)](65_tasa_gue.md) da el error $O(k^{-2/3})$ en la distribución y, para $\mu=\operatorname{Ley}(Y_k)-\operatorname{Ley}(Z)$,
$$
 \int |v|^{p-1}|F_{Y_k}(v)-F_Z(v)|\,dv
        \le p^{-1}\int |x|^p\,|\mu|(dx)\le C_p k^{-2/3}.
$$
Se integra hacia la cola de cada semieje, usando masa cero. Para $X_G,Y_k$, (3) con $\gamma'>\gamma$ y los momentos uniformes de [66, §4] dan $O(\ell^{p\beta-\gamma'}+\ell^{(p-h)\beta})$ con las elecciones de [75, §5]. Se puede rehacer (3) con otro $J$ porque ambas variables se definen sin los parámetros de la prueba. Esto evita multiplicar la tasa de [65] por la longitud del corte. Cada diferencia de momentos de una parte está acotada por $p$ veces la integral ponderada correspondiente. Para el signo negativo se integra $\Pr(X<-v)$ y para el positivo $\Pr(X>v)$ con $v>0$. Los límites laterales en átomos no afectan la integral. El costo de los cuantiles comunes está acotado por $p2^{p-1}$ veces la misma integral sobre toda la recta, como en [66, §4]. Se obtiene la potencia para $W_p^p$. Los dos usos exigen piso cero antes de centrar. En $k=t^{a+o(1)}$, $\ell=t^{1-a+o(1)}$, los exponentes son $(1-a)\gamma+o(1)$ y $2a/3+o(1)$, lo que da el rango abierto de [75, §1].

## 6. Las medias del plano y el alcance de la última frase

Por [66, (6)] con [72, §5], sobre el cuadrado fijo el desplazamiento determinista del centro de visitas u OSBD dividido por $s_m$ es $O_R(\ell^{-\gamma})$. Se puede pagar por cambios de umbral en (3). En (2), un traslado $c$ de módulo acotado cuesta $O_p(|c|(1+\mathbb E|X_G|^{p-1}))$ en cada momento y basta la cota $2^{p-1}(W_p^p+|c|^p)$ para el transporte. En una caja $k A_k^F=\mathbb E h_F(k\ell,k)-s_k m_k$. Si se cambia $m_k$ por $\mathbb E Z$ la variable normalizada cambia en $\mathbb E Z-m_k=O(k^{-2/3})$. Esto conserva (1)–(2), usando también la densidad de $Z$. El traslado de este último tamaño no se reclama en (3) frente a la referencia finita.

Si se interpretara el cambio a $A_m^F,B_m^F$ como permitido también para el libre en (3), **la primera inferencia sin justificar sería aplicar [66, (6)] con $a,b$ en lugar de $g,b_\lambda$**. Ya en el origen aparecería el sumando adicional $m(a(\lambda)-g(\lambda))/s_m$. El control de [67, (1)] estima el defecto medio respecto de ese término y no lo elimina. Como comprobación condicional, bajo la expansión de [68, (2)](68_compatibilidad_de_centros.md) con constante positiva de [03, (12)–(13)](03_puente_todas_las_escalas.md), si $\lambda=\ell$ y $m=\lfloor\ell^3\rfloor$ el sumando sería asintótico a esa constante por $\ell^{1/2}$. El libre centrado en el plano se desplazaría hacia $+\infty$ frente a la referencia tensa. Esta observación es condicional a aquella expansión, que no se usa en el dictamen favorable. La formulación inequívoca es permitir el reemplazo por las medias del plano para OSBD y las visitas, conservando $a,b$ para el libre. También se pueden tomar para éste los dos coeficientes de medias de [55, (3)] con su propia ley por [67, (4)–(5)] y [72, §5].

Se revisaron las versiones de [73], [74] y [75] de prefijos SHA-256 84e07a62aeae, b001930ea6db y 42dff278db4a respectivamente.
