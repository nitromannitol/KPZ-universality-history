# Revisión transversal de los aproximantes de la forma y sus apoyos

**15 de diciembre de 2026 UTC. Dictamen favorable en el sentido algorítmico de la meta A.** Para cada orden fijo se obtiene una fórmula finita con error asintótico del orden pedido y se puede certificar el error a una entrada dada. Verifiqué la cadena de [259]–[261], [267] y [280] y sus interfaces de manera independiente. No encontré una implicación matemática que deba corregirse. Hay una limitación práctica fuerte. La malla completa del programa requiere más de $10^{556}$ estados aun en su entrada mínima, como se comprueba en §9. Los intervalos cortos se pueden utilizar con su ancho efectivo. La serie convergente por volúmenes deja abierta la expansión en coeficientes constantes después de $g_3$.

## 1. Versiones y alcance de la auditoría

| Objeto | SHA-256 |
|---|---|
| [259 · Envolventes](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md) | `91c48856a014aab124cb926d7975f7557303da2445a3f9a1536a0ea8bff509c2` |
| [260 · Serie y dos duraciones](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) | `b0b83da01f3dc4da93ef77da69a5e7c3467a26a37385dbfe86f4b0cde0429a7b` |
| [261 · Certificados](261_certificados_bilaterales_para_la_forma_y_sus_apoyos.md) | `8c9a6e0e4badaa0e59fcaaf3e77f2d6f296f05a8bd6275d22103b8e5b20001e6` |
| [267 · Estimación exponencial](267_martingala_inversa_y_certificado_de_la_forma.md) | `751f46097f96af2e9663242229d9f9b5f2c29e4a31dffc14831c5f1e2dea7797` |
| [280 · Evaluación por intervalos](280_calculo_racional_de_grupos_forma_y_pendientes.md) | `f08bbaf8831ecded677ee15c79f5b35194433bd0127f655377ea617d89d36606` |
| [Programa](cajas_forma.py) | `e3703ec270a445c18075544bcb6206eeb8373e156aa87dd01681a89feaf28953` |
| [Verificador](verificar_cajas_forma.py) | `ad578213d26484eea9b0ac59401b6eaf1a47ee957c3016ba149540358a737ca8` |

Entradas previas cotejadas, con prefijos SHA-256. Tomo como lemas los teoremas de comparación, regularidad y convergencia ya auditados. Revisé el alcance y el encadenamiento necesarios aquí, en particular la dependencia en el grado. Esta auditoría no reabre toda la inducción de leyes ni la prueba del paisaje.

| Referencias | Versiones en el mismo orden | Uso efectivo |
|---|---|---|
| [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md), [142, (2)](142_reduccion_a_una_pareja_de_vecinas.md) | `ae6c38970910ce94`, `b6e1f399152abcd5` | Identidades con signo |
| [44, §2](44_base_de_la_induccion.md), [56, (1)–(3)](56_forma_de_visitas.md), [208, (1)–(3)](208_forma_dual_y_curvatura_media.md) | `6534cdb4576aed83`, `86a13225ca7f4fb1`, `e6d08132f68154dd` | Visitas, duración, semilla y flujo |
| [28, (1)](28_suavizado_browniano.md), [43, (1)](43_consistencia_de_centros.md), [65, (1)](65_tasa_gue.md) | `8b5f30a3a73537d3`, `3958457820bda847`, `fb746ccb981977a3` | Unidades y media de referencia |
| [55, §1](55_comparacion_en_ley.md), [57, §§1–4](57_centro_de_forma.md), [60, (1)](60_centro_fisico_y_topologia.md) | `fc2ca46c6b59c15e`, `1ae431a164e1936d`, `c02097277fa71f3f` | Coeficientes de caja y apoyo físico |
| [67, §§1–4](67_defecto_medio.md), [71, (4)–(5)](71_acoplamiento_diadico.md), [72, (1), §§2–5](72_potencia_casi_media.md) | `d6081b91cbc7703c`, `d1cb1f67ba51b7ac`, `a44be8501e3fb4b3` | Forma libre y estimaciones de dos medias |
| [64, (1)–(3)](64_curvatura_de_la_forma.md), [253, (1)](253_forma_con_resto_de_orden_13_sobre_6.md) | `655206a99ac9dc65`, `b70802f37078dbd2` | Secantes. La referencia a $g_3$ es opcional |
| [63, (1)](63_densidad_uniforme.md), [75, (1)](75_tasa_puntual.md) | `e0da2775f98d7d15`, `4bee087ffeedde6f` | Densidad y ley puntual |
| [59, §§1–2](59_transferencia_osbd.md), [87, §1](87_tasa_del_campo_en_un_dominio_creciente.md), [209, §1](209_campo_en_tiempos_fisicos.md) | `ee11e302642973a4`, `05b957ece069efd0`, `a5a137f18955c4ec` | Geometrías, perfiles y tasas |
| [223, (2)](223_desviaciones_en_distancias_arbitrarias.md) | `f4464f9da82fc0ba` | Primera ruta de [261, §3], prescindible por [267] |

## 2. La ley de palabras y las fronteras

La ley es la de los relojes ordinarios, sin sesgo por camino ni por evento. Para $m$ filas y duración determinista $V$, el conteo $X$ es Poisson de media $\mu=mV$. Cada palabra concreta de longitud $k$ tiene peso $e^{-\mu}V^k/k!$. No hay simultaneidades y son nulas las marcas en los bordes temporales deterministas. La optimización se efectúa en la palabra entera.

La inversión de Möbius de [259, §1] es válida en todas las palabras porque $D_A=L-\max(L_A,0)$ es finito para cada $A$ y $D_\varnothing=0$. En la diferencia de los cuatro intervalos sólo sobreviven los conjuntos que contienen las dos puntas. Para $S=[i+1,j-1]$ el signo es
$$
 D_{S\cup\{i,j\}}-D_{S\cup\{i\}}-D_{S\cup\{j\}}+D_S
       =-\delta(i,j\mid S).
