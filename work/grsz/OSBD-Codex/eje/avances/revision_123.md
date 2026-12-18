# Revisión de la transferencia de medias de [123]

**13 de diciembre de 2026. Dictamen favorable para [123, (1) ⇒ (2)](123_transferencia_de_la_diferencia_de_medias_a_la_forma.md) y para (8)–(9) bajo [122, (5)](122_cancelacion_entre_dos_grupos_de_visitas.md).** Prefijos SHA-256 respectivos 3a91477d82a08a9e y f2e40aa77d67bfae. Tomo la cancelación de [122, (5)] como entrada en §5. No encontré una pérdida de potencia, una dependencia circular ni un error de signo en la transferencia. Hay una precisión necesaria sobre la formulación final del límite de campo.

La frase «en ley en la topología uniforme en compactos» debe conservar la convención de [59, §6](59_transferencia_osbd.md). Se aplica a las **interpolaciones** para selecciones medibles de perfiles. Para los campos crudos la afirmación es convergencia uniforme en probabilidad sobre cada compacto en el acoplamiento indicado, simultánea entre los perfiles extremos. Una lectura en términos de una ley boreliana de los campos crudos con la norma uniforme no queda justificada. En §5 explico el problema y la formulación precisa. El umbral de potencias y la inclusión de $7/9$ no cambian.

## 1. Cuantificadores y convenciones

Fijo $0<\alpha<1/2$, $\alpha<\tau<3\alpha/2$, un compacto de $\lambda/\ell$ en $(0,\infty)$ y $\rho>0$. Para la conclusión uniforme se entiende (1) con constantes uniformes en ese compacto. Si se dispone de (1) sólo en una sucesión determinista de pendientes, se obtiene (2) en esa sucesión. No se pide (1) en la pendiente aleatoria de ninguna subcaja. En la aplicación a (8) basta $\lambda=\ell$.

Las dos raíces tienen filas independientes de Poisson de tasa uno, duración igual a su altura por $\lambda$, canónica inferior con últimos cruces y los dos lados en las puntas. Todos los costos de una raíz se calculan en sus mismos relojes. Las expectativas de las dos raíces se comparan por una regla común, sin exigir realizar las dos en un acoplamiento especial. Se toman ventanas de grado suficiente para la raíz de $M_0=\lceil\ell^{120}\rceil$ filas, su tiempo de orden $\ell^{121}$ y las ampliaciones de los insumos. La potencia de excepción se elige antes de las uniones y de aplicar Cauchy–Schwarz.

En la primera raíz, [117, §2](117_diferencias_mixtas_con_exigencias_previas.md) pone todos los déficits e individuales a cero en inviabilidad total. Sólo se importa esta convención al enunciado general. La restricción $\tau<1/100$ de los cálculos de interacción de [117] se satisface en la aplicación de §5. Para [20] se puede usar el costo individual ordinario con cero en fila vacía. El cambio de convención se apoya en la inviabilidad total, con probabilidad menor que cualquier potencia por [06, (3)](06_puntaje_y_campo.md) en ambas raíces. Los costos finitos están dominados por el total de marcas de la ventana, y sus sumas y los topes locales admiten segundos momentos polinómicos. Así las diferencias de convenciones cuestan $O_A(\ell^{-A})$ para todo $A$ tras aumentar la potencia inicial. Nunca se integra el valor infinito del problema inviable.

Los redondeos dan
$$
 \tfrac12\ell^{1+\alpha}<R\le\ell^{1+\alpha},\qquad
 \tfrac12\ell^{\tau-\alpha}<2^j\le\ell^{\tau-\alpha},
 \qquad \tfrac34\ell^{1+\tau}<M\le3\ell^{1+\tau}.
$$
En particular $R=o(M)$ con margen de potencia, aunque la separación pueda ser muy pequeña. El bloque central $U$ tiene márgenes enteros $(M-R)/2$ para $\ell$ grande. El intervalo $U'$ de la raíz auxiliar en (6) es **determinista en filas**, arbitrario dentro de los márgenes indicados. Una cota uniforme de medias no permite escoger su posición mirando las marcas.

