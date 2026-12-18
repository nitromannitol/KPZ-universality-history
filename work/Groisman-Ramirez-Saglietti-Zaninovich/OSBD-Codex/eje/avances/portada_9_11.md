# OSBD cerca del eje hasta el exponente 9/11

**Manuscrito de trabajo · 13 de diciembre de 2026.** Una comparación simultánea a dos signos para perfiles entre la semilla y el plano. Las entradas de límite del libre se especifican en §4. Se reúnen las pruebas con numeración local en cada capítulo. Las claves de las notas previas, como [34], se explicitan en el [mapa](../MAPA_EJE.md).

## 1. Teoremas y alcance

Un reloj de Poisson independiente de tasa uno en cada columna $i$ cambia $h_i$ en una marca a $1+\max(h_i,h_{i-1})$, con el vecino ausente a altura $-\infty$. Los perfiles están entre $S=(0,-\infty,\ldots)$ y $F=(0,0,\ldots)$. El libre maximiza el número de marcas de tiempos estrictamente crecientes y columnas no decrecientes. Se usan los mismos relojes para todos los reinicios en cada escala. Las pruebas de visitas trabajan después de reflejar tiempo y columnas. La pendiente temporal es duración por fila.

**Centro determinista.** Para $\lambda\asymp\ell$ y $R=2^{\lfloor3\log_2\ell\rfloor}$ sea
$$
 \mathfrak v_\ell(\lambda)=R^{-1}\mathbb E[D^\pi(R)\wedge\ell^{10}].
$$
En una caja auxiliar de $\lceil\ell^{120}\rceil$ filas y pendiente $\lambda$ se toma la canónica libre inferior de último cruce. En las $R$ filas centrales, entre los dos cruces de esa canónica, $D^\pi(R)$ es el libre menos el mejor peso que visita todas esas filas. Se usa $+\infty$ en inviabilidad antes de truncar. La definición es finita y no involucra una conjetura sobre la forma. La altura auxiliar sólo fija una precisión suficiente para el teorema. La expansión $\mathfrak v_\ell(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}+O_\epsilon(\ell^{-11/6+\epsilon})$ da el centro explícito de [06] hasta $7/9$. En el rango nuevo se conserva la esperanza completa.

**Comparación.** Sean $Y<9/2$, $\epsilon>0$ y una ventana de grado polinómico fijo en $\ell$. Para todos los rectángulos de $1\le M\le\ell^Y$ filas y duración $V$ con $\lambda=V/M$ comparable con $\ell$, salvo probabilidad $O_A(\ell^{-A})$ para cada $A>0$, simultáneamente,
$$
 \sup_{S\le G\le F}\left| P^{\rm raw}-B^{G,{\rm raw}}
                   -M\mathfrak v_\ell(\lambda)\right|
 \le C_{\epsilon,A}\ell^\epsilon\big(1+\sqrt{M/\ell}+M^{2/3}/\ell\big).
$$
Se permiten extremos dependientes de los relojes. En el tiempo original se usa $[u,v)$ y en el reflejado $(x,y]$. El encierro entre dos redondeos temporales de [17, §3] sirve también para los rectángulos de esta comparación, con el costo del cambio de centro absorbido por [15, (3)]. Para los intervalos de visitas la estimación es [16, (1)].

**Una altura y el campo.** Para toda sucesión $k=t^{a+o(1)}$, con $0<a<9/11$ fijo, y $\ell=t/k$,
$$
 \frac{h_G(t,k)-t-2\sqrt{tk}+k\mathfrak v_\ell(\ell)}
      {\sqrt t\,k^{-1/6}}\ \Longrightarrow\ {\rm TW}_{\rm GUE}.
