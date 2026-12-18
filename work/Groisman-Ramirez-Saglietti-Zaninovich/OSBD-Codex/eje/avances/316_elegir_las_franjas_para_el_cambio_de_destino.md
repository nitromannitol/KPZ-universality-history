# Elegir las franjas para el cambio de destino

**14 de diciembre de 2026. Objetivo B.** Trabajamos en el equilibrio ordinario de [307] con la altura reducida y centrada de [314]. Preparamos pruebas de casi empate y reemplazo en varias escalas sobre la rama derecha de dos elegidos. Todas las constantes son uniformes para $M,n$ suficientemente grandes, sin exigirles relación.

## 1. Pérdida y continuación

Hacia los destinos $0,n$ a tiempo cero tomamos los elegidos inferiores $X,Y$ del equilibrio. En esta nota $(i,u)$ es su separación **ordinaria**, es decir $(b,s)$ de [306] en tiempo reducido. En la cara posterior de la marca a época $u$ se tiene $X_u=i$, $Y_u=i+1$. Usamos la cara posterior al consultar una época, a menos que se especifique otra. Sean $P_t(z),Q_t(z)$ los máximos de $Z$ desde la fila $z$ a época $t$ hacia $0,n$ respectivamente, con valor $-\infty$ sin acceso. La pérdida para llegar al destino izquierdo pasando por la rama derecha es
$$
           D(t)=F-h(t,Y_t)-P_t(Y_t),\qquad
                    F=h(0,0),\qquad u\le t\le0 .                   \tag{1}