## 2. Los dos cortes de la raíz intermedia

De un padre de altura $H=3\cdot2^kR$, $k\ge1$, se pasa primero a uno de $3H/4$ y luego a $H/2$. La segunda división tiene proporciones $1/3,2/3$. Hasta en $k=1$ los cuartos son enteros porque $R$ es par. Las dos divisiones finales son de $3R$ a $2R$ y de $2R$ a $R$. Cada hijo retirado es exterior a $U$, cada hijo tiene al menos un cuarto del padre y la menor altura de un padre es $2R$. Las franjas y fronteras en filas son deterministas.

Con los tiempos de la canónica raíz, el libre de cada padre es la suma de los libres de sus dos hijos por sustitución. Exigir el corte intermedio cuesta la suma de los dos déficits hijos menos el del padre. El retirado tiene costo cero, pues no se le exigen visitas. En viabilidad conjunta se obtiene la identidad de [123, §2] con signo positivo para $D^\pi(U)-D_U$. La restricción de la canónica a cada subfranja es la canónica entre sus propios cruces. En todas esas cajas, incluidas las retiradas, [08, (2)](08_geometria_minima.md) da error relativo $\le K R^{-1/3}$ de pendiente con fallo arbitrario. Se aplica simultáneamente [06, (3)] en un compacto ampliado. El error del telescopado en la excepción se paga como en §1.

Comprobé las tres hipótesis de [14, §§1 y 5](14_separacion_visitas.md) para $H_*=M$.

* Por [06, (3)] y [10, (1)](10_cortes_canonicos.md) con $\xi=5/6$ y $v_*=v_2$ se tiene (H) con $B_h=\ell^\eta(1+\sqrt{q_h})$. En efecto $q_h\ell^{-5/6}/\sqrt{q_h}\lesssim\ell^{\tau/2-5/6}$ y se elige la pérdida de entrada menor que $\eta$.
* Para (B), las razones de $q_h h^{-1/3}$ y $q_h\ell^{-3/2}$ a $\sqrt{q_h}$ son $h^{1/6}/\sqrt\ell$ y $\sqrt{q_h}\ell^{-3/2}$. Ambas están acotadas hasta $M\lesssim\ell^{7/4}$. Además $B_h/s_h\le C\ell^\eta(\ell^{-1/2}+h^{1/6}/\ell)$ decrece como potencia con $\eta$ pequeño.
* El centro $v_2$ es no negativo para $\ell$ grande, de orden $O(\ell^{-1})$ con derivada $O(\ell^{-2})$ en los compactos ampliados. Sirve (V) con $\omega=0$. En los tamaños $\le4\ell$, $0\le D_I\le D_{\rm total}\le C_\epsilon\ell^\epsilon$ en el acierto de [06, (3)].

En [14, (7)] se puede tomar $\beta=1$, $0<\zeta<1/20$ y $0<c_4<\alpha$ pequeño. Los padres superan $\ell^{1+c_4}$, sin pedir la probabilidad de omisión de una fila extrema física. Se tiene $\ell^{-1+\zeta}\le\ell^{-5/6}=q_\ell/s_\ell$ y, para $h\gtrsim\ell$,
$$
 B_h^2/s_h\lesssim \ell^{2\eta}q_h/s_h
             =\ell^{2\eta-3/2}h^{2/3}.
$$
La suma diádica interna está dominada por el mayor tamaño. Al sumar sobre los padres hay a lo sumo dos por nivel de la reducción a la mitad y una última pareja, con la misma progresión geométrica. Tomando $2\eta$ y la pérdida adicional de [14] con suma menor que $\epsilon$, se obtiene
$$
 \mathbb E|D^\pi(U)-D_U|
 \le C_\epsilon\ell^\epsilon q_M/s_M,\qquad
 \frac{q_M/s_M}{q_R}
       =\frac{M^{2/3}}{\sqrt\ell\,R}
       \asymp\ell^{-5/6-(\alpha-2\tau/3)}.
