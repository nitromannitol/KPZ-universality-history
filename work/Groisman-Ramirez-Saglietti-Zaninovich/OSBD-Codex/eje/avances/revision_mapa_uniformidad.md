# Revisión independiente del mapa de uniformidad, §§1–4

**14 de diciembre de 2026. Dictamen favorable al diagnóstico con precisiones de alcance.** Revisé [el mapa](mapa_uniformidad.md) en la versión de SHA-256 abreviado 5f813939c3ffc743 y cotejé los cuatro apartados en f371d8a82a03238f. No intervienen los ensayos posteriores al §4. La incompatibilidad de la normalización de $\chi$ es real bajo la entrada interior indicada. La obstrucción del grado fijo aparece ya en la base cuando se pide simultaneidad en toda la ventana. No hay contraejemplo a la convergencia con forma exacta. La precisión cuantitativa que sí hay que corregir si se incluyen las elecciones ampliadas de [209] es el error espacial del §1.

## 1. Signo, unidades y redondeos

Por [44, §2] y [58, (1)] se recogen marcas de **tiempos estrictamente crecientes** y etiquetas no decrecientes, cubriendo $(i,j]$ en $[u,v]$. Pueden ser no decrecientes los tiempos de corte. Para las marcas habría que explicitar que son distintas si se usa la desigualdad débil. [59, §§1–2] toma columnas $[i,j]$ y, de partida, tiempos $[u,v)$. La semilla puede avanzar cobrando en la segunda columna sin haber cobrado en la primera. Desde el plano las marcas de una cadena no vacía cubren un sufijo. El encierro simultáneo permite perfiles intermedios elegidos con los relojes, a diferencia de un ensayo de [55, §1] cuyo condicionamiento debe preservar la ley de la franja. Se mantiene $-\infty$ al componer sin acceso. El piso negativo auxiliar de [44] se aplica después de maximizar. Para los momentos de [60, §3] y [75, (2)] se usa el piso cero antes de centrar.

En [58] los extremos temporales son $i\ell+w_K x,j\ell+w_K y$ y el centro es $(j-i)g(\ell)+b_\ell w_K(y-x)$. En [59] con las unidades exactas son $Ts+w_K x,Tt+w_K y$ y $K(t-s)g(\ell)+b_\ell w_K(y-x)$. Se debe cambiar tiempos y centro juntos. La diferencia de centros aislada puede costar orden $\ell$.

Por [208, (3)–(4)] todo apoyo de $G$ tiene pendiente $-r(c)=c^{-1/2}+O(c)$ cerca de cero y $v(r(c))=b_\ell$. Para $\ell=T/k$ y $k\ge2$, la secante entre $(k-1)/T$ y $k/T$ está entre los apoyos de los extremos. Por tanto
$$
 T G((k-1)/T)-k g(T/k)
    =-\sqrt\ell\,\big(1+O(k^{-1}+\ell^{-3/2})\big).
$$
El costo es $O(k^{-1/3})$ **en unidades de fluctuación** $s_k$. El signo de la pendiente de gradientes es negativo y el centro físico lleva $-r(j-i)$.

En [209, §1], con $W=2K^{2/3}$, $s'=i/K$ y $X=(Ks-i)/W$, y análogamente al final,
$$
 K(t'-s')g(\ell)+b_\ell w_K(Y-X)=T(t-s)v(r)-r(j-i).
$$
Si $|i-\lfloor Ks+Wx\rfloor|\le D$, entonces
$$
 |X+x|\le (1+D)/W,\qquad |s'-s|\le (W|x|+1+D)/K.
$$
Los órdenes del mapa valen para $D=O(1)$ en compactos. Para todas las elecciones de [209] hay que tomar $D=R$ y conservar $O((R+1)K^{-2/3})$ en espacio. Basta $x=s=0$, $i=\lfloor R\rfloor$ para descartar la cota sin $R$. Se refleja el paisaje en las dos variables espaciales. La identidad y los errores geométricos no exigen grado, el acoplamiento usado para trasladar valores sí lo exige en [209].

## 2. Pérdidas en los dos regímenes propuestos

