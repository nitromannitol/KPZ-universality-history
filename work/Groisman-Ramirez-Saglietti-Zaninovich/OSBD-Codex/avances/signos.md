# Diferencias de tiempos a un nivel y actividad de los extremos

**Resultados parciales.** Bajo la Palm por unidad de altura de [objetivo.md](objetivo.md) §5 se prueba una identidad de medidas en cualquier intervalo espacial. Se identifica la ley de la diferencia positiva entre tiempos vecinos mediante los signos y se obtiene una relación de covarianzas. Las identidades no establecen el ajuste de (Act).

## 1. Qué información se puede fijar antes de los saltos

Trabajamos en los equilibrios enteros bilaterales de [A] §3 usados en (Nivel), con pendiente $r$. Escribimos $\widehat{\mathbb E}$ para la media de esa Palm, $p=1/v(r)$, $H_i=T_{i-1}(k)-T_i(k)$, $X_i=H_i^+$, $S_i=\mathbf1_{\{H_i>0\}}$. Una prima indica el nivel $k+1$. Por la invariancia de §5.1 podemos tomar el anclaje de la Palm a la izquierda estricta de cualquier bloque finito considerado y $k$ fijo. Por (Punta) y la dinámica original,
$$
H_i'=H_i+S_{i-1}E_{i-1}-S_iE_i,
\qquad E_i=\text{espera desde }T_i(k)\text{ hasta la marca siguiente en }i.
\tag{Paralela}
$$

**Lema.** Los $E_i$ en un bloque finito son exponenciales de tasa uno independientes entre sí y de las diferencias $H$ del nivel actual en cualquier bloque finito. En particular en (Paralela) se puede condicionar en el campo $H$ completo.

**Prueba.** Tomamos el anclaje a la izquierda de la unión de los bloques. Las filas a la derecha del anclaje son relojes de Poisson independientes entre sí y de la historia de la fila de anclaje por la construcción unilateral y el cambio de origen en (Nivel). En cada fila necesitamos la historia de alturas truncada por arriba a $k$, que queda constante al alcanzar $k$. Para obtener la misma historia truncada en la fila siguiente basta esta entrada truncada. En efecto el mapa de actualización, compuesto a la salida con $u\mapsto\min(u,k)$, no cambia si antes se recortan ambos argumentos por $k$. La afirmación desde el pasado bilateral se obtiene también directamente en [A] (Cola) porque los premios añadidos son no negativos.

En orden de izquierda a derecha revelamos el reloj de cada fila sólo hasta alcanzar el nivel. Es un tiempo de parada dada la entrada ya revelada, por [A] (Cola), con la justificación para tiempos bilaterales de [objetivo.md](objetivo.md) §5.4. Por Markov fuerte, el resto trasladado al punto de parada es un Poisson nuevo independiente de todo lo revelado. Los relojes siguientes son independientes y no consultan ese resto para calcular sus historias truncadas. Iterando, los restos son independientes entre sí y de todas las historias truncadas del bloque ampliado. Esto prueba la afirmación para los bloques, y se pasa al campo completo por clases monótonas.

Es esencial la elección de $E_i$. En (Inversa) de la nota citada aparece $D_i$ que coincide con $E_i$ en $S_i=1$, pero es $-H_i$ en $S_i=0$. Esa versión no es independiente de $H_i$.

**Primer momento.** Por transporte de tiempo y unidades,
$$
\widehat{\mathbb E}X_i=\frac{\mathbb E_r\eta_i^-}{v(r)}
=\frac{v(r)-1-r}{v(r)},\qquad
\widehat{\mathbb E}H_i^-=\frac{\mathbb E_r\eta_i^+}{v(r)}=1-p .
\tag{Areas}
$$
En efecto cada nivel $k$ de la fila $i$ reparte longitud en $[T_i(k),T_{i-1}(k))$ si el extremo final es posterior. En cualquier tiempo $u$ el número de intervalos que lo contienen es $(h_i(u)-h_{i-1}(u))^+$. Igualar la masa media enviada y recibida por unidad de tiempo como en (Nivel) da la primera fórmula. Se intercambian los extremos para la segunda. Basta el primer momento ordinario. En particular estos momentos son localmente acotados en el abierto de (CU).

