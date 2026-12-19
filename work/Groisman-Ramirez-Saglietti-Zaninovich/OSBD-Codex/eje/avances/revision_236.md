# Revisión adversarial de [236] · Centrado en intervalos elegidos

**14 de diciembre de 2026. Dictamen favorable a (1)–(6).** Revisé [236](236_centrado_en_intervalos_elegidos.md), SHA-256 de prefijo 5caed9f2d07955bf. La transferencia del átomo funciona en el propio acoplamiento de perfiles. No encontré una brecha matemática. En §1 conviene explicitar que $n$ es entero, como en [212] y [222]. La malla debe llegar a $1$ y la identidad de los dos pisos que se usa en (6) lo requiere.

La ley es la ordinaria simultánea ordenada a tiempo determinista. La uniformidad es para cada grado fijo $\nu$, $n,\ell\to\infty$ con $n\le\ell^\nu$, y para cada elección determinista de $l\in(0,1]$ y del test admisible $f$. Pueden variar con la escala. El supremo se toma sobre las uniones de intervalos, con $m,k$ dados. La cota permite elegir la unión usando incluso datos externos correlacionados. No autoriza optimizar también el test con los perfiles ni condicionar la estimación en la unión seleccionada.

## 1. Signos, orden y ley del par

Con $\xi=-l/2$, $\zeta=l/2$ en [212, §§1–2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, las pendientes respectivas son $r_+=r+Dl/n$, $r_-=r-Dl/n$. Por [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md) los gradientes son $\eta_i=h_{i-1}-h_i$ y sus medias son sus pendientes. El centrado común $rj$ da derivas medias $-l,l$ en la unidad. El orden de los gradientes da
$$
 D Z_x=\sum_{x<i\le x+n}(\eta_i^{r_+}-\eta_i^{r_-})\ge0,\qquad
 \mathbb E Z_x=\frac{n(r_+-r_-)}D=2l .
$$
Cada sumando es no negativo, de modo que $Z_x=0$ equivale a la coincidencia de todos los gradientes del bloque. Aquí importa el acoplamiento ordenado.

Comprobé [Busani, Seppäläinen y Sorensen, p. 63, definición D.1, (D.1) y observación D.2](https://arxiv.org/pdf/2203.13242#page=63). Las entradas $B-W-l\,\mathrm{id}$ y $B+W+l\,\mathrm{id}$ son independientes por gaussianidad y covarianza cruzada nula para todo par de tiempos. Cada una tiene varianza dos por unidad. La segunda menos la primera es $2Y$, por lo que la segunda salida es $L+2(A-A(0))$. La ley de cada salida es browniana con la deriva correspondiente. Usar sólo la ley de $U-L$ perdería su dependencia con el primer perfil dentro de $f$.

En $t$ fijo, al recorrer el pasado desde $t$, el exceso $Q(t)$ es el supremo de un browniano de deriva $-l$, exponencial de tasa $2l$ por [215, §4](215_igualdad_exacta_de_dos_equilibrios.md), 6aad5ec8b4fae4f6. Es independiente de los incrementos futuros de ambos brownianos. La igualdad
$$
 A(t+u)-A(t)=(M_l(u)-Q(t))^+
$$
se entiende usando en $M_l$ los incrementos desde $t$. De $A=Y+Q$ y la estacionariedad de $Q$ sale $\mathbb E Z(t)=2l$. Al integrar la densidad de $Q(t)$, la media del test multiplicado por el indicador vale exactamente $2l c_l(f)$. En particular $2l c_l(1)=1-S_*(l^2)$ por [215, (5)].

La fórmula de $c_0$ usa sólo un máximo en $[0,1]$. Sobre el dominio común de integración, las dos entradas del test cambian a lo sumo $l$ y $3l$ en norma uniforme. El costo adicional del peso es $\le 2lq$ y el intervalo sobrante tiene largo $\le l$. Bastan los dos primeros momentos del máximo sin deriva, de ley normal plegada, para (2). El máximo bilateral a deriva cero no interviene.

## 2. Segundo momento browniano uniforme

Sea $\mathcal F_t$ la historia de los incrementos de $B,W$ hasta $t$, incluido el pasado antes de cero. Dado $Q(t)=q$ la variable en el cálculo de la condicional se domina en módulo por
$$
 (1+C M_l(1))\mathbf1_{\{M_l(1)>q\}} .
$$
Como $M_l(1)\le M_0(1)+1$, el segundo momento condicional y $|u(q)|$ tienen las cotas gaussianas escritas. El máximo futuro no tiene átomos, tampoco en cero, por reflexión y equivalencia de la ley con deriva en el intervalo unitario. Así se obtiene una versión continua de $u$ en toda la semirrecta. Integrando con la densidad $\le2l$ resulta $\mathbb E F(t)^2\le C l$.

Para $s+1\le t$, $F(s)-u(Q(s))$ es $\mathcal F_t$-medible y $\mathbb E[F(t)-u(Q(t))\mid\mathcal F_t]=0$. Por simetría la covarianza también se anula si $t+1\le s$. La banda $|s-t|<1$ en $I^2$ tiene área $\le 2h$ y el integrando de la covarianza está acotado por $Cl$ por Cauchy–Schwarz. Esto controla el residuo sin atribuirle independencia.

El centrado implica $\int_0^\infty e^{-2ly}u(y)\,dy=0$ para cada $l>0$. La primitiva propuesta cumple $g'(0)=0$ y $g''=2u+2lg'$. Como $e^{-2l(y-q)}\le1$ para $y\ge q$, ambas integraciones contra las colas gaussianas dan cotas uniformes para $g',g$ sin costo inverso en $l$. Si se requiere una función $C^2$ en toda la recta sirve la extensión par. En la fórmula de Itô, $g'(Q)dA=0$ y el término estocástico de $dg(Q)$ lleva signo negativo. Al despejar la integral de $u$ queda el signo positivo de §3. La densidad exponencial da costo $O(l)$ en segundo momento para cada extremo y la isometría da $O(lh)$ para la integral estocástica. Basta la desigualdad triangular en segunda norma para reunir las partes y concluir (4) cuando $h\ge1$.

## 3. Supremos y módulo integrado

Tras reunir las componentes de la unión, a lo sumo $2k$ celdas unitarias contienen porciones parciales, ignorando extremos de medida nula. El resto elegido consta de a lo sumo $k$ tiras de celdas completas. En cada tira los diádicos maximales de un mismo tamaño sólo pueden quedar junto a los dos bordes, pues de estar contenido también el hermano cabría su padre. La suma sobre todos los diádicos de un nivel de las esperanzas de los cuadrados de sus integrales es $\le Clm$ por (4) y disjunción de interiores. Cauchy–Schwarz con $2k$ y Jensen dan $C\sqrt{k l m}$ por nivel. Hay a lo sumo $1+\lfloor\log_2 m\rfloor$ niveles y las porciones parciales cuestan otra vez $C\sqrt{k l m}$. La primitiva es continua casi seguramente, por lo que bastan uniones con extremos racionales para el supremo. La mayoración es trayectoria por trayectoria antes de promediar.

Para la segunda cota se usa $f=1$ en (4) y, por integración contra $dA$, cada incremento de $A$ se cuenta durante una longitud de $t$ a lo sumo uno. De ahí el factor dos frente a $A(m+1)-A(0)$. Dado $V=\max_{[0,m+1]}Y$, el segundo momento de ese incremento es $\le V^2(1-e^{-2lV})$. Para $l\sqrt m\ge1$, $\sqrt{m+1}+l(m+1)\le C lm$. Para $l\sqrt m<1$ el mismo lado izquierdo es $\le C\sqrt m$ y se usa $1-e^{-2lV}\le 2lV$. Resultan los términos $(lm)^2$ y $lm^{3/2}$ en segundo momento según el caso. Ambos absorben $lm$ en su rango. En el primer rango $lm\ge1$ absorbe además el error aditivo final en segunda norma.

## 4. Traslado del átomo

[222, (1)–(2)](222_atomo_con_tasa.md), 6e2e5492bab73e25, admite índices arbitrariamente próximos y posiciones deterministas variables. Reducir $\gamma$ preserva las cotas. Para $m\le n^{\gamma/2}$ se tiene $m+2\le n^\gamma$ eventualmente. Dos perfiles bastan para (5). El módulo de ambas salidas en distancias $\le2/n$ se controla con costo $\le C n(m+2)\exp(-c n^{1-20\gamma})$ por reflexión y unión, pues las derivas están acotadas. El bloque interpolado es exactamente el perfil discreto reanclado en $\lfloor nt\rfloor/n$. En el límite se desplazan el ancla y el argumento a lo sumo $1/n$ cada uno. Esto da el suceso simultáneo $H$ de (5) con $\Pr(H^c)\le C n^{-4\gamma}$.

Para cada $t$ determinista, $\lfloor n(t+1)\rfloor=\lfloor nt\rfloor+n$. Por §1 y la definición de [215, §1], $V_n=\{I_n(\xi,\zeta;t,t+1)=0\}$ y $V=\{I(\xi,\zeta;t,t+1)=0\}$. Por tanto [222, (2)] y [215, (5)] dan la diferencia de probabilidades requerida. Son las marginales de los dos sucesos en esta misma ley de los pares. Incluso bastaría aplicar la comparación de probabilidades al bloque $[0,1]$ por estacionariedad de los gradientes y de los incrementos del par límite.

En el acoplamiento de (5), para $\varepsilon=Cn^{-10\gamma}$ con $C$ suficiente,
$$
 \Pr((V\setminus V_n)\cap H)
 \le\Pr(0<Z(t)\le\varepsilon)
 \le\mathbb E\int_{(M_l(1)-\varepsilon/2)^+}^{M_l(1)}2l e^{-2lq}\,dq
 \le l\varepsilon .
$$
Se eliminó $H$ antes de usar la ley del exceso pasado. No hay razón para suponer independencia después de condicionar en el éxito. La identidad exacta
$$
 \Pr(V_n\triangle V)=\Pr(V_n)-\Pr(V)+2\Pr(V\setminus V_n)
$$
da (6) agregando $2\Pr(H^c)$ al costo de la inclusión. La transferencia evita toda estimación de la masa discreta positiva pequeña. Sólo (5) debe ser simultánea en $t$.

## 5. Momentos, error y dependencias

Como $r_\pm/\sqrt\ell=-1+O(n^{-1/2}+\ell^{-3/2})$, las direcciones respectivas tienen inversas $\ell_\pm\sim\ell$ por [208, (3)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd. Para $\ell,n$ grandes sirve el grado $\nu+1$ en [216, (2) y §5](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, pues $n\le\ell_\pm^{\nu+1}$. Por traslación determinista,
$$
 \|X^\pm_x(1)\|_4
 \le C_{\nu+1}\sqrt{\ell_\pm n}/D+|r-r_\pm|n/D\le C_\nu+l .
$$
La cuarta norma de $Z(t)$ se obtiene igualmente por suma de las de las marginales brownianas. Se conserva el insumo de cola de un único equilibrio auxiliar interior fijo de [216, §5], con el orden y las constantes precisados en su [revisión, §3](revision_216.md). No se evalúa esa cola interior en una dirección que tienda al eje.

Para $t$ fijo la segunda norma de la diferencia se acota por
$$
 C n^{-10\gamma}+\Pr(V_n\triangle V)^{1/2}
   +C\|1+Z_{\lfloor nt\rfloor}+Z(t)\|_4\Pr(H^c)^{1/4}
 \le C n^{-\gamma}.
$$
La cota es uniforme en el argumento determinista. Tomar la segunda norma del supremo en $t$ no estaría justificado por (6). En cambio, para ambas líneas de (3) el error está dominado por $\int_0^m|F_n-F|$, cuya segunda norma es $\le C m n^{-\gamma}\le C n^{-\gamma/2}$ por Minkowski. Así $\eta=\gamma/2$ sirve en el dominio y en el error. Este costo es absoluto incluso cuando $l$ es arbitrariamente pequeño.

Cotejé el 14 de diciembre de 2026 el [tomo IX de densidad fija, caps. 191 §§1–3 y 192 §§1–2](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y sus [dictámenes §§3 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorables bajo los supuestos de esos capítulos. El argumento del 191 sólo requiere la ley del par browniano y lo verifiqué arriba. El 192 usa (CU), normalización por susceptibilidad y una estimación interior de pequeña masa. En [236] se reemplaza ese paso por [222] y [216] en las unidades del eje. La cadena de [222] usa el contacto del paisaje ya revisado en [221](revision_221.md) y la comparación discreta de [213]–[214], según su [dictamen, §§1–4](revision_222.md). No presupone un equivalente relativo de presencia, el centrado en intervalos elegidos ni los capítulos posteriores del tomo IX.
