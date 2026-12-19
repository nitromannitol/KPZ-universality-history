# Exceso de contacto con gradiente y cono acotados

**14 de diciembre de 2026. Objetivo B.** En la convención de densidad fija el exceso buscado es $c\chi-v$. Mostramos por una modificación local que, uniformemente en la separación de los destinos, cualquier exceso que persista al eje debe escapar a valores grandes de dos variables locales en la medida de contacto.

## 1. Insumos y cuantificadores

Consultamos en sólo lectura el [tomo I de densidad fija](../../avances/objetivo_2/manuscrito_equilibrio.md), versión 2e10e3e000ea06df, caps. 1, 3, 14, 19 y 21, el [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, caps. 101–103, y [la prueba reunida](../../avances/prueba_objetivo.md), 7aee037f6303ef62, §§79.2–79.4. Los dictámenes de la edición, [equilibrio](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, y [forma](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a, son favorables en compactos interiores con las hipótesis indicadas allí. El primero emplea (CU) y el segundo la da en el interior. La auditoría integral ulterior de esa línea sigue en curso. Separamos las implicaciones desde esas entradas. La comparación que sigue no usa curvatura ni convergencia al paisaje. La hipótesis de coalescencia para cada par a pendiente fija es la de I.21 §1, anterior a la comparación de etiquetas. No se usa B para probarla.

Sea $\mu_\rho$ el equilibrio ordinario, en una pendiente interior $\rho<0$, con relojes de tasa uno posteriores a cada corte independientes de la entrada. Las alturas $h_i$ se anclan antes de la losa en cada cálculo, $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$, $v=\mathbb E f_i$. Fijamos destinos $a=0,b=n$ en tiempo cero, $n\ge1$ entero. Usamos
$$
        \int Y\,d\lambda=\int_{-\infty}^0\mathbb E\sum_i Y(i,u)\,du
$$
en la ley ordinaria. En $u$ y la arista $i,j=i+1$ usamos las alturas previas y escribimos $P_k,Q_k$ para los premios futuros hacia $a,b$ desde $k$, con $-\infty$ sin acceso. Los valores originales son $F,G$. Usamos los símbolos locales de I.3. Para un vector de alturas finales en los dos destinos, los superíndices indican marcas añadidas en $u$ y el orden de proceso. Sean
$$
 H^{\rm vec}=h^{ji}=h^i\vee h^j,\quad X=H^{\rm vec}-h^j,\quad
 d=h^{ij}-H^{\rm vec},\qquad r=(d_b-d_a)^+,
$$
$$
 B=\min\{r,(X_a-X_b)^+\},\quad
 D=\sum_{z=0}^{r-1}\min(X_a,X_b+z),\qquad I=D+B/2 .
$$
Sea $E$ el indicador de que al añadir sólo $j$ se produce allí la separación elegida de los dos caminos, como en I.14, con desempate inferior. Justo antes deben estar ambos en $i$, y después en $i,j$. En particular $E=1$ exige $h_i\ge h_j$. Usamos
$$
     B\ge E,\qquad \int E\,d\lambda=1,\qquad
     \int B\,d\lambda=v,\qquad \int D\,d\lambda=D_n(\rho).
                                                                    \tag{1}
$$
Son respectivamente (Borrar) de I.14, Mecke y coalescencia a cada $n$ fijo en I.21 §1, e I.3 §1. En particular **la medida no negativa de densidad $B-E$ tiene masa $v-1$**. Bajo I.19, (VarLim), en la convención $\chi(\rho)=\lim_N\operatorname{Var}(\sum_{j=1}^N\eta_j)/N$ y $c=v'(\rho)$,
$$
                     c\chi(\rho)=v+2\lim_{n\to\infty} D_n(\rho).  \tag{2}
$$
Para (1) y (2) sólo se necesitan resultados a cada pendiente fija. No se extrapola una constante de sus demostraciones.

## 2. El truncamiento local

Sea $k_i(u)$ el número de marcas en $(u-1,u)$ desde las cuales sale una cadena **de dependencia** que llega a la fila $i$ o $j$ en $u$, con pasos de módulo $\le1$ en filas, tiempos estrictamente crecientes y permitiendo como último paso el que llega al punto ficticio. Se cuentan sólo marcas reales. Son finitas casi seguramente, por la cuenta factorial de cadenas de un largo dado hacia dos puntas en una unidad. Es la versión con dos puntas del conjunto de §79.3 de la prueba reunida.

Para todo entero $L\ge2$ y cualesquiera $n,\rho$ indicados,
$$
 \boxed{\displaystyle
     \int D\,{\bf1}_{\{f_i\le L,\ k_i(u)\le L\}}\,d\lambda
                         \le (C L)^{C L}(v-1).}                     \tag{3}
$$
Aquí $C$ es absoluto. La variable $f_i$ se evalúa en $u-$.

**Preparación algebraica.** Si $D>0$, tenemos $X_a>0$ y $d_b\ge d_a+1$. Sea
$$
               H=1+\max(h_{i-1},h_i)=h_i+f_i,\qquad
               J=1+\max(h_i,h_j).
$$
El óptimo de $H^{\rm vec}$ en $a$ se logra estrictamente frente a $h^j$ desde $i$ y la mejora de $h^{ij}$ en $b$ se logra desde $j$. De aquí $P_i,Q_j$ finitos,
$$
 \begin{split}
 F&\le H+P_i-1,\qquad G\le H+1+Q_j-d_b,\\
 d_a&=(1+P_j-P_i)^+,\qquad 1+Q_j-Q_i\ge d_b,\\
                  1&\le d_b\le H+1-J\le f_i .
 \end{split}                                                       \tag{4}
$$
En efecto $H^{\rm vec}_b\ge H+Q_i$ y $H^{\rm vec}_b\ge J+Q_j$. Se admite premio cruzado inexistente. Además $X_a\le f_i$. Si $f_i=1$ se tiene $d_b=1$, $J=H$, $d_a=0$ y $X_b=0$, pues $H^{\rm vec}_b=J+Q_j$ en ese caso. Daría $D=0$. En consecuencia
$$
              f_i\ge2,\qquad h_i\le H-2,\qquad
              h_{i-1}=H-1,\qquad h_j\le H-1,\qquad D\le f_i^2 .
                                                                    \tag{5}
$$

## 3. Una palabra que fuerza $B$ sin separación

Supongamos primero los cuatro relojes de $i-1,i,j,j+1$ vacíos en $(u-\tau,u)$, con $0<\tau<1$. En un ambiente con $D>0$ en $i,u$ fijamos los enteros
$$
                   l=H-J,\qquad t=d_a+1 .
$$
Por (4)–(5), $0\le l\le f_i-1$, $1\le t\le f_i$. Manteniendo el exterior, sustituimos el vacío por las siguientes marcas ordinarias y ninguna otra en ese rectángulo.

- En $(u-\tau,u-\tau/2)$, exactamente $l$ marcas de $j$.
- En $(u-\tau/2,u)$, una marca de $j$ seguida de $t$ marcas de $i$.

El ensayo nuevo se hace en la **misma arista**, al tiempo $u'=u-\tau/2$. Hasta allí, si $l>0$ la altura en $j$ quedó en $J+l-1=H-1$. Si $l=0$ ya valía $H-1$ pues $h_i\le H-2$. La altura en $i$ no varió. Por tanto $E(i,u')=0$ en el nuevo ambiente. Los dos relojes de guarda siguen vacíos. Así las marcas exteriores que caen en el intervalo no cambian las cuentas en $i,j$ y las alturas de las demás filas en $u$ son las originales en todas las variantes. Los precios $P,Q$ desde $u$ se conservan.

Consideremos en $u'$ los tres ensayos de las definiciones de $X,d$. Las alturas al llegar a $u$ son
$$
\begin{array}{c|cc}
 \text{marcas de prueba en }u' & i & j\\ \hline
 j & H+t-1 & H+1\\
 j,i & H+t & H+1\\
 i,j & H+t & H+2
\end{array}
$$
La primera marca de $i$ en la fila superior de la tabla usa $h_{i-1}=H-1$. En las otras dos la prueba en $i$ ya había elevado esa altura a $H$. En la lectura hacia $a$, por (4),
$$
                 H+t+P_i\ge H+2+P_j .
$$
Los demás sitios originales cobran a lo sumo $H+P_i-1$. Por tanto en la tabla los valores hacia $a$ son $H+t-1+P_i,H+t+P_i,H+t+P_i$. Hacia $b$ se tiene $1+Q_j-Q_i\ge d_b\ge t$, es decir $H+1+Q_j\ge H+t+Q_i$. Los sitios originales cobran a lo sumo $H+1+Q_j-d_b$. Los valores hacia $b$ son $H+1+Q_j,H+1+Q_j,H+2+Q_j$. De este modo en el nuevo ensayo
$$
                    X_a=1,\quad X_b=0,\quad d_a=0,\quad d_b=1.
$$
Se cumple $B-E=1$. Los empates en las desigualdades sobre precios no cambian estos valores.

Para una arista y tiempo fijos se puede comprobar el suceso original con vacío y el valor de $l,t$ a partir del exterior, evaluando las alturas con la caja sin marcas desde un ancla anterior. La razón de la probabilidad de la palabra a la del vacío es exactamente
$$
                   \frac{(\tau/2)^l}{l!}
                          \frac{(\tau/2)^{1+t}}{(1+t)!}.
$$
Para $f_i\le L$ es al menos $(\tau/(2L+2))^{2L+1}$. Por integración del exterior, la probabilidad del contacto $D>0,f_i\le L$ con el vacío queda acotada por $((2L+2)/\tau)^{2L+1}\mathbb E(B-E)(i,u')$. No se necesita un factor por la cantidad de palabras porque el exterior determina la prescrita en el ensayo de partida.

## 4. Obtener el vacío y sumar

Fijamos $\tau=1/(L+1)$. Para cada $i,u$ contraemos los tiempos de las $k_i(u)$ marcas del cono de §2 por
$$
                s\longmapsto u-1+(1-\tau)(s-u+1).
$$
Como en §79.3 de la prueba reunida se mantiene el orden de todas las parejas de marcas de filas a distancia cero o uno. Una marca exterior anterior que fuera vecina de otra movida en la misma unidad pertenecería al cono. Las demás parejas no cambian su orden relevante. Luego el cono se recupera en la imagen por la misma regla desde sus dos puntas. Los operadores que pueden permutarse conmutan, de modo que el perfil en $u$ se conserva y todos los ensayos de contacto en $u$ dan los mismos valores. Quedan vacíos los cuatro relojes requeridos en $(u-\tau,u)$.

En $k_i(u)\le L$ la búsqueda hasta la marca número $L+1$ sólo usa filas a distancia $\le L+1$ de las puntas, y la contracción es inyectiva. Condicionando en los conteos de esas filas en la unidad y su exterior, los tiempos ordenados tienen densidad constante. Se parte en los símplices por órdenes y marcas a mover. Cada jacobiano es $(1-\tau)^{k_i(u)}$. Por inyectividad la densidad de la imagen restringida es $\le (1-\tau)^{-L}\le e$ en la ley ordinaria. Los cálculos con el ancla anterior se hacen primero en una losa finita. Las coincidencias adicionales de tiempos son nulas.

Multiplicamos el resultado del §3 por $e L^2$, usando (5), sumamos en $i$ e integramos en $u<0$. El cambio a $u'=u-\tau/2$ deja un subintervalo de los tiempos negativos. Por no negatividad y (1) se obtiene (3), con el mismo argumento por monotonía si se usaron horizontes finitos.

## 5. Lo que se reduce para la varianza

Sea $\rho=r(c)$, $c\downarrow0$, y
$$
  R_n(c,L)=\int D\,{\bf1}_{\{f_i>L\ {\rm o}\ k_i(u)>L\}}\,d\lambda .
$$
Por [208, (4)] se tiene $v-1\sim\sqrt c$. En particular de (3) se deduce, para
$L(c)=\lfloor\sqrt{\log(1/c)}\rfloor$ y $c$ suficientemente pequeño,
$$
           0\le D_n(r(c))-R_n(c,L(c))\le c^{1/2-o(1)}
                                      \qquad(n\ge1).                \tag{6}
$$
También se admite $L(c)\log L(c)=o(\log(1/c))$ con $L(c)\to\infty$. Por (2), para probar $\chi(r(c))\sim1/c$ basta, por ejemplo,
$$
         \lim_{L\to\infty}\limsup_{c\downarrow0}
                          \limsup_{n\to\infty}R_n(c,L)=0.           \tag{7}
$$
Bastaría incluso una sucesión $n$ divergente por cada $c$, pues el límite de $D_n$ existe a $c$ fijo. El truncamiento en (6) es uniforme en $n$, sin elegir un umbral de validez de la comparación entre escalas de la línea interior. La misma estimación no se obtiene para (7) de las colas ordinarias de $f_i,k_i$. En $R_n$ se integra sobre una arista y fecha seleccionadas por el contacto. I.3 (Peso) y §79.4 de la prueba reunida usan constantes de compactos interiores o un costo que crece con el horizonte. Falta una estimación para retirar este truncamiento. Incluso el equivalente de $\chi$ por sí solo no daría el de $v''$ ni la ley de semilla.
