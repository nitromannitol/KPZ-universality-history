# Predicción de un sitio y series de covarianzas de los gradientes

Bajo (CU), $T_j=\eta_j-\rho$ e $Y(I)=\sum_{j\in I}T_j$ en el equilibrio ordinario $\mu_\rho$ a tiempo fijo, con $\rho$ en un compacto interior $K$. Para $A>1$ y $R$ entero grande se miran los dos tramos $[-AR,-R]$, $[R,AR]$. En cada uno se observan todas las sumas sobre intervalos enteros contenidos en el tramo, divididas por $\sqrt R$. Denotamos por $U$ la lista resultante, con distancia uniforme sobre las coordenadas. Sea $F$ de constante Lipschitz a lo sumo uno, con $F(0)=0$. Las cotas incluyen funciones reales o complejas y se permiten tests distintos en cada tamaño. Entonces
$$
 \boxed{\displaystyle
 \sup_F\left|\mathbb E_{\mu_\rho}\,T_0 F(U)\right|
        \le C_{K,A,p} R^{-1/2}(\log R)^{-p}\qquad(p>0).}
 \tag{Sitio}
$$
En particular se cumple (T) de [la consigna](../../GOAL_OSBD_2.md) para cualquier número fijo de intervalos y frecuencias acotadas, restando uno a la exponencial y ajustando la constante de Lipschitz. La prueba usa (IBcuantitativo) de [tasa](tasa.md). Esta consecuencia no se emplea en la identificación browniana.

## 1. El orden sin ahorro

Se usa [G, §§12.1–12.2](../../notas/G/OSBD_RepQ_mejora_polinomica.md), (Mix), en un solo sitio,
$$
 \left\|\mathbb E[T_j\mid(\eta_i)_{|i-j|\ge R/2}]\right\|_1
                      \le C_K R^{-1/2}.
 \tag{Exterior}
$$
Recordamos la verificación de la tasa. Por (CU) y (PresionFinal) se tienen (Q) y (PotE) a potencia tres. Las escalas de [G] son $B_s=s^{1/3},R_s=s^{2/3}$, $s\ge1$. (DisM) da norma dos $O_K(B_s)$ del total de diferencias absolutas en una ventana de longitud $\lfloor R_s\rfloor$ después de usar los mismos relojes desde dos equilibrios de ley $\mu_\rho$ con acoplamiento arbitrario independiente del futuro. (TubM) tiene error $O_{K,q}(D^{-q})$ para radio $D R_s$ a un extremo fijo. En (DisM) se comparan las dos entradas con rectas inclinadas en $\rho\pm C k s^{-1/3}$ hasta $k$ del orden de $s^{1/3}$ con coeficiente pequeño. Los perfiles de entrada centrados $h_i+\rho i$ tienen oscilación en radio $kR_s$ de orden $\sqrt k B_s$ en cada norma fija por (EspP). La separación de los orígenes de las rectas por las cotas cuadráticas y la comparación por cruce dan el intervalo de gradientes común. Su ancho agregado cuesta $O_K((1+k)^2B_s)$ en cada norma fija por telescopía en las dos alturas extremas. Los fallos se suman en el primer éxito diádico usando el decaimiento de todo orden de [G] (OriM) y la cota para los máximos lineales. En (TubM) se aplican esas cotas a extremos en una malla en cada celda diádica, usando la ley estacionaria en su borde inicial y que el antepasado extremo es monótono en el destino.

Para un test de módulo $\le1$ del exterior, se cambia el sitio a una entrada independiente de ley $\mu_\rho$ en tiempo $-s$ y se mantienen los relojes posteriores. A horizonte máximo, el mayor $s$ diádico con $R_s\le R/64$, este cambio cuesta $O_K(B_s/R_s)$ por (DisM) y promediar en traslaciones comunes de longitud $\lfloor R_s\rfloor$. Para comparar los horizontes $s,s/2$ se dejan los relojes del tubo $\{|y-j+cu|\le R/4,\ 0\le u\le s\}$ para el sitio, con $u$ medido hacia atrás desde el tiempo final, y se sustituyen los de fuera. Para el exterior se hace lo complementario con nuevas copias independientes. Se usan los mismos relojes modificados para los dos arranques interiores en la losa común. La diferencia de esperanzas contra el exterior modificado es cero por independencia. Para todas las traslaciones indicadas se conservan los valores salvo un fallo de probabilidad $O_{K,q}((R_s/R)^{2q})$ por (TubM) en los extremos de las ventanas antes y después del cambio y la planaridad en cada lado. En el fallo, el costo agregado de la diferencia entre los dos horizontes tiene segunda norma $O_K(B_s)$ por (DisM) en la losa común de duración $s/2$, tanto antes como después. Por Cauchy–Schwarz el costo medio es $O_{K,q}((B_s/R_s)(R_s/R)^q)$. A horizonte uno se compara con un sitio independiente a tiempo cero por el mismo cálculo de cono y momentos locales. Sumar con $q=2$ da (Exterior). Ningún ahorro sobre $R^{-1/2}$ se usa en este paso.

