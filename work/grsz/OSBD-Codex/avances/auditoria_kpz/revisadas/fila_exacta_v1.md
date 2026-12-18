# El óptimo en la fila más lejana a precio crítico finito

## 1. Resultado y convenciones

Sea $\beta=\lim_{c\uparrow1}G(c)$ y supongamos únicamente en esta nota que $r=r_*=\lim_{c\uparrow1}r(c)<\infty$. Escribimos $v=v(r)=\beta+r$. Usamos [la construcción del frente](critica_colas.md), [las estimaciones para la recta](escala_extrema.md) y la [revisión de éstas](../lecturas/escala_extrema.md). No usamos (CU), ni (IB), ni el límite del paisaje. No suponemos un signo para $r$.

Se explora desde el destino físico hacia atrás en el tiempo y se numera $x$ como el opuesto de la fila física. Es la convención de [N259](escala_extrema.md), con una precisión de notación. Aquí $M_t$ denota el **alcance** y no el máximo de marcas de (Palabras). Para una losa de duración $t$ sea $Z_t(x,y)$ el máximo premio de $x$ a $y$ en este sentido más $r(y-x)-vt$, conservando $-\infty$ sin acceso. Ponemos
$$
  L_t(x)=\max_y Z_t(x,y)=W_t^x(r)-vt,\qquad
  P_t(x)=\max\{y:Z_t(x,y)>-\infty\}.
$$
Los avances $P_t(x)-x$ tienen ley $\mathrm{Pois}(t)$ a cada $x$ determinista y $P_t$ es creciente en sentido amplio. Escribimos $M_t=P_t(0)$ y $F_t=H_{0,t}(-M_t,0)$ en un marco temporal trasladado. Las leyes son las de relojes ordinarios, sin condición sobre el premio ni la trayectoria.

**Proposición.** A horizonte determinista $t\to\infty$, para cada $p\in[1,\infty)$,
$$
   \left\|F_t-\beta t+r(M_t-t)\right\|_p=o(\sqrt t).
 \tag{Fila-exacta}
$$
En particular $\mathcal D(t)=\beta t-\mathbb E F_t=o(\sqrt t)$ y
$$
 \left(\frac{M_t-t}{\sqrt t},\frac{F_t-\beta t}{\sqrt t}\right)
          \ \Longrightarrow\ (Z,-rZ),\qquad Z\sim N(0,1)
 \tag{Par-frente}
$$
con convergencia de momentos conjuntos. Si $r=0$ la segunda componente del límite es degenerada.

## 2. Una composición de orígenes casi óptimos

Dados $\epsilon>0$ y $t>0$ consideremos el último extremo con pérdida permitida $\epsilon\sqrt t$ **respecto del óptimo del propio origen**,
$$
        Q_t(x)=\max\{y:Z_t(x,y)\ge L_t(x)-\epsilon\sqrt t\}.
