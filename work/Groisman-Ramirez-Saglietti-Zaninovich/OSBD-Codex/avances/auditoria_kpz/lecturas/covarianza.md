# Segunda lectura de III.94 · Covarianzas en una franja y concentración global

**Veredicto.** Verifiqué [N108](../prueba/35_franja.md) y [N114](../alternativas/concentracion.md) sin (CU), bajo los lemas previos de la reconstrucción. También se sostiene la prueba original por acoplamiento de V068 §§2–3 y V168 §1. En V150 queda verificada la primera desigualdad de (ListaLibre) para una lista determinista de franjas con las condiciones indicadas allí. Este control es independiente de la prueba de que tales listas existan con la frecuencia necesaria y de su recuperación. No doy por verificados aquí el resto de III.94 ni III.97.

Reconstruí primero las dos estimaciones, sin consultar dictámenes ajenos. Las líneas corresponden a las versiones de la tabla final. La ley es Poisson ordinaria en tiempo físico. Los controles son uniformes en un compacto interior de pendientes $r$ con $c=v'(r)$ en un compacto de $(0,1)$. La uniformidad admite sucesiones deterministas de precios y de traslaciones. El premio efectivo es $Z_r=W+r\,\Delta i-v(r)\,\Delta t$ con las diferencias en sentido físico incluso para la lectura inversa. En los máximos se conserva $-\infty$ sin acceso.

## 1. Reconstrucción local

**Itinerarios, N108 líneas 3–26.** Sea $k_0$ el descuento de N078, líneas 3–9. Para $d=|b-a|$ se tiene oscilación transversal al menos $d-1$ en unidades $R_s$ entre esas celdas. Al elegir $2k\le k_0$, el suceso $U_{ab}+2kd>u$ exige un camino desde $a$ con $Z_r/B_s+k_0 D>u-k_0$. Integrar la cola exponencial da $\mathbb E\exp(\lambda V_{ab})\le C$ para $\lambda$ fijo suficientemente pequeño, también con $V_{ab}=0$ sin acceso. Por cada itinerario los $V_j$ se consultan en tiempos disjuntos. La probabilidad de algún fallo de la cota de N108 línea 14 es a lo sumo
$$
 N\left(Ce^{-\lambda C_0}\sum_{l\in\mathbb Z}e^{-\lambda k|l|}\right)^m.
$$
Así se elige $C_0$ con base menor que uno, independientemente de $N$. Para el camino efectivo vale $Z_r(\pi_j)/B_s\le V_j-2k d_j$. La suma con piso $-m$ obliga a las dos cotas de N108 líneas 18–19. Basta tomar $J>2[(C_0+1)/k+2C_0+1]$. Esto controla simultáneamente aun los caminos seleccionados al final. La estimación del fallo se hizo en la ley ordinaria.

**Caja, N108 líneas 30–35.** Tomo como filas de paso las dos más cercanas a la recta central en los cortes de tercios, una en cada corte, con desempate fijado. Por N068 líneas 31–45, $R_s/R_{s/3}$ y $B_s/B_{s/3}$ están acotados. Con traslación entera en cada tercio, todas las parejas extremas pedidas caen en ventanas de radio $C_J R_{s/3}$, incluido el error de fila. N076 líneas 3–11 y 53–60, aplicado simultáneamente a cada ventana, da los dos pisos $-K B_s$ con probabilidad al menos $1/2$ por tercio para $K$ grande y $s$ grande. Se suma el fallo de acceso al aplicar la cota para $H^+$. Las tres pruebas son independientes por tiempo. En el centro $|\Delta i-cs/3|\le1$ y $x=(J+1+2K)B_s$ satisface $1\le x/B_{s/3}\le C_{J,K}$ y $x\le a_0s/3$ para $s$ grande. Por N092 líneas 3–21 la tasa está acotada y el éxito tiene probabilidad al menos $p_1>0$.