## 2. Una identidad de medidas para dos extremos

Para $n\ge1$ escribimos
$$
B_n=\sum_{i=1}^n H_i=T_0(k)-T_n(k),\qquad
W_n=S_0\vee S_n=S_0+S_n-S_0S_n .
$$
Entonces
$$
\boxed{
\widehat{\mathbb E}[W_n\,\mathbf1_{\{B_n\in dx\}}]
=w_n(x)\,dx,\qquad
w_n(x)=\widehat{\mathbb E}[(S_n-S_0)\mathbf1_{\{B_n>x\}}].
}
\tag{Extremos}
$$
En particular $w_n$ es no negativa y
$$
\int_{\mathbb R} w_n(x)\,dx
=2p-\widehat{\mathbb E}S_0 S_n
=\widehat{\mathbb E}[B_n(S_n-S_0)] .
\tag{Masa}
$$

**Prueba.** Por (Paralela), $B_n'=B_n+S_0E_0-S_nE_n$. Escribamos $z=\mathrm i t$ con $t$ real. Por la estacionariedad en nivel y el lema,
$$
0=\widehat{\mathbb E}\left[e^{zB_n}
\left\{\left(1+\frac{z S_0}{1-z}\right)
\left(1-\frac{z S_n}{1+z}\right)-1\right\}\right].
$$
Reduciendo a denominador común y usando continuidad en cero resulta
$$
\widehat{\mathbb E}[e^{z B_n}(S_n-S_0)]
=z\,\widehat{\mathbb E}[e^{z B_n} W_n].
$$
Como $\widehat{\mathbb E}(S_n-S_0)=0$, en la definición de $w_n$ se puede restar $\mathbf1_{\{0>x\}}$ al indicador. Por (Areas), esa representación permite Fubini en $x$ incluso sin factor oscilatorio. Integrando contra $e^{zx}$ para $t\ne0$ obtenemos la transformada de la medida de la izquierda de (Extremos). Hay igualdad por unicidad de la transformada de Fourier de medidas finitas. La función $w_n$ es continua por derecha, de modo que es no negativa en todos los puntos. Tomar la masa total y aplicar de nuevo Fubini prueba (Masa).

En particular, para todo $x$ la probabilidad de $B_n>x$ dado $S_n=1$ es mayor o igual que dada $S_0=1$. La diferencia de sus medias es $(2p-\widehat{\mathbb E}S_0S_n)/p$, entre uno y dos. No se afirma orden de los signos entre sí.

### Diferencia positiva entre vecinos

En $n=1$ y $x>0$, se tiene
$$
\boxed{
\widehat{\mathbb P}(H_1\in dx)=
\widehat{\mathbb P}(H_1>x,\ S_0=0)\,dx.
}
\tag{Residual}
$$
La medida a la izquierda se restringe a la semirrecta positiva. En efecto allí $W_1=1$, y en el suceso $H_1>x$ también $S_1=1$. La densidad elegida es decreciente en sentido amplio, con valor límite en cero $p-\widehat{\mathbb E}S_0 S_1$. Para cualquier función medible no negativa $a$ en $(0,\infty)$,
$$
\widehat{\mathbb E}[\mathbf1_{\{H_1>0\}} a(H_1)]
=\widehat{\mathbb E}\left[(1-S_0)\int_0^{X_1}a(u)\,du\right].
$$
En particular $\widehat{\mathbb E}[X_1(1-S_0)]=p$, lo que junto con (Areas) da $v(r)\ge 2+r$. Para $x<0$ la ley ordinaria de $H_1$ bajo (Nivel) tiene densidad $(1-p)e^x$ por (Inversa), mientras que su restricción por $W_1$ tiene densidad $(p-\widehat{\mathbb E}S_0S_1)e^x$.

## 3. Las covarianzas que quedan después de la cancelación

