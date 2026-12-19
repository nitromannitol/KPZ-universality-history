# Una franja de coincidencia y la corriente vista desde la característica

**12 de diciembre de 2026.** Bajo (CU), un fallo de la cota cúbica fuerza coincidencia en una franja espacio-temporal de ancho mucho mayor que $\delta^{-2}$ y duración mucho mayor que $\delta^{-3}$. Basta por tanto encontrar una discrepancia a lo largo de un único recorrido de velocidad $v'(\rho)$. La parte martingala de la corriente relativa en un recorrido de Poisson ya tiene la cota crítica. La parte pendiente se formula abajo como una estimación de la resolvente para una función de dos sitios.

## 1. Planteo y resultados

Fijamos un compacto interior en un intervalo abierto con (CU) y dejamos margen en un compacto ampliado para todas las comparaciones. Los supremos y los límites se entienden localmente uniformes. La ley es estacionaria ordinaria, con ambos equilibrios enteros en los mismos relojes bilaterales. Escribimos
$$
A=h^\rho,\qquad B=h^{\rho+\delta},\qquad K_i(s)=B_i(s)-A_i(s),
\qquad c=v'(\rho).
$$
Los anclajes iniciales son arbitrarios, sin reanclar durante la evolución. $K$ es no creciente en $i$ y no decreciente en $s$. Ponemos $L_i=K_{i-1}-K_i$, $d_i=f(\eta_i^{\rho+\delta})-f(\eta_i^\rho)$, con $f(x)=1+x^+$. Los valores de $d_i$ se entienden anteriores a la marca al calcular un salto.

**Proposición.** Si falla la cota cúbica de presión en un compacto, hay pendientes móviles en un compacto interior mayor, $\delta\downarrow0$ y $R,t\to\infty$ con
$$
\delta^2 R\longrightarrow\infty,\qquad \delta^3 t\longrightarrow\infty
$$
y constantes $h_0,\epsilon,\pi>0$ tales que
$$
\mathbb P\{K_i(s)=K_0(0)\text{ para todo }0\le s\le\epsilon t,\ |i-cs|\le h_0 R\}\ge\pi.
\tag{Franja}
$$
La afirmación incluye los límites izquierdos en el interior de la franja. En particular coinciden tanto los gradientes interiores como todos los aumentos de las dos alturas allí.

Sea $X_s$ un proceso de Poisson independiente de tasa $c$, iniciado en cero, que avanza una fila por salto. Escribimos $D(s)=K_{X_s}(s)-K_0(0)$. Bajo (CU), las siguientes condiciones son equivalentes a (Objetivo).

1. El tiempo hasta el primer cambio de $D$ es ajustado al multiplicarlo por $\delta^3$.
2. Para $T=A_0\delta^{-3}$ se tiene
$$
\lim_{A_0\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho}
\mathbb P\{D(T)\le0\}=0.
\tag{Signo}
$$
3. Con la resolvente del par de gradientes visto desde $X$ definida en §3, se tiene
$$
\boxed{\displaystyle
\sup_{0<\lambda\le\delta^3}\langle F,(\lambda-\mathcal L)^{-1}F\rangle\le C\delta,
\quad F=d_0-cL_1-\mu,\quad
\mu=v(\rho+\delta)-v(\rho)-c\delta.}
\tag{Res}
$$

En 1 y 2 se puede sustituir $X_s$ por $\lfloor cs\rfloor$. La escala temporal de estas pruebas corresponde a un observador móvil. En una fila fija la media por unidad de tiempo es de orden $\delta$ y el tiempo de [I] (TiempoV) es de orden a lo sumo $\delta^{-2}$ bajo la cota cúbica.

## 2. Prueba de (Franja)

