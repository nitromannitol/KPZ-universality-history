# Colores, intercambios y correlaciones en los niveles de la cúspide

**Teorema bajo (CU).** Las unidades de discrepancia entre dos perfiles directos admiten colores obtenidos comparando los máximos de la cúspide en una familia ordenada de máscaras. En cada marca se separa una lista ordenada de colores en dos sublistas y se cuentan explícitamente los pares que se cruzan. La potencia $p$ de presión equivale a una cota de correlación de los colores binarios en intervalos de $O(\epsilon^{-2/(p-1)})$ niveles. Basta la versión en que se integra primero la máscara dado el par directo. Al extremo $p=3$ la escala de niveles es $1/\epsilon$. La estimación pedida en ese extremo queda abierta.

## 1. Comparar dos posiciones de cada nivel

Se usan la notación y (PalmCuspide) de [cúspide](cuspide.md) §§1–2. En particular $r<l<s$, $\delta=s-r$ y
$$
 D_j=h_j^r-h_j^s,\qquad
 X_n=\min\{j:D_j\ge n\},\qquad
 M^n=\max_j\{\min(h_j^r,h_j^s+n)+b_j^l\}.
$$
En un corte ordinario, las máscaras reflejadas $b^l$ se toman independientes de los dos perfiles directos. Cuando se usan varias máscaras a la vez, éstas se acoplan en orden. Las alturas tienen anclas enteras. Recordamos la ley de Palm por unidad presente con nivel distinguido $\alpha$,
$$
 \mathbb E_* F=\frac1\delta\,\mathbb E
               \sum_{D_{-1}<\alpha\le D_0} F(h^r,h^s,b^l,\alpha).
$$
Las variables se leen relativamente a $X_\alpha$ y el nivel $\alpha$ se renumera junto con los $D_j$ al cambiar las anclas. La ley es estacionaria por corrimientos del nivel y en tiempo. Esto se obtiene transportando cada unidad de su sitio inicial al sitio de la unidad correspondiente tras el corrimiento y la evolución, como en la nota citada.

Con $U,V$ de [objetivo](objetivo.md) §67 definimos
$$
 T_i=-V_i^{r,l}-U_i^{s,l}
     =\max_{j<i}(h_j^r+b_j^l)-\max_{j\ge i}(h_j^s+b_j^l),\qquad
 Y_n=\min\{i:T_i\ge n\}.
$$
$T$ es no decreciente en espacio y no creciente en tiempo. Tiene densidad media $\delta$ y en una marca de $i$ sólo $T_i$ cambia, en $-(A_i^{s,l}+C_i^{r,l})$. Además $T_i-D_i$ tiene distribución estacionaria con momentos de todo orden a separaciones fijas, por §67.2 de la referencia. Así $T_i$ tiende a los dos infinitos correspondientes al ir $i$ a los extremos, por las leyes para $D$ y Borel–Cantelli.

Para $D_{i-1}\le n\le D_i$, incluidos ambos extremos,
$$
              M^n=\max\{-V_i^{r,l},\,U_i^{s,l}+n\}.
$$
Por tanto
$$
 \boxed{\quad
     \theta_n^l=M^n-M^{n-1}
          =\mathbf1_{\{T_{X_n}<n\}}
          =\mathbf1_{\{X_n<Y_n\}} .
       \quad}
 \tag{DosPosiciones}
$$
En un mismo sitio $X_n=i$ los ceros preceden a los unos al aumentar $n$. En la ley de Palm
$$
                      \mathbb E_*\theta_\alpha^l=\frac{l-r}{s-r}.
 \tag{DensidadColor}
$$
En efecto la suma en el sitio cero es $M^{D_0}-M^{D_{-1}}$. Como $M^{D_i}-h_i^r-b_i^l$ es estacionario en $i$ e integrable, la media de esa diferencia es $l-r$. La integrabilidad resulta tomando los competidores a izquierda con pendiente $r$ y a derecha con pendiente $s$, como en §67.2 de la referencia.

