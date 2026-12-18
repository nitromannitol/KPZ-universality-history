# Equilibrio visto desde rectas de duración finita

Trabajamos de aquí en adelante en un compacto de $I$, con ampliaciones fijas sucesivas dentro del mismo abierto. Los precios relacionados por $c=v'(r)$ y $r=R(c)=-G'(c)$ permanecerán en tales ampliaciones. Para una entrada de pendiente $z$ a tiempo $-s$ sea $Y_s^z(n)$ la altura en cero menos la altura en $n$ a tiempo cero. Usamos la recta real de alturas $-zi$ y los mismos relojes que en el equilibrio en todos los intervalos comunes. Sea $S_n=h_0-h_n=\sum_{i=1}^n\eta_i$ en $\mu_r$ ordinaria, anclada en el pasado de esos relojes.

## Convergencia desde una recta real en el mismo ambiente

Para $n$ fijo,
$$
                Y_s^r(n)\longrightarrow S_n\quad\text{en }L^1 .
 \tag{Desde-recta}
$$
Damos una prueba que quita el redondeo inicial. El proceso de gradientes se extiende a la topología producto sobre $\mathbb R^{\mathbb Z}$ y sigue siendo Feller por el cono finito y la continuidad de la actualización. Empezamos en el gradiente constante $r$ y en una copia estacionaria $\mu_r$ con los mismos relojes futuros. La primera evolución es invariante en espacio y conserva media $r$ por (Conservación). Su ley promediada en $[0,T]$ tiene costo medio (Costo) igual a $\mathbb E W_T(r)/T-cr\to G(c)$. Por coercividad hay ajuste, también del par, y todo límite conjunto es invariante por la dinámica común. Fatou y (Costo), válido para gradientes reales por el mismo argumento variacional, dan igualdad y convergencia de los primeros momentos absolutos en las leyes promediadas a lo largo de toda subsucesión convergente. El argumento de densidad preservada y desintegración vale con una familia numerable que determina las probabilidades en el producto real. La densidad de la primera marginal es entonces $r$ casi seguramente.

La prueba de (Cancelación) sigue siendo válida. Para forzar una cancelación si hay dos discrepancias opuestas se restringe el evento a una banda con ambas configuraciones acotadas por una constante, conservando probabilidad positiva. En cada paso basta un número fijo de anillos del sitio anterior para volver positivos ambos valores, pues antes del primer envío de una fila sólo recibió masa y cada recepción es de al menos uno. No se necesitan átomos en la ley inicial. Así el límite del par es diagonal. La integrabilidad uniforme en los promedios implica que la media de la discrepancia absoluta por sitio tiende a cero en promedio temporal. Como es no creciente en tiempo, tiende a cero sin promediar. La realización por el pasado de $\mu_r$ y la traslación temporal identifican la ley de las diferencias a horizonte $s$, lo que prueba (Desde-recta).

En particular si $s_k\to\infty$ y $z_k\to r$, $Y_{s_k}^{z_k}(n)\to S_n$ en $L^1$. Por monotonía de los gradientes y conservación de su media se tiene exactamente
$$
  \mathbb E|Y_s^z(n)-Y_s^{z'}(n)|=n|z-z'| .
$$
Lo mismo vale en el acoplamiento ordenado de equilibrios. Una red finita da incluso uniformidad en $r$ para $n$ fijo. No se infiere aquí una tasa en $s$.


## Rectas a dos horizontes

De (Velocidad), para dos velocidades en un compacto interior de separación $l>0$,
$$
       R(u+l)-R(u)\ge \exp[-C\log^2(C/l)] .
 \tag{Separar}
$$
Tomemos precios $z_1<z_2$ con $l=v'(z_2)-v'(z_1)$. Para $1\le s\le S$, $n\le sl/4$, fuera de una excepción de probabilidad
$$
        C(1+S)^2\exp\{-d(s^2/S)\exp[-C\log^2(C/l)]\}
 \tag{Dos-horizontes}
$$
se cumplen $Y_s^{z_1}(n)\le Y_S^{z_2}(n)$ y $Y_S^{z_1}(n)\le Y_s^{z_2}(n)$.

En efecto, en la losa común de duración $s$ los óptimos hacia cero del primer precio tienen desplazamiento $\le s(v'(z_1)+l/3)$ y los óptimos hacia $n$ del segundo desplazamiento $\ge s(v'(z_2)-l/3)$, para cualquiera de los horizontes. Para la primera cota sea $z'=R(v'(z_1)+l/4)$. Por (Afín), el premio con precio del tramo común de cualquier óptimo largo es al menos $sv(z_1)-2\epsilon s$ fuera de los errores de tamaño $\epsilon s$ del máximo completo y de los máximos en la losa anterior en toda posible fila intermedia. Para un óptimo corto basta el error del máximo corto. En esa misma losa común el máximo a $z'$ es a lo sumo $sv(z')+\epsilon s$. Si el desplazamiento era $m$ resulta
$$
        (z'-z_1)m\le s[v(z')-v(z_1)]+3\epsilon s
               \le s(z'-z_1)(v'(z_1)+l/4)+3\epsilon s .
