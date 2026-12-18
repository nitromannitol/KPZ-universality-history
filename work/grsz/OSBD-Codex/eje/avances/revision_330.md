# Revisión independiente de [330] · Una lista, dos cotas y el minimizador observado

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [330](330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md), SHA-256 7c8acf25d9961ddd84cef0d3d401908909971544211c27bb498deb6b54b8493d. Se sostienen (1)–(9), la cobertura simultánea, el costo medio en marcas y la transferencia en probabilidad a los campos de [326]. No encontré una brecha. Es esencial mantener separados el evento finito de cobertura a cualquier tamaño, la estimación asintótica de ancho al cortar en $d\ge16t/A$ y el límite con centros aleatorios cuando la probabilidad de fallo tiende a cero.

## 1. Fuentes y convenciones

Usé los enunciados anteriores en las versiones siguientes, con prefijos SHA-256.

| Fuente | Versión | Uso |
|---|---|---|
| [56, §§1–2] y [67, §2] | 86a13225ca7f4fb1, d6081b91cbc7703c | Concavidad y bandas deterministas de valor |
| [59, §1] y [208, §§1–2] | ee11e302642973a4, e6d08132f68154dd | Semilla, dualidad y expansión del flujo |
| [261, §1] y [267, §§1–2] | 8c9a6e0e4badaa0e, 751f46097f96af2e | Apoyos y generadora de un signo |
| [329, (1)–(2)] | be71d8d7d0e40c51 | Sesgo y cola inferior a precio fijo |
| [64, (2)] y [325, (9)] | 655206a99ac9dc65, 9c3bed007210d13f | Secantes de la forma |
| [326, §§1–3] | 4381f4a96a32cd89 | Campos simultáneos y centros efectivos |

Cotejé las [revisiones de 267](revision_267.md), 04cf8c9362816cae, y [de 329](revision_329.md), 928bd3972d61aa6c. La segunda usa la versión de [329] con el dominio de la contracción explicitado. En esta revisión sólo hace falta la estimación unilateral inferior de [329] junto con su sesgo.

Para $d$ filas en $[-d+1,0]$ se leen $d$ premios, con $0\le n<d$ **avances**. La evolución inversa de [267, §1] parte de la lista de cero en el destino e inactividad en las demás filas. Al anteponer una marca en $i$ se reemplaza el valor antiguo $A_i$ por $A_i+1$ y el de $i-1$ por $\max(A_{i-1},A_i+1)$, omitiendo el segundo cambio si cae fuera de la banda. Es la identidad de la actualización de [59] dentro del máximo contra un perfil arbitrario. La lista queda exacta para todos los orígenes de la banda porque las trayectorias nunca retroceden al leerse hacia adelante. Un origen inaccesible aporta $-\infty$. En particular, para $d=1$ sólo aparece la vertical, que garantiza $W^d(s)\ge0$ en todos los casos. Incluir o excluir las marcas en los dos cortes deterministas da la misma ley.

Como prueba finita de índices, comparé en memoria esa lectura inversa con la actualización directa desde cada semilla por separado, para todas las palabras de longitud de cero a seis sobre una a cuatro filas. Coincidieron los 25 384 premios de las 6 688 palabras, incluidos los fallos de acceso. La justificación general es la identidad determinista anterior.

## 2. Evento único de cobertura

El intervalo $\lambda\le g(\lambda)\le\lambda+2\sqrt\lambda$ para $\lambda>1$ viene de las primeras visitas de [56] y de la comparación con el libre de [67]. Así $1\le G(c)\le1+2\sqrt c$ sobre $0<c<1$. Si $s<0$, al maximizar $2\sqrt c+sc$ sobre todos los $c>0$ se obtiene $-1/s$, y sobre $0<c<1$ se dispone además de la cota dos. Esto prueba $v(s)\le U_s$, incluso en el precio de control $-a$. Para $s\ge0$ basta $3+s$.

En [267, (1)] se pone el parámetro $\theta/v(s)$, legítimo porque $v(s)\ge1$. La cota sobre la generadora centrada de $W(s)/v(s)$ da
$$
 \log\mathbb E e^{\theta(W(s)/v(s)-t)}
 \le t(e^\theta-1-\theta)
 \le\frac{t\theta^2}{2(1-\theta/3)},\qquad 0<\theta<3.
