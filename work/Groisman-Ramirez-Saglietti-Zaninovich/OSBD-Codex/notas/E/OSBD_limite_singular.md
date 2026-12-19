# OSBD a densidad fija

El límite singular de la presión dinámica

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** Cuando $b\downarrow0$, ¿de qué orden es el exceso

$$
\Delta_b(\rho)=P(b,\rho)-bv(\rho),\qquad P(b,\rho)=\Phi(b,b\rho)
$$

para OSBD en una dirección de velocidad interior $c$, es decir, con $k-1\sim ct$?

**Resultado principal, condicional.** Supongamos contacto cuadrático superior de $v$ en $\rho$ con tangente de pendiente $c\in(0,1)$. Pedimos la cota de Bernstein (BEu) en los equilibrios originales de un entorno y un límite browniano (IB) de varianza $\chi>0$ para las sumas espaciales en la pendiente elegida, bajo $\mu_\rho$. Uniformemente para $\theta$ en compactos,

$$
\boxed{\displaystyle P(b,\rho+b\theta)
=b\int_{-1/2}^{1/2}v(\rho+b\theta+\chi b y)\,dy+o(b^3).}
$$

Si $v$ tiene desarrollo de segundo orden en $\rho$ con $v''(\rho)>0$, esto da

$$
\Delta_b(\rho)\sim L_c(b)-b g(c)\sim
\frac{\chi^2 v''(\rho)}{24}\,b^3 .
$$

La misma constante se obtiene para la transformada de la semilla cuando $tb^3\to\infty$. De ahí se deduce el exponente exacto $-4/3$ para la cola derecha en desviaciones moderadas con la normalización especificada al final. Cuando $tb^3=T>0$ es fijo, obtenemos además una identidad de transformación del perfil para datos brownianos con dos derivas, véanse (BrC) y (Perf). Las hipótesis espaciales siguen abiertas.

**Resultados con menos hipótesis.** Sin regularidad de la forma obtenemos una cota inferior de orden cinco, salvo factores logarítmicos, para casi toda pendiente. Bajo una condición geométrica unilateral, en particular bajo contacto cuadrático bilateral en el punto, obtenemos $\Delta_b(\rho)\le Cb^2/\log(1/b)$. En la pendiente prefijada, el contacto superior y (BEu) ya dan un minorante de orden $b^6/\log^3(1/b)$ sin límite browniano. Identificamos las dos densidades asintóticas de la interfaz inclinada. Bajo contacto bilateral, el orden cúbico equivale a que el producto de sus desviaciones respecto de $\rho$ sea de orden $b^2$.

**Guía de lectura.** La sección 1 fija la notación y las dependencias. Las secciones 2 a 4 dan las cotas de presión. Las secciones 5 a 8 estudian la amplitud y la interfaz. Para la expansión condicional y las consecuencias de tiempo finito se puede pasar de la sección 1 a las secciones 9 a 11, usando la martingala de la sección 4.1.

## 1. Definiciones y resultados previos

Los relojes de las filas $i\in\mathbb{Z}$ son procesos de Poisson independientes de intensidad uno. En una marca de $i$ se actualiza $h_i$ a $1+\max(h_i,h_{i-1})$. Escribimos $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y $S(I)=\sum_{i\in I}\eta_i$. En la semilla el perfil inicial vale cero en cero y $-\infty$ fuera. La altura $H(t,n)$ en la fila $n$ es $-\infty$ si no hay acceso. Una trayectoria hacia atrás cobra uno en cada marca de la fila activa y elige quedarse o retroceder una fila. El máximo desplazamiento posible tiene ley Poisson de media $t$. La altura en cero desde el perfil $h_i(0)=-ri$ es $W_t(r)$. Con extremo final $x$ se suma $rx$ a la altura para obtener $W_t^x(r)$.

Usamos las definiciones

$$
\begin{aligned}
B_t(b,\lambda)&=\sum_{n\ge0}e^{\lambda n}\mathbb{E} e^{bH(t,n)},&
\Phi(b,\lambda)&=\lim_{t\to\infty} t^{-1}\log B_t(b,\lambda),\\
P(b,r)&=\Phi(b,br),& v(r)&=\lim_{t\to\infty}t^{-1}\mathbb{E} W_t(r),\\
L_c(b)&=\lim_{n/t\to c,\ t\to\infty}t^{-1}\log\mathbb{E} e^{b H(t,n)},&
g(c)&=\lim_{n/t\to c,\ t\to\infty}t^{-1}H(t,n).
\end{aligned}
$$

La última convergencia es en probabilidad, $0<c<1$ y $b>0$. Únicamente se toman momentos ordinarios de la semilla tras condicionar al acceso o sustituir $-\infty$ por un valor finito.

**Dependencias.** Usamos los siguientes resultados de las notas del proyecto, con sus hipótesis originales cuando se indican.

[A] *OSBD a densidad fija*. Se usan la dualidad de caminos, la función de forma, el orden de los equilibrios, la construcción por promedios temporales en los extremos de los intervalos minimizantes y las dualidades

$$
g(c)=\min_r(v(r)-cr),\quad
v(r)=\sup_{0<x<1}(g(x)+xr),\quad
L_c(b)=\min_r(P(b,r)-bcr).
$$

La función $v$ es convexa, no decreciente y 1-Lipschitz, con $v(r)\ge1+r^+$. Un equilibrio de gradientes de densidad determinista $r$ tiene corriente media $v(r)$.

[B] *OSBD y la expansión cúbica de la presión a densidad fija*. En particular, para $r$ en compactos y $b$ pequeño, $0\le\Delta_b(r)\le Cb^2$. La sección 9 de la presente nota retoma y modifica la iteración de la sección 13 de [B].

[C] *De los cumulantes a las covarianzas de intervalos*. De las secciones 2 a 5 se usan la concentración gaussiana a escala $\sqrt{t\log(e+t)}$ de los premios lineales y puntuales en compactos interiores, la comparación entre dos horizontes y sus versiones para gradientes. Para la semilla, a desviaciones de un múltiplo pequeño fijo de $t$ la probabilidad de fallo es exponencialmente pequeña en $t$.

[D] *OSBD a densidad fija. Por qué falla la cota uniforme de covarianzas*. Se usan la presión analítica para $b>0$, la brecha estricta $P(2b,r)>2P(b,r)$, las funciones propias bajo la dinámica por máximos y productos, y la interfaz de su sección 7. En la comparación local de la interfaz también se usa el acoplamiento con el equilibrio de su sección 8. Las condiciones (C1), (CI) y (CPo) descartadas en [D] no intervienen en las demostraciones.

**Cotas elementales que se usan repetidamente.** Por concatenación, la esperanza del mayor peso de un camino desde un extremo es supermultiplicativa y la suma de los momentos es submultiplicativa. El número máximo de marcas cobrables tiene cola a lo sumo $(2t)^m/m!$ a nivel $m$, por conteo de palabras de decisiones. Por ello, localmente en los parámetros y también para $b\downarrow0$ con $\lambda$ acotado, se pueden omitir desplazamientos mayores que $Dt$ con error $O(e^{-t})$ eligiendo $D$ grande. En particular las dos tasas coinciden y

$$
\mathbb{E} e^{bW_t(r)}\le e^{tP(b,r)}\le B_t(b,br)
\le C(1+t)e^{tP(b,r)}.
$$

Para $\lambda$ acotado, la versión con $r=\lambda/b$ usa directamente el peso de cada camino $e^{bH+\lambda n}$. El mismo argumento vale en la orientación transpuesta. La cota $\Delta_b(r)\le C b^2$ se usa sólo para pendientes en compactos.

**Hipótesis de forma.** Llamamos (Q) al contacto bilateral, con $0<\kappa\le K$, $0<c<1$,

$$
\kappa h^2\le v(\rho+h)-v(\rho)-ch\le K h^2
\qquad (|h|\le h_0).                         \tag{Q}
$$

El contacto superior (Qsup) sustituye $\kappa$ por cero. El contacto bilateral hace de $\rho$ el único minimizador de $v(r)-cr$. Un desarrollo de segundo orden se entiende en el punto, con resto $o(h^2)$, sin presuponer diferenciabilidad de $v$ en un entorno.

## 2. Una cota inferior de orden cinco para casi toda pendiente

La estimación usa una segunda diferencia de la propia presión a una escala prescrita. En particular no exige ninguna regularidad de $v$, ni existencia o estimaciones de equilibrios. Sean $K$ un intervalo compacto de pendientes, $0<b<e^{-e}$ y $0<z\le1$. Escribimos

$$
\begin{gathered}
\ell_z=\log(1/(bz)),\qquad h=\eta z b^2/\ell_z,\qquad G_b(r)=P(2b,r)-2P(b,r),\\
D_{b,z}(r)=\frac{P(b,r+h)+P(b,r-h)-2P(b,r)}{b h^2}.
\end{gathered}
$$

Aquí $\eta>0$ es una constante pequeña, fija. La brecha $G_b$ cancela el término lineal y $0\le G_b(r)\le\Delta_{2b}(r)$.

**Teorema.** Con $\eta$ suficientemente pequeña, uniformemente para $0<z\le1$, $r\in K$ y todo $b$ suficientemente pequeño,

$$
\boxed{\begin{gathered}
\int_K D_{b,z}(r)\,dr\le C_K,\qquad
D_{b,z}(r)\le 1/z\ \Longrightarrow\\
G_b(r)-b h^2 D_{b,z}(r)\ \ge\ c z b^5/\ell_z^2 .
\end{gathered}}                                             \tag{Quin}
$$

En particular, fuera de un conjunto de pendientes de medida a lo sumo $C_K z$, la brecha es al menos $c z b^5/\ell_z^2$. Para casi todo $r$ y cada $\varepsilon>0$, para todo $b$ suficientemente pequeño según $r,\varepsilon$, con $\ell=\log(1/b)$,

$$
\boxed{\Delta_{2b}(r)\ge G_b(r)\ge
\frac{c_\varepsilon b^5}
{\ell^3(\log\ell)^{1+\varepsilon}}.}                 \tag{Cas}
$$

Además para casi todo $r$ se tiene $\limsup_{b\downarrow0} \ell^2 G_b(r)/b^5>0$. Esta última afirmación sólo asegura una subsucesión.

### 2.1. Localización con una segunda diferencia a parámetro positivo

Usaremos que $P(b,r)/b$ es convexa y uniformemente acotada en compactos para $b$ pequeño, por la cota de momentos para el perfil lineal. Por tanto sus pendientes en $K+[-1,1]$ están uniformemente acotadas. Sea $\sigma_b$ la medida de segunda derivada de $P(b,\cdot)/b$. Su masa en $K+[-1,1]$ está acotada por una constante uniforme. Como

$$
D_{b,z}(r)=\int\frac{(h-|r-u|)^+}{h^2}\,\sigma_b(du)
$$

y la escala $h$ no depende de $r$, la integral del núcleo es uno, lo que da la primera cota de (Quin).

Fijemos ahora una pendiente $r$ con $D=D_{b,z}(r)\le 1/z$. Elegimos

$$
d=bh,\qquad T=M z^{-1}b^{-5}\ell_z^3,\qquad
w=\frac{20\ell_z}{d}+\frac{T D d}{b},
$$

donde $M=20/\eta^2$. Sea $c_b$ una subderivada de $P(b,\cdot)/b$ en $r$. Para cualquiera de los dos signos,

$$
P(b,r\pm h)-P(b,r)\mp d c_b\le D d^2/b.
$$

En efecto, los dos restos son no negativos y suman el lado derecho.

Usamos la exploración hacia atrás reflejada, desde cero en la dirección de desplazamiento positivo. Su momento a destino fijo $n$ es $\mathbb{E} e^{b(H(T,n)+rn)}$ por dualidad y traslación. La suma de estos momentos es al menos $e^{TP(b,r)}$ por submultiplicatividad. El máximo de los pesos, en cambio, tiene esperanza a lo sumo $e^{TP(b,r)}$ por supermultiplicatividad de su esperanza y la igualdad de las dos tasas. El corte factorial de destinos permite elegir un $n\le C_K T$ con

$$
\mathbb{E} Z\ge \frac{e^{TP(b,r)}}{C_K T},\qquad
Z=e^{b(H(T,n)+rn)} .
$$

En esta fórmula $H(T,n)$ se realiza con el sistema reflejado. Fijamos una trayectoria óptima medible para ese destino en caso de acceso. Denotamos su posición en tiempo $s$ por $i_s$ y ponemos $Z=0$ cuando falta acceso. En cada corte $s\in[0,T]$ estimamos el peso de $i_s=i$ factorizando los momentos de las dos losas. Para $i\ge c_b s+w$ usamos la pendiente $r+h$ en la primera losa y $r$ en la segunda, con el factor corrector $e^{-di}$. Para $i\le c_b s-w$ se usa $r-h$ y el factor $e^{di}$. Cada momento a destino fijo se acota por el del máximo. Sumando las dos series geométricas,

$$
\mathbb{E}[Z{\bf1}_{\{|i_s-c_b s|\ge w\}}]
\le C d^{-1} e^{TP(b,r)+T D d^2/b-dw}
= C d^{-1} e^{TP(b,r)-20\ell_z}.
$$

El cociente respecto de $\mathbb{E} Z$ es menor que $1/4$ para $b$ pequeño, uniformemente en $z$, pues $T/d=(M/\eta)z^{-2}b^{-8}\ell_z^4\le e^{10\ell_z}$. Por Fubini, el evento de que la trayectoria pase al menos $T/2$ dentro del corredor conserva al menos la mitad de $\mathbb{E} Z$.

### 2.2. Perturbación del corredor y pendientes excepcionales

El volumen del corredor, medido con la medida de conteo por tiempo, es a lo sumo $3wT$. Añadimos allí marcas independientes de intensidad $\alpha$. La trayectoria elegida puede cobrar todas las marcas nuevas en su fila activa, sin modificar sus desplazamientos. El momento del destino en la nueva ley es por tanto al menos

$$
(2 C_K T)^{-1}\exp\{TP(b,r)+\alpha T(e^b-1)/2\}.
$$

La razón de verosimilitud tiene segundo momento a lo sumo $e^{3\alpha^2wT}$. Cauchy–Schwarz y la cota para el máximo a parámetro $2b$ dan, tomando $\alpha=b/(6w)$,

$$
T G_b(r)\ge \frac{b^2 T}{12w}-2\log(2 C_K T).
$$

Como $M=20/\eta^2$ y $D\le1/z$, se tiene

$$
w\le 2M\eta z^{-1} b^{-3}\ell_z^2,\qquad
T b h^2 D\le M\eta^2\ell_z=20\ell_z.
$$

Luego $b^2 T/(12w)\ge\ell_z/(24\eta)$, mientras que $2\log(2 C_K T)\le 14\ell_z$ para $b$ pequeño, uniformemente en $z$. Por ejemplo $\eta=10^{-4}$ deja un margen mayor que $\ell_z$ aun después de restar $T b h^2 D$. Dividir por $T$ termina la prueba de (Quin).

En $b_n=2^{-n}$, $n\ge3$, tomamos $z_n=1/[n(\log n)^{1+\varepsilon}]$. La medida de $\{r\in K:D_{b_n,z_n}(r)>1/z_n\}$ es a lo sumo $C_K z_n$ y la serie converge. Por Borel–Cantelli y (Quin) la cota buscada vale para casi todo $r$ y todo $n$ suficientemente grande, ya que $\log(1/(b_n z_n))=O_\varepsilon(n)$. La convexidad de $a\mapsto P(a,r)$ implica que $G_a(r)$ es no decreciente, pues su derivada es $2[\partial_1 P(2a,r)-\partial_1 P(a,r)]\ge0$. Para $b_n\le b<2b_n$ se usa $G_b(r)\ge G_{b_n}(r)$ y se obtiene (Cas). Basta una intersección numerable en $\varepsilon$ y en compactos. Por último, para $z$ fijo, el conjunto donde $\limsup_n \log^2(1/b_n)G_{b_n}(r)/b_n^5$ es cero está contenido en el límite inferior de los conjuntos excepcionales de medida $C_K z$. Se hace tender $z$ a cero y se obtiene la última afirmación.

## 3. Gradientes a lo largo de caminos que dependen del entorno

Sea $\mu_\rho$ un equilibrio de densidad determinista $\rho$, minimizante de $v(r)-cr$ para algún $0<c<1$. Trabajamos con una versión estacionaria bilateral en el tiempo, con relojes de Poisson independientes del pasado. Para $z=(i,k)\in\mathbb{Z}^2$ consideramos la celda $\{i\}\times[k,k+1)$. Sean $N_z$ su número de marcas y

$$
B_z=1+N_z+\sup_{k\le u<k+1}\eta_i(u-)^+ .
$$

Usamos la condición unilateral de la sección 5 de [C]. Pedimos una sucesión estrictamente decreciente $r_j\downarrow r_*\ge\rho$ tal que

$$
a_j=v(r_j)+v(r_{j+1})-2v((r_j+r_{j+1})/2)>0,\qquad
\sum_{j\ge0}2^{-j}\log^+(1/a_j)<\infty .                         \tag{Geom}
$$

En particular sirve el contacto cuadrático bilateral (Q) en $\rho$. En efecto se toman $r_j=\rho+ h\theta^j$ con $h$ pequeño y $\theta>0$ suficientemente pequeño. Para comprobar la pérdida de Jensen puede evaluarse primero la diferencia entre la cuerda y la función en $\rho+ \alpha h\theta^j$ con $\alpha$ pequeño fijo y $\theta<\alpha/2$. Restando la tangente, la cuerda es al menos $(\alpha/2)\kappa h^2\theta^{2j}$, y la función a lo sumo $K\alpha^2h^2\theta^{2j}$. Por concavidad de la diferencia, su valor en el punto medio es al menos la mitad del valor obtenido.

**Lema.** Fijemos $p\ge1$, $D>0$ y una caja de celdas con lados de longitud a lo sumo $DL$, $L\ge2$. En dicha caja, una cadena es cualquier conjunto de celdas ordenado simultáneamente en las dos coordenadas. Para todo $K_0>0$ se tiene

$$
\mathbb{P}\left\{\sup_{\gamma\ {\mathrm{cadena}}}\sum_{z\in\gamma} B_z^p
> C_{p,D}L\right\}
\le C_{p,D,K_0}L^{-K_0}.                      \tag{Ani}
$$

Las constantes pueden depender del equilibrio y de (Geom). Se permite tomar la unión sobre un número polinómico de cajas prefijadas, cambiando la constante del error. Se pueden agregar a $B_z$ variables no negativas locales, independientes entre celdas a distancia mayor que una constante, de colas uniformes menores que toda potencia. No se exige independencia entre esos pesos y $B_z$. La misma cota sirve para conjuntos cuyo orden se invierte en una coordenada.

### 3.1. Sucesos locales que controlan una celda

Para los diádicos $R=2^l$, $l\ge0$, construiremos sucesos $E_R(z)$ medibles en los relojes a distancia a lo sumo $C R$ de $z$ en norma supremo, tales que

$$
\mathbb{P}(E_R(z))\le C\exp\{-d\log^2(e+R)\},\qquad
B_z^p\le C_p\left(1+\sum_R R^p{\bf1}_{E_R(z)}\right)
\quad\text{casi seguramente}.                                    \tag{LocA}
$$

La independencia a distancia grande se usa para estos sucesos y no se supone para los gradientes. Las variables locales adicionales se tratan por separado con su propia familia de sucesos $\{B_z^{\mathrm{adic}}> R\}$ de colas menores que toda potencia.

Primero fijamos una fila y un tiempo determinista de observación $u$. Tratamos el signo superior mediante la sucesión decreciente. Sea $Y_s^r$ el gradiente en la fila observada justo antes de $u$, desde el perfil lineal real de pendiente $r$ a tiempo $u-s$. Reproducimos las escalas de [C, sección 5]. Suprimiendo un prefijo tomamos $|r_j-r_{j+1}|/2\le1$. Escribimos

$$
b_j=2\log(1/a_j)+j\log 4,\qquad
A_j=2^j\left(M+\sum_{l\ge j}2^{-l-1}b_l\right),\qquad
s_j=n e^{A_j},
$$

con $n\ge1$ diádico y $M$ fijo grande. Por (Geom), $A_j\le C2^j$, $s_{j+1}\ge2s_j$, $s_j a_j\ge 2n$ y $s_j^2a_j^2/s_{j+1}=n4^j$. El paso de comparación (Paso) de [C], con separación espacial uno, da

$$
\mathbb{P}\{Y_{s_{j+1}}^{r_{j+1}}>Y_{s_j}^{r_j}\}
\le C e^{-dn4^j}.                            \tag{EscA}
$$

En efecto, el prefactor cuadrático en $1+s_{j+1}$ se absorbe por $A_{j+1}\le C2^{j+1}$. También $\mathbb{P}\{|Y_{s_0}^{r_0}|>C_1 n\}\le C e^{-dn}$ por el conteo factorial de caminos, pues $s_0$ es un múltiplo fijo de $n$.

Cada uno de estos fallos se mayoriza por un suceso local. En la comparación de índice $j$ detenemos las exploraciones si intentan salir de la ventana de las $\lceil 4s_{j+1}\rceil+3$ filas anteriores incluida la observada, y en ese caso declaramos fallo. Los desplazamientos máximos son de ley Poisson, por lo que el costo adicional es a lo sumo $C e^{-d s_{j+1}}$. Para la cota inicial se hace lo mismo con $s_0$. Denotamos por $F_{n,j}$ estos sucesos de comparación y por $F_{n,-1}$ el inicial.

Afirmamos que, salvo un conjunto nulo,

$$
\{\eta_i(u-)>C_1 n+2\}\ \subseteq\
\bigcup_{j\ge-1}F_{n,j}.              \tag{TestA}
$$

