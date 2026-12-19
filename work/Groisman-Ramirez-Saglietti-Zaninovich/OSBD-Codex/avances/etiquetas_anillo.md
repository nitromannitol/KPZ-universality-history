# Contactos con etiquetas y curvatura de la velocidad periódica

**Avance parcial.** Se prueban identidades a período finito, sin (CU), y una condición suficiente bajo (CU) que permite promediar en una ventana de pendientes. No se ha probado la condición suficiente para OSBD. Se usa [objetivo.md](objetivo.md) §§3.1–3.2 y la construcción de [multilineas.md](multilineas.md) §1.

## 1. Curvatura y separación de dos unidades

En el anillo directo de período $n\ge2$ y gradientes $\eta_i=h_{i-1}-h_i$ consideremos las tres masas $l-1,l,l+1$ con $l\in\mathbb Z$. Usamos gradientes enteros ordenados $\eta^-\le\eta\le\eta^+$, en equilibrio conjunto cíclicamente invariante, con los mismos relojes futuros. Para construir la ley se parte de gradientes enteros ordenados de esas masas y se rota conjuntamente al azar. Los promedios temporales tienen subsucesiones convergentes por las cotas marginales del §1 citado, que valen también desde cualquier configuración fija por la cota de rango después de dos barridos. La actualización preserva el orden y el conjunto de estados enteros. Las diferencias consecutivas son por tanto masas unitarias en dos sitios $X^-,X^+$, posiblemente iguales. Se observa la ley ordinaria justo antes de insertar una marca, sin sesgarla por el movimiento de ninguna unidad.

Escribamos
$$
U_n(l)=v_n'(l/n+)-v_n'(l/n-).
$$
Las velocidades son afines entre pendientes consecutivas de torsión entera por [objetivo.md](objetivo.md) §3.2. Con $f(z)=1+z^+$,
$$
v_n'(l/n+)=n\mathbb E[f(\eta_0^+)-f(\eta_0)]
=\mathbb P(\eta_{X^+}\ge0),
\qquad
v_n'(l/n-)=\mathbb P(\eta_{X^-}\ge1).
$$
En una marca en $X^+$, la unidad de arriba avanza un sitio si y sólo si $\eta_{X^+}\ge0$. La inferior lo hace si y sólo si $\eta_{X^-}\ge1$ en su marca. En particular, cuando coinciden, sólo se separan moviéndose la superior en presencia de gradiente intermedio cero.

**Identidad de vuelta.** Sea $E$ el representante de $X^+-X^-$ en $\{0,\ldots,n-1\}$. En el estado estacionario,
$$
\boxed{
U_n(l)=n\,\mathbb P(E=n-1,\ \eta_{X^+}\ge0)
=n^2\,\mathbb P(X^+=0,\ X^-=1,\ \eta_0\ge0).
}
\tag{Vuelta}
$$
En efecto, la variación de $E$ es el avance de la superior menos el avance de la inferior, salvo que se resta $n$ cuando la superior llega a la inferior desde $E=n-1$. La salida desde $E=0$ por avance solitario de la inferior es imposible. La estacionariedad de $E$, las dos fórmulas de velocidad e invarianza por rotación dan el resultado. Incluso en $n=2$ se distingue el avance de la superior del de la inferior aunque ambos recorran la distancia residual uno.

No se puede reemplazar en (Vuelta) la llegada indicada por una separación cualquiera. En efecto también se puede llegar a coincidencia por avance de la inferior desde $E=1$. Por balance de la indicadora de coincidencia,
$$
\mathbb P(X^+=X^-,\eta_{X^+}=0)
=\frac{U_n(l)}n+\mathbb P(E=1,\eta_{X^-}\ge1).
$$

## 2. Dos períodos y dos etiquetas independientes entre líneas