$$
La última desigualdad usa $k!\ge2\cdot3^{k-2}$ para $k\ge2$. Si $z=\sqrt{2u/t}$, $\theta=z/(1+z/3)$, al restar $\theta(tz+u/3)$ del último mayorante queda $-u$. En particular el coeficiente de $u$ en $Q$ es $1/3$.

Para la otra cola, con $m=\mathbb EW(s)$, [329, (1)] da
$$
 t v(s)-m\le 2\sqrt{L_s m l_t}+L_s l_t,
 \qquad m\le t v(s)\le t U_s .
$$
Se suma $\sqrt{2L_s m u}$ de [329, (2)] y resulta exactamente $E_s$. Esto justifica la mejora de $U_s$ para precios negativos aunque en [329] la cota general fuese tres.

Añadimos filas independientes a la izquierda y pedimos $W(s)\le v(s)Q$ en $\mathcal S^+$ y $W(s)\ge tv(s)-E_s$ en $\mathcal S$. Por unión, el fallo es a lo sumo $(|\mathcal S^+|+|\mathcal S|)e^{-u}$. No se necesita independencia entre precios. Para $n\ge d$ cada $\rho>s$ permitido da
$$
 H_n+sn\le W(\rho)-(\rho-s)n
          \le U_\rho Q-(\rho-s)d .
$$
La elección $3$ siempre existe. El máximo de la lista observada y el mínimo de estos mayorantes cubre $W(s)$ por arriba. Así se obtiene (6), que ya sólo involucra datos observados y la función determinista $v$. Al volver a la ley marginal se conserva la garantía. Mientras se usen los premios completos para probar la coincidencia en §3, se puede permanecer en la extensión y proyectar al concluir.

Para $A\le\lambda\le4A$, por [208, (3)] cualquier supergradiente $b_\lambda$ produce un minimizador $s_*=\lambda b_\lambda-g(\lambda)$ de $\lambda v(s)-s$, de valor $g(\lambda)$. Enviando la otra punta de la recta de apoyo a infinito y a $1+$ resulta
$$
 1\le b_\lambda\le\frac{g(\lambda)-1}{\lambda-1}
       \le 1+\frac{2\sqrt\lambda}{\lambda-1}.
$$
De ahí $s_*\ge-2\sqrt\lambda\ge-4R$ y $s_*\le(g(\lambda)-\lambda)/(\lambda-1)\le4/3$. En particular la malla tiene un punto $s$ a la izquierda, incluido el caso $s=s_*$ en el extremo. Como $v$ es no decreciente, $\lambda W^d(s)/Q-s\le g(\lambda)+h$. La elección unilateral elimina el posible factor $\lambda$ en el pago del hueco. Por otra parte cada candidato del mínimo superior domina $g(\lambda)$ por (6). La concavidad encierra todo apoyo entre las dos secantes de (4), en el sentido escrito. En los extremos de la banda sólo se ofrece la cota determinista para apoyos al quedar vacío el rango de $y>0$.

Todo lo anterior se desprende en bloque de las desigualdades a precios prefijados. Permite variar $\lambda,y$ después de ver los datos y hacer intersecciones, incluso con empates del minimizador. Las funciones de valor son mínimos finitos de afines y las operaciones de intersección preservan medibilidad. El evento de cobertura tiene una condición suficiente medible de la probabilidad afirmada. Repetir seleccionando un resultado favorable requeriría controlar el presupuesto total.

## 3. Ancho y reducción del número de filas

Sea $f(s)=\lambda W^d(s)/Q-s$ y $s_0$ un minimizador en la malla. Si $V_{s_0}=W^d(s_0)$, ensayar el mismo precio en $b(\lambda)$ da
$$
 b(\lambda)-l(\lambda)
 \le h+\lambda\left(\frac{E_{s_0}}t+
                 \frac{W^d(s_0)}Q(Q/t-1)\right).
$$
Como $Q\ge t$ y la cota superior de la muestra vale simultáneamente, se obtiene (7). La intersección determinista sólo reduce el ancho. Si $d\ge6Q$, el término de $\rho=3$ vale a lo sumo $6Q-d\le0$ para todos los precios de la malla, lo que prueba la condición sin consultar el exterior.

