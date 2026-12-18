# Revisión independiente de la traslación vertical

**13 de diciembre de 2026. Dictamen favorable a [73, (1)–(4)](73_traslacion_vertical.md).** Revisé la versión de prefijo SHA-256 4381517c83c8da1a y la precisión de independencia de la versión 84e07a62aeaed1ba. El costo de la variación es uniforme en la altura y se conserva la potencia al pasar a distribución. El cambio de medida con signo positivo permite integrar la ley condicionada sin acotar la inversa de la probabilidad de orden. La extensión de §4 en adelante es un resultado nuevo separado del dictamen.

## 1. Orden de las líneas y orientación

Uso [28, (1) y §1](28_suavizado_browniano.md) con la justificación de la ley de líneas de [auditoría de puentes, §1](auditoria_integral_puentes.md) y [revisión de 28, §6](revision_28.md). Conviene conservar la referencia al proceso de Doob de la [edición integrada](manuscrito_eje.md), pues en la descripción de DOV, §2.3, los puntos $i\epsilon$ impresos tienen el orden equivocado para la cámara decreciente.

Las líneas ordenadas sin centrar cumplen $W_i(0)=0$ y $W_1>\cdots>W_d$ a tiempos positivos. El peso desde $(0,d)$ hasta $(\theta,1)$, con saltos de $i+1$ a $i$ en $s_i$, es
$$
 W_1(\theta)-W_d(0)-\sum_{i=1}^{d-1}\big(W_i(s_i)-W_{i+1}(s_i)\big).
$$
Se maximiza con todos los $s_i=0$. La preservación del valor de abajo a arriba identifica el perfil buscado con la primera línea. Para la dirección contraria se toman $\check B_i(r)=B_{d+1-i}(1)-B_{d+1-i}(1-r)$. Se preservan los pesos al invertir el recorrido y $(-x)-(-y)=y-x$ preserva el centro. Así $P_d(v,0)$ tiene la ley del perfil completo $H(-v)$.

## 2. Densidad y variación del puente

El intervalo ampliado verifica $3/4\le\theta(v)=1+2vd^{-1/3}\le5/4$. Al fijar las dos puntas en tiempo positivo se cancela el cociente terminal de Vandermondes. Condicionando en las líneas inferiores y en el exterior de la primera, queda para ésta el puente que debe superar a la segunda. La condición tiene probabilidad positiva por soporte del puente entre puntas estrictamente sobre el piso continuo. La varianza por unidad de $v$ es $d^{1/3}2d^{-1/3}=2$. La resta común de una función afín modifica las puntas del puente y la representación del piso.

Los incrementos $D_1,D_2,D_3$ de la partición de [73] en el puente libre se obtienen fijando la suma de tres normales independientes centradas de varianzas $2,4R,2$. $G=(D_1-D_3)/2$ tiene covarianza nula con la suma y varianza uno. Al añadir $(t,0,-t)$, el cociente de densidades es $\exp(tG-t^2/2)$ y se conservan los puentes centrados internos.

Para la ley libre $\mu$ con esas puntas y el evento de orden $O$, la imagen de $\mathbf1_O\mu/\mu(O)$ tiene densidad respecto de $\mu$ igual a
$$
 \exp(tG-t^2/2)\mathbf1_O(T_{-t}A)/\mu(O).
$$
Si $t\ge0$, el indicador obliga a $A\in O$. Pasando a la densidad relativa a la ley condicionada queda [73, (2)]. La masa de la diferencia en módulo es $2\mathbb E_*(L-1)_+$. En $\{L>0\}$ se escribe $(L-1)_+=L(1-1/L)_+$ y se integra contra la imagen. Para casi toda trayectoria original admisible, $L(T_t A)=\exp(tG(A)+t^2/2)$. El signo $+t^2/2$ da la cota $2t\mathbb E_*|G|+t^2$. Se integra en los datos exteriores con su distribución original, y restringir al intervalo central contrae la variación.

