# Réplicas y una escala local para la fluctuación característica

**Sin (CU).** Con las convenciones de [franja](franja.md), tomamos $r-h,r,r+h$ en un compacto interior de pendientes, $0<h\le1$, y duraciones hasta $T$. Sean
$$
 \begin{aligned}
  c&=v'(r),\qquad w=v'(r+h)-v'(r-h),\\
  b&=h^{-1}+hwT,\qquad
  U=\max\{b,U_{r-h}(T),U_r(T),U_{r+h}(T)\},\qquad R=U/h .
 \end{aligned}
$$
En esta nota $b$ es una escala de altura. En particular $R\ge wT$ y $\sqrt R\le U$. Demostraremos para cualquier $\epsilon>0$ fijo
$$
              U_r(T)\le C_\epsilon b+
                         \epsilon\max\{U_{r-h}(T),U_{r+h}(T)\}.
 \tag{Retroaccion}
$$
La posibilidad de tomar $\epsilon$ arbitrariamente pequeño es importante al combinar escalas. El argumento usará las normas espaciales de [DifusivoLibre](difusivo.md) en ambos signos.

## 1. El costo de salir de la franja

Trabajamos en $[-t,0]$, $0<t\le T$, con destino determinista $y$. Para un camino $\pi$ hacia él ponemos
$$
 \Delta(\pi)=\sup_{0\le u\le t}|i(-u)-y+cu|,\qquad
 Z=H(\pi)+r\Delta i-v(r)t ,
$$
donde $\Delta i$ es el número de avances. Para $m=\lfloor ct\rfloor$ denotamos por $S(x)=h_x(-t)-h_{y-m}(-t)+r(x-y+m)$ el error de entrada a partir de la fila de referencia. Entonces
$$
     X=h_y(0)-h_{y-m}(-t)+rm-v(r)t
                      =\max_\pi\{Z+S(i(-t))\}
$$
tiene la ley de $X_r(t)$. Sean $q>0$ fijo y $a\ge1$. Para alguna constante $C_0$ independiente de $q$,
$$
 \mathbb P\{\exists\pi:\ \Delta(\pi)\ge C_0 a R,\
                           Z+S(i(-t))\ge -a U\}\le C_q a^{-q}.
 \tag{SalirFranja}
$$
Se puede omitir $S$ y en esa versión el costo es $\le C e^{-d\sqrt a}$.


En efecto, para $sR\le\Delta(\pi)\le 2sR$, $s\ge C_0a$, cortamos en un instante de máximo desvío, admitiendo los dos lados de las marcas. En el último tramo desde ese punto el desplazamiento difiere en módulo de $c$ por su duración en al menos $sR$. Al cambiar su precio a $z=r+h$ o $r-h$ según el signo, se obtiene para el premio de todo el camino
$$
                 Z\le Y_1+Y_2-s U+h w T ,
$$
donde $Y_1$ es el máximo positivo del prefijo de inicio temporal fijo y final libre a precio $r$, y $Y_2$ es el mayor de los dos máximos positivos de sufijo de tiempo final fijo a los precios desplazados. Todos los tramos están contenidos en la franja determinista de radio $2sR$ hacia $y$ a velocidad $c$. El costo de cambio del centrado, aparte del desplazamiento, usa $0\le v(z)-v(r)-(z-r)c\le h w$ por convexidad. Por (FranjaLibre), las colas de los $Y$ en unidades de $U+\sqrt{2sR}\le C\sqrt s\,U$ son exponenciales uniformes. La oscilación inicial en radio $2sR+2$ tiene todas las normas fijas acotadas por $C_q\sqrt{sR}$ por (DifusivoLibre). Elegimos $C_0\ge8$. Para contrarrestar la pérdida, alguno de estos términos debe superar $sU/8$. La unión sobre $s=C_0 a\,2^k$, $k\ge0$, prueba (SalirFranja) por Markov al orden que haga falta.

La misma partición, incluyendo una franja central, da para $a\ge1$
$$
                \mathbb P(X>aU)\le C_q a^{-q}.
 \tag{ExcesoFranja}
$$
En la central de radio $C_0aR$ se aplican directamente (FranjaLibre) y la cota de oscilación inicial, y fuera basta (SalirFranja). Sin error de entrada la cola del máximo libre centrado de precio $r$ se acota por $C e^{-d\sqrt a}$ con el mismo razonamiento.

## 2. La cola negativa

Sea $W_y(a)$ el máximo de $Z$ sin la entrada en la franja hacia $y$ de radio $C_0 aR$ en la duración completa $t$. El origen es libre y el destino fijo. Se admite $-\infty$ si no hay camino. La variable $W_y(a)$ usa sólo los relojes de la franja. Se tiene para $a\ge1$
$$
 \begin{aligned}
       \mathbb P(W_y(a)<-a U/2)&\le C/a,\\
       \mathbb P(X<-aU)&\le C_q a^{-q}\qquad(q>0).
 \end{aligned}
 \tag{DeficitFranja}
