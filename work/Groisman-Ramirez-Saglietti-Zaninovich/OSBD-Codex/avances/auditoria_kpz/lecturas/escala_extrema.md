# Recta a precio extremo y control del retraso

Lectura independiente de N259. Santiago, 15 de diciembre de 2026. Los números de línea sin otra referencia pertenecen a N259. Salvo indicación expresa, en toda esta lectura se supone $r=r_*<\infty$, con $v=v(r)=r+\beta$. Los cortes son ordinarios. Al explorar hacia atrás desde el destino físico $-x$, $x$ aumenta en cada avance y se cobra la marca de la fila que se abandona. Sin acceso se mantiene el valor $-\infty$ en las composiciones.

**Dictamen.** Se sostienen (Recta-extrema), (Paso-extremo), (Más-precio), (Retraso) y (Paso-fijo), con las uniformidades indicadas. La prueba de las dos primeras no usa la hipótesis de signo de $r$, (CU) ni una tasa de convergencia al equilibrio. En §4 explicito una versión simultánea de las estimaciones de precios.

## 1. De la recta al equilibrio y a la oscilación espacial

En las líneas 29–45 la aplicación de (Desde-recta) de N031, líneas 5–20, es a un único precio interior $s<r$ y para una coordenada. Su argumento integra el costo de la recta, pasa al límite en promedios temporales por coercividad interior y aplica cancelación y unicidad a igual densidad. La extensión al extremo sólo usa el orden. En el acoplamiento común
$$
 \mathbb E|X_t^r(0)-X_t^s(0)|=r-s,\qquad
 \mathbb E|U_0-\xi_0^s|=r-s .
$$
La primera igualdad usa conservación y traslación de las rectas. La segunda emplea N251, líneas 125–135, con primer momento de $U$ por la hipótesis de esta nota. La desigualdad triangular, $t\to\infty$ primero y luego $s\uparrow r$, dan el límite sin uniformidad interior hasta el extremo.

Desde alturas iniciales $h_i=-ri$, $W_t^x(r)=h_{-x}(t)-rx$. En una ventana de radio $C\sqrt t$ las diferencias son sumas de gradientes centrados, con el signo que corresponde a cada lado. El supremo del error al reemplazar los gradientes por $U$ cuesta en primera norma a lo sumo el número de sitios de la ventana por la media de la discrepancia anterior. El resto usa la ley ergódica de $U$ en ambos lados. Para una sucesión con $S_j/j\to0$, $\max_{j\le n}|S_j|/n\to0$ por separar un prefijo fijo. Los promedios de los módulos de los gradientes centrados son uniformemente integrables por truncar cada sumando al mismo nivel. Esto prueba (Plano). Sólo se obtiene aquí la primera norma de la oscilación.

## 2. Replicación de celdas y control del techo

Para $l=\lfloor\sqrt t\rfloor$ la prolongación de las líneas 49–64 añade al inicio de la exploración una losa independiente donde el alcance desde cero es $\mathrm{Pois}(2l)$. El evento de alcanzar los $l$ inicios es común a todas las consultas de la celda y tiene probabilidad acotada inferiormente. Pueden usarse caminos diferentes para llegar a cada uno. La corrección de precio y tiempo es a lo sumo $(|r|+2|v|)l$. El signo positivo de (Recta), N017 líneas 55–83, permite centrar en $(t+2l)v$ porque la media es menor o igual por superaditividad. A escala $\sqrt t$ se obtiene la cola de la línea 64. Para integrar el momento de parámetro $\lambda$ fijo se divide en $z\le\sqrt t$ y $z>\sqrt t$, eligiendo $t$ grande para que en la segunda región $c'\sqrt t>2\lambda$. No se paga un factor $l$.

En las líneas 67–81 hay una única cota de confinamiento para todas las conexiones de extremos prescritos. La punta rápida desde $l$ domina la posición a toda edad. En el otro sentido se parte del extremo final izquierdo $\lfloor t-A\sqrt t\rfloor$, y se resta su alcance al recorrer el intervalo al revés. Esto da una cota inferior simultánea por orden en la fila de partida. Cada alcance tiene marginal de proceso de Poisson de tasa uno por exploración de incrementos frescos. No se necesita independencia entre ambos. El máximo del módulo de cada proceso centrado tiene segunda norma a lo sumo $2\sqrt t$. Los redondeos caben en el margen de $R-A-2$. La restricción al tubo es comprobable con los relojes del tubo y, si se incluyen los dos sitios de cada salto, una fila adicional por lado.

