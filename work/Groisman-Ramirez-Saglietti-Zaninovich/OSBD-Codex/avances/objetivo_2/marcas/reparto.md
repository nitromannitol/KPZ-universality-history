# Repartir el peso de una brecha larga

## 1. Cuenta centrada en la cola microscópica

Conservamos (CU), las dos pendientes de [promedio](promedio.md), $0<\delta\sqrt N\le A$, y uno de los dos cortes $\iota=s,t$, con $d_0=1,c$ respectivamente. En longitud la ventana es $(0,N]$ y la próxima brecha desde un punto es $d_0 G$, donde $G$ se mide en sitios o tiempo físico. Como en [cuenta](../unidades/cuenta.md), $C_N(m)$ es el número de brechas **internas** de longitud estrictamente mayor que $m$. Escribimos
$$
   a_\iota(m)=\frac{\lambda_\iota(\rho)}{d_0}
                    P^\circ_{\iota,\rho}(d_0G>m),\qquad
                  b_\rho=\frac1{\sqrt{\pi\chi(\rho)}}.
$$
Por (BrechaInfinita) de [intensidad](../microscopico/intensidad.md),
$$
  a_\iota(m)\le C\min(1,m^{-1/2}),\qquad
             \sqrt m\,a_\iota(m)=b_\rho+O(\Lambda_m^{-e})\quad(m\ge1).
 \tag{ColaEnLongitud}
$$
Con $\mathbb E_*$ como en [puntos](puntos.md), hay $\zeta>0$ localmente uniforme tal que
$$
 \boxed{\displaystyle
 \mathbb E_*\left|
      \sqrt{\frac{m\vee1}{N}}\big(C_N(m)-a_\iota(m) Z_N\big)
                                          \right|
        \le C_A\left(\frac{m\vee1}{N}\right)^\zeta,\qquad 0<m\le N .}
 \tag{CuentaCentrada}
$$
Se puede usar para cada una de las dos listas bajo cualquiera de los dos condicionamientos de [Euler visible](../unidades/euler.md). La cantidad dentro de la esperanza se anula al faltar presencia en la propia lista. Basta por tanto (MasaDosCortes) para ese cambio.

El coeficiente conserva el detalle de la ley de un retorno, lo que permite un resto de potencia aun cuando $m$ sea fijo. Para $0<m<1$ basta (PorPunto) aplicado al indicador de que no hay otro punto en las siguientes $m$ unidades de longitud. Es una observación de radio acotado en los dos cortes pues $c$ tiene una cota inferior local positiva. A lo sumo hay que quitar un sumando correspondiente al último punto. Basta aumentar la constante para $N$ acotado. Para $m\ge1$, aplicar directamente esa idea a la cuenta multiplicada por $\sqrt m$ perdería el control a radios grandes.

## 2. Reparto truncado

Usamos todos los puntos del ambiente ordinario. Sea $g_y$ la distancia en longitud al punto siguiente desde $y$, con valor infinito en su ausencia. Para $1\le m\le N$ y $0<\theta\le1$ damos a **cada unidad** situada en $x$ la lectura
$$
   f(x)=\sum_{y\in[x,x+m)}
     \frac{\sqrt m\,\mathbf1_{\{g_y>m\}}}
                       {\max(Z_{(y-m,y]},\theta\sqrt m)} .
$$
La suma se hace sobre puntos. A lo sumo un término es no nulo pues sus posiciones deben estar separadas por más de $m$. Por tanto $0\le f\le 1/\theta$. Se conoce en radio $\lceil C m\rceil$ en cualquiera de los dos cortes por [historia](historia.md). Cada $y$ con $g_y>m$ asigna entre todas las unidades de $(y-m,y]$ el total
$$
      W_y=\sqrt m\min\left(1,\frac{Z_{(y-m,y]}}{\theta\sqrt m}\right).
$$
Escribimos $W_y=0$ cuando $g_y\le m$.

