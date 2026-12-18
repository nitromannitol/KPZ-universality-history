# 02 · Variación de las pendientes de apoyo

## 1. La masa de un intervalo de direcciones

El primer problema geométrico es impedir que un intervalo grande de precios sostenga la misma dirección, incluso con un pequeño error. La idea es medir el tiempo hasta que un camino confinado empieza a perder premio. Una corrección por precio penaliza un desplazamiento lateral en uno de los dos sentidos. Si hay dos precios muy separados que casi sostienen la misma dirección, perderíamos premio tanto al salir de la franja como al quedarnos en ella, en contradicción con (1.11). Se requiere una estimación para intervalos de tiempo elegidos por el camino.

**Proposición 3.** La función $g$ es de clase $C^1$ en $(-1,1)$. Para cada compacto interior hay $C,\gamma>0$ tales que, para dos direcciones distintas del compacto,
$$
             |g'(x)-g'(y)|\le C[\log(\mathrm e+1/|x-y|)]^{-\gamma}.
 \tag{2.1}
$$
No se requiere variación previa de $g$.

Definamos $R=-g'_+$ por derivada derecha y $\nu=dR$. La función $R$ es no decreciente, continua por la derecha y localmente acotada. Los precios que realizan el mínimo de (1.8) en $c$ son los apoyos de $-g$ en $c$, es decir, $[R(c-),R(c)]$. Para $c$ en el compacto y $\rho>0$ pequeño pongamos
$$
  I_a=[c-a,c+a],\qquad d_0=\rho^{200},\qquad
     2m=\nu(I_{d_0}),\qquad b=\nu(I_\rho\setminus I_{d_0}).
$$
Probaremos con $\epsilon>0$ uniforme que
$$
                    m\ge\rho\quad\Longrightarrow\quad b\ge\epsilon m .
 \tag{2.2}
$$
Esto basta. Para $\rho_{k+1}=\rho_k^{200}$ desde $\rho_0$ pequeño, la masa del intervalo de radio $\rho_{k+1}$ es a lo sumo el máximo entre $2\rho_k$ y la del intervalo de radio $\rho_k$ multiplicada por $\lambda=(1+\epsilon/2)^{-1}<1$. Luego la masa a radio $\rho_k$ es $\le C\lambda^k$ ya que $\sup_k\rho_k\lambda^{-k}<\infty$. No hay átomos y, para $\rho_{k+1}<|x-y|\le\rho_k$, tomando $c=x$ se obtiene (2.1) con $\gamma=\log(1/\lambda)/\log 200$. El resto se cubre por compacidad.

Supongamos que (2.2) falla en una sucesión con $\rho\downarrow0$, $m\ge\rho$ y $b=o(m)$. Sean $r_-=R((c-d_0)-)$, $r_+=R(c+d_0)$ y $r_0$ su punto medio. Así $r_\pm=r_0\pm m$. Estos precios están en un compacto fijo. Por apoyo en los extremos del intervalo pequeño y convexidad en $r$, y luego por integración de la derivada con el orden de $R$,
$$
 \begin{aligned}
  0\le v(r)-rc-g(c)&\le C d_0,\qquad r_-\le r\le r_+,\\
  g(c+\xi z)&\ge g(c)-r_\xi\,\xi z-bz,\qquad 0\le z\le\rho,\quad \xi=\pm1 .
 \end{aligned}
 \tag{2.3}
$$
Usaremos la coordenada transversal $y(u)=X(u)-cu$ para el sitio $X(u)$ de una lista. El premio corregido de un tramo de duración $t$ y premio $W$ es
$$
                  Z_r=W-tg(c)+r\,\Delta y .
$$
Es aditivo bajo concatenación. Un cruce de una franja sobre un intervalo es una lista contenida en ella durante todo el intervalo, con ambos sitios extremos libres. En una caja acotada, aun con extremos temporales libres, los sucesos de cruce con premio dado son medibles. Se enumeran las sublistas finitas. El confinamiento de cada segmento lineal en $y$ se verifica en sus extremos, incluyendo límites laterales, y las condiciones sobre los tiempos de comienzo y fin son desigualdades afines estrictas o débiles, que se eliminan comparando cotas.

## 2. Cruces a tiempos fijos

Para $\rho^{-12}\le s\le\rho^{-60}$ y $0<t\le 4s^3$, en toda franja prefijada de radio transversal $8s$ sobre un intervalo fijo de duración $t$ se tiene, uniformemente,
$$
       \mathbb P\{\text{hay un cruce con }Z_{r_\xi}>ms/1000\}=o(1)
                    \qquad(\xi=\pm1).
 \tag{2.4}
$$
Por linealidad en el precio esto vale también para $r_0$.

