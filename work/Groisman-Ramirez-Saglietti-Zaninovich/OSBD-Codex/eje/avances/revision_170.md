# Revisión adversarial de [170] · Copias a varias separaciones

**13 de diciembre de 2026. Dictamen favorable.** Revisé [170](170_copias_independientes_por_separacion_de_columnas.md), versión 418f5994f434, con las entradas [167]–[169] y las convenciones de [58]–[59]. Verifiqué ambas tasas de (3) y (4). La independencia se refiere a los vectores canónicos con índices deterministas y apoyos fijos. Las estimaciones por comparación permiten los datos externos elegidos según los relojes.

## 1. Simultaneidad y elección de constantes

Se tiene $\ell/2\le\ell_k\le\ell$, $\ell'_k/\ell_k=T/n$, $s_k\asymp\sqrt\ell K^{1/3}$, $w_k\asymp\ell K^{2/3}$. Como $\ell\ge n^{1-b}$, sirven grados fijos en $\ell$ para las ventanas que abarcan los orígenes y todos los desplazamientos y filas. Para cada $n$ hay a lo sumo $O(n^{3+2P})$ sistemas contando $K,k,S,U,I$ y ambos tipos, incluso contando de antemano todo $1\le S\le K$. Basta pedir en las entradas un exponente de fallo $A'$ con $(1-b)A'>A+3+2P$. Los eventos de [61, (1)] y [167]–[169] son simultáneos en las puntas reales de esas ventanas. No se paga una unión por los cortes, $z,T,U'$, perturbaciones ni perfiles. En la completación de la ley se admiten los supremos como en [58, §5] y [87, §5]. Para los perfiles bastan los extremos y las perturbaciones se encierran entre los dos intervalos de [61, (1)]. Las propiedades anteriores a la selección de los parámetros dan eventos medibles suficientes, aun cuando sólo interese una desigualdad simultánea.

Se pueden fijar desde el comienzo márgenes de comparabilidad como $[\ell/8,4\ell]$ para las duraciones por fila usadas en [167]. Se fija $M$ para cubrir los cortes y marcas según [168, (4)], luego $M_1$ para la disjunción y la comparabilidad, finalmente $C_0$. En particular basta $C_0^3>4M_1$ y $C_0>20BM_1$ para los topes de las dos alturas $q$, incluidos los techos, para $n$ grande. No hay dependencia de las constantes de probabilidad en una selección posterior de $S$.

## 2. Disjunción para vectores completos

Sea $l_*=S_*/K^{2/3}$. Si hay dos índices que comparar y al menos un $S$ pertinente, entonces $0<S_*\le K$. En una misma fila de las dos observaciones, numerada con la misma convención dentro de cada tipo, se tiene
$$
    |r|\,|\ell_k-\ell_{k'}|=\frac{n|r|\,|k-k'|}{kk'}
                     \ge \frac{\ell |r| S_*}{4K}.
$$
Para alturas, en la unión de partes conservadas sobre $S\le S_*$ se cumple $r>M_1K\Lambda/l_*^3$ y $r>M_1\Lambda$. Por tanto
$$
 \frac{r S_*}{4K}>\frac{M_1^{1/3}}4\Lambda^{1/3}r^{2/3},
 \qquad \Lambda\le M_1^{-2/3}\Lambda^{1/3}r^{2/3}.
$$
Esto supera la suma de los dos radios dividida por $\ell$ con $M_1$ grande. Para campos, $|r|>M_1K\Lambda^{1/3}/l_*$ da $|r|S_*/(4K)>M_1\Lambda^{1/3}K^{2/3}/4$, suficiente también en filas negativas. Las desigualdades son estrictas aun para tubos cerrados.

Para cada $k$, todo el vector se construye con la restricción original a esa unión determinista y un sistema privado. Las uniones de distintos $k$ son disjuntas y los privados mutuamente independientes e independientes del original. Cada sistema pegado tiene la ley de Poisson original por la partición determinista. Esto demuestra a la vez la ley marginal por $S$ y la independencia entre vectores antes de imponer el acierto. Se puede conservar un único original para todos los $n$ usando una familia numerable de privados. No se concluye independencia dentro de cada vector, entre los dos tipos ni tras condicionar por el acierto o seleccionar los índices con los valores.

## 3. Cortes y costo de las sustituciones

En $X_k$ la fila física $I-1+r$ tiene sus marcas entre los cortes de prefijo $r-1,r$. Para referir ambos a $r\ell_k$ se añade a lo sumo $\ell_k$ en el primero, también cuando $r=1$. Esto cabe en (5). Para $q=q_X$, la desviación relativa del tiempo de corte respecto de $q\ell_k$ es
$$
 O_A((\Lambda/q)^{1/3}+\Lambda/q)
      =O_A(M_1^{-1/3}+M_1^{-1}).
$$
Se obtiene la comparabilidad sin conocer la posición aleatoria del corte.

En $Y_k$, $m=j-i\ge K/B-1$ y $m\le4BK+1$. El tiempo del corte de prefijo $h$ en coordenadas relativas a $U$ difiere de
$$
 (i+h)\ell_k+w_k\big((1-h/m)x+(h/m)y\big)
$$
en $O_A(\ell(\Lambda^{1/3}h^{2/3}+\Lambda))$ por [168, (4)], pues $V/m=\ell_k(1+O_B(K^{-1/3}))$. Se incluyen los extremos y se absorbe la fila de diferencia para ubicar las marcas. En la caja, las filas exceptuadas son la intersección de $(i,j]$ con $[-q,q]$. Si es no vacía cabe ampliarla a $2q+1$ filas, aun al tocar una punta, porque $q=q_Y\le K/(10B)$. La duración difiere de $(2q+1)\ell_k$ en a lo sumo $2M\ell\Lambda^{1/3}K^{2/3}$. Como $q\ge M_1 K^{2/3}\Lambda^{1/3}$, su error relativo es $O(M/M_1)$.

En cada sentido se conserva el exterior del óptimo fuente y se completa con visitas del destino en la banda sustituida. Las marcas conservadas pertenecen también al destino. No hay empates temporales entre filas distintas en ese sistema, incluso con cortes en marcas. La finitud y [167, (1)] valen en ambos a los mismos cortes, de modo que se resta el mismo centro a pendiente efectiva. Si la intersección es vacía basta conservar el óptimo entero en los dos sentidos. Para una banda no vacía, los dos precios normalizados se obtienen de
$$
 C_A\Lambda^{2/3}(q/K)^{1/3}
 \le
 \begin{cases}
 C'_A\Lambda/l & (q_X),\\
 C'_A\Lambda^{7/9}l^{-1/3} & (q_Y).
 \end{cases}
$$
Los techos están absorbidos por las cotas inferiores de $q$. La segunda estimación vale a la vez en todas las cajas de $\mathcal D_B$.

## 4. Tiempos, filas, tangentes y divisores

Para $X_k'$ basta encerrar los intervalos en los de [61, (1)] desplazando cada punta canónica hacia afuera y hacia adentro por $2+B_0\log(2+\ell_k')$, con los extremos exterior cerrado e interior abierto. Esto absorbe el cambio de origen y de duración. El precio crudo es $O_A(\Lambda)$. Por [57, (2)] se paga $O(1)$ por el cambio de $k g$. El error de divisor es $O_A(\Lambda^{2/3}/n)$ por [167] y $s_k\le\sqrt n$.

