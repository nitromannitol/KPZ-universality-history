# Frecuencia de eventos y probabilidad de verlos en tiempos menores que $\ell$

**14 de diciembre de 2026.** Se obtiene la potencia $1/2$ hasta una unidad de tiempo físico y el orden de la intensidad temporal sin pérdida de potencia. El argumento usa el reinicio del gradiente en una marca y una comparación con dos relojes de Poisson.

## 1. Enunciado

Usamos [219], [225] y [228] con $\ell,N\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$, $H=\ell N$, $M=\sqrt\ell$. En la ley estacionaria ordinaria sea $q(u)=\Pr\{\mathcal T^+\le u\}$, probabilidad de al menos una transferencia de discrepancia en la columna cero en $(0,u]$. Uniformemente en ese rango,
$$
           \boxed{\quad p_t\asymp H^{-1/2},\qquad
       q(u)\asymp
        \begin{cases}
             u/\sqrt H &0\le u\le1,\\
             \sqrt{u/H}&1\le u\le H,\\
             1&u\ge H .
        \end{cases}\quad}                                        \tag{1}
$$
Las constantes pueden depender de $\nu$. Para $\ell\le u\le H$ esto es [228, (2)] con $m=u/\ell$. Para $u\ge H$ basta la monotonía y aquella cota en $H$. Nos ocupamos de $u\le\ell$.

Denotamos por $P_i(a,b]$ la cuenta del reloj de $i$ y por
$$
       R_i(a,b]=h_i^{r+\delta}(b)-h_i^{r+\delta}(a)-P_i(a,b]
$$
el exceso sobre los pagos de una unidad en la pendiente **mayor**. Es aditivo y no negativo. Escribimos $\eta_i$ para el gradiente de esa pendiente. En una marca de $i$ se paga el exceso $\eta_i^+$ del estado previo. Si era positivo, $\eta_i$ queda exactamente en $-1$. La transferencia $d$ de discrepancia en cero exige precisamente $\omega_0>0$ y $\eta_0>0$ justo antes de la marca. Esta última equivalencia usa la integralidad y el orden de las dos pendientes.

## 2. Dos costos en una ventana fija

Para $V=\{Z_y(t)>Z_x(s)\}$ con $|x|,|y|\le2$, $0\le s,t\le 2\ell$, tenemos para $i=-1,0$
$$
           \mathbb E[\mathbf1_V R_i(0,2\ell]]\le C M/\sqrt N.   \tag{2}
$$
En efecto, la corriente de esa columna centrada en $2\ell v(r+\delta)$ es una diferencia de dos consultas de [228, (1)] con $m=1$. Además $2\ell |v(r+\delta)-1|\le C M$ por [208, (4)] y $c'/c\to1$. Para el conteo centrado, el suceso $|P_i(0,2\ell]-2\ell|>z M$ con $z\ge1$ depende de relojes futuros y tiene probabilidad $\le C_p z^{-p}$ a cada orden $p$. Aplicamos [226, (2)] con $D=1$, $K$ fijo suficientemente grande, $A_0\le C$ por [227], a la intersección con $V$. Para $1\le z\le N$ obtenemos costo $\le C z^{-2}/\sqrt N$ eligiendo los órdenes grandes. Para $z>N$ basta la cola ordinaria a orden cuatro. Al integrar y usar $\Pr(V)\le C/\sqrt N$ queda (2).

Sea $E=\{\omega_0(0)>0\}$. Para $0<\theta\le1$,
$$
           \mathbb E[\mathbf1_E R_{-1}(0,\theta\ell]]
                               \le C\theta M/\sqrt N .             \tag{3}