$$
Elegimos $\epsilon=\exp[-C_1\log^2(C_1/l)]$ tan pequeño que $3\epsilon\le (z'-z_1)l/12$ por (Separar). Para la otra cota se elige $R(v'(z_2)-l/4)$ por debajo del segundo precio y se usa la secante en ese sentido. El cono de los destinos limita las posibles filas intermedias a $O(1+s)$ salvo error exponencial en $s$. (Afín) da el costo anunciado al unir las pruebas porque $\min(\epsilon^2s^2/S,\epsilon s)=\epsilon^2s^2/S$. Si $S-s<1$ basta (Palabras) a duración uno. Invirtiéndose el orden de filas en el corte, el cruce y el intercambio de colas después del encuentro dan las dos comparaciones de alturas.

## Un encaje con excepciones localizadas

Sea $c=v'(r)$, $0<\delta\le\delta_0$ con $\delta_0$ suficientemente pequeño. Ponemos
$$
 \begin{gathered}
 P=\exp\{C_0\log^2(C_0/\delta)\},\qquad
 T\ge P,\quad T_k=T P^{(3/2)^k-1},\\
 z_k^\pm=R(c\pm2^{-k}\delta).
 \end{gathered}
$$
Para $1\le n\le\delta T/10$ el fallo de
$$
             Y_T^{z_0^-}(n)\le S_n\le Y_T^{z_0^+}(n)
 \tag{Encaje}
$$
está contenido, salvo un nulo, en una unión de eventos $E_k$ de los relojes de las últimas $T_{k+1}$ unidades en filas a distancia $\le5T_{k+1}+4$ de cero, con
$$
 \mathbb P(E_k)\le C\exp\{-d T P^{-7/12}(T_k/T)^{5/12}\}
                         \le C e^{-d T_k^{5/12}} .
 \tag{Local}
$$
Valen estas inclusiones al trasladar conjuntamente tiempo y filas, en cada consulta determinista.


En efecto, la separación consecutiva en velocidad es $l_k=2^{-k-1}\delta$. Se tiene $n\le T_k l_k/4$ y podemos tomar $C_0$ tan grande que
$$
      C\log^2(C/l_k)\le (3/2)^k\log(P)/12
                        \qquad(k\ge0)
$$
porque $(1+k)^2/(3/2)^k$ es acotado. Por (Dos-horizontes) los costos tienen exponente de módulo al menos
$$
 d(T_k^2/T_{k+1})P^{-(3/2)^k/12}
              =d T P^{-7/12}(T_k/T)^{5/12}\ge d T_k^{5/12}.
$$
Aquí $T_{k+1}\le T_k^{3/2}$, por lo que se absorben los prefactores bajando $d$. El ensayo local compara las dos rectas consecutivas de cada lado y declara fallo también si para medirlas se sale del recinto, de costo exponencial por el cono. Sin fallo hay cadenas de desigualdades desde $Y_T^{z_0^\pm}$ hasta $Y_{T_k}^{z_k^\pm}$. Por (Desde-recta) ambas últimas variables convergen al mismo $S_n$ en probabilidad para este $n$. Tomando una subsucesión común con convergencia casi segura se obtiene la inclusión en los **propios relojes** del equilibrio.

## Colas de gradientes y de sumas

Para $\delta$ fijo tomamos $T=C_\delta(n+x+1)$, con $C_\delta$ suficientemente grande. Por (Local) el costo en el nivel $k$ es a lo sumo $C_\delta\exp[-d_\delta T(T_k/T)^{5/12}]$. Usando (Afín) en los dos destinos de cada recta, para $x\ge0$ resulta
$$
 \mathbb P\{S_n\notin[nz_0^--x,nz_0^++x]\}
  \le C_\delta(1+n)^2\exp\{-d_\delta\min(x^2/n,x)\}.
 \tag{Laterales}
$$
Se absorbe el prefactor dependiente de $x$ en $x>n$. En particular para algún $d>0$ localmente uniforme,
$$
                        \mathbb E_{\mu_r}e^{d|\eta_0|}\le C .
 \tag{Gradiente}
