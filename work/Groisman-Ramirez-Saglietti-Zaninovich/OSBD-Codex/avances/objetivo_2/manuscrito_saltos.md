# OSBD a densidad fija · VIII. Saltos y discrepancias

El horizonte estacionario en todo un intervalo de pendientes. La masa que aporta un salto y la brecha que contiene al punto de observación en el espacio y en el tiempo.

## Resultados del octavo tomo

A tiempo fijo, en el mismo ambiente estacionario, aumenta la suma de $n$ gradientes al pasar de la pendiente $\rho$ a la pendiente $\rho+\delta$. Para $z=\delta\sqrt n$, sean $N_n$ el número de pendientes de salto de esa suma en el intervalo y $m_j$ sus masas. Hay $b,d>0$ tales que
$$
 \begin{aligned}
    \mathbb E\#\{j:0<m_j\le\theta\sqrt n\}&\le C z\theta^b
                                             &&(0<\theta\le1),\\
    \mathbb E(N_n-1)^+&\le C z^{1+d}           &&(0<z\le1).
 \end{aligned}
$$
Ambas estimaciones son uniformes hasta una sola unidad de masa. Para todas las escalas suficientemente grandes en una misma realización se acoplan los perfiles de equilibrio con el horizonte estacionario del paisaje. Un mismo cambio creciente del índice aproxima las alturas y los soportes cerrados con tolerancia espacial. A tamaño fijo se emparejan exactamente los saltos visibles en una lista de ventanas deterministas, después del cambio de índice.

Desde el sitio cero a tiempo cero, denotemos por $J^L,J^R$ las distancias a los dos sitios con discrepancia y por $\mathcal T^+,\mathcal T^-$ los tiempos al siguiente y al anterior desacuerdo de los envíos. En espacio se cuenta el cero como primer sitio de la izquierda. Si $N=2\chi(\rho)/\delta^2$, entonces
$$
       \frac1N(J^L,J^R,c\mathcal T^+,c\mathcal T^-)
                \ \Longrightarrow\ Z^2 (U,1-U,U,1-U)
$$
con $Z$ normal estándar y $U$ uniforme en $[0,1]$ independientes. Se obtienen tasas para el vector y para los momentos de las brechas bajo las correspondientes leyes de Palm.

## Modelo y dependencias

