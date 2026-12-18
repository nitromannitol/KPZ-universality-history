# Cotas supercríticas para el defecto de OSBD

Revisión de la nota del 9 de diciembre y extensión a $9/13<a<1$

NOTA PARA LOS COAUTORES · 9 DE DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

Sean $L=L(t,k)$ el máximo libre, $h_G$ la altura física, $F$ el perfil plano y $S$ el de semilla. Mantenemos el acoplamiento gráfico y escribimos

$$
\ell=t/k,\quad D=\sqrt\ell,\quad g=t+2\sqrt{tk},\quad
 Q=k/\ell,\quad \sigma=\sqrt\ell\,k^{1/3},\quad E_k=L-h_F,\quad
 \Lambda=\log(2+kt).
$$

Fijamos $k=t^{a+o(1)}$, $9/13<a<1$, y la constante de Palm $\kappa=\kappa_\infty=(\frac{1+\sqrt5}{2}+\frac{9\sqrt3}{4\pi}-\frac23)^{-1}$. En todas las afirmaciones se toman como insumos los resultados internos citados al final, en particular la prueba crítica [L] y su piso local uniforme (L).

**Cota inferior.**

Para cada $0<\epsilon<\kappa$ hay constantes positivas tales que, para $t$ suficientemente grande,

$$
\mathbb{P}\{E_k<(\kappa-\epsilon)Q\}\le C_\epsilon \exp(-c_\epsilon Q).
 \tag{1}
$$

La misma densidad $\kappa$ describe el defecto del campo, uniformemente sobre compactos, en unidades $Q$. La prueba por franjas de (1) necesita la estimación local sólo a precisión fija. Por eso la velocidad $c_\epsilon$ puede deteriorarse cuando $\epsilon\downarrow0$.

**El otro lado.**

La conclusión unilateral de A3 en [V] se extiende a

$$
\mathbb{E}(E_k-\kappa Q)_+=o(\sigma),\qquad 9/13<a<12/17 .
$$

Una concatenación da además, para todo $12/17\le a<1$ fijo y todo $0<\delta<1/10$,

$$
\mathbb{E}(E_k-\kappa Q)_+
 +\mathbb{E}(g-\kappa Q-h_F)_+
       =o\big(Q\ell^{-1/10+\delta}\big).
$$

La segunda estimación cuantifica la cota inferior para la *altura* con el centrado corregido.

**La escala de fluctuación.**

La afirmación pendiente para un exponente fijo es $(\kappa Q-E_k)_+/\sigma\to0$ en probabilidad. Se obtiene para ciertos cocientes críticos que crecen lentamente. Para una potencia fija se prueba una cota inferior para la *media* a escala $\sigma$ con el centrado termodinámico. La sección sobre los arcos da un contraejemplo al rango propuesto para el umbral de retornos. El conteo de itinerarios muestra qué estimación polinómica local bastaría.

<a id="sec-1"></a>

## 1. Cola inferior del defecto a distancia relativa fija

Sea $M$ grande, fijo durante el límite en $\ell$, y $N=\lfloor k/\lceil M\ell\rceil\rfloor$. Repartimos las filas en $N$ franjas disjuntas de alturas enteras equilibradas $m_i=k/N+O(1)$, con $m=k/N$, $s_m=Dm^{1/3}$, $w_m=\ell m^{2/3}$. Se tiene $m_i/\ell\in[M,2M]$ eventualmente, $N\sim Q/M$. Cortamos el tiempo en los puntos deterministas $t_i=\ell\sum_{j\le i}m_j$. La concatenación libre satisface

$$
L(t,k)\ge\sum_{i=1}^N L_i,\qquad L_i\ \stackrel{\mathrm{ley}}=L(\ell m_i,m_i),\qquad
 \sum_i g(\ell m_i,m_i)=g(t,k).
$$

Las $L_i$ son independientes. Por las colas bilaterales de [M, Lema 14.13], para algún $\lambda>0$, $\sup_i\mathbb{E}\exp[\lambda(g_i-L_i)/s_m]\le C$, uniformemente para $m,\ell$ grandes. Por Chernoff, para $A$ absoluto suficientemente grande,

$$
\mathbb{P}\{L<g-A Ns_m\}\le e^{-cN}. \tag{2}
$$

En la excepción investigada en (1), $h_F>L-\kappa Q$. Como $Q/(Ns_m)\to0$, salvo el evento de (2), basta considerar caminos de peso al menos $g-(A+1)Ns_m$.

El cálculo exponencial de [U, (S1)–(S2)] vale con este umbral. En la suma de Markov el factor $e^N$ pasa a $e^{(A+1)N}$. Aumentando $D_0$, salvo probabilidad $e^{-cN}$ cada itinerario competitivo en celdas de ancho $w_m$ tiene $\sum_i|z_i-z_{i-1}|\le D_0N$. Para una celda inicial dada hay a lo sumo $e^{c_{D_0}N}$ de esos itinerarios. Fijemos $\eta$ pequeño y $R$ con $D_0/R<\eta/2$. Cada itinerario tiene menos de $\eta N/2$ pasos mayores que $R$.

Por [L, (L)], aumentando $M=M_{\epsilon,R}$ y después $\ell$, la probabilidad $p$ de que falle el piso $(\kappa-\eta)m_i/\ell$ en un enlace de desplazamiento $\le R$ es tan pequeña como se desee. El evento es uniforme sobre los dos extremos en sus celdas y requiere visitar las filas interiores. Para un itinerario determinista los sucesos en franjas distintas son independientes. La probabilidad de que algún itinerario tenga $\eta N/2$ o más fallos entre sus pasos cortos es a lo sumo

$$
e^{c_{D_0}N}2^Np^{\lfloor\eta N/2\rfloor}
             \le e^{-c_\eta N}. \tag{3}
$$

Una franja virtual de duración cero tiene desplazamiento de orden $m^{1/3}$ y se descarta entre los pasos largos. Puede perderse una franja adicional por el extremo plano. En las demás franjas reemplazamos los tramos físicos por óptimos libres entre los mismos cortes, con la convención de contar una sola vez los bordes. El camino obtenido es libre y gana al menos $(1-\eta-o(1))(\kappa-\eta)Q$. Elegir $\eta$ para que este coeficiente sea mayor que $\kappa-\epsilon$ y sumar (2), (3) y el fallo de la variación prueba (1). Por ejemplo, en tiempos enteros el evento de (1) ocurre sólo finitas veces casi seguramente para cualquier sucesión con ese exponente.

<a id="sec-2"></a>

## 2. La corrección uniforme del campo en unidades del defecto

Sean $T_n,K_n$ las escalas de [M, (14.5)–(14.6)], con $K_n=T_n^{a+o(1)}$, $\ell_n=T_n/K_n$, $Q_n=K_n/\ell_n$, y $\sigma_n$ la normalización vertical de los campos. Para todo compacto $\mathcal{C}\subset\{(x,u;y,v):u<v\}$,

$$
\sup_{\substack{z=(x,u;y,v)\in\mathcal{C}\\ S\le G\le F}}
 \left|\frac{\sigma_n}{Q_n}\big(P_n(z)-B_n^G(z)\big)
                           -\kappa(v-u)\right|\xrightarrow{\mathbb{P}}0 .
 \tag{4}
$$

En particular, como $P_n$ es tenso en compactos y $Q_n/\sigma_n\to\infty$, se puede sustituir la diferencia en (4) por $-B_n^G$.

