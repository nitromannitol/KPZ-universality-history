# Paisaje de OSBD y curvatura local

**Semilla y perfiles en un régimen superpolinómico**

**Manuscrito de investigación · Tomo X · Revisión del 15 de diciembre de 2026**

## Resumen

Estudiamos el crecimiento desde semilla de la deposición balística unilateral cuando divergen la cantidad de columnas y el tiempo por columna. Obtenemos una ley de Tracy–Widom GUE y convergencia del campo al directed landscape, con escalas dadas por secantes de la velocidad a radio positivo. La razón de estas escalas para dos duraciones comparables a la misma pendiente se identifica en todas las sucesiones.

Las escalas usuales del tomo I se recuperan hasta una región que contiene a la vez todos los grados polinómicos fijos. La simultaneidad sobre perfiles vale para toda sucesión con las escalas de radio finito. El último capítulo aísla la estimación para recuperar las escalas usuales en toda sucesión. Los capítulos 325 y 326 del tomo XIII la resuelven.

## Modelo y parámetros

En cada marca del reloj de tasa uno de la fila $i$ se pone $h_i\gets1+\max(h_i,h_{i-1})$. Para un tiempo físico $T=K\ell$ y $K,\ell\to\infty$ ponemos $M=\sqrt\ell$. En el equilibrio ordinario usamos la pendiente media $r$ del gradiente $h_{i-1}-h_i$, el flujo $v(r)$ y el precio $p=r/M$. Las funciones reducidas son
$$
 V_M(p)=M(v(Mp)-1),\qquad C_M(p)=V_M'(p).
$$
Nos interesa $p_M$ con $C_M(p_M)=1$, de modo que $p_M\to-1$. Se busca una aproximación de la curvatura que sea aplicable también cuando las secantes se miden a distancias mucho menores que toda potencia de $1/M$.

## Escalas de altura y de espacio

Con $B=B_{p_M}(K)$ determinado por
$$
     K\{ C_M(p_M+1/B)-C_M(p_M-1/B)\}=4B^2 ,
$$
la altura se divide por $MB$ y el ancho en filas es $2B^2$. Para $K=k$ entero y un perfil $P$ de [59] en las $k$ columnas, desde semilla hasta plano,
$$
     \frac{h_P(T,k)-k g(T/k)}{M B}\Rightarrow {\rm TW}_{\rm GUE}.
$$
Para toda sucesión determinista los tres campos de [291] se acoplan en los mismos relojes de cada experimento, en probabilidad uniformemente en compactos de $s<t$, con un solo paisaje. Con piso cero antes de centrar vale también la convergencia en cada norma finita. Se usa la reflexión simultánea de las dos coordenadas espaciales al pasar de la carta del tomo I a la de tiempo físico.

## El reloj y su normalización

Los tránsitos en equilibrio de [282] y la duplicación de [283] permiten comparar la forma con su suavizado por una entrada ordinaria. Se usa una pendiente por comparación, con cotas uniformes en la caja de precios y una amplitud browniana común. La aproximación browniana del tomo IX da en [284] una parábola local cuya curvatura todavía depende del radio. Se deduce en [285] que $B_{p_M}(dK)/B_{p_M}(K)\to d^{1/3}$ para cada $d>0$ fijo.

Para alguna constante $\zeta>0$, si
$$
             \log K\le\exp(\zeta\log M/\log\log M)
$$
se tiene $B\sim K^{1/3}$. El acoplamiento de [291] permite reemplazar $B$ por $K^{1/3}$ tanto en la altura como en la geometría y el centro. Por ejemplo, se admiten todas las potencias fijas de $\log\ell$ como cotas de $\log K$. Con sólo este equivalente no se alcanza el caso $k=\lfloor T/\log T\rfloor$.

## Puentes y control simultáneo

En [286]–[288] se demuestra el ajuste de las interpolaciones. Los puentes a tiempos deterministas tienen un control bilateral uniforme al variar los extremos en ventanas de radio comparable al ancho. Para pasar al tiempo real se prolongan los intervalos acortados cobrando las marcas verticales. El uso del conteo centrado evita una pérdida proporcional a $M$. En [282]–[290] la duración macroscópica denotada por $T$ está en unidades de $M^2$, de manera que corresponde al parámetro $K$ de este resumen.

## Identificación del paisaje

En [289] se verifican las condiciones sobre la ley de cada campo límite. El costo de una salida del tubo se compara con el de la parábola en una ventana de entradas más angosta. En [290] se usa el teorema abstracto de comparación de la auditoría de densidad fija [DFK] hasta la igualdad de leyes de salida para una entrada. La identificación conjunta sigue los capítulos 376 y 377 del tomo XX, que resuelven la objeción O91. No se transfiere ninguna tasa de un compacto de direcciones interiores.

La uniformidad en perfiles, puntos y perturbaciones de [291] se refiere a elecciones simultáneas dentro de cajas deterministas en un mismo ambiente. No se exige independencia entre los ambientes acoplados de los diferentes elementos de la sucesión.

## La condición restante

Llamamos objetivo B a la condición 2 de [292, §1]. Para retirar la última restricción de las unidades usuales es necesario y suficiente por [292] controlar la diferencia segunda simétrica de $V_M$ en $p_M$, dividida por el cuadrado del radio, con límite 2 para $M\to\infty$ y cualquier radio tendiente a cero. La estimación de [285, (9)] se prueba en el tomo XIII, capítulo 325. El capítulo 326 de ese tomo incluye $k=\lfloor T/\log T\rfloor$. La aplicación interior se verifica en el tomo XVIII, capítulo 360, con la revisión del tomo XX. Las preguntas abiertas y las hipótesis de auditoría en [284] y [292] se refieren al corte histórico.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[DFF]** OSBD a densidad fija, tomo III. Forma y curvatura, versión 1c082de9ff1a19bb. La adaptación de su capítulo 102 se detalla en [284].

* **[DFK]** Auditoría de OSBD a densidad fija. Dictamen, pruebas y segundas lecturas. Las versiones de las implicaciones abstractas y de la referencia se indican en [290, §2]. Las versiones de las pruebas adaptadas figuran en cada capítulo.

* **[Var]** Lectura independiente en `revision_285_variante.md` de la variante de [285] sobre existencia de la varianza a precio fijo, con hipótesis explícita de aproximación por una ley browniana.

## Índice de la demostración

### I. Equilibrio, curvatura y unidades del campo

