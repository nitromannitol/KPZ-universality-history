# Desviaciones logarítmicas simultáneas en la pendiente efectiva

**13 de diciembre de 2026.** La potencia arbitrariamente pequeña de [74, (3)] se puede sustituir por la potencia $2/3$ del logaritmo, manteniendo el fallo de orden arbitrario. Usamos [87] para obtener una estimación de probabilidad pequeña en una sola ventana y una amplificación por subbandas disjuntas. Se evita multiplicar una pérdida de discretización en cada generación.

## 1. Las dos cotas

Fijemos $\nu,P\ge1$, $0<c<C$, $A>0$. Tomemos las visitas completas $D_m=K_m^{\rm raw}$ de [44, §2] en $1\le m\le\ell^\nu$ filas consecutivas con índices y puntas en una ventana de radio $\ell^P$. Se puede trasladar la ventana por un origen determinista. Sean $\Lambda=\log(2+\ell)$ y $s_m(\lambda)=\sqrt\lambda\,m^{1/3}$. En un evento de probabilidad al menos $1-O_A(\ell^{-A})$, simultáneamente para todas las bandas y las puntas reales $u,v$ con $\lambda=(v-u)/m\in[c\ell,C\ell]$,
$$
         |D_m(u,v)-m g(\lambda)|
                     \le C_A \Lambda^{2/3}s_m(\lambda) .          \tag{1}
$$
Los valores son crudos, con extremos cerrados, y la estimación implica viabilidad. También vale para las alturas de OSBD en esas $m$ columnas, con todos los perfiles de [59, §1] y las perturbaciones de tiempos de [87, §1] con un $B_0$ fijo, dejando intacto el centro. Para el libre de Poisson y para la referencia browniana con deriva uno se usa $a(\lambda)=\lambda+2\sqrt\lambda$ en lugar de $g$ y las puntas nominales.

Empezamos por visitas. Basta probarlo para puntas enteras en la ventana ampliada en dos unidades y en pendientes $[c\ell/2,2C\ell]$, ajustando las constantes. En efecto por inclusión se redondea por los dos lados y $m g$ varía en $O(1)$ por [57, (2)]. Esta convención de ampliación se usará tácitamente, llamando de nuevo $c,C$ a los límites para las puntas enteras. La constante genérica $C_A$ puede depender también de los demás parámetros fijos.

## 2. Una caja determinista con las dos puntas móviles

Pongamos $b=1/100$. Para $m\le\ell^b$ basta [44, (4a), (6c)] en una pareja de puntas enteras, usando en el primer sumando de (6c) $C_{A'}\Lambda^{2/3}$ como $K_{\log}$ por la cola $\exp(-c' h^{3/2})$ allí indicada. El costo $C_A m^2\Lambda+C m\ell^{31/100}$ es $o(s_m(\lambda))$. Como $m<\lceil\lambda^{1/50}\rceil$ para $\ell$ grande, el centro de base es $a$ y $m|g(\lambda)-a(\lambda)|=o(s_m(\lambda))$ por [57, (1)]. Tomamos $A'$ tan grande como exija la unión polinómica.

Para las bandas más largas utilizaremos el siguiente hecho. Sea $d$ una altura entre $\ell^{b/2}$ y $\ell^\nu$ con una banda determinista y puntas centrales deterministas $u_*,v_*$ con $\theta=(v_*-u_*)/d\in[c\ell/4,4C\ell]$. Definimos
$$
 W_d(u',v')=\frac{D_d(u',v')-d g(\theta')}{s_d(\theta')},
                      \qquad \theta'=(v'-u')/d .