Justificamos el paso al equilibrio, ya que no basta una cota de cola para su marginal. Sea $\rho_+$ el extremo derecho del intervalo de minimizadores. La sucesión decreciente tiene límite al menos $\rho_+$, pues de otra manera alguna pareja sucesiva estaría en un tramo afín. Primero trabajamos con la ley de $\rho_+$. Para $J$ fijo y cualquier $T\ge s_{J+1}$, aplicamos (Paso) desde $s_J$ hasta $s_{J+1}$, después entre los sucesivos horizontes hasta el último $s_l\le T$ y finalmente desde éste hasta $T$ con pendiente $\rho_+$. La unión de los errores cuesta $C e^{-d'n4^J}$, uniformemente en $T$. Por lo tanto

$$
\mathbb{P}\left\{Y_T^{\rho_+}>C_1 n,\
\bigcap_{-1\le j<J}F_{n,j}^{\,c}\right\}
\le C e^{-d'n4^J}.
$$

El perfil redondeado con fase uniforme cambia el gradiente a lo sumo en dos. Promediamos en $T$ y pasamos al equilibrio en el corte $u-s_J$ como en [C]. Los sucesos de la intersección usan sólo los relojes posteriores al corte, independientes del estado en él. La convergencia de las marginales discretas de gradientes en el corte basta para el paso conjunto, truncando el cono de dependencia hasta $u$ y retirando luego el truncamiento. En la ley estacionaria de $\rho$ se obtiene la misma desigualdad por acoplamiento ordenado de los estados en el corte con los de $\rho_+$ y uso de los mismos relojes posteriores. Enviando $J$ a infinito resulta (TestA). Si además existe la sucesión creciente del lado izquierdo de (Geom), el mismo argumento con el extremo izquierdo permite usar $|\eta_i|$ en vez de $\eta_i^+$ en (Ani).

Para controlar toda una celda basta observar $\eta_i$ en el instante inicial y los gradientes en $i,i-1$ justo antes de las marcas de las filas $i,i-1$ en esa unidad de tiempo. En efecto, entre esas marcas $\eta_i$ no cambia, y tras una de ellas su valor está acotado por $1+\eta_i(u-)^++\eta_{i-1}(u-)^+$. Por Mecke, la inclusión (TestA) vale simultáneamente para estas observaciones, pues todos los sucesos en ella usan tiempos estrictamente anteriores a la marca observada. La probabilidad de algún testigo en la celda para cada $n,j$ se acota por una constante por la probabilidad a tiempo fijo, nuevamente por Mecke. Detectar un testigo en alguno de esos instantes es una operación local, incluyendo los relojes de las dos filas durante la unidad de tiempo.

Agrupamos los testigos según el primer diádico $R$ mayor o igual que $s_{j+1}$, tomando $s_0$ para el testigo inicial. Entonces $n\le R$ y $\log^2(e+R)\le C n4^j$ para $j\ge0$, con $C n$ para el inicial. Hay a lo sumo $C(1+\log R)^2$ elecciones relevantes de $n,j$ por escala. Agregamos también $\{N_z>R\}$ al suceso $E_R(z)$ correspondiente. El conteo de Poisson y (EscA) dan la probabilidad en (LocA). Si el supremo de los gradientes es grande, aplicamos (TestA) al mayor diádico $n$ para el que se excede el umbral lineal correspondiente, de modo que algún $R\ge n$ es testigo. Lo mismo se hace para $N_z$ y queda (LocA).

### 3.2. Conteo de testigos sobre cadenas

A escala $R$, si una cadena visita más de $C_2 R^2 m$ celdas con testigo, se pueden elegir $m$ de ellas a distancias mutuas mayores que $2 C R$, por selección sucesiva y eliminación de las celdas próximas. Los sucesos elegidos son independientes. El número de listas ordenadas posibles se acota por $\binom{\lceil DL\rceil+1+m}{m}^2$, contando por separado las dos coordenadas no decrecientes. Por tanto, con $q_R=\sup_z\mathbb{P}(E_R(z))$, el costo en probabilidad se acota por

$$
\left[C_D(1+L/m)^2q_R\right]^m .
$$

Tomamos $P>p+3$. Para $R\le L^{1/P}$ elegimos $m=\lceil L/R^P\rceil$. Salvo un número fijo de escalas pequeñas, el corchete es a lo sumo $1/2$ y decrece más rápido que cualquier potencia de $R$. Para $R\le L^{1/(2P)}$ se tiene $m\ge\sqrt L$, y para $R>L^{1/(2P)}$ basta el decrecimiento del corchete. La suma de las probabilidades es menor que cualquier potencia decreciente de $L$, ajustando constantes. Para $R>L^{1/P}$ excluimos todos los testigos de la caja mediante la unión $C_D L^2\sum_{R>L^{1/P}}q_R$, con el mismo resultado. En las escalas pequeñas basta que una cadena tenga $O_D(L)$ celdas distintas. En el evento restante, (LocA) da la cota

$$
C L+C L\sum_{R=2^l,\ l\ge0} R^{p+2-P}\le C'L.
$$

La demostración utiliza sólo colas menores que toda potencia y dependencia de alcance $O(R)$ en cada escala, por lo que también cubre los pesos locales adicionales. Esto prueba (Ani).

## 4. Una cota estrictamente subcuadrática para la presión

En esta sección basta la versión derecha de (Geom) indicada antes, en una densidad realizada por un equilibrio. En particular todo lo que sigue vale bajo (Q) en una sola pendiente. No se requiere la cota espacial de Bernstein. Usamos la notación $j=v(\rho)$ y las coordenadas físicas, de modo que un camino leído hacia atrás va de $i$ a $i-1$ o permanece en $i$.

**Teorema.** Para $b$ suficientemente pequeño se tiene

$$
\boxed{\Delta_b(\rho)\le C b^2/\log(1/b).}         \tag{SC}
$$

En particular si $c$ es una pendiente de apoyo de $v$ en $\rho$ y $0<c<1$, también se tiene $0\le L_c(b)-bg(c)\le C b^2/\log(1/b)$. Ésta es una mejora respecto de la cota cuadrática de [B]. El ingrediente que permite sumar los ahorros de varianza en tiempos largos es la uniformidad respecto del perfil de entrada de cada losa.

### 4.1. Una martingala que admite perfiles arbitrarios

Para un vector $A$ de entradas reales, con soporte viable finito no vacío y $-\infty$ en las demás, definimos

$$
V(A)=\mathbb{E}_\mu\max_i(A_i+h_i),\qquad h_0=0,
$$

con $\mu$ el equilibrio de gradientes de densidad $\rho$. Usamos la dinámica inversa $A_s$ iniciada en $A$. En una marca del reloj de $i$ se aplica $R_i$, que suma uno a $A_i$ y reemplaza $A_{i-1}$ por el máximo de su valor anterior y el nuevo $A_i$. Como en [B], sección 2,

$$
p_i(A)=V(R_iA)-V(A)\ge0,\qquad \sum_i p_i(A)=j,\qquad
F_s(A)=V(A_s)-V(A)-js
$$

es tal que $F_s(A)$ es una martingala. En efecto, promediando el máximo con el perfil estacionario evolucionado durante $s$, la ganancia media es $js$ por estacionariedad de las diferencias de alturas. El generador en el lado del perfil de alturas da la suma indicada, pues cada salto en una de las filas finales cuesta a lo sumo $1+\eta_i^+$, integrable, y las diferencias tienen siempre la misma ley. En particular,

$$
\log\mathbb{E} e^{uF_s(A)}\le s(e^{u j}-1-u j),\qquad u\in\mathbb{R},    \tag{MG}
$$

por la exponencial compensada, ya que $0\le p_i\le j$. En lo que sigue, $L\ge 2$ es un entero y escribimos $F=F_L(A)$. Probaremos, para todo $K$ fijo y con constante independiente de los valores de $A$,

$$
\boxed{\sup_{|\operatorname{supp} A|\le L^K}
\operatorname{Var} F_L(A)\le C_K L/\log L.}          \tag{VarL}
$$

Aquí y en lo que sigue el soporte se refiere a las entradas finitas. Basta la versión con diámetro polinómico del soporte.

### 4.2. Codificación de las marcas y energía

Damos la prueba para soportes en una ventana de longitud $L^K$, que es la versión usada en (SC). Para soportes dispersos basta tomar la unión de las ventanas de radio $CL$ alrededor de los sitios iniciales y aplicar las mismas uniones de probabilidades.

Dividimos cada fila en celdas de tiempo de longitud uno. En cada celda $D$ muestreamos el número $N_D$ de marcas por la inversa de la función de distribución Poisson de media uno, a partir de una variable uniforme codificada por bits justos independientes. Las posiciones son las primeras $N_D$ de una sucesión independiente de uniformes, también codificadas por bits. Escribimos $\partial_e F=F(\omega)-F(\omega^e)$ para el cambio al invertir el bit $e$. Se tiene

$$
\sum_e\mathbb{E}|\partial_e F|+\sum_e\mathbb{E}|\partial_e F|^2\le C_K L.      \tag{En}
$$

Para justificarlo representamos $V(A_L)$ como la esperanza sobre el perfil inicial de equilibrio de $\max_i(A_i+h_i(L))$, invirtiendo el tiempo de los relojes, con la misma inversión en ambas configuraciones. Usamos Jensen para las dos potencias y, por simetría del cambio de bit, basta tratar las disminuciones. Fijamos un camino óptimo medible del máximo original. Si el cambio de un bit de $D$ disminuye el valor, ese camino debe cobrar una marca en $D$, pues eliminando la celda sólo se reduce la función y una trayectoria que no la usa mantiene su premio.

Para una celda $D$ de fila $i$, sea

$$
U_D=1+N_D+\sup_{s\in D}\eta_i(s-)^+ .
$$

Al suprimir todas sus marcas, durante esa unidad temporal la altura en la fila $i$ puede perder a lo sumo $N_D(1+\sup_{s\in D}\eta_i(s-)^+)$. En cualquier otra fila la evolución común propaga a lo sumo la pérdida máxima, por contracción del máximo en norma uniforme. El mismo argumento vale hasta el final de la losa. Por tanto toda disminución cuesta a lo sumo $U_D^2$.

Hay una variable local $K_D$ con momentos de todo orden que acota el número de bits en $D$ capaces de producir una disminución. En efecto, para el conteo sólo importan los bits que pueden cruzar un extremo del intervalo de cuantiles de $N_D$. Si $d$ es la distancia al extremo más próximo, hay a lo sumo $1+\log_2(1/d)$ tales bits. Condicionalmente a $N_D=n$, la longitud del intervalo es $e^{-1}/n!$ y la distancia relativa al borde tiene cola lineal en cero. Para cada una de las $N_D$ posiciones sólo importan los bits que pueden cruzar una marca de la misma fila o de una vecina dentro de la unidad. Las actualizaciones de filas a distancia mayor que uno conmutan. La misma afirmación se comprueba en el cono finito de dependencia. Condicionados los tres conteos, la probabilidad de que dos posiciones disten menos de $2^{-q}$ es a lo sumo $C(1+N_{D^-}+N_D+N_{D^+})^2 2^{-q}$ por unión, donde $D^\pm$ son las celdas vecinas. Esto prueba la afirmación sumando los números de bits posibles. Las posiciones de marcas que no se usan no tienen efecto.

En consecuencia el costo total de ambas potencias se acota por una constante por la suma sobre las celdas visitadas de

$$
K_D U_D^4\le (K_D^2+U_D^8)/2 .
$$

La estimación de la sección anterior para trayectorias y pesos locales da (En) como sigue. Para la potencia $p=1,2$ se aplica Jensen a la parte positiva de la diferencia elevada a $p$ antes de promediar en el perfil. Por Tonelli podemos sumar en los bits para el mismo perfil y la misma trayectoria. Sea $D_*$ el mayor desplazamiento accesible entre los posibles extremos. Para $r\ge3$, $\mathbb{P}(D_*\ge rL)\le L^K e^{-d rL}$. La suma de los pesos $K_D^2+U_D^8$ en todas las ventanas de radio $(r+1)L$ alrededor de esos extremos tiene norma en $L^2$ a lo sumo $C(r+1)L^{K+2}$ por Minkowski y (LocA). Sobre $rL\le D_*<(r+1)L$ se aplica Cauchy–Schwarz y se suma para los enteros $r\ge3$, con costo $o(1)$. Para $D_*<3L$ usamos (Ani) en las cajas de radio $3L$ y en su fallo la misma estimación en $L^2$, eligiendo el exponente de error mayor que $2K+6$ después de la unión. En este paso se necesita controlar el costo en una trayectoria elegida después de observar todos los relojes.

### 4.3. Influencia de un bit y traslaciones

Sea $F^{[D]}$ el valor con la celda $D$ vacía, con el mismo centrado. Para cada banda temporal unitaria $J$ se tiene

$$
\sum_i \mathbb{E}(F-F^{[\{i\}\times J]})\le e j.                  \tag{Un}
$$

En efecto, interpolamos la intensidad en la celda entre cero y uno. La derivada de la esperanza es la integral del costo medio de insertar un punto en la celda. Esto se verifica derivando la serie de Poisson del número de puntos, y también por truncación de la función creciente. La densidad de la ley con tasa $q\in[0,1]$ respecto de la original es $e^{1-q}q^{N_D}\le e$. El costo es no negativo y, en la ley original, dado el perfil inverso hasta el instante de inserción $s$, su esperanza sobre el futuro es $p_i(A_{s-})$, por la propiedad de martingala desde ambos perfiles. La suma da (Un), usando la banda reflejada si se trabaja con el tiempo físico. Por ello para cada bit de $D$, $\mathbb{E}|\partial_e F|\le2\mathbb{E}(F-F^{[D]})$.

Trasladamos el soporte de $A$ a la derecha $l$ unidades sin cambiar los valores y escribimos $F_l$ para la martingala final correspondiente, con los mismos relojes y su propio centrado. Entonces

$$
\mathbb{E}|F_l-F_0|\le Cl .                            \tag{Tr}
$$

Para un desplazamiento unitario escribimos $G=\max_i(A_i+h_i(L))$ y $G'=\max_i(A_i+h_{i+1}(L))$ con el mismo perfil de equilibrio. Dada la historia hasta $L$, elegimos un ganador de $G$. Con probabilidad $1-e^{-1}$ el vecino derecho de ese ganador suena en la siguiente unidad y su nueva altura supera la del ganador a tiempo $L$. El aumento medio del máximo trasladado es $j$ por estacionariedad. De ahí $(1-e^{-1})\mathbb{E}(G-G')^+\le j$. Como $\mathbb{E}(G-G')=\rho$, resulta $\mathbb{E}|G-G'|\le 2j/(1-e^{-1})+|\rho|$. Promediar el perfil, incluir el cambio de centrado y telescopar prueba (Tr).

Ponemos $m=\lfloor L^{1/4}\rfloor$ y $\bar F=m^{-1}\sum_{l=0}^{m-1} F_l$. De (MG), $\|F_l\|_4\le C\sqrt L$. Por interpolación,

$$
\mathbb{E}|\bar F-F_0|^2\le C m^{2/3}L^{2/3}\le C L^{5/6}.
$$

Por invariancia de los relojes ante traslaciones y (Un), para cada bit $e$ se tiene $\mathbb{E}|\partial_e\bar F|\le 2\exp(1)j/m$. En efecto, al trasladar de vuelta las $m$ configuraciones aparecen $m$ filas distintas de una misma banda. Por (En) y Jensen,

$$
\sum_e(\mathbb{E}|\partial_e\bar F|)^2\le C_K L/m,\qquad
\sum_e \mathbb{E}|\partial_e\bar F|^2\le C_K L.                       \tag{Bits}
$$

### 4.4. El ahorro logarítmico

Usamos el argumento de bajas frecuencias en el cubo de bits, en el espíritu del método de Benjamini, Kalai y Schramm, *First Passage Percolation Has Sublinear Distance Variance*, 2003. Para precisar la desigualdad basta la estimación elemental

$$
\|T_{1/\sqrt3} f\|_2\le\|f\|_{4/3},
$$

donde $T_r$ multiplica por $r^{|S|}$ cada coeficiente de Walsh de conjunto $S$. Por dualidad basta probar $\|T_{1/\sqrt3} f\|_4\le\|f\|_2$. En un bit se usa $\mathbb{E}(a+\epsilon d/\sqrt3)^4\le(a^2+d^2)^2$ con $\epsilon=\pm1$ equiprobable. Para la inducción se descompone en el último bit, se aplica esa desigualdad y la triangular en $L^2$ a la suma de los dos cuadrados. Los cilindros y el paso al límite en norma dan el resultado en el producto numerable.

Sea $f=\bar F$ y denotemos sus coeficientes por $\widehat f(S)$. Para todo entero $q\ge1$,

$$
\begin{aligned}
4\sum_{1\le|S|\le q}\widehat f(S)^2
&\le 3^q \sum_e\|T_{1/\sqrt3}\partial_e f\|_2^2\\
&\le 3^q\sum_e\|\partial_e f\|_1\|\partial_e f\|_2
\le C_K 3^q L/\sqrt m .
\end{aligned}
$$

El resto de la varianza es a lo sumo $(4q)^{-1}\sum_e\|\partial_e f\|_2^2$ por Parseval. Elegimos $q=\lfloor(\log m)/(4\log3)\rfloor$ para $L$ grande y volvemos de $\bar F$ a $F_0$. Esto demuestra (VarL).

### 4.5. Transferencia al límite de presión

Tomamos $L=\lceil b^{-1}\rceil$, $t=L^4$. Por Taylor, (MG) y (VarL), uniformemente para perfiles de diámetro a lo sumo $3t$,

$$
\log \mathbb{E} e^{bF_L(A)}
\le C b^2 L/\log L+C b^3 L^{3/2}
\le C' b^2 L/\log L .
$$

Para el resto se usa Cauchy–Schwarz, el sexto momento $O(L^3)$ que da (MG) y el momento exponencial a $2b$ de $|F_L|$. Arrancamos en una única fila y concatenamos losas de duración $L$. El desplazamiento máximo accesible $D_t$ es Poisson de media $t$ y no decrece durante la exploración. En $D_t\le 2t$ todos los perfiles de entrada tienen diámetro a lo sumo $2t$. Iterando la cota condicional desde la última losa y descartando en cada paso la restricción del extremo posterior se obtiene

$$
\mathbb{E}[e^{b F_t(\delta_0)}{\bf1}_{\{D_t\le2t\}}]
\le \exp\{C b^2 t/\log L\}.
$$

Por Jensen $W_t(\rho)-jt\le F_t(\delta_0)$, con $\delta_0$ el perfil de entrada que vale cero en cero y $-\infty$ en el resto. La suma de los momentos de los destinos accesibles se acota por el momento del máximo multiplicado dentro de la esperanza por $D_t+1$. En $D_t>2t$ usamos Cauchy–Schwarz, (MG) y la cola Poisson, con costo $\exp(-dt)$ tras centrar. Como $B_t(b,b\rho)\ge e^{tP(b,\rho)}$, queda

$$
\Delta_b(\rho)\le C b^2/\log L+t^{-1}\log(2t+2)
\le C' b^2/\log(1/b).
$$

Esto concluye la prueba de (SC). La convexidad y $\Delta_b\ge0$ dan también $0\le\partial_b P(b,\rho)-v(\rho)\le C b/\log(1/b)$, con derivada a pendiente fija.

## 5. La amplitud de la presión y la separación entre dos caminos

En esta sección se estiman cantidades a tiempo finito y la amplitud

$$
A(b,\lambda)=\lim_{t\to\infty} e^{-t\Phi(b,\lambda)} B_t(b,\lambda)
$$

de [D, secciones 1 y 2]. Usamos sus matrices $M_t=M_t(b,\lambda)$ en la exploración reflejada. A una marca de la fila $i$ corresponden las dos asignaciones simultáneas

$$
x_i\leftarrow e^b x_i,\qquad
x_{i+1}\leftarrow\max\{x_{i+1},e^{b+\lambda}x_i\}
$$

con las entradas anteriores a la derecha. Sea $S(x)=\sum_j x_j$, $x_*= \max_j x_j$ y $e_i$ el vector unitario. Entonces $\mathbb{E} S(M_t e_0)=B_t$, y $\mathbb{E}(M_t e_0)_*\le e^{t\Phi}$.

### 5.1. Cota superior por la última marca común

Para $0<d\le1$ escribimos

$$
\gamma_d=\Phi(b,\lambda)
-\Phi(b/2,\lambda/2-d)-\Phi(b/2,\lambda/2+d).
$$

En cada punto con $b>0$, $\gamma_d>0$ para $d$ suficientemente pequeño por la brecha estricta de [D]. Uniformemente para $0<b\le1$, $|\lambda|\le C_0$ y $\gamma_d>0$,

$$
\boxed{ A(b,\lambda)\le\sup_{t\ge0}e^{-t\Phi}B_t
\le C\,\frac{1+\log^+(1/\gamma_d)}d.}             \tag{Amp}
$$

Aquí y a continuación $C$ puede depender de $C_0$.

En efecto, sea $x=M_t e_0$ y sea $k<l$ un par de destinos viables. Dos óptimos hasta esos destinos comparten la primera marca y tienen una última marca común. En ella, si la fila es $i$, los caminos salen por $i$ e $i+1$ respectivamente. Si salieran por la misma fila, deberían volver a usar una marca común para separarse. No pueden intercambiar el orden después de separarse, porque para ello tendrían que encontrarse, y después usar una marca común para volver a separarse. La parte anterior a la marca común se acota por el máximo hasta dicha fila. Las continuaciones son óptimas y se certifican con listas disjuntas de marcas.

Sea $m_s(j)=\mathbb{E}\sqrt{(M_s)_{j0}}$, con valor cero para $j<0$. Usando la fórmula de Mecke para sumar sobre las marcas candidatas, y la desigualdad BK para las continuaciones de duración $s$, se obtiene

$$
\mathbb{E}\sqrt{x_k x_l}\le e^{b+\lambda/2}
\int_0^t\sum_i \mathbb{E}(M_{t-s})_{i0}
\,m_s(k-i)m_s(l-i-1)\,ds .
$$

En detalle, el factor indicado es el peso geométrico de la marca en las dos salidas. En la suma se conserva sólo la exigencia de óptimos disjuntos para las continuaciones. Se integra en sus dos niveles de peso y se aplica BK para sucesos crecientes en cada par de niveles, como en [D, sección 1]. Las dos losas a ambos lados de la marca son independientes después de la inserción de Mecke.

Pongamos $a(t)=e^{-t\Phi}B_t$. Al multiplicar por $e^{d(l-k)}$, sumar sobre $k<l$ y normalizar, las sumas de $m_s$ con pesos opuestos son $B_s(b/2,\lambda/2\pm d)$. Para estos parámetros $B_s\le C(1+s)e^{s\Phi}$ con la presión correspondiente. En efecto, para destinos hasta $D s$ se usa la cota del máximo y para los demás el corte factorial, con $D$ grande uniforme. Por tanto

$$
e^{-t\Phi}\mathbb{E}\sum_{k<l} e^{d(l-k)}\sqrt{x_k x_l}
\le C\int_0^t a(t-s)(1+s)^2e^{-s\gamma_d}\,ds.             \tag{Par}
$$

Para $N$ entero no negativo se tiene

$$
S(x)\le(2N+1)x_*+2\sum_{k<l,\ l-k>N}\sqrt{x_k x_l}.
$$

Basta mirar los sitios que distan más de $N$ del primer máximo y aparear cada uno con ese máximo. Al aplicar (Par), el término lejano normalizado está acotado por $C e^{-dN}(1+\gamma_d^{-3})\sup_{u\le t}a(u)$. Se toma $N=\lceil C_1(1+\log^+(1/\gamma_d))/d\rceil$ con $C_1$ grande para que el coeficiente sea menor que $1/2$. Tomando supremo en $[0,t]$ y absorbiendo se obtiene (Amp).

### 5.2. Cota inferior por comparación de columnas cercanas

Fijemos $\lambda=b\rho$, donde $c=v'(\rho)\in(0,1)$ existe. Para $b$ pequeño,

$$
\boxed{ A(b,b\rho)\ge c_1 b^{-1}. }
$$

Si además $v(\rho+u)\ge v(\rho)+cu+\kappa u^2$ para $|u|$ pequeño y algún $\kappa>0$, entonces

$$
\boxed{ A(b,b\rho)\ge c_2 b^{-3/2}\log(1/b)^{-1/2}. }            \tag{Ainf}
$$

Sólo se usa el lado inferior del contacto cuadrático de $v$.

Para un intervalo de $L$ sitios, escribamos $x^{(L)}$ para su indicador. Sea

$$
V(x)=\lim_{t\to\infty}\frac{\mathbb{E} S(M_t x)}{B_t},
$$

y sea $V^*$ el análogo para la transpuesta. Por [D, sección 2], con la observación siguiente para la transpuesta, existen estos límites para todo perfil no negativo de soporte finito. Son funcionales homogéneos, subaditivos, monótonos, invariantes por traslación, con $x_*\le V(x),V^*(x)\le S(x)$ y $\mathbb{E} V(M_s x)=e^{s\Phi}V(x)$, y lo mismo para $V^*$ con $M_s^{\mathsf T}$. Para la transpuesta las cotas de dispersión y de menores son las de [D]. En el paso de acoplamiento se congela asimismo en $-1,1$ y se repite el reloj cero. La coordenada cero se transforma por $x_0\mapsto e^b\max(x_0,e^\lambda x_1)$, las externas quedan independientes del número de repeticiones y el núcleo común es ahora una sola coordenada. El resto de la demostración de [D] se aplica sin cambios. Se tiene

$$
A\ge\frac{L}{V(x^{(L)}) V^*(x^{(L)})}.              \tag{BloA}
$$

En efecto, en el producto de dos losas independientes de duración $t$, agrupamos las filas de corte en bloques consecutivos de longitud $L$. Para cada destino el máximo sobre los bloques se acota por la suma, y en cada bloque el máximo del producto por el producto de los máximos. Al sumar en los destinos y promediar, el factor de la segunda losa es $\mathbb{E} S(M_t x^{(L)})$ para cada bloque. Promediando las $L$ fases de la partición, el factor de la primera es

$$
\frac1L\sum_{j\in\mathbb{Z}}\mathbb{E}\max_{j\le i<j+L}(M_t)_{i0}
=\frac1L\mathbb{E} S(M_t^{\mathsf T} x^{(L)})
$$

por traslación. Esto acota $B_{2t}$ por el producto de los dos factores. Dividir por $B_t^2$ y pasar al límite da (BloA).

Tomemos $T=b^{-2}/\log(1/b)$ y $L=\lfloor b^{-1}\rfloor$ en el primer caso, $L=\lfloor\sqrt{T/b}\rfloor$ en el segundo. Mostramos que ambos funcionales en (BloA) están acotados por una constante uniforme. Sea $I$ el intervalo original y $I'$ su ampliación en $L$ sitios a cada lado. Por la estimación puntual (Pto) de [C, sección 3], salvo un evento de probabilidad a lo sumo $C_q T^{-q}$ para cualquier $q$ fijado, se tiene

$$
C_q^{-1}e^{bT f(n/T)}\le (M_T)_{ki}\le C_q e^{bT f(n/T)},
\qquad n=k-i,\qquad f(u)=g(u)+\rho u ,
$$

simultáneamente para $i\in I'$ y $n/T$ en un compacto interior elegido alrededor de $c$. En efecto $b\sqrt{T\log(e+T)}$ está acotado y la unión es sobre un número polinómico de pares.

La función $f$ es cóncava, localmente Lipschitz y maximizada en $c$. En el segundo caso se tiene además $f(c)-f(u)\le C(u-c)^2$ localmente. Para verlo se minimiza $v(\rho+y)-(\rho+y)u$ en $y$. La cota cuadrática inferior y la convexidad fuerzan el mínimo en el entorno indicado si $u$ está cerca de $c$ y completar el cuadrado da la cota. En ambos casos, cuando $|n-cT|\le 3L$,

$$
bT[f(c)-f(n/T)]\le C.
$$

Si $|n-cT|>3L$ y $n/T$ permanece en un compacto algo menor, se puede mover $i$ hasta $L$ sitios hacia la posición que aproxima $n$ a $cT$, y $f$ sólo aumenta. Si $|n-cT|\le3L$, se puede igualmente mover $i$ hacia esa posición y continuar hasta completar $L$ pasos, manteniendo $|n-cT|\le3L$. Así, en el evento bueno, la contribución al máximo en $(M_T x^{(L)})_k$ de las entradas con $n/T$ en el compacto menor es a lo sumo

$$
\frac{C}{L}\sum_{i\in I'}(M_T)_{ki}.
$$

Por las propiedades de $V$, tras tomar esperanza y multiplicar por $e^{-T\Phi}$, el costo de este vector en $V$ es a lo sumo $C|I'|/L$.

El costo del evento malo se estima por $S$, Cauchy–Schwarz y la cota de cada segundo momento por $e^{T P(2b,\rho)}$. Como $P(2b,\rho)-2P(b,\rho)\le C b^2$ y hay $O(TL)$ pares centrales, tomando $q$ grande resulta $o(1)$ tras normalizar. Para las entradas fuera del compacto menor, si $|n/T-c|\ge\delta>0$, el cambio de pendiente $\rho\mapsto \rho\pm u$ con signo hacia $n/T-c$ y $u>0$ pequeño da

$$
e^{-T P(b,\rho)} \mathbb{E} (M_T)_{ki}\le
e^{-b u |n-cT|/2}
$$

para $b$ pequeño. Se usa $P(b,r)=bv(r)+O(b^2)$ y la derivabilidad en $\rho$. La suma en $n$ y en $i\in I$ es $o(1)$. Por la identidad propia de $V$, esto prueba $V(x^{(L)})\le C$. Todo el argumento para la transpuesta utiliza los mismos momentos y la estimación puntual para cada par, con $n=i-k$. Esto prueba (Ainf).

### 5.3. Una martingala exacta de pendientes

Para cada $a>0$ y $r\in\mathbb{R}$ definimos $H_a(r)$ como la solución positiva de

$$
\boxed{P(a,r)=P(a/2,r-H_a(r))+P(a/2,r+H_a(r)).}             \tag{Um}
$$

Es única. El lado derecho es par y convexo en el desplazamiento, parte estrictamente por debajo de $P(a,r)$ por la brecha de [D] y tiende a infinito por $P(a/2,u)\ge(a/2)v(u)$ y $v(u)\ge 1+u^+$. Por continuidad y unicidad, $H_a(r)$ depende continuamente de los parámetros en $a>0$. En los parámetros $(a,ar)$, la cantidad $a H_a(r)/2$ es exactamente el umbral de $d$ para el cual la brecha $\gamma_d$ de (Amp) cambia de signo.

Sean $a_j=2^{-j}b$, $R_0=\rho$ y

$$
R_{j+1}=R_j+\epsilon_{j+1}H_{a_j}(R_j),
$$

con signos equiprobables independientes. Tanto $R_j$ como $P(a_j,R_j)/a_j$ son martingalas, por (Um). Paramos ambas en $\tau=\inf\{j\ge0:|R_j-\rho|\ge\delta\}$ para $\delta>0$ fijo. Las dos martingalas paradas son acotadas uniformemente en $b$ pequeño. En efecto, mientras $R_j$ está en el intervalo, $P(a_j,R_j)/a_j$ es uniformemente acotado. Cada uno de los dos posibles valores en el paso siguiente es no negativo y no supera el doble de esa cota. La desigualdad $P(a,u)/a\ge1+u^+$ acota por arriba la rama con el signo positivo. Como $R_j$ está acotada antes de salir, esto acota $H_{a_j}(R_j)$ y las posiciones a la salida por ambos lados.

Sea $R_\infty^*$ el límite de la primera martingala parada. Para $c\in\partial v(\rho)$ escribimos $q(u)=v(u)-v(\rho)-c(u-\rho)$. La convergencia uniforme de $P(a,\cdot)/a$ hacia $v$ en compactos a medida que $a\downarrow0$ y la ortogonalidad de los incrementos dan

$$
\begin{aligned}
\frac{\Delta_b(\rho)}b
&=\mathbb{E} q(R_\infty^*)+
\mathbb{E}\!\left[{\bf1}_{\{\tau<\infty\}}
\frac{\Delta_{a_\tau}(R_\tau)}{a_\tau}\right],\\
\mathbb{E} (R_\infty^*-\rho)^2&=\mathbb{E}\sum_{j<\tau}H_{a_j}(R_j)^2.
\end{aligned}                                                     \tag{MarP}
$$

El segundo término de la primera línea se acota por $Cb\,\mathbb{P}(\tau<\infty)\le Cb\delta^{-2}\mathbb{E}(R_\infty^*-\rho)^2$, por la cota cuadrática para el exceso y la definición de la salida. Si en $\rho$ vale el contacto cuadrático bilateral (Q), por convexidad y acotación del rango visitado la función $q(u)$ queda entre dos múltiplos positivos de $(u-\rho)^2$ en dicho rango. Obtenemos

$$
\boxed{\Delta_b(\rho)\asymp b\,\mathbb{E}\sum_{j<\tau} H_{a_j}(R_j)^2.}    \tag{VarP}
$$

En particular, para el orden cúbico basta que $H_a(r)\le C a$ localmente de manera uniforme y $H_b(\rho)\ge c_1 b$. Una cota inferior sobre $v$ por su tangente más una parábola basta para deducir la correspondiente cota inferior de (VarP), y lo mismo vale para el lado superior usando una parábola superior.

Si $v$ admite desarrollo de segundo orden en $\rho$ y

$$
H_a(r)/a\longrightarrow\alpha
\quad\text{cuando }(a,r)\to(0,\rho),
$$

con $\alpha$ finito, se obtiene incluso

$$
\lim_{b\downarrow0}\frac{\Delta_b(\rho)}{b^3}
=\frac23 v''(\rho)\alpha^2.              \tag{CoefH}
$$

En efecto, el límite conjunto implica una cota $H_a(r)\le C a$ en una ventana fija. Para $b$ pequeño el desplazamiento total es a lo sumo $2 C b$, de modo que no hay salida de esa ventana. La suma en (MarP) dividida por $b^2$ converge a $\sum_{j\ge0}4^{-j}\alpha^2=4\alpha^2/3$. Se aplica el desarrollo de $q$ en $\rho$. En particular $\alpha=\chi/4$ daría el coeficiente $v''(\rho)\chi^2/24$. La identificación de $\alpha$ queda abierta.

### 5.4. De la amplitud a cotas para el exceso de presión

La cota (Amp) da un criterio para mejorar el exponente de la cota superior. Supongamos que $v$ admite una tangente superior cuadrática en $\rho$, es decir, $v(\rho+u)\le v(\rho)+cu+C u^2$ para $|u|$ pequeño. Si para algún $p>1$, en un entorno de $\rho$, $A(b,br)\ge c_1 b^{-p}$ para $b$ pequeño, uniformemente en $r$, entonces

$$
\Delta_b(\rho)\le C b^{2p-1}\log^2(1/b).             \tag{ExA}
$$

En particular, una cota inferior para la amplitud de orden $b^{-2}$ bastaría para la cota cúbica superior con pérdida de dos logaritmos. La cota (Ainf) por sí sola no alcanza ese orden.

En efecto, se toma $d=M b^p\log(1/b)$ y $p'>2p-1$ fijo. Por (Amp), si $M$ es suficientemente grande, se tiene $\gamma_d\le b^{p'}$ en los parámetros $(b,br)$ del entorno. De lo contrario, $A\le C(1+p'\log(1/b))/d<c_1 b^{-p}$. Se usa ahora la misma martingala de pendientes con desplazamientos deterministas $2d_j/a_j$, donde $d_j=M a_j^p\log(1/a_j)$. La suma de desplazamientos es $O(b^{p-1}\log(1/b))=o(1)$, de modo que todas las pendientes quedan en el entorno. Por la cota de $\gamma_{d_j}$, cada paso de $P(a_j,R_j)/a_j$ pierde en media condicional a lo sumo $a_j^{p'-1}$. Al pasar al límite,

$$
\frac{\Delta_b(\rho)}b\le C\mathbb{E}(R_\infty-\rho)^2+
\sum_{j\ge0}a_j^{p'-1}
\le C b^{2p-2}\log^2(1/b).
$$

Aquí sólo se usa la parábola en la pendiente inicial.

Hay también una versión integrada que prescinde del contacto cuadrático. Supongamos, para $1<p\le2$, que $A(b,br)\ge c_1 b^{-p}$ salvo en un subconjunto de un intervalo compacto $K$ de medida a lo sumo $C b^{2p-3}$ para cada $b$ suficientemente pequeño. Entonces para todo intervalo compacto $K'$ interior a $K$,

$$
\int_{K'}\Delta_b(r)\,dr\le C b^{2p-1}\log^2(1/b).
$$

En efecto, sobre el conjunto excepcional se tiene siempre $\gamma_{d_j}\le P(a_j,r)-2P(a_j/2,r)\le C a_j^2$ por convexidad en la pendiente y la cota cuadrática del exceso. Como las traslaciones de $R_j$ respecto del punto inicial sólo dependen de los signos y de $b$, al integrar en el punto inicial la pérdida adicional para la presión dividida por $a_j$ es a lo sumo $C a_j^{2p-2}$. En el último paso se usa que $R_\infty-r$ es simétrica y que para cada desplazamiento pequeño $u$,

$$
\int_{K'}[v(r+u)+v(r-u)-2v(r)]\,dr\le C u^2.
$$

Esto se sigue integrando la medida de segunda derivada de $v$ contra el núcleo triangular como en (Quin).

**Cota superior para la amplitud fuera de un conjunto pequeño.** Como aplicación incondicional de (Quin), para cada intervalo compacto $K$, cada $0<z\le1$ y $b$ pequeño se tiene

$$
\left|\left\{r\in K:A(2b,2br)>C_K z^{-1} b^{-3}\ell_z^2
\right\}\right|\le C_K z.           \tag{ColA}
$$

En efecto, fuera de un conjunto de medida a lo sumo $C_K z$ tenemos $D_{b,z}(r)\le 1/z$ por la cota integral de $D_{b,z}$. Tomemos $d=b h$, con $h=\eta z b^2/\ell_z$ como en (Quin). Para los parámetros $(2b,2br)$,

$$
\gamma_d= G_b(r)-b h^2 D_{b,z}(r)\ge c z b^5/\ell_z^2.
$$

La cota (Amp) da (ColA) pues $\log^+(1/\gamma_d)\le C\ell_z$.

## 6. La interfaz al acercarse al parámetro cero

Fijamos una pendiente $\rho$ y escribimos $P=P(b,\rho)$, $v_0=v(\rho)$, $f(x)=1+x^+$. Tomamos $b>0$ en el régimen en que $0<\partial_\lambda\Phi(b,b\rho)<1$. Esta condición es automática para $b$ pequeño si $v$ es diferenciable en $\rho$ con derivada interior, por convergencia de las pendientes de las funciones convexas $r\mapsto P(b,r)/b$. Usamos la ley de interfaz $\nu_b$ de [D, sección 7], con $h_0=0$, $\eta_i=h_{i-1}-h_i$. Si $(\tau_j h)_i=h_{i+j}-h_j$ y $W_j=\exp\{b(h_j+\rho j)\}$, las dos identidades de [D] son

$$
\mathbb{E}_{\nu_b}[W_j F(\tau_j h)]=\mathbb{E}_{\nu_b}F(h),\qquad
\mathbb{E}_{\nu_b}[e^{b h_0(t)-tP}F(\widehat h(t))]=\mathbb{E}_{\nu_b}F(h).
\tag{N1}
$$

En la segunda identidad se inicia OSBD con perfil $h$, se promedian también los relojes futuros independientes y se reancla el perfil final en cero para obtener $\widehat h(t)$.

### 6.1. Convergencia local y primer momento

Se tienen las identidades exactas

$$
\mathbb{E}_{\nu_b} e^{b\eta_0}=e^{b\rho},\qquad
\mathbb{E}_{\nu_b}(e^{b f(\eta_0)}-1)=P.                    \tag{N2}
$$

La primera usa $j=-1$ en (N1). Para derivar en tiempo cero la segunda identidad de (N1) con $F=1$, el número máximo $M$ de marcas cobrables desde el extremo tiene cola a lo sumo $(2t)^m/m!$ a nivel $m$. En $M=m$ se acota $e^{b h_0(t)}$ por $e^{bm}\sum_{k=0}^m e^{b h_{-k}}$. Tras promediar el perfil se ve que $M\ge2$ aporta $O_b(t^2)$. Con una marca se cobra $f(\eta_0)$.

Para $X_b=(e^{b\eta_0}-1)/b$, de (N2) se sigue

$$
\mathbb{E} X_b^+=\frac{e^{-b}(1+P)-1}{b}\longrightarrow v_0-1,\qquad
\mathbb{E} X_b^-=\mathbb{E} X_b^+-(e^{b\rho}-1)/b\longrightarrow v_0-1-\rho .
\tag{N3}
$$

Luego las leyes de $\eta_0$ son ajustadas al tender $b$ a cero. En efecto, para cada $K>0$ la cota de Markov a nivel $(1-e^{-bK})/b$ da un límite superior $O(1/K)$. El cambio de raíz en (N1) muestra que $\mathbb{E}|W_{i+1}-W_i|=\mathbb{E}|W_{-1}-1|\le Cb$, por (N3). En particular

$$
\mathbb{E}|W_j-1|\le Cb|j|,\qquad
d_{\mathrm{TV}}((\tau_j)_*\nu_b,\nu_b)\le Cb|j|.                  \tag{N4}
$$

Se obtiene ajuste de las configuraciones en el producto numerable y todo límite es invariante por traslaciones. La distancia en variación total entre la ley a tiempo $t$ sin peso y $\nu_b$ es a lo sumo $1-e^{-tP}$, pues $h_0(t)\ge0$. La propiedad de Feller por cono finito implica invariancia temporal del límite.

Sea $\pi$ uno de esos límites. Por (N3) y truncación, $j=\mathbb{E}_\pi f(\eta_0)\le v_0$ y $j-r\le v_0-\rho$, donde $r=\mathbb{E}_\pi\eta_0$. Si $c\in\partial v(\rho)\cap(0,1)$, el principio variacional de [A] da

$$
v_0-c\rho\le v(r)-cr\le j-cr=(1-c)j+c(j-r)\le v_0-c\rho .
$$

Así $r=\rho$, $j=v_0$ y en (N3) ambas medias coinciden con las de las partes positiva y negativa de $\eta_0$ en el límite. En particular las variables $X_b$ son uniformemente integrables a lo largo de toda sucesión que tiende a cero. Si $\rho$ es el único minimizador de $v(r)-cr$, [A] identifica $\pi$ con el único equilibrio de densidad determinista $\rho$, que denotamos por $\mu$. La convergencia en toda ventana finita es en variación total por discreción. Hasta aquí no se ha usado curvatura.

### 6.2. Cotas cuantitativas bajo contacto cuadrático

Suponemos ahora la condición (Q) de [C],

$$
\kappa a^2\le v(\rho+a)-v_0-ca\le K a^2,\qquad
|a|\le a_0,\qquad 0<c<1,\qquad\kappa>0 .
$$

Las constantes siguientes son independientes de $b$ pequeño. Con $X_n=h_n+\rho n$, para $n\ne0$ y $z\ge C\sqrt b\,|n|$ se tiene

$$
\boxed{\mathbb{P}_{\nu_b}(|X_n|>z)
\le C(1+|n|)^2\exp\{-d\min(z^3/|n|^2,z)\}.}                \tag{N5}
$$

Además, para $I_R=[-R,R]\cap\mathbb{Z}$, $R\ge1$, se obtiene

$$
\boxed{d_{\mathrm{TV}}((\nu_b)_{I_R},\mu_{I_R})
\le C R\sqrt{b\log(1/b)}.}                       \tag{N6}
$$

Aquí las marginales son de gradientes. En particular (N5) da momentos exponenciales uniformes en ventanas fijas. La restricción en $z$ permite un desplazamiento sistemático de la interfaz.

**Densidades en los relojes.** Sobre el perfil inicial de ley $\nu_b$ y los relojes independientes en $[-T,0]$ introducimos la ley $\mathbb{Q}^x_T$ de densidad $\exp\{b(h_x(0)+\rho x)-TP\}$, con las alturas iniciales ancladas en cero en $-T$. Es una probabilidad por (N1). La ley del perfil final reanclado es $W_x\nu_b$, y por ello $d_{\mathrm{TV}}(\mathbb{Q}^x_T,\mathbb{Q}^0_T)\le Cb|x|$. En los relojes de la losa final $[-s,0]$, $s\le T$, su densidad $L_s^x$ es independiente de $T$, por la segunda fórmula de (N1) aplicada a la losa anterior. Más precisamente, si $A_s^x(i)$ es el premio óptimo desde $i$ hasta $x$ en esa losa,

$$
L_s^x=e^{-sP+b\rho x}\mathbb{E}_{\nu_b}
\exp\{b\max_i(A_s^x(i)+h_i)\}.
$$

Es una martingala al revelar los relojes hacia atrás. Cada marca de la fila $i$ multiplica esta densidad por un factor $1+D_i$, con $D_i\ge0$ y $\sum_i D_i=P$. En efecto, los premios sólo aumentan y la suma de los incrementos relativos compensa la deriva $-P$ del factor determinista. Se puede obtener también derivando la identidad propia desde cada perfil de soporte finito, por el mismo corte factorial que en (N2). En particular para $p\ge2$, $pP\le1$,

$$
\mathbb{E}(L_s^x)^p\le\exp(Cp^2 b^2s).                                \tag{N7}
$$

Basta compensar los saltos de la potencia usando $(1+D_i)^p-1-pD_i\le C p^2 D_i^2$, $\sum_i D_i^2\le P^2$ y $P\le Cb$. Se localiza en número de marcas y tamaño de la densidad, y se retira la localización por Fatou. La estimación vale también para $p=2$ con $\mathbb{E}(L_s^x-1)^2\le e^{C b^2s}-1$.

**Encaje con la raíz en un extremo.** Para $x<y$, $n=y-x$, llamamos $Y_s^r(x,y)$ a la diferencia de alturas de $x$ y de $y$ desde el perfil $\lfloor-ri+U\rfloor$ a tiempo $-s$, con fase uniforme independiente. Escribimos $Y(x,y)=h_x(0)-h_y(0)$ para el perfil de la interfaz evolucionada. Si $A\sqrt b\le a\le a_0$ con $A$ suficientemente grande, $s a^4\ge1$, $n\le\kappa as/4$, hay un horizonte $T\ge s$ tal que

$$
\begin{aligned}
\mathbb{Q}^x_T\{Y(x,y)>Y_s^{\rho+a}(x,y)\}
&\le C(1+s)^2e^{-dsa^4},\\
\mathbb{Q}^y_T\{Y(x,y)<Y_s^{\rho-a}(x,y)\}
&\le C(1+s)^2e^{-dsa^4}.
\end{aligned}\tag{N8}
$$

Para la prueba usamos la comparación de dos horizontes de [C, sección 4] con redondeo como en [D, sección 8]. Se eligen $\theta\in(0,1)$ pequeño y $L$ entero fijo grande con $L\theta^4\ge2$. Sean $s_j=L^js$, $a_j=\theta^j a$, $J$ el último índice con $a_J\ge A\sqrt b$ y $T=s_J$. Para cada $j<J$ las diferencias $Y$ a tiempos $s_j,s_{j+1}$ se ordenan en el sentido

$$
Y_{s_j}^{\rho-a_j}\le Y_{s_{j+1}}^{\rho-a_{j+1}},\qquad
Y_{s_j}^{\rho+a_j}\ge Y_{s_{j+1}}^{\rho+a_{j+1}}
$$

salvo probabilidad ordinaria $C(1+s_j)^2e^{-ds_j a_j^4}$. Se usa $n\le\kappa a_j s_j/4$ y se absorbe el error de dos unidades del redondeo en la tolerancia de orden $s_j a_j^2$, aumentando la constante para valores acotados. Por Cauchy–Schwarz y (N7) el costo del cambio de ley en esta capa es a lo sumo $\exp(Cb^2s_{j+1})$ por la raíz de la probabilidad anterior. Como $a_j^4\ge A^4 b^2$, se absorbe dicho costo tomando $A$ grande.

En el último horizonte, bajo $\mathbb{Q}_T^x$, el desplazamiento $m$ del óptimo de la interfaz desde $x$ satisface

$$
\mathbb{Q}_T^x\{|m-cT|>\kappa a_J T/4\}
\le C(1+T)\exp(-d bT a_J^2).                          \tag{N9}
$$

En efecto, para cada candidato $m$ el peso del evento en que ese candidato gana se acota integrando su propia exponencial sobre el perfil inicial. Por (N1) queda $e^{-TP}\mathbb{E} e^{b(H(T,m)+\rho m)}$. Para $m-cT>\kappa a_J T/4$ reemplazamos $\rho$ por $\rho+\alpha a_J$ con $\alpha>0$ pequeño. El momento del candidato a la nueva pendiente es a lo sumo $\exp(TP(b,\rho+\alpha a_J))$ por la cota del máximo. Usando $P(b,r)\le b v(r)+C b^2$ de [B], $P\ge b v_0$ y (Q), el exponente queda a lo sumo

$$
T(Cb^2+bK\alpha^2 a_J^2-b\alpha\kappa a_J^2/4).
$$

Es a lo sumo $-dbT a_J^2$ por elección de $\alpha$ y después de $A$. Para el otro signo se usa $-\alpha$. Se suma hasta $3T$ y para $m>3T$ se aplica Cauchy–Schwarz a cada candidato con el momento a parámetro $2b$ y la cola de Poisson de la accesibilidad, dando $Ce^{-dT}$ en total. El mismo razonamiento vale con raíz $y$.

Por (Q) y la concentración (Gauss) de [C] en las pendientes $\rho,\rho\pm a_J$, el óptimo del perfil lineal redondeado de pendiente $\rho+a_J$ desde $y$ tiene desplazamiento al menos $(c+3\kappa a_J/4)T$ salvo probabilidad $C(1+T)^2e^{-dTa_J^4}$. Para el signo menos desde $x$ la cota es superior con $c-3\kappa a_J/4$. Se transfiere por (N7). Como $a_J<A\sqrt b/\theta$, el exponente $bT a_J^2$ de (N9) es al menos $\theta^2 T a_J^4/A^2$. La separación de los orígenes fuerza el cruce y el intercambio de tramos con el óptimo de la interfaz, obteniéndose las dos comparaciones finales. Sumando los fallos se usa $s_j a_j^4\ge 2^j s a^4$. Esto demuestra (N8).

**Colas de las diferencias.** Para $n=y-x$, $z\ge C\sqrt b\,n$, tomamos $a=\min(a_0,z/(4n))$, $s=C_0\max(n/a,z,1)$. Podemos suponer $sa^4\ge1$ y $z$ mayor que una constante, pues en caso contrario (N5) se obtiene ampliando la constante. Bajo $\mathbb{Q}_T^x$ la diferencia $Y(x,y)$ excede $\rho n+z$ sólo con probabilidad a lo sumo

$$
C(1+s)^2\{\exp(-dsa^4)+\exp(-d\min(z^2/s,z))\}.
$$

En efecto se usa (N8), la concentración de los dos extremos del perfil redondeado y (N7). El costo $\exp(Cb^2s)$ se absorbe ya que $z/s\ge c_1 a^2$ y $a\ge A\sqrt b$, aumentando $A$ si hace falta. La cota opuesta vale bajo $\mathbb{Q}_T^y$. En el evento superior $W_y\le W_x$ y en el inferior $W_x\le W_y$ para el perfil final. Por tanto ambas cotas valen con cualquiera de las dos raíces. Tomando uno de los dos extremos en cero se obtiene (N5), pues si $z\le n$ los exponentes dominan $d'z^3/n^2$ y $s\le Cn^2/z$, y si $z\ge n$ dominan $d'z$ y $s\le Cz$. Los factores polinómicos se absorben reduciendo el exponente cuando éste supera un múltiplo grande de $\log(2+n)$ y usando la cota trivial en el resto.

**Comparación de las leyes locales.** Escribimos $\ell=\log(1/b)$, $S\asymp 1/(b^2\ell)$ y tomamos $S$ en una malla geométrica de razón dos con primer término entero $s_0$ grande fijo. Para cada $s$ de la malla hasta $S$, sea $a(s)=(M\log s/s)^{1/4}$ con $M$ grande fijo. Aumentamos $s_0$ para que $a(s)\le a_0$. Definimos el vector $Z_s$ de gradientes en $I_R$ desde la pendiente redondeada $\rho-a(s)$ en tiempo $-s$, usando fases independientes para horizontes distintos. Por la estimación (Cop) de [D, sección 8], en el acoplamiento de relojes ordinarios con el equilibrio $\mu$ se tiene

$$
\mathbb{P}\{Z_s\ne\eta_{I_R}(0)\}\le CRa(s),\qquad
\mathbb{P}\{Z_s\ne Z_{s/2}\}\le CRa(s)
$$

para la segunda cota siempre que $s>s_0$. Podemos usar la misma realización estacionaria para ambos tiempos y basta una unión de los errores.

Tomamos $T$ de (N8) para $s=S$, $a=a(S)$, de modo que $a(S)\asymp\sqrt{b\ell}$. En $\mathbb{Q}_T^0$ la ley del gradiente final es $\nu_b$. Comparando en cada sitio con (N8) y pagando el cambio de raíz por (N4), el vector queda entre ambos comparadores con error $O(RS^{-2}+b R^2)$, si $M$ es grande. El valor de $M$ se elige después de las constantes de (N8). En los relojes ordinarios los comparadores difieren en un sitio fijo con probabilidad $O(a(S))$. Esto se deduce de (EncS) de [D] y de que su diferencia tiene media $2a(S)$, valores enteros y parte negativa sólo en el fallo de encaje, controlada por Cauchy–Schwarz y los segundos momentos de orden $O(S^2)$. El mismo orden de probabilidad vale en $\mathbb{Q}_T^0$, aplicando Hölder con $p=\ell$ a $L_S^0$ y usando (N7), pues $p b^2 S=O(1)$ y $a(S)^{-1/p}=O(1)$. Así

$$
\mathbb{Q}_T^0\{Z_S\ne\eta_{I_R}(0)\}\le C(R a(S)+bR^2).
$$

Queda comparar $Z_S$ bajo los dos ambientes de relojes. Para $s$ en la malla se cumple

$$
\mathbb{P}\{|\log L_s^0|>C_2 b\sqrt{s\log s}\}\le C s^{-6}.           \tag{N10}
$$

La prueba de (N7) da también $\mathbb{E}(L_s^0)^{-p}\le e^{Cp^2 b^2s}$ para $p\ge2$, pues $(1+D)^{-p}-1+pD\le p(p+1)D^2/2$ si $D\ge0$. Se aplica Markov a ambos signos con $p=\sqrt{\log s}/(b\sqrt{s})$, tomando $s_0$ y $C_2$ suficientemente grandes. Entonces $pP\le1$, $p\ge2$ para $b$ pequeño y $b\sqrt{s\log s}$ permanece acotado hasta $S$. Dado $|F|\le1$, ponemos $U_s=F(Z_s)-F(Z_{s/2})$. En el evento favorable de (N10) se usa $|L_s^0-1|\le C b\sqrt{s\log s}$ y la cota de probabilidad de que los dos vectores difieran. En su complemento se usa $\|L_s^0-1\|_2\le C b\sqrt s$. Por tanto

$$
|\mathbb{E}[(L_s^0-1)U_s]|
\le C R a(s)b\sqrt{s\log s}+C b s^{-5/2}.
$$

Sumamos por telescopio desde $s_0$, donde el error es $O(b)$ por Cauchy–Schwarz. Como las densidades restringidas a los distintos horizontes son consistentes, resulta

$$
|\mathbb{E}_{\mathbb{Q}_T^0}F(Z_S)-\mathbb{E} F(Z_S)|
\le C b + C R b S^{1/4}(\log S)^{3/4}
\le C R\sqrt{b\ell}.
$$

El término $bR^2$ de la comparación anterior es admisible si $R\sqrt{b\ell}\le1$, y en caso contrario (N6) es trivial. Esto termina la prueba de las dos estimaciones.

### 6.3. El sesgo de primer orden y el término que queda por estimar

Sea $\sigma^2=\operatorname{Var}_\mu(\eta_0)$, $m_2=\mathbb{E}_\mu f(\eta_0)^2$ y $r_b=\sqrt b\,(\log(1/b))^{5/2}$. Por (N5) y (N6), la diferencia de los segundos momentos bajo $\nu_b$ y $\mu$ de $\eta_0,\eta_1$ y $f(\eta_0)$ es $O(r_b)$. Basta truncar a un múltiplo grande de $\log(1/b)$ y usar la cola exponencial en ambas leyes. La misma conclusión vale para los momentos centrados en constantes fijas. Como $\mathbb{E}_{\nu_b} e^{b(\eta_0-\rho)} =\mathbb{E}_{\nu_b} e^{-b(\eta_1-\rho)}=1$, el desarrollo de Taylor con resto uniforme da

$$
\mathbb{E}_{\nu_b}\eta_0=\rho-\tfrac b2\sigma^2+O(b r_b),\qquad
\mathbb{E}_{\nu_b}\eta_1=\rho+\tfrac b2\sigma^2+O(b r_b).
\tag{N11}
$$

Asimismo, por (N2),

$$
\Delta_b(\rho)
=b\big(\mathbb{E}_{\nu_b}f(\eta_0)-v_0\big)
+\tfrac12 b^2 m_2+O(b^2 r_b).            \tag{N12}
$$

Ya la cota $0\le\Delta_b(\rho)\le e^{bv_0}-1-bv_0$ implica

$$
\tfrac12\operatorname{Var}_\mu(f(\eta_0))-C r_b
\le\frac{v_0-\mathbb{E}_{\nu_b}f(\eta_0)}b
\le\tfrac12 m_2+C r_b .
$$

La varianza es positiva. Si $f$ fuese constante, por $v_0>1$ la ley de cada gradiente estaría concentrada en un único valor positivo, incompatible con el reinicio a $-1$ en una marca de la fila. En particular la disminución media de corriente en la raíz es de orden lineal. Por (SC) se obtiene de hecho el sesgo de primer orden

$$
\boxed{\mathbb{E}_{\nu_b} f(\eta_0)
=v_0-\tfrac12 b m_2+O(b/\log(1/b)).}
$$

Aquí se usa que (Q) implica (Geom).

Para retener exactamente la precisión cúbica, ponemos

$$
U_b=\mathbb{E}_{\nu_b}\big[f(\eta_0)+\tfrac b2f(\eta_0)^2\big],
\qquad m_3=\mathbb{E}_\mu f(\eta_0)^3 .
$$

La integrabilidad exponencial uniforme y la convergencia local dan

$$
\boxed{\displaystyle
\frac{\Delta_b(\rho)}{b^3}
=\frac{U_b-v_0}{b^2}+\frac{m_3}{6}+o(1).}                 \tag{N13}
$$

En esta formulación basta una estimación de segundo orden para un observable en la raíz de la interfaz. El control de variación total de (N6) por sí solo no proporciona esa precisión.

## 7. El umbral de separación como exponente espacial de la interfaz

El umbral de (Um) admite una interpretación que sólo usa observaciones de la interfaz. Supondremos $b>0$, $\lambda=br$ y $0<\partial_\lambda\Phi(b,\lambda)<1$. Sea $\nu=\nu_{b,r}$ la ley de [D, sección 7] y sean

$$
W_i(t)=e^{b h_i(t)+\lambda i},\qquad
W_i=W_i(0),\qquad h_0(0)=0,\qquad \phi=\Phi(b,\lambda).
$$

Se mantienen las alturas sin reanclar durante la evolución. Para $0<q<1$ definimos

$$
K_q(m)=\mathbb{E}_\nu W_m^q,\qquad m\in\mathbb{Z}.
$$

**Teorema.** Sea $d_q>0$ la única solución positiva de

$$
\Phi((1-q)b,(1-q)\lambda-d_q)+
\Phi(qb,q\lambda+d_q)=\phi .                                     \tag{RaQ}
$$

Entonces

$$
\boxed{\lim_{m\to\infty}-\frac{\log K_q(m)}m=d_q,\qquad
d_{1/2}=\frac{b H_b(r)}2 .}                       \tag{Afin}
$$

Si $\nu_m$ es la ley de la interfaz trasladada y reanclada por $\tau_{-m}$, se tiene $d\nu_m/d\nu=W_m$. En particular, $K_{1/2}(m)$ es la afinidad de Hellinger entre ambas leyes. También, con $d_{\mathrm{TV}}$ definido por el supremo en sucesos,

$$
\lim_{m\to\infty}-\frac1m\log\{1-d_{\mathrm{TV}}(\nu,\nu_m)\}
=\max_{0<q<1}d_q.                               \tag{Sol}
$$

Estos límites espaciales se toman a $b$ fijo.

### 7.1. Dos trayectorias y el decaimiento de la afinidad

Por la identidad de cambio de raíz de [D], $\mathbb{E}_\nu[W_m F(\tau_m h)]=\mathbb{E}_\nu F(h)$, lo que prueba la afirmación sobre la densidad. Esa identidad y la identidad de semigrupo de la misma referencia implican, para todo $s\ge0$,

$$
\mathbb{E} W_i(s)=e^{s\phi},\qquad
\mathbb{E}[W_i(s)^{1-q}W_j(s)^q]=e^{s\phi}K_q(j-i),\qquad
K_q(-m)=K_{1-q}(m).
\tag{DosR}
$$

En efecto, la segunda expresión es homogénea de grado uno en los pesos. Se extrae $W_0(s)$ para usar la identidad de semigrupo y luego $W_i$ para cambiar la raíz inicial. En particular $K_q(m)\le1$ por Hölder.

Pongamos $\phi_-(d)=\Phi((1-q)b,(1-q)\lambda-d)$, $\phi_+(d)=\Phi(qb,q\lambda+d)$ y $\gamma(d)=\phi-\phi_-(d)-\phi_+(d)$. Se tiene $\gamma(0)>0$ por convexidad sobre la semirrecta de pendiente $r$ y la brecha estricta en el punto medio. En efecto, la igualdad con la cuerda en cualquier punto interior forzaría afinidad en todo el segmento. Como $\phi_-+\phi_+$ es convexa y diverge a $+\infty$ cuando $d\to+\infty$, existe una única raíz positiva y en ella $(\phi_-+\phi_+)'(d_q)>0$. Para $q=1/2$ se reconoce (Um).

Evolucionamos la interfaz hasta tiempo $t$ y consideramos las trayectorias óptimas hacia $0$ y $m>0$. Denotamos por

$$
p_{u,a}(k)=\mathbb{E} e^{a(H(u,k)+r k)}
$$

el momento de un tramo de desplazamiento $k$, con valor cero si $k<0$. Si las trayectorias no tienen ningún punto común, sus tramos de relojes admiten certificados disjuntos. Acotamos por la suma sobre sus dos orígenes. Para cada par, los pesos iniciales promediados con exponentes $1-q,q$ dan a lo sumo uno por (DosR) y los relojes futuros son independientes del perfil. BK en los niveles de ambos premios da como cota para esta contribución a $\mathbb{E}[W_0(t)^{1-q}W_m(t)^q]$

$$
B_t((1-q)b,(1-q)\lambda) B_t(qb,q\lambda).
$$

Al multiplicar por $e^{-t\phi}$ este término tiende a cero por $\gamma(0)>0$.

En el otro caso hay un último punto de separación. En la dinámica física esto ocurre cuando suena $i+1$, el primer camino permanece en $i$ y el segundo avanza de $i$ a $i+1$. Tras separarse no pueden intercambiar el orden sin encontrarse. Si faltan $u$ unidades de tiempo, el producto de pesos hasta la separación, con los exponentes indicados, queda acotado por $W_i((t-u)-)e^{q(b+\lambda)}$. Las continuaciones deben ser óptimas entre sus extremos y no compartir marcas. Se suma sobre el reloj separador por la fórmula de Mecke, como en (Par), y se aplica BK en el futuro de la marca insertada. Así, después de normalizar, esta parte se acota por

$$
e^{q(b+\lambda)}
\int_0^t e^{-u\phi}\sum_i
p_{u,(1-q)b}(-i)\,p_{u,qb}(m-i-1)\,du .
$$

Para $0<d<d_q$, al multiplicar por $e^{dm}$ la suma interior es a lo sumo

$$
e^d B_u((1-q)b,(1-q)\lambda-d)\,B_u(qb,q\lambda+d).
$$

En efecto los dos desplazamientos difieren en $m-1$. La integral hasta infinito converge por $\gamma(d)>0$. Dejando $t\to\infty$ en (DosR) resulta $K_q(m)\le C_d e^{-dm}$. Así queda demostrado el límite inferior de $-m^{-1}\log K_q(m)$.

### 7.2. La desigualdad inversa por origen común

Para $k_+\ge k_-\ge0$, evaluamos en las dos trayectorias desde el mismo sitio cero hasta $k_-$ y $k_+$ durante un tiempo $s$. Por (DosR), $W_0=1$ y asociación de las funciones crecientes de los relojes,

$$
K_q(k_+-k_-)\ge e^{-s\phi}\,
p_{s,(1-q)b}(k_-)\,p_{s,qb}(k_+).
\tag{Orig}
$$

No se requiere que los caminos sean disjuntos para esta cota. La asociación se obtiene, por ejemplo, aproximando por celdas de Bernoulli y truncando los pesos antes del paso al límite.

Sean $c_\pm$ las derivadas en la segunda variable de $\Phi$ en los dos parámetros de (RaQ), con el signo correspondiente. Se tiene $c_+-c_-=(\phi_-+\phi_+)'(d_q)>0$. Podemos elegir enteros $k_\pm=k_\pm(s)$ con $k_\pm/s\to c_\pm$ y

$$
\begin{aligned}
\log p_{s,(1-q)b}(k_-)-d_q k_- &=s\phi_-(d_q)+o(s),\\
\log p_{s,qb}(k_+)+d_q k_+ &=s\phi_+(d_q)+o(s).
\end{aligned}
$$

En efecto se toma en cada suma $B_s$ un término máximo. El corte factorial deja sólo $O(s)$ términos significativos. Para cada $\varepsilon>0$ los que están fuera de $|k/s-c_\pm|\le\varepsilon$ son exponencialmente menores cambiando ligeramente la segunda variable de $\Phi$ con ambos signos y usando su derivabilidad. De (Orig) resulta entonces, para $l=k_+-k_-$,

$$
\log K_q(l)\ge -d_q l+o(s).
$$

Para cubrir todos los enteros $m$ se usa $s=m/(c_+-c_-)$, de modo que $l=m+o(m)$. Si $n=|l-m|>0$, en tiempo $n$ trasladamos la separación $l$ a la separación $m$ haciendo avanzar sólo uno de los dos caminos $n$ veces, el de la derecha si $m>l$ y el de la izquierda si $m<l$. Se pide una marca de la siguiente fila en cada intervalo unitario. Esto tiene probabilidad $(1-e^{-1})^n$, independientemente del perfil inicial. Permanecer en una fila no reduce la altura y el factor espacial de los avances cuesta a lo sumo $e^{|\lambda| n}$ en el sentido de la pérdida. Por (DosR),

$$
K_q(m)\ge e^{-(\phi+|\lambda|)n}(1-e^{-1})^n K_q(l).
$$

Esto prueba la otra desigualdad de (Afin).

### 7.3. Solapamiento y escala cúbica

La función $q\mapsto d_q$ es cóncava por Hölder y (Afin), y analítica en $(0,1)$ por la función implícita. Se anula en el límite en ambos extremos. Para verlo se usa primero (DosR) y el argumento de avances unitarios desde separación cero, que da $K_q(m)\ge e^{-C m}$ uniformemente en $q$, luego $d_q\le C$. Si $q\downarrow0$ y $d_q$ tuviera un límite positivo $d$, en (RaQ) el segundo sumando tendría límite inferior al menos $e^d-1$ por la trayectoria que avanza siempre. El primero converge a $\Phi(b,\lambda-d)$. Por convexidad, $\phi-\Phi(b,\lambda-d)\le d\,\partial_\lambda\Phi(b,\lambda)<d$, contradicción. Si $q\uparrow1$ y el límite fuera $d>0$, el segundo sumando tendería a $\Phi(b,\lambda+d)>\phi$ y el primero es no negativo.

Tomemos un punto de máximo interior $q_*$ de $d_q$. La cantidad $1-d_{\mathrm{TV}}(\nu,\nu_m)=\mathbb{E}\min(1,W_m)$ está acotada por $K_{q_*}(m)$. Para la cota inversa ponderamos por $W_m^{q_*}/K_{q_*}(m)$. Bajo esta ley $\log W_m/m$ tiende a cero en probabilidad, pues el logaritmo de su transformada a escala $m$, dividido por $m$, tiende en un entorno de cero a $d_{q_*}-d_{q_*+u}$, de derivada nula en cero. Basta aplicar Chernoff con ambos signos. Sobre $|\log W_m|\le\varepsilon m$ se tiene $\min(1,W_m)\ge e^{-\varepsilon m}W_m^{q_*}$. Al pasar al límite y luego enviar $\varepsilon\downarrow0$ se obtiene (Sol).

Para volver al parámetro pequeño, por (Afin) la escala caracterizada por $H_b(r)\asymp b$ es exactamente $d_{1/2}\asymp b^2$. Bajo (Q), por (VarP), basta una cota inferior $d_{1/2}(b,\rho)\ge c_1 b^2$ en la pendiente de interés y una superior $d_{1/2}(b,r)\le C b^2$ uniforme en un entorno, allí donde existen las interfaces, para deducir las dos cotas cúbicas. Se requiere que en ese entorno las velocidades de la presión a $b$ pequeño sean interiores. Esto se sigue de la derivabilidad de $v$ en $\rho$ con pendiente interior por encaje entre secantes. Si

$$
d_{1/2}(b,r)/b^2\longrightarrow\chi/8
\quad\text{cuando }(b,r)\to(0,\rho)
$$

y $v$ admite desarrollo de segundo orden en $\rho$, (CoefH) da $\Delta_b(\rho)/b^3\to v''(\rho)\chi^2/24$. La identidad (Afin) no permite por sí sola intercambiar los límites en $m$ y $b$.

## 8. Las dos pendientes asintóticas de la interfaz

Mantenemos la notación de (Afin) y fijamos $b>0$, $r$ y

$$
c_b=\partial_\lambda\Phi(b,br)\in(0,1),\qquad
j_b=\partial_1 P(b,r).
$$

Se deriva $P$ a pendiente fija. Para cada $\sigma\in\{-1,1\}$ existe una única $u_\sigma>0$ tal que

$$
\boxed{v(r+\sigma u_\sigma)=j_b+\sigma c_b u_\sigma.}
\tag{Pend}
$$

En efecto, $j_b\ge P(b,r)/b>v(r)$ por convexidad y la brecha estricta. La función $v(r+\sigma u)-\sigma c_b u$ es convexa, empieza por debajo de $j_b$ y diverge al crecer $u$, porque $v(x)\ge1+x^+$ y $0<c_b<1$.

**Teorema.** Bajo la ley $\nu_{b,r}$ se tiene casi seguramente

$$
\boxed{\lim_{m\to\infty}\frac{h_m}{m}=-(r+u_+),\qquad
\lim_{m\to\infty}\frac{h_{-m}}m=r-u_-.}                    \tag{LeyP}
$$

Para cada $\varepsilon>0$, la probabilidad de error mayor que $\varepsilon$ en cualquiera de los dos cocientes es a lo sumo $C e^{-a m}$. Las constantes pueden depender de $b,r,\varepsilon$. En particular, $r+u_+$ y $r-u_-$ son las densidades espaciales de los gradientes a derecha e izquierda de la raíz.

### 8.1. Prueba de la ley de grandes números

Primero, por (RaQ),

$$
\lim_{q\downarrow0}\frac{d_q}{bq}=u_+,\qquad
\lim_{q\downarrow0}\frac{d_{1-q}}{bq}=u_-.                    \tag{TanQ}
$$

Para el primero sustituimos $d=bq u$ en el lado izquierdo de (RaQ), restamos $\phi$ y dividimos por $bq$. El límite es $v(r+u)-j_b-c_bu$ por derivabilidad en el punto de parámetro positivo y por la tangente en cero. Para el segundo se obtiene $v(r-u)-j_b+c_bu$. Evaluar a ambos lados de la raíz única prueba los dos límites. Por (Afin), (DosR), (TanQ) y Markov con $q>0$ suficientemente pequeño,

$$
\nu\{h_{\sigma m}+\sigma r m>
-(u_\sigma-\varepsilon)m\}\le C e^{-a m}.
$$

Para demostrar la desigualdad inversa empleamos el mismo origen para dos trayectorias. Por dualidad de la forma,

$$
u_\sigma=\inf_{\substack{0<x<1\\ \sigma(x-c_b)>0}}
\frac{j_b-g(x)-r x}{|x-c_b|}.                       \tag{VarU}
$$

En efecto, $v(r+\sigma u)-\sigma c_bu$ es el supremo de $g(x)+rx+\sigma u(x-c_b)$ en $0<x<1$. Basta el intervalo abierto, por concavidad de la forma y aproximación desde el interior en los bordes. Los términos con $\sigma(x-c_b)\le0$ quedan por debajo de $j_b$ para todo $u\ge0$. El mayor $u$ para el cual el supremo es menor o igual que $j_b$ es exactamente el lado derecho de (VarU).

Fijemos $x$ en ese intervalo con cociente menor que $u_\sigma+\varepsilon/2$, pongamos $l=|x-c_b|$ y $t=m/l$. En la ley conjunta del perfil inicial y los relojes de duración $t$, ponderemos por $e^{b h_0(t)-t\phi}$. Por la identidad de semigrupo de [D], el perfil final reanclado tiene entonces exactamente ley $\nu$.

Sea $H_t(i,j)$ el premio desde $i$ hasta $j$ en la losa física y sea $-k$ un origen ganador para el extremo cero, con desempate medible. Denotemos $U=H_t(-k,0)+rk$. En la ley ponderada, para todo $\delta>0$ fijo, salvo probabilidad $C e^{-a t}$,

$$
|k/t-c_b|\le\delta,\qquad U/t\le j_b+\delta.
$$

En efecto, el momento de $e^{\theta U+\xi k}$ en esa ley está acotado por

$$
e^{-t\phi}\,B_t(b+\theta,(b+\theta)r+\xi)
$$

para $\theta,\xi$ pequeños. Se suma sobre todos los candidatos, usando $\mathbb{E}_\nu W_{-k}=1$ y la independencia de los relojes respecto del perfil. Se usa Chernoff con $\xi$ de ambos signos y con $\theta>0$, y la diferenciabilidad de la presión.

Para todos los $k$ con $|k/t-c_b|\le\delta$ se cumple simultáneamente, salvo probabilidad $C e^{-a t}$ en esa misma ley,

$$
H_t(-k,\sigma m)+r(k+\sigma m)
\ge t\,[g(x)+rx-C_x\delta].
$$

En efecto, $(k+\sigma m)/t$ dista a lo sumo $\delta$ de $x$, en un compacto interior si $\delta$ es pequeña. En la ley original se aplica (Pto) de [C] a error $\delta t$ y se usa la regularidad Lipschitz local de $g$. El evento de fallo es decreciente en los relojes y el peso $e^{b h_0(t)}$ es creciente para cada perfil inicial. Por asociación y luego integración del perfil, la probabilidad ponderada del fallo es a lo sumo la original.

Evaluando ahora el extremo $\sigma m$ desde el origen ganador $-k$ del extremo cero, se cancela la altura inicial en $-k$ y se obtiene

$$
\begin{aligned}
h_{\sigma m}(t)-h_0(t)+\sigma r m
&\ge H_t(-k,\sigma m)+r(k+\sigma m)-U\\
&\ge t[g(x)+rx-j_b-(C_x+1)\delta]\\
&\ge -(u_\sigma+\varepsilon)m
\end{aligned}
$$

si $(C_x+1)\delta\le l\varepsilon/2$. Esto da la otra cola exponencial. Borel–Cantelli concluye la prueba.

### 8.2. Un criterio cúbico en una sola pendiente

Fijemos $r=\rho$ con $v'(\rho)=c\in(0,1)$ y supongamos (Q) en esa pendiente. Escribimos $u_\pm(b)$ para las cantidades de (LeyP). Cuando $b\downarrow0$, se tiene $c_b\to c$ por convergencia de funciones convexas y $j_b\to v(\rho)$ por convexidad en $b$. Así $u_\pm(b)\to0$. En efecto, por (Q) el lado izquierdo de (Pend) menos el derecho es positivo en cada $u$ fijo suficientemente pequeño cuando $b$ es suficientemente pequeño. Para $F(y)=v(\rho+y)-v(\rho)-cy$, (Pend) da

$$
j_b-v(\rho)=
\frac{u_- F(u_+)+u_+ F(-u_-)}{u_++u_-}.                     \tag{CorrP}
$$

Al tomar esta combinación se cancela exactamente $c_b-c$. Por consiguiente

$$
\kappa u_+u_- \le \partial_1P(b,\rho)-v(\rho)
\le K u_+u_-.
$$

Por convexidad, $\Delta_b(\rho)/b\le\partial_1P(b,\rho)-v(\rho) \le\Delta_{2b}(\rho)/b$. Se concluye la equivalencia

$$
\boxed{\Delta_b(\rho)\asymp b^3
\quad\Longleftrightarrow\quad
u_+(b)u_-(b)\asymp b^2 .}                     \tag{EquivP}
$$

Los dos sentidos valen también para las cotas unilaterales correspondientes, cambiando $b$ por $b/2$ o $2b$ cuando haga falta.

Si $v$ admite desarrollo de segundo orden con $v''(\rho)>0$ y $\chi\ge0$, se obtiene además

$$
\boxed{\lim_{b\downarrow0}\frac{\Delta_b(\rho)}{b^3}
=\frac{v''(\rho)\chi^2}{24}
\quad\Longleftrightarrow\quad
\lim_{b\downarrow0}\frac{u_+(b)u_-(b)}{b^2}=\frac{\chi^2}{4}.}
\tag{CoefP}
$$

En efecto (CorrP) da $j_b-v(\rho)=(v''(\rho)/2+o(1))u_+u_-$. Si el límite de la derecha existe, se integra en $b$ para obtener el de la izquierda. Recíprocamente, si $\Delta_b(\rho)/b^3\to L$, por convexidad se encaja su derivada entre las secantes que unen $b$ con $(1\pm\epsilon)b$. Tras dividir por $b^2$, tomar $b\downarrow0$ y luego $\epsilon\downarrow0$, se obtiene $(j_b-v(\rho))/b^2\to 3L$. Esto prueba (CoefP). La cuestión abierta es ahora controlar la separación de las dos densidades de (LeyP) cuando $b$ decrece. La convergencia del perfil en ventanas fijas no justifica ese paso.

## 9. Cota cúbica con regularidad en una sola pendiente

La hipótesis espacial de esta sección es más fuerte que la empleada para (SC). En cambio, respecto de la sección 13 de [B] debilitamos la regularidad pedida a la forma. Para la expansión exacta importará que el error sea pequeño también en las pendientes vecinas, aunque se pierda la cota cúbica uniforme.

**Hipótesis.** Basta el contacto superior en $\rho$,

$$
0\le v(x)-v(\rho)-c(x-\rho)\le C_0 |x-\rho|^2,\qquad
|x-\rho|\le r_0,\qquad 0<c<1.                         \tag{Qsup}
$$

Para cada $r$ en un entorno de $\rho$ suponemos un equilibrio $\mu_r$ de densidad $r$, corriente $v(r)$ y, con constantes comunes,

$$
\log\mathbb{E}_{\mu_r}\exp\{\lambda(h_i-h_j+r(i-j))\}
\le C\lambda^2|i-j|,\qquad |\lambda|\le\lambda_0 .          \tag{BEu}
$$

Es una cota en las leyes originales. Se pide para una familia de pendientes. No se la deduce de (Qsup).

**Teorema.** En un entorno fijo más pequeño, con $0<a<a_0$,

$$
\boxed{\Delta_a(r)\le C(a^3+a^2|r-\rho|).}           \tag{ULoc}
$$

En particular, en la pendiente central basta (Qsup) en lugar de la hipótesis $v\in C^{1,1}$ en un entorno. La segunda parte del mayorante es útil cuando $r-\rho$ y $a$ tienden a cero a velocidades distintas.

### 9.1. Diferencias horizontales y localización

Sea $M_s^x(r)$ la martingala $F_s$ iniciada en el sitio $x$, para la ley $\mu_r$, con los mismos relojes para todos los $x,r$. En la representación con alturas de equilibrio es la esperanza sobre el perfil independiente de $h_x(s)-h_x(0)-sv(r)$. Por Jensen, estacionariedad y Cauchy–Schwarz, para $x\ne y$,

$$
\log\mathbb{E} e^{\lambda(M_s^x(r)-M_s^y(r))}
\le C'\lambda^2|x-y|,\qquad |\lambda|\le\lambda_0/2.       \tag{Dif}
$$

No se requiere independencia entre las alturas iniciales y finales.

Fijemos $T$ grande, $\ell=\log T$, $N$ entre una constante grande y $C\log\log T$, y

$$
T^{1/3}(N\ell)^{2/3}\le B=o(T),\qquad \delta=\sqrt{B/T}.
$$

La estimación que se itera para cada $s\le T$, $x$ y $r$ del intervalo en uso es

$$
\mathbb{P}\{|M_s^x(r)|>B+M\sqrt{T |r-\rho|N\ell}\}\le T^{-N},           \tag{It}
$$

con $M$ una constante grande fija. Para el paso inductivo pedimos que $r$ y $r\pm\delta$ estén en ese intervalo y ponemos

$$
u=|r-\rho|,\qquad d=K T(\delta+u).
$$

Aquí $K$ será grande respecto de $1+M$. En particular, $T\delta^3\ge N\ell$. Los tres umbrales de (It) son a lo sumo $(1+M)T\delta(\delta+u)$, ya que $\sqrt{T(u+\delta)N\ell}\le T\delta(\delta+u)$. Además (Qsup) y convexidad dan

$$
|v(r\pm\delta)-v(r)\mp c\delta|\le C\delta(u+\delta),
$$

por comparación de las secantes con las de extremos $\rho\pm 2(u+\delta)$. Esto explica el uso de una sola parábola.

Sea $A_i$ el premio desde $i$ hasta $x$ en la losa de duración $s$, $m=x-i$, y $p_i$ los incrementos de $V$ para la ley $\mu_r$. Por Jensen con los perfiles a $r\pm\delta$, salvo probabilidad $3T^{-N}+e^{-kT}$, el soporte se limita a $0\le m\le3T$ y

$$
A_i+rm\le sv(r)+\delta d/8-\delta |m-cs|,\qquad
|M_s^x(r)|\le\delta d/8 .                           \tag{Loc1}
$$

En el perfil independiente, para $m_0$ el entero más próximo a $cs$, sea $Z_m=h_{x-m}-h_{x-m_0}-r(m-m_0)$. Por (BEu), salvo probabilidad $T^{-5N}$, simultáneamente para $0\le m\le3T+1$,

$$
|Z_m|+f(\eta_{x-m})\le
(\delta/16)\max(d,|m-cs|).
$$

En efecto la menor tasa de Bernstein es de orden $\delta^2 d\ge K N\ell$. Se aumenta $K$ y se reduce el entorno fijo si hace falta. En el evento malo, el costo en primera media de los máximos de los módulos y de la suma de los $f$ es $O(T^{-2N})$, por Cauchy–Schwarz y los segundos momentos de (BEu).

El máximo de $A_i+rm$ es al menos $sv(r)-\delta d/3$. De lo contrario, al sumar $Z_m$, los candidatos cercanos quedarían por debajo de $sv(r)-\delta d/4$ y los lejanos aún más abajo por (Loc1). El promedio del máximo sería menor que $sv(r)-\delta d/8$, imposible por (Loc1), pues el cambio de ancla no modifica el promedio. Así, en el buen evento del perfil, al insertar una marca en una fila lejana, ni siquiera el aumento $f(\eta_i)$ permite alcanzar al mejor candidato cercano. Integrando los fallos del perfil y usando $\sum_i p_i=v(r)$ en los fallos de los relojes queda

$$
\mathbb{E}\sum_{|x-i-cs|\ge d}p_i(A_s)\le C T^{-N},\qquad s\le T.    \tag{Loc2}
$$

### 9.2. Dos tubos y una iteración

Sustituimos los relojes exteriores a $|x-i-cs|<d$ por relojes privados. Para $Y=M_t^x(r)$, $t\le T$, el resultado $\widetilde Y$ satisface $\mathbb{E}|Y-\widetilde Y|\le C T^{1-N}$. En efecto la variación por inserción es no negativa y su media condicional dado el pasado inverso es $p_i(A_{s-})$. Se asignan etiquetas uniformes independientes a las marcas originales y privadas, y al pasar el umbral de cero a uno se retiran unas y se añaden otras. En todo umbral la configuración es Poisson de tasa uno y Mecke acota el costo medio por el doble de la integral de (Loc2). Se comienza en cajas finitas para la zona sustituida y se pasa por Fatou usando el cono finito, incluso para la unión de las dos configuraciones.

Tomamos $y=x+\lceil3d\rceil$ y hacemos lo mismo en su tubo con otra copia privada. Ambas variables modificadas son independientes, centradas e idénticas en ley. Por (Dif) y el costo de sustitución, la norma en $L^1$ de su diferencia es $O(\sqrt d)$ y por Jensen lo mismo vale para cada una. Para $z=C_1\sqrt{dN\ell}$, la segunda tiene módulo menor que $z$ con probabilidad al menos $1/2$. Por independencia, (Dif) y Markov,

$$
\mathbb{P}\{|M_t^x(r)|>2z\}
\le 2\mathbb{P}\{|M_t^x(r)-M_t^y(r)|>z/2\}
+ C T^{1-N}/z\le T^{-(N-4)} .
$$

Se usó $d\gg N\ell$. El nuevo umbral es a lo sumo

$$
C_2\sqrt K\big[(TB)^{1/4}\sqrt{N\ell}
+\sqrt{T u N\ell}\big].
$$

Las elecciones de constantes son compatibles. Se necesita $K\ge C_3(1+M)$ y $M\ge 2 C_2\sqrt K$. Se toma $M$ suficientemente grande y $K$ proporcional a $M$.

Fijamos $N_*=100$, $J=\lceil\log_4\ell\rceil$, $N_i=N_*+4(J-i)$ y

$$
B_0=C\sqrt{T N_0\ell},\qquad
B_{i+1}=C_4 (T B_i)^{1/4}\sqrt{N_i\ell}.
$$

La cota (MG) permite iniciar (It) y la iteración anterior la conserva con $N=N_i$, $B=B_i$. Se aumenta $C_4$ de modo que se preserve la cota inferior de $B$ y se cubra el nuevo umbral. Para $T$ grande todos los $B_i$ son a lo sumo $B_0$. El margen total perdido en pendientes es a lo sumo $J\sqrt{B_0/T}=o(1)$. Dividiendo por $T^{1/3}\ell^{2/3}$, la recursión toma la forma $U_{i+1}=C_4 U_i^{1/4}\sqrt{N_i}$. El logaritmo inicial se multiplica por $4^{-J}$ y las contribuciones posteriores se acotan por una serie geométrica ponderada con $\log(N_*+4k)$. Por tanto $B_J\le C T^{1/3}\ell^{2/3}$. Como $W_T(r)-T v(r)\le M_T^0(r)$,

$$
\mathbb{P}\{W_T(r)-T v(r)> C(T^{1/3}\ell^{2/3}+
\sqrt{T|r-\rho|\ell})\}
\le T^{-100}.                                   \tag{Poly}
$$

### 9.3. De la probabilidad polinómica a la presión

Ponemos $X_t=(W_t(r)-tv(r))^+$ y para $t\ge2$ diádico tomamos

$$
\beta_t=\alpha\min\left\{(\log t/t)^{1/3},
\sqrt{\log t/(t|r-\rho|)}\right\},
$$

omitiendo el segundo término en $\rho$. Para cierta constante $\alpha>0$ uniforme se tiene $\mathbb{E} e^{\beta_t X_t}\le t$. En efecto, para $q=1.1$ y $t$ grande se cumple $q\beta_t\le\beta_{t/2}$. Al cortar en dos, $X_t$ está acotada por $X$ de la primera mitad más el máximo de las copias de $X$ de la segunda sobre las $1+D$ filas alcanzables de la primera, con $D$ Poisson de media $t/2$. Usamos la inducción en el momento de la mitad independiente y Hölder para el factor que contiene $1+D$ en la primera, con un exponente fijo $q'>1$ tal que $qq'\beta_t\le\beta_{t/2}$. Se obtiene $\mathbb{E} e^{q\beta_t X_t}\le Ct^3$. Fuera de la excepción de (Poly), $e^{\beta_t X_t}\le\sqrt t$ si $\alpha$ es pequeña. El resto aporta a lo sumo $(Ct^3)^{1/q} t^{-100(1-1/q)}$. Esto cierra la inducción, reduciendo $\alpha$ para los tiempos iniciales.

El corte factorial de destinos y la submultiplicatividad de $B_t$ implican $\Delta_a(r)\le C\log t/t$ para $a\le\beta_t$. Tomamos $t$ diádico comparable con

$$
\frac{\log(1/a)}{a^3+a^2|r-\rho|},
$$

con constante de proporcionalidad suficientemente pequeña. Entonces $a\le\beta_t$ y se obtiene (ULoc).

### 9.4. Una cota inferior en la pendiente prescrita sin límite browniano

Con sólo (Qsup), y con una mejora si se dispone de (ULoc), vale

$$
\boxed{\displaystyle
\Delta_b(\rho)\ \ge\ c_1\left(\frac{b^2}{\log(1/b)}\right)^q,
\qquad
q=\begin{cases}4 & \text{bajo (Qsup)},\\
3 & \text{bajo (Qsup) y (ULoc)} .
\end{cases}}                                                   \tag{Fij}
$$

Si además se cumple la cota inferior de (Q), el mismo minorante vale para $L_c(b)-b g(c)$. El caso $q=4$ para $L_c$ es la cota de [B, sección 4]. El caso $q=3$ requiere únicamente el mayorante dinámico localizado además de la condición de forma correspondiente. En particular (BEu) basta para ese mayorante y no se necesita (IB).

**Prueba.** Tomamos $r=\rho$ o, en la versión para $L_c$, un minimizador de $P(b,r)-bcr$. Escribimos $\mathcal{D}=P(b,r)-bcr-bg(c)\ge\Delta_b(r)$. Con $\ell=\log(1/b)$ fijamos

$$
h=\eta b^2/\ell,\quad t=M\ell h^{-q},\quad
\gamma=b/2,\qquad a=\delta h^{q-2}.
$$

Aquí $\delta,\eta$ serán pequeños y $M$ grande. Si $t\mathcal{D}\ge\ell$ ya se tiene el resultado. En caso contrario, $|r-\rho|=o(h)$. Para el minimizador esto se sigue de $v(r)-cr-g(c)\le\ell/(bt)=o(h^2)$, por convexidad y (Q). En ambos casos

$$
0\le P(b,r)-2P(\gamma,r)\le\mathcal{D}.
$$

En la representación inversa de la sección 2 elegimos un destino $n\le C t$ con peso $Z=\exp\{\gamma[H(t,n)+r n]\}$ de media al menos $e^{tP(\gamma,r)}/(C t)$. En un corte determinista $s$ consideramos una trayectoria que pasa por $i$ con $|i-cs|\ge th$. El primer tramo se acota usando pendiente $r'=r+\sigma\alpha h$ con $\sigma$ el signo de $i-cs$, y el segundo con pendiente $r$. Por (Qsup) para $\alpha>0$ fijo suficientemente pequeño,

$$
s[v(r')-v(r)]-\sigma\alpha h i
\le -\alpha th^2+C_0t(|r-\rho|+\alpha h)^2
\le -\alpha th^2/2 .
$$

A parámetro $a$ los costos de presión de ambos tramos suman a lo sumo $\alpha a th^2/8$ eligiendo $\delta$ pequeño. En efecto para $q=4$ se usa $Ct a^2$ por [B] y para $q=3$ se usa $Ct(a^3+a^2 h)$ por (ULoc). Por independencia de los tramos y Chernoff, la probabilidad de que exista tal camino con premio total a pendiente $r$ al menos $tv(r)-\alpha th^2/4$ es a lo sumo

$$
(n+1)e^{-\alpha a th^2/8}
=(n+1)e^{-\alpha\delta M\ell/8}.
$$

Se sumó sólo sobre $0\le i\le n$. Fijamos $M$ de modo que esto sea a lo sumo $t^{-12}$ para $b$ pequeño, ya que $\log t\sim 2q\ell$ para cualquier $\eta$ fija.

En ese evento excepcional la contribución a $\mathbb{E} Z$ es a lo sumo $t^{-6} e^{tP(b,r)/2}$ por Cauchy–Schwarz. Para los premios menores que el umbral es a lo sumo $e^{\gamma(tv(r)-\alpha th^2/4)}$. Ambas son $o(\mathbb{E} Z)$ por $t\mathcal{D}<\ell$ y $\gamma th^2/\ell\to\infty$, uniformemente en el corte. Por Fubini conservamos al menos la mitad del momento sobre trayectorias óptimas que pasan al menos medio tiempo en el corredor de radio $th$ alrededor de $cs$. La perturbación de la sección 2 a parámetro $\gamma$ da

$$
t\mathcal{D}\ge t[P(b,r)-2P(\gamma,r)]
\ge \frac{\gamma^2}{12 h}-2\log(2Ct)
=\frac{\ell}{48\eta}-2\log(2Ct).
$$

Al fijar $\eta$ suficientemente pequeña hay contradicción. Esto demuestra (Fij).

## 10. El coeficiente cúbico desde un límite browniano en equilibrio

Damos un criterio que usa sólo estimaciones espaciales en una sola ley de equilibrio sin inclinar. Las inclinaciones que aparecen en la prueba tienden a cero y se aplican en ventanas de longitud del orden de su inverso al cuadrado. La escala de tiempo se elige de manera que la traslación característica entre los dos extremos temporales pueda ser grande en comparación con esas ventanas.

**Hipótesis.** En $\rho$ suponemos el contacto cuadrático superior con pendiente $0<c<1$,

$$
0\le v(\rho+h)-v(\rho)-c h\le C h^2\qquad (|h|\le h_0),          \tag{CS}
$$

y un equilibrio $\mu_\rho$ de densidad determinista $\rho$, corriente media $v(\rho)$ y estimación espacial

$$
\log\mathbb{E}_{\mu_\rho}e^{\lambda(h_i-h_j+\rho(i-j))}
\le C\lambda^2|i-j|,\qquad |\lambda|\le\lambda_0.            \tag{BE}
$$

Como hipótesis dinámica usamos la cota superior localizada, válida uniformemente para $r$ en un intervalo alrededor de $\rho$. Escribiendo $W_s^x(r)=\max_i\{A_{0,s}(i,x)+r(x-i)\}$, donde $A$ es el premio entre los puntos indicados, se tiene

$$
\log\mathbb{E} e^{a(W_s^x(r)-sv(r))}
\le s[\Phi(a,ar)-av(r)]\le Cs(a^3+a^2|r-\rho|),\qquad 0<a<a_0.          \tag{UC}
$$

La primera desigualdad se sigue de supermultiplicatividad. El teorema (ULoc) de la sección anterior da la segunda bajo (Qsup) y (BEu) en la familia. La sección 13 de [B] proporciona la segunda incluso sin el término mixto, bajo (BE) uniforme en un entorno y regularidad $C^{1,1}$ de $v$ allí. Si se obtiene (UC) por otro medio, la condición espacial (BE) sólo se necesita en $\rho$ y no se requiere regularidad de $v$ en pendientes vecinas.

Para la identificación final pedimos en ese único equilibrio, cuando $b\downarrow0$,

$$
B_b(y)=b\big(h_{\lfloor y b^{-2}\rfloor}(0)-h_0(0)
+\rho\lfloor y b^{-2}\rfloor\big)
\ \Longrightarrow\ \sqrt\chi\,B(y),            \tag{IB}
$$

donde $B$ es browniano bilateral estándar. Basta convergencia de las marginales finito-dimensionales. En efecto (BE) da momentos de orden $p$ de los incrementos centrados en $k$ sitios acotados por $C_p k^{p/2}$. Por interpolación lineal y el criterio de Kolmogórov se obtiene convergencia uniforme en compactos en distribución. En particular $\chi=\lim_n n^{-1}\operatorname{Var}_{\mu_\rho}S_n$ por integrabilidad uniforme.

**Teorema condicional.** Para $\theta$ en compactos de $\mathbb{R}$ si $\chi>0$, y para $\theta=0$ si $\chi=0$, se tiene

$$
\boxed{\displaystyle
\Phi(b,b(\rho+b\theta))
= b\int_{-1/2}^{1/2} v(\rho+b\theta+\chi b y)\,dy
+o(b^3).}                                    \tag{Prom}
$$

Si $\chi>0$ y vale además la cota inferior del contacto cuadrático en $\rho$, tanto $\Delta_b(\rho)$ como $L_c(b)-bg(c)$ son de orden $b^3$. Si $v$ admite desarrollo cuadrático puntual en $\rho$, entonces

$$
\boxed{\displaystyle
\lim_{b\downarrow0}
\frac{\Phi(b,b(\rho+b\theta))-b v(\rho+b\theta)}{b^3}
=\frac{\chi^2 v''(\rho)}{24}.}                \tag{CLP}
$$

Si $\chi>0$, la convergencia es localmente uniforme en $\theta$. Bajo el mismo desarrollo cuadrático, para todo $\chi\ge0$,

$$
L_c(b)=b g(c)+\frac{\chi^2 v''(\rho)}{24} b^3+o(b^3).
$$

Los argumentos utilizan (IB) a ventanas fijas en las coordenadas reescaladas, sin pedir uniformidad cuando el tamaño de la ventana diverge.

### 10.1. Cotas a tiempo finito

Hasta nuevo aviso sólo intervienen (CS), (BE) y (UC). Para $s\ge0$ escribimos $n_s=\lfloor sc\rfloor$ y

$$
Y_s^x=h_x(s)-h_{x-n_s}(0)+\rho n_s-sv(\rho),
$$

iniciando en $\mu_\rho$ con relojes independientes. Esta variable tiene media cero. En adelante $C,k$ son constantes positivas que pueden cambiar de línea a línea.

Para el ruido espacial $Z_i=h_i-h_0+\rho i$ en cualquier tiempo fijo, (BE) da

$$
\mathbb{P}\{\max_{|i|\le m}|Z_i|>y\}
\le C e^{-k\min(y^2/m,y)},\qquad m\ge1,\ y\ge0.               \tag{MaxB}
$$

Para verificarlo se puede ampliar $m$ a la potencia de dos siguiente. En la malla diádica de nivel $j$ hay a lo sumo $C2^j$ incrementos de longitud $O(m2^{-j})$. Para $u\ge1$, con error $C e^{-ku}$ se acotan todos por $C(\sqrt{m2^{-j}(u+j)}+u+j)$. Si $u\le\log(e+m)$, la suma de estas cotas es $O(\sqrt{mu})$ ya que $\log^2(e+m)\le C\sqrt m$. Para $u>\log(e+m)$ se usa directamente la unión en los sitios con umbral $C(\sqrt{mu}+u)$. Esto prueba (MaxB). Dividiendo en una caja de radio $\lceil y/a\rceil$ y sus anillos diádicos resulta

$$
\mathbb{P}\{\sup_i(|Z_i|-a|i|)>y\}\le C e^{-kay},
\qquad 0<a\le 1,\ ay\ge1.                  \tag{PenB}
$$

Para $s>0$ y $y\ge1$ obtenemos

$$
\mathbb{P}\{Y_s^x>y\}\le C e^{-k\min(y^{3/2}/\sqrt s,y)}.           \tag{DerB}
$$

En efecto, al centrar el ruido del perfil inicial en $x-n_s$ se acota $Y_s^x$ por el máximo de los dos $W_s^x(\rho\pm a)-sv(\rho\pm a)$ más $Csa^2+a+\sup_i(|Z_i|-a|i|)$, con índices relativos al ancla. Se elige $a$ igual a una constante pequeña por $\min(1,\sqrt{y/s})$ y se usa (UC) con parámetro proporcional a $a$, junto con (PenB). El término mixto de (UC) es entonces del mismo orden que el cúbico. Si $ay$ es acotado basta ampliar la constante multiplicativa.

Para un intervalo $J$ de longitud $m\ge1$ vale además

$$
\mathbb{P}\{\max_{x\in J}(W_s^x(\rho)-sv(\rho))>y\}
\le C e^{-k\min(y^{3/2}/\sqrt s,y^2/m,y)}.                       \tag{VenB}
$$

En efecto, con los mismos relojes para todos los extremos, por Jensen en el perfil independiente se tiene $W_s^x(\rho)-sv(\rho)\le \mathbb{E}[Y_s^x\mid\text{relojes}]$. Las diferencias entre las $Y$ se controlan por (MaxB) al inicio y al final. Esto da la cola anunciada para $\max_{x\in J}Y_s^x$. Se transfiere a su esperanza condicional aplicando Jensen a $(\cdot-y/2)^+$ y dividiendo por $y/2$. La integral de la cola desde $y/2$ dividida por $y$ conserva la cota con otra constante cuando el mínimo del exponente es al menos uno, y en el resto basta la cota trivial.

Existe $C_1$ tal que, para $s\ge1$, con probabilidad al menos $3/4$,

$$
W_s^x(\rho)\ge sv(\rho)-C_1 s^{1/3},
\qquad |x-i-sc|\le C_1 s^{2/3}
\quad\text{para todo origen óptimo }i.      \tag{TigB}
$$

En efecto, $\mathbb{E} (Y_s^x)^-\le C s^{1/3}$ por (DerB) y media cero. Con probabilidad arbitrariamente alta se tiene entonces $Y_s^x\ge-C' s^{1/3}$. Comparando con $W_s^x(\rho\pm a)$, $a$ una constante pequeña por $s^{-1/3}$, cada candidato determinista de origen $i$, ya centrado, queda acotado por $C''s^{1/3}-a|x-i-sc|$ con probabilidad arbitrariamente alta por (UC). Por (PenB) el ruido inicial añade a lo sumo $C'''s^{1/3}+(a/2)|x-i-sc|$ con la misma garantía. Así el óptimo estacionario empieza a distancia $O(s^{2/3})$ del origen nominal, donde el ruido es $O(s^{1/3})$. Retirando el ruido se obtiene la primera cota y la envolvente determinista da la segunda.

**Ventanas para pendientes vecinas sin otro equilibrio.** Para $r$ cercano a $\rho$, $s\ge1$, $y\ge\max(1,s|r-\rho|^2)$, se cumple

$$
\mathbb{P}\{\max_{x\in J}(W_s^x(r)-sv(r))>y\}
\le C(1+|r-\rho|m/y)
e^{-k\min(y^{3/2}/\sqrt s,y^2/m,y)}.             \tag{VecB}
$$

Basta tratar $y\ge 8C_1s^{1/3}$, ampliando las constantes en el resto. Para $r=\rho$ basta (VenB). Si $r>\rho$, la función $x\mapsto W_s^x(r)-W_s^x(\rho)-(r-\rho)x$ es no creciente. En efecto, es la diferencia entre las alturas evolucionadas desde dos perfiles lineales. Los gradientes inicialmente están ordenados y el orden se conserva, pues tanto $z\mapsto z-(1+z^+)$ como $z\mapsto1+z^+$ son no decrecientes. Si $r<\rho$ se invierte la monotonía.

Dividimos $J$ en $O(1+|r-\rho|m/y)$ intervalos de diámetro a lo sumo $y/(8|r-\rho|)$, permitiendo sitios aislados. En cada uno usamos el extremo $l$ izquierdo si $r>\rho$ y derecho si $r<\rho$. El evento de excedencia de la izquierda de (VecB) en ese subintervalo es creciente en las marcas. También lo es $W_s^l(\rho)\ge sv(\rho)-y/8$, de probabilidad al menos $3/4$ por (TigB). Por asociación de Harris la intersección tiene probabilidad al menos $3/4$ de la primera. Se puede aplicar Harris en celdas de Bernoulli y pasar al límite por el cono finito de dependencia. En la intersección, por la monotonía anterior, o bien $W_s^l(r)-sv(r)>y/4$ o bien $\max_{x\in J}(W_s^x(\rho)-sv(\rho))>y/4$. El primer evento se acota por (UC) con Chernoff a parámetro $\epsilon\min(1,\sqrt{y/s})$, tomando $\epsilon$ pequeño. En efecto $|r-\rho|\le\sqrt{y/s}$ y $r$ está en un intervalo acotado, de modo que también se absorbe el término mixto. El segundo evento se acota por (VenB). Esto prueba (VecB).

### 10.2. Confinamiento y control del signo negativo

Fijamos $T\ge1$ y $A$ suficientemente grande. Se toma primero $b\downarrow0$ con ambos fijos. Escribimos

$$
t=T b^{-3},\qquad N=\lceil b^{-2}\rceil,\qquad
n=\lfloor ct\rfloor,\qquad D=\lceil A T N\rceil,\qquad
K=\epsilon_0 A^2T ,
$$

con $\epsilon_0>0$ una constante pequeña independiente de $A,T$. En el equilibrio de pendiente $\rho$ ponemos

$$
X_j=b[h_{j+n}(t)-h_j(0)+\rho n-tv(\rho)] .
$$

Sea $X_j^\circ$ la versión con los caminos restringidos al tubo $|x-j-cs|\le D$, $0\le s\le t$, y valor $-\infty$ si el conjunto es vacío. El ancla inicial sigue siendo $j$. Afirmamos que

$$
\limsup_{b\downarrow0}\mathbb{P}\{X_j^\circ\ne X_j,\ X_j\ge-K\}
\le C e^{-kA^3T}.                              \tag{Tub}
$$

Por traslación basta $j=0$. Para una trayectoria óptima, en la partición diádica de $[0,t]$ de nivel $l\ge0$ consideramos sus incrementos espaciales menos $c$ por la duración. Tomemos

$$
u_l=t2^{-l},\qquad d_l=\alpha D\,2^{-l/4},
$$

con $\alpha>0$ tan pequeña que $2\sum_l d_l<D/4$. Miramos los niveles hasta el primero $l_*$ con $d_{l_*}/u_{l_*}\ge 8$. Para $b$ pequeño, en todos estos niveles $d_l/u_l\le 16$. Si todos los incrementos centrados tienen módulo a lo sumo $d_l$, en los nodos el desplazamiento respecto de $cs$ está acotado por $1+\sum_l d_l$, sumando desde el extremo derecho por expansión binaria. Entre los nodos más finos se usa monotonía y $cu_{l_*}\le d_{l_*}/8$. El camino queda dentro del tubo.

Si hay fallo, tomamos el primer nivel con fallo. Cuando el fallo se da en una mitad derecha, su extremo derecho es nodo del nivel anterior. Si en una celda madre el fallo sólo se da en la mitad izquierda, el extremo derecho de esa mitad está a distancia a lo sumo $d_l$ en desplazamiento centrado del extremo derecho de la madre, por el control de la mitad derecha. En ambos casos podemos elegir una celda con fallo cuyo extremo derecho esté a distancia menor que $D/2$ de la característica. En el nivel cero el extremo es el final prescrito.

Fijemos una de las $2^l$ celdas candidatas $[s,s+u_l]$, con posiciones $i,y$ en sus extremos. Escribimos $u=u_l$, $d=d_l$, $\Delta=y-i-cu$, de modo que $|\Delta|>d$, $|y-c(s+u)|\le D/2$. La altura final centrada y sin el factor $b$ se acota por la suma de

$$
\begin{aligned}
&h_i(s)-h_0(0)+\rho i-sv(\rho),\\
&A_{s,s+u}(i,y)+\rho(y-i)-uv(\rho),\\
&W_{t-s-u}^{n}(\rho)-(t-s-u)v(\rho),
\end{aligned}
$$

donde la última variable se calcula en la losa final. Para la línea central elegimos $a=\gamma d/u$, con $\gamma>0$ pequeña fija. Usando $W_u^y(\rho\pm a)$ en la losa de la celda y (CS), esta línea es a lo sumo

$$
\max_{\pm}\{W_u^y(\rho\pm a)-u v(\rho\pm a)\}
+ad/16-a|\Delta|.
$$

Para la primera línea tomamos el ancla $\lfloor cs\rfloor$. Resulta $Y_s^{\lfloor cs\rfloor}$ más el ruido espacial a tiempo $s$ entre esa ancla e $i$. Con error de probabilidad a lo sumo $C e^{-kA^3T2^{l/2}}$, este último ruido está acotado simultáneamente para todos los $i$ por

$$
ad/16+(a/4)(|i-\lfloor cs\rfloor|-D)^+ .
$$

En efecto, dentro del radio $D$ usamos (MaxB) y fuera de él (PenB) a partir de los dos extremos, repartiendo el umbral $ad/16$. El término de penalización es a lo sumo $a|\Delta|/4$.

Con el mismo orden de error se acotan superiormente por $ad/16$ tanto la $Y$ como la última línea y el máximo de las dos $W$ centradas de la celda, uniformemente en los $y$ de la ventana. Se usan (DerB), (UC) y (VecB) con $m\le 2D+1$, omitiendo las losas de duración cero. Para (VecB) se cumple $ad/16\ge u a^2$ al tomar $\gamma\le 1/16$. El factor adicional es $O(1+D/d_l)=O(2^{l/4})$, absorbible reduciendo $k$, y $u_{l_*}$ tiende a infinito al bajar $b$ por la definición del último nivel. Para detallar los exponentes, $ad$ es comparable con $A^2 T b^{-1}2^{l/2}$. Por tanto $(ad)^2/D$, $(ad)^{3/2}/\sqrt t$, $a^2d$ y $ad$ son al menos una constante por $A^3 T 2^{l/2}$, para $b$ pequeño a $A,T$ fijos. En el evento bueno la suma de las tres líneas es menor que $-ad/4$, lo que excluye $X_0\ge-K$ al fijar $\epsilon_0$ suficientemente pequeño. Sumando los errores sobre las celdas y los niveles obtenemos (Tub).

**Cola inferior sin hipótesis de límite browniano.** Tomamos $j=0$, $j'=8D$ y calculamos una segunda versión $\widetilde X_{j'}^\circ$ con los mismos relojes del segundo tubo pero con una copia independiente del perfil inicial de ley $\mu_\rho$. Por la separación de los tubos las variables $X_j^\circ$ y $\widetilde X_{j'}^\circ$ son independientes. Además $\mathbb{P}(\widetilde X_{j'}^\circ\ge-K/8)\ge1/2$ para $A$ grande y $b$ pequeño, por (Tub) y $\mathbb{E} X_{j'}^-\le C T^{1/3}$, consecuencia de (DerB) y la media cero. Si este segundo recorte es al menos $-K/8$, se tiene $X_{j'}\ge-K/4$ salvo si en uno de los dos perfiles el máximo del ruido inicial en el segundo tubo, anclado en $j'$ y multiplicado por $b$, supera $K/16$. En efecto se puede usar el mismo camino desde el mismo origen en ambos perfiles.

Luego la intersección de $X_j^\circ<-K$ y $\widetilde X_{j'}^\circ\ge-K/8$ implica una de las dos excepciones de ruido, o un fallo de (Tub) con $X_j\ge-K$, o $X_{j'}-X_j>K/2$. Las dos excepciones se acotan por (MaxB) y la última por (BE) a los dos tiempos, ya que la diferencia es espacial en distancia $8D$. El límite superior de la probabilidad total es a lo sumo $C e^{-k A^3T}$. Por independencia esto da la misma cota para $\mathbb{P}(X_j<-K)\le\mathbb{P}(X_j^\circ<-K)$. La cola superior se sigue de (DerB). Definiendo $\widehat X_j=\max(-K,\min(X_j^\circ,K))$ queda probado que

$$
\limsup_{b\downarrow0}\mathbb{P}\{X_j\ne\widehat X_j\}
\le C e^{-kA^3T}.            \tag{Rec}
$$

Esta estimación está formulada antes del cambio de medida.

**Independencia asintótica de los tubos.** Si los centros están a distancia al menos $4D$ entre sí, los relojes de los tubos son independientes. La dependencia restante procede de los incrementos del perfil inicial dentro de cada tubo. Para cualquier lista fija de centros con coordenadas reescaladas convergentes y separadas como se indica, se puede sustituir el perfil por el browniano de (IB) al calcular esperanzas de productos de funciones acotadas Lipschitz de las alturas restringidas. En efecto el máximo es 1-Lipschitz en el perfil inicial reescalado en cada ventana, con factor dos si también se mueve el ancla. En caso de conjunto vacío se asigna un valor constante a la función. Acoplando en norma uniforme por (IB) e integrando sobre los mismos relojes se obtiene error $o(1)$. Los incrementos brownianos en las ventanas disjuntas son independientes y la media del producto se factoriza con ese error. Esto vale también para funciones con una constante de Lipschitz que dependa de $A,T$, pues ambos siguen fijos.

### 10.3. Tres fronteras móviles

Fijamos una cota $U$ para los parámetros reales $u,w$ que siguen. Las constantes podrán depender de $U$. Siempre se elige $A$ suficientemente grande en función de $U$. Sea $M=8D$. En los dos intervalos $(-M,0]$ y $(0,M]$ inclinamos el perfil inicial con densidad proporcional a

$$
\exp\left\{-bu\sum_{i=-M+1}^0(\eta_i-\rho)
-bw\sum_{i=1}^M(\eta_i-\rho)\right\}.
$$

Denotamos la esperanza así obtenida por $\mathbb{E}_{u,w}$. Para cada $p\ge1$ fijo, la norma $L^p$ de la densidad bajo la ley original es a lo sumo $e^{C_{p,U} A T}$ para $b$ pequeño, por (BE), Hölder y Jensen en el denominador. La misma cota vale con cualquier ventana de esas longitudes trasladada al tiempo final. Por (IB) se puede sustituir el perfil inicial por el browniano en los productos acotados de la discusión anterior, también bajo esta densidad. En efecto el numerador depende continuamente de un número fijo de valores del perfil, con integrabilidad uniforme por la cota de momentos y (BE). Bajo la inclinación, el browniano de varianza $\chi$ tiene incrementos independientes con deriva por unidad de longitud $\chi u$ a la izquierda y $\chi w$ a la derecha, dentro de los tramos, y deriva nula fuera.

Definimos con la ley original de los relojes y con ese perfil browniano reescalado,

$$
M_b(u,w)=\mathbb{E}_{\mathrm{Br}}^{u,w}\exp((u-w)\widehat X_0),
\qquad F_b(u,w)=\log M_b(u,w).
$$

En esta definición se evalúa el perfil browniano en la malla $i b^2$ y se usa como ruido inicial en unidades de $b$ alrededor del perfil lineal $-\rho i$. Sólo hay que especificar la deriva dentro del tubo, pues $\widehat X_0$ no consulta los demás incrementos.

Por estacionariedad espacial y temporal, al trasladar el campo $n$ sitios en el tiempo final se tiene exactamente

$$
\mathbb{E}_{u,w}e^{-u X_{-M}+(u-w)X_0+w X_M}=1.                 \tag{Mov}
$$

La densidad inicial por el producto de las tres exponenciales es la densidad trasladada al tiempo final. Así, sobre el evento de fallo de algún recorte, la contribución de las exponenciales originales queda acotada por la raíz de la probabilidad de fallo por $e^{C_U A T}$. Para el producto recortado hay a lo sumo un factor adicional $e^{4 U K}$. Por (Rec), en límite superior ambos errores están acotados por $C e^{-k A^3 T}$ al elegir $A$ grande. Tras sustituir las tres variables por las recortadas, la aproximación browniana y la independencia de los tubos dan

$$
\limsup_{b\downarrow0}
|M_b(0,u)M_b(u,w)M_b(w,0)-1|\le C e^{-kA^3T}.
$$

Los momentos pueden variar con $b$. Tomando logaritmos de los productos y aplicando también la misma fórmula al caso de una sola caja se deduce

$$
\limsup_{b\downarrow0}
|F_b(u,w)-F_b(u,0)+F_b(w,0)|\le C e^{-k A^3T}.                 \tag{Adit}
$$

En particular el error al subdividir cualquier intervalo $[w,u]$ en $p$ partes es a lo sumo $C(p+1)e^{-kA^3T}$ en límite superior. La identidad se ha obtenido a escala crítica sin separar transformadas de regiones extensas a parámetro fijo.

### 10.4. Cálculo del límite de los momentos positivos

Escribimos $d=u-w>0$, $m=(u+w)/2$, $r_b=\rho-\chi m b$ y

$$
Q_b(m)=\frac{v(r_b)-v(\rho)-c(r_b-\rho)}{b^2}.
$$

Por convexidad y (CS), las $Q_b$ son uniformemente acotadas y equi-Lipschitz en compactos para $b$ pequeño. El cambio de pendiente procede de la igualdad exacta para el ruido browniano inclinado $Z(y)$ anclado en cero,

$$
\mathbb{E}_{\mathrm{Br}}^{u,w}e^{d Z(y)}
=e^{d\chi m y},\qquad |y|\le D b^2. \tag{Med}
$$

Por ejemplo para $y<0$ el logaritmo es $d\chi u y+d^2\chi |y|/2$. La misma identidad vale con error $o(1)$ uniforme en las mallas del campo completo $|i|\le M$, $y=i b^2$, para el perfil real bajo $\mathbb{E}_{u,w}$. Se usa (IB) y (BE) en cualquier sucesión de posiciones con límite reescalado, extrayendo subsucesiones. La igualdad también se extiende hasta $M b^2$ para el perfil browniano con las derivas indicadas.

Consideremos primero la cota superior. Dividimos el conjunto de orígenes del tubo en $O(1+A T)$ bloques de longitud $N$. En cada bloque, el máximo de $\exp(d[Z(y)-\chi m y])$ tiene esperanza acotada por $C_U$. En efecto se parte del extremo más próximo a cero y se usan (Med), los incrementos brownianos independientes hacia fuera y el momento exponencial del máximo en longitud a lo sumo dos. Se divide en cero si hace falta. En el resto del premio la pendiente resultante es $r_b$, pues

$$
b[A_{0,t}(i,n)+\rho(n-i)-tv(\rho)]+\chi m i b^2
=b[A_{0,t}(i,n)+r_b(n-i)-tv(r_b)]+TQ_b(m)+O_U(b^2).
$$

Maximizamos el resto sobre todos los orígenes sin restricción de tubo y usamos independencia de los relojes. El recorte inferior añade a lo sumo $e^{-dK}$. Se obtiene

$$
M_b(u,w)\le e^{-dK}
+C_U(1+A T)\exp\{dT Q_b(m)+O_U(b^2)+t\Delta_{db}(r_b)\},      \tag{Arr}
$$

donde $\Delta_a(r)=\Phi(a,ar)-av(r)$.

Para la cota inferior usamos que

$$
\limsup_{b\downarrow0}
\left|M_b(u,w)-\mathbb{E}_{u,w}e^{d X_0}\right|\le C e^{-k A^3T}.        \tag{Pos}
$$

En efecto, (DerB) da $\mathbb{E} e^{q X_0}\le C_q e^{C_q T}$ para cada $q>0$ fijo y $b$ suficientemente pequeño, integrando la cola hasta el cruce de los dos exponentes y luego la cola lineal. El costo del recorte se acota por (Rec), Hölder y el control de la densidad. Para la variable recortada se pasa al browniano.

### 10.5. De los momentos de la interfaz a la presión sin pérdida logarítmica

Para obtener una cota inferior del momento en función de la presión hace falta controlar una suma sobre orígenes sin pagar el logaritmo de $N$. En una losa de duración $t$ consideramos los bloques $I_j=[jN,(j+1)N)\cap\mathbb{Z}$ y los pesos

$$
Z_j=\max_{x\in I_0,\,i\in I_j}
\exp\{db[A_{0,t}(i,n+x)+r_b(n+x-i)-tv(r_b)]\}.
$$

El peso es cero si no hay acceso. Por composición en losas independientes y traslación,

$$
e^{t\Delta_{db}(r_b)}\le\sum_j \mathbb{E} Z_j.         \tag{Blo}
$$

En detalle, en el instante $l t$ se usan los bloques desplazados por $l n$. Para el máximo inclinado con extremo prescrito en el bloque final, se suma sobre todas las secuencias de bloques previos y se acota cada tramo por su máximo entre esos bloques. Tras tomar esperanza se obtiene la potencia de la suma a la derecha, pues cada peso medio depende sólo de la diferencia de índices y las losas son independientes. Se envía el número de losas a infinito.

Para $|j|> 2 A T$, cambiamos la pendiente a $r'=r_b-b\,\operatorname{sgn}(j)$. El exceso de centrado al hacer este cambio en el exponente, dividido por $d$, es a lo sumo

$$
b^2\operatorname{sgn}(j)(n+x-i)+bt[v(r')-v(r_b)]
\le -|j|+C_U(T+1).
$$

Se usó $b^2N\ge1$, (CS) y $n=ct+O(1)$. Para la ventana de $N$ extremos se sigue de (VecB) que

$$
\mathbb{E}\exp\left\{db\max_{x\in I_0}(W_t^{n+x}(r')-t v(r'))\right\}
\le C_U e^{C_U d T}.
$$

En efecto, para el máximo multiplicado por $b$, a umbral $y\ge C_U T$ se cumple $y/b\ge t|r^\prime-\rho|^2$ y el factor adicional de (VecB) es $O_U(1)$ y los tres exponentes son comparables con $y^{3/2}/\sqrt T$, $y^2$ e $y/b$. Se integra primero hasta $C_U T$, y desde allí se elige $C_U$ grande para que la tasa de la cola sea mayor que $2U+1$ para $b$ pequeño. Así la suma de los bloques lejanos es a lo sumo $C_{d,U} e^{C_U d T-2d A T}$. Es importante que $A$ se puede fijar independientemente de $d$, aunque el prefactor dependa de $d$.

Para $|j|\le 2 A T$, todo $i\in I_j$ pertenece a $[-M,M]$. Elegimos los extremos ganadores según los relojes, si hay acceso. Evaluando el crecimiento desde ese $i$ y aplicando (Med) para el perfil real bajo $\mathbb{E}_{u,w}$ se deduce

$$
\mathbb{E} Z_j\le (1+o(1)) e^{-dT Q_b(m)+C_U}
\mathbb{E}_{u,w} \exp(dX_0+dV_b),                           \tag{Cer}
$$

donde

$$
V_b=b\max_{x\in I_0}|h_{n+x}(t)-h_n(t)+\rho x|.
$$

La constante en el exponente cubre el término $\chi m b^2 x$ en el extremo final y el redondeo de $n$. El error relativo en (Med) es uniforme en la ventana a $T,A$ fijos, dado que su lado derecho tiene un mínimo estrictamente positivo en el compacto correspondiente. El paso a (Cer) usa el máximo de las alturas de salida bajo un solo perfil inicial y, por ello, no requiere sumar sobre las $N$ filas de salida.

Para $0<\delta<1/2$ se tiene

$$
\begin{aligned}
\log\mathbb{E}_{u,w} e^{dX_0+dV_b}
&\le (1-\delta)\log\mathbb{E}_{u,w} e^{dX_0}
+\frac{\delta}{2}\log\mathbb{E}_{u,w}e^{2dX_0}
+\frac{\delta}{2}\log\mathbb{E}_{u,w}e^{2dV_b/\delta}\\
&\le (1-\delta)\log\mathbb{E}_{u,w} e^{dX_0}
+C_U\delta A T+C_{\delta,U}.
\end{aligned}                                                     \tag{Hld}
$$

La primera línea es Hölder. Para la segunda se usa Cauchy–Schwarz con la densidad inicial en los dos últimos momentos, cuyo costo logarítmico es $O_U(A T)$ antes de multiplicar por $\delta$. En la ley original se usan (DerB) y (MaxB) por estacionariedad. En particular el momento de $V_b$ de parámetro fijo depende de ese parámetro pero se acota uniformemente en $T$ para $b$ pequeño. Por (Pos) y $M_b(u,w)\ge e^{-dK}$, el primer logaritmo puede sustituirse por $F_b(u,w)$ con error que tiende a cero en los límites sucesivos, tomando $A$ suficientemente grande ya que $dK\le 2U\epsilon_0 A^2T$.

Usamos (Blo) y (Cer) junto con la cota de los bloques lejanos. Hay a lo sumo $4 A T+1$ bloques cercanos. Para $d>0$ fijo y $T$ grande, los lejanos aportan a lo sumo $1/2$ y el lado izquierdo de (Blo) es al menos uno. Absorbiéndolos y tomando logaritmos se obtiene, en límite superior al bajar $b$,

$$
\frac{\Delta_{db}(r_b)}{b^3}+d Q_b(m)
\le \frac{F_b(u,w)}{T}
+ C_U\delta(A+A^2)
+O\left(\frac{\log(2+A T)+C_{\delta,U}}{T}\right)
+O(e^{-k A^3 T}).
$$

Aquí se usó $|F_b(u,w)|\le dK$ y la desigualdad se entiende tomando el límite superior de la diferencia. La desigualdad inversa salvo error $O_U(\log(2+A T)/T)$ es (Arr), usando $Q_b\ge0$ y $\Delta_{db}\ge0$. Dejando primero $T\to\infty$ y después $\delta\downarrow0$, a $A$ fijo, obtenemos

$$
\lim_{T\to\infty}\limsup_{b\downarrow0}
\left|\frac{F_b(u,w)}{T}
-dQ_b(m)-\frac{\Delta_{db}(r_b)}{b^3}\right|=0.    \tag{TransB}
$$

### 10.6. Subdivisión y fórmula de promedio

Por (UC), $0\le\Delta_{db}(r_b)/b^3\le C_U(d^3+d^2)$. Subdividimos $[w,u]$ en $p$ partes iguales y usamos (Adit). Para cada $p$ fijo, el error de (Adit) desaparece en los límites sucesivos. Aplicamos (TransB) al intervalo completo y a cada parte, siempre con el mismo $A$ fijado según $U$. Las contribuciones principales de las partes son una suma de Riemann en puntos medios para $Q_b$, con error uniforme $O_U(d^2/p)$ por la cota de Lipschitz. La suma de los errores de presión de las partes es a lo sumo $C_U(d^3/p^2+d^2/p)$. Como el resultado ya no depende de $T$, tras enviar $p\to\infty$ se obtiene

$$
\lim_{b\downarrow0}
\left|\frac{\Delta_{db}(\rho-\chi m b)}{b^3}
+dQ_b(m)-\int_w^u Q_b(s)\,ds\right|=0.                    \tag{Int}
$$

Tomando $d=1$ y $\theta=-\chi m$ resulta (Prom) tras cancelar los términos afines. Si $\chi>0$ los dos miembros de (Prom), después de sustraer $b v(\rho)+b^2 c\theta$ y dividir por $b^3$, son convexos en $\theta$ y están uniformemente acotados en compactos por (CS) y (UC). Así son equi-Lipschitz en compactos y el error tiende uniformemente a cero.

Si $\chi>0$ y se tiene la cota inferior del contacto cuadrático con constante $\kappa>0$, el promedio, tras el mismo centrado y división, está entre $\kappa(\theta^2+\chi^2/12)$ y $C(\theta^2+\chi^2/12)$ en todo compacto para $b$ suficientemente pequeño. Tomando $R$ grande, los valores de la presión centrada en $\pm R$ superan al de cero, y por convexidad el mínimo global se alcanza en $[-R,R]$. Por la dualidad $L_c(b)=\inf_r\{\Phi(b,br)-brc\}$ resulta la cota cúbica en ambas direcciones para $L_c(b)-bg(c)$ y también para $\Delta_b(\rho)$.

Si existe el desarrollo de segundo orden, el promedio centrado y dividido converge uniformemente en compactos a $v''(\rho)(\theta^2+\chi^2/12)/2$. Esto da (CLP) al restar el desarrollo determinista en $\rho+b\theta$. Para $v''(\rho)>0$ y $\chi>0$ se puede minimizar en un compacto por el mismo argumento. Cuando el coeficiente cúbico es cero basta $0\le L_c(b)-bg(c)\le\Delta_b(\rho)$. Esto incluye $\chi=0$.

La conclusión depende de (BE), (UC), (CS) y (IB). En particular no se ha deducido aquí el principio de invariancia espacial de la dinámica microscópica. El uso de cambios de ley sólo en longitud $O_{A,T}(b^{-2})$, con $A,T$ fijos mientras $b$ baja a cero, evita pedir aditividad de la presión espacial a inclinación fija.

### 10.7. La interfaz en una ventana de tiempo crítica fija

La identificación tiene una versión anterior al límite de tiempo largo. Mantenemos (CS), (BE) en $\rho$, (UC) e (IB). Para $T>0$ fijo, $b\downarrow0$, $N=\lceil b^{-2}\rceil$ y un radio reescalado $L$ ponemos $R=\lceil L N\rceil$. Escribimos $\mathbb{E}_{b,L}$ para la inclinación inicial de dos tramos de amplitudes $bu,bw$ en $(-8R,0]$, $(0,8R]$ usada en (Mov). Fijamos $d=u-w>0$, $|u|,|w|\le U$. Usamos la notación

$$
\begin{aligned}
t_T&=T b^{-3},\qquad n_T=\lfloor ct_T\rfloor,\\
X_j(T)&=b[h_{j+n_T}(t_T)-h_j(0)+\rho n_T-t_Tv(\rho)],\\
G_b(T,L)&=\mathbb{E}_{b,L}e^{d X_0(T)} .
\end{aligned}
$$

Para cada $T>0$ se tiene

$$
\boxed{\lim_{L\to\infty}\limsup_{b\downarrow0}
\left|\log G_b(T,L)-T\int_w^u Q_b(s)\,ds\right|=0.}         \tag{Crit}
$$

En particular, si existe el desarrollo de segundo orden, la transformada converge en estos límites sucesivos a

$$
\exp\left\{\frac{T v''(\rho)\chi^2}{6}(u^3-w^3)\right\}.
$$

Se trata de la corriente con perfil inicial inclinado y reanclado. El enunciado no identifica la distribución de la altura de la semilla a tiempo crítico.

**Recortes en un radio común.** Para $T\ge1$, $L\ge A_0 T$, tomamos en (Rec) $A=L/T$, de modo que el tubo tiene radio $R$ y el recorte vertical tiene nivel $K_T=\epsilon_0 L^2/T$. Así

$$
\limsup_{b\downarrow0}\mathbb{P}\{X_j(T)\ne\widehat X_j(T)\}
\le C e^{-k L^3/T^2}.                   \tag{RC}
$$

Para $0<T<1$ fijo vale la misma estimación con otra constante en el exponente y nivel $K_T=\epsilon_0 L^2/(4T)$. En efecto se aplica (Rec) con parámetro $b'=b T^{-1/3}$, horizonte reescalado uno y radio reescalado $L/(2T^{2/3})$. El tubo resultante está contenido en el de radio $R$ para $b$ pequeño. Al multiplicar las alturas por $b/b'$ se obtiene el nivel indicado. El éxito del recorte en el tubo menor implica el del recorte de igual nivel en el mayor.

Por (DerB) y el control de la densidad inicial,

$$
\limsup_{b\downarrow0}|\log G_b(T,L)|\le C_U(L+T+1).             \tag{Tam}
$$

Para la cota inferior, bajo la ley original $X_0(T)\ge-C(1+T^{1/3})$ con probabilidad al menos $1/2$, por media cero y (DerB). El costo logarítmico de pasar esa probabilidad a la ley inclinada es $O_U(L)$ por Cauchy–Schwarz, pues la esperanza original del inverso de la densidad es a lo sumo $e^{C_U L}$ por (BE). Estos controles se aplican también a cualquier parámetro positivo fijo en el exponente.

**Transporte del perfil final.** Escribimos $B_{b,T}$ para el perfil final en la malla $j b^2$,

$$
B_{b,T}(jb^2)=b[h_{n_T+j}(t_T)-h_{n_T}(t_T)+\rho j]
=B_b(jb^2)+X_j(T)-X_0(T).
$$

En $|j|\le R$ tomamos funciones $F$ de esos valores, posiblemente dependientes de $b,L$, con norma supremo y constante de Lipschitz en la norma uniforme acotadas por $e^{C_* L^2}$, donde $C_*$ es fijo. Para cada $T$ fijo y $L$ suficientemente grande según $T,U,C_*$,

$$
\limsup_{b\downarrow0}
\left|\mathbb{E}_{b,L}\!\left[e^{d X_0(T)} F(B_{b,T})\right]
-G_b(T,L)\,\mathbb{E}_{b,L}F(B_b)\right|
\le C_T e^{-k_T L^3}.             \tag{TraC}
$$

Aquí y en las estimaciones a tiempo fijo las constantes pueden depender también de $U,C_*$. Justificamos el control sobre la ventana completa.

La versión de (Mov) con $F(B_{b,T})$ insertada a la izquierda tiene lado derecho $\mathbb{E}_{b,L}F(B_b)$ por estacionariedad. En esa identidad y en la esperanza con sólo el peso central aproximamos el perfil final interpolando sus valores en una malla más gruesa de paso a lo sumo $2\zeta$ en coordenadas reescaladas, con $\zeta=\exp(-\gamma_T L^3)$, donde $\gamma_T>0$ es menor que la mitad de la tasa en (RC). Se incluyen los bordes y el origen, y se toman puntos de la malla original con $O(1+L/\zeta)$ nodos para $b$ suficientemente pequeño a $L$ fijo. En la ley original la norma $L^2$ del error uniforme de interpolación es a lo sumo $C(1+L)^{1/4}\zeta^{1/4}$. En efecto, en cada subintervalo el cuarto momento del máximo de los incrementos es a lo sumo $C\zeta^2$ por (MaxB) y se suman estos momentos. La densidad completa de (Mov) tiene norma $L^2$ a lo sumo $e^{C_U L}$ por estacionariedad. La densidad inicial por la exponencial central tiene norma $L^2$ a lo sumo $e^{C_U(L+T+1)}$ por Hölder y (DerB). Se obtiene un error por interpolación a lo sumo $e^{-k_T L^3}$ incluyendo la constante de Lipschitz.

Para las funciones ya interpoladas sustituimos en los nodos todas las $X_j(T)$ por sus recortes, incluidos los tres de (Mov). El costo en límite superior es a lo sumo $C_T e^{-k_T L^3}$ por (RC) y unión sobre los nodos. En efecto, para las integrales antes del recorte se usan las dos cotas de norma $L^2$ anteriores, y para las recortadas se paga a lo sumo un factor $e^{C_T L^2}$ adicional. Los tubos de los nodos de la ventana central quedan en el radio $2R$ alrededor de la característica central, separados de los dos tubos de centros $-8R,8R$. Al pasar al perfil browniano en la ley inclinada las tres familias se independizan. El paso tiene error $o(1)$ al bajar $b$ con $L,T$ fijos, porque los máximos recortados y la interpolación son uniformemente Lipschitz en el perfil de entrada para estos $L,T$.

En detalle, sea $D_b$ el producto de los dos momentos brownianos exteriores recortados, con parámetros $-u$ y $w$. Su módulo está acotado por $e^{C_T L^2}$. Sea $J_b$ la esperanza con el solo peso central y la función del perfil final interpolado, sin recortes. La factorización anterior da

$$
\begin{aligned}
D_b\,J_b&=\mathbb{E}_{b,L} F(B_b)+O(e^{-k_T L^3})+o_b(1),\\
D_b\,G_b(T,L)&=1+O(e^{-k_T L^3})+o_b(1).
\end{aligned}
$$

En la segunda línea se tomó $F=1$. Para la primera, el error de interpolación se aplica al miembro de (Mov) que lleva los tres pesos. Para la segunda y para deshacer los recortes en $J_b$ se usa que el peso central es positivo en el sentido $d>0$. Por (Tam), eliminando $D_b$ y deshaciendo la interpolación resulta (TraC). Todos los factores de orden $e^{O_T(L^2)}$ quedan absorbidos por el exponente cúbico.

**Composición en tiempo.** Dados $T,S>0$ fijos, en (TraC) usamos como $F$ el momento de $\exp(d\widehat X_0(S))$ desde el perfil indicado, promediando sobre una nueva losa independiente. Por el recorte de nivel $K_S$ y la propiedad de Lipschitz del máximo, las dos cotas requeridas para $F$ valen con $C_*$ dependiente de $S,U$. Con entrada $B_{b,T}$ esto representa la continuación desde el ancla espacial $n_T$ a tiempo $t_T$. Sin recortes, sumar las dos corrientes da la corriente de tiempo $T+S$ con extremo $n_T+n_S$. La diferencia respecto de $n_{T+S}$ es de a lo sumo un sitio y el cambio del momento es $o_b(1)$ a $L,T,S$ fijos. Se aplica Hölder, (BE) para el incremento final multiplicado por $b$ y (DerB) para las dos corrientes. En la ley original ambas tienen las distribuciones de sus correspondientes tiempos por estacionariedad, aunque no son independientes.

Para quitar el recorte de la continuación se usa (RC) a tiempo $S$, válido en la ley original también en la segunda losa. Para el producto no recortado se aplica Hölder a la densidad inicial, las dos exponenciales y el evento de fallo. Para la continuación recortada basta además el factor $e^{d K_S}$. La misma cuenta permite recuperar $G_b(S,L)$ desde la entrada $B_b$. Por (Tam) se puede pasar a logaritmos, y queda

$$
\lim_{L\to\infty}\limsup_{b\downarrow0}
\left|\log G_b(T+S,L)-\log G_b(T,L)-\log G_b(S,L)\right|=0.      \tag{SgC}
$$

**Uniformidad al ampliar la ventana.** Para relacionar (SgC) con (TransB) debemos evitar un intercambio injustificado entre tiempo y radio. Para $T\ge1$, $L\ge A_0 T$ y $L\le L'\le2L$ se tiene

$$
\limsup_{b\downarrow0}
|\log G_b(T,L')-\log G_b(T,L)|\le C e^{-kL^3/T^2},              \tag{Tel}
$$

con constantes independientes de $T,L,L'$ y $A_0$ suficientemente grande según $U$. En efecto recortamos las dos corrientes en el mismo tubo menor y al mismo nivel $K_T$. En ambas leyes, tras la sustitución browniana, este momento recortado es el mismo, porque las derivas en el tubo son idénticas. El costo de retirar el recorte se estima por (RC) y Hölder como en (Pos). Los factores adicionales, incluido el paso al logaritmo por (Tam), son a lo sumo $\exp\{C_U(L+T+L^2/T)\}$ y se absorben al fijar $A_0$. En estas comparaciones primero se toman límites superiores con cada radio fijo.

Fijemos $A\ge A_0$. Por telescopio en $AT,2AT,4AT,\ldots$ y un último paso de razón a lo sumo dos, para todo $L\ge AT$ la misma diferencia entre $L$ y $AT$ tiene límite superior acotado por $C e^{-k' A^3T}$, sumando la serie geométrica de errores. Además, para el radio $AT$, (Pos) y (Tam) dan

$$
\limsup_{b\downarrow0}|\log G_b(T,AT)-F_b(u,w)|
\le C e^{-k'A^3T},
$$

con $F_b$ calculada a ese $T,A$. Por (TransB) e (Int) se concluye

$$
\lim_{T\to\infty}\limsup_{L\to\infty}\limsup_{b\downarrow0}
\left|\frac{\log G_b(T,L)}T-\int_w^u Q_b(s)\,ds\right|=0 .
$$

Por último, para $T>0$ fijo y cada entero $q\ge1$, (SgC) permite reemplazar $\log G_b(T,L)/T$ por $\log G_b(qT,L)/(qT)$ sin error en los límites sucesivos $b\downarrow0$, $L\to\infty$. Haciendo después $q\to\infty$ queda (Crit). Este orden de los límites sólo utiliza el principio de invariancia en ventanas fijas.

**Perfil inicial explícito y un solo límite.** Se puede eliminar el parámetro $L$ si se elige desde el inicio la interfaz browniana. Sea $B$ un browniano bilateral estándar independiente de los relojes y

$$
Z(y)=\sqrt\chi B(y)+\chi y\big[u{\bf1}_{\{y\le0\}}+
w{\bf1}_{\{y>0\}}\big].
$$

Iniciamos OSBD con $h_i^{\mathrm{Br}}(0)=-\rho i+b^{-1}Z(i b^2)$, permitiendo alturas reales en la regla de máximos. Para cada $T>0$ fijo y $d=u-w>0$,

$$
\boxed{\displaystyle
\log\mathbb{E} \exp\!\left\{d b\big[h_{n_T}^{\mathrm{Br}}(t_T)
+\rho n_T-t_Tv(\rho)\big]\right\}
=T\int_w^u Q_b(s)\,ds+o(1),\qquad b\downarrow0.} \tag{BrC}
$$

Más aún, al ponderar la ley conjunta por la exponencial de (BrC) dividida por su media, se tiene, en distribución uniforme en compactos y con interpolación lineal,

$$
\boxed{b\big[h_{n_T+j}^{\mathrm{Br}}(t_T)-h_{n_T}^{\mathrm{Br}}(t_T)+\rho j\big]
\ \Longrightarrow\ Z(y),\qquad y=j b^2.}       \tag{Perf}
$$

El parámetro $d$ del peso es la diferencia de las dos inclinaciones. La ley límite de (Perf) conserva ambas derivas.

**Demostración de (BrC) y (Perf).** Fijamos $J>0$ y tomamos $|j|\le\lceil J/b^2\rceil$. Para las dos leyes iniciales, la explícita y la de $\mathbb{E}_{b,L}$, con $h_0(0)=0$, ponemos

$$
z_j=\exp\{db[h_{n_T+j}(t_T)+\rho(n_T+j)-t_Tv(\rho)]\}.
$$

Sea $z_j^R$ la versión con los orígenes restringidos a $|i|\le R$, sin restricción sobre el resto del camino. Para ambas leyes,

$$
\limsup_{b\downarrow0}\mathbb{E}\|z-z^R\|_\infty\le C_{J,T,u,w} e^{-L}
\tag{Ext}
$$

cuando $L$ es grande. En efecto, sobre cada bloque $I_l$ de (Blo), el máximo del peso inicial $\exp\{db[h_i(0)+\rho i]\}$ tiene esperanza a lo sumo $C e^{C(L+|l|)}$. Para la primera ley basta la cota de máximo browniano y para la segunda se usan Cauchy–Schwarz con la densidad inicial y (MaxB) hasta distancia $(|l|+2)N$. Esta cota es uniforme en $l$, pues en la integración de (MaxB) el parámetro en las unidades originales es $2db$.

En el premio de los relojes pasamos de $\rho$ a $r'=\rho-\lambda b\operatorname{sgn}(l)$, con $\lambda$ grande fijo. Al volver a $\rho$ el costo en el exponente es a lo sumo $-d\lambda |l|+C_{J,T,d,\lambda}$ por (CS), ya que $n_T-ct_T=O(1)$. El momento a parámetro $db$ del máximo de los $W_{t_T}^{n_T+j}(r')-t_Tv(r')$ se acota por una constante independiente de $l,L,b$ por (VecB). En unidades reescaladas, sobre un umbral constante que supera $T\lambda^2+1$, el factor adicional de (VecB) es acotado y la tasa es al menos una constante por $\min(y^{3/2}/\sqrt{T},y^2/(1+J),y/b)$. Usamos independencia del perfil inicial y los relojes, elegimos $d\lambda>2C+4$ y sumamos los bloques $|l|\ge L-2$. Esto prueba (Ext).

Sea $\mathcal{I}_b$ la interpolación lineal en la malla, restringida después a $[-J,J]$. Si $F$ es acotada Lipschitz en $C[-J,J]$, la función

$$
\Psi_b(z)=z_0 F\big(\mathcal{I}_b(z/\|z\|_\infty)\big),
\qquad \Psi_b(0)=0,
$$

es Lipschitz uniformemente en $b$ en el cono de vectores no negativos, pues al estimar la diferencia de los dos vectores normalizados podemos multiplicar por la menor de las dos normas. Por (Ext) se puede usar $z^R$ con error $O(e^{-L})$ en límite superior. A $L$ fijo las esperanzas de $\Psi_b(z^R)$ cambian en $o_b(1)$ al pasar de $\mathbb{E}_{b,L}$ al perfil explícito. En efecto se acoplan los ruidos iniciales en la ventana por (IB) bajo la inclinación. Una diferencia uniforme $\epsilon$ en esos ruidos multiplica cada peso restringido por un factor entre $e^{-d\epsilon}$ y $e^{d\epsilon}$, con ceros simultáneos. Las normas de los pesos restringidos tienen segundos momentos acotados a $L$ fijo por (MaxB), la cota de la densidad y (VenB) en la ventana final.

Por otra parte, bajo $\mathbb{E}_{b,L}$ podemos aplicar (TraC) a

$$
B\longmapsto F\!\left(\mathcal{I}_b\big(\exp\{d(B-\max B)\}\big)\right)
$$

con el máximo sobre los nodos de la ventana de observación. La aplicación antes de $F$ tiene constante de Lipschitz a lo sumo $2d$. El factor $z_0$ es exactamente $e^{d X_0(T)}$. En el perfil inicial del lado derecho de (TraC), por (IB) bajo la inclinación, la esperanza de esta función tiende a $\mathbb{E} F(\exp\{d(Z-\max_{[-J,J]} Z)\})$ para cada $L>J+1$ fijo.

Con $F=1$, las comparaciones anteriores y (Crit) dan (BrC), porque a $T$ fijo el término $T\int_w^u Q_b$ está acotado y las transformadas de referencia quedan separadas de cero. Con $F$ general, tras normalizar por esa esperanza y hacer $L\to\infty$, resulta la convergencia del perfil de pesos dividido por su máximo a $\exp\{d(Z-\max Z)\}$. El límite es continuo y estrictamente positivo en el compacto. Se toma el logaritmo, se resta el valor en cero y se divide por $d$. Interpolar antes o después del logaritmo da el mismo límite por continuidad uniforme en toda sucesión que converge uniformemente a una función positiva. Esto prueba (Perf).

En particular, con $u=1/2$, $w=-1/2$ y un desarrollo de segundo orden, el perfil explícito tiene ley inicial

$$
h_i(0)=-\rho i+\sqrt\chi\, B(i)-\tfrac12\chi b |i|
$$

por escala browniana. El logaritmo del momento de (BrC) tiende a $T\chi^2 v''(\rho)/24$ para cada $T>0$. La igualdad con el coeficiente de la presión procede aquí de la composición temporal y la elección simultánea del peso y de las derivas.

## 11. Del control bilateral a la cola derecha de la semilla

Suponemos aquí (Qsup) y (BEu) para los equilibrios de un entorno, de modo que vale (ULoc). No se requiere (IB). Dados $B_0<\infty$ y $\varepsilon>0$, existen $C,k,h_*>0$ tales que, para $0<h\le h_*$, $s h^3\ge1$ y $|r-\rho|\le B_0h$,

$$
\boxed{\mathbb{P}\{|W_s^x(r)-sv(r)|>\varepsilon s h^2\}
\le C e^{-k s h^3}.}               \tag{WLoc}
$$

Se trata de una estimación para cada extremo y pendiente, con constantes uniformes. La cota inferior de contacto sólo se usará al controlar el desplazamiento óptimo.

### 11.1. Corriente con ancla en la característica central

Sea $H_r=|r-\rho|$. Para un horizonte $u>0$ y un equilibrio de pendiente $r$ definimos

$$
Y_u^x(r)=h_x(u)-h_{x-\lfloor cu\rfloor}(0)
+r\lfloor cu\rfloor-u v(r).
$$

Usamos $c$ de la pendiente central en todas las comparaciones. La media sigue siendo cero. Por convexidad y (Qsup),

$$
|v(r\pm a)-v(r)\mp ca|\le C a(H_r+a)
$$

en una ventana suficientemente pequeña. Como en (DerB) obtenemos, para $y\ge1$,

$$
\mathbb{P}\{Y_u^x(r)>y\}\le C e^{-k R(u,y,H_r)},\qquad
R(u,y,H)=\min\{y^{3/2}/\sqrt u,\ y^2/(uH),\ y\},                \tag{YC}
$$

omitiendo el término con $H$ cuando $H=0$. En efecto, se elige $a=\gamma\min\{\sqrt{y/u},y/(uH_r),1\}$ con $\gamma$ pequeña. Al comparar con $W_u^x(r\pm a)$ el costo de centrado es a lo sumo $Cua(H_r+a)+a\le y/4$. El ruido penalizado se controla por (PenB) para $\mu_r$. El costo logarítmico de Chernoff a parámetro $a$ en las dos variables lineales es a lo sumo $Cu(a^3+a^2 H_r)$ por (ULoc), absorbible en $ay/8$ al reducir $\gamma$. Cuando $ay$ está acotado se aumenta $C$. El mismo argumento de Jensen y diferencias espaciales de (VenB), ahora con $\mu_r$, da para $|J|=m$,

$$
\mathbb{P}\{\max_{x\in J}(W_u^x(r)-uv(r))>y\}
\le C e^{-k\min\{R(u,y,H_r),\,y^2/m\}}.                \tag{VC}
$$

En particular la cola superior de (WLoc) se sigue tomando un sitio. La integración de (YC) y la media cero dan

$$
\mathbb{E} (Y_u^x(r))^-\le C(1+u^{1/3}+\sqrt{u H_r}).
\tag{MedC}
$$

### 11.2. Dos tubos y una cola inferior

Por traslación fijamos $n=\lfloor cs\rfloor$, $X_j=Y_s^{j+n}(r)$ y escribimos $X_j^\circ$ para su restricción al tubo $|i-j-cv|\le D$ al tiempo $0\le v\le s$. Tomamos

$$
D=\lceil M s h\rceil,\qquad K=\varepsilon s h^2/4,
$$

con $M$ grande fijo según $B_0,\varepsilon$. Afirmamos que

$$
\mathbb{P}\{X_j^\circ\ne X_j,\ X_j\ge-K\}\le C e^{-k s h^3}.       \tag{TubC}
$$

Presentamos los ajustes de (Tub) para que la cota sea uniforme en $s,h$. Tomamos $u_l=s2^{-l}$, $d_l=\alpha D2^{-l/4}$, con la misma $\alpha$ de (Tub), y nos detenemos en el primer $l_*$ con $d_{l_*}/u_{l_*}\ge8$. Al reducir $h_*$ se tiene $d_l/u_l\le16$ hasta ese nivel. Además $u_{l_*}\ge C_M^{-1}s h^{4/3}\ge C_M^{-1} h^{-5/3}$, luego las celdas tienen duración al menos uno. El argumento determinista de (Tub) deja una celda con extremo derecho dentro del radio $D/2$ y con desplazamiento centrado $\Delta$ de módulo mayor que $d=d_l$.

En esa celda, $u=u_l$, se toma $a=\gamma d/u$. Se fija $\gamma>0$ pequeña y luego $M$ suficientemente grande de modo que

$$
C u a(H_r+a)\le ad/16,\qquad H_r\le a,\qquad ad/4>K .
$$

Esto se puede hacer simultáneamente en todos los niveles pues $d/u\ge\alpha M h$ y $ad\ge\gamma\alpha^2 M^2 s h^2\,2^{l/2}$. Las pendientes auxiliares quedan en el intervalo de (ULoc) al tomar $\gamma$ pequeña y $h_*$ pequeño según $M$.

En la descomposición en tres losas de (Tub) usamos ahora $r$ como pendiente de base, $v(r)$ como centrado y la misma recta de velocidad $c$. La primera parte se controla con (YC) y el ruido espacial mediante (MaxB) y (PenB) bajo $\mu_r$. La parte central se acota por el máximo de los dos $W$ centrados en $r\pm a$ más $ad/16-a|\Delta|$, y se utiliza (VC) en una ventana de longitud $2D+1$. Para la última parte basta (VC) en $r$ en un sitio. Con umbral $ad/16$ en cada término, todas las tasas son al menos $k s h^3 2^{l/2}$. En efecto, además de $ad$, $(ad)^2/D$, $a^2d$ y $(ad)^{3/2}/\sqrt s$, aparecen $(ad)^2/(sH_r)$ para las losas inicial y final, y $(ad)^2/(u(H_r+a))$ para la central. La primera de estas dos últimas tasas está acotada inferiormente por $k s h^3 2^l$ y la segunda por $k a^2 d$. Como en (Tub) queda un término de ruido a lo sumo $a|\Delta|/4$ y se contradice $X_j\ge-K$ en el evento bueno. Sumando $C2^l e^{-k s h^3 2^{l/2}}$ se obtiene (TubC).

Por (MedC), $\mathbb{E} X_j^-/K\le C_{\varepsilon,B_0}[(s h^3)^{-2/3}+(s h^3)^{-1/2}]$ para $h$ pequeño. Basta tratar $s h^3$ suficientemente grande pues en el rango acotado ampliamos la constante de (WLoc). Por ello el segundo tubo, a distancia $8D$ y con un perfil inicial independiente de ley $\mu_r$, satisface $\mathbb{P}(\widetilde X_{8D}^\circ\ge-K/8)\ge1/2$. El argumento de independencia que dio (Rec) se aplica ahora sin paso al límite. La probabilidad de cada error de ruido inicial o de la diferencia espacial entre los dos tubos es a lo sumo $C e^{-k\min(K^2/D,K)}\le C e^{-k' s h^3}$, por (MaxB) y (BE). Se concluye

$$
\mathbb{P}\{X_0^\circ<-K\}\le C e^{-k s h^3}.
$$

Salvo un error de la misma magnitud el máximo del ruido inicial en el radio $D$ es a lo sumo $K$. Al retirarlo, el camino restringido da $W_s^n(r)-sv(r)\ge-2K$. Se obtiene la otra cola de (WLoc).

### 11.3. Conexión con desplazamiento prescrito

Detallamos el paso a una semilla de manera que las hipótesis queden separadas de las que se usaban en [C]. Sólo necesitamos por ahora (Q) en $\rho$ y (BEu) en un entorno. Para una losa de duración $s$ desde un extremo fijo, sea $A(m)$ el premio óptimo a $m$ avances en la exploración inversa. Si $\sigma=\pm1$, tomamos un ganador del perfil a $\rho+\sigma h$. Salvo probabilidad $C e^{-d s h^3}$,

$$
d_1h s\le\sigma(m-cs)\le d_2h s,\qquad
A(m)+\rho m\ge s v(\rho)-C_1 s h^2.                    \tag{Dir}
$$

Se comparan en los mismos relojes los tres máximos en $\rho,\rho+\sigma h,\rho+2\sigma h$ con tolerancia $\varepsilon s h^2$ por la cota anterior. En efecto $\sigma h m$ queda entre el primer y el segundo incremento. Al quitar $\sigma h c s$, el primero es al menos $(\kappa-2\varepsilon)s h^2$ y el segundo a lo sumo $(4K+2\varepsilon)s h^2$, donde $\kappa,K$ son las constantes de (Q). Se elige $\varepsilon<\kappa/4$ y se retira la inclinación extra.

Para $h$ pequeño y $th^3\ge1$ afirmamos que, uniformemente en $|n-ct|\le D_0 h t$ para una constante $D_0>0$,

$$
\mathbb{P}\{ H(t,n)+\rho n < t v(\rho)- C_2 t h^2\}
\le C e^{-d t h^3}.                \tag{Con}
$$

Se reproduce la construcción de [C, sección 9]. Fijamos $1/3<\alpha<1/2$, $p=1-\delta$ con $\delta>0$ pequeño y $D_0=2d_2\delta$. Ponemos $T_j=p^j t$, $h_j=p^{-\alpha j}h$ y detenemos la construcción en el primer $J$ con $h_J\ge h_0$, siendo $h_0$ pequeño fijo. Mientras $j<J$, en la losa final de duración $\delta T_j$ del tiempo restante elegimos por (Dir) el signo del error $e_j=n_j-cT_j$, con $n_0=n$. Restamos del desplazamiento por cubrir $n_j$ el desplazamiento $m_j$ elegido. Si $|e_j|\le D_0 h_j T_j$, resulta

$$
|e_{j+1}|\le\max(D_0-d_1\delta,d_2\delta)h_j T_j
\le D_0 h_{j+1}T_{j+1},
$$

por elección de $\delta$ pequeña. Los objetivos restantes son interiores si $h_0$ es pequeño. Los relojes de cada nueva losa son independientes del pasado explorado, aunque el extremo sea aleatorio. La suma de las probabilidades de fallo de (Dir) se acota por $C\sum_{j\ge0} e^{-d\delta th^3p^{(1-3\alpha)j}}\le C'e^{-d'th^3}$. Al final basta acceder al desplazamiento restante, con fallo a lo sumo $C e^{-d T_J}$ por la cola de Poisson y con premio no negativo. Como $T_J\asymp t h^{1/\alpha}$ está entre múltiplos de $th^3$ y $th^2$, y $\sum_{j<J} \delta T_j h_j^2\le Cth^2$, queda (Con). Se amplían constantes cuando $th^3$ es acotado.

La cota superior para el premio centrado se obtiene de (ULoc) por comparación con $W_t(\rho)$ y Chernoff. Así, para $|n-ct|\le1$ y $1\le x\le c_0t^{2/3}$,

$$
\mathbb{P}\{|H(t,n)+\rho n-tv(\rho)|>xt^{1/3}\}
\le C e^{-d x^{3/2}}.       \tag{DosCol}
$$

En la cota inferior se sustituye $h^2=x t^{-2/3}/C_2$. La falta de acceso se cuenta como fallo.

### 11.4. La transformada antes del límite en tiempo

Suponemos además (IB) con $\chi>0$ y el desarrollo de segundo orden con $K_0=v''(\rho)>0$. Sea $A_0=K_0\chi^2/24$. Afirmamos que, en todo el régimen $b\downarrow0$, $T b^3\to\infty$, $|n-cT|\le1$,

$$
\boxed{\frac1{T b^3}\log\mathbb{E}\exp\{b[H(T,n)+\rho n-Tv(\rho)]\}
\longrightarrow A_0.}  \tag{FinP}
$$

La cota superior es (CLP) por comparación con el máximo. Para no pagar un costo $\log T$ en la inferior, se usan bloques a ambos extremos y se conectan por dos losas independientes.

Fijamos $\varepsilon\in(0,1/4)$ y $\delta>0$. Sea $t=(1-2\varepsilon)T$, $X=t b^3$, $N=\lceil b^{-2}\rceil$, $n_t=\lfloor ct\rfloor$. En la losa central consideramos $Z_j$ como en (Blo) con $r_b=\rho$, $d=1$, $n=n_t$. Entonces $\sum_j\mathbb{E} Z_j\ge\exp\{(A_0+o(1))X\}$. Para $|j|\ge\delta X$ cambiamos la pendiente a $r'=\rho-\lambda b\,\operatorname{sgn}(j)$, con $\lambda>0$ pequeño fijo. El incremento que resulta al volver de $r'$ a $\rho$ en el exponente está acotado por

$$
-\lambda |j|+C\lambda+
(K_0\lambda^2/2+o(1))X.                \tag{Vol}
$$

Esto resulta de $b^2N\ge1$ y del desarrollo de $v$. Necesitamos conservar la constante exacta al maximizar en los $N$ extremos finales.

Para ello prolongamos la losa. Para $s=\zeta t$ con $\zeta>0$ arbitrario fijo y un ganador $x$ del máximo de $W_t^{n_t+x}(r')$ en el bloque de salidas queremos prolongar desde $n_t+x$ hasta $n_t+\lfloor cs\rfloor$. La distancia difiere de $cs$ en a lo sumo $N+1$. Por (Con) con $h=C s^{-1/3}$, dado el pasado esto es posible con probabilidad al menos $1/2$ y premio centrado a $\rho$ de al menos $-C s^{1/3}$, pues $N/s^{2/3}\to0$ para $\zeta$ fijo. Al pasar a $a=r'$, el costo adicional en el exponente es a lo sumo $C\lambda+C\lambda^2 b^3s$. Por composición y la cota del momento del máximo de un solo extremo resulta

$$
\log\mathbb{E} e^{b\max_{x\in I_0}(W_t^{n_t+x}(r')-tv(r'))}
\le (t+s)\Delta_b(r')+ C b s^{1/3}
+ C(1+\lambda+\lambda^2 b^3s).
$$

Por (CLP), dividiendo por $X$ y haciendo después $\zeta\downarrow0$, el límite superior es a lo sumo $A_0$. Este argumento es uniforme en el índice de bloque $j$ porque sólo hay dos pendientes de comparación. Sumando la serie geométrica de (Vol), para $\lambda$ suficientemente pequeño según $\delta$, los bloques lejanos aportan a lo sumo $\exp\{(A_0-\lambda\delta/2)X\}$ eventualmente. Quedan $O(1+\delta X)$ bloques. Elegimos uno de ellos con

$$
\mathbb{E} Z_j\ge\exp\{(A_0-o(1))X\}.
$$

Trasladamos el bloque de salidas de la losa central para que su primer sitio sea $n-\lfloor c\varepsilon T\rfloor$. El origen y el destino ganadores se eligen sólo según esta losa. En los dos intervalos restantes de duración $\varepsilon T$, los desplazamientos para conectar la semilla al origen y el destino a la punta prescrita difieren de $c\varepsilon T$ en a lo sumo $C(\delta b t+N+1)$. Como $N/(bt)=O(1/X)$, usamos (Con) con $h=C'\delta b/\varepsilon$. Para $\varepsilon,\delta$ fijos, los dos éxitos tienen probabilidad conjunta condicional al menos $1/4$ para $T$ grande y el costo total en el exponente es a lo sumo $C\delta^2 T b^3/\varepsilon$. Por concatenación el límite inferior en (FinP) es al menos $(1-2\varepsilon)A_0-C\delta^2/\varepsilon$. Se deja primero $\delta\downarrow0$ y después $\varepsilon\downarrow0$.

### 11.5. Constante de la cola derecha

Sea $\sigma=(K_0\chi^2/2)^{1/3}$. Para toda sucesión $x\to\infty$ con $x=o(T^{2/3})$ y $|n-cT|\le1$,

$$
\boxed{\displaystyle
\lim\frac{1}{x^{3/2}}\log\mathbb{P}\{H(T,n)+\rho n-Tv(\rho)
\ge \sigma x T^{1/3}\}=-\frac43 .}            \tag{MD}
$$

En efecto sea $Z=(H(T,n)+\rho n-Tv(\rho))/(\sigma x T^{1/3})$, $s=x^{3/2}$. Por (FinP) con $b=u\sqrt{x}/(\sigma T^{1/3})$, para $u>0$,

$$
s^{-1}\log \mathbb{E} e^{usZ}\to \Lambda(u)=u^3/12 .
$$

La cota superior es Markov con $u=2$. Para la inferior se inclina por $e^{usZ}$ a $u>2$. La misma identidad en $u\pm h$ implica por Chernoff que en esa ley $Z$ se concentra en $\Lambda'(u)=u^2/4>1$. Volviendo a la ley original en una ventana de radio $\xi$ alrededor de este valor, contenida en $(1,\infty)$, se obtiene el exponente inferior $\Lambda(u)-u(\Lambda'(u)+\xi)$. Hacer $\xi\downarrow0$ y $u\downarrow2$ prueba (MD). La masa en $-\infty$ desaparece al inclinar. La estimación de la cola derecha no identifica la distribución en la ventana de fluctuaciones típicas.

### 11.6. Dos consecuencias para las fluctuaciones y las pendientes

Bajo las hipótesis de (MD), si $H^+$ vale $H$ al haber acceso y cero en caso contrario, entonces

$$
\operatorname{Var} H^+(T,n)\asymp T^{2/3},
\qquad |n-cT|\le1 .
$$

También vale condicionado al acceso. Para el mayorante se integra (DosCol) hasta $c_0T^{2/3}$ y se usa la probabilidad exponencial del evento restante, con Cauchy–Schwarz y el cuarto momento $O(T^4)$ por el conteo factorial. Para el minorante, (MD) implica que para cada $x$ fijo grande la probabilidad de la cola a ese nivel tiene límite inferior positivo. En caso contrario se podría elegir una sucesión de tiempos $T_j$ con esa probabilidad menor que $e^{-j^2}$ y $j=o(T_j^{2/3})$, en contradicción con (MD) al nivel $j$. Por (DosCol) al menos la mitad de la masa está por debajo del nivel $x/2$ para $x$ fijo suficientemente grande. Se toman dos copias independientes para concluir. La probabilidad de falta de acceso decrece exponencialmente.

En cuanto a la interfaz de las secciones 6 a 8, (CLP) y la convergencia de las derivadas de funciones convexas en un punto de diferenciabilidad del límite dan

$$
c_b-c=o(b),\qquad
u_+(b)/b\longrightarrow\chi/2,\qquad
u_-(b)/b\longrightarrow\chi/2.
$$

En efecto la primera fórmula se obtiene derivando en $\theta=0$ la presión centrada y dividida por $b^3$ de (Prom) mediante encaje de secantes. Por convexidad en $b$, $j_b-v(\rho)\sim K_0\chi^2 b^2/8$. Sustituir en (Pend) da primero $u_\pm=O(b)$ y luego los dos límites. Además para $0<q<1$ fijo,

$$
d_q/b^2\longrightarrow
\chi q(1-q)/2 .
$$

Para comprobarlo se sustituye $d=b^2 z$ en el lado izquierdo de (RaQ), se resta $P(b,\rho)$ y se divide por $b^3$. Por (Prom) el límite es

$$
\frac{K_0 z^2}{2q(1-q)}-
\frac{K_0\chi^2}{8}q(1-q).
$$

El cambio de signo a ambos lados de su raíz positiva y la unicidad en (RaQ) prueban la afirmación.

## Qué queda abierto

La parte incondicional no determina el exponente en una pendiente interior prefijada. La cota de orden cinco fuera de conjuntos pequeños no da una cota cúbica. El ahorro logarítmico (SC) y la equivalencia (EquivP) tampoco demuestran que la apertura de la interfaz sea proporcional a $b$.

Para obtener el coeficiente por la ruta de equilibrio falta demostrar (BEu) y (IB), o bien (BE) en una sola pendiente, (IB) y la cota dinámica (UC) por una vía independiente, además de la regularidad puntual de la forma. Para que el coeficiente sea estrictamente positivo se necesitan $\chi>0$ y $v''(\rho)>0$. Las identidades (Afin) y (CoefP) dan objetivos alternativos de una sola pendiente. Se debe controlar el límite espacial a $b$ fijo antes de hacer $b\downarrow0$. La convergencia local de la interfaz por sí sola no permite permutar esos límites. Incluso con las hipótesis de (MD), la identificación de la ley de Tracy–Widom y la convergencia al paisaje dirigido siguen abiertas.
