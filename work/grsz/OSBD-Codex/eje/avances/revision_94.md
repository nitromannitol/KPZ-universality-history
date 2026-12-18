# Revisión independiente de la minoración por intervalos

**13 de diciembre de 2026. Dictamen favorable** sobre [94, §§1–5](94_minoracion_de_la_perdida_por_intervalos.md), versión de huella SHA-256 que comienza por fddb7dc434c04daf. No encontré una brecha en (1) ni en la deducción de (2). Las cotas de (1) usan una caja determinista, relojes comunes de tasa uno y piso cero en las alturas de visitas y de OSBD. La estimación de esperanza admite toda selección **medible** del perfil, incluso conociendo el ambiente. El argumento da el orden de la media. La abundancia de tramos aprovechables se refiere al ambiente previo al remuestreo. Deducir una frecuencia de omisiones forzadas con alta probabilidad requeriría otro paso.

En §§1–5 rehago las verificaciones. En §2 se puede suprimir el uso de [61, (2)] y en §5 mejorar la multiplicidad a uno. En §§6–7 dejo una prueba adicional del paso a la forma que evita [67, (1)] y la inducción de comparación en ley. Es una propuesta independiente para segunda lectura. El dictamen sobre [94] no depende de ella.

## 1. Leyes y entradas puntuales

Por [59, §§1–2](59_transferencia_osbd.md) un avance de una columna exige recoger una marca de la columna de llegada. El plano realiza todas las cadenas de visitas completas a un sufijo y toda cadena no vacía que termina en $m$ desde el plano tiene precisamente esa forma si contamos desde su primera marca. La columna inicial ficticia sin marca se puede descartar. Las alturas satisfacen en cada realización
$$
                     0\le V\le H_G\le H_F\le L .
$$
La reducción a $H_F$ en la cota inferior vale incluso en la inviabilidad de todas las visitas, con las convenciones indicadas. Para $m=1$ todos los valores son la cuenta de la única fila. En toda la prueba se puede excluir el conjunto nulo de empates temporales y de marcas en las puntas, divisiones y subdivisiones deterministas de los ensayos. Una elección del óptimo plano por orden sobre las sublistas de las marcas ordenadas cronológicamente es medible por finitud.

Verifiqué la entrada superior de [92, (1)](92_cota_de_la_perdida_sin_logaritmos.md). En sus §§2–3, la cota sumada de [91, (3)](91_dos_tableaux_y_el_indice_del_salto.md) se aplica con $h=2,3$, una escala exterior al menos $c\sqrt\ell$ y un umbral polilogarítmico. En el cobro de una omisión aislada, se fija primero la longitud entera $q$ y la cuenta interior. El indicador de vacío y esa cuenta son independientes de los dos tableaux exteriores en la ventana determinista correspondiente. Su ley común en el índice de fila permite sumar en ese índice. El momento de orden cinco pagado en [92, (6)] queda acotado por $C(1+q)^5e^{1-q}$. En los extremos basta [91, (6)] con una o dos filas. Dos reparaciones interiores del §3 de [92] están separadas por más de $D$ unidades en los índices de llegada, pues cada una exige un único salto en su ventana ampliada. Se conservan los tramos de las filas que deben quedar visitadas y los cortes cambian en a lo sumo $D$. El §4 de [92] cobra las restantes por bloques usando [44, (4a)](44_base_de_la_induccion.md) en los cortes ya corregidos. El residuo $C\log^C(2+\ell)(m/\ell^2+1/\ell)$ se absorbe en el orden enunciado. El costo del fallo se controla por la cuenta total de media $m^2\ell$ con potencia de excepción mayor que $4\nu+3$. Este uso de [92] está separado de la minoración.

