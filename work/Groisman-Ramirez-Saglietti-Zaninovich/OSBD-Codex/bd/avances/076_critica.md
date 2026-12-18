# 076 · Altura y última marca al acercarse al precio crítico vertical

14 de diciembre de 2026, versión 1. Ley de BD lateral bilateral a tasa uno sobre $\mathbb Z$, con entrada plana ($k=1$) o semilla de valor cero en cero ($k=2$). Se lee en cero a horizonte $T$. Usamos 001 v2 §1, 002 v2 §1, 008 v1 §3, 010 v2 §2, 014 v2 §1, 019 v1 §2, 064 v1, 073 v1 y 074 v2 §§2–3. Se desarrolla la adenda B al dictamen de 064, aplicando el cambio de intensidad directamente antes de la última actualización.

## 1. Densidad del tiempo de la última marca

Usamos $G_T,D_t,L_T$ de 064. Sea $\lambda_*=1/v_0$, $v_0=v(0)$ y para $\lambda\ge0$
$$
   Z_T(\lambda)=e^T\mathbb E e^{-\lambda G_T}
       =1+\int_0^T H_\lambda(t)\,dt,\qquad
      H_\lambda(t)=e^t\mathbb E e^{-\lambda D_t}.
$$
Bajo el peso $e^{-\lambda G_T}$, normalizado para definir $\mathbb P_\lambda$, (391) da la ley de $L_T$ con un átomo de masa $1/Z_T(\lambda)$ en cero y esa densidad $H_\lambda/Z_T(\lambda)$ en $(0,T)$. Dado $L_T=t>0$, $G_T$ tiene la ley de $D_t$ con el peso exponencial a precio $\lambda$. Escribimos $\ell(t)=\log(2+t)$, $e(t)=(t/\ell(t))^{2/3}$.

Para todo $d>c_*$, con $c_*$ de (45), y $t\ge2$, uniformemente en un entorno fijo de $\lambda_*$ contenido en $(0,3/(2v_0))$,
$$
 \begin{aligned}
   c_d \left(\frac t{\ell(t)}\right)^{\gamma(\lambda)}
      &\le e^{(\lambda v_0-1)t} H_\lambda(t)
                  \le C\exp(C e(t)),\\
      \gamma(\lambda)&=k\lambda^2 v_0^2/(4d).
 \end{aligned}
 \tag{479}
$$
La cota superior es (389) con 073.


