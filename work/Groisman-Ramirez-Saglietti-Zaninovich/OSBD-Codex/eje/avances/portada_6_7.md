# OSBD cerca del eje hasta el exponente 6/7

**Manuscrito de trabajo · 13 de diciembre de 2026.** Comparación simultánea en los dos signos para perfiles entre semilla y plano. Los capítulos conservan su numeración, con fórmulas locales en cada uno. Las claves de las notas previas se explicitan en el [mapa](../MAPA_EJE.md).

## 1. Teoremas y alcance

En cada columna $i$ un reloj de Poisson independiente de tasa uno cambia $h_i$ en una marca a $1+\max(h_i,h_{i-1})$. El vecino ausente tiene altura $-\infty$. Los perfiles están entre $S=(0,-\infty,\ldots)$ y $F=(0,0,\ldots)$. Se usan los mismos relojes para todos los reinicios en cada escala. El libre maximiza el número de marcas de tiempos estrictamente crecientes y columnas no decrecientes. Las pruebas de visitas trabajan después de reflejar tiempo y columnas. La pendiente temporal es duración por fila.

**Centro.** Para $\lambda\asymp\ell$ y $R_*=\lfloor\ell^6\rfloor$ se toma
$$
 v_*(\lambda)=R_*^{-1}\mathbb E
       [D_{\rm total}(R_*,R_*\lambda)\wedge\ell^{10}].
$$
En una caja de $R_*$ filas y duración $R_*\lambda$ con extremos deterministas se resta del libre el mejor peso con visitas a todas las filas. La diferencia vale $+\infty$ antes de truncar si las visitas son inviables. Este centro finito admite la expansión de [25, (2)] con los dos primeros términos explícitos de [06]. En el nuevo intervalo se usa el valor completo. Para la variación en $\lambda$ basta el coeficiente
$$
 d(\lambda)=\kappa p'(\lambda)
      =-\frac{\kappa}{\sqrt\lambda(1+\sqrt\lambda)^3},
             \qquad p(\lambda)=(1+\sqrt\lambda)^{-2}.
$$
La cota de la diferencia con la aproximación afín está en [25, (2)]. No se requiere identificar la derivada exacta de una forma límite.

**Comparación.** Sea $\ell\to\infty$. En una ventana polinómica de grado fijo, para toda caja de $M\ge1$ filas y duración $V$ con $\lambda=V/M$ comparable con $\ell$, salvo excepción de probabilidad $O_A(\ell^{-A})$ para cada $A>0$, simultáneamente,
$$
 \sup_{S\le G\le F}\left|P^{\rm raw}-B^{G,{\rm raw}}
                                  -M v_*(\lambda)\right|
    \le C_{\epsilon,A}\ell^\epsilon
                    (1+\sqrt{M/\ell}+M\ell^{-7/2})
            \quad(\epsilon>0).
$$
Se permiten extremos dependientes de los relojes. En el tiempo original se usa $[u,v)$ y en el reflejado $(x,y]$. El encierro entre redondeos temporales de [26, §2] sirve para todos los rectángulos de esta comparación. El cambio de centro se absorbe por [25, (2)] con $|\mu-\lambda|\le 2\Delta/M$ en una malla de paso $\Delta$. El teorema [25, (3)] trata también las visitas a intervalos con un término afín en su duración.

**Una altura y el campo.** Para $k=t^{a+o(1)}$ entero, $0<a<6/7$ fijo, $\ell=t/k$,
$$
   \frac{h_G(t,k)-t-2\sqrt{tk}+k v_*(\ell)}
        {\sqrt t\,k^{-1/6}}
      \ \Longrightarrow\ {\rm TW}_{\rm GUE}.
$$
Para el campo se usa $K=T^{a+o(1)}$, $\ell=T/K$, $\beta=1+\ell^{-1/2}$, $\tau=2T K^{-1/3}\beta^{1/3}$, $\sigma=\sqrt T K^{-1/6}\beta^{2/3}$. Se evalúa el núcleo reiniciado entre las imágenes de $(x,s),(y,t)$ por $(x,s)\mapsto(Ts+\tau x,\lfloor Ks\rfloor)$. Se resta
$$
        (T+2\sqrt{TK}-K v_*(\ell))(t-s)
                     +(\beta-d(\ell))\tau(y-x)
