# 068 · Geometría de las tasas y comienzo de la meseta

14 de diciembre de 2026, versión 1. Modelo bilateral lateral en $\mathbb Z$, ley ordinaria de tasa uno. Usamos 001 v2 §1, 002 v2 §§1,4, 003b v2 §2, 009 v2 §§1–5, 063 v1 §§3–4 y 065–067 v1. Se incorporan las adendas B y C del dictamen de 066 y la observación sobre la ruta de primer acceso en el de 067. La letra $K$ representa la tasa de la semilla con piso cero al leer. Se consideran desplazamientos no negativos por reflexión.

## 1. Tres mecanismos

Para $0<c<1$, $w\ge0$, con ínfimo infinito en ausencia de candidatos, sean
$$
 \begin{aligned}
  S(c,w)&=\inf\{1-l:\ c<l\le1,\ l g(c/l)\le w\},\\
  P(c,w)&=\inf\{p I(a):\ 0\le a<c,\ 0\le p<1,\\
     &\hspace{30mm} d=(c-pa)/(1-p)<1,\
                    p g(a)+(1-p)g(d)\le w\}.
 \end{aligned}
$$
Entonces
$$
                      K(c,w)=\min\{I(c),S(c,w),P(c,w)\}.
 \tag{411}
$$
El primer coste es el de perder el acceso a la velocidad solicitada. El segundo usa silencio y un tramo libre. El tercero utiliza una restricción del frente en una sola losa además del tramo libre.

En efecto por (406) vale $K\le I(c)$. Para una opción de $S$ tomamos $r=R(c/l)$ y ensayamos en la envolvente de 066 una masa $l$ en el punto de parámetro uno y el resto en el silencio. La abscisa es $lv(r)=l g(c/l)+rc$ y se obtiene $K\le S$. Para $P$ usamos $r=R(d)$ y las masas $p,1-p$ en $a,1$. Como $g(u)+ru$ es no decreciente hasta $d$, $f_r(a)=g(a)+ra$, luego la abscisa es $p g(a)+(1-p)g(d)+rc$. Esto da $K\le P$.

Para la otra desigualdad podemos suponer $w<g(c)$, pues si no basta $l=1$ en $S$. Fijemos $r$ finito con $J_r(w+rc)<I(c)$. El óptimo de la envolvente se puede tomar con a lo sumo dos puntos generadores. En efecto, con un maximizador $\lambda$ de (399), cada punto usado debe minimizar $y+\lambda x$ en la misma recta de apoyo. En un segmento bastan los dos extremos. Al asignar velocidad cero a la masa de silencio, la media de velocidades debe ser estrictamente mayor que $c$ por convexidad y monotonía de $I$. Si se usa silencio y una masa $l$ en la curva de parámetro $a$, entonces $la>c$. Ensayando $c/l$ en $f_r(a)$ se obtiene $l g(c/l)\le w$ y el coste es al menos $1-l$. Si sólo se usan puntos de la curva, no pueden tener todos parámetro $\ge c$, pues ensayar $c$ en cada uno daría $w\ge g(c)$. Así hay una masa $p$ en $a<c$ y otra en un parámetro $a_2$ con $pa+(1-p)a_2>c$. Se tiene $d=(c-pa)/(1-p)<a_2\le1$. Ensayar $a,d$ en los dos máximos da $p g(a)+(1-p)g(d)\le w$. El coste es al menos $p I(a)$. Queda (411) tomando el ínfimo en $r$.

## 2. Extremo exacto del intervalo de tasa constante

Escribamos
$$
 \begin{aligned}
     l_*&=1-I(c)=c(1-\log c),\qquad
            p_*(a)= I(c)/I(a) \quad(0\le a<c),\\
     d_*(a)&=c+(c-a)I(c)/(I(a)-I(c)),\\
     U(a)&=p_*(a)g(a)+(1-p_*(a))g(d_*(a)),\qquad U(c)=g(c),\\
     w_*(c)&=\min\left\{l_*g(c/l_*),\ \min_{0\le a\le c}U(a)\right\}.
 \end{aligned}
$$
Como $I(a)-I(c)\ge(c-a)(-\log c)$, se tiene $c\le d_*(a)\le(1-c)/(-\log c)<1$. El extremo $U(c)$ da una extensión continua. Además $c<l_*<1$. Afirmamos que
$$
 \begin{aligned}
   K(c,w)=I(c)&\quad\Longleftrightarrow\quad 0\le w\le w_*(c),\\
    c g(1)-c v_0\log c&<w_*(c)<g(c).
 \end{aligned}
 \tag{412}
$$

