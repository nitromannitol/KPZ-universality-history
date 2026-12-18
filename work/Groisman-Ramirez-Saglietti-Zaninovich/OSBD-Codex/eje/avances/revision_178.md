# Revisión adversarial de [178] · Energía y aproximación exterior

**13 de diciembre de 2026. Dictamen favorable.** Revisé [178](178_energia_de_los_cortes_y_aproximacion_exterior.md), versión bb5b57d141af, tomando como entradas [176](176_control_local_medible_en_un_tubo.md), versión 1520b5cf928e, y [177](177_suma_de_errores_en_tubos_disjuntos.md), versión ebc77441d567. Se justifican los dos signos de la comparación, la probabilidad de (3) con inviabilidad incluida y la independencia en las sublistas deterministas indicadas. Para (6) es esencial la condición de estar en el tubo superior. Verifiqué que se impone simultáneamente a todos los tramos de todos los óptimos de la caja original que se usan.

## 1. Información del funcional e independencia

Se conserva el apoyo determinista de [177, §1], común a todas las bandas de cada $k$. El origen y los índices también se fijan antes de observar los relojes. El nivel $r$ corresponde a la fila física $I-1+r$ de [170, (1)]. En el sufijo sólo cuentan las marcas de (1) entre las filas $p+1$ y $k$. Para una cadena de esas filas con última marca a tiempo $\le n$ y primera a tiempo $t_*$, el dominio de $z$ es
$$
 [-R\sqrt\tau,R\sqrt\tau]\cap(-\infty,(t_*-p\theta)/w_k].
$$
Los extremos son cerrados por [44, §2]. En este intervalo se maximiza un polinomio cuadrático cóncavo de coeficientes medibles, incluyendo el caso de intervalo reducido a un punto. El máximo sobre la lista finita, y la decisión de que no hay opciones, usan sólo el tubo. Para $n$ grande las puntas de búsqueda tienen tiempos entre cero y $n$, pues $\delta/4<\tau\le\delta$ y $w_k/n=2k^{-1/3}$.

