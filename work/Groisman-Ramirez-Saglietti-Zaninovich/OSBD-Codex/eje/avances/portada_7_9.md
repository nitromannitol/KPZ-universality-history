# OSBD cerca del eje hasta el exponente 7/9

**Manuscrito de trabajo · 13 de diciembre de 2026.** Demostración local al proyecto con las entradas de límite del libre indicadas en §4. Las pruebas de los lemas están incorporadas como capítulos numerados [01]–[08]. Las claves sin cero inicial identifican las [notas de referencia](../MAPA_EJE.md). Se conservan las etiquetas locales de las fórmulas dentro de cada capítulo.

## 1. Resultado

Un reloj de Poisson independiente de tasa uno en cada fila $i$ cambia $h_i$ en una marca a $1+\max(h_i,h_{i-1})$, con el vecino ausente a altura $-\infty$. La semilla $S=(0,-\infty,\ldots)$ y el plano $F=(0,0,\ldots)$ encierran la clase de perfiles $S\le G\le F$. El libre $L$ maximiza el número de marcas de tiempos estrictamente crecientes y filas no decrecientes. El acoplamiento usa siempre los mismos relojes. Fijamos
$$
 s_*=\frac{9\sqrt3}{4\pi}-\frac23,\qquad
 \kappa=\big((1+\sqrt5)/2+s_*\big)^{-1},\qquad
 b_P=2\kappa-\kappa^2(s_*+1/6+3/(2\sqrt5)).
$$
Para $V$ unidades de tiempo y $M$ filas contadas ambas extremas sean
$$
 \lambda=V/M,\qquad v(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2},
 \qquad c(V,M)=V+2\sqrt{VM}-M v(\lambda).
$$

**Teorema 1. Comparación simultánea.** Sean $P,A,\epsilon>0$ fijos, $0<c<C<\infty$. En una ventana determinista de filas y tiempos de tamaño a lo sumo $\ell^P$, con probabilidad $\ge1-O_A(\ell^{-A})$, en todos los rectángulos de filas consecutivas y tiempos $[u,u+V)$ con $c\ell\le V/M\le C\ell$, y para todos los perfiles trasladados a su inicio,
$$
 |L-B^{G,{\rm raw}}-M v(V/M)|
 \le C_{P,A,\epsilon,c,C}\ell^\epsilon
        \left(1+\sqrt{M/\ell}+M\ell^{-11/6}\right).                 \tag{T1}
$$
$B^{G,{\rm raw}}$ es la altura antes del tiempo final en la última fila, reiniciando inmediatamente antes del tiempo inicial. Los dos signos se obtienen por argumentos distintos. Al reflejar tiempo y filas se cuentan salidas marcadas en intervalos $(u,u+V]$ como en [M, §§2.2–2.4]. El costo de pedir al menos una marca en **todas** las filas también satisface (T1) en esa orientación. El defecto del plano permite terminar antes de la última fila. En la inviabilidad el defecto de la semilla es infinito, por lo que (T1) no supone ni implica una cota en media sin truncar para ella.

**Teorema 2. Altura y paisaje.** Si $k=t^{a+o(1)}$ para un $0<a<7/9$ fijo, entonces
$$
 \frac{h_G(t,k)-c(t,k)}{\sqrt t\,k^{-1/6}}\ \Longrightarrow\
                   {\rm TW}_{\rm GUE}
$$
uniformemente en los perfiles en el sentido de [06, (5)]. Para el campo sean $K=T^{a+o(1)}$, $\ell=T/K$, $\beta=1+\ell^{-1/2}$, $\tau=2TK^{-1/3}\beta^{1/3}$ y $\sigma=\sqrt T K^{-1/6}\beta^{2/3}$. Se evalúan las alturas reiniciadas entre $(Ts+\tau x,\lfloor Ks\rfloor)$ y $(Tt+\tau y,\lfloor Kt\rfloor)$, se resta
$$
                 c(T,K)(t-s)+\beta\tau(y-x)
