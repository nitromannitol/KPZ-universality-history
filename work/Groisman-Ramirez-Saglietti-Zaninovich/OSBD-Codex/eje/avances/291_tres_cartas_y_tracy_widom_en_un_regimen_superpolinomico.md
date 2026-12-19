# Tres cartas y Tracy–Widom en un régimen superpolinómico

**14 de diciembre de 2026. Objetivo B.** Obtenemos las unidades del tomo I en una región que excede simultáneamente todos los grados fijos. Fuera de ella el mismo resultado tiene unidades determinadas por secantes de la velocidad. Vale también a cortes de tiempo físico y para todas las convenciones de visita y perfil de [247].

## 1. Las tres formulaciones

Sean $K,\ell\to\infty$ deterministas sin relación de crecimiento, $K$ real. Volvemos a la convención del tomo I para la duración **física** $T$ y ponemos
$$
 \begin{aligned}
 M&=\sqrt\ell,\qquad T=K\ell,\qquad c=\ell^{-1},\\
 b_\ell&\in\partial^+g(\ell),\quad c_\ell=g(\ell)-\ell b_\ell,\quad
 r=r(c)=-c_\ell,\quad p_M=r/M,\\
 B&=B_{p_M}(K),\qquad S_K=MB,\qquad W_K=2B^2,\qquad w_K=\ell W_K .
 \end{aligned}                                                       \tag{1}
$$
El apoyo se elige determinísticamente. Por [208, (3)–(4)] y la regularidad de primer orden usada en [271], $b_\ell=v(r)$, $C_M(p_M)=1$, $p_M\to-1$. Para $z=(x,s;y,t)$, $s<t$, consideremos en los mismos relojes los siguientes campos.

- **Cortes físicos.** Tiempos $u=Ts,\ v=Tt$, columnas $i=\lfloor Ks+W_K x\rfloor,\ j=\lfloor Kt+W_K y\rfloor$. Desde el perfil $P$ de [59] en $[i,j]$, tomamos
$$
 U^P(z)=\frac{H^P[i,j](u,v)-T(t-s)b_\ell+r(j-i)}{S_K}.              \tag{2}
$$
Fijada una tolerancia determinista $E_K=o(W_K)$, se permiten perturbaciones de módulo a lo sumo $E_K$ en los dos índices, con los índices efectivos en el centro.
- **Visitas.** Ponemos $i=\lfloor Ks\rfloor,\ j=\lfloor Kt\rfloor,\ u=i\ell+w_K x,\ v=j\ell+w_K y$. Para la visita obligatoria a todas las filas de $(i,j]$, en esa banda temporal,
$$
 \mathcal H(z)=
  \frac{K^{\rm raw}_{(i,j]}(u,v)-b_\ell(v-u)-c_\ell(j-i)}{S_K}.    \tag{3}
$$
- **Perfiles del tomo I.** Con $\tau/w_K,\sigma/S_K\to1$ deterministas, sean $i=\lfloor Ks\rfloor,\ j=\lfloor Kt\rfloor,\ u=Ts+\tau x,\ v=Tt+\tau y$. Ponemos
$$
 B^P(z)=\frac{H^P[i,j](u,v)-K g(\ell)(t-s)-b_\ell\tau(y-x)}
                    {\sigma}.                                      \tag{4}
$$

En (2) y (4) son admisibles todos los perfiles entre la semilla y el plano. En (2)–(4) se permite además cambiar ambos tiempos en hasta $D_K=o(S_K)$ sin cambiar el centro e incluir o excluir la marca de cada extremo. Las tolerancias son deterministas. Escribimos $H^P$ para la altura cruda, que puede valer $-\infty$, incluyendo ambas columnas de la banda, con actualización en la columna de llegada.

**Teorema.** Hay un acoplamiento de toda la sucesión con un mismo directed landscape $\mathcal L$ en que si $L(x,s;y,t)=\mathcal L(-x,s;-y,t)$,
$$
 \boxed{\displaystyle
       U^P\to L,\qquad \mathcal H\to\mathcal L,\qquad
                    B^P\to\mathcal L}                              \tag{5}
