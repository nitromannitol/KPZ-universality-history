# Dispersión de pasos rápidos en todas las cadenas casi óptimas

**13 de diciembre de 2026.** Aplicamos el aumento de umbrales de [111] a listas de ventanas elegidas con una trayectoria. Además de los óptimos libres se admiten todos los presupuestos de déficit, y se cuentan carreras de varias filas consecutivas. Las pérdidas son sólo polilogarítmicas.

## 1. Resultado simultáneo

Sean $P>0$, $0<c<C<\infty$, $r\ge1$ entero y $A>0$ fijos. Consideremos filas de Poisson independientes de tasa uno en una ventana determinista de filas y tiempos de diámetro a lo sumo $\ell^P$ en cada coordenada. Pongamos $D=\sqrt\ell$, $\Lambda=\log(2+\ell)$. Usaremos $K$ para constantes por potencias de $\Lambda$ según esos parámetros. Con probabilidad $1-O_A(\ell^{-A})$ vale simultáneamente la siguiente afirmación.

Tomemos cualquier caja de $m\ge1$ filas consecutivas, con tiempos $s<t$ de duración en $[c m\ell,C m\ell]$. Se admiten ambos lados en cada punta. Sea $L$ el libre de esa caja. Numeremos las filas de $1$ a $m$, y sean
$$
                   s=u_0\le u_1\le\cdots\le u_m=t
$$
cortes compatibles con una cadena de peso $\ge L-b$, $b\ge0$. Compatibilidad significa que cada marca elegida de la fila $i$ tiene tiempo en $[u_{i-1},u_i]$. Se admiten cortes de duración cero. Para todo intervalo de $h$ filas $I\subset[1,m]$ y $a\ge0$, sea
$$
 N_r(I,a)=\#\{i:[i,i+r-1]\subset I,\quad u_{i+r-1}-u_{i-1}\le a^2\}.
$$
Entonces, con $a_*=\max(1,a)$,
$$
    N_r(I,a)\le K\left[
          1+h\left(\frac{a_*^2}{\ell}\right)^r+
                   \left(\frac{h b^{2r}}{\ell^r}\right)^{1/(2r+1)}
                     \right].                                    \tag{1}
$$

El número de posiciones en $I$ donde una cadena omite $r$ filas consecutivas admite la cota (1) con $a=0$. En efecto se le pueden asignar cortes con duración cero en todas las filas omitidas, prolongando las filas visitadas en los huecos. Si no se eligió ninguna marca podemos asignar toda la duración a una sola fila, con costo de hasta $r$ posiciones adicionales en la cuenta. En particular para todo óptimo, incluso elegido con el ambiente, se obtiene
$$
           N_r(I,0)\le K(1+h/\ell^r)                             \tag{2}
$$
y lo mismo para las omisiones. No se está contando la unión de las filas omitidas por óptimos distintos.

## 2. Ventana local y cuenta de tuplas

Usamos la ventana de $3\ell$ de [111, §1]. El exponente $c_0$ de $M$ se podrá fijar suficientemente grande según la geometría de §3, antes de las elecciones siguientes. En (1) de [111] fijamos $c_1$ suficientemente grande. Ahora en $A_w$ se exige que $r$ filas interiores consecutivas tengan duración **total** a lo sumo $w^2$ y que el primer corte de entrada a ellas esté en el tercio central. El déficit local debe ser $\le w$ como antes. Afirmamos que [111, (2) y (4)] valen para este suceso si ponemos
$$
 \begin{split}
   e&=c_0+c_1+5,\qquad J=\lfloor D\Lambda^{-2e}\rfloor,\qquad
          1\le w\le D\Lambda^{-20e(r+1)},\\
          \delta_w&=\Lambda^{8e(r+1)}(w^2/\ell)^r .
 \end{split}                                                       \tag{3}
$$

En efecto, con $l=r+1$, si la primera fila rápida es $i+1$, el argumento de la malla de [111, §2] da
$$
         X_i+Y_{i+l}\ge X-B,\qquad B=\lceil\Lambda^e w\rceil\le J.
