# Viaje uniforme y perfil browniano sin grado

**14 de diciembre de 2026. Objetivo B.** Se extiende el ahorro de dos bandas a partir de una potencia fija grande. La comparación con [217] y la identidad de [277] permiten determinar la escala espacial de varianza sin usar la fórmula interior de identificación.

## 1. Puente de la corriente al perfil

Tomamos la ley ordinaria de [278], $r=r(c)$, $c=M^{-2}$, $j=v(r)$. Fijemos la fila $y$ y el tiempo cero. Para $u\ge0$, $k\ge0$ entero, escribimos
$$
 Y_u=h_y(u)-h_y(0)-ju,\qquad
       S_k=h_{y-k}(0)-h_y(0)-rk,\qquad S_0=0 .
$$
Con $S$ también denotamos su interpolación lineal. Sea $a(n)=\exp(-d_2\sqrt{\log(2+n)})$ con $d_2>0$ suficientemente pequeño. Para $n\ge1$ entero, $M$ grande y cada $p\ge2$ fijo,
$$
 \begin{aligned}
 \|Y_{M^2 n}-S_n\|_p&\le C_p M\sqrt n\,a(n),\\
 \left\|\sup_{0\le u\le n}|S_u|\right\|_p&\le C_p M\sqrt n .         \tag{1}
 \end{aligned}
$$
La primera cota vale también para $n$ real $\ge1$ con $S_{\lfloor n\rfloor}$ a la derecha de la resta. El umbral inicial de $M$ puede depender de $p$. Se tiene además
$$
 \begin{aligned}
 \left\|\sup_{0\le u\le n}|Y_{M^2 u}-S_u|\right\|_4
                &\le C M\sqrt n\,a(n),\\
 W_1\!\left(\mathcal L\!\left(\frac{S_{n\cdot}}{M\sqrt n}\right),
                                      \mathcal L(B)\right)
                &\le C(\epsilon_M^{1/8}+a(n)),\\
 \left|\frac{\mathbb E S_n^2}{M^2 n}-j\right|
                &\le C(\epsilon_M+a(n)) .                           \tag{2}
 \end{aligned}
$$
En la primera línea se entiende la norma cuarta de la variable supremo. $B$ es el movimiento browniano estándar en $[0,1]$ con la métrica de [278]. Por tanto se tiene un principio de invariancia simultáneo al divergir $n$ y $M$ de manera arbitraria. También valen las correspondientes versiones espaciales en dirección opuesta y en intervalos bilaterales fijos tras anclar en el punto deseado.

A precio fijo para el cual valen las cotas,
$$
 j\le \liminf_{n\to\infty} \frac{\mathbb E S_n^2}{M^2 n}
 \le \limsup_{n\to\infty} \frac{\mathbb E S_n^2}{M^2 n}
                  \le j+C\epsilon_M .                              \tag{3}
$$
Así, si se concede **sólo la existencia** de $\chi(r)=\lim_n\mathbb E S_n^2/n$, resulta $0\le c\chi(r)-j\le C\epsilon_M$ y $\chi(r(c))\sim1/c$. Las cotas (1)–(3) no requieren esa existencia ni (VarianzaLibre).

## 2. Ampliación del rango de las dos bandas

Probaremos una estimación algo más fuerte para los tiempos grandes. Dado $A\ge8$ fijo tomemos
$$
 P=4096 A,\qquad s\ge M^P,\qquad
 L_s=M^A\exp(\kappa\sqrt{\log s}),\quad R_s=sL_s^{-8},\qquad
                  b_s=\sqrt s\,L_s^{-3}.
$$
Se puede tomar $\kappa>0$ absoluto. El contenido de (2) de [274] vale con $R_s,b_s$ en lugar del radio y el error allí indicados y la misma noción de fallo pequeño. En particular para $m=\lfloor cs\rfloor$ y $p$ fijo,
$$
                     \|Y_s-S_m\|_p\le C_p b_s .                     \tag{4}