$$
Este mapa es creciente en $x$. En efecto, si $x<x'$ y $y=Q_t(x)>Q_t(x')$, tomemos un óptimo exacto $y'$ para $x'$. Tenemos $y'<y$. El cruce de los caminos y el intercambio de sus sufijos, válidos también para el recorrido inverso con los premios aditivos de [01](../prueba/01_modelo.md), dan
$$
 Z_t(x',y)\ \ge\ Z_t(x',y')+Z_t(x,y)-Z_t(x,y')
             \ \ge\ L_t(x')-\epsilon\sqrt t .
$$
Ambas conexiones cruzadas son realizables. El centrado se cancela y se obtiene la contradicción. El mapa truncado
$$
       Q_t^\natural(x)=\max\{Q_t(x),P_t(x)-\lceil\sqrt t\rceil\}
$$
es también creciente. La segunda opción sólo se usa para mayorar posiciones. No se le atribuye ningún premio.

**Lema.** Para cada $\epsilon>0$ fijo,
$$
             (P_t(0)-Q_t(0))/\sqrt t\ \longrightarrow\ 0
                          \quad\text{en probabilidad}.
 \tag{Retraso-corto}
$$

Fijemos un entero $n$. En $n$ losas independientes consecutivas de duración $t$ iteremos $Q_t^\natural$ desde cero, llamando $X_n$ al resultado. Los avances son independientes e idénticamente distribuidos por traslación y exploración. Sea
$$
 b_t=\frac{1}{\sqrt t}\mathbb E[P_t(0)-Q_t^\natural(0)]\ge0.
$$
Entonces $\mathbb E X_n=nt-n b_t\sqrt t$ y $\operatorname{Var} X_n\le Cnt$ para $t\ge1$, con $C$ absoluto. Para la varianza basta restar $t$ a cada avance y usar el segundo momento del Poisson centrado y el tope de $\lceil\sqrt t\rceil$.

Por (Paso-fijo) y el confinamiento de N259 §6, o [N263 §4](../lecturas/escala_extrema.md), existe $A$ fijo, **independiente de $n$ y de $\epsilon$**, tal que para todo $nt$ grande con probabilidad al menos $3/4$ hay un camino desde cero de duración $nt$, premio centrado al menos $-\epsilon\sqrt t/2$ y posiciones en los cortes $jt$ a distancia a lo sumo $A\sqrt{nt}$ de $jt$. Se elige primero $A$ por ajuste en el horizonte total y después $t$ suficientemente grande según $n,\epsilon$ por el error $o_{\mathbb P}(\sqrt{nt})$. También basta usar un piso de probabilidad fijo y el control de los extremos por las dos puntas rápidas.

Por (Recta-extrema), en cada una de las $n$ losas, con probabilidad conjunta que tiende a uno cuando $t\to\infty$ a $n$ fijo, se cumple
$$
        \max_{|x-jt|\le A\sqrt{nt}}|L_t^{(j)}(x)|
                               \le \epsilon\sqrt t/(2n),
             \qquad 0\le j<n.
$$
El superíndice indica la losa. Se usa una traslación entera determinista y radio $(A\sqrt n+1)\sqrt t$. En la intersección, la suma de las pérdidas del camino respecto de los óptimos libres de sus comienzos en cada losa es a lo sumo $\epsilon\sqrt t$. Cada pérdida es no negativa. Así cada posición siguiente está a lo sumo en la imagen por $Q_t$ de su posición actual. Por monotonía e inducción, $X_n\ge nt-A\sqrt{nt}$. No se usó independencia de las elecciones de ese camino. La independencia se usa exclusivamente para los avances del mapa truncado.

La desigualdad vale con probabilidad al menos $1/2$ para todo $t$ grande según $n,\epsilon$. Por Chebyshev y la varianza anterior se tiene
$$
       \limsup_{t\to\infty} b_t\le (A+\sqrt{2C})/\sqrt n .
$$
Al crecer $n$ queda $b_t\to0$. El truncamiento no afecta a la prueba de convergencia en probabilidad, pues sólo recorta el retraso normalizado a un nivel al menos uno. Esto prueba (Retraso-corto).

## 3. Coalescencia y contracción de los momentos

Por una diagonal determinista se puede usar $\epsilon_t\downarrow0$ en (Retraso-corto). Por ejemplo tómense las tolerancias $1/k$ a partir de umbrales crecientes a infinito desde los cuales la probabilidad de retraso mayor que $\sqrt t/k$ es a lo sumo $1/k$. En la primera losa de duración $t$ usemos $Q_t=Q_t(0)$ con esa tolerancia y $M_t=P_t(0)$. En una segunda losa independiente tomemos las puntas rápidas desde $Q_t$ y $M_t$. La probabilidad $e_t$ de que no se encuentren hasta el final de la segunda losa satisface
$$
                e_t\le\mathbb E\left[1\wedge
                      \frac{C(M_t-Q_t)}{\sqrt t}\right]\longrightarrow0.
$$
En efecto, dadas las dos posiciones, mientras sean distintas sus puntas saltan con tasas uno a distancia que evoluciona como la caminata simétrica hasta tocar cero. Se aplica reflexión como en N251 §2. Tras encontrarse las puntas más rápidas coinciden hasta el final. No se pide que coincidan los premios.

Sea $D_t=(-Z_t(0,M_t))^+$ y sea $D'_t(x)$ el análogo para la segunda losa desde $x$ a su propia punta. En todas las realizaciones, por concatenación hacia la última fila,
$$
             D_{2t}\le D_t+D'_t(M_t).
 \tag{Cota-doble}
$$
Los sumandos son independientes de ley común. Si las puntas se encuentran, también vale
$$
        D_{2t}\le |L_t(0)|+\epsilon_t\sqrt t+D'_t(Q_t).
$$
La segunda mitad usa su óptimo **hacia la última fila**, que en ese evento es el punto deseado, aunque el óptimo realice el recorrido de otra manera. Antes de condicionar en el encuentro, $D'_t(Q_t)$ tiene la ley de $D_t$. Se usa su esperanza completa para mayorar la contribución del encuentro.

Fijemos un entero $p>2$ y escribamos
$$
             a_t=\mathbb E D_t/\sqrt t,\qquad
             b'_t=\|D_t\|_p/\sqrt t .
$$
Las dos cotas y Hölder en el fallo dan, por (Recta-extrema),
$$
         a_{2t}\le 2^{-1/2}a_t+\sqrt2 e_t^{1-1/p}b'_t+o(1).
 \tag{Media-doble}
$$
Para cerrar los momentos no se necesita uniformidad condicional de las pérdidas. En la potencia $p$ de (Cota-doble) los términos puros aportan $2\mathbb E D_t^p$. Los cruzados son productos de momentos de órdenes $k$ y $p-k$. Interpolando cada uno entre los momentos primero y de orden $p$, con
$$
     \mathbb E D_t^k\le
       (\mathbb E D_t)^{(p-k)/(p-1)}
       (\mathbb E D_t^p)^{(k-1)/(p-1)}\qquad(1\le k\le p),
$$
se obtiene
$$
 (b'_{2t})^p\le
      2^{1-p/2}(b'_t)^p+
        C_p a_t^{p/(p-1)}(b'_t)^{p(p-2)/(p-1)} .
$$
Como $2^{1-p/2}<1$, Young y la raíz de orden $p$ dan $b'_{2t}\le\rho b'_t+C'_p a_t$ con $\rho<1$. Elegimos $\lambda>0$ tan pequeña que $1/\sqrt2+\lambda C'_p<1$. Después elegimos el umbral temporal tal que $\rho+\sqrt2 e_t^{1-1/p}/\lambda$ esté uniformemente por debajo de uno. Para algún $\rho'<1$ y todo $t$ grande,
$$
         a_{2t}+\lambda b'_{2t}\le
           \rho'(a_t+\lambda b'_t)+o(1).
$$
Se itera desde una base en $[t_0,2t_0]$, donde hay acotación por $D_t\le |v|t+|r|M_t$. Haciendo primero pequeño el error a partir de $t_0$ y luego creciendo el horizonte se obtiene $b'_t\to0$ a tiempos reales. La parte positiva de $Z_t(0,M_t)$ está acotada por $L_t(0)^+$. Esto prueba (Fila-exacta) y por el límite del Poisson también (Par-frente), con los momentos afirmados al tomar $p$ arbitrariamente grande.

## 4. Consecuencias

1. Por (Última) de N251 y la monotonía del déficit de deuda $d(t)=q-q_t$ se tiene
$
             \mathcal D(t)=\int_0^t d(s)\,ds\uparrow\infty,\qquad
             0\le d(t)\le\mathcal D(t)/t=o(t^{-1/2}).
$
   La divergencia usa [N256](tasa_uno.md) y [N258](../lecturas/tasa_uno.md). Es compatible con la nueva cota superior. En el criterio (Excursión) de N263 §6 esto demuestra $b(t)\to0$ y por tanto la convergencia de la integral allí definida a $-q$. Se afirma la convergencia impropia sin asegurar convergencia absoluta.
2. [N261 §6](../lecturas/pulso_dos.md) da $B_j/j\to r$ en probabilidad para la ventaja límite en la pared de tasa uno y el mismo límite para los promedios de gradientes estacionarios vistos hacia atrás desde la punta. Para la cota superior basta comparar a tiempo $Kj^2$ con la entrada $U$ independiente y usar $\mathcal D(Kj^2)=o(j)$ con $K$ fijo. Se hace crecer $K$ después de $j$. La cota inferior se obtiene en [N257 §8](../lecturas/pulso.md). No se deduce integrabilidad uniforme de esos promedios.
3. Hay una versión hacia adelante de (Fila-exacta). En [N261 §2](../lecturas/pulso_dos.md), a tasa uno, la identidad (Dos-frentes) respeta el contador de avances. Si el primer movimiento es a tiempo $S\le t$, entonces el contador y el premio de la exploración inversa tienen ley conjunta de $(1+R_{t-S},1+F^\to_{t-S})$ con $S$ exponencial independiente y $R$ la punta directa desde cero. Esto se ve contando la primera inserción y las de la lista posterior. En el caso $S>t$ ambos valen cero. Así, integrando sólo sobre $0\le S\le1$, los momentos del error directo en los tiempos $t-S$ promediados con ese peso son $o(t^{p/2})$, pues los términos de corrección son acotados. Para pasar al tiempo $t$, el premio de la punta directa es no decreciente en el tiempo, ya que la punta puede seguir avanzando. También lo es $R_t$. Las oscilaciones de $R$ en intervalos de longitud dos tienen momentos acotados. Para cada $S\in[0,1]$ se encierra $F^\to_t$ entre $F^\to_{t-S}$ y $F^\to_{t+1-S}$, se traslada el centrado con costo a lo sumo $\beta+|r|(1+R_{t+1}-R_{t-1})$ y se integra. Se concluye
$
        \|F^\to_t-\beta t+r(R_t-t)\|_p=o(\sqrt t).
$
4. A todo precio $a=r+\delta$, $\delta\ge0$, la diferencia
$
        0\le W_t^0(r)+\delta M_t-W_t^0(a)
                          \le L_t(0)-Z_t(0,M_t)
$
   queda controlada por usar la propia punta como candidata. Así $W_t^0(a)-tv(a)=\delta(M_t-t)+o_{L^p}(\sqrt t)$ con un error uniforme incluso en $\delta\ge0$ y todos los óptimos de cada $a\ge r+\delta_0$ tienen retraso $o_{L^p}(\sqrt t)$, simultáneamente para $\delta_0>0$ fijo. El precio $r$ no queda incluido en esta última afirmación.

El extremo de la recta se ha tratado **suponiendo** que $r_*$ es finito. Ninguna de las conclusiones determina su signo. La consulta de la pendiente cero en D07 continúa siendo independiente del campo a dirección interior determinista.

