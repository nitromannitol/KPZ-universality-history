# Un cruce de dos óptimos basta para el sentido difícil de (Vacio)

**12 de diciembre de 2026.** Esta prueba simplifica [I] §§6–10. Usa dos primeras líneas, un único horizonte de comparación y la desigualdad de ocurrencia disjunta. Prescinde del equilibrio de la segunda línea, de (Pol) de [G] y del récord bilateral de [I] §7. Se obtiene una versión geométrica de (Hueco). Sigue haciendo falta una estimación independiente para descartar esos huecos y así probar (Objetivo).

## 1. Enunciado

Se supone (CU) en un intervalo abierto y se fija $2<p\le3$, $\gamma=(p+1)/(p-1)$. La ley es la del acoplamiento estacionario por los mismos relojes antes y después del instante inicial, desde un sitio ordinario, sin sesgo de Palm. Se usan $A,B$ para las alturas de pendientes $\rho$ y $\rho+\delta$, respectivamente. Por orden, $B_i(s)-A_i(s)$ es no creciente en $i$. Las alturas evolucionan sin volver a anclarlas dentro de la losa.

**Proposición.** Si $\Delta_b(\rho)=O(b^p)$ falla en un compacto interior, se pueden elegir pendientes móviles en un intervalo compacto interior un poco mayor y escalas

$$
m=\Delta_b(\rho)/b^p\longrightarrow\infty,\qquad
H=1/b,\quad t=1/\Delta_b(\rho),\quad R=\sqrt{tH},\quad d=H/R\longrightarrow0.
$$

Existen constantes $\tau,h,\lambda,\epsilon_*>0$, independientes del índice de la sucesión, tales que para $T=\tau t$, $\ell=\lfloor hR\rfloor$ y $\delta=\lambda d$, con probabilidad al menos $\epsilon_*$ **todo óptimo de $B$ hacia $(0,T)$ se encuentra con todo óptimo de $A$ hacia $(\ell,T)$**. En ese evento

$$
\eta_i^{\rho+\delta}(T)=\eta_i^\rho(T)\qquad(1\le i\le\ell).
\tag{1}
$$

Un encuentro significa ocupar el mismo vértice, incluyendo las posiciones inmediatamente anteriores e inmediatamente posteriores a las marcas. Si dos caminos se encuentran, se intercambian sus tramos finales. La suma de premios, incluidos los valores iniciales propios de cada camino, se conserva. Por lo tanto

$$
B_0(T)+A_\ell(T)\le B_\ell(T)+A_0(T).
$$

El orden da la desigualdad contraria y fuerza (1). Para esta implicación basta que se encuentre un par. La prueba dará la afirmación simultánea más fuerte.

Por estacionariedad, $\mathbb P(J_\delta>\ell)\ge\epsilon_*$. Además

$$
\delta^\gamma R=\lambda^\gamma m^{1/(p-1)}\longrightarrow\infty.
$$

En consecuencia el ajuste localmente uniforme de $\delta^\gamma J_\delta$, incluso (UnVacio) con un error suficientemente pequeño, implica la potencia de presión. En particular, para $p=3$, la escala de la contradicción excede $\delta^{-2}$ por un factor divergente.

## 2. Insumos de las notas y elección de escalas

Se toman como lemas previos la existencia, el orden y el flujo $v(s)$ de [A] §3, la cota cuadrática de [B] y el teorema de puentes [F] §2 (Pu). No se presupone ninguna estimación espacial a potencia crítica. En [A] el costo $1+(1-c)\eta^++c\eta^-$ tiene coeficientes estrictamente positivos. Al promediar desde la recta redondeada, (MinE) y Fatou fuerzan igualdad de costos en el límite. La unicidad del minimizador para $c=v'(s)$ fuerza densidad determinista, y (Can) fuerza el orden en cualquier acoplamiento estacionario de relojes comunes. Aquí sólo se requieren primer momento, estacionariedad conjunta e independencia respecto de los relojes futuros. En particular

$$
\mathbb E|\eta^s_0|=2(v(s)-1)-s
$$

es uniformemente acotada en los compactos usados. La demostración de abajo trata explícitamente la falta de acceso incluso en el paso de segundo momento.

Ampliamos el compacto del fallo a un intervalo compacto $I$ contenido en la región de (CU), dejando margen exterior para los desplazamientos. Como en [F] (Esc), para $\zeta\downarrow0$ se maximiza

