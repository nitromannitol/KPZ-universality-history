# Una prueba con dos corrientes ordinarias en una ventana temporal

**13 de diciembre de 2026. Resultado parcial bajo (CU).** Presentamos una condición suficiente para (IterarEntrada) de [objetivo.md](objetivo.md) §27. Sólo usa una corriente ordinaria fija y otra corriente independiente recorrida al revés, a la **misma** pendiente. Se evita comparar una cola de longitud finita con corrientes a pendientes perturbadas. Para eso se trabaja con un máximo que admite toda trayectoria que pase por un tubo en algún corte. La versión final de §6 sólo pide la probabilidad de que los dos máximos estén en el intervalo central de longitud uno, aceptando todos los empates. Queda por probar la cota para esa probabilidad.

## 1. Dos corrientes y una fila

Sea $\pi_r$ la ley ordinaria de los incrementos de una corriente anclada en cero, con pendiente espacial $r$, $c=v'(r)$ y velocidad $v=v(r)>1$. Sean $A,B$ independientes de ley $\pi_r$ y $N$ un reloj de Poisson bilateral de tasa uno independiente de ambas. Escribimos
$$
 D(u)=(U_N A)(u),\qquad C(u)=(U_{\check N}B)(-u),\qquad
 \check N=\{-z:z\in N\},
$$
donde $U$ es la cola de [A] (Cola), con la notación de [objetivo.md](objetivo.md) §25. En particular $D$ es la altura de salida en la orientación directa sin reanclaje. $C$ es la de salida en la orientación inversa sin reanclaje. Para $R\ge1$ ponemos
$$
 \begin{aligned}
 M_R^{\rm loc}
   &=\max\left\{D(0)+C(0),\ \sup_{|u|\le R}\big(D(u)+B(-u)\big),\
                  \sup_{|u|\le R}\big(A(u)+C(u)\big)\right\},\\
 d_R&=\big[1+D(0)^+ + C(0)^+ - M_R^{\rm loc}\big]^+,\\
 a_R(A,N^-)&=\mathbb E[d_R\mid A,N^-],
 \qquad N^-=N|_{(-\infty,0)} .
 \end{aligned}
\tag{ContactoVentana}
$$
Los supremos pueden tomarse sobre tiempos racionales interiores. Casi seguramente no hay saltos simultáneos de las dos funciones en cada suma ni saltos en los extremos. Es importante usar el mismo $N$ en los dos sentidos, revelando sólo su pasado en la predicción. Se tiene entonces $0\le d_R\le1+\min((-D(0))^+,(-C(0))^+)$ y todos los momentos locales son finitos por las leyes de los gradientes.

**Proposición.** Para $2<p\le3$ basta para la potencia $p$ de la presión y por tanto para (IterarEntrada) que, localmente en compactos interiores de pendientes,
$$
                  \mathbb E\,a_R(A,N^-)^2
              \le C R^{-3(p-1)/(p+1)}\qquad(R\ge1).
\tag{PruebaVentana}
$$
En el extremo se pide $C R^{-3/2}$. También basta la cota que se da en §5 usando únicamente dos corrientes sin reloj adicional. No se supone la potencia $p$ en las pruebas.

## 2. Máximo sobre trayectorias que pasan por una región

Fijamos un entero $n>0$ y un tiempo $T>0$. En la recta tomamos una corriente ordinaria $D_0$ anclada en cero a tiempo cero y otra corriente ordinaria independiente, leída al revés en $C_{n+1}$, anclada en cero a tiempo $T$. Con los relojes independientes $N_1,\ldots,N_n$ en todas las épocas de las filas interiores, independientes de esas fronteras, formamos
$$
      D_i=U_{N_i}D_{i-1},\qquad
      C_i(u)=(U_{\check N_i}[C_{i+1}(-\,\cdot\,)])(-u)
           \qquad(1\le i\le n).
$$
No se reancla en los pasos. Para cada corte entre $i$ e $i+1$ los incrementos de $D_i,C_{i+1}$ son independientes y ordinarios en sus respectivas orientaciones. Además la colección de $D_i$ tiene la ley de las alturas ordinarias en la recta con el anclaje indicado. Es [A] (Cola) y la independencia de las filas siguientes respecto de la corriente completa de entrada. Para $C_i$ se aplica lo mismo tras reflejar espacio y tiempo y desplazar el origen. Estas afirmaciones marginales admiten prolongaciones independientes con más filas y tiempos en la orientación correspondiente.

Sea $W>0$. Tomamos como variable $M$ el supremo de las cantidades
$$
 \begin{array}{ll}
        D_i(u)+C_{i+1}(u),&0\le i\le n,\\
        D_i(u)+C_i(u),&1\le i\le n
 \end{array}
 \qquad(0\le u\le T,\quad |i-cu|\le W)
\tag{TuboVentana}
$$
en los cortes racionales admisibles y los extremos deterministas de los intervalos para cada $i$. Sólo se usan esos cortes, evitando así contar una misma marca en las dos partes de la segunda suma. A parámetros fijos la variable tiene momentos de todo orden por las cotas de gradiente, los momentos de la corriente en tiempo finito y monotonía temporal de las alturas en sus respectivos sentidos.

En cada término del primer tipo se concatena una lista directa que ha utilizado las filas $1,\ldots,i$ con una lista posterior en $i+1,\ldots,n$. Cada fila usada requiere al menos una marca. Los pesos son uno por marca y se añaden las primas de las fronteras en el tiempo de la primera y última marca. Si alguna mitad no contiene filas, se evalúa esa frontera en el corte. En la segunda suma la fila $i$ se usa en ambas mitades, con listas en tiempos disjuntos que se concatenan. Estas afirmaciones se obtienen desplegando (Cola) en cada orientación. Las dos primas son respectivamente no decreciente y no creciente al aumentar el tiempo directo. Así se pueden prolongar las listas hasta las marcas extremas disponibles sin pérdida. Los supremos en las colas son finitos y alcanzados por las leyes fuertes en ambas orientaciones y $v>1$.

Insertamos una marca en $(i,s)$, con $1\le i\le n$, $R\le s\le T-R$ y $|i-cs|\le W-cR-2$. Denotamos por $\Delta_{i,s}$ el aumento. Casi en todo $s$ no hay coincidencias con los cortes de la definición. Toda lista de mayor valor que el supremo previo debe usar la marca insertada. Antes de la marca la lista ya usó la fila $i$ o se encuentra lista para entrar en ella desde $i-1$. Por lo tanto su valor hasta allí, sin el cobro de la inserción, es a lo sumo $\max(D_i(s),D_{i-1}(s))$ en el ambiente sin inserción. La lectura inversa da la cota $\max(C_i(s),C_{i+1}(s))$ en la otra parte. Para una lista vacía en la frontera se usa la monotonía de la prima. Los cortes de la variable anterior incluyen ambas sumas de (ContactoVentana) con el mismo anclaje, pues se admiten las filas $i-1$ e $i$ para $|u-s|\le R$. Incluyen también el término central del segundo tipo de (TuboVentana), por aproximación racional en $s$. Resulta
$$
     0\le\Delta_{i,s}M
      \le [1+\max(D_i(s),D_{i-1}(s))+
                   \max(C_i(s),C_{i+1}(s))-M]^+
      \le d_R .
