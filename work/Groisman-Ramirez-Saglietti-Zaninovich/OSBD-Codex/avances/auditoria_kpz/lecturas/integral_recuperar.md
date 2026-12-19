# Lectura integral de III.96–97 · Del pasado de equilibrio a la recuperación de las franjas

**Dictamen del bloque 40–43.** Verifico (Pasado-acotado), los controles de frecuencia de las cajas y (Cambio-destino), con los insumos anteriores en los alcances detallados abajo. La recuperación inversa conserva el producto de costos sin pagar por el sitio ni la fecha de separación. El argumento requiere un aumento **estricto** del déficit, y en la segunda consulta auxiliar requiere ordenar caminos desde la **nueva** fila de salida. No hallé una implicación rota en estos cuatro archivos.

La conclusión sobre el déficit corresponde a la ley estacionaria ordinaria de los relojes bilaterales y al desempate inferior. Fijado un compacto $K\Subset I$ y elegidos los exponentes locales de (Reloj), para $0<a<b<1/(2\Theta)$ y $\eta>0$ existen $\delta,\kappa>0$ de modo que, salvo probabilidad $O_K(n^{-\kappa})$ uniforme en $r\in K$,

$$
 u+n^b<0,\qquad
 \#\{j\in\mathbb Z\cap[a\log_2 n,b\log_2 n]:
 D(u+2^j)<\delta B_{2^j}(r)\}\le\eta\log_2 n .
$$

Aquí $(i,u)$ es la separación hacia $0,n$ a tiempo cero, en la convención de 34, L15–19. La uniformidad permite precios deterministas móviles. El enunciado no da un evento común a todos los precios, una potencia de fallo para cada índice, ni la misma estimación bajo una ley sesgada de contacto.

**Método.** Reconstruí el bloque antes del contraste con las segundas lecturas. Las secciones 1–6 conceden los enunciados anteriores que se citan. No usé (CU), (IB), la presión, un límite de paisaje ni las estimaciones posteriores a 43. El §7 refuta una extensión a una sola ventana de pasado finita en el propio modelo. Los §§8–9 contienen dos refinamientos candidatos, separados del dictamen y pendientes de revisión independiente.

## 1. Encaje que cubre los fallos con sucesos de relojes recientes

En las cuentas físicas escribo $j_r=v(r)$ para dejar $j$ al índice de escala, $c=v'(r)$,
$h(t,i)=h_i(t)+ri-j_rt$ y $Z_r=W+r\Delta i-j_r\Delta t$. Uso una misma ancla cuando comparo alturas en varios cortes. En un máximo sin acceso se pone $H=-\infty$. En una norma de 23 o 26 el piso se pone en $H$ antes de centrar y la falta de acceso se descuenta por separado cuando interesa un camino. Rigen 01, L5–22, 03, L18–28, 08, L3–9 y 33, L46–50. En particular en cada marca cuenta la fila posterior y las dos caras se conservan en las comparaciones de orden.

### 1.1. Comparadores remotos · 40, L3–40