$$
Para ciertas constantes $\alpha>0$ y $B_0'>0$ independientes de $A$, si $w_d(\theta)=2\theta d^{2/3}$, se cumple
$$
    \Pr\left\{\sup_{\max(|u'-u_*|,|v'-v_*|)\le w_d(\theta)}
                       |W_d(u',v')|>B_0'\Lambda^{2/3}\right\}
                          \le\ell^{-\alpha}.                     \tag{2}
$$
En efecto los cocientes $\theta'/\theta=1+O(d^{-1/3})$ se mantienen cerca de uno. Por [64, (2)] con $H>\nu+1$ el paso del centro en $W_d$ a la tangente en $\theta$ cuesta $O(s_d(\theta))$ en crudo. En [87, (1)] tomamos $K=d$, parámetro de tamaño $\theta$ y grado $\nu+1$, trasladando el origen a la punta izquierda central y al nivel anterior a la banda. Con tiempos del campo $0,1$ y posiciones en $[-1,1]$ se obtiene la comparación uniforme con el paisaje salvo probabilidad $O(d^{-\alpha_0})$ para algún $\alpha_0>0$. El supremo del paisaje en ese compacto tiene cola $C'\exp(-c' h^{3/2})$ a nivel $h\ge1$ por [87, (5) y §6]. Esto da (2), reduciendo $\alpha$ si hace falta. Cada evento de la izquierda está determinado por las filas de su propia banda. Por ejemplo se expresa con las listas de marcas y las puntas en la ventana acotada, en la completación como en [58, §5]. No se usa independencia de acoplamientos auxiliares.

## 3. Extraer muchas bandas independientes

Sea $D$ fijo tal que haya a lo sumo $\ell^D$ elecciones enteras de la banda raíz y sus dos puntas. Fijemos un entero $p$ con $\alpha p/2>A+D+1$. Usaremos un $\eta>0$ tan pequeño que
$$
          1000\eta<\min(\alpha,b/4).
$$
Trabajamos en el evento de [74, (3)–(4)] con exponente $\eta$ y $\kappa=b/4$ en una ventana de grado algo mayor y pendientes efectivas entre $c\ell/4$ y $4C\ell$. La probabilidad descartada es $O_A(\ell^{-A})$. En ese evento cada $|W_d|$ en el rango de pendientes es a lo sumo $C'\ell^\eta$.

Consideremos una raíz de altura $m\ge\ell^b$, con $\lambda=(v-u)/m$ como en §1, y el árbol determinista de sus mitades redondeadas, hasta profundidad
$$
                    h=\lfloor 24\eta\log\ell\rfloor .
$$
Las alturas de los nodos son $\ge m2^{-h}-1\ge m\ell^{-18\eta}\ge\ell^{b/2}$ para $\ell$ grande. Asignamos los tiempos a todos los bordes del árbol de una de dos maneras.

* Para estudiar la desviación positiva, fijamos cualquier óptimo de la raíz y cortes admisibles entre sus filas. Cada subtramo es óptimo por [44, (2)]. En todo borde de fila que se usa, a distancia $r$ del inicial, el tiempo difiere de $u+r\lambda$ a lo sumo en $C'\ell^\eta w_m(\lambda)$ por [74, (4)], pues cada prefijo no vacío tiene al menos $\ell^{b/2}$ filas.
* Para la desviación negativa tomamos los tiempos exactos $u+r\lambda$.

Por tanto la pendiente efectiva de cada nodo difiere relativamente de $\lambda$ en $O(\ell^{19\eta}m^{-1/3})=o(1)$ y (3) de [74] se aplica a todos ellos. Para un nodo sea $Z$ la parte positiva de $W_d$ en el primer caso y la parte negativa en el segundo. Si $Z_1,Z_2$ son las correspondientes cantidades en sus dos hijos, se tiene
$$
                         Z\le 0.81(Z_1+Z_2).                     \tag{3}
$$
En efecto en el primer caso la suma de los dos centros es a lo sumo el centro del padre por concavidad. En el segundo caso los centros se suman exactamente y el óptimo del padre es al menos la suma a ese corte. Las razones de las escalas de los hijos a la del padre son $2^{-1/3}+o(1)$.

Supongamos $Z>B\Lambda^{2/3}$ en la raíz con $B=10^p B_0'$. En cada nodo retenido con $Z>t$ retenemos un hijo a umbral $1.10t$ si alguno lo supera, y en caso contrario los dos a umbral $t/10$. En efecto $1.20\cdot0.81<1$ en (3). Continuamos dividiendo una hoja a la vez hasta tener $p$ hojas. Antes de ese instante hay menos de $p$ bifurcaciones en todo el árbol retenido. No se puede alcanzar profundidad $h$ con esa restricción puesto que el umbral sería al menos
$$
                 10^{-p} B\Lambda^{2/3}(1.10)^{h-p}
                                       > C'\ell^\eta
$$
para $\ell$ grande. Así se obtienen $p$ hojas disjuntas en filas y en todas ellas $Z>B_0'\Lambda^{2/3}$. No se ha usado independencia para hojas escogidas a partir del óptimo.

## 4. Precio de la selección y otras leyes

Para cada raíz y nodo deterministas de altura $d$ usamos alrededor de las dos puntas de la recta la malla de paso $w_d(\lambda)/4$ en cada argumento, hasta distancia $C'\ell^\eta w_m(\lambda)+w_d(\lambda)$. Hay a lo sumo $C''\ell^{13\eta}$ elecciones por argumento, pues $m/d\le\ell^{18\eta}$. En cada pareja central la pendiente $\theta$ es $(1+o(1))\lambda$, así que las ventanas de (2) cubren todas las puntas del nodo que se admitieron. El número de nodos es $\le 2^{h+1}$. Para $\ell$ grande tenemos a lo sumo $\ell^{50\eta}$ ensayos de (2) por raíz, antes de conocer los relojes.

Por §3 en caso de una desviación en la raíz hay $p$ de esos ensayos en bandas disjuntas en filas con el evento de (2). Para cada tal lista determinista la probabilidad es a lo sumo $\ell^{-\alpha p}$ por independencia, sin condicionar en [74] ni en el árbol retenido. La unión total cuesta a lo sumo
$$
            \ell^{D+(50\eta-\alpha)p}\le\ell^{-A-1}.
$$
Junto con las excepciones ya descontadas, esto prueba (1).

Para OSBD se usa [61, (1)] entre intervalos abiertos y cerrados que encierran las perturbaciones y el intervalo nominal, como en [164, §4]. Se agrega a lo sumo $C_A\Lambda$ en crudo. Para el libre de Poisson en la base se omite (4a) de [44]. Para $m\ge\ell^b$ basta aplicar [113, (1)] con $t=v-u$ en cada pareja entera. La traslación entre la primera partícula y la primera parte de la forma da un error de una unidad y, a nivel $C_{A'}\Lambda^{2/3}$, el mínimo de esa cota es el término de potencia $3/2$. Para la referencia browniana se usa la misma estimación en el origen de [44, §4] que se utilizó en la base. Al pasar de puntas enteras a reales se prolonga el camino hasta puntas exteriores o desde puntas interiores, con costo $O_A(\sqrt\Lambda)$ en las dos filas extremas por reflexión y unión polinómica. Para ambas leyes la variación del centro cuesta $O(1)$ en el rango comparable. En todos los casos la unión se hace antes de la selección de las puntas.
