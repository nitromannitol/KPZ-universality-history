# La ley de Palm de una fila omitida: el umbral sin logaritmo y la ventana crítica

Nota de trabajo, versión 3 (9 de noviembre de 2026)

Borrador preparado con Claude para Santiago Saglietti  
Para revisión de los coautores

[Índice de las notas](00_Indice_OSBD.md)

---

Referencias internas: [1] el manuscrito (versión del 30/10), [\[2\]](OSBD_conteo_geodesico_3_4.md) la nota de conteo N4 (*Las filas omitidas por la geodésica canónica de Poisson LPP*, 31/10), [Esc] la nota del 5/11 (*OSBD en la escala crítica y convergencia uniforme al directed landscape*), [Rev] su revisión del 6/11 y [3] las *Notas de estudio*, versión 2. Notación de [Esc] y [2]: $\ell=t/k$, $D=\sqrt{\ell}$, $p=(1+D)^{-2}$, $\Lambda=\log(2+kt)$, $\sigma_{t,k}=\sqrt{\ell}\,k^{1/3}$ y $E_k=L-h_F$.

**Qué se intentó.** [Rev] identificó como próximo paso quitar el logaritmo de la condición (1) de [Esc] con una cota de Palm para el costo de reparar una racha, y, más adelante, la ventana crítica $k\asymp t^{9/13}$. Esta nota ataca las dos cosas.

**Novedades de la versión 3.** La sección 5 agrega el modelo local estacionario, en el que los perfiles exteriores son procesos de Poisson de tasa $\mu=1+1/D$ en lugar de uno. La identidad de tres partículas vale con tasas generales (Teorema 14), y lo esencial del modelo es explícito (Teorema 15): su función armónica, la probabilidad de que un lado omita la fila, $1-1/\mu=1/(1+D)$, y la media de Palm de $X$. La probabilidad de que la fila se omita es entonces $(1+D)^{-2}=p$, la densidad de filas omitidas de [2]. Las Tablas 4 y 5 lo comparan con el modelo punto a punto a $\ell$ fijo, incluida la razón de Palm en el entorno fijo: con $k=256$ las diferencias son de unos pocos por ciento, y con $k=1024$ son compatibles con el modelo, con errores de un 1,3 a un 3,3%. Con eso la Conjetura 18 se refina a $\ell$ fijo (Conjetura 17), y la sección 9 propone una vía anillada para la Hipótesis 19 que usa la identidad con tasas generales. La versión 2 había agregado la supervivencia del modelo libre, la forma cerrada de $\kappa_\infty$ y las rachas largas.

**Resultados.**

- **Probado.**

  (a) La omisión de una fila por la cadena canónica se factoriza exactamente. Dado el resto del entorno, es la intersección de un evento del pasado y otro del futuro, condicionalmente independientes, cada uno de la forma $T_N Q\le P$ de [1, Lema 4.3] (Lema 1).

  (b) Una racha de largo uno de la reparación [1, (12.2)] pierde exactamente $X_a-1$, donde $X_a=1+P^+(\rho_a-\sigma_a)$ cuenta las marcas de la fila $a+1$ entre el cruce y la primera marca posterior de la fila $a$ (Lema 3). Por (a), la cota de Palm para las omisiones aisladas sólo depende del lado futuro (Corolario 5), y el costo local de una omisión es el mínimo de un costo pasado y uno futuro (Lema 6).

  (c) En el modelo libre, candidato a límite diluido de cada lado (Conjetura 18), la dinámica es la cadena libre del cuadrante del Apéndice A de [Esc], matada en vez de reflejada. Tiene la función armónica positiva $h(i,j)=(j+1)(j+2i+2)$. Bajo la transformada de Doob correspondiente, la ley de $X$ es explícita: $\mathbb E X=2+\sqrt{5}=\varphi^3$ y $\operatorname{Var} X=2+6/\sqrt{5}$ (Proposición 7 y Teorema 8).

  (d) La supervivencia de la cadena matada es una diferencia de esperanzas de tres paseos de Poisson ordenados, y $t\mathbb P_x(\zeta>t)\to\frac{3\sqrt{3}}{8\pi}\,h(x)$. Condicionada a sobrevivir hasta un horizonte largo, la cadena converge a la transformada de Doob (Teorema 10).

  (e) El costo local medio del modelo libre vale

  $$
  \kappa_\infty=\frac{1}{\varphi+s}=F(1-2r_0)=\frac{12\pi}{27\sqrt{3}+2\pi(3\sqrt{5}-1)}=0{,}4562340729\ldots,
  $$

  con $s=9\sqrt{3}/(4\pi)-2/3$ la constante de [Esc, Apéndice A]. La ley completa del costo local es explícita, con números de Fibonacci (Teorema 12). La clave es que la función de Green de la cadena matada en la esquina vale $1-s$. La prueba usa los Apéndices A y B de [Esc] ($a(o)=1-2s$ y la fórmula (6)–(7)).

  (f) Con tasas generales la identidad de (d) sigue valiendo (Teorema 14). En el modelo local estacionario ($P$ y $Q$ de tasa $\mu=1+1/D$, $N$ de tasa uno), la función armónica $\phi_\mu$ es explícita. La probabilidad de que un lado omita la fila es $1-1/\mu=1/(1+D)$, y la de que la fila se omita, $(1+D)^{-2}=p$, la densidad de [2]. La media de Palm de $X$ también es explícita: $\mathbb E^\phi[X]=2+\sqrt{5}+2/(\sqrt{5}D)+O(D^{-2})$ (Teorema 15).

- **Numérico.** En el modelo punto a punto, la ley de $X$ y la del costo local de las filas omitidas se acercan a las del modelo libre al crecer $\ell$ (Tablas 1 y 2). Las rachas largas pierden por fila mala un poco menos que las de largo uno (2,9 a 3,2 frente a 3,1 a 3,2), y su frecuencia baja como $\ell^{-0{,}73(4)}$. Los datos son compatibles con que $C_P$ dependa sólo de $\ell$: con $\ell=32$ vale 3,68 tanto con $k=256$ como con $k=2436$. Sobre la recta crítica baja de 4,20 a 3,68 mientras $\Lambda$ crece un 41% (Tabla 3). El modelo local estacionario reproduce el punto a punto a $\ell$ fijo (Tablas 4 y 5). Con $k=256$, la omisión por lado y $\mathbb P(O_a)$ quedan hasta un 3,5 y un 7% por debajo del modelo, y la media de Palm de $Z_a$ un 0,5%; con $k=1024$ son de a lo sumo un 2 y un 0,3%, compatibles con cero dentro de errores de un 1,3 a un 3,3%. La distribución de la razón en el entorno fijo, $R^+=\mathbb E[Z_a\mid O_a^+,\eta^{-a}]$, es compatible con la del modelo. Esa razón está acotada en la práctica: su cuantil 99,9% está entre 7,7 y 8,6 en todas las corridas, y su máximo entre las filas con al menos 40 sobrevivientes es 11,3.

- **Condicional.** Bajo una cota de Palm sin logaritmo (Hipótesis 19), el Teorema 1 de [Esc] vale para $k=o(t^{9/13})$ (Teorema 20). Para la ventana $k\sim \beta\, t^{9/13}$, la conjetura natural es un límite TW desplazado en $\kappa_\infty\beta^{13/6}$, ahora con $\kappa_\infty$ explícito (Conjetura 22).

- **Abierto.** La Hipótesis 19 en el modelo punto a punto. Para las omisiones aisladas basta acotar la media de Palm de $R^+$; la sección 9 propone dos vías, una en el entorno fijo y otra anillada, condicional a los datos del maximizador, que usa el Teorema 14; las rachas largas van aparte. Quedan abiertos además el límite local estacionario (Conjetura 17) y la ley de grandes números para $E_k$ en la ventana crítica.

<a id="sec-1"></a>

## 1. Notación

El entorno $\eta$ son filas $Y^{(1)},\ldots,Y^{(k)}$ de Poisson de tasa uno en $[0,t]$. Una cadena es un conjunto de marcas con tiempos crecientes y filas no decrecientes, y $L$ es el máximo cardinal. Para $1\le i\le k$ sean $A_i(s)=L([0,s],\{1,\ldots,i\})$ y $C_i(s)=L((s,t],\{i,\ldots,k\})$. Una cadena *pasa por* $(s,i)$ si sus marcas hasta $s$ están en filas $\le i$ y las posteriores en filas $\ge i$. Hay una cadena máxima que pasa por $(s,i)$ si y sólo si $A_i(s)+C_i(s)=L$. La *cadena canónica* $\pi$ de [2] está formada por las marcas $(s,r)$ con $r=\ell(s):=\min\{i:A_i(s)+C_i(s)=L\}$: en cada tiempo, la fila más baja por la que pasa una cadena máxima. $N^{\mathrm{pp}}$ cuenta las filas sin marcas de $\pi$.

Para la reparación parametrizo $\pi$ con salto temprano: $v_r$ es el tiempo de la última marca de $\pi$ en filas $\le r$ (0 si no hay) y $v_k=t$. El camino está en la fila $r$ durante $(v_{r-1},v_r]$ y recoge exactamente las marcas de $\pi$. Sobre él aplico la reparación $u$ de [1, (12.2)], con sus rachas $[a_j,b_j]$, $e_j=b_j-a_j+1$ y la pérdida $L-W(u)=\sum_r\varepsilon_r$ de [1, Lema 12.2].

Fijo una fila interior $a$; $\eta^{-a}$ es el entorno sin la fila $a$. Como en [1, §4],

$$
A(s)=L([0,s],\{1,\ldots,a-1\}),\qquad
B(s)=L((s,t],\{a+1,\ldots,k\}),\qquad N=Y^{(a)},
$$

y $M=\max_s\{A(s)+B(s)\}$. $A+B$ es continua por la derecha con saltos unitarios, y $M=L(-\{a\})$ [1, Lema 4.1]. Sea $\sigma=\sigma_a$ el *último maximizador*: el tiempo del salto de $B$ en el que $A+B$ deja el valor $M$ por última vez. En $\{0<\sigma<t\}$, $A(\sigma)+B(\sigma-)=M$, $B(\sigma)=B(\sigma-)-1$, y $A+B\le M-1$ en $[\sigma,t]$. Leo los procesos desde $\sigma$, como en [1, (4.2)–(4.3)]:

$$
\begin{aligned}
P^+(u)&=B(\sigma)-B(\sigma+u),&
Q^+(u)&=A(\sigma+u)-A(\sigma),&
N^+(u)&=N([\sigma,\sigma+u]),\\
P^-(v)&=A(\sigma)-A((\sigma-v)-),&
Q^-(v)&=B((\sigma-v)-)-B(\sigma-),&
N^-(v)&=N([\sigma-v,\sigma)),
\end{aligned}
$$