En un punto el residuo sobre la forma tiene ley $\sqrt{\theta(v)}P_d(0,0)$, con primer momento absoluto acotado por [44, §4](44_base_de_la_induccion.md). El término que se resta adicionalmente es $J(v)=d^{2/3}(\sqrt{\theta(v)}-1)^2$, con $J'(v)=4v/(\sqrt{\theta(v)}(1+\sqrt{\theta(v)}))$. En $G$ se pagan sólo dos incrementos de longitud uno de este término. Resulta $\mathbb E|G|\le C(1+R)$. Para $t>1$ basta la cota dos y para $t<0$ se trasladan juntas las dos leyes de salida. Para la hoja basta la convergencia débil de [28, §1] aplicada a cada ensayo continuo acotado y su trasladado. Por regularidad, el supremo sobre ensayos continuos de módulo $\le1$ da la misma norma de las diferencias.

## 3. Umbrales e independencia

Los núcleos de [29, §1](29_varias_sustituciones.md) tienen primer momento de la norma uniforme. Para $F$ fijo y $h$ continuo cada parte positiva tiene media finita. Se admite sumar a $h$ un perfil fijo semicontinuo superior con máximo real. La diferencia $U(h)$ es $2$-Lipschitz y tiene módulo $\le\delta$. Por la variación de la ley de $H_0$, el módulo de $\mathbb E[U(H_0)-U(H_0-t)]$ es $\le Dt\delta$ para $t>0$. Para cada núcleo se resta dentro de la integral contra su ley. Como
$$
 0\le \frac{(x-z)_+-(x-z-t)_+}{t}\le1,\qquad
 \lim_{t\downarrow0}\frac{(x-z)_+-(x-z-t)_+}{t}=\mathbf1_{\{x>z\}},
$$
la independencia permite promediar y pasar al límite. Queda (3) incluso con átomos. Se evita restar medias incondicionales potencialmente infinitas.

Para $F$ aleatorio importa la independencia conjunta especificada en la segunda versión. Por ejemplo tómense $J$ puntual, $H_0$ uniforme en $[0,1]$, $B=\mathbf1_{\{H_0\ge1/2\}}$ y dos bits justos $A,A'$ independientes entre sí y de $H_0$. En $I=[0,1]$ sean los núcleos afines de valores extremos $(A,1-A)$ y $(A',1-A')$. Sus leyes coinciden, de modo que $\delta=0$. Póngase $F=0$ en $A\oplus B$ y $-\infty$ en el resto, donde $\oplus$ es suma módulo dos. $F$ es independiente de $H_0$ y también del par de núcleos por separado. El primer máximo es $H_0+B$, y el segundo es $H_0$ más un bit justo independiente de $H_0$. Las probabilidades de ser $\le1/2$ son $1/2$ y $1/4$.

Finalmente $cH\circ\phi+h_0$ se traslada en $t$ trasladando $H$ en $t/c$ antes de aplicar el mismo mapa. Para $V$ real equivariante se compara la distribución de $V(H_0)$ con la de $V(H_0)+u$ en $z+u$. Para $(z,z+u]$ se obtiene incluso $Du/2$ por la convención de variación de [73]. Ampliar por la izquierda y pasar al límite da (4) y excluye átomos.

**Fin del dictamen de [73].**

---

## 4. Extensión independiente a las dos puntas

**Proposición adicional.** Para $R\ge1$, $R+1\le d^{1/3}/8$, sea $P$ la restricción de [28, (1)] a $[-R,R]^2$. Se admite $d=\infty$ para la hoja. Entonces
$$
 \|\operatorname{Ley}(P+t)-\operatorname{Ley}(P)\|_{\rm var}
                        \le C(1+R)^4 |t| .                       \tag{A}
$$
Se traslada todo el núcleo por la misma constante. Por proyección vale también para el perfil continuo $f\star P$ con cualquier $f$ de [29, §1], y por mezcla para una entrada independiente. Así se puede usar esa salida como $H_0$ en [73, (3)] cuando se respeta la independencia allí requerida. El insumo adicional es una estimación de las líneas que ya alcanzó una óptima en el ambiente ordenado. La pruebo sin un límite iterado en el número de líneas.

