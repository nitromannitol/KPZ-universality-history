# Momentos para la ley con visitas a partir de las comparaciones a alturas menores

**13 de diciembre de 2026.** En el régimen de [44] se obtiene la primera cota de una sola ley de [39, §2]. Se usan ventanas de ancho proporcional a la raíz de la desviación buscada para no perder una potencia por la elección del corte. La inducción para las colas muy bajas se hace primero en un punto. Se pasa a la uniformidad con una construcción de caminos desde las dos puntas.

## 1. Hipótesis y orden de aplicación

Fijemos $m_b<m\le\ell^\nu$. Para cada $m_0\le j<m$ y $\lambda\in J_j$ supongamos la prueba básica (B) de [39] con $e_j$ en [44, (1)] hasta $R_c$ y las comparaciones de centros [43, (11)–(12)] para esas alturas, uniformemente sobre sus intervalos comunes de pendientes. Se usan los centros de [44] en la base. En particular se tiene [43, (2)] en esas alturas. Las constantes en la comparación de centros se fijan antes de hacer crecer $\ell$.

Para la altura nueva $m$ admitimos tanto los centros $A_m,B_m$ que satisfagan (11)–(12) de [43] con las alturas previas como el **centro provisional**
$$
                 A_{\lfloor m/2\rfloor},\quad
                 B_{\lfloor m/2\rfloor}.                         \tag{1}
$$
Para las estimaciones locales basta incluso un centro cuya diferencia con (1) en la norma de (11) sea $o(1)$ uniformemente y que cumpla [44, (7)]. Para (2) a diámetro creciente exigimos en esa variante que la diferencia en la norma de (11) sea $O(R_e^{-1})$ con producto por $R_e$ a lo sumo uno para $\ell$ grande. En las estimaciones locales se permiten en esta altura las pendientes a distancia $\le c_*\ell^{1-1/1000}$ de $J_m$ con $c_*=1/100$, empleando (1) en las pendientes adicionales. La inclusión en los dominios anteriores se usará para sumandos de altura $\le 3m/5$. La notación $Q_{m,\lambda}$ de [44] se ajusta al centro así elegido.

**Proposición.** Para cualquier $q\ge1$ fijo hay una constante $C_{q,\rho_0}$ tal que para un intervalo $I$ de longitud $R$, $1\le R\le R_e$, y $\lambda\in J_m$,
$$
      \big\|\ \sup_{x,y\in I}|Q_{m,\lambda}(x,y)+(x-y)^2|\
              \big\|_{L^q}\le C_{q,\rho_0} R^{\rho_0}
                       \qquad(\rho_0>0).                         \tag{2}
$$
Se puede tomar el mismo $C_{q,\rho_0}$ para cualquier altura hasta $m$, incluida la base. No depende de las constantes fijas en las hipótesis de centros, aunque el umbral de $\ell$ puede depender de ellas. En particular se obtiene (4) de [39] para el exponente de fallo que se elija. La prueba sólo usa (B) en ventanas de tamaño fijo para cada cota de momentos que se busque, además de las comparaciones puntuales de [43]. No se usa (B) en la altura nueva.

## 2. Las dos probabilidades que se amplifican

Fijemos $\gamma=10^{-6}$. Para $d\le m$ en el rango, $\lambda$ permitida y $u\ge1$, consideremos
$$
 \begin{split}
      p^+_{d,\lambda}(u)&=\Pr\{\sup_{|x|,|y|\le\gamma\sqrt u}
                                           Q_{d,\lambda}(x,y)>u\},\\
      p^-_{d,\lambda}(u)&=\Pr\{Q_{d,\lambda}(0,0)<-u\}.
 \end{split}                                                     \tag{3}
$$
En la primera se omiten puntos de duración negativa. Por invariancia simultánea en los dos argumentos valen las mismas probabilidades trasladando el centro de la caja. Probaremos para todo $P$ suficientemente grande, con $u_0=u_0(P)$ fijo suficientemente grande,
$$
       p^+_{d,\lambda}(u)+p^-_{d,\lambda}(u)\le u^{-P}
                 \qquad(u\ge u_0,\ d\le m).                     \tag{4}