Si hubiera una ganancia de $\epsilon\sqrt t$ con probabilidad separada de cero, se fija primero una subsucesión y luego $R$ suficientemente grande para conservar un piso $p>0$ en un tubo. Las traslaciones enteras separadas en $\lceil(2R+4)\sqrt t\rceil$ dejan regiones de espacio y tiempo disjuntas. Incluso si una fila física se consulta a horas distintas en tubos diferentes, la independencia es la de las restricciones de los relojes a conjuntos disjuntos. A $m$ fijo, todos los inicios quedan en una ventana de radio $C_{m,R}\sqrt t$, y (Plano) lleva cualquier éxito de las copias a una ganancia de $\epsilon\sqrt t/2$ desde cero, salvo probabilidad $o(1)$. Se toma el límite en $t$ y después $m\to\infty$. Para $Y_t=(W_t^0(r)-vt)/\sqrt t$, (Recta) da $\mathrm{Var}(Y_t)\le C_r$ y $\mathbb E Y_t\le0$. La desigualdad unilateral da
$$
 \mathbb P(Y_t>\epsilon/2)\le
        C_r/(C_r+\epsilon^2/4)<1.
$$
La contradicción demuestra (Sin-ganancia). Para (Exceso-extremo) basta la integrabilidad uniforme por (Techo-extremo) a parámetro doble, asignando parte positiva cero al máximo vacío.

## 3. Entropía y centro de la recta

En las líneas 84–114 se fija $t\ge4$ y sólo después se hace crecer $N$. Para el óptimo a la última fila de la exploración inversa, la probabilidad de $k_N<-N$ tiende a cero porque el alcance tiene media $Nt$ y el defecto requerido es de orden $Nl$. El exceso total dividido por $N\sqrt t$ es
$$
 \sqrt t \left(\frac{F_{Nt}}{Nt}-\beta+
           r\left(\frac{M_{Nt}}{Nt}-1\right)\right)=o_{\mathbb P}(1)
$$
por N251, líneas 17–26, con $M$ el alcance en la notación de N259. No se necesita una velocidad de ese límite al variar $t$.

Para una lista determinista, tomamos la punta rápida desde el extremo superior de inicio en cada losa. El error de usar $\lfloor(j+1)t\rfloor-\lfloor jt\rfloor$ en lugar de $t$ es menor que uno. La parte positiva de cada incremento se acota por $3+(P-t)^+/l$, $P\sim\mathrm{Pois}(t)$, y su exponencial de parámetro uno tiene media a lo sumo
$$
 e^3(1+\exp[t(e^{1/l}-1-1/l)])\le C
$$
uniformemente porque $l\ge\sqrt t/2$. El conteo de listas con $qN\le V<(q+1)N$ está acotado por $2^N\binom{(q+2)N}{N}$. Con $k_N\ge-N$ se tiene $V\le N+2\sum_j(\Delta k_j)^+$. La unión sobre listas del intervalo de $q$ cuesta a lo sumo $[2e(q+2)C e^{-(q-1)/2}]^N$. La suma desde $Q$ fijo grande decae exponencialmente en $N$. Se puede tomar $Q$ entero independiente de $t$.

Con $V\le QN$ los saltos mayores que $H$ en módulo son a lo sumo $QN/H$. Para los demás, al trasladar el inicio de celda al cero, el extremo difiere de $t$ en a lo sumo $(H+1)l+1$. Las dos clases son deterministas a lista fija. Se aplican (Exceso-extremo) y (Techo-extremo) a los máximos correspondientes, independizando sólo losas de esa lista. Con el costo $C_Q^N$ de las listas, la base de la línea 105 se hace menor que uno fijando primero $\lambda$, después $H$ y por último el umbral de $t$. La estimación se aplica a los caminos seleccionados después de ver los relojes porque se unió previamente sobre todas las listas.

