# 073 · Corredores verticales adaptados a la forma

14 de diciembre de 2026, versión 1. BD lateral en $\mathbb Z$, ley ordinaria de tasa uno, tiempo fijo. Usamos 001 v2 §1, 002 v2 §§1,4, 003b v2 §2, 009 v2, 010 v2 introducción, 012 v2 §§1,4, 013 v2 §3, 062 v1, 064 v1 y 072 v1. Desarrollamos las etapas de apertura de la adenda A del dictamen de 062. El nuevo centrado (441) permite trabajar a una escala menor si se retira el coste de unir sobre tiempos de salida.

## 1. Resultados para el modelo original

Sean $v_0=v(0)$ y $G_T$ la lectura en cero del plano o el premio de semilla desde cero hasta cero, con acceso por permanencia. Pongamos
$$
        \ell(t)=\log(2+t),\qquad B(t)=\sqrt{t/\ell(t)},\qquad
                   e(t)=(t/\ell(t))^{2/3}.
$$
Para $T\ge2$, $x\ge0$,
$$
   \mathbb P\{G_T\le v_0T-x\}
           \le C\exp\{-d\min(x,(x/B(T))^4)\}.
 \tag{452}
$$
También en (373)–(375), (378), (388)–(389) y (393) se puede reemplazar la escala de error de 062 y 064 por $e$. En particular para $0\le x\le v_0 T$ y $R_T$ la edad de la última marca de cero, igual a $T$ si no la hubo,
$$
 \begin{aligned}
   \log\mathbb P\{G_T\le v_0T-x\}&=-x/v_0+O(e(T)),\\
     \|R_T-x/v_0\|_{a\mid G_T\le v_0T-x}&\le C_a e(T)
                                      \qquad(1\le a<\infty).
 \end{aligned}
 \tag{453}
$$
Se incluye el extremo $x=v_0 T$. Estas afirmaciones no requieren separar el caso de una posible cara horizontal de la forma.


## 2. Salir de un intervalo a tiempo libre

Pongamos $\Delta(d)=v_0-g(d)$ para $0\le d\le1$. Es convexa y continua, $\Delta(0)=\Delta'(0)=0$, $\Delta(1)>0$. Para $s$ grande definamos $d_s$ por $\Delta(d_s)=B(s)/s$, con raíz única porque la función crece estrictamente a partir de cualquier nivel positivo. Sean $Q_s=s d_s$ y $q_s=B(s)/Q_s$. Por monotonía de $\Delta(d)/d$, para $s_0\le l\le s$,
$$
 \frac{l}{s}\le \frac{Q_l}{Q_s}\le\frac{B(l)}{B(s)},\qquad
     q_s\to0,\qquad 0\le s(v(\pm q_s)-v_0)\le B(s).
 \tag{454}
$$
En efecto $d_l\ge d_s$ y $q_l\ge q_s$. El límite se sigue de la derivada en cero si $d_s\to0$ y es inmediato en el otro caso. En la dualidad, si $|d|\ge d_s$ se tiene $\Delta(|d|)\ge q_s |d|$, y en el resto $q_s|d|\le B(s)/s$.

Fijemos $\epsilon>0$ con $[-4\epsilon,4\epsilon]\subset\mathcal I$, $4\epsilon<1$ y
$$
          I_\epsilon-\epsilon\log10>9/10,\qquad
              I_\epsilon=1-\epsilon+\epsilon\log\epsilon .
$$
Para $l$ grande, $|y-x|\le 4\epsilon Q_l$ y $a_0\le a\le l^{1/5}$, se tiene
$$
  \mathbb P\{H_{0,l}(x,y)<v_0 l-a B(l)/4\}\le C e^{-d a^2}.
 \tag{455}
$$
El centro difiere de la media con piso a lo sumo en $C B(l)$ por (454) y (441), y se usa (74) con exponente $1/5$, eligiendo $a_0$ grande. Se añade la falta de acceso, exponencial por (10).


En ese rango la probabilidad de que **alguna** ruta entre los extremos de premio al menos $v_0 l-a B(l)/4$ salga de $[x-a Q_l,x+a Q_l]$ satisface
$$
                         \mathbb P(\text{salida})\le C e^{-d a^2}.
 \tag{456}
$$
Para probarlo, para cada signo fijamos $z=x\pm(\lfloor a Q_l\rfloor+1)$ y el precio $r=\pm q_l$ correspondiente. La ruta que llega a $z$ pasa un intervalo de tiempo allí, pues los saltos ocurren en tiempos distintos y $z$ no es el destino. Se la puede cortar en un instante diádico $u$ relativo a $[0,l]$ en que ocupa $z$. Por tanto una de las dos cantidades
$$
 H_{0,u}(x,z)+r(z-x)-u v_0,\qquad
 H_{u,l}(z,y)-(l-u)v_0