\tag{CorteVentana}
$$
A la derecha se leen $A(u)=D_{i-1}(s+u)-D_{i-1}(s)$, $B(u)=C_{i+1}(s-u)-C_{i+1}(s)$ y $N=N_i-s$. El par de corrientes tiene la ley independiente de §1, incluso cuando hay filas muy próximas a las fronteras. La variable $M$ puede usar trayectorias que visitan la región en un único corte. No haría falta que la trayectoria completa que usa la marca estuviera confinada en el tubo.

## 3. La proyección en las marcas de una banda interior

Sea $\mathcal D$ un conjunto determinista de tiempos y filas de inserción admisibles en (CorteVentana), y $\mathcal P$ la información de los relojes restringidos a él. Para $F$ un recorte no decreciente de Lipschitz uno de $M$ menos una constante determinista, afirmamos que
$$
         \operatorname{Var}\mathbb E[F\mid\mathcal P]
              \le |\mathcal D|\,\mathbb E a_R^2 ,
\tag{ProyeccionVentana}
$$
donde $|\mathcal D|$ es la suma de las longitudes por fila. En efecto se revelan las marcas de $\mathcal D$ por filas y dentro de cada fila en orden temporal. Para el integrando de la martingala compensada se toma la predicción de $\Delta_{i,s}F$ dada la parte ya revelada de $\mathcal D$. Es la representación por inserción de [objetivo.md](objetivo.md) §25.4, aplicada a esa restricción determinista de los relojes. Para verificar el predictor se puede integrar contra una prueba predecible simple. Mecke en el conjunto revelado conserva la prueba y la compensación resta la variable sin inserción. La totalidad en segunda norma se obtiene en cada fila con las exponenciales de conteos de intervalos disjuntos como allí, y se suman las diferencias ortogonales en filas.

Podemos ampliar la información previa en Jensen a $D_0$ y las filas $1,\ldots,i-1$ completas y $N_i$ hasta $s$ excluido. En esa información $A,N^-$ están dadas. $B$ y el futuro de $N_i$ conservan la ley independiente de §1, pues usan las filas posteriores y la frontera derecha independiente para $B$, y los incrementos nuevos de la fila $i$ para el reloj. Así (CorteVentana) y la isometría dan (ProyeccionVentana). El argumento no estima el error de un test de localización en la ley sesgada por el cuadrado de una densidad.

## 4. En un fallo de presión la proyección tiene varianza grande

Tomamos la selección de [multilineas.md](multilineas.md) §2 con las escalas de [cruces.md](cruces.md) §2. En particular $2<p_-<p_0<p$, $c_0 H^{p_0}\le t=o(H^p)$, $R=\sqrt{tH}$, $H\to\infty$ y $r$ la pendiente del récord. Sea $u=\tau t$, $l=cu+O(R)$ entero y $z,\pi,D_*>0$ fijos para el puente alto de [multilineas.md](multilineas.md) §24.3. En duración $u$ una semilla alcanza su traslado en $l$ con premio inclinado a $r$ de al menos $uv+zH$, dentro de una banda de radio $D_*R$ alrededor del segmento, con probabilidad al menos $\pi$. Se trabaja aquí en la recta.

Elegimos $J$ entero grande fijo y
$$
          j_0=\lfloor c R\rfloor,\qquad
          n=2j_0+Jl,\qquad T=Ju+2R,\qquad W=C_0 J R
$$
con $C_0$ fijo suficientemente grande. Desde $(j_0,R)$ hasta $(j_0+Jl,T-R)$ pedimos $J$ puentes altos concatenados. El evento $E$ tiene probabilidad $\ge\pi^J$ por independencia en los tramos de tiempo. Usa sólo los relojes de las bandas de esos puentes en las filas intermedias entre sus extremos, pues los avances son siempre a derecha. Esas restricciones componen $\mathcal D$ con $|\mathcal D|\le C_J t R$, y son admisibles en (CorteVentana) por $|l-cu|\le C R$. El valor en el corte de la última llegada, por la primera opción de (TuboVentana), en $E$ es al menos
$$
      D_{j_0}(R)+J(uv-rl+zH)+C_{j_0+Jl+1}(T-R).
$$
En efecto son las marcas que actualizan las alturas directas de la semilla, y el último corte se puede aproximar por racionales. Las dos alturas de borde están a distancia $o(H)$ en primera norma de $Rv-r j_0$. Para cada una basta el déficit del puente (PuBi) de [I] en duración $R$ y dirección característica, pagando la falta de acceso con el perfil inicial en el destino y la cota exponencial del cono. La media del incremento centrado es cero por estacionariedad y la primera norma es el doble de la media del déficit. La escala es $\le H(R/t)^{1/p}=o(H)$ y $R$ excede $H^{1/1000}$. Así, a $J$ fijo,
$$
        \mathbb P\{E,\ M<Tv-rn+3zJH/4\}=o(1).
\tag{AltoVentana}
$$

### 4.1. Control ordinario en todo el tubo

Se tiene
$$
 \lim_{J\to\infty}\limsup_{\rm récord}
        \mathbb P\{M>Tv-rn+zJH/4\}=0 .
\tag{NormalVentana}
$$
Damos el argumento para $D_i(s)+ri-sv$. Consideramos cualquier lista finita de los cortes del tubo y paramos en el primero que excede $b JH$ en esa cantidad, con $b>0$ fijo pequeño. Revelamos cronológicamente en la ley directa ordinaria de la recta. El anclaje es $D_0(0)=0$ y los relojes posteriores al instante elegido son nuevos para la evolución directa. En particular la revelación para esta estimación marginal no es la de §3.

Prolongamos desde ese sitio hasta el destino determinista $\lfloor c U\rfloor$ a tiempo
$$
             U=t(C_1 J)^{2p_-/(p_-+1)} .
$$
Tomamos $C_1$ grande fijo según $C_0$ y luego $J$ grande, de modo que $U\ge2T$ y $R_U=\sqrt{U B_U}=C_1 JR$, $B_U=H(C_1 J)^{2/(p_-+1)}$ para todo índice suficientemente avanzado del récord. El desplazamiento solicitado difiere del característico en a lo sumo $W+2=O(R_{U-s})$, pues $U-s\in[U/2,U]$. Es positivo para los índices grandes. El déficit del puente en primera norma salvo pérdida de acceso es $\le C B_U$ por (PuBi) en [I] o la verificación de [cruces.md](cruces.md) §2. Las constantes son independientes de $J$ en el orden de límites fijado. En particular con probabilidad condicional al menos $1/2$ el premio inclinado es $\ge (U-s)v-C' B_U$, incluyendo la condición de acceso. Como $B_U=o_{J\to\infty}(JH)$, basta acotar el exceso de la altura directa en el destino determinista a nivel $b JH/2$. Su primera norma centrada es $O(B_U)$ por el mismo argumento de puente y media cero del párrafo anterior. Markov da una cota $O_b(B_U/(JH))$ uniforme en la lista. Se pasa a todas las observaciones por unión creciente.

