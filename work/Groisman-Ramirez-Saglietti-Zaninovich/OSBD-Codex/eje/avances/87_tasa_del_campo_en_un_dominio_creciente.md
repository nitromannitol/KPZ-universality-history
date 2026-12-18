# Tasa uniforme del campo en un dominio creciente

**13 de diciembre de 2026.** Componemos [86] en una partición común de las filas para acoplar el campo de cuatro argumentos. En particular dos consultas con filas compartidas usan la misma realización en la intersección. Se obtendrá también un margen al acercarse a la diagonal temporal. Este camino al límite no usa la caracterización de operadores de [58, §3].

## 1. Enunciados y parámetros

Sean $\nu\ge1$ fijo, $K\to\infty$ real y $K\le\ell^\nu$. Usamos los centros y escalas de [58, (1)] y [59, (1)], incluyendo la columna adicional en OSBD. Fijemos $B_0<\infty$. Para la estimación con tasa en [59, (1)] suponemos
$$
       |\tau/w_K-1|+|\sigma/s_K-1|\le B_0\ell^{-1/2},\qquad
         w_K=2\ell K^{2/3},\qquad s_K=\sqrt\ell K^{1/3}.
$$
Esto incluye la elección exacta de las dos unidades y las correcciones con $\beta=1+\ell^{-1/2}$ de [59, §1]. En las cajas de OSBD se permite desplazar los dos tiempos físicos en cantidades de módulo $\le B_0\log(2+\ell)$, con cualquiera de las inclusiones de marcas en las puntas, dejando intacto el centro original. Escribimos $B^G_r$ para estas versiones y $r$ para la elección de extremos. Se admiten selecciones según los relojes.

Para $R\ge1$ pongamos
$$
               \mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}.
$$
Hay $\epsilon>0$ según $\nu$ tal que con $R=K^\epsilon$ existe un acoplamiento de todos los relojes con un directed landscape $\mathcal L$ en el que, con probabilidad al menos $1-C_{\nu,B_0}R^{-100}$, se cumple
$$
 \sup_{z\in\mathcal D_R}
     \max\left\{|\mathcal H_{\ell,K}(z)-\mathcal L(z)|,\
            \sup_{r,\ S\le G\le F}|B^G_r(z)-\mathcal L(z)|\right\}
                                                   \le R^{-4}.   \tag{1}
$$
Las cajas de (1) son finitas en el acierto sin usar pisos. El primer campo es el de visitas completas de [58, (1)], con sus tiempos nominales y sus filas $(i,j]$. El segundo usa las columnas $i,\ldots,j$ y los tiempos físicos $Ts+\tau x,Tt+\tau y$ antes de las perturbaciones, $T=K\ell$. Los dos redondeos de [59, §2] están incluidos si se aumenta $B_0$ a uno. Para cualquier sucesión se puede usar el mismo paisaje en todos los índices. No se prescribe independencia entre índices distintos de la sucesión.

En particular, para $K=T^{a+o(1)}$ y $0<a<1$ fijo, el error uniforme y su probabilidad de exceso en (1) decrecen con potencias de $T$, en un dominio creciente que agota $\{s<t\}$. Aquí se obtiene una potencia de existencia. En escalas sólo equivalentes a $w_K,s_K$ se conserva la convergencia de [59], sin afirmar esa misma velocidad.

Tomemos $\nu'=3\nu+3$, y $\omega,\eta$ como en [83, (1)] y [84, (7)] para $\nu'$ en vez de $\nu$. Fijamos
$$
   \epsilon=\omega\eta/10^4,\qquad R=K^\epsilon,\qquad
    q=\lfloor K R^{-20}\rfloor,\qquad \Delta=q/K.                 \tag{2}
$$
En particular $q\ge K^{0.99}$ y $\Delta\in[R^{-20}/2,R^{-20}]$ para $K$ grande. En la prueba una excepción arbitraria costará $O_A(R^{-A})$ para cada $A>0$. Usaremos $R^{1000}=o(K^{1/10})$ y $R^{1000}=o(\ell^{1/10})$, que se siguen de $\epsilon$ y de $K\le\ell^\nu$.
## 2. Elección de un campo intermedio

Para $i<j$ enteros, sea
$$
 V(i,x;j,y)=C_{i,j-i}(w_K x,w_K y)/s_K
