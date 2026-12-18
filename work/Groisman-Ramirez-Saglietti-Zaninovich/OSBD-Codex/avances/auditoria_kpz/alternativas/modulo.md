# Tasa temporal por el descuento de los dos tramos exteriores

La sugerencia de [la segunda lectura de N073](../lecturas/cuatro.md) para recuperar $T^{-1/40}$ bajo (CU) se puede ampliar a cualquier exponente de tiempo por debajo de la potencia inferior del reloj. Es un refinamiento de N073, separado de la identificación.

## 1. Enunciado

Supongamos (Reloj) con $\theta\le1/3$ y los insumos de (Cuatro). Para todo $0<\gamma<\theta$, en un compacto interior y en ambas orientaciones de cada corte,
$$
 \mathbb P\{\text{falta un acceso o }\omega_\lambda>C_\gamma\lambda^\gamma\}
              \le C_{p,\gamma}\lambda^p,\qquad
    T^{-1}\le\lambda\le\lambda_0,\quad p>0 .
$$
Se mantiene la uniformidad en pendientes deterministas móviles y la ley de relojes ordinaria. En particular la malla de paso comparable a $T^{-1/10}$ aproxima en todo orden fijo el campo con piso, en norma del supremo, con costo $O_\gamma(T^{-\gamma/10})$ por el control de momentos del supremo en N073 y Hölder en el fallo. Bajo (CU), $B_t\asymp t^{1/3}$ para $t\ge1$ y se puede tomar $\theta=1/3$. Eligiendo $\gamma=1/4$ se obtiene el exponente de N001. El argumento no presupone un paisaje ni la ley límite de los perfiles.

## 2. Parámetros

Tomemos $\rho<\theta$, $\epsilon>0$, $0<p_0<1/2$ y $\theta<q<2\theta$ tales que
$$
 \rho-\epsilon>\gamma,\qquad q<\rho+\theta-\epsilon,\qquad
 q p_0>\gamma,\qquad
 \frac{\theta p_0}{1-p_0}>\gamma,\qquad \theta>2\epsilon .
$$
Basta fijar $\rho$ cerca de $\theta$, $\epsilon$ pequeño, $q$ cerca de $2\theta$ dentro del rango y $p_0$ cerca de $1/2$.


En la construcción de (Pieza) de N071 se puede cambiar $\theta/16$ por cualquier $\zeta>0$ fija elevando el orden de los momentos antes de la unión. Elijamos allí $\xi>0$ y $\zeta>0$ tan pequeños que $\theta(1-2\xi)-\zeta>\rho$. La suma geométrica de los costos positivos queda entonces acotada por $C W\delta^\rho(1+|x|+D_*)^\xi$. La absorción del término en $D_*$ da exponente $(\rho+\theta\xi)/(1-\xi)>\rho$ y la cota para las conexiones se obtiene por la misma suma con la cota superior. En consecuencia (Todos-tramos) y (Conexión) valen con $\rho$ en lugar de $3\theta/4$ para cierta envolvente de todas las normas finitas.

## 3. Módulos en la malla interior

En las parejas de fechas de la malla interior de N073 pedimos los accesos y un módulo espacial $\le C d^{p_0}$ en cada extremo para radios diádicos $d$ desde $\lambda^q$ hasta $\lambda^{\theta-2\epsilon}$, ampliando el rango en un factor dos en cada borde. Se toma $a=d^{-1/4}$ en N076. La inclinación está permitida para alguna $\delta\in(q/(4\theta),1/2)$ de (Radio-inclinado), pues $a\le C T^{q/4}$ y $B_w^\delta\ge d_0 T^{\delta\theta}$ para las duraciones $w$ comparables a $T$. Se tiene $dR_w\ge d_0' T^{2\theta-q}$ y $B_w^{-1}=o(d^{p_0})$ ya que $q p_0<\theta$. El error de la inclinación en el módulo es $O(d^{3/4})$.


En (Módulo-espacial), con orden $m$ grande, el fallo de los dos comparadores y el de la oscilación cuestan a lo sumo $C_m(d^{m/4}+d^{m(1/2-p_0)-1})$, más el fallo exponencial de accesos. Esto basta para la unión en las parejas de fechas y radios con coste $\le C_p\lambda^p$ para todo $p$ porque $d\le2\lambda^{\theta-2\epsilon}$. También exigimos que la envolvente de §2 y el supremo del módulo absoluto del premio normalizado en las parejas de fechas sean a lo sumo $\lambda^{-\epsilon}$, elevando antes el orden de los momentos para absorber todos los factores.

## 4. Conservar el descuento

En cada uno de los dos huecos de N073, el precio normalizado $P$ del tramo de borde del óptimo de la primera consulta y su oscilación $D$ satisfacen
$$
                   P+k\lambda^{-\theta}D\le C\lambda^{\rho-\epsilon}.
$$
Para las conexiones de la segunda consulta se dispone de esa cota también con $-P$. De aquí $D_{\rm con}\le C\lambda^{\rho+\theta-\epsilon}$. El cálculo por complementos de N073 da $D_{\rm opt}\le C\lambda^{\theta-\epsilon}$. La separación de las puntas en la malla es a lo sumo $D_{\rm opt}+C\lambda^q$, incluyendo el redondeo pues $1/R\le C\lambda^{2\theta}$. Queda por debajo del radio mayor para $\lambda$ suficientemente pequeña. Redondear al radio superior de la lista, aun si se está por debajo del mínimo, cuesta a lo sumo $C D_{\rm opt}^{p_0}+C\lambda^{q p_0}$.


Al comparar y sumar los dos tramos de borde, el exceso de la primera consulta sobre la segunda es a lo sumo
$$
 C\big(\lambda^{\rho-\epsilon}+\lambda^{q p_0}\big)
   +2\sup_{D\ge0}\{CD^{p_0}-k\lambda^{-\theta}D\}.
$$
El supremo es $O(\lambda^{\theta p_0/(1-p_0)})$ por cambio de variable. Las tres potencias superan $\gamma$. Invertimos las consultas para obtener la estimación de §1.

En particular se verifican los valores numéricos propuestos en N080 bajo (CU). Para $\theta=8/25$, $\rho=4/15$, $\epsilon=1/100$, $q=17/30$, $p_0=9/20$ los exponentes resultantes son $77/300,51/200,72/275$, mayores que $1/4$. En la inclinación basta $\delta=9/20$, pues $(8/25)(9/20)>17/120$. Esta comparación no pretende obtener con las mismas pérdidas las potencias exactas en cada arista de (Malla-E), que conservan su demostración separada en N001.