Bajo (8) se tiene uniformemente $Q/t-1=o(A^{-1/2})$ y $\max E_s/t=o(A^{-1/2})$, pues $L_s\le7$ y $U_s\le5$ en $\mathcal S$. Para $a=\lfloor\sqrt A\rfloor/3$, $z=-2a$ y $s\le z$, la pendiente $-a$ es admisible. La cota de los orígenes excluidos, dividida por $t$, es a lo sumo
$$
 (1+1/a)Q/t-16a/A
     \le 1+(3-16/3+o(1))/\sqrt A .
$$
El margen $7/3$ frente a la cota inferior $W(s)/t\ge1-o(A^{-1/2})$ es estricto. Por tanto la lista contiene el máximo y el tope exterior en (1) queda por debajo de su valor. Esto vale sólo en esa parte de la malla, lo que obliga a localizar el minimizador empírico.

Por [208, (5)] el costo de reemplazar $v(z)$ por $1+1/(2a)$ tras multiplicar por $\lambda$ es $O(A^{-1})$. Sustituir $a$ por $\sqrt A/3$ en $\lambda/(2a)+2a$ cuesta $O(1)$ uniforme. Con $w=\sqrt{\lambda/A}$ el término principal de la diferencia frente a la cota de $g$ es $\sqrt A(3w^2/2+2/3-2w)$, cuyo mínimo en $[1,2]$ es $\sqrt A/6$. Al pasar de $\lambda v(z)$ a $\lambda W^d(z)/Q$ la pérdida es a lo sumo
$$
 \lambda\big(v(z)(Q-t)+E_z\big)/Q=o(\sqrt A).
$$
En cambio [208, (4)] da $s_*=-\sqrt\lambda+O(\lambda^{-1})<z$ en todo el intervalo para $A$ grande. El punto $s\le s_*$ de §2 cumple $f(s)\le g(\lambda)+h<f(z)$. La función $f$ sobre la recta es convexa por ser máximo de finitas afines viables. Para todo $s'>z$ la secante desde $z$ a $s'$ tiene pendiente al menos $(f(z)-f(s))/(z-s)>0$. Así **todos** los minimizadores observados caen estrictamente a la izquierda de $z$. No queda selección pendiente ni se exige que la malla sea equiespaciada.

## 4. Parámetros discretos, confianza y secantes

Para $B=b_0+\log_2 A$, $q>0$ fijo, la elección discreta cumple
$$
 A^{2q+2}B\le t<4 A^{2q+2} B,\qquad
 16t/A\le d<32t/A,\qquad h=A/\sqrt t .
$$
La progresión más los puntos obligatorios tiene, tras eliminar duplicados,
$$
 |\mathcal S^+|\le 4+\left\lceil (4R+2)/h\right\rceil
    =O_q(1+\sqrt{t/A}).
$$
En efecto la progresión comienza en $-4R$, termina antes de 2 y luego se agregan a lo sumo cuatro puntos. Ya para $A=4$ se cumple $-4R<-2a<-a<2<3$. El cardinal se determina antes de $u$ y la muestra. Así $\log|\mathcal S^+|+\log(t+2)=O_q(\log A+\log B)$, absorbido en $O_q(B)$ aun para $b_0$ arbitrariamente grande. Por $e^{-u}\le2^{-u}$,
$$
 2|\mathcal S^+|e^{-u}
 \le2|\mathcal S^+|2^{-b_0-2-\lceil\log_2|\mathcal S^+|\rceil}
 \le2^{-b_0-1}.
$$
Esto reserva la mitad de la probabilidad anunciada para una aproximación adicional. Tal aproximación aún debe justificar su propio costo.