Por traslación simultánea de las dos coordenadas en los movimientos originales, trabajemos en $[0,2R]^2$. Escribo
$$
 \theta(v)=1+2vd^{-1/3},\qquad
 U=4R d^{-1/3},\qquad S=\theta(-1),\qquad T=\theta(2R)=1+U .
$$
Las entradas físicas están en $[0,U]$ y las salidas en $[1,T]$. Se tiene $U\le1/2$, $S\ge3/4$, $\theta(2R+1)\le3/2$. Las líneas ordenadas $W$ son las del origen. La representación de [28, §1] preserva todos los pesos de abajo a arriba para estas entradas no negativas. Sea $K$ el menor $k\in\{1,\ldots,d\}$ tal que **existe** una óptima de $(U,d)$ a $(T,1)$ que ha entrado a las primeras $k$ líneas en tiempo $S$ o antes. Vale $K\le d$ porque $U<S$. Los eventos son medibles por igualdad con máximos restringidos a compactos de tiempos de salto. Probaré con constantes absolutas $c_0,c,C,C_0>0$ que
$$
 \Pr\{K>k\}\le Ce^{-ck}
          \quad\text{si}\quad C_0(1+R)^3\le k\le c_0d .            \tag{B}
$$

### 4.1. La traslación con número de líneas aleatorio

Con $A_i(v)=d^{1/6}(W_i(\theta(v))-2\sqrt d-2vd^{1/6})$, sea
$$
 G_i=\tfrac12\big(A_i(0)-A_i(-1)+A_i(2R)-A_i(2R+1)\big).
$$
Además de (B) bastará
$$
 \|G_i\|_2\le C(1+R+i^{1/3})\quad(i\le c_0d),
        \qquad \max_{i\le d}\|G_i\|_2\le C d^2 .                \tag{C}
$$
En $K=k$ trasladamos las primeras $k$ líneas en sus coordenadas $A_i$ por $t\psi$, $0\le t\le1$, con $\psi=1$ en $[0,2R]$, nula fuera de $[-1,2R+1]$ y afín en cada margen. Denotemos ese mapa con $k$ fijo por $T_{k,t}$. Conserva el orden. El incremento del peso normalizado de una trayectoria es $t(1-\psi(v_*))$, donde $\theta(v_*)$ es su tiempo de entrada en las primeras $k$ líneas. Si $k=d$ se toma la entrada física original. Es una suma telescópica de incrementos y está entre cero y $t$.

Para cualquier par de puntas de la caja existe una óptima que entra en esas líneas a más tardar en $S$. Basta tomar el mínimo coordenado de los tiempos de salto de una óptima de ese par y de la óptima testigo de la esquina. El mínimo y el máximo son admisibles para sus respectivas puntas y conservan la suma de los pesos por separación en los tiempos de salto. Se sigue que todo el núcleo gana exactamente $t$. Además,
$$
                 T_{k,t}\{K=k\}\subseteq\{K=k\}.                 \tag{D}
$$
La óptima testigo de la esquina sigue siendo óptima y toda nueva óptima de la esquina ya lo era antes, porque ningún incremento supera $t$. Se mantiene así el índice mínimo, aun con empates.

Para $k$ fijo la ley de las primeras $k$ líneas en la ventana, dado el exterior y el resto, es la de puentes independientes condicionados al orden y al piso si $k<d$. Por el cálculo de §2, en la imagen de una realización admisible la densidad de la imagen completa respecto de la ley original vale
$$
              \exp\!\left(t\sum_{i\le k}G_i+kt^2/2\right).
$$
Restringir antes a $K=k$ sólo agrega el indicador de ese evento en la preimagen, pues el mapa fijo es inyectivo. Por (D) las imágenes restringidas son disjuntas. Se suman sus densidades y se repite el cálculo de la parte positiva de §2 para la medida total de masa uno. Proyectando a los pesos resulta
$$
 \|\operatorname{Ley}(P+t)-\operatorname{Ley}(P)\|_{\rm var}
 \le 2t \sum_{i\le d}\|G_i\|_2\Pr(K\ge i)^{1/2}+t^2\mathbb E K . \tag{E}
$$
Este paso usa la ley de puentes antes de seleccionar $k$. No se supone que sobreviva al condicionamiento en $K$.

