# Lectura adversarial de N387 · Colas brownianas e invariancia

**15 de diciembre de 2026 · Lectura independiente, sin sello.** Dictamen favorable para (Invariancia conjunta), la proyección a sublistas y su empleo en N333 y N232. La única precisión necesaria al leer el §1 concierne a qué objeto es continuo. En §6 doy además el argumento para la ley en el espacio de trayectorias en la deriva, que excede lo requerido por estos dos capítulos.

| Fuente examinada | Fecha local de versión | SHA-256 comprobado |
|---|---|---|
| [N387](../alternativas/colas_horizonte.md) | 2026-12-15 06:45:39 | `119b22efe7af4455e33a0f91f30cc8b835329e6a21dbd3da0b898addb087d601` |
| [N333, capítulo 72](../prueba/72_unicidad.md) | 2026-12-15 04:49:48 | `2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4` |
| [N232, capítulo 73](../prueba/73_referencia.md) | 2026-12-15 00:52:20 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |
| [N229, capítulo 70](../prueba/70_interfaces.md) | 2026-12-15 00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |

El experimento es el de movimientos brownianos bilaterales anclados, mutuamente independientes e independientes de la hoja común. Se verifica una igualdad en ley a cada duración fija para toda lista finita estrictamente ordenada. La prueba sólo requiere la geometría de referencia de N232, (Global) deducido de (Par) en N229 y la convergencia de la hoja browniana de DOV. No usa (Est), (Adj), (Transición), la identificación de OSBD ni invariancia previa en el paisaje. Las cuentas siguientes verifican ese insumo y sus usos, sin extender el dictamen al resto de la prueba de identificación.

## 1. Intento de refutación por el extremo izquierdo

Para $d=g-f$ de pendiente $\delta>0$ en $-\infty$ y $t$ suficientemente negativo, con $0<\epsilon<\delta$,
$$
 (\delta+\epsilon)t\le d(t)\le M(t)=\sup_{z\le t}d(z)\le(\delta-\epsilon)t .
$$
El signo del último mayorante usa $z\le t<0$. Para $t$ en un compacto todos los máximos se alcanzan en un compacto común que puede depender de las funciones. Se obtiene continuidad **en $t$** y medibilidad boreliana en los datos por supremos numerables. El mismo argumento aplica al componer.

La afirmación más fuerte de continuidad del operador para convergencia uniforme local de las entradas sería falsa. Con $f=0$, $g(t)=t$ y $g_n(t)=t+2n(1-|t+n|)^+$, las pendientes en $-\infty$ siguen fijas y $g_n\to g$ localmente. En $[-1,1]$ el máximo corrido de $g_n$ es $n$ para $n$ grande. La salida reanclada es allí cero y la de $g$ es la identidad. Conviene leer la última frase de N387 línea 15 como continuidad de los perfiles y medibilidad de la construcción. En §4 las entradas reescaladas quedan exactamente fijas y el recorte se paga por separado.

## 2. Intercambio e inversión de la cola

Sean $D=f+M$ y $C=g-M$. Para cada $u\le t$, la comparación de los pesos antes del último supremo se reduce a
$$
 \max_{[u,t]} d=M(t)+M(u)+\max_{[u,t]}(d-2M).