- [282 · Tránsitos en unidades del eje y escala local](#capitulo-282)
- [283 · Duplicación uniforme de la variación de velocidad](#capitulo-283)
- [284 · Curvatura relativa por perfil en una escala mayor](#capitulo-284)
- [285 · Escala de la semilla y curvatura hasta radios superpolinómicos](#capitulo-285)

### II. Tramos y compacidad en tiempo físico

- [286 · Cotas simultáneas de tramos con reloj variable](#capitulo-286)
- [287 · Puentes simultáneos entre ventanas con escala variable](#capitulo-287)
- [288 · Compacidad del campo con escala de radio finito](#capitulo-288)

### III. Identificación de los límites

- [289 · Leyes límites y equilibrio en las unidades del reloj](#capitulo-289)
- [290 · Identificación del paisaje con reloj a radio finito](#capitulo-290)

### IV. Tres cartas y la normalización absoluta

- [291 · Tres cartas y Tracy–Widom en un régimen superpolinómico](#capitulo-291)
- [292 · Equivalencia entre normalización y curvatura en todos los radios](#capitulo-292)

---

<a id="capitulo-282"></a>

## [282] Tránsitos en unidades del eje y escala local

Trasladamos la franja y la comparación de réplicas de densidad fija. La variación de la velocidad determinará la escala de cada losa. La ley es siempre la ordinaria, a parámetros deterministas.

### 1. Coordenadas y enunciados

Fijamos un intervalo compacto de precios reducidos $p<0$, permitiendo ampliaciones compactas en ese semieje para los precios auxiliares. Para $M$ grande y $Mp$ precio físico escribimos
$$
 \begin{aligned}
 j_p&=v(Mp),\qquad V_M(p)=M(j_p-1),\qquad
              C_M(p)=V_M'(p)=M^2 v'(Mp),\\
 H_i^p(t)&=\frac{h_i(M^2t)-M^2t}{M},\\
 S_p(i,t)&=H_i^p(t)-H_0^p(t)+pi,\qquad m_t=\lfloor C_M(p)t\rfloor,\\
 X_p(t)&=H_{m_t}^p(t)-H_0^p(0)+p m_t-tV_M(p),\\
 Z_p(\pi)&=M^{-1}H(\pi)+p\Delta i-Mj_p t ,
 \end{aligned}                                                     \tag{1}
$$
donde $H(\pi)$ cuenta marcas en la trayectoria de duración física $M^2t$. Así una trayectoria sin marcas tiene puntaje corregido $-Mj_p t$ si es vertical. Los premios se suman al concatenar tramos, con el convenio habitual de una sola asignación de cada marca en el corte. Las velocidades reducidas están en un intervalo compacto positivo por [208] y [271]. Por [278]–[279], uniformemente en la ampliación y a cada orden $q\ge1$ fijo,
$$
 \left\|\max_{|i|\le n}|S_p(i,t)|\right\|_q\le C_q\sqrt n,\qquad
     \|X_p(t)\|_q\le C_q\sqrt{1+t},\qquad \mathbb E X_p(t)=0 .      \tag{2}
$$
En efecto el parámetro de [279] es $M_p=M/\sqrt{C_M(p)}\asymp M$, los incrementos espaciales a derecha e izquierda del ancla se obtienen por traslación y la cota temporal centrada sólo cuesta $C_q\sqrt{1+M^2t}/M$. En (2) se permite trasladar la referencia de las filas.

Sea $U_p(T)=1+\sup_{0\le t\le T}\mathbb E|X_p(t)|$. Para $0<h\le1$ con $[p-h,p+h]$ en el compacto ampliado y $w_h(p)=C_M(p+h)-C_M(p-h)$ se cumple
$$
   \boxed{\displaystyle \sup_{|z-p|\le h/2} U_z(T)
        \le C\big(h^{-1}+hT w_h(p)\big).}                          \tag{3}
$$
Sean $B=h^{-1}$, $R=B^2$ y $t\le T$ con $T w_h(p)\le R$. Para $|z-p|\le h/4$, $y$ determinista y todo $q\ge1$ fijo,
$$
 \begin{aligned}
 \|X_z(t)\|_q+
     \left\|\max_{\pi:\,\pi(t)=y} Z_z(\pi)\right\|_q &\le C_q B,\\
 \Pr\{\exists\pi\text{ óptima de equilibrio a }(y,t):
    \sup_{0\le u\le t}|\pi(t-u)-y+C_M(z)u|>aR\}&\le C_q a^{-q},
                   \qquad a\ge1 .                                 
 \end{aligned} \tag{4}
$$
En el primer renglón el origen del segundo máximo es libre. En el segundo se incluyen ambos lados de cada marca y todos los empates. Las constantes y el umbral de $M$ pueden depender de los compactos y del orden pedido, sin depender de $h,T,t$.

Adaptamos los capítulos de la auditoría de densidad fija `18_franja.md`, f982a5dbf48a4990, y `19_replicas.md`, fc1d77cac1e6a640, con segunda lectura de la franja [DFK], 7f3cfec2d04189d7, consultados el 14 de diciembre. Las identidades de (Masa) y (Martingala) se usan de 04, versión y revisión en [268]. El cálculo no usa curvatura puntual ni la identificación del paisaje. La sustracción de $M^2t$ en (1) exige vigilar las subidas de la martingala y la inversión de los cobros.

### 2. Una franja con un extremo temporal fijo

En una franja determinista $|i-b-c'u|\le R_0$, $0\le u\le T$, $R_0\ge1$, $0\le c'\le M^2$, consideremos el supremo positivo $P$ de $Z_p$ sobre todos los tramos con época final $T$ e inicial libre. Ambas filas son libres. También se admite fijar en cambio la época inicial en cero y dejar libre la final. Entonces
$$
           \Pr\{P>a(U_p(T)+\sqrt{R_0})\}\le C e^{-d a},\quad a\ge0. \tag{5}
$$
El vacío da cero al tomar la parte positiva.

Para toda lista real $A$ de soporte finito no vacío, completada por $-\infty$, sea
$$
          F_p(A)=\mathbb E\max_i\{A_i+H_i^p(0)\},\qquad H_0^p(0)=0 .
$$
En la lectura inversa, al pasar la marca en $i$ se propaga la lista sumando $1/M$ a la entrada $i$ y llevando su valor aumentado al máximo en $i-1$. No se resta el tiempo en la lista. Si $A_s$ es la lista propagada sin recortes por $M^2s$ unidades físicas, por (Masa)
$$
                  F_p(A_s)-F_p(A)-M j_p s
$$
es una martingala. Cada aumento de $F_p$ es a lo sumo $j_p/M$, pues la suma de las medias de respuestas es $j_p$ en unidades físicas y cada término es no negativo. El cambio de reloj da tasa $M^2$ por fila en estas unidades. A horizonte finito el cono y los momentos de los incrementos dan integrabilidad, o se usa directamente (Martingala) para la lista $M A$, dividiendo por $M$.

Si la lista inicial o de reinicio tiene diámetro de soporte $\le 2R_0+6$, para $s\le T$ la primera norma de la martingala está acotada por
$$
     \mathbb E\max_{i:A_i>-\infty}
         |H_i^p(s)-H_{i-m_s}^p(0)+pm_s-s V_M(p)|
            \le C(U_p(T)+\sqrt{R_0}).
$$
En efecto, dados los relojes, se promedia el máximo contra una entrada de equilibrio independiente. El máximo de $A_i+H_{i-m_s}^p(0)$ tiene media $F_p(A)+pm_s$. Restamos y usamos Jensen. En el último miembro basta una referencia determinista del soporte y las dos oscilaciones de (2).

Restringimos la propagación a la franja ampliada en dos filas. Iniciamos con $A_i=pi$ en la sección final. Al salir un sitio lo eliminamos y toda incorporación se inicializa en $-\infty$. Se toman las secciones por la derecha en tiempo inverso. Los cortes deterministas de cambio de sección no contienen marcas casi seguramente. Con $\widehat A_s$ la lista recortada, por Jensen la variable
$$
        F_p(\widehat A_s)-Mj_p s
           \ge\max_i(\widehat A_s(i)-pi)-Mj_p s
$$
domina el supremo a esa duración en la franja original. Si la lista pierde todo el soporte se termina. El valor inicial es $\le C\sqrt{R_0}$ por (2) tras sustraer la altura corregida en una fila fija de la sección, de media cero. Una subida sobre el nivel de una parada con lista viable está dominada por la de la martingala reiniciada sin restricciones desde la lista de esa parada. Por Markov fuerte, el primer momento anterior y la desigualdad maximal de Doob, condicionalmente la probabilidad de subir $2C(U_p(T)+\sqrt{R_0})$ es $\le1/2$. Cada exceso al cruzar ese nivel cuesta a lo sumo $j_p/M\le C$ por el control de los saltos. Iterando las primeras subidas se obtiene (5). Esto no introduce un factor por la cantidad de marcas de la losa.

Para el extremo inicial fijo, se invierte la lista de cobros reflejando las filas. Una estancia entre cobros consecutivos se asigna en la inversión a la fila del siguiente cobro en el orden original, que difiere de la anterior en a lo sumo una fila. Se admiten las modificaciones de los extremos por una fila, como en (Oscilación) de 04 y en [268]. En particular en orden invertido se puede comenzar en la fila del último cobro y terminar en la del primero, con cambio de desplazamiento de a lo sumo una fila. Una trayectoria sin cobros se invierte verticalmente. El precio perdido tras la división es $\le |p|$, las marcas adicionales por estancia sólo aumentan el premio, y el término $Mj_p t$ es idéntico. Se amplía la franja en dos filas para la reflexión. Los límites laterales en los instantes de marcas se permiten aproximando desde el lado que incluya la marca, con el margen de la franja y a $M$ fijo antes del límite en la época. Esto completa (5).

### 3. Radio provisional y réplicas

Tomamos primero
$$
 b=h^{-1}+hT w_h(p),\qquad
 U=\max(b,U_{p-h}(T),U_p(T),U_{p+h}(T)),\qquad D=U/h.
$$
Se tiene $\sqrt D\le U$, $D\ge T w_h(p)$. Miramos una losa de duración $t\le T$ hacia $y$, con la entrada espacial relativa a la fila $y-m_t$,
$$
                  S(i)=H_i^p(0)-H_{y-m_t}^p(0)+p(i-y+m_t).
$$
El máximo $X$ de $Z_p+S$ tiene la ley de $X_p(t)$. Para $a\ge1$, el suceso de que una trayectoria tenga desvío desde la punta al menos $C_0a D$ y puntaje $Z_p+S\ge-aU$ cuesta $\le C_q a^{-q}$ para cualquier $q$ fijo. En efecto para desvío máximo entre $lD$ y $2lD$ cortamos en un instante de máximo, admitiendo cualquiera de los lados de una marca. La desviación del avance del sufijo respecto del avance característico es al menos $lD$ en módulo. Al usar precio $p\pm h$ según su signo, el descuento en su premio a precio $p$ es al menos
$$
                       hlD-hT w_h(p)\ge(l-1)U,
$$
por convexidad de $V_M$. Los máximos positivos en el prefijo y el sufijo, con las dos elecciones posibles, se pagan con (5) en la franja ligada a $y$ de radio $2lD$ en unidades $\le C\sqrt l\,U$. La entrada en esa franja cuesta en norma $q$ a lo sumo $C_q\sqrt l\,U$ por (2). Con $l=C_0a2^k$, $C_0\ge8$, para la ocurrencia se debe alcanzar $lU/8$ en alguno de esos términos. Sumamos en $k\ge0$ usando orden de momento suficientemente alto. Incluyendo también la banda central se obtiene $\Pr(X>aU)\le C_q a^{-q}$. Las dos conclusiones sin entrada valen con $Ce^{-d\sqrt a}$ por (5).

Sea $W_y(a)$ el máximo de $Z_p$ a duración completa restringido al desvío $\le C_0aD$, con $-\infty$ en el vacío. Por la cota de primera norma de $X$ y la de salida, existe un óptimo de equilibrio en esa franja con $X\ge-aU/4$ salvo costo $C/a$. Por (2), salvo el mismo costo podemos retirar la entrada con pérdida $\le aU/4$. Resulta $\Pr(W_y(a)<-aU/2)\le C/a$.

Elegimos $k>q$ destinos, incluido $y$, a pasos $\lceil4 C_0 aD\rceil$. Las listas de relojes de las franjas deterministas son disjuntas con margen, luego los máximos restringidos son independientes e idénticos. En un solo equilibrio las diferencias de los tránsitos entre esos destinos son diferencias de incrementos centrados en los dos cortes, de norma $l$ a lo sumo $C_{k,l}\sqrt{aD}$. También se controlan así las entradas en las franjas. Salvo costo $C_q a^{-q}$, cada una de estas cantidades es $\le aU/8$ en módulo por Markov a orden alto. Si $X<-aU$, al ensayar en ese mismo equilibrio los caminos restringidos, los $k$ máximos satisfacen $W<-aU/2$, a costo $\le(C/a)^k$. Se obtiene $\Pr(X<-aU)\le C_q a^{-q}$. Volviendo al costo del déficit de $W_y(a)$, se puede pues usar $C_q a^{-q}$ en lugar de $C/a$. Integrando las dos colas, el tránsito y el máximo afín libre tienen norma $q$ a lo sumo $C_q U$. La cota de salida y la de déficit del tránsito dominan conjuntamente el fallo de confinamiento para todos los óptimos.

### 4. Cerrar el radio

En dos de esas franjas truncamos los máximos restringidos al intervalo $[-aU,aU]$, eligiendo el piso en el vacío, y los llamamos $V_1,V_2$. Con $X_1,X_2$ los tránsitos correspondientes,
$$
     \mathbb E|X_i-V_i|\le C\sqrt{aD}+C_q a^{-q}U,\qquad
     \mathbb E|X_1-X_2|\le C\sqrt{aD}.
$$
Para el primer costo se truncan ambos en el mismo intervalo. Si algún óptimo está dentro de la franja, la diferencia se acota por la oscilación centrada de entrada, y en el resto basta $2aU$ con las cotas a orden alto. Retiramos luego el truncamiento de $X_i$ por sus momentos. Por centrado, independencia de $V_1,V_2$ y Jensen,
$$
  \mathbb E|X_1|\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-V_2|
                       \le C\sqrt{a U/h}+C_q a^{-q}U.
$$
Fijando $a$ grande y absorbiendo una fracción pequeña de $U$ a costa de $C/h$ resulta
$$
             U_p(T)\le C b+\tfrac14
                       \max\{U_{p-h}(T),U_{p+h}(T)\}.
$$
La unidad en $U_p$ se absorbe en $b$. Desde $|z-p|\le h/2$ iteramos hacia el vecino de mayor costo tomando siempre como paso la mitad de la distancia al borde de $[p-h,p+h]$. En la iteración $k$ el paso es $\ge2^{-k-2}h$ y la variación de velocidad no supera $w_h(p)$. Se suma $C\sum_{k\ge0}4^{-k}(2^k/h+hT w_h(p))$. El resto tiende a cero por (2) a $T$ fijo. Esto prueba (3). Para (4) repetimos §3 centrado en $z$ con paso $h/4$. Por (3) las unidades $U,D$ resultantes son a lo sumo $CB,CR$, respectivamente. Los factores fijos se absorben en las constantes. $\square$

---

<a id="capitulo-283"></a>

## [283] Duplicación uniforme de la variación de velocidad

Se obtiene una comparación entre todos los radios de precio en las unidades de [282]. La oscilación inferior proviene de la ley browniana de [279], disponible aun cuando el radio sea menor que toda potencia de $M^{-1}$.

### 1. Resultado

Sea $p$ en un compacto del semieje negativo y $M$ grande. Con $C_M,V_M,w_h$ de [282], hay $h_0>0$ y constantes comunes tales que
$$
                     w_{2h}(p)\le C w_h(p),\qquad 0<h\le h_0.       \tag{1}
$$
En particular existen $0<\alpha<1<\beta$ con
$$
          d(H/h)^\alpha\le \frac{w_H(p)}{w_h(p)}
                         \le C(H/h)^\beta,\qquad 0<h\le H\le h_0. \tag{2}
$$
Se deduce $|C_M(p+h)-C_M(p)|\le C h^\alpha$ en esos pasos. Los óptimos, los máximos y los precios se calculan con la regla de [282, (1)]. Se usan siempre ampliaciones compactas dentro de $p<0$.

Seguimos los capítulos de la auditoría de densidad fija `20_inmovilidad.md`, 66f91f32d30bd314, y `21_duplicacion.md`, c5bc3bcceeb6fc60, cotejados el 14 de diciembre con la segunda lectura de la losa corta [DFK], 75b18cfcaf7b01ff. Los cambios de insumos son [282] y la comparación espacial que se precisa abajo. Para (2) usamos la prueba de (Radios) de `22_escalas.md`, c4a38a55157ccb45, también en III.85 de la versión indicada en [254], revisión de esa ruta [DFK], 29c2f67f02fa273d. No se usa una estimación del perfil a precio físico fijo al tender $t$ a infinito.

### 2. Horizonte corto en la escala de velocidad

Basta trabajar con sucesiones $M\to\infty$, $h\downarrow0$ y $p$ en el compacto. Si no existieran umbrales y constante comunes para (1), se podría exigir simultáneamente $M\ge i$, $h\le 1/i$ y cociente $>i$ para cada entero $i$ grande. Sea
$$
    B=1/h,\quad R=B^2,\quad c'=C_M(p),\quad m=\lfloor c'T\rfloor ,
    \qquad T>0,\qquad T w_h(p)/R\longrightarrow0 .                 \tag{3}
$$
En esta prueba $T$ es una duración en unidades reducidas. Para cada entero $N$ fijo [282, (4)] es aplicable hasta $NT$ desde cierto índice, con las mismas constantes para todos los $N$. Por [279] y $M_p/M=1/\sqrt{C_M(p)}$ acotado en ambos sentidos se tiene, para $S_p(x)=S_p(x,0)$ de [282] y $x$ entero de cualquier signo,
$$
 \mathbb E S_p(x)^+\ge d\sqrt{|x|}-C,\qquad
 \liminf \Pr\{S_p(x)>L B\}>0
        \quad\text{si } |x|/R\to a\in(0,\infty),\ L\text{ fijo}.  \tag{4}
$$
Para ver la uniformidad basta tomar $|x|,M\to\infty$ y extraer límites positivos del factor $M_p/M$. En cada caso se obtiene un normal de varianza positiva tras dividir por $\sqrt{|x|}$. La primera media pasa por [279, (2)], y para $|x|$ acotado se elige $C$ suficientemente grande. Estos límites no requieren una convergencia en común de dos entradas.

Para $\delta,\epsilon>0$ fijos, con probabilidad tendiente a uno existe una trayectoria de duración $T$ desde algún origen a una fila de distancia $\le\delta R$ de $m$, con $Z_p\ge-\epsilon B$. Supongamos en cambio una probabilidad de ausencia $\ge b>0$ en una subsucesión. En $N$ losas consecutivas, con probabilidad $\ge9/10$ hay una trayectoria de duración $NT$ que se mantiene en $|i(u)-c'u|\le D R$ y tiene $Z_p\ge-D B$, para $D$ grande independiente de $N$. En efecto se elige un óptimo de equilibrio hacia $\lfloor c'NT\rfloor$, se usa [282, (4)] y se retira la entrada por [282, (2)] en el radio ya fijado. Por [282, (3), (5)], con probabilidad $\ge9/10$ todos los prefijos desde cero y sufijos hasta $NT$ en esa franja tienen puntaje $\le D' B$, con $D'$ también independiente de $N$.

Cubrimos la sección final de cada losa por $k=k(D,\delta)$ traslaciones enteras de la celda. Cada ausencia es decreciente al añadir marcas, pues los cobros adicionales nunca perjudican a un camino. La asociación de los procesos de Poisson, primero limitando las filas y después abriendo el dominio, da probabilidad $\ge b^k$ para la ausencia en toda la sección. Los ensayos en losas distintas son independientes. Tomamos un entero $l$ con $l\epsilon>D+2D'$, luego $N$ fijo suficientemente grande para que la probabilidad de $l$ ausencias consecutivas sea mayor que $1/2$. En ese bloque el camino largo tendría puntaje menor que $-l\epsilon B$ y el resto a lo sumo $2D'B$, contradicción en un evento de probabilidad positiva. 

### 3. La conexión barata no se traslada

Por diagonalización tomamos $\delta=\epsilon=\delta_i\to0$, con $i$ el índice de la sucesión, en la conclusión anterior. En éxito elegimos un camino con una regla medible que se traslade al mover la celda junto con su referencia. Sirve ordenar los orígenes por distancia a cero y por índice y luego desempatar por palabras en el cono finito hacia la lista. Denotamos por $D_i$ su origen, tomando cero en el fallo. Afirmamos que $D_i/R\to0$ en probabilidad.

En $k$ losas, con $k$ arbitrario fijo, partimos desde el centro $x_k=km$. Buscamos hacia atrás en cada losa con centro final $x_l$ y tomamos el origen elegido como siguiente centro, con el desplazamiento por defecto $m$ en el fallo. Entonces
$$
             x_{l-1}=x_l-m+D_{i,l},\qquad x_0=\sum_{l=1}^k D_{i,l}
$$
con $D_{i,l}$ independientes de ley $D_i$, también independientes en conjunto de la entrada inicial. En efecto $x_l$ queda fijado por el futuro de la losa y la regla de búsqueda se traslada.

Sea $X^{(k)}$ el tránsito de equilibrio de $0$ a $km$ en duración $kT$, centrado a precio $p$ como en [282, (1)]. En el éxito de las $k$ búsquedas,
$$
             X^{(k)}\ge S_p(x_0)-k\delta_i B-\sum_{l=1}^k O_l,
$$
donde $O_l$ es la oscilación espacial de la altura corregida en radio $\delta_i R+1$ en torno a $x_l$ a tiempo $lT$. Usamos la desigualdad de evolución en cada losa y al final de ella pasamos de la llegada al centro usando el perfil real. Por independencia del centro respecto del perfil en el corte y [282, (2)] se tiene $\mathbb E O_l\le C(\sqrt{\delta_i}B+1)$. Además $\|X^{(k)}\|_2\le C(B+\sqrt k)$ por [282, (4)] con la corrección espacial en a lo sumo $k$ filas por redondeo. Tomamos partes positivas con el indicador del éxito y aplicamos (4) condicionalmente en las losas. Resulta
$$
             \limsup_i \mathbb E\big[\sqrt{|x_0|/R}
                       {\bf1}_{\{\text{éxito}\}}\big]\le C
$$
independiente de $k$. Para $k=1$ se obtiene ajuste de $D_i/R$, pues el fallo tiende a cero. En todo límite $D$ se tiene $\mathbb E\sqrt{|D_1+\cdots+D_k|}\le C$ para copias independientes, por truncación acotada y el paso al límite de las leyes producto a $k$ fijo. Por tanto sus sumas son ajustadas y sus funciones características $\phi(u)^k$ son equicontinuas en cero. Esto obliga a $|\phi|=1$ en un entorno de cero, luego $D$ es constante, por ejemplo usando dos frecuencias de razón irracional. El ajuste de las sumas obliga a $D=0$.

### 4. Barreras y cruces

Para cualquier $|z-p|\le h/4$ se tiene $\mathbb E|X_z(T)|=o(B)$. En efecto, la trayectoria de §3 tiene $\Delta i=c'T+o_{\mathbb P}(R)$ y $Z_p\ge-\delta_i B$ en el éxito. Por (3),
$$
 Z_z=Z_p+(z-p)(\Delta i-c'T)-T(V_M(z)-V_M(p)-(z-p)c')
                              \ge-o_{\mathbb P}(B).
$$
Sus extremos distan $o_{\mathbb P}(R)$ de cero y de $\lfloor C_M(z)T\rfloor$, respectivamente. Por [282, (2)] en radios deterministas $\eta R+2$, enviando después $\eta$ a cero, el costo de probar ese camino con el equilibrio de precio $z$ es $o_{\mathbb P}(B)$ en cada punta. La parte negativa de $X_z(T)/B$ tiende a cero en probabilidad y en primera norma por [282, (4)]. Se usa el centrado.

Hacia una celda fija de radio $o(R)$ a tiempo $T$, el máximo positivo de $Z_z$ sobre sufijos de cualquier duración es $o_{\mathbb P}(B)$. Se reinicia la lista de [282, §2] con valores $zi$ en la celda y se propaga sin recorte. Su valor medio inicial es $o(B)$ por (2) de esa nota y la primera norma de la martingala al tiempo final es $\le\mathbb E|X_z(T)|+o(B)$ por la misma comparación con una referencia. Basta Doob en la parte positiva, sin necesitar una cota previa de $U_z(T)$ de orden $o(B)$. Para prefijos desde una celda de ese radio a tiempo cero se usa la inversión con una fila adicional y costo $O(1)$.

En consecuencia existen $\eta_i\to0$ deterministas, $\eta_i R\ge2$, tales que con probabilidad tendiente a uno hay una trayectoria de duración $T$ en la banda $|\pi(u)-c'u|\le\eta_i R$ que cumple
$$
               |Z_p(\text{prefijo})|,\ |Z_p(\text{sufijo})|\le B
                         \quad\text{en todos los cortes}.            \tag{5}
$$
En efecto tomamos las celdas de ambas puntas de §3 con radios deterministas $o(R)$ que las contengan con alta probabilidad. La suma de los dos tramos es $\ge-\delta_i B$ y las cotas anteriores con $z=p$ dan simultáneamente módulos $o_{\mathbb P}(B)$. En el prefijo se aplican además ambas cotas con $z=p\pm h/4$, obteniendo
$$
             (h/4)|\pi(u)-\pi(0)-c'u|\le o_{\mathbb P}(B)+hT w_h(p)
$$
para todo corte. Se toma una envolvente determinista decreciente a cero de las desviaciones divididas por $R$ en probabilidad. La existencia en (5) sólo consulta relojes de esa banda.

Por otra parte, si las dos celdas deterministas de radio $o(R)$ se centran en enteros $a,b$ con $|b-a-c'T|/R\to d_0\in(0,\infty)$, entonces para cualquier $L>0$ fijo
$$
        \Pr\{\exists\pi\text{ de la primera a la segunda}:
                         Z_p(\pi)\ge-LB\}\ \longrightarrow 0.        \tag{6}
$$
Trasladamos para que $b=m$. Una conexión de ese costo da $X_p(T)\ge S_p(a)-LB-o_{\mathbb P}(B)$ por las oscilaciones en las dos celdas. La conexión es independiente del perfil inicial y por (4) la probabilidad de $S_p(a)>(L+1)B$ queda separada de cero. Una probabilidad de conexión no despreciable contradice el límite de $X_p(T)/B$.

### 5. Costo de atravesar muchas barreras

Usamos los centros $a_n=n\lceil R\rceil$ en la entrada y $a_n+m$ en la salida, $n\in\mathbb Z$, con radios $2\eta_i R$. Sea $Y_n$ la parte positiva del máximo de $Z_p/B$ hacia la celda final $n$ en la duración completa, con origen libre. Se tiene para $A\ge1$
$$
 \Pr(Y_n>A)\le C e^{-d\sqrt A}.
$$
También, para cada $L$ fijo, la probabilidad de un camino hacia esa celda con $Z_p\ge-LB$ que salga de $|\pi(u)-a_n-c'u|\le A R$ es $\le C_L e^{-d_L\sqrt A}$. Para desvío entre $sR$ y $2sR$ el sufijo desde un máximo desvío permite descontar al menos $(s-2)B/4-hT w_h$ usando $p\pm h/4$. Cada uno de los tres máximos de tramos de [282, §3] tiene cola exponencial en unidades $C\sqrt s\,B$ por [282, (3), (5)]. Se suma en anillos $s=2^k A$, pagando con una constante los $A$ acotados según $L$. Para $Y_n$ se añade la banda central $AR$. No se unió sobre las filas de la celda.

Para $\sigma=\pm1$ y $l\ge0$, sean $n=\sigma(2l+1)$, $n'=\sigma(2l+2)$. Sea $G_l^\sigma$ el indicador de que existen barreras (5) trasladadas en ambos centros y no hay conexión con $Z_p\ge-LB$ de la celda inicial $n'$ a la final $n$. Con $L$ fijo su media tiende a uno uniformemente en los pares por (5)–(6). Tomamos
$$
                     V_l^\sigma=Y_n+Y_{n'}+4-LG_l^\sigma .
$$
Con $L$ suficientemente grande fijo tenemos $\mathbb E V_l^\sigma\le-40$ desde cierto índice.

La suma centrada $D_k^\sigma$ de los $V_l^\sigma$ para $0\le l<k$ tiene norma $q$ a lo sumo $C_{L,q}\sqrt k$ para todo $q\ge2$ fijo. Para verlo, recortamos cada variable a los caminos en la unión de sus dos bandas de radio $AR$, $A\ge4$. Las barreras no cambian y el costo de modificar los máximos positivos o la conexión es $\le C_L e^{-d_L\sqrt A}$ por los desvíos anteriores. Por Hölder y las colas de $Y_n$, el error en norma $q$ es $\le C_{L,q}e^{-d_{L,q}\sqrt A}$. Las versiones recortadas son independientes dentro de cada clase módulo $\lceil4A+8\rceil$ por disjunción de regiones. En una clase con $k_0$ términos centrados de norma $2j$ a lo sumo $b_0$, $2j$ par $\ge q$, la norma de la suma es $\le C_j\sqrt{k_0}\,b_0$, pues sólo contribuyen productos con cada índice al menos dos veces. Aplicamos esto primero en $A=4$ y después a diferencias de recortes consecutivos en la sucesión diádica, con clases correspondientes al radio mayor y centrando en cada paso. Se paga un factor $\le C A$ por las clases y un error de norma exponencial en $\sqrt A$ por diferencia. Sumamos y pasamos al límite a $k$ fijo.

Para un camino hacia $m$ desde $x$ tomamos $\sigma$ con el signo de $x$ y
$$
        k=\max\left(0,\left\lfloor\frac{|x|/\lceil R\rceil-1}2
                                                    \right\rfloor\right).
$$
En $x=0$ se usa $k=0$. Simultáneamente para todos los caminos,
$$
                       Z_p/B\le Y_0+\sum_{l<k} V_l^\sigma .
$$
En efecto conservamos sólo los pares buenos y elegimos sus barreras. Están estrictamente ordenadas. El camino empieza por fuera de todas ellas y termina del otro lado. Encontramos las barreras de la más lejana a la más cercana, pasando por coincidencias de fila gracias a los saltos unitarios. En la coincidencia por salto se elige el corte después de la marca, asignada al primer tramo. Al completar cada tramo entre encuentros con el prefijo de la primera barrera y el sufijo de la segunda se pierden a lo sumo dos unidades de $B$. Dentro de un par se paga así $2-L$ y entre dos pares $2+Y_j$ con $j$ el índice de llegada. Al principio y al final se agrega un solo complemento y se paga $1+Y_j$ y $1+Y_0$, respectivamente. Las $Y_j$ se usan a lo sumo una vez y el costo fijo es cuatro por par conservado. Si no hay pares basta $Y_0$. Los sumandos omitidos son no negativos. Sólo se probaron cotas en celdas deterministas.

Sea $F=Y_0+\sum_{\sigma=\pm1}\sum_{k\ge1}(D_k^\sigma-10k)^+$, donde la suma en $\sigma$ recorre ambos signos. Su media es acotada por la norma anterior a orden $q>4$, que da $O_q(k^{1-q/2})$ por sumando. Así $Z_p/B\le F-30k\le F+36-6|x|/R$ pues $|x|/R\le4k+6$.

### 6. Duplicar

Ensayamos el equilibrio de precio $z=p\pm3h$. Por [282, (2)],
$$
              \mathbb E\sup_{x\in\mathbb Z}\{S_z(x)/B-|x|/R\}\le C .
$$
Basta el radio $R$ y las coronas de radio $2^lR$ donde el exceso positivo cuesta $C_q2^{l(1-q/2)}$ por el máximo a orden $q>2$. Por la media exacta de equilibrio hacia $m$ y el descuento anterior,
$$
       T(V_M(z)-V_M(p))-(z-p)m
       =\mathbb E\max_{x,\pi:x\to m}
             \{S_z(x)+Z_p(\pi)-(z-p)x\}\le C B .
$$
La perturbación cuesta $3|x|/R$ en unidades de $B$. Sumando ambos signos,
$$
                        hT w_{2h}(p)\le T\int_0^{3h} w_u(p)\,du
                                          \le 2 C B .
$$
Si el cociente de (1) divergiera elegiríamos $T=R/\sqrt{w_h(p)w_{2h}(p)}$. Ambas variaciones son positivas por [271]. Se cumpliría (3) mientras $hT w_{2h}(p)/B$ divergiría. Esto prueba (1).

Para la medida $dC_M$, dos intervalos adyacentes de igual longitud suficientemente chica tienen masas comparables por dos usos de (1) en un compacto ampliado, pues se puede cubrir cada uno desde el centro del otro cuadruplicando el radio. Aplicando esto a cada mitad del intervalo central y la mitad exterior contigua, $w_{2h}\ge (1+d)w_h$ para $d>0$ común. La iteración diádica y la monotonía dan (2), tomando $\alpha$ menor y $\beta$ mayor si hace falta. Se usa finalmente que $w_{h_0}$ está acotado y separado de cero por [271]. $\square$

---

<a id="capitulo-284"></a>

## [284] Curvatura relativa por perfil en una escala mayor

Comparamos secantes de la velocidad sin conocer el valor puntual de la segunda derivada a precio fijo. En la estimación final queda separado un término que aún no se puede sumar sobre todos los radios.

### 1. Estimación de curvatura local

En las unidades de [282] sea $p$ en un compacto de precios negativos. Escribimos
$$
 D_h(p)=\frac{V_M(p+h)+V_M(p-h)-2V_M(p)}{h^2}>0 .
$$
Con constantes comunes existen $d>0$, $M_0,h_0>0$ tales que para $M\ge M_0$, $0<h\le h_0$ se cumple
$$
 \begin{aligned}
 E(M,h)&=\exp(-d\sqrt{\log(2+1/h)})
                 +\exp(-d\log M/\log\log M),\\
 \sup_{|s|\le 2h}|C_M(p+s)-C_M(p)-sD_h(p)|
          &\le C hD_h(p)\, E(M,h),\\
 \sup_{h/2\le s\le h}|\log D_s(p)-\log D_h(p)|
          &\le C E(M,h).
 \end{aligned}                                                     \tag{1}
$$
En particular para cualquier sucesión $M\to\infty,h\downarrow0$, a todo $K$ fijo uniformemente en $|u|\le K$,
$$
 \begin{aligned}
 \frac{C_M(p+uh)-C_M(p)}{hD_h(p)}&=u+O_K(E(M,h)),\\
 \frac{V_M(p+uh)-V_M(p)-uh C_M(p)}{h^2D_h(p)}
                                       &=u^2/2+O_K(E(M,h)).
 \end{aligned}                                                     \tag{2}
$$
La curvatura local $D_h(p)$ puede depender del radio. Para llegar a $D_h(p)\sim 2/|p|^3$ en toda sucesión no alcanza en principio (1).

El argumento adapta el máximo suavizado y la medida positiva de curvatura del tomo III de densidad fija [DFF], cap. 102 §§1–4, SHA-256 abreviado 1c082de9ff1a19bb, con dictamen de la edición [DFF] ccadfc8c44ba228a, lectura del 14 de diciembre. Sigue abierta la auditoría integral de esa línea. La comparación se demuestra aquí desde [279], [282] y [283], sin usar el teorema de dicho capítulo ni su insumo (PerfilLibre).

### 2. Escala auxiliar y media exacta

Usamos las constantes $\alpha,\beta$ de [283, (2)] en un compacto algo mayor. Primero tomamos un parámetro $\rho$ pequeño con $h^{1/4}\le\rho$. Sean
$$
  n=\lfloor \rho^2/h^2\rfloor,\quad B=\sqrt n,\quad H=1/B,\quad
  T=n/w_H(p),\quad c'=C_M(p),\quad m=\lfloor c'T\rfloor,
                  \quad L=\lceil\rho^{-1/4}\rceil .
$$
Así $\rho/2\le h/H\le\rho$ para $h$ suficientemente pequeño. Tomamos $z$ con $|z|\le1/4$. En la duración reducida $T$ hacia $m$ sea $A_i$ el máximo de $Z_p$ desde la fila $i$ a tiempo cero, dividido por $B$, conservando $-\infty$ en falta de acceso. Sea $S_{p+Hz}$ la entrada de ese precio en las unidades de [282], independiente del futuro. Ponemos
$$
  Q(z)=\frac{V_M(p+Hz)-V_M(p)-c' H z}{H w_H(p)},\qquad
  X(z)=\max_i\{A_i+B^{-1}S_{p+Hz}(i,0)-zi/n\}.
$$
Entonces
$$
                   Q(z)=\mathbb E X(z)+z(m-c'T)/n .                \tag{3}
$$
La media de la altura con precio $p+Hz$ anclada en cero es $TV_M(p+Hz)-(p+Hz)m$ en el destino. Al corregir por $pm-TV_M(p)$ y dividir por $B$ se obtiene (3).

Se tiene $|m-C_M(p+Hz)T|\le n+1$ y $0\le Q(z)\le1$. Por [282, (2), (4)], $\|X(z)\|_q\le C_q$ para cada $q$ fijo. Por la misma nota todo origen óptimo pertenece a $|i|\le nL$ salvo fallo de probabilidad $C_q L^{-q}$, eligiendo $L$ suficientemente grande. Las constantes son comunes en $z$ y las leyes pueden tomarse por separado para cada $z$.

### 3. Reemplazo del perfil

Para un perfil $U$ sobre $[-L,L]$ sea
$$
            F(U)=\max\{-L,\max_{|i|\le nL}(A_i+U(i/n))\}.
$$
Denotemos por $\mathcal B$ el movimiento browniano bilateral estándar anclado en cero. Suponemos para este paso que, para algún $\gamma$ entre dos constantes positivas fijas, uniforme en $|z|\le1/4$,
$$
 W_1\!\left(\mathcal L\!\left(\frac{S_{p+Hz}(nL\,\cdot,0)}{\sqrt{nL}}\right),
                          \mathcal L(\gamma\mathcal B)\right)
                             \le C\rho^{\beta+8}                    \tag{4}
$$
en $[-1,1]$, con interpolación y norma uniforme. El mismo factor $\gamma$ se usa para todos los $z$ en esa caja. Es admisible que dependa de $M,p,h,\rho$.

Entonces para $f(z)=\mathbb E F(\gamma\mathcal B-z\,\mathrm{id})$ con el browniano independiente de la losa,
$$
                 \sup_{|z|\le1/4}|Q(z)-f(z)|\le C\rho^{\beta+5}    \tag{5}
$$
si $n^{-1}\le C\rho^{\beta+5}$. En efecto al recortar y poner el piso, sólo se paga en los fallos de confinamiento o $X(z)<-L$, a lo sumo $|X(z)|+L$ en ambos casos. Por las normas y las probabilidades de §2 el costo medio es $\le C_q L^{-q}$ para cualquier orden fijo, aumentando el solicitado en §2. Pedimos uno mayor que $4(\beta+5)$. Para cambiar la entrada se acopla por (4) independientemente de los relojes futuros. La función $F$ es 1-Lipschitz y la dilatación de $[-1,1]$ a $[-L,L]$ cuesta $\sqrt L$ por cambio de escala. La media de $F$ es finita, por [282, (4)] para el máximo afín y la primera norma del supremo del browniano. Con el redondeo de (3) concluimos (5).

### 4. Relación entre secantes y control del gradiente

Descomponemos $Z=\gamma\mathcal B$ en $Z(u)=Z_0(u)+uN$, con $N=(Z(L)-Z(-L))/(2L)$. Es normal centrada de varianza $\gamma^2/(2L)=1/V$. Se tiene $\operatorname{Cov}(Z(u),N)=u/V$, luego $Z_0$ y $N$ son independientes. La función $\phi(z)=\mathbb E F(Z_0-z\,\mathrm{id})$ es convexa y $L$-Lipschitz en la recta, como media de máximos de formas afines con pendientes en $[-L,L]$. Su derivada segunda en distribuciones es una medida positiva $\mu$ de masa $\le 2L$. Por convolución,
$$
                 f''(z)=\int\sqrt{V/(2\pi)}
                          \exp(-V(z-u)^2/2)\,\mu(du).
$$
La igualdad se puede leer puntualmente por suavidad. Para $|u|\le L$, $|z|\le4\rho$, el cociente de las densidades en $z-u$ y $-u$ queda entre $\exp(\pm C L^2\rho)$. La contribución exterior cuesta $\le C L^{3/2}\exp(-d_1 L^3)$. Con $a=f''(0)\ge0$ se obtiene
$$
     \sup_{|z|\le4\rho}|f''(z)-a|
          \le C\rho^{1/2}a+C\exp(-d_2 L^3).                        \tag{6}
$$

Escribimos $\Delta_b Q=(Q(b)+Q(-b)-2Q(0))/b^2$. Para $\rho/4\le b\le\rho$,
$$
 \Delta_b Q=\frac H{w_H(p)}D_{Hb}(p)
            =\frac{\int_0^{Hb}w_u(p)\,du}{H b^2 w_H(p)}
            \ge d_3 \rho^{\beta-1}
$$
por [283, (2)] sobre la mitad superior del intervalo. Por (5) y (6), usando el promedio triangular de $f''$,
$$
                  |\Delta_b Q-a|\le C\rho^{1/2}a+C\rho^{\beta+3}.
$$
Con $\rho$ suficientemente pequeño se deduce $a\ge d_4\rho^{\beta-1}$ y $\Delta_b Q=a(1+O(\rho^{1/2}))$. Esto da la comparación logarítmica de los radios entre $h/2$ y $h$ con costo $C\rho^{1/2}$.

Para $|z|\le2\rho$ encerramos $Q'(z)$ por las dos secantes de paso $\rho^{3/2}$. Las de $f$ en la misma posición difieren de $f'(z)$ en $O(\rho^{3/2}a)$ por (6) y cambiar los valores extremos cuesta $O(\rho^{\beta+5-3/2})$ por (5), también $O(\rho^{3/2}a)$. Restando la estimación en cero y usando $Q'(0)=0$ resulta
$$
                 |Q'(z)-a z|\le C\rho^{3/2}a .
$$
Por $Q'(s/H)=(C_M(p+s)-C_M(p))/w_H(p)$ y $a=(H/w_H(p))D_h(p)(1+O(\rho^{1/2}))$ queda la primera comparación de (1) a costo $C\rho^{1/2}$.

### 5. Elección y alcance

Tomamos $\gamma=C_M(p)^{-1/2}$. Por [279, (2)] en su versión bilateral con $M_z=M/\sqrt{C_M(p+Hz)}\asymp M$ y por [283, (2)] para el cambio del coeficiente,
$$
 \begin{aligned}
 \text{miembro izquierdo de (4)}
 &\le C\left\{\exp(-d_5\log M/\log\log M)
         +\exp(-d_5\sqrt{\log(2+nL)})+H^\alpha\right\}.
 \end{aligned}
$$
En efecto con la amplitud de [279] el perfil se divide por $M_z$ y aquí por $M$, por lo que el factor en la ley es $M_z/M$. Usando $n\ge 1/h$ y $H\le\sqrt h$ en nuestro rango, elegimos
$$
 \rho=\left\{\exp(-d_6\log M/\log\log M)
            +\exp(-d_6\sqrt{\log(2+1/h)})\right\}^{1/(\beta+8)}
$$
con $0<d_6<d_5$. Se satisfacen (4), $h^{1/4}\le\rho$, $n^{-1}\le C\rho^{\beta+5}$ y las condiciones de pequeñez, para $M$ grande y $h$ pequeño. Se deduce (1) con $d=d_6/(2\beta+16)$. Para (2) se amplía el paso por un múltiplo diádico fijo que cubra $K$, se usa el segundo control de (1) una cantidad acotada de veces y se integra la estimación en la velocidad.

La demostración de §§2–4 da además el criterio siguiente. Basta (4) a una elección de $\rho$ con $h^{1/4}\le\rho$ suficientemente pequeño y $n^{-1}\le C\rho^{\beta+5}$ para reemplazar $E(M,h)$ por $\rho^{1/2}$ en (1), aunque la amplitud dependa de la escala. En particular un control de perfil con una potencia inversa suficientemente alta de $\log n$ en las escalas restantes daría un costo sumable en la comparación de radios. $\square$

---

<a id="capitulo-285"></a>

## [285] Escala de la semilla y curvatura hasta radios superpolinómicos

Obtenemos el valor de la curvatura media en un intervalo de radios que cubre todas las potencias fijas y más. Para pasos aún menores se conservan el cociente entre escalas vecinas y el límite cuadrático relativo. Utilizamos [282]–[284] a precios $p$ en compactos del semieje negativo con las correspondientes ampliaciones.

### 1. Comparación absoluta en un rango creciente

Para $M$ grande existen $b,d>0$ tales que si $0<h\le1/M$,
$$
 \left|\log\frac{D_h(p)}{2/|p|^3}\right|
    \le C\left(e^{-b\sqrt{\log M}}+
             (1+\log(1/h))e^{-d\log M/\log\log M}\right).            \tag{1}
$$
Por tanto, con $\zeta>0$ suficientemente pequeño y
$$
              R(M)=\exp\big(\zeta\log M/\log\log M\big),
$$
se tiene
$$
       \boxed{\displaystyle
       D_h(p)\sim 2/|p|^3
       \qquad(M\to\infty,\ h\downarrow0,\ \log(1/h)\le R(M)).}       \tag{2}
$$
En particular $R(M)/\log M\to\infty$. La estimación (2) se refiere a una diferencia de valores de $V_M$ y por [284, (2)] también a las secantes de $C_M$ en esa separación. No se ha efectuado el límite en $h$ a $M$ fijo.

En efecto $C_M(p)=p^{-2}+O(M^{-3})$ por [208, (4)–(5)] uniformemente, como en [271, §1]. Por integración en la diferencia simétrica,
$$
         D_h(p)=2/|p|^3+O(h^2+M^{-3}/h)
$$
para $h$ pequeño. Esto basta si $h\ge1/M$. Partiendo de $1/M$ comparamos diádicamente mediante [284, (1)], terminando con un paso entre la mitad y la unidad del radio actual. La cantidad de comparaciones es $O(1+\log(1/h))$ y
$$
    \sum_{j\ge0}\exp(-d\sqrt{\log M+j\log 2})
                                      \le C e^{-b\sqrt{\log M}}
$$
para $0<b<d$ por comparación con una integral. Se obtiene (1), y se toma $\zeta<d$.

### 2. Variación casi lineal y escalas temporales

En todo el régimen, para $\eta>0$ fijo, con $M$ grande y $h_0$ suficientemente pequeño según $\eta$,
$$
  c_\eta(H/h)^{1-\eta}\le w_H(p)/w_h(p)
                \le C_\eta(H/h)^{1+\eta},\qquad 0<h\le H\le h_0 .    \tag{3}
$$
Además para cualquier sucesión $M\to\infty$, $h\downarrow0$, localmente uniforme en $u\in\mathbb R$, $a>0$,
$$
              \frac{w_{a h}(p+uh)}{w_h(p)}\longrightarrow a .       \tag{4}
$$
En efecto, (4) es [284, (2)] evaluada en $u\pm a$ y en $\pm1$, con resta. Aplicamos (4) a $a=2,u=0$ eligiendo umbrales para que el cociente esté entre $2^{1-\eta}$ y $2^{1+\eta}$. Iteramos y usamos monotonía. Se puede fijar de una vez el $h_0$ de [283] y ampliar constantes en el intervalo restante, por la comparación de [283, (2)].

Definimos una escala para cada $p$, con $B_0=1/h_0$ fijo suficientemente grande,
$$
            t_p(B)=\frac{4B^2}{w_{1/B}(p)},\qquad B\ge B_0,\qquad
            B_p(t)=t_p^{-1}(t),\qquad R_p(t)=B_p(t)^2 ,
$$
tomando $B_p(t)=B_0$ antes de $t_p(B_0)$. La inversión es válida por continuidad y monotonía estricta de $t_p$, y $t_p(B_0)$ está acotado por [271]. Entonces para cada $0<\eta<1$, $M$ suficientemente grande según $\eta$ y $1\le s\le t$,
$$
 c_\eta(t/s)^{1/(3+\eta)}\le B_p(t)/B_p(s)
                         \le C_\eta(t/s)^{1/(3-\eta)}.              \tag{5}
$$
En efecto esto es (3) y el cociente de las duraciones, con el principio del intervalo absorbido en las constantes. En particular $B=B_p(t)=t^{1/3+o(1)}$ al divergir $M,t$ a cualquier ritmo. El factor 4 en la definición fija la normalización espacial que usaremos. Para todo $d_0>0$ y $u$ acotado,
$$
              B_{p+u/B}(d_0 t)/B\longrightarrow d_0^{1/3}          \tag{6}
$$
uniformemente en compactos de $d_0>0$ y en $u$ acotado. Para verlo, $t_{p+u/B}(aB)/t\to a^3$ por (4) para todo $a>0$ fijo, uniformemente en esos precios. Se encierra la inversa por monotonía en una malla finita de $a$.

Por [284, (2)], con $t\to\infty,M\to\infty$, y $B=B_p(t)$,
$$
 \begin{aligned}
         \frac{B^3}t &=\frac{D_{1/B}(p)}2(1+o(1)),\\
  \frac{t}{2 B^2}\big(C_M(p+u/B)-C_M(p)\big)&=u+o(1),\\
  \frac{t}B\big(V_M(p+u/B)-V_M(p)-u C_M(p)/B\big)&=u^2+o(1).
 \end{aligned}                                                     \tag{7}
$$
Todas las afirmaciones con $u$ valen en compactos. En particular para $p=p_M=r(M^{-2})/M\to-1$ tenemos $C_M(p_M)=1$ y
$$
         B_{p_M}(t)\sim t^{1/3}\qquad\text{si }\log t\le R(M).      \tag{8}
$$
Basta (5), que garantiza $\log B\le R(M)$, y (2). El supuesto en (8) permite $t$ mayor que cualquier potencia fija de $M$. Por ejemplo admite $\log t=(\log M)^A$ para cada $A>1$ fijo. Todavía no abarca $\log t$ del orden de $M^2$.

### 3. Un criterio para las escalas que faltan

Precisamos la fuerza suficiente del control de perfil para retirar la última condición de (2). Sea $\beta$ de [283] en el compacto ampliado, o la cota superior de (3), por ejemplo $\beta=3/2$. Por la prueba de [284] se admite este último exponente junto con una cota inferior de potencia en (3). Suponemos que para algún $A>2(\beta+8)$ y $M$ grande se tiene para todo entero $N$ con $\log N\ge R(M)$ y para cada $p$ del compacto una amplitud $\gamma=\gamma_{M,p,N}$ acotada y separada de cero tal que
$$
 \sup_{|z-p|\le N^{-1/4}}
 W_1\left(\mathcal L\left(S_z(N\,\cdot,0)/\sqrt N\right),
                                      \mathcal L(\gamma\mathcal B)\right)
                            \le C(\log N)^{-A}                       \tag{9}
$$
sobre $[-1,1]$. Aquí $S_z$ tiene ya la división por $M$ de [282] y $\mathcal B$ es estándar bilateral. La amplitud puede cambiar de una caja a otra. La afirmación (9) queda como hipótesis.

Entonces (2) y (8) valen **sin la condición sobre los logaritmos**. Más aún, $V_M$ es de clase $C^2$ en el interior del compacto y
$$
        V_M''(p)=2/|p|^3+o(1)
$$
localmente uniformemente. Para comprobarlo, tomamos $l=\log(1/h)\ge R(M)$, $2<q<A/(\beta+8)$ y $\rho=l^{-q}$ en [284, §2]. Allí $n=\lfloor\rho^2/h^2\rfloor$ y $L=\lceil\rho^{-1/4}\rceil$, de modo que $\log(nL)\sim2l$, $H=n^{-1/2}\le(nL)^{-1/4}$. Todas las restricciones de [284, §5] están satisfechas, pues $n^{-1}$ y $h^{1/4}$ tienen decrecimiento exponencial en $l$. La hipótesis (9) con $N=nL$ da [284, (4)] incluso con un intervalo de precios más amplio del necesario. La suma de los costos de las comparaciones consecutivas en el logaritmo de $D_h$ está acotada desde el radio $\exp(-R(M))$ por
$$
                  C\sum_{j\ge0}(R(M)+j\log 2)^{-q/2}
                              \le C' R(M)^{1-q/2}\to0 .
$$
Esto prueba la extensión de (2) y por (7) la de (8). A $M$ fijo suficientemente grande da convergencia uniforme de las diferencias simétricas, incluyendo pasos intermedios por el mismo criterio. Su límite es continuo y representa la derivada segunda de $V_M$ en distribuciones, trasladando las diferencias al test suave de soporte compacto. Integrando dos veces se obtiene la afirmación clásica.

Para $c=M^{-2}$ y $p=p_M$, dado (9) en una ampliación de $-1$, se sigue
$$
         v''(r(c))\sim 2/M^3,\qquad G''(c)\sim -M^3/2 .
$$
Usamos $V_M''=M^3 v''(Mp)$ y la inversión de [208, (3)]. Si existe además la varianza por sitio $\chi$ de [279], las escalas de la línea interior satisfacen
$$
        \sigma(c)=\big(v''(r(c))\chi(r(c))^2/2\big)^{1/3}\sim M^{1/3},
        \qquad \tau(c)=2\sigma(c)^2/\chi(r(c))\sim 2M^{-4/3}.
$$
Se usa solamente la definición de los factores en `../avances/auditoria_kpz/prueba/74_osbd.md`, líneas 5–10, 408431ab65a73087, consultada el 14 de diciembre, y la corrección de varianza de [279]. El informe `lecturas/osbd.md`, 78ce06ab8ee387bf, verifica las implicaciones de II.31 con sus entradas a densidad fija. No se invoca aquí esa identificación. Estas deducciones puntuales son condicionales. Las estimaciones (1)–(8) no usan (9) ni la existencia de $\chi$. $\square$

---

<a id="capitulo-286"></a>

## [286] Cotas simultáneas de tramos con reloj variable

Extendemos al cambio de unidades de [282] la primera parte de la construcción de compacidad de densidad fija. Se controla todo tramo de una losa, incluso si sus tiempos se eligen mirando el ambiente. El reloj de [285] se aplica sin conocer el tamaño absoluto de la curvatura.

### 1. Notación y enunciado

En las unidades de tiempo $M^2$ y altura $M$, sea $p$ en un compacto de precios negativos con ampliaciones fijas. Se usa
$$
  c'=C_M(p),\qquad B=B_p(T),\quad R=B^2,\quad T\ge1 ,
$$
y para la semilla desde $i$ en $a$ hasta $j$ en $b$ escribimos
$$
   \mathcal H_p(i,a;j,b)=\frac{H_{M^2a,M^2b}(i,j)}M
                     +p(j-i)-M j_p(b-a).
$$
Se conserva $-\infty$ en el vacío. Es el máximo de $Z_p(\pi)$ de [282, (1)] sobre esos caminos. Ponemos para $0\le a<b\le T$
$$
       x=(i-c'a)/R,\quad y=(j-c'b)/R,\qquad
       \delta=(1+b-a)/T,\qquad \xi=1/20,\quad\theta=8/25 .
$$
Hay $d_0>0$ y un control $Z_T\ge1$ medible en los relojes, con normas de todo orden fijo uniformes para $M$ a partir de un umbral que puede depender del orden, tales que a la vez para todas las filas y todos esos tiempos
$$
 \boxed{\displaystyle
      \frac{\mathcal H_p(i,a;j,b)}B
         \le Z_T\delta^{1/4}(1+|y|)^\xi
                              -d_0\delta^{-\theta}|y-x| .}         \tag{1}
$$
También se cumple con el peso en $x$. Para una trayectoria cualquiera el mismo mayorante sirve para $Z_p(\pi)/B$ con la oscilación de $(\pi(u)-c'u)/R$ en lugar de $|y-x|$, reduciendo $d_0$ y aumentando el control. Se admiten límites laterales. La ley de la cota es uniforme en cada traslación determinista del marco, sin un supremo sobre todos los marcos. Una duración total comprendida entre múltiplos positivos fijos de $T$ se cubre con constantes adaptadas por [285, (5)].

Adaptamos (Dos-puntos), (Cajas), (Tramo) y (Trayectoria) de `../avances/auditoria_kpz/prueba/60_compacidad.md`, 8d40c343c8410f87, líneas 22–79, consultado el 14 de diciembre. La segunda lectura de compacidad [DFK], 61580b5457ffcc7d, revisa los originales de esa ruta con (CU) y momentos interiores. Aquí se parte de [278]–[279] y [282]–[285]. No se presupone (CU). Se reduce el descuento a una constante fija y se controla la escala menor usando el perfil ordinario también en tiempo continuo.

### 2. Precios vecinos y tránsitos

Fijamos $\eta=1/12$, $\Theta=7/20$. En [285, (5)] los exponentes se pueden debilitar a $\theta,\Theta$. Para $a_0\ge1$, $a_0\le\epsilon B$ con $\epsilon$ fija suficientemente pequeña, y $z=p\pm a_0/B$,
$$
 \begin{aligned}
     d a_0^{1-\eta}R
       &\le T|C_M(z)-c'|\le C a_0^{1+\eta}R,\\
   0\le T[V_M(z)-V_M(p)-(z-p)c']&\le C a_0^{2+\eta}B,\\
       B_z(T)&\le C a_0^\eta B .                                  
 \end{aligned} \tag{2}
$$
Tomamos $T$ suficientemente grande para que el reloj sea exacto a ambos precios. Se tiene $T w_{1/B}(p)=4B^2$. Por duplicación en una ampliación, la masa de cada uno de los dos semintervalos de radio $a_0/B$ es comparable con $w_{a_0/B}(p)$ y esta cantidad es comparable con $w_{a_0/B}(z)$ por inclusión y duplicación. (3) de [285] da la primera cota y la convexidad la segunda. Cuando $B_z(T)\ge B$,
$$
       4B_z(T)^2\le T w_{1/B}(z)\le
           C T a_0^{-(1-\eta)} w_{a_0/B}(z)
                      \le C a_0^{2\eta} B^2 .
$$
Esto prueba la tercera. Las cotas superiores con $a_0$ fijo valen también para todo $|z-p|\le a_0/B$ por las mismas inclusiones.

Usamos la altura estacionaria corregida $Y_z(i,u)=H_i^z(u)+zi-uV_M(z)$ de [282]. Para cualquier $s\ge0$, $0\le w\le s$,
$$
 \|Y_z(j,v+w)-Y_z(i,v)\|_q
       \le C_q\left(B_z(w)+\sqrt{1+|j-i-C_M(z)w|}\right).           \tag{3}
$$
Para $w$ grande se usa [282, (4)] a paso $1/(2B_z(w))$. En efecto $w\,w_{1/(2B_z(w))}(z)\le4 B_z(w)^2$. Para $w$ acotado basta [282, (2)]. La distancia de redondeo y el resto del cambio de filas se pagan en el corte final por el control espacial de [282]. En particular en duración $T$ la distancia máxima de cualquier origen óptimo del equilibrio hacia una punta fija a su fila característica, dividida por $B_z(T)^2$, tiene todas las normas fijas acotadas para $T$ grande. Esta última afirmación usa el mismo paso en [282, (4)] y se integran las probabilidades pidiendo un exponente mayor.

Necesitamos también el supremo en bloques de tiempo reducido de largo acotado en una fila fija. Para toda $D>0$ fija,
$$
     \left\|\sup_{0\le u\le D}|Y_z(i,v+u)-Y_z(i,v)|\right\|_q
                                                             \le C_{D,q}.
$$
En efecto la interpolación entre tiempos físicos enteros contados desde el inicio tiene oscilación de norma $l$ en cada intervalo físico de longitud $w$ a costo $C_l\sqrt w$ por [278, (1)] e interpolación para distancias menores que uno, usando $l>\max(2,q)$ y encadenamiento. En $D M^2$ el costo es $C_{D,l} M$. Para el proceso original se añade como máximo el mayor incremento no centrado en las $O_D(1+M^2)$ unidades necesarias por monotonía de la altura física. Su norma es $\le C_{D,l}M^{2/l}$ por [278, (1)]. Dividimos por $M$. Usar sólo la monotonía en una unidad **reducida** habría costado orden $M$.

### 3. Una caja y dos cajas

Tomemos $s\ge1$, $B_s=B_p(s)$, $R_s=B_s^2$ y un bloque temporal de largo $2s$. En las cajas $i-c'u\in[dR_s,(d+1)R_s]$, $d\in\mathbb Z$, el supremo de las diferencias de $Y_z$ en cada caja tiene norma $q$ a lo sumo $C_q B_s$ si $z=p$ o $z=p\pm1/B_s$. Elegimos $B_0$ de [285] suficientemente grande para estar en la ampliación de precios. Por (2) en esta escala se tiene $s|C_M(z)-c'|\le C R_s$ y $B_z(s)\le C B_s$, también en tiempos acotados aumentando constantes.

Para comprobar el supremo, parametrizamos por tiempo dividido por $s$ desde el inicio y por $(i-c'u)/R_s-d$, en $[0,2]\times[0,1]$, tomando pisos para las filas. Hasta mallas diádicas de paso $\lambda$ comparable con $s^{-1}$, una arista cuesta $C_q B_s\lambda^\theta$ por (3) y [285, (5)]. En las aristas temporales el desajuste espacial es $O(1+\lambda R_s)$ y $B_s\lambda^\theta$ está separado de cero. El máximo de $O(\lambda^{-2})$ aristas se suma en los niveles en cualquier norma de orden $q>2/\theta$. En el último nivel cada rectángulo cubre tiempo reducido acotado y un número acotado de filas por $R_s/s=O(1)$ y $|c'|\le C$. Por el último control de §2 y (3) se llega desde un vértice a toda esa celda a costo $C_q$ en norma $q$. Al unir sobre $O(s^2)$ celdas se paga $C_q s^{2/q}\le C_q B_s$. Aumentar el orden cubre todos los pedidos. En dos cajas $d,e$ la norma del supremo de las diferencias queda así acotada por $C_q B_s\sqrt{1+|e-d|}$, uniendo las dos referencias en el corte inicial por (3).

Sea $U_{de}$ el supremo de $\mathcal H_p/B_s$ sobre tramos que comienzan en $d$ y terminan en $e$ en ese bloque, sin otra restricción. La comparación con un equilibrio de precio $z$ en los mismos relojes da
$$
 \begin{aligned}
 \mathcal H_p(i,a;j,b)
   &\le Y_z(j,b)-Y_z(i,a)\\
   &\quad +(b-a)[V_M(z)-V_M(p)-(z-p)c']\\
   &\quad -(z-p)(j-i-c'(b-a)).
 \end{aligned}                                                     \tag{4}
$$
Vale simultáneamente por evolución desde el corte $a$ y la composición en el ambiente. Con $z=p+\operatorname{sgn}(e-d)/B_s$ las dos últimas líneas divididas por $B_s$ suman a lo sumo $C-|e-d|$ por (2), o por acotación directa de $V_M,C_M$ si $s$ es acotado. Luego para $e$ fijo
$$
       \left\|\left(\sup_d(U_{de}+|e-d|/2)\right)^+\right\|_q
                          \le C_q ,
$$
y análogamente para $d$ fijo. En efecto para niveles $l\ge 2C+1$ la probabilidad del exceso se acota, a orden $m>2q+2$, por
$$
      C_m\sum_d\frac{(1+|e-d|)^{m/2}}{(l+|e-d|)^m}
                                        \le C'_m l^{1-m/2}.
$$
El evento del supremo crudo depende sólo de los relojes. Los equilibrios auxiliares no se seleccionan en función del ganador. Para los supremos a extremos o tiempos no numerables se puede cortar primero en filas y enumerar las listas finitas de marcas. Las condiciones estrictas en los tiempos se agotan imponiendo márgenes cerrados decrecientes a cero. La cuenta creciente sobre radios de filas recupera todos los tramos. Los dos lados de cada marca también se alcanzan por aproximación o tomando los valores laterales.

### 4. Reunión de escalas

Tomamos $s=T2^{-k}$ hasta la última escala en $[1,2)$ y bloques de longitud $2s$ separados por $s$. Podemos prolongar el ambiente al final o restringir el último bloque a $[0,T]$. El supremo del control positivo de §3 sobre los bloques, niveles e índices terminales $e$, dividido en cada caso por $2^{k/100}(1+|e|)^\xi$, tiene todas las normas fijas uniformes. Basta unir a orden mayor que 100 usando que hay $O(2^k)$ bloques por nivel. Incluimos la versión con índice inicial fijo. Elegimos la menor escala con $s\ge b-a$, por lo que el tramo cabe en un bloque y $s/T\asymp\delta$. Se tiene
$$
   1+|e|\le C(R/R_s)(1+|y|),\qquad
   |e-d|\ge (R/R_s)|y-x|-1 .
$$
Al pasar a la escala $B$ el término positivo lleva potencia de $s/T$ al menos $\theta-1/100-2\Theta\xi>1/4$. El descuento lleva factor $(B_s/B)(R/R_s)=B/B_s\ge d\delta^{-\theta}$. El error de redondeo es $O(B_s/B)$. Esto prueba (1).

Para la versión de trayectoria, sea $D$ la oscilación indicada y cortemos en un instante a distancia al menos $D/2$ del valor transversal final. Si es la punta inicial basta (1). De otro modo aplicamos la cota a ambos tramos con la duración total en el mayorante y conservamos el descuento del segundo. Los términos positivos cuestan a lo sumo $2Z_T\delta^{1/4}(1+|y|+D)^\xi$. Como $\delta\le2$, se absorbe el aporte en $D^\xi$ con la mitad del descuento a costo de reemplazar $Z_T$ por un polinomio en $1+Z_T$. Para el peso inicial se usa el mismo argumento desde la otra punta. Los límites laterales evitan cualquier doble conteo en el corte. $\square$

---

<a id="capitulo-287"></a>

## [287] Puentes simultáneos entre ventanas con escala variable

Completamos la cota superior de [286] con una cota inferior obtenida por cruce de dos comparadores estacionarios. Para pagar eventos muy raros, la trayectoria de primeras llegadas se prolonga en la última fila. Esto permite trabajar con momentos del campo con piso sin una relación de crecimiento entre $M$ y $T$.

### 1. Dos ventanas

Escribimos $\mathcal H_p^{\rm fin}$ para la variable de [286] con $H^+=\max(H,0)$ en lugar de $H$. Usamos $B=B_p(T)$, $R=B^2$, $c'=C_M(p)$, con $p$ en un compacto de precios negativos, $T$ tiempo reducido y $M$ suficientemente grande. Para todo $D>0$ fijo y $T$ grande según $D$, sean
$$
       I=\{i\in\mathbb Z:|i|\le DR\},\qquad
       J=\{j\in\mathbb Z:|j-c'T|\le DR\}.
$$
Con constantes independientes de $T,M$ y cada $q\ge1$ fijo,
$$
 \boxed{\displaystyle
  \left\|\max_{i\in I,\,j\in J}|\mathcal H_p^{\rm fin}(i,0;j,T)|\right\|_q
                   \le C_{q,D} B,\qquad
  \Pr\{\text{falta acceso en alguna pareja}\}\le C_D e^{-d M^2 T}.} \tag{1}
$$
El umbral de $M$ puede depender del orden $q$. Se admite trasladar ambos cortes por un mismo tiempo y ambas ventanas por un mismo desplazamiento de filas, todos deterministas, y cambiar $R$ por un múltiplo fijo.

La comparación de puentes usa el argumento de 60, (Puente-E), líneas 81–118, con versión y alcance de la revisión de compacidad en [286]. En este punto la prueba interior usa (CU) para precios inclinados en un múltiplo creciente de $1/B$, y un costo determinista a lo sumo del orden de la duración física para el premio negativo con piso. En [286, (2)] se probaron en su lugar las variaciones de velocidad necesarias. Vamos a obtener el control para el piso en tiempo reducido.

### 2. Un costo inicial sin pérdida de escala

Para cualquier $n=j-i\ge0$ y la pareja determinista, seguimos desde $i$ cada avance en la primera marca disponible de la próxima fila y, tras $n$ avances, todos los cobros de la última fila. Si $n=0$ empezamos con los cobros de la primera. El conteo $P$ hasta el tiempo físico $M^2T$, incluyendo los avances realizados aun si no se completa la cadena, es de Poisson de media $M^2T$. Los tiempos de espera de los primeros $n$ avances son exponenciales independientes de tasa uno por independencia de las filas y los siguientes por la propiedad fuerte de Markov. Se pueden cobrar además otras permanencias, sin disminuir el puntaje. El acceso equivale a $P\ge n$, pues esa cadena minimiza por inducción la época de llegada a cada fila. En toda realización
$$
                        H^+\ge P-n .
$$
En el fallo basta el piso y $P<n$. Para $n\le C_0 T$, con $T\ge1$, se obtiene
$$
   \|(\mathcal H_p^{\rm fin})^-\|_q
     \le \|(P-M^2T)/M\|_q+n/M+|p|n+T V_M(p)
     \le C_{q,C_0} T .                                              \tag{2}
$$
Se usan los momentos de Poisson centrado, por ejemplo por la generadora exponencial a parámetros $\pm1/(M\sqrt T)$, y la acotación de $V_M(p)$ de [208, (5)]. La probabilidad de fallo de acceso es $\le C e^{-d M^2T}$ para $M$ grande según $C_0$.

En las ventanas de (1), por [285, (5)], $R=o(T)$ uniformemente y $c'$ está acotado y separado de cero. Por tanto $1\le n\le C_0 T$ para $T$ grande y hay a lo sumo $C_D T^2$ parejas. La unión da la probabilidad en (1) y (2) da una norma de orden $q$ para el máximo negativo a lo sumo $C_{q,D}T^{1+2/q}$. Para la parte positiva basta [286, (1)] en acceso, pues en el fallo el valor con piso centrado es negativo por $p<0$. 

### 3. Un comparador desde la derecha

Usamos $a_0\le a\le\epsilon B$, con $a_0$ grande según $D$ y $\epsilon>0$ pequeña según la ampliación de precios. Sea $z_-=p-a/B$. Hacia cada $j$ de $J$ elegimos la trayectoria de equilibrio a precio $z_-$ con origen mínimo $i'(j)$ en la entrada. Los orígenes mínimos son no decrecientes en la llegada. Si se invirtieran habría cruce, y el intercambio de sufijos conservaría la suma del premio total con la entrada. Ambas trayectorias modificadas serían óptimas y se habría mejorado la elección de origen mínimo en la llegada menor.

Escribimos $\eta=1/12$ como en [286]. Para cualquier $l>0$ fijo, salvo costo $C_{l,D}a^{-l}$ se cumple simultáneamente
$$
       k a^{1-\eta}R\le i'(j)\le C a^{1+\eta}R,\qquad
       \mathcal H_p(i'(j),0;j,T)\ge-C_D a^{2+\eta} B
                                \quad(j\in J).                      \tag{3}
$$
En efecto, el centro de origen $j-C_M(z_-)T$ está entre dos cotas del primer tipo por [286, (2)]. La norma de las desviaciones en las dos llegadas extremas es $\le C_q a^{2\eta}R$ por la cota de origen de [286, §2], pues $B_{z_-}(T)\le C a^\eta B$. Como $1-\eta>2\eta$ basta elegir $q$ grande según $l$ y usar monotonicidad. Tomamos $a_0$ para que $k a_0^{1-\eta}>D+2$.

En los caminos elegidos, el puntaje corregido a $z_-$ es la diferencia de las alturas $Y_{z_-}$ de [286] en salida y entrada. Para dominarla usamos una llegada de referencia en el centro redondeado de $J$ y un punto de entrada en su característica a ese precio, ligados por un tránsito de norma $\le C_q a^\eta B$. Las oscilaciones espaciales de esos dos cortes en radios $C a^{1+\eta}R$ tienen normas $\le C_q a^{(1+\eta)/2}B$ por [282, (2)]. Esto cubre todas las elecciones anteriores, con el centro de la entrada desplazado dentro de ese radio. El costo de cambiar a $p$ es $\le C_D a^{2+\eta} B$ por [286, (2)] y $|j-i'(j)-c'T|\le C_D a^{1+\eta}R$. Por Markov a orden alto concluimos (3).

### 4. El comparador reflejado

Reflejamos filas y tiempo físico en la losa, y hacemos la misma prueba al precio $z_+=p+a/B$, hacia las filas $-i$, $i\in I$. La ventana de salida ahora está centrada en cero, con filas características de entrada cerca de $-c'T$. La desviación de las entradas del equilibrio reflejado hacia la izquierda de $-c'T$ está entre $k a^{1-\eta}R$ y $C a^{1+\eta}R$ salvo el mismo tipo de fallo, por el otro signo en [286, (2)]. Los puntajes a precio $p$ cumplen la cota de (3). Los dos usos de equilibrio pueden hacerse con entradas auxiliares independientes de los relojes de la losa, sin condicionar uno al éxito del otro.

Una lista de cobros en las filas reflejadas desde $u$ hacia $-i$ empieza con una marca de $u$ o $u+1$ y termina en una de $-i$. Hay al menos un avance en ese evento. Al volver al orden original comienza con una marca de $i$ y termina en $-u$ o $-u-1$. Se realiza como trayectoria desde $i$ a un destino $j'(i)$ de ese par, completando los cobros verticales. No hay marcas en los cortes deterministas. El precio cambia desfavorablemente en a lo sumo $|p|$ por el desplazamiento de una sola fila. Así en la losa original, salvo costo $C_{l,D}a^{-l}$ para cada $l>0$,
$$
  j'(i)>\max J,\qquad |j'(i)-c'T|\le C_D a^{1+\eta}R,\qquad
  \mathcal H_p(i,0;j'(i),T)\ge-C_D a^{2+\eta} B                     \tag{4}
$$
para todo $i\in I$.

### 5. Cruce simultáneo

En el éxito de (3)–(4), para cada $i,j$ de las ventanas se cruzan $i\to j'(i)$ e $i'(j)\to j$, con el convenio de empalmar en el corte posterior si se encuentran por un salto. La coincidencia de una marca en ambos premios se conserva contando una vez en cada trayectoria. Resulta acceso y
$$
   \mathcal H_p(i,0;j,T)
         \ge -2C_D a^{2+\eta} B-\mathcal H_p(i'(j),0;j'(i),T).
$$
La cantidad que se resta a la derecha tiene cota superior $C_D a^{2+\eta}B$ salvo el mismo costo, por [286, (1)] en toda la región de posiciones transversales de radio $C_D a^{1+\eta}$. Aquí se requiere la simultaneidad porque los extremos se eligieron en los relojes.

Queda así una cola $\le C_{l,D}a^{-l}$ para el máximo negativo en unidades $B$ por encima de $C_D a^{2+\eta}$ hasta $a=\epsilon B$. La integral de esta cola controla todos los momentos fijos hasta dicho corte, elevando $l$ según el orden. En la excepción al corte final se usa Cauchy–Schwarz con (2) sumada sobre las parejas, a orden $2q$, y probabilidad $\le C_{l,D} B^{-l}$. Como $B\ge d T^{8/25}$ por [285, (5)], el costo es acotado tras dividir por $B$ tomando $l$ suficientemente grande. La cota depende sólo del momento y de los compactos. Esto demuestra (1). $\square$

---

<a id="capitulo-288"></a>

## [288] Compacidad del campo con escala de radio finito

Los puentes de [287] dan control de los incrementos por comparación con dos equilibrios. Para la interpolación entre épocas reales, los intervalos sobrantes se recorren cobrando verticalmente y descontando la corriente media. Esto permite trabajar sin una cota de $M$ en función de la duración reducida.

### 1. Enunciado

Sea $\mathcal D=\{(x,s;y,t)\in\mathbb R^4:s<t\}$. Usamos la notación de [286] y [287], con $M,T$ grandes sin relación entre ambos y $p$ en un compacto de precios negativos. Para $B=B_p(T)$, $R=B^2$, $c'=C_M(p)$, ponemos
$$
 \begin{aligned}
  i&=\lfloor c'Ts+2Rx\rfloor,\qquad j=\lfloor c'Tt+2Ry\rfloor,\\
  F_T(x,s;y,t)&=\mathcal H_p^{\rm fin}(i,Ts;j,Tt)/B .
 \end{aligned}                                                     \tag{1}
$$
El tiempo físico es $M^2 T$ por unidad macroscópica y el divisor físico es $MB$. Los relojes se admiten en tiempo bilateral. Para la interpolación $\widetilde F_T$ usamos malla diádica de paso $\delta_*\in[T^{-1/10},2T^{-1/10})$, valores cero en vértices fuera de $\mathcal D$ e interpolación multilineal.

Entonces $\widetilde F_T$ es ajustado en $C_{\rm loc}(\mathcal D)$ al divergir $M,T$. En todo compacto $K\subset\mathcal D$ y para cada $q\ge1$ fijo se tiene, con umbral inicial según $K,q$,
$$
 \left\|\sup_K|\widetilde F_T|\right\|_q\le C_{K,q},\qquad
 \left\|\sup_K|F_T-\widetilde F_T|\right\|_q\le C_{K,q} T^{-1/50}.    \tag{2}
$$
En el mismo compacto la probabilidad de falta de acceso de al menos un par está acotada por $C_K e^{-d_K M^2 T}$. Esto da aproximación uniforme en probabilidad también para la versión sin piso.

Adaptamos los apartados de 60, (Semiejes) a (Interpolación), líneas 119–198, con versión y alcance de revisión en [286]. Reemplazamos el uso de curvatura interior y de potencias exactas de tiempo por [285, (5)] y [286, (2)]. Las longitudes temporales se miden en las unidades reducidas salvo indicación contraria.

### 2. Incrementos en una malla

En una ampliación compacta de $K$, $t-s$ está acotado superiormente y separado de cero. Por [285, (5)] la escala a duración $(t-s)T$ es comparable con $B$. Así [287, (1)] acota todas las normas fijas de cada $F_T$ en esa ampliación. Para puntos a distancia $\delta$ en una sola coordenada, con $T^{-1/10}\le\delta\le\delta_0$ y $\delta_0$ suficientemente pequeño según el compacto, se cumple
$$
 \|F_T(P)-F_T(P')\|_q
            \le C_{K,q}
            \begin{cases}
               \delta^{1/2},&\text{coordenada espacial},\\
               \delta^{1/4},&\text{coordenada temporal}.
            \end{cases}                                             \tag{3}
$$
Se permite desplazamiento espacial $\le C\delta$ a los mismos tiempos, y errores acotados en las filas calculadas por piso. Los umbrales no se eligen mirando la posición de los máximos.

**Semiejes desde una punta.** Ponemos $a=\delta^{-1/4}$ y $z_\pm=p\pm a/B$. Por $B\ge d T^\theta$ con $\theta=8/25$ se tiene $a\le\epsilon B$ para los parámetros de [286, (2)]. En entradas ordinarias independientes de los relojes futuros, evolucionando con los mismos relojes, hacia $j$ en $Tt$ hay un origen de equilibrio a precio $z_-$ en el corte $Ts$ estrictamente a la derecha de $i$, y uno a precio $z_+$ estrictamente a su izquierda, salvo fallo de probabilidad $\le C_{K,l}\delta^l$ para cada $l$ fijo. En efecto, el cambio de centro es $\ge d_K a^{1-\eta}R$ con $\eta=1/12$ por [286, (2)], mientras la distancia de $i$ a la característica de $j$ para $p$ es $O_K(R)$. Por [286, §2] las fluctuaciones de los orígenes tienen norma $q$ a lo sumo $C_{K,q}a^{2\eta}R$, usando también [285, (5)]. Se pide un orden alto según $l$. Se incluye en el fallo la falta de acceso de la semilla a $j$.

En el éxito, para **toda** fila $k$ se tiene, con $H(i,k)$ el premio físico crudo en esta losa,
$$
     H(i,k)-H(i,j)\le h^{z}_k(M^2Tt)-h^{z}_j(M^2Tt),
          \qquad z=z_- \text{ si } k\ge j,\quad z=z_+
                                      \text{ si }k<j.                \tag{4}
$$
Aquí $h^z$ denota las alturas físicas a precio $Mz$. Para $k$ accesible se cruzan el camino de semilla hacia $k$ y el camino de equilibrio hacia $j$ correspondiente, y se intercambian sus finales. Para $k$ inaccesible la desigualdad es automática.

**Espacio final.** Si $|k-j|\le C(1+\delta R)$ repetimos la comparación en ambos sentidos entre $j$ y $k$. El costo en norma $q$ sobre el éxito al cambiar el destino y centrar de nuevo es a lo sumo
$$
       C_q\left(\frac{\sqrt{1+\delta R}}B
                       +\frac{a(1+\delta R)}{B^2}\right)
                   \le C'_q\delta^{1/2}
$$
por [282, (2)]. Esto significa que se domina la variable multiplicada por el indicador de éxito, sin pedir un momento condicional. En el fallo se usa Hölder con los campos con piso en norma $2q$ y la cota de probabilidad con $l$ alto.

**Tiempo final.** Sea $t'=t+\delta$ con destino $j'$ tal que $|j'-j-c'T\delta|\le C$. Una cota inferior para el incremento se obtiene concatenando en $j$ el puente de duración $\delta T$ a $j'$. Por [287, (1)] su costo en unidades $B$ es $\le C_q\delta^\theta$ en norma $q$ en el acceso, por [285, (5)]. Se incorporan a las excepciones los fallos de acceso de los tres puentes. Para la cota superior (4) sirve en la fila de corte de cualquier óptimo largo, por lo que
$$
 H_{M^2 Ts,M^2 Tt'}(i,j')-H_{M^2 Ts,M^2 Tt}(i,j)
            \le\max_{z=z_\pm}
                    \{h^z_{j'}(M^2Tt')-h^z_j(M^2Tt)\}.
$$
Se usa la evolución de cada equilibrio hasta $t'$ maximizando sobre todas las filas de corte. El desajuste en la extensión respecto de $C_M(z)$ es $O(1+\delta a^{1+\eta}R)$. Volver a $p$ cuesta, en unidades $M$, a lo sumo $C(\delta a^{2+\eta} B+a/B)$ por [286, (2)]. Además $B_z(\delta T)\le C\delta^\theta a^\eta B$ por [285, (5)] y [286, (2)]. Por [286, (3)] el costo en norma $q$ en las unidades finales está dominado por
$$
 C_q\left(\delta^\theta a^\eta+B^{-1}
       +\sqrt{\delta a^{1+\eta}}+\delta a^{2+\eta}+a/B^2\right)
                                  \le C'_q\delta^{1/4}.
$$
La última cota usa $\theta-\eta/4>1/4$, $(1-(1+\eta)/4)/2>1/4$ y $1-(2+\eta)/4>1/4$. Los fallos se pagan como en el espacio.

**Extremos iniciales.** A tiempos deterministas, en los relojes con tiempo y filas reflejados, escribiendo $H'$ con la pareja de tiempos invertida y reflejada, para $j>i+1$ tenemos
$$
 \max\{H(i,j),H(i,j-1)\}
        =\max\{H'(-j,-i),H'(-j,-i-1)\}.
$$
Las listas de cobros a la izquierda comienzan en $i$ o $i+1$ y terminan en $j$ o $j-1$, con pasos cero o uno. Se corresponden con las listas a la derecha por el orden inverso y negación de filas. Al maximizar se pueden completar los cobros de permanencia. Se admite el piso cero en ambos máximos. Reemplazar la primera opción por ese máximo conservando su centro cuesta $C_q(\delta^{1/2}+|p|/B)$ en las unidades de (1), por el cambio de una fila en la estimación espacial de salida. El mismo control sirve en el ambiente reflejado y los centros de las dos primeras opciones son idénticos. El desfase del piso bajo reflexión es a lo sumo una fila. Así lo probado para el extremo final implica (3) para el inicial.

### 3. Ajuste de la interpolación

En cada compacto se trabaja en una ampliación fija y se empieza a encadenar en una malla de paso fijo suficientemente pequeño para permanecer en ella. Por (3) a paso diádico $\delta\ge\delta_*$ la norma $q$ del máximo de los incrementos entre vecinos es $\le C_{K,q}\delta^{1/4-4/q}$ por las $O_K(\delta^{-4})$ aristas. Los valores de las poligonales multilineales sucesivas difieren en supremo en a lo sumo un múltiplo de ese máximo del nivel más fino. En efecto cada vértice fino se conecta a todos los vértices gruesos de su celda en un número acotado de pasos, y luego se interpola en cada celda fina. Al nivel inicial hay finitas evaluaciones de normas acotadas por (1) de [287]. Para $q>16$ se suma una serie geométrica en las normas de las diferencias. Queda acotado el primer miembro de (2) a cualquier orden y hay ajuste por aproximación uniforme en probabilidad por las interpolaciones de niveles fijos, de leyes ajustadas. Una exhaustión de compactos da el ajuste local.

### 4. Conectores de tiempos reales

Explicamos el recorte de tiempo que evita un factor $M$. En una región de $O_K(T)$ filas y $O_K(T)$ unidades reducidas, consideremos para cada fila y cada unidad el mayor módulo del conteo centrado de un subintervalo, dividido por $M$. Su norma $q$ es $\le C_q$ por la desigualdad maximal para la martingala compensada de Poisson y el momento a duración física $M^2$. El máximo sobre todas esas unidades y filas tiene norma $\le C_{K,q} T^{2/q}$ por unión. Para una extensión vertical en esa unidad el premio centrado en las unidades de $\mathcal H_p$ está dominado en módulo por este conteo centrado más $\sup_p V_M(p)$ al cobrar todas las marcas verticales. Se admiten épocas reales, con los intervalos abiertos a izquierda y cerrados a derecha.

Para puntos de $K$ acortamos el intervalo por dentro a tiempos reducidos enteros dejando fijas las filas. Sus duraciones siguen siendo comparables con $T$ y los avances difieren del desplazamiento característico en $O_K(R)$, con el error adicional acotado del redondeo. Hay $O_K(T^4)$ cuádruplas de enteros posibles, elegidas antes de ver los relojes. Por [287, (1)] y la unión todos esos puentes tienen acceso salvo probabilidad $C_K e^{-d_K M^2T}$. El acceso se conserva en la extensión vertical. Además
$$
                   \left\|\sup_K|F_T|\right\|_q\le C_{K,q}(1+T^5)
                                                                    \tag{5}
$$
es una cota cruda suficiente. En efecto el exceso en acceso se controla con [286, (1)] en un marco determinista que contenga el compacto, de duración comparable con $T$. En falta de acceso no hay exceso positivo. Para la parte negativa, en el éxito de la unión tomamos la cota de [287] en cada cuádrupla y añadimos los dos costos verticales anteriores. En el fallo el piso da una cota $C_K(1+MT)$, cuyo producto con la probabilidad del fallo elevada a $1/q$ es acotado. La suma de las normas sobre todas las cuádruplas está dentro de (5).

Para cada pareja cruda elegimos parejas interior y exterior de malla a tiempos a distancia entre $\delta_*$ y $2\delta_*$ en cada punta y coordenadas espaciales redondeadas al nodo más próximo. Los cuatro conectores tienen duración reducida comparable con $s_*=\delta_*T$, con avance a distancia $O_K(1+\delta_*R)$ del característico de cada duración. Esto entra en [287, (1)] a esa escala pues $R_p(s_*)\ge c\delta_*^{2\Theta}R$ por [285, (5)] y $2\Theta<1$. Al recortar por dentro a tiempos reducidos enteros, las mismas afirmaciones siguen valiendo. Para todos los candidatos enteros los premios centrados tienen norma $\le C_{K,q}\delta_*^\theta B$ en las unidades de $\mathcal H_p$ con piso, y el acceso falla con probabilidad $\le C_K e^{-d_K M^2 s_*}$ por pareja.

Por tanto, para cada $l>0$ salvo probabilidad $C_{K,l}T^{-l}$ todos los conectores tienen acceso y premio centrado $\ge-C\delta_*^{1/4}B$ simultáneamente. En efecto usamos Markov a orden $q$ alto y la unión en $O_K(T^4)$ parejas, de costo $C_{K,q}T^4\delta_*^{q(\theta-1/4)}$ además del fallo de acceso. Las dos prolongaciones verticales se pagan por la primera estimación de este apartado con costo de probabilidad $C_{K,q}T^2(\delta_*^{1/4}B)^{-q}$. Ambos costos admiten cualquier potencia por $\theta>1/4$ y $B\ge d T^\theta$. Se incluyen los eventos de acceso para parejas de malla y crudas en la ampliación del compacto, ya controlados más arriba.

En este evento se concatena el puente de malla interior con los conectores para el minorante y se concatena el crudo con los exteriores para el mayorante. Los términos de centro se suman exactamente al usar los avances reales. Los valores en los vértices de malla elegidos y la interpolación en el punto crudo difieren a lo sumo en un múltiplo del máximo de aristas del último nivel. En norma $q$ este máximo cuesta $C_{K,q}\delta_*^{1/5}$ tomando el orden al menos 80 en §3. En el fallo usamos Hölder con (5) y el control de la interpolación a orden $2q$, tomando $l$ suficientemente grande. Se obtiene la segunda desigualdad de (2).

La medibilidad se puede ver en cada caja de parámetros separando por los pisos de filas y la lista de marcas entre los extremos, finita casi seguramente. Para condiciones estrictas se toman márgenes cerrados que tienden a cero. La existencia de un punto del compacto con las restantes desigualdades cerradas y continuas en los parámetros se verifica por minimización en el compacto del máximo de las violaciones. Esto cubre también un compacto arbitrario dado de antemano. Todas las cotas de aproximación por el evento simultáneo valen en subconjuntos elegidos después de observar el ambiente dentro de ese compacto. $\square$

---

<a id="capitulo-289"></a>

## [289] Leyes límites y equilibrio en las unidades del reloj

Completamos las hipótesis del lado candidato para el criterio de comparación de los campos continuos de la otra línea. Usamos sólo la curvatura a radio comparable con el inverso de la escala de alturas y la ley estacionaria ordinaria para un precio a la vez. En los tubos basta retener un intervalo inicial mucho menor que el radio del tubo.

### 1. Leyes y propiedades a demostrar

Sea $A$ el límite en ley de las interpolaciones de [288, (1)] sobre una subsucesión determinista con
$$
              M,T\to\infty,\qquad p\to-1.
$$
En particular sirve $p=p_M=r(M^{-2})/M$, con $C_M(p_M)=1$. Trabajamos en $C_{\rm loc}(\mathcal D)$ con convergencia uniforme en compactos y con el convenio de [288] para los crudos. Se tiene lo siguiente.

1. La ley es invariante por traslaciones en espacio y tiempo. Las restricciones a intervalos temporales de interiores disjuntos son conjuntamente independientes. Casi seguramente, a la vez para todos los extremos y cortes con $s<u<t$,
$$
     A(x,s;y,t)=\max_z\{A(x,s;z,u)+A(z,u;y,t)\}.                   \tag{1}
$$
2. Para cada $d>0$, con $P=d^{-1/3}A(d^{2/3}\cdot,d\cdot;d^{2/3}\cdot,d\cdot)$ y $Q=P(\cdot,0;\cdot,1)$, para $a,b\in\mathbb R$,
$$
    \left\|\sup_{[a,a+1]\times[b,b+1]} |Q(x;y)+(x-y)^2|\right\|_q
                            \le C_q\qquad (1\le q<\infty).         \tag{2}
$$
3. Sea $\beta$ un browniano bilateral de varianza 2 por unidad, anclado en cero e independiente del núcleo. Para $|u|\le1$ y $f_u(x)=\beta(x)+2ux$, la función $Q f_u(y)=\max_x(f_u(x)+Q(x;y))$ es continua, con
$$
  Qf_u-Qf_u(0)\ \stackrel{\rm ley}= f_u,\qquad
                         \mathbb E Qf_u(0)=u^2.                    \tag{3}
$$
4. Para una lista finita determinista de destinos $y$ y $D\ge1$ se puede acoplar con $Q$, independientemente de $\beta$, una familia de datos $\xi_y$ con independencia conjunta de los grupos de centros separados entre grupos por más de $2D$. Mediante $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ se obtiene una variable $X_D(y)\in[-D,D]$ con
$$
  \Pr\{X_D(y)\ne Q\beta(y)-\beta(y)\}\le C_jD^{-j}
                             \qquad (j>0).                          \tag{4}
$$
Las constantes en (2) y (4) son comunes a todos los límites indicados, a todo $d$ y a toda elección de los centros. En (4) se estima por destino con un mismo acoplamiento para toda la lista y sin dependencia en su tamaño.

Se usan, de `../avances/auditoria_kpz/prueba/`, 60 (líneas 200–218, versión y revisión en [286]), 70 (líneas 1–42, 1cf4752eab6f1feb), 74 (408431ab65a73087) y el remuestreo de 75 (líneas 60–72, b8f4c029dc71e30d), consultados el 14 de diciembre. La segunda lectura de la aplicación [DFK], 78ce06ab8ee387bf, revisa la versión interior bajo sus insumos. Aquí se adaptan los argumentos, sin emplear sus constantes, ni (CU), ni la existencia de $\chi$. No usamos el criterio de identificación para probar (1)–(4).

### 2. Geometría y cambio de duración

En los premios crudos sin piso la composición a cualquier corte es exacta al maximizar en las filas del corte. Una marca en el corte pertenece al primer tramo y la fila común es la posterior al cobro. El centrado por el avance real es aditivo. Toda fila del corte está representada en [288, (1)] por algún $z$. El acceso y la aproximación en compactos de [288] dan la desigualdad $\ge$ en (1) para una lista densa de todas las variables, incluido $z$, y se extiende por continuidad.

Para la igualdad tomamos un compacto de las cinco variables distintas de $z$ con $s<u<t$. En una losa determinista que contiene los tiempos, [286, (1)] con el peso en cada extremo exterior da para la suma cruda normalizada por $B=B_p(T)$ una cota simultánea $Z-k|z|$, con $k>0$ fijo y $Z$ acotado en probabilidad uniformemente. En efecto $R=B^2$, el cambio a las coordenadas de [286] lleva $z$ a $2z+O(R^{-1})$ tras trasladar el marco por un entero próximo a la característica, y las dos duraciones son comparables con $T$. El competidor $z=0$ está disponible y da un valor acotado inferiormente en probabilidad a la vez en todo el compacto por [288]. Para $\varepsilon>0$, eligiendo $L$ grande el máximo crudo se obtiene en $|z|\le L$ para todas las quíntuplas salvo probabilidad de límite superior $\le\varepsilon$. En las interpolaciones el supremo del defecto absoluto de (1) con ese recorte es un funcional continuo. Por Portmanteau en el abierto donde supera cada umbral positivo, y por la aproximación en los compactos afectados, la probabilidad de defecto no nulo en el límite es $\le\varepsilon$. Donde no hay defecto se tiene el máximo irrestricto por la desigualdad ya probada. Hacemos $\varepsilon\downarrow0$ y agotamos por compactos.

En listas finitas deterministas la independencia entre losas vale para los premios crudos por disjunción de las fuentes. La aproximación de [288] y la continuidad dan la independencia de los campos restringidos por evaluación en conjuntos densos numerables. Para traslaciones $(a,b)$, trasladamos tiempos físicos por $M^2Tb$ y filas por $\lfloor C_M(p)Tb+2R a\rfloor$. Los errores de redondeo son de a lo sumo una fila, absorbibles mediante variaciones de $O(1/R)$ en las coordenadas espaciales por el ajuste y la aproximación. Se trasladan los centros con sus avances verdaderos. Esto prueba la estacionariedad.

Pongamos $S=dT$, $B'=B_p(S)$. El campo crudo a duración reducida $S$ se obtiene del de duración $T$ multiplicando las entradas espaciales por $(B'/B)^2$, las temporales por $d$ y la salida por $B/B'$. La igualdad es exacta, con o sin piso. Por [285, (6)] $B'/B\to d^{1/3}$. El ajuste y las dos aproximaciones locales muestran que las interpolaciones a $S$ convergen al campo completo $P$. Por tanto basta estudiar una sección unitaria de un límite cualquiera de la clase inicial. En lo que sigue usamos de nuevo las letras $T,B,R$ para esta escala. Se fija $d$ antes de pasar al límite en cada caso.

### 3. Parábola y entrada estacionaria

Escribamos $x=a+x_0$, $y=b+y_0$, $m=b-a$, $0\le x_0,y_0\le1$. Tomamos $z=p+m/B$ y $i,j$ los extremos de [288, (1)] para $s=0,t=1$. Por [285, (7)],
$$
 \begin{aligned}
 T(C_M(z)-C_M(p))&=2R(m+o(1)),\\
 \frac{T(V_M(z)-V_M(p))-(z-p)(j-i)}B
               &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}                                                      \tag{5}
$$
La segunda línea es el costo de volver al centro $p$ desde $z$ y al sumarle $(x-y)^2$ queda $(x_0-y_0)^2+o(1)$. Tras restar $\lfloor2R a\rfloor$ a las dos filas, ambas están en las ventanas de [287] para el precio $z$ de radio $6B_z(T)^2$ por [285, (6)] y la primera línea. Los umbrales pueden depender de $a,b$, pero los momentos de [287] tras dividir por $B$ quedan acotados independientemente de ellos. Usando [288] y pasando primero a momentos truncados se obtiene (2).

Por (2), cubriendo con cuadrados de índices enteros y sumando momentos de orden $q>8$, se tiene simultáneamente
$$
         |Q(x;y)+(x-y)^2|
           \le Z(1+|x|+|y|)^{1/4}
$$
con $Z$ de todos los momentos fijos. Asimismo $|\beta(x)|\le Z'(1+|x|)^{3/4}$ por los momentos del supremo browniano en escalas diádicas. Por tanto las acciones en (3) tienen todos sus ganadores en un compacto aleatorio común a cada compacto de destinos y son continuas. El radio de los ganadores a destino 0 y el valor absoluto en 0 están dominados por polinomios en $1+Z+Z'$, por comparación con el competidor $x=0$. Trasladando espacialmente se obtiene el mismo control en ley para el radio relativo al destino y la corriente neta respecto de la entrada en ese destino.

Para $|u|\le1$ tomamos ahora $z=p-u/B$. Iniciamos el equilibrio ordinario a precio físico $Mz$, anclado en $h_0(0)=0$ e independiente de los relojes futuros. En $x_i=i/(2R)$ interpolamos linealmente los valores
$$
   f_T(x_i)=\frac{h_i(0)+Mpi}{MB}
           =\frac{h_i(0)+Mzi}{MB}+2u x_i.
$$
Por [279, (2)] en su versión bilateral la entrada converge en ley en compactos a $f_u$. En efecto para $z\to-1$ la unidad de [279] es $M_z=M/\sqrt{C_M(z)}\sim M$ y $(M_z\sqrt{2R}/(MB))^2\to 2$. Se pueden redondear las longitudes por interpolación y reparametrización. La convergencia es conjunta con la sección del campo, con independencia en el límite, usando evaluaciones crudas a los tiempos deterministas. Estas últimas no utilizan las marcas anteriores al inicio.

Para $j=\lfloor C_M(p)T+2Ry\rfloor$ la salida completa es
$$
  U_T(y)=\frac{h_j(M^2T)+Mp j-M^2Tj_p}{MB}
       =\max_i\{ f_T(x_i)+\mathcal H_p(i,0;j,T)/B\}.                \tag{6}
$$
Aquí se mantiene el valor $-\infty$ en los pares imposibles. Para cada lista fija de destinos, $|j-C_M(z)T|=O(R)$ por [285, (7)]. La cota de orígenes de [286, §2] a precio $z$ y $B_z(T)/B\to1$ dan ajuste de todos los $x_i$ ganadores. Por [286, (3)] y el costo de centrado de [285, (7)] las variables de la izquierda de (6) tienen momentos de todo orden fijo uniformes. En $|x_i|\le L$ se pasa al máximo continuo por acceso y aproximación simultáneos de [288], la convergencia conjunta y el paso de malla tendiente a cero. Al crecer $L$, por el recorte en los dos lados se obtiene la convergencia de las listas a las de $Qf_u$.

Los gradientes en el corte final tienen la misma ley ordinaria estacionaria. Tras anclar en la fila $\lfloor C_M(p)T\rfloor$ y usar otra vez [279], los incrementos de (6) convergen a los de $f_u$, absorbiendo a lo sumo una fila de diferencia. La media en cero pasa al límite por integrabilidad uniforme y vale
$$
     \frac{T(V_M(z)-V_M(p))-(z-p)\lfloor C_M(p)T\rfloor}{B}
                                    =u^2+o(1)
$$
por [285, (7)]. Esto prueba (3).

### 4. Copias en tubos de la losa

Para $D$ suficientemente grande fijamos $I_y=[y-D^{1/4},y+D^{1/4}]$. En la losa $0\le w\le T$ de tiempos reducidos, la fila $i$ tiene coordenada $(i-C_M(p)w)/(2R)$. En una copia por destino conservamos las marcas con coordenada a distancia a lo sumo $D$ de $y$ y completamos el resto por relojes privados independientes, también fuera de la losa. La copia tiene la ley original y las copias de grupos separados son conjuntamente independientes.

En cada ambiente por separado, si una trayectoria hacia la fila final de $y$ sale de esa franja, [286, (1)] en su versión de trayectorias, con marco trasladado en $\lfloor2R y\rfloor$, da para su puntaje dividido por $B$ la cota
$$
                C Z_T-kD,\qquad k>0 .
$$
En efecto su oscilación transversal es al menos $2D-O(R^{-1})$ y el peso del extremo final es acotado. La cota simultánea incluye todos los caminos y cobros. Así salvo probabilidad $\le C_jD^{-j}$ el mayorante es $\le-kD/2$. Por otra parte, por (2) y una unión en $O(1+D^{1/4})$ cajas,
$$
              \Pr\{\inf_{x\in I_y} Q(x;y)\le-kD/3\}\le C_jD^{-j},
$$
pues $(x-y)^2\le\sqrt D$. Por [288] y Portmanteau con este margen, la probabilidad de que algún premio completo normalizado en esa sección sea $\le-kD/2$ o falte acceso tiene límite superior $\le C_jD^{-j}$ en cualquiera de los dos ambientes. En el éxito en ambos, para todos esos $x$ los óptimos se quedan dentro del tubo. El premio restringido usa sólo las marcas retenidas, incluida la de cada avance. Se pueden trasladar los recorridos de una copia a la otra, por lo que los premios completos coinciden.

Extraemos un límite conjunto de los campos interpolados originales y de todas las copias de la lista, por ajuste marginal en producto finito. Las marginales y la independencia entre grupos se conservan. Por la aproximación de [288], la probabilidad en el límite de que la distancia uniforme entre la sección original y la copia en $I_y$ sea positiva es $\le C_jD^{-j}$. Se aplica Portmanteau al abierto donde la distancia supera cada umbral positivo y se baja éste a cero. No se requiere una unión sobre los destinos para esta cota.

Tomamos la ley conjunta independientemente del browniano. Con $\xi_y$ la sección de la copia en $I_y$ usamos el máximo de $\beta(x)-\beta(y)+\xi_y(x)$ en $I_y$, truncado a $[-D,D]$. El costo de los recortes de radio $D^{1/4}$ y de valor $D$ de la corriente verdadera es $\le C_jD^{-j}$ por los momentos del §3. La igualdad de secciones da (4). Para $D$ acotado se usan datos y variables constantes ampliando los $C_j$. $\square$

---

<a id="capitulo-290"></a>

## [290] Identificación del paisaje con reloj a radio finito

Usamos el teorema abstracto de comparación de la línea de densidad fija. Se trata de un insumo sobre campos continuos con prueba propia y lectura independiente. Podemos verificar la mayor parte de los requisitos de la referencia tomando un solo régimen ya cubierto por el tomo I del eje. Indicamos también la referencia directa. La conclusión no requiere el teorema de convergencia de OSBD en el interior.

### 1. Teorema en tiempo físico

Con la notación de [288], a lo largo de toda sucesión determinista $M,T\to\infty$, $p\to-1$, sea $B=B_p(T)$ y
$$
 \begin{aligned}
 i&=\lfloor C_M(p)Ts+2B^2 x\rfloor,\qquad
 j=\lfloor C_M(p)Tt+2B^2 y\rfloor,\\
 F_T(x,s;y,t)&=\frac{H^+_{M^2Ts,M^2Tt}(i,j)+Mp(j-i)-M^2T(t-s)v(Mp)}
                       {MB}.
 \end{aligned}
$$
Entonces en $\mathcal D=\{s<t\}$,
$$
     \boxed{\displaystyle\widetilde F_T\ \Rightarrow\
            \mathcal L\quad\text{en } C_{\rm loc}(\mathcal D).}      \tag{1}
$$
Aquí $\mathcal L$ es el directed landscape en la normalización de [Dauvergne, Ortmann y Virág, definición 10.1](https://arxiv.org/pdf/1812.00309v7#page=53). Hay acoplamiento de todos los experimentos de la sucesión con un solo paisaje, de forma que $F_T$ y su versión sin piso se aproximan al paisaje uniformemente en todo compacto en probabilidad. En la versión con piso hay convergencia en cada norma fija del error en ese acoplamiento.

### 2. Comparación abstracta que se usa

Las referencias locales de esta sección parten de `../avances/auditoria_kpz/` al consultar desde la raíz del eje el 14 de diciembre. Indicamos los 16 primeros caracteres SHA-256 de las pruebas leídas.

| Archivo en prueba | Versión | Uso |
|---|---|---|
| 70 interfaces | 1cf4752eab6f1feb | Hipótesis, teorema de comparación, (TV) |
| 71 barreras | 34052a0a5bb94c28 | (Barreras) y (Lectura) |
| 72 transicion | facb095b5bc658a2 | (Paso), (Losa), (Transición) |
| 73 referencia | f04608ef9a2e3e78 | (Adj) por inversión de TASEP |
| 75 tubos | b8f4c029dc71e30d | Ruta alternativa de la referencia, (Cinco) y (Copias) |

El dictamen de la auditoría [DFK], corte 6a3f4c124fae1a2c, registraba como verificadas L01–L16 y la referencia R01–R07, con las lecturas de la losa [DFK], d3e1b556ecdbc404, y de la referencia [DFK], 39511ecb3f973a3b. La revisión integral de su aplicación interior estaba abierta. En la presente edición usamos el argumento sólo hasta (Transición). La caracterización final de aquel corte se sustituye en el §4. Las letras $A,R$ en esta sección distinguen la ley candidata de la de referencia, y $P_t h(y)=\sup_x\{h(x)+P(x,0;y,t)\}$.

**Insumo.** Dos campos continuos $A,R$ con las propiedades 1 a 4 de [289, §1] tienen, para cada duración $t>0$ y para cada perfil $f$ finito en una lista finita no vacía e inactivo fuera de ella, la misma ley de $P_t f$ en $C_{\rm loc}(\mathbb R)$, si además la referencia satisface, con $\mu$ la ley de $z+\beta$ integrada en $dz$ de Lebesgue,
$$
 \int\mu(dh)\,\mathbb E\Psi(h,R_t h)
     =\int\mu(dk)\,\mathbb E\Psi(-R_t(-k),k)                       \tag{2}
$$
para todo test boreliano no negativo. En cada integral el núcleo es independiente del perfil.

Verificamos el alcance del insumo al trasladarlo. En 70 se piden (Par) a todas las duraciones y (Est), (Tubos) sólo para duraciones hasta uno, siempre en las coordenadas de la losa de esa duración. Se cumple esto para $A$ por [289] aunque $A$ todavía no se sepa invariante por cambios de escala. La difusividad es 2 y la respuesta media a una entrada de deriva $2u$ es $+u^2$. En el cómputo de momentos de 70, el cambio de precio de entrada corresponde a esa deriva, y la identidad (Salto) tiene exponente $(p_1^3-p_2^3)/3$ en sus dos variables formales. Requiere la ley conjunta de los incrementos de salida y la respuesta para derivas en un intervalo. La independencia en [289, (4)] es para grupos enteros y el reemplazo es exacto salvo excepción. Esto permite tests borelianos de los incrementos intermedios en (Huecos), incluso para listas crecientes. El paso a (TV) usa la convolución por los incrementos gaussianos exteriores, con radio de localización de orden raíz de la longitud de cada hueco.

En 71 la lista localizada se fija antes de las decisiones de lectura. En particular, no se utiliza un acoplamiento distinto para cada salida elegida en la marcha. La restricción de un tramo al evento de las decisiones se estima como medida sin normalizar y sólo se suma sobre sus finales posibles. Los cambios de perfil usan auxiliares al menos a dos celdas de los del prefijo, con distancia mayor que el doble del radio. La cota de (Barreras) es para cuatro traslaciones promediadas. Con $l=d^{2/3}$, en un paso de duración $d$, el exponente tras el pago vertical y la unión en celdas es $6(0.4851)-1-0.02-2(0.01+0.9702)/100=1.870996>9/5$ en $l$. En 72 sólo se requiere el supremo exterior de esos promedios a lo largo de la partición. El costo total a duración $t$ fija queda $O_t(d^{1/5})$. Se quitan los promedios por continuidad tras el telescopio. La igualdad de leyes de salida procede de la desintegración en niveles de masa finita y el soporte pleno de $\mu$ en la norma ponderada por $1/(1+|x|)$ sobre los perfiles sublineales continuos, seguido de aproximación decreciente de las entradas singulares. No se toma todavía una ley conjunta en entradas diferentes.

### 3. Referencia y nivel absoluto

Tomamos $R$ con la ley del directed landscape. Para obtener las cuatro propiedades de [289] en la referencia basta escoger una sucesión testigo $M\to\infty$, $p=p_M$, $T=M^2$, luego $\ell=M^2$, $K=T$ en [209]. En este caso $B/T^{1/3}\to1$ por [285, (8)]. En el campo de [209, (1)] con semilla y tiempos abiertos a izquierda se reemplazan las coordenadas espaciales por las originales multiplicadas por $B^2/T^{2/3}$ y la altura por $T^{1/3}/B$. Son exactamente las filas y el centro de este capítulo, sin piso. El acoplamiento de [209, (2)] se aplica en cualquier compacto algo mayor. El paisaje reflejado tiene la misma ley por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). Con el acceso y la interpolación de [288], la ley obtenida es la de $R$. Así [289] se aplica a $R$. Esta verificación usa el acoplamiento de [87] en un único régimen de grado uno, que no depende de esta identificación. Para las propiedades que requiere 70, basta también la verificación directa en 73 y los cinco premios de 75 para la referencia, con último paso browniano y su límite conjunto. En esa vía sólo se requiere la ley de incrementos de salida a deriva nula, además de la media en cero para las distintas derivas.

Resta (2). Reseñamos la verificación de 73 porque la invariancia de incrementos por sí sola perdería la información del nivel. En TASEP de pendientes simétricas $\pm1$, cada máximo local baja dos a tasa uno. Escribamos $H_s^\circ=H_s-H_s(0)$ y $C_s=H_s(0)-H_0(0)$. En un anillo par con igual cantidad de cada signo, la ley uniforme es invariante por igualdad del número de máximos y mínimos. Revertir las transiciones y negar el perfil recupera la dinámica y conserva la cantidad de intercambios en el origen. Por tanto
$$
  (H_0^\circ,H_s^\circ,C_s)
        \ \stackrel{\rm ley}=(-H_s^\circ,-H_0^\circ,C_s).
$$
En la recta se obtiene la misma identidad partiendo de incrementos independientes simétricos y $H_0(0)=0$. A $s$ fijo, la localización en una ventana cuyo radio crece se justifica por la suma de $C_0(Cs)^m/m!$ sobre las posibles longitudes $m$ de cadenas de influencia que llegan del exterior. Las pendientes iniciales en ventanas finitas convergen por muestreo sin reemplazo.

Con $s=2\varepsilon^{-3/2}t$, espacio $2x/\varepsilon$, se suma $\varepsilon^{-3/2}t$ a la altura final y se multiplica la altura por $\sqrt\varepsilon$. La entrada reescalada converge al browniano de varianza 2 en la norma sublineal del §2. Basta el principio de invariancia en compactos y la cota maximal en coronas diádicas de radios $\ge2^J$, de probabilidad $\le C\eta^{-2}2^{-J}$ para superar $\eta$ en el cociente ponderado. Mediante representación casi segura en ese espacio se tiene una envolvente lineal común, por lo que hay convergencia en el espacio de hipógrafos de [Matetski, Quastel y Remenik, §3, teorema 3.8 y definición 3.12](https://arxiv.org/pdf/1701.00018v3#page=19). Aplicando ese teorema condicionalmente en cada sucesión de entradas convergente y la [representación del punto fijo de KPZ, Dauvergne y Zhang, (6)](https://arxiv.org/pdf/2412.13032v3#page=4), la entrada y la salida convergen en listas finitas conjuntamente a $(\beta,R_t\beta)$ con el núcleo independiente de $\beta$. En efecto, se integra la convergencia condicional de las esperanzas de tests continuos acotados contra los tests de entrada.

Incluyendo el origen en las listas de salida, para $X=(R_t\beta)(0)$ y $\gamma=R_t\beta-X$ se concluye
$$
                  (\beta,\gamma,X)\stackrel{\rm ley}=(-\gamma,-\beta,X).
$$
La tercera componente se centra del mismo modo a ambos lados. En el miembro izquierdo de (2) esto sustituye $(z+\beta,z+X+\gamma)$ por $(z-\gamma,z+X-\beta)$. Cambiando a $w=z+X$ en Lebesgue a realización fija se obtiene $(w-R_t\beta,w-\beta)$. Con $k=w-\beta$ se tiene $w-R_t\beta=-R_t(-k)$, lo que prueba (2) por Tonelli sin suponer independencia de $\gamma$ y $X$.

### 4. Del operador al campo

Para todo límite $A$ de [288] el insumo da $A_t f\stackrel{\rm ley}=R_t f$ para cada entrada finita del §2. Por la objeción O91 a la demostración citada originalmente para la identificación conjunta, usamos los capítulos 376 y 377 del tomo XX. Se dispone ya de núcleos continuos, composición, estacionariedad temporal, independencia entre intervalos y la cota parabólica de [289]. El capítulo 377, §6, aplica el intercambio a la igualdad de cada transición y obtiene las acciones conjuntas del horizonte. Las penalizaciones del capítulo 376, §§3 y 4, recuperan la misma ley de toda lámina y luego del campo continuo. Se tiene así (1) por ajuste y unicidad a lo largo de cualquier sucesión.

Finalmente usamos representación de Skorokhod en $C_{\rm loc}$ y, condicionalmente en cada interpolación, recuperamos los relojes con su ley condicional regular. Se puede hacer conjuntamente a lo largo de la sucesión por producto condicional, pues el espacio de las configuraciones de Poisson en filas numerables es boreliano estándar. Se conservan las leyes de cada experimento, sin exigir independencia entre experimentos. Por [288, (2)] el error de interpolación tiende a cero en cada norma fija en todo compacto y los momentos superiores de los supremos de las interpolaciones están acotados. Por tanto la convergencia uniforme de las interpolaciones en el acoplamiento vale también en esas normas. La falta de acceso tiene probabilidad tendiente a cero y eso da la afirmación sin piso. $\square$

La altura física obtenida en general usa $MB_p(T)$ y las filas usan $2B_p(T)^2$. La identificación de la ley a estas escalas es independiente del equivalente absoluto de $B_p(T)$ fuera del alcance de [285, (8)].

---

<a id="capitulo-291"></a>

## [291] Tres cartas y Tracy–Widom en un régimen superpolinómico

Obtenemos las unidades del tomo I en una región que excede simultáneamente todos los grados fijos. Fuera de ella el mismo resultado tiene unidades determinadas por secantes de la velocidad. Vale también a cortes de tiempo físico y para todas las convenciones de visita y perfil de [247].

### 1. Las tres formulaciones

Sean $K,\ell\to\infty$ deterministas sin relación de crecimiento, $K$ real. Volvemos a la convención del tomo I para la duración **física** $T$ y ponemos
$$
 \begin{aligned}
 M&=\sqrt\ell,\qquad T=K\ell,\qquad c=\ell^{-1},\\
 b_\ell&\in\partial^+g(\ell),\quad c_\ell=g(\ell)-\ell b_\ell,\quad
 r=r(c)=-c_\ell,\quad p_M=r/M,\\
 B&=B_{p_M}(K),\qquad S_K=MB,\qquad W_K=2B^2,\qquad w_K=\ell W_K .
 \end{aligned}                                                       \tag{1}
$$
El apoyo se elige determinísticamente. Por [208, (3)–(4)] y la regularidad de primer orden usada en [271], $b_\ell=v(r)$, $C_M(p_M)=1$, $p_M\to-1$. Para $z=(x,s;y,t)$, $s<t$, consideremos en los mismos relojes los siguientes campos.

* **Cortes físicos.** Tiempos $u=Ts,\ v=Tt$, columnas $i=\lfloor Ks+W_K x\rfloor,\ j=\lfloor Kt+W_K y\rfloor$. Desde el perfil $P$ de [59] en $[i,j]$, tomamos
$$
 U^P(z)=\frac{H^P[i,j](u,v)-T(t-s)b_\ell+r(j-i)}{S_K}.              \tag{2}
$$
Fijada una tolerancia determinista $E_K=o(W_K)$, se permiten perturbaciones de módulo a lo sumo $E_K$ en los dos índices, con los índices efectivos en el centro.
* **Visitas.** Ponemos $i=\lfloor Ks\rfloor,\ j=\lfloor Kt\rfloor,\ u=i\ell+w_K x,\ v=j\ell+w_K y$. Para la visita obligatoria a todas las filas de $(i,j]$, en esa banda temporal,
$$
 \mathcal H(z)=
  \frac{K^{\rm raw}_{(i,j]}(u,v)-b_\ell(v-u)-c_\ell(j-i)}{S_K}.    \tag{3}
$$
* **Perfiles del tomo I.** Con $\tau/w_K,\sigma/S_K\to1$ deterministas, sean $i=\lfloor Ks\rfloor,\ j=\lfloor Kt\rfloor,\ u=Ts+\tau x,\ v=Tt+\tau y$. Ponemos
$$
 B^P(z)=\frac{H^P[i,j](u,v)-K g(\ell)(t-s)-b_\ell\tau(y-x)}
                    {\sigma}.                                      \tag{4}
$$

En (2) y (4) son admisibles todos los perfiles entre la semilla y el plano. En (2)–(4) se permite además cambiar ambos tiempos en hasta $D_K=o(S_K)$ sin cambiar el centro e incluir o excluir la marca de cada extremo. Las tolerancias son deterministas. Escribimos $H^P$ para la altura cruda, que puede valer $-\infty$, incluyendo ambas columnas de la banda, con actualización en la columna de llegada.

**Teorema.** Hay un acoplamiento de toda la sucesión con un mismo directed landscape $\mathcal L$ en que si $L(x,s;y,t)=\mathcal L(-x,s;-y,t)$,
$$
 \boxed{\displaystyle
       U^P\to L,\qquad \mathcal H\to\mathcal L,\qquad
                    B^P\to\mathcal L}                              \tag{5}
$$
uniformemente en probabilidad en cada compacto de $\mathcal D$, simultáneamente en perfiles y elecciones admisibles, incluso dependientes del ambiente. Ambos paisajes tienen la misma ley. Con piso cero antes de centrar, el error uniforme tiende a cero en toda norma fija, con la interpretación de supremo del §2. Las interpolaciones multilineales sobre mallas deterministas de paso tendiente a cero para selecciones medibles, con piso o completando los fallos de acceso por valores reales, convergen conjuntamente en ley en la topología uniforme en compactos. Se conservan las leyes de los relojes en cada índice de la sucesión.

Para la caja de $k$ columnas, $k$ entero con $k,\ell=t/k\to\infty$, tomamos (1) con $K=k$. En la altura final se tiene
$$
           \boxed{\displaystyle
       \frac{h_P(t,k)-kg(t/k)}{\sqrt\ell\,B_{p_M}(k)}
                          \ \Longrightarrow\ {\rm TW}_{\rm GUE}.}  \tag{6}
$$
La ley se afirma para cualquier elección medible de los perfiles. El error simultáneo entre los perfiles extremos, medido en la misma unidad, converge a cero en probabilidad. Con piso hay convergencia de todos los momentos fijos.

En particular existe una constante $\zeta>0$ tal que en el régimen
$$
       \boxed{\displaystyle
          \log K\le R(M)=\exp(\zeta\log M/\log\log M)}                \tag{7}
$$
puede usarse en **todas** estas fórmulas $B=K^{1/3}$, y en (6) con (7) para $K=k$ el divisor es $\sqrt t\,k^{-1/6}$. Para cada $a_0$ fijo se admite $\log K\le(\log\ell)^{a_0}$. La conclusión sin (7) usa todavía (1).

### 2. Traslado desde la semilla

Por [285, (5)] se cumple $B=K^{1/3+o(1)}$ y por tanto
$$
 \frac{W_K}K\to0,\qquad
 \frac{1+|c_\ell|}{S_K}\to0,\qquad
 \frac{\log(2+T)}{S_K}\to0 .
$$
La última cota usa $\log T=\log K+2\log M$ y $B\ge dK^{8/25}$. En particular $S_K=o(T)$. Por [290] con tiempo reducido $K$ se tiene (2) para la semilla sin perturbaciones y tiempos abiertos a izquierda, con el paisaje que llamamos $L$. Definimos $\mathcal L$ por reflexión simultánea de los espacios. Tiene la misma ley por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108).

Sea $\mathcal C$ un compacto de $\mathcal D$. Para cada una de las tres cartas, todas las filas y todos los tiempos implicados tienen módulo $\le C_{\mathcal C}T$, las duraciones son comparables con $T$ y los anchos en columnas son comparables con $K=o(T)$. Aquí se usaron $w_K/T=W_K/K$ y los márgenes de (1). Consideremos una banda nominal cerrada de columnas $[a,b]$, con los índices efectivos, y tiempos nominales $u,v$. El centro de comparación es
$$
                    b_\ell(v-u)+c_\ell(b-a).                       \tag{8}
$$
En [247, (2)] con $t_*=C'_{\mathcal C} T$ tomamos intervalos comunes interior y exterior, retrayendo y extendiendo $D_K+1$ a cada lado. Se cumple su condición sobre las longitudes con los mismos $a,b$. En el éxito los premios de cualquier perfil de la banda, los de las visitas completas a ella y los de la semilla nominal con convención de [290] son finitos y distan entre sí a lo sumo
$$
                     C_A(\log(2+T)+D_K+1).
$$
Para las visitas basta la monotonía por inclusión entre ambos intervalos y la cota superior de la semilla. La excepción común tiene probabilidad $\le C_{\mathcal C,A}T^{-A}$ para todo $A>0$ fijo.

La semilla nominal con el centro (8) se representa en [290] con puntas
$$
 \left(\frac{a-u/\ell}{W_K},\,\frac uT\right),\qquad
 \left(\frac{b-v/\ell}{W_K},\,\frac vT\right).
$$
Estas coordenadas dan exactamente las filas elegidas. Para (2) están a $o(1)$ de las puntas indicadas, incluido el error de piso. Para (3) tomamos $a=i+1$, $b=j$. Las coordenadas espaciales son $-x+1/W_K,-y$ y los tiempos difieren de $s,t$ en $O_{\mathcal C}(K^{-1}+W_K/K)$. El centro de (3) excede al de (8) en $c_\ell$ por la columna abierta a izquierda. Para (4) tomamos $a=i,\ b=j$. Las coordenadas espaciales son $-x\tau/w_K,-y\tau/w_K$ con errores $O(1/W_K)$ y los tiempos son $s,t$ con errores $O_{\mathcal C}(\tau/T)$. La diferencia entre el centro de (4) y (8) es $c_\ell(K(t-s)-(j-i))$. De esta forma los costos de centro son $O(M)$ incluso cuando $\ell$ es mucho mayor que $K$.

Todo queda dentro de un compacto determinista ligeramente ampliado. El costo de las elecciones en el éxito dividido por $S_K$ tiende a cero. Aplicamos la aproximación uniforme de [290] allí, con la continuidad uniforme del paisaje y $\sigma/S_K\to1$. Se obtiene (5). Con piso, la oscilación del paisaje en los desplazamientos que tienden a cero converge a cero en norma $q$ por dominación por su supremo, de momentos finitos por [288] y [290]. Sobre el fallo de [247], los premios con piso quedan entre cero y el conteo total de marcas en $O_{\mathcal C}(T)$ filas en un intervalo de duración $O_{\mathcal C}(T)$, de norma $2q$ a lo sumo $C_{\mathcal C,q} T^2$. Los centros son de orden $O_{\mathcal C}(T)$ pues $M K\le T$. Por Hölder basta tomar $A>4q$ para pagar esa excepción. Los supremos admiten envolventes medibles con los dos perfiles extremos, los intervalos extremos y las listas finitas de marcas, como en [247, §5] y [288, §4]. Se puede usar la norma exterior para cualquier subfamilia sin hipótesis de medibilidad. El paso a interpolaciones sigue de convexidad en cada celda y la continuidad del mismo paisaje en el compacto ampliado.

### 3. Una altura y los dos divisores

En (2) tomamos la columna inicial 0 y la final $k-1$ con tiempos $0,t$, usando la tolerancia de una fila. El centro (8) es
$$
                    b_\ell t+c_\ell(k-1)=k g(t/k)-c_\ell.
$$
La diferencia dividida por $S_k$ tiende a cero. También se podría usar $tG((k-1)/t)$ en vez de $k g(t/k)=tG(k/t)$, porque las pendientes de apoyo de $G$ en ambas direcciones son de orden $O(M)$ por [208, (3)–(4)]. El valor del paisaje en $(0,0;0,1)$ tiene la ley de Tracy–Widom GUE por [Dauvergne, Ortmann y Virág, definiciones 10.1, 8.1 y teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15). Esto prueba (6) y la versión de momentos.

Finalmente, (7) da $B/K^{1/3}\to1$ por [285, (8)]. En (2)–(4) se sustituye el nuevo ancho multiplicando las dos variables espaciales por la razón de anchos y manteniendo el centro de los puntos así representados. La razón tiende a uno y se puede pasar a un compacto mayor y usar continuidad. Los divisores difieren por un factor tendiente a uno. Esto prueba la conclusión con las unidades del tomo I. Como $R(M)/(\log\ell)^{a_0}\to\infty$, se obtiene la región indicada. En cambio $\log k$ es de orden $M^2$ para $k=\lfloor t/\log t\rfloor$ y de orden $\exp((1+o(1))M^2)$ para $k=\lfloor t/\log\log t\rfloor$. Ambas sucesiones caen fuera de (7). $\square$

---

<a id="capitulo-292"></a>

## [292] Equivalencia entre normalización y curvatura en todos los radios

La ley a escala de radio finito permite una reducción en las dos direcciones. La parte necesaria usa sólo la semilla puntual y funciona incluso si se ignora la existencia de una segunda derivada clásica. Escribimos $V_M,C_M,D_h,B_p$ como en [284]–[285] y $p_M=r(M^{-2})/M$.

### 1. Equivalencias

Las siguientes afirmaciones son equivalentes.

1. Para toda sucesión determinista de enteros $k\to\infty$ y de $\ell=t/k\to\infty$, la semilla de [59] satisface
$$
       \frac{h_S(t,k)-k g(\ell)}{\sqrt\ell\, k^{1/3}}
                  \ \Longrightarrow\ {\rm TW}_{\rm GUE}.           \tag{1}
$$
2. Se cumple [291, (5)–(6)] con $B=K^{1/3}$ para todas las sucesiones allí consideradas.
3. Para $M,K\to\infty$ sin restricción se tiene $B_{p_M}(K)/K^{1/3}\to1$.
4. Para $M\to\infty$, $h\downarrow0$ sin restricción se tiene $D_h(p_M)\to2$.
5. Para esos mismos límites,
$$
           D_h(p)=2/|p|^3+o(1),\qquad
           \frac{C_M(p+h)-C_M(p)}h=2/|p|^3+o(1)                   \tag{2}
$$
localmente uniformemente en $p<0$.
6. En algún semieje de precios $r<-r_0$, $v'$ es localmente absolutamente continua y
$$
        \lim_{m\to\infty}\operatorname*{ess\,sup}_{r<-m}
                   \left|\,|r|^3 v''(r)/2-1\right|=0.              \tag{3}
$$
Aquí $v''$ en (3) es la derivada casi por doquier. En particular si se sabe por otra prueba que $v\in C^2$ en ese semieje, (3) equivale al equivalente puntual ordinario $v''(r)\sim 2/|r|^3$. Bajo cualquiera de las seis condiciones, donde exista la segunda derivada clásica al acercarse al eje se tiene ese equivalente.

**Demostración.** La segunda implica la primera. Para la recíproca hacia la tercera sea $K=k$ entero. La variable en (1) es la de [291, (6)] multiplicada por $\lambda=B_{p_M}(k)/k^{1/3}$. Se puede usar piso pues el acceso falla con probabilidad tendiente a cero. La ley límite real $W$ en [291, (6)] no es la masa en cero. Si sobre una subsucesión $\lambda\to0$, por ajuste se obtendría esa masa. Si $\lambda\to\infty$, tomando $\delta>0$ con $\Pr(|W|>\delta)>0$ y usando Portmanteau se perdería el ajuste. Para un límite finito positivo $\lambda_*$ se tendría $\lambda_*W\stackrel{\rm ley}=W$, que por iteración hacia cero exige $\lambda_*=1$. Esto prueba la tercera para enteros, y la monotonía de $B$ entre enteros consecutivos la da para $K$ real.

La tercera implica la segunda por la sustitución de escalas de [291, §3], cuyo único requisito para ese paso es el cociente tendiente a uno.

La tercera equivale a la cuarta por [285, (7)]. En una dirección basta $h=1/B_{p_M}(K)$. En la otra, para cualquier $h\downarrow0$ tomamos $K=4h^{-2}/w_h(p_M)\to\infty$, pues $w_h$ está acotado y es positivo, y el reloj da exactamente $B=1/h$.

Para pasar de la cuarta a la quinta ponemos
$$
 \bar M=M/\sqrt{C_M(p)},\qquad
           \bar p=Mp/\bar M,\qquad \bar h=Mh/\bar M.
$$
La relación $v'(Mp)=\bar M^{-2}$ y la inversa única de [271] dan $\bar p=p_{\bar M}$. Además $\bar M/M\to|p|$ localmente uniformemente en el sentido de diferencia tendiente a cero. Denotando con superíndice el parámetro de la diferencia simétrica, por cambio de unidades
$$
          D_{\bar h}^{\bar M}(\bar p)
                   =(\bar M/M)^3 D_h^M(p).
$$
La cuarta prueba la primera parte de (2) para cualquier sucesión de precios en un compacto negativo. La segunda se deduce por [284, (2)] con desplazamiento uno. El regreso a la cuarta se obtiene con $p=p_M\to-1$.

La segunda parte de (2) en un entorno de $-1$ asegura que para todo $\varepsilon>0$, $M$ suficientemente grande y $0<h\le h_0(\varepsilon)$, el cociente correspondiente en $p=-1$ está entre $2-\varepsilon$ y $2+\varepsilon$. Si fallara la uniformidad se elegiría una sucesión con $M\to\infty,h\to0$. Es decir, para $r=-M$ y $s=M h$,
$$
    2-\varepsilon\le
       |r|^3\frac{v'(r+s)-v'(r)}s
                                      \le2+\varepsilon .           \tag{4}
$$
Tomando primero $\varepsilon=1$, se obtiene Lipschitz local en un semieje, y volviendo a todo $\varepsilon$ y haciendo $s\downarrow0$, se deduce (3). Esto incluye el control en todos los puntos de existencia de la derivada, incluso los excepcionales para la medida de Lebesgue. Por último, desde (3) con la continuidad absoluta, para $p$ en un compacto negativo y $|u|\le h$ se integra $M^3v''(M(p+u))$ contra el promedio uniforme en $[0,h]$ o el núcleo triangular $(h-|u|)_+/h^2$. Resultan los dos cocientes de (2) con los errores afirmados. $\square$

No basta un equivalente casi por doquier de una densidad si la medida de curvatura admite además una parte singular. En la condición sexta se descarta ésta explícitamente.

### 2. Consecuencias de una cota sumable y empalme condicional

Si se obtiene [285, (9)] en un compacto que contenga a $-1$ en el interior, se prueba la condición cuarta por [285, §3] y por tanto todo el objetivo B. Además $v\in C^2$ en un semieje por la suma uniforme a $M$ fijo. Con $M=c^{-1/2}$,
$$
             G''(c)\sim -M^3/2,\qquad
       \chi(r(c))\sim M^2,\qquad
       \sigma(c)\sim M^{1/3},\qquad \tau(c)\sim 2M^{-4/3}.             \tag{5}
$$
Aquí $\chi$ es la varianza espacial por sitio de los gradientes sumados, y $\sigma^3=v''\chi^2/2,\ \tau=2\sigma^2/\chi$. Para la existencia de $\chi$ a cada precio fijo suficientemente negativo usamos la revisión de 285, §6 de `revision_285.md` y su segunda revisión [Var]. La hipótesis (9) compara las amplitudes en dos longitudes de razón entre uno y dos evaluando en la misma subventana. El error es sumable diádicamente. Se pasa a la varianza por (1) de [279] con un orden mayor que dos y se identifica el equivalente por [279, (3)]. Las demás fórmulas se deducen de [285, §3].

**Empalme.** Supongamos el objetivo B y las siguientes afirmaciones de la línea interior, con las definiciones de 74 y 76 en la auditoría indicada en [290].

* Hay curvatura clásica $v''>0$ continua y $\chi$ existe, positiva y continua en el interior.
* Para cada sucesión de precios en un compacto interior se tiene el teorema de semilla para el campo con sus escalas y centro exacto, en la formulación (Campo-OSBD) de 74 con (Paisaje) y la aproximación uniforme en probabilidad de 76, línea 9.

Entonces para toda sucesión determinista de tiempos físicos $T$ y de enteros $k\to\infty$ con $\limsup (k-1)/T<1$, sea $c=(k-1)/T$ para cada elemento de la sucesión. A lo largo de ella
$$
         \frac{H^+(T,k-1)-T G(c)}{\sigma(c) T^{1/3}}
                               \ \Rightarrow\ {\rm TW}_{\rm GUE}.  \tag{6}
$$
Hay además convergencia del campo de semilla al paisaje en las coordenadas
$$
  i=\lfloor cTs+\tau(c)T^{2/3}x\rfloor,\qquad
  j=\lfloor cTt+\tau(c)T^{2/3}y\rfloor
$$
con centro $T(t-s)v(r(c))-r(c)(j-i)$ y divisor $\sigma(c)T^{1/3}$, por aproximación en probabilidad en compactos con campos continuos convergentes en ley.

En efecto en cada subsucesión se puede extraer otra en que $c$ tiende a un punto de $[0,1)$. En un límite positivo se aplica la hipótesis interior, con precios en un compacto por continuidad de la inversa. Para $c\to0$ las hipótesis y §1 dan (5), pues la primera hipótesis interior permite pasar del esencial al puntual en el resultado de §1 y asegura la existencia de $\chi$ en [279]. Tomamos $K=k-1$, $\ell=1/c$ en la segunda condición de §1. La razón de anchos $\tau(c)T^{2/3}/(2K^{2/3})$ y la de divisores $\sigma(c)T^{1/3}/(M K^{1/3})$ tienden a uno. Se aplica [291, (2)] a las coordenadas espaciales multiplicadas por la primera razón. El centro usa el avance verdadero en ambos casos. La continuidad y el acceso simultáneo justifican el paso. La identidad $T v(r(c))-r(c)(k-1)=T G(c)$ prueba (6). El argumento por subsucesiones puede formularse en distancia acotada Lipschitz de las leyes de aproximantes continuos, usando extracción dentro de cada compacto y aproximación en probabilidad. Se puede fijar una misma interpolación multilineal de malla tendiente a cero. En cada subsucesión extraída, la distancia al aproximante continuo sobre un compacto es a lo sumo el error de los crudos en un compacto mayor más el módulo de continuidad del aproximante al diámetro de celda. Ambos tienden a cero en probabilidad por la proximidad uniforme y el ajuste. No se afirma aquí la extensión de los perfiles del eje en la parte interior.

Se usan de la auditoría de densidad fija los capítulos `74_osbd.md`, 408431ab65a73087, líneas 5–26, y `76_conclusion.md`, 831245e42aff7668, líneas 1–23, con la segunda lectura [DFK], 78ce06ab8ee387bf, el 14 de diciembre. La aplicación de aquellos teoremas se enuncia como hipótesis. Las equivalencias de §1 no la requieren y siguen dejando abierta la condición cuarta para $\log(1/h)>R(M)$.