Usamos la selección bilateral de [I] (RecBi) a potencia tres. Sus insumos analíticos son [G] (Pol) a una potencia $2<p_0<3$ y los puentes de [F]. Con $m=\Delta_b(\rho)/b^3\to\infty$, ponemos
$$
H=1/b,\quad t=H^3/m,\quad R=\sqrt{tH},\quad d=R/t=H/R.
$$
El peso bilateral de [I] conserva en $a\ge b$ la cota $\Delta_a(s)\le2ma^3$ en un intervalo de radio $d_0/10^9$ con $d_0\gtrsim b^{1/10^8}$. Hacia abajo basta la convexidad en el parámetro. Así se aplica [auditoria_vacio.md](auditoria_vacio.md) §§2–5, reemplazando el radio por éste, pues los usos del margen sólo requieren que domine $b^{1/2}$ y $t^{-1/1000}$. En particular hay $h,l,\pi_0>0$ fijos tales que para $\delta=l d$,
$$
\mathbb P\{K_i(0)=K_0(0)\text{ para todo }|i|\le hR\}\ge\pi_0 .
$$
Se redujo $h$ por un factor fijo y se trasladó la ventana por estacionariedad. También se puede usar directamente [I] (Hueco). Se tiene $\delta^2R=l^2\sqrt m$ y $\delta^3t=l^3\sqrt m$.

El segundo insumo es [I] (TubBi) sólo para **dos extremos prefijados** en la duración $u=\epsilon t$, con $\epsilon>0$ fijo antes de avanzar en la sucesión. Allí $R_u\le\epsilon^{2/3}R$, por (EscBi). La pendiente alta está dentro del margen de (TubBi), por $d=O(\sqrt b)$. Recordamos los puntos de uniformidad de esa estimación. De (EspBi), (PuBi) y el cambio de pendiente de tamaño $B_u/R_u$ se obtiene para un origen un error $D R_u$ salvo probabilidad $C_qD^{-q}$. En los subintervalos de duración $w=u2^{-j}\ge\sqrt u$ se usa la misma cota con radio permitido proporcional a $D R_u2^{-j/4}$, dominando $D R_w2^{(2/3-1/4)j}$. La monotonía de los orígenes extremos permite usar $O(2^{j/4})$ puntos por subintervalo. La suma sobre los $2^j$ subintervalos se controla elevando el orden. Toda duración de esta malla sigue sobre el umbral $b^{-1/1000}$ para $\epsilon$ fijo. El resto por monotonía cuesta $O(\sqrt u)=o(R_u)$. Por eso se elige primero $D$ grande y luego $\epsilon$ pequeño, sin condicionar en el hueco. No se usa el control de tubos a potencia tres fuera de la selección.

Hacia el entero más próximo a $cu-hR/2$ elegimos un óptimo del perfil **alto**. Hacia el entero más próximo a $cu+hR/2$ elegimos uno del perfil **bajo**. Con error menor que $\pi_0/2$ ambos caminos están, en todo $0\le s\le u$, a distancia a lo sumo $hR/4$ de $cs-hR/2$ y de $cs+hR/2$, respectivamente. En efecto primero fijamos $D$ como antes y después pedimos
$$
D\epsilon^{2/3}+C l\epsilon<h/5,
$$
pues $|v'(\rho+\delta)-c|u\le C l\epsilon R$. Los redondeos quedan absorbidos.

Ambos nacen dentro del hueco en la intersección de los sucesos buenos. A lo largo del primer camino $K$ no puede aumentar, porque el tramo óptimo alto es candidato para el perfil bajo. A lo largo del segundo no puede disminuir por la razón inversa. Estas comparaciones valen en cada corte, incluso antes y después de una marca, por optimalidad de los prefijos. Como el primero está a la izquierda del segundo y $K$ es no creciente en espacio, los dos valores quedan forzados a la constante inicial y también todos los intermedios. Esto da (Franja) con $h_0=h/5$.

Para el observador aleatorio,
$$
\mathbb P\left(\sup_{s\le\epsilon t}|X_s-cs|>h_0 R\right)
\le C\epsilon t/R^2=O(1/H)
$$
por la desigualdad maximal de la martingala de Poisson. Por tanto si falla la cota cúbica, a lo largo de la sucesión la probabilidad de que $D$ permanezca idénticamente cero hasta $\epsilon t$ está separada de cero. Se contradicen 1 y 2 porque $\delta^3 t\to\infty$. El recorrido determinista cumple lo mismo.

## 3. El observable compensado

Sea $\zeta_s$ el par de gradientes visto desde $X_s$, con el sitio físico $X_s$ como índice cero. Es un proceso estacionario de Markov bajo la ley conjunta $\pi_\delta$ de los gradientes, por invarianza por traslaciones e independencia del observador. Su semigrupo $P_s$ es contractivo en $L^2(\pi_\delta)$ por Jensen y fuertemente continuo, primero para funciones cilíndricas acotadas por continuidad estocástica y después por densidad. El generador $\mathcal L$ en cilindros acotados suma los cambios por las marcas comunes de tasa uno y $c$ veces el cambio por desplazar el origen una fila a la derecha. Se escribe $\langle\cdot,\cdot\rangle$ para el producto escalar real en esa ley.

