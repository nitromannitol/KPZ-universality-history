# Revisión independiente de la densidad uniforme para dos perfiles

**13 de diciembre de 2026. Dictamen favorable a [63, (1)–(2)](63_densidad_uniforme.md).** Verifiqué la cota $Cu$ uniforme en el número de filas suficientemente grande, incluida la hoja, y la minoración $\exp(-C(1+r)^3)$ para el suceso de que todo el cuadrado quede por debajo de $-r$. La prueba permite centros y perfiles dependientes de $m$ en las leyes finitas y cualquier anchura positiva. No encontré una implicación inválida en la demostración con las cajas cartesianas que se usan. En §3 preciso el alcance de la fórmula para el vértice exterior y en §8 doy dos contraejemplos a posibles ampliaciones del enunciado.

## 1. Escalas, cambios de centro y referencia

Uso el núcleo de [28, (1)](28_suavizado_browniano.md), sin deriva. El tiempo interno de una trayectoria es no decreciente y las filas se recorren de $m$ a $1$, o se renumeran en orden de recorrido. Para $z=y-x$, $T=1+2zd^{-1/3}\ge0$ y $u_x=2xd^{-1/3}$, la identidad exacta en $d$ filas es
$$
       P_d(x,y)+J_d(z)
          =d^{1/6}\{L_d^B(u_x,u_x+T)-2\sqrt{dT}\}.
$$
El lado derecho tiene la ley de $\sqrt T\,P_d(0,0)$ para cada par fijo. En $T=0$ todos los incrementos son nulos y $P_d=-d^{2/3}$. En $T<0$ se conserva sólo la convención $P_d=-\infty$, sin evaluar $J_d$.

Para un centro $(a,b)$ de duración $\tau=1+2(b-a)d^{-1/3}>0$, escribo $x'=(x-a)/\tau$, $y'=(y-b)/\tau$ y
$$
    B'_j(s)=\tau^{-1/2}
        \{B_j(2ad^{-1/3}+\tau s)-B_j(2ad^{-1/3})\}.
