# Revisión adversarial de [64] · Curvatura y centro efectivo

**13 de diciembre de 2026.** Revisé [64, §§1–3](64_curvatura_de_la_forma.md) frente a [43, (1)–(4)], [55, (2)–(4)], [56, (1)–(2)], [57, §§1 y 3–5], [59, (1)–(2)] y [60, (1) y §§2–3] de la [edición integrada](manuscrito_eje.md).

**Dictamen favorable.** Las seis fórmulas se deducen de esas entradas para todo par fijo $0<\gamma<1/500$, $H>0$. En el campo se admite cualquier grado polinómico **fijo**. Las dos orientaciones del defecto de la tangente son válidas, incluso con cociente de pendientes sin cota superior. Los redondeos y el signo del término cúbico de (5) son correctos. Hay dos límites de interpretación que conviene conservar. Las estimaciones no implican diferenciabilidad exacta de la forma. Además, el resto de (5) puede ser mayor que el término cúbico en parte del régimen cubierto. No hace falta modificar (5) ni (6).

## 1. Elección de escalas para las dos cartas

Sea $L=\min(\lambda,\mu)$ y primero $\max(\lambda,\mu)\le1.05L$. Para evitar confundir dos usos del grado denoto por $n$ el exponente auxiliar de [57, §1], y por $N=n+3$ el grado al que se usa [55]. Dados $\gamma,H$ se elige
$$
 n>3H+2,\qquad
 \frac{3H+2}{2000(n+3)}<\frac1{500}-\gamma .
$$
Esto se hace antes de escoger $L$. Con $\ell=L$ se tiene para $L$ grande
$$
 m_0\le d=\lceil L^{3H+1}\rceil\le L^{3H+2}\le L^n,\qquad
 e_d=L^{-1/500}d^{1/(2000N)}\le L^{-\gamma}.
$$
Todo el segmento entre ambas pendientes está en $[0.95L,1.05L]$ y en $J_d$, pues $L^{-1/1000}\log(d/m_0)=o(1)$. El desplazamiento entre las dos cartas puede exceder el diámetro de cualquier prueba individual. [43, (3)] ya efectúa el transporte mediante solapamientos locales y no exige una prueba probabilística de ese diámetro.

En esta deducción importa la cota fuerte de pendiente de [60, (1)]. Comprobé su rango también al grado $n$ elegido aquí. La comparación de valores
$$
 q|g(\alpha)-A_q(\alpha)|\le C L^{1/10}s_q(\alpha),
 \qquad q=\lfloor L^{n+2}\rfloor,\qquad 0.9L\le\alpha\le1.1L
$$
sale de [57, (7) y §4] antes del descenso en altura. Para cada $\alpha\in[0.95L,1.05L]$ se evalúa en $\alpha,\alpha\pm w_q(\alpha)/q$. Las dos secantes y [43, (4)] en desplazamientos $\pm1$ implican $w_q|b_\alpha-B_q|/s_q\le C L^{1/10}$ para **todo** apoyo $b_\alpha$. Por [55, (2)] la contribución de ese error a la escala $d$ es
$$
 C L^{1/10}(d/q)^{1/3}\le C'L^{-17/30}=o(e_d).
$$
Ésta es la razón por la que se puede usar $e_d$ en vez de $\sqrt{e_d}$ sin pedir [57, (1)] en la altura $q$ fuera de su dominio.

## 2. Paso a los apoyos de la forma

Escribo $U=g-a$, $V(\alpha)=b_\alpha-b(\alpha)$, con $a(\alpha)=\alpha+2\sqrt\alpha$, $b(\alpha)=1+\alpha^{-1/2}$. Denoto por $U_d,V_d$ las correcciones de [43, (1)] para un mismo juego de centros al grado $N$. En cada extremo $\alpha$ se tiene
$$
 d|U(\alpha)-U_d(\alpha)|+
 w_d(\alpha)|V(\alpha)-V_d(\alpha)|\le C e_d s_d(\alpha).
