# 051 · Módulo logarítmico para la pendiente de la forma

14 de diciembre de 2026, versión 1. BD lateral clásico en la recta, tasa uno. Relojes ordinarios para los cruces. Usamos 001 v2 §1, 002 v2 §§1–4, 003 v1 §§1–6 y 003b v2 §§1–2. En las consecuencias añadimos 025 v2, 040 v1 §§3–4 y 042 v1. Desarrollamos la adenda A de la revisión de 045. La mejora consiste en extender los tiempos libres de los cruces aprovechando la pequeña variación de las pendientes en todo el intervalo de direcciones que se estudia.

## 1. Afirmación de la corona

Aquí $R(c)=-g'(c)$ y $\mu=dR$ en el espacio de **direcciones**, como en 003b. Sea $I$ un compacto de $(-1,1)$ con un ligero margen aún interior. Para $c\in I$ escribimos $B(c,x)=[c-x,c+x]$. Se obtienen uniformemente para alguna $\gamma>0$ y $x,y\in I$, $x\ne y$,
$$
       |R(x)-R(y)|\le C [\log(\mathrm e+1/|x-y|)]^{-\gamma}.
 \tag{302}
$$
No se pide (168). La proposición local que probaremos, con $\epsilon>0$ uniforme y $\rho>0$ suficientemente pequeño, es
$$
 \begin{aligned}
   d_0&=\rho^{1000},\qquad
   m=\tfrac12\mu(B(c,d_0)),\qquad
   b=\mu(B(c,\rho)\setminus B(c,d_0)),\\
             m\ge\rho^{1/10000}&\quad\Longrightarrow\quad b\ge\epsilon m .
 \end{aligned}
 \tag{303}
$$
Supongamos lo contrario a lo largo de una sucesión con $\rho\downarrow0$, $m$ por encima del umbral y $b=o(m)$. Ponemos $r_\pm=R(c\pm d_0)$, $r_0=(r_++r_-)/2$, de modo que $r_\pm=r_0\pm m$ por 003b. Estas pendientes quedan acotadas uniformemente. Para una ruta de posición $X$ sea $y(u)=X(u)-cu$, y para duración $\tau$ y premio $W$ usemos el centro de 003,
$$
                    Z_r=W-g(c)\tau+r\,\Delta y .
$$
Es válido (14) para $r\in[r_-,r_+]$. En particular el cambio al centro $v(r)\tau$ del premio inclinado cuesta $\le C d_0\tau$. Por el orden de las pendientes y su variación en la corona,
$$
 \begin{aligned}
    g(c+\xi z)&\ge g(c)-r_\xi\,\xi z-b z\qquad
                              (\xi=\pm1,\ 0\le z\le\rho),\\
    |g(c+z)-g(c)+r_0z|&\le(m+b)|z|\qquad(|z|\le\rho).
 \end{aligned}
 \tag{304}
$$
Se integra la derivada en el semieje correspondiente y en la primera desigualdad se aprovecha su orden en el intervalo interior.

## 2. Excesos a tiempos fijos

Para $\rho^{-6}\le s\le\rho^{-80}$ y $0<t\le10s^3$, en un tubo fijo de radio transversal $8s$, para cada signo,
$$
     \mathbb P\{\exists\text{ cruce del intervalo fijo de duración }t
              \text{ dentro del tubo con }Z_{r_\xi}>ms/1000\}=o(1)
 \tag{305}
$$
uniformemente en el rango indicado. Los sitios inicial y final son libres. Basta la unión de los dos fallos para el precio medio.

Si hubiera una probabilidad acotada por abajo por $p>0$ a lo largo de una subsucesión, se usa la construcción de 003b §1 con $M=\lceil\rho^{-1/10}\rceil$ traslados enteros del tubo a centros transversales a distancia a lo sumo uno de $-\xi 30ks$, $1\le k\le M$, comenzando en tiempo cero. El primer éxito $K$, con valor cero en fallo total, satisface $\mathbb E K\le1/p$ y $\mathbb P(K=0)\le e^{-pM}$ por independencia. Se conecta la salida del tubo exitoso al sitio más próximo a $c(t+d)$ a tiempo $t+d$ con $d=\rho^{-2}s$. El desplazamiento transversal de conexión tiene signo $\xi$ y módulo $\le C K s\le \rho d$. Se piden para todos los posibles sitios de salida simultáneamente el acceso y un premio al menos igual al de la forma menos $ms/4000$. Por (10) el fallo es menor que cualquier potencia de $\rho$, pues hay a lo sumo una potencia de $\rho^{-1}$ de opciones y $m^2s^2/d\ge \rho^{-4+2/10000}$. Por (304) la pérdida del conector así elegido a precio $r_\xi$ es $\le ms/4000+C b K s$. Su segundo término tiene media $o(ms)$. En el fallo de réplica o conexión la permanencia da pérdida a lo sumo $C(t+d)$ en el premio inclinado libre. Como $d_0(t+d)=o(ms)$, se contradice la cota de media $m_{r_\xi}(t+d)\le(t+d)v(r_\xi)$ de 002 §1. Esto prueba (305).

