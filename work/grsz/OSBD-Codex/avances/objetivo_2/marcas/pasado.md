# Una unidad espacial y el pasado de su celda

## 1. Independencia aproximada

Vamos a contar las observaciones de una marca dentro de una ventana, reteniendo la configuración local completa. Una misma unidad puede además registrarse en una fila al atravesarla. El acoplamiento por [celdas del tomo X](../microscopico/muestreo.md) da independencia aproximada en espacio. Necesitaremos una versión con celdas de tiempo para las corrientes.

Tomamos (CU) con constantes uniformes en un compacto interior. Sea $I=(\rho,\rho+\delta]$ en ese compacto. A tiempo cero y en la ley ordinaria ponemos $\omega_i=\eta_i^+-\eta_i^-$ para la masa del sitio $i$ y $Z_C=\sum_{i\in C}\omega_i$ para la de una celda $C$ de $R$ sitios consecutivos. Sea $\mathcal F_u$ el pasado de los relojes hasta el tiempo $u$. Tomamos un test medible $f$ de módulo $\le1$ de los dos perfiles de gradientes en radio entero $n\ge1$ y el número de la unidad en el sitio. Denotamos por $f_{i,k}$ el test trasladado al sitio $i$ para la unidad de número $k$, por $\overline f_I$ su media bajo $\Pi_I$ de [muestreo](../microscopico/muestreo.md), y ponemos
$$
         F_C=\sum_{i\in C}\sum_{k=1}^{\omega_i}
                                      (f_{i,k}-\overline f_I).
$$
Fijemos el entero $b$ suficientemente grande de [límite](../microscopico/limite.md). Para
$$
                 R=n' b^{50m},\qquad
               n'\in\mathbb N,\quad n'\ge n,\qquad
                           \delta\sqrt R\le1
$$
se tiene para $m\ge1$ entero y algún $\beta>0$
$$
              \mathbb E\,\big|\mathbb E(F_C\mid\mathcal F_{-R^{3/2}})\big|
                           \le C\delta R\, b^{-\beta m}.
 \tag{PasadoEspacial}
$$
Más precisamente, sesgando por $Z_C/(\delta R)$ y eligiendo una unidad uniforme de la celda, la ley conjunta de su observación en radio $n$ y del pasado hasta $-R^{3/2}$ dista en variación total a lo sumo $C b^{-\beta m}$ del producto de sus dos marginales en esa ley sesgada. Esta independencia aproximada no incluye la posición exacta de la unidad dentro de la celda.

## 2. Conservar las marginales dadas las dos raíces

Ejecutemos [límite §§1–2](../microscopico/limite.md) para dos copias con el mismo intervalo $I$, la misma celda inicial y el mismo tamaño $n'$ de observación. Podemos tomar $\varepsilon=\delta$ en la condición de [muestreo §3](../microscopico/muestreo.md). La estimación de probabilidad de fallo en la prueba de (UnidadTV) utiliza sólo $\varepsilon\sqrt{R}\le1$, junto con $R_j=n'b^{50m-j}$. En efecto (Admisibles) de [hijas](../microscopico/hijas.md) y (DuracionUnidad) de [intento](../microscopico/intento.md) son uniformes en ese rango. La elección de $m$ a partir de $\varepsilon\sqrt{n'}$ en el enunciado de (UnidadTV) sólo se usa para convertir el fallo en una potencia de esa cantidad. Por tanto aquí hay acierto de las dos observaciones, cada una trasladada a su unidad, salvo costo $C b^{-\beta m}$. Para $m$ acotado se aumenta la constante.

Las dos raíces se sortean independientemente con su ley sesgada. Condicionalmente a los dos pasados iniciales, cada observación obtenida tiene su ley correcta dado **sólo su propio pasado inicial**. En efecto en cada paso el núcleo marginal es el verdadero de (TransicionUnidad) desde su propio dato, incluso cuando la decisión de iniciar el intento usa ambos datos. La esperanza de la prueba final prevista desde cada dato es una martingala respecto de la historia conjunta hasta completar el número acotado de pasos. Por la torre se mantiene la afirmación condicional a las dos raíces. En particular la segunda observación es independiente del pasado inicial de la primera raíz. Acoplándola con la primera sobre ese mismo pasado se tiene la distancia enunciada. Para obtener (PasadoEspacial) ensayamos el producto de $f$ con el signo de la esperanza condicional y multiplicamos por $\delta R$.

El uso de una celda terminal no se puede omitir en este argumento. En cada reinicio se identifican de nuevo las coordenadas de dos descendientes que pueden haber quedado en posiciones distintas, y en ese nuevo marco se empalman las configuraciones.
