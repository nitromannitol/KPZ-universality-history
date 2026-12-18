# Inversión de varias alturas de una misma muestra

## 1. Frecuencias ordenadas

Tomamos (Destinos) y las convenciones de [destinos](destinos.md). El control es uniforme en esas configuraciones, en el compacto de pendientes bajo (CU) y en todos los enteros que se consulten. Sean $G$ un test de módulo y constante Lipschitz a lo sumo uno del campo $\mathcal A_T$ y $z_j\in(h_j+\mathbb Z)/b_0$. Usamos la función $\phi$ de [bandas](bandas.md), con sus subíndices de frecuencia. Fijemos enteros positivos
$$
            n_m=1,\qquad n_i=H n_{i+1},\qquad
              H>2(m+1)/\beta
$$
donde $\beta$ es el de (DetalleDestino). Sea $R_j(L)=L^{n_j}$ y
$$
     P_j(L)=
       \begin{cases}
          \phi_{R_j(L)}(X_j-z_j),&R_j(L)<\pi b_0/8,\\
          b_0 \mathbf1_{\{X_j=z_j\}},&R_j(L)\ge\pi b_0/8 .
       \end{cases}
$$
Para $L\ge L_0$ se tiene
$$
    \left|\mathbb E G(\mathcal A_T)
                 \left(\prod_{j=1}^m P_j(2L)-\prod_{j=1}^m P_j(L)\right)
                 \right|\le C L^{-\eta},\qquad \eta=\beta/2,
 \tag{DetalleVector}
$$
y por tanto
$$
   \left|b_0^m \mathbb E[G(\mathcal A_T)\mathbf1_{\{X=z\}}]
           -\mathbb E G(\mathcal A_T)\prod_{j=1}^m P_j(L)\right|
                \le C L^{-\eta},\qquad X=(X_j)_{1\le j\le m}.
 \tag{InversionVector}
$$
Igualmente
$$
            \sup_{k\in\mathbb Z^m}
              b_0^m\mathbb P\{N_j=k_j\ \forall j\}\le C .
 \tag{MasaVector}
$$
El número de consultas se fija antes de tomar el límite. Los exponentes de suavizado y las constantes pueden deteriorarse con él.

## 2. Inducción sin condicionar por un átomo

Probamos las tres afirmaciones conjuntamente por inducción en $m$, partiendo de la cota trivial (MasaVector) para el producto vacío. Telescopamos el cambio de $L$ a $2L$ en orden creciente de $i$. Sólo cuentan los $i$ con $R_i(L)<\pi b_0/8$. El factor cambiado $P_i(2L)-P_i(L)$ es suma de a lo sumo $n_i+1$ núcleos de [destinos](destinos.md) con
$$
              R_i(L)\le Q\le 2^{n_i}R_i(L),
                    \qquad Q\le\pi b_0/4.
$$
Si ambos son suaves se usan los detalles diádicos. Si hay paso al átomo, se llega por esos detalles al primer doble de la sucesión que alcanza $\pi b_0/8$ y se usa $J_Q$ allí. La identidad puntual en la red es $b_0\mathbf1_{\{X_i=z_i\}}=\phi_Q(X_i-z_i)+J_Q(X_i-z_i)$. En cada detalle ordinario el soporte superior es $4Q<\pi b_0$.

El peso $W=\prod_{j<i}P_j(2L)$ tiene módulo $\le C\prod_{j<i}(2L)^{n_j}\le C Q^{A}$ con un $A$ fijo aun para los factores saturados. Para cada factor
$$
        b_0^{-1}\sum_{x\in(h_j+\mathbb Z)/b_0}|P_j(2L;x)|\le C
$$
donde se evalúa en $X_j=x$. Para el suave se suma una cota de Schwartz a paso $R_j(2L)/b_0\le\pi/8$ y para el átomo la suma normalizada es uno. Por (MasaVector) aplicada sólo a los $i-1$ destinos anteriores se sigue $\mathbb E|W|\le C$.

