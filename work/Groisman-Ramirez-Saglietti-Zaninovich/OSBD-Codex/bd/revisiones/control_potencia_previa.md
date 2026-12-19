# Potencia previa a la activación. Control de la prueba de las bandas

**Dictamen favorable a (V1)–(V17)** de la segunda adenda de [135.md](135.md), 15 de diciembre de 2026, SHA-256 **fb44b5008ce0712ecf9dc0150ee7adea281b38140be56b5d650d202d1bf4044d**. También es favorable el control de la extensión [bandas_potencia.md](bandas_potencia.md) §§1–7, (B1)–(B8), SHA-256 **69f5baf631d7c28df0c05e9f43d949226c2b0216dfc02b09698ebceaecf8bb43**. No encontré un salto lógico ni un supuesto circular en esas deducciones. En la adenda de este informe doy una simplificación común que permite usar un número fijo de tramos de reserva aun en la prueba de (B7).

15 de diciembre de 2026, 06:35 -0300, Santiago. Revisión interna de una propuesta de otro investigador. Conocía el argumento de la martingala con desplazamiento oblicuo, en cuyo desarrollo previo a [128] participé, y había trabajado sobre versiones anteriores de competencia de franjas y revisado la prueba del piso de parejas. La elección de umbrales, la transferencia entre bandas y el tratamiento de las dos alas no son míos. Hice el control partiendo de las fuentes, sin utilizar los veredictos anteriores como premisas.

## 1. Alcance y dependencias

En BD bilateral clásico, con adhesión lateral y Poisson independientes de tasa uno en toda la recta, bajo la ley ordinaria, se obtiene en cada compacto interior de precios una potencia positiva para el largo de la preimagen por $R=-g'$ de un intervalo de radio $\beta$. En particular se obtiene una mejora de potencia en la varianza de la lectura afín a destino y edad deterministas, uniforme en dicho compacto. La dirección vertical en el plano está incluida. El argumento no da el exponente óptimo ni una estimación simultánea para una familia de tiempos.

Cotejé los siguientes insumos.

* [001 v2 §1](../avances/001_insercion.md) y [002 v2 §§1–4](../avances/002_afin.md), en especial (9) y (10), para conos, esperas, accesos, corrección por desplazamiento y control en dirección interior. La probabilidad de una falla de acceso está incluida en (10). En una conexión ausente jamás se concatena el valor cero.
* [007 v2 §1](../avances/007_equilibrio.md) y [128 v1 §§1–2](../avances/128_terminal.md), o [03 v2 §§1, 4–5](../prueba_kpz/capitulos/03_equilibrio.md) y el margen de [04 v2](../prueba_kpz/capitulos/04_franjas.md), para (931) y la martingala a precios con apoyo interior. Del equilibrio sólo se utiliza la existencia con primera media y flujo correctos. De (931) se necesita que $R$ alcance un intervalo abierto en torno a cero y que los apoyos de precios de un compacto interior estén en un compacto de velocidades interior. Ya bastan la diferenciabilidad interior de $g$, la simetría y $g(1)<g(0)$ de [009 v2](../avances/009_frente.md), trabajando con compactos de precios en $(-r_*,r_*)$.
* (524) de [082 v1 §7](../avances/082_hueco.md), o (7.9) de [07](../prueba_kpz/capitulos/07_parejas.md), únicamente en la recta a una edad fija suficientemente grande. Este piso es anterior a la activación uniforme. No intervienen el paso a equilibrio de §8, la exclusión de la faceta a partir del piso ni un control del precio de un encuentro escogido a posteriori en las losas de prueba.
* [132 v1 §§2–4](../avances/132_reserva.md), para (960)–(962), la comparación de dos copias y la reserva. Se reusan los argumentos y se verifican sus márgenes. Para las alas muy desiguales el enunciado con $s\ge t/10$ no se aplica literalmente.
* Sólo para el paso temporal se requieren (976) de [134 v1 §§1–2](../avances/134_recorte.md) y (979), (987) de [135 v1 §§1–4, 6](../avances/135_origenes.md). [134] usa los cobros de una marca y el recorte, sin (559). La misma ruta está en los capítulos [06 §4](../prueba_kpz/capitulos/06_separacion.md) y [08](../prueba_kpz/capitulos/08_origenes.md). No hace falta la conclusión de [136 v1](../avances/136_casi_potencia.md).

## 2. El centro, los defectos y la elección del récord

En la vertical $d=q=0$ y las alas son iguales. En (B2) se fija para toda la escala $K$ el punto medio $d$ del intervalo angular de radio $2^{-K-1}$ y se toma $q=R(d)$. Es lícito cambiar el precio del fallo inicial porque el precio nuevo está a distancia $\le 2^{-K-1}$ del anterior y por ello la banda entera del fallo cabe en la de radio $2^{-K}$ en torno a $q$. Así cada ala en cada índice usado tiene longitud $\ge 2^{-o(K)}$. Conservar el mismo $d$ al pasar de $k'$ a $k$ es esencial. Para una ala constante en un precio extremo se usa el extremo exterior del intervalo cerrado de apoyos. La continuidad de $R$ permite hacer esto incluso sin saber que $v$ sea diferenciable.

Escribo $j=v(q)$, $a=a_k$, $\beta=\beta_k$. Si $y$ está en la banda completa, integrando $R-q$ entre $d$ e $y$ se obtiene
$$
             0\le j-qy-g(y)\le\beta |y-d|.
$$
El precio $q$ se cobra por el desplazamiento real en cada tramo, aunque se hayan redondeado las posiciones. Los términos de redondeo se cancelan al sumar esos pagos.