$$
Se suman todos los $i<j$ de la raíz, incluso $i=1$ y $j=m$, y los $m$ términos individuales. Con $m=1$ la pérdida completa es cero. Con dos filas y palabra $2\,1$ las individuales se anulan y la envolvente vale $+1$. Así se recupera exactamente $L-K_m^0$. Sólo bajo viabilidad común coinciden todas las variables con la convención anterior que las anulaba simultáneamente en el fallo.

Los tres criterios de anulación de [259, §2] resisten el caso de empates. El primero parea las diferencias que usan o no la visita redundante. En el segundo, obligar a cobrar la misma marca para cada conjunto deja el valor intacto y separa el máximo en una suma de dos funciones de requisitos disjuntos. El requisito de la fila común se satisface en el corte. En el tercero, intercambiar colas en el encuentro de los óptimos para $S,S\cup\{i,j\}$ da $\delta\le0$. El otro par da $\delta\ge0$. El corte conserva también las visitas obligatorias intermedias. Estas son afirmaciones deterministas de existencia, sin factorización probabilística condicionada al encuentro.

En $1\,2\cdots m\,1^a$ con $a>m$, toda exigencia no vacía de filas posteriores a la primera produce el mismo costo $a+1-m$. La inversión alterna el signo, conserva el módulo y anula por suma las envolventes con interior no vacío entre esas filas. En las dos familias de [259, (2)], el uso de una letra $p$ del bloque largo impide cobrar el último $j$. En la primera excluye además $i$ si se pide $S$. En la segunda se puede cobrar el primer $j$ y luego todos los $p$ si se omite $i$. Al cruzar entre las dos copias ascendentes sólo se puede repetir una fila. Se recuperan los cuatro valores de cada caso y $\delta=a-2,1-a$, respectivamente. Las palabras vecinas dan $1,-2$. Esto excluye anulación determinista por distancia y signo universal, sin afirmar un orden de las medias a partir de tales testigos.

La suma de módulos antes de agrupar cuesta a lo sumo $3^m X$ y después a lo sumo $2m^2X$. El factor de Poisson en [259, (4)] es $\mathbb E[X{\bf1}_{X>h}]=\mu\Pr(X\ge h)$, con el límite inferior $h$ incluido. Para la suma completa con signos se usa $0\le D_{[m]}\le X$. Para $V=m\lambda$ la primera visita sucesiva a cada fila da un tiempo $\Gamma(m,1)$, con fallo $\le 2^m e^{-m\lambda/2}$. Cauchy–Schwarz paga $(\mu+\sqrt\mu)2^{m/2}e^{-m\lambda/4}$ antes del factor de agrupación. Incluso multiplicando por $3^m$, todo polinomio restante en $m,\lambda$ queda absorbido uniformemente en $m\ge1$ al crecer $\lambda$. Esta estimación compara convenciones de fallo. No prueba sumabilidad absoluta de todos los subconjuntos en volumen creciente.

## 3. Las dos comparaciones de medias

La construcción de $g$ en [56] usa duraciones de media prescrita en filas nuevas. El desplazamiento temporal puede depender de todo lo observado en el bloque anterior porque las filas de llegada son independientes y estacionarias en tiempo. El control simultáneo [56, (3)] asegura integrabilidad. La concatenación de reglas da concavidad y el paso de retorno usa por abajo una regla con holgura de tiempo y por arriba la extensión hasta la primera cadena viable. El límite en probabilidad por abajo y el límite superior de las medias dan $L^1$ por la cota uniforme de la parte negativa de $K_m^0/m-g$. El mismo argumento con monotonía en duración da la versión de pendiente convergente. Esto precede al control de errores de volumen.

Para el libre, [67, §2] usa como entrada un Poisson bilateral de tasa $b>1$. La reversión de la cadena geométrica cuenta también los pasos de cero a cero entre las marcas de salida. Los incrementos pasados de la salida son independientes del valor final de la cola geométrica, lo que se itera en filas distintas. En $m\lambda$ resulta una cota de media por fila $b\lambda+(b-1)^{-1}$, minimizada en $1+\lambda^{-1/2}$. Una salida inicial de módulo $\ge\eta m$ daría al cambiar la tasa en el sentido oportuno una ganancia asintótica por fila $\ge h\eta$, mientras el mínimo sólo cambia $O_\lambda(h^2)$. Se toma $h$ pequeño tras $\eta$. El costo restante por fila está acotado en el límite por $b\eta+a(\eta)$ y los fallos se retiran por la cota segunda de la suma estacionaria. Esto da $A_m=\mathbb E L/m\to a$ y $A_m\le a$ para cada $m$. Con $B_m=\mathbb E K_m^0/m$ se obtiene $\lambda\le g\le a$ sin expansión de la forma física.

En lo que sigue, $a=\ell+2\sqrt\ell$, $b=1+\ell^{-1/2}$, $s_m=\sqrt\ell\,m^{1/3}$ y $w_m=2\ell m^{2/3}$. Sea $\mathcal D_m(V)=\mathbb E(L-K_m^0)(0,V)$, $U_m=\mathcal D_m(m\ell)/m$ y $P_m=(\mathcal D_m(m\ell+w_m)-\mathcal D_m(m\ell))/w_m$. Para $q>0$ fijo, [260] toma $m(q)=2^{h(q)}$, $h(q)=\lceil(3q/2)\log_2\ell\rceil$, y propone $g_{[q]}=a-U_{m(q)}$, $\widehat b_{[q]}=b-P_{m(q)}$.