$$
Así se prueba (3) también en valor absoluto. Esta operación no paga por separado un corte de proporción $R/M$.

## 3. Comparación de las medias del residuo

En cada raíz se emplea la misma regla de [10, (7)] con radio $R$, tope $L=\ell^\eta q_R$ y costo de [20, §3](20_pisos_y_costos.md). El injerto exige visitar $i$ y conserva las dos marcas de encuadre. Se usa cero para una fila visitada, el tope individual si falta candidato y cero para el puntaje entero si no se puede leer un corte. Si se leen los cortes y las visitas completas son inviables [10] satura en $L$, mientras que [123] asigna cero al déficit que se integra. La diferencia se paga en la excepción.

Siempre que un cruce se pueda leer, lo fija la primera marca recogida en filas posteriores, en su lado anterior. Por herencia la regla se conserva en la banda de $9R$ y sólo precisa la región de $3R$ filas. Las convenciones locales y la lectura de una palabra finita con sus lados dan la medibilidad conjunta y la de los supremos exigidas en [12, §1](12_reinsercion.md), también con la regla de cero en duración nula. No interviene $\lambda$ en la definición. En [10, (11)] los vértices de los recortes tienen alturas comparables con $R$, mayores que $\ell^{1+c}$ para $0<c<\alpha$ y de orden a lo sumo $\ell^{3/2}$. Se conservan los márgenes mayores que $2R$ y el radio de lectura. La prueba permite el redondeo diádico por defecto. Así se verifica (G) con $g_R=q_R\ell^{-5/6}$, entre potencias fijas.

En la canónica de cada raíz, [112, (2)](112_dispersion_en_todas_las_cadenas_casi_optimas.md) para omisiones de una fila da directamente $\le K(1+q_R)$ en el bloque. Si se quiere deducirlo de las duraciones, se pueden reasignar los cortes dando duración cero a las omitidas para **contarlas**. Un recorrido de duración polilogarítmica por sí solo correspondería a (1) de [112]. Se conservan los cruces tardíos en el cálculo de los costos. La cuenta anterior por el tope individual, junto con [06, (3)] en el bloque de pendiente comparable, es $o(L)$ tomando pérdidas menores que $\eta$. Las marcas necesarias para los cruces existen por [08, (2)] o por la misma cuenta de omisiones en los márgenes de lectura. Fuera de un fallo arbitrario en cada raíz vale entonces
$$
 F=D^\pi(U)-\sum_{i\in U}\widehat c_i^{\,R}
$$
y la igualdad correspondiente con $U'$. En particular la esperanza de la discrepancia en módulo se puede hacer menor que cualquier potencia prescrita.

Por [20, (6)] cada cambio de costo individual global a local cuesta $\le K/(\ell s_R)$ en primera media. Las filas tienen márgenes proporcionales y de al menos $2R$, con $R\ge\ell$. Al sumar queda (4) en ambas raíces. En la primera usamos
$$
 |\mathbb E_M F|\le
 \left|\mathbb E_M D_U-\sum_{i\in U}\mathbb E_M c_i\right|
 +\mathbb E_M|D^\pi(U)-D_U|
 +\sum_{i\in U}\mathbb E_M|c_i-\widehat c_i^{\,R}|
 +O_A(\ell^{-A}).
$$
El primer término conserva el módulo **fuera** de la esperanza. Por (1), (3), (4) y $s_R^{-1}\asymp\ell^{-5/6-\alpha/3}$ se obtiene la estimación escrita en §3 de [123], ya que $\gamma\le\alpha/3$.

