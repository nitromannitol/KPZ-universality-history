# Unidades de altura y distancia sin curvatura supuesta

## Comparar radios y centros

Por (Duplicación), en cada compacto interior existen $0<\alpha<1<\beta$, $h_0>0$, tales que
$$
   d(H/h)^\alpha\le\frac{w_H(r)}{w_h(r)}
                   \le C(H/h)^\beta,\qquad 0<h\le H\le h_0 .
 \tag{Radios}
$$
En efecto dos intervalos adyacentes de igual longitud tienen masas comparables para la medida de Stieltjes $dv'$. Para cubrir el primero con un intervalo centrado en el segundo basta multiplicar el radio por cuatro. Usamos dos veces (Duplicación) en una ampliación compacta y repetimos en sentido contrario. En particular $w_{2h}(r)\ge(1+d_0)w_h(r)$ con $d_0>0$ fijo, por las dos mitades centrales y sus vecinas exteriores. Se iteran las dos desigualdades y se redondea entre potencias de dos, reduciendo $\alpha$ y aumentando $\beta$ si hace falta. Tomando $H$ fijo se deduce en particular la continuidad de Hölder de $v'$.

De la misma comparación y de integrar sobre la mitad exterior en la segunda línea se obtiene
$$
 \begin{aligned}
    |v'(r\pm h)-c|&\asymp w_h(r),\\
       v(r\pm h)-j\mp h c&\asymp h w_h(r).
 \end{aligned}
 \tag{Cambiar-precio}
$$
Usaremos $u\asymp v$ para cotas por múltiplos positivos en ambos sentidos. Si $|r'-r|\le D H$, entonces $w_H(r')\asymp_D w_H(r)$ por inclusión en los intervalos de radio $(D+1)H$ y (Radios), suponiendo $(D+2)H$ suficientemente pequeño. Así para $H=a h$ pequeño, $a\ge1$,
$$
                  w_h(r\pm ah)\le C a^{-\alpha} w_{ah}(r).
 \tag{Vecino}
$$
El decrecimiento en $a$ usa el cambio de radio en el centro desplazado y después la comparación a radio grande.


## Un reloj determinista

Para $B\ge1/h_0$ definimos
$$
       t_r(B)=\frac{B^2}{w_{1/B}(r)},\qquad
       B_t=B_t(r)=t_r^{-1}(t),\qquad R_t=R_t(r)=B_t^2 .
$$
La función $t_r$ es continua y estrictamente creciente hasta infinito. Por debajo del extremo de la imagen tomamos $B_t=1/h_0$. Así $t\,w_{1/B_t}(r)\le B_t^2$ en todos los casos, con igualdad para $t$ suficientemente grande uniformemente por compacidad y (Inversas). Para $1\le s\le t$,
$$
 \begin{gathered}
             d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta,\\
       \theta=\frac{1}{2+\beta},\qquad
       \Theta=\frac{1}{2+\alpha},\qquad 0<\theta<1/3<\Theta<1/2 .
 \end{gathered}
 \tag{Reloj}
$$
En efecto donde valen las igualdades, $t/s$ es el producto de $(B_t/B_s)^2$ por $w_{1/B_s}/w_{1/B_t}$ y se aplica (Radios). Los tiempos restantes hasta el comienzo de las igualdades se absorben en constantes. En particular $R_t=o(t)$ uniformemente. A $|z-r|\le D/B_t$ con $D$ fijo y $t$ suficientemente grande, $t_z(B_t)\asymp_D t$ por comparación de centros, luego $B_t(z)\asymp_D B_t(r)$ por (Reloj).

Fijemos un tiempo $T$ y abreviemos $B=B_T$, $R=R_T$. Para todo $t\le T$ y en la ley ordinaria del precio de referencia,
$$
     \|X_r(t)\|_p+\|W_t(r)-tj\|_p\le C_p B_t\le C_p B,\qquad p\ge1 .
 \tag{Tránsito-propio}
$$
Es (Escala-propia) al propio plazo. Hacia una fila fija, para $l\ge1$, todos los óptimos del equilibrio en la duración $t$ tienen desvío a lo sumo $C l R_t$ de la característica hacia esa fila y $Z_r\ge-C l B_t$, salvo coste $C_p l^{-p}$ para cualquier $p$ fijo. Para la cota de precio, a partir del tránsito se retira la oscilación inicial en radio $C l R_t+2$, de normas $\le C_q\sqrt l B_t$ por (Difusivo), tomando $q$ suficientemente grande según $p$.


## Una celda fija

Llamamos posición transversal de una trayectoria a tiempo $u$ a $i(u)-cu$. Para caminos de duración completa $T$ con la posición transversal final en un intervalo de radio $D R$ centrado en $x$ y origen libre, salvo coste $C_D e^{-d_D\sqrt l}$, $l\ge1$, se cumplen simultáneamente
$$
      Z_r\le l B,\qquad
      Z_r\ge-l B\ \Longrightarrow\
                 \sup_u |i(u)-cu-x|\le C_D l R .
 \tag{Celda}
$$
Vale lo mismo con el intervalo en la posición transversal inicial y destino libre. Para probarlo repetimos (Llegada) sin (Corto). Para un desvío entre $sR$ y $2sR$, en el tramo entre un corte de máximo desvío y el extremo restringido se descuenta al menos $(s-D)B/4-B$ usando (Cambiar-precio) o la desigualdad de convexidad con paso $1/(4B)$. El término $B$ basta porque $T w_{1/B}\le B^2$. Para $s\ge C_D l$ los dos máximos de tramos en la franja de radio $2sR$ tienen que compensar una pérdida de orden $sB$. Por (Franja) y (Local-exacto) el coste es $\le C e^{-d\sqrt s}$ y se suma en anillos diádicos. El exceso dentro de la franja central se acota por (Franja) en unidades $C_D\sqrt l\,B$. Esto cubre también duraciones pequeñas.

Si las dos puntas están en celdas de índices $a,b$ de una partición en intervalos de longitud $R$ para la posición transversal, con una misma malla, para alguna constante $\kappa>0$,
$$
 \mathbb P\{\exists\pi:a\to b,\quad Z_r/B\ge l-\kappa|b-a|\}
                          \le C e^{-d\sqrt{l+|b-a|}},\qquad l\ge0 .
 \tag{Celda-preliminar}
$$
Si $l\ge2\kappa|b-a|$, basta el exceso, usando en (Celda) por ejemplo nivel $l/3$ para $l$ grande. En caso contrario se exige al menos $-\kappa |b-a|B$ con desvío $\ge(|b-a|-1)R$. Basta tomar $\kappa$ pequeño en (Celda). Los parámetros acotados se pagan aumentando la constante.