De lo contrario hay probabilidades $\ge p>0$ en una subsucesión. En $[0,t]$ situamos $M=\lceil\rho^{-1/2}\rceil$ traslados de la franja con centros transversales a distancia $\le1$ de $-\xi 30ks$, $1\le k\le M$. Se puede trasladar el tiempo y elegir una traslación espacial entera. Las pruebas son independientes porque basta observar las marcas en las franjas disjuntas. El primer índice exitoso $K$, con valor cero si ninguno tiene éxito, satisface
$$
                 \mathbb P(K=0)\le e^{-pM},\qquad
                         \mathbb E K\le1/p.
$$
Si lo hay, se elige una de las listas exitosas de ese índice y se conecta su salida en una losa fresca de duración $D=s/\rho^2$ al entero más próximo a $c(t+D)$. Para el desplazamiento transversal $a$ de esta conexión se tiene $0<\xi a\le C K s\le \rho D$ para $\rho$ pequeño. Por (2.3) y (1.11), con fallo condicional menor que cualquier potencia de $\rho$,
$$
                  Z_{r_\xi}(\text{conexión})\ge-C b Ks-ms/4000 .
$$
En efecto $(ms)^2/D\ge s\rho^4$ y la velocidad queda en un compacto interior ampliado. En media la primera pérdida es $o(ms)$. La concatenación da una oferta para la recta a precio $r_\xi$ en el destino fijado, con exceso esperado estrictamente positivo sobre $(t+D)v(r_\xi)$. El cambio de centro cuesta $\le C d_0(t+D)=o(ms)$ por (2.3) y en los fallos se usa que la oferta afín óptima en las unidades de $W_{t+D}$ es no negativa y que $t+D$ crece a lo sumo como una potencia de $\rho^{-1}$. Se contradice (1.8).

## 3. Duración de un cruce probable

Fijemos $q>0$ con $30(4q)^{1/10}<1$. Para $s$ diádico en el rango de §2, sea $N(s)$ el primer entero $l\ge1$ para el que la probabilidad de un cruce en $[0,l]$, $|y|\le3s$, con $Z_{r_0}\ge-ms$ es $\le q$. Afirmamos
$$
                         s/\rho^3<N(s)\le s^3 .
 \tag{2.5}
$$

Primero, para cualquier $l\le2s/\rho^3$ y sitio inicial dado, salvo fallo menor que toda potencia de $\rho$, cada trayectoria de duración $l$ con $Z_{r_0}\ge-Ams$ satisface
$$
                 \sup_u |y(u)-y_{\rm inicial}|\le(A+1)s
 \tag{2.6}
$$
para $A\ge0$ fijo. Por los alcances basta considerar sitios a distancia $6s/\rho^3$. En las edades enteras del trayecto pedimos para todo prefijo y sufijo $Z_{r_\pm}\le ms/8$. Por (2.3) y (1.10) para el exceso afín en cada destino, el error determinista es $O(d_0 l)=o(ms)$ y el coste es menor que toda potencia de $\rho$ incluso después de la unión, pues $(ms)^2/l\ge s\rho^5/2$. En un corte con variación transversal $u'$ desde la partida, aplicamos al prefijo el signo de $u'$ y al sufijo el precio medio. El trayecto tiene $Z_{r_0}\le ms/4-m|u'|$. Entre cortes basta imponer alcances menores que $s/2$ en la siguiente unidad desde todos los sitios posibles y sumar uno por el movimiento de la referencia. Esto prueba (2.6).

Si $l\le c_1ms$, $c_1$ pequeño fijo, basta permanecer en cero, tomando $c_1$ también pequeño según la cota de $m$. Para $c_1ms<l\le s/\rho^3$ se pide una conexión al entero más cercano a $cl$ con $Z_{r_0}\ge-ms/2$. Por (1.11) con tolerancia $\min(l,ms/4)$, Lipschitz y (2.6), hay tal conexión confinada con probabilidad $1-o(1)$. Ésta es la cota inferior de (2.5).

Para la superior, en $|y|\le3s$ y $l=s^3$ añadimos marcas independientes de tasa $\alpha=2(m+1)s^{-2}$. En un volumen $V$ la densidad de la ley de tasa $1+\alpha$ respecto de la original es $(1+\alpha)^k e^{-V\alpha}$ si hay $k$ marcas. Su segundo momento es $e^{V\alpha^2}$, aquí acotado porque $V\le (6s+2)s^3$. En el éxito del cruce original elegimos una lista antes de añadir marcas. Puede cobrar además todas las permanencias nuevas en su posición, una Poisson condicional de media $2(m+1)s$. Con fallo exponencial en $s$ pasaría a tener $Z_{r_0}>ms/1000$. Por Cauchy y (2.4) la probabilidad de ese exceso bajo la ley aumentada es $o(1)$, lo que prueba (2.5).

