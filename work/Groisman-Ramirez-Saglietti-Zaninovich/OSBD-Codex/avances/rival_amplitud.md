# Amplitud completa y candidatos cercanos en presencia de un rival

**Resultado bajo (CU).** Se retira el recorte de la ganancia de [rival_movil.md](rival_movil.md) §1 y se admite que el candidato observado sólo esté cerca del máximo. La prueba liga dos estimaciones relativas. Se proyectan los sucesos raros de la máscara hasta un tiempo en que se conservan el candidato y su rival. Para la estimación inversa se usa la contracción de [objetivo.md](objetivo.md) §15 con un factor adicional en la máscara que registra la existencia del rival. Se conserva el orden $1/t$ en segunda norma al cuadrado. No se obtiene una mejora de la potencia de presión de partida.

## 1. Enunciado y normas

Tomamos las escalas de [rival_movil.md](rival_movil.md) §1 bajo (CU), para el fallo de una potencia o para una cota de presión de partida. En ambos casos $P\asymp\sqrt{tH}$, $H^2=o(t)$, $t\le H^3$. El directo $h$ y la máscara $b$ son los perfiles **enteros independientes** en la ley ordinaria del mismo período, de torsiones $-Pr$ y $Pr$. Los márgenes de pendiente y la uniformidad local son los del §1 citado. Sea
$$
S_i=h_i+b_i,\quad M=\max_j S_j,\quad
p_i=[1+\max(h_i,h_{i-1})+b_i-M]^+,\quad u_i=\mathbb E_b p_i,\quad
\|q\|^2=\mathbb E_h\sum_i q_i(h)^2.
$$
La letra $R$ denota aquí una distancia **entera** $1\le R\le \lfloor P/2\rfloor$. Definimos
$$
M_{i,R}=\max_{j:\,d_P(i,j)\ge R} S_j,\qquad
L_{i,R}=M-M_{i,R}.
$$

**Teorema.** Para cualquier $a,z,y\ge0$, con constantes uniformes en las escalas indicadas y algún $c>0$,
$$
\boxed{\begin{aligned}
\left\|\left(\mathbb E_b[p_i\mathbf1_{\{p_i>a,\, L_{i,R}\le z\}}]\right)_i\right\|
&\le C e^{-c a}\frac{P(1+z)}{R\sqrt t},\\
\left\|\left(\mathbb P_b\{M-S_i\le y,\ L_{i,R}\le z\}\right)_i\right\|
&\le C_\theta e^{\theta y}\frac{P(1+z)}{R\sqrt t}\qquad(\theta>0).
\end{aligned}}
\tag{RivalCompleto}
$$
Se admite cualquier potencia positiva fija de $p_i$ en la primera línea cambiando las constantes, por suma sobre las amplitudes enteras y disminuyendo la tasa exponencial. No se afirma aquí una pérdida polinómica en $y$.

Fijamos $0<\lambda\le1$, $\theta>0$ y escribimos
$$
Z_{i,R}=\exp\{\theta(S_i-M)-\lambda L_{i,R}\},\quad
w_{i,R}=\mathbb E_b Z_{i,R},\quad
u_{i,R}=\mathbb E_b[p_i e^{-\lambda L_{i,R}}].
$$
A período, pendiente y parámetros fijos sea
$$
\mathcal W=\max_R\frac{\lambda R\sqrt t}{P}\|w_R\|,\qquad
\mathcal U=\max_R\frac{\lambda R\sqrt t}{P}\|u_R\|.
$$
Son cantidades finitas. Los radios $R\le P^{1/10}$ contribuyen a las dos a lo sumo $C_\theta$, porque por (CercaDos) y la cota final de [rival_movil.md](rival_movil.md) §4,
$$
\|w_R\|+\|u_R\|\le C_\theta\|u\|\le C_\theta H/\sqrt t,
\qquad H\le C P^{2/3}.
$$
Los períodos acotados se admiten aumentando las constantes, ya que $t$ es a lo sumo polinómico en $P$. En las pruebas de los radios mayores podemos tomar $P$ grande. Todo error $C P^C\exp(-c R^\beta)$ con $\beta>0$ fijo queda uniformemente acotado incluso después de multiplicar por $\lambda R\sqrt t/P$.

## 2. Contracción con un peso para el rival

