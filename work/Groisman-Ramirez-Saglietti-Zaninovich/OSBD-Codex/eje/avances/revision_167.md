# Revisión independiente de [167] · Desviaciones simultáneas

**Dictamen favorable.** La cota de [167, (1)] vale en ambos signos con $C_A\log^{2/3}(2+\ell)$ y fallo $O_A(\ell^{-A})$ para cada grado de ventana y de altura fijo. Revisé la base, la comparación en una ventana móvil, la extracción de bandas, el costo de la selección y la transferencia a las demás leyes. En particular, la mejora de [74, (3)] puede deducirse de su versión original y [87] sin introducir una dependencia circular.

## 1. La cola exacta que hace falta en la base

La estimación pertinente de [44] es la de **un punto** inmediatamente anterior a (6c) en §4.1. Con la convención de [28, (1)] se trata de
$$
 Y_d=d^{1/6}(L_d^B(0,1)-2\sqrt d),\qquad
       \Pr\{|Y_d|>h\}\le C e^{-c h^{3/2}},\quad d\ge1,\ h\ge1 .
 \tag{R1}
$$
El factor de $Y_d$ para una duración determinista $V$ es $\sqrt V\,d^{-1/6}$ por escalamiento. En $V=d\lambda$ coincide exactamente con $s_d(\lambda)$. La primera parte de [44, §4] sobre momentos de todos los órdenes no bastaría por sí sola para fijar una potencia de logaritmo. En [61, §2] se registra directamente (R1) por la cola de la primera línea de [DOV, Teo. 2.5].

**Control independiente de (R1) con las entradas locales.** Para evitar toda ambigüedad sobre el exponente del momento exponencial en la referencia de [44, §4.1], deduzco (R1) también de [113, (1)] y [44, (4)]. El primero usa las identidades RSK de [69, §2] y las estimaciones de la transición de Charlier. El segundo es el acoplamiento elemental anterior a la aplicación de la cola.

Fijemos $d$ y hagamos $V\to\infty$, con parámetro de tamaño $V/d$ en [44, §3]. Para el libre de Poisson $L_d$ se tiene
$$
 \frac{L_d(0,V)-V-2\sqrt{dV}-1}{\sqrt V\,d^{-1/6}}
     =\frac{X_1-(\sqrt V+\sqrt d)^2}{\sqrt V\,d^{-1/6}}
       \ \Longrightarrow\ Y_d.
$$
En efecto $X_1=L_d+d-1$, el costo $O(d(V/d)^{31/100})$ de (4) es despreciable para $d$ fijo, y la deriva de la referencia suma $V$. El acoplamiento de (4) en un solo intervalo se construye fila por fila, también para $d$ fijo. No se usa (6c) en este paso. Aplicando [113, (1)] con $J=1$ y pasando a abiertos en el límite, la cola inferior de (R1) queda probada y la superior tiene en el exponente $\min(h^{3/2},h d^{1/3})$, con constantes comunes a todos los $d$. Hasta $h\le M d^{2/3}$ con $M\ge1$ fijo esto basta, a costo de un factor $M^{-1/2}$ en el exponente.

Para $h\ge M d^{2/3}$ se divide $[0,1]$ en $d$ intervalos iguales. Cada trayectoria browniana se encierra redondeando los $d-1$ cortes a sus índices de intervalo, con desempate fijo. Hay $\binom{2d-2}{d-1}\le4^d$ listas no decrecientes de índices. Para cada lista se toman en cada fila todas las celdas entre los índices inicial y final de su tramo, ambos incluidos. En total son $2d-1$ celdas por telescopado. El peso sin deriva se mayora por la suma de las oscilaciones $O$ de los movimientos en esas celdas. Son independientes para la lista fija por incrementos disjuntos y filas independientes. Por reflexión $\mathbb E\exp(c_0d O^2)\le C_0$ para cierto $c_0>0$. Cauchy–Schwarz y la unión sobre listas dan
$$
 \Pr\{L_d^B(0,1)>x\}
           \le 4^d C_0^{2d}\exp(-c_0x^2/2).
$$
En $x=h d^{-1/6}$ se tiene $x^2\ge M^2d$ y $x^2\ge \sqrt M\, h^{3/2}$. Se elige $M$ grande fijo y resulta (R1). Así queda verificada la cola puntual incluso cuando el nivel logarítmico excede $d^{2/3}$.

## 2. Alturas cortas y redondeo