$$
Por estacionariedad, la esperanza es la de la media sobre $a\in[0,\ell]$ de $\mathbf1_{\{\omega_0(a)>0\}} R_{-1}(a,a+\theta\ell]$. La existencia de algún $a$ con esa presencia implica $Z_0(0)>Z_{-1}(\ell)$ por monotonía en tiempo. Cada pago se cuenta sobre un conjunto de $a$ de longitud $\le\theta\ell$. Aplicamos (2) con ese par de extremos. Así (3) no necesita independencia de la presencia y los gradientes vecinos.

## 3. Cota superior por reinicio

Supongamos $1\le u\le\ell$. En una parada finita $\sigma$ en la que se transfirió masa, el gradiente superior en cero ha quedado en $-1$. Condicionalmente al pasado hasta esa parada,
$$
                    \mathbb E[R_0(\sigma,\sigma+u]\mid
                                  \mathcal F_\sigma]\ge c_1\sqrt u .
                                                                    \tag{4}
$$
De hecho, en la primera marca de cero posterior a $\sigma+u/2$, si está antes de $\sigma+u$ o en ese instante, el gradiente vuelve a estar a lo sumo en $-1$. Hasta esa marca el exceso total tiene que ser al menos
$$
         \big(P_{-1}(\sigma,\sigma+u/2]-P_0(\sigma,\sigma+u/2]-1\big)^+
$$
por conservación y no negatividad del exceso de entrada. El requisito de una marca de cero en la segunda mitad tiene probabilidad $\ge1-e^{-1/2}$ independiente de las cuentas en la primera mitad. Por la propiedad de Markov fuerte de los relojes la diferencia de esas cuentas es la de dos Poisson independientes de media $u/2$. La esperanza de la parte positiva indicada es $\ge c_2\sqrt u$ por el límite normal para $u$ grande, y por positividad y continuidad en el resto de $[1,\infty)$. Esto prueba (4).

Tomemos $\lfloor\ell/u\rfloor$ intervalos consecutivos de longitud $u$ desde cero y la primera transferencia en cada uno, si existe. Son paradas con la indicación de éxito conocida en la parada, y se puede usar (4) multiplicando por esa indicación. Cada instante está en a lo sumo dos de los intervalos de duración $u$ posteriores a esas paradas. Además todos esos pagos están dentro de $(0,2\ell]$ y sólo se cuentan si $Z_0(0)>Z_0(\ell)$. Así (2) da
$$
       c_1\lfloor\ell/u\rfloor q(u)\sqrt u
                             \le 2 C M/\sqrt N .
$$
Esto da el mayorante de (1). Para $u\le1$ y para la intensidad misma usamos $q(u)\le u p_t$ y $p_t\le C/\sqrt H$ de [225].

## 4. Un estado inicial y una inclinación de un reloj

Hay constantes $0<b\le1$, $C_0\ge1$ con
$$
   E_0=\{\omega_0(0)\ge bM,\ -C_0 M\le\eta_0(0)\le0\},\qquad
                       \Pr(E_0)\ge c_3/\sqrt N .                  \tag{5}
$$
Por [228, §4] a tamaño uno se tiene el minorante para la sola condición de masa eligiendo $b$ pequeño. En ese evento el caso $\eta_0(0)>0$ tiene probabilidad $\le p_t$ por la compensación de [225, §1], despreciable por el mayorante de (1). La otra cola se acota por [228, (1)] para el incremento espacial de un sitio sobre $\{\omega_0(0)>0\}$, recordando $|r+\delta|\le C M$, y eligiendo $C_0$ grande.

Condicionamos en $E_0$ y ponemos $a=-\eta_0(0)$, $0\le a\le C_0M$. Sea $T=\theta\ell$ con $\theta>0$ fijo pequeño a elegir. Sólo en $(0,T]$ cambiamos la tasa del reloj cero a
$$
          \lambda=1-\frac{a+b M/3}{T}.