$$
Se usa únicamente la fila $i+l$ desde el tiempo de malla hasta el corte que termina la carrera. En [91, §3] se eligen los $2l$ incrementos en $[0,J]$, salvo el último a derecha en $[(l+3)J,(l+4)J]$. El aumento de la suma en $i$ es al menos $(l+3)J$ y supera en $3J$ o más todos los aumentos a la derecha. Como en [111], el índice se recupera y quedan a lo sumo $(1+B)^{2l}$ preimágenes, incluidas las elecciones. La razón de masas es acotada porque el aumento total en cada lado es $O_r(J)$ y se conservan las cotas terminales de [111, §2] al retirar la información de la lista. La ganancia de peso en el máximo es al menos $J$. Sumando en la malla, el factor de comparación es a lo sumo
$$
          C_r(\ell/w^2)\big((1+B)/(1+J)\big)^{2l}
              \le C'_r\Lambda^{6el}(w^2/\ell)^{l-1}
              \le \delta_w .
$$
La prueba de tuplas de [111, §3] no cambia.

Para cualquier caja fija de $m$ filas y duración entre constantes fijas por $m\ell$, partimos el tiempo desde la punta inicial en intervalos de longitud $\ell$ y un posible sobrante final. Tomamos ventanas de tres intervalos completos consecutivos con cada uno de los tres residuos posibles del índice inicial módulo tres, separadamente. En cada familia disjunta hay a lo sumo $C' m$ ventanas. Para un presupuesto $b_*\ge1$ y $w$ como en (3), queremos que ninguna selección de $p$ de esas ventanas admita la tupla de [111, (4)].