para $0\le u\le t-\sigma$ y $0\le v\le\sigma$. Son funciones de conteo nulas en cero, y la elección de $\sigma$ da $Q^\pm\le P^\pm$. Como en [1, (4.5)], $(T_nf)(v)=\sup_{v'\le v}\{f(v')+n(v)-n(v')\}$, y $S(n)$ es el conjunto de tiempos de salto de $n$. Finalmente, sean $O_a=\{\pi\text{ no tiene marcas en la fila }a\}$, $\theta_a=L-M$ y $\rho_a=\inf\{s\ge\sigma:N(\{s\})=1\}$, y sea

$$
X_a=Y^{(a+1)}([\sigma_a,\rho_a])
$$

el número de marcas de la fila $a+1$ entre el cruce y la primera marca posterior de la fila $a$.

<a id="sec-2"></a>

## 2. La factorización de la omisión

<a id="lema-1"></a>

**Lema 1** (factorización). Casi seguramente, en $\{0<\sigma_a<t\}$,

$$
O_a=O_a^-\cap O_a^+,\qquad
O_a^-=\{T_{N^-}Q^-\le P^-\text{ en }[0,\sigma]\},\qquad
O_a^+=\{T_{N^+}Q^+\le P^+\text{ en }[0,t-\sigma]\}.
$$

Dado $\eta^{-a}$, $O_a^-$ depende sólo de $N|_{[0,\sigma)}$ y $O_a^+$ sólo de $N|_{[\sigma,t]}$, así que son condicionalmente independientes.

*Demostración. Paso 1: el cruce sin la fila $a$.* Sea $\gamma$ una cadena máxima de $\eta^{-a}$, con última marca del prefijo en $x$ y primera del sufijo en $y$. Para $s\in[x,y)$, $A(s)+B(s)\ge A(x)+B(y-)=M$. Así $[x,y)$ está contenido en $\{A+B=M\}$, y por lo tanto $y\le\sigma$. La concatenación de una cadena máxima del prefijo en $[0,\sigma)$ con una del sufijo en $[\sigma,t]$ (que usa la marca de $\sigma$, porque $B(\sigma-)=B(\sigma)+1$) es máxima y pasa por una fila $\le a-1$ en cada tiempo $s<\sigma$.

*Paso 2:* $O_a=\{\theta_a=0\}\cap\{\text{ninguna cadena máxima de }\eta\text{ usa una marca de la fila }a\text{ en un tiempo }\ge\sigma\}$. Si $\theta_a>0$, toda cadena máxima usa la fila $a$, y $\pi$ también. Supongamos $\theta_a=0$. Entonces las cadenas máximas de $\eta^{-a}$ son máximas en $\eta$. Por el paso 1, $\ell(s)\le a-1$ para $s<\sigma$, así que ninguna marca de la fila $a$ anterior a $\sigma$ está en $\pi$. Por lo tanto, si $\pi$ usa la fila $a$, es una cadena máxima que la usa después de $\sigma$. Recíprocamente, sea $\gamma_1$ máxima con una marca de la fila $a$ en $x_1\ge\sigma$. Si $\ell(x_1)=a$, esa marca está en $\pi$. Si no, $\ell(x_1)<a$ y hay una cadena máxima $\gamma_2$ que pasa por $(x_1,i)$ con $i\le a-1$. $\gamma_2$ no puede omitir la fila $a$: sería máxima en $\eta^{-a}$ con su primera marca del sufijo después de $x_1\ge\sigma$, contra el paso 1. Su primera marca en la fila $a$ está entonces en un tiempo $x_2>x_1$. Como hay finitas marcas, al repetir se llega a una marca de la fila $a$ en $x_n\ge\sigma$ con $\ell(x_n)=a$, que está en $\pi$.

*Paso 3: traducción.* Por [1, (4.1)], $\theta_a=0$ equivale a $A(x)+N((x,y])+B(y)\le M$ para todo $x\le y$, y una cadena máxima que usa la fila $a$ en $(x,y]$ tiene cardinal $A(x)+N((x,y])+B(y)$. Así $O_a$ es el evento

$$
A(x)+N((x,y])+B(y)\le M-\mathbf{1}\{N((x,y]\cap[\sigma,t])\ge1\}\qquad (0\le x\le y\le t).
$$

Si $y<\sigma$, haciendo $x\uparrow\sigma-v$ e $y\uparrow\sigma-v'$ se obtiene $Q^-(v')+N^-(v)-N^-(v')\le P^-(v)$, es decir, $O_a^-$. Es la condición de [1, Lema 4.3] leída desde $\sigma$, sin el $+1$. Recíprocamente, la condición en $(x,y]$ es la de $O_a^-$ con $v=\sigma-x-\varepsilon$ y $v'=\sigma-y-\varepsilon'$, con $\varepsilon,\varepsilon'>0$ chicos, por continuidad por la derecha. Si $\sigma\le x\le y$ y $N((x,y])=0$, la desigualdad vale sola porque $A+B\le M-1$ en $[\sigma,t]$. Si el intervalo contiene marcas, con $x=\sigma+u'$ e $y=\sigma+u$ se obtiene $Q^+(u')+N^+(u)-N^+(u')\le P^+(u)$. Si $x<\sigma\le y$, el intervalo se parte en $\sigma$. La condición con $y\uparrow\sigma$ da $A(x)+N((x,\sigma))\le A(\sigma)$, y la parte futura da la condición anterior con $u'=0$. Tomando supremos se obtienen $O_a^-$ y $O_a^+$. La independencia es la de las restricciones de un proceso de Poisson a intervalos disjuntos, porque $\sigma$ depende sólo de $\eta^{-a}$. $\square$

*Observación 2.* El Lema 4.3 de [1] da, en el primer maximizador $\tau$, una condición *necesaria* para $\theta_r=0$, con $+1$ del lado izquierdo. Para la cadena canónica, el último maximizador da una caracterización *exacta*, con desigualdades débiles de los dos lados. La comprobé por fuerza bruta (`bf_factorizacion.py`) en entornos chicos: con once semillas suman 43 297 pares (entorno, fila interior) distintos, con 15 490 omisiones. Un control independiente, con tiempos reales y otro código (`bf_revision.py`), suma 5288 pares, con 1594 omisiones. Ese control verifica también el paso 2, la equivalencia de $\pi$ con la regla hacia atrás de [2] y los Lemas 3 y 6. No hubo ninguna discrepancia.

<a id="sec-3"></a>

## 3. La pérdida de una racha y el costo local

**Lema 3** (pérdida de una racha de largo uno). Sea $[a,a]$ una racha de largo uno, con $a+1$ buena, o $a+1=k$ y $u_a<t$. Su pérdida $\varepsilon_a+\varepsilon_{a+1}$ vale $X_a-1$. Además $X_a=Y^{(a+1)}((v_a,u_a])=1+P^+(\rho_a-\sigma_a)$ y $X_a\ge2$.

*Demostración.* La fila $a$ es mala y es la primera de su racha. Por [1, Lema 12.2], $\pi$ la omite, así que $v_{a-1}=v_a$ y $u_{a-1}\le v_{a-1}$. Entonces $u_a$ es la primera marca de la fila $a$ después de $v_a$, y $\varepsilon_a=0-1$. Si $a+1<k$, la fila $a+1$ es buena, $u_{a+1}=\hat v_{a+1}>u_a$ y $\varepsilon_{a+1}=Y^{(a+1)}((v_a,u_a])$; si $a+1=k$, se obtiene lo mismo con $u_k=t$. Esto da la pérdida $Y^{(a+1)}((v_a,u_a])-1$.

Para identificarla con $X_a$, sea $x_0=v_a$, la última marca de $\pi$ en filas $\le a-1$. Por los pasos 1 y 2 del Lema 1, $\pi$ es máxima en $\eta^{-a}$, tiene sus marcas anteriores a $\sigma$ en filas $\le a-1$ y su primera marca en filas $\ge a+1$ es la de $\sigma$. Además $A(x_0)=A(\sigma)$. Si hubiera una marca de la fila $a$ o de la fila $a+1$ en $(x_0,\sigma)$, se la podría insertar entre el prefijo y el sufijo de $\pi$, y se obtendría una cadena de cardinal $M+1$, imposible. Luego $u_a=\rho_a$ y $Y^{(a+1)}((x_0,u_a])=Y^{(a+1)}([\sigma,\rho_a])=X_a$. Como $a+1$ es buena (o es la última fila), $\pi$ tiene marcas de la fila $a+1$ después de $\rho_a$. Por lo tanto está en la fila $a+1$ en todo $[\sigma,\rho_a]$, y la marca de $\sigma$ es de esa fila. Por maximalidad, $\pi$ recoge todas las marcas de la fila $a+1$ en $[\sigma,\rho_a]$, y su restricción a $(s,t]$ es máxima entre las cadenas de filas $\ge a+1$ en $(s,t]$ (si no, se le antepondrían esas marcas). Así $B(s)=B(\sigma-)-Y^{(a+1)}([\sigma,s])$ para $s\in[\sigma,\rho_a)$, es decir, $P^+(u)=Y^{(a+1)}((\sigma,\sigma+u])$ para $\sigma+u<\rho_a$, y $X_a=1+P^+(\rho_a-\sigma_a)$ (casi seguramente no hay marca de la fila $a+1$ en $\rho_a$).

Por último, si $X_a\le1$, el camino que deja la fila $a-1$ en $x_0$, toma la marca de la fila $a$ en $\rho_a$ y sigue a $\pi$ en la fila $a+1$ tiene cardinal $L-X_a+1\ge L$. Sería una cadena máxima con una marca de la fila $a$ en un tiempo $\ge\sigma$, lo que el paso 2 del Lema 1 excluye en $O_a$. $\square$

*Observación 4* (rachas largas). Sea $[a,b]$ una racha cualquiera, con $b+1$ buena o $b+1=k$. En una fila mala $r$, la fila $r$ no tiene marcas en $(u_{r-1},v_r]$, porque la última marca de la fila $r$ en $[0,v_r]$ es $\le u_{r-1}$. Por eso (12.2) recoge en ella una sola marca, la de $u_r$, salvo si $u_r=t$ (no hay marca de la fila $r$ después de $\max(u_{r-1},v_r)$), en cuyo caso no recoge ninguna. Como $u$ es no decreciente y $u_b<\hat v_{b+1}\le t$ si $b+1<k$, esto último sólo puede pasar si $b+1=k$. Con la misma cuenta que arriba para la fila $b+1$, la pérdida de la racha es

$$
\sum_{r=a}^{b+1}\varepsilon_r
=Y^{(b+1)}((v_b,u_b])+\sum_{r=a}^b\left(Y^{(r)}((v_{r-1},v_r])-\mathbf{1}\{u_r<t\}\right).
$$

El primer término cuenta las marcas de la fila $b+1$ que el atraso acumulado $u_b-v_b$ hace perder. Cada fila mala resta uno (salvo en ese borde) y suma lo que $\pi$ recoge en ella; para $r=a$ eso es cero. Lo comprobó una reimplementación de (12.2) en 10 000 entornos chicos (revisión independiente).

**Corolario 5** (la cota de Palm sólo ve el futuro). $X_a$ depende sólo de $\eta^{-a}$ y de $N|_{[\sigma,t]}$. En consecuencia,

$$
\mathbb E[X_a\mathbf{1}_{O_a}\mid\eta^{-a}]=
\mathbb P(O_a^-\mid\eta^{-a})\,\mathbb E[X_a\mathbf{1}_{O_a^+}\mid\eta^{-a}],\qquad
\mathbb E[X_a\mid O_a,\eta^{-a}]=\mathbb E[X_a\mid O_a^+,\eta^{-a}].
$$

**Lema 6** (costo local). Sea $c_a=\min\{M-A(x)-N((x,y])-B(y):x\le y,\ N((x,y])\ge1\}$ el déficit mínimo de una cadena con alguna marca en la fila $a$. En $O_a$,

$$
c_a=\min(c_a^-,c_a^+),\qquad
c_a^-=\min_{v\in S(N^-)}(P^--T_{N^-}Q^-)(v),\qquad
c_a^+=1+\min_{u\in S(N^+)}(P^+-T_{N^+}Q^+)(u).
$$

En particular $c_a\ge0$, y $c_a=0$ si y sólo si alguna cadena máxima usa una marca de la fila $a$ antes de $\sigma$.

*Demostración.* Para intervalos dentro de $[0,\sigma)$ o de $[\sigma,t]$ es la traducción del paso 3. Entre dos saltos de $N^\pm$ la expresión crece, así que el mínimo se alcanza en un salto, y allí $T_{N^\pm}Q^\pm$ coincide con el supremo sobre intervalos con marcas. El 1 de $c_a^+$ es $M-A(\sigma)-B(\sigma)$. Sea $(x,y]$ un intervalo con marcas a los dos lados de $\sigma$, y sean $V$ su valor y $V'$ el de $(x,\sigma)$. Entonces $V\le V'-1$, porque $V-V'=N([\sigma,y])+B(y)-B(\sigma-)\le-1$ por $O_a^+$ con $u'=0$. Por eso ese intervalo cuesta al menos $c_a^-+1$. $\square$

<a id="sec-4"></a>

## 4. El modelo libre

En el límite diluido, cerca de $\sigma$ los perfiles exteriores tienen incrementos de tasa $1+O(1/D)$, y la condición de omisión se impone en un horizonte de orden $\ell$. Esto sugiere el siguiente modelo para cada lado. Sean $P,Q,N$ procesos de Poisson independientes de tasa uno en $[0,\infty)$, $T=T_NQ$, y

$$
(I,J)=(T-Q,\ P-T).
$$

**Proposición 7** (el modelo libre). $(I,J)$ es una cadena de Markov en $\mathbb Z_{\ge0}^2$ con tres relojes de tasa uno,

$$
P:(i,j)\mapsto(i,j+1),\qquad
N:(i,j)\mapsto(i+1,j-1),\qquad
Q:(i,j)\mapsto
\begin{cases}
(i-1,j)& i\ge1,\\
(0,j-1)& i=0,
\end{cases}
$$

matada (tiempo de muerte $\zeta$) cuando $J$ llega a $-1$. Sobrevivir hasta $H$ equivale a $T_NQ\le P$ en $[0,H]$, lo que implica $Q\le P$. Es la cadena libre del cuadrante del Apéndice A de [Esc] (con los relojes en otro orden), pero matada en $j=-1$ en vez de reflejada en $j=0$: las transiciones que allí reflejan ($N$ desde $j=0$ y $Q$ en $o=(0,0)$) aquí matan. La función

$$
h(i,j)=(j+1)(j+2i+2)
$$

es positiva y armónica para la cadena matada.

*Demostración.* Una marca de $P$ sube $P$; una de $N$ sube $T$; una de $Q$ sube $Q$, y también $T$ si $T=Q$. Para la armonicidad, con $g=j+2i+2$, los incrementos de $h$ por los relojes $P$, $N$ y $Q$ son $g+j+2$, $j-g$ y $-2(j+1)$, que suman cero. En $i=0$ el reloj $Q$ lleva a $(0,j-1)$ y el incremento sigue siendo $h(0,j-1)-h(0,j)=-2(j+1)$. Las transiciones que matan llevan a $j=-1$, donde la fórmula da $h=0$. $\square$

Sea $\mathbb P^h$ ($\mathbb P_h$ desde $o$) la transformada de Doob por $h$: la cadena con tasas $h(y)/h(x)$ de $x$ a $y$, que nunca muere. El Teorema 10 muestra que es el límite de condicionar a sobrevivir hasta un horizonte largo. Sea $\rho$ el primer salto de $N$, y sea $X=1+P(\rho)$, el análogo de $X_a$ (Lema 3); el 1 es la marca en $\sigma$.

**Teorema 8** (la ley de $X$). Para $x\ge 2$,

$$
\mathbb P_h(X=x)=\frac12\sum_{d=0}^{x-2}\frac{x-d}{x}\binom{x-1+d}{d}3^{-(x+d)}(x-1-d)(x+2-d),
$$

es decir, $2/9,\,19/81,\,136/729,\,865/6561,\ldots$ Además $\mathbb E_h X=2+\sqrt5=\varphi^3$ y $\operatorname{Var}_h X=2+6/\sqrt5$, con $\varphi=(1+\sqrt5)/2$.

*Demostración.* Antes de $\rho$ vale $I=0$, y $J$ es un paseo simple ($P$ sube, $Q$ baja) matado en $-1$. En $\rho$ la cadena pasa a $(1,J(\rho^-)-1)$, y muere si $J(\rho^-)=0$. Como $h$ es armónica y las tasas son acotadas, $h(I,J)$ detenido en $\zeta$ es una martingala. Por muestreo opcional en $\rho$,

$$
\mathbb E_h[F]=\frac{\mathbb E[F\,h(1,J(\rho^-)-1);\,\rho<\zeta]}{h(0,0)},\qquad
h(1,j-1)=j(j+3).
$$

En la cadena de saltos, cada movimiento tiene probabilidad $1/3$. Los caminos con $U$ subidas y $d$ bajadas que no bajan de cero son $\frac{U-d+1}{U+1}\binom{U+d}{d}$ (votación). Con $X=1+U$ y $j=U-d$ sale la fórmula.

Para la media, $(1+U)\frac{j+1}{U+1}\binom nd=(j+1)\binom nd$ con $n=U+d$. La función de Green del paseo con muerte $1/3$ por paso es $\sum_n3^{-(n+1)}\binom{n}{(n-j)/2}=\lambda^j/\sqrt5$, con $\lambda=(3-\sqrt5)/2=\varphi^{-2}$. Así

$$
\mathbb E_h X=\frac{1}{2\sqrt5}\sum_{j\ge0}j(j+1)(j+3)\varphi^{-2j}
=\frac{10+4\sqrt5}{2\sqrt5}=2+\sqrt5,
$$

usando $1-\lambda=\varphi^{-1}$ y $1+4\lambda+\lambda^2=7\varphi^{-2}$. El segundo momento, $11+26/\sqrt5$, sale igual derivando la función generatriz; lo hice con `sympy`. Comprobé los primeros valores con aritmética exacta, y que la masa total es uno en coma flotante. $\square$

*Observación 9.* El valor $\lambda=\varphi^{-2}=(3-\sqrt5)/2$ es el mismo $r_0$ que aparece en la esquina del modelo de dos filas [3, Prop. 4.5]. Las dos cuentas vienen de un paseo con tres movimientos equiprobables.

### Supervivencia y condicionamiento

Sean $Y_1,Y_2,Y_3$ procesos de Poisson independientes de tasa uno, con huecos $(Y_1-Y_2,Y_2-Y_3)(0)=(j,g)$, y sea $\tau_3$ el primer tiempo en que deja de valer $Y_1\ge Y_2\ge Y_3$. Pongo

$$
\Phi_t(j,g)=\mathbb E_{(j,g)}\big[(Y_2-Y_3)(t)+1;\,\tau_3>t\big],\qquad
w_t(j,g)=\mathbb P_{(0,0)}\big((Y_1-Y_2,Y_2-Y_3)(t)=(j,g),\,\tau_3>t\big),
$$

con $\Phi_t(j,-1)=0$. En las posiciones desplazadas $z=(Y_1+2,Y_2+1,Y_3)$, el orden débil es el orden estricto de $z$, y el determinante de Vandermonde $\Delta(z)=(z_1-z_2)(z_1-z_3)(z_2-z_3)$ es armónico para los tres paseos matados.

**Teorema 10** (supervivencia). Para la cadena matada de la Proposición 7:

(a) para todo $t\ge0$ e $(i,j)$,

$$
\mathbb P_{(i,j)}(\zeta>t)=\Phi_t(j,i)-\Phi_t(j,i-1),\qquad
\mathbb P_{(0,0)}(X_t=(i,j),\ \zeta>t)=\sum_{g\ge i}w_t(j,g);
$$

(b) $t\,\mathbb P_x(\zeta>t)\to\vartheta\,h(x)$ para todo $x$, con $\vartheta=3\sqrt3/(8\pi)$;

(c) para cada $s\ge0$ y cada $x$, la ley de $(X_u)_{u\le s}$ bajo $\mathbb P_x(\cdot\mid\zeta>t)$ converge en variación total, cuando $t\to\infty$, a su ley bajo $\mathbb P_x^h$.

*Demostración.* (a) $\Phi$ resuelve la ecuación hacia atrás de los tres paseos matados,

$$
\partial_t\Phi(j,g)=\Phi(j+1,g)+\Phi(j-1,g+1)+\Phi(j,g-1)-3\Phi(j,g),\qquad \Phi_0(j,g)=g+1,
$$

con $\Phi=0$ fuera de $\{j,g\ge0\}$. Sea $\psi(i,j)=\Phi(j,i)-\Phi(j,i-1)$. Para $i\ge1$, los tres términos dan $\psi(i,j+1)$, $\psi(i+1,j-1)$ y $\psi(i-1,j)$, que son los movimientos $P$, $N$ y $Q$ de la cadena. Para $i=0$, el segundo término es $\Phi(j-1,1)=\psi(1,j-1)+\psi(0,j-1)$ y el tercero es cero: son los movimientos $N$ y $Q$ en el eje. Además $\psi(i,-1)=0$ y $\psi_0\equiv1$. Las dos funciones $\psi_t(x)$ y $\mathbb P_x(\zeta>t)$ resuelven la misma ecuación hacia atrás con el mismo dato inicial y crecen a lo sumo linealmente ($0\le\Phi_t(j,g)\le g+1+t$). Si $\delta_t$ es su diferencia, $\delta_{T-u}(X_u)\mathbf1\{\zeta>u\}$, $u\in[0,T]$, es una martingala (tasas acotadas), así que $\delta_T(x)=\mathbb E_x[\delta_0(X_T);\zeta>T]=0$. La segunda identidad es la misma cuenta con la ecuación hacia adelante (unicidad en $\ell^1$): $\nu_t(i,j)=\sum_{g\ge i}w_t(j,g)$ recibe masa de $(i,j-1)$, de $(i-1,j+1)$ si $i\ge1$, de $(i+1,j)$ y, si $i=0$, de $(0,j+1)$, que son las entradas de la cadena; y $\nu_0=\mathbf1_{(0,0)}$.

(b) Con $z^\pm$ las posiciones desplazadas de los huecos $(j,i)$ y $(j,i-1)$, $\Delta(z^+)-\Delta(z^-)=(j+1)\{(i+1)(j+i+2)-i(j+i+1)\}=h(i,j)$; basta ver que $t\,\Phi_t(z)\to\vartheta\,\Delta(z)$ para cada $z$. Por Karlin–McGregor, $\mathbb P_z(z(t)=y,\ \tau_3>t)=\det[p_t(y_b-z_a)]_{a,b}$, con $p_t(m)=e^{-t}t^m/m!$ (y $0$ si $m<0$). Como $1/(y-m)!=(y)_m/y!$, con $(y)_m$ el factorial decreciente,

$$
\det[p_t(y_b-z_a)]=t^{-|z|}\prod_b p_t(y_b)\cdot\det[(y_b)_{z_a}],\qquad |z|=z_1+z_2+z_3.
$$

El último determinante es un polinomio antisimétrico de grado $|z|$, así que es $\Delta(y)Q(y)$ con $Q$ simétrico de grado $|z|-3$. Su parte principal es $\det[y_b^{z_a}]=\Delta(y)s_\lambda(y)$, con $\lambda=z-(2,1,0)$ y $s_\lambda$ la función de Schur, y $s_\lambda(1,1,1)=\Delta(z)/2$ por la fórmula de Weyl. Con $Y_b$ de Poisson$(t)$ independientes y $\xi=(Y-t)/\sqrt t$,

$$
t\,\Phi_t(z)=t^{1-|z|}\,\mathbb E\big[(Y_2-Y_3)\Delta(Y)Q(Y);\,Y_1>Y_2>Y_3\big]
=\mathbb E\big[(\xi_2-\xi_3)\Delta(\xi)\,t^{3-|z|}Q(Y);\,\xi_1>\xi_2>\xi_3\big],
$$

y $t^{3-|z|}Q(Y)=\Delta(z)/2+O((1+|\xi|)^{|z|}t^{-1/2})$. Los momentos de $\xi$ están acotados uniformemente en $t$, y $\xi$ converge en ley a una normal estándar en $\mathbb R^3$. Por eso

$$
t\,\Phi_t(z)\to \frac{\Delta(z)}{2}\,\mathbb E\big[(\xi_2-\xi_3)\Delta(\xi);\,\xi_1>\xi_2>\xi_3\big]
=\frac{\Delta(z)}{2(2\pi)^{3/2}}\cdot\frac32\sqrt{6\pi}=\vartheta\,\Delta(z).
$$

La integral se calcula en las coordenadas $(\xi_1-\xi_2,\xi_2-\xi_3,\xi_1+\xi_2+\xi_3)$. Restando, $t\,\mathbb P_x(\zeta>t)\to\vartheta\,h(x)$.

(c) Para $y$ fijo, $\mathbb P_y(\zeta>t-s)/\mathbb P_x(\zeta>t)\to h(y)/h(x)$ por (b). Las leyes de $X_s$ bajo $\mathbb P_x(\cdot\mid\zeta>t)$ tienen funciones de masa $\mathbb P_x(X_s=y,\zeta>s)\mathbb P_y(\zeta>t-s)/\mathbb P_x(\zeta>t)$, que convergen puntualmente a $\mathbb P_x(X_s=y,\zeta>s)h(y)/h(x)$. Esta última es una probabilidad porque $h$ es armónica con crecimiento polinomial. Por Scheffé, la convergencia es en variación total, y por la propiedad de Markov vale para la trayectoria en $[0,s]$. $\square$

*Observación 11.* (i) Desde $o$, la cadena de saltos sobrevive $n$ pasos con probabilidad

$$
3^{-n}\sum_{\lambda\vdash n,\ \lambda_4=0}f^\lambda(\lambda_2-\lambda_3+1)=\tfrac13,\ \tfrac13,\ \tfrac29,\ \tfrac{16}{81},\ \tfrac{40}{243},\ \tfrac{35}{243},\ \ldots
$$

Con esa fórmula, $n\,\mathbb P_o/(6\vartheta)$ vale $0{,}9670$; $0{,}9847$; $0{,}9927$ para $n=250,\,1000,\,4000$, y la extrapolación en $n^{-1/2}$ da $0{,}999998$. Para otros puntos de partida, con $\Phi$ por recursión, los cocientes $n\,\mathbb P_x/(3\vartheta\,h(x))$ en $n=1200$ son $0{,}972$–$0{,}986$, también crecientes en $n$.

(ii) Por la segunda identidad de (a), el tiempo esperado de la cadena matada en el eje $\{i=0\}$ es $\mathbb E\tau_3$. Este vale $\frac13\sum_n3^{-n}M_n=1$, con $M_n$ los números de Motzkin (las palabras de votación en tres letras).

(iii) La identidad (a) es la versión exacta de la heurística de [1, Obs. 4.4]. En la representación de O’Connell–Yor (Electron. Commun. Probab. 2002), $T=T_NQ$ es la partícula de arriba de dos paseos condicionados a no chocar, y $I=T-Q$ es uniforme sobre la fibra dada la trayectoria de la forma; sobrevivir es que $P$ quede por encima. Las cuentas de arriba no usan esa representación.

### El costo local en el modelo libre

Por analogía con el Lema 6, sea $m$ el mínimo de $J$ justo después de los saltos de $N$, bajo $\mathbb P_h$, y sea $c=\min(m^-,1+m^+)$, con $m^\pm$ copias independientes de $m$ (pasado y futuro). Si $q_r=\mathbb P_h(m\ge r)$ y $q_0=1$, entonces $\mathbb P(c\ge r)=q_rq_{r-1}$ para $r\ge1$, y

$$
\mathbb P(c=0)=1-q_1,\qquad
\kappa_\infty:=\mathbb E c=\sum_{r\ge1}q_rq_{r-1}.
$$

Sea $s=\lim_{z\to\infty}G(u,z)$ la constante de [Esc, Apéndice A]: $G$ es el Green de la cadena libre hasta llegar a $o$, $u=(1,0)$, y vale $a(o)=1-2s$ con $a(o)=\frac73-\frac{9\sqrt3}{2\pi}$ [Esc, Apéndice B]; así $s=\frac{9\sqrt3}{4\pi}-\frac23=0{,}5738233480$. Sean $F_n$ los números de Fibonacci.

**Teorema 12** (el costo local del modelo libre). Para $r\ge0$,

$$
q_r=\frac{1}{F_{2r+1}+s\,F_{2r}},\qquad \text{es decir}\qquad
q_1=\frac1{2+s},\quad q_2=\frac1{5+3s},\quad q_3=\frac1{13+8s},\ \ldots
$$

En consecuencia $\mathbb P(c=0)=\frac{1+s}{2+s}=0{,}6114729471$ y

$$
\kappa_\infty=\frac{1}{\varphi+s}=\frac{1-2r_0}{r_0+(1-2r_0)s}
=F(1-2r_0)=\frac{12\pi}{27\sqrt3+2\pi(3\sqrt5-1)}=0{,}4562340729\ldots
$$

*Demostración.* Sea $\Gamma_o=\mathbb E_o\int_0^\zeta\mathbf1\{X_u=o\}\,du$ el Green de la cadena matada en la esquina.

*Paso 1: $q_r=1/(F_{2r+2}-\Gamma_o\,F_{2r})$ para $r\ge1$.* El evento $\{m\ge r\}$ es que ningún salto de $N$ salga de $\{j\le r\}$. Sea $K^{(r)}$ la cadena matada que además muere en esos saltos. Desde $(0,j)$ con $j<r$, $K^{(r)}$ sube con $P$, baja con $Q$ (y muere en $o$) y muere con $N$. Llega a $(0,r)$ antes de morir con probabilidad $f_r(j)=F_{2j+2}/F_{2r+2}$, la solución de $f(j+1)+f(j-1)=3f(j)$ con $f(-1)=0$ y $f(r)=1$. En $\{j\ge r\}$, $K^{(r)}$ es la cadena matada desplazada en $(0,r)$, salvo que el movimiento $Q$ en $(0,r)$ no mata: va a $(0,r-1)$, desde donde vuelve a $(0,r)$ con probabilidad $p_r=f_r(r-1)=F_{2r}/F_{2r+2}$. Sea $G_K(\cdot,o)$ el Green de la cadena matada en $o$, que cumple $G_K(v,o)=3\Gamma_o-1$ con $v=(0,1)$. Defino

$$
\begin{aligned}
\tilde u(i,j)&=h(i,j-r)+c_r\,G_K((i,j-r),o)\quad(j\ge r),\qquad
c_r=\frac{2p_r}{1-p_r\Gamma_o},\\
\tilde u(0,j)&=f_r(j)\,\tilde u(0,r)\quad(j<r).
\end{aligned}
$$

$\tilde u$ es positiva y armónica para $K^{(r)}$. Fuera de $(0,r)$ y del segmento $\{(0,j):j<r\}$, esto es la armonicidad de $h$ y la de $G_K(\cdot,o)$ fuera de $o$. En el segmento es la de $f_r$. En $(0,r)$ la ecuación es $6+c_r(3\Gamma_o-1)+p_r(2+c_r\Gamma_o)=3(2+c_r\Gamma_o)$, que equivale a la elección de $c_r$.

Bajo $\mathbb P_h$, $(\tilde u/h)(X_t)\mathbf1\{K^{(r)}\text{ vive en }t\}$ es una martingala acotada, porque $\tilde u/h\le1+c_r\Gamma_o/2$. Además $J_t\to\infty$ casi seguramente (ver abajo). Entonces $\tilde u/h\to1$ a lo largo de la trayectoria: $h(i,j-r)/h(i,j)\to1$ uniformemente en $i$ y $G_K(\cdot,o)\le\Gamma_o$. Así $q_r=\tilde u(o)/h(o)=f_r(0)\,(2+c_r\Gamma_o)/2=f_r(0)/(1-p_r\Gamma_o)$, y con $f_r(0)=1/F_{2r+2}$ es la fórmula.

Para $J_t\to\infty$, sea $w=1/(J+1)$. Una cuenta directa da $L^h w=0$ si $i,j\ge1$, $L^h w<0$ si $j=0$, y $L^h w=1/((j+1)(j+2))$ en $(0,j)$ con $j\ge1$. Además

$$
\mathbb E_h\int_0^\infty\frac{\mathbf1\{I_u=0\}}{(J_u+1)(J_u+2)}\,du
=\frac{1}{h(o)}\sum_j G_K(o,(0,j))
=\frac12\,\mathbb E_o\int_0^\zeta\mathbf1\{I_u=0\}\,du=\frac12,
$$

por la Observación 11(ii). Así $w(X_t)-\int_0^t(L^h w)^+(X_u)\,du$ es una supermartingala acotada por abajo por una variable integrable; converge casi seguramente, y $w(X_t)$ también. Como $J$ salta infinitas veces (los saltos de $P$ tienen tasa $\ge1$), el límite es cero.

*Paso 2: $\Gamma_o=1-s$.* Por la segunda identidad del Teorema 10(a), $\Gamma_o=\mathbb E\int_0^{\tau_3}\mathbf1\{Y_1=Y_2\}\,du$ para los tres paseos desde $(0,0,0)$. Sea $\phi=Y_2-Y_3+1$. El generador de los paseos matados da $L\phi=-(Y_2-Y_3+2)\mathbf1\{Y_1=Y_2\}$: un salto de $Y_2$ con $Y_1=Y_2$ mata, y uno de $Y_3$ con $Y_2=Y_3$ también. Por Dynkin,

$$
\mathbb E\int_0^{\tau_3\wedge t}(Y_2-Y_3+2)\mathbf1\{Y_1=Y_2\}\,du
=1-\Phi_t(0,0)=1-\mathbb P_o(\zeta>t)\longrightarrow1,
$$

pues la cadena libre es recurrente [Esc, Ap. A] y la matada muere casi seguramente. Por [Esc, (6)–(7)], $-a(o)=\int_0^\infty\{p_t(v,o)-p_t(u,o)\}\,dt=\mathbb E\int_0^{\tau_3}(Y_2-Y_3)\mathbf1\{Y_1=Y_2\}\,du$: es la suma sobre las formas $(m,m,n)$ con peso $m-n$, porque los tres paseos están en $(m,m,n)$ en el tiempo $u$, sin haber salido, con probabilidad $f^{(m,m,n)}e^{-3u}u^{2m+n}/(2m+n)!$. Como $Y_2-Y_3+2=(Y_2-Y_3)+2$, las dos identidades dan $-a(o)+2\Gamma_o=1$, y $\Gamma_o=(1+a(o))/2=1-s$.

*Paso 3: la suma.* Con $\Gamma_o=1-s$, el Paso 1 da $q_r=1/a_r$, $a_r=F_{2r+1}+sF_{2r}$ (también para $r=0$). Por la identidad de Cassini, $a_{r-1}F_{2r}-a_rF_{2r-2}=F_{2r-1}F_{2r}-F_{2r+1}F_{2r-2}=1$, así que $q_rq_{r-1}=F_{2r}/a_r-F_{2r-2}/a_{r-1}$. La suma telescópica da $\kappa_\infty=\lim_R F_{2R}/a_R=1/(\varphi+s)$. Como $r_0/(1-2r_0)=\varphi$, esto es $F(1-2r_0)$ con $F=1/(r_0+(1-2r_0)s)$ de [Esc, Ap. A]. $\square$

*Observación 13* (la coincidencia de la versión 1). El cálculo numérico de la versión 1 (sistema lineal en $[0,R]^2$ con $R=80,\ldots,640$ y extrapolación de Richardson) reproduce $q_1,\ldots,q_6$ con diferencias $\le6\cdot10^{-10}$. Las sumas de las formas $(m,m,n)$, extrapoladas con la cola correcta ($\propto T^{-3/2}$), dan $\Gamma_o=0{,}426176652$, y $1-s=0{,}4261766520$. El Monte Carlo con $10^5$ cadenas de $3000$ pasos daba $\kappa=0{,}470(2)$, algo mayor porque corta la cadena. Los dos lados de la identidad, $1/(\varphi+s)$ y $F(1-2r_0)$, son funciones racionales de $s$ sobre $\mathbb Q(\sqrt5)$, y $\sqrt5$ entra por el paseo con tres movimientos equiprobables ($r_0=\varphi^{-2}$). Lo que sigue siendo sólo numérico es la identificación de $F(1-2r_0)$ en el anillo: $D^2\mathbb P(S)$ vale $0{,}414$; $0{,}446$; $0{,}455$; $0{,}458$ con $D=2,4,8,16$ [3, Tabla 4], y [Esc] advierte que esa identificación exige controlar la ley de entrada.

<a id="sec-5"></a>

## 5. El modelo local estacionario

Heurísticamente, cerca de $\sigma_a$ los perfiles exteriores crecen como procesos de Poisson de tasa $\mu=1+1/D$: es la derivada $1+\sqrt{a/s}$ de $s+2\sqrt{sa}$ a lo largo de la geodésica, donde $s/a\approx\ell$, y es la heurística detrás de la dominación estacionaria de [1, Prop. 6.2]. La fila insertada tiene tasa uno. Eso sugiere reemplazar el modelo libre por el siguiente. Sean $P$ y $Q$ procesos de Poisson de tasa $\mu>1$ y $N$ uno de tasa $1$, independientes, y sea $r=1/\mu$. La cadena $(I,J)=(T_NQ-Q,\ P-T_NQ)$ es la de la Proposición 7 con las tasas de $P$ y $Q$ multiplicadas por $\mu$. Para un lado de la fila omitida, el análogo estacionario de la elección del maximizador es condicionar al par $(P,Q)$ a no cruzarse nunca; como $P$ y $Q$ tienen la misma tasa, eso es la transformada de Doob $\mathbb P^{h_2}$ por $h_2=P-Q+1$. En un sistema finito el par queda ordenado sólo hasta el borde, lo que cambia un poco las cuentas con horizonte finito (Observación 16(ii)). Como en el modelo libre, sean $\rho$ el primer salto de $N$ y $X=1+P(\rho)$. Su análogo en el punto a punto es $Z_a=1+P^+(\rho_a-\sigma_a)$, que siempre acota a $X_a$ y coincide con $X_a$ en las rachas de largo uno (Lema 3 y sección 7).

**Teorema 14** (identidad con tasas generales). Sea la cadena matada de la Proposición 7 con tasas $\lambda_P$, $\lambda_N$, $\lambda_Q$ para los relojes $P$, $N$, $Q$. Sean $\alpha=\lambda_Q/\lambda_N$ y $f_\alpha(g)=1+\alpha+\cdots+\alpha^g$, y sean $Y_1,Y_2,Y_3$ paseos de Poisson independientes de tasas $\lambda_P$, $\lambda_N$, $\lambda_Q$, con huecos $(Y_1-Y_2,Y_2-Y_3)(0)=(j,g)$, $G_t=(Y_2-Y_3)(t)$ y $\tau_3$ como antes. Con $\Phi_t^\alpha(j,g)=\mathbb E_{(j,g)}[f_\alpha(G_t);\tau_3>t]$ y $w_t$ definido como en el Teorema 10 con estos paseos,

$$
\mathbb P_{(i,j)}(\zeta>t)=\Phi_t^\alpha(j,i)-\alpha\,\Phi_t^\alpha(j,i-1),\qquad
\mathbb P_o(X_t=(i,j),\ \zeta>t)=\sum_{g\ge i}\alpha^{g-i}w_t(j,g).
$$

*Demostración.* Es la cuenta del Teorema 10(a), con $\psi(i,j)=\Phi^\alpha(j,i)-\alpha\,\Phi^\alpha(j,i-1)$. Para $i\ge1$, los tres términos de la ecuación hacia atrás de los paseos, con pesos $\lambda_P$, $\lambda_N$ y $\lambda_Q$, son los movimientos de la cadena, para cualquier $\alpha$. En $i=0$, el término del segundo paseo es $\lambda_N\Phi^\alpha(j-1,1)=\lambda_N\psi(1,j-1)+\lambda_N\alpha\,\psi(0,j-1)$, y $\lambda_N\alpha=\lambda_Q$ es la tasa del movimiento $Q$ en el eje; el del tercero es cero. El dato inicial es $f_\alpha(i)-\alpha f_\alpha(i-1)=1$. Como $\psi_t$ crece a lo sumo exponencialmente y la cadena da saltos unitarios con tasas acotadas, el argumento de unicidad sigue valiendo. La identidad hacia adelante es igual, con el peso $\alpha^{g-i}$: en $i=0$, la entrada desde $(0,j+1)$ sale del término del segundo paseo, con tasa $\lambda_N\alpha=\lambda_Q$. La misma cuenta vale para cualquier dato inicial $F$ de crecimiento a lo sumo exponencial: $\mathbb E_{(i,j)}[F(X_t);\zeta>t]=\Phi_t^F(j,i)-\alpha\,\Phi_t^F(j,i-1)$, con $\Phi_t^F(j,g)=\mathbb E_{(j,g)}[\tilde F(J_t,G_t);\tau_3>t]$, $J_t=(Y_1-Y_2)(t)$ y $\tilde F(j,g)=\sum_{i\le g}\alpha^{g-i}F(i,j)$. $\square$

**Teorema 15** (el modelo local estacionario). Sean $P$, $Q$ de tasa $\mu>1$, $N$ de tasa $1$, $r=1/\mu$, $S_t=\{T_NQ\le P\text{ en }[0,t]\}$ y $S_\infty=\bigcap_t S_t$.

(a) La función

$$
\phi_\mu(i,j)=(1-r)(i+j+1)-r+r^{j+1}((i+1)r-i)
=(1-r)\left[i(1-r^{j+1})+\sum_{m=1}^{j+1}(1-r^m)\right]
$$

es positiva y armónica para la cadena matada, vale $(1-r)^2$ en $o$, y $\phi_\mu/\big((1-r)^2/2\big)\to h$ cuando $\mu\downarrow1$.

(b) $\mathbb P^{h_2}(S_\infty)=1-1/\mu$. Con $\mu=1+1/D$, la probabilidad de omisión de un lado es $1/(1+D)$, y la de los dos lados, que son independientes, es $(1+D)^{-2}=p$: la densidad de filas omitidas de [2].

(c) Bajo $\mathbb P^{h_2}(\cdot\mid S_\infty)$, la cadena $(I,J)$ es la transformada de Doob $\mathbb P^\phi$ por $\phi_\mu$. En particular, con $\lambda=(2\mu+1-\sqrt{4\mu+1})/(2\mu)$,

$$
\mathbb E^\phi[X]=\frac{1}{(1-r)^2\sqrt{4\mu+1}}
\left[\frac{(1-r)(1+\lambda)}{(1-\lambda)^3}-\frac{r}{(1-\lambda)^2}+\frac{2r-1}{(1-r\lambda)^2}\right],
$$

que tiende a $2+\sqrt5$ cuando $\mu\downarrow1$. Con $\mu=1+1/D$, $\mathbb E^\phi[X]=2+\sqrt5+2/(\sqrt5\,D)+O(D^{-2})$.

*Demostración.* (a) La parte lineal $(1-r)(i+j+1)-r$ es armónica en el interior y en el eje porque los relojes $P$ y $Q$ tienen la misma tasa y $N$ no cambia $i+j$. Para la parte exponencial $e=r^{j+1}u$, con $u=r-i(1-r)$, los incrementos por $P$, $N$ y $Q$ son $(r-1)e$, $r^j(1-r)(u-1)$ y $r^{j+1}(1-r)$; con las tasas $\mu$, $1$, $\mu$ suman cero. En el eje se verifica igual. En $j=-1$ la fórmula da cero, que es la muerte. La segunda expresión muestra que $\phi_\mu>0$. Para $\mu\downarrow1$ se desarrolla en $1-r$.

(b) Como $P-Q+1=I+J+1$ en $S_t$, y $(1-r)(i+j+1)=\phi_\mu+r-r^{j+1}((i+1)r-i)$,

$$
\mathbb P^{h_2}(S_t)=\mathbb E\big[(I_t+J_t+1)\mathbf1_{S_t}\big]
=\frac{1}{1-r}\Big(\phi_\mu(o)+r\,\mathbb P(S_t)-\mathbb E\big[r^{J_t+1}((I_t+1)r-I_t)\mathbf1_{S_t}\big]\Big),
$$

porque $\mathbb E[\phi_\mu(X_t)\mathbf1_{S_t}]=\phi_\mu(o)$ por la armonicidad. $\mathbb P(S_t)\le\mathbb P(Q\le P\text{ en }[0,t])\to0$. $I_t$ es una cola con llegadas de tasa $1$ y servicios de tasa $\mu$ que parte vacía, así que sus momentos están acotados uniformemente en $t$. Separando $\{J_t\le m\}$, el último término está acotado por $\mathbb E[(1+I_t)\mathbf1_{S_t}]+r^{m+1}\mathbb E[1+I_t]\le\|1+I_t\|_2\,\mathbb P(S_t)^{1/2}+r^{m+1}\mathbb E[1+I_t]$, que tiende a cero haciendo $t\to\infty$ y después $m\to\infty$. Queda $\mathbb P^{h_2}(S_\infty)=\phi_\mu(o)/(1-r)=1-r$.

(c) La misma cuenta desde un estado $x$ da $\lim_t\mathbb E_x[(I_t+J_t+1)\mathbf1_{S_t}]=\phi_\mu(x)/(1-r)$, y además $\mathbb E_x[(I_t+J_t+1)\mathbf1_{S_t}]\le i+j+1$, porque $P-Q+1$ detenido al cruzarse es una martingala. Por la propiedad de Markov en un tiempo fijo $s$ y convergencia dominada, la ley condicionada de la trayectoria hasta $s$ tiene densidad $\mathbf1_{S_s}\phi_\mu(X_s)/\phi_\mu(o)$ respecto de la ley sin condicionar. La fórmula de $\mathbb E^\phi[X]$ es la cuenta del Teorema 8: antes del primer salto de $N$ la cadena hace un paseo en el eje con probabilidades $\mu/(2\mu+1)$ para subir y bajar, con función de Green $\lambda^j/\sqrt{4\mu+1}$; el peso es $(1+U)\,\phi_\mu(1,j-1)$, con $\phi_\mu(1,j-1)=(1-r)(j+1)-r+r^j(2r-1)$. El desarrollo en $1/D$ lo hice con `sympy`. $\square$

*Observación 16.* (i) Bajo la ley sin condicionar, $I$ es una cola M/M/1 con media estacionaria $D$, y $\mathbb P(S_t)$ decae como $t^{-1/2}$ (un solo lado de dimensión uno) en lugar de $t^{-1}$: a escalas $\gtrsim\ell$ el modelo estacionario deja de parecerse al libre. A escalas $\ll\ell$ (estados con $i+j\ll D$), $\phi_\mu$ es proporcional a $h$.

(ii) En un sistema finito, el maximizador ordena el par sólo hasta el borde, y la versión de (b) con horizonte $H$ es $\omega_D(H)=\mathbb P(S_H)/\mathbb P(Q\le P\text{ en }[0,H])$. Con la programación dinámica hasta $H=1024\ell$ ($256\ell$ con $D=6,8$; `deriva_omision.py`) y extrapolando en $H$, el límite de $\omega_D(H)$ coincide con $1/(1+D)$ en cinco cifras para $D=2,\,3,\,4,\,6,\,8$. Con horizonte finito, las dos maneras de condicionar difieren: con $H=100\ell$ y $D=2,\,4,\,8$, $\omega_D(H)$ vale $0{,}3350$; $0{,}2010$; $0{,}1117$, y $\mathbb P^{h_2}(S_H)$ vale $0{,}3488$; $0{,}2101$; $0{,}1171$ (`deriva_corte.py`).

(iii) Con $\mu=1+1/D$, $\mathbb E^\phi[X]$ vale $4{,}753$; $4{,}570$; $4{,}481$; $4{,}395$; $4{,}354$; $4{,}313$ para $D=2,\,3,\,4,\,6,\,8,\,12$. Sea $c=\min(m^-,1+m^+)$ como en el modelo libre, pero bajo $\mathbb P^\phi$, y sean $q_r=\mathbb P^\phi(m\ge r)$, $\kappa_D=\mathbb E^\phi c=\sum_{r\ge1}q_rq_{r-1}$ y $\mathbb P^\phi(c=0)=1-q_1$. La programación dinámica con la cadena condicionada a sobrevivir hasta un horizonte $H$ (`deriva_kappa.py`) converge como $H^{-1}$. Con $H$ hasta $1024\ell$ ($D=2$), $256\ell$ ($D=3,\,4$), $64\ell$ ($D=6,\,8$) y $32\ell$ ($D=12$) da $\kappa_D=0{,}595$; $0{,}550$; $0{,}527$; $0{,}504$; $0{,}492$; $0{,}480$, aproximadamente $\kappa_\infty+0{,}29/D$, y $1-q_1=0{,}531$; $0{,}555$; $0{,}568$; $0{,}582$; $0{,}589$; $0{,}596$. La versión con el peso $\phi_\mu$, que es exactamente $\mathbb P^\phi$ hasta $H$, converge como $H^{-1/2}$ a los mismos valores (`revision_v3/kappa_phi.py`). Con $H=16\ell$, $\mathbb E[X\mid S_H]$ difiere de $\mathbb E^\phi[X]$ en menos de un $0{,}2\%$.

**Conjetura 17** (límite local estacionario). Sean $\ell$ fijo y $k\to\infty$, con $t=k\ell$ y $\epsilon k\le a\le (1-\epsilon)k$. La ley de $(P^\pm,Q^\pm,N^\pm)$ vista desde $\sigma_a$ converge a dos copias independientes del modelo local estacionario: pares $(P,Q)$ de tasa $\mu=1+1/D$ bajo $\mathbb P^{h_2}$ y $N$ de tasa uno. Entonces $\mathbb P(O_a)\to p=(1+D)^{-2}$, $\mathbb E[Z_a\mid O_a]\to\mathbb E^\phi[X]$ y $\mathbb E[c_a\mid O_a]\to\kappa_D$, si se agregan integrabilidad uniforme y la localización de los tiempos que intervienen, como en la Conjetura 18. Cuando $\ell\to\infty$, esto sugiere la Conjetura 18 de la sección 6, que es un límite conjunto en $k$ y $\ell$ y pide además uniformidad en $\ell$.

La primera consecuencia es compatible con [2], que prueba $\mathbb E|N^{\mathrm{pp}}-kp|=o(\sigma_{t,k})$ para $9/13\le a'<3/4$, con la misma $p$ y otra técnica. En ese rango $k|(1+D)^{-2}-\ell^{-1}|\approx2k\ell^{-3/2}=o(\sigma_{t,k})$, así que el teorema de [2] fija $p$ sólo al orden principal. Que el modelo local estacionario, que sólo usa la elección del maximizador y la omisión, dé exactamente la misma $p$ que [2] es una coincidencia estructural; la comprobación a $\ell$ fijo es numérica (Tabla 4).

<a id="sec-6"></a>

## 6. Comparación con el modelo punto a punto

Las Tablas 1, 2 y 3 comparan el modelo punto a punto con el modelo libre, y las Tablas 4 y 5 con el modelo local estacionario. Uso la cadena canónica, la reparación (12.2) y las rachas y filas omitidas con $k/4\le a<3k/4$. La pérdida por fila omitida incluye las rachas largas.

| | $\mathbb E[X\mid\text{largo }1]$ | $\mathbb P(X\ge4)$ | $\mathbb P(X\ge6)$ | $\mathbb P(X\ge8)$ | $\mathbb P(\text{largo}\ge2)$ | pérdida por fila omitida |
|:---|---:|---:|---:|---:|---:|---:|
| $\ell=4$ | 3,87(5) | 0,468 | 0,167 | 0,051 | 0,50 | 5,43(8) |
| $\ell=16$ | 4,13(4) | 0,526 | 0,204 | 0,074 | 0,25 | 3,97(6) |
| $\ell=32$ | 4,17(4) | 0,537 | 0,221 | 0,072 | 0,16 | 3,68(5) |
| $\ell=64$ | 4,17(4) | 0,526 | 0,210 | 0,074 | 0,09 | 3,44(5) |
| $\ell=128$ | 4,24(6) | 0,547 | 0,227 | 0,084 | 0,06 | 3,40(7) |
| modelo libre | $2+\sqrt5=4{,}236$ | 0,543 | 0,225 | 0,082 | — | $1+\sqrt5=3{,}236$ |

**Tabla 1:** La pérdida de la reparación, con $k=256$ (300 a 2000 réplicas). Con $\ell=16$ y $k=64,\,128,\,256,\,512$ y $1024$, la pérdida por fila omitida vale $3{,}99$; $4{,}02$; $3{,}97$; $3{,}91$; $3{,}98$, plana en $k$. La recta crítica está en la Tabla 3. En el modelo libre, la pérdida de una omisión aislada es $\mathbb E X-1$. Errores estándar por bootstrap sobre réplicas.

| | $\mathbb P(c_a=0)$ | $\mathbb P(c_a=1)$ | $\mathbb E c_a$ | $\mathbb E E_k/\mathbb E N^{\mathrm{pp}}$ | $\mathbb E E_k/\mathbb E\sum_a c_a$ |
|:--|--:|--:|--:|--:|--:|
| $k=256,\ \ell=4$ | 0,527 | 0,372 | 0,603(12) | 0,747(10) | 1,22(2) |
| $k=256,\ \ell=16$ | 0,569 | 0,361 | 0,514(11) | 0,576(9) | 1,10(1) |
| $k=512,\ \ell=16$ | 0,566 | 0,350 | 0,535(11) | 0,567(9) | 1,07(1) |
| $k=1024,\ \ell=16$ | 0,566 | 0,356 | 0,528(12) | 0,551(10) | 1,05(1) |
| $k=256,\ \ell=64$ | 0,605 | 0,330 | 0,470(12) | 0,506(9) | 1,10(1) |
| $k=256,\ \ell=128$ | 0,603 | 0,339 | 0,463(18) | 0,501(16) | 1,14(2) |
| modelo libre | 0,6115 | 0,3307 | 0,4562 | $(\kappa_\infty=0{,}4562)$ | (1) |

**Tabla 2:** El costo local $c_a$ de las filas omitidas (Lema 6) y el costo de OSBD. Las tres primeras columnas son sobre filas centrales (1250 a 4200 por corrida). El error estándar de $\mathbb P(c_a=0)$ es 0,008–0,014. En todas las filas omitidas centrales, $c_a=\min(c_a^-,c_a^+)$ y $c_a\ge0$, sin excepciones. Las dos últimas columnas son sobre todo el sistema. En ellas $E_k=L-h_F$ con la convención de `npp.c` (cadenas sin saltos que terminan en la fila $k$), así que incluyen el costo de llegar a la fila $k$. El exceso de $\mathbb E E_k$ sobre $\mathbb E\sum c_a$ baja con $k$ (1,10; 1,07; 1,05 con $\ell=16$ y $k=256$, 512, 1024), lo que indica que es en buena parte de borde. La fila del modelo libre es exacta (Teorema 12); entre paréntesis, los valores a los que tenderían los cocientes si valieran las Conjeturas 18 y 22 (conjetural).

Las Tablas 1 y 2 apoyan lo siguiente: cerca de una fila omitida, el entorno visto desde $\sigma_a$ se parece cada vez más, al crecer $\ell$, a dos copias independientes del modelo libre condicionado. La Tabla 3 agrega tres hechos. Primero, una racha larga pierde por fila mala un poco menos que una de largo uno (2,9–3,2 frente a 3,1–3,2; en promedio 0,10(2) menos): la Observación 4 no esconde un costo de otro orden. Segundo, la parte de la pérdida que viene de rachas largas baja con $\ell$ (0,44; 0,30; 0,17; 0,11; exponente efectivo 0,67(4)). Tercero, los datos son compatibles con que $C_P$ dependa de $\ell$ y no de $k$: con $\ell=32$ vale 3,68(5) con $k=256$ ($\Lambda=14{,}6$) y 3,68(7) con $k=2436$ ($\Lambda=19{,}1$). Sobre la recta crítica baja de 4,20 a 3,68 mientras $\Lambda$ crece un 41%; el logaritmo de (1) no aparece.

Las Tablas 4 y 5 comparan con el modelo local estacionario. En la Tabla 4 el modelo se evalúa con el largo de cada lado, que con $k=256$ va de unos $20\ell$ a más de $200\ell$ en las filas centrales. Con $k=256$, el punto a punto queda por debajo del modelo hasta un 3,5% en cada lado y hasta un 7% en $\mathbb P(O_a)$, más cuanto mayor es $\ell$, y la media de Palm de $Z_a$ queda entre un 0,4 y un 0,6% por debajo. Con $k=1024$ las diferencias son de a lo sumo un 2% en la omisión y un 0,3% en la media de Palm, compatibles con cero: los errores son de un 1,3 a un 3,3% en la omisión. Esto es compatible con la Conjetura 17, que es un límite en $k$ con $\ell$ fijo, pero 40 réplicas no alcanzan para medir la tendencia con precisión: con $\ell=16$, la diferencia en $\mathbb P(O_a)$ pasa de $-6{,}4(1{,}5)\%$ a $-2{,}0(3{,}3)\%$. La tendencia más clara es la de la media de Palm con $\ell=4$, que pasa de $-0{,}6(0{,}2)\%$ a $0{,}0(0{,}2)\%$. La frecuencia realizada de omisiones coincide con $\mathbb E[p^-p^+]$ dentro de dos errores estándar, como pide el Lema 1 (los cocientes van de 0,95 a 1,07). La distribución de $R^+$ es compatible con la del modelo estacionario (Tabla 5). En las corridas con horizonte $30\ell$, el máximo de $R^+$ entre las filas con al menos 40 sobrevivientes, que llevan el 97,5, el 92,8 y el 85,0% del peso de Palm, es 9,9, 8,3 y 8,5 para $\ell=4$, 16, 64; en las demás filas la estimación de $R^+$ tiene mucho ruido y llega a 15, con uno a siete sobrevivientes. En las corridas sin corte, con 200 muestras por lado, hay una fila bien estimada con $R^+=11{,}3$ (99 sobrevivientes), de peso de Palm chico ($p^-=0{,}01$). $R^+$ no crece cuando $p^+$ es chica: su media es 4,0 a 4,4 en los entornos con $p^+<0{,}05$ y 4,7 a 4,9 en los entornos con $p^+>0{,}4$. Tampoco depende de $p^-$, y $\mathbb E[p^-p^+]$ y $\mathbb E p^-\mathbb E p^+$ difieren en menos de un 2%. Con $k=256$ y $\ell=16$ la diferencia, $-1{,}8\%$, es significativa (tres errores estándar): hay una correlación negativa débil entre los dos lados, que con $k=1024$ desaparece (diferencias de menos de un 0,5%). El costo local y $\mathbb P(c_a=0)$ de la Tabla 2 coinciden con $\kappa_D$ y $1-q_1$ (Observación 16(iii)) dentro de dos errores estándar: con $\ell=4$, 16 y 64, $\mathbb E c_a$ vale 0,603(12); 0,514 a 0,535; 0,470(12), frente a $\kappa_D=0{,}595$; 0,527; 0,492, y $\mathbb P(c_a=0)$ vale 0,527; 0,566 a 0,569; 0,605, frente a $1-q_1=0{,}531$; 0,568; 0,589.

| $k$ | $\ell$ | $\Lambda$ | $\mathbb P(e\ge2)$ | pérdida, $e=1$ | pérdida/fila mala, $e\ge2$ | fracción en $e\ge2$ | $C_P$ |
|--:|--:|--:|--:|--:|--:|--:|--:|
| 256 | 16 | 13,9 | 0,249(8) | 3,13(4) | 3,02(5) | 0,44(1) | 3,97(6) |
| 256 | 32 | 14,6 | 0,158(6) | 3,17(4) | 3,11(7) | 0,30(1) | 3,68(5) |
| 256 | 64 | 15,2 | 0,088(5) | 3,17(4) | 3,14(9) | 0,17(1) | 3,44(5) |
| 256 | 128 | 15,9 | 0,056(7) | 3,24(6) | 3,16(18) | 0,11(1) | 3,40(7) |
| 256 | 11,8 | 13,6 | 0,300(7) | 3,08(4) | 2,91(4) | 0,52(1) | 4,20(5) |
| 512 | 16 | 15,2 | 0,237(8) | 3,11(4) | 2,96(5) | 0,42(1) | 3,91(5) |
| 1024 | 21,8 | 16,9 | 0,217(8) | 3,23(5) | 3,17(7) | 0,40(1) | 4,00(7) |
| 1448 | 25,4 | 17,8 | 0,182(6) | 3,16(4) | 3,06(7) | 0,33(1) | 3,75(5) |
| 2048 | 29,6 | 18,6 | 0,165(6) | 3,20(4) | 3,17(6) | 0,31(1) | 3,76(4) |
| 2436 | 32 | 19,1 | 0,150(9) | 3,18(5) | 3,03(9) | 0,28(2) | 3,68(7) |
| modelo libre | | | — | $1+\sqrt{5}=3{,}236$ | — | — | — |

**Tabla 3:** Rachas largas y $C_P$ (pérdida central por fila omitida central). Arriba, $k=256$; abajo, la recta crítica $\ell=k^{4/9}$ (700, 400, 150, 200, 200 y 60 réplicas). $\mathbb P(e\ge2)$ es la fracción de rachas centrales de largo $\ge2$; «pérdida, $e=1$» es la pérdida media de una racha de largo uno ($X_a-1$, Lema 3); «pérdida/fila mala» es la pérdida total de las rachas largas dividida por su número de filas malas; «fracción» es la parte de la pérdida central que viene de rachas largas. Con $k=256$, $\mathbb P(e\ge2)\propto\ell^{-0{,}73(4)}$ para $\ell\ge16$ ($\chi^2=1{,}8/2$). Errores por bootstrap sobre réplicas (`an_rachas.py`).

| $\ell$ | $k$ | omisión de un lado, modelo | $\mathbb E p^+$ | $\mathbb E p^-$ | $\mathbb P(O_a)$, modelo | $\mathbb E[p^-p^+]$ | media de Palm de $Z_a$, $\mathbb E^\phi[X]$ | p. a p. |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 4 | 256 | 0,3348 | 0,3360(26) | 0,3343(20) | 0,1121 | 0,1117(14) | 4,753 | 4,726(10) |
| 4 | 1024 | 0,3337 | 0,3358(53) | 0,3356(42) | 0,1114 | 0,1129(32) | 4,753 | 4,754(10) |
| 16 | 256 | 0,2009 | 0,1971(18) | 0,1952(16) | 0,0404 | 0,0378(6) | 4,481 | 4,463(10) |
| 16 | 1024 | 0,2002 | 0,2001(36) | 0,1972(38) | 0,0401 | 0,0393(13) | 4,481 | 4,468(12) |
| 64 | 256 | 0,1116 | 0,1091(18) | 0,1079(17) | 0,0125 | 0,0116(4) | 4,354 | 4,331(18) |

**Tabla 4:** La omisión y la media de Palm: el modelo local estacionario frente al punto a punto (filas centrales; la supervivencia se exige en todo el lado, como en la omisión real). Modelo: $\mathbb E[\omega_D(t-\sigma_a)]=\mathbb E[\omega_D(\sigma_a)]$ y $\mathbb E[\omega_D(\sigma_a)\,\omega_D(t-\sigma_a)]$, promediados sobre los $\sigma_a$ de las corridas (Observación 16(ii); con horizonte infinito serían $1/(1+D)$ y $p$), y $\mathbb E^\phi[X]$ (Teorema 15). Punto a punto: $p^\pm=\mathbb P(O_a^\pm\mid\eta^{-a})$ y $m^+=\mathbb E[Z_a\mathbf{1}_{O_a^+}\mid\eta^{-a}]$, estimadas en cada fila central con 200 muestras de la fila $a$ por lado (`quenched.c`; 300, 40, 300, 40 y 100 réplicas); $\mathbb P(O_a)=\mathbb E[p^-p^+]$ por el Lema 1, y la media de Palm es $\sum p^-m^+/\sum p^-p^+$. La frecuencia realizada de filas omitidas es 0,1076(17); 0,1099(22); 0,0387(11); 0,0416(17); 0,0108(10). Errores por bootstrap sobre réplicas (`an_finito.py`).

| $\ell$ | modelo estacionario 50% | 90% | 99% | 99,9% | punto a punto 50% | 90% | 99% | 99,9% |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 4 | 4,65 | 5,85 | 7,14 | 8,33 | 4,63 | 5,84 | 7,06 | 8,29 |
| 16 | 4,38 | 5,54 | 6,70 | 7,73 | 4,38 | 5,55 | 6,82 | 8,02 |
| 64 | 4,26 | 5,41 | 6,74 | 7,96 | 4,29 | 5,43 | 6,64 | 8,49 |

**Tabla 5:** Cuantiles de la razón de Palm en el entorno fijo, $R^+=m^+/p^+$, con el peso de Palm del entorno ($p^-p^+$ en el punto a punto, $p^+$ en el estacionario). Modelo estacionario: 20 000, 20 000 y 10 000 entornos, con el par condicionado a no cruzarse nunca y horizonte $100\ell$ (`estacionario_q.c`); su media de Palm es 4,745(8); 4,477(8); 4,346(12), y su $\mathbb E p^+$ coincide con $\mathbb P^{h_2}(S_{100\ell})$ de la Observación 16(ii) dentro de dos errores estándar. Punto a punto: $k=256$, horizonte $30\ell$ y 400 muestras de la fila $a$ por lado (300, 200 y 100 réplicas; su media de Palm es 4,720(8); 4,477(12); 4,368(20)). Con horizonte $100\ell$, los cuantiles de 50 y 90% cambian a lo sumo en 0,04, y los de 99 y 99,9% hasta en 0,5, dentro de uno o dos errores estándar.

**Conjetura 18** (equilibrio de Palm en el límite diluido). Sean $t,k,\ell\to\infty$ y $\epsilon k\le a\le(1-\epsilon)k$. Condicionalmente a $O_a$, y para cada $H$ fijo, los procesos $(P^-,Q^-,N^-)$ y $(P^+,Q^+,N^+)$ restringidos a $[0,H]$ convergen en ley a dos copias independientes del modelo libre bajo $\mathbb P_h$.

La conjetura da $\mathbb E[X_a\mid O_a]\to2+\sqrt{5}$, $\mathbb E[c_a\mid O_a]\to\kappa_\infty$ y $\mathbb P(c_a=0\mid O_a)\to(1+s)/(2+s)$ si se le agregan integrabilidad uniforme y la localización de los tiempos que intervienen ($\rho_a-\sigma_a$ y los mínimos de $c_a^\pm$) en una ventana $[0,H]$. Es la versión, para las omisiones de LPP, del equilibrio local de Palm que [3, §4.9] llama (P3b), ahora con un objeto límite explícito. La heurística es la de [1, Obs. 4.4]: la elección del maximizador ordena $Q\le P$, la omisión agrega $T_NQ\le P$, y en un horizonte largo las dos juntas son la supervivencia de la cadena matada. Para el modelo libre mismo esto ya es un teorema: condicionar a sobrevivir hasta $H\to\infty$ da $\mathbb P^h$ (Teorema 10(c)), con probabilidad de orden $1/H$ como en [1, Lema 7.2]. Lo conjetural es la comparación del entorno punto a punto con el modelo libre.

<a id="sec-7"></a>

## 7. El umbral sin logaritmo

**Hipótesis 19** (cota de Palm). Fijemos $c_*$ con $b_{c_*+1}>33/2$, como en [Esc]. Hay una constante $C_P$ tal que, a lo largo de las sucesiones consideradas,

$$
\mathbb E[(L-W(u))\mathbf{1}_{\mathcal A}]\le C_P\,\mathbb E N^{\mathrm{pp}}+o(\sigma_{t,k}),
$$

donde $u$ es la reparación de la cadena canónica y $\mathcal A=G_w\cap\{\max_j e_j<c_*\}$ es el evento regular de [1, §12.5].

En [Esc, §1] esta cota vale con $C_P$ reemplazado por $3C_{\mathrm{sc}}c_*^2w$: es la versión con $N^{\mathrm{pp}}$ de [1, (12.6)], que está escrita con $N_0$. El factor $w=C_0\Lambda$ es el único origen del logaritmo de (1) ([Rev, §1]). Numéricamente, $C_P\approx4$ y no crece con $\Lambda$ (Tablas 1 y 3).

**Teorema 20** (condicional a la Hipótesis 19). Supongamos la Hipótesis 19. Para toda sucesión con $k\to\infty$ y $k^{2/3}\ell^{-3/2}\to0$ (es decir, $k=o(t^{9/13})$),

$$
\frac{\mathbb E E_k}{\sigma_{t,k}}\to0,\qquad
\sup_{G\in\mathcal I}\frac{|L-h_G|}{\sigma_{t,k}}\to0\ \text{ en probabilidad},\qquad
\frac{h_G-t-2\sqrt{tk}}{\sigma_{t,k}}\Rightarrow\mathrm{TW}_{\mathrm{GUE}},
$$

uniformemente en $G\in\mathcal I$. Es el Teorema 1 de [Esc] sin el logaritmo de (1).

*Demostración.* Como en [Esc] y en [Rev, §1], basta tratar subsucesiones con $\log k/\log t\to a'$. Si $0<a'<9/13$, [1, (12.6)] y [1, Teo. 3.1] dan $\mathbb E E_k=o(\sigma_{t,k})$; el caso $a'=0$ está tratado en [Rev, §1]. Si $a'=9/13$, la Hipótesis 19 y el control del evento excepcional de [Esc] dan

$$
\mathbb E E_k\le C_P\,\mathbb E N^{\mathrm{pp}}+o(\sigma_{t,k})+O(kt)\,\mathbb P(\mathcal A^c)^{1/2}.
$$

La condición $b_{c_*+1}>33/2$ hace el último término $o(1)$, porque $kt=\ell^{11/2+o(1)}$. Por la cota de un bloque [Esc, (3)], $\mathbb E N^{\mathrm{pp}}\le C\,k/\ell+C\Lambda^B(\sqrt{k}+k^{2/3}\ell^{-1/2}+1)$. Con $\ell=k^{4/9+o(1)}$ y $\sigma_{t,k}=k^{5/9+o(1)}$, el segundo término es $o(\sigma_{t,k})$, y el primero también, porque $(k/\ell)/\sigma_{t,k}=k^{2/3}\ell^{-3/2}\to0$. (También sirve [Esc, (2)], pero depende de la estimación de energía de [2].) Así $\mathbb E E_k=o(\sigma_{t,k})$. El resto es igual que en [Esc]: [1, Teo. 3.3] para pasar a todo $G\in\mathcal I$, y el límite TW de $L$. $\square$

*Observación 21.* El Teorema 2 de [Esc] (convergencia uniforme en compactos) usa el Teorema 1 en los subrectángulos de la malla y en la tightness del Lema 1 de [Esc], caso $a'=9/13$. Esos subrectángulos son menos críticos que el rectángulo completo. Si la Hipótesis 19 vale uniformemente en ellos, el Teorema 2 de [Esc] se extiende de la misma manera a $k=o(t^{9/13})$.

**Qué pide la hipótesis.** Por el Lema 3 y el Corolario 5, para las omisiones aisladas la Hipótesis 19 se reduce a $\sum_a\mathbb{E}[X_a\mathbf{1}_{O_a}]\le C\,\mathbb{E}N^{\mathrm{pp}}$, con $\mathbb{E}[X_a\mathbf{1}_{O_a}\mid\eta^{-a}]=\mathbb{P}(O_a^-\mid\eta^{-a})\,\mathbb{E}[X_a\mathbf{1}_{O_a^+}\mid\eta^{-a}]$. Dado $\eta^{-a}$, los perfiles $P^+$ y $Q^+$ están fijos y sólo $N^+$ es aleatorio. Siempre vale $X_a\le Z_a=1+P^+(\rho_a-\sigma_a)$: anteponer las marcas de la fila $a+1$ en $[\sigma,\sigma+u]$ a una cadena máxima de $(\sigma+u,t]$ da $Y^{(a+1)}([\sigma,\sigma+u])\le B(\sigma-)-B(\sigma+u)$ (con igualdad en el caso del Lema 3). Con $\rho=\rho_a-\sigma_a$, que tiene ley exponencial, y $\Pi(u)=\mathbb{P}(O_a^+\mid\eta^{-a},\rho=u)$,

$$
\mathbb{E}[X_a\mathbf{1}_{O_a^+}\mid\eta^{-a}]
\le\int_0^{t-\sigma}e^{-u}(1+P^+(u))\Pi(u)\,du,\qquad
\mathbb{P}(O_a^+\mid\eta^{-a})=\int_0^{t-\sigma}e^{-u}\Pi(u)\,du+e^{-(t-\sigma)},
$$

salvo el término de borde en el que la fila $a$ no tiene marcas después de $\sigma$. En $u$ el estado pasa a $(1,P^+(u)-Q^+(u)-1)$, y $\Pi(u)$ es la supervivencia desde ahí en el entorno fijo. La hipótesis pide que, bajo la medida $e^{-u}\Pi(u)\,du$ normalizada, $P^+(u)$ tenga media acotada, en promedio sobre $\eta^{-a}$ con el peso de Palm $\mathbb{P}(O_a\mid\eta^{-a})=\mathbb{P}(O_a^-\mid\eta^{-a})\,\mathbb{P}(O_a^+\mid\eta^{-a})$. En el modelo libre, promediando también sobre $P$ y $Q$ y con horizonte largo, $\Pi(u)$ es proporcional a $h(1,J(u-)-1)=J(u-)(J(u-)+3)$ (Teorema 10), y la media es $\mathbb{E}_h X=2+\sqrt{5}$ (Teorema 8).

Las rachas largas también hay que acotarlas: la Observación 4 las reduce a marcas recogidas en filas malas y a un atraso acumulado, y la Tabla 3 muestra que pierden un poco menos por fila mala que las de largo uno. La cota de bloque de [1, Prop. 12.4] no alcanza: con $c_*=2$ exige $b<b_3=1/4$ y trae un factor $t$. En el punto a punto, $R^+=m^+/p^+$ (sección 6) es exactamente esa media, con $Z_a$ en lugar de $X_a$, y la numérica dice que está acotada y que su ley es compatible con la del modelo estacionario (cuantil 99,9% entre 7,7 y 8,6).

<a id="sec-8"></a>

## 8. La ventana crítica

**Conjetura 22** (ventana crítica). *Si $k/t^{9/13}\to\beta\in(0,\infty)$, entonces $E_k/(kp)\to\kappa_\infty$ en probabilidad y*

$$
\frac{h_G-t-2\sqrt{tk}}{\sigma_{t,k}}\Rightarrow\mathrm{TW}_{\mathrm{GUE}}-\kappa_\infty\beta^{13/6},
\qquad \kappa_\infty=\frac{12\pi}{27\sqrt{3}+2\pi(3\sqrt{5}-1)}=0{,}45623\ldots,
$$

*uniformemente en $G\in\mathcal I$. Si $k/t^{9/13}\to\infty$ con $k\le t^{1-\delta}$ para algún $\delta>0$, entonces $(h_F-t-2\sqrt{tk})/\sigma_{t,k}\to-\infty$ en probabilidad.*

**Reducción.** Dados [1, Teo. 3.3] y el límite TW de $L$, la primera parte equivale a $E_k/\sigma_{t,k}\to\kappa_\infty\beta^{13/6}$ en probabilidad, porque $kp/\sigma_{t,k}\to\beta^{13/6}$: $k^{2/3}\ell^{-3/2}=k^{13/6}t^{-3/2}$ y $p\ell\to1$. La segunda parte se sigue de $E_k\ge(\kappa_\infty-\varepsilon)kp$ con probabilidad que tiende a uno. Con eso, $9/13$ sería un umbral exacto del centrado explícito, con una transición: TW por debajo, TW desplazado en la ventana y escape por encima.

**Qué haría falta.** Tres piezas.

1. La Conjetura 18, con los agregados de la sección 6, que da $\mathbb{E}[c_a\mid O_a]\to\kappa_\infty$.
2. La aditividad $E_k=\sum_a c_a+o_P(kp)$, sumando sobre las filas omitidas. Hay una cota inferior trivial: $E_k\ge c_a$ para cada fila omitida que atraviesa la cadena plana óptima, porque esa cadena tiene una marca en cada fila que atraviesa. Para la cota superior, la idea es reparar cada omisión aislada de la manera óptima, pero no lo hice. Numéricamente, $\mathbb{E}E_k/\mathbb{E}\sum c_a$ baja hacia uno al crecer $k$ (Tabla 2).
3. Una ley de grandes números para $\sum_a c_a$, una suma de funcionales locales en puntos ralos.

La parte difícil es la cota inferior del punto 2: que toda cadena sin saltos pague, en el orden, la suma de los costos locales. Una advertencia: con los exponentes medidos en las notas sobre la Conjetura A, las cotas de influencia no dan $\operatorname{Var}E_k=o((kp)^2)$ en $a=9/13$. Esos exponentes son $\sum_r\mathbb{E}d_r^2\approx0{,}4\,k^{4/3}\ell^{-1/3}$ para Efron–Stein por filas y $\mathbb{E}\int(D_xE_k)^2dx\approx k^{1{,}2}\ell^{-0{,}15}$ para Poincaré; con $\ell=k^{4/9}$ dan $k^{1{,}19}$ y $k^{1{,}13}$, contra $(kp)^2\approx k^{1{,}11}$. La concentración relativa tendría que venir de la estructura local.

**Numérica.** En las filas omitidas centrales, $\mathbb{E}c_a$ vale 0,603; 0,514; 0,470; 0,463 con $k=256$ y $\ell=4,\ 16,\ 64,\ 128$ (Tabla 2), y se acerca a $\kappa_\infty=0{,}456$. El cociente global $\mathbb{E}E_k/\mathbb{E}N^{\mathrm{pp}}$ (0,75; 0,58; 0,51; 0,50) mezcla ese costo local con efectos de borde y de racimos de omisiones ($\mathbb{E}E_k/\mathbb{E}\sum c_a=1{,}05$–$1{,}22$). Por eso, con $k=256$, no es una medida limpia de $\kappa_\infty$. Ajusté $\kappa+c'\ell^{-\gamma}$ a ese cociente con los siete valores de $\ell$ entre 4 y 128 de las corridas de reparación con $k=256$ (`an_palm_salida.txt`). Con $\gamma$ libre da $\kappa=0{,}467(17)$ y $\gamma=0{,}67(10)$, con $\chi^2=1{,}8/4$. Con $\gamma=1/2$ fijo da $\kappa=0{,}430(8)$, con $\chi^2=5{,}1/5$. Una ley de potencias pura queda descartada ($\chi^2=39/5$). Los ajustes no deciden el valor límite; la comparación directa es la del costo local. Sobre la recta crítica, $\mathbb{E}E_k/\mathbb{E}N^{\mathrm{pp}}$ vale 0,548; 0,539; 0,549 con $k=1448,\ 2048,\ 2436$.

<a id="sec-9"></a>

## 9. Qué falta y cómo atacarlo

1. **La Hipótesis 19.** Para las omisiones aisladas basta acotar la media de Palm de $R^+$: $\sum_a\mathbb{E}[p^-m^+]\le C\sum_a\mathbb{E}[p^-p^+]$, con la notación de la sección 6. Veo dos vías.

   (a) *En el entorno fijo.* Probar $R^+\le C$ fuera de un conjunto de entornos de peso de Palm pequeño, y acotar aparte la contribución de $p^-m^+$ en ese conjunto. Por la fórmula de la sección 7, $R^+$ es, salvo el término de borde, la media de $1+P^+(u)$ bajo la medida $e^{-u}\Pi(u)\,du$ normalizada, y hay que ver que esa medida no se concentra en $u$ grandes. Heurísticamente, eso sólo pasa si $P^+-Q^+$ se queda chica durante mucho tiempo mientras $P^+$ crece, porque entonces el salto de la fila $a$ tiene que esperar, o si $P^+$ crece mucho más rápido que la tasa típica. Bajo $\mathbb{P}^{h_2}$, que $P-Q$ se quede debajo de un nivel $c$ durante un tiempo $u$ tiene probabilidad que decae exponencialmente en $u/c^2$. En el punto a punto falta controlarlo de manera uniforme, con una desigualdad de Harnack de frontera para la cadena matada en el entorno fijo. Numéricamente, el máximo de $R^+$ entre las filas con al menos 40 sobrevivientes es 11,3, y su cuantil 99,9% con el peso de Palm está entre 7,7 y 8,6 (sección 6).

   (b) *Anillada, condicional a los datos del maximizador.* Por la simetría $(s,i)\mapsto(t-s,k+1-i)$, el último maximizador de un entorno es el primero del entorno reflejado, con pasado y futuro intercambiados. Así [1, Prop. 8.2] describe los datos en $\sigma_a$: dados $V^\pm$, los dos lados son puentes ordenados independientes y $N^\pm$ es de Poisson. Fijemos una ventana $[0,H]$ con $H\asymp\ell$. Para el numerador, [1, Lema 7.1] acota la densidad de la restricción a $[0,H]$, respecto de dos Poisson independientes de tasas $n/T$ y $n'/T$, por $C\,\mathbf{1}\{P\ge Q\}(P(H)-Q(H)+1)(n+1)/(n-P(H)+1)$. En $\{\rho\le H\}$ queda $\mathbb{E}[(P(H)-Q(H)+1)\,X\,\mathbf{1}_{\{\rho\le H\}\cap S_H}]$, que se escribe con tres paseos ordenados por la cuenta del Teorema 14 (propiedad de Markov en $\rho$ y dato inicial $F(i,j)=i+j+1$); el caso $\rho>H$ se acota aparte, con la cola exponencial de $\rho$. Con tasas iguales, Karlin–McGregor da el orden $H^{-1/2}$. Con tasas que difieren en $O(1/D)$ y $H\lesssim\ell$ debería seguir valiendo, y con las tasas $(\mu,1,\mu)$ el Teorema 15 da el límite $(1-r)\mathbb{E}^{\phi}[X]\approx4{,}4/(1+D)$ cuando $H\gg\ell$. Esto evitaría la pérdida de Hölder que en [1, Prop. 7.3] deja $\kappa<1/2$; no lo verifiqué en el contexto de [1]. Para el denominador hace falta la cota inferior correspondiente: que la densidad de los puentes ordenados sea también $\ge c(P(H)-Q(H)+1)$ en los estados típicos (teorema de votación) y que la supervivencia más allá de $H$ tenga probabilidad acotada por abajo, como en el modelo estacionario, donde desde $x$ vale $\phi_\mu(x)/((1-r)h_2(x))$. Esto daría $\mathbb{E}[Z_a\mathbf{1}_{O_a}\mid V^\pm]\le C\,\mathbb{P}(O_a\mid V^\pm)$ para los $V^\pm$ típicos. Los atípicos se controlan con las colas de [1] si su probabilidad es $o(p)$.

   Las rachas largas hay que acotarlas aparte, con la Observación 4; la Tabla 3 muestra que pierden un poco menos por fila mala que las de largo uno.

2. **La Conjetura 17.** Es ahora el objetivo central del lado del modelo: da $\mathbb{P}(O_a)\to p$, las medias de Palm y $\kappa_D$ a $\ell$ fijo, y sugiere la Conjetura 18 cuando $\ell\to\infty$. El lado del modelo está resuelto (Teorema 15). Falta la convergencia local de los perfiles vistos desde $\sigma_a$: que los puentes de [1, Prop. 8.2] se vean, en ventanas largas frente a $\ell$, como dos Poisson de tasa $1+1/D$ condicionados a no cruzarse. Es la dominación estacionaria de [1, Prop. 6.2] sin la pérdida $\delta=K_*\sqrt{w/\ell}$, en forma de límite local.

3. **La ventana crítica.** La aditividad y la ley de grandes números de la sección 8.

**Código.** En `simulaciones_OSBD.zip`, carpeta `codigo/escala_critica/palm/`:

- `repair.c`, `run_palm.sh`, `run_critica.sh`, `an_palm.py` y `an_rachas.py`: la reparación y las Tablas 1 y 3.
- `bf_factorizacion.py` y `bf_revision.py`: las fuerzas brutas del Lema 1.
- `ley_X.py`: armonicidad de $h$, y ley y momentos de $X$ con aritmética exacta y `sympy`.
- `modelo_libre.py`: la ley de $X$ por recursión.
- `supervivencia.py`: las identidades del Teorema 10(a) con aritmética exacta, la constante $c$ y la asintótica.
- `kappa_cerrada.py`: $g=1-s$, la identidad de Dynkin, la fórmula de $q_r$ y la de $\kappa_\infty$.
- `kappa_exacta.py`, `richardson.py` y `kappa_libre.py`: $\kappa_\infty$ por sistema lineal, extrapolación y Monte Carlo (versión 1).
- `localcost.c`, `run_localcost.sh` y `an_localcost.py`: el costo local y la Tabla 2.
- `deriva_libre.py`: las identidades del Teorema 14 con aritmética exacta, y $\mathbb{E}[X\mid S_H]$ por programación dinámica.
- `deriva_kappa.py`: $\kappa_D$ y $1-q_1$ con horizonte creciente (Observación 16(iii)).
- `deriva_exacta.py` y `serie_EX.py`: armonicidad y positividad de $\phi_\mu$, $\mathbb{E}^{\phi}[X]$ frente a la programación dinámica y su desarrollo en $1/D$, y $\mathbb{P}^{h_2}(S_t)\to1-1/\mu$.
- `deriva_omision.py`, `deriva_corte.py` y `deriva_borde.py`: $\omega_D(H)\to1/(1+D)$, las probabilidades por lado con horizonte $100\ell$ y la tabla de $\omega_D(T)$ que usa la Tabla 4.
- `quenched.c`, `run_quenched.sh`, `run_quenched_cap100.sh` y `an_quenched.py`: la razón de Palm en el entorno fijo del punto a punto, con corte en el horizonte.
- `run_finito.sh` y `an_finito.py`: las corridas sin corte y la Tabla 4.
- `estacionario_q.c` y `run_estacionario.sh`: la misma razón en el modelo estacionario.
- `an_comparacion.py`: la Tabla 5 y los valores con corte de la sección 6.
- `revision_v3/`: los scripts del revisor independiente de esta versión, con código propio.

Cada programa va con su salida.
