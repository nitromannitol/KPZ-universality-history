# La pendiente extrema como serie de premios de excursiones

Usamos la pared de transferencia de [N255 §2](pulso.md), con la semilla en la fila cero y todos los relojes de tasa uno. Ponemos $\beta=G(1-)$, $q=\beta-1$ y $r_*=\lim_{c\uparrow1}r(c)$ como en [N251](critica_colas.md). Los resultados de segundo orden de §§2–4 **suponen $r_*<\infty$** y emplean (Contacto exacto) de [N272 §8.1](../lecturas/fila_exacta.md). No usan la curvatura, ni la comparación simultánea de ventanas del frente, ni un signo para la pendiente extrema.

## 1. Ley de una excursión positiva

El contador de la pared es $N_t$. El premio desde la semilla hasta la pared es $A_t$. Las filas estrictamente por encima de la pared llevan relojes ordinarios independientes y la fila de la pared permanece congelada. Los saltos de $N$ aplican una marca en la nueva fila al congelarla. La distancia $R_t$ de la última fila activa a la pared es una caminata reflejada. Sube a tasa uno y baja a tasa uno si es positiva. En cero, un salto de la pared da un premio de una unidad sin cambiar la distancia. En todo retorno sólo queda activa la fila de la pared y se puede reiniciar el proceso con recompensa aditiva.

En cero se espera un tiempo $L$ exponencial de tasa uno hasta que la distancia sube a uno. El número $J$ de saltos neutros de pared durante la espera es Poisson de parámetro $L$ dado $L$. El tiempo de espera y esos saltos son independientes de la siguiente excursión positiva. En efecto los dos tipos de sucesos usan esperas exponenciales frescas de tasa uno, aun si cambia la fila en espera por un salto de pared. En la salida la nueva fila recibe la altura actual de la pared más uno.

Sea $D$ el tiempo desde esa primera subida hasta el retorno, $K$ el número total de bajadas y $F$ la ganancia de altura de la pared entre esos instantes. Se incluye la marca de la primera subida en el ambiente al calcular $F$. Los triples $(D,K,F)$ son independientes, de la misma ley y se intercalan con los pares independientes $(L,J)$. El retorno es casi seguro. Escribiendo $C_n=\binom{2n}{n}/(n+1)$,
$$
 p_k=\mathbb P(K=k)=C_{k-1}2^{1-2k},\qquad
 D\mid K=k\ \sim\ \Gamma(2k-1,2),\qquad k\ge1 .
 \tag{Ley-excursión}
$$
La segunda coordenada de la gamma es la tasa. Las $2k-1$ decisiones a partir de uno tienen los dos signos equiprobables, con $k$ descensos y primer cero al final. Quitando el último descenso y bajando el origen un nivel, se cuentan caminos no negativos desde y hasta cero en $2k-2$ pasos. Por reflexión son $C_{k-1}$. Las esperas de esas decisiones son exponenciales independientes de tasa dos. Las marcas ordinarias dentro del intervalo activo no afectan la competencia entre avance y salto de pared. Así $p_k\sim k^{-3/2}/(2\sqrt\pi)$ y la cola desde $k+1$ es asintótica a $1/\sqrt{\pi k}$.

Definimos $a_k=\mathbb E[F\mid K=k]$, finito para todo $k$. Entre dos decisiones del esqueleto, a distancia $w>0$, el número de marcas interiores antes de la siguiente decisión tiene distribución geométrica en $\{0,1,\ldots\}$ con probabilidad de parada $2/(2+w)$, independiente del siguiente signo. Las filas elegidas son uniformes en las $w$ filas activas estrictamente por encima de la pared. Esta descripción da los $a_k$ por sumas positivas. Para $k$ fijo los conteos se dominan por una suma de $2k-1$ geométricas de probabilidad de parada $2/(2+k)$ y el premio por el total de marcas incluidas las del esqueleto. Un truncamiento admite control del resto por esa dominación. Por ejemplo $a_1=2+1/2$.


## 2. Control de todos los contactos

