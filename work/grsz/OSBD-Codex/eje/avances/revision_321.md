# Revisión adversarial independiente de [321] · Dos hileras y empalme exacto

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [321](321_las_dos_hileras_y_la_identidad_de_contactos.md), SHA-256 `790229f56c92dbda8dbbdc8ac1cc0697ea24e914d85ff8c23e8a50ccf019ff65`. Comprobé los cambios respecto de `17209d967e132451` en las líneas 7, 17 y 30. Quedaron precisados el orden de los cuantificadores, los exteriores regulares, la información que reconoce el éxito y el radio geométrico $r_0/2$. Se sostienen (1)–(6). La igualdad (1) vale en el éxito de la madre para cada hija y sustitución admisibles. No encontré una brecha restante.

## 1. Alcance de las entradas

Tomé como lemas verificados [318, §§1–4](318_las_celdas_y_sus_datos_exteriores.md), `32f6ab8406b10f66`, [319, §§1–4](319_sustitucion_en_una_celda_y_dos_inserciones.md), `651f97611050334e`, y [320, §§1–4](320_dos_exteriores_y_una_muestra_de_referencia.md), `fbbac1273ed2462d`. Cotejé las aplicaciones con sus dictámenes [318](revision_318.md), [319](revision_319.md) y [320](revision_320.md). Usé también [254, §1](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), `5e8145f894c93269`, sólo para el álgebra puntual, [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), `3d1fa026e6cc9e0e`, [306, §1](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), `0694ac8c487c7e4c`, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), `06e004084e229077`, [308, §2](308_ramas_y_localizacion_uniforme_del_contacto.md), `f0e7c89fde017d84`, y [312, §§1–4](312_reunion_y_premios_con_precision_prescrita.md), `dc5c2156690227fc`. Las huellas abreviadas son prefijos de SHA-256.

Después de reconstruir el argumento contrasté en sólo lectura [45, líneas 3–24](../../avances/auditoria_kpz/prueba/45_sustitucion.md), `e0e49d39dfbf6225`, [47, líneas 2–77](../../avances/auditoria_kpz/prueba/47_hileras.md), `fb2469c572d3d462`, [48, líneas 2–19](../../avances/auditoria_kpz/prueba/48_empalme.md), `e671d5d1fe629700`, y [su segunda lectura, líneas 50–95](../../avances/auditoria_kpz/lecturas/hileras.md), `2ef81756731b3174`. Coinciden las versiones. El dictamen de densidad fija es favorable bajo sus entradas. En el eje se usa $M=c^{-1/2}$ y los umbrales de los lemas locales. No se traslada ninguna cota uniforme en compactos físicos del interior.

## 2. Datos y orden de los parámetros

La tolerancia para las excepciones en frecuencia se fija primero y se reparte entre las condiciones de [318]. A precio e índice iguales se tienen los mismos $M,S,B,R,d_j$. La traslación en tiempo reducido por $hS$ y en transversal por $k d_j$ desplaza la fila por $hS+k d_j\in\mathbb Z$. Conserva el desempate en el redondeo, los dos lados de una marca, la intensidad $M^2$ y el premio
$$
            U=\big(H(\pi)/M+p\Delta i-Mv(r)\Delta t\big)/B .
$$
Los dos exteriores pueden ser distintos. Para cada celda se descartan los nulos de simplicidad, evolución, causalidad, finitud de conos y cortes deterministas libres de marcas. La marginal del ambiente marcado es absolutamente continua respecto de la ordinaria por [306, (1)]. El descarte es simultáneo para la familia numerable a parámetros fijos.

Se siguen las elecciones de [320] hasta $W$ inclusive. En particular $d<1$, $\lambda<d/1000$, $p_c$ se fija antes de $a$, el control $L$ antes de $W$ y $A_0$ antes de $m$. La separación de las tres opciones de fechas se conserva al reducir $\sigma$. Se tiene $\varepsilon_0<\lambda/[100(m+3)]$. Ninguno de esos datos requiere elegir $H$.