Sea $Z_i=(1-S_i)(1+H_i)$. Por (Inversa), $Z_i$ tiene media cero dada la historia de las filas anteriores. En particular $\widehat{\mathbb E} Z_i S_j=0$ para $j<i$ y $\widehat{\mathbb E} Z_i^2=1-p$. Tenemos $H_i=X_i+S_i-1+Z_i$. Al restar (Masa) en $n-1$ de la de $n$ y trasladar índices se obtiene, para $n\ge2$,
$$
\widehat{\mathbb E}[H_1S_n-H_n S_0]
=\widehat{\mathbb E}[S_0S_{n-1}-S_0 S_n].
$$
Sustituyendo la descomposición de $H$ se cancelan exactamente los dos términos con pares de signos. En consecuencia
$$
\boxed{\operatorname{Cov}(X_n,S_0)
=\operatorname{Cov}(X_0+Z_0,S_{n-1})\qquad(n\ge2).}
\tag{Simetria}
$$
La covarianza aquí y en lo sucesivo corresponde a (Nivel). Para $n=1$ el desfase es distinto y queda (Residual). En particular al sumar en $1\le i\le m$, el error de reemplazar $X_i+Z_i$ por $X_i$ en norma de segundo orden de la diferencia es $\sqrt{m(1-p)}$. Sin embargo (Simetria) sólo relaciona las dos orientaciones de las covarianzas de actividad con la parte positiva. No da control de la parte simétrica de las autocovarianzas de la actividad.

## 4. Una ley producto que no es invariante

Para $0<p<1$ consideremos la ley producto bajo la cual $H_i>0$ con probabilidad $p$, su valor condicional positivo es exponencial de tasa $\lambda=1-p$ y el módulo condicional negativo es exponencial de tasa uno. Esta ley satisface (Residual) y la independencia de la parte negativa usada en (Inversa). Se conserva incluso la marginal unidimensional después de (Paralela), pero no la ley conjunta.

En efecto, bajo el producto y con $D_i$ de (Inversa), las parejas $(X_i,D_i)$ son independientes en $i$, con $D_i$ exponencial de tasa uno independiente de $X_i$. Ponemos $A_i=S_{i-1}D_{i-1}$. Entonces $H_i'=X_i+A_i-D_i$. Para $t\ge0$,
$$
\mathbb E e^{-t(X_i+A_i)}
=\frac{\lambda+(1-p)t}{\lambda+t}\frac{1+(1-p)t}{1+t}
=\frac{\lambda(1+\lambda t)}{\lambda+t}.
$$
Esto es la transformada de un átomo $\lambda^2$ en cero más una exponencial de tasa $\lambda$ con masa $1-\lambda^2$. Al restar la exponencial $D_i$, el valor positivo ocurre con probabilidad $(1-\lambda^2)/(1+\lambda)=p$ y conserva la tasa $\lambda$. El valor negativo tiene módulo exponencial de tasa uno.

