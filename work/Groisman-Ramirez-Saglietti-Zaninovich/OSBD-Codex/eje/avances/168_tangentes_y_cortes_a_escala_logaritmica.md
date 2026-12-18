# Tangentes para toda duración y cortes de trayectorias casi óptimas

**13 de diciembre de 2026.** Aplicamos [167] para refinar la localización de [74, §§1–2]. Incluimos subtramos interiores y déficit de optimalidad. Para una sola fila y tiempos de longitud no acotada por un múltiplo de la duración nominal se necesita un término adicional.

## 1. Las leyes puras

Conservamos el rango, las ventanas y la convención de probabilidad $1-O_A(\ell^{-A})$ de [167, §1]. Usamos las tres leyes puras de [74, §1], visitas completas $K^{\rm raw}$, libre de Poisson y referencia browniana con deriva uno. Escribimos $g_D$ para su forma, $b_D(\theta)$ para cualquier pendiente de apoyo y
$$
       D_{m,\theta}(u,v)=D_m(u,v)-m g_D(\theta)
                                  -b_D(\theta)(v-u-m\theta).
$$
Usamos $\theta\asymp\ell$ con límites fijos, $V=v-u\ge0$, $x=V/(m\theta)$, $\Lambda=\log(2+\ell)$,
$$
       E_m=\sqrt\ell\,(\Lambda^{2/3}m^{1/3}+\Lambda).
$$
Simultáneamente en todos los datos, hay $c_1>0$ y $C_A<\infty$ tales que
$$
       D_{m,\theta}(u,v)
          \le C_A E_m-c_1 m\sqrt\theta\,(\sqrt x-1)^2 .           \tag{1}
$$
Para $x\asymp1$ rige además
$$
     -C_A\Lambda^{2/3}s_m(\theta)-C m\sqrt\theta\,(\sqrt x-1)^2
          \le D_{m,\theta}(u,v) ,
                                                                    \tag{2}
$$
y se puede usar $C_A\Lambda^{2/3}s_m(\theta)$ en lugar de $C_A E_m$ en (1). Se sobreentiende en (1) el valor $-\infty$ de visitas en inviabilidad.

## 2. Estimaciones fuera del rango comparable

Para $x$ en un compacto de $(0,\infty)$ usamos [167, (1)] y [64, (2)] con $H>\nu+1$ como en [74, §1]. La corrección de tangente para la forma $a$ es exacta. Queda $x\notin[1/2,2]$, donde para $m\ge\ell^{1/100}$ sirve (1) de [74] con $\eta=1/1000$. En efecto $\ell^\eta m^{1/3}=o(m)$ y el error se absorbe en una fracción del cuadrado.

Sea $\Lambda\le m<\ell^{1/100}$. Para la referencia se tiene con $V\ge0$, simultáneamente,
$$
     D_m(u,v)\le V+2\sqrt{mV}
          + C_A\Lambda^{2/3}\sqrt V\,m^{-1/6}
          + C_A\Lambda^{2/3}(1+\sqrt m).
                                                                    \tag{3}
$$
Para puntas enteras usamos la cola de [44, §4] empleada en (6c) de esa nota y unión polinómica. Para las reales prolongamos hasta puntas exteriores a costo $O_A(\sqrt\Lambda)$, las raíces de las duraciones varían en una constante y la variación de la forma es $O(1+\sqrt m)$.

Para el libre de Poisson se tiene la misma estimación con el sumando adicional $C m\ell^{31/100}$ hasta $V\le T=\ell^{21/20}\log^2\ell$, por [44, (6c)] y redondeo exterior. En las visitas usamos ese mismo límite superior. Para las tres leyes el error que depende de $V$ en (3) es
$$
                  C_A s_m(\theta)\Lambda^{2/3}\sqrt x .
$$
Al restar la tangente de $a$ se gana $m\sqrt\theta(\sqrt x-1)^2$. La parte con $|\sqrt x-1|$ del error se absorbe en un cuarto del cuadrado más $C'_A\sqrt\theta\,m^{-1/3}\Lambda^{4/3}$, que es $O_A(s_m(\theta)\Lambda^{2/3})$ por $m\ge\Lambda$. Los demás errores en crudo son $o(s_m(\theta))$.

Para $V>T$ en las dos leyes de Poisson se usa el último argumento de [44, §4]. La cuenta máxima es a lo sumo $V+C_A(\sqrt{mV\Lambda}+m\Lambda)$ por las cuentas individuales en todos los intervalos y Cauchy–Schwarz. El error es $o(V/\sqrt\theta)$ y $x\to\infty$ uniformemente, así que se sigue teniendo (1) con la tangente de $a$. En todos los usos del libre para las visitas se sustituye la tangente de $a$ por la de $g$ con costo $o(m\sqrt\theta(1+x))$ por [57, (2)]. Como $x\notin[1/2,2]$ esto sólo disminuye la constante positiva de la penalización.