$$
Como $s_d,w_d$ son comparables en las dos cartas, la primera desigualdad de [43, (3)] cambia por $\le C e_d s_d(\lambda)$. La segunda cambia por
$$
 \le C e_d s_d(\lambda)\big(1+d|\mu-\lambda|/w_d(\lambda)\big)
 \le C'e_d s_d(\lambda)(1+Z),
 \qquad Z=d^{1/3}|\mu-\lambda|/L.
$$
En efecto, además de los dos errores de valor sólo interviene la pendiente del extremo en que se toma la tangente. Al dividir por $w_d$ y por $d$ respectivamente, y usar $(1+Z)^2\le2(1+Z^2)$, se obtienen las dos desigualdades de [64, (4)]. Si $\lambda=\mu$ y se quieren comparar apoyos distintos, se usan dos veces las cotas con el mismo $B_d(\lambda)$.

Para $\delta=|\mu-\lambda|/L$ en este rango,
$$
 |\lambda^{-1/2}-\mu^{-1/2}|=
 \frac{|\lambda-\mu|}{\sqrt{\lambda\mu}(\sqrt\lambda+\sqrt\mu)}
 \asymp L^{-1/2}\delta ,
$$
$$
 D_\lambda(\mu)=a(\lambda)+b(\lambda)(\mu-\lambda)-a(\mu)
 =\frac{(\sqrt\mu-\sqrt\lambda)^2}{\sqrt\lambda}
 \asymp\sqrt L\,\delta^2.
$$
Como $d^{-1/3}\le L^{-H-1/3}$ y $d^{-2/3}\le L^{-2H-2/3}$, se concluyen (1) y (2) con margen. Para $\delta\ge L^{-H}$ los términos aditivos se absorben en los principales. Se puede formular la separación relativa tomando como denominador $L$. Con el denominador mayor, la condición es más restrictiva y también basta.

## 3. Cocientes de pendientes arbitrarios

Supongamos $M=\max(\lambda,\mu)>1.05L$. En el camino geométrico $u_j=L(1.04)^j$ truncado en $M$, fijamos cualquier apoyo en cada punto interior y lo usamos en los dos intervalos que lo comparten. Por la versión local de (1) el costo de cada par contiguo es $\le C u_j^{-\gamma-1/2}$, aun para la última pieza arbitrariamente corta. El costo total es $\le C'L^{-\gamma-1/2}$, suficiente porque
$$
 L^{-1/2}-M^{-1/2}\ge(1-1/\sqrt{1.05}) L^{-1/2}.
$$
Los centros de caja pudieron cambiar al pasar a cada par de pendientes. Lo que se suma en esta etapa son diferencias entre los apoyos verdaderos y los de $a$. No se requiere compatibilidad de las calibraciones de caja para distintos valores de $\ell$.

El mismo argumento empezado en $u$ prueba para todo $L\le u\le v\le M$
$$
 |V(u)-V(v)|\le C u^{-\gamma-1/2}.
$$
Para integrar esta desigualdad basta tomar $V(s)=g'(s)-a'(s)$ en el conjunto de diferenciabilidad de $g$ en el interior, donde el apoyo es único. La concavidad y finitud de $g$ garantizan absoluta continuidad en $[L,M]$. Las elecciones de los dos apoyos extremos permanecen arbitrarias. En particular no se necesita una selección medible de los centros auxiliares.

Para la tangente tomada en $L$ el error es el módulo de $\int_L^M(V(L)-V(s))\,ds$, y para la tomada en $M$ es el módulo de $\int_L^M(V(s)-V(M))\,ds$. Resultan las respectivas cotas
$$
 C L^{-\gamma}\frac{M-L}{\sqrt L},\qquad
 C\int_L^M s^{-\gamma-1/2}\,ds
 \le 2C L^{-\gamma}(\sqrt M-\sqrt L).
$$
Basta usar
$$
 D_L(M)=\frac{M-L}{\sqrt L}\frac{\sqrt M-\sqrt L}{\sqrt M+\sqrt L},
 \qquad D_M(L)=(\sqrt M-\sqrt L)(1-\sqrt{L/M}).
$$
Los factores finales están separados de cero. En la segunda orientación una única cota uniforme con $L$ en todo el integrando perdería un factor de orden $\sqrt{M/L}$. El uso del peso variable en [64] evita esa pérdida.