Para la inferior usamos (468) en las bandas de velocidades $[-d,d]$, a horizonte $t$ y con los extremos espaciales en cero, con $b=-\lambda v_0/(2d)$. Ello vale simultáneamente para $h_{-1}(t),h_0(t),h_1(t)$, con las excepciones sumadas. En efecto la traslación por una columna de la banda final se absorbe a edades grandes al usar un margen angular algo menor en la prueba. En la semilla, en los vecinos se exige también acceso, cuyo fallo cuesta exponencialmente poco por (10) de 002 v2 §4. Las constantes se eligen uniformemente para $b$ acotado. En el cambio total de tiempo, con $L=\log(\theta't/(K\log t))$, la media de $D_t$ es a lo sumo $v_0(t+k b L)+C$ por la cota del plano en cero y la actividad media acotada de (393). El paso a la ley de cambio local cuesta $o(1)$ en esa media por (468), Cauchy y el cono. Así Jensen y la primera línea de (466) dan
$$
       \log H_\lambda(t)
            \ge (1-\lambda v_0)t+
                    k(-\lambda v_0 b-d b^2)L-O(1).
$$
Esto prueba (479), ajustando tiempos acotados por Jensen.

En particular para $\gamma=k/(4d)$ y $\epsilon>0$ suficientemente pequeña, con $C(\lambda)$ de (392),
$$
 \begin{aligned}
   Z_T(\lambda_*)&\ge c_d T (T/\ell(T))^\gamma,\qquad T\ge2,\\
   C(\lambda_*+\epsilon)&\ge
                c_d \epsilon^{-1}
                        \left(\epsilon^{-1}/\ell(\epsilon^{-1})\right)^\gamma .
 \end{aligned}
 \tag{480}
$$
Se integra en la mitad superior de $[0,T]$ y en $[\epsilon^{-1},2\epsilon^{-1}]$ respectivamente.


## 2. Localización bajo inclinación variable

Supongamos $T\to\infty$ y $\lambda_T\to\lambda_*$ desde cualquiera de los lados o con igualdad. Escribamos $u_T=v_0\lambda_T-1$ y
$$
              N_T=\min(T,1/u_T^+),
$$
con $1/0=+\infty$. Entonces hay $a_0>0$ tal que bajo $\mathbb P_{\lambda_T}$, con probabilidad que tiende a uno,
$$
   L_T\ge a_0(\log N_T)^{3/2}\log\log N_T .
 \tag{481}
$$
En efecto, por (479) en $[N_T/2,N_T]$, para $\gamma'<\gamma$ positiva,
$$
                  Z_T(\lambda_T)\ge c N_T^{1+\gamma'}.
$$
Por otro lado si $u_T<0$ el factor $e^{-u_T t}$ de la integranda crece con $t$. Para acotar la probabilidad de tiempos pequeños se lo puede retirar en numerador y denominador, pues el intervalo del numerador precede al usado en el denominador. Si $u_T\ge0$ basta acotarlo por uno en el numerador y por debajo por $e^{-1}$ en el intervalo del denominador. Por tanto para $2\le w<N_T/2$,
$$
         \mathbb P_{\lambda_T}\{L_T\le w\}
              \le C(1+w)\exp(C e(w))N_T^{-(1+\gamma')}.
$$
Tomando $w$ como en (481) con $a_0$ pequeño se obtiene el resultado.

Para cada $0<a<k v_0/(4c_*)$, con extremo derecho infinito si $c_*=0$, existe $A<\infty$ tal que, con probabilidad que tiende a uno,
$$
         a\log L_T\le v_0 L_T-G_T\le A e(L_T).
 \tag{482}
$$
Se entiende en $L_T>0$. En particular $G_T/L_T\to v_0$ en probabilidad con cualquier convención en cero.


Para probar (482), elijamos $d>c_*$ y después un entorno de $\lambda_*$ tan pequeño que $\gamma(\lambda)-\lambda a$ esté separado de cero por abajo por una constante positiva. Dado $L_T=t\ge2$, para la pérdida menor que $a\log t$ se acota el peso por el valor en el umbral y la normalización por (479). Así el fallo cuesta a lo sumo $C t^{\lambda a}(\ell(t)/t)^{\gamma(\lambda)}$. Para la pérdida mayor que $z$, se usa (389) mejorada con $\lambda+\eta$ y $\eta>0$ fijo pequeño, obteniendo el mayorante $C\exp(C e(t)-\eta z)$. Basta tomar $z=A e(t)$ y usar (481).

## 3. Dos regímenes exteriores

Si $u_T<0$ y $|u_T|T/e(T)\to\infty$, entonces bajo $\mathbb P_{\lambda_T}$
$$
          T-L_T=O_{\mathbb P}\big(e(T)/|u_T|\big),
                       \qquad G_T/T\longrightarrow v_0
                        \quad\text{en probabilidad}.
 \tag{483}
$$
En efecto $Z_T\ge c e^{|u_T|T}$ por (479) aplicada en el intervalo de longitud uno anterior a $T$. Hasta $T-y$ la integral más el átomo es a lo sumo $C(1+T)e^{|u_T|(T-y)+C e(T)}$ para $0\le y\le T$. Se sigue (483) usando (482).

Si $u_T>0$, pongamos
$$
          W(u)=u^{-3}\ell(1/u)^{-2}\quad(u>0).
$$
Se tiene para $A'$ fijo suficientemente grande,
$$
 \begin{aligned}
    \mathbb P_{\lambda_T}\{L_T>A' W(u_T)\}&\longrightarrow0,\\
   0\le C(\lambda_T)- Z_T(\lambda_T)&\le
      C' u_T^{-1}\exp(-u_T T/2)
                      \quad\text{si }T\ge A' W(u_T).
 \end{aligned}
 \tag{484}
$$

Para $u>0$ pequeño y $t\ge A' W(u)$ se tiene $C e(t)\le u t/2$ eligiendo $A'$ grande, pues $\ell(W(u))\sim3\log(1/u)$ y $e(t)/t$ decrece. Integramos la cota superior de (479) en la cola a partir de $A' W(u_T)$ o de $T$ respectivamente. El primer mayorante tiende a cero aun antes de normalizar. Para el régimen de la segunda línea, la ley de $(L_T,G_T)$ está a distancia en variación total a lo sumo el mismo error de la ley sin corte superior de 064 §3 a ese precio móvil. Además $T\ge A'W(u_T)$ sigue de $u_T T/e(T)\to\infty$ a $T$ grande. En efecto esta última condición da $u_T^3 T\ell(T)^2\to\infty$ y si $u_T\le T^{-1/4}$ se tiene $\ell(1/u_T)\ge \ell(T)/5$, mientras que en el resto ya $u_T^3 T\ge T^{1/4}$. En particular en esa situación $L_T/T$ y $G_T/T$ convergen en probabilidad a cero por (482) y (484). La escala de $L_T$ en el punto crítico exacto queda abierta.