Para $2\le m\le\sqrt\ell$ alcanza [93, (1)](93_una_omision_forzada_en_tres_filas.md). Rehice la comprobación. A tiempo $T-1$, las diferencias $W_i$ entre libres sucesivos decrecen en ley para $i\ge2$. Omitir la primera fila retira aumentos de entrada en la segunda, y en cada paso la entrada mayor deja una diferencia menor y transmite todos los aumentos de salida del otro sistema. Por la suma telescópica y [91, (1)], $\mathbb E W_m\le4\sqrt\ell$. En [69, (4)](69_bordes_colas_superiores.md) sin invertir, dada la configuración salvo la primera longitud del nivel $m-1$, la masa es constante en todo su intervalo de entrelazamiento. El máximo permitido es la primera longitud final, también con $m=2$. Así $W_m$ es condicionalmente uniforme entre cero y un entero $D_0$ con $\mathbb E D_0=2\mathbb E W_m$. Jensen da probabilidad $\ge(1+8\sqrt\ell)^{-1}$ de empate. Una marca en $m-1$ y ninguna en $m$ en la última unidad dan entonces una ganancia entera sobre toda cadena que termine en $m$. Como $m/\ell\le\ell^{-1/2}$, esto cubre ambas escalas.

## 2. Sufijo escogido, duración y cortes

Ahora $\sqrt\ell\le m\le\ell^\nu$, $\Lambda=\log(2+\ell)$ y la potencia $D$ de excepción puede fijarse desde el inicio mayor que $\nu+3$. En [90, §2](90_costo_de_visitar_todas_las_filas.md), la cota alta es del libre para toda duración y la baja de visitas completas en el abierto para duración comparable. Ambas proceden de [44, (6a)–(6b)] por bandas de hasta $\lfloor\ell^{1/20}\rfloor$ filas, con la misma tangente en cada pieza para la alta y cortes proporcionales para la baja. Son simultáneas en todas las bandas e intervalos antes de escoger la cadena. En particular $e(m)=\Lambda^{C_D}(m^{-2/3}+\ell^{-1/30})=o(1)$ y
$$
           H_F\ge V\ge T+2m\sqrt\ell-C_D m\sqrt\ell\,e(m)
                        \ge T+m\sqrt\ell .
$$
Esto excluye la cadena vacía. [61, (2)](61_bordes_logaritmicos.md) con grado de ventana mayor que $\nu+1$ excluye $h\ge C_D\Lambda$ omisiones iniciales para **cada** óptimo del plano. En efecto su peso sería estrictamente menor que el de las visitas a todas las filas. Al fijar su primera etiqueta, es óptimo de visitas en las $m-h$ filas finales, pues se puede realizar cualquier sustituto en ese sufijo.

**Simplificación.** Para controlar la pendiente basta [90, (2)] con $\theta=\ell$ sobre el sufijo de altura $d=m-h$, descartando la pérdida cuadrática. Su peso es a lo sumo $T+(m+d)\sqrt\ell+C_D d\sqrt\ell\,e(d)$. Por la cota baja anterior y la monotonía de $d e(d)$,
$$
                    h\le C_D(m e(m)+d e(d))=o(m).
$$
En particular $T/(m-h)=(1+o(1))\ell$ sin precisar la localización más fina de [61].

Con cortes heredados, una banda del sufijo admite toda sustitución por visitas en el abierto entre sus cortes exteriores. Las filas adyacentes son disjuntas y las marcas exteriores se conservan. Por eso la cota baja de [90, §2] sirve en cada etapa de su descenso. Al dividir una banda de $j$ filas en hasta tres partes, la suma de los errores es $\le 3 C_D j\sqrt\ell\, e(j)$. Cancelar la tangente en la pendiente actual $\theta$ y conservar la pérdida de una parte de $i\ge j/4$ filas da $|\sqrt{\theta_i/\theta}-1|\le C_D\sqrt{e(j)}$. Hasta cualquier banda de $d\ge M=\lceil\Lambda^{C_1}\rceil$ filas se acumula a lo sumo
$$
       C_D'\Lambda^{C_D/2}(d^{-1/3}+\Lambda\ell^{-1/60})=o(1)