Para el campo pongo $\lambda=\ell_k,\lambda'=\ell_k'$ y $\delta=1$ en OSBD, $\delta=0$ en visitas. La caja intermedia de $m'=m+\delta$ filas tiene tiempos relativos $(i-\delta)\lambda+w_kx,j\lambda+w_ky$. Para OSBD se incluye así la columna $I+i$ y se añade $g(\lambda)$ al peso con error $O_A(\sqrt\ell\Lambda)$ por [169, (2)] al principio. Se conserva exactamente $V_*-m'\lambda=V-m\lambda$.

Para visitas el cambio de puntas nominales desde la caja intermedia es $O_B(1)$. Para OSBD el desplazamiento inicial es
$$
 U'-U+(T-n)s+(ks-i+1)\lambda+(\tau'-w_k)x .
$$
En la punta final se usan $t,y$ y $kt-j$ sin el uno. Esto da $H=O_{B,B_0}(\ell+\sqrt\ell K^{2/3})$, pues $w'_k/w_k=T/n$. Se tiene $H=o(K\ell)$, y [169, (1)] se aplica a ambas parejas. Las perturbaciones de OSBD se pagan aparte por [61]. La pendiente inicial de esa comparación es $V_*/m'=\lambda(1+O_B(K^{-1/3}))$. Por [64, (1)] puede cambiarse su apoyo por $b_\lambda$ con costo $O_B(H/(\sqrt\ell K^{1/3}))$.

Tras agregar el término lineal $b_\lambda(V'-V_*)$, el centro es exactamente $m'g(\lambda)+b_\lambda(V'-m'\lambda)$. Sustituir $m'$ por $d$ cambia el centro en $(d-m')c_\lambda$, con $m'-d=1+\{ks\}-\{kt\}$ en OSBD y cero en visitas. El precio es $O(\sqrt\ell)$. El siguiente cambio de centro es
$$
 d[g(\lambda')-g(\lambda)-b_\lambda(\lambda'-\lambda)]
       +(b_{\lambda'}-b_\lambda)(V'-d\lambda').
$$
El primer término es $O(1)$ por $d=O_B(k)$ y $|\lambda'-\lambda|\le1/k$. En [64, (1)] basta precisión mayor que $1/(1-b)$ para que el residuo en pendientes sea $O(1/(\sqrt\ell n))$, incluso con apoyos distintos si $\lambda'=\lambda$. El cambio de $\lambda^{-1/2}$ tiene ese mismo tope. El segundo término es $O_B(w_k/(\sqrt\ell n))=O_B(1)$.

Al dividir por $s_k$, el término de raíz en [169, (1)] es $O_A(\sqrt\Lambda(K^{-1/3}+\ell^{-1/4}))$, el cuadrático es $O_A(K^{-4/3}+\ell^{-1})$ y la sustitución de apoyo cuesta $O_B(K^{-2/3}+\ell^{-1/2})$. Por [168, (1)–(2)] la pérdida de la tangente canónica normalizada es $O_B(1)$ y $\|Y_k\|_B=O_A(\Lambda^{2/3})$. El precio de divisor $O_A(\ell^{-1/2}\Lambda^{2/3})$ cabe en el error de (4). La comparación se refiere siempre al centro nominal de cada versión, con la unidad espacial nueva en el de OSBD.
