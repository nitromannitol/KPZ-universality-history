## Hipótesis, modelo y normalización

**Relojes y trayectorias.** Las filas de la recta entera llevan procesos de Poisson independientes de tasa uno. En una marca de la fila $i$ la altura cambia según
$$
       h_i\gets 1+\max\{h_{i-1},h_i\},\qquad
       \eta_i=h_{i-1}-h_i,\qquad f_i=1+\eta_i^+ .
$$
Desde el destino se lee la lista de marcas hacia atrás. En cada marca de la fila activa se cobra una unidad y se puede seguir en ella o retroceder una fila. El premio máximo entre $(i,s)$ y $(j,t)$ se escribe $H_{s,t}(i,j)$. En la composición por máximos y sumas se mantiene el valor $-\infty$ si falta acceso. Para los momentos ordinarios de la semilla $H(t,n)=H_{0,t}(0,n)$ se usa $H^+=\max(0,H)$.

**Forma y presiones.** Para la entrada afín $h_i(0)=-ri$ definimos
$$
 \begin{aligned}
 W_t(r)&=\max_i\big\{H_{0,t}(i,0)-ri\big\},&
 v(r)&=\lim_{t\to\infty}t^{-1}\mathbb E W_t(r),\\
 P(b,r)&=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{bW_t(r)},&
 g(c)&=\min_r\{v(r)-cr\}.
 \end{aligned}
$$
La presión puntual $L_c(b)$ es el límite de $t^{-1}\log\mathbb E e^{bH(t,n)}$ cuando $t\to\infty$ y $n/t\to c$. Se toma $b>0$. La pendiente de los gradientes es $\rho$ y su característica avanza con velocidad $c=v'(\rho)$.

**Hipótesis de curvatura.** En un intervalo abierto $I$ se supone $v$ diferenciable, $0<v'<1$ y para cada intervalo compacto $K\Subset I$
$$
  0<\kappa_K\le\frac{v'(r')-v'(r)}{r'-r}\le\Gamma_K<\infty
      \quad (r,r'\in K,\ r\ne r').
  \tag{CU}
$$
Esta hipótesis es común a los resultados sobre OSBD. Las cotas se entienden localmente uniformes en la pendiente salvo indicación expresa. El equilibrio de gradientes $\mu_\rho$ de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) se muestrea a tiempo y sitio fijos. Las leyes vistas desde una marca, un salto o una discrepancia se indican por separado.

**Fuentes.** Se conservan las siglas de [A] a [I] del [mapa](../../MAPA.md) y los rótulos del [Objetivo 1](../prueba_objetivo.md). Las secciones sin referencia externa se numeran dentro de cada capítulo. Las letras auxiliares se definen localmente. El índice de rótulos al final permite distinguir nombres repetidos.