En efecto la cuerda $g(u)\ge(1-u)v_0+u g(1)$ es estricta para $0<u<1$, pues la igualdad interior forzaría afinidad en $[0,1]$, incompatible con $g'(0)=0$ y $g(1)<v_0$. Aplicada a $c/l_*$, da $l_* g(c/l_*)>c g(1)-c v_0\log c$. En $U(a)$ la media de las velocidades es $c$, así que la cuerda da al menos $(1-c)v_0+c g(1)$, estrictamente mayor que el piso propuesto pues $I(c)>0$. Por concavidad $g(c)\ge(1-l_*)v_0+l_*g(c/l_*)$, lo cual da el otro extremo estricto.

En $S$, el coste menor que $I(c)$ requiere $l>l_*$. El premio $l g(c/l)$ es estrictamente creciente en $l$, también por su expresión dual con $v\ge v_0$. En $P$ se requiere $p<p_*(a)$. La altura $p g(a)+(1-p)g((c-pa)/(1-p))$ es cóncava en $p$ en ese intervalo cerrado. Esto se obtiene escribiendo la velocidad del segundo término en una combinación como media con pesos proporcionales a los factores $1-p$. En $p=0$ vale $g(c)>w_*(c)$ y en $p=p_*(a)$ vale $U(a)\ge w_*(c)$. Así para coste estrictamente menor la altura es mayor que $w_*(c)$. Recíprocamente si $w>w_*(c)$ se toma un término que da el mínimo en su definición. Para $S$ se aumenta ligeramente $l$ y para $U(a)$, necesariamente $a<c$, se disminuye ligeramente $p$. Por continuidad se sigue por debajo de $w$ y se logra coste menor. Esto prueba (412).

En $(w_*(c),g(c)]$ la función es estrictamente decreciente. En efecto para $w_*(c)<w<g(c)$ el ínfimo de (403) se alcanza a precio finito por (406). Allí $J_r(w+rc)>0$, y una función convexa no creciente que se anula más adelante debe ser estrictamente decreciente hasta su primer cero. Usamos el mismo precio para cualquier umbral mayor. En particular si $w_*(c)<u<z\le g(c)$ y $n/T\to c$, la probabilidad de
$$
                         uT<H_{0,T}(0,n)<zT
$$
tiene logaritmo $-T K(c,z)+o(T)$ por diferencia en (404). El piso no afecta a esta afirmación de acceso.

## 3. Módulo en dirección

Para $0\le c<d\le1$ y $w\ge0$,
$$
   0\le K(c,w)-K(d,w)\le\int_c^d (1-\log u)\,du
                    \le (d-c)(2-\log(d-c)).
 \tag{413}
$$
Fijemos $r\ge0$, $c>0$ y sea $\lambda$ un maximizador de (399) en $w+rc$. Afirmamos $t=\lambda r\le1-\log c$. Sólo hace falta tratar $t>1$. Entonces la abscisa de una combinación óptima en 066 §1 es exactamente $w+rc$ y todos los generadores que aparecen minimizan $y+\lambda x$. En un punto de la curva de parámetro $a$, sea $q$ un minimizador en la expresión dual de $f_r(a)$. La pareja minimiza $I(a)+\lambda(v(q)+(r-q)a)$. Al minimizar primero sobre $a$ se ve que
$$
             a=e^{-\lambda(r-q)},\qquad
             \lambda v(q)+1-a=\chi_r(\lambda)\le1 .
$$
Así $\lambda q\le a\le1$ y $a\le e^{1-t}$. Por ello, para su abscisa $x$,
$$
             \lambda x=\chi_r(\lambda)-I(a)
                      \le a(1-\log a)\le t e^{1-t}.
$$
También sirve para el silencio. Promediando se obtiene $t c\le t e^{1-t}$, como queríamos. Ensayando el mismo exponente en $w+rd$ se deduce
$$
   J_r(w+rc)-J_r(w+rd)\le(d-c)(1-\log c).
$$
Aplicamos la cota en cada tramo de una partición y pasamos a la integral. En $c=0$ se usa un límite a precio fijo por (401). Ya se puede tomar el ínfimo en los precios y queda (413).

## 4. Acceso y cobros antes de cada avance

Hay una diferencia entre que el logaritmo de una probabilidad tenga tasa $I(c)$ y que la probabilidad sea equivalente a la de falta de acceso. Para separar las situaciones usamos un recorrido explícito. Para $n\ge0$, $T>0$, $w\ge0$ y $0<z<1$ se obtiene
$$
 \begin{aligned}
   \mathbb P\{H_{0,T}(0,n)>-\infty,\ H_{0,T}(0,n)\le wT\}
     &\le e^{-T(1-z+w\log z)-n b(z)},\\
       b(z)&=\log\left(1+\frac{z(1-z)}{2(2+z)^2}\right).
 \end{aligned}
 \tag{414}