$$
eligiendo $C_1$ grande. El producto de razones se mantiene en el dominio de pendientes de las estimaciones. Esto demuestra las cotas de duración por fila $[\ell/3,3\ell]$ para todos los óptimos citados. Si la etiqueta de la cadena en un intervalo pasa de $a$ a $d$, las $d-a-1$ filas estrictamente interiores, cuando existen, tienen allí toda su duración. En longitud $\le2A\ell$ no pueden ser $M$ o más una vez $M>6A$.

Hay un detalle útil al pasar de cortes entre filas a cortes en tiempo. Para un tramo $[s,s+b]$ se toma la etiqueta inicial de la cadena hasta su primera marca, y luego la de la última marca recogida. Con etiquetas extremas $a,d$ se usan las puntas del tramo y, dentro, la primera llegada a cada etiqueta $a+1,\ldots,d$. Si el prefijo externo es no vacío termina en $a$. Si está vacío el nuevo recorrido puede comenzar en $a$ desde el plano. La cola externa, de existir, empieza en $d$ o $d+1$. Si no existe, $d=m$. Esto incluye el tramo sin marcas seleccionadas, con $a=d$. Por tanto se puede intercalar cualquier cadena que visite de $a$ a $d$ en el tramo, y se conserva el sufijo de la cadena que aportó el exterior.

Para $n=d-a+1\le M+2$ y $u=C_D\Lambda$, el evento de huecos y cuentas se obtiene en toda la caja por malla entera y unión polinómica. Dada **cualquier** partición $t_0=s,\ldots,t_n=s+b$ con $b\ge A\ell$, la fórmula de [44, §3]
$$
                   t'_k=s+(1-nu/b)(t_k-s)+ku
$$
conserva los extremos, garantiza duración $\ge u$ y mueve cada corte en a lo sumo $nu$. Cuentas sobre intervalos cerrados en las filas de la partición original pierden a lo sumo $2C n^2u=o(\sqrt b)$ en total, incluso si varias duraciones eran cero. Las etiquetas son diferentes en lados contiguos y no hay simultaneidades. Las puntas temporales externas son deterministas sin marcas. Esta verificación cubre la reparación aunque $b/n$ salga del régimen de pendientes del **enunciado** de [44, (4a)].

## 3. Conteo de recorridos y de oscilaciones

Con $p=\lfloor m/A\rfloor$ y $A>1$ fijo, para $\ell$ grande se tiene $p\ge m/(2A)$, $m/p\in[A,2A]$ y $b=m\ell/p$. Las listas no decrecientes de $p+1$ etiquetas en $m$ filas son $\binom{m+p}{p+1}\le(CA)^{2p}$. Para cada lista fija $\sum n_j=a_p-a_0+p\le m+p$. Sus libres en tiempos disjuntos son independientes aunque se repitan etiquetas. Para ensayar las listas con $n_j\le M+2$ basta el rango $1\le n\le b$ de [94, (3)].

Comprobé (3) usando la dominación de [91, (1)]. El contador de salida de una fila de la cadena de colas tiene incrementos Poisson de tasa $\lambda$ por reversibilidad de la diferencia, reteniendo las transiciones de cero a cero, y es independiente del estado inicial y reloj de la fila siguiente. Las geométricas iniciales son mutuamente independientes. La salida final puede depender de ellas. Con $\lambda=1+\sqrt{n/b}$ las medias de los dos sumandos son $b+\sqrt{nb}$ y $\sqrt{nb}$. En Cauchy–Schwarz se evalúan las dos transformadas centradas en $x=2\alpha/\sqrt b$. La del Poisson tiene logaritmo $O(\alpha^2)$. Para la otra, $y=(e^x-1)/(\lambda-1)\le C\alpha/\sqrt n\le1/2$ y
$$
       n[-\log(1-y)-x/(\lambda-1)]
         \le C n(y^2+x^2/(\lambda-1))
         \le C'\alpha^2(1+\sqrt{n/b}).
$$
Se pueden fijar $\alpha$ y la constante de (3) antes de tomar $A$. La probabilidad de fallo de (4) para alguna lista es a lo sumo $(CA)^{2p}C'^p(2A)^{-\alpha C_2p}\le e^{-p}$ con $C_2$ numérico.