**Cola para la semilla con la constante correcta.**

Primero trabajamos en un rectángulo determinista. Escribamos $R_k=k/\ell^{9/4}\to\infty$. Para cada $\epsilon>0$ se tiene

$$
\mathbb{P}\{h_S(t,k)<g-(\kappa+\epsilon)Q\}
 \le C_\epsilon e^{-c_\epsilon R_k}+(kt)^{C}e^{-c_\epsilon\ell}.
 \tag{5}
$$

Fijamos $R_0$ grande, independiente de $\ell$, y dividimos los $k-1$ avances en $J\sim k/(R_0\ell^{9/4})$ losas equilibradas con $n_i$ avances y $m_i=n_i+1$ filas. Las duraciones son $v_i=tn_i/(k-1)$. Los kernels semilla $H_i$ son independientes porque están en intervalos temporales disjuntos y $h_S\ge\sum H_i$ por concatenación a través de la fila común. Cada caja tiene $\ell_i=v_i/m_i\sim\ell$, $q_i=m_i/\ell_i$, $m_i/\ell_i^{9/4}\to R_0$. Además $\sum q_i=Q(1+o(1))$, $\sum g_i=g+O(JD)=g+o(Q)$, $g_i=g(v_i,m_i)$. Los dos posibles valores de $q_i$ son asintóticamente equivalentes.

Sea $X_i=(g_i-H_i)/q_i$, con valor $+\infty$ para un kernel inviable. Por [L, ley crítica para la semilla],

$$
X_i\ \Rightarrow\ \kappa-R_0^{-2/3}\chi_{\mathrm{GUE}}.
$$

Por [N, N3] con exponente de cola uno, para $x$ mayor que una constante, $\mathbb{P}(X_i>x)\le C_{R_0}e^{-c_{R_0}x}+m_i e^{-\ell_i/2}$. Recortemos $Y_i=X_i\wedge\ell$. Para algún $\lambda_0>0$ fijo, $\sup_i\mathbb{E} e^{2\lambda_0(Y_i)_+}<\infty$, integrando la cola hasta $\ell$ y eligiendo $\lambda_0$ pequeño. La probabilidad de que algún recorte altere una losa es $(kt)^C e^{-c_{R_0}\ell}$. Por integrabilidad uniforme convergen las transformadas $\mathbb{E} e^{\lambda Y_i}$ para $0<\lambda<\lambda_0$. Si $R_0$ es suficientemente grande, la media del límite es menor que $\kappa+\epsilon/4$. En consecuencia, existe $\lambda>0$ con $\log\mathbb{E} e^{\lambda Y_i}<\lambda(\kappa+\epsilon/2)$ para $\ell$ grande. La misma cota, con una holgura arbitrariamente pequeña, vale al multiplicar $Y_i$ por $q_i/(Q/J)=1+o(1)$, usando el mismo momento exponencial. Chernoff para esas variables independientes y la superaditividad prueban (5).

Por [M, Lema 14.13], $\mathbb{P}\{L>g+\epsilon Q\}\le C e^{-c\epsilon Q/\sigma}$. Con (5) se obtiene una cola superpolinómicamente pequeña para $L-h_S>(\kappa+2\epsilon)Q$ en cada exponente fijo considerado. El otro lado se sigue de (1) para $F$. El orden en $G$ es simultáneo.

**Todos los rectángulos de un compacto.**

Sus duraciones y números de filas son $V=T_n(v-u)+O(T_nK_n^{-1/3})$ y $m=K_n(v-u)+O(1)$, uniformemente. Así $m^2/V=Q_n(v-u)(1+o(1))$, y los exponentes en las cotas de probabilidad anteriores crecen como potencias positivas de $T_n$, uniformemente. Discretizamos las dos coordenadas de tiempo físico en una malla de paso $1/K_n$ y conservamos los extremos de fila enteros. El número de pares a considerar es polinómico. Para mover los extremos al par exterior o interior de la malla, las diferencias de pesos libres están acotadas por el número total de marcas en las dos bandas de borde. En cada banda, contando todas las filas de la región del compacto, la media de Poisson es $O(1)$. Con Chernoff y una unión polinómica, el máximo de esas cuentas es $o_{\mathbb{P}}(Q_n)$. Para el piso del defecto se compara el libre interior con el plano exterior. Para el techo se compara el libre exterior con la semilla interior. La monotonía de estos dos kernels en la ampliación del intervalo temporal y la cota de borde para el libre justifican ambas comparaciones, incluso si alguna semilla de la malla fuera inviable en el evento excepcional de (5). Esto demuestra (4).

<a id="sec-3"></a>

## 3. El núcleo cuantitativo, el pegado superior y los retornos

**Versión de A1 suficiente para el pegado.**

Sean $T=\lfloor\ell^{1/5}\rfloor$, $H=\lfloor\ell^{2/5}\rfloor$, con $k=t^{a+o(1)}$ y $0<a<1$ fijo. Sean $|n-H|+|n'-H|\le C\sqrt{H\Lambda}$, $n\ge n'$ y $0\le b\le n-n'$. Dados la supervivencia, los conteos exteriores $n,n'$ y $I_H=b$, la distancia en variación total en $[0,T]$ a la transformada por $h$ es a lo sumo

$$
C'\left(\Lambda\sqrt{T/H}+T^{3/2}\Lambda^{5/2}/H\right)+O((kt)^{-10}).
 \tag{A1′}
$$

Estas escalas satisfacen $T\gg\Lambda$, $H\gg T\Lambda$ y $H\le t$. En el enunciado más general de la nota, el argumento de cola sobre $\{|P_T-T|\le C\sqrt{T\Lambda}\}$ requiere corrección: ya en $T=1$ la cola por encima de $C\sqrt\Lambda$ decae como $\exp[-O(\sqrt\Lambda\log\Lambda)]$. Asimismo, la hipótesis sobre $T^{3/2}\Lambda^{5/2}/H$ no implica en general $T^3/H^2=O(\Lambda\sqrt{T/H})$. La siguiente demostración evita ese término.

Escribimos $p_v(z)=e^{-v}v^z/z!$, $\Delta(z)=\prod_{a<b}(z_a-z_b)$ y ponemos $p_v(z)=0$ si $z<0$. Sean $x=P_T$, $y=Q_T$ e $(i,j)$ el estado a tiempo $T$. En una trayectoria viva, $i,j\ge0$ e $i+j=x-y$. Se puede restringir a $|x-T|+|y-T|+i+j\le L_0=C_0\sqrt{T\Lambda}$, con error $O((kt)^{-10})$ bajo $\mathbb{P}_o^h$: la densidad sobre los tres Poisson es $\mathbf{1}_{\{\zeta>T\}}h(i,j)/2\le C(1+x)^2$ y basta aplicar Chernoff y Cauchy–Schwarz, elevando $C_0$. Denotemos $G=H-T$.