Un modo equivalente de leer (DosPosiciones) consiste en recorrer las posiciones $i$ donde $T_i<n\le D_i$. En cada una de ellas **todos** los niveles enteros de $(T_i,D_i]$ tienen color uno. En el caso $D_i<n\le T_i$ análogamente todos los niveles de $(D_i,T_i]$ tienen color cero. El transporte de las parejas formadas por nivel y posición entre las dos trayectorias da
$$
     \delta\,\mathbb E_*(Y_\alpha-X_\alpha)^+
             =\mathbb E(D_0-T_0)^+,\qquad
     \delta\,\mathbb E_*(X_\alpha-Y_\alpha)^+
             =\mathbb E(T_0-D_0)^+ .
 \tag{SeparacionColor}
$$
Para la primera identidad, desde el sitio $X_n$ se envía uno a cada entero $X_n\le i<Y_n$. La media recibida en cero es $\mathbb E(D_0-T_0)^+$ y la enviada es el primer miembro. En la segunda se invierte el orden de los extremos conservando el sitio emisor.

## 2. Los intercambios

En una marca de la fila $i$ escribimos $A=A_i^{s,l}$ y $B=B_i^{*,r,l}$, con los datos mixtos de §67. Los valores de las ocupaciones antes y después se computan en la historia que incluye la marca. Usamos
$$
             d^\circ=h_i^r-h_{i-1}^s
$$
con las alturas directas anteriores. Si $AB=0$ no cambia la palabra de ocupaciones. En otro caso el único cambio es
$$
 \boxed{\qquad
    0^A1^B\ \longrightarrow\ 1^B0^A
     \quad\text{en } d^\circ-B<n\le d^\circ+A .
 \qquad}
 \tag{IntercambioColor}
$$
Antes de la marca todos esos niveles tienen posición $i$. Después, las $B$ posiciones inferiores siguen en $i$ y las $A$ superiores están en $i+1$.

**Prueba.** Si $AB=0$ se usa (AreaCuspide). Si $AB>0$, tenemos $\eta_i^r<0<\eta_i^s$, $D_i$ pasa a $d^\circ$ y $A\le\eta_i^s$, $B\le-\eta_i^r$. Con $L_-,H_-$ de §67 se cumple $L_--H_-=d^\circ+A-B$. Para $n=d^\circ-B+x$ con $0\le x\le A+B$, el máximo previo es $L_-+(x-A)^+$. Por la fórmula del cambio de (AreaCuspide) el nuevo vale $L_-+\min(B,x)$. En ambos extremos coinciden y fuera de ese intervalo el cambio se anula por la misma fórmula. Tomando diferencias se obtiene la palabra indicada.

### 2.1. Varios umbrales a la vez

Cuando $l$ aumenta, las diferencias entre máscaras son no decrecientes en el sitio, así que $T_i$ sólo puede bajar. Podemos construir simultáneamente las máscaras de un conjunto numerable denso $\mathcal L\subset(r,s)$ por los mismos relojes de [A]. Cada nivel tiene un color real
$$
              Z_n=\inf\big(\{l\in\mathcal L:\theta_n^l=1\}
                                  \cup\{s\}\big).
$$
Por (DensidadColor) su marginal de Palm es uniforme en $[r,s]$. Para cada umbral fijo, incluida cualquier ampliación numerable de $\mathcal L$, $\theta_n^l=\mathbf1_{\{Z_n\le l\}}$ casi seguramente. No se presume independencia entre posiciones. Para pasar esta afirmación a ambos lados de todas las marcas basta trabajar simultáneamente en tiempos racionales y usar la localidad temporal para cada nivel. En efecto $D$ y $T$ son monótonos en tiempo y el nivel de $D$ se mueve en un conjunto finito de sitios en cada intervalo acotado. Las ocupaciones para todos los umbrales sólo pueden cambiar en las marcas de ese conjunto por (AreaCuspide). La ausencia de átomos en un tiempo fijo pasa de Palm a todos los niveles por suma sobre los sitios.

