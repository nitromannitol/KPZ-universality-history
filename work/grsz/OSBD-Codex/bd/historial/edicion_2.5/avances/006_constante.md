# 006 · La alternativa de forma constante

14 de diciembre de 2026, versión 2. En esta nota suponemos que $g(c)=v(0)=j$ en todo $(-1,1)$. Usamos sólo 001 v2 y 002 v2, sin momentos de gradientes superiores a uno. Recta completa, adhesión lateral clásica, relojes Poisson ordinarios de tasa uno. Mostraremos en esta alternativa $\operatorname{Var} B_T\le C T^{1-1/5000}$ para el plano con lectura en cero. No afirmamos que se realice. La construcción adapta las tiras de `../avances/objetivo_2/forma/{conectores,velocidades,concavidad}.md` (copia del 14 de diciembre). Aquí los dos extremos son los propios frentes de acceso y se obtienen tasas directas con la forma plana.

## 1. Excesos en una tira

Trabajamos en una losa de duración real $L\to\infty$. Escribimos $Z=W-jL$ para un camino de premio $W$ en la losa. Para medir tiras usamos tiempo relativo $u$ desde el comienzo de la losa. Ponemos
$$
 w=L^{9/10},\quad d=L^{19/20},\quad
 \epsilon=L^{-1/1000},\qquad \mu=L^{-1/4}.
$$
Un exceso normalizado $Y$ será el máximo de cero y el supremo de $Z/\sqrt L$ entre los caminos de cierta clase. Si sólo restringimos el destino a un intervalo de radio $\le 3L$, entonces para cualquier $a>0$ fijo, uniformemente en la posición del intervalo,
$$
                 \mathbb E e^{aY}\le L^{o(1)}.
 \tag{32}
$$
En efecto, para $x>0$ la probabilidad de superar $x$ es a lo sumo $C L\exp(-c\min(x^2,x\sqrt L))$ por (8)–(9) y la unión sobre destinos. Integrando desde un múltiplo grande de $\sqrt{\log L}$ se obtiene (32).

Para cualquier centro $z$ y signo $e=\pm1$ consideramos las trayectorias contenidas en $|X(u)-e u-z|\le 2w$ con ambos extremos libres. El exceso $Y$ de esta clase satisface
$$
 \mathbb P(Y>\epsilon^3)\le C L^{-1/20}\log L,
 \qquad \log\mathbb E e^Y=o(\epsilon^2).
 \tag{33}
$$
En efecto, en esa misma losa caben $M\ge c d/w$ réplicas obtenidas por traslación entera con centros separados por más de $4w$ y a distancia $\le d/4$ del original. Los excesos son independientes por disjunción de las regiones de marcas consultadas, aun si en tiempos diferentes se usan las mismas columnas. En una losa siguiente de duración $d$ conectamos todos los posibles terminales al sitio fijo más próximo a $eL+z$. Se requieren desplazamientos de módulo a lo sumo $d/2$. Como la forma allí es $j$, por (10) todos los conectores tienen premio $\ge jd-\epsilon^3\sqrt L/2$ salvo error menor que cualquier potencia de $L^{-1}$. En efecto $(\epsilon^3\sqrt L)^2/d=L^{0.044}$. Un éxito daría una altura plana en el destino fijo mayor que $j(L+d)+\epsilon^3\sqrt L/2$. La cota **sin prefactor** de 002 §3 da probabilidad a lo sumo $\exp(-c\epsilon^6)\le1-c'\epsilon^6$. Por tanto $(1-\mathbb P(Y>\epsilon^3))^M\ge c''\epsilon^6$, que da la primera cota. Para la segunda partimos en $\epsilon^3$ y usamos Cauchy con (32) a parámetro dos. La contribución del fallo es $L^{-1/40+o(1)}$.

## 2. Una ruta larga próxima al frente

Fijemos $L$ suficientemente grande y $e=\pm1$. Al hacer crecer el entero $N$ existe con probabilidad tendiente a uno un camino desde cero hasta tiempo $NL$ con
$$
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}
 |X(kL+u)-X(kL)-eu|\le \mu NL,\qquad
 W-jNL\ge -\omega NL .
 \tag{34}