$$
Es no negativa y no decreciente, pues entre dos cortes se puede seguir $Y$ con incremento exacto de altura. Se tiene $D(0)=+\infty$. Para $D(t)<\infty$ sea $W(t)$ la continuación inferior de $Y_t$ a cero. En el dominio común,
$$
               X\le W(t)\le Y,\qquad
          W(t)\le W(t')\quad(t\le t',\ D(t')<\infty).
$$
En efecto todo tramo de un elegido inferior es a su vez inferior entre sus puntas por sustitución. Se aplica el orden de [308, §2] por orígenes al mismo destino o por destinos desde el mismo origen. Para la última desigualdad se corta $W(t)$ en $t'$ donde está a la izquierda en sentido amplio de $Y_{t'}$.

Si $D(t')>D(t)$, ningún óptimo desde $Y_t$ hacia cero toca a $Y$ a partir de $t'$. De suceder, sustituir hasta el encuentro por el tramo de $Y$ conserva el premio y daría $D(t')\le D(t)$. Esto vale desde la cara posterior en $t'$ y en ambas caras de marcas posteriores. El aumento ha de ser estricto.

El propósito es acotar la frecuencia de $D(u+S_j)$ pequeño respecto de $B_j$, con
$$
         N=\log_2 n,\quad S_j=2^j,\quad B_j=B_{S_j}(p),\quad
           R_j=B_j^2,\quad T_n=t_p(\sqrt n) .
$$
En esta cuenta el subíndice entero $j$ indica una escala diádica. Adaptamos las líneas 3–98 de `../avances/auditoria_kpz/prueba/42_cambio.md`, bef77e2c584dccfe, y la preparación de `43_recuperar.md`, 7c0974aa60379367, líneas 3–18 y 84–88, leídas el 14 de diciembre y verificadas en `lecturas/destino.md`, ff0d689924ae974e, §§1–5. Usamos [308]–[311] y [315] a las unidades del eje. En particular el margen mínimo que se utilizará es uno en esas unidades, no el tamaño de una marca.

## 2. Rango de preparación

Dados $0<a<b<1/(2\Theta)$ fijemos $\epsilon>0$ suficientemente pequeña con $\epsilon<(1/(2\Theta)-b)/2$. Salvo probabilidad $O(n^{-\kappa_0})$ para algún $\kappa_0>0$ por [308, (6)],
$$
       n^{-\epsilon/2}T_n\le |u|\le n^\epsilon T_n,\qquad
                         |i-u|\le n^{1+\epsilon}.                  \tag{2}
$$
Por [307, (1)] se tiene $d n^{1/(2\Theta)}\le T_n\le C n^{1/(2\theta)}$. El rango
$$
                  aN\le j\le J_*=\lfloor\log_2 T_n-\epsilon N\rfloor \tag{3}
$$
contiene al pedido hasta $bN$, tiene longitud $O(N)$ y en (2) queda $u+4S_j<0$. El centro $(i,u_0)$ con $u_0=\lfloor u\rfloor$ en tiempo reducido pertenece a una lista determinista de $O((1+n^\epsilon T_n)(1+n^{1+\epsilon}))$ centros enteros. Basta ensanchar las tres fronteras por dos unidades y exigir $u_0+4S_{J_*}<0$.

Para todos esos centros ejecutamos los controles de [315] y los ensayos de los apartados siguientes. Hay un evento de probabilidad $\ge1-Cn^{-2}$ en que para cada centro, salvo a lo sumo $\epsilon N$ índices, todos tienen éxito. Llamamos regulares a los índices exitosos para el centro en cuestión. El presupuesto se reparte de antemano entre [315, (1)–(2)] y una cantidad fija de grupos del mismo lado con ventana de control de fracciones $[0.2,0.9]$, según [315, §4]. Las fracciones se refieren a $u_0+sS_j$ para la fracción $s$. Detallamos los ensayos y las implicaciones que permiten en el centro de la separación. Se pagan las pruebas para centros deterministas sin condicionar ni en (2) ni en $D$.

## 3. Precios de continuación

Supongamos (2) y consideremos en el centro de la separación un índice regular con $D_j=D(u+S_j)\le B_j$. Abreviamos $S=S_j,B=B_j,R=R_j$. El desfase $0\le u-u_0<1$ queda dentro de todos los márgenes a $n$ grande. Desde la separación hasta la fracción $0.9$ los caminos $X,Y$ tienen déficit cero. Si se sigue a $Y$ hasta un tiempo $t$ entre la separación y la fracción $0.7$ y luego a $W(t)$ hasta $0.9$, el déficit es $\le B$ por aditividad y $D(t)\le D_j$. Todos esos caminos parten a distancia acotada del eje de la caja. Por [315, (2),(4)] se quedan en un compacto fijo en unidades de $R$, tienen el módulo de esa nota y premio efectivo $\ge-C' B$ en cada subtramo.

Exigimos en un primer grupo acceso y cota $C''B$ del módulo de todos los premios óptimos entre cualquier corte $t$ de fracción en $[0.4,0.65]$ y el corte $0.9$, en ese compacto ampliado por un radio. Por [288] en la losa $[0.2,0.9]$ basta $C''$ grande. Así para todo tal $t$ y $|z-Y_t|\le R$ se tiene
$$
 \begin{aligned}
          h(t,z)+P_t(z)&\ge F-C B,\\
          h(t,z)+Q_t(z)&\ge h(0,n)-C B.                            \tag{4}
 \end{aligned}
$$
Se enlaza desde $z$ en lugar de $Y_t$ a la misma fila de $W(t)$ o de $Y$ en $0.9$ y se conserva la continuación. Se pierden a lo sumo $2C''B$, la oscilación de alturas en $t$ y el déficit inicial. La segunda línea vale asimismo para cualquier destino posterior cuyo elegido de equilibrio coincida con $Y$ hasta $0.9$, con el premio y valor respectivos.

Por (4) y [315, (4)] todos los óptimos hacia $0,n$ desde esos $z$ permanecen hasta $0.9$ en un compacto mayor pues tienen déficit $\le CB$. Las listas $P,Q$ en $0.9$ pueden recortarse a ese compacto conservando los ganadores. Hacia los mismos $z$ y hacia la fila de $Y$ en $0.9$, los óptimos del equilibrio se pueden recortar en $0.2$ a una ventana compacta por el control hacia atrás. Se conservan los segmentos de $Y$ en ambas lecturas. En los dos cortes de cualquier losa contenida en $[0.4,0.65]$ con centro transversal de la franja a distancia a lo sumo $R/2$ de $Y$ en las puntas, [315, (2)] da [311, (6)] con la misma ancla pues el traslado es acotado. Aumentamos $C$ para cubrir este ajuste, (4) y el piso de premios efectivos. Se fijan todas las ventanas y constantes anteriores antes de las anchuras de las franjas.

## 4. Separación y estabilidad

Admitimos como rival a $X$ o a una continuación $W(t)$ que parte antes de la fracción $0.2$ y para la cual ha habido aumento estricto respecto de $D(t)$ antes de $0.2$. En ambos casos el rival está estrictamente a la izquierda de $Y$ en $[0.2,0.9]$. La elección inferior desde el equilibrio hacia la posición de $Y$ en $0.9$ coincide con $Y$ hasta allí. En otro grupo exigimos [310, (2)] en el sentido de excluir el evento de rival próximo, aplicándolo con la entrada truncada de equilibrio de $0.2$ y la ventana de salidas de $0.9$. La entrada se reancla en $0.2$ y se condiciona en la historia hasta esa época. Como los rivales tienen piso de premio en $[0.47,0.54]$, para $d>0$ pequeño fijo se logra que **cada** rival se separe de $Y$ en algún instante de ese intervalo a distancia $\ge dR$.

Usamos ventanas de una malla temporal absoluta,
$$
       [t_-,t_+]=[m\omega S,m\omega S+\zeta S]
              \subset u_0+S[0.4,0.65],\qquad m\in\mathbb Z .       \tag{5}
$$
Por el módulo de [315, (4)] se puede fijar $\omega>0$ suficientemente pequeño según $d$ para que, para $0<\zeta<\omega$, la ventana que empieza en el punto de malla inmediatamente anterior al instante encontrado cumpla (5) y la separación se mantenga $>dR/2$ en ella. Esto es para ese rival, con ambas caras.

Elegimos $20r_0<\min(1,d/4)$ suficientemente chico para las pruebas siguientes en todas las ventanas de (5).

- Hacia las filas a distancia $\le20r_0R$ de $Y_{t_-}$ en $t_-$, los elegidos inferiores del equilibrio coinciden con $Y$ hasta la fracción $0.3$.
- Desde las filas a distancia $\le20r_0R$ de $Y_{t_+}$ en $t_+$ los inferiores hacia cero coinciden desde $0.8$ con $W(t_+)$. Los inferiores hacia $n$ coinciden desde $0.8$ con $Y$.

Para la primera implicación se aplica [310, (1)] con dos copias de la misma entrada truncada de $0.2$ y cortes $t_-,0.3$, hacia adelante en $[0.2,0.9]$. En la segunda se usa la lectura inversa con las listas de $0.9$ recortadas $(Q,P)$ y $(Q,Q)$ y cortes $t_+,0.8$. Las dos listas se fijan conjuntamente dados los relojes desde $0.9$. La posición de referencia es la de $Y$ porque su segmento desde su fila en $0.2$ hacia $n$ es el inferior. Todas las fracciones de [310] quedan en compactos interiores y las escalas son comparables. La igualdad en el corte da el prefijo o sufijo completo en la ley sin truncar por sustitución. Un ensayo de lista vacía se declara vacuo, pues en el uso hay candidatos. Se separan los dos grupos según la orientación. Hay a lo sumo $2+0.25/\omega$ comienzos, independientemente de $\zeta$. La pequeña probabilidad de fallo por grupo se logra al elegir $r_0$ antes de $\zeta$ por la uniformidad de [310]. Sólo se prueba la duración finalmente fijada.

## 5. Malla espacial y ensayos restantes

Los centros espaciales de las franjas de radio $r_0R$ son múltiplos de $r_0R/20$ en la coordenada transversal absoluta fila menos época reducida. Por centro entero e índice se fija previamente la lista en el compacto anterior con una unidad de margen en unidades $R$. Elegimos $\zeta$ suficientemente pequeña para que en la ventana de cada rival, al tomar el centro de malla más próximo a la posición transversal de $Y$ en $t_-$, se tenga

- $Y$ permanece en el tercio central de la franja,
- el rival y todos los caminos a su izquierda la evitan.

Esto se sigue del módulo y la separación, también en ambas caras de los saltos. Los radios $10r_0R$ de entrada y salida están dentro de las ventanas de estabilidad y en (4) se puede usar toda la salida de radio $10r_0R$.

En todas las franjas prefijadas se imponen dos grupos más de pruebas, con relojes en $[0.2,0.9]$. En el primero se piden los requisitos 3 y 4 de [311, §3] en el ambiente original y el éxito exterior de allí para poder obtener los cinco requisitos con probabilidad condicional $\ge p_*>0$ renovando sólo la franja. El costo de fallo se hace arbitrariamente pequeño al reducir $\zeta$, pues la cantidad de franjas por centro e índice se acotó independientemente de $\zeta$. Quedan fijos $\zeta,p_*$ y el techo de [311] que aquí denotaremos por $H_0'$.

En el segundo, para cada entero $w\ge w_0$ con $2^{-w}B\ge1$ tomamos
$$
       m_w=\lfloor c_* 2^{w/\Theta}\rfloor,\quad
             s_w=\zeta S/m_w,\qquad B_{s_w}>2^{-w}B .             \tag{6}
$$
Aquí $B_{s_w}$ denota la unidad para duración $s_w$ en [309, (5)]. Como $m_w B_{s_w}\ge CB$ para $w_0$ grande exigimos que todo camino del tercio central con premio $\ge-C B$ en la losa cumpla (2) de [309] en al menos $m_w/2$ pasos. El costo por (1) de allí es $\le C'(1+m_w^{2\Theta})e^{-d'm_w}$ por franja y $w$, contando las celdas iniciales por [307, (1)]. Se suma en franjas y $w\ge w_0$ aumentando $w_0$ al final. El corte $2^{-w}B\ge1$ garantiza que las duraciones de los pasos en **tiempo reducido** sean suficientes a la vez para todos esos $w$.

Esto verifica las pruebas anunciadas en §2. El número de grupos y las razones de distancias de sus ventanas de control al centro se fijaron antes de disminuir los respectivos costos condicionales. La franja para cada rival se puede escoger por primera opción válida de una lista ordenada. En particular sigue disponible si el rival se determina al inspeccionar otras escalas. $\square$