Antes de la marca los colores del sitio $i$ están en orden no creciente. Después las dos sublistas, retenida y transferida, están cada una en orden no creciente. Su unión con multiplicidades es la lista inicial. Esto se ve en cada umbral por (IntercambioColor) y para los órdenes por (DosPosiciones), aun si en $i+1$ ya había niveles. Al separar las sublistas, el número de pares en que un color $>l_1$ pasa a la derecha de uno $\le l_2$, para $r<l_2\le l_1<s$, es exactamente
$$
                A_i^{s,l_1}B_i^{*,r,l_2}.
$$
En efecto, si el producto es positivo, $A$ es no creciente en $l$ y $B$ no decreciente, de modo que hay intercambio en ambos umbrales. Por (IntercambioColor) en $l_1$ salen $A_i^{s,l_1}$ colores altos y en $l_2$ quedan $B_i^{*,r,l_2}$ bajos. Las dos cantidades son exactas, pues el bloque mostrado termina a la derecha con ceros y comienza a la izquierda con unos, y ambas sublistas posteriores son ordenadas. Si hubiese un cruce de tal par, las palabras en ambos umbrales tendrían que cambiar, pues antes todo el sitio estaba ordenado y después se vería un uno a izquierda de un cero. Esto prueba también la necesidad del producto positivo.

En particular, por (DosRegistros), la medida media de cruces de parejas de colores distintos por fila y tiempo tiene densidad
$$
       \boxed{\quad
       (v'(x)-v'(y))\,\mathbf1_{\{r<y<x<s\}}\,dx\,dy .
       \quad}
 \tag{ParesColor}
$$
Se usan Mecke y los rectángulos separados que se obtienen tomando diferencias de los umbrales. Éstos determinan la medida en el triángulo abierto. La diagonal se excluye de antemano y no se distingue un orden entre copias de igual color. Los cruces de un umbral dado por enlace de niveles y tiempo tienen tasa media $d_l$ de (MediaArea), contando las unidades de flujo. En efecto cada cambio transporta $AB$ unidades sumadas sobre enlaces y se divide por la intensidad $\delta$ de niveles, por transporte como en (PalmCuspide). Estas tasas de medias no describen tasas condicionales de una cadena de Markov sobre las palabras.


## 3. Correlaciones y espera hasta el otro color

En adelante
$$
   l-r=s-l=\epsilon,\qquad
   \widehat\theta_n=\mathbb E_a\theta_n^l
                    =V^n-V^{n-1}
$$
con $V^n$ de [cúspide](cuspide.md) §3. Se integra en una máscara ordinaria a perfiles directos fijos. Para $F=\theta^l$ o $F=\widehat\theta$ escribimos
$$
  C_m(F)=\frac1m\sum_{j=1}^m F_{\alpha+j},
  \qquad \tau(F)=\inf\{j\ge1:F_{\alpha+j}>1/8\}.
$$
Para los colores binarios $\tau$ es la espera del primer uno. Para $2<p\le3$ fijamos
$$
      \nu=\frac2{p+1},\qquad
      \lambda=\frac{\nu}{1-\nu}=\frac2{p-1},\qquad
      H_0=\epsilon^{-\lambda}.
$$

**Criterios equivalentes a la potencia $p$.** Cada uno de los dos límites siguientes por separado, con cualquiera de las dos elecciones de $F$, equivale a dicha potencia, siempre con uniformidad local en $l$.
$$
 \boxed{\begin{aligned}
 &\lim_{b\to\infty}\limsup_{\epsilon\downarrow0}
   \sup_{l\in K}\mathbb P_*(\tau(F)> b H_0)=0,\\
 &\lim_{b\to\infty}\limsup_{\epsilon\downarrow0}
   \sup_{l\in K}\operatorname{Var}_*
                 C_{\lceil b H_0\rceil}(F)=0 .
 \end{aligned}}
 \tag{CriterioColor}
$$
Aquí $K$ recorre compactos interiores. Por (DensidadColor) el centro en la varianza es $1/2$. Si $c_j(F)=\operatorname{Cov}_*(F_\alpha,F_{\alpha+j})$, la varianza es
$$
       \frac{m c_0(F)+2\sum_{j=1}^{m-1}(m-j)c_j(F)}{m^2}.