$$
y se divide por $\sigma$. En un acoplamiento que preserva las leyes gráficas, el supremo de la diferencia absoluta con el directed landscape sobre cada compacto de $s<t$ y todos los perfiles tiende a cero en probabilidad. Las interpolaciones continuas correspondientes convergen débilmente para la topología localmente uniforme y son asintóticamente equivalentes a los campos sin interpolar. [06, §5] da la formulación precisa de mensurabilidad. Se mantiene la ley conjunta de todos los reinicios en el entorno a cada escala.

| Conclusión | Alcance | Lugar de la prueba |
|---|---|---|
| Dos filas evitables con competidor separado | $b^{11}\ell^{-2+\epsilon}/s_h$, extremos fijos | [01, (1)] |
| Media centrada del costo individual sumado | $O_\epsilon(\ell^\epsilon\sqrt{M/\ell})$ en interiores, $\ell^{1+c}\le M\le\ell^Y$, $Y<8/3$ | [03, (13)], [04, (CI)], [05, (N)] |
| Ahorro colectivo en arcos cortos y largos | $O_\epsilon((M/\ell)\ell^{-5/6+\epsilon})$ en los mismos interiores | [01, (5)], [02, (L)] |
| Ahorro y exceso frente al plano en primera media | $O_\epsilon((k/\ell)\ell^{-5/6+\epsilon})$, $k=\ell^{\nu+o(1)}$, $\nu\ge3$ fijo | [02, (F)] |
| Parte alta del defecto físico | Simultánea, por el costo realizable de todos los injertos | [06, §§1–3] |
| Parte baja del defecto físico | Simultánea, por arcos y convexidad del corrector | [02, §§3–6], [06, §3] |
| TW GUE y campo en compactos | Todo $0<a<7/9$ fijo, con centro corregido y todos los perfiles | [06, §§4–5] |
## 2. Demostración y orden lógico

Primero se usan [07] y [08]. La repulsión a un tiempo se deriva del peso de Charlier. En el caso de dos brechas se retira precisamente el cuadrado de la distancia entre primera y tercera partícula, permitiendo comparar con brechas típicas. Las tres salidas desde un origen se codifican por tres mínimos ordenados de dos brechas. La separación temporal o la cercanía a la tercera línea dan una potencia $9/8$ del ancho inicial relativo, suficiente para pagar la unión en **un** borde cuando se transfiere un costo a extremos móviles. La prueba no necesita la inclusión para conexiones cruzadas de [T, §4], que falla en la palabra $2^N3^N1^N2^N1^N$ de [revisión de 02, §7](revision_02.md). En todas las aplicaciones de [T, (B)] y [34, (TRm)] de los capítulos siguientes se usa en su lugar [07, (B3)]. En las aplicaciones de [34, (Dur), (Sep), (AC1), (SP)] se usan las versiones de [08]. Para el cálculo inicial de omisiones en [08, §5], basta el pivote de [05] y la cuenta de dos ceros en su fibra inicial, sin el resto del teorema de conteo. No hay inferencia circular.

Para los arcos cortos, [01] varía el número de marcas de una tercera banda sin perder el casi empate. Después de ese cambio vuelve a muestrear las bandas de omisión. La anticoncentración se aplica al entorno vuelto a muestrear y el costo de las omisiones al anterior, condicionados en las filas comunes. Esto da el precio completo $1/s_h$ junto con el de dos omisiones incluso cuando están en lados opuestos del corte.

Para fijar el centro, [03] suma el total del reloj privado en los puentes de tres conteos y calcula tanto el valor límite como la primera derivada. [04] recupera el último cruce canónico por inversión para poder retrasar el test de una suma parcial. [05] usa el proceso marcado, la medida de pivotes en tiempo inverso y la energía sobre dos caminos con paredes. El doble cero de la recompensa elimina la parte lineal de la variación de pendientes. De las tres estimaciones resulta (I) de [02].