$$
con parámetro $\lambda=\ell$ y sin piso en la notación de [83, §1]. Usaremos los índices $|i|,|j|\le 5KR$. Si $K\ge\ell^{1/100}$ tomamos las visitas completas, de manera que $\mathcal H_{\ell,K}(x,s;y,t)=V(\lfloor Ks\rfloor,x;\lfloor Kt\rfloor,y)$. Si $K<\ell^{1/100}$ tomamos la referencia browniana con su propia tangente, en una única familia de movimientos. En ese caso podemos añadir los relojes de modo que, salvo excepción arbitraria,
$$
 \sup_{\substack{|i|,|j|\le 5KR,\ j-i\ge K/(5R)\\ |x|,|y|\le4R}}
   \left|\frac{Q_{i,j-i}(w_K x,w_K y)}{s_K}
                               -V(i,x;j,y)\right|\le R^{-10}.     \tag{3}
$$
Aquí $Q$ son las visitas completas sin piso y con la tangente de $g$. En efecto, para $d=j-i$ en este rango las duraciones son comparables a $d\ell$ por $R^2 K^{-1/3}=o(1)$ y $d\le10KR<\ell^{1/50}$ para $\ell$ grande. Aplicamos [71, (5)] a la ventana abarcadora entera y [60, (1)] con los parámetros originales de [55]. El costo en unidades $s_K$ es a lo sumo
$$
 C_A R^{1/3}
 \left[\ell^{-1/2}\big((10KR)^{2/3}\log^{11}(2+\ell)
                      +(10KR)^{5/3}\log(2+\ell)\big)
        + (1+C R^{5/3})\ell^{-3/2000}\right] =o(R^{-10}).
$$
Se usó $R w_K/w_d\le C R^{5/3}$. La excepción en $\ell$ se puede pedir de potencia arbitraria. En este régimen se podrá realizar (3) condicionalmente a los movimientos empleados para $V$, usando la ley condicional de los relojes en el acoplamiento de [71]. Así se mantienen sus marginales y la probabilidad indicada sin interferir en la construcción que sigue.

Para ambos campos $V$ usaremos [74, (1)–(4)] con pérdida $R$ en (1)–(2) y $R^{1/2}$ en (4), para los grados de ventana necesarios y con umbral de subbanda en (4) a lo sumo $q$. En el régimen de visitas sirven los parámetros $\kappa=1/1000$ y $\eta_0=\epsilon/200$, pues $K\ge\ell^{1/100}$. El grado $\nu'$ cubre filas y tiempos, aumentando el grado de ventana si hace falta. En el régimen browniano se puede aplicar [74] con parámetro de tamaño y pendiente nominal ambos iguales a $K$, $\kappa=1/1000$ y $\eta_0=\epsilon/2$. En efecto multiplicar todos los tiempos físicos por $K/\ell$ y reescalar los incrementos de los movimientos por $\sqrt{K/\ell}$ deja invariantes las leyes conjuntas de las variables normalizadas, con las unidades y tangente correspondientes. La deriva uno se cancela exactamente. En estas nuevas coordenadas la ventana es polinómica en $K$ y $q\ge K^{1/1000}$. Las cotas geométricas se traducen de vuelta con el mismo factor en todos los tiempos. En ambos regímenes se tienen las estimaciones simultáneas salvo excepción arbitraria.
## 3. Una misma partición para todos los rectángulos

Tomemos los bloques consecutivos de $q$ filas entre múltiplos enteros de $q$ cubriendo $[-4KR,4KR]$, incluidos los dos que pueden sobresalir. Hay $\le C R^{21}$ bloques y están dentro de $[-5KR,5KR]$. Para cada uno, de niveles $i,i+q$, usamos de un mismo paisaje la hoja
$$
     S_i(u,v)=\Delta^{-1/3}\mathcal L(\Delta^{2/3}u,i/K;\
                              \Delta^{2/3}v,(i+q)/K).