Sea $k_*=\lceil C_0(1+R)^3\rceil$, $k_0=\lfloor c_0d\rfloor$. Si $k_*\le k_0$, la suma en (E) hasta $k_*$ es $O((1+R)^4)$ por (C). Se suma la cola exponencial desde $k_*+1$ hasta $k_0$, y el resto cuesta $O(d^3e^{-c k_0/2})$ por (B) en $k_0$. Análogamente $\mathbb E K=O((1+R)^3)$. Si $k_*>k_0$, basta trasladar los $d$ movimientos **originales** por una misma rampa que vale cero hasta $1/2$, crece linealmente hasta $td^{-1/6}$ en $3/4$ y queda constante después. Toda trayectoria gana $t$ normalizado. El costo en variación es $\le C\sqrt d\,d^{-1/6}|t|$ por la traslación de los incrementos gaussianos de varianza $1/4$ en las $d$ filas, con los puentes centrados intactos. Aquí $d^{1/3}\le C(1+R)$. Los demás signos y tamaños de $t$ y el paso a la hoja se tratan como en §2. Queda por justificar (B)–(C).

## 5. Identidad de inversión para localizar los saltos

Sean $X_k(s)$ el máximo en $W$ de $(U,d)$ a $(s,k)$ y $C_k(s)=X_k(s)-W_k(s)$ para $U\le s\le T$. Cada $C_k$ es no decreciente porque se puede seguir en la línea $k$. Denotemos por $\widehat W$ las líneas ordenadas de los brownianos originales invertidos por tiempo y filas en $[0,T]$, con signo como en §1. La siguiente identidad es determinista.
$$
 C_k(T)=\max_{1=r_0\le r_1\le\cdots\le r_k=T}
   \sum_{i=1}^k\big(\widehat W_i(r_{i-1})-\widehat W_i(r_i)\big). \tag{F}
$$
El uno en el primer tiempo es $T-U$. Las dos familias de líneas tienen sus propias leyes de movimientos sin intersecciones. No se usa independencia entre ellas.

### 5.1. Verificación por varias trayectorias

Se consideran $k$ caminos de abajo a arriba, con entradas $u_j$ y salidas $v_j$ no decrecientes en $j$. Sean $z_{j,i}$ los tiempos de salto de $i+1$ a $i$ y $z_{j,d}=u_j,\ z_{j,0}=v_j$. Cada camino tiene $z_{j,i}\le z_{j,i-1}$. Exigimos separación por
$$
                  z_{j,i-1}\le z_{j+1,i}\qquad(1\le i\le d).
$$
Se permiten saltos de duración nula. El máximo de la suma se conserva por la transformación a líneas ordenadas. Doy la verificación para evitar usar una identidad hacia una fila intermedia en el ambiente original.

La transformación es una composición de las operaciones sobre pares descritas en [auditoría de puentes, §1, DOV (17)–(18)](auditoria_integral_puentes.md). Sobre el par superior e inferior $f,g$ se pasa a $f-q,g+q$ con $q(s)=\min_{[0,s]}(f-g)$. Se conservan la suma de las líneas y el peso óptimo de una transición en cualquier intervalo $[a,b]$. Para este último, el peso inicial es $f(b)-g(a)-\min_{[a,b]}(f-g)$. Si $q$ es constante en el tramo la conservación es inmediata. Si disminuye, $\min_{[a,b]}(f-g)=q(b)$ y $\min_{[a,b]}(f-g-2q)=-q(a)$, usando la primera vez en el tramo que $f-g$ alcanza $q(a)$.

Para aplicar esto al par $i,i+1$ fijemos los demás tiempos de salto. Cada camino ocupa el par en $[a_j,b_j]=[z_{j,i+1},z_{j,i-1}]$. Las restricciones restantes son independientes en cada $z_{j,i}$,
$$
          \max(a_j,b_{j-1})\le z_{j,i}\le\min(b_j,a_{j+1}),
$$
omitiendo los vecinos inexistentes. En los solapamientos de duración positiva se usan ambas líneas y se conserva su suma de incrementos. Fuera de ellos queda en cada camino exactamente el intervalo de la última fórmula, en el que se optimiza una transición. Esto prueba la conservación paso a paso. Las restricciones de separación también se conservan al invertir tiempo, filas y orden de caminos, con $u'_j=T-v_{k+1-j}$, $v'_j=T-u_{k+1-j}$.