La separación geométrica entre centros del mismo nivel es al menos $d_1$ y $r_0<d_1/20$. Se verifica con holgura la separación requerida en [312] para radio $r_0/2$. El radio adicional $r_0/2$ cubre el redondeo de los sitios en las dos caras cuando $1/R<r_0/2$. Este umbral es uniforme por [307, (1)]. La zona local de cada evento $E$ queda dentro de $U_C$ por $W>D+4$. Se puede fijar el parámetro espacial de [312] en $D+1$ y su penalización en uno.

Escribo $P_\nu=P(T^\nu)$ y $Q_\nu=Q(T^\nu)$. Se verifica exactamente
$$
  (Z^-+P_-)-(Z^++P_+)=(Z^++Q_+)-(Z^-+Q_-)
  =\tfrac12(P_--Q_--P_++Q_+)\ge d/2 .
$$
Por el control de módulo en los sitios redondeados, $|Z^-|\le2D$. Puesto que $|U_l^\nu|\le1$ y $0\le M^\nu\le A_0$, el pedido redondeado de (2) difiere de $H$ a lo sumo en $1+A_0+2D+\varepsilon_0<C_0$. Al elegir $H\ge H_0+C_0$ ningún pedido sale de $[H_0,H+C_0]$.

Para comprobar que se puede elegir $H$ antes de $\pi,\sigma$, considero un camino que toca el recinto en alguna cara o entre marcas. Escribo $Z_0=\max|x|$. El intervalo completo tiene $m+2$ losas breves y $m+3$ conectores, uno de ellos la losa media. En los conectores distintos del medio se conserva [318, (7)] con $\Delta'\le5$. En el medio vale [319, (4)] tanto antes como después de cualquier cambio permitido. En una losa breve inactiva rige [312, (3)]. Por tanto, en (5) sirven
$$
 k'=\min(1,k_1 5^{-\theta},k_4 a^{-\theta}),\qquad
 C'=(m+2)(\varepsilon_0+5^{\theta/2}L)+C_L a^{\theta/2} .
$$
Cada tramo activo aporta a lo sumo $H+C_0+1$ y consume oscilación a lo sumo $2r_0$. Como las oscilaciones de los trozos suman al menos $Z_0-W$, se obtiene el descuento de (5). Los términos de los dos bordes usan [318, (3)] aun para salidas sin acceso, de precio $-\infty$. El supremo $C''$ es finito por $\xi,3/4<1$ e independiente de $H,\pi,\sigma$. Si el camino evita el recinto por ambas caras, queda el techo exterior $D$ incluso con una palabra adentro.

La condición de la línea 71 se satisface aumentando $H$, pues los coeficientes de $H$ a izquierda y derecha son $m+2$ y a lo sumo $m+1$. Se enumeran entonces los niveles, los pares admisibles de la malla de salidas y los pedidos redondeados en el intervalo acotado anterior. La cantidad de consultas exteriores queda fija antes de $\pi,\sigma$. Las decisiones internas de [312] se pueden tomar para la ley a los tamaños dados, antes de ver los relojes. Se elige $\pi$ para [318, (8)] y $2(m+2)\sqrt\pi<1/2$, después la duración común $\sigma$ y al final el margen de $q$ y los umbrales de escala. La condición exterior con la frecuencia pedida usa la lista completa una sola vez.

## 3. Ley del acoplamiento y probabilidad

La primera opción común se determina con el par de exteriores, pues cada uno admite al menos dos de tres. Dado el par, la referencia con auxiliares de [320] tiene probabilidad de éxito al menos $p_c/2$. En el segundo sorteo, dada además toda la referencia, los pedidos ya están determinados. Los relojes nuevos son Poisson ordinarios, comunes por traslación en las dos primeras losas breves e independientes en las restantes y entre losas. En una losa común el pedido $H$ y todas las decisiones de construcción de [312] coinciden. Hay un solo evento local $E$ por cada una de esas losas. En cada nivel posterior hay dos, uno por ambiente.

