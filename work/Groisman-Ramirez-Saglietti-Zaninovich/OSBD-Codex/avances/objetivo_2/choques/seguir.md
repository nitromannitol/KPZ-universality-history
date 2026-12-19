# Dos características a la entrada de un choque

## 1. Posición y altura

Tomamos $\Pi_I$ de [exterior](exterior.md) con la unidad numerada $k$ y los relojes futuros independientes. Usamos la evolución de [una unidad](../microscopico/una.md). Anclamos ambas alturas en cero al comienzo, y escribimos
$$
 \begin{gathered}
      D_i(t)=h_i^-(t)-h_i^+(t),\qquad K=k-\omega_0,\qquad
            X(t)=\min\{i:D_i(t)\ge K\},\\
      A^\pm_i(t)=h_i^\pm(t)+\rho_\pm i-v_\pm t,\qquad
      \bar\rho=(\rho_++\rho_-)/2,\quad \bar v=(v_++v_-)/2,\\
      b=(v_+-v_-)/\delta,\qquad
          d_+=c_+-b,\quad d_-=b-c_-,\qquad d_\pm\asymp\delta .
 \end{gathered}
$$
La comparabilidad es por (CU) y el teorema fundamental del cálculo. Aquí $b$ denota la velocidad de choque, que puede diferir de la recta auxiliar que separaba las regiones de relojes en la prueba de (ExteriorChoque). La altura de fondo en la partícula es $H^{K-1}_{X(t)}(t)=h^-_{X(t)}(t)$ y arranca en cero. Definimos el precio centrado y el desplazamiento
$$
       Y(t)=h^-_{X(t)}(t)+\bar\rho X(t)-\bar v t,\qquad
       V(t)=\delta(X(t)-bt).
$$
La pareja $(V,Y)$ tiene incrementos estacionarios. En efecto el incremento de $h^-_{X(t)}(t)$ entre dos tiempos se calcula reanclando la altura menor en la posición de la partícula al primer tiempo y usando los gradientes de la pareja y la numeración actual de la unidad. Por [infinita §3](../microscopico/infinita.md) ese entorno es estacionario, y los relojes posteriores trasladados al sitio actual son frescos. La altura llamada menor corresponde aquí al perfil de gradientes menores.

Por definición de $D$ y por la etiqueta se tienen las identidades
$$
 \begin{aligned}
    D_i(t)&=\delta(i-bt)+A^-_i(t)-A^+_i(t),\\
    K\le D_{X(t)}(t)&< K+\omega_{X(t)}(t),\\
    V(t)&=A^+_{X(t)}(t)-A^-_{X(t)}(t)+D_{X(t)}(t),\\
    Y(t)&=\tfrac12\big(A^+_{X(t)}(t)+A^-_{X(t)}(t)+D_{X(t)}(t)\big).
 \end{aligned}
 \tag{AlturaChoque}
$$
En particular $\|D_{X(t)}(t)\|_p\le C_p$ para todo tiempo determinista por $|K|\le\omega_0$ y (ColaUnidad) aplicada al comienzo y en el entorno estacionario final.

## 2. Volver de un sitio de observación a la entrada

Para cada $t\ge1$ tal que $R=\delta^3t\ge1$ y cada sitio determinista $i$,
$$
           \|A^\pm_i(t)-A^\pm_{i-c_\pm t}(0)\|_p\le C_p t^{1/3}.
 \tag{VolverChoque}
$$
Las alturas se interpolan en espacio. Además, para todo $m\ge1$ con $\delta\sqrt m\ge1$ y cualquier tiempo $t\ge0$,
$$
        \left\|\sup_{|j-i|\le m}|A^\pm_j(t)-A^\pm_i(t)|\right\|_p
                                    \le C_p\sqrt m .
 \tag{VentanaChoque}
$$
En esta afirmación el centro $i$ es determinista y puede estar en cualquier sitio de la recta.

Para la segunda cota usamos la regla de [muestreo §1](../microscopico/muestreo.md) con los $\lceil m\rceil$ sitios desde uno, permitiendo además el futuro. La ley ordinaria se pondera por $Z/(\delta\lceil m\rceil)$, donde $Z$ es la masa total en ese bloque al comienzo. La norma dos de este peso es $\le 1+C/(\delta\sqrt m)\le C'$ por (EspP). El sitio elegido puede trasladar el centro dentro de un intervalo de longitud $\lceil m\rceil$. Mayoramos por la oscilación ordinaria sobre la ampliación determinista de radio $3\lceil m\rceil$, que tiene norma $2p$ a lo sumo $C_p\sqrt m$ por estacionariedad y el máximo diádico en (EspP). Cauchy–Schwarz prueba (VentanaChoque).

Para (VolverChoque) aplicamos exactamente el mismo promedio con $m=\lceil t^{2/3}\rceil$, pues $\delta t^{1/3}\ge1$. Un traslado de ambos sitios en a lo sumo $m$ se absorbe usando las oscilaciones espaciales a tiempo cero y a tiempo $t$, en la **ley ordinaria** antes de ponderar. A sitios fijos el error de volver por la característica tiene norma $2p$ a lo sumo $C_p t^{1/3}$ por (Transporte) de [varianza](../varianza.md), incluido el cambio por interpolación en una fila. Reanclar al punto elegido al comienzo resta la misma constante en los dos términos. El mismo Cauchy–Schwarz concluye.