La concatenación da todos los premios simultáneamente con probabilidad al menos $p_1/4$. Una trayectoria desde $a$ con ese premio que salga de la caja tiene oscilación al menos $D_0-1$ en unidades $R_s$. Por N078 su probabilidad de existencia es menor que $p_1/8$ eligiendo $D_0$ grande, independiente de $s$ y de la traslación. Esto deja $p\ge p_1/8$. Un camino confinado comprueba los cobros sólo en la fila física posterior a cada marca. Las marcas adicionales permiten conservarlo y sumar los cobros de permanencia, de modo que $E_Q$ es local y creciente. Se consideran ambas posiciones de cada salto para el confinamiento.

**Condicionamiento, N108 líneas 40–55.** Condiciono en el exterior de una región determinista que contiene las cajas. Dentro sigue rigiendo la ley producto de las restricciones de Poisson a conjuntos disjuntos. Para una caja $Q$ vuelvo a condicionar en el resto $\eta$ de la configuración. Escribo $P_\eta$ para la ley de su interior, $p_Q=P_\eta(E_Q)\ge p$. Si dos sorteos independientes de ese interior satisfacen la condición de reemplazo, salvo nulos, entonces
$$
 P_\eta(A_Q)\,P_\eta(E_Q\cap F^c)=0
$$
para casi todo $\eta$. En efecto el fallo simultáneo usa $A_Q$ en la primera copia y $E_Q\cap F^c$ en la segunda, con el mismo resto. Vale también si se toma la segunda copia condicionada a $E_Q$, multiplicando por $p_Q$. Para $P_\eta(A_Q)>0$ resulta
$$
 \mathbb E_\eta[W_Q\mathbf1_F]=1-P_\eta(F)\ge P_\eta(A_Q).
$$
Para $P_\eta(A_Q)=0$ el mismo mayorante de $P_\eta(A_Q)$ vale por asociación dentro de $Q$ según N017 líneas 121–134. Sólo hace falta que $F$ sea creciente en los interiores consultados a exterior fijo. $A_Q$ puede depender de todo el ambiente y carecer de monotonía.

Las cajas de pasos distintos se pueden tomar semiabiertas en tiempo. Aun cerrándolas, los cortes deterministas no reciben marcas casi seguramente. En un paso cada índice tiene a lo sumo $2\lceil2D_0+2\rceil$ vecinos con posible intersección. Como $\mathbb E W_Q=0$ y $\mathbb E W_Q^2=p_Q^{-1}-1\le p^{-1}$ en la ley con el primer exterior fijado, la varianza de cualquier suma finita es a lo sumo $C\#\mathcal B$. Tras reintegrar $\eta$, sumar y centrar $\mathbf1_F$, Cauchy–Schwarz da (Covarianza-cajas) con el producto $P(F)P(F^c)$. Ambas líneas valen asimismo si uno de esos factores se anula.

**Sustitución, N108 líneas 60–84.** La caja de un paso moderado une las mismas filas en ambos cortes con ganancia sobre el premio efectivo de al menos $B_s$. Se desecha entero ese tramo del camino viejo, aunque haya usado marcas fuera de la caja. Los demás tramos conservan todas sus marcas. Esto cubre el reemplazo que borra marcas, las dos orientaciones y cualquier condición conjunta sobre los extremos fijada por el exterior. El ganador nuevo puede salir del tercio central. El máximo $M_1$ permite toda la franja y $F=\{M_1>z\}$ crece al añadir marcas. La desigualdad estricta del testigo $>z-B_s$ es suficiente aunque la mejora sea exactamente $B_s$.