Minimizamos $N(s)/s^4$ en el rango diádico y escribimos $n=N(s)$ en un minimizador. El cociente es $\le2\rho^{60}$ por el ancho mayor, luego $s\ge2^{-1/4}\rho^{-15}$. Así para $\delta>0$ fijo, potencia de dos menor que uno, y $\rho$ suficientemente pequeño,
$$
                    s'=\delta s\ge\rho^{-12},\qquad N(s')\ge\delta^4 n .
 \tag{2.7}
$$

## 4. Elegir los tiempos después de ver los relojes

En una losa independiente de duración $l$ entre $D'=s'/\rho^2$ y $\delta^4 n/2$ fijemos un sitio en cualquiera de las dos fechas extremas. Nótese que $D'=o(\delta^4 n)$ por (2.5). Con probabilidad al menos $q/2$ se tiene una conexión al otro tiempo con el otro sitio libre, tal que
$$
       \min_\xi Z_{r_\xi}\ge-C_1ms',\qquad
                  \sup |y-y_{\rm fijo}|\le C_1s'
 \tag{2.8}
$$
con $C_1$ independiente de $\delta$. Para probarlo, dejamos junto al sitio fijado un intervalo de duración $D''\in[D',D'+1)$ de modo que $l-D''$ sea entero. Si es positivo, en ese resto de duración $<N(s')$ pedimos un cruce de la definición de $N(s')$, trasladado a distancia transversal a lo sumo uno de la referencia del sitio fijo. Tiene probabilidad $>q$ y en ambos precios da al menos $-7ms'$. Si el resto es cero elegimos el entero más próximo a la referencia en la otra punta. En la duración $D''$ se conectan los sitios así elegidos en el orden cronológico. La variación transversal $a$ tiene módulo $\le3s'+1\le\rho D''$. Por (2.3) el coste de forma para cada precio es a lo sumo $(2m+b)|a|$. Por (1.11) la pérdida adicional sobre la forma es a lo sumo $ms'$ con fallo $o(1)$ y (2.6) a ancho $s'$ asegura confinamiento. El intervalo de la conexión es independiente del que escogió el cruce. Esto da (2.8) en ambos extremos sin invertir la regla de los saltos.

Tomemos $2C_1\delta<1/10$. En una caja de duración $3n$ y radio transversal $3s$ afirmamos
$$
  \mathbb P\{\text{hay un tramo contenido con }\max_\xi Z_{r_\xi}>ms/4\}
                                                       =o(1).
 \tag{2.9}
$$
Para tiempos extremos en una malla finita arbitraria admitamos radio $4s$. Partimos las fechas de la caja en $O(\delta^{-4})$ intervalos de largo $\le\delta^4 n/4$. Fijamos uno para el comienzo y otro para el final, que pueden coincidir, y un signo. Sea $a$ el extremo izquierdo del primero menos $D'$ y $b'$ el extremo derecho del segundo más $D'$.

Leemos los relojes hacia adelante hasta el primer final de malla que admita tal exceso con comienzo permitido. En caso de éxito elegimos una lista usando sólo lo leído. La prolongación hasta $b'$ tiene probabilidad condicional $\ge q/2$ por (2.8). Así la probabilidad inicial multiplicada por $q/2$ es a lo sumo la de una lista con comienzo permitido, final $b'$, radio $5s$ y premio $>ms/4-C_1ms'$ al mismo precio. Para estimar esta segunda probabilidad volvemos a la ley ordinaria. Desde $b'$ leemos hacia atrás hasta el último comienzo permitido que admita esa lista. El intervalo hasta $a$ todavía está fresco y (2.8) da otro factor $q/2$. Las dos aplicaciones se justifican por separado, sumando sobre las fechas de malla de la respectiva parada.

Se obtiene una cota $4/q^2$ veces la probabilidad de un cruce entre $a$ y $b'$ en radio $6s$ con exceso $>ms/1000$. Como $b'-a\le4n$, por (2.4) y unión finita a $\delta$ fijo esto es $o(1)$. Sirven mallas diádicas crecientes con los bordes incluidos. Se puede prolongar cualquier exceso estricto de radio $3s$ esperando en las puntas hasta extremos de malla, con pérdida y desviación adicionales que tienden a cero. Esto prueba (2.9).

## 5. Certificados disjuntos

Para sucesos crecientes en una región de volumen finito, la probabilidad de hallar subconjuntos disjuntos de marcas que los certifiquen es a lo sumo el producto de sus probabilidades, con repeticiones permitidas. Certificar significa que el subconjunto solo ya realiza el suceso.