Mostramos para cada $\theta>0$ fijo y todo $0<\lambda\le1$ que
$$
\mathcal W\le C_\theta(1+\mathcal U).
\tag{ContraRival}
$$
Usamos la construcción de una losa de duración $T\ge1$ de [objetivo.md](objetivo.md) §15. Sean $\omega$ los relojes, $h(s)$ el directo desde $h$ y $b(s)$ la máscara obtenida desde $b(T)$ por las marcas traspuestas de $(s,T]$. La máscara terminal es ordinaria e independiente. Para cada origen $i$ usamos $X_{i,n}=\exp(\theta H_{i,n})$ para el puente de desplazamiento $n$ en toda la losa, con valor cero en falta de acceso. Sean
$$
M_T=M(h(T),b(T))=M(h,b(0)),\qquad
F_{i,R}=\max_{j:\,d_P(i,j)\ge R}(h_j+b_j(0)),
$$
y definamos
$$
B_{i,n}=\mathbb E_{b(T)}\!
 \left[\min\{1,e^{\theta(h_i+b_{i+n}(T)-M_T)}\}
        e^{-\lambda(M_T-F_{i,R})}\right].
$$
La máscara ya se promedió en $B$. Como en (LosaDos), al descomponer el máximo de $b_i(0)$ según el destino,
$$
w_{i,R}\le \sum_{n\ge0}\mathbb E_\omega X_{i,n} B_{i,n},\qquad
0\le X_{i,n}B_{i,n}\le\mathbf1_{\{\text{acceso a }n\}}.
$$

