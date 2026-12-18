# De las ventanas fijas a la composición simultánea

**Lectura integral independiente de S21–S30.** Santiago de Chile, 14 de diciembre de 2026. Revisión matemática por un agente de la auditoría. Las líneas remiten a los archivos y versiones del inventario final. Reconstruí primero las implicaciones con los enunciados anteriores, sin usar dictámenes como premisas. El §7 contrasta después los originales y las otras lecturas. El §8 es una variante candidata ajena al dictamen.

**Resultado.** Verifico [23](../prueba/23_puentes.md), [24](../prueba/24_tramos.md), [25](../prueba/25_excesos.md) y [26](../prueba/26_cuatro.md) desde las premisas del §1, en unidades propias y sin (CU). Se obtiene ajuste del campo interpolado y, en toda ley subsecuencial, invariancia por traslaciones comunes, independencia de restricciones temporales deterministas con interiores disjuntos y composición por máximos, en una realización común para todos los cortes. El argumento no identifica la ley subsecuencial ni establece una potencia exacta para $B_T$. El capítulo 25 y la compacidad de 26 son consecuencias paralelas de 24.

Hay tres precisiones para la lectura aislada de 26. La línea 29 vuelve al cálculo de 23, pues su límite superior a radio fijo no permite un radio móvil. En la línea 43 la cota lateral de la conexión suma las desigualdades de los **dos** signos. En las líneas 67 y 83 las unidades son positivas. Explico abajo por qué retirar cualquiera de estas precisiones invalidaría la justificación correspondiente. Ninguna requiere reforzar los insumos probabilísticos.

## 1. Entradas efectivas y orden de prueba

Se fija un compacto $K\Subset I$ y una ampliación compacta interior para todos los cambios de precio. Las constantes son uniformes en $r\in K$, incluido $r=r_T$ determinista. También son uniformes en traslaciones deterministas. Los supremos simultáneos sobre consultas se toman en el ambiente de una elección fija de esos parámetros. Un precio, una celda de toque o una recta de referencia elegidos observando los relojes quedarían fuera de esos cuantificadores.

- [01](../prueba/01_modelo.md), líneas 5–22, 29–31 y 121–134. Relojes ordinarios independientes de tasa uno, alcance de Poisson, cola factorial (Palabras), fórmula de caminos, cruce, composición y (BK) para certificados positivos disjuntos en un recinto finito. $v\ge1$ y está acotada en cada compacto. Se cobra en $(a,b]$. En cortes con dos caras se usan posiciones compatibles y cada marca se cobra una vez.
- [03](../prueba/03_equilibrio.md), líneas 18–28 y 67, y [06](../prueba/06_velocidad.md), líneas 198–204. Hay equilibrios ordinarios estacionarios $\mu_z$ con gradientes de media $z$ y corriente de media $v(z)$ por unidad de tiempo. El perfil inicial puede sortearse independientemente de la losa. $c=v'(r)$ y $r=-G'(c)$ son coordenadas inversas, con $c$ separado de cero y uno. Uso aquí N173 de 06.
- [16](../prueba/16_difusivo.md), líneas 3–9. El máximo de incrementos de $h_i+zi$ sobre $n$ filas a partir de una fila fija tiene norma $p$ a lo sumo $C_p\sqrt n$ en $\mu_z$, para cada $1\le p<\infty$. Para un intervalo bilateral basta trasladar y usar dos veces la triangular. Los dos tiempos donde se aplica son deterministas. No se requiere independencia entre sus perfiles.
- [18](../prueba/18_franja.md), líneas 3–18, y [19](../prueba/19_replicas.md), líneas 3–12 y 100–109, fijan los significados de $X_z$, $Z_z$, $w_h$ y el alcance del control de óptimos a destino fijo. En particular $w_h(r)=v'(r+h)-v'(r-h)$. Uso ese control en la versión ya reunida en [22](../prueba/22_escalas.md), líneas 47–52. No hay una segunda hipótesis de tránsito.
- En 22, líneas 5–45 y 55–72, uso (Radios), (Cambiar-precio), (Vecino), (Reloj), (Celda) y (Celda-preliminar). Se conserva un mismo $h_0\le1$ pequeño en las ampliaciones. El reloj $t_r(b)=b^2/w_{1/b}(r)$ se invierte a partir de $b=1/h_0$ y por debajo se mantiene $B_T=1/h_0$. Para $B=B_T(r)$ y $R=B^2$ se tiene $T w_{1/B}\le R$, con igualdad desde un tiempo uniforme, y
$$
 d(T/u)^\theta\le B/B_u\le C(T/u)^\Theta,\qquad
 1\le u\le T,\qquad 0<\theta<1/3<\Theta<1/2.
$$
En particular $R=o(T)$ y $B\ge dT^\theta$. Los dos controles de celda son para una duración completa determinista y una malla fija. (Celda) permite dejar libre uno de los extremos espaciales. Para usar subintervalos arbitrarios habrá que demostrar S24 y S25.

En cada trayectoria $\pi$ de duración $s$ y desplazamiento físico $\Delta i$, escribo $Z_z(\pi)=H(\pi)+z\Delta i-sv(z)$, con $H(\pi)$ el número de cobros. El signo $+z\Delta i$ corresponde a una altura de pendiente espacial $-z$. El máximo de los premios brutos vale $H=-\infty$ sin acceso. Para los momentos reemplazo $H$ por $H^+$ **antes** de corregir. El objeto aditivo es el premio de la trayectoria y el objeto que compone es el máximo sin piso.

El orden de prueba es S21, S22, S23 para las ventanas, S24 y S25 desde S22 y 22 para los intervalos libres, S26 y S27 desde S25 para las colas exponenciales. S28 usa S21–S23 y S25, S29 usa S28 y (Palabras), S30 usa S25 y S29 con la geometría y la independencia ordinaria de 01. En particular no se usan ni (IB), ni presión, ni una estimación de regularidad posterior.

## 2. S21–S23. Ventanas deterministas de filas

### Cambio de precio y ubicación de todos los orígenes. 23, líneas 3–49

Fijo $D\ge1$, $a_0(D)\le a\le B^\delta$, $0<\delta<1/2$, y $T$ grande. Pongo $z_\pm=r\pm a/B$, $c_\pm=v'(z_\pm)$, $B_\pm=B_T(z_\pm)$ y $A=w_{a/B}(r)/w_{1/B}(r)$. Por 22,
$$
 d a^\alpha\le A\le C a^\beta,\qquad
 |c_\pm-c|T\asymp AR,\qquad AR/T=w_{a/B}(r)=o(1)
