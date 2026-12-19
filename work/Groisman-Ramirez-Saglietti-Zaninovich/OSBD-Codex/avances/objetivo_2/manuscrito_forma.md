# OSBD a densidad fija · III. La curvatura de la forma

Desde las colas estacionarias y la primera discrepancia hasta el límite browniano y la curvatura estricta en cada dirección interior.

## Teoremas del tercer tomo

**Forma.** En la deposición balística unilateral con relojes de Poisson de tasa uno, $g$ es estrictamente cóncava en $(0,1)$ y $v$ es convexa y de clase $C^1$ en la recta. Sea $r_*=\lim_{c\uparrow1}(-g'(c))$, admitiendo el valor infinito. Las funciones $v'$ y $-g'$ son inversas crecientes entre $I_*=(-\infty,r_*)$ y $(0,1)$. Se tiene
$$
  \boxed{\quad v\in C^2(I_*),\qquad v''(r)>0,\qquad
      g\in C^2((0,1)),\qquad g''(v'(r))=-1/v''(r).\quad}
$$
La curvatura queda acotada por arriba y separada de cero en valor absoluto en cada compacto interior. Esto verifica la hipótesis (CU) de los dos tomos anteriores.

**Equilibrio.** Antes de establecer la curvatura se obtiene, para cada pendiente $r\in I_*$, una ley ordinaria de equilibrio $\mu_r$ de densidad determinista $r$. Para $S_n=h_0-h_n$ y $B_n^r$ el perfil interpolado en la malla $i/n$ con valores $(h_i-h_0+r i)/\sqrt n$, se prueba
$$
     \frac{\operatorname{Var}_{\mu_r}S_n}{n}\longrightarrow\chi(r)>0,
     \qquad B_n^r\Longrightarrow\sqrt{\chi(r)}\,\mathcal B
                      \quad\text{en } C_{\rm loc}(\mathbb R).
$$
El browniano $\mathcal B$ es bilateral estándar con ramas independientes. La función $\chi$ es continua. Los errores de la varianza por sitio y de la ley en distancia acotada Lipschitz a radio fijo son menores que toda potencia inversa del logaritmo. Las estimaciones son uniformes en compactos de $I_*$.

**Consecuencias.** El capítulo 103 conecta estas pruebas con los resultados de los tomos I y II. En particular el coeficiente cúbico de las presiones es $\chi^2v''/24$ y la escala de la semilla en dirección $c$ es $(\chi^2v''/2)^{1/3}T^{1/3}$ con las funciones evaluadas en $r=-g'(c)$. La identificación del campo límite con el paisaje dirigido usa la demostración adicional del tomo II. La dirección de la semilla es $c=(k-1)/T$ y se considera en un compacto de $(0,1)$.

## Modelo y orden de las dependencias

**Convenciones.** En cada marca de la fila $i$ se actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Las filas son enteras y sus relojes de Poisson independientes. Sean $\eta_i=h_{i-1}-h_i$ y $f_i=1+\eta_i^+$. Al remontar las marcas desde una fila se cobra uno y se puede permanecer o retroceder una fila. Para los premios máximos $H_{s,t}(i,j)$ se asigna $-\infty$ a una conexión inexistente. En los momentos puntuales de la semilla se usa $H^+$, con cero en el fallo. Si hay empates se indica cuándo se elige el óptimo inferior.

**Velocidades.** Para la entrada afín de pendiente $r$ se escribe
$$
 \begin{aligned}
    W_t(r)&=\max_i\{H_{0,t}(i,0)-r i\},&
    v(r)&=\lim_{t\to\infty}t^{-1}\mathbb E W_t(r),\\
    g(c)&=\min_r\{v(r)-cr\},&
    P(b,r)&=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{bW_t(r)} .
 \end{aligned}
$$
El término lineal del premio es $+r$ por avance. El equilibrio ordinario se observa a tiempo y sitio fijos y se deja independiente de los relojes futuros. Se distinguen siempre la ley ordinaria y la ley ponderada por un contacto.

**Qué se reutiliza.** Las notas [A] a [I] se identifican en el [mapa](../../MAPA.md). Se parte de la construcción de la forma y los equilibrios en [A](../../notas/A/OSBD_integrabilidad_bulk.md). Las referencias a las pruebas del [Objetivo 1](../prueba_objetivo.md) y al [tomo I](manuscrito_equilibrio.md) hasta el capítulo 102 reutilizan pasos específicos. Se vuelven a demostrar los controles que dependían de (CU). El capítulo 103 ya aplica directamente las conclusiones bajo (CU).

**Cómo consultar el texto.** Los números de capítulo continúan desde el tomo II. Los rótulos son locales al tomo, las secciones a cada capítulo y las letras auxiliares a sus cálculos. Los superíndices como I.3 indican el tomo y capítulo de otra prueba. La edición en Markdown mantiene además los enlaces a las notas de referencia. Los [dictámenes](forma/revision.md) especifican las objeciones y las reparaciones. Se conserva por separado el [programa exploratorio](forma/programa.md).

## Recorrido de la prueba

**1. Diferenciabilidad y concavidad estricta.** Los capítulos 53 a 55 adaptan la estrategia de [Janjigian, Rassoul-Agha y Seppäläinen](https://arxiv.org/pdf/2611.33433) para excluir dos pendientes de apoyo en una misma dirección. Los capítulos 56 a 60 usan un tándem alimentado por Poisson para excluir una misma pendiente de apoyo en dos direcciones. La corriente estacionaria conserva fluctuaciones al menos difusivas que una cara plana haría imposibles.

**2. Escalas previas.** Los capítulos 61 a 71 dan los primeros controles de localización, coalescencia y mezcla. Al intercambiar inserciones para dos tiempos se obtienen momentos difusivos con pérdidas logarítmicas. Los capítulos 72 a 79 combinan una martingala para precios futuros y las pruebas de aristas estrictas para eliminar la pérdida. Resultan tanto la cota de varianza como el Objetivo 1 sin suponer (CU).

**3. Elegir la unidad de altura.** Los capítulos 80 a 85 demuestran que $d v'$ es una medida localmente duplicante. El incremento $w_h(r)=v'(r+h)-v'(r-h)$ determina para altura $B$ el radio $B^2$ y el tiempo
$$
                            t_r(B)=B^2/w_{1/B}(r).
$$
Los capítulos 86 a 94 prueban el control de dos puntas, premios, presión, estabilidad y densidad de ramas en estas unidades. En particular, la potencia cúbica de la presión todavía se reemplaza por el orden $b^2w_b(r)$.

**4. Comparar los contactos y recuperar la curvatura.** Los capítulos 95 a 100 vuelven a la construcción geométrica del tomo I con la escala temporal desconocida. La comparación da la convergencia de las masas $M_n$ y la factorización contra pruebas del perfil. En el capítulo 101 se obtiene la tasa para (IB) y en el 102 se aplica a una misma semilla con entradas de pendientes cercanas. La positividad de la segunda derivada de un máximo convexo, como medida, permite comparar diferencias segundas por cocientes. El control de sus logaritmos es sumable en escalas diádicas. Esto cierra la curvatura sin haber usado el límite de paisaje ni el coeficiente de la presión.

## Índice de la demostración

### I. La forma y las colas estacionarias

- [53 · Exceso sobre un apoyo de la forma en un tubo largo](#capitulo-53)
- [54 · Extensión de los cruces a dos tiempos elegidos por el camino](#capitulo-54)
- [55 · Diferenciabilidad de la forma de semilla en toda dirección interior](#capitulo-55)
- [56 · Una corriente que domina un proceso de Poisson en orden convexo](#capitulo-56)
- [57 · Del tándem al equilibrio de la recta](#capitulo-57)
- [58 · Conectores en el interior de una hipotética cara plana](#capitulo-58)
- [59 · El costo de seguir las velocidades extremas de un tramo afín](#capitulo-59)
- [60 · Exclusión de tramos afines de la forma](#capitulo-60)

### II. Estimaciones iniciales y coalescencia

- [61 · Comprobación de las estimaciones elementales para la forma](#capitulo-61)
- [62 · Un módulo logarítmico para la velocidad característica](#capitulo-62)
- [63 · Encaje de los equilibrios sin hipótesis de curvatura](#capitulo-63)
- [64 · Presión y varianza del máximo contra la entrada media de equilibrio](#capitulo-64)
- [65 · Una tasa de potencia para el número de antepasados](#capitulo-65)
- [66 · Actividad en dos bloques y una primera cota de potencia para el perfil](#capitulo-66)
- [67 · Antepasado común y adelantamientos](#capitulo-67)
- [68 · Olvido en tiempo y separación espacial a una tasa de potencia](#capitulo-68)

### III. Momentos de las corrientes y los gradientes

- [69 · Momentos de la corriente a partir de los contactos en tiempo](#capitulo-69)
- [70 · Sumas espaciales mediante la entrada temporal de un tándem](#capitulo-70)
- [71 · Coalescencia por proyección de un umbral entero](#capitulo-71)
- [72 · Una estimación exponencial para la martingala inversa a partir de una sola conexión](#capitulo-72)
- [73 · Costos en una ventana de velocidades casi constantes en sus extremos](#capitulo-73)
- [74 · Un módulo de velocidad más fuerte que cualquier potencia del logaritmo](#capitulo-74)
- [75 · Control del orden de los momentos y de las probabilidades pequeñas](#capitulo-75)

### IV. Del contacto a la escala difusiva

- [76 · Dos bandas independientes y un ahorro en la característica](#capitulo-76)
- [77 · Pruebas de los relojes recientes bajo pesos de déficit](#capitulo-77)
- [78 · Aristas estrictas para dos destinos en el espacio y el tiempo](#capitulo-78)
- [79 · Momentos difusivos sin logaritmos ni hipótesis de curvatura](#capitulo-79)

### V. Regularidad de la velocidad y escalas locales

- [80 · Máximos dentro de una franja y oscilación de equilibrio](#capitulo-80)
- [81 · Réplicas y una escala local para la fluctuación característica](#capitulo-81)
- [82 · Regularidad de potencia de la velocidad](#capitulo-82)
- [83 · Pérdida de movilidad a tiempos menores que la escala local](#capitulo-83)
- [84 · La variación de la velocidad es una medida duplicante](#capitulo-84)
- [85 · Escalas de tiempo, altura y desplazamiento sin curvatura uniforme](#capitulo-85)

### VI. Puentes, presión y ramificación

- [86 · Puentes simultáneos por dos equilibrios de comparadores](#capitulo-86)
- [87 · Excesos en intervalos de tiempo arbitrarios](#capitulo-87)
- [88 · Cola de Bernstein para el equilibrio en las escalas variables](#capitulo-88)
- [89 · Dos copias, mezcla espacial y actividad](#capitulo-89)
- [90 · Contactos y ecuación para el perfil sin (CU)](#capitulo-90)
- [91 · Premios altos y tasa de desviaciones por la derecha](#capitulo-91)
- [92 · Número de ramas, desplazamiento de la separación y palabra marcada](#capitulo-92)
- [93 · Regularidad en las dos puntas y los dos tiempos en escala local](#capitulo-93)
- [94 · Estabilidad con exponentes locales](#capitulo-94)

### VII. Geometría de la separación y masas de contacto

- [95 · Premios y relleno en una losa corta con escala variable](#capitulo-95)
- [96 · Coronas a escala variable y comparación desde tiempos remotos](#capitulo-96)
- [97 · Pérdida por cambio de destino en las escalas propias](#capitulo-97)
- [98 · Datos de dos cortes y relojes exteriores sin autosimilitud exacta](#capitulo-98)
- [99 · Identificación de dos recintos en un intervalo central](#capitulo-99)
- [100 · Comparación de contactos en tamaños próximos](#capitulo-100)

### VIII. El perfil, la curvatura y la densidad fija

- [101 · Ley espacial y coeficiente de difusión en las pendientes interiores](#capitulo-101)
- [102 · Positividad de la curvatura por comparación relativa](#capitulo-102)
- [103 · Cierre en las direcciones de densidad fija](#capitulo-103)

---

<a id="capitulo-53"></a>

## 53 · Exceso sobre un apoyo de la forma en un tubo largo

[Nota original](forma/cruces.md) · [Índice](#índice-de-la-demostración)

**Línea separada del Objetivo 2. Sin (CU).** Se busca la diferenciabilidad de $g$ en toda dirección $0<c<1$, o equivalentemente la unicidad del minimizador de $v(r)-cr$. Esto excluiría un intervalo afín de $v$ de pendiente interior. La uniformidad bilateral de curvatura es una cuestión posterior. Aquí se prueba la primera estimación uniforme en la duración y se define la longitud que se usará para pasar a extremos arbitrarios.

La estrategia de las tres notas de esta prueba sigue a [Janjigian, Rassoul-Agha y Seppäläinen, *Differentiability of the shape function in the planar corner growth model*, §§3–7](https://arxiv.org/pdf/2611.33433), en adelante JRS, consultado el 13 de diciembre de 2026. En particular, §3 de esta nota corresponde a su proposición 4.4 y §4 a su lema 5.2. Su resultado para pesos de vértice iid no se aplica directamente. En OSBD los movimientos admisibles dependen de las marcas, los intervalos de tiempo son reales y una conexión de extremos dados puede faltar. Damos las pruebas en este modelo.

### 1. Convenciones y estimaciones de partida

Se usan los relojes de Poisson de tasa uno de la recta entera en tiempo bilateral, con ley ordinaria. Un camino en $[a,b]$ tiene fila $i(u)$ constante entre saltos. Puede avanzar una unidad al sonar la fila de llegada. Cobra una unidad por cada marca de su fila inmediatamente posterior, en $(a,b]$. Se toma continuo por la derecha. El camino puede quedarse quieto aunque haya marcas. En particular un camino sigue siendo válido al agregar marcas y su premio no baja. Al partirlo en un instante de salto se incluye ese salto sólo en el primer tramo.

Para $c\in(0,1)$ fijo sean
$$
 [r_-,r_+]=\arg\min_r(v(r)-cr),\qquad
 y(u)=i(u)-cu,\qquad
 Z_r(\pi)=W(\pi)-g(c)(b-a)+r(y(b)-y(a)),
$$
donde $W$ es el premio. Cada $Z_r$ es aditivo y si $r\in[r_-,r_+]$ es también $W(\pi)+r(i(b)-i(a))-v(r)(b-a)$. Por [A, §2](../../notas/A/OSBD_integrabilidad_bulk.md), $v$ es convexa, no decreciente, 1-Lipschitz y $v(r)\ge1+r^+$. De aquí la compacidad local uniforme de los minimizadores para $c$ interior y la concavidad finita de $g$. Para $\theta\downarrow0$,
$$
 g(c+\theta)=g(c)-r_+\theta+o(\theta),\qquad
 g(c-\theta)=g(c)+r_-\theta+o(\theta).
 \tag{Laterales}
$$
En efecto, para $c+\theta$ cualquier minimizador es $\ge r_+$ sumando las dos desigualdades de minimización. Sus puntos de acumulación pertenecen al intervalo original, luego converge a $r_+$. Las dos desigualdades encierran el cociente incremental. La dirección contraria da el otro extremo.

Usaremos dos hechos de [A], (Inf) y (Sup), independientes de la existencia de equilibrios.

* Si $m/t$ se queda en un intervalo compacto de $(0,1)$, para cada $\epsilon>0$,
$$
 \mathbb P\{H_{0,t}(i,i+m)<t(g(m/t)-\epsilon)\}\le C e^{-d t}.
 \tag{PuenteForma}
$$
  El premio vale $-\infty$ sin acceso. En [A] §2.2, en un minimizador de $v_b(r)-wr$ se sortean los empates de la entrada afín a tiempo $b$ para obtener media de avances $wb$. La envolvente de la media del premio afín tiene derivadas laterales iguales a las medias de los avances extremos por dominación por el cono de Poisson. Esto justifica el sorteo y da media de premio $b g_b(w)$. Al concatenar hacia atrás en tiempos disjuntos desde el punto final, las parejas son iid por traslación y tienen momentos exponenciales por (Cam). Primero se fija $b$ con $g_b(w)>g(w)-\epsilon/4$ por convergencia uniforme en el compacto de minimizadores, y se deja una fracción fija suficientemente pequeña $\gamma$ de tiempo para corregir. El defecto de avances, para $m/t$ cerca de $w$, queda entre $w\gamma t/2$ y $(1+w)\gamma t/2$ salvo error exponencial por Chernoff. Se completa hacia atrás por el cono de Poisson en la losa restante. La continuidad de $g$ y un subcubrimiento finito dan (PuenteForma).
* Para cada pendiente fija $r$ y $\epsilon>0$,
$$
 \mathbb P\{\exists\,\pi\ \text{hasta la fila } j\text{ en }[0,t]:
          W(\pi)+r(j-i(0))>(v(r)+\epsilon)t\}\le C e^{-dt}.
 \tag{LibreForma}
$$
  Recordamos la comprobación de [A] §2.3. En una losa de duración $b$ el máximo afín con destino en un bloque de $w=\lceil\gamma b\rceil$ filas tiene, dividido por $b$, cota superior $v(r)+(2v(r)+|r|)\gamma+o_{\mathbb P}(1)$ al crecer $b$. Se conecta el extremo derecho del bloque con todos los sitios hacia atrás en $2w$ unidades de tiempo adicionales por el cono de Poisson, y se usa la ley de los grandes números de [A] §2.1. Esa ley se obtiene concatenando óptimos de duración fija y haciendo crecer luego la duración, por superaditividad de la media. (Cam) y la unión sobre los destinos dan integrabilidad uniforme de la exponencial de cada múltiplo fijo del máximo dividido por $b$ para $b$ grande. En $t=mb$, salvo fallo exponencial del cono del único destino final, las listas monótonas de bloques que se pueden visitar en los cortes suman a lo sumo $C_\gamma^m$ por conteo de composiciones. A lista fija los máximos de las losas son independientes. Elegir primero $\gamma$ pequeño, luego un parámetro de Chernoff grande en las unidades de $b$ y al final $b$ grande absorbe el conteo. Para otro $t$ se alarga hasta el múltiplo siguiente quedándose en la misma fila sin perder premio.

Por la misma razón de acceso, para dos puntos dados cuyo desplazamiento en filas dividido por la duración $t$ queda en $[0,1-\zeta]$ se puede pedir sólo una conexión con fallo $\le C_\zeta e^{-d_\zeta t}$. En toda conexión el premio es no negativo. Si $t$ y la distancia son $O(s)$, la trayectoria se queda en el intervalo espacial de sus extremos por monotonía, y su variación transversal es $O(s)$.

### 2. Un hecho de percolación que usaremos

En la malla cuadrada con pasos positivos de coordenada, se declaran vértices abiertos o cerrados. Si para todo conjunto finito $E$ de vértices
$$
               \mathbb P(E\text{ cerrado})\le q^{|E|},
 \tag{Cerrados}
$$
con $q$ suficientemente pequeño, hay probabilidad positiva de una trayectoria infinita abierta desde cero.

En efecto, salvo que el origen sea cerrado, si no hay tal trayectoria el conjunto alcanzable por pasos abiertos es finito por ramificación finita. Dibujar los cuadrados unidad centrados en sus vértices y tomar el contorno exterior de su unión. Tiene un recorrido cerrado de aristas distintas que deja los cuadrados a la izquierda y rodea el origen. Para verlo se puede recorrer la frontera de la cara no acotada de la red de lados de los cuadrados. La red es conexa por lados compartidos y cada arista pertenece a un ciclo, de modo que en esa cara no se repite arista, aunque se pueda repetir vértice. Por cierre, de las $m$ aristas de este recorrido exactamente $m/2$ tienen normal exterior con coordenada positiva. Los vecinos por esos lados son cerrados, pues son sucesores de vértices alcanzados. Cada uno puede cobrarse a lo sumo dos veces. Hay a lo sumo $C m^2 4^m$ recorridos posibles rodeando el origen, fijando primero el punto de inicio a distancia $\le 2m$. El costo total se acota por $q+\sum_{m\ge4}C m^2 4^m q^{m/4}<1$ para $q$ pequeño.


### 3. La probabilidad de exceder un apoyo en un cruce

Para $R,\epsilon>0$ fijos y $r=r_+$ o $r=r_-$,
$$
 \lim_{s\to\infty}
 \sup_{\substack{n>0,\ a,z\in\mathbb R}}
 \mathbb P\left\{\begin{array}{l}
       \exists\,\pi\text{ en }[a,a+n],\quad Z_r(\pi)>\epsilon s,\\
       |y(u)-z|\le R s\quad(a\le u\le a+n)
              \end{array}\right\}=0 .
 \tag{Cruce}
$$
Por traslación del tiempo y un entero en espacio basta $a=z=0$ ampliando el radio a $(R+1)s$. Fijaremos a continuación un radio $R$ arbitrario para ese caso. La estimación para los extremos implica la de cada pendiente intermedia por linealidad.

Supongamos que a lo largo de una sucesión $s\to\infty$, $n=n_s$, la probabilidad es al menos $p>0$. Denotemos por $e=1$ el caso $r_+$ y por $e=-1$ el caso $r_-$. Usaremos la malla de §2. En la capa $k=k_1+k_2$ del vértice $w=(k_1,k_2)$ el tiempo inicial será $t_k=k(n+d)$ con $d=L s$ a elegir. En esa capa colocamos $m$ tubos de duración $n$ por vértice, cada uno réplica por traslación espacio-temporal del de la prueba de cruce. Sus centros en la coordenada $y$ son
$$
 z_{w,l}=
 \big\lfloor c t_k+e\{A(k_1+2k_2)+lD\}s\big\rfloor-ct_k,
                     \qquad l=1,\ldots,m .
$$
Se fija $D>2R+4$ y $A=4mD$. Los tubos están separados dentro de la capa y las capas usan tiempos disjuntos. Los sucesos de cruce son conjuntamente independientes, ya que se determinan restringiendo los relojes a los respectivos tubos. Se dice que falla el primer requisito en $w$ si no hay cruce de los solicitados en ninguno de sus tubos. Su probabilidad es $\le (1-p)^m$.

En el intervalo de duración $d$ que sigue a esos tubos se exige que desde **cada** fila del extremo final de los tubos de $w$ a **cada** fila del inicio de los tubos de ambos sucesores haya conexión de $Z_r\ge-\epsilon s/2$. Es el segundo requisito. Para cualquiera de tales parejas el desplazamiento transversal $b$ cumple $0<e b\le4As$ para $s$ suficientemente grande. Su dirección es $c+b/d$. Elegimos $L$ grande después de $m$, de manera que todas estas direcciones sean interiores y por (Laterales)
$$
       d\,g(c+b/d)\ge d\,g(c)-r b-\epsilon s/4.
$$
La probabilidad de que falle el segundo requisito tiende a cero por (PuenteForma) con tolerancia $\epsilon/(4L)$ y la unión sobre $O_m(s^2)$ parejas. Todas las conexiones sólo usan filas en el intervalo entre sus extremos. En la coordenada $y$ basta radio $(5A+2L+2R)s$ en torno al centro del primer tubo del vértice. Por ello en cada capa se pueden colorear los vértices con $B=B(m,R,L)$ colores fijos de manera que los segundos requisitos de igual color sean independientes, por ejemplo usando $k_2$ módulo $B$ grande. También son independientes entre capas. El conjunto de segundos requisitos es independiente del de primeros por separación de tiempos.

Un vértice es abierto cuando cumple ambos requisitos. Para $q$ de §2 se elige primero $m$ con $(1-p)^m\le q/2$. Una vez fijados $L,B$, para $s$ suficientemente grande el fallo del segundo cuesta $\le(q/2)^B$. En cada elección de fallos del segundo tipo dentro de un conjunto dado se puede exigir sólo el color más numeroso, que contiene al menos la fracción $1/B$. Por independencia y suma sobre los dos tipos de fallo se obtiene (Cerrados).

A $s,n$ fijos de la sucesión suficientemente lejos hay así probabilidad positiva de concatenar indefinidamente los cruces por los conectores. Al tiempo $k(n+d)$ hay premio centrado $Z_r\ge k\epsilon s/2$ partiendo del tiempo cero. Las filas finales posibles hasta esa capa se incluyen en una lista de $O_{s,n}(1+k)$ enteros. Aplicando (LibreForma) a cada una con tolerancia fija $\epsilon s/(4(n+d))$ la probabilidad tiende a cero al crecer $k$. Esto prueba (Cruce).

### 4. Longitud de los cruces casi óptimos

Fijemos $r_0=(r_++r_-)/2$, $K>0$, $0<q_0<1$. Escribimos
$$
 \begin{aligned}
 P_s(n)&=\mathbb P\{\exists\,\pi\text{ en }[0,n]:
       |y(u)|\le 3s\text{ en todo el tramo},\quad Z_{r_0}(\pi)\ge -K s\},
 \\
 N(s)&=\min\{n\in\mathbb N,\ n\ge1:P_s(n)\le q_0\}.
 \end{aligned}
$$
Para $s$ grande esta longitud existe, y
$$
                   N(s)/s\longrightarrow\infty,\qquad N(s)\le\lceil s^3\rceil .
 \tag{LongitudTubo}
$$

Para la primera afirmación, consideremos $1\le n\le C s$ con $C$ fijo arbitrario. Si $n\le a s$, para $a$ suficientemente pequeño quedarse quieto desde cero basta, pues se pierde a lo sumo $v(r_0)n$ y se cumple el confinamiento. En $a s<n\le C s$ dividimos la duración en $m$ partes iguales con $m$ fijo mayor que $4C+2$. Unimos las filas $\lfloor cu\rfloor$ en los cortes. La monotonía de las filas deja toda conexión dentro del tubo. Por (PuenteForma), continuidad de $g$ en $c$ y error acotado en los desplazamientos, se logra la cota en todos los tramos sumados con probabilidad tendiente a uno uniformemente, usando tolerancia $K/(4(C+1))$.

Para la segunda afirmación sea $n=\lceil s^3\rceil$. En el tubo determinista añadimos un Poisson independiente de tasa $\gamma=s^{-2}(2K+4)$ por fila. El segundo momento de la densidad de la ley resultante con respecto a la original es
$$
             \exp\{\gamma^2\operatorname{vol}(\text{tubo})\}\le C_K,
$$
pues el volumen, con medida de cuenta por Lebesgue, es $\le (6s+2)n$. Cuando se logra el cruce original se fija uno medible. A lo largo de él se ganan, quedándose en la fila en cada marca nueva, tantas unidades como una Poisson de media $\gamma n$, condicionalmente en el ambiente viejo. Con probabilidad $1-o(1)$ esa cantidad supera $(K+1)s$. La elección medible se puede hacer enumerando las subsecuencias de saltos posibles de la lista finita. Por Cauchy–Schwarz la probabilidad $P_s(n)(1-o(1))$ queda mayorada por $C_K^{1/2}$ por la raíz de la probabilidad de un cruce con $Z_{r_0}>s$ bajo la ley original. Tiende a cero por (Cruce). Esta modificación usa la libertad de cobrar quedándose en la misma fila. No se presupone acceso simultáneo.

Finalmente hay infinitos $s=2^k$ para los cuales, si $s_j=s/2^j\ge 2^{k_0}$ y $j\in\mathbb Z_{\ge0}$,
$$
                     N(s_j)\ge 2^{-4j}N(s).
 \tag{RecordTubo}
$$
En efecto basta tomar mínimos sucesivos de $N(2^k)/2^{4k}$ desde un $k_0$ tal que las longitudes existan. El cociente tiende a cero. En la [extensión a extremos libres](#capitulo-54) se usarán sólo estas escalas.

<a id="capitulo-54"></a>

## 54 · Extensión de los cruces a dos tiempos elegidos por el camino

[Nota original](forma/extremos.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Conservamos [cruces](#capitulo-53) con $c,K,q_0$ fijos y $s=2^k\to\infty$ por (RecordTubo). Escribimos $n=N(s)$, $s_j=2^{-j}s$. Adaptamos la extensión por mallas anidadas de [JRS, §6](https://arxiv.org/pdf/2611.33433). En OSBD se pueden unir todos los extremos a nivel de filas por accesibilidad con costo exponencialmente pequeño de fallo cuando se deja una duración suficiente. Para evitar un problema de acceso a duración corta, terminaremos la construcción en una malla aún de longitud al menos $s^{9/10}$ y agregaremos un intervalo adicional a cada lado.

### 1. Estimación para tiempos arbitrarios

Para cada $C,R,\epsilon>0$ fijos y $r=r_\pm$ se tiene
$$
 \lim_{s\to\infty}\ \sup_{a,z\in\mathbb R}
 \mathbb P\left\{\begin{array}{l}
   \exists\,[u,v]\subset [a,a+C n],\quad \exists\,\pi\text{ en }[u,v],\\
   |y(w)-z|\le R s\quad(u\le w\le v),\qquad Z_r(\pi)>\epsilon s
 \end{array}\right\}=0 .
 \tag{Subtramo}
$$
La afirmación vale simultáneamente para ambos extremos y por consiguiente para todas las pendientes del intervalo. Como en (Cruce), basta $a=z=0$ con un radio arbitrario. Reemplazamos $C$ por $\max(1,C)$.

Tomemos $h$ con $C n\le 2^h<2 C n$, y las mallas de tiempo de paso
$$
                l_j=2^{h-5j},\qquad J\le j\le j_* ,
$$
donde $J$ es un entero fijo a elegir y $j_*$ el mayor índice con $l_{j_*}\ge s^{9/10}$. Se tiene $j_*\to\infty$ por (LongitudTubo). Para $s$ grande,
$$
 2^{j_*}\le C_1 s^{21/50},\qquad
 s_j\ge C_1^{-1}s^{29/50},\qquad
 l_{j_*}<32s^{9/10}.
$$
Aquí la primera desigualdad usa $n\le\lceil s^3\rceil$. Por (RecordTubo), al tomar $J$ suficientemente grande según $C$,
$$
           l_j<2C\,2^{-5j}n\le 2^{-4j}n\le N(s_j).
 \tag{Antes}
$$

### 2. Conexiones simultáneas en la malla

Sea $\zeta=\min(c,1-c)/20$ y $d_j=\min(s_j,\zeta l_j)$. Para cada intervalo de malla $[t,t+l_j]$ dentro de $[-2^{h+1},3\cdot 2^h]$ y cada centro $b$ múltiplo entero de $d_j$ con $|b|\le(R+2)s$, pedimos lo siguiente para **todas** las filas iniciales y finales con $|y-b|\le 2d_j$. Hay una conexión con
$$
 \min\{Z_{r_-},Z_{r_+}\}\ge -C_2(j+1)s_j,
 \qquad
       |y(w)-b|\le C_2(j+1)s_j\quad(t\le w\le t+l_j).
 \tag{Conexion}
$$
Se pueden fijar $C_2,C_3<\infty$ independientemente de $J$ de modo que el fallo en alguna de estas pruebas tenga probabilidad a lo sumo $C_3 e^{-J}+o_s(1)$.

**Demostración.** El número de intervalos de la malla es $\le 5\cdot 2^{5j}$. El de centros es $\le C_4 2^{5j}$ porque $s/s_j=2^j$ y $s/l_j\le C_4 2^{5j}$ por $n\ge s$ para $s$ grande. Todas las listas de filas por consultar tendrán cardinalidad polinómica en $s$. Sea $M_j=\lceil A(j+1)\rceil$ con $A$ fijo tan grande en función de $q_0$ que
$$
 \sum_{j\ge J} 2^{10j}(1-q_0)^{M_j}\le C_5 e^{-J}.
$$
Fijemos $B$ grande, de modo que $\lambda_j=\lceil B(j+1)s_j\rceil$ cumpla
$$
                 (8M_j+7)s_j+2\le\zeta\lambda_j .
$$
Si $l_j\le 2\lambda_j$, el cociente del desplazamiento en filas por $l_j$ está entre $c-4\zeta$ y $c+4\zeta$. Por el cono de Poisson hay conexión salvo error $\le C'e^{-d l_j}$ por pareja. El premio es no negativo y por monotonía la variación transversal cuesta a lo sumo $O(l_j)$, lo que da (Conexion).

Si $l_j>2\lambda_j$ usamos la parte central $[t+\lambda_j,t+l_j-\lambda_j]$. Su duración es entera positiva y menor que $N(s_j)$. En ella colocamos $M_j$ tubos de radio $3s_j$, con centros transversales
$$
       \lfloor c(t+\lambda_j)+b+8m s_j\rfloor-c(t+\lambda_j),
                   \qquad 1\le m\le M_j.
$$
Las pruebas de cruce de la definición de $P_{s_j}$ son independientes, cada una con probabilidad $>q_0$ por (Antes) y traslación desde el tiempo inicial. Salvo fallo $\le (1-q_0)^{M_j}$ hay una trayectoria contenida en uno de esos tubos, de $Z_{r_0}\ge -Ks_j$. La diferencia transversal de sus extremos es a lo sumo $6s_j$, de modo que también $Z_{r_\pm}\ge -(K+6|r_+-r_-|)s_j$.

En ambos intervalos exteriores de longitud $\lambda_j$ se puede pedir la conexión con todas las filas posibles de los bordes de esos tubos, desde o hasta las filas consultadas. Los desplazamientos transversales en cada conexión son de módulo $\le\zeta\lambda_j$ por elección de $B$. El error por pareja es exponencial en $\lambda_j$, y la pérdida de premio centrado y la variación transversal son $O(\lambda_j)$. Se concatena para obtener (Conexion). Las excepciones de acceso son en total $o_s(1)$, pues $l_j\ge s^{9/10}$ y $\lambda_j\ge C_6 s^{29/50}$, y se trata de una unión polinómica sobre escalas, intervalos, centros y filas. Las otras excepciones se suman por la elección de $M_j$. No se requiere independencia entre pruebas de distintas mallas.

### 3. Llegar desde un tiempo real a un tiempo grueso

Trabajamos simultáneamente para todo punto $(i,u)$ con $0\le u\le C n$ y $y=i-cu$ en $[-Rs,Rs]$. Para ir hacia el futuro escogemos el primer tiempo múltiplo de $l_{j_*}$ que sea $\ge\lceil u\rceil+l_{j_*}$. Nos quedamos en la misma fila hasta $\lceil u\rceil$ y desde allí llegamos en ese tiempo de malla $t'$ a la fila $\lfloor ct'+y\rfloor$. Entre los dos tiempos enteros la duración queda en $[l_{j_*},2l_{j_*}]$ y el desplazamiento transversal es de módulo $\le2$. Para ir al pasado usamos $\lfloor u\rfloor$ y el último múltiplo que sea $\le\lfloor u\rfloor-l_{j_*}$ con la misma elección de fila en ese múltiplo. Es decir, la trayectoria previa se orienta hacia el punto dado y se queda en su fila desde $\lfloor u\rfloor$ hasta $u$. Pedimos todas las conexiones entre los correspondientes tiempos enteros. Hay sólo un número polinómico de cuádruplas enteras, con fallo total $o_s(1)$ por accesibilidad. Los tramos incluidos sin condición sobre las marcas tienen premio no negativo. La pérdida de $Z_{r_\pm}$ y la variación transversal son $O(l_{j_*})=o(s)$.

Alcanzada la malla $j_*$ avanzamos, o retrocedemos para la otra extensión, hasta el múltiplo más próximo en ese sentido de la malla $j_*-1$, admitiendo no hacer nada si ya es múltiplo. Repetimos hasta la malla $J$. Se usan a lo sumo $31$ intervalos de cada nivel $j>J$. En todos los puntos de malla se toma la fila $\lfloor ct'+y\rfloor$ con el **mismo** $y$ original de esa extensión. En cada nivel se escoge como $b$ un múltiplo de $d_j$ más cercano a $y$. Como $d_j$ tiende a infinito uniformemente, los dos extremos quedan en la zona del ensayo (Conexion). Los tiempos usados caben en $[-2^{h+1},3\cdot2^h]$ para $J$ grande. Por (Conexion), la pérdida de cada extensión en cualquiera de los dos apoyos cuesta a lo sumo
$$
          C_7 s\sum_{j>J}(j+1)2^{-j}+o(s).
$$
La desviación transversal respecto de $y$ tiene la misma cota aumentando $C_7$. Esta construcción no exige decidir primero los tiempos ni las filas de los extremos.

Para $J$ suficientemente grande el costo de cada lado es $\le\epsilon s/4$ y su desviación es $\le s$. Así la trayectoria del evento de (Subtramo) se extendería entre dos tiempos de la malla $J$, dentro del radio $(R+1)s$ y con $Z_r>\epsilon s/2$. Hay sólo $O(2^{10J})$ parejas de tiempos posibles. A $J$ fijo, la probabilidad de estos cruces tiende a cero por (Cruce) uniforme en las duraciones. Se agrega el costo de excepción $C_3 e^{-J}+o_s(1)$ y se hace crecer $J$. Esto prueba (Subtramo).

Para la medibilidad en (Subtramo), en el recinto acotado se ordenan las marcas en todas las filas que pueden intervenir. Fijados un subconjunto de marcas que basta cobrar, las que dentro de él sirven de salto y las filas inicial y final, los tiempos de inicio y fin deben satisfacer una lista finita de desigualdades afines estrictas o débiles. Las marcas adicionales sólo aumentan el premio. El tubo se verifica en los extremos y a ambos lados de cada salto, por linealidad entre ellos. La factibilidad se decide eliminando las dos variables por comparación de cotas inferiores y superiores. Esta observación también permite usar la prueba en la desigualdad de ocurrencia disjunta.

<a id="capitulo-55"></a>

## 55 · Diferenciabilidad de la forma de semilla en toda dirección interior

[Nota original](forma/diferenciabilidad.md) · [Índice](#índice-de-la-demostración)

**Teorema sin (CU).** En el modelo OSBD de relojes independientes de Poisson de tasa uno sobre la recta, para toda dirección $0<c<1$ hay una única pendiente $r(c)$ que realiza la dualidad y se tiene
$$
 \boxed{\quad g\in C^1((0,1)),\qquad
       g'(c)=-r(c),\qquad
       \arg\min_r(v(r)-cr)=\{r(c)\}.\quad}
 \tag{FormaUno}
$$
El argumento para la existencia de la derivada es puntual en $c$. La continuidad da el desarrollo de primer orden local uniforme. La derivada puede tener, hasta donde muestra este teorema, intervalos de constancia.

Se sigue la estructura de etapas de [Janjigian, Rassoul-Agha y Seppäläinen, §7](https://arxiv.org/pdf/2611.33433). Las estimaciones requeridas aquí se demostraron para OSBD en [cruces](#capitulo-53) y [extremos](#capitulo-54). No se usa la cota (Anillo) ni se supone que existan equilibrios para cada pendiente.

### 1. Ocurrencias disjuntas verificables por puntos de Poisson

En una región determinista con volumen finito, para sucesos crecientes $A_1,\ldots,A_d$ de las marcas de Poisson, consideramos la existencia de $d$ sublistas disjuntas de la lista observada que satisfacen los respectivos sucesos. Para las pruebas de caminos utilizadas abajo se cumple
$$
 \mathbb P\{A_1,\ldots,A_d\text{ con sublistas disjuntas}\}
                    \le\prod_{i=1}^d\mathbb P(A_i).
 \tag{Disjuntos}
$$
Las búsquedas con tiempos libres son medibles por [extremos §3](#capitulo-54), y basta enumerar sublistas de una familia finita de marcas. Una trayectoria da un certificado con las marcas cobradas, pues los saltos sólo requieren sus marcas de llegada. Las comprobaciones son crecientes por la posibilidad de permanecer en cada llegada adicional.

Para precisar el paso de la desigualdad de van den Berg y Kesten de Bernoulli a la versión necesaria (véase también [D, (BK)](../../notas/D/OSBD_obstruccion_CPo.md)), se parte de una lista de Poisson de intensidad $m$ veces la original, $m$ entero, y se retiene cada punto con probabilidad $1/m$ independientemente. Dada la lista se aplica la desigualdad finita a los bits de retención. Para $d$ sucesos se itera, pues la ocurrencia disjunta de sucesos crecientes es creciente, y una unión de sublistas disjuntas la certifica. Las sublistas de puntos retenidos que aquí se emplean son certificados positivos. La ley no condicionada de los retenidos es siempre la original. Para cada $i$ la probabilidad condicional $p_i$ de $A_i$ converge en segunda media a su probabilidad ordinaria. En efecto para su segundo momento se usan dos retenciones condicionalmente independientes. Las listas que sólo quedan en una de las dos son Poisson independientes de intensidad $1-1/m$ en unidades de la original. La parte común es Poisson de intensidad $1/m$. Por acoplamiento completando con dos copias independientes de esa parte, el error frente a dos listas originales independientes es a lo sumo tres veces el volumen dividido por $m$. Así converge el segundo momento al cuadrado de la media. Se pasa al límite en la media del producto de los $p_i$, acotados por uno. Esto da (Disjuntos) incluso para sucesos idénticos en una misma región, sin redondear los tiempos aleatorios.

### 2. Las pruebas raras en cada caja

Supongamos $r_-<r_+$ para algún $c\in(0,1)$ y escribamos
$$
 \sigma=(r_+-r_-)/2>0,\qquad r_0=(r_-+r_+)/2,\qquad h=\sigma s/4 .
$$
La letra $\sigma$ es local a la prueba. Elegimos $K=\sigma$ en la definición de $N(s)$ y un número $q_0>0$ pequeño que se fijará por el conteo de §4. Tomamos $s=2^k$ grande de (RecordTubo), $n=N(s)$. Para enteros $m,b$ consideramos la celda de inicio
$$
                 mn\le u<(m+1)n,\qquad b s\le y(u)<(b+1)s.
$$
Asociamos la caja de tiempo $[mn,(m+3)n]$ y radio transversal $3s$ alrededor de
$$
           z_{m,b}=\lfloor c(m+1)n+b s\rfloor-c(m+1)n .
$$
El centro se elige con relación al comienzo del intervalo temporal del medio. En esa caja definimos el suceso $A_{m,b}$ como la unión de los dos siguientes.

1. Algún camino contenido en la caja durante todo el intervalo $[(m+1)n,(m+2)n]$ tiene en ese intervalo $Z_{r_0}\ge -4h$.
2. En algún subintervalo de la caja hay un camino contenido en ella con $Z_{r_-}>h$ o $Z_{r_+}>h$.

La primera prueba tiene probabilidad a lo sumo $q_0$ por traslación exacta y la definición de $N(s)$. La segunda cuesta $o_s(1)$ por (Subtramo) con $C=R=3$ y $\epsilon=\sigma/4$. Por tanto para $s$ suficientemente grande,
$$
                          \sup_{m,b}\mathbb P(A_{m,b})\le 2q_0 .
 \tag{CajaRara}
$$

### 3. Etapas y cobro de cada exceso

Sea un camino desde $(0,0)$ hasta tiempo $T$ arbitrario, leído hacia adelante. Desde el punto actual de tiempo $a$ terminamos una etapa cuando han transcurrido $2n$ o por primera vez $|y(u)-y(a)|\ge s$, lo que suceda primero. Si ya no alcanza el tiempo se considera un resto, de longitud posiblemente nula. La definición usa los valores por derecha. Hay un número finito de marcas en el camino casi seguramente, pues el avance más rápido desde cero tiene tiempos sucesivos de llegada con diferencias exponenciales independientes. Entre saltos hay deriva transversal constante $-c$ y los saltos son de tamaño uno. Los extremos izquierdos en el sentido temporal no se cobran de nuevo. Se obtiene una lista de $M$ etapas completas y un resto. Se tiene $M\ge T/(2n)-1$.

Cada etapa y el resto caben en la caja de su celda inicial. El desplazamiento transversal de la etapa es a lo sumo $s+1$ en módulo, incluyendo el posible exceso en el salto final, y la distancia inicial al centro es $\le s+1$. Una etapa completa con $Z_{r_0}>-2h$ certifica el suceso de su caja usando sólo sus propias marcas cobradas. En efecto, para una salida transversal
$$
          \max(Z_{r_+},Z_{r_-})=Z_{r_0}+\sigma|y(u)-y(a)|>h .
$$
Para una salida por duración, el camino contiene todo el intervalo del medio. Si no certifica la primera prueba, su premio centrado allí es $<-4h$. Alguna de las otras dos piezas debe tener $Z_{r_0}>h$, lo que certifica la segunda, por ser $Z_{r_0}$ la media de los dos apoyos. El empate entre formas de salida se puede resolver por cualquiera.

Una etapa puede dar un exceso mayor. Para cada etapa o resto reiniciamos el recuento de $Z_{r_0}$ cada vez que el incremento desde el último reinicio supera $h$. El proceso decrece entre marcas a velocidad $v(r_0)>0$ y cada salto es $\le 1+|r_0|$. Para $s$ grande cada fragmento cerrado así da un premio centrado $\le 2h$ y un certificado propio de la segunda prueba. Si hay $d$ fragmentos de este tipo, la suma total en la etapa o resto es a lo sumo $2hd+h$. Si $d=0$ en una etapa completa con $Z_{r_0}>-2h$, usamos su certificado anterior y ponemos $D=1$. En los demás casos ponemos $D=d$. Resulta
$$
 \begin{aligned}
       Z_{r_0}(\text{etapa})&\le -2h+5hD,\\
       Z_{r_0}(\text{resto})&\le h+5hD .
 \end{aligned}
$$
Cada $D$ certifica esa cantidad de ocurrencias de $A_{m,b}$. Los certificados de toda la lista son disjuntos por la partición en intervalos abiertos por la izquierda y cerrados por la derecha. Esto sigue valiendo para visitas repetidas a la misma celda.

### 4. Conteo y contradicción

La celda de inicio es fija. Entre dos consecutivas el índice de tiempo crece en $0,1$ o $2$ y el transversal cambia en a lo sumo dos. Hay a lo sumo $15^M$ itinerarios incluyendo el resto. Si $Z_{r_0}$ total es $>-Mh$, la suma de los certificados es $>(M-1)/5$. Para $M\ge 2$ podemos conservar exactamente $k=\lfloor M/10\rfloor$ certificados, repartidos en $M+1$ posiciones de a lo sumo $2^{M+k}$ formas. Dada una lista de celdas y esta distribución, la probabilidad de las ocurrencias disjuntas es a lo sumo $(2q_0)^k$ por (CajaRara) y (Disjuntos), aplicados a la unión finita de las cajas correspondientes. El costo sumado sobre $M\ge T/(2n)-1$ para $T$ grande tiende a cero al crecer $T$ con $s,n$ fijos si se toma de entrada
$$
                  30 (4q_0)^{1/10}<1 .
$$
En particular, con probabilidad tendiente a uno todos los caminos desde cero hasta tiempo $T$ tienen $Z_{r_0}\le -hT/(4n)$ para $T\ge4n$.

Desde la semilla en cero al destino $\lfloor cT\rfloor$, (PuenteForma) con una tolerancia fija menor que $h/(8n)$ y continuidad de $g$ dan un camino que contradice esa conclusión con probabilidad tendiente a uno. Luego $r_-=r_+$. Por (Laterales) existe $g'$ en todo $(0,1)$ y $g'(c)=-r(c)$. Si $c_j\to c$ interior, los minimizadores están en un compacto y cualquiera de sus límites minimiza en $c$. La unicidad da continuidad. Integrar la derivada da el resto local uniforme $o(|\Delta c|)$. Esto demuestra (FormaUno).

El paso a una cota bilateral para las diferencias de $r(c)$ sigue pendiente. Las constantes de (Subtramo) se eligen a una tolerancia fija por vez y no proporcionan esa cota.

<a id="capitulo-56"></a>

## 56 · Una corriente que domina un proceso de Poisson en orden convexo

[Nota original](forma/poisson.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** La prueba pasa por un sistema finito en el espacio con entrada de Poisson. Lo construimos en tiempo bilateral, como en la representación [A, §5](../../notas/A/OSBD_integrabilidad_bulk.md). Usaremos el intercambio de marcas de [predicción del bit, §§8 y 12](../prediccion_bit.md) con la parametrización por capas de [contactos, §3](manuscrito_equilibrio.md#capitulo-3). Aquí se da la cuenta completa con el borde de entrada. No usamos momentos de orden mayor que uno en el equilibrio de la recta.

### 1. Entrada y salida de un número finito de colas

Fijemos $j>1$. En la fila cero sea $h_0$ un proceso de Poisson bilateral de saltos unitarios e intensidad $j$, anclado en cero. En las filas $k\ge1$ usamos relojes independientes de tasa uno, independientes también de la entrada. Definimos
$$
 h_k(t)=\sup_{s\in N_k,\ s\le t}\{h_{k-1}(s)+1+N_k(s,t]\},\qquad
 \eta_k=h_{k-1}-h_k,\qquad f_k=1+\eta_k^+.
 \tag{Tandem}
$$
Trabajamos a tiempo determinista ordinario. Para cada $k$ la diferencia $h_k(t)-h_0(t)$ es finita, estacionaria en tiempo y de colas exponenciales, con constantes que pueden depender de $k$. En efecto, para el lado inferior se sigue hacia atrás la última marca de cada una de las $k$ filas. Se obtiene $h_k(t)\ge h_0(t-\Gamma_k)+k$, con $\Gamma_k$ suma de $k$ exponenciales de tasa uno independiente de $h_0$. Para el lado superior se procede por inducción. A $t$ fijo se agrupan los $s$ según $t-s\in[l,l+1)$, $l\ge0$ entero. Cada candidato centrado por $h_0(t)$ queda por debajo de
$$
 h_{k-1}(t-l)-h_0(t-l)+1+N_k(t-l-1,t]-(h_0(t)-h_0(t-l)).
$$
En efecto, las alturas son no decrecientes por la fórmula. Los dos conteos son Poisson independientes de medias $l+1,jl$. Usando una fracción de $(j-1)l$ para el primer término, Chernoff y la hipótesis inductiva, la probabilidad de exceder $z\ge0$ es $\le C_k e^{-b_k(l+z)}$. Se suma y se obtiene además que el máximo se alcanza en tiempo finito. La construcción por traslación en tiempo da la estacionariedad de las diferencias. Puede hacerse primero en tiempos enteros y continuarse entre ellos por la recursión en las marcas, que equivale al mismo supremo.

En una marca interior $h_k$ pasa a $1+\max(h_{k-1},h_k)$, con incremento $f_k$ evaluado justo antes. Todas las diferencias en un corte dependen sólo de los relojes anteriores al corte. Por estacionariedad de la diferencia con la entrada y por compensación,
$$
 \mathbb E[h_k(t)-h_k(0)]=jt,\qquad \mathbb E f_k=j\qquad(k\ge1).
 \tag{Tasa}
$$

### 2. El intercambio con destino posterior a la izquierda

Tomamos enteros $0\le p\le q$ y tiempos $t>0$ y cero. Sean
$$
 F=h_p(t),\qquad G=h_q(0),\qquad Q(t)=F-G .
$$
Para toda función convexa y Lipschitz $\Phi$ en los enteros, con diferencia hacia adelante $\phi(x)=\Phi(x+1)-\Phi(x)$,
$$
 \mathbb E[\Phi(Q(t)+f_p(t))-\Phi(Q(t))]
                 \ \ge\ j\,\mathbb E\phi(Q(t))\qquad (p\ge1).
 \tag{Generador}
$$
Si $p=0$, la tasa terminal es $j$ y el tamaño del salto es uno, dando igualdad para el generador correspondiente. Las marcas terminales son de prueba y el tiempo de lectura es determinista.

**El potencial.** Anclamos antes de todas las marcas que se comparan. Al trasladar el ancla desde cero se desplazan por una misma constante las dos alturas, lo que deja el potencial invariante. Una inserción en la entrada agrega uno a su altura desde entonces. Escribimos $h=(F,G)$ y $h^i$ para el par de resultados con una inserción en la fila $i$ a tiempo $u\le t$, $A=h^i-h$. Las respuestas son enteras no negativas, acotadas por $f_i(u-)$ en el interior y por uno en la entrada. Para $u>0$, $A_G=0$. Usamos
$$
 \begin{aligned}
 \mathcal P(h,A)&=\sum_{w=1}^{A_F}
             \phi\big(F+(A_F-w)^+-G-(A_G-w)^+\big),
 \\
 K(u)&=\mathbb E\sum_{i=0}^q \lambda_i\mathcal P(h,h^i-h),\qquad
 \lambda_0=j,\quad\lambda_i=1\ (i>0).
 \end{aligned}
$$
Los sumandos se leen en orden decreciente de $w$. En cada paso que suma uno a $F$ se evalúa la diferencia $\phi$ en las alturas antes del paso. Con $A_G=0$ la suma telescopa. Por eso $K(t)$ es el primer miembro de (Generador). Al atravesar el tiempo cero en sentido creciente sólo se elimina la respuesta en $G$ conservando la de $F$, por lo que $K(0+)\ge K(0-)$. Para pasar en esperanza se puede usar $\sup_{|u|\le1} f_i(u-)\le1+(h_{i-1}(1)-h_i(-1))^+$ en el interior y la cota uno en la entrada.

**Arista vecina.** En una losa de tiempo finito sin atravesar los destinos movemos la inserción en tiempo creciente. Sólo puede variar su efecto al cruzar una marca real de fila vecina. Para la arista $i,i+1=l$ integramos esa marca real por Mecke. En la configuración sin ella ponemos, con superíndices en orden de aplicación,
$$
 H=h^{li}=h^i\vee h^l,\qquad U=H-h^i,\qquad X=H-h^l,\qquad d=h^{il}-H .
$$
Los máximos son por coordenadas. En el orden $l,i$ no se cobra en un camino la pareja. El orden $i,l$ tiene la opción adicional de transmitir la nueva altura de $i$ a $l$ ganando uno. Esto incluye $i=0$, donde la nueva altura de $i$ es su anterior más uno. Por tanto $d\ge0$. La variación media de $K$ es la integral en tiempo de la suma por aristas de $\lambda_i\lambda_l$ veces la media de
$$
 \mathcal P(H-U,U+d)-\mathcal P(H-U,U)
       -\mathcal P(H-X,X+d)+\mathcal P(H-X,X).
 \tag{Arista}
$$
El primer par proviene de la marca real en $i$, el segundo de la marca real en $l$. Los pesos de las dos operaciones coinciden también en la primera arista. Las sumas son finitas y las esperanzas absolutas integrables por la cota de $\phi$ y (Tasa), pues dos inserciones cuestan a lo sumo la suma de los dos incrementos originales. Para la entrada se usa siempre el ancla anterior a la losa.

Cuando $u>0$ sólo importa $F$ y la suma telescópica hace nula (Arista). Cuando $u<0$, sean $b_i',b_l'$ las alturas producidas por las respectivas inserciones simples en sus filas. Si $P_i^a$ es el premio en el futuro desde $i$ hasta el destino $a$ ($F$ o $G$), sin altura inicial y con $-\infty$ si no hay acceso, escribimos
$$
 L_a=b_i'+P_i^a,\qquad R_a=1+b_i'+P_l^a,\qquad
 X_a=(L_a-h_a^l)^+,\qquad d_a=(R_a-H_a)^+ .
$$
En la fila cero el premio de permanencia cuenta sus marcas de tasa $j$. Así $d_a\le(1+b_i'-b_l')^+$ y hay igualdad si $U_a>0$. En particular, al parametrizar $U+d$ por capas se acumula primero $U$ y luego $d$. Más precisamente, para pesos $w$ superiores a $(1+b_i'-b_l')^+$ sólo se recorren los niveles de $U$ y a continuación se recorren los de $d$. Esto vale también con la evaluación antes de cada paso. (Arista) queda igual a
$$
        \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
$$
Necesitaremos
$$
                    d_F>d_G\quad\Longrightarrow\quad X_G=0 .
 \tag{Orden}
$$
En efecto, si $d_F>0$ y $X_G>0$, existen las conexiones de $l$ a $F$ y de $i$ a $G$. En el corte de tiempo cero la primera trayectoria está a la izquierda de $G$ o en $G$, ya que $p\le q$. Los caminos se han encontrado y se pueden intercambiar las colas. Por ello $R_F-L_F\le R_G-L_G$ y $d_F\le(R_F-L_F)^+\le(R_G-L_G)^+=d_G$, usando $X_G>0$ en la igualdad final.

Comparamos los dos recorridos a la altura $H_F+z$ inmediatamente anterior a cada incremento de $F$, con $-X_F\le z<d_F$ entero. Las alturas de $G$ menos $H_G$ son, respectivamente,
$$
 C(z)=\begin{cases}\max(-X_G,z),&z<0,\\
                 (d_G-d_F+z)^+,&z\ge0,\end{cases}
 \qquad A(z)=\max(-X_G,d_G-d_F+z).
$$
Si $d_G\ge d_F$ entonces $C\le A$, y si $d_G<d_F$ hay igualdad por (Orden). Como $\phi$ es no decreciente, la diferencia de las dos sumas es no negativa. Por tanto $K$ es no decreciente.

**El pasado.** Al enviar $u$ a $-\infty$, la respuesta de ambos destinos a la inserción de la fila cero es finalmente uno casi seguramente. Basta tomar para cada uno una trayectoria que realiza (Tandem) y que ha salido de la entrada después de $u$. La cota superior por uno es determinista. Las demás filas tienen contribución que tiende a cero. En efecto, con $\phi=1$ (Arista) es nula a todo tiempo y en cero no hay cambio. La masa media total es $j$ por (Tasa), y la entrada sola alcanza ese límite. Se vuelve a $\phi$ general por acotación y se obtiene $K(-\infty)=j\,\mathbb E\phi(Q(t))$. Esto prueba (Generador).

### 3. Comparación convexa

Si $\Pi_j$ es un proceso de Poisson de tasa $j$ independiente del sistema, resulta para $0\le s\le t$
$$
 \boxed{\quad Q(t)\ \ge_{\rm cx}\ Q(s)+\Pi_j(t-s).\quad}
 \tag{OrdenPoisson}
$$
El orden se entiende como la desigualdad de las esperanzas para toda función convexa Lipschitz, con igualdad de las medias. A $t$ fijo tomamos en tiempo $u$ el test $\Phi_u(x)=\mathbb E\Phi(x+\Pi_j(t-u))$. Sigue siendo convexo, con la misma cota de Lipschitz, y $\partial_u\Phi_u=-j\Delta\Phi_u$ para la diferencia hacia adelante. Por compensación, la variación de $\mathbb E\Phi_u(Q(u))$ de $s$ a $t$ es la integral de la diferencia de (Generador) para $\Phi_u$. Los términos son integrables por (Tasa) y la cota de Lipschitz. La media se conserva por (Tasa). No se afirma aquí dominación de procesos como vectores.

<a id="capitulo-57"></a>

## 57 · Del tándem al equilibrio de la recta

[Nota original](forma/limite_colas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Usamos [diferenciabilidad](#capitulo-55) y [entrada de Poisson](#capitulo-56). El parámetro de la recta es $r$ y se mide $\eta_i=h_{i-1}-h_i$. Todos los cortes son de tiempo ordinario.

### 1. Pendientes interiores realizadas

En (FormaUno) se obtuvo que para cada $c\in(0,1)$ hay un único apoyo $r(c)=-g'(c)$ que minimiza $v(r)-cr$. La aplicación $r(c)$ es continua y no decreciente. Además
$$
 \lim_{r\to-\infty}v(r)=1,\qquad v(r)>1\quad(r\in\mathbb R).
$$
La segunda afirmación se muestra en [A, §2.1](../../notas/A/OSBD_integrabilidad_bulk.md) eligiendo entre la fila del destino y el uso de la fila anterior hasta la primera marca posterior a la mitad del intervalo. Para la primera, con $r<0$, en una lectura hacia atrás de duración $t$ y con a lo sumo $Dt$ marcas cobrables, una opción ganadora hace a lo sumo $Dt/|r|$ avances. Para todo $\epsilon>0$ y $l=\lceil(1+\epsilon)t\rceil$, la probabilidad de cobrar $l$ marcas con las primeras $l$ decisiones de ese tipo es a lo sumo
$$
 \mathbb P\{\mathrm{Pois}(t)\ge l\}
        \sum_{d\le Dt/|r|}\binom ld .
$$
Para una palabra dada se usa la exploración en tiempo decreciente por esperas exponenciales independientes. El primer factor tiene exponente estrictamente negativo en $t$ y el segundo tiene tasa superior tendiente a cero cuando $r\to-\infty$, por $\binom ld\le(el/d)^d$ para $d>0$. Tomamos $D$ grande fijo para que la excepción de más de $Dt$ cobros sea exponencialmente pequeña por (Cam) de [A]. La ley de grandes números del máximo afín y el límite $\epsilon\downarrow0$ dan la afirmación.

Por convexidad toda subpendiente de $v$ a argumento finito es estrictamente positiva. Sea $r_*=\lim_{c\uparrow1}r(c)$, posiblemente infinito. Cuando $c\downarrow0$, $r(c)\to-\infty$, pues un límite finito minimizaría $v$. Para $r<r_*$ todas las subpendientes de $v$ son menores que uno por monotonía y la definición de $r_*$. Así $v$ es estrictamente convexa en $(-\infty,r_*)$, ya que una cuerda de igualdad daría dos apoyos a una misma dirección interior. Si $r_*$ es finito, $v$ es afín de derivada uno a su derecha. Por ahora conservamos la posibilidad de que $\partial v(r)$ sea un intervalo a un $r$ dado.

Para cada $r=r(c)$, [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) da una única ley de equilibrio $\mu_r$ con densidad determinista $r$, y $\mathbb E_{\mu_r} f_0=v(r)=j$. Recordamos los argumentos necesarios para la identificación. Para cualquier equilibrio invariante por traslaciones de primer momento finito, media $m$ y flujo $j'$, el máximo sobre la entrada media da $j'\ge v(m)$. Se tiene entonces
$$
 \mathbb E\,\mathcal C_c(\eta_0)=j'-cm\ge g(c),\qquad
 \mathcal C_c(x)=1+(1-c)x^++cx^- .
 \tag{Costo}
$$
En igualdad, también cada componente de densidad espacial determinista minimiza. En efecto la densidad de Birkhoff es invariante por la dinámica en cada tiempo fijo por conservación y por $J_{\pm n}(t)/n\to0$ casi seguramente, que se deduce de integrabilidad por suma de colas. Por tanto se puede desintegrar la invariancia primero a tiempos racionales para una familia numerable de cilindros y luego por continuidad. Así la densidad es $r$ casi seguramente por unicidad del apoyo. En cualquier ley con densidad determinista $m$ se tiene $j'=v(m)$ por la ley de grandes números desde la entrada de media espacial $m$ de [A, §2.1] y la integrabilidad uniforme de las medias temporales de las corrientes estacionarias integrables.

Para la unicidad, un acoplamiento estacionario por relojes comunes se obtiene por promedios temporales desde el producto, con marginales fijas y dependencia en cono finito. La transferencia $f(x)=1+x^+$ y lo retenido $x-f(x)$ son no decrecientes, luego la variación absoluta media de la discrepancia sólo puede bajar por cancelación en cada llegada. Por estacionariedad y compensación no hay cancelaciones. Dos discrepancias opuestas a distancia finita en un cilindro de valores fijados podrían hacerse cancelar. Se congela la fila anterior a la que alimenta la primera discrepancia y se hacen sonar repetidamente los relojes inmediatamente anteriores a cada sitio sucesivo hasta que en ambas copias la discrepancia transportada se pueda enviar entera. Se la envía y se mantiene congelado el destino final. El número suficiente de marcas se fija en el cilindro y la ausencia de cancelación hasta cada paso asegura que la discrepancia llegue con el mismo signo y al menos la misma magnitud. Esto contradice la ausencia de cancelaciones, pues la lista finita tiene probabilidad positiva. Por lo tanto hay orden global casi seguro y la densidad determinista determina la orientación. A igual densidad la media espacial del módulo de la discrepancia es cero casi seguramente, dando igualdad. La construcción siguiente también da la existencia.

### 2. Aproximación por una entrada simple

En (Tandem) de tasa $j=v(r)$ resulta
$$
                  \lim_{n\to\infty}\mathbb E h_n(0)/n=-r .
 \tag{Entrada}
$$
Para el minorante tomamos $t=n/c$. A tiempo $-t$ la primera fila tiene altura al menos $h_0(-t-E)+1$, con $E$ la edad del reloj de la fila uno, exponencial de media uno independiente de la entrada. Seguimos con el premio de la semilla de la fila uno a $n$ en $t$. Por (PuenteForma) de [cruces](#capitulo-53) y la ley de grandes números de la entrada, el cociente queda por encima de $(-j+g(c))/c-\epsilon=-r-\epsilon$ con probabilidad tendiente a uno, para cada $\epsilon>0$. La parte negativa es uniformemente integrable por el minorante con $\Gamma_n$ de (Tandem) y el segundo momento de la entrada en esa duración independiente.

Para el mayorante, toda opción de (Tandem) nace a tiempo $-u$ en la fila cero con altura $h_0(-u)$, al pasar a la fila uno. Si $m-1\le u<m$, $m\ge1$ entero, su premio posterior incluida esa primera marca está acotado por el de una trayectoria de duración $m$ desde la fila cero a $n$, prolongando hacia el pasado por permanencia en cero. Se usa allí un reloj auxiliar independiente de tasa uno. En consecuencia, para todo $z$,
$$
 h_n(0)\le \sup_{m\ge1}\{h_0(1-m)+W_m^{(n)}(z)-zn\},
$$
donde $W_m^{(n)}(z)$ es el máximo con premio $z$ por avance, desde origen libre al destino $n$. Se pueden completar con relojes independientes las filas negativas. La cota se puede usar con distinto $z$ en cada sumando. Para $m\ge Dn$ tomamos $z<r$ fijo, con $v(z)<j$ por §1, y para $m<Dn$ tomamos $z=r$. Los términos lejanos, después de sumar $rn$, tienen máximo positivo de esperanza $o(1)$ si $D$ es suficientemente grande. En efecto (LibreForma) y Chernoff dejan una penalización de al menos $(j-v(z))m/2$ antes del término $(r-z)n$ salvo probabilidad $Ce^{-bm}$. El segundo momento de la parte positiva se acota por $C(m+n)^2$ por (Cam). Para $m<Dn$ las mismas desigualdades dan máximo positivo después de sumar $rn$ de esperanza $o(n)$. Más precisamente, para $m\ge\delta n$ se fija una tolerancia arbitraria $\epsilon m$ en cada una de esas desigualdades y se suman las colas como antes. Para $m<\delta n$ se acota la parte positiva por $(1+|r|)$ veces la máxima cantidad de marcas cobrables en duración $\lceil\delta n\rceil$ al mismo destino, de media $O(\delta n+1)$. Esto prueba (Entrada).

Sea $\nu_n$ la ley del perfil visto desde una fila uniforme en $1,\ldots,n$ a tiempo cero, completando los gradientes en las filas no positivas originales por ceros. Por (Tasa) y (Entrada) se tiene
$$
 \int \mathcal C_c(\eta_0)\,d\nu_n
       =j+c\,\mathbb E h_n(0)/n\ \longrightarrow\ g(c).
$$
Por $0<c<1$ hay ajuste coordenada a coordenada y en el producto, ya que para un desplazamiento fijo se puede ampliar el sumatorio por un número fijo de filas y usar (Entrada) a la nueva longitud. Todo límite es invariante por traslaciones y por la evolución de la recta. En efecto, las ventanas observadas a tiempo positivo fijo no ven la entrada si el cono de dependencia queda dentro de las filas positivas lejos del borde. Se puede truncar el cono con un error uniformemente pequeño por la cola de Poisson y luego usar la estacionariedad temporal del tándem. Fatou y (Costo) dan la igualdad de costos para ese límite, lo que prueba
$$
                            \nu_n\longrightarrow\mu_r .
 \tag{PromedioColas}
$$
Se tiene además convergencia de primeros momentos por convergencia de los de $\mathcal C_c$ y truncación. El mismo argumento de conos da la convergencia conjunta local de alturas relativas en cualquier lista finita de puntos de espacio y tiempo, ancladas en la primera época observada.

### 3. Consecuencias para las fluctuaciones

Para $m\ge0$ entero, $Q(t)=h_0(t)-h_m(0)$ en la ley ordinaria de la recta, y $\Pi_j$ independiente,
$$
 \boxed{\qquad Q(t)\ \ge_{\rm cx}\ Q(s)+\Pi_j(t-s),\qquad 0\le s\le t .\qquad}
 \tag{ConvexoColas}
$$
En efecto promediamos (OrdenPoisson) sobre $p=1,\ldots,n$ y $q=p+m$. Para pasar con funciones Lipschitz usamos (PromedioColas). Las corrientes de los sitios uniformes son no negativas con medias $jt$ que convergen a la media límite, y las diferencias iniciales son sumas de un número fijo de gradientes con primeros momentos convergentes. Esto último vale para cada desplazamiento fijo pues el promedio de las esperanzas de los costos en una ventana de $n$ índices trasladada por un entero fijo tiene el mismo límite por (Entrada). Todo ello da integrabilidad uniforme. Por ejemplo,
$$
 \begin{split}
 \operatorname{Var}(h_0(t)-h_m(0))&\ge \operatorname{Var} S_m+jt,\\
 \mathbb E|J_0(t)-jt|&\ge\mathbb E|\Pi_j(t)-jt|
             \sim\sqrt{2jt/\pi}.
 \end{split}
 \tag{RuidoTemporal}
$$
La primera vale con varianzas extendidas por aproximación creciente del cuadrado centrado por sus prolongaciones tangentes. La segunda usa $m=0$ y el límite normal con integrabilidad uniforme por segundo momento. El orden convexo vale para cada pendiente realizada como $r(c)$, sin constantes, y el equivalente de Poisson es uniforme cuando $j$ queda en un compacto de $(1,\infty)$.

**Por qué pasar por el tándem.** En la recta, a una inserción remota le corresponde una suma de respuestas sobre todos los sitios. Su media constante no da integrabilidad uniforme para multiplicar por un test de los gradientes presentes. Los argumentos de [predicción del bit, §9](../prediccion_bit.md) controlan esa suma mediante momentos de candidatos bajo hipótesis geométricas. Para (Generador) la entrada simple recibe en el pasado toda la masa media y permite el paso al límite sin esas hipótesis.

<a id="capitulo-58"></a>

## 58 · Conectores en el interior de una hipotética cara plana

[Nota original](forma/conectores.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Fijemos $r$ y supongamos
$$
                 \partial v(r)=[a,b],\qquad 0<a<b\le1 .
 \tag{Cara}
$$
Entonces $g(c)=v(r)-rc$ para $a<c<b$. Vamos a mostrar que las fluctuaciones de la semilla en el interior serían menores que la raíz del tiempo. El primer paso es controlar los excesos de cualquier camino que siga de cerca una recta. La idea es traducir muchos tubos disjuntos y reunir todos sus destinos a costo pequeño. A diferencia de [cruces](#capitulo-53), aquí el costo de unir se mide en una escala definida por el propio error de la semilla, y una cota unilateral de martingala en un destino fijo basta para comparar con la repetición de los tubos.

Para una trayectoria $\pi$ en una losa de duración $L$ escribimos
$$
 Z(\pi)=W(\pi)+r\Delta i-v(r)L,\qquad j=v(r).
$$
Conservamos las convenciones de [cruces §1](#capitulo-53) sobre alturas, filas y acceso. La cantidad $H^+$ vale cero sin acceso y se usa sólo para momentos. En las búsquedas de caminos un máximo vacío vale $-\infty$. Todas las probabilidades de esta nota se toman sobre los relojes ordinarios.

### 1. Cota de un solo destino

Para el máximo afín $W_L(r)$ con destino fijo y origen libre vale
$$
 \mathbb E\exp\{\lambda(W_L(r)-jL)\}
          \le\exp\{L(e^{\lambda j}-1-\lambda j)\},\qquad\lambda\ge0 .
 \tag{UnDestino}
$$
Incluimos la demostración de [B, §2](../../notas/B/OSBD_presion_cubica.md) y [E, §4.1](../../notas/E/OSBD_limite_singular.md) en lo que se usa. Tenemos la ley de equilibrio $\mu_r$ de [límite de colas §1](#capitulo-57) por cualquier dirección interior de (Cara). Para una lista $A$ de soporte viable finito no vacío, completada con $-\infty$, ponemos $V(A)=\mathbb E_{\mu_r}\max_i(A_i+h_i)$, con $h_0=0$. Es finito por los primeros momentos. Una marca inversa en $i$ sustituye $A_i$ por $1+A_i$ y $A_{i-1}$ por $\max(A_{i-1},1+A_i)$, con los valores previos en el lado derecho. El incremento $p_i$ de $V$ es no negativo e igual al incremento medio del máximo si se actualiza la altura $h_i$ en la entrada. Por estacionariedad de las diferencias de alturas, la esperanza del máximo evolucionado aumenta en $jt$ en tiempo $t$. Sólo las marcas en el soporte pueden modificar el máximo en la evolución directa, con costos acotados por $f_i$ de media $j$. Por compensación y estacionariedad de esos incrementos se tiene $\sum_i p_i=j$ para toda lista.

Desde la masa unitaria en el sentido de máximo (valor cero sólo en el destino cero) revelamos los relojes hacia atrás. Para $V(A_u)-ju$ la deriva de la exponencial de parámetro $\lambda$ dividida por su valor anterior es
$$
 \sum_i(e^{\lambda p_i}-1-\lambda p_i)\le e^{\lambda j}-1-\lambda j .
$$
Se compensa esa cota y se localiza en el número de marcas efectivas. Fatou permite quitar el corte por no explosión, consecuencia del cono de Poisson. Al final $V(A_L)\ge W_L(r)$ por Jensen para el máximo y la entrada media, lo que prueba (UnDestino). La traslación permite cualquier destino. En particular para $L\ge1$ y $x>0$,
$$
                 \mathbb P\{W_L(r)-jL\ge x\sqrt L\}
                   \le e^{-d\min(x^2,x)} .
 \tag{Techo}
$$
Aquí $d>0$ depende sólo de $j$. Es esencial que la cota sea menor que uno para todo $x>0$.

### 2. La escala y las dos clases de conectores

Fijamos un intervalo compacto $K=[c_0-\gamma,c_0+\gamma]\subset(a,b)$ con $\gamma>0$ y ponemos
$$
 D(T)=1\vee\sup_{\substack{1\le t\le T,\ m\in\mathbb Z\\m/t\in K}}
   \frac{\|(jt-rm-H^+(t,m))^+\|_4}{\sqrt t},
 \qquad B(T)=D(T)\sqrt T .
 \tag{EscalaCara}
$$
El supremo vacío se considera cero. Se tiene $D(T)\le C\sqrt T$ porque $H^+\ge0$. En lo que sigue $1\ll L\le T$ y no se compara $D(T)$ con profundidades mayores.

Para una fila y tiempo fijos se pueden unir esa punta y **todas** las filas del otro extremo de la losa de longitud $L$ con desplazamientos $m$ tales que $|m-c_0 L|\le\gamma L/8$. El extremo fijo puede ser cualquiera de los dos. Hay una variable $U\ge0$ con $\|U\|_4\le C_K$ y un suceso de probabilidad $\ge1-C_K e^{-d_K L^{1/4}}$, en el cual todas esas conexiones admiten un camino con
$$
                           Z\ \ge -D(T)\sqrt L\, U .
 \tag{Abanico}
$$
El suceso y la variable sólo necesitan los relojes de la losa.

**Prueba.** Para salida fija en el tiempo inicial, trasladado a cero, consideramos cada llegada $y$ en el tiempo $L$. Con $l_k=2^{-k}L$, $1\le k\le k_*$, escogemos como fila a tiempo $L-l_k$ la más próxima a $y-c_0 l_k$ en una malla de paso $\lfloor\gamma l_k/16\rfloor$. Tomamos $k_*$ el último índice con $l_k\ge L^{1/4}$ y $L$ grande. La distancia de redondeo es a lo sumo $\gamma l_k/16$. El primer tramo y todos los siguientes entre nodos tienen duración $l_k$ al llegar al nivel $k$, y la velocidad impuesta está en $K$, pues el error es a lo sumo $\gamma L/8+\gamma l_1/16$ en el primero y $\gamma(l_{k-1}+l_k)/16$ después. A nivel $k$ se usan a lo sumo $C_K 2^k$ parejas de nodos, ya que hay ese número de hijos y cada uno se asocia a sólo un número acotado de padres.

La norma cuarta del máximo de las pérdidas positivas con $H^+$ de esas parejas es $\le C_K 2^{k/4}D(T)\sqrt{l_k}$. Se suman las normas, con serie geométrica de razón $2^{-1/4}$. El tramo final de duración $l_{k_*}$ hasta $y$ tiene velocidad impuesta en $K$ y pérdida a lo sumo $C_K L^{1/4}$ con acceso. Todos los tramos, incluidos esos últimos, tienen acceso simultáneo salvo probabilidad $\le C_K e^{-d_K L^{1/4}}$ por unión sobre $O_K(L)$ parejas y el cono de Poisson con velocidad separada de uno. Sumando los máximos y la cota final y normalizando se obtiene $U$. Para llegada fija se toman los nodos a tiempo $l_k$ cerca de $x+c_0 l_k$ para cada salida $x$. Los premios se leen siempre hacia adelante, y se usaron sólo las leyes marginales de cada pareja. Esto demuestra (Abanico).

### 3. Excesos con uno o dos extremos libres

Si el destino puede variar en una ventana $I$ de longitud $\le R L$ y los orígenes son libres en la recta, sea $P_L(I)$ la parte positiva del supremo de $Z$ durante esa losa. Para $L$ grande,
$$
     \mathbb P\{P_L(I)>xD(T)\sqrt L\}\le C_R e^{-d_R x}
                         \qquad (x\ge0).
 \tag{ExcesoCaja}
$$
En efecto cubrimos $I$ por un número acotado de ventanas que pueden unirse cada una a un destino fijo usando (Abanico) en una losa siguiente de longitud $L$. Se escoge como fila de ese destino el entero más próximo al centro de la ventana más $c_0 L$. En cada una el suceso de acceso y pérdida a lo sumo $C D(T)\sqrt L$ tiene probabilidad al menos $1/2$ en relojes independientes. Si en la primera losa se supera el nivel de prueba y la unión tiene éxito, se obtiene en duración $2L$ un exceso mayor que $(x-C)D(T)\sqrt L$ en un único destino. (Techo) da el resultado, ajustando la constante para $x$ acotado. Sólo los conectores requieren duraciones $\le T$.

Para $e\in[0,1]$ fijo consideramos la tira $|i(u)-eu-z|\le\eta L$ a lo largo de toda la losa, con $u$ medido desde su comienzo. Sea $P_L(e,z,\eta)$ la parte positiva del supremo de $Z$ entre caminos contenidos, con los dos extremos libres. Para cada $\epsilon>0$,
$$
 \lim_{\eta\downarrow0}\ \limsup_{L\to\infty}
 \ \sup_{T\ge L,\,z\in\mathbb R}
  \mathbb P\{P_L(e,z,\eta)>\epsilon D(T)\sqrt L\}=0 .
 \tag{ExcesoFino}
$$
Para probarlo, tomamos primero una pequeña fracción $\alpha>0$. Prolongaremos durante $\alpha L$ con pérdida $\le(\epsilon/2) D(T)\sqrt L$. Por (Abanico), para $\alpha$ pequeño y $L$ grande la probabilidad simultánea de las prolongaciones es mayor que $(1+q)/2$, donde
$$
             q=\exp\{-d\min((\epsilon/3)^2,\epsilon/3)\}<1
$$
es la cota de (Techo) para la duración $(1+\alpha)L$, usando $\alpha<1$ y $D(T)\ge1$. Las últimas filas de la primera losa pueden variar en una ventana de longitud $\gamma\alpha L/8$ alrededor de $eL+z$, aun con el redondeo del nuevo destino. Dentro de esa ventana caben por traslación entera al menos $M=\lfloor c_K\alpha/\eta\rfloor$ copias de la tira original con distancias entre centros mayores que $2\eta L$ si $\eta$ es suficientemente pequeño y $L$ grande para cada $\eta$. Las pruebas de caminos contenidos en ellas usan conjuntos disjuntos de filas y tiempos, pues cada marca necesaria está en la posición del camino inmediatamente posterior. Son independientes e idénticamente distribuidas. Si $p$ es la probabilidad en (ExcesoFino), se deduce
$$
                   (1-(1-p)^M)(1+q)/2\le q .
$$
Luego $p\le C_\epsilon/M$ como se requería. La mensurabilidad se obtiene enumerando sublistas de las marcas en la caja y las filas iniciales, y comprobando los segmentos entre marcas.

Por (ExcesoCaja), para $\eta\le1$ los excesos normalizados de (ExcesoFino) tienen momentos exponenciales acotados a parámetro suficientemente pequeño. Por tanto para algún $\lambda_0>0$,
$$
 \lim_{\eta\downarrow0}\limsup_{L\to\infty}
 \ \sup_{T\ge L,\,z\in\mathbb R}
   \mathbb E\exp\{\lambda_0 P_L(e,z,\eta)/(D(T)\sqrt L)\}=1 .
 \tag{ExponencialFina}
$$
Esto sólo usa integrabilidad uniforme de esas exponenciales, tomando $2\lambda_0$ dentro del rango de (ExcesoCaja). No se ha supuesto ahorro subgaussiano para el máximo libre.

<a id="capitulo-59"></a>

## 59 · El costo de seguir las velocidades extremas de un tramo afín

[Nota original](forma/velocidades.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), bajo la hipótesis de contradicción (Cara).** Usamos [conectores](#capitulo-58), incluida la convención $D(T)\ge1$ de (EscalaCara). Tomamos un extremo $e=a$ o $e=b$, posiblemente $b=1$. Para todo $\delta,\epsilon>0$ se tiene
$$
 \boxed{\ \lim_{L\to\infty}
 \inf_{T\ge L,\ z\in\mathbb R}\mathbb P\left\{
 \begin{array}{l}
 \text{existe un camino en }[0,L]\text{ contenido en }|i(u)-eu-z|\le\delta L\\
 \text{con } Z\ge-\epsilon D(T)\sqrt L
 \end{array}\right\}=1 .\ }
 \tag{ExtremoCara}
$$
Los extremos del camino son libres en la tira. El problema es que una trayectoria larga que se acerca a la velocidad $e$ puede elegir dónde atravesar cada losa. Primero acotamos su variación transversal total vista a la resolución de las losas. Luego contamos las listas de ubicaciones necesarias para esas trayectorias.

### 1. Variación transversal

Para todo $\mu>0$, existe $L_0$ tal que para cada $L\ge L_0$, con probabilidad tendiente a uno al crecer $N$ entero, hay un camino $\pi$ desde la fila cero a tiempo cero hasta el tiempo $NL$ con
$$
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}
   |i(kL+u)-i(kL)-eu|\le\mu NL,\qquad
 Z(\pi)\ge -\omega NL .
 \tag{VarTrans}
$$
Podemos pedir cualquier $\omega>0$ después de fijar $L$.

**Prueba.** Sea $\sigma=-1$ en $a$, $\sigma=1$ en $b$. Para $h>0$ pequeño,
$$
         0\le v(r+\sigma h)-j-\sigma h e\le h\mu/32
$$
por la definición de los extremos del subdiferencial. Dividimos cada losa en $M$ partes iguales, con $1/M\le\mu/8$, de duración $l=L/M$. Para cada camino desde la fila cero de desplazamiento total a lo sumo $2NL$ y cada subconjunto de las $NM$ partes, usamos en éstas la pendiente $z=r+\sigma h$ y fuera la pendiente $z=r$. Salvo probabilidad que tiende a cero al crecer $N$ para $L$ grande fijo, simultáneamente
$$
          \sum_{\text{partes}}\{W(\pi_{\rm parte})+z\Delta i-v(z)l\}
                      \le (h\mu/32) NL .
 \tag{ElegirPartes}
$$
En efecto, para ambas pendientes y cada $\xi>0$ hay $\lambda>0$ tal que si $l$ es suficientemente grande,
$$
           \mathbb E e^{\lambda(W_l(z)-v(z)l)}\le e^{\lambda\xi l} .
$$
Esto se deduce de (LibreForma) en [cruces](#capitulo-53) con tolerancia $\xi/2$ y Cauchy–Schwarz en su excepción. Para precisar la última estimación, por (Cam) el máximo número de marcas $M_l$ tiene $\mathbb P(M_l\ge k)\le2^{-k}$ para $k\ge4\mathrm e\,l$ (aquí $\mathrm e$ es la base de los logaritmos), de modo que $\mathbb E e^{2\lambda(1+|z|)M_l}\le C e^{C_z\lambda l}$ para $\lambda$ pequeño. Elegimos $\lambda$ de forma que este exponente sea menor que el del error exponencial en (LibreForma). Así basta $\xi=h\mu/64$ y Chernoff a cada lista de destinos y subconjunto fijos, pues los máximos de extremo fijo de las partes son independientes. Las listas de filas son no decrecientes desde cero y hay a lo sumo
$$
                2^{NM}\binom{\lfloor2NL\rfloor+NM}{NM}
               \le [C(1+L/M)]^{NM}
$$
opciones con los subconjuntos. A $M$ fijo, la tasa de ese factor por unidad de tiempo se hace arbitrariamente pequeña al crecer $L$. Esto da (ElegirPartes).

Para cualquier camino de esa clase con $Z(\pi)\ge-h\mu NL/32$, se eligen las partes donde $\sigma(\Delta i-el)>0$. Por (ElegirPartes) se tiene
$$
        \sum_{\rm partes}(\sigma(\Delta i-el))^+\le 3\mu NL/32 .
$$
Si la velocidad total difiere de $e$ en a lo sumo $\mu/8$, la suma de los módulos de $\Delta i-el$ es a lo sumo $(6/32+1/8)\mu NL$. En el interior de cada parte, por monotonía de la fila y $e\le1$, el desvío desde el comienzo de la parte es a lo sumo $|\Delta i-el|+l$. Por tanto se obtiene el primer lado de (VarTrans), pagando sólo un $l$ por losa además de los módulos. Para realizar el camino elegimos $c\in(a,b)$ a distancia $<\mu/16$ de $e$ y el destino $\lfloor cNL\rfloor$. Por (PuenteForma) y la afinidad de $g$, para $N$ grande con probabilidad tendiente a uno se puede pedir $Z\ge-\min(\omega,h\mu/32)NL$. Así se obtiene (VarTrans) sin necesitar un teorema de acceso a velocidad uno.

### 2. Pocas listas de centros

Si vale la primera desigualdad de (VarTrans), sea $y_k=i(kL)-e kL$. Para un ancho $w=\eta L$ escogemos centros $z_k=w n_k$ con $n_0=0$. Cuando $|y_k-z_{k-1}|\le w$ mantenemos el centro, y en caso contrario lo sustituimos por el múltiplo de $w$ más cercano a $y_k$. En cada tiempo de cambio anterior, incluido cero, el error era a lo sumo $w/2$. Por tanto, en un cambio la variación acumulada de $y$ desde el cambio anterior es por lo menos $w/2$ y el salto del centro es a lo sumo esa variación más $w$. Tenemos
$$
 |y_k-z_k|\le w,\qquad \sum_{k=1}^N|n_k-n_{k-1}|\le 3\mu N/\eta .
 \tag{Centros}
$$
Además, excepto en a lo sumo $\mu N/\eta$ losas, la trayectoria se mantiene dentro de $|i(u)-eu-z_k|\le 2w$ en toda la losa $[kL,(k+1)L]$. Denotamos por $E$ el conjunto de las losas excepcionales. Si $\mu/\eta$ es pequeño, el total de pares posibles de listas de centros y conjuntos $E$ es a lo sumo $\exp\{N o_{\mu/\eta\to0}(1)+o_{N\to\infty}(N)\}$. En efecto, escribiendo $d=\lfloor3\mu N/\eta\rfloor$, las listas se cuentan por $2^d\binom{N+d}{N}$ distribuyendo los módulos y sus signos, y los conjuntos por $\sum_{s\le\mu N/\eta}\binom Ns$. El conteo no depende de $L$.

### 3. Comparación de los excesos y las pérdidas

Supongamos que a lo largo de una sucesión $L\to\infty$ con $T\ge L$ y centros dados la probabilidad de fallo en (ExtremoCara) es al menos $p>0$. Fijamos $0<2\eta<\min(\delta,1)$, que podremos disminuir. Para cada centro de cada lista determinista y cada losa, la probabilidad de que **ningún** camino de su tira de radio $2w$ alcance $-\epsilon D(T)\sqrt L$ es al menos $p$. Basta trasladar en tiempo y por un número entero de filas para que la tira quepa en la de radio $\delta L$ del supuesto fallo, usando que $(\delta-2\eta)L>1$. Para una lista fija son ensayos independientes entre losas. La probabilidad de que haya menos de $pN/2$ fallos es a lo sumo $e^{-d_p N}$.

Para un par determinista de lista y $E$, usamos en las losas no excepcionales la variable $Y_k=P_L(e,z'_k,2\eta)/(D(T)\sqrt L)$ de (ExponencialFina), con $z'_k=e kL+z_k$ en tiempo relativo. En las excepcionales la sustituimos por $P_L(I_k)/(D(T)\sqrt L)$ de (ExcesoCaja), con $I_k$ el intervalo de radio $w$ centrado en $e(k+1)L+z_{k+1}$. Esto cubre todos los posibles destinos por (Centros), aun si las excepciones tienen desplazamientos muy grandes. Las variables $Y_k$ son independientes por losas. Existe $\lambda>0$, independiente de $\eta$, para el cual los logaritmos de los momentos exponenciales de parámetro $\lambda$ de las excepcionales son a lo sumo una constante $C$. Por (ExponencialFina), se elige $\eta$ suficientemente pequeño y después $L$ grande para que en las otras losas los logaritmos sean a lo sumo $\lambda\epsilon p/32$. Tomando $\mu$ suficientemente pequeño con respecto a $\eta$ se asegura $C\mu/\eta\le\lambda\epsilon p/32$ y $\mu/\eta\le p/4$. Así
$$
             \mathbb P\{\sum_{k=0}^{N-1}Y_k>\epsilon pN/8\}
                      \le e^{-\lambda\epsilon pN/16}.
$$
Se fija $\mu$ aún menor si hace falta para que el conteo de §2 tenga tasa inferior a $\min(d_p,\lambda\epsilon p/16)$. Con estas elecciones y $L$ suficientemente grande de la sucesión, ambos controles valen para todas las listas y conjuntos cuando $N\to\infty$, con probabilidad tendiente a uno. El carácter aleatorio de la lista del camino ya no importa.

Todo camino con la primera desigualdad de (VarTrans) tiene por tanto al menos $pN/4$ losas no excepcionales con $Z<-\epsilon D(T)\sqrt L$. Las partes positivas en todas las losas suman a lo sumo $(\epsilon pN/8)D(T)\sqrt L$. Luego el exceso total es a lo sumo $-(\epsilon pN/8)D(T)\sqrt L$, lo que contradice (VarTrans) con $\omega=\epsilon p/(16\sqrt L)$. Primero se fijaron los parámetros, después una $L$ suficientemente grande y su $T$, y finalmente se hizo crecer $N$. Esto prueba (ExtremoCara).

<a id="capitulo-60"></a>

## 60 · Exclusión de tramos afines de la forma

[Nota original](forma/concavidad.md) · [Índice](#índice-de-la-demostración)

**Teorema (FormaEstricta), sin (CU).** Para OSBD, $g$ es estrictamente cóncava y de clase $C^1$ en $(0,1)$. La función $v$ es de clase $C^1$ en $\mathbb R$. Con $r_*=\lim_{c\uparrow1}(-g'(c))\le+\infty$, las aplicaciones
$$
 (-\infty,r_*)\ \mathop{\rightleftarrows}^{v'}_{-g'}\ (0,1)
$$
son homeomorfismos crecientes inversos. Para cada $r<r_*$ se tiene un equilibrio ordinario único de densidad determinista $r$ en la clase de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md). No afirmamos en este teorema una estimación de curvatura.

Usamos [diferenciabilidad](#capitulo-55), [límite de colas](#capitulo-57), [conectores](#capitulo-58) y [velocidades extremas](#capitulo-59). Recordamos en particular el contraste que se va a explotar. Para todo apoyo $r$ en una dirección interior las corrientes centradas del equilibrio tienen desviación absoluta media de orden al menos $\sqrt t$ por (RuidoTemporal). Una cara plana de $g$ permitiría unir los dos extremos de la cara con una pérdida menor que ese orden en la semilla, y esto se transmitirá al equilibrio.

### 1. Pérdida en los puntos interiores de la cara

Bajo (Cara), para cada $K=[c_0-\gamma,c_0+\gamma]\subset(a,b)$, $\gamma>0$, se cumple
$$
 \lim_{t\to\infty}\ \sup_{m/t\in K}
       \frac{\|(jt-rm-H^+(t,m))^+\|_4}{D(t)\sqrt t}=0
 \tag{Perdida}
$$
con $D$ definido en (EscalaCara) para este $K$. Las filas $m$ son enteras.

**Convergencia en probabilidad.** Tomemos $\alpha>0$ pequeña. Para cada $t,m$ se eligen longitudes $L_a,L_b$ que resuelven
$$
 L_a+L_b=(1-4\alpha)t,\qquad aL_a+bL_b=m-4\alpha c_0 t .
$$
Son ambas $\ge\beta t$ para alguna $\beta>0$ uniforme para las $\alpha$ pequeñas por la separación de $K$ de los extremos. Trazamos una línea quebrada desde $(0,0)$ hasta el destino a tiempo $t$ con las seis duraciones y velocidades sucesivas
$$
    (\alpha t,c_0),\quad (L_a,a),\quad(\alpha t,c_0),\quad
    (\alpha t,c_0),\quad(L_b,b),\quad(\alpha t,c_0).
$$
Se fija la fila en la unión de las dos piezas centrales redondeando al entero más cercano. En las piezas segunda y quinta pedimos caminos de (ExtremoCara) en tiras de radio $\delta L_e$ sobre las correspondientes rectas, con $T=t$, $\delta=\alpha\gamma/32$ y tolerancia $\epsilon>0$ arbitraria. Con probabilidad tendiente a uno, para $\alpha,\epsilon$ fijos, entre ambas piezas pierden a lo sumo $2\epsilon D(t)\sqrt t$. Las cuatro piezas restantes tienen una punta fija cada una. Para todo extremo libre permitido, la desviación del desplazamiento de ese conector frente a $c_0\alpha t$ es a lo sumo $\delta t+1\le\gamma\alpha t/8$ al crecer $t$. Por (Abanico) los cuatro conectores existen salvo probabilidad tendiente a cero y su pérdida total es a lo sumo $\sqrt\alpha D(t)\sqrt t$ por una variable no negativa de norma cuarta acotada uniformemente. Se ha pedido simultaneidad sobre los extremos. Al concatenar se tiene un camino con acceso y ese control de pérdida. Dada una tolerancia para el cociente de (Perdida), primero se toma $\epsilon$ suficientemente pequeña y luego se puede enviar $\alpha$ a cero después del límite superior en $t$. Esto prueba la convergencia en probabilidad uniformemente en $m/t\in K$.

**Cuarto momento.** Fijemos $k\ge2$. Dividimos los $m$ avances en $k$ enteros $m_i$ que difieren a lo sumo en uno, con tiempos $t_i=t m_i/m$. Para $t$ grande todas las razones siguen en $K$ incluso en sus bordes. En las losas sucesivas, entre las filas prescritas, sean $X_i$ las pérdidas positivas con $H^+$ divididas por $D(t)\sqrt{t_i}$. Estas variables son independientes y tienen normas cuartas a lo sumo uno. Tienden a cero en probabilidad por el paso anterior y $D(t_i)\le D(t)$, luego también en todos los momentos de orden menor que cuatro. Salvo probabilidad $C_k e^{-d_k t}$ de falta de acceso en alguna losa, la pérdida normalizada del total está acotada por $\sum_i\sqrt{t_i/t}\,X_i$. En la excepción la pérdida normalizada es $\le C_K\sqrt t$. Al expandir la cuarta potencia de la suma, todos los términos mixtos tienden a cero por independencia y los otros tienen límite superior en total a lo sumo $\lim\sum_i(t_i/t)^2=1/k$. Esto es uniforme en las razones. Hacer crecer $k$ da (Perdida).

Si $D(t)$ creciera sin cota, habría una sucesión $t_n\to\infty$ con algún $m_n/t_n\in K$ y cociente de (Perdida) al menos $1/2$. En efecto se puede tomar un casi máximo en un horizonte con $D$ arbitrariamente grande y acortar el horizonte al tiempo elegido, usando la monotonía y la acotación de $D$ en compactos. Por lo tanto $D$ es acotada y hemos probado
$$
           \sup_{m/t\in K}\|(jt-rm-H^+(t,m))^+\|_4=o(\sqrt t).
 \tag{CaraSemilla}
$$

### 2. De la semilla al equilibrio

Sea $\mu_r$ la ley de equilibrio ordinaria estacionaria de (PromedioColas), con relojes futuros independientes. Para $m/t\in K$ escribimos
$$
        Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt .
$$
Es integrable y centrada. Cuando hay acceso, su parte negativa es a lo sumo la pérdida de la semilla desde $-m$ en los mismos relojes. Si falta acceso, puesto que $h_0(t)\ge h_0(0)$, está acotada por $jt+|r|m+|h_0(0)-h_{-m}(0)|$. Este mayorante tiene media $O_K(t)$ y es independiente del fallo de acceso de probabilidad exponencial. Por tanto
$$
             \sup_{m/t\in K}\mathbb E |Y_m(t)|
             =2\sup_{m/t\in K}\mathbb E Y_m(t)^-=o(\sqrt t).
 \tag{CaraEquilibrio}
$$
Aquí sólo se usaron primeros momentos de los gradientes.

Elegimos dos números $c_1<c_2$ interiores a $K$. Para cada entero $n$ grande tomamos $t=n/(c_2-c_1)$ y $m=\lfloor c_1t\rfloor$. Los avances $m$ y $m+n$ cumplen el requisito de (CaraEquilibrio). Al restar las variables con destino común, por traslación obtenemos $\mathbb E|S_n-nr|=o(\sqrt n)$, con $S_n=\sum_{l=1}^n\eta_l(0)$. Volvemos a (CaraEquilibrio) con $m=\lfloor c_1 t\rfloor$ a tiempo arbitrario grande. Sumando la diferencia espacial centrada se sigue
$$
                        \mathbb E|J_0(t)-jt|=o(\sqrt t).
$$
Esto contradice (RuidoTemporal), que da una constante inferior asintótica $\sqrt{2j/\pi}>0$.

### 3. Dualidad

Queda excluido (Cara) en toda pendiente finita. En efecto las subpendientes son positivas por [límite de colas §1](#capitulo-57) y a lo sumo uno. Si el subdiferencial tuviera longitud positiva contendría direcciones interiores, suficientes para realizar el equilibrio empleado incluso cuando su extremo superior fuese uno. Por convexidad $v$ es diferenciable con derivada continua. Si $g$ tuviera una cuerda de igualdad en $(0,1)$, en su interior compartiría un mismo apoyo, imposible por la unicidad de la dirección. El resto se sigue de (FormaUno) y de la descripción de las pendientes en [límite de colas §1](#capitulo-57). En particular los restos de los desarrollos de primer orden son localmente uniformes en sus respectivos dominios abiertos, por continuidad de las derivadas.

<a id="capitulo-61"></a>

## 61 · Comprobación de las estimaciones elementales para la forma

[Nota original](forma/puntual.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** En las pruebas cuantitativas usamos de [C, §§2–3](../../notas/C/OSBD_covarianzas_KPZ.md) las cotas
$$
 \begin{aligned}
 \log\mathbb E e^{\theta(W_t(r)-v(r)t)}&\le C_K\theta^2 t
 \quad(r\in K,\quad 0\le\theta\le d_K),\\
 \|H^+(t,m)-tg(m/t)\|_q&\le C_{J,q}\sqrt{t\log(\mathrm e+t)}
 \end{aligned}
 \tag{ControlInicial}
$$
para compactos $K$ de pendientes, $J\subset(0,1)$ de direcciones, $m/t\in J$, $t\ge1$, $q\ge1$ fijo. También la probabilidad de error $>z$ con $H$ en la segunda, para $0\le z\le t$, es $\le C_J(1+t)e^{-d_J z^2/t}$. Registramos la verificación de los pasos y el rango de los parámetros.

### 1. Cuánto pierde el máximo afín

Para apoyos interiores el primer control se obtiene directamente por (UnDestino) de [conectores](#capitulo-58), sin usar (Cara) salvo para la existencia de la medida. La prueba de [C] da además uniformidad para todas las pendientes tras dividir el premio por $1+|r|$. Sean $a=(1+|r|)^{-1}$, $\lambda=ar$, $m(t)=\mathbb E[aW_t(r)]$, $J(r)=v(r)-r/2\asymp1+|r|$. Los gradientes desde la recta de pendiente $\lambda$ en el modelo escalado se acoplan con los de un equilibrio de media fija existente escalados por $a$. La discrepancia absoluta media sólo disminuye por cancelación, por el mismo argumento de [límite de colas §1](#capitulo-57) con tamaños reales. Los momentos a tiempos acotados se justifican con (Cam). Esto da $a\le m'(t)\le C$ con la cota superior absoluta. En efecto la derivada es el incremento medio $a+\eta_0^+$ en una marca, continuo por el cono y la ausencia de marcas a tiempos dados.


En la evolución inversa de (UnDestino) con marcas que pagan $a$, se usa $V_s(A)$ igual a la esperanza del máximo contra el perfil lineal escalado evolucionado durante $s$. Cada marca inversa tiene incremento $0\le p_i\le m'(s)$ y $\sum_i p_i=\partial_s V_s(A)$, por compensación para el perfil directo y traslación de los gradientes. Para $\theta$ real pequeño no nulo, la convexidad acota
$$
  \mathcal L e^{\theta V_s}\le c_s\partial_s e^{\theta V_s},
  \qquad c_s=(e^{\theta m'(s)}-1)/(\theta m'(s))
$$
con $\mathcal L$ el generador inverso. El signo de la desigualdad no cambia para $\theta<0$, pues la cuerda de la exponencial sigue siendo un mayorante. Con $T(s)=\int_0^s c_u^{-1}\,du$ se usa el parámetro $T^{-1}(t-u)$ en tiempo inverso $u$. La deriva queda no positiva. La localización en el cono y Fatou dan $\mathbb E e^{\theta aW_t(r)}\le e^{\theta m(T^{-1}(t))}$. El cambio de tiempo cuesta $O(|\theta|t)$ por la cota de $m'$. Esto da la concentración en ambos signos alrededor de la media con cota del logaritmo del momento centrado por $C\theta^2t$.

Para el sesgo, la suma de las medias de $e^{\theta a(H(t,n)+rn)}$ sobre $n\ge0$ es submultiplicativa en tiempo por descomposición en el corte y domina la media del máximo. Así es al menos $e^{\theta a v(r)t}$ para $\theta>0$ por Jensen y la ley del máximo afín a tiempos múltiplos de $t$. Para $n>Dt$ la contribución total es $\le e^{-t}$ con $D$ grande uniforme, pues en la realización desde un destino común exige $M_t>Dt$ y está acotada por $(1+M_t)e^{\theta M_t}$ en ese suceso, con $M_t$ el máximo de cobros de (Cam). El resto se paga por $(1+Dt)\mathbb E e^{\theta a W_t(r)}$. Tomar $\theta$ proporcional a $\sqrt{\log(\mathrm e+t)/t}$ para $t\ge1$ da $0\le tav(r)-m(t)\le C\sqrt{t\log(\mathrm e+t)}$. La misma cota de cumulantes para ambos signos y Chernoff dan (Gauss) de [C].

### 2. Del máximo a la semilla

Para fijar la entrada cuantitativa verificamos la inducción de [C, §3]. Escribimos $G(t,x)=\inf_r(tv(r)-rx)$, con valor $-\infty$ para $x\notin[0,t]$. Fijados $T$ grande, $0\le u\le b_0T$, ponemos $L=\sqrt{\log(\mathrm e+T)+u}$ y $\delta_t=L\sqrt t$. En los tiempos $t=T,(2/3)T,\ldots$ hasta el primero $\le100C_0^2 L^2$ inclusive se exige para cada par ordenado de filas de $[0,\lceil T\rceil]$ con separación $n$,
$$
               H(t,n)\ge G(t-C_0\delta_t,n-C_0\delta_t/2).
 \tag{Erosion}
$$
Aquí $C_0$ es grande y $b_0$ suficientemente pequeño para que el primer tiempo sea superior al umbral. En el último tiempo, si el lado derecho es finito se tiene $1/20\le n/t\le19/20$ y dicho lado es a lo sumo $G(t,n)-t/10$, porque $J(r)\ge1$. El caso base, salvo probabilidad $C e^{-u}$ tras unión, se sigue de (PuenteForma) de [cruces](#capitulo-53) a tolerancia fija y $t\ge(200/3)C_0^2L^2$.

En cada tiempo anterior usamos la losa final de duración $\tau=t/3$ desde cada destino de la ventana, y asimismo la losa completa de duración $T$ para la cota superior. A duración $\tau$, para toda pendiente real simultáneamente,
$$
             |W_\tau(r)-\tau v(r)|\le e J(r),\qquad e=K_0\delta_\tau,
$$
salvo probabilidad total $\le C e^{-u}$. En efecto se usa §1 en una malla de $\lambda=r/(1+|r|)$ de paso a lo sumo $T^{-2}$ con $O(T^2)$ puntos. El máximo afín dividido por $1+|r|$ tiene constante Lipschitz en $\lambda$ acotada por $2M_\tau$, y $v/(1+|r|)$ tiene constante acotada por paso al límite en las medias normalizadas. Las cotas de (Cam) y (Gauss) permiten la unión sobre todas las pruebas eligiendo $K_0$ grande, luego $C_0$ grande en comparación.

En el paso inductivo ponemos $h=2t/3$, $A=\tau+e$, $B=h-C_0\delta_h$. Entonces $A\le B\le 2A$ y $C_0(\delta_t-\delta_h)\ge(1+2B/A)e$ por elección de las constantes. Cuando el lado derecho de (Erosion) es finito,
$$
 x=\frac{n-C_0\delta_h/2+e/2}{A+B},\qquad
 \min(x,1-x)\ge\frac{C_0(\delta_t-\delta_h)+e}{2(A+B)}\ge e/A .
$$
Así $q_*=Ax-e/2\in[e/2,\tau-e/2]$. El máximo desplazamiento viable es al menos $\tau-e/2$ por la cota inferior del máximo afín al dividir por $r\to+\infty$. Luego $W_\tau(r)-rq_*$ alcanza su mínimo por ser máximo de un número finito de funciones afines con desplazamientos a ambos lados en sentido débil. Para un minimizador $r$, dos desplazamientos óptimos encierran a $q_*$. Al elegir el más cercano $q$, el punto $y=q_*+(A/B)(q_*-q)$ sigue en el intervalo entre ambos. Para cada extremo $q'$ de ese intervalo la cota superior afín a todas las pendientes da $W_\tau(r)-rq'\le G(A,q'+e/2)$, y por concavidad lo mismo vale en $y$. Se verifica $y+e/2=(A/B)(n-q-C_0\delta_h/2)$. En particular el corte cae dentro de la ventana. La inducción y la homogeneidad dan
$$
 \begin{aligned}
 H(t,n)&\ge W_\tau(r)-rq+(B/A)G(A,y+e/2)\\
 &\ge tv(r)-rn-\{C_0\delta_h+(1+2B/A)e\}J(r)
 \ \ge\ G(t-C_0\delta_t,n-C_0\delta_t/2).
 \end{aligned}
$$
Así (Erosion) usa sólo un subproblema por nivel. A tiempo $T$, por Lipschitz local de $g$ y reduciendo $b_0$ según el compacto interior, el lado derecho difiere de $Tg(n/T)$ en $O_J(\delta_T)$. Para arriba se usa el máximo afín de duración $T$ con minimizador de pendiente acotada uniformemente por coercividad. Esto da (ControlInicial) y la cota de cola por tomar $u=d z^2/T-\log(\mathrm e+T)$ si es positivo, con $d$ pequeño. Para $H^+$ entre errores de $T$ y $C T$ basta la misma cota a error $T$. Más allá de $C T$ con $C$ grande sirve (Cam), lo que permite integrar a cualquier orden fijo.

<a id="capitulo-62"></a>

## 62 · Un módulo logarítmico para la velocidad característica

[Nota original](forma/modulo_v.md) · [Índice](#índice-de-la-demostración)

**Teorema, sin (CU).** Para cada compacto $K_0\subset(-\infty,r_*)$, con $r_*$ de [concavidad](#capitulo-60), se tiene
$$
  \boxed{\quad |v'(r)-v'(s)|\le
     C_{K_0}\left(\log(\mathrm e+1/|r-s|)\right)^{-1/1000}
          \qquad(r,s\in K_0,\ r\ne s).\quad}
 \tag{ModuloV}
$$
El exponente es de conveniencia. El uso es dar un límite cuantitativo a la concentración en pendiente de la variación de $v'$. El argumento conserva dos márgenes al cuantificar [conectores](#capitulo-58) y [velocidades](#capitulo-59). Se ensanchan las pendientes por un factor grande en el que las velocidades apenas cambian en los dos bordes. Y se descuenta una potencia pequeña de la razón de tiempos al medir la pérdida de las semillas más cortas. Esto permite encontrar una mala escala dentro de una ventana de tiempos prescrita.

### 1. Dos radios de pendiente

Suponiendo falsa la cota, trabajamos sobre una sucesión de pares con punto medio $r$, semidistancia $h_0=e^{-H}$, $H\to\infty$, y
$$
                      v'(r+h_0)-v'(r-h_0)\ge H^{-1/1000}.
$$
Los parámetros sin índice pueden depender de la sucesión. Usamos un intervalo compacto de pendientes ligeramente ampliado dentro de $(-\infty,r_*)$ que contiene al casco convexo de $K_0$. Todas las velocidades se mantienen en un compacto de $(0,1)$ por (FormaEstricta). Escribimos $A=\sqrt H$. Multiplicando los radios sucesivamente por $e^A$ desde $h_0$ hasta antes de $e^{-H/2}$, una de las al menos $A/3$ parejas consecutivas $\sigma,d=e^A\sigma$ cumple
$$
 v'(r+d)-v'(r+\sigma)+v'(r-\sigma)-v'(r-d)\le 3/A .
 \tag{Radios}
$$
Esto se deduce sumando por monotonía. Sean
$$
 \begin{gathered}
 a=v'(r-\sigma),\quad b=v'(r+\sigma),\quad
 w=b-a,\quad c_0=(a+b)/2,\\
 \gamma=w/4,\quad K=[c_0-\gamma,c_0+\gamma],\quad j=v(r).
 \end{gathered}
$$
En particular $H^{-1/1000}\le w=o(1)$ por continuidad uniforme. Para $c\in[a,b]$ y para $e=a,b$ con $\xi=-1,1$ respectivamente,
$$
 0\le j-rc-g(c)\le \sigma,\qquad
 v(r+\xi d)-j-\xi d e\le3d/A .
$$
En la primera desigualdad se compara con el minimizador de $v(z)-cz$ dentro de $[r-\sigma,r+\sigma]$, usando que esa función es 1-Lipschitz. La última se sigue por convexidad en el radio exterior. El signo de esa última diferencia es libre.

Para el análisis principal tomamos tiempos reales $T$ en la ventana
$$
                e^{-3A/4}\le \sigma\sqrt T\le e^{-A/4}.
 \tag{Ventana}
$$
Así $d\sqrt T\ge e^{A/4}$ y $\log T$ es comparable a $H$.

### 2. Pérdida descontada

Para $t\ge1$ definimos
$$
 F(t)=\sup_{m/t\in K}t^{-1/2}\|(jt-rm-H^+(t,m))^+\|_4,\qquad
 D(T)=w^2\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad \nu=1/16 .
 \tag{Descuento}
$$
El supremo vacío de valores no negativos se toma cero. Por la primera desigualdad de §1 y [control inicial](#capitulo-61),
$$
                    F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t.
 \tag{Inicio}
$$
Probaremos
$$
                         F(T)=o(D(T))
 \tag{Mejorar}
$$
para toda sucesión en (Ventana).

Hay una versión de (Abanico) válida para $T^{1/2}\le L\le T$ con variable de norma cuarta acotada por una constante uniforme y pérdida
$$
                  C D(T)\sqrt L\,(T/L)^\nu U .
 \tag{AbanicoD}
$$
En efecto en la misma malla de paso $\lfloor\gamma l_k/16\rfloor$ de [conectores §2](#capitulo-58), el número de parejas de nivel $k$ es $\le C2^k$ uniformemente, pues la ventana inicial tiene ancho a lo sumo $\gamma L/4$ y el paso es comparable a $\gamma l_k$. Hasta $l_k\ge L^{1/4}$ esto último vale aun con $w\ge H^{-1/1000}$ variable. El máximo de las pérdidas de nivel $k$ cuesta en cuarta norma
$$
            C 2^{k/4}D(T)\sqrt{l_k}(T/l_k)^\nu ,
$$
sumable con razón $2^{-1/4+\nu}$. La pérdida final $C L^{1/4}$ está absorbida por $D(T)\sqrt L$ uniformemente. Las velocidades están separadas del borde, de modo que el error de acceso sigue siendo $\le C e^{-cL^{1/4}}$.

### 3. Ganancias en losas comparables

Fijamos $\beta>0$ y $\beta T\le L\le T$. En adelante las constantes pueden depender de $\beta$ y del compacto de pendientes. Denotamos por $Y$ un exceso positivo en una losa de longitud $L$ dividido por $D(T)\sqrt L$. Si sólo el destino está restringido a una ventana de longitud $\le2L$, (ExcesoCaja) con (AbanicoD) da
$$
       \mathbb P(Y>x)\le C w^{-1}e^{-c w^4 x}\qquad(x\ge0).
 \tag{CajaD}
$$
En efecto se usan $O(w^{-1})$ conectores de duración $L$, cada uno con probabilidad al menos $1/2$ de costar a lo sumo $C_\beta D(T)\sqrt L$ en la losa posterior. Para $x$ grande se aplica (Techo) con $D(T)\ge w^2$, y para $x$ acotado se amplía la constante. En particular, con $\lambda=c_1 w^4$, $c_1$ suficientemente pequeño,
$$
           \mathbb E e^{2\lambda Y}\le C/w .
 \tag{ExponencialD}
$$

Tomemos $\eta=w^{100}$. Si $Y$ se restringe a caminos contenidos en una tira de radio $2\eta L$ de velocidad $e=a$ o $b$, para cada $\epsilon>0$ fijo vale, uniformemente en el centro,
$$
       \mathbb P(Y>\epsilon)\le C_\epsilon w^{87}\log(1/w),
       \qquad \log\mathbb E e^{\lambda Y}=o(\lambda).
 \tag{FinaD}
$$
Para ver la primera estimación repetimos la construcción de (ExcesoFino) prolongando en una fracción $\alpha=w^{12}$ de $L$. El error de probabilidad para costo superior a $(\epsilon/2)D(T)\sqrt L$ es a lo sumo
$$
           C_\epsilon\alpha^{\,2-4\nu}+C e^{-c(\alpha L)^{1/4}}
                         =o(w^4)
$$
por (AbanicoD). La cota de probabilidad en el destino único de la losa prolongada es a lo sumo $1-c_\epsilon w^4$ por (Techo). Hay $M\ge c w\alpha/\eta=c w^{-87}$ réplicas independientes que caben en la ventana. Por independencia temporal de la prolongación, si $p=\mathbb P(Y>\epsilon)$ se sigue $(1-p)^M\ge c'_\epsilon w^4$, de donde la cota. Para la segunda usamos Cauchy–Schwarz con (ExponencialD) en la excepción, pagando $o(w^4)$, y $e^{\lambda\epsilon}$ en su complemento. Se envía $\epsilon$ a cero. Los signos de las desigualdades se conservan porque los excesos se toman positivos.

### 4. Caminos cerca de $a$ y $b$

Para cada $\epsilon>0$ fijo, cada uno de los dos extremos $e$ y toda tira de velocidad $e$ y radio $2\eta L$ en una losa $\beta T\le L\le T$, se tiene con probabilidad tendiente a uno, uniformemente en el centro, un camino contenido con $Z\ge-\epsilon D(T)\sqrt L$ si se permite **ampliar el radio a $4\eta L$**. Aquí $Z=W+r\Delta i-jL$ y la tira ampliada tiene el mismo centro. Vamos a demostrarlo manteniendo fijos los parámetros de cada elemento de la sucesión al hacer crecer la cantidad $N$ de losas.

Pongamos $\mu=H^{-1/3}$, $M=\lceil8/\mu\rceil$ y $l=L/M$. En (ElegirPartes) de [velocidades §1](#capitulo-59) se emplean $z=r+\xi d$ en las partes escogidas y $z=r$ en las restantes. Para toda lista desde la fila cero con desplazamiento total a lo sumo $2NL$, salvo error tendiente a cero en $N$ simultáneamente en las listas y subconjuntos, la suma de los premios centrados en sus pendientes es a lo sumo $d\mu NL/32$. En efecto por (ControlInicial) se puede aplicar Chernoff con parámetro $c d\mu$ y exponente $-c'd^2\mu^2 NL$ antes de la unión. El logaritmo del número de opciones es a lo sumo $NM\log(C(1+L/M))$. La absorción se sigue de $d^2 L\ge\beta e^{A/2}$ y $\log L\le 2H$.

Tomamos la velocidad final $e$ misma, que ahora es interior, y el destino $\lfloor eNL\rfloor$. Por (PuenteForma), continuidad y §1, con probabilidad tendiente a uno en $N$ tenemos un camino con $Z\ge-2\sigma NL$. Como $2\sigma\le d\mu/32$ y $3/A\le\mu/32$ eventualmente, la elección de las partes con $\xi(\Delta i-el)>0$ y (Radios) dan exactamente la primera desigualdad de (VarTrans). En particular se tiene (Centros) a paso $\eta L$ y una proporción excepcional $\le\mu/\eta$. El logaritmo del número de pares de listas y conjuntos dividido por $N$ tiene límite superior
$$
       O((\mu/\eta)\log(\eta/\mu))=o(w^4)
$$
en la sucesión, pues $w\ge H^{-1/1000}$. También $(\mu/\eta)\log(1/w)=o(w^4)$.

Si la probabilidad de fallo en la tira de radio $4\eta L$ fuese al menos $p>0$ en una subsucesión, lo sería en cada tira de radio $2\eta L$ por traslación entera. En una lista determinista hay al menos $pN/2$ fallos salvo probabilidad $e^{-c_p N}$. Para un par de lista y conjunto de excepciones sumamos los excesos normalizados $Y$ de las tiras de radio $2\eta L$ en las losas ordinarias y de las ventanas finales de radio $\eta L$ en las excepcionales. Son independientes. Por (FinaD) y (ExponencialD) el logaritmo del momento de la suma a parámetro $\lambda$ es $N o(\lambda)$, ya que las excepciones pagan $O(\log(1/w))$ cada una. La probabilidad de que la suma supere $\epsilon p N/8$ es a lo sumo $\exp(-\lambda\epsilon p N/16)$ eventualmente. Ambas cotas admiten la unión por la entropía precedente. Con probabilidad tendiente a uno en $N$ queda $Z\le-(\epsilon p/8)ND(T)\sqrt L$ para cualquier camino con esa variación transversal, pues al menos $pN/4$ fallos están fuera de las excepciones. Esto es imposible frente a $Z\ge-2\sigma NL$ por $\sigma\sqrt L\le e^{-A/4}=o(D(T))$. Queda probada la afirmación sobre el radio $4\eta L$.

### 5. Reducción del error

La línea de seis segmentos de [concavidad §1](#capitulo-60) funciona con duraciones totales $t\in[\beta_0 T,T]$, $\beta_0>0$ fijo arbitrario, y razones $m/t\in K$. Las dos piezas de velocidades $a,b$ tienen longitudes al menos $c\beta_0T$ para cualquier fracción de conector $\alpha$ positiva pequeña fija, con $c>0$ uniforme por la elección $\gamma=w/4$. En las dos tiras de §4, el radio $4\eta L$ es menor que $\gamma\alpha t/32$ eventualmente. Para la pérdida de los cuatro conectores dividida por $D(T)\sqrt t$ se tiene, salvo el fallo de acceso, una cota en cuarta norma de $C_{\beta_0}\alpha^{1/2-\nu}$ por (AbanicoD). Por tanto uniformemente en estos $t,m$ la pérdida positiva dividida por $D(T)\sqrt t$ tiende a cero en probabilidad, tomando la tolerancia de §4 y luego $\alpha$ arbitrariamente pequeñas.

A $t=T$ dividimos en $k$ tramos como en (Perdida), con $k$ fijo y $t_i/T=m_i/m\to1/k$. Normalizamos la pérdida de cada uno por $D(T)\sqrt{t_i}$. La convergencia en probabilidad anterior se aplica con $\beta_0=1/(2k)$ y las normas cuartas son a lo sumo $(T/t_i)^\nu$. Al expandir la cuarta potencia del total los mixtos se anulan en el límite y los puros dejan a lo sumo $k^{-1+4\nu}$. El error de falta de acceso es a lo sumo $C_k T^2 w^{-8}e^{-c_k T}$. Enviar $k$ a infinito prueba (Mejorar).


### 6. Localización del casi máximo y contradicción

Consideramos ahora cualquier $t$ tal que $e^{-5A/8}\le\sigma\sqrt t\le e^{-3A/8}$. Afirmamos que $F(t)\le2w^2$ eventualmente, uniformemente en este rango. De lo contrario $D(t)>2w^2$ y podemos elegir $1\le T\le t$ con
$$
                (T/t)^\nu F(T)\ge D(t)/2>w^2.
$$
Por (Inicio), $F(T)\le C\sqrt H$. Luego $\log(t/T)=O(\log H)$, de modo que $T$ cumple (Ventana). Además $(T/t)^\nu D(T)\le D(t)$ directamente por (Descuento). Se obtiene $F(T)\ge D(T)/2$ en contradicción con (Mejorar).

Tomemos $t_0$ con $\sigma\sqrt{t_0}=e^{-A/2}$ y $n=\lfloor c_0 t_0\rfloor$. Para $t$ en el rango reducido anterior y $m/t\in K$, el argumento de (CaraEquilibrio) de [concavidad](#capitulo-60) da
$$
          \mathbb E |h_0(t)-h_{-m}(0)+rm-jt|\le C w^2\sqrt t .
$$
La independencia del fallo de acceso y el primer momento del perfil inicial dejan $O(te^{-ct})$ uniformemente, pues $\mathbb E|\eta_0|=2(j-1)-r$ y las pendientes están en un compacto. Para medir $S_n-nr$ tomamos $t_1=4n/w$ y $m=\lfloor(c_0-w/8)t_1\rfloor$. Tanto $m/t_1$ como $(m+n)/t_1$ caen en $K$, y $t_1$ está en el rango reducido ya que $\log(t_1/t_0)=O(\log H)$. Restando a destino común se obtiene $\mathbb E|S_n-nr|\le C w^2\sqrt{t_1}$. Volvemos a $t_0$ con $m=n$ y concluimos
$$
              \mathbb E|J_0(t_0)-jt_0|\le C w^{3/2}\sqrt{t_0}.
$$
Esto contradice (RuidoTemporal) de [límite de colas](#capitulo-57), con piso uniforme en el compacto de tasas. Hemos probado (ModuloV).

<a id="capitulo-63"></a>

## 63 · Encaje de los equilibrios sin hipótesis de curvatura

[Nota original](forma/encaje.md) · [Índice](#índice-de-la-demostración)

**Resultados sin (CU), localmente uniformes en $r<r_*$.** La condición (Geom) de [C, §5](../../notas/C/OSBD_covarianzas_KPZ.md) y [E, §3](../../notas/E/OSBD_limite_singular.md) vale de ambos lados. En particular se tienen momentos exponenciales para un gradiente y la localización de su exceso por sucesos raros de los relojes recientes. Además, todo óptimo estacionario de antigüedad $T$ hacia un punto fijo se mantiene en una banda de radio $C T(\log T)^{-1/1000}$ salvo probabilidad a lo sumo $C e^{-d T^{1/4}}$. Las fórmulas precisas se dan abajo. Usamos la recta, con $\mu_r$ ordinaria y lecturas a tiempos deterministas.

### 1. Precios separados por velocidad

Fijamos un intervalo compacto de pendientes contenido en $(-\infty,r_*)$, con ampliación fija dentro del mismo abierto. Denotamos por $c=v'(r)$ la dirección y por $R(u)=-g'(u)$ la inversa, por [concavidad](#capitulo-60). Para $0<\delta\le\delta_0$ pequeño, los apoyos de $[c-3\delta,c+3\delta]$ están en la ampliación. En ella se tiene por [ModuloV](#capitulo-62)
$$
                 R(u+l)-R(u)\ge \exp(-C l^{-1000}),\qquad l>0 .
 \tag{Separar}
$$
Si $s_1<s_2$ son pendientes con $l=v'(s_2)-v'(s_1)>0$, se sigue
$$
      v(s_1)+v(s_2)-2v((s_1+s_2)/2)\ge\exp(-C' l^{-1000}) .
 \tag{JensenMin}
$$
En efecto la diferencia es la integral en $0\le y\le(s_2-s_1)/2$ de $v'(s_2-y)-v'(s_1+y)$. En el intervalo inicial de longitud $\exp(-C''l^{-1000})$ el integrando es al menos $l/2$ por (Separar) aplicado a las dos cuartas partes exteriores del intervalo de velocidades. Se absorbe el factor $l/2$ aumentando la constante.

En particular sirven para (Geom) las dos sucesiones
$$
        r_k^\pm=R(c\pm\delta/(k+1)),\qquad k\ge0 .
$$
Los logaritmos de los inversos de sus pérdidas de Jensen consecutivas son a lo sumo $C\delta^{-1000}(k+2)^{2000}$. Esto es sumable con peso $2^{-k}$, y los límites son $r$.

### 2. Comparación desde tiempos finitos

Escribimos $Y_s^z(n)=h_s^z(0)-h_s^z(n)$ para la diferencia desde el perfil lineal de pendiente $z$ a tiempo $-s$, leída en cero. Trabajamos siempre con los mismos relojes en las losas comunes. Sea $1\le s\le S$. Para pendientes $u_0<u_1$ de la ampliación, $l=v'(u_1)-v'(u_0)$, y $1\le n\le sl/4$, vale
$$
     \mathbb P\{Y_s^{u_0}(n)>Y_S^{u_1}(n)\}
       +\mathbb P\{Y_s^{u_1}(n)<Y_S^{u_0}(n)\}
         \le C(1+S)^2\exp\{-d s^2 e^{-C l^{-1000}}/S\}.
 \tag{DosTiempos}
$$
Es la comparación de [C, (Paso)] con las pendientes auxiliares elegidas por velocidad. Para aclarar, en la losa final de longitud $s$ el desplazamiento óptimo con la pendiente inferior, sea de horizonte corto o largo, es a lo sumo $s(v'(u_0)+l/3)$ fuera de la excepción. Con la superior es al menos $s(v'(u_1)-l/3)$. Para la primera cota tomamos $z=R(v'(u_0)+l/4)$ y comparamos con el máximo afín a $z$ en esa losa. El tramo de desplazamiento $m$, con precio $u_0$, debe cobrar al menos $s v(u_0)-2\epsilon s$ incluido el precio, pues el máximo total difiere de su forma a lo sumo en $\epsilon s$ y el de la losa anterior de longitud $S-s$ también, en todas las filas posibles. Para un horizonte corto basta la primera comparación. Al sustituir el precio por $z$ se gana $(z-u_0)m$, y el máximo nuevo es a lo sumo $s v(z)+\epsilon s$. Se toma $\epsilon$ positivo de orden $\exp(-C_1 l^{-1000})$ tan pequeño que $3\epsilon/(z-u_0)\le l/12$, permitido por (Separar). El caso superior usa $z=R(v'(u_1)-l/4)$, con el mismo $\epsilon$ reduciéndolo si hace falta. Estos controles para todos los óptimos usan (Gauss) verificado en [puntual §1](#capitulo-61), la unión sobre las $O(1+s)$ filas posibles al exigir $m\le 3s$, y el cono de Poisson para esa última condición. Si la losa anterior dura menos de uno sirve (Cam) a tiempo uno. La cota conjunta es la de (DosTiempos). Se han redondeado sólo las cotas del cono.

Para la primera comparación de (DosTiempos) se parte en el extremo final de cero con la pendiente inferior y de $n$ con la superior. El orden se invierte en el corte de tiempo $-s$ porque la diferencia de desplazamientos es al menos $sl/3$. Se intercambian las colas tras un encuentro. En la segunda comparación se parte también de cero con la pendiente inferior, ahora de horizonte largo, y de $n$ con la superior. Las posiciones antes del encuentro y las recompensas de las entradas respectivas se conservan en la suma de los dos caminos. Esto prueba (DosTiempos).

### 3. Encaje a un tiempo elegido

Sea $T\ge\exp(C_0\delta^{-1000})$, con $C_0$ grande fijo. Para $1\le n\le\delta T/10$,
$$
       Y_T^{r_0^-}(n)-2\le S_n\le Y_T^{r_0^+}(n)+2
 \tag{EntreRectas}
$$
salvo probabilidad $C e^{-d T^{1/3}}$. Más precisamente, el fallo de cualquiera de los dos lados está contenido, salvo un nulo, en la unión sobre $k\ge0$ de sucesos determinados por los relojes de las últimas $T_{k+1}$ unidades en filas a distancia $\le 5T_{k+1}+4$ de cero, con
$$
       T_k=T^{(3/2)^k},\qquad \mathbb P(E_k)\le C e^{-d T_k^{1/3}} .
 \tag{Local}
$$
Se pueden trasladar juntos la observación y las filas. Esta afirmación se refiere al acoplamiento dado por los propios relojes pasados del equilibrio.

Aplicamos (DosTiempos) entre $T_k$ y $T_{k+1}$ con las pendientes consecutivas de cada signo. Las velocidades difieren en $l_k=\delta/((k+1)(k+2))$. Por elección de $C_0$ se tiene $n\le T_k l_k/4$ y
$$
           C l_k^{-1000}\le(\log T_k)/12
$$
en todos los niveles, pues una potencia de $k+2$ dividida por $(3/2)^k$ tiene supremo finito. El exponente antes de absorber el prefactor es al menos de orden $T_k^{5/12}$. Se declaran fallidos también los ensayos si los conos requieren salir de la ventana espacial indicada, con costo adicional exponencialmente pequeño. Así se obtienen (Local) y los órdenes consecutivos. Para cualquier horizonte $U$ entre $T_m$ y $T_{m+1}$ la comparación terminal de $T_m$ con $U$ a la pendiente $r$ se controla con el mismo límite, pues la diferencia de velocidades es mayor o igual a $l_m$.

Para pasar al equilibrio justificamos la inclusión conjunta. Fijado $J$, para $U\ge T_J$ la probabilidad de un fallo de (EntreRectas) con la diferencia desde la recta redondeada de pendiente $r$ a tiempo $-U$ en vez de $S_n$, y sin fallos $E_k$ con $k<J$, es a lo sumo $\sum_{k\ge J} C e^{-d T_k^{1/3}}$. En efecto la recta redondeada con fase uniforme difiere de la real en a lo sumo uno en cada altura, y se usan los órdenes y la comparación terminal. Promediamos en $U$ y pasamos al límite en las leyes de los gradientes en el corte $-T_J$. Desde la entrada redondeada, las medias de Cesàro de las leyes convergen a $\mu_r$ por [A, §3.1](../../notas/A/OSBD_integrabilidad_bulk.md). En detalle se conservan la traslación espacial y la media $r$ por la fase y la conservación. La corriente media dividida por la duración tiende a $v(r)$ por comparación de las alturas con la recta. Se obtiene igualdad del costo por Fatou en todo límite, igual que en [límite de colas](#capitulo-57), y ello da la identificación. El corte es independiente de las marcas posteriores, que determinan todas las pruebas de índice $<J$ y las dos rectas de (EntreRectas) cuando $J\ge1$. Para obtener la diferencia del perfil desde el corte basta truncar el cono con error arbitrariamente pequeño y usar convergencia en variación total de las marginales en conjuntos finitos de filas, por discreción. Haciendo $J\to\infty$ se obtiene la inclusión anunciada.

### 4. Colas exponenciales

Para $\delta$ fijo, $T=C_\delta(n+z+1)$ con $C_\delta$ suficientemente grande, en (EntreRectas) se puede cambiar $T_k$ por $T_k=T C_*^{(3/2)^k-1}$ con $C_*=\exp(C_0\delta^{-1000})$ grande fijo, $T\ge C_*$. En efecto
$$
 \frac{T_k^2}{T_{k+1}}=T C_*^{(3/2)^k/2-1}
      =T C_*^{-1/2}(C_*^{(3/2)^k-1})^{1/2}
$$
y el exponente de (DosTiempos) es al menos $d T C_*^{-7/12}(C_*^{(3/2)^k-1})^{5/12}$ por la elección de $C_0$. Aquí $C_*$ depende sólo de $\delta$ y del compacto. Se absorbe el prefactor al tomar $C_\delta$ grande. Valen las inclusiones precedentes con costos en (Local) reemplazados por
$$
               C_\delta e^{-d_\delta T(C_*^{(3/2)^k-1})^{1/3}} .
 \tag{LocalExp}
$$
Usando (Gauss) en las dos puntas de cada recta, para $z\ge0$ se tiene
$$
 \mathbb P\{S_n\notin[n r_0^--z,\ n r_0^++z]\}
       \le C_\delta(1+n)^2
             \exp\{-d_\delta\min(z^2/n,z)\}.
 \tag{LateralesExp}
$$
Se absorbe el factor dependiente de $z$ para $z>n$ y se ajusta la constante para $z$ acotado, incluido el error dos de redondeo. En particular
$$
                       \sup_r\mathbb E_{\mu_r}e^{d|\eta_0|}<\infty
 \tag{GradExp}
$$
para algún $d>0$ en el compacto de pendientes elegido. Para $n=1$ la excedencia de $C+z$ está contenida en la unión de los ensayos de (LocalExp) con $T=C_\delta(2+z)$ y de la prueba inicial correspondiente de (Gauss), localizada en el mismo tipo de ventana por el cono. Esa prueba cuesta $C e^{-d z}$ y usa duración $T$. En particular, para toda potencia fija $p$ la suma de los costos de los ensayos ponderados por $(1+\text{duración})^p$ es a lo sumo $C_p e^{-d_p z}$. Esto vale también al exigir la excedencia en un sitio prefijado a una antigüedad adicional $s$, multiplicando la cota ponderada por $(1+s)^p$.


### 5. Orígenes y caminos

Para cada duración $T\ge\exp(C_2\delta^{-1000})$, $C_2$ suficientemente grande, con probabilidad al menos $1-C e^{-d T^{1/4}}$, todos los óptimos desde el equilibrio hacia el destino cero en tiempo cero satisfacen
$$
          |m-cT|\le 2\delta T,
 \tag{OrigenLog}
$$
donde $-m$ es la fila a tiempo $-T$. Además el premio con la altura de entrada tiene esa misma restricción para todo camino con pérdida $\le T^{3/4}$ respecto del óptimo, aumentando $C_2$.

En efecto, salvo error exponencial se tiene $m\le3T$ por el cono. Para descartar excesos por la derecha en desplazamiento tomamos $m_0=\lfloor(c+\delta)T\rfloor$, y para el otro lado $m_0=\lceil(c-\delta)T\rceil$. En el corte $-T$, para $m\ge m_0$ se aplica (EntreRectas) al incremento entre $-m$ y $-m_0$ con horizonte $S=40T/\delta$. Con $z=R(c+\delta)$ se obtiene
$$
      h_{-m}(-T)-h_{-m_0}(-T)\le z(m-m_0)+T^{3/4}.
$$
Para $m<m_0$ la misma cota usa el otro lado de (EntreRectas) y $z=R(c-\delta)$. Se ha usado (Gauss) en las rectas a duración $S$, con costo de probabilidad $\le C(1+S)e^{-d\delta T^{1/2}}$ por punta. En todas estas estimaciones y las siguientes las uniones sobre $O(T)$ filas son permisibles. El precio cero de la comparación en $m=m_0$ se entiende directamente.

Para $m>(c+2\delta)T$ tomamos $z'=R(c+3\delta/2)$. El premio de las marcas desde $-m$ es a lo sumo $T v(z')-z'm+T^{3/4}$ por (Gauss) para ese precio en el destino. Con $g(c+\delta)=v(z)-(c+\delta)z$ y la estimación de la entrada queda
$$
 \begin{aligned}
 h_{-m}(-T)+H_{-T,0}(-m,0)-h_{-m_0}(-T)
     &\le Tg(c+\delta)\\
     &\quad -\tfrac12\delta T(z'-z)+O(T^{3/4}) .
 \end{aligned}
$$
En efecto, $v(z')-v(z)\le(c+3\delta/2)(z'-z)$. Por (Separar) se tiene $\delta T(z'-z)\ge T^{7/8}$ aumentando $C_2$. El candidato desde $-m_0$ alcanza $Tg(c+\delta)-O(T^{3/4})$ sobre su entrada por [ControlInicial](#capitulo-61) y Lipschitz local, salvo error de probabilidad $\le C(1+T)e^{-d T^{1/2}}$. Esto descarta ese rango incluso con la tolerancia. Para $m<(c-2\delta)T$ se toma $z'=R(c-3\delta/2)$ y se usa $v(z')-v(z)\le(c-3\delta/2)(z'-z)$, con pérdida al menos $\delta T(z-z')/2$ frente al candidato de velocidad $c-\delta$ salvo los mismos errores. La elección de la velocidad del competidor igual a la de la recta comparadora es importante. Con velocidad $c$ en el competidor quedaría un costo positivo $T(v(z)-cz-g(c))$ sin control relativo. Esto concluye (OrigenLog).


Para $T$ grande tomamos $\delta=(2C_2/\log T)^{1/1000}$. Aplicamos (OrigenLog) a las antigüedades enteras entre $\lceil T^{1/2}\rceil$ y $\lceil T\rceil$, y al propio $T$. Para los óptimos iniciados en el corte $-T$ sólo se usan las observaciones dentro de él. En cada tiempo intermedio el subcamino con la altura estacionaria de ese tiempo tiene pérdida a lo sumo la pérdida total, por la fórmula del máximo. Para pérdida total $\le T^{3/8}$ se reúnen así todas las pruebas necesarias. En los primeros $T^{1/2}+1$ tiempos desde la punta se usa sólo la monotonía de la fila, y entre tiempos enteros la misma monotonía. En consecuencia,
$$
 \mathbb P\{\exists\,\pi\text{ de pérdida }\le T^{3/8}:
         \sup_{0\le u\le T}|i(-u)+cu|> C T/(\log T)^{1/1000}\}
      \le C e^{-d T^{1/8}} .
 \tag{BandaLog}
$$
Para el exponente $1/4$ anunciado al comienzo basta iniciar las pruebas en $\lceil\delta T\rceil$ con $\delta=(2 C_2/\log T)^{1/1000}$. En efecto en la demostración de (OrigenLog) la cota de fallo antes de debilitarla es $C e^{-d t^{1/3}}$ a duración $t$, pues el encaje cuesta $C e^{-d S^{1/3}}$, el error de las rectas $C(1+S)e^{-d\delta t^{1/2}}$ por punta y el resto se absorbe. Como $\delta\ge( C_2/\log t)^{1/1000}$ en ese rango para $T$ grande, la unión cuesta $\le C e^{-d' T^{1/4}}$ y la pérdida admisible puede ser $(\delta T)^{3/4}$. El control de las primeras $\lceil\delta T\rceil$ unidades por monotonía conserva el radio anunciado.

<a id="capitulo-64"></a>

## 64 · Presión y varianza del máximo contra la entrada media de equilibrio

[Nota original](forma/subcuadratica.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), localmente uniforme en $r<r_*$, $c=v'(r)$.** [Encaje](#capitulo-63) permite aplicar los métodos de [E, §§3–4](../../notas/E/OSBD_limite_singular.md) sin suponer curvatura. Precisamos el argumento para registrar su uniformidad. En particular, para $b>0$ suficientemente pequeño,
$$
 \boxed{\quad 0\le L_c(b)-b g(c)\le P(b,r)-bv(r)\le C b^2/\log(1/b).\quad}
 \tag{SCInterior}
$$
El primer cero se justifica por (PuenteForma), y el primer mayorante por $H(t,m)+rm\le W_t^m(r)$ con contribución nula en la exponencial de una trayectoria inaccesible. Aquí $L_c$ denota la presión puntual y $P$ la afín de [A]. Las cotas puntuales valen también como cotas para el límite inferior y superior si no se usa de antemano la existencia de $L_c$.

### 1. Control a lo largo de cadenas

En una celda $D=\{i\}\times[k,k+1)$ ponemos
$$
      B_D=1+N_D+\sup_{k\le u<k+1}|\eta_i(u-)| .
$$
Para $p\ge1$, en cajas de lados $\le C_0 L$, con probabilidad de fallo $\le C_{a,p}L^{-a}$ a todo orden $a$, se tiene
$$
               \max_{\mathcal A}\sum_{D\in\mathcal A}B_D^p\le C_p L,
 \tag{Cadenas}
$$
para conjuntos de celdas ordenadas en ambas coordenadas, en cualquiera de los dos sentidos de cada coordenada.

En efecto, por (LocalExp) y §4 de [encaje](#capitulo-63), para cada nivel diádico $z\ge1$ suficientemente grande, $|\eta_i|>C+z$ a tiempo prefijado queda cubierto salvo nulo por pruebas locales de duración $R$ y radio espacial $O(R)$ con costos $\le C e^{-d z(R/z)^\alpha}$, con $\alpha=2/9$ o menor. Aquí $R$ está entre constantes por $z$ en la primera prueba y es $C_\delta(2+z)C_*^{(3/2)^{k+1}-1}$ en la prueba de índice $k$. Se toma $\delta$ fija y se absorben las constantes de estas expresiones. Las pruebas usan sólo relojes anteriores al instante de la consulta. Para el supremo en una celda se controla el valor al comienzo y los valores justo antes de las marcas de $i$ e $i-1$, en las dos filas. Tras una actualización basta una suma de esos valores absolutos más uno por la fórmula de las transferencias. Por Mecke y predictibilidad las pruebas en esos instantes cuestan a lo sumo un múltiplo absoluto de las probabilidades deterministas. Se agrega el conteo de la celda. Al agrupar por el primer diádico mayor o igual a la duración y a $z$, incluyendo conteos, se obtiene
$$
 B_D^p\le C_p\left(1+\sum_{R\ \text{diádico}} R^p\mathbf1_{E_R(D)}\right),\quad
     \mathbb P(E_R(D))\le C e^{-d R^{\alpha}}, 
$$
ajustando constantes, pues hay sólo un número polinómico de parejas por grupo. La dependencia de cada $E_R$ tiene alcance $O(R)$. Para la dominación basta un diádico $z$ comparable al supremo si éste es grande, o al conteo de marcas en su caso.

A cada escala, de $C R^2 m$ celdas con el indicador activo en la cadena se extraen $m$ a distancias mayores que el alcance de dependencia. Las listas de las dos coordenadas dan costo $\le[C'(1+L/m)^2\sup_D\mathbb P(E_R(D))]^m$. Con $P_0>p+3$, para $R\le L^{1/P_0}$ se toma $m=\lceil L/R^{P_0}\rceil$. En las escalas mayores que una constante fija y hasta $L^{1/(2P_0)}$ el corchete es $\le1/2$ y $m\ge\sqrt L$. Más arriba el corchete mismo es menor que cualquier potencia de $L^{-1}$. Para $R>L^{1/P_0}$ basta unir sobre la caja entera. En las escalas acotadas basta contar $O(L)$ celdas de una cadena. Así se paga $O(L\sum_R R^{p+2-P_0})$ en los restantes niveles y se deduce (Cadenas). El mismo argumento incluye variables adicionales locales de todos los momentos y dependencia de alcance fijo, usando entonces colas menores que toda potencia en $R$.

### 2. Bits y traslaciones

Para $V$ como en [conectores §1](#capitulo-58), $j=v(r)$, y una lista $A$ de soporte viable finito no vacío en una ventana de longitud $L^K$, sea $A_s$ la evolución inversa y
$$
              F=F_L(A)=V(A_L)-V(A)-jL .
$$
Usamos $L\ge2$ entero. Es la terminal de una martingala con incrementos $p_i\in[0,j]$, $\sum_i p_i=j$. La cuenta de (UnDestino) antes de Jensen da para todo $\theta$ real
$$
                \log\mathbb E e^{\theta F}\le L(e^{\theta j}-1-\theta j)
 \tag{MGInterior}
$$
por convexidad también para $\theta<0$. La media es cero por evolución directa y estacionariedad. En particular $\|F\|_q\le C_q\sqrt L$. Afirmamos que
$$
                         \operatorname{Var} F\le C_K L/\log L .
 \tag{VarInterior}
$$

Cada celda de la losa se codifica por bits independientes justos, usando una uniforme para el cuantil del número de marcas y uniformes independientes para las posiciones. Sea $\partial_e$ la diferencia al invertir el bit $e$. Se tiene
$$
          \sum_e\mathbb E(|\partial_e F|+|\partial_e F|^2)\le C_K L .
 \tag{Energia}
$$
Se evalúa el máximo en la representación directa contra el mismo perfil de equilibrio en la comparación de cada bit. Por Jensen y simetría del cambio basta sumar las disminuciones positivas y sus cuadrados antes del promedio del perfil. Para una realización y un óptimo fijo medible, una disminución sólo es posible si el óptimo cobra en esa celda. Suprimir toda la celda da una pérdida a lo sumo $B_D^2$, pues se paga a lo sumo la suma de los incrementos originales y los demás pasos contraen en norma uniforme. El número de bits capaces de afectar un resultado en $D$ se acota por una variable $K_D$ local de todos los momentos. Para el cuantil sólo importan bits de peso al menos la distancia al extremo más próximo del intervalo de cuantil, cuya longitud condicional a $N_D=n$ es $\mathrm e^{-1}/n!$. El logaritmo de la distancia relativa tiene cola exponencial en módulo. Para las posiciones sólo importan bits que permitan cruzar alguna marca en la misma fila o en una de las dos vecinas, por conmutación en las otras. Dado el total $m$ en las tres celdas, la probabilidad de separación menor que $2^{-q}$ entre dos marcas es a lo sumo $2m^2 2^{-q}$, lo que basta para sumar el número de bits pertinentes de las $N_D$ posiciones.

Así se paga sobre una cadena un múltiplo de $K_D^2+B_D^8$. Si el desplazamiento máximo desde los posibles destinos es menor que $3L$, las cadenas están en una de a lo sumo $C L^K$ cajas de lados $O(L)$ y se aplica (Cadenas). En el fallo la norma dos de la suma sobre todas las celdas de esas cajas es polinómica por (GradExp) y la cota de §1, luego basta Cauchy–Schwarz y un orden de probabilidad grande. Para desplazamiento entre $mL$ y $(m+1)L$, $m\ge3$, el error de probabilidad cuesta $C L^K e^{-d mL}$ por los conos, y la misma norma dos en las cajas ampliadas crece sólo polinómicamente en $m,L$. Esto verifica (Energia).

Al vaciar la celda $D$ denotamos el resultado por $F^{[D]}$. Para cada banda temporal de longitud uno,
$$
                  \sum_{D\text{ de la banda}}\mathbb E(F-F^{[D]})\le \mathrm e j .
$$
En efecto se interpola la tasa en la celda de cero a uno. El incremento medio es la integral del costo esperado de una inserción por diferenciación de la serie de Poisson, legítima por monotonía e integrabilidad (o primero truncando los valores por arriba). La densidad relativa es a lo sumo $\mathrm e$. A tasa uno, condicionalmente en lo revelado hasta la inserción en la lectura inversa, el costo medio de la marca es $p_i(A_{u-})$ porque la deriva futura de $V$ es la misma para ambas listas. Se suman las filas a tiempo fijo y se integra. Así $\mathbb E|\partial_e F|\le2\mathbb E(F-F^{[D]})$ para un bit de la celda.

Si $F_l$ corresponde a trasladar el soporte $l$ filas con los mismos precios, $\mathbb E|F_l-F|\le C|l|$. Para una fila basta usar $G=\max_i(A_i+h_i(L))$ y $G'=\max_i(A_i+h_{i+1}(L))$ en la representación directa. Condicionados hasta $L$, el vecino derecho del ganador de $G$ suena en la siguiente unidad con probabilidad $1-\mathrm e^{-1}$, llevando el nuevo máximo trasladado al menos hasta $G$. El incremento medio de éste es $j$. Así $(1-\mathrm e^{-1})\mathbb E(G-G')^+\le j$ y $\mathbb E(G-G')=r$. Se promedia en el perfil, se incluye el centrado y se itera.

Con $m=\lfloor L^{1/4}\rfloor$ y $f=m^{-1}\sum_{l=0}^{m-1} F_l$ resulta por interpolación con la norma cuarta
$$
     \mathbb E|F-f|^2\le C m^{2/3}L^{2/3},\qquad
     \sum_e\|\partial_e f\|_1^2\le C_K L/m,\qquad
     \sum_e\|\partial_e f\|_2^2\le C_K L .
$$
Para el segundo control usamos que $\|\partial_e f\|_1\le2\mathrm e j/m$ por la suma sobre una banda al llevar cada traslación a su origen. Los otros factores se suman por (Energia).

### 3. Varianza y transferencia

El operador $T$ que multiplica los coeficientes de Walsh de conjunto $S$ por $3^{-|S|/2}$ satisface $\|Tg\|_2\le\|g\|_{4/3}$. Por dualidad basta $L^2$ a $L^4$ para el mismo operador. En un bit se usa $\mathbb E_\epsilon(a+\epsilon b/\sqrt3)^4\le(a^2+b^2)^2$ y se itera con la triangular en $L^2$ para la suma de cuadrados. La aproximación por cilindros extiende al producto numerable. Así
$$
 4\sum_{1\le|S|\le q}\widehat f(S)^2
    \le3^q\sum_e\|T\partial_e f\|_2^2
    \le3^q\sum_e\|\partial_e f\|_1\|\partial_e f\|_2
    \le C_K 3^q L/\sqrt m .
$$
La cola de niveles $>q$ cuesta $C_K L/q$ por Parseval para las diferencias. Tomar $q$ proporcional a $\log L$ con factor pequeño da (VarInterior) incluyendo el error de traslación.

Por último $L=\lceil b^{-1}\rceil$, $t=L^4$. Por Taylor, (MGInterior) y (VarInterior), para diámetros $\le3t$ (tomar por ejemplo $K=6$),
$$
       \log\mathbb E e^{bF_L(A)}
            \le C b^2 L/\log L+C b^3 L^{3/2}
            \le C' b^2 L/\log L .
$$
Para el resto basta el sexto momento y (MGInterior) a $\pm 2b$. Desde la lista con único valor cero en el origen concatenamos losas de longitud $L$. Si $D_t\le2t$ con $D_t$ el alcance de Poisson al tiempo $t$, los diámetros a todo tiempo previo son $\le2t$. Se itera la desigualdad condicional quitando en cada paso la última restricción de alcance y conservando la de la losa anterior. El momento del máximo afín centrado está dominado por el de la martingala por Jensen. La suma de momentos de los candidatos centrados se acota por el momento del máximo multiplicando dentro por $1+D_t$. Sobre $D_t>2t$ se paga $O(e^{-d t})$ por Cauchy–Schwarz, (MGInterior) y la cola de Poisson. Como la suma de momentos sin centrar es submultiplicativa y domina al máximo, es al menos $e^{tP(b,r)}$. La presión del máximo existe por supermultiplicatividad de su momento al concatenar óptimos y la cota (MGInterior). De aquí
$$
          \Delta_b(r)\le C b^2/\log L+t^{-1}\log(2t+2).
$$
Esto da (SCInterior) con las constantes uniformes indicadas.

Como en [E, §4.4](../../notas/E/OSBD_limite_singular.md), esta prueba usa el método de traslación y bajas frecuencias de Benjamini, Kalai y Schramm. El uso de (VarInterior) con listas aleatorias se hace siempre antes de revelar los relojes de la losa.

<a id="capitulo-65"></a>

## 65 · Una tasa de potencia para el número de antepasados

[Nota original](forma/densidad.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), uniforme en compactos de $r<r_*$.** Se considera $\mu_r$ ordinaria, con los relojes posteriores al corte independientes. Usamos [encaje](#capitulo-63), en particular (GradExp) y (OrigenLog) a una separación fija. El resultado mejora el mero confinamiento en una banda sublineal para el problema de la coalescencia. La potencia de [Objetivo 1, §22](../objetivo.md) bajo hipótesis de forma era mayor. Aquí se cuenta en promedio en un rectángulo grande y se aprovecha la energía de una martingala para las diferencias.

Para el destino $y$ a tiempo cero sea $I_y(t)$ su menor antepasado óptimo en el corte $-t$ con la propia entrada estacionaria. Los empates en cada marca se resuelven a favor de la fila izquierda mirando hacia el pasado. Este desempate da el menor antepasado, pues desde dos filas ordenadas los caminos que se cruzan se pueden intercambiar, y las listas de mínimos se mantienen no decrecientes al actualizar un sitio. La misma conclusión para el mayor se obtiene eligiendo la derecha. Probaremos para cualquiera de las dos reglas
$$
     \boxed{\quad
     \lambda(t)=\mathbb P\{I_0(t)\ne I_1(t)\}
             =\mathbb P\{\exists y:\ I_y(t)=0\}\le C(1+t)^{-1/9} .
     \quad}
 \tag{DensidadLibre}
$$
La igualdad es por traslación. Cada origen con descendientes se asigna al último destino de su intervalo. Casi seguramente los intervalos son finitos por el cono de Poisson hacia adelante, y cada cambio da precisamente una de estas asignaciones. Las trayectorias con la misma regla en los mismos relojes coinciden desde su primer encuentro hacia el pasado. Como usamos la evolución estacionaria en todos los cortes, $\lambda$ es no creciente.

### 1. Energía de dos destinos vecinos

Fijadas las marcas en $(-t,0]$, sea $A^y_i(t)=H_{-t,0}(i,y)$ el premio futuro sin la altura de entrada. Escribimos $p_i^y(t)$ para el incremento de $V(A^y(t))$ al añadir una marca inversa en $i$, donde $V$ es la esperanza del máximo con la entrada estacionaria de [conectores §1](#capitulo-58). La lista $A^y$ tiene soporte viable finito no vacío casi seguramente. Se tiene
$$
   p_i^y(t)\ge \mathbb P\{I_y(t)=i\mid \text{relojes en }(-t,0]\},
   \qquad \sum_i p_i^y(t)=v(r)=j .
 \tag{Asignar}
$$
En efecto en el perfil directo se actualiza sólo la fila $i$ justo antes de la losa. Si $i$ realizaba el máximo éste aumenta al menos en uno, incluso en empate. La suma se verificó en (UnDestino) por estacionariedad.

Al revelar los relojes hacia atrás, $V(A^0(t))-V(A^1(t))$ es la proyección de $\eta_1(0)$ en esos relojes. Se usa el mismo ancla al principio de la losa y se promedia el perfil anterior independiente. Las derivas se cancelan y las diferencias de los saltos son $p_i^0-p_i^1$. La isometría para la martingala compensada da, con
$$
          E(t)=\mathbb E\sum_i (p_i^0(t)-p_i^1(t))^2 ,
 \qquad
          \int_0^\infty E(t)\,dt\le\operatorname{Var}_{\mu_r}\eta_1\le C .
 \tag{EnergiaVecinos}
$$
Basta primero una duración finita, donde la suma de cuadrados está acotada por $4j^2$ y la lectura tiene cono finito. Pasamos por monotonía. El segundo momento es uniforme por (GradExp). El argumento no requiere medir la velocidad de convergencia de la proyección.

### 2. Localización mediante las aristas estrictas

Elegimos $0<u<v<1$ de modo que todas las velocidades del compacto estén separadas de ambos bordes de $[u,v]$. En esta sección $v$ sin argumento es una cota de velocidad. Escribimos $A_i^y=A_i^y(t)$ y, con los cuatro accesos,
$$
            D_{iy}=A_i^y+A_{i+1}^{y+1}-A_i^{y+1}-A_{i+1}^y .
$$
Es entero no negativo por Monge. Sea $b_{iy}$ la indicadora de los cuatro accesos, $ut\le y-i\le vt$ y $D_{iy}\ge1$. Entonces
$$
                         \mathbb E\sum_i b_{i0}\le C .
 \tag{AristasMedia}
$$
Para $t$ grande se divide la franja $[u,v]$ en un número fijo de intervalos $[u',v']$ de longitud a lo sumo $\zeta$, con $10\zeta<\min(u,1-v)$. Se suma también sobre los destinos $1\le y\le\lfloor\zeta t\rfloor$. Para una de las subfranjas se cubren todas las aristas con un rectángulo de índices de lados $O(t)$, filas de origen desde $\lfloor1-v't\rfloor$ hasta $\lceil\zeta t-u't\rceil+1$ y destinos desde $1$ hasta $\lfloor\zeta t\rfloor+1$. Todos los desplazamientos divididos por $t$ quedan en un compacto interior. La probabilidad de falta de algún acceso es $\le Ct^2 e^{-dt}$. En el éxito la suma de los indicadores está acotada por la suma de los $D_{iy}$ en todo el rectángulo de aristas, que telescopa a cuatro premios de las esquinas. Su esperanza sobre ese suceso cuesta $O(t)$ por (Cam). En el fallo se usa la cota determinista $C t^2$ para los indicadores sumados. Dividir por el número de destinos y aplicar traslación da (AristasMedia). La demostración no divide por una variación de pendiente de la forma.

Para enteros $R\ge1$ definimos
$$
       a_{ky}=\mathbf1_{\{\exists i\in[k,k+R-1]:b_{iy}=1\}},
          \qquad M_k=\sum_y a_{ky}.
$$
Son variables de los relojes de la losa solamente y
$$
                  \mathbb E M_0=\mathbb E\sum_k a_{k0}\le C R .
 \tag{Cercanas}
$$

Sea $q_k^y$ la probabilidad condicional en esos relojes de que $I_y=k<I_{y+1}$, la diferencia sea a lo sumo $R$, y se cumplan las siguientes condiciones. En todas las filas de origen entre los dos antepasados, inclusive, hay acceso a ambos destinos y se tiene $ut\le y-i\le vt$. La exclusión de estas últimas condiciones en el cálculo de $\lambda(t)$ cuesta $Ce^{-d t^{1/4}}$ para $t$ grande, por (OrigenLog) a dos destinos con una separación prefijada pequeña y la unión sobre posibles orígenes para el acceso. La exclusión de la diferencia $>R$ cuesta $\le1/R$ porque $\mathbb E(I_{y+1}-I_y)=1$ por traslación, monotonía e integrabilidad por el cono. Tenemos
$$
 \lambda(t)\le \mathbb E\sum_k q_k^0+1/R+Ce^{-dt^{1/4}},\quad
 0\le q_k^y\le a_{ky}p_k^y,\quad
                         \sum_y q_k^y\le 1 .
 \tag{Perder}
$$
En efecto si los orígenes son $k<l$, al comparar las dos opciones una desigualdad es estricta por el desempate, en $y+1$ para la elección del mínimo y en $y$ para la del máximo. Al sumar se cancelan las alturas de entrada y se obtiene $\sum_{i=k}^{l-1}D_{iy}\ge1$. Así $a_{ky}=1$ y se usa (Asignar). Para la última desigualdad, en una sola realización $k$ se pierde a lo sumo una vez al avanzar en la lista de destinos. Se puede condicionar toda la lista a la vez. Esta desigualdad se refiere a las probabilidades de transición $q$, mientras que el control de energía se refiere a los costos $p$.

### 3. Promedio en los destinos

Tomamos $B,L$ enteros positivos. Por traslación y (Perder),
$$
   \mathbb E\sum_k q_k^0\mathbf1_{\{M_k>B\}}
     =\mathbb E\sum_y q_0^y\mathbf1_{\{M_0>B\}}\le CR/B .
$$
En el complemento usamos $a_{k0}p_k^0$, sustituyendo $p_k^0$ por $L^{-1}\sum_{l=1}^L p_k^l$. El resultado de la sustitución es a lo sumo
$$
 \begin{aligned}
 \frac1L\sum_{l=1}^L
 \mathbb E\sum_k\mathbf1_{\{M_k\le B\}}a_{k0}p_k^l
      &=\frac1L\mathbb E\sum_k\mathbf1_{\{M_k\le B\}}
                                   p_k^0\sum_{l=1}^L a_{k,-l}\\
      &\le jB/L .
 \end{aligned}
$$
El error en esa sustitución se acota por Cauchy–Schwarz, (Cercanas) y la triangular para las diferencias consecutivas en la norma cuadrática con integración sobre los relojes y suma en $k$. Es a lo sumo
$$
       \frac{(CR)^{1/2}}{L}\sum_{l=1}^L
            \left(\mathbb E\sum_k |p_k^0-p_k^l|^2\right)^{1/2}
                 \le C\sqrt R\,L\sqrt{E(t)} .
$$
No se requiere independencia entre la detección de una arista y las respuestas de la martingala. Tomando $B=R^2$, $L=R^3$ queda
$$
                \lambda(t)\le C/R+C R^{7/2}\sqrt{E(t)}
                                      +C e^{-d t^{1/4}}.
$$
Promediamos en $[T/2,T]$ por (EnergiaVecinos) y monotonía de $\lambda$. Elegir $R=\lceil T^{1/9}\rceil$ prueba (DensidadLibre).

### 4. Extinción de una inserción

Añadimos una marca en la fila cero a tiempo cero, en el equilibrio ordinario. Sea $M(t)$ el máximo sobre las filas del incremento en las alturas a tiempo $t$ (símbolo distinto del conteo $M_k$). Entonces
$$
                            \mathbb E M(t)\le C(1+t)^{-1/12}.
 \tag{ExtincionLibre}
$$
Verificamos la deducción de [extinción de marca, §1](../extincion_marca.md). Este máximo es no creciente por el acoplamiento y está acotado por la amplitud inicial. Para $t\ge3$, $u=t-1$, promediamos el tiempo de inserción en $[-1,0]$ con lectura en $u$. Por monotonía y Mecke la media en el enunciado es a lo sumo la media de la suma, sobre las marcas reales de la fila cero de esa unidad, de la pérdida máxima al retirar cada una. Si hay pérdida positiva, todo óptimo ordinario hacia algún destino de tiempo $u$ cobra la marca, porque de otro modo quedaría un camino con el mismo premio al retirarla. En particular el del desempate mínimo pasa por alguna fila entre $0$ y $\lceil\log t\rceil$ al tiempo cero, salvo que el cono de avance desde la fila cero a tiempo $-1$ supere esa longitud antes de cero. Esto último cuesta menos que toda potencia de $t^{-1}$ por la cola de Poisson. Se usa entonces (DensidadLibre) a cada origen posible en el corte cero y la unión, sin condicionar en el recorrido. La probabilidad total es $\le C(1+\log t)t^{-1/9}$. La suma de las amplitudes en la fila durante la unidad tiene décima norma acotada por Cauchy–Schwarz, Mecke, el conteo de Poisson y (GradExp) al orden veinte. Hölder da (ExtincionLibre).

<a id="capitulo-66"></a>

## 66 · Actividad en dos bloques y una primera cota de potencia para el perfil

[Nota original](forma/dos_bloques.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), localmente uniforme para $r<r_*$.** En el equilibrio ordinario, ponemos $T_i=\eta_i-r$, $f_i=1+\eta_i^+$, $v=v(r)$, $c=v'(r)$, $M=\mathbb E f_0^2$ y $S_n=\sum_{i=1}^n\eta_i$. Demostramos
$$
             \boxed{\quad \operatorname{Var} S_n\le
                      C n^{3/2}\log^{3/2}(2+n).\quad}
 \tag{BloquesLibres}
$$
El argumento usa [densidad](#capitulo-65), [encaje](#capitulo-63) y [control inicial](#capitulo-61). Adapta las secciones 79 y 80 de la [prueba del Objetivo 1](../prueba_objetivo.md). El cambio es que no se intenta retirar la inserción inicial en una sola covarianza. La combinación con pesos de suma cero permite retirarla con un primer momento del costo de inserción y sin una tasa previa para el perfil.

### 1. Covarianza a corte finito

Sean $a_j=\operatorname{Cov}(f_0,\eta_j)$, $C_m=\sum_{j=1}^m a_j$, $Q_m=S_m-mr$. Para $T\ge2$ escribimos $A_i^y$ para la ganancia en el destino $(y,0)$ de una inserción en $(i,-T)$ y $L_y=\sum_i A_i^y$. Condicionando en los relojes entre el corte y el destino se tiene $\mathbb E L_y=v$ por (Asignar). Mostramos que
$$
       \big|C_m-\mathbb E[Q_m L_0]\big|\le C\log^3(2+T)
                 \qquad (1\le m\le T).
 \tag{RestoLibre}
$$

Para precisar las dependencias, se usa la identidad de [predicción del bit, §8](../prediccion_bit.md) sólo en $[-T,0]$, con destinos $F=h_0(0)$ y $G=h_m(0)$. Usando las variables de esa identidad en cada tiempo $u$, con $x=A_{i+1}^0-A_i^0$, $y=A_{i+1}^m-A_i^m$ y $d,e$ las ganancias adicionales de las inserciones en orden $i,i+1$ respecto del orden opuesto,
$$
 \begin{split}
 C_m+M/2&=\int_{-T}^0\mathbb E\sum_i I_i(u)\,du+\mathbb E[Q_m L_0-P_{-T}],\\
 I_i(u)&=\int_0^{(e-d)^+}\min(x^-,y^-+z)\,dz,\\
 P_{-T}&=\sum_i\Psi(A_i^0,A_i^m),\qquad
           \Psi(a,b)=\tfrac12(b^2-a^2)-\tfrac12((b-a)^+)^2 .
 \end{split}
 \tag{DeslizarFinito}
$$
Aquí los $A$ se evalúan a $u$ en el integrando y a $-T$ en el potencial de borde. Verificamos el signo. Al intercambiar la marca de prueba con una marca vecina por Mecke, el cambio medio por arista de $Q_m L_0$ es $d(y-x)$ en la configuración sin la marca real. El del potencial es
$$
   \Psi(x^++d,y^++e)-\Psi(x^+,y^+)
       -\Psi(x^-+d,y^-+e)+\Psi(x^-,y^-).
$$
Si $e>d$ se tiene $x\le0$ porque la preponderancia estricta de la fila derecha fuerza $d$ máximo. Si $e<d$ se tiene $y=0$ por esa misma propiedad y por (Orden) de [poisson](#capitulo-56) para el signo negativo de $y$, válido también a tiempos terminales iguales. Sustituyendo y usando la primitiva de la parte positiva, la diferencia de los cambios es $I_i$. En el tiempo terminal el potencial sólo tiene el valor $-f_0^2/2$. En todo corte acotado se integran las variaciones absolutas por (GradExp), Cauchy–Schwarz y el cono factorial con hasta dos avances adicionales gratuitos. Esto justifica (DeslizarFinito) sin (CU).

Recordamos la cota de la integral de [Objetivo 1, §§79.2–79.4](../prueba_objetivo.md). Se tiene $0\le I_i\le f_i^2$ con $f_i$ leído justo antes de $u$. Cuando $I_i>0$, al añadir las dos marcas en $i,i+1$ la segunda causa un salto del máximo izquierdo estricto de §79.2. Para comprobarlo se anclan las alturas al comienzo y se llaman $B_k^F,B_k^G$ a los premios futuros sin altura inicial. Con $H_i=1+\max(h_i,h_{i-1})$, los nuevos valores terminales son
$$
              F'=H_i+B_i^F+d,\qquad G'=1+H_i+B_{i+1}^G .
$$
En efecto se tiene $x<0$ y $e>d$. Después de la segunda marca, $i$ satisface $B_i^G<B_i^F+G'-F'$ porque $H_i+B_i^G\le G'-e$, y su puntaje hacia $F$ es $F'-d>F$. Antes de esa marca hay igualdad en la comparación de premios porque los de $i$ son $B_i^F+d$ y $1+B_{i+1}^G$. La fila $i+1$ no satisface la desigualdad estricta en ninguno de esos dos cortes y los demás puntajes hacia $F$ son a lo sumo $F$. El máximo sobre el lado estricto es no decreciente al mover el corte, pues seguir una continuación óptima a $F$ no permite perder la desigualdad estricta (de lo contrario se usa la continuación a $G$). Con $f_i\le b$ el salto alcanza al menos $F'-d\ge F'-b$. Por integralidad hay a lo sumo $b+1$ saltos así a lo largo de todo el tiempo para los dos destinos en una misma realización. El nivel se calcula con la diferencia terminal de esa realización.

Anclamos el perfil antes de $-T-1$ para no usar en el ancla las marcas intervenidas. Para convertir las dos marcas coincidentes en un par real exigimos que en la unidad anterior haya a lo sumo $b$ marcas en el conjunto de antecesores de $(i,u)$ por cadenas de filas a distancia a lo sumo uno y tiempos crecientes. Se contraen sus tiempos por el factor $1-1/(b+1)$ anclado al principio de esa unidad. Se conserva el orden entre filas iguales o vecinas, pues toda marca anterior vecina a una movida también se movería. El conjunto es recuperable, y el costo de densidad es a lo sumo $(1-1/(b+1))^{-b}\le\mathrm e$ en los símplices de las listas de Poisson. La decisión con corte de $b$ antecesoras usa sólo $2b+3$ filas. Se puede ubicar la marca de $i$ uniformemente en el hueco final de longitud $1/(b+1)$ sin cambiar el resultado. Al usar Mecke para el par hay una sola primera marca posible por cada segunda, la última anterior de $i$. La integral del indicador en estas restricciones es por tanto a lo sumo $\mathrm e(b+1)^2$. Además el salto del máximo atraviesa al menos $x^-$ niveles entre $F'-2b$ y $F'$ pues $x^-\le H_i+B_i^F-F\le f_i$. Como $I_i\le b x^-$, se pueden contar esos niveles una sola vez, dando $\mathrm e b(b+1)(2b+1)$ para la integral ponderada.

La cola del número de antecesoras es $\le C e^{-d b}$ por la unión sobre cadenas de longitud $\lfloor b/10\rfloor$ de costo $3^{\lfloor b/10\rfloor}/\lfloor b/10\rfloor!$ y, si faltan, el conteo total en una banda de radio $\lfloor b/10\rfloor+1$. Para $f_i$ se usa (GradExp). En las filas $-4T\le i\le0$ se paga $C(1+T)^2 e^{-d'b}$ por Cauchy–Schwarz. A la izquierda de esas filas se necesita acceso desde $i$ a $F$, por lo que basta la cola factorial, y a la derecha $x<0$ es imposible. Elegir $b=\lceil C_1\log(2+T)\rceil$ da una cota $C\log^3(2+T)$ para toda la integral.

Para $P_{-T}$, en los dos conos de origen de los destinos se acota $|\Psi(a,b)|$ por $C(a+b)$ por la máxima amplitud de inserción de esas filas. Ésta es a lo sumo $C_2\log(2+T)$ salvo una probabilidad menor que cualquier potencia de $T^{-1}$ prefijada, eligiendo $C_2$ grande por (GradExp), la unión en $[-4T,4T]$ y los conos de Poisson. Para todo $q\ge1$ fijo,
$$
                 \|L_y\|_q\le C_q(1+T).
 \tag{Crudo}
$$
En efecto las respuestas están acotadas por los $f_i$ del corte y se suman únicamente sobre las filas con acceso, que se determinan por los relojes posteriores independientes. Se condiciona en esos relojes y se usa la triangular. Así la excepción anterior cuesta $O(1)$ por Hölder usando también $|P_{-T}|\le C(L_0+L_m)^2$, y en el resto basta $\mathbb E(L_0+L_m)=2v$. Esto da (RestoLibre).

### 2. Cancelación del término de entrada

Para las dos mitades sea
$$
 w_i=\mathbf1_{\{1\le i\le n\}}-\mathbf1_{\{n<i\le2n\}},\qquad
              Y=\sum_i w_i T_i,\qquad X=\sum_i w_i(f_i-v).
$$
Se cumple
$$
                         |\mathbb E XY|\le C n\log^3(2+n).
 \tag{ActividadDos}
$$
En efecto $a_j=a_{1-j}$ para $j\ge2$ por estacionariedad aplicada a $\eta_0\eta_j$, que da $a_{j+1}-a_j+a_{1-j}-a_{-j}=0$. La constante de esa diferencia vale cero por ergodicidad espacial, incluso sólo promediando en $j$ si se usa la densidad determinista. Para ser precisos, ambos promedios de $a_j$ y de $a_{1-j}$ tienden a cero por el teorema ergódico en segunda media y (GradExp). Además $a_0-a_1=M$ por estacionariedad de $\eta_0^2$. Las compensaciones son legítimas por los momentos locales. Con $\Gamma(l)=\sum_i w_i w_{i+l}$, $b_j=\Gamma(j)+\Gamma(j-1)$ para $j\ge1$, queda
$$
   \mathbb E XY=M\Gamma(0)+\sum_{j=1}^{2n} b_j a_j,\qquad
   \sum_{j\ge1} b_j=\left(\sum_i w_i\right)^2=0 .
$$
Se tiene $\sum|b_j|\le C n^2$ y $\sum_{j\ge1}|b_j-b_{j+1}|\le C n$ porque la variación total de $w$ es cuatro. En (RestoLibre) tomamos $T=(2+n)^{200}$. Por suma por partes basta acotar
$$
                    \mathbb E\left[L_0\sum_j b_j T_j\right].
$$
Tomemos $m=(2+n)^5$ y promediemos por traslación, reemplazando en la media $L_y$ por $L_0$ para $1\le y\le m$. Para controlar esta operación,
$$
                    \mathbb E|L_y-L_0|\le C y T^{-1/12}.
$$
En efecto, por traslación de cada marca al origen se acota para destinos vecinos por la esperanza de la variación total en el espacio de la respuesta a una marca. Cada nivel entero positivo de esa respuesta es un intervalo acaso vacío, ya que cada punto actualizado conserva su indicadora de nivel o copia la de su vecino izquierdo. Su soporte es finito por el cono y la variación total es dos veces el máximo. Se usa (ExtincionLibre) y se telescopa.

Excepto con probabilidad $\le C T^{-20}$ se tiene $|T_j|\le C'\log T$ en la ventana de las sumas trasladadas por (GradExp). En la excepción usamos (Crudo), Hölder y las cuartas normas de $T_j$ para pagar $O(n^2 T^{-9})$ en el promedio. El cambio en el resto cuesta a lo sumo $C n^2(\log T)m T^{-1/12}$. Con el peso fijo $L_0$, la media de las sumas es
$$
              \sum_j b_j\,\frac1m\sum_{y=1}^m(T_{j+y}-T_y)
$$
por la cancelación exacta. En el suceso controlado su módulo es a lo sumo $C n^3\log T/m$ por los dos bordes. Basta multiplicar por $L_0$ y usar su media $v$. Todos estos costos son acotados. Esto demuestra (ActividadDos) sin necesidad de una norma uniforme de orden superior del peso.

### 3. Evolución a tiempo de orden $n$

Para $0\le t\le n$ ponemos
$$
                    D(t)=\int_0^t(X(u)-cY(u))\,du .
$$
Se tiene
$$
 \sup_{0\le t\le n}\mathbb E|D(t)|\le C n^{3/2}\sqrt{\log(2+n)},
 \qquad \sup_{0\le t\le n}\|D(t)\|_2\le C n^2 .
 \tag{PrimitivaInicial}
$$
La segunda es inmediata por (GradExp). Para la primera, sean $k(t)=\lfloor ct\rfloor$ y $Z_i(t)=h_i(t)-h_{i-k(t)}(0)-tv+rk(t)$. Se tiene $\mathbb E Z_i(t)=0$ y
$$
            \mathbb E |Z_i(t)|\le C\sqrt{(1+t)\log(2+t)} .
$$
Como en (CaraEquilibrio) de [concavidad](#capitulo-60) basta la parte negativa y se usa [ControlInicial](#capitulo-61) para la semilla, la independencia del fallo de acceso y el perfil, y la regularidad local de $g$. Para tiempos acotados basta el primer momento de la corriente. Se cumplen
$$
 J_i(t)-vt=\sum_{l=0}^{k(t)-1} T_{i-l}(0)+Z_i(t),\qquad
 T_i(t)=T_{i-k(t)}(0)+Z_{i-1}(t)-Z_i(t) .
$$
En la integral de $X$ el reemplazo por las corrientes centradas ponderadas cuesta en segunda norma $O(\sqrt{nt})$ por compensación de las marcas, sin variación conjunta entre filas distintas. La primera identidad deja por los $Z$ un error en primera norma de orden $n\sqrt{(1+t)\log(2+t)}$. En la integral de $cY$ se usa la segunda identidad y suma por partes. El error de los $Z$ por unidad de tiempo cuesta en primera norma $C\sqrt{(1+t)\log(2+t)}$ por la variación de $w$. El término restante es la misma suma ponderada de los $T_{i-l}(0)$ más una fracción de un paso de primera norma $O(n)$. Esto prueba (PrimitivaInicial).

Por el producto de $D(t)Y(t)$ y estacionariedad,
$$
 n\mathbb E[(X-cY)Y]
      =\mathbb E[D(n)Y(n)]-\int_0^n\mathbb E[D(t)\mathcal L Y(t)]\,dt,
 \qquad \mathcal L Y=\sum_i(w_{i+1}-w_i)(f_i-v) .
$$
La martingala compensada tiene integral de media cero por los momentos locales y la variación finita de $D$ a $n$ fijo. Por (GradExp) y Jensen las variables $Y/n$ y $\mathcal L Y$ tienen colas exponenciales uniformes. Truncándolas a $C_3\log(2+n)$ y usando (PrimitivaInicial) en primera norma y en la excepción en segunda norma, obtenemos
$$
          |\mathbb E[(X-cY)Y]|\le C n^{3/2}\log^{3/2}(2+n).
$$
Por (ActividadDos) y $c$ separado de cero se cumple la misma cota para $\mathbb E Y^2$.

Finalmente $V_n=\operatorname{Var}S_n$ verifica $\mathbb E Y^2=4V_n-V_{2n}$. Se tiene $V_m/m^2\to0$ a cada pendiente por densidad determinista y (GradExp). Por telescopía
$$
       V_n/n^2=\sum_{k=0}^\infty
             \frac{4V_{2^k n}-V_{2^{k+1}n}}{4(2^k n)^2} .
$$
La cota de $\mathbb E Y^2$ da (BloquesLibres) al sumar, con constantes uniformes pese a que el límite del telescopio sólo se usó puntualmente.

<a id="capitulo-67"></a>

## 67 · Antepasado común y adelantamientos

[Nota original](forma/adelantar.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), para pendientes en un compacto de $(-\infty,r_*)$.** La identidad de [A, §4](../../notas/A/OSBD_integrabilidad_bulk.md) mide la diferencia de velocidades de dos especies de discrepancias por la intensidad de sus adelantamientos. La usamos en sentido cuantitativo. Si los destinos de una ventana tienen el mismo antepasado en el equilibrio intermedio, cada par bien ordenado en la ventana final debió adelantarse después de aquel corte. Esto permite pagar un tiempo polinómico por los encuentros, sin imponer una palabra de relojes de probabilidad exponencialmente pequeña.

### 1. Etiquetas

Sean $\rho_1<\rho_2<\rho_3$ y $\alpha=\rho_2-\rho_1$, $\beta=\rho_3-\rho_2$. Usamos la ley conjunta estacionaria ordenada con relojes comunes de los tres equilibrios de [límite de colas §1](#capitulo-57). Se obtiene simultáneamente por promedios desde el producto y luego se extiende al tiempo bilateral. Sean $a_i=\eta_i^2-\eta_i^1$, $b_i=\eta_i^3-\eta_i^2$, y $A_i,B_i$ sus partes transferidas en una marca, calculadas con las mismas diferencias de $f$. Se tiene
$$
        0\le A_i\le a_i,\qquad 0\le B_i\le b_i,\qquad
                         A_i>0\Longrightarrow B_i=b_i .
$$
La última propiedad se debe a $\eta_i^2>0$ cuando $A_i>0$. En un sitio se ponen las unidades $b$ delante de las $a$, por clase en orden de llegada, y se mueven primero las de delante. Una unidad $a$ no puede adelantar a una $b$ y una $b$ pasa a las $a$ presentes en su sitio de llegada. No hay doble conteo de un mismo par. En la marca en $i$ se cuentan así $B_i a_{i+1}$ adelantamientos.


En una losa se usan anclas al principio, fijas para todo el cálculo, y se ponen
$$
               K_i^a=h_i^1-h_i^2,\qquad K_i^b=h_i^2-h_i^3 .
$$
Se toman alturas enteras. A cada instante las etiquetas de clase $a$ del sitio $i$ son los enteros de $(K_{i-1}^a,K_i^a]$ y análogamente para $b$. La actualización disminuye las dos fronteras de $i$ en $A_i,B_i$ respectivamente, mandando los números mayores a $i+1$. Las densidades positivas aseguran que se representan todas las etiquetas simultáneamente durante el intervalo. Basta comprobarlo en sus dos extremos y usar la monotonía en tiempo de las fronteras.

Con $u_a=(v(\rho_2)-v(\rho_1))/\alpha$, $u_b=(v(\rho_3)-v(\rho_2))/\beta$,
$$
                    \mathbb E B_0 a_1=\alpha\beta(u_b-u_a).
 \tag{FlujoPares}
$$
Verificamos el conteo de [A]. En la caja de llegadas $1,\ldots,N$ en tiempos $(0,N]$ anclamos todas las alturas en cero al inicio. En coordenadas divididas por $N$ las fronteras de etiquetas convergen uniformemente en probabilidad sobre compactos a $\alpha(x-u_a t),\beta(x-u_b t)$ respectivamente. En cada punto esto es la ley espacial de los gradientes más la ley de grandes números temporal de las corrientes en cero de [A, §3.1], esta última consecuencia de comparar con la recta dentro del cono usando la densidad espacial determinista. La uniformidad sigue por las dos monotonías y una malla finita. Por inversión las posiciones de las etiquetas $k,l$ con $|k|,|l|\le C N$, divididas por $N$, están uniformemente a distancia $o_{\mathbb P}(1)$ de $k/(\alpha N)+u_a t,l/(\beta N)+u_b t$, usando una caja espacial suficientemente grande de antemano.

Por [concavidad](#capitulo-60), $u_b>u_a$. El par $(k/(\alpha N),l/(\beta N))$ de cada adelantamiento contado está a distancia $o_{\mathbb P}(1)$ de la imagen de $[0,1]^2$ por $(x,t)\mapsto(x-u_a t,x-u_b t)$, simultáneamente para todos, pues las etiquetas que pasan por la caja son $O_{\mathbb P}(N)$ en módulo por las fronteras. Recíprocamente para un punto de la malla en la imagen de $[\delta,1-\delta]^2$ hay cambio de orden entre $t-\epsilon$ y $t+\epsilon$ dentro de la ventana de llegadas con probabilidad tendiente a uno simultáneamente, por la aproximación uniforme de las posiciones. Basta $\epsilon>0$ fijo suficientemente pequeño según $\delta$, y las posiciones son no decrecientes. Se suma el área del paralelogramo dejando $\delta\downarrow0$. El número dividido por $N^2$ converge en probabilidad a $\alpha\beta(u_b-u_a)$. Las cuentas en celdas unitarias tienen segundo momento finito por (GradExp), Mecke y Cauchy–Schwarz con el número de marcas. Por la triangular las medias son uniformemente integrables. Compensando se obtiene (FlujoPares).

### 2. Desigualdad a tiempo finito

En el intervalo $[-T,0]$, supongamos que dos destinos $L<R$ al tiempo final tienen un mismo antepasado óptimo $z$ en el corte inicial, en el equilibrio de $\rho_2$. No se exige que los dos caminos posteriores a $z$ estén relacionados. Entonces
$$
            K_L^a(0)\ge K_z^a(-T),\qquad
            K_R^b(0)\le K_z^b(-T).
 \tag{BarrerasPares}
$$
En efecto en el primer camino el premio más la entrada da la altura exacta para el perfil intermedio, y es un minorante para la altura del primero. En el segundo camino la misma comparación con el tercer perfil invierte la desigualdad por el orden de la resta. Por las etiquetas, **cada** $a$ presente al final en $(L,R]$ estaba estrictamente a la derecha de $z$ al comienzo. Cada $b$ en el mismo intervalo estaba en $z$ o a su izquierda. Por lo tanto, toda pareja en la que la $b$ termina a la derecha de la $a$ ha tenido un adelantamiento en la losa. También es suficiente un empate final de sitio, aunque no lo usaremos.

Escribimos $a(I)=\sum_{i\in I}a_i(0)$ y lo mismo para $b$. Si $\mathcal H$ es el suceso de antepasado común entre $0$ y $2n$ a tiempo $-T$, tenemos
$$
       \mathbb E[\mathbf1_{\mathcal H}\,a((0,n])\, b((n,2n])]
                         \le n T\,\alpha\beta (u_b-u_a).
 \tag{ParesVentana}
$$
Para verlo asignamos cada adelantamiento de la losa a la fila de llegada de su unidad $a$ al **tiempo final**. La intensidad media por fila es la misma que al asignar a la fila del adelantamiento. En efecto por traslación, la suma sobre filas de partida de las medias de la masa enviada a una fila fija es la suma sobre destinos de la masa media enviada desde una fila fija. El seguimiento de las unidades por orden dentro de cada clase conmuta con traslaciones, aunque la numeración tenga un ancla. Se aplica Tonelli y (FlujoPares) por compensación. Así se pagan los adelantamientos con $a$ final en $(0,n]$ por el lado derecho de (ParesVentana), lo que basta por (BarrerasPares). En particular no aparece un costo por el diámetro de la región que pueden recorrer las parejas.

### 3. Módulo de potencia para el apoyo

Para toda terna en el compacto, si $h=\min(\alpha,\beta)\le1$, elegimos
$$
 n=\left\lceil C_0 h^{-4}\log^3(2/h)\right\rceil,\qquad
 T=C_1 n^9 .
$$
Por [BloquesLibres](#capitulo-66) y Chebyshev, con probabilidad al menos $3/4$ hay $\ge\alpha n/2$ unidades $a$ en la primera mitad y $\ge\beta n/2$ unidades $b$ en la segunda al tiempo final. En efecto se usan los cuatro bloques de gradientes de los tres perfiles a tolerancia $hn/4$. El fallo se acota por $C\log^{3/2}(2+n)/(h^2\sqrt n)$ y se elige primero $C_0$ grande. Por [DensidadLibre](#capitulo-65) para la pendiente intermedia, la unión sobre $2n$ pares vecinos da probabilidad $\ge3/4$ de $\mathcal H$ eligiendo $C_1$ grande. Por tanto
$$
               u_b-u_a\ge n/(8T)\ge
                    d\,h^{32}\log^{-24}(2/h).
 \tag{SeparaPot}
$$
En particular, tomando tres pendientes consecutivas de pasos iguales y usando convexidad entre los extremos, obtenemos en todo compacto de velocidades interiores
$$
                  \boxed{\quad |R(x)-R(y)|\le C |x-y|^{1/33},
                        \qquad R=-g'.\quad}
 \tag{PotenciaG}
$$
En efecto para $2h=R(y)-R(x)>0$ pequeño, $y-x\ge u_b-u_a\ge d' h^{33}$, y para distancias de pendiente separadas de cero basta continuidad y monotonía estricta en el compacto. Se puede reemplazar $1/33$ por cualquier exponente menor que $1/32$ ajustando la constante. La conclusión es una cota unilateral para la regularidad de la forma. No controla el cociente $(y-x)/(R(y)-R(x))$ por arriba.

<a id="capitulo-68"></a>

## 68 · Olvido en tiempo y separación espacial a una tasa de potencia

[Nota original](forma/acoplar.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Todos los parámetros de pendiente $r$ pertenecen a un compacto de $(-\infty,r_*)$. La ley es la estacionaria ordinaria, las filas de observación son deterministas. Las tasas aquí sirven para comparar con un test situado a distancia de una potencia arbitrariamente grande del tamaño de la ventana.

### 1. Olvido de un perfil independiente

Tomamos dos perfiles a tiempo cero de ley $\mu_r$, independientes entre sí e independientes de los relojes posteriores que usamos en común. Para $s\ge1$ se tiene
$$
          \mathbb P\{\eta_0^1(s)\ne\eta_0^2(s)\}
          \le\mathbb E|\eta_0^1(s)-\eta_0^2(s)|\le C s^{-1/60}.
 \tag{OlvidoLibre}
$$
La primera desigualdad es por integralidad. Por traslación la media del módulo es la de $m^{-1}\sum_{i=1}^m|\eta_i^1(s)-\eta_i^2(s)|$. Sea $m=\lceil s^{1/12}\rceil$. Por [DensidadLibre](#capitulo-65), salvo probabilidad $\le C m s^{-1/9}$ todos los destinos $0,\ldots,m$ tienen, para cada una de las dos entradas, el mismo antepasado en el desempate mínimo. Sean $u_1,u_2$ estos dos antepasados. En la ventana los perfiles finales son sendas constantes más las filas de la matriz de premios desde $u_1,u_2$. Por Monge, su diferencia es monótona en la ventana. En efecto, si $u_1\le u_2$ la resta del primer premio menos el segundo es no creciente en el destino, y todos los accesos necesarios están presentes. Por ello todos los gradientes de la discrepancia de alturas tienen un mismo signo y el promedio de módulos es el módulo de la diferencia de las dos sumas de gradientes dividido por $m$.

Pagamos este último en media por [BloquesLibres](#capitulo-66) y el fallo en segunda o mayor norma con [GradExp](#capitulo-63). Usando la cuarta norma en el fallo, el total es a lo sumo
$$
      C m^{-1/4}\log^{3/4}(2+m) + C(m s^{-1/9})^{3/4}
                \le C' s^{-1/60}.
$$
La conclusión también vale para entradas dependientes entre sí, con las mismas marginales y con independencia conjunta de los relojes posteriores. Puesto que la ley conjunta podría carecer de invariancia espacial, introducimos una tercera entrada independiente de ambas con los mismos relojes. Aplicamos la desigualdad triangular entre la primera y la tercera y entre la tercera y la segunda, dos pares con ley inicial producto.

### 2. Separar una fila del pasado a la izquierda

Sea $D$ un entero positivo grande, $0\le t\le D/10$. Anclamos a tiempo $-D/10$ y tomamos una copia independiente del perfil a ese tiempo. Usamos para ella los mismos relojes **sólo** en las filas estrictamente positivas y relojes frescos en las restantes, todo independiente de las entradas. Llamamos $\widehat f_D(t)$ a la actividad $1+\eta_D^+$ de esa copia. Es independiente del campo de alturas relativas en las filas no positivas durante $[0,t]$, porque en el primer proceso ese campo sólo usa su entrada y relojes en las filas no positivas. Además
$$
   \mathbb E\widehat f_D(t)=v(r),\qquad
   \mathbb P\{ f_D(t)\ne\widehat f_D(t)\}\le C D^{-1/60}.
 \tag{FilaLejana}
$$
En efecto se interpone la trayectoria con segunda entrada y todos los relojes comunes, usando (OlvidoLibre) a duración $t+D/10$ para la primera comparación. Para la segunda basta el cono de influencia desde $D,D-1$ hacia atrás, que llega a las filas no positivas con probabilidad exponencialmente pequeña por el costo de $D-1$ avances antes de $D/5$.

El mismo argumento con $t=0$ y unión da para un bloque de $m$ gradientes a distancia $D$ del semieje izquierdo una distancia en variación total $\le C m D^{-1/60}$ entre la ley conjunta y el producto. Es una estimación para el bloque discreto y no controla por sí sola dos intervalos de longitudes comparables a su separación.

<a id="capitulo-69"></a>

## 69 · Momentos de la corriente a partir de los contactos en tiempo

[Nota original](forma/momentos_tiempo.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), localmente uniforme para $r<r_*$.** Ponemos $j=v(r)$ y
$$
     Y=h_0(t)-h_0(0)-jt=J_0(t)-jt,\qquad L_t=\log(2+t)
$$
en el equilibrio ordinario $\mu_r$ de la recta. Probamos para todo $q\ge1$ fijo
$$
                  \boxed{\quad \|Y\|_q\le C_q\sqrt{1+t}\,L_t^{3/2}.\quad}
 \tag{TiempoLibre}
$$
La cota inferior de orden $\sqrt t$ para toda norma de orden al menos uno se obtuvo en [RuidoTemporal](#capitulo-57). Aquí adaptamos el intercambio de marcas de [contactos §3](manuscrito_equilibrio.md#capitulo-3) y el conteo de [Objetivo 1 §§79.2–79.4](../prueba_objetivo.md). Usamos el conteo con un peso arbitrario de la **misma** diferencia terminal en el ambiente transformado. Para evitar un costo de momentos de la suma de respuestas remotas usamos [FilaLejana](#capitulo-68).

### 1. El cálculo a horizonte polinómico

Fijado $p\ge2$ par, sea $\phi(y)=y^{p-1}$. Buscamos una cota de
$$
            \mathbb E[(f_0(t)-j)\phi(Y)],\qquad f_i=1+\eta_i^+ .
$$
Todos los momentos necesarios son finitos a tiempo fijo por [GradExp](#capitulo-63). Más precisamente,
$$
               \|Y\|_a\le C_a(1+t),\quad a\ge1 .
 \tag{TemporalCrudo}
$$
En una unidad se usa Hölder entre el conteo de la fila y la suma de potencias de las amplitudes, y Mecke para las marcas de esa suma. Por ejemplo, para la potencia $a$ basta la esperanza de la suma de $f^{2a}$ y un momento del conteo de orden $2a$. Se suman luego los intervalos unitarios en norma.

Tomemos $t>0$, $D=\lceil(2+t)^{1000(p+1)}\rceil$, $T=D^{100}$. Sean
$$
          F=h_0(t),\qquad G=h_0(0),\qquad R=h_D(t),\qquad h=(F,G,R).
$$
La altura se ancla antes de $-T-1$, con ley de gradientes estacionaria en el ancla y relojes futuros independientes. Para $-T\le u\le t$ se inserta una marca en la fila $i$ a tiempo $u$, escribiendo $A=h^i-h$ para sus efectos e imponiendo $A_G=0$ si $u>0$. Para $a=F,R$ ponemos
$$
 \begin{aligned}
 \mathcal P_a(h,A)
  &=\int_0^{A_a}\phi(F-G-jt+(A_F-w)^+-(A_G-w)^+)\,dw,\\
 K_a(u)&=\mathbb E\sum_i\mathcal P_a(h,h^i-h).
 \end{aligned}
$$
Las respuestas son no negativas y a lo sumo $f_i(u-)$ por contracción del máximo. En el tiempo terminal y al cruzar el tiempo cero,
$$
 \begin{aligned}
 K_F(t)&=\mathbb E\int_0^{f_0(t)}\phi(Y+w)\,dw,\qquad
 K_R(t)=\mathbb E[f_D(t)\phi(Y)],\\
 |K_a(0+)-K_a(0-)|&\le C_p\mathbb E[f_0(0)^2(|Y|+2f_0(0))^{p-2}] .
 \end{aligned}
$$
Al cruzar sólo cambia la respuesta hacia $G$, para $i=0$. Las afirmaciones en los extremos siguen por ausencia de marcas reales en tiempos dados y dominación por las sumas en los conos con uno o dos avances adicionales. Para precisar esta justificación, en cualquier unidad el supremo de la actividad de una fila se acota por $1+(h_{i-1}(s+1)-h_i(s))^+$ donde $s$ es el inicio. Tiene todos los momentos uniformes por (TemporalCrudo). Para los conos se suman las probabilidades de cadenas de avances prescritos en la duración total, omitiendo a lo sumo dos avances, y se aplica Hölder. Sirve también para la variación a horizonte fijo en §2.

Por (FilaLejana), (GradExp), (TemporalCrudo) y Hölder,
$$
     |K_R(t)-j\mathbb E\phi(Y)|
     \le C_p(1+t)^{p-1} D^{-1/120}\le C_p .
$$
Aquí se usan las cuartas normas de la diferencia de actividades y de $\phi(Y)$ y la raíz de la probabilidad de desacuerdo. Reemplazar $K_F(t)$ por $\mathbb E[f_0(t)\phi(Y)]$ cuesta a lo sumo la misma expresión que para el cruce temporal con $f_0(t)$ en lugar de $f_0(0)$. En ambas, truncando $f$ a $b=\lceil C_p'\log(2+T)\rceil$ con constante suficientemente grande, se paga en total
$$
              C_p\big(1+b^2(\mathbb E|Y|^{p-2}+b^{p-2})\big).
 \tag{BordesTiempo}
$$
En todo el cálculo $x^0=1$ también para $x=0$.

En el tiempo $-T$ la **diferencia** de los potenciales satisface
$$
                         |K_F(-T)-K_R(-T)|\le C_p .
 \tag{ComienzoTiempo}
$$
En efecto en cada $i$ sólo hay que integrar entre los dos extremos $A_F,A_R$. Por (ExtincionLibre) y la variación espacial de la respuesta, como en [dos bloques §2](#capitulo-66),
$$
                 \mathbb E\sum_i |A_F-A_R|\le C D (T+t)^{-1/12}.
$$
En el suceso donde todas las amplitudes del corte en los conos son $\le b$ y $|Y|\le C(1+t)b^2$ el costo queda acotado por $C_p ((1+t)b^2)^{p-1}D (T+t)^{-1/12}$. El fallo cuesta menos que $T^{-20p}$ en probabilidad aumentando $C_p'$. Para las filas del corte se usa la unión en $[-4(T+t),D]$, (GradExp) y la cola del cono. Para $Y$ se trunca el conteo en la fila cero a $C(1+t)b$ y cada amplitud de las marcas a $b$, por Chernoff y Mecke. El costo en el fallo es acotado por Hölder, ya que $\sum_i(A_F+A_R+A_G)$ tiene cada norma fija de orden a lo sumo $C_a(1+T+t)$ por (Crudo) de [dos bloques](#capitulo-66), y acota también cada amplitud de respuesta individual. Esto prueba (ComienzoTiempo).

### 2. El intercambio para dos tiempos

Fuera del cruce en cero, se aplica Mecke al mover la marca en tiempo creciente. Usamos $l=i+1$ y los superíndices en orden de aplicación. En el ambiente sin ninguna de las dos marcas de la cuenta escribimos
$$
    H=h^{li}=h^i\vee h^l,\quad U=H-h^i,\quad X=H-h^l,\quad d=h^{il}-H .
$$
Esto vale coordenada a coordenada también después del tiempo cero, con $U_G=X_G=d_G=0$ en ese tramo. Por (Arista) de [entrada de Poisson](#capitulo-56), ahora con todas las tasas iguales a uno, el cambio medio de $K_a$ se obtiene integrando en $u$ la suma en $i$ de las esperanzas de
$$
  \mathcal P_a(H-X,X)+\mathcal P_a(H,d)-\mathcal P_a(H-X,X+d).
 \tag{DosRutasTiempo}
$$
En detalle, las dos contribuciones antes de simplificar son la variación desde $U$ hasta $U+d$ con base $H-U$ y menos la variación desde $X$ hasta $X+d$ con base $H-X$. En el primer recorrido $U_k>0$ implica $d_k=(1+b_i'-b_l')^+$, donde $b_i',b_l'$ son las alturas de las filas tras sus marcas individuales. Es el mayor valor posible de $d$ y por ello se recorre primero $U$, luego $d$. Las integrales absolutas a horizonte fijo se justifican por los conos y momentos de §1.

Sea $m_i=f_i(u-)+f_l(u-)$. Todos los valores de los vectores intermedios están entre $h$ y $h+m_i$ coordenada a coordenada. Para una pareja ordenada de coordenadas cualesquiera ponemos
$$
               I_{ak}=\int_0^{(d_k-d_a)^+}\min(X_a,X_k+s)\,ds .
$$
Entonces el módulo de (DosRutasTiempo) se acota por
$$
            C_p(|Y|+2m_i)^{p-2}
                \sum_{k=F,G,\ k\ne a}(I_{ak}+I_{ka}) .
 \tag{AreasTiempo}
$$
En efecto a altura $H_a+z$ de la coordenada que paga, $-X_a<z<d_a$, las coordenadas $k$ de ambas rutas, descontando $H_k$, son
$$
 C_k(z)=\begin{cases}\max(-X_k,z),&z<0,\\
                     (d_k-d_a+z)^+,&z>0,\end{cases}
 \qquad
 A_k(z)=\max(-X_k,d_k-d_a+z).
$$
Si $d_k\ge d_a$, $A_k-C_k$ es no negativa y su integral es $I_{ak}$ por integrar $\mathbf1_{\{z+s>-X_k\}}$ para $z<0$ y $0<s<d_k-d_a$. Si $d_k<d_a$, integrando $C_k-A_k$ se obtiene $I_{ka}$. A cada $0<s<d_a-d_k$ las dos partes en $z<0$ y $z>0$ dan las longitudes con $z-s>-X_k$ en $(-X_a,0)$ y $-X_k<z-s<0$ en $(0,d_a)$ respectivamente. Suman $\min(X_k,X_a+s)$. Esto prueba (AreasTiempo), sin exigir que los destinos a tiempos distintos estén ordenados.

En $0<u<t$ las áreas con $G$ son cero. Para que haya área entre $R$ y $F$ se requieren accesos desde $i$ o $l$ a los dos destinos en la duración restante, pues hacen falta $X>0$ para uno y $d>0$ para el otro. En particular $i\le0$ y se necesitan al menos $D-i-1$ avances para el de la derecha. Como $D$ es grande frente a $1+t$, el costo integrado de (AreasTiempo) allí es $O_p(1)$ por (TemporalCrudo), (GradExp), $I_{ak}\le m_i^2$ y la cola de Poisson. Esta separación evita modificar la observación en cero al contraer tiempos positivos cercanos a ella.


### 3. Pagar el peso en el ambiente donde se cuentan los saltos

Para las parejas ordenadas distintas $a,k$ en $F,G,R$, afirmamos
$$
 \int_{-T}^0 \mathbb E\sum_i I_{ak}(|Y|+2m_i)^{p-2}\,du
       \le C_p\big(1+b^3(\mathbb E|Y|^{p-2}+b^{p-2})\big).
 \tag{PesoTiempo}
$$
El argumento vale en los dos órdenes. Truncamos $m_i$ y la cantidad de antecesoras de $(i,u)$ en la unidad pasada a $b$, con la definición de [dos bloques §1](#capitulo-66) que usa distancia de filas a lo sumo uno. Los fallos cuestan $O_p(1)$ por (GradExp), (TamanoPasado) de [Objetivo 1 §79.3](../prueba_objetivo.md), $I_{ak}\le m_i^2$, (TemporalCrudo), Hölder y unión integrada con $O((T+t+D)^2)$ de volumen. Fuera de $[-4(T+t+D),D]$ en la fila se usa la exigencia de acceso como antes.

Recordamos la propiedad decisiva del conteo, para verificar que se admiten distintos tiempos terminales. Sea $P_s^a(w)$ el premio futuro desde la fila $s$ en un corte $w$ hacia el destino $a$, y $h_a$ el valor terminal. En una misma realización definimos, hasta el menor tiempo de ambos destinos, el máximo
$$
 \mathcal M(w)=\max\{h_s(w)+P_s^a(w):\
  P_s^a(w)>-\infty,\quad P_s^k(w)<P_s^a(w)+h_k-h_a\}.
$$
Vale $-\infty$ en vacío. Es no decreciente en el corte. Siguiendo una continuación óptima a $a$, si se perdiese la desigualdad estricta se podría seguir esa misma porción hacia $k$ y la desigualdad habría fallado en el corte anterior. El puntaje sobre la continuación no baja. Este argumento considera sólo tramos anteriores a los dos tiempos.

Si $I_{ak}>0$, entonces $X_a>0$ y $d_k>d_a$. Al insertar las dos marcas en orden $i,l$ a tiempo $u$, los nuevos valores son
$$
   h_a'=b_i'+P_i^a+d_a,\qquad h_k'=1+b_i'+P_l^k,
$$
con premios del corte posterior. El máximo calculado con los nuevos valores salta en la segunda marca desde un valor $\le h_a$ hasta $h_a'-d_a$. En efecto, después de ella $b_i'+P_i^k\le h_k'-d_k<h_k'-d_a$, mientras que antes hay igualdad en la comparación de premios para $i$ ya que desde allí los dos futuros son $P_i^a+d_a$ y $1+P_l^k$. La fila $l$ no satisface la comparación estricta en ninguno de los dos cortes, porque $1+b_i'+P_l^a\le h_a'$ y el acceso desde $l$ cuesta el mismo paso en ambos premios al retroceder la marca. Las otras filas no superan el valor anterior $h_a$. Además $h_a'-d_a-h_a\ge X_a$. Se atraviesan al menos $X_a$ niveles enteros en $[h_a'-2b,h_a']$ y $I_{ak}\le b X_a$.

Para integrar, contraemos las antecesoras en $(u-1,u)$ con factor $1-1/(b+1)$ desde el inicio de la unidad. Como se comprobó en [dos bloques §1](#capitulo-66), se conserva el orden entre filas iguales o vecinas, la lista se recupera y el jacobiano inverso está acotado por $\mathrm e$. **Los tres destinos se leen después de la contracción**, que sin las nuevas marcas preserva sus valores. Ponemos la primera marca uniformemente en el hueco final de longitud $1/(b+1)$ en $i$, y la segunda en $l$ a tiempo $u$. La primera conmuta con todo lo que se encuentra en el hueco. En el nuevo ambiente se cumplen los cruces de niveles verificados y para la nueva variable $Y'$ se tiene $|Y'-Y|\le 2b$ por contracción de los máximos hacia los destinos. Por tanto se puede mayorar el peso por $C_p(|Y'|^{p-2}+b^{p-2})$ antes de retirar las restricciones auxiliares.

Por Mecke para pares reales, en una realización cada segunda marca admite como primera únicamente la última anterior de $i$. El número de niveles contados a lo largo de **todos** esos saltos es $\le2b+1$ pues se evalúa el mismo máximo con la misma diferencia terminal. El peso usa asimismo el mismo $Y'$ con ley ordinaria en la integral de Mecke. En consecuencia el costo truncado es a lo sumo
$$
       C_p\mathrm e\,b(b+1)(2b+1)
                       (\mathbb E|Y|^{p-2}+b^{p-2}),
$$
como se quería. No se condiciona la corriente en la presencia de un contacto.

### 4. Inducción de momentos

Como $b\le C_p L_t$, §§1–3 dan
$$
 \left|\mathbb E[(f_0(t)-j)Y^{p-1}]\right|
 \le C_p L_t^3\big(\mathbb E|Y|^{p-2}+L_t^{p-2}\big).
 \tag{ActividadTiempo}
$$
El generador de $Y$ da, para casi todo $t$,
$$
   \frac d{dt}\mathbb E Y^p
    =p\mathbb E[(f_0(t)-j)Y^{p-1}]
      +\sum_{a=2}^p\binom pa\mathbb E[f_0(t)^aY^{p-a}].
$$
En un tiempo determinista no hay marca y la versión predecible coincide casi seguramente. La fórmula integrada y la continuidad absoluta local siguen por compensación, (TemporalCrudo) y (GradExp). El resto en suma se acota por la esperanza de $C_p f_0^2(|Y|+f_0)^{p-2}$ y satisface (BordesTiempo). Empezando por $p=2$ e integrando sucesivamente se obtiene $\mathbb E Y^p\le C_p(1+t)^{p/2} L_t^{3p/2}$. La monotonía de las normas da (TiempoLibre). El exponente del logaritmo es el mismo para todos los órdenes fijos, aunque las constantes dependen del orden.

<a id="capitulo-70"></a>

## 70 · Sumas espaciales mediante la entrada temporal de un tándem

[Nota original](forma/momentos_espacio.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), con ley ordinaria $\mu_r$, uniforme en compactos de $r<r_*$.** Sean $S_n=\sum_{i=1}^n\eta_i(0)=h_0(0)-h_n(0)$ y $j=v(r)$, $c=v'(r)$. Entonces para $q\ge1$ fijo
$$
             \boxed{\quad
       \left\|\max_{0\le k\le n}|S_k-rk|\right\|_q
                    \le C_q\sqrt n\,\log^{3/2}(2+n),\quad n\ge1 .\quad}
 \tag{EspacioLibre}
$$
En particular $\operatorname{Var} S_n\le C n\log^3(2+n)$. Los mismos mayorantes sirven en cualquiera de las dos orientaciones sobre una ventana trasladada. Usamos la entrada del equilibrio, cuyo proceso de corriente no se supone de Poisson.

### 1. Un signo por un punto prescrito

Tomemos $t=n/c$. Cuando hay acceso,
$$
        S_n-rn\le h_0(0)-h_0(-t)-jt
                     +t g(c)-H_{-t,0}(0,n) .
$$
En efecto $h_n(0)$ se minora por la altura de partida más el premio, y $tg(c)=jt-rn$. El fallo de acceso tiene probabilidad exponencialmente pequeña por el cono de llegadas, ya que $c$ queda separado de uno. Se paga el término en fallo por $\|S_n-rn\|_{2q}\le C_q n$ de (GradExp) y Hölder. En el éxito usamos [TiempoLibre](#capitulo-69) por estacionariedad y [ControlInicial](#capitulo-61) con $H^+$, que coincide con $H$ en acceso. Esto prueba la cota de (EspacioLibre) para la parte positiva a $k=n$.

### 2. El otro signo por la primera llegada

Para $D$ entero grande fijo según el compacto, salvo probabilidad $\le C e^{-d n^{1/4}}$, todo camino óptimo desde el equilibrio a la fila $n$ a tiempo cero, leído al tiempo $-Dn$, parte de una fila estrictamente negativa. Se usa [OrigenLog](#capitulo-63) con $\delta$ fija menor que un cuarto de la velocidad mínima y $D(c-2\delta)>1$ con margen uniforme. Los $n$ acotados se cubren aumentando las constantes. Esto permite usar la comparación del tándem de [límite de colas §2](#capitulo-57) en horizonte finito.

En efecto, un óptimo de esa clase pasa de la fila cero a la uno en una marca a tiempo $-u$, $0\le u<Dn$. El puntaje anterior está acotado por $h_0(-u)$. Para $m=\lfloor u\rfloor+1$, el premio desde esa transición inclusive es a lo sumo $W_m^{(n)}(r)-rn$, donde se usa el máximo afín de duración $m$ hacia $(n,0)$ en los mismos relojes. Basta prolongar por permanencia en cero desde $-m$ hasta la marca y considerar el origen cero. La monotonicidad temporal de $h_0$ da
$$
 rn-S_n\le j+
   \max_{0\le l\le Dn}|h_0(-l)-h_0(0)+jl|
       +\max_{1\le m\le Dn}(W_m^{(n)}(r)-jm)^+ ,
 \tag{EntradaFinita}
$$
con máximos sobre enteros. No hace falta independencia entre los términos. En la excepción se usa la cota cruda como en §1.

Por (ControlInicial) y Chernoff, para $m\le Dn$ y $z\ge0$ se tiene
$$
   \mathbb P\{W_m^{(n)}(r)-jm>z\}
                 \le \exp\{-d\min(z^2/n,z)\}.
$$
Al hacer la unión e integrar, la norma $q$ del segundo máximo es $O_q(\sqrt{n\log(2+n)})$. El primero tiene norma a lo sumo $C_q\sqrt n\log^{3/2}(2+n)$ por (TiempoLibre) y el argumento diádico siguiente. Esto prueba ambos signos en el extremo.

### 3. Máximos

Para un proceso $Z_0=0$ sobre los enteros no negativos con
$$
       \|Z_{i+l}-Z_i\|_p\le C_p\sqrt l\,\log^{3/2}(2+l)
       \qquad (l\ge1)
$$
se toma $p>\max(2,q)$ y $N=2^s$ la primera potencia de dos mayor o igual a la longitud de observación. A nivel $k=0,\ldots,s$ el máximo de módulos de los $2^k$ incrementos entre nodos vecinos a distancia $N2^{-k}$ tiene norma $p$ a lo sumo $C_p\sqrt N\log^{3/2}(2+N)2^{-k(1/2-1/p)}$. Por expansión binaria, el máximo hasta $N$ se paga por la suma de esos máximos. La serie converge. Primero aplicamos esto al proceso temporal de (EntradaFinita), por estacionariedad de los incrementos y (TiempoLibre). Una vez demostrada la cota espacial en el extremo para todo orden fijo se aplica a las sumas espaciales, por traslación. Así se obtiene (EspacioLibre).

### 4. Un uso para las discrepancias

Por el acoplamiento estacionario ordenado de las pendientes $r,r+\delta$ en el compacto, si no hay una discrepancia en los primeros $n$ sitios, las dos sumas coinciden. Así, para todo $q\ge1$ fijo, con $J_\delta$ la posición de la primera discrepancia desde una fila ordinaria,
$$
 \mathbb P\{J_\delta>n\}\le
     \min\left(1,C_q\left(\frac{\log^{3/2}(2+n)}{\delta\sqrt n}\right)^q\right).
 \tag{VacioLibre}
$$
Por ejemplo, en la notación y bajo el muestreo de [I], para todo $p>0$ se tiene
$$
     \|J_\delta\|_p\le C_p\delta^{-2}\log^3(2+1/\delta)
                       \qquad(0<\delta\le1).
$$
Basta separar las longitudes por debajo de $n_0=\lceil\delta^{-2}\log^3(2+1/\delta)\rceil$ y en tramos $(2^k n_0,2^{k+1}n_0]$, donde la probabilidad se acota por $C_q(1+k)^{3q/2}2^{-kq/2}$, y elegir $q>\max(1,2p)$. Aquí no se usa (CU) y se conservan tres logaritmos en la longitud.

<a id="capitulo-71"></a>

## 71 · Coalescencia por proyección de un umbral entero

[Nota original](forma/umbral.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), localmente uniforme para $r<r_*$.** Para el equilibrio ordinario $\mu_r$ y los antepasados elegidos con uno de los dos desempates extremos comunes de [densidad](#capitulo-65), escribimos
$$
  \lambda_m(t)=\mathbb P\{I_0(t)\ne I_m(t)\}\qquad(m\ge1).
$$
Demostraremos
$$
 \begin{aligned}
 \lambda_m(t)&\le C\left(\frac{m^2\log^3(2+m)}{1+t}\right)^{1/3},\\
 \lambda_1(t)&\le C_\epsilon (1+t)^{-2/5+\epsilon}
                         \qquad(\epsilon>0).
 \end{aligned}
 \tag{Umbrales}
$$
La primera es particularmente útil para intervalos completos de destinos. La segunda mide el número medio de orígenes por unidad de longitud.

### 1. Una proyección sin cancelaciones

Sean $P_i,Q_i$ los premios desde $i$ en el corte $-s$ hacia $0,m$ en cero, respectivamente. Con la entrada $h$ del equilibrio en el corte, anclada allí, ponemos $F=\max(h_i+P_i)$, $G=\max(h_i+Q_i)$, $Z=F-G$. Esta última variable es $S_m$ a tiempo cero. En las filas con algún acceso, $d_i=P_i-Q_i$ está bien definido, permitiendo infinitos. Es no creciente en la lista de tales filas por intercambio de las continuaciones que se cruzan.

Para cada entero $l$ consideramos la martingala de proyección de $\mathbf1_{\{Z>l\}}$ en los relojes de $(-s,0]$, al crecer $s$. La versión continua a derecha incluye el corte $-s$ y la lista predecible usa $(-s,0]$. Coinciden casi seguramente para $s$ determinista. Sea $g_{il}$ el salto potencial al revelar una marca en $i$ antes de esos relojes. Es la esperanza sobre la entrada independiente del cambio del indicador si se actualiza $h_i$ al principio, pues el perfil en el nuevo corte sigue siendo estacionario. Para las filas sin acceso ponemos $g_{il}=0$. Por isometría,
$$
  E_l(s)=\mathbb E\sum_i g_{il}^2,\qquad
  \int_u^\infty E_l(s)\,ds\le
   R_l(u):=\mathbb E\operatorname{Var}
      (\mathbf1_{\{Z>l\}}\mid\text{relojes de }(-u,0]).
 \tag{EnergiaUmbral}
$$
En efecto la proyección se calcula exactamente promediando la entrada sobre las listas de premios actuales. Es constante entre los cambios de listas. En cada horizonte finito el número de filas con acceso se controla por los dos conos de Poisson y su media es integrable en tiempo. Los saltos son los de la suma compensada y la diferencia continua de variación finita de ambas martingalas se anula. Basta la isometría hasta un horizonte finito y luego tomar límite.

Para cada $i,l$ **la variación del indicador tiene signo fijo** bajo la integral en la entrada. Si $d_i>l$ sólo puede crecer, pues el nuevo término en $G$ al actualizar $h_i$ lleva en $F$ una opción que lo supera en más de $l$. Si $d_i\le l$ sólo puede bajar por la misma comparación en sentido contrario. Con el desempate mínimo, si $I_0=k<I_m=b$ y $Z=l$, entonces $d_k>l$ y $d_b\le l$. La primera es estricta ya que $k$ no realiza $G$. Al insertar una marca en $k$, $F$ aumenta al menos en uno y, si la opción nueva gana en $G$, sigue valiendo el signo estricto. Cambia pues el indicador. Para el desempate máximo tomamos $Z=l+1$. Se tiene $d_k>l$ y $d_b\le l$, pues ahora es estricta la comparación de $b$ en $F$. Actualizar $b$ aumenta $G$ al menos en uno y apaga el indicador.

En los dos casos, si $b-k\le R$ entero, la fila que se actualiza pertenece a una lista determinada por los relojes y $l$, de tamaño $\le R$. En efecto si coexisten los dos lados de $l$ en la lista de $d$, se usa para el mínimo el intervalo de $R$ enteros que termina en la última fila con $d_i>l$, y para el máximo el que empieza en la primera con $d_i\le l$. Si falta un lado se usa la lista vacía. Por el signo fijo, la probabilidad condicional de los cambios considerados en una fila está acotada por $|g_{il}|$. Al sumar las filas y usar Cauchy–Schwarz obtenemos el mayorante $\sqrt{R E_l(s)}$ para esa clase de cambios en probabilidad ordinaria.

Por traslación $\mathbb E(I_m-I_0)=m$ y $\lambda_m$ es no creciente por coalescencia de la regla. Promediando en $t/2\le s\le t$ resulta
$$
        \lambda_m(t)\le m/R+\sqrt{2R/t}\sum_{l\in\mathbb Z}\sqrt{R_l(t/2)} .
 \tag{BalanceUmbral}
$$
Aquí sólo se calcula el indicador en los niveles que corresponden al **valor exacto** de cada realización, y se ha sumado luego sobre los niveles.

### 2. El bloque y la mejora en un sitio

Por [EspacioLibre](#capitulo-70) y Markov a orden cuatro, con $b_m=\sqrt m\log^{3/2}(2+m)$,
$$
       R_l(u)\le\operatorname{Var}(\mathbf1_{\{Z>l\}})
                  \le C(1+|l-rm|/b_m)^{-4}.
$$
Así la suma de las raíces es $\le C b_m$. Para $t\ge m^2\log^3(2+m)$ elegimos $R=\lceil (m^2t/b_m^2)^{1/3}\rceil$, con ajuste de las constantes para tamaños pequeños. Esto da la primera cota de (Umbrales), y en el resto basta la cota uno.

Para $m=1$ acoplamos dos entradas independientes a antigüedad $s$ con los mismos relojes. Se tiene
$$
        \sum_l R_l(s)=\tfrac12\mathbb E|\eta_1^1(0)-\eta_1^2(0)| .
$$
Si $\lambda_1(s)\le C(1+s)^{-a}$ con $0<a\le1$, esta última esperanza es
$$
                    \le C_\epsilon(1+s)^{-a/2+\epsilon}.
 \tag{PartirCambios}
$$
En efecto en $1,\ldots,n$, $n=\lceil(1+s)^a\rceil$, separamos en segmentos por todo cambio de cualquiera de los dos antepasados en la lista de destinos $0,\ldots,n$. Los índices de gradiente que unen dos destinos a ambos lados de un cambio se dejan como intervalos de un sitio. Los restantes se agrupan en tramos consecutivos. La partición tiene tamaño $K$ con $\mathbb E K\le1+4n\lambda_1(s)$. En cada tramo sin cambios, por Monge como en [OlvidoLibre](#capitulo-68), los módulos de discrepancia se suman como módulo de la diferencia de las sumas. También en los tramos unitarios. Para las dos realizaciones y todos los intervalos $I$ de gradientes en $[1,n]$, la variable
$$
       B=\max_{a'=1,2,\ I}\frac{\big|S^{a'}(I)-r\,|I|\big|}{\sqrt{|I|}}
$$
donde el numerador significa el módulo de $S^{a'}(I)-r\,|I|$, tiene segunda norma $\le C_\epsilon n^\epsilon$ por unión en una norma grande y (EspacioLibre). Se consideran sólo intervalos no vacíos. La suma total de módulos está acotada por $2B\sqrt{nK}$. Se usa Cauchy–Schwarz y traslación y se divide por $n$, dando (PartirCambios).

Por (GradExp) tenemos también $R_l(s)\le C e^{-d|l|}$ a $m=1$. Cortando en $C'\log(2+s)$ y usando Cauchy–Schwarz con la suma de $R_l$ recién calculada,
$$
                \sum_l\sqrt{R_l(s)}\le C_\epsilon(1+s)^{-a/4+\epsilon}.
$$
En (BalanceUmbral) se toma $R=\lceil t^{(1+a/2)/3}\rceil$ para $t\ge1$. Se mejora el exponente a cualquiera menor que $(1+a/2)/3$. Desde $1/3$ se alcanza por iteración cualquiera menor que $2/5$, como se enunció.


### 3. Consecuencias

En (PartirCambios) obtenemos olvido de un sitio a orden $O_\epsilon(t^{-1/5+\epsilon})$. La prueba de (ExtincionLibre) en [densidad §4](#capitulo-65) da extinción en media a orden $O_\epsilon(t^{-2/5+\epsilon})$ al usar Hölder de orden arbitrariamente grande para las amplitudes de la unidad pasada. La unión sobre $O(1+\log t)$ orígenes se absorbe en la pérdida arbitraria.

Para las dos secantes de [adelantar](#capitulo-67), con $h=\min(\alpha,\beta)\le1$, fijamos ahora
$$
     n=\lceil C_0 h^{-2}\log^3(2/h)\rceil,\qquad
     T=C_1 n^2\log^3(2+n).
$$
Por (EspacioLibre) los cuatro bloques tienen las tolerancias de [adelantar §3](#capitulo-67) con probabilidad $\ge3/4$ para $C_0$ grande. Por (Umbrales) a $m=2n$ el antepasado es común con probabilidad $\ge3/4$ para $C_1$ grande. Luego (ParesVentana) da
$$
 u_b-u_a\ge \frac n{8T}\ge d\,h^2\log^{-6}(2/h).
 \tag{SecantesUmbral}
$$
En particular, para la aplicación inversa $R=-g'$ de $v'$ y $x,y$ en un compacto de $(0,1)$ se cumple
$$
                 |R(y)-R(x)|\le C_\epsilon |y-x|^{1/2-\epsilon}
                         \qquad(0<\epsilon<1/2).
 \tag{ApoyoUmbral}
$$
Basta tomar el punto medio entre las dos pendientes en (SecantesUmbral) y usar convexidad. Más precisamente, para $\delta=|y-x|>0$ resulta $|R(y)-R(x)|\le C\sqrt\delta\log^3(2/\delta)$. Si la semidiferencia de pendientes $h$ supera $\sqrt\delta$ se usa $\log(2/h)\le\log(2/\delta)$ en (SecantesUmbral), y por debajo es inmediato. Las separaciones que dan $h>1$ se absorben por compacidad y monotonía estricta. Esta mejora reemplaza el exponente menor que $1/32$ de (PotenciaG). El resultado sigue controlando sólo uno de los dos módulos de continuidad.

<a id="capitulo-72"></a>

## 72 · Una estimación exponencial para la martingala inversa a partir de una sola conexión

[Nota original](forma/oscilacion.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Se trabaja con $z$ en un compacto de $(-\infty,r_*)$ y $j_z=v(z)$. Se usarán precios adicionales, y las constantes serán uniformes en ese compacto. Sea $V_z(A)$ la media de $\max_i(A_i+h_i)$ en la ley ordinaria $\mu_z$, con $h_0=0$, para una lista determinista con soporte viable finito no vacío. Fuera del soporte el precio es $-\infty$. Para $A_s$ obtenido propagando los premios hacia el pasado por tiempo $s$, [UnDestino](#capitulo-58) da la martingala
$$
       M_s=V_z(A_s)-V_z(A)-j_zs ,
$$
cuyos saltos están entre cero y $j_z$. En esta nota la martingala se estima a la escala de la pérdida de **un solo desplazamiento**. La posibilidad de empezar en cualquier lista de soporte acotado en tamaño permite repetir la estimación tras tiempos de parada.

### 1. Trasladar el perfil de prueba

Sea $b$ grande, $m$ entero con $m/b$ en un compacto interior de $(0,1)$, y
$$
         B\ge 1+\|(b j_z-zm-H^+(b,m))^+\|_1 .
$$
Si la lista $A$ tiene a lo sumo $b^4$ términos finitos, entonces
$$
                         \mathbb E |M_b|\le C B .
 \tag{ListaDesplazada}
$$
En efecto escribamos $\xi$ para la altura de una entrada de ley $\mu_z$ independiente de los relojes. La cantidad $\max_i(A_i+\xi_{i-m})$ tiene media $V_z(A)+zm$ por traslación. Elegimos un índice $x$ del máximo por la entrada solamente. En el cálculo de $V_z(A_b)$ se puede usar el camino desde $x-m$ hasta $x$ en caso de acceso. Si falta, se usa la vertical en $x$, con premio no negativo y con altura de partida $\xi_x$. Condicionalmente en los relojes restamos el máximo trasladado y $bj_z-zm$, y por convexidad de la parte negativa resulta
$$
 \mathbb E M_b^-\le
    \mathbb E(bj_z-zm-H^+(b,m))^+
     +C e^{-d b}\left(b+\sum_{i:A_i>-\infty}
                                      \mathbb E|\xi_{i-m}-\xi_i|\right).
$$
El primer término usa que, dada la entrada, la ley de la conexión en $x$ es la de cualquier fila prescrita. El segundo usa la misma independencia para la probabilidad de falta de acceso y no supone que el gradiente en el índice elegido sea ordinario. Es acotado por los momentos de un sitio. El centrado da (ListaDesplazada).


### 2. Oscilación en varios tramos

Sea $T\ge b$ con $b\ge T^{2/3}$, y supongamos $A$ apoyada en un intervalo de a lo sumo $T^2$ filas. Para $0<L\le 3T$, $n=\lceil L/b\rceil$,
$$
     \mathbb P\{\sup_{s\le L}|M_s|>x B\sqrt n\}
        \le C e^{-d x}+C e^{-d T^2}
                   \qquad (x\ge0).
 \tag{OscilacionLista}
$$
Sin el segundo término, el argumento vale para la martingala detenida al salir del intervalo inicial ampliado en $\lceil T^2\rceil$ filas por lado. La salida antes de $3T$ tiene probabilidad $\le C e^{-dT^2}$, pues para mover el extremo izquierdo son necesarias esas llegadas en orden prescrito. El derecho no avanza.

Llamemos $\widetilde M$ a la martingala detenida. En cada tiempo de parada $\tau\le L$, la esperanza condicional del módulo del cambio hasta cualquier tiempo de parada entre $\tau$ y $\tau+b$ está acotada por $C B$. En efecto, si aún no se ha salido, se continúa **sin detener** durante $b$ desde la lista actual, cuyo tamaño es menor que $b^4$ para $T$ grande. Se usa la propiedad fuerte de Markov de los relojes y (ListaDesplazada), y se vuelve al tiempo de parada deseado, o a la salida si fue anterior, por Jensen condicional y muestreo opcional. La martingala es integrable en segunda media en cada horizonte acotado por la suma de cuadrados de sus saltos potenciales $\le j_z^2$. Esto justifica el muestreo.

Dividimos $[0,L]$ en $n$ tramos de duración a lo sumo $b$. En un tramo, desde su comienzo o desde cualquier parada dentro de él, la probabilidad condicional de que la martingala detenida cambie en módulo por $2CB$ antes de su fin es a lo sumo $1/2$, parando al alcanzar esa distancia. Se aumenta $C$ si hace falta. Por repetición y porque el exceso en cada llegada es a lo sumo $j_z$, el supremo de la oscilación desde el comienzo del tramo tiene cola exponencial en unidades de $B$, condicionalmente en el pasado. El incremento $U$ de $\widetilde M$ en el tramo tiene media condicional cero. Por Taylor, para $|\theta|B\le d_0$,
$$
   \mathbb E(e^{\theta U}\mid\text{comienzo del tramo})
                                \le\exp(C_0\theta^2 B^2).
$$
Se itera sobre los $n$ tramos y se aplica la desigualdad maximal a la exponencial de cada signo en todo el intervalo, con $|\theta|=d_0/(B\sqrt n)$. Esto da la afirmación.

También se puede quitar el segundo término de (OscilacionLista) con otro $C,d$. En efecto (MGInterior) de [presión subcuadrática](#capitulo-64), a parámetro fijo pequeño de cada signo y con Doob hasta $\lceil 3T\rceil$, da para el máximo sin detener la cota $2\exp(C_1 T-d_1 x B\sqrt n)$. Para $x\ge T^2$ basta ésta y para $x<T^2$ se absorbe el término de salida en el primero.


### 3. Lectura hacia ambos extremos

Si la lista sólo da premio cero en una fila, por Jensen el exceso afín con ese destino a duración $s$ se acota por $M_s$ en los mismos relojes. El máximo afín permite todos los orígenes. En consecuencia el supremo de los excesos a tiempos de partida variables con destino fijo satisface (OscilacionLista) sin término adicional.

Para el origen fijo y tiempo de llegada variable se usa la inversión de las listas de puntos de [presión §1](manuscrito_equilibrio.md#capitulo-5). Con $H$ el premio de origen $i$ y destino $y$, $y>i$, el camino invertido, negando los índices e invirtiendo el tiempo, se puede empezar en $-y$ y terminar en $-i$ o $-i-1$. En efecto la lista original de cobros tiene primer índice $i$ o $i+1$, último $y$ y pasos de cero o uno. Al invertir queda una lista válida de cobros en la otra dirección, permitiendo omisiones verticales. Si $y=i$ se usa la vertical, incluida la lista vacía. La diferencia entre los términos de precio es a lo sumo $|z|$. Por lo tanto basta el máximo de dos pruebas a destino fijo en los mismos relojes transformados más $|z|$. A tiempos intermedios variables se puede usar el supremo sobre cortes en un denso numerable y sus límites laterales. Si el extremo final variable cobra una marca, al invertirla puede quedar justo en el extremo abierto de partida. Se prolonga por una vertical de duración $\epsilon\downarrow0$ para incluirla, salvo marca en el extremo determinista del horizonte, de probabilidad cero. En las aplicaciones se podrá partir una trayectoria justo antes o justo después de una marca sin contarla dos veces.

<a id="capitulo-73"></a>

## 73 · Costos en una ventana de velocidades casi constantes en sus extremos

[Nota original](forma/ventanas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Ésta es la primera parte de la mejora de [módulo de la velocidad](#capitulo-62). Se utiliza [oscilación](#capitulo-72) para evitar pagar inversas del ancho de la ventana tanto en la cola del premio como en el conteo de listas. Las hipótesis de sucesión se obtienen abajo por contradicción.

### 1. Hipótesis de fallo

Si en un compacto de pendientes interiores no hay constantes $d,C>0$ tales que
$$
       |v'(r_1)-v'(r_2)|\le C\exp\{-d\sqrt{\log(2+1/|r_1-r_2|)}\},
 \tag{VelocidadIntermedia}
$$
hay una sucesión de pendientes medias $r$, con los dos extremos $r\pm e^{-H}$ en el compacto, $H\to\infty$, y
$$
        v'(r+e^{-H})-v'(r-e^{-H})\ge e^{-o(\sqrt H)}.
$$
En efecto se pueden tomar violaciones con $d\downarrow0$ y $C\to\infty$. Sea $B=\sqrt H$. Empezando en $e^{-H}$, multiplicamos los radios por $e^B$ hasta antes de $e^{-H/2}$. Entre las al menos $B/3$ parejas consecutivas hay una $\sigma,d_*=e^B\sigma$ tal que al escribir
$$
 a=v'(r-\sigma),\qquad b=v'(r+\sigma),\qquad
             w=b-a,\quad c_0=(a+b)/2,\quad K=[c_0-w/4,c_0+w/4]
$$
se tiene
$$
         v'(r+d_*)-v'(r-d_*)=(1+o(1))w,\qquad
                          w\ge e^{-o(B)} .
 \tag{RadiosVentana}
$$
Basta sumar los incrementos del logaritmo de las anchuras, a lo sumo $o(B)$. Todas las velocidades quedan en un compacto interior ampliando ligeramente el de las pendientes. Se tiene $w\to0$ por continuidad uniforme.

Tomamos $T$ en la ventana
$$
                  e^{-3B/4}\le\sigma\sqrt T\le e^{-B/4}.
 \tag{IntervaloT}
$$
Sean $j=v(r)$, $Z(\pi)=H(\pi)+r\Delta i-j\tau$ para un camino de duración $\tau$, y $Z_z$ el mismo centrado a $z$. Usamos la escala de (Descuento) con $\nu=1/16$,
$$
 \begin{aligned}
    F(t)&=\sup_{m/t\in K} t^{-1/2}\|(jt-rm-H^+(t,m))^+\|_4 ,\\
    D(T)&=w^2\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad
    U=D(T)\sqrt T .
 \end{aligned}
$$
Si el primer supremo es vacío ponemos cero. Para $1\le t\le T$, por [ControlInicial](#capitulo-61) y $0\le j-rx-g(x)\le\sigma$ en $[a,b]$,
$$
          F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t .
$$
Por tanto $T=e^{\Theta(H)}$, $D(T)\le C B$ y $w,U/\sqrt T\ge e^{-o(B)}$. Los límites siguientes valen para toda elección en (IntervaloT).


### 2. Cambiar el precio

Sean $A\ge1$ entero fijo, $e$ uno de los extremos $a,b$, y $\xi=-1,1$ respectivamente. Para
$$
        \theta=\frac{A U}{wT},\qquad z=r+\xi\theta
$$
se tienen $\theta\le d_*$ y
$$
           v(z)-j-\xi\theta e\le o(1)\,\theta w .
 \tag{CostoExtremo}
$$
En efecto $d_*\sqrt T\ge e^{B/4}$ y $A D(T)/w=e^{o(B)}$ a $A$ fijo. Se usa (RadiosVentana) y se integra la derivada. También para $z=r$, o para cualquiera de estos dos precios,
$$
          v(z)-j-(z-r)c_0\le 2 A U/T .
$$

En [oscilación](#capitulo-72) tomamos duración de tramo $\tau=T/A$ y desplazamiento $m$ entero más cercano a $c_0\tau$. Para $T$ suficientemente grande según $A$, $m/\tau\in K$, y el parámetro $B$ de esa nota, que denotamos aquí por $B_1$, puede tomarse igual a $C U$, uniformemente en $A$. En efecto la primera norma de la pérdida es
$$
       \le U A^{-1/2+\nu}+2U+|z-r| .
$$
A partir de una punta fija de la losa, el supremo de $Z_z$ para duraciones variables entre cero y $2T$, en cualquiera de las dos orientaciones de la punta, tiene así cola $\le C e^{-d x}$ al nivel $x\sqrt A\, U$, por (OscilacionLista) con $\lceil 2T/\tau\rceil=2A$ y la lectura de listas en ambos sentidos. Para $r$ solo se puede usar $A=1$.

Se puede variar la fila de la punta en una ventana de radio $2wT$, dejando fijo su tiempo. Para cualquier centro real, si $Y_z$ es la parte positiva de este nuevo supremo para duraciones hasta $T$, se tiene
$$
       \mathbb P(Y_z>x\sqrt A\,U)\le C A e^{-d x},
       \qquad
       \mathbb E\exp\{d'Y_z/(\sqrt A\, U)\}\le C' A
 \tag{CajaRelativa}
$$
con constantes independientes de $A$ para todo $T$ suficientemente grande según $A$. Para verlo dividimos la ventana en $O(A)$ ventanas de radio $w\tau/100$. En una losa exterior de duración $\tau$ se conectan todas las filas de una de esas ventanas a una fila fija a desplazamiento medio $c_0\tau$ con error de redondeo. Para $Z$ la pérdida es a lo sumo $C U A^{-1/2+\nu}$ con probabilidad $\ge1/2$. En efecto se usa (AbanicoD) en [módulo de la velocidad §2](#capitulo-62), con $\gamma=w/4$. La comprobación sigue igual porque $w$ y $D(T)$ dominan toda potencia inversa de $T$, suficiente en la malla hasta $\tau^{1/4}$ y para absorber la pérdida final. Específicamente hay $O(2^k)$ parejas a duración $2^{-k}\tau$, con norma cuarta del máximo de pérdidas $\le C 2^{-k(1/4-\nu)} U A^{-1/2+\nu}$, y la falta de acceso cuesta $C e^{-d\tau^{1/4}}$. Las constantes no dependen del ancho. El cambio a $Z_z$ cuesta a lo sumo $C U$ por la cota de precio y los desplazamientos de las conexiones. La losa exterior es independiente del suceso inicial. Se prolonga antes o después según la punta de la ventana, y se usa el caso de duración hasta $2T$ a punta fija. Sumando ventanas y luego integrando la cola queda (CajaRelativa).

### 3. Tiras angostas

Fijemos $0<\beta<1$ y $\beta T\le L\le T$. Sea $P(\eta)$ la parte positiva del mayor $Z$ entre los caminos de duración $L$ que permanecen en una tira de radio $2\eta wL$ a velocidad $e=a$ o $b$ y centro arbitrario. Para algún $\lambda>0$ uniforme,
$$
    \lim_{\eta\downarrow0}\limsup
         \sup_{\text{centros},\,L,\,e}\log\mathbb E\exp(\lambda P(\eta)/U)=0 .
 \tag{FinaRelativa}
$$
El límite superior es a lo largo de la sucesión. Por (CajaRelativa) para $r$ basta la pequeña probabilidad uniforme de $P(\eta)>\epsilon U$ a cualquier $\epsilon>0$ fijo, por Cauchy–Schwarz con parámetro $2\lambda$.

Para comprobarla tomamos una prolongación de duración $\alpha L$, $0<\alpha<1/4$ pequeña fija, desde una ventana de radio $w\alpha L/100$ situada en el último corte de la tira hasta una fila fija. Por el mismo abanico de §2 la pérdida de todas las prolongaciones para $Z$ tiene, salvo fallo de acceso de probabilidad tendiente a cero, cuarta norma $\le C\alpha^{1/2-\nu}U$. Por eso la probabilidad de perder más de $\epsilon U/2$ se puede hacer tan pequeña como se quiera. En la duración conjunta $(1+\alpha)L$ el máximo libre $W$ de premio afín de precio $r$ en el destino fijo satisface
$$
       \mathbb E[W-j(1+\alpha)L]\le0,\qquad
       \|[W-j(1+\alpha)L]^-\|_2\le C U .
$$
La primera es Jensen con la entrada ordinaria. Para la segunda elegimos un desplazamiento entero por cada una de dos mitades iguales de la duración conjunta, a velocidad más cercana a $c_0$. Ambas velocidades caen en $K$. Se paga cada pérdida por (Descuento) a duración menor que $T$. En falta de acceso el máximo afín es al menos cero y la probabilidad excepcional es exponencialmente pequeña en $L$. En consecuencia
$$
        \mathbb P\{ W-j(1+\alpha)L>\epsilon U/2\}\le 1-d_\epsilon
$$
para cierta $d_\epsilon>0$ independiente de $\alpha$ en ese rango. En efecto si la probabilidad fuese $p$, entonces $p\epsilon/2\le C\sqrt{1-p}$.

Fijamos $\alpha$ haciendo menor que $d_\epsilon/2$ el fallo de la prolongación. Caben al menos $c\alpha/\eta$ réplicas de la tira por traslaciones enteras con extremos en la ventana, para $\eta$ suficientemente pequeña y la sucesión suficientemente avanzada. Son independientes porque quedan separadas incluso en las filas de sus posibles avances. Si $p_*$ es la probabilidad de éxito a nivel $\epsilon U$ de una tira, la probabilidad de que todas fallen es al menos $d_\epsilon/2$ por la unión de los éxitos y la prolongación. Luego $(1-p_*)^{\lfloor c\alpha/\eta\rfloor}\ge d_\epsilon/2$, lo que demuestra (FinaRelativa).

<a id="capitulo-74"></a>

## 74 · Un módulo de velocidad más fuerte que cualquier potencia del logaritmo

[Nota original](forma/estirado.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Probamos (VelocidadIntermedia) de [ventanas](#capitulo-73). En cada compacto de pendientes de $(-\infty,r_*)$ existen $d,C>0$ tales que
$$
      \boxed{\quad |v'(s+h)-v'(s)|\le
        C\exp\{-d\sqrt{\log(2+1/|h|)}\} \quad}
 \tag{ModuloEstirado}
$$
para las dos pendientes en el compacto, $h\ne0$. Trabajamos con toda la notación de [ventanas](#capitulo-73), bajo el supuesto de fallo. Los precios se eligen antes de observar los relojes.

### 1. Control de toda la variación dentro de cada losa

Fijamos $0<\beta<1$, $\beta T\le L\le T$, $e=a$ o $b$ y $\xi=-1$ o $1$ respectivamente. Para todo $\mu>0$ fijo y suficientemente lejos en la sucesión, con probabilidad tendiente a uno al crecer $N$ hay un camino de $(0,0)$ a $(\lfloor eNL\rfloor,NL)$ con
$$
 Z\ge -2\sigma NL,\qquad
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}
    |i(kL+u)-i(kL)-eu|\le\mu w NL .
 \tag{VariacionRelativa}
$$
El límite en $N$ es a parámetros fijos, incluso $w$ y $\sigma$. La primera condición sola se obtiene por (PuenteForma) en [cruces](#capitulo-53) y $0\le j-re-g(e)\le\sigma$.

Para un camino de esos extremos denotemos por $B_k$ el supremo del enunciado y $B'=\sum_k B_k/(wL)$. En los cortes elegimos los enteros $n_k$ más cercanos a $(i(kL)-ekL)/(wL)$, con $n_0=0$. Para $q\ge1$, las listas con $q-1\le B'/N<q$ tienen
$$
               \sum_{k=1}^N |n_k-n_{k-1}|\le(q+1)N .
$$
Son a lo sumo $[C(q+2)]^N$ por signos y composiciones débiles.

En una lista fija, en cada losa cortamos el camino al alcanzar un desvío máximo en módulo (se admite límite por un lado de una marca). Llamemos $d_1,d_2$ a los dos desplazamientos menos $e$ por sus duraciones. Así $|d_1|=B_k$ y para todo el camino la suma de los $d_i$ tiene módulo a lo sumo uno. Usamos el precio $z=r+\xi\theta$ de [ventanas §2](#capitulo-73) en las piezas con $\xi d_i>0$, y $r$ en las restantes. Si $Y_k$ es la suma de los cuatro máximos positivos de (CajaRelativa) para los dos precios, todos restringidos a duraciones $0\le s\le L$ dentro de la losa $k$ por dominación, a tiempo inicial en la ventana de radio $wL$ del centro de la lista y a tiempo final en la ventana análoga del centro siguiente, entonces
$$
      Z\le\sum_k Y_k
          -\frac{\theta}{2}\left(\sum_k B_k-1\right)
          +o(1)\theta w NL .
 \tag{PartirExtremo}
$$
En efecto, al restar el término de precio la ganancia a descontar es $\theta\sum(\xi d_i)^+\ge\theta(\sum B_k-1)/2$, y el resto es (CostoExtremo). El prefijo usa el máximo de origen en ventana, con duración libre, y el sufijo el de llegada en ventana. Los dos extremos del corte variable no se enumeran. Esto evita un número de ensayos proporcional a una potencia de $1/w$.

Por Hölder se tiene $\mathbb E\exp(d_1'Y_k/(\sqrt A\,U))\le C_1 A$ con constantes absolutas respecto de $A$, y las variables $Y_k$ son independientes a lista fija en las losas disjuntas. Para cualquier $\mu>0$ fijo elegimos $A$ suficientemente grande según $\mu,\beta$. En una clase $q$ con $B'\ge\mu N$ y $Z\ge-2\sigma NL$, (PartirExtremo) exige
$$
      \sum_k Y_k\ge \tfrac14\beta A U N\max(\mu,q-1)
$$
para cada elemento suficientemente avanzado de la sucesión y $N$ suficientemente grande. Se usaron $\sigma T=o(U)$ y $\theta w T=A U$. El costo de la unión sobre las listas se acota por la suma en $q\ge1$ de
$$
 \left[C_2 A(q+2)
    \exp\{-d_2\beta\sqrt A\max(\mu,q-1)\}\right]^N .
$$
Elegido $A$ grande, los corchetes son menores que $1/2$ y sumables. El costo tiende a cero en $N$. Esto prueba (VariacionRelativa).


### 2. Trayectorias de los dos extremos

Para $\delta,\epsilon>0$ fijos, en cada tira de velocidad $e$ y radio $\delta wL$ hay, con probabilidad tendiente a uno en la sucesión, un camino de duración $L$ con $Z\ge-\epsilon U$ dentro de la tira. La cota es uniforme en $\beta T\le L\le T$ y el centro, sin requerir un evento simultáneo.

Si en una subsucesión el fallo costara al menos $p>0$, fijemos $0<\eta<\min(1,\delta/4)$. Usamos (Centros) de [velocidades §2](#capitulo-59) para el camino de (VariacionRelativa) con paso transversal $\eta wL$. Recordamos que se mantiene el centro hasta que el desplazamiento desde él al inicio de una losa es mayor que el paso. Entonces se redondea al múltiplo más cercano. Los centros están medidos después de restar la velocidad $e$. Al cambiar, desde el cambio anterior se consumió al menos medio paso y se paga a lo sumo esa variación más un paso. Por ello en unidades del paso la variación total es $\le3\mu N/\eta$. Fuera de un conjunto de a lo sumo $\mu N/\eta$ losas el camino cabe en la tira de radio $2\eta wL$ de su centro. Las listas y los conjuntos de excepciones tienen costo logarítmico por losa a lo sumo $o_{\mu/\eta\downarrow0}(1)+o_{N\to\infty}(1)$ contando signos, composiciones y subconjuntos.

En una lista fija cada tira reducida falla a nivel $-\epsilon U$ con probabilidad al menos $p$ por traslación, ya que $(\delta-2\eta)wL>1$. Con fallo de probabilidad $\le e^{-d_p N}$ hay al menos $pN/2$ fallos de tira, por independencia. Para la cota superior de ganancias en una lista y conjunto fijos se usan los máximos positivos de las tiras reducidas, sustituidos en las excepciones por los máximos positivos de destino en la ventana de radio $\eta wL$ del centro siguiente y origen libre a duración exactamente $L$. Las prolongaciones exteriores sólo se usan para acotar las leyes marginales. Por (FinaRelativa) y (CajaRelativa) para $r$, el logaritmo del momento de parámetro $\lambda$ de la suma dividida por $U$ es a lo sumo $\lambda\epsilon pN/16$ eligiendo primero $\lambda>0$ pequeño fijo, después $\eta$ pequeña, luego $\mu$ pequeña respecto de $\eta$ y finalmente la sucesión avanzada. Se usa independencia por losas. Así la probabilidad de superar $\epsilon p N U/8$ es a lo sumo $e^{-\lambda\epsilon p N/16}$. Elegimos $\mu/\eta$ menor que $p/4$ y tan pequeño que se conservan ambas estimaciones tras la unión. De este modo la pérdida en al menos $pN/4$ losas ordinarias hace que el premio $Z$ sea a lo sumo $-\epsilon p N U/8$, incompatible con (VariacionRelativa) por $\sigma T=o(U)$.

### 3. Reducción del déficit

Para toda sucesión de (IntervaloT) se cumple
$$
                              F(T)=o(D(T)).
 \tag{DescuentoRelativo}
$$
Para verlo tomamos $\beta_0>0$ fijo, $t\in[\beta_0T,T]$, $m/t\in K$. Usamos la construcción de [concavidad §1](#capitulo-60). A reserva de redondear una fila intermedia, se conectan los dos extremos por seis tramos de velocidades $c_0,a,c_0,c_0,b,c_0$. Cada pieza de velocidad $c_0$ dura $\alpha t$, con $\alpha$ pequeña fija. Las otras dos duraciones $L_a,L_b$ son determinadas por
$$
       L_a+L_b=(1-4\alpha)t,\qquad aL_a+bL_b=m-4\alpha c_0t .
$$
Por la elección de $K$, ambas son mayores que $\beta_0 T/8$ para $\alpha<1/16$. Por §2 en cada una hay una trayectoria dentro de radio $\delta wL_e$ con pérdida a lo sumo $\epsilon U$, con probabilidad tendiente a uno para $\delta,\epsilon$ fijos. Redondeamos la fila entre las dos piezas centrales. Cada una de las conexiones de duración $\alpha t$ tiene una punta fija. Con $\delta=\alpha/200$ basta (AbanicoD) como en [ventanas §2](#capitulo-73), pues $\delta wt+1\le w\alpha t/100$. La pérdida total de las conexiones, salvo el fallo de acceso que tiende a cero, tiene cuarta norma $\le C\alpha^{1/2-\nu}U$. Tomando $\epsilon,\alpha$ arbitrariamente pequeños se obtiene convergencia a cero en probabilidad de la pérdida dividida por $U$, uniforme para esas duraciones y desplazamientos.

A $t=T$ dividimos $m$ en $k$ enteros $m_i$ que difieren a lo sumo en uno, con duraciones $t_i=T m_i/m$ y $k$ fijo. Para cada pieza independiente la pérdida positiva en unidades de $U$ converge a cero en probabilidad y tiene cuarta norma $\le (t_i/T)^{1/2-\nu}$. La cuarta potencia de la pérdida positiva total en esas unidades tiene entonces esperanza con límite superior $\le k^{-1+4\nu}$. En efecto en la expansión de la suma las potencias mixtas desaparecen por independencia e integrabilidad uniforme a órdenes menores de cuatro. En falta de algún acceso basta $O(T^4/U^4)$ por la probabilidad exponencialmente pequeña para $k$ fijo. Dejar crecer $k$ prueba (DescuentoRelativo).

### 4. La contradicción

En la ventana más chica $e^{-5B/8}\le\sigma\sqrt t\le e^{-3B/8}$ se tiene $F(t)\le2w^2$ eventualmente. Si no, elegimos $T\le t$ con $(T/t)^\nu F(T)\ge D(t)/2>w^2$. Por $F(T)\le C B$ resulta $\log(t/T)=O(\log B+\log(1/w))=o(B)$, de modo que $T$ sigue en (IntervaloT). Pero $(T/t)^\nu D(T)\le D(t)$, contradicción con §3.

Por [concavidad §2](#capitulo-60), a cada duración de la ventana más chica y $m/t\in K$,
$$
        \mathbb E|h_0(t)-h_{-m}(0)+rm-jt|\le C w^2\sqrt t.
$$
En efecto la variable es centrada, su parte negativa se paga por la pérdida desde $-m$ y en falta de acceso por $O(te^{-d t})$ en media por independencia de la entrada. Fijamos $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$. A tiempo $t_1$ tomamos $m=\lfloor(c_0-w/8)t_1\rfloor$ y $m+n$. Ambos desplazamientos tienen razones en $K$ y ambas duraciones pertenecen a la ventana más chica por $\log(1/w)=o(B)$. Restando con destino común se obtiene $\mathbb E|S_n-rn|\le C w^2\sqrt{t_1}$. A tiempo $t_0$ y desplazamiento $n$ se deduce
$$
                    \mathbb E|J_0(t_0)-jt_0|\le C w^{3/2}\sqrt{t_0} .
$$
Esto contradice [RuidoTemporal](#capitulo-57), uniforme en las tasas involucradas y con $w\to0$. Queda probado (ModuloEstirado).

<a id="capitulo-75"></a>

## 75 · Control del orden de los momentos y de las probabilidades pequeñas

[Nota original](forma/orden.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Las constantes se toman localmente uniformes en $r<r_*$. Para el equilibrio ordinario probamos con $q\ge2$
$$
 \begin{aligned}
   \|J_0(t)-t v(r)\|_q
      &\le C q^4\sqrt{2+t}\log^{3/2}(2+t+q),\\
   \left\|\max_{l\le n}|S_l-rl|\right\|_q
      &\le C q^4\sqrt n\log^{3/2}(2+n+q)
                   \qquad(n\ge1).
 \end{aligned}
 \tag{OrdenExplicito}
$$
Estas potencias en el orden sólo se eligen para obtener excepciones suficientemente pequeñas al truncar las respuestas de marcas. El control proviene de [tiempo](#capitulo-69) y [espacio](#capitulo-70).

### 1. En el intercambio

Sean $p\ge2$ par y $n=2+t+p$. En el cálculo para $Y=J_0(t)-t v(r)$ usamos ahora
$$
       D=\lceil n^{1000(p+1)}\rceil,\qquad
       T=D^{100},\qquad
       b=\lceil C_* p\log T\rceil\le C p^2\log n
$$
con $C_*$ suficientemente grande fijo. Detallamos la dependencia en $p$.

- Por (GradExp), $\|f\|_a\le C a$ para $a\ge1$. En una unidad, si $N$ es el número de marcas en la fila, el incremento a la potencia $a$ se acota por $N^{a-1}\sum f^a$, con la suma sobre las marcas. En cada realización se tiene $\sum f^a\le N^{1/2}(\sum f^{2a})^{1/2}$. Cauchy–Schwarz, Mecke y $\|N\|_{2a}\le C a$ dan $\|Y\|_a\le C a^2(1+t)$. En particular el error de (FilaLejana) en [tiempo §1](#capitulo-69) es $\le C(Cp^2(1+t))^{p-1}D^{-1/120}\le C$.
- Para la suma de respuestas $L$ en el corte $-T$ de un solo destino se tiene $\|L\|_a\le C a(1+T+t+a)$. El número de filas posibles por el cono es a lo sumo uno más un conteo de Poisson en la duración correspondiente. Basta condicionar en esos relojes y usar la triangular con las amplitudes en la entrada. Con probabilidad de fallo $\le T^{-50p}$ se tiene $|Y|\le C(1+t)b^2$ y todas las amplitudes del corte involucradas $\le b$, como en (ComienzoTiempo) por Chernoff, (GradExp), Mecke y unión. Denotando por $L_*$ la suma de $L$ de los tres destinos, la segunda norma de $L_*(|Y|+2L_*)^{p-1}$ es $\le (C p^2 T)^p$. En el éxito el costo de la diferencia de los potenciales es $\le(C(1+t)b^2)^{p-1} C D(T+t)^{-1/12}\le C$. Para la última cota se puede tomar $C_*$ fijo y absorber los $n$ acotados, pues $b\le C n^3$.


- En los dos bordes locales el error es acotado por $C p$ veces la media de $f^2(|Y|+2f)^{p-2}$. Para (AreasTiempo) usamos el mayorante de esa prueba con coeficiente $p-1$ por el teorema del valor medio. En la parte truncada de (PesoTiempo) se conservan **juntos** los términos del peso. La contracción de tiempos y las dos marcas dan un mayorante
$$
       C p b^3\,\mathbb E(|Y|+4b)^{p-2}
$$
al integrar la contribución al cambio del potencial. El coeficiente $C$ cuenta un número fijo de parejas y el jacobiano. En los fallos de truncamiento y a tiempo positivo se usa la segunda norma de $m_i^2(|Y|+2m_i)^{p-2}$, a lo sumo $(C p^2(1+t))^p$, y análogamente en los bordes. El volumen en la parte cercana es $\le C T^2$. La probabilidad de fallo a sitio y tiempo fijos por las amplitudes o antecesoras es $\le C e^{-d b}$. A tiempo positivo las áreas necesarias exigen una cadena de al menos $D-i-1$ avances con $i\le0$, y la suma sobre esas filas de las raíces de las probabilidades cuesta $\le C e^{-d D}$. En la cola del cono a tiempo negativo se obtiene de igual modo $C e^{-d T}$. Por tanto el costo de estas excepciones, aun con el factor $p$, es acotado por una constante. Todas las absorciones exponenciales se hacen para un solo $C_*$ grande, pues las constantes locales de (GradExp) y de las cadenas son independientes del orden.

### 2. Integración

La suma de términos del generador a partir del segundo se acota por $C p^2$ veces la media de $f^2(|Y|+f)^{p-2}$ por Taylor, y se trunca como antes. Para todo $x\ge0$ se tiene
$$
        (x+4b)^{p-2}\le \mathrm e\,x^{p-2}+(8pb)^{p-2}
$$
separando en $x\ge4pb$ y el complemento. En consecuencia, usando $x^0=1$, para $m_p(t)=\mathbb E|Y|^p$ se tiene
$$
           m_p'(t)\le C p^2 b^3\big(m_{p-2}(t)+(8pb)^{p-2}\big)
$$
casi en todas partes. Se pone $R=C_0 p^4\log^{3/2}n$, que para $C_0$ grande domina $8pb$ y $(2 C p^2 b^3)^{1/2}$ uniformemente. Por inducción, en $0\le s\le t$ se usa $m_{p-2}(s)\le R^{p-2}(2+t)^{(p-2)/2}$ y el mismo mayorante de $b$ de tiempo $t$. Integrar da $m_p(t)\le R^p(2+t)^{p/2}$. Para $q$ real se redondea al siguiente par.

### 3. De la corriente a las sumas

En [espacio](#capitulo-70) el precio del fallo de (OrigenLog) en norma $q$, y también del fallo de acceso, es
$$
            C q n \exp(-d n^{1/4}/q)\le C' q^3\sqrt n .
$$
Para el máximo sobre $\le C n$ duraciones de los excesos afines, (ControlInicial) y Chernoff dan norma $q$ a lo sumo $C(\sqrt{n(q+\log(2+n))}+q+\log(2+n))$. En el otro signo se puede evitar cuantificar la cola de la pérdida puntual de [ControlInicial](#capitulo-61) usando directamente su estimación de probabilidad hasta nivel $t$, después la de nivel $t$ hasta $C t$ y luego (Cam). En efecto para $t=n/c$ esta cuenta para $H^+$ da el mismo mayorante que para el máximo afín. En el rango intermedio basta $C n\min(1,C(1+n)e^{-d n})^{1/q}\le C'(q+\log(2+n))$. Para los dos máximos de incrementos se usa la suma de [espacio §3](#capitulo-70) con orden $\max(q,4)$, de razón a lo sumo $2^{-1/4}$. De aquí resulta (OrdenExplicito).

En particular, para cualquier $b_0>0$ fijo y $N$ grande, con probabilidad de fallo $\le\exp(-(\log N)^{b_0})$, todas las pruebas de una lista determinista de tamaño $\le N^{C_1}$ de incrementos ordinarios de longitud $l\le N^{C_1}$ en espacio o tiempo satisfacen
$$
                |\text{incremento centrado}|
                \le \sqrt{1+l}\,(\log N)^{C_2(b_0,C_1)} .
 \tag{ListaRara}
$$
Se toma $q=\lceil(\log N)^{b_0+2}\rceil$ y se aplica Markov y la unión. Una lista independiente de los perfiles y relojes que se examinan se puede fijar primero por condicionamiento.

<a id="capitulo-76"></a>

## 76 · Dos bandas independientes y un ahorro en la característica

[Nota original](forma/bandas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), en compactos de $r<r_*$.** Usamos [módulo de velocidad](#capitulo-74), [umbral](#capitulo-71), [orden de momentos](#capitulo-75) y el equilibrio ordinario. Sea $c=v'(r)$, $j=v(r)$. Escribimos para duraciones $s$ grandes
$$
           L_s=\exp(\kappa\sqrt{\log s}),\qquad R_s=s/L_s^8 ,
$$
con $\kappa>0$ localmente uniforme suficientemente pequeña. En esta nota una probabilidad es **pequeña a escala $s$** si para todo $B>0$ fijo es a lo sumo $C_B\exp(-(\log s)^B)$ para $s$ grande, con constantes uniformes en las pendientes y los índices especificados. Una unión de $\exp((\log s)^{B_0})$ fallos de esta clase con controles uniformes sigue siendo pequeña para cualquier $B_0$ fijo. Esto incluye pasar a otra escala cuyos logaritmos y los de $s$ se dominan mutuamente por potencias fijas, aumentando el exponente usado en el control de probabilidad.

La comparación con [eje, 167](../../eje/avances/167_desviaciones_logaritmicas_simultaneas.md) y [eje, 168](../../eje/avances/168_tangentes_y_cortes_a_escala_logaritmica.md), consultados el 13 de diciembre de 2026, se refiere al uso de estimaciones simultáneas de tramos interiores. En ellos la longitud está acotada por potencias de $\ell$ y se aprovechan las aproximaciones en $\ell$ creciente. Aquí $\ell$ queda acotado. En lugar de trasladar esas estimaciones comparamos dos ventanas disjuntas de la **misma** losa estacionaria.


### 1. Confinamiento

En la losa $[-s,0]$ todos los óptimos de equilibrio hacia una fila fija $y$ satisfacen
$$
              |i(-u)-y+cu|\le R_s \qquad(0\le u\le s)
 \tag{BandaEstirada}
$$
salvo probabilidad pequeña a escala $s$. Para verlo se consideran $u=s$ y los enteros $\sqrt s\le u\le s$. En la entrada a tiempo $-u$ se miden los incrementos respecto de $y-m$, $m=\lfloor cu\rfloor$. Salvo probabilidad pequeña, el cono sólo admite desplazamientos $l\le 3u$. En todos estos sitios, por (ListaRara) de [orden](#capitulo-75), las alturas relativas difieren de $r(l-m)$ en a lo sumo $u^{2/3}$, con fallo pequeño. El candidato de desplazamiento $m$ tiene acceso y premio al menos $ju-rm-2u^{2/3}$, por [control inicial](#capitulo-61) y Lipschitz local de $g$.

Aplicamos la cota superior del máximo afín a los dos precios $z=r\pm u^{-1/8}$ con error $u^{2/3}$, con fallo también pequeño. Por (ModuloEstirado) se tiene $|v'(z)-c|\le C e^{-d\sqrt{\log s}}$ para algún $d>0$. Si $l>m$, usar el precio mayor da, para un óptimo,
$$
      (z-r)(l-cu)\le C u^{2/3}
                        + u(z-r) C e^{-d\sqrt{\log s}} .
$$
Para $l<m$ se usa el precio menor con la misma fórmula en valor absoluto del desplazamiento y de la diferencia de precios, añadiendo una unidad de redondeo si hace falta. Por tanto el error en la fila es $\le C s^{19/24}+C s e^{-d\sqrt{\log s}}$. Eligiendo $8\kappa<d$ hay margen para aplicar la unión y para los tiempos entre cortes y hasta $\lceil\sqrt s\rceil$, por monotonía de la fila. Todo prefijo visto desde el destino es óptimo con la entrada de su corte. Las pruebas requeridas son sólo pruebas de los relojes en la losa y de sumas de gradientes en los cortes indicados.


### 2. Trasladar la banda

Sea $m=\lfloor cs\rfloor$ y sean
$$
 X_y=h_y(0)-h_{y-m}(-s)+rm-js,\qquad
 W_y=\max_{\pi:\ \pi(0)=y}\{H(\pi)+r\Delta i\}
$$
en duración $s$. Escribimos $V_y$ para el mismo máximo restringido a (BandaEstirada), truncado inferiormente a cero, incluso en falta de caminos. El origen es libre en los dos máximos y se usa el reloj ordinario. Entonces, salvo probabilidad pequeña,
$$
 \begin{aligned}
      |X_y|+|W_y-js|&\le\sqrt s/L_s^2,\\
      |H(\pi)+r\Delta i-js|&\le\sqrt s/L_s^2
        \quad\text{para todo óptimo de equilibrio hacia } y .
 \end{aligned}
 \tag{AhorroCaracteristico}
$$

En efecto, por (ListaRara) para cualquier lista de $O(s)$ incrementos de longitud $\le 10R_s$ en un corte, los módulos centrados son $\le a_s=\sqrt s/L_s^3$ salvo probabilidad pequeña, pues $\sqrt{R_s}=\sqrt s/L_s^4$. Se tiene además $|X_y|\le s^{2/3}$ salvo fallo pequeño, por corriente y suma. Aplicando §1 y esos controles a la entrada, obtenemos
$$
        |X_y-(V_y-js)|\le a_s
$$
y la misma comparación con $H(\pi)+r\Delta i$ en vez de $V_y$ para todo óptimo de equilibrio. El truncamiento a cero no interviene por $j>1$. Los óptimos con entrada lineal de precio $r$ tienen desplazamiento en $[cs-R_s,cs+R_s]$ salvo fallo pequeño por las mismas comparaciones a precios vecinos de §1, sin término de error espacial de entrada. En esta última afirmación sólo se controla el desplazamiento total. Como todo origen de ese intervalo lleva error de entrada a lo sumo $a_s$, obtener $|X_y-(W_y-js)|\le a_s$ sólo requiere el control de las posiciones en el corte inicial de ambas clases de óptimos.

Sea $y'=y+\lceil4R_s\rceil$. Usamos el mismo equilibrio en ambas filas. Por las dos diferencias espaciales en los tiempos extremos, $|X_y-X_{y'}|\le2a_s$ salvo fallo pequeño. Por tanto $|V_y-V_{y'}|\le4a_s$ con la misma calificación. Pero $V_y,V_{y'}$ son independientes e idénticamente distribuidos. Los conjuntos deterministas de relojes en las bandas son disjuntos, incluso con una fila adicional en los bordes. Se deduce que si $d_s$ es una mediana de $V_y$, la probabilidad de $|V_y-d_s|>4a_s$ es pequeña por independencia y las dos cotas de mediana. Además $\mathbb E X_y=0$, y $X_y,V_y$ tienen segunda norma $O(s)$ por (TemporalCrudo), los momentos espaciales y (Cam). En los fallos Cauchy–Schwarz da un costo $o(1)$ y $|d_s|=O(s)$. Luego $|d_s-js|\le 5a_s+o(1)$. Esto demuestra (AhorroCaracteristico) con margen. Los controles de $V_y,W_y$ son ya eventos de los relojes de la losa solamente, aunque la prueba de su probabilidad haya usado el equilibrio.

### 3. Escasez de caminos en una región delgada prescrita

Usamos la idea de [extinción de marca §6](../extincion_marca.md). En duración $s$ sea $\mathcal T$ una región determinista medible con a lo sumo $L_s$ filas en cada tiempo, y $\mathcal D$ una lista determinista con $\le s^2$ destinos en el corte final. Es pequeña la probabilidad de que haya un camino de origen libre y destino en $\mathcal D$ tal que
$$
     H(\pi)+r\Delta i-js\ge-\sqrt s/L_s^2,\qquad
     |\{u:(i(u),u)\in\mathcal T\}|\ge s/2 .
 \tag{PocoTiempo}
$$
Aquí las barras de la segunda condición miden tiempo. Se añade en $\mathcal T$ un Poisson de intensidad $1/(\sqrt s L_s)$ independiente. El segundo momento de la densidad del nuevo ambiente es a lo sumo $\exp(1/L_s)$ por el volumen. Si existe un camino de los requeridos, se fija un certificado antes de mirar los puntos nuevos, mediante las listas finitas de los conos. Se pueden cobrar en la fila ocupada todas las marcas agregadas sin variar los avances. Con probabilidad condicional al menos $1/2$ se ganan al menos $\sqrt s/(4L_s)$ cobros por Chernoff. Así en el ambiente aumentado se superaría el umbral superior para $W_y$ en (AhorroCaracteristico) en uno de los destinos. Usando Cauchy–Schwarz con la densidad, esto tiene probabilidad pequeña, como se afirmaba. La prueba permite un factor constante en el tamaño de las secciones o de la lista y cualquier fracción positiva fija de ocupación.

El ahorro se refiere al máximo con origen libre y a los caminos de equilibrio. Para una conexión de origen y destino ambos prescritos, (AhorroCaracteristico) no da por sí solo una cota inferior.

<a id="capitulo-77"></a>

## 77 · Pruebas de los relojes recientes bajo pesos de déficit

[Nota original](forma/testigos.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Usamos el equilibrio ordinario en un compacto de $r<r_*$. La cota de [bandas](#capitulo-76) se aplicará a sitios y épocas cuya ley está afectada por la cercanía de un máximo. Justificamos aquí esa operación con un peso que admite más crecimiento que las potencias de [candidato estricto](../candidato_estricto.md).

### 1. Marco de las pruebas

Para tiempos $u$ en un intervalo finito y un entero $i$, los relojes posteriores a $u$ determinan un suceso $J_i(u)$ y en él una lista $b_{i,k}$ con soporte viable finito, completada con $-\infty$, tal que $b_{i,i}\ge0$. Suponemos $\mu(1)<\infty$ para la medida
$$
      \mu(X)=\int\mathbb E\sum_i\mathbf1_{J_i(u)} X_i(u)\,du,
        \qquad D_i=\max_k(h_k(u)+b_{i,k})-h_i(u).
$$
Los índices se dejan implícitos en las pruebas $X$. Sean $B\ge2$ un entero fijo y
$$
     w(z)=\exp((\log(2+z))^B),\qquad
     A=\sup_{z\ge0}\mu(D_i\le z)/w(z).
$$
Las constantes pueden depender de $B$ y del compacto. Para una duración $L\ge1$, si un evento $E$ tiene probabilidad condicional $\le\delta$ dados los relojes posteriores a $u$ y toda la historia hasta $u-L$, en $J_i(u)$, entonces
$$
       \mu(D_i\le z,E)\le C\sqrt\delta\,w(z)
                 \exp(C(\log(2+L))^B)\,A .
 \tag{PruebaPeso}
$$
Esto admite auxiliares independientes. Si $k=k_i(u)$ es cualquier fila determinada por los relojes posteriores a $u$ y $\ell\ge0$ una antigüedad fija, se tiene
$$
  \mu(D_i\le z,\ |\eta_k(u-\ell)|>v)
      \le C e^{-d v}w(z)\exp(C(\log(2+\ell))^B)A,\qquad v\ge0 .
 \tag{SitioPeso}
$$

### 2. El costo de retroceder la entrada

Para $\Phi(y)=\exp((\log(2+y))^{2B})$ escribimos
$$
  A_*=\sup_{z\ge0,k}
      \frac{\mu(\mathbf1_{\{D_i\le z\}}\Phi(|\eta_{k}(u)|))}{w(z)} .
$$
Aquí las elecciones de $k$ son medibles en los futuros, conjuntamente medibles en los parámetros. Se tiene $A\le A_*<\infty$ por (GradExp) e independencia del perfil frente a los relojes posteriores. Utilizaremos
$$
           w(z+a(1+y))\le C w(z)
              \exp\{C(\log(2+a))^B+C(\log(2+y))^B\}.
 \tag{SepararPeso}
$$
Si $z\ge (a(1+y))^2$ la razón es acotada por el teorema del valor medio aplicado al logaritmo de $w$ para $z$ grande. En el caso restante se acota el logaritmo directamente.

Sea $P$ el máximo número de cobros hacia $i$ en la losa de duración $L$. Separamos $P\le a_0=\lceil16L\rceil$ y $a/2<P\le a$ con $a=2^m a_0$, $m\ge1$. En una clase de cota $a$, poniendo $Y=\max_{0\le l<a}|\eta_{i-l}(u-L)|$, la condición $D_i\le z$ exige
$$
             \max_k(h_k(u-L)+b_{i,k})-h_i(u-L)\le z+a(1+Y).
$$
En efecto el máximo con precios no baja y el incremento de $h_i$ está acotado por $a(1+Y)$ porque el origen se encuentra a distancia a lo sumo $a$. La condición obtenida es medible para la información en (PruebaPeso). Con esa información la probabilidad de $E$ y la clase es $\le\delta$ para la primera y $\le C\sqrt\delta\, e^{-d a}$ para las demás, por (Cam) y el mínimo de las cotas.

Conservando el mismo futuro y la misma lista, al integrar la condición sobre la entrada de $u-L$ se puede usar la ley de la de $u$ por estacionariedad e independencia. Para $Y\le1$ basta $w(z+2a)A$. En cada clase $2^{l-1}<Y\le2^l$, $l\ge1$, se paga
$$
        a A_*\, w(z+a(1+2^l))/\Phi(2^{l-1}) .
$$
Por (SepararPeso) la suma en $l$ más el término de $Y\le1$ cuesta a lo sumo $C A_* w(z)\exp(C(\log(2+a))^B)$. Multiplicando por los costos condicionales de las clases de $P$ y sumando en ellas se obtiene (PruebaPeso) con $A_*$.

Para un sitio a antigüedad $\ell$, el suceso de excedencia de $v$ grande se cubre por los testigos de [encaje §4](#capitulo-63). Aparte de la primera prueba de duración $O(1+v)$, las duraciones son a lo sumo $C(1+v)C_*^{(3/2)^{m+1}-1}$ en el nivel $m\ge0$ y las probabilidades a lo sumo $C\exp(-d v (C_*^{(3/2)^m-1})^{1/3})$, con $C_*>1$ fijo, según (LocalExp). Se aplican las pruebas a la fila prescrita por el futuro, con duración aumentada en $\ell$. Sus probabilidades se pueden condicionar como en (PruebaPeso) porque son pruebas de relojes. Los costos de duración al sumar dejan a lo sumo $C\exp(C(\log(2+\ell))^B-d'v)$, pues el logaritmo del resto del costo es $O(1+(\log(2+v))^B+(3/2)^{B(m+1)})$. Resulta (SitioPeso) con $A_*$. Para $\ell=0$ integramos contra $\Phi'(v)$ a partir de $v_0$ grande, de modo que la integral con $C e^{-d'v}$ sea menor que $1/2$. Hasta $v_0$ basta $\Phi(v_0) A$. Al tomar supremos resulta $A_*\le2\Phi(v_0) A$. Quedan probadas las dos estimaciones.


### 3. Pruebas para una suma de equilibrio

Sea $s$ grande, $1\le n\le C_1 s$, $\ell\ge0$ una antigüedad y $k$ elegida por el futuro. Denotamos por $Y$ la suma de los $n$ gradientes a la derecha de $k$ a tiempo $u-\ell$. Para cada $b_0,C_1$ fijos, existe $C_2$ tal que
$$
 \begin{split}
 \mu\big(D_i\le z,\ |Y-rn|>\sqrt n\,(\log s)^{C_2}\big)
    \le C A w(z)\exp\{C(\log(2+\ell))^B-(\log s)^{b_0}\}.
 \end{split}
 \tag{SumaPeso}
$$
La cota no utiliza la ley ordinaria de la suma en el lugar seleccionado.

Verificamos primero una versión de [DosTiempos](#capitulo-63) con separación de pendientes $\Delta>0$. Por (SecantesUmbral) de [umbral](#capitulo-71), en una ampliación fija se tiene $v'(z_2)-v'(z_1)\ge d\Delta^3$ si $z_2-z_1=\Delta$ es pequeño. Para los dos desplazamientos de óptimos de entradas lineales de esos precios, de horizontes $t,t'$ con $1\le t\le t'$ en cualquier orden, en la última losa de duración $t$ valen respectivamente las restricciones
$$
       m_1/t\le v'(z_1+\Delta/4)+d_0\Delta^3,\qquad
       m_2/t\ge v'(z_2-\Delta/4)-d_0\Delta^3
$$
salvo probabilidad $\le C(1+t')^2 e^{-d_1\Delta^8 t^2/t'}$. Se elige $d_0$ de modo que la diferencia de las dos velocidades intermedias sea $\ge4d_0\Delta^3$. En efecto en [encaje §2](#capitulo-63) se usan ahora los precios auxiliares $z_1+\Delta/4,z_2-\Delta/4$ y tolerancia $d_0\Delta^4 t/16$ en los tres premios afines de cada comparación. La desigualdad de la secante con la derivada en el extremo interior da lo escrito, usando (Gauss) y (Cam) como allí. En particular, si $n\le d_0\Delta^3 t$, el encuentro de óptimos ordena las diferencias desde las rectas en ambos órdenes de horizontes salvo el error indicado. Para comparar las dos puntas se evalúa cada entrada en ambos destinos tras el intercambio y se suman los puntajes.

Sea $T=s^{100}$, $\Delta=1/s$, $T_m=T^{(3/2)^m}$. En el horizonte $T$ usamos las dos entradas lineales de pendientes $r\pm\Delta$. Salvo un conjunto nulo, la suma $Y$ está entre las dos diferencias resultantes a error de redondeo dos, con fallos cubiertos por pruebas de relojes de duraciones $T_{m+1}$ y probabilidades $\le C e^{-d T_m^{1/3}}$. En efecto se aplica el encaje de [§3 de esa nota](#capitulo-63) con pendientes $r\pm\Delta/(m+1)$ a horizontes $T_m$. En el paso $m$ el hueco de pendientes es $\Delta/((m+1)(m+2))$. La cota anterior sirve, pues
$$
   (\Delta/((m+1)(m+2)))^8\, T_m^{1/2}\ge T_m^{1/3}
$$
para $s$ grande uniformemente en $m$, y $n$ satisface la restricción de encuentro. Para pasar a la ley de equilibrio se prueba primero el mismo orden con la recta redondeada de pendiente $r$ desde un horizonte cualquiera entre $T_j$ y $T_{j+1}$, con el paso terminal desde $T_j$, absorbiendo el error de redondeo. Se promedia en el horizonte remoto y se usa la convergencia de las leyes en un corte prefijado junto con sus relojes posteriores independientes, como en (EntreRectas). Al excluir los fallos hasta un nivel fijo, el costo restante se acota por la suma desde ese nivel hasta infinito, lo que justifica la cobertura en la propia realización del equilibrio.

Cada una de esas dos diferencias lineales de horizonte $T$ se desvía hacia afuera del intervalo de (SumaPeso), incluso con el margen de dos, con probabilidad $\le C\exp(-(\log s)^{b_1})$ para cualquier $b_1$ fijo eligiendo $C_2$ suficientemente grande. Para verificarlo en la ley **ordinaria** de los relojes, comparamos la diferencia desde la recta de pendiente $r+\Delta$ por arriba con el equilibrio de pendiente $r+2\Delta$, y la de $r-\Delta$ por abajo con $r-2\Delta$. Los órdenes se comprueban por el mismo encuentro. Esta vez en el horizonte $T$ la entrada de equilibrio tiene sobre $O(T)$ filas de su cono error de la aproximación lineal a lo sumo $d_0\Delta^4 T/100$ salvo probabilidad pequeña a escala $s$, por (ListaRara) de [orden](#capitulo-75) y $\sqrt T(\log s)^C=o(\Delta^4 T)$ para todo $C$ fijo. Por tanto las restricciones de los desplazamientos de las dos pendientes se mantienen con la misma holgura, tomando si hace falta una tolerancia menor en (Gauss). La suma ordinaria de la pendiente de comparación satisface el control por (ListaRara), con $2\Delta n=O(1)$ de error en el centrado.

Esta última prueba sólo estimó la probabilidad de un evento de la recta determinista en una losa de duración $T$, de modo que se le aplica (PruebaPeso) con duración $T+\ell$. Lo mismo se hace para cada prueba del encaje con duración $T_{m+1}+\ell$. Escogiendo $b_1>b_0+B+1$, la absorción del costo de duración y la suma en $m$ dan (SumaPeso). Las coberturas salvo nulo a sitios fijos valen para la medida escrita por condicionamiento en el futuro y Tonelli.


### 4. Uso a tiempos distintos

Sea $s$ una duración de referencia. Si las duraciones $a$, las antigüedades $\ell$, el umbral $z$ y el número de pruebas son a lo sumo $\exp((\log s)^C)$ y $\log a\ge(\log s)^{1/C}$ para una constante $C>1$, se concluye lo siguiente. Intersectando con $D_i\le z$, el costo en $\mu$ de los fallos de (BandaEstirada) y (AhorroCaracteristico) en cualquiera de esas pruebas hacia destinos fijados por el futuro, en las $a$ unidades anteriores a $u-\ell$, es pequeño a escala $s$ multiplicado por $A$. Se permiten las restricciones del enunciado por separado para distintas escalas con un mismo $C$.

En efecto para los fallos que ya son pruebas de relojes, sirve (PruebaPeso) con la duración hasta $u$. En [bandas §1](#capitulo-76) se usa (SumaPeso) para cada comparación de la entrada, pudiendo elegir $b_0$ tan grande como se quiera antes de fijar la potencia del logaritmo del umbral. Dicho umbral se absorbe en $a^{2/3}$ o su versión para la duración intermedia, pues ésta es al menos $\sqrt a$. En [bandas §2](#capitulo-76) el control del máximo lineal $W_y$ y el del restringido $V_y$ ya se probaron como eventos de los relojes. Entonces para $X_y$ y los premios de los óptimos del equilibrio basta el control de la posición de entrada de ambas clases de óptimos y (SumaPeso) en la entrada sobre longitudes $\le 2R_a+2$. Se puede pasar directamente por el máximo restringido **sin** truncamiento inferior, pues con fallo pequeño el restringido truncado está cerca de $ja>0$. Los errores espaciales $\sqrt{R_a}(\log a)^{C'}$ son $o(\sqrt a/L_a^3)$ para todo $C'$ fijo. Las probabilidades ordinarias de los máximos en [bandas §2](#capitulo-76) se demostraron con margen de un factor $L_a$ en el umbral final. Esto verifica la afirmación sin aplicar una ley espacial ordinaria a un ganador.

<a id="capitulo-78"></a>

## 78 · Aristas estrictas para dos destinos en el espacio y el tiempo

[Nota original](forma/aristas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para el equilibrio ordinario, localmente en $r<r_*$, demostramos la versión de (AristaCercana) de [Objetivo 1 §81](../prueba_objetivo.md) que necesitamos. Los dos destinos $F,G$ son fijos y sus tiempos pueden ser distintos. Usamos $F,G$ también para sus valores finales desde la entrada estacionaria. Durante todo el cálculo se usan alturas enteras, ancladas antes de las losas y las modificaciones. Trasladamos a cero el menor de los tiempos terminales.

### 1. La arista y su precio

En el corte $u\in[-N,0)$ escribimos $P_k,Q_k$ para los premios futuros hacia $F,G$. Para $j=i+1$ usamos en [testigos](#capitulo-77)
$$
 \begin{aligned}
 J_i(u)&=\{P_i,Q_j\text{ finitos},\ P_i+Q_j>P_j+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad
 D_i=\max_k(h_k(u)+b_{i,k})-h_i(u).
 \end{aligned}
$$
En particular $b_{i,i},b_{i,j}\ge0$ y $\mu(1)<\infty$ por el cono de $F$. El resultado, con $B=100$ en el peso, es
$$
  \boxed{\qquad
       A=\sup_{z\ge0}\frac{\mu(D_i\le z)}{\exp((\log(2+z))^{100})}\le C ,
                 \qquad N>0.\qquad}
 \tag{AristaLibre}
$$
La constante es independiente de ambos destinos y tiempos. El alto exponente del logaritmo no se optimiza.

**Un nivel en cada corte.** Para todo entero $l$ clasificamos las filas viables en $Q_k\le P_k+l$ y $Q_k>P_k+l$, y llamamos $M_l^F,M_l^G$ a los máximos en las dos partes de $h_k+P_k$ y $h_k+Q_k$ respectivamente. El vacío da $-\infty$. Ambos son no decrecientes en el corte, como en [tiempo §3](#capitulo-69) siguiendo la continuación óptima de su propio lado. Una fila viable pertenece a una de las dos partes si al menos uno de los premios es finito.

Para cada corte y nivel hay a lo sumo una arista con $J_i$ y
$$
                        Q_i-P_i\le l<Q_j-P_j.
 \tag{UnCruce}
$$
Para tiempos iguales es Monge, en la orientación correspondiente de los dos destinos. Para tiempos distintos, supongamos primero que $F$ es el destino temprano, de fila $x$. La segunda clase, entre las filas con acceso a $F$, se caracteriza porque para algún $y$ en el corte temprano,
$$
        H(k,y)+C_y>H(k,x)+l,
$$
donde $C_y$ es el premio desde $y$ hacia el destino tardío y $H$ va del corte $u$ al temprano. Para $y\le x$ esto es un intervalo inicial en esa lista de filas, y para $y\ge x$ uno final, por Monge y el intercambio que garantiza los accesos al comparar. Las filas con acceso a $F$ forman un intervalo, porque la cadena de avances más rápida desde cada fila intermedia puede seguir un camino que llega a $x$ desde una fila menor. Las filas restantes con acceso sólo a $G$ pertenecen todas a la segunda clase. Por tanto la primera clase es un intervalo en la lista viable. Si $G$ es el destino temprano, se intercambian los papeles y se usa el complemento con nivel $-l-1$ por integralidad. Ahora es la segunda clase la que forma un intervalo. En ambos casos se prueba (UnCruce), incluyendo los accesos unilaterales. No se presupone un orden global de los dos premios de tiempos diferentes.


### 2. Escalas y competidores

Definimos $g_0(y)=\lceil\exp((\log(2+y))^4)\rceil$ sólo en esta prueba. Para $z\ge0$ tomamos enteros
$$
 \begin{gathered}
 h=r_0\lceil1+z\rceil,\qquad
 P=g_0(h),\qquad W=10P,\qquad Z=W^4,\\
 L=g_0(Z),\qquad S=2L g_0(L),\qquad a=S/2 .
 \end{gathered}
 \tag{EscalasLibres}
$$
El parámetro $h$ sin índice es una tolerancia y $P$ sin índice una duración. Escribimos $D(s)=\exp(\kappa\sqrt{\log s})$, $R_s=s/D(s)^8$ como en [bandas](#capitulo-76). En cada paso de $h$ a $P$, de $Z$ a $L$ y de $L$ a $a$, el $D$ del tiempo siguiente domina toda potencia del parámetro precedente. Todos los logaritmos involucrados están acotados por $C(\log(2+h))^{64}$.

Llamamos error a un costo $\le C_b A\exp(-(\log h)^b)$ para cada $b>0$ fijo. Se admite multiplicar por cualquier potencia fija de $S$, de $\exp((\log(2+Z))^{100})$ o de sus análogos con otros exponentes de logaritmo fijos. Por [testigos §§1–4](#capitulo-77), en presencia de $D_i\le Z$ se pagan como errores los fallos de bandas y de ahorro característico a duraciones $P,L,a,S$ en las pruebas que siguen. También se pagan como errores los fallos pequeños a escala $h$ de sucesos de relojes en esas losas y los excesos de gradientes por encima de $h$ en sitios prefijados o fijados por el futuro a antigüedades deterministas. Para los sucesos de relojes se usa (PruebaPeso), para gradientes (SitioPeso). La elección de un índice posterior a la observación de la losa requerirá una unión sobre la lista completa.

Escribimos $Y=h_i(u)$ y omitimos el tiempo en $h_k(u)$. Sea $E$ la conjunción
$$
 \begin{aligned}
 h_k+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
 h_k&\le Y+Z,\qquad b_{i,k}\le Z,\qquad h_k+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{aligned}
 \tag{Cercar}
$$
Así $E$ implica $D_i\le Z$. Mostramos
$$
                  \mu(D_i\le z)\le C\mu(E)+\text{error}.
 \tag{MoverArista}
$$
En las $P$ unidades pasadas añadimos para cada prueba por separado un Poisson de tasa $12h/P$ en la banda determinista de radio $R_P$ hacia $i$. Con $D_i\le z$, salvo error, un óptimo original hacia $i$ queda dentro de ella por (BandaEstirada). La cantidad de nuevos cobros disponibles en la fila ocupada por ese camino tiene media $12h$, así que se pueden ganar $6h$ con probabilidad condicional al menos $3/4$. La densidad de la ley aumentada respecto de la ordinaria en la banda de volumen $V$ es $e^{-\lambda V}(1+\lambda)^m$, con $\lambda=12h/P$ y $m$ el conteo aumentado al evaluarla tras la adición. Se tiene $\lambda^2 V\le C h^2/D(P)^8$. Por Chernoff la probabilidad de densidad superior a dos bajo la ley aumentada es pequeña a escala $h$. En efecto el logaritmo tiene media $O(\lambda^2 V)$, y una desviación constante exige variar el conteo en al menos $d/\lambda$, con costo $\le C\exp(-d'\min(1/(\lambda^2 V),1/\lambda))$. Este suceso en términos del reloj ordinario y los auxiliares se descuenta bajo $D_i\le z$ por (PruebaPeso).

Fuera de errores la adición no mejora sitios a distancia mayor que $W$, pues la banda está en $[i-2P,i+2P]$ y un avance adicional de $8P$ en tiempo $P$ a tasa a lo sumo dos cuesta una probabilidad exponencialmente pequeña. En las filas a distancia $\le W$ el número máximo de cobros hacia cada una a tasa a lo sumo dos es $\le 40P$ salvo fallo exponencial por (Cam). Se imponen también $|\eta|\le P$ en radio $60P$ en el corte inicial y el final ordinario. Por comparación con la vertical los cambios de alturas en el corte cuestan entonces $\le C P^2$, y las diferencias ordinarias desde $i$ en radio $W$ están acotadas en módulo por $C P^2$. Con $D_i\le z$ esto da también $b_{i,k}\le z+C P^2$ allí. Así, con la ganancia en $i$, se obtiene (Cercar) en el ambiente aumentado. Conservando la densidad hasta dos y retirando el resto de condiciones se deduce (MoverArista).


### 3. Cajas ocupadas por una trayectoria

Fijamos en $u-S$ el perfil de entrada y fijamos el futuro posterior a $u$. Elegimos un óptimo $\chi$ desde esa entrada hacia $i$ en $u$ por prioridad determinista de certificados. Cada certificado da la lista de cobros y decisiones, admitiéndose omitir marcas verticales, sin que ello mejore el óptimo. Se permite la lista vacía. El cono finito permite elegir primero el mejor premio y luego por un orden medible de las listas que no depende de las otras marcas.

Por Mecke múltiple, a lista insertada $\pi$ fija, el suceso $E_\pi$ de que se cumpla $E$ y se elija esa lista es decreciente en las marcas del fondo. En efecto la selección prohíbe certificados preferibles, los cuales de existir se conservan al agregar marcas. El valor de $Y$ en (Cercar) se sustituye por el de $\pi$, denotado $Y_\pi$, sin más restricciones que cotas superiores sobre las otras alturas. Cuando se integran las probabilidades de $E_\pi$ sobre las listas, la entrada y el futuro, con los pesos de $\mu$, se obtiene precisamente $\mu(E)$. Esta operación se puede efectuar primero por número de marcas, palabra de decisiones y filas, integrando los tiempos ordenados. Se usa Tonelli. Así no se aplica asociación condicionando en un suceso de buen comportamiento del entorno.

Dividimos las $S$ unidades en $S/L$ tramos de duración $L$. En cada uno tomamos cajas de anchura $\lceil R_L\rceil$ en la coordenada $x-i+c(u-t)$ para la fila $x$ al tiempo $t$, con paredes en múltiplos de esa anchura. Se conservan las cajas que tocan $[-4R_S,4R_S]$ en esa coordenada. Sea $\mathcal B$ su unión, usando bordes semiabiertos para las medidas, de volumen $\le C S R_S$. En cada tramo se retiran todas las cajas conservadas cuyo cierre toca $\pi$, incluyendo ambos sitios en un avance y ambos lados de un corte temporal. Escribimos $\mathcal U_\pi$ para las retiradas y $\mathcal R_\pi$ para las restantes. No hay marcas de la lista en $\mathcal R_\pi$.

Una lista es regular si en cada tramo se retiran a lo sumo $C_0$ cajas, con $C_0$ grande fijo. El costo de $E$ con $\chi$ no regular es un error. Por (BandaEstirada) en las últimas $S$ unidades basta considerar en los cortes todas las filas en radio $3S$. Hacia cada una en cada tramo aplicamos (BandaEstirada) a duración $L$, con costo total de fallo admitido por [testigos §4](#capitulo-77). Como cada prefijo de $\chi$ realiza la altura ordinaria, el rango en coordenada lateral en cada tramo es $\le 2R_L+2$ fuera de esos fallos. Esto basta para la regularidad. Las secciones de $\mathcal U_\pi$ tienen en ese caso tamaño $\le C R_L$.


### 4. Rivales lejanos

Sea $Q_\pi$ el evento de que exista una trayectoria desde la entrada a alguna fila a distancia $\le W$ de $i$ en $u$, con valor incluyendo la entrada al menos $Y_\pi-2Z$ y tiempo de ocupación de $\mathcal R_\pi$ al menos $S/4$. Se permiten las marcas de la lista. Probamos
$$
                    \mu(E)\le 4\mu(E,Q_\chi^c)+\text{error}.
 \tag{RivalExterior}
$$
Para cada lista fija en Mecke aumentamos en $\mathcal R_\pi$ la tasa del fondo en $\lambda=40Z/S$. Si antes se tenían $E_\pi$ y $Q_\pi$, al testigo de $Q_\pi$ se le pueden agregar cobros de media al menos $10Z$, sin cambiar su movimiento. Con fallo $\le C e^{-dZ}$ se alcanza un valor superior a $Y_\pi+Z$, que impide $E_\pi$. Usando también la monotonía de $E_\pi$ se tiene, antes de cualquier condicionamiento en la selección,
$$
      \mathbb P_+(E_\pi)\le
       \mathbb P(E_\pi,Q_\pi^c)+C e^{-dZ}\mathbb P(E_\pi).
$$
El último término reintegrado es un error por $\mu(E)\le w(Z) A$.

La densidad de $\mathbb P_+$ multiplica a $\mathbf1_{E_\pi}$ bajo la ley ordinaria. En $\mathcal R_\pi$ el conteo del fondo es el de todos los relojes pues allí no hay marcas de la lista. De vuelta en el ambiente original exigimos para $\mathcal B$ y cada caja por separado que el conteo se aparte del volumen $V$ en a lo sumo $(1+\sqrt V)(\log S)^{B_2}$, donde $B_2$ se toma tan grande como haga falta para el exponente de error solicitado. Chernoff y (PruebaPeso) lo permiten, pues el costo de probabilidad antes de ponderar es $\le C\exp(-d(\log S)^{B_2})$ por prueba, y el número de cajas es polinómico en $S$. Para una lista regular restamos de la unión sólo $O(S/L)$ cajas. El logaritmo de la densidad en módulo en esa realización es
$$
 \begin{aligned}
 &\le C\lambda^2 S R_S+
    C\lambda(\log S)^{B_2}\big(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\big)\\
 &\le C Z^2/D(S)^8+
    C Z(\log S)^{B_2}\big(D(S)^{-4}+D(L)^{-4}\big)=o(1).
 \end{aligned}
$$
Se usaron los volúmenes máximos de las cajas, aumentando constantes para el uno en la tolerancia. Con (EscalasLibres), $D(L)$ domina a $Z$ y a toda potencia de $\log S$ juntas. Para cada exponente prefijado basta entonces que $h$ sea suficientemente grande. La integral de la izquierda de la comparación de $\mathbb P_+$ es al menos $\mu(E)/2$ menos errores, lo que da (RivalExterior). En (RivalExterior) y lo que sigue las estimaciones se requieren sólo para $h$ grande según el exponente de error elegido. Para $h$ acotado se amplían las constantes usando $\mu(E)\le w(Z) A$.

### 5. Rivales cercanos y disjuntos

Sea $Q_\pi'$ la existencia en una de las dos mitades de longitud $a$ de una trayectoria sin cobros de $\pi$ en la mitad, que llegue a radio $3S$ de $i$ al final de la mitad, ocupe $\mathcal U_\pi$ por tiempo al menos $a/2$ y tenga premio centrado a precio $r$ al menos $-\sqrt a/D(a)^2$. Entonces
$$
                         \mu(E,Q_\chi')\le\text{error}.
 \tag{RivalInterior}
$$
En efecto sólo se necesitan las listas regulares. A lista fija la prueba es creciente en el fondo y $E_\pi$ es decreciente. Por Harris la probabilidad de intersección está acotada por el producto. Se puede justificar Harris para los relojes por los conteos en celdas de refinamientos finitos y convergencia de martingalas, acoplando los puntos uniformes de manera creciente en cada conteo. La prueba sobre el fondo fresco tiene probabilidad pequeña a escala $a$ por (PocoTiempo) de [bandas](#capitulo-76), pues $C R_L\le D(a)$ eventualmente y hay $O(S)$ destinos en la lista. Al reintegrar el otro factor da a lo sumo $\mu(E)\le A w(Z)$, absorbido en el error.


### 6. El conteo

En $E$, salvo errores, pedimos $|h_j-Y|\le h$ y que todos los óptimos de equilibrio hacia las filas en radio $W$ de $i$ durante la losa estén contenidos en $\mathcal B$, en radio $3S$ en el corte medio y con premio centrado en cada mitad al menos $-\sqrt a/D(a)^2$. Para ello se usan [testigos §4](#capitulo-77), $W=o(R_S)$, y la prueba de ambas mitades para todos los sitios de corte en la lista de radio $3S$. Los prefijos realizan la altura ordinaria y las dos mitades se leen con sus propias entradas de equilibrio.

Elegimos el nivel $l$ entero más cercano a $b_*=Q_j-P_i$ en el intervalo de (UnCruce). En $E$ su distancia a $b_*$ es $\le Z+1$, porque $Q_i-P_i-b_*\le b_{i,i}\le Z$ y $b_*-(Q_j-P_j)\le b_{i,j}\le Z$. Las diferencias $F-Y-P_i$ y $G-Y-Q_j$ están respectivamente en $[0,Z]$ y $[-h,Z]$ usando $i,j$ como competidores. Luego
$$
       |l-(G-F)|\le5Z,\quad M_l^F(u)\ge F-Z,\quad
                                   M_l^G(u)\ge G-2Z .
 \tag{NivelesLibres}
$$
Los ganadores de ambos lados están en radio $W$ por (Cercar), pues más lejos tendrían precio corregido más altura a lo sumo $Y-3h$. Sus alturas ordinarias son al menos $Y-Z-h\ge Y-2Z$.

Supongamos además que no ocurren $Q_\chi,Q_\chi'$. Si ninguno de los dos máximos aumentara durante la losa, unos óptimos desde sus ganadores al comienzo permanecerían en sus propios lados y realizarían en cada corte la altura ordinaria y el máximo de su lado. En efecto, perder la clasificación a lo largo de una continuación óptima es imposible por empalme, y un puntaje mejorado al llegar a un corte aumentaría el máximo correspondiente. Para estos dos caminos vale el argumento de (OrdenEncuentros) de [extinción de marca §5](../extincion_marca.md). Si se puede pasar del primero al segundo siguiendo un trozo de $\chi$ entre encuentros, se obtiene $M_l^G\le M_l^F+l$. Las alturas en los encuentros son las ordinarias y se usa la comparación de premios del primer origen. Si se puede pasar del segundo al primero, se obtiene $M_l^G>M_l^F+l$ por el segundo origen. No pueden ocurrir ambos órdenes. Por tanto en una de las dos mitades uno de los caminos evita a $\chi$ por completo, contando los instantes anterior y posterior a las marcas. El argumento se desarrolla antes de ambos destinos.

Ese camino termina la losa con altura al menos $Y-2Z$ y permanece en $\mathcal B$. Como no se cumple $Q_\chi$, pasa menos de $S/4$ en la parte exterior a las cajas retiradas. En la mitad disjunta ocupa las retiradas por al menos $S/4=a/2$, sin cobrar allí marcas de la lista y con el premio requerido por $Q_\chi'$. Esto es imposible. Alguno de los dos máximos aumentó durante las últimas $S$ unidades.

El conteo final se hace en una sola realización, con las alturas ancladas antes de $-N-S$. Por (NivelesLibres) hay a lo sumo $10Z+1$ niveles en todo el intervalo, ya que $G-F$ es común. A nivel fijo (UnCruce) deja a lo sumo una arista por corte. El último aumento de uno de los dos máximos antes del corte tiene valor posterior a distancia $\le2Z$ de su cota final, por (NivelesLibres). Cada máximo no decreciente tiene a lo sumo $2Z+1$ aumentos así por integralidad, aun con un salto desde $-\infty$, y cada aumento se cobra por longitud de tiempo a lo sumo $S$. El cono en el horizonte extendido es finito. Sumando y usando (MoverArista), (RivalExterior) y (RivalInterior) se obtiene
$$
              \mu(D_i\le z)\le C S Z^2+C' e^{-\log h} A .
$$
Las constantes aquí son uniformes en $r_0$ una vez grande, pues las pruebas sólo usan $h$ y $z\le h$. Elegimos $r_0$ fijo con $C'/r_0\le1/2$. Se tiene $\log(S Z^2)\le C_{r_0}(1+\log(2+z))^{64}$. Al dividir por $w(z)$ y tomar supremos se sigue $A\le C''+A/2$, con $A$ finito de antemano. Queda (AristaLibre).

### 7. Amplitudes de contacto

En los símbolos de [tiempo §2](#capitulo-69) para la pareja ordenada $F,G$, si $X_F>0$ y $d_G>d_F$ entonces $J_i$ y $D_i\le f_i(u-)$ se cumplen en el ambiente sin las dos inserciones. En efecto escribimos $b_i'=h_i+f_i$ para la nueva altura en $i$. La primera condición da $b_i'+P_i>F$ y $d_F=(1+P_j-P_i)^+$, y la segunda implica $1+b_i'+Q_j>G$, $d_G\le(1+Q_j-Q_i)^+$. Así $P_i,Q_j$ son finitos y hay desigualdad estricta de la arista, aun sin accesos cruzados. Además $F-P_i\le b_i'$ y $G-Q_j\le b_i'$ por integralidad. El máximo en $D_i$ es $\max(F-P_i,G-Q_j)$, como se quería.

Sea $m_i=f_i+f_{i+1}$ y $k_i$ la cantidad de antecesoras en la unidad anterior, en el sentido de [tiempo §3](#capitulo-69). Se obtiene para algún $d>0$
$$
      \int_{-N}^0\mathbb E\sum_i
       \mathbf1_{\{X_F>0,\ d_G>d_F\}} e^{d(m_i+k_i)}\,du\le C .
 \tag{ContactoLibre}
$$
En cada clase $n\le m_i+k_i<n+1$ basta $D_i\le n+1$. Si $n$ es grande, o bien uno de los dos gradientes tiene módulo al menos $n/4$, o $k_i\ge n/4$. Se aplican (SitioPeso) o (PruebaPeso) a duración uno con (TamanoPasado) de [Objetivo 1 §79.3](../prueba_objetivo.md). El factor $w(n+1)$ es $e^{o(n)}$ y se elige $d$ suficientemente pequeño. La cota vale para cada orientación de los destinos. En particular no requiere que el posterior sea el de la izquierda.

<a id="capitulo-79"></a>

## 79 · Momentos difusivos sin logaritmos ni hipótesis de curvatura

[Nota original](forma/difusivo.md) · [Índice](#índice-de-la-demostración)

**Sin (CU), uniforme en compactos de $r<r_*$, equilibrio ordinario.** Se tienen para todo $p\ge1$ fijo y $t\ge0$, $n\ge1$,
$$
 \begin{aligned}
    \|J_0(t)-t v(r)\|_p&\le C_p\sqrt{1+t},\\
    \left\|\max_{0\le k\le n}|S_k-rk|\right\|_p&\le C_p\sqrt n .
 \end{aligned}
 \tag{DifusivoLibre}
$$
Además la varianza de las sumas espaciales cumple
$$
          \liminf_{n\to\infty}
          \inf_{r\in K}
          \left\{\frac{\operatorname{Var}_{\mu_r}S_n}n
                          -\frac{v(r)}{v'(r)}\right\}\ge0
 \tag{PisoLibre}
$$
en cada uno de esos compactos $K$.

### 1. El intercambio con el momento de la corriente

Volvemos a [tiempo](#capitulo-69), con $p\ge2$ par, $Y=J_0(t)-t v(r)$, $f_i=1+\eta_i^+$ y el mismo potencial para el test $Y^{p-1}$. Demostramos
$$
       \big|\mathbb E[(f_0(t)-v(r))Y^{p-1}]\big|
                        \le C_p(1+\|Y\|_p^{p-2}).
 \tag{ActividadDifusiva}
$$
A $t>0$ se conservan la fila remota y el horizonte polinómicos de [tiempo §1](#capitulo-69), de modo que (ComienzoTiempo), (FilaLejana) en esa prueba y las áreas en las duraciones positivas cuestan $O_p(1)$, ahora con $p$ fijo. Los bordes en cero y $t$ se acotan por el lado derecho de (ActividadDifusiva) por Hölder con (GradExp), sin truncar. Para las áreas anteriores a cero necesitamos el costo ponderado de las parejas de tiempos arbitrarios.


Sea $I_{ak}$ un área de (AreasTiempo), y $B_i=m_i+k_i$ con la notación de (ContactoLibre). Denotamos por $\nu$ la medida de densidad $I_{ak}$ respecto del producto de tiempo en $[-T,0)$, conteo de filas y ley ordinaria. Se tiene
$$
 \begin{aligned}
   \nu\{B_i\ge l\}&\le C e^{-d l},\\
   \int_{\{B_i\le l\}}(|Y|+2m_i)^p\,d\nu
                              &\le C l^3\,\mathbb E(|Y|+4l)^p
                                  \qquad(l\ge1\text{ entero}).
 \end{aligned}
 \tag{DosPesos}
$$
La primera usa [ContactoLibre](#capitulo-78) y $I_{ak}\le m_i^2$, reduciendo $d$. La segunda es la parte truncada de [tiempo §3](#capitulo-69), sin costo de la excepción. Se contraen las antecesoras en la unidad pasada, se convierte la doble marca en par real y se cuentan los niveles en el máximo estricto. Al imponer $B_i\le l$ hay a lo sumo $2l+1$ niveles por realización con la misma diferencia final. La ley cuesta a lo sumo $\mathrm e(l+1)$ y el área a lo sumo $l$ por nivel cruzado. El cambio de $Y$ es $\le2l$ y, al retirar las restricciones, el nuevo $Y$ se evalúa en esa misma realización ordinaria para todos los pares. Esto demuestra la cota para el peso de orden $p$.

Si $p>2$, por Hölder en la medida $\nu$,
$$
 \begin{aligned}
 \int (|Y|+2m_i)^{p-2}\,d\nu
  &\le C\sum_{l=1}^\infty e^{-2d(l-1)/p}
     (l^3\mathbb E(|Y|+4l)^p)^{1-2/p}\\
  &\le C_p(1+\|Y\|_p^{p-2}).
 \end{aligned}
$$
Se separó en $l-1<B_i\le l$. Para $p=2$ basta la masa total. Al sumar las parejas se obtiene (ActividadDifusiva).

### 2. El tiempo y el espacio

Con $m_p(t)=\mathbb E|Y|^p$ el generador de [tiempo §4](#capitulo-69) y Hölder para los términos con al menos dos factores de $f_0$ dan
$$
                   m_p'(t)\le C_p(1+m_p(t))^{1-2/p}.
$$
En efecto cada término de orden $k\ge2$ en $f_0$ cuesta a lo sumo $C_p\|Y\|_p^{p-k}$, y el término de primer orden se estimó en §1. Por continuidad absoluta local y la regla de la cadena para $(1+m_p)^{2/p}$ se tiene el primer enunciado de (DifusivoLibre).

Tomamos $t=n/c$, $c=v'(r)$, con $Y$ de esa duración. En la misma realización sea $Q=h_{-n}(0)-h_0(0)-rn$. Por [AhorroCaracteristico](#capitulo-76),
$$
           \|Y-Q\|_p\le C_p\sqrt n\,\exp(-d\sqrt{\log(2+n)}) .
 \tag{CompararCorriente}
$$
En efecto $Y-Q=h_0(t)-h_{-n}(0)+rn-tv(r)$ y $ct=n$. En la excepción se usa la norma de orden $2p$ de tamaño $O_p(n)$ de la suma y de la corriente, y que el fallo es menor que toda potencia inversa. La estimación espacial sigue por traslación, la triangular y el encadenamiento diádico de [espacio §3](#capitulo-70) a orden mayor que dos. Para órdenes no pares se usa la monotonía de las normas.

Por [ConvexoColas](#capitulo-57) se tiene $\|Y\|_2\ge\sqrt{t v(r)}$. La desigualdad triangular inversa con (CompararCorriente) da (PisoLibre), incluso con error $C\exp(-d\sqrt{\log(2+n)})$. No se ha usado la prueba con actividad espacial de [varianza](manuscrito_equilibrio.md#capitulo-1), cuya versión inicial exigía (CU).


### 3. Consecuencias directas

1. Bajo la ley ordinaria de [I], para $r,r+\delta\in K$ con $0<\delta\le1$, la primera discrepancia espacial hacia la derecha $J_\delta$ y el tiempo hasta la primera discrepancia de salida $\mathcal T_\delta$ satisfacen
$$
 \mathbb P\{J_\delta>n\}+\mathbb P\{\mathcal T_\delta>n\}
           \le C_p(1+\delta^2 n)^{-p},\qquad p>0.
 \tag{ObjetivoLibre}
$$
En efecto la coincidencia de las sumas o de las corrientes en el acoplamiento ordenado implica en una marginal una desviación de al menos $d n\delta$, con $d>0$ por la cota inferior de $v'$ en el casco convexo de $K$. Basta (DifusivoLibre) y Markov de orden al menos $2p$ para $n\delta^2\ge1$. Luego las normas de todo orden positivo fijo son $O_p(\delta^{-2})$. Esto prueba en particular la estimación de vacío (Objetivo) de [I] sin (CU). La deducción de presión cúbica de [I] a partir del vacío requiere verificar sus otras hipótesis.

2. En (BalanceUmbral) de [umbral](#capitulo-71) basta ahora $b_m=\sqrt m$ en la cota de la suma de raíces. En [adelantar](#capitulo-67) se toman por tanto $n=\lceil C_0 h^{-2}\rceil$ y $T=C_1 n^2$. Los mismos costes de fallo de $1/4$ de cada prueba se obtienen con (DifusivoLibre) y $\lambda_m(T)\le C(m^2/T)^{1/3}$. Esto da
$$
     u_b-u_a\ge d h^2,\qquad
        |g'(x)-g'(y)|\le C |x-y|^{1/2}
 \tag{MedioApoyo}
$$
en las notaciones y los compactos respectivos de esas pruebas.

3. El perfil interpolado de (IB), de valores $(h_k-h_0+rk)/\sqrt n$ en $k/n$, es ajustado en $C_{\rm loc}(\mathbb R)$. Las pendientes pueden variar en $K$. En efecto para los incrementos a distancia $d$ en la coordenada reescalada se tiene norma $p$ acotada por $C_p\sqrt d$ por (DifusivoLibre) y traslación. Para menos de un paso la interpolación da $C_p d\sqrt n$ dentro de una celda y se puede partir en dos si se cruza un nodo. Basta el criterio de Kolmogórov a $p>2$. En cada límite a pendientes $r_n\to r$ el incremento a distancia $l$ en cualquier orientación domina en orden convexo a una normal centrada de varianza $l v(r)/v'(r)$. En efecto a distancia $m$ entera se usa (CompararCorriente), el test convexo Lipschitz sobre la corriente centrada con el signo pertinente, (ConvexoColas) desde cero y el límite normal de la Poisson. Se toma $m=\lfloor ln\rfloor$ con redondeo de los dos extremos por (GradExp). Pasan los primeros momentos por (DifusivoLibre). La ley conjunta del límite requiere más trabajo.


De hecho para todo límite $B_*$ a pendientes $r_n\to r$ y $a,b\ge0$,
$$
      B_*(a+b)\ \ge_{\rm cx}\
        B_*(a)+\sqrt{b\,v(r)/v'(r)}\,N ,
 \tag{IncrementoComparador}
$$
donde $N$ es normal estándar independiente del primer sumando. Aplicamos (ConvexoColas) en la pendiente $r_n$ desde tiempo cero con $m=\lfloor an\rfloor$ en esa fórmula y tiempo $t=\lfloor bn\rfloor/v'(r_n)$, centrando y cambiando de signo para las alturas. Por (CompararCorriente), la variable de la izquierda antes del cambio de signo y de la normalización es, con error $o(\sqrt n)$ en primera norma, la suma centrada de gradientes desde $1-\lfloor bn\rfloor$ hasta $\lfloor an\rfloor$. Por traslación tiene la ley requerida tras normalizar. A la derecha se conserva la independencia por convergencia de las leyes producto. Para $b=0$ la afirmación es inmediata. Es una comparación de leyes unidimensionales que no establece independencia entre incrementos del propio límite.

<a id="capitulo-80"></a>

## 80 · Máximos dentro de una franja y oscilación de equilibrio

[Nota original](forma/franja.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Sean $z$ una pendiente interior, $c_z=v'(z)$, $j_z=v(z)$. En el equilibrio ordinario ponemos
$$
 X_z(t)=h_{\lfloor c_z t\rfloor}(t)-h_0(0)
               +z\lfloor c_z t\rfloor-j_z t,\qquad
 U_z(T)=1+\sup_{0\le t\le T}\mathbb E|X_z(t)|.
$$
Las versiones con cualquiera de los dos redondeos y las traslaciones a cualquier punta tienen la misma cota con constante uniforme por (GradExp). Las constantes en toda la nota son uniformes en compactos de pendientes interiores. Se usa [DifusivoLibre](#capitulo-79) para la parte espacial.

Para una franja determinista de $0\le t\le T$ que en cada tiempo tiene por sección las filas $|i-c't-b|\le R$, $0\le c'\le1$, $R\ge1$, sea $P_z$ la parte positiva del supremo de
$$
              Z_z(\pi)=H(\pi)+z\Delta i-j_z\tau
$$
entre trayectorias contenidas, de duración $\tau\le T$ y **tiempo final fijo** $T$, sin fijar ninguna de las dos filas. El máximo vacío tiene parte positiva cero. Vale
$$
    \boxed{\qquad
       \mathbb P\{P_z>x(U_z(T)+\sqrt R)\}\le C e^{-d x},
                  \qquad x\ge0 .
    \qquad}
 \tag{FranjaLibre}
$$
Vale también fijando el tiempo inicial en vez del final. El radio controla el tamaño del soporte de las listas que se utilizarán. No se exige que el centro se mueva a la velocidad $c_z$.


### 1. Un tránsito desde una lista localizada

Tomemos una lista determinista $A$ de soporte viable no vacío en un intervalo de longitud $\le 2R+6$. Escribimos $A_s$ para la propagación hacia atrás durante $s$ **sin restricción**, $V_z(A)=\mathbb E\max_i(A_i+h_i)$ para la entrada ordinaria anclada en $h_0=0$, y
$$
                    M_s=V_z(A_s)-V_z(A)-j_zs .
$$
Es la martingala de [oscilación](#capitulo-72). Para toda $s\le T$ vale
$$
               \mathbb E M_s^+=\mathbb E M_s^-
                    \le C(U_z(T)+\sqrt R) .
 \tag{ListaFranja}
$$
En efecto, a relojes fijos, $V_z(A_s)$ es la media de $\max_i(A_i+h_i(s))$ desde una entrada ordinaria independiente. Con $m=\lfloor c_zs\rfloor$, $V_z(A)+zm$ es la media de $\max_i(A_i+h_{i-m}(0))$ en esa entrada. Al restar se puede acotar el módulo por la esperanza condicional del máximo de
$$
             |h_i(s)-h_{i-m}(0)+zm-j_z s|
$$
sobre las filas del soporte. Al promediar los relojes, se usa una fila de referencia para el tránsito y las dos oscilaciones espaciales de los extremos, de primera norma $\le C\sqrt R$ por (DifusivoLibre). No se necesita una comparación de alturas en la fila aleatoria que realiza el máximo.

### 2. Recortar la lista y volver a empezar

Se comienza a tiempo final con precio $z i$ en todas las filas de la sección ampliada a radio $R+2$, y $-\infty$ en las demás. Leemos hacia atrás sólo caminos que permanezcan en la franja ampliada. Así obtenemos listas $\widehat A_s$ que en cada marca realizan la actualización inversa restringida a la sección, y al salir una fila del intervalo la eliminan. Una fila recién incorporada entra con $-\infty$ hasta que exista un camino. Se eligen las secciones continuas por la derecha en el tiempo de lectura, lo que no quita ningún camino de la franja original por la ampliación. Los instantes deterministas de cambio de las secciones son casi seguramente distintos de los de las marcas. Si se pierde todo el soporte, la lectura termina y el valor posterior es $-\infty$.

Mientras hay soporte, la variable
$$
                   Y_s=V_z(\widehat A_s)-j_z s
$$
sólo puede subir en una marca. Su salto positivo es a lo sumo $j_z$ por comparación con la misma marca sin restricción desde la lista actual y (UnDestino) de [conectores](#capitulo-58). Además $Y_0\le C\sqrt R$ por (DifusivoLibre), restando en la media la altura corregida de cualquier fila fija de la sección.

En una parada $\sigma\le T$ antes de la pérdida de soporte, la ganancia posterior de $Y$ desde su valor en la parada está dominada por la martingala sin restricción desde la lista actual, que bajo los relojes aún no revelados tiene la ley de §1. Es la propiedad fuerte de Markov y la monotonía de la propagación inversa. Por Doob para la parte positiva y (ListaFranja), la probabilidad condicional de subir alguna vez en lo que resta por $2C(U_z(T)+\sqrt R)$ es a lo sumo $1/2$. Después de cada subida de esa magnitud se repite el argumento y el exceso por salto es acotado. De aquí la cola exponencial para el máximo de $Y$, incluyendo el valor inicial. Por Jensen, $V_z(\widehat A_s)$ domina el máximo de $\widehat A_s(i)-zi$ sobre las filas, es decir el premio con el precio de los avances. Se obtiene (FranjaLibre). Se permiten los límites de valores en un corte, justo antes o después de una marca.

Si se fija el inicio, se invierten el tiempo y el signo de la fila como en [oscilación §3](#capitulo-72). En la lista invertida la llegada puede diferir de la negación del origen en una fila. Durante la trayectoria, entre dos marcas consecutivas la fila de la lista invertida corresponde a la de la siguiente marca en el sentido original, mientras que en la original corresponde a la anterior. Difieren en a lo sumo una fila al corregir el signo, también en las dos puntas. La lista vertical vacía se incluye. Por tanto se amplía una fila la franja reflejada y se paga a lo sumo $|z|$ en el precio. Esto da la otra orientación de (FranjaLibre).

<a id="capitulo-81"></a>

## 81 · Réplicas y una escala local para la fluctuación característica

[Nota original](forma/replicas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Con las convenciones de [franja](#capitulo-80), tomamos $r-h,r,r+h$ en un compacto interior de pendientes, $0<h\le1$, y duraciones hasta $T$. Sean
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
La posibilidad de tomar $\epsilon$ arbitrariamente pequeño es importante al combinar escalas. El argumento usará las normas espaciales de [DifusivoLibre](#capitulo-79) en ambos signos.

### 1. El costo de salir de la franja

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

### 2. La cola negativa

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

### 3. Contracción por comparación de dos copias

Si a lo largo de una sucesión $U/b\to\infty$, se tiene
$$
                         U_r(T)=o(U).
 \tag{ReducirFranja}
$$
En efecto $\sqrt R/U=(hU)^{-1/2}\to0$. Para cualquier $t\le T$ y $a\ge1$ fijo comparemos dos destinos separados por $\lceil 4 C_0 aR\rceil$ en la misma realización. Los dos valores de $X$ difieren en norma uno en $O(\sqrt{aR})=o(U)$. En cada destino, salvo probabilidad $\le C_q a^{-q}$, todos los óptimos están en su franja, por (SalirFranja) y (DeficitFranja). Entonces $X$ y $W_y(a)$ difieren a lo sumo en la oscilación inicial de primera norma $O(\sqrt{aR})$. Las variables $W_y(a)$ son independientes. Para hacer explícito el argumento de concentración, truncamos esas variables y $X$ a $[-B U,B U]$ con $B$ fijo. La truncación envía $-\infty$ al extremo inferior y es 1-Lipschitz entre valores finitos. La segunda norma de la diferencia de las dos truncaciones de $W_y(a)/U$ tiene cuadrado de límite superior a lo sumo $C_q B^2 a^{-q}$, por las comparaciones anteriores y acotación. Por independencia e igualdad en ley es dos veces la varianza de cada truncación.

De nuevo por la comparación en un sitio, y tomando $a\to\infty$ después del límite superior, se obtiene varianza tendiente a cero para $X/U$ truncada a $[-B,B]$. Por (MomentoFranja) a orden cuatro se retira la truncación haciendo crecer $B$. Como $X$ está centrada, resulta $\mathbb E|X|/U\to0$ para cualquier elección de $t\le T$. El caso $t=0$ es inmediato. Se sigue (ReducirFranja). Ahora si (Retroaccion) fallara se podrían encontrar $U_r(T)/b\to\infty$ y $U_r(T)>\epsilon\max(U_{r-h}(T),U_{r+h}(T))$, contradicción.


### 4. Una versión explícita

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

<a id="capitulo-82"></a>

## 82 · Regularidad de potencia de la velocidad

[Nota original](forma/potencia_v.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para todo intervalo compacto $K\subset(-\infty,r_*)$ existen $\alpha>0$ y $C<\infty$ tales que
$$
                    \boxed{\quad |v'(x)-v'(y)|
                                   \le C|x-y|^\alpha,\qquad x,y\in K .\quad}
 \tag{PotenciaV}
$$
Se trabaja con la ley ordinaria al usar equilibrios. La prueba combina [réplicas](#capitulo-81) y [franja](#capitulo-80) con el conteo de velocidades extremas de [módulo estirado](#capitulo-74). Con [DifusivoLibre](#capitulo-79) disponible, una comparación estacionaria permite sustituir tanto las prolongaciones por semilla como el control de los cambios de dirección al seleccionar la escala.

### 1. Una sucesión de ventanas que no se ensanchan

Ampliamos $K$ a un intervalo compacto interior $K'$ con margen positivo y extendemos $v'$ fuera de $K'$ de manera constante por cada lado. Escribimos $w_h(x)=v'(x+h)-v'(x-h)$ usando esa extensión y
$$
                     m(h)=\max_{x\in K}w_h(x),\qquad h>0.
$$
Si falla (PotenciaV), para $\alpha_i\downarrow0$ positivas menores que $1/2$ podemos elegir $s_i\downarrow0$ y $r_i\in K$ de modo que
$$
       w_{s_i}(r_i)=m(s_i),\qquad
       m(y)\le m(s_i)(y/s_i)^{\alpha_i}\quad(y\ge s_i).
 \tag{ElegirAncho}
$$
En efecto $\sup_h m(h)/h^{\alpha_i}=\infty$ por usar como centros los puntos medios de pares en $K$. Maximizamos sobre $h$ mayores o iguales a un umbral pequeño positivo, logrando un valor mayor que $i$. El máximo existe por continuidad y el comportamiento en infinito. Un maximizador tiende a cero por la cota $m\le1$. Se puede extraer para tener descenso estricto.


Suprimimos el índice y escribimos $r=r_i$, $s=s_i$. Tomamos $h=\eta_i s$ donde $\eta_i\to\infty$, $\eta_i^{\alpha_i}\to1$ y $h\to0$, por ejemplo $\eta_i=\min(e^{1/\sqrt{\alpha_i}},s_i^{-1/2})$. Ponemos
$$
 \begin{aligned}
       a&=v'(r-s),\quad b=v'(r+s),\quad w=b-a,\qquad
       c=v'(r),\quad j=v(r),\\
       B&=1/h,\qquad R=B^2,\qquad T=R/w .
 \end{aligned}
$$
Para todo $A\ge1$ fijo, $w_{Ah}(r)=(1+o(1))w$. En particular para $e=a,b$, $\xi=-1,1$ respectivamente y $z=r+\xi A h$,
$$
      v(z)-j-\xi Ah e\le o(1) A h w,\qquad
                     0\le j-re-g(e)\le s w=o(B/T).
 \tag{ExtremosPotencia}
$$
La primera cota se obtiene integrando la derivada hasta la pendiente exterior. La segunda usa el apoyo $r+\xi s$ y la oscilación de $v'$ en el intervalo interior. Los límites se toman a $A$ fijo.

Además existe $C$ independiente de $A$ tal que, para la sucesión suficientemente avanzada según $A$,
$$
              \sup_{|z-r|\le A h} U_z(T)\le C B .
 \tag{ZonaPotencia}
$$
En efecto, para $z$ en esa ventana y $k$ entero se tiene
$$
       w_h(z+kh)\le w_{(|k|+A+1)h}(r)
                     \le w\big((|k|+A+1)\eta_i\big)^{\alpha_i}.
$$
La suma con pesos $2^{-|k|}$ dividida por $w$ tiene límite superior a lo sumo tres, por convergencia dominada para cada $A$. Aplicando (AnchuraLocal) en un intervalo intermedio entre $K$ y $K'$ con la misma extensión queda (ZonaPotencia). Por (MomentoFranja), $w_h(r)\le2w$ y el control de los dos vecinos, se tienen también todas las normas fijas $O_p(B)$ para $X_r(t)$, $t\le T$. Para un desplazamiento entero $m$ a distancia $\le C_0 R$ de $ct$, el mismo control vale para la diferencia estacionaria centrada por $jt-rm$, sumando un incremento espacial por (DifusivoLibre).


### 2. Los premios en las listas de posiciones

Fijamos $e=a$ o $b$ y $N$ losas consecutivas de longitud $T$. Para la losa $k$, $0\le k<N$, y $n\in\mathbb Z$ usamos franjas de recta central $eu+nR$ a tiempo absoluto $u$. Para cada entero $l\ge1$, en la franja de radio $l R$ sean los cuatro máximos positivos de (FranjaLibre), para precios $r$ y $z=r+\xi A h$ y con el tiempo inicial o el final fijo en el extremo correspondiente de la losa. Todos están restringidos a esa losa. Por (ZonaPotencia) y (FranjaLibre), dividiendo cada uno por $\sqrt l\,B$ se tienen colas exponenciales uniformes. Sea $Y_{kn}$ el supremo en $l$ de la suma de los cuatro máximos dividida por $B l^{3/4}$. Entonces
$$
             \mathbb P(Y_{kn}>x)\le C e^{-d x},\qquad x\ge0 ,
$$
por la suma de $C e^{-d' x l^{1/4}}$ para $x\ge1$. Las familias de distintas losas son independientes. Las constantes son independientes de $A$ desde un índice de la sucesión que puede depender de $A$.

Con probabilidad tendiente a uno en $N$, para todo diádico $q\ge1$ y toda lista de enteros $n_0=0,n_1,\ldots,n_{N-1}$ de variación total a lo sumo $qN$, se cumple
$$
                        \sum_{k=0}^{N-1} Y_{k,n_k}^4
                                      \le C N\log^4(2+q).
 \tag{ListaPremios}
$$
En efecto la existencia de $m$ tiempos de esa lista con $Y>x$ tiene probabilidad a lo sumo
$$
    \binom Nm 2^m\binom{qN+m}m (C e^{-d x})^m
                  \le [C_1 q (N/m)^2 e^{-d x}]^m.
$$
Se cuentan únicamente los tiempos exigidos y los incrementos de los índices **entre esos tiempos** desde cero. La independencia requerida sólo es temporal. Para $j'\ge0$ entero tomamos $x=C_2\log(2+q)+j'$ y $m=\lceil N e^{-d j'/4}\rceil$. Con $C_2$ grande el corchete es $\le(2q)^{-1}e^{-d j'/2}$. Es sumable en $q$ diádico y $j'$, y la potencia $m$ lo hace tender a cero para cada pareja fija. Fuera de esa unión el número de excedencias es menor que $m$ y por tanto $\le N e^{-d j'/4}$. Sumar las cuartas potencias por niveles prueba (ListaPremios).

### 3. Variación mínima de un camino largo

Para cada $\mu>0$ fijo, en toda la sucesión suficientemente avanzada, con probabilidad tendiente a uno en $N$ existe un camino $\pi$ desde $(0,0)$ a $(\lfloor eNT\rfloor,NT)$ tal que
$$
 \begin{aligned}
 Z(\pi)&\ge-2sw NT ,\\
 Q&=\frac1N\sum_{k=0}^{N-1} D_k\le\mu,\quad
 D_k=R^{-1}\sup_{0\le u\le T}
                  |i(kT+u)-i(kT)-eu| .
 \end{aligned}
 \tag{VariarPotencia}
$$
Aquí $Z$ usa precio $r$ y duración de cada trayecto al que se aplica. Primero se fija $A$ grande a partir de $\mu$. La primera propiedad sola se obtiene por (PuenteForma) de [cruces](#capitulo-53) y (ExtremosPotencia), dado que $N$ crece a todos los parámetros fijos.

Para un camino de esos extremos tomamos $n_k$ entero más cercano a $(i(kT)-ekT)/R$. La variación de la lista es a lo sumo $(1+Q)N$. En cada losa cortamos en el extremo del desvío en módulo, empleando la marca en una sola de las piezas según el lado del corte. Como en (PartirExtremo) de [módulo estirado](#capitulo-74) se usa el precio $z$ en cada pieza con $\xi(\Delta i-e\tau)>0$, y $r$ en las otras, pues $\tau$ denota la duración de esa pieza. La suma de las partes positivas así escogidas es al menos $(R N Q-1)/2$ por los extremos globales y por los cortes en los desvíos máximos. Toda la losa se recorre en la franja de índice $n_k$ con $l_k=2+\lceil D_k\rceil$. Por (ExtremosPotencia),
$$
  \frac{Z(\pi)}{N B}\le
      \frac1N\sum_k l_k^{3/4}Y_{k,n_k}
              -\frac A2\left(Q-\frac1{RN}\right)+o(1) A .
$$
El primer término es $\le C(1+Q)^{3/4}\log(3+Q)$ por Hölder y (ListaPremios) con el siguiente diádico. Para $Q\ge\mu$ se puede tomar $A$ tan grande que ese término es $\le A Q/4$ uniformemente. Avanzamos en la sucesión y luego en $N$, usando $sw T/B=s/h\to0$. Queda excluido $Q\ge\mu$ para los caminos del primer requisito, lo que prueba (VariarPotencia).


### 4. Exceso pequeño en una tira delgada

Sea $P(\delta)$ la parte positiva del supremo de $Z$ en duración $T$ dentro de una tira de radio $2\delta R$ y velocidad $e$, con centro arbitrario y puntas libres. Entonces para algún $\lambda>0$
$$
        \lim_{\delta\downarrow0}\limsup_i
            \sup_{\text{centros},\,e}\log\mathbb E e^{\lambda P(\delta)/B}=0 .
 \tag{TiraPotencia}
$$
Basta probar la pequeñez uniforme de $\mathbb P(P(\delta)>\epsilon B)$ en esos límites para todo $\epsilon>0$, por (FranjaLibre) y (ZonaPotencia) con precio $r$. Fijemos como referencia dos filas enteras $x,y$ a tiempos cero y $T$, a distancia a lo sumo uno de los extremos de la recta central. En el equilibrio ordinario a pendiente $r$,
$$
           X=h_y(T)-h_x(0)+r(y-x)-jT
$$
está centrada y tiene segunda norma $\le C B$ por §1. De aquí $\mathbb P(X>\epsilon B/2)\le 1-d_\epsilon$ para algún $d_\epsilon>0$, como en [ventanas §3](#capitulo-73).

Dentro de un radio $\alpha R$ de la recta central se ubican al menos $\lfloor c_1\alpha/\delta\rfloor$ traslaciones enteras de la tira de radio $2\delta R$ separadas en sus relojes para $\alpha>0$ pequeña fija, $\delta$ suficientemente pequeña y $i$ grande. El éxito de una a nivel $\epsilon B$ implica $X>\epsilon B/2$ salvo que la suma de las oscilaciones espaciales centradas a ambos tiempos, en radio $\alpha R+2$ de $x,y$, supere $\epsilon B/2$. En efecto la altura en la punta de llegada se minora usando la trayectoria exitosa y la altura de su partida. Por (DifusivoLibre) esas oscilaciones sumadas tienen primera norma $\le C(\sqrt\alpha B+1)$. Fijamos $\alpha$ suficientemente pequeña para que la excepción cueste $\le d_\epsilon/2$ a $i$ grande. De aquí la probabilidad de que fallen todas las tiras es al menos $d_\epsilon/2$. Los éxitos dependen sólo de los relojes en las tiras, de modo que son independientes y tienen la misma probabilidad. Hacer $\delta$ pequeña prueba (TiraPotencia).

### 5. Trayectorias en cada extremo

A cada $\epsilon,\delta>0$ fijos y cualquiera de las velocidades extremas, la probabilidad de que en la tira de radio $\delta R$ haya un camino de duración $T$ con $Z\ge-\epsilon B$ tiende a uno uniformemente en su centro.

Si hubiese una probabilidad de fallo $p>0$ como cota inferior en una subsucesión, tomemos $\eta>0$ con $4\eta<\min(\delta,1)$. Para un camino de (VariarPotencia) redondeamos ahora los centros a paso $\eta R$, manteniendo el centro anterior hasta que la posición lateral dista más de un paso y eligiendo entonces el centro más cercano. El mismo argumento de [velocidades §2](#capitulo-59) deja variación de la lista en unidades del paso $\le3\mu N/\eta$, con una cantidad de listas de tasa logarítmica $o_{\mu/\eta\to0}(1)+o_{N\to\infty}(1)$. Fuera de un conjunto $E$ de a lo sumo $\mu N/\eta$ losas ($D_k>\eta$), la trayectoria está en la tira de su nuevo centro de radio $2\eta R$.

Para una lista fija, por traslación y la holgura entre los radios, hay al menos $pN/2$ fallos en esas $N$ tiras salvo probabilidad $e^{-d_p N}$. Además por (TiraPotencia) la suma de los máximos positivos en las $N$ tiras es a lo sumo $\epsilon p NB/16$ salvo probabilidad $e^{-d_{\epsilon,p}N}$ al elegir $\eta$ suficientemente pequeña. Ambas estimaciones son por Chernoff e independencia entre losas a lista fija. Tomando $\mu/\eta$ pequeño se mantienen con probabilidad tendiente a uno simultáneamente en las listas, y se tiene $\mu/\eta\le p/4$.

En $E$ volvemos a los centros de §3 a paso $R$. Como $\sum_{k\in E}l_k\le 3|E|+\mu N$ y $Q\le\mu\le1$, por (ListaPremios) y Hölder, el costo de la suma de las ganancias positivas en esas losas en unidades de $NB$ es $\le C(\mu/\eta)^{3/4}$. Esta cuenta vale simultáneamente para **todo** conjunto de excepciones admisible. Tomamos $\mu$ tan pequeña que cueste a lo sumo $\epsilon p/16$. Los parámetros se fijan en el orden $p,\epsilon,\delta$, luego $\eta$, después $\mu$ y finalmente $A$ en §3. Aunque $A$ dependa de $\mu$, la constante de (ListaPremios) es uniforme para cada elección desde un índice suficientemente avanzado. Quedan al menos $pN/4$ fallos que cuestan cada uno $\epsilon B$ fuera de las excepciones. El premio total en unidades de $NB$ es $\le-\epsilon p/8$, contradictorio con (VariarPotencia) pues $s/h\to0$. Esto demuestra la afirmación.

### 6. Contradicción por la longitud entre las dos filas de salida

Para cada $e=a,b$ tomamos $m_e=\lfloor eT\rfloor$ y
$$
             X_e=h_0(T)-h_{-m_e}(0)+r m_e-jT .
$$
Por §5, a cada $\epsilon,\delta>0$ fijos se puede usar una trayectoria hacia el entorno del destino cero desde el entorno de $-m_e$, de pérdida $\le\epsilon B$ y errores de posición $\le\delta R+1$, con probabilidad tendiente a uno. En ese suceso $X_e^-$ se paga por $\epsilon B$ y las dos oscilaciones espaciales de las puntas. En el fallo se usa la segunda norma $\le C B$ de §1. Por ello
$$
            \limsup_i \mathbb E|X_e|/B\le2\epsilon+C\sqrt\delta ,
$$
usando el centrado. Se concluye $\mathbb E|X_e|=o(B)$ para ambos extremos.

Al restar a destino común resulta $\mathbb E|S_n-rn|=o(B)$ con $n=m_b-m_a=R+O(1)$. Esto es imposible por (PisoLibre) y (DifusivoLibre) en cuarta norma, que por interpolación dan un piso uniforme $d\sqrt n$ en primera norma. Así queda demostrado (PotenciaV).

<a id="capitulo-83"></a>

## 83 · Pérdida de movilidad a tiempos menores que la escala local

[Nota original](forma/inmovilidad.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para pendientes $r$ en un compacto interior, escribimos $c=v'(r)$, $j=v(r)$, $w_h=v'(r+h)-v'(r-h)$. Usamos el tránsito centrado $X_r(t)$ de [franja](#capitulo-80). Sea una sucesión con $h\downarrow0$, $B=h^{-1}$, $R=B^2$, $r$ variable y $T>0$ tal que
$$
                        T w_h/R\longrightarrow0 .
 \tag{Corto}
$$
Mostraremos un fenómeno rígido en esta sucesión, y en [duplicación](#capitulo-84) veremos que (Corto) se conserva al multiplicar $h$ por una constante fija. Toda la prueba usa la ley ordinaria de la recta.

### 1. Una mejora de la estimación local

Para todo $s\ge0$, sin promediar sobre centros vecinos, se tiene
$$
              \sup_{|z-r|\le h/2}U_z(s)
                   \le C(B+h s w_h) .
 \tag{LocalExacto}
$$
En efecto para un punto $z$ del interior de $[r-h,r+h]$ usamos (Retroaccion) de [réplicas](#capitulo-81) con paso $(h-|z-r|)/2$ y $\epsilon=1/4$. Al seguir la rama que maximiza, después de $l$ pasos la distancia al borde es $\ge 2^{-l}(h-|z-r|)$. Toda oscilación empleada está acotada por $w_h$. La suma de los costos para $|z-r|\le h/2$ es a lo sumo $C\sum_{l\ge0}4^{-l}(2^l B+h s w_h)$. Se itera a parámetros fijos. El resto va a cero para cada $s$ por ejemplo por (DifusivoLibre) en tiempo y espacio. Esto demuestra (LocalExacto).

En particular para $0\le s\le R/w_h$ y $|z-r|\le h/4$, utilizando paso $h/4$ en (MomentoFranja), (SalirFranja) y (DeficitFranja),
$$
 \begin{gathered}
   \mathbb E |X_z(s)|^p\le C_p B^p,\\
   \mathbb P\{\text{algún óptimo de equilibrio a destino fijo sale de su
                 franja de radio }aR\}\le C_p a^{-p},\qquad a\ge1.
 \end{gathered}
 \tag{EscalaPropia}
$$
La franja se centra a velocidad $v'(z)$ y las constantes son uniformes en **toda** la duración indicada. Por (Corto) se incluye $s=NT$ para cada $N$ fijo a partir de un índice dependiente de $N$.


### 2. Una losa corta tiene un camino de costo pequeño

Sea $m=\lfloor cT\rfloor$. Para cada $\delta,\epsilon>0$ fijos, hacia la celda $|y-m|\le\delta R$ con tiempo final $T$ existe con probabilidad tendiente a uno un camino desde tiempo cero de precio
$$
                   Z_r=H(\pi)+r\Delta i-jT\ge-\epsilon B .
 \tag{CasiGratis}
$$
El origen es libre y la celda se puede trasladar por cualquier entero.

Si la ausencia tuviera probabilidad al menos $p>0$ en una subsucesión, tomemos un intervalo de $N$ losas, dirección $c$ y destino $\lfloor cNT\rfloor$. Por (EscalaPropia), con probabilidad $\ge 9/10$ hay un camino de precio total $\ge -D B$ confinado en $|i(u)-cu|\le D R$ para $D$ grande fijo independiente de $N$. En efecto usamos un óptimo de equilibrio y la oscilación de entrada en la franja por [DifusivoLibre](#capitulo-79). Por (FranjaLibre) en ambas orientaciones y (LocalExacto), fijamos además $D'$ grande tal que con probabilidad $\ge 9/10$ todos los prefijos y los sufijos en esa franja, con inicio cero o final $NT$ fijos respectivamente, tienen precio $\le D'B$. De nuevo $D'$ no depende de $N$.

En cada losa se cubre la sección final de la franja con $k=k(D,\delta)$ celdas trasladadas. Por asociación de sucesos decrecientes la probabilidad de ausencia en todas las celdas es al menos $p^k$. Para la asociación se puede truncar a un número finito de filas y usar el paso a Poisson de Harris o la asociación de procesos de Poisson. Al abrir el origen a todas las filas basta el límite monótono. Entre losas hay independencia. Fijemos $M$ entero con $M\epsilon>D+2D'$. Para un $N$ fijo suficientemente grande, la probabilidad de que se dé la ausencia conjunta en $M$ losas consecutivas supera $1/2$, por grupos disjuntos de $M$ losas. Pero en ese caso el camino del primer requisito, si se da también el segundo, tiene precio total a lo sumo $(2D'-M\epsilon)B<-D B$. Esto prueba (CasiGratis).


### 3. Las traslaciones que se podrían repetir

Por diagonalización podemos tomar $\delta=\epsilon=\delta_i\downarrow0$ en (CasiGratis), con $i$ el índice de la sucesión. Elegimos por los relojes de la losa una pareja de extremos y un camino testigo en el éxito, con una regla que se traslada con la celda. En el fallo asignamos extremos $0,m$ sin exigir camino. Se puede buscar por distancia creciente de la fila inicial al cero y desempatar por el menor índice y luego por el orden de los saltos de la lista, que es finita en las filas de acceso. Denotemos por $D_i$ la fila inicial. Para mostrar que $D_i/R\to0$ en probabilidad vamos a usar el mismo procedimiento a través de $k$ losas con $k$ fijo arbitrario.

En un equilibrio ordinario fijamos el destino $k m$ en la última losa. Se busca el testigo hacia la celda de ese centro, se usa como nuevo centro su fila inicial en el corte anterior y así sucesivamente. Llamemos $x_l$ a esos centros en orden temporal, $x_k=km$. Por independencia de los relojes de cada losa respecto de los posteriores y traslación por enteros,
$$
              x_{l-1}=x_l-m+D_{i,l},\qquad
              x_0=\sum_{l=1}^k D_{i,l}
$$
con los $D_{i,l}$ independientes de ley $D_i$, independientes también del perfil a tiempo cero. Ponemos
$$
 \begin{aligned}
   X^{(k)}&=h_{km}(kT)-h_0(0)+rkm-jkT,\\
   S(x)&=h_x(0)-h_0(0)+rx .
 \end{aligned}
$$
La variable $X^{(k)}$ está centrada y tiene segunda norma $\le CB+C\sqrt{k}$ por (EscalaPropia) y (DifusivoLibre), ya que el error en la fila de llegada es a lo sumo $k$. La cota de límite superior para $\|X^{(k)}\|_2/B$ es independiente de $k$.

En el éxito de todas las búsquedas,
$$
                     X^{(k)}\ge S(x_0)-k\delta_i B-\sum_{l=1}^k O_l ,
$$
donde $O_l$ es la oscilación corregida por $r$ a tiempo $lT$ en radio $\delta_i R+1$ alrededor de $x_l$. El centro depende sólo de las losas posteriores, de modo que $\mathbb E O_l\le C(\sqrt{\delta_i} B+1)$. El fallo de alguna búsqueda tiene probabilidad $o(1)$ para cada $k$ fijo. En el fallo no se requiere ninguna norma sobre $S(x_0)$, pues el fallo y $x_0$ los determinan las losas y la entrada está centrada en todas las filas. Tomando partes positivas en el éxito y usando que la primera norma de cada $S(x)$ es al menos $d\sqrt{|x|}$ para $|x|$ suficientemente grande, obtenemos
$$
           \limsup_i\mathbb E\left[
                 \sqrt{|x_0|/R}\,\mathbf1_{\{\text{éxito de las }k\}}\right]
                                \le C
 \tag{SumaTraslaciones}
$$
con $C$ independiente de $k$. El piso de primera norma resulta de (PisoLibre) y la cuarta norma de (DifusivoLibre) por interpolación, y al centrar se divide por dos para la parte positiva.

En particular $D_i/R$ es ajustada al tomar $k=1$. Pasando a cualquier límite $D$ se obtiene de (SumaTraslaciones) por truncación y por la convergencia de leyes producto
$$
                    \mathbb E\sqrt{|D_1+\cdots+D_k|}\le C
                 \qquad(k\ge1)
$$
para copias iid. Esto implica $D=0$ casi seguramente. En efecto las sumas son ajustadas, por lo que sus funciones características son equicontinuas en cero. Puesto que son $\phi_D(u)^k$, se tiene $|\phi_D|=1$ cerca de cero. La variable es constante y el ajuste fuerza la constante cero. Queda demostrado $D_i/R\to0$ en probabilidad.


### 4. Un límite cero para el tránsito y para los excesos

Para toda sucesión $|z-r|\le h/4$,
$$
                        \|X_z(T)\|_1=o(B).
 \tag{TransitoInmovil}
$$
En efecto en el testigo de §3 se tiene $\Delta i=cT+o_{\mathbb P}(R)$ y
$$
       Z_z= Z_r+(z-r)(\Delta i-cT)
              -T(v(z)-v(r)-(z-r)c)\ge-o_{\mathbb P}(B)
$$
con probabilidad tendiente a uno, pues $T h w_h=o(B)$. El testigo arranca a distancia $o_{\mathbb P}(R)$ del cero y termina a esa distancia de $\lfloor v'(z)T\rfloor$. Por (DifusivoLibre) a ambos extremos, primero a radio $\eta R+2$ fijo en unidades de $R$ y después $\eta\downarrow0$, los errores espaciales son $o_{\mathbb P}(B)$. Luego la parte negativa del tránsito es $o_{\mathbb P}(B)$ y por (EscalaPropia) es también $o(B)$ en media. Basta el centrado.

Para una celda inicial de radio $o(R)$ en torno a cero, todos los prefijos de cualquier duración en $[0,T]$ desde allí, **sin restricción espacial posterior**, tienen $Z_z\le o_{\mathbb P}(B)$ simultáneamente. Vale el mismo resultado para todos los sufijos con llegada en una celda de radio $o(R)$ en torno a $m$. Se permiten traslaciones por enteros y las dos caras de una marca. Para los sufijos se usa la lista de precios $zi$ en la celda final. La martingala $M_s$ de [franja §1](#capitulo-80) satisface
$$
                  \mathbb E|M_T|\le\mathbb E|X_z(T)|+o(B)
$$
por la misma resta de dos máximos, ahora con oscilaciones espaciales $o(B)$ en las dos puntas. El valor inicial $V_z(A)$ es $o(B)$ por la oscilación espacial y el anclaje. Jensen y Doob dan la afirmación a todas las duraciones. Para los prefijos basta la inversión de las listas con un error de una fila y $|z|$ en el precio como en [oscilación §3](#capitulo-72).

Por lo tanto existe una sucesión determinista $\eta_i\downarrow0$, con $\eta_i R\ge2$, tal que con probabilidad tendiente a uno hay una trayectoria que cumple los tres requisitos
$$
 \begin{aligned}
        |i(u)-cu|&\le\eta_i R\qquad(0\le u\le T),\\
        |Z_r(\text{prefijo})|&\le B,\qquad
        |Z_r(\text{sufijo})|\le B
                       \qquad\text{en cada corte}.
 \end{aligned}
 \tag{Barrera}
$$
En efecto se usa el testigo de §3, con ambas puntas en celdas deterministas de radio $o(R)$ con probabilidad tendiente a uno. En la descomposición en prefijo y sufijo, los dos precios $Z_r$ son $\le o_{\mathbb P}(B)$ y la suma es $\ge -\delta_i B$, de modo que los dos son también $\ge-o_{\mathbb P}(B)$. Se aplica el mayorante a los prefijos a $z=r\pm h/4$ para obtener en todos ellos
$$
              (h/4)|\Delta i-cu|\le o_{\mathbb P}(B)+h T w_h .
$$
Aquí $\Delta i$ es el avance hasta el tiempo $u$. Esta estimación y el origen del testigo dan el primer requisito ampliando $\eta_i$ si hace falta. El suceso de existencia en (Barrera) es medible en los relojes de esa franja.

### 5. El costo de una conexión transversal

Con tiempo inicial cero y final $T$, consideremos dos celdas de radio $o(R)$ con centros $a,b$ tales que $|b-a-cT|/R\to d>0$ finito. Para cada $L>0$ fijo,
$$
     \mathbb P\{\exists\,\pi\text{ entre las celdas con }Z_r\ge-LB\}
                                  \longrightarrow0 .
 \tag{CruceCostoso}
$$
Por traslación y redondeo basta tomar $b=m$, $a/R\to d$ o $-d$ pasando a subsucesiones. En el suceso escrito, el tránsito $X_r(T)$ es al menos $S(\lfloor a\rfloor)-LB$ menos las oscilaciones en ambas puntas, que son $o_{\mathbb P}(B)$. Por [difusivo §3](#capitulo-79), la probabilidad de $S(\lfloor a\rfloor)>(L+1)B$ tiene límite inferior positivo. En efecto en cada límite subsecuencial, tras extraer también la pendiente, la ley domina en orden convexo una normal no degenerada, de modo que tiene soporte superior no acotado. Se usa Portmanteau en el intervalo abierto. Este último suceso es independiente de la existencia de conexión. Una subsucesión con probabilidad de conexión separada de cero contradiría (TransitoInmovil).

<a id="capitulo-84"></a>

## 84 · La variación de la velocidad es una medida duplicante

[Nota original](forma/duplicacion.md) · [Índice](#índice-de-la-demostración)

**Teorema sin (CU).** Para cada intervalo compacto de pendientes interiores $K$ existen $C<\infty$ y $h_0>0$ tales que
$$
       \boxed{\quad
       w_{2h}(r)\le C w_h(r),\qquad
       w_h(r)=v'(r+h)-v'(r-h),\qquad r\in K,\quad 0<h<h_0 .
       \quad}
 \tag{Duplicacion}
$$
Equivale localmente a la comparabilidad de los incrementos de $v'$ en intervalos adyacentes de igual longitud. Se deducirá de [inmovilidad](#capitulo-83) por un argumento de cruces a muchas distancias. No se usa la densidad de la medida $d v'$.

### 1. Exceso de precio al llegar a cada celda

Usamos las notaciones y la sucesión de (Corto), $B=1/h$, $R=B^2$, $m=\lfloor cT\rfloor$. Denotamos $a_n=n\lceil R\rceil$, $n\in\mathbb Z$. La celda $n$ de entrada tiene centro $a_n$ y la de salida centro $a_n+m$. El radio en ambas es $2\eta_i R$ con $\eta_i$ de (Barrera). Para la salida $n$ sea $Y_n$ la parte positiva del supremo de $Z_r/B$ sobre caminos de duración $T$ hacia esa celda sin restricción de origen. Entonces para $A\ge1$
$$
 \begin{aligned}
      \mathbb P(Y_n>A)&\le C e^{-d\sqrt A},\\
      \mathbb P\{\text{algún camino hacia la celda de salida }n
        \text{ sale de }|x-a_n-cu|\le A R,\ Z_r\ge-LB\}
                            &\le C_L e^{-d_L\sqrt A}.
 \end{aligned}
 \tag{LlegaCelda}
$$
En la segunda línea $L$ es fijo, $x$ es la fila a tiempo $u$ y los caminos son de duración $T$. Basta repetir (SalirFranja) y (ExcesoFranja) de [réplicas](#capitulo-81) sin altura de entrada. Detallamos la uniformidad en toda la celda. Para desvío máximo entre $sR$ y $2sR$, $s$ grande, cortamos en el máximo. En el sufijo el desvío del desplazamiento respecto de $c$ por la duración es al menos $(s-2)R$. Cambiamos allí a precio $r\pm h/4$, descontando al menos $(s-2)B/4-h T w_h$ en la cota de $Z_r$. La suma de máximos positivos en la franja de radio $2sR$ de prefijo a precio $r$ y sufijo a los dos precios desplazados tiene cola exponencial en unidades de $\sqrt s B$, por (LocalExacto) y (FranjaLibre). Esto permite la suma diádica desde $A$ para $A$ grande según $L$. En la primera línea se usa además la franja central de radio $A R$ y el precio $r$ sin cambio. No hay suma sobre destinos de la celda.

### 2. Variables para cada par de barreras

Fijemos $L>1$. Para $\sigma=1,-1$ consideremos los pares de índices $n=\sigma(2l+1)$, $n'=\sigma(2l+2)$ con $l\ge0$. Denotemos por $G_l^\sigma$ el indicador de que

* en ambas rectas trasladadas por $a_n,a_{n'}$ existen las barreras de (Barrera),
* de la celda de entrada $n'$ a la de salida $n$ no hay camino con $Z_r\ge-LB$.

Por (Barrera) y (CruceCostoso), $\mathbb E G_l^\sigma\to1$ uniformemente en $l$ y los dos signos a $L$ fijo. Se pone
$$
       V_l^\sigma=Y_n+Y_{n'}+4-LG_l^\sigma .
$$
Todas las normas fijas son uniformemente acotadas con constantes dependientes de $L$. Para todo $p\ge2$, $k\ge1$,
$$
        \left\|\sum_{l=0}^{k-1}(V_l^\sigma-\mathbb E V_l^\sigma)\right\|_p
                                   \le C_{L,p}\sqrt k .
 \tag{SumarCeldas}
$$
Para comprobarlo, se restringen las definiciones a la unión de las franjas de esos dos centros de radio $A R$, $A\ge4$, con la condición de permanecer dentro de la unión en todas las búsquedas. No se modifican las barreras. Por (LlegaCelda) la variable $V_l^\sigma(A)$ así obtenida coincide con la original salvo probabilidad $\le C_L e^{-d_L\sqrt A}$. La diferencia tiene norma $p$ a lo sumo $C_{L,p}e^{-d_{L,p}\sqrt A}$ por Hölder. Para $A$ fijo son variables independientes en cada clase módulo $\lceil 4A+8\rceil$ por la separación espacial a cada tiempo. Para variables centradas independientes con normas $p$ acotadas por $b$, la norma $p$ de la suma de $k$ términos cuesta $\le C_p\sqrt k\,b$, por simetrización y la desigualdad de Khintchine. Se aplica por clases y se suma sobre las clases por la triangular, primero a $A=4$ y luego a las diferencias centradas entre $2A$ y $A$ con $A$ diádico. La suma de los costos dividida por $\sqrt k$ es finita por la exponencial. Se pasa al límite en norma $p$, demostrando (SumarCeldas).

### 3. Un camino desde lejos

Para el destino $m$ y un origen entero $x\ne0$ con $\sigma=\operatorname{sign}(x)$ pongamos
$$
          k=\max\left(0,\left\lfloor
                     \frac{|x|/\lceil R\rceil-1}{2}\right\rfloor\right).
$$
Toda trayectoria desde $x$ a $m$ en duración $T$ satisface
$$
                  Z_r/B\le Y_0+\sum_{l=0}^{k-1} V_l^\sigma .
 \tag{PasarBarreras}
$$
También se usa $k=0$ para $x=0$. La prueba es simultánea en todos los orígenes.

En efecto para cada par con $G_l^\sigma=1$ elijamos sus dos barreras y conservemos solamente esas parejas. Las barreras están estrictamente ordenadas, pues sus radios son $o(R)$. Al inicio el camino está más alejado de cero que todas ellas del lado $\sigma$, y al final del lado opuesto de todas. Tomamos en orden desde la más lejana hasta la más cercana un punto de encuentro con cada una. Existen en ese orden por los saltos de una fila y la conservación del orden entre barreras. En una marca se usa la fila después del salto y, al pegar dos piezas allí, la marca del corte sólo se cobra en la primera. Las trayectorias cobran la marca de su fila posterior, tanto al llegar desde otra fila como al quedarse.

Para cada tramo entre encuentros consecutivos completamos por el prefijo de la primera barrera y el sufijo de la segunda. El nuevo camino dura $T$ y cada complemento tiene precio $\ge-B$. Dentro de un par, el tramo original tiene precio dividido por $B$ a lo sumo $2-L$. Entre parejas se acota por $2+Y_j$ siendo $j$ el índice de la barrera de llegada. Antes del primer encuentro sólo se necesita el sufijo y se paga $1+Y_j$. Después del último se paga $1+Y_0$. Así se pagan a lo sumo cuatro unidades por par conservado y cada $Y_j$ una sola vez a lo sumo. Sin par conservado basta $Y_0$. Agregar los términos no negativos de los pares restantes prueba (PasarBarreras). No se estima el costo de un tramo de duración escogida condicionando en sus tiempos.

### 4. La prueba a otra pendiente

Por (LlegaCelda) y $\mathbb E G_l^\sigma\to1$ podemos fijar $L$ suficientemente grande para que desde cierto índice $\mathbb E V_l^\sigma\le-40$ para ambos signos. Por (SumarCeldas), existe una variable no negativa $F$ de primera norma uniformemente acotada tal que, simultáneamente en $k$ y el signo,
$$
                 Y_0+\sum_{l<k}V_l^\sigma\le F-30 k .
$$
Basta sumar sobre signos y $k\ge1$ las partes positivas de la suma centrada menos $10k$ y agregar $Y_0$. A orden $p>4$ el costo por $k$ es $O(k^{1-p/2})$. Dado que $|x|/R\le 4k+6$ para $R\ge1$, aumentando $F$ por una constante se tiene para todas las trayectorias
$$
                           Z_r/B\le F-6|x|/R .
 \tag{CobrarLejos}
$$

Tomemos el equilibrio ordinario de pendiente $z=r\pm 3h$, independiente de las marcas de la losa al tiempo inicial. Sea $S_z(x)=h_x^z(0)-h_0^z(0)+zx$. Por (DifusivoLibre),
$$
             \mathbb E\sup_{x\in\mathbb Z}
                    ( S_z(x)/B-|x|/R )\le C .
$$
Se usa la norma uno en $|x|\le R$ y una norma $p>2$ en las coronas $2^j R\le|x|\le2^{j+1}R$. La esperanza de la parte positiva del exceso en una corona cuesta $C_p2^{j(1-p/2)}$. Al tomar el máximo sobre orígenes y caminos en (CobrarLejos), resulta
$$
 \begin{aligned}
 T(v(z)-v(r))-(z-r)m
   &=\mathbb E\max_{x,\pi:x\to m}
                 \{S_z(x)+Z_r(\pi)-(z-r)x\}\\
   &\le C B .
 \end{aligned}
$$
Aquí se usó la media exacta de la altura a $m$ con entrada $z$. Al sumar los dos signos se cancela incluso el redondeo y queda
$$
        hT w_{2h}(r)\le T\int_0^{3h}w_u(r)\,du\le 2C B
$$
para toda sucesión (Corto) a partir de cierto índice. Si (Duplicacion) fallara, por compacidad y crecimiento estricto de $v'$ tomaríamos $h\downarrow0$ con $w_{2h}/w_h\to\infty$ y $T=R/\sqrt{w_h w_{2h}}$. Se cumple (Corto) y la última desigualdad es imposible. Esto demuestra el teorema.

<a id="capitulo-85"></a>

## 85 · Escalas de tiempo, altura y desplazamiento sin curvatura uniforme

[Nota original](forma/escalas.md) · [Índice](#índice-de-la-demostración)

Trabajamos en un compacto interior $K$ de pendientes, usando unas pocas ampliaciones compactas dentro de $(-\infty,r_*)$. Todas las constantes en esta nota y las siguientes son locales uniformes en ese sentido. Las leyes de equilibrio son ordinarias en la recta. Usamos [duplicación](#capitulo-84), [inmovilidad §1](#capitulo-83) y [difusivo](#capitulo-79).

### 1. Potencias relativas

Escribimos $w_h(r)=v'(r+h)-v'(r-h)$, $c=v'(r)$ y $j=v(r)$. Para ciertos $0<\alpha<1<\beta$, $h_0>0$, si $0<h\le H\le h_0$,
$$
 d (H/h)^\alpha\le \frac{w_H(r)}{w_h(r)}
                              \le C(H/h)^\beta .
 \tag{RadiosRelativos}
$$
La segunda cota sigue de (Duplicacion). Para la primera, cada intervalo adyacente de longitud $h$ a uno dado tiene masa para $dv'$ comparable a la del primero. En efecto las dos masas se dominan mutuamente ampliando el radio por cuatro y usando (Duplicacion) en la ampliación compacta. Así $w_{2h}(r)\ge (1+d)w_h(r)$ y basta iterar y redondear. También
$$
 \begin{aligned}
       |v'(r\pm h)-c| &\asymp w_h(r),\\
     v(r\pm h)-v(r)\mp h c&\asymp h w_h(r).
 \end{aligned}
 \tag{Precio}
$$
La segunda línea resulta de integrar la primera sobre la mitad exterior para el minorante. A centros desplazados $|r'-r|\le A H$ se tiene $w_H(r')\asymp_A w_H(r)$ cuando el desplazamiento queda en la ampliación y $(A+2)H$ es pequeño. Se usan las inclusiones de intervalos en ambos sentidos. En particular, para $H=a h,\ a\ge1$ en ese rango,
$$
              w_h(r\pm a h)\le C a^{-\alpha} w_{a h}(r).
 \tag{PrecioVecino}
$$

### 2. Elección de las unidades

Definimos, para $B\ge h_0^{-1}$,
$$
             t_r(B)=\frac{B^2}{w_{1/B}(r)} .
$$
Es continua estrictamente creciente y tiende a infinito. Para duración $t$ usamos $B_t=B_t(r)=t_r^{-1}(t)$ y $R_t=B_t^2$. Por debajo del extremo de definición extendemos $B_t=h_0^{-1}$. Se admiten factores constantes para los tiempos acotados. Sean
$$
             \theta=\frac1{2+\beta},\qquad
             \Theta=\frac1{2+\alpha},\qquad
                0<\theta<\Theta<1/2 .
$$
Para $1\le s\le t$,
$$
     d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta,\qquad
                    R_t/R_s=(B_t/B_s)^2 .
 \tag{Reloj}
$$
Esto es (RadiosRelativos) al invertir la razón de tiempos. En particular $R_t=o(t)$ uniformemente. A $|z-r|\le A/B_t$ para $A$ fijo y $t$ grande, $B_t(z)\asymp_A B_t(r)$ por la comparación de centros y (Reloj).

En lo que sigue, con tiempo de referencia $T$ y $B=B_T$, $R=R_T$, la posición transversal de una trayectoria a tiempo $u$ se mide por $i(u)-cu$ salvo traslación común. Un tramo de duración $s$, avance $\Delta i$ y cobros $H$ tiene precio
$$
                 Z=H+r\Delta i-js ,
$$
aditivo al cobrar las marcas de cada intervalo abierto a la izquierda y cerrado a la derecha. Se permite cortar a ambos lados de una marca con la convención consistente. Al usar coordenadas divididas por $R$ se dividirá el precio por $B$. Para una pareja de puntas $x,y$ el premio centrado óptimo es $\mathcal H_s(x,y)$, con $-\infty$ sin acceso. Para los momentos con piso escribimos $H^+$ para el premio **sin centrar**, con valor cero sin acceso.

### 3. Cota inicial para una celda de destino o de origen

Para un intervalo de filas de llegada de longitud $\le A R$ a tiempo $T$, centrado en una recta de velocidad $c$, consideramos el exceso positivo del supremo de $Z$ en toda la duración, con el origen libre, y el desvío máximo desde esa recta. El exceso dividido por $B$ tiene cola $\le C_A e^{-d_A\sqrt l}$ a nivel $l\ge1$. Salvo un suceso de ese mismo costo, todo camino de precio $\ge-l B$ tiene desvío $\le C_A l R$. Lo mismo vale con el origen en una celda dada y el destino libre. En particular existen $C,k>0$ tales que para celdas de ancho $R$ e índices $a,b$ en la coordenada transversal,
$$
 \mathbb P\{\exists\pi:a\to b,\ Z/B\ge l-k|b-a|\}
                 \le C e^{-d\sqrt{l+|b-a|}},\qquad l\ge0 .
 \tag{CeldaPrevia}
$$
Para la primera afirmación vale literalmente el argumento de (LlegaCelda) con $h=1/B$ y $Thw_h=B$ para $T$ grande. El descuento al cambiar a $r\pm h/4$ para desvío $s R$ es al menos $(s-C_A)B/4-B$. En el caso de origen fijo se cambia el precio en el prefijo hasta el desvío máximo. Para la última cota basta distinguir $l\ge2k|b-a|$ y el caso opuesto, tomando $k$ pequeño por el control del desvío. Los tiempos en intervalos acotados se incluyen aumentando las constantes por las colas de Poisson de los avances y la cuenta de palabras hacia atrás en tiempo acotado, como en [coronas](manuscrito_equilibrio.md#capitulo-11).

Para $s\le T$ se tiene $\|X_r(s)\|_p\le C_p B$ por (EscalaPropia). Al tiempo $T$ con destino fijo, salvo probabilidad $C_p l^{-p}$ para cada $p$, todos los óptimos del equilibrio tienen desvío $\le C lR$ y precio $Z\ge -C l B$ para $l\ge1$. Para el precio se resta de $X_r(T)$ la oscilación espacial en la entrada a radio $C l R+2$, de normas $\le C_q\sqrt l B$. Aumentando $q$ basta Markov. Estos argumentos aplican a cualquier otra pendiente interior en **sus propias** unidades.

<a id="capitulo-86"></a>

## 86 · Puentes simultáneos por dos equilibrios de comparadores

[Nota original](forma/puentes.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Usamos las unidades de [escalas](#capitulo-85) a pendiente $r$. Para $D\ge1$ fijo consideramos a tiempos cero y $T$ las puntas
$$
                   |x|\le D R,\qquad |y-cT|\le D R .
$$
Se admiten traslaciones simultáneas. Para toda norma de orden $p\ge1$,
$$
       \left\|\max_{x,y}
               |H^+_{0,T}(x,y)+r(y-x)-jT|\right\|_p
                         \le C_{D,p}B .
 \tag{PuentesLibres}
$$
El fallo de algún acceso cuesta $\le C_D e^{-d_D T}$ para $T$ grande. Deducimos también el ajuste del módulo espacial simultáneo.

### 1. Cerrar una pareja cruzada

Para $a$ suficientemente grande según $D$, con $a\le B^\delta$ y $\delta>0$ suficientemente chico fijo, ponemos
$$
        A=\frac{w_{a/B}(r)}{w_{1/B}(r)},\qquad
        z_\pm=r\pm a/B,\qquad c_\pm=v'(z_\pm).
$$
Las constantes en esta prueba son uniformes en este rango. Por (RadiosRelativos), $d a^\alpha\le A\le C a^\beta$, y
$$
 \begin{aligned}
       |c_\pm-c|T&\asymp A R,\\
       B_\pm:=B_T(z_\pm)&\le C (1+A a^{-\alpha})^{1/2} B .
 \end{aligned}
 \tag{RadioInclinado}
$$
Para la segunda cota, en $b=C(1+A a^{-\alpha})^{1/2} B$ el incremento $w_{1/b}(z_\pm)$ es a lo sumo $C' a^{-\alpha} A w_{1/B}(r)$ por (PrecioVecino), así $t_{z_\pm}(b)\ge T$. Tomamos $\delta$ por ejemplo menor que $1/2$, de modo que $a/B$ sea pequeño y las pendientes permanezcan en la ampliación. Como $A\ge d a^\alpha$, $B_\pm^2\le C a^{-\alpha} A R$.

Usemos, hacia todas las salidas $y$, un equilibrio de pendiente $z_-$ a tiempo inicial independiente de los relojes. Para cada $y$ elegimos un óptimo con el mismo desempate mínimo hacia atrás. Con probabilidad al menos $1-C_{D,q}a^{-q}$ para cada $q>0$ todos sus orígenes $x'(y)$ satisfacen
$$
                d A R \le x'(y)\le C A R .
$$
En efecto por el orden de los orígenes basta controlar las dos salidas extremas y se usa [escalas §3](#capitulo-85) a $z_-$ con razón de radios $\ge d' a^\alpha$. Elegimos $a$ grande para absorber los $D R$ de las ventanas. Hay además un exponente $P$ fijo tal que en el mismo sentido de probabilidad los premios de esos caminos, a precio original $r$, son $\ge-C_D a^P B$. Para verlo, se controla el tránsito en una salida de referencia en escala $B_-$, y las oscilaciones de entrada y salida respecto de sus filas de referencia en radio $C A R$, con todas las normas fijas $\le C_q\sqrt A B$ por (DifusivoLibre). En el cambio de precio el término de desplazamiento respecto de $cT$ cuesta a lo sumo $C a A B$ y el de cambio de tangente es no negativo al volver de $z_-$ a $r$. Se puede tomar $P=3+\beta$. Estos controles no exigen una unión sobre las filas de la ventana.

Simultáneamente se puede salir de cada $x$ de entrada hacia alguna fila $y'(x)$ a distancia a la derecha de $cT$ entre $d A R$ y $C A R$, con el mismo piso de premio. Se aplica el argumento previo con signo opuesto, $z_+$, en los relojes reflejados negando espacio e invirtiendo tiempo, y destino $-x$. La pareja reflejada, de origen $i$ y destino $-x$, da un camino original desde $x$ hasta $-i$ o $-i-1$ por la inversión de [oscilación §3](#capitulo-72). El precio original es al menos el reflejado menos $|r|$, pues completar posibles cobros verticales sólo mejora la cota. Este costo es absorbible y el redondeo no afecta las ventanas tras un cambio de constantes. El equilibrio usado en la prueba reflejada puede sortearse independientemente. Sólo nos interesa la existencia de estas dos familias de caminos, propiedad de los relojes solos.

A $a$ grande se tiene $x<x'(y)$ y $y<y'(x)$. Por planaridad las dos trayectorias se encuentran y se intercambian en un encuentro. La suma de premios se conserva. Por tanto, simultáneamente en $x,y$,
$$
           \mathcal H_T(x,y)\ge
              -2 C_D a^P B-\mathcal H_T(x'(y),y'(x)).
$$
El último premio está acotado por arriba por $a^P B$ salvo probabilidad $C_{D,q}a^{-q}$ para cada $q$, por [escalas §3](#capitulo-85) en $O(A+1)$ celdas de llegada sin restringir el origen. No se condiciona en $x',y'$. Esto da el piso simultáneo solicitado con probabilidad de fallo menor que cualquier potencia inversa de $a$. Para el exceso en las ventanas originales bastan $O_D(1)$ celdas.

El acceso se controla además por el cono de primeras llegadas, pues $R/T=o(1)$ y las direcciones tienen margen en $(0,1)$. Al integrar la cola del déficit con $H^+$, por encima del último umbral $C_D B^{\delta P} B$ se usa el tope determinista $C_D(1+T)$ y el fallo al valor $a=B^\delta$, que se puede tomar de orden arbitrariamente alto en $T$ por (Reloj). En el exceso en fallo de acceso basta el mismo costo crudo y la cota exponencial del fallo. Los tiempos acotados sólo requieren (Cam). Se obtiene (PuentesLibres).


### 2. Módulo espacial a cortes fijos

Con las mismas ventanas, las oscilaciones de $\mathcal H_T/B$ al variar una de las puntas en $\epsilon R$ son pequeñas en probabilidad uniformemente al crecer $T$ y luego hacer $\epsilon\downarrow0$. Es decir para todo $\lambda>0$ el límite superior en $T$ de la probabilidad de alguna oscilación $>\lambda$ tiende a cero. También se admite el convenio con $H^+$.

En efecto para variar la salida y mantener una entrada $x$ fija, elijamos $a$ grande pero fijo y usemos los dos equilibrios a $z_\pm$. Con probabilidad de fallo $\le C_{D,q}a^{-q}$ los orígenes de $z_+$ están estrictamente a la izquierda de todas las entradas y los de $z_-$ estrictamente a la derecha para todas las salidas, como en §1. Sean $y_1<y_2$. El incremento de $\mathcal H_T(x,\cdot)$ queda entre los incrementos de $h^{z_+}_y(T)+r y$ por abajo y $h^{z_-}_y(T)+r y$ por arriba. Por ejemplo al sumar la opción de $z_+$ hacia $y_2$ y el camino desde $x$ a $y_1$ se puede intercambiar y dar al equilibrio el destino $y_1$ y a $x$ el destino $y_2$. Se razona en el otro extremo con el otro signo. Así la oscilación dividida por $B$ para $|y_2-y_1|\le\epsilon R$ está acotada por $a\epsilon$ más las dos oscilaciones centradas del equilibrio. Para cada una, cubriendo por $O_D(1/\epsilon)$ intervalos de longitud $2\epsilon R+2$ y usando (DifusivoLibre) a orden $p>2$, el costo de superar $\lambda/4$ tiene límite superior $\le C_{p,D}\lambda^{-p}\epsilon^{p/2-1}$. Se toma primero $a$ grande y después $\epsilon$ pequeña.

Para variar la entrada se usa el campo con premios
$$
                   \max(H(x,y),H(x,y-1)).
$$
Coincide con el campo de máximos análogos en los relojes reflejados con las puntas $(-y,-x)$ en ese orden, por [presión §1](manuscrito_equilibrio.md#capitulo-5), (Reflejar), que aquí es sólo una igualdad de listas de marcas. La distancia entre puntas en filas es grande para todas las parejas. La sustitución del campo por ese máximo cuesta $o_{\mathbb P}(B)$ uniformemente por el módulo en la salida ya obtenido, ampliando en una fila y absorbiendo el precio $|r|$. El módulo en la salida reflejada se aplica por traslación de las ventanas. Esto concluye.

En particular por interpolación y (PuentesLibres) todo campo de premios en los dos extremos a tiempo fijo en unidades propias es ajustado en compactos, incluyendo sucesiones de pendientes variables. Las versiones sin piso se entienden en el suceso de acceso simultáneo, cuya probabilidad tiende a uno. Los controles de [escalas §3](#capitulo-85) también muestran que los óptimos de todas las parejas en esas ventanas están simultáneamente en $|i(u)-cu|\le L R$ salvo costo $C_{D,q}L^{-q}$, $L\ge1$. Para ello se combina el piso de (PuentesLibres) con (CeldaPrevia) en su versión con desvío, usando el piso sólo para las parejas con acceso.

<a id="capitulo-87"></a>

## 87 · Excesos en intervalos de tiempo arbitrarios

[Nota original](forma/premio_superior.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Usaremos las potencias $\theta,\Theta$ y unidades $B=B_T$, $R=R_T$ de [escalas](#capitulo-85). Las coordenadas transversales divididas por $R$ se escriben $x,y$. El precio $Z$ de un tramo se centra a su propia duración. Escribimos $D$ para su oscilación transversal, en unidades de $R$. Las celdas de índice $a$ son $a\le x<a+1$, admitiendo un desplazamiento común determinista en toda la caja. Demostraremos que para $T\ge1$ existen constantes positivas locales uniformes $C,d,k$ tales que
$$
 \boxed{\quad
 \mathbb P\left\{\begin{array}{l}
        \exists\,\pi\text{ en algún subintervalo de }[0,T],\\
          \text{de inicio en la celda }a,\quad Z/B+kD\ge l
            \end{array}\right\}
                                  \le C e^{-d l},\qquad l\ge1 .
 \quad}
 \tag{ExcesoTotal}
$$
Vale con la celda de llegada fijada en vez de la de inicio. El conjunto de tiempos libres complica una estimación directa. Usaremos primero una malla diádica y luego el corte de un camino de gran premio en certificados disjuntos.

### 1. Una estimación simultánea de potencia

Fijemos $0<\xi<\theta/8$. Hay una variable $V\ge1$ con normas de todo orden uniformemente acotadas tal que para todos los tramos de todos los subintervalos de duración $s$, $\delta=(1+s)/T$,
$$
              Z/B\le V\delta^{3\theta/4}(1+|x|)^\xi
                                 -k\delta^{-\theta} D .
 \tag{Tramos}
$$
Vale con $y$ en lugar de $x$. Además desde cada punto inicial dado se puede recorrer ese subintervalo con
$$
                -Z/B+k'\delta^{-\theta} D
                          \le V\delta^{3\theta/4}(1+|x|)^\xi .
 \tag{TramosInf}
$$
También con salida prescrita y $y$ en el miembro derecho.

Adaptamos [coronas §1](manuscrito_equilibrio.md#capitulo-11). Partimos diádicamente hasta piezas de duración entre uno y dos. Para cada pieza de nivel $a$ con duración $u=2^{-a}T$ usamos celdas propias de ancho $R_u$ con los mismos ejes físicos. Para cada trayectoria de toda esa pieza de índice de partida $b$ e índice final $b'$,
$$
           Z/B_u\le W\,2^{a\theta/16}(1+|b|)^\xi-k_0|b-b'|.
 \tag{Paso}
$$
Hay asimismo para cada inicio un camino con $-Z/B_u+|b-b'|\le W\,2^{a\theta/16}(1+|b|)^\xi$. Se usan también ambas versiones referidas a la salida. En efecto (CeldaPrevia), disminuyendo su $k$ a la mitad, da momentos uniformes de todo orden para el máximo del exceso a $b$ prescrito, por suma en $b'$. En la cota inferior se usa el desplazamiento característico redondeado y [PuentesLibres](#capitulo-86) en cada celda. Para la falta de acceso se usa la vertical con costo polinómico en $1+u$, de fallo exponencial en $u$ para el acceso de alguno en esa celda. En el último nivel ambas afirmaciones valen para subintervalos arbitrarios de una pieza, por extensión vertical a la pieza completa para (Paso), con cambio de la posición en las coordenadas transversales acotado, y por el uso directo de la vertical en la cota inferior. La unión sobre $b$, $2^a$ piezas y $a$ usando orden suficientemente alto da para $W$ todas las normas fijas.

Descomponemos el intervalo consultado en a lo sumo dos piezas por nivel más dos fragmentos finales. Para (Tramos) se permite cortar también en dos puntos con oscilación máxima o sus límites, aumentando por una constante el número por nivel. Sea $D_*$ la suma de los desplazamientos transversales en módulo en esas piezas, en unidades de $R$. En la cota superior $D_*\ge D$. En cada corte usado, el módulo de la posición en esas unidades es $\le|x|+D_*$. Por (Reloj),
$$
  \frac{B_u}{B}(1+|b|)^\xi
          \le C (u/T)^{\theta(1-2\xi)}(1+|x|+D_*)^\xi,
       \qquad
    \frac{B_u}{B}\frac R{R_u}=\frac B{B_u}\ge d(T/u)^\theta .
$$
Al sumar (Paso), se paga el redondeo $\le1$ en $|b-b'|$ con el término positivo. La suma de los términos positivos normalizados se acota por
$$
               C W\delta^{5\theta/6}(1+|x|+D_*)^\xi
$$
porque $1-2\xi-1/16>41/48>5/6$ al usar $\theta<1/3$. Las duraciones de las piezas son $\le 2\delta T$. La suma de los descuentos domina $d'\delta^{-\theta}D_*$. Absorber $D_*^\xi$ con la mitad del descuento y una potencia de $1+W$ da (Tramos). Para (TramosInf) se van eligiendo las conexiones de la segunda cota, sin cortar en extremos interiores de la oscilación. El mismo cálculo da un camino con $-Z/B+k'\delta^{-\theta}D_*$ controlado. La oscilación interna se paga aplicando (Tramos) a ese camino y usando la mitad de la cota de $-Z/B$ para el descuento de $D$, reduciendo $k'$ y aumentando $V$. Todos los mayorantes valen también para los límites de las posiciones en los cortes. La existencia de un camino que supera un umbral en un subintervalo libre es medible por las listas de marcas, como en [extremos §3](#capitulo-54).


### 2. Certificados en un mismo intervalo

Fijemos $z=r$ o $r\pm b/B$ con $b>0$ fijo pequeño según el margen del compacto. Por comparación de centros, $B_T(z)\asymp B$ y $|v'(z)-c|T\le C R$. Así para trayectorias con inicio en la celda $a$ y fin en la celda $a'$ en las coordenadas originales, (Tramos) a precio $z$ con recta de referencia por el centro inicial da
$$
 \mathbb P\{\exists\,\pi:a\to a'\text{ en algún subintervalo},
                    \ Z_z\ge l B\}
                    \le C_p(1+l+|a-a'|)^{-p}\qquad(l\ge1).
$$
En efecto el inicio en las nuevas coordenadas tiene módulo acotado y el desvío necesario es $\ge d|a-a'|-C$. El mismo razonamiento vale fijando la salida. Podemos escoger $l_0$ grande para que la suma de estas probabilidades con $l=l_0$ sobre todos los $a'$ a $a$ fijo sea $\le1/2$, y también en el otro sentido.

Si una trayectoria logra $Z_z\ge m(l_0+C_0)B$ con $m\ge1$ entero y $C_0$ fijo suficientemente grande, la partimos cada vez que el precio desde el último corte alcanza $l_0 B$. La pendiente temporal entre marcas es $-v(z)<0$, los saltos de premio son $\le1+|z|$, y existen al menos $m$ trozos con ese éxito. Para una lista de las primeras $m+1$ celdas visitadas en esos cortes se tienen certificados disjuntos por las marcas cobradas en cada trozo. Conservar la lista de cobros original garantiza el premio y la viabilidad en presencia de marcas adicionales. Por (Disjuntos) de [diferenciabilidad](#capitulo-55), y sumando de la última celda hacia la primera, la probabilidad de que exista esa trayectoria con inicio en una celda prefijada es $\le2^{-m}$. Para una lista fija sólo se requieren finitísimas filas, pues el movimiento físico es no decreciente y los tiempos acotados. Las celdas que faltan se suman por unión numerable. Para salidas prefijadas se corta hacia atrás, usando la posición anterior a la marca de cruce y cobrando ésta en el fragmento posterior. Se obtiene por tanto una cola exponencial a cada uno de los tres precios.

Para cobrar el desvío con inicio en $a$ se corta en una posición cuya distancia transversal al inicio sea $\ge D/2$ en unidades de $R$, o en el límite correspondiente. En el prefijo se usa $z=r\pm b/B$ con el signo del desvío, restando $b D/2$ en el precio dividido por $B$ salvo un costo acotado por (Precio). Se usa $r$ en el sufijo. Si $D\in[q,q+1)$ con $q$ entero, la celda de comienzo del sufijo está entre $O(1+q)$ opciones. Tomando $k<b/4$ se aplica la cola exponencial a alguno de los dos tramos a umbral $d_1(l+q)-C$ y se suma sobre $q$. El caso de salida prefijada usa el sufijo inclinado y el prefijo a precio $r$. Se obtiene (ExcesoTotal).


### 3. Aumentar la tasa por subdivisión

Usaremos $B_t=B_t(r)$, $R_t=B_t^2$ también cuando $t$ es una duración intermedia. Para $T=m t$, $t\ge1$ y $m$ entero, existen $C_0,d,k>0$ uniformes tales que para cada $u\ge0$
$$
 \mathbb P\left\{\exists\pi,\ \frac Z{B_t}
         +k\frac{D R_T}{R_t}\ge C_0 m+u\right\}
                      \le C e^{-d(m+u)} .
 \tag{Dividir}
$$
El camino recorre toda la duración y parte de una celda fija de ancho $R_T$, o bien llega a ella. Vale también si se prescribe que la trayectoria en algún instante toque esa celda móvil, permitiendo ambos extremos libres.

En efecto en cada losa de duración $t$ y para celdas $a,b$ de ancho $R_t$, (ExcesoTotal) y el costo de desvío $\ge |b-a|-1$ en esas unidades dan
$$
 \mathbb E\exp\left(\lambda\sup_{\pi:a\to b}
               (Z/B_t+kD_t)\right)\le C e^{-d'|b-a|},
$$
donde $D_t$ es la oscilación transversal en la losa dividida por $R_t$, $k,\lambda$ pequeños positivos. Un máximo vacío da cero al exponenciar. Para cada lista de celdas se multiplican las cotas por independencia temporal. La oscilación total es a lo sumo la suma de las parciales. Chernoff, la suma geométrica en cada cambio de índice, y el conteo de $O(1+R_T/R_t)=O(1+m^{2\Theta})$ celdas de inicio o de salida prueban (Dividir) eligiendo $C_0$ grande. Para el toque intermedio se suma también sobre la losa del toque. En ella, conservando otra fracción de la penalización por $D_t$, se paga la distancia del índice de entrada a la ventana tocada en unidades de $R_t$ y se suman desde allí los cambios de índices en ambas direcciones. El costo adicional es polinómico en $m$ y se absorbe.

En particular si $t=t_r(b)\le T$, $b\ge h_0^{-1}$, se puede tomar $m=\lfloor T/t\rfloor$ y duración $T/m$ para obtener, con constantes nuevas,
$$
   \mathbb P\left\{\exists\pi,\ \frac Zb+
                 k\,\frac{D R_T}{b^2}
                       \ge C_0 T/t_r(b)+u\right\}
                         \le C e^{-d(T/t_r(b)+u)} .
 \tag{Multiescala}
$$
En efecto las unidades a duración $T/m$ y $t$ son comparables por (Reloj). Si $Q=B_{T/m}/b\in[1,C]$, se divide el umbral por $Q$ y se toma $k$ a lo sumo el de (Dividir) dividido por $C$, lo que también sirve para $Z<0$.

<a id="capitulo-88"></a>

## 88 · Cola de Bernstein para el equilibrio en las escalas variables

[Nota original](forma/bernstein.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Se puede obtener la cota de [F, §5](../../notas/F/OSBD_Bernstein_apertura.md) a potencia tres después de (Duplicacion), (PuentesLibres) y (Multiescala), antes de conocer el orden cúbico de la presión. En todo compacto de pendientes interiores la ley ordinaria satisface para $n\ge1$, $x\ge0$,
$$
 \begin{aligned}
    \mathbb P\{|S_n-nr|>x\}&\le C\exp\{-d\min(x^2/n,x)\},\\
    \log\mathbb E e^{u(S_n-nr)}&\le C n u^2\qquad(|u|\le d').
 \end{aligned}
 \tag{BernsteinLibre}
$$
Adaptamos la comparación de horizontes de [F]. Usaremos el costo del desvío en la trayectoria completa, aun para el control en un corte de la losa final.

### 1. Desvío y precio de los óptimos con entrada afín

Para $0<a\le a_0$ pequeño, abreviamos $w=w_a(r)$ y $N=s a^2 w$. Sea $z$ con $|z-r|\le a$. Dadas constantes $L\ge1$ y $\varepsilon>0$ fijas y duración $s\le T\le Ls$, para cualquier fila final $i$ fija y entrada afín de pendiente $z$ a tiempo $-T$, se cumple salvo probabilidad $\le C_{L,\varepsilon}\exp(-d_{L,\varepsilon}N)$
$$
      |W_T^i(z)-Tv(z)|\le\varepsilon s a w,\qquad
      \sup_{0\le u\le T}|i(-u)-i+u v'(z)|\le\varepsilon s w
 \tag{RectaLibre}
$$
para todos los óptimos, con llegada a $i$ en tiempo cero. Aquí $W_T^i(z)$ incluye el premio $z$ por avance.

**El piso del precio.** Escribamos $D_t=(t v(z)-W_t^0(z))^+$. Por (PuentesLibres) con avance más próximo a $t v'(z)$, $\mathbb E D_t\le C B_t(z)$, pagando $O(t)$ en falta de acceso de probabilidad exponencial para tiempos grandes, ya que $W_t^0(z)\ge0$. Se tiene
$$
                     \mathbb E e^{d_1 D_t/B_t(z)}\le2
                            \qquad(t\ge1)
$$
con $d_1>0$ uniforme. En efecto la división en $m$ partes iguales da $D_t\le\sum_{i=1}^m D_{t/m}^{(i)}$ con copias independientes por exploración desde el ganador de cada tramo. Se elige $m$ fijo con $B_t/B_{t/m}\ge2$ para $t\ge m$ por (Reloj). Si la cota vale a $t/m$, la esperanza al doble del exponente deseado es $\le2^m$. Se separa en $D_t/B_t\le A$ y su complemento, acotando la esperanza al exponente deseado por $e^{d_1 A}+2^{m/2}\sqrt{C/A}$ por Cauchy–Schwarz. Se toma $A$ grande y luego $d_1$ pequeño que sirva también para $1\le t\le m$. La inducción concluye.

**Elección del paso auxiliar.** Fijemos $M$ grande, $b=M/a$, $t'=t_z(b)$. Por (RadiosRelativos) y comparación de centros,
$$
      d M^{-\beta}w\le w_{a/M}(z)\le C M^{-\alpha}w,\qquad
     d N M^{-2-\beta}\le T/t'\le C L N M^{-2-\alpha}.
$$
Basta trabajar a $N$ suficientemente grande tras fijar las constantes, de modo que $T/t'\ge2$. Por (Multiescala) a pendiente $z$, salvo probabilidad $\le C e^{-d T/t'}$ todo camino a $i$ de duración $T$ cumple
$$
          \frac{Z_z}{b}+k\frac{\operatorname{osc}(i(u)-u v'(z))}{b^2}
                       \le C_0 T/t'.
$$
Para el déficit de $W_T^i(z)$ dividimos en $\lfloor T/t'\rfloor$ pasos y usamos la cota exponencial anterior y $B_{T/\lfloor T/t'\rfloor}(z)\le C b$. Por Chernoff, salvo esa misma clase de excepción,
$$
                      W_T^i(z)-Tv(z)\ge -C b T/t' .
$$
En consecuencia los errores de premio son $\le C' L M^{-1-\alpha}s a w$ y el radio de los óptimos es $\le C' L M^{-\alpha}s w$. Fijar $M$ según $L,\varepsilon$ prueba (RectaLibre).


### 2. Orden de las diferencias entre dos destinos

Sea $Y_T^z$ la altura en cero menos la de $n$ desde la entrada $-zi$ a edad $T$. Fijamos el paso de inclinaciones $a_j=2^{-j}a$, $w_j=w_{a_j}(r)$ y las edades $s_j=L^j s$ con $L$ fijo suficientemente grande para que
$$
              s_{j+1}a_{j+1}^2 w_{j+1}\ge2s_j a_j^2 w_j
$$
por (Duplicacion). La diferencia de velocidades de $r\pm a_j$ y $r\pm a_{j+1}$ en cada signo es de módulo al menos $d_2 w_j$ por comparación de masas. Lo mismo vale al comparar $r\pm a_j$ con $r$. Supongamos $n\le d_2 s w/4$. Esta condición sigue valiendo a cada paso.

Aplicamos (RectaLibre) a los dos horizontes $s_j,s_{j+1}$ con $a_j$ y $\varepsilon<d_2/8$. En el corte a edad $s_j$ el óptimo de pendiente mayor hacia $n$ está a la izquierda del de pendiente menor hacia cero. Se usa para el horizonte largo el control en ese corte interior dado por la segunda desigualdad de (RectaLibre). El cruce implica
$$
       Y_{s_j}^{r-a_j}\le Y_{s_{j+1}}^{r-a_{j+1}},
                 \qquad Y_{s_j}^{r+a_j}\ge Y_{s_{j+1}}^{r+a_{j+1}} .
$$
En efecto al intercambiar destinos en el encuentro se conserva la suma de los premios con las respectivas entradas. La suma de las probabilidades de fallo para $j\ge0$ es $\le C e^{-d N}$ si $N\ge1$.

A edad $s_j$ comparamos también con el verdadero equilibrio de pendiente $r$ en los mismos relojes. Para el control de sus dos orígenes a distancia $\varepsilon s_j w_j$ el costo tiende a cero por (EscalaPropia), pues
$$
 \frac{R_{s_j}(r)}{s_j w_j}
       \le C(s_j a_j^2 w_j)^{2\Theta-1}\longrightarrow0 .
$$
Se usó (Reloj) desde $t_r(1/a_j)$ y $2\Theta<1$. A ese nivel el fallo para las entradas afines también tiende a cero. Por cruce y encadenamiento hasta el nivel $j$ y dejando $j\to\infty$,
$$
                      Y_s^{r-a}\le S_n\le Y_s^{r+a}
$$
salvo costo $\le C e^{-d N}$. No se necesita convergencia conjunta en ley de los perfiles afines.

Para $x>0$ tomamos $a=\min(a_0,x/(4n))$, $s=C_3 x/(a w)$, con $C_3$ suficientemente grande para $n\le d_2 s w/4$. Entonces $N=C_3 x a\asymp\min(x^2/n,x)$. Para $N\ge1$ usamos (RectaLibre) en las dos puntas de cada una de las entradas afines a este horizonte con $\varepsilon\le1/(4C_3)$. Como $Y_s^{r\pm a}=(r\pm a)n+W_s^0(r\pm a)-W_s^n(r\pm a)$, el error total respecto de $rn$ es a lo sumo $x/4+x/2$. Esto da la cola de (BernsteinLibre), ampliando $C$ para $N<1$ y para $x=0$.

Para el momento exponencial escribimos $Y=S_n-rn$. Si $|u|\sqrt n$ es suficientemente pequeño, la cola da $\mathbb E Y^2 e^{|uY|}\le C n$ y se usa Taylor con $\mathbb E Y=0$. Para $|u|\le d/4$ en el resto del rango, integrando la cola hasta $n$ por compleción del cuadrado y después por la parte exponencial, se obtiene $\mathbb E e^{uY}\le C(1+|u|\sqrt n)e^{Cnu^2}$. En este rango el prefactor se absorbe en la exponencial. Concluye la demostración.


### 3. La corriente y el primer desacuerdo

En particular, todavía antes de (CU), para $t\ge1$,
$$
    \mathbb P\{|J_0(t)-t v(r)|>x\}
             \le C \exp(-d\min(x^2/t,x)).
 \tag{CorrienteLibre}
$$
Para demostrarlo primero obtenemos de (BernsteinLibre), con $Y_i=S_i-ri$ y $m\ge1$,
$$
          \left\|\max_{1\le i\le m}|Y_i|\right\|_p
                        \le C(\sqrt{m p}+p),\qquad p\ge1.
$$
En efecto la cota de una suma sigue por integración. Para $p\ge\log(2+m)$ basta la unión en norma $p$. En caso contrario ampliamos $m$ a la potencia de dos inmediata y descomponemos cada prefijo en a lo sumo un intervalo diádico por nivel $l$. A cada nivel se controla el máximo de los $2^l$ incrementos por unión a orden $p+l$. La suma de las cotas es a lo sumo
$$
    C\sum_{l=0}^{\log_2 m}(\sqrt{2^{-l}m(p+l)}+p+l)
             \le C'(\sqrt{mp}+\log^2(2+m))\le C''\sqrt{mp}.
$$
Por Markov el máximo tiene entonces la cola de (BernsteinLibre), tomando $p$ una constante pequeña por $\min(x^2/m,x)$ cuando el mínimo es grande. Vale por traslación y reflexión de la lista de incrementos en el sentido de tomar sufijos, sin requerir simetría de la ley.

Para $W_t(r)-t v(r)$ la cola superior a escala $\sqrt t$ se tiene por (ControlInicial) de [puntual](#capitulo-61) y Chernoff. Para la inferior, §1 da $\mathbb E\exp(d_3 D_t/\sqrt t)\le2$ por $B_t(r)\le C\sqrt t$. Si $x\le t\sup_K v$, para $x^2/t$ suficientemente grande se divide en $m'=\lfloor\epsilon x^2/t\rfloor$ losas independientes de duración $\ge1$. Se tiene
$$
             \mathbb P(D_t>x)\le
                 \exp\{m'\log2-d_3 x\sqrt{m'/t}\}\le e^{-d_4 x^2/t}
$$
eligiendo $\epsilon\sup_K v^2\le1$ y $\epsilon\log2<d_3\sqrt{\epsilon/2}$, y usando $x^2/t\ge2/\epsilon$. Para $x$ mayor la probabilidad es cero. Pasamos al equilibrio ordinario en $(0,t]$ desde el perfil anclado en cero. El cono de orígenes hacia cero está en $[-m,0]$ con $m=\lceil4(t+x)\rceil$ salvo probabilidad $\le C e^{-d(t+x)}$ por la cola de Poisson de los avances. En ese intervalo el cambio del máximo se domina por el máximo anterior para las sumas hacia la izquierda. Como $\min(x^2/m,x)\ge d\min(x^2/t,x)$ esto prueba (CorrienteLibre).

Finalmente, para $r,r+\delta\in K$, $0<\delta\le1$, en el acoplamiento ordenado ordinario de [I], desde sitio e instante deterministas,
$$
     \mathbb P(J_\delta>n)+\mathbb P(\mathcal T_\delta>n)
                          \le C e^{-d n\delta^2}
                     \qquad(n\ge1).
 \tag{VacioExponencialLibre}
$$
Aquí $J_\delta$ es la espera espacial de la primera discrepancia y $\mathcal T_\delta$ la espera temporal de la primera diferencia de corriente de salida. La convención del sitio inicial sólo puede cambiar la longitud del bloque en una unidad. En cada vacío las sumas correspondientes coinciden mientras sus medias se separan por $\delta n$ en espacio y por al menos $\inf v'\,\delta n$ en tiempo, con el ínfimo sobre el casco convexo de $K$. Se usan (BernsteinLibre) y (CorrienteLibre) en cada marginal a un tercio de la separación de las medias, ajustando la constante por el redondeo.

<a id="capitulo-89"></a>

## 89 · Dos copias, mezcla espacial y actividad

[Nota original](forma/mezcla.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Sea $K$ un compacto de pendientes interiores. Sean $\eta$ los gradientes ordinarios en equilibrio, $r$ su media, $c=v'(r)$, $j=v(r)$, $f_i=1+\eta_i^+$. Para una ventana $I\subset[-l/4,l/4]$ de $m$ gradientes y $E=\{i:|i|\ge l\}$, si $F$ es Lipschitz con constante $L$ en la distancia $\ell^1$,
$$
 \begin{aligned}
   \left\|\mathbb E[F(\eta_I)\mid\eta_E]-\mathbb E F(\eta_I)\right\|_1
                                 &\le C L m/\sqrt l,\\
          \left\|\sum_{i=1}^n(f_i-j)\right\|_2
                                 &\le C_\epsilon n^{1/2+\epsilon}
                                           \qquad(\epsilon>0).
 \end{aligned}
 \tag{MezclaLibre}
$$
La primera línea es la escala de [G, §12, (Mix)](../../notas/G/OSBD_RepQ_mejora_polinomica.md). La segunda necesita ganar frente a una suma directa de ese control. Usamos la comparación de orígenes en las unidades de [escalas](#capitulo-85).

### 1. Comparar mediante inclinaciones opuestas

Consideremos dos entradas ordinarias a pendiente $r$ con cualquier acoplamiento independiente de los relojes futuros que comparten durante $T\ge1$. Sean $\eta^1,\eta^2$ sus gradientes finales, $B=B_T$, $R=R_T$. Para todo intervalo $J$ de longitud $\le R+1$ y $p\ge1$ fijo,
$$
              \left\|\sum_{i\in J}|\eta_i^1-\eta_i^2|\right\|_p
                              \le C_p B .
 \tag{DosEntradas}
$$
En efecto se usan entradas auxiliares a $z_\pm=r\pm a/B$, $a$ grande con $a\le B^\delta$ como en [puentes §1](#capitulo-86). Las elegimos con la ley estacionaria conjunta ordenada de [límite de colas §1](#capitulo-57), independientemente de las entradas originales, y usamos los relojes comunes. Todos los orígenes en el corte inicial de los dos equilibrios originales para los destinos que definen $J$ quedan estrictamente entre los de $z_+$ por la izquierda y los de $z_-$ por la derecha, salvo probabilidad $C_q a^{-q}$ para cada $q$ fijo. Basta usar los destinos extremos, (RadioInclinado) y el confinamiento en equilibrio de [escalas §3](#capitulo-85), con $A=w_{a/B}/w_{1/B}\ge d a^\alpha$ en el control de las dos entradas originales. Por intercambio de las opciones entre dos salidas consecutivas se concluye que
$$
               \eta_i^{z_-}\le \eta_i^1,\eta_i^2\le\eta_i^{z_+}
                              \qquad(i\in J)
 \tag{EntreDos}
$$
en ese éxito. El orden se refiere a $\eta_i=h_{i-1}-h_i$.

En el éxito la suma en (DosEntradas) está mayorada por la diferencia de las sumas en las dos pendientes auxiliares, de norma $p$ a lo sumo $C_p(1+a)B$ por (DifusivoLibre). Se usa el primer éxito entre $a$ diádicos desde una constante grande hasta $B^\delta$, con una norma doble y el costo del fallo anterior. En el último fallo basta la norma doble $O_p(R+1)$ de la suma cruda. Los tiempos acotados se incluyen por (GradExp). Esto demuestra (DosEntradas). Si las entradas tienen además ley conjunta invariante en espacio, promediar en $J$ da
$$
                     \mathbb E|\eta_i^1-\eta_i^2|\le C/B.
$$

### 2. Telescopio de la dependencia

Tomamos el mayor $T$ diádico con $R_T\le l/32$ para $l$ suficientemente grande. Por (Reloj), $R_T\asymp l$. Para $s=T,T/2,\ldots,1$ tomamos una entrada ordinaria independiente al tiempo $-s$ y la propagamos hasta cero por los relojes verdaderos. Sea $Y_s$ el vector de gradientes resultante. Se pueden elegir todas las entradas independientes entre sí y de la construcción estacionaria. Para cualquier $g$ de la configuración exterior acotada en módulo por uno sea
$$
        D_s=\mathbb E[F((Y_s)_I)(g(\eta_E)-\mathbb E g(\eta_E))] .
$$
Por (DosEntradas) y traslación podemos reemplazar $Y_T$ por $\eta$ a costo $C Lm/B_T$. Explicamos para $2\le s\le T$ el paso de [G, (TelM)] a estas escalas.

Se trasladan simultáneamente los sitios interiores y exteriores por todos los $x$ enteros entre cero y $\lfloor R_s\rfloor$. Para las salidas $Y_s,Y_{s/2}$ sustituimos por una copia los relojes de $[-s,0]$ **fuera** del tubo $|i-cu|\le l/2$ a tiempo $u$. Para el exterior sustituimos por otra copia los relojes **dentro** de él. Las nuevas salidas interiores y el nuevo exterior son independientes y cada uno conserva su ley, luego la diferencia de covarianzas después de sustituir es cero. Para todas las traslaciones a la vez las variables relevantes permanecen iguales salvo costo $C_q(R_s/l)^{2q}$, a cualquier $q$ fijo. En efecto los destinos extremos, incluyendo los vecinos previos que se usan para cada gradiente, admiten el confinamiento de [escalas §3](#capitulo-85) con radio $l/10$ antes y después en cada ambiente. Para los dos semiejes exteriores se usan los dos sitios más cercanos al tubo. Por ordenamiento de caminos se conserva algún óptimo por destino en cada ambiente, lo que da igualdad de alturas al usar la misma entrada en la sustitución. En el caso de $Y_{s/2}$ se usa su propio tiempo inicial y $R_{s/2}\asymp R_s$.

En el fallo, al restar las dos pruebas de los horizontes con el mismo exterior, el costo sumado en $x$ es a lo sumo
$$
                     2L\sum_{i\in I}\sum_{x=0}^{\lfloor R_s\rfloor}
                               |Y_s(i+x)-Y_{s/2}(i+x)|
$$
en cada versión. Su segunda norma es $\le C Lm B_s$ por (DosEntradas) en la duración $s/2$, subdividiendo en una cantidad acotada de intervalos. Cauchy–Schwarz y el promedio en $x$ dan $|D_s-D_{s/2}|\le C_q Lm B_s^{-1}(R_s/l)^q$. Para $s=1$ se compara con una entrada independiente a tiempo cero, con el mismo cálculo de tubos y los momentos de un sitio. Sumar con $q=2$ usando (Reloj) y $B_s=\sqrt{R_s}$ da la primera línea de (MezclaLibre) por dualidad.


### 3. Covarianza de dos actividades

A distancia $d$ grande fijamos un parámetro $0<\gamma<1/8$ arbitrariamente pequeño y tomamos $B=d^{1/2-\gamma}$, $T=t_r(B)$, $a=B^{\gamma}$ dentro del rango de §1. A ambos sitios, condicionando en el perfil $\mathcal F$ al inicio de esa losa, se cumple
$$
                   \|\mathbb E[f_i-j\mid\mathcal F]\|_2
                                     \le C_\gamma a/B .
$$
En efecto se compara con las mismas dos entradas auxiliares independientes de $\mathcal F$, para las que la actividad media condicional es $v(z_\pm)$, y $|v(z_\pm)-j|\le a/B$. Se usa (EntreDos), la monotonía de la actividad y la cuarta norma acotada de los tres valores para el fallo, que puede hacerse menor que cualquier potencia de $d$.

Para $i=0,d$ se conserva en cada cálculo sólo el tubo de radio $d/4$ en torno a la característica correspondiente, usando dos copias independientes de los relojes para el resto. Las dos nuevas actividades son independientes dado $\mathcal F$, de iguales medias condicionales respectivas. En cada cálculo el valor permanece igual con la excepción de costo menor que cualquier potencia de $d$ por confinamiento de las dos alturas en todos los ambientes, pues $d/R=d^{2\gamma}$. Hölder y las cotas de los sitios controlan el error en la media del producto. Así
$$
                |\operatorname{Cov}(f_0,f_d)|
                          \le C_\gamma d^{-1+3\gamma}.
$$
Sumar las covarianzas y escoger $\gamma$ suficientemente chico prueba la segunda línea. El resultado usa dos estimaciones de la media condicional, una en cada extremo.

<a id="capitulo-90"></a>

## 90 · Contactos y ecuación para el perfil sin (CU)

[Nota original](forma/contactos.md) · [Índice](#índice-de-la-demostración)

En un compacto de pendientes interiores se conservan **sin (CU)** las fórmulas (Peso), (FlujoVarios), (UnidadTest), (PerfilPeso), (Nucleo), (Derivar) y (CampoSuave) de [contactos](manuscrito_equilibrio.md#capitulo-3) con la ley ordinaria. Obtenemos además una forma más económica de (PerfilPeso) y de (ExteriorPeso) de [comparación](manuscrito_equilibrio.md#capitulo-18). En toda la nota se usan las definiciones de [contactos §§1–3](manuscrito_equilibrio.md#capitulo-3). Los destinos son a tiempo cero.

### 1. Retirar el extremo remoto con una media condicional

Sea $A_i^a=h_a^i-h_a$ la ganancia en el destino $a$ por una inserción en $i$ a tiempo $-T$, $L_a=\sum_i A_i^a$. Se usará
$$
 \begin{aligned}
 \mathbb E[L_a\mid \text{relojes de la losa}]&=j=v(r),\\
 \|L_a\|_p&\le C_p(1+T),\\
 \mathbb E\sum_i |A_i^a-A_i^b|&\le C|b-a|(1+T)^{-1/12}.
 \end{aligned}
 \tag{Entrar}
$$
Son (Asignar), (Crudo) y el cálculo por variación total de [dos bloques §2](#capitulo-66), que usa (ExtincionLibre). En la primera fórmula se integra la entrada independiente sobre la lista de premios que determinan los relojes posteriores.

Para toda función $\phi$ Lipschitz de un número fijo de alturas finales, invariante por constantes y acotada, a destinos fijos,
$$
              \mathbb E[L_a\phi(h)]-j\mathbb E\phi(h)\longrightarrow0 .
 \tag{Retirar}
$$
A diferencia de un argumento por uniformidad de momentos de $L_a$, nos bastará aquí su cota cruda. Con $B=B_T(r)$ y $u=B^\gamma$, $\gamma>0$ pequeño fijo, elegimos la pareja ordenada de [mezcla §1](#capitulo-89) a $z_\pm=r\pm u/B$ independiente de la entrada verdadera y propagada por los mismos relojes. Por (EntreDos), en el intervalo fijo de gradientes que determina la prueba, los valores verdaderos quedan entre los de los comparadores salvo probabilidad menor que cualquier potencia inversa de $T$ por (Reloj). Ese fallo sigue siendo despreciable con peso $L_a$ por la segunda línea de (Entrar). La probabilidad de que los comparadores discrepen en el intervalo es $O_\phi(u/B)$, por orden, medias e integralidad. **Aun con peso $L_a$** la probabilidad se multiplica exactamente por $j$, condicionando en sus dos entradas y en los relojes de la losa. Por el mismo argumento la prueba evaluada en el comparador inferior tiene media ponderada exactamente $j$ veces su media ordinaria. La sustitución cuesta $o(1)$ en las dos medias, demostrando (Retirar).

En el extremo remoto de $\mathcal P_a$ de [contactos §3](manuscrito_equilibrio.md#capitulo-3), para comparar con $\phi(h)L_a$ restamos en el vector de respuesta a nivel $w$ la constante $(A_i^a-w)^+$. La diferencia es cero si todas las respuestas son iguales. En otro caso cada desigualdad se detecta por una diferencia entera de módulo al menos uno. Con las amplitudes en los conos acotadas por $C\log(2+T)$ el costo es por tanto a lo sumo
$$
           C_\phi\log(2+T)\sum_b\sum_i |A_i^a-A_i^b| .
$$
Por (GradExp), los conos de Poisson y una unión, el fallo cuesta cualquier potencia inversa prefijada aumentando $C$, y se retira con la segunda norma cruda. Por (Entrar) y (Retirar) llegamos a $j\mathbb E\phi(h)$. Para $\mathcal P_{b\setminus a}$ el límite es cero directamente por la última línea de (Entrar) y la acotación de $\phi$.

### 2. Identidades de intercambio y peso

(ContactoLibre) de [aristas §7](#capitulo-78) da (Peso) incluso con factor exponencial en $m_i+k_i$, donde $m_i=f_i+f_{i+1}$ son las dos actividades locales y $k_i$ cuenta las antecesoras de la fila $i$ en la última unidad. Las identidades (Medio), (Triangulo), (DosCaminos) y (Area) de [contactos §§2–3](manuscrito_equilibrio.md#capitulo-3) son algebraicas o a horizonte finito. Con §1 se obtienen (FlujoVarios) y (UnidadTest) por la misma resta de longitudes a nivel $w$ de su §4, para pruebas acotadas con las derivadas indicadas allí. En particular
$$
       \int B_{ab}\,d\lambda=j,\qquad
       j/2\le M_{b-a}=\int I_{ab}\,d\lambda\le C .
$$
Para funciones Lipschitz no acotadas se deduce (UnidadTest) por truncación como en aquella nota. También se extiende (FlujoVarios) a funciones $C^2$ con derivadas de órdenes uno y dos acotadas por truncación suave $\phi_M=M\kappa(\phi/M)$, tomando $\kappa$ suave acotada, idéntica cerca de cero y $|\kappa'|\le1$, con segunda derivada acotada. El costo adicional en la cota de las segundas derivadas es $O(\|D\phi\|_\infty^2/M)$. Se pasa al límite por (Peso), (GradExp) y los momentos del perfil en el número finito de sitios.

Verificamos la siguiente mejora a escala de perfil. Para $0\le F\le1$ Lipschitz en la métrica acotada de $C_{\rm loc}$ de [contactos §5](manuscrito_equilibrio.md#capitulo-3) y $l\ge2$ entero,
$$
   \int I_{ab} F(B_n)\,d\lambda
       \le C l^3\big(\mathbb E F(B_n)+l\,n^{-1/2}\operatorname{Lip}(F)\big)
                       +C e^{-d l} .
 \tag{PerfilDirecto}
$$
Para una partición determinista numerable de los puntos de prueba $(i,u)$ en celdas $C$, sea $E_C$ un suceso en los relojes exteriores a una caja que contiene para todo punto de la celda las filas a distancia $\le l+2$ durante $[u-1,u]$. Entonces
$$
      \int I_{ab}\mathbf1_{E_{C(i,u)}}\,d\lambda
              \le C' l^3\,\mathbb P(\cup_C E_C)+C' e^{-d l} .
 \tag{ExteriorDirecto}
$$

En efecto cortamos a horizonte finito y $m_i+k_i\le l$, usando (ContactoLibre) para la cola. Aplicamos exactamente [tiempo §3](#capitulo-69) al par ordenado $a,b$, con truncamiento $l$. Al contraer la lista de antecesoras, todos los cambios quedan en la región indicada, con jacobiano inverso acotado por $\mathrm e$. Los valores finales antes de las dos inserciones no cambian. Al añadirlas, cada altura cambia en a lo sumo $2l$, lo que da error $\le4l/\sqrt n$ en la métrica del perfil reanclado. Los sucesos exteriores de la celda se conservan exactamente. Tras Mecke en la realización modificada se usa el mismo $F$ del perfil o el mismo indicador de la unión para todos los pares cobrados. El costo por realización es $\le\mathrm e\,l(l+1)(2l+1)$ por la primera marca única y los niveles disjuntos del máximo estricto, como en (PesoTiempo). La dirección de sustitución es del peso original al peso calculado en esa realización, antes de retirar las restricciones. El horizonte se abre por monotonía. Ésta es toda la prueba de ambas cotas.


### 3. Núcleo de Stein y cotas del error

Para un bloque $A$ de longitud $l$, ponemos $Y(A)=\sum_A(\eta_i-r)$, $X(A)=\sum_A(f_i-j)$. Por [mezcla](#capitulo-89) y (EscalaPropia),
$$
 \begin{aligned}
       \|X(A)\|_2 &\le C_\epsilon l^{1/2+\epsilon},\\
  \sup_{t\le l}\left\|\int_0^t(X(A)-cY(A))\,ds\right\|_2
                                      &\le C l^{1+\Theta}.
 \end{aligned}
 \tag{PrimitivaLibre}
$$
Para la segunda línea se usa [varianza §4](manuscrito_equilibrio.md#capitulo-1), ecuaciones (6)–(7), con error por trayectoria característica $C B_l\le C' l^\Theta$ por (Reloj). La compensación de la corriente cuesta $O(l)$ y el resto de la integral de traslaciones $O(\sqrt l)$ por (DifusivoLibre). Las otras dos contribuciones se acotan por $C l B_l$.

Al extraer un límite de perfiles, [contactos §6](manuscrito_equilibrio.md#capitulo-3) aplica con (PerfilDirecto) y (UnidadTest), que dan tensión y una densidad conjunta $\mathcal K$ con normas de todo orden esencialmente acotadas en las posiciones. En efecto para cualquier $l$ entero la medida condicional límite de cada par, para casi todos los pares, se acota en un boreliano $E$ por $C l^3\mathbb P_*(E)+C e^{-d l}$. Se conserva la parte de densidad constante $j/2$ y (Nucleo) por (Triangulo) para $D$. Se mantiene la notación $\mathbb P_*$ para la ley del perfil límite.

Para [contactos §7](manuscrito_equilibrio.md#capitulo-3), con los mismos bloques de longitud $l$, ley estacionaria y escala espacial $n$, una prueba $\phi$ de las medias de las alturas normalizadas a escala $\sqrt n$ satisface
$$
 \left|\mathbb E[(X(A)-cY(A))\phi]\right|
 \le C_{K,\epsilon}\left(
    l^{\Theta}\|\phi\|_\infty+
    l^{\Theta+1/2+\epsilon} n^{-1/2} C_1+
    l^{\Theta} n^{-1} C_2\right),
 \tag{ReemplazoLibre}
$$
donde $C_1,C_2$ son las sumas de cotas de derivadas de órdenes uno y dos de la prueba respecto de esas medias. Es invariante por suma de constantes. En efecto al dividir por $l$ el producto de la primitiva de (PrimitivaLibre) y la prueba a tiempo $l$, el borde cuesta el primer término. En el generador, los términos de media común se cancelan. La norma dos está acotada por $C(C_1 l^{-1/2+\epsilon}/\sqrt n+C_2/(ln))$, por la primera línea de (PrimitivaLibre) y las cuartas normas de las actividades para el resto cuadrático. Multiplicar por la cota de primitiva da los otros dos términos, pues la parte martingala se integra con un proceso continuo de variación finita y media de la integral cero por los momentos a horizonte finito.

Tomando $\epsilon<1/2-\Theta$ y $l=\lfloor\delta n\rfloor$ a $\delta>0$ fijo se obtiene $o(\sqrt n)$ como en (Reemplazo). El resto de [contactos §7](manuscrito_equilibrio.md#capitulo-3), que sólo usa sumas espaciales difusivas, (Peso), (FlujoVarios) y la extracción anterior, demuestra (Derivar) y (CampoSuave). Así queda extendida la ecuación para cada límite sin (CU).


### 4. Pocas celdas cerca del máximo

Se conserva (Pocos) de [máximos](manuscrito_equilibrio.md#capitulo-4) para todo límite a pendientes variables. Explicamos el cambio necesario allí para no usar (BEu). En todo compacto fijo la seminorma Hölder de orden $1/3$ del perfil límite tiene momentos de cada orden. Se obtiene por la suma sobre los niveles diádicos de los incrementos máximos multiplicados por $2^{k/3}$ usando (DifusivoLibre) a orden mayor que seis y tan alto como se necesite. La misma seminorma en un compacto ampliado, llamado $H$, acota la de $Q_\delta$ simultáneamente para $0<\delta<1$ y la de su máximo logarítmico $F$ a temperatura fija, por traslado y comparación en norma uniforme.

En un intervalo de longitud $D$ fija positiva, una densidad proporcional a $e^{a f(x)}$ con $[f]_{1/3}\le H$ y $a>0$ fijo se acota por
$$
                     C_{D,a}(1+H)^3 .
$$
Basta integrar cerca de un máximo en un radio $\min(D,(1+aH)^{-3})$. También vale para el cociente de los pesos respecto de la cuadratura uniforme, usando un máximo de la malla y al menos un nodo si el radio es menor que el paso. Así las densidades $w_x,p_x$ de [máximos §1](manuscrito_equilibrio.md#capitulo-4) tienen mayorantes en toda norma fija, suficientes para las cuadraturas y para el paso $A_\delta\to A$ en (Ciclo) por Hölder. A $\delta$ fijo el supremo de $A_\delta$ se estima con la integral de $|\mathcal K|$ en un compacto. En el límite se usa la convergencia en segunda norma del núcleo promediado. La integración por partes y el signo del determinante, independientes de (CU), dan (Cerca) y por ello (Pocos). Las temperaturas se mantienen fijas durante estos pasos.

<a id="capitulo-91"></a>

## 91 · Premios altos y tasa de desviaciones por la derecha

[Nota original](forma/derecha.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para constantes locales uniformes $C,d,a>0$, $T$ grande, $|n-cT|\le D R_T$ con $D\ge1$ fijo, y $B_T\le x\le a T$,
$$
       e^{-C N_T(x)}\le
       \mathbb P\{ H(T,n)+rn-jT\ge x\}
                   \le C e^{-d N_T(x)} .
 \tag{DerechaLibre}
$$
El suceso exige acceso desde cero. Las unidades de altura y longitud son las de [escalas](#capitulo-85). Las constantes pueden depender de $D$. La tasa se define por
$$
        x=T\,w_{1/b}(r)/b,\qquad
        N_T(x)=T/t_r(b)=x/b .
 \tag{TasaPropia}
$$
El número $b$ existe y es único en $[h_0^{-1},B_T]$ tomando $a$ suficientemente pequeño por compacidad, continuidad y crecimiento estricto. Se tiene $N_T(B_T)=1$ y, para $\lambda\ge1$ en el dominio,
$$
          d\lambda^{1+\omega}\le
             \frac{N_T(\lambda x)}{N_T(x)}
                   \le C\lambda^{2-\omega}
 \tag{ExponenteTasa}
$$
con $\omega>0$ fijo. En efecto en la razón de umbrales el factor de razón de las inversas de $b$ aparece con potencias entre $1+\alpha$ y $1+\beta$ por (RadiosRelativos). En la razón de tasas se multiplica $\lambda$ por ese factor. Basta escoger $\omega\le\min(1/(1+\beta),\alpha/(1+\alpha))$.

### 1. Un suceso de partida

Existen $\delta,p>0$ y $A<\infty$ tales que para todo $s$ suficientemente grande y toda pendiente del compacto, hay un desplazamiento **determinista** $m$ con
$$
         |m-cs|\le A R_s,\qquad
            \mathbb P\{\mathcal H_s(0,m)\ge\delta B_s\}\ge p .
 \tag{SubirLibre}
$$
Revisamos las hipótesis de [presión §§1–3 y 5](manuscrito_equilibrio.md#capitulo-5). Tomamos una sucesión de fallo con $\delta=p\downarrow0$ y $A\to\infty$ y extraemos la pendiente y una losa límite. El perfil centrado de entrada $X$ a longitud $R_s$ y altura $B_s$ tiene ajuste, momentos arbitrarios y comparación convexa en ambas orientaciones por [difusivo §3](#capitulo-79). Se puede reemplazar $R_s$ por su parte entera por el ajuste. El campo límite continuo $L(x,y)$ de premios centrados entre puntas que varían en la coordenada transversal es independiente de $X$ y existe por [puentes](#capitulo-86) después de extraer. Tiene la simetría de reflexión y la asociación por las listas de cobros y las interpolaciones crecientes. En lugar de la penalización cuadrática de (Celda) de aquella prueba, aquí basta
$$
  \mathbb P\{\sup_{[i,i+1]\times[k,k+1]} L>-d_0|k-i|\}
                    \le C e^{-d_1|k-i|}.
$$
Esto y las normas uniformes del máximo positivo se siguen de (ExcesoTotal) de [premio superior](#capitulo-87), disminuyendo $d_0$ y ampliando las celdas por redondeo. El acceso es simultáneo en cada compacto al pasar al límite.

Se obtiene $Y(y)=\sup_x(X(x)+L(x,y))$ con $\mathbb E Y(0)=0$ y $Y-Y(0)$ de ley $X$. Basta [escalas §3](#capitulo-85) para la localización en una lista finita de destinos y los momentos de tránsito estacionario. La continuidad y localización del límite en compactos se siguen de la penalización lineal y la oscilación espacial $O_q(\sqrt l)$ en longitud $l\ge1$. Por el fallo supuesto se tiene $L(x,y)\le0$ casi seguramente a puntos racionales y luego en todas partes. Recordamos la contradicción para esta penalización.

Si $\sup_y L(0,y)=0$ casi seguramente, por reflexión se tiene $\max_x L(x,0)=0$. Un primer punto de máximo $x_*$ elegido por la losa tiene momentos de todo orden por la cota de celdas. Por independencia y centrado, $Y(0)\ge X(x_*)$ implica igualdad. Entonces $X(x_*+1)-X(x_*)\le-L(x_*+1,0)$, imposible por el soporte superior no acotado al condicionar en $L$. Por continuidad del supremo en el origen, traslación y asociación de las condiciones decrecientes en $L$, resulta para algún $h>0$ que en cada celda unitaria de posibles inicios con probabilidad al menos $\epsilon>0$ hay pérdida $\ge h$ para toda llegada. En efecto se impone primero en un intervalo pequeño y se cubre la celda por traslaciones de él.

Para $M_l=\max_{[0,l]} X$ con $l$ entero grande, por [contactos §4](#capitulo-90), (Pocos), con probabilidad $\ge\pi>0$ se pueden cubrir los inicios que alcanzan $M_l-h$ por $k_h$ celdas unitarias con $k_h$ fijo. Dado el perfil, la probabilidad de perder $h$ en todas esas celdas es al menos $\epsilon^{k_h}$ por asociación. En los otros casos no hay ganancia desde el interior. Así la media del máximo sobre $[0,l]$ de la salida con inicios restringidos a ese intervalo es a lo sumo $\mathbb E M_l-h\pi\epsilon^{k_h}$.


Para pasar al máximo sin restricción usamos el mayorante $M_l-h\mathbf1_{\{\text{éxito de la pérdida}\}}$ en el interior. La corrección positiva a este mayorante cuesta $o(1)$ en media. En efecto los incrementos de $X$ son ergódicos bajo traslación entera con reanclaje, por (MezclaLibre) de [mezcla](#capitulo-89) aplicado a dos funciones cilíndricas acotadas Lipschitz de incrementos en compactos a distancia $k$. En la malla la función de un compacto tiene constante $O(1/B_s)$ en las diferencias de alturas y soporte $O(R_s)$, con distancia proporcional a $kR_s$ al otro bloque para $k$ grande. Queda $O(k^{-1/2})$ al pasar al límite. Por densidad se tiene mezcla. El supremo en cada semieje es infinito casi seguramente, pues su finitud es invariante y no puede tener probabilidad uno por el piso $d\sqrt l$ para la media de la parte positiva de $X(\pm l)$ y su segunda norma $\le C\sqrt l$. De aquí $M_l-X(0),M_l-X(l)\to\infty$ en probabilidad. Las ganancias potenciales sobre la altura de cada borde desde su semieje exterior, incluyendo $h$, tienen partes positivas integrables de ley independiente de $l$. Para distancia de índices $k$ se usan $O(1+k)$ parejas de celdas, un término espacial de norma $q$ a lo sumo $C_q\sqrt{1+k}$ y la pérdida $d_0 k$ salvo error exponencial. Sumar a orden $q>6$, usando Cauchy–Schwarz en la excepción y las cotas de los máximos positivos de $L$, basta para la integrabilidad. Al restar la distancia del máximo al borde la esperanza positiva tiende a cero por integrabilidad uniforme. Resulta $\mathbb E\max_{[0,l]}Y<\mathbb E M_l$, contradicción. Así se demuestra (SubirLibre).


### 2. Concatenar y corregir la velocidad

Hay $L$ fijo grande y $q_0$ tal que, para $q\ge q_0$ entero y $s=T/((1+L)q)$ suficientemente grande,
$$
       \mathbb P\{\mathcal H_T(0,n)\ge(\delta/2)q B_s\}
                                      \ge p^q/2 .
 \tag{ConcatenarLibre}
$$
Usamos $q$ éxitos de (SubirLibre) en losas independientes. Para la última losa, de longitud $t=Lqs$, el desplazamiento pedido $m'=n-qm$ cumple
$$
           |m'-ct|\le A q R_s+D R_T\le(A+1)q R_s
$$
para $q$ grande según $L,D$ pues $2\Theta<1$. Para $\epsilon>0$ fijo pequeño, por (Precio) y (RadiosRelativos) podemos encontrar $|z-r|\le\epsilon/B_s$ con $v'(z)=m'/t$ eligiendo $L$ suficientemente grande. Basta $d\epsilon^\beta\ge(A+1)/L$ pues $R_s/s=w_{1/B_s}(r)$. Volver de $z$ al precio $r$ cuesta a lo sumo $\epsilon(A+1)q B_s$ al usar $v(z)\ge v(r)+(z-r)c$. Elegimos $\epsilon(A+1)<\delta/4$. El error de puente a precio $z$ tiene primera norma $\le C B_t(z)\le C'(Lq)^\Theta B_s$ con $H^+$ por (PuentesLibres), (Reloj) y $B_s(z)\asymp B_s$. A $q_0$ grande, por Markov y el acceso se obtiene la corrección con costo $\le(\delta/2)q B_s$ con probabilidad al menos $1/2$. Las elecciones se hacen en el orden $\epsilon,L,q_0$ y después el mínimo de $s$.

Para $b$ de (TasaPropia), elegimos $q=\lceil C_* N_T(x)\rceil$. Se tiene $s\asymp t_r(b)/(C_*(1+L))$ con factores absolutos, de modo que
$$
             qB_s\ge d C_*^{1-\Theta}(1+L)^{-\Theta}x .
$$
Tomamos $C_*$ grande fijo para alcanzar el umbral requerido y $q_0$. Después se reduce $a$ para asegurar que $b$ sea tan grande como se necesite, por la cota inferior uniforme de $w_{1/b_0}$ a cada $b_0$ fijo. (ConcatenarLibre) prueba el minorante de (DerechaLibre).

### 3. Costo superior

Aplicamos (Multiescala) a $b'=C_*' b$ con $C_*'$ suficientemente grande fijo. Si $b'>B_T$ basta aumentar la constante de la cota, pues $N_T(x)=t_r(B_T)/t_r(b)$ está acotado en ese caso. En el otro caso,
$$
              C_0 T/t_r(b')\le C_0 (C_*')^{-2}N_T(x)
                                      \le x/(2 b') .
$$
Así con $u=x/(2b')$ se obtiene el mayorante requerido. En realidad vale para todos los caminos de duración completa $T$ con inicio o final en una celda móvil determinista de ancho $R_T$ o con una visita a ella. No se necesita un extremo fijo.


### 4. Una primera equivalencia de orden para las dos presiones

Con $\lambda>0$ pequeño, $c=v'(r)$, se tiene localmente sin (CU)
$$
    \boxed{\quad d\,\lambda^2 w_\lambda(r)
     \le L_c(\lambda)-\lambda g(c)
     \le \Delta_\lambda(r)
     \le C\,\lambda^2 w_\lambda(r) .\quad}
 \tag{PresionPropia}
$$
Para el extremo derecho se toma $b=d_*/\lambda$ con $d_*>0$ fijo menor que el exponente $d$ de (Multiescala). En la definición de [A §§2.1 y 11, (Sand)](../../notas/A/OSBD_integrabilidad_bulk.md) el premio $W_T(r)-jT$ es el mayor $Z$ hacia un destino fijo. Integrando la cola de (Multiescala) para $T\ge t_r(b)$,
$$
        \mathbb E\exp(\lambda(W_T(r)-jT))
                        \le C\exp(C T/t_r(b)).
$$
Tomamos $T\to\infty$ y usamos (RadiosRelativos). Para la comparación intermedia se incluye una única pareja a velocidad $c$ en ese máximo y se pasa a la presión. Para el extremo izquierdo se toma $T=n/c$ con $n=\lceil c\,t_r(M/\lambda)\rceil$. La cota inferior de (DerechaLibre) a $x=B_T$ da probabilidad $\ge e^{-C_1}$, y $B_T\ge M/\lambda$. Por concatenación independiente en la misma dirección, como en [A §11.3, (LPt)], se obtiene el piso $(M-C_1)/T$ para la presión centrada. Se fija $M>C_1+1$ y se usa otra vez (RadiosRelativos).

Por (Precio), para cada radio $h$ pequeño el costo de tangencia a la distancia $h$ es comparable a $h w_h(r)$. Así los minimizadores en la dualidad puntual de [A] están a distancia $O(\lambda)$ de $r$ por (PresionPropia), la no negatividad de la presión centrada y la convexidad de $v$. No hace falta ninguna cota de curvatura puntual.

<a id="capitulo-92"></a>

## 92 · Número de ramas, desplazamiento de la separación y palabra marcada

[Nota original](forma/ramas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** En las unidades $B=B_T$, $R=B^2$ de [escalas](#capitulo-85), se conservan (Ramas) de [estabilidad](manuscrito_equilibrio.md#capitulo-10), (Familias), (Sobrevive) y (DosOrigenes) de [coalescencia](manuscrito_equilibrio.md#capitulo-8), reemplazando $T^{2/3}$ por $R$ en estos dos últimos. Se usan las mismas ventanas en unidades propias, con cualquiera de las reglas comunes de desempate extremo.

### 1. Trayectorias disjuntas en una losa ordinaria

Para una duración $s$ grande y celdas de ancho $\delta R_s$ con $\delta$ pequeño fijo, sean cuales sean sus posiciones, se tiene
$$
           \mathbb E\exp\{\lambda\max\mathcal H_s/B_s\}
                                  \le e^{-\kappa}
 \tag{PasoLibre}
$$
para $\lambda,\kappa>0$ fijos uniformes. Aquí el máximo es sobre las parejas de sitios y su exponencial se toma cero sin acceso. A distancia transversal de centros $\ge D R_s$ la afirmación se sigue de (ExcesoTotal) de [premio superior](#capitulo-87) haciendo primero $D$ grande a un parámetro fijo pequeño. Se preserva al disminuir el parámetro, cambiando $\kappa$ por proporcionalidad por Jensen. Para centros a distancia acotada en esas unidades se aplica la prueba del [paso negativo](manuscrito_equilibrio.md#capitulo-8) con (PuentesLibres) para el déficit, y (ExcesoTotal) para las colas positivas. En todo límite puntual $L(0,w)$ la media es estrictamente negativa. En efecto en la notación de [derecha §1](#capitulo-91), $Y(w)$ lo domina y está centrada, y la igualdad obligaría $X(1)\le L(0,w)-L(1,w)$, en contradicción con independencia y soporte superior no acotado. La convergencia en compactos de los campos a puntas variables y la integrabilidad uniforme en el convenio $H^+$ permiten obtener media estrictamente negativa uniforme para $\delta$ suficientemente chica y $s$ grande, por contradicción con $\delta\downarrow0$, $s\to\infty$. Se usa Taylor con el momento exponencial positivo y la segunda norma del déficit, lo que da (PasoLibre).


Con la notación $\mathcal N_T(A,D)$ de [coalescencia §3](manuscrito_equilibrio.md#capitulo-8), para $s=T/m$ grande se tiene
$$
 \mathbb P\{\mathcal N_T(A,D)\ge k\}
      \le\binom{k+N_m}{N_m}^{m+1}
                   \exp\{k(\lambda A B_T/B_s-\kappa m)\},
 \qquad N_m=\lceil C(1+D m^{2\Theta})\rceil .
 \tag{GrupoLibre}
$$
Se cubre el tubo de radio $D R_T$ por las celdas de (PasoLibre) en cada corte de las $m$ losas de duración $s$. Hay a lo sumo $N_m$ celdas por (Reloj). Se enumeran las sucesiones ordenadas de $k$ celdas en cada corte, se usa (PasoLibre) por losas independientes para la suma sobre un itinerario y (Disjuntos) para $k$ itinerarios con certificados disjuntos. Cada certificado conserva las opciones en los extremos fijados de cada paso. Basta una unión finita.

Tomando $m=\lceil k^{1/2}\rceil$ la probabilidad es $\le e^{-d k m}$ si $A,D\le C_0 k^{1/4}$, $k$ suficientemente grande según $C_0$ y $s$ grande. En efecto $1/4+\Theta<1$ y $1/4+\Theta/2<1/2$. Entonces $N_m\log(k+2)=o(k)$ y $A B_T/B_s=o(m)$. Se cumple la restricción sobre $s$ al consultar $k\le C_1(1+R_T)$ para $k$ grande.

### 2. Ramas desde una entrada

Se da una lista determinista de premios, con soporte viable no vacío en una ventana transversal de radio $D R_T$. Para todas las salidas con acceso de otra ventana igual se eligen los caminos inferiores. Vale esta construcción en ambas orientaciones temporales y con premios independientes de la losa. Fijado $0<\beta_0<1$, la cantidad $N$ de sitios diferentes que usan los elegidos en el corte a duración $\beta_0T$ desde la entrada satisface
$$
                            \|N\|_p\le C_{D,\beta_0,p}.
 \tag{RamasLibres}
$$
Las constantes son uniformes en compactos de fracciones admisibles.


Para verlo, restamos el máximo de los precios y por [PuentesLibres](#capitulo-86) usamos un sitio de máximo precio hacia todas las salidas. Fuera de una probabilidad $C_{D,p}L^{-p}+C_D e^{-d_D T}$ el premio de cada elegido sin precios es $\ge-L B$. Por (ExcesoTotal) en los dos extremos se tienen confinamiento en radio $C_D L R$ y precio $\ge-C_D L B$ en cada subtramo, salvo el mismo tipo de fallo, pues se pueden acotar por arriba todos los prefijos y los sufijos. Por (Tramos) se admite también para cada elegido y subtramo de longitud $s$ la oscilación
$$
                       \le C_D L^2 R ((1+s)/T)^\theta
 \tag{ModuloPropio}
$$
con $V\le L$ en esa prueba. Usamos $L=k^{1/4}$ para el confinamiento y el piso de premio. Elegimos un camino por posición en el corte. Entre el corte y la salida son ordenados y no comparten posiciones ni cobros, por el desempate consistente. Se aplica (GrupoLibre) en ese tramo de duración comparable a $T$ con $k\le C_D(1+R_T)$, lo que prueba (RamasLibres). La misma cuenta da esperanza acotada para el número de posiciones de un árbol con una restricción anterior al corte, cuando se conservan sólo caminos en un tubo fijo de premio centrado $\ge-L B$ entre el corte y las salidas. Basta que la elección conserve la propiedad de compartir los prefijos hasta un encuentro.

En el equilibrio ordinario para una ventana de longitud $\le 1+R_T$, la conclusión de (RamasLibres) se tiene también para el número de antepasados en tiempo inicial. Se usan los óptimos a los dos extremos de la ventana para el confinamiento por [escalas §3](#capitulo-85) y orden. El mismo apartado da el tránsito de uno de ellos en norma $p$ a escala $B$, y las oscilaciones en los cortes de entrada y salida en radio $C L R$ son $O_p(\sqrt L B)$ en norma $p$ por (DifusivoLibre). Se consigue así simultáneamente el piso $-C L B$ para todos los elegidos salvo probabilidad $C_q L^{-q}$ con $q$ arbitrario. Se vuelve a usar (GrupoLibre) a duración completa.

Por traslación y monotonía el número medio de antepasados para $l$ destinos consecutivos es $1+(l-1)\mathbb P(I_0\ne I_1)$. Se concluye
$$
           \mathbb P(I_0(T)\ne I_n(T))
                             \asymp \min(1,n/R_T)\qquad(n\ge1).
 \tag{OrigenesLibres}
$$
La probabilidad de un cambio en dos destinos consecutivos es también la de que un origen prescrito tenga algún descendiente elegido. Cada origen utilizado envía una unidad de masa a su primer destino, existente por el cono, y los receptores son exactamente los sitios con cambio respecto del anterior por monotonía. Las intensidades coinciden por traslación. En efecto, la cuenta de antepasados da el mayorante a $n=1$ y luego por unión. A distancia $\lceil C R_T\rceil$ la probabilidad es al menos $1/2$ para $C$ grande por confinamiento. Subdividir en tramos de a lo sumo $n$ filas y usar orden y traslación da el minorante.


### 3. Transferencia del punto marcado

Tomamos $M_n$, $I_{0,n}$, $\nu_n=I_{0,n}\,d\lambda/M_n$ en la convención de [palabra marcada](manuscrito_equilibrio.md#capitulo-9), donde la última notación significa la medida de densidad $I_{0,n}/M_n$ respecto de $d\lambda$. Usamos el desempate mínimo hacia atrás. La separación ordinaria $(b,s)$ existe por (OrigenesLibres). Se tiene la misma implicación de transferencia que (Palabra), con el siguiente mayorante, para $l\ge2$ entero, $0<\tau<1$,
$$
 \nu_n(E)\le C\left(e^{-d l}+
             \exp(C\log^{100}(2+l))\sqrt\tau+
            (1+l)^3((l+2)/\tau)^{l+2}\mathbb P(A)\right).
 \tag{PalabraLibre}
$$
En efecto la cola se paga con (ContactoLibre) y $M_n\ge j/2$. Para la ausencia de marcas en las cuatro filas se usa (PruebaPeso) de [testigos](#capitulo-77) con duración uno y $B=100$ en la notación de esa prueba. El déficit de la arista es $\le m_i\le l$ en el caso de interés, su supremo ponderado está acotado por [aristas](#capitulo-78), la probabilidad de fallo de la ausencia se acota por $4\tau$ y basta $I\le l^2$. Se aplica primero a un horizonte finito y luego se toma límite. El resto del argumento de [palabra marcada §1](manuscrito_equilibrio.md#capitulo-9) sigue sin cambios, pues sólo usa la geometría de los premios, el desempate, la construcción por el pasado y Mecke con la segunda letra forzada por el punto de separación. La construcción por el pasado también se deduce de (OlvidoLibre) de [olvido](#capitulo-68) tomando la varianza condicional de indicadores de un gradiente dados los últimos relojes y dejando crecer su duración. A cada tiempo fijo la entrada está determinada por sus relojes pasados, y lo mismo vale a todos los tiempos racionales y por las trayectorias al resto. Una realización modificada en una losa usa esa misma entrada en el corte anterior, por la evolución directa y la absoluta continuidad en las fórmulas de Mecke.

Escribimos $T_n=t_r(\sqrt n)$, $R_{T_n}=n$, para $n$ grande. Para $\epsilon>0$ y $p>0$ fijos,
$$
  \nu_n\{|u|\notin[n^{-\epsilon}T_n,n^\epsilon T_n]
                  \text{ o }|i-cu|>n^{1+\epsilon}\}
                              \le C_{\epsilon,p}(\log n)^{-p}.
 \tag{ZonaLibre}
$$
Basta $\epsilon$ arbitrariamente pequeño fijo. En la ley ordinaria la separación antes de $-n^\epsilon T_n$ cuesta $O(n^{-2\theta\epsilon})$ por (OrigenesLibres) y (Reloj). La separación a distancia temporal menor que $2n^{-\epsilon}T_n$ implica que a esa duración los orígenes son iguales, con radio natural $\le C n^{1-2\theta\epsilon}$, de modo que el fallo cuesta cualquier potencia inversa de $n$ por confinamiento. En el horizonte $2 n^\epsilon T_n$ el radio es $\le C n^{1+2\Theta\epsilon}$ y $2\Theta<1$ permite también exigir $|b-cs|\le n^{1+\epsilon}/2$. En (PalabraLibre) la segunda letra da $b=i$ y $|s-u|\le\tau$. Con $l=\lceil(\log n)^{1/3}\rceil$ y $\tau=\exp(-(\log n)^{1/3})$ se absorben los dos primeros errores frente a cualquier potencia de $\log n$ y el costo $n^{o(1)}$ en el último frente a la potencia obtenida. Esto prueba (ZonaLibre).

<a id="capitulo-93"></a>

## 93 · Regularidad en las dos puntas y los dos tiempos en escala local

[Nota original](forma/regularidad.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Se usa $B=B_T(r)$, $R=B^2$ y la referencia transversal de [escalas](#capitulo-85). Escribimos $U$ para el premio óptimo centrado dividido por $B$ a tiempos $s T,t T$ y posiciones transversales $xR,yR$, con la convención habitual de filas enteras. Admitimos tiempos en un compacto fijo, $t-s\ge a>0$, posiciones en un compacto fijo y ambas caras de las marcas. En toda esa familia se tiene con probabilidad que tiende a uno el acceso simultáneo. Para el supremo del módulo de $U$ se tiene ajuste, y el módulo de continuidad a distancia $\lambda$ en las cuatro coordenadas tiende a cero en probabilidad al crecer $T$ y después hacer $\lambda\downarrow0$. Las traslaciones deterministas y las pendientes en compactos interiores se admiten uniformemente.

### 1. Costo del módulo espacial

Para dos tiempos deterministas fijos y todo $p>0$ el límite superior de la probabilidad de fallo de acceso o de que el módulo espacial en una de las dos puntas a distancia $\lambda$ supere $\lambda^{1/4}$ es $\le C_p\lambda^p$ para $\lambda$ pequeño. Vale uniformemente en los dos tiempos en el dominio ampliado a duraciones $\ge a/2$. Basta [puentes §2](#capitulo-86) tomando el parámetro de inclinación $a'$ de esa prueba igual a $\lambda^{-1/4}$ y $T$ suficientemente grande según $\lambda$. La contribución de la deriva es $O(\lambda^{3/4})$, el costo de los dos comparadores $\le C_q\lambda^{q/4}$ y el de la oscilación de los perfiles de salida $\le C_q\lambda^{q/4-1}$ a orden $q$ arbitrario. En la punta de entrada la reflexión requiere también el módulo a una fila en la salida, absorbido en la misma tolerancia para $T$ grande. Se pueden multiplicar las tolerancias por cualquier constante fija positiva.

### 2. Una malla interior común

Tomemos dos consultas a distancia $\le\lambda$ en las cuatro coordenadas. Redondeamos el tiempo inicial mayor hacia arriba a la malla de paso $\lambda$, y el final menor hacia abajo. Dejamos un paso adicional por cada lado hacia adentro para evitar cortes coincidentes con las puntas. Queda un intervalo de malla común de longitud $\ge a/2$, y cuatro huecos de longitud $\le3\lambda$ en las unidades reescaladas. Usaremos (Tramos) y (TramosInf) de [premio superior](#capitulo-87) en toda la caja, de duración múltiplo fijo de $T$, lo que por (Reloj) sólo cambia las constantes.

Con probabilidad de fallo de límite superior $\le C_p\lambda^p$ para cada $p>0$, se puede pedir lo siguiente.

* La variable $V$ de (Tramos) y (TramosInf) es $\le\lambda^{-\theta/8}$.
* En todas las parejas de fechas de malla separadas por $a/2$ hay acceso, premio $U$ de módulo $\le\lambda^{-\theta/8}$ y módulo espacial a radio $\lambda^{\theta/2}$ de costo $\le\lambda^{\theta/8}$ en cada punta. Las posiciones se toman en el compacto original ampliado dos unidades.

En efecto se usa (PuentesLibres), la cota de §1 y la unión en $O(\lambda^{-2})$ pares de tiempos, subiendo el orden del momento.

Para cada consulta se construyen las dos conexiones de borde por (TramosInf), sumando luego (Tramos) y (TramosInf) en cada una para su desplazamiento, desde la punta inicial y hacia la punta final. En unidades de la caja pierden a lo sumo $C\lambda^{5\theta/8}$ y las nuevas posiciones en los tiempos de malla distan $\le C\lambda^{13\theta/8}$ de las originales, para $T$ bastante grande según $\lambda$. Se pueden unir por la malla. El óptimo completo tiene por tanto acceso y valor al menos $-C\lambda^{-\theta/8}$. Por (Tramos) su oscilación es $\le C\lambda^{-\theta/8}$. En cada trozo complementario al hueco inicial o al final el precio tiene un mayorante $C\lambda^{-\theta/8}$ usando la punta original del otro lado. De aquí que ambos trozos de borde de ese óptimo tengan precio $\ge-C'\lambda^{-\theta/8}$ y por (Tramos) oscilación $\le C''\lambda^{7\theta/8}$. También tienen precio $\le C\lambda^{5\theta/8}$. Son cotas simultáneas, sin unir sobre ubicaciones aleatorias.

Para ambas consultas las nuevas puntas de malla, tanto en los caminos construidos como en los óptimos, distan por lado a lo sumo $\lambda+O(\lambda^{7\theta/8})<\lambda^{\theta/2}$ entre sí. El premio en una de las consultas se mayora con el tramo interior de su óptimo y se minora en la otra con las conexiones construidas. Por el módulo en la malla se concluye
$$
       \limsup_{T\to\infty}\mathbb P\{
        \text{falta algún acceso o }
          \operatorname{osc}_{\lambda} U>C\lambda^{\theta/8}\}
                          \le C_p\lambda^p .
 \tag{CuatroLibre}
$$
El ajuste del supremo se obtiene del mismo cálculo o de una malla fija y §1. El argumento no exige que un camino se pueda prolongar verticalmente a una fecha con la misma coordenada transversal. Se aplican directamente (Tramos) y (TramosInf) a las dos caras de las marcas. Cambiar de cara con el sitio fijo podría cambiar mucho el premio óptimo.

<a id="capitulo-94"></a>

## 94 · Estabilidad con exponentes locales

[Nota original](forma/estabilidad.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Se conservan los dos enunciados (Estabilidad) y (SinParCercano) de [estabilidad §1](manuscrito_equilibrio.md#capitulo-10) en las escalas $B_T,R_T$ de [escalas](#capitulo-85), en el sentido de sus límites sucesivos. La prueba vale para listas de entrada arbitrarias independientes en conjunto de los relojes de la losa. Se puede leer en ambas orientaciones. En particular no se exige independencia mutua de las listas. Usaremos más adelante también el costo de una prueba en una franja. Damos las cotas adaptadas.

### 1. Aumentar un paso de un testigo

Sea una losa ordinaria de duración $S$, dividida en $m$ intervalos de duración $s=S/m\ge s_0$ con $s_0$ suficientemente grande. En cada corte se usan celdas de ancho $R_s$ en la coordenada transversal. Consideremos trayectorias con un rango determinista de celdas iniciales de cardinal $\le C_* m^{C_*}$, donde $C_*$ es fijo. Salvo probabilidad $C e^{-d m}$, toda trayectoria de premio efectivo centrado $\ge-m B_s$ tiene al menos $m/2$ pasos tales que
$$
     |b-a|\le J,\qquad Z_{\rm paso}\le J B_s
 \tag{ModeradoLibre}
$$
para los índices de celda $a,b$ de entrada y salida, $J$ fijo. En efecto por (ExcesoTotal) se tiene la cota (CeldaUna) de [anticoncentración §2](manuscrito_equilibrio.md#capitulo-6), pues la oscilación es al menos $|b-a|-1$ en unidades del paso. Si $U$ es el máximo del paso dividido por $B_s$, $V=(U+2k|b-a|)^+$ tiene momento exponencial uniformemente acotado para $k$ pequeño. Como en (Itinerario), salvo el fallo indicado, en toda lista de celdas se tiene
$$
              \sum_{\rm pasos} (V-k|b-a|)\le C_0 m.
$$
Se usa Chernoff por listas y se suman los incrementos con costo $e^{-\lambda k|b-a|}$. En una trayectoria con el piso de premio requerido resulta $\sum k|b-a|\le (C_0+1)m$ y $\sum V\le(2C_0+1)m$. Esto prueba (ModeradoLibre) por elección de $J$ suficientemente grande. La cota se puede elegir con $J$ independiente de $C_*$ para $m$ grande según $C_*$.

Para una celda inicial y todas las finales con $|b-a|\le J$ existe probabilidad positiva uniforme de poder unir **todas** las parejas con ganancia centrada $\ge(J+1)B_s$ dentro del radio $D_0 R_s$ de su recta central, para cierto $D_0$ fijo. Para cada punto en una losa límite compacta se tiene soporte superior no acotado por (DerechaLibre), pues la tasa de (TasaPropia) es acotada a nivel fijo en las unidades de altura de la losa. Por continuidad se admite un entorno cerrado con probabilidad positiva de superar un umbral algo mayor. Una subcubierta finita y la asociación permiten imponerlo en toda la ventana. El argumento por contradicción de [anticoncentración §2](manuscrito_equilibrio.md#capitulo-6) usa sólo esta extracción y el acceso simultáneo. La restricción del radio se obtiene por confinamiento en [puentes §2](#capitulo-86). El evento es creciente y local a la caja.

En una franja de ancho $D R_T$ y duración $S=\zeta T$, con $D,\zeta>0$ fijos, consideremos una trayectoria testigo que cruza la losa en el tercio central y cumple (ModeradoLibre) en al menos la mitad de los pasos. Se puede consultar sólo esa condición local de cada paso, prescindiendo del piso global. Dentro de la franja se efectúa el acoplamiento creciente de [anticoncentración §3](manuscrito_equilibrio.md#capitulo-6). En cada paso se sortea una clase de residuos de las celdas iniciales módulo un entero $b_0>2D_0+4$, independientemente entre pasos. En la clase se seleccionan las cajas cuyas celdas tocan el tercio central, contenidas en la franja para $m$ grande por (Reloj). Se reemplazan, cada una con probabilidad $1/m$ independientemente, mediante el acoplamiento con la ley condicionada al éxito de la ventana. El acoplamiento es por inclusión por Harris y el argumento de conteos finitos de aquella nota.

Hay a lo sumo $C_{D,\zeta} m^{1+2\Theta}$ cajas en cada selección de clases por (Reloj). Para una caja y su suceso $E$ la densidad marginal nueva es $1+m^{-1}(\mathbf1_E/\mathbb P(E)-1)$, de segunda norma al cuadrado $\le1+C/m^2$. Para la ley de todo el interior la distancia de variación es entonces
$$
               \le C_{D,\zeta}m^{-(1/2-\Theta)}
 \tag{VariacionLibre}
$$
por producto, Cauchy–Schwarz y promedio en las clases. Para un testigo elegido antes del acoplamiento, la probabilidad condicional de que en al menos un paso de los indicados se fuerce el suceso es al menos $1-(1-1/(b_0 m))^{m/2}\ge p_0>0$. En ese caso se mejora su premio en al menos $B_s$ sin salir de la franja, por reemplazo del paso conservando sus dos sitios extremos. Los demás pasos siguen disponibles.

En particular dado el exterior de la franja, si se exige que el máximo que cruza por dentro sea $\le z$ y haya un testigo como arriba con valor $>z-B_s$, el costo de la exigencia es $\le C_{D,\zeta}m^{-(1/2-\Theta)}/p_0$ para $z$ determinado por el exterior. Se usa el incremento del indicador de máximo $>z$, no decreciente bajo el acoplamiento. Se admiten premios o restricciones antes o después del tramo fijados al revelar el exterior. Todos los controles auxiliares de la geometría usados para producir el testigo se deben descontar aparte.

Para utilizar este resultado con ganancia $>b B_T$, $0<b<1$, se puede escoger
$$
                    m=\lfloor c_* b^{-1/\Theta}\rfloor
 \tag{ElegirPasos}
$$
con $c_*>0$ suficientemente chico según $\zeta$ y las constantes locales, para $b$ chico. Entonces $B_s>b B_T$ por (Reloj), y $m B_s/B_T\ge d_\zeta m^{1-\Theta}$ crece. Si $b B_T\ge1$, también se puede exigir $s\ge s_0$ simultáneamente al elegir $c_*$, pues $B_T\le C T^\Theta$. A $b$ fijo la restricción sobre $s$ se cumple para $T$ suficientemente grande.


### 2. Excluir dos trayectorias próximas que no se tocan

En [estabilidad §3](manuscrito_equilibrio.md#capitulo-10) se considera cada lista elegida por el desempate inferior, desde una entrada prescrita, hasta el primer destino cuyo óptimo pasa por su posición en el último corte del tramo de prueba. Al estar fijada la lista por Mecke, la condición de elección es decreciente en el fondo. Dada la elección, para comprobar lo del primer destino se usa sólo el lado izquierdo, ya que los elegidos de los destinos anteriores quedan a su izquierda en sentido amplio. La prueba de existencia de un rival estricto a la derecha en el tramo es creciente en el lado derecho y no usa cobros de la lista. Así por Harris se puede pagar por su costo fresco antes de reintegrar las elecciones. A la izquierda se usa el último destino. Los caminos de la misma clase de posición coinciden en el prefijo hasta ese último corte, de modo que esta selección conserva cualquier rival lateral. Este razonamiento, incluido el uso de las marcas en tiempo físico también para la lectura inversa, es independiente de las escalas.

Si el tramo tiene longitud $\zeta T$ y el rival exigido premio centrado $\ge-A B_T$, dividimos en $m$ pasos de duración $s=\zeta T/m$. En cada corte el rival debe estar en un intervalo fijo de longitud $\le 2r_0 R_T+2$ para tolerancia $r_0$ en unidades de $R_T$. Para $r_0$ suficientemente chico según $m$ y $T$ grande esto es $\le\delta R_s$ de (PasoLibre). Por esa cota y la independencia de los pasos en la comparación fresca, el costo es
$$
          \le \exp\{\lambda A B_T/B_s-\kappa m\}
                  \le \exp\{C_\zeta A m^\Theta-\kappa m\}.
$$
La suma de las probabilidades de selección de listas es la esperanza en (RamasLibres) de [ramas](#capitulo-92), acotada. Se elige $m$ grande antes de reducir $r_0$. Queda (SinParCercano).

### 3. Un corte y dos entradas

Se comprueba ahora (Estabilidad). Describimos la reducción para precisar dónde entra el costo de §1. La probabilidad de que falle el confinamiento en un compacto o el módulo (ModuloPropio) con constante suficientemente grande para las dos listas, o el piso de premio en los subtramos, se hace tan pequeña como se quiera por [ramas §2](#capitulo-92). Se incluyen todas las consultas de la segunda entrada en el compacto del corte de la primera, ampliado en una unidad propia. Dos óptimos de la segunda con posiciones distintas en el corte anterior permanecen separados en el tramo entre cortes. Por §2, en un subintervalo interior prefijado se separan al menos una distancia fija $d R_T$ en algún momento, salvo otro error arbitrariamente chico. Por el módulo de los tres caminos, en una losa de una malla temporal fija, uno de esos dos se puede aislar en el tercio central de una franja fija que los otros dos evitan. Se usan las mallas de [estabilidad §4](manuscrito_equilibrio.md#capitulo-10), ajustando el paso temporal por la potencia $\theta$ de (ModuloPropio). Hay un número fijo de franjas posibles, elegidas antes de la tolerancia de variación de altura.

Para cada franja se revelan sus relojes exteriores. Las posiciones $y$ que interesan en el corte de la primera entrada se enumeran por los óptimos de esa entrada que evitan la franja, restringiendo desde el corte hasta la salida a premio centrado $\ge-L B_T$ y al compacto ya fijado. El número a enumerar tiene esperanza acotada por (GrupoLibre) como en [ramas §2](#capitulo-92). El elegido original que evitaba la franja sigue elegido con la restricción de evitarla. En la segunda entrada se compara el máximo $M_0(y)$ hacia $y$ evitando la franja y $M_1(y)$ atravesándola por dentro. El primero es determinado por el exterior.

Si los dos destinos de esa entrada están a distancia $\le r_0R_T$ de $y$, se puede prolongar hasta $y$ desde un corte posterior a la franja, con cambio de premio arbitrariamente pequeño $\lambda' B_T$ en el último tramo y en el valor irrestricto hacia cada destino. Basta el módulo espacial y el acceso de [puentes §2](#capitulo-86) en las ventanas compactas para el último tramo y para la duración desde la segunda entrada. Se descuenta el fallo antes de condicionar, haciendo $r_0$ pequeño y luego $T$ grande según $\lambda'$. Como en [estabilidad §5](manuscrito_equilibrio.md#capitulo-10), obtenemos $M_0(y)$ finito, $M_1(y)\le M_0(y)+2\lambda' B_T$ y un testigo en el tercio central con valor $\ge M_0(y)-2\lambda' B_T$. Se toma (ElegirPasos) a $b=4\lambda'$. En el tramo de la franja el testigo conserva el piso $-L B_T\ge-mB_s$ para $\lambda'$ pequeña, y se descuenta aparte el fallo de (ModeradoLibre) sobre los comienzos posibles, en número $\le C(1+m^{2\Theta})$.

Para una posición enumerada el costo condicional de estas exigencias, manteniendo sólo las que especifica §1, es $\le C m^{-(1/2-\Theta)}$ por (VariacionLibre). Se multiplica por la esperanza acotada de la cantidad enumerada y se suma sobre las franjas. Se elige $\lambda'$ pequeña después de fijar la geometría. Esto demuestra (Estabilidad) con el orden de límites y en ambas orientaciones. No se usó la velocidad de convergencia de un módulo al pasar de la primera a la segunda entrada.

<a id="capitulo-95"></a>

## 95 · Premios y relleno en una losa corta con escala variable

[Nota original](forma/relleno.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Probamos los enunciados de [relleno §§1–2](manuscrito_equilibrio.md#capitulo-12) y [premios locales §1](manuscrito_equilibrio.md#capitulo-15) en las unidades de [escalas](#capitulo-85), y deducimos directamente (PuntoComun). Usamos $S$ como duración grande de referencia, $R=R_S$, $B=B_S$. Las posiciones $x,y$, la oscilación $D$ y los premios $U=Z/B$ se dan aquí en las unidades de la losa de referencia.

### 1. Por qué el desvío es más caro que un premio alto

Tomamos $t=\sigma S$ con $\sigma>0$ pequeña. Para $l>0$ fijo, sea $b_l$ el de (TasaPropia) de [derecha](#capitulo-91) a tiempo $t$ y umbral $l B$. Ponemos $N_l=N_t(l B)=l B/b_l$. Siempre se entiende primero $S$ suficientemente grande según $\sigma$, con estimaciones uniformes a partir de ese umbral. En efecto $l B/B_t$ crece al reducir $\sigma$ por (Reloj), y $l B/t\to0$ al crecer $S$ a $\sigma$ fijo. En particular $N_l$ está entre dos potencias de $1/\sigma$ con constantes que pueden depender de $l$, con exponente inferior positivo. Lo mismo vale para $B/b_l$. Para toda pareja $l'\ge l$ se tiene
$$
              d(l'/l)^{1+\omega}
                    \le N_{l'}/N_l\le C(l'/l)^{2-\omega}.
 \tag{TasaBreve}
$$
Se usan listas finitas fijas de umbrales y las constantes de esta última cota son independientes de las listas.

Para $r_0>0$ fijo y $C_0$ fijo, la existencia de un camino de duración $t$ que toque la banda $|x|\le C_0$, con
$$
          D\ge r_0,\qquad U\ge-C_0(1+D),
$$
tiene probabilidad
$$
              \le C_{r_0,C_0}\exp(-d_{r_0,C_0}(B/b_l)^2)
                    =o_\sigma(1)\exp(-M N_l)
                    \qquad(M>0).
 \tag{ExcursionBreve}
$$
También puede desplazarse la banda y puede pedirse simplemente una punta en ella. Se cubre la banda de toque con $O_{C_0}(1+R/R_t)$ celdas propias y se aplica (Multiescala) a duración $t$, subdividiendo a $b_l$. El término de oscilación es $k D(B/b_l)^2$, que domina la pérdida $C_0(1+D) B/b_l$ y el término $C N_l$. El factor polinómico de la unión se absorbe en la exponencial. La notación $o_\sigma(1)$ significa que la razón se hace arbitrariamente pequeña al reducir $\sigma$ uniformemente para $S$ suficientemente grande según $\sigma$.

### 2. Separación de niveles

Sean $K_0,K_1$ las bandas de radios $r_0$ y $10r_0$ respecto de un centro, $r_0$ fijo pequeño, y $p_l,q_l$ las probabilidades de algún camino con $U\ge l$ confinado en $K_0$, o con puntas en $K_1$, respectivamente. Se obtiene para una lista finita de $l>0$ fijos
$$
               e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},
                        \qquad q_l\le C_1 p_l
 \tag{CostosLibres}
$$
con constantes independientes de $r_0$ y la lista. Para el minorante se usan las filas más cercanas al centro en las dos puntas, (DerechaLibre) y (ExcursionBreve) para exigir el confinamiento. Para el mayorante se cubre $K_1$ por celdas de salida y se usa la cota con extremo libre de [derecha §3](#capitulo-91) absorbiendo el polinomio. Para la comparación se excluye la oscilación de radio $r_0/4$ en (ExcursionBreve) y se cubren las posiciones iniciales de $K_1$ por un número absoluto de intervalos de longitud $\le r_0/2$. Desde cada uno el camino queda en una traslación entera fija de $K_0$. El error es absorbible en $p_l$.

Fijemos $\lambda_0>0$ y $\gamma=1.2$. Hay $C_2,C_3$ fijos independientes de $\lambda_0,r_0$, y un umbral $J\in[\lambda_0,C_2\lambda_0]$ en una lista fija tal que
$$
           q_J^2+q_{C_3\lambda_0}
                  \le C e^{-d' N_{\lambda_0}}p_{\gamma J}.
 \tag{NivelesBreves}
$$
Basta la lista geométrica de razón $\gamma$. Si $q_J^2> e^{-d' N_{\lambda_0}}p_{\gamma J}$ en cada par, con $x_l=-\log p_l$ resulta
$$
                  x_{\gamma J}>2 x_J-d' N_{\lambda_0}-2\log C_1 .
$$
Tomamos $d'<d/4$ para el $d$ de (CostosLibres). Iterar obligaría $x_{\gamma^m\lambda_0}\ge 2^{m-1} d N_{\lambda_0}$ para $\sigma$ suficientemente chica. Esto contradice el mayorante $C' \gamma^{m(2-\omega)} N_{\lambda_0}$ a un $m$ fijo grande, pues $\gamma^2<2$. Después se aumenta $C_3$ por la cota inferior de (TasaBreve). Todas las listas se fijan antes de tomar $\sigma$ chica. La elección efectiva de $J$ puede depender de la losa determinista y de la pendiente.


### 3. Sustituir una franja y conservar las comparaciones con el exterior

Con $C\ge1$ fijado como en [relleno §1](manuscrito_equilibrio.md#capitulo-12), tomamos $\lambda_0=100(C+1)$. En el ambiente de la losa imponemos el éxito de $K_0$ a umbral $\gamma J$. Se excluyen dos caminos de puntas en $K_1$ y cobros disjuntos a nivel $J$, todo premio de puntas en $K_1$ mayor que $C_3\lambda_0$, y todo camino que visite $K_0$ con alguna punta fuera de $K_1$ y
$$
                 U\ge-10C[(1+|x|)^{3/4}+(1+|y|)^{3/4}],
$$
midiendo las dos posiciones desde el centro. El fallo conjunto de las exclusiones cuesta $\le C'e^{-d'N_{\lambda_0}}p_{\gamma J}$ por (Disjuntos), (NivelesBreves) y (ExcursionBreve), porque los testigos de la última exclusión tienen $D\ge9r_0$ y $|x|,|y|\le D+r_0$. Por Markov en el exterior de $K_0$, para todo $a>0$ elegido de antemano y salvo probabilidad $\le \sigma^a/2$ allí, el fallo condicional cuesta $\le p_{\gamma J}/4$. El éxito del núcleo usa sólo sus propios relojes.

Incluimos también el requisito de una conexión para cada sitio de salida de $K_1$ desde algún sitio de entrada de $K_1$ a premio $\ge-M$ con $M$ fijo grande. Se usa el desplazamiento característico redondeado hacia el interior y (PuentesLibres) en $O(1+R/R_t)$ celdas, de modo que el costo de fallo es menor que cualquier potencia de $\sigma$ a $S$ grande por (Reloj), un orden de momento grande y la unión de accesos. Salvo otro fallo exterior $\le\sigma^a/2$, el costo condicional de ese fallo es $\le1/4$. Es un requisito creciente, de modo que por Harris con el éxito de $K_0$ y el descuento anterior el éxito de todas las condiciones tiene probabilidad condicional al menos $p_{\gamma J}/2$, con una cota inferior positiva uniforme en $S$ a $\sigma$ fijo por (CostosLibres) y (TasaBreve).

Esto da los cuatro requisitos de [relleno](manuscrito_equilibrio.md#capitulo-12) y la conexión adicional. Su §2 es determinista en unidades $R,B$. Si las alturas centradas a los dos cortes con la misma ancla difieren de una constante en a lo sumo $C(1+|x|)^{3/4}$, y las continuaciones desde cada punto de salida en $K_0$ son casi óptimas con costo $C$ para dos destinos, todo ganador después del relleno visita $K_0$ con puntas en $K_1$ y premio $\ge J$, incluso variando la entrada a lo sumo una unidad de altura en supremo. Así cada pareja cobra una marca común. Para controlar la alteración de todo el perfil de salida desde la entrada original se pide también en el original la exclusión de excursiones y el techo $M$ en $K_1$, aumentando $M\ge C_3\lambda_0$. En el original estos dos fallos también cuestan menos que cualquier potencia de $\sigma$. Las cotas deterministas de aquel §2 dan entonces cambio supremo $\le M+14C$ en unidades de altura, control que se propaga por contracción.


### 4. Premios prescritos

Se conservan (Premios) e (Inactivo) de [premios locales](manuscrito_equilibrio.md#capitulo-15) con $0<\xi<\theta/8$ fijo. En concreto, para una o dos posiciones en un compacto separadas por $10r_0$ y alturas fijadas entre $H_0,H_{\max}$, se obtienen caminos activos dentro de los radios $r_0$ con el premio pedido a tolerancia $\varepsilon$, el techo del mismo premio más $\varepsilon$ para todos los activos, un cobro común por parejas de activos del mismo centro a altura al menos la pedida menos uno, y el techo
$$
              U\le\varepsilon(1+|x|)^\xi-L D
$$
para los demás, con cualquiera de las puntas como referencia. Se puede fijar $H_0$ grande uniforme y todos los otros parámetros como en aquella nota. Para cada $\sigma$ suficientemente chica y $S$ suficientemente grande según $\sigma$, la condición local $E$ usa sólo los radios $r_0$, tiene probabilidad $\ge p>0$ uniforme en $S$ a $\sigma$ fijo y se tiene $\mathbb P(G^c\mid E)\le\pi$ para la exigencia complementaria y $\pi>0$ elegido de antemano. Detallamos los cambios en la construcción, usando las mismas letras locales que en sus §§2–5.

1. En cada componente de duración $\alpha S$ y banda de control de radio $b$ se usan §§1–2 de esta nota con fracción $\alpha$, radio de núcleo $b/10$ y $\lambda_0=20$ o $\varepsilon/(100C_3)$. Por (NivelesBreves) se retiene el evento del núcleo a nivel $1.2J$, se excluyen dos certificados disjuntos a $J$ de caminos enteramente contenidos en la banda de control y se prescribe el máximo de un camino en la banda que visite el núcleo en un intervalo de longitud $\lambda$ entre $1.2J$ y $C_3\lambda_0+\lambda$. La fracción de la probabilidad del núcleo que se conserva es positiva uniformemente en $\alpha,b,S$, a $\lambda,\lambda_0$ fijos, por partición finita. Esto da un componente grande con ganancia sobre $J$ de al menos cuatro y componentes pequeños con premios representativos entre $1.2\lambda_0$ y $\varepsilon/100$. Para los omitidos se pide el puente de aquel §2 con probabilidad $\ge1/2$ por (PuentesLibres) y confinamiento.


2. Se escogen primero $H_0>20C_3+2$, el número $m$ de componentes y la tolerancia $\lambda$ como en su §3, después $\sigma$ pequeña, $b$ pequeño y por último $\alpha<\sigma/(2m)$ pequeña. Los $m-1$ conectores tienen duración comparable a $\sigma S/(m-1)$. Tomamos $b\le d(\sigma/(2m))^{2\Theta}$ para que todas las parejas de la banda de control estén en una ventana de radio propio acotado. La unidad de altura del conector vale a lo sumo $C\sigma^\theta B$ y su radio es a lo sumo $C\sigma^{2\theta}R$. Por (PuentesLibres) y confinamiento, con probabilidad $\ge1/2$ se unen todas las parejas dentro del radio $r_0$ con pérdida $\le\lambda$. Esto permite el mismo apilamiento del primer componente y un prefijo de los pequeños, hasta alcanzar la altura pedida. La lista de representantes se puede elegir antes de pedir esa altura.

3. Para el fondo se usa (Tramos). En un trozo de duración $a S$ con $a$ pequeño fijo, en unidades $R,B$ la cota es
$$
           C V a^{\,\theta(1-2\xi)}(1+|x|)^\xi-k a^{-\theta}D
 \tag{TrozoBreve}
$$
con $V$ de normas uniformes. En efecto a la escala del trozo se toma la duración completa y se usa $(B_{a S}/B)(R/R_{a S})^\xi=(B_{a S}/B)^{1-2\xi}$. Al completar con relojes frescos los núcleos designados y conservar los demás relojes, la densidad condicional dada $E$ del fondo completado está acotada por una constante fija, independiente de $\alpha,b,\sigma,S$. Como en [premios locales §4](manuscrito_equilibrio.md#capitulo-15) se olvida la condición más fuerte salvo el suceso del núcleo, perdiendo a lo sumo la inversa de la fracción retenida, y para cada conector o componente omitido se pierde a lo sumo un factor dos. Reduciendo $\sigma$ y luego $\alpha$ se tiene (Fondo) con error $e$ arbitrariamente pequeño y penalización $L'$ arbitrariamente grande, para todos los caminos que no visitan núcleos designados, con el costo condicional deseado.


4. Para un camino que visite un núcleo designado y tenga $D\ge b/2$, el fallo de (Fondo) cuesta en la ley ordinaria del componente $o_\alpha(1)e^{-M N_l}$ a todo $M$ fijo por (ExcursionBreve), con cualquier $l>0$ fijo y $N_l$ calculado en ese componente. Éste absorbe el inverso de la probabilidad de los sucesos locales de ambos centros, por (CostosLibres) y porque los umbrales quedan en listas finitas fijas. Así se puede incluir también ese control en $G$.

Con estas cuatro verificaciones valen los cálculos deterministas de [premios locales §5](manuscrito_equilibrio.md#capitulo-15). En particular se pueden imponer $mb\le r_0/10$ y $L'\ge 10 L+100(2H_{\max}+2\varepsilon+3)/r_0$. La clasificación de cobros localizados sólo usa la visita y la oscilación. Cada activo que supera el umbral de la altura pedida menos uno ha usado el primer componente a nivel al menos $J$, lo que fuerza la intersección incluso cuando se comparan dos ambientes que comparten los relojes locales. Para el uso condicional al exterior sigue valiendo el costo $\sqrt\pi$ por Markov.


### 5. Una losa con encuentro común

Para todo radio $D_0$ de puntas y $J_0>0$ fijos hay probabilidad $\ge p_*>0$ uniforme a duración $S$ suficientemente grande de que todas esas parejas tengan premio centrado $\ge J_0 B$ y de que cualesquiera dos de sus caminos a tolerancia $B$ de sus respectivos máximos compartan una marca en el tercio medio. Se conserva por ello (PuntoComun) de [coalescencia §5](manuscrito_equilibrio.md#capitulo-8), incluso la existencia de un punto común a todos los óptimos exactos.

Tomamos en el centro temporal una losa breve de duración $\sigma S$, $\sigma<1/3$, con un núcleo en cero de radio fijo $r_0<1/10$. En las dos losas exteriores, de duraciones comparables a $S$, exigimos que entre las puntas exteriores de radio $D_0$ y todas las del radio $10r_0$ interior haya acceso y premio en $[-C,C]$ en unidades de $B$. También que hacia o desde las ventanas exteriores los premios con la otra punta libre en $x$ sean $\le C-k|x|$, para cierto $k>0$. Esto tiene probabilidad $\ge3/4$ para $C$ grande fijado antes de $\sigma$, por (PuentesLibres), (ExcesoTotal) y (Reloj).

Para la losa breve y los caminos que evitan el núcleo pedimos $U\le1+k |x|$ con $x$ la posición inicial. Este suceso sólo usa el exterior del núcleo y tiene probabilidad tendiente a uno al reducir $\sigma$ por (TrozoBreve). Se intersecta con el éxito exterior de §3, usando allí $C$ aumentado para absorber $J_0$ y $J\ge100(C+J_0+1)$. Se rellena el núcleo con los éxitos de §3. La independencia temporal y su probabilidad condicional positiva uniforme dan probabilidad positiva uniforme al conjunto. Entonces todas las parejas alcanzan $\gamma J-2C$ en unidades de $B$. Un camino que evita el núcleo da a lo sumo $2C+1$ y uno que lo visita con alguna punta fuera de $K_1$ da a lo sumo $2C$. Cualquier camino a distancia $\le1$ de su máximo tiene en la losa breve las puntas en $K_1$ y premio $\ge\gamma J-4C-1\ge J$. Dos tales caminos deben cobrar una marca común, como se quería. Para la afirmación simultánea se toma un encuentro del óptimo mínimo de las puntas mínimas y el máximo de las máximas. Todo otro óptimo entre puntas intermedias queda entre ambos en cada tiempo por el mínimo y el máximo de caminos. Todos pasan por el sitio de esa marca justo después de ella.

<a id="capitulo-96"></a>

## 96 · Coronas a escala variable y comparación desde tiempos remotos

[Nota original](forma/coronas.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Usamos las unidades de [escalas](#capitulo-85) y la coordenada física $x=i-z-c(t-u_0)$ respecto de un centro determinista $(z,u_0)$. La altura centrada es $h(t,x)=h_i(t)+r i-v(r)t$, con el mismo anclaje al comparar tiempos. Para una trayectoria $Z$ es su premio centrado. La ley es la ordinaria estacionaria con relojes bilaterales.

### 1. Oscilación espacial con certificados de pasado acotado

He aquí una variante de [celdas §3](manuscrito_equilibrio.md#capitulo-7) que evita exigir que el cociente de las escalas de dos pendientes cercanas sea acotado a todo tiempo. A un corte fijo y en un intervalo determinista $I$ de longitud $L$ suficientemente grande, la excepción a
$$
                \operatorname{osc}_I h\le b\sqrt L
$$
para $b\ge b_0$ se cubre casi seguramente por sucesos $E_k$, $k\ge0$, que usan sólo los últimos
$$
                  2^{k+1} b^2 t_r(\sqrt L)
$$
de relojes y variables auxiliares propias del ensayo, independientes de todos los relojes y de la historia de equilibrio. Además
$$
                 \mathbb P(E_k)\le C_q(b2^k)^{-q}
                    \qquad(q>0).
 \tag{PasadoCorto}
$$
Para ensayos distintos se eligen las familias auxiliares independientes. Todas las conclusiones sobre los perfiles originales se devuelven a la ley original por proyección de probabilidades.

**Prueba.** A edad $s_k=2^k b^2 t_r(\sqrt L)$ inicializamos dos equilibrios independientes con pendientes $r\pm h_k$,
$$
           h_k=L^{-1/2}(2^k b)^{-\theta/2}.
$$
Todos usan los relojes verdaderos hasta el corte. Escribamos $B'=B_{s_k}(r)$, $R'=(B')^2$, $a=h_k B'$, $A=w_{h_k}(r)/w_{1/B'}(r)$. Por (Reloj) y (RadiosRelativos)
$$
             a\ge d(b2^k)^{\theta/2},\qquad A\ge d a^\alpha .
$$
Las velocidades del signo fijo a los niveles $k,k+1$ difieren en módulo en al menos $d w_{h_k}(r)$ por comparación de masas en subintervalos de proporción fija, pues $h_{k+1}/h_k=2^{-\theta/2}<1$. Lo mismo si se compara el nivel $k$ con la pendiente central. Las tres escalas de radio a tiempo $s_k$ para estas pendientes son $\le C a^{-\alpha} A R'$ por (RadioInclinado) de [puentes §1](#capitulo-86) y la comparación entre $h_k$ y $h_{k+1}$. Aquí la demostración de (RadioInclinado) se aplica sin la restricción $a\le (B')^\delta$ porque sólo requiere $h_k$ suficientemente pequeño en una ampliación compacta.

Para comparar dos de estas evoluciones hasta el corte, se miran sus dos perfiles de entrada en el mismo corte a edad $s_k$. Ambas tienen allí la ley marginal estacionaria correspondiente, independiente de los relojes posteriores. Usando los dos destinos extremos de $I$, (EscalaPropia) y el orden de los orígenes por destino, salvo probabilidad $\le C_q(b2^k)^{-q}$ todos los orígenes de la pendiente mayor están a la izquierda de todos los de la menor. En efecto la distancia prevista es al menos $d A R'$, domina $L$ y en las unidades propias supera $d a^\alpha$. Puede usarse el desempate mínimo común. Por cruce, todo incremento entre dos sitios ordenados de $I$ para la pendiente mayor es menor o igual al de la menor, con el mismo centrado $r$. Esto compara alturas finales sin comparar alturas de entrada. Al cruzar la trayectoria izquierda dirigida al destino derecho con la derecha dirigida al destino izquierdo se conservan los dos valores iniciales y se intercambian los destinos.

En $E_k$ incluimos el fallo del orden de orígenes de los auxiliares $k,k+1$ para alguno de los dos signos. Se usa la entrada al nivel $k$ del auxiliar más antiguo calculada a partir de su propia inicialización. Para $k=0$ incluimos también la oscilación mayor que $b\sqrt L$ de alguno de los dos auxiliares al corte. La última excepción cumple la misma cota por (DifusivoLibre), con costo de cambiar de centrado $h_0 L\le\sqrt L$ donde aquí $h_0$ es el primer desplazamiento de pendiente. Para la comparación de los auxiliares de nivel $k$ con el **verdadero** equilibrio no incorporamos ningún fallo a $E_k$. Por sumabilidad, casi seguramente para todo $k$ suficientemente grande la comparación los ordena. Si no ocurrió ningún $E_k$, el anidamiento de los intervalos de incrementos entre los dos signos da entonces la cota buscada a nivel cero. Esto prueba (PasadoCorto).


### 2. Un presupuesto de fallos en la escala del centro

Como en [coronas §2](manuscrito_equilibrio.md#capitulo-11), sean $0<a_1<a_2$, $A_0,M,\epsilon>0$ fijos y $N=\log_2 n$. Para cada uno de hasta $n^{A_0}$ centros deterministas y $a_1N\le j\le a_2 N$ entero, usamos $S=2^j$, $B=B_S$, $R=R_S$. Con probabilidad $1-O(n^{-M})$, en cada centro salvo a lo sumo $\epsilon N$ índices valen las siguientes afirmaciones con constante fija $C$ en toda la caja $|t-u_0|\le4S$.

* Para todo camino en un subintervalo de duración $s$, extremo inicial $x$ y oscilación transversal $D$ dividida por $R$, con $\delta=(1+s)/S$,
$$
         Z/B\le C\delta^{\theta/2}(1+|x|/R)^\xi
                         -k\delta^{-\theta}D,\qquad 0<\xi<\theta/8 .
 \tag{FondoCaja}
$$
Vale con el extremo final en lugar del inicial. También vale con $-Z$ en lugar de $Z$ para **algún** camino desde cada extremo inicial prescrito, o hacia cada extremo final prescrito, con su respectiva punta en la cota.
* Para una constante aditiva $b_*$ común a la caja,
$$
                 |h(t,x)-b_*|\le C B(1+|x|/R)^{3/4}.
 \tag{EntornoLibre}
$$

**Prueba para los caminos.** A distancias temporales entre $2^k$ y $2^{k+1}$ del centro a ambos lados se usan (Tramos) y (TramosInf) de [premio superior](#capitulo-87) con $T=2^k$. Incluimos en $k=0$ la losa interior de longitud dos. Tomamos el máximo $W_k$ de las constantes, independiente entre índices y con todos los momentos uniformes. Exigimos
$$
                 W_k\le L_0\,2^{(j+2-k)\theta/16}
                          \qquad(0\le k\le j+1).
$$
Por la cuenta de (Interior) de [coronas §2](manuscrito_equilibrio.md#capitulo-11), la cantidad de fallos en $j$ es a lo sumo la suma de variables independientes
$$
       (3+(16/\theta)\log_2^+(W_k/L_0))\mathbf1_{\{W_k>L_0\}} .
$$
Sus momentos exponenciales a parámetro arbitrario fijo tienden uniformemente a uno al aumentar $L_0$. Chernoff da un costo $\le n^{-M-A_0-2}$ para más de $\epsilon N/3$ fallos por centro, eligiendo primero el parámetro y después $L_0$.

Para componer caminos o cortar el dado, escribamos $D_*$ para la suma de las oscilaciones de los trozos en unidades de $R$, de modo que $D_*\ge D$. Con $\sigma_k=2^k/S$ el término positivo lleva un factor, salvo constantes,
$$
       \sigma_k^{-\theta/16}
         (B_{2^k}/B)^{1-2\xi}
         \min(1,\delta/\sigma_k)^{3\theta/4}.
$$
La suma es $\le C\delta^{\theta/2}$ por (Reloj), ya que $\theta(1-2\xi-1/16)>3\theta/4$. La penalización lleva el factor $(B/B_{2^k})((1+s_k')/2^k)^{-\theta}\ge d\delta^{-\theta}$ con $s_k'$ la duración del trozo. En el término positivo se absorbe $D_*^\xi$ de $(1+|x|/R+D_*)^\xi$ en la mitad de la penalización, con un costo $\le C_{L_0}\delta^{\theta/2}$. Esto da (FondoCaja).

**Prueba para las alturas.** Tomamos $b_*$ en el corte inicial en la fila más próxima al eje. Para controlar (EntornoLibre) en ese corte se usan intervalos de longitud comparable a $2^m R$, $m\ge0$, con $b=d L_0 2^{m/4}$ en (PasadoCorto), eligiendo $d$ fijo según el recubrimiento. Así cada fallo se cubre por sucesos de probabilidad
$$
             \le C_q(2^k L_0 2^{m/4})^{-q}
$$
con relojes en las últimas $C 2^k L_0^2 2^{m(1/2+1/(2\theta))} S$ unidades antes de $u_0-4S$, por (Reloj). Se asigna el intervalo entero $[j,j+l]$ con
$$
     l=\left\lceil C'+k+2\log_2 L_0+(1/2+1/(2\theta))m\right\rceil .
$$
Si son disjuntos, los relojes lo son aumentando $C'$, y los auxiliares también son independientes. Agrupadas por $j,l$ las probabilidades son $\le C_q'2^{-q(l+1)}$ para todo $q$ aumentando el orden inicial, con $l\ge\log_2 L_0$.

A más de $\epsilon N/3$ índices fallidos corresponde una subfamilia disjunta de longitud total al menos $\epsilon N/9$, eligiendo primero los intervalos más largos. Para cada subfamilia se multiplican las probabilidades. Al unir, se paga $n^{-a\epsilon/9}$ y se multiplica cada costo por $2^{a(l+1)}$. La suma restante es a lo sumo
$$
 \left(1+\sum_{l\ge\log_2 L_0}C_q'2^{-(q-a)(l+1)}\right)^{1+a_2N}.
$$
Se toman $a$ grande, $q>a+1$, después $L_0$ grande. Ésta es la misma selección por longitud que en [coronas §2](manuscrito_equilibrio.md#capitulo-11), también útil para tubos en la línea del eje. Sólo se usa aquí disjunción temporal de los ensayos con longitud certificada. La propagación desde el corte inicial por maximización y (FondoCaja) da (EntornoLibre), ya que la penalización lineal absorbe el crecimiento de potencia $3/4$ y el enlace desde la punta final tiene pérdida y desplazamiento $\le C(1+|x|/R)^\xi$ en las respectivas unidades. La unión sobre centros da el resultado.


### 3. Ensayos laterales y trayectorias con déficit acotado

Se conserva [coronas §3](manuscrito_equilibrio.md#capitulo-11) para grupos de pruebas condicionales dentro de intervalos de distancias $[d S,D S]$ a un lado del tiempo central. Basta dividir los índices en clases módulo un entero $k_0$ tal que $2^{k_0}>D/d$, usando la torre y el costo $p^m$ para $m$ fallos dados de una clase. Cada grupo usa una sola orientación, con $d,D$ fijos mientras se reduce $p$. Las pruebas de módulo y acceso son ahora [regularidad](#capitulo-93), las de separación y continuidad al perturbar el destino son [estabilidad](#capitulo-94). El truncamiento de la entrada de equilibrio se reancla en el corte mismo. En la orientación inversa los precios de futuro se truncan allí, sin usar el pasado en el ensayo.

Un camino en la caja de déficit $\le A B$ respecto de las alturas de equilibrio, con una punta en un compacto transversal en unidades de $R$, permanece en otro tal compacto y cumple en coordenadas físicas
$$
             |x(t')-x(s')|\le C_A R((1+|t'-s'|)/S)^\theta.
 \tag{CaminoLibre}
$$
En efecto (FondoCaja) y (EntornoLibre) dan $D\le C_A+C'(1+D)^{3/4}$, y luego $Z\ge-C'_A B$ en cada subtramo por aditividad y no negatividad del déficit. Se reaplica (FondoCaja) allí. El módulo espacial de la altura en una ventana compacta y en una losa a un solo lado del centro se obtiene desde un corte anterior también de ese lado por la misma localización y el módulo de los premios.

Las conclusiones subsisten con $S=\lambda 2^j$ para $\lambda$ en un compacto de $(0,\infty)$ fijo para cada familia. Basta desplazar $j$ en una cantidad acotada y usar (Reloj) para las cajas, y el mismo argumento de clases para las pruebas adicionales.

<a id="capitulo-97"></a>

## 97 · Pérdida por cambio de destino en las escalas propias

[Nota original](forma/cambio.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para los dos destinos $0,n$ en tiempo cero, en equilibrio ordinario, sean $X,Y$ los dos óptimos inferiores y $(i,u)$ su separación. Tomamos las definiciones de [cambio de destino §1](manuscrito_equilibrio.md#capitulo-13), en particular $D(t)$ es la pérdida para el destino cero al obligar a pasar por $Y_t$ con la altura de equilibrio a tiempo $t$. Es no decreciente para $u\le t\le0$, con $D(0)=\infty$. Si $D(t')>D(t)$, $t'>t$, todo óptimo desde $Y_t$ hacia cero evita $Y$ a partir de $t'$ por posibilidad de intercambio. El inferior queda a su izquierda.

Escribimos $S_j=2^j$, $B_j=B_{S_j}(r)$, $R_j=B_j^2$, $T_n=t_r(\sqrt n)$, $N=\log_2 n$. Para $0<a<b<1/(2\Theta)$ y $\eta>0$ hay $\delta,\kappa>0$ fijos tales que salvo probabilidad $O(n^{-\kappa})$,
$$
       u+2^{bN}<0,\qquad
       \#\{j\in[aN,bN]\cap\mathbb Z:D(u+S_j)<\delta B_j\}
                         \le\eta N .
 \tag{CambioLibre}
$$

### 1. Preparación

Por [ramas §3](#capitulo-92) en la ley ordinaria podemos exigir, salvo una probabilidad inversa de potencia,
$$
     n^{-\epsilon/2}T_n\le |u|\le n^\epsilon T_n,\qquad
                  |i-cu|\le n^{1+\epsilon}.
$$
Se llega hasta el índice $J_*=\lfloor\log_2 T_n-\epsilon N\rfloor$ con $\epsilon>0$ fijado en §3 antes de las constantes de regularidad, menor que $(1/(2\Theta)-b)/2$. Así $J_*>bN$ y el rango tiene longitud $O(N)$ por (Reloj).

Aplicamos [coronas §§2–3](#capitulo-96) al centro $(i,\lfloor u\rfloor)$ previo ensayo en todos los centros enteros del volumen polinómico resultante. Se permiten $\epsilon N$ excepciones y probabilidad de fallo global $O(n^{-2})$. Se conservan los requisitos de [cambio de destino §2](manuscrito_equilibrio.md#capitulo-13) con los siguientes controles.

1. Cuando $D(u+S_j)\le B_j$, las ramas desde la separación y las continuaciones inferiores hacia cero desde la rama derecha hasta fracción $.7$ tienen déficit en cualquier subtramo hasta $.9$ a lo sumo $B_j$. Por (CaminoLibre) y (EntornoLibre) se obtienen el compacto para los extremos en unidades $R_j$, el módulo con exponente $\theta$ y el piso $-C B_j$ de premio. El precio desde cualquier punto a distancia $\le R_j$ de la rama derecha a fracciones en $[.4,.65]$ cuesta a lo sumo $C B_j$ respecto del óptimo, hacia cualquiera de los destinos. Se conserva la continuación desde $.9$ y se aplica [regularidad](#capitulo-93) a todos los puentes de la ventana. Esto sirve también con un segundo destino cuyo ganador original coincida con $Y$ hasta $.9$. El mismo control del déficit permite truncar la entrada en $.2$ y los precios futuros en $.9$ en compactos fijos. Se toma $C$ grande para los requisitos de [relleno §3](#capitulo-95).

2. Se toma como rival $W$ la continuación inferior hacia cero desde la salida de un ensayo anterior sobre $Y$ si ya se produjo un aumento estricto de $D$ antes de $.2$, y $X$ en ausencia de tal ensayo. En el primer caso tiene déficit en el tramo acotado por el presupuesto anterior $\le B_j$, y los rivales de ensayos más antiguos quedan a su izquierda por orden. Con [estabilidad §2](#capitulo-94) en $[.47,.54]$ se logra separación $d R_j$ de $Y$ en algún instante para todos los rivales admisibles. Así una franja de la malla global de paso temporal $\omega S_j$ y espacial $r_0 R_j/20$, radio $r_0 R_j$ y duración $\zeta S_j$, contiene a $Y$ en el tercio central y evita a $W$ y los caminos a su izquierda. Se elige $\omega$ por $d$ y (CaminoLibre), después $20r_0<\min(1,d/4)$ suficientemente chico para las pruebas de [estabilidad §3](#capitulo-94), después $\zeta<\omega$ pequeña. Los prefijos elegidos por el desempate inferior desde la historia de equilibrio hacia la vecindad de radio $20r_0 R_j$ a la entrada de la franja coinciden con $Y$ hasta $.3$. Desde la vecindad a la salida, los sufijos elegidos por el mismo desempate hacia cada uno de $0,n$ coinciden desde $.8$ con los respectivos elegidos desde la posición de $Y$. Se usa una prueba condicional dada la entrada en $.2$ y por separado pruebas inversas dados los precios en $.9$. Para un centro determinista cuya lista de precios viables esté vacía se declara vacua la prueba condicional correspondiente. En su uso hay acceso por la continuación descrita en el primer punto. La cantidad de pruebas por centro e índice es acotada independientemente de $\zeta$. En toda la lista se exigen las condiciones originales y exteriores de [relleno §3](#capitulo-95) con probabilidad arbitrariamente alta al disminuir $\zeta$. Son ensayos de relojes a un lado del tiempo central, con fracciones en $[.2,.9]$.

3. Para $w\ge w_0$ y $2^{-w}B_j\ge1$ se usan en **cada** franja de esa malla pertinente al centro los pasos de (ElegirPasos) con $b'=2^{-w}$,
$$
            m_w=\lfloor c_* 2^{w/\Theta}\rfloor,\qquad
                 s_w=\zeta S_j/m_w .
$$
Así $B_{s_w}>2^{-w}B_j$ y $m_w B_{s_w}\ge C B_j$ para $w_0$ grande. Exigimos (ModeradoLibre) para todos los caminos con el piso $-C B_j$ en el tercio central. El fallo se suma en $w$ por la cota $C'(1+m_w^{2\Theta})e^{-d' m_w}$ y se hace arbitrariamente chico al aumentar $w_0$.

La regularidad se refiere a las pruebas en los relojes y perfiles originales. Los auxiliares de (PasadoCorto) sólo se usan para acotar el costo de los fallos. Las condiciones de los caminos se aplican como implicaciones, sin condicionar en la separación ni en las pérdidas.


### 2. Lista fija y recuperación

Usamos enteros $w_j\ge w_0$, $l_j\ge1$ y franjas prefijadas para índices crecientes $j$ con
$$
           j'-j\ge H,\qquad j+l_j\le j'-4
$$
en cada pareja consecutiva, y las exigencias de (Ensayo) del [argumento original §§3–4](manuscrito_equilibrio.md#capitulo-13),
$$
        1+D_j\le2^{-w_j}B_j,\qquad
        D(\min(0,u+2^{j+l_j}))>D_j,\qquad D_j=D(u+S_j).
$$
En cada franja exigimos las propiedades elegidas arriba con el rival del ensayo inmediatamente anterior. Para el evento conjunto $E$ con la regularidad requerida, la zona y estas condiciones, sea $\widehat E$ el suceso de probabilidad condicional positiva dados los relojes exteriores a todas las franjas. Las dos cuentas de aquella prueba dan ahora, con $\gamma=(1/2-\Theta)/\Theta>0$,
$$
 \mathbb P(E)\le\mathbb P(\widehat E)\prod_j C_* 2^{-\gamma w_j},
 \qquad
 \sum_{\rm franjas}\mathbb P(\widehat E)
                    \le\prod_j C_2 p^{-1}2^{l_j}.
 \tag{ListaLibre}
$$

Para la primera, prohibimos hacia cero las franjas posteriores a la ensayada. El máximo evitando además la presente queda fijado por el exterior de ésta y es el valor óptimo original en $E$, por $X$. El máximo restringido a cruzarla por dentro no lo supera, y $Y$ hasta la salida seguido de su continuación inferior a cero lo alcanza a menos de $B_{s_w}$. En efecto el aumento previo al ensayo siguiente garantiza que esa continuación evita todas las franjas posteriores. El testigo tiene los pasos moderados de §1. El costo por (VariacionLibre) es $\le C m_w^{-(1/2-\Theta)}$. Para integrar en orden de mayor a menor ensayo conservamos sólo estas pruebas de máximos y testigos, que no usan relojes de las franjas posteriores, y $\widehat E$. Se conserva la existencia de un testigo de pasos moderados que evite las franjas posteriores. Se descartan la elección original del testigo y el resto de la regularidad antes de integrar.

Para la segunda, las condiciones exteriores permiten nuevos rellenos independientes, con probabilidad conjunta al menos $p^{\#\{j\}}$ para $p>0$ fijo. Por (Reloj), el presupuesto para las modificaciones anteriores a $j$ es a lo sumo
$$
            (M+14C) B_j\sum_{l\ge1} C'2^{-\theta H l}\le B_j
$$
al aumentar $H\ge6$. Ésta es la única suma de escalas en la recuperación. Recorriendo los índices en orden inverso, hacia cero se prohíben las franjas ya halladas y el segundo destino es $n$ o la fila a $2r_0R_{j'}$ a la derecha del centro de la siguiente al comienzo de ésta, redondeada hacia arriba. El segundo ganador original coincide con $Y$ al menos hasta $.9$ por estabilidad del prefijo en la siguiente. Los sufijos originales hacia cero desde la zona de salida evitan las prohibiciones por la estabilidad desde $.8$. Los precios futuros de ambos problemas son por tanto los usados en el argumento de recuperación y los nuevos ganadores cobran una marca común. Desde $\tau=\min(0,u+2^{j+l_j})$ hasta el segundo destino están estrictamente separados. El primero queda a la izquierda de $Y$ por el aumento y la estabilidad del sufijo. El segundo queda débilmente a su derecha por estabilidad hacia $n$ y orden al truncar hasta el destino auxiliar, que está a la derecha de $Y$ allí.

Por el último encuentro, la lista de posibles comienzos de franja tiene tamaño $\le2+\omega^{-1}2^{l_j}$ y cada comienzo da $O(1)$ centros desde la posición del primer ganador. La enumeración en el nuevo ambiente depende sólo de los índices y niveles fijados. Dos sorteos condicionalmente independientes dado el exterior, como en (Recuperar), dan la segunda desigualdad de (ListaLibre). No hay factor de volumen por elegir la separación ni por las franjas.


### 3. Pérdida de frecuencia

Tomamos ahora $w_*$ grande y $\delta=2^{-w_*-2}$. Si se viola (CambioLibre) en el éxito global, hay más de $(\eta-\epsilon)N$ índices regulares hasta $J_*$ con $1+D_j\le 2^{-w_*}B_j$. En cada grupo consecutivo de $D_j$ constante, contando también los irregulares para definir los grupos, se toma el último regular con esa cota, si existe, con
$$
                  w_j=\lfloor \log_2(B_j/(1+D_j))\rfloor .
$$
Si hubo $m$ de ellos en el grupo, $w_j\ge w_*+\theta(m-1)-C$ por (Reloj). Para $w_*$ grande queda peso total $\ge\theta(\eta-\epsilon)N$. Se usa como retraso $l_j$ el número de pasos hasta el primer aumento estricto, contando para el grupo final el extremo $\lceil\log_2 T_n+\epsilon N\rceil+1$, que garantiza $\tau=0$. Por monotonía de $B_j$ sólo hay irregulares después del elegido en su grupo hasta $J_*$. Así $\sum(l_j-1)\le3\epsilon N+3$.

Eliminamos primero los grupos con $l_j>\gamma w_j/4$. Si $w_*\ge8/\gamma$ se pierde peso $\le (8/\gamma)(3\epsilon N+3)$. Eligiendo $\epsilon$ desde el comienzo suficientemente chico según $\eta,\gamma,\theta$ queda peso $\ge\theta\eta N/2$. Tomamos la clase de mayor peso en la enumeración de los grupos conservados módulo $H$. Así se cumplen las dos condiciones de separación de índices y la suma seleccionada es $\ge\theta\eta N/(2H)$. Para esos ensayos se pueden escoger las franjas en orden creciente por §1.

Por (ListaLibre) el costo para índices y niveles dados, uniendo ya sobre las franjas, es a lo sumo $\prod_j C_3 2^{-3\gamma w_j/4}$. Se retira un factor $2^{-\gamma\theta\eta N/(8H)}$ y se une con costo restante
$$
                  \left(1+\sum_{w\ge w_*}C_4 w\,2^{-\gamma w/2}\right)^{C_5 N}.
$$
Se toma $w_*$ grande una vez fijados $H$ y todas las constantes. Resulta una potencia inversa de $n$ como se afirmaba.

<a id="capitulo-98"></a>

## 98 · Datos de dos cortes y relojes exteriores sin autosimilitud exacta

[Nota original](forma/datos.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para $N=\log_2 n$ tomamos
$$
     N/4\le j\le N/2,\qquad S=2^j/c,\qquad
     B=B_S(r),\quad R=B^2,\quad
         d_j=2^{\lfloor\log_2 R\rfloor},\quad w=d_j/R .
$$
Los tiempos se particionan en intervalos de longitud $S$ y la coordenada transversal $i-ct$ en intervalos de longitud $d_j$, cerrados a izquierda, con extremos múltiplos enteros. Las celdas $C$ tienen centro $(t_C,x_C)$ en estas coordenadas y usaremos
$$
               s=(t-t_C)/S,\qquad x=(i-ct-x_C)/R .
$$
El sitio físico $ct_C+x_C$ es entero para $n$ grande, así como el de coordenada cero en los cortes $s=\pm2$. Dos celdas a la misma escala y pendiente se identifican por una traslación de tiempo y de un número entero de filas, que conserva las subdivisiones en toda escala inferior. Se tiene $1/2<w\le1$. Dejamos que el ancho se repita entre escalas sucesivas.

### 1. Anidamiento de los recintos

Para $U_C=\{|s|\le2,\ |x|\le W\}$ con $W$ fijo suficientemente grande los dominios de relojes de los descendientes están contenidos en el de $C$. En efecto
$$
                        R_{2t}(r)/R_t(r)\ge1+d_0
 \tag{MargenRadio}
$$
para $t$ grande con $d_0>0$ uniforme. Para $h$ pequeño y $0<\epsilon<1$ los dos intervalos exteriores que se agregan a $w_h$ al pasar a $(1+\epsilon)h$ tienen masa a lo sumo $C\epsilon^\alpha w_h$ por (RadiosRelativos) en sus propios centros y comparación a radio $h$ con el centro $r$. Si $B_{2t}/B_t=1+\epsilon$ fuese arbitrariamente próximo a uno, $2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$ sería imposible. Esto demuestra (MargenRadio). El corrimiento del centro transversal es a lo sumo $R/2$, lo que se absorbe al fijar $W$. Para la coordenada temporal la inclusión es directa. Con $q=2^{-k}$ la cantidad de descendientes a $k$ pasos está acotada por
$$
                 2^k\,d_j/d_{j-k}\le C q^{-(1+2\Theta)} .
 \tag{CantidadHijas}
$$
Usamos (Reloj) y el redondeo por potencias de dos.

### 2. Frecuencia de las condiciones

Usamos los datos y los requisitos de [datos exteriores §§1–4](manuscrito_equilibrio.md#capitulo-16). La información $\mathcal O_C$ son los relojes fuera de $U_C$. Los datos $f,P,Q$ son la altura centrada de entrada a $s=-2$ y los dos premios futuros centrados desde $s=2$ hacia $0,n$, divididos por $B$ y anclados en la coordenada cero en sus respectivos cortes. Las condiciones de aquella nota, con (FondoCaja) y su enlace de [coronas](#capitulo-96) en vez de las potencias originales, valen con la frecuencia requerida para esta partición. Es decir, salvo una probabilidad $O(n^{-\kappa})$ en la ley ordinaria se cumplen para la celda de la separación con a lo sumo $\eta N$ excepciones, donde $\eta>0$ puede ser prefijado tan chico como se quiera. Para las celdas del punto marcado de $\nu_n$ el costo es $\le C_p(\log n)^{-p}$ para todo $p>0$. Las constantes son locales uniformes.

**Los dos puertos.** En la ley ordinaria se pueden probar conjuntamente todas las celdas candidatas de la fila de separación y la época de separación desplazada entre cero y uno hacia el presente. Hay una cantidad acotada de posibilidades por índice para cada centro entero $(i,\lfloor u\rfloor)$ del volumen polinómico de (ZonaLibre). El corte superior de todas las candidatas queda al menos $2^j$ después de la separación y dista más de $2 S$ del presente. Para $X,Y$ de [cambio](#capitulo-97), (CambioLibre) y (Reloj) dan entonces una pérdida $\ge d_*B$ al continuar a cero desde la posición de $Y$ en el corte superior, con $d_*>0$ uniforme, salvo las excepciones permitidas. Al sumar la pérdida no negativa de ir a $n$ desde $X$ se obtiene
$$
              (P-Q)(X)-(P-Q)(Y)\ge d_* ,
$$
una vez comprobados los accesos.

Por (EntornoLibre) y (CaminoLibre) ambas posiciones en los cortes $2,3$ están en un compacto prefijado y las alturas en $-2,2,3$ satisfacen la cota de crecimiento con ancla común. Se usan cajas de índice $j+k_0$ con $k_0$ fijo por el mínimo de $c$. Entre $2$ y $3$ se puede pedir acceso y premios acotados en todo el compacto por (CuatroLibre), en un ensayo a distancia positiva en el futuro del centro entero. Conservando el futuro desde la posición de cada rama en $3$, todo sitio del compacto en $2$ tiene déficit acotado. Los premios $P,Q$ allí están acotados en módulo. Globalmente se obtiene
$$
               |f(x)|,\ P(x),\ Q(x)\le D(1+|x|)^{3/4}
$$
por comparación con los máximos, y éstos a su vez, con los precios normalizados, son $\le D$ aumentando $D$. En particular lo son los de los caminos que evitan $U_C$.

Todos los óptimos desde el compacto a los dos destinos están en un compacto mayor en $3$ por (CaminoLibre). Basta la lista común en ese corte para cada máximo. El módulo de los puentes por (CuatroLibre) da el de los precios en el compacto de salida. A precisión $d_*/8$ separa las posiciones de $X,Y$ en un radio fijo y después permite redondear a una malla fina. Se consiguen $D,d>0$ fijos y, para cada $\lambda>0$ suficientemente chico, un radio $\zeta>0$ y una malla finita en $[-D,D]$ con dos puntos $p<q'$ a distancia $\ge d$ en los que
$$
                (P-Q)(p)-(P-Q)(q')\ge d .
 \tag{PuertosLibres}
$$
Ambos precios son de módulo $\le D$ y oscilación $\le\lambda$ en los dos radios $\zeta$, con el convenio de sitio más próximo de aquella nota.

**Fondo condicional.** Para todo $p_0>0$ dado se puede pedir
$$
     \mathbb P\{\text{(FondoCaja) y enlace en }[-2,2]\mid\mathcal O_C\}
                       \ge 1-p_0
$$
con constante $L$ independiente de $W$. Las probabilidades se definen por integración de los relojes de Poisson de $U_C$ bajo la ley ordinaria. Para cada centro entero usamos (FondoCaja) por las coronas de [coronas §2](#capitulo-96) con $J=j+k_0$. Para la de índice $k\le J+1$ y $l=J+2-k$ se pide
$$
    \mathbb P\{W_k>L_0 2^{l\theta/16}\mid\mathcal O_C\}\le p_0 2^{-l}.
$$
El fallo tiene costo $\le C_m p_0^{-1} L_0^{-m}2^{-l(m\theta/16-1)}$ por Markov. Aunque cambie $\mathcal O_C$, cada probabilidad condicional sólo usa los relojes de la corona $k$ fuera de $U_C$. Por cada $k$ se toma el mayor $l$ de fallo sobre candidatos e índices, o cero. Estas variables son independientes en $k$, dominan en suma la cantidad de índices fallidos y tienen momentos exponenciales a parámetro arbitrario fijo que tienden uniformemente a uno por la suma en $l$, tomando $m$ suficientemente grande. Por Chernoff se obtiene la frecuencia pedida en la ley ordinaria, pues la traslación al centro de la celda cuesta un factor acotado en la constante del fondo.

**Pruebas de premios.** Consideramos tres opciones de fechas de una cantidad fija de losas breves con separación positiva fija entre opciones, como en [datos exteriores §4](manuscrito_equilibrio.md#capitulo-16). Para cada consulta de (Premios) de [relleno §4](#capitulo-95), el evento local $E$ queda en $U_C$ y se pide
$$
                    \mathbb P(G^c\mid E,\mathcal O_C)\le\sqrt\pi .
$$
Para una prueba determinista el costo ordinario del fallo es $\le\sqrt\pi$ y sólo usa los relojes exteriores en esa losa. Al menos dos opciones quedan a distancia temporal de una fracción positiva de $S$ del centro entero. Por [coronas §3](#capitulo-96) aplicado a cada lado, la condición se obtiene para todas las pruebas de al menos dos opciones con la frecuencia requerida, escogiendo $\pi$ suficientemente pequeño una vez fijados el número de ensayos y la separación de las opciones. Los eventos se transportan desde una celda canónica para cada índice y pendiente.

En las tres partes transferimos únicamente la condición exterior, por (PalabraLibre) con los parámetros de (ZonaLibre). En efecto la palabra entera se inserta dentro de las cajas de los índices probados para el punto marcado, y la separación resultante está en la fila y el margen de tiempo ya admitidos en el argumento ordinario. El anclaje de los perfiles en cortes deterministas se lee por el pasado como en [ramas §3](#capitulo-92). No se exige que las alturas interiores usadas en la demostración ordinaria sean medibles en $\mathcal O_C$.

<a id="capitulo-99"></a>

## 99 · Identificación de dos recintos en un intervalo central

[Nota original](forma/empalme.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Damos la extensión de [empalme](manuscrito_equilibrio.md#capitulo-17) para las celdas de [datos](#capitulo-98). Se toman dos exteriores en el mismo índice y a la misma pendiente, posiblemente a diferentes tamaños de los destinos. Enunciamos las conclusiones en unidades $S,R,B$ de la madre como en aquella prueba.

Hay una condición de exterior con la frecuencia de [datos §2](#capitulo-98), un $W$ fijo suficientemente grande y $p_*>0$ fijo tales que para dos exteriores admisibles se pueden acoplar los rellenos ordinarios con probabilidad de éxito al menos $p_*$. Se identifica por traslación un intervalo central de relojes, con margen temporal a ambos lados de la losa media $[s_0-a,s_0+a]$, $|s_0|<1/8$, $a<1/20$. En el éxito las separaciones elegidas coinciden en ese intervalo, dentro de $|x|<1/8$, con margen temporal $\beta>0$ a ambos extremos de la losa media. Para cualquier hija que contenga esa separación, de razón temporal $q$ pequeña, se admiten reemplazos comunes de $U_{\rm hija}$ que cumplan las pruebas de §1. Entonces para todo ensayo en la celda hija, con los convenios de [empalme §1](manuscrito_equilibrio.md#capitulo-17),
$$
            I^{(1)}=I^{(2)},\qquad B^{(1)}_{ab}=B^{(2)}_{a'b'} .
 \tag{CoincidenciaLibre}
$$
El integrando $I$ y el peso $B_{ab}$ se calculan en unidades originales. Se supone $qS$ suficientemente grande. El éxito inicial de la separación no incluye ninguna condición de la hija.

### 1. Margen al sustituir una hija

La caja hija tiene duración $4q$ y radio $W R_{q S}/R\le C W q^{2\theta}$. Sobre su losa temporal, después del reemplazo, pedimos las dos siguientes condiciones que usan sólo los relojes de $|x|\le2$ en la madre.

1. Todo camino de cualquier subintervalo contenido en esa zona tiene premio centrado en unidades de $B$ a lo sumo
$$
                            q^{\theta/4}-k_1 q^{-\theta}D',
 \tag{HijaSupLibre}
$$
donde $D'$ es su oscilación en unidades de $R$ y $k_1>0$ suficientemente pequeño fijo.
2. Hacia todo sitio de salida en $|x|\le1/2$ hay un camino en la losa de la hija contenido en $|x|\le2$ de premio $\ge-q^{\theta/4}$ y oscilación $\le q^{\theta/2}$.

En la ley ordinaria el fallo para cada hija determinista cuesta $\le C_p q^p$ para todo $p>0$. En efecto se usa (Tramos) y (TramosInf) en una losa determinista de duración comparable a $S$ que la incluye, con $V\le q^{-\theta/4}$ y $0<\xi<\theta/8$. En la duración de la hija $\delta\le Cq$, el error en las puntas acotadas es $O(q^{\theta/2})$. La conexión desde una salida prescrita tiene oscilación $\le C q^{3\theta/2}$ y por eso permanece en la zona. Esta cota de probabilidad se aplica sin condicionar el éxito del empalme.

Bajo las condiciones de la hija y (FondoCaja) de [coronas](#capitulo-96) en la madre original, el argumento de [empalme §2](manuscrito_equilibrio.md#capitulo-17) da para los caminos de la losa de la hija, con o sin las dos inserciones, el mayorante
$$
               o_q(1)(1+|x|)^\xi-k_2 q^{-\theta} D'
 \tag{HijaTotalLibre}
$$
en cualquiera de las dos puntas. La modificación está en $|x|\le1/2$ tomando $q$ suficientemente chico. Al alternar tramos dentro de $|x|\le2$ y fuera de $|x|\le1/2$, con umbrales $3/2,1$, cada tramo salvo los de borde consume oscilación $\ge1/3$ a $S$ grande. En los exteriores se usa error $\le C_L q^{\theta/2}$ en la punta de cambio, y en los interiores $q^{\theta/4}$. La mitad de la penalización absorbe los términos por cambio. El caso de un solo tramo exterior usa la punta indicada. Cada inserción agrega al dividir en los cortes a ambos lados de ella un costo de orden
$$
              B^{-1}+q^{-\theta}/R\le C q^\theta ,
$$
por $B\ge d S^\theta$ y $qS\ge1$. Para la losa media de duración $2a$ con $a$ pequeño fijo, sumando con los complementos y absorbiendo el crecimiento con la oscilación, el techo resultante es
$$
              C_L a^{\theta/2}(1+|x|)^\xi-k_3 a^{-\theta}D'
 \tag{MediaSupLibre}
$$
si $q$ es suficientemente chico.

### 2. Radio medio y conectores

Fijamos un coeficiente $d_2>0$ pequeño por (Reloj) de modo que
$$
              e_a=d_2 a^{2\Theta}\le R_{2aS}/R
$$
para $S$ grande. Usamos $e_a$ donde [empalme §§2–4](manuscrito_equilibrio.md#capitulo-17) usa $a^{2/3}$. Así las parejas de puntas de la losa media de radio $2e_a$ están en radio propio a lo sumo dos. Por [relleno §5](#capitulo-95) hay probabilidad $\ge p_c>0$ de premio positivo y punto común de todos los óptimos en el tercio medio, para la completación auxiliar ordinaria. La constante $p_c$ se fija **antes** de $a$, dejando que el umbral de $S$ dependa de éste. Fijamos (FondoCaja) y el enlace en cada exterior con probabilidad condicional de fallo $<p_c/100$, y el mismo fondo en la completación auxiliar con el mismo costo, aumentando $L$ de antemano. Se puede elegir ahora $a<1/20$ suficientemente pequeño para que cualquier camino de premio $\ge-1$ entre esas puntas quede en $|x|<1/8$ por (MediaSupLibre). En el original los máximos auxiliares y efectivos coinciden allí, pues los auxiliares son realizables y los óptimos efectivos también quedan en esa zona.

En la losa breve de entrada se usa el centro cero y en la primera losa breve de dos centros se toman $\pm e_a$. Con radios $r_0<e_a/10$ los óptimos originales en la media hacia las dos hileras permanecen separados en las últimas $2\beta$ unidades para $\beta$ suficientemente pequeño. Su oscilación allí es $\le C_L(2\beta+S^{-1})^\theta$ por (FondoCaja) y el piso de premio en el tramo al descontar el complemento. Se toma $\beta<a/10$. Para una hija con la separación a ese margen, su losa queda a margen $\beta/2$ al reducir $q$.

La comparación (Media) de aquella prueba conserva el error $3\varepsilon_0$. En efecto en la losa de la hija el óptimo original tiene oscilación $O_L(q^\theta)$ por (FondoCaja) y el piso de premio obtenido descontando los dos complementos. Su premio en ella es $\le C_L q^{\theta/2}$. Se conserva su punto superior, se usa la conexión de §1 hacia él y el módulo del campo auxiliar sobre el prefijo de longitud $\ge\beta/2$. El cambio transversal en el extremo de éste es $o_q(1)$ y el costo $\le\varepsilon_0+o_q(1)$. El nuevo óptimo tiene así valor $\ge-1$ y circula en la zona común. Para la otra desigualdad se aplica (HijaTotalLibre) con el piso del mismo tipo para el tramo de ese óptimo, que da oscilación $O_L(q^\theta)$ y techo de premio $o_q(1)$. Se emplea el enlace de la madre original hacia su punto superior, y se vuelve a usar el módulo del prefijo. La comparación cubre ambas palabras de inserción.

Para las siguientes $m$ losas breves, desde $\pm e_a$ hasta los puertos, se mantienen las fechas y posiciones interpoladas de [empalme §3](manuscrito_equilibrio.md#capitulo-17). El último conector hasta el corte superior devuelve el precio en el puerto con error $\le3\lambda$ tomando duración $b$ pequeña y $r_0<\zeta/4$, por (FondoCaja) y su enlace con penalización de orden $b^{-\theta}$ y error de orden $b^{\theta/2}$ en compactos. Entre hileras la distancia es al menos $d_1=\min(2e_a,d)>0$ a un mismo nivel. Un cruce entre niveles consecutivos con $r_0<d_1/20$ cuesta al menos $10+2A_0$ para $m$ suficientemente grande, pues el desplazamiento es al menos $d_1/2$ y el coeficiente de penalización crece como $m^\theta$. Aquí $A_0$ es la cota para la entrada y la losa media de [empalme §4](manuscrito_equilibrio.md#capitulo-17), independiente de $m$ por el enlace y la penalización lineal frente al crecimiento de potencia $3/4$.

En la misma hilera el desplazamiento de centros de orden $1/m$ es $O_D(m^{2\Theta-1})$ en las unidades del conector. El premio del conector entre centros tiene módulo $\le1$ en unidades de $B$ salvo costo $\le C_{D,h}m^{-h\theta}$ para cada $h$ fijo a $S$ suficientemente grande por (PuentesLibres) en la completación ordinaria y (Reloj). Tomando $h\theta>2$ y aumentando $m$ se hace el costo de la unión menor que $p_c/100$. Todas las longitudes consideradas quedan en intervalos compactos de fracciones positivas una vez elegidos $a,b,m$ y reducida suficientemente la duración $\sigma$ de las losas breves.


### 3. Frecuencia y prueba por intercambio

Se eligen tres opciones de fechas separadas como en [empalme §3](manuscrito_equilibrio.md#capitulo-17) y la primera opción admisible en ambos exteriores por [datos §2](#capitulo-98). Fijados $\varepsilon_0<\lambda/[100(m+3)]$ y las ventanas anteriores, (CuatroLibre) en los conectores auxiliares permite elegir $r_0$ suficientemente chico para las oscilaciones requeridas, también para los tramos auxiliares de duración al menos $\beta/2$ de la losa media. Por (Tramos) y los pisos de premio en esos compactos se confinan todos sus óptimos en un radio fijo y por (FondoCaja) no pueden mejorar los efectivos saliéndose de un radio fijo mayor. Los fallos adicionales se pueden hacer de costo total $<p_c/10$ aumentando las constantes y reduciendo $r_0$. Se toma $W$ mayor que esos radios, que $D+4$ y que el mínimo de §1 de [datos](#capitulo-98). En la muestra inicial, común desde el principio de la losa de centro único hasta el final de la primera losa de dos centros, los requisitos de los conectores tienen probabilidad conjunta $\ge p_c/2$. Se usa la unión de fallos con el evento de punto común del auxiliar, sin condicionar en ese evento.

Queda el cálculo de [empalme §§5–8](manuscrito_equilibrio.md#capitulo-17). Se realiza sin otros cambios. Para precisar su uso, el precio $H$ común en las dos primeras losas se corrige en la hilera $\nu$ del paso $l=1,\ldots,m$ por
$$
      -U_l^\nu-\mathbf1_{\{l=1\}}M^\nu+\mathbf1_{\{l=m\}}Z^\nu,
\qquad
    Z^+=0,\quad Z^-=[P(q')+Q(q')-P(p)-Q(p)]/2,
$$
donde $U_l^\nu$ es el conector entre centros y $M^\nu$ el premio medio desde cero a la hilera. El valor de $H$ se fija antes de $\pi,\sigma$. Por [relleno §4](#capitulo-95) en las losas breves, los eventos locales después de redondear los premios a precisión $\varepsilon_0$ tienen una cota inferior uniforme $p>0$. El costo condicional de los fallos de fondo dadas las condiciones locales es $\le2(m+2)\sqrt\pi$ por la opción común, elegida sin consultar los rellenos. Se toma $\pi$ suficientemente chico después de enumerar los ensayos posibles y luego $\sigma$ suficientemente chico. Se hace una segunda muestra ordinaria independiente de la de referencia en esas losas, con la misma identificación central. La probabilidad de los éxitos conjuntos es al menos
$$
          p_*=(p_c/2)p^{2m+2}(1-2(m+2)\sqrt\pi)>0 .
$$

Los cálculos deterministas de (Candidato) siguen vigentes. La cota para caminos que omiten una losa activa usa sólo $\xi<1$ y una penalización lineal de la oscilación fuera de los trozos activos. Se toma $H$ grande para forzar todos los pasos. Cada cruce pierde al menos nueve después de las correcciones, absorbiendo en el primero la variación de $M^\nu$ con $2A_0$. La ventaja $d/2$ de la hilera asignada a cada destino supera el doble del error $3\lambda+10(m+3)\varepsilon_0$. Cada ganador cobra en las dos primeras losas por encima de la altura pedida menos uno, incluso en las versiones de prueba.

En los originales el encuentro del tercio medio y la separación final de las hileras localizan la bifurcación en la zona indicada. Para cada destino relativo los dos ambientes tienen un cobro común en cada una de las dos primeras losas y circulan entre ellos por los relojes compartidos. Intercambiar los tramos entre los dos encuentros da la misma trayectoria inferior entre ellos, de donde coinciden las separaciones. Con reemplazo e inserciones, el intercambio de tramos trasladando también la palabra da
$$
       F_1(\varnothing)+F_2(\sigma')\le F_1(\sigma')+F_2(\varnothing)
$$
para cada palabra $\sigma'$ del ensayo, y la desigualdad inversa intercambiando los papeles. Esto identifica los incrementos enteros y prueba (CoincidenciaLibre). Los márgenes de tiempo y espacio para la hija se fijan reduciendo $q$ después de los demás parámetros. La prueba es uniforme una vez que $S$ y $qS$ son suficientemente grandes.

<a id="capitulo-100"></a>

## 100 · Comparación de contactos en tamaños próximos

[Nota original](forma/comparacion.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** En la recta a pendiente $r$ usamos la ley ordinaria, la medida $d\lambda$ y la ley marcada
$$
       M_n=\int I_{0,n}\,d\lambda,\qquad
       d\nu_n=M_n^{-1}I_{0,n}\,d\lambda,\qquad
            Z_*=\frac{B_{0,n}}{2 I_{0,n}} .
$$
Se tiene $v(r)/2\le M_n\le C$, $0\le Z_*\le1$ casi seguramente y $\mathbb E_{\nu_n}Z_*=v(r)/(2M_n)$ por [contactos](#capitulo-90). Probaremos, para $n\le n'\le2n$ y cada $p>0$,
$$
 \begin{aligned}
       |M_n-M_{n'}|&\le C_p(\log n)^{-p},\\
  \left|\int I_{0,n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                  &\le C_{p,A,\Phi}(\log n)^{-p}.
 \end{aligned}
 \tag{CompararLibre}
$$
Aquí $\Phi$ es un test Lipschitz acotado de un número fijo de diferencias de alturas centradas a tiempo cero en radio $A n$, divididas por $\sqrt n$, con constantes uniformes para cotas de esas cantidades. Las leyes, pesos y ensayos se precisan como en [comparación](manuscrito_equilibrio.md#capitulo-18), ahora para la partición de [datos](#capitulo-98). Verificamos los costos al prescindir de la autosimilitud exacta.

### 1. Dos excepciones en la ley marcada

Para una celda determinista $C$ sea $m_C$ su masa de contacto dado el exterior $\mathcal O_C$, es decir la integral de $I_{0,n}$ sobre los puntos de $C$ de tiempo negativo con la ley ordinaria de los relojes de $U_C$ dados los demás. El dato $G_j$ es la celda $C_j$ del punto y todos los relojes exteriores a su recinto. Se cumple $\sum_C\mathbb E m_C=M_n$ en cada nivel. Para la cola de $m_{C_j}$ usamos (ExteriorDirecto) con $N=\log_2 n$, $E_C=\{m_C>N^\gamma\}$, $\gamma>0$ fijo y $l=\lceil N^{\gamma/6}\rceil$. La caja deja el margen exigido hasta en el borde de $C$, ya que $R\ge d n^{\theta/2}$. Además
$$
   \mathbb P(\cup_C E_C)\le N^{-\gamma}\sum_C\mathbb E m_C\mathbf1_{E_C}
                      =N^{-\gamma} M_n\nu_n(E_{C_j}).
$$
Se absorbe por la izquierda el término $C l^3 N^{-\gamma}\nu_n(E_{C_j})$. Resulta $\nu_n(E_{C_j})\le C_p N^{-p}$ para todo $p$.

Tomemos $k=\lceil N^{1/3}\rceil$, $q=2^{-k}$ y los índices $j,j-k$ en el rango de [datos](#capitulo-98). Sea $F_j$ el fallo de alguna de las dos pruebas de [empalme §1](#capitulo-99) para la hija del punto marcado a ese nivel, en los relojes de fondo. Para $b_0>0$ fijo
$$
           \nu_n\{m_{C_j}\ge b_0,\ F_j\}\le C_{p,b_0} N^{-p}
                       \qquad (p>0).
 \tag{HijaMarcada}
$$
Para cada hija determinista de un $C$ fijo reforzamos la prueba superior dividiendo el término positivo por diez. Para la inferior pedimos la conexión en cada subintervalo hacia todos los sitios en $|x|\le1$, dividiendo sus dos tolerancias por diez. Ambas pruebas siguen usando sólo relojes en $|x|\le2$ de la madre en la losa temporal de la hija, parte de $U_C$. El costo ordinario de fallo es $\le C_h q^h$ para todo $h>0$ por la misma prueba de [empalme §1](#capitulo-99) con (Tramos) y (TramosInf) a ambos lados de las marcas.

En el éxito reforzado se pueden quitar las marcas de un intervalo físico de longitud uno manteniendo las pruebas originales. El techo se conserva por monotonía. Para el piso se toman los dos enlaces hacia atrás con una vertical en el intervalo borrado. El costo adicional es $O(1/B)$ en premio y $O(1/R)$ en desplazamiento y se tiene $B\ge d q^{-\theta}$, $R=B^2$. El extremo que inicia el segundo enlace permanece en el radio uno.

Aplicamos (PalabraLibre) con $l=\lceil N^{1/8}\rceil$, $\tau=\exp(-N^{1/8})$. El fallo marcado con masa materna al menos $b_0$ implica en la realización con la palabra algún fallo reforzado en una hija de alguna madre de masa al menos $b_0$. En efecto la palabra no afecta al exterior de la madre y puede borrarse como arriba. La probabilidad ordinaria de esa unión es
$$
    \le C_h q^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
          \le C_h q^{h-1-2\Theta} M_n/b_0
$$
por (CantidadHijas) e independencia de la prueba del exterior materno. Para $h>1+2\Theta$ absorbe la densidad $\exp(O(N^{1/4}))$ de (PalabraLibre), y sus demás errores son menores que toda potencia inversa de $N$. Esto da (HijaMarcada).

### 2. Acoplar los datos hasta el primer éxito

Por (MargenRadio) los datos se refinan al bajar el índice. Por Tonelli la ley del dato en una celda es la ley ordinaria del exterior multiplicada por $m_C/M_n$. La transición de madre $C$ a hija $D$ tiene peso $m_D/m_C$ sobre el Poisson ordinario de $U_C\setminus U_D$, sumando sobre las hijas. Dado $G_j$ escribimos $g_j=\mathbb E_{\nu_n}(Z_*\mid G_j)$.

Usamos los dos experimentos de tamaños $n,n'$ de [comparación §3](manuscrito_equilibrio.md#capitulo-18). Si las dos madres pasan la condición exterior, el acoplamiento de [empalme](#capitulo-99) para sus rellenos ordinarios produce una medida de masa $\ge p_*$ en pares de datos hijos. Se guarda la hija que contiene la separación común y su exterior en cada uno. Está dentro de la celda materna por los márgenes temporal y espacial de esa prueba. La separación en la marca de $i+1$ se registra en la fila $i$. Por (SeparacionInterior) de [inversa](manuscrito_equilibrio.md#capitulo-14) cada marginal está dominada por $2m_C$ veces su transición verdadera. En efecto retirar esa marca preserva el exterior de la hija y en la configuración sin ella $I_{0,n}\ge1/2$ por (Borrar), que es un cálculo entero en una losa y con entrada fijada. Se usa (OrigenesLibres) para la existencia de la separación y el anclaje por el pasado de [ramas §3](#capitulo-92).

En particular las masas $m_1,m_2$ son $\ge p_*/2$. Al dividir la medida por $2\max(m_1,m_2)$ obtenemos una porción común de las transiciones de masa $\ge p_*/(2\max(m_1,m_2))$. Se completa por el producto normalizado de los restos. En esta porción,
$$
      |g^{(1)}_{j-k}-g^{(2)}_{j-k}|
          \le\sum_{i=1,2}\nu^{(i)}(F_j\mid G^{(i)}_{j-k}) .
$$
En efecto se hace un nuevo relleno común en ambas hijas, ordinario antes de ponderar, sin conservar la condición de separación. La prueba de regularidad de la hija es común por el exterior compartido en ese intervalo. En su éxito (CoincidenciaLibre) identifica las integrales sin normalizar de $I$ y de $I Z_*$ en ambas celdas. Sus medias normalizadas en la parte común coinciden y las partes de fallo cuestan sus propias probabilidades marcadas. La desigualdad sigue valiendo si la parte común es nula.

Partimos de datos independientes en $j_0=\lfloor2N/5\rfloor$ y paramos a más tardar en $j_1=\lceil(N+1)/4\rceil$. Cuando quedan al menos $k$ índices y los dos exteriores pasan con masas $\le N^{1/4}$, se usa esa transición conjunta de longitud $k$ y se para en éxito de la porción común. Si alguno no pasa o tiene masa mayor, se baja un índice con transiciones independientes. Se detiene el intento al quedar menos de $k$ índices. La esperanza condicional de cada marginal para cualquier función acotada de su dato de $j_1$ es una martingala en los pasos conjuntos antes de revelar su indicador, incluso con los indicadores anteriores en la historia. Completando hasta $j_1$ por transiciones verdaderas se conserva la ley de cada lista completa, ya que se determina por el último dato. Esto es el argumento de parada de [comparación §4](manuscrito_equilibrio.md#capitulo-18). Los núcleos se definen por los mismos sorteos de Poisson con elecciones numerables y por integración en el exterior.

Fuera de probabilidad $\le C_p N^{-p}$ quedan a lo sumo $4\eta N$ índices no utilizables entre las dos listas por §1 y la frecuencia de [datos](#capitulo-98), con $\eta<1/1000$. Si no se para en éxito se hacen entonces al menos $d N^{2/3}$ intentos. La probabilidad de completarlos sin éxito cuesta $\le\exp(-d' N^{5/12})$ por el minorante $p_* /(2N^{1/4})$ en cada uno. Este cálculo no condiciona en la frecuencia futura. La media del costo en éxito se acota sumando sobre los índices de salida de los intentos y las dos listas completas el costo de (HijaMarcada) con $b_0=p_*/2$, pues la masa materna se lee en la hija. Se obtiene, por parada y Jensen como en (Etiqueta),
$$
           \mathbb E|g^{(1)}_{j_0}-g^{(2)}_{j_0}|\le C_p N^{-p}.
$$
Al promediar y al repetir con $n'=n$ resulta la primera cota de (CompararLibre) y la misma para la desviación en primera norma de $g_{j_0}$ respecto de $v(r)/(2M_n)$.

### 3. Factorizar un perfil

En (TestExterior) de [comparación §5](manuscrito_equilibrio.md#capitulo-18) cambiamos los horizontes. Por (ZonaLibre) y $1/(2\Theta)>1$ basta tomar antigüedades en $[n,n^{A'}]$ para un $A'>1+1/(2\theta)$ fijo y coordenadas transversales de módulo $\le n^{3/2}$. Se amplía el radio de los conos en el corte superior a $n^{A'+2}$. Hay una cantidad polinómica de candidatos de celda y sitios a ensayar. El corte superior es anterior al presente y el intervalo entre cortes mide $O(n^{2/5})$. El fallo de los conos o de la cota $n^{9/20}$ en los aumentos de altura en cada sitio entre cortes cuesta menos que toda potencia inversa por las cadenas de primeras llegadas y (DifusivoLibre) a órdenes arbitrarios. En la configuración con la palabra los conos posteriores son iguales y los aumentos de altura sólo crecen. Por (PalabraLibre) se transfiere ese control para la celda marcada con costo $\le C_p N^{-p}$.

Al calcular $\Phi$ omitiendo los relojes entre los cortes en toda la recta, se comete por contracción un error $O(n^{-1/20})$ en el éxito. Se usa cero fuera de la lista. La aproximación se lee en $G_{j_0}$. Así la covarianza bajo $\nu_n$ de $Z_*$ y $\Phi$ es $\le C_p N^{-p}$ en módulo por §2. Como
$$
        2 M_n\mathbb E_{\nu_n}(Z_*\Phi)
             =\int B_{0,n}\Phi\,d\lambda
             =v(r)\mathbb E\Phi+O(n^{-1/2})
$$
por (UnidadTest), se concluye la segunda cota de (CompararLibre). La esperanza de la derecha es ordinaria. Las traslaciones y los cambios por factores acotados en radio y normalización son inmediatos por cambio de la función de prueba.

<a id="capitulo-101"></a>

## 101 · Ley espacial y coeficiente de difusión en las pendientes interiores

[Nota original](forma/browniano.md) · [Índice](#índice-de-la-demostración)

**Sin (CU).** Para $r<r_*$, $c=v'(r)\in(0,1)$, en el equilibrio ordinario a un tiempo determinista y desde el sitio cero, ponemos
$$
            B_n^r(k/n)=\frac{h_k-h_0+r k}{\sqrt n},
$$
con interpolación lineal. Sea $\mathcal B$ un browniano bilateral estándar con ramas independientes y ancla en cero. Demostramos la existencia de una función continua $\chi$ dada por
$$
 \boxed{\quad
      \chi(r)=\frac{2M_\infty(r)}{c}
               =\lim_{n\to\infty}\frac{\operatorname{Var}_{\mu_r}S_n}n
             \ge\frac{v(r)}{c}>0,\qquad M_\infty(r)=\lim_n M_n(r).
 \quad}
 \tag{VarianzaLibre}
$$
Para cada compacto de pendientes interiores y $A,p>0$,
$$
 \begin{aligned}
 d_{\rm BL}\big(\mathcal L(B_n^r),\mathcal L(\sqrt{\chi(r)}\mathcal B)\big)
                          &\le C_{A,p}(\log(2+n))^{-p},\\
    |M_n(r)-M_\infty(r)|
    +|\operatorname{Var}_{\mu_r}S_n/n-\chi(r)|
                          &\le C_p(\log(2+n))^{-p},\\
          |\chi(r)-\chi(s)|&\le C_p(\log(2+1/|r-s|))^{-p}
                                    \qquad(r\ne s).
 \end{aligned}
 \tag{PerfilLibre}
$$
La distancia de la primera línea se toma en $[-A,A]$ contra funciones de módulo y constante Lipschitz a lo sumo uno en la norma uniforme. En particular vale (IB) en $C_{\rm loc}(\mathbb R)$ incluso para pendientes convergentes a cualquier pendiente interior.

### 1. Una constante definida por los contactos

Por (CompararLibre) de [comparación](#capitulo-100), sumando primero las diferencias en tamaños $2^j$ y después comparando con cada entero entre dos potencias de dos, existe $M_\infty$ con el resto indicado usando exponente $p+2$ en esa cota. Tenemos $v(r)/2\le M_\infty\le C$. **Definimos** $\chi=2M_\infty/c$ en esta etapa. Identificaremos la varianza por convergencia de momentos, sin necesitar una ecuación previa para su límite.

Para una lista finita de alturas en radio $C_A n$ de una fila $a$, una prueba acotada $F$ de esas alturas invariante por suma de constantes, de costos Lipschitz individuales $L_k$, y $n^{4/5}\le b-a\le C_A n$, se conserva (Lista) de [tasa §1](manuscrito_equilibrio.md#capitulo-20),
$$
 \left|\int I_{ab}F\,d\lambda-M_\infty(r)\mathbb E F\right|
      \le C_{A,p}(\log n)^{-p}
               \left(\|F\|_\infty+\sqrt n\sum_k L_k\right).
 \tag{ListaPerfil}
$$
En efecto (UnidadLista) de esa sección usa las áreas de [contactos](#capitulo-90), (ContactoLibre) y el retiro a lista fija, pagando $C\sum_k L_k$ con constante independiente de su longitud. Para $d=b-a$ el argumento de [comparación §3](#capitulo-100) admite simultáneamente todas las filas a distancia $\le d^2$ de $a$, pues el costo de la unión para el cono aún es polinómico. La distancia en las alturas al omitir la losa completa en el éxito es $\le d^{9/20}$. Con anclaje común el error en $F$ es $\le d^{9/20}\sum_k L_k$ y $d^{9/20}/\sqrt n\le C_A n^{-1/20}$. Así se aplica la misma prueba de covarianza y §1 da (ListaPerfil).


### 2. Desplazar un conjunto de ventanas

Elijamos $\delta,\epsilon>0$ tales que
$$
       \max(4/5,1/(2(1-\Theta)))<\delta<1,\qquad
                 \epsilon<1/2-\Theta .
$$
Esto usa estrictamente $\Theta<1/2$. Tomamos $l=\lfloor n^\delta\rfloor$ y las notaciones de [tasa §2](manuscrito_equilibrio.md#capitulo-20). Para $m$ filas $a_1\le\cdots\le a_m$ en $[-(A+1)n,(A+1)n]$ y $A_i=(a_i,a_i+l]\cap\mathbb Z$ escribimos
$$
 \begin{aligned}
    Q_i(a)&=\frac1{l\sqrt n}\sum_{k\in A_i}(h_k+r k),\\
    s_{ij}&=\frac1{l^2}\sum_{u\in A_i,\ k\in A_j}\operatorname{sgn}(k-u).
 \end{aligned}
$$
Para una prueba $G\in C_b^3$ invariante por suma de constantes y $H_e$ la mayor cota de sus derivadas parciales de orden $e$ incluidas repeticiones, sea $D_G=\sum_{e=0}^3 m^e H_e$. Si $J$ es un grupo final de coordenadas,
$$
 \begin{aligned}
 c n\,\mathbb E[G(Q(a+\mathbf1_J))-G(Q(a))]
      &=M_\infty\sum_{i\in J,\,j\le m}s_{ij}\mathbb E\partial_{ij}G(Q(a))
              +O_{A,p}\big(D_G(\log n)^{-p}\big).
 \end{aligned}
 \tag{GrupoLibrePerfil}
$$

En efecto como en (Grupo) de aquella nota, para $\phi_i=\partial_iG(Q(a))$ se obtiene por Taylor y (DifusivoLibre) el término $-c(\sqrt n/l)\sum_{i\in J}\mathbb E Y(A_i)\phi_i$, con error $\le C D_G(\sqrt n/l+1/l)$ incluyendo los dos bordes. Para reemplazar $c Y$ por $X$, suma de las actividades centradas, aplicamos (ReemplazoLibre) de [contactos §3](#capitulo-90) a $\phi_i$, con costos $mH_2,m^2H_3$ para las derivadas. Sumando y multiplicando por $\sqrt n/l$ cuesta
$$
       C_\epsilon D_G\left(\sqrt n\, l^{\Theta-1}
                 +l^{\Theta-1/2+\epsilon}
                 +n^{-1/2}l^{\Theta-1}\right).
$$
Es una potencia negativa de $n$ por la elección de $\delta,\epsilon$.

Para insertar en $u\in A_i$ se usa (FlujoVarios). El resto lineal en el extremo terminal cuesta $C m H_2/(l\sqrt n)$ y el del área $C m^2 H_3/n$ por $u$, pues la suma sobre la segunda fila de las cotas de las derivadas de orden dos de $\phi_i$ en alturas, fijada la primera fila $k$, es a lo sumo $(m H_3/(ln))\sum_j\mathbf1_{\{k\in A_j\}}$. Se integra con el costo de (Peso) para cada par. El término de primer orden, con signo de la traslación, es
$$
     \frac1{l^2}\sum_{i\in J,\,j\le m}
        \sum_{u\in A_i,\,k\in A_j,\ k\ne u}
           \operatorname{sgn}(k-u)
                \int I^\circ_{ku}\partial_{ij}G(Q(a))\,d\lambda .
$$
La pareja de $I^\circ$ se ordena de menor a mayor. La suma de costos Lipschitz de la prueba de esta integral es $\le m H_3/\sqrt n$. Aplicamos (ListaPerfil) salvo en la fracción $O(n^{4/5}/l)$ que se paga con la cota uniforme de la masa. Se obtiene (GrupoLibrePerfil).


### 3. Incrementos independientes y varianza

Por antisimetría se cancelan los términos internos a $J$ y cuando el hueco que lo precede es $\ge l$ los demás tienen $s_{ij}=-1$. Con la invariancia por constantes, la suma queda como la segunda derivada en dirección $\mathbf1_J$. Al dividir por $c n$, se obtiene la comparación (Abrir) de [tasa §3](manuscrito_equilibrio.md#capitulo-20) con un único incremento común a $J$ de ley normal centrada de varianza $\chi/n$. Cuesta $C_{A,p}D_G(\log n)^{-p}/n$ por paso, y si el hueco es $<l$ basta $C_A D_G/n$. Empezando con todas las posiciones iguales a la menor y abriendo los huecos hasta el tamaño dado se tienen $\le2(A+1)n$ pasos de los cuales $\le m l$ de la segunda clase. La convolución con los incrementos pendientes conserva las cotas de las derivadas y la invariancia. Por telescopio se obtiene
$$
 \left|\mathbb E G(Q(a))-
          \mathbb E G((\sqrt\chi \mathcal B(a_i/n))_{i=1}^m)\right|
       \le C_{A,p} D_G\big((\log n)^{-p}+m l/n\big).
$$
Se usa el hecho de que el valor común inicial desaparece en la función invariante. El cero puede ser una posición interna, lo que identifica simultáneamente ambos semiejes.

Sea $L=\log(2+n)$. Para el test de $d_{\rm BL}$ se interpola en una malla con cero de paso $\le2L^{-4p-4}$ con $m=O_A(L^{4p+4})$ nodos. El costo esperado es $O_A(L^{-p-1})$ por la seminorma de Hölder de exponente $1/4$ acotada en primera norma por (DifusivoLibre) a orden ocho y encadenamiento. Se resta en todas las posiciones el valor en cero y se reemplazan las alturas por sus medias $Q$, con costo $O(m\sqrt{l/n})$. Al suavizar el test con gaussianas independientes de desviación $L^{-p-2}/m$ la pérdida es $O(L^{-p-2})$ y $D_G$ se acota por una potencia fija de $L$ por las normas integrales de las derivadas gaussianas. Aplicando el telescopio con exponente suficientemente alto se obtiene la cota de distancia anunciada, pues $l/n=O(n^{\delta-1})$.

Aplicamos esa cota a $B_n^r(1)^2$ truncado a $L^2$, pagando $O(L^2)$ en la norma del test. El retiro del truncamiento cuesta menos que toda potencia inversa de $L$ por los momentos uniformes de (DifusivoLibre) y de la gaussiana. Como $B_n^r(1)=-(S_n-nr)/\sqrt n$, resulta (VarianzaLibre) con el resto de (PerfilLibre). El acoplamiento ordenado da diferencia en primera norma $\le2\sqrt n|r-s|$ para las variables normalizadas. Interpolando con la cuarta norma acotada, sus varianzas difieren en a lo sumo $C(\sqrt n|r-s|)^{1/3}$. Se toma $n=\lceil|r-s|^{-1}\rceil$ y se aplica la tasa para la varianza. Queda probado (PerfilLibre). El ajuste en $C_{\rm loc}$ ya se tenía por [difusivo §3](#capitulo-79). Por integrabilidad uniforme pasan también los momentos de funcionales continuos de crecimiento polinómico en el supremo de un compacto.

<a id="capitulo-102"></a>

## 102 · Positividad de la curvatura por comparación relativa

[Nota original](forma/curvatura.md) · [Índice](#índice-de-la-demostración)

**Teorema.** Para OSBD, sin hipótesis de curvatura, en todo el rango de pendientes con velocidad interior,
$$
 \boxed{\quad
    v\in C^2((-\infty,r_*)),\qquad
         0<\inf_K v''\le\sup_K v''<\infty
           \quad(K\Subset(-\infty,r_*)).
 \quad}
 \tag{CurvaturaLibre}
$$
Además $g\in C^2((0,1))$ y $g''(c)=-1/v''(r)$ en $c=v'(r)$. Para cada $p>0$ se tiene
$$
        |v''(r)-v''(s)|\le C_{K,p}(\log(2+1/|r-s|))^{-p}
                       \qquad(r,s\in K,\ r\ne s).
$$
Esto demuestra (CU) en todo compacto interior. La prueba parte de (PerfilLibre) de [browniano](#capitulo-101) y (RadiosRelativos) de [escalas](#capitulo-85). Se usa la positividad de la medida de segunda derivada del máximo para comparar **cocientes** de diferencias finitas.

### 1. Normalización por el incremento de la velocidad

Sea $n$ entero grande, $B=\sqrt n$, $H=1/B$, $t=t_r(B)=n/w_H(r)$, $c=v'(r)$ y $m=\lfloor ct\rfloor$. Para $|z|\le1$ ponemos $r_z=r+H z$ y
$$
 \begin{aligned}
   Q(z)&=\frac{v(r_z)-v(r)-c H z}{H w_H(r)},\\
   A_i&=\frac{A_{0,t}(i,m)+r(m-i)-t v(r)}B ,
 \end{aligned}
$$
donde $A_{0,t}(i,m)$ es el premio de la semilla, $-\infty$ sin acceso. Con un equilibrio de pendiente $r_z$ independiente de los relojes futuros y anclado en el origen, se tiene
$$
    X(z)=\max_i\{A_i+B_n^{r_z}(i/n)-z i/n\},
       \qquad Q(z)=\mathbb E X(z)+z(m-ct)/n .
 \tag{MediaPropia}
$$
En efecto $X(z)=(h^{r_z}_m(t)+r m-t v(r))/B$ y la media de $h^{r_z}_m(t)$ es $t v(r_z)-r_z m$. Se trabaja con ampliaciones compactas de $K$.

Por definición $0\le Q(z)\le1$ y $|m-v'(r_z)t|\le n+1$. Por (Reloj) y el control de centros de [escalas §2](#capitulo-85), $B_t(r_z)\asymp B$. Así por (EscalaPropia) y (DifusivoLibre), $X(z)$ tiene normas de todo orden fijo uniformemente acotadas. También, por confinamiento a pendiente $r_z$, para $L=\lceil\log(2+n)\rceil$ salvo probabilidad $\le C_p L^{-p}$ para todo $p>0$, el máximo de (MediaPropia) se consigue en $|i|\le n L$. El desplazamiento del origen característico desde cero es a lo sumo $n+1$. Las cotas son uniformes en $|z|\le1$ sin pedir un éxito simultáneo para las entradas.

### 2. Aproximación por una función convexa suavizada

Para un perfil $Z$ en $[-L,L]$ ponemos
$$
        F(Z)=\max\{-L,\ \max_{|i|\le nL}(A_i+Z(i/n))\},
 \qquad f(z)=\mathbb E F(\sqrt{\chi(r)}\mathcal B(\cdot)-z\,\cdot),
$$
con el browniano independiente de la semilla. Se tiene
$$
               \sup_{|z|\le1}|Q(z)-f(z)|\le C_p L^{-p}
                          \qquad(p>0).
 \tag{SuavePropia}
$$
En efecto al recortar (MediaPropia) por $F$ el error es $\le |X(z)|+L$ en la excepción de confinamiento o de $X(z)<-L$, y es cero en el complemento. Se usa Cauchy–Schwarz y las cotas de §1. Para cambiar la ley de entrada se aplica la misma operación que en [curvatura §2](manuscrito_equilibrio.md#capitulo-22). Condicionalmente en los relojes futuros la función de $U$ en $[-1,1]$
$$
          F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot)
$$
es $\sqrt L$-Lipschitz, acotada por $\sqrt L\|U\|_\infty$ en módulo. Se trunca entre $\pm L^2$ con error en media menor que toda potencia inversa de $L$ por los momentos de los supremos. Usamos (PerfilLibre) en $[-1,1]$ a tamaño $nL$ y pendiente $r_z$ con exponente arbitrario, pues $B_n^{r_z}(y)=\sqrt L\,B_{nL}^{r_z}(y/L)$, y el browniano cumple el cambio de escala en ley. El cambio de $\chi(r_z)$ a $\chi(r)$ cuesta $\le C\sqrt L |\chi(r_z)-\chi(r)|$ por el piso uniforme y se absorbe con (PerfilLibre). El redondeo en (MediaPropia) cuesta a lo sumo $1/n$. Así se obtiene (SuavePropia). Las esperanzas de $F$ son finitas pues el supremo de los $A_i$ tiene parte positiva de cola exponencial uniforme por (ExcesoTotal).

### 3. La medida positiva de curvatura

La cota absoluta de tercera derivada del argumento bajo (CU) no basta aquí para un error relativo si $w_h$ es muy pequeño. Descomponemos el browniano $Z=\sqrt{\chi(r)}\mathcal B$ como
$$
       N=\frac{Z(L)-Z(-L)}{2L},\qquad
       Z_0(y)=Z(y)-y N,\qquad
       \operatorname{Var}(N)=\frac{\chi(r)}{2L}=1/V .
$$
Como $\operatorname{Cov}(Z(y),N)=y/V$, $Z_0$ y $N$ son independientes. Sea
$$
                 \phi(z)=\mathbb E F(Z_0(\cdot)-z\,\cdot).
$$
Es una función convexa $L$-Lipschitz en la recta, al ser el promedio de máximos de formas afines con pendientes en $[-L,L]$. Su segunda derivada en distribuciones es una medida positiva $\mu$ de masa a lo sumo $2L$ por los límites de las derivadas laterales. Por independencia y convolución,
$$
       f''(z)=\int_{\mathbb R} G_V(z-u)\,\mu(du),\qquad
                   G_V(x)=\sqrt{V/(2\pi)}\,e^{-V x^2/2}.
 \tag{MezclaPositiva}
$$
Se puede convolucionar en distribuciones pues $\phi$ tiene crecimiento a lo sumo lineal. La identidad es puntual por suavidad.

Fijemos $0<z_0\le L^{-2}$. Para $|z|\le z_0$ y $|u|\le L$, el cociente $G_V(z-u)/G_V(-u)$ está entre $\exp(\pm C L^2 z_0)$, porque $V\asymp L$. Para $|u|>L$ ambas integrales se acotan por $C L^{3/2}\exp(-dL^3)$ usando la masa total. Por positividad,
$$
       \sup_{|z|\le z_0}|f''(z)-f''(0)|
          \le C L^2 z_0 f''(0)+C'e^{-d' L^3}.
 \tag{Relativa}
$$
No se ha dividido por $f''(0)$ ni se ha supuesto una cota inferior cuantitativa para éste.


### 4. Comparación multiplicativa y paso a la derivada

Usamos la notación $D_h^2 v(r)=[v(r+h)+v(r-h)-2v(r)]/h^2$. Para $0<z\le1$,
$$
    D_z^2 Q(0)=\frac{H}{w_H(r)}D_{H z}^2 v(r)
       \asymp \frac{w_{H z}(r)}{z w_H(r)}
       \ge d z^{\beta-1}.
 \tag{PisoRelativo}
$$
En efecto el numerador de la diferencia de $v$ es la integral de $w_u(r)$ desde cero hasta $H z$. Se aplica (RadiosRelativos) en la mitad superior y luego a toda la razón de radios. Este piso, aunque pueda ser pequeño, sólo pierde una potencia fija de $z$.

Sea $a>0$ arbitrario. Dado $h$ suficientemente pequeño tomamos
$$
 \ell=\log(1/h),\qquad M>a+3,\qquad
         n=\lfloor h^{-2}\ell^{-2M}\rfloor,\qquad
             z_0=h/H .
$$
Entonces $z_0\asymp\ell^{-M}$ y $L\asymp\ell$. Para $z\in[z_0/2,z_0]$, por (SuavePropia), (Relativa) y la representación de $D_z^2f(0)$ como promedio triangular de $f''$,
$$
 |D_z^2 Q(0)-f''(0)|
     \le C_p L^{-p} z^{-2}+C'e^{-d' L^3}
                  +C L^2 z_0 f''(0) .
$$
Elegimos $p>M(\beta+1)+a+1$. Los dos primeros términos son $\le C_a\ell^{-a}D_z^2 Q(0)$ por (PisoRelativo), y el último es $\le C_a\ell^{-a} f''(0)$. Absorbiendo los términos relativos a ambos lados observamos que **el mismo** $f''(0)$ sirve para todas esas diferencias. Cancelando el factor $H/w_H$ resulta
$$
 \sup_{r\in K,\ h/2\le s\le h}
         |\log D_s^2v(r)-\log D_h^2v(r)|
                       \le C_{K,a}(\log(1/h))^{-a}.
 \tag{Cociente}
$$
La escala $H$ usada para aproximar es mayor que los dos pasos y no se la cambia durante la comparación.

Cada $D_h^2v$ es continua y estrictamente positiva en $K$ para $h$ pequeño por [concavidad](#capitulo-60). Con $a>1$, (Cociente) es sumable en la sucesión diádica y controla los valores intermedios. Así $\log D_h^2 v$ converge uniformemente en compactos a una función continua real. Exponenciando, $D_h^2 v$ converge a una función continua estrictamente positiva $\lambda$ con resto $O_{K,p}((\log(1/h))^{-p})$ para todo $p>0$, usando $a>p+1$. En distribuciones $D_h^2 v\to v''$ al trasladar la diferencia a la función de prueba. Se concluye $v''=\lambda$ clásicamente, por integración en intervalos compactos. Como $v'$ ya es ahora localmente Lipschitz, $|D_h^2v(r)-D_h^2v(s)|\le C_K|r-s|/h$ en el compacto ampliado. Tomando $h=\sqrt{|r-s|}$ obtenemos el módulo anunciado. La fórmula para $g''$ sigue al invertir $v'$ en (FormaEstricta). Esto concluye la prueba.

<a id="capitulo-103"></a>

## 103 · Cierre en las direcciones de densidad fija

[Nota original](forma/aplicacion.md) · [Índice](#índice-de-la-demostración)

### 1. El alcance de las estimaciones

El resultado de [curvatura](#capitulo-102) verifica la condición (CU) de [I](../../notas/I/OSBD_varias_lineas.md) en todo compacto del intervalo $I_*=(-\infty,r_*)$. En efecto, en el casco convexo del compacto se integra $v''$ entre los dos argumentos y se usa (CurvaturaLibre). Por [concavidad](#capitulo-60), $v'$ identifica ese intervalo con $(0,1)$ y la inversa es $-g'$. En particular cada compacto de direcciones interiores corresponde a un compacto admisible de pendientes y viceversa. De aquí en adelante se pueden aplicar también los teoremas de los tomos I y II con la hipótesis de forma ahora verificada. Esta operación conserva todas las demás condiciones particulares de cada teorema.

En [difusivo](#capitulo-79) se obtuvo (ObjetivoLibre) con cualquier potencia para el vacío de discrepancias. En [browniano](#capitulo-101) se obtuvo (IB) con coeficiente
$$
 \chi(r)=2M_\infty(r)/v'(r),\qquad M_\infty(r)=\lim_{n\to\infty}\int I_{0,n}\,d\lambda .
$$
Estas dos conclusiones preceden a (CurvaturaLibre). Son los mismos objetos que en los tomos anteriores. Las alturas estacionarias se toman en un instante ordinario de la ley $\mu_r$ en la recta, y las medidas marcadas sólo sirvieron para determinar el límite de la varianza y la ley del perfil. En particular, por [estricta](manuscrito_equilibrio.md#capitulo-21), en cada $K\Subset I_*$ hay $d_K>0$ con $v'(r)\chi(r)\ge v(r)+2d_K$.

### 2. El coeficiente cúbico

Verifiquemos las hipótesis de [E, §10](../../notas/E/OSBD_limite_singular.md) en la ruta de este tomo. Se trabaja en una ampliación compacta de $K$.

- (CS) resulta de (CurvaturaLibre) por integración, con velocidades separadas de cero y uno.
- (BE) es [BernsteinLibre](#capitulo-88) para la medida ordinaria.
- Para (UC), (PresionPropia) de [derecha](#capitulo-91) y $w_b(r)\le C b$ dan $0\le\Delta_b(r)\le C b^3$. La supermultiplicatividad para la entrada afín da $\log\mathbb E e^{b(W_t(r)-tv(r))}\le t\Delta_b(r)$.
- (IB) y su uniformidad son (PerfilLibre). Para el cambio de escala a la malla $b^2\mathbb Z$ se usa $n=\lfloor b^{-2}\rfloor$, $b\sqrt n\to1$, y se evalúa en $y/(nb^2)$. La amplitud $\chi$ es continua, positiva y acotada en esa ampliación.

Por tanto se aplica [coeficiente §§2–5](manuscrito_equilibrio.md#capitulo-23), donde se verifica (Prom) sin usar una ley puntual de la semilla. Para cada $U$ fijo se obtiene, uniformemente en $|\theta|\le U$ y $r\in K$,
$$
       P(b,r+b\theta)
        =b\int_{-1/2}^{1/2}v(r+b\theta+\chi(r)b y)\,dy+o(b^3).
$$
Para explicitar la minimización, restamos $bv(r)+b^2\theta c$ y dividimos por $b^3$. El límite por (CurvaturaLibre) es $v''(r)(\theta^2+\chi(r)^2/12)/2$ uniformemente en esos argumentos. Al minimizar en $\theta$ se recupera $(L_c(b)-bg(c))/b^3$ por (Dual) de esa prueba, con $g(c)=v(r)-cr$. Se puede elegir $U$ suficientemente grande antes del límite, pues el valor en cero es acotado por (UC) y en ambos extremos es al menos $\kappa_K U^2/2$ por convexidad, $P\ge bv$ y la cota inferior para $v''$ en el compacto ampliado. El mínimo límite y el valor en cero coinciden. En consecuencia en todo compacto interior,
$$
    \boxed{\qquad
       \frac{\Delta_b(r)}{b^3},\quad
       \frac{L_c(b)-bg(c)}{b^3}
                   \ \longrightarrow\ \frac{\chi(r)^2 v''(r)}{24}.
          \qquad}
 \tag{PresionesInteriores}
$$
Se mantiene $H=-\infty$ sin acceso en la definición de la presión puntual.

### 3. Identificación del límite de la semilla

La prueba adicional necesaria es la del tomo II. En [OSBD](manuscrito_paisaje.md#capitulo-31) se verifican las hipótesis de identificación del campo por las propiedades de las losas, con entrada estacionaria ordinaria independiente del futuro. Aplicando ese teorema con $I_*$ y
$$
       \sigma(r)^3=\chi(r)^2 v''(r)/2,\qquad
                    \tau(r)=2\sigma(r)^2/\chi(r),
$$
los premios interpolados, entre filas $\lfloor cTs+\tau T^{2/3}x\rfloor$ y $\lfloor cTt+\tau T^{2/3}y\rfloor$ en tiempos $Ts,Tt$, tras sumar $r$ por avance, restar $T(t-s)v(r)$ y dividir por $\sigma T^{1/3}$, convergen al paisaje dirigido en compactos de $s<t$. Los factores y sus inversas están acotados en cada compacto y el coeficiente en (PresionesInteriores) es $\sigma^3/12$.

En particular [consecuencias](manuscrito_paisaje.md#capitulo-32) da para $c=(k-1)/T$ en cualquier compacto de $(0,1)$, $r=-g'(c)$,
$$
       \frac{H^+(T,k-1)-T g(c)}{\sigma(r)T^{1/3}}
                          \ \Longrightarrow\ {\rm TW}_{\rm GUE} .
 \tag{SemillaInterior}
$$
Aquí el piso cero sólo interviene para dar un valor finito al fallo de acceso, de probabilidad exponencialmente pequeña. Si la dirección varía se usa la dirección exacta en el centrado. Para el perfil plano en la semirrecta se aplican las distinciones entre regímenes de [transición](manuscrito_paisaje.md#capitulo-52). El argumento no afirma uniformidad hasta las velocidades cero o uno. La ley de la semilla proviene de la identificación del campo y requiere ese resultado además de la expansión de las presiones.