$$
Se incluye para $d=m$ el intervalo ampliado anterior. Las alturas $d<m$ usan sólo $J_d$.
**Extremo grande de $u$.** Pongamos $r_0=\ell^{-1/1000}$. Para $u\ge r_0^2 d^{2/3}$ y $u\le \ell^{L_0}$, con $L_0$ un grado fijo grande, (4) con constante arbitrariamente pequeña se sigue de [44, (8)–(9)]. En efecto $d\ge m_0$ y $r_0^2d^{2/3}$ domina cualquier polilogaritmo y el error $\ell^{-1/200}d^{2/3}$. La ventana hasta ese tope tiene tamaño polinómico en $\ell$. La versión con piso para el signo alto no agrega una contribución, porque $\mathcal Z_{d,\lambda}(V)>0$ para $V\ge0$ por [44, (7)]. Para el signo bajo el piso sólo sube el valor.

Para $u>\ell^{L_0}$ el signo bajo es vacío con $L_0$ grande según $\nu$, por el piso. Para el signo alto, el número de marcas en el intervalo físico que abarca todos los extremos de (3) en las $d$ filas tiene ley de Poisson de media $\le C \ell(d^2+d^{5/3}\sqrt u)$. Esta media es $\le u/4$ fijando $L_0$ suficientemente grande. Se requiere al menos $u s_d\ge u$ marcas por la positividad del centro crudo. Por Chernoff se obtiene (4) con margen.

**Extremo acotado de $u$ en alturas anteriores.** Para $u\in[u_0/20,u_0]$ y $d<m$, (B) en (3), a umbrales de distancia uno hacia el interior de la cola, transfiere ambas cotas desde la franja browniana con error $\le C_{u_0}e_d$ por [29, (4)] y su aplicación a la cola baja. En efecto la prueba superior usa perfiles constantes en la caja de (3), y la inferior sólo un punto. Para el bajo se puede usar que las diferencias de esperanzas de la parte negativa cuestan a lo sumo el doble de (B). En ese intervalo los diámetros son fijos mientras crece $\ell$. En la referencia la probabilidad es $\le u^{-P}/4$ haciendo $u_0$ grande, por [44, §4] con momentos de orden arbitrario y, por ejemplo, $\rho_0=1/4$. Así vale (4) en la zona acotada anterior con holgura. No se pide esta transferencia para $d=m$.

**Base a todo nivel.** Para $d\le m_b$ y $u_0\le u\le r_0^2 d^{2/3}$ queda la posibilidad de diámetros mayores que $R_e$. El acoplamiento de [44, §3] con norma de error $\le\ell^{-1/8}$ sigue valiendo hasta ese tope, pues sólo se usó la longitud física $\le C\ell^{21/20}$ y duraciones comparables en la ventana abarcada. La referencia browniana se estima cubriendo la caja de (3) por $C(1+u)$ cajas unitarias y cambiando en cada una a la pendiente de su par central como en [44, §4]. Aunque la aproximación por la parábola ya no tenga error menor que uno, la forma $V+2\sqrt{dV}$ sigue por debajo de la tangente de la carta original. Al restar la forma en lugar de la tangente, los momentos locales del error son uniformes por ese argumento de [44] en la carta nueva. Una unión con potencia suficientemente grande da (4), aumentando $u_0$ y $\ell$ si hace falta. Para la cola baja basta el punto.
## 3. Amplificación en una división por mitades

Sea $d>m_b$ y $u_0\le u\le r_0^2 d^{2/3}$. Partimos en dos franjas independientes $d_1,d_2$ con diferencia a lo sumo uno. Trabajemos en las unidades de $d$ a pendiente $\lambda$ y escribamos $z$ para la posición del corte tras restar $d_1\lambda$ y dividir por $w_d$. Las dos duraciones de los tramos de una trayectoria son
$$
               V_1=d_1\lambda+w_d(z-x),\qquad
               V_2=d_2\lambda+w_d(y-z).