En el resto suponemos $r=r_*<\infty$ y ponemos $v=v(r)=\beta+r$. Sea
$$
 X_t=A_t+rN_t-vt,\qquad
 M(T)=\sup_{0\le t\le T:\ R_t=0}|X_t|.
$$
Se incluyen los límites desde un intervalo en contacto por la izquierda. Para cada $1\le p<\infty$ se tiene
$$
                         \|M(T)\|_p=o(\sqrt T).
 \tag{Máximo-contactos}
$$
En efecto, $p_0(t)=\mathbb P(R_t=0)\sim(\pi t)^{-1/2}$ por reflexión como en N272. Por (Contacto exacto) en la ley a instante determinista condicionada a $R_t=0$,
$$
 U_p(T)=\int_0^T\mathbb E[|X_t|^p\mathbf1_{\{R_t=0\}}]\,dt
                      =o(T^{(p+1)/2}).
$$
En tiempos acotados basta la dominación por los relojes de tasa dos de N272 §8.2. Sea $\rho$ la primera vez de contacto con $|X|\ge b>0$. Se puede buscar revisando los intervalos de permanencia en cero y los saltos neutros. Entre saltos el exceso es afín. Una igualdad justo antes de abandonar el contacto sin haberla alcanzado no se cuenta. Así $\rho$ es un tiempo de parada con $R_\rho=0$ en $\rho<\infty$, y $M(T)>b$ implica $\rho\le T$.

