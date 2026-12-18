# Revisión independiente de [285] · Variación e inversión de la escala

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [285](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), SHA-256 abreviado 4357eff51d482a00. Se prueban (1)–(8), con los límites conjuntos indicados, y la suficiencia condicional de (9). No encontré una implicación inválida. En §3 de este dictamen preciso la compatibilidad del factor cuatro con los tiempos de [282]. El §6 es una variante propuesta que requiere revisión independiente.

## 1. Entradas y comparación absoluta

Tomé como insumos [282, §1](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [283, (2)](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md), 194247a162f267fe, y [284, (1)–(2) y criterio de §5](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), c4a94a736373f5e1, con los dictámenes de [282](revision_282.md), [283](revision_283.md) y [284](revision_284.md). El cambio de [283] posterior a la primera lectura explicita los centros deterministas en su (6) y conserva (2). Se fija una ampliación compacta de los precios reducidos negativos para los cambios de base y radio.

Por [208, (3)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, el desarrollo del argumento óptimo en $m=-Mp$ da $C_M(p)=p^{-2}+O(M^{-3})$. La integración exacta conduce a
$$
 \begin{aligned}
 D_h(p)&=\frac{1}{h^2}\int_0^h(C_M(p+x)-C_M(p-x))\,dx\\
       &=\frac{-2}{p(p^2-h^2)}+O(M^{-3}/h)
        =\frac{2}{|p|^3}+O(h^2+M^{-3}/h).
 \end{aligned}
$$
El signo es positivo en el compacto y el término principal está separado de cero. El error es $O(M^{-2})$ en $h=1/M$ y tiende a cero para $h\ge1/M$ al crecer $M$ y decrecer $h$ a cero. El desarrollo usa integración del error uniforme de velocidad.

Para $h\le1/M$ se compara en radios $h_j=M^{-1}2^{-j}$ hasta $h_j/2\le h\le h_j$ y se paga también esa última comparación por [284, (1)]. Para el término variable en el radio, la comparación con la integral da
$$
 \sum_{j\ge0}e^{-d\sqrt{\log M+j\log2}}
 \le C(1+\sqrt{\log M})e^{-d\sqrt{\log M}}
 \le C_b e^{-b\sqrt{\log M}},\qquad 0<b<d .
$$
El costo constante en el radio aparece $\le C(1+\log(1/h))$ veces. Los logaritmos se suman exactamente, incluso si la cota resultante es grande. Se obtiene (1) con $b,d$ fijos en el compacto. Para $\log(1/h)\le R(M)$ el segundo término es $O(\exp(-(d-\zeta)\log M/\log\log M))$ si $0<\zeta<d$. Esto demuestra (2) incluyendo la frontera. [284, (2)] con $u=\pm1$ permite pasar a las secantes de velocidad.

Aquí $R(M)=M^{\zeta/\log\log M}$ domina toda potencia fija de $\log M$ y es $o(M^\delta)$ para cada $\delta>0$ fijo. El radio inferior $\exp(-R(M))$ es menor que toda potencia fija de $M^{-1}$. Los límites con $h\downarrow0$ mantienen esa condición incluso en la parte $h\ge 1/M$.

## 2. Comparación de radios e inversa

Al aplicar [284, (2)] a $u+a,u-a$ y a $\pm1$ con el mismo $p,h$, la razón de (4) es
$$
 \frac{2a+O_K(E(M,h))}{2+O(E(M,h))},
$$
uniformemente para $|u|+a\le K$, $a>0$. El denominador se separa de cero al elegir umbrales comunes. Para $a=2,u=0$ esto permite encerrar $w_{2h}/w_h$ entre $2^{1-\eta}$ y $2^{1+\eta}$ a todo radio suficientemente pequeño y $M$ suficientemente grande. Iterando entre potencias de dos consecutivas y usando monotonía se obtiene (3). Basta probarlo para $0<\eta<1$ y relajar después. Si el radio de corte fijado de antemano es el de [283], se divide la comparación en la parte pequeña y el intervalo restante de razón acotada según $\eta$, aplicando [283, (2)] en este último.

La función $w_h(p)$ es continua, positiva y creciente por [271]. En particular $w_{1/B_0}(p)$ tiene cotas positivas inferior y superior uniformes para $B_0$ fijo. Por tanto $t_p(B)$ es continua, estrictamente creciente, tiende a infinito y su valor inicial queda en un intervalo compacto de $(0,\infty)$. Para $B_2\ge B_1\ge B_0$, escribiendo $x=B_2/B_1$,
$$
 c_\eta x^{3-\eta}\le
 \frac{t_p(B_2)}{t_p(B_1)}
 =x^2\frac{w_{1/B_1}(p)}{w_{1/B_2}(p)}
 \le C_\eta x^{3+\eta}.
$$
Se invierte la cota superior para obtener la inferior de (5) y recíprocamente. Con el tramo constante de la inversa se reemplaza $t$ por $\max(t,t_p(B_0))$ y análogamente $s$. Para $t,s\ge1$ esos tiempos son comparables con los originales con constantes comunes. Al tomar $s=1$, $B_p(1)$ también está uniformemente acotado por arriba y separado de cero. Esto da $B_p(t)=t^{1/3+o(1)}$ en el límite conjunto enviando luego $\eta$ a cero.

Para (6), con $B=B_p(t)$, $h=1/B$ y $t$ grande, se usa el factor **recíproco** en (4),
$$
 \frac{t_{p+u/B}(aB)}{t}
   =a^2\frac{w_h(p)}{w_{h/a}(p+uh)}\longrightarrow a^3 .
$$
La convergencia es uniforme en compactos positivos de $a$ y $u$ acotado. En un compacto de $d_0>0$ se eligen dos extremos de $a$ cuyos cubos rodeen estrictamente el compacto. Eventualmente $aB>B_0$ en ese intervalo y la inversa a $d_0t$ queda entre los dos extremos tras dividir por $B$. La monotonía y la continuidad uniforme de la raíz cúbica dan (6) sin suponer que $p$ sea fijo en la sucesión.

## 3. Normalización del tiempo, la altura y el radio

Para $D=D_{1/B}(p)$, [284, (2)] da
$$
 w_{1/B}(p)=\frac{D}{B}(2+o(1)),\qquad
 C_M(p+u/B)-C_M(p)=\frac{D}{B}(u+o(1)),
$$
$$
 V_M(p+u/B)-V_M(p)-uC_M(p)/B
       =\frac{D}{B^2}\big(u^2/2+o(1)\big).
$$
Como $t=4B^2/w_{1/B}(p)$, se obtiene $B^3/t=(D/2)(1+o(1))$, $tD/(2B^3)=1+o(1)$ y $tD/B^3=2+o(1)$. Esto comprueba los tres coeficientes de (7) sin un supuesto de cota absoluta de $D$ fuera de (2). El tiempo $t$ es reducido y el tiempo de los relojes es $M^2t$.

Al usar esta escala junto a [282, (4)] hay que cuidar el factor cuatro. Se tiene $t_p(B)w_{1/B}(p)=4B^2$, mientras que la hipótesis de aquella nota a paso $1/B$ pide a lo sumo $B^2$. A esta duración sirve el paso $1/(2B)$, pues $t_p(B)w_{1/(2B)}(p)\le(2B)^2$, con las unidades $2B$ y $4B^2$ y la ventana de precios correspondiente. [285] no aplica indebidamente [282] en ese horizonte.

En $p_M=r(M^{-2})/M$, [208, (4)] da $p_M\to-1$ y la inversión exacta de [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, da $C_M(p_M)=1$. En (5), fijando por ejemplo $\eta=1/2$, resulta $\log B\le C+(2/5)\log t\le R(M)$ eventualmente bajo la hipótesis de (8). Como $B\to\infty$, (2) da $D_{1/B}(p_M)\to2$ y (7) prueba (8). Esto admite $\log t=(\log M)^A$ con $A>1$ fijo y deja fuera $\log t$ comparable con $M^2$. El equivalente se entiende siempre con $M,t\to\infty$.

## 4. Suficiencia de (9)

Interpreto (9) para los perfiles ordinarios centrados de [282] interpolados linealmente, en distancia de Wasserstein de orden uno para la norma uniforme, con $C$ y las dos cotas positivas de $\gamma$ uniformes. La misma amplitud se exige en la caja del supremo. Se puede usar $\beta=3/2$ tomando $\eta=1/2$ en (3) y repitiendo el criterio de [284, §§2–4] con ese exponente en el piso de las diferencias simétricas. La prueba de (3) ya se obtuvo con los exponentes originales de [283], independientemente de (9). No hay circularidad al volver a usar el criterio con el nuevo exponente.

Para $l=\log(1/h)\ge R(M)$ y $2<q<A/(\beta+8)$, la elección $\rho=l^{-q}$ da
$$
 \log n=2l-2q\log l+o(1),\qquad
 \log L=(q/4)\log l+o(1),\qquad
 \log N=2l-(7q/4)\log l+o(1),\quad N=nL .
$$
Para todo $l\ge R(M)$ y $M$ grande se tiene $\log N\ge l$, $L\le n$, y por tanto $H=n^{-1/2}\le N^{-1/4}$. Queda cubierta la caja $p+Hz$, $|z|\le1/4$, del criterio. Las desigualdades $h^{1/4}\le\rho$ y $n^{-1}\le C\rho^{\beta+5}$ siguen del decrecimiento exponencial en $l$. Finalmente $(\log N)^{-A}\le l^{-A}\le\rho^{\beta+8}$. El criterio aplica sin costo adicional por la cantidad de precios y sin relacionar entre sí dos amplitudes de escalas distintas.

Desde $h_*=\exp(-R(M))$ se suman, incluyendo radios intermedios, los errores de $\log D_h$ con costo
$$
 C\sum_{j\ge0}(R(M)+j\log2)^{-q/2}\le C'R(M)^{1-q/2}=o(1).
$$
En $h_*$ ya vale (2). Esto da la extensión de (2) y, por (7), de (8). A $M$ suficientemente grande fijo, la cola de la misma serie tiende a cero al aumentar el índice inicial. Así $\log D_h$ converge uniformemente al decrecer $h$ a cero y su exponencial es continua positiva en el compacto. Si $g_M$ es ese límite de $D_h$, para todo test suave $\psi$ soportado en el interior,
$$
 \int g_M\psi=\lim_{h\downarrow0}\int V_M(p)
       \frac{\psi(p+h)+\psi(p-h)-2\psi(p)}{h^2}\,dp
             =\int V_M\psi'' .
$$
Luego $V_M''=g_M$ clásicamente por integración en cada intervalo interior. La estimación uniforme respecto de $M$ obtenida antes de pasar al límite da el equivalente de §3. La existencia de la segunda derivada en este argumento sigue siendo condicional a (9).

## 5. Coeficientes físicos

Bajo (9) en una ampliación de $-1$, $V_M''(p)=M^3v''(Mp)$ y $V_M''(p_M)\to2$. La inversa local es diferenciable por positividad y, de $G(c)=v(r(c))-cr(c)$ con $v'(r(c))=c$, resulta $G''(c)=-1/v''(r(c))\sim-M^3/2$. Con la existencia de $\chi$, [279, (3)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, da $\chi(r(c))\sim M^2$. Cotejé las definiciones de [74, líneas 5–10](../../avances/auditoria_kpz/prueba/74_osbd.md), 408431ab65a73087, y el alcance de [la lectura de II.31](../../avances/auditoria_kpz/lecturas/osbd.md), 78ce06ab8ee387bf. Se obtiene $\sigma^3\sim M$ y $\tau\sim 2M^{-4/3}$. En duración física $T=M^2t$, los factores dan $\sigma(c)T^{1/3}\sim M t^{1/3}$ y $\tau(c)T^{2/3}\sim2t^{2/3}$. Ninguna afirmación de convergencia del campo de aquella fuente se usa aquí.

## 6. Variante propuesta · Existencia de la varianza por sitio bajo (9)

**Propuesta separada, pendiente de revisión independiente.** Bajo (9) a $M$ suficientemente grande, la existencia de $\chi(Mp)$ se obtiene ya del control a precio central y de [282, (2)] a orden cuatro. No hace falta suponer que las amplitudes asignadas a escalas distintas sean iguales.

Fijemos primero $M,p$ y abreviemos $U_N(x)=S_p(Nx,0)/\sqrt N$, $\gamma_N=\gamma_{M,p,N}$. Para enteros $N\le N'\le 2N$ con $\log N\ge R(M)$ aplicamos (9) a precio central a los dos tests
$$
 \Phi(f)=|f(1)|,\qquad
 \Psi(f)=\sqrt{N'/N}\,|f(N/N')|.
$$
Tienen constantes de Lipschitz a lo sumo $\sqrt2$. Se cumple $\Phi(U_N)=\Psi(U_{N'})$ en la misma entrada porque el segundo argumento corresponde exactamente a la fila entera $N$. La identidad en media basta. Para los respectivos brownianos las medias son $\sqrt{2/\pi}\,\gamma_N$ y $\sqrt{2/\pi}\,\gamma_{N'}$ por el cambio de escala. Por la desigualdad de transporte resulta
$$
 |\gamma_N-\gamma_{N'}|\le C'(\log N)^{-A}.
$$
Si $N'\ge N$ es arbitrario se itera desde $N$ en los dobles y se incluye el último paso intermedio. Así
$$
 \sup_{N'\ge N}|\gamma_N-\gamma_{N'}|
    \le C'\sum_{j\ge0}(\log N+j\log 2)^{-A}
    \le C''(\log N)^{1-A}.
$$
Basta $A>1$ para esta parte. En particular hay un límite $\gamma_\infty=\gamma_\infty(M,p)$ positivo y finito. Se mantiene la uniformidad de la cota en los parámetros de (9), sin exigir un acoplamiento simultáneo entre los tamaños.

Por (9) en el punto uno, $U_N(1)$ converge en ley a una normal centrada de varianza $\gamma_\infty^2$. La cuarta norma de $U_N(1)$ está acotada uniformemente por [282, (2)], luego los cuadrados son uniformemente integrables. Por el centrado, la convención de gradientes y la estacionariedad espacial,
$$
 \frac1N\operatorname{Var}\left(\sum_{i=1}^N \eta_i\right)
  = M^2\mathbb E U_N(1)^2\ \longrightarrow\ M^2\gamma_\infty^2.
$$
En efecto $S_p(N,0)=-(\sum_{i=1}^N\eta_i-MpN)/M$. El cambio de signo y la traslación al semieje de [279] conservan la varianza. Se deduciría $\chi(Mp)=M^2\gamma_\infty^2$, y en particular se podría omitir la hipótesis adicional sobre $\chi$ en el último párrafo de [285]. El argumento mantiene la hipótesis (9) y no establece su validez.