$$
supera $a B(l)/3$, ya que su suma domina $3a B(l)/4$.

Primero en una malla diádica finita, paramos en el primer éxito del primer tipo en tiempo creciente o, para estimar el segundo tipo por separado, en el primer éxito en tiempo decreciente. En ambos casos prolongamos por un circuito en $z$ durante el intervalo restante de longitud $b$. Este circuito usa relojes frescos y con probabilidad condicional al menos $1/2$ cobra $\ge b v_0-C B(l)$ por (441), (74) y monotonía de $B$, ampliando la constante para $b\le2$. En la segunda prueba se pega el circuito antes del sufijo. El primer éxito prolongado da $W_l(r;z)\ge l v_0+(a/3-C)B(l)$ y el segundo da lo mismo para $W_l(0;y)$. Por (454) las medias son a lo sumo $l v_0+B(l)$. (71) con exponente $1/5$ da (456) en cada malla con las mismas constantes. Tomamos la unión creciente de mallas. No se multiplicó el error por el número de posibles tiempos de salida.


## 3. Exponente negativo para el premio en una franja

En duración $s$ grande y $|y-x|\le\epsilon Q_s$ sea $X$ el premio entre esos puntos en el intervalo fijo de radio $A Q_s$ centrado en $x$, con piso cero a la lectura. Para $A$ fijo grande y $b_0>0$ pequeño,
$$
        \log\mathbb E e^{-b X}\le -b s v_0+C b B(s)
                     \qquad (0\le b\le b_0/B(s)).
 \tag{457}
$$
La falta de acceso restringido cuesta $\le e^{-I_\epsilon s}$ por el recorrido monótono, que requiere a lo sumo $\epsilon s$ pasos de esperas exponenciales.

En cortes arbitrarios de la duración original usamos los sitios más próximos a la interpolación lineal entre los extremos, con regla fija en los empates. En cada pieza de duración $l\ge l_0$ el desplazamiento tiene módulo $\le1+\epsilon(l/s) Q_s\le2\epsilon Q_l$ por (454), y su intervalo de radio $(A-2)Q_l$ centrado en la partida cabe en el fijo. Sea $D_l=(l v_0-X_l)^+$ para la lectura en el intervalo fijo entre los extremos de la pieza. Verificamos que
$$
                       \|D_l\|_6\le C B(l).
$$
Para $z_0\le z\le l^{1/5}$ partimos la pieza en $k=\lceil z\rceil$ partes de duración $u=l/k$. Aplicamos (455) y (456) en cada una con $a=\sqrt z$. A $l$ grande tenemos $a\le u^{1/5}$ y por (454)
$$
      \frac{B(u)}{B(l)}\le\frac2{\sqrt k},\qquad
                 a Q_u\le 2 Q_l.
$$
La banda de cada parte cabe en el intervalo fijo tomando por ejemplo $A=10$. En el éxito concatenamos y se pierde $\le k a B(u)/4\le z B(l)$. El fallo cuesta $C k e^{-d z}$. A partir del último umbral se usa esa probabilidad y $D_l\le v_0 l$ para la sexta norma. Se cubre el rango acotado de $l$ aumentando la constante.


Por bisección se sigue $\mathbb E e^{b_0 D_l/B(l)}\le2$ para todas las piezas, con $b_0$ fijo pequeño. Para $l$ grande $B(l/2)/B(l)\le4/5$. Si la cota vale para las hijas, al reducir el exponente según esa razón se obtiene en cada una un momento $\le1+C b_0$. Se aplica $e^v-1\le v e^v$ para $v\ge0$ y Hölder con exponentes $6,6/5$, pues $(4/5)(6/5)<1$. Cuando ambas tienen acceso los déficits se suman como mayorante. Si falla alguna se usa $v_0l$ en la madre. Por el acceso monótono en cada hija y la independencia entre las dos mitades, el momento de la madre queda acotado por
$$
             (1+C b_0)^2+C e^{-d l+b_0 v_0 l/B(l)}\le2 .
$$
Se elige primero el umbral de $l$ grande y después $b_0$ pequeño para cubrir también las longitudes iniciales acotadas. Por convexidad del logaritmo del momento entre cero y $b_0/B(s)$ se obtiene (457).

## 4. Abrir y cerrar las familias de caminos

Sea $Y(t)$ el premio de la semirrecta positiva de 062 §2. Se permite esperar en cero sin cobro, pasar a uno en una marca de uno y acabar en uno sin volver a cero, con piso cero si no hubo acceso. Para $0\le p\le3/(4v_0)$ construiremos caminos para obtener
$$
      \log\mathbb E e^{-pY(t)}
         \le -p v_0 t+C\left(1+p B(t)+p^{4/3} e(t)\right).
 \tag{458}
