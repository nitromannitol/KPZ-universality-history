# Amplitud de una marca con una espera larga antes de su inserción

**Resultado parcial.** Sin (CU), en la notación de [objetivo.md](objetivo.md) §13, la supervivencia simultánea sin peso basta para pagar la parte de las amplitudes en que la fila anterior tarda al menos un múltiplo del logaritmo de la amplitud en recorrer el primer tramo de la brecha. La parte en que lo recorre muy rápido queda abierta. Se incluye un control adicional del cono futuro, que por sí solo no da un costo relativo.

## 1. Qué representa bajar una unidad

Usamos el origen ordinario, en el equilibrio bilateral entero, y una marca insertada al tiempo cero en la fila cero. Ponemos $F=1+\eta_0^+$, $h^+=h+F\mathbf e_0$, $h$ el perfil preinserción. Para un futuro fijo y duración $t$, el suceso $L(t)\ge a$, $a$ entero positivo, equivale a que $F\ge a$ y sobreviva hasta $t$ la diferencia de una unidad al bajar en uno la fila cero de
$$
h^+-(a-1)\mathbf e_0 .
$$
En efecto, para cada destino la salida es el máximo de una constante y una función de pendiente uno en la altura inicial de la fila cero. La constante o el término lineal pueden valer $-\infty$ por falta de acceso. La equivalencia sigue al comparar los dos términos, usando alturas enteras. En particular la supervivencia de la marca equivale a la de una unidad restada **después** de la actualización. El perfil de prueba en esta última formulación tiene la ley posmarca.

Sean $L^1,L^2$ las amplitudes en los dos futuros independientes desde el mismo perfil. Escribimos
$$
p_a(t,h)=\mathbb P(L(t)\ge a\mid h),\qquad B(t)=\mathbb E p_1(t,h)^2.
$$
Aquí y abajo las dependencias en la pendiente se omiten. Por independencia condicional,
$$
\mathbb P(\min(L^1,L^2)\ge a)=\mathbb E p_a(t,h)^2,
\qquad
A_r(t)=\left\|\sum_{a\ge1}p_a(t,h)\right\|_2^2 .
$$
Así, una cota $C a^{-2-\epsilon}B(t)$ para la primera cantidad con $\epsilon>0$ permitiría retirar el peso de $A_r$ por la desigualdad triangular.

## 2. Una zona sin marcas

Para $a\ge4$ y $l=h_0(0)$ preinserción ponemos $m=\lfloor a/2\rfloor$. Cuando $F\ge a$, la fila anterior ya alcanzó $l+m$ antes de cero. Sean $T(j)$ las primeras llegadas de esa fila a $j$, con el mismo origen de altura que $h$, y
$$
D_a=T(l+m)-T(l).
$$
Una llegada que salta varios niveles puede dar $D_a=0$. Sea $E_a=\{F\ge a,\ D_a\ge 8\log a\}$. En el intervalo $[T(l),0)$ no puede haber marcas en la fila cero, pues cada una la llevaría a altura mayor que $l$. La altura de esa fila se mantiene en $l$ durante el intervalo.

**Proposición.** Con constante universal,
$$
\mathbb E[\mathbf1_{E_a}p_a(t,h)^2]\le C a^{-7}B(t).
\tag{EsperaLarga}
$$
En particular
$$
\left\|\sum_{a\ge4}\mathbf1_{E_a}p_a(t,h)\right\|_2\le C'\sqrt{B(t)}.
$$
En la norma se incluye el pasado que determina las esperas. La estimación vale a cualquier duración, sin error aditivo que dependa de ella.

**Prueba.** Fijamos primero un horizonte $-R$ y requerimos que $h_{-1}(-R)<l$. Podemos fijar el origen de alturas en $-R$. Para cada valor entero determinista $l$ fijamos las alturas en $-R$ y revelamos los relojes posteriores hasta cero en las filas estrictamente negativas. Con ellos decidimos si se cumplen $h_{-1}(-R)<l$, $h_{-1}(0)\ge l+a-1$ y $T(l+m)-T(l)\ge 8\log a$. En ese caso tomamos
$$
I=[T(l),T(l)+8\log a).
$$
Revelamos los demás relojes, incluidos los dos futuros, salvo el de fila cero dentro de $I$. La unidireccionalidad y la independencia de los relojes sobre $(-R,0)$ dado el perfil inicial permiten esta revelación. El número $N$ que queda por muestrear tiene ley de Poisson de media $8\log a$.

