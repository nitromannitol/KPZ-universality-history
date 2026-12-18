# La forma en unidades propias con sólo (IB) cualitativo

Auditoría de III.102–103. Esta ruta permite distinguir dos cuestiones. La forma de todo límite de la semilla en las escalas propias se puede identificar sin asegurar que la unidad de altura dividida por la raíz cúbica del tiempo tenga límite. La existencia de esa constante es una conclusión adicional de la comparación sumable.

## 1. Hipótesis y conclusión

Usamos los resultados de la [parametrización](../prueba/06_velocidad.md), (Difusivo), [Radios, Reloj y Tránsito-propio](../prueba/22_escalas.md), con el control de todos los orígenes de equilibrio a una salida fija, y [Puentes](../prueba/23_puentes.md). Suponemos (IB) para los perfiles de equilibrio ordinario a precios deterministas convergentes en $I$. Basta su versión cualitativa en $[-1,1]$ con $\chi$ continua positiva. Se puede usar la [ruta de listas fijas](../lecturas/browniano.md) de J58 o la conclusión de III.101. Ninguna de las tasas de ese capítulo es premisa aquí. Las constantes son uniformes en compactos $K\Subset I$, con las ampliaciones habituales. No suponemos (CU), la existencia de $v''$ ni un límite de campos.

Para $r\in K$ y $h>0$ pequeño definimos
$$
 \begin{aligned}
 w_h(r)&=v'(r+h)-v'(r-h),\qquad c=v'(r),\\
 Q_{r,h}(x)&=\frac{v(r+hx)-v(r)-chx}{h w_h(r)} .
 \end{aligned}
$$
Entonces, para cada $D<\infty$,
$$
 \sup_{r\in K}\left\| Q_{r,h}(\cdot)-(\cdot)^2/4\right\|_{C^1([-D,D])}
                        \longrightarrow0 .
 \tag{Tangente}
$$
En particular para $u$ en cualquier compacto de $(0,\infty)$, uniformemente en ese conjunto y en $r\in K$,
$$
             \frac{w_{u h}(r)}{w_h(r)}\longrightarrow u,\quad
             \frac{B_{u T}(r)}{B_T(r)}\longrightarrow u^{1/3},\quad
             \frac{R_{u T}(r)}{R_T(r)}\longrightarrow u^{2/3}.
 \tag{Razones}
$$

## 2. Aproximación en dos límites

Para un entero grande $n$ sea $H=n^{-1/2}$. Conservamos exactamente los $t=n/w_H(r)$, $m=\lfloor ct\rfloor$, $r_z=r+Hz$, $A_i$ y $X(z)$ de [Media-propia](../prueba/54_curvatura.md). La identidad allí es la de $Q_{r,H}$ y, para cada $|z|\le1$, el error de redondeo es $\le1/n$. El perfil de precio $r_z$ es ordinario, independiente de los relojes del premio. Con un entero $L\ge2$ **fijo** usamos la misma función
$$
 \begin{aligned}
 F(U)&=\max\left(-L,\,\max_{|i|\le nL}\{A_i+U(i/n)\}\right),\\
 f(z)&=\mathbb E F(\sqrt{\chi(r)}\,\mathcal B-z\,\mathrm{id}) .
 \end{aligned}
$$
Como antes el browniano bilateral de varianza uno es independiente de la losa. Los premios sin acceso valen $-\infty$ y la opción constante permanece disponible. Las esperanzas son finitas por (Puentes) a $L$ fijo y el control del supremo del perfil. Para todo $p\ge1$,
$$
  \limsup_{n\to\infty}\sup_{r\in K,\ |z|\le1}
             |Q_{r,H}(z)-f(z)|\le C_p L^{-p}
 \tag{Aproximación-fija}
$$
con $C_p$ independiente de $L$.

