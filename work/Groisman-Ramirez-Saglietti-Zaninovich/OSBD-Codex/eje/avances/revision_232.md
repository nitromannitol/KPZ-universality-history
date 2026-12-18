# Revisión adversarial de [232] · El siguiente evento temporal

**14 de diciembre de 2026. Dictamen favorable.** Revisé [232](232_retorno_temporal_microscopico.md), SHA-256 de prefijo 86ec859ddf6c3ecb, tomando [231, (1)](231_dos_contactos_vecinos.md), 8bfc356345854c63, como lema con [dictamen independiente favorable](revision_231.md). Se sostienen (1)–(8), incluida la comparación de las colas en ambos sentidos. El error de variación total obtenido en §4 es incluso $O_\nu(\ell^{-3/16})$. No encontré una brecha ni una hipótesis de renovación encubierta.

## 1. La ley de muestreo y el sucesor

En [225, §§1–2](225_intensidades_y_brechas_por_punto.md), 67c32f8ad8ef2079, se cuenta **una vez** cada transferencia estrictamente positiva. Con $p=p_t$, para una prueba marcada acotada $f$ del entorno trasladado al evento,
$$
 wp\,\mathbb E_t^\circ f
        =\mathbb E\sum_{\sigma\in(0,w]} f_\sigma .
$$
La suma se hace bajo la ley estacionaria ordinaria. El peso es uno incluso si se transfirieron muchas unidades. La fórmula admite pruebas del futuro, por la definición de Palm y la estacionariedad. En particular permite que la brecha siguiente salga de la ventana.

Se enumeran los eventos posteriores a cero como paradas sucesivas para la filtración de la entrada y los relojes observados. El indicador $\{\sigma\le w\}$ y cualquier condición sobre el estado inmediatamente posterior están disponibles en la parada. Los procesos de incrementos futuros de los relojes $-1,0$ son Poisson independientes por la propiedad de Markov fuerte. Aplicando esta propiedad antes de sumar se obtiene en Palm la independencia de $(L,J)$ respecto del pasado del evento, incluido $C_0$. Los futuros de dos eventos distintos en la suma pueden solaparse.

Por [224, (1)](224_transporte_soportes_y_esperas_completas.md), a9dd89ef95f914ff, y traslaciones enteras hay eventos arbitrariamente lejos en los dos sentidos. La finitud local viene del reloj cero. Al cambiar cada punto por su sucesor, las sumas anteriores difieren en valor absoluto a lo sumo en $2\|f\|_\infty$. Al dividir por $wp$ se hace primero $w\to\infty$ a parámetros fijos, con $p>0$. Esto prueba la invariancia usada para $C_{\sigma+G_\sigma}$ y para la ley del pago final $Y$. Se extiende a pruebas positivas por truncamiento.

## 2. Normalización de la referencia

Sea $X=P-Q$. Condicionalmente en el número de saltos, la trayectoria de signos es una caminata simple simétrica. La reflexión de las trayectorias a partir de la primera visita a dos envía el extremo $k<2$ a $4-k>2$. Restando las probabilidades y usando simetría queda
$$
 \Pr(\tau>u)=\Pr(X(u)\le1)-\Pr(X(u)\ge3)
            =\Pr(-2\le X(u)\le1).
$$
Hay cuatro términos. Para $|k|\le2$, el error al sustituir $e^{-2u(1-\cos t)}\cos(kt)$ por $e^{-u t^2}$ en $[-\pi,\pi]$ está acotado por $C(t^2+u t^4)e^{-cu t^2}$, de integral $O(u^{-3/2})$. La cola gaussiana exterior es exponencial. El término principal de cada probabilidad es $1/\sqrt{4\pi u}$, de donde la constante $2/\sqrt\pi$ y la finitud de $\tau$.

La primera visita a dos ocurre en una marca de $P$. Dado el pasado hasta $\tau$, con $s>0$, $k\ge1$ entero, la ley conjunta de la espera adicional y el pago de referencia es
$$
 \Pr(L-\tau\in ds,J=k\mid\mathcal F_\tau)
            =e^{-2s}\frac{s^{k-1}}{(k-1)!}\,ds.
