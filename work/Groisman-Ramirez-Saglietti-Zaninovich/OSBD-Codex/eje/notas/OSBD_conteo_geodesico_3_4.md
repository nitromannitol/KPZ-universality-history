# Las filas omitidas por la geodésica canónica de Poisson LPP

**Proyección diádica del residuo y aproximación a escala de Tracy–Widom**

*Nota para discusión con los coautores · 31 de octubre de 2026*

[Índice de las notas](00_Indice_OSBD.md)

---

En el acoplamiento gráfico, sea $N^{\mathrm{pp}}$ el número de filas de $\{1,\ldots,k\}$ en las que la cadena maximizadora canónica de Poisson LPP no recoge una marca. Fijamos el desempate inferior descrito abajo. Escribimos

$$
\ell=t/k,\quad D=\sqrt{\ell},\quad p=(1+D)^{-2},\quad
\Lambda=\log(2+kt),\qquad \sigma_{t,k}=Dk^{1/3}.
$$

Presentamos un argumento para la siguiente estimación. Usamos las comparaciones, la repulsión y las colas del manuscrito revisado [1] en los enunciados que se indican.

**Proposición 1.** Si $k=t^{a+o(1)}$ y $9/13\le a<3/4$, entonces

$$
\mathbb E|N^{\mathrm{pp}}-kp|=o(\sigma_{t,k}).
$$

En particular, si $9/13<a<3/4$, entonces $N^{\mathrm{pp}}/(kp)\to 1$ en $L^1$.

El conteo es el de una sola cadena. El $N_0$ del Teorema 3.1 de [1] suma filas que alguna cadena maximizadora puede omitir. La pérdida $E_k=L-h_F$ implica además optimizar el costo de reparar la cadena. La proposición no estima ese costo. La convergencia en $L^1$ utiliza una cota de primer momento para parte de la deriva. La estimación de energía completa (52) y la correspondiente cota de varianza continúan abiertas.

<a id="sec-1"></a>

## 1. Dinámica marcada y reducción a los pivotes

A tiempo $s$, sea $A_i$ la altura de Poisson LPP hasta la fila $i$ y sea $C_i$ el máximo desde $s$ hasta $t$ en las filas $i,\ldots,k$. Se usan intervalos de tiempo disjuntos para pasado y futuro. Escribimos $A_0=0$ e $y_i=A_i-A_{i-1}$. El reloj $r$ aplica $T_r$ al perfil pasado. Aumenta $A_i$ en uno para $r\le i<l$, donde $l$ es la primera fila estrictamente a la derecha de $r$ con $y_l>0$, o $k+1$ si no existe. En cada corte se toma el primer maximizador de $A_i+C_i$. Si su altura pasada es cero se usa la etiqueta $0$. Esta es la regla discreta para seguir hacia atrás una cadena óptima. En la palabra de marcas se deshacen sucesivamente las actualizaciones. Si el reloj deshecho está en la fila marcada $r$, es un *hit*, se cuenta la marca, y el antecesor es $r$ si $y_r>0$, o el último $h<r$ con $y_h>0$ (o $0$) en otro caso. Para una etiqueta distinta se conserva la etiqueta. La regla se comprueba comparando los máximos antes y después del reloj y usando que el desempate es por el primer índice. La cadena así elegida tiene $L=L(t,k)$ marcas.

Sea $B=r-h$ el desplazamiento en un hit, incluido $B=0$. Si $I_t$ es la última fila con marca en la cadena, con $I_t=0$ si está vacía, se tiene $\sum B=I_t$ y

$$
N^{\mathrm{pp}}=k-I_t+\sum (B-1)_+.
$$

Los sumandos cuentan intervalos disjuntos de filas omitidas. Con $g_p(b)=(b-1)_+-2pb+p^2(b+1)$ resulta

$$
N^{\mathrm{pp}}-2pk+p^2(k+L)
=\sum_{\mathrm{hits}}g_p(B)+(1-p)^2(k-I_t).
\tag{1}
$$

Un desplazamiento mayor que $c+1$ o un tramo terminal de más de $c$ filas implican que un bloque contiguo de $c$ filas tiene pérdida de borrado cero. Por la Proposición 12.4 de [1], se puede fijar $c=c(a)$ tan grande que el complemento del evento de desplazamientos y tramo terminal acotados contribuya $o(1)$ a las esperanzas de los polinomios de grado fijo en $k$ que usamos. El término fijo $(kt)^{-30}$ de dicha proposición basta para estos usos. En particular $\mathbb E(k-I_t)=O_a(1)$. Por el Teorema 3.1 y $\sum B\le k$,

$$
\mathbb E\sum g_p(B)^2\le C_a\{1+\mathbb E N_0+p^2 k+p^4\mathbb E L\}=O_a(k).
$$

Aquí $g_p(0)=p^2$, $g_p(1)=-2p(1-p)$ y las filas interiores de un desplazamiento $B\ge2$ son omitidas por esa misma cadena. Por isometría, sustituir las recompensas por su deriva en tiempo inverso cuesta $O_a(\sqrt k)$ en $L^2$.

**Norma de energía.** Sea $\mu_s$ la ley del perfil marcado en el corte. Para una arista temporal inversa con tasa $q_s(v,w)$ ponemos $J_s(v,w)=\mu_s(v)q_s(v,w)$. Entonces

$$
\mathcal E_s(f)=\tfrac12\sum_{v,w}J_s(v,w)(f(w)-f(v))^2,\qquad
\|b\|_{-1,s}^2=\sup_f\{2\langle b,f\rangle_{\mu_s}-\mathcal E_s(f)\}.
$$

Los canales de reloj se cuentan con multiplicidad. Si $F_s$ es la tasa de recompensa anterior, la pregunta (52) pide que la integral de $\|F_s-\mu_s F_s\|_{-1,s}^2$ sea $O(k\Lambda^C)$. Para las fuentes que sí acotamos en esa norma usamos $\|\int b_s(Z_s)\,ds\|_2^2\le C\int\|b_s\|_{-1,s}^2\,ds$. Esta desigualdad vale también con ley dependiente de $s$. En la parametrización temporal en la que corre la cadena, sea $u_s(v)=\mathbb E[\int_s^t b_q(Z_q)dq\mid Z_s=v]$. La ecuación hacia atrás tiene término fuente $-b_s$ y dato terminal cero. Aplicando la fórmula de martingala a $u_s$ y a $u_s^2$ se obtiene

$$
\mathbb E(\textstyle\int b_s(Z_s)ds)^2=\mathbb E u_0(Z_0)^2+2\int\mathcal E_s(u_s)ds
=2\int\langle u_s,b_s\rangle_{\mu_s}ds.
$$

Por dualidad y Cauchy–Schwarz, el último miembro es a lo sumo $2(\int\mathcal E_s(u_s)ds\int\|b_s\|_{-1,s}^2ds)^{1/2}$. Esto da la cota con constante 2. Las identidades se obtienen por localización de las martingalas de saltos. Aquí $\int|b_s(Z_s)|ds$ es cuadrado-integrable para cada $t,k$: las fuentes proyectadas y sus diferencias se dominan por una constante determinista, dependiente de $t,k$, por la suma de intensidades de hits. El compensador del número de hits tiene segundo momento finito por la isometría y la dominación del conteo por el total de marcas de Poisson. La martingala de la esperanza condicional del integral terminal es, por tanto, cuadrado-integrable. Su corchete esperado es $2\int\mathcal E_s(u_s)ds$; se obtiene de los saltos $u_s(w)-u_s(v)$, pues el integral acumulado es continuo. Esto justifica el paso al límite. El proceso inverso marcado es markoviano: dados el perfil y el futuro en el corte, la ley del pasado sólo depende del perfil. La etiqueta antecesora se reconstruye de la actualización local. La misma propiedad de Markov vale en el sentido opuesto por reversión.

