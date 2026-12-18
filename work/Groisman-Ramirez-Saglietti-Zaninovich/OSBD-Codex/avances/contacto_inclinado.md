# Producto de tres perfiles con una ley de interfaz

**Resultado parcial bajo (CU).** En el problema de [multilineas.md](multilineas.md) §24 se puede conservar la ley ordinaria del perfil directo y sustituir las dos leyes reflejadas por copias de la interfaz de [D], con un peso especificado abajo. Un error debido a los levantamientos simultáneos decae exponencialmente en el período para cada inclinación positiva fija. Resulta una fórmula de la presión como límite de productos de respuestas y una comparación de esas respuestas con las ordinarias. El último paso cuantitativo hacia el exponente crítico queda abierto.

## 1. Experimento y raíces

Sea $r$ en un compacto interior, $P\ge2$ el período, $\theta>0$ suficientemente pequeño y
$$
\lambda=\theta r,\qquad \phi=\Phi(\theta,\lambda)=\theta v(r)+\Delta_\theta(r).
$$
El uso de $\theta$ para el parámetro positivo deja libre la letra $b$ para la línea reflejada. Por convexidad en la pendiente y (CU) se cumple $0<\Phi_\lambda(\theta,\lambda)<1$ para esos parámetros como en [inclinacion_temporal.md](inclinacion_temporal.md) §1. Sea $h$ un perfil directo de período $P$ y torsión $-Pr$. Lo fijamos primero, con
$$
H_i=e^{\theta(h_i+ri)} .
$$
Independientemente tomamos el reflejo $a_j$ del perfil de la ley $\nu_{\theta,r}$ de [D] §7. Esta ley está anclada en cero y vive en la recta entera. Definimos
$$
b_j=\max(a_j,a_{j+1}),\qquad
W_j=e^{\theta(a_j-rj)},\qquad
Y_j=e^{\theta(b_j-rj)}=\max(W_j,e^\lambda W_{j+1}),\qquad S=\sum_{j\in\mathbb Z}W_j .
$$
Se tiene $S<\infty$ casi seguramente pues $K(n)=\mathbb E_\nu\sqrt{W_n}$ decae exponencialmente en $|n|$ por [E] (Afin) a $\theta$ fijo y la simetría $K(n)=K(-n)$ por [D] (Raiz). En particular $1\le S$ y $\sum_jY_j\le(1+e^\lambda)S$.

Elegimos una fase $\ell$ uniforme sobre $0,\dots,P-1$, independiente de los perfiles. Usamos $\langle\cdot\rangle$ para la esperanza en la fase y la interfaz. Sean
$$
M=\max_{j\in\mathbb Z} H_{j+\ell}Y_j,\qquad
U(h)=\langle M/S\rangle,\qquad
V(h)=\theta^{-1}\log\big(U(h)/U(h^{\rm lin})\big),\quad h_i^{\rm lin}=-ri.
$$
Existe un máximo positivo porque $Y_j\to0$ cuando $|j|\to\infty$. Con $m_\theta=\mathbb E_\nu[\max_jY_j/S]>0$ tenemos
$$
m_\theta\,\frac1P\sum_{i=1}^P H_i\le U(h)\le m_\theta\max_i H_i,\qquad
\min_i(h_i+ri)\le V(h)\le\max_i(h_i+ri).
\tag{RangoV}
$$
Para la primera desigualdad se evalúa en el primer ganador de $Y$, antes de promediar en la fase. Para la última se utiliza $U(h^{\rm lin})=m_\theta$. El perfil no se elige según las máscaras.

## 2. La pérdida por periodizar

Para una marca individual de la interfaz reflejada en $j$ definimos
$$
p_j=\left[e^\theta \max(H_{j+\ell},e^\lambda H_{j+\ell-1})Y_j-M\right]^+ .
$$
Es el aumento de $M$ al sonar $j$ en $a$. En efecto $b_j$ crece en uno y $b_{j-1}$ se reemplaza por $\max(b_{j-1},1+b_j)$ con el valor anterior de $b_j$. Se cumple
$$
\left\langle\sum_j p_j/S\right\rangle=\phi\, U(h).
\tag{DirectaI}
$$

