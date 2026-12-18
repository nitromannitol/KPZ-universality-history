# Revisión adversarial de [45] · Momentos por franjas

**13 de diciembre de 2026. Dictamen favorable bajo las hipótesis de [45, §1](45_momentos_por_franjas.md).** Revisé la versión con SHA256 b738b3641e08962666f7c91c642074b2bfae2b50b88af9b6e82918fb47868433. La amplificación de (4) y el paso a (2) se cierran con los exponentes indicados. En §5 de la nota hay una precisión para $m$ impar, resuelta en §1 de este dictamen con las hipótesis ya enunciadas. En §6 doy además una consecuencia para posiciones separadas más allá de $R_e$.

Tomo como entradas de [44](44_base_de_la_induccion.md) la viabilidad y la composición **cruda** de §2, la construcción de §3, los momentos de la referencia en compactos fijos de §4 y las estimaciones gruesas (8)–(9). La revisión de esas entradas es independiente. De [39, §1](39_pruebas_de_distancia.md) sólo se supone (B) en alturas estrictamente menores, para los núcleos con piso. De [43](43_consistencia_de_centros.md) se suponen (11)–(12) en el alcance que especifica [45, §1]. Las fórmulas (3)–(4) de [43] se deducen de (B) en las alturas anteriores mediante las medias puntuales, con el mismo piso al cambiar de carta. No se toma esperanza de un peso que pueda ser $-\infty$.

La uniformidad de (2) es en las **cotas de los momentos** para cada altura, intervalo y pendiente deterministas del rango. El supremo aleatorio en la norma sí abarca todas las puntas del intervalo en la misma realización de los relojes. No se obtiene aquí una norma de un supremo adicional en pendientes o intervalos. Los centros son deterministas. Para los supremos puede usarse la descripción por cadenas finitas en compactos de [44, §2] y para el ínfimo de una función semicontinua superior basta un denso numerable del dominio.

## 1. Alturas, centros y margen de pendiente

Escribo $r_0=\ell^{-1/1000}$, $s_d=\sqrt\lambda d^{1/3}$ y $w_d=2\lambda d^{2/3}$. Para $j\le 3d/5$ el margen desde $J_d$ a cada borde de $J_j$ es al menos $\log(5/3)\ell r_0$. En particular restar el ensanche $0.01\ell r_0$ y un desplazamiento $0.05\ell r_0$ deja más de $0.45\ell r_0$. Se usa el ensanche sólo en la altura tratada como última. Para cada $d>m_b$ sus dos mitades están entre $m_0$ y $3d/5$ si $\ell$ es suficientemente grande.

Sea $i=\lfloor d/2\rfloor$. Cuando rigen las comparaciones de centros hasta $d$, la diferencia de los centros de $d$ e $i$ en la norma de $d$ vale $O(e_d)$ directamente por [43, (12)], porque al pasar de las unidades de $i$ a las de $d$ los dos factores son $(d/i)^{2/3}$ y $(d/i)^{1/3}$. La referencia a (11) de [43] en [45, §5] requiere cuidado. Para $d$ impar, $i<d/2$. Con sólo (11) en sucesivas alturas se pasa por $j=\lceil d/2\rceil$, usando (11) primero a altura $d$ y luego a altura $j$ para el par $i,j$. Esta precisión no exige extender el intervalo de (11).

En el ensanche de $J_d$, el centro provisional y los centros de ambas mitades se comparan sólo a alturas menores. Si se toma la variante de [45, §1], su diferencia con el provisional entra con la norma $o(1)$ supuesta. Al evaluar a duración $l\lambda+w_d\Delta$ en una mitad $l$, se obtiene el error $o(1)(1+|\Delta|)$ en unidades de $s_d$. Esto da (5). La condición [44, (7)] vale para los centros del rango por (12) de [43] desde la base, y en la variante figura como hipótesis. En particular
$$
 A_d-\lambda B_d=\sqrt\lambda+O(\sqrt\ell\,\ell^{-1/200}),
 \qquad B_d=1+\lambda^{-1/2}+O(\ell^{-1/2-1/200}).
$$
Por tanto $\mathcal Z_{d,\lambda}(V)>0$ para $V\ge0$. El piso no puede producir un valor positivo de $Q$.

## 2. Arranque de la amplificación

