# Una losa con entrada gaussiana y observaciones en una ventana creciente

Se trabaja bajo (CU) en un compacto interior de pendientes $r$, con ampliaciones fijas, o con la aplicación del tomo III. Usamos [PerfilPotencia](perfil.md), [CurvaturaPotencia](curvatura.md) y las escalas de [coeficiente](../coeficiente.md). Para $0<b<1$, escribimos
$$
 \begin{aligned}
 t&=b^{-3},\quad c=v'(r),\quad m=\lfloor ct\rfloor,\quad
 \Delta=b^2,\quad x_i=i\Delta,\quad N=\lceil1/\Delta\rceil,\\
 K_{ik}&=b\big[H_{0,t}(i,m+k)+r(m+k-i)-t v(r)\big],\\
 (Kf)_k&=\max_i(f_i+K_{ik}),\qquad X_k(f)=(Kf)_k-f_k .
 \end{aligned}
$$
La semilla $H$ se toma con valor $-\infty$ sin acceso. La entrada es independiente de los relojes de la losa y se ancla en cero. Se usan
$$
 Z_i=\sqrt{\chi(r)}\,\mathcal B(x_i),\qquad
             E_i^s=b(h_i^s-h_0^s+s i),
$$
con $\mathcal B$ browniano bilateral estándar y $h^s$ la altura ordinaria del equilibrio en la recta a pendiente $s$. Para $f=E^r$ los incrementos de $Kf$ tienen exactamente la ley de los de $f$.

## 1. Colas para cualquier deriva acotada en pendiente

Sea $f$ cualquiera de $Z,E^s$ más una función determinista de $x_i$ con constante Lipschitz acotada por $C_0$, para $s$ en la ampliación. Si $J$ es un intervalo de $N$ sitios y $k_0\in J$, entonces
$$
 \begin{split}
 \mathbb P\{\sup_{k\in J} ((Kf)_k-f_{k_0})>y\}
       +\mathbb P\{|X_{k_0}(f)|>y\}
          \le C e^{-d y\min(\sqrt y,b^{-1})},\qquad y\ge1 .
 \end{split}
 \tag{ColaLosa}
$$
Para $y\le b^{-2}$, al mismo costo todos los ganadores a $k_0$ permanecen en
$$
             \Delta |i(u)-cu-k_0|\le C\sqrt y,\qquad 0\le u\le t .
 \tag{TuboLosa}
$$
El mismo enunciado vale para $f=0$. Todas las constantes admiten uniformidad para parámetros en compactos.

**Prueba.** Consideramos $y$ grande y $b$ suficientemente pequeño, y sea $A=\epsilon\min(\sqrt y,b^{-1})$, con $\epsilon>0$ pequeño fijo. Podemos exigir $A$ mayor que cualquier constante prefijada, ajustando ambos umbrales. Para un camino de la losa escribimos $D=\Delta\operatorname{osc}(i(u)-cu)$ y $V=b[H_\pi+r(i(t)-i(0))-t v(r)]$ con $H_\pi$ el número de cobros. (Multiescala) de [premio superior](../forma/premio_superior.md), para la unidad de altura $1/(Ab)$, da salvo costo $\le C e^{-d Ay}$, en todos los caminos que llegan a $m+J$,
$$
                          V+k_* A D\le y/8 .
 \tag{TechoLosa}
$$
En efecto, bajo (CU) la escala de tiempo de esa unidad es comparable a $(Ab)^{-3}$ y cabe en $t$. La cantidad $\Delta^{-1}$ es comparable a $R_t$, así que basta una cantidad acotada de celdas finales. El umbral en (Multiescala) es $\le C A^3+u$ para $A V+k_* A^2 D$. Se toma $u=Ay/16$ y $\epsilon$ suficientemente pequeño.

Por otro lado el máximo afín hacia $m+k_0$ satisface
$$
                      \max_i K_{i k_0}\ge -y/8
$$
salvo el mismo tipo de costo. En efecto dividimos en $l=\lfloor A^3\rfloor$ losas de duración $t/l\ge1$. El déficit positivo se domina en unidades originales por la suma de $l$ copias independientes del déficit afín a esa duración, eligiendo hacia atrás desde el ganador. Por [Bernstein §1](../forma/bernstein.md) y $B_{t/l}\le C/(Ab)$, en las unidades actuales el costo es $\le2^l e^{-d_0 A y}$ por Chernoff. Se reduce $\epsilon$ también para absorber $l\log2$ en el exponente.

