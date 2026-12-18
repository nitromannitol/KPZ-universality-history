# Transporte de ventanas a precios reducidos

**14 de diciembre de 2026. Objetivo B.** Uniformamos la ecuación de transporte para intervalos finitos sin curvatura puntual. La primitiva se estima hasta tiempos físicos de orden $M^2$ por sitio. Queda una pérdida lineal en $M$ en un término de potencia negativa de la longitud.

## 1. Ley y flujo de contacto

Sea $p$ en un compacto de precios negativos, $M$ grande, $r=Mp$, $j=v(r)$, $c=v'(r)$ y $c'=M^2c=C_M(p)$. Se admiten ampliaciones compactas en $p<0$. Así $c'$ está separado de cero y acotado, y $c^{-1/2}\asymp M$. Usamos la ley ordinaria del equilibrio bilateral a precio $r$ y tiempo determinista, con los relojes futuros independientes. Las alturas físicas $h$ se usan a través de diferencias y $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$. Las medias son $r,j$ respectivamente. Los momentos de todo orden fijo de $f_i$ están acotados uniformemente, por comparación en orden con un precio físico fijo mayor como en [269]. También $j\ge1$.

Esta nota adapta los siguientes capítulos de la auditoría a densidad fija, leídos el 14 de diciembre en `../avances/auditoria_kpz/`. Usamos las identidades de equilibrio de [269, §1] a cada precio y las estimaciones propias [275]–[286]. No usamos una ley límite de perfiles a $M$ fijo ni una cota de segunda derivada de $v$.

| Prueba y líneas | SHA-256 abreviado | Segunda lectura favorable y versión |
|---|---|---|
| `prueba/17_contactos.md`, 3–112 | 054ba929901b8b99 | `lecturas/flujo.md`, 9e7821466d55b431 |
| `prueba/28_mezcla.md`, 60–81 | 820a8767ba9f34c1 | `lecturas/actividad.md`, 6f831c352e335969 |
| `prueba/29_ventanas.md`, 3–97 | d862fd27913b5f9c | `lecturas/ciclo.md`, a10ddeb01722f8dc |

Para $a<b$ a tiempo cero sean $D_{ab},B_{ab}$ de [276, §1] con el fondo sin inserciones e
$$
       I_{ab}=D_{ab}+ B_{ab}/2,\qquad
       \mathcal I_{ab}=\int_{-\infty}^0\sum_i I_{ab}(u,i)\,du,\qquad
       \mathfrak m_{b-a}=\mathbb E\mathcal I_{ab}.
$$
Extendemos $I,\mathcal I$ simétricamente y con diagonal cero. $\lambda$ incluye la esperanza en la ley ordinaria, suma en $i$ e integral en $u<0$. Las fórmulas (Flujo), (Unidad) y (Masas) del capítulo 17 dan para listas finitas de alturas a tiempo cero y funciones invariantes por adición común
$$
\begin{aligned}
 \mathbb E\!\int_0^{f_a}\varphi(h+w e_a)\,dw-j\mathbb E\varphi(h)
    &=\sum_{b\ne a}\operatorname{sgn}(a-b)
                 \mathbb E[\mathcal I_{ab}\partial_b\varphi(h)]
                 +\mathcal E,\\
 |\mathcal E|&\le C\sum_{b\ne a}\sum_d\|\partial_{bd}\varphi\|_\infty,\\
 \left|\int B_{ab}\varphi(h)\,d\lambda-j\mathbb E\varphi(h)\right|
    &\le C\sum_d L_d\qquad(a<b),\\
          j/2\le \mathfrak m_{b-a}&\le j/2+C\epsilon_{c^{-1/2}} .
\end{aligned}                                                     \tag{1}
$$
La suma del error es sobre $b\ne a$ y **todo** $d$. La primera fórmula es para $\varphi\in C_b^2$, la tercera para funciones acotadas con costos Lipschitz por coordenada $L_d$, y $\epsilon$ es de [277, §1].

Veamos la uniformidad de la transferencia. (Retirada) de 17, con las entradas de [277, §1], se usa a cada precio y lista fijos enviando el pasado al infinito, sin requerir una tasa uniforme. Tras ese límite, la cota Lipschitz de (Flujo) sólo usa las integrales de $I_{ab}$, cuyo integrando es $\le C(f_i+f_{i+1})^2$ sobre el evento de [275, (2)] y cero fuera. El error de primer orden de (Flujo) se paga con ese mismo integrando por $f_i+f_{i+1}$, pues las dos inserciones cambian cada altura de la lista en a lo sumo esa suma. Se puede aumentar la constante del factor lineal sin afectar la prueba. En (Unidad), líneas 83–100, las diferencias de indicadores se pagan con $2(f_i+f_{i+1})^2$ en el mismo evento y las de valores con $I_{bd}$ por coordenada. Todos estos costos son uniformes por [275, (2)]. La última línea usa [276, (2)–(3)] con $a<b$ y tiempos iguales. No se mantiene ninguna constante de una cota en compactos físicos de la otra línea.

