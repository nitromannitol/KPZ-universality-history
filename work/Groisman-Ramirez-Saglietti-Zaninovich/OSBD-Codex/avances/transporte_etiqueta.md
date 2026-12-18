# Transporte de la etiqueta entre dos ventanas ordinarias

**Resultado parcial bajo (CU).** Usamos [objetivo.md](objetivo.md) §39 y el tándem de [prediccion_fila.md](prediccion_fila.md) §2. Si fallase una potencia $2<p\le3$, una etiqueta predicha por los gradientes de un bloque de longitud de orden $R$ retendría parte no trivial de su varianza dentro de las pendientes y se transportaría casi sin pérdida por una fracción pequeña del tiempo $t$ del récord. El mismo fenómeno ocurriría con la predicción a partir de una ventana de corriente. El traslado en el tándem se puede hacer en cualquiera de los dos sentidos en segunda norma. Damos también un criterio suficiente de predicción hacia atrás que queda abierto.

## 1. Dos experimentos

En la recta se eligen $r,r+\delta$ en un compacto interior, $\delta>0$, y $\Theta=\pm1$ con probabilidades iguales. Dada la etiqueta se observa el equilibrio ordinario bilateral de pendiente $r_\Theta=r+(1+\Theta)\delta/2$ de [A]. La etiqueta es fija en todos los tiempos y filas. Escribimos $c=v'(r)$ y $A_i$ para la trayectoria de la altura en la fila $i$ reanclada en tiempo cero. Las constantes son locales en el compacto, con una ampliación para usar los comparadores, y $c$ está separado de cero y de uno. Definimos
$$
 \begin{aligned}
 Q_{n,j}(u)&=\mathbb E[\Theta\mid \eta_{j+1:j+n}(u)],&
 e_n&=\mathbb E Q_{n,j}(u)^2,\\
 U_{L,j}(u)&=\mathbb E[\Theta\mid
       A_j(z)-A_j(u),\ u-L\le z\le u],&
 a_L&=\mathbb E U_{L,j}(u)^2 .
 \end{aligned}
$$
Las energías están en $[0,1]$, son no decrecientes en la longitud y no dependen de $u,j$. Usamos versiones comunes por traslación de las reglas de predicción, acotadas por uno incluso fuera del soporte. Las normas sin subíndice de pendiente usan la mezcla.

Si $X,Y$ son observaciones y $Y'$ se reconstruye a partir de $X$ y azar independiente de $(\Theta,X)$ con $\mathbb P(Y\ne Y')\le q$, las medias posteriores $F(X)$ y $G(Y)$ satisfacen
$$
   \|F(X)-G(Y)\|_2^2\le\mathbb E F(X)^2-\mathbb E G(Y)^2+8q .
   \tag{Experimentos}
