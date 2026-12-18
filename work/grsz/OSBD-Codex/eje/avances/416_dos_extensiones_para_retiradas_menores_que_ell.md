# Dos extensiones para retiradas menores que una unidad de densidad inversa

**15 de diciembre de 2026. Objetivo A.** En el marco de [412] usamos las notaciones
$$
    q_h=h/\ell,\quad s_h=\sqrt\ell h^{1/3},\quad w_h=s_h^2,\quad
        B_h=1+\sqrt{q_h},\quad T_d=b s_H/d^2,\qquad z_R=(R/H)^{1/3}.
$$
La densidad de referencia es $1/\ell$. $R$ es el tamaño de la retirada $I=A^+\setminus A^-$ en un extremo y $H$ la escala de los intervalos. La raíz de $M$ filas tiene duración $M\lambda$, $\lambda\asymp\ell$, y ley ordinaria de Poisson independiente. Se mantienen el convenio de [117], los márgenes de cada resultado y los intervalos deterministas. $K$ denota polilogaritmos con grados prefijados.

## 1. Número de ventanas para el grupo largo

En [389, §1] con $\ell<H\le\ell^{7/5}$ pedimos además $m\asymp R$. En particular $R\le\ell$ y $m\ge\ell^{3/5}$. Para el número $N_R$ de ventanas de esa nota se tiene, para todo $\epsilon,A_*>0$,
$$
       \Pr\{N_R>\ell^\epsilon(1+q_H z_R)\}
                                         \le C_{\epsilon,A_*}\ell^{-A_*}.
                                                                    \tag{1}
$$
Se extiende así el segundo control de [410, (1)]. El control en media ya está en [389, (2)].

En efecto tomamos la banda $V$ de [410, §2] con $I$ interior a distancia $\lfloor m/2\rfloor$ de sus bordes. En todo el corredor y salvo fallo arbitrario, la altura que exige $A^-$ tiene déficit respecto del libre en el prefijo $\le\ell^{9/20}$ por [389, §2]. En el óptimo correspondiente, los tiempos en $V$ y hasta el nodo cumplen [410, (3)] porque las longitudes usadas son comparables a $R$, la pendiente nominal cambia en relativo en $O(K M^{-1/3})$ y $s_R\gg\ell^{9/20}$. En particular esto vale para el tramo de entrada en $V$ hasta la frontera $f$. Si hay cambio se omite en $I$ alguna fila. El déficit **en $V$ entre sus propios cortes** es a lo sumo $\ell^\beta$ para cualquier $\beta>0$ fijo. En efecto se pueden imponer todas las visitas en $V$ a ese costo frente al libre por [340, (1)] con pérdida menor que $\beta$, a la pendiente del tramo, pues $|V|\le 2R\le2\ell$. La sustitución respeta todas las exigencias anteriores aunque $V$ interseque $A^-$.

Fijamos $0<\beta<\min(1/4,\epsilon/8)$ y usamos [410, §3] con esta $\beta$ en lugar de $\delta$. En cada ventana de ancho $w_R$ con cambio, alguna cadena en las franjas deterministas de [410, (4)] omite una de esas filas a déficit $\le\ell^\beta$ ante el óptimo restringido. Los márgenes de [08, (2)] en $V$ y los ensayos [341, (2)] son idénticos a los de [410] pues sólo se usa $|V|\asymp R$ y $I$ interior. La probabilidad por ventana está acotada por $C_\beta K\ell^{5\beta}q_R$ más fallo arbitrario. Tras quitar las regularidades y antes de usar las selecciones de [156], cada clase de ventanas separadas como allí da ensayos independientes. En cada celda determinista de ancho $w_H$ su suma tiene media $\le C_\beta K'\ell^{5\beta}q_H z_R$ más fallo arbitrario por $q_R(H/R)^{2/3}=q_H z_R$. Por la cota exponencial para Bernoulli independientes, la suma es $\le\ell^{6\beta}(1+q_H z_R)$ salvo fallo arbitrario. Se toma la unión sobre clases y celdas antes de considerar la selección. Quedan $\le\ell^\beta$ celdas seleccionadas salvo fallo arbitrario por [152, §2] con el intervalo retirado de [389, §2]. Esto da (1) con $8\beta<\epsilon$.

Para el peso $U$ de [389, (4)] en cualquier sumando de la inclusión y exclusión, con $\theta=b_0/b$ de [389, §1], se deduce
$$
  |U|\le C_\epsilon\ell^\epsilon
       \left\{\theta T_d\frac d{s_m} \min\{1,z_R(1+q_H z_R)\}
                                     +T_d^2\right\}                 \tag{2}
$$
salvo fallo arbitrario. Se aplican (1) y [389, (4)] con pérdidas $\epsilon/3$ cada una. En las dos líneas de [389, (4)] se toma la primera si $z_R(1+q_H z_R)>1$ y la segunda en caso contrario usando $z_R^2\le z_R$ y (1). De nuevo no se ha considerado una ley condicional de los ensayos una vez elegidas las ventanas.

