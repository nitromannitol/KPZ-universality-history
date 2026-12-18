# Revisión adversarial de [168] · Tangentes y cortes casi óptimos

**13 de diciembre de 2026. Dictamen favorable a (1)–(4) y al ejemplo negativo.** Revisé [168](168_tangentes_y_cortes_a_escala_logaritmica.md), versión 318a4737946d, tomando como entrada [167, (1)](167_desviaciones_logaritmicas_simultaneas.md) para las tres leyes puras. La simultaneidad vale dentro de la ventana de grado fijo con traslación determinista. No encontré ninguna pérdida de potencia ni una hipótesis adicional de independencia. Preciso al final el alcance de la frase sobre OSBD.

## 1. Cambio de centro y alturas grandes

Con $\mu=V/m=\theta x$ y $x$ en un compacto fijo de $(0,\infty)$, se aplica [167] con el intervalo de pendientes efectivas ampliado por los factores de ese compacto. Se tiene $s_m(\mu)=\sqrt x\,s_m(\theta)$. Al pasar de la forma a su tangente se **resta** el defecto. Para $a$ éste es exactamente $Q=m\sqrt\theta(\sqrt x-1)^2$. Para $g$, [64, (2)] da, en todo apoyo, un error $\le C\ell^{-\gamma}(Q+m\sqrt\ell\,\ell^{-2H})$. La parte aditiva es $o(s_m(\theta))$ pues $m^{2/3}\ell^{-2H}=o(1)$ para $H>\nu+1$. Esto prueba las dos cotas con el error menor, incluso si $x$ está arbitrariamente cerca de uno.

Para $x\ge0$ fuera de $[1/2,2]$, vale $(\sqrt x-1)^2\ge(1-2\sqrt2/3)(1+x)$. Así en [74, (1)] el cociente del error por $Q$ es $O(\ell^{1/1000}m^{-2/3})=o(1)$ para $m\ge\ell^{1/100}$. También en ese rango de $x$, la diferencia entre las dos tangentes de $a,g$ es $o(Q)$ para **toda** altura. En efecto por [57, (2)] la diferencia de ordenadas al origen por fila es $o(\sqrt\theta)$ y la de pendientes $o(\theta^{-1/2})$. El costo es $o(m\sqrt\theta+V/\sqrt\theta)$, aun si $V$ crece mucho más que $m\theta$.

## 2. Alturas intermedias y duraciones arbitrarias