**Flujos en una fila interior.** Con $y_h>0$ sea $\mathcal C_h=\{J_{T_h y}=h\}$, donde la etiqueta se evalúa usando el mismo futuro para todas las inserciones. Sea $M$ el número de pares iniciales de incrementos nulos de los perfiles $A_{h+j}-A_h$ y $C_h-C_{h+j}$ a la derecha de $h$. Para $d\ge 1$ dentro de la meseta pasada se cumple

$$
\{J_{T_{h+d}y}=h+d\}=\mathcal C_h\cap\{M\ge d\}.
$$

En efecto, si $C_{h+d}<C_h$, una unidad no basta para superar a $h$ con nuestro desempate. En caso de igualdad coinciden todas las restricciones exteriores. Por Mecke, la conductancia de la arista-pivote es $w_*=\pi_s(y)\mathbb P(\mathcal C_h\mid y)$ y la de la inserción a distancia $d$ es $w_d=\pi_s(y)\mathbb P(\mathcal C_h,M\ge d\mid y)$, donde $\pi_s$ es la ley sin marcar. Se depositan todas las recompensas en $(T_h y,h)$. Su peso firmado se obtiene usando

$$
\Psi_p(m)=p^2-2p(1-p)m+(1-p)^2\binom{m}{2}.
$$

Precisamente, la fuente proyectada actúa sobre $f$ por $\sum_h\mathbb E[\mathbf 1_{\{y_h>0\}}\mathbf 1_{\mathcal C_h}\Psi_p(M)f(T_h y,h)]$. La masa integrada de los pivotes ordinarios es a lo sumo $\mathbb E L=O(t)$.

El traslado de cada contribución usa dos aristas reales vía $(y,h)$. Al aplicar Cauchy–Schwarz, el costo en norma dual cuadrática en una familia es a lo sumo una constante por $\sum_{d\ge1} w_dg_p(d)^2+(\sum_{d\ge1}w_dg_p(d))^2/w_*$. Las familias se identifican por reloj y etiqueta. Para el segundo término, Jensen y las identidades $\binom{m}{2}^2=\sum_{d=1}^m(d-1)^3$, $m^2=\sum_{d=1}^m(2d-1)$ dan una cota por $C\sum_{d\ge1}w_d[(d-1)^3+p^2d]$. La integral se acota por $C_a(1+\mathbb E N_0+p^2 k)=O_a(k)$ mediante la estimación de bloques anterior. La regla sirve también si sólo se suman familias de ciertos $h$ en cortes deterministas. Descartaremos directamente los saltos hacia las filas de borde, incluida $0$.

**Una variable común para todas las escalas.** Fijamos $m_0=\lceil K\Lambda^2\rceil$ y sustituimos $\Psi_p(M)$ por $W=\Psi_p(M\wedge m_0)$. El error integrado en módulo está acotado por $\mathbb E\sum_{B>m_0}|g_p(B)|\le Ck\,\mathbb P(\max B>m_0)=o(1)$, por las identidades de flujo. Tenemos $|W|\le Cm_0^2$. Usamos $m_j=2^jm_0$, hasta $N=m_J\in[\tfrac12 k^{1/6},k^{1/6}]$. Suponemos $t$ suficientemente grande para que $m_0<N$.

<a id="sec-2"></a>

## 2. Pendientes y ventanas de corte

Escribimos $\ell=t/k$, $D=\sqrt{\ell}$, $\Lambda=\log(2+kt)$ y $R_e=\lceil\sqrt k\,\Lambda^4\rceil$. Trabajamos con $k=t^{a+o(1)}$, $9/13\le a<3/4$, y con longitudes de bloque $n\le N\le Ck^{1/6}$. Las constantes en las probabilidades excepcionales pueden elegirse para cada $B<\infty$ fijo. Los resultados se entienden para $t$ suficientemente grande. Para un corte $(s,h)$ ponemos

$$
A_h(s)=L((0,s],\{1,\ldots,h\}),\qquad C_h(s)=L((s,t],\{h,\ldots,k\}).
$$

Ponemos $i'=k-h+1$ y $r=\min(h,i')$.

**Comparación espacial en un corte determinista.** Fijemos $h$, $1\le m\le h/2$ y $s\asymp h\ell$. Salvo probabilidad $C_B(kt)^{-B}$,

$$
\left|A_{h+m}(s)-A_h(s)-m\sqrt{s/h}\right|
\le C_B\sqrt{s/h}\left(\sqrt{m\Lambda}+\Lambda+m\sqrt{\Lambda}\,h^{-1/4}+\frac{m^2}{h}\right),
\qquad h\ge R_e/2.
$$

Para verlo añadimos una fila de borde numerada $0$ con un proceso de Poisson $P_\rho$ de tasa $\rho=1+\delta$ y, en el borde de tiempo cero, alturas $B_j=\sum_{v=1}^jg_v(0)$ con huecos geométricos independientes de media $1/\delta$. Estos datos son independientes del interior. Denotemos por $S_i(s)$ el valor estacionario en la fila $i$. El Lema 5.2 del manuscrito, con la fila fuente renumerada como fila $0$, da

$$
S_i(s)=P_\rho(s)+\sum_{v=1}^i g_v(s),\qquad \mathbb E S_i(s)=\rho s+i/\delta.
$$

Para cada $s$ los $g_v(s)$ son independientes entre sí. No se necesita independencia respecto de $P_\rho(s)$. Cuando $\delta\asymp\sqrt{i/s}$ y $s\asymp i\ell$, las colas de Poisson y de sumas geométricas dan $|S_i(s)-\rho s-i/\delta|\le C_B\sqrt{s}\,\Lambda$ con la probabilidad indicada. Para las colas inferiores de las sumas geométricas basta el mismo argumento de Chernoff que en el Lema 5.1, con parámetro negativo.

La representación variacional de $S_i(s)$ tiene dos familias de términos,

$$
P_\rho(z)+L((z,s],\{1,\ldots,i\}),\quad 0\le z\le s,\qquad
B_j+L((0,s],\{j,\ldots,i\}),\quad 1\le j\le i.
$$

Tomemos $\epsilon=K_B\sqrt{\Lambda}\,i^{-1/4}$ y $\delta_+=(1+\epsilon)\sqrt{i/s}$. Para $i\ge R_e/2$ se tiene $\epsilon<1/2$. Todos los términos de la segunda familia son a lo sumo $s+2\sqrt{si}+C_B\sqrt{s}\Lambda$ fuera de un evento de probabilidad $C_B(kt)^{-B}$. En efecto,

$$
j/\delta_++2\sqrt{s(i-j+1)}\le2\sqrt{si}+\sqrt{s/i}.
$$

Las desviaciones uniformes de $B_j$ se controlan por Chernoff y unión sobre $j$, y las de los valores de paso por el Lema 5.4 del manuscrito. Para $\delta_-=(1-\epsilon)\sqrt{i/s}$, todos los términos de la primera familia satisfacen la misma cota superior, pues

