# Ventanas del paisaje y ausencia de brazos

**14 de diciembre de 2026.** Pasamos [203] al paisaje y permitimos contactos en las puntas. Las curvas pueden tener déficit positivo. Para las geodésicas se recuperan algunas consecuencias conocidas sobre estrellas por un argumento directo de cubrimiento. Los resultados cualitativos de dimensión no se presentan como nuevos.

## 1. Estimaciones para curvas

Sean $s<t$, $H=t-s$ y dos ventanas deterministas en esos tiempos de radios $e H^{2/3},f H^{2/3}$, con $0\le e\le f\le1$, en cualquiera de los dos órdenes. Fijemos $k\ge2$ entero y $m=k(k-1)/2$. Denotemos por $\mathcal A$ la existencia de $k$ curvas entre las ventanas con posiciones distintas dos a dos en **todos** los tiempos interiores y suma de déficits $\le a H^{1/3}$ respecto de sus propias puntas. Se admiten coincidencias en las puntas, incluidas las dos a la vez.

Sea $\alpha=\max(a,\sqrt e)$ con $a\ge0$ y $F=\max(f,\alpha^2)$. Para $0<\alpha\le1/2$ tenemos
$$
          \Pr(\mathcal A)\le C_k\log^{C_k}(2/\alpha)
                               \alpha^m F^{(k^2-1-m)/2}.         \tag{1}
$$
Si $\alpha=0$, la probabilidad es cero. Sin restricción sobre los tamaños salvo los anteriores, también se tiene
$$
       \Pr(\mathcal A)\le C_k
                     \left(a+\sqrt{f\log(2/f)}\right)^{k^2-1},    \tag{2}
$$
con el segundo término interior igual a cero si $f=0$. Para las dos ventanas reducidas a puntos esto da el precio $C_k a^{k^2-1}$ sin pérdida de logaritmos. La medibilidad en la completación se obtiene por proyección como en [194, §1], pues la separación en el intervalo abierto se pide en una familia numerable exhaustiva de intervalos compactos interiores.

## 2. De las palabras al paisaje

Usamos primero disjunción en el intervalo **cerrado** y $0<\alpha\le1/2$. Por [166, (1) y §4] podemos tomar duración uno y los dos centros en posición cero, como en [194, §1]. Simulamos con $K=n$, $\ell=n^{80}$, $w=2\ell n^{2/3}$ y $S=\sqrt\ell n^{1/3}$, sobre las filas $1,\ldots,n$. Para la comparación en [203] se usará $\lambda=\ell$, $W=S^2=w/2$ y $A$ fijo suficientemente grande, al menos $80$.

En esta banda el máximo libre difiere del máximo de visitas en $o_{\mathbb P}(S)$ **uniformemente** para posiciones de las dos puntas de módulo $\le1$. En efecto en [194, §2] se toma la ventana física entera $[-w,n\ell+w]$. Para cada par de puntas la partición igual tiene longitud por fila en $[\ell/2,2\ell]$ para $n$ grande. Se usa el mismo evento de intervalos llenos y control de cuentas, tomando peso $4c\log n/\ell$ en la partición igual. Los cortes se desplazan $O(n\log n)$ y la pérdida total es $O(n^2\log n)$. La comparación sirve incluso para puntas escogidas después de observar todas las filas.

A $\alpha,f$ fijos, tomamos el acoplamiento de [185] con un paisaje común a lo largo de la sucesión, extrayendo para tener aciertos eventuales casi seguros también en el párrafo anterior. Si existen las curvas del evento, se recuperan como en [194, §3] cadenas de visitas entre las puntas correspondientes. La separación estricta sobre el cerrado y [184, §4] dan disjunción en marcas para $n$ suficientemente grande. La suma de déficits respecto de los **libres** en sus puntas es a lo sumo $(a+o(1))S$ por [185, (2)] y el párrafo anterior.

Esas ventanas físicas tienen longitudes $4e W,4f W$. El evento discreto se acota por [203, (1)] con parámetros $\alpha,F$ para $L=\log(2/\alpha)$ grande según $k$ y $n$ suficientemente grande según $L$. Esto cubre los factores cuatro de los anchos y el error en el déficit. Si $L$ no es grande se usa la cota uno aumentando $C_k$. Tomando probabilidades del límite inferior de los eventos discretos obtenemos (1) con disjunción cerrada. Para $\alpha=0$ se puede incrementar $a$ y luego llevarlo a cero. En (2) basta [194] con dos radios iguales a $f$, por límite desde radios positivos si hace falta.

Para retirar la condición en los extremos, conservamos las curvas entre $s+u$ y $t-u$ con $u\downarrow0$ determinista. Los déficits de las restricciones son a lo sumo los originales por [188, §2]. Con las ventanas ampliadas en cualquier constante $\xi H^{2/3}$, $\xi>0$, por continuidad de las curvas el evento buscado implica eventualmente el de las restricciones con disjunción cerrada. En las estimaciones anteriores se utilizan las nuevas unidades de duración $H-2u$. Para evitar una condición en el límite superior del radio, si alguno de los radios normalizados supera uno pero está acotado por dos usamos directamente la misma prueba con compacto mayor, tomando en la simulación posiciones de módulo $\le2$ y aumentando $A$ en [203] para absorber los factores constantes. En (2) si el radio mayor se acerca a uno se usa la cota trivial. Del mismo modo en (1) se usa la cota trivial si $\alpha$ se acerca a $1/2$. Tomando primero $u\downarrow0$ y después $\xi\downarrow0$ concluimos.