En el acierto, para la lista efectiva el lado izquierdo de [94, (4)] es al menos $m\sqrt{\ell/b}=p\sqrt{m/p}$. Si $q$ tramos tienen $n_j\ge3$, la cota por Cauchy–Schwarz en [94, §3] y la elección de $A$ dan
$$
                 q\ge\frac{Ap^2}{16(m+p)}\ge p/48.
$$
Se puede usar $c_3=1/48$, luego $B\ge4(2A+1)/c_3$. Quedan a lo sumo $c_3p/4$ tramos con $n_j>B$. En un tramo y fila el supremo de las desviaciones de cuentas sobre todos los subintervalos se acota por dos veces el supremo del módulo del proceso compensado, incluidos sus límites laterales. Doob da probabilidad $\le CB/K^2$ de violación en una de hasta $B$ filas. Fijada la lista, un conjunto prescrito de $r$ tramos así tiene probabilidad $\le(CB/K^2)^r$ de violaciones simultáneas. Con $r=\lceil c_3p/2\rceil$, la unión cuesta a lo sumo $2^p(CA)^{2p}$, absorbible eligiendo $K$ después de $A,B$. Estas uniones son previas a la elección del óptimo y a toda restricción por $\mathcal R$. Como $p\to\infty$ uniformemente, se deduce la suma de probabilidades de $D_{ji}$ en [94, §5].

## 4. Evento local y dos comparaciones con exteriores distintos

Revisé los dos efectos exigidos a [93, §2]. Para una unidad interior de su §3, la condición por cada lado cuesta orden $b^{-1}$ por [70, (4)](70_bordes_orden_exacto.md) con $h=2$, invirtiendo a izquierda tiempo y filas. En esa fórmula, fijar todas las primeras longitudes deja $z_2-z_3$ opciones intermedias en [69, (4)], y la masa es $t^{-3}$ por la esperanza del Vandermonde multiplicado por esa diferencia y el indicador de orden estricto de tres Poisson de media $t$. Los momentos de cuarto orden dan la cota alta $O(t^{-1})$ y tres intervalos separados a escala $\sqrt t$ la baja. Los dos lados y la unidad son independientes. En cada subintervalo que contiene la unidad, la cuenta máxima de los lados y las dos marcas especiales se logran juntas. Todo óptimo allí debe tomar las dos marcas. En la caja entera ello hace incompatibles los ensayos de unidades distintas por el orden de las filas. En el intervalo entre las marcas de los dos cuartos prescritos da una ganancia entera sobre toda cadena que visita la fila intermedia. Se conservan las puntas escogidas.

Bajo el condicionamiento de un lado de longitud $v$, el intervalo diádico $[w,2w]$ orientado desde la unidad paga a lo sumo $Cv/w$ sobre la ley sin condicionar, porque la condición hasta $w$ es necesaria e independiente de esos incrementos. Con el umbral de [93, §4], Doob y el cuarto momento dan $O(K^{-4}(w/v)^{1/2})$, sumable, con el mismo control para el resto inicial de duración en $[1,2)$. La unión de ensayos con oscilaciones controladas cuesta así al menos $c/b$. La superposición en los cuartos extremos preserva la preferencia estricta, y para $J$ fijo el error centrado añadido es $\le\sqrt b$ con probabilidad tendiente a uno. La densidad en [93, §4] está acotada en (2) de esa nota por $\exp(8J(J+C_*))$. Queda $c_J/b$ en la ley original con $C_*$ independiente de $J$.

En [94, §4] fijé primero $j,i$ deterministas. Sobre $D_{ji}$ las filas modificadas están todas en la franja inicial y por ello sus cuentas **anteriores** se controlan en todo subintervalo. Para la cota baja de $H'_F$ se mantiene el exterior anterior. Se pierde a lo sumo $b+BK\sqrt b$ al quitar lo recogido dentro. La partición en tres tercios, con tiempos nulos en el resto, captura ambos cuartos de intensidad adicional y da al menos $b+(2J-3C_*)\sqrt b$ antes de corregir. El §2 en $\mathcal R'$ habilita la concatenación con pérdida $o(\sqrt b)$. Sale [94, (5)].

