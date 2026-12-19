# Revisión independiente de [225] · Intensidades y brechas por punto

**14 de diciembre de 2026. Dictamen favorable a (1)–(7).** Revisé [225](225_intensidades_y_brechas_por_punto.md), versión 52ddb5c7ac7257e2, tomando [224, (1)–(2)](224_transporte_soportes_y_esperas_completas.md), a9dd89ef95f914ff, como entrada. No encontré una brecha. Conviene leer la primera frase de la introducción con la distinción del §2. Al trasladar una observación ordinaria al punto anterior, la longitud de la brecha tiene ley $Q$. La ley $P^\circ$ cuenta cada punto una vez. El paso entre ellas requiere el factor $pG$.

## 1. Las intensidades y los pesos de masa

Se usa la ley conjunta ordinaria bilateral de [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md). Con $n=\lfloor N\rfloor$ e índices $-\sqrt{n/N},0$ se recuperan exactamente $r+\delta,r$. El parámetro reducido de [220, (1)](220_dos_observaciones_por_unidad.md), 89e888bc1db0595e, es $\sqrt{n/N}\to1$. La longitud de la ventana que se promedia en su (2) es arbitraria por estacionariedad, incluso cuando $N$ no es entero. Al variar esa longitud se conserva la definición del campo observado.

En el signo de [218, §3](218_transporte_en_la_escala_de_euler.md) se tiene $\omega_0=\eta_0^{r+\delta}-\eta_0^r\ge0$. En una marca de cero, $d(u)$ es la diferencia de las partes positivas en el mismo orden justo antes de la actualización. Las dos unidades constantes del envío se cancelan. El valor previo es predecible para la evolución con los relojes futuros independientes en cada corte determinista. La compensación de tasa uno da, para un test acotado $\phi$ de la pareja previa,
$$
 p_t\,\mathbb E_t^\circ\phi(\eta(0-))
   =\mathbb E[\mathbf1_{\{D_0>0\}}\phi(\eta(0))],
 \qquad p_t\,\mathbb E_t^\circ d(0)=\mathbb E D_0=\Delta v .
$$
A la derecha se observa un tiempo determinista ordinario. En el espacio $p_s\mathbb E_s^\circ\omega_0=\delta$. Para tests que lean también el futuro, las densidades de (1) se obtienen directamente de las sumas marcadas en la configuración trasladada. El cociente se toma en el sentido de pasar de punto a masa. La marca en cero bajo $P_t^\circ$ se incluye en el ancla posterior y se pesa según el estado anterior.

Por [218, (3)] y los dos apoyos,
$$
 0\le \Delta v-c\delta\le (c_\xi-c)\delta\le C c\delta N^{-1/2},
 \qquad c\delta=\sqrt{2/H}.
$$
Como $\ell_\xi\sim\ell$, [216, (2) y §5](216_momentos_uniformes_del_equilibrio.md) da para cada $q>1$ normas $q$ uniformes de $\omega_0/\sqrt\ell$ y $D_0$, usando $D_0\le(\eta_0^{r+\delta})^+$. Las medias respectivas son $\sqrt{2/N}$ y $\Delta v$. Hölder da el exponente inferior $1/2+1/(2(q-1))$ en ambas escalas. Se elige $q>1+1/(2\epsilon)$. La integralidad del envío positivo da $p_t\le\Delta v$ y, junto con el minorante, $p_t=H^{-1/2+o(1)}$ y la cota $C_\epsilon H^\epsilon$ para la media $\Delta v/p_t$.

En [222, (2)](222_atomo_con_tasa.md) se toma $(-1/n,0]$, que contiene exactamente el sitio cero. El argumento de $S_*$ es $(n/N)/n=1/N$. Se obtiene $p_s\le C(N^{-1/2}+n^{-4\gamma})$ y se puede usar $b=\min(1/2,4\gamma)$. La tasa del átomo es absoluta.

## 2. Inversión por longitud

La cola de [224, (1)] para todos los umbrales garantiza que los dos semiejes se visitan en ambas observaciones. Por estacionariedad en traslaciones enteras los conjuntos son no acotados en ambas direcciones casi seguramente. Esta propiedad se conserva al condicionar en un sitio ocupado y al sumar sobre eventos en una ventana finita. Los procesos de puntos son simples y localmente finitos. Así $0<G<\infty$ bajo ambas leyes por punto, sin exigir ergodicidad ni renovación.

El punto anterior espacial incluyendo cero está en $1-J^L$ y el siguiente en $J^R$ por [219, §1](219_soportes_y_cuatro_esperas.md). Para que el anterior sea $-j$ se exige ocupación y luego $G>j$. Cada longitud entera $g$ contribuye exactamente $g$ veces al sumar en $j\ge0$. El término $-1$ en $J^L+J^R-1$ es necesario incluso con ocupación en cero.

