# Revisión independiente de [323] · Transiciones marcadas y parada

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [323](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md), SHA-256 55afe5052117095f75015b21e6ae532064a5f7e9b249313b1a25a40588ea0a99. Frente a la versión 65a2817393966383 se precisó en §1 la elección del radio común. El alcance es correcto. No encontré brechas en (1)–(4), la parada ni el balance de costos. La primera línea de [305, (1)] se obtiene en el rango pedido. La segunda línea de [323, (1)] es una estimación sobre la esperanza condicional de la etiqueta. El traslado a las funciones de alturas de [305] sigue siendo un paso aparte.

## 1. Alcance y fuentes

Tomo [322, (1)–(4)](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md), 3e976362cd99989f, como hipótesis. Cotejé [254, §1](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, [276, §§1,3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f, [304, §1](304_transporte_de_ventanas_a_precios_reducidos.md), 570a3d53be911229, [305, (1)](305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md), b475554bbd3bd301, [306, (1),(6)](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), 0694ac8c487c7e4c, y [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077. Para la selección de descendientes y las integraciones usé [318, §§1–4](318_las_celdas_y_sus_datos_exteriores.md), 32f6ab8406b10f66, [319, §§1–2](319_sustitucion_en_una_celda_y_dos_inserciones.md), 651f97611050334e, [320, §4](320_dos_exteriores_y_una_muestra_de_referencia.md), fbbac1273ed2462d, y [321, §§1–2,4](321_las_dos_hileras_y_la_identidad_de_contactos.md), 790229f56c92dbda. Los identificadores abreviados son prefijos SHA-256.

En lectura comparé [50, líneas 2–79](../../avances/auditoria_kpz/prueba/50_acoplar.md), c89f0de35a31b252, y [la versión archivada](../../avances/auditoria_kpz/revisadas/50_acoplar_v1.md), 09bd61275e84ed8a. La única diferencia es el argumento de continuidad absoluta de la línea 52. [La segunda lectura, §§2–4](../../avances/auditoria_kpz/lecturas/parada.md), 031c7d588cc22c4f, verifica la versión anterior e incluye ese argumento. [La lectura posterior, línea 95](../../avances/auditoria_kpz/lecturas/browniano.md), 6d142f9c97972021, identifica el añadido. Las constantes y leyes necesarias en el eje provienen de las notas locales.

Fijo $0<\eta<1/1000$ y uso el mismo $W$ de [320]–[321] en las dos listas, en todas las masas y en la información de [322]. A precio físico común se tiene el mismo $M=c^{-1/2}$. Los tiempos reducidos son los físicos divididos por $M^2$. Las áreas de contacto y los incrementos de las palabras se siguen calculando en alturas enteras. El número de celdas o niveles en las exclusiones nulas es numerable a parámetros fijados.

## 2. Transición y dominación condicionada

Para la madre $C$ con exterior $o$, escribo $u_D$ para los relojes ordinarios de $U_C\setminus U_D$, donde $D$ es una hija de nivel $j-k$. Por partición de los puntos de $C$ y Tonelli,
$$
 \sum_{D\subset C}\int m_D(o,u_D)\,\mathbb P_{U_C\setminus U_D}(du_D)=m_C(o).
$$
El interior de $U_D$ ya se integra en $m_D$. No importa que los recintos de distintas hijas se solapen. La partición es de las celdas de los puntos, con la convención semiabierta. Éste es el numerador de la transición [322, (2)], normalizado por $m_C$ cuando es positivo y finito. La hija determina la madre y el exterior anterior por restricción. En particular, las transiciones a cualquier distancia son consistentes con los pasos de uno en uno.

Para dos exteriores regulares de [321], sea $\rho$ la medida de los dos datos hijos restringida al éxito del acoplamiento ordinario. Su masa es al menos $p_*$. Al proyectar contra $\psi\ge0$ de una marginal y soltar el éxito, el mayorante sólo lee el relleno ordinario de esa madre y su exterior. En efecto, aun dado el par de exteriores, el relleno marginal final tiene la ley ordinaria. Esto incluye el nuevo sorteo cuando falló la referencia de [320]. El mayorante es la esperanza del test en las separaciones de la celda.

Si $(t,i-t)\in D$ registra la separación por su fila inferior, la marca a quitar está en $(i+1,t)$. Sus coordenadas relativas a la hija satisfacen $|s_D|\le1/2$ y $|x_D|\le1/2+1/R_{qS}<W$. Borrarla conserva los exteriores tanto de $D$ como de $C$. En el test se conserva la celda del punto de inserción, sin volver a buscar la separación después de borrar. Con el predecesor inferior, [276, §3] da $B_{0n}\ge1$ en el fondo sin esa marca cuando al agregarla se produce la separación. Como $B_{0n}\le2I$, Mecke en [306, (6)] da en la marginal considerada
$$
\begin{aligned}
 \rho_i(\psi)
 &\le 2\sum_{D\subset C}M^2\int_{t<0}\sum_{b:(t,b-t)\in D}
   \mathbb E_{U_C}\!\left[\psi(D,\mathcal O_D)I(b,t)\right]\,dt\\
 &=2\sum_{D\subset C}\int\psi(D,o,u_D)m_D(o,u_D)\,
                  \mathbb P_{U_C\setminus U_D}(du_D).
\end{aligned}
$$
Aquí se usó $b$ como fila de integración. La intensidad $M^2dt$ de la marca coincide con la del punto en $m_D$. No queda factor de escala. Para la versión condicional basta multiplicar la desigualdad ordinaria por cualquier indicador del exterior materno, inalterado en la operación. Se fija un conjunto de exteriores de medida plena para el álgebra generadora numerable de tests del dato hijo. La extensión por clase monótona vale porque la medida de separación y la de masa son finitas en esos exteriores. Esta selección se hace en cada marginal y admite parejas singulares respecto del producto.

Para $\psi=1$ se obtiene $p_*\le2m_C$ antes de dividir. Queda (4) y, poniendo $\gamma=\rho/(2\max(m_1,m_2))$, se tiene $\gamma_i\le\Pi_i$ y $s=\gamma(1)\in[p_* /(2\max(m_1,m_2)),1]$. Cada resto marginal tiene masa $1-s$. El producto dividido por $1-s$ completa las dos transiciones cuando $s<1$ y se omite cuando $s=1$. Las decisiones por listas de [321] y las integraciones de Poisson definen núcleos medibles. Para la parte aceptada cada masa hija es positiva y finita casi seguramente por dominación por la transición marcada.

## 3. Comparación de las etiquetas en la parte aceptada

La separación que se usa para elegir las dos hijas es la anterior a la sustitución. Las hijas se corresponden porque la traslación de las madres preserva las subdivisiones. Por [319, §1] su losa está dentro de la losa media y su recinto dentro de $|x|\le1/2$ de la madre a $q$ pequeño. Las condiciones de [318, §2] aseguran que ambas celdas quedan enteramente antes del presente. La traslación es entera en filas y preserva el conteo y $M^2dt$ en todo el dominio de integración.

En cada realización del éxito materno se usa un relleno fresco común de las dos hijas para calcular integrales. El ensayo $F_j$ depende sólo de los relojes en la banda $|x|\le2$ de la madre durante la losa de la hija, que queda compartida también en la parte exterior al relleno. El mismo fallo rige para las dos muestras. Fuera de él [321, (1)] identifica los dos integrandos $I$ y los dos $IZ_*=B_{0n}/2$ con sus destinos respectivos, para todo punto admisible. La exclusión de épocas ya marcadas no afecta las integrales. No se condiciona el relleno en conservar una separación ordinaria.

Llamo $a,b$ a las integrales buenas comunes de $I,IZ_*$ y $m'_i$ a las masas totales de las hijas. Se trata de funciones de los datos hijos al efectuar la integración. La igualdad obtenida antes de proyectar vale casi seguramente para la proyección de $\rho$. Para $a>0$ se tiene $z=b/a\in[0,1]$ y
$$
 1-r_i=a/m'_i,\qquad g_{j-k}^{(i)}=(1-r_i)z+e_i,
                     \qquad 0\le e_i\le r_i .
$$
Luego $|g_{j-k}^{(i)}-z|\le r_i$. Si $a=0$ se tiene $r_1=r_2=1$. Esto da (3) sin suponer que las masas totales de ambas hijas coincidan ni que la probabilidad marcada de fallo condicional a la aceptación sea pequeña.

## 4. Leyes de las exploraciones y parada

Escribo $\mathcal H_t$ para la historia conjunta después de $t$ pasos y $L_t$ para el índice actual. Se incluyen los indicadores ya revelados. Después de parar se continúa con transiciones verdaderas hasta $j_1$ y se congela. Tanto $L_t$ como $L_{t+1}$ son conocidos antes del siguiente sorteo. La marginal del paso está dada por $\Pi_{L_t,L_{t+1}}$ al promediar **también el indicador nuevo**. Si un bit justo tiene parte de éxito $\delta_1/2$, condicionarlo en el fracaso da el bit cero con certeza. Es por tanto indispensable llevar el indicador nuevo en esta integración.

Para una marginal sea $\mu_j$ la ley marcada original del dato en $j$. Si $\mu_\ell(A)=0$, la identidad $\mu_j\Pi_{j,\ell}=\mu_\ell$ implica $\Pi_{j,\ell}(G_j,A)=0$ para $\mu_j$-casi todo dato, para cada $j>\ell$. Por inducción en $t$, la medida del dato visitado junto con $L_t=j$ es absolutamente continua respecto de $\mu_j$. Basta descomponer según $L_t,L_{t+1}$, aplicar la afirmación anterior y sumar en los posibles niveles de partida. Restringir después a un indicador sólo reduce esa medida. Esto controla las excepciones marginales de las versiones, aunque la pareja de datos pueda tener ley singular.

Para un test acotado $\psi$ en $j_1$ sea $h_j=\mathbb E_{\nu^{(i)}}[\psi(G_{j_1})\mid G_j]$ en la marginal elegida. Se obtiene
$$
 \mathbb E[h_{L_{t+1}}(G_{L_{t+1}})\mid\mathcal H_t]
  =(\Pi_{L_t,L_{t+1}}h_{L_{t+1}})(G_{L_t})=h_{L_t}(G_{L_t}).
$$
La igualdad final es la torre bajo la ley original, válida por la continuidad absoluta comprobada. Tras $j_0-j_1+1$ pasos la igualdad de esperanzas para todo test da la ley $\mu_{j_1}$. El dato terminal determina toda la lista de niveles superiores. Como cada transición conserva las restricciones previas, esta reconstrucción coincide con los datos visitados. Se obtiene la ley de cada lista completa, incluidos los niveles omitidos. No se usa independencia entre listas finales.

El número de pasos hasta aceptar o agotar la distancia es un tiempo de parada acotado en la filtración $\mathcal H_t$. $J$ es el nivel alcanzado en ese paso. Aplicando el cálculo anterior a $\psi=g_{j_1}$ se tiene $h_j=g_j$ por la torre. La parada acotada de la diferencia de las dos martingalas y Jensen condicionada en el par inicial dan la desigualdad entre las dos esperanzas de valores absolutos de §4.

## 5. Frecuencia, tres exponentes y conclusión

Como $N'=\log_2 n'\in[N,N+1]$, el intervalo de $j_1$ a $j_0$ está en ambas bandas. Su longitud en pasos es $3N/20+O(1)$ y $2^{j-k}\ge2^{j_1}$ en cada intento. Así se cumplen los mínimos de duración de [321]–[322] y $q=2^{-k}$ tiende a cero. La excepción exterior de [318, (2)] cuesta $C\exp(-d'N/\log N)$ y admite el presupuesto $2\eta N$ en cada lista. Para $k=\lceil N^\alpha\rceil$, $t_*=N^\beta$, los demás costos son los siguientes.

1. Por [322, (3)] el exceso de masa en algún índice cuesta $CN\exp(-dN^{\beta/3})$. El umbral está en su rango de potencias fijas de $N,N'$.
2. Si faltó el éxito y se cumplieron las frecuencias, a lo sumo $4\eta N$ niveles se consumieron en descensos unitarios antes de parar. Quedaron menos de $k$. Hubo al menos $(j_0-j_1-k-4\eta N)/k\ge d_0 N^{1-\alpha}$ intentos. Sea $A_m$ efectuar y fallar los primeros $m$ y $D_m$ alcanzar el inicio del intento $m$. Como $D_m\subseteq A_{m-1}$, por la torre al inicio de cada intento se obtiene
$$
 \Pr(A_m)\le(1-p_* /(2t_*))\Pr(D_m)
           \le(1-p_* /(2t_*))\Pr(A_{m-1}).
$$
El costo es $C\exp(-dN^{1-\alpha-\beta})$ más las excepciones de frecuencia y masa sumadas aparte. En la recurrencia no se impone la frecuencia futura.
3. Si se acepta desde $j$, las masas maternas son $\ge p_*/2$ y $J=j-k$. Por (3) se puede soltar el resto de condiciones de aceptación conservando ese umbral en cada sumando no negativo de su lista completa. Como la madre se lee en el dato hijo,
$$
 \mathbb E_{\nu^{(i)}}[\mathbf1_{\{m_{C_j}\ge p_*/2\}}
                      \nu^{(i)}(F_j\mid G_{j-k})]
      =\nu^{(i)}(m_{C_j}\ge p_*/2,F_j)\le C 2^{-k}
$$
por [322, (4)] con $h=1$. La unión suma a lo sumo $CN\exp(-dN^\alpha)$. No se divide por la probabilidad de aceptar ni de visitar ese nivel.

Con $\alpha=1/5$, $\beta=3/5$, los tres exponentes son $1/5$ y los factores $N$ se absorben reduciendo $d$. En ausencia de aceptación la diferencia de etiquetas cuesta a lo sumo uno. Por parada resulta la cota de §4 para la diferencia inicial. Tomar medias y usar [306, (1)] cuesta el factor $2\mathfrak m_n\mathfrak m_{n'}/j_p\le C$ al pasar a la diferencia de masas. Para $n'=n$, Jensen dado el primer dato reemplaza la segunda etiqueta inicial por su media porque ambos datos iniciales son independientes. Esto prueba las dos líneas de (1).

En la parametrización de [305] basta tomar $M=v'(M_0z)^{-1/2}\asymp M_0$ según [307, §1] y usar el mismo valor en ambas distancias. La masa física no cambia. Como $\exp(-dN^{1/5})=O((\log(2+n))^{-1024})$, queda la primera comparación de [305] sin usarla como premisa.