Para la cota opuesta se mantiene el exterior de un óptimo **nuevo** hipotético que falla una exigencia. Su propia partición tiene a lo sumo $M+2$ filas por $\mathcal R'$. En cada fila inalterada se conservan sus marcas con esa partición en los relojes anteriores. En cada fila alterada que use, con tiempo asignado $x$, la cuenta anterior es al menos $x-K\sqrt b$, aunque los tiempos hayan sido elegidos con ambos ambientes. El peso recogido nuevo es a lo sumo $x+C_*\sqrt b$ más $J\sqrt b$ sólo si recogió una marca en el cuarto favorecido de esa fila. En efecto, si faltó esa marca, el resto del intervalo al quitar el cuarto es un solo intervalo de longitud $\le x$ o el vacío. En la fila intermedia nunca hay prima. Se pierde en total a lo sumo $(J+3(C_*+K))\sqrt b$ al volver, más el costo $o(\sqrt b)$ de recomponer en $\mathcal R$. Esto prueba (6) aunque ambas cadenas hayan elegido sufijos diferentes. La separación de los coeficientes de (5) y (6) antes del error es $J-6C_*-(B+3)K>1$ con la elección de [94]. En particular se forzó la propiedad para **todos** los óptimos nuevos.

## 5. Deshacer el remuestreo y sumar

Para cada par fijo, en un espacio con relojes auxiliares escribo $C'_{ji}$ para el evento local en la terna recién generada. El ambiente modificado tiene marginal original y $C'_{ji}$ es independiente de todo el ambiente anterior. La inclusión probada es
$$
        D_{ji}\cap C'_{ji}\cap\mathcal R'\subset B'_{ji}.
$$
Por lo tanto $\Pr(B_{ji})\ge (c_J/b)\Pr(D_{ji})-O_D(\ell^{-D})$. El error se resta sin condicionar. Remuestrear directamente la terna del índice aleatorio y atribuir al ambiente resultante la marginal original carecería de justificación. Aquí la identidad de marginales se usa antes de sumar en $i$.

En la ley original se fija una sola selección de óptimo. En $B_{ji}$ su etiqueta a mitad de tramo pertenece a $[i,i+2]$, con lo cual la multiplicidad es a lo sumo tres como se afirma. **De hecho es a lo sumo uno.** Si también ocurriera $B_{jk}$ con $i<k$, necesariamente $k=i+1$ o $i+2$. En el primer cuarto, [93, (2)] para la terna de $i$ da en la fila $k$ cuenta $\le b/4+C_*\sqrt b$. Para la terna de $k$ exige $\ge b/4+(J-C_*)\sqrt b$. Esto es imposible por $J>2C_*$.

Entre las dos marcas testigo de cada tramo se visita necesariamente $i+1$ por el carácter de sufijo y el orden de las filas. Al aplicar [93, §2] una vez en cada tramo exitoso se retienen las marcas testigo, así que todas las sustituciones se concatenan en una cadena libre, aun en tramos adyacentes. Cada una gana al menos una marca. En la cadena vacía todos los eventos son falsos. Con la multiplicidad de [94] ya se obtiene
$$
 \mathbb E(L-H_F)\ge \frac{c_Jc_0p}{3b}(1-o(1))-O_D(pm\ell^{-D}),
 \qquad
 \frac p b=\frac{p^2}{m\ell}\ge \frac{m}{4A^2\ell}.
$$
El error relativo es $O_D(\ell^{\nu+1-D})=o(1)$. Dado que $\ell^{-1/2}\le m/\ell$ en este rango, se cierra (1).

Para (2) basta $m=\lfloor\ell^4\rfloor$, con grado fijo cuatro en (1). El primer término de [67, (1)](67_defecto_medio.md) con las visitas completas y $\lambda=\ell$ da
$$
       \left|\mathbb E(L-V)/m-v(\ell)\right|
          \le C\ell^{1/2-\gamma}m^{-2/3}
          =O(\ell^{-13/6-\gamma})=o(\ell^{-1}).
