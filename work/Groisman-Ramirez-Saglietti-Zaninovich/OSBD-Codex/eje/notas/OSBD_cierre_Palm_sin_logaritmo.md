# OSBD: cierre de la estimación de Palm

Eliminación del logaritmo en el umbral $k=o(t^{9/13})$

NOTA DE TRABAJO CON DEMOSTRACIÓN · 9 de noviembre de 2026

[Índice de las notas](00_Indice_OSBD.md)

---

Usamos el manuscrito revisado [M], la factorización canónica de [P] y las correcciones locales de [R]. Escribimos

$$
\ell=t/k,\qquad D=\sqrt\ell,\qquad \Lambda=\log(2+kt),\qquad
 \sigma_{t,k}=Dk^{1/3},\qquad E_k=L(t,k)-h_F(t,k).
$$

Las cantidades están acopladas por las mismas filas de Poisson. Las convenciones reflejadas para la reparación son las de [M, sección 12]. Las citas “Proposición 6.2”, etc., dentro de las demostraciones se refieren a [M] cuando no se indica otro documento.

**Resultado.**

La estimación ponderada de inserción, combinada con una ventana temporal ampliada en las filas interiores, cierra el argumento que en [P] dependía de una cota de Palm no demostrada. Las rachas largas se controlan insertando dos filas juntas. No se usa una ley límite de Palm para el entorno punto a punto ni la aditividad de los costos locales.

### Teorema 1. Defecto medio y umbral sin logaritmo

En el régimen $k=t^{9/13+o(1)}$, equivalentemente $\ell=k^{4/9+o(1)}$, existen constantes $C,B<\infty$ tales que

$$
\boxed{\displaystyle
 \mathbb{E} E_k\le C\frac{k}{\ell}
 +C\Lambda^B\left(\sqrt k+\frac{k^{3/4}}{\sqrt\ell}
                         +\frac{k}{\ell^{3/2}}+1\right)+o(1).} \tag{1}
$$

Por tanto, si $k\to\infty$ y $k=o(t^{9/13})$, entonces

$$
\frac{\mathbb{E} E_k}{\sigma_{t,k}}\longrightarrow0.
$$

Con los resultados previos de comparación semilla–plana y de Poisson LPP de [M], se sigue, uniformemente en las condiciones iniciales $S\le G\le F$,

$$
\sup_{S\le G\le F}\frac{|L-h_G|}{\sigma_{t,k}}
 \xrightarrow{\mathbb{P}}0,\qquad
 \frac{h_G-t-2\sqrt{tk}}{\sigma_{t,k}}\Longrightarrow\mathrm{TW}_{\mathrm{GUE}}.
$$

La mejora sustituye la condición anterior $\Lambda k^{2/3}\ell^{-3/2}\to0$ por $k^{2/3}\ell^{-3/2}\to0$. Por ejemplo, ahora cubre $k=t^{9/13}/\log\log t$ (con redondeo entero). No afirma convergencia con el centrado original en $k\sim\beta t^{9/13}$, ni para un exponente fijo $a>9/13$.

### Corolario 2. Campo en la familia crítica

Sean $K=T^{9/13+o(1)}$ y $K=o(T^{9/13})$. Con las coordenadas y el centrado aditivo de [M, (14.5)–(14.6)], los campos de Poisson $\mathcal{P}_n$ y de semilla $\mathcal{B}_n$ satisfacen, para cada compacto $\mathcal{C}\subset\{(x,s;y,t):s<t\}$,

$$
\sup_{\mathcal{C}}(\mathcal{P}_n-\mathcal{B}_n)\xrightarrow{\mathbb{P}}0.
$$

En el acoplamiento de [M, Proposición 14.14], los campos OSBD reiniciados entre semilla y plana convergen al directed landscape localmente en probabilidad, uniformemente en compactos y en el perfil inicial, como en [E, Teorema 2]. Se conservan los rangos estrictos $0<a<9/13$ ya tratados en [E].

**Estructura de la prueba.**

El costo de una omisión aislada se introduce directamente en la estimación de puentes, sin Hölder sobre el evento raro. En filas con $q$ predecesoras y $p$ sucesoras suficientemente grandes, la comparación estacionaria funciona con tasa $1+K_0/D$, donde $K_0$ es fijo. Así se pueden usar ventanas de longitud $\ell\Lambda$, cuyo costo condicional es $C\Lambda/(\ell\Lambda)=C/\ell$. Las segundas líneas se controlan mediante aceptación y repulsión, conservando todos los denominadores. Una racha de longitud al menos dos implica que la ganancia de insertar sus dos primeras filas es $O(\Lambda)$; cuatro paseos ordenados dan una potencia adicional que vuelve despreciable su costo agregado.

<a id="sec-1"></a>

## 1. Inserción bajo puentes ordenados, con el costo incluido

Esta sección prueba una estimación para los puentes ordenados antes de imponer la evitación de las segundas líneas. Conservamos el factor asociado a la rareza de la inserción al incorporar el costo de esperar la primera marca de la fila insertada.

Sean $P,N,Q$ procesos de Poisson independientes de tasas $\lambda_P,\lambda_N,\lambda_Q$. Escribimos

$$
T_NQ(v)=\sup_{0\le w\le v}\{Q(w)+N(v)-N(w)\},\qquad
 (I,J)=(T_NQ-Q,P-T_NQ).
$$

La cadena se mata al llegar a $J=-1$, en el tiempo $\zeta$. Ponemos $F(i,j)=i+j+1$, y denotamos por $\rho$ la primera marca de $N$. Todos los procesos parten de cero, salvo cuando se indica un estado inicial de la cadena. Usaremos la identidad de tres partículas del Teorema 14 de la nota de Palm, incluida su versión para un dato terminal no negativo.

### Lema 3. Costo hasta la primera marca

Fijemos $q\ge0$ y $K<\infty$. Hay una constante $C_{q,K}$ tal que, si

$$
\lambda_P,\lambda_N,\lambda_Q\in[3/4,5/4],\qquad
 \sqrt H\max_r|\lambda_r-1|\le K,
$$

entonces, con $X_H=1+P(\rho\wedge H)$,

$$
\mathbb{E}_o[X_H^q F(I_H,J_H)\mathbf{1}_{\{\zeta>H\}}]
 \le C_{q,K}(1+H)^{-1/2}. \tag{2}
$$

En particular, la misma cota vale para $\mathbb{E}_o[(1+P(\rho))^qF(I_H,J_H)\mathbf{1}_{\{\rho\le H,\,\zeta>H\}}]$.

**Demostración.** Primero probamos una estimación desde el estado posterior a la primera marca. Sea

