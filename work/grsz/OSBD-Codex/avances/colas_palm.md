# Dos extremos de un intervalo de coincidencia temporal

**12 de diciembre de 2026.** Se demuestra un balance de esperas entre filas, su versión en ventanas temporales logarítmicas y un criterio suficiente para (Objetivo). La cota cuantitativa (Der) del criterio sigue abierta. El balance sí da una cota inferior puntual, (Flujo), en términos de la caída de la cola de Palm. La prueba de la reducción no usa la implicación difícil de [I] (Vacio), ni [G] (Pol). Las secciones 7 y 8 incorporan el peso por longitud de [palm_unidades.md](palm_unidades.md) para simplificar el criterio y estudiar la estabilidad de los pares de entradas. En §4.4 de esa nota se mejora también el error de (Mem) y (Loc).

## 1. Muestreo y transporte entre filas

Sean $r_0=\rho$, $r_1=\rho+\delta$, y dos equilibrios enteros ordenados con los mismos relojes. Usamos estacionariedad espacio-temporal, densidades espaciales deterministas, primeros momentos y corrientes deterministas $v(r_a)$, con

$$
\nu=v(r_1)-v(r_0)>0.
$$

Las identidades de §§1–2 sólo requieren esas condiciones y la construcción causal de [A]. Para las cotas de §§3–8 tomamos (CU) en un intervalo abierto, $\rho$ en un compacto interior y ambas pendientes en un compacto ligeramente mayor. Todas las constantes son uniformes en este régimen y $\nu\asymp\delta$.

Sean $A^a$ las corrientes bilaterales de la fila $-1$, entradas a la fila 0. La pareja es independiente del reloj $N$ de la fila 0. Para justificarlo, en cualquier ventana acotada se empieza antes de la ventana, con el par de perfiles independiente de todos los relojes futuros. Las entradas sólo usan las filas hasta $-1$. La afirmación bilateral se sigue en cilindros. La salida de cada perfil está dada por [A] (Cola). En efecto la alternativa que prolonga la altura desde $-T$ cobra sólo $N(-T,t]$ y se vuelve irrelevante por $v(r_a)>1$ y la ley fuerte bilateral. Esto permite reconstruir ambas alturas relativas en 0 incluso en un instante de llegada elegido por el par de entradas.

En cada marca de $-1$ llegan tantas unidades como indica el salto de $A^1-A^0$. En cada marca de 0 salen tantas como indica la diferencia de saltos de salida. Las intensidades por **unidad** en ambas filas son $\nu$. La cantidad dentro es $L_0(t)=\eta_0^1(t)-\eta_0^0(t)$, por conservación, y cada salida es a lo sumo el inventario que la precede. Emparejamos por orden de llegada, fijando el orden interno de cada lote.

Más precisamente, sea $K(t)$ una primitiva entera de las entradas de unidades, anclada en cero. La primitiva de las salidas es $K(t)-L_0(t)$. Ambas tienden a $\pm\infty$ al ir hacia $\pm\infty$ por las corrientes deterministas y Birkhoff bilateral para los incrementos de tiempo uno. Cada nivel entero $j$ se cruza en una entrada $\tau_j$ y una salida $\sigma_j\ge\tau_j$. Los empates corresponden a lotes. El emparejamiento es covariante bajo traslaciones temporales, que sólo renumeran los niveles.

Escribimos $\mathbb E_*$ para Palm **por unidad de entrada**, definida por

$$
\nu\mathbb E_*F=\mathbb E\sum_{j:\,0<\tau_j\le1} F_j .
$$

Aquí $F_j$ es un observable relativo a la unidad $j$, sin dependencia de su número absoluto. En Palm se usa la unidad elegida como $j$ y $\tau_j=0$. Ponemos

$$
g=\tau_{j+1}-\tau_j,\qquad g'=\sigma_{j+1}-\sigma_j,\qquad
W=\sigma_j-\tau_j,\qquad W'=\sigma_{j+1}-\tau_{j+1},\qquad p(x)=\mathbb P_*(g>x).
$$