$$
El término de borde dividido por $m$ es $O(\ell^{-9/2})$. Es la única aplicación necesaria de la comparación de medias de [67] en [94].

## 6. Otra prueba de la separación de las formas por abajo

Esta sección y la siguiente dan una verificación alternativa de [94, (2)] a partir de (1) de esa nota. Usan [56, (1)–(2)](56_forma_de_visitas.md), la construcción estacionaria de [67, §2], las cotas cortas de [90, §2] y [91, (1)]. Aquí no se necesita una tasa de comparación en ley. Fijemos
$$
 d=\lfloor\ell^{18}\rfloor,\qquad a=\ell+2\sqrt\ell,\qquad
 \beta=1+\ell^{-1/2},\qquad \mathcal T(x)=\beta x+d\sqrt\ell.
$$
El grado grande es sólo para disponer de holgura en estimaciones de momentos. Sean $L_d(x)$ y $V_d(x)$ el libre y las visitas con piso cero a duración determinista $x$. Probaremos $g(\ell)\le a-c/\ell$.

### 6.1. Efecto de retirar una marca

Para $x\in[d\ell/2,2d\ell]$ escribamos $V=V_d(x)$, $\eta$ para el conjunto de marcas de la caja y
$$
        \Delta_z=V(\eta)-V(\eta\setminus\{z\}),\qquad
        G=\sum_{z\in\eta}\Delta_z^2 .
$$
En el acierto simultáneo de §2 para estas visitas, cada banda de $M$ filas de un óptimo recibe al menos $c M\ell$ de duración. Aquí se aplica el descenso de [90, §2] a las visitas completas empezando con pendiente $x/d$, ampliando los factores fijos de comparabilidad si hace falta. Equivalentemente se usa parámetro $x/d$ y grado $19$. Reforcemos la condición de huecos pidiendo dos marcas interiores en cada intervalo de longitud $u=C_D\Lambda$. Su fallo sigue siendo $O_D(\ell^{-D})$ por malla y Poisson. Elegimos por ejemplo $D=1000$.

Fijemos un óptimo. Si $z$ no fue recogida, $\Delta_z=0$. Para las demás, tomemos $M$ filas consecutivas de la caja que incluyan la suya. Retirada $z$, en la partición anterior de esa banda se pierde una marca. Como queda al menos una en cada intervalo de longitud $u$ en cada fila, la corrección del §2 recupera las visitas sin mover los dos cortes extremos de la banda. Se pierde a lo sumo $1+C M^2u$ respecto del peso inicial. Se concluye que $G\le C\Lambda^C V$ en el acierto. Siempre $G\le|\eta|^3$ por el piso cero y la cota por el número de marcas. Por [91, (1)] con $\lambda=\beta$, $\|V\|_4\le C d\ell$ por las normas del Poisson y las geométricas. En el fallo se usa $\||\eta|\|_{24}\le C d^2\ell$ y Hölder. Por tanto
$$
      \|G\|_4\le C\Lambda^C d\ell+C(d^2\ell)^3\ell^{-D/8}
                       \le C'\Lambda^{C'}d\ell .                 \tag{R1}
$$

Para cualquier función medible $F$ de la configuración acotada por un polinomio de su tamaño,
$$
       \operatorname{Var}(F)\le
       \mathbb E\sum_{z\in\eta}|F(\eta)-F(\eta\setminus\{z\})|^2 .
$$
En efecto se parte la caja en celdas independientes y se revela una a una. En la diferencia de esperanzas condicionales sucesivas se puede restar a $F$ su valor vaciando la celda revelada, pues este último tiene diferencia cero por independencia. La norma cuadrática del incremento de la martingala queda acotada por la de esa resta. Se suman los cuadrados y se refina hasta separar todas las marcas casi seguramente. El paso al límite está dominado por un polinomio de $|\eta|$, porque sólo contribuyen celdas no vacías.

