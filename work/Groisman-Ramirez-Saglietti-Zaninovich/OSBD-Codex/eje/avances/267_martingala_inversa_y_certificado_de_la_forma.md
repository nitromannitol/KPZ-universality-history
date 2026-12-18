# Martingala inversa y un certificado más estrecho de la forma

**14 de diciembre de 2026. Objetivo A.** Integramos la variante del dictamen de [261, §3], verificada en una segunda revisión. La prueba del cierre de los intervalos de [261] se puede dar a toda pendiente sin la desigualdad (Gauss) y con una malla más corta. La desigualdad exponencial que usaremos es de un solo lado.

## 1. Una función para las listas de premios

Adaptamos la nota [B] de la línea de densidad fija, §§2–2.1, versión 8501c429bd373fb1. Los controles de equilibrio y preliminares citados en el segundo dictamen de [261] revisan el mecanismo con entrada estacionaria. Probamos la versión con promedios temporales directamente desde [208, (1)–(2)]. Así no se utiliza un control de equilibrios en compactos interiores. Escribimos $\mathcal V(s)$ para el flujo de [208, (1)] y $W_t(s)$ para el máximo afín hacia la fila cero. Para todo $s\in\mathbb R$, $\alpha,T>0$,
$$
 \mathbb E\exp\{\alpha(W_T(s)-T\mathcal V(s))\}
    \le\exp\{T(e^{\alpha\mathcal V(s)}-1-\alpha\mathcal V(s))\}.      \tag{1}
$$

Fijemos $s$ e iniciemos las alturas en $h_i(0)=-si$. Por traslación $h_i(t)+si$ tiene la ley de $W_t(s)$. Para cada vector de precios $A$ con entradas enteras en un soporte finito no vacío y $-\infty$ en las demás, sea
$$
     F_A(h)=\max_i(A_i+h_i),\qquad
     U_R(A)=R^{-1}\int_0^R\mathbb E[F_A(h(t))-h_0(t)]\,dt .
$$
Por Jensen, $U_R(A)\ge\max_i(A_i-si)$. Las primeras medias son finitas por [208, §1] y monotonía de las alturas en tiempo acotado. La compensación de los saltos de $h_i$, de amplitud $1+\eta_i^+$ para $\eta_i=h_{i-1}-h_i$ justo antes de la marca, da
$$
       R^{-1}\int_0^R\mathbb E|\eta_i(t)|\,dt
                =2(\mathbb E W_R(s)/R-1)-s .
$$
En efecto $\mathbb E\eta_i(t)=s$ y la compensación positiva se puede aplicar por monotonía. La expresión permanece acotada por [208, (2)] al crecer $R$. Sumando entre cero y las filas de cada soporte se ve que $U_R(A)$ permanece acotada para cada lista fija. La familia de listas es numerable y por extracción tenemos $U_R(A)\to U(A)$ en una misma sucesión $R\to\infty$.

Una marca en $i$ antepuesta a la lista $A$ la cambia a $R_iA$, con nuevos valores $A_i+1$ en $i$ y $\max(A_{i-1},A_i+1)$ en $i-1$ y sin otros cambios. Es la identidad de $F_A$ tras la actualización de $h_i$. El aumento es no negativo, nulo fuera del soporte y acotado por el aumento de esa fila. Al compensar para $F_A$ sin reanclar se obtiene
$$
 \sum_i(U_R(R_iA)-U_R(A))
       =\frac{\mathbb E F_A(h(R))-F_A(h(0))}{R}
                          \longrightarrow\mathcal V(s).
$$
El ancla se cancela a la izquierda. El límite a la derecha usa el límite en primera media para cada una de las finitas filas. De aquí $p_i(A)=U(R_iA)-U(A)\ge0$ y $\sum_i p_i(A)=\mathcal V(s)$ para toda lista.