Para [12, (2)] los márgenes de la **banda** son $(M-9R)/2$ en la primera raíz y al menos $M_0/5-4R$ en la segunda. En ambas son al menos un décimo de la altura madre para $\ell$ grande. Por ello $m=\lfloor M_{\rm madre}/20\rfloor$ cumple $m\le f/2$ y $m\ge R\ell^{\gamma'}$ para cualquier $0<\gamma'<\tau-\alpha$ fijo. Se elige un horizonte común de grado suficiente para ambas raíces. Con test uno el mismo $z_R(\lambda)$ se cancela, de donde
$$
 |\mathbb E_{M_0}F-\mathbb E_M F|
 \le C_\epsilon\ell^\epsilon g_R
          \big((R/M)^{1/3}+(R/M_0)^{1/3}\big)
 \lesssim C_\epsilon\ell^\epsilon q_R\ell^{-5/6-(\tau-\alpha)/3}.
$$
Esto justifica (5). La precisión $g_R$ de (G) se necesita para el residuo. El propio tope $L$ como precio de transferencia no daría el exponente.

En la raíz auxiliar, $c_0=1/5$ y $m=\lfloor M_0/100\rfloor$ cumplen $\ell\le m\le c_0M_0/10$. Se usa la cota **individual de la prueba** de [20, (3)] con test uno, como explicita [21, §5](21_sumas_con_duracion.md) y verifica la [auditoría de duración, §§3.3 y 5](auditoria_pendiente_duracion.md). El enunciado agregado por sí solo no se puede dividir por el número de filas. El precio por fila es $C_\epsilon\ell^\epsilon/(\ell s_m)=O_\epsilon(\ell^{-41-1/2+\epsilon})$. [21, (7)] da $|\Pr(O_i)-p(\lambda)|\le\ell^{-33}$ y $\kappa_D$ es acotada por [03, (13)](03_puente_todas_las_escalas.md). Se obtiene el error $\le\ell^{-30}$ para $\mathbb E_{M_0}c_i-\kappa_D p(\lambda)$. Por (4), (5) y el control previo de $\mathbb E_M F$, al dividir por $R$ se gana $q_R/R=1/\ell$, lo que da (6) uniformemente en las posiciones deterministas de $U'$.

## 4. El árbol de visitas completas y la forma física

El bloque central $U_3$ tiene tamaño $R_3=2^{\lfloor3\log_2\ell\rfloor}$. Se redondea su posición una sola vez. Todas sus hojas tienen los márgenes de (6) y $R$ divide exactamente a $R_3$. Se usa siempre la canónica de la raíz determinista de $M_0$ filas, también para los cruces interiores. Con intervalo exigido $I=U_3$, cada padre y sus hijos exigen todas sus filas. La duración cobrada es la total de cada uno. Para la referencia común $\lambda$ los términos afines se cancelan exactamente en el incremento, por aditividad de la duración y del número de filas. En viabilidad conjunta
$$
 \sum_{U'\ {\rm hoja}}D^\pi(U')-D^\pi(U_3)
    =\sum_{P\ {\rm interno}} X_P\ge0 .
$$
El número de términos es a lo sumo polinómico y se controla la excepción como en §1.

Se cumplen [22, (A), (D), §4](22_visitas_afines.md) con $Y=7/2$, $H_*=R_3$ y el centro determinista de [115, (1), §2](115_arranque_directo_y_pendiente_de_apoyo.md). En particular se puede usar el mismo centro construido en la etapa $P=8/3$, disponible con todas las pérdidas por [23, (3)](23_jerarquia_afin.md) y [24, (2)](24_iteracion_afin.md) con el arranque de [115, §2]. Esto evita cualquier duda por la relajación de cuantificadores después de [115, (1)]. El módulo conserva $\ell^{-10}$. Se toma $\theta<\min(1/100,(1-Y/6)/20)$ tan pequeño que $2\theta$ y la pérdida adicional de [22, (8)] sumen menos que $\epsilon$. La altura de cada padre está entre $2R\ge\ell^{1+c_1}$, con $0<c_1<\alpha$, y $R_3$. La cota de altura no se exige a la raíz que suministra la canónica. Los hijos son mitades y el dato de referencia coincide con la pendiente de esa raíz.

Es esencial usar la media de visitas completas [22, (8)], pues el uno adicional de [22, (7)] costaría del orden de $1/R$ tras sumar y normalizar. Con $R_3/h$ padres de altura $h$ se obtiene
$$
 \frac1{R_3}\sum_P\mathbb E X_P
 \le C_\epsilon\ell^\epsilon
 \sum_{h=2R,4R,\ldots,R_3}\frac{q_h}{h s_h}
 \le \frac{C'_\epsilon\ell^\epsilon}{\ell s_R}
 \lesssim C'_\epsilon\ell^{-11/6-\alpha/3+\epsilon}.
$$
La progresión es de razón $2^{-1/3}$. No se requiere independencia, ni que los tiempos concretos de los nodos tengan una distribución de extremos deterministas.

En el evento de duración, la pendiente $\mu$ de $U_3$ satisface $|\mu-\lambda|\le K\ell R_3^{-1/3}$. La concavidad de $g$ da absoluta continuidad local. De [115, (2)] con una pérdida fija menor que $1/2$, para casi toda pendiente $x$ en el compacto ampliado se tiene $|v'(x)|=|1+x^{-1/2}-g'(x)|\le C\ell^{-2}$. Al integrar resulta el módulo $K\ell^{-1}R_3^{-1/3}$, uniforme y aplicable a la pendiente escogida. Por [115, (6)] en la subcaja entre los dos cruces efectivos se obtiene, tras integrar y dividir por $R_3$,
$$
 \left|R_3^{-1}\mathbb E_{M_0}D^\pi(U_3)-v(\lambda)\right|
 \le K\ell^{-1} R_3^{-1/3}
    +C_\epsilon\ell^\epsilon(R_3^{-1}+(\ell R_3)^{-1/2})
    + O_A(\ell^{-A}).
$$
La cota es $O_\epsilon(\ell^{-2+\epsilon})$. Sólo se requiere la parte de visitas completas de [115, (6)], disponible con los dos lados de las puntas y en la orientación correspondiente por inversión de toda la ventana si hace falta. El error en la excepción se estima contra $v(\lambda)$, sin evaluar ninguna fórmula asintótica en una pendiente mala.

Al promediar (6) sobre las hojas, aplicar (7) y la última comparación, resulta $|v(\lambda)-\kappa_D p(\lambda)|\le C_\epsilon\ell^{-11/6-\gamma+\epsilon}$. En [03, (13)] el producto satisface $\kappa_D p(\lambda)=v_2(\lambda)+O(\lambda^{-2})$, con $v_2$ y $b_P$ de [114, §1](114_segundo_termino_de_la_forma_y_centrados.md). Como $0<\gamma\le\alpha/3<1/6$, se absorben ambos errores de orden $\ell^{-2}$ con sus pérdidas. Se obtiene (2). Ni la pendiente usada para el módulo ni la cota anterior de defectos usan la mejora de (1).

## 5. Potencias exactas, centros y topología del límite

Con $\delta=10^{-6}$, $\alpha=20\delta$ y $\tau=24\delta$ se tiene $0<\alpha<\tau<3\alpha/2$. Los tamaños redondeados del §1 están en las clases de [117, §3] y [122, (5)]. Para cualquier proporción fija retirada menor que $1/2$, el intervalo central $U$ queda dentro de $J_0$ para $\ell$ grande. La hipótesis es sobre el costo global de visitar ese intervalo en la raíz entera, exactamente el de (1). Con $\rho=2\delta$ se obtiene
$$
 \alpha-2\tau/3=4\delta,\qquad (\tau-\alpha)/3=4\delta/3,\qquad
 \gamma=4\delta/3.
$$
Por tanto (8) tiene signo negativo para el segundo término de $v$. El resto se entiende para cada pérdida positiva fija, sin uniformidad al hacerla tender a cero.

Para el campo vuelvo a usar $K$ como parámetro de filas. Sea $\Delta=t-s$, $X=y-x$ y $\tau_{\rm esp}$ la escala **efectiva** de [59, (1)]. El paso al centro $\chi_2$ de [114, §4] añade al campo con centro exacto
$$
 \frac{\chi-\chi_2}{\sigma}
 =\frac{K(v_2(\ell)-v(\ell))\Delta+
               (b_\ell-\beta)\tau_{\rm esp} X}{\sigma}.
$$
Son los mismos reinicios con las mismas filas inclusivas y el mismo divisor, de modo que no se vuelve a redondear el centro. Por [115, (2)] con pérdida menor que $1/2$, $|b_\ell-\beta|\le C\ell^{-2}$ para cualquier apoyo determinista. Usar $\sigma\sim\sqrt\ell K^{1/3}$ y $\tau_{\rm esp}\sim2\ell K^{2/3}$ da (9), uniforme en cada compacto de $s<t$ y para ambos redondeos. En una altura se parte directamente de [59, (3)] con $k g(\ell)$ y $\ell=t/k$. El cambio de centro es $k(v_2-v)$, el divisor es $\sqrt\ell\,k^{1/3}=\sqrt t\,k^{-1/6}$ y queda el numerador de [123, §5], con $+\kappa k/\ell-b_P k/\ell^{3/2}$.

Para $K,k\le C\ell^\nu$, $\nu<7/2+2\delta$, basta tomar $0<\epsilon<7/3+4\delta/3-2\nu/3$. El segundo exponente $\nu/3-3/2$ es también negativo. Para [59] se puede aumentar el grado a uno si el crecimiento es más lento o aumentarlo ligeramente para absorber factores fijos. Para $K=T^{a+o(1)}$ y $k=t^{a+o(1)}$ el exponente en $\ell$ es $a/(1-a)+o(1)$. El rango obtenido es
$$
 0<a<\frac{7+4\delta}{9+4\delta}.
$$
Incluye $7/9$ con margen estricto. La cuenta no decide el extremo superior nuevo.

**Precisión al enunciar la ley.** [59, (2), §6] y [58, §5](58_campo_de_visitas.md) dan un acoplamiento con convergencia uniforme en probabilidad de los crudos centrados en compactos, con el supremo sobre perfiles controlado por los dos extremos. Para la ley en $C(\{s<t\})$ se usan interpolaciones multilineales en mallas deterministas de paso tendiente a cero y selecciones medibles, incluso dependientes de puntas y relojes. Los vértices no admisibles o no finitos reciben cero. En cada compacto ampliado la finitud común tiene probabilidad tendiente a uno y allí el cambio determinista de centro es uniformemente pequeño también en los vértices. La altura puntual de semilla puede valer $-\infty$ en inviabilidad, con probabilidad tendiente a cero.

La distinción topológica es efectiva. En el perfil plano, sobre la curva compacta $(0,0;y,1)$ con $0\le y\le1$, considérese el suceso de una única marca en las columnas $0,\ldots,\lfloor K\rfloor$ durante $[0,T+\tau_{\rm esp}]$, situada en la columna final y en $(T,T+\tau_{\rm esp})$. Tiene probabilidad positiva a cada tamaño fijo. Sin redondear el tiempo, el crudo normalizado menos su centro es allí una función determinista más $\mathbf1_{\{y>Y\}}/\sigma$, con $Y$ uniforme en $(0,1)$. Dos ubicaciones distintas dan distancia uniforme $1/\sigma$. Una unión de bolas abiertas de radio $1/(3\sigma)$ centradas en las funciones correspondientes a un subconjunto no medible de ubicaciones no tendría preimagen medible en esa ley condicional. De ahí la necesidad de mantener la convención de interpolación de [59] cuando se habla de convergencia **en ley** en la topología uniforme local. Con esa lectura no queda una objeción al límite anunciado.