El insumo preciso de [260] es [67, (1),(5),(6)] con la mejora explícita [72, (1)]. Con $z=0,1$ y $V_z=m\ell+w_m z$ se resta a cada ley **en la misma duración** la media cruda $V_z+\sqrt{V_z}\,\mathbb E L_m^B(0,1)$ de [43, §1]. El libre deja un error de módulo $\le C s_m\ell^{-\gamma}$. Las visitas dejan
$$
 -m(a-g)-w_m z(b-b_\ell)+O(s_m\ell^{-\gamma}).
$$
El cambio de piso negativo a cero cuesta a lo sumo una potencia fija de $\ell$ por la probabilidad de inviabilidad, despreciable en ambas duraciones. En $z=1$ la tangente y la escala siguen siendo las de $\ell$. Las dos leyes usan la misma referencia para ese $z$, sin postular que la media browniana sea afín en duración. Restando primero las leyes y luego los valores en $z$ se obtiene [260, (3)] con el signo indicado.

Verifiqué los márgenes que integran esas entradas. En [72] el tamaño auxiliar es $r=\ell^{1/J}$ y la pendiente física permanece en unidades de $\ell$. La base de [71, (5)] hasta $d\le r^{1/20}$ cuesta $O_J(r^{-J/2+1/12}\log^{11}(2+r))$, absorbida por $r^{-J/2+1/4}$ incluso con la pérdida pequeña en diámetros de [72, §3]. El exponente de crecimiento $1/(2000J\nu)$ permite $\widetilde e_d\le\ell^{-\gamma_J}$ con $\gamma_J=1/2-(1/4+1/2000)/J$. En el paso a la forma se amplía el grado en tres antes de usar la altura auxiliar $d'=\lfloor\ell^{\nu+2}\rfloor$. El peor residuo de [57] y [60] es $O(\ell^{1/10}(d/d')^{1/3})=O(\ell^{-17/30})$ para $d\le\ell^\nu$. En [60, (1)] son esenciales ambas secantes en la altura auxiliar y [55, (2)] para volver a $d$. La estimación original de pendiente con raíz del error de [57, (1)] sola sería insuficiente para la tasa escrita. [67, §3] usa la misma inducción para el libre, con composición válida incluso al cruzar filas vacías. Se eligen el grado y $J$ finitos antes de aumentar $\ell$.

Tomando $\gamma=1/2-\epsilon$ para $0<\epsilon<1/2$ y dividiendo por $m$ y $w_m=2\ell m^{2/3}$, respectivamente, se obtiene
$$
 |g-(a-U_m)|\le C_\nu m^{-2/3}\ell^\epsilon,\qquad
 |b_\ell-(b-P_m)|\le C_\nu m^{-1/3}\ell^{-1+\epsilon},
$$
con constantes también dependientes de $\epsilon$. Vale para todo apoyo. Para $m\asymp\ell^{3q/2}$ el resultado es [260, (2)]. Las colas a $\lceil4mV_z\rceil$ son despreciables a ambos órdenes por §2. No se diferencia un resto ni se requiere proximidad conjunta de las variables en los mismos relojes.

## 4. Serie y cola absoluta

Las concatenaciones en mitades de tamaño $m$ y duración $m\ell$ dan $A_{2m}\ge A_m$. Para $B$ se conserva la suma únicamente en el acierto de ambas mitades. Cada sumando con piso ya vale cero en su fallo propio y es independiente del acierto ajeno. Por ello $B_{2m}\ge(1-p_m)B_m$, con $p_m\le e^{-m I(\ell)}$, $I(\ell)=\ell-1-\log\ell>0$, por Chernoff en $1-1/\ell$. La variación negativa total de $B$ en las duplicaciones a partir de $m$ queda acotada por $a\sum_{j\ge0}p_{2^j m}$. La variación total es el incremento neto más dos veces la negativa. En consecuencia
$$
 \sum_{j\ge0}|U_{2^{j+1}m}-U_{2^jm}|
 \le a-A_m+|g-B_m|+2a\frac{e^{-m I(\ell)}}{1-e^{-m I(\ell)}} .
$$
El cociente usa $2^j\ge j+1$. Esto vale para toda $\ell>1$ fija, sin uniformidad afirmada cuando $\ell\downarrow1$. Como $U_1=0$ y $U_m\to a-g$, quedan justificados el signo, el valor y la convergencia absoluta por escalas de [260, (4)].

En la cola desde $m(q)$, aplicar de inmediato la última desigualdad costaría un factor $\sqrt\ell$ de más. Hasta $m_*=2^{h(q+1/2)}$ se usa §3 sobre $U_m-(a-g)$ y $U_{2m}-(a-g)$, con un solo grado mayor que $1+3(q+1/2)/2$. La suma es geométrica de razón $2^{-2/3}$. Desde $m_*$ se vuelve a la variación anterior. En $z=0$ las dos medias por separado están a distancia $O(\sqrt\ell\,m_*^{-2/3})$ de sus formas, porque la media de [28, (1)] es uniformemente acotada por [65, (1)]. El costo es $O(\ell^{-q})$, incluida la cola exponencial. Se prueba así [260, (5)] sin extrapolar el grado a las escalas infinitas. La desigualdad anterior también permite certificar en principio una cola absoluta con intervalos para $A_m,B_m,g$ y evaluación exterior del cociente. El programa calcula directamente la suma parcial telescopada, sin formar esa cola.

La interpolación de [260, §2] a partir de $g_3$ es telescópica. [253, (1)] cuesta $\ell^{-13/6+\epsilon}$ en el primer paréntesis y cada nueva corrección vale a lo sumo el error del paso previo en la misma clase de pérdidas. Para $q_1>5/2$ se puede estimar $\ell^{5/2}(g-g_3)$ con error $o(1)$ eligiendo $\epsilon<q_1-5/2$. Esto no garantiza que la cantidad reescalada tenga límite. Tampoco se obtiene con esta prueba una serie de potencias analítica, una suma absoluta por posiciones y tamaños antes de cancelar, ni una serie de derivadas.

