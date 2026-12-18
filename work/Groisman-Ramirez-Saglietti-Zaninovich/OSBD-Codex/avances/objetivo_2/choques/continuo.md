# Un acoplamiento browniano explícito de la interfaz a deriva positiva

## 1. La aproximación

Trabajamos en el paisaje, sin (CU). Por (EscalaPrecio) de [precio](../microscopico/precio.md) basta tratar $l=1$. Escribamos $I=\mathcal I_1$ y $K=K_1$. Para $s\in\{+1,-1\}$ definimos con las copias de [DosMitades](../unidades/palm_browniano.md) del lado $s$,
$$
          A_s(x)=B_s(x)+W_s(x),\quad x\ge0,\qquad
          D_s(t)=A_s(t/2).
$$
Los $D_s$ son brownianos estándar independientes. Para algún $C<\infty$, casi seguramente desde un tamaño aleatorio, y también en norma $p$ para todo $T\ge2$ cambiando $C$ por $C_p$,
$$
  \boxed{\displaystyle
       \sup_{0\le t\le T}\max_s
          |K(t)-t/4-s I(t)-D_s(t)|
                          \le C T^{1/3}(\log T)^{2/3}.}
 \tag{BrownianosInterfaz}
$$
El índice $s$ aquí es el **lado espacial de entrada**. La posición se aproxima por $(D_--D_+)/2$ y el precio centrado por $(D_-+D_+)/2$, dos brownianos independientes con varianza por tiempo $1/2$.

Para el perfil de cada lado se tiene exactamente
$$
     U_1(sx)=x+A_s(x)+2Q_s(x),\qquad
     Q_s(x)=\sup_{0\le v\le x}(W_s(v)+v)-W_s(x)-x .
$$
En cada intervalo $[a,a+1]$ con $a\ge0$, el supremo de $Q_s$ tiene cola $\le C e^{-d u}$ a nivel $u$. En efecto $Q_s(a)$ está dominado en ley por el máximo de un browniano con deriva $-1$ desde cero sobre todo tiempo positivo, por inversión de incrementos. La martingala exponencial lo acota por $e^{-2u}$. Para la unidad posterior se suma dos veces la oscilación de $W_s(v)+v$ allí. No se usa independencia entre $A_s$ y $Q_s$.

## 2. Error en un tiempo

Para $t\ge1$ y $1\le u\le a t^{1/3}$, con $a>0$ suficientemente chico, imponemos las siguientes cotas salvo costo $Ce^{-d u^3}$. Denotemos
$$
          M_s(y)=\sup_{x\ge0}\{U_1(sx)+\mathcal L(sx,0;y,t)\}.
$$
Entonces simultáneamente en $|y|\le u t^{2/3}$,
$$
            |M_s(y)-t/4-sy-D_s(t)|\le C u^2 t^{1/3}.
 \tag{RectasInterfaz}
$$
En efecto ponemos $x=t/2+t^{2/3}v$, $y=t^{2/3}w$. Restamos la parábola mediante
$$
    x-(sx-y)^2/t=t/4+s y-t^{1/3}(v-s w)^2 .
$$
El paisaje corregido por la parábola y dividido por $t^{1/3}$ tiene, en cada celda unitaria de $(v,w)$, supremo en módulo de cola $\le C e^{-d h^{3/2}}$ al nivel $h$, por escala, traslación, cizalla y el corolario 10.7 usado en [localizar](../microscopico/localizar.md). Por suma en las celdas con $|w|\le u$ lo acotamos en módulo por $C u^2+v^2/16$ con el costo declarado. Asimismo
$$
  \frac{|A_s(x)-A_s(t/2)|+2Q_s(x)}{t^{1/3}}
                                  \le C u^2+v^2/16