Por N068, $R_s/R_T\le C(\zeta/m)^{2\theta}$, de modo que para $D,\zeta>0$ fijos y $m$ grande las cajas de celdas que tocan el tercio central caben en la franja. El número es a lo sumo $C m(1+D R_T/R_s)$. En el casi empate, al menos $m/2$ eventos $A_Q$ ocurren. Así su probabilidad condicional es a lo sumo $C\sqrt{(1+D R_T/R_s)/m}$, con $R_T/R_s\le C(m/\zeta)^{2\Theta}$. Para $m=\lfloor c_*b^{-1/\Theta}\rfloor$ se tiene
$$
 B_s/B_T\ge C^{-1}(\zeta/m)^\Theta
     \ge C^{-1}(\zeta/c_*)^\Theta b,\qquad
 mB_s/B_T\ge C^{-1}\zeta^\Theta m^{1-\Theta}.
$$
Si $b B_T\ge1$, entonces $m\le c_* B_T^{1/\Theta}\le c_* C' T$. Basta disminuir $c_*$ para que $s\ge s_0$ y la primera desigualdad dé $B_s>bB_T$. Se fija después el rango de $b$ pequeño para que $m$ sea grande. La elección es común para $\zeta$ en un compacto de $(0,1]$.

**Intento de refutación.** Si el exterior pudiese revelar el umbral interior $z=M_1$ la afirmación sería falsa. Tómense $T=ms$, $s$ fijo grande, una pareja de desplazamiento $\lfloor cT\rfloor$ en la recta central y $D$ grande fijo. Por N076 líneas 53–72, con probabilidad separada de cero un óptimo irrestricto tiene acceso, queda en el tercio central y alcanza el piso $-mB_s$, pues $m B_s/B_T\to\infty$. Excepto por el fallo exponencial tiene los pasos moderados. En ese evento $z=M_1$ da siempre el casi empate, frente a una cota que tiende a cero. Se puede definir $z=0$ si falta acceso. Esto delimita la necesidad de la hipótesis de N108 línea 62. Tampoco se puede condicionar en la selección de una buena franja mirando sus relojes.

## 2. Concentración a toda anchura

**N114 líneas 3–27.** Condiciono en la lista conjunta de precios si es independiente de los relojes de la losa. Si la lista de permitidos es vacía, la probabilidad en cualquier intervalo real es cero. En otro caso normalizo el mejor precio a cero y fijo una de las parejas que lo alcanza antes de mirar los relojes. Fijo $A_*$ según el compacto y $s_0$, con $A_*>1$ y $A_*\ge1/h_0$. En la segunda comparación de la línea 9 la constante puede absorber $A_*^{\alpha/2}$, por lo que se entiende $A_*$ fijo.

Si $s_*=t_r(a)>T$, el convenio de N068 para tiempos pequeños aún da $B_T\le a$ y el primer mínimo es uno. Si $s_*\le T$, el redondeo da $s_*\le s<2s_*$ y $a\le B_s\le C a$, en particular $B_s>h$ incluso para $h=0$. Se está en el régimen de igualdad del reloj, de modo que
$$
 \rho_m=\frac{R_T}{mR_s}
 =\frac{w_{1/B_T}(r)}{w_{1/B_s}(r)}
 \asymp\frac{w_{1/B_T}(r)}{w_{1/a}(r)},\qquad m^{-1}\le\rho_m\le1.
$$
La comparabilidad usa (Radios) sólo a cociente de radios acotado. Para $m$ acotado basta aumentar la constante. Para $m$ grande, por N076 en la pareja fijada, el fallo de $M\ge-mB_s$ cuesta a lo sumo $C_p m^{-p(1-\Theta)}+Ce^{-dT}$. El ganador tiene premio sin precios al menos $M$, pues los precios son no positivos. Las celdas de inicio son $O_D(1+m^{2\Theta})$. Los dos fallos se cobran una vez y cuestan $O_D(\sqrt{\rho_m})$.

**N114 líneas 32–40.** Fijo un ganador medible y un instante de visita medible según sea necesario. En las ventanas de extremos las filas intermedias están en un intervalo finito por monotonía física, con finitas marcas en el tiempo considerado. Se pueden enumerar los caminos y ambas caras de las marcas. En el tubo central el reemplazo mejora el valor en al menos $B_s>h$, conservando la pareja y todo su precio. Para $F=\{M>z+h\}$ basta la cuenta anterior con $O_{A_0}(mR_T/R_s)$ cajas y $m/2$ éxitos por realización. Las cajas pueden sobresalir del tubo, pues aquí el máximo es irrestricto.