$$
Condicionalmente al estado inicial esta tasa es determinista y está entre $1/2$ y $1$ para $\ell$ suficientemente grande. Los demás relojes conservan su ley y la independencia condicional. En particular $R_{-1}(0,T]$ conserva su distribución porque los gradientes de filas $\le-1$ evolucionan sin mirar la fila cero. Denotemos por $\widehat P$ la ley condicionada e inclinada y por $\widehat{\mathbb E}$ su esperanza. Respecto de la ley sólo condicionada en $E_0$, el cociente de probabilidades es
$$
   L=\lambda^{P_0(0,T]}e^{(1-\lambda)T},\qquad
     \mathbb E[L^2\mid E_0]\le
            \exp\big((C_0+b/3)^2/\theta\big),                    \tag{6}
$$
integrando primero dado el estado inicial.

Para $t\in[0,T]$ definimos $P(t)=P_{-1}(0,t]$, $Q(t)=P_0(0,t]$. Fijemos $\zeta=b/(100(C_0+1))$. Con $\widehat P$-probabilidad $\ge 3/4$ podemos imponer
$$
 \begin{split}
        \sup_{t\le T}|P(t)-t|+\sup_{t\le T}|Q(t)-\lambda t|
                    &\le bM/100,\\
        R_{-1}(0,T]&\le bM/100,\qquad Q(T)>Q((1-\zeta)T).
 \end{split}                                                       \tag{7}
$$
Para los dos máximos se usa Doob con segundos momentos $\le4T$ para cada máximo al cuadrado, luego (3) y (5) para los pagos de entrada, y para la última condición un fallo $\le e^{-\zeta T/2}$. Se elige $\theta$ suficientemente pequeño en función de las constantes anteriores y después $\ell$ grande.

Consideremos el exceso $A(t)$ que pagaría el sitio con la misma entrada inicial $\eta_0(0)=-a$, los mismos $P,Q$ y sin pagos adicionales procedentes de su vecino. Por la actualización,
$$
 \begin{split}
    A(t)&=\max\left(0,\max_{s\le t:\,\Delta Q(s)=1}
                           (-a+P(s)-Q(s-))\right),\\
    R_0(0,t]&=\max\left(0,\max_{s\le t:\,\Delta Q(s)=1}
                  (-a+P(s)+R_{-1}(0,s]-Q(s-))\right) .
 \end{split}                                                       \tag{8}
$$
En efecto en cada marca se suma la parte positiva del gradiente previo, que ya tiene restado el exceso acumulado hasta ese instante. Las cuentas no tienen marcas simultáneas casi seguramente. Por ser $R_{-1}$ no decreciente, todo incremento positivo de $A$ produce al menos el mismo incremento en $R_0$ en esa misma marca.

En (7), todo valor en el segundo máximo de (8) está acotado por $b M/3+2b M/100+1<bM/2$ para $M$ grande. En el primer máximo, una marca en el último tramo de longitud $\zeta T$ da al menos
$$
       bM/3-\zeta(a+bM/3)-b M/100\ge bM/4 .
$$
Como $\omega_0$ empieza con al menos $bM$, recibe cantidades no negativas y sólo puede disminuir con los pagos de $R_0$, permanece positiva en todo el intervalo. En consecuencia en (7) cada incremento de $A$ está en una marca de transferencia discrepante y $A(T)\ge bM/4$.

## 5. Número de intervalos con un pago

Fijemos $1\le u\le T$ y partamos $(0,T]$ en intervalos de longitud $u$ y un último de longitud a lo sumo $u$, sin intervalo vacío. Denotemos por $Y_i$ el incremento de $A$ en el intervalo $i$. Afirmamos
$$
                  \widehat{\mathbb E}\sum_i Y_i^2
                                      \le C M\sqrt u .            \tag{9}
$$
El parámetro $a$ y la tasa se pueden fijar por condicionamiento. Primero,
$$
  \widehat{\mathbb E} A(T)
         \le 1+(1-\lambda)T+C\sqrt T\le C M