$$
Podemos pedir cualquier $\omega>0$ después de fijar $L$. Para verlo imponemos el destino entero más próximo a $e(1-\mu/10)NL$. Su dirección está en el interior a $L$ fijo. El premio se consigue por (10) al hacer crecer $N$, con la hipótesis sobre la forma. Verificamos la primera desigualdad de modo que admita la optimización.

Para una lista determinista de posiciones $x_k$ en los cortes $kL$, sea $U_k$ el supremo, en $0\le u\le L$, del alcance en sentido $e$ en tiempo $u$ desde $x_k$ menos $u$. Sea $V_k$ el supremo análogo del alcance retrospectivo desde $x_{k+1}$ en el sentido opuesto menos la duración retrospectiva. Por 001 §1 cada alcance es un proceso de Poisson de tasa uno en la duración. Los dos máximos son no negativos y las parejas independientes por losas a lista fija. No se necesita independencia dentro de una pareja. Para ambos,
$$
       \mathbb P(U_k>x)\le\exp[-c\min(x^2/L,x)]\quad(x>0)
$$
por la martingala exponencial de Poisson, deteniéndola en el primer cruce y tomando parámetro $\min(x/(2L),1/2)$. Al retroceder en un instante de salto se usa el alcance con los anillos estrictamente posteriores o su límite mayor, lo que conserva la cota. Integrar esta cola y aplicar Cauchy da $\mathbb E e^{\theta(U_k+V_k)}\le C\exp(C\theta^2 L)$ para $0<\theta<c_0$. Se puede completar el cuadrado en la parte hasta $L$ y sumar la exponencial en el resto.

Salvo error exponencial en $NL$, toda ruta desde cero tiene a lo sumo $DNL$ saltos por el conteo de listas. Hay a lo sumo $[C_D(1+L)]^N$ listas con $x_0=0$ y variación total a lo sumo $DNL$ por composiciones con signos. Con $\theta$ múltiplo pequeño de $\mu$, Chernoff y unión muestran que en todas esas listas
$$
            \sum_{k=0}^{N-1}(U_k+V_k)\le \mu NL/10
$$
con probabilidad tendiente a uno, pues $\mu^2 L=L^{1/2}$ domina $\log(1+L)$. Para cualquier camino con esa lista, si $D_k=e(x_{k+1}-x_k)-L$ y $f(u)=e(X(kL+u)-x_k)-u$, entonces $D_k-V_k\le f(u)\le U_k$ y $D_k\le U_k$. Así $\sup|f|\le2U_k+V_k-D_k$ y $-\sum D_k\le\mu NL/10+1$ para el destino impuesto. Se obtiene (34).

## 3. La ubicación elegida en cada losa

Demostraremos que, uniformemente en el centro $z$ y cualquiera de los dos signos, para todo $L$ suficientemente grande,
$$
 \mathbb P\{\text{no hay camino en } |X(u)-eu-z|\le 4w
                  \text{ con } Z\ge-\epsilon\sqrt L\}<\epsilon .
 \tag{35}
$$
Supongamos lo contrario a un $L$ grande. Entonces para cualquier centro de una tira de radio $2w$ y el mismo signo la probabilidad de fallo es al menos $\epsilon$, por inclusión tras traslación entera.

Para una ruta de (34) sigamos $y_k=X(kL)-ekL$ mediante $z_k=w n_k$, $n_0=0$. Si $|y_k-z_{k-1}|\le w$ conservamos el centro, y si no tomamos el múltiplo de $w$ más próximo a $y_k$. Se tiene $|y_k-z_k|\le w$ en todo corte. Entre dos cambios consecutivos se acumuló más de $w/2$ de variación de $y_k$, y el salto del centro es a lo sumo esa variación más $w$. Esto incluye el primer cambio. Por tanto
$$
       \sum_{k=1}^{N}|n_k-n_{k-1}|\le 3rN,\qquad
               r=\mu L/w=L^{-3/20}.
