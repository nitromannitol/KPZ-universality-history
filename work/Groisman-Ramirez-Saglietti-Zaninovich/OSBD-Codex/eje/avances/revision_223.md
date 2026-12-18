# Revisión adversarial de [223] · Desviaciones sin techo de distancia

**14 de diciembre de 2026. Dictamen favorable.** Revisé [223](223_desviaciones_en_distancias_arbitrarias.md), SHA-256 de prefijo f4464f9da82fc0ba. **Sí sirven ambas cotas de (1) sin cota superior sobre $m$.** Las constantes y el umbral inicial de $\ell$ son uniformes para cada $A,p$ fijo. El control es de probabilidad para cada tamaño y umbral deterministas. La prueba no afirma un suceso simultáneo en todos los tiempos reales. No encontré una brecha que requiera cambiar el resultado.

## 1. Constantes absolutas en (2) y (3)

Cotejé en sólo lectura [C, §§1–3](../../notas/C/OSBD_covarianzas_KPZ.md), 980be04acc11db79, y el [tomo III de densidad fija, caps. 53 §1 y 61 §§1–2](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, con [revisiones favorables §§9 y 37](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3. Para las entradas de cono, tolerancia fija y existencia de una ley auxiliar consulté [A, §§2.1–2.2 y 3.1](../../notas/A/OSBD_integrabilidad_bulk.md), 0ee03802ef56c913, con [revisión §83](../../avances/revision.md), 1714334f4b805f09. Consulta del 14 de diciembre. Las convenciones coinciden con [208, §§1–2](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd. Se usan relojes ordinarios de tasa uno en la recta, cobros en la fila de llegada, $j$ avances y premio $-\infty$ sin acceso. La forma $g$ del tomo III es $G$ de [208].

**Máximo afín.** En (Gauss), $a_s=(1+|s|)^{-1}$, $\lambda=a_s s$. El premio normalizado por camino es $\le M_t$ por $a_s+|\lambda|=1$, donde $M_t$ es el máximo de cobros desde un destino. La media $m_s(t)=\mathbb E[a_s W_t(s)]$ satisface
$$
 a_s\le m_s'(t)\le a_s+|\lambda|+2a_s\mathbb E_{\mu_*}|\eta_0|\le C.
$$
La contracción de discrepancias por sitio usa un único equilibrio $\mu_*$ de dirección $1/2$ de primer momento finito, escalado por $a_s$. La convexidad de la exponencial sobre $[0,m_s'(t)]$ da la misma mayoración por cuerda para ambos signos del parámetro. La razón $(e^x-1)/x$ es regular en cero. Por ello el cambio de tiempo inverso cuesta $O(|\theta|t)$ uniformemente aun si $a_s\downarrow0$, y el logaritmo del momento centrado cuesta $O(\theta^2t)$.

Para el sesgo se realiza la suma submultiplicativa de momentos con un destino común. La parte de avances mayores que $Dt$ cuesta a lo sumo
$$
 \mathbb E[(1+M_t)e^{\theta M_t}\mathbf1_{\{M_t>Dt\}}]\le e^{-t}
$$
para $D$ absoluto grande, $t\ge1$ y $0<\theta\le\theta_0$, por (Cam). Jensen en los múltiplos de $t$ da la minoración por $\exp(\theta a_s v(s)t)$. El resto de la suma tiene a lo sumo $1+Dt$ términos dominados por el momento del máximo. Esto deja $O(\sqrt{t\log(\mathrm e+t)})$ de sesgo normalizado y da (2) por Chernoff, reduciendo el exponente para cubrir el rango del sesgo. No interviene un compacto variable de pendientes.

**Erosión.** En la notación del cap. 61, $L^2=\log(\mathrm e+T)+z$, $\delta_t=L\sqrt t$, $\tau=t/3$, $e=K_0\delta_\tau$. Se cumple $1+|s|/2\le J(s)\le C(1+|s|)$. En la malla de $\lambda$ de paso $T^{-2}$ basta pedir error normalizado $e/4$ por punto. La extensión cuesta $O(\tau T^{-2})$ porque la constante aleatoria está acotada por $2M_\tau$, con $M_\tau=O(\tau)$ salvo fallo exponencial, y la determinista es $O(\tau)$. El exponente de (2) en cada prueba es al menos $b' K_0^2 L^2$ si $\tau\ge K_0^2L^2$. Se absorben los $O(T^3\log T)$ puntos, destinos y niveles y el prefactor $1+T$ eligiendo primero $K_0$ grande. El resultado es simultáneo en todas las pendientes.

Después sirve $C_0\ge16K_0$ suficientemente grande y finalmente $b_0<1/(200 C_0^2)$. En cada paso no terminal $t>100C_0^2L^2$. Con $h=2t/3$, $a=\tau+e$, $b=h-C_0\delta_h$, se tiene $a\le b\le2a$ y
$$
 C_0(\delta_t-\delta_h)\ge5e\ge(1+2b/a)e,
$$
pues $16(1-\sqrt{2/3})>5/\sqrt3$. El último tiempo está entre $(200/3)C_0^2L^2$ y $100 C_0^2L^2$. La finitud del centro erosionado fuerza el compacto **fijo** $[1/20,19/20]$ y la pérdida es al menos $t/10$ por $J\ge1$. (PuenteForma) del cap. 53, por los bloques independientes de [A, §2.2] con tolerancia fija, admite la unión sobre todos los pares de filas por aumento de $C_0$.

También verifiqué la elección del desplazamiento en el paso inductivo. El $q_*$ del cap. 61 queda en $[e/2,\tau-e/2]$. El máximo avance viable es al menos $\tau-e/2$ por la desigualdad afín inferior al tomar $s\to+\infty$. El mínimo de $W_\tau(s)-s q_*$ se alcanza aun en el extremo, por linealidad a trozos con finitas opciones. Al elegir el óptimo entero $q$ más cercano entre los dos que encierran $q_*$, el reflejo $y=q_*+(a/b)(q_*-q)$ sigue entre ellos. La mayoración afín simultánea y la concavidad dan $\mathcal G(a,y+e/2)\ge W_\tau(s)-sy$. Así $n-q-C_0\delta_h/2\in[0,b]$ por la identidad de escala de $y$, de modo que la fila del corte es entera y está dentro de la ventana. La pérdida al concatenar es $[C_0\delta_h+(1+2b/a)e]J(s)$. No se condiciona en ese corte. Esto comprueba (3) antes de la conversión local de (Erosion) a (Pto). Ninguna de estas entradas supone curvatura, fluctuaciones de equilibrio a distancias grandes o una conclusión de [223].

## 2. Error de semilla y primera media

En $m\le T\le m^{8/5}$, $m\ge\ell^{B_A}$ y $z=(p+4)\log m$, se cumple $z\le b_0 T$ y, para el desplazamiento $a$ de (3),
$$
 \frac a{Tc}\le C_p m^{-1/2+1/B_A}\sqrt{\log m}=o(1).
$$
La dirección erosionada queda en $[c/3,3c]$. Insertar su minimizador en el centro original cuesta a lo sumo $aJ(s')\le C_p M m^{4/5}\sqrt{\log m}$ por [208, (3)–(4)]. En el lado superior se toma el máximo **anclado en el destino** $W_T^{(j)}(s)=\max_{q\ge0}\{H_{0,T}(j-q,j)+sq\}$. El apoyo original tiene $1+|s|\le CM$. En (2) basta $y=c_0m^{9/10}$ con $c_0$ pequeño fijo. El exponente domina una constante por $m^{1/5}$ y absorbe el prefactor. Así se obtiene (4) incluyendo la falta de acceso.

En §3 se entiende $\ell^{-A}\le u\le1/8$. Para $k=\lceil128m/u\rceil$ se tiene $u/129\le m/k\le u/128$ y $T=k\ell\le129m^{1+(A+1)/B_A}$. La media de $Y$ es cero por estacionariedad, flujo y gradiente de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104. El centro de $C(0,k)$ es cero exactamente. En el fallo de la prueba de semilla se usa $Y\ge X_k-vT$. El fallo depende sólo de los relojes posteriores al corte y éstos son independientes de la entrada. Por tanto, ya a orden dos en (4),
$$
 \mathbb E Y^-\le M m^{9/10}+C m^{-2}(M k+vT)\le C M m^{9/10}.
$$
Aquí $\mathbb E|\eta_0|=2(v-1)-r=O(M)$, $v=O(1)$ y $T\le m^{8/5}$. No se requiere segundo momento de la entrada.

Para $a=\pm m$ el centro es $-TD(c,d)$, $d=c(1-a/k)$. Se tiene $|d-c|\ge c^{1+A}/129$ y $\max(c,d)\le2c$, de modo que [208, (6)] es relativo con $P>A+2$. Su término principal multiplicado por $T$ es $Mk(1-\sqrt{1-a/k})^2\le Mm^2/k$. Con el error se obtiene $\le uMm/64$. Como $m^{-1/10}/u\le m^{-1/10+A/B_A}=o(1)$, en el acierto de (4) cada $X_a>uMm$ fuerza $Y>3uMm/4$. Por traslación $X_{-m}$ tiene ley de $-X_m$. Markov da (5) por $1/10-A/B_A>1/12$.

## 3. Las seis pruebas y la iteración

Con $m'=\lceil m^{3/2}\rceil$ y $k=\lceil128m'/u\rceil$, $T\le257 m^{3/2+(A+1)/B_A}\le m^{8/5}$ para $m$ grande. Si $\theta=uk-\lfloor uk\rfloor$, las dos listas dan
$$
 w_+=-u+(y-m+\theta)/k,\qquad w_-=u+(y-\theta)/k.
$$
El error es $\le(m'+1)/k\le u/64$. Incluso con $u/32$ queda $|d-c|\ge31c^{1+A}/32$ para $d=c(1+w)$. El apoyo del centro es $r(c)-r(d)$ y su signo es el opuesto al de $w$. La razón principal de su módulo sobre $uM$ está entre $248/561$ y $264/(223+16\sqrt{223})$. Un error relativo $\le1/8$ en [208, (7)] conserva el intervalo $[3/8,3/4]$. Las secantes quedan encerradas por concavidad.

En [216, §§2–3](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, basta la comparación determinista por intercambio, válida para las dos longitudes distintas. En el primer tramo los dos errores suman $\le uMm/16$. El origen prohibido daría $X_m(T)\le13uMm/16$ en el signo positivo o $X_m(T)\ge-13uMm/16$ en el negativo. El origen restante fuerza, respectivamente, un incremento centrado de $m$ a $m+m'$ de al menos $5uMm'/16$, o uno de $-m'$ a cero de a lo sumo $-5uMm'/16$. En ambos casos se conserva el signo y se incluyen los empates. Por traslación y estacionariedad se obtiene (6) sin condicionar en los aciertos.

Para $u>1/8$ se empieza acotando $p_\pm(m,u)$ por $p_\pm(m,1/8)$. En (6) se itera con $u_j=4^{-j}\min(u,1/8)$. Fijado $s\ge1$ con $(3/2)^s\ge12p$, basta $\ell\ge4^s$ y $\ell^A\ge8$ para $u_j\ge\ell^{-(A+1)}$ hasta el último paso. Los tamaños satisfacen $m_j\ge m^{(3/2)^j}$ y $(3/2) B_A\ge B_{A+1}$. Sirve desde el segundo tamaño el mismo parámetro $A+1$, incluso en (5), y para todas las secantes puede fijarse $P=A+4$. El residuo es $\le C_A m^{-(3/2)^s/12}$ y los errores suman $O_{A,p}(m^{-p})$. El número de pasos $s$ depende sólo del orden pedido. Ninguna resolución de secantes depende del tamaño final.

## 4. Duración real y alcance

Para $m\ge\ell^{3B_{A+3}}$ real y $T=\ell m$, el máximo afín y el estacionario usan los mismos orígenes viables, contenidos en $[-2T,0]$ salvo fallo exponencial del cono. El error en la entrada en $-j$ es $X_{-j}$. En (2) sirve $y=c_0 m\min(u,1/8)$, con exponente de orden al menos $m^{1-(2A+1)/(3B_{A+3})}$. El prefactor $1+T$ es polinómico en $m$.

Para $\sqrt m\le j\le2T$ entero, $j\ge\ell^{B_{A+3}}$ y $um/(2j)\ge\ell^{-A-3}$. La suma de los fallos espaciales a orden $q>2p+6$ cuesta $O_q(m^{(1-q)/2})$. En $1\le j<\sqrt m$ sólo se usa [216, (2) y §5] para **un gradiente** en la ley ordinaria. La suma cuesta
$$
 C_q m^{1/2-q(1/2-A/(3B_{A+3}))},
$$
que da $O(m^{-p})$ para $q$ suficientemente grande. La restricción polinómica en [216] no se aplica aquí a $j$. El sitio $j=0$ aporta cero. Todo vale sin redondear la duración.

Para evitar una lectura más amplia, en §1 la hipótesis de la primera línea incluye la independencia del futuro de [211, §1], y en la segunda se usa además el insumo marginal de [216]. El argumento no proporciona una escala difusiva a distancias arbitrarias ni constantes uniformes en órdenes $p$ crecientes.