En la filtración del estado inicial, los relojes físicos y el observador revelados hasta el tiempo correspondiente, las integrandas en los saltos usan los límites izquierdos de $\zeta$. Es predecible qué reloj físico ocupa el observador justo antes del salto. No hay saltos simultáneos. Por compensación,
$$
D(s)-\mu s=M_s+\int_0^s F(\zeta_w)\,dw,
\qquad
\mathbb E M_s^2=s\mathbb E[d_0^2+cL_1^2]\le C\delta s .
\tag{Mart}
$$
En efecto el salto físico relevante vale $d_0$ y el salto de observación vale $-L_1$. La última estimación es [palm_unidades.md](palm_unidades.md) (Mult), sin suponer la presión cúbica. Por (CU),
$$
\tfrac12\kappa\delta^2\le\mu\le\tfrac12 K_{\rm sup}\delta^2 ,
$$
con las constantes de curvatura. Así el ruido compensado ya tiene norma $O(\sqrt{\delta s})$, inferior a la media por un factor $O((s\delta^3)^{-1/2})$.

Definimos $R_\lambda F=\int_0^\infty e^{-\lambda w}P_wF\,dw=(\lambda-\mathcal L)^{-1}F$. Si $S$ es exponencial independiente de tasa $\lambda$, por estacionariedad y Fubini,
$$
\mathbb E\left(\int_0^S F(\zeta_w)\,dw\right)^2
=\frac2\lambda\int_0^\infty e^{-\lambda w}\mathbb E[F(\zeta_0)F(\zeta_w)]\,dw
=\frac2\lambda\langle F,R_\lambda F\rangle .
\tag{Exp}
$$
Se integra primero sobre $0\le v\le w$ con peso $e^{-\lambda w}$ y se usa la diferencia $w-v$. No hace falta reversibilidad.

Si vale (Res), (Mart) y (Exp) dan $\mathbb E|D(S)-\mu S|^2\le C\delta/\lambda$ para $\lambda\le\delta^3$. En (Franja) tomemos $\lambda=1/(\epsilon t)$. Con probabilidad uniforme positiva $D(S)=0$ y $S\in[\epsilon t/2,\epsilon t]$ por independencia del tiempo adicional. Esto exigiría $c_1\delta^4/\lambda^2\le C\delta/\lambda$, imposible porque $\delta^3/\lambda\to\infty$. Incluso basta el control más débil
$$
\lim_{a\downarrow0}\limsup_{\delta\downarrow0}\sup_\rho\sup_{0<\lambda\le a\delta^3}
\frac{\lambda\langle F,R_\lambda F\rangle}{\delta^4}=0.
\tag{ResDebil}
$$

## 4. Necesidad y alcance

Bajo (Objetivo), [auditoria_vacio.md](auditoria_vacio.md) da la presión cúbica. En esta dirección sí podemos usar [F] (EspP) y [I] (TubDos) a $p=3$. Para $s\ge1$ y $r=\rho,\rho+\delta$, con $n_r=\lfloor v'(r)s\rfloor$, se tiene
$$
\|h_{n_r}^r(s)-h_0^r(0)+rn_r-sv(r)\|_2\le C s^{1/3}.
$$
Es la primera línea de (TubDos), por traslación. Cambiar el destino a $X_s$, con su propia corrección lineal, cuesta en norma dos a lo sumo $C(\mathbb E|X_s-n_r|)^{1/2}\le C(1+s^{1/4}+\sqrt{\delta s})$. Se condiciona en el observador, independiente de los perfiles, y se usa (EspP) en el intervalo final. Restando y pagando $\delta\|X_s-cs\|_2$ resulta
$$
\|D(s)-\mu s\|_2\le C(1+s^{1/3}+\sqrt{\delta s}).
\tag{Desv}
$$
A tiempos menores que uno bastan (Mart) y $\|F\|_2^2\le C\delta$. A tiempo $A_0\delta^{-3}$ la proporción respecto de la media se acota por $C(A_0^{-2/3}+A_0^{-1/2})$ para $A_0\ge1$. Se deducen 2 y luego 1. La prueba vale para el observador determinista omitiendo la fluctuación de Poisson. Integrando el cuadrado de (Desv) en $S$ y aplicando (Mart) y (Exp) se obtiene
$$
\langle F,R_\lambda F\rangle\le C(\lambda+\lambda^{1/3}+\delta)\le C'\delta
\quad(0<\lambda\le\delta^3),
$$
lo que demuestra la necesidad de (Res). En las implicaciones hacia (Objetivo) usamos la dirección directa de (Vacio) a partir de la presión cúbica.