Resulta $A(u+l_t)/t=O_q(A^{-2q-1})$, $h\le A^{-q}$ y (7) es $O_q(h+A\sqrt{B/t}+AB/t)=O_q(A^{-q})$. Aumentar $Q$ reduce el cociente del extremo inferior porque $W^d\ge0$, y aumenta o conserva todos los topes exteriores. Aumentar $E_s$ preserva el extremo superior. Con redondeos hacia arriba de error a lo sumo uno en ambas cantidades, los cocientes adicionales son $O(1/t)=o(A^{-1/2})$ y el costo de ancho $O(A/t)$ es admisible. Se usa el mismo $Q$ redondeado en todos los precios para la convexidad de $f$. El costo medio en marcas es $td=O_q(A^{4q+3}B^2)$ por la suma de los $d$ relojes. Es una afirmación sobre la losa ideal. No estima el número de bits ni garantiza una cota determinista sobre el total de marcas.

Para $\ell=2A$, $y\asymp A^{3/4-q/2}$ es $o(A)$ y positivo, incluso cuando tiende a cero. Por [325, (9)] el supremo de $|g''|$ en la banda es $O(A^{-3/2})$ para $A$ grande. También se puede tomar [64, (2)] con $H>1/4+q/2$, pues entonces $A^{1/2-2H}=O(y^2 A^{-3/2})$. La diferencia de secantes cuesta $O(A^{-3/2}y)$ y el encierro de los tres valores añade a lo sumo cuatro veces el ancho máximo dividido por $y$. Ambos pagos dan $O_q(A^{-3/4-q/2})$, como en (9). Para una elección aleatoria de $y$ esta tasa requiere las dos comparabilidades de tamaño indicadas. La cobertura permite cualquier $y$ del rango de (4).

## 5. Centros aleatorios y exponente de campo

Se fijan los tamaños macroscópicos de [326] y se toma $A=\ell/2$. En el acierto de la muestra los puntos medios cumplen
$$
 |\Delta g|\le C_q\ell^{-q},\qquad
 |\Delta b|\le C_q\ell^{-3/4-q/2}.
$$
La diferencia en la ordenada al origen de la tangente es $\Delta g-\ell\Delta b$. El mismo par de errores debe entrar en los dos términos del centro. Con $T=K\ell$ físico y tiempos macroscópicos $s,t'$, las tres diferencias de centro, en el orden de [326, (2)–(4)], son
$$
 \begin{aligned}
 &K(t'-s)\Delta g+\widehat w(y-x)\Delta b,\\
 &(j-i)\Delta g+\big[(v-u)-\ell(j-i)\big]\Delta b,\\
 &(j-i)\Delta g+\big[T(t'-s)-\ell(j-i)\big]\Delta b .
 \end{aligned}
$$
En visitas se conservan las épocas nominales de esa carta. En los cortes físicos el avance incluye los dos redondeos y las perturbaciones permitidas de los índices. Los coeficientes de $\Delta g$ son $O_{\mathcal C}(K)$ y los de $\Delta b$ son $O_{\mathcal C}(\ell K^{2/3})$ en cada compacto, simultáneamente en todas las elecciones de [326]. Las perturbaciones temporales allí permitidas no cambian el centro nominal. Dividiendo por $\sqrt\ell K^{1/3}$ o su equivalente se obtiene el costo $O_{\mathcal C,q}(D+\sqrt D)$ con $D=K^{2/3}\ell^{-q-1/2}$. Para la observación puntual basta el término $D$ con $K=k$. Si $k=T^{a_*+o(1)}$, el exponente de $D$ es $(2/3)a_*-(q+1/2)(1-a_*)+o(1)$, estrictamente negativo para $a_*<(6q+3)/(6q+7)$. A $q=5/2$ queda $18/22=9/11$.

Al tomar $b_0\to\infty$ se añade la probabilidad de fallo al error en probabilidad de [326]. Si se da una dependencia entre muestra y relojes físicos con las marginales exigidas, se puede extender el acoplamiento de [326] por la ley condicional de la muestra dada la configuración de cada experimento. Las listas son finitas y los espacios de configuraciones son borelianos estándar. Se conserva el mismo paisaje, sin imponer independencia entre la muestra auxiliar y los campos. Esto cubre los límites en ley y las aproximaciones en probabilidad declaradas. No autoriza elegir retrospectivamente la losa, los parámetros de confianza o la dirección macroscópica del teorema de campo. Tampoco da por sí solo un control de momentos del error en el fallo. Estas limitaciones son compatibles con el alcance explícito de [330].
