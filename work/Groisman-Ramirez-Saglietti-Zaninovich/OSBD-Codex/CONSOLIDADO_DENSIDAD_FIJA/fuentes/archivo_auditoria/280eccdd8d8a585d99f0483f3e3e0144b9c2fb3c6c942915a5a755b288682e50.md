# Cómo liberar una o tres líneas de Airy

Precisamos la ley auxiliar en [V119, §2](../../objetivo_2/cuantitativo/aire.md) y [V358, §1](../../objetivo_2/unidades/brechas.md). Sustituye en esas dos aplicaciones los teoremas 1.8 y 3.8 de la nota sobre densidades de Wiener. Aquí sólo se verifica ese insumo de las dos pruebas históricas.

Sea $\mathbb P$ la ley del ensamble de Airy parabólico. Se quieren liberar las $k$ líneas superiores en una unión $U$ de a lo sumo tres intervalos deterministas cerrados de interiores disjuntos y longitudes al menos uno, para $k=1$ o $k=3$. Dado el exterior $E$ de esas líneas en los interiores, que incluye las líneas restantes completas, sean $\nu_E$ los puentes independientes libres de varianza dos entre extremos, $N$ el orden estricto mutuo y sobre la línea $k+1$ en $U$, y $Z_U=\nu_E(N)$. Por Gibbs,
$$
       \mathbb P(dE,dX)=\mathbb P_E(dE)\,\nu_E(dX)
                                    \frac{\mathbf1_N}{Z_U}.
$$
Hay positividad por soporte y separación en las puntas. Si $C_U=\mathbb E[1/Z_U]$ es finito, la probabilidad
$$
       \mathbb Q(dE,dX)=\frac{\mathbb P_E(dE)}{C_U Z_U}\,\nu_E(dX)
$$
tiene esos interiores libres, ya está ordenada en el exterior, y $\mathbb Q(N)=1/C_U$, $\mathbb Q(\cdot\mid N)=\mathbb P$. El sesgo de $E$ es necesario.

En ambos casos, con $T$ la mayor longitud,
$$
                           C_U\le C\exp(C T^3).
                           \tag{Liberar}
$$
En efecto para un solo intervalo $I=[a,a+t]$ y la ampliación $J=[a-Kt,a+Kt]$, $K$ constante grande, [N328 §§5–6, (A3)](../lecturas/disjuntas.md) da
$$
   \left\|\mathbb E[Z_I^{-1}\mid\mathcal F_J]\right\|_3
                        \le C\exp(Ct^3).
$$
Se usa allí $k=3$. Para $k=1$ la misma cuenta usa por barrera la línea dos, se eleva el único par de puntas en $M+\sqrt{Kt}$ y los dos cortes interiores en $D$. Al estimar la probabilidad del orden sólo queda la condición sobre la barrera. La cota (O2) de las oscilaciones vale para ambas líneas y se puede usar el mismo $K$.

Es importante que también se permite quitar las condiciones en una unión $U_0\subset I$ de algunos de los intervalos originales, manteniendo las relativas a los espacios intermedios. Bajo los puentes libres en $J$ con extremos y barrera dados, escribamos $N(B)$ para el orden exigido en $B$. Sea $U_0^\circ$ la unión de los interiores de las piezas. Como en (Aceptación) de N328, al condicionar en $\mathcal F_J$,
$$
   \mathbb E[Z_{U_0}^{-1}\mid\mathcal F_J]
       =\frac{\nu(N(J\setminus U_0^\circ))}{\nu(N(J))}
       \le\frac{\nu(N(J\setminus\operatorname{int} I))}{\nu(N(J))}
       =\mathbb E[Z_I^{-1}\mid\mathcal F_J].
$$
En los conjuntos de la fórmula conservamos las puntas de cada intervalo individual al quitar los interiores. Si dos intervalos tienen un extremo común, ese extremo también permanece fijado.

Como en N328 §6.2 se fusionan envolventes hasta que sus ampliaciones sean disjuntas. Se llega a lo sumo a longitud $(2K+1)^2T$ al haber dos fusiones como máximo. En cada ampliación se usa el cociente anterior para el grupo original. Condicionando fuera de la unión de las ampliaciones se multiplican los cocientes, ya que los campos respectivos son condicionalmente independientes por Gibbs. Por Hölder con hasta tres grupos y (A3) se obtiene (Liberar).

Así para un intervalo de longitud $4W$ en V119, $W\ge1$, se obtiene $\pi_W\ge e^{-C W^3}$. Para las ventanas de longitudes entre 1 y 10 de V358 se tiene un costo acotado universalmente, incluso si dos ventanas tienen separación arbitrariamente pequeña. La cota de puntas y valores de prueba allí se paga en la ley original por la cola de un punto de N328 §5, después de restar la parte afín de la parábola. Para las pruebas gaussianas aplicadas después bajo $\mathbb Q$, se permite fijar las puntas y el exterior de las líneas libres. Si se usa el orden en el numerador no se vuelve a condicionar en él.