Si se cumple el suceso de la izquierda de (EsperaLarga) con $h_0(0)=l$ y ambas amplitudes al menos $a$, necesariamente $N=0$. Desde esa realización, coloquemos ahora dentro de $I$ cualesquiera $k\le m$ marcas distintas en posiciones genéricas. Durante $I$ la fila precedente no supera $l+m-1$. Por inducción, al colocar la marca número $j$ la altura de fila cero no supera $l+m+j-1$. Las alturas anteriores a la modificación en esta fila eran $l$ durante todo $I$. El aumento en ella no supera $2m-1\le a-1$, incluso desde el extremo derecho de $I$ hasta cero, por ausencia de marcas posteriores. En todas las otras filas los aumentos también son entre cero y $a-1$ por monotonía y contracción del máximo. La argumentación se aplica a cualquier sitio mediante su cono finito.

La altura preinserción nueva en cero está en $[l,l+a-1]$. La nueva posinserción es al menos la antigua en cada sitio. Acoplando los dos futuros sin cambiar sus relojes, los valores inferiores de cada destino aumentan a lo sumo en $a-1$ y los superiores no disminuyen. Por tanto en cada futuro queda una diferencia de al menos una unidad en el destino testigo original.

Por la revelación anterior la probabilidad para este $l$ es a lo sumo
$$
\frac{\mathbb P(N=0)}{\mathbb P(N\le m)}
\,\mathbb P\big(L^1,L^2\ge1,\ h_0(0)\in[l,l+a-1]\big).
$$
En el segundo factor se ha promediado sobre los datos revelados y se han retirado las restricciones sobre la fila anterior. El cociente es a lo sumo $C a^{-8}$ porque $m=\lfloor a/2\rfloor$. Sumando en $l$, cada altura observada se cuenta a lo sumo $a$ veces. La restricción en $-R$ se retira por convergencia monótona al llevar $R$ a infinito, pues la altura de la fila anterior tiende a $-\infty$ en el pasado respecto de un anclaje fijo. La desigualdad triangular y la suma de $a^{-7/2}$ dan el segundo aserto.

## 3. Un control del frente futuro

En el futuro común a una evolución con y sin inserción, sean $B_{-1}=0$ y $B_i$ la primera marca de $i$ posterior a $B_{i-1}$, para $i\ge0$. Desde la altura inicial $h_{-1}(0)$ se alcanza la fila $i$ en $B_i$ con premio adicional al menos $i+1$.

Si $L(t)\ge a\ge2$, elegimos un destino testigo y un camino óptimo desde el sitio cero en el perfil posmarca hacia él. Tiene que empezar en ese sitio. Sea $V(s)$ el número de marcas cobradas sin cambio de fila hasta $s$ en este camino y $i(s)$ su posición tras las decisiones hasta $s$. Se tiene
$$
V(s)<a-1\quad\Longrightarrow\quad s<B_{i(s)} .
\tag{Frente}
$$
En efecto $F\ge a$ da $h_0^+(0)=h_{-1}(0)+1$. Si $s\ge B_{i(s)}$, la evolución sin inserción puede alcanzar la misma posición con premio total al menos $h_{-1}(0)+i(s)+1$ y continuar por el mismo camino. La pérdida frente al testigo es a lo sumo $V(s)$, que debe ser al menos $a$. El razonamiento de hecho permite $V(s)<a$ en (Frente).

Sea $u=\min(t,a/16)$. Con probabilidad al menos $1-Ce^{-c u}$, simultáneamente para todo perfil inicial, si hay testigo su posición a tiempo $u$ es mayor o igual que $u/2$. En efecto la probabilidad de que exista algún camino desde cero cobrando $a$ marcas antes de $u$ es a lo sumo $2^a\mathbb P(\operatorname{Pois}(u)\ge a)$ por unión sobre las palabras de decisiones de quedarse o avanzar. Una palabra fija se realiza más rápidamente eligiendo la primera marca disponible de cada tipo, con esperas exponenciales independientes por Markov fuerte. Por otro lado el mayor $i$ con $B_i\le u$ tiene ley de Poisson de media $u$ menos uno. Aplicando las dos cotas exponenciales y (Frente) se obtiene lo afirmado. Se puede cambiar $1/2$ por cualquier fracción fija menor que uno ajustando las constantes.

**Límite de la prueba.** El control excepcional en el futuro tiene costo absoluto. No proporciona una cota relativa a $B(t)$ en (EsperaLarga). En el pasado queda por tratar la parte con $D_a<8\log a$, en especial cuando una sola marca de la fila anterior atravesó el tramo entero. El argumento de la zona vacía no da ninguna ganancia si $D_a=0$.