## 3. Tiempo de cruce raro y mallas

Fijamos $q_0>0$ pequeño con $30(4q_0)^{1/10}<1$ como en 003 §6. Para $s$ diádico en el rango de §2 sea $N(s)$ el primer entero positivo $t$ en que la probabilidad de un cruce contenido en $|y|\le3s$ con $Z_{r_0}\ge-ms$ es $\le q_0$. Se tiene $s<N(s)\le s^3$ por la prueba de (17) con $\sigma=m$. Para el extremo inferior se permanece en cero hasta tiempos $c_1 m s$, $c_1$ pequeño, y para el resto hasta $s$ se usa (10) con tolerancia $c_2 m t$, puesto que $m^3 s$ crece como una potencia al menos. Los frentes desde cero aseguran el confinamiento. Para el extremo superior se agregan en el tubo a duración $s^3$ relojes de tasa $(m+2)s^{-2}$, con segundo momento de densidad uniformemente acotado. Cada testigo elegido antes de esa adición gana por permanencia una Poisson de media $(m+2)s$. Por Cauchy y (305) la probabilidad del cruce original es $o(1)$, suficiente para la elección de $q_0$.

Minimizamos $N(s)/s^4$ en el rango diádico y ponemos $n=N(s)$. Por (18), $s\ge2^{-1/4}\rho^{-20}$ y $N(2^{-j}s)\ge2^{-4j}n$ en las subescalas del rango. Tomamos $3n\le2^h<6n$, $s_j=2^{-j}s$, $l_j=2^{h-5j}$ y $j_*=\max\{j:l_j\ge s^{9/10}\}$. Entonces
$$
   j_*\to\infty,\quad 2^{j_*}\le C s^{21/50},\quad
        s_{j_*}\ge C^{-1}s^{29/50}\ge \rho^{-6}.
$$
Para $J$ grande **fijo** y $J\le j\le j_*$ se tiene $l_j<2^{-4j}n\le N(s_j)$. Los tiempos de las mallas son enteros.

## 4. Conectores de coste proporcional a la pendiente

Fijemos constantes $A_1,A_2>0$. Consideremos un intervalo de extremos enteros cuya duración $t$ satisface
$$
          \min(s_j,s^{9/10})\le t\le A_1(j+1)s_j/\rho ,
$$
y sitios en sus dos extremos de coordenadas transversales $y_0,y_1$, con $|y_i-z|\le A_2(j+1)s_j$ y $|y_1-y_0|\le\rho t$. Salvo un fallo menor que toda potencia de $\rho$ se pueden unir con una trayectoria que cumple
$$
 \begin{aligned}
           \min_{\xi=\pm1}Z_{r_\xi}&\ge-C m(j+1)s_j,\\
                         |y(u)-z|&\le C(j+1)s_j
                          \quad\text{en todo el recorrido}.
 \end{aligned}
 \tag{306}
$$
En efecto, tomemos un óptimo del premio de semilla. Por (10) con tolerancia $\min(t,m s_j)$ y la segunda línea de (304) tenemos acceso y $Z_{r_0}\ge-C m(j+1)s_j$. El exponente de la cola en (10) es al menos una constante por $\min(t,m^2\rho s_j/(j+1))$, que crece al menos como una potencia de $\rho^{-1}$ por §3. Cambiar a cualquiera de los signos cuesta a lo sumo $m|y_1-y_0|$.