$$
(1+\delta_-)z+s-z+2\sqrt{(s-z)i}\le s+2\sqrt{si}.
$$

Se aplica aquí la versión para sufijos del Lema 5.4 y la cota maximal de Poisson para $P_\rho(z)-\rho z$. En estos usos del Lema 5.4 se elige la constante del argumento de Chernoff según $B$, antes de la unión sobre los tiempos y las filas. En ambos casos la media de $S_i(s)$ excede $s+2\sqrt{si}$ en $\epsilon^2\sqrt{si}/(1\pm\epsilon)$. Aumentando $K_B$, en el primer sistema toda ruta óptima empieza por el borde temporal y en el segundo por el borde espacial.

Usamos el primer sistema con $i=h+m$ y el segundo con $i=h$, sobre las mismas filas interiores del campo original. Una ruta del borde temporal hasta $h+m$ cruza una ruta desde el origen hasta $h$. Intercambiando sus colas a partir del cruce se obtiene $S_{h+m}^+(s)-S_h^+(s)\le A_{h+m}(s)-A_h(s)$. Una ruta del borde espacial hasta $h$ cruza una del origen hasta $h+m$, lo que da la desigualdad inversa con $S^-$. Cada diferencia estacionaria es una suma de $m$ geométricas independientes, con desviación respecto de $m/\delta_\pm$ de a lo sumo $C_B\sqrt{s/h}(\sqrt{m\Lambda}+\Lambda)$. La diferencia relativa entre $1/\delta_\pm$ y $\sqrt{s/h}$ es $O_B(\sqrt{\Lambda}\,h^{-1/4}+m/h)$. Esto prueba la comparación. Por reflexión se obtiene la versión para $C_h-C_{h+m}$.

La comparación se puede usar simultáneamente en todos los cortes con los márgenes de aspecto indicados. Aplíquese en una malla de paso $(2+kt)^{-B-5}$, con un exponente mayor en las colas deterministas, y tómese la unión sobre la malla y los enteros $h,m$. Con probabilidad $1-O_B((kt)^{-B})$ ningún intervalo de la malla contiene dos marcas del conjunto de las $k$ filas, por el segundo momento factorial de Poisson. Cada valor de paso cambia a lo sumo en uno entre dos cortes de un mismo intervalo. El argumento es una unión de estimaciones para el campo original y no exige un acoplamiento simultáneo de fuentes con distintos parámetros.

**Localización en una fila seleccionada.** Un pivote seleccionado en $(s,h)$ satisface $A_h(s)+C_h(s)\ge L(t,k)-1$, porque una inserción aumenta un valor de paso a lo sumo en uno. La misma condición vale para un corte atravesado por una cadena óptima, aun cuando en esa fila no recoja ninguna marca. En un evento de probabilidad $1-O_B((kt)^{-B})$, todos estos cortes con $r\ge R_e$ satisfacen

$$
\left|s-\frac{th}{k+1}\right|\le C_B\ell\, k^{1/6}\sqrt r\,\sqrt{\Lambda}.
$$

En particular, se puede reemplazar $\sqrt{\Lambda}$ por $\Lambda$.

Para justificar la ventana, sean $v=s/t$, $w=h/(k+1)$ y $H(v)=\sqrt{vw}+\sqrt{(1-v)(1-w)}$. La pérdida de forma en el corte es $2\sqrt{t(k+1)}(1-H(v))$, referida al máximo $s=tw$. La diferencia entre ese máximo y la forma de $L(t,k)$ es $O(D)$. Además,

$$
2(1-H(v))=(\sqrt v-\sqrt w)^2+(\sqrt{1-v}-\sqrt{1-w})^2.
$$

El Lema 5.4 da una cota superior uniforme de las dos formas parciales con error $C_B\sqrt{t}\Lambda$, y el Lema 14.13 da la correspondiente cota inferior para $L(t,k)$. Así $1-H(v)\le C_B\Lambda/\sqrt k$. Como $\min(w,1-w)=r/(k+1)\gg\Lambda/\sqrt k$, la identidad implica $v\asymp w$ y $1-v\asymp1-w$. Ya se tiene $s\asymp h\ell$ y $t-s\asymp i'\ell$.

En ese rango el Lema 14.13 se aplica también a ambos subrectángulos. Sus escalas de fluctuación son a lo sumo $CDk^{1/3}$, por lo que la pérdida de forma es ahora a lo sumo $C_BDk^{1/3}\Lambda$. La malla anterior permite la unión en $s$ para esta estimación, aumentando las constantes. Usando la identidad una vez más, $|v-w|^2\le C\min(w,1-w)(1-H(v))$. Se obtiene la ventana afirmada.

**Cuerdas dentro de un bloque.** Para cualquiera de estos pivotes, $1\le m\le N$, $0\le j\le m$ y $0\le b\le N-m$, las dos estimaciones anteriores implican

$$
\begin{aligned}
|A_{h+b+j}(s)-A_{h+b}(s)-jD|&\le C_B D(\sqrt{m\Lambda}+\Lambda),\\
|C_{h+b}(s)-C_{h+b+j}(s)-jD|&\le C_B D(\sqrt{m\Lambda}+\Lambda).
\end{aligned}
$$