**Qué falta.** La cota de (Mult) da por contracción sólo $\langle F,R_\lambda F\rangle\le C\delta/\lambda$. En (Mart) no se pueden sumar las varianzas como si la parte de martingala y la integral fuesen independientes. En particular (Mart) sola no implica (ResDebil). Una posible estimación a ensayar es encontrar un corrector $u$ del dominio del generador con
$$
\lambda\|u\|_2^2-\langle u,\mathcal L u\rangle+
\lambda^{-1}\|F-(\lambda-\mathcal L)u\|_2^2\le C\delta .
\tag{Corr}
$$
En efecto $\mathcal E_\lambda(v)=\langle v,(\lambda-\mathcal L)v\rangle$ es una forma cuadrática no negativa por contractividad, y $\mathcal E_\lambda(R_\lambda f)\le\lambda^{-1}\|f\|_2^2$. Descomponiendo $R_\lambda F=u+R_\lambda(F-(\lambda-\mathcal L)u)$ y acotando la forma de la suma por dos veces la suma de las formas se obtiene (Res). La elección exacta $u=R_\lambda F$ muestra que (Corr) sin una construcción efectiva tiene la fuerza del objetivo.

## 5. Basta la predicción a partir del estado inicial

Se puede prescindir de la energía de la resolvente en el enunciado del criterio. Con $u_\lambda=R_\lambda F$, se cumple bajo (CU) la equivalencia localmente uniforme
$$
\boxed{\text{(Objetivo)}\quad\Longleftrightarrow\quad
\sup_{0<\lambda\le\delta^3}\lambda\|u_\lambda\|_2^2\le C\delta.}
\tag{Pred}
$$
En el sentido difícil basta incluso
$$
\lim_{a\downarrow0}\limsup_{\delta\downarrow0}\sup_\rho\sup_{0<\lambda\le a\delta^3}
\mathbb P\{\lambda u_\lambda\le-\mu/2\}=0.
\tag{UnaCola}
$$
Por (Mart) y la independencia del tiempo exponencial $S$,
$$
u_\lambda(\zeta_0)=\mathbb E[D(S)\mid\zeta_0]-\mu/\lambda .
$$
La esperanza integra el observador, el tiempo y todos los relojes futuros. Así (UnaCola) pide que, con probabilidad alta sobre el estado inicial, la predicción de la diferencia de alturas en ese tiempo exceda la mitad de su media. La necesidad de (Pred) se sigue de (Res) por disipatividad, y (Pred) implica (UnaCola) por Chebyshev y (CU).

**Suficiencia.** Retomemos las escalas de §2 y llamemos $E$ al hueco inicial allí construido, de probabilidad al menos $\pi_0$. Para $0<\epsilon$ pequeño fijo el argumento de los dos caminos se puede aplicar con $D$ proporcional a $\epsilon^{-2/3}$, con coeficiente suficientemente pequeño según $h$. Por (TubBi) de orden arbitrario y el control del observador, para cualquier $q$ fijo,
$$
\mathbb P(E,\ D(s)\ne0\text{ para algún }0\le s\le\epsilon t)
\le C_q\epsilon^q+o(1).
$$
El término $o(1)$ es para el índice del récord a $\epsilon$ fijo.