$$
En efecto $\mathbb P(X<-aU/4)\le 4/a$ por definición de $U$. Si $X\ge-aU/4$, por (SalirFranja) salvo probabilidad $\le C_q a^{-q}$ los óptimos están en la franja. La oscilación del error de entrada en la franja en módulo supera $aU/4$ con probabilidad $\le C_q a^{-q}$ por (DifusivoLibre) a orden alto y $\sqrt R\le U$. Esto da la primera cota.

Para la segunda trasladamos el destino a $m_0$ filas deterministas (incluida la original), separadas por pasos $\lceil 4 C_0 a R\rceil$, con $m_0>q$ entero fijo. Las copias de $W_y(a)$ son independientes. Usamos el **mismo equilibrio** para todas las filas. Todas las variables $X$ respectivas difieren de la original en a lo sumo $aU/8$ salvo costo $C_q a^{-q}$, por los dos incrementos espaciales en los cortes inicial y final a distancias $O_{m_0}(aR)$. Los errores de entrada en todas las franjas cuestan también a lo sumo $aU/8$ con el mismo tipo de excepción. Por tanto, si $X<-aU$, en los $m_0$ sitios se requiere $W_y(a)<-aU/2$, salvo esas excepciones. El costo adicional es $\le (C/a)^{m_0}$, como se quería. En consecuencia para cada $p\ge1$ fijo
$$
           \sup_{t\le T}\|X_r(t)\|_p\le C_p U .
 \tag{MomentoFranja}
$$
En particular se obtuvo integrabilidad uniforme en esta escala partiendo sólo de una primera norma temporal. Se usaron normas espaciales de mayor orden.

## 3. Contracción por comparación de dos copias

Si a lo largo de una sucesión $U/b\to\infty$, se tiene
$$
                         U_r(T)=o(U).
 \tag{ReducirFranja}
$$
En efecto $\sqrt R/U=(hU)^{-1/2}\to0$. Para cualquier $t\le T$ y $a\ge1$ fijo comparemos dos destinos separados por $\lceil 4 C_0 aR\rceil$ en la misma realización. Los dos valores de $X$ difieren en norma uno en $O(\sqrt{aR})=o(U)$. En cada destino, salvo probabilidad $\le C_q a^{-q}$, todos los óptimos están en su franja, por (SalirFranja) y (DeficitFranja). Entonces $X$ y $W_y(a)$ difieren a lo sumo en la oscilación inicial de primera norma $O(\sqrt{aR})$. Las variables $W_y(a)$ son independientes. Para hacer explícito el argumento de concentración, truncamos esas variables y $X$ a $[-B U,B U]$ con $B$ fijo. La truncación envía $-\infty$ al extremo inferior y es 1-Lipschitz entre valores finitos. La segunda norma de la diferencia de las dos truncaciones de $W_y(a)/U$ tiene cuadrado de límite superior a lo sumo $C_q B^2 a^{-q}$, por las comparaciones anteriores y acotación. Por independencia e igualdad en ley es dos veces la varianza de cada truncación.

De nuevo por la comparación en un sitio, y tomando $a\to\infty$ después del límite superior, se obtiene varianza tendiente a cero para $X/U$ truncada a $[-B,B]$. Por (MomentoFranja) a orden cuatro se retira la truncación haciendo crecer $B$. Como $X$ está centrada, resulta $\mathbb E|X|/U\to0$ para cualquier elección de $t\le T$. El caso $t=0$ es inmediato. Se sigue (ReducirFranja). Ahora si (Retroaccion) fallara se podrían encontrar $U_r(T)/b\to\infty$ y $U_r(T)>\epsilon\max(U_{r-h}(T),U_{r+h}(T))$, contradicción.


## 4. Una versión explícita

Se puede extender $v'$ por los valores constantes de los extremos de una ampliación compacta del intervalo de pendientes interior. Sea $h>0$ suficientemente pequeño, con $r$ en el intervalo original. Denotemos
$$
    w_h(s)=v'(s+h)-v'(s-h),\qquad
    \overline w_h(r)=\sum_{k\in\mathbb Z}2^{-|k|}w_h(r+kh).
$$
Se tiene
$$
             U_r(T)\le C\big(h^{-1}+hT\overline w_h(r)\big).
 \tag{AnchuraLocal}
$$
En efecto se usa (Retroaccion) con $\epsilon=1/4$ iterando a lo largo de la rama que maximiza, durante $m=\lfloor d/h\rfloor$ pasos para $d$ pequeño según el margen de la ampliación. A distancia $k$ de la pendiente inicial se llega por primera vez en al menos $|k|$ pasos, así que la suma de los pesos que puede recibir queda acotada por $C4^{-|k|}$. El resto cuesta $C4^{-m}(1+T)$ por (TemporalCrudo) y los momentos de un sitio. Por (MedioApoyo) se tiene $w_h(r)\ge d' h^2$, lo que absorbe ese resto para todo $T$ simultáneamente. Las medidas en las que se calcularon los $U$ son las marginales de equilibrio en las respectivas pendientes. La comparación no usó una ley acoplada de esas pendientes.