Para los $C_j(s)$ usamos la misma estimación invirtiendo espacio y tiempo. El desplazamiento respecto del anclaje es $n+1-j$, la duración $T-s$, y la anchura pedida sigue siendo $O(JR)$ porque $|n-cT|\le C J R$. Los centros de las dos alturas de la primera opción de (TuboVentana) suman $Tv-rn$, y en la segunda hay sólo una constante adicional $-r$. Una elección pequeña de $b$ y la unión de las dos excepciones dan (NormalVentana).

### 4.2. Comparación de las cotas

Fijamos $J$ grande para que la probabilidad de (NormalVentana) sea a lo sumo $1/4$ avanzando lo suficiente en el récord. Usamos $F$ igual a $M-Tv+rn$ recortado entre $zJH/4$ y $3zJH/4$. La media de $F$ no excede el extremo inferior más un cuarto de su oscilación, y en $E$ la media condicional alcanza el extremo superior salvo $o(H)$ por (AltoVentana), a $J$ fijo. Como $E$ es medible en $\mathcal P$, Jensen da
$$
                \operatorname{Var}\mathbb E[F\mid\mathcal P]\ge c_J H^2 .
$$
Con (ProyeccionVentana) resulta
$$
            \boxed{\displaystyle
              \mathbb E a_R^2\ge c'_J H^2/(tR)=c'_J(H/R)^3 .}
\tag{FalloVentana}
$$
Pero $H/R^{2/(p+1)}=(H^p/t)^{1/(p+1)}\to\infty$. Esto contradice (PruebaVentana). Para $p=3$ el regreso a (Objetivo) se obtiene por [I] (Vacio), y para cada $p$ se aplica el sentido directo de (IterarEntrada).


## 5. Retirar el reloj adicional

### 5.1. Un criterio con sólo dos corrientes ordinarias

Sean $X,B$ independientes de ley $\pi_r$. Denotamos por $0<\tau_1<\tau_2<\cdots$ los tiempos de salto de $X$ posteriores a cero, $\tau_0=0$, $J=\Delta X(\tau_1)$ y
$$
 V(X,B)=\sup_{j\ge0}\big(j+B(-\tau_j)\big),\qquad
 L_R(X,B)=\sup_{|u|\le R}(X(u)+B(-u)).
$$
La letra $J$ designa aquí el tamaño de un salto. Se tiene $V\ge0$, con máximo alcanzado por las leyes fuertes. Una condición suficiente para (PruebaVentana) es
$$
 \boxed{\displaystyle
 \mathbb E_X\!\left(\mathbb E_B
           [J+V(X,B)-L_R(X,B)]^+\right)^2
       \le C R^{-3(p-1)/(p+1)}.}
\tag{CorrientesVentana}
$$
En efecto en (ContactoVentana) tomamos $X(u)=D(u)-D(0)$. Sus saltos son exactamente las marcas de $N$. Por monotonía de la entrada $J\ge1+(-D(0))^+$. Además $C(0)^+=V(X,B)$ por la fórmula de la cola inversa. Al usar sólo $D(0)+L_R(X,B)$ como minorante del máximo local se obtiene la dominación por el integrando. Se amplía primero en Jensen la información de $A,N^-$ a $A,N$. Después se integra en $B$ independiente, y $X$ tiene la ley ordinaria por estacionariedad entre filas.

### 5.2. Dos ganadores en un mismo tramo de saltos unitarios

Para cada salto $x$ de $X$ ponemos
$$
 \sigma_x=\inf\{y>x:\Delta X(y)>1\},\qquad
 W_x(R;X,B)=
 \left\{\text{algún máximo de }X(u)+B(-u)\text{ en }[x-R,x+R]
                  \text{ se alcanza en }[x,\sigma_x)\right\}.
$$
Admitimos todos los empates. Se toma la intersección del tramo con la ventana observada. Basta, con $\alpha=3(p-1)/(p+1)$,
$$
 \boxed{\displaystyle
 \mathbb E_X \sum_{x\in(0,1]:\Delta X(x)>0}
       (\Delta X(x))^2\,\mathbb P_B(W_x(R;X,B)\mid X)^2
             \le C R^{-\alpha}.}
\tag{GanadoresVentana}
$$
La suma usa la ley ordinaria y equivale al promedio de Palm por **salto** de $X$ trasladando $x$ a cero. La intensidad de saltos es uno. Las dos réplicas de $B$ sólo comparten $X$. El peso de tamaño de salto se deja explícito.

**Prueba.** En (ContactoVentana) insertamos una marca en cero y llamamos $D'=U_{N+\delta_0}A$. Antes de cero nada cambia y a tiempo cero $D'(0)=1+D(0)^+$. Para $u>0$, el mejor candidato adicional es el que utiliza la inserción y luego sigue cobrando las marcas de permanencia. Por ello
$$
           D'(u)=\max\{D(u),D'(0)+N(0,u]\}.
$$
La ganancia en cero es $J'=1+(-D(0))^+$, que es también el salto de $D'$ allí. Si $d_R>0$ entonces $D'(0)+V(X,B)$ es estrictamente mayor que el máximo anterior de $D(u)+B(-u)$ sobre $[-R,R]$. Sea $\tau_j$ un tiempo que realiza $V(X,B)$ usando los saltos originales, admitiendo $j=0$. Si $\tau_j\le R$ el candidato usando la inserción da el máximo de $D'(u)+B(-u)$ en la ventana, en $\tau_j$. En efecto para un candidato posterior a cero que la usa, el mejor tiempo con $k$ marcas posteriores es $\tau_k$ porque $B(-u)$ es no creciente. Además si $j>0$, en cada marca de $(0,\tau_j]$ la nueva altura creció en exactamente uno. De haber crecido más en alguna, el antiguo $D$ la habría alcanzado allí y la ventaja estricta sería imposible en $\tau_j$. Una vez $D'=D$ tras la inserción la igualdad persiste. Así la observación pertenece al tramo de (GanadoresVentana).