### 5.2. Cálculo de los dos valores

Tomemos $u_1=\cdots=u_{k-1}=0,\ u_k=U$ y todas las salidas $T$. En $W$ el valor es
$$
                   \sum_{i<k} W_i(T)+X_k(T).
$$
En efecto el camino $j$ no sube por encima de su línea $j$ antes de $T$ por las restricciones de separación, que fuerzan $z_{j,j-1}=T$. Para $j<k$ su peso es a lo sumo $W_j(T)$ por el telescopado de §1. Se alcanzan estos valores permaneciendo en las primeras $k-1$ líneas y dejando al último cualquier recorrido hasta la línea $k$.

En $\widehat W$ todas las entradas son cero y las salidas son $1,T,\ldots,T$. El primer camino puede permanecer en la primera línea hasta $1$. El camino $i+1$ debe pasar de $i+1$ a $i$ en $r_i\ge r_{i-1}$, con $r_0=1$, y no puede alcanzar líneas más altas antes de $T$. Pierde al menos la brecha de ese salto frente a $\widehat W_i(T)$. Se alcanzan todas las cotas a la vez para cualquier lista ordenada de esos saltos tomando los demás al inicio o al final. El valor es
$$
 \widehat W_1(1)+\sum_{i<k}\widehat W_i(T)
 -\min_{1\le r_1\le\cdots\le r_{k-1}\le T}
       \sum_{i<k}\big(\widehat W_i(r_i)-\widehat W_{i+1}(r_i)\big).
$$
Para $k=1$ la suma y la pérdida son cero. Aplicando la misma conservación con todas las entradas cero y todas las salidas $T$ se obtiene $\sum_{i\le k}W_i(T)=\sum_{i\le k}\widehat W_i(T)$ para cada $k$. Al restar esta cantidad de los dos valores anteriores y reagrupar se obtiene (F).

## 6. Estimaciones uniformes de las líneas

### 6.1. Cuántas líneas llegan al borde en un tiempo fijo

Escribamos $\zeta_i=d^{1/6}(W_i(1)-2\sqrt d)$. Con constantes absolutas y $c_0>0$ suficientemente pequeño se tiene para $1\le k\le c_0d$,
$$
 \Pr\{\zeta_k>-a k^{2/3}\}+\Pr\{\zeta_k<-A k^{2/3}\}
       \le C e^{-ck},\qquad
             \|\zeta_k\|_2\le Ck^{2/3},                         \tag{G}
$$
donde $0<a<A$ son fijos. Verifico este insumo con las funciones de Hermite de [65, §§1–3](65_tasa_gue.md). Aquí se usa el control de [65] cerca de $-1$ y una estimación nueva más a la izquierda.

Sean $\epsilon=d^{-1/3}$, $\mu=\sqrt{2d}$, $\tau=2^{-1/2}d^{-1/6}$ y $p(s)=\tau(2d)^{1/4}\phi_d(\mu+\tau s)$ como en [65]. La densidad media de puntos en las coordenadas $\zeta$ es
$$
 \rho_d(s)=\tau\sum_{j<d}\phi_j(\mu+\tau s)^2
           =p'(s)^2+(-s-\epsilon^2 s^2/4)p(s)^2.
$$
En efecto la recurrencia $z\phi_j(z)=\sqrt{(j+1)/2}\phi_{j+1}(z)+\sqrt{j/2}\phi_{j-1}(z)$ por telescopado en dos argumentos y paso a la diagonal da la suma sin escala $\sqrt{d/2}(\phi_d'\phi_{d-1}-\phi_d\phi'_{d-1})$. Sustituyendo $\sqrt{2d}\phi_{d-1}=\phi'_d+z\phi_d$ y la ecuación de Hermite resulta $(\phi_d'^2+(2d-z^2)\phi_d^2)/2$. El cambio de escala usa $2\tau^3\sqrt{2d}=1$.

