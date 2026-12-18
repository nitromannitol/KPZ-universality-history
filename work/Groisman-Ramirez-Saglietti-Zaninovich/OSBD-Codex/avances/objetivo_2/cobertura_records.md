# Cuenta espacial de los bloques próximos a un récord

Se suponen las hipótesis de [récords](records.md), en particular (CU) y $\rho=-\delta<0$ en un compacto interior $K$. Conservamos $a_i=h^\rho_{-i}$ y $M_i=\max_{j\ge i}a_j$. Denotamos por $P_n(x)$ el suceso $P_n$ de esa nota trasladado a $x$, a saber
$$
                   \max_{x\le i<x+n}a_i\ge M_{x+n}-\sqrt n .
$$
Son observaciones a tiempo cero en la ley ordinaria. Para $m=Jn$, $J,n$ enteros positivos, ponemos
$$
        Q=\sum_{i=0}^{J-1}\mathbf1_{P_n(in)},\qquad
        F_p(z)=z^{1/p}(1+z)^{1-1/p},\qquad
        D_p(m,n)=\sqrt{m/n}\,F_p(\delta\sqrt m).
$$
Probaremos para todo $1\le p<\infty$,
$$
                       \|Q\|_p\le C_{K,p} D_p(m,n) .
 \tag{CubrirRecord}
$$
La prueba guarda la orientación del semieje al cambiar una parte de los relojes. Para un bloque dado, se vuelve a exigir el conteo en los bloques **posteriores** que quedan inalterados. La sola información del primer momento no daría la estimación.

## 1. Cobrar localizaciones fallidas en norma de momento

El caso $p=1$ es (BloqueRecord). Fijamos $p>1$ y un umbral $n_0$ grande a elegir. Para esta pendiente sea $A_p\ge1$ el supremo, ampliado a uno si hace falta, del cociente $\|Q\|_p/D_p(m,n)$ para $n\ge n_0$, $J\ge1$. Es finito por $Q\le J$ y $F_p(z)\ge z$. Si $\delta\sqrt n>1$, la cota trivial ya sirve con constante uno. Consideramos entonces $\delta\sqrt n\le1$ y $n\ge n_0$.

En cada posición $in$ se emplearán los ensayos de [récords §§2–3](records.md) trasladados. Se permiten copias de relojes independientes para las modificaciones en los distintos ensayos y todas usan el mismo ambiente original. Los tubos de modificación están sólo en los últimos $T=n^{3/2}$ tiempos. Vamos a precisar cómo se controlan juntas las excepciones. Escribimos $D_p=D_p(m,n)$ en la prueba. Para los tres requisitos de índice bueno allí y parámetro $D$ del radio, sea $B_i$ el fallo en el índice cero. Entonces para todo $q$,
$$
               \left\|\sum_{i<J}\mathbf1_{P_n(in)}\mathbf1_{B_i}\right\|_p
                  \le C_{K,p,q} D^{-q} A_p D_p .
 \tag{FueraVarios}
$$
Se entiende $i\ge0$ en las sumas. Como allí se admiten exigencias de localización adicionales en la nueva realización. Las filas consultadas para el índice $i$ son traslaciones de las consultadas para el índice cero.


En efecto a escala $l$ en la prueba de (TestRecord) se redondea $m_l$ por exceso al múltiplo de $n$ siguiente, sin mover el comienzo. El suceso necesario se conserva por monotonía. Escribimos $m_l=b_l n$ con $b_l\le C D^6 2^{2l}$. Para cada $i$ el indicio en el pasado es $P_{m_l}$ en el corte anterior con inicio trasladado por $in$, o el suceso total cuando $\delta\sqrt{m_l}>1$. El número de esos indicios tiene norma $p$ a lo sumo
$$
                            C b_l A_p D_p .
$$
En el primer caso agrupamos los $i$ por residuos módulo $b_l$. Cada grupo tiene paso $m_l$ y está cubierto por una cuenta de longitud total $\le m+m_l$. Por $F_p(Cz)\le C F_p(z)$ para $C\ge1$, se tiene $D_p(m+m_l,m_l)\le 2D_p(m,n)$ si $m_l\le m$. Si $m_l>m$ hay sólo $J$ grupos de un elemento y $J D_p(m_l,m_l)\le b_l D_p(m,n)$ por la misma desigualdad. En el caso del suceso total se usa $D_p\ge J\delta\sqrt n>J/\sqrt{b_l}$.

En el índice $l\ge1$ la transición del fallo al primer éxito exige, además del indicio, una prueba de probabilidad condicional $\le C_{q'} D_{l-1}^{-q'}$ dado el pasado común hasta $-t_l$. Las pruebas pueden ser distintas según la posición. Por la desigualdad triangular en norma condicional $p$, la norma de la suma de los productos es a lo sumo la norma del número de indicios multiplicada por $(C_{q'} D_{l-1}^{-q'})^{1/p}$. Sumando con $q'$ suficientemente grande obtenemos (FueraVarios). También, para sucesos $E_i$ de probabilidad condicional $\le b$ dado el pasado hasta $-T$, vale
$$
            \left\|\sum_{i<J}\mathbf1_{P_n(in)}\mathbf1_{E_i}\right\|_p
                  \le C_{K,p} b^{1/(2p)} A_p D_p .
 \tag{RaroVarios}
$$
Se toma $D$ fijo, el término $l=0$ con factor $b^{1/p}$ y en las transiciones la media geométrica de los costos antes de extraer la raíz. No hace falta independencia de las excepciones en una misma escala.


## 2. Modificación en un sitio de la lista