## 3. Una prueba cuantitativa para salidas desde un punto

Una estrella de $k$ brazos hacia adelante desde $(x,s)$ consiste aquí en $k$ geodésicas desde ese punto que en $(s,s+\tau]$ tienen posiciones distintas dos a dos para algún $\tau>0$. Se puede cortar al tiempo común $s+\tau$ por aditividad. Hacia atrás se usa la definición correspondiente con tiempo decreciente.

Fijemos $B\ge2$ y restrinjamos los centros a $[-B,B]^2$, exigiendo que las curvas mantengan la disjunción hasta tiempo $s+1/B$, con posiciones allí de módulo $\le B$. Si en vez de geodésicas tomamos curvas de déficit total hasta ese instante $\le b$, escribimos $S_{k,B}(b)$ para el conjunto de sus posibles puntos comunes de partida. Todo centro de estrella hacia adelante está en algún $S_{k,B}(0)$ con $B$ entero suficientemente grande.

Para $0<d<1/2$ consideremos un rectángulo determinista
$$
                Q=[z,z+d^2]\times[v,v+d^3]
$$
en posición y tiempo respectivamente. Para $0\le b\le d$ se tiene
$$
        \Pr\{S_{k,B}(b)\cap Q\ne\varnothing\}
               \le C_{k,B} d^m\log^{C_{k,B}}(2/d).               \tag{3}
$$
Para ello tomamos $d$ suficientemente pequeño según $B$ y los dos tiempos deterministas $v+2d^3$ y $v+1/(2B)$, ambos interiores al tramo de disjunción de toda curva que se ensaya en $Q$. Los déficits en la restricción tienen suma $\le b$.

Tomamos en [183, (2)] $M\le C_k\log^{2/3}(2/d)$ con fallo $\le C_k d^{m+1}$. Por [183, (6)] y $b\le d$, las posiciones en el primero de esos tiempos distan de $z$ en a lo sumo $C_{k,B}d^2\log^{2/3}(2/d)$. En el segundo, por [183, (4)] sus módulos son a lo sumo $C_{k,B}\log^{2/3}(2/d)$. El origen $z$ está acotado según $B$ en los rectángulos relevantes y la duración entre los cortes es comparable con uno según $B$. Se puede aplicar la prueba de §2 con $\alpha=d$, $F=1$, absorbiendo los logaritmos en $L^A$ de [203].

Para precisar esta última aplicación, tras el cambio de escala y de centros de [166], los radios a ensayar son a lo sumo $C_{k,B}d^2 L^{2/3}$ y $C_{k,B} L^{2/3}$, $L=\log(2/d)$, y el déficit es $\le C_B d$. Para cada $d$ fijo se usa ese compacto fijo en [185] y §2 y se lleva $n$ a infinito. Se toma $A$ suficientemente grande en [203] de forma independiente de $d$. El fallo en el acoplamiento va a cero para cada $d$, de modo que no queda en (3) ninguna constante de acoplamiento dependiente de $d$. Así se prueba (3) y lo mismo vale en orientación inversa tomando los dos tiempos anteriores a toda la ventana.

## 4. Aplicaciones cualitativas

En la métrica
$$
             d_*((x,s),(y,t))=|x-y|^{1/2}+|s-t|^{1/3}
$$
los conjuntos de estrellas de dos y tres brazos tienen dimensión de Hausdorff a lo sumo $4$ y $2$ respectivamente, y no hay estrellas de cuatro brazos, casi seguramente y en ambos sentidos. En una recta temporal determinista $s$ fija no hay centros de tres brazos casi seguramente. Los centros de dos brazos en ella tienen dimensión euclídea a lo sumo $1/2$.

En efecto, cubrimos la ventana acotada por $O_B(d^{-5})$ rectángulos como en (3), $d=2^{-j}$. El número esperado de los que tocan $S_{k,B}(0)$ es $\le C d^{m-5}\log^C(2/d)$. Su diámetro en $d_*$ es $\le2d$, luego para todo $\beta>5-m$ positivo la suma de los costos de exponente $\beta$ es sumable en esperanza sobre $j$. Si $m>5$, ya es sumable el número de rectángulos y no puede haber puntos. Para una recta de tiempo fijo sólo se usan $O_B(d^{-2})$ rectángulos de diámetro espacial $d^2$. Sale la dimensión euclídea indicada y la ausencia de tres brazos. Se toma la unión en los $B$ enteros y la intersección de sucesos de probabilidad uno para exponentes racionales suficientes. Una familia con más brazos contendría una de cuatro.

Las dimensiones exactas y la ausencia de cuatro brazos forman parte de [Dauvergne, teorema 1.5](https://arxiv.org/pdf/2302.07802#page=7). Véanse también la tabla de entrelazamiento del [lema 4.5 y la figura 7](https://arxiv.org/pdf/2302.07802#page=36) y, para tiempos fijos, [Dauvergne y Pankratz, lema 2.13](https://arxiv.org/pdf/2602.09859#page=13). La deducción anterior de las cotas superiores es independiente de esas citas y se basa en (3), que incluye déficits positivos.