$$
Por [DOV, Def. 1.4](https://arxiv.org/pdf/1812.00309v7#page=5) estas hojas son independientes, todas con ley $\mathcal S$. En el caso de visitas se aplica el acoplamiento de [86, §1] a cada bloque. En el caso browniano sólo necesitamos [82, (1)] por acoplamiento maximal y prolongación condicional a los movimientos. En cada caso se realizan las filas del bloque según su ley condicional dada $S_i$, con aleatoriedad auxiliar independiente entre bloques, y el resto de las filas con su ley producto independiente. Se usa la hoja entera como variable condicionante, prolongándola primero desde la ventana por su ley condicional usual si se había acoplado sólo la restricción. La construcción preserva la independencia original entre grupos de filas, pues las $S_i$ son independientes. Se agrega (3) en el caso que corresponde. En las visitas se retiran los pisos en las ventanas por [74, (2)].

Tenemos, simultáneamente para todos estos bloques, salvo fallo $O(R^{-100})$,
$$
 \sup_{|x|,|y|\le R^4}
   |V(i,x;i+q,y)-\mathcal L(x,i/K;y,(i+q)/K)|\le R^{-1000}.    \tag{4}
$$
En efecto $R^4\Delta^{-2/3}\le q^{\omega\eta}$ y $q^{-\omega/2000}\le R^{-2000}$ por (2) y $\eta<10^{-8}$. El factor $\Delta^{1/3}$ al volver a las unidades del campo sólo disminuye el error. Se pueden unir los fallos de [86] para todos los bloques. En las ventanas usadas para retirar pisos las duraciones son comparables a $q\ell$, pues $R^4 w_K=o(q\ell)$.

Para componer (4), consideremos pares $i,j$ en esa malla con $|i|,|j|\le 4KR$, $j-i\ge K/(5R)$ y $|x|,|y|\le4R$. Todos los cortes óptimos en los niveles intermedios de la malla de una trayectoria que realiza $V(i,x;j,y)$ caen en $[-R^4,R^4]$ en las coordenadas de (4), salvo excepción arbitraria. En efecto la pendiente total es comparable a la nominal. En un corte a distancia $d'$ en filas desde el primer extremo se tiene $d'\ge q$. El desplazamiento interpolado tiene módulo a lo sumo $4R$, y el error es a lo sumo $C R^{1/2}(d'/K)^{2/3}\le C'R^{7/6}$ por [74, (4)] con las convenciones de §2. La trayectoria es viable por [74, (2)]. El principio de composición de la ley pura da así el valor exacto al maximizar en todos los desplazamientos de malla restringidos a $[-R^4,R^4]$. Cualquier lista de estos desplazamientos es temporalmente admisible.
Para $\mathcal L$ se puede hacer la misma restricción con excepción arbitraria. Precisamos los detalles para todas las puntas de módulo a lo sumo $4R$ de la composición. Por [DOV, Def. 10.1, III](https://arxiv.org/pdf/1812.00309v7#page=54) se tiene la composición por máximo simultáneamente en cada corte. Por §6, con $p=(x,s;y,s+h)$ y norma euclídea,
$$
 |\mathcal L(p)+(x-y)^2/h|
       \le C_* h^{1/3}
       \log^{4/3}\!\left(\frac{2(\|p\|+2)}h\right)
                          \log^{2/3}(\|p\|+2) .                  \tag{5}
$$
Se puede pedir $C_*\le R$ con excepción arbitraria por la cola exponencial en la potencia $3/2$. Para las puntas originales de la composición, de módulo $\le4R$ y separación temporal $\ge1/(5R)$, el valor es por lo menos $-C R^3$. Si en un corte intermedio se usa una posición $z$ con $|z|\ge R^4$, la suma a través de ella es a lo sumo
$$
                   -c z^2/R+C R^{4/3}\log^2(2+|z|).
$$
Para esta cota basta $h\le8R$ en cada una de las dos piezas y, cuando $h<1$, que $h^{1/3}|\log h|^{4/3}$ esté acotado. La última expresión es menor que $-C R^3$ uniformemente para $R$ grande. Al iterar la composición, cualquier lista óptima debe dar en cada corte un óptimo entre los dos extremos originales, por la desigualdad de composición para las demás piezas. Hay al menos una lista óptima por iteración de los máximos. Queda probada la restricción.

Se comparan por tanto las dos maximizaciones en el mismo producto de intervalos. Los centros de $V$ se suman exactamente y no se cambia de ley dentro de $V$. Por (4) y el número de bloques obtenemos
$$
          |V(i,x;j,y)-\mathcal L(x,i/K;y,j/K)|\le R^{-900}       \tag{6}
$$
simultáneamente para los pares de malla especificados, al crecer $K$.
## 4. Extremos arbitrarios y ambos redondeos

Consideremos ahora índices enteros $i<j$ cualesquiera, $|i|,|j|\le 3KR$, $j-i\ge K/(3R)$ y $|x|,|y|\le3R$. Sea $i^-$ el mayor múltiplo de $q$ a lo sumo $i-q$, e $i^+$ el menor múltiplo de $q$ al menos $i+q$. Análogamente definimos $j^-,j^+$. Los cuatro enlaces en los dos extremos se toman conservando la misma posición espacial en unidades del campo en cada uno de ellos. Tienen entre $q$ y $2q$ filas y pendiente nominal exacta. Por [74, (2)] su valor en $V$ es al menos $-C R\Delta^{1/3}$. La concatenación con los centros aditivos da
$$
 \begin{split}
 V(i^+,x;j^-,y)-2C R\Delta^{1/3}
                &\le V(i,x;j,y)\\
                &\le V(i^-,x;j^+,y)+2C R\Delta^{1/3}.
 \end{split}                                                       \tag{7}
$$
En efecto se prolonga una trayectoria interior para la primera cota y la consultada para la segunda. Los pares de malla satisfacen las restricciones de (6) para $K$ grande. No se introduce ningún intervalo de tiempo nulo.

Usamos el módulo simultáneo de §6 con radio $4R$ y separación temporal mínima $1/(5R)$. Para pares $p,p'$ de ese dominio con distancias $\xi$ entre coordenadas espaciales y $\rho$ entre coordenadas temporales, si $\rho\le C\Delta$ y $\xi\le C\Delta$ con $C$ fijo, tenemos
$$
 \begin{split}
  |\mathcal L(p)-\mathcal L(p')|
    &\le C'R\left(\rho^{1/3}\log^{2/3}(1/\rho)
                 +\xi^{1/2}\log^{1/2}(16R/\xi)\right)\\
    &\quad+C'(R^4\rho+R^2\xi)=o(R^{-5}).
 \end{split}                                                       \tag{8}
$$
Se entienden por continuidad los términos de distancia cero. Se acota la constante aleatoria de §6 por $R$ con excepción arbitraria. El segundo renglón usa las derivadas de la parábola en el dominio convexo. El término de tiempo lleva $R\Delta^{1/3}\log^{2/3}(1/\Delta)=o(R^{-5})$.

Por (3), (6)–(8) se obtiene en los índices y posiciones del comienzo de §4
$$
  \left|\frac{Q_{i,j-i}(w_K x,w_K y)}{s_K}
                    -\mathcal L(x,i/K;y,j/K)\right|
                                             \le C R^{-5}.       \tag{9}
$$
Aquí se usa siempre la ley de visitas sin piso. Para el primer campo de (1), $i=\lfloor Ks\rfloor,j=\lfloor Kt\rfloor$ y otra aplicación de (8) paga el redondeo.
Para el segundo, con los mismos $i,j$ y tiempos sin perturbar $u=Ts+\tau x,\ v=Tt+\tau y$, tomamos los niveles $i-1,j$ y las coordenadas
$$
                    x'=(u-(i-1)\ell)/w_K,\qquad
                    y'=(v-j\ell)/w_K .
$$
La distancia temporal a las puntas originales es $O(1/K)$ y la espacial es $\le C(K^{-2/3}+R\ell^{-1/2})$, ambas $o(\Delta)$. Estas puntas caben en (9) y tienen duración comparable a $(j-i+1)\ell$. Por [61, (1)] simultáneamente en toda la ventana polinómica, la diferencia en crudo entre la altura de OSBD de cualquiera de las cajas y las visitas en $[u,v]$ es $\le C_A\log(2+\ell)$ salvo excepción arbitraria. Se aplica allí la estimación entre un intervalo exterior que engloba todas las perturbaciones y uno interior a todas ellas, aumentando la constante del ancho. Para el centro de [59, (1)] se tiene exactamente
$$
  c_\ell(j-i+1)+b_\ell(v-u)-\chi(z)
                          = c_\ell(j-i+1-K(t-s)).
$$
El lado derecho dividido por $s_K$ es $O(K^{-1/3})$ por [57, (2)]. En el acierto de (5) el paisaje en las puntas usadas tiene norma $\le C R^3$, de modo que el costo de pasar al divisor $\sigma$ es $O_{B_0}(R^3\ell^{-1/2})$ además de un factor acotado en los otros errores. Sumando (8)–(9) y estos términos, el error total es $o(R^{-4})$ por (2). Se obtiene (1) con la probabilidad anunciada.

## 5. Sentido de la tasa

Como en [58, §5] se pueden tomar los supremos en la compleción de la ley. Para las elecciones de perfil basta semilla y plano en cada intervalo y para las perturbaciones sirven los dos intervalos de [61, (1)]. Todos los eventos anteriores son simultáneos o admiten mayorantes medibles del fallo. Para una sucesión, se toma un mismo paisaje y se realizan las demás variables en cada índice según su ley condicional dado éste. La construcción da (1) con las mismas probabilidades marginales. El acoplamiento casi seguro cualitativo de [60, §2] es una afirmación separada.

En cada compacto fijo $\mathcal D\subset\{s<t\}$ y para $1\le p<\infty$, se sigue además en este acoplamiento
$$
 \left\|\sup_{z\in\mathcal D}\sup_{r,\ S\le G\le F}
      |B^G_{+,r}(z)-\mathcal L(z)|\right\|_{L^p}
                       \le C_{\mathcal D,p,\nu,B_0}
                                         (R^{-4}+R^{-50/p}).   \tag{10}
$$
Se toma piso cero antes del centrado, como en [60, §3]. En el acierto construido las visitas interiores de [61, (1)] son viables y la altura cruda es positiva. En el fallo basta Hölder con los momentos de orden $2p$ uniformes de las normas. Para el paisaje sirven (5) y su cola. Para los perfiles sin perturbación es [60, §3], y el cambio por todas las perturbaciones con piso cuesta en $L^{2p}$ a lo sumo $C_A\log(2+\ell)/s_K$ más una potencia arbitraria de $\ell^{-1}$ por [61, (1)], pues las cuentas y el centro tienen momentos polinómicos en la ventana completa.

En las interpolaciones de [59, §6] de paso a lo sumo $R^{-20}$ entre vértices de las cuatro coordenadas, sobre cualquier compacto fijo se tiene la cota $2R^{-4}$ salvo fallo $O(R^{-100})$. Se aplica (1) en los vértices del compacto ampliado y (8) a la interpolación del paisaje. La cota en los vértices es simultánea para toda elección de los datos. Para una malla arbitraria de paso tendiente a cero basta el módulo de continuidad en el compacto ampliado para el resultado cualitativo.
## 6. Cotas simultáneas del paisaje

Damos una deducción de (5) y (8) desde las hojas, independiente del argumento de continuidad de [DOV, Prop. 10.5]. Se puede partir del objeto en tiempos diádicos de [DOV, Lema 10.3], construido por composición de hojas independientes mediante [DOV, Prop. 9.2]. Tiene continuidad espacial en todos esos pares de tiempos, leyes de hojas reescaladas e identidad de composición. Definamos, para $p=(x,s;y,t)$ y $h=t-s>0$,
$$
                J(p)=\mathcal L(p)+(x-y)^2/h.
$$
En tiempos fijos, como proceso en $y$ con $x$ fijo, $J$ tiene la ley de
$h^{1/3}(\mathcal A_1(v)+v^2)$ con $v=(y-x)/h^{2/3}$ por [DOV, Def. 1.2]. Para la otra punta se usa la inversión de [DOV, Lema 9.1]. Por [DOV, Teo. 2.3 y Lema 2.4] el cociente $|J(p)|/h^{1/3}$ tiene cola $\le Ce^{-c u^{3/2}}$ a nivel $u\ge1$. El módulo del incremento de $J$ al mover una punta espacial en una distancia $d>0$ tiene cola $\le Ce^{-c u^2}$ a nivel $u\sqrt d$, para todo $d$. El factor de escala se cancela en esta última estimación.

**Comparación en una recta.** Para una función afín $\phi$ pongamos $X_{ab}=J(\phi(a),a;\phi(b),b)$ con $a<b$. Si $a<b<c$, $d_1=b-a,d_2=c-b$, la composición da
$$
 X_{ac}-X_{ab}-X_{bc}
  =\sup_{z\in\mathbb R}
       \left(Y(z)-(d_1^{-1}+d_2^{-1})z^2\right)\ge0.             \tag{11}
$$
Aquí $Y(z)$ es la suma de los dos incrementos de $J$ al mover la posición común en $b$ de $\phi(b)$ a $\phi(b)+z$. El término lineal en $z$ se anula por la pendiente común. Para $d=d_1$ o $d_2$, el lado derecho dividido por $d^{1/3}$ está acotado por el supremo de $\widehat Y(w)-w^2$, con $\widehat Y(w)=d^{-1/3}Y(d^{2/3}w)$. Por unión, los incrementos de $\widehat Y$ a distancia $l>0$ tienen cola $\le Ce^{-c u^2}$ a nivel $u\sqrt l$. La oscilación en todo intervalo unitario fijo tiene la misma cota a nivel $u$ cambiando constantes. En efecto, se imponen umbrales $u(k+1)2^{-k/2}$ en los $2^k$ enlaces vecinos de paso $2^{-k}$ en cada nivel $k\ge0$. Sus fallos suman $\le C e^{-c'u^2}$ para $u\ge1$ y las cotas a lo largo de las aproximaciones a cada punto suman $O(u)$. Se usa continuidad espacial.

En cada intervalo $n\le |w|\le n+1$, $n\ge0$ entero, usamos esta oscilación y el incremento de $0$ a $\pm n$. Como $\widehat Y(0)=0$, para $m\ge1$
$$
 \Pr\left\{\sup_w(\widehat Y(w)-w^2)>m\right\}
   \le C\sum_{n\ge0}\exp\left(-c\frac{(m+n^2)^2}{1+n}\right)
   \le C'e^{-c' m^{3/2}},
$$
separando $n\le\sqrt m$ y $n>\sqrt m$. Por (11) y la cota de un punto, agregar un tramo de duración $d$ a cualquiera de los extremos de una recta cambia $X$ en módulo a lo sumo $u d^{1/3}$ salvo probabilidad $\le Ce^{-c u^{3/2}}$.

Dados $p,p'$ de tiempos diádicos, sea $\phi$ la recta por las dos puntas de $p'$. Sean $\rho$ la distancia euclídea de los pares de tiempos y $e=\|(x,y)-(\phi(s),\phi(t))\|_2$. Se mueven las puntas espaciales de $p$ a la recta y se amplía cada intervalo sobre ésta al menor intervalo que contiene a ambos. Cada tramo agregado tiene duración a lo sumo $\rho$, incluso si los intervalos son disjuntos. Por unión, para todo $u,v\ge1$,
$$
 \Pr\{|J(p)-J(p')|>u\rho^{1/3}+v e^{1/2}\}
       \le C e^{-c u^{3/2}}+C e^{-c v^2}.                       \tag{12}
$$
Se omiten los términos de distancia cero y su costo en probabilidad.

**Mallas.** Sean $b=2^j$, $j\ge1$, $\delta=2^{-n}$, $n\ge0$, $N=j+n$. En $[-2b,2b]^4$ hacemos los siguientes ensayos sólo para duraciones positivas. Hay una variable $M\ge1$ con $\Pr(M>m)\le Ce^{-c m^{3/2}}$ que da las tres cotas a la vez para todos los $j,n$.

1. En la malla de paso $\delta$, $|J(p)|\le M h^{1/3}N^{2/3}$.
2. En la misma malla, para pares a distancia máxima $\le4\delta$ y ambas duraciones $\ge b\delta^{1/3}$, la diferencia de $J$ en módulo es $\le M\delta^{1/3}N^{2/3}$.
3. En la malla de paso $\delta^2$, para pares con los mismos tiempos y distancia máxima $\le4\delta$, la diferencia de $J$ en módulo es $\le M\delta^{1/2}N^{1/2}$.

En el segundo ensayo $e\le C\delta(1+b/(b\delta^{1/3}))\le C'\delta^{2/3}$ y $\rho\le C\delta$. En el tercero $e\le C\delta$. Por las colas de un punto y (12), el fallo de cada ensayo individual con $m$ en vez de $M$ cuesta $\le Ce^{-c m^{3/2}N}$ para $m$ grande. A $j,n$ fijos hay $\le C(b/\delta^2)^8\le C2^{16N}$ ensayos. La unión para todo $N$ cuesta a lo sumo $C\sum_{N\ge1} N 2^{16N}e^{-cm^{3/2}N}\le C'e^{-c'm^{3/2}}$. Basta el supremo numerable de cocientes y uno.

Para $p\in[-b,b]^4$ con $b\delta^{1/3}\le h/8$, sea $p_n$ el redondeo de cada coordenada al múltiplo más cercano de $\delta$, con desempate fijo. A niveles sucesivos $k>n$ ambos redondeos consecutivos pertenecen a la malla fina, a distancia máxima $\le(3/2)2^{-k}$, y tienen duraciones entre $h/2$ y $3h/2$. Para puntos diádicos en las cuatro coordenadas el ensayo 2 da
$$
     |J(p)-J(p_n)|\le M\sum_{k>n}2^{-k/3}(j+k)^{2/3}
                    \le C M\delta^{1/3}(j+n)^{2/3}.              \tag{13}
$$
En cada compacto separado de la diagonal, tomando $\delta$ entre la distancia máxima de dos puntos próximos y el doble, (13) y el ensayo 2 entre los redondeos dan continuidad uniforme en los puntos diádicos. Se obtiene la extensión continua a $s<t$ por agotamiento. Es medible por sus evaluaciones diádicas y coincide con el objeto inicial por continuidad espacial en tiempos diádicos. Vale (13) también para puntos reales por la misma suma y continuidad.

**Cota global y composición.** Tomemos $r=2+\|p\|_2$, $r\le b<2r$ y $\delta$ la mayor potencia de dos a lo sumo $(h/(8b))^3$. Por el ensayo 1 y (13) queda
$$
     |J(p)|\le C M h^{1/3}(j+n)^{2/3},\qquad
     j+n\le C'\big(\log r+\log(2r/h)\big).
$$
Como $h\le\sqrt2\,r$ ambos logaritmos están separados de cero. Se deduce (5) con $C_*=CM$. También se obtiene para la hoja de duración uno una cota $CM\log^{2/3}(2+\|(x,y)\|_2)$ sobre el módulo del residuo parabólico, suficiente en todos los usos de [DOV, Prop. 10.6] en los capítulos previos.

Para pasar a la composición en tiempos reales, aproximamos una terna de tiempos estrictamente ordenados por ternas diádicas en un compacto de orden estricto. Con las puntas espaciales fijas, la suma a través de $z$ es $\le -c z^2+C(1+M)\log^2(2+|z|)$ para $|z|$ grande, uniformemente en la aproximación por (5). En cero hay una cota inferior por continuidad. El máximo se restringe entonces a un mismo compacto y se pasa al límite. Este argumento es simultáneo para todas las ternas y puntas. Para una familia finita de intervalos abiertos disjuntos se usan intervalos interiores disjuntos de extremos diádicos aproximantes. Por continuidad hay convergencia conjunta en compactos espaciales y las leyes producto de hojas reescaladas convergen a las de las duraciones límite. Se recuperan así todas las propiedades de [DOV, Def. 10.1]. La ley es única por restricción diádica y continuidad.

**Módulo local.** Para (8) tomamos $4R\le b<8R$. Cambiamos primero los tiempos, después las posiciones, usando como punto intermedio $(x,s';y,t')$. Para $\rho>0$ elegimos $\rho\le\delta<2\rho$. Como $b\delta^{1/3}=O(R^{-17/3})\le1/(40R)$, (13) y el ensayo 2 entre los redondeos cuestan en total $CM\rho^{1/3}\log^{2/3}(1/\rho)$. Para la distancia espacial $\xi>0$ tomamos $\xi\le\delta<2\xi$ y redondeamos todo a paso $\delta^2$. Los tiempos quedan iguales en el par y la distancia máxima es $\le2\delta$. El ensayo 3 cuesta $CM\xi^{1/2}\log^{1/2}(16R/\xi)$ y (13) a nivel $2n$ agrega $CM\xi^{2/3}\log^{2/3}(16R/\xi)$, absorbible porque $\xi\log(16R/\xi)=o(1)$ uniformemente. Se omiten los movimientos nulos. Retirando la parábola y pidiendo $CM\le R$ obtenemos (8).