Con $\delta=\epsilon/10$ la fracción de losas del óptimo con $Z_j<-\epsilon\sqrt t$ es a lo sumo $1/5$. La fracción con $|\Delta k|>4Q$ es a lo sumo $1/4$. Por la unión sobre listas y subconjuntos de losas, a cada $t$ fijo suficientemente grande el evento de tener al menos $N/2$ éxitos cuesta a lo sumo $(2C_Q\sqrt{p_t})^N$. Su probabilidad tiende a uno al crecer $N$. Esto da $p_t\ge(2C_Q)^{-2}$, con ventana $4Q+3$, ambos independientes de $\epsilon$. Por la cota de confinamiento se elige un único $A$ mayor y se conserva la mitad del piso. Así se prueba (Paso-extremo) sin condicionar los ensayos locales en la optimalidad.

En las líneas 116–133 se repite la replicación con éxito de pérdida a lo sumo $\epsilon\sqrt t$. Así $\mathbb P(Y_t<-2\epsilon)\to0$ a $\epsilon>0$ fijo. Una media tendiente a menos infinito obligaría a la probabilidad contraria por la varianza acotada. Luego $Y_t$ tiene segunda norma acotada, $\mathbb E Y_t^-\to0$ y $\mathbb E Y_t^+\le\mathbb E Y_t^-\to0$. Las normas mayores se siguen de (Recta) centrada en la esperanza. En una ventana de radio $C\sqrt t$ hay un número acotado de celdas para el techo. Para el piso, en duración $(2C+3)\sqrt t$ el alcance desde la izquierda permite llegar desde cualquier inicio al mismo sitio $\lceil C\sqrt t\rceil$ por orden, salvo error exponencial en $\sqrt t$. La conexión cuesta $O_C(\sqrt t)$, y en el fallo basta el premio no negativo por permanencia. Esto da cotas de todas las normas fijas para el módulo del máximo normalizado de los errores. La primera norma tiende a cero por (Plano), y se interpola.

En la entrada promediada, Jensen da el piso puntual por la recta, y la media es $vt$ por invariancia y flujo. La oscilación se controla en primera norma por el máximo de las sumas espaciales de $U$ centradas en el corte final, aplicando Jensen condicional. N029, líneas 5–34, da el techo puntual por (Masa) con $j=v$. Para el máximo por celda se concatena la losa inicial del §2 antes de integrar la entrada. La altura inicial media en el segundo destino físico $-x$ es $rx$ con ancla cero, corrección de módulo a lo sumo $|r|l$. La independencia de la losa añadida y el mismo momento exponencial dan el techo común. Este paso no eleva los momentos del perfil $U$.

## 4. Precios simultáneos y todos los óptimos

El orden de las líneas 150–155 exige replicar hacia **valores negativos de $x$**. Entonces el segundo destino físico está a la derecha del primero y la diferencia de alturas, en ese orden de resta, es creciente en el precio. La corrección de las anclas al pasar de $r$ a $a=r+\delta$ resta exactamente $\delta|x|$. Esto verifica el signo. El primer éxito se elige antes de introducir $\delta$. A índice $K=k$ los máximos de las rectas pueden estar sesgados por la selección. El pago por Hölder de la línea 157 es válido porque se usa el momento incondicional de orden $2p$ sobre la celda trasladada en forma determinista y el piso de probabilidad de éxito es común a toda tolerancia.

La misma prueba da una versión simultánea en la ventana de la línea 15. Para $C$ fijo, con $M_t^x$ el alcance desde $x$, hay variables $L_t,J_t\ge0$ comunes a todos los $|x|\le C\sqrt t$ y $\delta\ge0$, tales que para todo $p<\infty$
$$
 \|L_t\|_p\longrightarrow0,\qquad
 \limsup_{t\to\infty}\|J_t\|_p<\infty,
$$
y simultáneamente
$$
 \begin{aligned}
 |W_t^x(r+\delta)-t(v+\delta)|&\le (L_t+\delta J_t)\sqrt t,\\
 |M_t^x-t|&\le J_t\sqrt t,\\
 0\le M_t^x-m_t^x(r+\delta)&\le
             2(J_t+L_t/\delta)\sqrt t \qquad(\delta>0).
 \end{aligned}
 \tag{Ventana-precios}
