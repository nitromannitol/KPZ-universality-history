# Tres ramas disjuntas hasta una escala variable

**14 de diciembre de 2026.** Se itera [233] hacia un intervalo del tiempo final. La contracción de los radios se obtiene de estimaciones de puentes entre dos ventanas y de independencia entre intervalos alternados.

## 1. Resultado

Sean $K,\ell$ y las unidades $T=\ell K$, $W=2K^{2/3}$ como en [233], $K\le\ell^\nu$ para un grado fijo $\nu\ge1$. Escribimos $i(u)=i_0+Ku$ para la columna nominal a tiempo $Tu$, con $i_0$ real determinista. Para cada $0<\epsilon<1$ hay $a>0$ tal que si $0<r<1/2$ y $K\ge r^{-10}$, se cumple
$$
 \Pr\left\{\begin{array}{l}
  \text{hay tres óptimos de semilla hasta }T\text{ con orígenes}\\
  \text{a distancia }\le r^{-a}W\text{ de }i(0)
       \text{ y destinos a distancia}\\
  \le r^{2-a}W\text{ de }i(1),\text{ disjuntos dos a dos en posiciones}\\
  \text{en todo el tramo }[0,T(1-r^3)]
                 \end{array}\right\}\le C_{\epsilon,\nu} r^{3-\epsilon}.
                                                                    \tag{1}
$$
Se pueden incluir factores constantes en ambos radios ajustando la constante. No se imponen precios a las puntas ni se fija regla de desempate. El intervalo de disjunción incluye ambos extremos y las dos lecturas en las marcas. En particular se acota la probabilidad de tres antepasados distintos a tiempo $T(1-r^3)$ entre los caminos **inferiores** hacia una misma punta desde cualesquiera entradas en la ventana. Si dos elegidos de ese tipo coinciden antes de ese tiempo, desde la coincidencia hacia el destino común siguen el mismo sufijo mínimo entre sus propias puntas, por sustitución del sufijo y minimalidad, aun si sus precios de entrada son diferentes.

## 2. Una banda preliminar hasta el último corte

Primero tomamos $\lambda=2^{-J}$ con $J$ entero grande pero fijo y $r=\lambda^m$ con $m$ entero. Sea $n=3Jm$. Usamos los cortes
$$
      u_l=1-2^{-l},\qquad K_l=2^{-l}K,\qquad W_l=2 K_l^{2/3}
                          \qquad(0\le l\le n).
$$
Tenemos $K_n\ge r^{-7}$ y $W_n=r^2 W$. Si $\pi$ es un óptimo de semilla entre las ventanas de §1, escribimos
$$
                       q_l=\frac{|\pi(Tu_l)-i(u_l)|}{W_l}.
$$
Tomamos $0<a<1/10$. Con fallo $\le C_p r^p$ para todo $p$ fijo,
$$
                  \max_{0\le l\le n} q_l\le C_0 r^{-a}            \tag{2}
$$
para **todos** esos óptimos. El mismo resultado vale para una lista $0,\ldots,n$ con $2^{-n}$ entre $r^3$ y un múltiplo fijo de $r^3$.

En efecto aplicamos [226, (1)] al tramo entre $Tu_l$ y $T$, en la mitad, con radios $C_0 r^{-a} W_l,r^{-a}W_n$ y parámetro $D=r^{-a}$. Para $r$ pequeño la diferencia de radios es $\le K_l/2$ por $K_l\ge r^{-7}$. Dividiendo la nueva cota por $W_{l+1}$ se obtiene
$$
        q_{l+1}\le\left(2^{-1/3}(C_0+1)+C 2^{2/3}\right)r^{-a}
                                                     \le C_0 r^{-a}