A partir de $\rho$ se dispone de una copia fresca $(R'_s,X'_s)$ con $R_{\rho+s}=R'_s$, $X_{\rho+s}=X_\rho+X'_s$. En $\rho\le T$ integrar $|X_\rho|^p\le 2^{p-1}(|X_{\rho+s}|^p+|X'_s|^p)$ sobre $T\le s\le2T$ con el indicador del nuevo contacto. La primera integral se mayora trayectoria por trayectoria por la integral hasta $3T$, la segunda se calcula en una copia. Se obtiene
$$
 b^p\mathbb P\{M(T)>b\}\int_T^{2T}p_0(s)\,ds
                       \le 2^{p-1}(U_p(3T)+U_p(2T)).
$$
La integral de la izquierda tiene orden $\sqrt T$. Aplicar la cota a un orden mayor e integrar la cola truncada por uno prueba (Máximo-contactos). No se usó estacionariedad en una época elegida por el futuro.

## 3. Reiniciar antes de la primera excursión grande

El exceso de una espera es $B=(1+r)J-vL$ con $\mathbb E B=-q$. El de una excursión positiva es
$$
              Y=F+rK-vD,\qquad
              \mathbb E[Y\mid K=k]=a_k-\beta k+v/2 .
$$
Es una diferencia de valores de $X$ en contactos, tomando el límite por la izquierda al abandonar cero. No se exige integrabilidad absoluta sin truncar.

En la sucesión de ciclos independientes pongamos $\nu_m=\min\{i:K_i>m\}$, $\delta_m=\mathbb P(K>m)$ y
$$
           S_m=\sum_{i<\nu_m}(L_i+D_i)+L_{\nu_m}.
$$
Es el instante de salida que comienza la primera excursión grande. La selección usa el futuro. Para una constante absoluta $a>0$ suficientemente pequeña,
$$
                \sup_{m\ge1}\mathbb E\exp(a S_m/m)<\infty .
 \tag{Corte-grande}
$$
En efecto, por la ley gamma y $p_k\le C k^{-3/2}$, uniformemente en $0<a\le1/2$,
$$
 \begin{aligned}
 \mathbb E[e^{aD/m}\mathbf1_{\{K\le m\}}]
  &=\sum_{k\le m} p_k(1-a/(2m))^{-(2k-1)}
    \le 1-\delta_m+C a m^{-1}\sum_{k\le m} k p_k\\
  &\le 1-\delta_m+C'a/\sqrt m .
 \end{aligned}
$$
El factor de la espera es $(1-a/m)^{-1}\le 1+2a/m$. Como $\inf_m\sqrt m\,\delta_m>0$, el producto es a lo sumo $1-\delta_m/2$ con $a$ pequeño. Sumando la serie geométrica y multiplicando por la masa final $\delta_m/(1-a/m)$ queda (Corte-grande).


En cada intervalo $jm\le S_m<(j+1)m$, el valor $|X_{S_m-}|$ se acota por $M((j+1)m)$. Cauchy–Schwarz, (Corte-grande) y (Máximo-contactos) en orden doble dan
$$
                       \|X_{S_m-}\|_p=o(\sqrt m).
$$
Después de normalizar por $\sqrt m$ las normas de los tramos se acotan por $C_p\sqrt{1+j}\exp[-aj/(2p)]$, y cada término tiende a cero por separado.

La suma de los excesos anteriores y de la espera actual tiene media
$$
     \mathbb E X_{S_m-}=
           \frac{-q+\mathbb E[Y\mathbf1_{\{K\le m\}}]}{\delta_m}.
$$
Se suman por separado las esperas, usadas si todos los índices anteriores fueron pequeños, y las excursiones, que exigen además que lo sea el actual. En ambos casos hay integrabilidad absoluta a $m$ fijo por la cota geométrica del §1. De $\delta_m\asymp1/\sqrt m$ resulta $\lim_m\mathbb E[Y\mathbf1_{\{K\le m\}}]=q$. Sustituyendo su media condicional, obtenemos **convergencia de la serie en su orden natural** y la identidad
$$
               \boxed{\displaystyle
          r_*=\beta-2-2\sum_{k=1}^{\infty}p_k(a_k-\beta k).}
 \tag{Serie-pendiente}
$$
En particular, sin decidir previamente si el extremo es finito, para probar $r_*>0$ bastaría
$$
        \liminf_m\sum_{k=1}^m p_k(a_k-\beta k)<(\beta-2)/2 .
$$
En efecto si el extremo es infinito la tesis ya vale, y si es finito rige la fórmula. Por [N261 §3](../lecturas/pulso_dos.md) se tiene $\beta>2$. Así bastaría por ejemplo que $a_k\le\beta k$ para todo $k$ suficientemente grande y que la suma inicial no supere cero. El signo de los términos grandes está abierto. Un valor negativo en un número finito de ensayos no lo decide.

## 4. Control por bloques

Todavía suponemos finito el extremo. Para cualquier $p\ge1$ fijo,
$$
 \sum_{m\le k\le2m} p_k\,\mathbb E[|Y|^p\mid K=k]
                        =o(m^{(p-1)/2}).
 \tag{Bloque-excursiones}
$$
En $[0,m]$ contamos las salidas positivas. Dada una salida, la excursión que sigue tiene su ley fresca, independiente de toda la historia hasta ella, incluido su instante. Las salidas tienen intensidad $\mathbf1_{\{R_{t-}=0\}}$. Por suma en el índice de salida y por compensación, el valor esperado de la suma de $|Y|^p$ sobre las salidas de $[0,m]$ con $D\in[m/2,4m]$ es
$$
     \left(\int_0^m p_0(s)\,ds\right)
                     \mathbb E[|Y|^p\mathbf1_{\{m/2\le D\le4m\}}].
$$
Trayectoria por trayectoria hay a lo sumo tres salidas así y su regreso ocurre a más tardar en $5m$. La suma queda acotada por $3(2M(5m))^p$. Esto da la cota deseada con el corte en duración. Para $m\le k\le2m$ la probabilidad condicional de fallo del corte es exponencialmente pequeña en $m$ grande por la ley gamma. La suma de geométricas de §1 y esa ley dan $\|Y\|_{2p\mid K=k}=O_p((1+k)^2)$, por lo que Cauchy–Schwarz cubre los fallos. Esto prueba (Bloque-excursiones).

Por tanto $\sum_{m\le k\le2m}p_k|a_k-\beta k|\to0$ tomando $p=1$ y usando la media de $Y$ a $k$ fijo. También $b\mathbb P(|Y|>b)\to0$ al crecer $b$. En efecto, en los bloques diádicos hasta $b^2$ se usa (Bloque-excursiones) a orden dos, dividiendo por $b^2$, y en los bloques posteriores se combina esa cota con $\mathbb P(K\ge m)\le C/\sqrt m$. Tras multiplicar por $b$ ambos lados se dominan por series geométricas contadas desde el corte y cada término a distancia acotada del corte tiende a cero. Estas afirmaciones no aseguran la convergencia absoluta de (Serie-pendiente).


También se lee el precio en las covarianzas con la duración. Si $I_m=[m,2m]\cap\mathbb Z$,
$$
 \frac{\sum_{k\in I_m}p_k\operatorname{Cov}(F,D\mid K=k)}
      {\sum_{k\in I_m}p_k\operatorname{Var}(D\mid K=k)}
       \ \longrightarrow\ v.
 \tag{Regresión}
$$
La varianza del denominador a $k$ fijo es $(2k-1)/4$ y la suma tiene orden $\sqrt m$. En la diferencia del numerador con $v$ veces el denominador queda la suma de covarianzas de $Y$ y $D$. Cauchy–Schwarz y (Bloque-excursiones) en orden dos dan $o(\sqrt m)$.


## 5. Los dos primeros valores

Este cálculo es incondicional. Aparte de $a_1=5/2$, para $k=2$ el único orden de cambios del ancho es subir dos veces y bajar dos veces. La primera y la última etapa de ancho uno aportan, cada una, un número de cobros interiores de media $1/2$. En la etapa de ancho dos, restando la altura de la primera fila activa por encima de la pared al inicio de esa etapa, las dos alturas parten de $(X,Z')=(0,1)$. La próxima decisión del ancho llega tras una exponencial independiente de tasa dos. Hasta ella $X$ aumenta en uno a tasa uno y $Z'$ se cambia en $1+\max(X,Z')$ a tasa uno, pues la fila congelada está por debajo de $X$. En la bajada la nueva pared queda a altura relativa $X+1$. Por tanto
$$
       a_2=1+\tfrac12+\mathbb E X
                   +\mathbb E\max(1,Z'-X)+1+\tfrac12
            =\tfrac92+\mathbb E(Z'-X-1)^+ .
$$
En efecto, aunque no haya ninguna marca interior al final, el último salto de pared toma el máximo de las dos alturas disponibles y suma uno. Se ha usado $\mathbb E X=1/2$.

Escribamos $u_j=\mathbb P(Z'-X=j)$ al concluir la etapa intermedia. A cada suceso se detiene con probabilidad $1/2$, se resta uno a la diferencia con probabilidad $1/4$ y se la reemplaza por uno más su parte positiva con probabilidad $1/4$. Por la ecuación de la distribución al detenerse, $4u_j=u_{j+1}$ para $j\le0$ y $4u_j=u_{j+1}+u_{j-1}$ para $j\ge2$. La fuente está en $j=1$. La solución sumable y normalizada da, para $\theta=2-\sqrt3$,
$$
 u_1=(1/3+1/(1-\theta))^{-1},\qquad
 u_{1+i}=\theta^i u_1,\quad u_{1-i}=4^{-i}u_1 \quad(i\ge1),\qquad
 a_2=\tfrac92+\frac{u_1\theta}{(1-\theta)^2}.
$$
El [muestreo por esqueleto](sonda_excursion.c) sólo proporciona diagnósticos para estos y otros valores. No se usa como prueba.

## 6. Comparación de cortes

Una vez obtenidos los cálculos de §§1–4 recibimos [N281 §7](../lecturas/compacto_frente.md), que da por otra vía (Retorno truncado) con $D\le t$. El límite coincide con el de $\mathbb E[(F-\beta D)\mathbf1_{\{K\le m\}}]$, a saber $q-r/2$, pues la media condicional de $D$ es $k-1/2$. La coincidencia de límites de dos truncamientos no autoriza a omitir el corte. N281 obtiene además las colas de índice uno de $F-\beta D$ cuando $r\ne0$ es finito. (Máximo-contactos) admite en N281 un refuerzo para todos los tiempos mediante los relojes de la orientación inversa. Aquí basta el control de contactos, obtenido a partir de N272 por parada sin una estimación simultánea previa.

