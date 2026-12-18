# 05 · Gradientes y orígenes de las listas óptimas

## 1. Cambiar la fecha inicial

En adelante los precios varían en compactos de $(-r_*,r_*)$ y las velocidades en compactos de $(-1,1)$, salvo indicación contraria. Se puede ampliar ligeramente cada compacto, incluso varias veces, fijando primero esas ampliaciones. Las constantes pueden depender de ellas. Todas las velocidades de apoyo de los precios del compacto están en un mismo compacto interior por (4.10) y satisfacen $R(c)=r$.

**Lema 8.** En la recta a toda edad determinista y en el equilibrio $\nu^r$, para cada $\delta>0$,
$$
 \mathbb P\{\exists m\in\mathbb Z:
     |h_{i+m}-h_i+rm|>\delta |m|+x\}\le C_\delta e^{-d_\delta x},
                   \qquad i\in\mathbb Z,\quad x\ge0 .
 \tag{5.1}
$$
En particular hay un momento exponencial uniforme para un gradiente.

Para una arista y fecha fijas denotemos por $Y_s^p$ el gradiente que se obtiene iniciando la recta de precio $p$ una duración $s$ antes. Si $p>q$, sea $A=v(p)+v(q)-2v((p+q)/2)$. Para $1\le s\le S$ y $sA\ge C$,
$$
     \mathbb P(Y_S^q>Y_s^p)\le C(1+S)^C\exp(-d s^2 A^2/S).
 \tag{5.2}
$$
Elegimos óptimas desde $q$ al extremo izquierdo y desde $p$ al derecho. Sean $k_q,k_p$ los desplazamientos en el último tramo de largo $s$ y $w_q,w_p$ los premios en él. Con $e=sA/10$ y $m=(p+q)/2$, salvo el fallo indicado,
$$
 \begin{aligned}
  w_q+q k_q&\ge s v(q)-2e,\qquad w_p+p k_p\ge s v(p)-e,\\
                    w_z+m k_z&\le s v(m)+e \qquad(z=q,p).
 \end{aligned}
$$
Para la primera cota se resta al piso en tiempo $S$ el techo a tiempo $S-s$ en todos los sitios de corte a distancia $\le 4S+2$, por (1.10) y el alcance. Se usan la misma tolerancia y (1.10) en la losa final para las otras tres cotas. Así $(p-q)(k_p-k_q)/2\ge sA-5e$, y $k_p-k_q>1$. Las dos listas se encuentran en esa losa y el intercambio de continuaciones prueba $Y_S^q\le Y_s^p$.

Reducimos $\delta$ si hace falta y tomamos $p_j=r+\delta/(4(j+1))$ y $s_j=n B^{\beta_j}$, con $j\ge0$, $\beta_j=(3/2)^j$, $n\ge1$. Para $p=p_j,\ q=p_{j+1}$ y $h=p-q$, por (2.1) dos precios de $[q,p]$ separados al menos $h/2$ tienen sus apoyos separados al menos $\exp(-C h^{-1/\gamma})$. Integrando $v'(p-z)-v'(q+z)$ en $[0,h/2]$, con ese piso en el primer cuarto de $[0,h]$, resulta
$$
       A\ge (h/4)\exp(-C h^{-1/\gamma})\ge B^{-\beta_j/16}
$$
al fijar $B$ suficientemente grande. Para $s=s_j$ y $s_j\le S\le s_{j+1}$ el fallo en (5.2) queda bajo $C\exp(-d n B^{\beta_j/3})$.


Sea $m\ne0$ y escojamos $n=\lceil x+|m|\rceil$. Si la edad $u$ es $\ge s_0$, por estas comparaciones sucesivas hasta $S=u$ y el orden en precio a edad igual, en las $|m|$ aristas el gradiente está dominado por el de precio $p_0$ a edad $s_0$, salvo fallo $C|m|e^{-dn}$. Si $u<s_0$ conservamos la recta original. En ambos casos la suma de los gradientes dominantes tiene media $\le(r+\delta/4)|m|$ y exceso sobre la media de tamaño $x+\delta|m|/2$ con probabilidad $\le C_\delta e^{-d_\delta n}$, por (1.9) para los dos extremos. Se refleja para el otro sentido y se suma en $m$. El paso al equilibrio usa (3.3) para los eventos abiertos de exceso estricto. Esto prueba el lema.

## 2. Una semilla y dos precios exteriores