Para el confinamiento, impongamos en cada corte entero que el premio de todo prefijo y sufijo a cualquiera de los dos precios sea a lo sumo $m s_j+C d_0t$, en la convención de §1. Basta considerar sitios de corte a distancia $\le3t$ del primer sitio, por los frentes de Poisson desde él. Por (14) y (9) en el destino de cada tramo la probabilidad de fallo para cada posición, duración positiva entera y signo es menor que toda potencia, pues en el exponente se puede usar $c_1\min(m^2s_j^2/t,m s_j)$. Las duraciones cero no plantean coste y la unión es polinómica. En el corte de coordenada $y'$ se usa $r_+$ para el prefijo y $r_-$ para el sufijo, obteniendo
$$
             Z_{r_0}\le 2m s_j+2C d_0t-m(2y'-y_0-y_1).
$$
Intercambiando los dos signos obtenemos el otro sentido de la cota de $y'$. Por el piso ya probado para el óptimo y $d_0t=o(m s_j)$ resulta la segunda línea de (306) a tiempos enteros. Entre ellos basta controlar todos los alcances de la siguiente unidad desde cada posición posible de corte por $s_j$, con un coste menor que toda potencia aun tras la unión, y sumar uno por el movimiento de la referencia. La prueba de (306) admite por unión cualquier colección determinista de opciones de cardinal polinómico en $\rho^{-1}$.

## 5. Tiempos elegidos en el ambiente

Tomemos las mallas de pasos $l_j$ sobre $[-2^{h+1},3\cdot 2^h]$, $J\le j\le j_*$. En cada intervalo de cada malla queremos conectar **todos** los pares de extremos con $|y_0|,|y_1|\le6s$ y $|y_1-y_0|\le2$ con pérdida para ambos signos $\le C m(j+1)s_j$ y desvío desde $y_0$ a lo sumo $C(j+1)s_j$. Afirmamos que se puede pedir todo ello con fallo total menor que $q_0/4$.

Fijemos $M_j=\lceil A(j+1)\rceil$ y $\lambda_j=\lceil B(j+1)s_j/\rho\rceil$, con $A$ grande según $q_0$, luego $B$ grande según $A$. Si $l_j\le 2\lambda_j$, aplicamos (306) directamente con $z=y_0$ y $t=l_j$. En efecto $\rho l_j>2$ y se respetan los límites de §4. La cantidad de opciones de extremos y tiempos es polinómica.

Si $l_j>2\lambda_j$, agrupamos los pares según el múltiplo $z$ de $s_j$ más próximo a $y_0$. En la duración central $l_j-2\lambda_j$ se prueban $M_j$ copias del cruce de §3 en tubos de radio $3s_j$ con centros a distancia a lo sumo uno de $z+8k s_j$, $1\le k\le M_j$. Se trasladan los tiempos y se eligen traslaciones espaciales enteras. Los tubos son disjuntos y la duración entera positiva es $<N(s_j)$. Cada ensayo tiene probabilidad $>q_0$ de éxito. Sólo se requiere un ensayo exitoso por grupo de pares y su premio a los dos signos vale al menos $-7m s_j$. Hay a lo sumo $C 2^{5j}$ intervalos y $C 2^j$ centros en el nivel. La suma de fallos de todos los ensayos de un grupo, unida sobre los grupos, cuesta a lo sumo
$$
                   C\sum_{j\ge J}2^{6j}(1-q_0)^{M_j}.
$$
Se elige $A$ para convergencia y $J$ para que esta cola sea menor que $q_0/8$. Los dos conectores de duración $\lambda_j$ hacia los extremos del ganador cumplen $|y_1'-y_0'|\le(8M_j+10)s_j\le\rho\lambda_j$ en sus respectivos pares de coordenadas. Por tanto valen las cotas de (306) con centro $z$ para ambos, pidiéndolas simultáneamente antes de elegir el ganador. Todos los ensayos de conexión y del caso corto son polinomialmente muchos y añaden menos que $q_0/8$ al fallo. Esto prueba la afirmación con constante $C$ independiente del nivel inicial $J$.

Ahora en la caja de (19) de 003 consideremos un subintervalo con un cruce de exceso $m s/4$ a alguno de los signos. Podemos trasladar la caja para que esté en $[0,3n]$ y $|y|\le4s$. Prolongamos los dos extremos hacia fuera siguiendo 003 §4. Primero se redondea a tiempo entero por espera y se va hasta un múltiplo de $l_{j_*}$ a distancia entre $l_{j_*}$ y $2l_{j_*}$ del tiempo entero, con sitio de la transversal original redondeado al entero más próximo. Se pueden usar las conexiones monótonas de ese apartado, simultáneamente por los frentes y el margen en la dirección $c$. Su pérdida y desvío cuestan $O(s^{9/10})=o(ms)$, con fallo $o(1)$. Se continúa hasta un múltiplo de $l_J$ usando a lo sumo 31 intervalos de cada nivel $j>J$, redondeando en cada nodo a la transversal original. Los dos sitios de cada paso están dentro del rango de la afirmación anterior. La pérdida total por lado no supera
$$
              O(s^{9/10})+31 C m s\sum_{j>J}(j+1)2^{-j}.
$$
Para la desviación vale la misma cuenta sin el factor $m$ en la suma, con error acotado por los redondeos. Tomamos $J$ aún mayor, fijo, de modo que la pérdida conjunta sea menor que $ms/8$ y que ambas extensiones se mantengan en radio $8s$. Se agrega a lo sumo $l_J+3l_{j_*}<n/2$ de tiempo por lado. Se obtendría entonces un exceso $>ms/1000$ para una de las $O(2^{10J})$ parejas de tiempos fijos de esa malla y duración $\le4n$. Por (305) el coste de la unión final es $o(1)$ **después** de fijar $J$. Concluimos que (19), con umbral $ms/4$, tiene probabilidad $\le q_0$.

## 6. Contradicción, módulo y tasas verticales

Podemos aplicar exactamente 003 §§5–6 con $h_*=ms/4$. El suceso de cada caja, cruce de su intervalo central con $Z_{r_0}\ge-4h_*$ o exceso a algún precio en un subintervalo, tiene probabilidad $\le2q_0$ por §§3 y 5. Las prolongaciones de §5 se usaron sólo para acotar probabilidades. El certificado del exceso sólo utiliza las marcas del recorrido original. Una salida transversal da cambio de premio $m|\Delta y|\ge ms$ al precio de signo favorable y una salida temporal cubre el intervalo central. Entre marcas $Z_{r_0}$ decrece por (14), con saltos de tamaño acotado por $1+|r_0|<h_*$. Así, para $M$ etapas completas y un resto, obtener premio mayor que $-M h_*$ exige, a $M$ grande, al menos $l=\lfloor M/10\rfloor$ certificados disjuntos. Con los mismos $15^M 2^{M+l}$ códigos de 003 y probabilidad por código a lo sumo $(2q_0)^l$, la suma sobre $M\ge T/(2n)-1$ tiende a cero para el horizonte auxiliar $T\to\infty$ a parámetros fijos. Se contradice (10) al sitio más próximo a $cT$ como allí. Queda probado (303).

Para $\rho_0$ fijo pequeño, $\rho_{j+1}=\rho_j^{1000}$ y $M_j=\mu(B(c,\rho_j))$, (303) da
$$
        M_{j+1}\le\max\{2\rho_j^{1/10000},(1+\epsilon/2)^{-1}M_j\}.
$$
El primer término decrece más rápido que cualquier geométrica y $M_0$ está uniformemente acotado. Luego $M_j\le C (1+\epsilon/2)^{-j}$. Para $|x-y|\le\rho_0$ elegimos $c=x$ y el mayor $j$ con $\rho_j\ge|x-y|$. Como $\log(1/|x-y|)\le1000^{j+1}\log(1/\rho_0)$, resulta (302) con $\gamma=\log(1+\epsilon/2)/\log 1000$. Los demás pares se cubren por compacidad.

En particular fijando un entorno de la vertical, para $h>0$ suficientemente pequeño,
$$
    v(h)-v(0)\ge (h/2)\exp(-C h^{-1/\gamma}),\qquad
                  \psi(T^{-1/2})\le C'\ell(T)^{-\gamma}.
 \tag{307}
$$
En efecto tomemos $d=\exp(-C h^{-1/\gamma})$ con $C$ grande para que $R(d)\le h/2$ por (302) y $R(0)=0$. Entonces $\Delta(d)=v(0)-g(d)\le dR(d)$ y basta el apoyo $v(h)\ge g(d)+hd$. Para la segunda cota, con la función inversa de 040 §3, tomamos $h=A\ell(T)^{-\gamma}$ con $A$ fijo grande, de modo que el primer piso supere $T^{-1/2}$ para $T$ grande. Así (243) y el error de (250) y (252) en vertical admiten un coste por sitio o unidad de tiempo $\le C\ell(T)^{-\gamma}$. En (140) se puede tomar $d=n^{-1/2}$ para $n$ grande, dando en compactos interiores de pendientes, incluso el cero,
$$
       \left\|\max_{k\le n}|S_k^r|\right\|_p
                        \le C_p n\,\ell(n)^{-\gamma}\qquad(p\ge1).
 \tag{308}
$$
El ahorro en (308) es logarítmico. No se obtuvo una contracción al pasar de $\rho$ a una fracción fija suya. En (305) se usó $d_0t=o(ms)$ hasta tiempos de orden $s^3$ y para los conectores se usó $\rho s_j m^2$ grande. Esa combinación todavía separa las escalas por potencias distintas.
