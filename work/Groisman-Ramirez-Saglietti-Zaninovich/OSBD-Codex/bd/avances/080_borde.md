# 080 · Si hay faceta, el contacto en su extremo tiene orden infinito

15 de diciembre de 2026, versión 1. BD bilateral clásico, plano y semilla en la recta, relojes ordinarios de tasa uno. Insumos de 001 y 002 v2, 009 v2 §5 y 079 v1 §§1–4, 6. Todo el argumento salvo la comparación de tasas se refiere a los relojes originales. El tiempo es determinista y la pendiente auxiliar también.

## 1. Qué implica una faceta

Supongamos $a=c_*>0$, luego $a<1$ por 009, y pongamos $j=v(0)$. Se tiene entonces para todo $\beta>0$
$$
    \lim_{h\downarrow0}\frac{v(h)-j-ah}{h^{1+\beta}}=+\infty ,
 \tag{503}
$$
y para cada $p>1$
$$
             0<j-g(a+x)=o(x^p)\qquad(x\downarrow0).
 \tag{504}
$$
En particular el contacto de $v$ con su semitangente derecha no podría tener un resto de potencia superior a uno ni siquiera a lo largo de una sucesión. El escenario compatible con estas dos condiciones sigue abierto.

Más precisamente, tomemos $b=a/2$ y $p=1$ para definir $F(t)$ como en 079 §1. Para todo $t$ grande y $0<h\le1$,
$$
 \begin{aligned}
    \alpha(h)&=(v(h)-j)/h-a,\\
    F(t)^2\left(\alpha(h)+\frac1h
              \sqrt{\frac{\log t}{t}}\right)&\ge c_1>0 .
 \end{aligned}
 \tag{505}
$$
Probaremos (505) usando un aumento de tasa sobre una franja que se mueve con el borde. Sólo la cota $F(t)=O_\gamma(t^\gamma)$ para cada $\gamma>0$ se necesita del cierre recursivo de 079.

## 2. Una precisión cuantitativa en el seguimiento

Tomemos $L=t/2$. Para el exceso $G_x$ de 079 §3 en una losa de longitud $L$ tenemos
$$
            \mathbb E e^{\theta G_x}\le C L^3 e^{C\theta^2 L},
                      \qquad 0<\theta\le\theta_0
$$
uniformemente en $h$. En efecto restringimos a longitud del cono $\le D L$, redondeamos los dos cortes hacia fuera y sumamos sobre cortes, destinos y los dos precios como en (497), aplicando (8) y $m_r(u)\le u v(r)$ a cada opción. La pérdida de la espera en la exponencial es un factor acotado y el resto, dominado por la exponencial de dos veces la longitud del cono con indicador de longitud $> DL$, tiene esperanza uniformemente acotada para $D$ grande.

En $N$ losas, para toda ruta desde cero a la vez, con probabilidad tendiente a uno al crecer $N$ con $L$ fijo grande,
$$
                  \sum_{k<N}G_{x_k}\le C_2 N\sqrt{L\log L}.
$$
Se une sobre las $[C_D(1+L)]^N$ opciones de 079 §3 y se usa $\theta=\sqrt{(\log L)/L}$, eligiendo $C_2$ grande. La excepción del cono largo se trata allí. Sea
$$
                 \zeta=\alpha(h)+h^{-1}\sqrt{(\log t)/t}.
$$
Por la estimación de ambos lados de cada desvío en 079 §3, con (10) al entero más próximo a $aNL$, la conclusión de (496) vale con $\mu=C_3\zeta$. El error $o(NL)$ en premio es despreciable al hacer $N\to\infty$ para cada $t,h$ fijos.

## 3. Un aumento de tasa acotado en segunda norma

Elegimos $K$ fijo grande y $w=K\zeta t$. Basta tratar $\zeta\le b/(100K)$, pues para los demás valores (505) resulta de $F(t)\ge1$. Tomamos una franja de radio $4w$, centro $a u$ y duración $L$. Sea $W$ su máximo con extremos libres. Sea $W'$ el máximo con sólo la restricción final del mismo radio.

Para $0<\lambda\le\lambda_0/2$ fijo y $Y=e^{\lambda(W-jL)/F(t)}$, se cumple
$$
                      \mathbb E Y^2\le C,\qquad
                      \mathbb E Y\ge1/2 .
$$
Para la primera desigualdad incluso con $W'$ tomamos un conector en tiempo $t/2$ al entero más próximo a $aL$. El desplazamiento tiene módulo $\le b(t/2)+2$, donde $b(t/2)$ significa el producto $bt/2$. La estimación del factor exponencial condicional en 079 §4 a parámetro $2\lambda$ junto con (495) da la cota. Para la segunda, en la codificación de §4 de esa nota $\rho=\mu L/w=C_3/(2K)$ es una constante. A $t,h$ fijos, la misma unión sobre descripciones con masa exponencial restringida sólo por el destino en los tramos excepcionales da, si $\mathbb E Y<1$,
$$
             0\le C \rho\log(1/\rho)+(1-\rho)\log\mathbb E Y .
$$
Las constantes de esta cota son uniformes porque la media de la exponencial de $W'$ está acotada. Fijando $K$ suficientemente grande se obtiene la afirmación. El redondeo espacial de las franjas cabe en el margen, pues $w\ge K\sqrt{t\log t}$.

Por Cauchy con $\{Y\ge1/4\}$ se obtiene $\mathbb P(W\ge jL-C_4 F(t))\ge c_2>0$. La franja tiene volumen $\le(8w+2)L$ y se puede escoger una ruta antes de aumentar la tasa, cobrando las marcas superpuestas como permanencias. Con incremento $\delta=(wL)^{-1/2}$, el segundo momento de la densidad está acotado y las marcas adicionales sobre la ruta tienen media condicional $\delta L=\sqrt{L/w}$. Este número está separado de cero, así que la probabilidad de cobrar al menos su mitad está separada de cero, por ejemplo por la desigualdad de segundo momento para Poisson. Por (52) bajo la ley original,
$$
      \mathbb P\left(W\ge jL-C_4 F(t)+\tfrac12\sqrt{L/w}\right)\ge c_3>0.
$$
Por la cota superior de la exponencial se sigue $\sqrt{L/w}\le C_5 F(t)$. Con $K$ ya fijo ésta es (505).

## 4. Dos formulaciones duales

Para $h$ pequeño, tomemos $t=h^{-4}$, de modo que $h^{-1}\sqrt{(\log t)/t}=2h\sqrt{\log(1/h)}$. Como $F(t)\le C_\gamma t^\gamma$ por 079 para todo $\gamma>0$, si $8\gamma<\min(1,\beta)$ se deduce
$$
                 \alpha(h)\ge c_\gamma h^{8\gamma}
                                -2h\sqrt{\log(1/h)} .
$$
Esto prueba (503). Ahora $j-g(a+x)$ es el máximo de $xh-(v(h)-j-ah)$ sobre $h\ge0$. Al tender $x$ a cero el precio maximizante tiende a cero, por (13b) y el apoyo horizontal único en $a$. Por (503), para cualquier $\beta>0$ fijo, el máximo es a lo sumo $C_\beta x^{1+1/\beta}$ para $x$ pequeño. Elegir $1+1/\beta>p$ da (504), con positividad por definición de $a$.