$$
Para la zona estudiada la duración total está entre $0.9d\lambda$ y $1.1d\lambda$. Todos los errores de probabilidad arbitraria en potencias de $\ell^{-1}$ de este paso pueden uniformarse en las ventanas físicas mediante [44]. El error al usar $\mathcal Z_{d_i,\lambda}$ en las piezas en lugar del centro común del padre, por pieza y en unidades de $s_d$, es
$$
                      o(1)(1+|z|+|x|+|y|),                     \tag{5}
$$
por [43, (11)–(12)] o la variante de §1. Los cocientes de alturas están acotados. Incluso para la extensión de $J_m$ se pueden usar esos centros en las alturas menores.

Si $|z|>10^{-3}r_0 d^{1/3}$, por [44, (8)] en las dos piezas, la suma centrada por la altura total no puede superar $u$ salvo excepción arbitraria. En efecto $|x|,|y|\le\gamma r_0 d^{1/3}$ y en todo el rango factible $V_i/(d_i\lambda)\le3$, de modo que la penalización es al menos $c z^2$ en módulo. Los errores de [44, (8)] son $o(r_0^2d^{2/3})$ por la elección de los exponentes y (5) es absorbible. En esta exclusión se usa el modelo crudo y la aditividad de peso en el corte. En la zona restante las duraciones son comparables y vale la viabilidad simultánea de [44, §2] para las dos piezas, por lo que el piso no interviene.

Para la cola alta dividimos el rango restante de $z$ en una parte $|z|\le\sqrt u$ con parámetro $v=u$, y anillos
$$
       a\le|z|\le 2a,\quad a=2^k\sqrt u,\quad
                      v=u+a^2/10,\quad k\ge0 .
$$
Se intersectan con el rango permitido. En cada parte cubrimos el espacio de $x,z,y$ con cajas de lado $\eta_1\sqrt v$ donde $\eta_1$ es una constante absoluta suficientemente pequeña. El número de cajas por parte es una **constante absoluta**, pues todos los lados tienen longitud $\le C\sqrt v$. Para cada caja escogemos como centro una terna determinista de la parte en ella, con duraciones $V_i^*$ y cartas auxiliares $\mu_i=V_i^*/d_i$. Se tiene $|\mu_i-\lambda|\le (1/20)\ell r_0$ para $\ell$ grande por los topes anteriores. En particular $\mu_i\in J_{d_i}$ dentro del margen de [44, §1]. Los argumentos reescalados de la franja $i$ para la caja, trasladados por las puntas centrales de esa franja, tienen módulo $\le C\eta_1\sqrt v$. Se elige $\eta_1$ tan pequeño que sea $\le\gamma\sqrt{v/20}$.

Sean $Z_i$ los supremos de la parte positiva del núcleo $Q_{d_i,\mu_i}$ en los respectivos cuadrados de radio $\gamma\sqrt{v/20}$ de esas coordenadas. Son independientes **para la caja determinista**. Se tiene la cota superior para cada pieza en la caja
$$
 \frac{K_{d_i}^f-\mathcal Z_{d_i,\lambda}(V_i)}{s_d}
     \ \le\ 0.80 Z_i-\tfrac12 \Delta_i^2
          +C\eta_1^2 v+o(1)v,\qquad
                   (\Delta_1,\Delta_2)=(z-x,y-z).               \tag{6}
$$
En efecto $s_{d_i}(\mu_i)/s_d(\lambda)\to2^{-1/3}<0.80$ uniformemente. El efecto de los centros de referencia se calcula interponiendo la forma $V_i+2\sqrt{d_i V_i}$. Al restar la tangente de $\lambda$ la pérdida en la forma es
$$
       \frac{4(d/d_i)}{(1+\sqrt{V_i/(d_i\lambda)})^2}\,\Delta_i^2
$$
en unidades del padre. Al restar la de $\mu_i$ la pérdida es $\le C\eta_1^2v$ por la anchura de la caja. Para el cambio en las correcciones de centros se aplica [43, (3)] entre $\lambda$ y $\mu_i$ en altura $d_i$, también al término de pendiente multiplicado por $V_i-V_i^*$. El costo es $\le C e_{d_i}(1+\sqrt v)^2=o(1)v$. Éste es un uso de comparaciones de medias de alturas estrictamente menores.