$$
G_u(i,j)=\mathbb{E}_{(i,j)}[F(I_u,J_u)\mathbf{1}_{\{\zeta>u\}}].
$$

Para $u\ge1$, $\sqrt u\max_r|\lambda_r-1|\le K$ y enteros $1\le n\le u^{1/4}$, afirmamos que

$$
G_u(1,n-1)\le C_K(n+2)^2u^{-1/2}. \tag{3}
$$

Además, para todo $n\ge1$,

$$
G_u(1,n-1)\le n+1+\lambda_Pu, \tag{4}
$$

pues, mientras la cadena sobrevive, $F_u=F_0+P_u-Q_u\le F_0+P_u$.

Para demostrar (3), sea $\alpha=\lambda_Q/\lambda_N$. La identidad con dato $F$ da

$$
G_u(1,n-1)=\Phi_u^F(n-1,1)-\alpha\Phi_u^F(n-1,0)
             \le\Phi_u^F(n-1,1).
$$

El último término es una esperanza para tres paseos de Poisson $Y_1,Y_2,Y_3$, de tasas $\lambda_P,\lambda_N,\lambda_Q$, que parten de $(n,1,0)$ y se matan al perder el orden débil. Si sus huecos terminales son $(j,g)$, el peso es

$$
\widetilde F(j,g)=\sum_{i=0}^g\alpha^{g-i}(i+j+1)
 \le e^{|\log\alpha|g}(g+1)(g+j+1).
$$

Al sumar $(2,1,0)$ a los paseos, el orden se vuelve estricto y el estado inicial es $x=(n+2,2,0)$. Bajo tasas unitarias, Karlin–McGregor da, para $z_1>z_2>z_3\ge0$,

$$
\det[\pi_u(z_s-x_r)]_{r,s=1}^3
 =u^{-(n+4)}\prod_{s=1}^3\pi_u(z_s)
   \det\begin{pmatrix}
        (z_1)_{n+2}&(z_2)_{n+2}&(z_3)_{n+2}\\
        (z_1)_2&(z_2)_2&(z_3)_2\\
        1&1&1
       \end{pmatrix},
$$

donde $\pi_u(z)=e^{-u}u^z/z!$ y $(z)_m=z(z-1)\cdots(z-m+1)$.

La cota del determinante debe conservar un factor sólo polinómico en $n$. Ponemos $m=n+2$, $M=\max_s z_s$, $f(z)=(z)_m$ y $g(z)=z(z-1)$. Por diferencias divididas, salvo el signo de orientación,

$$
\frac{\det[f(z_s),g(z_s),1]}{\Delta(z)}
   =f[z_1,z_2,z_3]g[z_1,z_2]-f[z_1,z_2]g[z_1,z_2,z_3],
$$

con $\Delta(z)=\prod_{r<s}(z_r-z_s)$. En $[0,M]$,

$$
|f'|\le m(M+m)^{m-1},\qquad
 |f''|\le m(m-1)(M+m)^{m-2},
$$

y $|g[z_1,z_2]|\le2M+1$, $g[z_1,z_2,z_3]=1$. En consecuencia,

$$
|\det[(z_s)_m,(z_s)_2,1]|
 \le C m^2|\Delta(z)|(M+m)^{m-1}. \tag{5}
$$

Las tasas distintas se incorporan mediante la razón de densidades terminal

$$
\exp\!\left(-u\sum_r(\lambda_r-1)\right)
       \prod_r\lambda_r^{z_r-x_r}.
$$

Su logaritmo se escribe como

$$
\sum_r\log\lambda_r(z_r-u)
 +u\sum_r(\log\lambda_r-\lambda_r+1)
 -\sum_rx_r\log\lambda_r.
$$

El término central es no positivo. Como $|\log\lambda_r|\le C_K/\sqrt u$ y $n\le u^{1/4}$, la razón queda acotada por $C_K\exp(C_K\sum_r|z_r-u|/\sqrt u)$. El factor $e^{|\log\alpha|g}$ admite la misma cota. Finalmente, usando $\log v\le v-1$,

$$
\left(\frac{M+m}{u}\right)^{m-1}
 \le \exp\!\left(\frac{(m-1)(M-u+m)}u\right)
 \le C\exp\!\left(C\sum_r\frac{|z_r-u|}{\sqrt u}\right).
$$

El producto de $|\Delta(z)|$ con el peso polinómico de $\widetilde F$ es a lo sumo $C(1+\sum_r|z_r-u|)^5$. Por tanto, al extender la suma a todas las ternas de enteros no negativos y tomar $Z_r$ independientes de ley $\operatorname{Poisson}(u)$,

$$
G_u(1,n-1)
 \le C_K(n+2)^2u^{-3}
 \mathbb{E}\left[(1+\textstyle\sum_r|Z_r-u|)^5
       e^{C_K\sum_r|Z_r-u|/\sqrt u}\right]
 \le C_K(n+2)^2u^{-1/2}.
$$

La última desigualdad usa momentos centrados de Poisson y sus momentos exponenciales normalizados, uniformes para $u\ge1$. En efecto, para cada $c$ fijo,

$$
\mathbb{E} e^{c|Z-u|/\sqrt u}
 \le e^{u(e^{c/\sqrt u}-1-c/\sqrt u)}
    +e^{u(e^{-c/\sqrt u}-1+c/\sqrt u)}\le C_c.
$$

Esto prueba (3).

Pasamos al costo. Antes de $\rho$ se tiene $I=0$. En $\{\rho<\zeta\}$, si $n=P(\rho)-Q(\rho)$, entonces $n\ge1$ y el estado posterior al salto es $(1,n-1)$. Además $n\le P(\rho)=X-1$, donde $X=1+P(\rho)$. Esta variable tiene una cola exponencial uniforme, pues

$$
\mathbb{E} e^{cP(\rho)}
 =\frac{\lambda_N}{\lambda_N-\lambda_P(e^c-1)}\le C
$$

para un $c>0$ universal suficientemente pequeño.

Supongamos $H\ge2$. Por Markov fuerte, la contribución de $\rho\le H/2$ es

$$
\mathbb{E}\left[X^q\mathbf{1}_{\{\rho\le H/2,\,\rho<\zeta\}}
                    G_{H-\rho}(1,n-1)\right].
$$

En $n\le(H/2)^{1/4}$, (3) la acota por $C H^{-1/2}\mathbb{E}[X^q(n+2)^2]\le C_qH^{-1/2}$. En el complemento, (4) y la cola de $X$ dan

$$
\mathbb{E}[X^q(n+1+CH)\mathbf{1}_{\{X>(H/2)^{1/4}\}}]
 \le C_q(1+H)e^{-cH^{1/4}}\le C_qH^{-1/2}.
$$