Todos los factores posteriores están en la parte suave. Si $i<m$, el producto de éstos con $G$ tiene módulo y constante Lipschitz en las variables de (DetalleDestino) acotados por
$$
                    C L^{(m+1)n_{i+1}}\le C Q^{\beta/2}.
$$
En efecto $\|\phi_r\|_\infty\le Cr$ y $\|\phi_r'\|_\infty\le Cr^2$. Si $i=m$ se usa sólo $G$. Normalizando este test, (DetalleDestino) da un costo $\le C Q^{-\beta/2}$ por término. Las sumas finitas prueban (DetalleVector). Sumando en $2^l L$ se obtiene (InversionVector), pues a partir de cierto nivel todos los factores son exactos. A $L=L_0$ fijo el producto inicial es acotado, incluidas las posibles saturaciones. Esto prueba (MasaVector) en dimensión $m$ y cierra la inducción. No se ha exigido una probabilidad inferior para las alturas anteriores.

También se cumple (DetalleVector) para $z\in\mathbb R^m$ arbitrario si todos los factores continúan suaves al doblar. Los núcleos ordinarios de (DetalleDestino) y las sumas de Schwartz usan exactamente las mismas cotas ante una traslación real de los niveles.


## 3. Aproximación de la ley condicional del paisaje

Pongamos $V=\mathcal L|_{\mathcal K_R}$, $Y=(\mathcal L(v_1),\ldots,\mathcal L(v_m))$. Hay una única desintegración continua en medidas positivas finitas de la forma
$$
             \mathbb P\{V\in df,Y\in dz\}=\Pi_z(df)\,dz .
$$
Su norma BL es acotada y su módulo de continuidad en $z$ es Hölder de exponente positivo. Con $z(k)=((k_j+h_j)/b_0)_j$,
$$
  \boxed{\displaystyle
    \sup_{k\in\mathbb Z^m}
     \left\| b_0^m\mathbb P\{\mathcal A_T\in\cdot,\ N=k\}
                   -\Pi_{z(k)}\right\|_{\rm BL}
                     \le C e^{-c_1(\log T)^{1/40}} .}
 \tag{PuenteVector}
$$
En particular $p(z)=\Pi_z(1)$ es una densidad conjunta Hölder y acotada. Donde $p(z(k))\ge e>0$ la comparación se puede normalizar a leyes de probabilidad a la misma tasa con constante según $e$. Los núcleos para cajas mayores son compatibles por restricción y en cada nivel con $p(z)>0$ la probabilidad normalizada vive en campos con los valores prescritos. Para este último hecho se puede pasar a medidas condicionadas en cubos decrecientes por continuidad de las evaluaciones.

En efecto a $L$ fijo aplicamos (DetalleVector) en el régimen suave y pasamos a $T\to\infty$ por (PaisajeConTasa) de [campo en cuatro argumentos](../campo/campo.md) y la interpolación de [campo §2](campo.md). Los detalles de
$$
          p_{G,L}(z)=\mathbb E\left[G(V)
                    \prod_j\phi_{L^{n_j}}(Y_j-z_j)\right]
$$
quedan acotados por $C L^{-\eta}$. Por suma sobre los dobles hay un límite uniforme continuo que es densidad de la ley con signo ponderada por $G$, por la identidad aproximada producto. La unicidad de la densidad continua da el mismo límite $p_G$ para cualquier $L$ inicial. Es acotado y
$$
         \|p_G-p_{G,L}\|_\infty\le C L^{-\eta},
        \qquad \|\nabla p_{G,L}\|_\infty\le C L^D,\quad
                         D=n_1+\sum_j n_j.
