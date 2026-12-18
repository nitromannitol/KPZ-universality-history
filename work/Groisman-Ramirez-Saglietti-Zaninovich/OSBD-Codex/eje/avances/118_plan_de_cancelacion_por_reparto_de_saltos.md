# Programa para la interacción con signo en grupos separados

**13 de diciembre de 2026. Plan de prueba, sin afirmación de resultado.** Se busca [117, (6)] en las escalas de esa nota, con $b=\ell^d$, $d=0.00005$, $M\asymp\ell^{1+\tau}$, $\tau=0.000024$, margen central de proporción fija y dos grupos $A$ (izquierdo) y $B$ (derecho) separados por $8m$, $m\asymp\ell^{0.996}$. Se investiga una potencia pequeña estrictamente adicional. La ganancia que falta para llegar a un resto $O(\ell^{-2+\epsilon})$ es mayor.

## 1. Cambiar la cara izquierda

Se fija un corte $f$ con margen $4m$ a cada grupo. $C$ y $F$ son el perfil libre anterior y el posterior, y $C_A,F_B$ imponen sus grupos. Sea
$$
   \Phi(Y)=\max(Y+F)-\max(Y+F_B).
$$
La interacción de [117] es $\Phi(C)-\Phi(C_A)$. En las puntas relevantes se puede limitar cada costo a $b$ mediante [06] y regularidad. Una perturbación de $C$ de módulo $O(b)$ sólo importa sobre $C+F\ge L-O(b)$. Si varía $\Phi$, se necesitan dos cadenas de ese presupuesto disjuntas en una banda de $m$ filas entre $f$ y $B$, por el mismo intercambio que en [117]. Llamar a esto $\mathcal E_R$. (Sep) y (AC1) dan costo $K b/s_m$.

Se busca amplificar también en presencia de un test $Z$ que exija una cadena de poco déficit con una propiedad de su restricción hasta $f$ y las marcas de esa cara. En el corte separado de la banda derecha, variar la cara posterior en torno a la celda de la testigo de $Z$, eligiendo una de las cadenas separadas lejos de ella. La testigo permanece con el mismo presupuesto. Esto debe dar
$$
      \Pr(\mathcal E_R\cap Z)\le K(b/s_m)\Pr(Z)+O_A(\ell^{-A}).
$$
La formulación con una testigo cualquiera evita condicionar una probabilidad puntual a un máximo adaptativo.

## 2. Sustituir el costo izquierdo por desplazamientos en celdas

En el corredor $K w_M$ del corte $f$ poner celdas de longitud $l$, con $\sqrt l=s_{r_0}\ell^{-0.015}$, $r_0=\lfloor\ell^{0.966}\rfloor$, y dos fajas extremas dentro de cada celda de longitud $u=l\ell^{-0.012}$. Aleatorizar el origen de la malla. Se quiere despreciar una celda activa con un punto relevante en una faja, usando la lista de cortes a tolerancia $O(b)$ y la amplificación de §1.

Aproximar $C-C_A$ en cada celda por $\hat g_j$ truncado en $b$, el costo en las primeras $f-r_0$ filas para salida en el centro de la celda menos $r_0\lambda$. Si falla en un punto activo, la duración en las últimas $r_0$ filas sitúa el corte en ellas a distancia $K w_{r_0}$ de esa estimación. En la parte anterior, dos costos distintos fuerzan por cruce dos cadenas disjuntas en una banda de altura $m$ hacia $A$, de tolerancia $K s_{r_0}$ al completarlas por el libre hasta $f$ y el sufijo común. La probabilidad incondicional buscada es $K s_{r_0}/s_m=K\ell^{-0.01}$. Se multiplica por el precio de §1.

En una celda activa se ensaya (F) de [04, §3] para el perfil $C$, con banda de $r_0$ filas y la celda como ventana. Su fallo implica dos cadenas de tolerancia $K\sqrt l$ disjuntas en la banda corta a izquierda, costo $K\sqrt l/s_{r_0}$. El éxito debe garantizar que las primeras $f-r_0$ filas originales se pueden mantener al cambiar el reparto de saltos de la primera línea entre las fajas. Esto fija **todo el vector** de costos aproximados, aunque sólo se varíe una celda. Hay que exigir el piso al bajar la línea y justificar que no se pierde masa cerca de la frontera de los repartos.

## 3. Integración por partes discreta

Aplicar los desplazamientos de las celdas una por una. Usar en cada celda el cambio de reparto binomial de [08, §4] bajando $\hat g_j$ unidades la altura en el interior. En las fajas la perturbación tiene tamaño intermedio, de modo que basta §2 para el error cuando varía $\Phi$. Para sumar los fallos en las celdas activas usar el control de momentos de sus listas por [01, §2] o [100], sin pagar todo el número de celdas.

Por cambio de variable en la esperanza del término telescópico, se busca obtener el peso de media cero $W_j$ conocido sobre la cara izquierda, de módulo $\le K b/\sqrt u$ salvo excepciones arbitrarias. Reemplazar $\Phi$ con las perturbaciones anteriores por $\Phi(C)$ debería costar $K b\Pr(\mathcal E_R)$ multiplicado por el tamaño de ese peso. Para $\mathbb E[W_j\Phi(C)]$ aproximar $D_B$ por la suma de los costos individuales de radio $\ell^{1/10}$ con una precisión en primera media de potencia pequeña (usar [117, (4)] y la prueba de [20, (6)]). [12, (2)] se aplica con el test $W_j$ reescalado en la cara izquierda, a distancia $m$, con una ganancia del orden $\ell^{-0.29}$ para las medias firmadas. Debe bastar para sumar las $K w_M/l$ celdas. No se deben tomar valores absolutos dentro de esa esperanza.

## 4. Relación con el centro físico

Para trasladar [117, (7)] a la media del bloque canónico de $R\asymp\ell^{1+\alpha}$ en la raíz auxiliar de $M_0=\lceil\ell^{120}\rceil$ filas, $\alpha=0.000020$, usar en la raíz intermedia de $M$ filas el costo de imponer los cortes a ambos lados del bloque por [14, (7)], de orden $q_M/s_M$. La elección se beneficia de $\alpha>2\tau/3$. La suma de los costos individuales se cambia por su versión local a radio $R$ por [20, (6)]. Transferir el puntaje centrado de [10, (7), (11)] a la raíz auxiliar por [12, (2)] con precio relativo $(R/M)^{1/3}$, usando $(\tau-\alpha)/3>10^{-6}$. En la raíz auxiliar usar [21] para la media de cada costo, [22, (8)] sobre incrementos de tamaños superiores a $R$ para llegar a la altura de [23], y [115, (3)] o [67] con [24] para identificar $v$. Verificar todos los márgenes, topes y errores de pendiente antes de inferir una potencia adicional.
