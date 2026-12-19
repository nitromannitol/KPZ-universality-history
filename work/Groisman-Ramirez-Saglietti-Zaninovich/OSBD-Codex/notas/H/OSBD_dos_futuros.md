# OSBD a densidad fija

Dos futuros, la semilla y el costo de separar caminos

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** En la dirección $k=\lfloor cT\rfloor$, con $0<c<1$, ¿qué estimación concreta en los relojes de Poisson bastaría para controlar la presión a orden tres?

**Resultado principal.** Fijemos una pendiente $\rho$ con contacto cuadrático bilateral (QF) de la forma dual y $c=v'(\rho)$. Sea $L_T$ el premio desde $(-\lfloor cT\rfloor,0)$ hasta $(0,T)$ y sea $\widetilde L_T$ una copia independiente. Para deducir la cota cúbica (PF) basta demostrar, con $D$ fijo y un nivel de error fijo suficientemente pequeño, que

$$
\mathbb{P}\{|L_T^+-\widetilde L_T^+|>D T^{1/3}\}\le\delta
$$

en un solo $T\in[N,2N]$ por cada $N$ diádico grande. No se necesita estimar previamente la media de la semilla. La condición es también necesaria. Como consecuencia se controla el error respecto de la forma en cada tiempo, con una constante uniforme.

**Una muestra.** Sean $L_0,L_1$ los premios de dos puentes trasladados una fila entre sí, y $L^{(2)}$ el mejor premio total al exigir que permanezcan en filas distintas. Otro criterio equivalente es el mismo cuantil para $L_0+L_1-L^{(2)}$. Los cuatro extremos están prefijados. Ambos experimentos se pueden realizar desde semillas sin muestrear un equilibrio.

**Dos futuros.** Desde un perfil estacionario común corremos dos evoluciones independientes. Sean $\mathcal{V}(T)$ la mitad del segundo momento de la diferencia de corrientes y $a_0(s),\widetilde a_0(s)$ los menores orígenes óptimos de la misma punta. Obtenemos la comparación sin factores logarítmicos

$$
\mathcal{V}(T)\asymp
\int_0^T\mathbb{P}\{a_0(s)=\widetilde a_0(s)\}\,ds.
$$

La cota $O(T^{2/3})$ para cualquiera de estos dos términos también equivale a (PF) con $p=3$.

**Alcance.** Se prueban las reducciones y las comparaciones, tomando como lemas los resultados indicados de las notas anteriores. Sigue abierta la cota crítica para OSBD. También falta verificar la hipótesis de forma. La identificación de un límite de Tracy–Widom o del paisaje dirigido requeriría argumentos adicionales.

**Guía de lectura.** Las secciones 2 a 4 contienen la prueba para la semilla y los puentes disjuntos. Las secciones 5 a 8 comparan dos experimentos estacionarios y estudian los orígenes de dos destinos en un mismo ambiente. Las secciones siguientes tratan las proyecciones sobre los relojes y la coincidencia de orígenes en ambientes distintos. Para la comparación sin logaritmos se necesitan (CovMs), (OriDos), (Sesgo) y (SinLog). La parte sobre paisajes en las escalas intermedias es independiente de esa comparación.

## 1. Modelo y resultados de partida

Cada fila $i\in\mathbb{Z}$ tiene un reloj de Poisson independiente de tasa uno. En una marca de $i$ se actualiza la altura $h_i$ a $1+\max(h_i,h_{i-1})$. Sean $\eta_i=h_{i-1}-h_i$, $f(a)=1+a^+$ y $S_n=\sum_{i=1}^n\eta_i$. En el proceso de gradientes la fila $i$ envía $f(\eta_i)$ a $i+1$ al sonar su reloj. Un equilibrio $\mu_r$ significa aquí una ley estacionaria en espacio y tiempo, de densidad espacial determinista $r$ y primer momento finito. Para la semilla el perfil inicial vale cero en una fila y $-\infty$ fuera. El premio $H_{u,w}(i,x)$ es la altura en $x$ desde la semilla en $i$ entre los tiempos $u$ y $w$. Se escribe $H(t,n)=H_{0,t}(0,n)$ y el superíndice $+$ sustituye $-\infty$ por cero en caso de falta de acceso. En exponenciales de parámetro positivo la contribución sin acceso es cero, antes de esa sustitución.

Un camino leído hacia atrás cobra uno en cada marca de la fila activa y allí puede quedarse o retroceder una fila. Las trayectorias tienen saltos unitarios y se pueden concatenar. El desplazamiento máximo hacia el pasado tiene ley de Poisson de media igual a la duración. Escribimos

$$
\begin{aligned}
W_t^x(r)&=\max_i\{H_{0,t}(i,x)+r(x-i)\},\qquad W_t(r)=W_t^0(r),\\
v(r)&=\lim_{t\to\infty}t^{-1}\mathbb{E} W_t(r),\qquad
g(c)=\min_r\{v(r)-cr\},\\
P(b,r)&=\lim_{t\to\infty} t^{-1}\log \mathbb{E} e^{b W_t(r)},\qquad
\Delta_b(r)=P(b,r)-b v(r).
\end{aligned}
$$

El $W_t^x$ es la altura con entrada lineal $-ri$ corregida sumando $rx$. La función $v$ es convexa y $1$-Lipschitz. La función $g$ es la forma de la semilla para $0<c<1$.

**Hipótesis de forma.** Se trabaja en un intervalo abierto donde $v$ es diferenciable, $0<v'<1$ y en cada compacto interior

$$
0<k\le\frac{v'(r')-v'(r)}{r'-r}\le K<\infty
\quad(r\ne r').                \tag{CU}
$$

Por dualidad $g'(v'(r))=-r$ y la pérdida respecto de su tangente es comparable al cuadrado de la desviación de velocidad en intervalos interiores. La versión puntual, cuando se mencione, es

$$
\kappa h^2\le v(\rho+h)-v(\rho)-ch\le K h^2
\quad (|h|\le h_0),\qquad \kappa>0,\quad 0<c<1.           \tag{Q}
$$

En particular $\rho$ es el único minimizador de $v(x)-cx$, por lo que existe $\mu_\rho$.

**Dependencias de las notas del proyecto.** Las letras conservan la convención de la nota anterior. Los resultados que se usan como lemas de partida son los siguientes.

[A] *OSBD a densidad fija*. Dualidad de caminos, existencia y unicidad de los equilibrios en las pendientes indicadas, representación como función de los relojes del pasado y flujo $v(r)=\mathbb{E}_{\mu_r} f(\eta_0)$.

[B] *OSBD y la expansión cúbica de la presión a densidad fija*. La martingala inversa y la cota $0\le\Delta_b(r)\le C b^2$ en compactos. Por concatenación $\mathbb{E} e^{bW_t(r)}\le e^{tP(b,r)}$ y $\mathbb{E} W_t(r)\le t v(r)$.

[C] *De los cumulantes a las covarianzas de intervalos*. Se usan la concentración elemental de la semilla en compactos interiores y la reversión de caminos mediante nacimiento obligatorio. [D] *Por qué falla la cota uniforme de covarianzas* y [E] *El límite singular de la presión dinámica* contienen antecedentes de las comparaciones de mezcla, presión y martingalas. No se suponen (C1) ni (CPo).

[F] *Bernstein en equilibrio y apertura de la interfaz*. Usamos principalmente el teorema de puentes de su sección 2, y para las consecuencias sus secciones 3 a 8 y los lemas citados más adelante. Precisamos a continuación los enunciados necesarios para la mejora de potencia.

[G] *Dos réplicas y una mejora polinómica de la concentración*. En particular usamos el argumento de los récords de presión y del borrado de losas de su sección 8, las comparaciones de sus secciones 9 a 12 y, para los paisajes de récords, la sección 14. Bajo un desarrollo de segundo orden con coeficiente positivo y velocidad interior, [G] obtiene una potencia $p>2$ sin identificarla con tres. La hipótesis (QF) de esta nota es la misma que (Q) y por sí sola no incluye la existencia de ese desarrollo.

**Notación de las estimaciones.** Fijado $2<p\le3$, escribimos

$$
\alpha=\frac2{p+1},\qquad \xi=\frac{p+1}{2p},\qquad
B_T=T^{1/p},\quad R_T=T^\xi,\quad R_T^\alpha=B_T.
$$

La condición puntual (PF) se enuncia en la sección siguiente. Se llama (Pr) a $\Delta_b(r)\le C b^p$ localmente uniforme en un intervalo de pendientes. Bajo (CU), en los resultados que incluyen $p=2$ se aplica para ese exponente la cota básica de [B]. Llamamos (BE) a la estimación de Bernstein

$$
\log\mathbb{E}_{\mu_\rho}e^{\lambda(S_n-\rho n)}\le C n\lambda^2,
\qquad |\lambda|\le\lambda_0,\quad n\ge1.
$$

Se usa (BEu) para su versión localmente uniforme. En una pendiente con (Q), [F] y [G, sección 8] dan la equivalencia de (BE), (PF) con $p=3$ y ajuste de $(S_n-\rho n)/\sqrt n$. Cuando sólo se supone (Q), las escalas auxiliares de [G] para (TrQ) y (TubM) son $B_T=\sqrt{T/\log(e+T)}$, $R_T=\sqrt{TB_T}$, hasta constantes. Indicamos el cambio de régimen donde corresponda.

**Relojes compartidos.** Escribimos $J_x(t)=h_x(t)-h_x(0)$, $J_x(a,b]=h_x(b)-h_x(a)$. Se usan dos experimentos.

1. En dos futuros se comparte $\eta(0)$ y se usan relojes independientes después de cero. Se escribe $D_x(T)=J_x(T)-J'_x(T)$, $d_T(z)=\mathbb{P}\{|D_0(T)|>z\}$ y $\mathcal{V}(T)=\mathbb{E} D_0(T)^2/2=\mathbb{E}\operatorname{Var}(J_0(T)\mid\eta(0))$.

2. En dos tándems se comparte la trayectoria bilateral de la corriente de entrada en $-m$ y se usan relojes independientes a su derecha. Para $S^{[m]}=h_{-m}-h_0$ se escribe $Y_m=S^{[m]}-\widetilde S^{[m]}$, $p_m(z)=\mathbb{P}\{|Y_m(0)|>z\}$ y $K_m=\mathbb{E} Y_m(0)^2/2$.

Si $\mathcal{H}_0$ es la historia de todos los relojes hasta cero y $\mathcal{F}_m$ la historia bilateral de las filas hasta $-m$ inclusive, sea $U_m(T)=\mathbb{E}\operatorname{Var}(J_0(T)\mid\mathcal{H}_0\vee\mathcal{F}_m)$. Por conservación es también la esperanza de la varianza condicional de $S^{[m]}(T)$ con esa información. Se tiene $U_m(T)\le\min(\mathcal{V}(T),K_m)$. El símbolo $m$ se usa también en las selecciones de récords como coeficiente de la cota de presión, siempre indicado en ese contexto.

## 2. Un solo cuantil de dos futuros en una pendiente aislada

Esta sección quita la hipótesis (CU) del criterio temporal de [G, sección 11]. Suponemos sólo el contacto bilateral en la pendiente de interés $\rho$, con $c\in(0,1)$,

$$
\kappa u^2\le v(\rho+u)-v(\rho)-cu\le K u^2
\qquad (|u|\le u_0),\qquad \kappa>0 .       \tag{QF}
$$

La constante de error que aparece en el criterio se puede tomar común si $\rho$ y $c$ están en compactos fijos de $\mathbb{R}$ y $(0,1)$, respectivamente, y $\kappa,K,u_0$ son comunes. Se fija $2<p\le3$ y se pone $\alpha=2/(p+1)$.

**Criterio puntual.** Existe $\delta_*>0$ tal que se tienen las siguientes equivalencias en una sola pendiente de esa clase. Los parámetros de las cotas pueden depender de $\rho$. Denotamos por $d_t(z)$ la probabilidad de que las corrientes en dos futuros independientes desde un mismo perfil estacionario difieran en módulo en más de $z$ y por $\mathcal{V}(t)$ la mitad del segundo momento de esa diferencia.

1. Para todo $\epsilon>0$ existen un entorno de $(0,\rho)$ y $C_\epsilon<\infty$ en que, para $a>0$,

$$
\Delta_a(x)\le C_\epsilon a^p+\epsilon a(x-\rho)^2 .
\tag{PF}
$$

2. Las sumas de equilibrio $(S_n-\rho n)/n^\alpha$ son ajustadas.

3. $\mathcal{V}(t)\le C t^{2/p}$ para todo $t\ge1$.

4. Para ciertos $B_0>1$, $D<\infty$ y todo diádico $N$ suficientemente grande existe $T\in[N,B_0N]$ con

$$
d_T(DT^{1/p})\le\delta_* .                  \tag{UnFut}
$$

En particular, al tomar $p=3$, cada una de ellas equivale a la cota de Bernstein en la pendiente elegida. También se pueden usar las réplicas de longitud $m$ en un tándem con la misma entrada, con el cuantil a escala $m^{1/p}$ y una constante de error suficientemente pequeña, o la cota $K_m\le C m^{2/p}$ de [G, (FutQ)].

En la prueba de suficiencia de (UnFut) hay que tratar el posible desplazamiento de la pendiente que produce el récord de presión. A la escala transversal del récord el cambio de pendiente puede tener efecto de orden uno. La idea es obtener una traslación espacial para la que la corriente anclada tiene primera media absoluta despreciable. La traslación surge de la composición de premios y puede depender de la duración.

### 2.1. Implicaciones directas y elección del récord

La equivalencia de los dos primeros puntos es [G, sección 8, en particular 8.7] y [F, (EspP)]. Para el tercero, bajo (PF) tomamos $B=t^{1/p}$, $R=\sqrt{tB}$ y $a=B/R$. En la prueba de [G, (TrQ)] el premio lineal a $\rho\pm a$ se controla por Chernoff a parámetro $1/B$, pues $t\Delta_{1/B}(\rho\pm a)\le C$ por (PF). El costo de forma es $O(B)$ por (QF). En el minorante del premio usamos [F, (PuC)] en la pendiente central. Las sumas iniciales cumplen [F, (EspP)] con $R^\alpha=B$. Precisamente como en [G, prueba de (DosQ)], se obtiene

$$
\left\| h_0(t)-h_{-\lfloor ct\rfloor}(0)
+\rho\lfloor ct\rfloor-tv(\rho)\right\|_2\le C B .
$$

La diferencia de las dos réplicas cancela el valor inicial común, lo que da el tercer punto. Éste implica el cuarto por Chebyshev, con cualquier elección de $\delta_*>0$ ajustando $D$. La comparación con los tándems se sigue de [G, (FutQ)] bajo (QF). Para los cuantiles se usa también el anidamiento [G, (AniQ)] y su análogo temporal

$$
d_s(2z)\le2d_t(z),\qquad 0<s\le t.           \tag{AnFut}
$$

En efecto, tomando dos copias que comparten además los relojes hasta $t-s$, la diferencia tiene la ley de la de dos futuros de duración $s$. Una tercera copia que sólo comparte el perfil inicial permite usar la desigualdad triangular. En ambos problemas, una longitud por corona con razón $B_0$ fija da la cota en cada longitud grande, con el doble de error y una constante de radio mayor. Así las comparaciones de colas de [G, (FutQ)] se aplican reduciendo el error inicial por un factor fijo.

**Una penalización común.** Necesitamos que se pueda probar (PF) usando un solo coeficiente $\epsilon_0>0$ suficientemente pequeño, común a la clase. Damos el detalle de uniformidad. En una caja fija $0<a\le a_0$, $|w|\le w_0$ supongamos que

$$
\Delta_a(\rho+w)\le m a^p+\epsilon_0 a w^2,\qquad m\ge1.        \tag{CajaFut}
$$

Una desigualdad local con $\epsilon_0$ fijo se extiende a esta caja aumentando $m$. En efecto, fuera del entorno en pendientes, $C a^2\le\epsilon_0 a w^2$ para $a$ suficientemente pequeño por la separación de $w$ respecto de cero. En el resto del compacto alejado de $a=0$ basta aumentar $m$ por la cota cuadrática de [B].

Para $\epsilon_0$ suficientemente pequeño se tiene la cota de puente de [G, (PteR)] en la pendiente central, con $B_u=(mu)^{1/p}$, $u\ge1$, $|n-cu|\le 1000\sqrt{uB_u}$ y $n/u$ en un intervalo interior fijo suficientemente pequeño alrededor de $c$. Es decir,

$$
\big\|(uv(\rho)-\rho n-H^+(u,n))^+\big\|_{5000}
\le C B_u.                     \tag{PuFut}
$$

También vale hasta $u=t=(mb^p)^{-1}$ si en (CajaFut) se exige sólo $b\le a\le a_0$. En esta versión se toma $b$ suficientemente pequeño y se exige $m\le C_0 b^{2-p}$ con $C_0$ fijo.

Para comprobar ambas afirmaciones por contradicción, si no existieran constantes comunes habría fallos con $\epsilon_0\downarrow0$ y cociente de normas en (PuFut) tendiendo a infinito. Se aplica la demostración de [G, (IndR), sección 8.7] tomando $z=\rho$ en cada miembro de la sucesión. Explicamos por qué admite los parámetros variables. La parábola dual en el centro tiene constante y margen comunes por (QF). En la inducción a potencia $Q>5000$ se toma $A\to\infty$ suficientemente despacio como para que ocurra un fallo a umbral $y A B_u$ con $y\ge1$ en la ventana de [G, (IndR)], y se minimiza la duración como allí. Por la concentración elemental [C, (Pto)] sigue siendo $y A B_u\le C_Q\sqrt{u\log(e+u)}$, de modo que $u\to\infty$. Si $A B_u\le B_*\le y A B_u$, $h^2=B_*/u$ y $U_*=(B_*/B_u)^{p/(p-1)}$, en [G, (VenR)] se usa $a=\gamma(h^2/m)^{1/(p-1)}$. Cuando hay corte inferior $b$, se tiene $h^2/(mb^{p-1})\ge A$ al ser $u\le t$. Sin corte no hay que verificar el margen inferior del parámetro. El precio logarítmico en una losa de duración $l$ con $l w^2\le C B_*$ es en ambos casos

$$
l\Delta_a(\rho+w)
\le C(\gamma^p+\epsilon_0\gamma)U_* .
$$

Las perturbaciones de pendiente de la prueba tienden a cero. La extracción de una forma convexa límite entre las dos parábolas de [G, sección 8.7] sigue válida para $\rho$ variable y da las dos direcciones diferenciables allí empleadas. Los costos de los conectores y la subdivisión del nivel divergente usan $B_l/B_u=(l/u)^{1/p}$. Así no hay dependencia adicional en $m$ ni en el extremo del horizonte y se obtiene la misma contradicción que en [G, (IndR)]. Esto prueba (PuFut).

Cuando no hay corte, para $u$ grande se comparan los orígenes $0,n$ con $1\le n\le\sqrt{uB_u}$ llegando al mismo sitio $\lfloor cu\rfloor$. En ambos casos la corriente anclada

$$
h_{\lfloor cu\rfloor}(u)-h_i(0)
+\rho(\lfloor cu\rfloor-i)-uv(\rho),\qquad i=0,n,
$$

tiene media cero y parte negativa de primera media a lo sumo $C B_u$ por (PuFut). Al faltar acceso se utiliza el camino vertical y el primer momento de los gradientes, independientes de los relojes, con error $O(u e^{-c_1u})$. Restando las dos corrientes se obtiene $\mathbb{E}|S_n-\rho n|\le C'B_u$. Con $u=n^{2p/(p+1)}$ esto da el ajuste en el segundo punto y, por [G], (PF). De este modo la suficiencia de una única penalización es uniforme aunque el coeficiente $m$ y el entorno inicial dependan de la pendiente.

**Contradicción y escalas.** Si la suficiencia de (UnFut) falla para toda constante $\delta_*>0$, elegimos pendientes $\rho_j$ de la clase fijada que satisfacen (UnFut) con $\delta_j\downarrow0$, $D_j$, $B_{0,j}$ y umbral $N_j$, pero donde falla (PF). Suprimimos el índice cuando no haya ambigüedad. En cada pendiente se efectúa la selección de [G, sección 8.1] con la misma penalización $\epsilon_0$ elegida arriba. Es posible porque el supremo de $(\Delta_a(\rho+w)-\epsilon_0 a w^2)/a^p$ en la caja es infinito. Maximizando con un corte inferior auxiliar en $a$ y llamando $b,r$ al parámetro y la pendiente elegidos, ponemos

$$
m=\Delta_b(r)/b^p,\quad t=1/\Delta_b(r),\quad H=1/b,\quad
R=\sqrt{tH},\qquad d=R/t .
$$

Así $|r-\rho|\le d/\sqrt{\epsilon_0}$ y (CajaFut) se cumple desde $b$ en adelante, con $m\le C_0 b^{2-p}$. Por convexidad se tiene $\Delta_a(\rho+w)\le a d^2+\epsilon_0 a w^2$ para $a<b$. Al bajar el corte auxiliar podemos exigir

$$
m\to\infty,\qquad t/N_j\to\infty,\qquad
D_j B_{0,j}^{1/p}m^{-1/p}\longrightarrow0 .
$$

Para cada $s,\eta>0$ fijos, por (AnFut) aplicado al primer diádico mayor o igual que $st$, se obtiene

$$
d_{st}(\eta H)\longrightarrow0,           \tag{SilFut}
$$

pues $t^{1/p}/H=m^{-1/p}$.

Usaremos [G, (MinSolo), (VenSolo), (Exc)] en esta sucesión. La prueba de las dos primeras cotas usa (PuFut), la cota de presión recién obtenida, (QF) y conectores con constantes comunes. En (Exc) el costo del cambio de pendiente usa sólo $|r-\rho|/d\le\epsilon_0^{-1/2}$ y (QF). En particular se pueden tomar la misma duración $\tau$ y la misma probabilidad positiva para la excursión de [G, (Exc)]. Todo esto sucede antes de recurrir a hipótesis de ajuste en [G].

### 2.2. Una corriente anclada que desaparece en la escala de presión

Usamos las unidades de [G, sección 8]. Para duración $st$ y filas $i,y$ definimos

$$
\begin{aligned}
z&=(y-i-cst)/R,\qquad B(s)=s^{1/p},\qquad w(s)=s^{(1+1/p)/2},\\
F_s(i,y)&=[H_{0,st}(i,y)+\rho(y-i)-st v(\rho)]/H,\\
Y_s(i,y)&=[h_y(st)-h_i(0)+\rho(y-i)-st v(\rho)]/H,\\
X(i)&=[h_i(0)-h_0(0)+\rho i]/H .
\end{aligned}
$$

Se conserva $-\infty$ para $F_s$ sin acceso. El perfil inicial es de equilibrio. Por estacionariedad $\mathbb{E} Y_s(i,y)=0$ y por [G, (MinSolo)] para $s$ fijo y $|z|$ acotado las partes negativas son uniformemente integrables. Al faltar acceso se usa la cota por el camino vertical como en (PuFut), de primera media despreciable. En particular $\mathbb{E} |Y_s(i,y)|\le C B(s)+o(1)$ si $|z|\le w(s)$ y $s$ está acotado superiormente, con el límite en el récord a $s$ fijo.

Podemos extraer límites continuos

$$
\begin{aligned}
\mathbb{E}|X(\lfloor R x\rfloor)|&\longrightarrow N(x),\\
\mathbb{E}|Y_s(0,\lfloor cst+R z\rfloor)|&\longrightarrow q_s(z)
\end{aligned}                                                     \tag{LimFut}
$$

en cada compacto de los argumentos reescalados. En efecto, con $s=h^{2p/(p+1)}$, restar las corrientes desde dos sitios a distancia menor que $hR+2$ hacia un mismo destino da la cota de [G, (IncSolo)] de orden $C h^\alpha$ para la primera media del incremento espacial en límite superior. La misma cota se aplica a tiempo final. Un incremento temporal de tamaño $h$ sobre la característica cuesta $O(B(h))$ en primera media por estacionariedad, usando la cota recién probada para $Y_h$. El redondeo cuesta $O(1/H)$ porque $\mathbb{E}|\eta_0|$ está acotada por $2v(\rho)+|\rho|$. Estas cotas son uniformes también para separaciones temporales menores que $h$ al usar el mismo sitio intermedio a tiempo $2h$ desde el primer extremo, y descomponer por diferencia de dos incrementos hacia ese sitio de duraciones en $[h,2h]$. En ese intervalo la cota uniforme se deduce directamente de (PuFut), subdividiendo si hiciera falta. Así basta extraer en puntos racionales y aproximar por mallas finitas. La función $N$ es par y subaditiva por estacionariedad.

**La segunda réplica da una cota determinista.** Afirmamos que para $s>0$ fijo y todo $L$ fijo,

$$
\sup_{\substack{|i|\le LR\\ |y-cst|\le LR}}
\big(F_s(i,y)+q_s((y-i-cst)/R)/2\big)^+
\ \longrightarrow\ 0
\quad\text{en probabilidad}.        \tag{SupFut}
$$

Primero tomemos un par de sitios deterministas de desplazamiento reescalado tendiendo a $z$. Con la segunda familia de relojes se cumple $\widetilde F_s(i,y)\le\widetilde Y_s(i,y)$ y por (SilFut) la diferencia de las dos $Y$ tiende a cero en probabilidad. Además $\widetilde F_s(i,y)$ es independiente de $Y_s(i,y)$. Si en una subsucesión $\widetilde F_s(i,y)>a$ con probabilidad acotada inferiormente, para cada $\eta>0$ necesariamente $\mathbb{P}\{Y_s(i,y)<a-\eta\}\to0$. Por media cero, integrabilidad uniforme de las partes negativas y (LimFut),

$$
q_s(z)/2=\lim\mathbb{E} Y_s(i,y)^-\le(a-\eta)^- .
$$

Si $q_s(z)>0$ esto obliga a $a\le -q_s(z)/2$. Si $q_s(z)=0$, la convergencia a cero de $Y_s$ en primera media obliga a $a\le0$. Esto prueba la cota puntual.

Para uniformar ambos extremos anteponemos y agregamos losas de duración $h t$, $h>0$ pequeño fijo. Dividimos cada ventana en $O_L(1/w(h))$ bloques de ancho $w(h)R$. Desde y hacia los centros trasladados a velocidad $c$ podemos conectar todos los sitios en las losas exteriores. Por [G, (MinSolo)] el mayor déficit de los conectores, desechando el fallo de acceso, tiene norma de orden $1000$ de límite superior a lo sumo $C_L B(h) w(h)^{-1/1000}$, que tiende a cero con $h$. El premio prolongado se acota aplicando la cota puntual a los pares de centros en duración $s+2h$ por invariancia temporal. Se puede iniciar el perfil de equilibrio al principio de la primera losa añadida. La continuidad de $q$ en compactos permite ahora hacer $h\downarrow0$, lo que prueba (SupFut).

**La composición fuerza un cero cerca de la característica.** Para $0<s\le T_0$ fijo, $T_0$ arbitrario fijo, hay $z_s$ con

$$
q_s(z_s)=0,\qquad |z_s|\le C w(s),         \tag{CeroFut}
$$