$$
Para construir la ruta avanzamos a la derecha en las primeras marcas disponibles. Llamemos $U_j$ a la espera en $j$ hasta la primera marca posterior de $j+1$ para $0\le j<n$. Son exponenciales independientes de tasa uno y hay acceso exactamente si $\sum_{j<n}U_j\le T$. Dadas estas esperas, los relojes de cada sitio $i=1,\ldots,n$ después de su marca de llegada son ordinarios e independientes, incluidos los de $-1,0$ desde el inicio. En efecto la espera en la columna siguiente sólo consulta su primera marca después del tiempo acumulado, independiente de su cola trasladada. Inducción sobre columnas da el condicionamiento descrito.

En la espera de avance desde $j$ llamemos $A$ a las marcas de $j$ y $B$ a las de $j-1$. Los pares de listas de marcas así obtenidos y la lista de $n$ desde el arribo final hasta $T$ son condicionalmente independientes, pues las columnas repetidas se usan en intervalos disjuntos de sus colas. En la ruta básica se cobra por toda marca $A$ y por las marcas de $n$ tras el arribo. El total $N$ de esos cobros es condicionalmente Poisson de media $T$.

En cada espera separamos las rachas de $B$ **terminadas** en una $A$. Si la racha tiene $q\ge3$ letras $B$, saltamos a $j-1$ en la primera, cobramos $q-1$ y retornamos en la $A$. Se ganan $q-2$ sobre la ruta que se quedaba en $j$. En los demás casos mantenemos la ruta básica, también en la última racha si no le sigue una $A$ antes del avance. La ganancia adicional $Z_j$ es la suma de $(q-2)^+$ en las rachas terminadas. La trayectoria puede elegirse tras observar las marcas.

Condicionalmente en las esperas que dan acceso, integrar con el factor $z^N$ produce $e^{-T(1-z)}$ y cambia a tasa $z$ los relojes cobrados por la ruta básica, dejando tasa uno en las letras $B$. Es la identidad de las densidades de Poisson en los intervalos indicados. Por tanto
$$
 \mathbb E[{\bf1}_{\{\text{acceso}\}} z^{H_{0,T}(0,n)}]
             \le e^{-T(1-z)}(\mathbb E_z z^{Z_0})^n ,
$$
entendiendo cero todo el integrando sin acceso. A la derecha se retiró la restricción sobre la suma de las esperas después de la integración condicional, pues el factor que quedaba para los $Z_j$ era un producto de funciones no negativas de cada $U_j$. En $\mathbb E_z$ hay una sola espera exponencial de tasa uno, independiente de las letras $A,B$ de tasas $z,1$.

En la superposición con la señal de fin de espera, la longitud $q$ de la racha inicial antes de una $A$ o del fin tiene ley $(1-u)u^q$, $u=1/(2+z)$. La letra siguiente es independiente de $q$ y es una $A$ con probabilidad $z/(1+z)$. Se tiene
$$
       \psi(z)=\mathbb E_z z^{(q-2)^+}
           =1-\frac{(1-z)u^3}{1-uz}
           =1-\frac{1-z}{2(2+z)^2}.
$$
Si se obtuvo una $A$ el experimento reinicia por falta de memoria. Luego $\mathbb E_z z^{Z_0}=1/(1+z(1-\psi(z)))=e^{-b(z)}$. Esto demuestra (414) por Markov.

Al tomar $z\uparrow1$, el cociente de $1-z+w\log z+c b(z)$ por $1-z$ tiende a $1-w+c/18$. Para $0<c<1$ y $n/T\to c$, el fallo de acceso tiende a cero. Si $w<1+c/18$, tomando $z<1$ fijo suficientemente próximo a uno, (414) hace tender a cero también la probabilidad en acceso. Por (10) y la continuidad en el borde se deduce
$$
                 g(c)\ge1+c/18\quad(0\le c\le1),\qquad
                 g(1)\ge19/18 .
 \tag{415}
$$
Para $0<c<1$, si $w\ge0$ y $1-z+w\log z+c b(z)>I(c)$ para algún $z\in(0,1)$, a lo largo de $n/T\to c$ resulta
$$
     \mathbb P\{H^+_{0,T}(0,n)\le wT\}
              =\mathbb P\{\operatorname{Pois}(T)<n\}
                                        (1+O(e^{-d T})).
 \tag{416}
$$
La masa del entero $n-1$ basta para el denominador por el mismo cálculo de 066 §2. En particular tomando $z=c$ sirve todo $0\le w<c+c b(c)/|\log c|$. Se ha usado el precio cero del salto lateral también en los dos movimientos de cada racha elegida.