Para $H/2<\rho\le H$, usamos $X\le1+P_H$ y $F_H\le1+P_H$ en supervivencia. La independencia de $N$ y $P$ da una cota

$$
C_q(1+H)^{q+1}e^{-3H/8}.
$$

Si $\rho>H$, el costo truncado es $X_H=1+P_H$, y la misma cuenta, con $e^{-3H/4}$, controla ese término. Los $H<2$ se absorben con momentos uniformemente acotados. Queda probado el lema.

$\square$

### Proposición 4. Inserción ponderada bajo puentes ordenados

Sean $T\ge1$, $n\ge n'\ge0$ enteros y

$$
|n-T|,\ |n'-T|\le\Theta\sqrt T,
 \qquad 0\le\Theta\le\sqrt T/4.
$$

Sea $\mu_{n,n'}^T$ la ley de dos puentes de Poisson $(P,Q)$ desde cero hasta $(n,n')$, condicionados a $P\ge Q$ en $[0,T]$. Sea $N$ un Poisson independiente de tasa uno, $\rho$ su primera marca y $X_T=1+P(\rho\wedge T)$. Para cada $q\ge0$ fijo,

$$
\mathbb{E}_{\mu_{n,n'}^T\otimes\Pi_1}
 \left[X_T^q\mathbf{1}_{\{T_NQ\le P\text{ en }[0,T]\}}\right]
 \le C_q\frac{1+\Theta}{\sqrt T}. \tag{6}
$$

Los casos $q=0$ y $q=1$ proporcionan, respectivamente, la probabilidad de inserción y su numerador ponderado por el costo.

**Demostración.** Ponemos $h=T/[64(1+\Theta)^2]$. Primero supongamos $h\ge1$. En $\{\rho\le h\}$, el costo depende sólo de la ventana $[0,h]$. El Lema 7.1 del manuscrito acota la densidad de los puentes en esa ventana, respecto de Poisson independientes de tasas $n/T,n'/T$, por

$$
C\mathbf{1}_{\{P\ge Q\text{ en }[0,h]\}}
 (P_h-Q_h+1)\frac{n+1}{n-P_h+1}\mathbf{1}_{\{P_h\le n\}}.
$$

La inserción hasta $T$ implica la inserción hasta $h$. En este último evento, $P\ge Q$ y $P_h-Q_h+1=F(I_h,J_h)$. Sobre $\{P_h\le n/2\}$, el cociente es a lo sumo dos. Podemos aplicar el Lema 3, porque las tasas pertenecen a $[3/4,5/4]$ y

$$
\sqrt h\max\{|n/T-1|,|n'/T-1|\}\le1/8.
$$

Esta parte es a lo sumo $C_qh^{-1/2}$. En $\{P_h>n/2\}$, reemplazamos el cociente por $n+1$ y usamos $X_T,F_h\le1+P_h$. Bajo la ley de referencia, $\mathbb{E} P_h=nh/T\le n/64$. Una cota de Chernoff acota el término restante por un polinomio en $T$ multiplicado por $e^{-cT}$, que también es menor que $C_qh^{-1/2}$.

Resta $\rho>h$. Aquí descartamos el evento de inserción. Para cada $0\le v\le T/64$, otra aplicación del Lema 7.1, con el mismo corte $P_v\le n/2$, da

$$
\mathbb{E}_{\mu_{n,n'}^T}[(1+P_v)^q]
 \le C_q(1+v)^{q+1}+C_q(1+T)^{q+3}e^{-cT}. \tag{7}
$$

En efecto, en el evento principal la densidad es a lo sumo $C(P_v+Q_v+1)$, y las tasas de referencia están entre $3/4$ y $5/4$. En el complemento, $\mathbb{E} P_v\le n/64$ permite la misma cota exponencial.

El tiempo $\rho$ tiene densidad $e^{-v}$ y es independiente de los puentes. Integramos (7) entre $h$ y $T/64$. Para $\rho>T/64$ usamos directamente $X_T\le n+1\le CT$. El resultado es

$$
C_q(1+h)^{q+1}e^{-h}+C_q(1+T)^{q+3}e^{-cT}
 \le C_qh^{-1/2}.
$$

Como $h^{-1/2}=8(1+\Theta)/\sqrt T$, esto prueba (6) cuando $h\ge1$.

Si $h<1$, la misma cuenta, integrando (7) desde cero, prueba $\mathbb{E}_{\mu_{n,n'}^T\otimes\Pi_1}X_T^q\le C_q$. Puesto que $(1+\Theta)/\sqrt T>1/8$, vuelve a seguirse (6). Los valores acotados de $T$ pueden tratarse directamente con $X_T\le n+1$.

$\square$

**Alcance de la estimación.**

La condición de inserción es $T_NQ\le P$, sin tolerancia adicional. Es la condición débil que aparece en ambos lados de la factorización de la omisión canónica. El costo $X_T$ incluye el evento en que no hay marca de $N$ antes de $T$, mediante la convención $\rho\wedge T$. La Proposición 4 se aplica a los puentes ordenados sin evitación adicional de líneas inferiores; esa evitación debe conservarse al usarla dentro de la desintegración en un maximizador seleccionado.

<a id="sec-2"></a>

## 2. Cota agregada sin logaritmo para las rachas aisladas

Escribimos $\ell=t/k$, $D=\sqrt\ell$, $\Lambda=\log(2+kt)$ y $w=C_0\Lambda$. Para cada racha de largo uno de la reparación canónica, asignamos la parte positiva de su pérdida conjunta con la fila sucesora a la fila inicial $a$. Sea $Y_a\ge0$ esa cantidad si $a$ inicia una racha de largo uno, y cero en otro caso. En las convenciones de borde donde el camino llega a $t$ sin una marca final, usamos la pérdida asignada por el Lema 12.2. En particular, sobre $G_w$,

$$
0\le Y_a\le Cw.
$$

Recordamos la consecuencia del lema de puentes ponderado demostrado en la sección anterior. Sean $\mu^T_{n,n'}$ los dos puentes ordenados de duración $T$, con $n\ge n'$, y $N$ un Poisson independiente de tasa uno. Sean $\rho$ su primera marca,

$$
I_T=\{T_NQ\le P\text{ en }[0,T]\},\qquad
 \widehat X_T=1+P(\rho\wedge T).
$$

Si $T\ge1$, $0\le\Theta\le\sqrt T/4$ y $|n-T|,|n'-T|\le\Theta\sqrt T$, el insumo es

$$
(\mu^T_{n,n'}\otimes\Pi_1)(I_T)
 +\mathbb{E}_{\mu^T_{n,n'}\otimes\Pi_1}[\widehat X_T\mathbf{1}_{I_T}]
 \le C\frac{1+\Theta}{\sqrt T}. \tag{8}
$$

La constante es universal. La estimación (8) es el caso de momentos de orden cero y uno de la sección anterior. El argumento siguiente la transfiere al entorno seleccionado.

### Proposición 5

En el régimen $\ell=k^{4/9+o(1)}$, para $k$ suficientemente grande,

$$
\mathbb{E}\left[\mathbf{1}_{G_w}\sum_aY_a\right]
 \le C\frac{k}{\ell}
 +C\Lambda^8\left(\sqrt k+\frac{k^{3/4}}{\sqrt\ell}+1\right).
$$

En particular, si además $k^{2/3}\ell^{-3/2}\to0$, la contribución media de todas las rachas aisladas es $o(\sigma_{t,k})$, donde $\sigma_{t,k}=Dk^{1/3}$.

**Demostración.** *Dominación estacionaria en las filas interiores.* Fijemos una constante $K$ suficientemente grande y usemos

$$
\delta=K/\sqrt\ell
$$

en la prueba de la Proposición 6.2. Para un perfil de $q$ filas, a partir de $s_0(q)/2=q\ell/16$, la condición del Corolario 5.3 es $\delta^2h\ge64q$. Se satisface para todo ese intervalo si $K$ es fijo y suficientemente grande. La misma prueba de acoplamiento estacionario da una probabilidad de fallo acotada por

$$
Ct\delta^{-2}\exp(-c\delta^2s_0(q))
 \le Ct\ell\exp(-c'K^2q).
$$

Por tanto, uniformemente para $q\ge C\Lambda$, se pueden dominar los incrementos por un Poisson de tasa $1+\delta$, con excepción $O((kt)^{-32})$, aumentando la constante fija en el corte de filas. Vale también para los sufijos, invirtiendo tiempo y filas. No se introduce un factor $\sqrt\Lambda$ en $\delta$.

La extensión por marcas de la fila adyacente da la cota inferior por un Poisson de tasa uno. Chernoff, una unión sobre los intervalos de extremos enteros y redondeo dan, simultáneamente para los perfiles usados,

$$
|A(v)-A(u)-(v-u)|
 \le \delta(v-u)+C\sqrt{(v-u)\Lambda}+C\Lambda \tag{9}
$$

y la misma cota para $B(u)-B(v)$, incluyendo límites izquierdos, con probabilidad $1-O((kt)^{-30})$. Se aplica en los intervalos contenidos en los dominios de dominación. Denotamos este evento por $\mathrm{Reg}^*$.

*Escalas y aceptación.* Tomemos

$$
T_j=2^j A\Lambda^2,\quad 0\le j\le J,
 \qquad J=\max\{j:T_j\le\ell\Lambda\},
$$

con $A$ fijo grande. Así $T_J\asymp\ell\Lambda$ y $J+1\le C\Lambda$. En todo ese rango,

$$
\delta T_j\le K\sqrt{T_j\Lambda},\qquad
 \Theta_j^2\le C(T_j/\ell+\Lambda),
$$

donde $\Theta_j$ acota las desviaciones de los cuatro extremos divididas por $\sqrt{T_j}$. Aumentando $A$ y después $k$, se asegura $\Theta_j\le\sqrt{T_j}/4$ y $n_\pm,n'_\pm\le2T_j$.

Definimos $\mathrm{Sep}_j$ como en la Definición 9.1, con una constante fija suficientemente grande en el margen $C\sqrt{T_j\Lambda}$. Definimos $\mathrm{Inc}_j^*$ por las cotas de extremos que se acaban de dar. La prueba del Lema 9.3 permanece válida en este rango ampliado. Sólo requiere $T_j\ge A\Lambda^2$, extremos a lo sumo $2T_j$ y el margen de separación. El requisito $T\le\ell$ de su enunciado original se usaba para obtener los datos regulares, que aquí provee (9). Se obtiene

$$
\mu_\pm(V_\pm)\ge\tfrac12
 \quad\text{en }\mathrm{Sep}_j\cap\mathrm{Inc}_j^*.
$$

*Desintegración con costo.* Para la fila $a$, sean $q=a-1$, $p=k-a$ y $\sigma_a$ el último maximizador del entorno sin esa fila. La inversión $(s,i)\mapsto(t-s,k+1-i)$ transforma el último maximizador en el primero del entorno invertido. Así la Proposición 8.2 da, también en las coordenadas de $\sigma_a$, dos pares de puentes ordenados independientes, condicionados por $V_-$ y $V_+$, y dos procesos $N^-,N^+$ independientes de tasa uno. Se utiliza la factorización exacta del Lema 1 de la nota de Palm, de modo que los dos eventos locales tienen holgura cero, $T_{N^\pm}Q^\pm\le P^\pm$.

Sea $H_j\ge0$ medible respecto de los datos en la escala $T_j$, y soportada en $\mathrm{Sep}_j\cap\mathrm{Inc}_j^*$ y $T_j<\sigma_a<t-T_j$. La desintegración, la aceptación y (8) dan

$$
\mathbb{E}[\widehat X_{T_j}^+\mathbf{1}_{O_a}H_j]
 \le C\left(\frac1\ell+\frac\Lambda{T_j}\right)\mathbb{E}H_j. \tag{10}
$$

En efecto, los dos factores antes de la aceptación son, respectivamente, la probabilidad de inserción de un lado y el momento ponderado del otro. Su producto es $C(1+\Theta_j)^2/T_j$. Los denominadores $\mu_\pm(V_\pm)$ se controlan aquí, y no se cancelan de manera formal contra una medida de datos sin normalizar.

Si la racha aislada comienza en $a$, el Lema 3 de la nota de Palm da $Y_a=X_a-1$, con $X_a=1+P^+(\rho_a-\sigma_a)$, siempre que $\rho_a<t$. Sobre $G_w$, si $\sigma_a<t-T_0$, hay una marca de la fila $a$ antes de $\sigma_a+w<t$, y $\rho_a-\sigma_a\le w<T_0$. Por ello $X_a=\widehat X_{T_j}^+$ en todas las escalas usadas. Se puede aplicar (10) después de eliminar el indicador $G_w$ del lado derecho de la desigualdad no negativa.

*Localización y fallos de separación.* Pongamos $m_a=\min(q,p)$ y $R_0=C_R\sqrt k\Lambda$. Para $m_a\ge R_0$, la localización del Lema 10.3 da un intervalo determinista $W_a=[s_*-u_a,s_*+u_a]$, con

$$
u_a\le C\sqrt{m_a}\,\ell k^{1/4}\Lambda^{1/2},
 \qquad \mathbb{P}(\sigma_a\notin W_a)\le C(kt)^{-30}.
$$

Todos los intervalos ampliados por $T_J$ quedan en los dominios de dominación y alejados de $0,t$, pues $T_J=O(\ell\Lambda)$ y $m_a\ge R_0\gg\Lambda^3$.

En $\mathrm{Reg}^*$, restar la interpolación lineal de cada perfil en una ventana $T_j$ y aplicar (9) muestra que un fallo de separación implica un hueco entre las dos primeras líneas a lo sumo

$$
d_j=C\sqrt{T_j\Lambda}
$$

en la ventana determinista $[s_*-u_a-T_j,s_*+u_a+T_j]$. El término de deriva está incluido porque $\delta T_j\le K\sqrt{T_j\Lambda}$. El Lema 5.10 es aplicable. En efecto, $d_j\le CD\Lambda$ y el tamaño típico inferior de hueco en esa ventana es de orden $Dq^{1/3}$ o $Dp^{1/3}$; la condición necesaria sigue de $m_a\gg\Lambda^3$. Como $d_j^2\le CT_j\Lambda$ y $d_j\le CT_j$, obtenemos

$$
\mathbb{P}(\sigma_a\in W_a,\mathrm{Reg}^*,\mathrm{Sep}_j^c)
 \le C T_j\Lambda(u_a+T_j)
 \left(\frac1q+\frac1p\right)\ell^{-3/2}+C(kt)^{-30}. \tag{11}
$$

La misma cota sin $\mathrm{Reg}^*$ vale agregando su probabilidad de fallo.

*Suma diádica.* Sobre $\mathrm{Reg}^*$ todos los datos de extremos son regulares. Si $\mathrm{Sep}_0$ ocurre, o bien ocurre $\mathrm{Sep}_J$, o bien ocurre $\mathrm{Sep}_j\cap\mathrm{Sep}_{j+1}^c$ para algún $j<J$. No se requiere monotonía de los sucesos de separación. Por la anidación de los datos, el indicador

$$
H_j=\mathbf{1}_{\{\sigma_a\in W_a\}\cap\mathrm{Sep}_j\cap\mathrm{Sep}_{j+1}^c\cap\mathrm{Inc}_j^*}
$$

es medible respecto de los datos de escala $T_j$, como en la Proposición 11.1. Aplicar (10) y después (11) en la escala $j+1$ da, salvo errores polinómicamente despreciables,

$$
C\left(\frac1\ell+\frac\Lambda{T_j}\right)
 T_j\Lambda(u_a+T_j)
 \left(\frac1q+\frac1p\right)\ell^{-3/2}.
$$

Al sumar las escalas, usando $T_J\le\ell\Lambda$, $J+1\le C\Lambda$ y la suma geométrica de $T_j$, resulta

$$
C[\Lambda^3u_a+\ell\Lambda^3]
 \left(\frac1q+\frac1p\right)\ell^{-3/2}.
$$

En la escala final, (10) aporta $C/\ell$, sin logaritmo. El fallo inicial se trata con $Y_a\le Cw$ en $G_w$ y (11); su contribución está acotada por

$$
C\Lambda^4(u_a+\Lambda^2)
 \left(\frac1q+\frac1p\right)\ell^{-3/2}.
$$

Los fallos de localización y regularidad cuestan a lo sumo $C\Lambda(kt)^{-30}$ por fila.

Finalmente,

$$
\sum_{a:m_a\ge R_0}\left(\frac1q+\frac1p\right)u_a
 \le C\ell k^{3/4}\Lambda^{1/2},\qquad
 \sum_{a:m_a\ge R_0}\left(\frac1q+\frac1p\right)\le C\Lambda.
$$

Las a lo sumo $2R_0+2$ filas restantes se estiman mediante $Y_a\le Cw$, con costo $C\sqrt k\Lambda^2$. La suma de las cotas anteriores está dominada por el enunciado. En la escala crítica, los dos errores principales tienen exponentes $1/2$ y $19/36$, mientras $\sigma=k^{20/36+o(1)}$; cualquier potencia fija de $\Lambda$ queda absorbida por esos márgenes. El término principal se divide por $\sigma$ como $k^{2/3}\ell^{-3/2}$.

$\square$

**Lo que esta proposición no cubre.**

La suma corresponde solamente a rachas de largo uno. Las pérdidas de las rachas de largo al menos dos y los eventos globales irregulares se deben añadir por separado. La estimación no presupone equilibrio local de Palm, ni una constante de costo límite, ni una cota inferior de la probabilidad de omisión.

<a id="sec-3"></a>

## 3. Rachas de longitud al menos dos: inserción en tándem

Para una función $f$ y un proceso contador $N$, escribimos

$$
(T_Nf)(v)=\sup_{0\le u\le v}\{f(u)+N(v)-N(u)\}.
$$

Las dos filas que se insertan se denotan por $N_1,N_2$, en ese orden.

### Lema 6. Condición necesaria de inserción de dos filas

Sea $R=\{a,a+1\}$, $A(s)=L([0,s],1:a-1)$, $B(s)=L((s,t],a+2:k)$ y $M=\max_s(A(s)+B(s))=L^{(-R)}$. Sea $\tau$ el primer maximizador y supongamos $0<\tau<t$. Definimos $P_\pm,Q_\pm$ como en las ecuaciones (4.2)–(4.3) del manuscrito y

$$
N_{j,+}(v)=N_j((\tau,\tau+v]),\qquad
 N_{j,-}(v)=N_j([\tau-v,\tau)),\quad j=1,2.
$$

Para todo entero $\eta\ge0$, el evento $\{\Delta_R\le\eta\}$ implica

$$
\begin{aligned}
T_{N_{2,+}}T_{N_{1,+}}Q_+&\le P_++\eta
       &&\text{en }[0,t-\tau],\\
 T_{N_{1,-}}T_{N_{2,-}}Q_-&\le P_-+\eta+1
       &&\text{en }[0,\tau].
\end{aligned}
$$

**Demostración.** La identidad de inserción, demostrada concatenando las cuatro partes de una cadena, es

$$
L=M+\Delta_R
 =\max_{0\le x\le y\le z\le t}
 \{A(x)+N_1((x,y])+N_2((y,z])+B(z)\}.
$$

A la derecha de $\tau$, tomamos $x=\tau+w$, $y=\tau+u$, $z=\tau+v$, con $0\le w\le u\le v$. Como $A(\tau)+B(\tau)=M$, restar $M$ y maximizar en $w,u$ da la primera desigualdad. A la izquierda tomamos $x=\tau-v$, $y=\tau-u$, $z=\tau-w$. Usamos límites izquierdos en las fronteras, que se obtienen por aproximación en la identidad de inserción. No hay marcas simultáneas de las filas insertadas y de los perfiles exteriores. Ahora $A(\tau-)+B(\tau)=M-1$, y el orden de las filas se invierte al leer el tiempo hacia atrás. Resulta la segunda desigualdad.

$\square$

### Lema 7. Supervivencia libre de la inserción en tándem

Sean $P,Q,N_1,N_2$ cuatro procesos de Poisson independientes de tasa uno. Existe una constante absoluta $C$ tal que, para $H\ge0$ y todo entero $\eta\ge0$,

$$
\mathbb{P}\bigl(T_{N_2}T_{N_1}Q(v)\le P(v)+\eta,
                       \ 0\le v\le H\bigr)
 \le C(\eta+3)^3(1+H)^{-3/2}.
$$

**Demostración.** La identidad de procesos de RSK de Poisson, la misma usada para representar los perfiles exteriores en el manuscrito, dice que $T_{N_2}T_{N_1}Q$ tiene la ley de $X_1-2$, donde $X=(X_1,X_2,X_3)$ es el proceso de Charlier iniciado en $(2,1,0)$. Es la transformada de Doob por $\Delta_3(x)=\prod_{1\le i<j\le3}(x_i-x_j)$ de tres Poisson independientes matados al colisionar, y $\Delta_3(2,1,0)=2$. Por tanto, con $n=\eta+3$, la probabilidad de interés es exactamente

$$
\frac12\sum_{y_1>y_2>y_3>y_4\ge0}
 \Delta_3(y_2,y_3,y_4)\,
 p_H^{(4)}((n,2,1,0),y),
$$

donde $p_H^{(4)}$ es el núcleo de cuatro Poisson independientes matados al colisionar. El primer Poisson es $P+n$; la desigualdad $X_1-2\le P+\eta$ equivale a $X_1<P+n$.

Supongamos primero $H\ge n^2$. Escribimos $p_H(y)=e^{-H}H^y/y!$ y $(y)_m=y(y-1)\cdots(y-m+1)$. Karlin–McGregor da

$$
p_H^{(4)}((n,2,1,0),y)
 =H^{-(n+3)}\prod_{j=1}^4p_H(y_j)
   \det\begin{bmatrix}
      (y_1)_n&(y_2)_n&(y_3)_n&(y_4)_n\\
      (y_1)_2&(y_2)_2&(y_3)_2&(y_4)_2\\
      y_1&y_2&y_3&y_4\\
      1&1&1&1
   \end{bmatrix}.
$$

Si $f(z)=(z)_n$, el determinante es $\Delta_4(y)f[y_1,y_2,y_3,y_4]$, donde los corchetes denotan una diferencia dividida. El teorema del valor medio y la regla del producto implican, para $y_* =\max_jy_j$,

$$
|f[y_1,y_2,y_3,y_4]|
 \le\frac16\sup_{0\le z\le y_*}|f'''(z)|
 \le \binom{n}{3}(y_*+n)^{n-3}.
$$

Esto es válido también si algún $y_j<n$, porque la cota de la derivada usa valores absolutos de los factores del polinomio. En consecuencia,

$$
p_H^{(4)}((n,2,1,0),y)
 \le \binom{n}{3}H^{-6}\Delta_4(y)
       \left(\frac{y_*+n}{H}\right)^{n-3}
       \prod_{j=1}^4p_H(y_j).
$$

Sean $V_1,\ldots,V_4$ Poisson independientes de media $H$ y $V_*=\max_jV_j$. El producto de los dos determinantes de Vandermonde tiene grado nueve en diferencias de variables centradas. Las cotas de momentos de Poisson, para $H\ge1$, dan

$$
\left\|\Delta_4(V)\Delta_3(V_2,V_3,V_4)\right\|_2
 \le C H^{9/2}.
$$

Además, poniendo $b=2(n-3)/H$ y usando $\log x\le x-1$,

$$
\begin{aligned}
\mathbb{E}\left[\left(\frac{V_*+n}{H}\right)^{2(n-3)}\right]
 &\le e^{bn}\mathbb{E} e^{b(V_*-H)}\\
 &\le4\exp\{bn+H(e^b-1-b)\}\le C.
\end{aligned}
$$

La última constante es uniforme para $H\ge n^2$: $b\le2/n$, $bn\le2$ y $Hb^2\le4$. Cauchy–Schwarz en la suma anterior prueba $\mathbb{P}(\cdots)\le Cn^3H^{-3/2}$. Si $H<n^2$, la cota se sigue de la cota trivial por uno, aumentando $C$. Esto incluye $H=0$ y permite sustituir $H$ por $1+H$.

$\square$

### Proposición 8. Inserción en tándem bajo un puente ordenado

Sea $\mu^T_{m,m'}$ la ley de dos puentes Poisson $(P,Q)$ condicionados a $P\ge Q$, con $m\ge m'$ saltos. Supongamos $|m-T|,|m'-T|\le\Theta\sqrt T$ y $\Theta\le\sqrt T/4$. Para todo $0<\beta<1$ existen $C_\beta,c_\beta<\infty$ tales que, para Poisson independientes $N_1,N_2$ de tasa uno,

$$
(\mu^T_{m,m'}\otimes\Pi_1^{\otimes2})
 \{T_{N_2}T_{N_1}Q\le P+\eta\text{ en }[0,T]\}
 \le C_\beta(\eta+3)^{c_\beta}
             (1+\Theta)^{2\beta}T^{-\beta}.
$$

**Demostración.** Se repite la demostración de la Proposición 7.3 del manuscrito, sustituyendo el Lema 7.2 por el Lema 7. Para precisar los exponentes, ponemos $h=T/[64(1+\Theta)^2]$ y restringimos el evento a $[0,h]$. El Lema 7.1 domina la densidad del puente ordenado por $C\mathbf{1}_{\{P\ge Q\text{ en }[0,h]\}}\mathbf{1}_{\{P(h)\le m\}}(P(h)-Q(h)+1)(m+1)/(m-P(h)+1)$ respecto de dos Poisson de tasas $m/T,m'/T$. El cambio de tasas hacia uno tiene todos los momentos fijos acotados en este horizonte. En $P(h)\le m/2$ el cociente es a lo sumo dos. Aplicamos Hölder a la densidad del cambio de tasas, al factor $|P(h)-Q(h)|+1$ y al indicador del evento. Elegimos exponentes finitos $r_1,r_2,r_3>1$ con

$$
\frac1{r_1}+\frac1{r_2}+\frac1{r_3}=1,
 \qquad \frac1{r_3}=\frac{2\beta+1}{3}<1.
$$

Los tres factores se acotan por una constante, $C(1+h)^{1/2}$ y $[C(\eta+3)^3(1+h)^{-3/2}]^{1/r_3}$, respectivamente. Su producto es $C_\beta(\eta+3)^{3/r_3}(1+h)^{-\beta}$. La parte $P(h)>m/2$ es exponencialmente pequeña como en la Proposición 7.3. Si $h<1$, el lado derecho puede hacerse mayor que uno. La sustitución de $h$ prueba el enunciado. En particular, para $\beta=3/4$ se pueden tomar $r_1=r_2=12$ y $r_3=6/5$, obteniendo explícitamente

$$
C(\eta+3)^{5/2}(1+\Theta)^{3/2}T^{-3/4}.
$$

$\square$

**Cómo se carga el costo de las rachas largas.**

En el evento regular $G_w$ del Lema 12.2 y en $\{\max_j e_j<c_*\}$, cada racha de longitud al menos dos iniciada en $a$ satisface

$$
\Delta_{\{a,a+1\}}\le3C_{\mathrm{sc}}w.
$$

La contribución de todas estas rachas al costo de reparación se acota por

$$
3C_{\mathrm{sc}}w\sum_{j:e_j\ge2}e_j^2
 \le 3C_{\mathrm{sc}}c_*^2 w
       \sum_{a=1}^{k-2}
       \mathbf{1}_{\{\Delta_{\{a,a+1\}}\le3C_{\mathrm{sc}}w\}}.
$$

Por el Lema 6, la disintegración de la Proposición 8.2 se aplica a este bloque con sus dos Poisson independientes. En datos buenos, las dos condiciones unilaterales se multiplican; la Proposición 8 con $\beta=3/4$ produce la cota $C(\eta+4)^5(1+\Theta)^3T^{-3/2}$, que es $C\Lambda^{13/2}T^{-3/2}$ cuando $\eta=O(\Lambda)$ y $\Theta=O(\sqrt\Lambda)$. Así se puede usar el esquema de la Sección 11 sin la unión sobre $t$ posibles cortes de la Proposición 12.4. La suma de las escalas pequeñas ahora converge por $T\cdot T^{-3/2}=T^{-1/2}$. Más precisamente, el término correspondiente a una falla de separación a la escala siguiente es, salvo potencias de $\Lambda$,

$$
\ell^{-3/2}(q^{-1}+p^{-1})
 \bigl(u_aT_j^{-1/2}+T_j^{1/2}\bigr).
$$

La suma en escalas $T_j\le\ell$ es a lo sumo $C\ell^{-3/2}(q^{-1}+p^{-1})(u_a+\sqrt\ell)$, salvo potencias de $\Lambda$. La falla de separación a la escala inicial también aporta un polinomio en $\Lambda$ por $u_a\ell^{-3/2}(q^{-1}+p^{-1})$. Con $q,p\ge C\sqrt k\Lambda$, se puede tomar escala máxima $\ell$: el umbral de gap $C\sqrt{\ell\Lambda}$ sigue estando dentro del rango $c\sqrt\ell\min(q,p)^{1/3}$ del Lema 5.10. Usando $u_a\le C\sqrt{\min(q,p)}\,\ell k^{1/4}\sqrt\Lambda$ y sumando en filas se obtiene, para algún $C_0<\infty$,

$$
\sum_{a=1}^{k-2}
 \mathbb{P}(\Delta_{\{a,a+1\}}\le3C_{\mathrm{sc}}w)
 \le C\Lambda^{C_0}
 \left(\sqrt k+\frac{k^{3/4}}{\sqrt\ell}
       +\frac1\ell+\frac{k}{\ell^{3/2}}\right)
       +C(kt)^{-10}.
$$

Las filas con $\min(q,p)<C\sqrt k\Lambda$ se acotan por uno y dan el primer sumando. La última escala de datos buenos da el último sumando. Las cotas de localización y regularidad controlan los eventos excepcionales. En particular, en $\ell=k^{4/9+o(1)}$, los tres exponentes en $k$ son $19/36$, $1/2$ y $1/3$, estrictamente menores que el exponente $5/9$ de $\sigma$. El costo de las rachas largas es entonces $o(\sigma)$, incluso después del factor $w=O(\Lambda)$. La contribución de $G_w^c$ y de $\{\max e_j\ge c_*\}$ se controla con las probabilidades arbitrariamente polinomiales del manuscrito y Cauchy–Schwarz, usando que el costo es menor que el número total de marcas, de ley Poisson$(kt)$.

<a id="sec-4"></a>

## 4. Conclusión de la estimación y convergencia puntual

Tomamos la parametrización de saltos tempranos de la cadena canónica de [P] y su reparación de [M, (12.2)]. Sea

$$
\mathcal{A}=G_w\cap\{\max_j e_j<c_*\},\qquad w=C_0\Lambda.
$$

El entero $c_*$ se fija suficientemente grande para que el exponente $b<b_{c_*+1}$ del Corolario 12.5 satisfaga $b>33/2$. En el régimen crítico $kt=\ell^{11/2+o(1)}$. Ese corolario y el Lema 12.1 dan

$$
\mathbb{P}(\mathcal{A}^c)\le Ck(kt)^{-30}+Ckt\Lambda^{B_*}\ell^{-b}.
$$

Si $Z$ es el número total de marcas, entonces $Z\sim\operatorname{Poisson}(kt)$ y $0\le E_k\le Z$. Cauchy–Schwarz implica

$$
\mathbb{E}[E_k\mathbf{1}_{\mathcal{A}^c}]
 \le Ckt\mathbb{P}(\mathcal{A}^c)^{1/2}
 \le o(1)+C(kt)^{3/2}\Lambda^{B_*/2}\ell^{-b/2}=o(1).
$$

No se necesita aumentar $c_*$ con $k$ o con $t$.

En $\mathcal{A}$, las pérdidas se agrupan por cada racha y su primera fila buena sucesora. Las restantes filas aportan cantidades no positivas, según la prueba del Lema 12.2. Las rachas aisladas se estiman por la sección de costo ponderado y las rachas restantes por la inserción en tándem. Sumando sus cotas se obtiene (1).

En la escala $\ell=k^{4/9+o(1)}$,

$$
\sigma=k^{5/9+o(1)},\qquad
 \sqrt k=k^{18/36},\qquad
 \frac{k^{3/4}}{\sqrt\ell}=k^{19/36+o(1)},\qquad
 \frac{k}{\ell^{3/2}}=k^{1/3+o(1)}.
$$

Todos los errores, incluidas sus potencias fijas de $\Lambda$, son $o(\sigma)$. El único término principal satisface

$$
\frac{k/\ell}{\sigma}
 =k^{2/3}\ell^{-3/2}
 =\frac{k^{13/6}}{t^{3/2}}
 =\left(\frac{k}{t^{9/13}}\right)^{13/6}. \tag{12}
$$

Esto prueba la conclusión en la familia crítica sin una restricción logarítmica adicional.

Para una sucesión general $k\to\infty$, $k=o(t^{9/13})$, de cualquier subsucesión se extrae otra en la que $\log k/\log t\to a'\in[0,9/13]$. Si $a'=9/13$, se aplica lo anterior. Si $0<a'<9/13$, las cotas cuantitativas de [M, Teoremas 3.1–3.2], con una pérdida de potencia fija menor que el margen al umbral, dan $\mathbb{E} E_k=o(\sigma)$. Si $a'=0$, se toma un $c_*$ fijo en la cota de reparación y se usa la cota gruesa $Ck\Lambda$ sobre el evento regular, con complemento integrable despreciable. Puesto que $k=t^{o(1)}$, este costo también es $o(\sigma)$. El criterio de subsucesiones prueba la afirmación general.

Por Markov, $E_k/\sigma\to0$ en probabilidad. La comparación semilla–plana de [M, Teorema 3.3] cuesta $O(\Lambda^5)$ fuera de un evento despreciable. En las familias aquí consideradas ese costo es $o(\sigma)$. El orden respecto del perfil inicial proporciona la comparación uniforme con $L$, y el límite de Poisson LPP de [M, insumo (E4)] concluye el Teorema 1.

<a id="sec-5"></a>

## 5. Transferencia uniforme al directed landscape

Precisamos por qué la conclusión de campo no se obtiene sólo por aplicar Markov en un punto. Se reutiliza la prueba de [E, secciones 2–3], sustituyendo su único uso del umbral puntual con logaritmo por el Teorema 1.

Fijemos la familia crítica $(T,K)$ del Corolario 2 y escribamos $\ell=T/K$. Un subrectángulo de $d$ cambios de fila, con duración $V=d\lambda$, tiene $m=d+1$ filas. En las familias usadas para la bisección y la malla se cumple $d\le C K$, $\lambda\asymp\ell$. Si $d\to\infty$, entonces

$$
\frac{m^{2/3}}{(V/m)^{3/2}}
 \le C\frac{K^{2/3}}{\ell^{3/2}}\longrightarrow0.
$$

Toda sucesión de esos rectángulos satisface la hipótesis puntual del nuevo teorema. Por contradicción mediante subsucesiones, la tightness a escala $\sqrt\lambda\,d^{1/3}$ es uniforme en esa familia. Los valores acotados de $d$ se controlan por la construcción elemental de caminos usada en [E, Lema 1]. Las traslaciones deterministas de filas y tiempo no cambian la ley. Así se obtiene exactamente la tightness previa que requiere ese lema, con la condición sin logaritmo.

La amplificación por bisección de [E, Lema 1] usa solamente esa tightness, superaditividad, la forma aditiva

$$
g(d,\lambda)=d\lambda+2d\sqrt\lambda
$$

y la independencia de subrectángulos de tiempos disjuntos. Su demostración permanece válida y da, para $1\le b<3/2$, constantes uniformes tales que

$$
\mathbb{P}\!\left\{B<g(d,\lambda)-x\sqrt\lambda\,d^{1/3}\right\}
 \le C_b e^{-c_bx^b}+d e^{-\lambda/2}.
$$

En la malla diádica de [E, sección 3], los enlaces de nivel $j$ tienen $d\asymp K2^{-j}$, $\lambda\asymp\ell$ y escala $\sigma 2^{-j/3}$. Hay $O(2^{5j/3})$ enlaces en una región acotada. Para $u>0$, la probabilidad de algún enlace inferior a $-u\sigma/j^2$ se acota por

$$
C\sum_{j\ge L}2^{5j/3}
     \exp\{-cu,2^{j/3}/j^2\}+o(1),
$$

que tiende a cero al crecer $L$. Los errores $d e^{-\lambda/2}$ son despreciables, porque $\ell=K^{4/9+o(1)}$ crece polinómicamente.

Los conectores terminales y la comparación determinista con el centrado aditivo son los mismos de [E, sección 3] y [M, (14.22)–(14.23)]. Con nivel terminal $J=\lfloor(7/10)\log_2K\rfloor$, sus exponentes siguen siendo negativos y $K^{3/10}\Lambda/\sigma\to0$. La superaditividad da la cota inferior uniforme de los conectores. Para una malla fija, el Teorema 1 da la comparación puntual con Poisson en su número finito de pares de extremos; luego la malla se refina usando las cotas anteriores y la continuidad del límite de Poisson. Esto prueba el Corolario 2.

<a id="sec-6"></a>

## 6. Alcance y cuestiones que permanecen abiertas

El cierre demostrado es la eliminación del logaritmo en el umbral subcrítico: $k=o(t^{9/13})$. No exige identificar el costo medio por omisión ni demostrar que las reparaciones óptimas se suman. Las constantes locales $\kappa_\infty$ y $\kappa_D$ de [P,R] no intervienen en esta prueba.

En $k\sim\beta t^{9/13}$, (12) tiene límite positivo. Nuestra estimación sólo da $\mathbb{E} E_k=O(\sigma)$ y no identifica una traslación determinista de Tracy–Widom. La ley de grandes números de $E_k/(kp)$, el coeficiente global $\kappa_\infty$, la aditividad asintótica y el recentrado que permitiría tratar $a>9/13$ siguen siendo problemas distintos.

El argumento está apoyado en los resultados del manuscrito [M] indicados en cada paso, y en las identidades canónicas exactas de [P] con las correcciones de [R]. Todos los nuevos lemas necesarios para retirar la hipótesis de Palm se demuestran en esta nota. Es una demostración de trabajo para revisión con los coautores; no modifica los manuscritos anteriores.

## Referencias

- **[\[M\]](osbd_revised.md)** `osbd_revised.pdf`, revisión de 31 de octubre de 2026, 61 páginas. En particular: representación de Charlier, Lema 5.10, Proposiciones 6.2 y 8.2, Lemas 7.1, 9.3 y 10.3, y sección 12.

- **[\[P\]](palm_fila_omitida.md)** `palm_fila_omitida.pdf`, versión 3, 9 de noviembre de 2026, 17 páginas. Lemas 1 y 3: factorización canónica y pérdida de una racha aislada.

- **[R]** `OSBD_revision_Palm_y_kappa_D.pdf`, 9 de noviembre de 2026, 11 páginas. Correcciones de las pruebas locales y distinción entre costo local y global.

- **[E]** `OSBD_escala_critica_y_convergencia_en_compactos.pdf`, 5 de noviembre de 2026, 10 páginas. Lema 1 y sección 3: amplificación de colas y comparación uniforme de campos.
