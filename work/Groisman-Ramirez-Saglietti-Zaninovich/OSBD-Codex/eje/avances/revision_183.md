# Revisión adversarial de [183] · Curvas de acción casi máxima

**13 de diciembre de 2026. Dictamen favorable a (1)–(8).** Revisé [183](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), versión 92658f65da68, usando como entradas sobre el paisaje [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md) y [166, (1) y §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md). Se obtienen existencia y compacidad simultáneas, y unicidad casi segura para cada par determinista. La extensión por condicionamiento vale si el par de puntas, como vector, es independiente del paisaje. Es ésta la lectura de la última frase de §1.

## 1. Acción, módulo y compacidad

En la demostración de la cota global de [87, §6], antes de su mayoración por [87, (5)], se tiene precisamente el factor $(\log R+\log(2R/h))^{2/3}$ con $R=2+\|p\|_2$. Absorber una constante absoluta en $M$ conserva la cola indicada. Esta estimación, la continuidad y la composición valen en un único evento para todos los argumentos.

Si una suma sobre una lista con tiempos estrictamente crecientes está a déficit $\le a$, al reemplazar un tramo por el valor entre sus dos puntas se puede ganar a lo sumo $a$, pues la nueva suma sigue acotada por $\mathcal L(z)$. Se conserva el mismo presupuesto en cualquier tramo. Al retener un solo punto interior de la lista se usa
$$
 \frac{(w-x)^2}{u-s}+\frac{(y-w)^2}{t-u}
   =\frac{(y-x)^2}{t-s}+A(w-l(u))^2,\qquad A\ge4/(t-s)\ge2/B.
$$
Esto da (3). En los dos residuos con extremo $w$, la posible singularidad del logaritmo está controlada por el factor de duración a potencia $1/3$. Se obtiene la cota $C_B M(1+\log(2+|w|))^{2/3}$ uniforme en el corte. Con $|l(u)|\le B$, al absorber el término $C_B M |w|$ con una fracción de $w^2$ y $O_B(M^2)$ resulta (4). También queda probada la coercividad de la suma a través de $w$.