## 4. Diámetro y rectas de apoyo

En (1) con $\lambda=\mu$ se obtiene $\operatorname{diam}\partial^+g(\lambda)\le C_{\gamma,H}\lambda^{-\gamma-H-1/2}$. Fijado $A$, basta escoger $H>0$ suficientemente grande. Para un segmento afín de longitud $\ge\lambda^{-A}$ desde $\lambda$ se puede tomar dentro de él una longitud $\min(\lambda/40,\lambda^{-A})$, o la mitad si se desea evitar la otra punta. Esto mantiene $\min(\lambda,\mu)\asymp\lambda$ aun si el segmento inicial llega a pendientes pequeñas. Con $H>\max(0,A+1)$ esa distancia relativa supera $L^{-H}$ para $L$ grande. La recta del segmento es de apoyo por concavidad, de modo que el defecto verdadero es cero mientras $D_\lambda(\mu)>0$ y el error relativo es $o(1)$. Queda la contradicción requerida. La misma prueba excluye segmentos de esa longitud que contengan $\lambda$, tomando el lado de longitud al menos la mitad.

**Prueba de los límites de la afirmación.** Las cotas (1) y (2), tomadas por sí solas, son compatibles con esquinas y segmentos afines arbitrariamente lejos. Para verlo, a la función $a$ se le pueden reemplazar los tramos $[j,j+e^{-j}]$, $j\ge2$ entero, por sus cuerdas. La función resultante es cóncava porque la pendiente de cada cuerda está entre las derivadas de sus dos puntas. El error de todo apoyo respecto de $a'$ en $u$ es $\le C e^{-u}$ por la cota de $|a''|$ en cada tramo, también en las puntas. De aquí (1) con margen para cada $\gamma,H$ fijos. Para (2), en $\max(\lambda,\mu)\le1.05L$ basta el error $C L e^{-L}$ al integrar. Para $M>1.05L$, en la tangente en $L$ sirve $C e^{-L}(M-L)$ y en la tangente en $M$ sirve $C\int_L^M e^{-s}\,ds$. Los defectos principales de §3 absorben estos costos. Este ejemplo solamente delimita lo que implican estas desigualdades, sin identificar esa función con la forma de OSBD.

## 5. Comprobación de [64, (5)]

El entero $M$ vuelve a denotar el número de columnas de [64, §2]. Con $\Delta=t-s$, $X=y-x$, $T=K\ell$, $\omega=\tau/(2\ell K^{2/3})$,
$$
 r=M-K\Delta=1+\{Ks\}-\{Kt\}\in(0,2),\qquad
 V-M\ell=2\ell K^{2/3}\omega X-r\ell .
$$
En un compacto de $U$ se tiene $\inf\Delta>0$, $M\asymp K$ y $\mu/\ell=1+O(K^{-1/3})$ para $\mu=V/M$. Para $K,\ell$ grandes el argumento de la forma es mayor que uno. La tangente satisface la identidad exacta
$$
 M g(\ell)+b_\ell(V-M\ell)=\chi+r c_\ell,\qquad
 c_\ell=g(\ell)-\ell b_\ell .
$$
Al redondear se paga la ordenada al origen, de orden $\sqrt\ell$, porque $V$ conserva la duración física. Reemplazarla por $g(\ell)$ introduciría un error que puede superar la escala de altura.

Con $L=\min(\ell,\mu)\asymp\ell$, la cota de (2) después de multiplicar por $M/s_K$ deja error
$$
 C_{\mathcal C,\gamma,H}\ell^{-\gamma}
            (1+K^{2/3}\ell^{-2H}).
$$
En efecto $D_\ell(\mu)=O(\sqrt\ell K^{-2/3})$. Dado el grado de observación $\nu$, se puede fijar $H=\nu/3+2$ y luego el grado auxiliar de §1. Todo el costo es $O_{\mathcal C,\nu,\gamma}(\ell^{-\gamma})$, sin exclusión de la zona $V=M\ell$.

Para el término principal defínanse $p=M/K=\Delta+r/K$ y
$$
 z=\frac{V-M\ell}{2\ell M^{2/3}}
   =\omega p^{-2/3}X-\frac{r}{2M^{2/3}}.
