# Control de Bernstein después de duplicación y antes de curvatura

**Dictamen favorable a (B1)–(B13)** de la adenda de [137.md](137.md) §§B.1–B.6, SHA-256 **b9e4af7d746bb85ea1f40be36c54bba50743225bc5d580cb75fe0b394255445a**. 15 de diciembre de 2026, 06:45 -0300, Santiago. Verifiqué la prueba de esta adenda por separado, sin tomar como hipótesis el resultado de [137] ni el resto del dictamen. No encontré fallos matemáticos. En la adenda final de este control pruebo que se puede prescindir incluso de (13.1) a orden variable.

Es una revisión interna de un argumento nuevo de otro investigador y del coordinador. Había revisado la inducción en edad de [129 v1](../avances/129_bernstein.md) y participé en la comparación que dio lugar al capítulo 14. El control por cinco rectas en una losa y el cierre de momentos exponenciales de las rectas antes de conocer curvatura no son propuestas mías.

## 1. Hipótesis y escala

Modelo clásico bilateral en toda la recta, adhesión lateral con relojes de Poisson ordinarios unitarios, incluyendo los mismos relojes en los retornos. En (B1) el sitio de referencia, la edad y el precio son deterministas. La ley es la de toda la historia de la recta o la del equilibrio minimizante. La conclusión es uniforme sobre dichos parámetros en cada compacto interior de precios. No es una cota condicional dado el pasado ni una estimación del máximo en tiempo. El centro $+qi$ corresponde a la entrada $-qi$ y es también el centrado por la media en ambas leyes.

Usé los capítulos de la reconstrucción del 15 de diciembre, con las siguientes huellas abreviadas.

* [01 §§1 y 3](../prueba_kpz/capitulos/01_relojes.md), **b51f213a0d4a**, para (1.2)–(1.4), intervalos accesibles y lecturas afines.
* [03 §3](../prueba_kpz/capitulos/03_equilibrio.md), **3c3828d219f3**, para (3.3).
* [13 §1](../prueba_kpz/capitulos/13_raiz.md), **b38eb503128c**, para (13.1).
* [14 §§5–6](../prueba_kpz/capitulos/14_cruce.md), **1ee0a1d3db66**, para (14.4), (14.6)–(14.8). En (14.8) alcanza la primera línea aplicada a recta fresca.

La relación $t(q,a)a^2U(q,a)=1$ identifica $B_{t(q,a)}=1/a$ a radio pequeño por unicidad. En (B2) se pueden tomar $\theta=1/(2+\kappa)$ y $\Theta=1/(2+\alpha)$ de (14.4). Para $|p-q|\le h_s(q)$, las inclusiones de intervalos en ambos sentidos a radio doble y (14.4) dan $U(p,h_s(q))\asymp U(q,h_s(q))$, luego la comparabilidad de los $B_s$ por (14.6). La segunda línea de (B3) vale para cualquiera de los signos, integrando la variación de $c$ en la mitad exterior del intervalo para el piso. Esto sólo presupone duplicación.

Conviene fijar un compacto para los cinco precios de (B10), ampliar para los dos vecinos usados en (B4) y aplicar allí (13.1), (14.4) y (14.8). Elegir $s_0$ grande y $a_0$ pequeño después de esas ampliaciones cubre todas las aplicaciones. En (B7) los precios de las hijas son los del padre. La cota de momentos fijos puede usar vecinos adicionales, sin que éstos vuelvan a entrar como precios de la inducción.

## 2. Control de las dos colas a escala propia

En $Q_s$ el término de penalización tiene signo positivo y factor $1/R_s=1/B_s^2$. Es correcto porque para cada origen $i$ accesible al destino $j$, con $p=q+\sigma/B_s$ y $\sigma$ del signo de $j-i-cs$,
$$
    Z_s(i,j)+\frac{|j-i-cs|}{B_s}
       \le W_s(p;j)-sv(p)+s\{v(p)-v(q)-(p-q)c\}.