El extremo $u_*=r_0^2d^{2/3}$ satisface $u_*\ge\ell^{17/1500}$ y
$\ell^{-1/200}d^{2/3}/u_*=\ell^{-3/1000}$. Tanto los logaritmos como el error grueso se absorben uniformemente para $u\ge u_*$. Hasta $\ell^{L_0}$ se puede fijar de antemano la ventana polinómica y pedir en [44, §§2 y 6] un exponente de fallo mayor que $L_0 P+1$. Para $u>\ell^{L_0}$ puede tomarse, por ejemplo, $L_0=20+10\nu$. El piso y el valor de $\mathcal Z_{d,\lambda}(d\lambda)$ excluyen la cola baja. La media de marcas en la ventana de todas las puntas, dividida por $u$, queda acotada por
$$
 C\left(\ell^{1+2\nu-L_0}+\ell^{1+5\nu/3-L_0/2}\right)=o(1).
$$
La probabilidad de tener al menos $u$ marcas decae exponencialmente en $u$.

En $[u_0/20,u_0]$ se usa (B) para el supremo con dos perfiles constantes y para el valor en cero con dos perfiles puntuales. Para el primero se resta la prueba de umbral $u$ de la de umbral $u-1$. Para el segundo se usa la misma diferencia con $-Q$ y la identidad $(b-X)_+=(X-b)_++b-X$. La comparación de medias corresponde al umbral $-\infty$. La pérdida de probabilidad por transferencia es a lo sumo $4e_d\max(1,2\gamma\sqrt{u_0})^p$ en cada prueba. El momento de orden $q$ de la referencia en la ventana de radio $\gamma\sqrt u$, tras restar la parábola y tomar la raíz de orden $q$, es $O_q((1+\sqrt u)^{1/4})$ por [44, §4]. Como la parábola es no positiva, Markov da la holgura requerida para $q$ grande según $P$ y después $u_0$ grande. Sólo entonces se hace crecer $\ell$. El diámetro de estas pruebas termina por caber en $R_c$. No se usa (B) en $d=m$.

Para $m_0\le d\le m_b$ y $u\le u_*$, la longitud física abarcada es
$d\lambda+2\gamma\sqrt u\,w_d\le d\lambda(1+4\gamma r_0)$.
Cada duración está entre $d\lambda(1-4\gamma r_0)$ y $d\lambda(1+4\gamma r_0)$. Por tanto se puede repetir [44, §3] en esa ventana aun si el diámetro en unidades de $w_d$ excede $R_e$. Para la referencia se cubre con $O(1+u)$ cuadrados unitarios. En cada uno la pendiente de la pareja central es comparable con $\ell$ y los dos argumentos trasladados quedan acotados. Aquí esa pendiente **puede** salir de $J_d$, pero la referencia browniana reescalada tiene la misma ley a toda pendiente positiva. La forma está por debajo de la tangente original y la tangente nueva dista de la forma en $O(s_d)$ dentro del cuadrado. Basta así sumar $C_q(1+u)u^{-q}$ para la cola alta y usar el origen para la baja. Fijar $q>P+2$ y luego $u_0$ grande absorbe las constantes. El fallo del acoplamiento se paga como arriba.

## 3. Corte central y suma de los ensayos

Para $u_0\le u\le u_*$ el corte de una cadena testigo tiene $0\le V_i/(d_i\lambda)\le 3$ en las dos mitades. Si $|z|>10^{-3}r_0 d^{1/3}$, se tiene $|\Delta_i|\ge(1-10^{-3})|z|$. La penalización de [44, (8)], convertida a las unidades del padre, es al menos $c z^2$ en módulo, usando $(\sqrt x-1)^2=(x-1)^2/(1+\sqrt x)^2$ para $0\le x\le3$. En esa región $z^2>10^{-6}u_*$. Los errores de §2 son $o(u_*)$ y el error de (5) es $o(z^2)$ allí. Se descartan simultáneamente todos esos cortes, incluso si el testigo fue elegido con los relojes. Cuando el padre excede $u$, la positividad del centro permite usar el máximo crudo. Para los cortes restantes y el de la cola baja, la viabilidad de [44, §2] permite sustituir ambas piezas por sus versiones finitas fuera del evento excepcional.

Dentro de la región restante cada caja admite una terna central determinista con
$$
 \frac{|\mu_i-\lambda|}{\ell}
 \le 2\frac{\lambda}{\ell}\frac d{d_i}(10^{-3}+\gamma)r_0
 < 0.05 r_0 .
