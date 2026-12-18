# Retornos a un sitio espacial ocupado y momentos de Palm

Se supone (CU) localmente en la pendiente y $\delta>0$ suficientemente pequeña según el compacto interior. Mantenemos las dos pendientes $\rho,\rho+\delta$ y la observación ordinaria del [bloque corto](bloque.md). Denotamos por $p_m=\mathbb P(J_\delta\le m)$ y $p_0=0$. Bajo $\mathbb P^\circ$ se condiciona en que haya discrepancia en la fila cero, sin sesgo de multiplicidad. $G_\delta$ es la distancia al próximo sitio ocupado a la derecha. No se trata de Palm temporal. Por [horizonte §5](paisaje/horizonte.md),
$$
 p_{m+1}-p_m=p_1\mathbb P^\circ(G_\delta>m),\qquad
 p_1\mathbb E^\circ G_\delta=1 .
$$
En particular las diferencias son no crecientes. Por (Corto) se tiene $p_1\asymp_K\delta$. Para $1\le m\le d_K/\delta^2$, con $d_K$ fijo suficientemente chico,
$$
                  \mathbb P^\circ(G_\delta>m)\asymp_K m^{-1/2}.
 \tag{RetornoCorto}
$$
En efecto por monotonía el incremento que se busca está acotado por arriba por $p_m/m\le C_K\delta/\sqrt m$. Se fija un entero $A\ge2$ suficientemente grande para que $k_K\sqrt A>2C_K$ en (Corto). Si $Am\delta^2\le1$, el incremento es al menos $(p_{Am}-p_m)/((A-1)m)\ge c_K\delta/\sqrt m$. Se divide por $p_1$. Para todo $m\ge1$ tenemos además
$$
               \mathbb P^\circ(G_\delta>m)
                       \le C_K m^{-1/2}e^{-c_K m\delta^2}.
$$
Para $m\delta^2$ acotado basta el mayorante previo. En el resto se usa el incremento medio desde $\lfloor m/2\rfloor$ hasta $m$, acotado por $C_K m^{-1} e^{-c_Km\delta^2}$ por el Objetivo 1. Se ajusta la constante al dividir por $p_1$.

Por sumación de colas, para $a>0$ fijo
$$
 \mathbb E^\circ G_\delta^a\asymp_{K,a}
 \begin{cases}
    1,&a<1/2,\\
    \log(1/\delta),&a=1/2,\\
    \delta^{1-2a},&a>1/2 .
 \end{cases}
 \tag{MomentoPalm}
$$
En efecto la suma hasta $d_K/\delta^2$ usa diferencias de $m^a$ de orden $m^{a-1}$. El resto cuesta $O_{K,a}(\delta^{1-2a})$ por la cola exponencial con prefactor. Esto implica ajuste de la brecha bajo Palm **sin** reescalar y la divergencia de su media.

Para $a>1/2$ se obtiene la constante con la intensidad como normalización, incluida ahora la franja $1/2<a<1$. Sean $N=2\chi(\rho)/\delta^2$ y $Z$ normal estándar. Se tiene
$$
        p_1 N^{1-a}\mathbb E^\circ G_\delta^a
                 =\mathbb E|Z|^{2a-2}+o_K(1).
 \tag{ConstantePalm}
$$
En efecto, bajo $dQ_\delta=p_1G_\delta\,d\mathbb P^\circ$ se tiene $G_\delta/N\Rightarrow Z^2$ con convergencia de momentos positivos por (Brecha) de [horizonte](paisaje/horizonte.md). Para $0<r<1$ se cumple
$$
 Q_\delta(G_\delta/N\le r)\le
      p_1\mathbb E^\circ\min(G_\delta,\lfloor Nr\rfloor)
        =p_{\lfloor Nr\rfloor}\le C_K\sqrt r
$$
por (Corto). Esto da integrabilidad uniforme de las potencias de orden $a-1>-1/2$ en cero. El miembro izquierdo de (ConstantePalm) es exactamente la esperanza de esa potencia bajo $Q_\delta$. No se ha sustituido $p_1/\delta$ por una constante no comprobada.