$$
El último sumando dividido por $B_s$ está acotado por (14.6). El máximo en una ventana de largo $R_s$ de la lectura compensada al precio $p$ se toma tras comparar con un sitio fijo de esa ventana por (13.1). El error de orden fijo es $\le C_p B_s$ en unidades físicas. Para el término del sitio fijo y $N_s$ vale (14.8). Esto da (B4) incluso en intervalos reales trasladados arbitrariamente. Un origen inaccesible no contribuye, ya que se conserva $-\infty$.

En (B6) las unidades importan. El desvío $D_l$ cuesta $\rho D_l$ al acotar el premio y se repone a lo sumo $\rho^2 D_l$ con el desvío final, donde $\rho=B_r/B_s$. Como los $I_{l,b}$ están desplazados por $clr$, se tiene $D_l\ge|b_l-b_{l-1}|-1$. Esto da (B6) para cualquier itinerario realizable. No hay error de discretización del término $cr$ en la suma de desplazamientos, aunque las celdas tengan bordes no enteros.

A número de piezas $k$ fijo grande, $0<d_k\le\rho\le1/4$. Hay a lo sumo $2+\rho^{-2}$ índices terminales. Para cada uno se suma en los $k$ cambios de índice, sin restricción inicial. Si la suma se hace en los índices absolutos, se puede empezar sumando $b_0$ para $b_1$ fijo. Las variables de losas distintas a código fijo son independientes. No se toman medias después de condicionar en el código recorrido. Al exponente $4\lambda$ el parámetro efectivo ante cada $Q_r^+$ es $4\lambda\rho\le\lambda$. La suma geométrica en cada cambio vale $\le C_k/\lambda$ por la cota inferior de $\rho$. El término uno de (B7) permite que el máximo sin truncar sea negativo. Esto prueba la cota escrita incluso con infinitos itinerarios, por suma no negativa.

En el otro sentido, si $y_k=y$ y $y_{l-1}$ es un origen óptimo en la losa $l$ al precio $q$ hacia $y_l$, la oferta concatenada da
$$
      W_s(q;y_k)\ge\sum_{l=1}^k W^{(l)}_r(q;y_l),\qquad
      N_s(y_k)\le\rho\sum_{l=1}^k N^{(l)}_r(y_l).
$$
Cada máximo existe por espera y cono. El destino $y_l$ lo fijan las losas posteriores. Al condicionar en ellas, las marcas de la losa $l$ permanecen ordinarias y el coste exponencial de ese término es $\le2$. Se retiran los factores sucesivamente desde la losa $1$ hasta $k$. No se presupone acceso de un origen elegido por otra losa ni se exige que una ganadora global sea óptima desde recta fresca en cada pieza.

En el cierre de (B5) la constante de (B4) a orden $p>k$ ya está disponible por insumos previos y es independiente de $\lambda$. Si $Y$ es cualquiera de los dos objetos no negativos, al tomar $\lambda\le1$,
$$
 \mathbb E e^{\lambda Y}
    \le 1+\mathrm e\lambda\mathbb EY
           +(\mathbb E e^{2\lambda Y})^{1/2}
                                    \mathbb P(Y>1/\lambda)^{1/2}
    \le 1+C\lambda+C_{k,p}\lambda^{(p-k)/2}.
$$
La estimación del momento doble se obtiene por monotonía desde la de $4\lambda$. Para tiempos en $[s_0,ks_0]$, tanto $R_s$ como $1/B_s$ están uniformemente acotados. El número de destinos es acotado. El máximo de los largos de lista hacia esos destinos controla los premios y los desplazamientos. Por (1.2) hay un momento exponencial uniforme y su esperanza tiende uniformemente a uno al reducir el parámetro. Para $N_s$ basta la espera. La reducción final de $\lambda$ preserva el paso inductivo que acabamos de verificar para cualquier $\lambda$ suficientemente pequeño. No se toma un supremo de momentos exponenciales a priori finito en edad no acotada.

