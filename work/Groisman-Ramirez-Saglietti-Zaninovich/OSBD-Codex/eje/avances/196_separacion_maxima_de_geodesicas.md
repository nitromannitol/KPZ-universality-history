# Separación máxima de geodésicas

**13 de diciembre de 2026.** Para geodésicas con un destino común, la cola de la separación en el trayecto completo tiene orden $d/r$, con $d$ la separación inicial y $r$ el umbral. La prueba de la cota superior cuenta intervalos disjuntos en una misma realización, lo que también sirve para estudiar la variación de las trayectorias como función del origen.

## 1. Enunciado

Con la notación de [195], para $x,d,y,s,t$ deterministas, $H=t-s>0$, $d>0$, sea
$$
            S_d(x)=\sup_{s\le v\le t}
                           |\Gamma_{x+d}(v)-\Gamma_x(v)|.
$$
Existen $c,C,c_0>0$ absolutos tales que para $0<r\le c_0 H^{2/3}$,
$$
        c\min(1,d/r)\le \Pr\{S_d(x)>r\}\le C\min(1,d/r).          \tag{1}
$$
La cota superior vale para todo $r>0$ y, si $r\ge 8d$,
$$
        \Pr\{S_d(x)>r\}\le C(d/r)\exp(-c r^{3/2}/H).              \tag{2}
$$
Los mismos resultados valen con origen común y variando el destino. Las estimaciones son uniformes en los parámetros deterministas. Para $d\le H^{2/3}$ implican
$$
 \begin{split}
      \mathbb E S_d(x)&\asymp d(1+\log(H^{2/3}/d)),\\
      \mathbb E S_d(x)^p&\asymp_p d H^{2(p-1)/3}\qquad(p>1).
 \end{split}                                                      \tag{3}
$$

## 2. Conteo sobre una misma ventana

En un intervalo determinista $I$ de longitud $r/4$ tomemos un conjunto numerable determinista de entradas, añadiendo las dos puntas de $I$. Para todas ellas trabajamos en el evento de unicidad y orden de [195, §2]. Sea $N_r(I)$ el supremo del número de subintervalos con interiores disjuntos, extremos en esa lista, cuyas geodésicas extremas llegan a separarse más de $r$ en algún instante. Para cada $p\ge1$ se cumple
$$
                \|N_r(I)\|_p\le C_p\exp(-c_p r^{3/2}/H).         \tag{4}
$$

Sea $D_h$ el número de posiciones distintas en $s+h$ para la lista de $I$, $0<h\le H$. Por [195, (2)] y subdivisión de $I$ en tramos de longitud $\le h^{2/3}$,
$$
                      \|D_h\|_{2p}\le C_p(1+r/h^{2/3}).
$$
Para toda familia como en la definición de $N_r(I)$, los subintervalos que tienen separación $>r$ en **algún** momento de $[s+h,t]$ son a lo sumo $D_h-1$. En efecto sus dos geodésicas deben ser distintas en $s+h$ por la coincidencia tras cualquier encuentro de [195, §2]. La lista de posiciones es no decreciente y cada tal par consume un incremento estricto distinto.

Sea $h_0=\min(H,r^{3/2})$. Los sucesos a partir de $s+h_0$ cuestan a lo sumo $D_{h_0}-1$ en este conteo, de norma $L^p$ acotada para $h_0=r^{3/2}$ y nulos para $h_0=H$. Para los anteriores se usan intervalos $[s+h_j,s+2h_j]$ con $h_j=2^{-j}h_0$, $j\ge1$. Para que haya una separación $>r$ en uno de ellos es necesario que las geodésicas de las dos puntas de $I$ alcancen esa separación en él, por orden. Llamemos $E_j$ a este último evento.

Las rectas desde las dos puntas al destino distan a lo sumo $r/4$ en todo el intervalo. Aplicando [191, (2)] a escala $h_j$ con la pendiente de cada recta por separado, y déficit cero,
$$
                     \Pr(E_j)\le C\exp(-c r^{3/2}/h_j).
$$
No hay exigencia de coincidencia de los dos sucesos de módulo ni de independencia. Los subintervalos con separación en ese tramo son a lo sumo $D_{h_j}{\bf1}_{E_j}$. Por Cauchy su número tiene norma $L^p$ a lo sumo
$$
                C_p(1+r/h_j^{2/3})\exp(-c_p r^{3/2}/h_j).
$$
Como $r^{3/2}/h_j=2^j\max(1,r^{3/2}/H)$, la suma de esas cotas está acotada por el lado derecho de (4) ajustando las constantes. En el instante inicial la separación es $\le r/4$. Se obtiene (4) pues todos los conteos se hicieron simultáneamente sobre las familias de subintervalos.

## 3. Una pareja

Para $d\le r/8$ se toman $m=\lfloor r/(4d)\rfloor$ pares sucesivos con puntos $x+i d$, $0\le i\le m$, dentro de $I=[x,x+r/4]$. Por la invariancia bajo movimiento afín de las entradas de [195, §3] y linealidad de la esperanza,
$$
                m\,\Pr\{S_d(x)>r\}\le\mathbb E N_r(I).
$$
Esto prueba (2) y la cota superior de (1), usando uno como cota si $r<8d$.

Para la cota inferior tomamos primero $d\le r$. Sea $h=(A r)^{3/2}$ con $A\ge1$ fijo suficientemente grande y pidamos $h\le H/2$ eligiendo $c_0$ pequeño. Para $V_h$ de [195, §3], por (3), (6) y (7) de esa nota,
$$
      \mathbb E V_h\ge d/2,\qquad
      \mathbb E[V_h{\bf1}_{\{V_h\le r\}}]
             \le r\Pr\{V_h>0\}\le C d/A,\qquad
      \mathbb E V_h^2\le C A d r.
$$
Eligiendo $C/A\le1/4$, por Cauchy tenemos
$$
             \Pr\{S_d(x)>r\}\ge\Pr\{V_h>r\}
                                    \ge\frac{(d/4)^2}{C A d r}.
$$
Para $d>r$ basta considerar el instante inicial. Así se obtiene (1).

Para (3) se integra $p r^{p-1}\Pr\{S_d(x)>r\}$ en $r>0$. Si $d<c_0 H^{2/3}/2$, usar $[0,d]$ y $[d,c_0 H^{2/3}]$ da las dos cotas inferiores. Para las superiores se usa el mínimo de (1) hasta $8H^{2/3}$ y la cola (2) desde allí, cuyo costo es $O_p(d H^{2(p-1)/3})$, también para $p=1$. En $c_0 H^{2/3}/2\le d\le H^{2/3}$ basta añadir que $S_d(x)\ge d$. Esto da (3) con constantes según $p$.

Todos los argumentos en orientación inversa usan el final de [195, §3] y la versión hacia atrás de [191, (2)]. No requieren elegir una versión con unicidad simultánea en todas las puntas.