$$
Fijemos duraciones $s_j=4^j$ para $j\ge j_0$ con $j_0$ grande fijo. Sea $N_j$ la menor potencia de dos mayor o igual a
$$
             \max\{1,C_0 p B(s_j)\}
$$
con $C_0$ tan grande que $2p/N_j\le b_0/B(s_j)$. Los cocientes $N_j/N_{j-1}$ son uno o dos. En cada nivel tomemos
$$
      x_{j,i}=\lfloor M i Q_{s_j}\rfloor,\qquad 1\le i\le N_j ,
$$
con $M>100(A+1)$.


En la etapa $j>j_0$ se conecta cada $x_{j,i}$ con el sitio del nivel anterior de índice $\lceil i N_{j-1}/N_j\rceil$. Se usan $k_j=K N_j$ bloques de duración nominal $s_j$, interpolando linealmente entre los sitios y redondeando en los cortes. Al principio las conexiones van del padre al hijo, y cerca del final se usa el orden de sitios contrario. El desplazamiento en cada bloque se acota por $M N_j Q_{s_j}/k_j+2\le\epsilon Q_{s_j}$ con $K$ entero grande y $j_0$ grande. Las cajas de radio $A Q_{s_j}$ se centran en los sitios de partida en el sentido cronológico. Son positivas e independientes dentro de cada paridad de $i$ en una losa fresca. En efecto $Q_{s_{j-1}}\ge Q_{s_j}/4$ por (454) y dos índices de la misma paridad tienen padres distintos. La distancia al cero y las separaciones a lo largo de la interpolación son al menos $M Q_{s_j}/4-3$.

Se explora la primera familia en tiempo creciente y la última desde el final en tiempo decreciente. Se computan siempre los premios en su orden cronológico. En un bloque nominal fresco ($s=s_j$, $N=N_j$), si hay acceso restringido en todas las cajas, sea $Z$ el promedio de los $N$ premios y $V=0$. De fallar algún acceso se pone $Z=0$ para todo el bloque, se espera en los sitios de comienzo de la exploración y se hacen en una prolongación fresca las conexiones por los recorridos monótonos en el sentido explorado. Se toma por $V$ el máximo de las duraciones necesarias y se completa con esperas. En la exploración retrospectiva la prolongación precede cronológicamente al bloque nominal. Cada salto hacia atrás usa la marca de la columna que se deja y la espera en el bloque descartado se hace en el destino. El máximo de duraciones es una parada en la filtración de los relojes explorados.


Con $\sigma=9/10$ y $\mathcal F$ la información anterior a este bloque en la exploración, por Markov fuerte,
$$
 \begin{aligned}
     \mathbb E(e^{\sigma V}\mid\mathcal F)&\le 1+C e^{-d s},\\
     \mathbb E(e^{-p Z+p v_0 V}\mid\mathcal F)
                 &\le\exp(-p v_0 s+C p B(s)+C e^{-d s}).
 \end{aligned}
 \tag{459}
$$
En efecto el fallo cuesta $\le N e^{-I_\epsilon s}$ y, dado el bloque fallido, cada recorrido toma a lo sumo $\epsilon s$ esperas exponenciales. Una suma acota el máximo de las exponenciales de las duraciones. Así $\mathbb E({\bf1}_{\rm fallo}e^{\sigma V}\mid\mathcal F)\le N^2 e^{-(I_\epsilon-\epsilon\log10)s}\le C e^{-9s/10}$. En el éxito se retira el indicador para acotar por el momento de los premios con piso. Cauchy entre las dos paridades e independencia dentro de cada una dan el producto de las raíces de los momentos en (457) a parámetro $2p/N$. El resultado es $\le e^{-p v_0s+C p B(s)}$. Como $p v_0\le3/4$ se absorbe el término de fallo en (459).

## 5. Suma e intervalo central

Sea $J$ el mayor nivel tal que $D=\sum_{j_0<j\le J} k_j s_j\le t/20$. Para $t$ grande según las constantes fijas existe con $J>j_0$ uniformemente en $p$. Entonces
$$
 \begin{aligned}
    t&\asymp N_J s_J\asymp s_J+p s_J B(s_J),\\
    \sum_{j_0<j\le J} k_j B(s_j)&\le C N_J B(s_J).
 \end{aligned}
$$
Se usa el crecimiento geométrico de $s_j$ y $B(s_j)$ y el cociente acotado de los $N_j$.


