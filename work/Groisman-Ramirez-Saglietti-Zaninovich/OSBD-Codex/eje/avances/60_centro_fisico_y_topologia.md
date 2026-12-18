# El centro físico y el sentido de la convergencia

**13 de diciembre de 2026.** Reunimos consecuencias de [55]–[59]. El objetivo es precisar el centro de la altura original, obtener la convergencia casi segura en un acoplamiento y delimitar cuándo se pueden tomar momentos. Recogemos y desarrollamos los argumentos de [revisión de 57, §6](revision_57.md), [revisión de 58, §6](revision_58.md) y [revisión de 59, §§7–9](revision_59.md). No se usan para probar sus hipótesis.

## 1. Dos descripciones del centro

En los parámetros de [57, §1] se puede reforzar [57, (1)] a
$$
       d|g(\lambda)-A_d(\lambda)|+w_d|b_*-B_d(\lambda)|
               \le C_\nu s_d\widetilde e_d
               \qquad(b_*\in\partial^+g(\lambda)).              \tag{1}
$$
Para $d\ge m_0$ esto vale asimismo con los dos coeficientes de medias de caja de [55, (3)]. En efecto, para $q=\lfloor\ell^{\nu+2}\rfloor$ se tiene
$$
     q|g(\mu)-A_q(\mu)|\le C\ell^{1/10}s_q(\mu)
                      \qquad(0.9\ell\le\mu\le1.1\ell)
$$
por [57, (7) y §4]. Usemos esta cota en $\lambda$ y $\lambda\pm w_q(\lambda)/q$, que están en ese intervalo. Por [43, (4)] a desplazamientos $\pm1$, las dos diferencias de valores de $g$ respecto de la recta por $g(\lambda)$ con pendiente $B_q(\lambda)$ son de módulo $\le C\ell^{1/10}s_q/q$. La desigualdad de apoyo en los dos sentidos da $w_q|b_*-B_q|/s_q\le C\ell^{1/10}$. Para $m_0\le d\le\ell^\nu$, [55, (2)] da entonces
$$
       \frac{w_d}{s_d}|b_*-B_d|
               \le C e_d+C\ell^{1/10}(d/q)^{1/3}\le C' e_d.
$$
Para $d<m_0$ se aplica la cota en $m_0$ y la monotonía de $w_d/s_d$ en $d$. Con la primera mitad de [57, (1)] resulta (1). Para los coeficientes de caja se usa [55, (4)].

En particular en [59, (1)] se puede usar en lugar del par $g(\ell),b_\ell$ el de medias de [55, (3)] con $d=\lfloor K\rfloor$ si $d\ge m_0$, y el par $\ell+2\sqrt\ell,1+\ell^{-1/2}$ si $d<m_0$. La variación del centro dividida por $\sigma$ en cualquier compacto es $O(\widetilde e_d)$ porque $K/d\to1$ y $\tau\sim w_K$. Para [59, (3)] se hace el mismo cambio con $d=k$. Estas recetas usan la media real con cero en inviabilidad y restan la media browniana sin sustituirla por su primer término asintótico.

Otra descripción usa directamente la altura del plano de [59]. Para toda $\lambda$ suficientemente grande,
$$
        \lim_{m\to\infty}\frac{h_F(m\lambda,m)}m=g(\lambda)
                                 \quad\text{en }L^1.             \tag{2}
$$
También vale con $m+1$ columnas y la misma duración y divisor. En particular se puede definir $b_\ell$ como la derivada derecha de esta forma del plano para $\ell$ grande. Aquí el límite de definición es a pendiente dada. El control cuando ésta varía con la altura procede de [57].

Para probar (2), sea $M=m$ o $m+1$. Los tiempos deterministas no son marcas casi seguramente. La altura del plano es el máximo de cero y los pesos de visita a las últimas $d$ columnas, $1\le d\le M$, sobre $[0,m\lambda]$. La desigualdad superior es la de [59, §2] y se alcanza cada peso viable iniciando en la primera columna de ese sufijo. El peso con cero en inviabilidad para $d=M$ da una minoración que, dividida por $M$, converge en $L^1$ a $g(\lambda)$ por [56, (2)].

Para mayorar fijemos $J\ge1$ entero y redondeemos cada $d$ hacia arriba al primer $D_j=\lceil jM/J\rceil$ que lo alcance, $1\le j\le J$. Las $r=D_j-d\le M/J+1$ visitas adicionales se pueden anteponer en $[-2M/J,0)$, salvo fallo para ese $d$ de probabilidad a lo sumo
$$
       2^r e^{-M/J}\le 2e^{-(1-\log 2)M/J}