$$
El margen calculado en §1 admite el segmento entero entre $\lambda$ y $\mu_i$ a altura $d_i$. El cociente $w_d(\lambda)/w_{d_i}(\mu_i)$ tiende uniformemente a $2^{2/3}$. Las coordenadas locales respecto de las puntas centrales son los respectivos desplazamientos en la caja multiplicados por ese cociente. Para la segunda pieza el origen físico es el corte **central** de la caja. Al tomar $\eta_1$ suficientemente pequeño, ambas coordenadas en cada pieza caben en el cuadrado de radio $\gamma\sqrt{v/20}$.

Sea $l=d_i$, $\mu=\mu_i$ y $V^*=l\mu$. El cambio de la parte correctora entre las cartas, evaluado en $V=V_i$, vale exactamente
$$
 l\{U_l(\mu)-U_l(\lambda)-V_l(\lambda)(\mu-\lambda)\}
 +(V_l(\mu)-V_l(\lambda))(V-V^*).
$$
Se tiene $l^{1/3}|\mu-\lambda|/\ell\le C\sqrt v$ y $|V-V^*|/w_l(\lambda)\le C\eta_1\sqrt v$. Por [43, (3)] el cambio normalizado cuesta $C e_l(1+\sqrt v)^2=o(1)v$ uniformemente, aun en el último anillo. La tangente de $\mu$ excede la forma en $O(\eta_1^2 v s_d)$ y la de $\lambda$ la excede en
$$
 s_d\frac{4d/l}{(1+\sqrt{V/(l\lambda)})^2}\Delta_i^2 .
$$
El coeficiente de $\Delta_i^2$ tras dividir por $s_d$ tiende a $2$. Además $s_l(\mu)/s_d(\lambda)\to 2^{-1/3}<0.80$. Quedan verificados el signo, la escala y las dos constantes de (6).

Una vez agregados los errores de (5) y (6) se pueden acotar por $0.01v$, fijando primero $\eta_1$ y luego aumentando $\ell$. En la zona central esto exige $0.80(Z_1+Z_2)>0.99v$ para superar $u$. En un anillo el lado derecho que se exige es al menos
$$
 u+(1-\gamma)^2a^2-0.01v\ \ge\ 0.99v
$$
por $v=u+a^2/10$. Para la cola baja se usa únicamente la cadena que concatena óptimos en el corte $z=0$ con $x=y=0$. Allí la suma de las partes negativas ponderadas debe superar $0.99u$ y los dos factores de escala son también menores que $0.80$. En ambos casos $0.99/0.80>1.20$.

Todas las cajas se fijan antes de observar la muestra. Los $Z_i$ de cada ensayo son funciones de grupos disjuntos de filas, sin condicionar en viabilidad ni en que gane la caja. El radio de la prueba alta cabe tanto a umbral $v/20$ como a umbral $1.10v$. Si ninguno supera $1.10v$ y alguno es $\le v/20$, la suma es $\le1.15v$. Esto justifica (8) por independencia para la segunda alternativa y unión para la primera. La independencia entre cajas sería falsa y no se necesita.

Sea $N$ una cota absoluta para las cajas por región, incluyendo el ensayo bajo en la región central. Con
$$
 S=1+\sum_{k\ge0}(1+4^k/10)^{-2}<\infty
$$
la suma de (8) para $P\ge2$, dividida por $u^{-P}$, es a lo sumo
$$
 NS\{2(1.10)^{-P}+(400/u_0)^P\}.
$$
Se fija $P$ grande para el primer término y después $u_0$ para el segundo, dejando la mitad del presupuesto para los fallos de potencia arbitraria. Cada llamada a la inducción usa una altura menor, a todo umbral $\ge u_0$, o bien la estimación de §2 en $[u_0/20,u_0]$ a esa altura. La recursión es en la altura, sin inducción en el umbral. Las constantes fijas de comparación de centros afectan el comienzo del rango de $\ell$, sin entrar en $N$, $P$ o $u_0$.

## 4. Puntas móviles y mínimos en un compacto

En [45, §4] se tiene $n_{j+1}=\lfloor n_j/2\rfloor$, de modo que $m_0\le n_J\le2m_0-1$ y $n_j-n_{j+1}=\lceil n_j/2\rceil\ge m_0$ para $j<J$. El bloque central tiene altura entre $d/2$ y $d/2+2$ y todas las alturas son $\le 3d/5$ para $\ell$ grande. Los extremos están en la base. Escribiendo $h_j=2^{-2j/3}$, se tiene $0\le x-x_j<h_j$ y por tanto $|x_j-x_{j+1}|\le h_j$ aunque las dos mallas no estén anidadas. Lo mismo vale para $y$. En un bloque lateral de altura $l\asymp d2^{-j}$ resulta $w_d h_j/w_l=O(1)$. Para el centro se usa $|x_0-y_0|\le2C_0+2$.