$$
Aquí $m_t^x$ recorre todos los avances óptimos. Para construir las variables, se hace bajar $\epsilon_t$ por escalones deterministas conservando (Paso-extremo) en las versiones confinadas con $A,p_0$ fijos. Se traslada el primer ensayo suficientemente a la izquierda de toda la ventana y los siguientes a distancia $\lceil(2A+4)\sqrt t\rceil$ entre sí. En la primera copia exitosa hay un inicio $y$ a la izquierda de todos los $x$ de la ventana, con $|x-y|\le C_{A,C}(1+K)\sqrt t$ y una conexión de pérdida a lo sumo $\epsilon_t\sqrt t$ al precio $r$. Sus avances difieren de $t$ en a lo sumo $(A+1)\sqrt t$. Por orden de los gradientes,
$$
 W_t^x(r+\delta)-W_t^y(r+\delta)
 \ \ge\ W_t^x(r)-W_t^y(r)-\delta(x-y).
$$
Se usa además el techo $W_t^x(r+\delta)\le W_t^x(r)+\delta M_t^x$. Para $L_t$ basta sumar $\epsilon_t$, el máximo de los errores absolutos normalizados a precio $r$ en la ventana y el correspondiente en la celda exitosa. Para esta última contribución si $R_{k,t}$ es el máximo normalizado en la celda $k$, entonces
$$
 \|R_{K,t}\|_p\le
 \sum_{k\ge1}\|R_{k,t}\|_{2p}\mathbb P(K=k)^{1/(2p)}=o(1).
$$
La cota geométrica del índice es uniforme y la norma de cada celda determinista no depende de $k$. Para $J_t$ basta un múltiplo fijo de $1+K$ más el máximo de $|M_t^x-t|/\sqrt t$ en la ventana. Este último se controla por los alcances de las dos puntas iniciales extremas más el diámetro normalizado, usando orden de las posiciones finales. La última desigualdad de (Ventana-precios) se obtiene de
$$
 \delta(M_t^x-m_t^x(r+\delta))
 \le W_t^x(r)+\delta M_t^x-W_t^x(r+\delta)
$$
para cada óptimo. Las estimaciones son trayectoria a trayectoria y los supremos de precios se pueden tomar sobre los tramos lineales de máximos finitos en cada cono.

Para el retraso con $\delta\ge\delta_0>0$ se pueden colocar los supremos dentro de la norma. En el exceso de altura se conserva la dependencia lineal en $\delta$ de (Ventana-precios). Para (Paso-fijo) se toma $\delta_t\downarrow0$ tan lentamente que $\|L_t\|_p=o(\delta_t)$ para todos los órdenes enteros por una única diagonal. A esa tasa las conclusiones son válidas para toda la ventana. La pérdida al volver de $r+\delta_t$ a $r$ queda acotada en valor absoluto por
$$
 \big|W_t^x(r+\delta_t)-t(v+\delta_t)\big|
                  +\delta_t|m_t^x(r+\delta_t)-t|.
$$
Finalmente, el confinamiento a toda edad se controla primero para un radio de extremo final $h\sqrt t$ determinista, con la punta directa desde la derecha y la punta inversa desde $\lfloor t-h\sqrt t\rfloor$. La probabilidad de escapar del tubo de radio $(2h+C+3)\sqrt t$ tiene la cota de los extremos finales más las dos cotas maximales de Poisson a umbral $h\sqrt t$. Se pueden usar momentos de cualquier orden en la desigualdad maximal. Esto da todas las colas polinomiales sin condicionar en un extremo elegido por el camino. En particular no hay afirmación de (Retraso) para el precio exacto $r$.

## 5. El contacto de las dos puntas

Como aplicación de la versión en ventana, se puede conservar la escala $o(\sqrt t)$ en un condicionamiento singular que aparece en la pérdida de la última fila. Trabajemos en la pared de N255, líneas 43–53, a tasa uno. Su posición es $C_t$ y la mayor posición física accesible desde la semilla es $Y_t\ge C_t$. La diferencia $R_t=Y_t-C_t$ sube a tasa uno por la primera marca ordinaria en la fila siguiente y baja a tasa uno en los saltos de pared cuando es positiva. En cero un salto de pared mueve ambas puntas y la deja en cero. Es la caminata simétrica reflejada de N255, línea 73, ahora a tasa uno. Cada contacto fuerza el paso por una única fila de todos los caminos desde la semilla que continúan siendo viables en la pared.

En la lectura inversa de N256, líneas 32–46, $R_t=0$ para el destino físico $a$ equivale a
$$
 I_a=\mathbf1_{\{B^{a+1}(t)>B^a(t)\}}=1.