Por (5)–(6) y la elección de $\eta_1$, si se supera $u$ en el padre, en alguna caja debe cumplirse
$$
                          Z_1+Z_2>1.20 v.                       \tag{7}
$$
En efecto en la parte central los errores agregados son $\le v/100$ y en un anillo $\tfrac12(\Delta_1^2+\Delta_2^2)\ge(1-\gamma)^2 a^2$. La misma necesidad para la **cola baja puntual** se obtiene con $v=u$, $x=y=z=0$, reemplazando los $Z_i$ por las partes negativas de los dos valores puntuales de $Q_{d_i,\lambda}$. Se concatena por ese único corte y se usa (5). Esta última prueba no requiere unionar en anillos.

En (7) o bien algún término es $>1.10v$ o bien ambos son $>v/20$. Para cualquiera de las dos colas, la hipótesis a altura menor y la independencia dan costo por ensayo
$$
                          2(1.10v)^{-P}+(v/20)^{-2P}.            \tag{8}
$$
Los umbrales pertenecen al rango de (4) o a la zona acotada de §2, y los cuadrados de $Z_i$ están contenidos en los de (3) para los dos umbrales. Sumamos los ensayos de ambas colas. La suma de los $(u/v)^P$ sobre los anillos es acotada por una constante absoluta para $P\ge2$. Se elige $P$ tan grande que la contribución total del primer término de (8), incluido el número de cajas por anillo y los ensayos centrales, sea $\le u^{-P}/4$. Después se elige $u_0$ para que el segundo término cueste también $\le u^{-P}/4$. El resto de la cota paga las excepciones de potencia arbitraria, ya que $u$ es a lo sumo polinómico en $\ell$. Se cierra (4).

Usar para los $Z_i$ únicamente cuadrados de lado uno a todos los niveles de la desviación daría una pérdida creciente en $u$ en el término de una sola pieza grande. La anchura $\gamma\sqrt u$ en (3) es la que permite absorber toda la suma con $1.10^{-P}$.
## 4. Extremos variables para la cola baja

Primero acotamos todos los momentos de $\sup_{|x|,|y|\le C_0}|Q_{d,\lambda}(x,y)|$ para $C_0$ fijo, incluidas las pendientes adicionales de §1 cuando $d=m$. La parte superior se obtiene de (4) para $u\ge (C_0/\gamma)^2$ y la base de [44]. Para la inferior, a altura $d>m_b$ construimos una familia de cortes para **cada** pareja de puntas.

Sea $n_j=\lfloor d/2^{j+2}\rfloor$ hasta el último $j=J$ con $n_j\ge m_0$. En el corte tras $n_j$ filas usemos en las unidades del padre el desplazamiento $x_j$ obtenido redondeando $x$ hacia abajo al múltiplo de $2^{-2j/3}$ más próximo por ese lado. Queda sobrentendida la duración $\lambda n_j$ hasta el corte al formar su tiempo físico. En el corte a $n_j$ filas del final usamos el redondeo análogo $y_j$ de $y$, tomando como origen físico en él $(d-n_j)\lambda$. Hay un bloque intermedio de $d-2n_0$ filas, un bloque de $n_J$ filas en cada extremo, y bloques de alturas $n_j-n_{j+1}$ a ambos lados para $j<J$. Estos últimos son $\ge m_0$ y $\asymp d2^{-j}$. Los dos extremos son de altura entre $m_0$ y $2m_0+1$ y están en la base. Todos los argumentos de duración son comparables con la altura del bloque por $\ell$ para $\ell$ grande, pues los incrementos de los desplazamientos entre cortes consecutivos son $\le C_{C_0}2^{-2j/3}$, del orden de la anchura de ese bloque en unidades del padre. Por [44, §2] hay viabilidad simultánea salvo fallo arbitrario.