## 2. Una retirada con cargo en la entrada

En [373, §1] y [401, §1] se puede sustituir la hipótesis $R\ge\ell$ por las dos condiciones
$$
             R\ge\ell^\rho,\qquad
             B_H\le \ell^{-\rho}\sqrt\ell\,R                        \tag{3}
$$
para cualquier $\rho>0$ fijo, conservando todas las demás condiciones, el cargo por la longitud propia y el pago a la entrada. Se mantienen [401, (1)–(2)] con $b=\lceil\ell^\xi B_H\rceil$, $b_0=\lceil\ell^\xi B_R\rceil$, $\theta=b_0/b$ y los mismos pasos, y la cota directa
$$
        |\mathbb E(\delta(A^+,J)-\delta(A^-,J))|
          \le C_\epsilon\ell^\epsilon \theta b^2/s_m               \tag{4}
$$
si se mantienen los márgenes sin malla usados en [405, §3] para su (8). Esto exige $b/s_m\le\ell^{-\eta}$ para algún $\eta>0$, $B=o(s_M)$ y los demás márgenes de alturas de [373, §1] con (3) en lugar de $R\ge\ell$. No se exige la elección de la altura de transición de [405].

Basta tratar $R<\ell$. Revisemos la estimación del costo en la entrada $k=f-m$ de [373, §2]. Para $s$ con $C_k(s)+F_k(s)\ge L-50B$ escribimos $\lambda_s=s/k$. En los dos problemas con exigencias $A^\pm$ en el prefijo hasta $s$ se reoptimiza libremente sólo el tramo de $A^-$ entre sus cortes, conservando los cortes de $I$. En el argumento de [373, §2] para el déficit $a_1$ después del cambio se usan $|A^-|\asymp H$, $H\le\ell^3$, [340, (1)] y $R v(\lambda_s)\le C q_R$. La comparabilidad de la pendiente del primer tramo antes del cambio sólo requiere el presupuesto $C q_H+C_\alpha\ell^\alpha B_H$ de todo el prefijo. En particular no se precisa comparabilidad de pendiente en $I$ para obtener
$$
                a_1\le C q_R+C_\alpha K\ell^\alpha B_H .
$$
En detalle el centro del primer tramo se evalúa con la duración que se conserva al reoptimizarlo. Su variación frente a la pendiente del prefijo se acota por $C q_H(K H^{-1/3}+C\sqrt{a_1/(\sqrt\ell H)})$ por [08, (2)] y el módulo de $v$ de [340, §1]. El término con raíz se paga con $a_1/2+C'q_H\ell^{-3/2}$ y se absorbe, exactamente como en [373].

Por (3) y $q_R/(\sqrt\ell R)=\ell^{-3/2}$, se tiene $a_1/(\sqrt\ell R)=o(1)$ con $\alpha<\rho/2$. Por [08, (2)] la pendiente entre los cortes de $I$ es comparable en ambos problemas. Para $R<\ell$ ya basta esto. El costo local de todas las visitas en $I$ queda entre cero y $C_\alpha K\ell^\alpha$ por [340, (1)] y $B_R\le2$. El óptimo con $A^-$ puede exigirlas entre sus cortes pagando a lo sumo ese costo. Además las exigencias están anidadas y la resta de cargos redondeados es de módulo $O(1)$. Tomando también $\alpha<\xi/2$ queda
$$
             |D_k^+(s)-D_k^-(s)-(a^+-a^-)|\le b_0 .
$$
Se han usado las estimaciones simultáneas para las dos convenciones de puntas, aun si el corte depende de todos los relojes.

El resto de [373, §§3–5] utiliza la cota anterior sólo en esos tiempos de entrada. El pago por proyección a distancia $b_0$ da $|g^+-g^-|\le b_0$ siempre y preserva ambos costos en los cortes relevantes por [248, (3)]. Para la detección a la derecha y la brecha se conservan los tamaños de $A^\pm,J$ comparables con $H$ y el margen $m$. El cálculo binomial de [373, (5)] y la interpolación de [373, (6)] requieren sólo $b_0\le b$, así como la comparación por listas anidadas de [373, (7)]. En [401, §§2–3] se dispone pues de la misma (4) de allí en cada orden fijo. Las disjunciones de los dos sufijos para (5) de allí sólo usan las distancias desde $f$ al grupo derecho, $m$ y $d/s_m$. Queda así [401, (2)]. Para (4) de aquí se aplica la detección de [126, §2] con la misma lectura derecha y la diferencia de desplazamientos de módulo $\le b_0$ como en [405]. Se usa $\Pr(\mathcal E)\le K b/s_m$ con el margen sin malla y se pagan las excepciones por momentos. No se necesita la constancia en intervalos de brecha grande para este último cálculo. $\square$