$$
Para el campo se usa $K=T^{a+o(1)}$, $\ell=T/K$, $\beta=1+\ell^{-1/2}$, $\tau=2T K^{-1/3}\beta^{1/3}$, $\sigma=\sqrt T K^{-1/6}\beta^{2/3}$. El núcleo se evalúa entre las imágenes de $(x,s),(y,t)$ por $(x,s)\mapsto(Ts+\tau x,\lfloor Ks\rfloor)$. Se resta
$$
 (T+2\sqrt{TK}-K\mathfrak v_\ell(\ell))(t-s)+\beta\tau(y-x)
$$
y se divide por $\sigma$. En un acoplamiento que conserva la ley gráfica por índice, la diferencia absoluta con el directed landscape tiende a cero en probabilidad en supremo sobre cada compacto de $s<t$ y todos los perfiles. Las interpolaciones continuas de [17, §3] convergen en ley en la topología localmente uniforme y son asintóticamente equivalentes a los campos crudos. Se admiten perfiles elegidos mediblemente según el entorno. Se trata de núcleos reiniciados.

| Objeto | Rango y tipo de control | Prueba |
|---|---|---|
| Primer corrector explícito y ahorro colectivo | Dos signos, pérdida relativa $\ell^{-5/6+\epsilon}$ además de la raíz y la constante | [01]–[08] |
| Reinserción de $9r$ filas | Error de decorrelación $\ell^\epsilon g(r/m)^{1/3}$ para tests de prefijo a distancia $m$ | [12, (2)] |
| Suma de $n$ puntajes locales de tope $L$ | Error simultáneo $\ell^\epsilon(L+\sqrt{ngL}+n^{2/3}g)$ | [13, (1)] |
| Precio de imponer un cruce libre | En media con tiempos canónicos y raíz determinista, costo por escala grande $\ell^\epsilon B_h^2/s_h$ | [10], [14, (7)] |
| Centro de bloque y visitas en intervalos | Ambas direcciones, simultáneo en toda altura $M\le\ell^Y$, $Y<9/2$ | [15]–[16] |
| TW GUE y campo reiniciado | Todo $0<a<9/11$ fijo, todos los perfiles entre semilla y plano | [17, (4)–(8)] |
## 2. Recorrido de la prueba

Los capítulos [07] y [08] demuestran la geometría libre usada en los demás. Se usa [07, (B3)] para tres brazos disjuntos en los recortes. Se evita la inclusión de [T, §4] que falla en la palabra $2^N3^N1^N2^N1^N$ de [revisión de 02, §7](revision_02.md). Las referencias a [T, (B)] y [34, (TRm)] en el texto se usan en esa versión. Para [34, (Dur), (Sep), (AC1), (SP)] se usan [08, §§2–5]. El pivote y la cuenta de dos ceros de la primera fibra de [05] bastan en [08, §5] antes de usar la estimación completa del conteo.

Las dos omisiones de [01] se cobran conservando una rival y volviendo a muestrear sólo las bandas de omisión. Los puentes privados de [03, (8)] y la inversión en [04, §3] determinan el centro individual. El proceso marcado de [05] controla la suma de indicadores. Así [02] puede amplificar la cota en arcos cortos y recuperar una primera media a la misma altura para los largos. El puntaje realizable de [06] permite llegar hasta la última fila. Los capítulos [01]–[08] establecen el punto de partida con centro explícito y su resultado de menor rango.

El costo de las visitas de un intervalo se descompone por [10, (3)] al imponer cortes de la canónica. La suma de hojas menos los incrementos incluye exactamente los efectos colectivos. En [12] la reinserción distingue la selección de la entrada de la información de la banda. Una variación entre dos radios obliga a un retorno. Se elige el mayor radio en que se puede reconstruir el prefijo y se cobra el retorno también en la intersección con un fallo del radio mayor. Esto da un módulo en la pendiente y una estimación para las derivadas retrasadas de [13]. Se controla la suma con signo con una pérdida arbitraria por amplificación en bloques.

