# Matrices y paisaje de OSBD hasta el eje

**Una tasa de potencia uniforme en la dirección para la semilla**

**Manuscrito de investigación · Tomo XXII · 15 de diciembre de 2026**

## Resumen

Sea $0<c\le c_0<1$ y $K=cT\to\infty$. En las unidades exactas de [360] hay un acoplamiento de la semilla de OSBD con un directed landscape $\mathcal L$ tal que para cada compacto $\mathcal C$ de $s<t$ y cada $1\le p<\infty$ fijo,
$$
        \left\|\sup_{\mathcal C}|A^+-\mathcal L|\right\|_p
                            \le C_{p,\mathcal C,c_0} K^{-\rho_p},
                   \qquad \rho_p>0.
$$
En [399, (1)] se controla también el error absoluto en probabilidad en ventanas crecientes en las cuatro coordenadas. Allí la cota de momentos lleva el divisor $1+(t-s)^{1/3}$.

## Modelo y convenciones

Los relojes de Poisson de tasa uno son independientes por fila y aplican $h_i\gets1+\max(h_i,h_{i-1})$. Se parte de una única fila a altura cero. Se toma la parte positiva del valor antes del centrado en $A^+$. Para la composición se emplean los valores crudos, con $-\infty$ si falta acceso. El centro para el incremento real $j-i$ es $T(t-s)v(r)-r(j-i)$ con $r=-G'(c)$. La escala vertical es $\sigma(c)T^{1/3}$ y la transversal $\tau(c)T^{2/3}$.

## Alcances

La dirección y la fase son deterministas. Los errores son uniformes en estos parámetros. El acoplamiento puede depender de ambos. En los campos sin piso se estima por separado la probabilidad de que falte acceso en algún punto de la ventana. En las aplicaciones se puede fijar un mismo paisaje a lo largo de cualquier sucesión determinista. El exponente obtenido es suficiente para una tasa de potencia y queda abierta su optimización.

## Pruebas

[393] reemplaza por turnos los intervalos de una partición. El horizonte reducido de cada intervalo sigue dominando una potencia del inverso del paso. [394] representa las pruebas de diferencias de la hoja de Airy mediante restricciones sobre una curva. [395] permite introducir pesos de alturas y diferencias. La estimación vale al integrar para cada lista de intervalos, antes de dividir por la masa de una lista observada.

## Matrices

[396] explora las celdas próximas al máximo y trata primero consultas con origen común. En [397] se invierte la orientación de una columna y se controla la variación de las diferencias en la región explorada. Las columnas se estiman una a una en la ley original. [398] cierra la comparación para una cantidad creciente de parejas de orígenes y destinos, contando las repeticiones.

## Campo

[399] acopla las matrices de intervalos disjuntos y compone en cortes comunes. El costo de discretización se suma sobre la partición. Los módulos de continuidad permiten pasar de las lecturas a toda la ventana. Las colas fuera del suceso de comparación dan el control de los momentos con ese mismo acoplamiento.

## Dependencias

El tomo XX aporta la comparación de barreras y los módulos en coordenadas exactas. Las cotas de descuento y acceso provienen de los tomos XVIII y XX. La estrategia de las matrices procede de [DFK]. En [393], [395] y [397] se especifican las versiones consultadas y en los capítulos se separan los insumos del paisaje de las estimaciones físicas que requieren uniformidad al tender $c$ a cero. Las numeraciones remiten a las notas originales.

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

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

* **[Pareja]** *El logaritmo de dos visitas vecinas. Cálculo de la forma de OSBD cerca del eje*. Tomo XI de la investigación cerca del eje, diciembre de 2026.

* **[Ramas]** *Ramas y contactos cerca del eje. Caminos y transporte en el equilibrio de OSBD*. Tomo XII de la investigación cerca del eje, diciembre de 2026.

* **[Empalme]** *OSBD hasta el eje. Tracy–Widom GUE y directed landscape con centro exacto*. Tomo XIII de la investigación cerca del eje, diciembre de 2026.

* **[Calculo]** *Escalas y cálculo de los centros. Potencias, intervalos de confianza y estimación por tres semillas*. Tomo XIV de la investigación cerca del eje, diciembre de 2026.

* **[Cancelacion]** *Cancelación y anticoncentración en la forma física. Inversión de perfiles, dos premios exteriores y el resto de tres correcciones*. Tomo XV de la investigación cerca del eje, diciembre de 2026.

* **[Orden]** *El soporte de las omisiones en la forma de OSBD. Listas ordenadas, duración y precisión del centro de tres correcciones*. Tomo XVI de la investigación cerca del eje, diciembre de 2026.

* **[Potencia]** *Tasas del equilibrio cerca del eje. Contactos, transporte de alturas y aproximación browniana del perfil*. Tomo XVII de la investigación cerca del eje, diciembre de 2026.

* **[Frontera]** *Semilla y frontera temporal de OSBD. Límite desde el interior hasta el eje y precisión de las escalas físicas*. Tomo XVIII de la investigación cerca del eje, diciembre de 2026.

* **[Grupos]** *Grupos de visitas y forma física. El resto del centro de tres correcciones en OSBD cerca del eje*. Tomo XIX de la investigación cerca del eje, diciembre de 2026.

* **[Barreras]** *Barreras y cortes en el paisaje de OSBD. Identificación conjunta y tasa uniforme desde el interior hasta el eje*. Tomo XX de la investigación cerca del eje, diciembre de 2026.

* **[Pivotes]** *Ventanas con cambios en la forma de OSBD. Tres correcciones explícitas y un error de orden veintitrés décimos*. Tomo XXI de la investigación cerca del eje, diciembre de 2026.

* **[DFK]** Auditoría de OSBD a densidad fija. Pruebas, alternativas y segundas lecturas consultadas el 15 de diciembre de 2026. Las rutas de esas pruebas se leen desde `../avances/auditoria_kpz/`. Las huellas abreviadas identifican las versiones usadas en los capítulos. Los títulos con enlaces externos en el texto remiten a las fuentes primarias.

## Índice de la demostración

### I. Paso breve y comparación por integrales

