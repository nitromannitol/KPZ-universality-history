# 004 · Construcción de pendientes separadas y testigos locales

14 de diciembre de 2026, versión 1. En esta nota se supone que la forma $g$ de 002 v2 §1 **no es constante** en $(-1,1)$. Usamos (13) de 003 v1 y la ley ordinaria de 001 v2. Los resultados se aplican a la evolución lateral desde el plano en tiempo cero a cualquier edad determinista, sin condicionar a un ganador. El objetivo es que los eventos que mayoran los gradientes grandes se puedan observar en cajas locales. Se adapta la comparación de `../notas/E/OSBD_limite_singular.md` §3 y `../avances/objetivo_2/forma/encaje.md` §§1–4, copia del 14 de diciembre. Construimos las pendientes sin un módulo de continuidad de la velocidad.

## 1. Bifurcación dentro de un intervalo

Por paridad, concavidad y no constancia, $\mu=d(-g'_+)$ tiene masa positiva en algún compacto dentro de $(0,1)$. En efecto, si se anulara allí en todos los compactos, por simetría sólo podría haber un átomo en cero. Un átomo aislado positivo contradice (13). Fijemos $[a,b]\subset(0,1)$ de masa positiva con una ampliación compacta $K\subset(0,1)$.

Pongamos $\alpha=1/10000$, $D=10000$, $\rho_{k+1}=\rho_k^D$ a partir de $\rho_0$ suficientemente pequeño para (13) en $K$. Construimos un árbol binario de intervalos cerrados $I\subset K$ a profundidad $k$ con la propiedad
$$
 \mu(I^{-})\ge 4\rho_k^\alpha,\qquad
 I^{-}=\{x\in I:\operatorname{dist}(x,\partial I)\ge 2\rho_k\}.
 \tag{21}
$$
La raíz es $K$, que contiene $[a,b]$ en su interior. Los hijos se incluyen en el padre y se separan por al menos $\rho_k^{1000}/4$.

En un nodo tomemos $\rho=\rho_k$, $h=\rho^{1000}$, $\beta=4\rho_{k+1}^{\alpha}=4\rho$. Sea $x$ una mediana de $\mu$ restringida a $I^{-}$, contando los extremos y permitiendo átomos. Si en $I^{-}$ hay masa $\ge\beta$ a la derecha de $x+h/2$ inclusive, tomemos los dos núcleos $I^{-}\cap(-\infty,x]$ e $I^{-}\cap[x+h/2,\infty)$. Análogamente si hay tal masa en la cola izquierda. Si ninguna cola alcanza $\beta$, el núcleo $I^{-}\cap B(x,h/2)$ tiene masa $\ge4\rho^\alpha-2\beta\ge\rho^\alpha$. Por (13), uno de los dos intervalos $[x-\rho,x-h]$, $[x+h,x+\rho]$ tiene masa $\ge\rho^{1/4}/2\ge\beta$. Se toma como segundo núcleo. Ambos quedan a distancia $\ge\rho$ de la frontera de $I$. En todos los casos se amplía cada núcleo por $2\rho_{k+1}$ en ambos extremos, lo que prueba la construcción.

## 2. Cadena decreciente de pendientes

Para un intervalo $[a',b']$ del árbol usemos el intervalo de pendientes $[R(a'-),R(b')]$. Tiene longitud al menos $4\rho_k^\alpha$ por (21), y para toda pendiente en su interior, todas las subpendientes de $v$ se encuentran en $[a',b']$. En efecto los pares $(c,r)$ duales están ordenados, por suma de las dos desigualdades de minimización. Tomamos el punto medio del intervalo de pendientes.

A lo largo de la rama siempre izquierda elegimos, para cada $k\ge1$, su hermano derecho a profundidad $k$. En ese hermano seleccionamos $k$ intervalos descendientes a profundidad $k+\lceil\log_2 k\rceil$, en orden decreciente de posición. Concatenamos las listas para $k=1,2,\ldots$ y llamamos $r_j$, $j\ge0$, a los puntos medios. Son estrictamente decrecientes y positivos, ya que en las direcciones positivas $R(c-)\ge0$. Son acotados por compacidad. Para dos intervalos consecutivos, con $l$ la mayor de sus profundidades, la separación entre direcciones es al menos $\rho_l/4$ por el ancestro en que se separan. En las cuartas partes centrales de los intervalos de pendientes, las subpendientes de $v$ quedan por tanto separadas en al menos esa cantidad. Con
$$
 a_j=v(r_j)+v(r_{j+1})-2v((r_j+r_{j+1})/2)
$$
resulta
$$
 a_j=\int_0^{(r_j-r_{j+1})/2}
 [v'(r_j-z)-v'(r_{j+1}+z)]\,dz\ge \rho_l^{1+\alpha}/8 .
$$
En efecto basta integrar hasta $\rho_l^\alpha/2$ y usar monotonía en el resto, con derivadas casi en todas partes. Como $l=O(\sqrt{j+1})$ y $\log(1/\rho_l)=D^l\log(1/\rho_0)$, se obtiene
$$
             \log^+(1/a_j)\le C\exp(C\sqrt{j+1}) .
 \tag{22}
$$
La posibilidad de usar varios descendientes de cada hermano es importante. Con una sola elección por nivel, el factor $D^l$ podría exceder las escalas disponibles.

## 3. Comparación de dos horizontes

Sea $Y_s^r=h_{i-1}^r-h_i^r$ la diferencia en un tiempo $u$, desde la recta de pendiente $r$ en $u-s$. En los relojes comunes, para $1\le s\le S$, $p=r_j$, $q=r_{j+1}$ y $s a_j$ mayor que una constante fija,
$$
 \mathbb P(Y_S^q>Y_s^p)\le C(1+S)^C \exp(-d\,s^2 a_j^2/S).
 \tag{23}
$$
Tomemos óptimos desde $q$ hacia $i-1$ y desde $p$ hacia $i$. Sean $k_q,k_p$ sus desplazamientos en los últimos $s$ tiempos y $w_q,w_p$ sus premios allí. Con $e=s a_j/10$ pedimos
$$
 w_q+q k_q\ge sv(q)-2e,\qquad w_p+p k_p\ge sv(p)-e .
$$
Para la primera basta una cota inferior en duración $S$ y una superior en duración $S-s$ hacia todos los posibles sitios del corte, a pendiente $q$ y tolerancia $e$. La segunda pide la cota inferior a pendiente $p$ y duración $s$. En esa misma losa se pide la cota superior $s v((p+q)/2)+e$ a pendiente intermedia hacia ambos destinos. Por (9) y unión sobre los sitios a distancia a lo sumo $4S+3$, pagando la excepción del cono por Poisson, el error está en (23). En efecto $a_j$ es acotado y $e\ge1$, y para duraciones menores que uno basta la cola $Ce^{-de}$ del conteo de listas.

Sumando y comparando a la pendiente intermedia obtenemos
$$
                  (p-q)(k_p-k_q)/2\ge s a_j-5e .
$$
En particular $k_p-k_q>1$ para $sa_j$ grande. Los dos caminos invierten el orden entre corte y destinos. Se encuentran porque sólo hay saltos de una unidad hacia la marca que suena, sin cruces simultáneos en sentidos contrarios. Intercambiar sus continuaciones prueba $Y_S^q\le Y_s^p$ ya que se conservan las entradas en la suma y el premio de la marca de encuentro pertenece a la parte anterior. Esto prueba (23). Como fallo local se toma la desigualdad entre los dos gradientes calculados en caja de radio $5S+5$ o la llegada al borde de una exploración desde los destinos hasta edad $S$. El costo adicional es exponencial en $S$ por los alcances de Poisson.

## 4. Testigos de todos los tamaños

Sean $b_j=(3/2)^j$ y $s_j=n A^{b_j}$ con $n\ge1$ entero y $A$ fijo grande. Por (22) se puede elegir $A$ de modo que $a_j\ge A^{-b_j/16}$ para todo $j$. El exponente en (23) para $s=s_j$, $s_j\le S\le s_{j+1}$ satisface
$$
 s_j^2 a_j^2/S\ge n A^{3b_j/8}.
$$
El prefactor se absorbe y el costo es a lo sumo $C\exp(-d n A^{b_j/3})$ aumentando $A$ si hace falta.

Para el plano con tiempo de lectura $u\ge s_0$ elijamos $k$ tal que $s_k\le u<s_{k+1}$. Por el orden conservado de 001 §4 el gradiente plano a edad $u$ es a lo sumo $Y_u^{r_{k+1}}$. Lo comparamos con $Y_{s_k}^{r_k}$ y luego sucesivamente hasta $Y_{s_0}^{r_0}$. A esta última duración el conteo de marcas del cono da $|Y_{s_0}^{r_0}|\le C_0 n$ salvo probabilidad $Ce^{-dn}$, con truncación en caja de radio $C n$ como antes. En efecto las alturas relativas a las rectas iniciales en ambos destinos se acotan por $(1+r_0)$ por la longitud de la lista máxima. Si $u<s_0$ basta esta última prueba para la duración $u$ desde el plano. Para la cota inferior se refleja el espacio y se traslada la arista. Por tanto
$$
               \sup_{u\ge0}\mathbb P(|\eta_i(u)|>z)\le C e^{-d z}.
 \tag{24}
$$
La misma prueba sirve para cualquier recta de pendiente $|r|\le\inf_j r_j$. En particular (24) no es un aserto condicionado en que un óptimo pase por $i$.

Para precisar la localidad, en una celda $z=(i,k)$, $k$ entero no negativo, consideramos los dos gradientes $\eta_i,\eta_{i+1}$ justo antes de cada marca de $i$ en $[k,k+1)$ y sea $U_z$ el máximo de sus módulos, con cero en vacío. Hay sucesos $E_R(z)$, $R=1,2,4,\ldots$, determinados por las marcas dentro de distancia supremo $C R$ de la celda, con
$$
 \mathbb P(E_R(z))\le C e^{-d R^{1/5}},\qquad
 U_z^p\le C_p\left(1+\sum_R R^p\mathbf1_{E_R(z)}\right),\quad p\ge1 .
 \tag{25}
$$
En efecto para cada $n$ diádico agrupamos el fallo inicial por el primer diádico $R\ge s_0$ y el de índice $j$ por el primero $\ge s_{j+1}$. La última comparación puede usar $u$ variable entre ambas duraciones. En cada clase hay $O((1+\log(2+R))^2)$ pares $(n,j)$, y $n A^{b_j/3}\ge (R/2)^{2/9}$ en la clase respectiva. En la inicial $n\ge R/(2A)$. Tomamos la unión sobre las dos aristas y los tiempos de prueba reales. El costo para las marcas reales es a lo sumo el integrado para tiempos deterministas por Mecke, pues las pruebas a cada tiempo sólo consultan el pasado estricto. La localidad se conserva al incluir la celda de los tiempos de prueba. Para un valor grande de $U_z$ se toma el mayor diádico $n$ con $C_0n<U_z$, luego hay algún fallo de tamaño $R\ge n$ y $U_z\le 2C_0R$. Esto da (25).
