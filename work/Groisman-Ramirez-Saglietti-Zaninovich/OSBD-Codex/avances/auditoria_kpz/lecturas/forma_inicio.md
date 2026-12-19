# Segunda lectura independiente de III.53–60 y de los insumos de [A]

Auditoría matemática del 14 de diciembre de 2026, Santiago de Chile. Lectura autónoma de los originales. Los números de línea corresponden a los archivos individuales.

## Dictamen y alcance

**Verificado en esta lectura, sin (CU).** Para la regla unilateral con relojes independientes de tasa uno, la forma de semilla $g$ es estrictamente cóncava y de clase $C^1$ en $(0,1)$. El potencial $v$ es convexo, $C^1$ en la recta y estrictamente convexo en $I_*=(-\infty,r_*)$, donde $r_*=\lim_{c\uparrow1}(-g'(c))$ puede ser infinito. Las aplicaciones $r=-g'(c)$ y $c=v'(r)$ son homeomorfismos inversos en esos abiertos y $g(c)=v(r)-cr$. Hay un único equilibrio ordinario de gradientes enteros con primer momento absoluto finito, invariante en espacio y tiempo y con densidad espacial determinista $r$, para cada $r\in I_*$. La comparación de la corriente con Poisson en orden convexo vale en la orientación de III.57. La prueba de la exclusión de caras usa sólo el caso temporal de esa comparación.

No encontré una implicación falsa en los ocho capítulos. Más abajo doy dos atajos verificables. El primero prueba el techo exponencial de un destino para **toda** pendiente antes de demostrar la diferenciabilidad. El segundo reduce el paso del tándem al equilibrio a una sola pendiente auxiliar y Fatou. También explicito el anclaje que exige la inserción en la entrada y un contraejemplo al intercambio con el orden espacial invertido.

**Límites del dictamen.** Los argumentos de contradicción se hacen en cada dirección o pendiente fija. La continuidad da restos de primer orden localmente uniformes. No se deduce una potencia del módulo, una cota para $v''$, (CU), la existencia de $\chi$ ni (IB). La cola temporal de [A] es un sistema de espera. Las colas exponenciales a profundidad fija del tándem no dan por sí solas una cola exponencial del gradiente en la recta. En III.53–60 bastan primeros momentos en esa recta.

### Versiones

Rutas relativas a la raíz. [A] es [notas/A/OSBD_integrabilidad_bulk.md](../../../notas/A/OSBD_integrabilidad_bulk.md), III es [avances/objetivo_2/manuscrito_forma.md](../../objetivo_2/manuscrito_forma.md) y los ocho originales están en [avances/objetivo_2/forma/](../../objetivo_2/forma/). Fecha de modificación local con offset $-03$ y SHA-256 completo.

| Fuente | Fecha y hora | SHA-256 |
|---|---|---|
| [A] | 2026-12-12 18:36:08 | 0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197 |
| III, índice y cotejo | 2026-12-13 23:42:17 | 1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25 |
| 53 [cruces.md](../../objetivo_2/forma/cruces.md) | 2026-12-13 23:32:23 | b68013866c326de8aee7209313d37967431cc92bb47b96c2dedaa0f373643921 |
| 54 [extremos.md](../../objetivo_2/forma/extremos.md) | 2026-12-13 21:19:55 | c172d9a01a48a5ae8977708eda4c7cea09fb93012186e04cf8352be7f0513562 |
| 55 [diferenciabilidad.md](../../objetivo_2/forma/diferenciabilidad.md) | 2026-12-13 21:19:55 | 66bcc67313d20644df5ca3674427c072beaacad854f818c77a7078b350725d75 |
| 56 [poisson.md](../../objetivo_2/forma/poisson.md) | 2026-12-13 23:40:06 | 669cca7bf0230a086590cd08389aebc14b61a550ec8485ae14b76c91245edfb3 |
| 57 [limite_colas.md](../../objetivo_2/forma/limite_colas.md) | 2026-12-13 21:30:53 | e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb |
| 58 [conectores.md](../../objetivo_2/forma/conectores.md) | 2026-12-13 21:34:40 | 144225f6a4723edf7619a14a86f16d6901a28bd7527dacb4a3d2417dffa21312 |
| 59 [velocidades.md](../../objetivo_2/forma/velocidades.md) | 2026-12-13 21:37:23 | 84b7c961c0f01467bec80e5426b58297a1137100392dfe41391d0b7b24ea7577 |
| 60 [concavidad.md](../../objetivo_2/forma/concavidad.md) | 2026-12-13 21:35:25 | 7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa |

Comparé los cuerpos del manuscrito con cada original tras normalizar destinos de enlaces, niveles de títulos y blancos. Coinciden las 93, 61, 62, 82, 61, 79, 61 y 49 líneas no vacías respectivamente, sin las cabeceras editoriales.

## 1. Dependencias y convenciones

| Paso | Líneas del original | Insumo y salida | Ley y uniformidad | Fallo |
|---|---|---|---|---|
| Cono, máximo afín y semilla | [A] 71–159, 53.9–41 | Relojes, dualidad y desvíos lineales de ambos lados | Ordinaria, compacto interior para la semilla | Verificado |
| Equilibrio preliminar | [A] 170–200 | Promedios temporales y costo mínimo | Ordinaria, sin regularidad previa | Verificado |
| Cruce y longitud | 53.43–117 | Apoyos laterales, percolación y cambio de intensidad | $c$ fijo, todas las duraciones del cruce | Verificado |
| Extremos reales | 54.5–76 | Longitudes récord y acceso simultáneo en mallas | $c$ fijo, traslaciones y extremos libres | Verificado |
| Unicidad del apoyo | 55.14–78 | Certificados disjuntos y conteo | $c$ fijo, luego continuidad | Verificado |
| Identificación, orden y causalidad | 57.5–28, [A] 198–224, 434–469 | Promedio espacial de Birkhoff, acoplamiento y cola temporal | Equilibrio ordinario a pendiente realizada | Verificado |
| Comparación finita | 56.5–96 | Entrada Poisson de tasa $j>1$, intercambio por aristas | Tándem bilateral, $0\le p\le q$, tiempos fijos | Verificado |
| Paso a la recta | 57.30–75 | Perfil visto desde una fila uniforme, convergencia en primer momento | Equilibrio ordinario, comparación escalar | Verificado |
| Conectores | 58.16–94 | Martingala, abanico y amplificación en tiras | Relojes ordinarios, cara hipotética y compacto $K$ fijo | Verificado bajo la hipótesis de contradicción |
| Velocidades extremas | 59.15–73 | Costo de la variación y conteo de tiras | Ambos extremos, aun $b=1$, uniforme en $T\ge L$ y centro | Verificado bajo la hipótesis de contradicción |
| Exclusión de caras | 60.11–62 | Cuarto momento de pérdida, dos orígenes y ruido temporal | Semilla y equilibrio ordinarios, $m/t\in K$ | Verificado |

Una referencia como 56.51–61 designa las líneas 51–61 del archivo del capítulo 56. Se usan incrementos de reloj en $(s,t]$, caminos continuos por derecha, saltos a la fila inmediata superior sólo en una marca de llegada y cobro en la fila posterior. Un corte se cobra en la primera pieza. Sumar marcas conserva caminos y premios inferiores. La altura se actualiza por $h_i\gets1+\max(h_{i-1},h_i)$, la pendiente es la media de $\eta_i=h_{i-1}-h_i$ y el incremento en una marca es $f_i=1+\eta_i^+$. El premio $H$ de una conexión imposible vale $-\infty$. En los momentos de la semilla $H^+$ se pone a cero en ese fallo. La dirección es $c=m/t$ con $m=k-1$ avances.

## 2. Los insumos de [A] y un techo anterior a la diferenciabilidad

### 2.1. Construcción directa

Retrocediendo desde un destino dado, cambiar de fila en cada marca maximiza el número de cambios por inducción en las primeras visitas. Las esperas son exponenciales frescas de parámetro uno. El número máximo $D_t$ es Poisson de media $t$ y todo entero de $0$ a $D_t$ es realizable deteniendo los cambios. Una palabra de $l$ decisiones tiene tiempo hasta el cobro $l$ de ley gamma, aun si se queda en la misma fila, por independencia de las esperas sucesivas. Para el máximo número $M_t$ de cobros,
$$
\mathbb P(M_t\ge l)\le 2^l t^l/l!\le 2^{-l}\quad(l\ge4\mathrm e t)
$$
donde la primera cota vale para todo $l$. Se obtiene $\mathbb E M_t=O(t)$ separando $t\le1$ y $t>1$. Hay dependencia en un cono finito casi seguramente en toda observación fija. Para gradientes en $\mathbb Z^{\mathbb Z}$ esto da continuidad del semigrupo en funciones continuas acotadas por convergencia coordenada bajo relojes comunes.

Sea $W_t(z)=\max_m(H_t(m)+zm)$ en un mismo destino y $v_t(z)=\mathbb E W_t(z)/t$. Sólo se consideran las opciones viables. Como $\mathbb E D_t=t$, $v_t$ es convexa, creciente en sentido amplio y 1-Lipschitz. Vale $1+z^+\le v_t(z)\le C+z^+$. La superaditividad de $t v_t$ se obtiene concatenando desde el destino óptimos en tiempos disjuntos. Dividir en bloques de duración fija y quedarse en el resto da $v_t\to v=\sup_b v_b$, localmente uniforme. Para cada $b$, por traslación los premios sucesivos de los bloques son iid, así $W_t/t$ supera $v_b-o_{\mathbb P}(1)$. Hacer crecer $b$ y usar no negatividad y convergencia de las medias da $W_t/t\to v$ en $L^1$.

Para todo $z$ finito se tiene $v(z)>1$. Al camino que se queda en el destino se le ofrece comenzar una fila antes y entrar en la primera marca del destino posterior a $t/2$. Si esa marca existe la mejora disponible domina $z+N_{-1}(0,t/2]-N_0(0,t/2]$, con esperanza de la parte positiva estrictamente positiva e independiente de la existencia de dicha marca. Además $v(z)\to1$ cuando $z\to-\infty$ por 57.11–16. En $M_t\le Dt$ un ganador a precio negativo hace como máximo $Dt/|z|$ cambios. Cobrar $l=\lceil(1+\epsilon)t\rceil$ marcas obligaría a alguna de a lo sumo $\sum_{d\le Dt/|z|}\binom ld$ palabras a lograrlo. Cada una cuesta $\mathbb P(\operatorname{Pois}(t)\ge l)$. Fijado $D>4\mathrm e$, el exponente del conteo dividido por $t$ tiende a cero con $1/|z|$, y el de la probabilidad es estrictamente negativo. En particular, por convexidad cada subpendiente de $v$ en argumento finito pertenece a $(0,1]$.

Para $0<c<1$, $g(c)=\min_z(v(z)-cz)$ y $g_b$ definido con $v_b$ tienen minimizadores en un compacto común localmente en $c$, pues $1+z^+-cz$ es coerciva allí. Así $g_b\to g$ localmente uniforme, $g$ es cóncava finita y los apoyos forman un intervalo $[r_-,r_+]$. Comparar minimizadores de $c$ y $c+\theta$ muestra que los segundos son $\ge r_+$ y todo límite es $r_+$. La comparación inversa da el extremo izquierdo. Luego
$$
g(c+\theta)=g(c)-r_+\theta+o(\theta),\qquad
g(c-\theta)=g(c)+r_-\theta+o(\theta)
\quad(\theta\downarrow0).
$$

Para la cota inferior [A] 107–133, en una dirección $w$ se fija un bloque $b$ grande. Las derivadas laterales de $v_b$ son las medias de los avances extremos ganadores divididas por $b$, por dominación por $D_b/b$. En el mínimo de $v_b(z)-wz$ se sortea un extremo con una moneda independiente de parámetro constante para obtener medias $wb$ y $b g_b(w)$ de avances y premio bruto. Se concatenan $\lfloor(1-\gamma)t/b\rfloor$ bloques independientes desde el destino. Para $m/t$ suficientemente cercano a $w$, el defecto de avances está en $[w\gamma t/2,(1+w)\gamma t/2]$ salvo costo exponencial, por Chernoff y la cota de $M_b$. El cono independiente restante permite completarlo salvo otro costo exponencial. Elegir $b$ grande, $\gamma$ pequeño y luego un entorno de $w$ da por recubrimiento finito
$$
\sup_{m/t\in K}\mathbb P(H(t,m)<t(g(m/t)-\epsilon))\le C_{K,\epsilon}e^{-d_{K,\epsilon} t},
\qquad K\Subset(0,1).
$$
Esto incluye el fallo de acceso. La misma probabilidad de fallo sola es exponencial uniformemente para $0\le m/t\le1-\zeta$ por $D_t$.

### 2.2. Un equilibrio preliminar y control superior a todo precio

Aquí se puede adelantar 58.18–36. No hace falta que la densidad casi segura esté identificada. Para una ley estacionaria invariante por traslaciones de gradientes enteros integrables, denoto por $m$ su media y por $j=1+\mathbb E\eta_0^+$ su flujo. La compensación de las marcas da $\mathbb E J_i(t)=jt$ para $J_i(t)=h_i(t)-h_i(0)$. Por Jensen en la entrada anclada, independiente del futuro,
$$
j\ge v_t(m),\qquad
\mathbb E C_c(\eta_0)=j-cm\ge v(m)-cm,\qquad
C_c(x)=1+(1-c)x^++cx^-.
$$
La primera desigualdad vale a todo tiempo y por tanto $j\ge v(m)$.

Fijar $z\in\mathbb R$ y partir de $\lfloor-zi+U\rfloor$ con fase uniforme en $[0,1)$, independiente. La ley de gradientes es espacialmente invariante y conserva media $z$ por
$\eta_i(t)-\eta_i(0)=J_{i-1}(t)-J_i(t)$. La comparación con la recta da integrabilidad de la corriente y $\mathbb E J_0(T)/T\to v(z)$. En las leyes promedio de $[0,T]$ las medias de $\eta^+,\eta^-$ convergen respectivamente a $v(z)-1$ y $v(z)-1-z$. Esto da ajuste en el producto por coordenadas. Un límite es estacionario por Feller y el desplazamiento del intervalo de promedio. En el límite $\nu$, ambas medias quedan acotadas por esos valores por Fatou. Para $c\in\partial v(z)$, incluso $c=1$,
$$
v(z)-cz\ \ge\ j-cm\ \ge\ v(m)-cm\ \ge\ v(z)-cz.
$$
De aquí $j=v(m)$. Si $c<1$, como $c>0$, ambas medias se conservan y $m=z$. Si $c=1$, se conserva la media negativa y $m\le z$, con $v(z)=j+z-m$. Esta extensión al borde evita suponer existencia de equilibrio de densidad $z$ allí.

Para una lista de pesos $A$ finita en su soporte viable no vacío y $-\infty$ fuera de él, poner
$$
V(A)=\mathbb E_\nu\max_i(A_i+h_i),\qquad h_0=0.
$$
Una marca inversa en $i$ sustituye $(A_i,A_{i-1})$ por $(1+A_i,\max(A_{i-1},1+A_i))$. Su incremento $p_i$ en $V$ coincide con el incremento medio del máximo al actualizar $h_i$ en la entrada. Es no negativo, nulo fuera del soporte y está dominado en media por $j$. Para $A$ fija, la esperanza del máximo contra el perfil evolucionado crece exactamente $jt$ por estacionariedad de las diferencias y compensación en cero. Por otro lado crece $t\sum_i p_i$ al compensar las marcas del soporte, ya que los incrementos del máximo dependen sólo de diferencias. Resulta $\sum_i p_i=j$.

Revelando hacia atrás desde el peso cero en un único destino cero, la deriva relativa de $\exp(\lambda V(A_u))$ se acota por $\sum_i(e^{\lambda p_i}-1)\le e^{\lambda j}-1$ para $\lambda\ge0$. Tras descontar esa tasa se detiene al cabo de un número finito de marcas efectivas. El cono asegura no explosión y Fatou quita el corte. Jensen da $V(A_t)\ge W_t(m)$. Con $\psi(x)=e^x-1-x$,
$$
\mathbb E e^{\lambda(W_t(m)-jt)}\le e^{t\psi(\lambda j)}.
$$
Para volver a $z$, sea $d=z-m\ge0$. La desigualdad puntual $W_t(z)\le W_t(m)+dD_t$ y $v(z)=j+d$ permiten aplicar Hölder con pesos $j/(j+d)$ y $d/(j+d)$. El segundo término usa la transformada de $D_t-t$, sin independencia. Cuando $d=0$ se omite. Se obtiene
$$
\boxed{\quad \mathbb E e^{\lambda(W_t(z)-tv(z))}
\le \exp\{t\psi(\lambda v(z))\}\quad(z\in\mathbb R,\ \lambda\ge0).\quad} \tag{U}
$$
En particular hay desvío superior exponencial a tolerancia lineal localmente uniforme en $z$ y, para $L\ge1$,
$$
\mathbb P(W_L(z)-v(z)L\ge x\sqrt L)\le e^{-d_0\min(x^2,x)}
\qquad(x>0).
$$
Basta tomar $\lambda=\kappa\min(x,1)/\sqrt L$ con $\kappa$ pequeño en un compacto. Importa que el prefactor sea uno. El argumento también da la cota cuadrática superior tras dividir $W_t$ y $v$ por $1+|z|$ con constantes absolutas. Para la semilla, el mayorante $H(t,m)\le W_t(r)-rm$ y la compacidad de los apoyos dan el desvío lineal superior. Junto con el inferior y $M_t$, se obtiene convergencia de $H^+/t$ a $g(m/t)$ en cada $L^p$ finito, localmente uniforme en la dirección.

**Cotejo de la vía de [A] 135–159.** También funciona sin el adelanto anterior. El máximo libre de una losa de longitud $b$ con destino en un bloque de $w=\lceil\delta b\rceil$ filas se prolonga hasta su extremo derecho en tiempo $2w$. El cono al retroceder desde ese extremo cubre todo el bloque salvo fallo exponencial y se pierde a lo sumo $|z|w$ en precio. El máximo dividido por $b$ tiene así cota superior en probabilidad $v(z)+(2v(z)+|z|)\delta+o_{\mathbb P}(1)$. Las exponenciales a parámetro fijo son uniformemente integrables por la cola de $M_b$ unida sobre $w$ filas. En $t=Lb$, salvo $D_t>2t$, hay a lo sumo $\binom{L+\lceil3L/\delta\rceil}{L}$ itinerarios de bloques por monotonía. Para cada itinerario las losas son independientes. Elegir $\delta$ pequeño, el parámetro de Chernoff a escala $b$ grande y finalmente $b$ grande absorbe ese conteo. La extensión al múltiplo siguiente por permanencia no pierde premio. Así la ruta original de III.53 tampoco depende del nuevo argumento (U).

## 3. Unicidad del apoyo en dirección interior

### 3.1. Cruces de duración prefijada y escala récord

Fijo $0<c<1$, $y(u)=i(u)-cu$ y
$$
Z_r=W-g(c)\Delta t+r\Delta y=W+r\Delta i-v(r)\Delta t
$$
para los apoyos de $c$. Es aditivo. En 53.55–85 se afirma que para $r=r_+$ o $r_-$ y $R,\epsilon>0$ fijos, la probabilidad de algún cruce de $[a,a+n]$ contenido en $|y-z|\le Rs$ con $Z_r>\epsilon s$ tiende a cero con $s$, uniformemente sobre $n>0,a,z$. Basta trasladar el tiempo, redondear la traslación espacial y aumentar $R$ en uno.

Si esa probabilidad fuese al menos $p>0$ a lo largo de una sucesión, poner $e=1$ en $r_+$ y $e=-1$ en $r_-$. En el vértice $(k_1,k_2)$ de la red orientada con $k=k_1+k_2$, tiempo $t_k=k(n+Ls)$, usar $m$ copias independientes del tubo. Sus filas centrales iniciales son
$$
\left\lfloor ct_k+e[A(k_1+2k_2)+lD]s\right\rfloor,\qquad 1\le l\le m,
\qquad D>2R+4,\quad A=4mD.
$$
Los tubos de una capa son disjuntos en espacio-tiempo y los de capas distintas usan tiempos disjuntos. Cada prueba se decide por marcas del tubo, incluidas las de llegada. Fracasan las $m$ copias con probabilidad $\le(1-p)^m$. En el intervalo posterior de duración $Ls$ exigir conexión de toda fila final de esos tubos a toda fila inicial de ambos sucesores. El desplazamiento transversal $b$ satisface $0<eb\le4As$ por el margen $A-(m-1)D-2R$ antes de redondear. Con $L$ grande tras fijar $m$, las direcciones $c+b/(Ls)$ están en un compacto interior y
$$
Ls\,g(c+b/(Ls))\ge Ls\,g(c)-rb-\epsilon s/4.
$$
En efecto el resto es $o(|b|)$ uniformemente al hacer $4A/L$ pequeño, por la derivada del lado correcto. La cota inferior de semilla a tolerancia $\epsilon/(4L)$ sobre $O_m(s^2)$ parejas da conectores con $Z_r\ge-\epsilon s/2$ salvo fallo que tiende a cero.

Estos segundos ensayos pueden solaparse entre vecinos. Cada uno depende sólo de filas entre los extremos por monotonía, dentro de radio transversal $O_{m,L,R}(s)$. En cada capa basta colorear $k_2$ módulo un entero $B$ grande para tener independencia por color. El conjunto de segundos ensayos es independiente de los primeros por separación de tiempos. Fijar $q$ pequeño y luego $m$ con $(1-p)^m\le q/2$. Tras fijar $L,B$, tomar $s$ tan grande que el segundo fallo cueste $\le(q/2)^B$. Para un conjunto $E$ de vértices declarados cerrados, elegir en cada uno el tipo de fallo. Conservar para los de segundo tipo el color más numeroso. La suma sobre asignaciones da $\mathbb P(E\text{ cerrado})\le q^{|E|}$.

El argumento de contorno de 53.43–52 basta. Si el origen está abierto y el conjunto alcanzable es finito, la frontera de la cara exterior de la unión de sus cuadrados tiene un recorrido cerrado sin repetir aristas, aunque pueda repetir vértices. La red de lados es conexa y cada lado está en un ciclo. De $l$ aristas, $l/2$ tienen normal exterior derecha o superior por cierre. Cada vecino correspondiente es cerrado y se cuenta a lo sumo dos veces. A lo sumo $Cl^2 4^l$ recorridos rodean al origen. El costo es $\le q+\sum_{l\ge4}Cl^2 4^l q^{l/4}<1$ con $q$ pequeño. La ramificación finita da entonces probabilidad positiva de una rama abierta infinita.

Fijos ahora $s,n$, esa rama permitiría $Z_r\ge k\epsilon s/2$ en tiempo $k(n+Ls)$ con sólo $O_{s,n}(1+k)$ destinos posibles. La cota lineal superior en cada destino a tolerancia fija $\epsilon s/(4(n+Ls))$ contradice esto al enviar $k$ a infinito. Así queda probado el cruce. No se necesita una tasa en $s$ ni una cota superior previa sobre $n$.

En 53.87–117, sea $r_0=(r_-+r_+)/2$. Para $K>0$, $q_0\in(0,1)$, sea $N(s)$ la primera duración entera positiva cuya probabilidad de cruce en $|y|\le3s$ con $Z_{r_0}\ge-Ks$ es $\le q_0$. Hasta $as$ con $a$ pequeño se puede permanecer en cero. Entre $as$ y $Cs$ se divide en más de $4C+2$ partes iguales, uniendo las filas $\lfloor cu\rfloor$ en los cortes. La monotonía confina los tramos y la cota inferior de semilla con tolerancia fija pequeña logra la pérdida pedida con probabilidad tendiente a uno uniformemente en ese rango. Por tanto $N(s)/s\to\infty$ cuando existe.

Para $n=\lceil s^3\rceil$ sumar en el tubo un Poisson independiente de tasa $\gamma=(2K+4)s^{-2}$. El cociente de densidades es $(1+\gamma)^{N_{\rm tubo}}e^{-\gamma V}$ con $V\le(6s+2)n$, de segundo momento $\exp(\gamma^2 V)=O_K(1)$. Condicionado al entorno original, un cruce elegido por enumeración gana una Poisson de media $\gamma n$ al mantenerse en cada marca nueva. Esta ganancia excede $(K+1)s$ salvo $o(1)$. Por Cauchy–Schwarz la probabilidad primitiva de cruce casi óptimo por $1-o(1)$ está acotada por una constante por la raíz de la probabilidad primitiva de $Z_{r_0}>s$ en el tubo. Esta última tiende a cero por el resultado de cruce en los dos extremos y linealidad. En consecuencia $N(s)\le\lceil s^3\rceil$. No se usa monotonía del suceso en la duración. Los mínimos récord de $N(2^k)2^{-4k}\to0$ dan infinitos $s=2^k$ con $N(2^{-j}s)\ge2^{-4j}N(s)$ hasta cualquier escala inicial fija suficientemente grande.

### 3.2. Extremos reales y medibilidad

Se debe probar en 54.5–76 que, para $n=N(s)$ en la sucesión récord, el exceso $\epsilon s$ es improbable incluso sobre **todos** los subintervalos de $[a,a+Cn]$ confinados al tubo de radio $Rs$, uniformemente en $a,z$. Una unión directa sobre pares de extremos no está justificada. Tras la traslación anterior, elegir $Cn\le2^h<2Cn$ con $C\ge1$, $s_j=2^{-j}s$, $\ell_j=2^{h-5j}$. Recorrer $J\le j\le j_*$ hasta el último paso $\ge s^{9/10}$. Entonces $j_*\to\infty$, $\ell_{j_*}<32s^{9/10}$, $2^{j_*}\le C_1s^{21/50}$ y $s_j\ge C_1^{-1}s^{29/50}$. Para $J$ grande $\ell_j<2C2^{-5j}n\le2^{-4j}n\le N(s_j)$. Todos estos pasos son enteros.

En cada intervalo de malla de la ventana ampliada $[-2^{h+1},3\cdot2^h]$ tomar centros múltiplos de $d_j=\min(s_j,\zeta\ell_j)$ en $[-(R+2)s,(R+2)s]$, con $\zeta=\min(c,1-c)/20$. Hay $O(2^{10j})$ pares de intervalo y centro, pues $n\ge s$. Se piden conectores entre todas las filas de ambos cortes a distancia transversal $\le2d_j$ del centro. Sean $M_j=\lceil A(j+1)\rceil$ y $\lambda_j=\lceil B(j+1)s_j\rceil$, con $A$ tal que $\sum_{j\ge J}2^{10j}(1-q_0)^{M_j}\le C e^{-J}$ y $B$ tal que $(8M_j+7)s_j+2\le\zeta\lambda_j$.

Si $\ell_j\le2\lambda_j$, la dirección queda entre $c-4\zeta$ y $c+4\zeta$. Basta acceso y se pierde $O(\ell_j)$ de exceso y desviación. En caso contrario, la pieza central de longitud entera $\ell_j-2\lambda_j$ admite $M_j$ tubos de radio $3s_j$ trasladados en múltiplos de $8s_j$ con redondeo en la fila inicial. Cada cruce tiene probabilidad $>q_0$ por minimalidad de $N(s_j)$ y son independientes. Uno bueno pierde $O(s_j)$ a ambos apoyos por desplazamiento transversal $\le6s_j$. Las piezas exteriores de duración $\lambda_j$ unen todas las parejas necesarias por acceso con desplazamiento transversal $\le\zeta\lambda_j$. Su pérdida y desviación cuestan $O(\lambda_j)$. Los fallos de acceso en todas las escalas se suman a $o(1)$, pues hay un número polinómico de pruebas y las duraciones probadas son al menos de orden $s^{29/50}$. Salvo $Ce^{-J}+o(1)$, en todos los ensayos se pierde a lo sumo $C'(j+1)s_j$ para los dos apoyos y la desviación admite la misma cota.

Desde cualquier punto real del tubo se permanece hasta el entero siguiente y se deja entre uno y dos pasos $\ell_{j_*}$ de duración entera hasta el primer múltiplo permitido. Se apunta a la fila $\lfloor ct'+y\rfloor$ preservando el $y$ del punto original. Hacia el pasado se usa el entero anterior y se permanece en la fila del punto hasta su tiempo real. Las conexiones entre cortes enteros tienen error transversal de extremos $\le2$ y son sólo polinómicamente muchas. El costo inicial es $O(s^{9/10})=o(s)$ con acceso simultáneo salvo $o(1)$. Se enlaza después con la malla $J$ usando a lo sumo 31 intervalos por nivel $j>J$, siempre con el mismo $y$ de cada extensión y el centro más próximo. El redondeo cabe porque $\min_{j\le j_*}d_j\to\infty$. Cada extremo pierde a lo sumo
$$
C''s\sum_{j>J}(j+1)2^{-j}+o(s).
$$
Fijar $J$ que deje esto por debajo de $\epsilon s/4$ y la desviación por debajo de $s$. Un mal subtramo daría un mal cruce entre dos tiempos de la malla $J$, con exceso $\epsilon s/2$ y radio $(R+1)s$. Hay $O(2^{10J})$ pares. Primero se envía $s$ a infinito para $J$ fijo, luego $J$ a infinito.

La decisión con tiempos libres se hace en una región acotada con un número finito de marcas. Fijados filas, sublista de cobros y saltos entre éstos, la factibilidad se expresa por desigualdades afines en los dos tiempos, estrictas o débiles, incluyendo los límites antes y después de cada salto. Eliminar las variables por comparación de cotas preserva la medibilidad. Los cobros adicionales sólo ayudan. Queda resuelto el posible problema de extremos escogidos mirando los relojes.

### 3.3. Certificados disjuntos y contradicción

Para 55.14–24 basta la desigualdad de van den Berg–Kesten para eventos crecientes en bits independientes de parámetro $p\le1/2$. Puede comprobarse aquí por inducción. En las secciones respecto del último bit, $(A\mathbin{\square}B)_0=A_0\mathbin{\square}B_0$ y la sección 1 es la unión de $A_1\mathbin{\square}B_0$ y $A_0\mathbin{\square}B_1$, cuya intersección contiene la sección 0. Escribiendo $a_i,b_i$ por las probabilidades de las secciones, la inducción da a lo sumo
$$
(1-2p)a_0b_0+p(a_1b_0+a_0b_1)
=\mathbb P(A)\mathbb P(B)-p^2(a_1-a_0)(b_1-b_0).
$$
Se itera porque la unión de certificados disjuntos certifica la ocurrencia disjunta. Para Poisson de volumen $V$ finito, condicionar en una lista de intensidad multiplicada por $m\ge2$ y retener puntos con probabilidad $1/m$ da la versión condicional. Las probabilidades condicionales convergen en $L^2$ a las ordinarias. En dos retenciones la parte común tiene intensidad relativa $1/m$ y las dos exclusivas son independientes. Sustituir la parte común por sendas copias independientes cuesta $\le3V/m$ en probabilidad de desacuerdo. Al pasar al límite en el producto de probabilidades condicionales se obtiene el resultado para cualquier lista finita de eventos, aun repetidos. El límite en $m$ se toma para cada lista antes del conteo.

Supóngase $r_-<r_+$, $\sigma=(r_+-r_-)/2$, $h=\sigma s/4$, $K=\sigma$ y $q_0$ tan pequeño que $30(4q_0)^{1/10}<1$. En 55.26–78 las celdas de inicio tienen índices $(m,b)=(\lfloor u/n\rfloor,\lfloor y/s\rfloor)$. Se usa la caja de tiempos $[mn,(m+3)n]$ y radio $3s$ centrada transversalmente en $\lfloor c(m+1)n+bs\rfloor-c(m+1)n$. La prueba rara es la unión de un cruce de la duración central con $Z_{r_0}\ge-4h$ y algún subtramo de la caja con $Z_{r_-}>h$ o $Z_{r_+}>h$. Su probabilidad es $\le2q_0$ para $s$ récord grande, pues el primer ensayo es una traslación exacta del de $N(s)$.

Se parte un camino desde cero cuando cumple duración $2n$ o se desvía transversalmente al menos $s$ desde el inicio de la etapa, con un último resto. Hay finitos saltos por el cono de avance más rápido y entre saltos la deriva es $-c$. La etapa cabe en su caja porque su desvío es $\le s+1$ y el desajuste inicial $\le s+1$. Si es completa y $Z_{r_0}>-2h$, o bien sale transversalmente y $\max Z_{r_\pm}=Z_{r_0}+\sigma|\Delta y|>h$, o bien cubre la duración central. Si allí pierde más de $4h$, una de las otras dos piezas excede $h$. Esto da un certificado con sus propios cobros.

Reiniciar además $Z_{r_0}$ al superar $h$ dentro de cada etapa o resto. Decrece entre marcas y los saltos son $\le1+|r_0|$, por tanto cada fragmento cerrado tiene exceso entre $h$ y $2h$ y certifica la segunda prueba. Si hay $d$ fragmentos el total es $\le2hd+h$. Poner $D=d$ salvo en etapa completa con $d=0$ y $Z_{r_0}>-2h$, donde se pone $D=1$ por el certificado anterior. Entonces
$$
Z_{r_0}(\text{etapa})\le-2h+5hD,\qquad Z_{r_0}(\text{resto})\le h+5hD.
$$
Los certificados usan sublistas disjuntas gracias a $(a,b]$, incluso al repetir caja. Para $M$ etapas completas, si el exceso total supera $-Mh$, hay más de $(M-1)/5$ certificados. Se conservan $k=\lfloor M/10\rfloor$. Los índices avanzan a lo sumo dos en tiempo y cambian en módulo a lo sumo dos en espacio. El conteo da $15^M$ itinerarios y $\binom{M+k}{k}\le2^{M+k}$ distribuciones. El costo $\le30^M(4q_0)^k$ es sumable y su suma para $M\ge T/(2n)-1$ tiende a cero con $T$. A $s,n$ fijos, todos los caminos desde cero tendrían con alta probabilidad exceso $\le-hT/(4n)$ para $T\ge4n$. El puente a $\lfloor cT\rfloor$ a tolerancia $<h/(8n)$ y la continuidad de $g$ lo contradicen.

Así $r(c)$ es único. La compacidad local de los minimizadores implica su continuidad. Las derivadas laterales calculadas en §2.1 dan $g'=-r(c)$. La aplicación $r(c)$ es no decreciente, tiende a $-\infty$ en cero pues $v$ no alcanza su ínfimo, y tiene límite $r_*$ en uno. Para $r<r_*$, elegir $c<1$ con $r(c)>r$ muestra que toda subpendiente de $v(r)$ es menor que uno. Una cuerda de igualdad de $v$ en ese abierto daría dos apoyos a una dirección interior. Si $r_*<\infty$, a su derecha la pendiente es uno por monotonía. Hasta aquí queda posible que un mismo apoyo sirva a varias direcciones.

## 4. Identificación del equilibrio y cola temporal

Las líneas [A] 198–224 y 57.20–28 admiten la siguiente verificación sin desintegrar la invariancia. Bajo cualquier ley estacionaria espacial y temporalmente invariante con $\mathbb E|\eta_0|<\infty$, Birkhoff espacial da la densidad $\bar r$ común a ambos semiejes. Condicionada en el perfil inicial, la diferencia máxima respecto de la recta de pendiente $\bar r$ en $[-2t,0]$, con ambas ancladas en cero, es $o(t)$ casi seguramente. El cono sólo sale de allí con probabilidad exponencial. Por §2.1 aplicado a cada pendiente fija tras condicionar,
$$
J_0(t)/t-v(\bar r)\ \longrightarrow\ 0\quad\text{en probabilidad}.
$$
Los incrementos de corriente en tiempos unitarios forman una secuencia estacionaria integrable. Birkhoff temporal, en la extensión bilateral y en ambos sentidos, da el mismo límite casi seguro y en $L^1$ a lo largo de enteros. La monotonía extiende a todo tiempo real. Se obtiene $j=\mathbb E v(\bar r)$. Si la ley es minimizante para $c$ interior,
$$
\mathbb E[v(\bar r)-c\bar r-g(c)]=0.
$$
El integrando es no negativo y su cero es único por §3. Así $\bar r=r(c)$ casi seguramente y $j=v(r(c))$. Esto identifica la densidad de los límites de §2.2 sin presuponer ergodicidad espacial.

Para dos leyes de este tipo promediar en tiempo su evolución desde el producto con relojes comunes. Las marginales fijas dan ajuste y Feller da un acoplamiento estacionario por los mismos relojes. La discrepancia $\delta_i=\eta_i-\xi_i$ se divide en $L_i=f(\eta_i)-f(\xi_i)$ y $\delta_i-L_i$. Ambos tienen su signo débil porque $f$ y $x-f(x)$ son no decrecientes. Por compensación y traslación la tasa de reducción de $\mathbb E|\delta_0|$ es
$$
\mathbb E\big(|L_0|+|\delta_1|-|L_0+\delta_1|\big).
$$
En régimen estacionario es nula. Al integrar en cada arista y ventana entera no hay cancelación real casi seguramente. Si en algún cilindro de valores fijos con probabilidad positiva hubiese discrepancias opuestas en $i<j$, congelar $i-2$ y $j$. Para $k=i,\ldots,j-1$ hacer sonar $k-1$ lo suficiente para llenar $k$ hasta valores positivos en ambas copias y luego hacer sonar $k$. Se prescribe la lista completa en ese intervalo de filas, de probabilidad positiva y longitud finita, pues cada envío es al menos uno. Salvo cancelación previa, la discrepancia se transporta entera y con el mismo signo hasta el último envío, mientras $j$ conserva la discrepancia opuesta. Contradicción.

Así el orden es global y la densidad determinista fija el sentido. A densidades iguales la media espacial de $|\delta|$ es cero por ese orden y Birkhoff da $\mathbb E|\delta_0|=0$. Se obtiene unicidad y convergencia de todas las medias temporales de §2.2 para los apoyos interiores. Para pendientes realizadas $r<s$ el acoplamiento da $\mathbb E|\eta_i^s-\eta_i^r|=s-r$. En particular hay continuidad en primer momento de toda marginal finita. El costo mínimo y $0<c<1$ dan integrabilidad uniforme de los gradientes en los promedios temporales por convergencia de las medias del costo.

También comprobé [A] 216–222. En el acoplamiento de densidades $r<s$, con la mayor como primera copia, $\mathbb E L_i=v(s)-v(r)$ y $\mathbb E\delta_i=s-r>0$. En un cilindro con $\delta_i>0$ se puede llenar desde $i-1$ hasta que ambas coordenadas en $i$ sean positivas y mantenerlas así un intervalo. Entonces $L_i>0$. Para ver masa retenida, fijar primero los valores del cilindro y los envíos que se harán desde $i$. Hacer sonar $i+1$ tantas veces que ambas coordenadas queden negativas incluso después de dichos envíos. Al sonar $i$ se traslada la discrepancia positiva a $i+1$ y allí se retiene entera hasta el siguiente cambio. Ambos ensayos son finitos con probabilidad positiva, dejando un intervalo final sin cambios. La estacionariedad da $0<v(s)-v(r)<s-r$. Este razonamiento se refiere a pares fijos.

En la construcción bilateral, el estado al extremo izquierdo de cada ventana es independiente de sus relojes futuros. Esto se obtiene por consistencia desde cualquier ventana mayor, usando estacionariedad. Para dos copias independientes de la misma $\mu_r$ con relojes comunes durante $T$, $\mathbb E|\delta_0(T)|$ es no creciente por la misma identidad. Las leyes promediadas tienen sólo límites diagonales y las marginales fijas dan integrabilidad uniforme. Por tanto la esperanza tiende a cero. Condicionadas en los relojes de $(-T,0]$, las dos muestras finales son independientes de la misma ley condicional. La varianza condicional media de cada indicador de valor de una coordenada tiende a cero. La convergencia de martingalas identifica el perfil como función del pasado, trasladable casi seguramente. La mezcla espacial cualitativa sigue por aproximación de funciones acotadas por funciones de un número finito de filas de relojes. Este paso no aporta tasa.

En [A] 434–469, los incrementos de $J_{i-1}$ son independientes del reloj entero $N_i$ y de los relojes posteriores en espacio. Para ventanas finitas basta comenzar antes de todas ellas y usar la dependencia unilateral y la independencia del futuro. Se agotan después las ventanas. En el máximo de $h_i(t)$ desde tiempo $a$, el término $h_i(a)+N_i(a,t]$ tiende a $-\infty$ al enviar $a\to-\infty$ porque $j=v(r)>1$. Las otras opciones dan, con $A=J_{i-1}$ anclada en cero,
$$
U_NA(t)=\sup_{s\in N,\ s\le t}\{A(s)+1+N(s,t]\},\qquad
J_i=U_{N_i}A-U_{N_i}A(0),\qquad
\mathbb E U_{N_i}A(0)=-r.
$$
La deriva estricta hacia el pasado y la finitud local garantizan que se alcanza el máximo. La igualdad en ley entre $J_{i-1}$ y $J_i$ es de procesos de incrementos, por traslación. En las épocas del reloj de salida, si $X$ es la entrada desde la época anterior, $W$ el desfase salida menos entrada tras esa época y $B'$ el salto nuevo, se recuperan $W'=1+(W-X)^+$ y $B'=1+(X-W)^+$ de [A] 471–490. Aquí la ley de Palm del reloj agrega una marca sin sesgar por tamaño del salto. Las conclusiones del resto del bloque usan la ley ordinaria.

## 5. Comparación convexa de la corriente

### 5.1. El tándem a profundidad finita

Para 56.5–23 se toma $h_0$ Poisson bilateral de tasa $j>1$ y saltos uno, anclado en cero, independiente de los relojes de tasa uno en las filas $k\ge1$. Definir $h_k=U_{N_k}h_{k-1}$. El desfase $h_k(t)-h_0(t)$ es estacionario y tiene cola exponencial para $k$ fijo. El minorante $h_0(t-\Gamma_k)+k$ se obtiene siguiendo las últimas marcas, con $\Gamma_k$ independiente de $h_0$ y de ley gamma de forma $k$. Para la otra cola, un candidato de edad $l\le t-s<l+1$ menos $h_0(t)$ es a lo sumo
$$
h_{k-1}(t-l)-h_0(t-l)+1+N_k(t-l-1,t]-(h_0(t)-h_0(t-l)).
$$
La diferencia de los conteos independientes de medias $l+1,jl$ tiene deriva negativa. Dividir la tolerancia $z+(j-1)l$ en dos, usar la inducción en el primer sumando y Chernoff en los conteos da costo $\le C_k e^{-b_k(l+z)}$. Basta una unión, sin independencia del primer sumando. El máximo se alcanza en tiempo finito y la definición a tiempos enteros se prolonga por la actualización local. Por traslación temporal de los desfases y compensación, $\mathbb E J_k(t)=jt$ y $\mathbb E f_k=j$ para $k\ge1$.

### 5.2. Potencial e intercambio

Para $0\le p\le q$, $t>0$ y $F=h_p(t),G=h_q(0)$, sea $Q(t)=F-G$. Dada $\Phi$ convexa Lipschitz en los enteros, $\phi(x)=\Phi(x+1)-\Phi(x)$ es acotada y no decreciente. Se quiere probar en 56.25–87
$$
\mathbb E[\Phi(Q(t)+f_p(t))-\Phi(Q(t))]\ge j\,\mathbb E\phi(Q(t))
\qquad (p\ge1). \tag{G}
$$
**Anclaje.** En una ventana de inserciones elegir el mismo valor inicial de la fila cero en un tiempo estrictamente anterior, también anterior a los dos destinos. Una inserción en la entrada aumenta desde ese instante en uno. Reanclar por separado las dos configuraciones en tiempo cero al insertar en el pasado quitaría ese uno y falsearía la interpretación de las respuestas. El par sin perturbar puede trasladarse por una constante común con el perturbado sin cambiar el cálculo.

Para $h=(F,G)$ sea $A=h^i-h$ la respuesta al insertar una marca en fila $i$ a tiempo $u$. Sus componentes son enteros entre cero y el salto inicial $f_i(u-)$, o uno si $i=0$, por monotonicidad y comparación con una traslación constante de todas las alturas. Definir
$$
\mathcal P(h,A)=\sum_{w=1}^{A_F}
\phi\big(F+(A_F-w)^+-G-(A_G-w)^+\big),\qquad
K(u)=\mathbb E\sum_{i=0}^q\lambda_i\mathcal P(h,h^i-h),
$$
con $\lambda_0=j$, $\lambda_i=1$ para $i>0$. Las capas se recorren en orden decreciente de $w$. Cuando $A_G=0$ la suma telescopa. Por eso $K(t)$ es el lado izquierdo de (G). En $u=0$ de izquierda a derecha se elimina la respuesta de $G$ manteniendo la de $F$, por lo cual $K(0+)\ge K(0-)$. En un intervalo compacto alrededor de cero se domina por una constante por $1+(h_{i-1}(1)-h_i(-1))^+$ para $i>0$, integrable por la construcción finita.

Moviendo la inserción en tiempo creciente dentro de una ventana sin destinos, sólo importan cruces con marcas de una fila adyacente. Dos aplicaciones en la misma fila dan el mismo resultado al permutar las etiquetas y las no adyacentes conmutan. Al integrar las marcas reales por la fórmula de Mecke, se calcula en el entorno sin esa marca. Para la arista $i,l=i+1$, superíndices en orden de aplicación, poner
$$
H=h^{li}=h^i\vee h^l,\qquad U=H-h^i,\quad X=H-h^l,\quad d=h^{il}-H\ge0.
$$
El primer orden no permite usar ambas marcas en un camino. El otro habilita el paso adicional de $i$ a $l$ y conserva las demás opciones. Esto vale en $i=0$ con el incremento unitario de entrada. La variación de $K$ es la integral temporal de la suma por aristas de $\lambda_i\lambda_l$ por la esperanza de
$$
\mathcal P(H-U,U+d)-\mathcal P(H-U,U)
-\mathcal P(H-X,X+d)+\mathcal P(H-X,X). \tag{E}
$$
La primera diferencia proviene de mover la prueba en $l$ sobre una marca real en $i$. La segunda, con signo contrario, proviene de mover la prueba en $i$ sobre una real en $l$. Los factores coinciden también en el borde. Dos inserciones tienen respuesta total acotada por la suma de los dos saltos simples originales, por comparación con la evolución tras la segunda inserción desplazada por el primer salto. La integrabilidad absoluta sigue de la cota de $\phi$ y de $\mathbb E f_i=j$ para $i\ge1$, con salto uno para $i=0$. Para $u>0$ sólo interviene $F$ y (E) es cero por telescopado.

Para $u<0$ sean $b_i',b_l'$ las alturas alcanzadas en sus filas por las inserciones simples y $P_i^\nu$ el premio futuro desde $i$ al destino $\nu\in\{F,G\}$, con $-\infty$ para lo inviable. En cero se cuentan las marcas de tasa $j$ por permanencia. Escribir
$$
L_\nu=b_i'+P_i^\nu,\quad R_\nu=1+b_i'+P_l^\nu,\quad
X_\nu=(L_\nu-h^l_\nu)^+,\quad d_\nu=(R_\nu-H_\nu)^+.
$$
Se tiene $d_\nu\le D=(1+b_i'-b_l')^+$ y si $U_\nu>0$ hay igualdad, pues entonces $H_\nu=b_l'+P_l^\nu$. Para $w>D$ vale $(U_\nu+d_\nu-w)^+=(U_\nu-(w-D))^+$, mientras que para $1\le w\le D$ vale $U_\nu+(d_\nu-w)^+$. Esto verifica la separación en capas incluso si una componente de $U$ es cero. Por tanto (E) se reduce a
$$
\mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
$$

Si $d_F>0$ y $X_G>0$ existen caminos óptimos de $l$ a $F$ y de $i$ a $G$. El primero está a tiempo cero en una fila $\le p\le q$, así se han encontrado por saltos unitarios y ausencia de simultaneidad entre relojes. Intercambiar sus colas da $P_l^F+P_i^G\le P_i^F+P_l^G$ y hace finitas las cuatro cantidades. Sigue
$$
d_F\le(R_F-L_F)^+\le(R_G-L_G)^+=d_G,
$$
con la última igualdad porque $X_G>0$. En particular $d_F>d_G$ fuerza $X_G=0$. Justo antes de cada incremento de $F$ en $H_F+z$, $-X_F\le z<d_F$ entero, los niveles de $G$ relativos a $H_G$ de ambos recorridos son
$$
C(z)=\begin{cases}\max(-X_G,z)&z<0,\\(d_G-d_F+z)^+&z\ge0,\end{cases}
\qquad A(z)=\max(-X_G,d_G-d_F+z).
$$
Si $d_G\ge d_F$ se tiene $C\le A$, y en el caso restante $X_G=0$ da igualdad. El orden de $\phi$ prueba (E) no negativa.

En el pasado remoto, toda trayectoria elegida para cada destino sale de la fila cero a un tiempo finito o permanece en esa fila. La respuesta a una inserción suficientemente antigua en cero es entonces $(1,1)$ por el límite superior de uno. Para $\phi\equiv1$, (E) y el cambio en tiempo cero son nulos. La masa media total de respuestas de $F$, ponderada por las tasas, vale siempre $j$ por su valor terminal. La entrada sola alcanza ese límite hacia el pasado, por lo que la contribución restante se anula para cualquier $\phi$ acotada. Así $K(-\infty)=j\mathbb E\phi(Q(t))$. La monotonía da (G). Este paso evita pedir integrabilidad uniforme de una suma infinita de respuestas en la recta.

Para $0\le s\le t$, usar el test $\Phi_u(x)=\mathbb E\Phi(x+\Pi_j(t-u))$ con $\Pi_j$ Poisson independiente. Se cumple $\partial_u\Phi_u=-j\Delta\Phi_u$ para la diferencia hacia adelante, por el semigrupo de incrementos independientes y Lipschitz. Compensar los saltos de $Q(u)$, que para $u>0$ son los de la fila $p$, e integrar (G) para cada $\Phi_u$. El extremo $u=0$ no aporta masa. Se obtiene
$$
Q(t)\ge_{\rm cx} Q(s)+\Pi_j(t-s)
$$
como comparación de variables escalares de igual media. Para $p=0$ vale igualdad en ley por independencia de la entrada futura.

**Intento de refutación del signo.** Si se invierte $p\le q$, el paso puede fallar. Con $i=0,l=1,p=1,q=0$, alturas iniciales iguales a cero y sin otras marcas hasta los destinos, se tiene $h^i=(0,1)$, $h^l=(1,0)$, $H=(1,1)$, $h^{il}=(2,1)$. Para $\Phi(x)=(x-1)^+$, (E) vale $-1$. Esto refuta la extensión del argumento local a la orientación contraria. Como control finito adicional, enumeré alturas $(0,h_1,h_2)$ con $h_1,h_2\in[-2,2]\cap\mathbb Z$, las dos aristas, todas las palabras de hasta tres marcas antes de $G$ tras las inserciones y de hasta dos entre $G$ y $F$, sobre tres filas. En cada caso comparé en orden creciente los argumentos de $\phi$ de los dos sumandos positivos de (E) con los de los dos negativos, con multiplicidades. Las 156000 elecciones con $p\le q$ pasaron, 1312 estrictamente en algún índice. En las 78000 invertidas hubo 15830 fallos. La prueba general es la geométrica anterior.

### 5.3. Paso a la recta mediante una sola pendiente auxiliar

Fijar $c$ interior, $r=r(c)$ y $j=v(r)>1$. Para $z<r$ se tiene $v(z)<j$ por §2.1. Una opción que entra en fila uno a tiempo $-u$, $m-1\le u<m$, se prolonga hacia atrás hasta $-m$ por permanencia en cero con un reloj **auxiliar de tasa uno**, independiente de la entrada real. Se completan las filas negativas con relojes independientes. Como $h_0(-u)\le h_0(1-m)$, el argumento de 57.39–43 da
$$
h_n(0)+zn\le Y_n=\sup_{m\ge1}\{h_0(1-m)+W_m^{(n)}(z)\},
$$
donde el segundo término es el máximo afín hacia la fila $n$ con relojes de tasa uno. Es independiente de $h_0$. Por (U),
$$
\mathbb E e^{\theta Y_n}
\le\sum_{m\ge1}\exp\!\left\{j(m-1)(e^{-\theta}-1)+m(e^{\theta v(z)}-1)\right\}\le C_{j,z}
$$
para $\theta>0$ suficientemente pequeño, ya que la derivada en cero del coeficiente de $m$ es $v(z)-j<0$. La cota es independiente de $n$. Se sigue $\limsup_n\mathbb E h_n(0)/n\le-z$ y luego $\le-r$ al hacer $z\uparrow r$.

Sea $\nu_n$ la ley vista desde una fila uniforme en $1,\ldots,n$, con gradientes completados por cero a la izquierda del tándem. Por telescopado y la tasa de §5.1,
$$
\int C_c(\eta_0)\,d\nu_n=j+c\,\mathbb E h_n(0)/n,\qquad
\limsup_n\int C_c(\eta_0)\,d\nu_n\le g(c).
$$
Como $C_c(x)\ge1+\min(c,1-c)|x|$, hay ajuste para cada coordenada, extendiendo el sumatorio en un número fijo de filas para cualquier desplazamiento fijo. Todo límite es invariante espacialmente por promedio de traslaciones. Para la invariancia temporal, en una ventana finita y a tiempo fijo truncar la dependencia a distancia $R$ por la cola de $D_t$. La probabilidad de estar a distancia acotada por $R$ más el ancho de la ventana del borde tiende a cero al crecer $n$. Sobre el resto se ve la evolución ordinaria de la recta. Usar la estacionariedad en tiempo del tándem y luego $R\to\infty$ identifica la invariancia.

Fatou y §2.2 fuerzan igualdad de costos en todo límite y convergencia de las medias de $C_c$. Esto demuestra a la vez $\mathbb E h_n(0)/n\to-r$ y $\nu_n\to\mu_r$ por §4. Para cada desplazamiento fijo, las medias de costo también convergen usando la identidad telescópica en $n$ más ese desplazamiento y quitando los primeros términos fijos. Por truncación hay integrabilidad uniforme de los gradientes desplazados.

**Cotejo de 57.30–55.** La última marca de la primera fila antes de $-n/c$ tiene edad exponencial independiente de la entrada. Se puede proseguir desde allí por permanencia hasta $-n/c$ y el puente de $n-1$ avances en $n/c$ unidades. Dividir por $n$ da el minorante en probabilidad $(-j+g(c))/c=-r$ y la parte negativa está acotada en $L^2$ por la entrada en el tiempo gamma dividida por $n$. Para el mayorante original, si $m\ge Dn$ usar $z<r$, dejando por las dos cotas lineales una penalización de al menos $(j-v(z))m/2$ antes del término $(r-z)n$. Se absorbe tomando $D$ grande. Si $\delta n\le m<Dn$ usar $z=r$ y tolerancias de tamaño $\epsilon m$ en ambas cotas. El exceso residual es $\le2\epsilon Dn+O(1)$. En ambas regiones se suman las excepciones por Cauchy–Schwarz, con costo por término $\le C(m+n)e^{-bm}$ por el segundo momento de $M_m$ y las colas exponenciales. Si $m<\delta n$, la permanencia en el origen hacia atrás permite dominar todas las opciones por $(1+|r|)M_{\lceil\delta n\rceil}$ en el mismo destino, de media $O(\delta n+1)$. Haciendo decrecer $\delta,\epsilon$ se recupera el límite. La vía de una pendiente evita estos recortes.

La misma prueba admite $c_n$ en un compacto interior. En una subsucesión $c_n\to c$, tomar $z_n=r(c_n)-\delta$ con $\delta>0$ fijo. El margen $v(r(c_n))-v(z_n)$ está separado de cero por continuidad y crecimiento estricto de $v$. Las constantes exponenciales anteriores son uniformes. Pasar a $\delta\downarrow0$ da el mismo límite superior y Fatou se aplica a los costos variables por truncación. Así, para observables locales en primer momento, la convergencia a la familia correspondiente se puede tomar localmente uniforme en $c$.

Para transferir la comparación, promediar sobre $p=1,\ldots,n$, $q=p+m$, con $m\ge0$ fijo. El argumento de cono da convergencia en ley conjunta de las alturas relativas en tiempos fijos y de los gradientes iniciales de esa ventana. Las corrientes son no negativas y de media $jt$, igual a la media del límite. Esto y el control anterior de los gradientes dan integrabilidad uniforme para pasar las pruebas Lipschitz. Se obtiene en la recta, con $\Pi_j$ independiente,
$$
h_0(t)-h_m(0)\ \ge_{\rm cx}\ h_0(s)-h_m(0)+\Pi_j(t-s),\qquad 0\le s\le t.
$$
Al aproximar el cuadrado centrado por prolongaciones tangentes crecientes se deduce la cota de varianza de 57.65–73, incluso con valores infinitos. Para $s=m=0$,
$$
\mathbb E|J_0(t)-jt|\ge 2jt\,\mathbb P(\operatorname{Pois}(jt)=\lfloor jt\rfloor)
\sim\sqrt{2jt/\pi}. \tag{R}
$$
La igualdad de la desviación absoluta de Poisson con la expresión central se comprueba desplazando un índice en la parte positiva. Stirling da el equivalente, uniforme para $j$ en compactos de $(1,\infty)$. Éste es el único uso de la comparación en la exclusión de caras.

## 6. Exclusión de una cara plana de la semilla

Supóngase $\partial v(r)=[a,b]$ con $0<a<b\le1$. Entonces $g(c)=j-rc$ en $(a,b)$ y ya se dispone de $\mu_r$ y (R) por cualquier $c$ de ese abierto. Fijar $K=[c_0-\gamma,c_0+\gamma]\Subset(a,b)$, $\gamma>0$. Para duración $L$, $Z=W+r\Delta i-jL$. La escala de 58.40–47 es determinista,
$$
D(T)=1\vee\sup_{\substack{1\le t\le T\\m/t\in K,\ m\in\mathbb Z}}
\frac{\|(jt-rm-H^+(t,m))^+\|_4}{\sqrt t}.
$$
Es no decreciente y $\le C\sqrt T$ porque $H^+\ge0$. No se utiliza ninguna relación entre $D(2T)$ y $D(T)$.

### 6.1. Abanico, exceso grueso y exceso en una tira fina

Para $1\ll L\le T$, desde una punta fija se conecta simultáneamente a todos los extremos de la otra punta con $|\Delta i-c_0 L|\le\gamma L/8$. La pérdida total por conexión se domina, salvo fallo $\le Ce^{-dL^{1/4}}$, por $D(T)\sqrt L\,U$ con $\|U\|_4\le C_K$. La punta fija puede ser inicial o final. En 58.49–58, para salida fija cero y llegada $y$, usar $\ell_k=2^{-k}L$ hasta el último $\ell_k\ge L^{1/4}$. A tiempo $L-\ell_k$ tomar el nodo más próximo a $y-c_0\ell_k$ en una malla de paso $\lfloor\gamma\ell_k/16\rfloor$. La primera desviación de velocidad es $\le\gamma/4+\gamma/16$, las siguientes $\le3\gamma/16$. Se usan $O_K(2^k)$ aristas al nivel $k$, pues cada hijo admite un número acotado de padres por el redondeo. La norma cuarta del máximo de pérdidas con $H^+$ es a lo sumo
$$
C_K 2^{k/4}D(T)\sqrt{\ell_k}=C_K D(T)\sqrt L\,2^{-k/4}.
$$
Sumar en $k$ y agregar el último tramo de longitud $<2L^{1/4}$ con pérdida $\le C_K L^{1/4}$ por acceso. Las $O_K(L)$ conexiones tienen acceso simultáneo salvo el fallo indicado, ya que todas sus velocidades están en $K$. Con llegada fija se trazan los nodos desde cada salida a tiempos $\ell_k$ y se leen los premios en el sentido original. No se necesita reversibilidad de la dinámica.

Para una ventana $I$ de destinos de longitud $\le RL$, sea $P_L(I)$ la parte positiva del máximo de $Z$ con origen libre. Cubrir $I$ por un número acotado de ventanas, cada una conectable a una punta fija en una losa **independiente** posterior de longitud $L$. Por el abanico y Markov, las pérdidas de todos los conectores de una ventana son $\le C D(T)\sqrt L$ con probabilidad al menos $1/2$. Concatenar y usar el techo de §2.2 en un destino a duración $2L$ da
$$
\mathbb P(P_L(I)>xD(T)\sqrt L)\le C_R e^{-d_R x}\qquad (x\ge0).
$$
Sólo el conector consume la escala $D(T)$, de modo que $2L>T$ no causa problema.

Sea $P_L(e,z,\eta)$ el exceso positivo máximo en $|i(u)-eu-z|\le\eta L$ con ambos extremos libres, cero si no hay camino. En 58.70–94, dado $\epsilon>0$ tomar
$$
q=\exp[-d_0\min((\epsilon/3)^2,\epsilon/3)]<1.
$$
Prolongar hacia un único destino en tiempo $\alpha L$, $\alpha<1$. Elegir $\alpha$ tan pequeño que el abanico pierda $\le(\epsilon/2)D(T)\sqrt L$ con probabilidad $\ge(1+q)/2$ para $L$ grande. Esto es posible pues la cota de cuarto momento normalizada por $D(T)\sqrt L$ lleva factor $\sqrt\alpha$. En una ventana de anchura $\gamma\alpha L/8$ centrada en $eL+z$ caben los destinos de $M=\lfloor c_K\alpha/\eta\rfloor$ traslaciones enteras disjuntas de la tira, si $\eta$ es pequeño y luego $L$ grande. El redondeo de la punta común queda dentro del margen. Las pruebas iniciales son iid por restricción a conjuntos disjuntos de espacio-tiempo. Si su probabilidad de superar $\epsilon D(T)\sqrt L$ es $p$, entonces
$$
(1-(1-p)^M)(1+q)/2\le q.
$$
El techo vale porque $\epsilon D(T)/(2\sqrt{1+\alpha})\ge\epsilon/3$. En particular $p\le M^{-1}\log((1+q)/(1-q))$. Al tomar $\eta\downarrow0$ tras el límite superior en $L$, el exceso normalizado tiende a cero en probabilidad uniformemente en $T\ge L,z$. La cota de ventana gruesa con $R=2$ da, para algún $\lambda>0$ independiente de $\eta\le1$,
$$
\lim_{\eta\downarrow0}\limsup_{L\to\infty}\sup_{T\ge L,z}
\mathbb E\exp\{\lambda P_L(e,z,\eta)/(D(T)\sqrt L)\}=1. \tag{F}
$$
Se elige $2\lambda$ dentro del rango de integrabilidad. Sin el prefactor uno del techo para niveles positivos arbitrariamente pequeños la amplificación no daría esta conclusión.

### 6.2. El costo de las velocidades extremas

Para $e=a$ o $b$ se prueba en 59.3–73 que, dados $\delta,\epsilon>0$, con probabilidad tendiente a uno uniformemente en $z\in\mathbb R,T\ge L$ existe un camino en la tira de radio $\delta L$ alrededor de $eu+z$ con $Z\ge-\epsilon D(T)\sqrt L$. Los extremos quedan libres. Es el paso que permite incluir $b=1$.

**Variación transversal.** Fijar $\mu>0$ pequeña y $\sigma=-1$ en $a$, $+1$ en $b$. Elegir $h>0$ pequeño con
$$
0\le v(r+\sigma h)-j-\sigma he\le h\mu/32.
$$
Esto usa sólo derivadas laterales convexas. Dividir cada una de $N$ losas de duración $L$ en $M$ partes de duración $\ell=L/M$ con $1/M\le\mu/8$. En cualquier subconjunto de partes usar el precio $z=r+\sigma h$ y en el resto $r$. Para toda elección y todo camino desde cero con desplazamiento total $\le2NL$, con probabilidad tendiente a uno con $N$ para $L$ grande fijo se cumple
$$
\sum_{\rm partes}(W+z\Delta i-v(z)\ell)\le(h\mu/32)NL. \tag{P}
$$
Aquí $z$ designa en cada sumando su precio elegido. Para una lista fija de destinos deterministas los máximos son independientes entre partes. Por (U) existe $\lambda>0$ con $\psi(\lambda v(z))\le\lambda h\mu/64$ para ambos precios. La misma cota para $\ell$ grande se obtiene por 59.36–40 separando la excepción exponencial de la cota lineal y aplicando Cauchy–Schwarz con la cola de $M_\ell$ a $\lambda$ pequeño. Las listas y subconjuntos se cuentan por
$$
2^{NM}\binom{\lfloor2NL\rfloor+NM}{NM}\le [C(1+L/M)]^{NM}.
$$
Su tasa por unidad de tiempo tiende a cero al hacer crecer $L$ con $M$ fijo y Chernoff da (P).

En un camino con $Z\ge-h\mu NL/32$, elegir después las partes donde $\sigma(\Delta i-e\ell)>0$. Entonces $\sum(\sigma(\Delta i-e\ell))^+\le3\mu NL/32$. Si su velocidad total está a distancia $\le\mu/8$ de $e$, la suma de módulos es $\le(6/32+1/8)\mu NL$. En una parte incompleta el desvío es $\le|\Delta i-e\ell|+\ell$ por monotonía. Se paga una sola $\ell$ por losa al tomar el supremo de sus sumas parciales. La constante total es $\le6/32+1/8+1/8<1$. Para realizar tal camino, elegir $c\in(a,b)$ a distancia $<\mu/16$ de $e$ y usar el puente a $\lfloor cNL\rfloor$. Por afinidad, para cualquier $\omega>0$ elegido tras fijar $L$ se obtiene con alta probabilidad
$$
\sum_{k<N}\sup_{0\le u\le L}|i(kL+u)-i(kL)-eu|\le\mu NL,
\qquad Z\ge-\omega NL. \tag{V}
$$
Se pide al puente la menor de las dos tolerancias. Este uso de una velocidad interior evita postular acceso a velocidad uno.

**Entropía y pérdidas.** Para $w=\eta L$, sea $y_k=i(kL)-ekL$. Mantener un centro $z_k=wn_k$, inicialmente cero, mientras $|y_k-z_{k-1}|\le w$ y, al cambiar, redondear $y_k$ al múltiplo más cercano. Cada cambio consume al menos $w/2$ de variación desde el anterior y su tamaño es a lo sumo dicha variación más $w$. Por tanto $\sum_{k=1}^N|n_k-n_{k-1}|\le3\mu N/\eta$ y $|y_k-z_k|\le w$. Salvo en un conjunto $E$ de a lo sumo $\mu N/\eta$ losas, el camino queda dentro del radio $2w$ del centro asignado durante toda la losa. Las parejas de listas y conjuntos se cuentan por
$$
2^d\binom{N+d}{N}\sum_{l\le\mu N/\eta}\binom Nl,\qquad d=\lfloor3\mu N/\eta\rfloor.
$$
El logaritmo dividido por $N$ tiene límite superior $O((\mu/\eta)\log(\eta/\mu))$ cuando $\mu/\eta$ es pequeño, independientemente de $L$.

Si la afirmación de tiras libres fallase con probabilidad $\ge p>0$ en una sucesión $L\to\infty$, para $2\eta<\min(\delta,1)$ toda tira de radio $2\eta L$ tendría probabilidad de fallo $\ge p$ al mismo umbral por inclusión tras una traslación entera. Para cada lista fija, independencia de las losas y Chernoff dan al menos $pN/2$ fallos salvo $e^{-d_pN}$. Sobre las no excepcionales acotar las partes positivas por el exceso fino normalizado de (F), con centro en coordenada de tiempo local $e kL+z_k$. En $E$ usar el exceso grueso normalizado en la ventana de destinos de radio $w$ alrededor de $e(k+1)L+z_{k+1}$. Esto cubre incluso una excursión enorme dentro de una losa. Para cada lista y $E$ deterministas las variables son independientes. A $\lambda$ pequeño común, el logaritmo del momento exponencial de cada exceso grueso es $\le C$. Por (F), tomando $\eta$ pequeño y después $L$ grande, el de cada fino es $\le\lambda\epsilon p/32$. Elegir $\mu$ tan pequeño que $C\mu/\eta\le\lambda\epsilon p/32$, $\mu/\eta\le p/4$ y la tasa del conteo sea menor que $\min(d_p,\lambda\epsilon p/16)$. Se puede aumentar $L$ después para (V). Chernoff da costo $\le e^{-\lambda\epsilon pN/16}$ de que la suma supere $\epsilon pN/8$. La unión da ambos controles para todas las listas cuando $N\to\infty$. No se condiciona en la lista aleatoria del camino.

Quedan al menos $pN/4$ fallos fuera de $E$ y las partes positivas pagan a lo sumo la mitad de esa pérdida. El total satisface $Z\le-(\epsilon pN/8)D(T)\sqrt L$, incompatible con (V) para $\omega=\epsilon p/(16\sqrt L)$. Se fijaron $L,T$ antes de crecer $N$. Con esto se obtiene el camino libre casi óptimo a cada velocidad extrema.

### 6.3. Cerrar la escala y obtener la contradicción

Para $m/t\in K$ y $\alpha>0$ suficientemente pequeña resolver
$$
L_a+L_b=(1-4\alpha)t,\qquad aL_a+bL_b=m-4\alpha c_0t .
$$
Ambas duraciones son $\ge\beta t$ con $\beta>0$ uniforme en $\alpha$ pequeña y en $m/t\in K$, pues $(m/t-4\alpha c_0)/(1-4\alpha)$ permanece separado de los extremos de la cara. La línea quebrada de 60.21–30 consta de los seis tramos
$$
(\alpha t,c_0),\quad(L_a,a),\quad(\alpha t,c_0),\quad
(\alpha t,c_0),\quad(L_b,b),\quad(\alpha t,c_0).
$$
Se fijan las dos puntas globales y el corte entre las piezas tercera y cuarta, redondeando allí al entero más próximo. En cada tramo extremo se pide un camino de §6.2 con $\delta=\alpha\gamma/32$ y $T=t$. Salvo probabilidad que tiende a cero las dos pérdidas juntas son $\le2\epsilon D(t)\sqrt t$. Los cuatro tramos restantes tienen una punta fija cada uno y la otra se desvía de la recta en $\le\delta t+1\le\gamma\alpha t/8$. Por el abanico hay conexiones simultáneas con pérdida total a lo sumo $\sqrt\alpha D(t)\sqrt t$ por una variable de norma cuarta acotada, salvo fallo que tiende a cero. Para cada tolerancia del cociente se elige $\epsilon$ suficientemente pequeño, se toma el límite superior en $t$ a $\alpha$ fija y luego $\alpha\downarrow0$. Resulta
$$
X(t,m)=\frac{(jt-rm-H^+(t,m))^+}{D(t)\sqrt t}\longrightarrow0
\quad\text{en probabilidad uniformemente en }m/t\in K.
$$
En el último paso sólo se afirmó uniformidad de la probabilidad individual en $m$, suficiente aquí.

La norma cuarta de $X$ está acotada por uno. Esto solo no implica que tienda a cero. Para $k\ge2$ fijo partir $m$ en $k$ enteros positivos $m_i$ equilibrados con diferencia máxima uno y tiempos $t_i=t m_i/m$. Así $m_i/t_i=m/t$ exactamente, incluso en el borde de $K$. Las pérdidas por pieza divididas por $D(t)\sqrt{t_i}$ son independientes, de norma cuarta $\le1$, y van a cero en cada momento de orden menor que cuatro por el paso anterior y $D(t_i)\le D(t)$. Salvo fallo de acceso en alguna pieza, $X$ está dominada por su suma con pesos $\sqrt{t_i/t}$. En la excepción $X\le C_K\sqrt t$ y la probabilidad es $\le C_ke^{-d_kt}$. Al expandir la cuarta potencia de la suma, todos los términos mixtos tienden a cero por independencia. Los puros tienen límite superior total $\le\lim\sum_i(t_i/t)^2=1/k$. Enviar $k\to\infty$ prueba $\sup_{m/t\in K}\|X(t,m)\|_4\to0$.

Si $D$ fuese no acotada, tomar horizontes $T_n$ con $D(T_n)\to\infty$ y casi maximizantes $(t_n,m_n)$ que den al menos $D(T_n)/2$ en el supremo. Entonces $t_n\to\infty$ por acotación local y $\|X(t_n,m_n)\|_4\ge1/2$ pues $D(t_n)\le D(T_n)$. La contradicción muestra que $D$ está acotada. Se obtiene
$$
\sup_{m/t\in K}\|(jt-rm-H^+(t,m))^+\|_4=o(\sqrt t).
$$

En 60.40–58 se usa la variable centrada de equilibrio
$$
Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt.
$$
En acceso, su parte negativa está dominada por la pérdida de la semilla del mismo origen y en los mismos relojes. Si no hay acceso, la permanencia en cero da el mayorante $jt+|r|m+|h_0(0)-h_{-m}(0)|$ de media $O_K(t)$, independiente del fallo exponencial. Por tanto $\sup_{m/t\in K}\mathbb E|Y_m(t)|=2\sup_{m/t\in K}\mathbb E Y_m(t)^-=o(\sqrt t)$. No se aplicó orden convexo hacia esos orígenes a la izquierda.

Elegir $c_1<c_2$ interiores a $K$, $t=n/(c_2-c_1)$ y $m=\lfloor c_1t\rfloor$. Entonces $m/t,(m+n)/t\in K$ para $n$ grande. Restar $Y_{m+n}$ de $Y_m$ en el mismo equilibrio da por traslación $\mathbb E|S_n-rn|=o(\sqrt n)$ para $S_n=h_0(0)-h_n(0)$. A tiempo arbitrario grande volver a $m=\lfloor c_1t\rfloor$ y usar
$$
J_0(t)-jt=Y_m(t)+h_{-m}(0)-h_0(0)-rm.
$$
La desviación absoluta media sería $o(\sqrt t)$, en contradicción con (R). El paso usa sólo primeros momentos de la recta y el caso $p=q$ del intercambio.

Como toda subpendiente finita es positiva y a lo sumo uno, se ha descartado todo subdiferencial no puntual, aun si $b=1$. Por convexidad la derivada de $v$ es continua. La afinidad de $g$ en un intervalo interior daría un apoyo con varias direcciones, ya excluido. El resultado de §3 y la descripción del rango implican las inversas continuas estrictamente crecientes del dictamen. Si $r_*<\infty$, $v'=1$ desde $r_*$ por continuidad. En ningún paso se fijó el valor de $r_*$.

## 7. Fuentes externas y ruta mínima de ensamblado

Consulté las fuentes externas el 14 de diciembre de 2026.

- La regla en [Groisman, Ramírez, Saglietti y Zaninovich, ecuación (2), p. 3](https://arxiv.org/pdf/2504.15837v2#page=3) comienza en la columna uno. Al trasladar el origen, la semilla hacia $k$ exige $k-1$ avances. La fórmula $1+2\sqrt c$ mencionada en [A] 75 procede de [Dauvergne, Nica y Virág, definiciones 6.3–6.4 y corolario 6.5, pp. 51–52](https://arxiv.org/pdf/1907.10160#page=51), con curva $t+2\sqrt{tn}$ para el modelo libre en líneas. No se usa esa comparación ni un resultado de borde.
- Verifiqué la correspondencia metodológica con [Janjigian, Rassoul-Agha y Seppäläinen, arXiv 2611.33433, proposición 4.4](https://arxiv.org/pdf/2611.33433#page=18), [lema 5.2 y longitudes récord](https://arxiv.org/pdf/2611.33433#page=24), [§6](https://arxiv.org/pdf/2611.33433#page=27) y [§7](https://arxiv.org/pdf/2611.33433#page=38). Su teorema considera pesos iid en vértices del modelo de crecimiento en esquina. Aquí se requieren pruebas propias para las restricciones aleatorias de acceso, la adición de un proceso de Poisson y los extremos en tiempo real, dadas en §3. No se importa el teorema de diferenciabilidad.
- La versión finita de BK para eventos crecientes y testigos positivos figura en [Grimmett, teorema 7.2, p. 22](https://www.statslab.cam.ac.uk/~grg1000/papers/kesten-ptrf-final.pdf#page=22). En §3.3 se probó directamente la versión suficiente de parámetro $\le1/2$, con su paso a Poisson.
- Para el intercambio consulté [Last y Penrose, Lectures on the Poisson Process, teorema 4.1, ecuación (4.2)](https://www.math.kit.edu/stoch/~last/seite/lectures_on_the_poisson_process/media/lastpenrose2017.pdf#page=39). En cada arista se aplica en una ventana finita, condicionando en el exterior y separando las partes positiva y negativa integrables. En este caso la identidad también resulta de condicionar en el número de marcas, escoger una de ellas por simetría y usar $n\mathbb P(N=n)=\mathbb E N\,\mathbb P(N=n-1)$ para $N$ Poisson. Para integrandos anteriores a la marca se recupera la compensación ordinaria.

**Ruta recomendada.** Usar primero el cono, la superaditividad y el puente inferior de [A] §2. Adelantar el equilibrio preliminar de [A] §3.1 y la identidad de 58.24–30 para obtener (U) con la extensión al borde de §2.2 de esta lectura. Así se puede omitir el conteo por bloques de [A] §2.3. Seguir III.53–55, identificar la densidad por el argumento de Birkhoff de §4 y probar unicidad por cancelación. Para excluir una cara bastan III.56 con $p=q$, la reducción de §5.3 a una pendiente auxiliar y III.58–60 a partir del abanico. El punto fijo temporal de [A] §5.1 y la representación por el pasado se pueden reservar para sus usos ulteriores. Ningún paso de esta ruta usa la fórmula de adelantamientos, la presión cúbica, un criterio de curvatura, el límite browniano o el paisaje.