$$
Esto emplea [269]–[270], sin [278]. Detallamos las potencias para la extensión de [274, §§2–3].

Para $t\in[\sqrt s,s]$ se tiene $M\le t^{2/P}$. Así $M^2t^{-9/20}$ y $Mt^{-7/60}$ tienden a cero uniformemente y la erosión de [223, (3)] prueba [274, (5)] para los cortes de su §2. Por [270, (1)] la pérdida $M^2(\log s)^D$ es $o(t^{1/6})$ para todo $D$ fijo. Esto prueba [274, (6)] con la misma unión en tiempos enteros y en $s$. Los techos afines de [267, (1)] permanecen válidos al perturbar $r$ en $\pm t^{-1/8}$ ya que $v$ en esos precios es menor que dos.

Aquí se necesita una mejora del módulo absoluto en el extremo inferior del nuevo rango. Tomemos
$$
                      \delta_0=M^{-32 A},\qquad c_\pm=c\pm\delta_0 .
$$
Por [208, (7)] en $[3c/4,3c/2]$, con potencia fija suficientemente grande según $A$, se tiene
$$
            |r(c_\pm)-r(c)|\ge d_3 M^3\delta_0 > s^{-1/16}
                                                       \ge t^{-1/8}
$$
para $M$ grande. De aquí, por inversión monótona y [268, (1)],
$$
 \begin{aligned}
  |v'(r\pm t^{-1/8})-c|
   &\le \min\{M^{-32A}, C e^{-d_4\sqrt{\log s}}\}\\
   &\le C M^{-16A}e^{-(d_4/2)\sqrt{\log s}}=o(L_s^{-8}),
 \end{aligned}
$$
donde $8\kappa<d_4/2$. No se dedujo de [208] una cota diferencial en todo intervalo.

El desvío estimado en [274, §2] queda así en $O(s^{19/24})+o(sL_s^{-8})=o(R_s)$, pues $L_s\le s^{1/2048}$ para $s$ suficientemente grande. La monotonía de la fila entre cortes y el costo de $\lceil\sqrt s\rceil$ en el primer tramo siguen dando la banda completa para todo óptimo de equilibrio y el origen para $W_y$. En los dos cortes separados por $s$, cada oscilación necesaria de [274, §3] se paga con $b_s$ ya que
$$
            M^2\sqrt{R_s}(\log s)^D
            = b_s M^2 L_s^{-1}(\log s)^D=o(b_s).
$$
La comparación de bandas disjuntas y el centrado por la media se aplican sin cambios. En efecto $b_s\to\infty$, $R_s\to\infty$, $R_s=o(s)$ y la norma segunda de $Y_s-S_m$ es $O(s)$ por [269]–[270]. Los fallos pequeños aportan también $o(1)$ en norma $p$ por esas dos notas a orden $2p$. Así se obtiene (4).

## 3. Empalme y ley de los caminos

Tomamos $A=8$ en §2. Para $M^2 n\ge M^P$, (4) da la primera de (1) con $\exp(-d_5\sqrt{\log(2+n)})$ y $d_5>0$ absoluto. Para $1\le n\le M^{P-2}$, incluso real, [217, (1)] con $\ell=M^2$, $K=n$ y un grado **fijo** que cubra ese intervalo da
$$
                  \|Y_{M^2n}-S_{\lfloor n\rfloor}\|_p
                           \le C_p M n^{1/3}.
$$
En efecto la variable característica de [217] trasladada a la punta $y$ es exactamente la diferencia indicada. Esto sirve con toda pérdida $\exp(-d_5\sqrt{\log(2+n)})$ tras ajustar la constante. El caso de un orden fijo de [217] se toma con las entradas de equilibrio y semilla polinómica de esa nota. No se aplica con el grado variable.