En $m\le\ell^{1/100}$ la duración $V\le C m\ell$ cabe en el horizonte de [44, §4.1] y $m\le m_b$ de [44]. Con $h=C_{A'}\Lambda^{2/3}$ en (R1) se obtiene fallo $O(\ell^{-A'})$ tomando $C_{A'}$ suficientemente grande. La comparación (4) se hace en una pareja entera fija y se vuelve a la ley de los relojes antes de unir. Por (4a) y (6c), las otras dos pérdidas divididas por $s_m(\lambda)$ quedan acotadas por
$$
 C_{A'}\left(\ell^{-29/60}\Lambda+\ell^{-11/60}\right)=o(1),
$$
pues los factores de altura son $m^{5/3}$ y $m^{2/3}$ respectivamente. Para [57, (1)] se toma como parámetro de tamaño la propia $\lambda\asymp\ell$. Se cumple $m<\lceil\lambda^{1/50}\rceil$ para $\ell$ grande. La extensión de base $A_m=a$ y $\widetilde e_m=o(1)$ permiten el cambio a $m g(\lambda)$.

Al redondear cualquier intervalo real por dentro y por fuera, la duración cambia en a lo sumo dos y se mantiene la comparabilidad, ampliando el rango como indica [167, §1]. La inclusión controla ambas leyes de Poisson, con viabilidad en el intervalo interior. El centro cambia en $O(1)$ por los apoyos en ambos argumentos de [57, (2)] o por la derivada de $a$. La razón de escalas es $1+O(1/(m\ell))$. Se pueden tomar, por ejemplo, $D=4P+2$ para el número $\le\ell^D$ de elecciones enteras de ambas filas extremas y ambas puntas en la ventana ampliada y $A'>A+D+1$.

## 3. Alcance de [87] y [74]

En [167, (2)] se fijan la banda y las dos puntas centrales. Con $K=d$, $\theta$ en lugar de $\ell$ y origen trasladado a la fila anterior y a $u_*$, las coordenadas $(x,0;y,1)$ de las visitas en [58, (1)] dan exactamente las puntas del ensayo para $x,y\in[-1,1]$. El centro es
$$
 d\big(g(\theta)+b_\theta(\theta'-\theta)\big),
              \qquad \theta'=\theta+2\theta d^{-1/3}(y-x).
$$
Se tiene $d\le\theta^{\nu+1}$ y las escalas en $\theta'$ y $\theta$ son comparables uniformemente, ya que $d\ge\ell^{b/2}$. Por [64, (2)] con $H>\nu+1$ y cualquier $\gamma\in(0,1/500)$, cambiar del centro anterior a $d g(\theta')$ cuesta en unidades $s_d(\theta)$ a lo sumo $C(1+d^{2/3}\ell^{-2H})$. Es suficiente una pendiente de apoyo determinista por ensayo.

Sea $\epsilon_0>0$ el exponente de [87, (1)] para el grado $\nu+1$. La porción que se consulta cabe en $\mathcal D_{d^{\epsilon_0}}$, y la comparación cuesta $d^{-4\epsilon_0}$ con fallo $O(d^{-100\epsilon_0})$. Esto abarca incluso $d<\theta^{1/100}$, régimen para el cual [87, §2] usa el campo intermedio browniano de [71, (5)] y el cambio de centro de [60, (1)]. En el compacto consultado el valor absoluto del paisaje está acotado por $4+C M$ con $\Pr(M>x)\le C\exp(-c x^{3/2})$ por [87, (5), §6]. Por tanto el fallo de (2) es a lo sumo
$$
 C\ell^{-50b\epsilon_0}
           +C\exp\big(-c (B_0')^{3/2}\Lambda\big)
$$
para $\ell$ grande. Por ejemplo, se puede fijar $\alpha=\min(25b\epsilon_0,1)$ y tomar $B_0'$ grande, ambos independientes de $A$.

Después de esta comparación el suceso malo de (2) sólo usa los relojes de la banda, incluidos los valores inviables. La proyección de una violación sobre las listas de marcas de un intervalo acotado da medibilidad en la compleción de la ley de esa banda como en [58, §5]. Se pueden elegir versiones borelianas en cada banda para los ensayos deterministas. La independencia que se utilizará es la de estas restricciones originales.

En [74] se usa su (3) **con pérdida $\ell^\eta$** y su (4) para todos los cortes de un óptimo puro. Se cumplen $0<\kappa=b/4<1$ y $\eta<\kappa/100$ por la condición más estricta de [167]. El rango de comparabilidad puede fijarse ampliado desde el principio. En [74, §§1–2], (3) se obtiene para las visitas por momentos a radio uno de [55, §1], [60, (1)] y las cajas cortas de [44], y (4) por las cotas de tangente en las dos partes sucesivas. [87] usa también esa versión original de [74]. Ninguna de esas aplicaciones exige la mejora logarítmica de [167]. La pérdida que se elige ahora para (3)–(4) de [74] es independiente de los parámetros usados internamente para probar [87].

## 4. Árbol retenido y costo de la selección

Con logaritmo natural, $24\log 2<18$. En profundidad $h=\lfloor24\eta\log\ell\rfloor$ la altura mínima es $\ge m2^{-h}-1\ge m\ell^{-18\eta}\ge\ell^{b/2}$ para $\ell$ grande. Todo borde interno usado por el árbol tiene un prefijo desde la raíz de longitud al menos esa. [74, (4)] da en los cortes del óptimo el control $C\ell^{\eta/2}w_r(\lambda)$, que se puede ampliar a $C\ell^\eta w_m(\lambda)$. Se fija un único conjunto de cortes de ese óptimo. En las visitas cerradas, la falta de coincidencias de marcas entre filas y [44, (2)] permiten sustituir cualquier subtramo conservando los cortes. Esto garantiza la optimalidad de todos los subtramos. La pendiente relativa de cada nodo difiere de uno, respecto de $\lambda$, a lo sumo en
$$
 C\ell^\eta m^{2/3}/d\le C\ell^{19\eta-b/3}=o(1).
$$
Así se puede usar el control grueso en todos los nodos. Para el otro signo se toma directamente la partición de duración proporcional, con viabilidad simultánea por [74, (3)].

En el signo superior hay igualdad de valores crudos al partir y la suma de los centros de los hijos es a lo sumo el centro del padre, por concavidad de [56, §1]. En el inferior hay igualdad de centros y el valor crudo del padre domina la suma a ese corte. La parte de signo correspondiente del residuo del padre es en ambos casos a lo sumo la suma de las de los hijos antes de dividir por las escalas. Las dos razones de escala hijo a padre son $2^{-1/3}+o(1)<0.81$ uniformemente, incluyendo las mitades impares. Se sigue [167, (3)].

Si ninguno supera $1.10t$ y uno es $\le t/10$, esa desigualdad fuerza $Z\le0.972t$. De ahí la regla de bifurcación. Al expandir una hoja por vez, la cantidad de hojas es uno más el número de bifurcaciones. Con menos de $p$ hojas, toda rama que llegase a profundidad $h$ llevaría umbral al menos
$$
 10^{-p} B\Lambda^{2/3}(1.10)^{h-p}
          \ge c_p B_0'\Lambda^{2/3}\ell^{24\eta\log(1.10)} .
$$
Como $24\log(1.10)>2$ esto contradice el tope grueso $C'\ell^\eta$ para $\ell$ grande. El entero $p$ puede ser muy grande pero es fijo antes de hacer crecer $\ell$. Se llega a $p$ hojas disjuntas en filas, con residuo de módulo mayor que $B_0'\Lambda^{2/3}$ en cada una.

La malla por argumento requiere $O(1+\ell^\eta(m/d)^{2/3})=O(\ell^{13\eta})$ posiciones. Los centros de la malla tienen pendiente relativa $1+O(\ell^{19\eta-b/3}+d^{-1/3})$, de modo que $w_d(\theta)\ge w_d(\lambda)/2$ para $\ell$ grande. La malla de paso $w_d(\lambda)/4$ cubre todas las elecciones pertinentes. El número de ensayos por raíz es a lo sumo $C\ell^{(26+24\log 2)\eta}\le\ell^{50\eta}$. Se forman todas las listas deterministas de $p$ ensayos con bandas disjuntas. Para cada lista la intersección cuesta $\ell^{-\alpha p}$ en la ley original, sin condicionar por el óptimo, el éxito de [74] ni el árbol. Por ello basta pagar una vez la excepción de [74] y añadir
$$
 \ell^{D+(50\eta-\alpha)p}\le \ell^{-A-1}
$$
por $50\eta<\alpha/2$ y $\alpha p/2>A+D+1$. El mismo ensayo bilateral cubre ambos signos.

## 5. Transferencias

* Para OSBD se encierra la duración nominal y toda versión perturbada entre un intervalo exterior cerrado y otro interior abierto ampliando y retrayendo cada punta en $C_{B_0}\Lambda$. En [61, (1)] se toma $B=2C_{B_0}$ y una ventana de grado algo mayor. La amplitud en crudo es $O_A(\Lambda)=o(s_m(\lambda))$. El argumento conserva el centro nominal y es simultáneo para todos los perfiles y decisiones de extremos de [87, §1].
* Para el libre de Poisson de altura $m\ge\ell^b$, [113, (1)] se usa a $V=m\lambda\ge m$ y $J=1$. En $y=C_{A'}\Lambda^{2/3}$ se tiene $y\le m^{2/3}$ eventualmente. Así las dos colas admiten el costo $C\exp(-c y^{3/2})$ y se absorbe el desplazamiento de una unidad calculado en §1. Para alturas menores sirve la base sin el precio de exigir las visitas.
* Para la referencia con deriva uno se usa (R1) a toda altura en las puntas enteras. Para la cota superior se prolonga una trayectoria hacia las puntas exteriores y para la inferior se prolonga la del intervalo interior. Las oscilaciones en tiempo de longitud uno de la primera y la última fila son $O_A(\sqrt\Lambda)$ simultáneamente por reflexión y unión polinómica, además del costo acotado de la deriva. Este argumento no exige monotonía del máximo browniano en la duración.

Las cotas son simultáneas en una ventana determinista, también para elecciones medibles posteriores de las cajas. Las constantes y el umbral de tamaño pueden depender de los grados fijados y de $A$. La prueba no requiere que esos grados o $A$ crezcan con $\ell$.