$$
En $F=\widehat\theta$ cada covarianza es la de los colores binarios en **dos máscaras independientes** dadas las alturas directas comunes, con el mismo nivel marcado y su traslado. En $F=\theta^l$ se usa una sola máscara. En particular para el segundo límite en la versión promediada se pide controlar la varianza de $W_m/m$ de (EnergiaCuspide), cambiando solamente el origen de los índices si se usa $U_\alpha$ en lugar de $\theta_{\alpha+1}$.

### 3.1. Necesidad y momentos

Bajo la potencia $p$, para todo $m\ge H_0$ entero y $q\ge1$ fijo probaremos
$$
   \boxed{\quad
     \|C_m(F)-1/2\|_{q,*}
          \le C_{q,K}(H_0/m)^{1-\nu}.
             \quad}
 \tag{PromedioColor}
$$
Por Jensen basta $F=\theta^l$. El control de $\tau$ en cualquier momento de orden fijo sigue de la implicación $\tau>m\Rightarrow C_m\le1/8$ y la elección de $q$ suficientemente grande.

Tomamos $N=\lceil m/\delta\rceil$, $\delta=2\epsilon$, y trabajamos primero en la ley ordinaria. En $[0,2N]$, por [F] (EspP) y encadenamiento diádico, las desviaciones máximas respecto de sus rectas de los dos perfiles y la máscara cuestan $O_{q,K}(N^\nu)$ en norma $q$ para todo $q$ fijo. Para $b$ se incluyen el vecino y la diferencia del ancla con $a_0$. El encadenamiento suma en la profundidad $j$ el costo máximo sobre $2^j$ segmentos, usando una norma $q'>\max(q,1/\nu)$ que da el factor sumable $2^{-j(\nu-1/q')}$.

Además
$$
      \left\|\max_{0\le i\le2N}(M^{D_i}-h_i^r-b_i^l)\right\|_q
                      \le C_{q,K} N^\nu .
$$
En efecto, se toma $h_j^r$ para $j\le i$ y $h_j^s+D_i$ para $j\ge i$. Cada puntaje relativo tiene deriva $-\epsilon |j-i|$. En el intervalo indicado basta el control de oscilación. Para $j<0$ o $j>2N$ se toma el borde correspondiente y se suma un máximo de semieje de deriva $-\epsilon$, cuya norma es $O_{q,K}(\epsilon^{-\lambda})$ por la suma de coronas de [cola independiente](cola_independiente.md) §2, también válida a izquierda. En particular la misma prueba da esa norma para $M^{D_0}-h_0^r-b_0^l$. Se usa $N^\nu\ge cH_0$.

Así, simultáneamente para $0\le i\le 2N$, tanto $D_i-D_0-\delta i$ como $M^{D_i}-M^{D_0}-\epsilon i$ tienen máximo en módulo de norma $O_{q,K}(N^\nu)$. Por ser $M^n$ uno-Lipschitz en $n$,
$$
   G=\max_{D_0\le n\le D_N+m}
        \big|M^n-M^{D_0}-(n-D_0)/2\big|
   \quad\text{satisface}\quad
   \|G\|_q\le C_{q,K}N^\nu .
$$
Basta aproximar $n-D_0$ por $\delta i$ en $0\le i\le 2N$, con error a lo sumo $\delta+|D_N-D_0-\delta N|$, y de ahí pasar a $D_i$.

Para trasladar a Palm se promedia la fórmula de Palm sobre los sitios $1,\ldots,N$. Sumando primero en las unidades de esos sitios resulta
$$
    \mathbb E_* |C_m-1/2|^q
      \le\frac{1}{\delta N}
                \mathbb E\left[(D_N-D_0)(2G/m)^q\right].
$$
Como $N^\nu\le C m(H_0/m)^{1-\nu}\le C m$, se tiene $\|D_N-D_0\|_2\le C m$. Cauchy–Schwarz y la cota para $G$ en norma $2q$ prueban (PromedioColor). Así no se paga en la cota de oscilación la densidad $L_0/\delta$ de un solo sitio.