Para una familia y $p\le C'm$, la probabilidad de que exista tal selección es a lo sumo
$$
 \binom{\lfloor C'm\rfloor}{p}
       (M^2\delta_w)^p \sum_{j=0}^{\min(p,\lfloor b_*/J\rfloor)}
                              \binom pj m^{2j}
    \le \left(\frac{C'' m M^2\delta_w}{p}\right)^p
                       \exp(C_P\Lambda b_*/J).                  \tag{4}
$$
Aquí $m\le\ell^P$ y usamos $1+\sum_{j=1}^q(pm^2)^j\le(1+pm^2)^q$. Si
$$
               p\ge \Lambda^2 (1+m M^2\delta_w+b_*/J),
$$
la cota es menor que cualquier potencia inversa de $\ell$ para $\ell$ grande. Sumamos sobre $p$, las tres familias y todos los $b_*,w$ que sean potencias de dos de exponentes no negativos dentro de los rangos necesarios. Para $b_*$ basta llegar a $4(1+mD)$ porque usaremos la cota trivial $m$ frente a presupuestos mayores. Así, salvo fallo de potencia arbitraria, toda selección de una de esas familias que tenga la propiedad de [111, (4)] cumple
$$
        p\le K\left(1+m(w^2/\ell)^r+b_*/D\right).               \tag{5}
$$
Este paso admite simultáneamente todas las cajas de una lista determinista de tamaño polinómico. Las ventanas pueden estar en posiciones distintas en cajas distintas. La independencia sólo se usó dentro de cada ensayo de [111, (4)].

## 3. Duraciones atípicas y costo de cubrirlas

Trabajamos en el acierto simultáneo de [90, (2)] y de la cota inferior de ese apartado. Usamos un compacto de pendientes ampliado por constantes fijas que contenga todas las pendientes nominales de las cajas y sus múltiplos por factores entre $1/4$ y $4$. Los argumentos de [90, §2] valen para este compacto. En las bandas cortas se aplica [44, (6a)–(6b)] con el parámetro de tamaño multiplicado por constantes fijas cubriendo el compacto. Para evitar cualquier cambio del umbral de alturas se puede usar como altura de división una constante pequeña por $\ell^{1/20}$. Para alturas mayores el argumento de partición de [90] es idéntico. Las ventanas físicas se pueden ampliar en un grado polinómico y las cotas valen para todo intervalo de tiempos con cualquier convención en las puntas. Pedimos también (1) de [111] en toda fila y subintervalo de las ventanas de tiempo que se usarán, con $c_1$ grande, por redondeo en una malla entera y concentración de Poisson. Todo ello tiene fallo $O_A(\ell^{-A})$.

En un tramo de $j$ filas de pendiente $\theta$ en el compacto, con cortes y peso restringido, sea $\Delta_j$ la diferencia entre el libre de esa caja con las puntas heredadas y dicho peso. En las fronteras internas entre filas se usan tiempos cerrados. En los extremos de la caja original se conserva la exclusión de una marca si corresponde, también en tramos que alcanzan ese extremo por una duración cero. Entonces para tramos disjuntos en filas la suma de sus déficits es a lo sumo $b$. Basta reemplazarlos simultáneamente por los óptimos, dejando las demás filas intactas. La ausencia de marcas simultáneas permite esta operación también en cortes iguales. La estimación de [90, (3)] da ahora en cualquier subtramo de $i\ge j/4$ filas con pendiente efectiva $\theta_i$
$$
    |\sqrt{\theta_i/\theta}-1|^2
        \le C\left(\Lambda^{C_A}(j^{-2/3}+\ell^{-1/30})
                               +\frac{\Delta_j}{j D}\right).      \tag{6}
$$
En efecto la diferencia en el todo entre el peso usado y la cota inferior del libre cuesta a lo sumo el déficit, y en las hasta tres partes se conservan las mismas tangentes superiores. Esto explica también que no se necesita comparabilidad previa en el subtramo.

Fijemos $m_0=\lceil\Lambda^{c_2}\rceil$ con $c_2$ suficientemente grande según (6), de modo que el primer término de la derecha sea $o(\Lambda^{-4})$ para $j\ge m_0$. Si $m\ge m_0$, bisequemos en filas, redondeando a los dos enteros vecinos, mientras $j\ge2m_0$. Si en alguno de los dos hijos se tiene $|\sqrt{\theta_i/\theta}-1|>\Lambda^{-2}$, declaramos malo al padre entero y no lo dividimos. Los demás tramos terminales son buenos, de tamaños entre $m_0$ y $2m_0$. En todos los tramos examinados como padres o terminales la pendiente es comparable con la nominal, pues hasta llegar a ellos se multiplican $O(\Lambda)$ razones con raíces a distancia $\le\Lambda^{-2}$ de uno. Así (6) se aplica en cada padre malo y el conjunto de ellos es disjunto en filas. En particular
$$
        \sum_{\text{terminales malos}} j
                    \le C\Lambda^4 b/D .                         \tag{7}
$$
La suma de sus duraciones es a lo sumo $C'\ell$ por el lado derecho. Todo terminal, bueno o malo, tiene duración al menos $c' m_0\ell>10\ell$ para $\ell$ grande.

Tomemos $c_0$ de §§1–2 tan grande que $M\ge10m_0+10r$ por encima de un umbral. Si $m<m_0$ basta la cota trivial. Los parámetros de (3) y el costo de (5) se fijan después de $c_0$. Ni (6) ni (7) requieren la estimación de tuplas.

## 4. Conteo en una caja de la lista

Probemos primero (1) en las $m$ filas completas para una lista determinista de cajas de tamaño polinómico y pendientes comparables. Podemos suponer $b\le mD$, pues en otro caso el último término domina $m$. Sea $b_*$ la menor potencia de dos mayor o igual a $\max(1,b)$. Elijamos otro diádico entero $w$ en (3) con $w\ge a_*$. Usamos la partición temporal de §2.

Asignemos cada carrera contada a la ventana cuyo tercio central contiene el tiempo de entrada a su primera fila, con desempate fijo en las divisiones. Fuera de la unión de estos tercios sólo se pierden comienzos en los primeros o últimos $3\ell$ de tiempo. Omitimos además todos los comienzos en ventanas que tocan un tramo terminal malo de §3. En total se omiten así
$$
                         \le K(1+b/D)
$$
carreras. En efecto los tiempos de entrada recién descartados caen en terminales malos o en alguno de los terminales buenos inmediatamente vecinos a ellos, o en los dos terminales extremos. Cada terminal bueno tiene a lo sumo $2m_0$ filas. Los malos se cuentan por (7), sus vecinos a lo sumo dos por malo. Aquí usamos que cada terminal dura más que $10\ell$ y que una carrera se cuenta una sola vez por fila inicial.

Para cada ventana de las restantes, los índices de fila alcanzados a lo largo de ella quedan en a lo sumo dos terminales buenos. Como etiqueta en una división temporal interna $z$ tomemos el mayor $i$ con $u_{i-1}\le z$. En la punta inicial de la caja se permite tomar uno y al final $m$. Esta convención monótona da una oferta de filas en la ventana, del primer índice al último, de longitud $\le M$. En efecto no hay marcas en las divisiones deterministas y la convención sólo reparte los posibles saltos instantáneos entre intervalos vecinos. Toda marca elegida en la ventana se encuentra entre esas etiquetas. Las carreras que le asignamos son interiores a la oferta, pues comienzan después del inicio de la ventana y terminan antes del final al ser $w^2=o(\ell)$.

En cada familia disjunta, la suma de los déficits locales de la cadena en sus ofertas es a lo sumo $b$. Se pueden insertar a la vez los libres de esas ofertas, pues se mantienen las etiquetas de frontera y las divisiones no tienen marcas. De ahí que a lo sumo $b/w$ ventanas tengan déficit local mayor que $w$. En las demás con una carrera se cumple $A_w$ en la oferta. Basta restringir los cortes a la ventana para obtener una lista que recoge al menos el peso usado y que conserva las duraciones de la carrera. Para las ventanas así seleccionadas, las restricciones de etiqueta entre ellas se cumplen por monotonía, de modo que vale el requisito $Y_{\mathbf I}\ge L-b_*$ de [111, §3]. Por (5) y la cota determinista de $M$ comienzos por ventana, sumando en las tres familias,
$$
       N_r([1,m],a)\le K\big(1+b_*/D+b_*/w+m(w^2/\ell)^r\big).   \tag{8}
$$
Todos los ensayos probabilísticos de §2 preceden a la elección de las ventanas.

Tomemos el primer diádico entero $w$ mayor o igual a
$$
               w_*=\max\{a_*,(b_*\ell^r/m)^{1/(2r+1)}\}.
$$
Si está fuera del rango de (3), $m(w_*^2/\ell)^r$ domina $m$ salvo un factor polilogarítmico, y usamos la cota trivial. En el otro caso $b_*/D\le b_*/w$ y el término $b_*/w$ es a lo sumo $(m b_*^{2r}/\ell^r)^{1/(2r+1)}$. Con $b<1$ el costo de usar $b_*=1$ se absorbe por $1+m/\ell^r$. Esto demuestra (1) para todas las cajas de la lista en sus filas completas y todos los presupuestos y umbrales reales.

## 5. Todos los extremos y todos los subintervalos

Tomemos cualquier cadena de §1 con sus cortes y un intervalo de $h$ filas. Si $h<m_0$ o $b\ge hD/\Lambda^6$, el lado derecho de (1) permite la cota trivial $h$ ajustando $K$. En otro caso su duración heredada está entre $c h\ell/2$ y $2C h\ell$. Para verlo bajamos desde el todo hasta el intervalo como en [90, §2], conservando uno de los dos subtramos extremos de altura $\lceil3j/4\rceil$ que lo contiene cuando $j>4h$, y luego el intervalo mismo. En cada paso (6) da un desvío en la raíz de la razón de las pendientes $\le C'\Lambda^{-2}$, pues $\Delta_j\le b$ y $j\ge h\ge m_0$. Hay $O(\Lambda)$ pasos y el producto conserva la comparabilidad con margen en todas las etapas. El argumento es simultáneo. La cadena restringida tiene déficit a lo sumo $b$ en la subcaja por reemplazo.

Fijemos una ventana ampliada en una unidad en cada punta temporal y una malla determinista de paso $\ell^{-B}$ con $B>A+3P+10$. Con fallo $O_A(\ell^{-A})$, cada intervalo entre puntos consecutivos de malla tiene a lo sumo una marca en el total de las filas. Por unión el costo es $O(\ell^{P+B}\ell^{2P-2B})$. Podemos extender la ventana con procesos independientes si es preciso. Redondeamos la duración heredada extendiendo a izquierda y derecha hasta los dos puntos de malla vecinos, conservando todos los cortes internos. Se incluyen ahora ambas puntas. El libre aumenta a lo sumo en dos al agregar las dos porciones, incluso si había marcas excluidas en los tiempos anteriores. La misma cadena es compatible con los cortes nuevos y tiene déficit a lo sumo $b+2$. Sólo las carreras que incluyen la primera o la última fila pueden dejar de cumplir su restricción de duración, a lo sumo dos posiciones.

Aplicamos §4 a la lista determinista de todas las parejas de malla y todos los intervalos de filas con razón entre $c\ell/3$ y $3C\ell$. Su cardinal es polinómico y no entra en la elección de $c_2$. La prueba de (5) da fallo de potencia arbitraria antes de la unión. Las condiciones de geometría de §3 ya valen en toda la ventana, sin unir en la lista de malla. El paso de $b+2$ a $b$ se paga como al final de §4. Queda demostrado (1).

En particular para $r=1$ los costos de permitir un déficit $b$ y de pedir duración $\le a^2$ entran por separado como $(h b^2/\ell)^{1/3}$ y $h a_*^2/\ell$. Esta distinción se pierde si se usa la tolerancia $b$ en cada ensayo de (3). Para los óptimos, (2) incluye los intervalos que llegan a cualquier borde de la caja.