$$
por (8) y las máximas de Poisson. En cada marca con salto positivo de $A$ el gradiente de este sistema sin exceso de entrada se reinicia en $-1$. Por la misma fórmula (8), en el resto del intervalo el aumento medio adicional dado el pasado es $\le C(1+(1-\lambda)u+\sqrt u)\le C'\sqrt u$. Para la última desigualdad usamos $(1-\lambda)\sqrt u\le(C_0+b/3)/\sqrt\theta$. Sumando con el peso del salto ya observado se acota por $C M\sqrt u$ la contribución de los pares de saltos distintos a (9).

Para la diagonal, prolonguemos los dos Poisson con las mismas tasas hasta la primera marca de $Q$ posterior a $T$. Después de una marca de $Q$, o al inicio, el gradiente es $-k$ con $k$ entero no negativo. El número $J$ de llegadas de $P$ hasta la siguiente marca de $Q$ tiene cola $\Pr(J\ge j)=(1+\lambda)^{-j}$ para $j\ge0$. El pago es $(J-k)^+$. Su segundo momento es a lo sumo una constante absoluta por el primero, por la propiedad sin memoria y $\lambda\ge1/2$. La decisión de incluir la **siguiente** marca en la lista prolongada sólo requiere que la precedente esté antes de $T$, con inclusión automática en el primer paso. Se pueden sumar esas comparaciones condicionales por Tonelli. El pago extra incluido tras $T$ tiene media acotada por una constante, pues es a lo sumo el número de llegadas desde la última marca anterior a $T$ (o cero inicial) hasta la primera posterior. El intervalo tiene duración media $\le 2/\lambda$ y lo define sólo $Q$, independiente de $P$ dada la entrada inicial. Esto prueba (9).

Por Markov con (9) y por (7), con $\widehat P$-probabilidad al menos $1/2$, ocurren (7) y $\sum_iY_i^2\le C M\sqrt u$ con constante ampliada. Por Cauchy–Schwarz la cantidad de intervalos con $Y_i>0$ es en ese evento al menos
$$
                         \frac{(bM/4)^2}{C M\sqrt u}
                                    \ge c_4 M/\sqrt u .
$$
Todos esos intervalos contienen un evento real de discrepancia de los dos perfiles con los relojes observados. Usando (6) y Cauchy–Schwarz en el cambio de ley, la probabilidad de tener al menos esa cantidad de intervalos con eventos, bajo la ley original condicionada en $E_0$, está acotada inferiormente por una constante positiva independiente de $u,\ell,N$.

Volvemos a la ley ordinaria por (5). La esperanza del número de intervalos con un evento real es $\ge c_5 M/\sqrt{u N}$. Por estacionariedad es a lo sumo $\lceil T/u\rceil q(u)$, luego $q(u)\ge c_6\sqrt{u/H}$. Para $T\le u\le\ell$ basta usar $q(T)$ y que $\theta$ es fija. Para $0<u<1$, una cobertura de $(0,1]$ por $\lceil1/u\rceil$ intervalos da $q(u)\ge u q(1)/2$. También $p_t\ge q(1)$. Concluye (1).

## 6. Por qué hace falta la escala de un reloj

La cota por el cono total de Poisson en el tomo VIII cap. 187 §3 de la línea superior, en la versión revisada de [225, §4], por sí sola usa un número de sitios de orden $u$ para un tiempo físico $u$. Si se combina con (1) de [227] sólo se obtiene $C\sqrt{u/N}$, perdiendo $\sqrt\ell$. En el cap. 216 §1 del tomo X, misma versión y control de [225], la secante de $v$ para el minorante de intensidad se mantiene separada de cero en un compacto interior. Aquí la secante es del orden $1/\ell$. Las pruebas de §§2–5 usan en cambio [228] a tamaño uno, la positividad de la transferencia, los dos Poisson y el costo explícito (6). Los relojes de tasa modificada sólo se usan para un minorante de probabilidad de un evento de duración acotada por $\ell$, y se restablece la ley original antes de utilizar la estacionariedad.