Por (Ventanas) de [coeficiente §2](../coeficiente.md) o por la cota del máximo browniano con deriva negativa, para todo $\xi>0$ fijo pequeño y $A$ suficientemente grande podemos exigir
$$
            |f_i-f_{k_0}|\le y/8+\xi A|x_i-x_{k_0}|
                     \qquad(i\in\mathbb Z)
$$
salvo costo $\le C_\xi e^{-d_\xi Ay}$. Para $E^s$ se toma penalización $\xi Ab/2$ y umbral $y/(8b)$ en unidades originales. La deriva se absorbe al tomar $\xi A\ge2C_0$. Para $Z$ se aplican las martingalas exponenciales en cada semieje y signo con la misma holgura.

Un camino a $m+J$ verifica $|x_{i(0)}-x_{k_0}|\le D+3$. Por ello su valor respecto de $f_{k_0}$ es $\le y/4+3\xi A-(k_*-\xi)AD$. Un óptimo afín hacia $m+k_0$ tiene $D\le y/(4k_* A)$ y por tanto cuesta en entrada a lo sumo $y/8+\xi y/(4k_*)+3\xi A$. Elegir $\xi<k_*/4$ muestra que $X_{k_0}\ge-y/2$ para $y$ grande. Se obtiene también $D\le C y/A$ para los ganadores verdaderos, lo que prueba ambas afirmaciones. Para $f=0$ basta el mismo argumento suprimiendo la deriva y el ruido de entrada.

Para completar §1 en $b_0\le b<1$ con $b_0>0$ fijo, $t,m,N$ están acotados. Por (Ventanas) con penalización uno o la cota browniana, se tiene simultáneamente $|f_i-f_{k_0}|\le y/4+C|i-k_0|$ salvo costo $C e^{-d y}$. Los caminos hacia $m+J$ tienen $|i(0)-k_0|\le C+H_\pi$, y la probabilidad de que alguno cobre $l$ o más marcas es $\le N(2t)^l/l!$ por conteo hacia atrás de sus últimas $l$ marcas. Esto controla el exceso. Para el piso basta la vertical en $m+k_0$. La tasa pedida es a lo sumo $y/b_0$ y para (TuboLosa) $y\le b_0^{-2}$ permite aumentar la constante del costo.

En particular, para cada $p$ fijo y $b$ suficientemente chico según $p$, las exponenciales de parámetro $p$ de $|X_{k_0}|$ y de $\sup_{k\in J}((Kf)_k-f_{k_0})$ tienen medias uniformemente acotadas. En una ventana $|i|\le C_1 L N$, $L\ge1$, tanto $\sup|f_i|$ como $\sup (Kf)_i$ tienen momentos exponenciales positivos de cada parámetro fijo acotados por $C_p e^{C_p L}$, si $f_0=0$. Para la entrada se integran las colas maximales de (Ventanas) con el factor $b$ o las gaussianas. Para la salida se unen $O(1+L)$ ventanas de $N$ sitios y se aplica Cauchy–Schwarz con la cota de entrada en cada ancla.

## 2. Estacionariedad aproximada en una ventana

Fijamos $L=\lfloor\epsilon_0\log(1/b)\rfloor$ con $\epsilon_0>0$ constante. Para cualquier $\epsilon_0$ fijo se cumple $L\to\infty$ y, para $C_1$ fijo y entradas como en §1, se pueden restringir todas las trayectorias hacia los sitios $m+k$ con $|k|\le C_1 L N$ a sus respectivos tubos de radio $L N$ y recortar $X_k$ entre $\pm L$ con probabilidad de modificación $\le C_p b^p$ para cada $p>0$. La restricción sin acceso se recorta al piso. En efecto, para $y=L$ en (ColaLosa) y (TuboLosa), $C\sqrt L\le L$ eventualmente y $e^{-d L^{3/2}}$ absorbe incluso la unión sobre $O(L b^{-2})$ sitios.