Aplicar la desigualdad a $Y^r$, $Y=V-\mathbb E V$, para $r=1,2,4$, da por expansión y Hölder
$$
 \|Y\|_{2r}^{2r}
       \le (\mathbb E Y^r)^2+
          C_r\big(\|Y\|_{2r}^{2r-2}\|G\|_r+\|G\|_r^r\big).
$$
Para $r=1$ se interpreta el factor de exponente cero como uno. Se usó $\sum_z\Delta_z^{2r}\le G^r$. Como $\mathbb E Y=0$, por inducción y (R1) resulta
$$
             \|V_d(x)-\mathbb E V_d(x)\|_8
                            \le C\Lambda^C\sqrt{d\ell}.          \tag{R2}
$$
El control es uniforme en duraciones deterministas del rango.

### 6.2. Costo de los cortes de una caja arbitrariamente alta

Sea $\theta=A\ell\log\ell/d$ con $A$ una constante grande fija. Afirmo que para todo $x\ge0$ y $\ell$ suficientemente grande
$$
           \mathbb E e^{\theta(V_d(x)-\mathcal T(x))}
                                      \le\ell^{-24}.              \tag{R3}
$$
Por [91, (1)] y el mismo cálculo de transformadas que en §3, para $\lambda=1+\alpha/\sqrt\ell$, $3/4\le\alpha\le5/4$ y $0<s\le c/\sqrt\ell$,
$$
 \mathbb E\exp\{s(L_d(x)-\lambda x-d/(\lambda-1))\}
                        \le \exp\{C s^2(x+d\ell)\}.
$$
En efecto el Poisson centrado paga $O(s^2x)$ en el logaritmo y cada geométrica centrada $O(s^2\ell)$ al evaluar en $2s$. La duración cero se incluye por trivialidad. Para $x<d\ell/2$ tomamos $\alpha=5/4$, y para $x>2d\ell$ tomamos $\alpha=3/4$. En ambos casos $\lambda x+d/(\lambda-1)\le\mathcal T(x)-c'(x+d\ell)/\sqrt\ell$. Esto implica (R3) fuera del intervalo central usando $V_d\le L_d$ y $\theta\sqrt\ell=o(1)$.

Dentro aplicamos (1) de [94] a pendiente $x/d$, con grado $19$, y [91, (1)] con parámetro óptimo. Como $x+2\sqrt{dx}\le \mathcal T(x)$,
$$
               \mathbb E V_d(x)\le\mathcal T(x)-c_0 d/\ell .
$$
Por (R2), exceder $\mathcal T(x)-c_0 d/(2\ell)$ tiene probabilidad $\le C\Lambda^C\ell^{12}/d^4$. En esa excepción usamos Cauchy–Schwarz y la transformada del libre con $\lambda=\beta$, $s=2\theta$. Su logaritmo está acotado por $C\theta^2d\ell=o(1)$. Así el lado izquierdo de (R3) es a lo sumo
$$
           \ell^{-Ac_0/2}+C\Lambda^C\ell^6/d^2 .
$$
Basta elegir $Ac_0/2>25$ porque $\ell^6/d^2=O(\ell^{-30})$.

Para $N$ entero positivo dividamos $Nd$ filas en $N$ bandas de $d$ filas. Dada una cadena completa a duración $Nd\ell$, redondeemos hacia abajo sus tiempos de corte, incluidos el inicial y el final, dando $0=n_0\le\cdots\le n_N=\lfloor Nd\ell\rfloor$. En la banda $i$ la encerramos en $[n_{i-1},n_i+1]$. En caso de inviabilidad global la cota del máximo por el máximo de las sumas de los $V_d$ sigue valiendo por el piso cero. Hay a lo sumo $(C d\ell)^N$ listas de cortes por composiciones débiles. A lista fija los valores son independientes por filas, aun con solapamientos temporales. Sus tangentes suman a lo sumo $Nd a+\beta N$. Por (R3),
$$
  \mathbb E\exp\{\theta(V_{Nd}(Nd\ell)-Nd a-\beta N)\}
                  \le(Cd\ell\,\ell^{-24})^N\le\ell^{-4N}.