## 5. Validez del certificado en cada entrada

Para $\lambda\ge4$, $T=m\lambda$, el extremo inferior de [261, (1)] es del modelo de visitas. Extender hasta $\max(T,T_m)$ en [56, (1)] paga $m\Delta=\mathbb E(T_m-T)^+\le 2^{m+1}e^{-T/2}$, por integración de la cola exponencial. El premio extendido domina $K_m^0(0,T)$ incluso en el fallo. Concavidad, $g(1+)\ge1$ y el techo libre dan una pendiente hacia la derecha acotada por $1+2\sqrt\lambda/(\lambda-1)\le7/3<3$. Se obtiene el costo $6\cdot2^m e^{-T/2}/m$. Usar la media truncada del premio sólo disminuye el extremo inferior.

Para el superior se cuentan **avances**. Aquí $b$ designa la base de la exponencial, $1<b\le 2$, y $Z_T=\sum_{n\ge0}x^n\mathbb E b^{H(T,n)}$, $1/2\le x\le 2$. La semilla desde cero hacia $n$ usa $n+1$ filas y puede saltarse la primera. Un camino inviable pesa cero tras exponenciar. Se incluye el camino vacío en $n=0$. Para $j$ losas de duración $T$, cada reparto prefijado de los $jm$ avances tiene índices de transición deterministas. Las losas son independientes aun si las columnas se tocan y las marcas sobre los cortes deterministas son nulas. El máximo de productos se mayora por la suma antes de tomar expectativas. Al ampliar a todos los repartos sin restricción final se obtiene $x^{jm}\mathbb E b^{H(jT,jm)}\le Z_T^j$. El límite de [208, (2)] usa la dirección $1/\lambda$, y da $H^+(jT,jm)/(jm)\to g(\lambda)>0$. En el evento de premio al menos $jm(g-\varepsilon)>0$ coincide el premio crudo con el truncado, por lo que basta minorar la esperanza por la exponencial de ese nivel multiplicada por una probabilidad que tiende a uno. Se recupera el techo, sin aplicar logaritmos a $-\infty$ ni reemplazar $m$ por $m-1$.

La ley de semilla de [208, §1] se sigue del encierro por $n+1$ visitas y el máximo de éstas y las últimas $n$, por [59, §2]. Para el máximo afín se traslada cada sumando a destino cero. El origen accesible más lejano hacia atrás tiene distancia $D_T\sim\mathrm{Pois}(T)$ por las esperas sucesivas en filas distintas. La prueba de [208, (2)] para el máximo usa una lista finita a paso $\delta T$ y una prolongación de $4\delta T$ para incluir direcciones de los dos bordes. La cota de palabras $\binom{2u}{u}T^u/u!$ y la cola de $D_T$ permiten pasar a primera media. La dualidad de [208, (3)] exige sólo multiplicar la recta de apoyo de $g$ en $1/c$ por la dirección que se prueba. Estos pasos prescinden de las expansiones. Incluso $G(0)=1$ se sigue de $\lambda\le g\le a$.

Cada camino de $k$ marcas que alcanza $n$ avances determina sus $n$ instantes de avance entre los $k$ pasos. Con esos índices fijados, el volumen factorial de tiempos estrictamente ordenados es $T^k/k!$, válido aunque se repita una fila. Sumando los pesos de todos los testigos se obtiene $e^{bT}(bT)^n/n!$. Para $D=\lceil64T\rceil$ y $n>D$, $e^{2T}(4eT/n)^n\le(e^{1/32}e/16)^n<2^{-n}$. Para $0\le n\le D$ y $\mu=(n+1)T$, el corte inclusivo $R_n=\lceil12\mu+8D\rceil$ omite con el peso $x^n$ a lo sumo $2^{D-R_n}e^{(2b-1)\mu}\le2^{-7D}$. Se verifica $\rho=2^{-D}+(D+1)2^{-7D}$ y $Z_T\ge1$ por la vertical. Estas desigualdades no usan tasas de convergencia a la forma.

## 6. Cierre sin hipótesis de equilibrio

En [267] la pendiente $s$ se fija antes de extraer el promedio temporal. Para $h_i(0)=-si$ se tiene $\mathbb E(h_i(t)-h_0(t))=-si$. La compensación de $1+\eta_i^+$ da la media temporal de $\eta_i^+$ igual a $\mathbb EW_R(s)/R-1$. Con $\mathbb E\eta_i=s$ se deduce la identidad para $|\eta_i|$ y una cota de la media temporal de cada diferencia anclada por suma sobre un número finito de filas. Los primeros momentos en tiempo acotado están controlados por el mismo conteo de [208] y monotonía. Así $U_R(A)$ es acotado para cada lista fija. Se puede extraer conjuntamente para todas las listas enteras de soporte finito, incluida toda lista obtenida por anteposición, pues son numerables.

Anteponer la marca $i$ equivale a actualizar la altura que entra en $F_A$. El incremento es no negativo y a lo sumo $1+\eta_i^+$, nulo fuera del soporte de $A$. En la diferencia de $U_R$ se cancela el ancla. Compensar el máximo sin anclar y pasar al límite de primera media de las finitas filas da $\sum_i p_i(A)=\mathcal V(s)$ para cada lista. La lista inicial tiene $U=0$. Al leer hacia atrás el soporte es finito a todo horizonte por $D_T$ y hay finitas marcas activas casi seguramente. Antes de la marca activa número $N$ se usan soportes y precios acotados en función de $N$. El generador exponencial se mayora por $e^{\alpha\mathcal V(s)}-1$ al concentrar la masa de incrementos no negativos. Esto justifica detener la supermartingala y aplicar Fatou. Jensen da $U(A(T))\ge W_T(s)$ para la lista final aleatoria porque la desigualdad se cumple para todas las listas. Sólo se infiere la desigualdad de [267, (1)] con $\alpha>0$. Las extracciones pueden depender de $s$ y desaparecen del resultado. No se utiliza un equilibrio simultáneo para pendientes no numerables.