**(V2).** Para $s\ge C a^{-2}$ y $J=\lceil1/a\rceil$, cada pieza dura $u=s/J\ge as/2$. Su desplazamiento difiere de $du$ en $\le au/2+2/J+1$. La dirección está en un compacto interior ampliado. El error de sustituir por la dirección truncada a $[d-a/2,d+a/2]$ cuesta una constante en premio por Lipschitz. El desplazamiento inicial descontando el centro cuesta $\le as/2+3$, y el cono de radio $20u$ desde la partida sólo exige sumar $21u$ a esa distancia al descontar $d$. El fallo de cualquier cono o acceso se paga por $C(1+s)J e^{-c as}$ en la media total. En acceso se suman los defectos de las piezas, usando (10) integrado hasta $u$ y el techo determinista $C(1+u)$ más allá. Para $s<C a^{-2}$ basta el coste crudo. Al pasar al supremo normalizado por $s^\gamma$, $\gamma=1/4$, esto da (V2), con margen en el término $a^{-4}t^\gamma$.

**(V3).** Con $N=\lceil t^8\rceil$, la media sobre $N\le i<2N$ del incremento de la media de la recta menos $tj$ está bajo $C\sqrt{Nt\log(2+Nt)}/N$ por (9) y superaditividad. Para un $i$ determinista con esa media del incremento $\le1$ y los destinos $n_\pm$ prescritos, cada lectura
$$
       Y_\pm=h_{n_\pm}((i+1)t)-h_0(it)+q n_\pm-tj
$$
tiene esperanza $\le1$ y parte negativa de primera media $\le F_k(t)+O(1)$. En acceso ordinario el premio ordinario domina incluso al restringido con piso. En fallo la espera paga una diferencia del perfil de edad $it$, de primera media polinómica e independiente del fallo exponencial.
La distancia $at+O(1)$ supera $\log^3(2+(i+1)t)$ y está por debajo de $c_0((i+1)t)^{1/6}\asymp t^{3/2}$. Por tanto (524) y $\mathbb E|Y_\pm|\le1+2\mathbb EY_\pm^-$ prueban el piso. Esto es uniforme en todos los $k,t$ del rango indicado.

**(V4)–(V5).** En el primer cruce, $t_k\ge1/(\Lambda\beta a)$. Para $\Lambda>2C$ el último término de (V2) queda absorbido y los otros dos dan cruce a más tardar en $2^{2k+o(K)}$. Por (V3) en el cruce, $t_k\gtrsim\beta^{-2}a^{-1}/\log^2(2+t_k)$, con constante que puede depender de $\Lambda$. Así $\log_2t_k=2k+o(K)$. El fallo en $s_*=t_k/2$ implica
$$
     \frac{\widehat F_k(s_*)}{s_*^\gamma}
                    >\Lambda\beta a s_*^{1-\gamma}=2^{k/2+o(K)}.
$$
Por tanto ni la unidad ni las edades menores que uno impiden elegir el cociente de un único defecto de ensayo al menos la mitad de ese supremo. Para el elegido $t,n$ se tiene $F_k(t)\le2\mathbb ED_k(t,n)$ y $F_k(s)\le2Q(s/t)^\gamma$ en $1\le s\le t$. No se necesita que el supremo se alcance. Si $t\le2^{2k-\eta K}$ para algún $\eta>0$, el lado derecho de (V2) dividido por $t^\gamma$ es despreciable frente al piso anterior, pues los exponentes de los términos crecientes se reducen al menos en $\eta K/4$. Quedan las escalas de $t,Q$ y $Q\ge\Lambda\beta at/2$.

## 3. Comparar un cruce anterior con el récord