Usaremos la cota de segunda norma
$$
\|D(s)\|_2\le C H(1+s/t)\qquad(s\ge0).
\tag{UI}
$$
Para $t\le s\le2t$ procedemos como en (Desv) con (CarBi) y (EspBi), a escalas $B_s\asymp H$, $R_s\asymp R$. Al condicionar en $X_s$, cada intervalo de longitud $m$ se divide en $O(1+m/R)$ bloques, por lo que el costo de trasladar el destino es a lo sumo $C H(1+\|X_s-\lfloor v'(r)s\rfloor\|_2/R)$ por perfil. La segunda norma en el numerador es $O(1+\sqrt t+\delta t)=O(R)$. También $\mu s=O(H)$ y $\delta\|X_s-cs\|_2=O(H)$. Para $s\le t$ se escribe $D(s)=D(s+t)-(D(s+t)-D(s))$, usando que el par visto desde el observador es estacionario y los incrementos de $D$ son estacionarios. Para $s>2t$ se suman tramos de duración $t$ y uno más corto. Es importante que aquí no se haya sustituido $H$ por $t^{1/3}$.

Sea $M$ grande fijo, $\lambda=M/t$ y $\epsilon=M^{-1/2}$. Por (UI), Cauchy–Schwarz y la cola exponencial de $S$,
$$
H^{-1}\mathbb E[\mathbf1_E |D(S)|]
\le C_q M^{-q/4}+C e^{-\sqrt M/2}+o(1).
$$
Pero $\mu/(\lambda H)\ge\kappa l^2/(2M)$. Como $E$ es medible en $\zeta_0$, tomamos $q>4$ y luego $M$ grande fijo. Por Markov, en un subconjunto de $E$ de probabilidad al menos $\pi_0/2$ se tiene $\mathbb E[D(S)\mid\zeta_0]\le\mu/(2\lambda)$ para toda la cola de la sucesión. Dado que $\lambda/\delta^3\to0$, esto contradice (UnaCola). La prueba identifica en qué parte del experimento se manifestaría la obstrucción, aun después de integrar todas las marcas futuras.

## 6. Una componente controlada del corrector y un intento de aproximación

Denotemos por $\mathsf S$ la traslación que cambia el sitio observado de cero a uno, de modo que $\mathsf S L_i=L_{i+1}$. Conmuta con $P_s$ y con $R_\lambda$. Por conservación, para $Z=L_1-\delta$,
$$
\mathcal L Z=d_0-d_1+c(L_2-L_1)=(I-\mathsf S)F.
$$
Estos observables lineales locales pertenecen al dominio en $L^2$ por compensación e integración del semigrupo, ya que los cambios tienen segunda norma finita y los valores esperados condicionales son continuos en segunda media. Por tanto, **antes** de resolver (Pred),
$$
(\mathsf S-I)u_\lambda=Z-\lambda R_\lambda Z,\qquad
\|(\mathsf S-I)u_\lambda\|_2^2\le 4\|Z\|_2^2\le C\delta .
\tag{Grad}
$$
Es justo el control de la parte de traslación en la energía, pues $-\langle u,c(\mathsf S-I)u\rangle=c\|(\mathsf S-I)u\|_2^2/2$. No controla la norma del corrector a frecuencias espaciales pequeñas.

Una prueba natural de (Corr) consiste en tomar
$$
u_N=-\sum_{j=1}^N \frac{N+1-j}{N}(L_j-\delta),\qquad
\bar F_N=N^{-1}\sum_{j=1}^N\mathsf S^j F .
$$
Entonces $\mathcal L u_N=-F+\bar F_N$ y el residuo de (Corr) es $\bar F_N-\lambda u_N$. Los saltos por los relojes físicos son $-d_0$ en cero y $d_j/N$ en $1\le j\le N$. El salto del observador es $L_1-N^{-1}\sum_{j=1}^N L_{j+1}$. Por estacionariedad del cuadrado, compensación y (Mult),
$$
-2\langle u_N,\mathcal L u_N\rangle
=(1+N^{-1})\mathbb E d_0^2+
c\,\mathbb E\left(L_1-N^{-1}\sum_{j=1}^N L_{j+1}\right)^2
\le C\delta
$$
uniformemente en $N$. Quedan $\lambda\|u_N\|_2^2$ y $\lambda^{-1}\|\bar F_N-\lambda u_N\|_2^2$. La sola estimación local por Minkowski da $C\delta(\lambda N^2+\lambda^{-1})$ para su suma, insuficiente. En particular este cálculo no justifica postular la cancelación en la media espacial de $F$. El criterio (UnaCola) evita tener que construir un corrector que cumpla simultáneamente las tres cotas.
