# Intercambio a horizonte polinómico con tiempo reducido

**15 de diciembre de 2026. Objetivo B.** Preparamos una comparación a potencia en $K=cT$ para las matrices y el campo. Aislamos todos los controles del modelo que se usan antes de remuestrear la primera línea de la hoja de Airy. En particular el tiempo físico requerido por las estimaciones se mide aquí en múltiplos de $1/c$.

## 1. Marco y procedencia

Tomamos $0<c\le c_0<1$, la fase determinista común y la ley ordinaria de [381, §§1 y 5]. Escribimos $A$ para el campo crudo, $A^+$ para el campo con piso antes del centrado y $R$ para un paisaje independiente, en las unidades de [381, (1)] a horizonte reducido total $K$. Usaremos sólo los tiempos deterministas $s<t$ de una partición de $[0,1]$. En un corte se usa el mismo entero
$$
             i_t(x)=\lfloor\theta+Kt+\omega K^{2/3}x\rfloor
$$
en las dos losas adyacentes. La composición exacta y la independencia de las losas de OSBD valen para los crudos. Para una duración $w$ el horizonte de la losa es $S=wK$, su fase $\{\theta+Ks\}$ si empieza en $s$, y al pasar de las unidades de [381, (2)] a las totales se multiplican abscisas por $w^{2/3}$ y alturas por $w^{1/3}$.

La fuente es la auditoría de la línea de densidad fija, leída el 15 de diciembre en `../avances/auditoria_kpz/`. En lo sucesivo las huellas abreviadas son los primeros 16 caracteres SHA-256.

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

## 2. Control en una losa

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

## 3. Intercambio interior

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

## 4. Retirar las dos losas extremas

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

## 5. Masas a escala del paso

Sean $\mu$ la medida browniana de [382] con difusión dos y nivel Lebesgue, $S=dK$ y $\zeta$ el de [382, (1)]. Para posiciones y alturas de módulo $\le b^{-D_1}$ con $D_1>0$ fijo, y $A_*$ suficientemente grande, la diferencia entre las masas de las dos leyes de $P$ para pruebas inferiores de entrada y superiores de salida de [382] cuesta
$$
                            C\sqrt b\,S^{-\zeta}.                   \tag{6}
$$
En efecto se dividen posiciones por $b$, niveles por $\sqrt b$ y el nivel Lebesgue aporta $\sqrt b$. Basta $S^\zeta\ge b^{-D_1-1}$. Los cortes temporales son deterministas y la fase de entrada se conserva al escalar. El precio se mantiene para cualquier número finito de pruebas y para listas numerables por paso al límite. En este último uso se preserva en toda aproximación una prueba inferior y una superior. La masa inicial es finita por la segunda fórmula de [382, §1], pues basta una salida en la que siempre hay candidato de la misma fila, con momentos finitos a parámetros fijos. Para la referencia basta un candidato determinista. Al condicionar en datos independientes de $P$, las restricciones permitidas deben ser deterministas a datos fijados y con el mismo control de posiciones y niveles. El uso de una ley con densidad respecto de $\mu$ requiere primero retirar o desarrollar esa densidad.

Quedan establecidas la localización y las oscilaciones en la forma (2)–(5), los dos pasos extremos y la comparación integrada (6). El exponente de (3) basta para los usos indicados aunque sea algo menor que $1/2$ para el pasado. Queda comparar las matrices con un origen común y después controlar el encuentro de una variación de dos perfiles distintos con un máximo aproximado. $\square$