Sea $L=\log t$ o $\log\log t$, $k=\lfloor t/L\rfloor$. Se tiene $\ell=L+O(L^2/t)$ y $\log k=\log t-\log L+o(1)$. En particular $\log k\sim\ell$ en la primera familia y $\log k\sim e^\ell$ en la segunda.

**Inducción.** Escribamos $\Delta_m=\ell^{-1/1000}\log(m/m_0)$. Para contener a $\ell$, [44, §1] requiere $\Delta_m\le1/2$ y la carta es vacía si $\Delta_m>3/4$. En ambas familias $\Delta_k\to\infty$. Con $\xi>0$ fijo el presupuesto $e_m$ llega al orden uno en $m\asymp\ell^{1/(500\xi)}$. Con la elección de [55], intentar cubrir $k$ obliga a $\nu\ge\log k/\log\ell$, $\xi\le\log\ell/(2000\log k)$. En [54, (6)–(7)] el exponente es $-\xi(1-(4p+3)/(10^4p))$ con $p=10^4$. Aun quitando los logaritmos, para la absorción por esa potencia con prefactor mayorado por una constante al menos uno se precisa $\log n\gtrsim1/\xi$.

Hay un requisito directo independiente del tamaño de ese prefactor. En [54, §3] debe cumplirse $\theta r\ge2$ para $r\ge n^{10\eta}$ entero, $\theta<1/8$, $\eta=\xi/(10^4p)$. Tomando $r=\lceil n^{10\eta}\rceil$ resulta $n^{10\eta}>15$, luego $\log n\gtrsim 1/\eta$. En ambas familias esto supera todo múltiplo fijo de $\log\ell$. Ya en $m=m_b+1$ se exige $u=\lfloor m/(n+(n-1)\omega)\rfloor\ge m_0$, de modo que $n\le(m_b+1)/m_0=O(\ell^{3/100})$. La incompatibilidad es interna a este cierre.

**Primer fallo simultáneo.** Para $N$ intervalos disjuntos de longitud $h$ de una fila, la probabilidad de no encontrar ninguno vacío es $(1-e^{-h})^N\le\exp(-Ne^{-h})$. En la ventana $[0,k\ell]$, con $N=\lfloor k\ell/h\rfloor$, basta $h=3\ell/4$ para que esa probabilidad tienda a cero en ambos ejemplos. Esto contradice la extensión simultánea de [44, (4a), (6b)] a toda esa ventana ya para $d=1$, $V=3\ell/4$ y constantes fijas, pues en algún intervalo las visitas valen $-\infty$. También fallan los eventos auxiliares de [44, §§2–3] con intervalos de $\ell/2$ o $C_A\log\ell$, y el de [59, §5] con $\ell^{1/4}$. La estimación de una sola caja corta trasladada por un origen determinista queda intacta.

**Bloques reales de [44, §6].** Se divide en $b=\lceil k/m_b\rceil$ partes equilibradas de alturas $m_b/3\le d_i\le m_b$. Conviene usar esas partes en lugar de suponer que todas las primeras tienen altura $m_b$. La probabilidad de que ninguna primera fila esté vacía en su intervalo proporcional de duración $d_i\ell$ es a lo sumo $\exp(-b e^{-m_b\ell})$ por independencia. Tiende a cero en la segunda familia. En la primera la probabilidad de alguna ausencia es a lo sumo $b e^{-m_b\ell/3}\to0$. La distinción del mapa es correcta.