## 2. Actividad

En un intervalo $A$ de $l\ge1$ sitios ponemos
$$
           X(A)=\sum_{i\in A}(f_i-j),\qquad
           Y(A)=\sum_{i\in A}(\eta_i-r).
$$
Para $\epsilon>0$ fijo, $M$ grande según $\epsilon$,
$$
                 \|X(A)\|_2\le C_\epsilon l^{1/2+\epsilon}.
                                                                    \tag{2}
$$
La norma de $Y(A)$ es $\le C M\sqrt l$ por [279].

Para probar (2) fijemos una distancia $d$ grande, $0<\gamma<1/8$ y
$$
           B=d^{1/2-\gamma},\quad T=t_p(B),\quad a=B^\gamma
$$
de [285, §2]. Comparamos la entrada real a tiempo físico $-M^2 T$ con otras dos entradas de precios reducidos $z_\pm=p\pm a/B$, en ley ordenada independiente de la historia real hasta ese tiempo y de los relojes posteriores. Se propagan por los mismos relojes. Para una fila determinista $i$, con fallo $\le C_H d^{-H}$ para cada $H$ fijo, se tiene al tiempo cero
$$
                     \eta_i^{z_-}\le\eta_i\le\eta_i^{z_+}.
$$
En efecto por [286, (2)] los orígenes característicos hacia las dos filas $i-1,i$ difieren del original en cada dirección en al menos $d_0 a^{1-\eta} B^2$ descontando una fila, con $\eta=1/12$. Los radios de las desviaciones con momentos de todo orden fijo son $\le C a^{2\eta} B^2$ por [282, (4)] y [286, §2]. Como $1-3\eta>0$ se obtiene el fallo indicado usando un orden según $\gamma,H$. En el éxito, el origen del auxiliar mayor hacia $i$ está a la izquierda del original hacia $i-1$, y análogamente del otro lado. El intercambio después del cruce da las desigualdades, exactamente como en 17, líneas 36–40. Los umbrales de $M$ aquí y en los usos de tales fallos pueden depender del orden fijo solicitado.

Sea $\mathcal F$ la información real hasta $-M^2T$. Dadas las entradas auxiliares sólo en ley, sus actividades finales tienen medias condicionales $v(Mz_\pm)$ respecto de $\mathcal F$, a distancia $\le C a/(MB)$ de $j$ por $C_M$ acotado. Por monotonía de la actividad en el gradiente, Jensen y las cuartas normas en el fallo,
$$
                 \|\mathbb E[f_i-j\mid\mathcal F]\|_2
                             \le C a/(MB)+C_H d^{-H}.
$$
Para $i=0,d$ en cada cálculo original conservamos los relojes de la losa en $|k-i-c u|\le d/4$ a tiempo físico $u$, y reponemos el exterior con una copia privada independiente. Los dos cálculos son independientes dada $\mathcal F$ y conservan sus leyes condicionales respectivas. En cada uno se conservan las alturas de $i-1,i$ salvo costo $C_H d^{-H}$ aplicando [282, (4)] en los dos ambientes, pues $d/B^2=d^{2\gamma}$. Para los óptimos contenidos en el tubo se prueba igualdad de alturas por comparación en ambos sentidos. Las cuartas normas de actividad permiten despreciar el fallo en el producto centrado. Se deduce
$$
            |\operatorname{Cov}(f_0,f_d)|
                \le C_\gamma M^{-2}d^{-1+3\gamma}+C_{\gamma,H}d^{-H}.
$$
Para $d$ acotado basta la cota constante. Sumando con las multiplicidades y tomando $3\gamma<2\epsilon$, $H=2$ se obtiene (2).

## 3. Una primitiva a tiempo físico

Tomamos $\Theta=7/20$ como en [286, §2], $A=(a,a+l]\cap\mathbb Z$. Entonces
$$
 \sup_{0\le t\le M^2 l}\left\|R_A(t)\right\|_2
        \le C M l^{1+\Theta},\qquad
           R_A(t)=\int_0^t(X(A)-cY(A))(u)\,du .                   \tag{3}
$$
En efecto con $q(t)=\lfloor ct\rfloor$, $Z_i(t)=h_i(t)-h_{i-q(t)}(0)+r q(t)-jt$, se tiene $\|Z_i(t)\|_2\le C M l^\Theta$ en el rango por [286, (3)] a tiempo reducido $t/M^2$ y [285, (5)]. Las dos identidades necesarias son
$$
 \begin{aligned}
 \sum_{i\in A}[h_i(t)-h_i(0)-jt]
   &=\sum_{d=0}^{q(t)-1} Y(A-d)(0)+\sum_{i\in A}Z_i(t),\\
 Y(A)(u)&=Y(A-q(u))(0)+Z_a(u)-Z_{a+l}(u).
 \end{aligned}