$$
y se divide por $\sigma$. En un acoplamiento que conserva la ley gráfica por índice, la diferencia absoluta con el directed landscape tiende a cero en probabilidad en supremo sobre cada compacto de $s<t$ y todos los perfiles. Las interpolaciones continuas de [26, §3] convergen en ley en la topología localmente uniforme y son asintóticamente equivalentes a los campos crudos. Se admiten perfiles elegidos mediblemente según el entorno.

| Objeto | Alcance | Prueba |
|---|---|---|
| Primer corrector explícito y ahorro colectivo | Dos signos hasta $a<7/9$ | [01]–[08] |
| Reinserción y suma de puntajes | Error simultáneo $\ell^\epsilon(L+\sqrt{ngL}+n^{2/3}g)$ para $n$ puntajes de tope $L$ y costo $g$ | [12]–[13] |
| Imposición de cortes, visitas en intervalos | Dos signos y campo hasta $a<9/11$ | [10], [14]–[17] |
| Omisiones y costos locales con duración | Error simultáneo $\ell^\epsilon(1+\sqrt{u/\ell})$ en $u\le\ell^6$ filas | [18], [20]–[21] |
| Visitas con sustracción afín, media del incremento | Intervalos y visitas completas bajo la hipótesis a altura ya alcanzada | [22] |
| Aumento del exponente de altura | De $P$ a todo $P<Y<2+2P/3$ desde tres, hasta todo $Y<6$ | [23]–[24] |
| Comparación con centro de caja determinista | Toda altura polinómica, ambos signos, incluye la terminal del plano | [25] |
| TW GUE y campo reiniciado | Todo $0<a<6/7$ fijo, con pendiente del campo corregida | [26] |

## 2. Recorrido de la prueba

Los capítulos [07] y [08] demuestran la geometría libre usada en los demás. Se usa [07, (B3)] para tres brazos disjuntos en los recortes. Se evita la inclusión de [T, §4] que falla en la palabra $2^N3^N1^N2^N1^N$ de [revisión de 02, §7](revision_02.md). Las referencias a [T, (B)] y [34, (TRm)] en el texto se usan en esa versión. Para [34, (Dur), (Sep), (AC1), (SP)] se usan [08, §§2–5]. El pivote y la cuenta de dos ceros de la primera fibra de [05] bastan en [08, §5] antes de usar la estimación completa del conteo.

Las dos omisiones de [01] se cobran conservando una rival y volviendo a muestrear sólo las bandas de omisión. Los puentes privados de [03, (8)] y la inversión en [04, §3] determinan el centro individual. El proceso marcado de [05] controla la suma de indicadores. Así [02] puede amplificar la cota en arcos cortos y recuperar una primera media a la misma altura para los largos. El puntaje realizable de [06] permite llegar hasta la última fila. Los capítulos [01]–[08] establecen el punto de partida con centro explícito y su resultado de menor rango.

El costo de las visitas de un intervalo se descompone por [10, (3)] al imponer cortes de la canónica. La suma de hojas menos los incrementos incluye exactamente los efectos colectivos. En [12] la reinserción distingue la selección de la entrada de la información de la banda. Una variación entre dos radios obliga a un retorno. Se elige el mayor radio en que se puede reconstruir el prefijo y se cobra el retorno también en la intersección con un fallo del radio mayor. Esto da un módulo en la pendiente y una estimación para las derivadas retrasadas de [13]. Se controla la suma con signo con una pérdida arbitraria por amplificación en bloques.

En [14] se preservan nueve cruces. Tras liberar las visitas, dos encuentros permiten injertar un tramo. En su ausencia, al menos siete de los ocho tramos tienen dos geodésicas disjuntas. La inducción recupera una proporción suficiente de cruces separados aun cuando el déficit bruto sea grande. Esto paga los incrementos no negativos. [15] obtiene el módulo del centro finito y el signo alto por agregación de puntajes locales. [16] mejora el signo bajo en dos etapas. A altura ya controlada se prueba la primera media por el precio de los cortes. Sólo después se sube una banda en la estimación simultánea, sin condicionar la ley de las subcajas a los tiempos elegidos. [17] trata la fila terminal, los redondeos, el centro y la topología.

En [18] se resta la contribución de la duración a la cuenta de omisiones. [20] prueba la estimación con la omisión al fallar la separación de pisos y exige tanto la separación como la lectura del prefijo en la selección de radio. En [21] se concentra el costo individual local con la misma corrección. El referente afín de [22] se sustrae a **cada testigo** para un intervalo de visitas, preservando su duración en la transferencia a celdas y haciendo aditivas las sustracciones en los cortes de una partición. [23] recupera el signo alto y el módulo del centro desde la altura anterior. [24] recupera el signo bajo sin presuponer el control en la altura a alcanzar.