$$
\min(1,\operatorname{dist}(s,\partial I))^{4000}\Delta_a(s)/a^p,
\qquad s\in I,\quad \zeta\le a\le a_0 .
$$

El máximo diverge. Escribimos $\rho,b$ para los maximizadores, $d_0=\min(1,\operatorname{dist}(\rho,\partial I))$, $M=m b^{p-3}$, $c=v'(\rho)$. La cota $\Delta_a(s)\le Ca^2$ da $b\to0$, $m\le C/b$, $d_0\gtrsim b^{1/4000}$, $t\gtrsim b^{-2}$, $d\lesssim\sqrt b$. En $I_*=[\rho-d_0/10^4,\rho+d_0/10^4]$,

$$
\Delta_a(s)\le 2m a^p\le 2M a^3\quad(b\le a\le a_0),\qquad
\Delta_a(s)\le 2M b^2a\quad(0<a<b).
$$

La segunda cota usa convexidad en $a$. En particular $M t=H^3$. Para $D\ge1$ fijo, (SupPu) vale con $b_*=b/(4D)$ y $M_*=2(4D)^2M$ hasta duración $2Dt$. Por (Pu) y la parábola de (ParPu), para $u=\theta t$, $0<\theta\le 2D$ fijo y $|k-cu|\le C_0R+2$,

$$
\left\|\big(uv(\rho)-\rho k-H^+(u,k)\big)^+\right\|_2
\le C_D\theta^{1/3}H + C (k-cu)^2/u.
\tag{2}
$$

Se sustituye por cero el premio inaccesible sólo para momentos. La probabilidad de falta de acceso es $O(e^{-c_1u})$ por el cono de Poisson. El margen en velocidades es suficiente porque $R/t=o(d_0)$ y $u^{-1/1000}=o(d_0)$ para cada $\theta$ fijo. Para $\theta\le 1$ se toma $D=1$ independientemente de $\theta$. Puede cambiar el índice a partir del cual vale la estimación. La pérdida parabólica cuenta por separado.

## 3. Excursión con dos extremos deterministas

Reproducimos una variante de [G] (PunQ) para dejar claro que no requiere la potencia mejorada. Habrá $\tau,z,\pi>0$ fijos y $n=c\tau t+O(R)$ determinista, posiblemente dependiente del índice, tales que

$$
\mathbb P\{H_{0,\tau t}(-n,0)+\rho n-\tau t v(\rho)\ge zH\}\ge\pi.
\tag{3}
$$

Para $D\ge1$ grande fijo, sean $s=Dt$, $N=\lceil R\rceil$, $I_j=[jN,(j+1)N)\cap\mathbb Z$, $k=\lfloor cs\rfloor$. Definimos

$$
Z_j=\exp\left\{b\max_{i\in I_j,\ x\in I_0}
[H_{0,s}(i,k+x)+\rho(k+x-i)-s v(\rho)]\right\}.
$$

El exponencial de $-\infty$ vale cero. En cada losa se traslada la partición por $k$. Para un destino final fijo en el bloque central, la exponencial del máximo con origen libre se acota por la suma sobre listas de bloques de los productos de sus máximos por losa. Independencia temporal, traslación, raíz de orden igual al número de losas y definición de la presión dan

$$
e^D\le \sum_{j\in\mathbb Z}\mathbb E Z_j.
$$