$$
uniformemente en probabilidad en cada compacto de $\mathcal D$, simultáneamente en perfiles y elecciones admisibles, incluso dependientes del ambiente. Ambos paisajes tienen la misma ley. Con piso cero antes de centrar, el error uniforme tiende a cero en toda norma fija, con la interpretación de supremo del §2. Las interpolaciones multilineales sobre mallas deterministas de paso tendiente a cero para selecciones medibles, con piso o completando los fallos de acceso por valores reales, convergen conjuntamente en ley en la topología uniforme en compactos. Se conservan las leyes de los relojes en cada índice de la sucesión.

Para la caja de $k$ columnas, $k$ entero con $k,\ell=t/k\to\infty$, tomamos (1) con $K=k$. En la altura final se tiene
$$
           \boxed{\displaystyle
       \frac{h_P(t,k)-kg(t/k)}{\sqrt\ell\,B_{p_M}(k)}
                          \ \Longrightarrow\ {\rm TW}_{\rm GUE}.}  \tag{6}
$$
La ley se afirma para cualquier elección medible de los perfiles. El error simultáneo entre los perfiles extremos, medido en la misma unidad, converge a cero en probabilidad. Con piso hay convergencia de todos los momentos fijos.

En particular existe una constante $\zeta>0$ tal que en el régimen
$$
       \boxed{\displaystyle
          \log K\le R(M)=\exp(\zeta\log M/\log\log M)}                \tag{7}
$$
puede usarse en **todas** estas fórmulas $B=K^{1/3}$, y en (6) con (7) para $K=k$ el divisor es $\sqrt t\,k^{-1/6}$. Para cada $a_0$ fijo se admite $\log K\le(\log\ell)^{a_0}$. La conclusión sin (7) usa todavía (1).

## 2. Traslado desde la semilla

Por [285, (5)] se cumple $B=K^{1/3+o(1)}$ y por tanto
$$
 \frac{W_K}K\to0,\qquad
 \frac{1+|c_\ell|}{S_K}\to0,\qquad
 \frac{\log(2+T)}{S_K}\to0 .
$$
La última cota usa $\log T=\log K+2\log M$ y $B\ge dK^{8/25}$. En particular $S_K=o(T)$. Por [290] con tiempo reducido $K$ se tiene (2) para la semilla sin perturbaciones y tiempos abiertos a izquierda, con el paisaje que llamamos $L$. Definimos $\mathcal L$ por reflexión simultánea de los espacios. Tiene la misma ley por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108).

Sea $\mathcal C$ un compacto de $\mathcal D$. Para cada una de las tres cartas, todas las filas y todos los tiempos implicados tienen módulo $\le C_{\mathcal C}T$, las duraciones son comparables con $T$ y los anchos en columnas son comparables con $K=o(T)$. Aquí se usaron $w_K/T=W_K/K$ y los márgenes de (1). Consideremos una banda nominal cerrada de columnas $[a,b]$, con los índices efectivos, y tiempos nominales $u,v$. El centro de comparación es
$$
                    b_\ell(v-u)+c_\ell(b-a).                       \tag{8}
$$
En [247, (2)] con $t_*=C'_{\mathcal C} T$ tomamos intervalos comunes interior y exterior, retrayendo y extendiendo $D_K+1$ a cada lado. Se cumple su condición sobre las longitudes con los mismos $a,b$. En el éxito los premios de cualquier perfil de la banda, los de las visitas completas a ella y los de la semilla nominal con convención de [290] son finitos y distan entre sí a lo sumo
$$
                     C_A(\log(2+T)+D_K+1).
$$
Para las visitas basta la monotonía por inclusión entre ambos intervalos y la cota superior de la semilla. La excepción común tiene probabilidad $\le C_{\mathcal C,A}T^{-A}$ para todo $A>0$ fijo.