$$
uniformemente, pues $a/B\le B^{\delta-1}$. En $b=C_0\sqrt{Aa^{-\alpha}}B$, la primera cota garantiza $b\ge B$ para $C_0$ grande. Por (Vecino),
$$
 w_{1/b}(z_\pm)\le w_{1/B}(z_\pm)
 \le C a^{-\alpha}A w_{1/B}(r),
 \qquad t_{z_\pm}(b)\ge (C_0^2/C)T.
$$
Se deduce $B_\pm^2\le C Aa^{-\alpha}R$. La razón $AR/B_\pm^2\ge d a^\alpha$ permite usar 22 en las dos salidas extremas con tolerancia $\varepsilon AR$, a costo $C_{D,q}a^{-q}$ para cada $q$, subiendo el orden por encima de $q/\alpha$.

Para una entrada común de equilibrio, sean $E_y$ los conjuntos de orígenes óptimos. Son finitos y no vacíos por el cono. Si $y_1<y_2$, $i_k\in E_{y_k}$ e $i_1>i_2$, el intercambio de colas conserva la suma de los valores con entrada y da $i_2\in E_{y_1}$ e $i_1\in E_{y_2}$. En particular los mínimos y los máximos son funciones no decrecientes de $y$. Esto encierra incluso los empates intermedios entre el mínimo de la primera salida y el máximo de la última. Para $|y-cT|\le DR$ los centros $y-c_-T$ se hallan entre dos múltiplos positivos de $AR$ tomando $a_0$ grande. Los de signo $+$ están del lado opuesto. Basta tomar $\varepsilon$ pequeño. El número de destinos no aparece como factor de error.

Para $z=z_\pm$ escribo $m_z=\lfloor v'(z)T\rfloor$ y $F_i(s)=h_i^z(s)+zi$. En cada conexión ganadora $i\to y$,
$$
 Z_z=X_z(T)+F_y(T)-F_{m_z}(T)-F_i(0)+F_0(0).
$$
El primer término tiene norma $p$ a lo sumo $C_p B_\pm$. En el encierro de los orígenes, los otros dos incrementos están dominados por máximos de radios deterministas $C_D AR+2$, de normas $C_{D,p}\sqrt A B$. Así nunca se evalúa una ley estacionaria condicionada a ganar. Al volver a $r$,
$$
 Z_r=Z_z-(z-r)(y-i-cT)+T\big(v(z)-v(r)-(z-r)c\big).
$$
La última contribución es favorable por convexidad. El término anterior cuesta a lo sumo $C_DaAB$. Con $P=3+\beta$ hay margen tanto sobre $a^{1+\beta}$ como sobre $a^{\beta/2}$, y Markov a orden alto da el piso $-C_Da^P B$ simultáneo a costo $C_{D,q}a^{-q}$.

### Dos familias y un cruce. 23, líneas 51–72

Para cada $y$ uso $x'(y)$ del equilibrio a $z_-$. En los relojes reflejados en fila y tiempo aplico el comparador $z_+$ hacia $-x$, trasladando las ventanas por un entero a distancia a lo sumo uno de $-cT$. El origen $i$ queda a la izquierda de $-cT$ a distancia comparable con $AR$. Hay cobros porque $-x-i>0$. La lista comienza en $i$ o $i+1$ y acaba en $-x$. Al invertir y negar empieza en $x$ y acaba en $y'(x)=-i$ o $-i-1$. Se mantienen todos los avances necesarios y se completan las permanencias. El precio pierde a lo sumo $|r|$. Las fechas inicial y final son deterministas y casi seguramente carecen de marcas. Se pueden sortear ambos perfiles independientemente entre sí y de los relojes. Las listas de ambos cálculos emplean el mismo ambiente, así que sumo las probabilidades de fallo. Si hay éxito en el espacio ampliado existen esas dos familias en los relojes solos. Esta implicación basta para proyectar la cota.

Entonces $x<x'(y)$ e $y<y'(x)$ para todas las parejas de la ventana. Las trayectorias $x\to y'(x)$ y $x'(y)\to y$ se cruzan. Escribiendo $\mathcal H=H+r\Delta i-Tv(r)$, se tiene
$$
 \mathcal H(x,y)+\mathcal H(x'(y),y'(x))
 \ge -2C_Da^P B .
$$
El segundo máximo se acota por arriba en la unión determinista de $O_D(1+A)$ celdas de llegada con origen libre, **antes** de leer $x',y'$. Por (Celda) el costo es $C_D(1+A)e^{-d_D a^{P/2}}$, menor que cualquier potencia inversa requerida. Esto da una cola para el déficit simultáneo hasta $a=B^\delta$.

El cono de Poisson y la unión sobre $O_D((1+R)^2)$ parejas dan falta de algún acceso con probabilidad $\le C_D e^{-d_DT}$, pues sus direcciones son interiores. Para el exceso se usa (Celda) en todas las parejas accesibles, incluso si alguna otra falla. El valor centrado de **cada pareja fallida** con piso está acotado en módulo por $C_D(1+T)$. La parte negativa con piso tiene esa cota para todas. Al integrar el déficit dividido por $B$ se paga, además de una constante,
$$
 C_{D,p,q}\int_{a_0}^{B^\delta} a^{pP-1-q}\,da
 +C_{D,p,q}((1+T)/B)^p B^{-\delta q}.
$$
Basta $q>pP$ y $\delta q>p(1/\theta-1)$. A tiempo acotado bastan (Palabras) y el piso. Esto verifica (Puentes). Aplicando Markov al déficit en las parejas con acceso y (Celda) al mismo nivel $l$ se confinan todos sus óptimos a distancia $C_D lR$ con fallo $\le C_{D,p}l^{-p}$.

### Incrementos y reflexión. 23, líneas 74–100

A $x$ fijo y $y_1<y_2$, el ganador de $z_+$ hacia $y_2$ empieza a la izquierda de $x$. Se lo cruza con el camino de $x$ hacia $y_1$. Por optimalidad,
$$
 h^{z_+}_{y_2}(T)-h^{z_+}_{y_1}(T)
 \le H(x,y_2)-H(x,y_1)
 \le h^{z_-}_{y_2}(T)-h^{z_-}_{y_1}(T),