En cada lado se toman las parejas de redondeos **realizables por una sola punta** del compacto. Hay a lo sumo $C_{C_0}2^{4j/3}$ por nivel contando ambos lados. La cuenta permite sobreestimar por el número de parejas cartesianas, pero el control de duración se aplica sólo a parejas realizables. En cada una la duración difiere de $l\lambda$ en $O_{C_0}(w_l)$, de modo que su pendiente propia dista de $\lambda$ en $O_{C_0}(\ell l^{-1/3})=o(\ell r_0)$. El margen de §1 permite usar [43, (4)] entre esas cartas. Al trasladar determinísticamente la primera punta a cero y tomar la duración propia, el peso normalizado tiene momentos de la parte negativa de todo orden por (4) de [45] en esa altura. En los dos extremos se usa directamente [44, (5) y §4] en una ventana de tamaño acotado alrededor del redondeo. Hay $O_{C_0}(2^{2J/3})$ de esas ventanas. Se puede tomar su clausura al estimar el máximo del costo.

Para una altura $l$ de esta partición la comparación con el centro provisional usa [43, (12)] entre $l$ e $i=\lfloor d/2\rfloor$. Si $l>i$ las alturas son comparables y se cambian las unidades por un factor acotado. Si $l\le i$ las unidades ya son las requeridas. La diferencia adicional de norma $\delta_d=(d|A_d-A_i|+w_d|B_d-B_i|)/s_d$ en la altura superior suma como máximo
$$
 C_{C_0}\delta_d\left[(l/d)^{2/3}+(l/d)^{1/3}\right]
$$
en unidades de $s_l$, porque $|V-l\lambda|\le C_{C_0} w_l$. Esto se aplica también en las alturas más pequeñas.

En el evento de viabilidad simultánea la suma de los pesos de esta partición da una cota inferior para todo par de puntas, por [44, (2)]. Los tiempos de los cortes crecen porque todas las duraciones son positivas y las filas distintas impiden coincidencias. Al pasar al máximo de las partes negativas por nivel se usa $\|\max_i X_i\|_q\le(\sum_i\|X_i\|_q^q)^{1/q}$ para $X_i\ge0$. Multiplicar por $s_l/s_d=O(2^{-j/3})$ y sumar por Minkowski da la serie de [45, §4], convergente para $q>4$. Para $q\le4$ se aumenta el orden. Las puntas pueden elegirse con los pesos de todos los niveles. Ningún momento se evalúa condicionado a esa elección. En la excepción de inviabilidad se acota la parte negativa del padre en el compacto por un polinomio determinista usando el piso. Tomar el exponente de fallo mayor que el grado de ese polinomio multiplicado por $q$ hace despreciable su contribución.

## 5. Diámetros crecientes

En la base se aplica directamente [44, (5) y §4]. Supongamos $d>m_b$. Para el cuadrado unitario con pareja central $(x_*,y_*)$ tomemos $\mu=\lambda+w_d(\lambda)(y_*-x_*)/d$. En la nueva carta los argumentos son
$$
 \frac{\lambda}{\mu}(x-x_*),\qquad \frac{\lambda}{\mu}(y-y_*).
$$
El origen físico se traslada por $w_d(\lambda)x_*$. La pendiente cae en el ensanche permitido porque $R_e m_0^{-1/3}=o(r_0)$. Se aplica §4 con el provisional en $\mu$ incluso cuando $\mu$ pertenece a $J_d$. No se necesita controlar la variación con $\mu$ del centro nuevo.

Para cambiar los dos centros provisionales se usa la fórmula de §3 para la corrección con los coeficientes de $i=\lfloor d/2\rfloor$, sustituyendo el multiplicador $l$ por $d$ y $V^*$ por $d\mu$. Las dos cartas caen en $J_i$ y $d/i$ está acotado. El costo es $O(e_d(1+R)^2)$ por [43, (3)] en $i$. La comparación en la carta original con el centro definitivo aporta $O(e_d(1+R))$ por §1. Para la variante aporta $\delta_d(1+R)\le 2$ bajo $\delta_d R_e\le1$. La tangente de $\mu$ difiere de la forma en $O(s_d)$ y la de $\lambda$ produce el término $-(x-y)^2$ en el núcleo, con resto $O(R^3 d^{-1/3})$. En efecto
$$
 e_d R_e^2\le\ell^{-1/1250},\qquad
 R_e^3m_0^{-1/3}\le\ell^{-191/30000}.