$$
En efecto $\mathbb E[(\Theta-F(X))G(Y')] =0$ y al sustituir $Y'$ por $Y$ el error tiene módulo a lo sumo $4q$. Se expande el cuadrado usando $\mathbb E[\Theta G(Y)]=\mathbb E G(Y)^2$. No se necesita que la regla aproximada produzca la ley exacta.

## 2. El transporte espacial

Para $s\ge1$ pongamos $m=\lfloor cs\rfloor$. Supondremos una cota de orígenes en las dos pendientes. Para cada $x$ determinista y $z\ge1$, salvo probabilidad $C_D z^{-D}$, todos los óptimos de equilibrio a $(x,s)$ tienen origen $y$ en tiempo cero con
$$
       |y-x+v'(r_\Theta)s|\le z R_s .
$$
Podemos usar $R_s=s^{\xi_0}$ para $\xi_0=(p_0+1)/(2p_0)$ con la potencia disponible $p_0>2$ localmente por [G] (Pol), (OriM). Sirve también [I] (TubBi) en su dominio del récord. En ambas citas se admite todo $D<\infty$. Sea $w$ entero, con
$$
       w\ge C_0(1+\delta s)+zR_s,
$$
donde $C_0$ cubre la constante superior de las secantes de $v'$ y los redondeos.

Se cumple sin promediar las posiciones
$$
 \boxed{\ \|Q_{n,m}(s)-Q_{n,0}(0)\|_2^2
         \le 4(e_{n+2w}-e_n)+C_D z^{-D} .\ }
 \tag{TransporteEtiqueta}
$$
En efecto los gradientes en el bloque $1-w,\dots,n+w$ determinan las alturas en $[-w,n+w]$ salvo una constante. Reconstruimos las del intervalo $[m,m+n]$ en tiempo $s$ usando sólo caminos con origen en ese dato y los relojes frescos, con una respuesta arbitraria para la observación si falta acceso. Se obtienen todos los gradientes correctos si los orígenes para los dos destinos extremos están en $[-w,n+w]$. Basta elegir los orígenes mínimos en cada destino, no decrecientes por intercambio de tramos al encuentro. La unión para los dos extremos da el error requerido, sin costo $n$. Aplicamos (Experimentos) y después la desigualdad triangular al cuadrado. La segunda diferencia involucra el bloque original y su ampliación y tiene segunda media $e_{n+2w}-e_n$ por torre.

## 3. Comparación con una ventana temporal

Con la hipótesis de orígenes de §2 a $s=L$ y $m=\lfloor cL\rfloor$ se tiene
$$
      e_{(m-w)^+}-C_D z^{-D}\le a_L
                   \le e_{m+w}+C_D z^{-D}.
 \tag{VentanaEtiqueta}
$$

**Del bloque a la corriente.** El bloque $1-m-w,\ldots,0$ en tiempo cero y los relojes posteriores permiten reconstruir la corriente en fila cero hasta tiempo $L$ salvo el error indicado. Restringimos los orígenes al intervalo $[-m-w,0]$. Para cada tiempo intermedio todo camino hasta fila cero parte de una fila $\le0$. Si algún óptimo en ese tiempo partiera estrictamente a la izquierda de los orígenes mínimos hacia $(0,L)$, se cruzaría con un óptimo hacia $(0,L)$ que a ese tiempo está en una fila $\le0$.
El intercambio de colas daría un origen menor hacia $(0,L)$, imposible. Esto vale a la vez para todos los tiempos racionales intermedios y basta para las trayectorias càdlàg, tomando también el tiempo final. Así sólo hace falta la estimación de orígenes en este último. Aplicamos (Experimentos) para la cota superior.

**De la corriente al bloque.** Para $1\le n\le m-w$ reconstruimos en tiempo cero el bloque $1,\ldots,n$ desde la corriente en la fila cero en $[-L,0]$ y las marcas de ese intervalo en las filas $1,\ldots,n$. Esas marcas son independientes de la corriente y de la etiqueta por unilateralidad, como se justifica en [prediccion_fila.md](prediccion_fila.md) §2. Se propaga el dato de borde por máximos desde las entradas sucesivas a la fila uno, con alturas iniciales $-\infty$ en filas positivas y cualquier respuesta si falta acceso. Lo obtenido es correcto si los destinos tienen un óptimo con origen $\le0$ en tiempo $-L$, pues ese óptimo pasa por la fila cero y el dato verdadero de borde permite continuar. A su vez cada opción de la reconstrucción se prolonga en el perfil verdadero. Basta verificar el origen hacia el destino $n$ por orden de los orígenes mínimos. El error es el de §2 a tiempo $L$. Por tanto
$$
      \|Q_{n,0}(0)-U_{L,0}(0)\|_2^2\le a_L-e_n+C_D z^{-D}.
$$
Con $n=m-w$ si es positivo resulta la otra cota de (VentanaEtiqueta).

Para $L_n=n/c$ y un $w$ común admisible a $L_n$ y $L_+=(n+w)/c$, aplicamos la última comparación a $L_+$ y la torre al acortar la observación a $L_n$. Como $a_{L_+}\le e_{n+2w}+C_D z^{-D}$ y $a_{L_n}\ge e_{(n-w)^+}-C_D z^{-D}$, resulta
$$
    \|Q_{n,0}(0)-U_{L_n,0}(0)\|_2^2
        \le 4(e_{n+2w}-e_{(n-w)^+})+C_D z^{-D}.
    \tag{TiempoEspacioEtiqueta}
$$
La comparación es en el mismo equilibrio. Para $N\le n<2N$ se puede elegir $w=\lceil C_1(1+\delta N+zN^{\xi_0})\rceil$ con $C_1$ suficientemente grande si $w\le N$, usando (OriM) y $L_+\le3N/c$. Si $w>N$ se conserva la cota trivial por cuatro en lugar de (TiempoEspacioEtiqueta). En ambos casos, por telescopado
$$
 \frac1N\sum_{n=N}^{2N-1}\|Q_{n,0}(0)-U_{L_n,0}(0)\|_2^2
        \le C_D(\delta+zN^{\xi_0-1}+z^{-D}).
$$

## 4. El operador temporal

Sea $\pi=(\pi_r+\pi_{r+\delta})/2$ la ley de la corriente **bilateral** con ancla en cero. Usamos $K$ de [prediccion_fila.md](prediccion_fila.md) §2 en esa ley, de modo que $Kg$ es el predictor de $g$ de la salida dada la entrada. Es una transición de Markov estacionaria por [A] (Cola). Si $\mathsf T_s g(A)=g(A(\cdot+s)-A(s))$, entonces $\mathsf T_s$ es unitario y conmuta con $K$ por invariancia temporal del reloj independiente. Escribimos $U_L$ para la regla sobre la corriente y $B_{m,s}=\mathsf T_s K^m$. Para $m=\lfloor cs\rfloor$ se tiene
$$
 \begin{aligned}
 E_{n,s}&:=\|U_{L_n,m}(s)-U_{L_n,0}(0)\|_2^2\\
 &= a_{L_n}-\|K^m U_{L_n}\|_{L^2(\pi)}^2+
             \|(I-B_{m,s})U_{L_n}\|_{L^2(\pi)}^2\\
 &= a_{L_n}-\|(K^*)^m U_{L_n}\|_{L^2(\pi)}^2+
             \|(I-B_{m,s}^*)U_{L_n}\|_{L^2(\pi)}^2 .
 \end{aligned}
 \tag{TandemEtiqueta}
$$
Se condiciona en toda la corriente inicial o toda la final. El adjunto es el de la ley bilateral, distinto a priori del adjunto sobre el pasado en [objetivo.md](objetivo.md) §31. Por ejemplo la primera caída de energía es la suma para $0\le i<m$ de $\mathbb E\operatorname{Var}((K^i U_{L_n})(A_1)\mid A_0)$. Todas las fórmulas siguen valiendo si restamos $a_{L_n}\Theta$ a cada predictor y reemplazamos $a_{L_n}$ como norma cuadrática por $a_{L_n}(1-a_{L_n})$. En efecto $\mathbb E[U_L\mid\Theta]=\Theta a_L$ y $\Theta$ se identifica en la corriente por su velocidad casi segura, distinta en las dos pendientes. Alternativamente se puede retener $\Theta$ en el estado y tomar el adjunto pendiente por pendiente.

## 5. Consecuencias en un fallo de potencia

Fijemos $2<p\le3$ y supongamos que falla $\Delta_b(\rho)=O(b^p)$ en un compacto interior. Elegimos el récord de [I] §7 con $2<p_-<p_0<p$ y
$$
 M_*=\Delta_b(\rho)/b^p\to\infty,\quad H=1/b,\quad
 t=H^p/M_*,\quad R=\sqrt{tH},\qquad
 \xi=(p+1)/(2p),\quad \zeta=1-\xi .
$$
Aquí $t\gtrsim H^{p_0}$. Sean $r=\rho$ y $\delta=\lambda H/R$ para $\lambda>0$ fija elegida como sigue.
 Por [auditoria_vacio.md](auditoria_vacio.md) §§1–5 existen $\lambda,h,\epsilon_*>0$ fijos tales que en el acoplamiento ordinario por los mismos relojes
$$
    \mathbb P\{J_\delta(r)>\lfloor hR\rfloor\}\ge \epsilon_*.
$$
Para usar **el mismo récord bilateral** basta observar que las cotas de §2 de esa prueba para $a\ge b$ son las de (RecBi) en el intervalo más pequeño de [I]. En $a<b$ se usa convexidad y la cota en $b$. La distancia al borde allí es $\gtrsim b^{1/10^8}$, suficiente para los márgenes a tiempos fijos por $t$. También (EspBi), (TubBi) valen para ambas pendientes porque $\delta=O(H^{-1/2})$.

Sea $N=\lfloor\min(1,h)R/4\rfloor$. Para todo $N\le n<2N$ y desde un índice suficiente,
$$
       c_1\le e_n,a_{L_n}\le 1-c_1
       \tag{VarianzaEtiqueta}
$$
para una constante fija $c_1>0$. En efecto para $N/2\le k\le 3N$, $e_k\le1-\epsilon_*$ por (EtiquetaVacio) en [objetivo.md](objetivo.md). Además, con $X_k=\sum_{i=1}^k(\eta_i-r-\delta/2)$, tenemos $\mathbb E[X_k Q_{k,0}(0)]=\delta k/2\gtrsim H$. Por (EspBi) a duración $t$ y el costo determinista $\delta k/2$, $\|X_k\|_2\lesssim H$. Cauchy–Schwarz da la cota inferior de $e_k$. Para $a_{L_n}$ se usa (VentanaEtiqueta) con $z=N^{(1-\xi_0)/2}$, $w=o(N)$.

Sea ahora $s=\epsilon t$, $0<\epsilon<1$ fija y $m=\lfloor cs\rfloor$. Para cada $0<\kappa<\xi$,
$$
 \limsup_{\rm récord}\frac1N\sum_{n=N}^{2N-1}
  \left(\|Q_{n,m}(s)-Q_{n,0}(0)\|_2^2+E_{n,s}\right)
       \le C_\kappa \epsilon^{\xi-\kappa}.
 \tag{ViajeEtiqueta}
$$
La cota para la primera suma se sigue de (TransporteEtiqueta) con $z=\epsilon^{-\kappa}$, $D$ suficientemente grande y $w$ mínimo admisible en (TubBi). En efecto $R_s\le\epsilon^\xi R$ por (EscBi), $\delta s=\lambda\epsilon R$ y $\sum_{n=N}^{2N-1}(e_{n+2w}-e_n)\le2w$. En la segunda se aplica la desigualdad triangular con los dos $Q$ y la última cota media de §3, que es $o(1)$ en el récord con el $z$ creciente usado para (VarianzaEtiqueta). Por tanto se puede retener una fracción fija de las longitudes en la que, además de (VarianzaEtiqueta), los términos no negativos de (TandemEtiqueta) y la segunda media del cambio del predictor espacial son $O_\kappa(\epsilon^{\xi-\kappa})$. También puede exigirse (EnergiaEtiqueta) con costo $O(1/N)$ por la suma de [objetivo.md](objetivo.md) §39. El conjunto de longitudes puede depender de $\epsilon$.

## 6. Un criterio por predicción en sentido inverso

En una sola pendiente $r$ y para $d\ge1$ sea
$$
    I_d(r)=\big\|\mathbb E_r[\eta_0(0)-r\mid A_d]\big\|_1.
$$
Por unilateralidad $I_d(r)=\|(K^*)^d\psi_r\|_{L^1(\pi_r)}$, donde $\psi_r(A_0)=\mathbb E_r[\eta_0(0)-r\mid A_0]$.
 En efecto las filas nuevas son independientes de $(\eta_0,A_0)$ y la salida se construye con ellas y $A_0$. En particular $I_d$ es no creciente.

**Implicación condicional.** Bastaría, localmente uniforme en $r$,
$$
               I_d(r)\le C d^{-\zeta},\qquad \zeta=(p-1)/(2p),
       \tag{InversaEtiqueta}
$$
para la potencia $p$. Basta incluso controlar, en lugar de $I_d$, la misma predicción condicionada sólo en los **incrementos** de $A_d$ en
$$
                [d/v'(r)-u,\ d/v'(r)+u]
$$
para $1\le u=o(d)$, con la cota uniforme en ese régimen. En ambos casos se puede pedir sólo el promedio en $d$ de la cantidad a controlar en cualquier intervalo $[D,2D]$ con costo $O(D^{-\zeta})$.

**Prueba para el control puntual.** En el récord de §5 fijamos $\epsilon$ pequeño, $s=\epsilon t$, $m=\lfloor cs\rfloor$ y por (ViajeEtiqueta) tomamos $n\in[N,2N)$ con
$$
 \|Q_{n,0}(0)-U_{L_n,m}(s)\|_2
       \le C_\kappa\epsilon^{(\xi-\kappa)/2}+o(1)
$$
usando también el costo medio de §3. Escribamos $Z_n=\sum_{i=1}^n(\eta_i(0)-r_\Theta)$. Por proyección,
$$
     \mathbb E[Z_n Q_{n,0}(0)]=\tfrac12 n\delta(1-e_n)
                           \ge c_2 H,\qquad \|Z_n\|_2\le C H
$$
por (VarianzaEtiqueta) y (EspBi). Por tanto, fijando $\epsilon$ suficientemente pequeño y luego avanzando en el récord,
$$
     \mathbb E[Z_n U_{L_n,m}(s)]\ge c_2 H/2 .
$$
En la pendiente $r_\Theta$ cada término de la última suma está acotado en módulo por $I_{m-i}(r_\Theta)$ ya que $|U|\le1$. El segmento observado está además a distancia $\le C(1+N+s\delta)=O(R)=o(m)$ del tiempo $(m-i)/v'(r_\Theta)$ por (CU). Así la versión de segmento también basta. La cota propuesta daría una mayoración de orden
$$
 N(\epsilon t)^{-\zeta}\le C_\epsilon H(t^{1/p}/H)^{1/2}=o(H)
$$
y la contradicción prueba la implicación.

**Para el promedio.** La demostración anterior es uniforme para $s$ entre $\epsilon t$ y $2\epsilon t$ con $\epsilon$ suficientemente pequeño. Tomamos $s=m/c$ para cada entero $m$ entre $c\epsilon t$ y $2c\epsilon t$, y el segmento con $u=C R$ común. Para cada $m$ la suma de los costos de predicción en ambas pendientes sobre $1\le i\le2N$ es al menos $c_2 H/2$ aunque la longitud seleccionada sea distinta. Promediando primero en $m$ para cada $i$ se obtiene la misma contradicción, pues todos los $m-i$ se cubren con una cantidad fija de intervalos diádicos de escala $\epsilon t$.

Este criterio sólo pide una predicción en primera norma y sin ningún sesgo de muestreo de la fila. En [prediccion_fila.md](prediccion_fila.md) el operador actúa hacia adelante y su predictor se controla por copias con relojes comunes bajo una potencia disponible. Esa cota no se ha transferido a (InversaEtiqueta).


