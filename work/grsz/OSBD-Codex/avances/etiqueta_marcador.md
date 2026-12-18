# La difusión de una etiqueta vista desde un marcador

**Identidades sin (CU).** La tasa de varianza de [objetivo.md](objetivo.md) §18 se expresa mediante el orden cíclico de dos cortes y un origen en un solo instante. En §2 usamos además (CU) para la parte del cambio de ganancia en que ambos cortes están lejos. La covarianza del orden cíclico con la transmisión de la etiqueta queda abierta.

## 1. Posición variable de la etiqueta

Fijamos $P\ge2$, $k\in\mathbb Z$. Usamos el convenio de torsiones, los potenciales $\mathcal H_k$, sus ganancias $u_i^k$ y las velocidades $V_k$ de [objetivo.md](objetivo.md) §14.1. Sea $h=h^k$ una altura entera de torsión $-k$. Para una ubicación $F$ en la recta levantada ponemos
$$
D_F(j)=1+\lfloor(j-F)/P\rfloor,\qquad h^{k,F}_j=h_j-D_F(j).
$$
Se añade una unidad de gradiente en el residuo de $F$. Al modificar $h$ por una marca $\Phi_i$ se conserva la relación entre alturas tomando
$$
F'=F+\chi_i\mathbf1_{F\equiv i},\qquad
\chi_i=\mathbf1_{h_{i-1}\ge h_i}.
$$
En efecto el único caso en que varía la diferencia en una marca es $F\equiv i$ y entonces la diferencia en la ganancia local es $\chi_i$ por integralidad.