**Prueba.** Hacemos evolucionar $a$ en tiempo ordinario con relojes nuevos, conservando el anclaje inicial y sin reanclar las alturas posteriores. Para toda función no negativa $\mathcal A$ de $W$ homogénea de grado uno e invariante por traslaciones,
$$
\mathbb E_{\nu,\mathrm{rel}}
\frac{\mathcal A(W(t))}{S(W(0))}
=e^{t\phi}\mathbb E_\nu\frac{\mathcal A(W(0))}{S(W(0))}.
$$
Es [F] §17.1 (MT) tras la reflexión. Para verificarlo se inserta en la izquierda $1=\sum_j W_j(t)/S(W(t))$ y se traslada el origen a $j$, dividiendo las alturas exponenciadas en ambos tiempos por $W_j(0)$. Por [D] (Raiz) la esperanza de la función trasladada de grado cero es la de la función original multiplicada por $W_{-j}(0)$. Al sumar se cancela $S(W(0))$ y queda $\mathbb E[W_0(t)\mathcal A(W(t))/S(W(t))]$. Se aplica [D] (SemI) por homogeneidad. En este cálculo la suma en tiempo positivo es finita casi seguramente. Dado $W(0)$ sumable, el valor medio de su masa tras tiempo $t$ es a lo sumo una constante finita por su masa inicial, por la suma de columnas de [D] §1.1 a tiempo fijo o por compensación de los aumentos lineales.

Aplicamos el transporte al promedio en la fase de $M$, que es invariante al trasladar $W$, y también al promedio de $\sum p_j$. Este último se acota por $C\max_i H_i\,S$. El incremento total de $M$ en tiempo $t$ es la suma de los aumentos en las marcas. Se justifica aunque haya infinitos sitios por la monotonía de las coordenadas, el aumento finito de la masa y la propiedad de Lipschitz de $M$ en norma uno. En detalle, cada coordenada de $W$ tiene finitísimas marcas a horizonte fijo, la suma de sus aumentos es finita y controla la variación de $M$ en cualquier intervalo. Por tanto la medida de variación de $M$ está soportada en esas épocas de marca. Compensando con divisor fijo $S(W(0))$ e integrando el transporte en tiempo se obtiene
$$
(e^{t\phi}-1)U(h)=\left(\int_0^t e^{s\phi}\,ds\right)\left\langle\sum_j p_j/S\right\rangle .
$$
Se sigue (DirectaI).

Sea $\Phi_i$ la actualización de todos los representantes del sitio $i$ en el anillo directo. Definimos
$$
d_i(h)=\frac{U(\Phi_i h)-U(h)}{U(h)},\qquad
g_i(h)=V(\Phi_i h)-V(h)=\theta^{-1}\log(1+d_i(h)).
$$
En $M$ la actualización toma el incremento máximo entre los $p_j$ con $j+\ell\equiv i\pmod P$, porque las copias simultáneas no son vecinas. Por (DirectaI),
$$
\boxed{\begin{aligned}
\sum_i d_i(h)&=\phi-R_P(h),\\
R_P(h)&=\frac1{U(h)}\left\langle
\frac{\sum_j p_j-\sum_{i=1}^P\max_{j+\ell\equiv i}p_j}{S}
\right\rangle,\qquad
0\le R_P(h)\le C_{\theta,r}e^{-c_{\theta,r}P}.
\end{aligned}}
\tag{Copias}
$$
Para la cota superior usamos que una suma de números no negativos menos su máximo es a lo sumo la suma de los mínimos sobre pares distintos. Al considerar $j$ y $j+nP$ con $n\ge1$ el factor de $H$ se repite en los dos candidatos. Después de promediar en $\ell$ se paga a lo sumo $e^\theta(1+e^\lambda)P^{-1}\sum_i H_i$ por ese factor. Para lo restante se usa
$$
\mathbb E_\nu\frac{\sum_j\sqrt{W_jW_{j+k}}}{S}=K(k).
$$
En efecto cada sumando se obtiene de $\sqrt{W_k}/S$ al trasladar y dividir todas las coordenadas por la nueva raíz, por lo cual su esperanza incluye el peso $W_{-j}$ por (Raiz). Sumando se cancela $S$. Al desarrollar $Y$ por su mayorante $W_j+e^\lambda W_{j+1}$ y usar (RangoV) resulta
$$
R_P(h)\le
\frac{C}{m_\theta}\sum_{n\ge1}\sum_{l=-1}^1 K(nP+l).
\tag{AfinP}
$$
Esto prueba (Copias) por (Afin). La estimación es uniforme en la entrada $h$, sin uniformidad de la tasa exponencial en $\theta\downarrow0$.

## 3. La presión como producto de respuestas