En $\Lambda\le m<\ell^{1/100}$ importa el exponente preciso de la pérdida logarítmica. El símbolo $K_{\log}$ del enunciado [44, (6c)] por sí solo no lo determina. Su demostración en [44, §4.1] usa una cola $C\exp(-c h^{3/2})$, que permite $h=C_{A'}\Lambda^{2/3}$ con $A'$ suficiente para la unión polinómica. Se puede verificar la misma escala directamente desde la entrada [167] para la referencia. A puntas deterministas y $V>0$, por escalamiento browniano el residuo tras restar $V+2\sqrt{mV}$ tiene la ley del residuo a duración $m\ell$ multiplicado por $\sqrt{V/(m\ell)}$. Por tanto el error es $\le C_{A'}\Lambda^{2/3}\sqrt V\,m^{-1/6}$ salvo fallo $O_{A'}(\ell^{-A'})$. A $V=0$ la igualdad browniana es exacta.

Se pasa a las puntas enteras de toda la ventana por unión. Para Poisson en $V\le T$ se usa el acoplamiento de [44, §§3 y 4.1] hasta $T+4$, aplicable pues $m\le\lfloor\ell^{1/20}\rfloor$. Se conserva el fallo marginal por pareja entera antes de unir, con costo adicional $Cm\ell^{31/100}$. Para puntas reales la prolongación exterior cambia la duración en a lo sumo dos y su raíz en a lo sumo $\sqrt2$. En el browniano se restan además los dos incrementos extremos con oscilación $O_A(\sqrt\Lambda)$ por reflexión y unión. En Poisson sirve inclusión, aun si un intervalo de duración cero contiene una marca. Resulta (3) con el suplemento indicado para el libre, y la misma mayoración para visitas.

El término dependiente de $V$ se separa usando $\sqrt x\le1+|\sqrt x-1|$. La parte lineal se acota por
$$
 Q/4+C'_A\sqrt\theta\,m^{-1/3}\Lambda^{4/3}.
$$
El segundo término dividido por $s_m(\theta)\Lambda^{2/3}$ es $O_A((\Lambda/m)^{2/3})$. Los otros dos precios divididos por $s_m(\theta)$ son $O_A(\Lambda^{2/3}\ell^{-1/2}m^{1/6})$ y $O(\ell^{-19/100}m^{2/3})$, ambos $o(1)$.

Para $V>T$, el redondeo exterior y Chernoff en intervalos de cada fila dan el error de §2 por Cauchy–Schwarz, también con filas vacías. Dividido por $V/\sqrt\theta$ es a lo sumo
$$
 C_A\left(\sqrt{m\theta\Lambda/V}+m\sqrt\theta\Lambda/V\right)
 =O_A(\ell^{-1/50}\Lambda^{-1/2}+\ell^{-54/100}\Lambda^{-1}).
$$
Aquí $x\to\infty$ uniformemente y la tangente de $a$ vale $V+V/\sqrt\theta+m\sqrt\theta$. Se retiene una fracción fija de $Q$.

## 3. Pocas filas y ejemplo negativo

Para $m<\Lambda$ las alturas $q=\lceil\Lambda\rceil$ y $m+q$ ya están cubiertas. Las puntas adicionales caben en una ampliación determinista polinómica, pues se agregan $O(\ell\Lambda)$ unidades de tiempo. La concatenación da como cota superior el valor centrado del total menos el del tramo añadido, con la misma tangente. El segundo se minora por (2) a $x=1$. La desigualdad de raíces escrita implica
$$
 \left(\sqrt{V/\theta+q}-\sqrt{m+q}\right)^2
 \ge \tfrac12\left(\sqrt{V/\theta}-\sqrt m\right)^2-4q .
$$
Las dos cotas de error y $4q\sqrt\theta$ cuestan $O_A(\sqrt\ell\Lambda)$. No hay circularidad en la ampliación.

Para el ejemplo, $j/V-1=2/\sqrt\ell+O(1/V)$. El término de entropía en Stirling vale $\Lambda/10+o(1)$ y el logaritmo del prefactor es $-(\log\ell+\log\Lambda)/2+O(1)$. Esto da $\ell^{-3/5+o(1)}$. Hay lugar para $\lceil\ell\rceil$ intervalos disjuntos deterministas. La probabilidad de no hallar el valor pedido es a lo sumo $\exp(-\ell^{2/5+o(1)})$. En el acierto, $j$ menos la tangente vale $(1+o(1))\sqrt\ell\Lambda/20$ para ambas leyes de Poisson, pues la ordenada en una fila es $O(\sqrt\ell)$. Sirve por ejemplo $c_2=1/40$. El ejemplo excluye el error menor para toda duración en (1), sin decir que cada sumando de (4) sea óptimo.

## 4. Cortes interiores elegidos con los relojes

Por [44, §2] y [67, §3] se pueden sustituir subtrayectorias con los cortes heredados. Las filas de los tres tramos son disjuntas. Una marca en una punta de un intervalo cerrado sólo pertenece a una fila y no hay marcas simultáneas en filas distintas. Esto incluye cortes iguales y tramos de duración cero. Para la referencia basta la aditividad de los incrementos. Cada tramo heredado tiene déficit a lo sumo $\Delta$ respecto del óptimo entre sus cortes, pues una mejora mayor daría esa mejora en la trayectoria total.

Sea $j$ la altura actual, $i$ la subbanda elegida y $j_1,j_2$ las alturas de los flancos, omitiendo los vacíos. El óptimo de altura $j$ menos $\Delta$ es a lo sumo la suma de los óptimos de esas tres piezas. Se resta el mismo apoyo en $\theta_j$ y se usa (2) con cociente uno en $j$. Las cotas (1) de las piezas no requieren saber aún que $\theta_i$ sea comparable. Sus errores suman $O_A(\sqrt\ell(\Lambda^{2/3}j^{1/3}+\Lambda))$, con $\Lambda\le\Lambda^{2/3}j^{1/3}$ en este paso. Se obtiene así la desigualdad de §3 con un solo $d=\Delta/\sqrt\ell$.

Como $i\ge j/2$, al extraer raíz el error relativo en las raíces de las pendientes es $O_A((\Lambda/i)^{1/3}+\sqrt{d/i})$. Para $C_0$ grande es pequeño y la misma cota rige en las pendientes. Salvo el último paso, las alturas disminuyen por un factor a lo sumo $2/3$. La suma $S$ de los errores relativos está acotada por $C'_A((\Lambda/L)^{1/3}+\sqrt{d/L})$. Si $S\le1/4$, los productos parciales quedan entre $1-S$ y $e^S$. Se justifica la inducción usando desde el inicio un rango de pendientes ampliado por dos. El error final es $O(\theta L S)$.

Para $L<C_0(\Lambda+d)$, la banda contenedora de altura $\lceil C_0(\Lambda+d)\rceil$ cuesta $O_A(\ell(\Lambda+d))$ de duración por el caso anterior. Si excede a $n$, la duración total da lo mismo. La monotonía controla así $V_L$ y también $\theta L$ tiene ese orden. El caso $L=1$ permite mover los dos puntos por las filas extremas. Todos los argumentos son deterministas en el mismo evento, incluso con la posición, los cortes y el déficit elegidos después de observar los procesos.

**Alcance para OSBD.** La última frase se lee para un sufijo no vacío con las hipótesis de §3, en particular pendiente efectiva comparable en la banda que se usa. Si se conserva la columna inicial de la cadena y la primera columna visitada, se puede sustituir el sufijo por cualquier trayectoria de visitas completas en esa banda. La altura inicial se cancela al medir el déficit. La pendiente de la caja original y la del sufijo pueden diferir si se omiten muchas columnas al principio. No se aplica (4) contando esas columnas como visitas.