$$
Ésta es una familia de movimientos estándar independientes de dos lados, también cuando se atraviesa el origen del tiempo. En esta misma realización valen, para todas las puntas admisibles,
$$
\begin{split}
 P_d(x,y)+J_d(y-x)
   &=\sqrt\tau\,\{P'_d(x',y')+J_d(y'-x')\},\\
 P_d(x,y)&=\sqrt\tau\,P'_d(x',y')
      -d^{2/3}(\sqrt\tau-1)^2
      +2d^{1/3}(\sqrt\tau-\tau)(y'-x').
\end{split}
$$
La primera fórmula usa $T=\tau(1+2(y'-x')d^{-1/3})$ y justifica el cambio del **campo** de residuos en [63, §2]. La igualdad puntual en ley sola sería insuficiente para un supremo. La segunda da la reducción de [63, §1]. Los términos afines se reparten entre perfiles y umbral y se divide todo por $\sqrt\tau$. Si $1/2\le\tau\le2$, las semilongitudes nuevas son $\le1$ y la anchura es $\le\sqrt2\,u$. Aunque crezcan los coeficientes afines, los perfiles siguen siendo semicontinuos superiores con máximos reales en sus compactos. Se restan los dos máximos después del cambio.

Por tanto la uniformidad en la pendiente efectiva se reduce a un cuadrado fijo. Con la escala física $\lambda>0$ de [28, §1] se conserva la misma ley en las unidades de esa nota. Si se suma una deriva constante común a las filas, se resta también su producto por la duración. En unidades de altura cruda la anchura debe dividirse por $\sqrt\lambda\,m^{1/3}$. Para $m\ge4096$ el cuadrado fijo tiene todas sus duraciones entre $3/4$ y $5/4$.

## 2. Citas y constantes para el control local

Comprobé las entradas en la versión 7 de *The directed landscape* de Dauvergne, Ortmann y Virág (DOV).

* [Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) da el coeficiente $2(y-x)d^{1/6}$ antes de dividir la fluctuación por $d^{-1/6}$ y un acoplamiento en cada compacto fijo. Para algún $A>1$ el momento $\mathbb E A^{\|P_d-\mathcal S\|^{3/2}}$ tiende a uno. En particular se dispone de un solo umbral de $d$ para acotarlo por dos, suficiente para todos los órdenes de momento.
* La [Definición 1.4, p. 5](https://arxiv.org/pdf/1812.00309v7#page=5) da la ley de la hoja a tiempos $0,1$. La corrección en [(101), p. 55](https://arxiv.org/pdf/1812.00309v7#page=55) y la [Proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) dan momentos de todo orden de $\sup_{[-1,1]^2}|\mathcal S(x,y)+(x-y)^2|$ tomando $b=2$ y duración uno. También se podrían deducir los momentos en este compacto del teorema 1.3 usando primero un único $d$ fijo suficientemente grande y los momentos de las oscilaciones de sus $d$ movimientos.
* La primera línea del melón coincide con el peso desde el origen por [(16), p. 21](https://arxiv.org/pdf/1812.00309v7#page=21) con una trayectoria. El [Teorema 2.5, p. 16](https://arxiv.org/pdf/1812.00309v7#page=16) da $\Pr(|P_d(0,0)|\ge s)\le C\exp(-c s^{3/2})$ para todo $s>0$ y todo $d\ge1$. Así se cubren también niveles grandes frente a $d^{2/3}$.
* La [Definición 1.2, p. 3](https://arxiv.org/pdf/1812.00309v7#page=3) y el [Teorema 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15) identifican $\mathcal S(0,0)$ con la variable de Tracy–Widom GUE. Para la positividad requerida en [63, §2] hacen falta más datos que las cotas superiores de cola. [Tracy y Widom, ecuaciones (21)–(24), p. 7](https://arxiv.org/pdf/solv-int/9901004v2#page=7) dan la fórmula citada con la solución real de Painlevé II y decaimiento de Airy en $+\infty$. También basta la [observación 2 de §2.4, p. 8](https://arxiv.org/pdf/solv-int/9901004v2#page=8), que da la asintótica de la función de distribución a la izquierda. En particular $\Pr\{\mathcal S(0,0)<-4\}\ge F_2(-5)>0$. No se precisa el valor de la constante de la asintótica.

Estas entradas bastan. No se usa una aproximación por puentes, una estimación de densidad previa, una hipótesis sobre la inducción de OSBD ni una versión uniforme de la proyección de [62].

## 3. Cajas de duración desde cero hasta arbitrariamente grande

En [63, (3)] tomo cajas cerradas con lados paralelos a los ejes. Sea $D=|b-a|$ y sea $0<\eta\le1$ el lado todavía sin fijar. La función $\psi(z)=|z|-1+(1+|z|)^{-1}$ es convexa, con $\psi''(z)=2/(1+|z|)^3$. Para $T\ge0$,
$$
    (1+\sqrt T)^2\le 2(1+T)\le4(1+|z|),
    \qquad J_d(z)\ge\psi(z).
$$
Fijo $c_0=1/4$. Si $D\le d^{1/3}/8$, entonces $\tau\in[3/4,5/4]$ y, para $d$ grande, $T\in[1/2,2]$ en toda la caja. Las coordenadas primadas de §1 caen en $[-1,1]^2$, donde $0\le J_d(y'-x')\le16$. Por §§1–2 el supremo $U$ del módulo del residuo en la caja tiene momentos uniformes de cada orden. El fallo a nivel $-1+h$ exige
$$
      U>h-1+\tfrac34\inf_B\psi(y-x)
          \ \ge\ h-1+\tfrac34(D-2).
$$
Markov y la cota trivial en el rango acotado de $D+h$ dan la segunda línea de (3).

Si $D>d^{1/3}/8$ y la caja tiene algún par admisible, se toma $x_-=a-\eta/2$, $y_+=b+\eta/2$, $z_+=y_+-x_-$ y $T_+=1+2z_+d^{-1/3}\ge0$. Toda trayectoria factible puede prolongarse desde $x_-$ y hasta $y_+$ en los respectivos tiempos físicos. Los dos incrementos agregados pueden ser negativos. El costo de quitarlos queda acotado por la suma $W$ de ambas oscilaciones multiplicada por $d^{1/6}$. Cada intervalo tiene longitud $2\eta d^{-1/3}$, así que $\mathbb E W^p\le C_p$ por escalamiento. Restar las dos tangentes cuesta adicionalmente $2d^{1/3}(z_+-z)\le4\eta d^{1/3}$. De allí se obtiene
$$
    \sup_B Q_d\le -J_d(z_+)+\sqrt{T_+}\,|\chi_d|
                  +W+4d^{1/3}+c_0(D+1),
$$
donde $\chi_d$ en $T_+>0$ es el residuo en ese par dividido por $\sqrt{T_+}$ y tiene ley $P_d(0,0)$. Si $T_+=0$ sólo es viable el par exterior y el término aleatorio con $\chi_d$ se suprime. No se divide por la duración central, que aquí hasta puede ser negativa.

Con $d$ suficientemente grande se tiene $|z_+|\ge D/2$ y
$$
 (1+\sqrt{T_+})^2\le4(1+(D+1)d^{-1/3})\le C Dd^{-1/3}.
$$
Por eso $J_d(z_+)\ge c Dd^{1/3}$. El cociente de $4d^{1/3}+c_0(D+1)+1$ por esta última cota es $O(1/D+d^{-1/3})=O(d^{-1/3})$, uniformemente en ambos signos de $b-a$. Se absorbe en $J_d(z_+)/2$. El fallo exige entonces $\sqrt{T_+}|\chi_d|+W>h+J_d(z_+)/2$. Usando el momento de orden $2p$ se obtiene
$$
   \Pr(\text{fallo})\le C_p
       \frac{(1+D)^p}{(h+c Dd^{1/3})^{2p}}
           \le C'_p(1+D+h)^{-p}.
$$
Aquí se usa $T_+\le C(1+D)$ y no se requiere independencia de $W$ y $\chi_d$.

Ahora se fija un orden $p$ y con la segunda línea de (3) a $h=0$ se elige $D_0$ tal que para $D>D_0$ la probabilidad de éxito sea al menos $1/2$, todavía para todo lado $\eta\le1$. Se aumenta el umbral en $d$ hasta que $1/2\le\tau\le2$ si $D\le D_0$. Por continuidad de la hoja y la positividad de §2, para algún $\delta\in(0,1)$ fijo el supremo de $\mathcal S(x,y)+(y-x)^2$ en $[-\delta,\delta]^2$ es menor que $-3$ con probabilidad positiva. La convergencia uniforme en ley y $J_d(z)\to z^2$ localmente uniforme dan una minoración positiva para el suceso análogo con $P_d+J_d$ y nivel estricto $-2$, aumentando $d_0$ por última vez. La caja de lado $\delta$ queda en ese cuadrado tras el cambio de §1. Puesto que $Q_d\le P_d+J_d$ y $2\sqrt\tau>1$, se obtiene el $p_0$ común de la primera línea de (3). No hay elección circular entre $D_0,\delta,d_0$ y $p_0$.

**Precisión editorial.** En la frase «en todo cuadrado» conviene explicitar la orientación cartesiana. La igualdad $z_+=b-a+\delta$ de [63, §2] falla para un cuadrado girado. Por ejemplo al girar $45^\circ$ el rectángulo exterior de coordenadas tiene lado $\sqrt2\,\delta$. Si se pretende toda orientación, basta probar (3) para cajas cartesianas de lado $\delta$ y enunciarla para cuadrados de lado $\delta/\sqrt2$ por inclusión. La malla de §3 de la fuente sólo requiere cajas cartesianas.

## 4. Asociación y paso al plano

En cada caja se toma $h=\varepsilon\inf_B\psi(x/k)\ge0$. Se tiene $|a|/k\le h/\varepsilon+1+\delta/(2k)$. Para $p>2$, la suma sobre centros $(a,b)=\delta(n,n+j)$ de las cotas de fallo se domina por
$$
 C_{p,\varepsilon,\delta}
 \sum_{n,j\in\mathbb Z}(1+|j|+|n|/k)^{-p}
 \le C'_{p,\varepsilon,\delta}\sum_n(1+|n|/k)^{1-p}
 \le C''_{p,\varepsilon,\delta}k.
$$
La elección de $h$ con el ínfimo tiene el signo necesario para que el éxito en toda la malla implique [63, (5)].

Para cualquier subfamilia finita, los tiempos de todos los cortes admisibles están en un compacto común. Las cajas enteramente inviables se omiten. Con interpolación lineal, un incremento entre $s\le t$ tiene como coeficiente del incremento de malla en $I$ la fracción $|[s,t]\cap I|/|I|$. Esto verifica directamente la monotonía aun en tiempos negativos, con puntos interiores a una celda, y para tramos nulos. Los incrementos son independientes tanto entre celdas de una fila como entre filas. Al restar el valor inicial de cada movimiento no se altera ningún peso. El supremo es creciente porque la familia factible es fija y se restan centros deterministas.

Para una coordenada independiente, la covarianza de dos funciones acotadas monótonas en el mismo sentido es la mitad de la esperanza del producto de sus diferencias entre dos copias. Por la descomposición de covarianza condicional y la conservación de la monotonía al integrar una coordenada independiente, la desigualdad se mantiene en el vector. Se itera para productos de funciones decrecientes no negativas. Esto justifica la asociación pese a los solapamientos de cajas.

Los supremos son medibles por compacidad de las trayectorias de cada caja viable y su variación se acota por $2d^{7/6}$ veces el error máximo de los caminos. Las aproximaciones continuas decrecientes del indicador de $(-\infty,b_0]$ valen uno hasta $b_0$ y bajan a cero en $[b_0,b_0+\eta]$. Se refina primero la malla de tiempos y luego se hace $\eta\downarrow0$. Así se incluyen los posibles átomos. Para cada probabilidad de éxito $p_B\ge p_0$ se tiene $-\log p_B\le(1-p_B)/p_0$. Por continuidad desde arriba, la probabilidad de todas las restricciones es al menos $\exp(-C_\varepsilon k)$. El suceso de (5) también es medible directamente por supremos de las diferencias en las cajas de la cubierta numerable.

## 5. Composición sin controlar previamente los cortes

Para $m\ge2d_0k$ se toman $d_i$ iguales al piso o al techo de $m/k$, con la suma requerida. Entonces $d_i\ge d_0$ y $a_i=(kd_i/m)^{1/3}\in[2^{-1/3},2^{1/3}]$. En el grupo $i$ se traslada por el tiempo **determinista** $(d_1+\cdots+d_{i-1})/m$ y se escala el tiempo por $\tau_i=d_i/m$. Así se obtienen núcleos completos independientes por disjunción de filas. La coordenada del corte real se calcula después. El factor de tiempo y el de altura satisfacen
$$
 \frac{2m^{-1/3}k^{-2/3}}{\tau_i}
     =\frac{2d_i^{-1/3}}{a_i^2},
 \qquad
 m^{1/6}\sqrt{\tau_i}\,d_i^{-1/6}
     =\beta_i=k^{-1/3}a_i .
$$
Para los centros se obtiene
$$
   \sum_i \beta_i d_i^{2/3}=m^{2/3},\qquad
   \frac{\beta_i d_i^{1/3}}{a_i^2}=m^{1/3}k^{-2/3}.
$$
La suma de los incrementos en $X$ es $k^{2/3}(y-x)$. Por lo tanto se obtiene [63, (6)] con el mismo factor dos en la parte lineal. Las identidades incluyen las duraciones nulas. Las duraciones negativas se excluyen por el orden de los tiempos.

La probabilidad de (5) para todos los grupos es al menos $\exp(-C_\varepsilon k^2)$. Abarca todos los cortes posibles antes de optimizar. Para $z\ne0$, $\psi(bz)/\psi(z)=b^2(1+|z|)/(1+b|z|)$ si $b>0$. Se usa $b=a_i^{-2}$, que varía en un compacto positivo. Así se obtienen $c_1,c_2,C_1>0$ absolutos en la cota de [63, §4], independientemente de $\varepsilon$. Con $\Delta_j=X_j-X_{j-1}$ se tiene
$$
 \sum_i\psi(X_{i-1}/k)
 \le 2k\psi(X_0/k)+\frac2k\sum_{j=1}^{k-1}(k-j)\psi(\Delta_j)
 \le 2k+2\sum_j\psi(\Delta_j).
$$
En efecto $\psi(u+v)\le2(\psi(u)+\psi(v))$ y se usa Jensen con $k$ términos completando con ceros. Además $|X_0/k|\le k^{-1/3}$. Se puede fijar $0<\varepsilon\le\min(c_1,c_2)/(4C_1)$, lo que da el tope $-c_1 k^{2/3}/2$. No queda restricción sobre las duraciones parciales salvo su admisibilidad. Con $k=\lceil C_2(1+r)^{3/2}\rceil$ y $C_2\ge\max(1,(2/c_1)^{3/2})$ alcanza el nivel $-r$ y el exponente de costo es $O((1+r)^3)$.

## 6. Alturas pequeñas en relación con el desvío

Si $4096\le m<2d_0k$, todas las trayectorias del cuadrado atraviesan $J=[1/4,3/4]$. En [63, §4] la variable normal estándar es $Z$, independiente del proceso residual por regresión gaussiana. Para evitar una posible lectura ambigua conviene adscribir «normal estándar» directamente a $Z$. En cada fila se resta a $B_j(t)$ la cantidad
$$
      \frac{Z}{\sqrt{m|J|}}\int_0^t{\bf1}_J(s)\,ds .
$$
Sumada sobre los tramos de una trayectoria, la proyección aporta $m^{1/6}Z|J|/\sqrt{m|J|}=\sqrt{|J|}\,m^{-1/3} Z$ al peso centrado, idéntico para toda la familia. Luego se separa exactamente del supremo $S_m=\sup_{[-1,1]^2}P_m$, dejando $W_m=S_m-\sqrt{|J|}m^{-1/3}Z$ independiente de $Z$.

La tensión de $S_m$ se deduce de [DOV, Teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3). La del término normal es inmediata. Así se fija $C_3\ge1$ con $\inf_m\Pr(W_m\le C_3)\ge1/2$. Sea $b=(r+C_3)m^{1/3}/\sqrt{|J|}$. La independencia da
$$
    \Pr(S_m\le-r)
       \ge \tfrac12\Pr(-b-1\le Z\le-b)
       \ge \tfrac12(2\pi)^{-1/2}e^{-(b+1)^2/2}.
$$
Como $m^{2/3}\le (2d_0 k)^{2/3}\le C(1+r)$, también se obtiene [63, (2)] en este rango. Los dos casos cubren cualquier relación entre $m$ y $r$, incluido $r=0$.

## 7. Marginalización y derivada de la distribución

Fijados los perfiles con máximos cero, ponemos $M=f\star P_m\star g$ y $F(v)=\Pr(M\le v)$. Se tiene $M\le S_m$ y $M\ge P_m(x_f,y_g)$ para cualquier par de máximos de los perfiles. La primera desigualdad da (7) para $v\le0$ tomando $r=-v$ en (2), y para $v\ge0$ por monotonía. Para la segunda, $J_m(y_g-x_f)\le16$ y $T\le5/4$. Con $r\ge32$, el suceso $P_m(x_f,y_g)\le-r$ implica, en la representación puntual de §1, $\chi_m\le-r/(2\sqrt2)$. Se obtiene (8) por la cola bilateral de §2, aumentando la constante para $0\le r<32$. Aquí es importante que el par de prueba sea fijo respecto del núcleo.

En una malla finita cada puntuación real es afín en los incrementos $z$. Se omiten las trayectorias de puntuación $-\infty$. Queda al menos una y el supremo $M_n$ es convexo finito, continuo por el control uniforme de §4. Para $q>0$ la función
$$
       G(z,v)=\phi_n(z)\exp[-q(M_n(z)-v)_+]
$$
es estrictamente positiva, continua y logcóncava en ambas variables conjuntamente, pues el exponente añadido es el negativo de una función convexa. La mayorante gaussiana sólo hace falta en las variables integradas. En particular la falta de integrabilidad sobre toda la recta de $v$ no afecta el argumento.

Al integrar una coordenada, las secciones $A,B$ son positivas con integrales $a,b$ finitas y estrictamente positivas. Sus funciones de distribución normalizadas son biyecciones de $\mathbb R$ sobre $(0,1)$ con derivadas continuas positivas. Por ello el transporte creciente $T$ es $C^1$ y $B(T(x))T'(x)=A(x)b/a$. La interpolación $Y(x)=(1-\theta)x+\theta T(x)$ es creciente sobre toda la recta, con límites $\pm\infty$ en los dos extremos y $Y'(x)\ge T'(x)^\theta$. La logconcavidad aplicada a las secciones en $x,T(x)$ da para la sección interpolada $H$
$$
    \int H\ge\int A(x)^{1-\theta}
           \big[B(T(x))T'(x)\big]^\theta\,dx=a^{1-\theta}b^\theta .
$$
La continuidad tras integrar se sigue de la dominación gaussiana, que se conserva en las variables restantes. Así se itera. Aunque la dimensión de $z$ cambie con la malla, las integrales son esperanzas de variables entre cero y uno y las interpolaciones se pueden construir con los mismos movimientos. El límite $n\to\infty$ a $q$ fijo y después $q\to\infty$ conserva la desigualdad de logconcavidad y cuenta la igualdad $M=v$. La prueba no presume ausencia de átomos.

Por (7), $\log F$ es finita en $\mathbb R$. La concavidad implica que es localmente Lipschitz, y lo mismo vale para $F$. En los puntos de derivabilidad,
$$
    0\le F'(v)\le F(v)\{\log F(v)-\log F(v-1)\}
            \le F(v)(-\log F(v-1)).
$$
Para $v\ge0$ el último factor está acotado por (7). Para $v=-r<0$ el producto está acotado por $C(2+r)^3 e^{-cr^{3/2}}$ por (7) y (8). Integrar el tope uniforme da (1) en intervalos cerrados, pues la continuidad absoluta local excluye átomos en ambos extremos. En particular se obtiene una densidad de norma esencialmente acotada. No se ha supuesto que la densidad misma sea logcóncava.

## 8. Hoja, cubiertas y pruebas de los límites del enunciado

Para cada elección fija de los dos soportes y los perfiles, la condición de duración central vale para toda altura finita suficientemente grande. Se usa el teorema 1.3 de DOV en un compacto fijo que contenga su producto. El máximo contra los perfiles es 1-Lipschitz en el núcleo allí, incluso para perfiles de máximo finito que valen $-\infty$ en casi todo el intervalo. Para el intervalo abierto $(v-\eta,v+u+\eta)$, la probabilidad límite es a lo sumo el límite inferior de las probabilidades finitas, acotadas por $C(u+2\eta)$. Se deja $\eta\downarrow0$. Para el cerrado $(-\infty,-r]$ del supremo del cuadrado, la probabilidad límite es al menos el límite superior de las probabilidades finitas. Así pasan las dos cotas en las direcciones necesarias. La constante es uniforme porque ya lo era antes de fijar el compacto del paso al límite. No se usa convergencia de los núcleos en compactos crecientes.

En una cubierta de hasta $1+\lceil R\rceil$ intervalos cerrados por lado se conservan las restricciones de máximo finito. Cada máximo global coincide con alguno de los máximos restringidos, de modo que se paga $O(R^2)$ bajo la condición de centros para las piezas. Para datos aleatorios se usa la ley por hipógrafos de [28, §1](28_suavizado_browniano.md) y se fija el conjunto de perfiles y umbral por independencia conjunta antes de aplicar la estimación determinista. Los testigos de (8) se usan sólo en la desigualdad para datos ya fijados. Para mezclar la cota de intervalo no se necesita escogerlos de modo medible. La logconcavidad de las distribuciones mezcladas no es una premisa ni una conclusión necesaria.

Dos ampliaciones fallan aun para soportes de un solo punto.

* Si se permite una duración central nula, en $x=0$, $y=-m^{1/3}/2$ con perfiles nulos únicamente en los puntos indicados y $-\infty$ fuera, el máximo es $-m^{2/3}$ determinista.
* Si sólo se exige independencia individual de cada perfil respecto del núcleo, tomemos $H=P_m(0,0)$ y $U$ uniforme en $[0,1)$ independiente del núcleo. Con ambos soportes en cero y valores $f(0)=U$, $g(0)=-\{U+H\}$, donde las llaves denotan parte fraccionaria, cada perfil por separado es independiente del núcleo. El máximo es $\lfloor U+H\rfloor$, de ley discreta. Asimismo elegir el umbral después de observar el máximo trivializaría la prueba de intervalo.

Las hipótesis de [63, §1] excluyen estas situaciones. La mejora de [38, (1)](38_probabilidad_intervalo.md) se refiere a la ley del máximo con dos perfiles y no da por sí sola una densidad conjunta del campo ni un control para perfiles escogidos con el mismo ruido.