$$
Al integrar la segunda con factor $c$ se obtiene la primera suma salvo una fracción de un bloque, de segunda norma $\le C M\sqrt l$, y los términos en $Z$ cuestan en total $O(M l^{1+\Theta})$ por $ct\le C l$. La diferencia de la suma de corrientes centradas con la integral de $X(A)$ es una martingala de segunda norma $\sqrt{lt\,\mathbb E f_0^2}\le CMl$ por las intensidades de Poisson y la ausencia de marcas simultáneas. Esto prueba (3).

## 4. La ecuación de transporte

Fijemos $n,l\ge1$ enteros y ventanas $A_i=(a_i,a_i+l]\cap\mathbb Z$, $1\le i\le m$, permitiendo repeticiones. Definimos
$$
 \begin{aligned}
 Q_i&=\frac1{l M\sqrt n}\sum_{z\in A_i}(h_z+rz),\qquad
 T_i=-\frac{\sqrt n}{M l}Y(A_i),\\
 \mathcal A_{ij'}&=\frac1{l^2}\sum_{a\in A_i,\,b\in A_{j'}}
                 \operatorname{sgn}(b-a)\mathcal I_{ab}.
 \end{aligned}
$$
Sea $\phi\in C_b^2(\mathbb R^m)$ invariante por traslación común y $C_e$ la suma de las normas supremas de sus derivadas ordenadas de orden $e=0,1,2$, contando las repeticiones. Entonces
$$
 \boxed{\begin{aligned}
 c'\mathbb E[T_i\phi(Q)]&=\sum_{j'=1}^m
         \mathbb E[\mathcal A_{ij'}\partial_{j'}\phi(Q)]+\mathcal R_i,\\
 |\mathcal R_i|&\le C_\epsilon\left[
     \sqrt n\,l^{\Theta-1}C_0+
       (M l^{\Theta-1/2+\epsilon}+l^{-1})C_1+
          \frac{M^{-1}+l^{\Theta-1}}{\sqrt n}C_2\right].
 \end{aligned}}                                                   \tag{4}
$$
Las constantes no dependen de $m$ ni de las posiciones, $M$ grande según $\epsilon$ y el compacto.

Para comprobarlo fijamos un ancla de alturas en el instante inicial y escribimos $\mathcal L$ para el generador a tiempo físico. En una marca en $z$ se suma $f_z/(l M\sqrt n)$ a cada $Q_i$ con $z\in A_i$. Al desarrollar a primer orden, la contribución de $j/(M\sqrt n)$ se anula por la invariancia y (2) da la parte lineal restante. En la segunda derivada cada par de ventanas tiene a lo sumo $l$ sitios comunes y basta la cuarta norma de $f_z$. Por tanto
$$
      \|\mathcal L\phi(Q)\|_2\le
         \frac{C_\epsilon l^{-1/2+\epsilon}}{M\sqrt n}C_1+
         \frac{C}{lM^2n}C_2.
$$
En $t_0=M^2l$, la fórmula de producto con el proceso continuo $R_A$ de variación finita y la estacionariedad de los incrementos dan
$$
 \mathbb E[(X(A)-cY(A))\phi(Q)]
    =t_0^{-1}\left(\mathbb E[R_A(t_0)\phi(Q(t_0))]
      -\int_0^{t_0}\mathbb E[R_A(t)\mathcal L\phi(Q(t))]\,dt\right).
$$
La integral de martingala tiene esperanza nula por (3), las tasas finitas del conjunto de sitios y la acotación de $\phi$. Usando Cauchy–Schwarz queda la cota
$$
 C_\epsilon\left(
      M^{-1}l^\Theta C_0+
      \frac{l^{\Theta+1/2+\epsilon}}{\sqrt n}C_1+
      \frac{l^\Theta}{Mn}C_2\right).
$$

Como $c'T_i=-(M\sqrt n/l)cY(A_i)$, sustituimos por $X(A_i)$ con este error multiplicado por $M\sqrt n/l$. Aplicamos (1) a $\varphi(h)=\phi(Q)$ para cada $a\in A_i$. Reemplazar la integral de la izquierda por $f_a\varphi(h)$ cuesta $C C_1/(l M\sqrt n)$ en media por la segunda norma de $f_a$. El error de derivadas segundas es a lo sumo $C C_2/(M^2 n)$ por la suma de los pesos de cada media. Se suman $l$ sitios y se multiplica por $-M\sqrt n/l$. En cada derivada de primer orden del flujo entra el factor $1/(l M\sqrt n)$ por fila y el signo pasa a $\operatorname{sgn}(b-a)$. Se obtiene (4). $\square$

En particular para $l=\lfloor n^{9/10}\rfloor$, $\epsilon=1/40$ y $n\ge M^{40}$ el error en (4) es $\le C n^{-1/13}(C_0+C_1+C_2)$, pues $1/2-(9/10)(1-\Theta)=-17/200$ y $1/40+(9/10)(\Theta-1/2+1/40)=-7/80$. El precio de los pesos de contacto pendientes está en la esperanza del miembro derecho, donde siguen dependiendo de los perfiles.