Tomamos $R>P^{1/10}$, $R'=\lfloor R/2\rfloor$. Para $T\le R/64$, salvo un evento $D$ de los relojes de probabilidad $\le C P e^{-cR}$, todo camino desde cualquier origen en la losa avanza menos de $R/8$. Se usa la cadena de primeras marcas, de ley Poisson para cada origen, y unión sobre el período. Esto cubre asimismo todos los prefijos desde cero. En $D^c$ para $n\le R/8$ se tiene
$$
X_{i,n} B_{i,n}\le w_{i+n,R'}(h(T)).
\tag{MoverRival}
$$
En efecto la trayectoria que realiza $F_{i,R}$ llega a un sitio de distancia $\ge R'$ de $i+n$. El máximo remoto en el corte final para ese sitio de prueba es entonces al menos $F_{i,R}$. Además el valor en $i+n$ alcanza $h_i+H_{i,n}+b_{i+n}(T)$, y en acceso el recorte por uno en $B$ es inactivo. Esto prueba (MoverRival).

### 2.1. El denominador y el máximo remoto

En este apartado $T$ y el entero $N$ son fijos. Para $P$ grande, $0\le n\le N<R/8$ y toda $0\le Y_i(\omega)\le L$ que consulte sólo los relojes en $i,\ldots,i+n$,
$$
\left\|\left(\operatorname{Cov}_\omega(Y_i,B_{i,n}\mid h)\right)_i\right\|
\le C_\theta L T(n+1)
   \left(\|u_{R'}\|+C P^{3/2} e^{-cR}\right).
\tag{DenRival}
$$
Se usa (DenDos) de [objetivo.md](objetivo.md) §15.2 con la modificación siguiente. Para una marca insertada en $(j,s)$, $i\le j\le i+n$, salvo que ya haya un camino largo en el **prefijo anterior a $s$**, $F_{i,R}$ no puede aumentar. En efecto un camino desde un origen permitido que aproveche la inserción debería alcanzar $j$ o $j-1$ antes de $s$. Es imposible cuando todos los desplazamientos previos son menores que $R/8$. El fallo del prefijo es medible en los relojes anteriores y su probabilidad es $\le C P e^{-cR}$. En su complemento, antes de insertar,
$$
F_{i,R}\le M_{j,R'}(h(s-),b(s)),
$$
pues en el corte intermedio el camino que alcanza $F_{i,R}$ aún está a distancia $\ge R'$ de $j$.

Al insertar sólo aumenta $M_T$ en los dos factores de $B$ y el módulo de la diferencia del producto es a lo sumo
$$
(\theta+\lambda)e^{-\lambda(M_T-F_{i,R})}
   (M_T^{+j,s}-M_T)
\le(\theta+\lambda)e^{-\lambda L_{j,R'}(h(s-),b(s))}
   p_j(h(s-),b(s)).
$$
Aquí $L_{j,R'}$ tiene su significado de déficit en ese corte. El salto del predictor, al promediar sobre relojes posteriores y máscara terminal, está entonces acotado en módulo por $(\theta+1)u_{j,R'}(h(s-))$ en el acierto del prefijo y por uno en el fallo. Se multiplica por la cota $L$ del salto del otro predictor, que se anula en los demás sitios. Se integra en $s$ y se suma en $j$ como en (DenDos). En el fallo se ha tomado ya la esperanza en el prefijo dado $h$, que conserva la cota de probabilidad porque no usa la entrada. En el resto se aplica Jensen y estacionariedad. Se obtiene (DenRival).

### 2.2. Elección de la losa

Por (Afinidad) de [afinidad.md](afinidad.md) §§1–3 fijamos $T$ tan grande que la suma en $n$ de los cocientes $\mathbb E X_{i,n}/\|X_{i,n}\|_{L^2(\omega)}$ en la recta sea menor que $1/64$. Luego elegimos $N$ tal que $\sum_{n>N}\mathbb P(\mathrm{Pois}(T)\ge n)^{1/2}<1/64$. Para $n\le N$ los puentes en el anillo tienen la ley de la recta si $P$ es grande. Usamos $Y_i=X_{i,n}\wedge L$, $r_L=(\mathbb E_\omega Y_i^2)^{1/2}>0$, y $\overline B_i=\mathbb E_\omega B_{i,n}$. De (DenRival) aplicado a $Y_i^2$ y (MoverRival),
$$
r_L^2\|\overline B\|
\le r_L\|w_{R'}\|+C_{\theta,T,N,L}\big(\|u_{R'}\|+P^{3/2} e^{-cR}\big).
$$
En efecto en $D^c$ se usa $Y_i^2 B_{i,n}\le Y_i w_{i+n,R'}(h(T))$ y Cauchy–Schwarz en los relojes. En $D$ basta la cota $L^2$ y su probabilidad. Se aplica (DenRival) a $Y_i$ y se paga $X_{i,n}>L$ con (MoverRival), Cauchy–Schwarz y la cota por uno en $D$. Resulta
$$
\|(\mathbb E_\omega X_{i,n}B_{i,n})_i\|
\le\left(\frac{\mathbb E_\omega Y_i}{r_L}
+\sqrt{\mathbb P(X_{i,n}>L)}\right)\|w_{R'}\|
+C_{\theta,T,N,L}\big(\|u_{R'}\|+P^{3/2} e^{-cR}\big).
$$
Tomamos $L$ fijo tan grande que la suma de los paréntesis hasta $N$ sea menor que $1/32$. Para $N<n\le R/8$ usamos Cauchy–Schwarz con el indicador de acceso en (MoverRival) y pagamos el fallo por separado. La suma cuesta $\le\|w_{R'}\|/64+C P^{5/2}e^{-cR}$. Para $n>R/8$ se usa la cota directa por la probabilidad de acceso, de suma en norma $\le C\sqrt P e^{-cR}$. Por tanto
$$
\|w_R\|\le \tfrac1{16}\|w_{R'}\|+
 C_\theta(\|u_{R'}\|+P^{5/2}e^{-cR}).
$$
Como $R/R'\le3$, al multiplicar por $\lambda R\sqrt t/P$ y maximizar, incluyendo los radios pequeños de §1, se puede absorber el término en $\mathcal W$. Se obtiene (ContraRival).

## 3. Gradiente de la máscara con un rival

Usamos $G_i=|b_i-b_{i-1}|$. Para $R>P^{1/10}$ y $R'=\lfloor R/2\rfloor$ se cumple, con $c_1,c_2>0$ independientes de $\theta,\lambda$,
$$
\left\|\left(\mathbb E_b[Z_{i-1,R-1}\mathbf1_{\{G_i>z\}}]\right)_i\right\|
\le C e^{-c_1 z}
  \left(\|w_{R'}\|+P^C e^{-c_2 R^{1/2}}\right)
\qquad (z\ge0).
\tag{GradRival}
$$

**Prueba.** Para cualquier evento $E_i$ de los relojes de la máscara de una losa de duración $1\le T\le R/64$ y de auxiliares independientes, con probabilidad $\le\epsilon$ por sitio, se cumple
$$
\left\|\left(\mathbb E_b[Z_{i-1,R-1}\mathbf1_{E_i}]\right)_i\right\|
\le C\big((1+T)\sqrt\epsilon+e^{-cT}\big)\|w_{R'}\|
  +C P^{3/2}e^{-cR}.
\tag{RaroRival}
$$
En efecto usamos la losa de §2 con sitio de prueba $i-1$ y radio inicial $R-1$. En el acierto $D^c$, los representantes de un óptimo desde $i-1$ y de un óptimo remoto tienen distancia final $\ge R'$, porque $R-1-2R/8\ge R'$ para $R$ grande. Por (MoverRival) con ese margen, el costo por desplazamiento es a lo sumo
$$
\min\{\sqrt\epsilon,\sqrt{\mathbb P(\mathrm{Pois}(T)\ge n)}\}\|w_{R'}\|
$$
por Cauchy–Schwarz, tal como en (RaroDos). Se suman hasta $4T$ y luego con la cola de Poisson. Se puede pagar $D$ una sola vez usando $Z\le1$ antes de descomponer en desplazamientos.

Aplicamos la descomposición de excepciones del gradiente en [objetivo.md](objetivo.md) §16.1, obtenida de [multilineas.md](multilineas.md) §10.2 para el reflejado que define $b$. Para $z$ acotado se puede usar directamente $Z_{i-1,R-1}\le Z_{i-1,R'}$. Para $z\ge b_*P$, con el $b_*$ pequeño fijo de esa descomposición, basta la cota absoluta $C\sqrt P e^{-cz}$ por (ExpN). El fallo de encaje con el anillo se paga por el término absoluto $C\sqrt P e^{-c\max(\sqrt P,z)}$. Ambos están cubiertos por (GradRival).

Las demás excepciones, para $z$ grande y $z<b_*P$, son un fallo en una losa de duración $z$ de probabilidad $\le C e^{-cz}$, o fallos de enlaces con duraciones $s_j\le T_j\le L_*s_j$ y probabilidades
$$
\le C(1+s_j)^2\exp(-c s_j a_j^4),\qquad
s_j=L_*^j z,\quad a_j=d_*\vartheta^j,
\quad L_*\vartheta^4\ge2,\quad
\frac{\log(1/\vartheta)}{\log L_*}<1/100 .
$$
Se usan las excepciones dependientes sólo de los relojes indicados y auxiliares, sin requerir el éxito de otros enlaces. Para duraciones $\le R/64$ se aplica (RaroRival). Los términos que multiplican a $\|w_{R'}\|$ son sumables con cota $C e^{-c_1 z}$ por $s_j a_j^4\ge d_*^4 2^j z$. Los errores adicionales $e^{-cR}$ se conservan con un factor polinómico en $P$ y $z\le R/64$. Para duraciones $>R/64$ se usa directamente la probabilidad de cada excepción multiplicada por $\sqrt P$. Cuando es un enlace,
$$
s_j a_j^4\ge c s_j^{24/25} z^{1/25}
\ge c' \max(R^{1/2},z)
$$
por $s_j\ge R/(64L_*)$ y $s_j\ge z$. En el fallo de duración $z>R/64$ basta su propia exponencial. Las sumas de factores polinómicos se admiten en la segunda parte de (GradRival). Esto prueba esa cota, sin pérdida de uniformidad cuando $\lambda$ baja.

## 4. Absorción de las ganancias grandes

Fijamos $0<\theta<c_1/2$ en los resultados anteriores. Para $a\ge2$ y $R>P^{1/10}$,
$$
\left\|\left(\mathbb E_b[p_i\mathbf1_{\{p_i>a\}}e^{-\lambda L_{i,R}}]\right)_i\right\|
\le C e^{-ca}\left(\|w_{R'}\|+P^C e^{-c' R^{1/2}}\right).
\tag{ColaRival}
$$
En efecto $p_i>a$ implica que el nuevo candidato es $1+h_{i-1}+b_i$. En el evento $j<G_i\le j+1$ se tiene $p_i\le j+2$ y $S_{i-1}\ge M-j-2$. Además $G_i>a-1$ y $L_{i-1,R-1}\le L_{i,R}$. Acotamos por
$$
(j+2)e^{\theta(j+2)}
 Z_{i-1,R-1}\mathbf1_{\{G_i>j\}}
$$
y sumamos por (GradRival) en $j\ge\lfloor a-1\rfloor$. Para $R\le P^{1/10}$ basta (AmplitudDos) de [objetivo.md](objetivo.md) §16, con costo $C e^{-ca}\|u\|$. Al multiplicar por $\lambda R\sqrt t/P$ las dos cotas quedan acotadas por $C e^{-ca}(1+\mathcal W)$.

Para la parte recortada en $a$ usamos
$$
e^{-\lambda L_{i,R}}\le\sum_{j=0}^\infty e^{-j}
\mathbf1_{\{L_{i,R}\le(j+1)/\lambda\}}.
$$
Por (RivalMovil), con $\delta=R/(2P)$ para admitir también $R=P/2$,
$$
\left\|\left(\mathbb E_b[(p_i\wedge a)e^{-\lambda L_{i,R}}]\right)_i\right\|
\le C\frac{P}{R\sqrt t}\sum_{j\ge0} e^{-j}
    ((j+1)/\lambda+a)
\le C(1+a)\frac{P}{\lambda R\sqrt t}.
$$
En consecuencia
$$
\mathcal U\le C(1+a)+C e^{-ca}(1+\mathcal W)
\le C(1+a)+C'_\theta e^{-ca}(1+\mathcal U)
$$
por (ContraRival). Se fija $a$ suficientemente grande para absorber la última contribución. Obtenemos $\mathcal U+\mathcal W\le C_\theta$ uniformemente en $0<\lambda\le1$. Al volver a (ColaRival) se conserva $C e^{-ca}$ en la norma normalizada para todo $a\ge2$, y aumentando la constante por la cota de $\mathcal U$ también para $0\le a<2$. La estimación de $\mathcal W$ se extiende ahora a cualquier $\theta>0$ mediante (ContraRival). Tomando $\lambda=1/(1+z)$ y usando la cota puntual de los indicadores por los pesos respectivos se demuestra (RivalCompleto).