Para los extremos de una arista a distancia $\le Dt+1$ de la semilla, $0<D<1$, su gradiente $\eta_i^{\rm sem}$ a edad $t$ cumple
$$
                  \eta_i^{-p}\le \eta_i^{\rm sem}\le\eta_i^{p},
                       \qquad R(D)<p<r_* ,
 \tag{5.3}
$$
con acceso a ambos sitios y salvo fallo $\le C e^{-dt}$. Aquí $p$ está fijo y las constantes pueden depender de su separación de $R(D)$. Los perfiles comparados usan los mismos relojes. En efecto, desde el precio $p$ los orígenes óptimos al sitio derecho están a la izquierda de la semilla o en ella, salvo fallo de esa magnitud. Un origen más a la derecha tiene desplazamiento $\le Dt+1$. Para $R(D)<p'<p$ se tiene $v(p)-v(p')>(p-p')D$ por el orden de los apoyos. Aplicar el techo a precio $p'$ y el piso a precio $p$ en (1.10) descarta ese desplazamiento. Usamos el alcance para el acceso, el cruce para la comparación y reflexión para la otra cota. En particular
$$
      \mathbb E|H^+_{0,t}(x,i-1)-H^+_{0,t}(x,i)|\le C_D ,
 \tag{5.4}
$$
por (1.6) y Cauchy con (1.2) en el fallo.

También dispondremos de inversión en la otra punta. Si hay última marca de $y$ a fecha $b\in(0,t]$, con $\widehat H$ en las marcas de $(0,b)$ en orden temporal inverso,
$$
       H_{0,t}(x,y)=\max_{|z-x|\le1}
                 \{\widehat H_{0,b}(y,z)+\mathbf1_{\{z=x\}}\}.
 \tag{5.5}
$$
Toda óptima accesible usa esa última marca. Invertir la lista, retirando la última, conserva los cobros entre marcas sucesivas. Sólo falta el vínculo con la partida, precisamente la restricción y el pago indicados. También vale con lista restante vacía. Condicionalmente en $b$ ese ambiente tiene la ley ordinaria en duración $b$, por la parada al explorar desde $t$ hacia atrás. Sin última marca sólo se accede desde $y$ con premio cero.

## 3. Energía de los indicadores de nivel

**Proposición 9.** En la evolución desde la recta, desde su redondeo de fase uniforme o desde $\nu^r$, sea $I_y$ el menor antepasado óptimo en el corte $a\ge0$ hacia el destino $y$ en $b=a+s$. Entonces para $s\ge1$
$$
            \mathbb P\{I_y\ne I_{y+1}\}\le C s^{-1/3}.
 \tag{5.6}
$$
Vale lo mismo para los mayores. La regla extrema se usa en común. A cada corte se elige el origen extremo entre los que dan la altura a partir del perfil efectivo en ese corte. Por el orden de §1.1, coincidir en un corte posterior implica coincidir en los anteriores, pues para obtener el extremo en un corte anterior basta continuar desde el extremo posterior con la misma regla.


Empecemos por las dos entradas enteras con $y=0$. Escribamos $G=h_0(b)-h_1(b)$, $Y_l=\mathbf1_{\{G\ge l\}}$ para $l\in\mathbb Z$ y $\mathcal G_u$ para los relojes de $(u,b]$. Con $D_{k,u}$ la diferencia por añadir una marca en $(k,u)$, sea $q_{k,l}(u)=\mathbb E[D_{k,u}Y_l\mid\mathcal G_u]$. Para $m=a+s/2$,
$$
   \int_a^m\mathbb E\sum_{k,l}q_{k,l}(u)^2\,du
        \le\sum_l\mathbb E\operatorname{Var}(Y_l\mid\mathcal G_m)
        =\tfrac12\mathbb E|G-G'|\le C .
 \tag{5.7}
$$
Aquí se toman pasados condicionalmente independientes dado $\mathcal G_m$. La igualdad cuenta los niveles cruzados y basta el primer momento por (1.6), el redondeo con error acotado y (5.1).

En una caja finita se restringe el perfil efectivo al tiempo $a$ y se omiten los vecinos externos. Al revelar las marcas en orden inverso de $m$ a $a$, la esperanza condicional de cada indicador es una martingala. Salta en cada marca en la proyección indicada para la caja, pues promedia el prefijo independiente, incluida la entrada. Entre marcas es diferenciable con derivada acotada por dos veces el tamaño de la caja por la serie de Poisson del prefijo. La esperanza de la suma de cuadrados de saltos es el segundo momento del incremento total, acotado por la varianza condicional promediada. En efecto basta sumar incrementos cuadrados en particiones deterministas, usar ortogonalidad y pasar al límite con dominación por el cuadrado de la variación total, acotada por el número de marcas más una constante. Por (1.5) resulta la integral para ese nivel. Las proyecciones se pueden tomar respecto de todo el futuro pues el exterior es independiente. Hay estabilización por conos, también con la inserción fija. Usamos convergencia en segunda media de los indicadores y de las proyecciones, Fatou en la integral y suma en los niveles.

Elegimos $u\in(a,m)$ determinista con energía instantánea $\le C/s$. Sea $t=b-u$ y elijamos $0<D_0<D<1$ con $R(D_0)>\max_K|r|$ para el compacto $K$ de precios. Salvo fallo $Ce^{-ds}$ los orígenes ganadores en $u$ están en $J=[-Dt,Dt]\cap\mathbb Z$ y desde todo $J$ se accede a ambos destinos. En efecto, una oferta hacia $y=0,1$ de desplazamiento $k\ge D_0t$ tiene premio más $rk$ a lo sumo $W_t(p;y)-(p-r)D_0t$, leyendo la losa final con $\max_K|r|<p<R(D_0)$. La brecha $(p-r)D_0-v(p)+v(r)$ es uniformemente positiva por convexidad y el orden de los apoyos. Se aplica (1.10), se refleja y se prueba el desplazamiento entero más próximo a $ct$ con $R(c)=r$ por (1.11). El error de entrada, por (5.1) y el redondeo acotado, puede exigirse menor que una fracción de la brecha por $t$ hasta distancia $2t$ con fallo exponencial. El acceso y los desplazamientos más largos se tratan por los alcances.


Condicionamos en $\mathcal G_u$ e imponemos sólo los accesos desde $J$. La lista
$$
            L_k=H_{u,b}(k,0)-H_{u,b}(k,1),\qquad k\in J,
$$
es entera no creciente. Insertar en $k$ reemplaza la pareja terminal por su máximo coordenado con la oferta desde $k$ incrementada en $a_k(u)\ge1$. La diferencia queda entre $G$ y $L_k$. Por ello $D_{k,u}Y_l$ es no negativa si $L_k\ge l$ y no positiva si $L_k<l$. El signo está fijado por el futuro y
$$
      |q_{k,l}(u)|=\mathbb E[|D_{k,u}Y_l|\mid\mathcal G_u].
 \tag{5.8}
$$

Si en $u$ los dos mínimos elegidos son $k<j$ en $J$, el primero pierde estrictamente en el segundo destino. Así $L_k>G\ge L_j$ e insertar en $k$ hace subir la diferencia a $\min(G+a_k(u),L_k)\ge G+1$. Para los máximos se tiene $L_k\ge G>L_j$ e insertar en $j$ la baja en al menos uno. En ambos casos hay un nivel testigo $l$, respectivamente $G+1$ o $G$, con $L_k\ge l>L_j$.

Fijemos $M\ge1$ entero. Para cada nivel con descenso de $L$ a través de él, marquemos los pares de ese nivel y los sitios de $J$ a distancia $\le M$ de la arista del descenso. Fuera del acceso no marcamos ninguno. Por (5.4) el número esperado de pares es $\le C M$ y se deciden sólo con el futuro. Si $j-k\le M$ está incluido el par testigo. La distancia entre los orígenes elegidos tiene media uno por traslación, orden e integrabilidad del alcance. Por Markov para las distancias largas y, para los pares marcados, (5.8) y Cauchy sobre probabilidad y conteo, la probabilidad de orígenes distintos queda bajo
$$
         C e^{-ds}+1/M+C\sqrt{M/s}.
$$
Se toma $M=\lceil s^{1/3}\rceil$.

Por último, la evolución redondeada es exactamente $\lfloor U+h_i^r(u)\rfloor$ por la integralidad de los premios. Todo óptimo real sigue siendo óptimo redondeado. Si los mínimos y los máximos redondeados son comunes a los dos destinos en $a$, ambos extremos acceden a ambos destinos con igual diferencia de premios. Por (1.4) y el cruce, en todo el intervalo entre ellos hay ambos accesos y la misma diferencia. Los óptimos reales para uno u otro destino están en ese intervalo, donde ambos problemas difieren sólo en una constante. Sus conjuntos de orígenes coinciden. La unión de los dos fallos redondeados prueba (5.6).