Con $\theta=\log b$, por traslación **de cada esperanza** y Tonelli,
$$
 Z_T\le \mathbb E (1+D_T)e^{\theta W_T(s)}
 \le (T+2)e^{\theta T\mathcal V(s)}
       \left(\mathbb E e^{2\theta(W_T(s)-T\mathcal V(s))}\right)^{1/2},
 \qquad s=\log(x)/\theta .
$$
No se han identificado las leyes conjuntas desde un origen común y hacia un destino común. Tampoco se ha supuesto independencia entre $D_T$ y el premio.

Para $s_*=\lambda b_\lambda-g(\lambda)$ se tiene $\mathcal V(s_*)=b_\lambda$, $1\le b_\lambda\le7/3$ y $|s_*|\le(8/3)\sqrt\lambda$, porque se restan dos cantidades no negativas $\lambda(b_\lambda-1)$ y $g-\lambda$ acotadas por ese último valor. Para $m\ge64$, $L=\lceil\sqrt T\rceil$ y $\theta=\log(1+1/L)$ se cumple $|\theta s_*|\le1/3$. La malla de paso $1/J$, $J=\lceil LT\rceil$, contiene un punto a distancia $\le1/J$ de $e^{\theta s_*}$ dentro de $[1/2,2]$. Como $1/\theta\le L+1$, el error en $s$ es $\le4/T$. Se minimiza en toda la malla sin conocer $s_*$. Por Lipschitz, $\mathcal V(s)<3$. Así $u=2\theta\mathcal V(s)\le6/\sqrt T\le3/8$ y $T(e^u-1-u)\le18e^{3/8}<27$. Queda el extremo superior de [267, (2)], con $27/2$ tras Cauchy–Schwarz y $\rho/(m\theta)$ por la corrección de truncamiento. El error inferior a grado fijo cuesta $O_\nu(\sqrt\lambda\,m^{-2/3})$ por las medias de §4. Con los costos exponenciales y el redondeo $O(1/m)$ se obtiene el ancho $O_\nu(\sqrt{\lambda/m}\log(2+T))$. En $m<64$ sirve la intersección con el intervalo elemental. Para $\lambda$ fija basta [56] y la cota explícita del techo al crecer $m$.

Cotejé en sólo lectura la fuente [B, §§2–2.1](../../notas/B/OSBD_presion_cubica.md), `8501c429bd373fb1`, y la desigualdad (Gauss) de [C, §2](../../notas/C/OSBD_covarianzas_KPZ.md), `980be04acc11db79`, que [223, §2] documenta con la [revisión de forma](../../avances/objetivo_2/forma/revision.md), `02cb90f8783215c3`. Su normalización $1+|s|$ y sus constantes absolutas permiten la integración de [261, §3] para la malla original, porque $2\theta(1+|s|)\sqrt T$ permanece acotado en el punto elegido. La integral hasta $\sqrt T$ se domina por una gaussiana desplazada y desde allí decae a razón al menos constante para $T$ grande. Además, la prueba recién verificada de [267] funciona con el $L$ mayor de [261], pues sólo reduce la cota de $\theta$ y mantiene el error en $s$. Produce el costo original $O_\nu(\lambda\log(2+T)/\sqrt m)$ por $1/(m\theta)$. Con ello toda la vía de certificación queda disponible sin trasladar un teorema de concentración, curvatura interior o estacionariedad de la línea superior.

## 7. Tolerancias y órdenes de cuantificadores

La concavidad da para cualquier apoyo en $\ell$ la secante derecha como cota inferior y la izquierda como superior. En ambas interviene el extremo **superior** de $g(\ell)$ para la apertura hacia afuera,
$$
 \frac{l_{\ell+h}-u_\ell}{h}\le b_\ell\le
 \frac{u_\ell-l_{\ell-h}}{h}.
$$
El ancho añadido por tres intervalos de ancho $\delta$ es a lo sumo $4\delta/h$. Para $\ell>4$ fija y $h\downarrow0$ con $\delta=o(h)$ se llega a los extremos de $\partial^+g(\ell)$. Esto por sí solo no prueba que se junten en todo punto. En $\ell=4$ el algoritmo de tres valores carece del vecino izquierdo permitido. El de valor sigue siendo válido.

Para $q,p>0$ fijos, $P>p+2$, $Q>\max(q+1,P+p+2)$ enteros, $h=\ell^{-P}$ y $\delta=\ell^{-Q}$, [64, (2)] con $H>P+2$ da para las dos direcciones
$$
 |g(\ell)+b_\ell(\pm h)-g(\ell\pm h)|
       \le C h^2\ell^{-3/2}.
$$
En efecto $L=\min(\ell,\ell\pm h)\asymp\ell$ y $L^{1/2-2H}=o(h^2\ell^{-3/2})$. El ancho total de apoyos es $O(h\ell^{-3/2}+\ell^{-Q}/h)=o(\ell^{-p})$ uniformemente sobre todos ellos. No se necesita diferenciabilidad puntual. El diámetro pequeño de [64, (3)] también es compatible con una esquina menor que toda potencia.

Los tres cálculos pueden usar una misma duplicación de tamaños. Para cada entrada racional con $\ell-h\ge4$ las tres tolerancias de valor se alcanzan por cierre a entrada fija. Para el tamaño asintótico se toma primero un grado estrictamente mayor que $2Q+2$ y se evalúa como máximo hasta la primera potencia de dos sobre $\ell^{2Q+2}$. Por [267] allí el ancho es $O_Q(\ell^{-Q-1/2}\log\ell)=o(\ell^{-Q})$ en los tres puntos, pues son comparables con $\ell$. No hace falta monotonicidad de los anchos. Con la malla original basta el exponente $2Q+3$. Las dos pruebas sólo garantizan la tolerancia final de apoyo para $\ell$ suficientemente grande según los órdenes. En una entrada concreta se verifica el ancho y, si no alcanza, se conserva la caja disponible o se refina. No hay un umbral explícito de éxito en $\ell$.