## 3. Precio en la etiqueta en vez de la posición predicha

Escribamos
$$
       M=\delta t,\qquad r=\sqrt M/\delta,\qquad
          R=\delta^3 t=\delta^2 M .
$$
Para $R\ge1$ y $t\ge1$, $r\le M$, $\delta\sqrt r=R^{1/4}\ge1$. Además $t^{1/3}=\sqrt M\,R^{-1/6}$ y $\sqrt r=\sqrt M\,R^{-1/4}$. Para todo $p\ge1$ tenemos
$$
       \|X(t)-bt\|_p\le C_p r,\qquad
       \|A^\pm_{X(t)}(t)-A^\pm_{bt}(t)\|_p\le C_p\sqrt r .
 \tag{MoverChoque}
$$
En el resto de esta demostración y en los radios auxiliares del §4 usaremos la letra $r$ para el radio redondeado superiormente $r_*=\max(1,\sqrt{t/\delta})$. En efecto $\sqrt{t/\delta}$ puede ser menor que uno si $1\le t<\delta$. Se tiene $r_*\le\min(M,t^{2/3})$ pues $M=R^{1/3}t^{2/3}$ y $\sqrt{t/\delta}=t^{2/3}R^{-1/6}$. Además $\delta\sqrt{r_*}\ge1$ y $r_*\le C_K\sqrt{t/\delta}$ por la cota superior de $\delta$, así que se conservan las conclusiones a la escala original.

En cada uno de los sitios a distancia $\le u r+2$ de $bt$, $u\ge1$, fijado determinísticamente, (VolverChoque) y (ColaUnidad) dan
$$
              \|A^\pm_i(t)\|_q\le C_q(t^{1/3}+\sqrt{1+ur+d_\pm t})
                                 \le C'_q \sqrt{uM}.
$$
En efecto el argumento inicial está a distancia $\le ur+2+d_\pm t$ de cero. Si $X(t)>bt+ur$ miramos $D_i(t)<K$ en $i=\lfloor bt+ur\rfloor$. Si $X(t)<bt-ur$ miramos $D_i(t)\ge K$ en $i=\lceil bt-ur\rceil$. Para $u\ge 2$, como $\delta(ur-1)\ge u\sqrt M/2$, por (AlturaChoque) se requiere en alguno de los dos casos
$$
           |A^-_i(t)|+|A^+_i(t)|+|K|\ge u\sqrt M/2.
$$
El costo es $\le C_q u^{-q/2}$ para cualquier $q$ fijo. Integrar prueba el primer control, tomando $q>2p$.

Para el segundo usamos (VentanaChoque) en el centro entero más cercano a $bt$ a radios $\lceil 2^{j+1}r\rceil$, $j\ge0$. La primera zona cuesta $C_p\sqrt r$. En cada corona posterior con desplazamiento $>2^{j-1}r$ usamos esa cota de oscilación a orden $2p$ y la probabilidad recién probada elevada a $1/(2p)$. Tomando $q$ suficientemente grande se suman los costos $C_{p,q}\sqrt{2^j r}\,2^{-jq/(4p)}$. La interpolación se absorbe en los radios. Así se obtiene (MoverChoque).

## 4. Dos valores al comienzo

Sumando (VolverChoque) desde el entero vecino, el costo de interpolar una fila absorbido por (VentanaChoque) con radio $r$ y por (VentanaChoque) a tiempo cero, y (MoverChoque), resulta
$$
 \begin{aligned}
       \|A^+_{X(t)}(t)-A^+_{-d_+t}(0)\|_p+
       \|A^-_{X(t)}(t)-A^-_{d_-t}(0)\|_p
                     &\le C_p t^{1/3}.
 \end{aligned}
 \tag{OrigenesChoque}
$$
En particular
$$
                   \|V(t)\|_p+\|Y(t)\|_p\le C_p\sqrt{\delta t}
                     \qquad(t\ge1,\ \delta^3t\ge1).
 \tag{MomentoChoque}
$$
Por (AlturaChoque), para cada intervalo $I$ fijo, la esperanza de cada proceso tiene crecimiento sublineal en tiempo grande. Es aditiva por estacionariedad de incrementos y los momentos son finitos a tiempos pequeños también. Para esta última afirmación se puede escribir el valor a tiempo pequeño como diferencia del valor en un tiempo grande y el incremento posterior al pequeño de duración grande. Se deduce que ambas esperanzas son idénticamente cero al comparar un tiempo cualquiera con sus múltiplos enteros. Se recupera la velocidad $b$ y se tiene exactamente
$$
            \mathbb E h^-_{X(t)}(t)
                     =(\bar v-\bar\rho b)t
                     =(v_\pm-\rho_\pm b)t .
 \tag{MediaChoque}
$$