$$
Así cada cuadrado tiene cota absoluta en cualquier norma $L^b$ fija. Tomando $b\ge\max(q,2/\rho_0)$, el máximo en $O(R^2)$ cuadrados cuesta $C_b R^{2/b}$ en $L^q$. Esto prueba [45, (2)] y da [39, (4)] por Markov y la cota trivial para niveles menores que $R^{\rho_0}$.

La restricción a la variante con tasa sí importa para esta estimación bilateral. Como prueba, al provisional se le puede agregar a $B_d$ la cantidad $s_d/(w_d\log\ell)$. Se cumplen la cercanía $o(1)$ y [44, (7)] para $d>m_b$. El cambio en el núcleo en $(0,R_e)$ es $-R_e/\log\ell$. Para cualquier $0<\rho_0<1$ su módulo domina $R_e^{\rho_0}$, de modo que la desigualdad triangular y (2) para el provisional excluyen (2) para esa modificación.

## 6. Consecuencia para una penalización cuadrática a mayor distancia

Bajo las mismas entradas, sean $C>0$ fijo, $\lambda\in J_d$ y $B$ un cuadrado unitario determinista de puntas, en las unidades de $d$. Defínase
$$
 E=\{(x,y)\in B:\ |y-x|\le C d^{1/3},\quad
                     V=d\lambda+w_d(y-x)\ge0\}.
$$
Para $c_C>0$ suficientemente pequeño y todo $q\ge1$ fijo, uniformemente en $m_0\le d\le m$, vale
$$
 \left\|\sup_{(x,y)\in E}
       (Q_{d,\lambda}(x,y)+c_C(y-x)^2)_+\right\|_{L^q}
        \le C_{q,C}.                                             \tag{R1}
$$
Se toma cero en el conjunto vacío. Aquí basta la variante local de [45, §1] con norma $o(1)$ y [44, (7)]. La cota permite una unión sobre cuadrados deterministas a costo de la raíz de orden $q$ de su número.

**Demostración.** En la parte $|y-x|\le 10^{-3}r_0 d^{1/3}$ elijamos, cuando exista, una pareja determinista de esa parte como centro del cambio de carta de §5. Se tiene $|\mu-\lambda|/\ell\le 2(\lambda/\ell)10^{-3}r_0\le 0.004r_0$. Los argumentos reescalados quedan en un compacto fijo. Para $d>m_b$ se aplican las cotas locales de §4 a la carta provisional. La pérdida al cambiar de centros en la carta original es $O(\delta_d(1+|y-x|))$ y la de las dos correcciones provisionales es $O(e_d(1+|y-x|)^2)$ por §5, pues $|(y_*-x_*)-(y-x)|\le 2$. En lugar de Taylor se conserva la contribución exacta de la forma menos la tangente original
$$
 -\frac{4(y-x)^2}{(1+\sqrt{V/(d\lambda)})^2}.
$$
La tangente de la carta nueva cuesta $O(1)$ en las unidades de $d$. La contribución exacta absorbe ambos errores salvo una constante aditiva, puesto que $V/(d\lambda)\le1+2C$. En la base se aplica directamente la construcción de [44, §3] en la ventana física de duración comparable, como en §2 de esta revisión, y la misma cuenta para la referencia sin correcciones. El fallo de potencia arbitraria se absorbe por los momentos polinómicos de las cuentas de Poisson en esa ventana.

En el resto de $E$, [44, (8)] penaliza en al menos $c'_C(y-x)^2$ en módulo por el mismo tope $1+2C$ para la duración relativa. Los dos términos de error son $o(r_0^2 d^{2/3})$ por §2. La rama del piso tampoco contribuye pues $\ell^{10+4\nu}/s_d$ domina $d^{2/3}$ y el centro es positivo. Por traslación simultánea de las puntas el intervalo físico que contiene todos los extremos de $E$ tiene longitud $O_C(\ell d)$. Los momentos de cada orden de la cuenta total en las $d$ filas son polinómicos en $\ell$. Cauchy–Schwarz permite pagar el evento excepcional con un exponente de fallo suficientemente alto. Se obtiene (R1).

Esta consecuencia se refiere a pesos entre puntas. La localización de todos los cortes de una trayectoria y el acoplamiento de rectángulos separados de [39, §2] aún requieren una prueba adicional.