La semilla nominal con el centro (8) se representa en [290] con puntas
$$
 \left(\frac{a-u/\ell}{W_K},\,\frac uT\right),\qquad
 \left(\frac{b-v/\ell}{W_K},\,\frac vT\right).
$$
Estas coordenadas dan exactamente las filas elegidas. Para (2) están a $o(1)$ de las puntas indicadas, incluido el error de piso. Para (3) tomamos $a=i+1$, $b=j$. Las coordenadas espaciales son $-x+1/W_K,-y$ y los tiempos difieren de $s,t$ en $O_{\mathcal C}(K^{-1}+W_K/K)$. El centro de (3) excede al de (8) en $c_\ell$ por la columna abierta a izquierda. Para (4) tomamos $a=i,\ b=j$. Las coordenadas espaciales son $-x\tau/w_K,-y\tau/w_K$ con errores $O(1/W_K)$ y los tiempos son $s,t$ con errores $O_{\mathcal C}(\tau/T)$. La diferencia entre el centro de (4) y (8) es $c_\ell(K(t-s)-(j-i))$. De esta forma los costos de centro son $O(M)$ incluso cuando $\ell$ es mucho mayor que $K$.

Todo queda dentro de un compacto determinista ligeramente ampliado. El costo de las elecciones en el éxito dividido por $S_K$ tiende a cero. Aplicamos la aproximación uniforme de [290] allí, con la continuidad uniforme del paisaje y $\sigma/S_K\to1$. Se obtiene (5). Con piso, la oscilación del paisaje en los desplazamientos que tienden a cero converge a cero en norma $q$ por dominación por su supremo, de momentos finitos por [288] y [290]. Sobre el fallo de [247], los premios con piso quedan entre cero y el conteo total de marcas en $O_{\mathcal C}(T)$ filas en un intervalo de duración $O_{\mathcal C}(T)$, de norma $2q$ a lo sumo $C_{\mathcal C,q} T^2$. Los centros son de orden $O_{\mathcal C}(T)$ pues $M K\le T$. Por Hölder basta tomar $A>4q$ para pagar esa excepción. Los supremos admiten envolventes medibles con los dos perfiles extremos, los intervalos extremos y las listas finitas de marcas, como en [247, §5] y [288, §4]. Se puede usar la norma exterior para cualquier subfamilia sin hipótesis de medibilidad. El paso a interpolaciones sigue de convexidad en cada celda y la continuidad del mismo paisaje en el compacto ampliado.

## 3. Una altura y los dos divisores

En (2) tomamos la columna inicial 0 y la final $k-1$ con tiempos $0,t$, usando la tolerancia de una fila. El centro (8) es
$$
                    b_\ell t+c_\ell(k-1)=k g(t/k)-c_\ell.
$$
La diferencia dividida por $S_k$ tiende a cero. También se podría usar $tG((k-1)/t)$ en vez de $k g(t/k)=tG(k/t)$, porque las pendientes de apoyo de $G$ en ambas direcciones son de orden $O(M)$ por [208, (3)–(4)]. El valor del paisaje en $(0,0;0,1)$ tiene la ley de Tracy–Widom GUE por [Dauvergne, Ortmann y Virág, definiciones 10.1, 8.1 y teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15). Esto prueba (6) y la versión de momentos.

Finalmente, (7) da $B/K^{1/3}\to1$ por [285, (8)]. En (2)–(4) se sustituye el nuevo ancho multiplicando las dos variables espaciales por la razón de anchos y manteniendo el centro de los puntos así representados. La razón tiende a uno y se puede pasar a un compacto mayor y usar continuidad. Los divisores difieren por un factor tendiente a uno. Esto prueba la conclusión con las unidades del tomo I. Como $R(M)/(\log\ell)^{a_0}\to\infty$, se obtiene la región indicada. En cambio $\log k$ es de orden $M^2$ para $k=\lfloor t/\log t\rfloor$ y de orden $\exp((1+o(1))M^2)$ para $k=\lfloor t/\log\log t\rfloor$. Ambas sucesiones caen fuera de (7). $\square$