Tomemos $r=k/N$, con $N\ge2$ y $k$ entero. Se usan los perfiles $h,a,b$ de [objetivo.md](objetivo.md) §3.1 con sus respectivas torsiones $-2k,+k,+k$. Añadimos a $h$ un perfil superior $h^+$ de torsión $-(2k+1)$ y a $a$ un perfil superior reflejado $a^+$ de torsión $k+1$. Se acoplan dentro de cada línea como en §1 y se toman las dos líneas independientes, incluyendo las etiquetas. Escribimos
$$
b_i^+=\max(a_i^+,a_{i+1}^+),\quad H_i=h_i^+-h_i,\quad B_i=b_i^+-b_i.
$$
Las alturas se anclan inicialmente en enteros. La escalera $H$ es decreciente en sentido amplio con un salto unitario en $x$ módulo $2N$, de $H_{x-1}$ a $H_x$. Análogamente $B$ es creciente en sentido amplio con un salto unitario en $y$ módulo $N$. En efecto $a_i^+-a_i$ es una escalera creciente con un salto por período y $B_i$ cae entre sus valores en $i$ e $i+1$. Al sonar $x$, la etiqueta directa avanza a $x+1$ si $h_{x-1}\ge h_x$. Al sonar $y$, la dual retrocede a $y-1$ si $1+b_y\ge b_{y-1}$. Se deduce aplicando la dinámica a las dos alturas enteras. En la regla dual $b_j$ sube en uno y $b_{j-1}$ se reemplaza por $\max(b_{j-1},1+b_j)$ al sonar $j$.

Los sitios $x,y$ son uniformes e independientes entre sí, sin ser necesariamente independientes de las alturas de su propia línea. Las tasas medias de los dos movimientos son
$$
u_h=v_{2N}'(r+),\qquad u_b=v_N'(r+).
$$
La primera fórmula es la del §1. En la segunda, $B_i$ crece en uno cuando la etiqueta retrocede por esa arista. Su tasa media es $u_b/N$ por invarianza cíclica, y también $v_N(r+1/N)-v_N(r)$ por estacionariedad de $b_i-a_i$ y de su análogo superior.

Sea
$$
z_i=2H_i+B_i,\qquad s=\min_i z_i,\qquad Z_i=z_i-s.
$$
Estos campos son periódicos de período $2N$ y $Z$ es independiente de las constantes de anclaje. Si $D$ representa $y-x$ módulo $N$ en $\{1,\ldots,N\}$, entonces, comenzando por $x$, los valores de $Z$ son cero en $D$ sitios, uno en los $N$ siguientes y dos en los $N-D$ restantes. Cuando una etiqueta se mueve disminuye $D$ en uno, con paso de $1$ a $N$. Justamente en este último caso sube $s$ en uno. Las tasas medias de estos cambios de $s$, según se actualice sólo la primera o sólo la segunda línea, son $u_h/N$ y $u_b/N$. En efecto la condición $D=1$ cuesta exactamente $1/N$ aun después de fijar la línea actualizada, por la uniformidad de la otra etiqueta.

## 3. Balance exacto de contactos con etiquetas

Fijemos $\alpha,\beta\ge0$ con $\alpha+\beta\le1$, y pongamos $g(0)=0$, $g(1)=\alpha$, $g(2)=\alpha+\beta$. Definimos
$$
\begin{aligned}
T_i&=h_i+b_i,\qquad M_g=\max_i(T_i+g(Z_i)),\\
d(i)&=\begin{cases}i-1&\text{si }h_{i-1}\ge h_i,\\i&\text{si }h_{i-1}<h_i,\end{cases}\\
\ell_i&=2H_{d(i)}+B_i-s,\qquad
q_i=1+\max(h_i,h_{i-1})+b_i,\\
p_i(g)&=(q_i+g(\ell_i)-M_g)^+,\qquad
Q_g=\sum_{j=1}^N\min(p_j(g),p_{j+N}(g)).
\end{aligned}
$$
Si $i$ no es la etiqueta directa, $\ell_i=Z_i$. En la etiqueta, $\ell_i$ vale cero o dos. Los subíndices $0$ en $M_0,Q_0$ indicarán $g\equiv0$.

**Proposición.** Hay constantes $c_1,c_2$ independientes de $\alpha,\beta$ tales que
$$
\boxed{
\mathbb E Q_g=v_{2N}(r)-v_N(r)+\alpha c_1+\beta c_2,
\qquad
-\frac{u_b}N\le c_i\le\frac{u_h}N,\quad
c_1+c_2=\frac{u_h-u_b}N.
}
\tag{Etiquetas}
$$

**Prueba.** En cada actualización conservamos provisionalmente el valor viejo de $s$. En la directa, las alturas en $i$ y sus etiquetas se obtienen eligiendo el mayor de $h_i,h_{i-1}$, favoreciendo en empate el mayor $H$, y sumando uno a la altura. La regla funciona porque una ventaja entera estricta no se invierte con una diferencia de etiquetas a lo sumo uno. Por la misma razón
$$
\max(h_i+g(Z_i),h_{i-1}+g(2H_{i-1}+B_i-s))
=h_{d(i)}+g(\ell_i).
$$
El segundo argumento de $g$ pertenece a $\{0,1,2\}$ porque sólo puede diferir de $Z_i$ cuando $i=x$, y entonces vale dos. La contribución anterior del sitio no aumenta el máximo de candidatos. El incremento provisional de $M_g$ es exactamente $p_i(g)$.