$$
para $C_0$ fijo suficientemente grande, siempre que $q_l\le C_0 r^{-a}$. Se usa que cada tramo del óptimo maximiza entre sus propias puntas. El inicio es inmediato. Para los radios con factores fijos se cambia el uno en la expresión y se ajusta $C_0$. Unimos $O(\log(1/r))$ fallos de potencia arbitraria eligiendo el orden en [226] según $a,p$. Se usa el resultado para $r$ suficientemente pequeño, cuando los tamaños de todos los tramos superan los umbrales de esa nota.

## 3. Una cota local del radio normalizado

Para $1\le l<n$ usamos sólo los relojes de $[Tu_{l-1},Tu_{l+1})$. El avance nominal del puente vale $3K_l/2$ y la fracción de tiempo hasta $Tu_l$ vale $2/3$. Centramos las ventanas sobre $i$ en los extremos de ese intervalo, con radios $jW_{l-1}$ y $kW_{l+1}$, para enteros $0\le j,k\le\lceil C_0r^{-a}\rceil$. La diferencia de radios es $\le3K_l/4$ para $r$ suficientemente pequeño. Hay una variable $U_l\ge1$ tal que en **todos** estos puentes y para todos los óptimos con esas puntas
$$
 |\pi(Tu_l)-i(u_l)|\le
 \tfrac13 jW_{l-1}+\tfrac23 kW_{l+1}
                 + U_l W_l (1+j+k)^{1/2},\qquad
            \Pr(U_l>z)\le C_p z^{-p}\quad(z\ge1).                \tag{3}
$$
Tomamos el máximo de uno y de los excesos normalizados de la primera desigualdad, omitiendo los pares sin acceso. Se aplica [226, (1)] con parámetro proporcional a $z(1+j+k)^{1/2}$, aumentando el orden a más de $\max(4,p)$ para sumar sobre los enteros. Para $z$ acotado se amplía la constante. Los $U_l$ de una misma paridad son independientes.

En (2) aplicamos (3) con los enteros superiores de $q_{l-1},q_{l+1}$. Queda
$$
 q_l\le \tfrac{2^{2/3}}3 q_{l-1}
        +\tfrac{2^{1/3}}3 q_{l+1}
        +C+C U_l\sqrt{1+q_{l-1}+q_{l+1}} .
$$
La suma de los dos coeficientes es estrictamente inferior a uno. Por Young aumentamos un poco cada uno, con suma aún $\theta<1$, dejando un resto $C U_l^2$. Formamos la matriz no negativa de esos coeficientes en los vecinos, con filas cero en los bordes. Su potencia de orden $k$ tiene norma de filas $\le\theta^k$ y entradas cero para $|l-i|>k$. Iterando hasta infinito con (2) en ambas fronteras se sigue
$$
     q_l\le C_1\left(r^{-a}(\theta^l+\theta^{n-l})+
                        \sum_{i=1}^{n-1}\theta^{|l-i|}U_i^2\right).
                                                                    \tag{4}
$$
La cota vale simultáneamente para todas las trayectorias del enunciado.

## 4. Cantidad de franjas con radio grande

Fijamos $\epsilon_0,\beta>0$ con $(3-\epsilon_0)(1-\beta)>3-\epsilon/2$. Tomamos $\zeta$ de [233] para $\epsilon_0$, $D=2^{J\zeta}$. Agrupamos los índices en $m$ franjas $[3Jk,3J(k+1)]$. Llamamos buena una franja si para ambos extremos el lado derecho de (4) es $\le D$.

En primer lugar, el término de los bordes vale $\le D/2$ salvo en índices a distancia $\le C(1+a Jm)$ de alguno de ellos. Se pierden a lo sumo $C'(1+am)$ franjas. Se elige $a$ suficientemente chico y luego $m$ suficientemente grande para que esto sea $\le\beta m/2$. Las constantes de (4) son independientes de $a$ en $(0,1/10)$ para $r$ suficientemente pequeño.