Por [278, (1)] se deduce $\|S_n\|_p\le C_p M\sqrt n$ para cada entero $n\ge1$. Por incrementos estacionarios e interpolación se tiene $\|S_u-S_v\|_p\le C_p M\sqrt{|u-v|}$ en tiempos reales, usando la pendiente lineal en cada tramo para distancias menores que uno. Encadenando en una malla diádica a orden $\max(p,4)$ se obtiene el máximo de (1).

Para los supremos en (2) usemos $\bar Y$ de [278]. El costo de sustituir $Y$ por $\bar Y$ en el intervalo de tiempo físico $[0,M^2 n]$ es $\le C(M^2 n)^{1/4}$ en norma cuarta, por el máximo de los incrementos no centrados en las unidades. Dividido por $M\sqrt n$ es $\le C n^{-1/4}$. Para cada $0\le u\le n$,
$$
            \|\bar Y_{M^2 u}-S_u\|_4
              \le CM\sqrt n\exp(-d_6\sqrt{\log(2+n)})
$$
con algún $d_6>0$. Para $u\ge\sqrt n$ se usa la primera cota de §3 y el costo $O(M)$ de interpolar. Para $u<\sqrt n$ bastan las normas $\le C M n^{1/4}$ de ambas variables. Usamos ahora $m=\lceil \exp(d_6\sqrt{\log(2+n)})\rceil$ intervalos iguales. En sus nodos pagamos el factor $(m+1)^{1/4}$ sobre la última cota. En cada intervalo las oscilaciones de ambos procesos tienen cuarta norma a lo sumo $C M\sqrt{n/m}$ por la cota de incrementos y el encadenamiento de [278, §4]. Su máximo paga $m^{1/4}$ más. Esto demuestra la primera cota de (2), reduciendo $d_2$.

La segunda resulta de la misma prueba para $\bar Y$, (2) de [278] a $T=M^2n$ y la desigualdad triangular. En particular se admite un acoplamiento en ley del perfil con $B$. Para conservar en un desarrollo ulterior la independencia de los relojes futuros respecto del par acoplado basta tomar una extensión de ese acoplamiento usando sólo el perfil y un azar independiente. El transporte mismo sí usa los relojes posteriores. Las otras orientaciones del perfil se obtienen invirtiendo el intervalo y restando el nuevo valor de anclaje, a costo a lo sumo el doble. En un intervalo bilateral recortamos un intervalo desde su extremo derecho que lo cubra, usando un múltiplo entero fijo de $n$, y aplicamos el cambio de escala browniano y la resta del valor en cero.

Por (4) de [277] y $V(0)=0$ se tiene $j\le \mathbb E Y_{M^2n}^2/(M^2 n)\le j+C\epsilon_M$. Por (1) y Cauchy–Schwarz el costo de pasar a $S_n$ en el segundo momento normalizado es $\le C a(n)$. Esto prueba la tercera cota de (2) y (3).

## 4. Secantes y probabilidad de no coalescencia

En [271, (4)] se puede tomar $\delta=0$ por (1) a $M_p=v'(Mp)^{-1/2}\asymp M$, uniformemente en el compacto de precios reducidos negativos de esa nota. Con la misma regla extrema para los dos orígenes, ahora
$$
       \lambda_m(t)\le C (M^2m^2/t)^{1/3}.
$$
En efecto la desigualdad anterior a [271, (5)] usa sólo el cuarto momento en esa cota de perfil. En (6) de [271] tomando $n=\lceil C_0 h^{-2}\rceil$, $T=C_1 M^2 n^2$, las dos excepciones vuelven a tener probabilidades cuya suma es a lo sumo $1/2$ por las mismas elecciones sucesivas de $C_0,C_1$. Así las cotas inferiores de [271, (1)–(2)] se cumplen con exponente **dos** y la cota superior de [271, (3)] con exponente $1/2$. No se ha establecido la linealidad uniforme de las secantes de velocidad. $\square$