Tomamos un par de máscaras acopladas $b^k,b^{k+1}$, con gradientes enteros ordenados y estacionarios y ancladas en cero. Denotamos por $G$ el salto unitario de $b^{k+1}-b^k$, definido módulo $P$, como en [etiquetas_anillo.md](etiquetas_anillo.md) §2. Sea $Q_j=h_j+b^{k+1}_j$, de torsión uno, y $X$ el marcador positivo de [marcadores.md](marcadores.md) §1. Con $R(x)=\max_{j<x}Q_j$ se tiene
$$
R(x+1)-R(x)=\mathbf1_{X\equiv x},
\qquad \max_j(Q_j-D_x(j))=R(x)
$$
pues el segundo máximo se calcula en $[x-P,x)$. Sea $U_j(h)=\mathbb P_b(X\equiv j)$. Para
$$
S(h,F)=\mathcal H_{k+1}(h^{k,F})-\mathcal H_k(h),\qquad
Z_i(h,F)=u_i^{k+1}(h^{k,F})-u_i^k(h)
$$
se obtiene
$$
S(h,F+1)-S(h,F)=U_F(h),\qquad Z_i(h,F)=S(\Phi_i h,F')-S(h,F).
\tag{PasoEtiqueta}
$$
Así, con $\kappa_i(j)=j-\chi_i\mathbf1_{j\equiv i}$,
$$
Z_i(h,F+1)-Z_i(h,F)
=[(\kappa_i)_\#U(\Phi_i h)]_F-U_F(h).
\tag{SaltoEtiqueta}
$$
En efecto los extremos $F,F+1$ se transportan por la regla anterior y el intervalo semicerrado entre sus nuevas posiciones es la preimagen de $F$ por $\kappa_i$. Como $X'=X(\Phi_i h,b^{k+1})$ es $X$ salvo cuando $X'=i$, la diferencia de (SaltoEtiqueta) es no positiva en todos los residuos distintos de $i-\chi_i$. Es no negativa en ese único residuo, porque la suma sobre $F$ es cero.

**Dos etiquetas hipotéticas.** Si dos ubicaciones $F\le J\le F+P$ evolucionan en el mismo perfil inferior con esa regla, entonces $S(h,J)-S(h,F)=\sum_{j=F}^{J-1}U_j(h)$ es una martingala acotada en $[0,1]$. La regla preserva el orden y ambas diferencias de potencial tienen generador $V_{k+1}-V_k$ por (MasaTres). El proceso termina casi seguramente en cero o uno. En efecto hay una palabra de marcas fija a período y masa dados que junta en un único residuo todas las etiquetas posibles. Primero se dan dos barridos sucesivos en orden creciente para acotar el rango de $h_j+(k/P)j$ por una constante determinista, como en [multilineas.md](multilineas.md) §1. Luego se repite la marca en cero hasta garantizar, con un número determinista de repeticiones, que $h_0$ sea estrictamente mayor que los demás $h_j$, $1\le j<P$. Se marcan ahora $1,\ldots,P-1$ en orden y en cada paso $\chi_i=1$. Todas las etiquetas terminan en cero módulo $P$. La palabra tiene probabilidad positiva en cada bloque independiente de esa cantidad de marcas. En particular, si $m=\sum_{j=F}^{J-1}U_j(h)$ es el valor inicial, la probabilidad de acabar con separación $P$ es $m$ y
$$
\mathbb E\int_0^\infty \sum_i
(Z_i(h(s),J(s))-Z_i(h(s),F(s)))^2\,ds=m(1-m)
$$
para la entrada dada, por la isometría a horizontes finitos y convergencia de la martingala acotada.

## 2. La diferencia de ganancias antes de promediar las máscaras

Para una marca de prueba en $i$, elegimos los representantes $F,G$ en $(i,i+P]$ y $X$ en $[i,i+P)$. Sea $p_i^+$ la ganancia del máximo de la pareja $(h^{k,F},b^{k+1})$ y $p_i^-$ la de $(h,b^k)$. Entonces
$$
\boxed{\displaystyle
p_i^+-p_i^-=\mathbf1_{X'\equiv i}\big(
\mathbf1_{F\le X}+\chi_i\mathbf1_{F=i+P}-\mathbf1_{G\le X}\big).}
\tag{ArcoEtiqueta}
$$
En efecto $b^k=b^{k+1}-D_G$ salvo una constante. Para $i<x\le i+P$ vale $R(x)=\max_{[i,i+P)}Q-\mathbf1_{x\le X}$ porque $X$ es la primera posición del máximo en esa ventana. El mismo cálculo se aplica tras la marca con $X'$ en lugar de $X$. Para la máscara superior se usa además $F'$ en vez de $F$, lo que agrega $\chi_i\mathbf1_{F=i+P}\mathbf1_{X'\equiv i}$. Al restar se cancelan las ganancias de los dos máximos de ventana. Los términos restantes se anulan si $X'\not\equiv i$, y dan (ArcoEtiqueta) en el otro caso. Se deduce $|p_i^+-p_i^-|\le1$ incluso con amplitudes altas.

Un caso de (ArcoEtiqueta) se controla mediante [rival_movil.md](rival_movil.md). Usamos ahora las hipótesis y escalas de esa nota, con ambos directos estacionarios ordenados, independientes de las dos máscaras. Para $0<\delta<1/2$ se cumple
$$
\mathbb E\sum_i\left(
\mathbb E_b[|p_i^+-p_i^-|
\mathbf1_{\min(d_P(i,F),d_P(i,G))\ge\delta P}]
\right)^2\le C/(\delta^2t).
\tag{ArcoLejano}
$$
En efecto, si la diferencia es positiva con esos cortes lejanos entonces $F\le X<G$ y $p_i^+>0$. El sitio $X$ es ganador en la pareja inferior porque $X<G$ y $R(G)=Q_X$. La diferencia de los dos paisajes de torsión cero es $D_G-D_F$ salvo constante, de oscilación a lo sumo uno. Así $X$ es rival de déficit a lo sumo uno en la pareja superior, a distancia al menos $\delta P$ de $i$. Si la diferencia es negativa, $G\le X<F$, entonces $X$ es ganador en la pareja superior y rival en la inferior, en la que $p_i^->0$. En cada caso se aplica (RivalMovil) con $a=z=1$ a la pareja de ganancia positiva después de eliminar las demás restricciones. El término sin los dos cortes lejanos no queda acotado por esta prueba.

## 3. Covarianza estática para la tasa de varianza

En lo sucesivo $h,F$ proceden siempre de la ley ordinaria conjunta estacionaria de los gradientes en masas $k,k+1$. La pareja de máscaras es independiente y se toma con la misma simetría cíclica. Para $[j]_P$ el residuo en $\{0,\ldots,P-1\}$, definimos
$$
\phi(h,F)=\mathbb E_b\left[
\frac{[X-F]_P-[X-G]_P}{P}\right]
=\mathbb E_b\left[\mathbf1_{X\in[G,F)}-\frac{[F-G]_P}{P}\right] .
$$
Aquí $[G,F)$ en el círculo es el arco de largo $[F-G]_P$ comenzando en $G$, vacío si ambos cortes coinciden. La igualdad sigue separando los dos órdenes respecto de $X$ y usando el extremo derecho abierto.

Se cumple $S(h,F)=F/P+\phi(h,F)+c_0$ para una constante determinista $c_0$. En efecto las dos alturas máximas cuya diferencia se promedia son $R(F)$ y $R(G)+D_G(0)$, respectivamente. La diferencia $R(F)-R(G)$ vale $(F-G+[X-F]_P-[X-G]_P)/P$ por el salto de $R$ en $X$. Se toma $G$ en $\{1,\ldots,P\}$ para que la media restante sea constante. En particular si $d_i=\chi_i\mathbf1_{F\equiv i}$,
$$
Z_i=d_i/P+\phi(\Phi_i h,F')-\phi(h,F),\qquad
\mathcal L\phi=(c_k-\chi_F)/P,\qquad
c_k=P(V_{k+1}-V_k)=\mathbb E\chi_F .
$$
El operador $\mathcal L$ actualiza el directo y su etiqueta juntos. La última igualdad resulta por estacionariedad.

**Proposición.** La tasa de varianza de [objetivo.md](objetivo.md) (VarEtiqueta) satisface
$$
\boxed{\displaystyle
\mathcal T_k=c_k+2P\,\mathbb E\!\left[
\chi_F\big(\phi(\Phi_F h,F+1)-\mathbb E\phi(h,F)\big)\right].}
\tag{OrdenEtiqueta}
$$
En efecto, poniendo $\nabla_i\phi=\phi(\Phi_i h,F')-\phi(h,F)$, por la fórmula del cuadrado aplicada a la función periódica acotada $\phi$ se obtiene
$$
\mathbb E\sum_i (\nabla_i\phi)^2=-2\mathbb E\phi\mathcal L\phi
=2\mathbb E[(\chi_F-c_k)\phi]/P .
$$
Se sustituye en $\mathcal T_k=P^2\mathbb E\sum_i Z_i^2$ y se agrupa con el producto $2P\chi_F\nabla_F\phi$. Esto da (OrdenEtiqueta). Como $G$ es uniforme e independiente del directo, el centrado por $[F-G]_P/P$ aporta la misma constante en cada evaluación de $\phi$, por lo que en (OrdenEtiqueta) puede conservarse únicamente la probabilidad de $X\in[G,F)$ evaluada con su respectiva posición y perfil.

La media de la segunda evaluación de $\phi$ es ordinaria. La primera corresponde al estado **posterior** en la transmisión de la única etiqueta, multiplicado por su tasa. La acotación de $\phi$ sólo aporta $\mathcal T_k=O(P)$. Por (EtiquetasMedias) bastaría acotar el promedio del término de esperanza en (OrdenEtiqueta) por $C/\sqrt P$ en cada ventana de $\lceil\sqrt P\rceil$ masas. Este control permanece abierto.


## 4. Una cota puntual para cada etiqueta en las escalas disponibles

**Teorema bajo (CU).** Para las escalas y los márgenes de [rival_movil.md](rival_movil.md) §1, con $r=k/P$, vale
$$
\boxed{\displaystyle \mathcal T_k\le C P^2/t\le C' H.}
\tag{EtiquetaPuntual}
$$
Esto vale individualmente para todas las masas en la ventana del récord, con constantes uniformes si $|k/P-\rho|\le C_1 H/P$ con $C_1$ fijo. También para todas las masas en un compacto interior en la versión ordinaria con presión de potencia $p$, $t=P^{2p/(p+1)}$, $H=P^{2/(p+1)}$. Para esta cota sólo se usa el **nivel inicial** de (SecanteMovil).

**Prueba.** Tomamos $T=\kappa t$ como en [rival_movil.md](rival_movil.md) §2. Por el inicio de (BandaMovil) y la integración final de esa prueba, para la evolución directa desde la entrada ordinaria podemos controlar simultáneamente todos los óptimos hacia todos los destinos en tiempo $T$. Si $n$ es su desplazamiento y $c=v'(k/P)$,
$$
\|B_T\|_2\le CP,\qquad B_T=\max_{\mathrm{óptimos}}|n-cT| .
$$
En concreto, basta el rango corregido inicial en segunda norma $O(H)$, un puente a desplazamiento $\lfloor cT\rfloor$ hacia cada sitio con costo simultáneo $O(H)$ en segunda norma y los mayorantes de todos los premios inclinados por $k/P\pm\sqrt{H/t}$. Son los insumos de aquella sección a escala fija. La falta de acceso, de probabilidad menor que toda potencia inversa, se paga con la cadena más rápida para el desplazamiento. Esta cota no necesita la ley de $F$ dada la altura.

En cada marca directa del perfil inferior elegimos como origen inmediato la fila anterior cuando ambas ramas empatan, y en los demás casos la rama ganadora. La función que da el origen inicial de cada destino en el levantamiento es no decreciente, por inducción en las marcas. En efecto comienza en la identidad y en cada marca el valor del sitio actualizado permanece igual o se reemplaza por el del vecino a la izquierda. Los trasladados del sitio actualizado no son vecinos. La función conmuta con traslación por $P$. La primera fila cuyo origen es al menos $F(0)$ se mueve justamente según la regla de la etiqueta en §1. Comienza en $F(0)$ y sólo aumenta en uno cuando se actualiza esa fila y la rama elegida viene de la anterior. Por tanto en tiempo $T$ es $F(T)$ y las filas $F(T)-1,F(T)$ tienen orígenes respectivamente menores que $F(0)$ y mayores o iguales que $F(0)$. Las dos cotas de desplazamiento y la integralidad de los orígenes implican
$$
|F(T)-F(0)-cT|\le B_T.
$$

Por (PasoEtiqueta), el incremento de $S$ menos $(V_{k+1}-V_k)T$ es el valor terminal de una martingala iniciada en cero cuyos saltos en las marcas son $Z_i$. Su segundo momento es $T\mathcal T_k/P^2$ por compensación, estacionariedad y (VarEtiqueta). Como $\phi$ está acotada en módulo por uno,
$$
\frac{T\mathcal T_k}{P^2}
=\operatorname{Var}(S(h(T),F(T))-S(h(0),F(0)))
\le\mathbb E\left|S(h(T),F(T))-S(h(0),F(0))-cT/P\right|^2
\le (C+2)^2 .
$$
En particular no hay que reemplazar $c$ por la velocidad periódica de la etiqueta en la comparación geométrica. Esto demuestra (EtiquetaPuntual).

**Corolarios.** En cualquiera de esas ventanas de masas se tiene la cota de Lipschitz
$$
\|u^k-u^l\|\le C |k-l|/\sqrt t
\tag{LipEtiqueta}
$$
en el espacio de [objetivo.md](objetivo.md) §14, por (VarEtiqueta) y la desigualdad triangular en el acoplamiento común. Bajo (CU) la potencia $\Delta_b(r)=O(b^p)$, $2<p\le3$, es equivalente a
$$
\sup_{k/P\in K}\mathcal T_k\le C_K P^{2/(p+1)}
$$
para todo compacto interior $K$. La necesidad es (EtiquetaPuntual) en la versión ordinaria. La suficiencia se sigue de (EtiquetasMedias) en [objetivo.md](objetivo.md) §18, ampliando el compacto para incluir todas las masas de las ventanas. No se ha demostrado la cota puntual con $p=3$ sin suponer la presión correspondiente.