$$
Un factor exponencial proviene de la espera hasta la siguiente marca de $Q$ y el otro de la distribución de la cuenta de $P$ en ese tiempo. Se obtiene una espera exponencial de tasa uno independiente de $\tau$, pago de ley $2^{-k}$ y media dos. La espera adicional y el pago son dependientes. En la convolución de la cola de $\tau$ con esa espera, $s>u/2$ cuesta $\le e^{-u/2}$. Para $s\le u/2$, $u\ge2$, el cambio en el término principal cuesta $O(su^{-3/2})$ y el resto $O(u^{-3/2})$. Esto da (5), ampliando la constante en $[1,2]$.

## 3. Agotamiento de masa y acoplamiento

Por [229, §§1 y 3](229_intervalos_temporales_cortos.md), 427fcfe431c6c163, cada evento reinicia en $-1$ el gradiente de la pendiente mayor. Si $z$ es el gradiente previo de la menor, la masa restante es $-\min(z,0)$. En particular $C_\sigma$ equivale a $z\ge0$ en ese evento. Si falla $C_\sigma$ queda masa, y ésta sólo puede disminuir con una nueva transferencia en cero. El próximo exceso positivo de la pendiente mayor coincide entonces con la próxima transferencia. Si al terminarla también queda masa, su pago es el exceso completo de la pendiente mayor.

Denoto por $B_w$ el suceso $V_w\cap\{R_{-1}(w)>0\}$. De [231, (1)] con orden uno y $\epsilon=1/8$ se usan exactamente
$$
 \Pr(B_w)\le C N^{-1/2}(w/\ell)^{7/8},\qquad
 \mathbb E[R_0(w)\mathbf1_{B_w}]
       \le C \sqrt{w/N}(w/\ell)^{7/8}\qquad (1\le w\le\ell).
$$
Para que haya dos eventos en $(0,w]$ que vacíen el sitio es necesario reponer masa después del primero. Esto exige $B_w$. La cuenta de tales eventos está acotada por $\mathbf1_{V_w}+R_0(w)\mathbf1_{B_w}$, pues cada evento de cero requiere al menos una unidad de exceso. Con $p\asymp H^{-1/2}$ y $\Pr(V_w)\le C\sqrt{w/H}$ de [229, (1)] se obtiene
$$
 P_t^\circ(C_0)\le C\left(w^{-1/2}+(w/\ell)^{3/8}\right).
$$
Para $w=\sqrt\ell$ resulta (6). Si se exige además $G_\sigma>u$, los inicios seleccionados distan entre sí más de $u$. Basta sustituir $R_0(w)$ por $1+w/u$ en la cota de la cuenta. Para $u\le w\le\ell$,
$$
 \sqrt u\,P_t^\circ(C_0,G>u)
 \le C\left(\sqrt{u/w}+\sqrt{\ell/u}\,(w/\ell)^{7/8}\right).
$$
Con $w=u(\ell/u)^{1/4}$ las potencias son $1/8$ y $5/32$ de $u/\ell$. Así se verifica (7) incluso si el evento siguiente cae después de $w$.

Tras $\sigma$, mientras no se haya pagado un exceso en cero, el gradiente mayor antes de una marca de $Q$ en tiempo relativo $s$ vale
$$
 -1+P(s)-Q(s-)+R_{-1}(\sigma,\sigma+s].
$$
Sin el último término, la primera marca con gradiente positivo es la de $L$ y el valor previo es $1+P(L)-P(\tau)=J$. Como los excesos de entrada son no negativos, en $C_0^c$ se tiene $G\le L$. Si no hubo exceso de entrada hasta $G$, coinciden los tiempos y el exceso superior tiene valor $J$. La condición adicional $C_G^c$ garantiza $Y=J$ incluso sin conocer el estado previo de la pendiente menor. Se excluyen las marcas simultáneas, un suceso nulo que sigue siendo nulo al promediar sobre eventos.

Al contar en $(0,w]$, un exceso de entrada durante los $w$ tiempos siguientes a alguna marca observada obliga a $B_{2w}$. El número de posibles marcas observadas es a lo sumo $R_0(2w)$. Dividiendo la cota de su media restringida por $wp$ se obtiene (8) con exponente $3/8$ para $1\le w\le\ell/2$. En $w=\sqrt\ell$ los costos de los dos vaciados, del exceso de entrada y de la cola de $L$ son respectivamente $O(\ell^{-3/16})$, $O(\ell^{-3/16})$ y $O(\ell^{-1/4})$. Fuera de su unión las parejas coinciden exactamente. Esto da la primera línea de (2).