La primera familia comienza con el acceso monótono de cero al último centro del nivel $j_0$, con espera desde que se alcance cada centro anterior para las rutas correspondientes. La segunda comienza en la exploración regresiva por el acceso desde uno a los mismos centros. Estos tiempos de preparación tienen momentos a parámetro $\sigma$ acotados uniformemente por el número fijo máximo de sitios del nivel inicial. Se explora primero la familia de la ida. Dado lo expuesto se construye la del final hacia atrás con los relojes restantes. Se prolongan ambas con auxiliares si se agota la zona fresca, sin consultar dos veces la misma región y reservando la marca de una parada al tramo explorado que la usó. Es la aplicación sucesiva de Markov fuerte de 062 §2. En el éxito siguiente sólo se usan los relojes originales.

Sean $V_*$ la suma de las dos preparaciones y todas las prolongaciones $V$, y $Z_*$ la suma de los $Z$ de ambas familias. Iterando (459), por $\sum_j k_j e^{-d s_j}\le C$,
$$
 \begin{aligned}
        \mathbb E e^{\sigma V_*}&\le C,\\
        \mathbb E e^{-p Z_*+p v_0 V_*}
                   &\le C\exp(-2D p v_0+C p N_J B(s_J)).
 \end{aligned}
 \tag{460}
$$
En el éxito $V_*\le17t/20$ queda un intervalo central de duración $b=t-2D-V_*\ge t/20$, de relojes ordinarios dado lo expuesto. Partimos en $\lceil b/s_J\rceil$ piezas iguales de duración $s'\in[s_J/2,s_J]$, pues $s_J\le D$. En cada pieza tomamos circuitos en los centros del nivel $J$ con radio $A Q_{s'}$. Hay acceso y las cajas son disjuntas dentro de cada pieza por (454). Sea $Z_c$ la suma de los promedios por pieza. Condicionalmente en los exteriores, por (457) con $p/N_J\le b_0/B(s')$,
$$
         \mathbb E(e^{-p Z_c}\mid\text{exteriores})
                    \le \exp(-p v_0 b+C p\,t B(s_J)/s_J).
$$


Delante y detrás de cada circuito central se pegan sus conexiones y las de sus antecesores. Todas las rutas son válidas para $Y(t)$. Al promediar con pesos iguales, los centros de cada nivel $j$ reciben peso $1/N_j$. Las reparaciones se cuentan con premio cero. Por tanto $Y(t)\ge Z_*+Z_c$ en el éxito. En el fallo se usa $Y(t)\ge0$ y su probabilidad $\le C e^{-153t/200}$ por (460). Dado que $153/200>3/4$, combinando las cotas se obtiene
$$
    \mathbb E e^{-pY(t)}
            \le C\exp(-p v_0 t+C p\,t B(s_J)/s_J).
$$
Como $\ell(s_J)\asymp\ell(t)$, si $t\asymp s_J$ el último coste es $O(p B(t))$. Si $t\asymp p s_J B(s_J)$ es $O(p^{4/3} e(t))$ por sustitución. Esto prueba (458), también a duraciones acotadas por no negatividad.

## 6. La marca final

Como en 062 §3 las dos semirrectas independientes llegan a la marca de cero en el tiempo $T-u$, dado $R_T=u<T$. Cada una da el premio de (458) y se usa su promedio como cota inferior, cubriendo el piso con la permanencia en cero. Para $0\le\lambda v_0\le3/2$, por (458) con $p=\lambda/2$,
$$
    \log\mathbb E(e^{-\lambda G_T}\mid R_T=u)
     \le -\lambda v_0(T-u)+C(1+\lambda B(T)+\lambda^{4/3} e(T)).
 \tag{461}
$$
Esto vale también en el átomo $u=T$. Con $\lambda v_0\le3/4$, se tiene $\mathbb E e^{\lambda v_0 R_T}\le4$. Para $x\ge C_1 B(T)$ usamos Markov con $\lambda=c_1\min(1,x^3/B(T)^4)$. La elección de $C_1$ grande y $c_1$ pequeño permite absorber $C(\lambda B(T)+\lambda^{4/3} e(T))\le\lambda x/2$. En el rango restante basta aumentar la constante de (452).


En todo el rango de (461) el error es $O(e(T))$. Por tanto el cálculo de 062 §§3–4 con $\mathbb E e^{R_T}=1+T$ y la separación a precio $3/(2v_0)$ se aplica con esta escala y da (453). Para el premio de actualización $D_t$ de 064 se usa (461) en la versión con última marca impuesta a tiempo $t$, que es exactamente la comparación con las dos semirrectas de duración $t$. En (388) se integra como en 064 §2 usando $C e(t)\le C'(1+e(m))+(t-m/v_0)/4$ para $t\ge m/v_0$. Se sigue (393) de (373) mejorada como en 064 §4.