Estos $W,W'$ son tiempos de permanencia de unidades. La variable $W_n$ de [A] (Lind) es una diferencia de alturas. Por transporte de masa y traslación de las filas,

$$
g'=g+W'-W,\qquad g'\stackrel{\rm ley}{=}g,\qquad
W'\stackrel{\rm ley}{=}W,\qquad \nu\mathbb E_*W=\delta. \tag{Par}
$$

En efecto, enviar de $\tau_j$ a $\sigma_j$ el peso $f(g'_j)$ convierte la media por unidad de entrada en media por unidad de salida, y la ley marginal de la sucesión de salidas es la de las entradas. Enviar a la unidad siguiente da la invariancia al desplazar $j$. Por último, cada intervalo $[\tau_j,\sigma_j)$ aporta su longitud al área del inventario, de media por unidad de tiempo $\mathbb E L_0(0)=\delta$. En cada transporte se puede sumar por celdas de tiempo de largo uno y usar Tonelli para pesos no negativos.

Para $\mathcal T_\delta$ desde un instante **ordinario**, los intervalos de longitud cero no aportan área. Por el mismo conteo y traslación de filas,

$$
\mathbb P(\mathcal T_\delta>t)=\nu\mathbb E_*(g-t)^+=\nu\int_t^\infty p(x)\,dx,\qquad \nu\mathbb E_*g=1 . \tag{Ord}
$$

Así se recupera la expresión de `PRIMER_PROBLEMA.md` incluso cuando la intensidad por marca de desacuerdo es estrictamente menor que $\nu$. Sólo la última unidad de un lote aporta un intervalo de longitud positiva.

## 2. Un balance con ruido de Poisson

Definimos $D(x)=\mathbb E_*[(W-W')\mathbf1_{\{g>x\}}]$ para $x\ge0$. La igualdad en ley de (Par) aplicada a $(u-x)^+$ da exactamente

$$
D(x)=\mathbb E_*\big[(g'-x)^+\mathbf1_{\{g\le x\}}+(x-g')^+\mathbf1_{\{g>x\}}\big]\ge0. \tag{Bal}
$$

Hay un minorante puntual, para $0<h\le x$,

$$
\boxed{D(x)\ge\mathbb P_*(g\le x<g')\ge e^{-h}\,[p(x-h)-p(x)].} \tag{Flujo}
$$

**Prueba.** En Palm por unidad de entrada el reloj $N$ sigue siendo Poisson independiente de las entradas, pues la elección, el peso y la traslación del origen dependen sólo de ellas. Revelamos de antemano ambas entradas completas y luego el reloj local en orden temporal. En esta filtración $\sigma_j$ es un tiempo de parada a partir de $\tau_j$ por causalidad de la cola y la numeración mediante $K-L_0$. Lo son también $\sigma_j+z$ para $z\ge0$. Luego para todo evento $E$ de las entradas y $z,u\ge0$,

$$
\mathbb P_*(E,g'>z+u)\ge e^{-u}\mathbb P_*(E,g'>z).
$$

Basta que no haya marcas locales durante $u$ después de $\sigma_j+z$ en $\{g'>z\}$. Esto incluye la posibilidad de salidas simultáneas, descartadas por $g'>z$. Integrar en $u$ con $E=\{g\le x\}$ y $z=x$ da la primera desigualdad de (Flujo). La masa de $\{x-h<g'\le x,\ g\le x\}$ es a lo sumo $(e^h-1)\mathbb P_*(g\le x<g')$. La parte con $g>x$ se acota por $\mathbb P_*(g>x,\ g'\le x)=\mathbb P_*(g\le x<g')$ por (Par). La suma prueba (Flujo).

Usaremos también, para $L>0$,

$$
\int_L^{2L}D(x)\,dx\le \tfrac12\mathbb E_*\left[(W-W')^2\mathbf1_{\{\max(g,g')>L\}}\right]. \tag{Borde}
$$

Para cada par $g,g'$ el integrando de (Bal) está soportado entre ambos valores, con área total $(g-g')^2/2$. La cota vale incluso sin suponer segundos momentos.

## 3. Las dos esperas locales

Sea $U_-(u)$ el tiempo desde $u$ hasta la primera marca posterior de 0 con $\eta_0^0(s-)\ge0$. Sea $U_+(u)$ el análogo con $\eta_0^1(s-)>0$. El signo débil en la primera condición es esencial. Si el inventario justo antes de la marca es $l>0$, se envía

$$
(\eta_0^0+l)^+-(\eta_0^0)^+.
$$

Se envía todo si y sólo si $\eta_0^0\ge0$, y se envía algo si y sólo si $\eta_0^1>0$. Por tanto $W\le U_-(\tau_j)$ siempre. En $\{g>0,\ W<g\}$ se tiene simultáneamente

$$
W=U_-(\tau_j),\qquad W'=U_+(\tau_{j+1}). \tag{Ext}
$$

En efecto, $j$ es la última unidad de su lote y hasta que sale no hay llegadas nuevas. Para su salida se debe agotar todo el inventario. Después queda vacío hasta $\tau_{j+1}$, cuando la siguiente unidad es la primera de su lote. Mientras no sale alcanza con que una marca transfiera algo, aun si hubo llegadas posteriores.

**Control de la memoria.** Para $m\ge2$, sea $U_\pm^{[m]}(u)$ la versión reiniciada a tiempo $u-m$ con altura de salida igual a la de entrada, truncando la espera en $m$. Se calcula con la única entrada indicada por el signo y con $N$ en $[u-m,u+m]$. Hay constantes $C,c>0$ tales que, en Palm por unidad,

$$
\mathbb P_*\big(U_\pm(\tau_j)>m\ \text{o}\ U_\pm^{[m]}(\tau_j)\ne U_\pm(\tau_j)\big)
\le C\nu^{-1}e^{-cm}. \tag{Mem}
$$

Vale igualmente para $j+1$ por transporte. Detallamos cómo se paga el sesgo. En ley ordinaria basta la cola exponencial de $\eta_0$ y, para algún $b>0$,

$$
\mathbb P\{I^r(t)\le (1+b)t\}\le Ce^{-ct},\qquad t\ge1. \tag{Lin}
$$

La primera se obtiene de [Palm de unidades](palm_unidades.md) §2, (Local) con $Y=1$, o de [F] (EspP) con $p=2$ y [B] (cota básica). Para (Lin) se puede reducir por orden a la pendiente mínima $s$ del compacto ampliado. Con $a=v'(s)$, $n=\lfloor at\rfloor$, la corriente domina la suma de los $n$ gradientes iniciales a la izquierda, incluido cero, más el premio de la semilla desde $-n$ hacia cero. Por (Local) con $Y=1$ la suma difiere de $sn$ en más de $\epsilon t$ con probabilidad exponencialmente pequeña. Por [A] (Inf) el premio cae bajo $t(g(a)-\epsilon)$ con el mismo control, incluida la falta de acceso. Aquí $g(a)$ designa la forma de la semilla. Como $g(a)+sa=v(s)>1$, elegir $\epsilon,b$ pequeños da (Lin). En el uso de [A] (Inf) basta la cota inferior para $H^+$ a nivel positivo. También se deduce (Lin) de [G] (LinQ).

Uniformemente para todo $u\in(0,1]$, una marca de 0 de aumento mayor que uno en $(1,m]$ asegura $U_\pm(u)\le m$ usando el perfil correspondiente. La ausencia de tal marca fuerza la igualdad entre la corriente en ese intervalo y el conteo de Poisson, de probabilidad $O(e^{-cm})$ por (Lin). Para la memoria de cada perfil basta que

$$
h_0(0)-h_0(1-m)>\eta_0^+(1-m)+N(-m,1].
$$

En efecto, tanto la altura original como la reiniciada en $u-m$ son allí a lo sumo $h_0(1-m)+\eta_0^+(1-m)$ por monotonía temporal de ambas filas. Su prolongación sólo por el reloj no alcanza siquiera $h_0(0)$ a tiempo $u$. Las demás opciones del máximo son comunes. El fallo de la desigualdad cuesta $O(e^{-cm})$ por (Lin), la cola de Poisson y la del gradiente. Para $m$ acotado se amplía $C$.

Finalmente, la masa de entradas en $(0,1]$ tiene segundo momento uniforme. Está dominada por la corriente alta de la fila $-1$. Su cuadrado se acota por el producto del número de marcas y la suma de los cuadrados de los saltos. Otra aplicación de Cauchy–Schwarz a esa suma, o la desigualdad $(\sum b_i)^2\le n^{3/2}(\sum b_i^4)^{1/2}$, reduce el control a la tercera media del conteo de Poisson y la esperanza de la suma de las cuartas potencias. Esta última se obtiene por compensación de la tasa uno con $f(\eta_{-1}^1(s-))^4$, predecible en la historia natural de todos los relojes y perfiles. Al multiplicar la masa de entradas por el indicador de la excepción ordinaria y usar Cauchy–Schwarz se obtiene (Mem), ajustando $c$. No se insertó una marca independiente en un instante sesgado por la discrepancia.

## 4. Proyección a las entradas y balance en una escala

Sea $m_x=K\log(2+x)$ con $K$ fijo suficientemente grande. Aumentamos $x_0$ para que $m_x<x/4$ si $x\ge x_0$. Para $k=1,2$ escribimos

$$
M_{-,k}(x)=\mathbb E_N[(U_-^{[m_x]}(\tau_j))^k],\qquad
M_{+,k}(x)=\mathbb E_N[(U_+^{[m_x]}(\tau_{j+1}))^k].
$$

La esperanza integra sólo un reloj Poisson fresco, con las entradas dadas. Son funciones de sendas ventanas de la entrada baja a la izquierda y de la alta a la derecha. Abreviamos

$$
B_x=M_{-,1}(x)-M_{+,1}(x),\qquad V_x=1+M_{-,2}(x)+M_{+,2}(x).
$$

Para $y\ge x/4$ se cumple

$$
\begin{aligned}
\left|\mathbb E_*[B_x\mathbf1_{\{g>y\}}]-D(y)\right|&\le C\nu^{-1}x^{-6},\\
\left|\mathbb E_*[V_x\mathbf1_{\{g>y\}}]-\mathbb E_*[(1+W^2+(W')^2)\mathbf1_{\{g>y\}}]\right|&\le C\nu^{-1}x^{-6}. \tag{Loc}
\end{aligned}
$$

En efecto, en $g>y$ y fuera de las excepciones de (Mem) se tiene $W\le m_x<g$ y vale (Ext). La contribución excepcional se acota truncando $W,W'$ en $m_x$ y usando (Mem) para integrar las colas restantes, dado que $W\le U_-(\tau_j)$ y $W'\le U_-(\tau_{j+1})$. Para $K$ grande el costo $C\nu^{-1}(1+m_x^2)e^{-cm_x}$ es admisible. Finalmente $\{g>y\}$ sólo usa las entradas y podemos integrar en $N$. La separación entre ventanas no da independencia de las entradas. De (Flujo) resulta en particular

$$
\mathbb E_*[B_x\mathbf1_{\{g>x\}}]\ge e^{-1}[p(x-1)-p(x)]-C\nu^{-1}x^{-6}. \tag{Signo}
$$

Para $L\ge x_0$ ponemos $Z_L=\mathbb E_*[(1+W^2+(W')^2)\mathbf1_{\{g>L/2\}}]$. Entonces

$$
\int_L^{2L}D(x)\,dx\le Z_L+C\nu^{-1}e^{-cL}. \tag{Esc}
$$

En (Borde) la parte con $g>L/2$ está dominada por $Z_L$. Si $g\le L/2$ y $g'>L$, por (Par) se tiene $W'>L/2$ y $|W-W'|\le W'$. La cola de (Mem) da el error.

## 5. Criterio de deriva entre los dos extremos

**Hipótesis adicional, abierta.** Sean $2\le\gamma\le3$ y $a,A_0>0$ independientes de $\rho,\delta$. Para $x\ge A_0\delta^{-\gamma}$ exigimos solamente en el caso $p(x)\ge 1/(\nu\delta^\gamma x^2)$ que

$$
\boxed{\mathbb E_*[B_x\mid g>x]\ \ge\ a\delta^\gamma\,\mathbb E_*[V_x\mid g>x/4].} \tag{Der}
$$

Es una comparación de esperas calculables con las entradas en ventanas de radio logarítmico, bajo el condicionamiento explícito de un intervalo vacío entre llegadas. El factor de segundos momentos evita suponer que las esperas locales sigan teniendo segundo momento acotado después de condicionar. La desigualdad (Signo) por sí sola no da (Der).

**Proposición condicional.** Bajo (CU) y (Der), localmente uniformes, para $L\ge A_0\delta^{-\gamma}$ y $\delta$ suficientemente pequeño,

$$
\mathbb P(\mathcal T_\delta>L)\le \frac{C}{L\delta^\gamma}.
\tag{Tiempo}
$$

En particular, $\gamma=2$ en (Der) implica (Objetivo).

**Demostración.** Sea $E\subset[L,2L]$ el conjunto de $x$ donde $p(x)\ge 1/(\nu\delta^\gamma x^2)$. De entrada,

$$
\nu\int_{[L,2L]\setminus E}p(x)\,dx\le\frac{1}{L\delta^\gamma}.
$$

Si $E$ no es vacío, $Z_L\ge 1/(4\nu\delta^\gamma L^2)$. Para todo $x\in E$, por $L/4\le x/4\le L/2$ y (Loc),

$$
\mathbb E_*[V_x\mid g>x/4]\ge\frac{Z_L-C\nu^{-1}L^{-6}}{p(L/4)}\ge\frac{Z_L}{2p(L/4)}.
$$

Usamos (Der) y (Loc) a $y=x$ e integramos. Por $D\ge0$ y (Esc),

$$
\frac{a\delta^\gamma Z_L}{2p(L/4)}\int_E p(x)\,dx
\le Z_L+C\nu^{-1}(e^{-cL}+L^{-5})\le 2Z_L.
$$

La cancelación de $Z_L$ evita una pérdida logarítmica. Por $\nu\mathbb E_*g=1$, se tiene $\nu p(L/4)\le4/L$. Sumando ambas partes obtenemos $\nu\int_L^{2L} p(x)\,dx\le C/(L\delta^\gamma)$. Repetimos en $2^j L$, sumamos la serie geométrica y aplicamos (Ord).

Si $n$ sitios hasta cero coinciden en el instante inicial, ver una discrepancia transmitida en cero antes de $n/2$ exige al menos una marca en cada una de esas $n$ filas en orden creciente. Por independencia de los relojes futuros, esa sucesión cuesta a lo sumo $\mathbb P(\mathrm{Pois}(n/2)\ge n)\le C e^{-cn}$. La traslación espacial da así $\mathbb P(J_\delta>n)\le\mathbb P(\mathcal T_\delta>n/2)+Ce^{-cn}$. Tomar $n=\lfloor A\delta^{-\gamma}\rfloor$, luego $\limsup_{\delta\downarrow0}\sup_\rho$ y al final $A\to\infty$ prueba el ajuste.

## 6. Una obstrucción falsable si se pierde el ajuste

La misma prueba da una formulación en el sentido contrario, sin suponer (Der). Si falla el ajuste de $\delta^\gamma J_\delta$ en un compacto, hay una sucesión $\rho_i,\delta_i,x_i$ con $\delta_i\downarrow0$, $\delta_i^\gamma x_i\to\infty$, $p_i(x_i)\ge 1/(\nu_i\delta_i^\gamma x_i^2)$, y

$$
\frac{\mathbb E_*[B_{x_i}\mid g>x_i]}{\delta_i^\gamma\mathbb E_*[V_{x_i}\mid g>x_i/4]}\longrightarrow0.
$$

En efecto, en caso de fallo se puede violar (Der) con $a=1/i$, $A_0=i$ y $\delta_i$ arbitrariamente pequeño. La cota inferior del cociente es $-Cx_i^{-4}$ por (Signo) y el umbral de $p_i$. El saldo entre dos respuestas locales debe por tanto ser muy pequeño en intervalos largos que todavía aportan masa. Es posible estudiar este saldo condicionando en las ventanas de los extremos. Permanece abierto obtener un minorante cuantitativo en esas leyes sesgadas, o excluir la sucesión por otra vía. Las identidades aquí demostradas no mejoran por sí solas el exponente de [G].

## 7. Versión sin normalizar usando la espera ponderada

Incorporamos ahora un insumo adicional demostrado en [Palm de unidades](palm_unidades.md), (PesoT), con la misma numeración por orden de llegada,

$$
\nu\mathbb E_*[g(1+W^2+(W')^2)]\le C. \tag{PesoT}
$$

Este control usa la longitud completa del intervalo como peso. Es más preciso que un control de los momentos ordinarios de Palm de $W$. Permite quitar el normalizador de (Der) y también cuantificar cuánto puede fallar la deriva.

Para $x\ge x_0$ ponemos $b(x)=\mathbb E_*[B_x\mid g>x]$ y $z(x)=\mathbb E_*[V_x\mid g>x]$. En $x<x_0$ o donde $p(x)=0$ asignamos cero a ambos. Sean $X$ de ley **ordinaria** $\mathcal T_\delta$ y $\mathbb E$ la esperanza en esta ley. Por (Ord) su densidad es $\nu p(x)$ en la semirrecta positiva. Para $K$ fijo suficientemente grande en §4, $x_0$ suficientemente grande fijo y $\delta$ suficientemente pequeño, se tiene

$$
\boxed{c_0\le\mathbb E[X b(X)]\le \mathbb E[X |b(X)|]\le C,\qquad \mathbb E z(X)\le C.} \tag{PesoB}
$$

**Prueba.** La versión con peso $x$ del cálculo de (Borde) es exacta por Tonelli,

$$
\nu\int_0^\infty x D(x)\,dx=\frac{\nu}{6}\mathbb E_*[(g'-g)^2(2g+g')].
$$

La parte proporcional a $g$ se controla por (PesoT). Para el resto basta $\nu\mathbb E_*|W-W'|^3\le C$ por (Mem). Por otro lado (Flujo) con $h=1$ da

$$
\nu\int_1^\infty x D(x)\,dx\ge e^{-1}\nu\int_1^\infty x[p(x-1)-p(x)]\,dx\ge e^{-1}.
$$

Para la última desigualdad, cada $g\ge1$ aporta $\int_g^{g+1}x\,dx\ge g$ y cada $0<g<1$ aporta $\int_1^{g+1}x\,dx\ge g$. Usamos $\nu\mathbb E_*g=1$. La contribución de $[1,x_0]$ es a lo sumo $\delta x_0^2$ por (Par). Por (Loc) y $D\ge0$, el error al sustituir $D(x)$ por $p(x)b(x)$ o por $p(x)|b(x)|$ en la integral ponderada a partir de $x_0$ es a lo sumo $C x_0^{-4}$. Primero elegimos $x_0$ grande y después $\delta$ pequeño. Por último, (Loc) e integración sin peso dan

$$
\mathbb E z(X)\le \nu\mathbb E_*[g(1+W^2+(W')^2)]+C x_0^{-5}.
$$

Esto concluye (PesoB). El mismo argumento en $[t,\infty)$ con $t\ge x_0$ da

$$
\mathbb E[X b(X)\mathbf1_{\{X>t\}}]\ge e^{-1}\mathbb P(X>t)-Ct^{-4}. \tag{ColaB}
$$

En efecto, en (Flujo) integrado con peso $x$ cada $g>t$ sigue aportando al menos $g$, que domina $(g-t)^+$. Se usa (Ord) y se paga el error de (Loc) sólo desde $t$.

**Criterio suficiente simplificado, abierto.** Para $x\ge A_0\delta^{-\gamma}$, una cota $b(x)\ge a\delta^\gamma$ con $a>0$ uniforme da directamente $\mathbb E X\le C'\delta^{-\gamma}$ por (PesoB). Se puede admitir una excepción. Para todo $A>0$ y $a>0$ se tiene

$$
\mathbb P(X>A\delta^{-\gamma})
\le \frac{C}{aA}+\mathbb P\{X>A\delta^{-\gamma},\ |b(X)|<a\delta^\gamma\}. \tag{Exc}
$$

Basta por tanto excluir una fracción ordinaria positiva de intervalos largos con respuesta muy pequeña. No se necesita una cota uniforme en condicionamientos de probabilidad arbitrariamente baja.

**Obstrucción necesaria sobre una fracción positiva.** Si falla el ajuste de $\delta^\gamma J_\delta$, por la comparación de §5 hay una sucesión $\delta_i\downarrow0$, $\rho_i$ del compacto y $A_i\to\infty$ con $\mathbb P(F_i)\ge\epsilon>0$, para $F_i=\{X_i>A_i\delta_i^{-\gamma}\}$. Entonces

$$
\mathbb E\left[\frac{|b_i(X_i)|}{\delta_i^\gamma}\ \middle|\ F_i\right]
\le \frac{C}{\epsilon A_i}\to0,\qquad
\mathbb E[z_i(X_i)\mid F_i]\le C/\epsilon. \tag{Obs}
$$

Además se puede exigir $p_i(X_i)\ge 1/(\nu_i\delta_i^\gamma X_i^2)$ salvo una parte de probabilidad ordinaria a lo sumo $1/A_i$, integrando la densidad en el conjunto complementario dentro de $F_i$. En particular, para $\gamma=2$ el obstáculo es un saldo $o(\delta_i^2)$ entre las esperas proyectadas de (Ext) en una parte de masa ordinaria positiva, incluso con control de los segundos momentos en esa parte. La cota (ColaB) permite esta posibilidad, pues un saldo de orden $1/X_i$ sobre esa parte seguiría dando un producto de orden uno.

## 8. Estabilidad de la ley de los extremos al pasar a la fila siguiente

El peso por la longitud del intervalo también da un obstáculo que involucra **todos** los observables de las entradas. Sea $\pi$ la ley de las dos entradas bilaterales bajo $\mathbb P_*$ centradas en la unidad elegida, incluyendo su posición en el lote. El núcleo $\mathsf K$ aplica a ambas un reloj independiente por (Cola), sigue por orden la unidad elegida y vuelve a centrar las dos salidas en su época de salida. El transporte de §1, ahora con cualquier función acotada de las salidas marcadas, muestra que $\pi\mathsf K=\pi$. La brecha $g$ es una función de este estado y $g'$ la misma función del nuevo estado. La evolución de $g$ sola no tiene por qué ser de Markov.

Para $t\ge1$ definimos

$$
f_t(u)=\frac{(u-t)^+}{\sqrt u}\quad(u>0),\qquad f_t(0)=0,\qquad
\frac{d\pi_t}{d\pi}=\frac{f_t(g)^2}{\mathbb E_* f_t(g)^2}.
$$

Usamos este cambio de ley cuando $\mathbb P(X>2t)>0$. Se cumple $f_t(u)^2\ge (u-2t)^+$ y $f_t(u)^2\le u$, luego por (Ord)

$$
\mathbb P(X>2t)\le \nu\mathbb E_* f_t(g)^2\le1.
$$

Como $f_t$ es $1/\sqrt t$-Lipschitz y nula en $[0,t]$, por (PesoT) y el control del caso $g\le t/2< t<g'$ en (Esc),

$$
\mathbb E_*[(f_t(g)-f_t(g'))^2]\le \frac{C}{\nu t^2}. \tag{Ener}
$$

En efecto, en $g>t/2$ basta acotar $(g-g')^2$ por $2(W^2+(W')^2)$ e insertar $2g/t$. Fuera de ahí sólo hay que pagar el error exponencial $C\nu^{-1}e^{-ct}/t$. Para $t$ acotado basta ampliar $C$.

Usamos la distancia de Hellinger $H(P,Q)=\|\sqrt{dP/dm}-\sqrt{dQ/dm}\|_{L^2(m)}$ con medida dominante común. Acota la variación total por Cauchy–Schwarz y se contrae al aplicar un núcleo, por la misma desigualdad condicional aplicada a la afinidad entre las raíces de las densidades. En la ley estacionaria de un paso $\pi(d\omega)\mathsf K(\omega,d\omega')$ comparemos los pesos normalizados $f_t(g)^2$ y $f_t(g')^2$. La distancia cuadrada de Hellinger es exactamente el cociente de (Ener) por $\mathbb E_* f_t(g)^2$. Al proyectar al estado de llegada se obtienen $\pi_t\mathsf K$ y $\pi_t$. Por contracción y desigualdad triangular,

$$
\boxed{\|\pi_t\mathsf K^m-\pi_t\|_{\rm TV}\le H(\pi_t\mathsf K^m,\pi_t)\le
\frac{C m}{t\sqrt{\mathbb P(X>2t)}}.} \tag{Estab}
$$

Si falla el ajuste de $\delta^\gamma J_\delta$, en la sucesión de (Obs) se puede tomar $2t_i=A_i\delta_i^{-\gamma}$. La ley $\pi_{t_i}$ está soportada en $g>t_i$, un evento de probabilidad de Palm por unidad a lo sumo $1/(\nu_i t_i)\to0$, y sin embargo su distancia de Hellinger a la imagen tras un paso es $o(\delta_i^\gamma)$. Se mantiene a distancia $o(1)$ en variación total tras cualquier número $O(\delta_i^{-\gamma})$ de pasos. Esto se refiere a leyes de **pares completos** marcados.

Una posible vía alternativa, abierta, sería una desigualdad de Poincaré restringida a funciones de una sola brecha,

$$
\operatorname{Var}_*(f(g))\le C\delta^{-2\gamma}\mathbb E_*[(f(g')-f(g))^2].
$$

En efecto, por Cauchy–Schwarz $\operatorname{Var}_* f_t(g)\ge (1-p(t))\mathbb E_* f_t(g)^2$, con $p(t)\le1/(\nu t)$. Junto con (Ener) la desigualdad excluiría la sucesión precedente. No se afirma una brecha espectral para el proceso entero. Tampoco bastaría la aleatoriedad del reloj fresco por sí sola para estimar esa varianza.

### 8.1. Control inferior de los incrementos de prueba

El reloj fresco da una comparación unilateral para toda función $f$ de cuadrado integrable respecto de la ley de $g$. Para $h\ge0$,

$$
\boxed{\mathbb E_*[\mathbf1_{\{g>0\}}(f(g+h)-f(g))^2]
\le 2(1+e^h)\,\mathbb E_*[(f(g')-f(g))^2].} \tag{Paso}
$$

En la filtración de (Flujo), el evento $g'>0$ se sabe en $\sigma_j$. En él, consideremos el primer instante $R\ge\sigma_j$ en que el inventario de discrepancias es positivo y $\eta_0^1>0$, con los estados posteriores a cualquier marca en ese instante. Antes de la siguiente transmisión, las marcas de 0 no pueden crear esta condición, pues dejan el gradiente alto a lo sumo en $-1$. En cambio, las llegadas aumentan débilmente el inventario y el gradiente alto. No hay marcas simultáneas entre filas. Por tanto $R$ es un tiempo de parada finito, anterior a $\sigma_{j+1}$, y la primera marca local posterior a $R$ transmite la unidad siguiente. Condicionalmente en la información hasta $R$, en $g'>0$ tenemos

$$
g'=R-\sigma_j+E,\qquad E\sim\mathrm{Exp}(1),
$$

por la independencia de los incrementos del reloj después de $R$. En particular $g$ se conoce ya y, para $h\ge0$,

$$
\mathbb E_*[\mathbf1_{\{g'>0\}}(f(g'+h)-f(g))^2]
\le e^h\mathbb E_*[\mathbf1_{\{g'>0\}}(f(g')-f(g))^2]
$$

por cambio de variable en la densidad exponencial. Insertar $f(g)$ entre $f(g'+h)$ y $f(g')$ y usar (Par) prueba (Paso). En particular se puede integrar uniformemente en $0\le h\le1$. La cota inferior de la energía así obtenida sólo usa la ley marginal de $g$. Controlar la varianza por esa energía requiere aún información a escalas grandes, incluso para funciones que se anulan en cero.