Para (B8) el número arbitrario $P$ de tramos no modifica $k$ ni la elección de $\lambda$ de (B5). Con unidades $B_r$ y sin penalización al final, el coste de un itinerario de llegada fija es acotado por la suma de $Q_r^++1-|b_l-b_{l-1}|$. Por tanto la media exponencial del exceso está bajo una constante a la potencia $P$. Para el déficit la misma selección retrospectiva da $2^P$. Con $P$ entero y $r\ge s_0$, elegir el coeficiente de $P B_r$ mayor que el logaritmo de ambas bases dividido por $\lambda$ da el fallo exponencial. No se pierde una potencia de $P$ en el exponente.

## 3. Ventana final y precios

El paso de (B9) usa realmente el máximo de (13.1). Para $p=\delta_1m$ y $a\le1/m$ se tiene $\sqrt{np}=\sqrt{\delta_1}an$ y $p^2=\delta_1^2m^2\le\delta_1^2an$. El cociente con el umbral queda bajo $1/2$ a $\delta_1$ pequeño y el orden supera uno a $m$ grande. En el resto $n<m^3$, por lo que la unión sobre destinos cuesta sólo un ajuste del exponente de fallo.

Para $s\in[\eta_0 an,L]$ y $P=\lfloor\rho_0m\rfloor$, tomamos $m_0$ suficientemente grande para que $P\ge\rho_0m/2\ge1$. Entonces
$$
  s/P\ge\eta_0/(\rho_0a)\ge s_0,\qquad
  s/P\le (2HJ/\rho_0)t(q,a).
$$
La comparabilidad $B_{t(q,a)}(p)\asymp1/a$ vale en los cinco precios porque $|p-q|\le a$. Si $s/P<t(q,a)$ basta la monotonía de $B_s$ en su duración. Si no, se usa el techo de (B2). Así (B8) exige un coste $\le C(2HJ)^\Theta\rho_0^{1-\Theta}an$ eligiendo $\rho_0$ al final. En particular sigue siendo posible reducirlo después de haber elegido $\epsilon$ pequeño. La estimación (B10) se pide para una única losa de duración determinista. Las cinco lecturas usan el mismo ambiente, y la unión no exige independencia.

Para $T<L$ en ese rango se controlan las diferencias por dos lecturas al precio $q$. Si $T<\eta_0an$, cada $W_T$ está entre cero y el máximo largo de lista multiplicado por $1+\sup_K|q|$. La cota factorial al nivel $an/(1+\sup_K|q|)$ da error exponencial en $an$ a $\eta_0$ suficientemente pequeño. Se tiene $an=m/a\ge m$ y el factor $2n+1$ se absorbe por (B9).

Para $T\ge L$ todos los precios se prueban en la losa final. El anclaje da exactamente
$$
       Y_y=h_y(T)-h_{x_0}(T-L)+q(y-x_0)-Lv(q),
         \qquad |x_0+cL|\le1/2 .
$$
Si $x=x_0+i$ gana a $p=q+\sigma\eta a$, al reusarlo a $q$ se obtiene
$$
      \sigma(y-x-cL)\ge
        \frac{W_L(p;y)-W_L(q;y)-\sigma\eta acL}{\eta a}.
$$
(B3), $L=HJn/U(q,a)$ y (B10) dan el piso de B.5. Con $c_3\eta^\kappa H\ge4$, $\epsilon\le\eta/32$, $J\ge4$ y $|y|\le n$ hay margen incluso después del redondeo. Para $\sigma=+1$ todo origen ganador queda estrictamente a la izquierda de la ventana $x_0+[-Jn,Jn]$, y para $\sigma=-1$ a la derecha. El acceso de toda la ventana a ese destino es consecuencia del intervalo accesible de §1.1.