## 2. Trasladar el test

Escribimos $L=\log R$, $m=\lfloor R L^{-a}\rfloor$ con $a>2p+2$ fijo, y $U_j$ para la misma lista con todos los intervalos trasladados $j$ sitios a la derecha. Por estacionariedad,
$$
 \mathbb E T_0 F(U)=\frac1m\mathbb E[Y((0,m])F(U)]
       +\frac1m\sum_{j=1}^m\mathbb E[T_j(F(U_j)-F(U))].
 \tag{Trasladar}
$$
Para el segundo término, todas las variables de la diferencia de tests son exteriores a radio $R/2$ respecto de $j$. Por (BE) y unión, salvo probabilidad $O(R^{-8})$, todas las sumas centradas de los bloques de longitud $\le m$ en $[-(A+1)R,(A+1)R]$ tienen módulo $\le C_{K,A,a}\sqrt{m L}$. En efecto hay $O_A(R^2)$ bloques y $m\gg L$. Cada diferencia de intervalos se escribe con dos bloques de borde de longitud a lo sumo $m$. Por tanto $\|U_j-U\|_\infty\le C\sqrt{mL/R}$ en el éxito. Truncamos la **diferencia del test** en ese umbral, de modo que la parte truncada siga siendo exterior. (Exterior) da entonces un costo por sumando $\le C R^{-1/2}\sqrt{mL/R}$. La parte descartada cuesta $O(R^{-4})$ por Hölder y las normas cuartas uniformes de $T_j$ y de los supremos de las listas. No se ha condicionado la cota (Exterior) en el éxito de la prueba de todos los bloques.

En el primer término se mira el producto de $Y((0,m])/\sqrt R$ y $F(U)$. Son funciones del perfil $B_R$ en $[-A-1,A+1]$ con constantes de Lipschitz a lo sumo dos para la norma uniforme, pues las listas usan incrementos con signo menos. Se truncan los dos factores en módulo a $L$ por proyección al disco cerrado y se usa (IBcuantitativo). El producto truncado tiene norma de test acotada Lipschitz $O(L^2)$. El costo de quitar los truncamientos es $O_{K,A,q}(L^{-q})$ para todo $q>0$ por los momentos de orden arbitrario de los supremos. Para el browniano el producto sin truncar tiene esperanza cero, por independencia de los incrementos en los dos tramos exteriores respecto de $[0,m/R]$. Resulta para todo $q>0$
$$
       \frac1m|\mathbb E Y((0,m]) F(U)|
                 \le C_{K,A,q}\frac{\sqrt R}{m}L^{-q}.
$$
Se elige $q>a+p$. Ambas contribuciones en (Trasladar) dan (Sitio).

## 3. Suma bilateral

Sean $f_0=1+\eta_0^+$ y $b_j=\operatorname{Cov}(\eta_0,\eta_j)$. En (Sitio) con $A=2$ podemos tomar por test una coordenada de la lista. Por ello para todo intervalo entero $J\subset[R,2R]$,
$$
              \left|\sum_{j\in J} b_j\right|
                       \le C_{K,p}(\log R)^{-p}.
$$
Se aplica con exponente $p+2$ y se suma sobre $R,2R,\ldots$, con el último bloque parcial si corresponde. Así ambas series laterales convergen por separado, con colas $O_{K,p}((\log R)^{-p})$, pues $b_j=b_{-j}$. En particular
$$
 \boxed{\displaystyle
 \sum_{j\in\mathbb Z}\operatorname{Cov}_{\mu_\rho}(\eta_0,\eta_j)
   = \chi(\rho)=\frac1{v'(\rho)}
           \sum_{j\in\mathbb Z}\operatorname{Cov}_{\mu_\rho}(f_0,\eta_j).}
 \tag{Series}
$$
En efecto $V_n/n$ es la media de Cesàro de las sumas simétricas con radios de cero a $n-1$. Se usan (VarLim) y (SumaMixta) de [browniano](browniano.md). No se afirma convergencia absoluta en $j$ ni el ahorro de (Sitio) para funciones arbitrarias de todo el exterior.