- [393 · Intercambio a horizonte polinómico con tiempo reducido](#capitulo-393)
- [394 · Pruebas exactas para las diferencias de la hoja de Airy](#capitulo-394)
- [395 · Comparación con pesos integrados en una lista de intervalos](#capitulo-395)

### II. Una fila y varias columnas

- [396 · Una fila de la hoja con tasa de potencia hasta el eje](#capitulo-396)
- [397 · Columna y variación cerca del máximo sin cambiar de precio](#capitulo-397)
- [398 · Matrices con dimensión creciente y muchos orígenes](#capitulo-398)

### III. Composición en cuatro variables

- [399 · Potencia uniforme en ventanas crecientes del campo](#capitulo-399)

---

<a id="capitulo-393"></a>

## [393] Intercambio a horizonte polinómico con tiempo reducido

Preparamos una comparación a potencia en $K=cT$ para las matrices y el campo. Aislamos todos los controles del modelo que se usan antes de remuestrear la primera línea de la hoja de Airy. En particular el tiempo físico requerido por las estimaciones se mide aquí en múltiplos de $1/c$.

### 1. Marco y procedencia

Tomamos $0<c\le c_0<1$, la fase determinista común y la ley ordinaria de [381, §§1 y 5]. Escribimos $A$ para el campo crudo, $A^+$ para el campo con piso antes del centrado y $R$ para un paisaje independiente, en las unidades de [381, (1)] a horizonte reducido total $K$. Usaremos sólo los tiempos deterministas $s<t$ de una partición de $[0,1]$. En un corte se usa el mismo entero
$$
             i_t(x)=\lfloor\theta+Kt+\omega K^{2/3}x\rfloor
$$
en las dos losas adyacentes. La composición exacta y la independencia de las losas de OSBD valen para los crudos. Para una duración $w$ el horizonte de la losa es $S=wK$, su fase $\{\theta+Ks\}$ si empieza en $s$, y al pasar de las unidades de [381, (2)] a las totales se multiplican abscisas por $w^{2/3}$ y alturas por $w^{1/3}$.

La fuente es la auditoría de la línea de densidad fija, leída el 15 de diciembre en [DFK]. En lo sucesivo las huellas abreviadas son los primeros 16 caracteres SHA-256.

* N348, `alternativas/potencia_campo.md` e86719265f23ff2d, §§1–2 y 8, con sus lecturas N350 y N357 en `lecturas/`, `revisar_potencia_campo.md` c8e53f5e4572e34e §§1–2 y `impugnar_campo.md` 798d7ef2e2a9096b §§1–2 y 8.
* N340, `lecturas/potencia_matriz.md` 8a0facb392489219 §§3 y 8.3. N326, `lecturas/separacion_airy.md` 1fe42614bd6b9606 §6.2. Figuran verificados LZ1, LZ8 y LW1–9 en `DEPENDENCIAS.md` ec885105b1027ce4.

De esos argumentos tomamos el intercambio y la elección de potencias. Para los insumos físicos usamos [361], [381]–[383]. La cota local en el precio de N348 no se supone uniforme al divergir el precio físico. Tampoco se usará la comparación para matrices de dimensión fija de N340 como cota en dimensión creciente.

Para $l$ entero grande y $\epsilon>0$ suficientemente pequeño fijamos
$$
 \begin{gathered}
  d=1/l,\quad b=d^{2/3},\quad v=b^{-\epsilon},\qquad
    \gamma=d\lceil v^{-200}/d\rceil,\quad L=v^{600},\quad V=v^{610},\\
  q=b^{0.998},\quad h=b^{0.992},\quad r_0=b^{0.974},\quad
      \alpha_0=b^{0.497},\quad \eta=b^{0.494},\quad\beta=b^{0.485}.
 \end{gathered}                                                       \tag{1}
$$
En estas notas $b$ es la unidad espacial del paso breve, denotada por $\ell$ en N348, y $v$ un parámetro de tamaño. Se supone $K\ge b^{-A_*}$ con $A_*$ suficientemente grande fijo. Usamos $\mathcal E_*$ para errores de orden $O_N(b^N)$ a cada orden fijo requerido. Se pueden pedir primero un número finito de órdenes y aumentar luego $A_*$. Las potencias en $C v^C$ hasta fijar $\epsilon$ se acotan independientemente de ésta y de los órdenes de fallo. Se trabaja con $k\le v$ parejas deterministas $|x_i|,|y_i|\le v$.

### 2. Control en una losa

Para $P=A_{s,t}$ o $R_{s,t}$ ponemos $w=t-s\in[d,1]$, $b_w=w^{2/3}$. Con fallo $\mathcal E_*$ se tienen las cotas siguientes, para cualquier constante fija $D>0$, con constantes que pueden depender de ella.
$$
 \begin{aligned}
 P(x;z)&\le C v\sqrt{b_w}
                \big(1+(|z|-L)_+\big)^{1/4}-D|x-z|/\sqrt{b_w},\\
 P(z;z)&\ge-C v\sqrt{b_w}\qquad (|z|\le L).
 \end{aligned}                                                        \tag{2}
$$
La primera vale también con el peso en $x$. En efecto, en unidades de la losa centramos el peso de [361, (1)] en cada intervalo unitario $[j,j+1]$ de salidas. Conservamos el descuento $\ge c_1\min(u^2,S^{1/3}u)$ con $u=|x-z|/b_w$, aumentando en $O(1)$ la parte aleatoria por los redondeos, exactamente como en [381, §5]. Para $S$ grande esto da $D u-O_D(1)$ y se permite también el peso en la entrada. El piso diagonal en el intervalo sale de [383, (1)] por trasladar ambas posiciones juntas y absorber el traslado en la fase, con acceso salvo probabilidad $C\exp(-c_2 M^2 S)$, $M=c^{-1/2}$. En el paisaje basta la parábola con la fluctuación compensada. Para el techo desde un intervalo unitario se puede tomar el supremo compensado en radios $2^j$, $j\ge0$, en torno al intervalo, usando [383, (1)] de referencia y dividiendo por $2^{j/4}$. La suma conserva momentos de todo orden fijo y el crecimiento de potencia $1/4$ se absorbe en el descuento cuadrático con una constante aleatoria de momentos de todos los órdenes. La traslación simultánea es estacionaria.

En ambos casos la suma en los intervalos unitarios de salida de los fallos al umbral $v(1+(b_w|j|-L)_+)^{1/4}$ cuesta $C_p(1+L)v^{-p}/b_w$ para $p>4$. Análogamente en la entrada. Para el acceso diagonal sólo se une sobre $O((1+L)/b_w)$ intervalos. Basta aumentar el orden después de fijar $\epsilon$ y la precisión. Como $S\ge b^{3/2-A_*}$, esto prueba (2).

Para $w\ge\gamma$, en $|x|,|z|\le4L$, el crudo es real salvo $\mathcal E_*$, su módulo en valor está acotado por $C v^C$ y a todas las distancias $q\le a\le1$ su oscilación espacial en cada variable cuesta
$$
                            C v^C a^{0.4995}.                         \tag{3}
$$
Aquí y a continuación estas cotas se formulan sobre un mismo evento de probabilidad al menos $1-\mathcal E_*$. Se usa [383, (1)] en radio $4L w^{-2/3}\le4 v^{734}$, dominado por una fracción pequeña de $S^{1/3}$ tomando $A_*$ grande. Se toma exponente auxiliar $1/1000$, umbral $v$ veces la potencia del radio y unión en distancias diádicas, con el paso mínimo $q$ y constante si se excede el ancho uno en la nueva escala. El término $S^{-(1-1/1000)/3}$ es despreciable frente a $q$ aumentando $A_*$. La derivada y el valor de la forma de [383, (2)] aportan $C L a/w$ y $C L^2/w$ en unidades totales, respectivamente. Se usa lo mismo en el paisaje con su parábola. En la caja reducida $|x|,|z|\le v$ basta $C v^{300}$ para el valor absoluto, pues la parte determinista cuesta $O(v^2/\gamma)$ y la fluctuación es de orden a lo sumo $C v\,(4 v^{734})^{1/1000}$. Para duraciones $\ge1/2$ en la misma caja basta $C v^4$. En cada uso de (3) se puede bajar el extremo inferior de $a$ a una potencia positiva fija de $b$ en lugar de $q$, aumentando $A_*$.

### 3. Intercambio interior

Para $\gamma\le s<t=s+d\le1-\gamma$ escribimos
$$
 \begin{aligned}
    H_i(x)&=R_{0,s}(x_i;x),& G_i(z)&=A_{t,1}(z;y_i),\\
       m_i&=\sup_z(H_i(z)+G_i(z)),&
       X_i(P)&=\sup_z\{(P H_i)(z)+G_i(z)\},
 \end{aligned}
$$
donde $(P f)(z)=\sup_x(f(x)+P(x;z))$ y $P=A_{s,t}$ o $R_{s,t}$. Los dos vectores son las consultas en que la unión de pasado del paisaje y futuro de OSBD se hace a los tiempos $s,t$, respectivamente. Para el primero se usa que la composición de las dos losas finales es el crudo de OSBD. Para el segundo se componen las dos primeras por el paisaje. La fase común implica que se permite todo $z$ en la celda de la fila intermedia. Los supremos de las composiciones mixtas son finitos porque desde el destino de OSBD hay casi seguramente un número finito de orígenes accesibles y la hoja previa es continua en el cierre de esas celdas. En el máximo de $H_i+G_i$ vale la misma prueba.

Salvo $\mathcal E_*$ se cumplen simultáneamente
$$
 \begin{aligned}
      m_i&=\sup_{|z|\le L/2}(H_i(z)+G_i(z)),\\
      X_i(P)&=\sup_{|x|,|z|\le L/2}(H_i(x)+P(x;z)+G_i(z)),\\
      (P H_i)(z)&=\sup_{|x-z|<q}(H_i(x)+P(x;z)),\qquad |z|\le L,\\
      |(P H_i)(z)-H_i(z)|&\le\alpha_0\quad(|z|\le L),\qquad
                      |X_i(P)-m_i|\le\alpha_0 .
 \end{aligned}                                                       \tag{4}
$$
En efecto por (2) con $D=8$ las dos caras largas decaen al menos linealmente desde sus extremos fijos y la losa breve aporta por arriba $C v\sqrt b(1+|z|)^{1/4}$. El candidato $x=z=y_i$ vale por lo menos $-C v^{300}$, y para $|x|$ o $|z|$ mayor que $L/2$ el techo es estrictamente inferior. En $|z|\le L$ la opción diagonal cuesta a lo sumo $C v\sqrt b$ respecto de $H_i(z)$. En $[-2L,2L]$ la oscilación de $H_i$ se suma en tramos de ancho $q$ a costo
$$
                 C v^C q^{0.4995}(2+|x-z|/q).
$$
Ahora $q/\sqrt b=b^{0.498}$ domina tanto $v\sqrt b$ como $v^C q^{0.4995}$ porque $0.998\cdot0.4995>0.498$ y $\epsilon$ es suficientemente pequeño. Fuera de $[-2L,2L]$ basta el descuento de la losa central $8L/\sqrt b$ frente al costo $C v^C$ de las alturas. Esto localiza a distancia $<q$ y deja error $\le\alpha_0$. Las dos primeras líneas localizan los máximos en la variable $z$ y permiten comparar con $m_i$. También por (3) la oscilación de $H_i+G_i$ es $o(\eta)$ a distancia $2h$ y $o(\beta)$ a distancia $C_0 r_0$ para cada $C_0$ fijo.

Para reusar (4) en un cambio de ley, sea $f$ continuo, con $|f|\le C v^C$ en $[-2L,2L]$, oscilación $\le C v^C q^{0.4995}$ en tramos de ancho $q$ allí y $|f(x)|\le C v^C+2|x|$ fuera. Entonces, si $f=H_i-c_j$ en un intervalo con $z$ a distancia $>q$ de su complemento, $|z|\le L$,
$$
                         (P f)(z)=(P H_i)(z)-c_j .                  \tag{5}
$$
En efecto la prueba de localización usa para $f$ sólo esas cotas con potencias fijas independientes de $\epsilon$, disminuyendo ésta si hace falta. El término lineal queda absorbido por el descuento de pendiente $8/\sqrt b$. Es una implicación determinista en los controles, válida para $f$ elegido en el ambiente.

### 4. Retirar las dos losas extremas

En el paso inicial se conserva la losa de OSBD de $\gamma$ a uno y se cambia entre las dos leyes la de cero a $\gamma$. En el último se conserva la del paisaje de cero a $1-\gamma$ y se cambia la final. Se comparan las composiciones con la losa larga evaluada en $(x_i,y_i)$ en ambos pasos. Por (2) la losa breve aporta desde la punta fija un techo
$$
                  C v\gamma^{1/3}
                        -8\gamma^{-1/3}|z-z_i|
$$
con $z_i=x_i$ o $y_i$ y piso diagonal $-C v\gamma^{1/3}$. La larga tiene techo $C v$ y piso $-C v^4$ en la opción $z=z_i$. Así $|z-z_i|\ge v^{-40}$ no compite pues $\gamma\le2v^{-200}$. En la caja de radio $2v$ y duración $\ge1/2$, la oscilación de la losa larga a distancia $v^{-40}$ cuesta salvo $\mathcal E_*$
$$
             C v(8v)^{1/1000}
                   (v^{-40\cdot0.4995}+(K/2)^{-0.999/3})
                        +C v\cdot v^{-40}\le C v^{-18}
$$
por [383, (1)–(2)] y la misma estimación sin el término de malla en el paisaje. Así para un test acotado por uno y 1-Lipschitz en norma máxima los dos pasos extremos cuestan en conjunto $O(v^{-18})$. Se puede usar $A^+$ para la consulta inicial a duración uno pagando sólo la excepción de acceso de [383]. En ninguna composición se ha utilizado el piso.

### 5. Masas a escala del paso

Sean $\mu$ la medida browniana de [382] con difusión dos y nivel Lebesgue, $S=dK$ y $\zeta$ el de [382, (1)]. Para posiciones y alturas de módulo $\le b^{-D_1}$ con $D_1>0$ fijo, y $A_*$ suficientemente grande, la diferencia entre las masas de las dos leyes de $P$ para pruebas inferiores de entrada y superiores de salida de [382] cuesta
$$
                            C\sqrt b\,S^{-\zeta}.                   \tag{6}
$$
En efecto se dividen posiciones por $b$, niveles por $\sqrt b$ y el nivel Lebesgue aporta $\sqrt b$. Basta $S^\zeta\ge b^{-D_1-1}$. Los cortes temporales son deterministas y la fase de entrada se conserva al escalar. El precio se mantiene para cualquier número finito de pruebas y para listas numerables por paso al límite. En este último uso se preserva en toda aproximación una prueba inferior y una superior. La masa inicial es finita por la segunda fórmula de [382, §1], pues basta una salida en la que siempre hay candidato de la misma fila, con momentos finitos a parámetros fijos. Para la referencia basta un candidato determinista. Al condicionar en datos independientes de $P$, las restricciones permitidas deben ser deterministas a datos fijados y con el mismo control de posiciones y niveles. El uso de una ley con densidad respecto de $\mu$ requiere primero retirar o desarrollar esa densidad.

Quedan establecidas la localización y las oscilaciones en la forma (2)–(5), los dos pasos extremos y la comparación integrada (6). El exponente de (3) basta para los usos indicados aunque sea algo menor que $1/2$ para el pasado. Queda comparar las matrices con un origen común y después controlar el encuentro de una variación de dos perfiles distintos con un máximo aproximado. $\square$

---

<a id="capitulo-394"></a>

## [394] Pruebas exactas para las diferencias de la hoja de Airy

Para un número finito de orígenes y una lista de intervalos deterministas, las pruebas superiores sobre las diferencias de perfiles se pueden escribir exactamente como intersecciones numerables de pruebas inferiores sobre la primera curva. Las posiciones de estas últimas pruebas se leen en el exterior. No se necesita una elección de profundidad finita para aproximar los valores de última pasada en probabilidad.

### 1. Una operación determinista

Sea $I$ un intervalo compacto y sean $F_n$ funciones reales continuas en $I$. Supongamos que $\limsup_n\sup_I F_n<+\infty$. Hay una lista numerable de puntos y niveles $(z_j,d_j)$ en $I\times\mathbb R$, posiblemente vacía, medible en la sucesión de funciones, tal que para toda $f\in C(I)$
$$
   \boxed{\displaystyle
       \limsup_n\sup_I(F_n-f)=\sup_j(d_j-f(z_j)).}                   \tag{1}
$$
Se admite $-\infty$ en ambos lados y el supremo vacío vale $-\infty$.

En cada intervalo cerrado $B$ de cada partición diádica de $I$ tomamos $d_B=\limsup_n \max_B F_n$. Si vale $-\infty$ se omite. En otro caso elegimos recursivamente los primeros índices estrictamente crecientes $n_k$ con $|\max_B F_{n_k}-d_B|<1/k$. Sean $u_k$ los puntos más a izquierda que realizan esos máximos y $z_B=\liminf_k u_k$. Estos datos son medibles, pues la comparación del máximo hasta un punto con el máximo total detecta si se alcanzó ya el primer maximizador. Una subsucesión que converge a $z_B$ da $d_B-f(z_B)\le\limsup_n\sup_I(F_n-f)$. A la inversa, para cada partición finita el límite superior del máximo coincide con el máximo de los límites superiores en sus celdas. En cada una el valor es a lo sumo $d_B-f(z_B)+\operatorname{osc}_B f$ si se retuvo y $-\infty$ si se omitió. Al refinar se anula el error. Esto prueba (1), incluso en un intervalo puntual tomando su única celda. Se puede omitir cualquier prefijo finito de la sucesión.

### 2. Los niveles y el exterior

Tomamos la hoja estándar $S$ con $H=S(0,\cdot)$ y usamos con el ensamble parabólico de Airy $\mathcal A$ el acoplamiento bilateral del teorema 14.2 de Dauvergne y Virág citado abajo. En él $\mathcal A_1=H$. Fijamos una unión finita $J$ de intervalos cerrados acotados disjuntos. El exterior consta de todas las líneas inferiores y de $H$ fuera de los interiores de esos intervalos, con sus extremos. Para $a\in\mathbb R$ sea
$$
                     M_a(t)=S(a,t)-H(t).
$$
Si $a>0$ se recorre el tiempo espacial de izquierda a derecha. Si $a<0$ se refleja antes la variable de lectura. En lo que sigue $r\le t$ en el sentido de lectura designa el intervalo recorrido desde $r$ hasta $t$. Escribimos primero la prueba con $a>0$.

El insumo es [Dauvergne y Virág v4, teorema 14.2, (14.3)–(14.4) y final de la prueba](https://arxiv.org/pdf/2104.08210v4#page=108). Usamos el argumento de la línea interior N340, `lecturas/potencia_matriz.md` 8a0facb392489219 §7 de [393, §1], verificado en LZ6. Allí se recuperan niveles absolutos y se propagan en el exterior, y las pruebas de los máximos corridos usan aproximaciones. A continuación aplicamos (1) para obtener una descripción exacta.

Para todo $a$ determinista y cada conjunto numerable determinista de puntos de lectura se tiene, casi seguramente, lo siguiente.

* En un punto $t_0$ anterior a todas las ventanas y puntos considerados, si existe, $M_a(t_0)$ es exterior.
* Para cada par $r\le t$ de los puntos, admitiendo $t_0$ como primer punto, existen posiciones $z_j\in[r,t]$ y niveles reales $e_j$, en lista numerable exterior, tales que
$$
           M_a(t)=\max\{ M_a(r),\ \sup_j(e_j-H(z_j))\}.               \tag{2}
$$
Si no existe un punto anterior para toda la lista, la afirmación se lee para cada par usando un punto anterior propio. En particular para $[r,t]$ exterior, el segundo argumento de (2) es exterior. Para $a=0$ se usa la lista vacía.

Elegimos $t_0$ racional suficientemente a izquierda. Para $a>0$ racional, desde $(-\sqrt{n/(2a)},n)$ consideramos la última pasada hasta $(x,2)$, de valor $Y_n(x)$, y hasta $(u,1)$, de valor $H(u)+D_n(u)$. Entonces
$$
          D_n(u)=\sup_{-\sqrt{n/(2a)}\le x\le u}(Y_n(x)-H(x)).
$$
Se separa el salto final desde la segunda línea permitiendo tramos de duración cero. En cualquier compacto para $n$ suficientemente grande $Y_n$ es continua, por continuidad de las curvas y parametrización de las particiones por un simplex fijo. Se lee sólo en las líneas inferiores. Por (14.3) de la fuente externa los incrementos desde $t_0$ de $D_n$ se estabilizan en los de $M_a$ en toda pareja racional. Por monotonía y continuidad del límite convergen también para cada posición real.

Además, con $m_0=\mathbb E H(0)$,
$$
     S(a,t_0)=m_0+\lim_{N\to\infty}\frac1N
       \sum_{k=1}^N\{S(a,t_0)-S(a,-k)-(-k-a)^2\}.
$$
En efecto la curva compensada $S(a,x)+(x-a)^2$ es estacionaria y mezclante por el final de la prueba citada, y se aplica el teorema ergódico a la traslación por $-1$. Se pueden omitir los primeros términos con $-k>t_0$. Las diferencias restantes se leen en (14.3) sin usar $H$ a derecha de $t_0$. Por tanto $M_a(t_0)$ es exterior, también para $a$ real positivo por continuidad.

### 3. Obtener las posiciones de lectura

Sea primero $a>0$ racional. En $[r,t]$ aplicamos (1) a $F_n=Y_n-D_n(t_0)$, exterior. Para $t_0\le r\le t$ se cumple
$$
   D_n(t)-D_n(t_0)=\max\left\{
   D_n(r)-D_n(t_0),\ \sup_{[r,t]}(F_n-H)\right\}.
$$
Casi seguramente, por convergencia del lado izquierdo y acotación de $H$ en ese intervalo la hipótesis de (1) se cumple. Esta condición se lee en el exterior y podemos fijar listas vacías en el fallo nulo. Tomando límite superior se obtiene
$$
 M_a(t)-M_a(t_0)=
     \max\left\{M_a(r)-M_a(t_0),\ \sup_j(d_{a,j}-H(z_{a,j}))\right\}.
                                                                    \tag{3}
$$
En particular se evita intercambiar el límite y el supremo puntual en $x$.

Para cualquier $a>0$, escogemos $a_n$ racionales positivos crecientes a $a$. Por cruce, para $u\ge t_0$ se tiene
$$
  M_a(u)-M_a(t_0)=\sup_n\{M_{a_n}(u)-M_{a_n}(t_0)\},
$$
pues los incrementos de $S(a,\cdot)$ son no decrecientes en $a$ y la hoja es continua. Tomar el supremo en (3) y después sumar $M_a(t_0)$ da (2) con la unión de las listas y niveles $e_{n,j}=M_a(t_0)+d_{a_n,j}$. La trayectoria $H$ es la misma en todas esas expresiones.

Para $a<0$ se aplica el segundo renglón de (14.3) de la fuente externa. Se usa el mismo ensamble con todas las abscisas reflejadas y la misma altura de cada línea en el punto correspondiente. El promedio que determina el nivel exterior se hace ahora hacia $+\infty$ en la coordenada original. Se vuelve a (2) con el mismo signo delante de $H$. Se pueden cumplir simultáneamente todas las identidades pedidas para conjuntos numerables deterministas de orígenes y de observaciones, incluidas las posiciones deterministas de los extremos. Tras una traslación común al origen base y la escala espacial $s^{2/3}$ y vertical $s^{1/3}$ para duración $s$, sólo se transforman posiciones y niveles. Los enunciados valen igualmente en esas coordenadas.

En particular, para cualquier posición determinista $t$, desde un punto $t_0$ que precede al punto y a todas las ventanas en el sentido de lectura, para niveles fijos o exteriores exigir $M_a(t)\le u$ equivale a una condición exterior y una familia numerable de cotas
$$
                         H(z_j)\ge e_j-u .                          \tag{4}
$$
Los puntos exteriores pueden decidirse por separado. Para cualquier conjunto finito de valores de $M_a$, aun con los dos sentidos, sus respectivas cotas superiores son por tanto pruebas simultáneas por debajo de una sola curva, a cualquier nivel y admitiendo igualdades. El conjunto de probabilidad plena se fija antes de elegir los niveles. Se admiten como parámetros adicionales después de condicionar. Si un nivel depende del interior, queda la identidad puntual, sin la afirmación de mensurabilidad exterior para ese umbral. La afirmación es sobre la ley verdadera del ensamble. Si se expande luego un peso en una medida auxiliar, se expande la prueba de (4) ya obtenida, sin postular que esa medida genere otra hoja de Airy. $\square$

---

<a id="capitulo-395"></a>

## [395] Comparación con pesos integrados en una lista de intervalos

Obtenemos una estimación con cualquier precisión prefijada en el paso $b$, a costa de aumentar la potencia exigida a $K$. Sólo se limita el número de niveles interiores de las curvas que intervienen en el peso, independientemente de la cantidad de restricciones de la prueba de salida.

### 1. Lema de comparación

Usamos [393, §§1–3] para un paso interior de ancho temporal $d=b^{3/2}$. Sea $H=R_{0,s}(x_*;\cdot)$ con $|x_*|\le v$, acompañado del ensamble de Airy en sus unidades como en [394]. El campo del paso $P=A_{s,s+d}$ o $P=R_{s,s+d}$ es independiente de todo el pasado. Sea $m_0\ge1$ un entero fijo. Fijemos una lista determinista de $1\le n\le m_0$ intervalos cerrados disjuntos $J_j=[l_j,r_j]$ en orden en $[-2L,2L]$, con $r_0\le |J_j|\le C_{m_0}r_0$. Tomamos
$$
  h/2\le h'\le h,\qquad K_j=[u_j,w_j]=[l_j+h',r_j-h'] .
$$
Sea $C$ un conjunto numerable no vacío determinista en $[-L,L]\cap\bigcup_j K_j$, a distancia $\ge 2h'$ del complemento de los $K_j$ correspondientes.

Llamamos exterior a los datos de [394, §2] en esos $J_j$, ampliados por una misma variable, de ley común en ambas comparaciones, independiente del par formado por el ensamble con la hoja y $P$. Por ejemplo puede incluir todo el futuro posterior al paso. Sea $U$ un vector de a lo sumo $m_0$ lecturas en posiciones deterministas de $\bigcup_j J_j$, de los tipos siguientes.
$$
            H(t),\qquad M_i(t)=R_{0,s}(x_i;t)-H(t),
                             \qquad |x_i|\le v .
$$
Se permiten valores en los extremos y orígenes a ambos lados. Todos los orígenes son deterministas. Sea $\mathcal Q=[-b^{-D},b^{-D}]^p$ para $0\le p\le m_0$, $D\ge1$ fijo, con medida Lebesgue en $a$ o masa uno si $p=0$. Se dan $W(a,U)$ y $g_a(z)$, $z\in C$, conjuntamente medibles en el exterior y sus argumentos. Fijado el exterior se pide lo siguiente. Para todos los vectores $u,u'$ se pide
$$
 \begin{gathered}
      |g_a(z)|,\ |W(a,u)|\le b^{-D},\\
    \int_{\mathcal Q}|W(a,u)-W(a,u')|\,da
                               \le b^{-D}\|u-u'\|_\infty.           
 \end{gathered} \tag{1}
$$
Se puede sustituir $\mathcal Q$ por una subcaja, prolongando el peso por cero. Las funciones son las mismas en ambas leyes. Sea
$$
 \mathcal I(P)=\mathbb E\int_{\mathcal Q}
        W(a,U)\,\mathbf1_{\{(P H)(z)\le g_a(z),\ z\in C\}}\,da.
$$
Para $\epsilon$ suficientemente pequeño como en [393], para cada $N$ fijo, eligiendo $A_*$ suficientemente grande según $m_0,D,N,\epsilon$ y los márgenes fijos, tenemos uniformemente
$$
       \boxed{\displaystyle
       |\mathcal I(A_{s,s+d})-\mathcal I(R_{s,s+d})|
                                     \le C_N b^N,\quad K\ge b^{-A_*}.} \tag{2}
$$
La misma comparación vale si sólo interviene $H$ en $U$. En ese caso basta su ensamble marginal, sin el acoplamiento de las demás filas de la hoja.

Usamos N340 §§8–9 y N348 §7, con las versiones y dictámenes de [393, §1], y N349, `lecturas/revisar_matriz.md` 9c9462615b84e521 §§5–7. Para la referencia se usa N328, `lecturas/disjuntas.md` fd20862db06b1671 §§5–6. Estas entradas figuran verificadas en LT1–2, LZ6–10 y LW6 de la misma auditoría. El argumento que sigue admite pesos con (1) y usa directamente las pruebas de [394, (4)].

### 2. Integrar las ventanas en una sola trayectoria

Escribamos $a'_j=H(l_j)$, $b'_j=H(r_j)$ y $Z_j$ para la probabilidad de que el puente libre en $J_j$ entre esos extremos se mantenga estrictamente por encima de la segunda curva. Por [Corwin y Hammond v2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) los segmentos interiores tienen ley de puentes de difusión dos con ese condicionamiento, independientes dado el exterior. La difusión se mantiene porque el cambio vertical es la raíz del horizontal. En una unión finita basta remuestrear el intervalo total y condicionar en los tramos que quedan entre las ventanas. Para las aceptaciones usamos el hecho de referencia de N340 §8.1, revisado en N349 §6.1,
$$
                              \mathbb E Z_j^{-1}\le C .             \tag{3}
$$
En efecto $|J_j|/s^{2/3}\le1$ para $b$ suficientemente pequeño. Recordemos la justificación de la uniformidad. En la escala unitaria se traslada y corrige por la función afín de la parábola. Para un intervalo contenido en $[0,1]$ se condiciona en el exterior de la primera línea en $[-S,S]$, $S$ grande fijo. Si $\nu$ es la ley del puente libre y $N_0,N_1$ denotan el orden sólo fuera del intervalo corto y el orden completo, la media condicional del inverso es $\nu(N_0)/\nu(N_1)$ por desintegración. Aumentar el intervalo corto a $[0,1]$ sólo aumenta el numerador. En esa ventana la cota de empuje de N340 da para el cociente
$$
 C\exp(C(D_0^2+D_0B_0)/S),\quad
 D_0=1+\operatorname{osc}_{[0,1]} F,\quad
 B_0=\sqrt S+\operatorname{osc}_{[-S,S]}F+|H_0(-S)-H_0(S)|,
$$
con $H_0,F$ las dos primeras líneas en la escala unitaria trasladada. Se desplazan los dos valores en $0,1$ hacia arriba en $D_0$, en la zona donde ambos están a lo sumo $C B_0$ por encima del respectivo extremo del tramo largo. Esa zona tiene probabilidad inferior constante bajo $\nu(\cdot\mid N_0)$ por monotonía tras subir ambos extremos en $B_0+2\sqrt S$. El desplazamiento preserva $N_0$ y hace que el tramo central libre respete el orden con probabilidad inferior constante. El precio del cambio de densidad es el del exponente anterior por los dos tramos largos. Por la oscilación de N328 §5 se tiene $D_0\le C(1+Z)$, $B_0\le C(S^2+\sqrt S Z)$ con $\Pr(Z>u)\le C e^{-c u^2}$. El exponente se acota por $C_S+C'S^{-1/2} Z^2$ y se integra escogiendo $S$ grande.

En cada extremo de cada intervalo, en el tramo de longitud $h'$ hasta $K_j$, sorteamos una desviación independiente de puente libre respecto de su cuerda. Sea
$$
   c_1=a'_1,\qquad c_{j+1}=c_j+a'_{j+1}-b'_j .
$$
Sobre $K_j$ usamos $H=c_j+f$, con $f$ bajo la medida $\mu$ de [382] en la recta entera. En los tramos de longitud $h'$ usamos las cuerdas entre los extremos conocidos y los de $c_j+f$ más las desviaciones sorteadas. Se exige el orden sobre la segunda curva en los $J_j$ y se multiplica la medida por la densidad
$$
 \begin{aligned}
 \mathcal D(f)&=\prod_{j=1}^n
    \frac{g_{h'}^0(c_j+f(u_j)-a'_j)\,
          g_{h'}^0(b'_j-c_j-f(w_j))}
         {Z_j\,g^0_{r_j-l_j}(b'_j-a'_j)}
    \prod_{j=1}^{n-1}\frac1{g^0_{u_{j+1}-w_j}(f(u_{j+1})-f(w_j))},\\
               g_t^0(z)&=(4\pi t)^{-1/2}\exp(-z^2/(4t)).
 \end{aligned}                                                       \tag{4}
$$
La ley conjunta así obtenida recupera el ensamble verdadero. En efecto bajo $\mu$ el nivel en $u_1$ tiene medida Lebesgue, los tramos interiores de $K_j$ tienen las mismas densidades de incrementos que en los puentes antes del condicionamiento y se cancelan los incrementos en los huecos por el último producto. Los otros factores son los dos incrementos auxiliares por componente y las normalizaciones de puente y de orden. Esta cuenta integra también las desviaciones. En esta realización los tramos de $f$ en los huecos son puentes libres dadas sus puntas, y las dos prolongaciones exteriores son brownianos libres desde sus respectivas puntas.


### 3. Cortes en la ley verdadera

Fijamos $B>N+D(p+1)+10$. Antes de tomar diferencias de indicadores descartamos un conjunto de probabilidad $O(b^{2B})$ en la ley del ensamble. A saber, por (3) y la desigualdad de Markov se puede exigir $Z_j\ge b^{2B}$ para cada $j$. Se imponen también por separado
$$
 \begin{aligned}
  |b'_j-a'_j|&\le C_B\sqrt{r_0\log(1/b)},\\
  |c_j+f(u_j)-a'_j|,\ |b'_j-c_j-f(w_j)|
                              &\le C_B\sqrt{h'\log(1/b)} .
 \end{aligned}                                                       \tag{5}
$$
La estimación de oscilación de N328 §5, (O2), para la primera línea compensada da esas cotas con el mismo fallo, aumentando $C_B$. En efecto, al pasar de escala horizontal $s^{2/3}$ a vertical $s^{1/3}$ se conserva la raíz del incremento de abscisa, y en un tramo de largo $a=h'$ o $a\le C_{m_0}r_0$ la parábola varía en $\le C v^C a=o(\sqrt a)$ por $s\ge\gamma$ y $|x_*|\le v$. Por [393, (3)] y su cota de alturas se restringen también $|a'_j|,|b'_j|$ a $C v^C$ y se tiene en la ley verdadera para $D'$ fijo suficientemente grande
$$
    \Pr\left(\|U\|_\infty+\sup_{\cup K_j}|f|>b^{-D'}/2\right)
                                          \le C_R b^R                \tag{6}
$$
para todo $R$ fijo requerido. Aquí se usa la cota para las demás filas de la hoja cuando intervienen sus diferencias. Los desplazamientos $c_j$ son sumas de un número acotado de alturas. Los usos de (6) no requieren uniformidad en $R$.

En cada hueco
$$
    |f(u_{j+1})-f(w_j)|\le2 C_B\sqrt{h'\log(1/b)},\qquad
                 2h'\le u_{j+1}-w_j\le4L
$$
por la identidad $a'_{j+1}-c_{j+1}=b'_j-c_j$. En la caja de las $2n$ puntas dada por (5), tanto $\mathcal D$ como el gradiente de $\log\mathcal D$ respecto de esas puntas están acotados por $b^{-D''}$ con $D''$ fijo. Basta sustituir las cotas en las gaussianas de (4), usando también $|J_j|\ge r_0$.

Con los cortes y salvo fallo de probabilidad $O(b^{2B})$, $f$ cumple las cotas de [393, (5)]. En los $K_j$ se aplica [393, (3)] a $H$. En los huecos los puentes libres centrados respecto de sus cuerdas tienen oscilación $\le C v^C\sqrt q$ en los intervalos de tamaño $q$ y altura absoluta $\le C v^C$, por reflexión y la representación como movimientos brownianos menos sus cuerdas. Se une sobre un número polinómico de celdas de malla $q$ y se consideran dos celdas contiguas. Las cuerdas originales varían en $\le C_B q\sqrt{\log(1/b)/h'}\le C v^C\sqrt q$ en esa distancia. Para las dos prolongaciones exteriores se obtiene el mismo módulo en la caja y se exige que el incremento absoluto desde la punta $z_0$ sea $\le v+|x-z_0|$ en toda la semirrecta, con fallo exponencial en $v$ por la desigualdad de máximo del browniano con deriva. Los límites de piezas sólo suman un número fijo de términos. Las potencias en $v$ de estas cotas son independientes de $B$.

Así, bajo la ley conjunta que restituye el ensamble, podemos sustituir la condición de salida por
$$
               (P f)(z)\le g_a(z)-c_j,\qquad z\in C\cap K_j .         \tag{7}
$$
En efecto $2h'>q$ y se usa [393, (5)]. El error de todas estas sustituciones, contando el peso y el volumen de la caja, es $O(b^B)$. No se insertan las condiciones de localización ni de oscilación en la integral. Se conservan los cortes exteriores y de puntas, se restringe $U$ a la caja de radio $b^{-D'}$ y se exige el piso $f\ge-b^{-D'}$ en los $K_j$ por (6).

### 4. Orden de los desarrollos

Se puede pedir orden débil sobre la segunda curva. En cada $J_j$ el puente libre tiene extremos estrictamente ordenados y la probabilidad de rozar una barrera continua fija sin atravesarla es nula. En efecto se separa la desviación en el punto medio como una normal continua por una función triangular estrictamente positiva en el interior más un resto independiente. El contacto sin cruce obligaría a la normal a coincidir con el supremo de los umbrales fijados por el resto. Esta sustitución se hace sobre el puente completo antes de desintegrar en los conectores.

Particionamos tanto la caja de puntas de (5) como la de $U$ en cajas de lado $\le\xi=b^J$, con $J$ fijo suficientemente grande, en cantidad polinómica en $1/b$. Reemplazamos $\mathcal D$ por su valor en un representante de las puntas y $W$ por su valor en un representante de la caja de $U$, elegido con independencia de $a$. Con $J>D''+B+2$ la primera sustitución tiene error relativo $\le b^B$ por el gradiente logarítmico, y por (1) la segunda cuesta en valor absoluto integrado a lo sumo $2 b^{-D}\xi$. Ambos costos se pagan con las cajas disjuntas, antes de tomar diferencias. Para las puntas y las lecturas de $H$ usamos intervalos $[u,w)$ y para $M_i$ intervalos $(u,w]$. La frontera extrema de (5) para las puntas tiene probabilidad nula por la ley de puente absolutamente continua respecto de la libre. Para $U$ las eventuales fronteras excluidas quedan en (6).

Desarrollamos **sólo las cajas de $U$** por diferencias de pruebas inferiores para $H$ y superiores para $M_i$, sin hipótesis de ausencia de átomos de $M_i$. Por [394, (4)], en la ley verdadera cada intersección exige una condición exterior y cotas inferiores sobre $H$ en ubicaciones de los $J_j$ fijadas por el exterior. Se conserva el orden de Gibbs, que se lee en una lista densa con los extremos. Todos los tests sobre $K_j$ se traducen en cotas inferiores sobre $f$ allí. Con las desviaciones de los conectores fijadas, una cota inferior en uno de esos tramos es una cota inferior sobre el valor de $f$ en la punta interior correspondiente, pues su coeficiente es no negativo. Con coeficiente cero se decide por los datos fijados. Esta reducción vale para la integral con la caja de puntas todavía presente y el orden. Sólo usaremos las pruebas resultantes después de retirar esos indicadores de caja.

Gracias al piso, podemos elevar todas las cotas inferiores de $f$ a por lo menos $-b^{-D'}$. Cuando una de ellas supera $b^{-D'}$, incluso al dividir por un coeficiente positivo muy pequeño en un conector, descartamos el término. Si es parte del orden, el término original también requiere ese exceso. Aún tenemos la caja de puntas, y en ella la densidad aproximada es a lo sumo dos veces la verdadera. Por tanto en cada término el error integrado cuesta a lo sumo
$$
      2 b^{-D}|\mathcal Q|\Pr\left(\sup_{\cup K_j}f>b^{-D'}\right)
$$
con la probabilidad de (6). Fijamos $R$ después del número polinómico de términos para que la suma cueste $O(b^B)$. La decisión de descarte se efectúa a datos exteriores y desviaciones de los conectores fijados. No se exige cota superior sobre $f$ en la medida común.

Finalmente desarrollamos también las cajas de puntas por diferencias de pruebas inferiores. En cada sumando quedan pruebas inferiores sobre $f$ en $\bigcup K_j$, con al menos el piso, y la prueba superior (7) no vacía. Se deja libre la entrada en los huecos y en las semirrectas. A $a$, datos exteriores y desviaciones de conectores fijados, los coeficientes son constantes, las pruebas son deterministas y todas las posiciones y niveles de las pruebas que quedan tienen módulo a lo sumo $b^{-D_1}$ para cierto $D_1$ fijo. La medida en esas desviaciones es el producto libre de §2, y en $f$ queda exactamente $\mu$. La independencia de $P$ permite aplicar [393, (6)] a cada intersección numerable. Se suman un número polinómico de términos con coeficientes y volumen polinómicos y se integra contra las medidas de probabilidad restantes. El precio total es a lo sumo
$$
             C b^{-D_2}\sqrt b\,(dK)^{-\zeta}+O(b^N)
$$
para $D_2$ fijo. Al aumentar $A_*$ en último lugar se obtiene (2). $\square$

---

<a id="capitulo-396"></a>

## [396] Una fila de la hoja con tasa de potencia hasta el eje

En la notación de [393, §1], con fase común determinista y ley ordinaria, existen $a_1,C,u_0$ uniformes para $0<c\le c_0<1$ tales que si $u\ge u_0$, $K\ge u^{a_1}$, $k\le u$ y $|x|,|y_i|\le u$,
$$
    d_{\rm BL}\left(\left(A^+_{0,1}(x;y_i)\right)_{i\le k},
                       \left(R_{0,1}(x;y_i)\right)_{i\le k}\right)
                                                    \le C/u .        \tag{1}
$$
La distancia se refiere a las leyes, con tests de módulo a lo sumo uno y 1-Lipschitz en la norma máxima. Se permiten repeticiones y todas las posiciones son deterministas. Se usa el piso antes de centrar sólo al final. El enunciado crudo condicionado al acceso de toda la lista se sigue con el mismo orden por [383].

### 1. Plan de intercambio y ancla

Seguimos N348 §§3–4 y 8, N340 §5 y la variante de N350 §1.1, con rutas y versiones en [393, §1], revisadas en LW1–9 y LZ1–10 para las hipótesis de esa línea. La comparación de pruebas a través del ensamble se hace aquí por [395]. No empleamos el resultado para la hoja a muchos orígenes, ni la transferencia de una columna que lo preparará.

Por ahora admitimos $k\le v$ y $|x_i|,|y_i|\le v$ como en [393], con orígenes $x_i$ que pueden ser distintos hasta §4. Convolucionamos el test una sola vez con el producto de $k$ copias de una densidad suave fija escalada a $[-1/v,1/v]$. El resultado $\varphi$ conserva ambas cotas, cambia el test a lo sumo en $1/v$ y sus parciales de orden $p\le4$ tienen módulo $\le C_p v^p$ por integración de las derivadas de las densidades. Esto admite índices repetidos con constantes independientes de $k$. Usamos las dos comparaciones extremas de [393, §4] y cambiamos una losa por vez en el interior. La separación de pasado y futuro en cada paso se hace con los cortes deterministas de [393, §3].

En un paso con $t=s+d$ usamos $H_i,G_i,m_i,X_i(P)$ de [393, §3]. Sea $\mathcal N$ la malla de $\lceil 2L/r_0\rceil$ subdivisiones iguales en $[-L,L]$. Como ancla tomamos el vector $B$ con coordenadas
$$
   B_i=\operatorname{clip}_{[-R_0/2,R_0/2]}
               \max_{z\in\mathcal N}(H_i(z)+G_i(z)),\qquad
                    R_0=b^{-1},\quad \lambda=2\beta .
$$
Aquí y abajo el recorte de $-\infty$ es el extremo inferior. Por [393, (3)–(4)] salvo $\mathcal E_*$ el recorte no actúa y
$$
       0\le m_i-B_i\le\beta,\qquad |X_i(P)-B_i|\le\alpha_0+\beta<\lambda .
                                                                    \tag{2}
$$
El ancla tiene la misma ley para los dos pasos centrales e incluso la usamos idéntica. Recortamos el desplazamiento en cada coordenada a $[-\lambda,\lambda]$, con error de esperanza $O(\mathcal E_*)$ en el test acotado.

### 2. Hasta tres variables de integración

Al expandir $\varphi$ por Taylor en el segmento desde $B$ hasta el vector recortado, el término constante se cancela y el resto tras el grado tres cuesta $\le C k^4 v^4\lambda^4$. En cada monomio de grado $p=1,2,3$ sean $p_i>0$, $i\in D$, las multiplicidades, con suma $p$, y $\psi(B)$ la derivada con su coeficiente. Se cumple
$$
          |\psi|\le C v^p,\qquad \operatorname{Lip}(\psi)
                                               \le C k v^{p+1}.
$$
Si $|B_i|\le R_0/2$, para $m\ge1$ entero se tiene
$$
 \left(\operatorname{clip}_{[-\lambda,\lambda]}(X-B_i)\right)^m
 =\lambda^m-\int_{-R_0}^{R_0}
       m(a-B_i)^{m-1}\mathbf1_{\{|a-B_i|\le\lambda\}}
                                     \mathbf1_{\{X\le a\}}\,da
$$
por integración de la derivada, también para $m$ par. Al multiplicar se cancela entre las dos leyes la parte sin pruebas. Para cada $\varnothing\ne S\subset D$ resta comparar
$$
 \begin{aligned}
     &\mathbb E\int_{[-R_0,R_0]^S}\psi(B)\,W_0(B_S,a)
                       \prod_{i\in S}\mathbf1_{\{X_i(P)\le a_i\}}\,da,\\
     &W_0(B_S,a)=(-1)^{|S|}\lambda^{p-\sum_{i\in S}p_i}
      \prod_{i\in S}p_i(a_i-B_i)^{p_i-1}\mathbf1_{\{|a_i-B_i|\le\lambda\}} .
 \end{aligned}                                                       \tag{3}
$$
En particular $|S|\le3$, $\sup|W_0|\le C$, $\int|W_0|\,da\le C\lambda^p$. El número de comparaciones de (3) es $\le C k^3$.

### 3. Explorar sólo los índices de $S$

A $a$ fijo recorremos desde $-L$ la malla de paso $h'=2L/\lceil 2L/h\rceil$ hasta salir por la derecha. En cada nodo visitado $z$ se deja una marca si $H_i(z)+G_i(z)\ge a_i-\eta$ para algún $i\in S$. Con marca se avanza $r'=\lceil r_0/h'\rceil h'$ y sin marca $h'$. Cada marca $z$ aporta dos intervalos
$$
         [z-h',z+r'+h']\cap[-L,L],\qquad [z-4h',z+r'+4h'] .
$$
Sea $C_*$ la unión de los primeros y $J_j$ las componentes de la unión de los segundos. Para una lista no vacía de a lo sumo $M=12000$ marcas se satisfacen las hipótesis geométricas de [395], con un entero fijo suficientemente grande. La lista determina los nodos visitados y los signos que debe producir en ellos la regla de marca. Dentro de los $J_j$ hay en total $O_M(1)$ nodos visitados, pues en el interior del salto desde una marca no se visita ninguno, y sólo se añaden bordes de longitud $4h'$ por lado. También hay allí $O_M(1)$ nodos de $\mathcal N$ por su separación $\ge r_0/2$. La malla completa de la búsqueda tiene $\le b^{-2}$ nodos y las listas con $\le M$ marcas son a lo sumo $b^{-D_0}$ para $D_0$ fijo.

En los controles de [393, (3)–(4)], fuera de $C_*$ en la ventana cada posición está a distancia $\le h'$ de un nodo visitado sin marca, y el margen $\eta$ domina la oscilación de $H_i+G_i$ y el costo $\alpha_0$. Fuera de la ventana basta la localización del supremo en (4) de esa nota. Por tanto para la lista verdadera basta pedir
$$
               (P H_i)(z)+G_i(z)\le a_i,\qquad i\in S,\quad z\in C_* .
                                                                     \tag{4}
$$
Con lista vacía el producto de (3) vale uno para ambas leyes. Estas sustituciones se cobran en la lista verdadera. Para cada lista fija en (4) basta un conjunto numerable determinista $C$ de $C_*$ que contenga los extremos, las fronteras de celdas de la fase en el tiempo $t$ dentro del conjunto y puntos densos en cada parte restante. Para $P=A$ las dos funciones son constantes por celda, para $P=R$ la primera es continua por composición del paisaje y la segunda constante por celda. Los puntos aislados se incluyen.

Para cada $a$ y cada ley del paso se cumple
$$
 \Pr\left(\#\text{marcas}>M,\ X_i(P)\le a_i\ \forall i\in S\right)
                                                  \le C b^5+\mathcal E_* .
                                                                     \tag{5}
$$
En efecto salvo $\mathcal E_*$ se requiere $m_i\le a_i+\alpha_0$ para todos esos índices. Para algún $i\in S$ habría más de $4000$ nodos separados por al menos $r_0$ con valor de $H_i+G_i$ en $[a_i-\eta,a_i+\alpha_0]$. Dividimos en celdas de longitud $p_0=r_0/4$ que tocan la ventana. Asignamos cada frontera a una sola celda. En alguna de cuatro clases de índices módulo cuatro al menos mil celdas tienen supremo en esa franja, y ninguna excede el límite superior.

Fijamos el índice y la clase. Alargamos cada celda en $p_0$ a cada lado conservando intervalos disjuntos. Remuestreamos $H_i$ por Gibbs dentro de ellos, con los datos de $G_i$ independientes y fijados. Para los cuatro nodos $u_0,u_1,u_2,u_3$ equiespaciados del intervalo ampliado, la combinación
$$
        Z=(H_i(u_1)-H_i(u_0)+H_i(u_2)-H_i(u_3))/2
$$
en el puente libre es normal centrada de varianza $p_0$, independiente del residuo tras quitar $Z$ por la función lineal por tramos con valores $0,1,1,0$. Se comprueba tomando covarianzas con las alturas del puente libre de difusión dos. Fijados además los residuos, las normales siguen independientes con truncamiento inferior por la barrera. El supremo en el centro es $d_j+Z_j$ con $d_j$ fijado. Se puede intersectar la celda central con la ventana y omitirla si no hay valores activos.

En la ley verdadera todos los $|Z_j|$ son $\le b^{-0.001}\sqrt{p_0}$ salvo $\mathcal E_*$ por [393, (3)], ya que $p_0^{-0.0005}=O(b^{-0.000487})$. A datos condicionados fijos sean $P_j$ la probabilidad de exceso y $Q_j$ la de estar en la franja con esa restricción sobre $|Z_j|$. Se tiene
$$
       Q_j\le C(1+b^{-0.001})\frac{\eta+\alpha_0}{\sqrt{p_0}}P_j
                  \le C b^{0.006}P_j .
$$
Si el intervalo útil es no vacío, el umbral de exceso en unidades normales es $\le b^{-0.001}+(\eta+\alpha_0)/\sqrt{p_0}$. El truncamiento inferior se cancela en el cociente o reduce el numerador. Para la normal estándar el cociente de densidad y cola derecha en $x$ es $\le C(1+x_+)$ por integración en un intervalo a derecha de ancho $1/(1+x_+)$. Integramos la derivada del logaritmo de la cola a lo largo de la franja y usamos que la cota tiende a cero. Por independencia, sumando en subconjuntos de $m=1000$ celdas el costo de al menos $m$ aciertos y ningún exceso es
$$
        \le \frac{(C b^{0.006})^m}{m!}
                 \Big(\sum_j P_j\Big)^m\exp(m-\sum_j P_j)\le C_m b^6 .
$$
Tras integrar y unir las clases y los índices se obtiene (5). Al pagar el volumen $\le C b^{-3}$ de (3) podemos omitir todas las listas largas por $C v^C b^2+\mathcal E_*$.

### 4. Comparación con origen común

Tomamos ahora $x_i=x$ para todos los índices. En consecuencia $H_i=H$ y, en cada lista prefijada no vacía y corta, (4) es exactamente una prueba superior con
$$
                         g_a(z)=\min_{i\in S}(a_i-G_i(z)).
$$
Se puede exigir que todos los $G_i$ tengan módulo $\le C v^C$ en la ventana, a costo $\mathcal E_*$ por [393]. Es una condición del exterior en [395], donde el futuro completo se usa como dato independiente. Se puede decidir en los puntos deterministas de los tests y mallas con los mismos controles. Fuera de la condición se anula el peso y se toma $g_a=0$. Esta restricción se puede realizar antes de enumerar las listas.

El peso de [395] es $\psi(B)W_0(B_S,a)$ multiplicado por el indicador de producir la lista prefijada y la condición sobre el futuro. El vector $U$ consta de las lecturas de $H$ en los nodos interiores visitados y en los nodos interiores de $\mathcal N$. El número de esas lecturas es acotado independientemente de $k$. Para cualesquiera valores reales asignados a ellas cada $B_i$ es 1-Lipschitz en la norma máxima. Si los cambiamos en a lo sumo $\rho$, en la integral en $a$ se pagan las siguientes variaciones.

* La derivada y los factores polinómicos de (3) cambian en a lo sumo $b^{-C}\rho$ por las cotas de §2 y el rango de $a,B_i$.
* Los indicadores de soporte de $W_0$ sólo pueden cambiar en franjas de ancho $\le2\rho$ junto a sus fronteras para los niveles $a_i$. Cada decisión de marca sólo puede cambiar si queda un $a_i$ a distancia $\le\rho$ del valor correspondiente de $H_i+G_i+\eta$ en el nodo. Para un test de lista se usan sólo los nodos especificados por esa lista, también si los nuevos valores ya producen otra. Hay a lo sumo $3 b^{-2}$ franjas para esas decisiones.

El volumen y todas las cotas son polinómicos, de modo que vale [395, (1)] para $D$ fijo suficientemente grande, incluso extendiendo por cero el peso y la barrera fuera del cubo de (3). Las variables de integración son a lo sumo tres. Por [395, (2)] con $N>D_0+10$ la diferencia para cada lista cuesta $C b^N$. La ley usada para $\psi(B)$ es la conjunta con la lista, sin condicionar en que se la haya producido.

### 5. Suma

Sumando los términos de (3) y las listas, el error en cada paso interior es
$$
        C v^C(\beta^4+b^2+b^{N-D_0})+\mathcal E_* .
$$
Las potencias de $v$ fuera del término a precisión arbitraria se fijan antes de tomar $\epsilon$ pequeño. Como $4\cdot0.485=1.94$, podemos asegurar costo $\le C b^{1.503}$ con $0<\epsilon<0.003$, disminuyéndolo más en las restricciones anteriores. Fijamos después $A_*$ para los números finitos de precisiones y de cotas de potencia requeridos, uniformemente para las listas y las posiciones. La suma de $\le b^{-3/2}$ pasos interiores cuesta $O(v^{-1})$. Con [393, §4] y el retorno al test original, se conserva ese orden.

Para $u$ grande elegimos $l=\lceil u^{3/(2\epsilon)}\rceil$ en [393, (1)], de modo que $u\le v\le2u$. Basta $a_1>A_*/\epsilon$ para asegurar $K\ge b^{-A_*}$ y se obtiene (1). La elección sólo da existencia de un exponente. $\square$

---

<a id="capitulo-397"></a>

## [397] Columna y variación cerca del máximo sin cambiar de precio

Usamos [393] en un paso interior con $x_1\le\cdots\le x_k$. Para $C_0>0$ fijo sea $\mathcal B$ el evento de que en algún intervalo cerrado $I\subset[-2L,2L]$ de longitud a lo sumo $C_0 r_0$ se tenga
$$
       \Delta_I(H_k-H_1)>0,\qquad
       \sup_I(H_i+G_i)\ge m_i-10\beta
                                 \quad\text{para algún }i\le k .
$$
Aquí $\Delta_I$ es el incremento de izquierda a derecha. Para $\epsilon$ suficientemente pequeño y $A_*$ suficientemente grande hay un mayorante medible de este evento de probabilidad a lo sumo
$$
                       C v^C r_0^{0.55}+\mathcal E_* .              \tag{1}
$$
La potencia de $v$ se puede tomar fija antes de elegir $\epsilon$. El evento se cobra sin decidir ninguna lista de [396].

### 1. Acoplar una columna

Sea $w=1-t\ge\gamma$. Para cada $i$ por separado se puede acoplar la columna $G_i$ con una columna $G^R$ de $R_{t,1}(\cdot;y_i)$, manteniendo al par independiente del pasado, de manera que
$$
         \sup_{|u|\le3L}|G_i(u)-G^R(u)|\le C b^3                    \tag{2}
$$
salvo $\mathcal E_*$. Se puede usar $G_i$ crudo en el acierto. El exponente $A_*$ para cada orden de precisión se fija después del $a_1$ de [396]. Éste se obtuvo sin usar (1).

En las unidades de la losa, $S=wK$ y la fase es $\theta'=\{\theta+Kt\}$. La columna se lee en posiciones $u/w^{2/3}$ con destino $y_i/w^{2/3}$ en radio $4v^{734}$. Aplicamos en ambos campos la inversión de tiempo y de filas de [386, §2]. Para OSBD, si $i',j'$ son las filas correspondientes,
$$
 \max\{H(i',j'),H(i',j'-1)\}
                  =\max\{H'(-j',-i'),H'(-j',-i'-1)\}
$$
por [288, §2], también con piso. La separación $j'>i'+1$ se cumple aumentando $A_*$. El centro de las primeras alternativas es idéntico y la corrección en la segunda es a lo sumo $C S^{-1/3}$ tras normalizar, por [381, (1)–(2)]. La fase $\{-\theta'-S\}$ en la orientación reflejada da a argumentos $(-y_i,-u)/w^{2/3}$ las primeras filas del segundo máximo, salvo una traslación común y a lo sumo un vecino por extremo. Por [383, (1)–(2)] con exponente auxiliar $1/1000$, la norma fija de la diferencia entre la columna con piso y la fila reflejada, uniformemente en la ventana, está acotada por
$$
      C v^C (S^{-0.999/3}+S^{-1/3}+S^{-2/3}).
$$
Se usaron desplazamientos de hasta $3/(\omega S^{2/3})$ y la derivada de la forma en esa ventana. La cota es en unidades de losa, con factor adicional $w^{1/3}\le1$ al volver. Así el costo es $\le b^3$ salvo $\mathcal E_*$ al aumentar $A_*$. El acceso simultáneo se paga por [383]. Para el paisaje la ley se invierte exactamente por la simetría citada en [386, §2].

Tomamos una malla determinista en $[-3L,3L]$ de paso $\le b^8$ con extremos y $\le b^{-10}$ puntos. A las posiciones correspondientes de la fila reflejada aplicamos [396, (1)] con $u$ de esa nota igual a $b^{-D}$, $D>10$ suficientemente grande según la precisión requerida, y $S\ge b^{-Da_1}$. Existe un acoplamiento con costo esperado $\le C b^D$ en la distancia de supremo truncada a uno. En efecto las funciones 1-Lipschitz para esta distancia, ancladas en cero, se admiten en la comparación por dualidad de transporte en dimensión finita. Se levantan las leyes completas por desintegración en el vector finito. El error supera $b^3$ con probabilidad $\le C b^{D-3}$. En la malla original y entre nodos en las coordenadas totales usamos [393, (3)] para paso mínimo $b^8$ en la columna física y la de referencia. El costo $C v^C b^{8\cdot0.4995}$ es $\le b^3$ con la elección indicada de $\epsilon$. Esto da (2). Los relojes de la losa se pueden tomar como procesos puntuales locales en filas numerables y el paisaje en el espacio continuo de compactos. Es suficiente construir cada acoplamiento por separado y tomar el producto con el pasado.

La idea de partir de un origen y recién después invertir es la de N350 §1 de [393, §1], verificada en LW4, con el paso (2) aquí en toda la ventana.

### 2. Insumo de la referencia

Usamos únicamente el lema de separación de N326 §§2–5, (Celda-Airy), versión de [393, §1], con el argumento de N328 §4 de [395, §1] para (Tres). La segunda lectura N343, en la misma carpeta de la auditoría, es `lecturas/revisar_separacion_airy.md` e5124d2977ac5729 §§2–5. Se cotejaron LT1–4, LY1–4 y LW4 en `DEPENDENCIAS.md` 91d9639fcf0bcb80. Esas entradas constan verificadas al 15 de diciembre. El insumo usa sólo el paisaje ordinario y modelos auxiliares de referencia.

Precisamente sean $V\ge2$, $Q\le V^{-B_0}$, $\log(1/Q)\le V$, $4Q^{0.39}<V^{-30}$, con $B_0$ suficientemente grande fijo. Sean $s,w\in[V^{-1},1]$, posiciones deterministas en $[-V,V]$, $x_i<x_j$ y $G^R$ una columna del paisaje de duración $w$ independiente del pasado $H_i,H_j$ de duración $s$. Para $a_0$ fijo positivo,
$$
 \begin{aligned}
  \Pr\Big\{ &\Delta_{[z,z+Q]}(H_j-H_i)>0,\\
         &\sup_{|u-z|\le V^{-30}}
             (H_i(u)-H_i(z)+G^R(u)-G^R(z))\le a_0 Q^{0.49}\Big\}
              \le C V^C Q^{1.55}+O_m(V^{-m})                       
 \end{aligned} \tag{3}
$$
para cada $m>0$ fijo, con prefactor de exponente independiente de $B_0$. No se necesita separación inferior de los orígenes. Para orígenes iguales el primer evento es vacío.

Indicamos la verificación del uso de las dos ramas de la fuente. Se eligen las dos componentes de derivas $\pm V^4$ de un mismo horizonte estacionario, inicialmente independiente de las losas. La espiga auxiliar tiene origen $x_-=x_i-s^{2/3}\lceil V^6/s^{2/3}\rceil$ a distancia entre $V^6$ y $V^6+1$ a la izquierda de $x_i$. En los controles de N326 §3.1 sus incrementos acotan los de las espigas en la ventana pertinente. Con $A_0=Q^{0.49}$, $\delta=Q^{0.39}$, en la coincidencia del perfil inferior con $H_i$ en incrementos en $[z-\delta,z]$, (Coincidencia) de N326 §3.2 paga
$$
       C V^C (A_0/\sqrt\delta)^3 A_0\sqrt\delta=C V^C Q^{1.57}
$$
más el fallo arbitrario. Se usa el perfil superior también en el tramo restante a la izquierda, tras soltar el récord antes de $z-\delta$. El ancla se mantiene en $z$ al liberar los dos puentes de la columna independiente.

En la otra rama quedan dos incrementos estrictos de diferencias entre las tres espigas. Tras invertir la hoja se aplica N328 §4 con radio corto $\delta s^{-2/3}$ y largo $\le C V^{20/3}$. El precio es $\le C V^{21}\delta^{1.49}$. Es la versión por cuadrángulos estrictos, abiertos al aproximar por la última pasada browniana, sin usar una identificación de todas las geodésicas del paisaje extendido. En N326 §§4.2 y 5, para el intervalo derecho y cada anillo izquierdo de lectura, se fijan los valores de ambas curvas en esos tramos, incluido $z$, y los exteriores. La variación tiene versión creciente en la curva libre del pasado por las dos lecturas del mismo ensamble, la prueba superior es decreciente. La asociación separa las probabilidades. En los intervalos complementarios los puentes libres dan el precio adicional $\le C V^C A_0^2$ para el contacto, con los módulos exigidos sólo en los extremos fijados. El costo de los anillos es $O(1+\log(1/Q))$. En total la potencia en esta rama es $2\cdot0.49+0.39\cdot1.49=1.5611$. Las dos ramas dan (3). Estas verificaciones de los parámetros no requieren regularidad o coincidencia de perfiles estacionarios en OSBD.

### 3. Reunir las celdas

Cubrimos los posibles intervalos por $O(1+L/r_0)$ intervalos de ancho $Q=(C_0+2)r_0$ y paso $r_0$, de manera que cada uno de los originales quede contenido en alguno de los nuevos. Por cruce las diferencias $H_k-H_i$ y $H_i-H_1$ son no decrecientes. Si varía $H_k-H_1$ en la celda mayor, al menos una de esas dos tiene incremento positivo. En el primer caso tomamos $z$ el extremo izquierdo de la celda, en el segundo su extremo derecho. Por [393, (3)] con fallo $\mathcal E_*$, la condición de aproximación a $m_i$ dentro del intervalo implica
$$
                       H_i(z)+G_i(z)\ge m_i-11\beta .
$$
Esta unión de pruebas en celdas fijas junto con los fallos es un mayorante medible. El costo de (2) para cada columna se puede pagar antes de unir sobre sus celdas. Con esa sustitución se obtiene la prueba superior de (3) porque
$$
          11\beta+C b^3\le C Q^{0.49},\qquad
                 0.485>0.974\cdot0.49 .
$$
El segundo caso se refleja espacialmente en las dos losas de referencia. El origen $i$ es entonces el menor de los dos y el incremento positivo tiene el signo de (3). La reflexión se hace después de sustituir la columna.

Los parámetros de [393, (1)] dan $s,w\ge v^{-200}$, abscisas de módulo $\le3L$ y $V=v^{610}$. Se cumplen las tres restricciones de (3) para $\epsilon$ suficientemente pequeño fijo y $b$ suficientemente pequeño. El sumando $O_m(V^{-m})$ sigue siendo arbitrario en $b$ eligiendo $m$ después de $\epsilon$ y de las precisiones necesarias. Sumamos (3) sobre las celdas, los $k\le v$ índices y ambas comparaciones. Se obtiene (1) sin condicionar en los datos que fijan la búsqueda. $\square$

---

<a id="capitulo-398"></a>

## [398] Matrices con dimensión creciente y muchos orígenes

Usamos los relojes ordinarios de OSBD, con $0<c\le c_0<1$, horizonte reducido $K=cT$ y fase determinista $\theta\in[0,1)$ en las coordenadas de [381, (1)–(2)]. Hay constantes $a_2,C,u_0$ tales que, para $u\ge u_0$, $K\ge u^{a_2}$ y cada lista determinista con $k\le u$ y $|x_i|,|y_i|\le u$,
$$
   \boxed{\displaystyle
     d_{\rm BL}\left((A^+_{0,1}(x_i;y_i))_{i=1}^k,
                                (R_{0,1}(x_i;y_i))_{i=1}^k\right)
                                               \le C/u .}           \tag{1}
$$
Se mantiene la convención de [396] para la distancia entre las leyes. Se permiten orígenes y destinos repetidos. Se admite también el vector crudo condicionado al acceso de la lista. En particular se pueden comparar todas las parejas de una matriz si se cuenta cada casilla como una consulta.

### 1. Información exterior y actualizaciones

Seguimos la omisión de actualizaciones de N348 §§5–8, con N350 §§5–8 y N357 §§4–8, versiones y auditorías LW5–7 en [393, §1]. El control uniforme en $c$ se deduce aquí con [393]–[397]. Partimos de los términos (3) de [396], de la exploración de su §3 y de su notación, con los índices reordenados para que $x_1\le\cdots\le x_k$. En un término de grado $p$ el conjunto $S$ no vacío tiene a lo sumo tres índices. Escogemos uno de ellos, $i_*$, determinísticamente, y escribimos
$$
              H=H_{i_*},\qquad M_i=H_i-H .
$$
Para ese término se usa una realización del pasado con el ensamble de [394] de curva superior $H$, independiente del paso y del futuro. Se puede usar la misma para todas las listas de marcas de ese término porque los emplazamientos posibles están en conjuntos deterministas finitos.

Fijemos una de las listas de una a $M$ marcas de [396]. Se toma el exterior de [395] para sus $J_j$, con el futuro $G_i$ incluido. En el sentido de lectura de cada $M_i$ que no sea idénticamente cero, para puntos exteriores $r,t'$ sucesivos en ese sentido cuyo intervalo es exterior, [394, (2)] da
$$
                M_i(t')=\max\{M_i(r),D_i(r,t')\} .                  \tag{2}
$$
El segundo argumento es exterior y se permite $-\infty$. Un punto $t_0$ anterior a todas las lecturas en ese sentido tiene $M_i(t_0)$ exterior. Usamos estas fórmulas en los nodos visitados, en $\mathcal N$ y en las puntas $l_j,r_j$ de los $J_j$.

Definimos $\bar M_i$ desde $t_0$ propagando en los tramos exteriores por (2) y copiando el valor de entrada en cada $J_j$ en todo ese intervalo, hasta la punta de salida incluida. Se usa cero si $x_i=x_{i_*}$. En particular, sobre $J_j$ se obtiene una constante exterior $\bar M_{ij}$. El mapa $u\mapsto\max\{u,D\}$ es creciente y 1-Lipschitz. Por cruce, la variación de $M_i$ en cada intervalo, sea cual sea la dirección de lectura, no excede el incremento de $H_k-H_1$ allí. Por inducción se cumple en cada nodo exterior y en todos los puntos de los $J_j$
$$
             0\le M_i(z)-\bar M_i(z)\le
                W_J:=\sum_j\Delta_{J_j}(H_k-H_1).                  \tag{3}
$$
Sea $\bar B$ el vector de anclas de [396, §1] usando $H+\bar M_i$ en lugar de $H_i$ en la malla $\mathcal N$. Se tiene $\|B-\bar B\|_\infty\le W_J$ por (3). Por [393, (3)–(4)], salvo $\mathcal E_*$ se cumple $W_J\le C_M\beta$ para todas las listas cortas a la vez.

### 2. Costo con la lista verdadera

En la contribución de (3) de [396] con lista verdadera no vacía y corta, conservamos la decisión de lista y el peso $W_0(B_S,a)$ con las anclas originales. Cambiamos $\psi(B)$ por $\psi(\bar B)$ y reemplazamos (4) de esa nota por
$$
          (P H)(z)+\bar M_{ij}+G_i(z)\le a_i,
                          \qquad i\in S,\quad z\in C\cap J_j .        \tag{4}
$$
Aquí $C$ es el conjunto numerable determinista de [396, §3] para la lista considerada. Para cada ley del paso, el error integrado en esperanza de todo este cambio es a lo sumo
$$
                      C v^C b^{1.5057}+\mathcal E_* .               \tag{5}
$$

En efecto en los controles de [393], si $W_J=0$ no hay diferencia. Las consultas en $z$ de (4) se calculan con posiciones a distancia $<q$, dentro de $J_j$. Allí $H_i=H+\bar M_{ij}$ por (3), y tampoco cambia $\psi$. Supongamos $W_J>0$ y $W_0(B_S,a)\ne0$. En cada marca $z'$ hay algún $i\in S$ tal que
$$
      H_i(z')+G_i(z')\ge a_i-\eta\ge B_i-\lambda-\eta
                                \ge m_i-\beta-\lambda-\eta\ge m_i-4\beta .
$$
Alguna componente tiene variación positiva y, como todas, contiene una marca. Por tanto ocurre el mayorante de [397, (1)] para la longitud $C_M r_0$. Ese mayorante es independiente de la elección de los niveles en el sentido de que sirve el mismo para todos los $a$.

Para $p\ge2$ basta el costo completo de los dos términos integrados en $a$, que por [396, (3)] es a lo sumo $C v^C\lambda^p$ por el indicador de ese mayorante. Para $p=1$ el índice de la prueba es necesariamente el origen base y (4) coincide con la prueba original. Sólo cambia la derivada, en $\le C v^C\beta$ por (3) y [396, §2]. Al integrar se obtiene $\le C v^C\beta\lambda$ por el mismo indicador. Se usó una única lista por muestra y niveles, de modo que el cálculo con $\int |W_0(B_S,a)|\,da$ vale antes de enumerar. Los fallos de [393] se pagan con la cota uniforme de la derivada y la misma integral. Al tomar esperanzas y aplicar [397, (1)] se obtiene (5) por
$$
               \beta^2 r_0^{0.55}
                      =b^{2\cdot0.485+0.974\cdot0.55}=b^{1.5057}.
$$
No se inserta como condición nueva el valor de $W_J$.

### 3. Aplicar la comparación con pesos

Fijemos ahora una lista no vacía y corta, manteniendo el indicador de haberla producido. En el exterior se leen todas las $\bar M_{ij}$ y las $\bar M_i$ necesarias para $\bar B$. Por tanto la prueba (4) tiene nivel exterior
$$
                  g_a(z)=\min_{i\in S}(a_i-G_i(z)-\bar M_{ij})
                       \qquad(z\in C\cap J_j).
$$
Restringimos el módulo de las $G_i$ en la ventana y de las constantes $\bar M_{ij}$ a $C v^C$ con las potencias de [393, (3)] y (3). Se puede hacer con error $\mathcal E_*$ simultáneamente en las listas, ya que esas cotas están implicadas por los controles originales para todos los orígenes. La restricción en una lista es exterior, y en su fallo fijamos nivel y peso nulos.

En la lista usamos el vector $U$ formado por las cantidades siguientes.

* Las alturas de $H$ en los nodos interiores de $\mathcal N$ y en los visitados dentro de los $J_j$.
* Para $i\in S$, las lecturas de $M_i$ en esos nodos y en los dos extremos de cada $J_j$.

Son $O_M(1)$ cantidades para [395]. Se necesitan las verdaderas lecturas con $i\in S$ también fuera de las ventanas. Se recuperan exactamente con (2) desde $t_0$ o desde la punta de salida de la ventana precedente, con el valor **verdadero** de esa punta incluido en $U$. Con esto se reconstruyen las decisiones de la lista y los $B_i$ de $i\in S$. Para $\bar B$ en todos los índices bastan las alturas de $H$ y el exterior.

En consecuencia el peso de la lista es la función de $a,U$ y del exterior
$$
                 \psi(\bar B) W_0(B_S,a)
                        \mathbf1_{\{\text{decisiones de la lista}\}},
$$
con el recorte exterior indicado. La fórmula define también el peso para valores arbitrarios de $U$, usando en cada tramo (2) desde la última punta indicada aunque los nuevos valores suministrados no procedan de una hoja. El cambio de cada lectura de $H_i$ usada en las decisiones y las anclas verdaderas es a lo sumo $2\|U-U'\|_\infty$, y para las anclas modificadas basta $\|U-U'\|_\infty$. Por el argumento de franjas de [396, §4] vale [395, (1)] con $D$ fijo. La dependencia de $\psi$ en $k\le v$ introduce sólo una potencia fija por [396, §2]. Por [395, (2)] cada diferencia de integrales modificadas con indicador de lista cuesta $\le C b^N$ para $N>D_0+10$ fijado antes de $A_*$.

### 4. Cierre de la potencia

Por [396, §§1–3] y (5), al sumar sobre las listas y los términos, el costo por paso interior es a lo sumo
$$
           C v^C(\beta^4+b^2+b^{1.5057}+b^{N-D_0})+\mathcal E_* .
$$
Las potencias de $v$ de los primeros tres términos son fijas independientemente de $\epsilon$ y el último se puede cargar directamente con el número de términos $\le C v^3$. Primero se fija la comparación con un origen de [396]. Luego se elige de nuevo $\epsilon$ en las escalas del intercambio actual, de manera que, con $0<\epsilon<0.003$, el costo anterior sea $\le C b^{1.503}$ y se cumplan los márgenes de [393]–[397]. Finalmente se aumenta $A_*$ para las precisiones exigidas. Se suman a lo sumo $b^{-3/2}$ pasos, se agregan los dos extremos y se retira el suavizado como en [396, §5]. Tomando $a_2>A_*/\epsilon$ resulta (1). El paso de $A^+$ al vector crudo condicionado al acceso sólo afecta una probabilidad exponencial en $K$ por [383]. $\square$

---

<a id="capitulo-399"></a>

## [399] Potencia uniforme en ventanas crecientes del campo

En las escalas exactas la tasa para la semilla se puede tomar de potencia en el horizonte reducido $K=cT$. La misma comparación controla ventanas cuyo radio crece y donde la duración mínima tiende a cero como potencias de $K$. Para cada experimento el mismo acoplamiento sirve para todos los órdenes fijos de momento.

### 1. Resultado

Usamos el campo crudo $A$, el campo $A^+$ con piso antes del centrado y las convenciones de [381, (1)–(2), §5], [383, §1] y [388, §1]. En filas
$$
 \begin{gathered}
  i_s(x)=\lfloor\theta+Ks+\omega K^{2/3}x\rfloor,\\
  A^+(x,s;y,t)=
     \frac{H^+_{Ts,Tt}(i_s(x),i_t(y))
              +r(i_t(y)-i_s(x))-T(t-s)v(r)}{\sigma(c)T^{1/3}},\\
       r=-G'(c),\qquad K=cT,\qquad
       0<c\le c_0<1,\qquad 0\le\theta<1 .
 \end{gathered}
$$
Tomamos los relojes ordinarios bilaterales, fase y dirección deterministas. La uniformidad en ambas es exterior. Para $X\ge1$ sea
$$
  \mathcal W(X)=\{ |x|,|y|,|s|,|t|\le X,\quad t-s\ge 1/X\}.
$$
Existe $a_3>0$ tal que para cada $J\ge0$ fijo, con
$$
      \delta=1/1000,\qquad n=\lfloor K^{1/(a_3(J+8))}\rfloor,
                      \qquad X=n^\delta ,
$$
se pueden acoplar los relojes y un directed landscape $\mathcal L$ de manera que, para $K$ suficientemente grande,
$$
 \boxed{\begin{aligned}
   D_X&=\sup_{\mathcal W(X)}|A^+-\mathcal L|,\qquad
    D'_X=\sup_{\mathcal W(X)}
      \frac{|A^+-\mathcal L|}{1+(t-s)^{1/3}},\\
     \Pr\{D_X>n^{-3/10}\}&\le C_J n^{-J-6},\\
                     \|D'_X\|_p&\le C_{J,p}n^{-\min(3/10,(J+6)/(3p))}
                                    \qquad (1\le p<\infty).
 \end{aligned}}                                                       \tag{1}
$$
Están cubiertas simultáneamente las convenciones de inclusión de marcas en las puntas temporales. La falta de acceso de algún crudo en la ventana cuesta $\le C\exp(-d_0 M^2 K/X)$ con $M=c^{-1/2}$. Así las dos cotas de (1) valen también para los respectivos supremos crudos multiplicados por el indicador del acceso simultáneo, poniendo cero en el fallo. Para todo compacto de $s<t$ se obtiene en particular, con $J=0$,
$$
      \left\|\sup_{\mathcal C}|A^+-\mathcal L|\right\|_p
                    \le C_{p,\mathcal C} K^{-\rho_p},\qquad
                 \rho_p=\frac{\min(3/10,2/p)}{8a_3}>0 .             \tag{2}
$$
Todas las constantes pueden depender de $c_0$. Para una sucesión determinista con $K\to\infty$ se puede usar un solo paisaje.

Tomamos de N348 §9, N350 §9 y N357 §§9–10 de [393, §1], verificados en LW8–9, la estrategia de comparar todas las parejas de una malla en cada losa. Las estimaciones que siguen usan [361], [383] y [398], con el argumento de los dos lados de un corte de [388, §2]. Detallamos los cambios para el dominio creciente y la obtención de (1) sin elegir una nueva malla según $p$.

### 2. Control a duración variable

Elegimos $a_3$ tan grande que, para $a_2$ de [398],
$$
           S=K/n\ge n^{100+(J+8)a_2} .
$$
Fijamos tiempos de malla $j/n$ que cubren $[-X-1,X+1]$ con sus dos siguientes extremos exteriores. Para los extremos de la consulta redondeamos sólo los tiempos, en $\le1/n$. Consideramos la ventana ampliada de tiempos y posiciones de módulo $\le 2X$ y duraciones $\ge 1/(2X)$. Por fallo rápido entenderemos probabilidad $\le C_m n^{-m}$ para cada orden fijo $m$, admitiendo constantes según $J$. Los aciertos marginales se usan en cualquier acoplamiento.

En la ventana ampliada ponemos
$$
 U_A=A^+-\Phi(y-x,t-s),\qquad
 U_{\mathcal L}=\mathcal L+(y-x)^2/(t-s)
$$
con la función de [383]. Se cumplen para $P=A,\mathcal L$ y cada $\xi>0$, $p\ge1$ fijos
$$
                  \left\|\sup\frac{|U_P|}{(t-s)^{1/3}}\right\|_p\le C_{\xi,p} n^\xi .    \tag{3}
$$
En efecto dividimos las duraciones en escalas diádicas $w\le t-s\le 2w$, desde $w=1/(2X)$ hasta cubrir el máximo. Cubrimos los orígenes temporales a paso $w$ y en cada caja trasladamos el origen de tiempo, absorbiendo su fila entera y la fase. En unidades de esa losa dividimos abscisas por $w^{2/3}$, alturas por $w^{1/3}$. La forma de [383] se transforma con los mismos factores por su definición, pues el cociente que fija la dirección efectiva se conserva. El radio $R_w=1+4X w^{-2/3}$ es $\le C X^{5/3}$, muy inferior a $(wK)^{1/3}$. En [383, (1)] con parámetro temporal ocho, el costo en unidades totales es $\le C_{p',\epsilon}w^{1/3}R_w^\epsilon$. Al dividir por $(t-s)^{1/3}$ desaparece el factor $w^{1/3}$. Se cuentan $O(X^2+\log X+1)$ cajas. Elegimos $\epsilon$ suficientemente pequeño y $p'\ge p$ suficientemente grande para que las pérdidas en $R_w^\epsilon$ y en el número de cajas a la potencia $1/p'$ queden dentro de $n^\xi$. Se obtiene (3). El acceso en la ventana ampliada cuesta $\le C e^{-d_0 M^2 K/X}$ en probabilidad de fallo uniendo la estimación de [383] en esas cajas. Al quitar el divisor de (3) se puede perder $C X^{1/3}$, de ahí el peso de (1).

En las mismas cajas redondear los tiempos en $\le 1/n$ con las posiciones fijas cambia ambos campos en a lo sumo $n^{-0.32}$ salvo fallo rápido. En efecto para $A^+$ y el paisaje se aplica el módulo de [383, (1)] a las parejas de puntos con diferencias de tiempo $\le1/(nw)$, usando ahora $\epsilon=1/1000$. Para cada caja el costo en toda norma fija es
$$
       C w^{1/3} R_w^\epsilon
        \big((wK)^{-(1-\epsilon)/3}
               +(\sqrt{R_w/(nw)}+(nw)^{-1/3})^{1-\epsilon}\big)
                     +C w^{1/3}R_w^2/(nw).                         \tag{4}
$$
Se usó [383, (2)] para la parte determinista en la caja. El cambio de tiempo y el redondeo de filas están incluidos en el módulo con fase común. Aquí $\sqrt{R_w}\,(nw)^{-1/6}\le C X n^{-1/6}$, y (4) es $\le C n^{-0.33}$ por los rangos de $w,R_w$. Basta Markov a orden alto y la unión sobre las cajas. Para los tiempos ya redondeados por la cota de alturas (3) y [383, (2)], todas las consultas de la ventana ampliada tienen valor al menos $-C X^4$ en las dos leyes salvo fallo rápido. En efecto la parte determinista cuesta $\le C X^3$, y la fluctuación queda dentro de $X^2$ con ese costo en probabilidad.

### 3. Restricción de la composición

Tomamos los pares de tiempos de malla de la ventana ampliada, abscisas de consulta de módulo $\le2X$ y duración $\ge 1/(2X)$. Ponemos $Y=n^{1/12}$. Basta calcular la composición de crudos con todas las posiciones intermedias de módulo $\le Y$, salvo fallo rápido, simultáneamente para esas consultas.

Para comprobarlo, consideramos un corte en $z$ entre dos intervalos no vacíos, de duraciones $w_1,w_2\ge 1/n$. Aplicamos a los valores directos del prefijo y del sufijo de la cadena el techo
$$
     C n^\delta X^{1/3}(1+|z|+X)^{1/4}
                 -d_1\min\big\{|z-z_0|^2/X,\ K^{1/3}|z-z_0|\big\},    \tag{5}
$$
donde $z_0$ es el extremo fijo respectivo. Para OSBD usamos [361, (1)] en un intervalo determinista de longitud $8X$ que contiene todos los tiempos, tomando en la traslación la parte entera de la fila central del nuevo inicio. La duración regularizada en la unidad original es $w_i+1/K\le 2w_i$. Las dos filas efectivas difieren de las coordenadas continuas en $O(K^{-2/3})$ en la unidad original de abscisa. El descuento para una separación de ese orden es acotado incluso en la duración más corta. Al volver a la unidad original el prefactor de altura es a lo sumo $C X^{1/3}$, y el término lineal de descuento tiene coeficiente comparable con $K^{1/3}$. Se usan las cotas bilaterales de escala de [381, §1]. Esto da (5), tomando el umbral $n^\delta$ para la variable de momentos de todo orden. Para el paisaje se aplica la estimación de [388, (3)] en lo que concierne sólo a la referencia. Directamente, en la losa de duración $w_i$ se suman las colas del supremo compensado en pares de intervalos unitarios con el peso $(1+|j|+|j'|)^{1/4}$ de sus índices. Tienen momentos uniformes de todo orden por [289, (2)]. Se vuelve multiplicando alturas por $w_i^{1/3}$ y dividiendo abscisas por $w_i^{2/3}$, de modo que el crecimiento del peso cuesta a lo sumo el de (5). La parábola cubre el descuento. Las uniones de los fallos sobre tiempos de malla son polinómicas.

Si $|z|>Y$ el descuento de (5) es $\ge d_2 |z|$ en valor absoluto para $n$ grande, y supera tanto los techos positivos como $C X^4$ con margen creciente. El valor de una cadena con tal corte es estrictamente inferior al valor de la consulta por un margen uniforme. Esto prueba la restricción por composición exacta de las dos leyes, sin elegir las posiciones intermedias mediante ninguna regla.

### 4. Una matriz por paso

Dentro de $[-Y,Y]$ usamos una malla determinista con extremos y $\lceil 2Yn^3\rceil$ divisiones. Redondeamos a ella los dos extremos de cada consulta ya redondeada en tiempo. Los conjuntos de cadenas con posiciones intermedias en $[-Y,Y]$ se redondean del mismo modo. A la inversa, para representar una cadena de la malla basta devolver los dos extremos a la posición de la consulta dejando fijos los interiores. La comparación se hace con todos los valores de un paso disponibles en la caja.

En unidades propias de cada paso el radio es $Yn^{2/3}=n^{3/4}$ y el desplazamiento en cada extremo es $\le n^{-7/3}$. Por [383, (1)–(2)] con $\epsilon=1/1000$ la norma fija del supremo del cambio de un paso, aún en unidades propias, cuesta a lo sumo
$$
       C n^{3\epsilon/4}( S^{-(1-\epsilon)/3}
                          +n^{-7(1-\epsilon)/6})+C n^{3/4-7/3}.
$$
Es $\le C n^{-1.16}$, y el acceso simultáneo en la caja falla con probabilidad exponencial en $M^2 S$. Por tanto con fallo rápido el costo es $\le n^{-1.1}$ en todos los pasos. Se suman $\le C n X$ costos con factor $n^{-1/3}$ al volver a las unidades totales. La diferencia entre la consulta de tiempos de malla y la composición discreta es así $\le C n X n^{-1/3-1.1}$, salvo los fallos de §§2–4. En los mismos controles se puede calcular dicha composición con valores con piso porque hay acceso en todos sus pares.

En la matriz de cada paso hay $\le C Y^2 n^6\le n^7$ casillas. Por [398, (1)] con $u=n^{J+8}$ y el mismo $S$ y por dualidad como en [397, §1], se acoplan las dos matrices a costo esperado $\le C n^{-J-8}$ en la norma máxima de la diferencia truncada a uno, en unidades de la losa. Usamos el producto de estos acoplamientos en los pasos. En cada ley las matrices tienen las distribuciones marginales conjuntas correctas por independencia de las losas de interiores disjuntos, con las fases inducidas en todos los tiempos de malla. Se levanta el acoplamiento a los campos completos desintegrando los respectivos relojes y el paisaje en la colección finita de matrices. No hace falta independencia entre piezas tras condicionar. Los tiempos deterministas de la malla casi seguramente no tienen marcas en ninguna fila.

Por Markov la suma de las distancias truncadas es menor que uno salvo probabilidad $\le C n X n^{-J-8}$. Entonces todas las diferencias se cuentan sin truncamiento y toda cadena en la malla cambia en $\le n^{-1/3}$ en las unidades totales. Lo mismo vale para los máximos. Al juntar los errores de tiempo, de espacio y de matrices queda
$$
         D_X\le 2n^{-0.32}+C n X n^{-1/3-1.1}+n^{-1/3}\le n^{-3/10}
$$
con probabilidad de fallo $\le C_J n^{-J-6}$ para $n$ grande. Para los supremos se admiten los mayorantes medibles de [383]. Sólo se usaron aciertos marginales de cada ley y el del acoplamiento de matrices.

### 5. Momentos con el mismo acoplamiento

En la ventana original se tiene para todo $\xi>0$
$$
      \sup_{\mathcal W(X)}
       \frac{|\Phi(y-x,t-s)+(y-x)^2/(t-s)|}{1+(t-s)^{1/3}}
                                            \le C_\xi n^\xi .      \tag{6}
$$
En efecto el lado izquierdo es determinista. Por (3) para ambas leyes y por el éxito en probabilidad de §4 hay probabilidad positiva de que $D_X\le n^{-3/10}$ y a la vez los dos supremos compensados de (3) sean $\le C_\xi n^\xi$, aumentando la constante. Basta la desigualdad triangular en ese evento para deducir (6). Esta forma de acotar el cambio determinista sólo se usa para momentos, después del control en probabilidad.

Por (3) y (6) se obtiene $\|D'_X\|_{2p}\le C_{\xi,p} n^\xi$. En el fallo de §4 el costo en norma $p$ es entonces a lo sumo $C_{\xi,p,J} n^{\xi-(J+6)/(2p)}$ por Hölder. Tomando $\xi=(J+6)/(6p)$ queda (1). El acoplamiento se construyó sin usar $p$ ni $\xi$. En un compacto fijo el peso está acotado y se obtiene (2) por la elección de $n$. Para cada sucesión determinista podemos desintegrar los acoplamientos en el paisaje y tomar el producto condicional de las leyes de los relojes dado un único paisaje. No se requiere independencia entre experimentos. $\square$

El resultado se refiere a la semilla con centro exacto y unidades exactas en cada dirección. La conversión de las escalas y la acción de perfiles de entrada se deben cobrar por separado. La cota de probabilidad de (1) es absoluta incluso para duraciones crecientes. En la norma de momentos el denominador sólo se necesita aquí para el alcance a duraciones arbitrariamente grandes dentro de la ventana.