El producto de probabilidades para estos $2m+2$ eventos es al menos $p_{\rm loc}^{2m+2}$. Al condicionar en todos ellos, por independencia de los otros sorteos, a cada $G$ le corresponde exactamente el núcleo de [318, (8)] del exterior respectivo y su propio $E$. Como $G$ sólo usa su losa, la referencia previa no suministra información adicional sobre sus relojes nuevos. Se suman $2(m+2)$ errores de a lo sumo $\sqrt\pi$, incluso en las losas compartidas, donde no se necesita independencia de los dos fallos. Integrando en la referencia se obtiene (3).

Los eventos de premios se comprueban **después** de sortear. Se renuevan las mismas regiones también al fallar la referencia. Así la marginal final de cada recinto dado el par de exteriores es el producto ordinario de conectores y losas renovadas. El éxito usa el sorteo completo de la madre. La prueba sólo conserva del fondo efectivo previo sus controles en los conectores y sus subintervalos. No se podría aplicar su techo global a una trayectoria que cruza los premios altos ya renovados.

## 4. Todos los ganadores y el costo del cruce

Para un signo constante se concatenan los activos testigos con los conectores óptimos entre sus puntas. La entrada da $V$ con error $\varepsilon_0$. En el medio se pagan $\varepsilon_0$ por el módulo y $3\varepsilon_0$ por [319, (5)] si hubo sustitución. Los $m$ conectores siguientes cuestan $\varepsilon_0$ cada uno y la salida cuesta $3\lambda$. En la suma se cancelan los $m$ premios $U_l^\nu$ y, una sola vez, $M^\nu$. Incluyendo los $m+2$ errores de activos y los $m$ redondeos queda
$$
             3\lambda+(3m+7)\varepsilon_0\le E_0<d/100.
$$
Se alcanza al menos $(m+2)H-A_0-3D-E_0$. Por la elección anterior de $H$ quedan excluidos los caminos evitantes y todos los que omitan alguna activación.

Para cualquier recorrido activo en todas las losas breves sea $\chi_l=\mathbf1_{\nu_{l-1}\ne\nu_l}$, $J=\sum_l\chi_l$. Del premio del conector $l$ se resta $U_l^{\nu_l}$, correspondiente a la **llegada**. La diferencia es $\le\varepsilon_0$ si no hay cruce y $\le-10-2A_0+1$ si lo hay. Definiendo $\Lambda$ con los pedidos ya redondeados, todos sus sumandos son no negativos por [312]. Resulta
$$
   \mathrm{valor}\le A_{\nu_m}+E_0-\Lambda-(9+2A_0)J
                                +M^{\nu_0}-M^{\nu_1}.
$$
Como la diferencia de $M^\nu$ es $\le A_0\chi_1$, basta reservar $2A_0$ si se cruzó en el paso uno, como hace (6). Descartar todo el suplemento antes de esa resta dejaría una pérdida sin justificar para $A_0$ grande. Comparar con el candidato del mismo signo terminal da $\Lambda+9J\le2E_0$. Así $J=0$, la ventaja $d/2>2E_0$ impone el signo menos para $P$ y el más para $Q$, y cada activo cobra más que su pedido menos uno. Esto se obtuvo para todos los ganadores, incluidos los empates.

## 5. Identificación de la separación original

En un ambiente, las puntas de los tramos medios de los dos elegidos inferiores están en radio $2e_a$ por actividad. Cada segmento es óptimo entre sus puntas por sustitución. En el medio siguen vigentes la reunión de todos los óptimos en el tercio central, el piso no negativo y la separación completa en las últimas $2\beta$ unidades de [320, §2]. Las dos salidas tienen signos distintos. La consistencia de prefijos inferiores de [306, §1] y [308, §2] da una única separación con margen al menos $\min(2a/3,2\beta)>\beta$. El confinamiento de [319, §4] cubre las dos caras. En particular la fila inferior satisface $|x|<1/8<w/2$, y $|s_0|+a<1/2$.