Leemos los relojes hacia atrás desde el destino cero, con lista inicial $A(0)$ igual a cero sólo allí. Se tiene $U(A(0))=0$. Al terminar, $A(T)$ contiene los premios de semilla desde todos los orígenes viables, de modo que $U(A(T))\ge W_T(s)$. Por la no negatividad de los saltos y la masa total,
$$
          \sum_i(e^{\alpha p_i(A)}-1)\le e^{\alpha\mathcal V(s)}-1 .
$$
Por tanto $\exp\{\alpha U(A(t))-t(e^{\alpha\mathcal V(s)}-1)\}$ es una supermartingala local positiva. Se puede detener al alcanzar un número prefijado de marcas en el soporte activo. Antes de la parada sólo se usan finitas listas de valores acotados en su soporte. En todo horizonte finito hay casi seguramente finitas marcas activas por el cono de [208, §1]. Retirando la parada con Fatou y usando el mayorante de $W_T$ se obtiene (1). La extracción de $U$ puede depender de la pendiente elegida, pues el lado derecho de (1) ya no involucra esa elección auxiliar.

## 2. Costo del extremo superior

Para $\lambda\ge4$ sea $s_*=\lambda b_\lambda-g(\lambda)$, para cualquier apoyo $b_\lambda$. Con $T=m\lambda$ conservamos los intervalos, truncamientos y malla de [261, §§1–3], con **el solo cambio**
$$
          L=\lceil\sqrt T\rceil,\qquad b=1+1/L,\quad
          \theta=\log b,\quad J=\lceil LT\rceil .
$$
Por concavidad y $\lambda\le g(\lambda)\le\lambda+2\sqrt\lambda$ se tiene, para cualquier apoyo,
$$
  1\le b_\lambda\le1+\frac{2\sqrt\lambda}{\lambda-1},\qquad
  |s_*|=|\lambda b_\lambda-g(\lambda)|\le(8/3)\sqrt\lambda .
$$
El primer extremo se obtiene enviando la otra punta a infinito y el superior usando $g(1+)\ge1$. Por [208, (3)] se tiene $\mathcal V(s_*)=b_\lambda\le7/3$. Para $m\ge64$ se cumple $|\theta s_*|\le1/3$ y existe $x$ en la malla $[1/2,2]\cap J^{-1}\mathbb Z$ con $|s-s_*|\le4/T$ para $s=\log x/\theta$. Entonces $\mathcal V(s)\le 7/3+4/T<3$.

Aplicamos (1) con $\alpha=2\theta$. Para $u=\alpha\mathcal V(s)\le6/\sqrt T\le3/8$ se cumple
$$
                     T(e^u-1-u)\le Tu^2 e^u/2
                                   \le18 e^{3/8}<27 .
$$
Como en [261, §3], por Cauchy–Schwarz con la cantidad de orígenes viables, de norma segunda $\le T+2$, el extremo superior elegido por mínimo sobre la malla, antes del redondeo y con la corrección $\rho=2^{-D}+(D+1)2^{-7D}$ de [261, (2)], supera a $g$ en a lo sumo
$$
        \frac{4(1+\lambda)}{T}
            +\frac{\log(T+2)+27/2+\rho}{m\theta}.                  \tag{2}
$$
Aquí la suma exacta $Z_T$ es al menos uno y se usó $|\mathcal V(s)-\mathcal V(s_*)|\le |s-s_*|$. Como $1/\theta\le L+1$, por el mismo extremo inferior de [261] resulta para $\lambda\to\infty$, $m\le\lambda^\nu$ de grado fijo, un ancho
$$
                         O_\nu(\sqrt{\lambda/m}\log(2+T)).
$$
Para $m<64$ se usa la intersección con $[\lambda,a(\lambda)]$. Se puede conservar el costo de redondeo de $1/m$ en cada extremo. Así en [261, §4] basta altura $O(\ell^{2Q+2})$ para el orden $Q$ de los tres intervalos de valor. A $\lambda$ fija se sigue teniendo cierre por [56] y (2). La mejora de tamaño no elimina la enumeración de palabras.