El costo en segunda norma de que algún maximizador de $V$ esté después de $R$ es menor que toda potencia inversa de $R$. Para verificarlo basta acotar la probabilidad de que en algún $u\ge R$ se tenga $N(0,u]+B(-u)\ge0$. En efecto $J'$ tiene momentos de todo orden y $d_R\le J'$. En cada $u\in[k,k+1]$ el conteo se acota por $N(0,k+1]$ y el otro sumando por $B(-k)$. Se usa la separación $v-1>0$ en el compacto. Para la cola negativa de la corriente ordinaria a tiempo $k$ basta el puente de duración $k$ desde la fila a desplazamiento $\lfloor ck\rfloor$ del destino y el control espacial de la entrada centrada, con (Pu) y (EspP) de [F] a la potencia previa $p_0>2$. Sus costos en norma $q$ son $O_q(k^{1/p_0}+k^{2/(p_0+1)})=o(k)$ por una potencia, agregando la excepción exponencial de acceso. Para el otro término se usa Poisson. Markov con $q$ grande permite sumar en $k$.

Ampliando a $A,N$ en Jensen se tiene en consecuencia
$$
  \mathbb E a_R^2\le
   2\mathbb E_{A,N}\left[(J')^2
        \mathbb P_B(W_0(R;D',B)\mid A,N)^2\right]+C_q R^{-q}
$$
para cada $q$. La prueba de ganadores no cambia al reanclar las alturas. Al deshacer la inserción por Mecke en $N$ y trasladar en tiempo se obtiene exactamente el lado izquierdo de (GanadoresVentana) en la esperanza de la derecha. En esta traslación se usa el cambio opuesto de origen para $B$, independiente y estacionario en incrementos. Esto demuestra la suficiencia.

### 5.3. Una versión sin pesos con una pérdida arbitrariamente pequeña

Definimos
$$
 \mathcal W_R=
 \mathbb E_X\Big(\mathbb P_B\{\text{algún máximo de } X(u)+B(-u)
        \text{ sobre }[-R,R]\text{ está en }[0,1]\mid X\}\Big)^2 .
$$
Para $R\ge 8$ y todo $\epsilon>0$ el lado izquierdo de (GanadoresVentana) es a lo sumo
$$
                    C_\epsilon R^\epsilon\mathcal W_{R/2}
                     + C_{\epsilon,q}R^{-q}
\tag{SinPesoVentana}
$$
para cada $q$ fijo. En particular el exponente $3/2$ para $\mathcal W_R$ daría todas las potencias **estrictamente** menores que tres por esta vía. En §6 se recupera la potencia tres a partir de la hipótesis sin pesos mediante otro argumento.

Para probarlo, con $b>0$ pequeño descartamos que la cantidad de saltos de $X$ en $(0,1]$ o su tamaño máximo sean mayores que $R^b$. El costo es menor que toda potencia inversa por los momentos de todo orden de $X(1)$ y $X(0)=0$. También descartamos que no aparezca ningún salto de tamaño mayor que uno entre $1$ y $1+R^b$. En esa excepción el incremento de $X$ es igual al conteo de Poisson de su fila. Su probabilidad se acota como para $V$ en §5.2, sin necesitar independencia entre el conteo y el incremento. Se usa Hölder para incluir el peso de los saltos. En el evento restante todos los tramos se cubren con $O(R^b)$ intervalos $[j,j+1]$, $j$ enteros no negativos. Para cada uno el ganador pedido debe ganar también en $[j-R/2,j+R/2]$ si cae allí, para $R$ grande y $b<1$. La segunda norma en $X$ de la probabilidad condicional de este último evento es $\sqrt{\mathcal W_{R/2}}$ por traslación. La desigualdad triangular paga $O(R^{2b})$ después de elevar al cuadrado, y los pesos con el número de saltos pagan a lo sumo $R^{3b}$. Basta elegir $5b<\epsilon$. Esto da (SinPesoVentana).


## 6. Eliminar la pérdida mediante un corte horizontal

**Mejora de §5.3.** En realidad basta la condición sin pesos de esa sección a la potencia exacta. Con dos corrientes independientes $X,B$ de ley $\pi_r$ y $\alpha=3(p-1)/(p+1)$, es suficiente para (IterarEntrada) y la potencia $p$ que
$$
 \boxed{\displaystyle
 \mathcal W_R=
 \mathbb E_X\!\left(\mathbb P_B
   \big\{\exists u\in[0,1]:X(u)+B(-u)=
       \sup_{|s|\le R}(X(s)+B(-s))\mid X\big\}\right)^2
       \le C_K R^{-\alpha}.}
\tag{DosCorrientes}
$$
Para $p=3$ la potencia pedida es $3/2$. Las dos pruebas del máximo tienen **una sola corriente común**, y en cada una la corriente recorrida al revés es ordinaria e independiente. Esta demostración usa los §§2–4 con un corte espacial adicional. En particular no demuestra una implicación de (DosCorrientes) hacia (GanadoresVentana).

### 6.1. El corte espacial con revelación por filas

Trabajamos en toda la recta con relojes bilaterales. En ellos realizamos las alturas ordinarias $h_i(u)$ en sentido directo y $a_i(u)$ en sentido reflejado, invirtiendo espacio y tiempo. Aplicamos la construcción de [A] en ambas orientaciones. Los incrementos de $h_i$ y los gradientes hasta $i$ en tiempo $u$ usan sólo filas $\le i$ hasta $u$. En los reflejados se usan filas $\ge i$ desde $u$ en adelante. Esto se deduce de la versión causal en tiempo y filas de [prediccion_fila.md](prediccion_fila.md) §2 y [A] (Cola). Las lecturas de tiempo reflejado en una marca incluyen la marca en el instante correspondiente sólo al usar la trayectoria continua por la derecha en la orientación reflejada. En las comparaciones en ambas orientaciones a un mismo tiempo se utilizan cortes deterministas, salvo indicación expresa.

A tiempo cero escribimos $h_i,a_i$ y $b_i=\max(a_i,a_{i+1})$. En ese instante los dos perfiles tienen gradientes enteros ordinarios independientes por separación en tiempo. Usaremos
$$
 \mathcal B_i(s)=\sigma(N_j:j<i)\vee\sigma(N_i|_{(-\infty,s)}),\qquad
 \mathcal B=\mathcal B_0(0),\qquad
 \|Y\|_*=\|\mathbb E[Y\mid\mathcal B]\|_2 .
$$
En particular el perfil $h$ a la derecha de cero está **oculto**. Para radios $L\ge1$ ponemos
$$
 \begin{aligned}
 m_L&=\max_{|j|\le L}(h_j+b_j),\qquad
 Z^L=\exp\{\theta(h_0+b_0-m_L)\},\qquad
 \bar Z^L=\exp\{\theta(h_{-1}+a_0-m_L)\},\\
 p^L&=[1+\max(h_0,h_{-1})+b_0-m_L]^+,\\
 w(L)&=\| Z^L\|_*,\qquad \bar w(L)=\|\bar Z^L\|_*,\qquad
 d(L)=\|p^L\|_*,\qquad q(L)=\|\mathbf1_{\{p^L>0\}}\|_* .
 \end{aligned}
$$
Estas normas decrecen al aumentar $L$. Las dos exponenciales son $\le1$, la segunda por $b_{-1}\ge a_0$. El segundo numerador usa $a_0$, sin consultar $a_{-1}$, para que los relojes reflejados relevantes estén ocultos al proyectar. En un corte en $(i,s)$ se entienden las mismas expresiones centradas en $i$ usando la información $\mathcal B_i(s)$.

En el fallo de §4 vale también
$$
                     d(R)^2\ge c_J H^2/(tR).
\tag{EspacialVentana}
$$
En efecto anclamos $h_0(0)=0$ y $a_{n+1}(T)=0$. Definimos $M$ como en (TuboVentana) permitiendo todas las filas de la recta en la banda, con $D_i(u)=h_i(u)$ y $C_i(u)=a_i(u)$ y los mismos cortes deterministas. Los dos sumandos por sitio equivalen a $h_i(u)+b_i(u)$. Las estimaciones de §4 se conservan, pues en ellas sólo se usaron los procesos marginales y el puente interior.

Para una inserción en $(i,s)$ de la banda de los puentes, si el corte considerado es posterior a $s$ y su valor mejora, se usa el camino directo que cobra esa inserción. Trasponiendo el tramo desde la inserción al corte se obtiene el mayorante $1+\max(h_i(s),h_{i-1}(s))+b_i(s)$ para el valor mejorado. Para un corte anterior se aplica lo mismo en sentido inverso. Se usa la identidad de trasposición de [multilineas.md](multilineas.md) §12.2. El reflejado actualizado en $j$ reemplaza $b_j$ por $1+b_j$ y $b_{j-1}$ por $\max(b_{j-1},1+b_j)$ con valores previos. Las concatenaciones usan los conos finitos de las observaciones. El anclaje de las dos entradas no cambia por la inserción interior. Como el máximo anterior incluye todos los sitios a distancia $\le R$ de $i$ en el corte $s$ por aproximación racional, el aumento se acota por la traslación de $p^R$. En la isometría de (ProyeccionVentana) se siguen revelando las marcas de $\mathcal D$ **por filas** y se amplía la información previa sólo a $\mathcal B_i(s)$. Esto da (EspacialVentana).

### 6.2. Desplazar el corte y promediar el denominador

Daremos las versiones interiores de §§15–16 y §26 de [objetivo.md](objetivo.md). Tomamos $1\le S\le L/100$ y la losa de tiempos $(0,S]$. Escribimos $m'=\max_{|j|\le L/2}(h_j(S)+b_j(S))$, evolucionando con las mismas marcas. Salvo probabilidad $\le Ce^{-c L}$ se tiene $m_L\ge m'$, porque todos los caminos hacia esa ventana parten de $[-L,L]$, por el cono de Poisson. El control vale en la ley ordinaria, suficiente para cargar una excepción absoluta a las exponenciales acotadas.

Para $Z^L$ tomamos $z=h_0(0)$, $H_l$ el premio de la semilla en cero hacia $l\ge0$ en la losa. Para $\bar Z^L$ tomamos $z=h_{-1}(0)$ y $H_l$ el premio de una lista que espera para entrar en cero en una marca de la fila cero y termina en $l$. Sin acceso ponemos $H_l=-\infty$. En los dos casos se tiene $h_l(S)\ge z+H_l$. Para el segundo basta mantener la altura en $-1$ hasta la primera marca elegida y entrar allí. Al desplegar el reflejado, $b_0(0)$ en el primer caso es $\max_l(H_l+b_l(S))$. En el segundo, si hubo una marca de cero, $a_0(0)$ es también ese máximo con la espera. En efecto la primera marca cronológica en cero permite cobrar y después elegir entre las dos filas, cuya mejor continuación es la máscara en cero. Las listas que opten por una entrada posterior no son mejores, pues se pueden cobrar las marcas anteriores quedándose. Si no hay marca de cero, $a_0(0)=a_0(S)$ y se trata ese caso aparte.

Ponemos $X_l=e^{\theta H_l}$ y, para $0\le l\le L/4$,
$$
 U_l=\min\{1,e^{\theta(z+b_l(S)-m')}\},\qquad
 B_l=\mathbb E[U_l\mid\mathcal B_l(S)].
$$
El producto $X_l U_l$ es menor o igual que la exponencial con numerador $h_l(S)+b_l(S)$ y máximo centrado en $l$ de radio $L/8$, ya que $h_l(S)\ge z+H_l$ en el acceso. Por tanto $\|X_l B_l\|_2\le w(L/8)$, trasladando simultáneamente el registro y las alturas. En el otro sentido, fuera de los errores de cono, la exponencial inicial se acota por $\sum_{l\le L/4}X_l U_l$. En efecto se toma un ganador para la máscara y el recorte por uno es inactivo con acceso. La posibilidad de acceso desde cero hasta $l>L/4$ tiene probabilidad $\le Ce^{-c L}$. En el caso de $\bar Z^L$ sin marcas de cero la cota separada es
$$
 \mathbf1_{\{N_0(0,S]=0\}}
       \min\{1,e^{\theta(h_{-1}(0)+a_0(S)-m')}\}.
$$
Por $h_{-1}(S)\ge h_{-1}(0)$, al proyectar el segundo factor en $\mathcal B_0(S)$ su norma dos no excede $\bar w(L/8)$. Cauchy–Schwarz en la proyección sobre $\mathcal B$ da un costo $e^{-S/2}\bar w(L/8)$.

Precisamos la comparación de covarianzas que se usará dos veces. Si se revela entre $\mathcal B_l(S)$ y $\mathcal B_M(S)$ con $l<M\le L/8$, el salto del predictor de $U_l$ en $(k,s)$, $0<s<S$, para las filas reveladas está acotado en módulo por
$$
              \theta\,\mathbb E[\Delta_{k,s}m'\mid\mathcal B_k(s)] .
$$
En efecto $z$ y $b_l(S)$ no se alteran con la inserción al usar anclajes en las fronteras de tiempo en cero y $S$. Esta última precaución interesa para las alturas absolutas. Los cocientes que se usan son invariantes ante sendos cambios de constantes. Por el argumento de (EspacialVentana),
$$
 \left\|\mathbb E[\Delta_{k,s}m'\mid\mathcal B_k(s)]\right\|_2
             \le d(L/8)+C e^{-cL}
                  \qquad(0\le k\le L/8).
\tag{DenVentana}
$$
Para verlo, el máximo $m'$ domina el máximo local en el corte de inserción de radio $L/8$ salvo que algún camino desde esa ventana llegue fuera de $[-L/2,L/2]$ en el tiempo restante. La excepción cuesta $Ce^{-cL}$ por el cono y Hölder, usando que el aumento nunca excede la ganancia en la propia fila en la inserción, de momentos locales uniformes. Estas estimaciones de saltos también valen para la revelación entre $\mathcal B$ y $\mathcal B_l(S)$. Los registros intermedios pueden incluir tiempos exteriores a la losa. Se usa la isometría polarizada sólo contra variables de los relojes de la losa, cuyos predictores tienen saltos nulos en los tiempos exteriores por independencia. Se puede truncar primero cada reloj en tiempo y pasar en segunda norma como en (AreaFila).


### 6.3. Afinidad y sucesos de probabilidad pequeña

Para todo $\theta>0$, $\epsilon>0$ y $L$ suficientemente grande,
$$
 \begin{aligned}
 w(L)&\le\epsilon w(L/8)+C_{\theta,\epsilon}d(L/8)+C e^{-cL},\\
 \bar w(L)&\le C w(L/8)+\epsilon\bar w(L/8)+C e^{-cL}.
 \end{aligned}
\tag{AfinVentana}
$$
En la segunda línea se toma $S$ fijo grande con $e^{-S/2}<\epsilon$. Fuera del término sin marcas se usa, para cada $l$,
$$
 \|\mathbb E[X_l U_l\mid\mathcal B]\|_2
       \le\mathbb P(\operatorname{Pois}(S)\ge l)^{1/2}w(L/8).
$$
En efecto tras proyectar en $\mathcal B_l(S)$ se obtiene $X_l B_l$. Por Cauchy–Schwarz en la proyección a $\mathcal B$ se paga la raíz de la probabilidad de acceso. El acceso usa sólo relojes en filas $\ge0$ a tiempos positivos, independientes de $\mathcal B$.

Para la primera línea se aplica además la contracción de (AfinDos). Para $l$ fijo y $0\le V\le b$ función de los relojes de $0,\ldots,l$ en la losa, se tiene
$$
 \|\operatorname{Cov}(V,U_l\mid\mathcal B)\|_2
       \le \theta b S(l+1)\big(d(L/8)+C e^{-cL}\big).
$$
En efecto en la revelación hasta $\mathcal B_l(S)$ los saltos del predictor de $V$ están acotados por $b$ y se usa (DenVentana) en la identidad de covarianza seguida de Jensen y Minkowski. Para $V=X_l\wedge b$, $b_*=\|V\|_2$, la estimación para $V^2$ y $V^2 B_l\le V X_l B_l$ dan
$$
 b_*^2\|\mathbb E[U_l\mid\mathcal B]\|_2
       \le b_* w(L/8)+C_{b,S,l,\theta}\big(d(L/8)+e^{-cL}\big)
$$
por independencia de $V$ y $\mathcal B$. Al aplicarla a $V$ y usar Cauchy–Schwarz en $\{X_l>b\}$ se obtiene
$$
 \|\mathbb E[X_l U_l\mid\mathcal B]\|_2
 \le\big(\mathbb E V/b_*+\mathbb P(X_l>b)^{1/2}\big)w(L/8)
       +C'_{b,S,l,\theta}\big(d(L/8)+e^{-cL}\big).
$$
Por [afinidad.md](afinidad.md) §§1–3 la suma de $\mathbb E X_l/\|X_l\|_2$ para las semillas sin espera se hace arbitrariamente pequeña eligiendo $S$ grande. Se fija luego un corte de $l$ suficientemente grande para que la cola de Poisson del primer argumento sea pequeña, y después $b$ grande para la suma finita. Esto prueba (AfinVentana).

**Sucesos de los relojes ocultos.** Sea $E$ un evento de los relojes en las filas $0,\ldots,M$ a tiempos $(0,S]$, donde $M\le C_0(1+S)$, $1\le S\le c_0 L$ con $c_0$ suficientemente pequeño según $C_0$. Si $\mathbb P(E)\le e_*$, para $Y=Z^L,\bar Z^L$ se tiene
$$
 \|Y\mathbf1_E\|_*
 \le C_\theta\big((1+S)^3\sqrt{e_*}+e^{-c S}\big)
       \big(w(L/8)+\bar w(L/8)+d(L/8)\big)+C_\theta e^{-cL}.
\tag{RaroVentana}
$$
Para $l\ge M$ en §6.2 se proyecta primero en $\mathcal B_l(S)$, que conoce $E$. En la proyección posterior se usa como coeficiente el menor entre $\sqrt{e_*}$ y la raíz de la probabilidad de acceso. Se suma hasta $4S$ y después con la cola de Poisson. Para $l<M$ se separa el producto de medias y la covarianza en $\mathcal B_l(S)$. El producto se paga con $\sqrt{e_*} w(L/8)$ por Cauchy–Schwarz y $\mathbb E[\mathbf1_E\mid\mathcal B]=\mathbb P(E)$. Para la covarianza, al revelar hasta $\mathcal B_M(S)$, el numerador de $X_l U_l$ no cambia con una inserción en $l<k\le M$ dentro de la losa. Se tiene $X_l U_l\le1$ por la candidatura en $m'$. Como función del denominador el producto es $\theta$-Lipschitz en el intervalo de valores que recorre al insertar. En efecto con acceso se puede escribir como la exponencial sin recorte, de valor a lo sumo uno también antes de la inserción. Sin acceso permanece nulo. Por tanto (DenVentana) sigue dando el mismo control de salto con factor $\theta$. El predictor de $\mathbf1_E$ tiene suma integral de cuadrados de sus saltos de media condicional dada $\mathcal B$ a lo sumo $e_*$, por isometría. Cauchy–Schwarz en el registro oculto, filas y tiempos, seguido de la segunda norma exterior, da por término un costo
$$
              \theta\sqrt{e_* M S}\big(d(L/8)+C e^{-cL}\big).
$$
Se suma en $l<M$. Para el caso sin marcas en la fila cero basta la cota de §6.2 retirando $E$. Esto termina (RaroVentana).

### 6.4. Control de una espera grande y de la amplitud

Para $D$ grande sea $E_D$ la existencia de un óptimo de la altura reflejada en la fila cero en tiempo cero que permanezca en la misma fila durante $[0,D]$ al remontarse en sus relojes. El perfil de entrada de esa evolución está a tiempo directo $D$. Ponemos $G=|a_1-a_0|$. Para $Y=Z^L,\bar Z^L$ se tiene
$$
 \|Y\mathbf1_{\{G>D\}}\|_*+\|Y\mathbf1_{E_D}\|_*
 \le C_\theta e^{-cD}\big(w(L/8)+\bar w(L/8)+d(L/8)\big)
             + C_\theta e^{-cL^\gamma}
                  \qquad(1\le D\le L^{1/4})
\tag{ExcepcionesVentana}
$$
con $c,\gamma>0$ independientes de $\theta$.

**Testigos de las excepciones.** Para el gradiente son los de [palm_unidades.md](palm_unidades.md) §2, orientados al reflejado en los dos destinos $0,1$. Para recordar también la variante que exige permanecer en una fila, en la orientación de la construcción reflejada tomamos duraciones $s_j=L_*^j D$ y rectas iniciales con pendientes $r-d_*\vartheta^j$ para $E_D$, con $d_*>0$ pequeño fijo y $\vartheta,L_*$ como en (Orden) de esa nota. Para los gradientes se usan ambos signos. Se tiene $L_*\vartheta^4\ge2$. En el enlace del horizonte $s_j$ al horizonte $s_{j+1}$ los desplazamientos de los óptimos de la recta menor en pendiente y horizonte son menores que los del tramo final de duración $s_j$ de todos los óptimos largos, salvo error
$$
                   C(1+s_j)^2\exp(-c_0 2^jD).
$$
Para el signo positivo la desigualdad se invierte. Se usa la separación de la prueba de (Orden) antes de intercambiar colas, con tolerancias en los premios $b s_j(d_*\vartheta^j)^2$. En concreto el corto a pendiente menor tiene desplazamiento a lo sumo $cs_j-3\kappa s_j d_*\vartheta^j/4$ y el largo en su tramo final tiene desplazamiento al menos $cs_j-\kappa s_j d_*\vartheta^j/4$. Estas afirmaciones son en las coordenadas espaciales reflejadas y para el mismo destino, por (Gauss) en las dos rectas y en los tramos anteriores y el cono de Poisson. Para el primer horizonte $D$ se usa (Gauss) para el gradiente como en la nota citada. Para $E_D$ se excluye directamente el camino vertical cuyo premio es de Poisson de media $D$, porque la velocidad de la recta perturbada supera uno uniformemente. El error es exponencial en $D$.

Si un óptimo largo permanece en el destino durante las últimas $D$ unidades de tiempo, en el acierto del enlace existe un óptimo corto con la misma propiedad. En efecto si el corto se había movido en esas $D$ unidades, al comienzo de ese tramo estaba estrictamente a la izquierda del largo, pero al comienzo del tramo común estaba a su derecha. Se encuentran y se intercambian las colas. En un óptimo hacia un único destino ambos sufijos desde el encuentro tienen el mismo premio. Se puede cerrar con la recta de pendiente $r$ en cualquier duración entre $s_j$ y $L_*s_j$ con la misma estimación de error. El redondeo previo de la recta a valores enteros cuesta una constante en premios en ese último enlace.

El paso al equilibrio se hace como en §2 de esa nota, promediando el horizonte de la construcción de [A]. El suceso de permanencia usa la entrada al último tramo de duración $D$ y sus marcas. Junto con los testigos hasta un nivel fijo se puede verificar desde los gradientes al principio de la mayor duración utilizada y los relojes posteriores. Se trunca el cono, pasando en las coordenadas enteras finitas al límite de la construcción estacionaria. El error de los enlaces restantes está acotado por su serie, que tiende a cero al aumentar el nivel fijo. De este modo se obtiene la inclusión salvo nulidad en los testigos de relojes. Cada testigo de duración $S=D$ o $S=s_{j+1}$ se puede tomar en las filas $0,\ldots,\lceil4S\rceil+3$, declarando fallo si alguno de los conos hacia los destinos $0,1$ excede ese ancho. Para las pruebas con extremos intermedios se puede usar directamente como testigo el fallo de las comparaciones de desplazamientos de óptimos en los destinos citados. El costo adicional del cono es exponencial en $S$.

Para aplicar (RaroVentana) usamos los testigos de duraciones hasta $c_0 L$. Los posteriores tienen suma de probabilidades $\le C e^{-cL^\gamma}$ porque $2^jD=(s_j/D)^{\log 2/\log L_*}D$. En ellos se aplica la cota absoluta por $Y\le1$. Entre los anteriores se pagan los factores polinómicos en $S$ y las raíces de las probabilidades por (RaroVentana), además de los errores de cono exponenciales. Todo es sumable con el costo de (ExcepcionesVentana). En el intervalo de $D$ acotado se puede usar directamente (AfinVentana).

**Consecuencias.** Si $h_0\ge h_{-1}$ entonces $p^L\le1$, y $p^L>0$ implica $Z^L=1$ por integralidad. Si $h_0<h_{-1}$ entonces
$$
         p^L\le1+G,\qquad
         \mathbf1_{\{p^L>0\}}\le e^{\theta(1+G)}\bar Z^L ,
$$
porque $m_L\ge h_{-1}+a_0$ y $b_0=\max(a_0,a_1)$. Fijamos $\theta<c/2$ con el $c$ de (ExcepcionesVentana). Sumando en los niveles enteros $l<G\le l+1$ hasta $l\le L^{\gamma'}$ con $0<\gamma'<\min(\gamma,1/4)$ y usando después los momentos exponenciales ordinarios de $G$ para la cola, resulta para cualquier $\epsilon>0$ y $A$ suficientemente grande fijo
$$
 d(L)\le A q(L)+\epsilon\big(w(L/8)+\bar w(L/8)+d(L/8)\big)
                        + C_\epsilon e^{-cL^{\gamma'}} .
\tag{AmplitudVentana}
$$
La cota se refiere al costo en norma de los niveles altos, y funciona también para la indicadora sola.

Asimismo, si $F_D=\{N_0(0,D]>3D\}$, con $D$ entero suficientemente grande fijo se cumple
$$
 \|\mathbf1_{\{p^L>0\}}\mathbf1_{E_D\cup F_D}\|_*
 \le\epsilon\big(w(L/8)+\bar w(L/8)+d(L/8)\big)
                  + C_\epsilon e^{-cL^{\gamma'}} .
\tag{EsperaVentana}
$$
En efecto se excluyen primero los niveles altos de $G$ cuando $h_0<h_{-1}$ por el mismo cálculo. En los niveles restantes y en $h_0\ge h_{-1}$ basta usar (ExcepcionesVentana) para $E_D$ y (RaroVentana) para el exceso de Poisson, con los factores ahora fijos de los niveles conservados. Se elige después $D$ grande.


### 6.5. De la marca activa a un ganador temporal en un intervalo fijo

Para cada $\epsilon>0$ y $L$ suficientemente grande,
$$
 q(L)\le C_\epsilon\sqrt{\mathcal W_{L/20}}
      +\epsilon\big(w(L/8)+\bar w(L/8)+d(L/8)\big)
      + C_\epsilon e^{-cL^{\gamma'}}.
\tag{GanarVentana}
$$
Para probarlo elegimos $D$ como en (EsperaVentana). Insertamos una marca en la fila cero a tiempo cero y construimos el directo posterior $h'$ desde la entrada al instante cero. Se conserva $a(0)$ en el sentido de que se usan los relojes estrictamente posteriores a cero para su cálculo. La fila uno reflejada, que sólo usa filas $\ge1$, no registra la inserción ni siquiera en los tiempos negativos. Al trasladar las trayectorias reflejadas a tiempos negativos para la comparación de caminos se incluye la nueva marca en el paso por tiempo cero.

Si $p^L>0$, la suma $h'_0(0)+b_0(0)$ es el máximo entre $h'_i(0)+b_i(0)$ para $|i|\le L$, al actualizar sólo la fila cero. Si $a_1(0)\ge a_0(0)$, ese valor se logra en $h'_0(0)+a_1(0)$. En otro caso, en la fórmula de la cola de la fila cero reflejada hay una marca en $u>0$ tal que
$$
                       a_0(0)=a_1(u)+N_0(0,u].
$$
Fuera de $E_D$ se puede tomar $u\le D$. En efecto una elección posterior a $D$ realiza un óptimo que permanece en cero durante $[0,D]$ al remontar el tiempo reflejado. El uso de $a_1(u)$ en esa marca no requiere desempate, por no haber marcas simultáneas en filas distintas. La altura directa puede quedarse en su fila y cobrar todas las marcas de $(0,u]$. En ambos casos existe por tanto $0\le u\le D$ con $h'_0(u)+a_1(u)\ge h'_0(0)+b_0(0)$.

Salvo probabilidad $C e^{-cL}$ se tiene además, simultáneamente,
$$
            h'_0(u)+a_1(u)\le\max_{|i|\le L}(h'_i(0)+b_i(0))
                   \qquad(|u|\le L/5).
$$
En efecto para $u\ge0$ se usa la máscara completa en la fila cero a tiempo $u$, que domina $a_1(u)$. Se sigue un óptimo directo hasta el corte cero, **posterior** a la inserción, y se trasponen sus cobros a la máscara. Su origen pertenece a $[-L,0]$ salvo que el cono desde la fila cero a tiempo $L/5$ permita más de $L$ avances hacia atrás. Para $u<0$ desde la fila cero se toma un camino hacia la máscara en el corte cero por la rama que realiza $a_1(u)$. Existe porque la máscara en cero en ese tiempo es al menos $a_1(u)$, y basta tomar cualquier camino que maximice la máscara. Se prolonga el directo por ese camino. Su destino está en $[0,L]$ salvo que el cono desde cero a tiempo $-L/5$ permita más de $L$ avances. La inserción en la propia fila cero no añade avances hacia la derecha a partir de esa fila. En los dos sentidos los conos dominan las posibilidades de todos los tiempos intermedios por prolongación vertical. Los errores son exponenciales por Poisson. Se prueba primero en cortes racionales y se pasa a todos los tiempos para la suma $h'_0(u)+a_1(u)$, pues los relojes de esas filas no saltan juntos y cada valor se obtiene del lado correspondiente. En el origen se emplea directamente el corte posterior.

Concluimos que, fuera de las excepciones, un máximo temporal en $[-L/5,L/5]$ se alcanza en $[0,D]$. Se proyecta la indicadora sobre $\mathcal B$ y se pagan (EsperaVentana) y el costo de los conos por Jensen. Para el resto ampliamos en Jensen sólo a los relojes completos de las filas $\le0$. Aquí está incluido $\mathcal B$. Se conoce la trayectoria de la fila cero con la inserción y la de $a_1$ es una corriente independiente recorrida al revés porque usa las filas estrictamente positivas. La primera revelación por filas es necesaria en esta argumentación. Si se hubiese revelado el perfil completo $h(0)$, el pasado de las filas positivas podría haber dejado de ser ordinario.

Para una corriente directa $X$ dada, sea $Q_L(X)$ la probabilidad sobre $B$ de que un máximo de $X(u)+B(-u)$ en $[-L/5,L/5]$ se alcance en $[0,D]$. Sea $X'$ la corriente de la fila cero con la inserción, reanclada en cero. El término que queda al cuadrado se acota por
$$
 \mathbb E\left[\mathbf1_{\{N_0(0,D]\le3D\}} Q_L(X')^2\right].
$$
Por Mecke, trasladando la inserción a $x\in(0,1]$ y volviendo al reloj ordinario, esto es
$$
 \mathbb E_X\sum_{x\in(0,1]:\Delta X(x)>0}
       \mathbf1_{\{\#\text{ saltos de }X\text{ en }(x,x+D]\le3D\}}\,
                  Q_L(\theta_x X)^2 .
$$
En cada realización sólo pueden contribuir los últimos $3D+1$ saltos de $(0,1]$. Para ellos, si hay ganador en $[x,x+D]$ en la ventana centrada en $x$, entonces en algún intervalo $[j,j+1]$ con $0\le j\le D$ entero se alcanza el máximo en $[j-L/20,j+L/20]$. Se toma $L$ suficientemente grande según $D$. La prueba para $Q_L(\theta_x X)$ puede hacerse en esas coordenadas trasladando en el sentido opuesto la corriente independiente de ley estacionaria. Por tanto cada probabilidad se acota por la suma de las mismas $D+1$ probabilidades condicionales dadas $X$. Cada una tiene segunda norma $\sqrt{\mathcal W_{L/20}}$. Tras aplicar Minkowski queda el coeficiente $\sqrt{3D+1}(D+1)$ en la norma. Se concluye (GanarVentana).

### 6.6. Cierre de las pérdidas

Ponemos $\kappa=\alpha/2$ y suponemos (DosCorrientes) en el compacto. Se deduce de (AmplitudVentana) y (GanarVentana), para todo $\epsilon>0$, que
$$
        d(L)\le C_\epsilon L^{-\kappa}
           +\epsilon\big(w(L/8)+\bar w(L/8)+d(L/8)\big).
$$
Primero se fija $A$ en (AmplitudVentana) y luego se usa (GanarVentana) con error menor que $\epsilon/(2A)$. Para cerrar, fijemos $0<\delta<8^{-\kappa}/10$. En (AfinVentana) tomamos los dos coeficientes pequeños iguales a $\delta$, quedando coeficientes fijos $C_1$ para $d$ en la primera fila y $C_2$ para $w$ en la segunda. En la suma
$$
                     U(L)=d(L)+b w(L)+b'\bar w(L)
$$
tomamos $b>0$ con $b C_1\le\delta$, luego $b'>0$ con $b'C_2\le b\delta$, y por último $\epsilon\le\delta\min(1,b,b')$ en la cota para $d$. Esto da $U(L)\le C L^{-\kappa}+3\delta U(L/8)$ para todos los radios suficientemente grandes. En radios acotados $U$ está acotada por los momentos locales de los gradientes. Se itera y se usa $3\delta 8^\kappa<1$ para obtener $d(L)\le C' L^{-\kappa}$. Se contradice (EspacialVentana) exactamente como en §4.2.

Este argumento establece la suficiencia del control sin pesos en (DosCorrientes). No establece la necesidad de ese control ni la cota de orden $R^{-3/2}$ para dos máximos temporales ordinarios.