Para $1\le x\le d^{2/3}$, $u(x)=p(-x)$ satisface $u''+qu=0$ con $q=x+\epsilon/2-\epsilon^2 x^2/4$, $q\ge3x/4$ y $1/2\le q'\le1$. Sea
$$
 \mathcal E=\sqrt q\,u^2+\frac{u'^2}{\sqrt q}
                 +\frac{q'}{2q^{3/2}}u u'.
$$
Es comparable a los dos primeros términos sumados, pues $2|uu'|$ no excede esa suma y $q'/(2q^{3/2})<1$. Por derivación
$$
 \mathcal E'=\left(\frac{q'}{2q^{3/2}}\right)'u u',
       \qquad |\mathcal E'|\le C x^{-5/2}\mathcal E ,
$$
usando $\epsilon^2\le1/x$. Por [65, §2] en $-1$, $p,p'$ convergen allí a la función de Airy y su derivada, que no se anulan a la vez. Luego $\mathcal E(1)\asymp1$ y por integración $\mathcal E(x)\asymp1$ uniformemente. De aquí $\rho_d(-x)\asymp\sqrt x$. La integral de $\rho_d$ desde $-1$ hasta infinito es acotada por [65, (4)] en ese punto y la traza finita de Airy. Así, si $N_r$ cuenta las $\zeta_i\ge-r$,
$$
            c r^{3/2}\le\mathbb E N_r\le C r^{3/2}
                       \qquad(2\le r\le d^{2/3}).
$$

Para precisar la ley usada, sea $M$ la matriz de Gram de las primeras $d$ funciones de Hermite restringidas a $[\mu-\tau r,\infty)$. La densidad conjunta simetrizada de [65, §1] es el cuadrado del determinante de las funciones de Hermite dividido por $d!$ en esas coordenadas sin escalar, por el Vandermonde y la ortonormalidad. Multiplicando por $\prod_i(1+(e^z-1)\mathbf1_{\{\zeta_i\ge-r\}})$ y desarrollando los dos determinantes se obtiene
$$
 \mathbb E e^{zN_r}=\det(I+(e^z-1)M)
                  \le \exp((e^z-1)\operatorname{tr}M).
$$
Aquí $0\le M\le I$ y $\operatorname{tr}M=\int_{-r}^\infty\rho_d=\mathbb E N_r$. Con $z=1$ y $r=a k^{2/3}$, $a$ pequeño, se acota la probabilidad de $N_r\ge k$ por $e^{-ck}$ para $k$ grande. Con $z=-1$ se obtiene $\Pr(N_r<k)\le e^{-c r^{3/2}}$ para $A k^{2/3}\le r\le d^{2/3}$ tomando $A$ grande y luego $c_0$ pequeño. La parte positiva de $\zeta_i$ está dominada por la de $\zeta_1$, con cola de [44, §4.1]. En la cola negativa más allá de $d^{2/3}$ basta el fallo $e^{-cd}$ en ese punto y Cauchy–Schwarz. En efecto la realización matricial de [31, §2.1](31_pisos_en_el_maximo.md) y la norma de Frobenius dan $\max_i\|\zeta_i\|_4\le C d^{7/6}$. Esto prueba (G), aumentando constantes para los $k$ acotados.

### 6.2. Cancelación de la repulsión al invertir el tiempo

Para cada familia $W$ y $\widehat W$ trabajemos en un intervalo compacto de tiempos positivos que contenga los tiempos de interés. Para la familia invertida alcanza $[1,T]$. Defino
$$
        Z_i(v)=d^{1/6}\big(W_i(\theta(v))-2\sqrt{d\theta(v)}\big)
$$
y análogamente $\widehat Z$. Para $u<v$ de las ventanas consideradas hay una representación simultánea
$$
 Z_i(v)-Z_i(u)=
 \tfrac12\big(B_i^+(v)-B_i^+(u)+B_i^-(v)-B_i^-(u)\big)
           + d^{-1/3}\int_u^v \frac{Z_i(w)}{\theta(w)}\,dw ,    \tag{H}
$$
con dos familias de movimientos de varianza dos, independientes por fila dentro de cada familia. Puede haber dependencia entre las familias.