$$
por la exponencial de parámetro $1/2$ de la suma de los tiempos de primeras visitas de [56, §2]. Para $r=0$ se omite el ensayo. Haciendo la unión sobre $d$ antes de escoger el sufijo, en el acierto el plano queda acotado por el máximo de los $J$ pesos con cero en inviabilidad de las últimas $D_j$ filas en $[-2M/J,m\lambda]$. En el fallo el plano dividido por $M$ tiene contribución a la media tendiente a cero por Cauchy–Schwarz y [56, (3)] para el libre.

Pongamos $x_j=j/J$. Con $J$ fijo cada peso de la lista dividido por $M$ converge en $L^1$ a $x_jg((\lambda+2/J)/x_j)$ por [56, (2)], y también converge el máximo de la lista al de sus límites. Por apoyo en $\lambda$,
$$
   x_jg((\lambda+2/J)/x_j)
       \le g(\lambda)-(1-x_j)c_\lambda+2b_\lambda/J
       \le g(\lambda)+2b_\lambda/J ,
$$
donde $c_\lambda=g(\lambda)-\lambda b_\lambda>0$ para $\lambda$ grande por [57, (2)]. Haciendo crecer $J$ se obtiene convergencia a cero en media de la parte positiva del exceso sobre $g(\lambda)$. La minoración previa y $M/m\to1$ concluyen la prueba.
## 2. Acoplamiento casi seguro con los relojes

A lo largo de cada sucesión de parámetros de [59] se puede elegir un acoplamiento en que, casi seguramente, [58, (2)] y [59, (2)] valen **en todo compacto con convergencia casi segura**. Para [59] se incluye el supremo en los perfiles y, si se quiere, en cambios acotados de ambas puntas de tiempo físico, con el centro original. Se preserva la ley gráfica en cada índice de la sucesión. Se permite cambiar la dependencia entre índices.

En efecto, para $j\ge1$ tomemos $C_j=[-j,j]^4\cap\{t-s\ge1/j\}$ y, en la ley original de la realización de índice $n$, una interpolación continua $F_n$ de [58, §5] de malla de paso tendiente a cero. Para un cambio $r=(r_1,r_2)$ de los tiempos de [59] sea $B^G_{n,r}$ el campo con esas nuevas puntas y sin cambiar $\chi,\sigma$. Tomemos
$$
 \begin{split}
 Z_{n,j}=\min\Big(1,\max\Big\{
      &\sup_{C_j}|\mathcal H_{\ell,K}-F_n|,\ 
        \sup_{z\in C_j,\ |r_1|,|r_2|\le j,\ G=S,F}
                         |B^G_{n,r}(z)-F_n(z)|\Big\}\Big).
 \end{split}                                                      \tag{3}
$$
Las cajas no admisibles y los valores no finitos dan error infinito antes de truncar. Para $j$ fijo, $Z_{n,j}\to0$ en probabilidad por [58]–[59]. En efecto los extremos $S,F$ simultáneos para todos esos cambios se encierran usando los intervalos cerrados con ambas puntas desplazadas hacia adentro o hacia afuera en $j+1$, por [59, §§2–5]. Los supremos son medibles en la compleción de la ley de los relojes por la misma proyección de [58, §5], ahora incluyendo $r$. Tomamos versiones borelianas de los escalares.

Por convergencia en ley de las interpolaciones y convergencia en probabilidad del vector de errores para la topología producto,
$$
      (F_n,(Z_{n,j})_{j\ge1})\Longrightarrow
                  (\mathcal L,0)
             \quad\text{en } C(U)\times[0,1]^{\mathbb N}.
$$
Este espacio es polaco con la topología localmente uniforme en la primera componente. Aplicamos la representación de Skorohod y después recuperamos todas las filas en cada índice por desintegración como en [58, §3]. Las versiones elegidas coinciden con los verdaderos supremos casi seguramente para todos los $n,j$ por numerabilidad. En cada $C_j$ los errores antes de truncar tienden así a cero y los campos son finalmente finitos. La monotonía entre semilla y plano y el hecho de que todo compacto de $U$ está en algún $C_j$ dan la afirmación. La conclusión se transfiere a las interpolaciones de cualquier selección de perfiles en esos relojes por el módulo de continuidad del límite.

## 3. Momentos después de poner un piso en la altura cruda

Escribamos $B_+^G$ para [59, (1)] con $\max(0,B^{G,{\rm raw}})$ en vez de $B^{G,{\rm raw}}$, **antes del centrado**. Para todo $1\le p<\infty$ y compacto $\mathcal C\subset U$,
$$
       \left\|\sup_{z\in\mathcal C}\sup_{S\le G\le F}
                 |B_+^G(z)-\mathcal L(z)|\right\|_{L^p}
                              \longrightarrow0                  \tag{4}
$$
en el acoplamiento de §2 o en el de [59]. En el plano la modificación no tiene efecto. Para la semilla sin piso, a altura fija con más de una columna hay probabilidad positiva de inviabilidad. No se infieren momentos de esa versión.