$$
salvo costo del mismo orden, uniformemente para $x\ge0$. Para los incrementos de $A_s$ usamos reflexión en los dos lados de $t/2$ hasta radios $2^j u t^{2/3}$ en el dominio, con umbrales proporcionales a $(2^j u)^2 t^{1/3}$. Para $Q_s$ cubrimos esos radios con $O(1+2^j u t^{2/3})$ intervalos unitarios a los mismos umbrales. Los costos de estos últimos se suman pues $u^2t^{1/3}\ge u^3$ y absorbe también $\log(2+t)$ salvo ajuste de constantes. En cada corona se elige el coeficiente de los umbrales suficientemente pequeño para dar el término $v^2/16$ fuera del primer radio.

Se absorbe $v^2/8$ con $(v-sw)^2$ hasta un costo $C u^2$ y para el piso se toma $v=0$. Queda probado (RectasInterfaz). Por la cola gaussiana podemos exigir también $|D_s(t)|\le u t^{2/3}/4$ con el costo declarado. A los dos extremos $y=\pm u t^{2/3}$ se tienen signos contrarios de la diferencia de máximos, tomando $a$ chico según $C$ para que el error en (RectasInterfaz) sea menor que $u t^{2/3}/4$. En el cero, ambos máximos valen $K(t)$. Así
$$
     \mathbb P\{\max_s|K(t)-t/4-s I(t)-D_s(t)|>C u^2 t^{1/3}\}
                          \le C e^{-d u^3}.
 \tag{ErrorInterfaz}
$$
Esta cota vale para todo $u\ge1$ con constantes ajustadas. Para $u>a t^{1/3}$ usamos (EscalaPrecio) con parámetro $t^{1/3}$ en tiempo uno. Por [recorte](../microscopico/localizar.md) y las cotas en la prueba de [precio §1](../microscopico/precio.md), a radio $C_a u$ en esas unidades se obtienen cotas $C_a u^2 t^{1/3}$ para $|K(t)|$ y $C_a u t^{2/3}\le C'_a u^2 t^{1/3}$ para $|I(t)|$, con fallo $\le C e^{-d u^3}$. El centrado y los dos brownianos a esos umbrales cumplen la misma estimación por $u>a t^{1/3}$.

## 3. Todos los tiempos

Sobre cada intervalo unitario de tiempos, las oscilaciones de $K$ e $I$ se controlan por estacionariedad de incrementos. En $[0,1]$, para cada incremento diádico de longitud $2^{-k}$, (EscalaPrecio) y las mismas cotas de recorte con parámetro $\le1$ dan umbrales $C2^{-k/3}(u+k)^2$ para el precio y $C2^{-2k/3}(u+k)$ para la posición, con fallo $\le C e^{-d(u+k)^3}$. Se unen las $2^k$ consultas y los niveles y se suman los incrementos por encadenamiento. Así el costo de oscilación es $C u^2$ salvo fallo $\le C'e^{-d'u^3}$ para $u\ge1$. Los dos brownianos tienen la misma cota por reflexión.

Por unión con (ErrorInterfaz) para los tiempos enteros de $[1,T]$, la expresión de la izquierda en (BrownianosInterfaz) se acota por $C T^{1/3}u^2$ con fallo $\le C(1+T)e^{-d u^3}$. Se usa $u=C_0(\log T)^{1/3}+v$ para $v\ge0$ con $C_0$ grande. Se integra en $v$ o se toma $v=0$ y se suma en tamaños diádicos, obteniendo las dos conclusiones.

En particular, para cualquier $l>0$ en el horizonte unitario en tiempo, cuando $l\to\infty$,
$$
       \left(\sqrt{2l}\,\mathcal I_l(t),
              \sqrt{2/l}\,[K_l(t)-l^2t/4]\right)_{t\in[0,1]}
             \Longrightarrow (W_1,W_2)
$$
para dos brownianos estándar independientes. El error en un acoplamiento en norma $p$ del supremo es $O_p(l^{-1/2}(\log l)^{2/3})$, con el subíndice indicando la dependencia en el orden del momento. En efecto por (EscalaPrecio) con $a=l^3$ desde el parámetro uno los dos términos son las posiciones y los precios centrados de ese proceso en tiempo $l^3 t$ multiplicados por $\sqrt2/l^{3/2}$.