Para demostrarlo usamos la realización por valores propios de [31, §2.1]. La deriva de $W_i(s)$ en tiempo físico creciente es $b_i(W)=\sum_{j\ne i}(W_i-W_j)^{-1}$ y las martingalas son brownianos estándar independientes. En tiempo invertido desde un tiempo determinista $s_*$, dada la matriz terminal, la matriz es un puente hacia cero, con la misma covarianza local y deriva $-M(s)/s$ por unidad de tiempo inverso. Esto se ve condicionando los incrementos gaussianos de la matriz, o resolviendo la ecuación lineal del puente. Por Itô en los valores propios, la deriva inversa en $s_*-s$ es $b_i(W)-W_i(s)/s$ y las covariaciones de las martingalas son de nuevo la identidad. En efecto la derivada del valor propio aplica la perturbación a la diagonal en la base propia y el término de segundo orden no cambia. Se puede localizar a brechas positivas y luego quitar la localización por separación estricta en el compacto. Las martingalas son movimientos independientes por la caracterización browniana.

Al expresar el incremento positivo también como el negativo del incremento inverso y promediar, las derivas $b_i$ se cancelan. Sólo queda $\int W_i(s)/(2s)\,ds$. Se resta $2\sqrt{d\,s}$, que satisface la misma ecuación de deriva lineal. Cambiar el tiempo a $\theta(w)$ y multiplicar por $d^{1/6}$ da (H). En detalle, si $M_i^-$ es la martingala en el reloj inverso, el sumando de (H) correspondiente a esa martingala, antes del factor $1/2$, es
$$
 B_i^-(v)-B_i^-(u)=d^{1/6}
   \big(M_i^-(s_*-\theta(v))-M_i^-(s_*-\theta(u))\big).
$$
Leído en $v$ desde la punta inicial, el proceso de estas diferencias tiene incrementos independientes gaussianos de varianza $2(v-u)$. La identidad vale simultáneamente por continuidad. Si las dos realizaciones matriciales sólo se han obtenido en ley, se pueden adjuntar por desintegración sobre las respectivas líneas. También basta transferir las estimaciones de cada familia a sus marginales y unir los fallos.

Por escalamiento $Z_i(v)$ tiene ley $\sqrt{\theta(v)}\zeta_i$. De (H) en un intervalo de longitud uno y (G) resulta una norma $L^2$ del incremento $\le C(1+d^{-1/3}i^{2/3})\le C(1+i^{1/3})$ para $i\le c_0d$. Como $A_i=Z_i-J$ y $|J'|\le C(1+R)$, esto prueba la primera cota de (C). Para la segunda basta la cota de Frobenius anterior.

## 7. Prueba de la cola del índice de entrada

Pongamos $L=2R+1$ y supongamos $C_0(1+R)^3\le k\le c_0d$. Para un vector de curvas $Y$ y un orden fijo de $k$ índices $\pi$ escribamos
$$
 \mathcal P_\pi(Y;a,b)=
 \max_{a=v_0\le\cdots\le v_k=b}
       \sum_{j=1}^k (Y_{\pi(j)}(v_j)-Y_{\pi(j)}(v_{j-1})).
$$
Usaremos el orden descendente $\downarrow=(k,\ldots,1)$ para $Z$ en $[-1,2R]$ y el ascendente $\uparrow=(1,\ldots,k)$ para $\widehat Z$ y $-\widehat Z$ en $[0,2R]$.

En ambos intervalos, salvo fallo $Ce^{-ck}$, todas las curvas residuales de índices $1,\ldots,k$ tienen módulo $\le Ck^{2/3}$. En efecto basta en la punta inicial el orden de las curvas, (G) para la inferior y la cola de la superior. Para las dos familias de movimientos de (H), la oscilación máxima hasta el índice $k$ es $\le C\sqrt{kL}$ con ese fallo por reflexión y unión. En (H) el término integral se absorbe por Gronwall con factor $\exp(C d^{-1/3}L)$ acotado. Se tiene $\sqrt{kL}\le C k^{2/3}$ en el rango usado.