Para los arcos largos, [02] amplifica una primera media con truncamiento proporcionado por alturas menores. A altura dada, una vez conseguida la cota simultánea, se conserva un corte separado de la rival y se reoptimizan los dos tramos. El presupuesto de empate y el ahorro quedan ambos limitados por la raíz del número esperado de omisiones, con una pérdida arbitraria de potencia. Multiplicar esas dos cotas y dividir por la escala de separación da en cada escala el precio de [02, (S)]. Esa estimación sólo se usa para pasar a la altura siguiente. Se reconstruye la parte alta del defecto con un puntaje local que se puede realizar con injertos disjuntos y una reparación hasta la última fila. Esto prueba (T1) por [06, (1)–(4)].

El redondeo interior y exterior de los tiempos del campo encierra los dos perfiles extremos usando únicamente la diferencia de los libres. La malla se elige de modo que esa diferencia sea a lo sumo dos. El error de la fila adicional, las escalas y la variación de la pendiente se detallan en [06, §§4–5]. Después de dividir por la escala vertical, el término que limita el rango es $k^{2/3}\ell^{-7/3+\epsilon}$. Como $k=\ell^{a/(1-a)+o(1)}$, se obtiene el Teorema 2 en todo el intervalo estricto. La igualdad $a=7/9$ queda fuera del argumento.

## 3. Revisión y límites

Las revisiones internas, independientes de la redacción de las pruebas correspondientes, se conservan en [01](revision_01.md), [02](revision_02.md), [03–04](revision_03_04.md), [05](revision_05.md), [06](revision_06.md), [brazos](revision_brazos.md), [07](revision_07.md) y [08](revision_08.md). El significado del acoplamiento y la formulación con interpolaciones incorporan la objeción de [revisión de 06, §7](revision_06.md). No se da una ley boreliana del campo crudo discontinuo para la norma uniforme sin esa precisión. Los costos para el campo no son los de una evolución desde un perfil inicial macroscópico. Las revisiones internas no sustituyen el arbitraje externo.

## 4. Entradas de referencia y bibliografía

Las entradas asintóticas de Poisson LPP son [M, (3.1)] y [M, Prop. 14.14]. Para el argumento geométrico basta la tensión escalar del primero. La identificación del límite puntual y del límite conjunto del libre se conservan como teoremas de entrada. [Revisión de 06, §6](revision_06.md) explica también una vía desde la convergencia de hipógrafos y el límite marginal. La identificación del libre no se vuelve a probar desde primeros principios. Los datos bibliográficos y versiones son los de [M, referencias](../notas/osbd_revised.md#references). No se ha cotejado una edición externa en esta sesión.

* [M] [*Near-axis fluctuations in one-sided ballistic deposition*](../notas/osbd_revised.md), manuscrito revisado del proyecto, §§2–5, 12.1, 14.2–14.5.
* D. Dauvergne, M. Nica y B. Virág, *Uniform convergence to the Airy line ensemble*, arXiv 1907.10160v3, Cor. 6.5. Entrada de [M, (3.1)].
* D. Dauvergne y B. Virág, *The scaling limit of the longest increasing subsequence*, arXiv 2104.08210v3, Cor. 13.3 y resultados indicados en [M, §14]. Entrada para el campo libre.
* D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*, arXiv 1812.00309v7, Def. 10.1 y Teo. 10.9.
* S. Fallat, S. Lauritzen, K. Sadeghi, C. Uhler, N. Wermuth y P. Zwiernik, *Total positivity in Markov structures*, Annals of Statistics 45 (2017), 1152–1184, Prop. 3.4(ii). Marginalización MTP$_2$.
* [Mapa de las notas del proyecto](../MAPA_EJE.md). En especial [2] para el conteo, [4] para el empalme, [34] para la separación, [R] para el módulo y los puentes, [D] para los gradientes, [K] para el campo y [E15] para las estimaciones que se revisan y reemplazan. Cada capítulo indica los pasajes usados y los alcances que conserva.