[25] agrega piezas de tamaño apenas inferior a la altura crítica mediante la curvatura exacta del libre. Para la terminal $j$ del plano se impone la visita de las primeras $j-1$ filas y se cobra toda la duración incluida la última. [26] transfiere las estimaciones al campo, con la corrección de la pendiente necesaria ya para órdenes de altura en que la variación del primer término del centro es comparable con la escala de fluctuación.

## 3. Revisión y límites

Las revisiones internas independientes de los primeros capítulos se conservan en [01](revision_01.md), [02](revision_02.md), [03–04](revision_03_04.md), [05](revision_05.md), [06](revision_06.md), [brazos](revision_brazos.md), [07](revision_07.md) y [08](revision_08.md). Las de esta extensión están en [10](revision_10.md), [12](revision_12.md), [13](revision_13.md), [14](revision_14.md), [15](revision_15.md), [16](revision_16.md) y [17](revision_17.md). El capítulo [11] sobre dos retardos es un resultado auxiliar separado y la nota [09] es un plan. El orden de los cuantificadores en [12, (3)] fija la potencia del residuo antes del horizonte. El centro intermedio de [15, (1)] es el mismo para todas las precisiones. En [14] la cota pequeña se usa hasta $4\ell$ y las omisiones de padres pequeños se cobran en el interior. Las comprobaciones finitas de las revisiones no sustituyen las estimaciones uniformes.

Para el paso a $6/7$ se incluyen las revisiones de [18](revision_18.md), [20](revision_20.md), [21](revision_21.md), [22](revision_22.md), [23](revision_23.md), [24](revision_24.md), [25](revision_25.md) y [26](revision_26.md). El plan [19] queda fuera del manuscrito. Se especifica la altura mínima de los padres en [22, §4], cuyo olvido llevaría a una cota falsa incluso en tres filas según [revisión de 22, §1](revision_22.md). No se usan las variantes adicionales sugeridas en los informes.

El error de la comparación dividido por la escala de fluctuación incluye $M^{1/6}/\ell$ y $M^{2/3}/\ell^4$. En $M\asymp\ell^6$ ambos son de orden uno. Se necesita un margen estricto en la iteración y para concluir los dos límites. No se trata la igualdad ni se afirma que allí falle el límite. La revisión interna no sustituye el arbitraje externo.

## 4. Entradas de referencia y bibliografía

Las entradas asintóticas de Poisson LPP son [M, (3.1)] y [M, Prop. 14.14]. Para el argumento geométrico basta la tensión escalar del primero. La identificación del límite puntual y del límite conjunto del libre se conservan como teoremas de entrada. [Revisión de 06, §6](revision_06.md) explica también una vía desde la convergencia de hipógrafos y el límite marginal. La identificación del libre no se vuelve a probar desde primeros principios. Los datos bibliográficos y versiones son los de [M, referencias](../notas/osbd_revised.md#references). No se ha cotejado una edición externa en esta sesión.

* [M] [*Near-axis fluctuations in one-sided ballistic deposition*](../notas/osbd_revised.md), manuscrito revisado del proyecto, §§2–5, 12.1, 14.2–14.5.
* D. Dauvergne, M. Nica y B. Virág, *Uniform convergence to the Airy line ensemble*, arXiv 1907.10160v3, Cor. 6.5. Entrada de [M, (3.1)].
* D. Dauvergne y B. Virág, *The scaling limit of the longest increasing subsequence*, arXiv 2104.08210v3, Cor. 13.3 y resultados indicados en [M, §14]. Entrada para el campo libre.
* D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*, arXiv 1812.00309v7, Def. 10.1 y Teo. 10.9.
* S. Fallat, S. Lauritzen, K. Sadeghi, C. Uhler, N. Wermuth y P. Zwiernik, *Total positivity in Markov structures*, Annals of Statistics 45 (2017), 1152–1184, Prop. 3.4(ii). Marginalización MTP$_2$.
* [Mapa de las notas del proyecto](../MAPA_EJE.md). En especial [2] para el conteo, [4] para el empalme, [34] para la separación, [R] para el módulo y los puentes, [D] para los gradientes, [K] para el campo y [E15] para las estimaciones que se revisan y reemplazan. Cada capítulo indica los pasajes usados y los alcances que conserva.