Tomamos ahora $h$ en una ley ordinaria de gradientes estacionarios cíclicos con los momentos de [multilineas.md](multilineas.md) §1, independiente de la interfaz y la fase. Por covariancia de $V$ ante adición de constantes, $V(h)-h_0$ es integrable y estacionario, luego $\mathbb E_h\sum_i g_i=v_P(r)$. Para $z\ge0$ pongamos $\psi(z)=z-\log(1+z)$. Por (Copias),
$$
\boxed{\displaystyle
\Delta_\theta(r)+\theta(v(r)-v_P(r))
=\mathbb E_h R_P(h)+\mathbb E_h\sum_i\psi(d_i(h)).
}
\tag{PresionI}
$$
En particular, a $\theta,r$ fijos, por $v_P\to v$,
$$
\Delta_\theta(r)=\lim_{P\to\infty}\mathbb E_h\sum_i\psi(d_i(h)).
$$
Como $0\le d_i\le\phi=O(\theta)$, se obtiene
$$
2\Delta_\theta(r)\le
\liminf_{P\to\infty}\mathbb E_h\sum_i d_i^2
\le\limsup_{P\to\infty}\mathbb E_h\sum_i d_i^2
\le 2(1+\phi)\Delta_\theta(r).
\tag{TresI}
$$
Se usó $z^2/(2(1+z))\le\psi(z)\le z^2/2$. La suma de cuadrados es el promedio del producto de respuestas de dos interfaces y fases independientes dado $h$, cada una usando $\max_{j+\ell\equiv i} p_j/(S U(h))$. Es distinta de la entropía bajo la ley de Doob de [F] §17.2. Aquí $h$ conserva su ley ordinaria.

Por tanto basta demostrar
$$
\limsup_{P\to\infty}\mathbb E_h\sum_i (d_i(h)/\theta)^2\le C_K \theta
$$
en todo compacto y para $\theta$ pequeño. Es equivalente a la presión cúbica por (TresI), con el orden de límites indicado. No basta estimar sólo un período fijo antes de bajar $\theta$.

## 4. Comparación con la respuesta ordinaria

Sea $\mathcal F(h)=\mathbb E_{\rm ord}\max_i(h_i+b_i^{\rm ord})$ la de [multilineas.md](multilineas.md) §24, con el perfil reflejado ordinario de período $P$, normalizando su constante de modo que $\mathbb E_{\rm ord} b_i^{\rm ord}=ri$. Sea $a_i(h)=\mathcal F(\Phi_i h)-\mathcal F(h)$. Por (MasaTres), $\sum_i a_i=v_P$. Definimos
$$
W(h)=\mathcal F(h)-V(h),\qquad
A(h)=\theta^{-1}\bigg(R_P(h)+\sum_i\psi(d_i(h))\bigg),\qquad
\epsilon=\Delta_\theta(r)/\theta+v(r)-v_P(r).
$$
En este apartado $W(h)$ es una diferencia de dos funcionales del perfil directo. Por (RangoV) y Jensen,
$$
0\le W(h)\le
\operatorname{osc}_i(h_i+ri)
+\mathbb E_{\rm ord}\operatorname{osc}_i(b_i^{\rm ord}-ri).
$$
Además, si $\mathcal L$ es el generador directo, (Copias) da $\mathcal L W=A-\epsilon$, y $\mathbb E_h A=\epsilon$. Al aplicar el generador a $W^2$ y promediar por estacionariedad se obtiene
$$
\boxed{\displaystyle
\mathbb E_h\sum_i(a_i-g_i)^2
=2\epsilon\,\mathbb E_h W-2\mathbb E_h[W A]
\le 2\epsilon\,\mathbb E_h W .}
\tag{Correccion}
$$
Todos los términos tienen momentos a período fijo por la cota de oscilación y las cotas deterministas de las sumas de ganancias. Si $\mathscr D_P=\mathbb E_h\sum_i a_i^2$, de $[\log(1+z)]^2\le 2\psi(z)$ para $z\ge0$ y la desigualdad triangular resulta
$$
\sqrt{\mathscr D_P}
\le \sqrt{2(\epsilon-\mathbb E_h R_P/\theta)/\theta}
+\sqrt{2\epsilon\,\mathbb E_h W}.
\tag{CompararI}
$$

Si se dispone de la potencia $2<p\le3$ de presión, tomar $\theta=P^{-2/(p+1)}$ sólo da la potencia de partida. En efecto $\epsilon\le C P^{-2(p-1)/(p+1)}$ por (Anillo) y $\mathbb E_h W\le C P^{2/(p+1)}$ por (GlobalN). Se llega a $\mathscr D_P\le C P^{-2(p-2)/(p+1)}$ como en §24. No se puede sustituir (AfinP) por una cota exponencial con constantes independientes de $\theta$ en ese paso. Quedan pendientes tanto una ganancia en el promedio de (TresI) como una explotación cuantitativa del término negativo de (Correccion).