Sea $\bar f_I$ la media por unidad y $\bar f_\rho$ la correspondiente a la pendiente puntual. Mostramos
$$
                 |\bar f_\rho-\sqrt m\,a_\iota(m)|\le C\theta^d
 \tag{CentroReparto}
$$
con $d>0$ como en (PocaMasa), disminuido si hace falta. Usamos primero $I$ con $\delta\sqrt m\le1$. En longitud, la intensidad de unidades es $q_I=\delta$ o $q_I=\delta c_I/c$. La de puntos es $p_I=\delta\lambda_\iota(I)/d_0$. Por estacionariedad $q_I\bar f_I=p_I\mathbb E^\circ_{\iota,I}W_0$. En efecto en una ventana de longitud entera $L$ la suma de los pesos por unidad y la suma de los $W_y$ difieren en a lo sumo $2\sqrt m$ por los dos bordes, pues los puntos contribuyentes están separados por más de $m$. Basta tomar esperanzas, usar las fórmulas de Palm y dejar $L\to\infty$ para $m$ fijo.

El déficit de $W_y$ respecto de $\sqrt m\,\mathbf1_{\{g_y>m\}}$ sólo puede ocurrir donde $0< Z_{(y-m,y]}<\theta\sqrt m$ y $g_y>m$. En un intervalo determinista de longitud $r=\lfloor m\rfloor$ sólo puede haber un punto así. Si lo hay, la masa de ese intervalo es positiva y $\le\theta\sqrt m$, ya que los puntos antes de $y$ están en $(y-m,y]$ y no hay otros después de él en el intervalo. Por (PocaMasa) el costo es $\le C\delta\sqrt m\,\theta^d$, usando $r\ge m/2$ y (MasaDosCortes) si $\theta\sqrt{m/r}>1$. Por tanto
$$
    0\le p_I\sqrt m\,P^\circ_{\iota,I}(d_0G>m)-q_I\bar f_I
               \le C\delta\sqrt m\,\theta^d\,\frac{\sqrt m}{r}
               \le C'\delta\theta^d .
$$
Dividimos por $\delta$ y enviamos $I$ a $\rho$ con $m,\theta$ fijos. Por (UnidadTV) y (HistoriaTV) pasa la media de la lectura acotada a ese radio y por (PalmLocal) y (BrechaTV) pasa la probabilidad del retorno aun en un átomo. También $q_I/\delta\to1$. Así se obtiene (CentroReparto) para cada $m$ con las constantes indicadas.

## 3. En la ventana de observación

Sea $F$ la suma de las lecturas de §2 sobre todas las unidades en $(0,N]$. El mismo argumento de bordes da
$$
      |F-\sqrt m C_N(m)|\le
             3\sqrt m+
        \sum_{0<y\le N}\left(\sqrt m\,\mathbf1_{\{g_y>m\}}-W_y\right).
$$
El tercer término de borde cubre el último punto. Dividimos en intervalos de largo $r=\lfloor m\rfloor$ y prolongamos el último a largo $r$. La prueba de §2 para el déficit, ahora con $\delta\sqrt m\le A$, da en esperanza ordinaria a lo sumo $C_A(N/r)\delta m\theta^d$ para la suma de déficits. Tras condicionar en presencia y dividir por $\sqrt N$ el costo total es $\le C_A(\sqrt{m/N}+\theta^d)$.

Para $m/N$ suficientemente chico, (PromedioUnidad), (UnidadTV) y (HistoriaTV) aplicados al test $\theta f$ dan
$$
       \mathbb E_*|F-Z_N\bar f_\rho|/\sqrt N
                       \le C_A\theta^{-1}(m/N)^{a}
$$
para algún $a>0$, como en [puntos §2](puntos.md). Usamos (CentroReparto), $\mathbb E_* Z_N/\sqrt N\le C_A$ y elegimos $\theta=(m/N)^{a/2}$. Esto prueba (CuentaCentrada) para dichos cocientes. En el rango restante basta $C_N(m)\le N/m$ y (ColaEnLongitud).