$$
usando para la segunda comparación el ganador de $z_-$ hacia $y_1$. A distancia $\ell R$, $a=\ell^{-1/4}$, el precio residual cuesta $a\ell=\ell^{3/4}$ después de dividir por $B$. Cubro la salida por $O_D(1/\ell)$ intervalos solapados de longitud $2\ell R+2$. Para $\ell R\ge1$ la oscilación centrada en cada uno tiene norma $p$ en unidades de $B$ a lo sumo $C_{D,p}\sqrt\ell$.

Para variar la entrada, con $y>x+1$, el máximo de los dos premios hacia $y-1,y$ es la máxima longitud de una lista cronológica no vacía que empieza en $x,x+1$, acaba en $y-1,y$ y usa pasos cero o uno. Toda trayectoria viable da una lista y toda lista se completa en trayectoria sin perder cobros. Invertir y negar intercambia los dos pares de condiciones y prueba (Lista-reflejada), incluido el caso sin listas. La igualdad de premios de una sola pareja sería falsa. Por ejemplo, con sólo dos marcas en las filas $1,2$ en ese orden y ninguna en $0$, $H(0,2)=2$ mientras $H'(-2,0)=-\infty$. En los máximos dobles el centrado de las parejas de referencia coincide. Deshacer cada sustitución cuesta el módulo de salida a una fila y $|r|/B$. Se amplía la ventana y se repite el control en el ambiente reflejado.

Queda la siguiente versión finita del argumento de S23 para umbral $c_0\ell^{1/4}$, $c_0>0$ fijo, y radio $C_0\ell R$, con $\ell$ pequeño. Cuando $a_0\le\ell^{-1/4}\le B^\delta$, $\ell R$ es suficientemente grande y $1/B$ suficientemente pequeño respecto del umbral, el fallo cuesta
$$
 C_{D,p,c_0,C_0}(\ell^{p/4}+\ell^{p/4-1})+C_De^{-d_DT}.
 \tag{E}
$$
Se usan los comparadores y la cubierta a orden alto, incluyendo una fila vecina. Las traslaciones enteras aproximadas sólo agregan filas en número acotado. Esto da el límite superior de 23 a radio fijo y, con (Reloj), las mismas cotas a duraciones deterministas entre múltiplos positivos de $T$. El ajuste a dos tiempos fijos se sigue de (E) y (Puentes). Volveré a (E) con radio móvil en el §5.

## 3. S24–S25. Una envolvente en todas las duraciones

### Piezas comunes. 24, líneas 3–40

