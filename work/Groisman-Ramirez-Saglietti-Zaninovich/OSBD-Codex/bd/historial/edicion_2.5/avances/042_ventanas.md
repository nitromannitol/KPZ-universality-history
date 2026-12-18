# 042 · Ventanas locales de espacio y tiempo

14 de diciembre de 2026, versión 1. BD lateral de tasa uno en la recta, relojes ordinarios comunes para todo el núcleo con sus incrementos en intervalos $(p,q]$. Se desarrolla la adenda a la revisión de 040. Se utilizan 001 v2 §§1–2, 007 v2 §§1–3, 038 v1 §1 y 040 v1 §§2–4. La identidad con la evolución de dos perfiles se extiende de las coordenadas de un rectángulo a todas las lecturas de dos ventanas temporales enteras, sin discretizar los instantes de observación.

## 1. El plano en una ventana

Sean $B_T=h_0(T)$ en la evolución plana y $J$ un intervalo de enteros con $0\in J$. Para todo $T$ suficientemente grande y $b\ge0$ hay un acoplamiento con una altura $g$ de gradientes de equilibrio $\nu^0$, iniciada con $g_0(0)=0$, tal que salvo probabilidad
$$
                       C(|J|+b)\,\psi(T^{-1/2})
 \tag{250}
$$
se cumple simultáneamente
$$
            h_j(T+s)-B_T=g_j(s)-g_0(0),\qquad
                             j\in J,\quad 0\le s\le b .
 \tag{251}
$$
El término derecho se observa bajo el muestreo estacionario ordinario. El acoplamiento no exige independencia de $B_T$.

En efecto se evoluciona la entrada plana junto a la estacionaria desde el tiempo inicial y se reancla esta última en cero al tiempo $T$. Se usan los mismos relojes posteriores. Para afectar a algún sitio de $J$ en los tiempos requeridos un sitio a tiempo $T$ debe ser antepasado posible de $J$ a tiempo $T+b$, por espera al final. La envolvente de esos antepasados contiene a $J$ y tiene tamaño esperado $\le |J|+2b$ por los alcances de Poisson desde las dos puntas. Para alcanzar un interior desde la izquierda se debe pasar por la punta izquierda, donde se podría esperar, y análogamente a la derecha. Este intervalo es independiente de los perfiles a tiempo $T$. Por (243) e integridad, la unión sobre sus aristas cuesta (250). Si no falla, ambos perfiles coinciden allí salvo una constante, preservada en los sitios y tiempos en cuestión por composición de máximos.

En particular toda la trayectoria de los incrementos $B_{T+s}-B_T$ hasta $b=o(1/\psi(T^{-1/2}))$ se aproxima en variación total por la corriente a pendiente cero. El argumento da igualmente para una recta redondeada con fase uniforme a pendiente $r$ el coste $C(|J|+b)\delta_0$ con cualquiera de las elecciones de 040 §3. Para una recta real sin redondear a pendiente no entera, (242) controla la distancia en primera media y no permite por sí sola afirmar coincidencia.

## 2. Una pareja de ventanas para el núcleo

Conservamos en adelante los dos regímenes de 040 §3 para $r,c,T,B_0,\delta_0,Q_0$. Sean $x_0,y_0$ enteros con $|y_0-x_0-cT|\le1$, $I,J$ intervalos de enteros que los contienen respectivamente, y $a,b\ge0$ con $a+b\le T/2$. Hay un acoplamiento con dos evoluciones de alturas $f,g$ estacionarias en gradientes, independientes entre sí, de pendientes $-r,r$ respectivamente. Se inicia cada una con su ancla fija y se conservan los niveles durante su evolución. Para $0\le p\le a$ y $T-b\le q\le T$ pongamos
$$
       A_x(p)=(\mathcal B f((a-p)-))_x,\qquad
       D_y(q)=g_y(q-T+b).
$$
Usamos $f(0-)=f(0)$. En la primera ventana se usan los relojes invertidos de $(0,a]$ y en la segunda los directos de $(T-b,T]$. Salvo probabilidad
$$
                     C(|I|+|J|+a+b)\delta_0 ,
 \tag{252}
$$
hay acceso y se cumple simultáneamente para esos tiempos y todos los $x\in I$, $y\in J$
$$
 \begin{aligned}
      H_{p,q}(x,y)-H_{0,T}(x_0,y_0)
          &= A_x(p)-A_{x_0}(0)+D_y(q)-D_{y_0}(T).
 \end{aligned}
 \tag{253}
