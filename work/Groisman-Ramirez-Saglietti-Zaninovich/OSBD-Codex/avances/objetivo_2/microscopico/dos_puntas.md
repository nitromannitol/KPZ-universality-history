# Dos semillas que producen un aumento pequeño y genuino

## 1. Una ventana con variación estricta

Mantenemos las unidades de [entradas](entradas.md), $z_1=-D-2,z_2=D+2$, y $d_0>0$ fijo. Para una losa fresca de duración relativa $\lambda\in[1/2,1]$ sea
$$
                  V(y)=P(z_2,y)-P(z_1,y).
$$
Se redondea siempre a un sitio más próximo, con la misma regla en todas las evaluaciones del corte. Hay constantes $0<w<1/16$, $d_1>0$, $p>0$ tales que con probabilidad al menos $p$, para $R$ suficientemente grande,
$$
      \operatorname{osc}_{|y|\le 2w} V<d_0/8,\qquad
                         V(w/4)-V(-w/4)>4d_1 .
 \tag{Aumento}
$$
Se incluye acceso simultáneo en el intervalo así como en las dos filas de los extremos redondeados de las pruebas.

Por (Paisaje) de [OSBD](../paisaje/osbd.md), a lo largo de cualquier sucesión en que $r_0,\lambda$ convergen, el límite de $P$ sobre compactos tiene ley
$$
        P_*(x,y)=\sigma\,\mathcal L(x/\tau,0;y/\tau,\lambda)
$$
con parámetros límite. Las dos secciones en $y$ son marginalmente Airy$_2$ reescaladas menos la parábola $\sigma (y-z_i)^2/(\lambda\tau^2)$. Por ello
$$
          \mathbb E[V_*(w/4)-V_*(-w/4)]
               =\frac{\sigma(z_2-z_1)}{\lambda\tau^2}\,w\ge c_* w
$$
uniformemente, con $V_*$ la diferencia correspondiente. Por (ModuloCaja) de [módulo](../cuantitativo/modulo.md) en el paisaje, la probabilidad de oscilación en $[-3w,3w]$ mayor o igual que $d_0/10$ es $\le C_j w^j$ para todo $j$ cuando $w$ baja. Basta tomar los dos parámetros de cola del orden de $w^{-1/4}$ en un compacto fijo.

Las evaluaciones en las dos puntas tienen segundos momentos acotados uniformemente por [caja de Airy](../cuantitativo/techos.md). Elegimos $w$ suficientemente chico para que el descarte en esperanza sea menor que $c_* w/4$ por Cauchy–Schwarz. Tomando $4d_1<c_*w/4$, el aumento mayor que $4d_1$ en el éxito de la oscilación tiene probabilidad uniformemente positiva, pues en ese éxito el aumento es acotado. Por las desigualdades estrictas para las interpolaciones, dejando un margen en ambos umbrales y en la ventana, la misma conclusión con los umbrales de (Aumento) vale en OSBD por Portmanteau y acceso. El argumento de subsucesiones da la uniformidad.

## 2. Requisitos complementarios

Fijemos $A>0$. Se puede exigir al mismo tiempo, con probabilidad $\ge p/2$ reduciendo $p$ una vez si hace falta,

* (LinealFresca) de [entradas §1](entradas.md) con coeficiente $A$ y constante acotada por $C_A$, y $|P(z_i,y)|\le C_A$ para $|y|\le2w$.
* Para una precisión $\epsilon>0$ dada, un radio $u>0$ suficientemente chico y todo $R$ suficientemente grande, se tiene acceso y
$$
          |P(x,y)-P(z_i,y)|\le\epsilon
                     \quad (|x-z_i|\le u,\ |y|\le2w,\ i=1,2).
$$
* Para una precisión $\epsilon'>0$ dada y $0<\beta<w/10$ suficientemente chico, en $|y|,|y'|\le2w$ con $|y-y'|\le\beta$ se tiene $|P(z_i,y)-P(z_i,y')|\le\epsilon'$.

En efecto se pagan estos fallos en la ley ordinaria con el techo de §1 de [entradas](entradas.md), el ajuste sobre compactos y el módulo ya usados. $A$ puede elegirse después de $p$, la cota $C_A$ antes de las precisiones $\epsilon,\epsilon'$. Se pueden reducir $u,\beta$ después de las demás elecciones.