$$
Más precisamente, para $x\ge1$ el evento $|\eta_i|>C+x$ queda cubierto salvo nulo por pruebas anteriores al corte en recintos de duración $R$ y radio espacial $\le C R$. Una usa los máximos afines en la duración $T=C_\delta(2+x)$ y cuesta $C e^{-d x}$ incluyendo salida del cono. Las demás tienen duraciones $R=T_{k+1}$ y costos
$$
          \le C\exp[-d x(R/x)^{2/9}].
 \tag{Testigo}
$$
En efecto $T_{k+1}/T=P^{1/2}(T_k/T)^{3/2}$ con $P$ fijo, y basta debilitar $5/12$ a $1/3$ en el exponente del nivel $k$. En cada intervalo diádico de duraciones hay un número acotado de pruebas. Para cualquier potencia fija $p$, la suma de los costos multiplicados por $(1+R+s)^p$ es $\le C_p(1+s)^p e^{-d_p x}$ para $s\ge0$. Si la consulta es el instante previo a una marca real, se usa (Inserción) para integrar esas pruebas del pasado estricto.


## Orígenes y caminos cerca de la velocidad característica

A duración $u\ge\exp[C_2\log^2(C_2/\delta)]$, $C_2$ suficientemente grande, hacia un destino fijo, todo camino cuyo premio incluida la altura inicial esté a distancia $\le u^{3/4}$ del óptimo de equilibrio tiene desplazamiento $m$ con
$$
                     |m-cu|\le 2\delta u
 \tag{Origen}
$$
salvo probabilidad $\le C e^{-d u^{1/3}}$. En particular no hace falta (CU) para obtener, con algún $d_0>0$ localmente uniforme, la cota simultánea para caminos de pérdida total $\le T^{3/8}$ en $[-T,0]$ hacia cero
$$
       \sup_{0\le u\le T}|i(-u)+cu|
               \le CT e^{-d_0\sqrt{\log T}}
 \tag{Banda}
$$
salvo probabilidad $\le C e^{-d T^{1/4}}$.

Para (Origen), traslademos el destino a cero. Por el cono basta $m\le3u$ salvo fallo exponencial. Para descartar desplazamientos $m>(c+2\delta)u$ sea $m_0=\lfloor(c+\delta)u\rfloor$ y $z=R(c+\delta)$. Aplicamos (Encaje) al incremento entre $-m$ y $-m_0$ a la altura del corte $-u$ con horizonte $40u/\delta$. Por (Afín) en las dos puntas de esa recta, (Local) y una unión sobre $m$,
$$
 h_{-m}(-u)-h_{-m_0}(-u)\le z(m-m_0)+u^{3/4}
$$
salvo error $\le C e^{-d u^{1/3}}$, pues los costos en el exponente antes de la unión son de orden al menos $\delta\sqrt u$ y $u^{5/12}$. Con $z'=R(c+3\delta/2)$ el premio de las marcas desde $-m$ está acotado por $uv(z')-z'm+u^{3/4}$ con el mismo tipo de excepción. Sumando y usando $v(z')-v(z)\le(c+3\delta/2)(z'-z)$, se obtiene, por encima de la entrada en $-m_0$,
$$
          uG(c+\delta)-(\delta u/2)(z'-z)+O(u^{3/4}).
$$
Por (Separar) la penalización es al menos $u^{7/8}$ al aumentar $C_2$. El candidato desde $-m_0$ gana en marcas al menos $uG(c+\delta)-O(u^{3/4})$ por (Puntual) y Lipschitz local. Para $m<(c-2\delta)u$ se toma $m_0=\lceil(c-\delta)u\rceil$, se usa la cota inferior de (Encaje) para el incremento opuesto, y los precios $z=R(c-\delta)$, $z'=R(c-3\delta/2)$. Ahora $v(z')-v(z)\le(c-3\delta/2)(z'-z)$ y se pierde al menos $(\delta u/2)(z-z')$ aparte del mismo error. El competidor se elige a la velocidad del primer precio auxiliar en cada caso.

Para (Banda) sea $\delta=\exp[-d_0\sqrt{\log T}]$ con $d_0$ suficientemente pequeño para que el umbral de (Origen) sea menor que $\sqrt T$ a $T$ grande. Se aplica en $u=T$ y en las antigüedades enteras de $[\delta T,T]$. La pérdida en el tramo final con la entrada de su corte es a lo sumo la pérdida total por (Caminos). Por monotonía de la fila se interpolan los tiempos y se cubre el tramo junto al destino, a costo $O(\delta T)$. La unión cuesta $O(T e^{-d(\delta T)^{1/3}})$, lo cual da la probabilidad anunciada.