$$
Jensen y [56, (2)], haciendo primero $N\to\infty$ para $\ell$ fijo, dan
$$
           g(\ell)\le a+\beta/d-\frac{4\log\ell}{\theta d}
                       \le a-c/\ell .
$$
La altura $Nd$ puede superar cualquier potencia de $\ell$. Las estimaciones de una caja polinómica sólo se aplicaron a las bandas de $d$ filas en (R3).

## 7. Otra prueba de la separación de las formas por arriba

Mantenemos $d=\lfloor\ell^{18}\rfloor$, $t=d\ell$, $a,\beta$ del §6. Para $\lambda>1$ sea $f_\lambda$ el contador Poisson bilateral anclado en cero de tasa $\lambda$, independiente de las filas. Se usa la construcción de [67, §2, (3)]
$$
 X_\lambda=\sup_{s\le t}
       \big\{f_\lambda(s)+L_d((s,t])\big\},\qquad
 \mathbb E X_\lambda=d(\lambda\ell+1/(\lambda-1)).
$$
El supremo se alcanza y $\operatorname{Var}(X_\lambda)\le C d\ell$ cuando $\lambda-1\asymp\ell^{-1/2}$. En efecto a tiempo $t$ se suma al contador una suma de $d$ diferencias geométricas independientes entre sí, de varianza individual $\lambda/(\lambda-1)^2$. Basta la desigualdad triangular para el contador y la suma.

Tomemos $R=d/\ell^2$, $h=\delta\ell^{-7/2}$ con $\delta>0$ pequeña fija. Acoplamos los tres contadores de tasas $\beta-h,\beta,\beta+h$ por superposición y usamos las mismas filas. Si un maximizador de $X_\beta$ tiene $s\ge R$, entonces $X_{\beta+h}-X_\beta$ domina la cuenta agregada en $(0,R]$. Si tiene $s\le-R$, $X_{\beta-h}-X_\beta$ domina la cuenta retirada en $(-R,0]$ por el signo del contador bilateral a tiempos negativos. En los dos casos la cuenta de prueba tiene ley Poisson de media $hR$. Las diferencias tienen medias $\le C d\ell^{3/2}h^2\le hR/4$ por la cancelación del término lineal en $\beta$ y la elección de $\delta$. Por Chebyshev al umbral $hR/2$, la probabilidad de que exista tal maximizador es a lo sumo
$$
                 C/(hR)+C d\ell/(hR)^2\le C'\ell^{12}/d .
$$
En el acierto $0\le X_\beta-L_d((0,t])\le f_\beta(R)+L_d((-R,0])$. El último libre tiene esperanza $\le R+2\sqrt{dR}$ por [91, (1)]. En el fallo el costo está dominado por $X_\beta$ de norma cuadrática $O(d\ell)$. Así
$$
     \mathbb E L_d(t)\ge d a-C\big(R+\sqrt{dR}
                            +d\ell\,(\ell^{12}/d)^{1/2}\big)
                      \ge d a-C'd/\ell .
$$
Acortar en una unidad cuesta a lo sumo $1+2\sqrt d$ en media, por el libre de esa unidad. [92, (1)] a pendiente $(t-1)/d$ con grado $19$ da $\mathbb E V_d(t-1)\ge d a-C''d/\ell$. Para respetar el presupuesto medio de [56, (1)] usemos la duración $\widehat T=\max(t-1,T_d)$, donde $T_d$ es el tiempo de las primeras visitas sucesivas de [56, §2]. Como $\mathbb E e^{T_d/2}=2^d$, el exceso medio sobre $t-1$ es $\le2^{d+1}e^{-(t-1)/2}<1$. Hay viabilidad segura y el peso es al menos $V_d(t-1)$. Por tanto $g(\ell)\ge a-C''/\ell$.

Los dos argumentos auxiliares prueban el orden de $v(\ell)$ a partir de las estimaciones físicas de [92]–[94] sin usar [67, (1)]. Las cotas de una duración escogida se obtuvieron por el conteo de (R3) y la regla admisible de [56]. No se usó la estimación de caja determinista condicionando en una duración resultante de optimizar.