Para una marca dual en $j$, el término en $i$ para $i\equiv j$ gana uno y conserva su etiqueta. El término de $i-1$ se reemplaza por el máximo entre su valor anterior y
$$
h_{i-1}+1+b_i+g(2H_{i-1}+B_i-s).
$$
En efecto $B_i-B_{i-1}\in\{0,1\}$ y, en empate entre $b_{i-1}$ y $1+b_i$, el nuevo $B_{i-1}$ es el mayor. Combinando los dos términos para cada representante $i$, el incremento provisional del máximo es $\max(p_j(g),p_{j+N}(g))$.

Si ahora $s$ sube, las etiquetas provisionales valen uno o dos. Entre los maximizadores del nuevo $T$ se toma el mayor de esos dos niveles que se alcance. El costo de normalizar de nuevo es $\alpha$ para el nivel uno y $\beta$ para el dos. El ganador elegido realiza también el máximo con $g$ antes y después de normalizar, por integralidad de $T$, monotonía de $g$ y oscilación a lo sumo uno. Si $s$ no cambia el costo es cero. Sean $c_i$ las tasas medias de cambio de $s$ con nivel ganador $i$ en la línea directa menos las correspondientes tasas en la dual. Las cotas y la suma de los coeficientes se siguen del §2.

Por último $M_g-h_0-a_0$ es integrable y estacionario al evolucionar cualquiera de las dos líneas con la otra fija. Compensamos el incremento medio del máximo por separado y restamos la fórmula dual de la directa. La diferencia de incrementos provisionales da $\mathbb E Q_g$, y la de los costos de normalización da $\alpha c_1+\beta c_2$. Esto prueba (Etiquetas).

### Creaciones y pérdidas

Para $a\in\{1,2\}$ escribamos $g_a(z)=\mathbf1_{\{z\ge a\}}$, $m_*=\max\{Z_i:T_i=M_0\}$, $t_j=\min(q_j,q_{j+N})$ y $\lambda_j$ el menor nivel $\ell_i$ entre los dos representantes que alcanzan ese mínimo, o el nivel del único minimizador. Camino por camino vale
$$
\begin{aligned}
Q_{g_a}-Q_0
={}&\mathbf1_{\{m_*<a\}}\sum_{j=1}^N
\mathbf1_{\{t_j\ge M_0,\ \lambda_j\ge a\}}\\
&-\mathbf1_{\{m_*\ge a\}}\sum_{j=1}^N
\mathbf1_{\{t_j>M_0,\ \lambda_j<a\}}.
\end{aligned}
\tag{Balance}
$$
En efecto el mínimo de los dos candidatos modificados es $t_j+g_a(\lambda_j)$ por integralidad y $M_{g_a}=M_0+g_a(m_*)$. Se resta después de tomar partes positivas. Por (Etiquetas) las medias de las dos cuentas difieren a lo sumo en $1/N$. El primer término incluye $t_j=M_0$, que no contribuye a $Q_0$. La identidad no permite descartar las creaciones ni da por sí misma una cota de $Q_0$.

## 4. Criterio condicional por curvatura promediada

Escribimos $d_n=v-v_n\ge0$, $g_N=v_{2N}-v_N\ge0$ y $L_N=\lceil\sqrt N\rceil$. En esta sección se supone (CU) en un abierto. Además se pide la siguiente **hipótesis no demostrada**. Para cada compacto interior, cada $N$ diádico grande y cada ventana $[m/N,(m+L_N)/N]$ incluida en el compacto,
$$
\sum_{k=m}^{m+L_N-1}g_N(k/N)
\le C\left[
N^{-1/2}+\sum_{k=m}^{m+L_N}U_N(k)
+\sum_{l=2m}^{2m+2L_N}U_{2N}(l)\right].
\tag{Comparacion}
$$
Las constantes se permiten locales en la pendiente. Por [objetivo.md](objetivo.md) (Doble) y (Vuelta), se pide comparar contactos entre dos líneas independientes de distinto período con tasas de vuelta en líneas acopladas del mismo período.