En un tramo de longitud $h$ con punto medio se usa (3) con coeficiente $4/h$. Por (4) las normas de los tres pares están mayoradas por $C_B Q$ con $Q=2+M+\sqrt a$. La suma de logaritmos en (2) es a lo sumo $\log(C_B Q^2/h)\le2\log(C_B' Q/h)$, pues $h\le2B$. Esto justifica (5), incluidos ambos exponentes de $h$.

Los puntos construidos sucesivamente por maximización se conservan en los refinamientos y las listas completas tienen suma $\mathcal L(z)$. La suma en norma uniforme de las diferencias de interpolantes converge por (5) con $a=0$. Toda sublista diádica tiene suma exacta por composición. Aproximar los tiempos de una partición finita por tiempos diádicos relativos, manteniendo el orden estricto, da la misma igualdad por continuidad. Así existe una geodésica en cada par de puntas del mismo evento. La concatenación de geodésicas sobre una lista tiene acción igual a la suma de esa lista, pues al insertar las junturas en otra partición la suma sólo puede bajar y entonces vale exactamente la suma de la lista.

Para cualquier curva de la familia, el cambio de interpolantes a escala $d$ es lineal a trozos, nulo en los extremos de cada celda y de módulo a lo sumo la cota $F(d)$ de (5) en su centro. Su constante de Lipschitz es $\le 2F(d)/d$ globalmente. Así su contribución a un incremento de longitud $h$ es $\le 2F(d)\min(1,h/d)$, aunque las puntas estén en celdas distintas. Para $d\ge h$ las sumas geométricas dan los factores $h^{1/2},h^{2/3}$ y se puede usar el logaritmo de $h$. Para $d<h$ se añade al factor geométrico a lo sumo $C(1+j)^{1/3}$ a $j$ niveles de $h$. El incremento de la recta inicial es $\le2B^2 h$ y cabe en (6). Las curvas continuas son límites uniformes de sus interpolantes. Se obtiene equicontinuidad para cada $a$ finito, con cota común al restringir $a\le1$. Las condiciones sobre las sumas de cada partición son cerradas. Junto con (4) y (6), Arzelà–Ascoli da la compacidad.

## 2. Estacionariedad e inclinación

Para cualquier par de reales fijos $e,v$, la transformación $\mathcal U_{1,0,e,v}$ conserva la ley por [166, §4]. Esos parámetros efectivamente se pueden obtener tomando $K_a=K_b=K$, $\ell_a=2K$, $\ell_b=\ell_a(1+2vK^{-1/3})$, misma fila de origen y diferencia de tiempos de origen $e w_a$. Las dos pendientes son positivas y de grado admisible para $K$ grande.

Por [166, (1)], sumar la parábola a la función transformada da exactamente $J$ evaluada en las puntas desplazadas por la función afín $\tau\mapsto e+v\tau$. Para trasladar $w$ en $q$ en el primer sumando de $P$, se usa $v=q/(u-s)$, $e=-vs$. Para el segundo se usa $v=q/(u-t)$, $e=-vt$. Las dos hojas asociadas a $(s,u)$ y $(u,t)$ son independientes como funciones por [87, §6], también cuando los intervalos comparten la frontera. Se pueden aplicar las dos transformaciones por separado a sus leyes marginales. Se obtiene estacionariedad de $P$ como proceso continuo. No se requiere un cambio afín único que fije simultáneamente $x,y$ y traslade $w$, ni una velocidad uniforme en [166] cuando $u$ se acerca a una punta.

Por composición $N(0)=J(z)$. El máximo de $N(b)$ es medible como supremo sobre racionales y existe por coercividad. La cota de §1 sobre $P(w)$, la desigualdad $A\ge2/B$ y la evaluación en $l(u)$ dan $|N(b)|\le C_B(1+M^2+b^2)$. Al completar cuadrados y trasladar el argumento de $P$ en $b/(2A)$, se obtiene
$$
               N(b)\ \stackrel{\mathrm{ley}}=\ N(0)+b^2/(4A).
$$
Esto prueba (7) por integrabilidad, sin requerir una identidad conjunta en $b$. Para la segunda diferencia sí se usan los tres máximos de una misma muestra. La convexidad da no negatividad y dos posiciones separadas por $r$ dan al menos $br-2a$ por sus déficits. Con $b=4a/r$, el cociente de la esperanza por $2a$ es $4a/(Ar^2)$, como en (8).

La compacidad asegura que los diámetros se alcanzan. Tras parametrizar en $[0,1]$, las particiones racionales definen el mismo conjunto por continuidad, y la existencia de dos curvas con separación prescrita es una proyección boreliana, medible en la completación. Para seleccionar el menor maximizador, que éste sea $\le c$ equivale a igualdad de los supremos sobre $(-\infty,c]$ y toda la recta. Ambos se calculan en conjuntos numerables densos por continuidad y el primero se alcanza por coercividad. Esto sirve recursivamente en los puntos diádicos. La unicidad para $z$ fijo sigue de (8) al hacer $a\downarrow0$ para una colección numerable de cortes densos y separaciones positivas que bajan a cero.

## 3. La malla de tiempos

Si $r<a^{2/7}$ el mínimo de (1) es uno. En el otro caso, $\log(1/r)\le(2/7)\log(1/a)$. Con $L=\log(2/a)>1$ y $M\le C_* L^{2/3}$, la excepción cuesta $O(a^2)$ eligiendo $C_*$ grande. Para $h_0=c_Br^{3/2}/L$ se puede exigir $h_0\le1/B$. El logaritmo de (6) a esa escala es
$$
 \le \log(C_B'/c_B)+(5/3)\log L+(3/2)\log(1/r)
 \le C_B''(L+|\log c_B|).
$$
A escala $h_0$, los dos términos de (6) son a lo sumo
$$
 C_B\big[c_B^{1/2}+c_B^{2/3}(1+|\log c_B|)^{1/3}\big]r .
$$
En el primero se usó $\sqrt a\,r^{3/4}\le r$, y en el segundo se cancelan las potencias de $L$. El módulo es creciente en $h$ con la elección del logaritmo de §2. Basta tomar $c_B$ pequeño.

Una separación de $r$ deja al menos $r/2$ en la malla. Los extremos tienen diámetro cero. Hay $O_B(Lr^{-3/2})$ cortes interiores deterministas, cada uno con costo $\le C_B a r^{-2}$ por (8). Se unen los fallos sin condicionar en $M$, se añade $O(a^2)$ y se toma también la cota trivial uno. Esto da el exponente $7/2$, un solo logaritmo y la uniformidad declarada en (1).