Según el lema terminal de [L], el denominador $K_H^b(o;n,n')$ es la suma de $B_H(z)=H^{-3}\Delta(z)\prod_a p_H(z_a)$ con

$$
z_1=n+2,\qquad z_2=n'+b+1,\qquad 0\le z_3\le n'.
$$

En el numerador los dos determinantes llevan los orígenes $u^+=(i+j+2,i+1,0)$, $u^-=(i+j+1,i,0)$ y traslaciones uniformes $v=z-c\mathbf{1}$, con $c=y,y+1$ respectivamente. Si $i=0$ desaparece el segundo determinante. Para $z_3\ge c$, el cociente de cada sumando por $B_H(z)$ es

$$
\left(\frac HG\right)^3\prod_{a=1}^3
 \frac{p_G(z_a-c)}{p_H(z_a)}\
 \frac{s_\lambda(v\mid 0,1,\ldots)}{G^{|\lambda|}},
 \qquad \lambda=u-(2,1,0).
 \tag{A4}
$$

Se obtiene por el determinante de factoriales descendentes y $\Delta(z-c\mathbf{1})=\Delta(z)$. Escribimos $d_u=s_\lambda(1,1,1)=\Delta(u)/2$ para la dimensión ordinaria y $L=|\lambda|=O(1+L_0)$.

Primero mantenemos $z_3\ge H-C_2\sqrt{H\Lambda}$, con $C_2$ suficientemente grande en función de $C$ y de la potencia del error. En esta región los tres $\delta_a=z_a-H$ son $O(\sqrt{H\Lambda})$. Para comparar las masas Poisson por Stirling, usemos $\Psi(v,s)=(v+s)\log(1+s/v)-s$. A lo largo del segmento entre $(H,\delta_a)$ y $(G,\delta_a-c+T)$ se tiene $|\partial_v\Psi|\le C\Lambda/H$ y $|\partial_s\Psi|\le C\sqrt{\Lambda/H}$. El prefactor $\log(z_a/(z_a-c))/2$ cuesta $O(T/H)$ y el error de Stirling es $O(H^{-1})$. Así,

$$
\left|\log\frac{p_G(z_a-c)}{p_H(z_a)}\right|
 \le C\big(T\Lambda/H+(1+L_0)\sqrt{\Lambda/H}\big).
$$

Al aumentar $c$ en una unidad la razón entre las dos masas es exactamente $(z_a-c)/G=1+O(\sqrt{\Lambda/H})$.

Sea $m_c=(v_1+v_2+v_3)/(3G)$ y escribamos $v_a/G=m_c(1+\eta_a)$, con $\sum_a\eta_a=0$, $|m_c-1|+\max_a|\eta_a|=O(\sqrt{\Lambda/H})$. En la fórmula de tableaux semiestándares del Schur factorial, cada factor, después de extraer $Gm_c$, es $1+\eta_e+O((1+L)/H)$; el índice de contenido es acotado por $L+3$. El promedio del término lineal $\sum_{\square}\eta_{e(\square)}$ sobre los tableaux es cero: el carácter ordinario es simétrico y homogéneo de grado $L$. Puesto que $L\sqrt{\Lambda/H}=o(1)$ en nuestras escalas, el desarrollo del producto y el promedio dan

$$
G^{-L}s_\lambda(v\mid 0,1,\ldots)
   =d_u m_c^L\big[1+O((1+L)^2\Lambda/H)\big].
$$

El factor de contenido se absorbió en $O(L(1+L)/H)$; no hace falta calcular su media.

En (A4) llamemos $D_+$ y $D_-$ al producto de los factores comunes de Poisson, $(H/G)^3$ y $m_c^L$ para los dos signos, antes de multiplicar por $d_{u^\pm}$. Entonces $D_+=1+O(\Lambda\sqrt{T/H}+T\Lambda/H)$. Además $D_-/D_+=1+O(\sqrt{\Lambda/H}+(1+L_0)/H)$: se usan las tres razones exactas anteriores, $m_{y+1}=m_y-1/G$ y que los dos grados difieren en dos. Puesto que $d_{u^+}-d_{u^-}=h(i,j)/2$ y $d_{u^-}/h(i,j)\le i$, dividir la diferencia de los sumandos por $B_H(z)h(i,j)/2$ da uno con error

$$
O\!\left(\Lambda\sqrt{T/H}+(1+L_0)^3\Lambda/H\right).
$$

En particular, el error de aproximar el factor común $D_+$ no se multiplica por $i$.

Para retirar el corte en $z_3$, basta en el denominador el punto $z_3^*=\min(n',\lfloor H\rfloor)$, cuya masa contiene $\Delta(z)\ge1$ y $p_H(z_3^*)\ge H^{-1/2}e^{-C_3\Lambda}$ por Stirling. En el numerador, con $0\le z_3-c<H-C_2\sqrt{H\Lambda}-c$, la expansión en tableaux, en valor absoluto, da

$$
G^{-L}|s_\lambda(v\mid 0,1,\ldots)|\le
 d_u \big(1+C\sqrt{\Lambda/H}+C(1+L)/H\big)^L\le C d_u .
$$

En efecto todas las coordenadas normalizadas están entre cero y el máximo de las dos primeras, y el desplazamiento de cada factor tiene tamaño $O((1+L)/H)$. Las dos primeras masas Poisson tienen las mismas razones acotadas que antes. Quedan $\Delta(z)\le C H^3$, una dimensión polinómica en $H$ y la cola de la tercera coordenada, $\mathbb{P}(\mathrm{Poi}(G)\le H-C_2\sqrt{H\Lambda}-c)\le e^{-c_1 C_2^2\Lambda}$. Las mismas cotas más simples valen para la cola del denominador. Con $H\le t$ se absorben todos los factores polinómicos y el costo $e^{C_3\Lambda}$ aumentando $C_2$. Los puntos con $z_3<c$ no contribuyen al determinante trasladado. Tras sumar y dividir por el denominador resulta la cota anunciada para la densidad en la región típica. Para el resto se usa $\mathrm{TV}=\mathbb{E}_o^h[(1-f)_+]$, donde $f$ es la densidad condicionada respecto de $\mathbb{P}_o^h$. Esto prueba (A1').

**Consecuencia para la cota superior A2.**

Tomemos $B=C_1\Lambda$, $\delta_t=\ell^{-1/10}$ e $I=[\delta_t k,(1-\delta_t)k]$ en etiquetas enteras. Por $C_I$ entendemos los saltos de dos filas con centro en $I$ y su ventana temporal característica retenida. Con la notación del enunciado,

$$
\mathbb{E}[(E_k-\kappa_\infty C_I)_+]=o(\sigma),
 \qquad \frac9{13}<a<\frac{12}{17}. \tag{A2′}
$$

Indicamos los controles que permiten que el borde dependa de $t$. Para $r_h=\min(h,k-h+1)$ se tiene $\delta_t k\gg \sqrt{k}\Lambda^4$. En las ventanas $W_h$ de [2, sec. 2] valen los dos aspectos característicos y $|W_h|\le C\ell k^{1/6}\sqrt{r_h}\Lambda^C$. Con la fibra de tamaño $n_f=\lceil C\Lambda^2\rceil$, [2, (6), pp. 9–11] da $Cn_f^2\Lambda^C/r_h$ para el fallo del tubo. La suma usa

$$
\sum_{h:r_h\ge\delta_t k-O(1)} |W_h|/r_h
      \le C\ell k^{2/3}\Lambda^C .
$$

En la parte de [U, sec. 1] con brecha futura $g<D$ se usa la repulsión $Cz^3/((k-h+1)D^3)$ en lugar de $Cz^3/(kD^3)$; la misma suma sirve pues $k-h+1\ge r_h$. Con los dos ceros del pasado y las estimaciones de [U] se obtiene en ambos casos masa irregular $O(k^{2/3}\Lambda^C/\ell)$. La comparación de pendientes en esas ventanas es uniforme para $r_h\ge\sqrt k\Lambda^4$. Los cocientes de composiciones de [U] para los huecos centrales en las dos fibras dan fallo relativo $O(n_f H/D)$ al exigir ambos huecos mayores que $10H$. Por consiguiente el número medio de saltos descartados por estos datos es a lo sumo

$$
C\Lambda^C (QH/D+k^{2/3}/\ell).
$$

Se usó $\mathbb{E} C_I=O(Q)$, que ya se obtiene con test constante en la fórmula de flujos de [U], sin estimar las fluctuaciones de $C_I$. Sobre el suceso regular de [C], las contribuciones de reparación en las filas descartadas están acotadas por $C\Lambda$ por racha aislada: la espera hasta la primera marca se controla en $O(\Lambda)$ y el incremento del perfil del sucesor también. El complemento excepcional se trata por los momentos del número de marcas y las colas de [C, N]. Esto evita perder una raíz cuadrada al convertir las excepciones en costo. Las rachas múltiples y las filas exteriores a $I$ aportan, con [C, secs. 2–4] y [N, N2],

$$
O(\delta_t Q)+O\!\left(\Lambda^C
       [\sqrt k+k^{3/4}/D+k/\ell^{3/2}+1]\right).
$$

En el mecanismo de [L, secs. 5–6], los dos huecos $>10H$ producen los dos blindajes medibles: en el suceso regular los incrementos en cada semiventana son $H+O(\sqrt{H\Lambda}+\Lambda)$. Los tres relojes físicos y sus cuatro totales se usan en la desintegración de Mecke. Las visitas de las filas exteriores que quedan fuera del tramo reemplazado se conservan ya que $T\ll H$ y $H\gg \Lambda$. En la ley libre transformada, para $m\ge0$ se tiene

$$
\mathbb{P}_o^h(\inf_{u\ge T}J_u\le m)\le C(m+1)/\sqrt T .
$$

En efecto, trasladar el armónico $h$ a $j-m-1$ y detener al entrar en $j\le m$ da desde $j>m$ una probabilidad de entrada a lo sumo $1-h(i,j-m-1)/h(i,j)\le 2(m+1)/(j+1)$; para $j\le m$ sirve la cota trivial. En [L, sec. 4] se prueba $\mathbb{E}_o^h[(J_T+1)^{-3/2}]\le C T^{-3/4}$. Sea $f$ el puntaje truncado superior del pegado, $d_{r,T}\wedge B$ cuando hay una primera marca futura antes de $T$, y cero si falta. Al comparar su media $\bar f$ con la del mínimo en horizonte infinito, el exceso es a lo sumo $C B(B+1)/\sqrt T$ más una cola exponencial en $B$. No se necesita afirmar que $\bar f-\kappa_\infty$ es no negativo: la truncación de la altura y el indicador de la primera marca pueden reducir esa media. La falta de una marca futura antes de $T$ se descarta en el ambiente físico con la regularidad de los tiempos de espera, pues $T\gg\Lambda$. En particular $\bar f\le\kappa_\infty+C\Lambda^2/\sqrt T$.

Para $S=\sum_{C_I}(f-\bar f)$, el test $\tanh(S/\sigma)$ de [L, sec. 6] da

$$
\mathbb{E}[(S/\sigma)\tanh(S/\sigma)]
 \le C\left(B^2Q/\sigma^2+B\,\mathbb{E} C_I^{\mathrm{malo}}/\sigma+
             B Q\,\mathrm{TV}/\sigma\right).
$$

Los puntajes de los saltos remotos se calculan con los tres relojes físicos, de modo que al retirar las cinco etiquetas vecinas la variable de prueba es exterior en la fibra buena. La primera fracción proviene de la constante de Lipschitz de $\tanh$ y la última usa (A1'). Todas las cotas anteriores son $o(1)$ después de la normalización correspondiente: $Q\ell^{-1/10}/\sigma=t^{34a/15-8/5+o(1)}$, $k^{3/4}/(D\sigma)=k^{5/12}/\ell$ y $Q/\sigma^2=t^{7a/3-2+o(1)}$. Los márgenes son estrictos. La desigualdad $|x|\le\eta+x\tanh(x)/\tanh(\eta)$ implica $\mathbb{E}|S|/\sigma\to0$. El pegado de [L] prueba (A2').

**El retorno físico en la reducción inferior.**

En la ley condicionada de cualquier fibra buena anterior, para $1\le T_0\le U\le H/4$ y un umbral entero $b\ge0$, la comparación en variación total hasta $U$ da directamente

$$
\mathbb{P}\{\exists v\in[T_0,U]:J(v)\le b\mid\text{datos},\,B(r,s)=2\}
 \le C(b+1)/\sqrt{T_0}+\mathrm{TV}(U,H). \tag{A5}
$$

La prueba de (A1') también vale para $U=\ell^u$, $H=\ell^{2/5}$, con $0<u<4/15$; los tres usos de pequeñez son $U\gg\Lambda$, $\Lambda\sqrt{U/H}=o(1)$ y $U^{3/2}\Lambda^{5/2}/H=o(1)$. Por ejemplo, si $\xi=(13a-9)/(6(1-a))$, $T_0=\ell^\tau$, $b=\ell^\beta$ y $0<\tau\le u$, el aporte de estos retornos multiplicado por $BQ/\sigma$ es $o(1)$ si

$$
\beta<\tau/2-\xi,\qquad
 u<\min\{2/5-2\xi,\ (2/3)(2/5-\xi)\}.
$$

Esta comparación controla el retorno *en el intervalo indicado*. A partir de $U$ se necesitan otras estimaciones. En el tramo temprano de [L, sec. 4], incluso una mejora del exponente de Hölder hasta $1/2-\epsilon$ cobra la probabilidad libre elevada a esa potencia; para $T=\ell^\tau$ la contribución modelada por ese factor requiere $(Q/\sigma)[(b_0+1)/\sqrt T]^{1/2-\epsilon}=o(1)$ con margen para los logaritmos. Las cotas de continuación de [L] para los datos macroscópicos fuerzan una fracción $o(1)$, sin la tasa $o(\sigma/Q)$ requerida aquí.

Hay una obstrucción directa al rango de $b_0$ de la nota. Tómese, por ejemplo, $b_0=\lfloor t^{0.08}\rfloor$ y $T\asymp\ell^{2/5-\eta}$ con $\eta>0$ fijo y pequeño. Para cada $9/13<a<7/10$ se cumplen $B\le b_0\ll D$ y $b_0\ll t^{2-8a/3}/\Lambda^3$, pero $b_0\gg\sqrt{T\Lambda}+\Lambda$. En cualquier salto seleccionado se tiene $0\le J(v)\le P(v)-Q(v)$. En los cortes interiores de la mitad central, [M, Lema 9.2] acota simultáneamente $P(v)-Q(v)$ por $C(\sqrt{T\Lambda}+\Lambda)$ para $T\le v\le 2T$, en ambos lados: los términos lineales de los dos conteos se cancelan. Todos estos intervalos contienen una marca central, salvo probabilidad menor que cualquier potencia de $(kt)^{-1}$, por la cota de vacío de Poisson y una malla temporal de paso uno. Así falla (G1) en *todos* los saltos centrales retenidos con probabilidad tendiente a uno. Por el conteo de [U] son de orden $Q$. La reducción geométrica por arcos puede utilizarse con hipótesis de retorno suficientes, pero el descarte de (G1) a costo $o(\sigma)$ no se sigue con el rango de umbrales anunciado.

<a id="sec-4"></a>

## 4. El conteo a escala de fluctuación y el test exponencial

**A3 como consecuencia de A2.**

La Proposición 1 de [2, p. 1] da

$$
\mathbb{E}|N^{\mathrm{pp}}-kp|=o(\sigma),\qquad
  p=(1+\sqrt\ell)^{-2},\qquad 9/13\le a<3/4 .
$$

Aquí $N^{\mathrm{pp}}$ cuenta las filas omitidas por la canónica en el mismo entorno. Cada salto de dos filas omite una fila diferente. Por tanto $C_I\le N^{\mathrm{pp}}$ en cada realización, aun con el recorte temporal o espacial de la nota. Como $kp\le Q$, resulta

$$
\mathbb{E}(E_k-\kappa_\infty Q)_+
 \le \mathbb{E}(E_k-\kappa_\infty C_I)_+
       +\kappa_\infty\mathbb{E}|N^{\mathrm{pp}}-kp| .
$$

La conclusión de A3 vale en todo el rango en que se pruebe A2 dentro de $9/13<a<3/4$. En particular, si A2 se establece hasta $12/17$, la conclusión de A3 llega al mismo extremo abierto. El cálculo de la propuesta por fibras crecientes sí requiere una modificación. [2, (6), pp. 9–10] da para el fallo del tubo una masa de pivotes integrada $O(\ell k^{2/3}n^2\Lambda^C)$; la potencia $n^{3/2}$ es la estimación por nivel, antes de sumar niveles y dividir por $\lceil\sqrt n\rceil$. Combinando esa cota con $Cn^5p^2$ de [U] se obtiene potencia $n^7$ y, en aquel cálculo, la restricción $\gamma<(9-11a)/(42(1-a))$. No se necesita ese cálculo para la conclusión unilateral.

**La variable exterior de B1.**

En una marca ensayada de Mecke $(h+2,s)$ escribimos $r=h+1$, $a_0=s-H$, $b_0=s+H$. Fijamos el exterior de [L, sección de concentración], los cuatro totales de $h,h+2$ en las dos semiventanas y, además, los dos estados $I_H^-,I_H^+$. Trabajamos en la fibra seleccionada en que la marca produce el salto y el salto es bueno. Por la uniformidad en los estados terminales de la cota de variación total, para cualquier función $0\le f\le B$ de los relojes iniciales en esta fibra se conserva la cota de su error de media. Para dos lados se debe usar la cota de variación total *del producto*, o hasta el doble de la cota unilateral. La estimación exponencial que sigue admite también esa segunda interpretación con las constantes de la nota, como se comprueba abajo.

La canónica es fija antes de $a_0$ y después de $b_0$, y en ese tramo va de $h$ a $h+2$ con único salto a tiempo $s$. La suma de pesos de todo el tramo central es fija por los dos totales externos correspondientes y la marca de Mecke. Éstas son las conclusiones de [L]; para la penalización hace falta identificar también los *indicadores de blindaje* de los otros saltos.

Todos los $A_j(b_0)$ con $j\le h+2$ quedan fijos. Para $j<h$ se conocen desde el exterior. Para $j=h$ se usa el primer blindaje y el total del reloj. Para $j=h+2$ se usa el peso del prefijo canónico hasta $b_0$, ya fijo. Finalmente,

$$
A_{h+1}(b_0)=A_h(s)+Q^+(H)+I_H^+.
$$

En efecto $A_{h+1}(s)=A_h(s)$ en el salto seleccionado: un prefijo más largo se podría prolongar con la marca de $h+2$ en $s$ y el sufijo de la canónica; las filas anteriores no tienen una marca simultánea en $s$. La evolución de la fila intermedia desde $s$ es la de $T_{N^+}Q^+$. Análogamente están fijos todos los $C_j(a_0)$ con $j\ge h$. En particular $C_{h+1}(s-)=C_{h+2}(s-)$ por el mismo empalme; su evolución hacia atrás utiliza $I_H^-$. Se excluye la marca central de los relojes transformados, conforme a [P].

Sea ahora otro salto en $s'$ de $h'$ a $h'+2$ con $h'>h+2$, y sean $a'=s'-H$, $b'=s'+H$. Necesariamente $s'>b_0$. Sus cuatro totales y su blindaje del futuro sólo miran filas superiores disjuntas de la terna ensayada. Para comprobar su blindaje del pasado, si la canónica no ha recogido ninguna marca de $h'$ antes de $a'$, entonces $A_{h'}(a')>A_{h'-1}(b')$ falla. En efecto, por el argumento de anclas de [L], esa desigualdad fuerza a cualquier prefijo óptimo anterior a $s'$ en la fila $h'$ a haber entrado, con marca, antes de $a'$. El prefijo de la canónica es uno de ellos. La presencia de esa marca se lee en el esqueleto fijo. Si sí la hay, $a'\ge b_0$ y $A_{h'}(a')$ es exactamente el peso del prefijo canónico, también fijo.

Para calcular $A_{h'-1}(b')$ basta restringirse a prefijos que pasan a tiempo $b_0$ por una etiqueta $j\le h+2$. En efecto, si un prefijo maximizador $\xi$ pasa allí por encima de la canónica, se cruzan antes del salto de $s'$: la canónica llega a $h'$ antes de dicho salto y $\xi$ permanece siempre en filas $\le h'-1$. En el grafo de tiempos de las marcas y filas se completa cada camino con desplazamientos verticales de peso cero. En un vértice de cruce los dos prefijos tienen el mismo peso óptimo desde el origen. Intercambiarlos conserva la optimalidad y produce el prefijo requerido. Por la programación dinámica restringida en $b_0$, el valor sólo depende de $A_j(b_0)$ para $j\le h+2$ y de los relojes exteriores posteriores a $b_0$. Es, por tanto, fijo. Para saltos anteriores con $h'<h-2$ se invierten filas y tiempo y se emplean los $C_j(a_0)$ para $j\ge h$. Este argumento sólo usa que la canónica es máxima al intercambiar los prefijos o sufijos.

Quedan así fijos el conteo de saltos, sus puntajes crudos y sus indicadores de fallo de blindajes y totales para todos los centros con $|r'-r|>2$. Como en [L], no hay otro salto dentro del tramo local. Al retirar los restantes centros, en la fibra terminal seleccionada la variable penalizada $Z_{\mathrm{ext}}$ es exterior y $|Z-Z_{\mathrm{ext}}|\le25 B$ para las dos penalizaciones de B1. Éste justifica el paso de Mecke para los mismos blindajes de la propuesta. Fijar sólo el esqueleto, sin los estados terminales ni el intercambio de prefijos, dejaría pendiente la mensurabilidad de los otros indicadores de fallo.

**Constante de la cola.**

Sea $e$ la cota *unilateral* de variación total, $4Be\le\varepsilon/4$, $\varepsilon\le B$, $\delta=\varepsilon/(4B)$. Bajo el acoplamiento de los dos puentes terminales su error de media respecto de la ley producto es a lo sumo $2Be$. Con $F(v)=\mathbb{E}\exp(vZ)$, el cálculo de Mecke en las fibras anteriores da para $0\le v\le\lambda=\varepsilon/(200B^2)$

$$
F'(v)\le q\big\{2e^{25vB}(25vB^2+2Be)+B\delta\big\}F(v).
$$

Se absorben los dos excesos en las penalizaciones porque $e^{25vB}(25vB^2+2Be)\le B$ allí. Usando $e^{1/8}\le8/7$ y Markov, el coeficiente positivo que se resta en el exponente, en unidades de $\lambda\varepsilon q$, es a lo sumo

$$
e^{1/8}\big(25\lambda B^2/\varepsilon +4Be/\varepsilon\big)
       +B\delta/\varepsilon
 \le (8/7)(1/8+1/4)+1/4=19/28.
$$

Queda al menos $(9/28)\lambda\varepsilon q\ge\varepsilon^2 q/(800B^2)$ de exponente negativo. Así se recupera B1 como cota de probabilidad de la intersección con los dos controles de conteo. Para convertirla en probabilidad condicional dado ese control hay que dividir por su probabilidad.

**Consecuencia en ley para la altura.**

En $9/13<a<12/17$, $\mathbb{E}(E_k-\kappa Q)_+=o(\sigma)$ da, por el acoplamiento con $L$, el límite libre y [M, Teo. 3.3],

$$
\limsup_{t\to\infty}\mathbb{P}\!\left\{
       \frac{h_{G_t}(t,k)-(g-\kappa Q)}{\sigma}\le x
                 \right\}\le F_{\mathrm{GUE}}(x),\qquad x\in\mathbb{R},\quad S\le G_t\le F .
$$

En efecto, el piso probabilístico es el libre centrado menos $(E_k-\kappa Q)_+/\sigma$ y el error semilla–plano. Se toma $x+\eta$ en el libre y se hace $\eta\downarrow0$. El signo del defecto y el de la altura son opuestos.

**Propagación cuantitativa de la cota inferior para la altura.**

Sea ahora $12/17\le a<1$ fijo. Para todo $0<\delta<1/10$ vale

$$
\mathbb{E}(g-\kappa Q-h_F)_+ + \mathbb{E}(E_k-\kappa Q)_+
       =o(Q\ell^{-1/10+\delta}). \tag{6}
$$

Elegimos $9/4<p<12/5$ con $2p/3-3/2>1/10-\delta$. Dividimos $k$ en $J\sim k/\ell^p$ enteros equilibrados $m_i$ y $t$ en duraciones $v_i=\ell m_i$. Es importante que el exponente local $p/(1+p)$ esté estrictamente entre $9/13$ y $12/17$, incluso al empezar en $a=12/17$. En la representación reflejada de [S, (S1)], el óptimo plano empieza en la primera fila y puede terminar antes de la última. En la losa siguiente se inicia una copia plana reflejada en la fila donde terminó la anterior. Su ley es la de $h_F(v_i,m_i)$ y es independiente de las anteriores por incrementos independientes e invariancia en filas. La concatenación usa a lo sumo $\sum_i(m_i-1)+1\le k$ filas. Esto da un piso estocástico por la suma de alturas planas independientes.

Ponemos $g_i=v_i+2\sqrt{v_i m_i}$, $q_i=m_i/\ell$ y $\sigma_i=Dm_i^{1/3}$. Por el techo del defecto recién probado y [M, Lema 14.13],

$$
\mathbb{E}(g_i-\kappa q_i-h_F(v_i,m_i))_+
 \le\mathbb{E}(g_i-L_i)_+ +\mathbb{E}(E_{m_i}-\kappa q_i)_+
 \le C_p\sigma_i .
$$

Los centros se suman exactamente. La parte positiva es subaditiva y $\sum_i\sigma_i=O(Q\,\ell^{3/2-2p/3})=o(Q\ell^{-1/10+\delta})$. Para recuperar el defecto se suma $\mathbb{E}(L-g)_+=O(\sigma)$, dominado por el mismo presupuesto pues $k/\ell^p\to\infty$. Así resulta (6). Para los perfiles intermedios la cota de altura se hereda en probabilidad por [M, Teo. 3.3]. Se reserva el enunciado de media para el perfil plano, finito en cada realización.

<a id="sec-5"></a>

## 5. Qué aporta el corte en marcas comunes

Los extremos virtuales permiten escribir $E_k=\sum_j\Delta_j$, con $\Delta_j\ge0$ por optimalidad de cada tramo libre entre sus extremos. Las filas a las que se aplica el cobro deben ser visitadas por el óptimo físico. Para el perfil plano esto requiere controlar el extremo libre. En el suceso que importa para el piso, $E_k\le(\kappa+1)Q$. Si se omitiera el segmento inicial completo de $\lfloor\delta_t k\rfloor$ filas, la altura quedaría dominada por un libre de $k-\lfloor\delta_t k\rfloor+O(1)$ filas. Su forma pierde al menos $c\delta_t kD\gg Q+\sigma$ frente a $g$. Las colas de [M, Lema 14.13] en ambos rectángulos excluyen ese evento con probabilidad tendiente a cero, de hecho menor que toda potencia de $t^{-1}$ con los parámetros de A2. La orientación reflejada da el mismo control en el extremo final.

Sea $r$ un centro visitado y bueno en el sentido (G1)–(G3) de [V]. Sus visitas pertenecen a un mismo arco ya que la canónica omite $r$ y las etiquetas de la otra cadena están ordenadas. En el arco de déficit $\Delta_j<b_0$, se injerta únicamente el tramo físico en la canónica y se usa (G1) con el déficit de *esa cadena injertada*. Las desigualdades de inserción de [P, Lema 6] localizan todas las visitas en $[s-T,s+T]$. Los dos huecos (G2) y las dos marcas (G3) dan, para la cadena injertada y la canónica, una marca de la fila $r-1$ anterior a la visita y otra de la fila $r+1$ posterior. En el tramo tomado del óptimo físico, toda marca exterior compatible se recoge por maximalidad. Si la marca de anclaje cae fuera del tramo injertado, el extremo correspondiente del arco ya está más cerca de la visita. Si cae en él, es común a los dos caminos originales y, al haber cortado en todas las marcas comunes, sólo puede estar en su borde. De esta forma queda aislado el centro y se obtiene $\Delta_j\ge f_{r,T,B}$ con la convención de score de [V]. El argumento evita atribuir al camino físico entero el déficit $\Delta_j$ del injerto.

Escribiendo $F_j=\sum_{r\ {\rm bueno\ en}\ j}f_{r,T,B}$, la identidad algebraica exacta es

$$
E_k-\sum_j F_j=
       \sum_j(\Delta_j-F_j)_+-
       \sum_{j:\Delta_j\ge b_0}(F_j-\Delta_j)_+ .
$$

Controlar la última suma por $o_{\mathbb{P}}(\sigma)$ es *suficiente* una vez controlada la suma marcada a esa escala. Deducir su necesidad requeriría controlar también la primera suma: un excedente en otro arco puede compensar el ahorro. Además, (A5) y el ejemplo $b_0=\lfloor t^{0.08}\rfloor$ de la sección 3 muestran que la reducción probabilística a la última suma necesita una estimación adicional incluso antes de tratar los arcos grandes.

<a id="sec-6"></a>

## 6. Selección de franjas, forma termodinámica y borde de la ventana

**Un conteo que admite colas polinómicas.**

En una partición en $N$ franjas independientes escribamos $z_0=0,z_1,\ldots,z_N\in\mathbb{Z}$ para los índices transversales de celdas. Usamos la restricción $\sum_i|z_i-z_{i-1}|\le D_0N$ de [U, (S2)], con $D_0$ fijo en este párrafo. Sea $U_i(v,w)\in[0,1]$ una pérdida de precisión asignada a la pareja completa de celdas $v,w$ en la franja $i$. Toda la familia de una franja puede tener dependencias arbitrarias; las familias de franjas distintas son independientes. Podemos asignar $U_i=0$ en pasos que se tratarán por separado. Pongamos $p(u)=\sup_{i,v,w}\mathbb{P}(U_i(v,w)>u)$. Entonces

$$
\mathbb{E}\sup_{\sum|\Delta z|\le D_0N}
      \frac1N\sum_{i=1}^N U_i(z_{i-1},z_i)
 \le C_{D_0}\int_0^1 p(u)^{1/3}\,du. \tag{SC}
$$

Es la forma integrada del conteo de listas de celdas marcadas utilizado en las estimaciones de varianza del proyecto *Una mejora logarítmica para la varianza del defecto en OSBD*, (SL1).

En efecto, si a un nivel $u$ un itinerario contiene $j$ enlaces marcados, registramos sus $j$ índices crecientes y, en orden temporal, los $2j$ índices de las celdas de entrada y salida. La sucesión registrada, partiendo del cero, tiene variación total a lo sumo $D_0N$ por la desigualdad triangular, incluso si dos de sus coordenadas son iguales. Hay a lo sumo

$$
\binom Nj 2^{2j}\binom{\lfloor D_0N\rfloor+2j}{2j}
       \le [C_{D_0}(N/j)^3]^j
$$

listas posibles. Para una lista fija los $j$ sucesos tienen probabilidad conjunta a lo sumo $p(u)^j$. Por tanto, si $J_u$ es el número máximo de marcas que puede recoger un itinerario admisible,

$$
\mathbb{P}(J_u\ge j)\le
     \min\{1,[C_{D_0} p(u)(N/j)^3]^j\}.
$$

Escribamos $x=C_{D_0}^{1/3}Np(u)^{1/3}$. Para $x\ge 1/2$, la suma de las colas hasta $2x+1$ es $O(x)$ y el resto está acotado por una serie geométrica. Para $x<1/2$ la suma es a lo sumo $\sum_{j\ge1} x^{3j}=O(x^3)$. De aquí $\mathbb{E}J_u\le C_{D_0} Np(u)^{1/3}$. Al integrar se obtiene (SC), porque el supremo de las integrales está acotado por la integral de los supremos.

Si $\sup\mathbb{E}U_i\le v$, (SC) da $O_{D_0}(v^{1/3})$ por Markov e integración de $u^{-1/3}$. Si $\sup\mathbb{E}U_i^2\le v^2$, da $O_{D_0}(v^{2/3})$ integrando $u^{-2/3}$. Por ejemplo, para un déficit de caja dividido por $q=m/\ell$, truncado en $[0,1]$ y con desviación media $O(q^{-1/2})$ *uniforme para toda la pareja de celdas*, basta $q\gg(Q/\sigma)^6$ para que la suma de esas pérdidas sea $o_{\mathbb{P}}(\sigma)$ cuando $Nq\sim Q$. Con desviación cuadrática media $O(q^{-1/2})$ basta $q\gg(Q/\sigma)^3$. Ambas implicaciones utilizan Markov después de (SC). Si se estiman únicamente pasos $|z_i-z_{i-1}|\le R$, el costo de los restantes, para pérdidas unitarias, es a lo sumo $D_0N/R$; a esta precisión importa el tamaño de $R$ y la uniformidad de la cota local al aumentarlo. La estimación puntual del conteo $C_J$ para extremos fijos no es por sí sola una estimación del supremo de la pérdida sobre todos los extremos de una pareja de celdas. El exponente cúbico identifica cuánto control uniforme bastaría, sin exigir una cola exponencial.

**Una cota inferior para la media en escala $\sigma$.**

Sea $\gamma(\ell)=\sup_{n\ge1}n^{-1}\mathbb{E} h_F(\ell n,n+1)$ la forma plana de [S, (S1)] y escribamos

$$
d_\ell=\ell\big(\ell+2\sqrt\ell-\gamma(\ell)\big),
 \qquad m_{\mathrm{TW}}=\mathbb{E}\chi_{\mathrm{GUE}}<0 .
$$

El resultado crítico [L] identifica $d_\ell\to\kappa_\infty$. En la representación reflejada, ampliar la caja de $k$ a $k+1$ filas aumenta la altura. Por la definición de $\gamma$, para todo $k\ge1$ y $t=k\ell$,

$$
\mathbb{E} h_F(t,k)\le \mathbb{E} h_F(t,k+1)\le k\gamma(\ell).
$$

La convergencia a Tracy–Widom del libre y sus colas integrables [M, Lema 14.13] implican $(\mathbb{E}L-g)/\sigma\to m_{\mathrm{TW}}$ cuando $k,\ell\to\infty$ en los regímenes considerados. Se obtiene la cota unilateral

$$
\liminf_{t\to\infty}
       \frac{\mathbb{E} E_k-d_\ell Q}{\sigma}\ge m_{\mathrm{TW}}.
 \tag{F1}
$$

Aquí el centrado de la pérdida es el termodinámico y el resultado es para la media. Si además $\mathbb{E}(E_k-\kappa_\infty Q)_+=o(\sigma)$, la identidad entre las dos partes de una resta da

$$
\frac{\mathbb{E}(\kappa_\infty Q-E_k)_+}{\sigma}
 \le (\kappa_\infty-d_\ell)\frac Q\sigma-m_{\mathrm{TW}}+o(1).
 \tag{F2}
$$

Aun si se identificara $d_\ell$ con $\kappa_\infty+o(\sigma/Q)$, esta comparación de medias dejaría la constante positiva $-m_{\mathrm{TW}}$ en (F2).

**Tasa unilateral de la forma.**

Por la estimación superior demostrada en el rango $9/13<a<12/17$, (F1) da un resultado cuantitativo en una función que sólo depende de $\ell$. Tomemos $k=\lfloor\ell^p\rfloor$, con $9/4<p<12/5$ fijo. Entonces $a=p/(1+p)$ y

$$
d_\ell-\kappa_\infty
  \le (-m_{\mathrm{TW}}+o(1))\ell^{-(2p/3-3/2)}.
$$

Para cada $0<\delta<1/10$ se puede fijar $p<12/5$ con $2p/3-3/2>1/10-\delta$. Por consiguiente

$$
(d_\ell-\kappa_\infty)_+=o(\ell^{-1/10+\delta}),\qquad
 \left(\ell+2\sqrt\ell-\frac{\kappa_\infty}{\ell}
                         -\gamma(\ell)\right)_+
       =o(\ell^{-11/10+\delta}). \tag{F3}
$$

El extremo $p=12/5$ no se usa. Esta cota limita lo que la forma física puede quedar por debajo de su expansión corregida; la desviación hacia arriba sigue dependiendo de la cota inferior del defecto.

**Una franja supercrítica lenta donde sí vale el límite completo.**

Hay una función determinista no decreciente $r(\ell)\to\infty$, que puede elegirse $\le\log(2+\ell)$, tal que para todas las sucesiones con

$$
1\le R=k/\ell^{9/4}\le r(\ell),\qquad \ell\to\infty ,
$$

se tiene

$$
\frac{E_k-\kappa_\infty Q}{\sigma}\longrightarrow0\quad\text{en }L^1,
 \qquad
 \frac{h_G-(g-\kappa_\infty Q)}{\sigma}
          \Longrightarrow\chi_{\mathrm{GUE}}\qquad(S\le G\le F).
 \tag{F4}
$$

En particular se permiten sucesiones $R\to\infty$. Para demostrarlo, sea $A(\ell,j)=\sup_{1\le k/\ell^{9/4}\le j}\mathbb{E}|E_k-\kappa_\infty Q|/\sigma$. Para cada entero $j$ fijo, $A(\ell,j)\to0$: cualquier testigo contrario admitiría una subsucesión con $R\to R_0\in[1,j]$, en la que [L] da convergencia en $L^1$ con $Q/\sigma\to R_0^{2/3}$. Elijamos $\ell_j$ crecientes, con $\ell_j\ge e^j$, de modo que para todos $\ell\ge\ell_j$ se tenga simultáneamente $A(\ell,j)\le 1/j$ y $j^{2/3}|d_\ell-\kappa_\infty|\le1/j$. Vale $r(\ell)=\max\{j:\ell\ge\ell_j\}$ para $\ell$ grande. El límite libre y la comparación semilla–plano de [M, Teo. 3.3] prueban la segunda conclusión. La segunda condición en la elección de $\ell_j$ también permite sustituir $g-\kappa_\infty Q$ por $k\gamma(\ell)$ en (F4). Esta franja procede sólo de [L] y carece de una velocidad explícita; para cada $a>9/13$ fijo el cociente $R$ crece como una potencia y queda fuera de ella.

**Una discretización cuantitativa de los extremos.**

En una franja de $m$ filas ponemos $V=m\ell$, $w_m=\ell m^{2/3}$ y $D_m(x,y)=P(x,y)-K(x,y)$. Se puede exigir en $K$ la visita de todas las filas interiores o sólo de un conjunto prefijado de ellas. Consideremos $x\in[x_-,x_+]$, $y\in[y_-,y_+]$, con intervalos deterministas de amplitud a lo sumo $u\le\ell$ y duraciones comparables a $V$. Para todo $b$ fijo, salvo probabilidad $O_b((mV)^{-b})$,

$$
\inf_{x,y} D_m(x,y)\ \ge\ D_m(x_-,y_+)
                   -C_b\big(\sqrt{u\log(2+mV)}+\log(2+mV)\big).
 \tag{EM1}
$$

Preceder la cadena interior por todas las marcas de la primera fila en $(x_-,x]$ y prolongarla por las de la última en $(y,y_+]$ conserva las visitas obligatorias. En consecuencia esos dos conteos son una cota inferior para $K(x_-,y_+)-K(x,y)$ donde $K(x,y)$ es finito. Si no lo es, la cota de (EM1) es automática. Por la desigualdad cuadrangular del libre,

$$
P(x_-,y_+)-P(x,y)
 \le [P(x_-,y_+)-P(x,y_+)]+[P(x_+,y_+)-P(x_+,y)].
$$

En el primer corchete el final es fijo; en el segundo lo es el comienzo. Aplicamos [M, Lema 9.2] al perfil de $m$ filas en cada orientación (equivalentemente, la dominación de [M, Prop. 6.2] seguida del Chernoff de dicho lema). Los intervalos están a distancia de orden $V$ del origen de cada perfil; se puede usar un horizonte igual a un múltiplo fijo de $V$ que cubra la caja. Ambos incrementos son a lo sumo sus duraciones más $C_b(\sqrt{u\log(2+mV)}+\log(2+mV))$, simultáneamente en los extremos móviles. Los dos conteos de borde satisfacen la cota inferior con el mismo error, por Chernoff y redondeo. Las duraciones lineales se cancelan. Para obtener la potencia $b$ se aumentan las constantes en la comparación estacionaria y los cortes de Chernoff en [M]. Con la potencia fija del enunciado de [M] se obtiene directamente el mismo enunciado con su exponente fijo. Otras convenciones de corte cuestan a lo sumo dos marcas.

Así se puede reemplazar un fallo uniforme de enlace en dos celdas de amplitud $w_m$ por a lo sumo $C(1+w_m/u)^2$ ensayos de extremos deterministas, sin suponer una tasa para la compacidad de geodésicas. Si $q=m/\ell$, $e q\gg\log(2+mV)$ y $e^2 q^2/\log(2+mV)\le\ell$, se puede tomar $u=c e^2q^2/\log(2+mV)$ para perder a lo sumo $eq$. Para un enlace de pendiente de referencia distinta se usa su duración real al evaluar el ensayo determinista. Con $m=q\ell$ el factor de rejilla en este régimen es del orden, salvo potencias logarítmicas, de $e^{-4}\ell^{10/3}q^{-8/3}$. Cuando $q\ll D=\sqrt\ell$, el producto de este factor por la cota de Chebyshev $C/(qe^2)$ no es pequeño. (EM1) precisa cuánto aporta la regularidad escalar conocida y en qué paso una estimación de segundo momento solamente puntual deja de ser suficiente.

**Balance para un exponente fijo.**

La cota inferior (1), la corrección uniforme (4) y la estimación de la media (F1) son válidas en todo $9/13<a<1$. La afirmación $\mathbb{P}\{E_k<\kappa Q-\epsilon\sigma\}\to0$ permanece abierta para cada exponente fijo por encima de $9/13$. El paso de (1) a esa afirmación exigiría controlar (1) con $\epsilon$ del orden de $\sigma/Q$. En la vía por franjas, (SC) precisa una estimación local suficiente; en la vía por arcos se necesitan tanto los retornos físicos tardíos como el ahorro neto.

## Fuentes de las estimaciones

- **[V]** *Avances hacia las fluctuaciones en escala $\sigma$ para $a>9/13$ en OSBD*. Nota del 9 de diciembre de 2026 que se revisa aquí.

- **[\[L\]](OSBD_ley_critica_demostracion_completa.md)** *La ley límite de OSBD en la ventana crítica*, 9 de diciembre de 2026. Núcleo terminal y Palm, §§1–4; transferencia marcada y reparación, §§5–6; extremos móviles y ley del campo, §§9–10.

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*, revisión interna del 31 de octubre de 2026. Comparación semilla–plano, Teo. 3.3; regularidad de incrementos, Lema 9.2; colas libres, Lema 14.13.

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*, 31 de octubre de 2026. Prop. 1 para $N^{\mathrm{pp}}$; localización y estimación de fibras, (6).

- **[\[P\]](palm_fila_omitida.md)** *La ley de Palm de una fila omitida*, v. 3, 9 de noviembre de 2026. Lemas 1 y 6 y Teos. 12, 14, 15.

- **[\[C\]](OSBD_cierre_Palm_sin_logaritmo.md)** *OSBD: cierre de la estimación de Palm*, 9 de noviembre de 2026, §§2–4.

- **[N]** *Nota de trabajo OSBD*, v. 2, 8 de diciembre de 2026, en particular N2 y N3.

- **[\[U\]](OSBD_umbral_critico_y_omisiones.md)** *El umbral del centrado de Poisson en OSBD*, §§1–2 (conteo) y §§4–6 (extremos móviles e itinerarios).

- **[S]** *OSBD: fijación y selección*, (S1), forma termodinámica y concatenación plana por reflexión.