Probemos primero que la norma en $\mathcal C$ del campo de [58, (1)] con $K^0$ en el numerador antes de centrar tiene momentos uniformes de todos los órdenes fijos para $n$ grande. En [58, §4] fijemos $l_0$ tal que los pares de puntas interiores y exteriores en [58, (8)] estén en un compacto ampliado de $U$. Denotemos por $Y_{n,l}$ el máximo de las normas absolutas centradas y divididas por $s_K$ de todos los enlaces de nivel $l$ con el piso negativo de [58, §2]. Por la cuenta de pruebas de [58, §4] y [58, (3)] se tiene
$$
             \|Y_{n,l}\|_{L^k}\le C_k\delta_l^{1/3-4/k}.
$$
Se usan las ventanas del último nivel también para la coordenada móvil. Para $k>12$ la serie de las cotas es sumable uniformemente. Con viabilidad simultánea de las cajas, de los enlaces y de los pares interiores y exteriores, [58, (8)] vale con error aleatorio $2\sum_{l=l_0}^L Y_{n,l}$ por la misma concatenación. Los valores de la lista finita del nivel inicial con piso negativo tienen momentos uniformes por [58, (3)–(4)]. En el evento considerado todos los pisos coinciden con el crudo. En el complemento, de probabilidad $O_A(\ell^{-A})$ para cada $A$ por [44, §2], bastan las cuentas en la ventana total y el tamaño polinómico del centro y del piso, por Cauchy–Schwarz. Por aumento de $k$ se obtiene la afirmación para cualquier orden.

Volvamos a [59, (4)] con divisor $s_K$. Para el lado inferior aplicamos el piso cero y para el superior lo da ya la rama vacía. El lado inferior y el máximo de los pesos con piso cero para $0\le h\le\sqrt K$ en el superior se controlan por la estimación recién probada en el compacto ampliado de [59, §3]. Para el superior sólo necesitamos la parte positiva del exceso sobre $\chi$, de manera que se descarta el término $-c_\ell h$ de [59, (5)]. En todos estos casos el resto determinista dividido por $s_K$ es acotado.

Para $h>\sqrt K$, en el evento de ausencia de huecos de [59, §5], la probabilidad de que alguna de esas ramas supere $\chi(z)+s_K x$ en algún $z\in\mathcal C$, con $x\ge0$, es a lo sumo
$$
                        C_q K^3(x+c K^{1/6})^{-q}.
$$
En efecto la penalización $c_\ell(h-\lfloor h/2\rfloor)$ menos el término de duración adicional y los errores de redondeo es $\ge c s_K K^{1/6}$ para $K,\ell$ grandes. Se aplica [59, (7)] uniendo sobre las mismas ternas deterministas. La integral contra $k x^{k-1}\,dx$ es $O(K^{3+(k-q)/6})$ con $q>k+18$. El evento de huecos tiene probabilidad menor que toda potencia fijada de $\ell^{-1}$ y se paga como antes por cuentas y centros. Esto prueba la acotación en momentos para la norma de $B_+^G$ incluso con el supremo en $G$, al usar $\sigma\sim s_K$.

La convergencia en probabilidad en (4) se tiene porque la semilla vale al menos cero en todo el compacto con probabilidad tendiente a uno. El límite tiene momentos de la norma de todos los órdenes por Fatou en una subsucesión casi segura. La integrabilidad uniforme obtenida aumentando el orden demuestra (4). En particular se obtiene la convergencia de todos los momentos puntuales de la altura con piso cero centrada y escalada como en [59, (3)], aplicando (4) en un compacto que contiene la sucesión de argumentos allí usada y la continuidad del límite.

## 4. Columnas omitidas al inicio

Para cada compacto y cada $\varepsilon>0$, con probabilidad tendiente a uno ninguna cadena que omita al menos $\varepsilon K^{1/3}$ columnas antes de su primera marca puede quedar a menos de $\eta_K s_K$ del óptimo del perfil que la admite, donde $\eta_K\ge0$ es determinista y tiende a cero. Se incluye la cadena vacía como omisión de todas las columnas. La estimación es simultánea en los perfiles.

En efecto [59, (6)] en el extremo inferior y en los superiores con $\varepsilon K^{1/3}\le h\le\sqrt K$ separa los valores, en unidades $s_K$, por al menos $\varepsilon c_\ell/\sqrt\ell-o_{\mathbb P}(1)$. Para las demás omisiones grandes la penalización tiende a infinito en esas unidades por [59, §5]. El valor inicial de una cadena es a lo sumo cero. El resultado limita la omisión de columnas en las cadenas casi óptimas, sin imponer que haya una marca en la primera columna de toda cadena de la semilla.