Se fija una recta física $i_0+cs$. En cada pieza diádica de duración $u=2^{-a}T$ hasta el nivel de duración en $[1,2)$, los índices $b,b'$ se calculan en la misma malla transversal de ancho $R_u$. Para $0<k_0\le\kappa$, por (Celda-preliminar),
$$
 \mathbb P\left\{\sup_{\pi\text{ desde }b}
             (Z/B_u+k_0|b-b'|)>l\right\}
 \le C\sum_{j\in\mathbb Z}e^{-d\sqrt{l+|j|}},\qquad l\ge0 .
$$
La suma es integrable con cualquier peso polinómico y lo mismo vale fijando $b'$. Para el signo opuesto con una fila prescrita se intenta $\Delta i=\lfloor cu\rfloor$. Las parejas quedan en ventanas de radio fijo en unidades $R_u$, con $|b-b'|$ acotado, así que (Puentes) paga simultáneamente los déficits cuando hay acceso. En las que carecen de él se usa la vertical. Con los cobros favorables, su costo es $\le C(1+u)$ y el fallo de alguna de las parejas ensayadas cuesta $\le Ce^{-du}$ tras ajustar la constante para $u$ acotado. La prueba hacia una fila final dada usa la misma separación y elige la entrada.

En el nivel terminal prolongo un subtramo por permanencia en ambos extremos hasta la pieza completa. El premio bruto aumenta o se conserva, el desplazamiento físico no cambia y el centrado extra cuesta a lo sumo $2v(r)$. Los índices de ambos extremos varían en un número acotado porque $R_u\ge1$. Basta aumentar la envolvente usando índices vecinos. Para el déficit de una elección basta la vertical dentro del propio fragmento. Si el tramo es sólo la marca entre cara anterior y cara posterior, la prolongación conserva su cobro y eventualmente su avance. Si se excluye la marca en un extremo, quedarse en la fila de ese lado al prolongar también es viable.

Tomo un único supremo $W\ge1$ de estos costos positivos en las dos orientaciones divididos por $2^{a\theta/16}(1+|b|)^\xi$ o el peso final. Para $0<\xi<\theta/8$ y $p>\max(16/\theta,1/\xi)$ su momento de orden $p$ queda acotado por un múltiplo de
$$
 \sum_{a\ge0}2^{a(1-p\theta/16)}\sum_{b\in\mathbb Z}(1+|b|)^{-p\xi}.
$$
Los órdenes menores siguen por monotonía. No se pide independencia entre piezas solapadas. Ya se puede tomar $W$ medible usando sólo máximos de piezas completas y las ampliaciones deterministas para los últimos fragmentos.

### Descuento en la oscilación y conexión. 24, líneas 43–67

Un intervalo se cubre por los diádicos maximales contenidos, a lo sumo dos por nivel, más dos fragmentos finales. Para el mayorante corto además en los dos extremos de la oscilación transversal en orden cronológico. Se conservan a lo sumo tres familias de ese tipo. Las dos caras de un salto pueden ser ambos extremos. Entre ellas incluyo la pieza de duración cero con esa marca, usando las unidades de su pieza terminal. Las fechas diádicas son deterministas y casi seguramente no tienen marcas en ninguna fila.

Sea $D_*$ la suma de los módulos de desplazamientos transversales de las piezas divididos por $R$. En este corte $D_*\ge D$. En cada punta la posición en unidades $R$ es $\le |x|+D_*$ en módulo, y
$$
 1+|b|\le C (B/B_u)^2(1+|x|+D_*).
$$
Multiplico (Pieza) por $B_u/B$. Reemplazar $|b-b'|$ por la distancia en unidades $R_u$ cuesta a lo sumo uno antes de multiplicar. La parte positiva pesa a lo sumo
$C W (u/T)^{\theta(1-2\xi-1/16)}(1+|x|+D_*)^\xi$.
La penalización real tiene coeficiente $k_0 B/B_u$ en unidades de $R$. Como $u\le2(1+s)$ para un intervalo de duración $s$, es al menos $d\delta^{-\theta}$ con $\delta=(1+s)/T$, incluso en un fragmento mínimo. Por $\theta<1/3$ y $\xi<\theta/8$, $1-2\xi-1/16>41/48>5/6$. La suma geométrica da
$$
 Z/B+d\delta^{-\theta}D_*
 \le C W\delta^{5\theta/6}(1+|x|+D_*)^\xi .
$$
La contribución de $D_*^\xi$ menos la mitad del descuento está acotada, maximizando en $D_*\ge0$, por
$C W^{1/(1-\xi)}\delta^{(5/6+\xi)\theta/(1-\xi)}$.
Se obtiene (Todos-tramos) con la potencia $3\theta/4$, pues $\delta\le2$.

Para la conexión pego elecciones sucesivas, desde el extremo prescrito, en la partición anterior al corte en extremantes. Desde la salida procedo en orden inverso. La misma suma con $-Z$ deja $-Z/B\le F$ con $F=CW^{1/(1-\xi)}\delta^{3\theta/4}(1+|x|)^\xi$ o su versión final. Ahora $D_*$ podría omitir una excursión interior. Aplico el mayorante universal al mismo camino. De $Z/B+k\delta^{-\theta}D\le F$ se sigue $k\delta^{-\theta}D\le2F$, luego $-Z/B+k\delta^{-\theta}D\le3F$. Una única $V$ domina las dos cotas. Todo ocurre en el mismo evento para cualquier intervalo, fila y cara, sin imponer el otro extremo ni postular un selector medible simultáneo.

## 4. S26–S27. Exceso, certificación y subdivisión

### Por qué se puede partir en tiempos aleatorios. 25, líneas 3–24

Con $0<b<1$ pequeño y $z=r,r\pm b/B$, por 22 se tiene $B_T(z)\asymp B$ y $|v'(z)-c|T\le CR$. Centrar la recta del precio $z$ en el centro de la celda inicial original a tiempo cero acota la coordenada de inicio incluso si el fragmento empieza en otro instante. La oscilación en la nueva escala es $\ge d|a-a'|-C$. Como $\delta\le2$, (Todos-tramos) a precio $z$ da para la matriz de probabilidades de existencia de un tramo de $a$ a $a'$ con $Z_z\ge l B$
$$
 P_{aa'}(l)\le C_p(1+l+|a-a'|)^{-p}.
$$
La versión final se obtiene centrando en la otra celda. La malla de los índices sigue siendo la de $r$. A $l_0$ fijo grande ambas sumas por fila y columna son $\le1/2$ para los tres precios.

Fijada la celda de uno de los extremos, exploro desde allí el precio acumulado a lo largo del camino. Ambos tiempos pueden ser aleatorios. Entre marcas decrece a velocidad $v(z)>0$ y un salto positivo cuesta a lo sumo $1+|z|$. Puede haber avances de precio negativo. Cada primer cruce de $l_0B$ se completa en una marca y el exceso sobre el umbral está acotado por $C_0 B$ con $C_0>1+\sup |z|$. Si hubiera menos de $m$ cruces, al sumar los fragmentos completos y un resto de precio menor que $l_0 B$ se quedaría por debajo de $m(l_0+C_0)B$. La marca que cruza se asigna al fragmento recién extraído. Hacia adelante ambos fragmentos contiguos comparten la fila posterior al salto, hacia atrás la anterior.

Para una lista de $m+1$ celdas exijo en cada enlace únicamente la existencia de un fragmento que supere o alcance el umbral. La propiedad de **primer** cruce no sería creciente. Conservar todos los cobros de cada fragmento conserva sus saltos. Si se borra la marca del lado excluido de un corte, el mismo tiempo pasa a ser ordinario y la fila en el fragmento sigue siendo admisible, incluso en un borde de celda. Agregar marcas permite quedarse en la misma fila y cobrar. Los certificados son disjuntos en ambos recorridos. En una lista fija la monotonía de la fila física y la duración acotada permiten un recinto determinista finito. Las sublistas, caras y saltos dejan condiciones afines en los tiempos libres. Por (BK), también con sucesos repetidos, y sumando sobre las celdas libres, resulta
$$
 (P(l_0)^m\mathbf1)_a\le2^{-m}
 \quad\text{o bien}\quad
 ((P(l_0)^{\mathsf T})^m\mathbf1)_{a'}\le2^{-m}.
$$
Esto da cola exponencial para el exceso en cada uno de los tres precios. En particular no se condiciona sobre los tiempos explorados para multiplicar probabilidades.

### El término lateral y el cambio de unidades. 25, líneas 26–63

Desde un inicio en $a$ elijo el primer tramo hasta un punto con distancia transversal al inicio $\ge DR/2$. Tomo $z-r$ del signo del desplazamiento relativo de ese tramo. Si se prescribe la llegada uso el último tramo y el signo de su desplazamiento dirigido hacia la llegada. Al dividir por $B$, el descuento es $\ge bD/2$ y el resto cuesta a lo sumo $bTw_{1/B}/B^2\le b$. Con $k<b/4$ y $q\le D<q+1$, el suceso de (Exceso-total) exige uno de dos excesos $\ge d'(l+q)-C'$. En la celda del corte hay $O(1+q)$ opciones. Sumando las colas unilaterales desde el extremo prescrito de cada tramo se obtiene $C\sum_{q\ge0}(1+q)e^{-d(l+q)}$, ajustando el prefactor para umbrales pequeños.

Para (Subdividir) fijo $T=mt$ con $m\ge1$ entero, $t\ge1$, y la celda de toque de ancho $R_T$. Denoto por $I$ su intervalo transversal en unidades $R_t$ y por $K_0$ el coeficiente de (Exceso-total). En una losa de duración $t$ uso $k=K_0/3$ y el resto para $D_t\ge |b'-a|-1$ y, en la losa del toque, $D_t\ge\operatorname{dist}(a,I)-1$. Integrar la cola a $0<\lambda<d$ da
$$
 \mathbb E\exp\left(\lambda\sup_{\pi:a\to b'}(Z_r/B_t+kD_t)\right)
 \le C\exp\{-d'|b'-a|-d'\mathbf1_{\rm toque}\operatorname{dist}(a,I)\}.
$$
El indicador aquí es determinista, uno sólo en la losa designada, donde el supremo se restringe a caminos que toquen la celda. Un supremo vacío aporta cero después de exponenciar. Para una secuencia fija de índices se mayoran por separado los tramos, aun si maximizar por separado olvidase la igualdad exacta de las filas de unión. Los supremos dependen de losas temporales deterministas independientes. La oscilación completa en unidades $R_t$ está acotada por la suma de las parciales. Sumando desde el índice de entrada de la losa del toque en ambas direcciones, y luego en el índice y la losa, el costo antes de Markov es
$C^m m(1+R_T/R_t)\le C'^m m(1+m^{2\Theta})$.
Lo absorbe $e^{-\lambda(C_0m+u)}$ tomando $C_0$ grande.

En (Multiescala) pongo $n=T/t_r(b)\ge1$, $n/2\le m=\lfloor n\rfloor\le n$, $Q=B_{T/m}/b\in[1,C_1]$. Dividir el evento entero por $Q$ deja $Z_r/B_{T/m}+k Q D R_T/R_{T/m}$ y umbral al menos $C_0n/C_1+u/C_1$. Se elige el nuevo $k$ a lo sumo el anterior dividido por $C_1$ y el nuevo $C_0$ al menos el anterior multiplicado por $C_1$. Sirve también si $Z_r<0$. La duración es completa y se mantiene el toque de una celda determinista. Si se suprime esta última condición, los cobros de las verticales en infinitas filas son Poisson independientes y su supremo a tiempo fijo positivo es infinito casi seguramente.

## 5. S28–S29. Las cuatro coordenadas a la vez

### Acceso, listas y radios móviles. 26, líneas 3–39

Fijo una caja de coordenadas acotadas con $t-s\ge b>0$ en el dominio de las consultas y una ampliación interior. Los tiempos físicos son $Ts,Tt$ y las filas
$i=\lfloor cTs+Rx\rfloor$, $j'=\lfloor cTt+Ry\rfloor$. En particular $j'-i=c(t-s)T+O(R+1)$. Para el acceso elijo una única malla temporal determinista de paso $h>0$ tan pequeño que, al acortar por dentro el intervalo hasta cuatro pasos, la dirección de cada pareja respecto de esa duración sigue en un compacto de $(0,1)$ para $T$ grande. Basta que $4h/b$ sea menor que una fracción de $1-\sup_K c$. En cada pareja de fechas de esa malla sólo se ensayan parejas de filas con dirección en dicho compacto. Hay $O(T^2)$ parejas de filas posibles y un número fijo de pares de fechas. Por la cola inferior de Poisson el fallo cuesta $Ce^{-dT}$. La permanencia en los dos márgenes preserva la viabilidad en ambas caras. Este argumento no estima el precio de la prolongación.

Para la medibilidad basta la lista finita de marcas en la caja física de filas y fechas posibles, porque las filas intermedias están entre sus extremos. Se separan elecciones de pisos, saltos y lados. A número de marcas dado las restricciones son afines débiles o estrictas. En un compacto arbitrario de consultas, cada restricción estricta admite la unión de sus versiones cerradas con margen $1/n$. La proyección desde el compacto de testigos de cada conjunto cerrado es cerrada. Se incluyen de la misma manera las ramas que dan límites laterales, o se acota el módulo con ambas caras y una fila vecina. Así no hace falta que una lista densa prefijada capture todos los valores de un campo discontinuo.

Ahora fijo $1/T\le\lambda\le\lambda_0$ y tomo la malla de paso $\lambda$ de 26. Para cada duración de malla $w\in[bT/2,CT]$, $B_w\asymp B$ y $R_w\asymp R$. Con $\ell=\lambda^{\theta/2}$ y $a=\ell^{-1/4}$,
$$
 a/B_w^{1/3}\le C T^{-5\theta/24},\qquad
 \ell R_w\ge d T^{3\theta/2},\qquad
 B_w^{-1}\ell^{-1/4}\le C T^{-7\theta/8}.
$$
Puedo usar (E) con $\delta=1/3$, conservando múltiplos fijos en radios y umbrales. Un simple límite superior para $\ell$ fijo sería insuficiente. Por ejemplo la función $\mathbf1_{\{\ell=T^{-\theta/2}\}}$ tiene límite cero para todo $\ell>0$ fijo y vale uno en el menor radio requerido.

En la caja ampliada, exijo (Todos-tramos) y (Conexión) con $V\le\lambda^{-\theta/8}$ sobre una única losa que contiene todos los tiempos. Por (Reloj) pasar de ese múltiplo fijo de $T$ a las unidades del campo modifica sólo constantes. En los $O(\lambda^{-2})$ pares de fechas de malla exijo acceso, módulo espacial $\le\lambda^{\theta/8}$ por punta a radio $\ell$ y módulo absoluto del valor $\le\lambda^{-\theta/8}$ en la ventana ampliada. Por (E), (Puentes) y Markov la suma de los fallos queda acotada por
$$
 C_p\big(\lambda^{p\theta/8}
 +\lambda^{-2}(\lambda^{p\theta/8}+\lambda^{p\theta/8-\theta/2}
                  +e^{-dT})\big).
$$
Se puede lograr $C_q\lambda^q$ para cualquier $q$ aumentando $p$ antes de sumar. Se exige un evento para cada radio determinista. Las fechas de malla pueden compartir relojes, pues sólo se usa unión.

### Comparar dos consultas en la misma malla. 26, líneas 41–52

Para dos consultas a distancia $\le\lambda$ subo el inicio mayor y bajo el final menor a la malla con un paso adicional hacia adentro. El intervalo común dura al menos $b/2$ y los cuatro huecos a lo sumo $3\lambda$ en tiempo normalizado. En cada hueco escribo $P=Z_r/B$ y $D$ en unidades $R$. El peso de 24 se toma en la punta exterior, acotada. Como $T\lambda\ge1$, $\delta\le C\lambda$. En el evento anterior,
$$
 \begin{array}{ll}
 P+k'\lambda^{-\theta}D\le C\lambda^{5\theta/8}
   &\text{para todo tramo con la punta exterior prescrita},\\
 -P+k'\lambda^{-\theta}D\le C\lambda^{5\theta/8}
   &\text{para la elección con la punta exterior prescrita}.
 \end{array}
$$
En la elección se suman ambas filas. Así $D_{\rm con}\le C\lambda^{13\theta/8}$ y $P_{\rm con}\ge-C\lambda^{5\theta/8}$. La segunda fila sola permitiría $P$ muy positivo y $D$ grande. Este es el paso implícito de la línea 43. Construyo desde la entrada y hacia la salida. Las dos nuevas puntas están en la ventana de malla y se unen exactamente con el precio allí disponible. El óptimo completo alcanza al menos $-C\lambda^{-\theta/8}$ y por 24 es $\le C\lambda^{-\theta/8}$.

Para acotar cada hueco del óptimo retiro **sólo ese hueco**. El complemento tiene aún la otra punta exterior acotada, por lo que su mayorante es $C\lambda^{-\theta/8}$. Al restar resulta $P_{\rm opt}\ge-C'\lambda^{-\theta/8}$ en el hueco. La primera fila da $D_{\rm opt}\le C''\lambda^{7\theta/8}$ y $P_{\rm opt}\le C\lambda^{5\theta/8}$. Se han controlado ubicaciones aleatorias con una desigualdad simultánea, sin sustituir un destino fijo por el que ganó.

Comparo el óptimo de la primera consulta con las dos conexiones de la segunda. A cada lado las posiciones de malla se separan a lo sumo
$$
 \lambda+2/R+C\lambda^{7\theta/8}<\ell,
$$
ya que $1/R\le C\lambda^{2\theta}$. Las posiciones físicas de fila se representan exactamente en las coordenadas reales del campo. Cambio una punta y después la otra dentro de la ventana ampliada. El premio del tramo interior del óptimo es a lo sumo el máximo de malla en sus puntas. Las conexiones de la segunda admiten el máximo interior en las suyas. Por tanto la diferencia dirigida es $\le 2\lambda^{\theta/8}+C\lambda^{5\theta/8}$. El intercambio da el otro sentido. Las fechas interiores son deterministas para la malla dada y casi seguramente sin anillos. Las consultas exteriores pueden estar en caras opuestas de la misma marca. No se acota el efecto de cambiar de cara a fila fija por el cobro unitario de un camino, que no controlaría el cambio del óptimo. Los argumentos con las dos consultas iguales dan también el control del supremo. Queda (Cuatro).

### De la cola a los momentos, la interpolación y el ajuste. 26, líneas 54–67

Sea $S_T=\sup|U_T^+|$ en la ampliación. Se puede extender cada camino por permanencia a ambas fechas extremas de la caja. Por (Palabras) desde esas fechas y unión sobre $O(T)$ filas finales se tiene $\|S_T\|_{2p}\le C_p(1+T)$, sumando la cola factorial a partir de un múltiplo grande de $T$ y añadiendo el centrado acotado en módulo por $C(1+T)$. Sea $\gamma_0=\theta/8$. Para $C\lambda_0^{-\gamma_0}\le l\le C T^{\gamma_0}$, (Cuatro) a $\lambda=(C/l)^{1/\gamma_0}$ da probabilidad $\le C_q l^{-q/\gamma_0}$ de exceder $l$. Por encima queda
$$
 \mathbb E[S_T^p\mathbf1_{\{S_T>CT^{\gamma_0}\}}]
 \le C_{p,q}(1+T)^p T^{-q/2}.
$$
Tomando $q>2p$ se obtienen todas las normas uniformes. El crudo sin piso puede ser $-\infty$ con probabilidad positiva a cada $T$.

Para un paso determinista $\lambda_T\downarrow0$ pongo $h=\max(\lambda_T,T^{-1})$. La interpolación multilineal en las cuatro variables es una combinación convexa de vértices a distancia de supremo $\le h$, todos en la ampliación para $T$ grande. El error frente a $U_T^+$ vale a lo sumo $Ch^{\gamma_0}$ en el éxito y tiene norma $p$ en el fallo a lo sumo $C_{p,q}h^{q/(2p)}$ por Hölder y los momentos anteriores. Al paso diádico indicado resulta $C_p T^{-\theta/80}$. La proximidad al crudo sin piso es uniforme **en probabilidad** en cada compacto. El ajuste en los espacios de funciones continuas sobre compactos sigue por cota en un punto y módulo, tomando primero el límite superior en $T$ para cada radio fijo. Una exhaustión numerable da ajuste en $C_{\rm loc}(\{s<t\})$. Para el módulo de las interpolaciones basta agregar dos errores de aproximación al del crudo finito.

## 6. S30. Ley conjunta, infinito y composición

### Traslaciones e independencia. 26, líneas 67–72

Admito unidades de distancia $a_T R$ y altura $b_T B$ con $a_T,b_T$ deterministas en $[d,C]\subset(0,\infty)$. Las cajas y las estimaciones cambian sólo por constantes. El campo usa las mismas unidades del horizonte $T$ en cada consulta, incluso al partir en dos duraciones distintas. La positividad de la unidad de altura es esencial para el máximo. Si se leyera la mención de «factores e inversas acotados» como admisión de $b_T=-1$, la división invertiría el orden y produciría un mínimo. En ese sentido amplio la extensión de la línea 83 sería falsa. Con unidades positivas basta la comparación dada.

Sea $A$ el límite en ley a lo largo de una subsucesión cualquiera. Para la traslación común $(h,\tau)$ se desplazan los relojes por $T\tau$ y las filas por $\lfloor a_TRh+cT\tau\rfloor$. El defecto de piso es de a lo sumo una fila en cada punta, absorbido por (Cuatro) a radio $C/R\vee T^{-1}$. La traslación preserva la ley conjunta de los relojes. Pasando en listas finitas por la aproximación y luego por continuidad se obtiene invariancia de la ley del campo.

En intervalos temporales deterministas de interiores disjuntos, tomo listas finitas de evaluaciones de $U_T^+$ en cada uno. Dependen de restricciones independientes de Poisson por la convención $(Ts,Tt]$. La factorización de esperanzas de productos de funciones continuas acotadas pasa al límite por aproximación de los vectores y convergencia conjunta. La interpolación puede consultar fechas de la losa contigua, por lo que la factorización previa se hizo en los valores de las consultas crudas con piso. Cada restricción continua se recupera con una familia numerable densa de evaluaciones dentro del intervalo, incluyendo aproximaciones a sus bordes. Esto prueba independencia conjunta de las restricciones. No se afirma independencia después de elegir intervalos en función del campo.

### Una estimación de localización que también da la igualdad. 26, líneas 74–88

Tomo un compacto $L$ de $e=(x,s,y,t,u)$ con $s<u<t$. Pongo
$$
 F[e,z]=F(x,s;z,u)+F(z,u;y,t),\qquad F[e]=F(x,s;y,t).
$$
En los crudos sin piso se tiene $U_T[e]=\max_{z\in\mathbb R}U_T[e,z]$. La fila intermedia $\lfloor cTu+a_T Rz\rfloor$ es la misma en las dos sumas y recorre todos los enteros. El centrado y el precio suman exactamente. Si hay una marca de corte se asigna al primer tramo. Con la cara contraria se debe usar esa otra cara en ambos términos. La fórmula de 01 vale simultáneamente. El piso la rompería, porque una pareja imposible de premio cero podría entrar en la maximización.

En la losa común que contiene $L$, uso (Todos-tramos) con peso en la entrada del primer tramo y en la salida del segundo. Los pesos son acotados. Las oscilaciones dominan, salvo factores fijos por el cambio de unidades, $|x-z|-C/R$ e $|z-y|-C/R$. El coeficiente de descuento es al menos una constante positiva pues $\delta\le2$. Por tanto
$$
 U_T[e,z]\le V_T-d|z|\qquad(e\in L,\ z\in\mathbb R),\qquad
 \sup_T\|V_T\|_p<\infty
 \tag{I}
$$
para cada orden finito. Si falta alguno de los accesos se mantiene (I) con $-\infty$. El peso de 24 en la **salida** evita un costo adicional en el segundo tramo. Pesar siempre el origen dejaría allí un término $CV(1+|z|)^\xi$, que también se podría absorber con la mitad del descuento y $C'(1+V)^{1/(1-\xi)}$.

Para $M$ fijo, $S_M(F)=\sup_{e\in L,\,|z|\le M}(F[e,z]+d|z|)$ es continuo en $C_{\rm loc}$, con costo de dos errores uniformes sobre la proyección compacta ampliada. En el abierto $S_M>l$, Portmanteau, (I) a nivel $l/2$ y la aproximación en ese compacto dan
$$
 \mathbb P(S_M(A)>l)
 \le\liminf_T\mathbb P(S_M(\widetilde U_T)>l)
 \le C_p l^{-p},\qquad l\ge1 .
$$
Aquí y en lo siguiente $T$ recorre la subsucesión. La aproximación puede depender de $M$ porque se toma el límite para cada $M$ antes de aumentarlo. La constante de la última cota procede de (I) y es independiente de $M$. Agotando por enteros se obtiene decaimiento al infinito localmente uniforme y existencia de máximos simultánea en $L$.

Para el defecto restringido
$$
 D_M(F)=\sup_{e\in L}\left|F[e]-\max_{|z|\le M} F[e,z]\right|
$$
el costo es de tres errores uniformes en ese mismo tipo de compacto. El candidato $z=0$ es accesible para todo $e\in L$ salvo fallo $Ce^{-d'T}$ y tiene piso $-W_T$ con $\sup_T\|W_T\|_p<\infty$ por S29 aplicado a los dos compactos de puntas. Si $V_T+W_T<dM$, (I) excluye toda fila exterior como maximizadora. Para cada $\eta>0$,
$$
 \mathbb P(D_M(A)>\eta)
 \le \liminf_T\mathbb P(D_M(\widetilde U_T)>\eta)
 \le C_p M^{-p},\qquad M\ge1 .
$$
En efecto, fuera del error de acceso y del evento $V_T+W_T\ge dM$ hay igualdad restringida exacta en los crudos, y la probabilidad de un error de aproximación $>\eta/3$ a $M$ fijo tiende a cero. Hacer $\eta\downarrow0$ da la misma cota para defecto no nulo.

Esto verifica el argumento de la línea 88. La desigualdad $A[e]\ge A[e,z]$ allí usada se obtiene primero en una familia densa por la desigualdad cruda, el acceso y la aproximación, luego en todo el dominio por continuidad. También se la puede omitir. En efecto, sumando la cota para $\mathbb P(D_{2^k}(A)>0)$ se obtiene casi seguramente igualdad restringida en $L$ para todo $k$ bastante grande. Los máximos crecientes agotan el eje y ya se alcanzan en una caja finita. Esta prueba da directamente la igualdad para todos los $e\in L$, incluidos cortes escogidos después de observar el límite. Una exhaustión numerable en las cinco variables concluye. Nada se ha supuesto sobre unicidad de geodésicas ni sobre la ley de una losa límite.

## 7. Contraste posterior y alcance del dictamen

Comparé después las reconstrucciones con [V184](../../objetivo_2/forma/puentes.md), líneas 18–63, [V182](../../objetivo_2/forma/premio_superior.md), líneas 16–94, [V187](../../objetivo_2/forma/regularidad.md), líneas 3–30, y con [N074](multiescala.md) y [N080](cuatro.md). Coincido con los reparos sobre el costo de acceso por pareja y la celda de toque. En las copias conservadas N075 y N077, frente a N076 línea 60 y N078 líneas 13 y 57, se localizan exactamente las aclaraciones de O47 y O48. Para refutar una cota determinista de todos los premios al fallar un acceso basta imponer una cadena de marcas hasta $y$, tantas permanencias como se desee en $y$ y ninguna marca en $y+1$. O46 queda atendida por los certificados sin primer cruce y la división de toda la desigualdad en el §4.

La línea 20 de V187 explicita la suma de signos para la conexión. Su formulación original a radio fijo no alcanza por sí sola el extremo $\lambda=1/T$ de N073. La estimación (E) llena exactamente ese enlace. Si cada fila del grafo se lee sólo como enunciado, conviene incluir (E) en S23 o citar en S28 el cálculo de S21 y (Difusivo) junto con S23. Son los mismos insumos ya disponibles por el orden del §1. N080 identifica también el paso de independencia en crudos y los alcances de la interpolación. Su mejora condicional no interviene aquí.

No encuentro una implicación matemática rota en S21–S30 con estas convenciones. Esta verificación se refiere a los capítulos y al alcance de los insumos especificados. Deja separadas la auditoría de las pruebas de esos insumos y la identificación posterior de una ley concreta.

## 8. Variante candidata pendiente de segunda lectura. Un solo radio espacial para mejorar el módulo

Se puede conservar el descuento del óptimo en la comparación, como sugiere la variante final de N080. Propongo aquí una estimación en unidades propias que no necesita (CU) ni una colección de radios espaciales. No la usé para verificar S21–S30.

**Enunciado candidato.** Para cada $0<\gamma<\theta$ pongo $\ell=\lambda^{\theta+\gamma}$. En el mismo compacto y rango $T^{-1}\le\lambda\le\lambda_0$, el fallo de acceso o de la cota
$$
 |U_T(x,s;y,t)-U_T(x',s';y',t')|\le C_\gamma\lambda^\gamma
$$
simultánea para $|s-s'|,|t-t'|\le\lambda$ y $|x-x'|,|y-y'|\le\ell$ tiene probabilidad $\le C_{\gamma,q}\lambda^q$ para todo $q$. Las constantes dependen del compacto y se admiten ambas caras. De ello resultaría error de interpolación en norma $p$ de orden $\max(\lambda_T,T^{-1})^\gamma$.

**Prueba propuesta.** Tomo $\varepsilon=(\theta-\gamma)/4$ y repito el §3 con $2^{a\varepsilon/2}$ en lugar de $2^{a\theta/16}$ y $0<\xi<\min(\theta/8,\varepsilon/(4\theta))$. Basta elegir $p>\max(2/\varepsilon,1/\xi)$ para la suma que define la envolvente. El exponente geométrico es $\theta(1-2\xi)-\varepsilon/2>\theta-\varepsilon$. Al absorber $D_*^\xi$ el nuevo costo tiene potencia $(\theta-\varepsilon+\theta\xi)/(1-\xi)>\theta-\varepsilon$. Se recuperan ambas desigualdades de 24 con $\delta^{\theta-\varepsilon}$ a la derecha y el mismo exponente $\theta$ en el descuento.

Fijo
$$
 \frac{\gamma}{\theta+\gamma}<\rho<\frac12,\qquad
 \frac{\theta+\gamma}{4\theta}<\delta_0<\frac12.
$$
En la malla temporal del §5 exijo el módulo espacial a un único radio $\ell$ y umbral $\ell^\rho$. Con $a=\ell^{-1/4}$ se tiene $a\le B_w^{\delta_0}$ para $T$ grande, $\ell R_w\ge dT^{\theta-\gamma}$ y $B_w^{-1}=o(\ell^\rho)$ uniformemente. La deriva $\ell^{3/4}$ es absorbible. La misma cubierta de 23 cuesta por par de fechas
$$
 C_p\big(\ell^{p/4}+\ell^{p(1/2-\rho)-1}\big)+Ce^{-dT}.
$$
Exijo además la envolvente mejorada y los valores absolutos de malla acotados por $\lambda^{-\varepsilon}$. Tras unión el costo de fallo es $\le C_{\gamma,q}\lambda^q$ subiendo los órdenes.

En los huecos del §5 se obtiene ahora
$$
 P+k'\lambda^{-\theta}D\le C\lambda^{\theta-2\varepsilon},
$$
y también el signo opuesto para la conexión. Así $D_{\rm con}\le C\lambda^{2\theta-2\varepsilon}=o(\ell)$ y el precio total se minora por $-C\lambda^{-\varepsilon}$. Por el argumento del complemento $D_{\rm opt}\le C\lambda^{\theta-\varepsilon}$, suficiente para permanecer en la caja ampliada. Conservo el término $-k'\lambda^{-\theta}D_{\rm opt}$ al mayorar el precio de cada borde.

Sea $D_i$ la oscilación del borde $i$ del óptimo de la primera consulta. Su punta interior dista de la de la conexión de la segunda a lo sumo $D_i+C\ell$, pues $R^{-1}\le C\lambda^{2\theta}$. En la caja de malla cambio esa coordenada mediante a lo sumo $C(1+D_i/\ell)$ pasos de tamaño $\le\ell$. Se pueden tomar posiciones intermedias de fila porque $\ell R\to\infty$, o directamente consultas reales. La comparación dirigida queda acotada por
$$
 C\big(\lambda^{\theta-2\varepsilon}+\ell^\rho\big)
 +\sum_{i=1}^2 \big(C\ell^{\rho-1}-k'\lambda^{-\theta}\big)D_i .
$$
Los paréntesis son negativos a $\lambda_0$ pequeño, ya que $\lambda^\theta\ell^{\rho-1}=\lambda^{(\theta+\gamma)\rho-\gamma}\to0$. Los dos exponentes positivos $\theta-2\varepsilon$ y $(\theta+\gamma)\rho$ exceden $\gamma$. Invertir las consultas concluye. La deducción de la tasa de interpolación repite el §5 con los momentos ya verificados, pues $\ell\ge\lambda$. La elección estricta $\gamma<\theta$ es esencial para este cálculo.

## Inventario de versiones

Las fechas son de modificación en Santiago de Chile, UTC−03. Recalculé los SHA-256 y los contrasté con [VERSIONES.tsv](../VERSIONES.tsv). Las fuentes N de capítulos están en [prueba](../prueba/), las dos versiones anteriores en [revisadas](../revisadas/), los dictámenes en [lecturas](./) y los originales V en [forma](../../objetivo_2/forma/).

| Clave | Archivo | Fecha local | SHA-256 |
|---|---|---|---|
| N017 | 01_modelo.md | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | 03_equilibrio.md | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N173 | 06_velocidad.md | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N055 | 16_difusivo.md | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N062 | 18_franja.md | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N063 | 19_replicas.md | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N068 | 22_escalas.md | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | 23_puentes.md | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | 24_tramos.md | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | 25_excesos.md | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N073 | 26_cuatro.md | 2026-12-14 20:54:22 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N074 | multiescala.md | 2026-12-14 20:55:21 | `89dba1964f47de10d9c028c3733736301a4145550478cb9d4fd1a69532017361` |
| N080 | cuatro.md | 2026-12-14 20:58:03 | `ce3acc4f38d93f38fe8d82ba795d77d037b3e21cc35bd2ac3d92460f226a1ccd` |
| V184 | puentes.md | 2026-12-13 22:58:28 | `5f9dfeabdcec5947a89ffda3f49d4a5aa8d4f94e59130e20f28bbc79a9133d7d` |
| V182 | premio_superior.md | 2026-12-13 23:32:23 | `e7eca20501f64d39d60d8b25d2adcf79202d1ad70f765077ac6c7db8fd9ecd9b` |
| V187 | regularidad.md | 2026-12-13 23:11:15 | `e8a63cedd7f0c0884f79b014629d3a63d6bf26533ccb5fa84d8035ded8cd4898` |
| N075 | 23_puentes_v1.md | 2026-12-14 20:49:49 | `433952bdda61465b648de9043b3a73bb1d43098774ec43286ebaed23d66edde3` |
| N077 | 25_excesos_v1.md | 2026-12-14 20:51:38 | `f91aedeb0e5e6b2e7b4bb62ec11264526b70f80755b1341219850b762bf5bf79` |
