# Excursión de tamaño prescrito y respuesta a las marcas ordinarias

La demostración refuerza el cálculo por bloques de [N282](excursiones.md) con un corte por el número de decisiones y una inversión exacta de las listas. Se apoya en [N279 §§2–3](compacto_frente.md) y [N281 §§2 y 7](../lecturas/compacto_frente.md). En toda la parte asintótica se supone $r=r_*<\infty$ y se usa $v=v(r)=\beta+r$, $\beta=G(1-)$. No se usa un signo ni una hipótesis de momentos de orden dos para el gradiente superior.

## 1. Enunciado

Partimos de la salida positiva de la pared crítica de N282 §1. Usamos $K$ para el número de descensos hasta el retorno, $D$ para su duración y $F$ para el premio a retorno. Para la ley dada por $K=k$ escribimos $\mathbb E_k$ y $\|\cdot\|_{p,k}$. Dado además $D=d>0$ usamos el subíndice $k,d$, con la versión condicional uniforme en el simplex de las $2k-1$ esperas de suma $d$, independiente de los signos de la caminata. Las marcas interiores se distribuyen con los relojes ordinarios en los intervalos especificados por esos datos.

**Proposición.** Para cada $p\ge1$ finito y $C<\infty$ fijo,
$$
 \|F+rk-vD\|_{p,k}
  +\sup_{|d-k|\le C\sqrt k}\|F+rk-vd\|_{p,k,d}
                       =o(\sqrt k),\qquad k\to\infty .
 \tag{Excursión-fija}
$$
En particular, bajo $K=k$,
$$
 \left(\frac{D-k}{\sqrt k},\frac{F-\beta k}{\sqrt k}\right)
       \Longrightarrow (Z,vZ),\qquad Z\sim N(0,1/2),
 \tag{Excursión-normal}
$$
con momentos conjuntos de cada orden fijo. Se deduce
$$
 \frac{\operatorname{Cov}_k(F,D)}{\operatorname{Var}_k D}\to v,\qquad
 \frac{\operatorname{Var}_k F}{k}\to \frac{v^2}{2}.
$$
En efecto $D$ es gamma de forma $2k-1$ y tasa dos. El teorema central del límite para las esperas independientes y las cotas de momentos de sus sumas centradas dan la ley y sus momentos a partir de (Excursión-fija). La misma prueba vale para $k$ creciente sin seleccionar una subsucesión.

## 2. Los dos bordes de una excursión

Fijemos $K=k$. Numeramos las filas de $1$ a $k$ en el orden en que se activan. En cada fila $i$ hay una primera marca de activación $u_i$ y una última marca de pared $b_i$ al congelarla. Tenemos
$$
 0=u_1<\cdots<u_k,\quad b_1<\cdots<b_k=D,\qquad
 u_{i+1}<b_i\quad (i<k).
$$
La última desigualdad se debe a que el retorno es el primero. Entre $u_i$ y $b_i$ hay un proceso de Poisson independiente de tasa uno en cada fila, condicionalmente a la lista completa de los dos tipos de decisiones y sus tiempos. Esto se obtiene condicionando tramo por tramo. Los nuevos procesos interiores no compiten por la próxima decisión de la caminata. Una marca de descenso en $i$ se cuenta allí antes de congelar la fila.

$F$ es el máximo número de marcas de una lista en orden temporal estricto que empieza en la fila uno, termina en la $k$ y entre cobros tiene aumentos de fila de cero o uno. Toda ruta hasta la pared da una lista así. Recíprocamente una lista puede omitir marcas verticales, que sólo aumentarían su premio al restituirlas. Si se está en una fila cuando ésta se congela se puede tomar su marca de pared y esperar en esa fila hasta avanzar. El siguiente cobro que avance al sitio contiguo se hace a más tardar en la congelación de éste, porque no hay otros posteriores allí. El primer cobro en la fila uno puede esperar sobre la fila cero hasta $b_1$. El último de la fila $k$ se puede prolongar hasta $b_k$. Esto prueba la igualdad con el máximo sobre listas, incluidas listas que empiezan después de $u_1$.

Al reemplazar $(i,t)$ por $(k+1-i,D-t)$ se intercambian primeras y últimas marcas. Se invierte el orden de decisiones y se cambian sus signos. El esqueleto tiene la misma ley uniforme de excursión estricta y las esperas se invierten. Se conserva la ley también bajo $D=d$ con la versión fijada. Los procesos de marcas interiores siguen teniendo la ley requerida. Las listas se invierten biyectivamente, con el mismo premio.