Fijo corte e intervalo de filas deterministas, de longitud $L$ grande. Elijo $\alpha,\beta$ y los radios pequeños de 22, L5–45, en una ampliación compacta. Entonces
$\theta=(2+\beta)^{-1}$ y $\Theta=(2+\alpha)^{-1}$ satisfacen $0<\theta<1/3<\Theta<1/2$. Para $s=s_k=2^kb^2t_r(\sqrt L)$, $u_k=L^{-1/2}(b2^k)^{-\theta/2}$, $B'=B_s(r)$, $a_k=u_k B'$ y $A_k=w_{u_k}(r)/w_{1/B'}(r)$ se obtiene

$$
 a_k\ge d\, b^\theta (b2^k)^{\theta/2},\qquad
 A_k\ge d\,a_k^\alpha,\qquad
 s\,w_{u_k}(r)=A_k(B')^2 .
$$

Las escalas se hallan en la parte no truncada del reloj al aumentar el umbral de $L$. Entre los precios de igual signo a edades $s$ y $2s$ hay un intervalo de longitud $(1-2^{-\theta/2})u_k$. La masa de $dv'$ allí es $\ge d_0 w_{u_k}(r)$, comparando centros a distancia $\le u_k$ primero a radio $u_k$ y reduciendo después el radio por un factor fijo. También sirve la comparación con $r$.

Para cualquier $|z-r|\le u_k$, (Radios) e inclusión dan

$$
 w_{1/B'}(z)\le C a_k^{-\alpha} w_{u_k}(r).
$$

Con $B''=C_0 B'\sqrt{a_k^{-\alpha}A_k}\ge B'$ resulta $2s\,w_{1/B''}(z)\le (B'')^2$ aumentando $C_0$. Así $R_{2s}(z)\le C_0^2 a_k^{-\alpha}A_k(B')^2$. No se ha aplicado el límite $a\le B^\delta$ de 23, L15, que podría fallar al crecer $k$ con $L$ fijo. Tampoco se precisa que los radios a precios distantes en unidades $1/B'$ sean comparables.

### 1.2. Del orden a las oscilaciones · 40, L45–60

Sea $F_z(y)$ la salida sin centrar de la recta $-zi$ tras una duración $t=s$ o $2s$. Cada óptimo cobra, centrado a $z$, exactamente $F_z(y)+zy-tv(z)$, de ley $W_t(z)-tv(z)$. Por 22, L47–64, la cota de momentos de la parte negativa y (Celda) confinan toda la trayectoria a $C H R_t(z)$ de su característica con excepción $C_p H^{-p}$, $H\ge1$. Se puede observar el corte **interior** del horizonte doble. Para el equilibrio a $r$ se usa el confinamiento explícito de 22, L52. Tomo $H=\lambda a_k^\alpha$ con $\lambda$ pequeño fijo y $b$ luego grande. El error de cada posición absorbe a lo sumo un cuarto de $d_0 A_k(B')^2$. Se absorbe también $L\le(B')^2$. Los extremos del intervalo bastan por monotonía de la elección hacia cada destino. El soporte infinito se restringe al cono finito de los destinos. El orden $p$ se elige con $p\alpha\theta/2\ge q$.

Sean $z_1>z_2$ los precios comparados e $i<y$. En el éxito a edad $s$, el elegido de $z_1$ hacia $y$ está a la izquierda del de $z_2$ hacia $i$. Cruzan en el horizonte común. Intercambiar las colas deja fija la suma de ambos valores de entrada y de los cobros, dando

$$
 F_{z_1}(y)-F_{z_1}(i)\le F_{z_2}(y)-F_{z_2}(i).
$$

Esto vale también al sumar el centrado común a $r$ y para la comparación con el equilibrio. Los límites inferiores de los incrementos dados por el signo positivo suben con $k$ y los superiores del signo negativo bajan. Los fallos de comparación con el equilibrio son sumables. Borel–Cantelli encierra al equilibrio eventualmente y el encaje lo lleva hasta $k=0$ si se dan todos los órdenes entre rectas. Sólo estos últimos fallos se registran en los $E_k$. Su decisión no usa el estado de equilibrio.

En $k=0$, $|z-r|\le1/\sqrt L$ implica $t_z(\sqrt L)\asymp t_r(\sqrt L)$ por comparación al radio $1/\sqrt L$. Entonces $\sqrt L\le B_{s_0}(z)\le C b^{2\Theta}\sqrt L$. La parte positiva máxima de $F_z(y)+zy-s_0 v(z)$ en el intervalo se controla con una cantidad acotada de celdas de salida por 25, L3–9. Para la parte negativa basta el acceso desde la fila inicial más cercana a la característica hacia el centro, cubriendo todos los destinos con 23, L3–11 y 51–60. En el éxito el máximo del módulo tiene norma $p$ a lo sumo $C_p B_{s_0}(z)$, tomando cero en el fallo de acceso. El costo de volver al centrado común en la oscilación es $\le u_0 L\le\sqrt L$. Por tanto este nuevo fallo de cada recta cuesta

$$
 C e^{-d s_0}+C_p b^{-p(1-2\Theta)}.
$$

El margen $1-2\Theta>0$ permite cualquier potencia. Se agrega este fallo a $E_0$. Cada $E_k$ depende de los relojes de las últimas $2s_k$ unidades y la unión cubre el fallo verdadero salvo nulos. Las aplicaciones simultáneas a ensayos numerables admiten la unión de esos nulos.

## 2. Cajas simultáneas y ensayos laterales · 41

### 2.1. Composición en las coronas · L3–49

Sean $0<a_1<a_2$, $A_0,M,\epsilon>0$, $0<\xi<\theta/8$ fijos, $N=\log_2 n$ y $a_1N\le j\le a_2N$ entero. Para cada uno de hasta $n^{A_0}$ centros deterministas se permiten $\epsilon N$ índices excepcionales, con probabilidad global de fallo $O(n^{-M})$. Empiezo por un centro $(z,u_0)$. Para $S=2^j$ se cubre $[-4S,4S]$ alrededor del centro por las dos coronas a distancias $[2^k,2^{k+1}]$, $0\le k\le j+1$, y el intervalo central de longitud dos. Éste se agrupa con $k=0$. En cada intervalo uso 24, L3–19 y 67, para las cotas simultáneas con ambas orientaciones. Se puede tomar la envolvente medible en los relojes respectivos, por ejemplo la construida allí en piezas diádicas. Los máximos $W_k$ por grupo son independientes en $k$ para este centro por disjunción temporal salvo extremos deterministas. No se exige independencia entre centros ni entre cajas anidadas.

Si falla la condición de 41, L24–29 por causa de $k$, se tiene $1\le j+2-k<(16/\theta)\log_2(W_k/L_0)$. El número de índices fallidos se mayora por $\sum Y_k$ con
$Y_k=(3+(16/\theta)\log_2^+(W_k/L_0))\mathbf1_{\{W_k>L_0\}}$.
Para $d_1>0$ fijo, $\sup_k\mathbb E 2^{d_1Y_k}\to1$ al crecer $L_0$ por una norma de $W_k$ de orden mayor que $16d_1/\theta$. La probabilidad de exceder $\epsilon N/3$ queda acotada por
$2^{-d_1\epsilon N/3}(\sup_k\mathbb E 2^{d_1Y_k})^{a_2N+2}$.
Primero $d_1$ grande según $M,A_0,\epsilon$ y luego $L_0$ grande pagan $O(n^{-M-A_0-2})$.

Mido las posiciones transversales por $i-z-c(t-u_0)$, con $x$ la posición física de una de las puntas. Al partir el camino, $D_*$ es la suma de las oscilaciones de los trozos en unidades $R=R_S$. Vale $D_*\ge D$ y cada punta parcial tiene posición de módulo $\le |x|+R D_*$. Para las conexiones se eligen sucesivamente los trozos desde el extremo prescrito y se aplica la misma cuenta a la trayectoria resultante. Si el trozo tiene duración $s'$ en un intervalo de duración $T$, $\sigma=T/S$, $\delta=(1+s)/S$ con $s$ la duración total, su factor positivo, omitiendo $C L_0(1+|x|/R+D_*)^\xi$, es a lo sumo

$$
 \sigma^{-\theta/16}(B_T/B_S)^{1-2\xi}
      \min(1,\delta/\sigma)^{3\theta/4}
 \le C\sigma^{e}\min(1,\delta/\sigma)^{3\theta/4},
 \qquad e=\theta(1-2\xi-1/16)>3\theta/4 .
$$

El cambio de escala del peso usa $R/R_T=(B_S/B_T)^2$. Para $1<\sigma\le2$ sólo se ajustan constantes. A cada lado de $\sigma=\delta$ las sumas geométricas son $O(\delta^e)$ y $O(\delta^{3\theta/4})$, respectivamente. El descuento en unidades $R$ es al menos
$d(B_S/B_T)((1+s')/T)^{-\theta}\ge d'\delta^{-\theta}$.
Se absorbe $C L_0\delta^{\theta/2}D_*^\xi$ en la mitad del descuento y $C_{L_0}\delta^{\theta/2}$ usando $\delta\le9$. La aditividad de los cobros da $Z_r/B_S+k_*\delta^{-\theta}D\le C\delta^{\theta/2}(1+|x|/R)^\xi$ para todo tramo, con $D$ su oscilación en unidades $R$. Para cada extremo prescrito hay un enlace con la misma desigualdad usando $-Z_r$, en ambos sentidos. De hecho se conserva aquí $3\theta/4$ en el término positivo, pues la misma absorción se hace con esa potencia.

### 2.2. Oscilación en el corte y su propagación · L51–77

En $t_0=u_0-4S$ se ancla en una fila del eje más próxima. Para $L_m=4\cdot2^m R$ y $b=L_0 2^{m/4}$ se permite $2L_0 B_S 2^{3m/4}$ de oscilación. Redondear el intervalo hacia afuera sólo cambia constantes. Tomar el primer $m$ que contiene a la fila da $2^m\le C(1+|x|/R)$. Por inversión de la cota inferior del reloj,

$$
 \frac{2s_k}{S}\le C\,2^k L_0^2\,2^{m(1/2+1/(2\theta))}.
$$

Agrupo los certificados de 40 por $j$ y
$l=\lceil C'+k+2\log_2 L_0+(1/2+1/(2\theta))m\rceil$.
Su unión se lee a distancias temporales hacia atrás de $u_0$ entre $4\cdot2^j$ y estrictamente menos de $4\cdot2^{j+l+1}$ eligiendo $C'$ grande. Intervalos enteros $[j,j+l]$ disjuntos dan así independencia de las **uniones completas**. Hay $O((l+1)^2)$ parejas por longitud y $l+1\le C''(1+k+\log_2 L_0+m/4)$. Aumentar el orden en 40 da costo $\le C_q 2^{-q(l+1)}$ para cada unión, con $l\ge\log_2 L_0$.

De un intervalo testigo por índice fallido, elijo sucesivamente uno máximo y descarto los que lo tocan. El elegido y sus descartes cubren a lo sumo $3(l+1)$ enteros. Para más de $\epsilon N/3$ fallos, la subfamilia disjunta suma cardinal mayor que $\epsilon N/9$. Multiplico los costos para familias prefijadas, pago $2^{-d_2\epsilon N/9}$ y sólo después libero la disjunción al sumar. El costo total es a lo sumo

$$
 2^{-d_2\epsilon N/9}
 \left(1+\sum_{l\ge\log_2 L_0} C_q 2^{-(q-d_2)(l+1)}\right)^{1+a_2N}.
$$

Se fija $d_2$ con $d_2\epsilon/9>M+A_0+3$, después $q>d_2+1$ y al final $L_0$ suficiente para ambas cuentas. La selección de los testigos se usa sólo para la inclusión de eventos.

Al propagar hacia una fila de posición $x$, el peso inicial se domina por $C(1+|x|/R)^{3/4}+CD^{3/4}$. El descuento de (Fondo-caja) absorbe $CD^{3/4}$ tanto para la cota superior sobre todo camino como para la inferior mediante la cota de $-Z_r$ en un enlace hacia esa fila. Esto da (Entorno) con la misma ancla en la caja completa.

### 2.3. Condicionamiento y localización · L79–110

Reservo el último tercio de $\epsilon N$ a un número fijo de grupos. Para ventanas de un lado a distancias $[dS,DS]$, separo clases módulo $l_0$ con $2^{l_0}>D/d$. En cada familia prefijada de una clase elimino por la torre la última ventana en tiempo físico si conozco los eventos hasta el fin y controlo su probabilidad dada la historia hasta el comienzo. En la orientación de futuro elimino la primera con las condiciones inversas. El resto es medible en la sigma álgebra condicionante, lo que da $p^m$ para $m$ fallos prefijados. La unión en clases y subconjuntos cuesta $\le l_0 2^{1+a_2N}p^{\epsilon' N/l_0}$. Se ajusta $p$ para cada grupo a $d,D$ fijos. Los presupuestos se suman sin condicionar en el éxito de otros grupos. Al final se unen los costos en los $\le n^{A_0}$ centros.

El déficit $h(t,k)-h(s,i)-Z_r$ es aditivo y no negativo por 01, L17–22. Si es $\le A B_S$ con una punta en compacto, (Fondo-caja) y (Entorno) dan $D\le C_A+C'(1+D)^{3/4}$. Así el camino está en compacto mayor y cada trozo tiene déficit $\le A B_S$, luego premio $\ge-C_A' B_S$. Reaplicar (Fondo-caja) da (Camino-caja). Este orden de estimación evita presuponer la localización de las dos puntas.

En una ventana a un lado del centro se elige un corte anterior del mismo lado y a distancia comparable, ampliando la caja por factor fijo de ser necesario. Todos los elegidos hacia la ventana tienen entrada en un compacto común por el argumento anterior. Restringir allí el máximo retiene sus valores y los elegidos. El módulo del máximo en la salida se domina por el de los premios con el mismo conjunto de entradas, cuyo acceso y módulo se ensayan por 26, L12–27. Para los ensayos de 36 se reancla en el corte temprano o se toman listas de premios posteriores en el tardío. Los datos así definidos son conjuntamente independientes de la losa en cada sentido. La coincidencia del truncamiento con el problema verdadero se usa después. Desplazar $j$ en una constante entera y aplicar (Reloj) incluye simultáneamente ampliaciones compactas de la caja. La unión realmente ensayada de pruebas laterales aún debe tener el costo condicional pedido.

## 3. Preparación para el cambio de destino · 42

### 3.1. Orden y volumen · L3–45

Escribo $F=h(0,0)$, $P_t,Q_t$ para los máximos centrados desde $t$ hacia $0,n$ respectivamente a tiempo cero, $X,Y$ para los elegidos de equilibrio y
$D(t)=F-h(t,Y_t)-P_t(Y_t)$. Para $s<t$ seguir $Y$ da
$P_s(Y_s)\ge h(t,Y_t)-h(s,Y_s)+P_t(Y_t)$. Por tanto $D$ es no decreciente, con $D(0)=\infty$. El sufijo de un inferior entre sus puntas es inferior por sustitución. Ordenar los óptimos por sus orígenes hacia cero y luego por sus destinos desde $Y_s$ da $X\le W(s)\le Y$ donde $W(s)$ es el inferior a cero desde $Y_s$ si $D(s)<\infty$. En $t$, $W(s)_t\le Y_t$ y la primera comparación da $W(s)\le W(t)$ en el tramo común si los dos existen.

Si un óptimo a cero desde $Y_s$ se encuentra con $Y$ desde $t$ en adelante, se puede sustituir el prefijo desde $s$ hasta el encuentro por $Y$. Es óptimo entre sus puntas, y la sustitución daría $D(t)\le D(s)$. El aumento estricto impide el encuentro tanto en la cara posterior de $t$ como en ambas caras de las marcas posteriores. La cara anterior de $t$ no entra en la conclusión.

Pongo $S_j=2^j$, $B_j=B_{S_j}(r)$, $R_j=B_j^2$ cuando $j$ es el índice, y $T_n=t_r(\sqrt n)$ para $n$ grande. Entonces $d n^{1/(2\Theta)}\le T_n\le Cn^{1/(2\theta)}$. Recalculo (Volumen) en la ley ordinaria a partir de 33, L66–79 y 22, L47–52, como en la parte ordinaria de 34, L62–64.

| Fallo | Necesidad | Costo |
|---|---|---|
| $\lvert u\rvert>n^\epsilon T_n$ | Dos orígenes distintos a esa edad, cuyo radio es $\ge d n^{1+2\theta\epsilon}$ | $C n^{-2\theta\epsilon}$ |
| $\lvert u\rvert<n^{-\epsilon/2}T_n$ | Un origen común a esta edad y por ello un desvío $\ge n/2$, con radio $\le C n^{1-\theta\epsilon}$ | $C_p n^{-p\theta\epsilon}$ |
| $\lvert i-cu\rvert>n^{1+\epsilon}$ dentro del rango temporal | Desvío de $X$ hasta la edad $2n^\epsilon T_n$, con radio $\le C n^{1+2\Theta\epsilon}$ | $C_p n^{-p(1-2\Theta)\epsilon}$ |

Se toma el orden $p$ grande. No se usa el enunciado de (Zona) bajo $\nu_n$. Para
$J_*=\lfloor\log_2 T_n-\epsilon N\rfloor$ y $\epsilon$ como en 43, L84–87, se tiene $J_*> bN$ y $4S_j/|u|\le4n^{-\epsilon/2}$ en el rango de preparación $aN\le j\le J_*$. En particular $u+n^b<0$.

Con $u_0=\lfloor u\rfloor$ bastan $O((1+n^\epsilon T_n)(1+n^{1+\epsilon}))$ centros enteros si se amplía la ventana lateral en dos filas. Para las pruebas con destino a tiempo cero basta retener centros y escalas con $u_0+4S_j<0$. Primero impongo los ensayos a todos esos centros deterministas. Admito $\epsilon N$ excepciones por centro a costo global $O(n^{-2})$ por 41. En las pruebas laterales uso $[0.2,0.9]$ del lado positivo, con tres clases suficientes pues $2^3>0.9/0.2$. Los sucesos sobre $(i,u)$ y $D_j$ se intersectan al final.

### 3.2. Precios, compactos y listas · L48–64

En un índice regular con $D_j=D(u+S_j)\le B=B_{S_j}$, denoto $u_0+sS_j$ por $t_{(s)}$ en §§3–5 para el ensayo en cuestión. A la separación las filas son $i,i+1$ en la cara posterior, a distancia transversal acotada del centro. Desde allí $X,Y$ tienen déficit cero. Seguir $Y$ hasta $t\in[u,t_{(0.7)}]$ y luego $W(t)$ tiene déficit total $D(t)\le B$ hasta el destino cero. Aplicar (Camino-caja) al tramo hasta $t_{(0.9)}$ da para todos estos caminos un compacto, el módulo y un piso de premio efectivo en cada subtramo. La porción restante hasta el destino sólo se usa por no negatividad de su déficit.

En $t\in[t_{(0.4)},t_{(0.65)}]$ y $|z-Y_t|\le R=R_{S_j}$ cambio el comienzo del tramo entre $t$ y $t_{(0.9)}$, reteniendo como salida $W(t)_{t_{(0.9)}}$ o $Y_{t_{(0.9)}}$. Por 26, L12–27, se puede exigir acceso y módulo absoluto $\le C_1B$ del valor de todos esos puentes a la vez con costo tan pequeño como se prefije. La distancia temporal es al menos $0.25S_j$. El cambio de premio cuesta $\le 2C_1B$ y el de altura inicial $\le C_2B$ por (Entorno). De aquí

$$
 h(t,z)+P_t(z)\ge F-(1+2C_1+C_2)B,\qquad
 h(t,z)+Q_t(z)\ge h(0,n)-(2C_1+C_2)B.
$$

La segunda desigualdad se conserva, con sus valores correspondientes, para todo destino posterior cuyo elegido original coincida con $Y$ hasta $t_{(0.9)}$. Se conserva su continuación real desde allí. Esta extensión es determinista en el mismo éxito de puentes.

Cada óptimo a los dos destinos desde dichos $z$ tiene por tanto déficit $\le C B$, así que hasta $t_{(0.9)}$ queda en un compacto mayor. Las elecciones de equilibrio hacia $z$ tienen déficit cero y se localizan hacia atrás en $t_{(0.2)}$. Se amplían las ventanas deterministas para retener todas estas posiciones y los dos extremos de $Y$ en la losa. Truncar las listas futuras en $t_{(0.9)}$ y la entrada en $t_{(0.2)}$ deja los ganadores usados. Si se traslada el eje a un centro a distancia $\le R/2$ de $Y$ en las puntas, la variación del eje en unidades $R$ queda acotada. Por (Entorno) resulta (Dos-cortes) de 38, L81–85, con la misma ancla y constante ampliada. Se fija ahora $C$ que incluye los pisos y el costo de (Precios-rama).

### 3.3. Orden de las tolerancias · L67–98

1. Para $W=X$ o $W=W(t)$ con comienzo y aumento estricto antes de $t_{(0.2)}$, se tiene $W<Y$ en toda la losa y un piso efectivo sobre $[t_{(0.47)},t_{(0.54)}]$. El elegido desde el dato truncado hacia la posición de $Y$ en $t_{(0.9)}$ es el correspondiente segmento de $Y$. Por 36, L17–24, dado el pasado hasta $t_{(0.2)}$, se excluye la proximidad a todo rival de este tipo tomando $d>0$ pequeño. El resultado vale simultáneamente para las posibles salidas. Las unidades de la losa de largo $0.7S_j$ son comparables a $B,R$.
2. Con el módulo de los dos caminos, elijo $\omega$ pequeño para que, a partir de un instante de separación de al menos $dR$, la ventana $[t_-,t_+]$ que empieza en el múltiplo anterior de $\omega S_j$ y dura $\zeta S_j$, $0<\zeta<\omega$, esté dentro de $[t_{(0.4)},t_{(0.65)}]$ y la separación sea $>dR/2$ en toda ella. Se incluyen caras de marcas, admitiendo la pérdida de una fila en el instante testigo si hiciera falta. Hay a lo sumo $2+0.25/\omega$ comienzos por centro e índice. La malla es absoluta.
3. Uso 36, L3–15, con las listas siguientes. La entrada directa es la altura centrada truncada y reanclada en $t_{(0.2)}$, independiente de los relojes posteriores por 34, L17 y 10, L61–76. Las listas inversas son los premios futuros truncados desde $t_{(0.9)}$, conjuntamente independientes de la losa. Una lista vacía se reemplaza por una fija para el ensayo y la conclusión sólo se usa con acceso real.

| Lectura | $f,g$ | Salida de referencia | Corte $\beta$ | Corte $\beta'$ |
|---|---|---|---|---|
| Directa | Entrada repetida | $Y_{t_{(0.9)}}$ | $t_-$ | $t_{(0.3)}$ |
| Inversa | $Q_{t_{(0.9)}},P_{t_{(0.9)}}$ | $Y_{t_{(0.2)}}$ | $t_+$ | $t_{(0.8)}$ |
| Inversa | $Q_{t_{(0.9)}},Q_{t_{(0.9)}}$ | $Y_{t_{(0.2)}}$ | $t_+$ | $t_{(0.8)}$ |

En las tres filas $\beta'=0.1/0.7$ y $\beta\in[0.2/0.7,0.5/0.7]$ medidos desde la entrada correspondiente. En la lectura inversa, el segmento de $Y$ desde $Y_{t_{(0.2)}}$ hacia $n$ es el inferior por sustitución. La referencia $p_z(f)$ en cada fila es por tanto la de $Y$. El ensayo es para todas las salidas $z$ del compacto, de modo que la referencia aleatoria se consulta después. Elijo $r_0$ con $20r_0<\min(1,d/4)$ suficientemente pequeño para las consultas a radio $20r_0R$, con fracciones en ese compacto. La igualdad en $t_{(0.3)}$ da todo el prefijo por consistencia. La igualdad en $t_{(0.8)}$ da todo el sufijo hacia cero con $W(t_+)$ o hacia $n$ con $Y$, una vez restituida la elección original. La uniformidad en $\beta$ permite elegir luego $\zeta$ y hacer el ensayo para esa duración determinista. No se toma una unión sobre un continuo de duraciones.

4. La malla transversal absoluta de paso $r_0R/20$ incurre en error $\le r_0R/40$. Al reducir $\zeta$, (Camino-caja) mantiene a $Y$ en el tercio central, y al rival y todos los caminos a su izquierda fuera de la franja, en ambas caras. La ventana de radio $10r_0R$ en cada punta entra en el radio ya estable. Hay una cantidad acotada de franjas candidatas por centro e índice, independiente de $\zeta$ a esta altura. En todas ellas impongo 3 y 4 de 38, L60–76, en el ambiente original y el éxito exterior que permite los cinco requisitos con probabilidad condicional $\ge p>0$. Los fallos de estas pruebas originales y exteriores se pueden reducir antes de fijar $\zeta$. El $p$ del relleno puede ser muy pequeño. Queda fijo y es independiente de $n,j$.
5. Fijados esos parámetros, 35, L5–26 y 58–84, permite $m_w=\lfloor c_*2^{w/\Theta}\rfloor$ y $s_w=\zeta S_j/m_w$. La condición $2^{-w}B\ge1$ da $m_w\le c_* C^{1/\Theta} S_j$ y al reducir $c_*$ se garantiza $s_w\ge s_0$ y $B_{s_w}/B\ge d(\zeta/m_w)^\Theta>2^{-w}$. Además $m_w B_{s_w}/B\ge d\zeta^\Theta m_w^{1-\Theta}$. Aumentar $w_0$ absorbe el piso $-CB$ y asegura que las cajas de (Casi-empate) entren en la franja. El número de celdas iniciales es $O_{\zeta,r_0}(1+m_w^{2\Theta})$. La suma de $C'(1+m_w^{2\Theta})e^{-d'm_w}$ sobre todos los $w\ge w_0$ se hace pequeña con $w_0$ y paga el fallo de los pasos moderados de todos los testigos. Se ensayan los premios efectivos. No se condiciona en la ocurrencia del casi empate.

El presupuesto para cada grupo y su orientación se eligen al principio. Se puede aumentar $n$ al final porque $S_j\ge n^a$ y cada umbral, incluidos los de los límites sucesivos de (Estabilidad), es uniforme en las consultas efectivas.

## 4. Precio de la lista fija · 43, L1–30

Fijo índices, pesos $w_j$, retrasos $l_j$ y franjas deterministas $K_j$ con (Espaciado). Se usa una ancla común anterior al rango, por ejemplo a tiempo $-\lceil n^\epsilon T_n\rceil-3$. El dato se lee en el pasado de los relojes y es exterior a todas las franjas. En el evento $E$ de 43, L10–18,
$1+D_j\le2^{-w_j} B_j$ y $D(\tau_j)>D_j$ con $\tau_j=\min(0,u+2^{j+l_j})$. Para seleccionados consecutivos $j<j'$,

$$
 t_+(j)<u+S_j<\tau_j\le u_0+1+S_{j'}/16<u_0+0.2S_{j'} .
$$

En el último ensayo vale también $u+S_j<\tau_j$ aunque $\tau_j=0$. El rival de $j'$ puede ser $W(t_+(j))$. Las continuaciones anteriores quedan a su izquierda en sentido amplio por §3.1. Así $X$ evita todas las franjas y cada $W(t_+(j))$ evita todas las posteriores.

Escribo $\xi_j$ para los relojes en $K_j$, $\mathcal O$ para los de su exterior conjunto y $\mathcal F_{j^-}=\sigma(\mathcal O,\xi_i:i<j)$, $\mathcal F_j=\mathcal F_{j^-}\vee\sigma(\xi_j)$. El evento exterior es $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Vale $E\subset\widehat E$ salvo nulos. En el problema hacia cero se prohíben todas las franjas posteriores. $F_0$ exige además evitar la actual y $F_1$ exige permanecer dentro de la actual en toda su losa. Las prohibiciones en ambas caras vuelven $F_0$ medible en $\mathcal F_{j^-}$ y $F_1$ en $\mathcal F_j$. Ningún salto ni cobro de una trayectoria permitida necesita un reloj prohibido.

En $E$, $F_0=F$ por $X$, $F_1\le F_0$ y seguir $Y$ hasta $t_+(j)$ para continuar por $W(t_+(j))$ da un candidato admisible de valor $F-D(t_+(j))>F_0-B_{s_{w_j}}$. No se deduce que alcance $F_1$. En 43, L28, la expresión «testigo del segundo máximo» sólo necesita significar candidato al máximo. La prueba reducida $G_j$ de L30 exige $F_0$ finito, $F_1\le F_0$ y existencia de algún candidato con esa desigualdad estricta, tercio central y al menos $m_{w_j}/2$ pasos efectivos moderados. Se olvida el origen de la elección. Por ello $G_j\in\mathcal F_j$.

Condicionando fuera de $K_j$, toda conexión interior entre las mismas puntas está permitida en $F_1$. El umbral $F_0$ está determinado, y cuando no es finito $G_j$ falla. Por (Casi-empate) y la torre,

$$
 \mathbb P(G_j\mid\mathcal F_{j^-})
 \le C m_{w_j}^{-(1/2-\Theta)}
 \le C_* 2^{-\gamma w_j},\qquad
 \gamma=\frac{1/2-\Theta}{\Theta}>0 .
$$

En $\mathbb E[\mathbf1_{\widehat E}\prod_j\mathbf1_{G_j}]$ se integra del último al primero. En cada paso los factores restantes son medibles en $\mathcal F_{j^-}$. Resulta (Precio-lista). El producto fallaría como argumento si se retuviera el propio $Y$ en vez de la existencia de un candidato, porque su elección puede leer las franjas siguientes.

## 5. Recuperación sin el ambiente de partida · 43, L33–79

### 5.1. Dos sorteos y costo de las perturbaciones

Para la lista fija, hago dos sorteos independientes de todos sus interiores dado el mismo $\mathcal O$. Si en el primero ocurre $E$, los requisitos exteriores de relleno se cumplen para cada $K_j$. Cada prueba de 38, L60–76, usa sólo los relojes de su propia losa y el umbral $J$ de 38, L47–57, puede elegirse por la ley antes del sorteo. Por disjunción temporal, en el segundo sorteo la probabilidad de los cinco éxitos en todas las franjas es $\ge p^k$ para $k$ seleccionados. No se impone $E$ ni la regularidad global en el segundo sorteo.

En las unidades físicas, el cambio en el perfil de entrada de $j$ tiene norma supremo a lo sumo

$$
 (M+14C)\sum_{i<j\ \mathrm{seleccionado}}B_i
 \le B_j (M+14C)C'\frac{2^{-\theta H}}{1-2^{-\theta H}} .
$$

En efecto, en cada losa se intercala la evolución modificada con la entrada original. El cambio de entrada se paga por contracción del máximo y el de relojes con esa entrada por 38, L99–104. Entre losas sólo hay contracción. Las estimaciones son para todas las filas, con conos finitos para cada una. Elijo $H\ge6$ entero de modo que el coeficiente sea $\le1$. En el problema de destino cero que se usará ahora sólo hay restricciones **posteriores** a la losa actual, por lo que el cálculo para la entrada completa es aplicable.

### 5.2. Qué conoce el procedimiento en la realización de llegada

Se recorre la lista de mayor a menor índice. Una vez propuestas las franjas posteriores, se calculan desde el ancla dos inferiores sin imponer ninguna condición sobre la franja por localizar.

| Problema | Destino | Restricción |
|---|---|---|
| Primero | Cero a tiempo cero | Evitar todas las franjas posteriores propuestas |
| Segundo en el mayor índice | $n$ a tiempo cero | Ninguna |
| Segundo si sigue $j'$ | En $t_-(j')$, a $2r_0 R_{j'}$ a la derecha del centro transversal de $K_{j'}$, redondeando la fila hacia arriba | Ninguna |

Se descarta toda rama sin acceso o con fechas incompatibles. Para probar inclusión de la lista verdadera supongo correctas las propuestas posteriores a $j$. Distingo tres comparaciones.

**Valores originales.** El primer ganador original sigue siendo $X$ porque evita las prohibiciones y es el inferior irrestricto. En la salida actual, desde todo $y$ a distancia $\le10r_0 R_j$ del centro, el inferior original hacia cero coincide a partir de $t_{(0.8)}$ con $W(t_+(j))$ por §3.3. Por tanto evita las prohibiciones posteriores y se conserva, incluso en un empate. Para el segundo problema con destino auxiliar, la fila elegida en $t_-(j')$ supera estrictamente a $Y$ allí y dista a lo sumo $(2+1/3)r_0R_{j'}+1\le20r_0 R_{j'}$ para $n$ grande. La estabilidad de **prefijos en el ensayo siguiente** muestra que el ganador original hacia ese destino coincide con $Y$ hasta $t_{(0.3)}$ de $j'$, más allá de $t_{(0.9)}$ de $j$. Hacia $n$ sirve directamente $Y$.

De este modo, para cada problema, si $P^{\rm fut}$ es la lista futura desde $t_+(j)$ con sus restricciones y $F^{\rm orig}$ su máximo original, para cada $y$ del núcleo de salida

$$
 h(t_+(j),y)+P^{\rm fut}(y)\ge F^{\rm orig}-C B_j .
$$

Para el primero se usa que las prohibiciones preservan la continuación desde $y$. Para el segundo auxiliar se aplica la extensión de (Precios-rama) de §3.2. La desigualdad es (Salida-cercana) tras dividir por $B_j$.

**Listas futuras modificadas.** Los precios desde la salida actual son idénticos entre los dos ambientes para **todas** las filas. En el primer problema se excluyen las zonas modificadas posteriores. En el segundo, la consulta acaba antes de ellas o al inicio de la siguiente. Los tiempos de malla deterministas son casi seguramente libres de marcas, simultáneamente en la malla numerable. Con (Dos-cortes), (Salida-cercana), el presupuesto de entrada y 38, L79–97, los dos nuevos ganadores tienen puntas en radio $10r_0R_j$ y premio efectivo de losa $\ge J B_j$ cada uno. El requisito 2 del relleno fuerza un cobro común durante la losa, quizá fuera del núcleo. En tiempo físico comparten entonces la posición posterior.

**Separación posterior al aumento.** Desde la salida del primer nuevo ganador la continuación inferior original hacia cero ya evitaba las prohibiciones y está disponible con los mismos valores. Por consistencia el primer elegido nuevo sigue a $W(t_+(j))$ a partir de $t_{(0.8)}$. Como $D(t_+(j))\le D_j<D(\tau_j)$, a partir de $\tau_j$ queda estrictamente a la izquierda de $Y$.

Si el segundo destino es $n$, la estabilidad da $Y$ a partir de $t_{(0.8)}$. Si es auxiliar, parto de la **fila de salida del segundo ganador nuevo**. Desde esa fila en el ambiente original tomo el inferior hacia $n$, coincidente con $Y$ desde $t_{(0.8)}$, y lo corto en $t_-(j')$. Es el inferior entre sus propias puntas y termina a la izquierda del destino auxiliar. Por orden desde el origen común, el inferior hacia la fila auxiliar queda a su derecha en sentido amplio. En ese tramo no hubo modificaciones y es precisamente la continuación del segundo elegido nuevo. La estabilidad hacia $n$ no afirma por sí sola que el sufijo hacia la fila auxiliar sea $Y$.

Por el espaciado, $\tau_j$ es posterior a $t_{(0.8)}$ de $j$ y anterior a la fila auxiliar cuando existe. Desde $\tau_j$ hasta el segundo destino, inclusive, los nuevos elegidos están separados. En el último índice se admite $\tau_j=0$, donde los destinos difieren.

### 5.3. Enumeración y desintegración

En cada rama, $s'$ es el supremo observable de los tiempos de coincidencia de los dos elegidos hasta el segundo destino. Se admite el límite desde la izquierda. La rama verdadera tiene, por el cobro y la separación,

$$
 t_-(j)\le s'\le\tau_j,\qquad
 0\le s'-t_-(j)\le 2^{l_j}S_j ,
$$

pues $t_-(j)>u$. Para enumerar se usa sólo la segunda desigualdad. Hay $\le2+\omega^{-1}2^{l_j}$ posibilidades de comienzo en la malla absoluta. Para cada una, la posición transversal del primer elegido nuevo allí restringe el centro a radio $10r_0R_j$, con a lo sumo $401$ opciones de paso $r_0R_j/20$. Se conservan todas las opciones compatibles y se reitera. Una rama sin encuentro se descarta. En cada realización se producen a lo sumo $\prod_j C_2 2^{l_j}$ listas completas contando incluso las ramas falsas. El procedimiento no requiere ni el centro entero de la preparación ni la realización inicial.

Para cada lista fija $L$, sean $e_L=\mathbb P(E_L\mid\mathcal O_L)$ y $q_L$ la probabilidad de que el procedimiento aplicado al segundo sorteo la incluya dado ese exterior. La independencia de los dos sorteos dado el exterior y la inclusión recién probada dan $e_L q_L\ge e_L p^k$. Así $q_L\ge p^k\mathbf1_{\{e_L>0\}}$. Integrar primero en cada exterior produce la probabilidad de inclusión bajo la misma ley ordinaria para todas las listas, ya que la lista por recuperar no es un dato del procedimiento. Sumando por Tonelli,

$$
 p^k\sum_L\mathbb P(\widehat E_L)
 \le \sum_L\mathbb P(L\ \text{enumerada})
 \le \prod_j C_2 2^{l_j}.
$$

Esto da (Recuperar). No se ha postulado una ley conjunta de todos los sorteos condicionados en exteriores diferentes.

## 6. Retrasos y suma de listas · 43, L82–111

Fijo desde el inicio
$\epsilon<\min\{(1/(2\Theta)-b)/2,\eta/4,\theta\eta\gamma/200\}$.
Los parámetros de §§2–3 y $H$ se fijan antes de $w_*\ge\max(w_0,8/\gamma)$. Pongo $\delta=2^{-w_*-2}$. Si ocurre el fallo de frecuencia en el éxito global y (Volumen), hay más de $(\eta-\epsilon)N$ regulares que satisfacen $1+D_j\le 2^{-w_*} B_j$ en el rango completo. Se absorbe la unidad por $B_j\ge d n^{a\theta}$ a $n$ suficientemente grande.

Agrupo índices consecutivos de $D_j$ constante incluyendo los irregulares. Si en un grupo hay $m\ge1$ regulares elegibles, el último de ellos tiene peso

$$
 w_j=\left\lfloor\log_2\frac{B_j}{1+D_j}\right\rfloor
 \ge\max\{w_*,w_*+\theta(m-1)-C\}\ge\theta m
$$

por distancia al primero y (Reloj), con $w_*$ grande. Tras él sólo hay irregulares en ese grupo hasta $J_*$ porque $B_j$ no decrece. Se toma $l_j$ hasta el primer aumento estricto y para el grupo que llega al final se puede usar $\lceil\log_2 T_n+\epsilon N\rceil+1$ como extremo. Entonces $\tau_j=0$ y $D(0)=\infty$. El sobrecosto de la prolongación es $\le2\epsilon N+3$. Por tanto $\sum_j(l_j-1)\le3\epsilon N+3$.

Al quitar los grupos con $l_j>\gamma w_j/4$ se pierde a lo sumo $(8/\gamma)(3\epsilon N+3)\le\theta\eta N/4$, pues en ellos $l_j\ge2$. Queda al menos $\theta\eta N/2$. Elegir la clase módulo $H$ de mayor peso en la enumeración de **grupos restantes** da suma $\ge\theta\eta N/(2H)$. Entre dos elegidos hay $H-1$ grupos intermedios como mínimo. Así $j'-j\ge H$ y $j'-(j+l_j)\ge H-1\ge4$. La existencia de las franjas en orden creciente se deduce de §3.3.

Para índices, pesos y retrasos fijos, §§4–5 dan costo unido sobre franjas $\le\prod_j C_3 2^{l_j-\gamma w_j}\le\prod_j C_3 2^{-3\gamma w_j/4}$. Retiro $\gamma w_j/4$ por peso y libero las demás restricciones salvo $w_j\ge w_*$ y la cota $Cw_j$ de retrasos. La suma con las omisiones incluidas es a lo sumo

$$
 2^{-\gamma\theta\eta N/(8H)}
 \left(1+\sum_{w\ge w_*} C_4 w\,2^{-\gamma w/2}\right)^{C_5N}.
$$

Al aumentar $w_*$ el segundo factor se acota por $2^{\gamma\theta\eta N/(16H)}$. Con (Volumen) y la preparación sirve
$\kappa=\min\{2,2\theta\epsilon,\gamma\theta\eta/(16H)\}$.
Las constantes son locales en $r$ y todos los umbrales de $n$ se imponen al final. Queda probado el enunciado del bloque.

## 7. Prueba adversarial de 40 · Imposibilidad de certificar una buena oscilación con una ventana finita

La unión numerable de 40 es esencial en un sentido preciso. Para todo intervalo que contenga dos filas consecutivas $i,i+1$, tiempo determinista $t_*$, $T<\infty$ y $x<\infty$, sea $\mathcal G_T$ la información de **todas** las filas en $[t_*-T,t_*]$. En el equilibrio ordinario,

$$
 \mathbb P\{\operatorname{osc}_I h(t_*,\cdot)>x\mid\mathcal G_T\}>0
 \qquad\text{casi seguramente}.
$$

En efecto se ancla en $a=t_*-T-1$ y se revela el pasado hasta $a$ y luego todos los relojes hasta $t_*$ salvo los de la fila $i+1$ en $(a,a+1)$. Esta información contiene $\mathcal G_T$ salvo nulos. La altura física $h_i(t_*)$ queda determinada y finita por dependencia unilateral, y también se conoce $h_{i+1}(a)$. Si $U$ cuenta las marcas ocultas, se tiene

$$
 h(t_*,i+1)-h(t_*,i)
 \ge h_{i+1}(a)+U-h_i(t_*)+r .
$$

El conteo $U$ sigue siendo Poisson de media uno y su cola supera con probabilidad positiva todo umbral finito dado lo revelado. La torre da la afirmación. Vale incluso para umbrales finitos medibles en $\mathcal G_T$.

Por consiguiente todo evento de $\mathcal G_T$ que cubra casi seguramente el fallo tiene probabilidad uno. Una unión **finita** de certificados con plazos deterministas tampoco puede tener costo conjunto pequeño. Ni siquiera una regla de lectura hacia atrás con plazo de parada finito puede certificar el éxito con probabilidad positiva si sus decisiones al parar son medibles en lo leído. Basta restringir la decisión de éxito a cada plazo entero y unir. Esta refutación no afecta a 40. Allí la ausencia de todo fallo usa la familia infinita, y ante los fallos de oscilación en 41 sólo se extraen testigos finitos de la cobertura.

## 8. Variante candidata de 40 · Certificados con costo exponencial

Esta variante usa adicionalmente 07, L7–20 y 27, L25–50 y 77–91. Es independiente de la prueba del §1. Tomo $I$ de diámetro entero $L$, $x=b\sqrt L$ y $b$ suficientemente grande. Pongo

$$
 \Psi_L(x)=\min(x^2/L,x),\qquad
 a=\min(a_0,x/(16L)),\qquad
 s=\frac{A x}{a\,w_a(r)},\qquad s_k=2^k s ,
$$

con $a_0>0$ pequeño local y $A$ grande fijo. Propongo la siguiente cobertura casi segura por eventos de los relojes ordinarios en las últimas $2s_k$ unidades,

$$
 \{\operatorname{osc}_I h(t_*,\cdot)>x\}\ \subseteq\ \bigcup_{k\ge0}E_k,
 \qquad
 \mathbb P(E_k)\le C\exp\{-d\,2^{k/2}\Psi_L(x)\}.
 \tag{Cobertura exponencial}
$$

En el régimen $a=x/(16L)$ el primer plazo es $O(t_r(\sqrt L)b^{-\alpha})$ por (Radios) para $b\ge16$. En el régimen saturado es $O(x)$ por compacidad. Ambos caben en la cota de plazos original para $L,b$ grandes, pues $b^2t_r(\sqrt L)\ge x^2$.

**Dos familias interiores.** Sea $a_k=a\,2^{-k\theta/2}$. Desde las edades $s_k$ se usan rectas de precios $r\pm a_k$. En las cuentas siguientes también se permite centro $z_*=r\pm2a$ en vez de $r$, dentro de una ampliación compacta. La comparación a radio $a$ da $w_a(z_*)\asymp w_a(r)$. Por (Radios),

$$
 s_k a_k^2 w_{a_k}(z_*)
 \ge d\,s a^2w_a(r)\,2^{k(1-(2+\beta)\theta/2)}
 \ge d' A\,\Psi_L(x)\,2^{k/2}.
$$

Asimismo $s_k w_{a_k}(z_*)\ge d A(x/a) 2^{k(1-\beta\theta/2)}\ge 16d A L$. La separación de velocidades entre niveles consecutivos del mismo signo en torno a $z_*$ es $\ge d_0 w_{a_k}(z_*)$ como en §1.1. Para las rectas de edades $s_k,2s_k$ uso (Óptimo-afín) de 27 con precio central $z_*$, radio $a_k$, razón de tiempos dos y tolerancia menor que $d_0/8$. Consulto sólo los dos destinos extremos. El control de toda la trayectoria incluye el corte a edad $s_k$ para las dos duraciones. Al tomar $A$ grande el cambio de destino en $I$ cabe en el hueco de las características. El fallo de orden entre niveles tiene la cota pedida. Para $z_*=r$ incluyo esos fallos en $E_k$.

Para $p<q$ en $I$ denoto por $\Delta_k^\pm(p,q)$ la altura de salida en $q$ menos la de $p$ de cada recta interior, sumando $r(q-p)$. Por cruce, fuera de los fallos de orden, $\Delta_k^+$ sube y $\Delta_k^-$ baja con $k$. Por (Desde-recta) las dos sucesiones convergen en $L^1$ al incremento verdadero. Se aplica a cada par por traslación, con $L,b$ fijos en este paso y las pendientes convergentes. Una subsucesión común casi segura para los finitos pares basta. Así la salida verdadera está encerrada entre $\Delta_0^+$ y $\Delta_0^-$ en ausencia de fallos.

**Estimación del nivel cero.** Agrego a $E_0$ el suceso de que algún par tenga $\Delta_0^+<-x$ o $\Delta_0^->x$. Es una prueba de las dos rectas a edad $s$. Para estimar su probabilidad uso dos familias exteriores, respectivamente de precios

$$
 (r+2a)-a_k,\qquad (r-2a)+a_k ,
$$

a las mismas edades. A $k=0$ coinciden con las rectas interiores correspondientes. Los fallos de orden de las exteriores cuestan en total $\le C e^{-d\Psi_L(x)}$ por el cálculo anterior con centros $r\pm2a$. En su complemento los incrementos de la primera familia bajan hasta los del equilibrio de precio $r+2a$, y los de la segunda suben hasta los de precio $r-2a$, todos centrados a $r$. Se usa nuevamente la subsucesión de (Desde-recta). En particular $\Delta_0^+$ está acotado por abajo por el primer equilibrio y $\Delta_0^-$ por arriba por el segundo. El cambio de centrado cuesta $2aL\le x/8$. Por (Bernstein-máximo), la oscilación de cada equilibrio a su propio precio supera $7x/8$ con probabilidad $\le C e^{-d\Psi_L(x)}$, acotando la oscilación por dos veces el máximo de los incrementos anclados. Esto prueba el costo de $E_0$.

Las familias exteriores y los equilibrios sólo intervienen al estimar una probabilidad. Sus fallos no se incluyen en el evento $E_0$. Se mantiene exactamente la localidad enunciada y se evita la imposibilidad del §7.

## 9. Agudeza del exponente · Cota bilateral candidata para las sumas

En equilibrio ordinario, para $L\ge1$ entero, $x\ge\sqrt L$ y cada signo por separado, propongo

$$
 d\,e^{-C\Psi_L(x)}
 \le \mathbb P\{\pm(S_L-rL)>x\}
 \le C\,e^{-d\Psi_L(x)},\qquad S_L=h_0(0)-h_L(0).
 \tag{Dos colas}
$$

La cota superior es 27, L3–9. La inferior muestra que la probabilidad conjunta de cobertura del §8 tiene el orden correcto en el exponente, sin afirmar optimalidad de sus plazos ni de los costos individuales. Doy la cuenta porque el límite normal a escala fija, aun si se conociera, no controlaría $b$ móvil.

### 9.1. El error de reemplazar la suma por la corriente

Tomo $t=L/c$ y
$Y=h_0(t)-h_0(0)-j_rt$, $Q=h_{-L}(0)-h_0(0)-rL$.
Por traslación $Q$ tiene la ley de $S_L-rL$. Sea $X=Y-Q$. Para $m\ge0$ escribo

$$
 I_m=h_{-m}(0)-h_{-L}(0)-r(m-L),\qquad
 Z_m=H_{0,t}(-m,0)+rm-j_rt .
$$

Por 01, L17–29, $X=\max_m(I_m+Z_m)$. Sólo uso en este cálculo el máximo crudo sobre orígenes libres. Sea $0<u\le u_0$ pequeño fijo o variable, $v_0=t u w_u(r)$, $L_0'=v_0/u$, $N_0=u v_0$. Para $N_0\ge1$ propongo

$$
 \mathbb P\{|X|>3v_0\}\le C e^{-d N_0}.
 \tag{Tránsito exponencial}
$$

En efecto (Óptimo-afín), 27, L25–34, a radio $u$, tolerancia uno, duración $t$ y precios $r,r\pm u$ da simultáneamente $|W_t(z)-tv(z)|\le v_0$ salvo costo $\le C e^{-dN_0}$. En el éxito, $\max_m Z_m\ge-v_0$ y, eligiendo el signo de $m-L$,

$$
 Z_m\le 2v_0-u|m-L| .
$$

El segundo $v_0$ paga $t(v(r\pm u)-v(r)\mp uc)\le t u w_u(r)$ y $ct=L$ exactamente. El máximo libre se alcanza en $|m-L|\le3L_0'$. Por (Bernstein-máximo) para prefijos y sufijos, 27, L77–91, se puede exigir simultáneamente

$$
 \max_{|m-L|\le4L_0'} |I_m|\le v_0,\qquad
 \max_{|m-L|\le 2^{k+3}L_0'} |I_m|\le 2^k v_0
 \quad(k\ge0).
$$

Los máximos incluyen sólo $m\ge0$. Se redondean los radios hacia arriba, con $L_0'\ge1$ por $N_0\ge1$ y $u\le1$. El costo para el primer máximo es $\le C e^{-dN_0}$ y para el de índice $k$ es $\le C e^{-d 2^kN_0}$, pues $v_0^2/L_0'=u v_0$. En la parte central el máximo con dato está entre $-2v_0$ y $3v_0$. En cada anillo $2^{k+2}L_0'<|m-L|\le 2^{k+3}L_0'$ el incremento inicial queda absorbido por $u|m-L|$. La suma de costos prueba (Tránsito exponencial).

Para $\sqrt L\le x\le\delta L$, elijo $u$ por $t u w_u(r)=x/4$. Existe para $\delta$ pequeño por 22, L5–21, y la positividad uniforme del ancho a radio fijo. Al bajar $\delta$ se tiene $u\to0$ y $w_u(r)\to0$ uniformemente. Por tanto

$$
 \frac{N_0}{x^2/L}=\frac{c}{16 w_u(r)}\longrightarrow\infty
$$

uniformemente en el rango. Así para cada $A_1$ fijo se puede reducir $\delta$ hasta tener
$\mathbb P(|X|>x)\le C e^{-A_1 x^2/L}$
con el prefactor anterior, utilizando $x^2/L\ge1$. Este ahorro sobre el error de la corriente no exige un segundo orden de $v$.

### 9.2. Ambas colas de la corriente y traslado

En 03, L131–138, aplico (Poisson-cx) con $m=s=0$ en la **misma fila** y con los tests convexos Lipschitz $y\mapsto(\pm(y-j_rt)-2x)^+$. Para $P$ Poisson de media $\lambda=j_rt\asymp L$ resulta

$$
 \mathbb E(\pm Y-2x)^+\ge \mathbb E(\pm(P-\lambda)-2x)^+
 \ge d x\,e^{-C x^2/L},\qquad \sqrt L\le x\le\delta L .
$$

Para la última desigualdad, la banda $3x\le\pm(P-\lambda)\le4x$ contiene al menos $d'\sqrt L$ enteros y queda en $[\lambda/2,3\lambda/2]$ al tomar $\delta$ pequeño. Se puede forzar $L$ grande en ese rango reduciendo $\delta$. La masa en la moda $\lfloor\lambda\rfloor$ es al menos $d''/\sqrt\lambda$ por Chebyshev en radio $2\sqrt\lambda$ y maximalidad. Los cocientes sucesivos de masas desde la moda hasta la banda cuestan en el logaritmo a lo sumo $C\sum_{m\le4x+2} m/\lambda\le C'x^2/L$, para ambos sentidos. Las constantes se fijan para un primer $\delta$ pequeño y sirven al reducirlo.

Por 16, L3–9, $\|Y\|_2\le C\sqrt L$. Cauchy–Schwarz aplicado al test positivo da
$\mathbb P(\pm Y>2x)\ge d_1 e^{-C_1 x^2/L}$.
Elijo ahora $A_1$ grande en §9.1 y reduzco $\delta$ hasta que el costo de $|X|>x$ sea menor que la mitad de esa cota en todo el rango. De $Q=Y-X$ se deduce el minorante para ambas colas, sin independencia entre las variables.

Finalmente, para $x\ge\sqrt L$ y $x\ge\delta L$ tomo una entrada de equilibrio con $|Q|\le C_2 x$ de probabilidad al menos $1/2$ por 16, L3–9. Durante $2(C_2+2)x$ unidades congelo la fila $0$ y exijo al menos $(C_2+2)x$ marcas de $-L$ para el signo positivo. Para el signo negativo intercambio las dos filas. La primera condición cuesta $\exp(-2(C_2+2)x)$, la segunda tiene probabilidad separada de cero y los relojes son independientes entre sí y de la entrada. Cada marca eleva en al menos uno y la otra altura permanece fija. Por estacionariedad se obtiene el minorante $d_2 e^{-C_3 x}$ para cada signo en el corte ordinario. Como $x\le\delta^{-1}\Psi_L(x)$ para $0<\delta\le1$ en este régimen, termina la prueba candidata de (Dos colas).

## 10. Contraste posterior y precisión de referencias

Los cálculos de §§1–6 coinciden en alcance con [N127, L7–88](coronas.md) y [N130, L5–79](destino.md). Volví a comprobar los dos límites de interpretación de O60–61. El mismo vacío de Poisson situado después de todas las ventanas directas da el mismo fallo en cada una con probabilidad condicional $p$, pero el fallo conjunto tiene probabilidad $p$. Falta allí la medibilidad al final de cada ventana. En el ejemplo de N130, L17, la palabra $0,-1,1,0$ tras preparar $-1$ estrictamente más alta produce el empate final en cero que favorece a $-1$. Desde la primera marca de cero y hasta la de uno la continuación puede seguir la rama derecha sin pérdida. Por tanto un aumento débil no justificaría el último encuentro de §5.

La versión que usé de 26 es N181. Las revisiones N185 de 35 y N187 de 36 se cotejaron al volver a leer sus hipótesis. Todas las familias de cajas para un peso usado son finitas y los pisos de rival usan $A>0$, por lo que las precisiones de 35, L40 y 36, L45 no restringen el argumento. La revisión [N182, L41–45](integral_mezcla.md) también concuerda con el alcance dado a 27 en las variantes. Las pruebas nuevas de §§8–9 no están avaladas por esas lecturas previas.

**Referencias a afinar en el grafo.** En la instantánea de [DEPENDENCIAS](../DEPENDENCIAS.md) consultada, Y07 en L357 necesita incluir 34, L19 para la separación. J09 en L412 llega al orden de las posiciones en 40, L45–47. J18 en L428 cita Y10 bajo ley marcada. Para precisar la implicación alcanza citar Y06 y S19 directamente para las cuentas ordinarias del §3.1, con 34, L62–64 como cálculo. Y06 ya figura entre las dependencias transitivas. En J21, L431, la referencia a 43, L33–61 debería llegar hasta L69 para abarcar el cobro común y la separación. J22 cubre la enumeración de L69–79. Estas precisiones de referencias conservan las premisas de la demostración principal. Las rutas de [RUTAS](../RUTAS.md) no necesitan incorporar los refinamientos de §§8–9.

## 11. Versiones consultadas

Lectura del 14 de diciembre de 2026, Santiago de Chile. Fechas de modificación en America/Santiago, UTC−03. Los SHA-256 se calcularon sobre los archivos locales. Las filas con identificador N coinciden por ruta, fecha y hash con el registro de versiones. Las restantes corresponden a las instantáneas de índices usadas para el contraste. Las líneas son las de los Markdown.

| ID | Fuente | Modificación local | SHA-256 |
|---|---|---|---|
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N031 | [prueba/07_encaje.md](../prueba/07_encaje.md) | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [prueba/08_umbral.md](../prueba/08_umbral.md) | 2026-12-14 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N037 | [prueba/10_ruido.md](../prueba/10_ruido.md) | 2026-12-14 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [prueba/23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [prueba/25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N181 | [prueba/26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N079 | [prueba/27_bernstein.md](../prueba/27_bernstein.md) | 2026-12-14 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N107 | [prueba/33_ramas.md](../prueba/33_ramas.md) | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N185 | [prueba/35_franja.md](../prueba/35_franja.md) | 2026-12-14 23:41:47 | `3440e048b03e43c3b53b6c2ad1daa90753aa36f189655133bb22ca829961047d` |
| N187 | [prueba/36_estabilidad.md](../prueba/36_estabilidad.md) | 2026-12-14 23:41:47 | `ffd3e066dd1d3169f2bc90c279617d28d1ec97c1d732ccc62f90dd41b26decd6` |
| N119 | [prueba/38_relleno.md](../prueba/38_relleno.md) | 2026-12-14 21:52:10 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| N121 | [prueba/40_pasado.md](../prueba/40_pasado.md) | 2026-12-14 21:56:09 | `c514ad9164977e020ecea2a1f685bc4d6a2e3ae7edbc3d6922003e5e20583c19` |
| N122 | [prueba/41_coronas.md](../prueba/41_coronas.md) | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N126 | [prueba/42_cambio.md](../prueba/42_cambio.md) | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | [prueba/43_recuperar.md](../prueba/43_recuperar.md) | 2026-12-14 22:04:55 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N127 | [lecturas/coronas.md](../lecturas/coronas.md) | 2026-12-14 22:02:05 | `9590ef00c149b581847b2e58a1e549d7903012f352b2a252ceba15e9ed64c253` |
| N130 | [lecturas/destino.md](../lecturas/destino.md) | 2026-12-14 22:09:50 | `ff0d689924ae974e5e3fe47eee4c0b760cdf38eb5ea8b9c4bfd51e4a34cc497b` |
| N182 | [lecturas/integral_mezcla.md](../lecturas/integral_mezcla.md) | 2026-12-14 23:38:38 | `ef42ad1a45d87011f02b0263829ed37eb730307f57f74252ee5860fbd1652524` |
| — | [DEPENDENCIAS.md](../DEPENDENCIAS.md) | 2026-12-14 23:42:11 | `e9761f5f77f68c2853d025376ebc3ab1a9bccf89275e289952bcb4107c1638bf` |
| — | [OBJECIONES.md](../OBJECIONES.md) | 2026-12-14 23:42:11 | `e7ff4e45c8cd968fbc0e5325225b7b12a7a43920b6d36594643f070d6f0f59d1` |
| — | [RUTAS.md](../RUTAS.md) | 2026-12-14 23:42:11 | `27381269a930d538e5a988dddfb2dad3c948371764145c473240f73a42535ab6` |