Si $k,k'$ tienen una fila común $r>p$ en sus sufijos, la distancia de centros es
$$
 \frac{rn|k-k'|}{kk'}>\frac{\delta\ell |k-k'|}{8}.
$$
Cada radio es $\le 2R\ell K^{2/3}$. Sirve por ejemplo $C=40$ en la separación de §1. Las restricciones a regiones disjuntas son independientes, incluidas sus completaciones. Esto se usa en la ley original, antes de escoger índices según el tamaño de $W$ o de imponer cualquier evento de acierto.

## 2. De la energía al control de todas las marcas

Las alturas son $q,q,2q,\ldots,M/2,k-M$. La última razón es al menos seis. Para $i\ge2$ se tiene $d_i/2\le t_i\le d_i$ y $r_i\le2h_i$, también en la banda exterior. Con $a_j$ de [178, §2], Cauchy–Schwarz da la primera cota de (4). Para la segunda, los dos vectores de posiciones divididas por $\sqrt{t_i}$ están mayorados en módulo por la convolución de $|a_j|$ con $2\cdot 2^{-m/2}$ para $m\ge0$. Así sirve $C_H=2(2/(1-2^{-1/2}))^2$, incluido cualquier prefijo con extremo libre.

En la banda $i$ el desplazamiento físico respecto de la duración nominal es $w_k(e_i-e_{i-1})$. El centro equivale exactamente a $h_i g(\theta)+b_\theta w_k(e_i-e_{i-1})$. Al trasladar por el nivel $r_{i-1}$ y el tiempo $r_{i-1}\theta$ se conservan las desviaciones $t-r\theta$. Como $w_{h_i}(\theta)/w_k=t_i^{2/3}$ y $s_{h_i}(\theta)/s_k=t_i^{1/3}$, en [176, §4] el cuadrado local multiplicado por $t_i^{1/3}$ da $(e_i-e_{i-1})^2/t_i$. El mismo cálculo con $x^2+y^2$ da el segundo sumando del error en (5). Hay una cadena que realiza la cota inferior.

Para (6) sea $u$ el nivel de [176, §4]. Ese nivel y todos los mayores de la lista son buenos. Si un óptimo dentro de $U$ saliera del tubo de $u$, existiría un primer nivel $v>u$ que lo cubre. Su radio local sería estrictamente mayor que $H_0\sqrt{v/2}>H_0\sqrt v/2$. Sus puntas sirven en $v$, por lo que [176, (2)] da un valor local a lo sumo $-(y-x)^2-v$. A las mismas puntas [176, (1)] en $u$ ofrece una cadena dentro de $u$ de valor al menos $-(y-x)^2-\varepsilon u$, estrictamente superior. Esto excluye incluso los empates y vale también para un óptimo restringido al tubo de $U$. Si $u=U$, la contención ya se tiene. Al multiplicar $H_0^2u\le 2H_0^2(P_i+x^2+y^2)$ por $t_i^{4/3}$ sale (6).

La hipótesis sobre el radio de entrada se verifica sin usar (6). En [168, (4)] con déficit cero se toman todos los prefijos con $r\ge q$. Como $q\gg\Lambda$, al dividir por $w_k$ se obtiene (7). Una marca en $r>q$ está entre los cortes de $r-1$ y $r$, con sólo $\theta/w_k=1/(2k^{2/3})$ adicional al referir ambos a la fila $r$. Por $r_i\le2h_i$, en cada banda $i\ge2$ tanto las puntas como las desviaciones de las marcas en unidades locales están acotadas por $C'_A\Lambda^{1/3}$. Se toma $\sqrt U$ al menos de ese tamaño en las dos aplicaciones. La optimalidad de cada pieza a sus cortes se sigue de [44, (2)], pues una mejora se concatenaría con el exterior. La ausencia de empates de tiempo entre filas distintas vale de una vez para todos los cortes y evita problemas con marcas en los extremos.

## 3. Primera banda y cotas de energía

Se tiene $q\ge K^{1/2}$ y $q\le M/2$ eventualmente. Para $y=e_1t_1^{-2/3}=O_A(\Lambda^{1/3})$ la pendiente efectiva es $\mu=\theta(1+2q^{-1/3}y)$. La pérdida de tangente que se resta al pasar del centro $qg(\mu)$ al centro de §1 es, por [64, (2)] en unidades $s_q(\theta)$,
$$
 \frac{q[g(\theta)+b_\theta(\mu-\theta)-g(\mu)]}{s_q(\theta)}
 =
 \frac{4y^2}{(1+\sqrt{\mu/\theta})^2}
 +O\big(\theta^{-\gamma}(y^2+q^{2/3}\theta^{-2H})\big)=y^2+o(1).
$$
Basta $H>\nu+1$ con un grado fijo $\nu$ que cubra $k\le\theta^\nu$. El cambio de denominador cuesta $O_A(\Lambda q^{-1/3})$. La fluctuación de [167, (1)] en esas unidades es $O_A(\Lambda^{2/3})$. Al multiplicar por $t_1^{1/3}$ queda (8) con error uniforme $r_n=O_A(\Lambda^{-4/3})$. Son válidas simultáneamente las dos cotas y la viabilidad. Las ventanas y exponentes de fallo de [167]–[168] se pueden elegir antes de los niveles por $\ell\ge n^{1-b}$ y $\theta\asymp\ell$. El control se extiende a los cortes escogidos mirando las marcas porque se pide sobre todas las puntas reales de esas ventanas.

Para la primera precisión, escribiendo $W=W_k^{(0)}(1)$ y usando $t_i\le d_i$, se obtiene
$$
 -2\varepsilon_0 W-r_n\le X_k
     \le -(1-2C_H\varepsilon_0)E+2\varepsilon_0 W+r_n .
$$
La inferior usa posiciones nulas. La superior vale con cualquier óptimo. Así $E\le8\varepsilon_0 W+4r_n$. Por (4) y (6) la cota en (9) puede tomarse $2H_0^2(W+2E)$, pues $t_i^{4/3}P_i\le W$.

## 4. Orden de las constantes y los dos signos de (3)

Para $J=0$ la conclusión es inmediata. Para $J\ge1$, fijada $\varepsilon_0$ se elige un primer $B_1$ suficientemente grande para satisfacer tanto la exigencia de §2 de esta revisión como [177, (2)]. Luego [177, (1)] con $D=1,t=J$ permite tomar $C_0=C+1$ en [178, §4]. Fuera de probabilidad $e^{-c_0 J}$ hay a lo sumo $\xi J/2$ índices con $W>2C_0/\xi$. Las cotas anteriores permiten fijar $R$ determinista, independiente de $\delta$, que en los demás índices domina las raíces de la energía y de la cota de marcas.

A continuación se elige $\varepsilon_1$ según $R,\xi,C_H$, después el segundo $B_1$ y sólo entonces las constantes de [177, (1)] para esa precisión. En (10) sirve $C=2$. Se fija $b_*>0$ con $2\varepsilon_1 b_*\le\xi/4$ y finalmente $\delta$ según [178, §5]. Es posible porque las constantes de la cola son uniformes en $q,D$. Con $D=\delta,t=b_*\xi J/4$ la suma de los nuevos $W_k^{(1)}(\delta)$ es $\le b_*\xi J/2$ salvo probabilidad $e^{-c_1J}$. Esto deja a lo sumo $\xi J/2$ índices que exceden $b_*$. Las dos colas se aplican a la lista determinista entera y se suman los fallos sin condicionar en los índices que pasaron el primer control.

Para $n$ grande según las elecciones anteriores, $q<p<M/2$ y $p$ figura en los cortes. Las etiquetas del prefijo salvo su primera banda son $\le p/(2K)\le\delta$. En un índice que pasa ambos controles, el prefijo óptimo tiene energía entre $z^2/\tau$ y $R^2$. En particular $|z|\le R\sqrt\tau$. Por el signo superior de (5), (8) y (4), su valor es a lo sumo $-z^2/\tau+\xi/4+2\varepsilon_1 b_*+r_n$. El sufijo es admisible por (9), lo cual da viabilidad y $X_k\le A_k+\xi$.

Para cada opción del supremo en (2), la recta $e_i=z r_i/p$ tiene energía exacta $z^2/\tau\le R^2$. Sus dos puntas en cada banda están en las unidades locales a distancia $\le 2R t_i^{1/3}/\sqrt\tau\le 4R\delta^{-1/2}$ del eje. Con $n$ grande según $\delta,R$ esto cabe en los niveles ya fijados y en (8). Las cotas inferiores proporcionan un prefijo de valor al menos $-z^2/\tau-\xi/4-2\varepsilon_1 b_*-r_n$. Se concatena con el sufijo de esa opción sin exigir restricción de tubo al prefijo. Resulta $X_k\ge A_k-\xi$. La unión de índices excepcionales tiene tamaño a lo sumo $\xi J$, y la suma de probabilidades de fallo es la de (3) con $c=\min(c_0,c_1)$. No encontré dependencia circular ni una selección que requiera fortalecer las entradas.
