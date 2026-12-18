# Una misma presencia y dos colas relativas

**14 de diciembre de 2026.** Comparamos la observación espacial y la temporal en los mismos relojes. La aproximación será relativa incluso en la transición entre un número grande de columnas y la escala $N$.

## 1. Las dos ventanas

Sean $N,\ell,\nu$ y las pendientes como en [219], $N,\ell\to\infty$, $N\le\ell^\nu$, $H=\ell N$. En ley ordinaria para $u\ge\ell$ sea $n=\lfloor u/\ell\rfloor$ y consideremos
$$
        E=\{Z_n(0)>Z_0(0)\},\qquad
        F=\{Z_n(0)>Z_n(u)\},\qquad Z_i(t)=h_i^-(t)-h_i^+(t).
$$
Para todo $A\ge1$ fijo, $1\le n\le A N$, $\epsilon>0$ fijo,
$$
         \Pr(E\triangle F)\le C_{A,\nu,\epsilon}
                             \sqrt{n/N}\, n^{-1/3+\epsilon}.       \tag{1}
$$
Las leyes de la realización completa de los relojes y equilibrios bajo cada uno de los dos condicionamientos distan por tanto $O_{A,\nu,\epsilon}(n^{-1/3+\epsilon})$ en variación total.

En efecto, para $n$ grande sea $a$ de [238] con parámetro $\min(\epsilon,1/12)$, $j=\lceil 2a+2\rceil$. En el éxito de [238, (1)]
$$
            Z_{-j}(0)\le Z_n(u)\le Z_j(0)
$$
pues $-1<n-u/\ell\le0$. El fallo en intersección con $E\cup F$ cuesta a lo sumo $C_p\sqrt{n/N}\,n^{-p}$ para $p$ arbitrario, empleando [238] con cada una de las dos parejas testigo y caja fija. Las dos afirmaciones de orden son las mismas con cualquier testigo. Fuera de esa excepción ambos eventos quedan entre la presencia en $(j,n]$ y la presencia en $(-j,n]$ en el corte inicial. Por [230, §2] $p_k=\Pr(Z_k(0)>Z_0(0))$ es la restricción de una función cóncava nula en cero. De ahí, por [227],
$$
        p_{n+j}-p_{n-j}\le\frac{2j}{n-j}p_{n-j}
                         \le C\sqrt{n/N}\, n^{-1/3+\epsilon}.
$$
Usamos $j<n/2$. Para $n$ acotado basta [230, (4)], que también da probabilidad de ambos sucesos $\ge c_A\sqrt{n/N}$ en todo el rango. De la fórmula de densidades para los condicionamientos se obtiene la afirmación de variación total.

## 2. Por punto y bajo la ley ordinaria

Usamos la intensidad $p$, la escala $R$, una unidad $d$ y la ley de Palm por punto $P^\circ$ de acuerdo con la tabla
$$
 \begin{array}{c|cccc}
    &p&R&d&P^\circ\\ \hline
   \text{sitios}&p_s&N&1&P_s^\circ\\
   \text{eventos}&p_t&H&\ell&P_t^\circ .
 \end{array}
$$
En ambos casos $R=dN$. $G$ es la brecha hasta el siguiente punto en unidades físicas. Escribamos
$$
       P(u)=p\mathbb E^\circ\min(G,u),\qquad
       B(x)=1-S_*(x),\qquad
       \Pi(x)=\int_x^\infty\frac{e^{-y/2}}{\sqrt{2\pi}\,y^{3/2}}\,dy .
$$
Por [230, §2] $P$ es la probabilidad ordinaria de presencia a longitud $u$, con interpolación lineal entre enteros en espacio. Existe $e=e(\nu)>0$ tal que para $1\le m\le A N$ real y en los dos casos
$$
 \begin{split}
       |P(dm)-B(m/N)|&\le C_A\sqrt{m/N}\,m^{-e},\\
       \left|p R\,P^\circ(G>dm)-\Pi(m/N)\right|
                       &\le C_A\sqrt{N/m}\, m^{-e}.              \tag{2}
 \end{split}
$$
Las constantes también dependen de $\nu$. En particular, para $1\le m\le N$,
$$
    p\sqrt{R\,dm}\ P^\circ(G>dm)
            =\sqrt{2/\pi}+O_\nu\big(m^{-e}+\sqrt{m/N}\big).        \tag{3}
$$
En la segunda línea de (2) el error es relativo de potencia en cada rango escrito, pues $\sqrt{x}\Pi(x)$ se mantiene separado de cero en $0<x\le A$.

Para la primera línea en espacio y $m$ entero $\le N$ usamos [237, (2)]. Si $N<m\le (A+1)N$ entero se aplica [222, (2)] con tamaño $m$, índices $-\sqrt{m/N},0$ e intervalo $[0,1]$, ampliando el grado de $\nu$ a $\nu+1$. Así el error es $O_A(m^{-e_0})$ para cierto $e_0>0$ que puede elegirse común a los dos rangos. Por [219, §3] para $V$ normal estándar
$$
                 B(x)=\mathbb E\min(1,x/V^2),\quad
                 B'(x)=\Pi(x),\qquad x>0 .
$$
El paso de entero a real cuesta $O(1/\sqrt{m N})$ por monotonía y $\Pi(x)\le C x^{-1/2}$. Para tiempo usamos la misma fórmula en $n=\lfloor m\rfloor$, con (1) y traslación de la columna $n$ a cero para el segundo evento. Se obtiene la primera línea con algún exponente $\alpha>0$, que tomamos $\le1/6$ y que sirve también ampliando la constante $A$ a $2A+2$.

Para la segunda línea sea $x=m/N$ y $h=m^{-\alpha/2}$. Para $m$ mayor que una constante, $h\le1/2$ y $m(1-h)\ge1$. Por concavidad, la derivada por la derecha de $y\mapsto P(Ry)$ en $x$ está entre las dos secantes a distancia $xh$. Esa derivada es $p R\,P^\circ(G>dm)$ aun en los átomos, por convergencia dominada. Cambiar $P(Ry)$ por $B(y)$ en cada secante cuesta $O_A(x^{-1/2}m^{-\alpha}/h)$ por el primer renglón. Cada secante de $B$ dista a lo sumo $C h x^{-1/2}$ de $\Pi(x)$ porque $|B''(y)|\le C x^{-3/2}$ para $y\in[x/2,2x]$. Así basta $e=\alpha/2$. En $m$ acotado usamos [230, (1)] y la cota de $\Pi$. Finalmente $\Pi(x)=\sqrt{2/\pi}\,x^{-1/2}+O(1)$ en $(0,1]$ por integración del error de quitar el exponencial hasta uno. Esto prueba (3).

## 3. Qué se trasladó

El paso con presencias anidadas proviene del [tomo IX, cap. 198 §4](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7, [dictámenes §§6 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. El uso de [238] con los dos testigos evita la necesidad de un cono de ancho $O(n)$ en tiempo físico $\ell n$. El control físico para duración menor que $\ell$ se encuentra en [232], con una referencia diferente. Para la derivada se usó la inversión local de [230]. La potencia en (2) se mide con el avance efectivo, aun si la duración física crece mucho más rápido que cualquier potencia de ese avance.