**Convenciones.** Cada fila $i\in\mathbb Z$ tiene su reloj de Poisson independiente de tasa uno que actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Se usa la ley estacionaria ordinaria a sitio fijo, con gradientes $\eta_i=h_{i-1}-h_i$ de media $\rho$. Al aumentar la pendiente en los mismos relojes aumentan los gradientes y los envíos en cada marca. Bajo (CU), o por el [tomo III](manuscrito_forma.md#capitulo-103), tomamos $c=v'(\rho)$, $\sigma^3=\chi(\rho)^2v''(\rho)/2$ y $\tau=2\sigma^2/\chi(\rho)$. Todas las constantes son locales uniformes respecto de $\rho$.

**Horizonte.** Para $i=\lfloor cTt+\tau T^{2/3}y\rfloor$ y $\rho_\xi=\rho-2\sigma\xi/(\tau T^{1/3})$ escribimos
$$
         V^T_\xi(y,t)=\frac{h_i^{\rho_\xi}(Tt)-h_0^{\rho_\xi}(0)
                           +\rho i-Ttv(\rho)}{\sigma T^{1/3}}.
$$
Usamos versiones continuas a derecha en $\xi$, que crece al bajar la pendiente física. Para $\xi<\eta$ la diferencia $V^T_\eta-V^T_\xi$ es no decreciente en $y$. Su medida es la masa espacial de discrepancias normalizada. La referencia del [tomo VII](manuscrito_campo.md#capitulo-162) es $V^{(T)}_\xi(y,t)=T^{-1/3}V_{\xi/T^{1/3}}(T^{2/3}y,Tt)$ construida con un paisaje dirigido.

**Insumos.** Se usan el [bloque corto](manuscrito_paisaje.md#capitulo-35), las [inversiones](manuscrito_paisaje.md#capitulo-41) y el [horizonte](manuscrito_paisaje.md#capitulo-33) del tomo II, la [comparación de semilla](manuscrito_aire.md#capitulo-121) del V y las [aproximaciones fuertes](manuscrito_campo.md#capitulo-161) del VII. Las revisiones de las notas están en los [dictámenes](saltos/revision.md) y la estrategia inicial en el [programa](saltos/programa.md).

## Ruta de la prueba

**1. Casi toda la masa en un salto.** Los capítulos 169–170 detectan inversiones entre las unidades que cambian de pendiente. Para estimar su costo hay que encontrar un radio donde el perfil tenga oscilación de orden difusivo. Los capítulos 171–172 eligen un cambio de índice común a todas las posiciones y tiempos observados y lo conservan al cambiar las escalas.

**2. Costos de contacto.** Los capítulos 173–175 usan cuatro puentes brownianos para estimar la coincidencia de dos contactos cerca de un máximo en el paisaje. Los capítulos 176–177 tratan un intercambio entre cuatro pruebas de la misma losa de OSBD.

**3. Separación sin contacto.** Los capítulos 178–181 miran una serie de escalas anidadas en torno a un punto. Si dos óptimos disjuntos se acercan mucho allí, se puede retirar parte de los datos exteriores en una proporción alta de esas escalas. Se obtiene así una cota para todo el interior de la losa y para precios deterministas en las puntas de una de las consultas.

**4. Saltos pequeños.** Los capítulos 182–183 permiten una pequeña pérdida de precio en el intercambio y deducen las cotas para masas pequeñas y para el exceso de saltos sobre uno. El capítulo 184 empareja los cambios visibles en una lista de ventanas y calcula la intensidad de sus perfiles.

**5. Sitios y eventos.** El capítulo 185 traslada la comparación de los soportes a tiempos continuos. Los capítulos 186–187 comparan las cuatro distancias en torno al punto ordinario, estudian la familia al cambiar las pendientes y dan tasas para la ley de la primera discrepancia y la de los retornos.

## Índice de la demostración

### I. Un cambio común de pendiente

- [169 · La oscilación de una entrada ordinaria en muchas escalas](#capitulo-169)
- [170 · Un salto recoge casi toda la masa visible en un intervalo corto](#capitulo-170)
- [171 · Aproximar el proceso de pendientes por una lista de campos](#capitulo-171)
- [172 · Un cambio de índice cuantitativo para el horizonte completo](#capitulo-172)

### II. Dos contactos y cuatro consultas

- [173 · El orden de dos parejas después de dos contactos](#capitulo-173)
- [174 · Dos paradas y una partición común](#capitulo-174)
- [175 · Dos diferencias en una celda que contiene un máximo aproximado](#capitulo-175)
- [176 · Cuatro consultas en los mismos cortes](#capitulo-176)
- [177 · Un intercambio que detecta dos diferencias estrictas](#capitulo-177)

### III. Separación interior de los óptimos

- [178 · Una prueba de costo fijo en dos franjas de OSBD](#capitulo-178)
- [179 · Posiciones y premios en escalas alrededor de un punto](#capitulo-179)
- [180 · El precio del centro en la mayoría de los anillos](#capitulo-180)
- [181 · Separación de dos óptimos que no se tocan](#capitulo-181)

### IV. La masa en el salto

- [182 · Del acercamiento al intercambio con pérdida pequeña](#capitulo-182)
- [183 · Saltos pequeños y separación de cambios de pendiente hasta una unidad](#capitulo-183)
- [184 · Coincidencia exacta de saltos en listas de ventanas](#capitulo-184)

### V. Soportes y brechas

- [185 · Todos los soportes en espacio y tiempo](#capitulo-185)
- [186 · La brecha espacial y la brecha temporal en una misma muestra](#capitulo-186)
- [187 · Tasa en la primera discrepancia y los momentos de Palm](#capitulo-187)

---

<a id="capitulo-169"></a>

## 169 · La oscilación de una entrada ordinaria en muchas escalas

[Nota original](saltos/varias.md) · [Índice](#índice-de-la-demostración)

Queremos que varios perfiles ordenados tengan simultáneamente una escala buena para comparar precios. Una cota en cada escala por separado deja abierta la posibilidad de que las excepciones de todas las escalas sean las mismas. Usaremos las franjas temporales disjuntas detrás del punto de observación. En la prueba se controla el costo de todas las escalas malas juntas, en el equilibrio de un solo parámetro.

### 1. Enunciado

Con (CU) a pendiente $\rho$ en un compacto interior, $c=v'(\rho)$, fijamos en un sitio y tiempo ordinarios
$$
              X_i=h_i(0)-h_0(0)+\rho i.
$$
Existe un entero $b\ge 4$, que se puede tomar tan grande como se quiera a partir de una constante del compacto, con la siguiente propiedad. Para $A,p>0$ fijos, $w$ entero positivo y $1\le m\le A\log w$, sea
$$
               r_j=b^j w,\quad t_j=r_j^{3/2},\quad
               O_j=r_j^{-1/2}\sup_{|i|\le 3r_j}|X_i|,
                           \qquad j=0,\ldots,m .
$$
Entonces
$$
      \mathbb P\left\{\sum_{j=0}^m O_j^{3/2}>C_{A,p,b}m\right\}
                         \le C_{A,p,b} e^{-pm}.
 \tag{OscilacionesJuntas}
$$
Las constantes son locales uniformes en la pendiente. En particular se puede pedir que al menos tres cuartas partes de los índices tengan $O_j$ acotada por una constante ajustada a $p$. No exigimos independencia para aplicar la afirmación a dos pendientes a la vez.

### 2. Cotas independientes por franja

Ponemos $t_{-1}=0$, $a_j=\lfloor-ct_j\rfloor$ para $-1\le j\le m$. La franja $j$ es $[-t_j,-t_{j-1}]$ con duración $\lambda_j t_j$, donde $\lambda_0=1$ y $\lambda_j=1-b^{-3/2}$ para $j\ge1$. Sus precios se escriben
$$
 Q_j(u,v)=\frac{H_{-t_j,-t_{j-1}}(a_j+r_j u,a_{j-1}+r_j v)
         +\rho(a_{j-1}-a_j+r_j(v-u))-\lambda_j t_j v(\rho)}
                                    {\sqrt{r_j}},
$$
con $u,v\in r_j^{-1}\mathbb Z$ y $H=-\infty$ sin acceso. En la fórmula $v(\rho)$ designa la velocidad vertical. Las pruebas que siguen se hacen con $m$ grande según $A,b$. Los demás $m$ se incluyen aumentando la constante de probabilidad.

Usaremos variables $Y_j\ge 1$ independientes, con
$$
     \sup_j\mathbb E \exp(d Y_j^3)\le C .
 \tag{VariablesFranja}
$$
Salvo probabilidad $\le C(m+1)e^{-d m^3}$ las siguientes cotas valen a la vez, con $Y_j\le m$. Los parámetros $C,k_*>0$ del techo y de la expansión son uniformes para $b\ge4$.

* Sea $l\in\mathbb Z$, $|l|\le (m+10)^3 b^m$. Para $D$ entero tal que $Y_j+C_0(\log(2+|l|))^{1/3}\le D\le m^4$, se tiene
$$
 \begin{gathered}
        Q_j(u,v)\le C D^2-k_* D|u-v|
                  \quad\text{si}\quad\min(|u-l|,|v-l|)\le1,\\
        Q_j(u,u)\ge-C D^2
                  \quad\text{si}\quad |u-l|\le1 .
 \end{gathered}
 \tag{PreciosLejanos}
$$
* Para $|u|,|v|\le (m+10)^2$, con $\alpha=1/(2v''(\rho))$,
$$
 \left| Q_j(u,v)+\frac{\alpha}{\lambda_j}(v-u)^2\right|
       \le C\big(Y_j^2+(\log(2+|u|+|v|))^{2/3}\big).
 \tag{ParabolaFranja}
$$

Para la primera pareja de cotas se usan (TechoRecta) y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) trasladados por $r_j l$ filas y en unidades de la franja, equivalentes a las presentes con factores acotados y separados de cero. La duración relativa es al menos $7/8$. El desplazamiento central es el característico salvo una fila. Para un umbral fijo $1\le h\le m$ en vez de $Y_j$ el costo sumado en $D,l$ es $\le C e^{-d h^3}$ tomando $C_0$ suficientemente grande. Los parámetros hasta un múltiplo fijo de $m^4$ son admisibles pues $w\ge e^{m/A}$.

Para la segunda cota cubrimos por parejas de cajas $|u-i|,|v-k'|\le1$ con $i,k'$ enteros. En esta pareja usamos la dirección exacta entre los dos centros de las cajas y la pendiente que le corresponde. Es interior con margen desde $m$ grande porque el cambio de dirección es $O((m+10)^2/\sqrt{r_j})$. Se aplican techo y piso a radio fijo con parámetro $C_1(h+(\log(2+|i|+|k'|))^{1/3})$. El costo se suma en las parejas tomando $C_1$ grande. El centrado por la forma entre las puntas efectivas difiere del centrado tangente en la nueva dirección en a lo sumo $C\sqrt{r_j}$, por Taylor de orden dos acotado y las distancias a los centros. Para la vuelta a la dirección original, el desplazamiento efectivo respecto de la característica es $r_j(v-u)+O(1)$. Por (CurvaturaPotencia) de [curvatura](manuscrito_tasas.md#capitulo-108) con exponente $\nu>0$, la contribución de la forma en las unidades de $Q_j$ es
$$
       -\frac{\alpha}{\lambda_j}(v-u)^2+
               O\big((m+10)^{4+2\nu}r_j^{-\nu/2}
                           +(m+10)^2r_j^{-1}\big).
$$
Se usó $g''(c)=-1/v''(\rho)$ y $\nu\le1$. El error está acotado. Resulta (ParabolaFranja) con umbral $h$.

En cada franja tomamos el menor umbral entero $h\in[1,m]$ al que las dos pruebas salen bien, y ponemos $Y_j=m$ ante el fallo completo. Los pedidos se debilitan al aumentar $h$. Esto da (VariablesFranja) reduciendo $d$, y la excepción indicada es la unión de los fallos completos. La construcción sólo mira los relojes de cada franja.

### 3. Un techo para toda la duración a partir de los techos parciales

Ponemos
$$
           L_j=\sum_{k=0}^j b^{-(j-k)/2}(Y_k^2+j-k+1).
$$
Se tiene $\sum_{j=0}^m L_j^{3/2}\le C\sum_{j=0}^m Y_j^3$ por la desigualdad de convolución con una sucesión sumable, uniformemente para $b\ge4$. Consideremos un camino desde $a_j+r_j u$ a tiempo $-t_j$ hasta $r_j y$ a tiempo cero, con $|y|\le3$. Sean $z_k$ sus posiciones en los cortes $-t_k$, restando $a_k$ y dividiendo **todas por $r_j$**, de modo que $z_j=u,z_{-1}=y$. Supongamos
$$
                  M=\max_{-1\le k\le j}|z_k|\le(m+10)^2.
$$
Escribamos $V=\sum_{k=0}^j|z_k-z_{k-1}|$ y $s_k=\sqrt{r_k/r_j}$. El premio centrado del camino dividido por $\sqrt{r_j}$ es a lo sumo
$$
            \sum_{k=0}^j s_k Q_k(z_k/s_k^2,z_{k-1}/s_k^2)
                 \le C L_j-c_0 |u-y|^2 .
 \tag{TechoCapas}
$$
Aquí $c_0>0$ es independiente de $b\ge4$. Para probarlo tomamos en (PreciosLejanos) para cada $k$ el entero $l$ más próximo a $z_k/s_k^2$ y
$$
 D_k=\left\lceil Y_k+C_0(\log(2+|l|))^{1/3}
                               +\epsilon s_k |u-y|\right\rceil ,
$$
con $\epsilon>0$ pequeño fijo. Los rangos de $l,D_k$ se cumplen por el de $M$ para $m$ suficientemente grande. El techo da para la suma
$$
 C_b L_j+C\log^{2/3}(2+M)+C'\epsilon^2|u-y|^2
                           -\tfrac{k_*}2 V-\tfrac{k_*}2\epsilon |u-y| V ,
$$
donde $k_*>0$ es la constante del techo. En efecto $\log(2+|l|)\le C+\log(2+M)+(j-k)\log b$ en el sumando de índice $k$, y $\sum s_k^3\le C$ uniformemente. El término con $\log b$ multiplicado por $(j-k)$ en realidad también se absorbe en $C L_j$ con constante universal si se suma aparte $\sum_{d\ge1} b^{-d/2}(d\log b)^{2/3}\le C$. Como $V\ge M-3$ y $V\ge |u-y|$ se obtiene (TechoCapas). Por la segunda parte de (PreciosLejanos) hay un camino de precio $\ge-C L_j$ que conserva en los cortes la coordenada transversal de la punta final $r_j y$ desde $-t_j$. Para ese piso se usa $l$ próximo a $y/s_k^2$ sin el sumando de $\epsilon$ en $D_k$.


### 4. Una contracción para los orígenes

Elegimos en todo el equilibrio el árbol inferior hacia el pasado. Sea $U_j$ el máximo de $u^2$ entre las posiciones $a_j+r_j u$ en $-t_j$ de los elegidos hacia $|i|\le3r_j$ en cero. Por (TuboLosa) de [losa](manuscrito_tasas.md#capitulo-109) para los dos destinos extremos y orden, se cumple para todos los $j$ en todos esos árboles el requisito sobre $M$ de §3, salvo probabilidad $\le C(m+1)e^{-d m^3}$. En efecto basta un radio $m^2 r_j$ con redondeos, dentro del rango por el tamaño de $w$. También
$$
              \mathbb P\{U_m^{3/2}>a m\}\le C e^{-d a m}
 \tag{UltimoOrigen}
$$
para cada $a\ge1$ y $m$ suficientemente grande según $a$, aplicando el mismo resultado con nivel proporcional a $(a m)^{2/3}$ y ajustando las constantes para las dos puntas.

Si $0\le j<m$, tomemos un camino de esa lista hacia $r_j y$ y sean $u$ su origen al nivel $j$ y $z$ al nivel $j+1$, cada uno en sus propias unidades. Entonces $z^2\le U_{j+1}$ porque el mismo destino entra en la lista mayor. Por optimalidad del tramo y comparación con el camino que pasa por $a_j+r_j y$ y sigue por el piso diagonal, resulta
$$
          c_0 |u-y|^2\le C L_j+
               \sqrt b\,\big(Q_{j+1}(z,u/b)-Q_{j+1}(z,y/b)\big).
$$
En (ParabolaFranja) la diferencia de las parábolas multiplicada por $\sqrt b$ es a lo sumo $C b^{-1/2}(|z|+3/b)|u-y|$, con $C$ independiente de $b$, por el signo del término cuadrático en $u-y$. El resto es a lo sumo
$$
          C\sqrt b\left(Y_{j+1}^2+\log^{2/3}(2+|u|+|z|)\right).
$$
Por Young se absorbe el término mixto con $c_0 |u-y|^2/4+C(1+z^2)/b$. La parte logarítmica se acota también por $c_0 |u-y|^2/4+z^2/b+C_b$. Usando $|y|\le3$ y tomando máximos queda
$$
                U_j\le C_* U_{j+1}/b + C_b(L_j+Y_{j+1}^2)
$$
con $C_*$ independiente de $b$. Se toma $b\ge 2C_*$ y se itera. Una segunda convolución da
$$
               \sum_{j=0}^m U_j^{3/2}
                       \le C_b\Big(U_m^{3/2}+\sum_{j=0}^m Y_j^3\Big).
 \tag{OrigenesJuntos}
$$

### 5. Volver a la entrada estacionaria

Para cualquier destino $r_j y$ de la lista, tomamos el origen $a_j+r_j u$ en $-t_j$. El premio posterior centrado dividido por $\sqrt{r_j}$ es $\le C L_j$. Para otro destino $r_j y'$ de la misma lista desde el mismo origen existe un precio $\ge-C(U_j+L_j)$. En efecto se va por la primera franja $j$ desde $u$ a $y'$ en las unidades de esa franja, usando (ParabolaFranja). Desde el nuevo corte se conserva la posición transversal $r_j y'$ por los pisos diagonales de §3 en los tramos restantes. Estos últimos se omiten para $j=0$. La fila de entrada es la misma para los dos destinos y su altura se cancela. Invirtiendo los destinos obtenemos $O_j\le C(U_j+L_j)$.

En (OrigenesJuntos) se elige $a$ de (UltimoOrigen) suficientemente grande y se aplica Chernoff a $\sum Y_j^3$ por (VariablesFranja) e independencia. Se puede exigir error $C_p e^{-pm}$ en ambos casos. Se agregan los fallos $O((m+1)e^{-d m^3})$ del control de las franjas y del radio de las trayectorias. Esto prueba (OscilacionesJuntas). Las trayectorias y las pruebas de los precios en las franjas usan los mismos relojes. Toda la independencia que se necesitó para sumar los costos fue la de las variables de §2.

<a id="capitulo-170"></a>

## 170 · Un salto recoge casi toda la masa visible en un intervalo corto

[Nota original](saltos/masa.md) · [Índice](#índice-de-la-demostración)

### 1. Formulación

Tomemos el equilibrio conjunto de [saltos §1](manuscrito_paisaje.md#capitulo-41) en un tiempo y sitio ordinarios con $\rho_0<\rho_1$ en un compacto interior, $\delta=\rho_1-\rho_0$ y $z=\delta\sqrt n$ para un bloque de $n\ge1$ gradientes. Se mantiene (CU). La masa de un intervalo de pendientes es el aumento del total de los gradientes en ese intervalo. Escribimos $Z$ para la masa completa en el bloque y $J$ para el mayor salto individual, cero si no hay saltos. Son cantidades enteras no negativas. Para $0<z\le1$,
$$
 \boxed{\qquad
        \mathbb P\{Z-J>2 z^{1/6}\sqrt n\}\le C z^{1+1/8}.
        \qquad}
 \tag{SaltoDominante}
$$
Se da una versión que incluye la cuenta de saltos grandes. Las constantes son uniformes en la pendiente y $n$, sin enviar previamente $n$ a infinito. El resultado no excluye varios saltos muy pequeños.

Considérese una partición finita determinista del intervalo. Sus subintervalos son los colores ordenados por pendiente creciente. Llamamos consulta a un punto interior $s$ de la partición para el que las masas agregadas a ambos lados superan $\theta\sqrt n$, con $\theta=z^{1/6}$. Si no hay tal consulta, el color que por primera vez deja una suma acumulada mayor que $\theta\sqrt n$, si existe, recoge todo menos a lo sumo $2\theta\sqrt n$. Esto vale también si es el último. Basta acotar la probabilidad de **alguna** consulta uniformemente en la partición y luego refinar por subdivisiones diádicas. En el límite sólo hay un número finito de saltos en la ventana y están ausentes en los puntos prefijados, casi seguramente.

### 2. Orígenes de todas las consultas

Supondremos $z$ suficientemente pequeño. Sea
$$
       R=\lceil n z^{-1/3}\rceil,\qquad
       t=R^{3/2},\qquad D=\lceil C_0 z^{-1/60}\rceil,\qquad
       w=\lceil D R\rceil .
$$
Observamos el bloque $(x,x+n]$ en tiempo cero y promediamos en $x=0,\ldots,R-1$. En el corte $-t$ tomamos la ventana $W$ de radio $w$ y centro entero próximo a $-c_0t$, $c_0=v'(\rho_0)$. Por (TuboLosa) de [losa](manuscrito_tasas.md#capitulo-109), orden espacial y orden en pendiente, para todas las entradas de la partición y todos los destinos considerados, los orígenes de los óptimos inferiores están en $W$, salvo probabilidad $\le C\exp(-dD^3)$. En efecto, bastan las dos entradas extremas en los destinos extremos, $|v'(\rho_1)-c_0|t\le C\delta t\le CR$, y se admite $D/\sqrt R$ por el rango elegido. Se toma $C_0$ grande fijo. Se usan centros de ventanas con margen de al menos una fila y se incluyen en $W$ las dos filas extremas. Las cotas para el bloque no dependen de la traslación ni del instante fijo.

En el evento de localización, la masa positiva final requiere al menos un color activo entre los extremos de $W$ en el corte inicial por (Rastro) de [bloque](manuscrito_paisaje.md#capitulo-35). Sea $N_W$ la cantidad de esos colores. Por (Corto),
$$
                        \mathbb E N_W\le C\delta\sqrt w .
$$
Las entradas restringidas a $W$ son a lo sumo $1+N_W$ listas distintas salvo constante. Un óptimo elegido con origen en $W$ queda elegido en la lista restringida. Averiguamos si existe una consulta tal que sus óptimos hacia $x,x+n$ en esa misma entrada tengan distinta posición al corte medio. Dado el pasado en $-t$, para cada lista restringida el costo esperado en número de $x$ es a lo sumo $C D n$ por (RamasD) de [bloque §2](manuscrito_paisaje.md#capitulo-35) y orden en el destino. Cada cambio de grupo en la lista de destinos con acceso se puede atravesar a lo sumo en $n$ de las ventanas. La uniformidad en $D$ creciente se sigue como allí dividiendo en radios fijos, porque $D/\sqrt R\to0$ uniformemente al bajar $z$. En presencia de consultas y localización se tiene $1+N_W\le2N_W$. El costo promedio es a lo sumo
$$
             C(D n/R)\,\delta\sqrt w\le C z^{1+17/120}.
 \tag{CambiosDeGrupo}
$$
Se aplicó la cota condicional a todas las listas del pasado, sin condicionar en la localización ni en las consultas.

Para cualquier consulta restante los dos óptimos tienen el mismo origen $j$ por consistencia de los prefijos. Por (Rastro) para el grupo de colores de pendientes menores o iguales a $s$, entre $j$ y el origen de $\rho_0$ hacia $x+n$ hay más de $\theta\sqrt n$ unidades de ese grupo, estrictamente a la derecha de $j$. Por (Rastro) para el grupo superior hay más de $\theta\sqrt n$ unidades a la izquierda incluyendo $j$, desde el origen de $\rho_1$ hacia $x$. Se producen por ello más de $\theta^2 n$ inversiones en $W$, en el sentido de [saltos §3](manuscrito_paisaje.md#capitulo-41). Una inversión consiste en una unidad de color de pendiente mayor estrictamente a la izquierda de otra de color de pendiente menor. Se cuenta el total $I_W$ de pares de unidades en el corte $-t$ sin elegir de antemano el índice de la consulta.


### 3. Una escala ordinaria para activar el pago por inversiones

Usamos en tiempo $-t$ (OscilacionesJuntas) de [varias escalas](#capitulo-169) en cada una de las dos pendientes extremas, con centro el de $W$, tamaño inicial $2w$, razón $b$ de esa prueba y
$$
         m=\left\lfloor\frac{\log(1/z)}{6\log b}\right\rfloor,
                  \qquad R_j=b^j w,\quad 0\le j\le m.
$$
Es admisible puesto que $w\ge n z^{-7/20}$. Para cualquier $p>0$, salvo probabilidad $\le C_p z^p$, hay al menos un $j$ común tal que en radio $4R_j$ las dos oscilaciones centradas cada una por su pendiente son $\le H\sqrt{R_j}$ con $H$ fijo según $p$. Basta ajustar el parámetro de fallo y usar que más de la mitad de los índices sirve para cada perfil. Sea $G_j$ esta condición de los dos extremos al índice $j$. Se tiene
$$
                    R_m\le C n z^{-31/60},\qquad
                    \delta\sqrt{R_m}\le C z^{89/120}.
$$
Denotemos por $W_j$ la ventana de radio $R_j$ dentro de la de radio $4R_j$. Contiene a $W$.

Por (Inversion) de [saltos §3](manuscrito_paisaje.md#capitulo-41) para radio relativo uno y altura fija $H$ se tiene
$$
                 \mathbb E[\mathbf1_{G_j} I_{W_j}]
                              \le C_H R_j^{5/2}\delta^3.
$$
Recordamos los puntos del argumento relevantes para la uniformidad. El tiempo de prueba es $R_j^{3/2}$ desde el corte $-t$. La deriva de los perfiles en $4R_j$ respecto de la primera pendiente cuesta a lo sumo $8\delta R_j\le 8\sqrt{R_j}$. Dados los perfiles en $G_j$, con probabilidad acotada inferiormente se eliminan todos los orígenes en $W_j$ en todas las entradas por las dos comparaciones estrictas en el destino central desde las filas a distancia $3R_j$. La probabilidad es uniforme por la convergencia a la sección inversa de Airy y soporte por la propiedad de Gibbs. En el éxito todas las inversiones de colores finos en $W_j$ se han adelantado por la desigualdad entre los orígenes en las pendientes intermedias. Por (Pago) el número esperado de adelantamientos de pares con la unidad de color mayor iniciada en $W_j$ es $\le C |W_j| R_j^{3/2}\delta^3$, sumando las tasas de los colores distintos. Se usa sólo esa esperanza incondicional. Las consultas de §2 pueden compartir relojes con este argumento.

Por tanto
$$
 \begin{aligned}
       \mathbb P\{I_W>\theta^2 n\}
          &\le C_p z^p+
             \frac{C_H\delta^3}{\theta^2 n}\sum_{j=0}^m R_j^{5/2}\\
          &\le C_p z^p+C_H' z^{11/8}.
 \end{aligned}
$$
Se usa la unión y no se condiciona por cuál es la primera escala buena. Con $p=4$ y (CambiosDeGrupo) se obtiene la cota de §1 al promediar en $x$ por estacionariedad, y se pasa al límite en la partición como se indicó.

### 4. Una estimación en esperanza

Sea $N_{\rm g}$ la cantidad de saltos individuales mayores que $\theta\sqrt n$. Entonces
$$
                \mathbb E (N_{\rm g}-1)^+\le C z^{1+1/8}.
 \tag{GrandesCerca}
$$
En efecto en cada partición se retienen los colores con esa masa en el bloque final. Si hay $l\ge2$, se hacen las $l-1$ consultas en la frontera derecha de los primeros $l-1$ colores retenidos. Para la primera consulta se agrupa a la izquierda hasta ella desde $\rho_0$ y a la derecha hasta la siguiente consulta o hasta $\rho_1$. Para cada consulta posterior se toman los dos grupos consecutivos entre fronteras de consulta, con los extremos globales como fronteras adicionales. Ambos grupos tienen masa superior al umbral. Como en [saltos §4](manuscrito_paisaje.md#capitulo-41) las listas de consulta restringidas son distintas módulo constantes por (Rastro) bajo localización. Esto justifica (CambiosDeGrupo) para la esperanza de la cuenta de las consultas con distintos orígenes al corte medio. Cuando hay un origen común, los pares de unidades obtenidos a partir de los dos grupos vecinos son distintos entre consultas, porque sus dos colores determinan la frontera en la lista reducida. En ese caso se mayora la cuenta por $I_W/(\theta^2 n)$ en los buenos eventos y se aplica el cálculo de §3. Esto se hace para cada $x$ por separado antes del promedio.

Fuera de la localización o en ausencia de escala buena se acota la cuenta por $Z/(\theta\sqrt n)$. Su segunda norma es $\le C\sqrt z/\theta$ por (MasaCorta) y el costo en esperanza es $\le C z^2\sqrt z/\theta$ por Cauchy–Schwarz. En el límite las cuentas para los colores grandes se estabilizan casi seguramente por finitud de los saltos. Fatou prueba (GrandesCerca). Para $z$ separado de cero hasta uno basta (Numero).

<a id="capitulo-171"></a>

## 171 · Aproximar el proceso de pendientes por una lista de campos

[Nota original](saltos/malla.md) · [Índice](#índice-de-la-demostración)

Tomamos los campos de [semillas remotas](manuscrito_campo.md#capitulo-162). Trabajamos a pendiente central $\rho$ en un compacto interior bajo (CU), con los relojes y todos los equilibrios ordinarios a la vez. La letra $\xi$ indica la dirección en las unidades del paisaje y $\rho_\xi=\rho-2\sigma\xi/(\tau T^{1/3})$ la pendiente correspondiente. Para $A\ge1$ ponemos $\|f\|_A=\sup_{|y|,|t|\le A}|f(y,t)|$.

### 1. Una condición para cada intervalo

Sean $S=S_T$ de (PaisajeFuerte) y
$$
          1\le A\le S^{1/10^6},\qquad h=S^{-1/20},\qquad e=S^{-1/140}.
$$
En un intervalo determinista no degenerado $J\subset[-A,A]$ cerrado hacemos una partición uniforme de paso $\le h$ con $\lceil |J|/h\rceil$ tramos. Para $Y=V^T$ o $Y=V^{(T)}$, con costo de fallo $\le C S^{-1/170}$ se cumple para cada tramo $[a,b]$ de la partición la condición
$$
   a\le u\le v\le b\quad\Longrightarrow\quad
       \min\big(\|Y_u-Y_a\|_A,\ \|Y_v-Y_b\|_A\big)\le e.
 \tag{UnCambio}
$$
Se permiten los valores crudos de las alturas en OSBD. El enunciado es marginal en cada una de las dos leyes.

Será útil que, en dicho éxito, haya un punto de corte interior $s\in(a,b)$ tal que
$$
 \begin{aligned}
     \|Y_u-Y_a\|_A&\le 2e &&(a\le u<s),\\
     \|Y_u-Y_b\|_A&\le 2e &&(s\le u\le b).
 \end{aligned}
 \tag{FechaInterior}
$$
En ambas leyes se trabaja con versiones continuas por la derecha en el índice y sin saltos en los extremos deterministas casi seguramente. Para la versión cruda de OSBD esto vale en norma uniforme sobre la caja. Basta observar los valores iniciales relativos en el cono finito correspondiente a un instante anterior a la caja. Por finitud de las marcas y por orden entero sólo hay una lista finita de cambios en ese índice para esos valores iniciales. La resta del ancla en $(0,0)$ cancela la altura absoluta de la entrada. Para la referencia se usa [direcciones §1](manuscrito_paisaje.md#capitulo-48).

Si hay $u$ con distancia a $Y_a$ mayor que $2e$, se toma el ínfimo de esos $u$. Está en el interior por continuidad por derecha en $a$ y por izquierda en $b$. Después de ese instante se aplica (UnCambio) y en el propio instante se usa continuidad por derecha. Si no lo hay se elige $s$ suficientemente cerca de $b$ por continuidad en $b$. Eso prueba (FechaInterior). Se puede usar la misma definición del ínfimo sobre una lista densa que incluya los extremos y en el segundo caso una elección entre puntos diádicos relativos al intervalo.

### 2. Un corte anterior en la ley discreta

Pongamos
$$
         l=\lceil C_0 A T^{2/3}\rceil,\qquad
         u_*=AT-2 l^{3/2},\qquad
         x_*=\lfloor cTA\rfloor .
$$
Con $C_0$ grande fijo todos los destinos y el ancla del problema en la caja están en $\mathcal V_{x_*}$ de [equilibrio local](manuscrito_paisaje.md#capitulo-39), trasladada para terminar en $AT$ y de radio $l$. En efecto $l^{3/2}\ge2AT$ y la desviación transversal respecto de la recta central tiene módulo $\le \tau A T^{2/3}+2$.

Sea $Q=S^{1/10^6}$, así $1\le A\le Q$. Con fallo $\le C_p Q^{-p}$, para todos esos destinos, los orígenes elegidos a tiempo $u_*$ de los equilibrios en el intervalo de pendientes quedan en
$$
        W=\{i\in\mathbb Z:|i+2c l^{3/2}-x_*|\le C_1 Q^4 T^{2/3}\}.
 \tag{BaseComun}
$$
En efecto basta usar las dos pendientes correspondientes a $\xi=\pm Q$ por orden, con sus árboles ordinarios. En (Corte) de [equilibrio local §2](manuscrito_paisaje.md#capitulo-39) se usa tiempo de referencia $Q^3 T$ y parámetro $u=2\sigma Q^2/\tau$. Se tiene $u/(Q^3 T)^{1/3}=2\sigma Q/(\tau T^{1/3})$, $l/(Q^3 T)^{2/3}\le C/Q$, $u$ grande y la inclinación admitida. La prueba del corte anterior al recinto vale en ese rango, antes de la restricción adicional de los ensayos diádicos de §3 de aquella nota. Da radio $C u l\le C' Q^3 T^{2/3}$. Por el orden en una lista densa y continuidad lateral se pueden evaluar todas las alturas relativas de interés usando solamente las entradas en $W$ desde $u_*$. Para las lecturas en marcas los dos lados se incluyen como en (Corte).

### 3. Salto dominante en la base

Sea $n$ la diferencia de las filas extremas de $W$. Para un tramo de la partición correspondiente a un salto físico de pendiente $\delta=2\sigma(b-a)/(\tau T^{1/3})$, se tiene
$$
           z=\delta\sqrt n\le C h Q^2 .
$$
Aplicamos (SaltoDominante) de [masa](#capitulo-170) en el tiempo fijo $u_*$. Salvo fallo $\le C z^{9/8}$, al retirar un salto de la lista de gradientes en $W$ el total de las masas restantes entre los dos extremos es $\le2 z^{1/6}\sqrt n$. El salto se puede tomar interior casi seguramente si existe. La orientación de $\xi$ invierte el orden de la pendiente y los saltos de esa versión se toman con continuidad por derecha. Si no hay salto se puede elegir el punto medio.

Antes del salto todo perfil restringido difiere del perfil de $a$, salvo constantes, en oscilación $\le2 z^{1/6}\sqrt n$. Desde el salto sucede lo mismo respecto de $b$. En efecto cada gradiente cambia en un mismo sentido, y la diferencia acumulada en cualquier subintervalo espacial es menor o igual que la masa total de su lado. La diferencia entre dos máximos con los mismos precios se encuentra entre el mínimo y el máximo de las diferencias de entrada. Al restar la lectura del ancla, la diferencia de las funciones de toda la caja queda acotada por esa oscilación. La corrección afín es idéntica en todas las pendientes. Se obtiene (UnCambio) por
$$
     \frac{2 z^{1/6}\sqrt n}{\sigma T^{1/3}}
                      \le C h^{1/6} Q^{7/3}\le e.
$$
El costo de la unión es
$$
                  C (1+Q/h) h^{9/8} Q^{9/4}
                                \le C S^{-1/170}.
$$
Se toma el orden $p$ suficientemente grande en (BaseComun), que no se condicionó para aplicar la comparación en equilibrio.

### 4. El proceso del paisaje

Para evitar cotas asintóticas sin control del tamaño de la caja, se fijan $S,Q,A,h,e$ y la partición en los rangos de §1 y se hace crecer un tamaño auxiliar $T'\to\infty$. Las pruebas de §§2–3 se repiten con $T'$ en vez de $T$ en las coordenadas y en la elección de los radios y tiempos, manteniendo fijas las cantidades anteriores. La razón $l/(Q^3 T')^{2/3}$ sigue siendo $\le C/Q$ y $u$ queda fijo suficientemente grande. El fallo mantiene la cota de §1.

Pedimos (UnCambio) primero para una lista finita de $u,v$ deterministas y con normas tomadas en conjuntos finitos de puntos. Es una condición cerrada sobre los valores. Se pasa por (Bilateral) en [direcciones](manuscrito_paisaje.md#capitulo-48) y ausencia de saltos en índices fijos en el límite. La convergencia en esas listas vale también para las lecturas crudas. Se aumentan las listas y se toman las dos normas sobre los mismos conjuntos finitos crecientes de puntos. Los sucesos decrecen y se intersectan sobre densos numerables del índice y de las coordenadas de la caja, con los extremos incluidos. Por continuidad espacial y temporal, y continuidad por derecha en el índice con valores en esas funciones continuas, resulta (UnCambio) en la ley de $V$. Ésta es la de $V^{(T)}$ en el acoplamiento. No se usó una tasa del teorema de convergencia de los procesos.

<a id="capitulo-172"></a>

## 172 · Un cambio de índice cuantitativo para el horizonte completo

[Nota original](saltos/proceso.md) · [Índice](#índice-de-la-demostración)

### 1. La comparación a tamaño fijo

Usamos el acoplamiento de [escalas](manuscrito_campo.md#capitulo-161), los campos $V^T,V^{(T)}$ y las constantes $S=S_T$ de [semillas remotas](manuscrito_campo.md#capitulo-162), y $Q=S^{1/10^6}$. Para $1\le A\le Q/2$ y un intervalo compacto determinista $J\subset[-A,A]$, salvo probabilidad $\le C S^{-1/170}$ existe una biyección creciente $\lambda:J\to J$ tal que
$$
 \begin{gathered}
       \sup_{\xi\in J}|\lambda(\xi)-\xi|\le S^{-1/20},\\
       \sup_{\xi\in J,\, |y|,|t|\le A}
                 |V^T_{\lambda(\xi)}(y,t)-V^{(T)}_\xi(y,t)|
                                   \le S^{-1/150}.
 \end{gathered}
 \tag{HorizonteConTasa}
$$
Sirve con las lecturas crudas, con interpolación lineal espacial en los nodos a tiempo fijo y también con interpolación bilineal común en mallas deterministas de pasos $O(T^{-2/3})$ en espacio y $O(T^{-1})$ en tiempo. El cambio de índice es el mismo para todos los puntos. Para la versión continua el control implica la tasa en la métrica de $J_1$ definida por la desviación uniforme del cambio de índice y la distancia uniforme de los campos. No se acotan las pendientes de $\lambda$.

Hacemos la partición de [malla](#capitulo-171) con caja de radio $A+1$. El número de extremos de sus tramos es $\le C(1+Q/h)\le S^{1/10}$, con $h=S^{-1/20}$. Usamos (ListaFuerte) para esos índices y (FechaInterior) en las dos leyes. En cada tramo $[a,b]$ enviamos la fecha interior del paisaje a la de OSBD por la función lineal por partes que fija $a,b$. Entonces el error para todos los índices es a lo sumo $4e+2S^{-4}$ con $e=S^{-1/140}$. El costo combinado de los fallos tiene la cota indicada. Si $J$ consta de un punto se usa la sola comparación de ese índice.

Para las interpolaciones se puede exigir simultáneamente que en el paisaje, para todas las funciones de los índices de partición, la oscilación en pasos de las mallas espaciales y temporales sea $\le S^{-3}$ en dicha caja. En efecto en el evento usado en la prueba de (ListaFuerte) cada función en esos índices se representa por una sola diferencia (SemillaLejana). Tomamos en (ModuloCuatro) de [cuatro variables](manuscrito_campo.md#capitulo-155) el parámetro entero $n=\lceil S^{150000}\rceil$ y radio $n^{1/200000}\asymp S^{3/4}$. La hipótesis de escala se verifica eligiendo desde el principio la constante del exponente de $S$ suficientemente chica. Todas las semillas con $L=S^{1/2}$ y los destinos entran en la caja de esa estimación. Los pasos de las mallas son menores que las tolerancias del módulo, pues $S=T^{o(1)}$. La cota es $O(S^{-9/2})$ y su fallo $\le C S^{-1}$. Para la interpolación de $V^T_{\lambda(\xi)}$ se usa en cada nodo la comparación al **mismo extremo del tramo**, según de qué lado quede $\xi$. Se agrega sólo la oscilación de esa función de extremo del paisaje a la cota anterior. El margen entre $1/140$ y $1/150$ la admite.

### 2. Un mismo acoplamiento en todo el continuo de tamaños

Eligiendo
$$
                    D_T=S_T^{1/(2\cdot10^6)},
$$
se tiene fuera de un evento de probabilidad $\le C S_U^{-1/400}$, para todo $T\ge U$ real, una biyección creciente $\lambda_T:\mathbb R\to\mathbb R$ con
$$
 \boxed{\begin{aligned}
     \sup_{\xi\in\mathbb R}|\lambda_T(\xi)-\xi|&\le S_T^{-1/25},\\
     \sup_{|\xi|,|y|,|t|\le D_T}
           |V^T_{\lambda_T(\xi)}(y,t)-V^{(T)}_\xi(y,t)|
                                &\le S_T^{-1/160}.
 \end{aligned}}
 \tag{HorizonteFuerte}
$$
Esto vale a partir de $U$ suficientemente grande con uniformidad en compactos interiores y se puede imponer junto con (PaisajeFuerte). En particular hay validez simultánea casi segura desde cierto tamaño aleatorio. En (HorizonteFuerte) **no se exige** que los extremos de cualquier intervalo interior sean fijos por los cambios de índice.

En efecto, tomamos (HorizonteConTasa) con $J=[-A,A]$, $A=Q/2$ para todos los tamaños diádicos $T\ge U/2$, y prolongamos cada biyección por la identidad. Si $T'=aT$ con $1\le a<2$, en las lecturas crudas vale exactamente
$$
 \begin{aligned}
      V^{T'}_\xi(y,t)
        &=a^{-1/3} V^T_{a^{-1/3}\xi}(a^{2/3}y,at),\\
      V^{(T')}_\xi(y,t)
        &=a^{-1/3} V^{(T)}_{a^{-1/3}\xi}(a^{2/3}y,at).
 \end{aligned}
$$
La pendiente física y los índices de las filas son idénticos en la primera línea. La segunda es una igualdad de definiciones, también en las direcciones excepcionales. Por lo tanto sirve la biyección $a^{1/3}\lambda_T(a^{-1/3}\xi)$ al nuevo tamaño. Para $T$ grande $2D_{2T}\le A$ y las constantes de los errores se absorben en las potencias de (HorizonteFuerte). Para las interpolaciones el argumento de §1 vale en la escala diádica para todas las mallas de los tamaños intermedios a la vez, porque usó sólo la cota de los pasos y la oscilación simultánea. Sumando las excepciones como en [escalas §5](manuscrito_campo.md#capitulo-161) se obtiene el resultado.

La limitación sobre los extremos corresponde a una distinción entre una restricción a tamaño prefijado y una restricción para todos los tamaños. Si se mira un intervalo de índices fijo al mover $T$, un salto puede atravesar su frontera en instantes distintos en las dos muestras. La estimación del §1 fija los dos extremos en cada intervalo determinista a tamaño fijo. La del §2 no requiere sincronizar esos cruces.

<a id="capitulo-173"></a>

## 173 · El orden de dos parejas después de dos contactos

[Nota original](saltos/cuatro.md) · [Índice](#índice-de-la-demostración)

### 1. Costo para cuatro puentes

Trabajamos con varianza dos. Sean dos parejas independientes de puentes brownianos de largo $d$, cada pareja condicionada al orden estricto entre sus dos líneas, con las cuatro puntas iniciales en orden y de diámetro $D_0$, y lo mismo al final con diámetro $D_1$. Entonces
$$
       \mathbb P\{\text{se conserva el orden entre las dos parejas}\}
                      \le C(D_0 D_1/d)^4 .
 \tag{CuatroPuentes}
$$
Se trata de la versión para dos pares de (TresPuentes) de [puentes](manuscrito_campo.md#capitulo-148). Basta tratar puntas estrictas y $a=D_0 D_1/(2d)\le1$. Para $x_1<\cdots<x_4$, $y_1<\cdots<y_4$ las puntas respectivas, trasladamos y reescalamos por separado las listas a $u_i,v_i\in[0,1]$ dividiendo por sus diámetros. La probabilidad de orden para los cuatro puentes libres es, por reflexión,
$$
                   e^{-a\sum_i u_i v_i}
                      \det(e^{a u_i v_j})_{i,j\le4}.
$$
Su valor es a lo sumo $C a^6\Delta(u)\Delta(v)$, con $\Delta$ el producto de las seis diferencias positivas. En efecto dividimos primero por $\Delta(u)$ mediante diferencias divididas en las filas, de órdenes de cero a tres. Su entrada de orden $i$ es una integral de la derivada de orden $i$ en la primera variable del núcleo contra una medida positiva de masa $1/i!$ independiente de $v$. Tiene derivadas de órdenes hasta tres en $v$ de módulo $\le C a^i$. Dividir por $\Delta(v)$ en las columnas mantiene esas cotas salvo constantes, y $0+1+2+3=6$. La probabilidad de orden en cada par libre de índices $i,i+1$ es
$$
                 1-e^{-a(u_{i+1}-u_i)(v_{i+1}-v_i)} .
$$
Dividir por estos dos factores para $i=1,3$ cuesta el recíproco de las diferencias correspondientes y $C a^{-2}$. Esto prueba (CuatroPuentes). Si los extremos no admiten el orden requerido entre las parejas la probabilidad es cero. Para igualdad de los dos extremos vecinos entre parejas se puede ampliar la separación por traslación y tomar el límite.

Así, si las dos parejas están ordenadas de arriba abajo cada una y se representan por $X_1>X_2$ e $Y_1>Y_2$, empezando $X_1,Y_1$ en cero, la cota sirve para el suceso
$$
              X_1(t)+Y_1(t)\le h \quad(0\le t\le d)
$$
con diámetro inicial $h+g_X+g_Y$ para $h>0$ y brechas iniciales $g_X,g_Y$. Se aplica a $X_2,X_1,h-Y_1,h-Y_2$. Condicionar además cada par a estar por encima de un piso propio continuo bajo sus extremos sólo disminuye la probabilidad del suceso por [monotonía de puentes](https://arxiv.org/pdf/1108.2291#page=7). En esta aplicación se quitan los pisos antes de reflejar una pareja.

### 2. Leyes hasta un tiempo breve

Para el resto del cálculo, $0<r<1/2$ y $A\ge 1+\log(1/r)$. El uso de $K$ en una cota significa una constante de tamaño a lo sumo $C A^C$ que puede crecer al pasar de una fórmula a otra. Se fijan primero los exponentes de las cotas de los datos y el exponente de error $p>0$. Las potencias de $A$ y las constantes de las conclusiones pueden depender de ellos. Ningún $K$ puede depender adicionalmente de $r$. Un error que se puede fijar en $C_p r^p$ se llama aquí error arbitrario.

Consideremos una pareja ordenada de puentes sin piso de largo $d$, de puntas iniciales $x_1=0>x_2$ con $|x_2|\le K_1\sqrt d$ y desplazamientos de las dos líneas hasta sus puntas finales $y$ de módulo $\le K_1\sqrt d$. Las puntas internas del par son estrictas sin condición de separación mínima. Para $d'=d/A^m$, $m$ suficientemente grande, la ley del tramo hasta $d'$ está dominada en probabilidad por $K$ veces la de dos movimientos de Dyson empezados en $x$, más un error arbitrario uniforme en eventos.

En efecto la transición de Dyson en el cono de dos puntos ordenados, escribiendo $g(x)=x_1-x_2$ y $p^0_s$ para la transición gaussiana libre de las dos coordenadas, es
$$
          p_s^D(x,y)=p_s^0(x,y)
                 \big(1-e^{-g(x)g(y)/(2s)}\big)\frac{g(y)}{g(x)}.
$$
Se obtiene por reflexión y transformación armónica por la brecha, usando la identificación detallada en [traslaciones §1](manuscrito_transiciones.md#capitulo-137) y cambiando a varianza dos. Sus puentes son los puentes ordenados. El cociente de densidades hasta $d'$ con valor $v$ es $p_{d-d'}^D(v,y)/p_d^D(x,y)$. Los factores de brechas y de orden dan un cociente acotado por
$$
                C\frac d{d-d'}(1+g(x)g(y)/d)\le K .
$$
Se usó $1-e^{-a}\asymp a/(1+a)$ en el denominador y $\le a$ en el numerador. El cociente gaussiano es a lo sumo
$$
               C\exp(C K_1 |v-x|/\sqrt d)
$$
al desarrollar el cuadrado, pues $d'\le d/2$. La variable $|v-x|/\sqrt{d'}$ tiene cola subgaussiana uniforme bajo Dyson, por la representación matricial y la cota de perturbación de autovalores por la norma de la matriz añadida. Equivalentemente se puede usar la fórmula anterior aprovechando el factor de orden cuando $g(x)$ es chico. Eligiendo $m$ grande en función de los grados, para $|v-x|\le C_p A^{C_2}\sqrt{d'}$ el cociente gaussiano es acotado, y en el resto su integral con el factor $K$ es un error arbitrario. Esto prueba la dominación. La misma prueba sin factores de orden sirve para puentes libres respecto de movimientos libres, reanclados por separado en sus puntos iniciales.

### 3. Dos tipos de contribución por pareja

Consideremos en $[0,d]$ dos pares independientes de puentes con datos de extremos fijos, desplazamientos de cada línea $\le K_1\sqrt d$. Para cada par se utiliza uno de estos tipos. Denotamos por $\xi_i$ los incrementos de sus líneas desde el inicio, numerando desde arriba.

* **Una línea de un par próximo.** Se condiciona por orden y eventualmente por un piso continuo propio. La brecha inicial cumple $g\le K_1 h$. El proceso observado es $Z(u)=\xi_1(u)$.
* **Dos líneas en serie.** Se usan puentes libres independientes y
$$
       Z(u)=\sup_{0\le v\le u}\big(\xi_2(v)+\xi_1(u)-\xi_1(v)\big).
$$

Para $h>0$, con $Z,Z'$ las dos contribuciones,
$$
             \mathbb P\big\{\sup_{0\le u\le d}[Z(u)+Z'(u)]\le h\big\}
                                  \le K h^4/d^2+C_p r^p .
 \tag{ParYSerie}
$$
Basta $h<\sqrt d$. En el primer tipo, por monotonía al condicionar en el otro par podemos retirar el piso. Usamos la dominación de §2 simultáneamente en el tramo hasta $d'=d/A^m$. En el segundo tipo, el movimiento con el máximo sobre los instantes de cambio de fila es en ley la línea superior de dos movimientos de Dyson empezados juntos en cero, por la transformación de [DOV, §2.3](https://arxiv.org/pdf/1812.00309#page=14) en la versión justificada en [traslaciones §1](manuscrito_transiciones.md#capitulo-137) para origen común. Obtenemos así dos pares independientes de Dyson de brechas iniciales a lo sumo $K_1 h$.

Si $h\ge\sqrt{d'}$ basta la cota trivial con un factor $K$ ajustado. En el otro caso las cuatro puntas finales a tiempo $d'$ están en radio $K_2\sqrt{d'}$ tras el centrado de las líneas superiores en cero, salvo error arbitrario por la cola matricial. Condicionando en las puntas se usa (CuatroPuentes) y se paga $K h^4/(d')^2$. Para iniciar una pareja junta basta aproximar matricialmente por inicios $0,-\epsilon$, aumentando el techo en $2\epsilon$ por la cota uniforme de autovalores y haciendo $\epsilon\downarrow0$. Los factores $A^m$ y los factores polinómicos de §2 se absorben en $K$, aumentando el orden de las colas antes de multiplicarlas. Esto último es inmediato en el rango $A\le1/r$, que basta para (ParYSerie) cuando $h\ge r\sqrt d$. Para $A$ mayor se puede hacer toda la prueba con colas $C_p A^{-C_3}r^p$ para cualquier $C_3$, ya que los costos gaussianos a umbral $C_p A^{C_2}$ permiten los dos factores. Así la estimación vale también sin esa restricción.

<a id="capitulo-174"></a>

## 174 · Dos paradas y una partición común

[Nota original](saltos/paradas.md) · [Índice](#índice-de-la-demostración)

### 1. Ensayo conjunto

Usamos la convención de [cuatro puentes](#capitulo-173), con $1+\log(1/r)\le A\le1/r$. Para $j=1,2$ tomamos dos familias independientes de $m$ líneas ordenadas de la aproximación de [traslaciones, §§1 y 3](manuscrito_transiciones.md#capitulo-137). Admitimos por familia un cambio determinista de unidades por una duración $a_j$ y una traslación $x_j$,
$$
           A_{i,j}(v)=a_j^{1/3} A_i^{(j)}(a_j^{-2/3}(v-x_j)).
$$
Las duraciones y sus recíprocos, las traslaciones y los puntos de las ventanas de trabajo son de módulo $\le K_0$. La varianza local sigue siendo dos. Tomamos $m$ grande a $A,r$ fijos.

Sea $\tau_j$ para cada familia una parada respecto de su propio pasado, con valores en una lista finita de su ventana o infinito. El evento $D$ exige ambas paradas finitas y es medible en los dos pasados detenidos. Esto permite cualquier condición conjunta que en cada pareja de valores de las paradas se lea hasta ellos en sus familias respectivas. Admitimos datos auxiliares independientes revelados desde el principio. En cada ventana se dispone de al menos $1/2$ hacia adelante desde cada parada finita posible. Escribimos
$$
 \begin{aligned}
        \xi_{i,j}(u)&= A_{i,j}(\tau_j+u)-A_{i,j}(\tau_j),\\
        Z_j(u)&=\sup_{0\le v\le u}
                  \big(\xi_{2,j}(v)+\xi_{1,j}(u)-\xi_{1,j}(v)\big).
 \end{aligned}
$$
Entonces para $h=K_2r$ con $K_2\ge1$,
$$
 \mathbb P\big\{D,\ \sup_{0\le u\le1/2}[Z_1(u)+Z_2(u)]\le h\big\}
                                  \le K r^4\,\mathbb P(D)+C_p r^p .
 \tag{DosParadas}
$$
El umbral de $m$ y el costo son uniformes en las listas. Las dos variables $u$ se miden desde orígenes distintos. El tiempo en todas estas pruebas de puentes es una **coordenada espacial de salida**.

### 2. Regularidad y partición

En toda la ventana de cada familia pedimos para las dos primeras líneas una oscilación $\le K_1\sqrt d$ en todo intervalo de longitud $r^4\le d\le1$. El fallo es arbitrario por la prueba de [puentes §4](manuscrito_campo.md#capitulo-148). En detalle, en la coordenada original de las líneas se multiplican las longitudes por $a_j^{-2/3}$, lo que cancela el factor $a_j^{1/3}$ en el cálculo browniano. Se aplica (DosSentidos) a las oscilaciones en ventanas diádicas solapadas hasta el mínimo así reescalado dividido por dos. Su número es polinómico en $1/r$ por la restricción sobre $A$. Las derivadas de los términos deterministas tras el cambio de escala se acotan por $K$, y para cada $A,r$ fijos basta $m$ grande para que el fallo del truncamiento de los $Z_i$ de aquel cálculo tenga la probabilidad requerida. Se toma $K_1\ge1$ fijo antes de elegir la partición.

Sea $M$ entero suficientemente grande y $b=A^{-M}\le1/2$. Basta el caso $b\ge r$, ya que para $b<r$ podemos hacer $K r^4\ge1$. Análogamente basta $r$ suficientemente pequeño y $h<1$. A cada brecha $g_j=A_{1,j}(\tau_j)-A_{2,j}(\tau_j)$ le asignamos una división $l_j$. Si $g_j\le h$, ponemos $l_j=0$. Si $g_j>h$, sea $d_j$ la mayor potencia de dos que no supera $\min(1,g_j)$, y ponemos $l_j=b d_j^2$. Las divisiones no nulas son al menos $b r^2/4$. Partimos $[0,b]$ en los valores distintos de $0,l_1,l_2,b$. Hay a lo sumo tres intervalos. Para cada uno $[s,t]$ se tiene $t-s\ge3t/4\ge r^4$ y si $s>0$ también $s\ge r^4$.

Fijamos las dos paradas y las clases de las brechas, luego los exteriores de los intervalos en las dos primeras líneas de cada familia, incluidas todas las puntas de la partición, y todas las demás líneas. La desintegración es la de intervalos deterministas porque la elección de la parte y $D$ son del pasado. En el interior de estos tramos hay independencia condicional entre familias y entre tramos. Cada par es de puentes ordenados con su piso. Retenemos de la regularidad las restricciones sobre las puntas iniciales, finales e intermedias, y sólo las oscilaciones de una segunda línea que se indican a continuación.

### 3. Estimación tramo por tramo

Para $[s,t]$ como antes, $d=t-s$, se usan incrementos desde $s$ y dos tipos de prueba.

* Si $s\ge l_j$, conservamos la opción $v=0$ del supremo inicial. La contribución a partir de $s$ es la primera línea desde $s$, más $\xi_{1,j}(s)$. La brecha en $s$ es $\le K(h+\sqrt s)$. En efecto o bien $g_j\le h$, o bien $l_j\le s<b$ implica $g_j<2d_j\le 2A^{M/2}\sqrt s$. Se suman los desplazamientos hasta $s$.
* Si $s<l_j$, conservamos todas las opciones $v\ge s$ hasta $s+u$, $0\le u\le d$. Es la prueba de dos líneas en serie reiniciada en $s$, más $\xi_{2,j}(s)$. En $s$ la brecha es al menos
$$
       d_j-2K_1\sqrt{s}\ge (2+\log^2(2+\lceil1/r\rceil))K_1\sqrt d
$$
por $t\le l_j$ y $M$ suficientemente grande. Pedimos la oscilación de la segunda línea $\le K_1\sqrt d$.

En ambas situaciones las puntas de cada línea difieren a lo sumo en $K_1\sqrt d$ en el tramo. Los términos iniciales tienen módulos $\le K_1\sqrt s$. Por tanto la condición sobre los supremos requiere que las contribuciones reiniciadas sumen a lo sumo $h'=h+2K_1\sqrt s$ en todo el tramo. Para cada pareja en el segundo caso esa prueba es decreciente en la segunda línea con la primera fija. Se aplica (LibresArriba) de [puentes §3](manuscrito_campo.md#capitulo-148) con $n=\lceil1/r\rceil$, manteniendo fija la otra pareja, para reemplazar los dos puentes por libres a costa de un factor acotado. Si las dos parejas son del segundo tipo se hace sucesivamente. Aunque en ese capítulo se usaban factores polilogarítmicos, aquí (LibresArriba) vale para todo $K_1\ge1$. En efecto, con $\Lambda=\log(2+n)$ los dos costos de descondicionar en esa prueba se acotan por
$$
        (1-e^{-\Lambda^4 K_1^2})^{-1}
        (1-e^{-(2+\Lambda^2)\Lambda^2 K_1^2/2})^{-1}.
$$
El primero usa el margen vertical $\Lambda^2 K_1\sqrt d$ sobre la segunda curva y reflexión a varianza dos. El segundo usa las brechas de las puntas y reflexión de la diferencia a varianza cuatro.

Quedan exactamente las hipótesis de (ParYSerie) de [cuatro puentes](#capitulo-173). Tomando el mínimo con uno y usando $d\ge3t/4$, la probabilidad condicional en este tramo se acota por
$$
                   K\left(\frac{h^2+s}{h^2+t}\right)^2+C_p r^p .
$$
En efecto si $t\ge h^2$ se usa $(h')^4\le K(h^2+s)^2$ y si $t<h^2$ el cociente es al menos $1/2$. El producto telescopa hasta $K h^4/(h^2+b)^2\le K r^4$, con un error arbitrario, ya que los factores de probabilidad se pueden truncar en uno antes de agregar los errores. Integramos sobre los datos exteriores y sumamos sobre las partes disjuntas de $D$. Se agrega una sola vez la probabilidad de fallo de regularidad en las ventanas completas. Esto demuestra (DosParadas).

<a id="capitulo-175"></a>

## 175 · Dos diferencias en una celda que contiene un máximo aproximado

[Nota original](saltos/contacto.md) · [Índice](#índice-de-la-demostración)

### 1. El costo por celda

Mantenemos la convención de [dos paradas](#capitulo-174). Sean $P_j$ dos hojas parabólicas independientes del paisaje, de duraciones $a_j$, $j=1,2$. Se admite como hoja la traspuesta de un núcleo de futuro. Para esto usamos la simetría de [Dauvergne y Virág, proposición 14.1, (14.2)](https://arxiv.org/pdf/2104.08210#page=108), que permite intercambiar los argumentos sin cambiar sus signos. Sea
$$
         F_j(v)=\sup_x\{f_j(x)+P_j(x;v)\},\qquad
         E_j(v)=P_j(x_j;v),\qquad D_j=F_j-E_j ,
$$
donde $f_j$ tiene máximo real y todo su soporte efectivo está contenido en un compacto de $[x_j,\infty)$. Permitimos $-\infty$ y tomamos las envolventes semicontinuas superiores. Los datos son deterministas. Supongamos que las duraciones y sus inversas, los soportes, los $x_j$ y $z$ son de módulo $\le K_0$. Para $I=[z,z+l]$, $0<l\le K_1r^2$, se tiene
$$
 \begin{split}
  \mathbb P\big\{&D_1,D_2\text{ ambas no constantes en }I,\\
                 &\sup_I (F_1+F_2)
                   \ge\sup_{[z-1,z+1]}(F_1+F_2)-K_2r\big\}
                       \le K r^7 .
 \end{split}
 \tag{ContactoDoble}
$$
No se pide control de la oscilación inicial de los precios. Las constantes son polinómicas en $A$ para grados fijos de $K_0,K_1,K_2$. Podemos suponer $l\le1/4$ y $K_1 r^2\le1/4$, por la cota trivial si el segundo requisito falla.

### 2. Las dos brechas y la prueba hacia la izquierda

En cada hoja aplicamos (Emparedar) de [horizonte](manuscrito_campo.md#capitulo-147) en la ventana $[z-1,z+1]$, sin condicionar en el éxito y con independencia entre hojas. Precisamos la uniformidad. En unidades de duración uno los soportes y la ventana siguen acotados por $K$. El parámetro $D_0$ de [horizonte §3](manuscrito_campo.md#capitulo-147) puede tomarse múltiplo grande de ese radio más $A$, y $D$ múltiplo grande de $D_0$. El costo es $\le C_p r^p$ por las colas exponenciales allí usadas. Al volver a las unidades de cada hoja la varianza por unidad espacial sigue siendo dos y las derivas se multiplican por $a_j^{-1/3}$. Tenemos así
$$
             L_j\preceq E_j\preceq F_j\preceq U_j
$$
con los perfiles estacionarios de (ParHorizonte), derivas $\mp d_j$ y $0<d_j\le K$. El orden compara incrementos hacia la derecha. Por (HuecoHorizonte), que se conserva por ese mismo cambio de unidades, la brecha en $z$ es exponencial de parámetro $d_j$.

Para $H=K_3r$ fijo, la probabilidad de que ambas diferencias aumenten en $I$ y se cumpla
$$
      \sup_{0\le u\le1}\sum_{j=1,2}
                 [F_j(z-u)-F_j(z)]\le H
 \tag{Izquierda}
$$
es a lo sumo $K r^3$. En efecto deben aumentar ambos $U_j-L_j$. En cada hoja se paga $\le d_j(C\sqrt l+2d_j l)\le K r$ porque los incrementos futuros de la diferencia de los dos conductores deben superar la brecha. Se puede sustituir $F_j$ por $U_j$ en (Izquierda) para una condición necesaria. Se paga entonces $\le K r$ por reflexión para un browniano de varianza cuatro y deriva $-d_1-d_2$, como en [horizonte §4](manuscrito_campo.md#capitulo-147). Los tres ensayos necesarios con los horizontes son independientes por (HuecoHorizonte). Se suman los dos costos arbitrarios de fallo.

Finalmente, en toda la ventana de comparación, los dos $F_j$ tienen incrementos de módulo $<K_4r$ a distancias $\le K_1r^2$ salvo fallo arbitrario. Es consecuencia de la comparación de incrementos y reflexión browniana en intervalos solapados de largo $2K_1r^2$ para $L_j,U_j$. Se puede aumentar $K_1$ a uno si era menor. Esto no depende del tamaño efectivo de $l$.

### 3. Dos tiempos de aumento y el ensayo hacia la derecha

Fijamos $\varepsilon>0$. Pedimos $D_j(z+l)-D_j(z)>\varepsilon$ para $j=1,2$, los módulos estrictos del párrafo anterior y
$$
       \sup_{-1\le u\le1}\sum_{j=1,2}
                    [F_j(z+u)-F_j(z)]< H
 \tag{AmbosLados}
$$
con $K_3>K_2+2K_4$. Con los módulos, la condición de máximo en (ContactoDoble) implica la última prueba. Estas pruebas juntas son abiertas en la norma uniforme de los dos núcleos en compactos. Aproximamos las dos hojas de manera independiente por los $P_m$ de [traslaciones](manuscrito_transiciones.md#capitulo-137), trasladando el origen de las líneas ordenadas a $x_j$ y cambiando unidades según $a_j$. Por convergencia y apertura basta acotar el límite inferior de las probabilidades en estas aproximaciones.

Sea $\tau_j$ el primer aumento de tamaño $\varepsilon$ desde $z$ para la diferencia en la familia finita $j$, o infinito si no se llega en $I$. Son paradas en los pasados correspondientes. Escribimos $F_{j,m}$ para los supremos resultantes. Por (UltimaLinea) de [contacto §3](manuscrito_campo.md#capitulo-149), al alcanzar el nivel en $\tau_j$ el perfil tiene el mismo valor que el máximo que termina allí en la segunda línea. En particular
$$
             F_{j,m}(\tau_j+u)-F_{j,m}(\tau_j)\ge Z_j(u),
                 \qquad 0\le u\le1/2,
$$
con las series de [dos paradas](#capitulo-174) desde cada origen. Las coordenadas de salida son posteriores a todas las de entrada para $m$ suficientemente grande. Usamos (AmbosLados) a $u$ y los dos módulos tanto en los puntos $\tau_j,\ z$ como en $\tau_j+u,\ z+u$. Resulta necesario
$$
                     \sup_{0\le u\le1/2}[Z_1(u)+Z_2(u)]
                                                   \le H+4K_4r .
$$
No se exigió que las dos paradas fuesen iguales.

El evento $D_*$ de paradas finitas y (Izquierda) en los perfiles finitos se lee en los dos pasados detenidos. Redondeamos las paradas hacia arriba en particiones diádicas de $I$. Sigue siendo un evento de los pasados redondeados. Por continuidad uniforme de las líneas en los compactos, el último ensayo implica el de (DosParadas) desde los tiempos redondeados para toda partición suficientemente fina, con el umbral aumentado en $r$. Por Fatou y la uniformidad en las listas la probabilidad de las pruebas abiertas en las familias finitas es a lo sumo
$$
                       K r^4\,\mathbb P_m(D_*)+C_p r^p.
$$
Para el límite superior de $\mathbb P_m(D_*)$ usamos (Izquierda) y los dos aumentos $\ge\varepsilon$, que son condiciones cerradas. En el límite su probabilidad se acota por $K r^3$ según §2 porque $\varepsilon>0$. Elegimos $p>7$ en los fallos globales. Al hacer $\varepsilon\downarrow0$, las diferencias son no decrecientes por la desigualdad cuadrangular y obtenemos (ContactoDoble).

<a id="capitulo-176"></a>

## 176 · Cuatro consultas en los mismos cortes

[Nota original](saltos/cortes.md) · [Índice](#índice-de-la-demostración)

### 1. Unidades y datos

Trabajamos a densidad fija bajo (CU) en un compacto interior de pendientes, con las unidades y los parámetros $c,\sigma,\tau,L_T$ de [campo](manuscrito_campo.md#capitulo-156) en la pendiente base. Por [aplicación](manuscrito_forma.md#capitulo-103) se puede usar todo compacto de pendientes interiores con $0<c<1$. Para el resto de esta nota $r=2^{-j}$ pequeño es un parámetro de resolución, distinto de la pendiente. Tomamos
$$
                A=r^{-\alpha},\qquad L_T\ge r^{-1000}.
 \tag{Resolucion}
$$
El exponente $\alpha>0$ es fijo y suficientemente pequeño. Los factores $K$ significan constantes $\le C A^C$ cuyos grados se eligen independientemente de $\alpha$ para $0<\alpha\le1$. En un número finito de restricciones $K r^\beta\le1$ con $\beta>0$ fijo se toma $\alpha$ pequeño al final y luego $r$ pequeño. En particular $A\ge 1+\log(1/r)$. El tiempo físico $T$ crece más rápidamente que cualquier potencia de $1/r$ en este rango.

En tiempo $u\in[0,1]$ la fila $i$ tiene coordenada $x=(i-cTu)/(\tau T^{2/3})$. En la losa fresca tomamos dos entradas deterministas $f,g$ en el mismo conjunto finito no vacío de la red a tiempo cero, con precios en unidades centradas, y dos destinos $a<b$ de la red a tiempo uno. Todos están en $[-A,A]$ y $b-a\ge 1/A$. Los precios son reales arbitrarios, restando en cada entrada su máximo. A la entrada se suma el premio centrado por $+\rho(i_{\rm fin}-i_{\rm ini})-v(\rho)T$ y dividido por $\sigma T^{1/3}$, con $-\infty$ sin acceso. Comparamos las cuatro consultas con las del paisaje con exactamente esas posiciones e iguales precios, conservando la entrada sólo en la lista dada.

Sea $\mathcal D$ la malla de $[0,1]$ de paso $r^{30}$. Para cada una de las cuatro consultas consideramos las trayectorias de pérdida a lo sumo $r^{100}$ en OSBD. En la referencia, en un corte $u$ interior, para la entrada $f$ y el destino $b$ por ejemplo, consideramos todas las posiciones de déficit $\le 10r^{100}$ en
$$
      z\longmapsto
           \max_x\{f(x)+\mathcal L(x,0;z,u)\}
                            +\mathcal L(z,u;b,1).
$$
El supremo sobre $z$ es el precio de la consulta. Para la entrada $g$ o el destino $a$ hacemos los reemplazos correspondientes.

Bajo (Resolucion) hay un acoplamiento con las siguientes propiedades salvo probabilidad $\le C r^\alpha$.

1. Las cuatro consultas tienen acceso y cada valor difiere de su análogo continuo en a lo sumo $r^{200}$. Las trayectorias discretas indicadas están en radio $K$, tienen premio centrado en todo subintervalo $\ge-K$ en las unidades del total y módulo transversal $\le K(|u-v|+1/T)^{1/3}$.
2. Para cada consulta y todo $u\in\mathcal D\cap[1/4,1-A^{-20}]$ las posiciones discretas de todas esas trayectorias y las de déficit indicado en la referencia, tomadas **juntas**, tienen diámetro $\le r^{12}$.
3. En la referencia, dadas geodésicas óptimas de las consultas, todas sus posiciones en $\mathcal D$ están en radio $K$. Sus desplazamientos entre puntos de $\mathcal D$ son $\le K|u-v|^{2/3}$. Para cualquier radio prefijado $K_0$ del mismo tipo, simultáneamente en $u<v$ de $\mathcal D$ y $|x|,|y|\le K_0$,
$$
      \left|\mathcal L(x,u;y,v)+\frac{(y-x)^2}{v-u}\right|
                          \le K (v-u)^{1/3}.
 \tag{ParabolaEnCortes}
$$
La geodésica se puede interpretar sólo por sus igualdades de composición en la malla. No se requiere ningún control cuantitativo de su unicidad entre cortes.

### 2. Tramos de OSBD

Aplicamos (PaisajeConTasa) y usamos $H^+$ solamente en acceso. La primera comparación es entre supremos en las mismas listas finitas. El precio en cada consulta es $\ge-C A^2$ por un origen de precio cero y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) con $D=C A$, salvo fallo $Ce^{-dA^3}$. Todas las entradas son no positivas. Pedimos $V\le A$ en (Trayecto) de [coronas](manuscrito_equilibrio.md#capitulo-11), con fallo $\le C/A$. Esto basta para la primera propiedad, como en [caminos §3](manuscrito_aire.md#capitulo-126). Precisamos el grado en el módulo. En el tramo entero, desde la punta final, la cota superior $C A(1+A)^{1/20}-k\,\operatorname{osc}x$ y el piso $-C A^2-1$ acotan todas las posiciones por $C' A^2$. En un subtramo, restar los techos de los dos complementos desde sus extremos exteriores da un piso $-C'' A^2$ en las unidades del total. Volviendo a aplicar (Trayecto) allí queda el módulo con constante $\le C''' A^2$. Todo esto vale también en los dos lados de cada actualización.

### 3. Tramos del paisaje

Por (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con $D=C A$ en las unidades propias de cada franja de duración $w=u,1-u$ para $u$ interior de la malla, un precio conectado con una de las puntas de radio $A$ y con $z$ queda acotado superiormente por
$$
      C' A^2 w^{1/3}
        +D w^{-1/3}\big(A-k(|z|-A)\big) .
$$
La unión de $O(r^{-30})$ fallos exponenciales en $A^3$ cuesta $O(r^2)$ para $\alpha$ fijo. Con el piso en la duración completa, todos los puntos de déficit $\le1$ quedan en radio $C A$, con $C$ suficientemente grande, también a los tiempos muy próximos a las puntas.

Para (ParabolaEnCortes) se escala cada duración a uno, y se divide la caja espacial en intervalos unitarios en esas unidades. En cada pareja de intervalos se usa la invariancia del núcleo corregido por la parábola bajo traslaciones separadas de las dos coordenadas, por estacionariedad y cizalla de [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309#page=54). En la caja unidad se aplican (TechoRecta) y (PisoCaja) con $D=C A$. La unión es de tamaño polinómico en $1/r$ aun sumando sobre los dos tiempos, por lo que basta el mismo costo. Se puede incluir al menos el radio de posiciones ya localizado.

Consideremos un intervalo diádico de largo $w$ en la malla con punto medio también allí. Por igualdad de composición, si las posiciones inicial, media y final son $x,z,y$, se tiene
$$
        4(z-(x+y)/2)^2/w\le K w^{1/3}
$$
al restar las tres parábolas. Así los desplazamientos en un hijo están acotados por la mitad del desplazamiento en el padre más $K w^{2/3}$. Tras dividir por la longitud a la potencia $2/3$ hay contracción $2^{-1/3}$ sobre el término del padre. Desde el desplazamiento inicial de módulo $\le2A$ se obtiene el control diádico. Se suman a lo sumo dos piezas por nivel para el desplazamiento entre dos puntos cualesquiera de la malla.

### 4. Comparar todos los candidatos

Para cada tiempo de la segunda propiedad, la duración final $w=1-u$ es $\ge A^{-20}$. En los radios localizados, (PaisajeConTasa) se aplica a las dos franjas. Cada trayectoria discreta admitida aporta a la referencia una posición de déficit $\le r^{100}+3r^{200}$, porque basta mayorar el premio de cada tramo por el óptimo con sus puntas y comparar los precios. Se conserva el mismo origen de la lista.

Para acotar el diámetro en la referencia usamos la sección final independiente del perfil hasta $u$. Tras trasladar el destino a cero y escalar $w$ a uno es una primera línea parabólica, posiblemente reflejada. El radio de los candidatos queda acotado por $K$ en esas unidades y el déficit permitido es $\le K r^{100}$. La separación $r^{12}$ se conserva como minorante al reescalar. Se divide la ventana por huecos de largo $r^{12}/3$ sobre una red del mismo paso. Si existen dos puntos de la referencia de separación $>r^{12}$ y déficit permitido, los máximos a ambos lados de algún hueco difieren en módulo a lo sumo en ese déficit. Por (DosZonas) de [maximizador §3](manuscrito_aire.md#capitulo-123) condicional en el perfil anterior, el costo sobre todos los huecos es a lo sumo
$$
                   K r^{-12}(K+r^{-6}) r^{100}\le K' r^{82}.
$$
Usamos radios deterministas y no condicionamos en el evento de localización. La unión sobre cortes y consultas cuesta $\le K r^{52}$. Ajustando $\alpha$ como en §1 queda el error total anunciado.

<a id="capitulo-177"></a>

## 177 · Un intercambio que detecta dos diferencias estrictas

[Nota original](saltos/intercambio.md) · [Índice](#índice-de-la-demostración)

### 1. Prueba condicional en la losa de OSBD

Usamos los datos, normalizaciones y (Resolucion) de [cuatro consultas](#capitulo-176). Sean $F(a),F(b)$ los valores de OSBD desde $f$ y $G(a),G(b)$ los de $g$. Elegimos las trayectorias inferiores. Llamamos exteriores a las consultas $g\to a$ y $f\to b$, e interiores a $g\to b$ y $f\to a$. Sea $E$ el suceso de acceso para las cuatro, con las condiciones siguientes.

* Los exteriores son estrictamente ordenados en ese orden en toda la losa, incluidas las posiciones laterales en las marcas. Para cada entrada los dos elegidos comparten su prefijo hasta tiempo $1/2$.
* Se cumple
$$
                 0\le F(b)+G(a)-F(a)-G(b)\le r^{100}.
$$
Para algún $\alpha>0$ suficientemente pequeño, con $A=r^{-\alpha}$,
$$
                           \mathbb P(E)\le C r^\alpha .
 \tag{Intercambio}
$$
Las constantes son uniformes en todos los precios permitidos. En particular se puede condicionar en precios aleatorios dados antes de la losa. Se permite igualdad en el umbral inferior y no se pide que $f-g$ sea monótona. Se trata de una versión cuantitativa del hecho condicional de [saltos §2 del tomo II](manuscrito_paisaje.md#capitulo-41).

### 2. Disjunción de los exteriores en los relojes originales

Sea $d=r^3$. En cada intervalo prefijado de la malla de paso $d$ prohibimos que los exteriores estén estrictamente ordenados y a distancia $\le r^7$ **todo el tramo**, con premio centrado de tránsito del derecho $\ge -C A^2$ en ese tramo en unidades del total. Usamos $C$ suficientemente grande para [cuatro consultas §2](#capitulo-176). El costo de todas estas exclusiones es $\le C r^2$.

En efecto fijamos el destino izquierdo y aplicamos [estabilidad §3](manuscrito_equilibrio.md#capitulo-10) a su elegido desde $g$. Especificada la lista completa de cobros del elegido, su elección después de reinsertar la lista por Mecke es decreciente en el fondo de Poisson. La existencia del tramo rival a la derecha, con las restricciones dichas sin usar los cobros especificados, es creciente. Se permite ignorar marcas verticales añadidas y la restricción de premio se refiere al peso efectivo de un testigo. La disjunción de posiciones garantiza que no se comparte ningún cobro. Por Harris y la integración de las listas basta acotar uniformemente la probabilidad de un testigo en un Poisson fresco frente a una trayectoria izquierda ya fijada. Al haber un solo destino de consulta para el izquierdo, la integral de las probabilidades de elección es a lo sumo uno.

Dividimos el intervalo en $m=\lfloor c_* r^3(r^7)^{-3/2}\rfloor$ pasos iguales, de duración física $s=dT/m$. En cada corte el rival está en un intervalo especificado desde la izquierda de longitud $\le 2\tau r^7 T^{2/3}+2$. Para $c_*>0$ fijo suficientemente pequeño esto es $\le\delta s^{2/3}$ para la $\delta$ de (PasoNegativo) de [coalescencia](manuscrito_equilibrio.md#capitulo-8), y $s$ supera el umbral por (Resolucion). Se permite cualquier posición relativa entre intervalos consecutivos. Acotando cada paso por su máximo, la independencia de las losas y (PasoNegativo) dan el costo
$$
                   \exp\{C' A^2(m/d)^{1/3}-\kappa m\}.
$$
Se tiene $m\asymp r^{-15/2}$ y el primer término del exponente es $O(A^2 r^{-7/2})$. La unión sobre $r^{-3}$ intervalos da lo afirmado.

### 3. El tiempo de cruce

Trabajamos con el éxito de [cuatro consultas](#capitulo-176) y las exclusiones del §2. En $E$ los interiores a tiempo $1/2$ están en orden inverso al de sus destinos. Como se avanza a lo sumo una fila en una marca y no hay marcas simultáneas en distintas filas, tienen un encuentro en un tiempo $s_*\in[1/2,1)$. Intercambiando en ese punto se producen dos candidatos para los exteriores. Cada uno tiene pérdida $\le r^{100}$, porque se conserva la suma de los premios y ninguna pérdida es negativa. Se puede tomar el encuentro en un intervalo abierto libre de saltos de las dos trayectorias. Además
$$
             1/A\le b-a\le 2C A^2(1-s_*+1/T)^{1/3},
$$
así que $1-s_*\ge c_0 A^{-9}$.

Denotemos por $p(u),q(u)$ las posiciones de dos geodésicas óptimas del paisaje en las consultas exteriores en el orden $g\to a,f\to b$. En cada corte fino $u\in[1/4,1-A^{-20}]\cap\mathcal D$ el exterior discreto correspondiente está a distancia $\le r^{12}$ de su posición de referencia y lo mismo vale para el candidato por intercambio. En particular el interior $g\to b$ está a distancia $\le r^{12}$ de $p(u)$ antes del encuentro y de $q(u)$ después. El otro interior cumple la relación inversa.

Sea $j$ tal que $jd\le s_*<(j+1)d$. Definimos
$$
        L=(j-3)d,\qquad R=(j+4)d .
$$
Ambos y los intervalos inmediatos están en la ventana de tiempos del párrafo anterior, pues $\alpha$ es pequeño. En el punto fino inmediatamente anterior al encuentro, los interiores están a distancia mutua $\le C A^2 r^{10}$ por el módulo discreto hasta el encuentro. Por el módulo de exponente $2/3$ en la malla para las geodésicas del paisaje, las cuatro posiciones
$$
                           p(L),q(L),p(R),q(R)
$$
tienen diámetro $\le K r^2$. Se usa aquí que el corte fino anterior dista a lo sumo $r^{30}$ del encuentro.

### 4. Imposibilidad de una diferencia plana

Sea $F_L,G_L$ el par de perfiles del paisaje desde $f,g$ hasta $L$, y sean
$$
          B_a(v)=\mathcal L(v,R;a,1),\qquad
          B_b(v)=\mathcal L(v,R;b,1).
$$
Afirmamos que
$$
 \begin{aligned}
        (F_L-G_L)(p(L))&\ne (F_L-G_L)(q(L)),\\
        (B_b-B_a)(p(R))&\ne (B_b-B_a)(q(R)).
 \end{aligned}
 \tag{DosDiferencias}
$$
Supongamos primero igualdad en la primera línea. Conservando los sufijos de las dos geodésicas exteriores desde $L$ se intercambian las entradas y se toman los mejores prefijos para ellas hasta las respectivas posiciones de corte. La suma de los dos precios sigue siendo la suma óptima **exterior** del paisaje. Por la comparación de valores con OSBD y la cota inferior cero del §1, la suma óptima interior del paisaje excede esta suma en a lo sumo $4r^{200}$. Por tanto cada candidato interior tiene déficit $\le4r^{200}$.

En el intervalo $[(j-2)d,(j-1)d]$ en cada corte fino, el candidato del paisaje para $g\to b$ está en $q(u)$ porque usa ese sufijo. El óptimo discreto para $g\to b$ queda a distancia $\le r^{12}$ de él por [cuatro consultas §1](#capitulo-176), y también de $p(u)$ por el intercambio discreto anterior a $s_*$. Así $|p(u)-q(u)|\le 2r^{12}$ en esos cortes. Luego la distancia entre los exteriores de OSBD es $\le4r^{12}$ en ellos y $\le4r^{12}+C A^2 r^{10}\le r^7$ en todo el intervalo, por el módulo discreto. Esto incluye los dos lados de los saltos y contradice el §2.

Si hay igualdad en la segunda línea, se conservan los prefijos exteriores hasta $R$ y se intercambian los destinos con los mejores sufijos. Ahora el candidato del paisaje para $g\to b$ usa $p(u)$ en el intervalo $[(j+2)d,(j+3)d]$ mientras que el óptimo discreto pasa cerca de $q(u)$ por el intercambio discreto posterior al encuentro. La misma contradicción prueba (DosDiferencias). Este paso permite ensayar las desigualdades en los dos tiempos **gruesos** prefijados por $j$. No se paga por una búsqueda de dos cortes finos donde las trayectorias estén separadas.


### 5. El máximo que acompaña las diferencias

Sea $x_0$ el menor origen permitido y $E_0(v)=\mathcal L(x_0,0;v,L)$. Por la primera desigualdad de (DosDiferencias), en cualquier intervalo que contenga las cuatro posiciones del §3 es no constante al menos una de $F_L-E_0$ y $G_L-E_0$. La otra cara tendrá siempre como diferencia $B_b-B_a$. Es necesario garantizar la condición de máximo con la **misma** primera entrada cuya diferencia cambia.

Cubrimos el radio de las posiciones por intervalos deterministas $I=[z,z+l]$ de longitud $l=K_1 r^2$ y paso $l/2$, eligiendo $K_1$ para que alguno contenga las cuatro posiciones. Se puede hacer con $\le K r^{-2}$ intervalos. Para $P(v;w)=\mathcal L(v,L;w,R)$ se tiene
$$
    |P(v;w)|\le K r\quad(v,w\in I),\qquad
    P(v;v)\ge-K r\quad(|v-z|\le1)
$$
por (ParabolaEnCortes), ya que $R-L=7r^3$. Se incluyó el radio ampliado por dos en esa prueba. Además, en todos los intervalos de todas las consultas gruesas, salvo fallo $\le C r^2$, $B_b$ tiene oscilación $\le K r$ en $I$. Esto sigue de [contacto §2](#capitulo-175) para el perfil de una sola punta, con $1-R\ge A^{-20}$, tomando el costo de fallo arbitrario antes de la unión. Sólo se hacen consultas con $1/4\le L<R\le1-A^{-20}$.

Llamemos $M_{i,y}$ al valor del paisaje desde la entrada $i$ al destino $y$. Por la geodésica exterior hacia $b$ se tiene
$$
                M_{f,b}\le F_L(q(L))+B_b(q(L))+K r .
$$
Para $g$ formamos los dos candidatos interiores con los prefijos exteriores hasta $L$ y los sufijos exteriores desde $R$ intercambiados. Se cambian los dos precios intermedios por $P(p(L);q(R))$ y $P(q(L);p(R))$. La suma obtenida difiere de $M_{f,b}+M_{g,a}$ en a lo sumo $K r$. De nuevo $M_{g,b}+M_{f,a}\le M_{f,b}+M_{g,a}+4r^{200}$. Como cada pérdida es no negativa, se tiene también
$$
                M_{g,b}\le G_L(p(L))+B_b(p(L))+K r .
$$
En la otra dirección, para cada $v\in[z-1,z+1]$ se puede usar $P(v;v)$ para la consulta hacia $b$ desde cualquiera de las dos entradas. Así para $J=F_L$ y para $J=G_L$ se cumple
$$
          \sup_I(J+B_b)\ge\sup_{[z-1,z+1]}(J+B_b)-K r .
$$

Para cada $j,I$ prefijados, las hojas de $[0,L]$ y $[R,1]$ son independientes. Se aplica (ContactoDoble) de [contacto](#capitulo-175) con la segunda hoja traspuesta, entradas $f$ o $g$ y la puntual en $b$, y referencias puntuales en $x_0,a$. Se olvida el resto de las condiciones que llevaron al ensayo. El costo sobre todas las posibilidades es
$$
                        2\,r^{-3}\,K r^{-2}\,K' r^7\le K''r^2 .
$$
Sumando las excepciones y eligiendo $\alpha$ suficientemente pequeño para las restricciones polinómicas finitas se obtiene (Intercambio). La prueba sólo importa de la referencia los precios de un camino. El descarte de dos caminos cercanos sin contactos se hizo con el conjunto original de cobros de OSBD.

<a id="capitulo-178"></a>

## 178 · Una prueba de costo fijo en dos franjas de OSBD

[Nota original](saltos/anillo.md) · [Índice](#índice-de-la-demostración)

### 1. El ensayo

Suponemos (CU) con pendiente $\rho$ en un compacto interior y usamos $c,\tau,\sigma$ como en [cuatro consultas](#capitulo-176). El ensayo se realiza en una escala temporal $S$. En torno a un centro determinista de fila real $x_*$ y tiempo $s_*$ usamos la coordenada
$$
           x=\frac{i-x_*-c(t-s_*)}{\tau S^{2/3}},
                   \qquad u=(t-s_*)/S .
$$
Se redondea a la fila más próxima con una convención fija. Los premios se centran en sentido físico por $+\rho\Delta i-v(\rho)\Delta t$ y se dividen por $\sigma S^{1/3}$. Se trabaja en las franjas temporales en coordenada $u$
$$
             [-1,-\lambda^3],\qquad [\lambda^3,1],
                  \qquad 0<\lambda<1/2.
$$
La primera se lee en sentido directo y la segunda desde la punta final hacia atrás, con los premios tal como son en los relojes originales. Sean $D=\lambda^{-\zeta}$ y $I=[-2D\lambda^2,2D\lambda^2]$ para cierto $\zeta>0$ pequeño.

En cada una de las dos fronteras exteriores $u=\pm1$ se dan precios deterministas reales sobre una lista no vacía de filas en $[-D,D]$. Denotamos por $F_1,F_2$ los máximos desde esos precios en las respectivas fronteras interiores. Escribimos $F_j(v)$ para el valor en la fila de coordenada $v$ redondeada, y permitimos también consultar el valor en una fila dada de la red. En esta última convención la coordenada exacta de la fila es su argumento. Además, en cada franja tomamos como entrada auxiliar única la fila de coordenada $-D-1$ redondeada.

En una franja pedimos acceso y que estén disjuntas en posiciones, incluyendo ambos lados de las marcas, las dos trayectorias siguientes. Se piden en el orden indicado y los desempates toman el mínimo y el máximo punto a punto entre los óptimos respectivos.

1. La inferior desde la entrada auxiliar hasta el extremo izquierdo de $I$ redondeado.
2. La superior desde los precios dados hasta el extremo derecho de $I$ redondeado.

El ensayo completo pide ambos pares disjuntos y la condición
$$
       \sup_{v\in I} F_1(v)+\sup_{w\in I} F_2(w)
                 \ \ge\ \sup_{|v|\le2}(F_1(v)+F_2(v))-D\lambda .
 \tag{ComparacionCentral}
$$
Se exige que los dos supremos de la izquierda sean finitos. El ensayo se lee sólo en las dos franjas, con los precios de sus fronteras exteriores dados. Para todo $\epsilon>0$ fijo, se puede tomar $\zeta>0$ suficientemente pequeño y luego $\lambda$ suficientemente pequeño para tener
$$
           \mathbb P\{\text{ensayo completo}\}\le\lambda^{7-\epsilon}
              \qquad(S\ge S_0(\lambda)).
 \tag{Anillo}
$$
La cota y el umbral son uniformes en precios, listas, pendiente y fase de redondeo. El umbral puede depender de los otros parámetros ya fijados. Se puede condicionar en datos exteriores que mantengan fresca la ley de los relojes de las franjas.

### 2. Paso cualitativo a la referencia a razón fija

Fijamos $\lambda,\zeta$ con $4D\lambda^2<1/4$. Consideramos sucesiones de datos con $S\to\infty$. Extraemos pendiente convergente y restamos en cada entrada el máximo de los precios. Dejamos aparte la semilla auxiliar de precio cero de cada franja cuya posición converge a $-D-1$. Para las entradas dadas tomamos límites de los hipógrafos en $[-D,D]\times[-\infty,0]$, añadiendo la base completa a nivel $-\infty$ y usando compactificación en altura. Por compacidad de los cerrados podemos hacerlo por subsucesiones simultáneas. Los límites corresponden a precios semicontinuos superiores con máximo cero. Al sumarlos a núcleos continuos, la evaluación del máximo es continua en esta convergencia y en la uniforme de núcleos en el compacto, también uniformemente sobre los destinos en un compacto. En efecto se puede truncar muy por debajo del nivel realizable desde el mejor precio, para un radio acotado en norma de los núcleos.

Por (Paisaje) de [OSBD](manuscrito_paisaje.md#capitulo-31) y la independencia de las franjas se obtienen los perfiles límite de dos hojas parabólicas independientes de duración $1-\lambda^3$. El segundo núcleo se traspone, operación que conserva la ley en la referencia por [Dauvergne y Virág, (14.1) y (14.2)](https://arxiv.org/pdf/2104.08210#page=108). No se emplea inversión en ley de una losa de OSBD. Hay acceso simultáneo en las cajas de esta comparación con probabilidad que tiende a uno, por el cono de Poisson en direcciones interiores. Se pueden reemplazar los redondeos por interpolaciones continuas al costo de un error uniforme que tiende a cero en probabilidad. En particular la desigualdad (ComparacionCentral) se hereda en el límite conjunto con el indicador del ensayo cuando ese indicador vale uno.

Extraemos también un límite conjunto de las cuatro trayectorias elegidas en el ensayo. Detallamos los hechos que se usan. En acceso, sus premios centrados de tránsito están acotados inferiormente en probabilidad por el competidor de precio inicial cero. Esto vale en las dos orientaciones. El módulo de [cuatro consultas §2](#capitulo-176) se obtiene aquí con una constante ajustada en probabilidad a $\lambda,\zeta$ fijos, aplicando (Trayecto) con los dos extremos en compactos. Se tienen ajuste tras interpolación y premios inferiores ajustados en cada intervalo interior determinista. Las curvas límite son geodésicas óptimas para las entradas límite. Se extrae junto con cada curva el precio de su origen, ajustado por el control de los premios y el competidor. Ese precio en el límite es a lo sumo el de la entrada límite en el origen límite. Por composición en cualquier partición racional, la suma de los premios de los tramos más el precio límite del origen alcanza ya el máximo. Por ello el precio no puede mejorar y la curva cumple las igualdades en todas las particiones, por continuidad. Es el argumento de [saltos §2 del tomo II](manuscrito_paisaje.md#capitulo-41), que vale para el transpuesto al leer los mismos premios en orden inverso. Los fallos de acceso se pueden completar arbitrariamente.

Para las dos entradas de cada franja, auxiliar y dada, y ambos extremos prefijados de $I$ hay unicidad de las geodésicas óptimas en el límite, casi seguramente. En efecto en cada corte racional interior se usa la sección de destino fijo independiente del perfil anterior y (DosZonas) de [maximizador §3](manuscrito_aire.md#capitulo-123) para excluir empates entre intervalos racionales separados, agotando por compactos. La continuidad fija toda la curva, incluido su origen. Esta afirmación es para las cuatro consultas fijas por franja.

### 3. Lo que impone la disjunción

Sean $F_j^*$ los supremos límite y $E_j^*$ los precios puntuales de las entradas auxiliares en el límite. Si $F_j^*-E_j^*$ es constante en $I$, los óptimos desde el perfil dado al extremo izquierdo y desde la entrada auxiliar al extremo derecho deben encontrarse en un tiempo interior. Sus orígenes están estrictamente ordenados, con separación al menos uno, en orden inverso al de los destinos. Intercambiar en ese encuentro conserva la suma. La igualdad de las diferencias en las puntas implica que cada nueva curva es óptima para su consulta. Por unicidad, son las dos curvas límite de la pareja solicitada. Por tanto estas últimas se encuentran en un tiempo interior.

Por [Dauvergne, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802), en el paisaje ese encuentro incluye un intervalo de coincidencia de longitud positiva. Este hecho es simultáneo en las geodésicas y se aplica en cada franja. Tal coincidencia es imposible casi seguramente si el indicador del ensayo en el límite vale uno. Para verlo fijamos cualquier subintervalo racional cerrado interior no degenerado y un piso $-H$ de premio en él en las unidades del total para el camino derecho. En OSBD el izquierdo es el elegido inferior desde la semilla dada. La probabilidad de disjunción con distancia en todo ese intervalo menor que $h$ y con el piso se hace arbitrariamente pequeña al bajar $h$ después de hacer crecer $S$, por (SinParCercano) de [estabilidad §3](manuscrito_equilibrio.md#capitulo-10). Sirve en las dos orientaciones. Se puede pagar el fallo del piso por separado con probabilidad pequeña tomando $H$ grande, por §2. Pasando por el abierto de distancia uniforme menor que $h$ con indicador uno, con margen para las interpolaciones, y tomando la unión numerable sobre los intervalos se obtiene la exclusión.

Así el indicador uno exige las dos diferencias no constantes a la vez, aun cuando los valores originales fueran enteros antes del centrado. Es esencial usar el precio de la entrada derecha también en (ComparacionCentral). La semilla auxiliar da el segundo óptimo para probar la variación.

### 4. Exponentes

En la referencia se puede sustituir el lado izquierdo de (ComparacionCentral) por el máximo de la suma en $I$ con un error $\le K\lambda$ salvo fallo $C\lambda^{10}$. Se usa el módulo de $F_2^*$ en $I$ de [contacto §2](#capitulo-175). Aquí $K$ es polinómico en $D$ con grados fijos, tomando $r=\lambda$, $A=D$ en esa nota. El intervalo de comparación de radio uno desde el extremo izquierdo de $I$ está contenido en $[-2,2]$. Aplicamos (ContactoDoble) con referencias $-D-1$ y precios dados en los límites. La probabilidad límite del indicador uno es $\le C D^C\lambda^7+C\lambda^{10}$, uniformemente. Se trata de una afirmación sobre cada límite conjunto, sin pasar por continuidad del evento de constancia.

Tomamos $\zeta$ suficientemente pequeño en función de $\epsilon$ y de esos grados. Para todo $\lambda$ suficientemente pequeño la cota es menor que $\lambda^{7-\epsilon}/2$. Como se pudo extraer desde cualquier sucesión, para ese $\lambda$ basta $S$ grande uniformemente en los datos, como afirma (Anillo).

<a id="capitulo-179"></a>

## 179 · Posiciones y premios en escalas alrededor de un punto

[Nota original](saltos/radios.md) · [Índice](#índice-de-la-demostración)

### 1. Régimen de tamaños y un módulo preliminar

Mantenemos las convenciones de [anillo](#capitulo-178). Tomemos
$$
   \lambda=2^{-J},\quad r=\lambda^m,\quad T\ge r^{-100},\quad
           0<a<1/10,\qquad R=\tau T^{2/3},\quad B=\sigma T^{1/3},
$$
con $J,m$ enteros positivos, $J$ fijo y $m$ grande. Aquí $a$ es un exponente de margen. Las trayectorias de interés son **todos** los óptimos entre sus propias puntas en $[0,T]$, con $|i(0)|,|i(T)-cT|\le r^{-a}R$. Usamos $X(t)=i(t)-ct$ y ambas posiciones laterales. Salvo probabilidad $\le C_p r^p$ para cada $p$ fijo,
$$
     \sup |X|\le C r^{-a}R,\qquad
     |X(t)-X(t')|\le C r^{-a}R
                    (|t-t'|/T+r^3)^{2/3} .
 \tag{ModuloPreliminar}
$$
Las constantes de probabilidad pueden depender de $a,p$.

Para la primera cota usamos (Tubo) de [anticoncentración §1](manuscrito_equilibrio.md#capitulo-6) a dirección corregida entre parejas de celdas de longitud $R$ en los extremos. Para cada pareja se aplican el acceso y el tubo de radio $C r^{-a}R$ al par de puntas mínimas y al de máximas. Los óptimos extremos inferior y superior encierran **todo** óptimo de cualquier pareja entre ellos por mínimo y máximo. En efecto el mínimo con el inferior es todavía óptimo entre las puntas mínimas y por ello no puede quedar debajo del inferior. El argumento con el superior es igual. La cantidad de parejas es polinómica en $1/r$. Los cambios de dirección son $O(r^{-a}T^{-1/3})$ y las pendientes requeridas quedan en una ampliación interior fija.

En todos los intervalos diádicos de $[0,T]$ hasta duración $r^3 T$ inclusive, repetimos el argumento en el radio de la primera cota, con celdas de longitud $\tau w^{2/3}$ a duración $w$. Los cambios de dirección son ahora $O(r^{-3-a}T^{-1/3})$ y $r^{-a}=o(w^{1/3})$. El costo de la unión sigue siendo rápido en $r$ al usar órdenes suficientes en (Tubo). Resulta que cada trozo de óptimo difiere de su cuerda en a lo sumo $C r^{-a} w^{2/3}$ en filas. En los puntos diádicos se concluye como al final de [cuatro consultas §3](#capitulo-176), por la contracción $2^{-1/3}$. En cada último intervalo se usa además la cota de distancia a su cuerda en todos los tiempos. Esto da (ModuloPreliminar).

### 2. Precios alrededor de un centro fijo

Sea $(x_*,s_*)$ un centro determinista con
$$
     |x_*-cs_*|\le C_0 r^{-a}R,\quad
          [s_*-S_{l_0},s_*+S_{l_0}]\subset[0,T],
$$
donde
$$
    N=3Jm,\quad l_0=\lceil 2a Jm\rceil,\quad
       S_l=2^{-l}T,\quad W_l=\tau S_l^{2/3},\quad B_l=\sigma S_l^{1/3}
                    \qquad(l_0\le l\le N).
$$
Escribimos $Y=i-x_*-c(t-s_*)$, en filas. Para $l<N$ usamos los dos tramos de distancias a $s_*$ entre $S_{l+1}$ y $S_l$, uno a cada lado. Para $l=N$ usamos el tramo central $[s_*-S_N,s_*+S_N]$. Separamos el término de forma de cada precio con la función
$$
       \Psi_w(h)=w\left[g(c+h/w)+\rho(c+h/w)-v(\rho)\right]
$$
para duración $w$ y desplazamiento transversal $h$ en filas en sentido físico. Por (CU) la función de la dirección dentro de los corchetes tiene máximo cero en $c$, es uniformemente cóncava en la ampliación interior y su derivada es Lipschitz allí. En particular $\Psi_w(h)\le0$ y $|\Psi_w(h)|\le C h^2/w$.

Fijemos $0<\xi<1/10$. Hay variables $U_l\ge1$ independientes en $l$, con todos los momentos uniformemente acotados, tales que fuera de un suceso de probabilidad $\le C_p r^p$ para todo $p$ fijo, en cada tramo de índice $l$ y para todos los pares con $|Y|,|Y'|\le r^{-4} W_l$ hay acceso y
$$
       |\mathcal H-\Psi_w(Y'-Y)|
          \le B_l U_l\big(1+|Y|/W_l+|Y'|/W_l\big)^\xi .
 \tag{SustraerForma}
$$
Se escribe $\mathcal H$ para el precio óptimo centrado sin normalizar. La constante de cada momento puede depender de $\xi$.

En efecto dividimos ambas fronteras en celdas de ancho $W_l$. Para cada pareja la dirección entre centros difiere de $c$ en a lo sumo $C r^{-4} S_l^{-1/3}=o(1)$. A la pendiente de esa nueva dirección, en la caja de ambas celdas en las unidades de $w$ la norma uniforme del premio centrado dividido por $B_l$ sobre los pares con acceso tiene momentos acotados de todo orden. Esto sigue de (TechoRecta) y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118). Por encima del último nivel de esas colas se usa para el déficit la cota determinista $C w^{2/3}$ en acceso, y para el exceso (CeldaUna) de [anticoncentración §2](manuscrito_equilibrio.md#capitulo-6) en un número acotado de subceldas. El fallo de acceso en la caja cuesta $C e^{-d w}$ por (PisoCaja), tomando un múltiplo pequeño de $w^{1/3}$ para su parámetro. Al volver al centrado original la corrección respecto de $\Psi_w$ es $\le C B_l$ por el error cuadrático de la tangente en los desplazamientos interiores de las celdas. Se toma el máximo de los errores normalizados en acceso dividido por la potencia del enunciado, y al menos uno, sólo dentro de los tramos de ese índice. La suma de momentos de orden $q>2/\xi$ de los términos ponderados sobre las parejas de celdas es finita uniformemente. Así se obtienen las variables requeridas, usando órdenes mayores si hace falta. La unión de fallos de acceso es rápida porque $S_N=r^3 T\ge r^{-97}$.


### 3. Una contracción entre los dos vecinos

Tomemos un óptimo que satisface (ModuloPreliminar) y $|Y(s_*)|\le C_0 r^{-a}W_N$. A cada lado del centro escribimos $Y_l=Y(s_*\pm S_l)$ y $q_l=|Y_l|/W_l$. Entonces $q_l\le C' r^{-a}$ por el módulo. Afirmamos que en el éxito de (SustraerForma), para cierta constante $0<\nu<1$,
$$
      1+q_l\le C\left(
       r^{-a}(\nu^{l-l_0}+\nu^{N-l})+
                         \sum_{i=l_0}^N \nu^{|i-l|} U_i\right)
                      \qquad(l_0\le l\le N) .
 \tag{ContraccionRadios}
$$
Podemos tomar una misma $\nu$ para todo $0<\xi<1/10$.

Para $l_0<l<N$ comparamos el paso por $Y_l$ con el paso por la fila más próxima a la cuerda entre $Y_{l-1}$ y $Y_{l+1}$. La coordenada de la cuerda en ese corte es
$$
                          Z_l=(Y_{l-1}+2Y_{l+1})/3 .
$$
Todos los argumentos caben en el radio de (SustraerForma) por la cota preliminar y la comparabilidad de tres anchos seguidos. En el cálculo de la forma la suma de los dos precios es máxima en la cuerda. La diferencia entre ese máximo y el valor al pasar por $Y_l$ es al menos $d(Y_l-Z_l)^2/S_l$, por concavidad uniforme y porque las duraciones son $S_l,S_l/2$ en algún orden. Al redondear la cuerda se pierden a lo sumo $C/S_l$ por la cota cuadrática superior del error tangencial. La optimalidad, (SustraerForma) y $B_l S_l\asymp W_l^2$ dan
$$
       \frac{|Y_l-Z_l|}{W_l}
          \le C (U_{l-1}+U_l)^{1/2}
                    (1+q_{l-1}+q_l+q_{l+1})^{\xi/2}.
$$
Para cada $\eta>0$ fijo esto es $\le \eta(q_{l-1}+q_l+q_{l+1})+C_\eta(U_{l-1}+U_l)$ por Young, usando $\xi<1/10$ y $U_i\ge1$. En $|Z_l|/W_l$ los coeficientes de $q_{l-1},q_{l+1}$ suman
$$
               2^{2/3}/3+2\cdot 2^{-2/3}/3<1 .
$$
Se elige $\eta$ pequeño fijo. Al llevar el término propio a la izquierda la relación queda $q\le M q+b$ con $M$ no negativa de saltos a vecinos, suma por fila $\le\nu<1$ y filas de borde nulas. En el interior $b_l=C(U_{l-1}+U_l)$, en los bordes basta $C r^{-a}$. En la suma de potencias de $M$ el coeficiente de $(l,i)$ se acota por $\nu^{|l-i|}/(1-\nu)$. Esto prueba (ContraccionRadios).

<a id="capitulo-180"></a>

## 180 · El precio del centro en la mayoría de los anillos

[Nota original](saltos/centro.md) · [Índice](#índice-de-la-demostración)

### 1. Dos controles sin condicionar en la región interior

Usamos $J,m,N,l_0,S_l,W_l,B_l,U_l,\nu$ de [radios](#capitulo-179) y el mismo centro fijo. Sea $\mu$ fija con $\max(\nu,2^{-1/4})<\mu<1$ y sea
$$
       H_l=r^{-2a}(\mu^{l-l_0}+\mu^{N-l})
                     +\sum_{i=l_0}^N \mu^{|i-l|}U_i^2 .
$$
Se usan los éxitos de (ModuloPreliminar) y (SustraerForma). Un camino considerado en este capítulo es un óptimo entre sus propias puntas con las restricciones de [radios §§1 y 3](#capitulo-179), incluida la proximidad al centro $|Y(s_*)|\le C_0 r^{-a} W_N$. Para ambos signos se tiene
$$
                      1+|Y_l|/W_l\le C\sqrt{H_l},
$$
por (ContraccionRadios) y Cauchy–Schwarz con los pesos geométricos.

En un anillo de índice $l$ usamos las dos franjas entre distancias $S_l$ y $S_h$ al tiempo $s_*$, con $h=l+3J\le N$, de modo que $S_h=\lambda^3 S_l$. En su intervalo interior $[s_*-S_h,s_*+S_h]$ se cumplen los siguientes hechos.

* El premio efectivo centrado del camino considerado es a lo sumo $C B_h H_h$.
* Para todo $|v|\le2$, entre las filas redondeadas de coordenada $Y=v W_l$ en ambas fronteras interiores, el premio óptimo centrado es al menos $-C\lambda^{-2\xi} B_h H_h$, incluyendo acceso.

Para la primera afirmación se descompone el intervalo en los dos tramos de cada índice $i$ entre $h$ y $N-1$, y el tramo central $N$. Cada premio se acota por (SustraerForma) omitiendo $\Psi\le0$. Como $H_{i+1}\le H_i/\mu$, el costo de los incrementos es a lo sumo $C B_i H_i$ por $U_i\le\sqrt{H_i}$ y $\xi<1$. Lo mismo vale para $N$ usando las posiciones de ambos lados. Se suma con $H_i\le\mu^{-(i-h)}H_h$ y $B_i/B_h=2^{-(i-h)/3}$.

Para la segunda se construye el camino por los mismos cortes con coordenada $Y=v W_l$ redondeada en cada uno. Así en cada tramo el desplazamiento transversal es a lo sumo una fila. La parte de forma cuesta $C/S_i$ y el déficit restante se acota por
$$
           C B_i U_i (W_l/W_i)^\xi
                  = C\lambda^{-2\xi} B_h U_i 2^{-(i-h)(1-2\xi)/3}.
$$
Se admite el radio de (SustraerForma), pues $W_l/W_i\le r^{-2}$. Se usa $U_i\le H_i$ y se suma por $(1-2\xi)/3>1/4$. Las concatenaciones dan la afirmación simultánea. Ninguno de estos razonamientos condiciona los relojes de los tramos cerca del centro en que el camino sea óptimo.

### 2. Selección de las escalas

Fijemos $\zeta>0$, $0<\beta<1/2$ y $p>0$. Tomamos $0<\xi<\min(\zeta/8,1/10)$, y usamos $D=\lambda^{-\zeta}$ en el ensayo de [anillo](#capitulo-178). Consideremos
$$
         l=3J k,\qquad h=3J(k+1),\qquad
                          0\le k<m,\quad l\ge l_0.
$$
Se elige $a>0$ suficientemente pequeño, $J$ suficientemente grande y luego $m$ grande. Entonces con fallo $\le C_p r^p$, al menos $(1-\beta)m$ de los $m$ índices $k$ están en el rango y satisfacen
$$
                          H_l,H_h\le \lambda^{-\zeta/2}.
 \tag{EscalasCentro}
$$
En ellos las dos posiciones exteriores e interiores de todo camino considerado están en radios $D W_l$ y $D W_h$, respectivamente, para $J$ grande. Además el premio efectivo en el intervalo interior excede al óptimo de cualquiera de las conexiones diagonales del §1 en a lo sumo $D\lambda B_l$, en el sentido de la desigualdad superior
$$
                 \mathcal H_{\rm camino}
                    \le \mathcal H_{\rm diagonal}+D\lambda B_l .
 \tag{PrecioCentro}
$$
Estas conclusiones usan $B_h=\lambda B_l$ y $2\xi+\zeta/2<\zeta$.

Probamos (EscalasCentro). La parte determinista de $H_l$ y $H_h$ es $\le1$ si los dos índices distan al menos $C_\mu(1+a Jm)$ de los dos bordes, tomando $C_\mu$ grande. Al excluir esos bordes y los índices anteriores al rango se pierden a lo sumo $C'_\mu a m+C'_\mu$ anillos, que hacemos $\le\beta m/2$.

Sea $M_J=c_\mu\lambda^{-\zeta/2}$ con $c_\mu>0$ pequeño. Si para algún índice $d$ de la lista $3J k$ todos los $U_i^2$ son $\le M_J \mu^{-|d-i|/2}$, la parte aleatoria de $H_d$ es $\le\lambda^{-\zeta/2}/2$ por suma geométrica. Cada índice $i$ puede obstruir a lo sumo
$$
      Y_i=\mathbf 1_{\{U_i^2>M_J\}}
                \left(1+\frac{C_\mu}{J}\log(U_i^2/M_J)\right)
$$
puntos de la lista, pues la distancia entre dos puntos es $3J$. Cada uno de esos puntos afecta a lo sumo dos anillos.

Para $b>0$ fijo, usando los momentos uniformes de todos los órdenes, se tiene
$$
              \mathbb E e^{bJ Y_i}\le 1+e^{-J}
$$
para $J$ grande según $b,\zeta,\xi$. En efecto el exceso se acota por $e^{bJ}\mathbb E[\mathbf1_{\{U_i^2>M_J\}}(U_i^2/M_J)^{b C_\mu}]$, que permite tomar una potencia arbitraria de $M_J^{-1}$ aumentando el orden de momento. Por independencia, la probabilidad de que $\sum Y_i>\beta m/4$ es a lo sumo
$$
                \exp\{-bJ\beta m/4+(3Jm+1)e^{-J}\}\le r^p
$$
para $b$ suficientemente grande y después $J$ grande. Se agregan los fallos de [radios](#capitulo-179). El uso de la **lista espaciada** en este cálculo mantiene fijo el orden de momento necesario al crecer $J$.

<a id="capitulo-181"></a>

## 181 · Separación de dos óptimos que no se tocan

[Nota original](saltos/repulsion.md) · [Índice](#índice-de-la-demostración)

### 1. Cota uniforme hasta una escala de potencia

Suponemos (CU) en un compacto interior y usamos $R=\tau T^{2/3}$, $c=v'(\rho)$. Dado $0<\epsilon<1$, existe $a>0$ tal que para $0<r<1/2$, $T\ge r^{-100}$ se cumple lo siguiente. Damos dos listas deterministas no vacías de orígenes y destinos en
$$
            |i|\le r^{-a} R,\qquad |j-cT|\le r^{-a} R,
$$
respectivamente, y asignamos un precio inicial y otro terminal, ambos reales arbitrarios. Consultamos el máximo de la suma de esos dos precios y el premio centrado de OSBD entre las puntas, con $-\infty$ sin acceso. Consideremos estos sucesos conjuntos.

* Existe un óptimo $\pi$ de valor finito de la consulta, con acceso, y a su izquierda una trayectoria $\pi'$ óptima entre sus propias puntas, que pueden ser cualesquiera en las ventanas exhibidas. Se exige disjunción en posiciones en todo $[0,T]$.
* En algún tiempo de $[r^a T,(1-r^a)T]$ la separación es $\le r^2 R$.

Se incluyen las lecturas laterales en todas las marcas. Para la probabilidad de este evento vale
$$
                         \boxed{\mathbb P\le C_\epsilon r^{2-\epsilon}.}
 \tag{Repulsion}
$$
La cota es uniforme sobre las listas, los precios y la pendiente. No se cobra por seleccionar óptimos entre los empates. La trayectoria izquierda puede tener puntas elegidas a partir de los mismos relojes. Las dos listas de la consulta derecha deben darse antes de ensayar la losa, con precios aditivos de las dos puntas. En particular se admite el destino único.

### 2. Centros deterministas

Probamos primero la cota para $r=\lambda^m$, $\lambda=2^{-J}$ con $J$ suficientemente grande fijo y $m$ grande. Elegimos $\epsilon_0>0$ en (Anillo) de [anillo](#capitulo-178) y $\beta>0$ en [centro](#capitulo-180) para que
$$
                    (7-\epsilon_0)(1-\beta)>7-\epsilon/4 .
$$
Elegimos $\zeta$ para ese anillo, luego $\xi$ como en [centro §2](#capitulo-180), y $a$ suficientemente pequeño allí, con $a<\epsilon/4$. Tomamos $p=12$ en los fallos. Se fija $J$ suficientemente grande para todos esos usos y $2\le\lambda^{-\epsilon/4}$. Luego $S_N=r^3T$ supera todos los umbrales a razón $\lambda$ fija al tomar $m$ grande.

Bajo (ModuloPreliminar) de [radios](#capitulo-179), si el suceso ocurre, hay un centro determinista $(x_*,s_*)$ de la siguiente lista para el que las dos trayectorias cumplen la proximidad de [centro §1](#capitulo-180). Se toma $s_*$ múltiplo de $r^3 T$ a distancia $\le r^3 T$ del tiempo de la prueba, y $x_*-cs_*$ en una malla de paso $r^2 R$ en radio $C r^{-a}R$ de modo que $x_*$ esté a distancia $\le r^2 R$ de $\pi(s_*)$. Ambas trayectorias están a distancia $\le C_0 r^{-a}W_N$ de esa fila a ese tiempo, porque $W_N=r^2 R$. Se incluyen sólo los centros cuya ventana de radio temporal $S_{l_0}$ queda en $[0,T]$. Es suficiente porque $S_{l_0}\le r^{2a}T$ y $r^a-r^3\ge r^{2a}$ para $r$ pequeño. La lista tiene a lo sumo $C r^{-5-a}$ elementos.

Fijamos uno de esos centros. Con los éxitos de [centro](#capitulo-180), en al menos $(1-\beta)m$ anillos, para las dos trayectorias valen las restricciones de radio en ambas caras y para la derecha vale (PrecioCentro). No hemos condicionado en estos éxitos. Su costo de excepción por centro es $\le C r^{12}$.


### 3. Consultas desde los dos exteriores

Para $l=3Jk\ge l_0$, $h=l+3J\le N$, revelamos todos los relojes en $[0,T]$ fuera de $[s_*-S_l,s_*+S_l]$. Calculamos dos listas de precios en las fronteras de este intervalo. En la primera tomamos el máximo desde los datos iniciales de la consulta derecha por el tramo ya revelado de la izquierda temporal. En la segunda tomamos el máximo hasta los datos terminales por el tramo revelado a la derecha temporal. Siempre usamos el mismo precio centrado en sentido físico. En ambas se retienen sólo los precios finitos en el radio $D W_l$, con $D=\lambda^{-\zeta}$. Dividimos por $B_l$ para el ensayo de [anillo](#capitulo-178) a escala $S_l$. Definimos un suceso $E_k$ que pide el ensayo completo y que las dos listas sean no vacías. Si falta acceso entre la semilla auxiliar y el extremo izquierdo, o desde los precios retenidos al derecho, añadimos ese fallo de acceso a $E_k$ siempre que las listas sean no vacías. Su costo condicional extra es $\le C_D e^{-d S_l}$ por la dirección interior y los radios fijos a $\lambda$ fijo. Por ello
$$
            \mathbb P(E_k\mid\text{exteriores revelados})
                                   \le 2\lambda^{7-\epsilon_0}.
 \tag{PruebaExterior}
$$
Para índices anteriores al rango ponemos $E_k=\varnothing$.

Comprobamos la necesidad de $E_k$ en cada anillo bueno del §2. La trayectoria derecha $\pi$ certifica que ambas listas son no vacías. Por optimalidad, en cada franja su segmento es óptimo desde el correspondiente precio recortado hasta su posición en la frontera interior. La trayectoria izquierda $\pi'$ es óptima en la franja entre las filas que visita. En las dos orientaciones su posición en el borde exterior está a la derecha de la semilla auxiliar y su posición interior está a la derecha de la punta izquierda redondeada de $I$ en el ensayo. Las dos posiciones interiores de $\pi$ están a la izquierda de las puntas derechas redondeadas. Esto usa el margen $D W_h$ frente a $2D W_h$, donde $W_h=\lambda^2 W_l$, y $W_h\to\infty$ uniformemente. En acceso, el inferior auxiliar queda a la izquierda de $\pi'$ en sentido amplio por mínimo y máximo entre puntas ordenadas. El superior hacia la punta derecha de $I$ está a la derecha de $\pi$ en sentido amplio por el mismo argumento para una entrada común, reordenando los dos orígenes y sus precios. Como $\pi',\pi$ están estrictamente ordenadas, se obtienen los dos pares disjuntos.

Queda la condición de máximo. Sea $M$ el valor máximo de la consulta derecha antes de normalizar. Por los dos segmentos que usa $\pi$,
$$
          M\le B_l(\sup_I F_1+\sup_I F_2)+\mathcal H_{\rm camino}.
$$
Para cada $|v|\le 2$ con las dos conexiones finitas podemos concatenar en las fronteras interiores los óptimos desde los precios recortados y el puente diagonal de [centro §1](#capitulo-180). Así
$$
       M\ge B_l(F_1(v)+F_2(v))+\mathcal H_{\rm diagonal}(v).
$$
Los términos con algún valor $-\infty$ se omiten. (PrecioCentro) da (ComparacionCentral). Se ha probado una inclusión en $E_k$ mediante un control del centro, pero $E_k$ en sí no consulta los relojes de ese centro.

### 4. Iteración y exponentes

El suceso $E_k$ es medible en los exteriores revelados para $k+1$. Los instantes de los cortes son deterministas y no tienen marcas casi seguramente. Por (PruebaExterior) y la torre la probabilidad de los éxitos en cualquier lista determinista de $q$ anillos es $\le (2\lambda^{7-\epsilon_0})^q$. Para cubrir la selección aleatoria de los anillos buenos se paga $2^m$. La probabilidad de que se cumpla la prueba en al menos $(1-\beta)m$ anillos es a lo sumo
$$
        2^m(2\lambda^{7-\epsilon_0})^{(1-\beta)m}
                    \le r^{7-3\epsilon/4}.
$$
Unir sobre los centros con los costos de §2 y usar $a<\epsilon/4$ prueba (Repulsion) en la sucesión indicada.

Para $r$ cualquiera redondeamos hacia arriba a $r'\in[r,r/\lambda)$ de la sucesión, absorbiendo los tamaños acotados. Se puede fijar el exponente final de margen en la mitad del probado en la sucesión. Para $r$ suficientemente pequeño las ventanas pedidas con ese nuevo exponente caben en las de $r'$ con el exponente anterior y el intervalo temporal pedido también está incluido. El umbral de separación sólo aumenta y $T\ge (r')^{-100}$. Como $\lambda$ es fija queda (Repulsion) para todo $r$.

<a id="capitulo-182"></a>

## 182 · Del acercamiento al intercambio con pérdida pequeña

[Nota original](saltos/perdidas.md) · [Índice](#índice-de-la-demostración)

### 1. Pérdidas pequeñas con precios en una ventana creciente

Usamos las unidades de [separación](#capitulo-181) y la misma ley de los relojes. Sea $0<a<1/20$, $0<r<1/2$, $T\ge r^{-600}$. En una consulta con las dos listas y los precios aditivos de esa nota, consideramos los candidatos cuya pérdida en unidades de $B=\sigma T^{1/3}$ es a lo sumo $r^{120}$. Salvo probabilidad $\le C r^4$, hay acceso, y el diámetro en norma uniforme de todos los candidatos es a lo sumo $r^2 R/4$ en filas. Las mismas cotas sirven para cualquier número fijo de consultas simultáneas.

Se restan los dos máximos de las respectivas listas. Como en [cuatro consultas §2](#capitulo-176), por (PisoCaja) con $D=C r^{-a}$ y (Trayecto) con $V\le r^{-a}$, salvo costo $C_p r^p$ para cada $p$ fijo, los candidatos tienen posiciones transversales en radio $C r^{-2a} R$ y módulo en unidades de $R$ a lo sumo
$$
                       C r^{-2a}(|u-v|+1/T)^{1/3},
                                  \qquad u,v\in[0,1]
$$
en tiempo normalizado. Para el piso se usa el par de máximos de ambas listas. La cota es simultánea con las dos posiciones laterales en una marca.

Se divide $[0,T]$ en $\lceil r^{-9}\rceil$ intervalos de duración $w$ común. Si el diámetro supera el umbral hay un intervalo en que los dos candidatos se separan por más de $r^2 R/5$ en todo el tramo y cada uno oscila transversalmente menos de $r^2 R/100$, por $r^{3-2a}=o(r^2)$. Elegimos en la primera punta y la última de ese tramo sendas celdas de longitud $\tau w^{2/3}$ para el candidato inferior. Hay $\le C r^{-22}$ opciones de tramo y par de celdas, pues $w/T\asymp r^9$ y $9+12+4a<22$. Para una opción conservada el desplazamiento transversal entre centros es $\le r^2 R/50$. En ese tramo tomamos la franja en torno a la recta entre centros de radio $r^2 R/20$. El candidato inferior se queda en la franja y el otro la evita.


Como en [empates §2](manuscrito_paisaje.md#capitulo-44), revelamos los relojes exteriores a la franja y llamamos $Z$ al mejor valor global que evita la franja en el tramo. Si hay testigos este valor es finito. El mejor valor global con el paso por las dos celdas dentro de la franja tiene que estar en $[Z-r^{120}B,Z+r^{120}B]$, por optimalidad aproximada de los dos testigos. Completamos los relojes del tramo fuera de la franja por otros independientes. Este campo es independiente de lo revelado. En él, para los precios de puente entre las dos celdas se puede exigir permanencia en la franja sin cambio, salvo probabilidad $C_p r^p$ para cada $p$. En efecto se aplica (Tubo) de [anticoncentración](manuscrito_equilibrio.md#capitulo-6) a las parejas extremas a dirección entre centros, con margen de radio $r^2 R/40$. La dirección cambia en $O(r^{-7}T^{-1/3})$, y la razón entre el radio y $w^{2/3}$ es de orden $r^{-4}$, que se admite por $T\ge r^{-600}$. Se encierran los óptimos intermedios por orden. En el éxito el valor dentro de la franja coincide con el máximo en el campo completado entre las dos celdas, con los precios de prefijo y sufijo ya conocidos.

Se aplica (Intervalo) de [anticoncentración §§1 y 8](manuscrito_equilibrio.md#capitulo-6) en esa dirección a la consulta completada, sumando el cambio de centrado en los precios y omitiendo parejas con alguno de ellos no finito. Si no hay ninguna pareja se descarta la opción. La cota condicional, sin imponer el éxito del tubo, es
$$
                  C\left(\frac{1+2r^{120} B}{w^{1/3}}\right)^{1/2}
                                   \le C r^{117/2}.
$$
Tras la unión y los fallos de módulo y tubo esto da lo anunciado.


### 2. El ensayo de intercambio sin acoplar toda la losa

Sea $0<\epsilon<1$. En el suceso $E$ de [intercambio §1](#capitulo-177), reemplacemos el umbral de pérdida por $r^{120}$, y la restricción (Resolucion) por
$$
                  T\ge r^{-600},\quad A=r^{-a_1}.
$$
Aquí $0<r<1/2$ es real y no tiene restricción diádica. En particular las entradas y los destinos están en radio $A$ y la separación de los destinos es al menos $1/A$ en las unidades de $R$. Para $a_1>0$ suficientemente pequeño,
$$
                         \mathbb P(E)\le C_\epsilon r^{2-\epsilon}.
 \tag{IntercambioPotencia}
$$
En efecto tomamos $a$ de (Repulsion) con ese $\epsilon$ y $a_1<\min(a/10,1/20)$. Por los prefijos comunes y el orden invertido de los dos interiores en el corte medio, éstos se encuentran en $s_* T$ con $s_*\ge1/2$. Por el módulo de §1, $r^{a_1}\le C r^{-2a_1}(1-s_*+1/T)^{1/3}$. Luego $1-s_*\ge c_0 r^{9a_1}\ge r^a$ para $r$ pequeño. Se puede tomar el encuentro entre marcas como en [intercambio §3](#capitulo-177).

Al intercambiar sus continuaciones se producen dos candidatos para los exteriores de pérdida individual $\le r^{120}$, pues se conserva la suma y ninguna pérdida es negativa. Por el diámetro de §1 los dos exteriores originales tienen distancia $\le r^2 R/2$ en ese punto. Son disjuntos por hipótesis. Se aplica (Repulsion) con la consulta derecha $f$ hacia el mayor destino. El otro camino es óptimo entre sus puntas y queda estrictamente a la izquierda. Esto da (IntercambioPotencia), sumando los fallos de §1. Todos los órdenes de momento se fijan una vez elegido $a_1$.

<a id="capitulo-183"></a>

## 183 · Saltos pequeños y separación de cambios de pendiente hasta una unidad

[Nota original](saltos/pequena.md) · [Índice](#índice-de-la-demostración)

### 1. Estimaciones

Bajo (CU) tomamos equilibrios ordinarios simultáneos en la recta en un tiempo fijo y un bloque de $n\ge1$ gradientes desde un sitio fijo. Fijamos dos pendientes $\rho<\rho+\delta$ en un compacto interior y ponemos $z=\delta\sqrt n$. Como en [saltos del tomo II](manuscrito_paisaje.md#capitulo-41), $Z_n$ es el incremento del total de gradientes entre las dos pendientes, $N_n$ el número de pendientes distintas de salto del bloque en el intervalo y $m_j$ sus masas. Se cuentan pendientes sin multiplicidad, usando las versiones laterales. Casi seguramente $N_n$ es finito y $\sum_j m_j=Z_n$.

Existen $b,d>0$ localmente uniformes tales que para $0<\theta\le1$ se cumple
$$
   \boxed{\quad
       \mathbb P(0<Z_n\le\theta\sqrt n)
          \le\mathbb E\#\{j:0<m_j\le\theta\sqrt n\}
          \le C z\theta^b .
          \quad}
 \tag{PequenaPotencia}
$$
Para $0<z\le1$ se tiene
$$
                  \mathbb E(N_n-1)^+\le C z^{1+d}.
 \tag{SeparadosPotencia}
$$
Ambas mejoran las estimaciones cualitativas de [saltos §§1–2](manuscrito_paisaje.md#capitulo-41). En particular no hay una restricción de orden de límites ni una excepción que dependa sólo del tamaño del bloque.

### 2. La estimación para la masa total

Basta $\theta$ suficientemente pequeño, por (Numero). Si $\theta\sqrt n<1$ no hay masa en ese rango. Supongamos entonces $n\ge\theta^{-2}$ y usemos (IntercambioPotencia) de [pérdidas](#capitulo-182) con $\epsilon=1/2$. Fijamos $0<\gamma<a_1/10$ para el $a_1$ de esa nota. Tomemos
$$
    r=\theta^{1/300},\quad D_0=r^{-\gamma},\quad
           L=\lceil D_0^6\rceil,\quad R_0=L n,\quad T=R_0^{3/2}.
$$
En particular $T\ge r^{-900}$. Primero suponemos $z\sqrt L\le1$.

Promediamos el suceso en los bloques $(x,x+n]$ con $0\le x<R_0$ entero. Usamos el instante $-T$ para el dato inicial de las dos trayectorias inferiores elegidas por pendiente y destino. Las exteriores son la de pendiente mayor hacia $x$ y la de menor hacia $x+n$. Por (Fuera) y (Corto) de [bloque](manuscrito_paisaje.md#capitulo-35), exigir masa positiva y fallo de localización de los dos orígenes exteriores cuesta a lo sumo
$$
                        C_q D_0^{-q}\sqrt{D_0 L}\, z.
$$
En efecto $D_0 R_0/T=o(1)$, $\delta T\le R_0$ y la constante de (Corto) está ya probada. Fuera de este fallo los cuatro orígenes están en la ventana común $W$ de radio $C D_0 R_0$ en torno a $-cT$, $c=v'(\rho)$. Usamos el orden en los destinos y el orden opuesto en las pendientes de los predecesores inferiores. En una marca de la fila $i$ se toma el predecesor $i-1$ para $\eta_i\ge0$, y el gradiente crece con la pendiente. Los centros característicos difieren en a lo sumo $C\delta T$.

Recortamos las dos entradas a $W$ y centramos ambas con $\rho$. La pendiente menor da $f$ y la mayor da $g$ en la notación de [intercambio](#capitulo-177). En el éxito de localización se conservan los cuatro elegidos, pues los elegidos sin recortar están admitidos. Por (Rastro) de [bloque](manuscrito_paisaje.md#capitulo-35) la masa positiva implica que los exteriores están estrictamente ordenados en todos los tiempos y que al tiempo $-T$ la diferencia de las dos alturas en $W$ no es constante. Esta última condición, que llamamos $U$, se lee antes de la losa y cuesta a lo sumo $C\sqrt{D_0 L}\, z$ por (Corto).

En cada entrada recortada se agrupan los destinos con acceso de $[0,2R_0]$ por la posición del elegido a tiempo $-T/2$. Por orden y (RamasD), como en [bloque §3](manuscrito_paisaje.md#capitulo-35), condicionalmente en el pasado el número esperado de $x$ cuyos dos destinos tienen acceso y cruzan un cambio de grupo es $\le C n D_0$. Aquí se divide la ventana inicial en $O(D_0)$ celdas de ancho $R_0$ con dirección entre centros en el compacto ampliado. Cada frontera de grupo cuenta para a lo sumo $n$ valores de $x$. Por lo tanto el costo promedio de cualquiera de las dos entradas con prefijos distintos, incluyendo $U$, es a lo sumo
$$
                       C (D_0/L)\sqrt{D_0 L}\, z .
$$
En lo que queda, por consistencia del desempate, se tienen los dos prefijos comunes hasta la mitad. La pérdida de intercambio de la suma es exactamente $Z_n(x)/(\sigma\sqrt{R_0})$ en unidades centradas, pues las constantes de las dos entradas y los centrados de los destinos se cancelan. Para el suceso a estimar está entre cero y $C\theta/\sqrt L\le r^{120}$. Tras trasladar las filas por un entero próximo a $cT$, los radios en las unidades de $\tau R_0$ son $\le C(D_0+1)$ y el inverso de la separación final es $\tau L$. Ambos son $\le r^{-a_1}$ para $r$ pequeño. Por (IntercambioPotencia) la prueba en las entradas recortadas, dado el pasado y para cada $x$, cuesta $\le C r^{3/2}$. Se olvidó el éxito de localización al realizar las dos estimaciones condicionales.

En suma,
$$
    \mathbb P(0<Z_n\le\theta\sqrt n)
       \le C z\sqrt{D_0 L}\left(D_0^{-10}+D_0/L+r^{3/2}\right)
       \le C' z r^\gamma .
$$
Usamos $\sqrt{D_0 L}\le C D_0^{7/2}$ y $\gamma$ pequeño fijo. Esto vale en el rango $z\sqrt L\le1$, con $b=\gamma/300$.


### 3. Saltos individuales y momentos

Para cualquier $z$ partimos el intervalo de pendientes diádicamente hasta que cada subintervalo esté en el rango anterior. Sumando el resultado del §2 la esperanza de la cantidad de subintervalos con masa total positiva $\le\theta\sqrt n$ es $\le C z\theta^b$. Al refinar aún más, esa cantidad se estabiliza casi seguramente en la cuenta de saltos pequeños por la finitud de los saltos y su ausencia en los puntos prefijados. Esto se usa para cada $n$ fijo con cotas independientes de $n$. Por Fatou se obtiene la última desigualdad de (PequenaPotencia). La primera se sigue por positividad.

Tomamos ahora $\theta=z^{1/6}$ para $0<z\le1$. Por (GrandesCerca) de [masa](#capitulo-170) el exceso sobre uno de los saltos grandes, en parte positiva, tiene esperanza $\le C z^{1+1/8}$. Sumando la cuenta de los pequeños se obtiene (SeparadosPotencia) con $d=\min(b/6,1/8)$.

Dos consecuencias sin reordenar los límites son, para $0<u<b$ y $0<v<d$,
$$
 \begin{aligned}
   \mathbb E\sum_{j=1}^{N_n}(m_j/\sqrt n)^{-u}&\le C_u z,\\
   \mathbb E[N_n^{1+v}\mathbf1_{\{N_n\ge2\}}]&\le C_v z^{1+d}
                                                   \quad(0<z\le1).
 \end{aligned}
 \tag{MomentosSaltos}
$$
La primera se obtiene por capas diádicas de masas hasta $\sqrt n$ y (Numero) por encima. Para la segunda dividimos el intervalo en $M$ subintervalos iguales. Se tiene $(N_n-M)^+\le\sum_{i=1}^M(N_{n,i}-1)^+$ donde las cuentas son las de cada subintervalo. Su esperanza se acota por $C z^{1+d} M^{-d}$. Sobre $N_n>2M$ esto controla en media $N_n/2$, y se suman las capas $M=2^k$, cubriendo también $N_n=2$ con (SeparadosPotencia).

Bajo la ley ordinaria condicionada a $Z_n>0$, para $0<z\le1$ se obtiene además
$$
            \mathbb E[(Z_n/\sqrt n)^{-u}\mid Z_n>0]\le C_u ,
$$
por (Corto) y la primera cota de (MomentosSaltos). Para los momentos positivos ya se disponía de (MasaCorta).

<a id="capitulo-184"></a>

## 184 · Coincidencia exacta de saltos en listas de ventanas

[Nota original](saltos/visibles.md) · [Índice](#índice-de-la-demostración)

### 1. Medidas de las dos leyes

Trabajamos en el acoplamiento de [proceso](#capitulo-172), bajo (CU) en un compacto interior, con $S=S_T=\exp(\xi_*(\log T)^{1/40})$ para $T$ grande. En particular se usa el mismo paisaje para todos los tamaños, con los cambios de escala indicados en [semillas remotas](manuscrito_campo.md#capitulo-162). Para $Y=V^T$ crudo o $V^{(T)}$ y $\xi<\eta$ escribimos
$$
        D^Y_{\xi,\eta}(y,t)=Y_\eta(y,t)-Y_\xi(y,t),\qquad
        \mathcal M^Y_{\xi,\eta}(t)=d_y D^Y_{\xi,\eta}(\cdot,t).
$$
La convención es de continuidad a derecha en la variable de espacio en OSBD, por el piso en la lectura de filas, y a derecha en el índice $\xi$ en ambas leyes. Se permite tomar límites laterales en el índice en las dos definiciones, incluyendo el intervalo de una sola dirección excepcional entre su límite izquierdo y su valor derecho. Como la pendiente física decrece al crecer $\xi$, son medidas positivas. Para el paisaje se usa el paso del orden por (Bilateral) de [direcciones](manuscrito_paisaje.md#capitulo-48), la continuidad en espacio y tiempo y los límites laterales. La masa de $(x,y]$ es el incremento entre $x,y$. En los sitios discretos es la masa original dividida por $\sigma T^{1/3}$.

Un salto visible en la ventana $(x,y]$ a tiempo $t$ es un salto del escalar $Y_\xi(y,t)-Y_\xi(x,t)$ como función de $\xi$. Su tamaño en estas unidades es la masa de esa ventana en el salto. A tiempo fijo, en cada intervalo de índices compacto admisible hay sólo una cantidad finita de tales saltos y la función es escalonada. Véanse [proceso del tomo II](manuscrito_paisaje.md#capitulo-42) y la estacionariedad del perfil reanclado en cualquier tiempo de [direcciones](manuscrito_paisaje.md#capitulo-48).

### 2. Número de saltos visibles muy pequeños

Tomemos $W=(x,y]$ determinista, $w=y-x$, un tiempo determinista y un intervalo determinista de índices de longitud $l$, con las pendientes físicas en el compacto ampliado. Sea $N(s)$ la cantidad de saltos visibles de tamaño en $(0,s]$ en esa ventana. Para $w\ge 2/(\tau T^{2/3})$ y $0<b\le1$ dado por [pequeña masa](#capitulo-183) se tiene
$$
    \mathbb E N(s)\le
    \begin{cases}
       C l \sqrt w \,(s/\sqrt w)^b,&Y=V^T,\\
       l s, &Y=V^{(T)}.
    \end{cases}
 \tag{VisiblesChicos}
$$
En la segunda línea se admite todo $w>0$. En efecto en la primera el número de filas es comparable a $\tau T^{2/3}w$ y la separación física de pendientes es $2\sigma l/(\tau T^{1/3})$. Se utiliza (PequenaPotencia) o (Numero) si el umbral relativo supera uno.

En la segunda, para un intervalo de índices de largo $h>0$ la masa de $W$ entre sus dos extremos tiene ley
$$
       2\left(\sup_{0\le u\le w}(B_0(u)+hu)-E_h\right)^+ ,
 \tag{MasaReferencia}
$$
con $B_0$ browniano estándar y $E_h$ independiente exponencial de parámetro $2h$. Es la representación de [horizonte §4](manuscrito_paisaje.md#capitulo-33) con derivas separadas por $2h$ y origen en $x$. Condicionando en el supremo se paga $\le h s$ por una masa en $(0,s]$. Se suma en una subdivisión del intervalo y se usa Fatou al refinar, como en [pequeña masa §3](#capitulo-183).


### 3. Un único emparejamiento

Fijemos
$$
            0<\omega<\min(10^{-9},b/10^5),\qquad Q=S^\omega .
$$
Consideremos cualquier lista determinista de a lo sumo $Q^{20}$ ventanas a tiempos prefijados, con tiempos y extremos de módulos $\le Q$ y anchos $\ge Q^{-10}$. Para todo $T$ suficientemente grande, con fallo $\le C Q^{-10}$, se cumple lo siguiente. Con el mismo cambio global $\lambda_T$ de (HorizonteFuerte) de [proceso](#capitulo-172), para todas las ventanas de la lista y todos los índices $-Q\le\xi<\eta\le Q$,
$$
    \mathcal M^{V^T}_{\lambda_T(\xi),\lambda_T(\eta)}(t)(W)>0
       \quad\Longleftrightarrow\quad
    \mathcal M^{V^{(T)}}_{\xi,\eta}(t)(W)>0 .
 \tag{AtomoConTasa}
$$
Se admiten las convenciones laterales de §1, que se transportan por la biyección creciente. La diferencia en los valores de las masas es a lo sumo $4 S^{-1/160}$. En particular las dos listas de saltos visibles se corresponden exactamente tras ese único cambio de índice, en cada ventana y en cualquier intersección o unión de condiciones de visibilidad en ellas.

En efecto para ambas leyes pedimos que en $[-2Q,2Q]$ no haya saltos visibles en la lista de tamaños en $(0,S^{-1/300}]$. Por (VisiblesChicos) el costo es a lo sumo
$$
        C Q^{20}\big(Q^{3/2}S^{-b/300}+Q S^{-1/300}\big)
                                        \le C Q^{-10}.
$$
Usamos (HorizonteFuerte) con $U=T$ incluyendo la cota uniforme de precios, también válida por límites laterales. El error de las cuatro evaluaciones es menor que $S^{-1/300}$ y $\lambda_T([-Q,Q])\subset[-2Q,2Q]$. Si una masa es positiva debe contener un salto visible por el carácter escalonado. Esto da el resultado, sin imponer separación adicional entre las fechas de los saltos.

Podemos fijar también una lista determinista de a lo sumo $Q^{20}$ extremos de índice en $[-Q,Q]$ y pedir (AtomoConTasa) para pares de esos extremos **sin cambiarlos**. En OSBD la probabilidad de que haya un salto visible en alguna de las ventanas a distancia $\le S^{-1/25}$ de uno de esos extremos es $\le C Q^{40+1/2} S^{-1/25}$ por (Numero). Esto permite mantener tanto la equivalencia como la cota sobre la masa, pues en cada ventana la función escalar queda constante hasta la imagen del extremo. Se mantiene el mismo orden de fallo.

### 4. Intensidad y momentos de la cuenta

Para una ventana e intervalo de índices con extremos prefijados en un compacto fijo, las cuentas de saltos de las dos leyes quedan iguales salvo probabilidad $\le C Q^{-10}$, con las fechas correspondientes a distancia $\le S^{-1/25}$. Para $0<v<d$ de (MomentosSaltos) se tiene en ambas leyes
$$
            \|N_{\rm total}\|_{1+v}\le C_v(1+l\sqrt w).
$$
En OSBD el número de filas se toma con los redondeos y para esta fórmula pedimos $w\ge 2/(\tau T^{2/3})$. Basta dividir en $O(1+l\sqrt w)$ intervalos con $z\le1$ y usar (Numero), (MomentosSaltos) y Minkowski. En la referencia se usa (Intensidad) y (CambioG) de [proceso del tomo II](manuscrito_paisaje.md#capitulo-42). Para $l\sqrt w\le1$ la media del exceso sobre uno es
$$
     2\sqrt{2/\pi}\,l\sqrt w-(1-S_{\rm esp}(l^2w))=O(l^2 w),
$$
donde $S_{\rm esp}$ es la cola de (Cola) de [horizonte](manuscrito_paisaje.md#capitulo-33). La suma por capas de [pequeña masa §3](#capitulo-183) da el momento con $v<1$ y luego se divide el intervalo.

En particular para alguna constante $e>0$, para extremos fijos en un compacto y $w\ge Q^{-10}$, se tiene
$$
       \left|\mathbb E N_{\rm total}^{\,T}
                   -2\sqrt{2/\pi}\,l\sqrt w\right|
                                               \le C S^{-e} .
 \tag{IntensidadConTasa}
$$
Se usa Hölder en el fallo con $e=10\omega v/(1+v)$. La misma estimación en esperanza vale para la distancia acotada Lipschitz entre las dos medidas de conteo en el acoplamiento. Se puede marcar cada fecha con la masa de su salto, usando la distancia suma de la fecha y la masa. En el éxito basta sumar el error de fecha y el de masa por cada punto. La intensidad límite se refiere a pendientes de salto distintas, sin ponderar por sus masas.


### 5. La ley de la marca de un salto visible

En la referencia guardamos la marca completa, la función de crecimiento del salto desde $x$ hasta $x+u$, $0\le u\le w$. Se escribe $J_\theta(u)$ para el salto en el índice $\theta$ del escalar $Y_\xi(x+u,t)-Y_\xi(x,t)$ como función de $\xi$. En un intervalo de índices $I$ de largo $l>0$, para toda función de prueba continua acotada $f$ en $I\times C[0,w]$ con $I$ cerrado, la medida de intensidad marcada es
$$
 \begin{aligned}
     \mathbb E\sum_{\theta\in I:\ J_\theta(w)>0} f(\theta,J_\theta)
      &=2\int_I \mathbb E\!\int_0^{M(w)}
              f\big(\theta,2(M(\cdot)-q)^+\big)\,dq\,d\theta,\\
      M(u)&=\sup_{0\le v\le u} B_0(v) .
 \end{aligned}
 \tag{Marca}
$$
En efecto, al partir el intervalo en piezas de ancho $h$, a cada una con incremento positivo del escalar en $w$ se le asigna el incremento completo como función de $u$ y la punta izquierda como fecha. Por positividad sobre todos los subintervalos espaciales, si un trozo no tiene salto en $w$ tampoco lo tiene en ningún $u$. Para una partición suficientemente fina cada incremento no nulo corresponde a un solo salto. La suma está dominada por la cuenta integrable multiplicada por $\|f\|_\infty$. Para el cálculo de su esperanza se usa (MasaReferencia) como proceso, sustituyendo $w$ por $u$ en el supremo y manteniendo el mismo exponencial. Integrar esa variable y dividir por $h$ da una integral con peso $2e^{-2h q}$ hasta $\sup_{0\le v\le w}(B_0(v)+hv)$. Cuando $h\downarrow0$ hay convergencia uniforme del máximo en $u$. Se aplica convergencia dominada también para las fechas de partición que tienden a cada punto de $I$, por la integrabilidad de $M(w)+w$. Así se obtiene (Marca).

En particular la intensidad en fecha y masa $s>0$ tiene densidad
$$
                        2\Phi\!\left(-\frac{s}{2\sqrt w}\right)
                                                   \,d\theta\,ds,
$$
por la ley del máximo browniano. Ésta es la densidad **antes** de dividir por la cuenta media. La integral de su primer momento en masa por unidad de índice es $2w$, consistente con la deriva. En la probabilidad obtenida al normalizar la esperanza de la suma, la fecha es uniforme e independiente de la marca. Para simular esta última se sesga el browniano por $M(w)/\mathbb E M(w)$ y dado el camino se toma $q$ uniforme en $[0,M(w)]$.

En OSBD se puede tomar la marca cruda como función escalonada del espacio. En el emparejamiento de §3, al usar también (HorizonteFuerte), la distancia uniforme por marca es $\le4 S^{-1/160}$ en todo $[0,w]$ por las dos evaluaciones espaciales y los dos lados del índice. Para obtener marcas en $C[0,w]$ se pueden interpolar los valores crudos en los nodos de cambio de fila y en los dos extremos. Para el error de interpolación del paisaje se usa que a tiempo fijo cada salto en $I$ tiene incrementos espaciales no negativos dominados en cada intervalo por el incremento de la diferencia entre los dos perfiles extremos de $I$. Ambos son marginalmente brownianos con deriva acotada en compactos. Por reflexión y unión sobre las celdas de la red su oscilación en cada celda es $\le T^{-1/4}$ salvo costo $\le C_p T^{-p}$ para todo $p$. Por tanto se mantiene la cota de §4 en distancia acotada Lipschitz para la intensidad de las marcas completas, con distancia uniforme en el factor funcional. Esto vale también para las probabilidades normalizadas si $l,w$ están separados de cero en compactos.

<a id="capitulo-185"></a>

## 185 · Todos los soportes en espacio y tiempo

[Nota original](saltos/soportes.md) · [Índice](#índice-de-la-demostración)

### 1. Distancia local y cambio de índice

Denotamos por $F^Y_{\xi,\eta}(t)$ el soporte cerrado en la recta de $\mathcal M^Y_{\xi,\eta}(t)$ de [saltos visibles](#capitulo-184). Se observan las posiciones discretas en el marco de la característica, sin interpolar el espacio. Para cerrados $E,F$ escribimos $E\sim_{L,h}F$ si
$$
          E\cap[-L,L]\subset F+[-h,h],\qquad
          F\cap[-L,L]\subset E+[-h,h].
$$
Se comparan puntos interiores con todo el otro cerrado para evitar un artefacto de recorte en las puntas. Los conjuntos vacíos se admiten.

En el acoplamiento de (HorizonteFuerte) hay $e>0$ tal que, salvo probabilidad $\le C S_U^{-e}$, para **todo $T\ge U$** y $L_T=S_T^e$ se tiene
$$
   F^{V^T}_{\lambda_T(\xi),\lambda_T(\eta)}(t)
       \sim_{L_T,S_T^{-e}}\ F^{V^{(T)}}_{\xi,\eta}(t)
        \qquad(|t|,|\xi|,|\eta|\le L_T,\ \xi<\eta).
 \tag{SoportesFuertes}
$$
Aquí $L_T$ denota sólo el radio de este enunciado. Se permiten los pares de versiones en un mismo índice y todos los límites laterales como en [saltos visibles §1](#capitulo-184). El cambio $\lambda_T$ es el mismo para alturas y soportes en todos los tiempos a tamaño $T$. Se puede exigir simultáneamente (HorizonteFuerte), tomando en su construcción las mismas biyecciones en los tamaños diádicos. Las constantes son uniformes en compactos interiores bajo (CU).

### 2. Una comparación en cada ley

Primero sea $T$ fijo, $Q$ de [saltos visibles §3](#capitulo-184), $L=Q^{1/4}$ y $h=Q^{-1}$. Cubrimos $[-L,L]$ por intervalos de tiempo $[t_j,t_j+h^3]$ de una malla de paso $h^3$ y ponemos $s_j=t_j-h^3$. Para $|y|\le 2L$, $t\in[t_j,t_j+h^3]$ y todos los índices en $[-2L,2L]$, se tiene en ambas leyes, salvo fallo de probabilidad $\le C Q^{-10}$,
$$
        D^Y_{\xi,\eta}(y-h,s_j)
           \le D^Y_{\xi,\eta}(y,t)
           \le D^Y_{\xi,\eta}(y+h,s_j).
 \tag{BandaCorta}
$$
El nivel aditivo de cada diferencia es el mismo en las dos lecturas, por las anclas de (Bilateral).

Para OSBD tomamos $n=h^2 T^{2/3}$, $n^{3/2}=h^3 T$. Se aplica (Corte) de [equilibrio local §2](manuscrito_paisaje.md#capitulo-39) a los índices extremos $\pm2L$, con tiempo de referencia $T$, parámetro $u=4\sigma L/\tau$ y recintos terminando en $T(t_j+h^3)$. Se puede usar $n$ real en esa prueba. En efecto sólo se divide por $n$ en las cotas de los radios y se leen los relojes entre $T s_j$ y cada destino con duraciones en $[n^{3/2},2n^{3/2}]$. Al tomar una fila de ancla cercana o extremos enteros en los radios se añade a lo sumo una fila en cada redondeo, absorbida por las constantes para $n$ grande. El argumento de (Trayecto) y (Enlace) no requiere duraciones enteras. Se requieren $O(1+L/h^2)$ centros espaciales por intervalo temporal para cubrir los destinos, trasladando los centros sobre las rectas de velocidad $c$. El fallo por centro es $\le C_p L^{-p}$ para todo $p$ fijo. La unión cuesta lo pedido tomando $p$ grande.


En el éxito, por orden de los elegidos en las pendientes, cada destino tiene orígenes de todas las pendientes intermedias en $s_j$ a distancia de $y$ a lo sumo $C L h^2<h/2$ en las coordenadas transversales. Se puede aplicar primero a una lista densa. La evaluación cruzada (Entre) de [transporte §1](manuscrito_paisaje.md#capitulo-34) lleva la diferencia entre los dos valores en esos orígenes al tiempo inicial $s_j$ a las dos cotas de (BandaCorta), por monotonía espacial, absorbiendo la fase de la red. Se pasa a los límites laterales. Para el continuo de tiempos en OSBD se usan los dos lados de las marcas como en (Corte), o las trayectorias de los valores crudos en las filas de la ventana. Así se obtiene incluso la versión con $h/2$ en los desplazamientos para $Q$ suficientemente grande.

Para el paisaje fijamos todos los parámetros $Q,L,h$ y los intervalos y repetimos la cota discreta con tamaños auxiliares $T'\to\infty$ y esos parámetros fijos. Para $Q$ grande se siguen cumpliendo las restricciones de (Corte) y el radio sigue siendo $\le C L h^2$. Pasamos la desigualdad cerrada en listas finitas de puntos e índices deterministas por (Bilateral) de [direcciones](manuscrito_paisaje.md#capitulo-48). El límite tiene la ley de $V^{(T)}$ y no hay saltos en índices deterministas. Agotando densos numerables y usando continuidad en $(y,t)$, continuidad por derecha y límites por izquierda en el índice, resulta (BandaCorta) con el mismo costo conjunto. Se usaron ambas estimaciones marginales sin condicionar en su acierto.

### 3. Transferencia de positividad

Aplicamos (AtomoConTasa) en cada $s_j$ a las celdas espaciales $(ih,(i+1)h]$ que cortan $[-3L/2,3L/2]$. Es una lista de tamaño $\le C(1+L/h^3)(1+L/h)\le Q^{20}$ en el rango admitido. Así el cambio global de índice hace coincidir la positividad de todas esas masas a la vez. En particular cubre $\xi,\eta\in[-L,L]$ y las imágenes están en $[-2L,2L]$.

Fijemos $t$ del intervalo de $t_j$ y un punto $y$ en el soporte de la primera ley en $[-L,L]$. La diferencia tiene incremento positivo en $(y-h,y+h]$. Por (BandaCorta) en esa ley, en $s_j$ el incremento en $(y-2h,y+2h]$ es positivo. Alguna celda de la lista que corta este último intervalo tiene masa positiva y la misma celda la tiene en la otra ley en $s_j$. Ampliarla en $h$ a cada lado da incremento positivo en la segunda ley a tiempo $t$, por (BandaCorta) en sentido inverso para las dos puntas. Hay por ello un punto del soporte de la otra ley a distancia $\le4h$. Invirtiendo los papeles se obtiene la comparación con parámetros $L,4h$. No se eligió el cambio de índice por separado para cada celda.

### 4. Todos los tamaños reales

Usamos la estimación anterior a tamaños diádicos $T\ge U/2$ y las biyecciones del [proceso §2](#capitulo-172) en esos tamaños, incluyendo los éxitos de (HorizonteFuerte). Para $T'=aT$, $1\le a<2$, se usa
$$
                        \lambda_{T'}(\xi)=a^{1/3}\lambda_T(a^{-1/3}\xi).
$$
Las identidades de reescala de esa nota implican para ambas leyes que el soporte a tiempo $t$ del tamaño nuevo es el soporte del tamaño anterior a tiempo $at$ entre los índices multiplicados por $a^{-1/3}$, con las posiciones multiplicadas por $a^{-2/3}$. La relación vale exactamente para los campos crudos, incluidos los lados de los saltos. Por tanto tomando, por ejemplo, $0<e<\omega/8$ se absorben las constantes, pues $S_{2T}/S_T$ está acotado y tiende a uno. La suma de $C S_T^{-10\omega}$ sobre las potencias de dos consideradas es $\le C' S_U^{-e}$ por comparación con la integral de $\exp(-c u^{1/40})$ en tiempo logarítmico. Esto prueba (SoportesFuertes).

Las comparaciones se obtienen en eventos medibles construidos con las listas de ventanas y las bandas simultáneas. En particular no es necesario postular de antemano continuidad del proceso de cerrados en tiempo para un índice aleatorio. La validez simultánea desde cierto tamaño aleatorio finito sigue al hacer crecer $U$.

<a id="capitulo-186"></a>

## 186 · La brecha espacial y la brecha temporal en una misma muestra

[Nota original](saltos/doble.md) · [Índice](#índice-de-la-demostración)

### 1. Cuatro observaciones ordinarias

Con (CU) fijemos $\rho$ interior y su dirección $c=v'(\rho)$. Tomemos dos pendientes $\rho_-<\rho_+$ de un compacto interior con margen. Escribimos $d_i(s)=h_i^{\rho_-}(s)-h_i^{\rho_+}(s)$ en el equilibrio ordinario bilateral, anclando cada altura en el sitio cero a tiempo cero. Como en [transporte](manuscrito_paisaje.md#capitulo-34), $d$ es no decreciente en la fila y no creciente en el tiempo. En el espacio miramos a tiempo cero
$$
       J^L=\inf\{m\ge1:d_{-m}(0)<d_0(0)\},\qquad
       J^R=\inf\{m\ge1:d_m(0)>d_0(0)\}.
$$
En el tiempo miramos en la fila cero las distancias $\mathcal T^+$ al siguiente evento de discrepancia de los envíos y $\mathcal T^-$ al anterior. Es decir, son los ínfimos de $s>0$ tales que $d_0(s)<d_0(0)$ y $d_0(-s)>d_0(0)$, respectivamente. Reservamos $+$ y $-$ en $\mathcal T$ al sentido temporal. No hay marca en cero casi seguramente y se usan alturas continuas a derecha. Admitimos el valor infinito en estas definiciones.

Para $\rho_-=\rho$, $\rho_+=\rho+\delta$ y $N=2\chi(\rho)/\delta^2$ se tiene para todo $p\ge1$ fijo
$$
      \left\|\frac{|c\mathcal T^+-J^L|+|c\mathcal T^--J^R|}{N}
                                   \right\|_p
                      \le C_{p,\epsilon} N^{-1/3+\epsilon}
                                 \qquad(0<\epsilon<1/3).
 \tag{ParejaDoble}
$$
Las constantes son locales uniformes en la pendiente. Obsérvese que la longitud espacial de la brecha que contiene a cero, asignando el extremo izquierdo, es $J^L+J^R-1$. En efecto el sitio ocupado a la izquierda está en $-J^L+1$. En el tiempo la longitud correspondiente es $\mathcal T^++\mathcal T^-$.

### 2. Banda alrededor del tiempo de observación

Damos una versión que servirá para todas las pendientes. Tomemos $N$ grande real y $w=N^{2/3+\epsilon}$, $a=\epsilon/4$. Salvo fallo de probabilidad $\le C_{p,\epsilon} N^{-p}$ para todo $p>0$ fijo, para todas las elecciones de
$$
           |\rho_\pm-\rho|\le N^{-1/2+a},\qquad
                        0\le s\le N^{1+a},
$$
se cumple a la vez
$$
 \begin{aligned}
    d_{\lfloor-cs-w\rfloor}(0)&\le d_0(s)
                                  \le d_{\lceil-cs+w\rceil}(0),\\
    d_{\lfloor cs-w\rfloor}(0)&\le d_0(-s)
                                  \le d_{\lceil cs+w\rceil}(0).
 \end{aligned}
 \tag{BandaDoble}
$$
Se incluyen los índices laterales y los dos lados de una misma pendiente de salto.

En efecto en los tiempos enteros $1\le m\le\lceil N^{1+a}\rceil$ consultamos las evoluciones desde cero a $m$ y desde $-m$ a cero, para todas las filas finales $|i|\le 3N^{1+a}$. Basta controlar los orígenes izquierdos de las dos pendientes extremas del rango ampliado a radio $2N^{-1/2+a}$. Por [G, (OriM)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) como en (Banda) y la estacionariedad, para cada orden $q$ fijo el costo en norma $q$ de la desviación respecto de $i-cm$ es
$$
              \le C_q\left(N^{2(1+a)/3}+N^{1/2+2a}\right).
$$
Se usó la regularidad local Lipschitz de $v'$. Ambos exponentes son menores que $2/3+\epsilon$, luego con el costo anunciado se tiene desviación $\le w/4$ en toda la lista tomando $q$ suficientemente grande.

El origen izquierdo se mueve hacia la izquierda al aumentar la pendiente. En efecto la diferencia entre la entrada de pendiente mayor y la de menor es no creciente y las dos pruebas de máximo en orden contrario obligarían al empate en el sitio de la izquierda. Por lo tanto todos los orígenes elegidos entre ambas pendientes cumplen la misma cota. Basta probarlo en una lista densa de pendientes y tomar versiones laterales en la comparación de alturas. Para $m$ hacia adelante (Entre) de [transporte §1](manuscrito_paisaje.md#capitulo-34) da directamente las dos cotas para $d_0(m)$ con margen $w/2$. Desde $-m$ a cero se toma destino $\lfloor cm-w/2\rfloor$ para que ambos orígenes sean $\le0$ y destino $\lceil cm+w/2\rceil$ para que ambos sean $\ge0$. Entonces (Entre) da
$$
            d_{\lfloor cm-w/2\rfloor}(0)\le d_0(-m)
                           \le d_{\lceil cm+w/2\rceil}(0).
$$
Pasamos a tiempos intermedios por monotonía, usando también $m=0$ y el margen hasta $w$. La monotonía en todo tiempo para las versiones laterales se obtiene en cada fila por la lista de marcas, que es localmente finita.

Si $J^L,J^R\le cN^{1+a}/2$, se deduce en ese evento
$$
                 |c\mathcal T^+-J^L|\vee|c\mathcal T^--J^R|\le w+3.
 \tag{Desfase}
$$
Basta usar en cada sentido el valor de $cs$ igual a la distancia correspondiente más $w+2$ y también el valor de esa distancia menos $w+2$ cuando sea positivo. Entre esos dos tests queda el ínfimo de §1.

Para las dos pendientes de (ParejaDoble) se satisface la restricción de pendientes para $N$ grande. Los cocientes $J^L/N,J^R/N,c\mathcal T^\pm/N$ tienen colas exponenciales uniformes por (ColaFinal) del [Objetivo 1](../prueba_objetivo.md), (ExpTemporal) de [transporte](manuscrito_paisaje.md#capitulo-34) y traslación de intervalos vacíos. Así se descartan los valores de $J$ demasiado grandes y se aplica Hölder en los fallos de (BandaDoble). Esto prueba (ParejaDoble).

### 3. Una familia de brechas del horizonte

Volvemos a $T$ de [soportes](#capitulo-185). Ponemos
$$
        N=\tau T^{2/3},\qquad \rho_\alpha=\rho-\frac{2\sigma\alpha}{\tau T^{1/3}},
           \qquad S=S_T=\exp(\xi_*(\log T)^{1/40}).
$$
Para $\xi<\eta$ tomamos $\rho_-=\rho_\eta$ y $\rho_+=\rho_\xi$. Definimos la lectura conjunta
$$
       W_T(\xi,\eta)=\frac{1}{N}
                   (J^L,J^R,c\mathcal T^+,c\mathcal T^-).
$$
En el paisaje sea $F=F^{V^{(T)}}_{\xi,\eta}(0)$ de [soportes](#capitulo-185) y pongamos
$$
     l=-\sup(F\cap(-\infty,0]),\qquad r=\inf(F\cap(0,\infty)),
                          \qquad W^{(T)}(\xi,\eta)=(l,r,l,r).
$$
Estas lecturas pueden cambiar con el tamaño incluso en la misma muestra. Para $\xi,\eta$ fijos y $d=\eta-\xi>0$ se tiene
$$
          (l,r)\ \stackrel{\rm ley}{=}\ d^{-2}
                            (U Z^2,(1-U)Z^2),
 \tag{DosLados}
$$
con $Z$ normal estándar y $U$ uniforme en $[0,1]$, independientes. En efecto para $x,y>0$ la probabilidad de $l>x,r>y$ es la probabilidad de masa nula en $(-x,y]$, igual a $S_0(d^2(x+y))$ por (MasaReferencia) de [visibles](#capitulo-184), con $S_0$ la cola (Cola) de [horizonte](manuscrito_paisaje.md#capitulo-33). Las puntas y el origen están fuera del soporte casi seguramente por la misma fórmula en intervalos decrecientes. Condicionando en $Z^2$ en la expresión de la derecha se obtiene $\mathbb E(1-d^2(x+y)/Z^2)_+$ que es la misma probabilidad por $UZ^2\stackrel{\rm ley}=J_*$ de [horizonte §5](manuscrito_paisaje.md#capitulo-33).

### 4. Simultaneidad en tamaño y pendientes

Hay $\gamma>0$ tal que en el acoplamiento de (HorizonteFuerte) y con los mismos cambios de índice $\lambda_T$, salvo fallo $\le C S_{T_0}^{-\gamma}$, para **todo $T\ge T_0$** a la vez
$$
    \sup_{\substack{|\xi|,|\eta|\le S^\gamma\\ \eta-\xi\ge S^{-\gamma}}}
      \big| W_T(\lambda_T(\xi),\lambda_T(\eta))
                                  - W^{(T)}(\xi,\eta)\big|_\infty\le S^{-\gamma}.
 \tag{BrechasFuertes}
$$
Vale para todo $T_0$ suficientemente grande. Se admiten elecciones laterales en cualquiera de las dos puntas, conservando las mismas en las dos leyes.

En efecto sea $e>0$ de (SoportesFuertes), reducido a menos de $1/1000$ y $\gamma=e/20$. Trabajamos primero en $T$ diádico y ponemos
$$
           h=S^{-e},\qquad L=S^e,\qquad D=S^\gamma .
$$
Verificamos la comparación en el rango mayor $|\xi|,|\eta|\le2D$, $\eta-\xi\ge 1/(2D)$. En el paisaje pedimos que el soporte para el intervalo de índices $[-3D,3D]$ no corte $[-10h,10h]$. El costo es $\le C D\sqrt h$ por (DosLados) o (MasaReferencia). Como las medidas son aditivas y positivas, la condición cubre todos los pares en el rango.

Pedimos también que los dos lados $l,r$ de todos esos pares sean menores que $L/4$. Para ello tomamos las celdas de una malla de paso $1/(8D)$ en $[-3D,3D]$, cada una como intervalo de índices. Todo par indicado contiene una de estas celdas estrictamente en el interior. Por (DosLados), la probabilidad de fallo común es $\le C D^2 e^{-c_1 L/D^2}$, usando que cada celda tiene que aportar un punto de soporte de cada lado dentro de ese radio. No se requieren supuestos de independencia entre esas celdas.

Por (SoportesFuertes) todas las distancias positivas a los soportes discretos por izquierda y derecha difieren de $l,r$ en a lo sumo $h$. En efecto los puntos de referencia dan sendos puntos discretos dentro de distancia $h$ del mismo lado, y todo punto discreto más cercano debe tener un correspondiente de referencia en el mismo lado, pues no puede haber puntos discretos en $[-8h,8h]$. El paso a $J^L/N,J^R/N$ cuesta a lo sumo $1/N$ por la convención en el sitio de la izquierda.

Para agregar las dos distancias temporales usamos (BandaDoble) con $\epsilon=1/12$ y el mismo $N$. Todas las pendientes incluso después del cambio de índice están en el rango admitido desde cierto $T$ porque $D=N^{o(1)}$. También $L=N^{o(1)}$ por lo cual se cumple la condición de (Desfase). En total se tiene error $\le 2h$ para todo el cuádruple en el rango mayor. El costo adicional se acota por $C N^{-2}$.

Sumamos sobre $T\ge T_0/2$ diádicos y pedimos directamente (SoportesFuertes) desde $T_0/2$. El costo conjunto es a lo sumo $C S_{T_0}^{-\gamma}$ como en [soportes §4](#capitulo-185). Si $T'=aT$ con $1\le a<2$, se toman $\xi'=a^{-1/3}\xi$, $\eta'=a^{-1/3}\eta$ como argumentos en $T$ para leer las direcciones $\xi,\eta$ de $T'$. Esto cabe en el rango mayor y
$$
 \begin{aligned}
      W^{(T')}(\xi,\eta)&=a^{-2/3} W^{(T)}(\xi',\eta'),\\
      W_{T'}(\lambda_{T'}(\xi),\lambda_{T'}(\eta))
               &=a^{-2/3} W_T(\lambda_T(\xi'),\lambda_T(\eta')) .
 \end{aligned}
$$
La primera igualdad es la reescala de los soportes. En la segunda, por [proceso §2](#capitulo-172), las pendientes físicas coinciden exactamente y sólo cambia el denominador $N$. Así el margen de $2h$ basta para (BrechasFuertes) en todo tamaño real, sin mover los orígenes de observación en el tiempo ni en el espacio.

<a id="capitulo-187"></a>

## 187 · Tasa en la primera discrepancia y los momentos de Palm

[Nota original](saltos/espera.md) · [Índice](#índice-de-la-demostración)

### 1. Pendientes fijas a cada tamaño

Bajo (CU), en el equilibrio ordinario bilateral a sitio y tiempo fijos, tomamos $\rho,\rho+\delta$ en un compacto interior. Escribimos como en [dos lados](#capitulo-186)
$$
       N=\frac{2\chi(\rho)}{\delta^2},\qquad
       T=(N/\tau)^{3/2},\qquad S=S_T,\qquad
       W_T=W_T(-1,0),\qquad W_*=W^{(T)}(-1,0).
$$
Así $W_*$ tiene ley $(U Z^2,(1-U)Z^2,U Z^2,(1-U)Z^2)$ de (DosLados). Se tiene en ese acoplamiento, para cada $p\ge1$ y algún $e_p>0$,
$$
      \left\| |W_T-W_*|_\infty\right\|_p
        +\sup_{x\in\mathbb R^4}
         |\mathbb P(W_T\le x)-\mathbb P(W_*\le x)|
                                     \le C_p S^{-e_p}.
 \tag{EsperaConTasa}
$$
El orden de los argumentos es izquierda y derecha en espacio, futuro y pasado en tiempo. Así se cuantifican (Espera) y (EsperaTemporal) del tomo II y todos los momentos conjuntos de órdenes positivos fijos, admitiendo exponentes dependientes de esos órdenes.

Para usar los índices $-1,0$ sin cambiarlos, aplicamos (BrechasFuertes) con $T_0=T$ junto con (HorizonteFuerte) de [proceso](#capitulo-172) para disponer de $|\lambda_T(\alpha)-\alpha|\le S^{-1/25}$ para todo $\alpha$, con costo adicional $\le C S^{-1/400}$. Sea $D=S^\gamma$ con su exponente. Con costo $\le C e^{-c_1 D}$ ambos lados continuos están por debajo de $D/4$, por (DosLados). Excluimos también en OSBD cualquier salto visible en la ventana $(-D,D]$ a tiempo cero a distancia a lo sumo $S^{-1/25}$ de $-1$ o $0$. Por (Numero) de [saltos](manuscrito_paisaje.md#capitulo-41) y los redondeos esto cuesta $\le C S^{-1/25}\sqrt D$. En el éxito las dos medidas espaciales de discrepancia, antes y después de mover los índices, son idénticas en la ventana por la positividad de sus incrementos. Los dos $J$ son idénticos. Para las esperas temporales basta volver a (Desfase) con $\epsilon=1/12$ para los índices sin mover, con costo adicional $O(N^{-2})$. Se obtiene
$$
             \mathbb P\{|W_T-W_*|_\infty>3S^{-\gamma}\}
                                                \le C S^{-\gamma}.
$$
La medición se hace aquí **a tamaño fijo**.

Las colas exponenciales uniformes de [dos lados §2](#capitulo-186) y (DosLados) permiten aplicar Hölder en el fallo, también para momentos conjuntos, usando la continuidad Hölder para las potencias menores que uno y la fórmula de incrementos para las mayores. Para pasar a los rectángulos se usa
$$
             \sup_x\mathbb P\{U Z^2\in[x,x+h]\}
                                  \le C\sqrt h\qquad(0<h\le1).
$$
Se obtiene condicionando en $Z^2$ e integrando $\min(1,h/Z^2)$, separando en $|Z|=\sqrt h$. El costo se suma en las cuatro coordenadas sin usar una densidad conjunta. Esto prueba (EsperaConTasa).

### 2. Brecha vista desde un sitio o tiempo ordinario

Trabajamos en los dos casos de [horizonte §5](manuscrito_paisaje.md#capitulo-33) y [transporte §4](manuscrito_paisaje.md#capitulo-34) con una notación común. Escribimos $P^\circ$ para la ley de Palm por sitio ocupado o por evento de discrepancia de salida, $G$ para la brecha hasta el siguiente sitio o evento y $p$ para la intensidad correspondiente, probabilidad de sitio ocupado o número esperado de eventos por unidad de tiempo. Escribimos $H=N$ en espacio y $H=N/c$ en tiempo, y usamos
$$
             dQ=pG\,dP^\circ,\qquad
             S_\delta(x)=p\,\mathbb E^\circ(G-Hx)_+
                         \quad(x\ge0).
$$
Por las identidades de Palm del tomo II, $Q$ es probabilidad y $G$ bajo $Q$ tiene la ley de la longitud de la brecha que contiene al origen ordinario. En espacio es $J^L+J^R-1$ y en tiempo $\mathcal T^++\mathcal T^-$. El cálculo temporal se obtiene sumando por los eventos a la izquierda de cero con el evento siguiente a la derecha. Por tanto (EsperaConTasa) da en ambos casos para algún $e>0$
$$
      \sup_{x\ge0}\left|Q(G/H>x)-2\Phi(-\sqrt x)\right|
                         \le C S^{-e}.
 \tag{BrechaConTasa}
$$
Se usa en el acoplamiento el error de a lo sumo $1/N$ por el redondeo de la longitud espacial normalizada y el módulo $C\sqrt h$ de la ley de $Z^2$.

También tenemos con algún exponente positivo
$$
     \sup_{x\ge0}|S_\delta(x)-S_0(x)|\le C S^{-e},
       \qquad S_0(x)=2(1+x)\Phi(-\sqrt x)-2\sqrt x\,\phi(\sqrt x).
$$
Es directo para la espera temporal y para la espacial por interpolación y el mismo módulo. En particular para $0<a\le x\le b<\infty$,
$$
     \left| Hp\,P^\circ(G>Hx)+S_0'(x)\right|\le C_{a,b} S^{-e}.
$$
En efecto se resta $S_\delta(x)$ a la cola bajo $Q$, lo que deja $Hx p P^\circ(G>Hx)$, y se usa $S_0(x)-x S_0'(x)=2\Phi(-\sqrt x)$.

### 3. Potencias negativas de la longitud sesgada

Se tiene
$$
       Q(G/H\le r)\le C\sqrt r\quad(0<r\le1),\qquad
                       Q(G/H>R)\le C e^{-c_1 R}\quad(R\ge1).
 \tag{DosBordes}
$$
Para el segundo lado basta usar $2 S_\delta(R/2)$ por $G\le 2(G-HR/2)_+$ para $G>HR$. Para el primero se usa $p\,\mathbb E^\circ\min(G,Hr)=1-S_\delta(r)$ como mayorante. En espacio se aplica (Corto) de [bloque](manuscrito_paisaje.md#capitulo-35) a los dos enteros adyacentes a $Hr$ y la concavidad de la raíz para la interpolación, incluyendo el valor cero.

En tiempo, sea $t=Hr$. Todos los posibles orígenes a tiempo cero de caminos hacia la fila cero en tiempo $t$ están en $[-P_t,0]$ donde $P_t$ tiene ley de Poisson de media $t$ y es independiente de la entrada. En efecto para ir hasta la fila más lejana hacia atrás se toma la última marca disponible en la fila corriente y se retrocede una fila en cada paso. Los tiempos entre pasos tienen ley exponencial de media uno e independencia por usar cada vez una nueva fila. Por (Entre), si $d(0)$ es constante en todo el intervalo, $d_0(t)=d_0(0)$. La probabilidad de un evento en $(0,t]$ está pues acotada por
$$
       \sum_{m\ge0}\mathbb P(P_t=m)\mathbb P(J^R\le m)
                  \le C\delta\,\mathbb E\sqrt{P_t}
                  \le C\delta\sqrt t\le C'\sqrt r ,
$$
usando traslación y (Corto). Esto prueba (DosBordes).

Por consiguiente, para cada $a>1/2$ fijo y algún $e_a>0$,
$$
        \boxed{\quad p H^{1-a}\mathbb E^\circ G^a
                    =\mathbb E |Z|^{2a-2}+O_a(S^{-e_a}).\quad}
 \tag{MomentoConTasa}
$$
En efecto la expresión izquierda es la esperanza de $(G/H)^{a-1}$ bajo $Q$. Para $a>1$ basta (EsperaConTasa) en las dos sumas y el control de momentos. Para $a=1$ ambos lados principales son uno. Para $1/2<a<1$ sustituimos en ambas leyes la variable de longitud normalizada por su máximo con $r=S^{-e}$, usando $e$ de (BrechaConTasa). La variación de esa función potencia recortada es $r^{a-1}$, de modo que la diferencia cuesta $O(r^a)$. Por (DosBordes) y su versión normal el costo de reponer las potencias es $O_a(r^{a-1/2})$ en cada ley, sumando por anillos diádicos hacia cero. Esto da la tasa local uniforme sin hipótesis de renovación.