$$
Con $L$ de orden $\|z-z'\|^{-1/(D+\eta)}$ se obtiene el exponente $\eta/(D+\eta)$, uniforme en $G$. Las medidas positivas de la ley conjunta sobre cubos de centro $z$ divididas por su volumen son de Cauchy en norma BL porque sus integrales de $G$ son promedios de $p_G$. Por el argumento de completitud de [condicional §2](condicional.md) convergen a medidas finitas positivas $\Pi_z$ que realizan todos esos $p_G$. Esto prueba la existencia, las identidades de desintegración y por continuidad la unicidad y compatibilidad.

Finalmente tomamos $J=\exp(\kappa(\log T)^{1/40})$ de (PaisajeConTasa) y $L=J^{1/(2D)}$. Todos los factores son suaves. En el acoplamiento, el costo de reemplazar crudos e interpolación por el paisaje en el producto con $G$ es $\le C L^D/J$. En efecto los crudos tienen error $\le J^{-5}$ salvo fallo de probabilidad $\le C J^{-70}$ y la interpolación cuesta menos que $J^{-1}$ salvo costo rápido en $T$ por (ModuloLocal) a $Q=T^{1/3}$. En los fallos se paga dos veces el módulo del producto. Con (InversionVector) y la cota para $p_G-p_{G,L}$ se obtiene (PuenteVector).

## 4. Una tasa de potencia en una sección de Airy

En el caso especial $v_j=(0,0;y_j,1)$, $|y_j|\le R$ y $|y_j-y_l|\ge\Delta$ para $j\ne l$, hay $\kappa_0>0$ tal que
$$
       \sup_{k\in\mathbb Z^m}
           |b_0^m\mathbb P\{N=k\}-p(z(k))|\le C T^{-\kappa_0}.
 \tag{AiryLocalVector}
$$
Aquí $p$ es la densidad de $(\mathcal A_2(y_j)-y_j^2)_j$. La afirmación escalar se refiere a las masas conjuntas y no da esa tasa para el campo.

Tomamos $L=T^\delta$ con $\delta>0$ pequeño y $G=1$. En [semilla](../cuantitativo/semilla.md) elegimos $m_0=\lfloor cT\rfloor$ como centro. La aproximación en ortantes inferiores de (SemillaPotencia) en $y'_j=(d_j-m_0)/(\tau B^2)$ tiene costo $C T^{-a_0}$ para algún $a_0>0$. Aplicamos la integración por partes producto a las $m$ funciones de Schwartz trasladadas, escribiendo cada una como integral de su derivada desde el punto hasta infinito con signo negativo. El error para el producto es $\le C T^{-a_0}\prod L^{n_j}$. Para cambiar $y'_j$ por $y_j$ se usa (ModuloLocal) en el continuo con $Q=T^{1/3}$, $\omega=1/2$, en una caja ampliada, pues $|y_j-y'_j|\le C T^{-2/3}$. El costo es $\le C L^D T^{-1/24}$ más un error rápido pagando el módulo. Con $\delta D<\min(a_0,1/24)/2$ y las dos aproximaciones a costo $C L^{-\eta}$ se obtiene (AiryLocalVector).

Tanto aquí como en §3 la ley de $N$ está a distancia de variación total de la de $(\lfloor b_0Y_j-h_j+1/2\rfloor)_j$ a lo sumo $C T^{-\kappa_1}$ en este caso especial, respectivamente $C\exp[-c_2(\log T)^{1/40}]$ en general. Para verlo, al pasar en cada celda de $p$ al promedio se suma $C b_0^{-\eta/(D+\eta)}$ al error normalizado. Sea $e_T$ la suma de ambos errores. En la caja $\|z(k)\|_\infty\le e_T^{-1/(2m)}$ el costo en masa es $O(e_T^{1/2})$. La referencia fuera de ella tiene cola menor por los momentos de cualquier orden de cada marginal, que son uniformes por la ley de una punta del paisaje en $\mathcal K_R$. Por igualdad de masas totales se controla también la cola discreta. No se necesitan estimaciones de error relativo en las colas.