En cada bloque de altura $l$ se usan directamente las unidades de $l$ y la carta de $\lambda$ al leer el peso. El desplazamiento relativo entre sus puntas está acotado por una constante según $C_0$. En cada pareja **fija** de estas puntas hay momentos uniformes de la parte negativa del peso centrado en $\mathcal Z_{l,\lambda}$, al dividir por $s_l$. En efecto se pasa a la carta $\mu$ de la duración propia por [43, (4)] y se usa (4) de la presente nota en cero. Se tiene $\mu\in J_l$ pues $l\le 3d/5$ y $l^{-1/3}=o(r_0)$, incluso si se parte de la extensión en §1. Todos los $l$ son estrictamente menores que $d$. En los dos extremos con la punta original aún variable quedan intervalos de longitud acotada en unidades del bloque alrededor de cada redondeo. Aquí se usa (5) de [44] y su §4 para los momentos de la norma en tales ventanas de tamaño fijo.

Hay a lo sumo $C_{C_0}2^{4j/3}$ elecciones de parejas de redondeos en cada nivel, incluidos los intervalos extremos, y un número acotado en el centro. Se puede pagar el máximo de los costos negativos en norma $L^q$ por $C_q 2^{4j/(3q)}$. En el paso a los centros del padre se pierde además a lo sumo una constante en unidades de cada bloque, por [43, (12)] y §1. Para la variante $o(1)$ en el centro nuevo se observa que el costo de esa diferencia en el bloque es $o(1)$ multiplicado por $O((l/d)^{2/3}+(l/d)^{1/3})$, y la comparación con el centro provisional se hace por alturas menores en una pendiente común. Los momentos del costo agregado en unidades del padre son por tanto acotados por
$$
                      C_q\left(1+\sum_{j\ge0}
                            2^{-j/3+4j/(3q)}\right)<\infty
                              \quad(q>4)
$$
por Minkowski. Se usa la concatenación de (2) de [44] para una cota inferior y se pagan las excepciones de inviabilidad mediante el piso y cotas polinómicas deterministas para la parte negativa en el compacto. Se obtiene la afirmación para todo $q$ fijo por aumento del orden del momento.
## 5. Traslación de la carta de trabajo

Para $d=m$ y $\lambda\in J_m$ cubrimos el cuadrado de (2) por $O((1+R)^2)$ cuadrados unitarios. En cada uno cambiamos a la duración central $\mu$ como en [44, §4]. La carta está en el intervalo ampliado de §1 ya que $R_e m_0^{-1/3}=o(r_0)$. Para esa carta usamos **siempre** el centro provisional (1), aunque $\mu\in J_m$. Los cálculos de §§2–4 valen para cualquiera de las opciones de §1, independientemente de las demás, pues no necesitan estimaciones en el nuevo centro a otra pendiente de la misma altura.

Para comparar los centros se reemplaza primero en la carta original el centro real por (1). Por [43, (12)] con $i=\lfloor m/2\rfloor$ y $j=m$ (o dos usos de (11) pasando por $\lceil m/2\rceil$ si $m$ es impar) cuesta $\le C e_m(1+R)$ en las unidades de altura propias, luego $\le1$ para $\ell$ grande. Si sólo se asumiera cercanía $o(1)$ sin tasa a (1), este paso cuesta $o(1)(1+R)$. En ese caso la afirmación (2) en ventanas crecientes se usa únicamente para (1) o se exige además que el costo sea acotado hasta $R_e$. En las dos cartas provisionales la comparación de correcciones se hace por [43, (3)] en **altura anterior** $\lfloor m/2\rfloor$ a las dos pendientes. Usar $m$ en lugar de $\lfloor m/2\rfloor$ en los términos de (3) sólo multiplica por constantes. El costo de corregir la altura y la pendiente respecto de la referencia es $\le C e_m(1+R)^2$. El error de Taylor de la referencia para el paso a la parábola cuesta $\le C R^3 m^{-1/3}$ como en [44, §4]. Todos son acotados por una constante para $\ell$ grande. En consecuencia las normas en cada cuadrado unitario tienen momentos de todo orden uniformes. Al tomar el máximo y aumentar el orden del momento como en [44, §4] resulta (2). Para alturas $d<m$ se repite con $d$ como altura superior, y para la base se aplica directamente [44].

No se ha obtenido aún la localización de trayectorias en tubos. Ésta requiere extender las cotas sobre pesos al máximo desvío durante el recorrido, con el alcance en probabilidad de [39, §2].