Hay dos usos diferentes. Como aproximación certificada se pueden tomar los puntos medios de las cajas. Esto ya cumple los objetivos de valor y pendiente a todo orden fijo en el eje. Incluso el cierre cualitativo de los valores a entrada fija más [64] bastaría para esa existencia sin acotar el tamaño. Para certificar específicamente las dos sumas de [260], se calculan sus intervalos propios y se toma el máximo de las distancias cruzadas a las cajas anteriores. Si se exigen tolerancias exactas $\ell^{-q},\ell^{-p}$, basta elegir $q'>\max(q,2p)$ y errores de evaluación y de las cajas $o(\ell^{-q}),o(\ell^{-p})$. La holgura de exponentes de [260, (2)] garantiza el éxito eventual, sin conocer sus constantes. No se garantiza alcanzar $\ell^{-q}$ con la propia receta de orden $q$ y sin holgura. La certificación bilateral es lo que controla la distancia a la forma infinita en cada ejecución.

Para $q$ real fijo basta también sobredimensionar por un orden racional mayor. En datos reales computables se puede elegir una potencia diádica desde una cota superior racional con error relativo controlado. Encerrar ambas elecciones en una discontinuidad de la función techo da una caja válida para la elección literal, cuyo ancho no está obligado a tender a cero sólo al aumentar los bits. El programa opera con datos racionales y una variante definida sin este problema.

## 8. Correspondencia con el programa y precisión suficiente

La clave de `recuentos` es una lista de longitudes máximas al final de cada prefijo. Para terminar en $v$ al agregar la nueva marca, todo requisito anterior a $v$ debe haberse cubierto. Desde $i$ viable esto equivale a que no haya un requisito en $(i,v)$, es decir $a_v\le i\le v$. El estado $v$ ya viable siempre mejora al tomar la nueva marca. Al terminar se maximiza sobre las filas desde el último requisito, incluido cero si el conjunto es vacío. La transición sólo necesita el vector registrado, y acumular multiplicidades no altera ninguna continuación. La inviabilidad cruda $-1$ da $0$ al tomar el piso y también peso $0$ en la tabla exponencial. Longitud cero viable da potencia uno. En semilla las exigencias son $2,\ldots,n+1$, con la fila $1$ opcional, y en visitas son todas.

`_polinomio` aplica Horner con los divisores sucesivos para $T^k/k!$. Para corte inclusivo $k_*$, la cola de la longitud o pérdida es a lo sumo $e^{-\mu}\mu R(\mu,k_*)$ por la pérdida máxima $k$. Para la envolvente con extremos distintos se usa el intervalo simétrico de radio doble, y para la exponencial de semilla el primer término omitido lleva índice $k_*+1$. Los dos casos de `_resto` se siguen del cociente geométrico o de $(h+j)!\ge h!j!$. Las llamadas internas suministran argumentos racionales. `medias` forma las diferencias de cuatro longitudes con el signo de §2 y comprueba la suma exacta antes del factor exponencial. Con los cortes por defecto de `semilla`, $h=R_n+1>12\mu+8D$ da $e^{-\mu}R(b\mu,h)\le2(e/6)^h$. Incluso $2^{D+1}(e/6)^h\le2^{-7D}$ para $D\ge256$, por $\log_2(6/e)>1+1/8$. Por tanto el distinto mayorante del código conserva el presupuesto de [261, (2)] antes de redondear.

`superior` usa $\lfloor\sqrt{\lceil T\rceil-1}\rfloor+1=\lceil\sqrt T\rceil$, el $J$ correcto y los enteros desde $\lceil J/2\rceil$ hasta $2J$. Para $D$ acortado paga $e^{bT}R(xbT,D+1)$ salvo si $D\ge64T$, cuando usa $2^{-D}$. La minimización se hace sobre la cota superior positiva de $Z_T/x^m$. El logaritmo es creciente y $m\log b>0$, de modo que el orden de minimización, división y logaritmo es válido. `forma` usa abajo la masa truncada de visitas con la penalización de §5 hacia afuera. `forma_apoyo` usa los extremos de §7 y recorta con los apoyos elementales. `distancia` calcula el máximo cruzado, válido sin hipótesis de dependencia entre intervalos.

`tamano` devuelve la menor potencia de ocho que supera o iguala $\ell^{3q/2}$. Si $q=u/v$, basta comparar $\ell^u$ con $2^{2vj}$ para elegir $m=8^j$. La primera comparación de longitudes binarias se corrige por la prueba exacta de potencia de dos, incluidos los casos de igualdad. Esta raíz está entre $\ell^{3q/2}$ y $8\ell^{3q/2}$, y corresponde a una suma parcial de [260, (4)], a lo sumo dos duplicaciones después de la elección literal. Para el segundo argumento de `dos_duraciones` hay que pasar $2^j$, la raíz cúbica entera de $m$, no la salida directa $8^j$. Las duraciones racionales son entonces exactamente las de (1) de [260]. La secante se calcula como segunda pérdida menos primera, y se resta a $b$.

**Control adicional de la aritmética.** Sea $d$ la precisión recibida por las rutinas elementales y $e_d=2^{-d}$ en este apartado. Las cuatro esquinas del producto y la inversión de intervalos que excluyen cero se evalúan en fracciones. El piso y el techo empleados al redondear son exteriores también para negativos. La raíz de un punto tiene ancho $\le e_d$, por la raíz entera y la corrección de igualdad. Para la exponencial positiva se reduce a $z=x/2^k<1$. El criterio de parada acota la cola por el doble del primer término omitido, a lo sumo $2^{-d-k-4}$. La caja diádica de la base tiene ancho $\le3\cdot2^{-d-k-4}$ e ínfimo al menos uno. Tras la potencia $2^k$ el cociente superior sobre inferior tiene logaritmo a lo sumo $3e_d/16$. Se conserva al invertir. Así el error relativo exterior es $\le e_d$ para ambos signos.