En efecto (Tránsito-propio), (Difusivo) y el confinamiento en la pendiente $r_z$ controlan el costo del corte inferior y del recorte espacial por $C_p L^{-p}$. El cambio de fila del centro es $\le n+1$ y $B_t(r_z)\asymp\sqrt n$. La uniformidad en $z$ es de la cota de expectativa. A $L$ fijo el test en $C([-1,1])$ tras restar su valor en cero es $\sqrt L$-Lipschitz, evaluando el argumento en $y/L$ y multiplicándolo por $\sqrt L$ para $|y|\le L$. Se reemplaza $B_{nL}^{r_z}$ por el browniano con coeficiente $\chi(r_z)$. Truncar el test a altura $U$ cuesta $O_L(1/U)$ en ambas leyes por las segundas normas uniformes. Dada la losa el costo del cambio del test truncado tiende a cero uniformemente por (IB) y la distancia acotada Lipschitz. De fallar la uniformidad se extraería una sucesión con $r_z$ convergente en la ampliación, que la contradice por (IB) móvil y continuidad de $\chi$. Finalmente, $\sqrt{\chi(r_z)}$ se puede cambiar por $\sqrt{\chi(r)}$ a costo $o_L(1)$ usando el mismo browniano. Se tomó $n\to\infty$, luego $U\to\infty$ con $L$ fijo.

La descomposición gaussiana de [Mezcla-positiva](../prueba/54_curvatura.md) es idéntica para toda ventana fija. En particular, para $0<q\le L^{-2}$,
$$
 \sup_{|z|\le q}|f''(z)-f''(0)|
          \le C L^2 q f''(0)+C e^{-d L^3},\qquad f''(0)\ge0 .
 \tag{Variación-fija}
$$
Las constantes son uniformes en $L,n,r$. Se necesita la positividad de la segunda derivada en el sentido de medidas del máximo esperado tras proyectar la entrada sobre la pendiente gaussiana complementaria. Su masa es $\le2L$.

## 3. Ampliar primero la escala de comparación

Fijemos $D\ge2$. Para $0<\delta<1$ pequeño según $D$, pongamos
$$
 n=\lfloor(\delta/h)^2\rfloor,\qquad H=n^{-1/2},\qquad
 \zeta=h/H,\qquad L=\lceil\delta^{-1/4}\rceil .
$$
Cuando $h\downarrow0$ a $\delta$ fijo, $\zeta\to\delta$ y para $h$ pequeño $\delta/2\le\zeta\le\delta$. Se cumple $D\zeta\le L^{-2}$. Con
$$
             k=\frac{w_H(r)}{\zeta w_h(r)}
                  \le C\delta^{-1-\beta}
$$
por (Radios), tenemos la **igualdad**
$$
                 Q_{r,h}(x)=k Q_{r,H}(\zeta x).
$$
Sea $\eta=\sup_{|z|\le1}|Q_{r,H}(z)-f(z)|$. Por (Aproximación-fija),
$$
 \limsup_{h\downarrow0}\sup_{r\in K} k\eta
                    \le C_p \delta^{p/4-1-\beta}.
$$
Elegimos $p>4(\beta+2)$. Se elige el orden de los momentos antes de hacer bajar $\delta$.

El término $k\zeta^2 f''(0)$ está acotado uniformemente en el límite. En efecto el promedio triangular de (Variación-fija) a paso $\zeta$ vale a lo menos $(1-C\sqrt\delta)f''(0)-Ce^{-d L^3}$. Por tanto
$$
 \begin{aligned}
  (1-C\sqrt\delta)k\zeta^2 f''(0)
    &\le Q_{r,h}(1)+Q_{r,h}(-1)-2Q_{r,h}(0)
                 +4k\eta+C k\zeta^2 e^{-d L^3}\\
    &\le 1+4k\eta+C k\zeta^2 e^{-d L^3}.
 \end{aligned}
$$
La última cota usa $\int_0^h w_s(r)\,ds\le h w_h(r)$. No se ha supuesto un piso proporcional a $h$ para $w_h$.

Sea $P$ el polinomio de Taylor de grado dos en cero de $x\mapsto k f(\zeta x)$. Integrando dos veces (Variación-fija) con $q=D\zeta$ obtenemos
$$
 \|Q_{r,h}-P\|_{\infty,[-D,D]}
   \le k\eta+C_D k\zeta^2
                         \left(\sqrt\delta\, f''(0)+e^{-dL^3}\right).