En [14] se preservan nueve cruces. Tras liberar las visitas, dos encuentros permiten injertar un tramo. En su ausencia, al menos siete de los ocho tramos tienen dos geodésicas disjuntas. La inducción recupera una proporción suficiente de cruces separados aun cuando el déficit bruto sea grande. Esto paga los incrementos no negativos. [15] obtiene el módulo del centro finito y el signo alto por agregación de puntajes locales. [16] mejora el signo bajo en dos etapas. A altura ya controlada se prueba la primera media por el precio de los cortes. Sólo después se sube una banda en la estimación simultánea, sin condicionar la ley de las subcajas a los tiempos elegidos. [17] trata la fila terminal, los redondeos, el centro y la topología.

## 3. Revisión y límites

Las revisiones internas independientes de los primeros capítulos se conservan en [01](revision_01.md), [02](revision_02.md), [03–04](revision_03_04.md), [05](revision_05.md), [06](revision_06.md), [brazos](revision_brazos.md), [07](revision_07.md) y [08](revision_08.md). Las de esta extensión están en [10](revision_10.md), [12](revision_12.md), [13](revision_13.md), [14](revision_14.md), [15](revision_15.md), [16](revision_16.md) y [17](revision_17.md). El capítulo [11] sobre dos retardos es un resultado auxiliar separado y la nota [09] es un plan. El orden de los cuantificadores en [12, (3)] fija la potencia del residuo antes del horizonte. El centro final de [15, (1)] es el mismo para todas las precisiones. En [14] la cota pequeña se usa hasta $4\ell$ y las omisiones de padres pequeños se cobran en el interior. Las comprobaciones finitas de las revisiones no sustituyen las estimaciones uniformes.

El término $M^{2/3}/\ell$ dividido por la fluctuación tiene orden $M^{1/3}/\ell^{3/2}$. Se necesita una ganancia estricta en [14], [16] y en el módulo del centro. No se trata la igualdad ni se afirma que allí falle el límite. La revisión interna no sustituye el arbitraje externo.

## 4. Entradas de referencia y bibliografía

Las entradas asintóticas de Poisson LPP son [M, (3.1)] y [M, Prop. 14.14]. Para el argumento geométrico basta la tensión escalar del primero. La identificación del límite puntual y del límite conjunto del libre se conservan como teoremas de entrada. [Revisión de 06, §6](revision_06.md) explica también una vía desde la convergencia de hipógrafos y el límite marginal. La identificación del libre no se vuelve a probar desde primeros principios. Los datos bibliográficos y versiones son los de [M, referencias](../notas/osbd_revised.md#references). No se ha cotejado una edición externa en esta sesión.

* [M] [*Near-axis fluctuations in one-sided ballistic deposition*](../notas/osbd_revised.md), manuscrito revisado del proyecto, §§2–5, 12.1, 14.2–14.5.
* D. Dauvergne, M. Nica y B. Virág, *Uniform convergence to the Airy line ensemble*, arXiv 1907.10160v3, Cor. 6.5. Entrada de [M, (3.1)].
* D. Dauvergne y B. Virág, *The scaling limit of the longest increasing subsequence*, arXiv 2104.08210v3, Cor. 13.3 y resultados indicados en [M, §14]. Entrada para el campo libre.
* D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*, arXiv 1812.00309v7, Def. 10.1 y Teo. 10.9.
* S. Fallat, S. Lauritzen, K. Sadeghi, C. Uhler, N. Wermuth y P. Zwiernik, *Total positivity in Markov structures*, Annals of Statistics 45 (2017), 1152–1184, Prop. 3.4(ii). Marginalización MTP$_2$.
* [Mapa de las notas del proyecto](../MAPA_EJE.md). En especial [2] para el conteo, [4] para el empalme, [34] para la separación, [R] para el módulo y los puentes, [D] para los gradientes, [K] para el campo y [E15] para las estimaciones que se revisan y reemplazan. Cada capítulo indica los pasajes usados y los alcances que conserva.