$$
En efecto, el origen $B^a(t)$ puede alcanzar $a+1$ precisamente cuando los dos orígenes mínimos coinciden. Para verificar la accesibilidad sólo se necesita la punta rápida. La punta rápida ordinaria desde $B^a(t)$ se mantiene por encima de la pared por inducción en los saltos de ésta y coincide con $Y$ tras renumerar. Los relojes empleados por encima de la punta de la exploración inversa son los ordinarios, también para la fila $a+1$.

Pongamos $p(t)=\mathbb P(R_t=0)$. La diferencia de las dos puntas inversas es una caminata simétrica de tasa total dos, iniciada en uno y absorbida en cero. Por reflexión,
$$
 p(t)=\mathbb P(S_t=0)+\mathbb P(S_t=1)
      \sim 1/\sqrt{\pi t},
$$
donde $S$ es la caminata sin absorción desde cero. El equivalente se obtiene integrando la probabilidad central binomial de la paridad correspondiente en el número de pasos $\mathrm{Pois}(2t)$ y usando Stirling.

Para $a<b$ se tiene $\mathbb E I_a I_b\le p(t)^2$. Para verlo, a edad $u$ en cada una de las dos brechas se evalúa la probabilidad de sobrevivir la duración $t-u$ desde su distancia actual. Cada proceso es una martingala acotada en los relojes comunes, pues las posiciones futuras de una pareja siguen las mismas reglas aunque se hayan encontrado con miembros de la otra. La función de la brecha es creciente por orden de las caminatas acopladas. Antes de que se anule alguno de los factores, una marca común sólo puede ser la de las dos puntas interiores ya coincidentes y causa cambios opuestos en las dos brechas. El producto es por tanto una supermartingala por la fórmula del producto con saltos. Para $n=\lceil\sqrt t\rceil$ se sigue
$$
 \mathbb E\left(\sum_{a=0}^{n-1} I_a\right)^2
        \le n p(t)+n(n-1)p(t)^2=O(1).
$$

Sea $V_t^a$ el exceso centrado de la entrada promediada en el destino físico $a$ de N259, líneas 128–133. Por traslación y Cauchy–Schwarz,
$$
 \mathbb E(|V_t^0|I_0)
 \ \le\ \frac1n
       \left\|\max_{0\le a<n}|V_t^a|\right\|_2
       \left\|\sum_{a=0}^{n-1}I_a\right\|_2=o(1).
$$
Aplicar el mismo argumento a $|V_t^a|^p$ da $\|V_t^0\mid I_0=1\|_p=o(\sqrt t)$, donde se entiende la norma bajo la ley condicional. Vale asimismo para la recta determinista por (Recta-extrema).

En la representación de pared, $A_t^\circ$ es el premio de la semilla al borde, con ley $F_t$. Sea $\bar D_t$ la esperanza sobre la entrada de $Z_t-A_t^\circ$ a relojes fijos. Reanclar a la fila mínima suma la altura inicial media $r C_t$ al volver al destino físico con ancla allí. Se tiene por tanto
$$
 \mathbb E\big[(vt-r C_t-A_t^\circ)\mathbf1_{\{R_t=0\}}\big]
  =\mathbb E\big[\bar D_t\,\mathbf1_{\{R_t=0\}}\big]+o(1).
$$
Esto controla el error de centrar por la recta en los contactos, incluso a pesar de su probabilidad de orden $t^{-1/2}$. La parte del déficit de la semilla en el segundo miembro sigue sin estimar por ese procedimiento.

## 6. Reducción de la pérdida a una excursión

Hay un criterio exacto que utiliza las visitas al borde. Escribamos $q=\beta-1$, $q_t=\mathbb E(U_0^t)^-$ y $\mathcal D(t)=\beta t-\mathbb E F_t$. Por N251, líneas 45–56, $\mathcal D(t)=\int_0^t(q-q_s)\,ds$. Cuando $R=0$, sólo la fila del borde es accesible desde la semilla. Reanclando en ese valor, las demás alturas son $-\infty$. Por composición se puede reiniciar con la semilla sola, o con el representante de gradientes todo infinito. Las diferencias formales entre dos filas inaccesibles en una realización continuada podrían haber evolucionado. Se descartan al reiniciar porque no afectan a los premios posteriores ni a la deuda de la primera coordenada. Esta última es cero mientras la fila siguiente sea inaccesible, y al ser alcanzada se obtiene de la diferencia de las dos alturas finitas. Sea $S(u)$ la probabilidad de que una excursión de $R$ recién iniciada en uno no haya vuelto a cero tras $u$. Sea $h(u)$ la media de la deuda en la primera coordenada del perfil de semilla en esa excursión, multiplicada **dentro de la esperanza** por el indicador de que no ha vuelto. En el representante reiniciado, al comenzar la excursión el primer gradiente es $-1$ y los demás son infinitos, pues la primera fila vecina acaba de recibir una marca ordinaria desde el borde. El reloj de salidas desde cero tiene intensidad uno durante los contactos.