Lo probamos primero para dos sucesos crecientes $A,B$ de bits independientes de parámetro $p\le1/2$. Denotamos la ocurrencia con certificados disjuntos por $A\square B$. Sean $A_i,B_i$ las secciones al fijar el último bit a $i$ y $a_i,b_i$ sus probabilidades. Con último bit cero se necesita $A_0\square B_0$. Con último bit uno se requiere $A_1\square B_0$ o $A_0\square B_1$. Su intersección contiene $A_0\square B_0$. Por inducción en la cantidad de bits la probabilidad queda acotada por
$$
        (1-2p)a_0b_0+p(a_1b_0+a_0b_1)
            \le ((1-p)a_0+pa_1)((1-p)b_0+pb_1).
$$
El suceso compuesto es creciente y se puede iterar la desigualdad.

Partimos ahora de una configuración de intensidad multiplicada por $l\ge2$ y conservamos cada marca con probabilidad $1/l$. Aplicamos la desigualdad dados los puntos de partida. Cada probabilidad condicional converge en segunda media a la probabilidad ordinaria. En efecto dos retenciones independientes dada la configuración sólo comparten un proceso de intensidad $1/l$, con partes exclusivas independientes de intensidad $1-1/l$ por separación de Poisson. Se las puede acoplar a dos procesos independientes con error que tiende a cero en el volumen fijado. Así converge el segundo momento y se puede pasar al límite en el producto de las probabilidades condicionales. Para las listas, basta certificar con las marcas usadas. Las prolongaciones introducidas para estimar probabilidades en §4 quedan fuera de los certificados.

## 6. Recuento sobre una trayectoria larga

Pongamos $h=ms/4$. Para la celda $kn\le u<(k+1)n$, $js\le y(u)<(j+1)s$, $k,j$ enteros, asociamos una caja de tiempos $[kn,(k+3)n]$ con radio transversal $3s$ centrado en
$$
                        \lfloor c(k+1)n+js\rfloor-c(k+1)n .
$$
Pedimos como suceso de la caja un cruce en su intervalo central $[(k+1)n,(k+2)n]$ con $Z_{r_0}\ge-4h$, o un exceso de (2.9). La primera alternativa tiene probabilidad $\le q$ por traslación exacta y la elección de $n$. La unión cuesta $\le2q$ para $\rho$ pequeño.

Consideremos cualquier trayectoria desde cero hasta tiempo $T$. Cerramos cada etapa desde su comienzo $a$ al transcurrir $2n$ o alcanzar por primera vez $|y(u)-y(a)|\ge s$, lo que suceda antes. Dejamos un posible resto. El número $M$ de etapas completas es finito por la finitud de la lista de saltos, y $M\ge T/(2n)-1$. Cada pieza cabe en la caja de su celda inicial, pues el desvío es a lo sumo $s+1$. Una etapa con $Z_{r_0}>-2h$ certifica el suceso de su caja. En una salida lateral, $\max_\xi Z_{r_\xi}=Z_{r_0}+m|\Delta y|>h$. En una salida por duración cubre el intervalo central. Si el premio a precio medio en éste es $<-4h$, alguno de los otros dos tramos da un exceso $>h$.

Para contar grandes ganancias, dentro de cada pieza reiniciamos el recuento de $Z_{r_0}$ cada vez que supera $h$ desde el reinicio anterior. Entre marcas decrece a tasa $g(c)+cr_0\ge1-Cd_0$ por (2.3), con saltos de módulo $\le1+|r_0|<h$. Cada fragmento cerrado aporta a lo sumo $2h$ y certifica un exceso. Si se cerraron $d$ fragmentos contamos $D=d$ certificados, salvo si $d=0$ en una etapa completa con $Z_{r_0}>-2h$, donde contamos uno, el de la etapa entera. Así
$$
     Z_{r_0}(\text{etapa})\le -2h+5hD,\qquad
     Z_{r_0}(\text{resto})\le h+5hD .
$$
Los certificados contados son disjuntos por los intervalos de uso de sus marcas.

La primera celda es fija. Entre celdas sucesivas el índice temporal aumenta en cero, uno o dos y el transversal cambia a lo sumo en dos. Hay a lo sumo $15^M$ secuencias, incluida la celda del resto aun si es vacío. Un premio total $Z_{r_0}>-Mh$ exige más de $(M-1)/5$ certificados. Para $M$ grande retenemos $l=\lfloor M/10\rfloor$, distribuidos en las $M+1$ posiciones de a lo sumo $2^{M+l}$ maneras. Por §5 cada distribución cuesta a lo sumo $(2q)^l$. Como $30(4q)^{1/10}<1$, la suma sobre $M\ge T/(2n)-1$ tiende a cero al hacer $T\to\infty$ a parámetros ya fijos.

Se concluye que con probabilidad que tiende a uno toda trayectoria desde cero tiene $Z_{r_0}\le-Th/(4n)$. Pero (1.11) al sitio más próximo a $cT$ da con probabilidad que tiende a uno una lista con $Z_{r_0}\ge-Th/(8n)$, pues el redondeo cuesta $O(1)$. Es la contradicción que prueba (2.2) y la proposición.