Para $s'=\rho,\rho\pm d$, el máximo en $k+I_0$ de $W_s^x(s')-s v(s')$ tiene momento exponencial a parámetro $2b$ a lo sumo $C e^{CD}$. En efecto, desde el destino ganador se prolonga durante $t$ hasta un sitio fijo cerca del centro más $ct$. El costo inclinado es $O(H)$ con probabilidad condicional al menos $1/2$ por (2), pues cambiar de $\rho$ a $s'$ sólo cuesta $O(td^2+dR)=O(H)$. La supermultiplicatividad en el tiempo da para el destino fijo la cota $\exp\{(s+t)\Delta_{2b}(s')\}\le e^{C(D+1)}$. Esta supermultiplicatividad se obtiene eligiendo primero el ganador de la última losa y prolongándolo hacia atrás de manera óptima en la primera losa independiente.

Por tanto $\mathbb E Z_j^2\le C e^{CD}$. Usando $s'=\rho-d\operatorname{sgn}(j)$, la corrección en el exponente es a lo sumo $C(1+D)-|j|$ por (CU) y $bdR=1$, así que $\mathbb E Z_j\le C e^{C'D-|j|}$. Se toma $D$ grande fijo. Fuera de $|j|\le (C'+2)D+3$ la suma es a lo sumo uno. Dentro, algún $j$ determinista tiene $\mathbb E Z_j\ge2e$. Cauchy–Schwarz da $\mathbb P(Z_j>e)\ge\pi_0>0$.

Partimos **ambos** bloques de ese par en intervalos de longitud $\lceil\varepsilon^{2/3}R\rceil$. Alguna pareja de intervalos retiene una probabilidad al menos $c_2\varepsilon^{4/3}\pi_0$ de contener un camino que supere $H$ de excedencia inclinada. Antes y después de la losa central añadimos dos losas independientes, cada una de duración $\varepsilon t$. Desde el centro del primer intervalo menos $c\varepsilon t$ y hasta el centro del segundo más $c\varepsilon t$, redondeando a enteros, se conectan los extremos elegidos con los relojes centrales. Por (2), el costo individual es a lo sumo $C\varepsilon^{1/3}H$ con probabilidad condicional al menos $3/4$, contando la falta de acceso como fallo. Se fija $\varepsilon$ pequeño para que la suma de los dos costos sea menor que $H/2$. Trasladando obtenemos (3) con $\tau=D+2\varepsilon$, $z=1/2$. Esta construcción evita invocar un tubo para (3).

## 4. Dos puntas próximas y un cambio pequeño de pendiente

Fijemos $T=\tau t$ y $n$ de (3). Para $x=0,\ell$ escribamos

$$
Y_x=A_x(T)-A_{-n}(0)+\rho(n+x)-T v(\rho),\qquad
\mathcal F=\sigma(A(0),B(0)).
$$

Tomamos las constantes iniciales de las alturas determinadas por sus gradientes. Se tiene $\mathbb E Y_0=0$ por estacionariedad y flujo. Por (3) e independencia de las marcas futuras,

$$
q_0(v):=\mathbb P(Y_0>vH\mid\mathcal F)\ge\pi\quad(v<z).
$$

También existe $d_*>0$ tal que $\mathbb P(Y_0<zH/2)\ge d_*$. En efecto, en acceso, $Y_0^-$ se domina por el déficit de (2) desde $-n$, de segunda norma $O(H)$. En falta de acceso se tiene $A_0(T)\ge A_0(0)$ y la primera media de $Y_0^-$ sobre esa excepción es $O(Te^{-c_3T})$, por independencia del perfil inicial. Para $r_*=\mathbb P(Y_0<zH/2)$ resulta

$$
0=\mathbb E Y_0/H\ge (z/2)(1-r_*)-C\sqrt{r_*}-o(1).
$$

Así se puede evitar un segundo momento del perfil en [I] (PerRec). En particular, para $v\in E=[z/2,3z/4]$,

$$
\mathbb E[q_0(v)(1-q_0(v))]\ge\pi d_*.
\tag{4}
$$

**Oscilación de los valores.** Para $0<h\le1$ fijo y $\ell=\lfloor hR\rfloor$ afirmamos

$$
\mathbb E|Y_\ell-Y_0|\le C\sqrt h\,H.
\tag{5}
$$

Por estacionariedad basta la estimación inicial. La probamos junto con la cota de máximos de [G] (UnPuR). A duración $u=h^{3/2}t$, con $x=\lfloor cu\rfloor$ y $|i|\le hR$, consideremos

$$
Z_i'=A_x(u)-A_i(0)+\rho(x-i)-u v(\rho).
$$

Para $i$ determinista la media es cero. Para cualquier $i$ elegido por el perfil inicial, la media de la parte negativa es a lo sumo $C\sqrt h\,H$. En acceso se aplica (2) condicionalmente, con $|x-i-cu|\le hR+1$ y $(hR+1)^2/u\le C\sqrt h\,H$. En falta de acceso se usa el camino vertical y se controla la diferencia de alturas iniciales por la suma de los valores absolutos de los gradientes desde $-\lfloor hR\rfloor$ hasta $x$, cuyo costo en media es $O(u)$ para cada $h$ fijo e índices suficientemente avanzados. El error de acceso multiplica esa cota por $O(e^{-c_4u})$ condicionando primero en el perfil inicial. Ninguna constante de (5) crece al reducir $h$.

Poniendo $X_i=A_i(0)-A_0(0)+\rho i=Z_0'-Z_i'$ y eligiendo $i$ que maximice $X_i$ se obtiene $\mathbb E\max_{|i|\le hR}X_i\le C\sqrt h\,H$. Como $\mathbb E X_\ell=0$, se concluye (5) por $\mathbb E|X_\ell|=2\mathbb E X_\ell^+$. Además, por traslación y concatenación de intervalos de longitud $\lfloor R\rfloor$, para $y=-\lfloor cT\rfloor$ y $L\ge1$,

$$
\mathbb E\max_{|i-y|\le 2LR}
[A_i(0)-A_y(0)+\rho(i-y)]\le CLH.
\tag{6}
$$

Basta sumar los máximos no negativos de los incrementos a partir de los extremos de los intervalos recorridos hacia cada lado con $h=1$.

**Localización y comparación.** Sea $D(i)=A_0(T)-A_i(0)-H_{0,T}(i,0)$, infinito en falta de acceso. Para $L$ mayor que una constante fija se tiene, salvo error $C/L+o(1)$, simultáneamente en $L_j=2^jL$, $j\ge0$,

$$
L_jR\le |i-y|\le 2L_jR\quad\Longrightarrow\quad D(i)\ge c_5 L_j^2 H .
\tag{7}
$$

En efecto, por el cono de Poisson se pueden descartar los orígenes con $|i-y|>C_0T$ salvo error exponencial, eligiendo $C_0$ grande. Para $L_jR\le C_0T$ se escribe

$$
H_{0,T}(i,0)-\rho i-Tv(\rho)
\le W_T^0(\rho+w)-Tv(\rho+w)
+C T w^2-w(-i-cT).
$$

Elegimos el signo de $w$ igual al de $-i-cT$ y $|w|=\theta_0 L_jd$, donde $\theta_0>0$ es pequeña fija según $C_0,\tau$ y el compacto ampliado. Los dos últimos términos suman a lo sumo $-c_6 L_j^2H$. Los dos máximos lineales centrados no superan $c_6 L_j^2H/4$ salvo error $C e^{-c_7 L_j^2}$. Para esto se usa Chernoff a parámetro $b$ y $T\Delta_b(\rho+w)\le2\tau$ cuando $\rho+w\in I_*$. Fuera de $I_*$ se usa $T\Delta_b(\rho+w)\le CTb^2=o(L_j^2)$, ya que $L_j^2\gtrsim t b d_0^2$ y $b=o(d_0^2)$. El término de perfil en (6) no supera $c_6 L_j^2H/4$ salvo error $C/L_j$. Finalmente, la parte negativa de $A_0(T)-A_y(0)-\rho y-Tv(\rho)$ tiene media $O(H)$ por (2) y el tratamiento de falta de acceso ya usado. Markov y suma geométrica prueban (7).

Sean $a$ un origen óptimo de $A$ hacia $(0,T)$ e $i$ cualquiera de los orígenes óptimos de $B$ hacia ese mismo destino. Si $U_j=B_j(0)-A_j(0)$, la optimalidad da

$$
0\le D(i)\le U_i-U_a .
\tag{8}
$$

En (7) se tiene $|a-y|\le LR$. La oscilación de $U$ en $|j-y|\le2L_kR$ tiene media a lo sumo $4 L_kR\delta$ por monotonía. Con $\delta=\lambda d$, la probabilidad de que alguna de estas oscilaciones alcance $c_5 L_k^2 H$ es a lo sumo $C\lambda/L$. En el complemento, (7) y (8) implican $|i-y|\le LR$. Aplicando Markov una vez más a la oscilación central obtenemos para cada $e>0$

$$
\mathbb P\{\exists\ i\text{ óptimo de } B\text{ hacia }(0,T):D(i)>e H\}
\le C/L+C\lambda/L+C L\lambda/e+o(1).
\tag{9}
$$

Así podemos asegurar que todos esos caminos, al valorarlos con $A$, son casi óptimos. La multiplicidad de orígenes no requiere ninguna unión sobre sitios.

## 5. Ocurrencia disjunta en la ventana final

Sea $\mathcal M$ el evento de encuentro entre **cada** par de óptimos indicado en la proposición. Si falla, hay un par que no se encuentra y en particular no comparte marcas cobradas. En $\{Y_0>(v+2e)H\}$, fuera de $\mathcal M$, de la excepción de (9) y de $\{|Y_\ell-Y_0|>eH\}$, las dos trayectorias dan certificados disjuntos para $Y_0>vH$ e $Y_\ell>vH$ en el mismo perfil $A$. En efecto la primera cobra el premio individual máximo desde su propio origen, al ser óptima para $B$, y al sustituir el perfil pierde a lo sumo $D(i)$ respecto del óptimo para $A$.

Condicionalmente en $\mathcal F$ los dos eventos son crecientes en las marcas futuras, ya que las marcas adicionales se pueden cobrar sin cambiar de fila. Para aplicar [H] §4.2 se acotan primero los orígenes a una caja finita que incluya ambos destinos. Se discretiza el tiempo por celdas con indicadores de ocupación independientes. A partir de cierto refinamiento casi seguramente no hay empates entre tiempos en esa caja y cada lista de marcas cobradas certifica todavía la excedencia. En bits de parámetros $p'\le1/2$ la inducción de ocurrencia disjunta usa, para el último bit, probabilidades de secciones $a_i,b_i$ de los eventos y $c_{ij}$ de sus ocurrencias disjuntas. Con bit uno a lo sumo un certificado lo usa y la intersección de las opciones contiene la ocurrencia disjunta con bit cero. De allí

$$
\mathbb P(\text{ocurrencia disjunta})
\le(1-2p')c_{00}+p'(c_{10}+c_{01})
\le (1-2p')a_0b_0+p'(a_1b_0+a_0b_1)
\le\mathbb P(\text{primero})\,\mathbb P(\text{segundo}).
$$

La última diferencia a favor del producto es $p'^2(a_1-a_0)(b_1-b_0)$. Se pasa al límite en la malla y se agotan los orígenes. El evento de que existan dos caminos testigos con marcas disjuntas es creciente en el conjunto de orígenes disponibles. No se condiciona en los óptimos elegidos ni en su localización.

Con $q_\ell(v)=\mathbb P(Y_\ell>vH\mid\mathcal F)$ y $r_9$ igual a la cota de error de (9), resulta

$$
\mathbb E q_0(v+2e)
\le\mathbb E[q_0(v)q_\ell(v)]
+\mathbb P(\mathcal M)+r_9+ C\sqrt h/e.
$$

La integral en la recta de $\mathbb E|q_0(v)-q_\ell(v)|$ es a lo sumo $\mathbb E|Y_\ell-Y_0|/H$ por Tonelli y el acoplamiento. Integrando en $E$, de longitud $|E|=z/4$, y usando (4), (5) y la monotonía de $q_0$ se obtiene

$$
|E|\pi d_*
\le 2e+C\sqrt h
+|E|\big(\mathbb P(\mathcal M)+r_9+C\sqrt h/e\big).
$$

Se fija primero $e$ pequeño, luego $h$ pequeño, después $L$ grande y finalmente $\lambda>0$ pequeña. Cuando el índice es suficientemente grande resulta $\mathbb P(\mathcal M)\ge\pi d_*/2$. Esto prueba la proposición.

## 6. Qué se verifica de la variante finita de [I]

En la ruta original también es lícito iniciar la segunda línea con espera cero. Para cada $s>0$ escribamos $U_i^s=B_i^s-A_i$ con $B^s$ de pendiente $\rho+s$, y arranquemos $r_i^s=U_i^s$. El sufijo $\sup_{k\ge i}r_k^s$ coincide inicialmente con $U_i^s$ por orden. En una marca de $j$, con $p_j=(\eta_j^\rho)^+$, $q_j=(\eta_j^\rho)^-$, se actualizan sólo

$$
r_{j-1}'=r_{j-1}-p_j,\qquad r_j'=\max(r_j,r_{j-1}-q_j).
$$

El máximo del par se preserva porque $p_jq_j=0$. El único sufijo modificado es el de índice $j$, cuyo valor nuevo es $\max(U_j^s,U_{j-1}^s-q_j)$, precisamente la actualización de $B_j^s-A_j$. En horizonte finito se puede cortar por sitios sin marcas y pasar al supremo sobre cortes crecientes. Así $Q_i^s=U_i^s-r_i^s\ge0$ en todo tiempo. Una caída estricta de $U^s$ de $i-1$ a $i$ fuerza $Q_{i-1}^s=0$.

Para $s'>s$ los gradientes $S_i^s=r_{i-1}^s-r_i^s$ están inicialmente ordenados. En una marca de $j$ los términos dependientes de $S_j$ en las salidas son $\min(S_j,q_j)$ y $(S_j-q_j)^+$, ambos crecientes. Se conserva el orden. La identidad $Q_i^s=\sup_{n\ge0}(-\sum_{k=i+1}^{i+n}S_k^s)$ da $Q_i^s\ge Q_i^{s'}$, y para $\Phi_i=Q_i^s-Q_i^{s'}$ obtenemos exactamente

$$
\Phi_i-\Phi_{i-1}=\eta_i^{\rho+s'}-\eta_i^{\rho+s}-(S_i^{s'}-S_i^s),\qquad
\eta_i^{\rho+s}>\eta_i^\rho\ \Longrightarrow\ \Phi_{i-1}=0 .
$$

Por tanto (TransQ) no requiere el paso al pasado infinito. Si se importan los controles de puentes y tubos de [I] §7, el empalme de (QB) a cuantil fijo sólo exige elegir primero $D$ para el error admitido, después $K$ para que $D^4t/K^{2p/(p-1)}\le T$ y $CD^5/K^{2/(p-1)}$ sea pequeño, y al final el índice. Esta última observación es condicional a esos controles. La prueba de §§1–5 reemplaza todo ese empalme.

## 7. Alcance y vía temporal

Para $n\ge1$, si los gradientes coinciden en $[-n+1,0]$, una discrepancia de los aumentos en la fila cero exige al menos una cadena de marcas en esas $n$ filas en orden creciente. En los relojes futuros la cadena más rápida tiene ley de suma de $n$ exponenciales independientes de tasa uno. Por traslación y Chernoff,

$$
\mathbb P(J_\delta>n)\le\mathbb P(\mathcal T_\delta>n/2)+e^{-c_8 n}.
$$

Esta comparación usa el reloj completo y no atribuye independencia a las transmisiones seleccionadas por los dos equilibrios. Con la proposición demuestra la suficiencia en (TiempoV) sin usar la segunda línea. La dirección directa de (Vacio) sigue de [F] (EspP) aplicada por separado a ambas sumas ordinarias, pues en coincidencia una se aparta al menos $n\delta/2$ de su media. La potencia en el exponente es $n\delta^\gamma$ para $\delta\le1$. No se obtiene por esta vía una mejora de la potencia disponible.

La conclusión geométrica sugiere otra estimación suficiente. En las escalas de §2 con $p=3$ bastaría que la probabilidad de encuentro de **todos** los pares en §1 tendiera a cero para cada $\lambda,h,\tau>0$ fijos. Esto es sólo un blanco alternativo. Bajo (CU) sigue abierto cómo excluir que dos óptimos con esas pendientes cercanas confluyan a pesar de la separación de las puntas.

## 8. Control de las dependencias del puente

La parte utilizada de [F] termina en §2.5 y §3.1. Se cotejaron los siguientes pasos, incluidas las condiciones que permiten variar el intervalo de pendientes. La prueba de §§1–5 no usa la implicación de [F] §3 desde (Aj), ni (TubPu) de §2.6.

**[C] §2.** En la normalización $a=(1+|r|)^{-1}$, $\lambda=ar$, $X_t=a W_t(r)$, $m(t)=\mathbb E X_t$, el acoplamiento con un equilibrio fijo multiplicado por $a$ acota uniformemente $m'(t)$, ya que la discrepancia absoluta media de los gradientes sólo disminuye. Para el semigrupo inverso, el salto del valor esperado $V_s$ se acota por la media de $a+\eta_i^+$ del perfil escalado a tiempo $s$, igual a $m'(s)$. La suma de los saltos es $\partial_s V_s$ por compensación del máximo sobre el soporte finito. La cuerda de $e^{\theta x}$ en $0\le x\le m'(s)$ es un mayorante para **ambos** signos. El cambio de tiempo $T'(s)=\theta m'(s)/(e^{\theta m'(s)}-1)$ da deriva no positiva y $T(s)=s+O(|\theta|s)$ uniformemente. De ahí (Ent). Para $\theta=b/a$ positivo pequeño y $r$ en un compacto, al dividir por el tiempo se recupera directamente $\Delta_b(r)\le C b^2$. Así se puede usar [C] también en lugar de [B].

Para (Suma) la cola en desplazamientos $n>Dt$ se puede acotar por $\mathbb E[(M_t+1)e^{\theta M_t}\mathbf 1_{\{M_t>Dt\}}]$, ya que cada premio escalado con inclinación está acotado por el número de marcas $M_t$ y hay a lo sumo $M_t+1$ opciones. Por [A] (Cam), eligiendo $D$ grande esta cola es $O(e^{-t})$ para $t\ge1$ y $\theta$ pequeño. La submultiplicatividad de la suma y (Ent) dan $0\le t a v(r)-m(t)\le C(\theta t+\log(e+t)/\theta)$, que a la elección de [C] da (Lin) y luego (Gauss).

**[C] §3.** La malla en $\lambda$ de (Losa) es legítima incluso al aproximar $\pm1$, por la cota $2M_\tau$ de la constante de Lipschitz. El nivel terminal de (Ero) tiene $C_0\delta_t/t\ge1/10$ y obliga a $n/t\in[1/20,19/20]$ cuando el minorante no es vacío. Basta [A] (Inf) con tolerancia fija, uniforme por compacidad. En el paso inductivo los óptimos $q_\pm$ existen a una misma pendiente, por la minimización de una envolvente afín finita. El extremo más cercano a $q_*$ asegura $y\in[q_-,q_+]$ por $a/b\le1$. Al sustituir $W(r)\ge\tau v(r)-eJ(r)$ en la concatenación, el coeficiente que se resta a $J(r)$ es efectivamente $C_0\delta_h+(1+2b/a)e$, admisible por (Marg). La unión sobre losas y filas es anterior a la elección de esos extremos. Se obtiene (Pto) sin exigir independencia tras elegirlos.

**[F] §§2–3.** En la notación interna de [F] §2, (Pto) da (IniPu) porque el déficit con $H^+$ es a lo sumo $Cs$. La selección de norma débil da $N(u,l)\le C A(u/s)^{1/6}$ dentro del margen reducido. En (EscPu), $s\ge t^{1/3}$ y $d_*\gtrsim\Gamma s^{-7/800}$ bastan para $d_*\ge s^{-1/40}$, pues $3/1000+7/800<1/40$. En (VenPu) el desvío de velocidad del conector es $O_{\alpha,\beta}(s^{-1/15})=o(d_*)$, con $qK_*\le C s^{1/5}$, y $(Mu)^{-1/3}\ge b$ porque $u\le t$. El momento del extremo prolongado sólo necesita la cota de presión a ese parámetro. No importa que el tiempo prolongado exceda $t$.

Para la suma de (FuPu), en cada nivel $a_l d_l\ge D B\,2^{l/12}$ y $u a_l^2\le B$. La primera losa puede empezar fuera de la ventana y se suma allí una serie geométrica cuyo incremento en el exponente es de orden al menos $B/(Ms)^{1/3}$. Esta razón diverge para cada $q>0$ fijo. La constante de error de (VenPu) puede depender del mínimo de $q$, pero el radio $D_2 R_B$ de (FuPu) sólo requiere elegir $D$ según la penalización, las cotas de forma y los dos márgenes fijos. En (BloPu), para cada $q$ fijo, el límite superior de los momentos exponenciales normalizados es a lo sumo uno por integración de (VenPu) desde $\xi>0$ y luego $\xi\downarrow0$. La probabilidad inferior y el radio relativo del tubo se eligen por tanto uniformes en $q$ tras avanzar el índice en función de $q$.

Esto permite en (RecPu) colocar cualquier número **fijo** de tubos disjuntos reduciendo después $q$ si $y$ es acotado. Para $y\to\infty$, (IniPu) y (RecPu) dan $yK_*\lesssim s^{1/6}\sqrt{\log(e+s)}$, compatible con $q=\delta y$. Dos tubos independientes con error individual $O_\delta(y^{-p_0})$ bastan. En los dos casos el costo de los conectores, multiplicado por $y^{p_0}$ en probabilidad, es a lo sumo $C\epsilon^{p_0/6}+o(1)$ por (MenPu) y la cola exponencial del acceso. Primero se fija $\epsilon$, luego los tubos y por último se toma el límite de la sucesión. Se puede reducir $\epsilon$ al final y se contradice (RecPu). La integración de la norma débil con $p_0>2$ da la segunda norma usada en (2). Ese $p_0$ es un orden de momento auxiliar, independiente de la potencia de presión de [G].