## 4. Colas largas en los dos sentidos

El exceso de la cola de $G$ sobre la de $L$ queda acotado por (7) porque $G\le L$ en $C_0^c$. Para el sentido opuesto, la parte con $C_0$ cuesta a lo sumo
$$
 P_t^\circ(C_0)\Pr(L>u)
     \le C\ell^{-3/16}u^{-1/2}
     \le C u^{-1/2}(u/\ell)^{1/8}.
$$
En $C_0^c$ basta contar los eventos con $G_\sigma\le u<L_\sigma$. Para $1\le u\le\ell/2$ y $\sigma\in(0,u]$ cada uno requiere un exceso de entrada entre $\sigma$ y su sucesor, a más tardar en $2u$. Si $\sigma$ precede al primer exceso en $(0,2u]$, su sucesor es posterior a ese exceso. Por ello a lo sumo uno de los seleccionados lo precede. El costo medio de esta parte se acota por $\Pr(B_{2u})$.

Para los restantes, al suprimir $C_\sigma^c$ y $G_\sigma\le u$, la cuenta media queda acotada por
$$
 \begin{aligned}
 \mathbb E\sum_{0<\sigma\le u}
       \mathbf1_{\{R_{-1}(\sigma)>0\}}\mathbf1_{\{L_\sigma>u\}}
 &=\Pr(L>u)\mathbb E\sum_{0<\sigma\le u}
       \mathbf1_{\{R_{-1}(\sigma)>0\}}\\
 &\le\Pr(L>u)\mathbb E[R_0(u)\mathbf1_{B_u}].
 \end{aligned}
$$
La suma recorre transferencias de cero. Aquí $R_{-1}(\sigma)$ cuenta desde el inicio de la ventana. La factorización se hace **antes** de introducir $B_u$, pues la cuenta hasta $\sigma$ se conoce entonces y la de toda la ventana puede incluir información posterior. Los dos costos suman $O(N^{-1/2}(u/\ell)^{7/8})$. Al dividir por $up$ se obtiene $O(u^{-1/2}(u/\ell)^{3/8})$, suficiente para (2). Para $\ell/2<u\le\ell$ el factor $(u/\ell)^{1/8}$ es al menos $2^{-1/8}$ y bastan (5) y [230, (1)](230_retornos_y_momentos_de_palm.md), 7bcdb99df5d1d878.

## 5. Integrabilidad, intensidad y término logarítmico

Por compensación e invariancia al sucesor,
$$
 p\,\mathbb E_t^\circ Y=\Delta v,\qquad
 p\,\mathbb E_t^\circ Y^q\le\mathbb E[((\eta_0^{r+\delta})^+)^q]\le C_q .
$$
La última entrada es [216, (2) y §5](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, en la dirección de $r+\delta$, comparable con $1/\ell$ por [218, (3)](218_transporte_en_la_escala_de_euler.md). La cota para el lado positivo del gradiente es uniforme. Como $p\le1$, $p^{-1}\le C\sqrt{\ell N}$ y $J$ tiene todos los momentos, Hölder con el fallo debilitado a $\ell^{-1/8}$ cuesta
$$
 C_q\ell^{-1/8+(4\nu+5)/(8q)} .
$$
Sirve $q\ge8\nu+10$ para (3). El reemplazo $\Delta v=\sqrt{2/H}(1+O(N^{-1/2}))$ viene de [225, §1]. El factor dos del pago medio da $1/\sqrt{2H}$ para la intensidad.

En la integración truncada el término de borde es $-\sqrt\ell\,P_t^\circ(G>\ell)$, acotado por [230]. La integral en $[0,1]$ cuesta a lo sumo uno. En $[1,\ell]$ el resto de (5) es integrable con peso $u^{-1/2}$ y el de (2) cuesta a lo sumo una constante por $8(1-\ell^{-1/8})$. El término principal da $(\log\ell)/\sqrt\pi$. Para la raíz normalizada, sustituir $p\sqrt H$ por $\sqrt H\,\Delta v/2$ cuesta $O(\ell^{-1/16}\log\ell)=O(1)$. La sustitución posterior por $1/\sqrt2$ permite $O(N^{-1/2}\log\ell)$, que puede no quedar acotado en el régimen indicado. El cálculo identifica la parte $G\le\ell$. El coeficiente de las escalas superiores sigue fuera del alcance de esta prueba.