**Proposición condicional.** Bajo (CU), (Comparacion) implica (Objetivo), con la reducción (Periodo) de [objetivo.md](objetivo.md) §3. Se admite además eliminar cualquiera de las dos sumas de curvaturas del mayorante si así se puede probar la cota.

**Prueba.** Trabajamos en un intervalo compacto $I$ interior que contiene en su interior el compacto inicial. La potencia previa de [G] (Pol) y (Periodo) dan $0\le d_n\le C n^{-a}$ en $I$ para algún $0<a<1$. Si la cota $O(1/N)$ en los diádicos falla en el compacto inicial, definamos
$$
w(r)=\operatorname{dist}(r,\partial I)^4,\qquad
A_N=\max_{r\in I} w(r)d_N(r).
$$
Se tiene $\limsup_{N\to\infty} N A_N=\infty$ sobre los diádicos. Fijemos $0<\theta<a$. Desde cada índice con $NA_N$ grande avancemos duplicando $N$ mientras $A_{2N}>2^{-\theta} A_N$. El procedimiento termina por $A_n=O(n^{-a})$ y en cada paso $NA_N$ aumenta. Tenemos así una sucesión con $N A_N\to\infty$ y $A_{2N}\le2^{-\theta}A_N$.

Sea $r_*$ un maximizador, $D=d_N(r_*)$, $h=\operatorname{dist}(r_*,\partial I)$. Entonces $ND\to\infty$ y $g_N(r_*)\ge(1-2^{-\theta})D$. Además $Nh^4D\to\infty$ y $D\le C N^{-a}$, de donde $h\sqrt N\to\infty$. En $|r-r_*|\le h/2$ se cumple $d_N(r),d_{2N}(r)\le16D$. Para controlar las derivadas basta usar $d_n\ge0$ en un compacto ampliado de margen fijo alrededor de $I$. Por convexidad de $v_n$ y la cota de (CU) sobre $v'$, para $n=N,2N$ y cualquier subgradiente $b$ de $v_n$ en $r$,
$$
0\le d_n(r+z)\le d_n(r)+(v'(r)-b)z+Cz^2.
$$
La convexidad de $v_n$ se deduce de (Vuelta) y la interpolación afín. Tomando $z=\pm\sqrt D$ en el compacto ampliado obtenemos $|v'(r)-b|\le C'\sqrt D$. En particular $g_N$ es $O(\sqrt D)$-Lipschitz en $|r-r_*|\le h/2$.

Tomamos $m=\lfloor Nr_*\rfloor$. La ventana de (Comparacion) cabe en el entorno anterior. La oscilación de $g_N$ allí es $O(\sqrt{D/N})=o(D)$ y por tanto su suma de la izquierda es al menos $c L_N D$. Cada suma de curvaturas telescopa entre derivadas extremas y está acotada por $C(\sqrt D+N^{-1/2})$ por la misma estimación y (CU). Resultaría $c\sqrt N D\le C'\sqrt D$, contradicción. Luego en diádicos $d_N=O(1/N)$ localmente. Por (Doble) vale (DosSitios) y se concluye por [objetivo.md](objetivo.md) §3.2.

La ventaja precisa de (Comparacion) es que no exige comparar dos eventos a una pendiente fija. Queda abierta incluso la desigualdad después de promediar. La diferencia firmada en (Balance) no controla las tasas de vuelta en (Vuelta).

## 5. Pendientes distintas y cuenta de niveles

**Identidad a corte fijo.** Tomemos $h$ de período $2N$ y pendiente $k/N$, $b$ de período $N$ y pendiente $l/N$, ambos enteros e independientes, $d=l-k$. Usamos ahora $M=\max_{1\le i\le2N} T_i$, $q_i$ como en §3, $p_i=(q_i-M)^+$ y
$$
C_j(k,l)=\min(p_j,p_{j+N}),\qquad Q(k,l)=\sum_{j=1}^N C_j(k,l).
$$
El campo $T$ suma $2d$ al avanzar $2N$. Para
$$
A=\max(M,q_{N+1},1+T_1),\qquad B=1+h_0+b_1
$$
se cumple
$$
\boxed{
\mathbb E Q(k,l)=v_{2N}(k/N)-v_N(l/N)
+\mathbb E[\max(A,B+2d)-\max(A,B)].
}
\tag{Desfase}
$$
En efecto, el generador directo aplicado al máximo suma todos los $p_i$. En el dual, para $j\ne1$ el incremento es $\max(p_j,p_{j+N})$. En $j=1$ se reemplaza el candidato $1+h_0+b_1$ por $1+h_{2N}+b_{2N+1}=B+2d$, sin cambiar los demás. El máximo a comparar tras la marca pasa de $\max(A,B)$ a $\max(A,B+2d)$. Se concluye por estacionariedad de $M-h_0-a_0$ como en (Contactos). El término adicional tiene el signo de $d$. El intervalo del máximo es parte esencial de la fórmula.

**Cuenta determinista.** Fijemos un perfil $h$ y permitamos un perfil $b^l$ de torsión $l$ por cada $l$ entero, incluso sin hipótesis probabilísticas. Entonces
$$
\boxed{\sum_{l\in\mathbb Z} C_j(k,l)\le f(\eta_j)f(\eta_{j+N}).}
\tag{Niveles}
$$
En efecto $C_j$ cuenta niveles enteros en la intersección de $(T_j,q_j]$, $(T_{j+N},q_{j+N}]$ y $(M,\infty)$. Quitando el último recorte y trasladando en $-b_j^l$, quedan las intersecciones de
$$
(h_j,h_j+f(\eta_j)]\quad\text{y}\quad
l+(h_{j+N},h_{j+N}+f(\eta_{j+N})].
$$
Cada par de niveles enteros de ambos intervalos sin traslado se superpone para un único $l$. Sin el recorte por el máximo se obtiene igualdad en (Niveles).

Si los gradientes de los $a^l$ reflejados están ordenados, para cada $z\ge1$ entero el conjunto $\{l:C_j(k,l)\ge z\}$ es un intervalo de enteros, posiblemente vacío. En efecto, como en §2, al aumentar $l$ en uno, $b_i^{l+1}-b_i^l$ es una escalera creciente en $i$. Por tanto cada condición $q_u-T_i\ge z$, para $u=j,j+N$ e $1\le i\le2N$, define una semirrecta de parámetros, todo el conjunto o el vacío. Se toma la intersección. Lo mismo vale para $k$ con $l$ fijo si los gradientes de los $h^k$ están ordenados. El incremento de $\max(h^k_u,h^k_{u-1})$ al subir $k$ cae entre los incrementos de $h^k_u$ y de $h^k_{u-1}$, que forman parte de una escalera decreciente. Estos argumentos sirven ya en una familia finita de pendientes.

### Limitación del promedio separado

Repitamos dos veces un equilibrio directo entero de período $N$ con pendiente $k/N$ y tomemos, de manera independiente, los equilibrios reflejados de período $N$ y pendientes $l/N$. Todas las familias finitas se pueden tomar ordenadas dentro de cada línea. El directo así construido tiene torsión $-2k$ a distancia $2N$, pero está en equilibrio para relojes de período $N$, no para los $2N$ relojes independientes. Con $M_N=\max_{1\le i\le N}T_i$ valen exactamente
$$
Q(k,l)=\sum_{j=1}^N(q_j-M_N-|l-k|)^+,\qquad
\mathbb E\sum_{j=1}^N(q_j-M_N)^+=v_N(k/N).
$$
En efecto $T_{j+N}=T_j+d$, $q_{j+N}=q_j+d$ y $M=M_N+d^+$. Para la segunda fórmula se evoluciona el directo en un solo período, con $b^l$ fijo. En particular $\mathbb E\sum_{i=1}^{2N}p_i\le2v_N(k/N)$ aun con pendientes distintas.

Si $k,l$ se promedian independientemente sobre una misma ventana de $L$ enteros, la contribución de $k=l$ ya da
$$
\frac1{L^2}\sum_{k,l}\mathbb E Q(k,l)
\ge\frac1{L^2}\sum_k v_N(k/N)\ge\frac1L .
$$
Para $L=\lceil\sqrt N\rceil$ esto excede la escala $1/N$. Por tanto (Niveles), la forma de intervalo de los superniveles y el control de primer contacto con una constante uniforme no bastan para obtener esa escala, ni siquiera al promediar separadamente. El ejemplo no satisface (Desfase) con $v_{2N}$ y no refuta (Comparacion). Hay dos cuestiones abiertas para la dinámica auténtica. La primera es aprovechar la independencia de los relojes opuestos de la línea directa para controlar el recorte por $M$. La segunda es comparar el término de borde de (Desfase) con $v_N(l/N)-v_N(k/N)$ a precisión suficiente para volver a pendientes iguales.

## 6. Promediar una constante relativa conservando los dos recortes

Volvemos a las pendientes iguales $r=k/N$ y al equilibrio de (Doble). Consideramos las mitades $A=[1,N]$, $B=[N+1,2N]$ y sus máximos $M_A,M_B$ de $T_i=h_i+b_i$. Escribamos $p_i^A=(q_i-M_A)^+$ para $i\in A$ y análogamente $p_i^B$. Se agrega $t$ a todos los valores de la segunda mitad, incluidos sus candidatos de actualización directa. El parámetro $t$ no modifica las pendientes. Pongamos
$$
M(t)=\max(M_A,M_B+t),\qquad
Q(t)=\sum_{j=1}^N(\min(q_j,q_{j+N}+t)-M(t))^+ .
$$
Aquí $Q(0)$ es la cuenta de (Doble). Entonces
$$
\boxed{
\sum_{t\in\mathbb Z}Q(t)
=\int_{\mathbb R}Q(t)\,dt
=\sum_{j=1}^N p_j^A p_{j+N}^B.
}
\tag{Producto}
$$
En efecto cada sumando es la longitud de intersección de $(M_A,q_j]$ con $(M_B+t,q_{j+N}+t]$, con intervalo vacío si su extremo derecho es menor o igual al izquierdo. La suma cuenta pares de niveles enteros y la integral es la misma cuenta por Fubini en medida de Lebesgue. En contraste con (Niveles), se conserva el recorte por el máximo de cada mitad. Ambas sumas individuales de ganancias tienen esperanza $v_{2N}(k/N)$, por compensación del proceso directo para cada máximo de mitad. No son independientes.

**Costo exacto de variar $t$.** Definimos
$$
\begin{aligned}
X_A&=\max(M_A,1+T_1),& X_B&=\max(M_B,1+T_{N+1}),\\
Y_A&=1+h_0+b_1,&Y_B&=1+h_N+b_{N+1},\\
V_A&=\max(X_A,Y_A),& V_B&=\max(X_B,Y_B),\\
U_A&=\max(X_A,Y_B),& U_B&=\max(X_B,Y_A).
\end{aligned}
$$
Escribamos $D_V=|V_A-V_B|$ y $D_U=|U_A-U_B|$. Para $t\in\mathbb R$ se tiene
$$
\boxed{
\mathbb E Q(t)=\frac12\mathbb E[(D_U-|t|)^+-(D_V-|t|)^+],
\qquad
\mathbb E\sum_{j=1}^N p_j^A p_{j+N}^B
=\frac12\mathbb E[D_U^2-D_V^2].
}
\tag{DosMitades}
$$

En efecto, en la marca $1$ los candidatos laterales son los únicos que cambian de grupo. El máximo después de la marca dual es $\max(U_A,U_B+t)$. El máximo después de insertar las dos marcas directas opuestas es $\max(V_A,V_B+t)$. El término $Y_A+t$ en la primera expresión corresponde a $1+h_{2N}+b_{2N+1}+t$ por las torsiones opuestas. En las demás marcas la dual y las dos directas simultáneas dan el mismo máximo. Por tanto
$$
\mathbb E Q(t)=v_{2N}(r)-v_N(r)
+\mathbb E[\max(U_A,U_B+t)-\max(V_A,V_B+t)] .
$$
Por traslación en $N$ se pueden intercambiar las dos mitades dentro de la esperanza, pues las alturas sólo cambian por constantes comunes al volver a anclar. Para $t\ge0$ esto deja como término adicional
$$
\frac12\mathbb E[(t-D_U)^+-(t-D_V)^+],
$$
ya que $\max(U_A,U_B)=\max(V_A,V_B)$ camino por camino. Para $t<0$ se obtiene la misma media en $|t|$. Como $Q(t)\to0$ al crecer $|t|$ y $Q(t)\le\sum_{j=1}^N p_j^A$, obtenemos $2(v_{2N}-v_N)=\mathbb E(D_U-D_V)$. Sustituir en la expresión anterior da la primera fórmula de (DosMitades). Se integra usando los segundos momentos a período fijo de [multilineas.md](multilineas.md) §1 y (Producto).

En particular $D_U$ domina a $D_V$ al integrar las colas desde cualquier umbral positivo. Esto no prueba orden puntual de las dos colas. Tampoco hay en la identidad un factor uniforme que permita sustituir el valor en $t=0$ por un promedio sobre una ventana grande de $t$. Para ese paso habría que estimar cuánto puede concentrarse la diferencia de colas integradas junto al origen.