Para un perfil $f$ sea $\bar f=f-f_0$. Considérese una función $\phi$ de los valores anclados para $|k|\le C_1 L N$, con cotas para cierto $C_2$ fijo
$$
 \begin{aligned}
         |\phi(g)|&\le C_2 e^{C_2\|g\|_\infty},\\
       |\phi(g)-\phi(g')|&\le C_2\min(1,\|g-g'\|_\infty)
           \big(e^{C_2\|g\|_\infty}+e^{C_2\|g'\|_\infty}\big).
 \end{aligned}
$$
Con $\epsilon_0$ suficientemente pequeño según $C_1,C_2$ y el compacto, existe $\gamma>0$ tal que
$$
    |\mathbb E\phi(\overline{K Z})-\mathbb E\phi(Z)|\le C b^\gamma .
 \tag{EstPotencia}
$$
Aquí (ColaLosa) se puede aplicar también para estimar la parte negativa del valor del perfil de salida en un sitio fijo. Para evitar pagar por el número de sitios en una norma uniforme verificamos la cota
$$
 \mathbb E\exp\left(p\max_{|k|\le C_1 L N}|X_k(Z)|\right)
                                         \le C_p e^{p L}.
$$
En efecto sobre el nivel $L$ se integra la cola de §1 unida sobre todos los sitios, con costo menor que toda potencia de $b$. Sirve igualmente para $E^s$ y los perfiles con deriva. Con §1 esto acota los segundos momentos de los tests arriba por $C e^{C L}$ con $C$ independiente de $\epsilon_0$ para $b$ suficientemente chico.

**Acoplar las entradas.** En la ventana ampliada a radio $(C_1+2)LN$, con $s=r+O(b)$, se pueden acoplar $Z$ y $E^s$ de modo que
$$
       \mathbb E\min(1,\|E^s-Z\|_\infty)\le C b^\omega
 \tag{EntradaVecina}
$$
con $\omega>0$ independiente de $\epsilon_0$. Para verlo sea $n=\lceil(C_1+2)LN\rceil$. Por (PerfilPotencia) en radio uno y dualidad de Kantoróvich para la métrica $\min(1,\|\cdot\|_\infty)$, se acoplan los perfiles a escala $n$ con error medio en esa métrica $\le C n^{-a}$. En efecto las funciones 1-Lipschitz para esta métrica, anuladas en el perfil cero, tienen módulo a lo sumo uno y son 1-Lipschitz para la norma usual. Se puede aplicar la dualidad sólo a los valores en la malla finita. Se multiplica por $b\sqrt n=O(\sqrt L)$ y se vuelve a la malla $x_i$ por escalamiento browniano. Cambiar el coeficiente de varianza de $\chi(s)$ a $\chi(r)$ con el mismo browniano cuesta $O(\sqrt L\, b^a)$ por (PerfilPotencia). Sirve por ejemplo $\omega=a/2$. Se extiende el acoplamiento fuera de la ventana por desintegración y se usan los mismos relojes independientes.

Con $s=r$, en el éxito simultáneo de localización los dos vectores de salida en la ventana original distan a lo sumo lo que distan las entradas en la ampliada, por contracción. Después del anclaje se pierde un factor dos. El fallo de la localización cuesta menos que toda potencia en la métrica truncada. Se usa (EntradaVecina) para ambos extremos de la losa y Cauchy–Schwarz con la cota anterior de segundos momentos. La diferencia de cada par de esperanzas es $\le C e^{C L} b^{\omega/2}$ a $b$ chico. La igualdad exacta en la entrada de equilibrio y la elección de $\epsilon_0$ dan (EstPotencia). Para una lista finita de constantes $C_1,C_2$ se toma una única elección.

## 3. La media con una deriva constante

Con $|u|\le U$ fijo, ponemos $\chi=\chi(r)$. Uniformemente,
$$
  \mathbb E X_0(Z+\chi u x)
          =\tfrac12\chi^2 v''(r)u^2+O(b^{\gamma_1})
                        \qquad(\gamma_1>0).
 \tag{MediaPotencia}
$$
En efecto para $s=r-\chi u b$, la entrada $E^s+\chi u x$ corresponde al equilibrio de pendiente $s$ centrado con $r$. La media exacta de su corriente en la losa es
$$
   b\{t[v(s)-v(r)]+(r-s)m\}
               =\tfrac12\chi^2 v''(r)u^2+O(b^{a_1}+b^2)
$$
por (CurvaturaPotencia). En el acoplamiento anterior se suma la misma deriva en las dos entradas y se compara $X_0$ usando localización, (EntradaVecina) y las segundas normas de §1. Para la diferencia $D$ de las corrientes basta $|D|\le\min(1,|D|)(1+|D|)$ y Cauchy–Schwarz. Esto da (MediaPotencia), también con una elección fija de $\epsilon_0$ arbitrariamente pequeña.