En cambio,
$$
\operatorname{Cov}(S_{i-1}',S_i')
=-\frac{2\lambda}{1+\lambda}
\left(\mathbb E[S_{i-1}' e^{-A_i}]-p(1-p/2)\right).
$$
Aquí se usó que dados $S_{i-1}',A_i$, la probabilidad de inactividad de $i$ es $e^{-A_i}\mathbb E e^{-X_i}=2\lambda e^{-A_i}/(1+\lambda)$. Si $S_{i-1}=0$, entonces $A_i=0$ y el signo anterior actualizado vale uno con probabilidad $p/2$. Si $S_{i-1}=1$ y $D_{i-1}=d$, la probabilidad de $S_{i-1}'=1$ es
$$
\mathbb P(X_{i-1}+A_{i-1}>d\mid S_{i-1}=1)
=(1+\lambda)e^{-\lambda d}-\lambda e^{-d}
$$
por convolución. Por tanto
$$
\mathbb E[S_{i-1}' e^{-A_i}]
=\lambda p/2+p\left(\frac{1+\lambda}{2+\lambda}-\frac{\lambda}{3}\right).
$$
Restar $p(1-p/2)$ da $-p\lambda(1+2\lambda)/(6(2+\lambda))<0$. La covarianza vecina actualizada es estrictamente positiva. La compatibilidad con (Residual) y la marginal de un sitio no determina una medida invariante. Este ejemplo tampoco determina el signo de las covarianzas en el equilibrio auténtico.

## 5. La innovación negativa y las filas posteriores

Usamos ahora (CU) en un abierto, con las constantes uniformes en cada compacto interior $K$. La única cota adicional que se usa en esta sección es la cola exponencial local de los gradientes ordinarios de [F] (EspP) con potencia dos y [B], como en [actividad_inversa.md](actividad_inversa.md) §1.

**Dependencia por niveles.** Para alcanzar un nivel $l$ en la fila $j+1$ basta la entrada desde la fila $j$ recortada al nivel $l-1$. En efecto, tras recortar la salida a $l$ basta emplear $\min(h_j,l-1)$ en la actualización, incluida la marca que alcanza $l$. Esto vale desde el pasado bilateral por [A] (Cola). En particular $T_j(l)$ para $j\ge1$ sólo requiere de la fila cero la trayectoria hasta el nivel $l-j$. Si después de la primera marca que lo alcanza se recortan sus alturas al nivel indicado, ya no se consulta esa fila. La diferencia $H_j(l)$ y el signo $S_j(l)$ requieren como máximo la entrada hasta $l-j+1$.

**Proposición.** Sea $d$ un entero, $j\ge1$, $d\le j-1$, y sea $F$ un funcional acotado de las diferencias $H_i(k+d)$ con $i\ge j$. Entonces
$$
\boxed{
\left|\widehat{\mathbb E}[Z_0(k)F]\right|
\le C_K \|F\|_\infty e^{-c_K(j-d)}.
}
\tag{OlvidoZ}
$$
También se admiten niveles distintos $k+d_i$ con $d_i-i\le d-j$.

**Prueba.** Anclamos por (Nivel) en la fila $-1$, al nivel $k$ y tiempo $A=T_{-1}(k)$. Fijamos las filas hasta $-1$, la fila cero hasta $A$ y los relojes completos de las filas positivas. En $\{S_0(k)=0\}$, que ya se conoce, se tiene $h_0(A)<k$, y la primera marca de cero después de $A$ alcanza $k$. Su espera es exponencial de tasa uno independiente de lo revelado. Por tanto $Z_0(k)$ tiene media condicional cero. Si $h_0(A)\ge k+d-j+1$, el funcional $F$ también está determinado por lo revelado, gracias a la dependencia por niveles. En el complemento acotamos con $\|F\|_\infty$ y la primera media absoluta de una exponencial centrada.

Resta acotar la probabilidad de $k-h_0(A)\ge j-d$. En el transporte (Nivel) por una marca de $-1$, todas sus unidades $k$ cumplen
$$
k-h_0(A)\le\eta_0(A-)+f(\eta_{-1}(A-)).
$$
Por compensación la probabilidad buscada es a lo sumo
$$
\frac1{v(r)}\mathbb E_r\big[
f(\eta_{-1})\mathbf1_{\{\eta_0+f(\eta_{-1})\ge j-d\}}\big].
$$
Cauchy–Schwarz y la cota local citada dan (OlvidoZ). El mismo argumento admite las familias de niveles indicadas por la misma cota sobre la altura que se necesita conocer en cero.

En particular en (Simetria) se puede suprimir $Z_0$ con error $O_K(e^{-c_K n})$. Esto controla la asimetría de las covarianzas cruzadas. No controla las dos orientaciones por separado.

## 6. Extremos a niveles diferentes

Fijemos $n\ge1$ y $d\le n$ entero. Escribamos
$$
B_{n,d}=T_0(k)-T_n(k+d),\quad U=S_0(k),\quad
Y=S_n(k+d),\quad W=U\vee Y,\quad
w_{n,d}(x)=\widehat{\mathbb E}[(Y-U)\mathbf1_{\{B_{n,d}>x\}}].
$$
Los primeros momentos son finitos por (Areas) y (Paralela). Hay una medida de corrección $\Lambda_{n,d}$ no negativa tal que
$$
\boxed{
\widehat{\mathbb E}[W\,\mathbf1_{\{B_{n,d}\in dx\}}]
=w_{n,d}(x)\,dx+\Lambda_{n,d}(dx),\qquad
0\le\Lambda_{n,d}(\mathbb R)\le \mathbf1_{\{d=n\}}\,2^{-n-1}.
}
\tag{ExtremosD}
$$
En particular para $d<n$ se conserva el orden estocástico del §2. El caso $d=n$ admite la corrección explícita que sigue.

**Prueba para $d<n$.** Por la dependencia por niveles del §5, $B_{n,d}$ y ambos signos se determinan sin consultar la fila cero después de $T_0(k)$ ni la fila $n$ después de $T_n(k+d)$. En el orden de revelación de §1 quedan independientes y frescas las dos esperas en esos extremos. El incremento de $B_{n,d}$ al trasladar ambos niveles en uno es $U E_0(k)-Y E_n(k+d)$, de modo que se repite (Extremos).

**Umbral en $d=n$.** Ponemos $B=B_{n,n}$ y $E=E_0(k)$. El tiempo $T_i(k+i)$ de cada fila $0\le i\le n$ está determinado sin consultar $E$. En particular $B,U$ no usan $E$. En cambio el signo $Y$ puede depender de ella. En $\{U=1\}$, fijando las filas anteriores a cero, la fila cero hasta $T_0(k)$ y los relojes posteriores en espacio, se tiene
$$
Y=\mathbf1_{\{E>\tau\}}
$$
salvo un conjunto de probabilidad cero, con un umbral $\tau\in[0,\infty]$ determinado por lo fijado. Un signo constante se representa por $\tau=0$ o $\tau=\infty$. Este condicionamiento sólo se usará para integrar en $E$. La espera de $n$ tras $T_n(k+n)$ se puede integrar antes puesto que $Y$ ya está decidido al fijar las filas anteriores y la fila $n$ hasta ese tiempo.

Para probar la representación y estimar el umbral, consideremos la diagonal $Y_i=S_i(k+i)$. En $i=1$ por (Inversa)
$$
Y_1=\mathbf1_{\{X_1(k)+E>D_1(k)\}}\qquad\text{si }U=1.
$$
Luego $\tau_1=(D_1(k)-X_1(k))^+$. Para $i\ge2$ escribimos
$$
Y_i=\mathbf1_{\{X_i(k+i-1)+Y_{i-1}E_{i-1}(k+i-1)>D_i(k+i-1)\}}.
$$
Todos los coeficientes de este último umbral son independientes de $E$ como familia, pues sólo requieren la fila cero hasta $T_0(k)$ y las filas positivas. En particular $T_{i-1}(k+i-1)$ ya está determinado sin conocer $E$. En cada transición un umbral no constante se conserva o se vuelve constante. Se conserva exactamente cuando
$$
X_i(k+i-1)\le D_i(k+i-1)<X_i(k+i-1)+E_{i-1}(k+i-1).
$$
Dadas las filas hasta $i-1$, la probabilidad de esta condición es a lo sumo $1-e^{-E_{i-1}(k+i-1)}$ por (Inversa), aun sin integrar primero en $X_i$. El umbral que ha llegado a $i-1$ y el suceso de conservación hasta allí se conocen con las filas anteriores y la fila $i-1$ hasta $T_{i-1}(k+i-1)$. Para esto se usa que la marca que termina $D_{i-1}(k+i-2)$ ocurre en ese tiempo. La espera posterior $E_{i-1}(k+i-1)$ es por tanto fresca al integrar esta cota y el costo es a lo sumo $1/2$. En el primer paso, condicionando en toda la entrada y $X_1(k)$,
$$
\widehat{\mathbb E}\left[\tau_1 e^{-\tau_1}\,\big|\,\text{entrada de }1,X_1(k)\right]
=e^{-X_1(k)}\int_0^\infty u e^{-2u}\,du\le 1/4
$$
en $\{U=1\}$. Se deduce $\widehat{\mathbb E}[U\tau e^{-\tau}]\le 2^{-n-1}$, con valor cero del producto en infinito. Se puede poner $\tau=0$ en $\{U=0\}$.

**Cálculo de la corrección.** Por estacionariedad e integración primero en la espera de $n$, para $z=\mathrm i t$,
$$
0=\widehat{\mathbb E}\left[e^{zB}\left(
e^{zUE}\left(1-\frac{z Y}{1+z}\right)-1\right)\right].
$$
En $\{U=1\}$, al fijar el umbral,
$$
(1-z)\widehat{\mathbb E}\left[
Y\left(e^{z E}-\frac1{1-z}\right)\,\bigg|\,\text{datos que fijan el umbral}\right]
=e^{-\tau}(e^{z\tau}-1).
$$
De las dos ecuaciones se obtiene
$$
\widehat{\mathbb E}[e^{zB}(Y-U)]
=z\widehat{\mathbb E}[e^{zB} W]
-z\widehat{\mathbb E}\left[U e^{-\tau}\int_0^\tau e^{z(B+s)}\,ds\right],
$$
con el último integrando nulo en $\tau=\infty$. La inversión de §2 da (ExtremosD) con
$$
\Lambda_{n,n}(dx)=
\widehat{\mathbb E}[U e^{-\tau}\mathbf1_{\{B<x<B+\tau\}}]\,dx .
$$
La estimación del umbral termina la prueba.

## 7. Aplicación y límite de la cancelación

Pongamos $C(n,d)=\operatorname{Cov}(S_0(k),S_n(k+d))$, $\epsilon_{n,d}=\Lambda_{n,d}(\mathbb R)$. Tomar masas da
$$
2p-p^2-C(n,d)=
\widehat{\mathbb E}\,[B_{n,d}(Y-U)]+\epsilon_{n,d}.
\tag{MasaD}
$$
Si $n\ge2$ y $d\le n-1$, al restar esta identidad de la de $(n-1,d)$ usando las dos traslaciones del §3, se cancelan otra vez las autocovarianzas de signos. Queda
$$
\operatorname{Cov}(X_n(k+d),S_0(k))
=\operatorname{Cov}(X_0(k)+Z_0(k),S_{n-1}(k+d))
-\epsilon_{n-1,d}.
$$
En efecto $Z_n(k+d)$ sigue teniendo media cero dada toda la historia de las filas anteriores, y $\epsilon_{n,d}=0$ en este rango. Por (OlvidoZ) con $j=n-1$ cuando $d<n-1$ y una cota trivial cuando $d=n-1$, la diferencia entre las dos orientaciones sin $Z_0$ es $O_K(e^{-c_K(n-d)})$.

Otra forma de localizar la incógnita usa $V(n,d)=\operatorname{Var}(B_{n,d})$. Bajo (CU) es finita para cada par por los momentos de [actividad_inversa.md](actividad_inversa.md) §1 y los incrementos temporales. Para $n\ge1$, $d\le n$ se tiene
$$
\boxed{
C(n,d)=\frac12\big[V(n,d+1)+V(n,d-1)-2V(n,d)\big]-\epsilon_{n,d}.
}
\tag{CurvNivel}
$$
En efecto la semidiferencia segunda es la covarianza de los dos incrementos $U E_0(k)$ e $Y E_n(k+d)$ por expansión de las varianzas, trasladando ambos niveles en uno. Para $d<n$ la independencia condicional de §6 reduce la covarianza a $C(n,d)$. Para $d=n$ se integra primero la espera final. La media condicional de $(E-1)\mathbf1_{\{E>\tau\}}$ al fijar el umbral es $\tau e^{-\tau}$. Ésta agrega exactamente $\epsilon_{n,n}$.

En particular, en la suma de (Act),
$$
\operatorname{Var}\left(\sum_{i=1}^m S_i(k)\right)
=mp(1-p)+\sum_{n=1}^{m-1}(m-n)
\big[V(n,1)+V(n,-1)-2V(n,0)\big].
$$
Una cota superior uniforme de orden $m$ para la suma con signo sería suficiente. (MasaD) y la supresión exponencial de $Z_0$ sólo controlan la asimetría cruzada en el cálculo anterior. No acotan la curvatura de $V$ en $d=0$ a la precisión requerida.