En una corona $(A,2A]$, $A=2^\ell A_0$, queda una visita estricta a distancia $>A R_T$ aun tras descartar las mejoras de los dos pasos que a lo sumo contienen ese instante en su clausura. Se conserva la visita en cualquiera de las caras del salto. Quedan $m/2-2\ge m/4$ pasos para $m\ge8$. El número de cajas es $O(A m R_T/R_s)$. Pongo $x=z+h$ en los precios normalizados.

- Si $x\ge-\delta A B_T$, exijo en $F$ alguna trayectoria de valor $>x$ que salga del tubo de radio $A R_T$. La existencia es creciente y el reemplazo la fuerza, aunque cambie el ganador. Su oscilación es al menos $A-D$ en unidades $R_T$ y $Z_r/B_T>-\delta A$. N078 da $P(F)\le C_D e^{-d A}$ usando $\delta<k_0/2$, $A_0$ grande y las $O_D(1)$ celdas iniciales.
- Si $x<-\delta A B_T$, uso $F=\{M>x\}$. Del rango físico de las filas se sigue $A\le D+cT/R_T\le C_D T$ en toda corona posible. Para la pareja de precio cero, $P(F^c)\le C_{D,q} A^{-2q}+Ce^{-dT}\le C'_{D,q} A^{-2q}$ por N076 y acceso. El término exponencial es necesario porque $H^+$ no mide la pérdida infinita.

Así el costo en ambas ramas es a lo sumo $C_{D,q} A^{1/2-q}\sqrt{\rho_m}$ y se suma con $q>1/2$. Por N068 líneas 5–11, si $a\le B_T$ entonces $w_{1/B_T}/w_{1/a}\le C(a/B_T)^\alpha$. Si $a>B_T$ basta usar $1\le A_*^{\alpha/2}((1+h)/B_T)^{\alpha/2}$. Esto da toda la línea 9. Bajo (CU) se sustituye $\alpha$ por uno en esta comparación. Para una subsucesión con límite finito a escala $B_T\to\infty$ se ensaya un abierto de radio $\epsilon$ en esa escala y se usa Portmanteau, quedando $C\epsilon^{\alpha/2}$. La conclusión excluye átomos finitos. No excluye masa en $-\infty$ para listas sin pares permitidos.

## 3. Uso exacto con restricciones posteriores

En V168 líneas 52–58 y V141 líneas 67–87, para cada franja determinista se enumera $y$ usando únicamente trayectorias que la evitan en ambas caras de cada salto. Por N107 líneas 48–64, la cuenta restringida a prefijos consistentes y al piso y tubo del tramo final tiene esperanza acotada. Dadas las entradas conjuntamente independientes de la losa se pueden fijar sus valores. El máximo $M_0(y)$ que evita la franja se calcula en el exterior. Se exige que sea finito y se toma $z=M_0(y)+2\lambda' B_T$. Si se disponen de los dos caminos prolongados de V168 línea 56, el testigo tiene valor $\ge z-4\lambda' B_T>z-B_s$ por (Pasos). Se usa (Casi-empate) sólo con esas exigencias y se suma por la cuenta exterior. El control del módulo, la separación y el piso se pagan antes. Esta verificación no concede el argumento de Mecke de V168 §2.

En [V150](../../objetivo_2/forma/cambio.md) líneas 28–35 y 40–58 se fija una lista determinista de índices, niveles, tiempos y centros como en V072 líneas 70–95. Trabajo en equilibrio ordinario con una misma ancla determinista anterior al rango considerado, cuyo perfil inicial es función de los relojes anteriores por N111 línea 17. Las franjas $K_j$ tienen soportes temporales disjuntos en orden creciente. Sea $\mathcal O$ el exterior de su unión y $\mathcal G_j=\mathcal O\vee\sigma(N|_{K_i}:i\le j)$.