Por último, para $m<\Lambda$ concatenamos $q=\lceil\Lambda\rceil$ filas al final desde $v$ hasta $v+q\theta$. Ampliamos las ventanas y el grado de altura en las estimaciones ya probadas, con todos los extremos permitidos. La cota (2) permite restar el tramo añadido a costo $O_A(\sqrt\ell\Lambda)$, pues se concatena en un corte fijo y el centro se suma. El término de pérdida de (1) para el total domina el deseado salvo un cambio de constante, ya que
$$
   |\sqrt{V/\theta}-\sqrt m|
     \le|\sqrt{V/\theta+q}-\sqrt{m+q}|+2\sqrt q .
$$
Esto prueba (1) en todos los tamaños.

**Necesidad de un error para duraciones libres.** Incluso para $m=1$, tomando $\theta=\ell$, una ventana de radio $\ell^3$ y una sola fila de Poisson, con probabilidad tendiente a uno el máximo de $D_{1,\ell}$ supera $c_2\sqrt\ell\Lambda$ para algún $c_2>0$. En efecto tomamos intervalos disjuntos de longitud $V=\ell\Lambda/20$. Para una Poisson de media $V$, la probabilidad de valer $j=\lceil V+2V/\sqrt\ell\rceil$ es
$$
     \exp\{-V[(j/V)\log(j/V)-j/V+1]-\tfrac12\log V+O(1)\}
                              =\ell^{-3/5+o(1)}
$$
por Stirling y Taylor. Hay al menos $\ell$ ensayos independientes. El exceso de $j$ respecto de la tangente en esa duración es $(1+o(1))V/\sqrt\ell$ por [57, (2)] o por la fórmula de $a$. La cuenta es viable en las visitas y las puntas deterministas no tienen marcas casi seguramente. Esta observación impide usar para toda duración sólo el término $\sqrt\ell\,\Lambda^{2/3}m^{1/3}$.

## 3. Duración de todo subtramo

En el mismo sentido de probabilidad, consideremos cualquier banda de $n$ filas de una ley pura, con duración $n\theta$ de pendiente efectiva $\theta\asymp\ell$. Sea una trayectoria de peso al menos el óptimo menos $\Delta\ge0$ en crudo. Se entiende una trayectoria admisible con sus cortes entre filas, con tiempos no decrecientes y, en las visitas, al menos una marca por fila. Las puntas de la banda corresponden a los cortes extremos. Si $V_L$ es la duración entre dos cortes separados por $L\ge1$ filas y $d=\Delta/\sqrt\ell$, entonces simultáneamente
$$
        |V_L-\theta L|\le
            C_A\ell\big(\Lambda^{1/3} L^{2/3}
                               +\sqrt{d L}+\Lambda+d\big).        \tag{4}
$$
No se fija la posición del subtramo y se puede elegir $\Delta$ a posteriori.

En efecto toda subtrayectoria entre cortes es óptima salvo a lo sumo $\Delta$, pues se podría sustituir conservando la trayectoria exterior. Para Poisson no se repiten marcas en filas distintas y no hay empates de tiempo entre ellas. Para los brownianos no hay costo de empalme. Tomemos $L\ge C_0(\Lambda+d)$ para una constante grande y bajemos desde la banda total a la de interés. En cada paso desde una banda de $j>L$ filas elegimos una subbanda de $i=\max(L,\lceil j/2\rceil)$ filas que contenga la deseada, conservando todos los cortes. Llamemos $\theta_j$ y $\theta_i$ a sus pendientes efectivas. Si $\theta/2\le\theta_j\le 2\theta$, se aplica (2) al total y (1) a la subbanda y las a lo sumo dos bandas exteriores con la misma tangente en $\theta_j$. Al descartar las otras pérdidas se obtiene
$$
       c_1 i\sqrt{\theta_j}
                   (\sqrt{\theta_i/\theta_j}-1)^2
           \le C_A\sqrt\ell\,(\Lambda^{2/3}j^{1/3}+d).
$$
Así $|\theta_i/\theta_j-1|\le C'_A((\Lambda/i)^{1/3}+\sqrt{d/i})$ para $C_0$ grande. La suma en las alturas sucesivas es a lo sumo $C''_A((\Lambda/L)^{1/3}+\sqrt{d/L})$ por la progresión geométrica con a lo sumo un paso final adicional. La hacemos menor que $1/4$ eligiendo $C_0$, lo cual justifica inductivamente la comparabilidad de todas las pendientes y da (4) por multiplicación.

Si $L<C_0(\Lambda+d)$, se toma una banda mayor que la contenga de altura $\lceil C_0(\Lambda+d)\rceil$ si ésta cabe. Por lo anterior su duración es $O_A(\ell(\Lambda+d))$. Si no cabe se usa la duración total. La monotonía de los cortes da la misma cota para $V_L$, suficiente para concluir.

En particular una trayectoria óptima tiene subtramos de una sola fila de duración $O_A(\ell\Lambda)$. Se puede también prolongar (4) a pares de puntos del recorrido en las filas extremas del subtramo añadiendo ese error en el caso óptimo y $O_A(\ell(\Lambda+d))$ en general, por (4) en las filas extremas. Para OSBD esta última afirmación se aplica directamente al camino de visitas de un sufijo una vez identificada su banda y su déficit, siempre que el sufijo sea no vacío y su pendiente efectiva comparable con $\ell$. Las omisiones iniciales quedan fuera del cálculo. No se ha impuesto a OSBD la obligación de visitar todas las filas.