$$
Si $M$ crece entre los extremos, $d-2M\le -M(u)$ y la igualdad se alcanza en la primera visita a $M(u)$ en ese intervalo. Si no crece se cancela el término constante. Aunque la pendiente de $D$ supera a la de $C$, $L_C h$ conserva la de $h$, que supera a ambas. Así $L_D L_C h$ está definido. La orientación de [Seppäläinen y Sorensen v5, §7](https://arxiv.org/pdf/2112.10729v5#page=33) usa máximos futuros. Para datos anclados, con $Jh(t)=-h(-t)$, sus operadores satisfacen $J D_{\rm SS}(Jg,Jf)=[D]$ y $J R_{\rm SS}(Jg,Jf)=[C]$. Esto explica la correspondencia con su lema 7.6 y teoremas 7.9 y 7.11.

Con varianza uno, $V=(g-f)/\sqrt2$ tiene deriva $\mu=(\lambda-\rho)/\sqrt2>0$ y $m=\sup_{z\le\cdot}V(z)$. Aun para $t<0$, $Z(t)=m(t)-V(t)$ usa sólo incrementos anteriores a $t$, independientes de los siguientes. Usar en su lugar la altura $V(t)$ como dato independiente de esos incrementos fallaría. El máximo del pasado invertido tiene ley exponencial de tasa $2\mu$, luego $\mathbb E(D-g)=1/(\lambda-\rho)$. Con varianza común $v_0$ esa media sería $v_0/(\lambda-\rho)$.

En un lapso $h$ iniciado en $Z=x$ el incremento libre de $-V$ es $v=y-x-l$, donde $y$ es la nueva altura de la cola y $l$ el aumento de $m$. La parte con $l=0$ tiene densidad sin deriva $\phi_h(y-x)-\phi_h(y+x)$. La parte con $l>0$ se obtiene derivando $-\partial_l\phi_h(v+2x+2l)$ a $v$ fijo, lo que da $2(x+y+l)\phi_h(x+y+l)/h$ tras sustituir. Ninguna parte carga $y=0$. El producto del cambio de deriva y la densidad inicial es
$$
  2\mu\exp\{-\mu(x+y)+\mu l-\mu^2h/2\}.
$$
Ambas medidas son simétricas en $x,y$ conservando $l$, también en el átomo $l=0$. En una partición con duraciones desiguales el balance detallado invierte el orden de los pasos con sus duraciones y marcas. El incremento $l+y-x$ de $W=m+Z$ se lee como el de $V=m-Z$ en el paso invertido. Así los incrementos de $W$ son gaussianos independientes con deriva **positiva** $\mu$ y las varianzas de sus respectivos lapsos. Reanclar da el movimiento bilateral. La independencia de $(g+f)/\sqrt2$ respecto de todo $V$ y la rotación ortogonal concluyen Burke para $[D],[C]$. No hace falta separar $W(0)$ de los incrementos.

## 3. Una fila común, sublistas y anclajes

En el paso $i$ de N387 §3 el vector
$$
 ([D_1],\ldots,[D_{i-1}],[C_{i-1}],b_i,\ldots,b_k)
$$
tiene ley producto por inducción. Sustituir $[C_{i-1}],b_i$ por $[D_i],[C_i]$ conserva la independencia e intercambia sus derivas. Es lícito borrar las constantes aleatorias antes de cada paso por $L_{f+c}(g+d)=L_fg+d$. La independencia de las alturas de anclaje entre sí o con sus incrementos sería una exigencia adicional injustificada. El intercambio determinista aplicado sucesivamente deja en el extremo interior $L_{C_{i-1}} b_i=D_i$. En una misma muestra se obtiene $([L_f U_i(b)])_{i\le k}=U(([D_j])_{j\le k})$. El último vector tiene la ley de $U(b)$ por la inducción. Esto prueba (Fila común).

Al omitir $j<k$, el vector de la cola $j+1,\ldots,k$ después de aplicar $b_j$ y reanclar conserva su ley conjunta por (Fila común). Es independiente de $b_1,\ldots,b_{j-1}$. Reponer las operaciones exteriores en ambos miembros preserva la igualdad de leyes conjuntas con las primeras $j-1$ componentes. Omitir el último índice es directo. Esto permite borrar sucesivamente índices internos y reconstruir (Pareja) incluso si los índices no son consecutivos. Para $i=1$ la proyección es la identidad. La recursión coincide con [BSS v8, (D.1) y definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63) para $\xi_i=a_i/2$, pues el coeficiente de difusión es $\sqrt2$.

## 4. Escalas de la hoja y recorte

La transformación $b_i^n(u)=\sqrt n\,u+n^{-1/6} b_i(n^{1/3}u/2)$ da varianza por unidad $n^{-1/3}2n^{1/3}/2=1$ y deriva $\sqrt n+a_i n^{1/6}/2$. Las derivas son positivas para $n$ suficientemente grande a lista fija. Desplegar $L_{B_1}\cdots L_{B_n}$ recorre las filas desde $n$ hasta $1$ con tiempos no decrecientes, como en [DOV v7, (1) y teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3). En cada aplicación la fila nueva es independiente del vector anterior. Para una entrada de deriva $\lambda$ la ganancia en un punto fijo es $L_B[H](t)-[H](t)$ si $H$ es el perfil anterior. Tiene media $1/\lambda$ aun cuando $H(0)$ dependa de $[H]$. Sumando se obtiene $\lambda t+n/\lambda$ desde altura inicial anclada.

Por traslación conjunta y reanclaje de los movimientos de entrada, el vector $U(b^n)$ tiene incrementos conjuntamente estacionarios. El anclaje de $X_{i,n}$ en $y=0$ toma la diferencia de $F_{i,n}$ entre $1+2yn^{-1/3}$ y $1$. La parte lineal de esa diferencia es $2y n^{1/6}$ antes de multiplicar por $n^{1/6}$. Queda precisamente la ley de $U(b)$.

A $u=2xn^{-1/3}$ la parte lineal de la entrada aporta $+2x n^{1/6}$. Por tanto se resta a la hoja el centro $2\sqrt n+2(y-x)n^{1/6}$, con signo negativo de $x$ dentro del paréntesis. El teorema 1.3 de DOV da convergencia uniforme en compactos en un acoplamiento y momento exponencial del error normalizado. Se puede tomar el producto de dicho acoplamiento con la ley de $b$. Para $|x|\le D$ y una lista finita de destinos, incluyendo $0$, la restricción $u\le t_y$ es automática cuando $n$ es suficientemente grande. Tomar el vector de máximos es Lipschitz en la hoja restringida, con los perfiles $U_i(b)$ fijos.

La objeción potencial al recorte es la correlación de las dos inclinaciones con el ganador. En la misma muestra, para $\varepsilon=\pm1$ sea $F_\varepsilon$ la salida desde $U_i(b^n)(u)+\varepsilon n^{1/6}u$. Para $t_y>0$ ambas dominan el competidor $Z_n(y)$ desde cero. La existencia de un ganador original con $|u|>2Dn^{-1/3}$ implica
$$
 \max_{\varepsilon=\pm1} n^{1/6}(F_\varepsilon(t_y)-Z_n(y))>2D .
$$
Se puede tomar la suma de las dos esperanzas sin condicionar en el signo. Para $\eta=a_i/2+\varepsilon$, $\lambda=\sqrt n+\eta n^{1/6}$, al restar el centro la contribución de la media es exactamente
$$
 n^{1/6}\big(\lambda t_y+n/\lambda-2\sqrt n-2y n^{1/6}\big)
 =\eta^2\sqrt n/\lambda+2y\eta .
$$
Puede tener ambos signos. El exceso sobre $Z_n$ es siempre no negativo. El primer momento del error normalizado de $Z_n$ está acotado por DOV 1.3 y (Par), o por [DOV 2.5](https://arxiv.org/pdf/1812.00309v7#page=16) con $Z_n(y)\stackrel{\rm ley}=\sqrt{t_y}\,Z_n(0)$ y $2\sqrt n\sqrt{t_y}=2\sqrt n+2y n^{1/6}+O_y(n^{-1/6})$. Markov da $O_{k,a,y}(D^{-1})$ uniformemente para $n$ grande. Esta prueba no exige una tasa uniforme al crecer el número de destinos.

Se toma $n\to\infty$ a $D$ fijo y luego $D\to\infty$. En la hoja límite (Global) y el crecimiento lineal de las entradas permiten retirar el recorte y dan continuidad en el destino. La igualdad de evaluaciones, reancladas con el mismo $0$, basta por separabilidad. Para duración $s$ se transforma cada entrada en $s^{-1/3}b_i(s^{2/3}\cdot)$, de varianza dos y deriva $s^{1/3}a_i$. La escala de [DOV, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) lleva la ley al caso ya demostrado. La geometría y los momentos de N232 usados aquí provienen de esa definición, del [teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60) y de la [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58). En N229 líneas 44–51 la deducción de (Global) sólo usa (Par).

## 5. Qué se condiciona en 72 y 73

**N333, líneas 59–112.** El despliegue de $L$ da exactamente (Horizonte). Para cada $s$ fijo se obtiene la ley del vector $([H_i])$ de (Horizonte-estacionario), y para $s=0$ basta la definición. En la comparación se condiciona en $B,R_{0,s},A_{t,1}$. En ese condicionamiento los $H_i$ son datos fijos. Se usa (Transición) para cada dato por separado, dado que tanto $A_{s,t}$ como $R_{s,t}$ son independientes del exterior. Ninguna afirmación de N387 identifica la ley de la salida condicionada en $B$.

**N333, líneas 122–238.** Las cotas de crecimiento y módulo son bajo la ley ordinaria. Para la probabilidad de incompatibilidad se quita el factor de $B$ acotándolo por uno. En cada par, la actividad de $i$ es invariante por constantes de $H_i$ y la variación de $H_j-H_i$ también. La pareja centrada es independiente de $G_i$ y admite la representación de (Pareja) con dos brownianos independientes de $G_i$. No se conserva al mismo tiempo $B$ ni se pide esa representación para todas las parejas a la vez. Los términos lineales de Taylor se cancelan a exterior fijo, aun con el factor de $B$, gracias a la igualdad condicional de cada transición individual. Para la última losa la deriva en sus unidades es $\gamma^{1/3}a_i$ y la independencia respecto de la losa futura se sigue de la independencia de los intervalos. La deformación por rampas se hace sólo **después** de establecer (Acciones) con $B$ incluido. Transporta esa igualdad por una densidad de $B$. No requiere invariancia para las entradas deformadas.

**N232, líneas 9–21.** Una única deriva cero da (Marginal-referencia). Por composición, si $H=R_s\beta$ y $R'$ es la hoja posterior independiente, entonces $(R' H)(0)=H(0)+(R'[H])(0)$. Al promediar, el segundo sumando tiene media $m_t$ por la ley de $[H]$ y su independencia de $R'$. No se separa $H(0)$ de $[H]$. De $m_{2}=2m_1=2^{1/3}m_1$ se deduce $m_1=0$. El signo en la deriva se comprueba con $2ux-x^2=u^2-(x-u)^2$. La estacionariedad de $K$ y de los incrementos de $\beta$ identifica el supremo tras la traslación, y $\mathbb E\beta(u)=0$ basta para el término restante. Esto verifica exactamente (Est) de N229 en las unidades de cada losa.

## 6. Extensión opcional al parámetro continuo

La [parte de invariancia del teorema 2.1 de BSS v8](https://arxiv.org/pdf/2203.13242v8#page=7) formula la igualdad en $D(\mathbb R,C_{\rm loc}(\mathbb R))$. N387 enuncia las leyes de listas finitas, suficientes en §5. Para justificar además la formulación en ese espacio se puede proceder así.

Por proyectividad y extensión de Kolmogórov, realizamos primero los perfiles $U_a$ para derivas racionales, independientemente del paisaje. Por (Pareja), en un único suceso de probabilidad uno, para todo $p<q$ racional $U_q-U_p$ es no decreciente en el espacio y las marginales tienen crecimiento a lo sumo lineal. Para $p\le a\le q$ racional y $x<y$, el incremento de $U_a$ entre $x,y$ queda entre los de $U_p,U_q$. Esto da equicontinuidad en cada compacto espacial y, usando el anclaje en cero, una cota común de crecimiento lineal dependiente sólo de los dos extremos.

Para todo $a$ real tomamos el límite por racionales desde la derecha. Existe puntualmente por monotonía en la deriva a $x\ge0$ y monotonía inversa a $x<0$. La equicontinuidad lo hace localmente uniforme. Del mismo modo existen límites izquierdos y la elección por la derecha da continuidad a derecha, por el encaje entre valores racionales. Para comprobar la ley en cualquier lista real fija, incluimos la lista en la construcción numerable inicial. A cada $x$ racional y $r>a$ racional se tiene
$$
 \mathbb E|U_r(x)-U_a(x)|=(r-a)|x|
$$
por el orden y las medias brownianas. Luego la versión por la derecha coincide casi seguramente con los perfiles de esa lista por densidad y continuidad. Esta comprobación es por lista determinista. Permite discontinuidades en parámetros aleatorios.

Para cada duración fija $s>0$, la acción y el reanclaje conservan la propiedad de tener límites izquierdos y continuidad a derecha. En efecto, (Global), el competidor en cero y la cota lineal común en cada intervalo acotado de derivas restringen el máximo a un compacto común al variar el destino en un compacto. En ese dominio la acción es continua para convergencia uniforme. Ambas trayectorias son medibles en el espacio de Skorokhod por sus evaluaciones, con espacio de estados polaco. Sus leyes coinciden por las evaluaciones racionales de N387. Cambiar a $a=2\xi$ concluye la invariancia en la formulación de BSS. No se deducen de este argumento la atractividad ni la unicidad, que tampoco intervienen en §5.