## 4. La caída de los promedios en un fallo de potencia

Para la suficiencia trabajamos en el récord de [I] §7 y [objetivo](objetivo.md) §§58 y 60. Llamamos $\rho$ a la pendiente central del récord y $t,H,R=\sqrt{tH},d=H/R$ a sus escalas. En particular $H/R^\nu\to\infty$. Se conservan las constantes $\tau,z,\pi,D$ de (PremioEnBanda). El símbolo $\tau$ sin argumento designa aquí la constante del puente. Fijamos $L$ entero grande y ponemos
$$
  A=L^{5/4},\qquad y=\lceil3AR\rceil,\qquad
  \epsilon=L^{-1/3}d,\qquad
  l=\rho,\quad r=\rho-\epsilon,\quad s=\rho+\epsilon,\qquad
  \delta_*=z/32 .
$$
Siempre se avanza en el récord con $L$ fijo. En particular
$$
            H/H_0=H\epsilon^\lambda
                =L^{-\lambda/3}(H/R^\nu)^{1+\lambda}\to\infty .
 \tag{EscalaColor}
$$

### 4.1. Elevar el directo a izquierda sin elevar el otro a derecha

Afirmamos que con probabilidad al menos $\pi^L/2$ en el acoplamiento directo ordinario se cumplen
$$
 \begin{aligned}
    & h_{-j}^r-h_0^r-rj\ge (z/3)LH
                                 &&\text{para algún }j\in\{y,y+1\},\\
    & h_j^s-h_0^s+sj\le 3\delta_*LH+\epsilon j/8
                                 &&\text{para todo }j\ge0 .
 \end{aligned}
 \tag{BandaColor}
$$
Damos los detalles del refuerzo de (MascaraLejana) que se usa. Para generar los dos perfiles directos en ley escribimos $h_j^u=a_{-j}^u(0)$, $u=r,s$, con dos reflejados acoplados en los mismos relojes de la losa $[0,V]$, $V=L\tau t$, y entradas ordinarias acopladas e independientes de la losa en $V$. Basta reflejar los índices y el tiempo en la construcción ordinaria de [A]. Escribimos $b_i^u=\max(a_i^u,a_{i+1}^u)$ en esta construcción, sin utilizar todavía la máscara de pendiente $l$ de (DosPosiciones). Sean
$$
  q_u=\lfloor c_u V\rfloor,\qquad
  \mathcal A_u=a_{q_u}^u(V)-u q_u+Vv(u),
  \qquad c_u=v'(u).
$$
Se fuerza el evento $E$ de §60.3 de la referencia desde $y$, con probabilidad $\ge\pi^L$. Es creciente en los relojes y usa sólo marcas a derecha estricta de $2AR+c_\rho w$ en tiempo $w$. Dado $E$, salvo probabilidad que tiende a cero al crecer $L$ después del límite en el récord, se cumplen
$$
 b_y^r(0)-\mathcal A_r-r y\ge(z/2)LH,\qquad
 b_0^r(0)-\mathcal A_r\le2\delta_*LH .
$$
Son precisamente la cota inferior y la estimación de los caminos cercanos de §§60.3–4 para pendiente $r$. Las pruebas allí dan los errores condicionales que se usan aquí. Como $a_0^r\le b_0^r$ y $b_y^r$ usa uno de dos sitios, obtenemos la primera línea de (BandaColor), pagando a lo sumo $|r|$ por el vecino.

También $a_0^s(0)-\mathcal A_s\ge-\delta_*LH$ salvo un error condicional que tiende a cero. En efecto sin condicionar el costo en segunda norma es $O(B_V+1)=O(L^{1/2}H)$ por (CarBi). El evento de cota inferior para cada entrada terminal fija es creciente en las marcas, así que su probabilidad no disminuye al condicionar en $E$ por asociación de Poisson, y la entrada sigue independiente de $E$.

Resta probar que, con la misma clase de error condicional,
$$
  b_i^s(0)-\mathcal A_s-si
           \le2\delta_*LH+\epsilon |i|/8
                  \qquad\text{para todo }i\le0.
 \tag{ExteriorColor}