En tiempo, un punto $u$ con siguiente brecha $g$ cubre el origen si $-g<u\le0$. Casi seguramente la ley ordinaria no tiene evento exactamente en cero. El ínfimo hacia atrás detecta la distancia a la última marca positiva aunque la desigualdad estricta se vea recién antes de esa marca. La longitud es entonces $\mathcal T^++\mathcal T^-$. La medida media marcada de $(u,g)$ tiene para cada conjunto boreliano de longitudes primera marginal invariante por traslaciones, finita en compactos y con masa en $(0,1]$ dada por $p_t P_t^\circ$ de ese conjunto. Este argumento admite que $g$ use el futuro. Integrar el indicador del intervalo anterior da el factor $g$. Tomando el test uno en ambos cálculos se obtiene $p\mathbb E^\circ G=1$ y con cualquier test no negativo, (3).

## 3. Colas con posibles átomos y potencias

Sea $Y=G/R$ bajo $Q$ y $Z=V^2$. Por las dos sumas ordinarias y [224, (2)], en el acoplamiento se tiene para cada orden fijo $k\ge1$
$$
 \|Y-Z\|_k\le 2 C_{k,\nu}N^{-e_k}+1/N.
$$
El último sumando sólo se necesita en espacio. Para $\beta=\min(e_1,1)$, Markov a distancia $N^{-2\beta/3}$ y el módulo $C\sqrt h$ de la distribución de $Z$ dan la primera línea de (4) con $\alpha=\beta/3$ en los dos casos. La comparación vale uniformemente en el umbral.

Para cualquier $x>0$, incluyendo los nodos de la red, se cumple
$$
 pR\,P^\circ(G>Rx)
 =\mathbb E_Q[Y^{-1}\mathbf1_{\{Y>x\}}]
 =\frac{Q(Y>x)}x-\int_x^\infty Q(Y>u)\frac{du}{u^2}.
$$
La igualdad se verifica punto a punto antes de promediar, también en $Y=x$. La segunda línea de (4) tiene así error $\le2C N^{-\alpha}/x$. La densidad de $Z$ es $e^{-y/2}/\sqrt{2\pi y}$ y produce $\Pi$. Al sustituir $e^{-y/2}$ por uno en esa integral se pierde una cantidad acotada porque $(1-e^{-y/2})y^{-3/2}$ es integrable. Esto da (6) con el factor $\sqrt{2/\pi}$. Al tomar $x\downarrow0$ el error allí se anula si $N^{-\alpha}/\sqrt x\to0$. Para cada $x>0$ fijo, (2) implica $pR\to\infty$, suficiente para la convergencia a cero bajo $P^\circ$.

La identidad de (5) con $\mathbb E_Q Y^{a-1}$ es exacta. Para $1<a\le2$ basta la continuidad Hölder de la potencia y el error en primera norma. Para $a>2$ se usa la segunda norma de la diferencia y los momentos uniformes de $Y,Z$ en la cota por la derivada. En $a=1$ basta (3). En espacio $Y\ge1/N$ y para $1-\alpha<a<1$ el error de la potencia truncada es $O(N^{1-a-\alpha})$ por variación total. La reposición en $Z$ cuesta a lo sumo $C\int_0^{1/N} y^{a-3/2}\,dy=O_a(N^{1/2-a})$. Ambos exponentes son negativos. En tiempo $Q(Y\le x)\le p_t H x$ no basta para esa reposición uniforme, pues se permite por ejemplo $N=\log\ell$.

Finalmente el test $y^{-1/2}\mathbf1_{\{x<y\le1\}}$ tiene variación a lo sumo $2/\sqrt x$, con los dos extremos en la convención de (7). Su integral bajo $Q$ es exactamente el miembro izquierdo de (7). Para $x\ge N^{-\alpha}$ la pérdida es $O(N^{-\alpha/2})$ y la integral límite difiere de $\log(1/x)/\sqrt{2\pi}$ en una cantidad acotada. Al tomar $x=N^{-\alpha}$ se obtiene el minorante logarítmico del momento completo. No se identifica en (7) el aporte de las escalas restantes.

## 4. Dependencias

Cotejé las versiones del 14 de diciembre del [tomo X, cap. 216 §1](../../avances/objetivo_2/manuscrito_microscopico.md), c5bb61e3e006d257, con [dictámenes §§9–10](../../avances/objetivo_2/microscopico/revision.md), b68d26607ab163f3, del [tomo II, caps. 33 §5, 34 §4 y 36](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, con [dictámenes §§5–6, 8 y 14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, y del [tomo VIII, cap. 187 §§2–3](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, con [dictámenes §§13–14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111. Los dictámenes son favorables bajo las hipótesis interiores de esos tomos. En [225] se vuelven a justificar la compensación y la inversión con las escalas $N,H$ del eje. Las cotas provienen de las entradas locales indicadas, sin circularidad con la ley de la brecha de Palm y sin trasladar la estimación interior de bloque corto.