Verifiqué el signo en (B11). Si $y'<y$, para $p=q+\eta a$ el ganador exterior $x$ hacia $y$ está a izquierda de $x_0+i$. Por Monge,
$$
 \begin{aligned}
  K(i,y')-K(i,y)
   &\le H(x,y')-H(x,y)+q(y'-y)\\
   &\le W_L(p;y')-W_L(p;y)+(q-p)(y'-y).
 \end{aligned}
$$
El último término es $+\eta a|y'-y|$. Para $y'>y$ se usa el otro ganador exterior, también con ese signo. Tomando una punta en cero se obtiene el módulo de (B11). Para dos puntas arbitrarias distintas de cero no bastaría sustituir $|y'-y|$ por $n$ en esa misma cuenta. La adenda lo usa con una punta en cero.

Para $|i|>Jn$, el signo de $y-x_0-i-cL$ en el precio vecino de magnitud $\beta a$ da un descuento $\ge\beta a(|i|-n-1)\ge\beta a|i|/2$. Los gastos contrarios son $\epsilon an$ y $C_3HJ\beta^{1+\alpha}an$. Tras elegir $\beta$ y $\epsilon$ como en el texto, juntos son $\le(\tfrac1{32J}+\tfrac18)\beta a|i|$. Esto basta para (B12). Como el máximo con $X_i=0$ es $\ge-\epsilon an$, una ganadora de la recta central está en la ventana. El control adicional de $X_i$ allí da $Y_y\ge-(\epsilon+\lambda_* J)an$. Cualquier ganador exterior necesitaría
$$
     X_i\ge (\beta/4-\epsilon/J-\lambda_*)a |i|
                          \ge \beta a |i|/8.
$$
En el anillo que termina en $N=2^{j+1}Jn$, $|i|>N/2$, esto supera $\lambda_*aN$. El primer radio de (B13) cubre la propia ventana y los demás todos los anillos. Así cada máximo se alcanza en la ventana, permitiendo comparar dos máximos sobre el mismo conjunto por (B11). No se ha evaluado el perfil anterior en un origen condicionado a ganar.

## 4. Inducción real, constantes y paso al equilibrio

Se pueden elegir $\eta=1/8$, $H$ grande, $\beta$ pequeño, $\lambda_*=\beta/32$, $J$ grande, $\epsilon$ pequeño y luego $\rho_0$ pequeño. El prefactor y el exponente del coste de (B10) quedan fijos antes de ajustar $m_0$. Se puede fijar $\eta_0$ usando sólo la cota del cono y el compacto. El umbral de (B9) se puede aumentar al final. En la llamada a $T-L$ no se cambia de precio ni de compacto, $L\ge1$ por $U\le2$ y $m'=2^jJ\lambda_*^2m\ge4\cdot2^jm$.
Se mantiene fijo $q$ en el lado izquierdo de (B13) hasta aplicar en cada término la misma hipótesis sobre todas las edades menores de parte entera. Sólo se toma el supremo en $q$ después del paso uniforme. La suma geométrica de los errores entra en la mitad del presupuesto $2C e^{-dm}$. Esto permite cubrir $m<m_0$ después de cerrar. Para $x>a_0n$, con $n'=\lceil x/a_0\rceil$ y el mismo umbral, $x^2/n'\ge a_0 x/2$ porque $x/a_0\ge1$.

A radio fijo, por (3.3) las diferencias del bloque finito convergen en ley. La probabilidad en equilibrio de $\ge x$ está bajo la del abierto $>x/2$, a su vez bajo el límite inferior de las probabilidades de ese abierto desde recta. El cambio de constante en el exponente es fijo. Por integración de la cola se obtiene el momento afirmado. El razonamiento no utiliza los capítulos 15–17, las cotas de ventanas de [124], la curvatura lineal ni el fortalecimiento de los pesos de [137].

---

## Adenda propia. Basta una cota para un par y momentos previos de orden fijo

Propongo una variante para revisión. Evita (B9) y el uso previo de (13.1) a órdenes que crecen. En (B4) y (14.8) bastan órdenes fijos grandes según las constantes de la duplicación. El resto del argumento de (B2)–(B8) se conserva.

### A. Del par al máximo a una edad fija

Sea $X_{b,i}=h_{b+i}-h_b+qi$. Si para todos los sitios, $|i|\le n$, $n\ge1$ y $x>0$ se tiene la cota **por par**
$$
     \Pr\{|X_{b,i}|\ge x\}\le A e^{-d z},\qquad
                 z=\min(x^2/n,x),\qquad A\ge1,\quad d>0 ,
$$
entonces a la misma edad, con $c_*>0$ absoluto y $C_d$ dependiente sólo de $d$,
$$
       \Pr\{\max_{|i|\le n}|X_{b,i}|\ge x\}
                   \le C_d A e^{-c_* d z}.
 \tag{A1}
$$
Si $z<1$ basta aumentar $C_d$. Si $z\ge1$, $n\le x^2$. Para $n\le x$ la unión ordinaria sobre los pares da $2n A e^{-d x}$ y basta. Supongamos $n>x$. Sea $N$ la potencia de dos más pequeña $\ge n$, $l_j=N2^{-j}$ y $k$ el primer índice con $l_k\le x$. En cada lado del ancla se admiten los intervalos diádicos alineados de longitudes $l_j$, $j<k$, con umbrales
$$
        x_j=c_0 x 2^{-j/4},\qquad c_0=(1-2^{-1/4})/4 .
$$
En el último nivel se toman todos los prefijos de cada bloque de largo $l_k$ con umbral $x/2$. Cualquier prefijo desde el ancla se descompone en a lo sumo un bloque de cada nivel anterior y un prefijo terminal. La suma de umbrales es $\le3x/4$.

Como $x_j\le x<l_j$ para $j<k$, el fallo en esos niveles cuesta a lo sumo
$$
       A\sum_{j<k}2^{j+1}
           \exp\{-d c_0^2 z 2^{j/2}/2\}
                  \le C_d A e^{-d c_0^2 z/4}.
$$
Para la última unión hay $2N$ prefijos no vacíos en total y $\min(x^2/(4l_k),x/2)\ge x/4$. Por $N\le2x^2$ se paga $\le C_d A e^{-d x/8}$. Queda (A1) con $c_*=c_0^2/4$. El valor de $c_*$ es independiente de $d$ y $A$.

### B. Inducción modificada

En cada edad queremos primero para todo $|i|\le n$ fijo, $0<a\le a_0$, $m=a^2n$, la cota
$$
          \Pr\{|X_{b,i}|\ge an\}\le A e^{-d m}.
 \tag{A2}
$$
Cuando esté en una edad anterior, la extensión de B.6 al radio $\lceil x/a_0\rceil$ da en esa edad la hipótesis de (A1) con $\tilde d=a_0d/2$. En el paso inductivo basta exigir (B10) en $0,i$ y en los cinco precios. Por (B8) y el cono para las edades pequeñas el coste es $\le C e^{-dm}$ para todo $a$ en el rango, con $m$ grande. Se suprime la reducción (B9). El resto de B.5 vale literalmente para esas dos llegadas. Sólo se usa un máximo espacial a la edad anterior.

Al fijar $J$ en vez de $J\lambda_*^2\ge4$ pedimos
$$
                  c_* (a_0/2) J\lambda_*^2\ge4 .
$$
Esta elección sigue precediendo a la de $\rho_0$ y $d$. Por (A1) en la hipótesis inductiva, el resto de (B13) queda bajo
$$
        C_{\tilde d} A \sum_{j\ge0}\exp(-4d\,2^j m)
                       \le A e^{-dm}/2
$$
si $m_0$ se elige al final, incluso después de conocer $C_{\tilde d}$. Fijando $A\ge\max(2C,e^{d m_0})$ la estimación (A2) cierra por edad, con el caso pequeño trivial. Aplicar una última vez la extensión a todos los umbrales y (A1) da (B1). Esta variante no uniformiza en la edad dentro del evento ni cambia las filtraciones. Permite derivar la cota completa a partir de un número fijo de órdenes de momento anteriores.