En efecto, las pendientes locales $\sqrt{s/(h+b)}$ y $\sqrt{(t-s)/(i'-b-j)}$ difieren relativamente de $D$ a lo sumo en $C_B(k^{1/6}\sqrt{\Lambda/r}+N/r+1/k)$. Los errores de comparación estacionaria añaden $C_B(\sqrt{\Lambda}\,r^{-1/4}+N/r)$. Como $N\le Ck^{1/6}$ y $r\ge R_e$, la contribución de todos esos errores a $jD$ está dominada por $C_B D\sqrt{m\Lambda}$. En particular, en la notación de la media de bloque, para $m\ge C_B\Lambda$ suficientemente grande se cumple $|u_m-p|\le C_Bp\sqrt{\Lambda/m}$. La misma estimación para los subtramos sitúa cada perfil a distancia $C_B D(\sqrt{m\Lambda}+\Lambda)$ de su cuerda.

**Filas de borde y varianza temporal.** Para el funcional de saltos de la trayectoria marcada, la contribución de las primeras y últimas $R_e$ filas tiene norma $L^2$ de orden $O_B(R_e)$, también después de pasar al compensador. He aquí el argumento. En las dos filas de corte que delimitan esos bordes, la localización anterior (o su primera estimación, de comparabilidad de tiempos) permite confinar los tramos correspondientes de toda cadena óptima a los rectángulos extremos de duración $CR_e\ell$ y altura $R_e+O(1)$. Esto se ve cortando la cadena en cada una de esas filas. En cada rectángulo el número de marcas recogidas es a lo sumo el máximo de paso del rectángulo, que es $O_B(R_e\ell)$ salvo probabilidad $O_B((kt)^{-B})$ por el Lema 5.4. Los saltos ordinarios, de desplazamiento cero, tienen peso $p^2$ y cuestan por tanto $O_B(p^2 R_e\ell)=O_B(R_e)$.

Para los desplazamientos positivos, las filas recorridas por distintos saltos tienen interiores disjuntos. La suma de desplazamientos con predecesor en los bordes es a lo sumo $2R_e+O(1)$ más el máximo desplazamiento que cruza un borde. La Proposición 12.4 y la unión sobre bloques de una longitud fija suficientemente grande hacen despreciable en segundo momento ese máximo fuera del evento de buena geometría. En efecto, un salto largo evita todas las filas intermedias de un mismo bloque, y siempre se tiene desplazamiento total a lo sumo $k$. Cada peso de salto positivo está acotado en módulo por una constante por su desplazamiento. Las contribuciones excepcionales de los saltos ordinarios se controlan también en segundo momento por el número total de marcas, que es Poisson de media $kt$, eligiendo suficientes potencias de error. Esto da tanto una cota $O(R_e^2)$ para el segundo momento de la suma de los módulos de las recompensas como para la esperanza de la suma de sus cuadrados. La isometría de la martingala compensada y la desigualdad triangular dan la afirmación para el compensador. Es una estimación para el funcional integrado en tiempo. La norma dual instantánea de (52) requiere un argumento adicional.

<a id="sec-3"></a>

## 3. El paso de un bloque a su mitad

Fijemos un bloque derecho de longitud $2n$, con $n\ge 20$ y $D=\sqrt{\ell}\ge 1$. Sean $X,Y$ sus incrementos totales pasado y futuro (el segundo leído en sentido decreciente), y supongamos que $c_0nD\le X,Y\le C_0nD$. Escribimos $p=(1+D)^{-2}$ y $u_m(A,B)=m^2/[(m+A)(m+B)]$. Primero trabajamos en la banda separada. Dados los extremos, las dos composiciones son uniformes e independientes antes de imponer la selección. Esta última impone la barrera $1$ a la diferencia de sus sumas parciales. Denotaremos por $P$ la ley una vez impuesta la barrera, y por $P_0$ la ley anterior.

Sean $(x,y)$ los totales de la primera mitad, $d=1+y-x$ y $g=1+Y-X$. Se supone $g\ge 0$. Si $M$ cuenta los pares iniciales de incrementos nulos, pongamos

$$
V=\Psi_p(M),\qquad \Phi_{2n}=\mathbb E_P V,\qquad \Phi_n=\mathbb E_P[V\mid x,y].
$$

Como $X+Y>0$, se cumple $M<2n$. Si $x+y>0$, el promedio $\Phi_n$ se calcula sólo con el primer bloque de longitud $n$. Mantener la definición condicional cuando $x=y=0$ evita introducir una convención sobre la continuación de la meseta.

**Estimación diádica.** Con $u=u_{2n}(X,Y)$ y una constante dependiente sólo de $c_0,C_0$,

<a id="eq-2"></a>

$$
\mathbb E_P(\Phi_n-\Phi_{2n})^2 \le C\left(\frac{p^4}{n^2}+\frac{p^2(u-p)^2}{n}\right).
\tag{2}
$$

**Ley del punto medio.** Sea $Z_m^b(A,B)$ el número de pares de composiciones débiles de $A,B$ en $m$ partes cuyas sumas parciales satisfacen $S_j^A-S_j^B\le b$. Si $b\ge 0$ y $c=b+B-A\ge 0$, dos caminos no intersecantes dan

$$
Z_m^b(A,B)=\binom{A+m-1}{m-1}\binom{B+m-1}{m-1}
-\binom{A-b+m-1}{m}\binom{B+b+m-1}{m-2}.
$$

El coeficiente es cero para índices inadmisibles. En efecto, las sumas intermedias $S_j^A$ y $b+1+S_j^B$ forman dos filas débilmente crecientes con desigualdad estricta en cada columna. En la representación por caminos norte-este, los puntos iniciales son $(-1,0)$ y $(-2,b+1)$ y los finales $(m-2,A)$ y $(m-3,b+1+B)$. Intercambiar las colas desde la primera intersección da el término sustraído. Denotemos por $H_m(b,c;A,B)$ el cociente de $Z_m^b$ por el primer producto. Por independencia de ambas mitades dados sus totales, la densidad de $(x,y)$ bajo $P$ respecto de $P_0$ es

$$
R(x,y)=\frac{H_n(1,d;x,y)\,H_n(d,g;X-x,Y-y)}{H_{2n}(1,g;X,Y)}
\tag{3}
$$

si $d\ge 0$, y cero en otro caso.

Para $A,B\asymp mD$ se tienen las cotas

$$
H_m(b,c;A,B)\le C\min\{1,(1+b/D)(1+c/D)/m\},
\qquad H_m(1,c;A,B)\ge c_1(1+c/D)/m.
$$

He aquí un modo de comprobar la uniformidad en las alturas de la barrera. Para $b<A$, la fórmula factorial da

$$
1-H_m=(1-1/m)\frac{A-b}{A-b+c+1}\prod_{j=0}^{b-1}\frac{(A-j)(A-j+m-1+c)}{(A-j+c+1)(A-j+m-1)}.
$$

Todos los factores están entre cero y uno. Si $b\le A/2$, el déficit de cada factor del producto es a lo sumo $C[1/(mD)+(c+1)/(mD^2)]$. Se obtiene la cota superior sumando los déficits, incluidos los de los dos factores iniciales. Para $b>A/2$ basta $H_m\le 1$. Con $b=1$, los dos factores iniciales dan la cota inferior (el caso $A\le 1$ es inmediato).

Sobre el evento central $\mathcal D=\{X/4\le x\le 3X/4,Y/4\le y\le 3Y/4\}$, pongamos $J=(|x-X/2|+|y-Y/2|)/(D\sqrt n)$. La fórmula (3) implica

$$
R(x,y)\le C\min\left\{\frac{1+d/D}{1+g/D},\frac{(1+d/D)^2}{n}\right\}\le C(1+J)^2.
$$

Para la última desigualdad se usa $d=(g+1)/2+O(D\sqrt n\,J)$, tomando el primer término si $g\ge D\sqrt n$ y el segundo en otro caso. Fuera de $\mathcal D$ basta $R\le 2n$, pues $H_{2n}(1,g;X,Y)\ge 1/(2n)$.

**Momentos y cancelación.** Bajo $P_0$, $x,y$ son independientes. La representación $Q\sim\mathrm{Beta}(n,n)$, $x\mid Q\sim\mathrm{Bin}(X,Q)$, y la análoga para $y$, dan $\mathbb E_0 J^j\le C_j$ para cada $j$ fijo y $P_0(\mathcal D^c)\le Ce^{-cn}$. En efecto, la densidad de $Q$ es proporcional a $[1-4(Q-1/2)^2]^{n-1}$, y las fluctuaciones binomiales tienen una cola de Hoeffding condicional. Por (3), $\mathbb E_P[J^j\mathbf 1_{\mathcal D}]\le C_j$. En $\mathcal D$, para $v=u_n(x,y)$ se cumple $|v-u|\le CpJ/\sqrt n$ y $u,v\asymp p$.

Recordemos la estimación de un bloque bajo la barrera $1$. Para $v_m=u_m(A,B)$ acotado lejos de uno y $A+B>0$, el promedio de $V$ difiere de $f(v_m)=[(v_m-p)/(1-v_m)]^2$ en a lo sumo $C(pv_m+v_m^2)/m$. Se obtiene sumando la cola exacta $Z^1_{m-j}(A,B)/Z^1_m(A,B)$ contra $\Psi_p(j)-\Psi_p(j-1)$. Para dar el detalle de esta suma, escribamos $H_m=H_m(1,1+B-A;A,B)$. Si $A\ge 2$ y $b=1$,

$$
H_m=1-(1-1/m)f_m,\qquad f_m=\frac{A(A-1)}{(B+1)(B+2)}\left(1+\frac{B+1-A}{A+m-1}\right).
$$

Para $A\le 1$ vale $H_m=1$. En el otro caso, con $e=B+1-A\ge 0$, se tiene $f_m\le (A-1)/(A+e+1)$ para $m\ge 1$ y $m|H'_m|\le CH_m$. En efecto, la contribución de derivar $1-1/m$ es $f_m/m\le H_m$; la restante es a lo sumo $mA(A-1)e/[(B+1)(B+2)(A+m-1)^2]\le 1-f_m$. Para $j\le m/2$ el cociente de factores de selección es $1+O(j/m)$ y el cociente de cuentas libres difiere de $v_m^j$ en a lo sumo $Cv_m^j j^2/m$. Para $j>m/2$ basta $mv_m^j$. Al sumar los errores, $j=1$ lleva un factor $O(p)$ y los demás términos arrancan en $v_m^2$. Como $|f(v)-f(u)|\le C[|u-p||v-u|+|v-u|^2]$ en $\mathcal D$, los momentos de órdenes dos y cuatro de $J$ dan (2) sobre este evento.

Para controlar $\mathcal D^c$ sin perder potencias de $D$, se tiene $|\Phi_n|\le Cn^2(p^2+v^2)$: cuando $x+y>0$ se usan en la fórmula de cola los dos valores $j=1,2$, para los que $P(M\ge j\mid x,y)\le Cv^j$; cuando $x=y=0$ valen $v=1$, $M<2n$. Además $\mathbb E_0[(v/p)^8]\le C$ uniformemente. Para verlo, dado $Q$ una cota de Chernoff en $x<XQ/2$ da $\mathbb E_0[(n+x)^{-8}\mid Q]\le C(n+XQ)^{-8}$. Se integra usando $\mathbb E Q^{-8}\le C$ para $n\ge 20$ y luego se usa independencia. Así, Cauchy–Schwarz, $R\le 2n$ y la cola de $\mathcal D^c$ acotan la contribución restante por $Cp^4 n^5e^{-cn/2}\le C'p^4/n^2$.

**Paredes inactivas con alta probabilidad.** Fijados los extremos y las líneas exteriores, supongamos que la ley efectiva de la banda es $\widehat P=P(\cdot\mid T)$, donde $T$ es el evento de respetar las paredes interiores y $P(T^c)\le\eta\le 1/2$. Por ejemplo, basta exhibir un tubo contenido en $T$ cuya probabilidad de salida bajo el puente ya seleccionado sea a lo sumo $\eta$. Para cualquier sub-$\sigma$-álgebra $\mathcal F$,

$$
\mathbb E_{\widehat P}\left[\left(\mathbb E_{\widehat P}[V\mid\mathcal F]-\mathbb E_P[V\mid\mathcal F]\right)^2\right]\le\frac{4\|V\|^2_\infty}{1-\eta}\eta.
$$

En efecto, con $q=P(T\mid\mathcal F)$, la diferencia es $(1-q)(\mathbb E_P[V\mid\mathcal F,T]-\mathbb E_P[V\mid\mathcal F,T^c])$ donde $q>0$, y la densidad marginal de $\widehat P$ es $q/P(T)$. Aplicando esta desigualdad a $\sigma(x,y)$ y a la $\sigma$-álgebra trivial, (2) sigue valiendo para los proyectores de $\widehat P$ con el término adicional $Cn^4\eta$, ya que $|V|\le Cn^2$. En particular se puede tomar $\eta=(kt)^{-B}$ en todo exterior para el que se haya demostrado esa cota de salida.

<a id="sec-4"></a>

## 4. Comparación de energías

En un corte determinista, los perfiles pasado y futuro se realizan como las primeras partes de dos arreglos de Gelfand–Tsetlin independientes. El segundo se lee en orden inverso de filas. A tasas iguales, la ley de cada patrón completo es uniforme dada su forma de mayor nivel. Esto resulta de la ramificación de Schur y de la identidad de entrelazamiento en [2, sección 3]. Para la identificación conjunta de las alturas por nivel también basta aplicar RSK a la palabra de marcas con el alfabeto ordenado por fila y restringirla sucesivamente a sus primeras letras del alfabeto.

Para el bloque de $m$ filas que sigue a $h$ fijamos las particiones en sus dos extremos, las coordenadas de todas las líneas inferiores y las dos primeras líneas fuera de los interiores del bloque. Denotemos por $\mathcal O_m$ estos datos. Las $\sigma$-álgebras disminuyen cuando se duplica $m$. En presencia del pivote $\mathcal C_h$ la restricción a la derecha es $A_i+C_i\le A_h+C_h+1$ para todo $i>h$. En los índices cuyo perfil se eleva al insertar en $h$, $A_i=A_h$ y $C_i\le C_h$, así que la restricción aparente más fuerte ya se cumple. A la izquierda se exige $A_i+C_i\le A_h+C_h$, por el desempate. Por tanto las restricciones exteriores están fijas, y en el bloque queda exactamente $U_j\le V_j+1$ con los pisos y techos descritos en la sección siguiente. En una fibra de masa positiva ponemos

$$
S_m=\mathbb E[W\mid\mathcal O_m,\mathcal C_h,y_h>0].
$$

Siempre entenderemos una fuente en estas variables como densidad sobre el grafo original. Más precisamente, para un peso $b=b(h,s,\text{patrones})$, su acción sobre un test $f$ es

$$
\sum_h\mathbb E[\mathbf 1_{\{y_h>0\}}\mathbf 1_{\mathcal C_h}bf(T_hy,h)].
$$

En particular su norma temporal en $L^1$ está acotada por la integral de $\sum_h\mathbb E[\mathbf 1_{\{y_h>0\}}\mathbf 1_{\mathcal C_h}|b|]$. Escribiremos $d\nu_s$ para la medida finita que aparece en esta última suma.

**Dos caminos con extremos y paredes fijos.** Para la ley uniforme del par en una fibra de $m$ filas se tiene

$$
\operatorname{Var}_{\Omega}f\le C(3+m+X+Y)^2\,|\Omega|^{-1}\sum_{v\sim w}(f(v)-f(w))^2.
\tag{4}
$$

En esta suma un movimiento cambia en una unidad una sola suma parcial. Para comprobarlo, usar los dos caminos norte-este descritos en la sección anterior. Los corredores son fijos. Se pueden imponer ambos en un único dominio: el paso horizontal de índice $j$ de la curva inferior lleva el piso $\alpha_j$, y el de la curva superior el techo $\beta_j+2$; en la misma abscisa el piso añadido a la superior corresponde al índice anterior, y el techo añadido a la inferior al índice siguiente. Son redundantes por monotonía y disjunción. Al girar el dibujo, las dos curvas son caminos de pasos $\pm1$. La anchura total en la coordenada diagonal es a lo sumo $3+m+X+Y$.

Usamos la dinámica de torres de Wilson [4, secciones 5.2–5.3, ec. (9)], con relojes de tasa uno por sitio. Un intento de giro bloqueado por la otra curva mueve ambas a tasa $1/2$ si el movimiento es compatible con la frontera. La contracción por acoplamiento monótono con el peso seno en las diagonales da una tasa espectral $\ge c/(3+m+X+Y)^2$. Para pasar de la ecuación (9) de Wilson a tiempo continuo se multiplica por el número de sitios elegibles. El factor prefactor en la probabilidad de no coalescencia no altera su tasa exponencial a tiempo largo. Los extremos pueden estar en diagonales distintas: en el acoplamiento las diferencias se prolongan por cero, y los intentos prohibidos por paredes sólo mejoran la desigualdad de contracción. Las configuraciones forman un solo componente, como también se ve bajando en orden topológico las coordenadas a sus mínimos factibles. Una torre doble se descompone en dos giros simples, primero el de la curva libre. Una arista simple determina la diagonal, la curva y la otra curva bloqueada, por lo que sólo aparece un número universal de veces en estas descomposiciones. Cauchy–Schwarz compara las dos formas con factor universal y prueba (4).

**Retorno a los relojes de Poisson.** En el patrón pasado, $T_h$ eleva en uno las primeras partes de los niveles $h,\ldots,h+j_0-1$, donde $h+j_0$ es el primer nivel de incremento positivo. Si $X>0$, $1\le j_0\le m$. Se preservan las desigualdades entrelazadas y la partición del nivel $k$, aun si $h+j_0=k$. Así la masa del patrón imagen es exactamente la del original. Dado $j_0$ la transformación es inyectiva, luego la multiplicidad total es a lo sumo $m$.

Si se sube $U_i$ en uno, se tenía $U_{i+1}>U_i$. En el perfil postinserción la altura a la derecha de $h$ es $A_h+\max(1,U_i)$. Cuando $U_i=0$ las dos imágenes coinciden. Cuando $U_i>0$ ambas imágenes difieren por el reloj $h+i$, que se frena en el nivel siguiente. Manteniendo el mismo futuro, la imagen superior selecciona $h$ y al deshacer ese reloj se conserva la etiqueta $h$. Es una arista de conductancia $\pi_s(x)\mathbb P(J_{T_{h+i}x}=h\mid x)$ con $x=T_h y$. La proyección de las masas de los patrones que usan esa arista se domina por $m$ veces tal conductancia. Al sumar sobre $h,i$ no hay factor adicional: el extremo marcado fija $h$ y el reloj fija $i$. Los movimientos del futuro dejan fijo el test. Si $X=0$ el test ya es constante en la fibra.

Por Cauchy–Schwarz condicional y (4), para cualquier conjunto de fibras medible en el exterior y cualquier peso $b$ centrado en cada fibra, su fuente proyectada $\mathcal{B}_s$ satisface

<a id="eq-5"></a>

$$
\|\mathcal{B}_s\|_{-1,s}^2 \le Cm\int_{\text{fibras retenidas}}
(3+m+X+Y)^2\,\mathbb{E}[b^2\mid\mathcal{O}_m,\text{pivote}]\,d\nu_s.
\tag{5}
$$

En efecto, se aplica Cauchy–Schwarz a la suma de covarianzas de $b$ y $f(T_h y,h)$; la suma de los cuadrados de gradientes del test, con las masas originales de las fibras, queda acotada por $Cm\mathcal{E}_s(f)$. No se añade a la forma de Dirichlet ninguna transición del arreglo auxiliar.

<a id="sec-5"></a>

## 5. Las segundas líneas

Fijemos una fila interior $h$, un corte $s$ en su ventana determinista $W_h$ y una longitud $m\le k^{1/6}$. Usaremos $D=\sqrt\ell$, $r=\min(h,k-h+1)$ y $q_f=k-h+1$. Suponemos $r\ge R_e=\lceil\sqrt k\,\Lambda^4\rceil$. En estas ventanas $s\asymp h\ell$ y $t-s\asymp q_f\ell$. Las constantes en las probabilidades de excepción pueden elegirse para obtener cualquier potencia fija $(kt)^{-b}$.

Sean $\lambda^{+,i}$ y $\lambda^{-,i}$ las particiones en el nivel $i$ de los arreglos del pasado y del futuro, este último con las filas en orden inverso. Con $A_h=\lambda_1^{+,h}$ y $C_h=\lambda_1^{-,q_f}$, fijamos el exterior, los extremos y todas las líneas inferiores en el bloque. Las restricciones de las segundas líneas sobre las sumas parciales son

$$
U_j\ge\alpha_j=\lambda_2^{+,h+j+1}-A_h,\qquad
V_j\le\beta_j=C_h-\lambda_2^{-,q_f-j+1},\qquad 1\le j<m.
$$

La ley en esta fibra, condicionado también el pivote, es uniforme con esas restricciones, $U_j\le V_j+1$ y extremos $(X,Y)$. Es importante distinguir las paredes $\alpha_j,\beta_j$ de las cotas automáticas del puente, $0\le U_j\le X$ y $0\le V_j\le Y$.

### De una pared próxima a la cuerda a una brecha pequeña

Supongamos $cmD\le X,Y\le CmD$, y pongamos $w_m=KD(\sqrt{m\Lambda}+\Lambda)$, con $K$ fijo suficientemente grande. Decimos que falla el tubo si para algún $1\le j<m$ se cumple

$$
\alpha_j>jX/m-w_m\qquad\text{o}\qquad \beta_j<jY/m+w_m.
$$

Se usan los pisos y techos crudos dados arriba, aun si una restricción es redundante. Probaremos la cota de flujo en un corte determinista

<a id="eq-6"></a>

$$
\mathbb{P}(\text{pivote }h,\;cmD\le X,Y\le CmD,\;\text{falla el tubo})
\le C_b\frac{m^2\Lambda^{C_b}}{r}+(kt)^{-b}.
\tag{6}
$$

Por las comparaciones de la sección 2, salvo un evento de probabilidad $O_b((kt)^{-b})$, en la ventana $W_h$ se tiene $|U_j-jX/m|+|V_j-jY/m|\le C_bD(\sqrt{m\Lambda}+\Lambda)$ para todos los índices del bloque. Si falla un piso, entonces en cierto índice $U_j-\alpha_j\le C_bw_m$; si falla un techo, $\beta_j-V_j\le C_bw_m$. En ambos casos se obtiene una brecha entre niveles consecutivos. Para pasar a una brecha en el mismo nivel se suma a lo sumo un incremento de la primera línea. Todos esos incrementos cuestan a lo sumo $C_bD\Lambda$ con la misma probabilidad, también en los $\lceil\sqrt m\rceil+1$ niveles adyacentes en el sentido de aumentar el número de filas.

Sea $i$ uno de los niveles con brecha pequeña y $\gamma_i=\lambda_1^i-\lambda_2^i$. Por entrelazado,

$$
\gamma_{i+d}\le\gamma_i+\lambda_1^{i+d}-\lambda_1^i\le C_bD\sqrt m\,\Lambda,
\qquad 0\le d<\lceil\sqrt m\rceil.
$$

Los niveles adicionales existen por $r\ge R_e$. Así, al menos $\lceil\sqrt m\rceil$ de los $m+\lceil\sqrt m\rceil+2$ niveles considerados tienen brecha de ese orden. Para un nivel determinista $i$ y un tiempo $T$, la Proposición 5.8 del manuscrito da

$$
\mathbb{P}(\gamma_i+1\le z)\le Cz^3\sqrt i\,T^{-3/2}\qquad(z\ge 1).
$$

Como $T\asymp i\ell$, en los niveles del pasado el lado derecho es $O(m^{3/2}\Lambda^3/h)$, y en los del futuro es $O(m^{3/2}\Lambda^3/q_f)$. Sumando sobre los niveles y dividiendo por $\lceil\sqrt m\rceil$ se obtiene (6). La repulsión se aplicó a niveles y tiempos deterministas. La selección por la geodésica sólo se usó para restringir los cortes a sus ventanas.

En particular, usando $|W_h|\le C\ell\sqrt r\,k^{1/6}\Lambda^C$ y $\sum_h r^{-1/2}\le C\sqrt k$, el flujo integrado de esos pivotes es a lo sumo $C_b\ell k^{2/3}m^2\Lambda^{C_b}$, aparte de un error que puede hacerse menor que cualquier potencia inversa fija de $kt$. En esta estimación, como en la anterior, el flujo no ha sido dividido por la probabilidad de que una fila sea seleccionada.

### La media en un primer bloque desfavorable

En un primer bloque de longitud $m=m_0$, que puede ser una potencia fija de $\Lambda$, no hay un bloque anterior disponible al que cargar un fallo. Fijemos otra vez todos los datos de la fibra, y supongamos $cmD\le X,Y\le CmD$. Sea

$$
g=\lambda_1^{-,q_f}-\lambda_2^{-,q_f}.
$$

Todos los techos futuros satisfacen $\beta_j\ge g$. En la ley uniforme seleccionada de $(U,V)$, quitar los pisos de $U$ disminuye el par en orden estocástico. En efecto, con los techos y $U\le V+1$ el soporte es un subretículo, y añadir los pisos equivale a condicionar por un evento creciente. A continuación imponemos la condición decreciente $V_{m-1}\le g$, lo que disminuye el par una vez más. En la ley que resulta, todos los techos anteriores son redundantes y las posiciones interiores tienen exactamente la ley del par libre seleccionado con extremos artificiales

$$
x'=\min(X,g+1),\qquad y'=\min(Y,g).
$$

Esto se verifica contando las sucesiones interiores. Sus máximos son a lo sumo $x',y'$, y en el último paso se llega a los extremos fijos. Se cumple $x'\le y'+1$. Cuando $g=0$ y $X>0$, los extremos artificiales son $(1,0)$.

Como una meseta inicial más larga es un evento decreciente, sus colas en la fibra original están acotadas por las del último puente. Sea $u'=m^2/[(m+x')(m+y')]$. La fórmula del determinante, o su factor de selección entre $1/m$ y $1$, da $\mathbb{P}(M_m\ge d)\le m(u')^d$ para $1\le d<m$. El extremo $d=m$ no contribuye pues $X,Y>0$. Además,

$$
u'\le C\left(p+\frac{m^2}{(1+g)^2}\right),\qquad p=(1+D)^{-2}.
$$

De $|\Psi_p(M_m)|\le p^2+2pm\,\mathbf{1}_{\{M_m\ge1\}}+m^2\mathbf{1}_{\{M_m\ge2\}}$ se sigue, uniformemente en las paredes,

$$
\left|\mathbb{E}[\Psi_p(M_m)\mid\text{datos exteriores, pivote}]\right|
\le Cm^C(p^2+(1+g)^{-4}).
\tag{7}
$$

Para integrar el segundo sumando de (7) podemos descartar el indicador del pivote y de las paredes. Por sumación por partes y repulsión cúbica,

$$
\mathbb{E}(1+g)^{-4}
\le C\sum_{d\ge1}d^{-5}\mathbb{P}(1+g\le d)
\le C\sqrt{q_f}\,(t-s)^{-3/2}
\le\frac{C}{q_f\ell^{3/2}}.
$$

Por las ventanas $W_h$, la integral de este término sumada sobre $h$ es a lo sumo

$$
C\Lambda^C\frac{k^{1/6}}{\sqrt\ell}\sum_h\frac{\sqrt r}{q_f}
\le C\Lambda^C\frac{k^{2/3}}{\sqrt\ell}.
$$

Para el término $p^2$ se conserva el indicador de fallo del tubo. Por (6) su integral es a lo sumo $Cp^2\ell k^{2/3}\Lambda^C$. Los dos términos son $o(\sigma_{t,k})$ para $a<3/4$ fijo, pues $\sigma_{t,k}=k^{1/3}\sqrt\ell$ y $k^{1/3}/\ell=t^{4a/3-1+o(1)}$. Los factores polilogarítmicos de $m_0$ están absorbidos en $\Lambda^C$. Las excepciones a los extremos característicos se estiman separadamente con la cota para las pendientes. La conclusión aquí es una cota temporal en $L^1$ de la media del primer bloque sobre los pivotes desfavorables.

<a id="sec-6"></a>

## 6. Suma sobre las escalas y demostración de la proposición

Ponemos $W_h=\{s:|s-th/(k+1)|\le C\ell k^{1/6}\sqrt r\,\Lambda\}$ y nos restringimos a $r\ge R_e$, $s\in W_h$. La sección de pendientes controla el costo de la restricción. Fuera de las ventanas interiores la masa del pivote es $O_B((kt)^{-B})$ por corte y fila. Para los pesos truncados su contribución integrada en módulo es despreciable.

Llamamos bueno al exterior a escala $m$ cuando

$$
|X-mD|+|Y-mD|\le K_1D(\sqrt{m\Lambda}+\Lambda)
$$

y se satisface el criterio de tubo de la sección anterior con $w_m=K_2D(\sqrt{m\Lambda}+\Lambda)$. Usamos los pisos y techos crudos, con la misma constante $K_2$ en todas las escalas. Escribimos $G_m$ para el indicador del exterior bueno. Si se cumple $G_m$, el puente libre seleccionado sale del tubo con probabilidad $O_B((kt)^{-B})$. En efecto, para un puente libre de $m$ partes y total $X$, $U_j+j$ es el estadístico de orden $j$ de una muestra uniforme de $m-1$ elementos de $\{1,\ldots,X+m-1\}$. Sus dos colas a distancia $w_m$ son colas hiper-geométricas: Hoeffding para el número de elementos de la muestra a un lado del umbral, y la unión sobre $j$, dan probabilidad $O_B((kt)^{-B-2})$. Aquí $X\asymp mD$, por lo que dicha distancia altera la media de ese número en al menos $cK_2\sqrt{m\Lambda}$ cuando el umbral está en el soporte. Lo mismo vale para $Y$. El condicionamiento por el máximo cuesta a lo sumo $m$. Si $m\ge m_0$, en el puente libre la probabilidad de que los primeros $m_0$ pares sean nulos es a lo sumo $m(Cp)^{m_0}$, por el cociente de cuentas libres y el costo de la selección. La versión truncada utilizada en los proyectores tiene por tanto la misma estimación, con error $O_B((kt)^{-B})$, para la media y el segundo momento de la diferencia diádica. Para el hijo se condiciona por todo su exterior; en el puente libre esto sólo cambia el cálculo por punto medio si ambos totales del hijo son cero. Ese caso está incluido en la parte atípica del argumento de momentos. Por las estimaciones de un bloque y su mitad, en las fibras buenas

<a id="eq-8"></a>

$$
|S_m|\le Cp^2\Lambda/m+O_B((kt)^{-B}),
\tag{8}
$$

$$
\mathbb{E}[(S_{m/2}-S_m)^2\mid\mathcal{O}_m,\text{pivote}]
\le Cp^4\Lambda/m^2+O_B((kt)^{-B})\qquad(m\ge 2m_0).
\tag{9}
$$

**Herencia del tubo.** En el evento de pendientes de la sección 2, los dos criterios de pendiente se cumplen a todas las escalas en las ventanas, eligiendo $K_1$ suficientemente grande. Para $i\le m$, las cuerdas de los bloques $m$ y $2m$ difieren a lo sumo en $C_0D(\sqrt{m\Lambda}+\Lambda)$, con $C_0$ independiente de $K_2$. Sus paredes crudas en esos índices son las mismas. Como $w_{2m}-w_m=K_2(\sqrt2-1)D\sqrt{m\Lambda}$ y $m\ge m_0$, basta tomar $K_2$ suficientemente grande para que $G_{2m}=1$ implique $G_m=1$ en ese evento. Se eligen primero los exponentes de excepción, luego las constantes de las pendientes y por último $K_2$. En consecuencia $\int\sum_h\mathbb{P}(\text{pivote},G_{2m}=1,G_m=0)\,ds=O_B((kt)^{-B})$ tras ajustar el exponente inicial. Se usa esta afirmación sólo en primer momento. No se multiplica una diferencia centrada por un evento interior.

**Identidad de ensamblaje.** Trabajamos bajo la medida del pivote, inicialmente sobre el espacio ampliado de los dos patrones. Para $m=2^jm_0<N$ se tiene exactamente

$$
G_mS_m-G_{2m}S_{2m}=G_{2m}(S_m-S_{2m})+G_m(1-G_{2m})S_m-(1-G_m)G_{2m}S_m.
\tag{10}
$$

Al sumar, se añade en la base $W-S_{m_0}+(1-G_{m_0})S_{m_0}$ y arriba $G_NS_N$. Sólo después se proyectan las fuentes sobre el proceso marcado. El primer término en (10) está centrado dada $\mathcal{O}_{2m}$ por la propiedad de torre.

**Términos de energía.** En la base se retienen primero las fibras con $X+Y\le Cm_0D$; el resto tiene masa integrada despreciable en las ventanas por la comparación estacionaria, y $|W|+|S_{m_0}|\le Cm_0^2$. Para el peso centrado $W-S_{m_0}$ en las fibras retenidas, (5) da

$$
\int\|\mathcal{B}_s^{\mathrm{base}}\|_{-1,s}^2\,ds
\le C\Lambda^C\ell\,\{p^4\mathbb{E}L+p^2k+\mathbb{E}N_0+1\}
\le C_\varepsilon k\ell^\varepsilon\Lambda^{C_\varepsilon}.
$$

En efecto, $W^2\le Cm_0^4[p^4+p^2\mathbf{1}_{\{M\ge1\}}+\mathbf{1}_{\{M\ge2\}}]$. Al integrar, las dos indicadoras se cargan respectivamente al flujo de saltos de desplazamiento 1 y 2, mediante la identidad de eventos de la sección 1. Los segundos omiten una fila distinta cada vez. Para la última desigualdad se usa el Teorema 3.1 de [1], que da $\mathbb{E}N_0\le C_\varepsilon\Lambda^{C_\varepsilon}(k\ell^{-1+\varepsilon}+k^{3/4}\ell^{-1/2+\varepsilon}+\sqrt k)$, junto con $\ell\le\sqrt k$ en la franja considerada.

Para el primer término de (10), las ecuaciones (9) y (5), junto con $\int d\nu_s\,ds\le Ct$, acotan su energía integrada por $Ck\,mp^2\Lambda+o(1)$ a escala $m$. Por la desigualdad temporal y la suma geométrica de las normas, la norma $L^2$ de la suma es a lo sumo $C\sqrt{kNp^2\Lambda}+o(1)$. La base cuesta a lo sumo $C_\varepsilon\sqrt{k\ell^\varepsilon\Lambda^{C_\varepsilon}}$. Para cada $a<3/4$ fijo se elige $\varepsilon>0$ de modo que ambas cantidades sean $o(\sigma_{t,k})$.

**Términos de primer momento.** El último término de (10) es despreciable por la herencia del tubo y el truncamiento. Para el segundo, el hijo es bueno y por tanto (8) se aplica. Un fallo de pendiente en el padre tiene masa despreciable. La estimación (6) integrada da que el costo en $L^1$ a escala $m$ es a lo sumo $C(p^2\Lambda/m)\,\ell k^{2/3}(2m)^2\Lambda^C+o(1)$. La suma sobre $m$ y la media terminal $G_NS_N$ cuestan juntas a lo sumo

$$
C\Lambda^C\{tp^2Nk^{-1/3}+tp^2/N\}\le C\Lambda^C k^{5/6}/\ell.
$$

En la primera escala se aplica (7) en el evento $G_{m_0}=0$. El costo es $C\Lambda^C(k^{2/3}/\sqrt\ell+p^2\ell k^{2/3})$ más un término despreciable. Todos estos costos son $o(\sigma_{t,k})$ para $a<3/4$, pues sus cocientes están acotados por una potencia logarítmica por $k^{1/3}/\ell$ o $(k^{1/3}/\ell)^{3/2}$. Las capas de borde cuestan $C\sqrt k\Lambda^4=o(\sigma_{t,k})$.

**Conclusión.** Hemos controlado el funcional temporal sin sustraerle su media. Los términos tratados en energía están centrados en cada corte y los restantes son pequeños en módulo en primer momento. Sumando el costo del traslado al pivote y el de la martingala de recompensas, se obtiene $\mathbb{E}|\sum_{\mathrm{hits}}g_p(B)|=o(\sigma_{t,k})$. Por el Lema 14.13 de [1], $\mathbb{E}|L-t-2\sqrt{tk}|=O(\sigma_{t,k})$. Como $p^2(k+t+2\sqrt{tk})=pk$, (1) prueba la Proposición 1. Para $a>9/13$ se cumple $\sigma_{t,k}/(kp)\asymp\ell^{3/2}/k^{2/3}\to0$. La deducción sólo concierne al conteo de filas omitidas por la cadena canónica.

## Referencias

[\[1\]](osbd_revised.md) Manuscrito de trabajo revisado de OSBD, versión del 31 de octubre de 2026. Se utilizan los Teoremas 3.1 y 3.2, los Lemas 5.2, 5.4, 10.1, 10.2 y 14.13 y las Proposiciones 5.8 y 12.4. El artículo público que motivó este proyecto es *GUE Fluctuations Near the Axis in One-Sided Ballistic Deposition*, arXiv:2504.15837.

[2] J. Warren y P. Windridge, *Some examples of dynamics for Gelfand–Tsetlin patterns*, Electron. J. Probab. 14 (2009), sección 3. arXiv:0812.0022.

[3] I. Gessel y G. Viennot, *Binomial determinants, paths, and hook length formulae*, Adv. Math. 58 (1985), 300–321.

[4] D. B. Wilson, *Mixing times of lozenge tiling and card shuffling Markov chains*, Ann. Appl. Probab. 14 (2004), secciones 5.2–5.3. arXiv:math/0102193.