$$
En consecuencia, con $\mathcal P_2$ el espacio de polinomios de grado a lo sumo dos,
$$
 \limsup_{h\downarrow0}\sup_{r\in K}
     \operatorname{dist}_{C([-D,D])}(Q_{r,h},\mathcal P_2)
     \le C_D\sqrt\delta .
$$
El miembro izquierdo no depende de $\delta$. Es cero. La división por una potencia de $\delta$ se hizo **después** de fijar ese número y controlar el error al tomar $h\downarrow0$. No se supuso una tasa de (IB).

## 4. Unicidad de la tangente

En $[-D,D]$ la derivada de $Q_{r,h}$ tiene módulo a lo sumo $w_{Dh}/w_h\le C_D$ y la función se anula en cero. En una sucesión arbitraria $r\in K$, $h\downarrow0$ extraemos una subsucesión convergente uniformemente en todo compacto por Arzelà–Ascoli y diagonal. Cada restricción del límite es polinómica de grado $\le2$, por la estimación anterior y el carácter cerrado de un subespacio de dimensión finita. Los polinomios coinciden en los intervalos comunes.

Por convexidad, las derivadas convergen uniformemente sobre cada compacto a la del polinomio. En efecto se acotan por secantes hacia atrás y hacia adelante a paso fijo en un intervalo ampliado, se pasa al límite a ese paso y luego se lo hace tender a cero. Ahora usamos
$$
        Q_{r,h}(0)=Q_{r,h}'(0)=0,\qquad
        Q_{r,h}'(1)-Q_{r,h}'(-1)=1 .
$$
Sólo sirve $x^2/4$. Esto identifica toda subsucesión y prueba (Tangente). La primera conclusión de (Razones) es la resta de derivadas en $u$ y $-u$. Para la segunda, $a=B_{uT}(r)/B_T(r)$ permanece en un compacto de $(0,\infty)$ por (Reloj). Con $h=1/B_T(r)$ la identidad de los dos relojes da
$$
                     a^2=u\,w_{h/a}(r)/w_h(r)=u/a+o(1)
$$
uniformemente. La última conclusión resulta por cuadrado.


## 5. Por qué esto aún no identifica la curvatura

Hay funciones abstractas que satisfacen incluso (CU) y (Tangente) sin tener segunda derivada en un punto. En un intervalo pequeño alrededor de cero, sea
$$
     b(x)=2+\sin(\log\log(\mathrm e/|x|))\quad(x\ne0),\qquad
     v'(r)=c_0+\int_0^r b(x)\,dx,\qquad 0<c_0<1 .
$$
El valor de $b(0)$ es indiferente y $v$ se obtiene integrando. Restrinjamos el intervalo para que $0<v'<1$. Como $1\le b\le3$ se tiene (CU). Para $0<\varepsilon\le |y|\le M$ se cumple $b(hy)=b(h)+o(1)$ uniformemente al hacer $h\downarrow0$. En cualquier $[-M,M]$ la diferencia tiende a cero en norma uno retirando primero $|y|<\varepsilon$. Por ello $w_h(0)/(2h)=b(h)+o(1)$, y también $(v'(h)-v'(0))/h=b(h)+o(1)$, que no converge.

Para comprobar (Tangente) en centros móviles, si $|r|/h$ queda acotado se aplica la misma cota en norma uno en un intervalo ampliado a $b(r+hy)-b(h)$. Si $|r|/h\to\infty$ la diferencia $b(r+hy)-b(r)$ tiende a cero uniformemente en $|y|\le M$, por $|b'(x)|\le C/|x|$ fuera de cero. Toda sucesión admite una de estas extracciones. Integrando y dividiendo por $w_h(r)/h\ge2$ se obtiene $Q'_{r,h}(x)\to x/2$ en compactos. El ejemplo sólo refuta la implicación analítica desde la forma de las tangentes. No pretende satisfacer la identidad estacionaria de OSBD. En el modelo la tasa cuantitativa paga la suma de variaciones de las escalas.