Para $k'<k$, $a'=a_{k'}$, $G=a'/a$, $J=\lceil8G\rceil$, se tiene $8G\le J\le9G$. Si $s\ge C a^{-3}$, $s/J\ge C a^{-2}/(9a')\ge (C/9)(a')^{-2}$. Los desplazamientos redondeados están en la banda de $k'$ porque $2/J+1\le2$. En el recinto global cabe cada recinto de $k'$, por
$$
          as/2+3+100a's/J+5\le100as+5.
$$
El fallo de algún acceso restringido cuesta a lo sumo $C(1+s)J(a')^{-1}e^{-c as}$ en la media, usando $a's/J\ge as/9$. La cota $C a^{-6}$ lo absorbe, junto con las edades menores. Al tomar el supremo en la envolvente, la contribución de los tramos queda bajo $J\widehat F_{k'}(t_0/J)$, $t_0=Jt_{k'}$. El error adicional $Ca^{-6}t_0^\gamma$ es despreciable frente a $\beta_{k'}a't_0$ por (V4). Éste es el paso geométrico de (V6).

En (V7), $u\in[t_0,s]$, la partición indicada tiene cada duración entre $t_0/8$ y $t_0$. Por ello el fallo total es despreciable aun con el coste del defecto y las $O(s)$ posibilidades. El rango $u<t_0$ se cubre con $F_k(t_0)$ directamente. La comparación de (V6) con la mitad del cociente anterior al cruce da (V8), que excluye $t\le t_0$. Entonces (V7) aplicada en $t$ da $Q\le C\Lambda H\beta at$, $H=2^{k-k'}G$. El piso de elección de $t$ da $Q\ge(\Lambda/2)\beta a s_*^{1-\gamma}t^\gamma$.
Esto da la relación entre $t$ y $s_*$ de (V9). El techo para $u\le t_0$ viene de (V6) con la envolvente y para $u\ge t_0$ de (V7), usando en ambos $Q/t\ge\Lambda\beta a/2$. Para $1/M\le u<1$ la extensión resulta del coste acotado y $\beta a t_0^{1-\gamma}M^{-\gamma}=2^{k/2+o(K)}$ si $k-k'$ es fijo. Esta restricción se cumple en los dos usos.

## 4. Martingala, ventanas y todos los cortes

Fijo el precio $r$ de la pieza y denoto $b=u/M$ la duración de una sección. Con $d\in\partial v(q)$ fijo, sea
$$
        D_r=v(r)-v(q)-(r-q)d+|r-q|a\ge0.
$$
En la vertical $D_r=v(r)-j+|r|a$. En la exploración inversa de la lista, el potencial de (3.5) promedia la entrada estacionaria. Para una lista actual cualquiera, el incremento de martingala en duración $w\le b$ tiene media condicional cero y primera norma $\le C(F_k(b)+bD_r)$. Para $d=q=0$ el competidor en el potencial es la posición ganadora en la entrada antes de revelar la losa. Puede volver a sí misma por espera. En esa posición el defecto frente a $wv(r)$ está bajo el defecto de la banda a desplazamiento cero más $w(v(r)-j)$.

Para el caso inclinado se ensaya $n$ más próximo a $dw$ en (933). La elección de la posición se hace en $B_n$ antes de revelar marcas. En acceso, la parte negativa se paga con el defecto del precio $q$ en la banda más $w\{v(r)-v(q)-(r-q)d\}+|r-q|$. Al fallar, la esperanza del exceso inicial $(B_n-B_0)^+$ multiplicada por la probabilidad de fallo está acotada por $(1-\alpha_w)wv(r)/\alpha_w$.
Para $w$ grande el fallo es exponencial y para $w$ acotado basta la cota inferior de la martingala $-wv(r)$. Las constantes del compacto son uniformes incluso con precios variables y con soporte aleatorio de la lista.

Esta primera norma vale también condicionalmente después de cualquier parada en el recorrido inverso, para el incremento restante. El reloj en cada sitio se consulta hacia atrás con la marca ya incluida al alcanzarla. Por la desigualdad maximal del módulo, un nuevo desplazamiento mayor que el doble de la cota de primera norma tiene probabilidad condicional $\le1/2$. El exceso al cruzar es a lo sumo $v(r)$. Iterar da la norma exponencial condicional. A parámetro $\theta$ con $\theta(F_k(b)+bD_r)$ pequeño, el desarrollo con incremento centrado cuesta $\exp(C\theta^2(F_k(b)+bD_r)^2)$. Al componer las $M$ secciones se usa esa cota condicional. Las listas sucesivas no se modelan como independientes. El factor $\sqrt M$ de (V10) y (B3) es correcto. (3.6) sólo se necesita para la lista inicial singleton.

En una ventana de radio $ab/16\ge1$ se prolonga al sitio más próximo al centro final más $db$. El desplazamiento difiere de $db$ en $\le ab/8$. El acceso ordinario tiene probabilidad al menos una constante del compacto y en la vertical al menos $3/4$. La parte negativa del premio corregido en acceso tiene media condicional $\le F_k(b)+CbD_r$. Para el factor exponencial se usa $e^x\ge1+x$ en acceso y cero fuera de él. Su esperanza condicional queda separada de cero al reducir el parámetro. El techo al destino fijo de duración $u+b$ usa $M+1$ secciones de duración $b$ al mismo parámetro. En radio menor que uno bastan dos destinos. La posición y la lista se eligen antes de revelar esa losa adicional, que sólo sirve para estimar la ley de la ventana.

Para verificar (V11)–(V12), en el nivel $l$ de las bisecciones se consultan $2^l$ piezas y en cada una a lo sumo $C(b'+2)Mt/u$ ventanas, $u=2^{-l}s$, $b'$ el entero que mide el desvío en unidades de $at$. Cuando el radio de cada ventana es menor que uno se usa que $au<16M$, así que la misma cuenta cubre los sitios individuales. La unión con presupuesto proporcional a $1+l+\log(Mt/s)+\log(b'+2)+x$ es sumable. El último paso diádico está en $[1,2)$. Una espera de duración menor que dos permite redondear un corte hacia fuera, manteniendo el desplazamiento y con pérdida acotada en la corrección temporal. Esto cubre incluso el lado previo de un salto, o el posterior dejando el salto al prefijo. Los puntos añadidos están en el tubo ampliado en tres. Al descomponer en piezas completas se suma contra $2^{-l\gamma}$, tanto para la normalización por $t$ como para la de (B3) por $s$.

En cada inicio de losa el redondeo del centro en unidades $at$ cuesta $\le1/2$ y el cambio de código es $\le b_i+2$. Fijados centros y enteros, las variables de las losas son independientes, ya que en esta etapa se evalúan en las losas mismas. No se incluyen las prolongaciones auxiliares en el evento. (V11) implica, con una constante suficientemente grande,
$$
     \mathbb E\exp(G_{z_i,b_i}/(CE))\le C(Mt/s)^C(b_i+2)^C .
$$
Al usar Markov y aumentar la constante del techo, el producto de las cantidades de cambios queda absorbido y la suma sobre los $b_i$ da fallo exponencial en $N$. Es importante no condicionar la independencia en que el código haya sido recorrido. La unión se efectúa antes de seleccionar una lista y admite todos los retornos.

Con $y(u)=\sigma(X(is+u)-X(is)-eu)$ y $z=y(s)$, los dos precios prueban
$$
    \max(y(u),z-y(u))\le (2G_{z_i,b_i}-Z_r^{(i)})/\kappa
                                        +\epsilon_e s .
$$
El supremo a izquierda es al menos $\max(0,z)$ y su doble menos $z$ domina $D_i^\pi$. Al sumar, $|\sum z|\le1$ por redondeo. Con (V12) el término a absorber es $C E/(\kappa at)$ por el desvío total. El coste global del premio a precio $r$, por (10) con $e\in\partial v(r)$, es $O(\sqrt{Ns\log(Ns)}+1)$ salvo fallo $o(1)$. Al dividir por $N\kappa at$ es $\le2^{-cK}$ porque $N=\lceil t^3\rceil$, $s\le t$, $\kappa at=2^{k+o(K)}$. Se obtienen (V13) y (B4), conservando $s$ en el término $\epsilon_e s/(at)$ de la segunda. Ningún techo simultáneo en un sitio microscópico aleatorio se ha tomado de una estimación puntual sin pagar el coste de las ventanas y los códigos.

## 5. Tramos de ensayo, conectores y reserva

Los $m$ ensayos por grupo usan dominios deterministas de radios $4w$ y separación entre centros $\lceil10w\rceil$. Cada ensayo individual incluye sus dos puntas libres y toda la lista restringida. Son independientes y sus leyes dentro de un grupo coinciden. La corrección por el desplazamiento no cambia en las traslaciones enteras. Ninguna posición ganadora participa en la elección de los dominios. Las listas se eligen dentro de las losas de los grupos antes de consultar los conectores.

En unidades centradas en $d$, cada punta queda a distancia $\le4w+(m-1)\lceil10w\rceil$ de la referencia. Dos errores así más $\delta at/10$ están por debajo de $\delta at/2+2$. El centro de referencia se desvía de $d$ a lo sumo $4at$ en desplazamiento acumulado. Aun con el conector doble, su recinto añade $\le200\delta at+5$. Las franjas y todos los conectores caben por tanto en el recinto del defecto medido. La corrección total se suma, incluido el último ajuste a $n$. Se puede pagar la media de cada defecto de conector con $F_k(2\delta t)$, aunque los dos extremos estén elegidos por lo visto en las otras losas. El fallo de algún acceso se paga aparte, a coste determinista $O(t)$ multiplicado por una probabilidad exponencial en $a\delta t$ salvo factores subexponenciales en $K$.

En el fallo de un grupo se utiliza la ruta completa de reserva. En la vertical los $J_*$ tramos iguales tienen duración $2^{2k+o(K)}$ y cada uno toca a lo sumo una franja del grupo por la desigualdad de diámetro de V.6. En la versión (B6), si $b$ es la duración de un tramo, $b\le t/2$ y el error del desplazamiento respecto de $db$ es $\le ab/2+2b/t+1\le ab/2+2$. Cada recinto cabe globalmente, pues su radio es $\le50at+5$ y el centro inicial dista de la referencia a velocidad $d$ en $\le at/2+3$. Las divisiones de las losas son deterministas. El término $10$ en el diámetro se absorbe porque $w\to\infty$. Las posibles intersecciones con una franja se identifican antes de mirar las marcas. Basta que el intervalo espacial del recinto y la franja coincidan alguna vez para descartarla, sin preguntar si las rutas realmente se tocan.

El fallo del grupo implica los fallos de los $m-1$ ensayos restantes, independientes entre sí y del defecto restringido de ese tramo. No se restringe el suceso de éxito del otro grupo en esta cota. Sumando los dos posibles grupos y los tramos se paga a lo sumo
$$
       8Q p_*^{m-1}\sum_i (b_i/t)^\gamma
                    \le 8Q p_*^{m-1}(\#\text{tramos})^{1-\gamma}.
$$
Aquí $b_i$ son las duraciones de reserva. El pago por impedir concatenación en fallo de acceso sigue siendo $o(1)$ incluso si $J_*=2^{o(K)}$. La estimación no usa la independencia de un ensayo respecto de una ruta sin restricción, ni supone que dos visitas a una columna tengan relojes distintos. Con (V5) y el coste de los conectores se obtienen (V15) y (B6).

## 6. Los dos regímenes y las constantes

### 6.1. Salto de umbral anómalo

La elección de $\log P$ de V.7 funciona porque $\log G_0=o(K)$, $\log(t_k/t_{k-1})=o(K)$ y el cociente de esta última cantidad por $1+\log G_0$ diverge. Aquí $G_0=G$ en la vertical. De (V8)–(V9) se deduce $t/t_0\gg P^A$ para cada $A$ fijo, pues al descender del primer cruce al récord sólo se pierde una potencia fija de $G_0$. La estimación $Q/(\beta at)\le C\Lambda G_0$ queda disponible antes del argumento de precios.

Con $\kappa=\beta P^{-12}$ se eligen $\gtrsim P^{12}$ intervalos disjuntos de radio $\kappa$ en cada región de precios. Sus intervalos de apoyos están ordenados y la suma de los diámetros es a lo sumo la longitud angular total en la zona. Para una región exterior del signo $\sigma$ dicha longitud es $\le A_{k-1}^{\sigma}\le G_0 A_k^\sigma$.
En la zona central de la versión general hay que usar el lado corto como en (B7), para que la longitud sea $\le a$. Los apoyos elegidos pueden ser múltiples. La cota del diámetro controla a la vez la diferencia entre cualquier apoyo elegido y el cociente incremental vecino por convexidad.

La velocidad deseada en coordenada centrada es $x=(n-dt)/((1-3\delta)t)$ de módulo $\le0.6a$. Entre un apoyo central $z=e_0-d$ de módulo $\le a$ y un apoyo exterior $u=e_\sigma-d$ del lado correspondiente, la fracción de tiempo del centro es $\ge1/5$. Por ejemplo si $u\ge a$ y $z\le x$, $(u-x)/(u-z)\ge(u-0.6a)/(u+a)\ge1/5$. Si $x=z$ basta el centro. La suma de los módulos de los dos desplazamientos es $\le (|x|+2|z|)t$. Por ello con $H'=A_k^\sigma/a$ el tiempo en la velocidad exterior es $\le3t/H'$. Al suprimirlo cuando dura menos de $\delta t/(100G_0H')$, se cambia el desplazamiento en $\le\delta at/50$. Queda (B5) y en la vertical (V14). Esta parte justifica la independencia de la pérdida aditiva respecto de $G_0$.

En V.7 el paso de (V9) a $F_k(u/M)\le C G Q M^{-1}(u/t)^\gamma$ usa $M\le t/t_0$, que vale para $M=\lceil P^{100}\rceil$. En (B8) no se puede usar esa restricción cuando $H'$ es grande. Comprobé por separado los cocientes que salen de (V9), con $s$ la duración del ensayo y $H'=1$ en el centro. Al dividir $\sqrt M F_k(u/M)$ por $Q(u/s)^\gamma$ quedan, salvo un factor $C G_0$,
$$
  (t_0/t)^{3/4}M^{1/4}(s/t)^{1/4},
       \qquad (s/t)/\sqrt M .
$$
Para $M=\lceil P^{100}(H')^{1/4}\rceil$ las potencias de $H'$ son $-3/16$ y $-9/8$. El precio de inclinación, en las mismas unidades, cuesta $\le C G_0/\sqrt M$. Esto permite $E=QP^{-40}(H')^{-1/8}$ y $E\ge s^\gamma$ porque $\log_2(Q/t^\gamma)=k/2+o(K)$. En (B4) el término determinista queda bajo $C G_0P^{-12}$, y el término de las ventanas y los códigos se paga por
$$
    C\Lambda G_0 P^{-28}(H')^{-1/8}
                         (1+\log(PG_0H'/\delta))\le P^{-27}
$$
para $K$ grande, usando $G_0=P^{o(1)}$. La misma absorción del logaritmo en (V12) da el presupuesto $NQ P^{-30}$ para las partes positivas. Para las negativas se suma el defecto global de la lista, despreciable en esas unidades.

La segunda codificación de V.7 es distinta de la de (V12). Entre dos cambios hay que gastar más de $w/2$ de variación del centro. Por tanto la suma de los módulos de los cambios en unidades $w$ es $\le3\sum D_i^\pi/w$. Con el coste de las piezas de premio bajo queda bajo $N P^{-9}$ tanto esa suma como el número de excepciones. Las composiciones con signos y las elecciones de excepciones tienen logaritmo $\le C N P^{-9}\log P\le NP^{-8}$. Para cada código, la franja ordinaria de radio $2w$ se incluye por traslación entera en la ensayada de radio $4w$, independientemente en cada losa. De ahí el factor $(1-p)^{N(1-P^{-9})}$. Si $p>P^{-7}$, el producto con $e^{NP^{-8}}$ tiende a cero, incompatible con la probabilidad de la ruta. La pérdida al volver a $q$ se cobra con $\sum |e_i-d|s_i+16w\le C at$, uniformemente en las razones de las alas.

### 6.2. Escala estable

Escribamos $g_i$ para la suma de variaciones logarítmicas no negativas de las alas. En la vertical basta una de ellas. La suma desde $K/3$ es $o(K)$, así que $J_K$ y $\eta_K$ pueden elegirse con los límites del texto y $J_K\sum g_i/\eta_K=o(K)$. Las ventanas de longitud $J_K$ con variación mayor que $\eta_K$ son $o(K)$ en número. No basta con descartarlas por su número. (B7) implica para cualquier conjunto $E$ de índices, $K/2\le k\le K$ y $L$ fijo,
$$
   \sum_{k\in E}\log_2^+(t_k/t_{k-L})
               \le C L\left(|E|+\sum_{i\ge K/3}^{K}g_i\right).
$$
Por tanto las ventanas descartadas aportan a lo sumo $o(K)$ a la suma con signo. La suma total por telescopía es $LK+o(K)$, de donde (V17) simultáneamente en ambas alas. El paso a (V8) usa $21/16>1$ y el hecho de que $G\to1$, incluido el factor $\lceil8G\rceil$ que no tiene que converger a ocho.

Interpolando ahora entre los dos extremos, uno de los dos $H_i=A_k^i/a$ vale uno. De la fórmula de las duraciones y $|x|\le0.6a$ sale $t/(10H_i)\le s_i\le2t/H_i$. Por estabilidad de cada ala, para el vecino exterior a distancia $\kappa=\beta P^{10}$, $P^{10}+1\le2^{J_K}$, el exceso de cociente incremental sobre el apoyo elegido es $o(H_i a)$. En (B4) se multiplica por $s_i/(at)$, dando $o(1)$ sin exigir que las dos alas sean comparables.
Con $M=\lceil P^{10}H_i^{1/4}\rceil$ y $E=C Q P^5 H_i^{-1/8}$, la primera parte de (B3) se paga por $C Q P^{5/2} H_i^{-3/16}$ en las unidades $(u/s)^\gamma$, la segunda por $C Q P^5 H_i^{-1/8}$. Para $u/M<1$ se usa $Q M^{-\gamma} t^{-\gamma}\to\infty$. La ventana en (B4) cuesta a lo sumo $C_L\Lambda P^{-5}H_i^{-1/8}(1+\log(P H_i/\delta))=o(1)$ y se obtiene el seguimiento. El precio a $q$ de toda la ruta está a pérdida $\le\beta A_k^i N s_i+O(\sqrt{Ns_i\log(Ns_i)}+1)\le5NQ/\Lambda$, con $3NQ/\Lambda$ suficiente en la vertical.

Para (960)–(961) se usa $s_i+\delta t\le t$, y el extremo más próximo al centro final de la primera franja más $d\delta t$ requiere un desplazamiento de conector que difiere de $d\delta t$ en $\le a\delta t/2+2$. Basta el defecto de (V2) y el acceso ordinario. La esperanza de la exponencial con sólo restricción de destino queda acotada de igual modo. (962) usa sólo el presupuesto en unidades $wN$. Con $m,\delta$ fijos, $\sum D_i^\pi=o(Nat)$ lo da incluso si $s_i/t$ es pequeño. En efecto las piezas ordinarias quedan comprendidas por traslación en el ensayo y las excepcionales usan la ventana de llegada en el centro del corte siguiente. Por código estos máximos son independientes. El coste logarítmico por pieza del conjunto de códigos y de las excepciones tiende a cero. Así, con $Y$ definido como en la adenda y el precio $q$,
$$
      \mathbb E Y\ge 1-C\lambda/\Lambda-o(1),\qquad
      \mathbb E\max(Y_1,Y_2)
           \le1+C(\lambda^2+\lambda\delta^\gamma)+o(1).
$$
Por independencia e identidad de las leyes, $\mathbb E|Y-\mathbb E Y|\le2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y)$. Al fallar la franja, $|Y-1|\ge1-e^{-\lambda\tau}\ge\lambda\tau/2$. Se sigue el techo $C_\tau(\lambda+\delta^\gamma+1/\Lambda)+o(1)$ para $p_*$. No hay división por un parámetro que tienda a cero en $K$. Con $m=8$, $\lambda=\delta^\gamma$, $\Lambda=\delta^{-1}$, el exponente final es $7\gamma-(1-\gamma)=1$. Las constantes previas a fijar $\delta$ no dependen de $L$ ni de la constante obtenida en (B7). Ambos pueden elegirse después. Esto completa el control de la contradicción.

## 7. Salida

Si ninguna potencia sirve en el compacto se obtiene una sucesión de radios diádicos como al inicio, eligiendo primero exponentes que decrecen a cero y radios cada vez menores donde se viola la cota con constante uno. Descartarla prueba la afirmación con algún exponente y una constante uniforme. El intervalo de apoyo a $q$ tiene diámetro cero por la cota de bandas y, para $q,q'$ del compacto, la diferencia de apoyos es a lo sumo $U_q(|q'-q|)$ por orden. En particular $v'$ es localmente Hölder. En la vertical bastaba $d=0$ y el control en ese solo precio.

A orden fijo $p\ge2$, en (979) con $c=v'(q)$, $A=C\sqrt p(\log(2+T)+p)$, se tiene $D\le C h^{1+\alpha}$ para $h$ pequeño. Basta $h=T^{-1/(2+\alpha)}$ para obtener
$$
 \|W_T(q;0)-Tv(q)\|_p
                  \le C_p T^{1/(2+\alpha)}\log^2(2+T).
$$
La varianza es a lo sumo el cuadrado de ese techo para $p=2$, que da el exponente indicado. En tiempos acotados basta el cono, con la cota lineal de varianza a tiempo pequeño de (8).

---

## Adenda propia. Un único índice, una reserva fija y un único argumento de premio

15 de diciembre de 2026, 06:39 -0300, Santiago. Propuesta nueva, separada del veredicto anterior y sujeta a control. Se aplica a las dos alas de (B2), con la vertical como caso particular. Se pueden conservar (V2)–(V5), (B3) y (B4) y sus pruebas. Las siguientes sustituciones acortan el resto.

### A. Selección del índice y un solo techo transferido

Bajo el fallo inicial, sea $L_K=\sqrt{K/(1+\log(1/a_K))}\to\infty$, de manera que $L_K(1+\log(1/a_K))=o(K)$. Elegir $k$ que maximice
$$
           t_k\,2^{-7k/4}(A_k^+ A_k^-)^{L_K},
                     \qquad K/4\le k\le K .
 \tag{P1}
$$
Por (V4) el logaritmo en base dos del objetivo es $k/4+o(K)$ uniformemente, luego $k/K\to1$. En la vertical se puede tomar $a_k^{L_K}$ como último factor. Para todo entero fijo $l>0$ ponemos $k'=k-l$ y
$$
     G_0=\max_\sigma A_{k'}^\sigma/A_k^\sigma,\qquad G=a_{k'}/a\le G_0,
          \qquad H=2^lG,\qquad t_0=\lceil8G\rceil t_{k'}.
$$
Por elección del máximo,
$$
                   t_k/t_{k'}\ge 2^{7l/4}G_0^{L_K}.
 \tag{P2}
$$
Hay dos posibilidades tras extraer subsucesión. Si para algún $l$ fijo se tiene $G_0\ge1+\epsilon$ a lo largo de una subsucesión, fijamos ese $l$. El cociente de tiempos supera toda potencia fija de $G_0$ por un factor que diverge. En caso contrario, para cada entero fijo las dos razones tienden a uno. En este caso fijamos $l$ grande y elegimos por diagonal $J_K\to\infty$ con $J_K=o(K)$ y $A_{k-J_K}^\sigma/A_k^\sigma\to1$ para ambos signos.

Para cualquier $M=2^{o(K)}$, basta la transferencia
$$
        F_k(u)\le C\Lambda H\beta a
                     (u+t_0^{3/4}u^{1/4}),\qquad 1/M\le u\le t .
 \tag{P3}
$$
En efecto, para cada duración $z\le u$ de la definición de $F_k$ se toman
$$
              J(z)=\max(\lceil8G\rceil,\lceil z/t_{k'}\rceil)
$$
partes de duración $b=z/J(z)\le t_{k'}$. Los recintos de $k'$ caben por el mismo cálculo de (V6). Si $z\ge C a^{-3}$ se tiene $b\ge\min(za/(9a_{k'}),t_{k'}/2)$, suficiente para el acceso restringido de la banda anterior. Cuando $J(z)=\lceil8G\rceil$ el coste del fallo de concatenación en primera media es $\le C a^{-6}$ como en §3. En la otra alternativa es $o(1)$ uniformemente, pues $b\ge t_{k'}/2$, $J(z)\le C t$ y $a_{k'}t_{k'}$ crece exponencialmente en $K$. Para $z<C a^{-3}$ se paga el mismo $Ca^{-6}$ con el coste crudo. Los defectos de las partes de duración grande suman en primera media a lo sumo
$$
   J(z)\Lambda\beta_{k'}a_{k'}t_{k'}^{3/4} b^{1/4}
       \le \Lambda H\beta a\, (t_0+2z)^{3/4} z^{1/4}
$$
por el cruce de $k'$. Se puede absorber $Ca^{-6}+1$ para todo $u\ge1/M$ porque $\beta a t_0^{3/4}M^{-1/4}=2^{k/2+o(K)}$. Esto prueba (P3).

Aplicando (P3) en $t$ y usando la elección del récord,
$$
 \tfrac12\Lambda\beta a s_*^{3/4}t^{1/4}
                \le Q\le C\Lambda H\beta a(t+t_0^{3/4}t^{1/4}).
$$
El último sumando de la derecha es $\le Q/2$ en los dos casos. En el primero $H(t_0/s_*)^{3/4}\to0$ por (P2). En el segundo su límite superior es $\le C 2^{-5l/16}$, suficientemente pequeño fijando $l$ grande. Así
$$
           Q\le C\Lambda H\beta at,\qquad
                  t\ge c s_* H^{-4/3}.
 \tag{P4}
$$
En el primer caso $P=t/t_0\to\infty$, $G_0=P^{o(1)}$, $P=2^{o(K)}$. En el segundo $H$ es acotado y podemos elegir $P\to\infty$ tal que $1+P\le2^{J_K}$. En ambos $l$ es fijo. Se evitan (V16), las sumas de ventanas de (V17) y los techos separados de (V6)–(V9).

### B. Un criterio común para las velocidades y los precios

Usamos una o dos velocidades $e_i\in\partial v(r_i)$ con $|r_i-q|\le3\beta/2$ y duraciones $s_i>0$ con $t/s_i=2^{o(K)}$. Pedimos
$$
 \begin{aligned}
   \sum_i s_i&=(1-3\delta)t,\qquad
   \left|\sum_i(e_i-d)s_i-(n-dt)\right|\le\delta at/10,\\
   \sum_i|e_i-d|s_i&\le4at,\qquad
                    \epsilon_{e_i}s_i=o(at),
 \end{aligned}
 \tag{P5}
$$
donde $\epsilon_{e_i}$ corresponde a un vecino $r_i+\sigma_i\kappa$ de ese ensayo en (B4). No se pide comparar los cocientes $t/s_i$ entre sí.

En el primer caso tomamos $\kappa=\beta P^{-1/4}$. Como en §6.1, en $\gtrsim P^{1/4}$ ventanas disjuntas de radio $\kappa$ de cada zona elegimos una de variación angular $\le C G_0 A_k^\sigma P^{-1/4}$ en el exterior de signo $\sigma$ y $\le C a P^{-1/4}$ en el centro del lado corto. En el exterior se usa $\beta<\sigma(r-q)<3\beta/2$ y en el centro $\beta/4<\sigma_0(r-q)<\beta/2$ con $A_k^{\sigma_0}=a$, dejando margen para los vecinos. Una velocidad central $e_0$ cumple $|e_0-d|\le a$. Una exterior $e_\sigma$ cumple $\sigma(e_\sigma-d)\ge A_k^\sigma$. Interpolamos $x=(n-dt)/((1-3\delta)t)$ como en §6.1. La suma de desplazamientos en módulo queda $\le3at$. Si un ensayo dura menos de $\delta at/100$, se lo incorpora al otro. Al ser las velocidades de módulo $\le1$, el error espacial es $\le\delta at/50$. Se preserva el techo $4at$ y queda $t/s_i\le100/(\delta a)=2^{o(K)}$. Para un exterior utilizado, $A_k^\sigma s_i\le |e_\sigma-d|s_i\le4at$. Por tanto el último error en (P5) es $\le C G_0P^{-1/4}at=o(at)$. Para el centro basta $s_i\le t$.

En el segundo caso tomamos $\kappa=\beta P$, $r_\sigma=q+\sigma\beta$, $e_\sigma=d+\sigma A_k^\sigma$ y el vecino hacia el exterior. Al interpolar el mismo $x$ entre $-A_k^-$ y $A_k^+$, cada duración es $\ge c at$ porque el numerador de la fracción de tiempo es $\ge0.4a$ y el denominador es $\le2$. El desplazamiento en módulo del ala corta es $\le at$ y el de la otra $\le at+|n-dt|\le2at$. La estabilidad de las dos alas hasta $J_K$ implica $\epsilon_{e_\sigma}=o(A_k^\sigma)$, luego (P5).

En cada ensayo $s=s_i$, para los dos precios usados $r_i$ y $r_i+\sigma_i\kappa$, el coste $D_*$ de (B3) cumple
$$
                    sD_*\le C(\beta+\kappa)at.
 \tag{P6}
$$
En efecto $v(r_i)-v(q)-(r_i-q)d\le |r_i-q||e_i-d|$ al evaluar $v(q)$ en $e_i$. Al pasar al vecino se añade a lo sumo $\kappa |e_i-d|+\kappa\epsilon_{e_i}$ por la definición de $\epsilon_{e_i}$. El término restante de $D_*$ es $\le(3\beta/2+\kappa)a$. Se multiplica por $s$ y se usa (P5). Esta estimación elimina el factor de asimetría de las alas del coste de la martingala.

### C. Un solo tamaño de subdivisión

En las dos alternativas, con $y=t/s\ge1$, usemos
$$
             M=\lceil P y^{1/3}\rceil=2^{o(K)} .
$$
El exponente $1/3$ iguala las potencias de $y$ en $M^{1/4}(s/t)^{1/4}$ y $M^{-1/2}$. Vamos a verificar (B3) con
$$
                   E=\kappa at\,P^{-1/8}y^{-1/6}.
 \tag{P7}
$$
Se tiene $E=2^{k+o(K)}$ y por tanto $E\ge s^{1/4}$. Se normalizan ambos términos de (B3) por $\kappa at (u/s)^{1/4}$ para $1\le u\le s$. El término de inclinación cuesta por (P6)
$$
             C(1+\beta/\kappa)P^{-1/2} y^{-1/6}.
$$
En el primer caso, (P3) da para el término del defecto, usando $P=t/t_0$,
$$
 \begin{aligned}
 \frac{\sqrt M F_k(u/M)}{\kappa at (u/s)^{1/4}}
   &\le C\Lambda H\frac{\beta}{\kappa}
       \left(\frac{1}{y\sqrt M}
                 +P^{-3/4} M^{1/4}y^{-1/4}\right)\\
   &\le C\Lambda H P^{-1/4}y^{-1/6}.
 \end{aligned}
$$
Aquí $H=P^{o(1)}$. En el segundo caso basta (V5), extendido a $[1/M,1]$ por $Q(Mt)^{-1/4}\to\infty$. El mismo cociente está bajo
$$
   C\frac{Q}{\kappa at} M^{1/4}y^{-1/4}
        \le C\Lambda H P^{-3/4}y^{-1/6}
$$
por (P4), con $H$ acotado. En ambos casos la suma es $\le P^{-1/8}y^{-1/6}$ para $K$ grande. Queda (B3).

En (B4) basta entonces
$$
   P^{-1/8}y^{-1/6}\big(1+\log(Mt/s)\big)
                         \le C P^{-1/8}(1+\log P)=o(1).
$$
Para cada grupo hay con probabilidad $1-o(1)$ una ruta hacia $e_iNs$ redondeado que cumple $\sum_j D_j^\pi=o(Nat)$. A esa misma ruta del piso de (10) usado en (B4) le cobramos **directamente el premio a $q$ en toda su duración**. En efecto, siendo $e_i\in\partial v(r_i)$,
$$
  0\le v(q)-qe_i-g(e_i)
          =(r_i-q)(e_i-d)-\{v(r_i)-v(q)-(r_i-q)d\}
          \le \tfrac32\beta |e_i-d| .
$$
Por (P5), $\tfrac32\beta |e_i-d|s\le6\beta at$. El redondeo y el error de forma $O(\sqrt{Ns\log(Ns)}+1)$ son $o(NQ)$, así que
$$
              Z_q(\pi)\ge-13NQ/\Lambda,\qquad
              \sum_j D_j^\pi=o(Nat).
 \tag{P8}
$$
Aquí $Q\ge\Lambda\beta at/2$ y $\Lambda$ quedó fija antes de tomar límites. No se requieren presupuestos de partes positivas y negativas por separado.

### D. Reserva fija y contradicción común

Para cada grupo, el argumento de §6.2 con $\omega=13/\Lambda$ en (962) y (P8) da en cada franja
$$
     p_*=\Pr\{Z_{q,*}<-\tau Q\}
                      \le C_\tau(\lambda+\delta^\gamma+\Lambda^{-1})+o(1).
$$
Se usa el techo uniforme como $p_*$ si hay más de un grupo. En la prueba, $m,\delta$ son fijos y las piezas excepcionales sólo piden una ventana de llegada, por lo que no hay una cota inferior fija para $s/t$ entre los requisitos.

Se reservan enteros los conectores y se divide **cada ensayo por separado** en $J=\lceil C_1m/\delta\rceil$ tramos iguales, con $C_1$ absoluto grande. En unidades centradas en $d$ la suma del diámetro de un recinto de reserva y el barrido del centro de la franja durante ese tramo vale a lo sumo
$$
          200 a s_i/J+10+ |e_i-d|s_i/J
                        \le204 at/J+10<2w
$$
por (P5), cualquiera que sea la velocidad. Ésta es la razón por la que $J$ tampoco necesita el factor $G_0$ en el primer caso. El coste de los fallos de acceso sigue siendo $o(1)$ porque $s_i/J\ge c_{\delta,m} at$ y $a^2t=2^{2k+o(K)}$. Por §5 hay contradicción con
$$
     \frac13 \le 2\tau+12(2\delta)^{1/4}
                    +8(2J+3)^{3/4}p_*^{m-1}+o(1)
$$
tomando $m=8$, $\tau=1/100$, $\lambda=\delta^{1/4}$, $\Lambda=\delta^{-1}$ y $\delta$ fija suficientemente pequeña. En efecto el último término de coste es $O(\delta)$ tras tomar límite superior. No se vuelve de $r_i$ a $q$ en una franja individual y desaparece el coste adicional $C/\Lambda$ por ese cambio local.