donde $C$ es independiente de $s$. Tomamos $l=\lceil w(s)R\rceil$, $n=\lfloor cst\rfloor$, $I_j=[jl,(j+1)l)\cap\mathbb{Z}$ y

$$
Z_j=\exp\Big\{\max_{i\in I_j,\,y\in n+I_0}
F_s(i,y)/B(s)\Big\}.
$$

Aquí $j$ es el índice de bloque. Por composición en losas de duración $st$ y presión no inferior a la forma, para todo $A\ge1$ fijo se tiene $1\le\sum_j\mathbb{E} Z_j^A$, como en [G, (LibreSolo)]. Por [G, (VenSolo)] a pendientes $\rho\pm d\,w(s)/s$,

$$
\mathbb{E} Z_j^A\le C_{A,T_0} e^{-A|j|}
$$

para índices del récord suficientemente avanzados según $s,A$, simultáneamente para todos los bloques. En efecto basta usar los dos máximos libres en el bloque de salida y $w(s)^2=s B(s)$. Por (SupFut), con $b_j$ el mínimo de $q_s$ en el intervalo $[-(j+2)w(s),-(j-2)w(s)]$, se tiene

$$
\limsup \mathbb{E} Z_j^A\le
e^{-(A-1)b_j/(2B(s))}\limsup \mathbb{E} Z_j
\le C_{1,T_0} e^{-|j|}e^{-(A-1)b_j/(2B(s))}.
$$

Se usa integrabilidad uniforme a $A$ fijo. Para sumar se emplea primero la dominación con $C_{A,T_0}$ y después se hace $A\to\infty$ con la última dominación, independiente de $A$. Resulta

$$
1\le C_{1,T_0}\sum_{j:b_j=0} e^{-|j|}.
$$

Alguno de los ceros debe entonces estar a distancia a lo sumo $C w(s)$, como se quería.

Fijemos $y=\lfloor cst\rfloor$, $i=\lfloor-zR\rfloor$ e $i_*=\lfloor-z_sR\rfloor$. En la misma evolución se cumple $Y_s(i,y)-Y_s(i_*,y)=X(i_*)-X(i)$. Por (CeroFut) la segunda corriente tiene norma de primer orden tendiente a cero. Aplicando la desigualdad triangular inversa para las normas $L^1$ y usando estacionariedad espacial y (LimFut), resulta

$$
q_s(z)=N(z-z_s).                        \tag{TrasFut}
$$

En particular $N$ es sublineal en el infinito. Para probarlo, si $\inf_{x>0}N(x)/x=l_0>0$, en (SupFut) tenemos la penalización $-l_0|z-z_s|/2$. Fijemos $s=1$ y tomemos $0<|\theta|<l_0/2$ con $\theta z_s\le0$. Al reemplazar $F_s$ por $F_s+\theta z$ sigue siendo válido el mayorante cero en probabilidad sobre compactos. Esta vez se ha inclinado en $\rho+\theta d$ y centrado por $v(\rho)+c\theta d$. La composición en los mismos bloques para los pesos inclinados $Z'_j$ da, por (QF) y $td^2=H$,