En el logaritmo de un punto se toma $x=2^k y$, $1\le y<2$, y precisión interna $d'=d+\operatorname{bitlength}(|k|)+4$. Cada serie de $2\operatorname{arctanh}$ en $[1,2]$ paga ancho $\le3\cdot2^{-d'}$ por la cola y el redondeo. Los dos extremos diádicos del argumento distan a lo sumo $2^{-d'}$ y el logaritmo es 1-Lipschitz allí. Al añadir $k\log2$ el ancho es $\le(7+3|k|)2^{-d'}\le e_d$.

Se siguen dos consecuencias para la reproducibilidad.

* En `dos_duraciones` los valores exactos de ambas pérdidas son $\le\mathbb E L_m(0,V_z)\le m a(V_z/m)=O(m\ell)$. Las colas implementadas son exponencialmente pequeñas al corte $\lceil4mV_z\rceil$, usando $R(\mu,h)\le 2(e/4)^h$ para $h\ge4\mu$. Así los errores de redondeo de forma y apoyo son $O(\ell e_d)$ y $O(m^{1/3}e_d)$, respectivamente, incluido el error de las raíces. Si $m\asymp\ell^{3q/2}$ basta $d\ge\lceil(q+1)\log_2\ell\rceil+O(1)$ con margen constante para preservar ambos órdenes. Un número fijo de bits sin control de los anchos no basta como justificación asintótica.
* En `forma` y `superior`, $d=\text{bits}+4\operatorname{bitlength}(\lceil T\rceil)$, así $e_d\le 2^{-\text{bits}}T^{-4}$. El costo inferior de la aritmética es $O(\lambda e_d)$ por el techo libre y la penalización explícita. En la malla completa, los términos con sus colas tienen un error relativo de redondeo $O(e_d)$ al evaluarse las exponenciales. La suma positiva y el mínimo lo conservan. El error absoluto del numerador logarítmico es $O(e_d)$. El error relativo en $\theta$ es $O(\sqrt T e_d)$ por $\theta\ge1/(L+1)$. En particular la caja divisora sigue positiva. Tras recortar por el techo libre basta considerar el caso en que el techo ideal de malla sea $\le a(\lambda)\le2\lambda$, pues si ya es mayor sólo cuesta el redondeo del libre. De ahí un costo $O((\sqrt T/m+\lambda\sqrt T)e_d)=O(1/m)$ para el extremo superior. La raíz usada como límite adicional de pendiente con menos bits sólo amplía hacia afuera ese límite y no aumenta el ancho de las secantes. Los anchos decimales impresos requieren además suficientes cifras si se usan para decidir tolerancias. La API conserva los extremos racionales.

## 9. Coste y pruebas finitas

Los tamaños, los cortes y el número de puntos de malla en [261] y [267] son polinómicos en $\ell$ para órdenes fijos. La cantidad de estados de `recuentos` tiene una obstrucción distinta. Para $l$ letras y $k\ge l$ consideremos
$$
  1^{a_1}2^{a_2}\cdots l^{a_l},\qquad a_i\ge1,\qquad \sum_i a_i=k .
$$
Para cualquiera de los conjuntos de requisitos usados, la longitud en $i$ es $a_1+\cdots+a_i$. Por tanto hay al menos $\binom{k-1}{l-1}$ vectores distintos en esa sola capa. El diccionario los retiene todos. Para la última semilla de la malla completa, $l=D+1$ y $k=R_D$, con $D\asymp T$, $R_D\asymp T^2$. La cantidad de estados es por ello $\exp(\Omega(T\log T))$, usando $\binom{R_D-1}{D}\ge((R_D-1)/D)^D$. El techo $(k+2)^l$ da $\exp(O(T\log T))$. Cada estado de una capa anterior al corte genera $l$ transiciones con trabajo de orden a lo sumo $l$ por transición en componentes de vector. Las multiplicidades pueden requerir hasta $1+k\log_2 l$ bits. A esto se añade el costo de operar con los racionales, que depende también de los bits de la entrada y la precisión elegida.

El menor caso permitido de la malla completa es $T=4$, $D=256$, $R_D=14384$. Sólo esa capa requiere
$$
                  \binom{14383}{256}>10^{556}
$$
estados, por cálculo entero directo. Para $T\ge4$, $R_D-1\ge56D+47$ y esta cota inferior no disminuye. La implementación con `--completa` es por tanto una especificación finita en un modelo con memoria extensible, físicamente inabordable incluso en el caso mínimo. Para las dos duraciones por separado también hay crecimiento combinatorio en el tamaño de la raíz. La fusión de prefijos y la reducción a intervalos de exigencias son exactas y ahorran enumeraciones, sin resolver esta barrera práctica.

Reproduje desde `eje/` los dos comandos de [280, §4]. El verificador aprobó las 2978 palabras y controles. Con $\ell=5,m=2$, `--grupos --h 1 --fila-max 1 --orden 24`, se obtuvieron los intervalos publicados para las individuales y la envolvente, la pérdida $[0.389354916430,0.389354916431]$, $g(5)\in[6.269777596447,9.472135955000]$ y apoyos en $[1,2.118033988750]$. Rehice además en memoria los siguientes controles independientes.