En segundo lugar, sea $M=c D$ con $c>0$ tan pequeño que $C_1 c\sum_{j\in\mathbb Z}\theta^{|j|/2}<1/2$. Para que la suma en (4) contribuya más de $D/2$ en un índice $l$ de la lista de extremos es necesario algún $U_i^2>M\theta^{-|l-i|/2}$. Cada $i$ puede afectar a lo sumo
$$
      Y_i=\mathbf 1_{\{U_i^2>M\}}
           \left(1+\frac{C_\theta}{J}\log(U_i^2/M)\right)
$$
índices de la lista, por el paso $3J$. Cada índice afecta a lo sumo dos franjas.

Para $B>0$ fijo y $J$ suficientemente grande, (3) implica
$$
                 \mathbb E\exp(B J Y_i)\le 1+e^{-J}.               \tag{5}
$$
En efecto el exceso sobre uno se acota por
$e^{BJ}\mathbb E[(U_i^2/M)^h]$ con $h\ge B C_\theta$ y $h\zeta\log2>B+2$. Se fija $h$ antes de aumentar $J$. Si $\sum_i Y_i>\beta m/4$, alguna paridad suma más de $\beta m/8$. Por independencia en esa paridad y (5), el costo es a lo sumo
$$
                  2\exp(-BJ\beta m/8+3Jm e^{-J}).
$$
Primero elegimos $B$ según $\beta$ para que esto sea $O(r^6)$ tomando $J$ grande. Con el fallo de (2) del mismo orden, hay al menos $(1-\beta)m$ franjas buenas.

## 5. Tres caminos en las franjas

Para $l=3Jk$, $h=l+3J$, definimos el evento de tres óptimos de semilla disjuntos de $Tu_l$ a $Tu_h$ entre ventanas centradas en $i(u_l)$ e $i(u_h)$ de radios $D W_l,D\lambda^2 W_l$. Estos eventos tienen ventanas deterministas y son independientes entre sí. Por [233, (1)] con $b=1-\lambda^3$, su probabilidad es $\le\lambda^{3-\epsilon_0}$, pues $K_l\ge r^{-7}$, $K_l\le\ell^\nu$ y se toma $r$ pequeño **después** de fijar $J$.

Bajo (2), si existe la terna de §1, en cada franja buena se cumple el evento recién definido, por restricción a las puntas propias y (4). Sin condicionar en el conjunto de franjas buenas, la probabilidad de (1) queda acotada por
$$
        C r^6+2^m\lambda^{(3-\epsilon_0)(1-\beta)m}
                                             \le C r^{3-\epsilon},
$$
para $J$ suficientemente grande. Para los $m$ acotados se amplía la constante.

Dado $r$ arbitrario pequeño se toma $r'=\lambda^m$ con $r\le r'<r/\lambda$. Usamos para $r$ el exponente $a/2$ en ambos radios. Para $r$ pequeño $r^{-a/2}\le (r')^{-a}$ y $r^{2-a/2}\le (r')^{2-a}$. La disjunción exigida hasta $T(1-r^3)$ implica la exigida hasta $T(1-(r')^3)$ y la hipótesis de tamaño también se conserva. El factor $\lambda^{-(3-\epsilon)}$ queda en la constante. Esto completa (1), también con factores fijos en los radios.

## 6. Procedencia y alcance

Se adaptan la contracción y la cuenta de índices del [tomo VIII, caps. 179 §3 y 180](../../avances/objetivo_2/manuscrito_saltos.md), versión 9566b0e75bf78ac0, y la iteración a un solo lado del [tomo IX, cap. 190 §§2–3](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7. Dictámenes favorables para las hipótesis de esas líneas en [VIII, §§8 y 14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111, y [IX, §§1–2 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. La resta de forma en direcciones interiores se sustituye por [226, (1)] con parámetros polinómicos. El estimador (3) se construye en el propio tramo de relojes. La terna de [233] puede elegirse una vez vistos los relojes. No se invoca la cota de tres ramas de la otra línea ni una tasa de convergencia de [233] en función de $\lambda$.