Escribimos $q_i=\mathbf1_{P_n(in)}$ y $Q_i=\sum_{i+L\le j<J} q_j$, para $L$ entero a elegir. Con las constantes de [récords §3](records.md), el ensayo en $i$ usa el reemplazo del tubo de radio $Hn$ en torno a su característica. Para cada ensayo denotamos por un acento los datos de la realización modificada en ese ensayo únicamente. Las distintas copias no se combinan en un ambiente común. A un suceso $O_i$ del original y un éxito $E_i^*$ de probabilidad $\ge p_*$ sólo de las marcas de reemplazo les pedimos esas mismas condiciones de índice cero bueno a radio $D$ y de puentes altos, respectivamente. Se usa $L>8H$ y $n_0$ suficientemente grande al final. Llamamos $F_i$ al fallo de que tanto la trayectoria elegida hacia $(i+L)n$ en el original como la elegida en el modificado estén en sus tubos de radio $Ln/2$.

Para cualquier $\varepsilon>0$ se puede fijar $D$ primero, luego $H,p_*$ y por último $L,n_0$ para que
$$
 \left\|\sum_{i<J} q_i\mathbf1_{O_i^c}\right\|_p
                    \le\varepsilon A_p D_p,\qquad
 \left\|\sum_{i<J} q_i\mathbf1_{F_i}\right\|_p
                    \le\varepsilon p_* A_p D_p .
 \tag{CostosRecord}
$$
Para el primer costo basta (FueraVarios). Para el segundo, como en el §3 de esa nota, usamos la localización hacia $(i+L)n$ en los dos ambientes como consultas adicionales, ahora a radio $Ln/8$ en (FueraVarios). Para las desviaciones en los puentes desde los extremos de esos radios se usa (RaroVarios) con el costo de (Tubo) menor que cualquier potencia inversa de $L$. Estas pruebas se aplican antes de pedir $E_i^*$.

Si ocurre $q_i=1$, en $O_i\cap E_i^*\cap F_i^c$ se tiene
$$
       M'_{in}-M'_{(i+L)n}\ge2\sqrt n,\qquad Q'_i=Q_i .
$$
En efecto por orden todos los destinos desde $(i+L)n$ hacia la derecha de la coordenada reflejada mantienen su valor por comparación en los dos sentidos, con ancla común anterior. La ganancia de la primera parte es la del ensayo del bloque. Esta vez necesitamos la coincidencia en toda la cola, por lo que se han usado las dos trayectorias de control.

## 3. Absorción y cuenta deslizante

Hay una constante $C_p$ **independiente de $L$** tal que
$$
               Q^p\le (4L)^{p-1}Q+C_p\sum_{i<J}q_i Q_i^{p-1}.
$$
Para $Q\ge4L$ basta considerar los primeros $\lfloor Q/2\rfloor$ índices ocupados, para los que $Q_i\ge Q/4$. El primer sumando tiene esperanza $\le C_{K,p,L}D_p^p$ por (BloqueRecord), pues $\mathbb E Q\le C_K J\delta\sqrt n$ y $D_p^p\ge J^{p/2}\delta\sqrt m\ge J\delta\sqrt n$.

Por independencia del éxito confinado, (CostosRecord), Hölder y la identidad de leyes marginales para cada modificación,
$$
 \begin{aligned}
      p_*\,\mathbb E \sum_{i<J} q_i Q_i^{p-1}
       &\le 2\varepsilon p_* (A_p D_p)^p
          +\frac1{2\sqrt n}
             \mathbb E\sum_{i<J}(M_{in}-M_{(i+L)n})Q_i^{p-1} .
 \end{aligned}
$$
El primer error conserva la probabilidad de éxito. Si el éxito tiene media mayor que $p_*$ se retiene con moneda auxiliar independiente con probabilidad que iguala su media a $p_*$. La suma con fallo de $O_i$ se multiplica por $p_*$ al promediar la copia y la moneda antes de usar Hölder. Para los $F_i$ no se requiere esa independencia. En el último término se han quitado todas las condiciones después de usar las variables modificadas, antes de volver a la ley original.

La suma de descensos sin los factores de las cuentas se acota por $L(M_0-M_{(J+L)n})$, por monotonía y el solapamiento de los intervalos. Por (MomentosRecord) su norma $p$ dividida por $\sqrt n$ es $\le C_{K,p,L}D_p$, ya que $(J+L)n\le (1+L)m$. Usando $Q_i\le Q$ y Hölder, se sigue
$$
         A_p^p\le 1+C_{K,p,L}+2C_p\varepsilon A_p^p
                        + C_{K,p,L,p_*} A_p^{p-1}.
$$
Elegimos $\varepsilon<1/(4C_p)$ antes de los radios. La desigualdad acota $A_p$ uniformemente. Para $n<n_0$ redondeamos la longitud del bloque hacia arriba a $n_0$ sin cambiar el inicio, y agrupamos en residuos de período $n_0$ en los índices $i$. Se puede cubrir cada grupo por la lista de paso $n_0$ de longitud total $\le m+n_0$, pues los desplazamientos son múltiplos de $n_0$. Las constantes fijas se absorben. Esto prueba (CubrirRecord).

Para $1\le n\le m$ enteros cualesquiera, agrupando en residuos módulo $n$, con traslación arbitraria del origen, se deduce
$$
   \left\|\frac1m\sum_{x=0}^{m-1}\mathbf1_{P_n(x)}\right\|_p
             \le C_{K,p}\sqrt{n/m}\,F_p(\delta\sqrt m).
 \tag{DeslizarRecord}
$$
Se amplía la longitud total a lo sumo a $2m$. En particular para $\delta\sqrt m\ge1$ el lado derecho es de orden $\delta\sqrt n$.