Hacia cero prohíbo todas las franjas posteriores a $j$. Defino $F_0^j$ evitando también $K_j$ y $F_1^j$ cruzándola por dentro. La evitación excluye las dos posiciones físicas en cada salto y durante las permanencias. Ningún cobro ni prueba de acceso admisible requiere relojes del interior prohibido. Por ello $F_0^j$ es medible en $\mathcal G_{j-1}$, entendiendo el predecesor en la lista, y $F_1^j$ en $\mathcal G_j$. Todo el pasado anterior a la prueba está disponible. Al anclar antes de la primera franja se evita introducir una constante aleatoria que dependa de relojes futuros.

En $E$, $X$ evita todas las franjas, de modo que $F_0^j$ coincide con el óptimo y $F_1^j\le F_0^j$. Se sigue a $Y$ hasta $t_+(j)$ y luego al óptimo inferior hacia cero. El déficit es $D(t_+(j))\le D_j<2^{-w_j}B_j<B_{s_w}$. La continuación es el rival de la próxima prueba. Para cualquier prueba ulterior queda a la izquierda de su rival por orden. En detalle, al partir la continuación más reciente, la anterior está débilmente a la izquierda de $Y$ por orden de los óptimos inferiores con destinos $0,n$ desde el punto de partida anterior. Desde esa época ambas van a cero y se conserva el orden por mínimo y máximo y consistencia del desempate. La separación estricta respecto de $Y$ en la prueba siguiente se sigue del aumento de $D$ ya ocurrido por $j+l_j\le j'-4$, como en V072 líneas 7–11, 42 y 83. Así el testigo evita todas las franjas posteriores.

Sea $C_j$ solamente la prueba de $F_0^j$ finito, $F_1^j\le F_0^j$ y existencia de un testigo permitido de valor $>F_0^j-B_{s_w}$ en el tercio central con los pasos efectivos moderados. Se olvida por completo la identidad de $Y$, la separación y las condiciones de regularidad. Entonces $C_j\in\mathcal G_j$ y, para $w_0$ suficientemente grande, N108 da
$$
 P(C_j\mid\mathcal G_{j-1})
 \le C m_{w_j}^{-(1/2-\Theta)}\le C'2^{-\gamma w_j},
 \qquad \gamma=(1/2-\Theta)/\Theta=\alpha/2.
$$
En efecto los relojes de $K_j$ quedan frescos y se pueden integrar también los posteriores porque la prueba los ignora. $2^{-w_j}B_j\ge1$ garantiza $s_w\ge s_0$ con el mismo $c_*$. El costo ordinario de fallar en (Moderado) de la preparación se suma sobre $w\ge w_0$ por el factor exponencial y la cantidad polinómica de celdas. La ley que se usa al probar $C_j$ no está condicionada en el éxito de la preparación.

Con $\widehat E=\{P(E\mid\mathcal O)>0\}$ vale $E\subseteq\widehat E\cap\bigcap_j C_j$ salvo nulos. Integrando en orden decreciente se obtiene $P(E)\le P(\widehat E)\prod_j C'2^{-\gamma w_j}$. El factor $\mathbf1_{\widehat E}$ se conserva en todas las integraciones. Sin prohibir las franjas posteriores, las pruebas de índices menores podrían leer los relojes que se integran y el producto carecería de justificación. La segunda desigualdad de V150 líneas 53–54 requiere además el argumento de relleno y recuperación, ajeno a esta inferencia.

## 4. Contraste con el acoplamiento

**V068 líneas 42–65 y V168 líneas 7–18.** La estimación de (CeldaUna) para el parámetro pequeño requerido se obtiene directamente de N078, con la comparación de unidades de N068 bajo (CU) en V068. En la demostración original con cambio de precio, $r'=r+\operatorname{sgn}(b-a)/B_s$ da
$$
 Z_r-Z_{r'}=-(r'-r)(\Delta i-cs)
          +s(v(r')-v(r)-c(r'-r))\le(C-|b-a|)B_s