Entre ambientes, para un destino relativo fijo, los elegidos usan el mismo centro en las dos primeras losas breves. [312, §2] da un cobro común por pareja en cada una. Las caras posteriores de esos cobros identifican dos posiciones y tiempos, incluso si una trayectoria avanzó y la otra permaneció en la fila. Entre esas caras hay sólo relojes compartidos a lo largo de ambos segmentos por actividad y confinamiento. Se traslada cualquiera al otro ambiente, y una diferencia de premios mejoraría al menor. Con premios iguales ambos son alternativas óptimas en los dos problemas entre esos puntos. Por minimalidad puntual del inferior en su propio ambiente cada uno es menor o igual al otro en cada cara. Los caminos coinciden allí. La comparación para ambos destinos identifica la separación de las dos copias en la losa media, incluida su fila inferior. No se exige una misma marca de encuentro para todos los pares.

## 6. Cualquier hija admitida y los dos órdenes de proceso

Por divisibilidad la traslación identifica las descendientes que contienen la separación. Se exige $5q/2<\beta/2$ y
$$
     1/8+(W+1/2)R_{qS}/R+2/R<1/2 .
$$
Es posible uniformemente por [307, (1)] y $qS\ge1$. Se añade el margen de [319, §4]. Toda la zona que inspeccionan [319, (1)–(2)] está en el intervalo compartido y en $|x|\le2<W$. Las sustituciones comunes conservan esa coincidencia. Los controles de prefijos y las cotas de [319] se aplican en cada ambiente por separado a todas las versiones admitidas, sin usar una estimación de probabilidad condicional de la hija.

En el fondo sustituido y para cada palabra, el ganador vuelve a tener las mismas hileras y ambos cobros por pareja. Su tramo medio tiene premio al menos $-3\varepsilon_0>-1$ por el piso original y [319, (5)], y por ello queda en $|x|<1/8$. Para un destino relativo fijo comparo un ganador de $F_1(\varnothing)$ con uno de $F_2(\omega)$. Los dos cobros comunes encierran la palabra. Se intercambia el tramo abierto en la primera cara posterior y cerrado en la segunda, con la palabra y su orden incluidos en los relojes de llegada. Se asigna cada cobro una sola vez, y se mantienen los datos de borde de cada copia. Los tramos exteriores a esos cortes tampoco leen la palabra. Esto da
$$
      F_1(\varnothing)+F_2(\omega)\le F_1(\omega)+F_2(\varnothing).
$$
El intercambio inverso parte de ganadores de la derecha y puede usar otras marcas de encuentro. Las desigualdades dan igualdad exacta de incrementos. La aproximación de [319] por sí sola no justificaría esta conclusión.

Escribiendo $F$ en unidades de la madre y $l=i+1$, los centros afines y las anclas de cada problema se cancelan al restar, y la conversión a altura física es la misma en las dos copias. Para cada destino $e$,
$$
        X_e=MB[F_e(li)-F_e(l)],\qquad
        d_e=MB[F_e(il)-F_e(li)] .
$$
En el orden $li$ la actualización de $l$ usa la altura previa de $i$ y la de $i$ no depende de $l$. Por ello $h^{li}=h^l\vee h^i$, igualdad preservada al evolucionar por máximos. Con $r_*=(d_b-d_a)^+$, [254, §1] da idénticos $\min\{r_*,(X_a-X_b)^+\}$ y $\sum_{z=0}^{r_*-1}\min(X_a,X_b+z)$ en ambos problemas. El primero es el peso $B_{ab}$, distinto de la escala $B$. El segundo más la mitad del primero es $I_{ab}$. Se obtiene (1) aun si el nuevo par de elegidos se separa fuera de la hija.

Las sustituciones y épocas se cuantifican en el orden de [319, §1], para cada fondo común admisible y fuera de las épocas de marcas en cualquiera de los dos fondos trasladados. Es un conjunto excluido de medida nula para cada tal par. El evento inicial de probabilidad al menos (3) se verifica antes de cualquier exigencia posterior. No se afirma independencia probabilística frente a una hija seleccionada ni una cota de aceptación condicional para ella.