$$
La racionalización exacta da
$$
 \frac{M D_\ell(\mu)}{s_K}
 =p^{1/3}\frac{4z^2}{(1+\sqrt{1+2M^{-1/3}z})^2}
 =p^{1/3}z^2-K^{-1/3}z^3+O_{\mathcal C}(K^{-2/3}).
$$
La última igualdad usa $4/(1+\sqrt{1+u})^2=1-u/2+O(u^2)$ en un intervalo fijo alrededor de cero. El término en $r$ dentro de $z$ cambia el cuadrado en $O(K^{-2/3})$ y el cubo ya multiplicado por $K^{-1/3}$ en $O(K^{-1})$. Sustituir $p$ por $\Delta$ en $p^{-1},p^{-2}$ cuesta $O(K^{-1})$. Restando el defecto a la tangente se recupera
$$
 \frac{M g(V/M)-\chi}{s_K}=\frac{r c_\ell}{s_K}
 -\frac{\omega^2X^2}{\Delta}
 +\frac{\omega^3X^3}{K^{1/3}\Delta^2}
 +O_{\mathcal C,\nu,\gamma}(K^{-2/3}+\ell^{-\gamma}).
$$
En particular el signo del cubo cambia al intercambiar el signo de $X$. Para $X=0$ queda el término de redondeo explícito más un costo de al menos segundo orden en el cálculo de la raíz, consistente con la fórmula.

La modificación permitida de $V$ por $O(\log(2+\ell))$ dentro de $M g(V/M)$ cuesta $O(\log(2+\ell))$ en la altura porque las pendientes de apoyo están uniformemente acotadas en las razones de aspecto intermedias por [57, (2)]. Dividido por $s_K$ es $o(\ell^{-\gamma})$. Esta afirmación concierne al centro. Cambiar también las puntas de una caja aleatoria exige su propio control gráfico.

**Precisión del cubo.** El resto escrito en (5) es $o(K^{-1/3})$ si $K=o(\ell^{3\gamma})$. En general no se ha probado esto. Por ejemplo para $K=\ell$ la parte $\ell^{-\gamma}$ del mayorante excede $K^{-1/3}$. En ese rango (5) sigue siendo una identidad con resto controlado y no aísla el coeficiente cúbico como siguiente término asintótico de la forma verdadera. Las potencias de $\omega$ y el divisor $s_K$ también deben mantenerse si se quiere usar esa precisión.

## 6. Ley y topología en [64, (6)]

En cada compacto, para $K,\ell$ suficientemente grandes, el centro efectivo es una función boreliana de las puntas físicas porque $g$ es continua en $(1,\infty)$ y los redondeos son borelianos. La diferencia determinista que se añade al error de [59, (2)] es
$$
 -\frac{M g(V/M)-\chi}{\sigma}-\frac{X^2}{\Delta}
 =\left(\frac{s_K}{\sigma}\omega^2-1\right)\frac{X^2}{\Delta}
   +O_{\mathcal C,\nu,\gamma}(K^{-1/3}+\ell^{-\gamma}).
$$
Se usó $c_\ell/\sqrt\ell\to1$ y $\sigma/s_K\to1$. El lado derecho tiende uniformemente a cero sin tasa impuesta a $\omega\to1$ ni a $\sigma/s_K\to1$. La función límite es el paisaje más la parábola positiva indicada, pues la tangente quedaba por encima de la forma. El término determinista es común a todos los perfiles y relojes. En particular la uniformidad permite escoger las puntas con los relojes dentro del compacto.

Se conserva el modo de convergencia de la entrada en cada caso. Para los crudos vale la probabilidad de [59] o la convergencia casi segura en el acoplamiento por sucesión de [60, §2] con preservación de la ley de todas las filas en cada índice. Para el resultado en $L^p$ se pone el piso cero a la altura física **antes** de centrar, como en [60, §3]. La masa posible en $-\infty$ del crudo a altura finita impide deducir sus momentos. Tampoco se obtiene una tasa probabilística de convergencia al paisaje del desarrollo del centro.