* Comparé con un cálculo de subsucesiones que conserva explícitamente la máscara de requisitos ya vistos. Verifiqué los dos signos vecinos y los de [259, (2)] con $1\le d\le8$, $3\le a\le7$. Para alfabetos de 2 a 5 y largos hasta 8, 6, 5, 4 respectivamente, cotejé sumas de pesos de base $7/4$ para las exigencias vacía, completa, de semilla y de filas impares.
* Verifiqué 1365 elecciones de tamaño por comparación directa de potencias enteras y racionales, incluidas igualdades. Contrasté 240 casos de raíces, logaritmos y exponenciales a precisiones entre 1 y 125 bits con aritmética decimal de 130 cifras y 54 cortes de semilla vertical con la expresión $e^{(b-1)T}$. A dos duraciones con $m=8$ y cortes 3 y 4 comprobé compatibilidad con las sumas truncadas independientes. Son pruebas de errores finitos, sin atribuirles por sí solas una tasa asintótica.

`forma` deja por defecto el techo libre. La convergencia por malla requiere activar `malla=True` o `--completa` y conservar los cortes por defecto, también en visitas. Con `--fila-max` se habilita un cálculo ajustable, y `--orden` por sí solo no activa la malla. Ambos recortes son legítimos con sus cotas de resto. Una sucesión de recortes fijos no está cubierta por la prueba de cierre. El ejecutable acepta un tamaño dado. La selección por orden, las dos duraciones, la comparación cruzada y la búsqueda por tolerancia son operaciones de la API y del procedimiento matemático descrito, sin un comando único que haga toda la búsqueda. No ejecuté una malla completa.

## 10. Ley puntual, campos y frontera crítica

[75, (1)] permite el perfil elegido con los relojes entre semilla y plano y conserva $-\infty$ en inviabilidad. Por [63, (1)] a soporte puntual y hoja límite, la distribución de Tracy–Widom es Lipschitz. Trasladar el umbral por $k^{2/3}(g-g_{[q]})/\sqrt\ell$ da [260, (7)] en ambos signos. La cota para la ley exacta usa grado fijo al menos uno. Para $k\le\ell^\nu$ con grado efectivo inferior a uno se usa el grado uno en esa entrada y el efectivo en el desplazamiento. Se necesita $k\to\infty$ para eliminar $k^{-2/3}$.

En [59, (1)] la variación del campo es el centro exacto menos el aproximado, dividido por $\sigma$. Los coeficientes de los errores de valor y apoyo son $K(t-s)$ y $\tau(y-x)$. En [209, (1)] los coeficientes son $j-i$ y $T(t-s)-\ell(j-i)$, respectivamente, con $T=K\ell$. Como
$$
 j-i=K(t-s)+2K^{2/3}(y-x)+O(R+1),
$$
el segundo es $-2\ell K^{2/3}(y-x)+O(\ell(R+1))$, usando los índices efectivos y los tiempos nominales. Se evitó sumar dos errores de pendiente de orden $T$. En ambas cartas, con $s_K=\sqrt\ell K^{1/3}$ y las escalas permitidas, el costo sobre el dominio correspondiente queda acotado por
$$
 C R\big(K^{2/3}\ell^{-q-1/2+\epsilon}
       +K^{1/3}\ell^{-q/2-1/2+\epsilon}\big).
$$
El avance usa la diferencia de índices y la altura puntual usa $k$ columnas. La cota no deja un término de una columna de altura $\ell$ sin cancelar.

Para un grado efectivo $\nu<3q/2+3/4$ se toma $\epsilon$ de modo que $\eta=\min(q+1/2-2\nu/3, q/2+1/2-\nu/3)-\epsilon>0$. Si $R=K^\xi$ con $5\nu\xi<\eta$ y $\xi$ menor que los exponentes ya disponibles, el costo es $o(R^{-4})$. Restringir el dominio y las perturbaciones de los índices sólo disminuye los supremos, y la cota de fallo anterior implica $O(R^{-100})$ para el nuevo $R$. En la segunda carta se mantiene la convención $\mathcal D_{R/2}$ de [209]. Para escalas sólo equivalentes en [59] se conserva la convergencia en compactos, con interpolación de malla determinista decreciente por el máximo de los errores en sus vértices sobre compactos ampliados. El enunciado con tasa requiere las perturbaciones y equivalencias cuantitativas de [87]. Los traslados son simultáneos en los perfiles admisibles, sin cambiar el acoplamiento y sin sumar una afirmación de comparación con el libre en los mismos relojes.

Si $K^{2/3}(g-g_{[q]})/\sqrt\ell\to C$ y $2K^{1/3}\sqrt\ell(b_\ell-\widehat b_{[q]})\to D$ finitos en el régimen de los lemas invocados, los desplazamientos en compactos son $C(t-s)+D(y-x)$ y $C(t-s)-D(y-x)$. El segundo acompaña al paisaje reflejado. Puntualmente el corrimiento es $+C$ con la normalización correspondiente. Si $K=\ell^{3q/2+3/4+o(1)}$ el costo de pendiente es $O_\epsilon(\ell^{-1/4+\epsilon+o(1)})$. El valor no queda decidido con ese mismo orden, ni en magnitud límite ni en signo. El criterio suficiente $a_*<(6q+3)/(6q+7)$ para $k=t^{a_*+o(1)}$ proviene de $a_* /(1-a_*)<3q/2+3/4$. Para $q=5/2$ se recuperan $9/2$ y $9/11$. Aumentar el orden fijo cubre cualquier grado fijo. No se ha utilizado uniformidad en órdenes divergentes, ni la solución posterior de la meta B.

**Conclusión.** Las identidades de grupos, la serie por escalas, las dos recetas para el apoyo y los certificados bilaterales satisfacen el alcance de la [consigna A](../GOAL_EJE_FORMA_Y_UNIFORMIDAD.md). Las tasas asintóticas y las verificaciones de ancho en una entrada tienen justificaciones distintas. En particular, la exactitud matemática de los certificados no da por sí misma una evaluación práctica de orden alto ni identifica el coeficiente siguiente de la expansión explícita.