Por (H), en cada uno de los tres ensayos de $\mathcal P$ se puede mayorar por la semisuma de los dos libres brownianos con su signo y el mismo orden, más $C d^{-1/3}L k^{2/3}$ en el acierto precedente. Para esto se suma la deriva **sobre intervalos disjuntos** de una partición, de duración total $\le L$. Cada libre browniano en longitud $l\le L$ tiene ley $\sqrt{2l}\,L_k^B(0,1)$ de [28, §1], aun con el signo negativo. Por la cola de [44, §4.1] el fallo de la cota $C\sqrt{kL}$ es $\le Ce^{-ck}$, pues se ensaya el valor centrado y reescalado a distancia de orden $k^{2/3}$. Por lo tanto, para los tres ensayos simultáneamente,
$$
       \mathcal P_\pi(Y;a,b)\le
         C\big(\sqrt{kL}+d^{-1/3}L k^{2/3}\big)                 \tag{I}
$$
salvo fallo $Ce^{-ck}$. No hay unión sobre particiones ni se condiciona en los tiempos reales de salto.

Si $K>k$, una óptima de la esquina llega a la línea $k$ en algún $s>S$. Su prefijo tiene peso $\le W_k(s)+C_k(T)$ por monotonía de $C_k$. Antes de su tramo final en las primeras $k$ líneas se puede anteponer el recorrido por la línea $k$ desde $S$ hasta $s$. Por eso, en tiempo físico,
$$
 W_1(T)+C_1(T)=X_1(T)
 \le W_k(S)+C_k(T)+\mathcal P_\downarrow(W;S,T).
$$
Al multiplicar por $d^{1/6}$, la parte de forma $2\sqrt{d\,s}$ se cancela por telescopado. Por (F), al restar $C_1(T)$ de $C_k(T)$ se anula asimismo la parte de forma de las líneas invertidas. Resulta
$$
 \begin{aligned}
 Z_1(2R)-Z_k(-1)
   &\le \mathcal P_\downarrow(Z;-1,2R)
       +\mathcal P_\uparrow(-\widehat Z;0,2R)
       +\widehat Z_1(2R)-\widehat Z_1(0)\\
   &\le \mathcal P_\downarrow(Z;-1,2R)
       +\mathcal P_\uparrow(-\widehat Z;0,2R)
       +\mathcal P_\uparrow(\widehat Z;0,2R).
 \end{aligned}
$$
La última desigualdad deja toda la duración a la primera línea. Por (G) y la cola de la primera línea, salvo fallo $Ce^{-ck}$, el lado izquierdo es $\ge c'k^{2/3}$, ya que $\theta(-1)\ge3/4$. En cambio, por (I), el lado derecho dividido por $k^{2/3}$ es a lo sumo
$$
                  C\left(\frac{\sqrt L}{k^{1/6}}
                              +\frac{L}{d^{1/3}}\right).
$$
Para $C_0$ grande queda estrictamente por debajo de $c'$, pues $k\ge C_0(1+R)^3$ y $d\ge k$. Todas las constantes de (I) se pudieron fijar usando sólo $C_0\ge1$. Esto prueba (B), y con (C) y (E) concluye (A).

Como control finito de (F) enumeré las 25 388 palabras de longitud de cero a siete en alfabetos de una a cuatro letras. Usé conductores lineales por tramos con un incremento unitario en la línea indicada por cada letra y cero en las demás. Apliqué los operadores de §5.1 en los pares consecutivos de índices superiores $1$, luego $2,1$, luego $3,2,1$ según la dimensión, tanto a la palabra como a su reflejada en tiempo y etiquetas. Calculé los dos lados por programación dinámica para cada corte entero $0\le U\le T$ y cada $k$, con $T-U$ en lugar de uno en (F). Las 747 358 comparaciones coincidieron. Es un control de signos y orientación. La demostración para conductores continuos está en §5.

La prueba de la extensión usa la transformación por pares y la ley de las líneas de [28], el argumento matricial de [31], la cola de la primera línea y la normalización de Hermite de [65]. No necesita la tasa de variación total de las leyes puntuales de [65, (1)] ni una cota a priori sobre la entrada a las primeras líneas que sea uniforme simultáneamente en $d,k$.