$$
por (CU) en unidades $B_s=s^{1/3}$. El destino de prolongación se fija antes de elegir el ganador de celda. La losa independiente permite el puente desde la fila elegida con probabilidad condicional al menos $1/2$. El momento positivo del máximo libre al parámetro pequeño requerido resulta también de N078 con salida fija. Esto justifica el itinerario de V068 para $U_l\le J$, que implica la versión efectiva usada en la franja.

Para la caja original por extracción, N073 líneas 54–67 da ajuste y acceso, incluso en las unidades comparables bajo (CU). Para cada punto del compacto, N092 o el enunciado de V160 líneas 3–23 da probabilidad uniforme positiva a cualquier altura fija suficientemente grande. Si se parte del enunciado más estrecho V296 líneas 121–130 bajo (CU), se elige $r'$ con $v'(r')=\Delta i/s$ a distancia $O(s^{-1/3})$ de $r$. Volver al centrado original cuesta $O_D(B_s)$ por la misma identidad. En el límite se pasa por el cerrado de superar o igualar un nivel mayor. Por continuidad se obtiene en algún entorno cerrado un ínfimo estrictamente mayor que el nivel deseado con probabilidad positiva. Una subcubierta finita y asociación del campo límite, como en N090 línea 27, permiten exigirlo en todo el compacto. Se vuelve a la malla por el abierto correspondiente y acceso simultáneo. El confinamiento se puede imponer con el argumento de N078 del §1 de esta lectura. Así se comprueba esa ruta independientemente del valor de la probabilidad de éxito del tercio central.

**V068 líneas 69–82 y V168 líneas 20–36.** La asociación de N017 implica dominación sobre todos los crecientes del vector de conteos truncados. Para ver el acoplamiento finito, tómese un transporte ordenado de masa máxima sin exceder las dos marginales. Si deja oferta libre, se parte de las filas con oferta libre, se alcanzan las columnas superiores y se vuelve desde éstas por aristas de masa positiva. Una demanda libre alcanzable permitiría aumentar la masa alternando a lo largo de un camino. Si no la hay, el conjunto de filas alcanzadas tiene más masa que sus columnas vecinas, imposible porque la ley superior da a la clausura superior al menos la masa de esas filas en la ley inferior. Esto da el transporte completo.

Al completar las configuraciones según sus marginales condicionadas a los conteos, las leyes conjuntas son ajustadas por sus marginales fijas en la caja cerrada. El orden de conteos truncados en una partición fina implica el de cualquier partición anterior con menor truncamiento. En el límite las fronteras deterministas son nulas bajo las dos leyes, la superior absolutamente continua respecto de Poisson. Así se conservan simultáneamente los órdenes de todas las particiones de la sucesión numerable. Por refinamiento y truncamientos crecientes implican inclusión de las medidas puntuales. Esto vale para $E$ meramente medible y creciente.

Para clases de residuos fijadas las cajas son disjuntas. Con probabilidad de sustitución $\tau$, la densidad en una caja es $1+\tau W_Q$ y el segundo momento del producto es
$$
 \prod_Q (1+\tau^2(p_Q^{-1}-1))\le \exp(C\tau^2\#\mathcal B).
$$
En V068 bajo (CU) se tienen $O(m^{5/3+\epsilon})$ cajas y en V168 $O_{D,\zeta}(m^{1+2\Theta})$. Para $\tau=1/m$ la distancia en variación se acota respectivamente por $C m^{-1/6+\epsilon/2}$ y $C_{D,\zeta}m^{-(1/2-\Theta)}$, aun promediando las clases. La otra elección $\tau=\tau_0 m^{-5/6-\epsilon/2}$ de V068 sólo exige segunda norma acotada y también la da. Para el testigo fijado antes de los sorteos, en cada paso moderado la probabilidad de seleccionar su caja y forzar el éxito es $1/(b_0m)$ con $\tau=1/m$, independientemente entre pasos. La inclusión preserva todas las demás opciones y el cruce del umbral tiene probabilidad al menos $1-e^{-1/(2b_0)}$. Esto confirma el uso original. La vía por covarianzas evita construir ese transporte y permite sumar las coronas de N114 usando directamente la varianza del indicador.

## Versiones y trazabilidad

Revisión independiente del 2026-12-14 21:47:51 -0300 en Santiago. Verifiqué los SHA-256 de los archivos usados contra [VERSIONES.tsv](../VERSIONES.tsv). Las últimas ocho filas son consultas de contexto. Las fechas de modificación están expresadas en hora de Chile.

| Versión | Archivo | Modificación | SHA-256 |
|---|---|---|---|
| N108 | [35_franja.md](../prueba/35_franja.md) | 2026-12-14 21:41:44 | `ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b` |
| N114 | [concentracion.md](../alternativas/concentracion.md) | 2026-12-14 21:43:23 | `67a5b38a6ce15259511cd7c57797e86e7a814ee209d445e120ae00447555557f` |
| V068 | [anticoncentracion.md](../../objetivo_2/anticoncentracion.md) | 2026-12-13 21:08:04 | `58f2933b423c6d1c17bf0eeb16e83f94405b75bcd56a36d20a6903e904711ba6` |
| V168 | [estabilidad.md](../../objetivo_2/forma/estabilidad.md) | 2026-12-13 23:11:16 | `f2d1c22681fb823746474240fba531150041a9b29c2c3df501785eeae2611010` |
| V150 | [cambio.md](../../objetivo_2/forma/cambio.md) | 2026-12-13 23:42:17 | `715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e` |
| V072 | [cambio_destino.md](../../objetivo_2/cambio_destino.md) | 2026-12-13 19:05:51 | `715753f6115f66fe34e9d1676ebf77a70601ea5097726c2292e61dd6819279ff` |
| V141 | [estabilidad.md](../../objetivo_2/estabilidad.md) | 2026-12-13 18:17:43 | `35d6bba2b043e06408a6b5fc590326d4cfa1149f1110e50f8a10a9159b3eeae0` |
| V160 | [derecha.md](../../objetivo_2/forma/derecha.md) | 2026-12-13 23:06:55 | `7852e109a0713973ef3368d3710199cd2c4ec17db7795a31a776f1bb36cf2413` |
| V296 | [presion.md](../../objetivo_2/presion.md) | 2026-12-13 17:22:03 | `efa282d28b9351096c0f1876dc5e67e9f335c05ed733ae641cc7ae28b832b9fa` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N073 | [26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14 20:54:22 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N090 | [31_positivos.md](../prueba/31_positivos.md) | 2026-12-14 21:16:09 | `655732728d093296a093e396145badc4f9f2683f93999b1d576c6581c9a46f96` |
| N092 | [32_derecha.md](../prueba/32_derecha.md) | 2026-12-14 21:18:07 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| N107 | [33_ramas.md](../prueba/33_ramas.md) | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra.md](../prueba/34_palabra.md) | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N020 | [04_caras.md](../prueba/04_caras.md) | 2026-12-14 18:43:54 | `7416358187f62448f4a8082bf45cd72c5e6349969970d68748cfa85c671bebeb` |
| N029 | [04_listas.md](../prueba/04_listas.md) | 2026-12-14 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N055 | [16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N067 | [21_duplicacion.md](../prueba/21_duplicacion.md) | 2026-12-14 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N082 | [28_mezcla.md](../prueba/28_mezcla.md) | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| V188 | [relleno.md](../../objetivo_2/forma/relleno.md) | 2026-12-13 23:17:24 | `35a538d88fdc4ae93e57544c523271a227594da367cb53df29647c9d7f6a3a9e` |