Incluso si se exigieran sólo los ensayos de los bloques equilibrados en esos cortes deterministas, hay una refutación de la simultaneidad en **ambas** familias. En un bloque de $d$ filas partimos su tiempo $d\ell$ en $d q$ celdas iguales de largo $a=\ell/q$, $q=\lceil4\sqrt\ell\rceil$. No hay marcas en las fronteras deterministas casi seguramente. Exijamos en cada celda de cada fila exactamente $\lfloor a\rfloor$ marcas. Por Stirling una cuenta así tiene probabilidad $\ge c/\sqrt a$ y por independencia el evento cuesta en probabilidad al menos
$$
 \exp(-C d^2 q\log\ell)\ge \exp(-C'\ell^{3/5}\log\ell).
$$
En cualquier intervalo de esa fila de longitud $v$ hay a lo sumo $v+2a$ marcas. Sumando sobre los cortes de cualquier cadena, el libre y las visitas valen a lo sumo $d\ell+2da\le d\ell+d\sqrt\ell/2$. Esto viola [44, (6b)] y la minoración local (9), porque $\log^C\ell\,d^{1/3}=o(d)$ y el centro de la base en $\lambda=\ell$ es $d\ell+2d\sqrt\ell$.

En la dirección contraria, exigir $\lceil a\rceil+1$ marcas en cada celda tiene la misma cota inferior de probabilidad. Asignando a cada fila sucesivamente sus $q$ celdas se cobran al menos $d(\ell+q)$. Fallan localmente (6a) y (8) en la tangencia. En ambos signos los bloques distintos son independientes y $b\exp(-C'\ell^{3/5}\log\ell)\to\infty$. Por unión de las dos cotas de ausencia, con probabilidad tendiente a uno hay bloques de ambos tipos. Queda refutada la extensión simultánea de las entradas locales del ensamblaje. Esto no decide las cotas para la suma, que podría tolerar bloques excepcionales.

## 3. Dependencias que conviene conservar en el inventario

- [55, §2] fija los órdenes auxiliares, $h$ de orden $1/\eta$ con $p$ fijo, luego $A_0$ por [50], la subdivisión y $C_*$ por [49, §5], $R_0$ por [51] y $\theta,n,\omega$ por [54], antes del umbral de $\ell$. [28]–[29], [52] y [53] trabajan con proporciones y número de piezas fijos en los límites cualitativos. En [46, §4] la serie tiene factor $2^{(7/3-p'\beta)j}$ a orden auxiliar $p'$, con $\beta<10^{-5}/\nu$. Para esa suma geométrica se necesita $p'\beta>7/3$. Los momentos de [45]–[48] se pagan a órdenes fijos y con ventanas y piso de grado fijo.
- [56, (1)–(2)] exige $\mathbb E T\le r\lambda$ y viabilidad casi segura, y da el límite para $\lambda$ fija o convergente en el interior. En [57] la referencia precisa para el costo de momento es **(4)–(6)**. Con $q=\lfloor\ell^{\nu+2}\rfloor$ y [55] a grado $\nu+3$, el integrando se mayoriza para $x\ge\ell^\beta$ por $C_j\ell^{(2\nu+7)/2}x^{-j/2}$. Basta $j>2$ y $\beta j\ge 2\nu+7$ para pagar $O(\ell^\beta)$. La independencia es entre franjas, una vez fijada la lista ensayada en (5). [60, §1] usa los dos signos de secante y la holgura $\ell^{1/10}(d/q)^{1/3}\le C\ell^{1/10-2/3}$.
- La identificación abstracta de [58, §3] requiere previamente la comparación de franjas. En [59, §5] la unión cuesta $O(K^{3-j/12})$ con momento $j>48$ de (7), después de obtener una cota uniforme. El tamaño de esa unión por sí solo no obliga a $K\le\ell^\nu$. [60, §§2–3] distingue acoplamiento a lo largo de una sucesión y momentos con piso.
- [72, (3)–(4)] cambia el tamaño auxiliar a $\ell^{1/J}$ con $J$ fijo y el grado a $J\nu$. El deterioro del margen de pendientes y del cierre persiste. [75, (1)–(2)] da $\ell^{-\gamma}+k^{-2/3}$ para la distribución puntual, $W_p^p$ y momentos parciales, $0<\gamma<1/2$. En (3), con una punta de prueba fija, el costo frente al browniano es $\ell^{-\gamma}$. El error adicional $k^{-2/3}$ viene de [65]. Aun suponiendo uniformes los insumos locales, sumar literalmente [75, (6)] hasta la base cuesta en el mayorante un factor de orden $\log k$ sobre $\ell^{-\gamma_J+8\eta(p_0+1)}$. Esa cuenta tampoco da un error pequeño en las familias examinadas. Conviene distinguir [61], [71], [73], [74] como entradas y [68]–[70] como resultados laterales en esta ruta.
- En [83, (1)–(2)] intervienen [75, (4)] con $J=100$ y [82, (1)] para la ley browniana. El exponente $\omega=10^{-12}p/(\nu+1)$ controla el tamaño de las ventanas y las uniones. [84] usa también [30]–[31]. [87, (2)] emplea $\nu'=3\nu+3$ y $\epsilon=\omega\eta/10^4$ para ese grado. $R=K^\epsilon$ con $\epsilon$ fijo positivo contradice $R^{1000}=o(\ell^{1/10})$ en ambos ejemplos. Si se hace variar el grado, quedan por estimar los umbrales y las constantes de todos los pasos previos.
- La fila final del §2 del mapa da exactamente [87, (1)] para visitas y OSBD con escalas exactas o errores relativos $O(\ell^{-1/2})$. [184, (1)] es una estimación de déficits sobre $\mathcal D_B$ con $B,D$ fijos. [209, (2)] usa $\mathcal D_{R/2}$, error $2R^{-4}$ y fallo $O(R^{-100})$, con la ampliación del §1 de este dictamen. La tasa en ley de [59] con escalas sólo equivalentes debe leerse como convergencia sin velocidad prescrita.

## 4. Línea interior, normalización y empalme

Cotejé en sólo lectura los cinco manuscritos de [objetivo 2](../../avances/objetivo_2/README.md) y los tres dictámenes de [control](../../CONSOLIDADO_DENSIDAD_FIJA/control/) citados en §4. Los ocho prefijos SHA-256 coinciden. I.19–22 y II.29–32 operan bajo (CU) y los demás insumos indicados. III.101 (VarianzaLibre) precede a (CU), III.102–103 la obtiene en compactos interiores y III.103 §3 aplica la identificación de II con la semilla. IV.104–108 usa constantes del compacto. VII.150 (EscalasCampo) y VII.151–153 adaptan la geometría de sustituciones, con entradas de transición propias. Ninguno de esos tres dictámenes de control certifica VII. Esta revisión comprueba las interfaces y toma los resultados interiores como entradas, sin reauditar su demostración ni transferir uniformidad al eje.

Bajo III.101 la ley es ordinaria a tiempo y sitio deterministas. Como $\chi=\lim_n\operatorname{Var}(S_n)/n$ se refiere a un browniano estándar, $c\chi\ge v(r(c))\to1$ implica $\liminf c\chi\ge1$. La mejora estricta de I.21 en cada compacto no da separación uniforme de uno. Independientemente, poniendo $u=\sigma/c^{-1/6}$ y $z=\tau/(2c^{2/3})$, [209, (5)] y III.103 §3 dan
$$
 c\chi=u^2/z,\qquad v''/(2c^{3/2})=z^2/u.
$$
Las dos escalas propuestas son compatibles con $\chi\sim1/c$. El coeficiente de varianza respecto de un browniano de varianza dos sería $\chi/2$. [217, (2)] sólo controla varianzas en $1\le n\le\ell^\nu$ con $\nu$ fijo. No se ha intercambiado ese régimen con el límite de volumen infinito.

Para precisar el alcance de la curvatura, sea $c^{1+A}\le d-c\le c^{1+B}$ con $A>B>0$ fijos. [208, (7)] con $\delta=d$, $P>A$, y la regularidad de III dan medias $(2+o(1))c^{3/2}$ de $v''$ entre $r(c),r(d)$ y $(1/2+o(1))c^{-3/2}$ de $-G''$ entre $c,d$. Basta un intervalo que contenga los dos extremos de esa secante para las cotas de ínfimo y supremo respectivas. No se concluyen equivalentes puntuales.

Por último, $K=cT\ge\ell^M$ equivale a $T\ge c^{-(M+1)}$. Con $\alpha(c)>0$ se alcanza el mayor valor de $C(c)T^{-\alpha(c)}$ en el umbral inferior. Su logaritmo es $\log C(c)-(M+1)\alpha(c)\log(1/c)$. El criterio de §4 tiene el signo correcto y requiere además controlar $T_0(c)$. Es un criterio para ese mayorante. Ni el exponente local de IV ni la condición de malla de VII, tomados aisladamente, establecen el solapamiento.