$$
A excepción de un conjunto $E$ de a lo sumo $rN$ losas, la ruta se mantiene dentro de la tira de radio $2w$ centrada en $e kL+z_k$ al usar tiempo relativo. En efecto bastan las losas donde el supremo en (34) no supera $w$. El número de pares de listas y conjuntos $E$ es a lo sumo
$$
      2^a\binom{N+a}{N}\sum_{l\le rN}\binom Nl,\qquad
                    a=\lfloor 3rN\rfloor .
$$
Su tasa logarítmica superior por losa al crecer $N$ es $O(r\log(1/r))=o(\epsilon^2)$ al crecer $L$.

Para una lista fija la probabilidad de tener menos de $\epsilon N/2$ fallos de sus tiras de radio $2w$ es a lo sumo $\exp(-c\epsilon N)$ por independencia y Chernoff. Para un par fijo de lista y conjunto tomemos los $Y_k$ de (33) en las losas ordinarias y de (32) en las de $E$, restringiendo en estas últimas sólo el destino al intervalo de radio $w$ centrado en $e(k+1)L+z_{k+1}$. Son independientes entre losas y
$$
       \log\mathbb E e^{\sum_k Y_k}
              \le N[o(\epsilon^2)+O(r\log L)]=N o(\epsilon^2).
$$
Con $L$ suficientemente grande, la probabilidad de que $\sum_kY_k>\epsilon^2 N/8$ es por tanto $\le e^{-\epsilon^2N/16}$. Ambas cotas permiten la unión sobre las listas y los conjuntos cuando $N\to\infty$. Así, con probabilidad tendiente a uno toda ruta desde cero con el desvío de (34) pierde al menos $\epsilon\sqrt L$ en al menos $\epsilon N/4$ losas ordinarias y sus ganancias positivas totales no exceden $\epsilon^2 N\sqrt L/8$. Esto contradice (34) con $\omega=\epsilon^2/(16\sqrt L)$. Queda probado (35).

## 4. Regreso al origen y varianza

Para $T$ suficientemente grande elegimos $L$ real por $2L+3L^{19/20}=T$. Usamos en orden un conector de duración $d$, una tira de velocidad uno de duración $L$ centrada en cero al comenzar, un conector de duración $d$, una tira de velocidad menos uno de duración $L$ centrada en $L$ al comenzar, y un último conector de duración $d$ al origen. El primer conector sale del origen. En los tres conectores los desplazamientos requeridos son a lo sumo $8w$, menores que $d/2$ para $L$ grande. Por (10) a error $\epsilon\sqrt L$ todas las conexiones entre filas posibles de los extremos indicados se obtienen salvo error menor que toda potencia de $L^{-1}$. La unión es polinómica y $(\epsilon\sqrt L)^2/d=L^{0.048}$. Por (35) se logra
$$
       \mathbb P\{B_T< jT-5\epsilon\sqrt L\}\le 3\epsilon .
$$
En efecto el camino concatenado parte de la semilla en cero, permitida en el plano. De (9), por integración con truncación por uno, $\|B_T-jT\|_2\le C\sqrt{T\log(\mathrm e+T)}$. Por Cauchy en el fallo y por $b(T)\le jT$,
$$
 \mathbb E|B_T-jT|\le 2\mathbb E(jT-B_T)^+
            \le C\sqrt T\,T^{-1/2000}\sqrt{\log(\mathrm e+T)} .
$$
Finalmente (8) da $\|B_T-b(T)\|_4\le C\sqrt T$. Interpolando la primera norma centrada, a lo sumo el doble de la anterior, con esa cuarta norma,
$$
 \operatorname{Var}B_T
 \le C T^{1-1/3000}\log^{1/3}(\mathrm e+T)
 \le C' T^{1-1/5000},\qquad T\ge2 .
 \tag{36}
$$
El argumento utiliza la constancia en direcciones interiores **arbitrariamente próximas** al borde, con el límite en $N$ a $L$ fijo. No fija un terminal en el propio frente ni necesita un control uniforme de (10) al aproximarse a él.
