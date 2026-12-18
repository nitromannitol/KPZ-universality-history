# Cierre en las direcciones de densidad fija

## 1. El alcance de las estimaciones

El resultado de [curvatura](curvatura.md) verifica la condición (CU) de [I](../../../notas/I/OSBD_varias_lineas.md) en todo compacto del intervalo $I_*=(-\infty,r_*)$. En efecto, en el casco convexo del compacto se integra $v''$ entre los dos argumentos y se usa (CurvaturaLibre). Por [concavidad](concavidad.md), $v'$ identifica ese intervalo con $(0,1)$ y la inversa es $-g'$. En particular cada compacto de direcciones interiores corresponde a un compacto admisible de pendientes y viceversa. De aquí en adelante se pueden aplicar también los teoremas de los tomos I y II con la hipótesis de forma ahora verificada. Esta operación conserva todas las demás condiciones particulares de cada teorema.

En [difusivo](difusivo.md) se obtuvo (ObjetivoLibre) con cualquier potencia para el vacío de discrepancias. En [browniano](browniano.md) se obtuvo (IB) con coeficiente
$$
 \chi(r)=2M_\infty(r)/v'(r),\qquad M_\infty(r)=\lim_{n\to\infty}\int I_{0,n}\,d\lambda .
$$
Estas dos conclusiones preceden a (CurvaturaLibre). Son los mismos objetos que en los tomos anteriores. Las alturas estacionarias se toman en un instante ordinario de la ley $\mu_r$ en la recta, y las medidas marcadas sólo sirvieron para determinar el límite de la varianza y la ley del perfil. En particular, por [estricta](../estricta.md), en cada $K\Subset I_*$ hay $d_K>0$ con $v'(r)\chi(r)\ge v(r)+2d_K$.

## 2. El coeficiente cúbico

Verifiquemos las hipótesis de [E, §10](../../../notas/E/OSBD_limite_singular.md) en la ruta de este tomo. Se trabaja en una ampliación compacta de $K$.

- (CS) resulta de (CurvaturaLibre) por integración, con velocidades separadas de cero y uno.
- (BE) es [BernsteinLibre](bernstein.md) para la medida ordinaria.
- Para (UC), (PresionPropia) de [derecha](derecha.md) y $w_b(r)\le C b$ dan $0\le\Delta_b(r)\le C b^3$. La supermultiplicatividad para la entrada afín da $\log\mathbb E e^{b(W_t(r)-tv(r))}\le t\Delta_b(r)$.
- (IB) y su uniformidad son (PerfilLibre). Para el cambio de escala a la malla $b^2\mathbb Z$ se usa $n=\lfloor b^{-2}\rfloor$, $b\sqrt n\to1$, y se evalúa en $y/(nb^2)$. La amplitud $\chi$ es continua, positiva y acotada en esa ampliación.

Por tanto se aplica [coeficiente §§2–5](../coeficiente.md), donde se verifica (Prom) sin usar una ley puntual de la semilla. Para cada $U$ fijo se obtiene, uniformemente en $|\theta|\le U$ y $r\in K$,
$$
       P(b,r+b\theta)
        =b\int_{-1/2}^{1/2}v(r+b\theta+\chi(r)b y)\,dy+o(b^3).
$$
Para explicitar la minimización, restamos $bv(r)+b^2\theta c$ y dividimos por $b^3$. El límite por (CurvaturaLibre) es $v''(r)(\theta^2+\chi(r)^2/12)/2$ uniformemente en esos argumentos. Al minimizar en $\theta$ se recupera $(L_c(b)-bg(c))/b^3$ por (Dual) de esa prueba, con $g(c)=v(r)-cr$. Se puede elegir $U$ suficientemente grande antes del límite, pues el valor en cero es acotado por (UC) y en ambos extremos es al menos $\kappa_K U^2/2$ por convexidad, $P\ge bv$ y la cota inferior para $v''$ en el compacto ampliado. El mínimo límite y el valor en cero coinciden. En consecuencia en todo compacto interior,
$$
    \boxed{\qquad
       \frac{\Delta_b(r)}{b^3},\quad
       \frac{L_c(b)-bg(c)}{b^3}
                   \ \longrightarrow\ \frac{\chi(r)^2 v''(r)}{24}.
          \qquad}
 \tag{PresionesInteriores}
$$
Se mantiene $H=-\infty$ sin acceso en la definición de la presión puntual.

## 3. Identificación del límite de la semilla

La prueba adicional necesaria es la del tomo II. En [OSBD](../paisaje/osbd.md) se verifican las hipótesis de identificación del campo por las propiedades de las losas, con entrada estacionaria ordinaria independiente del futuro. Aplicando ese teorema con $I_*$ y
$$
       \sigma(r)^3=\chi(r)^2 v''(r)/2,\qquad
                    \tau(r)=2\sigma(r)^2/\chi(r),
$$
los premios interpolados, entre filas $\lfloor cTs+\tau T^{2/3}x\rfloor$ y $\lfloor cTt+\tau T^{2/3}y\rfloor$ en tiempos $Ts,Tt$, tras sumar $r$ por avance, restar $T(t-s)v(r)$ y dividir por $\sigma T^{1/3}$, convergen al paisaje dirigido en compactos de $s<t$. Los factores y sus inversas están acotados en cada compacto y el coeficiente en (PresionesInteriores) es $\sigma^3/12$.

En particular [consecuencias](../paisaje/consecuencias.md) da para $c=(k-1)/T$ en cualquier compacto de $(0,1)$, $r=-g'(c)$,
$$
       \frac{H^+(T,k-1)-T g(c)}{\sigma(r)T^{1/3}}
                          \ \Longrightarrow\ {\rm TW}_{\rm GUE} .
 \tag{SemillaInterior}
$$
Aquí el piso cero sólo interviene para dar un valor finito al fallo de acceso, de probabilidad exponencialmente pequeña. Si la dirección varía se usa la dirección exacta en el centrado. Para el perfil plano en la semirrecta se aplican las distinciones entre regímenes de [transición](../paisaje/transicion.md). El argumento no afirma uniformidad hasta las velocidades cero o uno. La ley de la semilla proviene de la identificación del campo y requiere ese resultado además de la expansión de las presiones.