$$
Para los caminos que permanecen estrictamente a izquierda de la recta $2AR+c_\rho w$ se restringe el máximo de (TranspuestaLibre) a esos caminos. Es independiente de $E$. Sin esa restricción y sin condicionar vale la cota con alta probabilidad por (CarBi) en cero y la suma de coronas de (EntradaLejana) en el semieje izquierdo. En esa suma, para radio $m'R$, $m'\ge1$, la norma dos de la oscilación máxima es $\le C(m')^{2/3}H$ por (EspBi) y (EscBi). Al comparar con $(cL+c'L^{-1/3}m')H$ la razón es $O(L^{-1/9})$ en su máximo y decrece geométricamente en ambas direcciones desde $m'\asymp L^{4/3}$. El intervalo hasta $R$ se estima con $m'=1$. Se aplica también a la entrada terminal para obtener (EntradaLejana) en $s$, con centro $q_s$, que es independiente de $E$.

Para un camino que cruza la recta, en esa entrada buena rige (DosRectasFuturas) con $\sigma=s\pm\epsilon/32$. Si termina en $q$, su contribución a $b_i^s(0)-\mathcal A_s-si$ está acotada por el máximo en estas dos pendientes de
$$
     H_{\rm cam}+\sigma(q-i)-Vv(\sigma)
       +\delta_*LH+\epsilon |i|/32+C(V\epsilon^2+\epsilon).
$$
En el cruce se usa un tiempo racional $w$ o un extremo y una posición $k$ a distancia $\le3$ de $2AR+c_\rho w$. Entonces $k-i-c_\sigma w\ge AR+|i|$ para $L$ grande y el récord avanzado, pues $V\epsilon=O(L^{2/3}R)$. Al aumentar la pendiente del prefijo a $\sigma'=\sigma+a_* A R/V$ con $a_*>0$ pequeño fijo, la penalización es $\ge c_*L^{3/2}H$ por (CU), como en (PrecioCruce). El sufijo se deja a pendiente $\sigma$. En consecuencia, si se supera la cota de (ExteriorColor), algún máximo libre centrado de prefijo o sufijo supera
$$
                     c_1 L^{3/2}H+c_2\epsilon |i|
$$
con $c_1,c_2>0$ fijos. Aquí $V\epsilon^2=O(L^{1/3}H)$.

Para el prefijo usamos las ventanas de tamaño $\lceil R\rceil$ en $i\le0$ y el primer exceso hacia adelante, prolongando hasta $2V$ por un puente característico en $\sigma'$. El costo $\le C B_{2V}$ con probabilidad condicional $\ge1/2$ se absorbe en el primer término del umbral. Por (LibreExponencial), al sumar ventanas el costo es
$$
           C(1+L^{1/3})\exp(C_1 L-c_3 L^{3/2})=o_L(\pi^L).
$$
Se usó que $\epsilon R/H=L^{-1/3}$. Para el sufijo basta el primer término del umbral, sin unión en $i$, pues $k$ está determinado a distancia tres por la recta. Se para hacia atrás y se antepone el puente desde el entero más cercano a $2AR-c_\rho V$ en $-V$. La desviación respecto de $c_\sigma$ es $O(1+\epsilon V)=O(R_V)$ y se usa (PuBi) como en §60.4. El costo es $C\exp(C_1 L-c_3 L^{3/2})$. En ambas paradas se comienza en listas finitas de tiempos, con las prolongaciones en marcas independientes, y se agotan los racionales. Los costos se han estimado antes de condicionar en $E$. Esto prueba (ExteriorColor). Combinando los controles para $r$ y $s$ con el mismo evento $E$ queda (BandaColor).

### 4.2. Un intervalo de ceros en la predicción y en la realización

Anclamos $h_0^s=h_0^r=0$ y usamos ahora la máscara ordinaria $b=b^l$ independiente. Aumentando $L$ y luego avanzando en el récord, el siguiente evento de la máscara tiene probabilidad al menos $15/16$,
$$
   b_{-j}-b_0+l j\ge-\delta_*LH\quad(j=y,y+1),
    \qquad
   b_i-b_0-l i\le \delta_*LH+\epsilon i/8\quad(i\ge0).
$$
Para las primeras dos pruebas se usa (EspBi) con norma dos $\le C A^{2/3}H=o_L(LH)$, y para las demás la misma suma de coronas que en (ExteriorColor).

En ese evento y (BandaColor) se tiene, con $k=\lfloor\delta_* LH\rfloor$,
$$
               \theta_n^l=0\qquad (1\le n\le k).
$$
En efecto para $0\le n\le k$ todos los sitios $i\le0$ usan $h_i^r$ en el mínimo, pues $D_i\le D_0=0$. El candidato de la primera línea de (BandaColor), descontado $b_0$, vale al menos
$$
                  (z/3-\delta_*)LH-\epsilon(y+1)
                          \ge 7\delta_*LH ,
$$
ya que $\epsilon y=O(L^{11/12}H)$. Para $i\ge0$ basta usar la cota superior $h_i^s+n$ en el mínimo. Restado $b_0$, el puntaje es $\le 5\delta_*LH-3\epsilon i/4$. Por tanto $M^n$ tiene el mismo valor en todo ese intervalo de niveles. El dato **directo** de (BandaColor) basta por sí solo para
$$
                \max_{1\le n\le k}\widehat\theta_n\le1/16 .
 \tag{PronosticoColor}
$$

Para asegurar que una parte positiva de estos niveles se vea en Palm, fijamos después de $L$ un número $B$ grande y $N=\lceil BR\rceil$. Por (EspBi),
$$
      \|D_N-\delta N\|_2\le C B^{2/3}H,\qquad
                 \delta N\ge2B L^{-1/3}H.
$$
Así $\mathbb P(D_N<k)<\pi^L/4$ para $B$ suficientemente grande. En la intersección de (BandaColor) con $D_N\ge k$, los niveles $1,\ldots,k$ están en los sitios $1,\ldots,N$. Para cada nivel inicial $1,\ldots,\lfloor k/2\rfloor$ la espera en la predicción supera $\lfloor k/2\rfloor$ por (PronosticoColor). Lo mismo ocurre en la realización en el evento de la máscara. Promediando la fórmula de Palm sobre esos $N$ sitios resulta para ambas elecciones de $F$ y todo $1\le m\le\lfloor k/2\rfloor$
$$
    \mathbb P_*\!\left(\max_{1\le j\le m} F_{\alpha+j}\le1/16\right)
       \ \ge\ \frac{\lfloor k/2\rfloor}{\delta N}
                    \frac{\pi^L}4\frac{15}{16}
       \ \ge\ c_{L,B}>0 .
 \tag{BloqueColor}
$$
Los factores $L,B$ ya están fijados independientemente del índice del récord. Por (EscalaColor) se admite $m=\lceil b H_0\rceil$ para cualquier $b$ fijo al avanzar en la sucesión. Esto contradice cualquiera de los límites de (CriterioColor), pues la varianza en la segunda línea es al menos $(1/2-1/16)^2c_{L,B}$. La prueba termina también para $p=3$. La equivalencia de esa potencia con (Objetivo) es la de [I] (Vacio) y [objetivo](objetivo.md) §54.1.

**Alcance de los balances.** En un fallo, (BloqueColor) y (EnergiaCuspide) muestran simultáneamente una varianza $\ge c_*>0$ para $C_m(\widehat\theta)$ y un costo de inserción
$$
       \mathbb E_*\sum_i(\partial_i C_m(\widehat\theta))^2
                      \le 2d_l/m
                 \qquad(1\le m\le\lfloor k/2\rfloor).
$$
Aquí se mantiene el nivel inicial al aplicar la marca, como en la nota de la cúspide. En particular la escala de niveles $m\asymp H$ en el récord corresponde a un costo $O(1/t)$. La tasa media de cruces, aun conocida para todos los pares de umbrales, no ha dado una cota superior de la varianza en función de ese costo.