Por compensación de esas salidas y la propiedad fuerte de Markov tras la marca de salida,
$$
 1=p(t)+(p*S)(t),\qquad q_t=(p*h)(t),
$$
con convolución en el tiempo positivo. La primera igualdad descompone según la última salida aún sin retorno. Para la segunda se usa que la deuda es cero en un contacto y a tiempo ordinario la media en la pared es $q_t$ por la representación inversa del semieje. Esto se puede verificar directamente derivando la media del premio por compensación de los saltos de pared y (Última). También basta esa igualdad casi en todas partes. Los dos miembros son continuos a tiempos fijos por ausencia de marcas deterministas y dominación local por el conteo en el cono.

Con $d(t)=q-q_t$ se obtiene por asociatividad
$$
 b(t):=q+\int_0^t(qS(u)-h(u))\,du=d(t)+(S*d)(t),\qquad
 \mathcal D(t)=(p*b)(t).
$$
En efecto $d=qp+p*(qS-h)$, y $p+S*p$ es la función constante uno. La supervivencia $S$ es la de la caminata simétrica desde uno hasta cero, de modo que $S=p\asymp (1+t)^{-1/2}$. Al ser $d$ no negativa y no creciente, para $t\ge1$
$$
 c\,\mathcal D(t)/\sqrt t\ \le\ b(t)\
       \le C\,\mathcal D(t)/\sqrt t .
 \tag{Excursión}
$$
Para la cota inferior se usa $S(t-s)\ge S(t)$. Para la superior se separa la convolución en $s\le t/2$ y $s>t/2$, usando respectivamente $S(t-s)\le C/\sqrt t$ y $d(s)\le2\mathcal D(t)/t$. Así la pérdida es $o(\sqrt t)$ si y sólo si $b(t)\to0$. Si $b$ tiene límite finito $\ell$, la segunda convolución da $\mathcal D(t)/\sqrt t\to 2\ell/\sqrt\pi$ por integración de $p$ y separación de un intervalo final acotado.

El signo de $qS(u)-h(u)$ no se deduce del orden desde todo infinito. La ley de la excursión se está restringiendo por la ausencia de retorno. Falta controlar la integral de ese término. Esta reducción y el control en los contactos no cierran la estimación de la línea 181. Tampoco proporcionan evidencia deductiva sobre el signo o la finitud de $r_*$.

## 7. Cortes comprobados

Fechas locales en Santiago y SHA-256 contrastados directamente con los archivos. La referencia N173, líneas 9 y 198–204, da la afinidad empleada para todos los precios $a\ge r$ bajo la hipótesis de esta nota. N019, líneas 10–28, justifica el flujo, el orden y la realización en el pasado usados en los cortes de equilibrio.

| Archivo | Fecha y huso | SHA-256 |
|---|---|---|
| [N017](../prueba/01_modelo.md) | 2026-12-14 18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N019](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N029](../prueba/04_listas.md) | 2026-12-14 18:50:29-03:00 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| [N031](../prueba/07_encaje.md) | 2026-12-14 18:56:41-03:00 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [N173](../prueba/06_velocidad.md) | 2026-12-14 23:10:56-03:00 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 01:37:38-03:00 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| [N255](../alternativas/pulso.md) | 2026-12-15 01:49:24-03:00 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| [N256](../alternativas/tasa_uno.md) | 2026-12-15 01:55:19-03:00 | `2322ab6cc3a5aa54e2db3c41428f7702f7af8c6549e577586ff97513cd3bad3d` |
| [N259](../alternativas/escala_extrema.md) | 2026-12-15 02:09:53-03:00 | `e4f6f24350e868b4e5d7df3865291b09a366706496853f671d613b2674d5ae88` |