$$
e^{A\kappa\theta^2}\le \sum_j \mathbb{E} (Z'_j)^A .
$$

Como antes, [G, (VenSolo)] a pendientes $\rho+(\theta\pm1)d$ da colas sumables para cada $A$ fijo. Tras el límite en el récord, por el mayorante cero el lado derecho es a lo sumo $\sum_j\limsup\mathbb{E} Z'_j\le C_\theta$, independientemente de $A$. Esto es imposible. Luego el ínfimo es cero. Por subaditividad y acotación en compactos, dividiendo un intervalo largo en tramos de longitud fija y un resto,

$$
N(x)=o(|x|),\qquad |x|\to\infty.       \tag{SubFut}
$$

### 2.3. Un máximo penalizado del perfil inicial

Para obtener la contradicción por borrado aún se necesita un premio libre cercano a cero con probabilidad tendiente a uno. Hasta ahora se sabe que alguna alineación tiene corriente despreciable desde el equilibrio. Al elegir un sitio cercano a un máximo del perfil inicial, esa alineación permitirá pasar a la entrada lineal.

**Oscilación superior sobre bloques.** Fijemos $0<a\le1$ y $n_a=\lfloor cat+z_a R\rfloor$ con $z_a$ de (CeroFut). Para cualquier ancla entera $i$, y $i'$ arbitrario con $|i'-i|\le Jw(a)R+2$,

$$
X(i')-X(i)\le Y_a(i,i+n_a)-F_a(i',i+n_a).
$$

En particular $\mathbb{E} |Y_a(i,i+n_a)|\to0$ y la parte negativa del menor premio del lado derecho tiene, para $J$ fijo, norma $L^{1000}$ de límite superior a lo sumo $C(1+J^2)B(a)$ por [G, (MinSolo)]. En esta última cota para un intervalo de $J$ bloques se puede aumentar la constante según $J$, que se mantendrá fijo. La falta de acceso simultáneo tiene probabilidad tendiendo a cero. En las estimaciones de esperanzas de máximos iniciales podemos multiplicarlos por el indicador de acceso, independiente de esos máximos, y dividir finalmente por su probabilidad. De este modo, para cualquier lista finita de $L$ anclas deterministas $i_j$,

$$
\limsup \mathbb{E}\max_{\substack{1\le j\le L\\|i'-i_j|\le Jw(a)R+2}}
(X(i')-X(i_j))
\le C_J L^{1/1000}B(a).                     \tag{OscFut}
$$

Para la suma de los términos de corriente sólo se usó $L$ fijo en el límite del récord. Las constantes son independientes de $a$ y $L$.

**Control a gran distancia.** Para $M>0$ entero sea $L_M=\lfloor MR\rfloor$. Afirmamos que

$$
\lim_{M\to\infty}\limsup
\frac{1}{M}\mathbb{E}\sup_{|i|\le L_M} X(i)=0 .            \tag{MaxFut}
$$

Para $k\ge1$ entero fijo cubrimos el intervalo por tramos de longitud $\lfloor kR\rfloor$, con anclas en sus extremos desde cero hacia ambos lados. El máximo de los valores en las anclas se acota por la suma de los módulos de los incrementos sucesivos, con primera media de límite superior a lo sumo $2(1+M/k)N(k)$ por (LimFut). Por (OscFut) a $a=1$ el costo restante tiene primera media de límite superior $O_k((1+M/k)^{1/1000})$. Se divide por $M$, se hace $M\to\infty$ y luego $k\to\infty$ usando (SubFut).

Para todo $\epsilon,\beta>0$ podemos por tanto tomar $M$ grande fijo de modo que

$$
\limsup\mathbb{P}\{\exists\, |i|\ge L_M:
X(i)>\epsilon |i|/R\}\le\beta .    \tag{ExtFut}
$$

En efecto usamos la desigualdad maximal ergódica en cada dirección para los supremos de los incrementos de $X$ en bloques sucesivos de longitud $L_M$, relativos a su extremo de entrada e incluyendo el punto final. Forman una sucesión estacionaria de variables no negativas de esperanza pequeña respecto de $M$ por (MaxFut). Cada sitio a distancia al menos $L_M$ queda cubierto por un prefijo cuya longitud total no supera el doble de esa distancia. Una violación implica que la media sobre el prefijo de los correspondientes supremos excede $\epsilon L_M/(2R)$.

**Transferencia a la entrada lineal.** Para $\eta>0$ fijo, con $M$ ya tomado, trazamos una malla que contiene el origen en $[-L_M,L_M]$ con separación a lo sumo $w(a)R+1$ y $O_M(1/w(a))$ sitios. Sea $i_*$ un maximizador de $X(i)-\epsilon |i|/R$ en la malla, elegido sólo por el perfil inicial. Por (OscFut) con $J=2$ y (ExtFut), para $a$ suficientemente pequeño fijo,

$$
X(i)-X(i_*)\le \eta+\epsilon |i-i_*|/R
\qquad (i\in\mathbb{Z})              \tag{PicoFut}
$$

salvo probabilidad de límite superior a lo sumo $2\beta$. Se usó $B(a)w(a)^{-1/1000}\to0$ y $\epsilon w(a)\to0$. En el exterior basta que el valor penalizado en la malla sea no negativo.

Para $s>0$ fijo sea $n_s=\lfloor cst+z_s R\rfloor$. Por (CeroFut) y unión en la malla fija, $Y_s(i_*,i_*+n_s)\to0$ en primera media. Este valor es el máximo en $i$ de $X(i)-X(i_*)+F_s(i,i_*+n_s)$. Por (PicoFut), salvo probabilidad de límite superior a lo sumo $2\beta$,

$$
\max_i\{F_s(i,i_*+n_s)+\epsilon |i-i_*|/R\}\ge -2\eta .
$$

La ley del máximo de la izquierda es la del mismo máximo con $i_*=0$, por independencia del ambiente futuro y traslación. Como $\beta$ era arbitrario, este máximo con ancla determinista supera o iguala $-2\eta$ con probabilidad tendiente a uno.

Al retirar la penalización positiva se pierde una cantidad despreciable al hacer $\epsilon\downarrow0$. En efecto para $\epsilon\le1$, las dos inclinaciones $\rho\pm2d$ en [G, (VenSolo)] acotan simultáneamente

$$
F_s(i,n_s)+\epsilon |i|/R\le Z_s-|i|/R
$$

con $Z_s$ ajustada a $s$ fijo, incluyendo en ella $2|z_s|+O(1)$. Todos los candidatos por encima de $-2\eta$ están así en una caja fija con probabilidad arbitrariamente alta y la corrección allí es uniforme. El mayorante cero proviene de (SupFut) y la misma localización. Hemos probado

$$
(W_{st}(\rho)-st v(\rho))/H
\longrightarrow0
\quad\text{en probabilidad} .         \tag{LibreFut}
$$

**Cierre.** La prueba de [G, (DiagSolo)] sólo requiere el mayorante cero en compactos, [G, (MinSolo), (VenSolo)] y [G, (LibreSolo)]. Los primeros fueron verificados arriba y el último es (LibreFut). Concatenando los desplazamientos óptimos en losas independientes de duración $\tau 2^{-l}$ se obtiene por tanto [G, (DiagSolo)] tras otra extracción. Las secciones 8.4 y 8.5 de [G] ya no emplean ajustes del perfil inicial. Usan el mayorante en compactos, esa diagonal y los dos controles de bloques para obtener [G, (ParSolo), (Hojas), (BorSolo), (SalSolo)] y excluir [G, (Exc)] por Efron–Stein. Los parámetros $\theta=(r-\rho)/d$ y $\gamma=(v(r)-v(\rho)-c(r-\rho))/d^2$ de ese argumento son acotados uniformemente por la elección fija de $\epsilon_0$ y (QF). La contradicción prueba la suficiencia de (UnFut).

### 2.4. Una longitud espacial y un error fijo en una pendiente aislada

Hay un corolario para dos réplicas independientes de equilibrio, ahora también con un solo cuantil. En las hipótesis de (QF) existe $\delta_{\mathrm{esp}}>0$ común a la clase allí especificada tal que basta, para cada diádico $N$ suficientemente grande, encontrar un entero $n\ge N$ con

$$
\mathbb{P}\{|S_n-S'_n|>D N^\alpha\}\le\delta_{\mathrm{esp}}          \tag{UnaFut}
$$

para algún $D<\infty$ fijo. La conclusión es (PF) en esa pendiente. En particular se puede pedir el radio $D n^\alpha$ para una sola longitud $n\in[N,B_0N]$ en cada corona y cualquier $B_0>1$ fijo, absorbiendo $B_0^\alpha$ en $D$. No hay que ajustar el nivel de error según $B_0$. Se puede usar un centro arbitrario en vez de la segunda réplica, reduciendo el nivel por un factor dos. La necesidad de estas versiones se sigue del ajuste. Esto mejora [G, (CoronaSolo)], donde se pedían todos los niveles de error en la pendiente aislada.

**Localización del premio estacionario.** En la selección de (CajaFut), para cada $s>0$ fijo, los ganadores desde equilibrio que terminan en $y$ a tiempo $st$ están, con probabilidad arbitrariamente alta para $L$ grande, en

$$
|i-y+cu|\le L R ,\qquad 0\le u\le st,
$$

donde $u$ mide tiempo hacia atrás. El límite se toma primero en el récord. Este hecho se verifica antes de (SilFut). En efecto [G, (LejosSolo)] utiliza únicamente (MinSolo) y la primera media de la corriente central, disponibles por (PuFut). Por traslación se puede poner $y=\lfloor cst\rfloor$. Como en [G, (LibreSolo)], salvo probabilidad pequeña $X(i)\le A(1+|i|/R)$ en toda la recta, y aplicando (VenSolo) con pendientes $\rho\pm 2Ad$ y el puente directo desde cero se restringen los orígenes a $|i|\le K R$. En esta ventana $X$ está acotado superiormente con alta probabilidad. Así cada ganador paga, en el centrado de $F_s$, un déficit a lo sumo una constante fija $C_*$ con alta probabilidad.

En la prueba de tubos de [G, (WinP), (LibreSolo)] la exclusión de candidatos por saltos grandes sólo usa los máximos lineales de tres losas, antes de recurrir a que el camino sea ganador. En detalle, en nivel $l$ de duración reescalada $a=s2^{-l}$ se comparan los desplazamientos con $D w(s)2^{-l/8}$ en unidades de $R$. Se usa (VenSolo) a pendientes $\rho,\rho\pm d w(a)/a,\rho$ en las tres losas. En una primera celda con exceso, la penalización en unidades de $H$ es al menos $D B(s)2^{l/8}$, puesto que $w(s)w(a)/a\ge B(s)2^{l/4}$. La ventana del extremo derecho tiene radio $O(Dw(s))$, por descomposición binaria. Se suma en los extremos izquierdos exteriores reservando un cuarto de la penalización lineal para ello. Como en [G], hasta $at$ del orden de $(st)^{3/5}$ el costo en probabilidad es a lo sumo

$$
C_s\sum_{l\ge0}2^l(1+D2^l)e^{-c_s D2^{l/8}},
$$

y el exceso obligaría a un déficit de al menos $D B(s)/4$. Las estimaciones son uniformes hasta ese corte por $m\le C_0 b^{2-p}$ y $t\gtrsim b^{-2}$, como en [G, sección 8.2]. Entre los últimos nodos la monotonía espacial del camino da un error adicional $O((st)^{3/5}/R)=o(1)$. Se toma $D$ grande según $C_*,s$ y se obtiene el tubo afirmado.

**Transferencia al cuantil temporal.** Si fallara la afirmación para niveles $\delta_j\downarrow0$, usamos las pendientes y los récords de la prueba de (UnFut), ahora con los radios $D_j$ y los umbrales de (UnaFut). Tomamos el primer diádico $N$ mayor o igual que $jR$, exigiendo que supere el umbral y que $D_j N^\alpha/H\to0$. Esto es posible por $R^\alpha/H=m^{-1/(p+1)}$ y la libertad de elegir $m$ arbitrariamente grande. Para el $n$ elegido por (UnaFut) tenemos $n/R\to\infty$. Por promediación existe un centro determinista para $S_n$ de radio $D_j N^\alpha$ y error a lo sumo $\delta_j$.

De un mismo perfil inicial partimos con dos futuros independientes. Construimos además un futuro mixto que toma los relojes del segundo en el tubo de radio $LR$ con destino cero y los del primero en el resto. Cada evolución preserva la ley estacionaria. Para $L$ fijo los tubos de los destinos cero y $n$ son disjuntos eventualmente. Por localización, con error de probabilidad arbitrariamente pequeño al crecer $L$, el valor mixto en cero coincide con el segundo y el valor mixto en $n$ coincide con el primero. Basta que tanto en el ambiente mixto como en el ambiente con que se compara haya un óptimo dentro del tubo respectivo. En cambio, las sumas espaciales de longitud $n$ a tiempo $st$ en la primera evolución y en la mixta están ambas dentro del mismo radio respecto del mismo centro, salvo error $2\delta_j$. En ese evento la diferencia de las dos alturas en cero es a lo sumo $2D_j N^\alpha$, pues en $n$ las alturas coinciden. Esto da (SilFut) para todo $s,\eta>0$ fijos tras el límite en el récord y después en $L$. El resto de la prueba de (UnFut) se aplica tal cual.

## 3. Un criterio con sólo dos copias de la semilla

Aquí desaparece la ley estacionaria del experimento. Para $T>0$ ponemos

$$
n_T=\lfloor cT\rfloor,\qquad L_T=H_{0,T}(-n_T,0),\qquad
\ell_T=Tv(\rho)-\rho n_T.
$$

Para medir diferencias usamos $L_T^+$, que vale cero si no hubo acceso. Esto afecta una probabilidad exponencialmente pequeña. El superíndice no centra la variable. En esta sección $b,t,H,R,d$ denotan los parámetros de los récords de la prueba de (UnFut). En particular la letra $H$ sin argumentos representa la unidad vertical $1/b$.

**Teorema de la semilla.** Supongamos (QF), $2<p\le3$ y fijemos $B_0>1$. Existe $\delta_{\mathrm{sem}}>0$, que puede depender de $B_0,p$ y de los parámetros comunes de (QF), tal que (PF) equivale a la condición siguiente. Existen $D<\infty$ y, para cada diádico $N$ suficientemente grande, un tiempo $T\in[N,B_0N]$ con

$$
\boxed{\displaystyle
\mathbb{P}\{|L_T^+-\widetilde L_T^+|>D T^{1/p}\}
\le\delta_{\mathrm{sem}}.}                 \tag{SemF}
$$

La segunda semilla usa relojes independientes. Se puede sustituir la segunda variable por un centro determinista elegido para cada $T$ reduciendo la tolerancia a la mitad. En sentido inverso se obtiene incluso $\|L_T^+-\ell_T\|_q\le C_q T^{1/p}$, $T\ge1$, para cada orden fijo.

El punto delicado es la posibilidad de que ambos premios estén concentrados alrededor de un valor muy inferior a $\ell_T$. La descartamos sin suponer una tasa de convergencia de la media a la forma.

### 3.1. Una probabilidad positiva cerca de la forma

En cualquier sucesión de los récords considerados antes de (SilFut), si $T/t\to s\in(0,\infty)$, se cumple para todo $\eta>0$

$$
\liminf\mathbb{P}\{L_T\ge\ell_T-\eta H\}>0 .                 \tag{ApoyoF}
$$

La probabilidad inferior puede depender de $\eta$ y de la sucesión. Basta obtener una contradicción en una subsucesión donde tienda a cero. En los argumentos que siguen podemos, por tanto, extraer subsucesiones.

Trabajamos en el marco móvil. Un camino entre $i$ e $y$ de duración $ut$ tiene desplazamiento $z=(y-i-cut)/R$ y premio $a$ igual al número de marcas cobradas más $\rho(y-i)-utv(\rho)$, todo dividido por $H$. Ambas coordenadas son aditivas. Usamos (MinSolo) y (VenSolo) exclusivamente en horizontes acotados. Ninguna constante debe ser uniforme en duraciones que tienden a infinito.

**Pares disponibles.** Fijamos duración $st$. Un par $(z,a)$ estará disponible si, para todo $\epsilon>0$, con probabilidad de límite inferior positivo hay un camino de desplazamiento a distancia menor que $\epsilon$ de $z$, premio al menos $a-\epsilon$ y posición final en $[0,R]$. Antes extraemos una subsucesión donde converjan las probabilidades de estos sucesos para intervalos abiertos y umbrales racionales. Por (MinSolo) están disponibles $(\pm1,-C_s)$ con $C_s$ suficientemente grande. Para todo $\theta\in\mathbb{R}$ y todo $\gamma>0$ hay un par disponible con

$$
a+\theta z>-\gamma.                 \tag{SopF}
$$

Para probarlo usemos bloques de longitud $\lfloor R\rfloor$ trasladados en cada losa por $\lfloor cst\rfloor$. Denotemos por $M_j$ el máximo de $a+\theta z$ entre el bloque de entrada de índice $j$ y el de salida de índice cero, contenido en $[0,R]$. La composición en losas independientes y la cota de la presión por abajo dan, para $A\ge1$ fijo,

$$
1\le \exp\!\left\{\frac{Ast}{H}
[v(\rho+\theta d)-v(\rho)-c\theta d]\right\}
\le \sum_{j\in\mathbb{Z}}\mathbb{E} e^{A M_j}.
$$

En efecto se acota la exponencial del máximo sobre secuencias de bloques por la suma de las exponenciales, se factoriza y se toma la raíz del orden del número de losas, como en (CeroFut). El desplazamiento de los bloques sólo elige la partición. Los términos reales del centrado se suman exactamente. Con las dos inclinaciones $\rho+(\theta\pm1)d$ en (VenSolo) se obtiene $\mathbb{E} e^{A M_j}\le C_{A,s,\theta}e^{-A|j|/2}$ para índices del récord suficientemente grandes. El factor $1/2$ permite el redondeo del ancho.

Si ningún par cumple (SopF), para cada $j$ fijo se tiene $\mathbb{P}\{M_j>-\gamma/2\}\to0$. En caso contrario se toma una subsucesión con probabilidad de excedencia acotada por debajo. Se elige un testigo medible y se extrae una ley límite de su desplazamiento condicionado a la excedencia, que está en un compacto por los bloques fijados. Para cualquier punto $z_*$ del soporte, la extracción inicial en intervalos y umbrales racionales implica que $(z_*,-\gamma/2-\theta z_*)$ está disponible. En efecto en cualquier intervalo abierto suficientemente pequeño alrededor de $z_*$ el umbral impuesto por la excedencia se aproxima al indicado, y la probabilidad de un testigo allí tiene límite superior positivo. Esto contradice la hipótesis. Por integrabilidad uniforme resulta entonces

$$
\limsup\mathbb{E} e^{A M_j}\le
e^{-(A-1)\gamma/2}\limsup\mathbb{E} e^{M_j}.
$$

Se suma primero con $A$ fijo por la dominación exponencial, y luego se hace $A\to\infty$ usando la cota sumable a $A=1$. Esto contradice la composición.

Los dos pares con desplazamientos $\pm1$ cubren los $\theta$ grandes en módulo. Por compacidad, (SopF) permite elegir un número finito de pares que lo cumplen en conjunto para toda la recta. En el mínimo de la función coerciva $\max_i(a_i+\theta z_i)$ hay un índice activo con $z_i=0$ o dos con pendientes de signos opuestos. Por lo tanto existe una mezcla de a lo sumo dos pares disponibles con

$$
\sum \lambda_i z_i=0,\qquad
\sum \lambda_i a_i\ge-\gamma,\qquad
\lambda_i\ge0,\quad\sum\lambda_i=1 .             \tag{MezF}
$$

### 3.2. Corte y recomposición de los caminos

**Un hecho determinista.** En un polígono parametrizado por el tiempo, con dos coordenadas aditivas de desplazamiento y premio, se puede conservar la mitad de la duración con exactamente la mitad del desplazamiento y al menos la mitad del premio. En efecto, sea $P$ la duración y réstese al desplazamiento acumulado la recta de pendiente igual a su desplazamiento total dividido por $P$. La nueva coordenada es periódica, y la diferencia de sus valores a distancia $P/2$ es continua y cambia de signo al desplazar el origen en $P/2$. En un cero, los dos semicírculos tienen el desplazamiento deseado. Elegimos el de mayor premio. Se permite trasladar y concatenar las piezas por sus incrementos. Después de $k$ bisecciones se han introducido a lo sumo $2k$ cortes en el material original. El polígono es sólo un instrumento de selección. Al volver a los relojes se usan intervalos enteros de una malla.

**Preparación.** Tomemos $\gamma<\eta/10$ y fijemos los pares de (MezF). Sea $n=2^k$ grande, fijo. Se toman $n-1$ muestras independientes en losas de duración $st$, repartidas entre esos pares redondeando los pesos de la mezcla. En cada una pedimos un camino que realice el par respectivo con tolerancia $\epsilon_0<n^{-2}$. La intersección tiene probabilidad de límite inferior positivo. Al concatenar formalmente, el desplazamiento total tiene módulo a lo sumo una constante $C_*$ independiente de $n$ y el premio total es al menos $-(n-1)\gamma-C_*$. Por las $k$ bisecciones, el material conservado tiene duración $s(1-1/n)$, desplazamiento de módulo a lo sumo $C_*/n$ y premio al menos $-\gamma-C_*/n$.

Hay una precisión sobre el número de piezas. Aunque hay $n-1$ muestras de partida, la duración final es inferior a $s$. Cada corte crea a lo sumo dos nuevos extremos y sólo se conservan fragmentos de muestras, pues no cabe una muestra completa. En la partición de las muestras originales por todos los puntos de corte hay a lo sumo $4k$ fragmentos propios con un extremo cortado. Por tanto bastan $4k+2$ piezas, aun si se divide una de ellas al elegir el origen del círculo.

**Justificación del paso a una malla.** En cada muestra usamos $L$ intervalos iguales de duración relativa $h=s/L$ y unimos linealmente los valores de desplazamiento y premio acumulados en sus extremos. A $n$ fijo se puede imponer que en todas las celdas de los caminos considerados se tenga

$$
|\Delta z|\le C_s\sqrt h\log L,\qquad
\Delta a\le C_s h^{1/p}\log L,                    \tag{MallaF}
$$

con un error que se hace arbitrariamente pequeño al aumentar $L$ después del límite en el récord. Detallamos esta afirmación para caminos de premio al menos $-C_1$ y ambos extremos en compactos, con $C_1$ fijo.

En cada nodo interior el sufijo termina en la ventana final fija. Por (VenSolo) con cambios de pendiente $\pm d$, su premio es a lo sumo $C\log L-|z_{\mathrm{suf}}|$ salvo probabilidad total tendiente a cero. Para ello se cubre la ventana con $O_s(1+h^{-\xi})$ bloques de la duración correspondiente. La cota del prefijo, sin inclinación, se exige en todos los bloques de salida, con un umbral adicional $|y|/4$ donde $y$ es la fila del nodo más $c$ por el tiempo restante, todo dividido por $R$. La suma exponencial en esos bloques cuesta otro factor polinómico en $1/h$. Como $|z_{\mathrm{suf}}|\ge |y|-C$, la cota inferior total obliga a $|y|\le C'\log L$. En esa caja todos los prefijos y sufijos tienen premio a lo sumo $C''\log L$. En consecuencia cada celda tiene premio al menos $-C'''\log L$.

Dentro de la misma caja aplicamos (VenSolo) a cada celda sin inclinación y con $\lambda=\pm h^{-1/(2p)}$. El precio en unidades verticales es $O(h^{1/p}(1+\lambda^2))=O(1)$ y el coeficiente del desplazamiento es $|\lambda|w(h)/h=h^{-1/2}$, donde $w(h)=h^\xi$. La unión sobre bloques y tiempos cuesta $O(\log L)$ en el exponente de Chernoff. Esto da (MallaF). Aquí $L$ se fija antes de tomar el límite en el récord, por lo que cada inclinación es admisible. Las cotas en $\lambda$ son las cuadráticas de (VenSolo).

Hacemos los cortes en los polígonos y descartamos de las piezas finales las fracciones de celdas en los extremos. Sólo se pierde por arriba el premio positivo de esas celdas. Con $L$ suficientemente grande el error en desplazamiento, la pérdida de premio y la pérdida de duración son menores que $1/n$. Podemos exigir más precisamente pérdida de duración menor que $s/(4n)$. Quedan a lo sumo $r\le4k+2$ tramos completos de malla, con duración total entre $s(1-1/n)-s/(4n)$ y $s(1-1/n)$, desplazamiento de módulo a lo sumo $(C_*+1)/n$ y premio al menos $-\gamma-(C_*+1)/n$.

**Reconstrucción en una sola muestra.** El número de elecciones de tramos y de su orden es finito. También podemos poner las posiciones de sus extremos y sus premios en una malla finita de precisión arbitraria, ya que las posiciones y los premios parciales están acotados para el $L$ fijado. Tras otra extracción, una elección determinista tiene probabilidad de límite inferior positivo. La precisión se toma menor que $1/(n^2(4k+3))$. Para cada tramo queda un suceso que exige sólo un camino entre dos cajas con un umbral de premio en esa losa. Su probabilidad es al menos la del suceso conjunto. Por traslación y por independencia podemos realizar los $r$ sucesos en intervalos disjuntos de una única muestra con probabilidad de límite inferior positivo. Se trasladan por filas enteras, con error $O(1/R)$ por extremo.

Entre tramos y en ambos extremos intercalamos $r+1$ conectores. El tiempo sobrante en $T/t$ está entre $s/(2n)$ y $2s/n$ eventualmente. Lo dividimos en partes iguales de duración relativa $h'$. Se eligen las traslaciones para repartir entre los conectores la corrección del desplazamiento hasta el punto final prescrito. El error total de desplazamiento es $O(1/n)$, incluido el redondeo de $cT$. Aun si se paga entero en un conector, es menor que $w(h')$ para $n$ grande, porque $h'\ge s/(2n(4k+3))$ y $\xi<1$. Las cajas de los extremos también tienen ancho menor que $w(h')$.

Por (MinSolo) podemos exigir acceso simultáneo y costo total menor que $\eta/3$ con probabilidad al menos $1/2$ para $n$ suficientemente grande. En efecto la suma de las primeras medias en el límite superior es

$$
O_s\big((4k+3)^{1-1/p}n^{-1/p}\big)=o(1).
$$

La independencia respecto de los tramos es esencial porque sus probabilidades pueden ser muy pequeñas. La cota de puente se aplica también si $h'$ converge a una constante positiva, pues la prueba de (PuFut) es uniforme en el horizonte y los desplazamientos considerados. Podemos tomar $n$ grande antes de $L$, usando sólo los límites indicados para el número de piezas y el tiempo sobrante. Sumando los premios obtenemos (ApoyoF), en contradicción con la subsucesión inicial.

### 3.3. Del cuantil de la semilla al de las corrientes

Bajo (PF), la cola superior del premio centrado se controla por $W_T^0(\rho)$ a parámetro $1/B_T$ y la inferior por (PuFut), elevando el orden de los momentos como en (CarF). Esto da las cotas directas del teorema.

Si la suficiencia fuera falsa para todo nivel de error, elegimos como en la prueba de (UnFut) una sucesión de contraejemplos con errores que tienden a cero y récords tan profundos que $D_j t^{1/p}/H\to0$ y $t$ supere ampliamente los umbrales de las coronas. Para cualquier $u>0$ fijo tomamos el primer diádico mayor o igual que $ut$, y el tiempo $T$ de (SemF) en esa corona. Toda subsucesión admite una extracción con $T/t\to s\in[u,2B_0u]$. Entonces

$$
(L_T^+-\widetilde L_T^+)/H\longrightarrow0
\quad\text{en probabilidad}.
$$

Por independencia y (ApoyoF), para cada $\eta>0$,

$$
\mathbb{P}\{L_T^+<\ell_T-2\eta H\}
\mathbb{P}\{\widetilde L_T\ge\ell_T-\eta H\}
\le\mathbb{P}\{|L_T^+-\widetilde L_T^+|>\eta H\}\longrightarrow0 .
$$

El primer factor tiende por tanto a cero. Arrancamos ahora del equilibrio y tomamos

$$
Z_T=\big[h_0(T)-h_{-n_T}(0)-\ell_T\big]/H .
$$

Tiene media cero y, en acceso, domina $(L_T-\ell_T)/H$. Sus partes negativas son uniformemente integrables por (MinSolo) y la excepción exponencial de acceso, tratada por el camino vertical. Luego $\mathbb{E}|Z_T|=2\mathbb{E} Z_T^-\to0$. En dos futuros se cancela el ancla, de modo que $d_T(\eta H)\to0$. Por (AnFut) esto da $d_{ut}(2\eta H)\to0$. El argumento vale a lo largo de toda la sucesión por el principio de subsucesiones, para cada $u,\eta>0$. Hemos obtenido (SilFut), contradicción. Así queda probado (SemF).

**Consecuencia para la varianza.** En particular basta $\operatorname{Var}(L_T^+)\le C T^{2/p}$ en un tiempo por corona. Una vez obtenida (PF), la cota vale en todos los tiempos grandes y se controla además el sesgo respecto de la forma. El paso no identifica una ley límite.

## 4. La pérdida por exigir dos caminos disjuntos

Sea $i=-n_T$. En los mismos relojes tomamos $L_0=H_{0,T}(i,0)$ y $L_1=H_{0,T}(i+1,1)$. Escribimos $L^{(2)}$ para el máximo del premio total de dos caminos con esos pares de extremos que permanecen en filas distintas, también en cada lado de los instantes de marca. Ponemos

$$
G_T=L_0+L_1-L^{(2)}
$$

cuando hay acceso disjunto, y $G_T=+\infty$ en otro caso. La cantidad es no negativa y se observa con una única familia de relojes. No postulamos una identidad de RSK.

**Criterio de dos caminos.** Con (QF), $2<p\le3$ y $B_0>1$ fijo, existe $\delta_{\mathrm{dis}}>0$ tal que (PF) equivale a que, para cierto $D<\infty$ y cada diádico $N$ suficientemente grande, haya $T\in[N,B_0N]$ con

$$
\boxed{\mathbb{P}\{G_T>D T^{1/p}\}\le\delta_{\mathrm{dis}}.}
\tag{DosDis}
$$

La necesidad da ajuste a todos los tiempos grandes. La suficiencia sigue siendo válida si en el máximo de dos caminos basta exigir que no cobren una misma marca. Esta condición debilitada también es necesaria, por inclusión.

### 4.1. Dos premios vecinos a la escala de un récord

En las sucesiones de (ApoyoF) se tiene

$$
(L_0^+-L_1^+)/H\to0
\quad\text{en probabilidad}.           \tag{VecF}
$$

Veamos primero el cambio de la punta para una misma semilla en $i+1$. Tomemos entradas lineales de pendientes $\rho\pm u$, con $u>0$ pequeño fijo. Con probabilidad tendiente a uno, los orígenes de sus óptimos hacia $0,1$ están respectivamente a izquierda y derecha de $i+1$ para los signos positivo y negativo. En efecto la ganancia sobre $W_T^x(\rho)\pm ucT$ es de orden al menos $\kappa u^2 T/2$ por (QF) y [C, (Gauss)]. Un origen del lado incorrecto sólo podría dar una ganancia acotada. Por intercambio de colas, el gradiente final de la semilla entre $0,1$ queda entre los de ambas entradas lineales. Se descarta la falta de acceso con probabilidad exponencialmente pequeña.

Esos dos gradientes tienen primera media absoluta acotada. Para verlo se acoplan con el equilibrio en $\rho$ mediante los mismos relojes. Si en una fila la diferencia de gradientes antes de su marca es $a-b$, su módulo disminuye en $|f(a)-f(b)|$ en esa fila y aumenta a lo sumo esa cantidad en la siguiente, pues $f$ es creciente y de Lipschitz uno. Al tomar esperanzas por compensación las dos contribuciones se cancelan en la cota superior por estacionariedad espacial del acoplamiento. En cada intervalo acotado la integrabilidad se obtiene por la cota lineal de crecimiento de $f$ y Gronwall. Por tanto la primera media de la diferencia no supera la inicial, que es uniforme. Esto controla el cambio de destino en $O_{\mathbb{P}}(1)$.

Para mover el origen de $i$ a $i+1$ sin cambiar la punta, sea $U$ la primera salida de $i$ en un óptimo de $L_0$. En acceso y para $n_T\ge1$,

$$
L_0-H_{0,T}(i+1,0)
\le N_i(0,U]+1-N_{i+1}(0,U].
$$

Basta quedarse en $i+1$ hasta $U$ y copiar la cola. Mostremos que $U=O_{\mathbb{P}}(H)$. El margen $v(\rho)-1$ está separado de cero, ya que $v(\rho-u)\ge1$ y (QF) da $v(\rho)\ge1+cu-Ku^2$. Elegimos $a>0$ pequeño con $1+3a<v(\rho)$. Para $U\in[l,(1+a)l]$, $l\le T$, prolongar el sufijo hacia atrás hasta $l$ da

$$
L_0+\rho n_T
\le N_i(0,(1+a)l]+1+\rho+ W_{l,T}^0(\rho),
$$

donde $W_{l,T}^0$ usa sólo $(l,T]$. Por (MinSolo) podemos pedir $L_0+\rho n_T\ge Tv(\rho)-C H$ con probabilidad tan alta como se quiera. Para $l\ge A H$ y $A$ suficientemente grande según $C$, el cruce en ese intervalo exige entonces un exceso de Poisson sobre $(1+2a)l$ o un exceso de $W_{l,T}^0$ sobre $(T-l)v(\rho)+a l/2$. Sus probabilidades se acotan por $C'e^{-d_1 l}$ y $C_s e^{-a l/(2H)}$, respectivamente. En la segunda se usa Chernoff a parámetro $1/H$ y $T\Delta_{1/H}(\rho)=O_s(1)$ por la selección del récord. La suma en $l=AH(1+a)^j$ se hace pequeña al crecer $A$. La desigualdad maximal para la diferencia de los dos conteos hasta $AH$ cuesta $O(\sqrt{AH})$ en segunda norma. Esto prueba que la parte positiva de $(L_0^+-L_1^+)/H$ tiende a cero en probabilidad. Las dos variables centradas por $\ell_T$ y divididas por $H$ son ajustadas y de igual ley. Todo límite conjunto está ordenado y tiene marginales idénticas, de donde (VecF).

### 4.2. La desigualdad de ocurrencia disjunta

Sea $X=\max(L_0,L_1)$. Para todo umbral $y$, la ocurrencia de dos caminos con los pares indicados, sin marcas comunes, ambos de premio mayor que $y$, tiene probabilidad a lo sumo $\mathbb{P}(X>y)^2$. Cada lista de marcas certifica el suceso creciente $\{X>y\}$. Se aplica la desigualdad de van den Berg y Kesten como en [D, (BK)], discretizando los relojes en las filas finitas entre $i$ y $1$. En el límite se recupera el orden de todas las marcas. Las marcas adicionales pueden cobrarse permaneciendo en la misma fila y no invalidan el certificado.

Para hacer explícita la desigualdad utilizada, escribimos $A\square B$ para la existencia de certificados disjuntos de dos sucesos crecientes en bits independientes. Basta el caso en que cada parámetro es a lo sumo $1/2$. Para el último bit de parámetro $p_0$ denotemos por $A_j,B_j$ las secciones, con probabilidades $a_j,b_j$, y $c_{ij}=\mathbb{P}(A_i\square B_j)$. Con último bit cero la probabilidad condicional es $c_{00}$. Con último bit uno es a lo sumo $c_{10}+c_{01}-c_{00}$, pues a lo sumo un certificado usa ese bit y la intersección de las dos opciones contiene $A_0\square B_0$. Por inducción, desde cero bits,

$$
\begin{aligned}
\mathbb{P}(A\square B)&\le(1-2p_0)c_{00}+p_0(c_{10}+c_{01})\\
&\le(1-2p_0)a_0b_0+p_0(a_1b_0+a_0b_1)\\
&=\mathbb{P}(A)\mathbb{P}(B)-p_0^2(a_1-a_0)(b_1-b_0)
\le\mathbb{P}(A)\mathbb{P}(B).
\end{aligned}
$$

Los bits de ocupación de una partición temporal suficientemente fina satisfacen la restricción. Se fija cualquier orden en las celdas con empates de filas. En una ventana finita, casi seguramente, a partir de cierto refinamiento no quedan empates ni multiplicidades. El mismo paso al límite da la asociación, que en los bits se sigue por condicionamiento sucesivo.

Si la suficiencia fallara para tolerancias que tienden a cero, escogemos los récords como en (SemF), con $D_jt^{1/p}/H\to0$. En la corona posterior a $ut$ extraemos $T/t\to s\in[u,2B_0u]$. Por (VecF), con probabilidad tendiente a uno hay dos caminos sin marcas comunes, cada uno de premio al menos $X-\epsilon H$ para cualquier $\epsilon>0$ fijo. Para cada real $z$ resulta

$$
\mathbb{P}\{X>\ell_T+(z+\epsilon)H\}
\le\mathbb{P}\{X>\ell_T+zH\}^2+o(1).
$$

En cualquier límite en ley del premio normalizado, usando puntos de continuidad y luego $\epsilon\downarrow0$, la cola $q(z)$ satisface $q(z)\le q(z)^2$. La ley es puntual. Por (VecF) esto implica que la diferencia de dos copias independientes de $L_T^+$ es $o_{\mathbb{P}}(H)$. La prueba desde (ApoyoF) hasta (SilFut) da de nuevo la contradicción. Esta parte del argumento explica por qué es importante eliminar el posible sesgo de una semilla concentrada.

### 4.3. Construcción de dos puentes bajo la cota de presión

Damos el sentido directo de (DosDis). En una losa de duración $l\ge1$ y entre dos sitios con desplazamiento $d_0$ tal que $|d_0-cl|\le 2l^\xi$, se dispone de dos controles. La parte negativa del premio centrado por $lv(\rho)-\rho d_0$ tiene primera media $O(l^{1/p})$ al sustituir la altura inaccesible por cero, por (PuFut). Además, salvo error $C_q D^{-q}+Ce^{-d_1l}$ para $D$ grande, existe un óptimo dentro de un tubo de radio $D l^\xi$ en torno a la recta que une los sitios.

Para la segunda afirmación usamos un equilibrio auxiliar y sus dos óptimos hacia los vecinos de la punta a distancia $\lfloor D l^\xi/2\rfloor$ a ambos lados. Por (TubM) ambos permanecen en tubos característicos de radio $D l^\xi/8$ salvo el error indicado. En particular sus orígenes encierran estrictamente el prescrito. Cualquier óptimo punto a punto se puede confinar entre ellos, sustituyendo cada excursión exterior entre dos encuentros por el segmento de la barrera. Los segmentos entre vértices comunes son óptimos, por lo que no hay pérdida. Los saltos son unitarios y a una marca sólo puede saltarse hacia su propia fila, de modo que no se cruza una barrera sin encontrarla. Esto da el tubo afirmado.

En tiempo hacia adelante $a\in[0,T]$ ponemos $u(a)=\min(a,T-a)$. La recta central une $(i,0)$ con $(0,T)$. En las dos mitades tomamos nodos de distancias a la frontera temporal

$$
u_j=T\,2^{-j-1},\quad 0\le j\le J,\qquad
T^{1/(2p)}\le u_J<2 T^{1/(2p)} .
$$

En el nodo de índice $j$ desplazamos la recta central en ambos sentidos una cantidad $A(j+1)u_j^\xi$ y redondeamos a enteros. Para el camino de la derecha se añade una fila en todos los nodos. Interpolamos linealmente en cada intervalo entre nodos. La distancia de cada guía al centro allí es al menos $c_1 A(j+1)u_j^\xi$ y su desviación de velocidad respecto de $c$ es a lo sumo $C A(j+1)u_j^{\xi-1}$.

Subdividimos cada intervalo de longitud $u_j/2$ en

$$
M_j=\left\lceil(C_2 A(j+1))^{1/(1-\xi)}
\right\rceil
$$

partes iguales y redondeamos las guías en los extremos de cada una. Para $C_2$ grande los desplazamientos satisfacen la condición anterior a duración $l_j=u_j/(2M_j)$. A $A$ fijo la menor duración crece al menos como una potencia positiva de $T$. Pedimos puentes óptimos en tubos de radio $c_1 A(j+1)u_j^\xi/4$, de modo que los dos caminos no se tocan. La suma de las probabilidades de fallo es a lo sumo

$$
C_q\sum_{j\ge0} M_j (A(j+1))^{-q}+o(1),
$$

pequeña para $q$ grande y después $A$ grande. Para los déficits en todos los tramos, la suma de primeras medias está acotada por

$$
C\sum_{j<J} M_j^{1-1/p}u_j^{1/p}
\le C_A T^{1/p}.
$$

No se ha condicionado la estimación de costos al confinamiento.

Faltan los dos intervalos de longitud $u_J$ junto a los extremos. En el inicial se lee desde las guías hacia atrás, saltando en la primera oportunidad hasta alcanzar la fila inicial y permaneciendo allí. En el final se procede hacia adelante desde las guías, saltando con el primer reloj de la fila siguiente hasta la fila prescrita. En ambas construcciones los dos desplazamientos son $cu_J+o(u_J)$, por lo que hay acceso con probabilidad tendiente a uno. Antes de detenerse, los conteos de saltos sin tope de cada camino tienen marginalmente ley de proceso de Poisson de tasa uno. La separación inicial de las guías domina $\sqrt{u_J}$, luego por la desigualdad maximal se conserva el orden hasta que uno se detenga, con probabilidad tendiente a uno. Si se detiene el de adelante, el otro tiene su meta estrictamente antes. Si se detiene el de atrás, el de adelante sólo se aleja. Los dos tramos exteriores cuestan a lo sumo $O(u_J)=o(T^{1/p})$ en déficit por no negatividad de los premios.

Los centrados son aditivos. Con probabilidad tan alta como se quiera, los dos caminos construidos cobran en total al menos $2\ell_T-C T^{1/p}$. Por la cota superior de la semilla, $L_0+L_1\le2\ell_T+O_{\mathbb{P}}(T^{1/p})$. Esto concluye (DosDis).

### 4.4. Recurrencia exacta para el costo de separación

El criterio (DosDis) admite un cálculo sin enumerar caminos. Traslademos las filas de modo que los orígenes sean $0,1$ y los destinos $m,m+1$, con $m=n_T$. Basta conservar las filas $0,\ldots,m+1$ y el orden de sus marcas. Sean $A_a,B_b$ los premios desde las dos semillas por separado y $U_{a,b}$ el premio conjunto disjunto hasta las filas $a<b$ en el instante considerado. Inicialmente $A_0=B_1=U_{0,1}=0$ y las demás entradas valen $-\infty$. En cada marca de $j$ se hace la actualización usual de ambos perfiles y

$$
U'_{a,b}=\begin{cases}
1+\max(U_{a,b},U_{a-1,b}),&j=a,\\
1+\max(U_{a,b},U_{a,b-1}),&j=b,\\
U_{a,b},&j\notin\{a,b\}.
\end{cases}                                                     \tag{RecDis}
$$

Los estados fuera del dominio, incluida la diagonal, valen $-\infty$. Todos los miembros derechos se leen antes de la marca. En efecto sólo el camino que termina en la fila marcada puede haberla usado, y las opciones hacia atrás son quedarse o bajar una fila. Las posiciones justo antes de la marca deben ser distintas. Esto prueba la recurrencia por inducción y da $G_T=A_m+B_{m+1}-U_{m,m+1}$ en acceso disjunto. El costo es lineal en $m+1$ por marca y cuadrático en memoria.

**Dónde se produce la pérdida.** En estados accesibles definimos $E_{a,b}=A_a+B_b-U_{a,b}$ y en los inaccesibles $E_{a,b}=+\infty$. Si $j=b$ y $M=\max(B_b,B_{b-1})$ es finito, se tiene

$$
E'_{a,b}=\min\{E_{a,b}+M-B_b,\ E_{a,b-1}+M-B_{b-1}\}.
$$

Se omite un término cuando su estado anterior es inaccesible y se toma el mínimo vacío igual a $+\infty$. Para $j=a$ se reemplaza $B$ por $A$ y se mueve la primera coordenada. Lejos de la diagonal, al menos una decisión del perfil individual tiene costo local cero, aunque puede conducir a un estado conjunto sin acceso. En cambio, para $b=a+1$ y $j=b$, si la pareja era accesible,

$$
E'_{a,a+1}=E_{a,a+1}+(B_a-B_{a+1})^+.               \tag{BordeDis}
$$

En esas marcas no se puede seguir un salto óptimo que lleve al sitio ya ocupado. Las decisiones en el interior pueden evitar contactos posteriores pagando una pérdida local. Por eso sumar todas las penalizaciones de la frontera sin controlar qué camino las visita no estima el mínimo.

**Comprobación finita.** En cuatro filas y con orígenes $0,1$ se contrastó (RecDis) con la enumeración explícita de los dos conjuntos de caminos, conservando las parejas estrictamente ordenadas tras cada marca. Para las $\sum_{j=0}^6 4^j=5461$ palabras de longitud a lo sumo seis coincidieron los premios y la accesibilidad de las seis parejas de destinos. Este control sólo verifica casos finitos. La estimación de (DosDis) sigue pendiente.

## 5. Acoplamiento en la dirección característica

Comparamos en una sola realización los dos experimentos de [G, (FutQ)]. Usamos (QF) y (PF), y escribimos

$$
\xi=\frac{p+1}{2p},\qquad B_T=T^{1/p},\qquad R_T=T^\xi,
\qquad m=\lfloor cT\rfloor.
$$

Sean $D_x(T)=J_x(T)-J'_x(T)$ para dos futuros con el mismo estado inicial, y $Y_m(s)=S^{[m]}(s)-\widetilde S^{[m]}(s)$ para los tándems con una misma entrada. Si $0\le\delta<1-\xi$, $\epsilon>0$ y $1\le q<\infty$, hay un acoplamiento, común a todos los sitios, en el cual

$$
\boxed{\displaystyle
\left\|\max_{|x|\le T^{\xi+\delta}}
|D_x(T)+Y_m(T-x/c)|\right\|_q
\le C_{q,\delta,\epsilon}T^{(\xi+\delta)/p+\epsilon}.}       \tag{AcF}
$$

En particular, al exponente cúbico y en una ventana de radio $T^{2/3}$ el error es de orden a lo sumo $T^{2/9+\epsilon}$. Las leyes de proceso de los dos experimentos se preservan. Hay además una cota para las proyecciones de [G, (FutQ)],

$$
\boxed{\displaystyle
0\le K_m+\mathcal{V}(T)-2U_m(T)
\le C_\epsilon T^{2\xi/p+\epsilon}.}                 \tag{ProF}
$$

Esto controla $|K_m-\mathcal{V}(T)|$ con el mismo error. Las constantes son uniformes en compactos bajo (CU) y la versión uniforme de la presión.

### 5.1. Estimaciones utilizadas

En la dirección característica, para $u\ge0$ y $k=\lfloor cu\rfloor$,

$$
\|h_x(a+u)-h_{x-k}(a)+\rho k-uv(\rho)\|_q
\le C_q(1+u)^{1/p}.           \tag{CarF}
$$

Se trata de la prueba de (TrQ) de [G] con los parámetros indicados al comienzo de la sección sobre (UnFut). Para cualquier orden fijo se toma en la prueba de (PuFut) una potencia de inducción mayor que ese orden y que 5000, aumentando los órdenes auxiliares de las colas. El máximo inicial con penalización se estima por [F, (EspP)] y coronas diádicas como en [G]. En tiempos acotados basta la estacionariedad y los momentos de las corrientes. Usaremos asimismo [G, (OriM) y (TubM)], que en este régimen dan para cada extremo fijo una probabilidad a lo sumo $C_l D^{-l}$ de que alguna trayectoria óptima salga del tubo de radio $D R_u$ en tiempo $u\ge1$, para $D\ge1$ y todo $l$ fijo.

Por diferencia, $\|D_x(u)\|_q\le C_q(1+u)^{1/p}$. En dos tándems de longitud $k$ que terminan en el sitio $x$, con la misma entrada en $x-k$, se aplica (CarF) con $a=s-k/c$, $u=k/c$, en ambas copias. Al restar se cancela el incremento común de la corriente de entrada, de modo que $\|Y_k(s)\|_q\le C_q(1+k)^{1/p}$.

### 5.2. Las cuatro regiones de relojes

El corte en la fila $-m$ separa la izquierda, que incluye esa fila, de la derecha. El corte en cero separa pasado y futuro. Denotamos los cuatro conjuntos independientes de relojes por $A,B,C,E$, en el orden pasado izquierdo, pasado derecho, futuro izquierdo y futuro derecho. Usamos primas para copias independientes. Construimos los ambientes

$$
\begin{array}{c|cccc}
\text{original}& A&B&C&E\\
\text{segundo futuro}& A&B&C'&E'\\
\text{segundo tándem}& A&B'&C&E'\\
\text{intermedio}& A&B&C&E'
\end{array}
$$

y anclamos los cuatro perfiles en $h_{-m}(0)=0$. Usamos la realización estacionaria causal de [A] y [G]. El perfil inicial está determinado por el pasado y la corriente de entrada por los relojes de la izquierda. De aquí resultan las leyes marginales de las parejas indicadas. Denotamos las cuatro alturas por $h,h',\widetilde h,h^*$. Para $s\ge0$,

$$
D_0(s)=h_0(s)-h'_0(s),\qquad
Y_m(s)=\widetilde h_0(s)-h_0(s).
$$

El signo de (AcF) proviene de estas dos identidades.

Sean $L=T^{\xi+\delta}$ y $s=T-x/c$, $|x|\le L$. Para $x\ge0$ aplicamos (CarF) de $(0,s)$ a $(x,T)$ en los dos futuros y para $x<0$ invertimos el orden. El desplazamiento es exactamente entero. Por tanto

$$
\|D_x(T)-D_0(s)\|_l\le C_l(1+L)^{1/p}.
$$

Para tomar el máximo en $x$ se usa $l\ge q$ tan grande como sea necesario y el factor $(2L+1)^{1/l}$.

Queda comparar $h'_0(s)$ y $\widetilde h_0(s)$ con $h_0^*(s)$. Los tres ambientes tienen los mismos relojes en la derecha futura. El valor en la punta es el máximo de los términos siguientes, con los datos de frontera del ambiente correspondiente,

$$
\begin{aligned}
&h_i(0)+H_{0,s}(i,0),&&-m<i\le0,\\
&J_{-m}(u)+1+H_{u,s}(-m+1,0),
&&u\in N_{-m+1}\cap(0,s].
\end{aligned}                                                    \tag{FronF}
$$

En la segunda línea se usa la marca de cruce y se continúa en $(u,s]$. No hay simultaneidades casi seguramente. La igualdad se obtiene cortando en el cruce todo camino que empiece en la izquierda y optimizando su prefijo.

Fijemos $\zeta>0$ tan pequeño que $\xi+\delta+\zeta<1$ y pongamos $L'=C_0 T^{\xi+\delta+\zeta}$. Salvo un evento de probabilidad $O(T^{-a})$ para cualquier $a$ prefijado, en los tres ambientes y para todos los tiempos indicados sólo son necesarios en (FronF) los datos

$$
0<i+m\le L',\qquad 0<u\le L'.
$$

En efecto por (TubM), tomando un orden grande y una unión sobre los tiempos, la desviación respecto de $-c(s-u)$ a tiempo $u$ es a lo sumo $T^{\xi+\delta+\zeta}$. Como $|m-cs|\le 1+L$, esto controla tanto el origen en la derecha como el instante del cruce, aumentando $C_0$ según $c$.

El segundo futuro y el intermedio comparten el perfil inicial. Su diferencia se acota por el máximo de las diferencias de corrientes en la entrada hasta $L'$. A tiempos enteros tienen norma $l$ a lo sumo $C_l(1+L')^{1/p}$. Entre enteros se añaden los dos incrementos en la unidad, por monotonía, de norma $l$ acotada. El segundo tándem y el intermedio comparten la entrada. La diferencia se acota por el máximo de las diferencias de perfiles iniciales en las primeras $L'$ filas, cada una con la ley en módulo de $Y_{i+m}(0)$. En ambos casos la norma $q$ del máximo en el evento bueno cuesta a lo sumo $C_l(1+L')^{1/p+1/l}$ con $l\ge q$. Fuera del evento se usan Hölder, los momentos de crecimiento polinómico por estacionariedad y $a$ grande. Escogiendo $\zeta$ pequeño y después $l$ grande se obtiene (AcF).

**Proyecciones.** Sea $W=h_0(T)$ con el anclaje indicado. Por independencia y Pitágoras,

$$
\begin{aligned}\mathcal{V}(T)-U_m(T)&=
\|\mathbb{E}[W\mid A,B,C]-\mathbb{E}[W\mid A,B]\|_2^2,\\
K_m-U_m(T)&=
\|\mathbb{E}[W\mid A,B,C]-\mathbb{E}[W\mid A,C]\|_2^2.\end{aligned}
$$

La primera diferencia en norma al cuadrado es a lo sumo $\mathbb{E}|h_0^*(T)-h'_0(T)|^2/2$. En efecto, primero se integra $E'$ común a ambas alturas por Jensen y luego se usa la identidad de varianza para $C,C'$ independientes. Para la segunda se procede igual con $B,B'$ y se obtiene la cota $\mathbb{E}|h_0^*(T)-\widetilde h_0(T)|^2/2$. Aplicando por separado las dos estimaciones anteriores con $\delta=0$ queda (ProF).

## 6. Un criterio que sólo observa cuál de dos salidas es mayor

En un tándem de $m$ filas alimentamos dos copias con la misma corriente de entrada estacionaria en la fila $-m$ y relojes independientes en las filas $-m+1,\ldots,0$. Consideramos las dos copias durante todo el tiempo, como en [G, (DosQ)]. Escribimos $\mathcal{A}_m$ para la historia completa de la entrada, $S^{[m]}(s)=h_{-m}(s)-h_0(s)$ y

$$
\begin{aligned}
Y_m(s)&=S^{[m]}(s)-\widetilde S^{[m]}(s),\\
\tau_m(s)&=\mathbb{E}[\operatorname{sgn}Y_m(0)\operatorname{sgn}Y_m(s)],\\
\Gamma_m(s)&=\mathbb{E}\operatorname{Cov}(S^{[m]}(0),S^{[m]}(s)\mid\mathcal{A}_m)
=\tfrac12\mathbb{E}[Y_m(0)Y_m(s)] .
\end{aligned}
$$

Tomamos $\operatorname{sgn}0=0$. Así $\tau_m$ compara la probabilidad de conservar el orden estricto con la de invertirlo, dejando fuera los empates. El mismo signo relativo se observa comparando las dos alturas de salida con una referencia común de la entrada. Se tiene $\Gamma_m(0)=K_m$ de [G, sección 11].

**Lema de signos.** Sean $X,Y$ dos variables reales asociadas y $(X',Y')$ una copia independiente del par. Basta la condición más débil de que todas las covarianzas en la definición siguiente sean no negativas. Pongamos

$$
D=\sup_{a,b\in\mathbb{R}}\operatorname{Cov}
(\mathbf{1}_{\{X\le a\}},\mathbf{1}_{\{Y\le b\}}),\qquad
\tau=\mathbb{E}[\operatorname{sgn}(X-X')\operatorname{sgn}(Y-Y')].
$$

Para funciones impares crecientes $f,g$ de módulo a lo sumo uno, con constantes absolutas,

$$
\boxed{\begin{aligned}
c_1D^3&\le \tau\le8D,\\
0\le\mathbb{E}[f(X-X')g(Y-Y')]&\le8D\le C\tau^{1/3}.
\end{aligned}}                                                   \tag{SignosT}
$$

En particular se admiten variables enteras y empates. La última desigualdad entre la media de los tests y $C\tau^{1/3}$ también vale al promediar en una información común, para copias independientes dada esa información y la hipótesis de asociación condicional. Basta Jensen para la raíz cúbica.

En efecto, la covarianza de funciones monótonas de $X,Y$ en el mismo sentido y acotadas en módulo por uno está entre cero y $4D$, integrando indicadores de semirrectas. Condicionando en $(X',Y')$, la covarianza de los tests es por tanto a lo sumo $4D$. Sus medias condicionadas son funciones decrecientes de las correspondientes coordenadas de la segunda copia. Su covarianza tiene la misma cota, y las dos medias no condicionadas son cero por simetría. Esto prueba las cotas superiores.

Para la inferior desempátese cada observación con un auxiliar uniforme independiente. Más precisamente, para $X$ de función de distribución $F_X$ se usa el rango

$$
U=F_X(X-)+U_0(F_X(X)-F_X(X-))
$$

con $U_0$ uniforme en $(0,1)$, y se define de manera análoga $V$ para $Y$. Son uniformes y el producto medio de los signos se conserva, pues los empates dan media cero tras el desempate. Para la función de distribución conjunta $F$ de $U,V$ se cumple $0\le F(u,v)-uv\le D$, por la comparación monótona de indicadores al promediar en los auxiliares. El supremo es $D$ porque los umbrales originales se recuperan en $u=F_X(a),v=F_Y(b)$. Se tiene

$$
\tau=4\int F\,dF-1
=4\int(F-uv)\,dF+4\int_{[0,1]^2}(F-uv)\,du\,dv
\ge c_1D^3 .
$$

La primera igualdad compara dos observaciones independientes en ambos órdenes. Para la segunda usamos $\int uv\,dF=\int F\,du\,dv$ por las marginales uniformes. Finalmente $F-uv$ es no negativa y Lipschitz con constante absoluta, por lo que supera $D/2$ en una región de área al menos $c_2D^2$ si $D>0$. Esto prueba (SignosT).

**Resultado.** Supongamos (CU), $2\le p\le3$ y $\xi=(p+1)/(2p)$. Localmente en las pendientes son equivalentes las afirmaciones siguientes.

1. Se tiene (Pr), esto es, $\Delta_b(r)\le C b^p$.

2. Para algún $A<\infty$, para cada diádico $N$ suficientemente grande y cada pendiente del compacto hay un $m\in[N,2N]$ entero y un solo retardo $0<s\le A m^\xi$ con

$$
\boxed{\tau_m(s)\le\delta_* .}           \tag{OrdenT}
$$

3. Con los mismos cuantificadores sobre $N,r,m,s$, para algunos $A,C<\infty$ se tiene $\Gamma_m(s)\le C m^{2/p}$.

4. Para cada $N,r$ como antes hay $m\in[N,2N]$ con

$$
\widehat\Gamma_m(0):=\int_{\mathbb{R}} \Gamma_m(s)\,ds
\le C m^{\xi+2/p}.                 \tag{CeroT}
$$

Aquí $\delta_*>0$ se elige suficientemente pequeño según el compacto original, antes de elegir $A$. Como en las reducciones uniformes de [G], se piden las hipótesis en cada compacto interior, con umbral de $N$ uniforme y constantes que pueden depender del compacto. En el segundo y tercer criterio se puede incluso fijar $s=A m^\xi$ si se permite escoger $A$. En el caso crítico (OrdenT) sólo mide la persistencia del orden en tiempos de separación $A m^{2/3}$. No se especifica ningún tamaño para la diferencia de las dos salidas. En (CeroT) el exponente es $4/3$.

### 6.1. Signo de las covarianzas y frecuencia cero

Dada la entrada, la altura de salida en cada tiempo es creciente al añadir marcas en las $m$ filas, por la recursión de colas [A, (Cola)]. Así las dos sumas $S^{[m]}(0),S^{[m]}(s)$ son condicionalmente asociadas. Lo mismo vale para el par $Y_m(0),Y_m(s)$, pues en las dos familias independientes de relojes las funciones son monótonas en el mismo sentido dentro de cada familia. Se aplica la asociación de Poisson en cada una y se itera la esperanza condicional. Las fórmulas bilaterales pueden aproximarse truncando el pasado en la recursión de máximos y pasando al límite para funciones acotadas. Los momentos de segundo orden permiten después retirar las truncaciones en valores. En particular $\Gamma_m(s),\tau_m(s)\ge0$, usando la simetría de la diferencia de copias condicionales.

Por [G, (TanQ)] y su estimación a tiempos grandes, $\Gamma_m(s)=O(e^{-d|s|})$ para $|s|\ge C_0m$ bajo (Q). En efecto el déficit de varianzas allí es $2(K_m-\Gamma_m(s))$. La transformada temporal $\widehat\Gamma_m(\omega)=\int_{\mathbb{R}}e^{\mathrm{i}\omega s}\Gamma_m(s)\,ds$ es no negativa por ser un espectro de covarianza y toma su máximo en cero. Por estacionariedad y Fubini,

$$
\widehat\Gamma_m(0)=\lim_{T\to\infty}\frac1{2T}
\mathbb{E}\left(\int_0^T Y_m(s)\,ds\right)^2.
$$

Tiene además una descomposición creciente en $m$. En la notación de [G, (FilQ)] ponemos $\mathcal{F}_k=\sigma(N_i:i\le-k)$ con relojes bilaterales, $P_k=\mathbb{E}[\cdot\mid\mathcal{F}_k]-\mathbb{E}[\cdot\mid\mathcal{F}_{k+1}]$ y $B_k=P_k S^{[k+1]}$, incluyendo $k=0$. Entonces

$$
\Gamma_m(s)=\sum_{k=0}^{m-1}\mathbb{E}[B_k(0)B_k(s)],\qquad
\mathbb{E}[B_k(0)B_k(s)]\ge0.                          \tag{FilT}
$$

Se usa la equivalencia de condicionar en $\mathcal{F}_m$ o en $\mathcal{A}_m$ para estas sumas. Las diferencias de proyecciones son ortogonales entre distintos $k$, y $S^{[m]}-S^{[k+1]}$ es medible en $\mathcal{F}_{k+1}$. Para el signo, dado $\mathcal{F}_{k+1}$, se promedian primero las filas posteriores a $-k$. Las dos esperanzas antes de centrar son decrecientes en el reloj de $-k$, por lo que su covarianza condicional es no negativa. Así (CeroT) es también una cota sobre la suma de las densidades espectrales a frecuencia cero de las contribuciones de cada fila, con la convención de transformada anterior.

### 6.2. Separación temporal bajo la cota de presión

Bajo (Pr), para cada $q\ge1$ fijo,

$$
0\le \tau_m(s)+m^{-2/p} \Gamma_m(s)
\le C_q(1+|s|/m^\xi)^{-q}.                 \tag{SepT}
$$

De hecho el mismo decaimiento vale para la esperanza de la distancia de variación total entre la ley condicional conjunta de $S^{[m]}(0),S^{[m]}(s)$ y el producto de sus marginales condicionales, dada $\mathcal{A}_m$.

Para verlo sea $s\ge m^\xi$, $c=v'(r)>0$, $T=A_0(m+s)$ con $A_0$ grande fijo y $a=cs/4$. En cada una de las dos ventanas de tiempo de longitud $T$ que terminan en $0,s$ tomamos la franja de radio $a$ en torno a la característica que llega a la fila cero. En los tiempos comunes las dos franjas son disjuntas. Los extremos de entrada de ambas franjas en sus respectivos tiempos iniciales tienen todas sus filas estrictamente por debajo de $-m$. Por [G, (TubM)], bajo (Pr) la probabilidad de salir de la franja respectiva para algún óptimo hasta la punta se acota por

$$
C_l(1+s/T^\xi)^{-l}\le C'_q(1+s/m^\xi)^{-q},
$$

tomando $l$ suficientemente grande. En efecto para $s=m^\xi u$ con $u\ge1$ se tiene $T\le2A_0 m u$.

Para cada punta se conservan en las últimas $m$ filas sólo los relojes de su propia franja y se reemplazan los restantes por dos familias nuevas independientes, manteniendo la misma entrada. Condicionalmente a la entrada las dos salidas modificadas son independientes y conservan las marginales. Si hay confinamiento en los ambientes original y modificado, la salida de esa punta no cambia. En efecto, cada óptimo cruza desde la fila $-m$ a la siguiente dentro de la franja y desde ahí usa sólo marcas conservadas. La altura en la fila de entrada es común en ese instante. Usando un óptimo en cada dirección se obtiene la igualdad. Esto prueba la cota en variación total tras promediar, y al aplicar el mismo acoplamiento en ambas réplicas se obtiene la cota para $\tau_m$, pues los signos tienen media condicional cero.

Por [G, (PreQ) y prueba de (DosQ)] se tiene $\|Y_m(s)\|_4\le C m^{1/p}$. En efecto el error en (PreQ) es de ese orden en norma cuatro bajo (Pr), y la predicción desde la entrada se cancela en las dos copias. Por Hölder en la excepción del acoplamiento obtenemos (SepT), aumentando $l$ si hace falta. Para $s<m^\xi$ basta la cota de momentos y simetría temporal de la covarianza. En particular se siguen las tres condiciones del resultado, eligiendo $A$ grande en (OrdenT).

### 6.3. Si falla la presión, las diferencias persisten

Supongamos que falla (Pr), con $2<p\le3$. Tomamos la sucesión de [F, (Esc)] con

$$
M=\Delta_b(r)/b^p\to\infty,\quad H=b^{-1},\quad
t=H^p/M,\qquad R=\sqrt{Ht}.
$$

En particular $t^\xi/R=M^{-1/(2p)}\to0$ y $\sqrt R/H\to0$. Afirmamos que existen $m_0\asymp t$ y constantes $d,\lambda>0$ fijas tales que

$$
\boxed{\displaystyle
m\ge m_0,\quad 0\le s\le\lambda R
\quad\Longrightarrow\quad
\Gamma_m(s)\ge d H^2,\qquad \tau_m(s)\ge d.}               \tag{PersT}
$$

Todas las afirmaciones son para índices suficientemente avanzados en la sucesión.

**Dispersión en un instante.** Por [G, (PunQ)] existen $u=\tau t$, $n=cu+O(R)$ y constantes $z,\pi>0$ fijas para las cuales, con $m_0=n+1$,

$$
Z=h_0(u)-h_{-n}(0)+rn-uv(r),\qquad
\mathbb{P}\{Z\ge zH\mid\mathcal{A}_{m_0}\}\ge\pi .
$$

El evento suficiente utiliza únicamente relojes en las últimas $m_0$ filas. Además $\mathbb{E} Z=0$ y $\|Z^-\|_2\le CH$ por la prueba de [G, (NecQ)]. Por Cauchy–Schwarz resulta $\mathbb{P}\{Z<zH/2\}\ge d_0>0$. Con otra copia condicional, la probabilidad de $Z<zH/2,\ \widetilde Z\ge zH$ es al menos $d_0\pi$. Al restar, se cancela la corriente de la fila $-m_0$ y queda $-Y_{m_0}(u)$ más la diferencia de dos gradientes de la fila $-n$ en tiempo cero. Este último término es $o_{\mathbb{P}}(H)$ por la cota uniforme de primera media. Por estacionariedad y [G, (AniQ)] obtenemos, para cierto $d_1>0$,

$$
\inf_{m\ge m_0}\mathbb{P}\{|Y_m(0)|>d_1H\}\ge d_1 .
$$

**Variación en tiempos cortos.** Para $0<\lambda\le1$ fijo y $\alpha=2/(p+1)$,

$$
\limsup\ \sup_{m\ge1,\ 0\le s\le\lambda R}
H^{-1}\mathbb{E}|Y_m(s)-Y_m(0)|\le C\lambda^\alpha .               \tag{CortT}
$$

En efecto por conservación se cancelan las corrientes de entrada. Basta acotar dos veces $\mathbb{E}|J_0(s)-s v(r)|$ en la ley estacionaria. Por [G, (TrQ)] el error de reemplazo por la suma espacial centrada de longitud $\lfloor cs\rfloor$ es $O(1+\sqrt R)=o(H)$, incluyendo por primera media los tiempos menores que uno. Se usa [G, (IncR)] con fracción temporal $\lambda^{1/\xi}$ para estimar esa suma en primera media, pues $\lfloor cs\rfloor\le\lambda R$ y $1/(p\xi)=\alpha$.

Sea $\psi_H(x)=\max(-1,\min(1,x/H))$. Por dispersión y (CortT), eligiendo $\lambda$ suficientemente pequeña,

$$
\mathbb{E}[\psi_H(Y_m(0))\psi_H(Y_m(s))]\ge d_2>0
\quad(m\ge m_0,\ 0\le s\le\lambda R).         \tag{RecT}
$$

Se compara con el segundo momento del primer factor. Por asociación condicional, la misma cota sirve sustituyendo ambos recortes por $Y_m/H$, ya que $x/H-\psi_H(x)$ es creciente e impar. Así se obtiene la primera parte de (PersT).

**Del recorte al signo.** Aplicamos (SignosT) a $S^{[m]}(0),S^{[m]}(s)$ dada la entrada, con $f=g=\psi_H$. Por (RecT) se obtiene $d_2\le C\tau_m(s)^{1/3}$, que prueba la segunda parte de (PersT).

**Conclusión.** Tomamos el primer diádico $N\ge m_0$. Para $N\le m\le2N$ se tiene $A m^\xi=o(R)$ y $m^{2/p}=o(H^2)$ para cada $A$ fijo. Así (PersT) contradice los criterios segundo y tercero, con $\delta_*<d$. Para el cuarto usamos $\Gamma_m\ge0$ y por tanto $\widehat\Gamma_m(0)\ge 2d\lambda R H^2$, que también contradice (CeroT). El caso $p=2$ sólo requiere el sentido directo, pues la presión cuadrática ya vale. Esto concluye la prueba.

### 6.4. El criterio de los signos también es puntual

En una sola pendiente con (QF), $2<p\le3$, se mantienen las equivalencias de esta sección sustituyendo (Pr) por (PF). Aquí los retardos, los tamaños mínimos y las constantes de los mayorantes pueden adaptarse a la pendiente. El umbral $\delta_*$ se puede fijar común a la clase especificada al principio de (QF). En particular, bajo contacto cuadrático en la dirección elegida, para (BE) basta demostrar (OrdenT) allí mismo con $p=3$.

En el sentido directo (SepT) usa [G, (TubM)] y la comparación de las sumas con la corriente a escala $m^{1/p}$, ambas disponibles con (PF). Para la norma cuatro se puede usar la prueba de (LocMs), en la que sólo se exige la presión local con resto en la pendiente elegida.

En sentido inverso repetimos la selección de (CajaFut) para una sucesión de pendientes en las que falla (PF) y vale (OrdenT) con niveles $\delta_j\downarrow0$, o en las que se cumple uno de los otros dos criterios. Llamamos $M=\Delta_b(r)/b^p$ al parámetro de esa selección, reservando $m$ para longitudes del tándem. Bajamos suficientemente el corte en cada pendiente para que, además de $M\to\infty$ y $t/N_j\to\infty$, se tenga

$$
A_j t^\xi/R\to0,\qquad
C_j t^{2/p}/H^2\to0,\qquad
C_j t^{\xi+2/p}/(R H^2)\to0 .
$$

Aquí $N_j$ es el umbral de las coronas y se incluyen sólo las constantes de los criterios que correspondan. Esto es posible por las potencias negativas de $M$ en los tres cocientes.

Para obtener (SilFut), fijemos $u>0$ y tomemos el primer diádico $N\ge2ut$ y una longitud admisible $m\in[N,2N]$. Afirmamos que $Y_m(0)/H\to0$ en probabilidad. En caso contrario tenemos la dispersión de la prueba de (PersT) en esa longitud sobre una subsucesión. La cota (CortT) sigue válida en esta selección por [G, (IncSolo)] en vez de (IncR), pues su prueba por el puente central sólo utiliza (MinSolo) antes de aplicar ningún supuesto de ajuste. El error de (TrQ) es despreciable. Si fuera necesario, se baja el corte individual en la selección para absorber su constante con la ganancia $\sqrt R/H\le M^{-1/4}$. Por tanto (RecT) y la prueba con las cópulas dan (PersT) en la longitud elegida, con $d,\lambda>0$ dependientes de la subsucesión. Esto contradice cada una de las tres hipótesis porque el retardo elegido es $o(R)$, $\delta_j\to0$ y los dos mayorantes normalizados tienden a cero. Queda probada la afirmación.

Se aplica ahora [G, (FutQ)] a tiempo $ut$ y [G, (AniQ)], pues la longitud $m_+$ allí utilizada no supera $m$. El error exponencial tiende a cero, reduciendo de antemano el corte según las constantes individuales de (FutQ) si hace falta. Se obtiene $d_{ut}(\eta H)\to0$ para cada $u,\eta>0$, que es (SilFut). La contradicción es ya la demostrada a partir de esa fórmula.

## 7. La distancia entre dos destinos en los mismos relojes

Mantenemos (QF) en una sola pendiente. Sean $a_x(T)$ el menor origen óptimo en el corte inicial para el destino $x$, con arranque estacionario, y

$$
e_T(n)=\mathbb{P}\{a_0(T)=a_n(T)\},\qquad
\Theta_T(n)=\mathbb{E}[\operatorname{sgn}D_0(T)\operatorname{sgn}D_n(T)] .
$$

Para $e_T$ ambos destinos se leen en un mismo ambiente. Para $\Theta_T$ se comparan dos futuros independientes desde el mismo perfil, conservando en cada uno los mismos relojes al cambiar de destino.

**Criterio de separación.** Para $2<p\le3$ existe $\delta_{\mathrm{geo}}>0$ tal que (PF) equivale a la siguiente condición. Existen $A<\infty$ y $B_0>1$ tales que para cada diádico $N$ grande se pueden elegir $T\in[N,B_0N]$ y $1\le n\le A T^\xi$ con

$$
\boxed{e_T(n)\le\delta_{\mathrm{geo}}.}         \tag{SepF}
$$

Se puede usar $\Theta_T(n)$ en lugar de $e_T(n)$, ajustando la constante de error. En el sentido directo se obtiene incluso para todo $q$ fijo y $T\ge1$

$$
0\le\Theta_T(n)\le8e_T(n)
\le C_q(1+|n|/T^\xi)^{-q},\qquad n\ne0 .      \tag{ArbF}
$$

**Demostración.** Dados los gradientes iniciales, las corrientes en ambos destinos son funciones crecientes de los relojes. Si sus orígenes mínimos difieren, los dos óptimos con esos orígenes no pueden compartir una marca. Si la compartieran, ambos pasarían por el mismo vértice inmediatamente posterior a la actualización. Los dos prefijos hasta allí tienen el valor óptimo en ese vértice, incluyendo sus alturas iniciales. Al intercambiarlos se produce un origen más pequeño para uno de los destinos, contradicción incluso en un empate. Así la ocurrencia conjunta de dos excedencias, salvo la coincidencia de orígenes, tiene dos certificados disjuntos. Por asociación y por la desigualdad de ocurrencia disjunta usada en (DosDis),

$$
\begin{aligned}
0&\le\operatorname{Cov}\big(\mathbf{1}_{\{J_0(T)>x\}},
\mathbf{1}_{\{J_n(T)>y\}}\mid\eta(0)\big)\\
&\le \mathbb{P}\{a_0(T)=a_n(T)\mid\eta(0)\}.
\end{aligned}
$$

Se puede restringir primero a un número finito de filas y luego ampliarlo. El cono de posibles orígenes es finito casi seguramente. La cota superior de (SignosT) da el primer mayorante de (ArbF). La última desigualdad bajo (PF) resulta de (OriM), pues la coincidencia exige una desviación de al menos $|n|/2$ en algún extremo. Esto da la necesidad.

Para la suficiencia supongamos que hay contraejemplos con $\Theta_T(n)\le\delta_j\downarrow0$ en las coronas, con parámetros $A_j,B_{0,j}$. Tomemos los récords de la prueba de (UnFut) tan profundos que $A_j B_{0,j}^\xi t^\xi/R\to0$, lo que es posible porque $R/t^\xi=m^{1/(2p)}$. Para cada $s>0$ fijo tomamos el primer diádico mayor o igual que $st$ y la pareja $T,n$ de la condición. Se tiene $T\ge st$ y $n=o(R)$, sin que $T/t$ deba estar acotado. Como las dos copias tienen el mismo perfil inicial,

$$
\mathbb{E}|D_n(T)-D_0(T)|/H\longrightarrow0
$$

por estacionariedad de los perfiles finales y [G, (IncSolo)], que se aplica antes de cualquier hipótesis de ajuste. Se acota cada incremento centrado en una copia a distancia $\le hR$ por $C h^\alpha$ en el límite superior y después se hace $h\downarrow0$.

Tomemos $\psi(x)=\max(-1,\min(1,x))$. Por (SignosT) condicional y la última estimación,

$$
\mathbb{E}\psi(D_0(T)/H)^2
\le o(1)+\mathbb{E}[\psi(D_0(T)/H)\psi(D_n(T)/H)]
\le o(1)+C\delta_j^{1/3}.
$$

En particular $d_T(\eta H)\to0$ para cada $\eta>0$. Por (AnFut) obtenemos (SilFut), contradicción. La suficiencia de la condición en $e_T$ sigue de $\Theta_T\le8e_T$.

**Una formulación por cuencas.** Sea $\mathcal{C}_i(T)=\{x:a_x(T)=i\}$. Es un intervalo por planaridad y $\mathbb{E}|\mathcal{C}_0(T)|=1$ por traslación y conteo de orígenes. Para $n\ge0$,

$$
e_T(n)=\mathbb{E}\big[(|\mathcal{C}_0(T)|-n)^+\big],\qquad
\sum_{n\in\mathbb{Z}}e_T(n)=\mathbb{E}|\mathcal{C}_0(T)|^2 .
$$

Basta sumar en el origen y trasladar cada término al origen cero. Así se puede usar el extremo superior $n=\lceil A T^\xi\rceil$ en (SepF). También es equivalente a (PF) pedir $\mathbb{E}|\mathcal{C}_0(T)|^2\le C T^\xi$ en un tiempo por corona, por (ArbF) en un sentido y por la desigualdad de Markov con el sesgo por tamaño en el otro. Aquí se eleva al cuadrado la longitud observada. En (MsC) se promedia primero sobre los futuros, lo que produce una escala distinta.

## 8. La masa total de una marca y las cuencas de los óptimos

Partimos de un equilibrio $\mu_r$ de densidad determinista $r$, con segundo momento finito. Se inserta una marca en la fila cero justo antes de iniciar los relojes. Para el mismo perfil y los mismos relojes futuros, escribamos

$$
d_x(s)=h_x^+(s)-h_x(s),\qquad
r_x(s,\eta)=\mathbb{E}[d_x(s)\mid\eta(0)=\eta],\qquad
M_s(\eta)=\sum_x r_x(s,\eta).
$$

Aquí el superíndice $+$ distingue la versión con marca adicional. Por [A, (Masa)] se tiene $\mathbb{E}_{\mu_r}M_s=v(r)$. El observable que interesa es el segundo momento de $M_s$, con el promedio sobre los relojes hecho antes de elevar al cuadrado.

**Criterio de la masa.** Bajo (CU), para $2\le p\le3$, localmente uniformemente en las pendientes,

$$
\boxed{\displaystyle
\Delta_b(r)=O(b^p)\quad\Longleftrightarrow\quad
A(T):=\int_0^T\mathbb{E}_{\mu_r} M_s^2\,ds\le C T^{(p+5)/(2p)}
\qquad(T\ge1).}                           \tag{MsC}
$$

En particular el objetivo cúbico corresponde a $A(T)\le CT^{4/3}$. En términos de dos futuros independientes que comparten la entrada, el integrando es la media del producto de las masas totales que genera la misma marca en ambos futuros. Los sitios afectados en una y otra réplica pueden estar en lugares distintos.

### 8.1. Covarianzas condicionales y frecuencia cero

Denotemos por $J_x(T)$ el aumento de la altura de $x$ en $[0,T]$. Por la representación cronológica de [A, (Est)], tomando sólo los relojes posteriores a cero, se tiene

$$
\begin{aligned}
C_T(n)&=\mathbb{E}\operatorname{Cov}(J_0(T),J_n(T)\mid\eta(0))\\
&=\int_0^T\mathbb{E}_{\mu_r}\sum_x r_x(s,\eta)r_{x+n}(s,\eta)\,ds\ge0,\\
C_T(0)&=\mathcal{V}(T),\qquad
\sum_{n\in\mathbb{Z}}C_T(n)=A(T).
\end{aligned}                                                    \tag{CovMs}
$$

En efecto la contribución de la misma marca a dos observables se calcula con el mismo perfil anterior al salto. Al promediar se usa su ley estacionaria y se traslada la posición de la marca a cero. El intercambio de sumas es válido por positividad y $M_s\le (1+s)f(\eta_0)$ por el cono de Poisson. En particular $A(T)\ge v(r)^2T$. Para $\overline J_N=N^{-1}\sum_{x=1}^N J_x(T)$,

$$
N\,\mathbb{E}\operatorname{Var}(\overline J_N\mid\eta(0))
=\sum_n(1-|n|/N)^+ C_T(n)\uparrow A(T).              \tag{PromMs}
$$

La fórmula identifica la energía en frecuencia espacial cero de la corriente que procede únicamente de los relojes futuros.

Más generalmente, bajo (Q) en $r$, escribimos

$$
B_T=\sqrt{T/\log(e+T)},\qquad R_T=\sqrt{TB_T}.
$$

Si se tiene además [F, (PotE)] con exponente $p$, usaremos en su lugar $B_T=T^{1/p}$, siempre con $R_T=\sqrt{TB_T}$. Para $T\ge1$ y todo $q\ge1$ fijo,

$$
0\le C_T(n)\le C_q B_T^2(1+|n|/R_T)^{-q},\qquad
A(T)\le C R_T B_T^2.                            \tag{LocMs}
$$

Las constantes son uniformes en compactos bajo (CU) y uniformidad de la cota de presión. En efecto sea $Z_x=J_x(T)-\widetilde J_x(T)$ con entrada común y relojes futuros independientes. Entonces $C_T(n)=\mathbb{E}[Z_0 Z_n]/2$. Se tiene $\|Z_x\|_4\le C B_T$ porque en [G, (TrQ)] se cancela el término espacial de la entrada. En el segundo régimen, para ver directamente la versión de (TrQ) en una sola pendiente, se toma el camino desde $x-\lfloor cT\rfloor$ y se aplica [F, (PuC)] para el error negativo. En la falta de acceso se usa la columna vertical y Cauchy–Schwarz. Para el positivo se usan las dos pendientes $r\pm B_T/R_T$ y el momento exponencial a parámetro $1/B_T$ por (PotE). El supremo del ruido inicial penalizado por $(B_T/R_T)|j|$, a distancia $|j|$ del origen nominal, se trata con [F, (EspP)] y las coronas diádicas de la prueba de [G, (TrQ)].

Si $|n|\ge8R_T$, copiamos de forma independiente los relojes de cada réplica fuera de un tubo de radio $|n|/4$ alrededor de la característica del sitio $n$. Los valores resultantes en $n$ conservan la ley, pero aún pueden usar los relojes originales del sitio cero a través del tubo. Para garantizar independencia condicional copiamos también los relojes fuera del tubo análogo para cero, con nuevas copias independientes de todas las anteriores. Como los tubos son disjuntos, el producto de las nuevas diferencias tiene media cero condicionalmente a la entrada. Por [G, (TubM)] con orden arbitrario, antes y después de las sustituciones, la probabilidad de alguna discrepancia es a lo sumo $C_l(R_T/|n|)^l$. Se conserva el óptimo en ambas direcciones si está confinado en cada ambiente. Hölder con los cuartos momentos demuestra la primera cota de (LocMs). A distancias menores basta Cauchy–Schwarz. La segunda cota resulta por suma. En particular, bajo (Q) sola se obtiene $A(T)\le C T^{7/4}/\log(e+T)^{5/4}$, y con la mejora de [G, (PolP)] se baja el exponente $7/4$ en las pendientes con desarrollo cuadrático positivo.

### 8.2. Por qué basta el segundo momento de la masa

El sentido directo de (MsC) se sigue de (LocMs). Para el recíproco, si falla la cota de presión, usamos los récords de [F, (Esc)] con $m=\Delta_b(r)/b^p\to\infty$, $H=1/b$, $t=H^p/m$, $R=\sqrt{Ht}$. Por [G, (PunQ)] hay constantes fijas $\tau,z,\pi>0$, $T=\tau t$ y un entero $n=cT+O(R)$ tales que

$$
\mathbb{P}\{H_{0,T}(-n,0)+rn-Tv(r)\ge zH\}\ge\pi .
$$

Dada la entrada, la probabilidad de que $Y=h_0(T)-h_{-n}(0)+rn-Tv(r)$ supere o iguale $zH$ es al menos $\pi$. Además $\mathbb{E} Y=0$, $\|Y^-\|_2\le C H$ como en [G, (NecQ)]. Por tanto $\mathbb{P}(Y<zH/2)\ge d>0$, y tomando la réplica condicional de $Y$ se deduce

$$
\mathbb{P}\{|Z_0|>zH/2\}\ge d\pi .
$$

En cambio, para $N=\lfloor\delta R\rfloor$ con $0<\delta<1$ fijo y $\overline Z_N=N^{-1}\sum_{x=1}^N Z_x$, la hipótesis de (MsC) y (PromMs) dan

$$
\mathbb{E}|\overline Z_N|^2/H^2
\le \frac{2A(T)}{N H^2}
\le C_\delta\,m^{-5/(2p)}\to0 .
$$

Como los perfiles de entrada coinciden, $Z_x-Z_0$ es la diferencia, salvo signo, de las sumas de $x$ gradientes en los dos perfiles finales. Éstos tienen ley de equilibrio, aunque sean dependientes. Por [G, (IncR)] con $\lambda=\delta^{2p/(p+1)}$,

$$
\limsup \mathbb{E}|Z_0-\overline Z_N|/H\le C\delta^{2/(p+1)}.
$$

El límite en el récord precede al límite $\delta\downarrow0$. Se contradice así la probabilidad inferior. Esto prueba (MsC).

En particular la misma prueba, usando separadamente la probabilidad inferior y la aproximación en primera media, da en todo récord, sin suponer la cota sobre $A$,

$$
A(\tau t)\ge c_1 R H^2.                        \tag{GrandMs}
$$

Es suficiente en (MsC) pedir el mayorante de $A(T)$ en una sucesión de tiempos de razón acotada y umbral uniforme, por monotonía.

**Versión en una sola pendiente.** En el marco de (QF), para $2<p\le3$, hay también equivalencia puntual

$$
\boxed{\text{(PF)}\quad\Longleftrightarrow\quad
A(T)\le C T^{(p+5)/(2p)},\quad T\ge1 .}        \tag{MsP}
$$

La implicación directa es (LocMs). Para la inversa, en la selección de (CajaFut) y a $T=st$ para cada $s>0$ fijo, basta repetir la prueba con $\overline Z_N$ y $N=\lfloor\delta R\rfloor$, invocando [G, (IncSolo)] para el error espacial. Se obtiene

$$
\limsup\mathbb{E}|Z_0|/H\le C\delta^\alpha,\qquad
\alpha=2/(p+1) .
$$

Al dejar $\delta$ bajar a cero se verifica exactamente (SilFut). La contradicción desarrollada a partir de esa fórmula no requiere nada más de los cuantiles. En particular, en cualquier sucesión de tales récords existe un entero $s\ge1$ tal que $\liminf A(st)/(RH^2)>0$. Si no lo hubiera, la monotonía de $A$ permitiría elegir una subsucesión con $A(st)=o(RH^2)$ para todos los $s>0$ fijos y llegar otra vez a (SilFut).

### 8.3. Geometría de las cuencas y una comparación por inserción

Elegimos como origen canónico de un destino su menor origen óptimo. Sea $\mathcal{C}_i(s)$ el conjunto de sitios finales cuyo origen canónico es $i$ tras duración $s$, y

$$
B_s(\eta)=\mathbb{E}[|\mathcal{C}_0(s)|\mid\eta(0)=\eta].
$$

En esta subsección $B_s(\eta)$ siempre se refiere a la cuenca, con la entrada escrita explícitamente. Por planaridad $\mathcal{C}_i(s)$ es un intervalo, posiblemente vacío. Por traslación y unicidad de la elección, $\mathbb{E}_{\mu_r} B_s(\eta)=1$.

Para precisar la geometría de la otra variable, sea $F=f(\eta_0)$ y, para $1\le a\le F$, sea $I_a(s)=\{x:d_x(s)\ge a\}$. Estos conjuntos son intervalos enteros anidados y

$$
\mathcal{C}_0(s)\subset I_F(s)\subset\cdots\subset I_1(s)
\subset\mathcal{C}_0^+(s),\qquad
M_s(\eta)=\sum_{a=1}^F\mathbb{E}[|I_a(s)|\mid\eta].                    \tag{NivMs}
$$

En efecto el máximo que usa el origen cero sube exactamente en $F$ unidades, mientras todos los otros candidatos conservan su valor. Para $I_a$ basta sumar $F-a+1$ al candidato de cero y pedir que sea estrictamente mejor que todos los demás, por integridad de las alturas. Los destinos con un mismo origen estrictamente óptimo forman un intervalo por intercambio de caminos. Se puede verificar también en la evolución. En una marca de la fila $x$ la nueva diferencia se encuentra entre las dos diferencias anteriores en $x-1$ y $x$. Para cada nivel, sólo las dos fronteras de su intervalo pueden cambiar y cada una avanza a la derecha hasta su eventual aniquilación.

La comparación con cuencas del perfil sin modificar admite el siguiente costo. Bajo (Q), para todo $a_0>0$ fijo y $s\ge3$,

$$
\boxed{\displaystyle
\mathbb{E} B_s(\eta)^2\ \le\ \mathbb{E} M_s^2\
\le C_{a_0}\log(e+s)^2
\mathbb{E} B_s(\eta)^2+C_{a_0}s^{-a_0}.}  \tag{CuencaMs}
$$

Las esperanzas exteriores usan la ley de equilibrio. La comparación vale para el menor y para el mayor origen óptimo.

**Prueba.** Por (NivMs) la primera cota es inmediata. Para la segunda fijemos $1\le u\le2$. En el sistema modificado todo destino que paga una diferencia positiva debe usar, en el corte $u$, algún sitio de diferencia positiva, cualquiera sea la elección óptima en dicho corte. Si un óptimo pasase por un sitio de diferencia cero, el sistema original alcanzaría el mismo valor. Desde la fila cero el conjunto de sitios accesibles en tiempo $u$ está contenido en $[0,P_u]$, donde $P_u$ es el desplazamiento de la trayectoria que avanza en la primera ocasión posible y tiene ley Poisson de media $u$. Sólo consulta relojes de filas estrictamente positivas. Con $\eta^+(u)$ el perfil modificado y $\sigma_i$ la traslación que coloca la fila $i$ en cero, resulta por la propiedad de Markov

$$
M_s(\eta)\le F\int_1^2\mathbb{E}\!\left[
\sum_{i=0}^{P_u} B_{s-u}(\sigma_i\eta^+(u))
\ \middle|\ \eta(0)=\eta\right]du .
$$

Usamos aquí la elección del menor origen óptimo. Para toda entrada determinista,

$$
|B_s(\eta)-B_{s-u}(\eta)|\le 2u .
$$

En efecto coloreamos cada sitio por su menor origen óptimo. Al sonar una fila adopta el color de la fila anterior o conserva el propio según gane la altura vecina o la propia, adoptando el menor color en caso de empate. El segmento de color cero sólo puede variar de longitud en una unidad en una marca de una de sus dos fronteras, de tasa total a lo sumo dos. Un segmento vacío no reaparece. La afirmación se sigue por compensación. Para otras reglas covariantes la comparación inferior es inmediata. El argumento superior que sigue usa el menor origen, y también funciona con el mayor origen.

Para eliminar el sesgo de inserción ponemos $L_u=1+N_0(0,u]$ con $N_0$ el reloj original. Por Cauchy–Schwarz en $u$, los relojes y la suma, usando $\int_1^2 \mathbb{E}\sum_{i=0}^{P_u} 2^i L_u^2\,du\le C$ independiente de la entrada, se obtiene

$$
\left(\frac{M_s(\eta)}{F}\right)^2
\le C\sum_{i\ge0}2^{-i}\int_1^2
\mathbb{E}\!\left[\frac{B_s(\sigma_i\eta^+(u))^2+1}{L_u^2}
\ \middle|\ \eta(0)=\eta\right]du .
$$

En la esperanza exterior usamos estacionariedad, observando el perfil al corte en tiempo cero y realizando la inserción en $-u$. Por Mecke, la integral del término de la derecha para cada $i$ es

$$
\mathbb{E}\left[(B_s(\sigma_i\eta(0))^2+1)
\sum_{z\in N_0\cap[-2,-1]}
\frac{1}{N_0[z,0]^2}\right]
\le C'\mathbb{E} B_s(\eta)^2.
$$

La suma es acotada porque $N_0[z,0]$ toma valores enteros positivos distintos y $\mathbb{E} B_s(\eta)^2\ge1$. Se obtiene así una comparación sin pérdida para la masa dividida por el tamaño del salto,

$$
\mathbb{E} B_s(\eta)^2\le
\mathbb{E}[(M_s/F)^2]\le C''\mathbb{E} B_s(\eta)^2.             \tag{UnitMs}
$$

Finalmente $M_s\le (1+s)F$ y $F$ tiene cola exponencial por [F, (EspD)]. Separamos en $F\le C_{a_0}'\log(e+s)$ y su complemento. Esto prueba (CuencaMs).

En consecuencia bajo (CU) una cota $C T^{4/3}$ para la integral del segundo momento de $B_s(\eta)$ implicaría la cota de presión de todo orden $p<3$ y la misma cota con el divisor adicional $\log(e+T)^2$ sería suficiente para el exponente tres. En esta última formulación la suma de los dos destinos corre por separado en cada réplica. El segundo momento de $B_s(\eta)$ admite también la expresión

$$
\mathbb{E} B_s(\eta)^2
=\sum_{n\in\mathbb{Z}}\mathbb{P}\{a_0(s)=\widetilde a_n(s)\},
$$

con $a_x(s)$ el menor origen óptimo del destino $x$ y las dos realizaciones con entrada común. En efecto se expande el producto de las dos longitudes y se traslada el primer destino al origen.

## 9. Transferencia entre el espectro espacial y el temporal

Bajo las hipótesis de (AcF) y (SepT), tomemos $m=\lfloor cT\rfloor$, $B=T^{1/p}$, $R=T^\xi$, $\xi=(p+1)/(2p)$ y $\nu=(1-\xi)/p$. Escribimos $\widehat C_T(\theta)=\sum_{x\in\mathbb{Z}}C_T(x)e^{\mathrm{i}\theta x}$ con $C_T$ de (CovMs), y usamos $\widehat\Gamma_m$ de (CeroT). Introducimos las densidades en las unidades comunes

$$
F_T(u)=\frac{\widehat C_T(u/R)}{RB^2},\qquad
G_T(u)=\frac{c\,\widehat\Gamma_m(cu/R)}{RB^2}.
$$

La primera se considera en un período, la segunda en la recta. Para cada $k\ge0$ entero y cada $\epsilon>0$,

$$
\boxed{\sup_{|u|\le\pi R}
|F_T^{(k)}(u)-G_T^{(k)}(u)|\le C_{k,\epsilon}T^{-\nu+\epsilon}.}
\tag{EspF}
$$

En particular se transfieren las dos masas a frecuencia cero con el factor exacto $c$,

$$
A(T)=c\,\widehat\Gamma_{\lfloor cT\rfloor}(0)
+O_\epsilon(RB^2 T^{-\nu+\epsilon}).
$$

Para $p=3$ el error aquí es $O_\epsilon(T^{11/9+\epsilon})$ ante una escala de $T^{4/3}$. La comparación es aditiva y no presupone que los dos términos principales tengan ese orden.

**Demostración.** Denotamos $Z_x=D_x(T)=J_x(T)-J'_x(T)$ y usamos $Y_m$ de (OrdenT). Por (AcF), Cauchy–Schwarz y las normas $O(B)$ de las diferencias en ambas réplicas,

$$
\sup_{|x|\le RT^\delta}|C_T(x)-\Gamma_m(x/c)|
\le C_{\epsilon',\delta} B T^{(\xi+\delta)/p+\epsilon'}
\quad(0<\delta<1-\xi).
$$

La covarianza es par. El cambio de $\Gamma_m$ cuando se mueve su argumento una distancia acotada es $O(B)$ por Cauchy–Schwarz, pues cambian las dos sumas por diferencias de incrementos de corriente de duración acotada, de segunda norma uniforme por estacionariedad y compensación. También $|C_T(x+1)-C_T(x)|\le C B$, usando que el perfil inicial se cancela en $Z_{x+1}-Z_x$ y que los gradientes finales tienen segundos momentos acotados.

Para expresar $G_T^{(k)}$ integramos en $v=cs$ sobre los intervalos $[x-1/2,x+1/2]$. En cada uno sustituimos $(\mathrm{i} v/R)^k\Gamma_m(v/c)$ por $(\mathrm{i} x/R)^k C_T(x)$ conservando la fase $e^{\mathrm{i}uv/R}$. Para $|x|\le RT^\delta$ el error total tras dividir por $RB^2$ es a lo sumo

$$
C T^{(k+1)\delta}
\left(T^{-\nu+\delta/p+\epsilon'}+ B^{-1}+R^{-1}\right).
$$

Fuera de esa caja (LocMs) y (SepT) dan un error inferior a cualquier potencia negativa fija, aumentando el orden usado en las cotas. La integral de la fase introduce el factor $\operatorname{sinc}(u/(2R))$, donde $\operatorname{sinc}(z)=\sin(z)/z$ con valor uno en cero. Para retirarlo observamos que por suma por partes,

$$
|1-e^{\mathrm{i}u/R}|\, |F_T^{(k)}(u)|
\le C T^{(k+1)\delta}(B^{-1}+R^{-1})+O(T^{-2}).
$$

En efecto se suman los módulos de las diferencias de los coeficientes ponderados en la caja, usando la cota anterior para $C_T(x+1)-C_T(x)$ y las mismas colas para el resto. Como $|1-\operatorname{sinc}(u/(2R))|\le C |1-e^{\mathrm{i}u/R}|$ en el período indicado, al elegir $\delta,\epsilon'$ pequeños obtenemos (EspF).

**Comparación en variación total.** Usando la realización conjunta de los dos campos en (AcF), se tiene incluso

$$
\int_{\mathbb{R}}
|\mathbf{1}_{\{|u|\le\pi R\}} F_T(u)-G_T(u)|\,du
\le C_\epsilon T^{-\nu+\epsilon}.           \tag{VarEspF}
$$

Tomemos un uniforme $U$ en $[0,1)$ independiente y los procesos de parámetro real

$$
X(v)=Z_{\lfloor v+U\rfloor}/\sqrt2,\qquad
Y(v)=-Y_m(T-v/c)/\sqrt2 .
$$

Ambos son marginalmente estacionarios. La covarianza de $X$ es la interpolación lineal de $C_T$ y la de $Y$ es $\Gamma_m(v/c)$. Por tanto sus transformadas son, respectivamente, $\operatorname{sinc}^2(\theta/2)\widehat C_T(\theta)$ y $c\,\widehat\Gamma_m(c\theta)$. Tomando $L=RT^\delta/4$, por (AcF) y la cota de incrementos en una unidad,

$$
\sup_{0\le v\le 2L}\|X(v)-Y(v)\|_2
\le C_{\epsilon',\delta} T^{(\xi+\delta)/p+\epsilon'} .
$$

Para $l=L,2L$ y $D=X,Y$ escribimos

$$
P_l(D,\theta)=l^{-1}
\mathbb{E}\left|\int_0^l e^{\mathrm{i}\theta v}D(v)\,dv\right|^2.
$$

La desigualdad de Cauchy–Schwarz para la diferencia de cuadrados y Plancherel implican

$$
\int_{\mathbb{R}}|P_l(X,\theta)-P_l(Y,\theta)|\,d\theta
\le C_{\epsilon',\delta} B T^{(\xi+\delta)/p+\epsilon'} .
$$

Por Fubini, $P_l$ es la transformada de la covarianza multiplicada por $(1-|v|/l)^+$. Así $2P_{2L}-P_L$ conserva los retardos hasta $L$ sin cambio. Por (LocMs) y (SepT) el costo de reemplazar esa combinación por la transformada completa en norma uniforme es $O(T^{-2})$, aumentando el orden de los momentos según $\delta$. Integramos este último error sólo en $[-\pi,\pi]$.

Dentro de ese período se retira el factor $\operatorname{sinc}^2(\theta/2)$ con costo $O(1)$ en primera norma, pues $1-\operatorname{sinc}^2(\theta/2)\le C|1-e^{\mathrm{i}\theta}|^2$, el espectro es no negativo y la varianza de $Z_1-Z_0$ es acotada. La integral de $c\,\widehat\Gamma_m(c\theta)$ en $|\theta|>\pi$ también es $O(1)$. En efecto se integra la varianza de $Y(v)-Y(0)$ sobre $0\le v\le1$, que está uniformemente acotada. En el espectro aparece el factor $2(1-\sin(\theta)/\theta)$, separado de cero en dicha región. La identificación de la medida espectral se justifica por continuidad en segunda media e integrabilidad de las covarianzas. Tras poner $u=R\theta$ y dividir el error en la variable $\theta$ por $B^2$ resulta (VarEspF), eligiendo $\delta,\epsilon'$ suficientemente pequeños.

## 10. Una misma medida para los dos experimentos con réplicas

En esta sección $a_i(s)$ será una densidad de varianza. Al terminar volveremos a reservar esa letra para el origen de un óptimo. Utilizamos (Q) en la pendiente elegida, la realización bilateral del equilibrio de [A] y los momentos de [F]. El resultado parte de dos maneras de revelar los mismos relojes. Aparecen dos medidas en el plano fila–tiempo. Se pueden acoplar de modo que la fila de la primera sea siempre menor o igual a la fila de la segunda y que los tiempos estén ordenados en el sentido inverso. Esto permite controlar sólo un lado de la característica en cada experimento.

### 10.1. Una marca, dos informaciones

Sea $d_i(s)$ el aumento en la altura de la fila $i$ a tiempo $s$ debido a insertar una marca en la fila cero a tiempo cero. Usamos el mismo perfil inicial y los mismos relojes posteriores en los dos sistemas, con y sin inserción. Sean

$$
\begin{aligned}
\mathcal{D}&=\sigma\big(J_{-1}(a,b],\ -\infty<a<b<\infty;\
N_0\big|_{(-\infty,0)}\big),\\
r_i^{\mathrm{f}}(s)&=\mathbb{E}[d_i(s)\mid\mathcal{D}],\qquad
r_i^{\mathrm{t}}(s)=\mathbb{E}[d_i(s)\mid\eta(0-)],\\
a_i(s)&=\mathbb{E}[r_i^{\mathrm{f}}(s)^2],\qquad b_i(s)=\mathbb{E}[r_i^{\mathrm{t}}(s)^2].
\end{aligned}
$$

Los índices son $i\ge0$, $s>0$. Por (Cola) de [A] la información $\mathcal{D}$ da todo el pasado de la fila cero y fija la trayectoria completa de su entrada. Condicionar además en todos los relojes de las filas estrictamente negativas no cambia $r_i^{\mathrm{f}}$. La respuesta $r_i^{\mathrm{t}}$ coincide con $r_i(s,\eta)$ de (CovMs).

Hay una medida positiva $\Lambda$ en las cuádruplas $(i,s,j,u)$ tal que

$$
\boxed{\begin{aligned}
\Lambda(di,ds,\text{todo})&=a_i(s)\,ds,\qquad
\Lambda(\text{todo},dj,du)=b_j(u)\,du,\\
\Lambda\{i>j\ \text{o}\ s<u\}&=0,\\
\Lambda\{i<m\}&=K_m,\qquad
\Lambda\{u<T\}=\mathcal{V}(T).
\end{aligned}}                                                   \tag{TransF}
$$

En las variables discretas se sobreentiende la medida de conteo. Se tiene además, con $U_m(T)$ de [G, (FutQ)],

$$
U_m(T)\le \Lambda\{i<m,\ u<T\}\le\min(K_m,\mathcal{V}(T)).
\tag{RectF}
$$

En particular se identifica la diferencia de dos varianzas condicionales sucesivas con un solo reloj,

$$
K_{i+1}-K_i=\int_0^\infty a_i(s)\,ds,\qquad K_0=0.
$$

**Interpretación por intervalos de vida.** Pongamos $F=f(\eta_0(0-))$ y $m_2=\mathbb{E} F^2$. Para cada nivel entero $1\le q\le F$ el conjunto

$$
I_i(q)=\{s\ge0:d_i(s)\ge q\}
$$

es un intervalo, posiblemente vacío. En efecto, en una actualización la nueva diferencia está entre las dos diferencias anteriores de las filas $i-1,i$. En la fila cero la diferencia comienza en $F$ y no aumenta. Inductivamente, si en la fila anterior el indicador de superar el nivel se enciende durante un único intervalo, en la fila siguiente el indicador sólo puede encenderse durante ese intervalo y sólo puede apagarse después de él. Así se obtiene el aserto. Los tiempos de encendido y apagado son no decrecientes en $i$ hasta la extinción del nivel.

En el experimento por filas sorteamos $\mathcal{D}$ con densidad $F^2/m_2$ respecto de su ley ordinaria, y dadas esas variables tomamos dos copias independientes de los relojes necesarios restantes. En cada copia elegimos de manera independiente un nivel uniforme en $\{1,\ldots,F\}$. Llamamos $I_i,I'_i$ a los intervalos resultantes. Para el experimento temporal hacemos exactamente lo mismo compartiendo en cambio el perfil inicial con la misma ponderación y sorteando dos futuros independientes. Escribiendo $\mathbb{E}_{\mathrm{f}}^*$ y $\mathbb{E}_{\mathrm{t}}^*$ para estas dos esperanzas, resulta

$$
\boxed{\begin{aligned}
K_m&=m_2\,\mathbb{E}_{\mathrm{f}}^*\sum_{i<m}|I_i\cap I'_i|,\\
\mathcal{V}(T)&=m_2\,\mathbb{E}_{\mathrm{t}}^*\sum_{j\ge0}
|I_j\cap I'_j\cap[0,T]|.
\end{aligned}}                                                   \tag{VidaF}
$$

En efecto $F$ es conocido en cada condicionamiento y la probabilidad condicional de cubrir $s$ es la respuesta correspondiente dividida por $F$. Las longitudes se miden en tiempo continuo.

### 10.2. Descomposición ortogonal sobre los relojes

Incluimos la construcción para precisar qué se acopla en (TransF). Miramos desde la punta espacio-temporal $(0,0)$ y etiquetamos cada marca pasada por $x=(i,s)$ si ocurrió en la fila $-i$ a tiempo $-s$. El dominio $E=\mathbb{Z}_{\ge0}\times(0,\infty)$ tiene medida $\nu$ de conteo por Lebesgue y $N$ es el proceso de Poisson de todos estos relojes. La unilateralidad y la construcción a partir del pasado de [A] permiten trabajar sólo con $N$. Concretamente se puede tomar la esperanza condicional de cada gradiente en los relojes desde $-L$ hasta el instante observado. Por independencia del perfil en $-L$ y unilateralidad, sólo intervienen filas iguales o anteriores a la observada. Al hacer $L\to\infty$ se recupera el gradiente.

Usamos la medida $\sigma$ sobre conjuntos finitos $\zeta\subset E$ que en cardinal $n$ es la imagen de $\nu^{\otimes n}/n!$ al olvidar el orden, incluyendo masa uno en el vacío. Cada variable $Y\in L^2(N)$ tiene una representación isométrica por un núcleo $k_Y(\zeta)$ en $L^2(\sigma)$. Para los fines presentes basta construirla en las exponenciales con $f$ simple, de soporte acotado y $-1<f\le0$,

$$
Z_f=e^{-\int f\,d\nu}\prod_{x\in N}(1+f(x)),\qquad
k_{Z_f}(\zeta)=\prod_{x\in\zeta} f(x).
$$

La identidad $\mathbb{E} Z_f Z_g=\exp\{\int fg\,d\nu\}$ da la isometría. El espacio generado es denso por unicidad de las funciones generatrices de las cuentas en cualquier partición finita de conjuntos acotados y aproximación cilíndrica. Para $B\subseteq E$ medible, la proyección sobre los relojes en $B$ tiene núcleo $k_Y(\zeta)\mathbf{1}_{\{\zeta\subseteq B\}}$, por independencia en las exponenciales y continuidad. En particular $k_Y(\varnothing)=\mathbb{E} Y$.

Para un orden de revelación determinista sin empates en casi todo conjunto finito, sean $x_*(\zeta)$ el último punto, $P_x$ la información de los puntos anteriores a $x$ y $D_xY=Y(N+\delta_x)-Y(N)$. Para toda función positiva medible $l$,

$$
\int_E l(x)\mathbb{E}\big|\mathbb{E}[D_xY\mid P_x]\big|^2\,\nu(dx)
=\int_{\zeta\ne\varnothing} l(x_*(\zeta))
|k_Y(\zeta)|^2\,\sigma(d\zeta).
\tag{UltF}
$$

Primero se verifica por polarización para $Z_f,Z_g$, pues el integrando del producto de las respuestas es $f(x)g(x)\exp\{\int_{y\prec x} f(y)g(y)\,\nu(dy)\}$. Su expansión enumera precisamente los conjuntos de último punto $x$. Para $l=1$ se obtiene continuidad desde $L^2$ al espacio de respuestas en $L^2(\nu\otimes\mathbb{P})$. El límite se identifica con la esperanza condicional indicada ya que sobre todo conjunto acotado $B$ se tiene

$$
\int_B\mathbb{E}|D_xY|\,\nu(dx)\le \mathbb{E}[(N(B)+\nu(B))|Y|]
$$

por Mecke. Basta después truncar $l$. La misma identidad bilineal se obtiene por polarización.

**Un núcleo común.** Para $\zeta\ne\varnothing$ sea $i$ el mínimo índice de fila y $s$ la menor antigüedad entre los puntos en esa fila. Sea $u$ la menor antigüedad de todo el conjunto y $j$ la fila donde se alcanza, única casi siempre. Definimos

$$
k(\zeta)=k_{-S^{[m]}(0)}(\zeta)\qquad(i<m).
$$

La definición es consistente al aumentar $m$ porque la diferencia de sumas sólo usa las filas de índice al menos $m$. Además, para cada $T$ fijo, casi por doquier en $u<T$,

$$
k(\zeta)=k_{J_0(-T,0]}(\zeta).
$$

En efecto por conservación

$$
J_0(-T,0]+S^{[m]}(0)=S^{[m]}(-T)+J_{-m}(-T,0].
$$

El primer sumando a la derecha sólo usa antigüedades mayores o iguales a $T$, el segundo sólo filas de índice al menos $m$. Sus núcleos se anulan ambos en $i<m,u<T$, y podemos tomar la unión sobre $m$.

Tomamos para $\Lambda$ la imagen de $|k|^2\,d\sigma$ fuera del vacío por la aplicación $\zeta\mapsto(i,s,j,u)$. Se cumple $i\le j$, $s\ge u$ por construcción. En las variables del tiempo presente $\mathcal{F}_m$ incluye las filas de índice al menos $m$ y $\mathcal{H}_{-T}$ los relojes hasta $-T$. Los relojes posteriores a cero pueden ignorarse por independencia. Por [G, (FilQ), (FutQ)], $K_m,\mathcal{V}(T)$ son las varianzas residuales medias de $-S^{[m]}(0),J_0(-T,0]$ al proyectar respectivamente sobre esos dos campos. El cálculo de las proyecciones da las dos masas de (TransF) y prueba que $\Lambda$ es $\sigma$-finita. Para $U_m(T)$ se proyecta sobre el campo generado por ambos, con lo cual

$$
U_m(T)=\int_{\zeta\cap([0,m)\times(0,T))\ne\varnothing}
|k(\zeta)|^2\,\sigma(d\zeta).
$$

Esto demuestra (RectF). Que los dos mínimos caigan dentro de sus cotas no exige que los alcance un mismo punto.

Para obtener la primera marginal usamos (UltF) para $-S^{[m]}(0)$, revelando primero los índices de fila mayores y dentro de cada fila las antigüedades mayores. El último punto es $(i,s)$. Para $i<m$ insertar esa marca no cambia la altura de referencia en $-m$. Su efecto en la salida, trasladando la marca al origen, es $d_i(s)$. En la proyección de la respuesta se conocen los relojes de las filas anteriores y el pasado de la fila de inserción. Por [A, (Cola)] los relojes anteriores intervienen sólo mediante la entrada en esa fila. Podemos completar la entrada después de la observación ya que los relojes futuros de las filas anteriores son independientes de toda la información usada. La respuesta proyectada tiene entonces la ley de $r_i^{\mathrm{f}}(s)$. Para la segunda marginal usamos (UltF) para $J_0(-T,0]$ en orden temporal. El último punto es $(j,u)$. Si $u<T$, por la propiedad de Markov y la estacionariedad la respuesta proyectada tiene la ley de $r_j^{\mathrm{t}}(u)$. Queda demostrado (TransF).

**Frecuencia cero de la cola.** En la versión bilineal de (UltF) con orden por filas podemos usar dos puntas separadas por un retardo $w\ge0$, completando el dominio de los relojes hasta $w$. Para la covarianza residual restringimos a $i<m$. Las marcas posteriores a cero tienen respuesta nula en la primera punta y las restantes usan la misma información en ambas respuestas. Resulta

$$
\Gamma_m(w)=\sum_{i<m}\int_0^\infty
\mathbb{E}[r_i^{\mathrm{f}}(s)r_i^{\mathrm{f}}(s+w)]\,ds .
$$

Así por simetría temporal de la covarianza y Tonelli,

$$
\boxed{\displaystyle
\widehat\Gamma_m(0)=\sum_{i<m}\mathbb{E}\left(\int_0^\infty r_i^{\mathrm{f}}(s)\,ds\right)^2
=m_2\,\mathbb{E}_{\mathrm{f}}^*\sum_{i<m}|I_i|\,|I'_i|.}              \tag{AreaF}
$$

En particular (CeroT) equivale a controlar la suma de productos de duraciones. En (VidaF) era necesario que los intervalos se solaparan. En (AreaF) cada duración se mide por separado.

### 10.3. Concentración del transporte

Sea $c=v'(r)$, $T\ge1$, $R_T=\sqrt{TB_T}$, donde bajo (Q) tomamos $B_T=\sqrt{T/\log(e+T)}$. Con (PF) de exponente $p$ podemos tomar $B_T=T^{1/p}$ y $R_T=T^\xi$, $\xi=(p+1)/(2p)$. Para $D\ge1$ y todo $q>0$,

$$
\boxed{\begin{aligned}
&\Lambda\{(i<cT\ \text{o}\ u<T),\
|i-cs|+|j-cu|+|j-i|+|s-u|>D R_T\}\\
&\hspace{45mm}\le C_q B_T^2 D^{-q}.
\end{aligned}}                                                  \tag{TubF}
$$

Esto describe la concentración de las dos medidas de respuestas y del desplazamiento en el acoplamiento.

**Relojes exteriores al tubo.** Escribamos $\mathfrak{m}(d\zeta)=|k(\zeta)|^2\,\sigma(d\zeta)$ fuera del vacío. Para $L\ge1$, $W>0$ consideremos

$$
E_{L,W}=\{(l,a)\in E:(l<cL\ \text{o}\ a<L),\ |l-ca|>W\}.
$$

Entonces para todo $b>0$,

$$
\mathfrak{m}\{\zeta:\zeta\cap E_{L,W}\ne\varnothing\}
\le C_b B_L^2(1+W/R_L)^{-b}.                       \tag{ExtF}
$$

En general, al reemplazar por relojes independientes los de un conjunto $B$ y dejar el resto intacto, el segundo momento de la diferencia de una variable $Y$ antes y después es dos veces la masa de $|k_Y|^2d\sigma$ sobre los conjuntos que cortan $B$. Esto resulta proyectando sobre los relojes del complemento.

Para la parte de $E_{L,W}$ con $a<L$ usamos $Y=J_0(-L,0]$. En los dos ambientes el perfil a tiempo $-L$ es común. Si en ambos los óptimos se confinan al tubo de ancho $W$, el resultado es idéntico al poder trasladar un óptimo en cada dirección. Por [G, (TubM)] la probabilidad de fallo es $O_b((1+W/R_L)^{-2b})$. La diferencia de los dos valores tiene norma cuatro $O(B_L)$ por [G, (TrQ)], al restar la misma suma inicial. Cauchy–Schwarz da la cota buscada.

Para la parte con $l<cL$ tomamos $m=\lceil cL\rceil$, $Y=-S^{[m]}(0)$. Los dos ambientes tienen ahora la misma entrada en la fila $-m$. La diferencia tiene norma cuatro $O(B_L)$ por [G, (PreQ)], restando la misma predicción desde la entrada. Las versiones en potencia de las dos cotas de norma cuatro se obtienen como en la prueba de [G, (DosQ)] y en (LocMs).

Retrocedemos un tiempo $L'=A(L+W)$, con $A$ fijo tan grande que $cL'-W>m$. Si los óptimos en ambos ambientes permanecen en el tubo de ancho $W$ hasta esa antigüedad, todos cruzan desde $-m$ a $-m+1$. A partir del cruce usan sólo marcas comunes y la altura de entrada en el cruce es la misma, al anclar en $h_{-m}(0)$. Comparando en las dos direcciones se obtiene otra vez igualdad. Por [G, (TubM)] podemos tomar cualquier potencia inversa de $1+W/R_{L'}$ para la probabilidad de fallo. Como

$$
R_{L'}/R_L\le C(1+W/L)^{3/4}
\le C'(1+W/R_L)^{3/4},
$$

basta aumentar la potencia y aplicar Cauchy–Schwarz para probar (ExtF).

**Los dos puntos extremos.** Fijemos $W=D R_T$, $L=2T+2W/c$. En los conjuntos que no cortan $E_{L,W}$, si $i<cT$ resulta $|i-cs|\le W$, luego $u\le s<L$ y por tanto $|j-cu|\le W$. Si $u<T$ obtenemos primero $|j-cu|\le W$ y después $i\le j<cL$, de modo que $|i-cs|\le W$. En ambos casos

$$
0\le (j-i)+c(s-u)=(j-cu)+(cs-i)\le2W .
$$

Tenemos $R_L/R_T\le C(1+D)^{3/4}$ y $B_L^2/B_T^2\le C(1+D)$. Aplicando (ExtF) con $b$ suficientemente grande y reajustando la constante en $D$ se sigue (TubF). Para $D$ acotado basta $K_{\lceil cT\rceil}+\mathcal{V}(T)=O(B_T^2)$.

**El corte en la característica.** Para $m=\lfloor cT\rfloor$ definimos la región de los dos desacuerdos por

$$
Q_{m,T}=\{(l,a):(l<m)\mathbin{\triangle}(a<T)\},
$$

donde $\triangle$ indica que se verifica exactamente una desigualdad. En el régimen de potencia y para todo $\epsilon>0$ se tiene

$$
\boxed{\displaystyle
\mathfrak{m}\{\zeta:\zeta\cap Q_{m,T}\ne\varnothing\}
\le C_\epsilon T^{2\xi/p+\epsilon}.}                     \tag{CorteF}
$$

Esta cota incluye los conjuntos que tocan además el rectángulo $[0,m)\times(0,T)$. Controla tanto el desacuerdo para los mínimos $i,u$ como el de cualquiera de los pares completos $(i,s)$ y $(j,u)$. Para $p=3$ el costo es $O_\epsilon(T^{4/9+\epsilon})$.

Traslademos el tiempo final a $T$ como en (AcF). La variable $W=h_0(T)$ anclada en $h_{-m}(0)=0$ tiene núcleo igual a $k$ siempre que $i<m$ o $u<T$. En efecto $W+S^{[m]}(T)$ sólo usa las filas de índice al menos $m$, y $W-J_0(T)$ sólo las antigüedades mayores o iguales a $T$. Las dos partes de $Q_{m,T}$ corresponden a $B$ y $C$ de (AcF), restringidas al pasado de la punta. Como en (ExtF), la masa que toca cada una es la mitad del segundo momento de la diferencia al remuestrear esa parte. Para $B$ usamos la pareja $h_0^*(T),\widetilde h_0(T)$ y para $C$ la pareja $h_0^*(T),h'_0(T)$. Las dos estimaciones separadas en la prueba de (AcF) con $\delta=0$ dan (CorteF).

### 10.4. Un criterio que usa sólo un lado de cada experimento

Supongamos (Q) en una pendiente y $2<p\le3$. Para cada diádico $T$ grande ponemos $m=\lfloor cT\rfloor$. La condición (PF) es equivalente a que exista una función determinista no decreciente $g=g_T$ tal que

$$
\boxed{\displaystyle
\sum_{i<m}\int_0^\infty \mathbf{1}_{\{i\le g(s)\}}a_i(s)\,ds
+\int_0^T\sum_{j>g(u)}b_j(u)\,du
\le C T^{2/p}.}                                    \tag{LadoF}
$$

Se puede prescribir $g(s)=cs$. En ese caso se controla la respuesta cuadrática por filas sólo después de la llegada característica y la temporal sólo por delante de ella. El enunciado vale también localmente uniforme con (CU) y (Pr).

En efecto cada cuádrupla de (TransF) verifica $i\le g(s)$ o $j>g(u)$, ya que $i\le j$ y $u\le s$. Así la suma de (LadoF) está entre $\Lambda\{i<m,u<T\}$ y $K_m+\mathcal{V}(T)$. El mayorante da la necesidad. Para la suficiencia, (RectF), monotonía en $m$ de $U_m(T)$ y la prueba de [G, (FutQ)] dan, con $m_-=\lfloor cT/2\rfloor$,

$$
K_{m_-}\le U_{m_-}(T)+C e^{-dT}
\le\Lambda\{i<m,u<T\}+C e^{-dT}.
$$

Por monotonía de $K$ y los cortes diádicos resulta $K_n=O(n^{2/p})$ para todo $n$. Por [G, (FutQ)] se obtiene $\mathcal{V}(t)=O(t^{2/p})$, equivalente a (PF) por el criterio en una sola pendiente. Bajo (CU) se usa directamente [G, (DosQ)]. Esta reducción conserva abierta la estimación de los dos términos de (LadoF) para $p=3$.

## 11. Dos caminos hacia un mismo destino

### 11.1. El origen común y el costo de una marca

Usamos el equilibrio estacionario y la notación de (NivMs). Sea

$$
q_x(s,\eta)=\mathbb{P}\{a_x(s)=0\mid\eta(0)=\eta\},\qquad
C_s(\eta)=\sum_x q_x(s,\eta)^2 .
$$

Aquí $a_x(s)$ es el menor origen óptimo. Por traslación, para dos réplicas desde el perfil común y con futuros independientes,

$$
\mathbb{E} C_s(\eta)=\mathbb{P}\{a_0(s)=\widetilde a_0(s)\}.
$$

En la suma que define $C_s$ se usa el mismo destino para ambos caminos. También se puede usar el mayor origen óptimo.

Sea $N_i$ el reloj de la fila $i$ y $F=f(\eta_0(0))$. En una realización bilateral estacionaria definimos el peso

$$
W=\sum_{i\ge0} 2^{-i}\!
\sum_{z\in N_{-i}\cap[-2,-1]}
\frac{ f(\eta_{-i}(z-))^2 }{ N_{-i}[z,0]^2 }.
$$

Depende sólo del pasado. Hay una constante absoluta $C$ tal que, para $T\ge 2$,

$$
\boxed{\int_0^T\mathbb{E}[F^2 C_s(\eta(0))]\,ds
\le\mathcal{V}(T)
\le C\mathbb{E} F^2+C\int_0^T\mathbb{E}[W C_s(\eta(0))]\,ds.}              \tag{OriDos}
$$

La primera cota sigue de $r_x(s,\eta)\ge F q_x(s,\eta)$ y de (CovMs). Para la segunda, sea $s\ge2$ y $1\le u\le2$. Como en (CuencaMs), un destino al que llega el efecto de la inserción en cero tiene un origen en el corte $u$ entre $0$ y $P_u$, con $P_u$ de ley Poisson de media $u$. Se usa el perfil modificado $\eta^+(u)$ en el corte. Con $L_u=1+N_0(0,u]$, Cauchy–Schwarz da

$$
r_x(s,\eta)^2
\le C F^2\sum_{i\ge0}2^{-i}
\int_1^2\mathbb{E}\left[
\frac{q_{x-i}(s-u,\sigma_i\eta^+(u))^2}{L_u^2}
\,\middle|\,\eta(0)=\eta\right]du ,
$$

pues la media condicional integrada de $\sum_{i=0}^{P_u}2^i L_u^2$ está acotada. Sumamos en $x$ e integramos en $s\in[2,T]$ antes de usar Mecke. Así se puede reemplazar el intervalo de integración de $s-u$ por $[0,T]$. Se traslada el corte a tiempo cero y la fila $i$ a la fila cero. La marca insertada queda en $(-i,-u)$ y $F$ se evalúa justo antes de ella. Al aplicar Mecke aparece así exactamente $W$. Para $s<2$ se usa $r_x(s,\eta)\le F\mathbb{P}\{\mathrm{Pois}(s)\ge x\}$ para $x\ge0$, lo que concluye (OriDos).

Bajo (QF), $W$ tiene cola $C\exp(-d\sqrt z)$ a nivel $z$. En efecto, por fila la suma de los recíprocos al cuadrado de los conteos es acotada. Salvo probabilidad $C e^{-d\sqrt z}$, todas las marcas de los intervalos indicados en cada fila $-i$ tienen $f\le(1+i)\sqrt z$, por compensación, la cola exponencial del gradiente de [F] y suma en $i$. Además $C_s(\eta)\le1+s$ por el cono de Poisson. Por tanto para cada $a>0$ fijo,

$$
\mathbb{E}[W C_s(\eta(0))]
\le C_a\log^2(e+s)\,
\mathbb{P}\{a_0(s)=\widetilde a_0(s)\}+C_a(1+s)^{-a}.           \tag{ColDos}
$$

En particular, bajo (QF), para la cota cúbica en el sentido de (PF) basta

$$
\int_0^T \mathbb{E}[W C_s(\eta(0))]\,ds\le C T^{2/3}.
$$

Es suficiente incluso la estimación sin el peso si se gana un divisor $\log^2(e+T)$ en el lado derecho. Una probabilidad de coincidencia de orden superior acotado por $C(1+s)^{-1/3}$ sin ese ahorro da $\mathcal{V}(T)\le C T^{2/3}\log^2(e+T)$ y (PF) para todo $p<3$ en el rango $2<p<3$. A la inversa, (PF) con $p=3$ implica que la integral de la probabilidad sin peso es $O(T^{2/3})$.

### 11.2. Una obstrucción geométrica en las escalas intermedias

Hay también una formulación por caminos de semilla sin el peso de la marca y sin introducir un perfil de equilibrio. Sean $2<p\le3$ y

$$
\xi=\frac{p+1}{2p},\qquad \alpha=\frac{2}{p+1},\qquad
\sigma=\frac{p-1}{p}.
$$

Suponemos (CU) y trabajamos localmente en las pendientes. Si falla la cota $\Delta_b(r)\le C b^p$, en la sucesión de récords de [F, (Esc)] tomamos $t=1/\Delta_b(r)$, $B=1/b$, $R=\sqrt{tB}$. Se dispone de [G, (PunQ)] en tiempo $T=\tau t$ con desplazamiento determinista $n=v'(r)T+O(R)$, para $\tau>0$ fijo.

Para $L$ diádico, $h=\tau/L$, consideremos dos caminos óptimos de $(0,0)$ a $(n,T)$ con los mismos relojes en $[0,jht]$ y relojes independientes después. Se toma la misma regla medible de selección en ambas muestras. Si no hay acceso se asigna un valor arbitrario a la posición, lo que cuesta una probabilidad despreciable. Sean $Y_j,\widetilde Y_j$ sus respectivas filas a tiempo $jht$. Definimos

$$
\Pi_L(d)=\frac1L\sum_{j=1}^L\mathbb{P}\{|Y_j-\widetilde Y_j|\le dR\}.
$$

Las parejas de réplicas se construyen por separado para cada $j$. Con $\ell_L=\log(e+L)$, existen $C_0,c_1>0$ tales que para todo $L$ diádico suficientemente grande,

$$
\boxed{\displaystyle
\liminf_{\text{récord}}\Pi_L(C_0 h^\xi\ell_L^{\sigma/2})
\ \ge\ c_1 h^{\,1-2/p}\ell_L^{-2\sigma}.}    \tag{GeoDos}
$$

La cota es para el promedio sobre los cortes. La contribución del último, donde los dos destinos coinciden, es sólo $1/L$.

En particular, para excluir los récords con exponente $p$ bastaría acotar la probabilidad de proximidad a distancia $dR$ por $C d^\beta$ en ese promedio, con

$$
\beta>2-3\alpha .
$$

En efecto $\xi(2-3\alpha)=1-2/p$. Para $p<3$ basta $\beta=1/2$ y para $p=3$ basta $\beta>1/2$. También para $p=3$ alcanza $C d^{1/2}/\log(1/d)^\gamma$ con $\gamma>3/2$. La verificación del criterio sólo involucra radios $d$ de (GeoDos) con $L$ grande fijo antes del límite en el récord. No se obtiene aquí el caso frontera $\beta=1/2$ sin ahorro para $p=3$.

### 11.3. Colas uniformes en los paisajes de los récords

Demostramos primero una versión cuantitativa de [G, (EscErr)] para extremos temporales fijos. En un límite subsecuencial de [G, §14] con $q_t\to q$ escribimos

$$
D(x,a;y,a+s)=\mathcal{L}(x,a;y,a+s)+s q((y-x)/s).
$$

La función $q$ tiene $q(0)=q'(0)=0$ y las pendientes secantes de $q'$ están en $[1/K,1/k]$. Para $0<s\le\tau$, dos intervalos cualesquiera $I,J$ de longitud $s^\xi$ y $z\ge1$ se tiene

$$
\mathbb{P}\left\{\sup_{x\in I,\ y\in J}|D(x,a;y,a+s)|>z s^{1/p}\right\}
\le C e^{-d z^{1/\sigma}} .    \tag{BloDos}
$$

Las constantes no dependen de los intervalos ni de $s,a$.

**Cola positiva.** Trasladamos y cambiamos de pendiente como en la prueba de [G, (EscErr)]. Si $x_0,y_0$ son los centros, se elige $r_*$ con $v'(r_*)=v'(r)+(y_0-x_0)R/(st)$. Para $s,I,J$ fijos esto está dentro del margen de los récords a partir de cierto índice. En tiempo $st$ las escalas son $B_s=s^{1/p} B$ y $R_s=s^\xi R$. El costo de cambiar la forma por la tangente en $r_*$ es $O(B_s)$ en toda la caja. Por [G, (Todos), (SupTodos)] el supremo del error absoluto de forma dividido por $B_s$ tiene en el límite momentos de todo orden uniformes. Para $s>1$ se amplían las constantes dependiendo de $\tau$ como en [G, (EscL)].

Antes de tomar el límite sea $M$ el máximo, sobre pares de filas de la caja, del premio con la corrección lineal de pendiente $r_*$ y centrado por $st v(r_*)$. En la falta de acceso se deja $-\infty$. Prolongamos el par ganador durante otro tiempo $st$ hasta un destino fijo a desplazamiento característico del centro final. La prolongación pierde a lo sumo $C B_s$ en el premio centrado con probabilidad condicional al menos $1/2$ por [G, (Todos)] y acceso. Liberando el origen y usando la cota de momentos exponenciales por presión para el premio lineal se obtiene

$$
\mathbb{E} e^{\lambda M/B_s}\le 2 \exp\{C\lambda+2st\Delta_{\lambda/B_s}(r_*)\}
\le 2 \exp\{C\lambda+C\lambda^p\}
$$

para cada $\lambda\ge\max(1,\tau^{1/p})$ fijo y todo índice suficientemente grande. La última desigualdad usa [F, (Esc)] y $t\Delta_b(r)=1$. La falta de acceso en la caja tiene probabilidad tendiente a cero. Por convergencia uniforme en compactos en ley y Portmanteau podemos pasar la cota de cola al límite. Tomando $\lambda$ una constante pequeña por $z^{1/(p-1)}$ para $z$ grande resulta la cola positiva.

**Cola negativa puntual.** Pongamos $U=s^{-1/p}D^-$ para un par fijo y $M_i=\sup\mathbb{E} U^i$, con supremo sobre todos los pares, tiempos y $0<s\le\tau$. Los momentos anteriores garantizan que $M_i<\infty$. Por [G, (CompL)] con punto medio sobre la recta entre los extremos, $U\le 2^{-1/p}(U_1+U_2)$ para las dos mitades independientes, pues los costos de forma se suman exactamente. Para $i>p$,

$$
(1-2^{1-i/p}) M_i
\le 2^{-i/p}\sum_{j=1}^{i-1}\binom ij M_j M_{i-j}.
$$

Por inducción $M_i\le C^i i!$, ya que $2^{-i/p}(i-1)\le1-2^{1-i/p}$ para $i$ grande. En consecuencia $\mathbb{E} e^{dU}\le 2$ con $d>0$ uniforme. Dividiendo ahora en $m$ tramos iguales sobre la recta,

$$
\mathbb{P}(U>z)\le 2^m \exp(-d z m^{1/p}).
$$

Basta tomar $m=\lfloor\epsilon z^{1/\sigma}\rfloor$ para $z$ grande, con $\epsilon>0$ suficientemente pequeño.

**Extremos espaciales variables.** Desde cada lado de la caja construimos un árbol diádico. A nivel $l\ge0$ tomamos los centros de las $2^l$ subdivisiones del intervalo correspondiente, desplazados a velocidad $w=(y_0-x_0)/s$ hacia el interior temporal, en sentido inverso en el árbol final. El desplazamiento temporal es $\sum_{i>l}u_i$ con $u_i=c_*s 2^{-i/2}$ y $\sum_{i\ge1}u_i=s/4$. Las raíces se unen en tiempo $s/2$ a velocidad $w$. Para cada arista entre niveles $l-1,l$ la desviación respecto del desplazamiento $wu_l$ es $O(s^\xi 2^{-l})$. Al restar la tangente de $q$ en $w$, el costo de forma de la arista es a lo sumo $C s^{1/p}2^{-3l/2}$, por $2\xi-1=1/p$.

Salvo probabilidad $C e^{-d'z^{1/\sigma}}$, la parte negativa de $D$ en cada arista del nivel $l$ es a lo sumo $z(1+l)u_l^{1/p}$ y en la conexión central es a lo sumo $z s^{1/p}$. Se aplicó la cola puntual y unión sobre $2^{l+1}$ aristas por nivel. En cualquier concatenación a profundidad finita los términos tangentes se suman, y por convexidad su suma está acotada superiormente por el costo de forma del par completo. Las dos series de errores son sumables y dan $C z s^{1/p}$. Por (CompL) y continuidad al pasar al límite de profundidad para cada par se obtiene (BloDos), ajustando constantes.

### 11.4. Demostración de la obstrucción geométrica

**Control de los cortes.** Tomemos los intervalos de la malla diádica de $[0,\tau]$ a cada nivel $l\ge0$, de duración $s=\tau 2^{-l}$. Por (BloDos), para cualquier $A>0$, salvo probabilidad $C_A L^{-A}$, simultáneamente en esos intervalos y en todo $x,y$,

$$
|D(x,a;y,a+s)|\le C_A s^{1/p}
(\ell_L+l+\log(1+|x|+|y|))^\sigma.                 \tag{MalDos}
$$

En efecto, al cubrir ambos extremos por intervalos de longitud $s^\xi$, el número de pares en $[-m,m]^2$ es a lo sumo $C(1+m)^2 2^{2l\xi}$. La cola se suma en $m,l$ eligiendo $C_A$ grande.

Consideremos cualquier lista de posiciones óptimas sobre cortes diádicos, con extremos acotados y aditividad en todas las particiones diádicas. En un tramo de nivel $l$ con extremos $x,y$ y punto medio óptimo $z$, por convexidad uniforme de $q$ y (MalDos) en el tramo y sus mitades,

$$
|z-(x+y)/2|\le C_A s^\xi
(\ell_L+l+\log(1+M))^{\sigma/2},
$$

donde $M$ es el máximo de los módulos de las posiciones hasta una profundidad finita que incluya ese nivel y el siguiente. Sumando en los niveles, $M\le C_A(\ell_L+\log(1+M))^{\sigma/2}$, de donde $M\le C'_A\ell_L^{\sigma/2}$ independientemente de la profundidad. El máximo incremento $d_l$ de nivel $l$ satisface

$$
d_{l+1}\le d_l/2+C_A 2^{-l\xi}(\ell_L+l)^{\sigma/2}.
$$

Como $\xi<1$, se tiene $d_l\le C'_A 2^{-l\xi}(\ell_L+l)^{\sigma/2}$. La lista se extiende continuamente, con oscilación a lo sumo $C_A h^\xi\ell_L^{\sigma/2}$ dentro de cada una de las $L$ losas.

**Regreso a los caminos discretos.** Escribamos $X(u)$ para la fila del óptimo antiguo a tiempo $ut$, menos $v'(r)ut$, dividida por $R$. A $L$ fijo, salvo eventos cuya probabilidad en límite superior es a lo sumo $C_A L^{-A}$, se tiene

$$
\max_j|X(jh)|\le C_A\ell_L^{\sigma/2},\qquad
\max_{2\le j\le L-1}\sup_{(j-1)h\le u\le jh}|X(u)-X(jh)|
\le C_A h^\xi\ell_L^{\sigma/2}.            \tag{OscDos}
$$

Para justificar el paso al límite, por [G, (LocBl)] todo el camino a escala $R$ queda en un compacto con probabilidad arbitrariamente grande, uniformemente en límite superior. Tomamos una subsucesión conjunta del campo, la forma, la lista numerable de posiciones diádicas y un tiempo y posición de oscilación casi máxima en las losas interiores, registrando también la losa. El error al escoger el casi máximo se hace tender a cero. Podemos realizar esta convergencia casi seguramente. Por [G, §14], en compactos de duraciones positivas el campo se aproxima uniformemente por las interpolaciones y todos los accesos existen con probabilidad tendiente a uno. Por extracción conservamos estas propiedades casi seguramente en compactos crecientes. La composición exacta del premio a lo largo del camino pasa entonces al límite en toda partición diádica, y también con el punto adicional cuando sus tiempos están separados de los otros.

Ese punto adicional debe estar en la extensión continua de la lista. En efecto, se lo encierra entre dos tiempos diádicos estrictamente a ambos lados a distancia mutua $s'\downarrow0$, omitiendo de la partición cualquier corte coincidente con el tiempo límite. Si se divide el tramo en proporciones $\lambda,1-\lambda$, la pérdida de forma es al menos

$$
\frac{|z-((1-\lambda)x+\lambda y)|^2}
{2K s'\lambda(1-\lambda)}
$$

para la posición intermedia $z$. Por aditividad y [G, (EscErr)] en el compacto aleatorio de las posiciones, la pérdida es a lo sumo $C_\omega(s')^{1/p-\epsilon}$. Esto identifica el punto aun si el tiempo límite es diádico. Sólo se usan losas interiores para garantizar tiempos a ambos lados. En los cortes deterministas la aditividad es exacta. Para un corte en una marca se toma la fila después de la marca, asignando ésta al segmento que termina allí. La otra convención cambia la posición a lo sumo en $1/R$. Con un aumento de constantes se concluye (OscDos).

También podemos incorporar una copia del campo en que sólo se remuestrea una región determinista de una losa, incluso la losa entera. Su ley marginal es la original. Por (MalDos) en ambos campos a escala $h$, la diferencia entre los dos premios de la losa a los mismos extremos del camino antiguo, dividida por $B$, es en módulo a lo sumo

$$
C_A h^{1/p}\ell_L^\sigma                 \tag{CosDos}
$$

con el mismo tipo de excepción, ajustando constantes. En efecto, se cancelan los términos de forma. Los extremos antiguos están en el compacto dado por la primera cota de (OscDos) y en ambos ambientes hay acceso en él con probabilidad tendiente a uno. Se permite una región que dependa del índice del récord porque sólo se usa la ley marginal.

**Varianza revelando losas.** Sea $\psi$ el recorte al intervalo $[-1,1]$ y pongamos

$$
U=\frac{H^+_{0,T}(0,n)+rn-Tv(r)}B,\qquad Z=\psi(U).
$$

Por [G, (PunQ)], $\mathbb{P}(U\ge z)\ge\pi$ para $z,\pi>0$ fijos. Por el mayorante lineal $\mathbb{E} W_T(r)\le Tv(r)$ y el error exponencialmente pequeño de falta de acceso, $\mathbb{E} U\le o(1)$. Además $\mathbb{E} (U^-)^2\le C$ por [G, (Todos)] y la tangencia. Por Cauchy–Schwarz, $\mathbb{P}(U<0)$ está separada de cero. Luego $\operatorname{Var} Z\ge c_*>0$.

Sea $\mathcal{A}_j$ la información de las primeras $j$ losas y $G_j=\mathbb{E}[Z\mid\mathcal{A}_j]$. Por ortogonalidad,

$$
\operatorname{Var} Z=\sum_{j=1}^L
\mathbb{E}\operatorname{Var}(G_j\mid\mathcal{A}_{j-1}).
$$

Fijamos $A=12$ y tomamos $w=C_A h^\xi\ell_L^{\sigma/2}$ como en (OscDos). En cada losa interior partimos el espacio según la coordenada $(i-v'(r)ut)/R$ de la fila $i$ a tiempo $ut$, en intervalos de longitud $w$. Distinguimos los que tocan $[-L^2,L^2]$ y agrupamos el resto en una variable. En las losas primera y última usamos una sola variable por losa. Hay $O(L^4)$ variables en total, independientes por la propiedad de Poisson.

Para una variable $e$ en la losa $j$ indicamos por superíndice $(e)$ el remuestreo independiente, dejando el futuro intacto para comparar los premios. Condicionalmente a $\mathcal{A}_{j-1}$ aplicamos Efron–Stein en esa losa. Por intercambio,

$$
\mathbb{E}\operatorname{Var}(G_j\mid\mathcal{A}_{j-1})
\le\sum_{e\ {\mathrm{en}}\ j}\mathbb{E}[(G_j-G_j^{(e)})_+^2].
$$

Si $Z$ disminuye, el camino antiguo tiene que tocar $e$, pues de otro modo se podría conservar. En cualquier caso con acceso comparamos por la mejor conexión nueva entre sus mismos cortes, como en [G, (Cost)]. Fuera de las excepciones de (OscDos) y (CosDos), para una celda interior distinguida de intervalo $I_e$ resulta

$$
(Z-Z^{(e)})_+\le C h^{1/p}\ell_L^\sigma
\mathbf{1}_{\{X(jh)\in I_e+[-w,w]\}}.
$$

Para la variable exterior el lado derecho es cero y para las losas extremas se omite el indicador. En las excepciones se usa la cota dos.

Al promediar sobre el futuro, condicionando por $\mathcal{A}_j$ y el reemplazo, y después elevar al cuadrado, obtenemos

$$
\mathbb{E}[(G_j-G_j^{(e)})_+^2]\le C h^{2/p}\ell_L^{2\sigma}
\mathbb{E}\!\left[\mathbb{P}\{X(jh)\in I_e+[-w,w]\mid\mathcal{A}_j\}^2\right]
+O(L^{-A})+o_{\text{récord}}(1).
$$

La excepción se acota por Jensen. El evento principal sólo usa el camino antiguo y no depende del reemplazo. Por tanto el cuadrado condicional equivale a usar dos futuros independientes después de la losa $j$ y exactamente el mismo pasado, incluida la losa $j$ completa. No se requiere independencia de los caminos dentro de ella. Los intervalos ampliados tienen multiplicidad acotada y diámetro $3w$. Al sumar se obtiene

$$
c_*\le C h^{2/p}\ell_L^{2\sigma}(2+L\Pi_L(3w))
+O(L^{4-A})+o_{\text{récord}}(1).
$$

A $L$ grande el término de las dos losas extremas es despreciable. Esto demuestra (GeoDos).

## 12. Control del salto bajo el sesgo de los orígenes

Demostraremos que se pueden quitar las pérdidas logarítmicas de (CuencaMs) y (ColDos). Trabajamos bajo (QF), con constantes localmente uniformes bajo (CU). Para cualquier sucesión $\varphi\ge0$ de soporte finito escribimos $(\varphi*q)_x=\sum_j\varphi_j q_{x-j}$. Usaremos cualquiera de los observables

$$
D_s(\eta)=B_s(\eta)^2\qquad\text{o}\qquad
D_s(\eta)=\sum_x(\varphi*q(s,\eta))_x^2.
$$

El segundo incluye $C_s$ tomando $\varphi=\mathbf{1}_{\{0\}}$. Para $i\in\mathbb{Z}$, $q\ge1$, $s\ge0$, uniformemente en $\varphi$, se cumple

$$
\boxed{\mathbb{E}\!\left[D_s(\eta(0))
\sup_{-2\le z\le0} f(\eta_{-i}(z-))^q\right]
\le C_q\mathbb{E} D_s(\eta(0)).}                                   \tag{Sesgo}
$$

La uniformidad en $s$ es esencial. La media $\mathbb{E} C_s$ puede tender a cero.

**Comparación determinista.** Sean $h,h'$ dos perfiles de alturas, con gradientes $\eta,\eta'$, cuyas alturas coinciden fuera de un conjunto finito $I$ que contiene el cero, con $h'_0\ge h_0$. Para los mismos relojes futuros, si el origen óptimo de $x$ era cero, el nuevo origen está en $I$. En efecto todos los competidores exteriores mantienen su puntaje y su prioridad de desempate con respecto al cero. Vale para la elección del menor y para la del mayor origen. Por tanto

$$
q_x(s,\eta)\le\sum_{j\in I}q_{x-j}(s,\sigma_j\eta'),\qquad
D_s(\eta)\le |I|\sum_{j\in I}D_s(\sigma_j\eta').                 \tag{Cambio}
$$

En el segundo caso aplicamos la convolución positiva a la primera desigualdad y después Cauchy–Schwarz en $j$. Conviene así renovar una pequeña caja de relojes del pasado y restaurar la altura del cero agregando marcas en un tramo anterior del camino ganador.

### 12.1. Eventos determinados por cajas finitas

Sea $c=v'(\rho)$, $0<c<1$. Tomamos $\gamma=7/8$ y escalas $n=L^\ell$ para un entero fijo $L\ge40$ suficientemente grande. Para una fila $y$ usamos la caja

$$
\mathcal{B}_n(y)=[y-30Ln,y+30Ln]\times[-Ln,0]
$$

y el tubo

$$
\mathcal{T}_n(y)=\{(x,-u):n\le u\le2n,\ |x-y+cu|\le3n^\gamma\}.
$$

Escribimos $\Lambda_n\le C n^{15/8}$ para la medida del tubo en conteo por Lebesgue. Pedimos los siguientes sucesos.

1. Para todo $a$ con $|a-y+cLn|\le(Ln)^\gamma$, todo óptimo entre $(a,-Ln)$ e $(y,0)$ pasa en cada tiempo entero $-m$, $n\le m\le 2n$, por una fila $b$ con $|b-y+cm|\le n^\gamma$.

2. Desde cada uno de esos $(a,-Ln)$ hay acceso a $(y+1,-2)$.

3. La caja contiene a lo sumo $n^3$ marcas y el tubo a lo sumo $\Lambda_n+\tfrac12 n^{61/64}$.

4. No hay camino desde $(y+2n,-2n)$ hasta $(y+10n,0)$.

El fallo de alguna condición define $E_n(y)$. Por monotonía de las filas, el evento sólo usa relojes de la caja. Para cada $d>0$,

$$
\mathbb{P}(E_n(y))\le C_d n^{-d}.                  \tag{Caja}
$$

Para las tres últimas condiciones basta la concentración de Poisson y el criterio de acceso por el cono, pues $61/64>15/16$ y $0<c<1$.

Para la primera fijamos $a,m,b$ con $a\le b\le y$ y $|e|>n^\gamma$ para $e=y-b-cm$. Sea $w=(y-a)/(Ln)$ y sea $r_*$ un minimizador de $v(r)-wr$. Por el contacto cuadrático en $\rho$ y convexidad existe para $n$ grande y $|r_*-\rho|\le C(Ln)^{\gamma-1}$. En efecto en ambos extremos de ese radio, con $C$ grande, la función supera su valor en $\rho$. Tomamos $z=\rho+\operatorname{sgn}(e)\lambda n^{\gamma-1}$, primero con $\lambda>0$ pequeña y luego con $L$ grande para que $|r_*-\rho|\le\lambda n^{\gamma-1}/4$. Así

$$
\begin{aligned}
m(v(z)-v(r_*))-(z-r_*)(y-b)
&\le 2K\lambda^2 n^{2\gamma-1}
-\tfrac34\lambda n^{\gamma-1}|e|\\
&\le -d_0 n^{2\gamma-1}
\end{aligned}
$$

para un $d_0>0$, donde $K$ es la constante superior de contacto. Acotamos el premio del primer tramo por el de entrada lineal de pendiente $r_*$ menos $r_*(b-a)$, y el segundo usando $z$ y restando $z(y-b)$. La suma de los dos centrados es a lo sumo $Ln\,g(w)-d_0 n^{2\gamma-1}$. Por [B], Chernoff y la cota cuadrática de presión, cada premio supera su centrado en más de $d_0 n^{2\gamma-1}/4$ con probabilidad a lo sumo $C\exp(-d_1 n^{4\gamma-3})$. Por [C, (Pto)] el premio directo es al menos $Ln\,g(w)-d_0 n^{2\gamma-1}/4$ salvo error menor que toda potencia inversa, pues $w$ queda en un compacto interior. La unión sobre las ternas posibles prueba (Caja). Las entradas lineales sólo se usaron para estimar probabilidades.

Si todas las escalas desde $n$ son buenas para $y$, los óptimos de equilibrio hacia $(y,0)$ pasan por $\mathcal{T}_n(y)$ durante todo el intervalo $[-2n,-n]$. Por [G, (OriM)] y Borel–Cantelli, casi seguramente a todas las escalas $m=L^j$ suficientemente grandes los orígenes óptimos en $-m$ distan a lo sumo $m^\gamma$ de $y-cm$. Descendemos por la primera condición, pues cualquier segmento final del óptimo sigue siendo óptimo entre sus extremos. Para tiempos reales se interpola por monotonía de las filas. El argumento se aplica a cualquier óptimo de equilibrio iniciado en un tiempo intermedio, prolongándolo hacia el pasado por optimalidad del perfil de equilibrio. Si su fila en $-Ln$ es $a$, tenemos $h_y(0)\le h_a(-Ln)+n^3$ y $h_{y+1}(-2)\ge h_a(-Ln)$ por el conteo y el acceso. Por monotonía temporal,

$$
\sup_{-2\le z\le0} f(\eta_{y+1}(z-))\le 1+n^3 .         \tag{Salto}
$$

Se excluye el suceso nulo de marcas en tiempos enteros.

### 12.2. Renovación y compensación en el pasado

Fijemos $i\in\mathbb{Z}$ y usemos las filas objetivo $0$ e $y=-i-1$. Sea $n_0$ la primera potencia de $L$ al menos $n_*$, con $n_*$ grande fijo. Escribimos $E_n=E_n(0)\cup E_n(y)$ y $G_n$ para el suceso de que $n$ sea la mayor escala mala entre las $n\ge n_0$. Por (Caja) estas alternativas y la ausencia de escalas malas agotan el espacio salvo un nulo. Afirmamos que para cada $d>0$

$$
\mathbb{E}[D_s(\eta(0))\,\mathbf{1}_{G_n}]
\le C_d n^{-d}\mathbb{E} D_s(\eta(0)).             \tag{Ren}
$$

Sea $U=n^{128}$, también una potencia de $L$. En $G_n$ fijemos mediblemente un camino ganador de equilibrio hacia $(0,0)$ iniciado en $-2U$. En $-Ln$ pasa por una fila $a$ con $|a+cLn|\le(Ln)^\gamma$ por la escala buena $Ln$. Desde allí hasta cero gana a lo sumo $(Ln)^3$ marcas por el conteo de esa misma escala. Por la escala buena $U$ el camino está dentro de $\mathcal{T}_U(0)$ en $[-2U,-U]$.

Conservamos el perfil en $-2U$ y hacemos dos cambios independientes, definidos también fuera de $G_n$.

- Reemplazamos todos los relojes de $\mathcal{B}=\mathcal{B}_n(0)\cup\mathcal{B}_n(y)$ por una copia independiente de su restricción a esa unión.

- Agregamos en $\mathcal{T}_U(0)$ marcas de Poisson independientes de intensidad $\theta=U^{-31/32}$ por fila y unidad de tiempo.

Para toda historia original en $G_n$, con probabilidad condicional al menos $1/2$ se dan simultáneamente los tres hechos siguientes.

1. El camino fijado recoge al menos $(Ln)^3$ marcas nuevas en el tubo. En efecto, su número en la fila ocupada por el camino tiene media $\theta U=n^4$ y ley de Poisson. Basta quedarse en la misma fila al sonar una marca nueva.

2. El conteo nuevo del tubo no supera $\Lambda_U+U^{61/64}$. El anterior era a lo sumo $\Lambda_U+\tfrac12 U^{61/64}$ y la media de las adiciones es a lo sumo $C U^{29/32}$.

3. La caja renovada permite conectar $(a,-Ln)$ con $(0,0)$, por el cono y la condición sobre $a$.

En cada caso el error tiende a cero uniformemente al crecer $n_*$. Siguiendo el camino original hasta $-Ln$ y la conexión nueva desde allí se obtiene $h'_0(0)\ge h_0(0)$. Por otra parte los perfiles coinciden fuera de

$$
I=\big([-10U,10U]\cup [y-10U,y+10U]\big)\cap\mathbb{Z}.
$$

En efecto, toda diferencia final proviene de una marca agregada o borrada seguida de un camino de propagación que usa sólo marcas comunes. Basta seguir hacia atrás una diferencia hasta el primer reloj distinto, pues en una actualización común al menos una de las dos alturas de entrada debía diferir. Tal camino usa los relojes originales después de la marca distinta. Esta última está a distancia a lo sumo $2U$ de una de las dos filas objetivo y en $[-2U,0]$. La condición de no cruce en la escala buena $U$ para esa fila impide salir a la derecha del intervalo respectivo. Así $|I|\le C U$ incluso para filas objetivo arbitrariamente separadas.

Aplicamos (Cambio) en este suceso de éxito. Integramos y conservamos a la derecha solamente el fallo original $E_n$ y la cota del conteo nuevo, que denotamos por $K'$. Así

$$
\mathbb{E}[D_s(\eta(0))\,\mathbf{1}_{G_n}]
\le 2|I|\sum_{j\in I}
\mathbb{E}[\mathbf{1}_{E_n}\mathbf{1}_{K'} D_s(\sigma_j\eta'(0))].
$$

El evento $E_n$ depende sólo de los relojes originales descartados en $\mathcal{B}$, por lo que es independiente del nuevo proceso desde $-2U$, incluido el perfil inicial de gradientes. La densidad de los nuevos relojes respecto a los de tasa uno es, en $K'$,

$$
e^{-\theta\Lambda_U}(1+\theta)^{N'(\mathcal{T}_U(0))}
\le \exp(\theta U^{61/64})\le e .
$$

Por estacionariedad espacial y temporal el lado derecho queda acotado por $2e |I|^2\mathbb{P}(E_n)\mathbb{E} D_s(\eta(0))$. El factor $|I|^2=O(n^{256})$ queda absorbido por (Caja), probando (Ren). Es importante que la independencia se use con el fallo en una sola escala, después de descartar las condiciones en las demás.

En ausencia de escalas malas aplicamos (Salto) con $n_0$. En $G_n$ lo aplicamos con $Ln$ y sumamos usando (Ren) con $d>3q$. Esto prueba (Sesgo) uniformemente en $i$.

**Eventos locales de los relojes.** La misma prueba muestra que, para todo evento $A$ medible en los relojes de $\mathcal{B}_n(y)$, $n\ge n_0$ en la malla geométrica, y $0<\epsilon<1$,

$$
\mathbb{E}[D_s(\eta(0))\mathbf{1}_A]
\le C_\epsilon n^{256}\mathbb{P}(A)^{1-\epsilon}
\mathbb{E} D_s(\eta(0)).               \tag{LocalSesgo}
$$

Si todas las escalas mayores que $n$ son buenas, renovamos a escala $n$ y conservamos sólo $A$ y $K'$ tras (Cambio). La prueba da el factor $C n^{256}\mathbb{P}(A)$. En $G_m$, $m>n$, renovamos a escala $m$ y conservamos $A\cap E_m$ y la cota del nuevo conteo. Como las cajas son crecientes, $A\cap E_m$ sólo usa relojes descartados. El factor es entonces a lo sumo $C m^{256}\mathbb{P}(A)^{1-\epsilon}\mathbb{P}(E_m)^\epsilon$, sumable por (Caja). En particular, a tamaño de caja fijo, las densidades marginales de los relojes bajo el sesgo $D_s/\mathbb{E} D_s$, cuando está definido, tienen normas $L^p$ acotadas uniformemente en $s$ para cada $p<\infty$. Se aplica (LocalSesgo) al evento en que la densidad supera $z$, tomando $1/\epsilon>p$.

**Consecuencias exactas.** En cada fila los denominadores de $W$ son cuadrados de enteros positivos distintos. Por (Sesgo) con $q=2$ y la suma en $i$,

$$
\mathbb{E}[W D_s(\eta(0))]\le C \mathbb{E} D_s(\eta(0)).
$$

Para cualquier entrada y $0\le u\le s$ tenemos

$$
q_x(s,\eta)\ge e^{-u}q_x(s-u,\eta),
$$

pues basta exigir que la fila $x$ no suene en las últimas $u$ unidades. Por ello para $s\ge2$ en las pruebas de (UnitMs) y (OriDos) se puede cambiar $s-u$ por $s$ al costo de un factor $e^2$ antes de elevar al cuadrado. También podemos aplicar una convolución positiva antes de Cauchy–Schwarz. Conservamos el factor $F^2$ al aplicar Mecke y trasladamos la fila $i$ al cero. Así obtenemos

$$
\mathbb{E} M_s^2\le C\mathbb{E}[W B_s^2],\qquad
\mathbb{E}\sum_x(\varphi*r(s,\eta))_x^2
\le C\mathbb{E}\!\left[W\sum_x(\varphi*q(s,\eta))_x^2\right].
$$

Para $s<2$ basta usar $M_s\le(1+s)F$, la desigualdad de Young $\|\varphi*r\|_2\le M_s\|\varphi\|_2$ y $q_0\ge e^{-s}$. Los minorantes se siguen de $r_x\ge F q_x\ge q_x$. En conclusión, uniformemente en $s\ge0$ y $\varphi$,

$$
\boxed{\begin{aligned}
\mathbb{E} M_s^2 &\asymp \mathbb{E} B_s^2,\\
\mathbb{E}\sum_x(\varphi*r(s,\eta))_x^2
&\asymp \mathbb{E}\sum_x(\varphi*q(s,\eta))_x^2,\\
\mathbb{E}\sum_x r_x(s,\eta)^2
&\asymp\mathbb{P}\{a_0(s)=\widetilde a_0(s)\}.
\end{aligned}}                                                   \tag{SinLog}
$$

Por tanto en (MsC) se puede sustituir $M_s$ por $B_s$ incluso para $p=3$ sin modificar el exponente. Con $\varphi=\mathbf{1}_{[1,\ell]}$, al integrar y usar (CovMs) obtenemos para todo entero $\ell\ge1$

$$
\sum_{|n|<\ell}\left(1-\frac{|n|}{\ell}\right) C_T(n)
\asymp\int_0^T\sum_{|n|<\ell}\left(1-\frac{|n|}{\ell}\right)
\mathbb{P}\{a_0(s)=\widetilde a_n(s)\}\,ds.                    \tag{Bloque}
$$

En particular $\mathcal{V}(T)\asymp\int_0^T\mathbb{P}\{a_0(s)=\widetilde a_0(s)\}\,ds$.

## 13. Un ancho de observación arbitrario por escala

La coincidencia con destino común y la masa sobre todos los destinos admiten una interpolación exacta. Sea

$$
\pi_s(n)=\mathbb{P}\{a_0(s)=\widetilde a_n(s)\},\qquad
A_N^*(T)=\int_0^T\sum_{|n|<N}\pi_s(n)\,ds
$$

para $N$ entero positivo o $N=\infty$. Se usan dos entradas idénticas y relojes futuros independientes. Suponemos (QF) y $2<p\le3$, con $\xi=(p+1)/(2p)$.

**Criterio.** La cota (PF) equivale a que para cada $T$ grande exista *algún* ancho determinista $N=N(T)$ tal que

$$
\boxed{\displaystyle A_N^*(T)
\le C T^{2/p}\min(N,T^\xi).}              \tag{Ancho}
$$

También basta un tiempo por corona diádica. En el sentido directo se obtiene la cota para *todos* los anchos con la misma constante. Para $p=3$ y $N\le T^{2/3}$ la estimación pide que, en promedio sobre el tiempo y la separación de destinos, la probabilidad sea $O(T^{-1/3})$. Para $N\ge T^{2/3}$ el lado derecho se estabiliza en $CT^{4/3}$.

**Eliminación del peso triangular.** Para una sucesión sumable no negativa $z$, sea

$$
D_N(z)=\frac1N\sum_x\left(\sum_{j=1}^{N}z_{x-j}\right)^2
=\sum_{|n|<N}(1-|n|/N)\sum_x z_x z_{x+n}.
$$

Al descomponer cada intervalo de longitud $2N$ en dos mitades y usar $(a+b)^2\le2(a^2+b^2)$ obtenemos $D_{2N}(z)\le2D_N(z)$. Por positividad,

$$
D_N(z)\le\sum_{|n|<N}\sum_x z_xz_{x+n}
\le 2D_{2N}(z)\le4D_N(z).
$$

Aplicando esto a $q_x(s,\eta)$ y $r_x(s,\eta)$ antes de promediar, y usando traslación, (Bloque), (CovMs) y (PromMs), resulta para $N<\infty$

$$
A_N^*(T)\asymp\sum_{|n|<N} C_T(n)
\asymp N\mathbb{E}\operatorname{Var}(\overline J_N\mid\eta(0)).
\tag{VenDos}
$$

Las constantes son independientes de $N,T$. En efecto, para el primer observable $\mathbb{E}\sum_x q_x q_{x+n}=\pi_s(n)$, y para el segundo la integral de $\mathbb{E}\sum_x r_x r_{x+n}$ es $C_T(n)$. Para $N=\infty$ las primeras dos cantidades son comparables con $A(T)$ por convergencia monótona.

**Prueba del criterio.** La necesidad sigue de (LocMs) y (VenDos). En la otra dirección basta suponer (Ancho) para algún $T\in[D,2D]$ por cada $D$ diádico grande. Por monotonía en tiempo a ancho fijo, para cada $u$ grande se tiene (Ancho) en $u$ con el ancho elegido en la primera corona que empieza en un diádico mayor o igual que $u$, pues $u\le T\le4u$.

Si falla (PF) usamos los récords de (CajaFut) con $t=H^p/m$, $R=\sqrt{tH}$ y $m\to\infty$. Para $s>0$ fijo elegimos el ancho $N$ correspondiente a $T=st$. Tomamos $M=\min(N,\lfloor\delta R\rfloor)$ con $0<\delta<1$ fijo. Para la diferencia de corrientes $Z_x$ de (LocMs) y su promedio $\overline Z_M$, por (VenDos) y positividad,

$$
\frac{\mathbb{E}|\overline Z_M|^2}{H^2}
\le \frac{C A_N^*(T)}{M H^2}
\le C_s m^{-2/p}
\frac{\min(N,T^\xi)}{M}\longrightarrow 0 ,
$$

ya que $R/t^\xi=m^{1/(2p)}$. Como en (MsP), [G, (IncSolo)] da $\limsup\mathbb{E}|Z_0-\overline Z_M|/H\le C\delta^{2/(p+1)}$ uniformemente para $M\le\delta R$. Al hacer $\delta\downarrow0$ se obtiene (SilFut), contradicción. Esto prueba (Ancho).

## 14. Remuestreo de una fracción de los relojes futuros

Una consecuencia de la renovación en el pasado es una cota lineal, sin pérdida logarítmica, para la suma de las influencias cuadráticas de las marcas. El cuadrado se toma aquí antes de promediar sobre los demás relojes. Trabajamos bajo (QF).

### 14.1. Momentos de una marca antes de promediar

Para todo $q\ge1$ y toda duración $s\ge0$,

$$
\boxed{\displaystyle
v(\rho)\le \sum_{x\ge0}\mathbb{E}[d_x(s)^q]\le C_q.}                \tag{SalR}
$$

El minorante es [A, (Masa)] y la integridad de las alturas. Para $s\le2$ el mayorante se sigue de $d_x(s)\le F$ y del cono de Poisson. En el resto de la prueba $B_s(\eta)$ es la media condicional de la longitud de la cuenca definida antes de (NivMs).

Para $i\ge0$ introducimos

$$
L_i=N_{-i}[-2,-1],\qquad G_i=\sup_{-2\le z\le0} f(\eta_{-i}(z-)),
\qquad E_i^*=\{\text{hay acceso de }(-i,-2)\text{ a }(0,0)\}.
$$

La siguiente versión de (Sesgo) conserva el evento de acceso rápido. Para $d>0$ arbitrario,

$$
\mathbb{E}[(1+B_s(\eta(0)))L_i G_i^q\,\mathbf{1}_{E_i^*}]
\le C_{q,d}(1+i)^{-d}.                         \tag{AccR}
$$

**Prueba de (AccR).** Se repite la construcción de (Ren) con $D_s=1+B_s$. La comparación (Cambio) es válida al sumar las probabilidades sobre los destinos sin elevar al cuadrado. La constante añadida se absorbe porque el intervalo de cambio contiene al cero. Se tiene $\mathbb{E} D_s=2$.

Usamos las cajas de (Caja) con centros $0,-i,-i-1$ a partir de la primera potencia $n_0$ de $L$ mayor o igual a $\max(n_*,i/(20L))$. Para la mayor escala mala $n\ge n_0$ entre esas tres familias, el evento correspondiente $G_n^{\mathrm{mal}}$ cumple

$$
\mathbb{E}[D_s\mathbf{1}_{G_n^{\mathrm{mal}}}]\le C_a n^{-a}
\qquad(a>0).
$$

En efecto en (Ren) basta renovar la caja de filas $[-60Ln,60Ln]$ para incluir los tres eventos de fallo a escala $n$. El tubo de adición a escala $U=n^{128}$ y el intervalo de cambio quedan inalterados tomando $n_*$ suficientemente grande. En ese evento (Salto) a escala $Ln$ para $-i-1$ y el conteo de (Caja) a la misma escala para $-i$ dan

$$
G_i\le1+(Ln)^3,\qquad L_i\le(Ln)^3 .
$$

Las contribuciones se suman con cualquier potencia de ahorro en $n_0$ eligiendo $a$ grande. Si no hay escala mala, las mismas cotas valen con $n_0$ en lugar de $Ln$. Para $i$ grande se tiene $10n_0<i$, y $E_i^*$ contradice la cuarta condición de (Caja) en $-i$ a escala $n_0$. En efecto se podría esperar en $-i+2n_0$ desde tiempo $-2n_0$ y continuar por el camino de acceso hasta $-i+10n_0$. Esto prueba (AccR), incluyendo los $i$ acotados mediante las cotas de conteo y salto.

**Retirar la marca.** Para $s>2$ aplicamos el corte en $1\le u\le2$ de la prueba de (CuencaMs), usando la cota $F^q$ en cada destino afectado. Como allí $|B_s(\eta)-B_{s-u}(\eta)|\le2u$, obtenemos

$$
\sum_{x\ge0}\mathbb{E} d_x(s)^q
\le\sum_{i\ge0}\int_1^2 \mathbb{E}\left[
F^q\mathbf{1}_{\{P_u\ge i\}}
(B_s(\sigma_i\eta^+(u))+4)\right]du .
$$

Tras trasladar el corte a tiempo cero y la fila $i$ a cero, la marca añadida queda en la fila $-i$ en tiempo $-u$. Aplicamos Mecke a la integral en $u$. El evento $P_u\ge i$ implica $E_i^*$, el salto antes de la marca se acota por $G_i$ y hay $L_i$ elecciones de la marca. Por ello la serie se acota por cuatro veces la suma de los lados izquierdos de (AccR). Se concluye (SalR).

### 14.2. El ruido crítico y la covarianza que debe perderse

Desde un mismo perfil estacionario en tiempo cero hacemos dos futuros $N,N^{(z)}$, $0\le z\le1$. Cada fila tiene una parte de Poisson común de tasa $z$ y dos partes independientes de tasa $1-z$. Escribimos $J=J_0(T)$ y

$$
\mathcal{L}_T(z)=\mathbb{E}\operatorname{Cov}(J(N),J(N^{(z)})\mid\eta(0)).
$$

Si $D_y$ denota la inserción de una marca de fila y tiempo $y$ en el futuro, con $\nu$ la medida de conteo por Lebesgue en las filas hasta cero y tiempos en $(0,T]$, entonces

$$
\begin{aligned}
&\mathcal{L}_T(0)=0,\qquad \mathcal{L}_T(1)=\mathcal{V}(T),\\
&\mathcal{L}_T'(z)=\int\mathbb{E}[D_yJ(N)\, D_yJ(N^{(z)})]\,\nu(dy),\\
&0\le \mathcal{L}_T'(z)\le \mathcal{L}_T'(1),\qquad
v(\rho)T\le \mathcal{L}_T'(1)\le C T.                    \end{aligned}  \tag{Ruido}
$$

En los extremos se entienden derivadas laterales. Por tanto la perturbación satisface

$$
\boxed{\displaystyle
\tfrac12\mathbb{E}|J(N)-J(N^{(1-\varepsilon)})|^2
=\mathcal{V}(T)-\mathcal{L}_T(1-\varepsilon)\le C\varepsilon T.}      \tag{PertR}
$$

**Verificación de (Ruido).** Con el perfil inicial fijo se aplica la isometría de (UltF) al dominio de los relojes futuros. Dos exponenciales de prueba en los dos ambientes tienen producto medio $\exp(z\int fg\,d\nu)$. Por densidad, si $V_n$ es la masa media del cuadrado del núcleo de $J$ en los conjuntos de cardinal $n$, resulta

$$
\mathcal{L}_T(z)=\sum_{n\ge1} z^n V_n.
$$

El núcleo de $D_y J$ en $\zeta$ es $k_J(\zeta\cup\{y\})$. Damos la justificación para variables con derivada cuadrado integrable, condición que aquí se cumple por (SalR), estacionariedad e integración en los tiempos de inserción. Al probar contra $g(y)Z_f(N)$ con $f,g$ simples de soporte acotado, $-1<f\le0$, Mecke da

$$
\int g(y)\mathbb{E}[D_yJ\, Z_f\mid\eta(0)]\,\nu(dy)
=\left.\frac{d}{da}\mathbb{E}[J Z_{f+ag}\mid\eta(0)]\right|_{a=0}.
$$

Por la isometría se deriva el producto de los factores del núcleo de la exponencial en $L^2(\sigma)$. La regla del producto distingue un punto $y$ y da el núcleo indicado. Para precisar la identificación, sustituyendo $f$ por $tf$, $0\le t\le1$, se igualan los coeficientes de cada potencia de $t$. Las series convergen absolutamente en compactos por Cauchy–Schwarz y la exponencial. A cardinal fijo se concluye por polarización y densidad de los productos simétricos. Aplicando la misma isometría en los dos ambientes e integrando en $y$ se obtiene $\sum_{n\ge1} n z^{n-1}V_n$. Para $z=1$ esta suma está entre $v(\rho)T$ y $CT$ por (SalR). Esto justifica la derivación y todas las fórmulas anteriores.

**Un objetivo a una sola intensidad de ruido.** Sea $2<p\le3$, $\lambda>0$, $\beta=1-2/p$ y $0<\delta<1$. Para probar (PF) basta verificar, para algún $T$ en cada corona diádica $[M,2M]$ suficientemente grande,

$$
\boxed{\displaystyle
\mathcal{L}_T(1-\lambda T^{-\beta})
\le (1-\delta)\mathcal{V}(T).}             \tag{FracR}
$$

En efecto (PertR) da $\delta\mathcal{V}(T)\le C\lambda T^{2/p}$ y basta monotonía de $\mathcal{V}$. Para $p=3$ se remuestrea una fracción de orden $T^{-1/3}$ y se pide perder una fracción positiva de la covarianza. También basta que una fracción fija de la masa $\sum_{n\ge1} V_n$ esté en $n\ge a T^\beta$ para algún $a>0$, pues en esos grados el factor es a lo sumo $e^{-a\lambda}$.

Si falla (PF), hay una sucesión con $\mathcal{V}(T)/T^{2/p}\to\infty$. En ella, para todo $a>0$ fijo, la masa relativa en $n\ge aT^\beta$ tiende a cero por $\sum nV_n\le CT$. Incluso bajo un remuestreo de fracción $\lambda T^{-\beta}$ con cualquier $\lambda$ fija se retiene una proporción tendiente a uno de la covarianza. La condición (FracR) es suficiente. Su necesidad requeriría información adicional sobre los grados que soportan esa covarianza.

### 14.3. Solapamiento de los caminos bajo el remuestreo

En cada ambiente sea $a_y^b(w)$ el menor origen en el corte $w$ del óptimo hacia $(y,T)$ con el perfil estacionario que llegó a ese corte, $b=1,2$. Para $T\ge1$ definimos

$$
P_z(w)=\mathbb{P}\{a_0^1(w)=a_0^2(w)\},\qquad
O_T(z)=\int_0^T P_z(w)\,dw.
$$

Entonces, con constantes uniformes en $T$ y $1/2\le z\le1$,

$$
\boxed{\displaystyle O_T(z)\le \mathcal{L}_T'(z)\le C O_T(z),\qquad
\mathcal{V}(T)\asymp\int_{1/2}^1 O_T(z)\,dz.}            \tag{SolR}
$$

El minorante se sigue de (NivMs) para las dos inserciones en la misma fila y tiempo. La segunda comparación se sigue de la primera por monotonía de $\mathcal{L}_T'$ y (Ruido).

**Sesgo de dos orígenes.** Completamos ambos ambientes con el mismo pasado hasta tiempo cero. Los relojes se componen de una parte común de tasa $b(t)$, igual a uno para $t\le0$ y a $z$ después, y dos partes privadas independientes de tasa $1-b(t)$. En el corte $w$ definimos la variable

$$
D_{ij}(w)=\sum_y
\mathbb{P}\{a_y^1(w)=i,\ a_y^2(w)=j\mid\eta^1(w),\eta^2(w)\}.
$$

Por traslación, su esperanza es la probabilidad de que los dos orígenes para el destino cero difieran en $j-i$, en el orden segundo menos primero. Dada la parte común completa las dos muestras son independientes con la misma ley. Por Cauchy–Schwarz en la suma de productos de las probabilidades condicionales desplazadas,

$$
\mathbb{E} D_{ij}(w)\le P_z(w)=\mathbb{E} D_{00}(w).             \tag{ParR}
$$

Si al modificar los dos perfiles se preservan los exteriores de un intervalo $I$ que contiene $i,j$ y se aumentan en sentido amplio las alturas respectivas de $i,j$, la prueba de (Cambio) aplicada a cada ambiente da $D_{ij}(w)\le\sum_{p,q\in I}D'_{pq}(w)$ para los nuevos perfiles.

Trasladamos ahora el corte $w$ al tiempo local cero. Sean $N^c$ las marcas comunes y $G_0^b$ el supremo de los saltos potenciales en la fila cero en $[-2,0]$ en el ambiente $b$. Escribimos $A_i^b$ para el acceso desde $(0,-2)$ hasta $(i,0)$ en ese ambiente. Para $i,j\ge0$, $m=\max(i,j)$, afirmamos que

$$
\mathbb{E}[D_{ij}(w) N^c_0[-2,-1]G_0^1G_0^2
\mathbf{1}_{A_i^1\cap A_j^2}]
\le C_d(1+m)^{-d}P_z(w) \qquad(d>0).            \tag{DosR}
$$

Repetimos (Ren) y (AccR) desde la primera potencia de $L$ al menos $\max(n_*,m/(20L))$, con los centros $0,-1,i,j$ en ambos ambientes. En cada escala $n$ pedimos además que en el tubo $\mathcal{T}_n(0)$ ensanchado a radio $4n^\gamma$ la cuenta común no exceda su media $\lambda_n$ en más de $n^{61/64}/2$. Esta condición sólo utiliza la caja local y el error sigue siendo menor que toda potencia inversa, pues $\lambda_n=O(n^{15/8})$.

Si $n$ es la mayor escala mala, renovamos conjuntamente los tres procesos de Poisson en las filas $[-60Ln,60Ln]$ durante $[-Ln,0]$. En el tubo ensanchado a escala $U=n^{128}$ agregamos sólo marcas comunes con tasa $\theta b(w+t)$ en tiempo local $t$, $\theta=U^{-31/32}$. Por las condiciones buenas a escala $U$ el tubo contiene los dos caminos antiguos hacia $i,j$ durante toda su duración, ya que $m\le20Ln\le U^\gamma$. En cada camino la media de las adiciones utilizables es al menos $n^4/2$. Por unión de los dos errores de Poisson y los dos de acceso desde tiempo $-Ln$, con probabilidad condicional al menos $1/2$ se recuperan ambas alturas y la cuenta común final es a lo sumo $\lambda_U+U^{61/64}$. Se usó también que la media de adiciones en todo el tubo es $O(U^{29/32})$. En ese evento el costo de densidad es a lo sumo $\exp(\theta U^{61/64})\le e$. El exterior de $[-10U,10U]$ se preserva en los dos ambientes por la cuarta condición de (Caja) para el centro cero.

El fallo original a escala $n$ depende sólo de los relojes descartados. Así, al promediar la comparación de los $D_{ij}$ como en (Ren), cada par nuevo contribuye a lo sumo $P_z(w)$ por (ParR) tras retirar el costo de densidad. El número de pares es $O(U^2)$, absorbido por el error de (Caja). Queda la cota $C_a n^{-a}P_z(w)$ para la media de $D_{ij}$ en la mayor escala mala $n$, para todo $a>0$. Los tres factores de conteo y saltos en (DosR) cuestan a lo sumo $C(Ln)^9$ allí. En ausencia de escalas malas, para $m$ grande uno de los dos accesos es imposible por la cuarta condición en el centro cero. Para $m$ acotado se usa (ParR) y los conteos de la escala inicial. Esto prueba (DosR).

**Mecke para la parte común.** En (Ruido) consideremos inserciones a tiempo $t\le T-2$ y cortemos a tiempo $w=t+u$, $1\le u\le2$. Si ambos efectos son positivos, los dos orígenes en ese corte deben ser accesibles desde la marca insertada en el ambiente respectivo, por la prueba de (CuencaMs). Trasladando la fila de inserción a cero y sumando sobre esa fila, el destino recorre todas las filas y aparece precisamente $D_{ij}(w)$ en los perfiles modificados, con $i,j\ge0$ las filas relativas de los orígenes. Los dos efectos se acotan por los respectivos saltos de la inserción.

Integramos en $u$ y cambiamos variables de $(t,u)$ a $(w,t)$. Para $w$ fijo la marca se inserta simultáneamente en ambos ambientes en $t\in[w-2,w-1]\cap[0,T-2]$. Mecke en la parte común, de tasa $z$ en ese intervalo salvo extremos, reemplaza la integral por la suma sobre las marcas comunes con factor $1/z\le2$. Tras trasladar el corte a tiempo local cero se obtiene así como mayorante dos veces la integral en $w\in[0,T]$ de la suma de los lados izquierdos de (DosR). Con $d>2$ es a lo sumo $CO_T(z)$. Los tiempos restantes de inserción cuestan $O(1)$ por (SalR) y Cauchy–Schwarz. Se absorben porque $P_z(w)\ge e^{-2}$ para $T-1\le w\le T$, pidiendo que no suene la fila cero en ninguno de los dos ambientes después del corte. Esto concluye (SolR).

En particular el objetivo cúbico es equivalente a una cota $O(T^{2/3})$ para el solapamiento integrado en (SolR). Basta, por ejemplo, que para algún $\epsilon>0$ se tenga $O_T(1-u)\le C T(1+u T^{1/3})^{-1-\epsilon}$ en $0\le u\le1/2$. Esta última estimación queda abierta.

## 15. Qué falta para el exponente tres

El objetivo más directo con datos de semilla es acotar la pérdida $G_T$ de (DosDis). Para comprobar qué se pide, sea $c$ fijo y escribamos $Q_T$ para la menor tolerancia que permite dos puentes disjuntos, cada uno con premio a distancia a lo sumo $Q_T$ de su óptimo individual. Al faltar acceso disjunto se pone $Q_T=+\infty$. Entonces

$$
Q_T\le G_T\le 2Q_T .
$$

Se trata de una estimación de proximidad al óptimo en la misma configuración. Ni la mera existencia de dos puentes ni el control del desplazamiento de un único camino garantizan esta cota.

Si se trabaja desde el equilibrio, el objetivo equivalente de (Ancho) en su extremo más localizado es

$$
\int_0^T\mathbb{P}\{a_0(s)=\widetilde a_0(s)\}\,ds
\le C T^{2/3}.
$$

Aquí los dos caminos terminan en la misma punta, comparten el perfil y usan relojes futuros independientes. Una estimación de orden $s^{-1/3}$ para la probabilidad puntual es suficiente. La necesidad probada se refiere a su integral. Es distinto el experimento de (SepF), donde los caminos llegan a puntas separadas en un ambiente común. Allí basta acotar por una constante pequeña la probabilidad de que los orígenes coincidan a separación $A T^{2/3}$.

### 15.1. Qué daría el signo de las covarianzas

Hay una alternativa de tiempo corto en la que conviene distinguir gradientes y tasas. La motivación es una exploración en anillos finitos con covarianzas empíricas negativas entre gradientes próximos. El anillo tiene masa total fija y la observación no establece el signo en el límite infinito ni a distancias crecientes.

Sea $a(k)=\operatorname{Cov}(f(\eta_0),\eta_k)$ en el equilibrio. La estacionariedad de $S_n^2$ da

$$
\sum_{k=1}^n a(k)-\sum_{k=0}^{n-1}a(-k)=-\mathbb{E} f(\eta_0)^2.
$$

En efecto, sólo las marcas en las fronteras modifican la suma, en $+f(\eta_0)$ y $-f(\eta_n)$, respectivamente. Los momentos de [F] permiten compensar ambos saltos de la función cuadrática. Se sigue que $a(1)-a(0)=-\mathbb{E} f^2$ y $a(k)=a(1-k)$ para $k\ge2$. Esta identidad deja libre el signo de las covarianzas lejanas.

Bajo (QF), para (PF) con $p=3$ bastaría probar cualquiera de las cotas

$$
\operatorname{Var}\Big(\sum_{i=1}^n\eta_i\Big)\le Cn,\qquad
\operatorname{Var}\Big(\sum_{i=1}^nf(\eta_i)\Big)\le Cn .        \tag{TasaF}
$$

En cada caso basta, por ejemplo, la sumabilidad de las partes positivas de las covarianzas del observable correspondiente. La primera cota equivale a la conclusión por [G] y [F]. Para la segunda, escribamos $b_n=\|S_n-\rho n\|_2$, $T=n/c$, $l=\lfloor\epsilon n\rfloor\ge1$. Por [G, (TrQ)] bajo (QF) sola, $J_i(T)-Tv(\rho)$ difiere de la suma centrada de los $n$ gradientes que terminan en $i$ a tiempo cero en $O(\sqrt{T/\log(e+T)})$ en segunda norma. Promediando en $1\le i\le l$ y comparando con la suma que termina en cero, obtenemos

$$
b_n\le C\sqrt T+2\max_{0\le j\le l}b_j
+\left\|\frac1l\sum_{i=1}^l(J_i(T)-Tv(\rho))\right\|_2 .
$$

Por compensación las partes de martingala de las corrientes de filas distintas son ortogonales. Su promedio tiene norma $(T\mathbb{E} f^2/l)^{1/2}$. Para el promedio de compensadores centrados, Minkowski y la segunda cota de (TasaF) dan $CT/\sqrt l$. Por tanto $b_n\le C_\epsilon\sqrt n+2\max_{j\le l} b_j$. Elegimos $2\sqrt\epsilon<1$ y cerramos por inducción. El mismo argumento vale si sólo se conoce $\operatorname{Var}(\sum_{i=1}^n J_i(1))\le Cn$, sumando los promedios en tiempos unitarios por Minkowski y tratando el resto por estacionariedad. Estas condiciones suficientes para las tasas y corrientes quedan abiertas.

**Conclusión.** Las pruebas anteriores identifican varias condiciones equivalentes a la cota superior de presión y comparan observables que antes exigían tolerancias o pérdidas adicionales. No conocemos todavía una demostración de esas condiciones críticas a partir de la dinámica sola. Sin verificar (QF) tampoco se obtiene aquí una dirección concreta con la curvatura requerida. Aun concediendo ambos ingredientes, una cota superior de fluctuaciones no determina su orden inferior, su constante ni la ley del campo límite.
