# Escala difusiva por encima de la ventana característica

## 1. Construcción simultánea

Para $I=(\rho_-,\rho_+]$, $\delta>0$ y la ley sesgada por unidad $\Pi_I$, en las convenciones de [seguir](seguir.md) se tienen los siguientes dos brownianos, leídos en tiempo físico,
$$
     G_\pm(t)=\sqrt{\chi_\pm}\, B_\pm(d_\pm t),\qquad
     G(t)=\left(G_+(t)-G_-(t),\frac{G_+(t)+G_-(t)}2\right),
$$
donde $B_+,B_-$ son estándar independientes. Existe un acoplamiento de toda la trayectoria y estos brownianos tal que, simultáneamente para $T\ge1$, $R=\delta^3 T\ge1$ y $p\ge1$,
$$
    \boxed{\displaystyle
       \left\|\sup_{0\le t\le T}\big|(V(t),Y(t))-G(t)\big|\right\|_p
                \le C_p\sqrt{\delta T}\,R^{-\gamma_p},\qquad\gamma_p>0.}
 \tag{ChoqueFuerte}
$$
Usamos la norma máxima. Las constantes y exponentes son locales uniformes y el acoplamiento puede depender de $I$ pero se mantiene a todos los tamaños. El teorema sólo pide que ambos extremos estén en el intervalo compacto interior bajo (CU).

En particular el coeficiente de varianza por tiempo de la posición de la segunda clase a $\delta$ fija es
$$
         \lim_{T\to\infty}\frac{\operatorname{Var} X(T)}T
                    =\frac{\chi_+(c_+-b)+\chi_-(b-c_-)}{\delta^2}.
 \tag{Difusion}
$$
Para el par $(V,Y)$ la matriz por tiempo tiene diagonal $a_++a_-,(a_++a_-)/4$ y entrada no diagonal $(a_+-a_-)/2$ con $a_\pm=\chi_\pm d_\pm$. Es definida positiva. Al dividir por $\delta T$ las covarianzas del par a tiempo $T$ se aproximan por esa matriz por tiempo dividida por $\delta$, con error $O(R^{-\gamma_2})$.

## 2. De un tiempo a todos los tiempos

Usamos [acoplar](acoplar.md) con los relojes futuros frescos. Para $t\ge1$, $\delta^3 t\ge1$, en los dos puntos deterministas $-d_+t,d_-t$ se aplica (RamasChoque) en radio $\max(1,C\delta t)$ con $C$ suficientemente grande. Con (AlturaChoque) y (OrigenesChoque) se obtiene
$$
       \|(V(t),Y(t))-G(t)\|_p
           \le C_p\sqrt{\delta t}(\delta^3 t)^{-\alpha_p},
                          \qquad \alpha_p=\min(a_p,1/6),
$$
donde $a_p$ es el exponente de (RamasChoque). En efecto $t^{1/3}=\sqrt{\delta t}(\delta^3 t)^{-1/6}$ absorbe además el precio de la masa en los dos sitios de la etiqueta. Para $1\le t\le T$, $\delta^3t\le1$ basta (IncrementoChoque) de [precio corto](corto.md) y el momento gaussiano, que dan $C_p t^{1/3}$. Concluimos que en cualquier sitio temporal fijo de $[1,T]$ el error es $\le C_p\sqrt{\delta T}R^{-\alpha_p}$ en norma $p$.

Interpolamos $(V,Y)$ linealmente desde los tiempos enteros, llamando al resultado $J$. Para el sobrante se usa (MomentoCorto) sobre intervalos físicos unitarios por estacionariedad de incrementos. Para cada $q\ge p$,
$$
        \left\|\sup_{0\le t\le T}|(V(t),Y(t))-J(t)|\right\|_p
                \le C_q T^{1/q}.
$$
Para $q\ge12$ es $\le C_q\sqrt{\delta T}\,R^{-1/6}$ pues el producto sin la constante es $T^{1/3}$. La misma cota de cambio a tiempo fijo y el control a duración uno incluyen $[0,1]$ y el último tramo fraccionario. Para $0\le s,t\le1$,
$$
   \|J(Tt)-J(Ts)\|_q+\|G(Tt)-G(Ts)\|_q
                                 \le C_q\sqrt{\delta T}|t-s|^{1/3}.
$$
Se aplica (IncrementoChoque) entre nodos y $T^{1/3}\le\sqrt{\delta T}$, más interpolación dentro de una celda unitariamente en tiempo físico y descomposición en hasta tres partes para el caso general. En el browniano basta $d_\pm\le C\delta$.

Por encadenamiento diádico el costo en norma $p$ de cada módulo uniforme a distancia $u$ en la escala $[0,1]$ es $\le C_q\sqrt{\delta T}\,u^{1/4}$, eligiendo $q>\max(12,p)$. Se suman desde el nivel de paso comparable a $u$ los máximos de incrementos entre nodos consecutivos de cada nivel de paso $2^{-j}$, que cuestan $C_q\sqrt{\delta T}2^{j(1/q-1/3)}$. Tomamos $\lceil R^{\alpha_p/2}\rceil$ intervalos uniformes en $[0,1]$. La mayor diferencia en los nodos cuesta $\le C_p\sqrt{\delta T}R^{-\alpha_p+\alpha_p/(2p)}$, por la cota puntual y suma de los momentos. Los dos módulos y el sobrante prueban (ChoqueFuerte) con $\gamma_p=\alpha_p/8$. La matriz y (Difusion) se deducen por momentos conjuntos de orden dos y linealidad de $G$.

## 3. Uniformidad en el tamaño y en la separación

Existe $\gamma>0$ tal que en esa misma construcción para $U\ge1$, $\delta^3 U\ge1$,
$$
   \mathbb P\left\{\exists T\ge U:
        \sup_{0\le t\le T}|(V(t),Y(t))-G(t)|
                   > \sqrt{\delta T}\,(\delta^3 T)^{-\gamma}\right\}
                       \le C(\delta^3 U)^{-\gamma}.
$$
Se usa (ChoqueFuerte) para $p=1$ y los tamaños $2^jU$, sumando Markov con $\gamma=\gamma_1/2$. Para $\delta$ fija se obtiene un ahorro de potencia casi seguro en todos los tamaños grandes.

Si $\delta\to0$, $\bar\rho\to\rho$ interior, $R\to\infty$, entonces en la escala $[0,1]$
$$
 \left(
     \frac{X(Tt)-bTt}{\sqrt{T/\delta}},
     \frac{Y(Tt)}{\sqrt{\delta T}}
 \right)_{0\le t\le1}
    \ \Longrightarrow\
 \sqrt{\chi(\rho)v''(\rho)}
     \left(W_1(t),W_2(t)/2\right)_{0\le t\le1}
 \tag{ChoqueDebil}
$$
para brownianos estándar independientes. Se entiende con interpolación continua o aproximación en norma uniforme de las trayectorias crudas. En efecto $d_\pm/\delta\to v''(\rho)/2$ por continuidad de $v''$ y el cálculo de la secante, y $\chi_\pm\to\chi(\rho)$. Las dos componentes gaussianas normalizadas se obtienen como combinaciones de dos brownianos estándar en $[0,1]$ con coeficientes convergentes. (ChoqueFuerte) da el paso al proceso discreto sin pérdida logarítmica por la separación. Para estas escalas se usa la velocidad secante exacta y la media de las dos corrientes en $Y$. La sustitución por los primeros términos de un desarrollo de Taylor puede introducir un sesgo mayor que las fluctuaciones.