$$
Entonces se cumple lo mismo para $H^+$. La izquierda utiliza el núcleo de una sola realización, con el origen elegido en el tiempo $p$ y lectura en $q$. El límite izquierdo del proceso invertido omite la marca en $p$ cuando se elige ese instante.

## 3. El intervalo central

Pongamos $s=T-a-b\ge T/2$. Los parámetros de (244) para duración $s$ pueden elegirse con $B'_0\in[B_0/2,B_0]$, $\delta'_0\le2\delta_0$ y $Q'_0\ge Q_0/4$. En el régimen incondicional se toma $B'_0=\sqrt s$. En el otro se recalculan $h',B'$ para el mismo $M$, como en 040 §3. Se tiene $h'\ge h$, $B/2\le B'\le B$ por monotonía de las expresiones en ese rango a $T$ grande. Si $B'>\sqrt s$ se usa $\sqrt s$, entre $B/2$ y $B$, y si no se usa $B'$. En ambos casos el nivel para las raíces es $\le2B_0/T$, de donde por convexidad se obtiene lo afirmado.

Fijemos $i_0=x_0+\lfloor ca\rfloor$ y $j_0=i_0+\lfloor cs\rfloor$. A tiempo $a$ tomemos el intervalo centrado en $i_0$ mínimo que incluye todos los sitios alcanzables desde $I$ a tiempo cero. A tiempo $T-b$ tomemos el intervalo centrado en $j_0$ mínimo que incluye todos los antepasados posibles de $J$ a tiempo $T$. Por espera inicial o final incluyen los sitios de corte de todas las rutas requeridas, y sólo dependen de las ventanas exteriores. Sus radios $R_1,R_2$ satisfacen
$$
                   \mathbb E(1+R_1+R_2)\le C(|I|+|J|+a+b).
$$
En efecto los alcances hacia adelante desde las dos puntas de $I$ controlan los dos extremos del primer conjunto por espera antes de cruzar cada punta, y hacia atrás desde las de $J$ controlan los del segundo conjunto como en §1. Los desplazamientos de los centros respecto de $x_0,y_0$ son a lo sumo $a+1,b+3$.

Apliquemos al núcleo $H_{a,T-b}$ el acoplamiento de (244) con centros $i_0,j_0$. Es el mismo acoplamiento para todos los radios pues las entradas auxiliares frescas en el centro de esa losa y los relojes de su evolución son independientes de las ventanas exteriores, y los intervalos sólo afectan a las aristas donde se prueba la igualdad. Si los radios exceden el margen espacial permitido se declara fallo. En ese caso $C(1+R_1+R_2)\delta_0\ge1$ con $C$ grande por $Q'_0\ge Q_0/4$ y $Q_0\delta_0=B_0\ge1$. En el resto se paga a lo sumo la misma cota condicional en las ventanas exteriores por (244). La esperanza da (252).

En el éxito hay una constante aleatoria común $L_0$ tal que en esos dos intervalos
$$
                   H_{a,T-b}(i,j)=L_0+(\mathcal B f(0))_i+g_j(0)
$$
con las leyes independientes de gradientes indicadas. Por composición y las definiciones de los intervalos, para todos los tiempos de §2 la lectura se separa en $L_0$ y la suma
$$
 \max_i\{H_{p,a}(x,i)+(\mathcal B f(0))_i\}
          +\max_j\{g_j(0)+H_{T-b,q}(j,y)\}.
$$
Los máximos sólo usan sitios en los intervalos del corte y siempre hay alguna pareja por espera. Por (220) y evolución directa resultan $A_x(p)$ y $D_y(q)$. Esto se verifica por sublistas en los conos finitos incluso para extremos de tiempo móviles con las convenciones laterales de §2. Restar la lectura del ancla da (253). Los perfiles iniciales se pueden anclar en cero sin cambiar sus diferencias y son conjuntamente independientes de los relojes exteriores. Como las dos ventanas son disjuntas y los dos perfiles independientes, también son independientes las dos evoluciones.

El resultado da la ley de todas las diferencias en las ventanas en variación total cuando (252) tiende a cero. Para la vertical se puede usar sin hipótesis $\delta_0=\psi(T^{-1/2})$. Las duraciones en (250) y (252) se eligen antes de observar el ambiente. Dentro de ellas la simultaneidad permite leer también tiempos elegidos en función de las marcas.