## 3. Estimar una primera porción libre

Tras una salida desde contacto, se toman como tiempo y posición cero los valores de la pared justo antes de la salida. En los tiempos $s$ hasta el retorno, sean $a_s$ y $b_s'$ las posiciones actuales de la pared y de la última fila activa, y $H_s(j)$ el premio a $j$ desde esa salida, incluida la marca de la salida. El nuevo uso de $a_s$ es sólo local en este apartado. Para $t>0$ sea $U(t)$ el supremo sobre $0\le s\le t\wedge D$ de
$$
 \max\left\{
  |H_s(a_s)+ra_s-vs|,\
  |H_s(b_s')+rb_s'-vs|,\
  \max_{a_s\le j\le b_s'}(H_s(j)+rj-vs)^+
 \right\}.
$$
Para $T$ grande, en una **única** excursión positiva sin fijar su duración ni el número de decisiones,
$$
           \mathbb E[U(2T)^p\mathbf1_{\{D\ge T/8\}}]
                         =o(T^{(p-1)/2}).
 \tag{Porción-libre}
$$

Para justificar la simultaneidad en esta estimación, realizamos primero el proceso completo de pared durante $[0,3T]$, desde un contacto. Usamos la construcción de N281 §7. En un ambiente de Poisson sobre la recta entera, hacia el destino $y=\lfloor3T\rfloor$ en $3T$, tomamos la primera fila accesible $b(u)=B_{u,3T}(y)$. En coordenadas físicas la curva $b$ avanza a tasa uno. Al restarle $b(0)$ se obtiene la pared. Los períodos de espera en sentido inverso sólo fijan la ausencia de marcas en la fila congelada y la marca que la congeló. Los relojes por encima se distribuyen como los relojes ordinarios independientes dadas las esperas. En particular hasta $3T$ están realizados en el mismo ambiente todos los segmentos de las excursiones desde salidas anteriores.

Sea $u$ una salida. Para el proceso desde $(b(u),u-)$ la primera subida es una marca ordinaria en $b(u)+1$. Hasta el retorno, la última fila activa es la punta directa ordinaria que sigue los primeros alcances en ese ambiente. En efecto cada descenso se hace a una fila ya alcanzada mientras la distancia es positiva. La pared $b(w)$ en $w$ tiene como primer origen $b(u)$ al comienzo de la pieza por composición de los primeros orígenes. En el corte $u-$ la marca que produjo la salida está estrictamente por encima de esa pared. Toda trayectoria ordinaria entre esas dos posiciones de la pared tiene que permanecer en ella o por encima. En las marcas de congelación se aplica exactamente la actualización ordinaria y durante la congelación no hay marcas. Se obtiene así el mismo premio en la pared que en el ambiente completo. La misma igualdad vale para el extremo rápido hasta el retorno. En efecto una vez por debajo de la pared no se podría volver a ella ni sobrepasarla, pues su propia fila no tiene marcas entre dos avances. Para el techo de un destino intermedio basta la inclusión de las rutas.

Detallamos el control aleatorio de las bandas en este uso de N279. En el horizonte $3T$ se toman las guías de (Marco-frente) con radios $m,4m,16m$ en vez de dos radios. Para el primer entero $m$ adecuado desde un umbral fijo queda la misma cola exponencial en $m$. En unidades $\sqrt{3T}$ la curva $b$ está a distancia a lo sumo $2m$ del eje. Toda punta directa desde ella queda a distancia a lo sumo $8m$ por el segundo par. Los extremos intermedios están entre esas dos curvas. El tercer par encierra **todos** los caminos necesarios en la banda de radio $32m$. Hay margen porque con radio $a$ los desvíos efectivos de las guías son entre $a/2-1/\sqrt{3T}$ y $3a/2+2/\sqrt{3T}$ y se compara la guía interior efectiva antes de redondear las bandas. Es la misma comparación por orden de N281 §2. En particular toda pieza de la curva inversa y toda pieza de una punta directa desde ella son conexiones rápidas en el sentido correspondiente.

La cota de (Generación) de N279 se aplica con ese radio final. Cambiar el múltiplo de $m$ cambia sólo la constante del cubrimiento. Sumando por las piezas de cada óptimo para el techo y por las dos trayectorias rápidas para sus pisos, se obtiene un control común $o_{L^p}(\sqrt T)$ de todas las cantidades de $U(2T)$ para salidas $u\le T$. Los extremos de inicio $u-$ se toman por límite desde instantes anteriores al salto conservando la fila, lo que incluye su marca. La suma sobre el primer índice bueno $m$ usa Hölder antes de condicionar, igual que en N279.

Hay a lo sumo nueve salidas en $[0,T]$ de excursiones con $D\ge T/8$. Su duración después del horizonte se puede continuar con relojes frescos. El valor esperado de la suma de $U(2T)^p$ en esas salidas es, por Markov fuerte en cada salida y compensación del número de salidas,
$$
            \left(\int_0^T p_0(s)\,ds\right)
          \mathbb E[U(2T)^p\mathbf1_{\{D\ge T/8\}}],
$$
con $p_0$ de N282 §2. El indicador sólo consulta hasta $T/8$ después de la salida. Como la integral es comparable a $\sqrt T$, el control común da (Porción-libre).


## 4. Condicionar el número de saltos y la duración

Numeremos las $2k$ decisiones desde la salida inicial incluida hasta el retorno incluido. Cortamos en la mitad de la espera entre las decisiones $k$ y $k+1$. La época de corte $s$ usa las primeras $k-1$ esperas y la mitad de la $k$-ésima. Hasta allí se han observado la salida, los siguientes $k-1$ signos y las marcas interiores necesarias. En la ley libre se consulta esta información sólo si el retorno no se produjo en las primeras $k$ decisiones, es decir si $K>k/2$. Sea $W$ la expresión del máximo del §3 en ese instante $s$, sin tomar el supremo en el tiempo.

Para cualquier funcional positivo de esta información, incluyendo las primeras $k$ esperas enteras, el cambio de la ley libre restringida a $K>k/2$ a la ley dada por $K=k$ tiene densidad a lo sumo $C_1\sqrt k$. En efecto desde la distancia $w$ tras las primeras $k$ decisiones se exige un primer cero tras otros $k$ pasos. Esta probabilidad es
$$
       \frac wk\mathbb P(S_k=-w)\le C_2/k ,
$$
para la caminata simple $S$ desde cero. La igualdad se obtiene por reflexión en cero hasta el paso $k-1$ terminado en uno, multiplicando por $1/2$ por el último paso. La cota sigue de $\mathbb P(S_k=-w)\le C k^{-1/2}e^{-c w^2/k}$ por la razón de las masas binomiales sucesivas desde el centro. Se divide por $p_k\asymp k^{-3/2}$. Los relojes y las esperas anteriores no cambian dado el prefijo de signos. La $k$-ésima espera es independiente del signo que aún no se mira.

Sea $S^{\rm e}_k$ la suma de las primeras $k$ esperas enteras, de ley gamma de tasa dos. Con $k/8\le S^{\rm e}_k\le 2k$ la ley libre satisface $s\le2k$ y $D\ge k/8$. Aplicando el cambio de densidad y (Porción-libre) se obtiene
$$
 \mathbb E_k[W^p\mathbf1_{\{k/8\le S^{\rm e}_k\le2k\}}]
       \le C_1\sqrt k\,\mathbb E[U(2k)^p\mathbf1_{\{D\ge k/8\}}]
       =o(k^{p/2}).
$$
Bajo $K=k$ la excepción de las esperas tiene probabilidad exponencialmente pequeña y $W$ tiene momentos de orden $2p$ de crecimiento polinómico por las geométricas de N282 §1. Así $\|W\|_{p,k}=o(\sqrt k)$.

Además el cambio desde esta última ley a la de $K=k,D=d$ en la misma información inicial tiene densidad
$$
       \frac{g_{k-1}(d-S^{\rm e}_k)}{g_{2k-1}(d)}
                 \le C_3(C),\qquad |d-k|\le C\sqrt k
$$
para $k$ grande, con $g_i$ la densidad gamma de forma $i$ y tasa dos, nula para argumentos negativos. Por Stirling el numerador está acotado por $C_4/\sqrt k$ y el denominador es al menos $c(C)/\sqrt k$. Esto da $\|W\|_{p,k,d}=o(\sqrt k)$ con la uniformidad requerida. Las mismas estimaciones valen para el máximo $W'$ en la porción reflejada, por el §2. No se afirma independencia de las dos porciones.

## 5. Empalmar listas

Supongamos que en el corte se han congelado $h$ filas. La pared directa está en $h$. En la porción reflejada la punta rápida en el corte lleva $k-h$ avances, porque se han invertido los $k-h$ descensos de la porción final. Elegimos un óptimo hacia la pared directa y un óptimo hacia la punta reflejada. Éste termina en su fila $k-h$ por un cobro, pues $k-h\ge1$. Al invertirlo da una lista que empieza en la fila física $h+1$ y termina en la $k$. La primera parte llega a $h$, con lista vacía permitida si $h=0$. Las dos listas se concatenan, porque el paso entre $h$ y $h+1$ se hace en el primer cobro de la segunda. El precio total es exactamente $rk$. Se obtiene $F+rk-vD\ge-W-W'$.

En cualquier lista óptima completa, sea $x$ la última fila cobrada antes del corte, usando cero si ese tramo está vacío. Sea $y$ la primera fila posterior al corte, usando $k+1$ si el tramo es vacío. Se tiene $y-x\in\{0,1\}$. El prefijo es candidato para la altura en $x$ y el sufijo invertido para la altura en la fila reflejada $k+1-y$. Esas filas son activas o la pared. En efecto $x<h$ impediría cobrar el siguiente avance a tiempo ya que su fila se habría congelado antes del corte. El mismo argumento vale al invertir. Las marcas interiores no caen en el corte casi seguramente. Las dos cotas superiores del §3 y $x+k+1-y\in\{k,k+1\}$ dan
$$
                 F+rk-vD\le W+W'+|r|.
$$
Esto prueba (Excursión-fija).


## 6. Respuesta a una marca ordinaria

A $k$ fijo dejamos inalteradas las $2k$ decisiones de la excursión y multiplicamos por $a>0$ la tasa de todos los relojes estrictamente interiores a los intervalos $(u_i,b_i)$. Sea $m_k(a)$ la media resultante de $F$. Es una variación de la tasa interior sin alterar la ley de las esperas de las decisiones. Escribimos $F^{\setminus z}$ para el óptimo al retirar una marca interior $z$, excluyendo las de apertura y cierre. La identidad finita
$$
  m'_k(1)=\mathbb E_k\sum_{z\ {\rm interior}}(F-F^{\setminus z})
        =2\operatorname{Cov}_k(F,D)
 \tag{Respuesta-excursión}
$$
no requiere que el precio extremo sea finito.

En efecto, fijados los intervalos, sea $V=\sum_i(b_i-u_i)$ su volumen y sea $N$ el total de marcas interiores. La densidad relativa a tasa uno es $a^N e^{(1-a)V}$. La derivada da $\mathbb E_k[(N-V)F]$, igual a la suma de borrados por la fórmula de inserción de Poisson, aplicada también al premio sin la marca. Para justificar la derivación a $k$ fijo, $V\le kD$ y $D$ tiene cola exponencial. En una vecindad suficientemente pequeña de uno $V,N$ admiten los momentos exponenciales requeridos y $F\le N+2k$. Por otra parte multiplicar la intensidad interior por $a$ equivale para las listas a multiplicar todas las esperas por $a$, con las tasas interiores originales. Por la densidad de la gamma y la independencia de las proporciones de las esperas,
$$
     m_k(a)=\mathbb E_k\left[F\,a^{-(2k-1)}
                            \exp\{2D(1-1/a)\}\right].
$$
La otra igualdad se deduce derivando esta fórmula y usando $2\mathbb E_k D=2k-1$.

En consecuencia si $r_*<\infty$,
$$
 \frac1k\mathbb E_k\sum_{z\ {\rm interior}}(F-F^{\setminus z})\to v,
 \qquad
 \frac{m_k(1+s/\sqrt k)-\beta k}{\sqrt k}\to vs .
 \tag{Variación-local}
$$
La segunda convergencia es uniforme para $s$ en compactos reales y se puede derivar a cada orden fijo. Para verlo se usa la última fórmula para extender $a=1+s/\sqrt k$ a $s$ complejo en cada disco fijo para $k$ grande. La densidad compleja tiene segunda norma acotada por una constante del disco. En efecto su cuadrado en módulo tiene media
$$
       \big[|a|^2(2\operatorname{Re}(1/a)-1)\big]^{-(2k-1)}
               =(1-|a-1|^2)^{-(2k-1)}.
$$
El error de (Excursión-fija) a orden dos se conserva tras multiplicar por esa densidad. La media de la parte $vD-rk$ se convierte en $va(k-1/2)-rk$. Dividir el exceso sobre $\beta k$ por $\sqrt k$ da la convergencia uniforme en los discos, y la de derivadas por las estimaciones de Cauchy.

Queda así una vía para el signo. Bastaría una separación estricta de $\beta$ por arriba en el límite superior de la primera expresión de (Variación-local). El caso infinito ya implica $r_*>0$. No cabe identificar la suma de costos de borrado con el número de marcas cobradas. Un empate puede permitir quitar una marca sin pérdida y la eliminación de un avance interior puede costar más de una unidad.

