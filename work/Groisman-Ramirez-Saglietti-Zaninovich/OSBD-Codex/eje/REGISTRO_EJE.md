# Registro de OSBD cerca del eje

Agregar entradas en orden cronológico. Para retomar, leer primero la última y abrir el archivo al que remite.

## 13 de diciembre de 2026 · Traspaso inicial

- **Estado heredado.** [E15] §§11–15 propone TW y campo bilateral para $a<13/17$, un signo para $a<27/35$ y control individual hasta $a<15/19$ en el tramo nuevo. Los resultados dependen de lemas previos. No se hizo una auditoría integral en este traspaso.
- **Comprobado para el arranque.** Reducción condicional a (Media), contraejemplo finito de seis filas, aritmética racional de potencias y cálculo de cola en caja determinista bajo los insumos identificados en [PRIMER_PROBLEMA_EJE.md](PRIMER_PROBLEMA_EJE.md).
- **Abierto.** No se ha probado la mejora a $651/851$. La copia directa de §11 pierde $\ell^{1/300}$. En §14 las cajas grandes requieren una cola cuadrática con término lineal mejorado.
- **Primera tarea concreta.** Tras revisar (UnP) y (B), reconstruir para $\ell^{11/5}\le M'\le C\ell^{117/50}$ la descomposición $N_J-p|J|=Z+R_0$ del final de §4, con sus márgenes y pendientes. Ver si (ColaM) se aplica tras cada recorte determinista. Seguir con (Hip+) y el paso a extremos móviles. En paralelo conceptual, examinar si la media con signo de los incrementos del híbrido evita el costo de sumar sus partes positivas.
- **Obras de referencia.** [Traspaso](TRASPASO_EJE.md), [fuentes](MAPA_EJE.md) y [objetivo](GOAL_EJE.md). Guardar el desarrollo de la primera prueba en `avances/`.

En las próximas entradas indicar fecha, archivo, resultado y estado, dependencias pendientes, efecto sobre cada umbral y próximo cálculo.
## 13 de diciembre de 2026 · Dos omisiones a escala de separación

[01, §§1–5](avances/01_dos_omisiones.md) conserva el casi empate de [E15, (ParS)] tras variar el número de marcas y vuelve a muestrear las bandas de omisión. El cálculo da $b^{11}\ell^{-2+\epsilon}/s_h$ para el ensayo triple, $\mathbb E(E_k-S_k)_+\lesssim_\epsilon\ell^\epsilon(\ell+Q\ell^{-5/6})$ y costo interior $q_M\ell^{-5/6+\epsilon}$ en arcos de hasta $2\ell$ filas. Bajo [E15, (B)] extendería el signo inferior hasta $a<7/9$. Se remitió a revisión adversarial independiente, con los insumos de [34], [T] y [D] indicados. Sigue la inducción para amplificar cotas en media a cotas simultáneas y cobrar los arcos largos conservando un corte. El ejemplo de seis filas de la introducción se reprodujo y se verificaron las copias por SHA256.
## 13 de diciembre de 2026 · Amplificación y cobro de arcos largos

[02](avances/02_induccion_cajas.md) propone una prueba condicional de $\mathbb E|E_k-\kappa Q+b_PR|+\mathbb E|E_k-S_k|\lesssim_\epsilon Q\ell^{-5/6+\epsilon}$ para $\nu\ge3$ fijo. Requiere (I) a extremos fijos, [01] y la geometría precisada en §1. En §§3–5 se amplifican cotas de centros interiores con truncamiento simultáneo obtenido a alturas menores. Tras conservar un solo corte, se paga dos veces la raíz en el numerador de la anticoncentración y se divide por $s_m$. En §6 se sustituye el híbrido por convexidad de $v$ y dos tangentes libres para pendientes extremas. El argumento con [E15, §12] solo daría potencia $3/4$ y techo $27/35$, con [01] daría $7/9$. En revisión independiente. Falta reconstruir (I) para alturas desde cualquier $\ell^{1+\zeta}$ hasta $\ell^Y$, $Y<8/3$, verificar la geometría y consolidar la transferencia. La vía del ensayo inicial que requería cola cuadrática queda desplazada por la prueba en primera media.
## 13 de diciembre de 2026 · Dictamen de 01 y puente de tres conteos

[Revisión independiente de 01](avances/revision_01.md) sin fallas decisivas bajo los insumos indicados. Se incorporaron sus dos precisiones. [03](avances/03_puente_todas_las_escalas.md) deja libre el total del reloj intermedio para obtener un único cociente de prefijo corto en todas las ventanas polinómicas, con error $K(H^{-1/2}+(1+j)^{-1})$. El §4 evalúa $G_1$ por telescopaje y reconstruye $\kappa,b_P$. [verificar_puente.py](avances/verificar_puente.py) pasó la enumeración y 60 filas de las identidades exactas. La prueba asintótica es la de la nota. Sigue aplicar (8) con fallo de una ventana mayor y comprobar (I). Revisión de 03 pendiente junto con esa aplicación.
## 13 de diciembre de 2026 · Costos individuales y selector

[04](avances/04_costos_y_omision.md) propone (CI) para $\ell^{1+c}\le M\le\ell^Y$, $Y<8/3$, en interiores deterministas. La prueba invierte el prefijo y recupera el último cruce, usa dos retornos en un radio en filas y [03, (8)] sin condición sobre la deriva relativa a la ventana. El error de promediar por Taylor es de orden $\ell^\epsilon\sqrt{M/\ell}$. En revisión independiente junto con [03]. Sigue reconstruir la media del valor absoluto del conteo centrado en todo ese intervalo de alturas y revisar los insumos restantes.
## 13 de diciembre de 2026 · Conteo interior y advertencia sobre [T]

[05, (N)](avances/05_conteo_interior.md) reconstruye $\mathbb E|N_J-p|J||\lesssim_{\log}\sqrt q$ para $M\in[\ell^{1+c},\ell^Y]$, $Y<8/3$, con el pivote del proceso marcado. En la fibra inicial mala se retira el pivote y se usan los dos ceros y la repulsión cúbica. Junto con [03, (13)] y [04, (CI)] da [02, (I)] bajo los insumos declarados. En revisión independiente.

[Revisión de 02, §7](avances/revision_02.md) halló una inclusión determinista falsa al pasar de conexiones cruzadas disjuntas en marcas a conexiones ordenadas en [T, §4]. La palabra $2^N3^N1^N2^N1^N$ da déficit inicial cero y ordenado al menos $N/4$. En [02, §2] alcanzan tres brazos geométricamente disjuntos, conservados al recortar. Se revisa esa reparación y la prueba alternativa de [revisión de 02, §§8–9] de exponente $1.01$. La inducción y el cierre físico bajo los insumos especificados pasaron la revisión. Sigue la transferencia puntual y uniforme.
## 13 de diciembre de 2026 · Comparación simultánea con la semilla

[06, (3)](avances/06_puntaje_y_campo.md) obtiene error $\ell^\epsilon(1+\sqrt{M/\ell}+M\ell^{-11/6})$ con excepción de potencia arbitraria en todas las cajas de pendiente $\lambda\asymp\ell$ de una ventana polinómica. El nuevo puntaje hereda el sentido de la restricción, paga reparaciones realizables y se amplifica en la primera inducción de [02]. Hay una escalera terminal para completar incluso la última visita. Esto evita tanto [M, Teo. 3.3] como la bisección de [K]. [06, §§4–5] da TW GUE y campo reiniciado con los dos signos para $a<7/9$, bajo los insumos indicados y pendiente de revisión. [Revisión de 03 y 04](avances/revision_03_04.md) sin fallas decisivas. En [05] se incluyó el índice $j=-1$ para el techo en la primera barrera futura. Siguen la auditoría de tres brazos, la consolidación y una comparación centrada en la forma física a escalas mayores.
## 13 de diciembre de 2026 · Brechas a un tiempo y recortes

[07, (B3)](avances/07_tres_brazos.md) propone $K\delta^{9/8}$ para tres brazos en ventanas polilogarítmicas. Usa [revisión de 02, (R3)], repulsión conjunta (P3) a un tiempo por MTP$_2$ retirando el cuadrado entre primera y tercera partículas, y remuestreo de dos puentes en una o dos ventanas. §6 reduce la entrada de tres líneas a la tensión escalar usando la diagonal de Charlier, a partir de [revisión de brazos](avances/revision_brazos.md). No necesita el paso falso de [T] ni la convergencia de rango múltiple. En revisión independiente. [Revisión de 05](avances/revision_05.md) favorable tras corregir el índice $-1$. Incluye una prueba de duración desde la cola escalar y una alternativa para el costo de la isometría. Sigue reducir la geometría restante a esos mismos insumos.
## 13 de diciembre de 2026 · Reducción geométrica y topología

[08](avances/08_geometria_minima.md) sustituye la cadena de geometría de enlaces por la curvatura exacta y una malla de $\lceil\Lambda\rceil$ tramos en (Sep) con $\delta=\Lambda^{-6/5}$. La prueba de (SP) usa [07] y sólo la fibra inicial de [05]. En revisión independiente. [Revisión de 06](avances/revision_06.md) favorable a (1)–(6) bajo los insumos. Se corrigió el sentido de la convergencia localmente uniforme en ley en [06, §5], pues un campo con saltos aleatorios puede no definir una ley boreliana para la métrica uniforme. Quedan el supremo crudo en el acoplamiento, la aproximación simultánea por interpolación continua y la convergencia débil de ésta. Siguen la consolidación y la variación de la media física al cambiar el tamaño de bloque.
## 13 de diciembre de 2026 · Proyecto de centrado por bloques completos

[Revisión de 07](avances/revision_07.md) favorable a (B3) y la vía escalar. [09](avances/09_plan_forma_fisica.md) registra una estrategia para superar $7/9$, todavía sin afirmar la nueva potencia. Se imponen cortes de la canónica en bloques de $r$ filas. El término con signo es la diferencia del defecto realizable y los costos individuales locales. Se quita una banda completa, se traslada el sufijo y se selecciona el máximo de las dos caras exteriores sin leer la banda. El retorno de ese máximo y una comparación de dos meandros podrían proporcionar la media local y el control de la suma con un test retrasado. Las particiones completas evitan un problema de compatibilidad de visitas en radios superpuestos. Sigue formalizar el precio de un corte y la ley al reinsertar la banda.
## 13 de diciembre de 2026 · Manuscrito para $0<a<7/9$

[Manuscrito consolidado](avances/manuscrito_7_9.md), [portada](avances/portada_7_9.md), [generador](avances/consolidar.py). Las pruebas de [01]–[08] se incorporan como ocho capítulos. El rango supera $13/17$ y $27/35$. Se mantiene como entrada la ley puntual de Poisson LPP [M, (3.1)] y para el paisaje su convergencia [M, Prop. 14.14]. Los dictámenes corresponden a las nuevas pruebas, sin cotejo de publicaciones externas. Se incorporaron las precisiones de [revisión de 08](avances/revision_08.md) sobre la altura necesaria de (OC), la pendiente de los gradientes y el campo. La comparación simultánea tiene cualquier potencia de excepción, con pérdida $\ell^\epsilon$. El campo crudo converge uniformemente sobre compactos en probabilidad en el acoplamiento y las interpolaciones en ley en la topología localmente uniforme. No se alcanza la igualdad. Se volvieron a verificar las copias y [verificar_puente.py](avances/verificar_puente.py). La investigación continúa por [09](avances/09_plan_forma_fisica.md).
## 13 de diciembre de 2026 · Costo de imponer un corte

[10](avances/10_cortes_canonicos.md) prueba (1) para intervalos a partir de la comparación simultánea de visitas completas (D), para un centro con módulo (V). Se imponen cortes de la canónica madre en un árbol hasta hojas de $r\asymp\ell^\alpha$, $1<\alpha\le3/2$. En $M\le\ell^3$ el costo esperado es $\lesssim_\epsilon\ell^\epsilon q_M(s_r^{-1}+(1+q_M\ell^{-2\xi})\ell^{-5/4})$. El segundo término procede de la máxima escala de separación obtenida con déficit físico bruto. El puntaje $F_i$ de cada hoja es local y su media absoluta, incluso con supremo de extremos en celdas características, cuesta $\ell^\epsilon q_r\ell^{-5/6}$. [06] aporta el caso de arranque $\xi=5/6$. En revisión adversarial. Sigue la ley de reinserción de una banda de $9r$ filas y el promedio de los $F_i$. No se ha aumentado aún el rango de $7/9$ con [10].
## 13 de diciembre de 2026 · Suma de costos individuales hasta $\ell^3$

[11](avances/11_dos_retardos.md) lleva la cota de media absoluta $\ell^\epsilon\sqrt{M/\lambda}$ de [04] y [05] hasta $M\le C\ell^3$ por dos retardos en el argumento de Taylor. El cambio a lectura corta en la porción reciente del prefijo se paga intercambiando las sumas y aplicando (SP) a los pesos posteriores. En revisión independiente. Esta cota para $S_J$ no basta para el costo físico $D_J$. Sigue el cálculo de la media de reinserción del puntaje con signo de [10].
## 13 de diciembre de 2026 · Ley de reinserción y retorno conjunto

[Revisión de 10](avances/revision_10.md) favorable con árbol determinista. [Revisión de 11, §4](avances/revision_11.md) certifica la extensión de la prueba de [05, (N)] hasta $C\ell^3$. [12](avances/12_reinsercion.md) prueba, para una banda de $9r$ filas y un puntaje de media absoluta en celdas $\ell^\epsilon g$, un error $\ell^\epsilon g(r/m)^{1/3}$ en la media centrada contra cualquier test de módulo uno leído hasta $m$ filas antes. El centro es una esperanza de reinserción entre dos pares de Poisson en orden débil con transformación armónica. Se elige el mayor radio admisible para leer el prefijo y se prueba (15) para la intersección de un retorno y un fallo del radio. El telescopado de las ventanas da también el módulo en la pendiente. Para [10, (7)] basta $m\asymp\ell^2$ con $r\asymp\ell^{3/2}$. En revisión independiente. Sigue el control de la suma de bloques mediante la descomposición de la derivada en retardos diádicos.
## 13 de diciembre de 2026 · Sumas simultáneas de puntajes

[13, (1)](avances/13_sumas_canonicas.md) da error simultáneo $\ell^\epsilon(L+\sqrt{ngL}+n^{2/3}g)$ para $n$ puntajes de tope $L$ y media de supremo $g$ en las celdas de [12]. Se usa Taylor con todos los retardos diádicos, el paso de la cota simultánea a la primera media en la misma altura y una concentración independiente por clases para la altura siguiente. En revisión. La estrategia ahora es descomponer directamente el costo de visitar todo en costos de bloques pequeños menos incrementos de cortes diádicos. Para llegar a alturas de hasta $\ell^{9/2-\delta}$ se buscará separar una rival de visitas de la canónica aun si su déficit bruto ya no es pequeño, imponiendo varios cruces a la vez. No se ha demostrado aún la nueva comparación.
## 13 de diciembre de 2026 · Separación tras liberar visitas

[14, (1)](avances/14_separacion_visitas.md) da separación a distancia $w_h\ell^{-\eta}$ en al menos $h\ell^{-\eta}$ cortes de una excursión sin marcas comunes si la precisión $B_h$ de los déficits de visitas es menor que $s_h$ con margen de potencia. Se conservan nueve cruces a la vez. Dos tramos con encuentros permiten el injerto de costo pequeño en (3). Si no, al menos siete de los ocho exigen dos brazos disjuntos, de costo $d^{3/2}$ cada uno en celdas de ancho $d$ relativo. En (6) se pagan las nueve celdas. Se promedian todas las elecciones de cruces en los hijos de cada grupo. (7) quita el tope de escala de [10], con una hipótesis de margen en los padres pequeños. En revisión. Sigue construir el centro por sumas canónicas de incrementos y verificar las dos direcciones de amplificación.
## 13 de diciembre de 2026 · Centro en una caja auxiliar

[Revisión de 12](avances/revision_12.md) favorable al orden de cuantificadores que fija la precisión antes del horizonte. Se aclararon el exterior de cada cara, los lados y la mensurabilidad conjunta. [Revisión de 13](avances/revision_13.md) favorable. [15](avances/15_centro_canonicidad.md) usa una esperanza truncada de las visitas de $R$ filas centrales en una caja libre determinista de $\lceil\ell^{120}\rceil$ filas, sin dependencia en los parámetros de pérdida. Bajo (2) hasta $R$ diádico, $R\le\ell^3$, prueba su módulo de pendiente, la suma simultánea de los costos de cualquier tira interior de bloques y el signo alto global, por telescopado de [10, (3)]. En revisión independiente. Sigue el signo bajo en dos etapas con cortes de orden $\ell^{8/3}$ y $\ell^3$.
## 13 de diciembre de 2026 · Comparación en dos etapas

[16, (1)](avances/16_dos_etapas.md) propone error simultáneo $\ell^\epsilon(1+\sqrt{H/\ell}+H^{2/3}/\ell)$ para todos los intervalos de visitas, con centro $v^{(3)}$ de [15, (1)] y toda altura $H\le\ell^Y$, $Y<9/2$. La etapa A usa $R_{8/3}$ y la cota previa para el precio de imponer cortes hasta $\ell^3$. La etapa B usa $R_3$ y la cota simultánea ya alcanzada para obtener una primera media de menor pérdida a esa misma altura, antes de amplificar. La identidad $q_h h^{-2/3}/s_h=\ell^{-3/2}$ entra en el precio de todos los cortes grandes. Las notas [14]–[16] están en revisión. Sigue la comparación de perfiles y el campo, con atención a la variación lineal del centro.
## 13 de diciembre de 2026 · Transferencia propuesta a $a<9/11$

[17](avances/17_campo_9_11.md) transfiere [16, (1)] al defecto del plano y de la semilla, a TW GUE y al campo reiniciado, con centro puntual $t+2\sqrt{tk}-k\mathfrak v_\ell(\ell)$ y centro de campo corregido en $-K\mathfrak v_\ell(\ell)(t-s)$. El centro usa la esperanza física finita de [15, (1)] con $R=R_3$. Se mantienen los límites de Poisson de [M] como entradas. Las pruebas están en revisión independiente. La razón $K^{1/3}/\ell^{3/2}$ aparece tanto en el error de [16] como en la variación del centro. Para seguir se estudiará la cancelación de la deriva y el centrado lineal por pendiente local.
## 13 de diciembre de 2026 · Densidad de omisiones y duración

[Revisión de 14](avances/revision_14.md) y [revisión de 16](avances/revision_16.md) favorables. Se aclaró el uso del tamaño pequeño hasta $4\ell$. La [revisión de 15](avances/revision_15.md) acepta el centro. [18](avances/18_conteo_con_duracion.md) propone la cota $\ell^\epsilon\sqrt q$ para $N_J-p|J|-p'(V_J-\lambda |J|)$ hasta $M\le C\ell^6$ en cajas deterministas. Se restringe la fibra en la comparación energética, se suman todas las longitudes de salto con doble cero en $p$, y se cobra el mal tubo primero por el volumen de pivotes en tiempo y después por una malla de paso $n\lambda$. En revisión. Sigue el costo individual con retardo grande y la variación de los puntajes de corrección al cambiar la pendiente.
## 13 de diciembre de 2026 · Manuscrito para $0<a<9/11$

[Manuscrito consolidado](avances/manuscrito_9_11.md), [portada](avances/portada_9_11.md), [generador](avances/consolidar.py). Los 15 capítulos incorporan las pruebas revisadas desde los dos signos de $7/9$ hasta $9/11$, incluido $15/19$. [Revisión de 17](avances/revision_17.md) favorable con las precisiones incorporadas sobre el acoplamiento por evaluaciones numerables, $K$ real y el alcance de la cota de variación. Se verificó la integridad de las copias. El centro completo es una esperanza finita de visitas entre cortes de la canónica, no se reduce a los dos términos de la expansión explícita. Se mantienen [M, (3.1)] y [M, Prop. 14.14] como entradas. Continúa el trabajo hacia $6/7$ por [18], la estimación del costo individual con peso en la cercanía de pisos y la separación de los costos de visitas completas de los de un intervalo. El objetivo $a<1$ queda abierto.
## 13 de diciembre de 2026 · Programa para $a<6/7$

[Revisión de 18](avances/revision_18.md) favorable en su rango. Se aclaró la escala $n_0$ al localizar el pivote. [19](avances/19_plan_duracion.md) registra un plan para $Y<6$, aún sin afirmar la nueva potencia. Incluye los costos individuales locales con dos cambios de radio, la suma centrada en la duración, la función afín sustraída para cada rival y el cierre sólo para visitas completas. El resultado firme sigue en [manuscrito para $9/11$](avances/manuscrito_9_11.md). Continúa el cobro conjunto de la omisión y el fallo de pisos.
## 13 de diciembre de 2026 · Pisos con peso y costos localizados

[20](avances/20_pisos_y_costos.md) obtiene (1) cobrando la brecha pequeña en una copia de la banda de omisión. Por sí sola la cota no basta en la ventana máxima. Se incorpora la separación de pisos al test de radio y se cobra el retorno conjunto por (5), conservando la brecha con umbral ampliado en las imágenes del reparto binomial. Así se propone (3) con error $\ell^\epsilon q_M/s_m$ hasta radios comparables con $M$. El paso al costo en radio $r$ se hace en (8) por diferencias de radios contra cada test. En revisión. Siguen las dos sumas canónicas centradas, su ley en la caja auxiliar y la corrección afín para las visitas.
## 13 de diciembre de 2026 · Dos sumas centradas en la canónica

[21](avances/21_sumas_con_duracion.md) plantea el control simultáneo del conteo y de los costos localizados en toda tira de $u\le\ell^6$ filas, con error $\ell^\epsilon(1+\sqrt{q_u})$ y término afín $d(\lambda)(V_J-\lambda u)$, $d=\kappa p'$. Para el segundo puntaje se separan todos los retardos de la derivada y se usa $B(k)/s_k\le C$. Se distingue la estimación auxiliar de la media por fila en altura $\lceil\ell^{120}\rceil$. En revisión. Siguen el costo de visitas con la corrección afín a cada rival y el precio de imponer cortes entre ellas.
## 13 de diciembre de 2026 · Visitas con corrección afín

[22](avances/22_visitas_afines.md) propone $T_I^\tau$ en (1), con un término afín en la duración que se resta a cada testigo. La visita se puede eximir en una fila de ancla sin retirar el término de duración. Bajo (D) sólo para visitas completas y (A), se controlan esos intervalos en (2). Las sustracciones se cancelan entre los ocho tramos liberados y en el cálculo del testigo de un corte. Para un intervalo parcial (7) conserva una constante que se evita cuando se exigen todas las visitas en (8). En revisión. Siguen la media finita identificada hasta $R<\ell^6$, la iteración de alturas y el campo con término lineal corregido.
## 13 de diciembre de 2026 · Jerarquía con sustracción afín

[23](avances/23_jerarquia_afin.md) propone (3) para el centro físico de [15, (1)] a tamaños $R$ comprendidos entre los diádicos de exponentes tres y seis, cuando ya se conoce (1) y el centro previo satisface (A). El caso de arranque usa [16] sin presuponer (A). Los costos localizados, $F_i$ y los incrementos se suman por [21] y [13]. En la comparación de centros se promedian bloques sucesivos de la caja auxiliar para que se sume su duración. La conclusión incluye el signo superior hasta $\ell^6$. En revisión. Sigue recuperar el signo inferior iterando el mapa $P\mapsto 2+2P/3$ desde abajo.
## 13 de diciembre de 2026 · Alcances de los lemas de duración

Dictámenes [20](avances/revision_20.md) y [21](avances/revision_21.md) favorables con sus entradas. Se añadió la prueba de [20, (6)] en las cajas de altura comparable con $\ell$ de los recortes y se precisó el uso de la prueba por fila en [21, §5]. La [revisión de 22](avances/revision_22.md) advierte que [22, (8)] sería falsa para alturas arbitrariamente cortas, con ejemplo en tres filas. Se explicitó en [22, §4] el supuesto $H\ge\ell^{1+c_1}$, usado ya en la prueba y en todas las aplicaciones. Las variantes adicionales de los dictámenes no se usan.
## 13 de diciembre de 2026 · Iteración con duración

[24](avances/24_iteracion_afin.md) propone pasar de $P$ a $P<Y<2+2P/3$ para el control bilateral del costo de visitas completas con error $\ell^\epsilon B_H$. Usa (5) para recuperar la primera media con pérdida arbitraria, conserva la duración al pasar a dos celdas en (6) y libera simultáneamente todas las piezas para (7)–(8). La recurrencia desde tres alcanza todo $Y<6$. En revisión. Sigue unificar el centro y controlar semilla y plano por la curvatura también para alturas superiores.
## 13 de diciembre de 2026 · Centro determinista de altura crítica

[25](avances/25_centro_y_curvatura.md) reemplaza los centros de [24] por una sola esperanza truncada en $\lfloor\ell^6\rfloor$ filas a extremos fijos. La tangente de [08] absorbe las piezas de pendiente no comparable y los errores cuadrático y lineal en el resto. Se propone (3) para $T^\lambda$, visitas completas y los dos signos de todos los perfiles en cualquier altura polinómica, con $W_M=1+\sqrt{q_M}+q_M\ell^{-5/2}$. La exención de la última fila en [22, (1)] permite cobrar toda la duración cuando el plano termina en $j$. En revisión. Sigue la transferencia al campo corrigiendo la tangente.
## 13 de diciembre de 2026 · Campo con corrección de la pendiente

[Revisión de 23](avances/revision_23.md) favorable para el centro y las tiras, con bilateralidad hasta $R$ y signo alto hasta $\ell^6$. [26](avances/26_campo_6_7.md) propone TW GUE y el campo reiniciado para $a<6/7$ con centro puntual $t+2\sqrt{tk}-k v_*(\ell)$ y pendiente del campo $\beta-d(\ell)$ en la variable física. Por [25, (2)] el residuo en escala de fluctuaciones se acota con pérdida arbitraria por $\ell^{-3/2}+K^{1/3}/\ell^2+K^{2/3}/\ell^4$. Se incluyen ambos redondeos, el alcance de los perfiles y la topología. En revisión. Sigue investigar comparaciones de leyes que no requieran el mismo libre macroscópico.
## 13 de diciembre de 2026 · Manuscrito para $0<a<6/7$

[Manuscrito consolidado de 23 capítulos](avances/manuscrito_6_7.md), [portada](avances/portada_6_7.md) y [generador](avances/consolidar.py). Las revisiones independientes [24](avances/revision_24.md), [25](avances/revision_25.md) y [26](avances/revision_26.md) aceptan las deducciones con sus entradas. Se aclararon en [25] los extremos marcados, donde la identificación de dos semillas sería falsa para $1211$, y en [26] el orden de la interpolación, la selección de perfiles y la reducción de $K$ real. Se verificó la integridad de las copias. El resultado incluye los dos signos, TW GUE y convergencia uniforme sobre compactos del campo reiniciado para toda sucesión con $0<a<6/7$ fijo. Usa [M, (3.1)] y [M, Prop. 14.14] como entradas, y el centro completo de [25, (1)]. El error en escala de fluctuación de la comparación con los mismos relojes pierde pequeñez en $\nu=6$. Continúa la investigación para $a\ge6/7$ sobre comparaciones de leyes y posibles nuevos acoplamientos cerca del eje.
## 13 de diciembre de 2026 · Estrategia en ley

[27](avances/27_plan_comparacion_leyes.md) registra por qué sumar en módulo, usar la raíz del número de bandas o repetir [12, (2)] con una primera variación no alcanza para exponentes arbitrarios. Se propone medir esperanzas de máximos con dos perfiles de extremos y un umbral. La [caracterización de Dauvergne y Zhang, Teo. 1.3](https://arxiv.org/pdf/2412.13032) podría entonces identificar el paisaje tras probar tensión. La prepublicación de Quastel y Sarkar consta como [retirada](https://arxiv.org/abs/2008.06584). Sigue una comparación por franjas libres entre sustituciones y el análisis del operador de primer orden. Estas ideas no modifican aún el rango de [26].
## 13 de diciembre de 2026 · Suavizado browniano

[28](avances/28_suavizado_browniano.md) propone compacidad en variación total del perfil de salida de una franja de LPP browniano, incluida la altura, para entradas independientes de máximo tenso en un compacto. Se usan la transformación a líneas ordenadas y los tiempos de entrada de [DOV, §§2–4, 7–8]. Para un número fijo de líneas se sincronizan las alturas antes de observar la salida mediante un desplazamiento de incrementos en un intervalo sin contactos. En revisión. Sigue deducir la ganancia para dos o más sustituciones en una distancia de leyes basada en máximos, antes de abordar la primera variación.
## 13 de diciembre de 2026 · Sustituciones múltiples

[29](avances/29_varias_sustituciones.md) propone la seminorma (1) y, por [28], la cota (3) sobre perfiles de salida en variación total. Con separadores libres entre las sustituciones, los términos con dos o más factores signados cuestan $o(1)\sum d_i$ para ventanas y número de bandas fijos. En revisión. (7) deja expuesto el costo de introducir separadores y la dependencia en el tamaño de las ventanas. El paso difícil sigue siendo la suma de las primeras variaciones, que exige localizar la perturbación también en la dirección transversal.
## 13 de diciembre de 2026 · Dictámenes del cambio de ley

Las revisiones de [28](avances/revision_28.md) y [29](avances/revision_29.md) son favorables. Se precisó la referencia de escala en [28] y el precio de cambiar separadores en un solo producto en [29]. El contraejemplo del segundo informe explica por qué la seminorma no identifica por sí sola la ley conjunta del núcleo. El siguiente paso es cuantificar cuándo las caras libres con perfiles de entrada arbitrarios se leen como puentes cerca del sitio que alcanza el máximo.
## 13 de diciembre de 2026 · Comparación estacionaria de dos perfiles

[30](avances/30_caras_brownianas.md) prueba la fórmula de dos procesos de Burke por reversibilidad y el orden (1) que encierra los incrementos de perfiles arbitrarios entre dos salidas estacionarias. En las unidades de [28] el ensayo (6) cobra conjuntamente el aumento de $H-A_1$ en longitud $\lesssim_{\log}r^2$ y el techo del pasado por $K r^2$, con una sola entrada determinista de referencia a la izquierda de todo el soporte. En revisión. Sigue cobrar también el futuro para obtener $K r^4$ por sitio y un control de los pisos en la cercanía de una posición maximizante.
## 13 de diciembre de 2026 · Cercanía a los pisos de una cara cerca del máximo

[31](avances/31_pisos_en_el_maximo.md) propone (2) y (6) para las caras brownianas libres de perfiles arbitrarios. Cuando la salida es $H$, el obstáculo en la representación de [28] incluye además de $A_2$ la entrada $X_2$ a esa segunda línea. Se usa el ensayo de aumento futuro de [30] para pagar la cercanía en el pasado, y un intervalo corto de dos filas seguido de otro largo con tres curvas en orden para el techo del futuro. Costo por celda $K r^4$, agregado $K r^2$. En revisión. Sigue la desintegración en la cercanía del máximo y el efecto de contactos alejados en la primera variación.
## 13 de diciembre de 2026 · Supervivencia transversal

La [revisión de 30](avances/revision_30.md) confirma las cotas. Se explicitó la independencia conjunta de las entradas y los dos ambientes. [32](avances/32_supervivencia_transversal.md) propone una expansión por series de celdas de poca holgura separadas por tramos libres en la coordenada transversal. Hay que probar la cancelación de una cola de duración de orden $j^{-3/2}$ al ajustar el centro y el primer momento en inclinación. El plan aún requiere obtener estimaciones de diferencia de leyes que mantengan la distancia al recortar y resolver la elección de las ventanas alrededor del máximo.
## 13 de diciembre de 2026 · Factorización en una serie marcada

[33](avances/33_factorizacion_entrada.md) propone (3) y (8). Se marca una serie y se factoriza la transición a ella desde cada lado. La cola $j^{-3/2}$ sólo ocurre en una dirección de la función del extremo interior y el resto tiene primer momento finito. Así basta igualar los escalares de [32, (3)] y sus primeras derivadas en inclinación. En revisión. Sigue verificar las normas de las series brownianas de poca holgura y convertir la densidad en un control de puente.
## 13 de diciembre de 2026 · Una marca en dos puentes

La [revisión de 31](avances/revision_31.md) confirma ambas probabilidades, con el horizonte acortado al pasar a celdas. [34](avances/34_serie_browniana.md) obtiene (7) bajo el ajuste de dos escalares. La integración vertical en los extremos retiene la seminorma (1), incluso para la transformada compleja en el desplazamiento. Una inclinación distinta en la brecha paga el denominador de puente para los extremos desiguales. En revisión. Siguen la elección de ventanas y el tratamiento de sus bordes en la primera variación.
## 13 de diciembre de 2026 · Elección de ventanas en la primera variación

[35](avances/35_ventanas_de_primera_variacion.md) propone (2) para leyes de alcance y amplitud acotados bajo el ajuste de [34, (6)] y la hipótesis de margen. El mayor radio que deja las dos correcciones constantes y las cuerdas separadas de los obstáculos se decide desde el exterior al imponer las constancias. La probabilidad del radio en (9) compensa exactamente la cota de dos puentes en (10). En revisión. Quedan el ajuste de los escalares y la retirada del alcance finito con un costo que mantenga la distancia entre leyes.
## 13 de diciembre de 2026 · Calibración de la inclinación

Las revisiones de [33](avances/revision_33.md) y [34](avances/revision_34.md) son favorables. Se indicó la fase de módulo uno en [34, (9)]. El contraejemplo de [revisión de 33, §7] requiere conservar la posición interior de las marcas empleada en [35]. [36](avances/36_inclinacion_de_la_hoja.md) propone (7)–(10). La respuesta del escalar a la inclinación se calcula mediante una esperanza de supervivencia en intervalos largos y el desplazamiento de la hoja de Airy de [DOV, Lema 9.1]. La monotonía cuantitativa en altura y la curvatura permiten ajustar los escalares sin exigir diferenciabilidad en traslación vertical. En revisión. Sigue la retirada del alcance finito mediante distancias que controlen el efecto de alternativas con déficit grande y la separación de restricciones.
## 13 de diciembre de 2026 · Distancias para el recorte

La [revisión de 35](avances/revision_35.md) confirma el argumento condicional. Se explicitó la conservación de la ley del núcleo al condicionar en las dos franjas y sus entradas. [37](avances/37_plan_distancias.md) plantea tres controles en la diferencia de leyes para retirar el alcance finito. Para ventanas grandes se ensaya desacoplar grupos competitivos utilizando una franja vecina con variación vertical grande respecto de la tolerancia. Sigue una cota de probabilidad de intervalo para un máximo libre con dos perfiles arbitrarios.
## 13 de diciembre de 2026 · Probabilidad de intervalo

[38](avances/38_probabilidad_intervalo.md) propone una cota $K u^{2/5}$ para la probabilidad de intervalo de longitud $u$ del máximo de LPP browniano frente a dos perfiles de soporte unitario. El número de filas puede ser finito y mayor que una potencia del logaritmo de $1/u$. Se aplica [31] en el corte medio, se usa una sola de las dos caras y se conserva la traslación aleatoria en una celda después de fijar sus incrementos. En revisión. Sigue formalizar la inducción de las tres distancias de [37] y las estimaciones de colas necesarias.
## 13 de diciembre de 2026 · Cuatro pruebas para una diferencia de leyes

Las revisiones de [36](avances/revision_36.md) y [38](avances/revision_38.md) son favorables. El §6 de la primera advierte que no se puede comparar en la prueba completa un núcleo con pares prohibidos con la hoja sin recortar. Se conservarán los núcleos completos para el ajuste. [39](avances/39_pruebas_de_distancia.md) define las cuatro pruebas (B), (C), (U), (S), con dos parámetros de diámetro y desventaja, y obtiene (5)–(9) sobre las copias independientes, cambios de centro y grandes diámetros. En revisión. Se estudia tratar juntas las inserciones de borde para evitar cocientes no acotados entre los dos flancos de [35].
## 13 de diciembre de 2026 · Primera variación sin recorte

La [revisión de 39](avances/revision_39.md) confirma las reglas. Se aclaró el sentido de la alteración de perfiles en (U). [40](avances/40_armado_por_bordes.md) propone tratar juntas las piezas de borde para conservar flancos comparables. [41](avances/41_insercion_sin_recorte.md) obtiene (4) y (10) bajo las cuatro pruebas y cotas de probabilidad de [39]. La comparación con productos auxiliares conserva el factor de distancia en cada clase de niveles. En las estimaciones de variación de los lados se usa un único acoplamiento para toda la clase. En revisión. Siguen la localización de una banda de borde usando una sola cara larga y la prueba de las distancias por composición.
## 13 de diciembre de 2026 · Una sola cara larga

[42](avances/42_una_cara_larga.md) propone (4) y (5). Para un perfil opuesto arbitrario, una traslación gaussiana en sitios de una malla determinista condicionada en ese perfil acota la cantidad media de celdas competitivas. Pares de intervalos disjuntos limitan la longitud de los grupos usando la comparación estacionaria. La regla de [revisión de 39, (R5)] se prueba en §1. Con las hipótesis de distancia el costo sería a lo sumo $e M^{-3/4}$ en unidades de la cara larga. En revisión. Sigue la aditividad aproximada de centros y el control de las colas de una sola ley.
## 13 de diciembre de 2026 · Consistencia de centros

[43](avances/43_consistencia_de_centros.md) propone (3)–(4) por solapamiento de pendientes y (9)–(12) por comparación de dos piezas. En (10) la convexidad aprovecha la respuesta cuadrática del límite a una inclinación para pagar la diferencia de pendientes con $o(e_t)$ sin costo en la constante inductiva. El argumento determinista de §3 evita redondeos de la parte lineal al comparar alturas enteras. En revisión. Quedan como entradas de la regla las comparaciones de medias, la aditividad cruda y las colas para pasar a la recta.
## 13 de diciembre de 2026 · Base para la comparación en ley

Las revisiones de [41](avances/revision_41.md), [42](avances/revision_42.md) y [43](avances/revision_43.md) confirman las implicaciones. Se usa el menor exponente de cola en [41, §5], se precisó el compacto común en [42] y la uniformidad de los parámetros de [43]. [44](avances/44_base_de_la_induccion.md) propone el régimen de ventanas en pendiente y altura, las cuatro pruebas de [39] hasta $m_b=\lfloor\ell^{1/20}\rfloor$ y (8)–(9) para las pendientes alejadas. El acoplamiento se construye por tiempos de salida de un movimiento browniano. En revisión. Sigue la cota de momentos para una sola ley más allá de la base.
## 13 de diciembre de 2026 · Reanudación y momentos por franjas

Tras la interrupción se encontró [45](avances/45_momentos_por_franjas.md) guardado hasta el final de §3 y pendiente el dictamen de [44]. Se reanudó la revisión de la base y se completaron §§4–5 de [45]. El paso (4) usa ventanas de ancho $\gamma\sqrt u$ para sumar cortes sin pérdida en la cola alta, mientras que la cola baja se extiende del punto a un compacto por una familia de cortes en alturas decrecientes. La uniformidad en desplazamientos grandes emplea el centro provisional de la semialtura. En revisión. Sigue la localización en tubos bajo las hipótesis a las alturas menores.
## 13 de diciembre de 2026 · Tubos con visitas obligatorias

[46](avances/46_tubos_y_cortes.md) propone (1) y (4), cotas para todos los incrementos de corte y el acoplamiento de [39, §2] con fallo menor que cualquier potencia de la separación. La bisección con puntas deterministas usa [45] en los dos sumandos. El mínimo y máximo de las secuencias de cortes preservan las visitas y el peso total, lo que permite pasar a puntas elegidas por el ambiente. El mero encierro en dos trayectorias extremas lejanas no controla bien incrementos interiores cortos, que se obtienen ampliando las mallas en todos los niveles. En revisión. Siguen la restricción de los productos a ventanas y el paso de altura para las tres pruebas fuertes de [39].
## 13 de diciembre de 2026 · Regularidad y perfiles de salida

Las revisiones de [44](avances/revision_44.md) y [45](avances/revision_45.md) son favorables. En [45, §5] se precisó el uso de [43, (12)] para alturas impares. La variante sin [08] ni [25] de [revisión de 44, §§6–7] queda separada hasta revisión independiente. [47](avances/47_perfiles_y_compactos.md) obtiene tensión en dos variables espaciales mediante un corte corto en cada extremo y, bajo (B), un acoplamiento cualitativo de cada perfil de salida con el de la referencia. En revisión. Sigue controlar el retiro de las ventanas de cortes en un producto con una ley variada.
## 13 de diciembre de 2026 · Retirada de las ventanas

[Revisión de 46](avances/revision_46.md) favorable bajo [45]. [48](avances/48_ventanas_en_productos.md) obtiene (7) para el costo de ampliar las ventanas del producto, con el factor de distancia de la pieza variada. El último tope polinómico se retira por los tubos de [46]. La estimación (10) aprovecha la ley límite de los flancos sólo para la probabilidad de los fallos, con fracciones de altura fijadas primero. En revisión. Siguen la propagación de (C), (U), (S) y la verificación de las entradas de [43].
## 13 de diciembre de 2026 · Propagación de las tres pruebas con margen

[49](avances/49_propagacion_fuerte.md) propone recuperar (C), (U), (S) de [39] mediante una subdivisión fija en muchas piezas, suponiendo (B) y consistencia de los centros en la altura nueva. En (S) se recortan los cortes a corredores que interpolan los soportes, se acoplan los dos exteriores antes de condicionar y se paga la supresión en cada grupo respecto de su propio máximo. La ganancia de margen en las unidades de la pieza predomina sobre la pérdida de diámetro en (5). En revisión. Sigue verificar la condición sobre las constantes de centros sólo con datos de las alturas anteriores y dos pruebas puntuales a la altura nueva.
## 13 de diciembre de 2026 · Dos medias para la consistencia

Dictámenes favorables de [47](avances/revision_47.md), [48](avances/revision_48.md) y [49](avances/revision_49.md). Quedó revisada también la variante de [revisión de 44, §§6–7] para evitar [08] y [25] en la base. [50](avances/50_cierre_centros.md) verifica las entradas de [43, §4] bajo las pruebas a menores alturas y sólo las medias en $z=0,1$ a altura nueva. La convexidad ante inclinaciones próximas a cero permite fijar la constante de consistencia proporcional a $C_*$ antes de elegir esta última. En revisión. Sigue la propagación de (B) a diámetros grandes sin hipótesis a esos diámetros en la altura actual.
## 13 de diciembre de 2026 · Ventanas grandes

[51](avances/51_ventanas_grandes.md) propone propagar la prueba (B) de [39] para $R_0\le R\le R_c$ con $R_0$ fijo. Al reunir los flancos se reduce a $8R$ la ventana de cortes. El flanco largo impide cadenas de pares competitivos mediante ensayos en regiones deterministas de sus últimas filas, con (B) a una altura menor y [38] para intervalos. Se cobran excepciones exteriores a la pieza variada y se usa [42, (1)] para los grupos restantes. En revisión. Queda armar la comparación en el compacto fijo, incluidos los separadores, la calibración del centro y los términos de borde.
## 13 de diciembre de 2026 · Separadores y bordes

[52](avances/52_productos_separados.md) da (2) para los términos con varias sustituciones al tope creciente y (3) para una sola sustitución de fracción $\tau$ junto a un flanco completo de fracción macroscópica. El costo relativo a la distancia más la corrección afín es $O(\tau^{1/4})$ en el orden de límites de §3. Se incluyó el corrector de centro en las cuatro pruebas antes de usar [42]. En revisión. Sigue precisar la calibración de [36] y la aplicación de [41] uniforme en el número de piezas.
## 13 de diciembre de 2026 · Un solo ajuste para todas las posiciones interiores

[Revisión de 50](avances/revision_50.md) favorable. Se precisó el dominio de pendientes previo en §1. [53](avances/53_calibracion_interior.md) aplica [36] y [41] a una pieza común de altura $u$ con flancos libres comparables al producto de $r$ piezas. La distancia en las unidades del producto, ya promediadas las caras, cuesta $O(e_u\epsilon^{-4p-3} r^{-1}\log^C(2+r))$, con el mismo centro ajustado para todos los $r\ge n^{10\eta}$. En revisión. Sigue combinar [52] y [53] con la recurrencia para los centros de los bordes, y después con [49]–[51].
## 13 de diciembre de 2026 · Cierre propuesto en compactos

[Revisión de 51](avances/revision_51.md) favorable. [54](avances/54_cierre_en_compactos.md) combina [52] y [53] para obtener (B) con margen en todo compacto prefijado. Los subproductos pequeños se cubren con [43, (12)] en las unidades de una pieza. En los grandes se cambian los separadores de izquierda a derecha y se expande en los dos bloques extremos y las piezas interiores. La aplicación de [52, (3)] a un borde se hace sólo después de reunir el flanco libre completo. Las desigualdades (7)–(8) absorben la dependencia de las correcciones de esos bordes. En revisión. Sigue cerrar simultáneamente la inducción y precisar la convergencia del campo.
## 13 de diciembre de 2026 · Leyes en alturas polinómicas

Dictámenes favorables de [52](avances/revision_52.md) y [53](avances/revision_53.md). [55](avances/55_comparacion_en_ley.md) reúne el cierre inductivo para toda franja de visitas obligatorias en altura polinómica. Las elecciones se hacen en el orden de §§2–3, con comparación de centros anterior al paso de diámetro grande. En [54, (7)] se divide por $e_m$ aunque el subproducto tenga altura $t<m$, lo que evita el problema de comparar con $e_t$ cerca del corte señalado en el dictamen de [53]. Se deduce [55, (5)] con centro por medias finitas sin elegir ajustes auxiliares en el enunciado. En revisión interna. Siguen la aproximación a la forma límite, el campo conjunto y la transferencia a las dos condiciones extremas de OSBD.
## 13 de diciembre de 2026 · Forma de visitas

[56](avances/56_forma_de_visitas.md) construye $g(\lambda)$ por concatenación de franjas con presupuesto de duración en media y viabilidad casi segura. Es cóncava, y coincide con el límite en media por fila de las visitas a duración determinista, con cero en inviabilidad. En revisión. Falta acotar su diferencia con los centros de [55] a la escala necesaria. Se ensayará una partición en franjas largas, pagando la elección de los sitios de exceso por una unión sobre secuencias ordenadas de bloques malos.
## 13 de diciembre de 2026 · Centro por la forma y cualquier pendiente de apoyo

Dictamen favorable a [54](avances/revision_54.md). [57](avances/57_centro_de_forma.md) obtiene (1) comparando con la forma a altura $q=\lfloor\ell^{\nu+2}\rfloor$. Para los excesos sólo se suman las posiciones de los bloques que cruzan cada nivel. La elección ordenada de esas posiciones y la independencia por bloques permiten tomar infinitas franjas con $\ell$ fijo. En el otro sentido se completan las visitas a partir de un presupuesto acortado en una unidad. Las comparaciones de cartas en dos pendientes a distancia $\sqrt{e_d}w_d/d$ controlan toda pendiente de apoyo. En revisión. Sigue la tensión del campo de franjas en tiempos y espacios.
## 13 de diciembre de 2026 · Campo de visitas

Dictámenes favorables de [55](avances/revision_55.md), [56](avances/revision_56.md) y [57](avances/revision_57.md). Se precisó en [56] que las pendientes variables de (2) son deterministas. [58](avances/58_campo_de_visitas.md) propone la identificación conjunta en argumentos racionales con [DZ, Teo. 1.3] y la extensión uniforme en compactos por el encierro (8). La malla de enlaces cortos se detiene con al menos $\sqrt K/2$ filas y la punta móvil restante se controla por momentos en compactos, también por debajo de $m_0$. En revisión. Sigue la transferencia al intervalo semiabierto y al perfil plano.
## 13 de diciembre de 2026 · Candidato para todo exponente fijo

[59](avances/59_transferencia_osbd.md) propone (2) y (3) para todo $0<a<1$ fijo, con $g$ de [56] y cualquier pendiente de apoyo. Se lee la cadena original por las marcas de llegada y se encierra entre visitas completas y el mejor sufijo. Para $h\le K^{1/2}$ columnas omitidas se usa [58] y el signo de $g-\ell b_\ell$. Para los demás sufijos se anteponen $\lfloor h/2\rfloor$ visitas en una extensión de tiempo, y (7) y la concavidad excluyen esa rama. Incluye redondeos de tiempo y filas, topología y todos los perfiles. En revisión. Pendientes la revisión de [58]–[59], la revisión transversal de toda la ruta y la consolidación en un manuscrito.
## 13 de diciembre de 2026 · Base independiente del rango anterior

[Revisión de 58](avances/revision_58.md) favorable. Se guardaron [previa 44](avances/previa_44.md) y [previa 46](avances/previa_46.md) y se reescribió el arranque en [44](avances/44_base_de_la_induccion.md), (4a), (6a)–(6c) y §§5–6, y las bisecciones cortas en [46](avances/46_tubos_y_cortes.md), §3. Se usa la compresión elemental y suma de tangentes de [revisión de 44, §6]. En las alturas menores de [46] se transfiere el ensayo de ventanas de tamaño uno sólo para duraciones comparables y se usa directamente (6a) para las demás. En revisión. Se ajustó la referencia a esas versiones en [55, §3]. Siguen las auditorías de las interfaces de las estimaciones analíticas y brownianas.
## 13 de diciembre de 2026 · Revisión local de la transferencia

Dictamen favorable de [59](avances/revision_59.md) bajo [55]–[58]. La altura a tiempo fijo coincide casi seguramente con el límite izquierdo. Se explicitará el relleno en vértices no admisibles. Las consecuencias adicionales de los §§7–9 del dictamen no son insumos de la prueba. Siguen la comprobación cruzada de los contactos, los lemas de puentes, la calibración y la inducción, y la preparación del manuscrito con una base autónoma.
## 13 de diciembre de 2026 · Arranque verificado

[Revisión de la base autónoma](avances/revision_arranque.md) favorable a los textos vigentes de [44] y [46]. El paso con $d<m_0$ usa ventanas deterministas antes de elegir el óptimo. La versión general prescinde de [08], [25] y de las estimaciones de [E15]. Se prepara una deducción adicional sobre el sentido de la convergencia y la identificación del centro físico usando [revisión de 57, §6], [revisión de 58, §6] y [revisión de 59, §§7–9], con revisión independiente aparte.
## 13 de diciembre de 2026 · Centro del plano y modos de convergencia

[60](avances/60_centro_fisico_y_topologia.md) deduce de [55]–[59] el control de las pendientes sin raíz cuadrada, la identificación con la forma del plano a pendiente temporal grande, una receta con medias finitas, convergencia casi segura en un acoplamiento por sucesión, convergencia en momentos tras aplicar un piso cero antes del centrado y una restricción uniforme a las omisiones iniciales. Falta el dictamen propio de [60]. Estas consecuencias adicionales no se usan al cerrar la comparación ni la transferencia de [59].
## 13 de diciembre de 2026 · Ley de líneas y versión integrada

[Auditoría de puentes, §1](avances/auditoria_integral_puentes.md) detecta que la descripción de [DOV, §2.3, p. 14](https://arxiv.org/pdf/1812.00309v7#page=14) imprime $i\epsilon$ como datos para un orden decreciente. El condicionamiento literal es imposible. La [edición](avances/edicion_eje.py) usa directamente [Biane, Bougerol y O'Connell, (5.2) y Teo. 5.6](https://arxiv.org/pdf/math/0403171v2#page=25) con [DOV, (17)–(18)] para [28] y [31]. Para entrar en las primeras líneas se usa sólo [DOV, (47)]. También se desarrolla la asociación de puentes de [31, §2.2] y se aclaran los cambios de centro. Se conservan las fuentes de los capítulos. [Portada y mapa de la prueba](avances/portada_eje.md) preparados. Falta auditar la edición integrada.
## 13 de diciembre de 2026 · Primera edición completa

Dictámenes favorables de [contactos](avances/auditoria_integral_contactos.md) y [60](avances/revision_60.md). La [edición integrada](avances/manuscrito_eje.md) de 30 capítulos se reproduce con `python3 -B avances/consolidar_general.py --pdf`. Compilaron las 380 fórmulas separadas y las 208 etiquetas en [TeX](avances/manuscrito_eje.tex) y [PDF](avances/manuscrito_eje.pdf) sin avisos. La [edición en memoria](avances/edicion_eje.py) preserva las fuentes y recoge las precisiones de ley de líneas, asociación y altura provisional. Pendientes la lectura transversal de inserciones, puentes y geometría y la comprobación independiente de las modificaciones de la edición integrada y de [60, (1)].
## 13 de diciembre de 2026 · Controles reproducibles del manuscrito

El [verificador general](avances/verificar_general.py) coteja fuentes, fórmulas, destinos de citas calificadas, holguras de exponentes con fracciones y ejemplos finitos de la dinámica contra la representación por cadenas y la composición. Con `python3 -B avances/verificar_general.py --pdf` pasaron 25 388 palabras de hasta siete marcas en una a cuatro columnas (18 072 alturas de la semilla no finitas), 6858 comparaciones de extremos y el control de la edición de 122 páginas. `python3 -B consulta_eje.py --verificar` confirma las copias originales. Los controles son auxiliares y no verifican las inferencias probabilísticas.
## 13 de diciembre de 2026 · Auditorías de la inducción y una ruta gráfica corta

Dictámenes favorables de [puentes](avances/auditoria_integral_puentes.md), [geometría](avances/auditoria_integral_geometria.md) e [inserción](avances/auditoria_integral_insercion.md) en sus alcances. Se precisó la ventana determinista de [41, §1] en la edición y la traslación al origen en [36, §2]. [61](avances/61_bordes_logaritmicos.md) propone la cota gráfica simultánea $O_A(\log\ell)$ en altura cruda para las diferencias entre perfiles, convenciones de puntas y visitas completas, en cualquier ventana polinómica a pendiente temporal comparable con $\ell$. La bisección usa [44, §§3–4.1] hasta $C_A\log\ell$ columnas y luego se reconstruyen los dos extremos. En revisión independiente. Sigue el control cuantitativo de leyes y la compatibilidad de centros.
## 13 de diciembre de 2026 · Bordes verificados y proyección por ocupación

[Dictamen crítico favorable a 61](avances/revision_61.md). En [61, §3](avances/61_bordes_logaritmicos.md) quedó explicitada la duración desde la primera marca cronológica elegida del grupo derecho hasta la punta final. Tomar la primera que se ve al invertir el tiempo invalidaría (5). En [62, §4](avances/62_densidad_por_ocupacion.md) se descarta la proyección browniana por bandas como fuente de una densidad uniforme. El volumen de la banda central cuesta $m^{2/3}$ y deja el factor $m^{1/6}$ tras el escalamiento. La cota finita se someterá a revisión junto con la ruta por logconcavidad y asociación. La estimación usada en [38, (1)] no se modifica.
## 13 de diciembre de 2026 · Asociación y logconcavidad

[63, (1)–(2)](avances/63_densidad_uniforme.md) propone una prueba de densidad acotada uniforme en el número de filas y en dos perfiles independientes conjuntamente del núcleo. El costo en una pieza de longitud uno es $C u$. Se demuestra una minoración $\exp(-C(1+r)^3)$ para que todo el núcleo de $[-1,1]^2$ quede por debajo de $-r$. Las restricciones decrecientes de (5) se imponen aun fuera de compactos y el término dependiente de la posición se absorbe por convexidad. Para la logconcavidad se incluye una prueba de marginalización. Se pide revisión adversarial de [62] y [63].
## 13 de diciembre de 2026 · Auditoría del campo y curvatura a escalas polinómicas

[Dictamen favorable de la auditoría integral del campo](avances/auditoria_integral_campo.md) desde [55]. Se mantiene el piso cero para momentos y se permite cambiar la dependencia entre índices en el acoplamiento casi seguro. [64, (1)–(6)](avances/64_curvatura_de_la_forma.md) deduce de [43] y [60] que las diferencias de apoyos y los defectos de las tangentes tienen el término principal browniano con error relativo $O_{\gamma,H}(L^{-\gamma})$ a distancias relativas $\ge L^{-H}$ para $\gamma<1/500$. Incluye el redondeo de columnas y el término cúbico determinista al centrar por la duración efectiva. No da diferenciabilidad exacta a pendiente fija. En revisión.
## 13 de diciembre de 2026 · Tasa global de la referencia GUE

[65, (1)](avances/65_tasa_gue.md) obtiene la tasa $N^{-2/3}$ para la referencia puntual en variación con peso exponencial frente a Tracy–Widom GUE. Se usa [Johnstone y Ma, Prop. 1](https://arxiv.org/pdf/1110.0108#page=8) sólo en $s\ge-2$, la ecuación de Hermite en $[-N^{1/32},-1]$ y una estimación de las dos primeras derivadas del determinante para contracciones positivas. El resultado se envía a revisión. Sólo la referencia es continua. La versión para OSBD usará distribuciones acumuladas y costos de exceso, porque la altura del plano es entera.
## 13 de diciembre de 2026 · Estimaciones cuantitativas para OSBD

[66, (1)–(6)](avances/66_estimaciones_osbd.md) da, sujeto a revisión, distancia de Kolmogórov $O_{\nu,\gamma}(\ell^{-\gamma/2}+d^{-2/3})$ a Tracy–Widom GUE para $1\le d\le\ell^\nu$, $\gamma<1/500$, uniformemente en los perfiles de OSBD incluso seleccionados con los relojes. Los momentos requieren el piso cero. Se distingue la comparación de una entrada de prueba a la vez en [66, §2]. La receta de dos medias del plano vale también por debajo de $m_0$. El resultado cualitativo principal no depende de las notas [61]–[66].
## 13 de diciembre de 2026 · Defecto medio del libre frente a las visitas

[67, (1)–(7)](avances/67_defecto_medio.md) obtiene un error $O_\gamma(s_d\ell^{-\gamma})$ en el defecto medio frente a $d(a-g)$ y en su diferencia transversal frente a $w_d(b-b_\lambda)$. Se demuestra la forma del libre por una cola estacionaria de Poisson y se detallan los cambios en [44]–[57] para permitir filas vacías. Para las variables en los mismos relojes queda una cota $O_p(s_d)$ en cada norma de orden fijo con piso, sin la ganancia de potencia de las medias. En revisión. Se comparará con el centro anterior de altura $\ell^6$.
## 13 de diciembre de 2026 · Densidad revisada

Dictámenes favorables en [revisión de 62](avances/revision_62.md) y [revisión de 63](avances/revision_63.md). Se explicitó la restricción gaussiana sin renormalizar en [62, §3], el uso de cuadrados paralelos a los ejes en [63, §2] y que $Z$ es la normal estándar en [63, §4]. La mejora uniforme por asociación y logconcavidad funciona también para la hoja. La independencia de los perfiles debe ser conjunta respecto del núcleo.
## 13 de diciembre de 2026 · Alcance de la receta anterior de centrado

En [68, (1)](avances/68_compatibilidad_de_centros.md), la comparación con $v_*$ usa sólo su definición de [25, (1)] y [67]. La cota por fila es $O_\gamma(\ell^{-7/2-\gamma})$, extendiendo el uso de ese centro puntual a $a<6003/7003$. Para el campo se usa una segunda evaluación. El desarrollo con las constantes $\kappa,b_P$ en [68, (2)] queda separado bajo [25, (2)]. No se extiende la comparación con los mismos relojes de [26, (4)]. Notas en revisión.
## 13 de diciembre de 2026 · Probabilidad superior para los bordes

[69, (1)–(2)](avances/69_bordes_colas_superiores.md) propone el costo $\ell^{-h/2}\rho_h^{-q}$ salvo polilogaritmos para un exceso $q$ en cualquier salida a partir de una ventana inicial unitaria, con $h=1$ al comparar el plano con visitas y $h=2$ al compararlo con la semilla. El primer factor surge de aumentar $h$ primeras longitudes entrelazadas en RSK. El segundo viene del encuentro con una cadena de primeras llegadas. Para el campo se unen $O(\ell K^{5/3})$ pruebas iniciales. Se buscará la cota inversa sin suponer independientes los reinicios superpuestos.
## 13 de diciembre de 2026 · Orden exacto del máximo sobre reinicios

[70, (1)–(3)](avances/70_bordes_orden_exacto.md) propone el valor principal $(5/3)\log K/\log((3+\sqrt5)/2)$ para el costo máximo plano menos semilla en compactos que contienen $(x,s;x,s+1)$, $x,s\in[0,1]$, con error en norma de orden fijo $O(\log\log\ell)$ con piso. En una caja fija la probabilidad de diferencia es $\ell^{-1+o(1)}$. Se resuelve también la comparación con las visitas completas. La cuenta con reinicios superpuestos usa el segundo momento de [70, (6)] antes de imponer el evento de [61]. Se pide revisión independiente.
## 13 de diciembre de 2026 · Tasas y centros revisados

Dictámenes favorables en [64](avances/revision_64.md), [65](avances/revision_65.md) y [66](avances/revision_66.md). Se precisó cuándo el resto de la expansión de [64] separa el término cúbico. [65, (2)] corrige por expansión la identidad sin número de [Johnstone y Ma, p. 11](https://arxiv.org/pdf/1110.0108v2#page=11) para el último sumando. En [66] se explicitó la resta de la media de referencia y la compensación de traslaciones aleatorias sin integrabilidad. Rehice las verificaciones adicionales de [revisión de 65, §§5–6](avances/revision_65.md), en particular la normalización de la integral, el signo de la ecuación de Hermite, la energía de Airy y la proyección escalar. El control de la diferencia de densidades con peso $\exp(c|s|^{3/2})$ se conserva en esa revisión. Las tasas de OSBD sólo requieren [65, (1)].
## 13 de diciembre de 2026 · Acoplamiento por cuantiles

Dictámenes favorables de [67](avances/revision_67.md), [68](avances/revision_68.md) y [69](avances/revision_69.md). Se precisó la nueva calibración de la pieza real insertada en [67, §3]. La edición de 38 capítulos compiló sin advertencias. En [71, (1)–(5)](avances/71_acoplamiento_diadico.md) se demuestra por cuantiles diádicos una variante elemental de la aproximación fuerte con pérdida polilogarítmica. Se propone revisar los exponentes auxiliares para mejorar la potencia cuantitativa en la ley puntual.
## 13 de diciembre de 2026 · Escalas auxiliares y ganancia en las tasas

[72, (1)–(5)](avances/72_potencia_casi_media.md) propone subir $\gamma<1/500$ hasta todo $\gamma<1/2$ en [64], [66] y [67]. La estimación puntual sería $O_{\nu,\epsilon}(\ell^{-1/4+\epsilon}+k^{-2/3})$. Se toma $r=\ell^{1/J}$ para las ventanas, se preservan las pendientes físicas y se usa $p=10^6J$ para el cierre por diámetros. El error de [71] sirve en la base y el término auxiliar de pendiente en [60] es $O(\ell^{-17/30})$. Se pide auditoría de todos los cambios de parámetros.
## 13 de diciembre de 2026 · Verificaciones del segundo momento y de los cuantiles

Dictámenes favorables en [revisión de 70](avances/revision_70.md) y [revisión de 71](avances/revision_71.md). Se explicitó $j$ fijo en ambas sumas de [70, §4]. El acoplamiento de [71, (1), (4)] sirve para todos los órdenes de excepción. El costo de exigir visitas en (5) depende del orden pedido.
## 13 de diciembre de 2026 · Traslación de la primera línea

[73, (1)–(4)](avances/73_traslacion_vertical.md) propone un costo $C(1+R)|t|$ en variación para trasladar verticalmente la primera línea en un intervalo de radio $R$. El cambio de medida en un puente ordenado se usa en el sentido que conserva la aceptación. Contra una franja independiente de este tipo la distancia de [29, (1)] pasa linealmente a error de distribución. Falta probar que las sustituciones de bandas con leyes distintas mantengan el corte en un intervalo suficientemente corto. Se pide revisión de [73].
## 13 de diciembre de 2026 · Cortes en franjas con dos leyes

[74, (1)–(8)](avances/74_cortes_con_dos_leyes.md) propone localizar el corte entre bandas puras con sus dos tangentes en la escala de la banda final, aun si la razón de las alturas diverge. Estimación clave en (5) por reemplazo de las últimas $\lceil d(1+|z|)^{3/2}\rceil$ filas del prefijo. Se pide revisión. Con esto se puede ensayar la sustitución sucesiva dejando una cola browniana hasta la base.
## 13 de diciembre de 2026 · Verificación del reajuste de exponentes

[Dictamen favorable sobre 72](avances/revision_72.md). Se precisó en [72, §5] que el umbral se usa al aplicar [44, (8)] y que [61] conserva sus bloques originales. Sustituir mecánicamente en [61] sólo la altura de bloque rompería una absorción para $J\ge7$. La comparación de expectativas vale para cada $\gamma<1/2$ fijo.
## 13 de diciembre de 2026 · Tasa de distribución sin la pérdida de raíz

[75, (1)–(6)](avances/75_tasa_puntual.md) propone $O_{\nu,\epsilon}(\ell^{-1/2+\epsilon}+k^{-2/3})$ para Kolmogórov, $W_p^p$ y momentos de ambas partes, con piso cero para los dos últimos. Se incluye la comparación con la referencia finita para una punta fija y un perfil arbitrario de prueba en la otra. En cada paso se reemplaza la mitad inicial de la cola browniana según [73]–[74], en sus unidades. La última banda se acopla por [71]. Se pide revisión independiente.
## 13 de diciembre de 2026 · Calibración del centro en una caja menor

[68, §4](avances/68_compatibilidad_de_centros.md) aplica [72] para comparar con el centro truncado en la caja de $\lfloor\ell^6\rfloor$ filas. Su alcance en ley pasa hasta $a<27/31$ usando dos duraciones para el campo. En general basta una caja de calibración de altura $R\ge K\ell^{-3/4+\delta}$ con $\delta>0$. Esto no cambia el alcance de la comparación con los mismos relojes ni usa [25, (2)].
## 13 de diciembre de 2026 · Revisión de la tasa puntual

Dictámenes favorables sobre [73](avances/revision_73.md), [74](avances/revision_74.md) y [75](avances/revision_75.md). En [73] se explicitó independencia conjunta y en [75] se restringió (5) a las ventanas de la prueba y se precisó que el cambio a medias del plano en (3) es para OSBD y visitas completas. El libre conserva su propia calibración. Revisé en [revisión de 74, §6](avances/revision_74.md) la mejora de la localización a $\ell^{\eta/2}$ y su simetría. En particular la racionalización usa $\ell^{\eta/2}d^{-1/3}\le1$ para la pieza corta. [75] no necesita esa mejora.
## 13 de diciembre de 2026 · Regularidad vertical de la hoja

[76, (1)–(10)](avances/76_traslacion_de_la_hoja.md) propone traslación en variación de la hoja completa a costo $C(1+R)^4|t|$. Se carga la diferencia de restricciones de rango al evento invariante en que difieren. La entrada con cola exponencial se deduce de [DOV, Lema 5.3](https://arxiv.org/pdf/1812.00309v7#page=27), repulsión por conteo y reversibilidad de Dyson según la sugerencia de la revisión de [73]. La variante por rotación da exponente $4+\epsilon$. Se pide otra revisión. Para usar esta cota en todas las sustituciones con dos perfiles variables hay que controlar el número de ventanas competidoras en la escala de cada banda.
## 13 de diciembre de 2026 · Alturas de calibración variables

Dictamen favorable en [revisión de 68, §5](avances/revision_68.md). Se incluyó el argumento de §5.3, comprobado también para $R=1$ pues [67, (1)] admite $w_R/R$ comparable a la pendiente. El centro con truncamiento $R\ell^2$ sirve asimismo para alturas subpolinómicas con $R=o(K)$ y $K/R\le\ell^{3/4-\delta}$.
## 13 de diciembre de 2026 · Número de intervalos próximos al mejor valor

[77, (1)–(7)](avances/77_cuenta_de_salidas.md) propone un control de esperanza menor que cualquier potencia prefijada de $\ell$ para las celdas cerca del máximo en la escala del tramo final, con elección de $\eta$ según la potencia. Se compara el aumento de la media al elevar el dato de salida en una celda y se itera sobre filas aún no reveladas. Para la tasa con ambas puntas variables falta separar grupos de celdas por tubos disjuntos. Se pide revisión.
## 13 de diciembre de 2026 · Separación de grupos de salidas

[78, (1)–(3)](avances/78_separacion_de_salidas.md) propone una cota de fallo de potencia arbitraria para el diámetro de grupos de celdas activas. Una lista determinista larga y espaciada en un grupo exigiría que muchos máximos acaben en una misma franja de altura. Se usa un segmento de filas del prefijo, se comparan con copias independientes en intervalos disjuntos de cada fila y se condiciona en el primer máximo de la lista. Se pide revisión.
## 13 de diciembre de 2026 · Tasa con ambos perfiles arbitrarios

[79, (1)–(3)](avances/79_tasa_con_dos_perfiles.md) propone $\sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|\le C_{\nu,\gamma,R,B}\ell^{-\gamma}$ para todo $0<\gamma<1/2$ en el dominio de [66, §2], sin punta fija. Se localizan los dos máximos con las mismas celdas de prefijo y se aplica [76] en grupos separados. El producto de probabilidades es condicional a las filas iniciales. Se pidió dictamen independiente de los tres pasos [77]–[79]. Dictamen favorable recibido sobre [76](avances/revision_76.md).
## 13 de diciembre de 2026 · Fórmula de la hoja en términos de dos semiejes

[80, (1)–(7)](avances/80_hoja_por_dos_semiejes.md) propone una representación en ley de la hoja en el cuadrante por un mínimo y un máximo en un solo conjunto de líneas de Airy, con estabilización exponencial por [76]. Punto crítico en (6), al fijar las alturas en el corte se reemplaza un funcional del pasado ordenado por otro de igual ley condicional. No se usa independencia del pasado de los conductores en bruto. Se propone usar la comparación de Dyson de [Landon, Teo. 1.1](https://arxiv.org/pdf/2009.11176#page=1) y remuestreo de puentes para obtener una tasa en variación de la referencia en compactos. Dictámenes favorables de [77](avances/revision_77.md) y [78](avances/revision_78.md).
## 13 de diciembre de 2026 · Antecedente de la identidad en el corte

El dictamen de [80] identificó la fórmula de [Dauvergne y Syed, Teo. 1.1, (1.2)](https://arxiv.org/pdf/2609.26902v1#page=4). Verifiqué también la forma finita en [(4.8) y Lema 4.10](https://arxiv.org/pdf/2609.26902v1#page=37) y la cola del índice en Airy en [p. 45](https://arxiv.org/pdf/2609.26902v1#page=45). Se reconoce el antecedente en [80]. La reducción de (7) usa la cota uniforme finita de [76].
## 13 de diciembre de 2026 · Brechas del borde para un número creciente de líneas

[81, (1)–(2)](avances/81_conteo_y_brechas_gue.md) propone probabilidad $\le C U^3\delta^3$ para dos valores propios separados por $\le\delta$ en $[-U,U]$ y cola exponencial para el número insuficiente de líneas en esa ventana. Se obtiene por la serie de Mehler concentrando una fracción de su masa en índices cercanos al corte superior. Se pide revisión y se pasa al control de brechas en un intervalo de tiempo.
## 13 de diciembre de 2026 · Dos perfiles verificados

Dictamen favorable en [revisión de 79](avances/revision_79.md), incluidas las aplicaciones de [77]–[78]. Se precisaron la medibilidad de los máximos crudos por número y orden de las marcas y la extensión de $F_n$ a toda la ventana del corte aunque exceda el compacto original de las puntas.
## 13 de diciembre de 2026 · Tasa en variación total para la referencia

[82, (1)–(10)](avances/82_variacion_hoja_browniana.md) propone $\|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}\le C m^{-20p}$ en todo $[-m^p,m^p]^2$ para algún $p>0$. Se usa [Landon, Teo. 1.1](https://arxiv.org/pdf/2009.11176#page=1), [81] en malla y el mayor de dos normalizadores de aceptación de puentes. Se compara la ley en el intervalo interior antes de usar [80, (7)]. Es una cota de la referencia continua. Se pide revisión independiente.
## 13 de diciembre de 2026 · Sustitución simultánea para varias cajas

Dictámenes favorables a [80](avances/revision_80.md) y [81](avances/revision_81.md). En [83, (3)–(8)](avances/83_geometria_de_la_sustitucion.md) extendí los controles de [74] para una sustitución de franjas con un número creciente de puntas y un máximo diagonal que omite la pieza a sustituir. Se pide revisión. La siguiente estimación es la probabilidad de que en un intervalo activo dos entradas necesiten distintos incrementos del prefijo. La vía por productos de probabilidades de [79] sólo trata una prueba escalar por vez.
## 13 de diciembre de 2026 · Bifurcaciones seleccionadas por varias entradas

[84, (1)–(7)](avances/84_bifurcaciones_en_celdas_activas.md) propone fallo $\le C D H^{-1/2+1/100}$ para la coincidencia exacta de los incrementos del prefijo en cada celda marcada en común. Se traslada un ensayo de casi máximo mediante aumento de la media y el contacto se detecta por no constancia de dos perfiles de la misma hoja. Esto permite pasar a alturas arbitrarias antes de usar [31, (6)]. Se pide revisión. Falta usar (1) para funciones de distribución conjuntas y para Taylor.
## 13 de diciembre de 2026 · Comparación condicional para máximos emparejados

[85, (1)–(10)](avances/85_reduccion_condicional_de_los_maximos.md) propone la reducción de todos los umbrales conjuntos a un perfil izquierdo construido por celdas. En los tramos con máximo relevante los incrementos se copian exactamente. Para (5) basta [74, (4)] desde el extremo de la pieza larga. No hace falta un nuevo acoplamiento estacionario. Sigue la sustitución sumada con Taylor. [Revisión de 82, §5](avances/revision_82.md) detectó un factor de escala problemático en [Landon, (3.14)](https://arxiv.org/pdf/2009.11176v1#page=7), comprobado en el texto, y dio una prueba alternativa que se está revisando.
## 13 de diciembre de 2026 · Tasa de acoplamiento de una franja real completa

[86, (1)–(6)](avances/86_acoplamiento_uniforme_de_una_franja.md) propone $\mathbb E\|Q_m-P_m\|_\infty\le C H^{-1/1000}$ en $[-H^\eta,H^\eta]^2$ para $H=m^\omega$ y prolongación por una hoja de Airy que coincide con $P_m$ salvo probabilidad $O(H^{-200})$. El control condicional del término lineal de Taylor se usa incluso en el evento de bifurcación. Se pide revisión. Para una tasa de todo el campo hay que usar una partición común de niveles y garantizar que los cortes elegidos vean la ventana acoplada.
## 13 de diciembre de 2026 · Tasa simultánea con cuatro argumentos

[87, (1)–(10)](avances/87_tasa_del_campo_en_un_dominio_creciente.md) propone acoplamiento con error $\le R^{-4}$ salvo probabilidad $O(R^{-100})$ en $[-R,R]^4\cap\{t-s\ge1/R\}$ para $R=K^\epsilon$ y algún $\epsilon>0$ según $\nu$. Incluye la columna adicional, ambos redondeos, cambios de tiempos logarítmicos y perfiles elegidos con los relojes. En tamaños chicos se usa [71] antes de la partición común. Se pide revisión. La [segunda revisión de 82](avances/revision_82_bis.md) confirmó (R1)–(R5) y la objeción a [Lan, (3.14)]. Sigue incorporar la prueba alternativa en la base de la tasa.
## 13 de diciembre de 2026 · Comparación de Dyson sin usar el lema problemático

En [82, §§1–5](avances/82_variacion_hoja_browniana.md) incorporé (R1)–(R5) de la [revisión](avances/revision_82.md) con su [segunda lectura](avances/revision_82_bis.md). La vía usa [Erdős, Yau y Yin, Teo. 2.2](https://arxiv.org/pdf/1007.4652v7#page=8) para rigidez marginal y compara las derivas mediante una cancelación en la cola del semicírculo. En (1a) se obtiene $C_\varepsilon(1+R)^7 m^{-2/15+\varepsilon}$ para la variación total en $[-R,R]^2$. No se usa [Lan, Lema 3.2] ni su Teo. 1.1. Se pide cotejo de la versión integrada.
## 13 de diciembre de 2026 · Cuestión de medibilidad en las sustituciones

Dictámenes favorables en [revisión de 83](avances/revision_83.md) y [revisión de 85](avances/revision_85.md), esta última tomando [84, (1)] como hipótesis. En [83, §3] incorporé la prueba por aproximación exterior de las puntas. La versión finita que asigna cero en centrado en caso de inviabilidad no tiene por qué ser semicontinua superior. [85, (10)] basta con recortes, sin necesitar la mejora de la revisión.
## 13 de diciembre de 2026 · Campo integrado y regreso al defecto colectivo

El [manuscrito](avances/manuscrito_eje.pdf) de 55 capítulos compiló en 219 páginas con 762 fórmulas separadas. Dictámenes favorables a [84](avances/revision_84.md), [86](avances/revision_86.md) y [87](avances/revision_87.md), con precisiones por incorporar. [88](avances/88_programa_por_intervalos_de_tiempo.md) propone estimar el defecto por intervalo de tiempo físico mediante selección de bandas de filas, y en sentido opuesto por inserción de una omisión estrictamente rentable. Se busca una prueba autónoma del orden de $v(\ell)$, además de su identificación mediante la forma en [67].
## 13 de diciembre de 2026 · Ensayo local con umbral del exterior

[89, (1)–(6)](avances/89_omision_en_una_ventana_competitiva.md) propone que un salto sobre una fila interior en una ventana con $\log^C\ell$ filas, junto a un libre al menos $b$, cuesta $\ell^{-1}\log^{C'}\ell$ por la probabilidad de superar estrictamente $b$, más un error arbitrario. Se retira una ventana temporal corta en el paso de independencia y se absorbe la pérdida del umbral aumentando ligeramente las intensidades. Se piden revisión y aplicación al ganador de cada intervalo.
## 13 de diciembre de 2026 · Signo superior del defecto por intervalos

[90, (1)–(5)](avances/90_costo_de_visitar_todas_las_filas.md) propone $\mathbb E(L-V)+\mathbb E N\le C\log^C\ell(1+m/\ell)$ con $N$ máximo número de omisiones sobre todos los óptimos y $v(\ell)\le C\log^C\ell/\ell$. El argumento compara bandas en clases disjuntas. La mejora propuesta en la revisión de [89] permite identificar el índice de la llegada después de aumentar primeras longitudes de dos tableaux. Se estudiará esa vía para quitar la pérdida logarítmica.
## 13 de diciembre de 2026 · El índice del salto se recupera en los dos tableaux

[91, (1)–(6)](avances/91_dos_tableaux_y_el_indice_del_salto.md) propone una cota sumada en el índice de una transición que salta $h$ niveles en un intervalo de peso a lo sumo $b$. Cada lado de duración por fila $u/d$ contribuye $(1+\sqrt{u/d})^{-h}$ sin logaritmos. En la imagen se lee el último índice a distancia $\le b$ del máximo. La comparación de masas usa un mayorante por una cadena de colas reversibles. Se pide revisión y se aplicará a la reparación simultánea.
## 13 de diciembre de 2026 · Costo medio sin pérdidas logarítmicas

[92, (1)–(6)](avances/92_cota_de_la_perdida_sin_logaritmos.md) propone $\mathbb E(L-V)+\mathbb E N\le C_\nu(m/\ell+\ell^{-1/2})$ y $v(\ell)\le C/\ell$. En las omisiones aisladas se cobra la espera hasta la primera marca útil con el intervalo borrado y se suma su cola exponencial. Los cruces de tres niveles absorben el costo de reparar el resto por bloques. Siguen revisión y búsqueda de la minoración por inserción en ternas de filas.
## 13 de diciembre de 2026 · Una omisión interior forzada a costo inverso de la duración

[93](avances/93_una_omision_forzada_en_tres_filas.md) propone una minoración $c\ell^{-1/2}$ de la probabilidad de perder frente al libre incluso para el plano, y un patrón en tres filas de duración $b$ y probabilidad $\ge c_J/b$ que fuerza una omisión estrictamente rentable. Se usan ensayos incompatibles y control de oscilaciones a escala $\sqrt b$ bajo la supervivencia de [70, (4)]. Sigue justificar la selección de filas y la suma en un óptimo único de la caja.
## 13 de diciembre de 2026 · Orden bilateral del defecto para todo perfil

[94, (1)–(6)](avances/94_minoracion_de_la_perdida_por_intervalos.md) propone $\mathbb E(L-H_G)\asymp m/\ell+\ell^{-1/2}$ en toda caja determinista con $2\le m\le\ell^\nu$. Por entropía abundan los tramos de recorrido moderado. Tras remuestrear tres filas se recupera la terna con multiplicidad a lo sumo tres mediante la etiqueta del óptimo nuevo a medio tramo. Así $v(\ell)\asymp\ell^{-1}$ sin apelar a [25]. Pendiente dictamen. Revisiones favorables a [91](avances/revision_91.md), [93](avances/revision_93.md) y [89](avances/revision_89.md). Las variantes allí añadidas requieren segunda lectura.
## 13 de diciembre de 2026 · Un camino autónomo hacia el primer coeficiente

[95](avances/95_programa_del_coeficiente_por_dos_tableaux.md) fija un plan concreto para pasar de la estimación bilateral al coeficiente de $v$. Al borrar un entorno de la marca que salta una fila se sumarían los huecos de dos tableaux. Surge una función armónica cuadrática de dos contadores. Se ensayará también desplazar las primeras longitudes en muchos niveles para medir la distancia al piso en el pivote. Dictámenes favorables a [90](avances/revision_90.md), [92](avances/revision_92.md) y [sus extensiones con 91](avances/revision_90_91_92_bis.md).
## 13 de diciembre de 2026 · Ley armónica y coeficiente local

[96, (1)–(9)](avances/96_ley_armonica_en_la_terna.md) da una prueba de la fórmula local $\kappa=((3+\sqrt5)/2-5/3+9\sqrt3/(4\pi))^{-1}$ con error de horizonte $O(k^2/\sqrt x)$ al truncar en $k$. La densidad sobre los tres relojes de cada lado es el número exacto de pares de longitudes que permiten el empate. Se pide revisión antes de transferir a una llegada de la canónica.
## 13 de diciembre de 2026 · La ley de dos lados en una llegada de la canónica

[97, (1)–(9)](avances/97_llegadas_de_la_canonica_y_datos_exteriores.md) propone que el costo local sumado de los saltos de tamaño dos tiene media $\kappa$ por la masa de esas llegadas, con error $O(q\ell^{-1/100})$. Dos desplazamientos de los tableaux controlan la separación exterior, y las holguras de [96] fijan la fila a ambos lados incluso con déficit $\ell^{3/100}$. Revisiones favorables a [94](avances/revision_94.md) y [96](avances/revision_96.md). Siguen revisión de la nueva desintegración y cómputo de la masa del pivote.
## 13 de diciembre de 2026 · Regularidad en los dos sentidos desde una frontera estacionaria

[98, (1)–(4)](avances/98_incrementos_en_dos_direcciones.md) propone encerrar los incrementos en tiempo y filas en cada cara de un corte casi óptimo. La cuenta fuerza la salida estacionaria apropiada usando sólo las tangentes de [90, (2)]. El margen sirve para desplazar la primera longitud en $H=\lfloor\ell^{1/100}\rfloor$ niveles y para redistribuir saltos entre intervalos de duración $\ell H^{2/3}/\log^C\ell$.
## 13 de diciembre de 2026 · Conteo del salto de tamaño dos sin repulsión a tiempo fijo

[99, (1)–(8)](avances/99_masa_de_los_dos_empates.md) propone para $\ell^{3/2}\le m\le\ell^2$ que las omisiones de la canónica tienen media $(m/\ell)(1+O(\ell^{-1/1000}))$, y la suma de los costos buenos media $(m/\ell)(\kappa+O(\ell^{-1/1000}))$. Un cambio de repartos entre grupos de $H$ niveles da la cota de brecha en la medida de los dos empates. Queda la comparación de esa suma con las visitas completas y la auditoría de los nuevos cálculos.
## 13 de diciembre de 2026 · Cortes próximos al máximo y dos cortes separados

[100, (1)–(2)](avances/100_listas_de_cortes_y_casi_empates.md) propone momentos uniformes para la lista de celdas competitivas y probabilidad $O(\ell^{-1/700})$ de dos cortes distantes con déficit $\le\sqrt\ell\,\ell^{1/4000}$. La [revisión de 98](avances/revision_98.md) validó el control de los dos incrementos, agregándose el tiempo final a la malla entera. Se trabaja ahora en el precio conjunto con una omisión y en la separación de caminos disjuntos.
## 13 de diciembre de 2026 · Segundo momento y omisión con dos competidoras alejadas

[101, (1)–(3)](avances/101_remuestreo_de_bandas_de_omision.md) propone $\mathbb E Z^2\le \log^C\ell\,(m/\ell)^2$ para el número de filas del interior que falta en algún óptimo libre, y una ganancia de $\ell^{-1/1400}$ en la probabilidad de omitir una fila si hay dos cortes casi óptimos alejados en otra posición. La [revisión de 99](avances/revision_99.md) es favorable tomando [97] y [98] como entradas. En [100, §2] se precisó que las épocas fijadas son las de crecimiento de renglones.
## 13 de diciembre de 2026 · Corrección del test en llegadas malas

La [revisión de 97, §§4–6](avances/revision_97.md) detectó que el test truncado sólo por arriba puede ser negativo fuera de la buena desintegración, por lo que la aplicación a tests acotados en §5 era inválida, también en [99, §5]. En [97, §2] se aplica ahora el piso cero, sin efecto en las llegadas buenas ni en la ley armónica. En §4 se explicitan los $40R$ de posible pérdida del margen conjunto. Las potencias se mantienen. Dictamen favorable a [100](avances/revision_100.md).
## 13 de diciembre de 2026 · Separación en altura pequeña por la brecha de dos líneas gaussianas

[102, (1)–(4)](avances/102_separacion_en_franjas_cortas.md) propone separar en alguno de $\lceil\log(2+\ell)\rceil+1$ cortes dos cadenas sin marcas comunes en $H$ filas, de déficit $\le B_0$. La versión de dos trayectorias de [DOV, Prop. 4.1](https://arxiv.org/pdf/1812.00309#page=23) permite calcular el máximo doble a entrada común y la ley de puentes controla los cambios de ambos extremos. Se solicitará auditoría de esta reducción y se aplicará al ahorro colectivo.
## 13 de diciembre de 2026 · Ahorro colectivo y primer coeficiente sin la expansión anterior

[103, (1)–(5)](avances/103_ahorro_colectivo_y_coeficiente_de_la_forma.md) propone $\mathbb E|L-H_G-\Sigma|\le C(m/\ell)\ell^{-1/30000}$ en una escala de calibración y $v(\ell)=\kappa/\ell+O(\ell^{-1-1/30000})$, con $\kappa=((3+\sqrt5)/2-5/3+9\sqrt3/(4\pi))^{-1}$. Se exigen marcas comunes en dos grupos de filas para comparar por separado los costos que luego se cobran en ventanas temporales disjuntas. La [revisión de 101](avances/revision_101.md) es favorable. Se piden dictámenes sobre [102] y [103] antes de consolidar.
## 13 de diciembre de 2026 · Consecuencias del primer coeficiente en los centros

[104, (1)–(3)](avances/104_umbral_del_centrado_libre.md) deduce, sujeto a la revisión de [103], el término de desplazamiento $-\kappa r(t-s)$ en el campo si $K^{2/3}\ell^{-3/2}\to r<\infty$, y divergencia para $r=\infty$. En una altura el umbral está en $k\asymp t^{9/13}$. Por la estimación de curvatura de [64, (2)] con [72] mejora también el control de la pendiente sin derivar un resto asintótico.
## 13 de diciembre de 2026 · Módulo simultáneo del paisaje y control de la acumulación

La [segunda revisión de 87](avances/revision_87_bis.md) detectó radios temporales incompatibles en la invocación impresa de [DOV, Lema 2.8](https://arxiv.org/pdf/1812.00309v7#page=58) en la prueba de la Proposición 10.5. Se agregó a [87, §6](avances/87_tasa_del_campo_en_un_dominio_creciente.md) una deducción directa de (5) y (8) desde los tiempos diádicos, con extensión continua y composición. Se precisó la elección visitas en la conclusión gráfica de [86]. La [revisión de 103](avances/revision_103.md) es favorable tomando [102] como entrada.
## 13 de diciembre de 2026 · Consolidación del primer coeficiente y lectura de ambos signos

Se incorporan [89]–[94] y [96]–[104] al [manuscrito](avances/manuscrito_eje.pdf) como partes XII–XIV. La [revisión de 102](avances/revision_102.md) avala la separación y la corrección de [97], por lo que quedan cubiertas las entradas de [103]. En [102, §2](avances/102_separacion_en_franjas_cortas.md) se incluye su verificación directa de la isometría para dos entradas repetidas. La [revisión de 104](avances/revision_104.md) confirma el umbral y los centros. La [tercera lectura de 89 y 93](avances/revision_89_93_ter.md) valida las mejoras fuera de la cadena de dependencias. Se sigue con la relación entre los campos centrados en los mismos relojes.
## 13 de diciembre de 2026 · Rigidez por orden entre dos paisajes

[105, (1)–(5)](avances/105_rigidez_por_orden_entre_dos_paisajes.md) propone que dos paisajes $A,B$ con incrementos conjuntamente independientes entre franjas disjuntas y orden $A\ge B-C(t-s)$ deben coincidir casi seguramente. Se reemplaza una franja a la vez en un producto con cortes restringidos. La diferencia se multiplica en (3) por la oscilación tras retirar esa franja del otro factor. Se pidió revisión. La aplicación inmediata es reconocer el límite conjunto en el umbral del centro libre, sin usar los capítulos de la ruta anterior.
## 13 de diciembre de 2026 · Identificación diagonal al umbral y relecturas

[106, (1)–(4)](avances/106_identificacion_del_limite_en_los_mismos_relojes.md) aplica [105] si $K^{2/3}\ell^{-3/2}$ está acotado y da el costo límite en los mismos relojes sin usar [01]–[26]. Se pidieron objeciones independientes. Dictámenes favorables a [105](avances/revision_105.md), a la [prueba directa de 102](avances/revision_102_bis.md) y al [módulo de 87](avances/revision_87_ter.md). Las sugerencias de precisión se incorporaron a [105], la portada y la cita de la cota unitaria en [41]. Se busca además prescindir de las citas de convergencia de trayectorias en [36].
## 13 de diciembre de 2026 · Bisección directa de las trayectorias brownianas

[107, (1)–(7)](avances/107_tubos_brownianos_por_biseccion.md) demuestra la comparación con copias independientes de [36, §2] desde el Teorema 1.3 y el Teorema 2.5 de [DOV](https://arxiv.org/pdf/1812.00309v7). Se suman las oscilaciones diádicas respecto de la interpolación, con una penalización logarítmica en las dos posiciones que se absorbe en el desvío máximo. La prueba usa [87, §6] solamente para la hoja de duración uno. Se pide revisión independiente.
## 13 de diciembre de 2026 · Una sustitución entre dos flancos de Poisson

[108, (1)–(2)](avances/108_error_condicional_de_una_franja_intermedia.md) usa las celdas activas del flanco mayor para pagar el error en la media condicional en las unidades de la pieza central $d$, aunque el total sea mucho mayor. El alcance propuesto es $O(s_d\ell^{-\gamma})$ para $\gamma<1/2$ y perfiles semicontinuos superiores arbitrarios. Se pidió revisión. Dictámenes favorables para [106](avances/revision_106.md) y [107](avances/revision_107.md).
## 13 de diciembre de 2026 · Segundo momento por telescopía en un árbol de intervalos

[109, (1)–(10)](avances/109_segundo_momento_con_los_mismos_relojes.md) propone para dos perfiles de prueba arbitrarios $\mathbb E(X-Y)^2/s_m^2\le C\ell^{-\gamma}(1+m^{1/3}/\sqrt\ell)$, $\gamma<1/2$, al usar el libre y visitas con sus propias tangentes y los mismos relojes. En cada nodo no terminal se multiplica la diferencia de medias condicionales por el cambio del libre entre dos remuestreos exteriores. En los terminales se usa el signo antes de centrar. El tamaño óptimo de esos bloques para estas entradas es $\ell^{3/2}$. Se solicitan dictámenes de [108] y [109] antes de usar su conclusión.
## 13 de diciembre de 2026 · Dos campos en un mismo paisaje y velocidad

[110, (1)–(3)](avances/110_dos_campos_centrados_sobre_los_mismos_relojes.md) deduce de [109] y de los acoplamientos marginales un mismo paisaje para libre y OSBD si $K\le\ell^\nu$, $\nu<3$, con velocidad de potencia en un dominio creciente. Es una ruta adicional a los mismos relojes que admite perfiles de prueba en [109]. El resultado de [87] para el campo físico por separado conserva todo $a<1$.
## 13 de diciembre de 2026 · Muchas ventanas y un presupuesto común para todos los cortes

[111, (2)–(4)](avances/111_ventanas_multiples_con_un_presupuesto_global.md) obtiene una ganancia de orden $\sqrt\ell$ salvo logaritmos en el umbral del libre al retirar la condición de atravesar una fila en tiempo $\le w^2$ en una ventana corta con déficit $\le w$. En $p$ ventanas se paga un factor $(K w^2/\ell)^p$ y las elecciones supervivientes de etiquetas difieren en a lo sumo $b_*/J$ posiciones para el déficit global $b_*$. Se solicitó revisión de la tensorización. Han llegado dictámenes favorables a [109](avances/revision_109.md) y [110](avances/revision_110.md) bajo [108].
## 13 de diciembre de 2026 · Dispersión simultánea con déficit y tiempos muy cortos

[112, (1)–(8)](avances/112_dispersion_en_todas_las_cadenas_casi_optimas.md) propone una cota simultánea $K(1+h(a_*^2/\ell)^r+(h b^{2r}/\ell^r)^{1/(2r+1)})$ para el número de carreras de $r$ filas consecutivas con duración total $\le a^2$ en un intervalo de $h$ filas de una cadena de déficit $b$, donde $a_*=\max(1,a)$ y $K$ es polilogarítmico. Admite extremos escogidos, cortes arbitrarios y todos los óptimos, y cubre omisiones con $a=0$. Se solicitará dictamen. La [revisión de 108](avances/revision_108.md) es favorable y cierra las entradas de [109]–[110].
## 13 de diciembre de 2026 · Colas y repulsión directamente en el ensamble de Charlier

[113, (1)–(10)](avances/113_colas_de_charlier_por_el_semigrupo.md) deriva para $t\ge n$ una cola inferior $C_J\exp(-c_Jy^{3/2})$ para la partícula $J$ y una superior $C\exp[-c\min(y^{3/2},yn^{1/3})]$ para la primera. La transición de adelgazamiento en tres tiempos separa la ventana espectral bajo el borde. Se incluyen las repulsiones cúbica y conjunta y la tangente simultánea para toda duración. La demostración se envió a revisión, independiente de las auditorías en curso de [01]–[08] para el segundo coeficiente. Quedaron aprobados por separado [111](avances/revision_111.md) y [112](avances/revision_112.md).
## 13 de diciembre de 2026 · Paso de una sola media al segundo término y al umbral de una corrección

[114](avances/114_segundo_termino_de_la_forma_y_centrados.md) reduce la identificación de $v=\kappa/\ell-b_P/\ell^{3/2}+O_\epsilon(\ell^{-11/6+\epsilon})$ a [06, (3)] en una única caja determinista de altura $\lfloor\ell^3\rfloor$, para las visitas completas. Bajo esa entrada, el centro con sólo la primera corrección tiene umbral $k\asymp t^{3/4}$ y desplazamiento positivo $b_P(k/t^{3/4})^{8/3}$. En el campo se obtiene la deriva correspondiente. El centro con las dos correcciones basta en $a<7/9$. Se distingue esta implicación de la ley ya demostrada con $g$. Sigue pendiente la revisión independiente y la auditoría de la entrada.
## 13 de diciembre de 2026 · Arranque afín más corto y pendiente de apoyo

[115](avances/115_arranque_directo_y_pendiente_de_apoyo.md) muestra cómo entrar en [23]–[24] directamente con [06, (3)] a $P=8/3$ usando la hipótesis ordinaria, sin [15]–[17] para la comparación. Partiendo de la conclusión de [24] y usando [67], [72], [74], elimina el centro auxiliar y obtiene $b_\lambda=1+\lambda^{-1/2}+\kappa/\lambda^2+O_\epsilon(\ell^{-5/2+\epsilon})$. Para cualquier altura polinómica propone el control del defecto por $\ell^\epsilon\min(1+\sqrt{h/\ell},\sqrt\ell\,h^{1/3})$ con el centro exacto. Pendiente de revisión y de la auditoría de los insumos específicos de la ruta afín.
## 13 de diciembre de 2026 · Comparación conjunta de campos, perfiles de prueba y efecto de la pendiente

[116](avances/116_campos_conjuntos_y_umbral_de_la_pendiente.md) usa las estimaciones propuestas en [115] para dar un solo paisaje con tasa de potencia para libre y OSBD centrados por sus formas físicas y medidos en los mismos relojes, si $a<6/7$. Para dos perfiles de prueba se propone una cota a todo orden. Mantener el valor exacto y usar la pendiente libre da umbral $K\asymp T^{9/11}$ con término lineal $2\kappa(K/T^{9/11})^{11/6}(y-x)$. La pendiente corregida basta para $a<6/7$. Quedan pendientes la revisión y las dependencias de [115].
## 13 de diciembre de 2026 · Integración de la prueba directa de tubos y de la dispersión

El [manuscrito integrado](avances/manuscrito_eje.md), su [fuente](avances/manuscrito_eje.tex) y el [PDF](avances/manuscrito_eje.pdf) pasan a 78 capítulos y 295 páginas. [36, §2] usa ahora [107, (7)] para la independencia aproximada de restricciones separadas. Se agregaron [105]–[106], [108]–[110] y [111]–[112]. Los controles de PDF, fórmulas, citas y palabras de [verificar_general.py](avances/verificar_general.py) pasaron. [verificar_estructura.py](avances/verificar_estructura.py) verificó RSK y Charlier en 25 388 palabras, 900 valores de la función armónica, 574 pares de totales hasta 80 saltos y 190 384 imágenes de primera longitud. Son controles finitos. En la revisión de [01]–[02] se señaló precisar que $P_*$ atraviesa toda $U$ fuera de $J_I$ y que el injerto de $\widehat c_r$ debe visitar $r$. Se incorporarán ambas condiciones en la versión de los coeficientes.
## 13 de diciembre de 2026 · Revisión integral del segundo coeficiente físico

Son favorables los dictámenes de [geometría](avances/auditoria_coeficiente_geometria.md), [conteos y costos](avances/auditoria_coeficiente_conteos.md) y [ahorro y reparación](avances/auditoria_coeficiente_ahorro.md) con [112] y [113, (1), (2), (10)], que tiene [dictamen favorable](avances/revision_113.md). La [revisión de 114](avances/revision_114.md) cierra la implicación desde la segunda afirmación de [06, (3)]. Queda así el segundo término físico $g(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}+O_\epsilon(\ell^{-11/6+\epsilon})$ con las precisiones de las auditorías. La frase de monotonía de [P, prueba del Lema 6] falla para la palabra $333211332$. Se conserva el mínimo en los saltos de $N$ y se usa la identidad para $T$ entre saltos de [04], como verifica la auditoría de conteos §3.2. Para la cota de densidad de [114, §4] ver [65, (2), (4)–(6), §§3–4] y la revisión de [114, §5]. El manuscrito principal incorporó [113] y tiene 79 capítulos, 299 páginas. Pasaron los cuatro programas de verificación. Se pidió una auditoría de las tres partes de la iteración afín, que es adicional a la identificación de $b_P$.
## 13 de diciembre de 2026 · Diferencias mixtas condicionadas y programa de cancelación

[117, (1)–(5)](avances/117_diferencias_mixtas_con_exigencias_previas.md) desarrolla la telescopía de dos exigencias en presencia de otras. Ambos signos fuerzan omisiones y disjunción en las filas intermedias. Con [01] permite reducir la mejora del resto a [117, (6)] para grupos separados. En [118](avances/118_plan_de_cancelacion_por_reparto_de_saltos.md) se registra la estrategia en curso, por transferencia del cambio de una cara al peso de un reparto binomial, aprovechando el signo con un test retrasado. Se solicitó revisión de [117]. [115]–[116] tienen dictámenes locales favorables bajo sus entradas.
## 13 de diciembre de 2026 · Conservar cualquier testigo durante la anticoncentración

[119](avances/119_anticoncentracion_con_testigo_de_un_solo_lado.md) amplifica un casi empate conservando la existencia de una cadena de déficit $\le B$ que pasa un test sobre una sola cara. Se propone $\Pr(Z\cap\mathcal E_I(B))\le K(B/s_h)\Pr(Z)+O_A(\ell^{-A})$ si $\mathcal E_I$ exige dos cadenas disjuntas en una banda posterior de $h$ filas. La elección del corte y de la testigo se permite en la realización. También se precisan los momentos de las listas y el ahorro por origen uniforme de una malla. Siguiente paso de [118], aplicar la estimación a los errores de aproximación de la cara izquierda.
## 13 de diciembre de 2026 · Aproximación de las visitas de la cara izquierda

[120](avances/120_traslacion_local_del_costo_en_una_cara.md) sustituye el costo a izquierda por constantes $g_j$ en celdas temporales. Sólo se leen las primeras $f-\lfloor\ell^{0.966}\rfloor$ filas. El error que afecta a la interacción, los fallos de inversión y los de frontera en [120, (8)] cuestan $K b^2\ell^{-0.01}/s_m$ en la escala propuesta. El producto de las dos probabilidades se obtiene conservando una testigo como en [119]. Pendiente revisión. Resta usar explícitamente el signo en la traslación del reparto binomial.
## 13 de diciembre de 2026 · Suma por partes del costo de visitas a izquierda

[121, (1)–(7)](avances/121_suma_por_partes_en_el_reparto_de_saltos.md) propone la igualdad aproximada $\mathbb E\delta(A,B\mid\varnothing)=\mathbb E[W D_B]+O_\epsilon(\ell^\epsilon b^2\ell^{-0.01}/s_m)$. La variable $W$ se lee en las primeras $f$ filas, tiene esperanza nula y $|W|\le\ell^{-0.748}$. La transición de los costos aproximados a $W$ usa una función de corte Lipschitz en los repartos centrales, donde el vector de costos se mantiene fijo. Siguiente paso, aplicar [12] a una suma local de costos individuales en $B$.
## 13 de diciembre de 2026 · Cancelación propuesta entre grupos separados

[122, (1)–(5)](avances/122_cancelacion_entre_dos_grupos_de_visitas.md) combina [12] y [111] para obtener en la escala de [120] una decorrelación $\ell^{-1/5}$ de $D_B$ frente a los tests sobre las primeras $f$ filas. Junto con [121] daría [117, (6)] y un ahorro adicional de $2\cdot10^{-6}$ en la potencia respecto de $q_R\ell^{-5/6}$ en la diferencia de medias. Las notas [117], [119]–[122] requieren revisión independiente antes de declarar la mejora. Falta la transferencia a la forma física.
## 13 de diciembre de 2026 · Tres controles de la jerarquía afín y revisión de las diferencias mixtas

Dictámenes favorables para el arranque ordinario con $P=8/3$ de [115, §2](avances/115_arranque_directo_y_pendiente_de_apoyo.md) en [reinserción](avances/auditoria_pendiente_reinsercion.md), [duraciones](avances/auditoria_pendiente_duracion.md) e [iteración](avances/auditoria_pendiente_iteracion.md). Conservar la visita obligatoria en la regla local, la lectura del prefijo con el último corte y sin la rejilla futura, la cota de una omisión en filas fijas, el límite de altura de [18] y la variante de [21, §5]. En [22] una exención de visita no elimina el cargo por duración. [115] y [116] tienen además sus revisiones locales. [Revisión de 117](avances/revision_117.md) favorable para las identidades y la reducción, donde el máximo admite el conjunto vacío y la inclusión no estricta. Resta comprobar el control con signo y su transferencia.
## 13 de diciembre de 2026 · Transferencia propuesta con dos escalas y costo de fijar los cortes

[123](avances/123_transferencia_de_la_diferencia_de_medias_a_la_forma.md) aplica [14, (7)] a los cortes equilibrados, traslada por [12, (2)] sólo el residuo del bloque y usa los incrementos de [22, (8)] hasta altura diádica de orden $\ell^3$. Con [122, (5)] daría $\gamma=4\cdot10^{-6}/3$ de ganancia en la potencia $11/6$ del error de forma y dos términos explícitos incluso para $a=7/9$. [Revisión de 119](avances/revision_119.md) favorable, quedan pendientes [120]–[123]. La prueba con centro físico en todo el intervalo de la consigna es independiente de este refinamiento. Siguiente paso, reducir las pérdidas de las diferencias con signo.
## 13 de diciembre de 2026 · Dictámenes locales de la cancelación

Las revisiones [120](avances/revision_120.md), [121](avances/revision_121.md) y [122](avances/revision_122.md) son favorables. En [120] el test de inversión preserva todos los costos tomados en el prefijo acortado. No se ha demostrado lo mismo para el costo exacto del prefijo entero. La suma por partes de [121] usa el peso con el normalizador de cada fibra y su proyección a los relojes de la cara izquierda. [122] da la decorrelación necesaria. El paso [123] al centro físico se revisa por separado.
## 13 de diciembre de 2026 · Ganancia estricta sobre el error del segundo término

[Revisión de 123](avances/revision_123.md) favorable. En [123, §5](avances/123_transferencia_de_la_diferencia_de_medias_a_la_forma.md) se precisó que la ley uniforme en compactos es para las interpolaciones, y la convergencia uniforme en probabilidad en el acoplamiento para los crudos. Con [117], [119]–[122] ya revisadas se alcanza con las dos correcciones explícitas $0<a<(7+4\delta)/(9+4\delta)$ para $\delta=10^{-6}$, incluida la frontera anterior $7/9$. El resto de la forma es $O_\epsilon(\ell^{-11/6-4\delta/3+\epsilon})$. Incorporar estos resultados al suplemento sobre los mismos relojes con las precisiones de las tres auditorías de pendiente.
## 13 de diciembre de 2026 · Perfil exacto de déficits al invertir RSK

[124](avances/124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) propone (3) para todos los costos truncados al imponer cualquier grupo de visitas anterior al nivel $k$, incluso para un cargo arbitrario no negativo de entrada a las filas restantes. El cambio de la primera línea sólo toca puntos con brecha grande frente al sistema duplicado. El argumento propaga las brechas hacia atrás por inversión y la igualdad de los déficits hacia adelante por el teorema de Greene. [Ensayo finito](avances/ensayo_inversion.py) sobre $420949$ pares, ilustrativo. Pendiente revisión. Siguiente aplicación, sustituir los costos aproximados de [120] y estimar la influencia de células de varios tamaños.
## 13 de diciembre de 2026 · Ley de los cambios en una malla de nodos

[Revisión de 124](avances/revision_124.md) favorable, incluido el cargo arbitrario de entrada. El costo recuperado en el nivel $f$ puede diferir del de nivel $k$ que se usó como aproximación en [120]. [125](avances/125_desplazamientos_en_una_malla_y_momentos_del_peso.md) propone mover un nodo modificando los conteos de los dos intervalos contiguos. En el cambio condicionado quedan fijos los pesos de todos los otros nodos de la misma paridad. Se espera un factor $\sqrt N$ en los momentos de la suma de pesos para $N$ nodos. Pendiente revisión de esta fórmula y de su uso para puntajes de interacción.
## 13 de diciembre de 2026 · Peso para la interacción con exigencias previas separadas

[126](avances/126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) propone para dos grupos con exigencias previas a sus lados una reducción a $\mathcal D$, la correlación del incremento de la derecha con los relojes de la izquierda. Se usan costos con una constante por grupo. Para la detección de cadenas disjuntas hay que recuperar esa constante reoptimizando el sufijo después de $f+m$, bajo la cota inferior extra de §1. El número de nodos entra con potencia $1/2$ en [126, (3)] por [125]. Pendientes ambas revisiones. Siguiente paso, la esquina de pares próximos usando el costo local de reparar visitas.
## 13 de diciembre de 2026 · Tres presupuestos para dos omisiones

[127](avances/127_dos_omisiones_de_optimos_con_visitas_previas.md) propone $\mathbb E W^U_{ij}\le C_{\epsilon,\gamma}\ell^{-2+\epsilon}(1+\sqrt{q_H})/s_{j-i}$ para $H\le\ell^{3/2-\zeta}$ y $j-i\ge\ell^\gamma$. Los requisitos previos se ordenan fuera del intervalo intermedio. Las listas de [01] usan el presupuesto global, el ensayo de gradientes sólo un presupuesto polilogarítmico de reparación y la amplificación el presupuesto tras recuperar los costos de los extremos. Enviado a revisión independiente. El siguiente paso es una estimación de fijación de cortes uniforme en la altura madre.
## 13 de diciembre de 2026 · Fijación de cortes y correlación uniformes en la raíz

[Revisión de 125](avances/revision_125.md) favorable. Los sorteos de §2 se hacen con azar nuevo y se usa siempre la misma regla local ante una cuenta negativa. [128](avances/128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) propone el precio $q_H/s_H$ por fijar ambos cortes canónicos en un bloque interior de $H$ filas, independientemente de la altura de la raíz. Para $H\le\ell^{3/2}$ se obtiene la decorrelación $q_H m^{-1/3}$ de su costo con cualquier test de los relojes a distancia $m$ en filas, y una transferencia con ganancia $\min(\rho,\alpha/3,(\tau-\alpha)/3)$. Pendiente revisión. Se pasará a escalas de interacción que dependen de la longitud de cada intervalo.
## 13 de diciembre de 2026 · División en una esquina próxima y tres términos con signo

[Revisión de 126](avances/revision_126.md) favorable. [129](avances/129_cancelacion_y_expansion_con_error_235_sobre_126.md) combina [126]–[128] con $x=\log_\ell H-1$, $p=x_+/2$, $\gamma=2/63$, $y=3(x-p-\gamma)/5$ para elegir el ancho de la esquina en cada padre. La estimación propuesta es $v=v_2+O_\epsilon(\ell^{-235/126+\epsilon})$, con centros explícitos para $a<149/191$. Resta el cierre independiente de [127]–[129]. El exponente se satura en tamaños $H\asymp\ell^{1-3\gamma/2}$ por el costo de muestreo de las celdas y su fallo de inversión. Conviene mejorar la estimación de los pesos en los lugares de brecha pequeña y el precio de omitir una fila en ambos grupos.
## 13 de diciembre de 2026 · Dictámenes de los tres insumos de la división

Favorables [126](avances/revision_126.md), [127](avances/revision_127.md) y [128](avances/revision_128.md). En [128, §3] se incorporó el retardo proporcional al margen para intervalos no centrales. Para reforzar [126] conviene estimar dos cadenas disjuntas en $m$ filas con la misma salida cerca del máximo. Invertir la banda da una brecha pequeña en algún punto intermedio y por orden de incrementos se conserva el techo de la cara contraria. Está en estudio el costo conjunto.
## 13 de diciembre de 2026 · Dos cadenas disjuntas hasta una misma salida

[130](avances/130_dos_cadenas_disjuntas_con_una_salida_comun.md) propone $\Pr(\mathcal P)\le K(d/s_m)^4$ en el interior de la raíz y potencia dos con salida determinista y sin sufijo. La identidad de dos salidas de [08, §3] encuentra un corte $t$ intermedio con brecha pequeña. El orden de incrementos da el techo de [130, (4)] para ese mismo $t$. El segundo techo exterior paga el exceso de posiciones al unir sobre $y$, y en la mitad inicial de la banda queda una amplificación con testigo de [119]. Pendiente revisión. Se investigará cómo emplear las dos potencias en el peso de [125] y en las probabilidades conjuntas de omisión.
## 13 de diciembre de 2026 · Brecha en filas móviles y una omisión cercana

[131](avances/131_salidas_proximas_y_marca_de_una_omision.md) extiende [130, (1)] a dos salidas a distancia $Kd^2$ mediante la identidad de dos salidas en el sistema duplicado. Para una fila de salida que se elige a distancia $O(n)$ de la dada y $d=\sqrt{n\lambda}$, el costo propuesto es $K n^2 r^{-4/3}$ con disjunción en $r$ filas. Si $n$ es polilogarítmico y se pide una omisión canónica cercana se recupera un factor $\ell^{-1+\epsilon}$ por recambio de sus relojes. Pendiente revisión de esta extensión y de su aplicación a los pivotes.
## 13 de diciembre de 2026 · Forma con error 235/126 y cuarto exponente de disjunción

Dictámenes independientes favorables a [129](avances/revision_129.md) con el alcance $0<a<149/191$ para dos correcciones explícitas, a [130](avances/revision_130.md) con el costo $K(d/s_m)^4$, y a [131](avances/revision_131.md). Mantener el orden de fijación de los techos y la testigo en [130]. En [revisión de 129, plan A–C](avances/revision_129.md) se proponen mejoras de transferencia y de eventos conjuntos que faltan por demostrar.
## 13 de diciembre de 2026 · Propagación desde los datos de pivote

[132](avances/132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md) propone un evento exterior $\mathcal G_n$ para la fibra ampliada de [05], fijando los tableaux de registro y los tiempos. El fallo de (7) o de la constancia de los relojes hasta $l\le h-r$ exige [131, (2)] con $d=D\sqrt n$ según (8). La regularidad de pendientes hasta $n\le r^{2/3}\ell^{-\rho}$ se obtiene desde los incrementos temporales [07, (MC3)]. Pendiente revisión. Siguiente paso, insertar este evento en la esperanza de las recompensas de saltos tras centrar por duración.
## 13 de diciembre de 2026 · Conteo de omisiones con test de relojes anteriores

[133](avances/133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md) propone $\left|\mathbb E[Y(N_J-pH-p'(V_J-\lambda H))]\right|\le C_\epsilon\ell^\epsilon q_H r^{-2/3}$, test de los relojes a distancia $\ge r$ antes de $J$. Se usa Mecke con [131] para el radio mínimo malo, los incrementos se promedian en la mayor fibra admisible de [132] y se contabilizan omisiones, no filas, en el término de borde. Ambas notas requieren revisión. Se debe incorporar al peso de [125] la duración seleccionada en la cara de la derecha.
## 13 de diciembre de 2026 · Cobro de la duración contra el peso de una malla

[134](avances/134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) propone [134, (4)] en lugar del último producto con $\mathcal D$ en [126] y [130]. El término de duración de [133] se ensaya con un único desplazamiento de nodo en [125, (4)]. Si se conserva una marca común en las filas libres antes del grupo de la derecha no cambia la cola canónica. Así el término lineal cuesta $q_H H^{-1/3} b/s_m$. Pendiente revisión. Faltan las transferencias A y B del plan de [revisión de 129].
## 13 de diciembre de 2026 · Traslado entre raíces por incrementos de cada tamaño

[Revisión de 132](avances/revision_132.md) favorable, incluida la propagación de una diferencia desde los terminales intermedios. [135](avances/135_transferencia_a_la_escala_de_cada_incremento.md) desarrolla el plan A de [revisión 129]. El residuo canónico localizado se traslada con costo $q_R/s_M$ y al volver a $D_U$ se paga $q_R/s_R$. La transferencia permitiría toda ganancia $\min(\rho,\alpha/3)$ en los parámetros de [128]. En revisión. Resta el plan B, recuperar el precio de las omisiones en ambos lados al fallar el test de inversión.
## 13 de diciembre de 2026 · Precio de ambas omisiones al fallar la inversión

Favorables las [revisiones de 133](avances/revision_133.md) y [135](avances/revision_135.md). [136](avances/136_precio_de_dos_omisiones_en_la_malla.md) da la prueba del plan B de la revisión de [129]. Para $H\le\ell$ se propone el factor $q_H^2$ en los dos errores de [130, (9)] y $q_H$ adicional al cobrar la duración de [134, (4)]. Se usan testigos a déficit positivo con omisión en la canónica privada entre sus cortes. Pendiente revisión independiente. Sigue el balance para $\gamma$ arbitrariamente cercano a $1/6$.
## 13 de diciembre de 2026 · Balance propuesto hasta 15/19 con dos términos

[Revisión de 134](avances/revision_134.md) favorable. Se explicitó el margen de raíz de [134, §1] al usar la mejora de duración de [136]. [137](avances/137_dos_correcciones_hasta_quince_diecinueveavos.md) desarrolla el plan C con $m^{-2/3}$ y la duración aparte. Resulta la propuesta $|v-\kappa_Dp|+|v-v_2|\le C_\epsilon\ell^{-2+\epsilon}$ y ambas convergencias con $v_2$, $\beta$ libre, $0<a<15/19$. [136] y [137] pendientes de revisión. Sigue la consolidación de estas pruebas y la identificación del término siguiente, sin cambiar la prueba para todo $a<1$ con centro físico.
## 13 de diciembre de 2026 · Dos términos hasta todo a menor que 15/19

[Revisión de 136](avances/revision_136.md) favorable en las dos cotas, incluida la conservación de la separación en la frontera, y [revisión de 137](avances/revision_137.md) favorable al balance y la transferencia. Se explicitó la aproximación por la derecha del extremo de $E_1$ y la normalización de los crudos. Así [137, (6)–(8)] prueba las dos convergencias con centro de dos términos y pendiente libre para todo $0<a<15/19$ fijo, en ambos signos. El borde con este centro queda pendiente. En curso, cotejo del volumen sobre la forma y análisis de la contribución de parejas cercanas al término de orden $\ell^{-2}$.
## 13 de diciembre de 2026 · Manuscrito de la forma y controles de integración

Se generó el [tomo II](avances/manuscrito_forma.pdf) de 189 páginas en [Markdown](avances/manuscrito_forma.md), [TeX](avances/manuscrito_forma.tex) y PDF mediante [consolidar_forma.py](avances/consolidar_forma.py), [edicion_forma.py](avances/edicion_forma.py) y [portada_forma.md](avances/portada_forma.md). [verificar_forma.py](avances/verificar_forma.py) con la opción de PDF controló 44 capítulos, 680 bloques de matemáticas, 334 etiquetas y 1291 citas numéricas, incluidas 107 al tomo I. En las clausuras de los dominios de [137] se comprobaron los balances afines por vértices racionales. Se pidieron tres lecturas adversariales de la versión integrada. Los controles automáticos no sustituyen esas lecturas.
## 13 de diciembre de 2026 · Cambio del padre de calibración y recuperación del costo exterior

[138](avances/138_margenes_mas_alla_de_tres_medios.md) propone transferir $\Delta_M(U)$ con precisión $O_\epsilon(\ell^\epsilon/(\ell s_R))$ para $0<\alpha<\tau<1$ manteniendo $\kappa_Dp$. Se calibra en altura de orden $\ell^4$. La extensión de [127] conserva las bandas privadas y recupera el cargo de los dos intervalos de visitas previas en las caras exteriores, aun si el déficit bruto supera $\sqrt\lambda$. Se extienden los usos de [126], [128], [134]. Pendiente de revisión. Para bajar de orden dos falta romper la igualdad de exponentes en $x=-1/4$, por escasez de nodos, y separar las parejas adyacentes.
## 13 de diciembre de 2026 · Conteo espacial de los nodos activos

[139](avances/139_momentos_del_peso_con_pocos_nodos_activos.md) propone ganar $\sqrt{q_H+w_H/w_M}$ en todo uso de la suma de pesos de [136]. A salida fija los efectos de cada escala se leen con gran probabilidad en un tubo determinista. Se cuentan primero las celdas posibles y se usa la cota sólo en productos sin índices simples de la expansión de momentos de [125]. Pendiente de revisión. Corresponde ahora separar las interacciones a distancias cortas.
## 13 de diciembre de 2026 · Contribución de las escalas grandes a orden menor que dos

[140](avances/140_reduccion_del_residuo_a_intervalos_cortos.md) propone reducir $v-\kappa_Dp$ al promedio de los residuos en hojas de $\asymp\ell^\rho$ filas conservando la raíz, con error $O_\epsilon(\ell^{-2-\rho/5+\epsilon})$, $0<\rho\le1/20$. Se usan [138] y [139]. Las parejas que cruzan la frontera a distancia $h$ son a lo sumo $h$. Resta tratar las hojas. Pendientes las revisiones de [138]–[140].
## 13 de diciembre de 2026 · Una media potencia en distancias de al menos dos filas

[141](avances/141_interaccion_de_filas_no_consecutivas.md) propone $\mathbb E|\delta(i,j\mid S)|\le C_\epsilon\ell^{-5/2+\epsilon}$ si $j-i\ge2$, para $S$ determinista arbitrario en un intervalo de hasta $\ell$ filas con márgenes. Dos gradientes adicionales por exterior en tiempos próximos y un rectángulo de cuenta de Poisson entre las llegadas dan la ganancia. Para filas contiguas se obtiene una cola $L_0^{-1/2}$ adicional a $\ell^{-2+\epsilon}$ cuando las llegadas distan al menos $L_0\le\lambda$. En revisión. Ahora se puede intentar retirar $S$ de las interacciones de vecinos antes del análisis local.
## 13 de diciembre de 2026 · Reducción a dos vecinas sin requisitos en otras filas

[142](avances/142_reduccion_a_una_pareja_de_vecinas.md) propone $v(\lambda)=\kappa_Dp(\lambda)-J_M(U)+O_\epsilon(\ell^{-2-1/100+\epsilon})$. $J_M(U)$ es la media por fila de $c_i+c_{i+1}-D_{\{i,i+1\}}$ en la raíz $M=\lceil\ell^{1.54}\rceil$. La pareja queda libre de visitas previas al enumerar de atrás hacia adelante en [117, (2)]. La contracción de escalas [140] reduce a hojas de $\ell^{1/20}$ filas y [141] paga todos los otros sumandos. Las pruebas de [138]–[142] están en revisión. Siguiente paso, expansión de la parte individual de orden dos y cálculo de la interacción de vecinas.
## 13 de diciembre de 2026 · Coeficiente individual de orden dos

Favorable la [revisión de 139](avances/revision_139.md). [143](avances/143_tercer_termino_del_costo_individual.md) propone $\kappa_Dp=v_2+c_{\rm ind}\lambda^{-2}+O(\lambda^{-5/2}\log\lambda)$ con $c_{\rm ind}\simeq0.73587318$. El término cuadrático lateral de $G_{1+x}$ es $(4-14\sqrt3/(2\pi))x^2$ por la función armónica de brechas $b(2a+b)$ y una suma telescópica de la posición de salida. En revisión. Para la forma $v$ aún falta restar $J_M(U)$ de [142].
## 13 de diciembre de 2026 · Integración de la comparación de gradientes y de la transferencia en celdas

[Tomo II](avances/manuscrito_forma.pdf), 44 capítulos y 191 páginas. Incorporé la prueba de (TRm) en [02, §2], el ensayo estacionario en [01, §2], Greene y el alcance de (MC3) en [07, §1] y las precisiones de los tres informes [primera parte](avances/revision_tomo_forma_primera_parte.md), [pendiente](avances/revision_tomo_forma_pendiente.md) e [interacciones](avances/revision_tomo_forma_interacciones.md). Los insertos vuelven a revisión. Pasaron los controles de [verificar_forma](avances/verificar_forma.py), 683 fórmulas y 1319 referencias. Favorables las revisiones de [138](avances/revision_138.md), [140](avances/revision_140.md), [142](avances/revision_142.md) con [141] como entrada y [143](avances/revision_143.md). En [141] explicité el uso de dos celdas de entrada distintas en caso necesario, en [142] la elección determinista de $U$ y en [143] que se usan los coeficientes de Taylor con su resto.
## 13 de diciembre de 2026 · Cambio de altura de la interacción de vecinas

[141](avances/revision_141.md) favorable tras las dos precisiones. [144](avances/144_cambio_de_raiz_de_la_interaccion_vecina.md) propone evaluar $J_M(U)$ en una sola pareja de una raíz de grado arbitrariamente grande con error $O_\epsilon(\ell^{-2-83/600+\epsilon})$. El error al restringir a anclas requiere dos omisiones y disjunción en un margen. Se recopia la banda y se aplica [119, (2)]. En revisión. Sigue pasar al cruce privado de las dos filas.
## 13 de diciembre de 2026 · Ganancia privada y ley armónica de los exteriores

[145](avances/145_reduccion_a_dos_pares_ordenados.md) propone $v=\kappa_Dp-\mathbb E_*\Psi_b(U)+O_\epsilon(\lambda^{-2-1/100+\epsilon})$ en dos semiejes independientes con sendos pares ordenados de Poisson y dos filas interiores. En el signo negativo los empalmes antes y después de las dos llegadas limitan la ganancia privada. El retorno del óptimo privado en una raíz alta se paga por [119]. En revisión. El siguiente paso es una transformada armónica de cuatro letras.
## 13 de diciembre de 2026 · Pesos armónicos y retornos en cuatro letras

Favorable [144](avances/revision_144.md), incluidos en su texto el pago de la inviabilidad y las posiciones al recortar. En [146](avances/146_funcion_armonica_de_cuatro_letras.md) propongo el peso $H_q=\sum q^v$ sobre $u\le v\le w$ bajo las tres holguras, $q=(1+\lambda^{-1/2})^{-1}$. Se obtiene la normalización $(1-q)^2 H_q[l]$ por semieje y una cola $C(d+1)/\sqrt t$ de retorno al umbral $d$ después de $t$ por conteo RSK. En revisión. [Revisión de los insertos](avances/revision_insertos_forma.md) favorable. En [01] del tomo II se cambió $6n^{2/3}$ por $5n^{2/3}$ para la unidad de escalera. Recompilado y verificado.
## 13 de diciembre de 2026 · Límite crítico de la interacción de vecinas

[147](avances/147_coeficiente_de_interaccion_entre_vecinas.md) propone $\lambda^2\mathbb E Z_i=J_*+O_\epsilon(\lambda^{-1/100+\epsilon})$, incluso para los dos signos por separado con sus respectivos límites. Dos palabras críticas de [146] con desplazamientos $b$ y $b+1$ dan $J_b$ y se prueba Cauchy con tasa por comparación de varios niveles en la misma raíz. Pendientes [145]–[147]. En [145] la retirada de pisos sólo requiere [113, (2)] y unión en malla.
## 13 de diciembre de 2026 · Propuesta de tercer coeficiente físico y rango con ese centro

Pasaron las revisiones de [145](avances/revision_145.md) y [146](avances/revision_146.md). [148](avances/148_tercer_coeficiente_fisico_y_campo.md) deduce de [147] $v=v_2+c_{\rm fis}/\lambda^2+O_\epsilon(\lambda^{-2-1/100+\epsilon})$, $c_{\rm fis}=c_{\rm ind}-J_*$. Con centro de tres términos y pendiente libre, TW GUE y campo hasta $a<753/953$. En la ventana de $15/19$ con dos términos queda el corrimiento $-c_{\rm fis}r$. En revisión. El signo y valor numérico de $c_{\rm fis}$ quedan abiertos.
## 13 de diciembre de 2026 · Primer control del signo físico de orden dos

[149](avances/149_signo_del_tercer_coeficiente_fisico.md) propone $J_*\le J_*^+\le1/(2+\sqrt3-G_4)<0.310$ y $c_{\rm fis}>0.425$. Se usa una descomposición en dos sumandos no negativos y la ley regenerativa cuando ninguna palabra con una visita iguala al óptimo privado. $G_4$ es la probabilidad de salida por $Q$ en la palabra equiprobable sin transformar. En revisión. Siguiente paso, consecuencias de necesidad para el centro anterior y estudio del otro sumando.
## 13 de diciembre de 2026 · Criterio de centrado por dos correcciones

Revisiones favorables de [147](avances/revision_147.md) y [148](avances/revision_148.md). Con la entrada de [149], [150](avances/150_umbral_exacto_con_dos_correcciones.md) da necesidad y suficiencia de $k=o(t^{15/19})$ y $K=o(T^{15/19})$ para los límites sin corrimiento con ese centro. En revisión. Integración en el segundo tomo en curso.
## 13 de diciembre de 2026 · Dos correcciones, umbral óptimo

Favorables [149](avances/revision_149.md) y [150](avances/revision_150.md). $c_{\rm fis}>0.425$ y queda demostrada la equivalencia con el crecimiento $o(t^{15/19})$ en el centro anterior. Con tres correcciones alcanza $a<753/953$. [Tomo II](avances/manuscrito_forma.pdf) ampliado a 57 capítulos, 228 páginas y 812 fórmulas, con revisión de la integración aún por realizar. Siguiente línea, correlación con relojes a ambos lados y localización de la suma de pesos de [125].
## 13 de diciembre de 2026 · Dos exteriores en el test de un costo

[151](avances/151_costos_con_relojes_en_ambos_exteriores.md) propone $C_\epsilon\ell^\epsilon q_H(H^{-2/3}+\ell^{-5/6})$ al centrar por duración el costo de un intervalo y multiplicar por cualquier test de módulo uno de los relojes en su complemento. Se invierte también la palabra futura y se divide por distancia a los extremos. En revisión. Siguiente paso, seleccionar grupos de nodos de [125] sólo con esos datos.
## 13 de diciembre de 2026 · Selección de nodos usando dos particiones

[152](avances/152_seleccionar_nodos_con_los_dos_exteriores.md) propone pasar del factor $s_M$ de la madre a $s_H$ en la suma de pesos de [125] al estimar la diferencia mixta. Se retiran las filas derechas y se muestrea el perfil reducido en dos mallas de paso $w_H$ desplazadas medio paso. Cada selector usa sólo puntos ajenos a su propia fibra. En revisión junto con [151].
## 13 de diciembre de 2026 · Comparación de tasas aprovechando los retornos

[153](avances/153_comparacion_de_las_palabras_por_radios.md) propone mejorar la convergencia de $\lambda^2\mathbb E Z_i$ a orden $O_\epsilon(\lambda^{-1/18+\epsilon})$ y la de $J_b$ a $O_\epsilon(b^{-1+\epsilon})$. El empalme conserva la diferencia de conteos centrados entre las llegadas. El cambio de tasas se ensaya en las diferencias de radios diádicos y se paga el retorno. En revisión. La [lectura de la nueva integración](avances/revision_tomo_forma_tercero.md) es favorable, se incorporan dos precisiones a su introducción.
## 13 de diciembre de 2026 · Balance con selección de nodos y comparación por radios

[154](avances/154_tres_correcciones_hasta_veintitres_veintinueveavos.md) propone $v=v_3+O_\epsilon(\ell^{-37/18+\epsilon})$ y ambos límites hasta $a<23/29$ con ese centro. En el balance de la esquina se usan hojas de $\ell^{1/4}$ filas y $1/5<\Gamma<2/9$. En los grupos separados la restricción más fuerte es ahora el término de [151] de tamaño $q_H\ell^{-5/6}$ en la interacción a la escala superior. Favorable [152](avances/revision_152.md) bajo la entrada [151].
## 13 de diciembre de 2026 · Tomo II ampliado a la escala 23/29

Favorables [151](avances/revision_151.md), [152](avances/revision_152.md), [153](avances/revision_153.md) y [154](avances/revision_154.md). Integré [151]–[154] en el [tomo II](avances/manuscrito_forma.pdf), 61 capítulos, 238 páginas, 855 fórmulas y 1714 referencias verificadas. Se ajustaron la frase sobre tensión asintótica de [150] y el origen de las particiones de [152]. En el próximo análisis hay que tratar por separado la fluctuación centrada del residuo colectivo y la del conteo de omisiones para reducir el error $q_H\ell^{-5/6}$.
## 13 de diciembre de 2026 · Centrado del residuo frente a los dos exteriores

[155](avances/155_centrar_el_residuo_con_dos_exteriores.md) propone bajar el precio $q_H\ell^{-5/6}$ a $q_H/s_H$ al restar las medias verdaderas. En los conteos se retiene el cuarto momento de ceros anidados y en los costos se suman las covarianzas por distancia al borde, con lectura de los dos exteriores. En revisión. El precio sólo se aplica al residuo centrado.
## 13 de diciembre de 2026 · Reiteración del cambio de medida y duración

[156](avances/156_cambios_sucesivos_en_una_malla.md) propone reemplazar el residuo de primera variación $T_H=b s_H/d^2$ del segundo término de [152] por $T_H^n+b/d$ en todo orden fijo si $T_H\le1$, y $b/s_m$ por $b/s_H$ en la duración. Elige una partición auxiliar común por producto, conserva los vecinos fuera del cambio y usa la geometría hasta el primer encuentro de las colas. En revisión, con entrada [155] para el residuo del costo.
## 13 de diciembre de 2026 · Reducción de la forma a precisión 21/10

[157](avances/157_reducir_la_forma_a_una_pareja_con_error_de_orden_veintiun_decimos.md) propone $v(\lambda)=\kappa_Dp(\lambda)-\mathbb E_{M'} Z_{i'}+O_\epsilon(\lambda^{-21/10+\epsilon})$ uniformemente para una pareja interior en $\lambda^{1.54}\le M'\le\lambda^P$. Usa tres cambios, hojas de tamaño $\ell^{1/3}$ y $\Gamma<4/15$. En revisión. La tasa de [153] para el coeficiente crítico no aprovecha todavía esta precisión.
## 13 de diciembre de 2026 · Dos llegadas bajo una ley local libre

[158](avances/158_dos_llegadas_en_cuatro_relojes.md) reduce la probabilidad de dos óptimos de omisión en una ventana de tamaño $h^2$, separados por una distancia comparable, a $K h^{-5}$ para cuatro filas con exterior arbitrario. Cuatro pruebas de gradientes dejan un intervalo para comparar los valores de ambos óptimos. En revisión. Favorable [155](avances/revision_155.md), incluida la suma centrada frente a ambos exteriores.
## 13 de diciembre de 2026 · Un retorno bajo las dos leyes armónicas

[159](avances/159_retorno_y_dos_llegadas_bajo_las_leyes_armonicas.md) propone costo $K/h$ en la medida de [147] multiplicada por ambas funciones armónicas, y $K/\sqrt R$ si además se exige retorno después de $R\le\lambda$. Se conservan el orden privado por reflexión lejos del centro y la unicidad de la última caída al trasladar el origen cerca del centro. En revisión. Favorables [156](avances/revision_156.md) y [157](avances/revision_157.md) con las entradas ya revisadas.
## 13 de diciembre de 2026 · Comparación a precisión de raíz cuadrada para una pareja

[160](avances/160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) propone $|\lambda^2\mathbb E_{N_\lambda}Z_{i_\lambda}-J_*|\le C_\epsilon\lambda^{-1/2+\epsilon}$ para $N_\lambda=\lceil\lambda^{120}\rceil$ y también los dos signos. Se usan [158]–[159] por distancia de llegada, se varía el horizonte y se comparan $\lambda$ y $2\lambda$ con un término crítico común. Favorable [158](avances/revision_158.md). En [159] se precisó el caso de clase vacía de las dos visitas. [159]–[160] en revisión.
## 13 de diciembre de 2026 · Propuesta de rango 39/49 con las tres correcciones

[161](avances/161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) obtiene de [157] y [160] la expansión con error $O_\epsilon(\ell^{-21/10+\epsilon})$, una cota puntual de Kolmogorov, ambos límites hasta $a<39/49$ y el acoplamiento conjunto con los libres en ese rango. Favorable [159](avances/revision_159.md). En revisión [160] y [161].
## 13 de diciembre de 2026 · Tomo II hasta 39/49 y controles independientes

Favorables [160](avances/revision_160.md) y [161](avances/revision_161.md). Incorporé [155]–[161] al [tomo II](avances/manuscrito_forma.pdf), con 68 capítulos, 260 páginas, 916 fórmulas separadas y 1911 referencias verificadas. [verificar_forma.py](avances/verificar_forma.py) ahora controla exactamente los vértices de [154] y [157] y los umbrales. [verificar_pareja.py](avances/verificar_pareja.py) controla 2275 identidades de la función armónica y 167481 palabras con caída distinguida, incluyendo el cambio de orden en el pasado. Los 60 primeros coeficientes del retorno $G_4$ coinciden con el conteo alternativo por tablas que se investiga a continuación. El próximo paso es certificar por prefijos una contribución cuantitativa de $J_*^-$.
## 13 de diciembre de 2026 · Retorno crítico, ambas cotas de la contribución positiva

[162](avances/162_retorno_de_cuatro_letras_por_tablas.md) propone representar $G_4$ con tablas de forma $(m,m,r,z)$ y encerrar la parte positiva por $5/1024\le J_*^+<0.290595$. [verificar_pareja.py](avances/verificar_pareja.py) calcula los conteos con dos métodos. Se parte de una condición de supervivencia para siempre después de un prefijo libre. En revisión.
## 13 de diciembre de 2026 · Dos signos de la interacción vecina

[163](avances/163_signo_estricto_de_la_interaccion_vecina.md) propone $J_*^->0.33412$, $J_*<-0.0435$ y $c_{\rm fis}>0.7785$. Las familias para un nivel de ganancia son disjuntas en ese nivel, y se suman los niveles contra la pérdida. [prefijos_pareja.py](avances/prefijos_pareja.py) calcula las masas con enteros y fracciones. Se descartó la versión preliminar que tras la última visita de $P-T_2$ a $-h$ sólo exigía $P-T_2\ge1-h$. Cuando $h\ge2$ no garantiza $P\ge Q$. La cota de (4) mantiene también esa barrera. Al redondear hacia abajo cada masa se usan siete decimales y una comprobación racional del umbral. En revisión. Favorable [la integración del tomo II](avances/revision_tomo_forma_cuarto.md) hasta [161].
## 13 de diciembre de 2026 · Estabilidad del campo al cambiar una región estrecha

[164](avances/164_estabilidad_al_reemplazar_relojes_en_pocas_franjas.md) propone una comparación simultánea del campo en dos realizaciones que coinciden en un tubo salvo en $\le R$ intervalos de ancho $K R^{-30}$ en filas. Se permiten $R\to\infty$ arbitrariamente lentos. La localización usa el primer cruce de la frontera y dos enlaces exteriores para poder aplicar [87] incluso al cortar dentro de una fila. Se busca determinar los límites conjuntos de distintas direcciones en los mismos relojes. Favorable [162](avances/revision_162.md). En revisión [163] y [164].
## 13 de diciembre de 2026 · Independencia en direcciones separadas y signo consolidado

[165](avances/165_independencia_de_campos_en_ventanas_separadas.md) propone el acoplamiento con paisajes independientes cuando divergen las coordenadas relativas de observaciones en los mismos relojes. Incluye alturas con exponentes distintos a tiempo común. [164](avances/revision_164.md) favorable, [165] en revisión. Favorable también [163](avances/revision_163.md) con una implementación independiente de los cálculos y con la precisión de que se usa una misma cota inferior de masa. Integré [162] y [163] en el [tomo II](avances/manuscrito_forma.pdf), 70 capítulos, 266 páginas, 939 fórmulas y 1956 referencias, con $J_*<-0.0435$ y $c_{\rm fis}>0.7785$.
## 13 de diciembre de 2026 · Clasificación de límites conjuntos en los mismos relojes

[166](avances/166_ley_conjunta_de_observaciones_cercanas_y_separadas.md) propone una clasificación por la aplicación afín entre coordenadas físicas de dos observaciones. Los parámetros acotados dan transformaciones de un solo paisaje y las clases separadas dan paisajes independientes. A tiempo final común el parámetro es $(K_a-K_b)/(2K_a^{2/3})$. [165](avances/revision_165.md) favorable. [166] en revisión.
## 13 de diciembre de 2026 · Amplificación a escala logarítmica

[167](avances/167_desviaciones_logaritmicas_simultaneas.md) propone $C_A\log^{2/3}(2+\ell)s_m$ simultáneo en pendientes efectivas comparables, ambas colas, con fallo de orden arbitrario. La estimación en un compacto de [87] se amplifica extrayendo un número fijo de subbandas disjuntas de un árbol de profundidad pequeña frente a $\log\ell$. Cobrar cada corte posible en todos los niveles produciría una pérdida superpolinómica. Se cubren las hojas directamente desde la recta de la raíz mediante [74, (4)]. En revisión. Dictamen [166](avances/revision_166.md) favorable, se explicitó la distinción entre composición física finita y límite.
## 13 de diciembre de 2026 · Tangentes logarítmicas y subtramos interiores

[168](avances/168_tangentes_y_cortes_a_escala_logaritmica.md) da, sujeto a revisión junto a [167], una cota superior para toda duración y la variación de las duraciones de subtrayectorias interiores con déficit arbitrario. El término $\sqrt\ell\log\ell$ en el error adicional de la tangente para pocas filas es necesario incluso para una fila. La prueba negativa usa muchos intervalos de longitud $\ell\log(2+\ell)/20$ y una masa puntual de Poisson.
## 13 de diciembre de 2026 · Incrementos al variar las puntas

Favorables [167](avances/revision_167.md) y [168](avances/revision_168.md). Se precisó el alcance de los cortes de sufijos. [169](avances/169_incrementos_en_tiempo_fisico_y_en_filas.md) propone el módulo simultáneo $C_A(\Lambda+\sqrt{H\Lambda}+H^2/(m\ell^{3/2}))$ para puntas físicas y $C_A\sqrt\ell(\Lambda+\Lambda^{2/3}q^{1/3})$ al añadir $q$ filas según la pendiente efectiva, con $\Lambda=\log(2+\ell)$. Para la escala microscópica se usa [61] invertida y se acota el peso de las últimas $O_A(\Lambda)$ filas. En revisión.
## 13 de diciembre de 2026 · Separación de columnas en una realización

[170](avances/170_copias_independientes_por_separacion_de_columnas.md) propone copias por escalas de separación $lK^{2/3}$. Los costos uniformes de reemplazo son $\Lambda/l$ en la altura y $\Lambda^{7/9}l^{-1/3}$ en el campo sobre un compacto, $\Lambda=\log(2+n)$. La construcción usa tubos más estrechos en el origen para la altura. [169](avances/revision_169.md) favorable tras corregir el paso que adelantaba un corte al tiempo $v$ aunque quedaran marcas en la misma fila. Se conserva esa fila hasta su última marca y se permite como fila de cruce. [170] en revisión.
## 13 de diciembre de 2026 · Distribución empírica a tiempo común

[171](avances/171_ley_empirica_puntual_en_un_solo_ambiente.md) propone convergencia casi segura a Tracy–Widom GUE al promediar columnas consecutivas en los mismos relojes, si $Q=L/(K^{2/3}\log^2(2+n))\to\infty$. La tasa en Kolmogorov añade al sesgo de [75] el término $(1+\log Q)/\sqrt Q$, y las pruebas de Lipschitz fijas pierden sólo $Q^{-1/2}$. La independencia se usa en las clases de residuos de cada incremento, antes de imponer el evento de comparación. [170] y [171] en revisión.
## 13 de diciembre de 2026 · Muestras de campos completos

[172](avances/172_ley_empirica_del_campo_reiniciado.md) propone convergencia casi segura de las leyes empíricas en $C(\{s<t\})$ a la del directed landscape para $Q_f=L/(K^{2/3}\log^{10/3}(2+n))\to\infty$, con tasa $O_A(n^{-\zeta}+Q_f^{-1/3})$ en cada prueba fija de Lipschitz sobre un compacto. El argumento incluye interpolación, las cajas crudas, los dos redondeos y unidades equivalentes en la afirmación cualitativa. Favorable [170](avances/revision_170.md). [171] y [172] en revisión.
## 13 de diciembre de 2026 · Ventana crítica de las medidas empíricas

[173](avances/173_ventana_critica_para_las_leyes_empiricas.md) propone una clasificación para datos geométricos deterministas, en la ley empírica conjunta de la altura y el campo. Si $L/j^{2/3}\to\infty$ hay convergencia en probabilidad a la ley determinista. Para cociente acotado se obtienen medidas aleatorias de ocupación de un único paisaje en subsucesiones. Se demuestra además la minoración de la cola superior de Tracy–Widom desde el determinante de Airy. Favorable [171](avances/revision_171.md). [172], [173] en revisión.
## 13 de diciembre de 2026 · Desviación común de una muestra

[174](avances/174_franja_inicial_y_obstruccion_al_promedio.md) propone una cota inferior $c\epsilon\exp(-C\epsilon(1+D))$ para el sesgo del promedio de la tangente hiperbólica en una muestra fija, con $D=L/j^{2/3}$ y $\epsilon(1+D)\le c\log n$. El prefijo común usa $\lfloor\epsilon j/(1+D)^2\rfloor$ filas. El costo simultáneo de curvatura es de orden $\epsilon$. Favorable [172](avances/revision_172.md), se precisó que el resultado diagonal usa el mismo $n$ e índices para los campos emparejados. [173] y [174] en revisión.
## 13 de diciembre de 2026 · La longitud logarítmica todavía permite desviaciones

Favorables [173](avances/revision_173.md) y [174](avances/revision_174.md). [175](avances/175_barrera_logaritmica_casi_segura.md) propone que con $L\le C K^{2/3}\log n$ falla la convergencia casi segura uniforme, para altura y campo. Incluso con $j_n=\lfloor n^\alpha\rfloor$ y una sucesión determinista de longitudes de ese orden, casi seguramente hay una desviación dentro de todo $[N,2N]$ grande. Se copian grupos de columnas completos en las uniones de sus tubos para conservar la dependencia interna. En revisión.
## 13 de diciembre de 2026 · Estimaciones locales a distintas amplitudes

Favorable [175](avances/revision_175.md), se explicitó la progresión para $N$ real y el alcance del módulo. [176](avances/176_control_local_medible_en_un_tubo.md) propone un evento de fallo $Ce^{-c u^{3/2}}$ para $1\le u\le C_0\log^{2/3}(2+m)$ medible en un tubo de radio $32w_m\sqrt u$. Además de las cotas centrales incluye la pérdida de los recorridos que alcanzan la mitad de la frontera. Esto permite acotar todas las cadenas del tubo máximo por el último nivel defectuoso y la posición de sus puntas. En revisión.
## 13 de diciembre de 2026 · Cobertura por tubos de radio variable

[177](avances/177_suma_de_errores_en_tubos_disjuntos.md) propone una cola exponencial para la suma por direcciones de los últimos niveles defectuosos, ponderados por la escala de la banda. La selección decreciente de intervalos permite pagar $u^{3/2}$ por cada evento retenido sin perder logaritmos de la cantidad de escalas. El nivel más alto se controla directamente con [167], para que la dependencia del exponente en [176] respecto al tope del rango no sea circular. [176](avances/revision_176.md) favorable. [177] en revisión.
## 13 de diciembre de 2026 · Reemplazar el prefijo por la parábola

[178](avances/178_energia_de_los_cortes_y_aproximacion_exterior.md) propone una comparación con un funcional que mira sólo las filas posteriores a $\delta K$ en un tubo de ancho fijo. Se controla primero la suma de las pérdidas cuadráticas en los cortes y luego se aproxima el prefijo con una segunda precisión, usando una recta para el signo inferior. La probabilidad de afectar a una fracción fija de $J$ direcciones separadas es $\le 2e^{-cJ}+O_A(n^{-A})$. Favorable [177](avances/revision_177.md). [178] en revisión.
## 13 de diciembre de 2026 · Umbral propuesto para la ley empírica puntual

[179](avances/179_umbral_casi_seguro_para_la_altura.md) deduce de [178] y de la obstrucción [175] el criterio necesario y suficiente $L/(K^{2/3}\log(2+n))\to\infty$ para la convergencia casi segura de la medida empírica puntual en Kolmogorov uniforme en la localización. Sólo se usa la fracción de errores para acotar el sesgo medio de la ley de los funcionales exteriores. [178] y [179] en revisión.
## 13 de diciembre de 2026 · Umbral puntual confirmado

Favorables [178](avances/revision_178.md) y [179](avances/revision_179.md). Se distinguió el grado de la unión del de la ventana de orígenes. Esto cierra la condición $L/(K^{2/3}\log n)\to\infty$ para la convergencia casi segura en Kolmogorov uniforme en la localización. Para los campos [172] y [175] dejan una diferencia de potencias de logaritmo. En una caja que atraviesa el origen la posición del corte a nivel cero puede depender de la dirección. No se puede usar sin más la disjunción de [177] a radios chicos para ese corte móvil.
## 13 de diciembre de 2026 · Costo de posiciones de cruce variables

[180](avances/180_error_medio_en_todas_las_posiciones_de_corte.md) propone una cota simultánea en los cortes situados a distancia $dK$ de la fila cero. Por cada banda el número de clases de independencia es a lo sumo $C(R/d+d^{-1/3}\Lambda^{1/3})$, limitado además por el número $J$ de direcciones. No se puede suprimir el primer término por [177] porque el origen transversal puede variar. El pago total incluye $(R\Lambda^2/J)^{1/3}$. El intento de cortar en todos los cruces de trayectorias sin controlar los incrementos acumulaba los errores de los tramos cortos. En revisión.
## 13 de diciembre de 2026 · Estabilidad uniforme por fracción de índices

[181](avances/181_estabilidad_media_de_todas_las_cajas.md) propone que, para $J\ge C_\xi\log^2 n$ direcciones separadas, en todas salvo una fracción $\xi$ sea posible cambiar la parte interior $|r|\le\delta K$ y el exterior del tubo a costo $\xi$ en norma uniforme sobre un compacto. Se controlan los cortes de una partición geométrica con piezas extremas unidas a sus vecinas. Cada vez que hay un corte alejado, la suma de pérdidas cuadráticas supera la correspondiente a la recta. En revisión.
## 13 de diciembre de 2026 · Dos condiciones suficientes para promedios de campos

[182](avances/182_promedios_de_campos_y_compactos_fuera_del_origen.md) propone reducir la longitud suficiente a $L\gg K^{2/3}\log^2 n$ sobre todos los compactos y a $L\gg K^{2/3}\log n$ sobre compactos de $\{s<t<0\}\cup\{0<s<t\}$. Se conserva [172] como resultado con tasa explícita. Para compactos separados de la fila cero basta controlar la frecuencia de salidas de tubos de radio fijo mediante una lista de radios con cola cúbica exponencial. [180](avances/revision_180.md) favorable, [181], [182] en revisión.
## 13 de diciembre de 2026 · Tomo de direcciones y muestras empíricas

Favorables [181](avances/revision_181.md) y [182](avances/revision_182.md). El [tomo III](avances/manuscrito_observaciones.pdf) reúne [164]–[182] con tabla de alcances, 19 capítulos, 65 páginas, 224 fórmulas separadas, 93 etiquetas y 368 referencias numéricas. Se genera con [consolidar_observaciones.py](avances/consolidar_observaciones.py) y se verifica mediante [verificar_observaciones.py](avances/verificar_observaciones.py). Las pruebas discretas comprueban 38926 particiones de ventanas y 19440 composiciones afines racionales. No sustituyen los argumentos probabilísticos. Hay inspección visual del PDF y en curso una revisión de integración.
## 13 de diciembre de 2026 · Enmienda bibliográfica de los tomos II y III

Favorables [181](avances/revision_181.md) y [182](avances/revision_182.md). La auditoría integrada advirtió que el generador al ajustar los metadatos también cambiaba el título de [Vol] en el cuerpo de TeX. Afectaba a las referencias al primer tomo en los PDF y TeX de los tomos II y III. Se acotó el reemplazo al preámbulo y se añadieron comprobaciones automáticas del título y subtítulo contra el tomo I. Ambas compilaciones y los cotejos ampliados pasaron de nuevo, 266 y 65 páginas.
## 13 de diciembre de 2026 · Diámetro de curvas casi óptimas en el paisaje

[183](avances/183_curvas_de_accion_casi_maxima_en_el_paisaje.md) propone una cota $C_B a r^{-7/2}\log(2/a)$ para la probabilidad de separación al menos $r$ con déficit $\le a$, para un par determinista de puntas. A un corte se usa estacionariedad de las dos hojas con parábola, de [166], y la esperanza de una diferencia simétrica al inclinar el máximo. La existencia compacta y el módulo no requieren puntas deterministas. En revisión.
## 13 de diciembre de 2026 · Pérdida en el sufijo y cortes a distancias pequeñas

[184](avances/184_omision_inicial_y_modulo_de_todas_las_trayectorias.md) propone una descomposición del déficit de cualquier trayectoria con déficit acotado en los mismos relojes. Se usan la pérdida de peso en las filas visitadas, las omisiones iniciales y el dato del perfil. El módulo de todos los cortes se prueba anteponiendo un enlace en cada tramo por separado. La cota cubre $K$ de crecimiento lento frente a $\ell$. [183](avances/revision_183.md) favorable. [184] en revisión.
## 13 de diciembre de 2026 · Comparación en ambos sentidos de conjuntos de curvas

En [185](avances/185_aproximacion_bilateral_de_las_curvas_por_accion.md) se aproxima cada curva de déficit a lo sumo $D$ en ambos sentidos con tolerancia $C R^{-3}$ en el déficit y $C(R^{-1/2}\sqrt d+R^{-2/3}\log^{2/3}(2+R))$ en posición. La prolongación de cada tramo en su propia recta cancela los términos de pendiente y permite ganar una potencia para los óptimos. [184](avances/revision_184.md) favorable. [185] en revisión. Incorporadas precisiones de [la auditoría del tomo III](avances/revision_tomo_observaciones.md) en la portada, recompilada y verificada, 65 páginas.
## 13 de diciembre de 2026 · Diámetro por inclinación de los incrementos

[186](avances/186_inclinaciones_y_diametro_de_incrementos.md) mejora el exponente $7/2$ del diámetro de [183] a $2$ con dos logaritmos. Para puntas fijas, separación $r$ y déficit $a$ se propone $C_B a r^{-2}\log^2(2/r)$. En los niveles finos la cota ordinaria de segunda diferencia no es sumable sobre todos los niveles. Promediando en el parámetro de inclinación se incorpora una cola exponencial en $r/\sqrt h$ sin pérdida en $a$. En revisión.
## 13 de diciembre de 2026 · Tasa de localización en la geodésica

[187](avances/187_localizacion_cuantitativa_en_la_geodesica_unica.md) obtiene para puntas deterministas error uniforme $C R^{-2/3}\log^{2/3}(2+R)$ con fallo $O(R^{-8/3}\log^{2/3}(2+R))$ para todos los óptimos y perfiles. Se comparan por vez sólo dos nodos interiores, usando el costo $R^{-4}$ en lugar de $R^{-3}$. Se incluye el límite conjunto puntual y de la trayectoria. [185](avances/revision_185.md) y [186](avances/revision_186.md) favorables. [187] en revisión.
## 13 de diciembre de 2026 · Número de curvas para una precisión dada

[188](avances/188_cubrimiento_por_coeficientes_de_las_curvas.md) propone un cubrimiento determinista en norma uniforme de todas las curvas de déficit $\le A m$ con $M\le m$. El logaritmo del número de bolas de radio $r$ es $O((m/r^2)^{3/4}\sqrt{\log(2m/r)})$. Usando sólo la regularidad de exponente $1/2$ se pagaría $r^{-2}$. La mejora usa el presupuesto común de pérdidas locales al redondear los coeficientes de las interpolaciones diádicas. En revisión.
## 13 de diciembre de 2026 · Variación respecto del umbral de déficit

[189](avances/189_variacion_de_las_curvas_al_cambiar_el_deficit.md) propone una cota lineal en la variación $\delta$ para la probabilidad de movimiento en distancia de Hausdorff mayor que $r$ a precisión fija. Aislando una celda de curvas y comparando pendientes, las inclinaciones con un testigo en esa celda forman un conjunto de longitud $O(\delta/b)$ para separación de incrementos $b$. Consecuencia propuesta para puntas deterministas, los déficits positivos de los máximos locales evitan simultáneamente cualquier conjunto nulo prefijado. En revisión. [187](avances/revision_187.md) y [188](avances/revision_188.md) favorables. La tasa de [187] es para las puntas redondeadas en el caso físico puntual.
## 13 de diciembre de 2026 · Convergencia variacional y eliminación de la tolerancia

El control de [189](avances/revision_189.md) fue favorable, se precisó la aplicación del módulo y un ejemplo de comparación de tasas. [190](avances/190_convergencia_variacional_y_de_subniveles.md) propone la $\Gamma$-convergencia en probabilidad para las trayectorias, con recuperación de toda curva de acción finita incluso con puntas variables. Para puntas y umbral deterministas se da convergencia de Hausdorff con el mismo nivel de déficit en ambos modelos y en el paisaje, conjunta con el campo. En revisión.
## 13 de diciembre de 2026 · Cota desde una punta sin pérdida por el horizonte

[191](avances/191_control_local_sin_logaritmo_del_horizonte.md) acota la posición inicial o final, hasta escala de tiempo $d$, por $C(d^{2/3}U+\sqrt{ad})$ tras retirar la pendiente de referencia. La variable de cola exponencial sirve simultáneamente para todos los horizontes $\ge d$ y pendientes a distancia $O(d^{-1/3})$ de la referencia. Una recurrencia sobre tramos de tamaño doble absorbe los logaritmos. En revisión.
## 13 de diciembre de 2026 · Repulsión para un número arbitrario de longitudes

[192](avances/192_repulsion_conjunta_de_bloques_de_particulas.md) extiende [113, (2)] a $k$ partículas consecutivas entre las primeras $J$ fijas con exponente $k^2-1$. Se fija una coordenada central, se retiran todos los factores cruzados y se aprovecha MTP$_2$ tras marginalizar. En revisión. Favorables [190](avances/revision_190.md) y [191](avances/revision_191.md).
## 13 de diciembre de 2026 · Concatenación disjunta con extremos variables

[193](avances/193_prolongacion_de_cadenas_con_tiempos_distintos.md) prueba que al añadir una cadena sin tope a otras $k-1$ de topes prescritos, la ganancia es al menos la longitud de la fila $k$ de RSK. Por bloques auxiliares y Greene se obtiene la prolongación conjunta en bandas independientes sin imponer un mismo tiempo en la juntura. [Verificación finita](avances/verificar_prolongacion.py) en 1093 palabras, 38 255 topes y 302 968 plazos. [192](avances/revision_192.md) favorable. [193] en revisión.
## 13 de diciembre de 2026 · Ventanas pequeñas para curvas disjuntas, incluso subóptimas

[194](avances/194_curvas_disjuntas_casi_optimas_en_dos_ventanas.md) propone para $k\ge2$ fijo y curvas disjuntas de déficit total $a$ entre ventanas de radio $e$ (tiempo uno) la cota $C_k(a+\sqrt{e\log(2/e)})^{k^2-1}$, sin restricción numerable de puntas. [Bates, Ganguly y Hammond, teorema 1.16](https://arxiv.org/pdf/1912.04164#page=16) se verificó como antecedente para geodésicas. La prueba interna usa bandas adicionales de altura relativa $e^{3/2}/\sqrt{\log(2/e)}$, RSK con entradas variables y [192]. La testigo en la banda central se vuelve a elegir sin usar el acoplamiento. En revisión.
## 13 de diciembre de 2026 · Estimación bilateral para el tiempo de confluencia

[195](avances/195_confluencia_hasta_un_tiempo_fijo.md) deduce de [194] y [191] todos los momentos del número de geodésicas disjuntas en un rectángulo y, hacia destino común, del número de posiciones distintas tras un tiempo $h$ desde entradas en una ventana de longitud $h^{2/3}$. Para puntas deterministas a distancia $d$ se obtiene orden $\min(1,d/h^{2/3})$ para la probabilidad de seguir separadas si $h$ no supera la mitad del horizonte. En revisión.
## 13 de diciembre de 2026 · Separación máxima durante todo el recorrido

[196](avances/196_separacion_maxima_de_geodesicas.md) propone orden $\min(1,d/r)$ para la probabilidad de alcanzar separación superior a $r$ hasta $r\le c H^{2/3}$, en horizonte $H$ y con un extremo común. La estimación simultánea cuenta todas las familias de subintervalos con interiores disjuntos en una lista numerable. En revisión. [193](avances/revision_193.md) y [195](avances/revision_195.md) favorables, con precisiones añadidas sobre el condicionamiento de las bandas y el rango de [195, (6)].
## 13 de diciembre de 2026 · Puntas móviles y tasa conjunta respecto de las puntas límite

[197](avances/197_estabilidad_en_puntas_elegidas_y_tasa_puntual.md) compara todas las cadenas de puntas seleccionables en una vecindad de un par determinista con la geodésica de ese par. Se truncan el máximo y el mínimo con geodésicas de referencia para cada par de cortes por vez. La altura puntual y la trayectoria quedan comparadas a tasa de potencia con $\mathcal L(0,0;0,1)$ y su geodésica. En revisión. Favorables [194](avances/revision_194.md) y [196](avances/revision_196.md). Se corrigió la apertura de fórmula en [196, §2].
## 13 de diciembre de 2026 · Precio condicional para puentes de número creciente

[198](avances/198_repulsion_condicional_en_puentes_de_muchas_lineas.md) obtiene la cota cúbica en cualquier brecha consecutiva al centro de $j\le L^3$ puentes de Poisson condicionados a orden y piso. El costo es polinómico en $L$ si $\log U\ge L^{12}$ en una semiventana de duración $U$. Se usa una integral positiva del determinante exponencial y desplazamiento en bloque. En revisión. [197](avances/revision_197.md) favorable, incluida la tasa conjunta puntual con puntas límite para todo $0<a<1$ fijo.
## 14 de diciembre de 2026 · Bloques seleccionados con pisos y techos

[199](avances/199_paquetes_seleccionados_en_las_primeras_lineas.md) construye un evento simultáneo para las primeras $\lfloor L^3\rfloor$ líneas de RSK, $\log n\ge L^{14}$. Se aprovecha la cota diagonal de Charlier para hallar un bloque con barreras lejanas. Se descarta su regla de elección antes de condicionar y se pueden multiplicar precios de ventanas deterministas disjuntas conservando medidas exteriores. En revisión.
## 14 de diciembre de 2026 · Auditoría del puente y ampliación de las pruebas

Favorable la [revisión de 198](avances/revision_198.md) con comprobación exacta de determinantes en 914 parejas de extremos. La próxima extensión trata prescripciones simultáneas de brechas en un mismo tiempo, con umbrales distintos. En intervalos separados ya se tiene el producto de [199, (3)] en revisión.
## 14 de diciembre de 2026 · Repulsión condicional con distintos umbrales

[200](avances/200_varias_brechas_en_un_mismo_puente.md) desplaza en el mismo puente varios grupos anidados de coordenadas. El volumen de preimágenes y los cocientes de Vandermonde conservan dos factores por cada par de partículas conectado por brechas pequeñas, con el mayor umbral entre ellas. Para bloques contiguos se itera sin suponer independencia de sus interiores. En revisión.
## 14 de diciembre de 2026 · Encuentros de brechas en tiempos posiblemente coincidentes

[201](avances/201_brechas_pequenas_en_una_lista_de_tiempos.md) propone el precio $L^C\alpha^m f^{(B-m)/2}$ para listas de $m$ índices con umbral $\alpha S$ y ventana de longitud $fS^2$. Se usa la repulsión condicional anterior en la primera posición de cada sublista. Los exponentes de cada subárbol son no negativos aunque algún exponente local sea negativo. Para $(1,2,1)$ se obtendría $\alpha^3 f^{5/2}$ salvo logaritmos. [199](avances/revision_199.md) favorable. [201] en revisión.
## 14 de diciembre de 2026 · Identidad triangular en palabras

[202](avances/202_identidad_de_brechas_para_salidas_multiples.md) obtiene por RSK una expresión exacta del déficit óptimo conjunto de $k$ cadenas con plazos diferentes mediante $k(k-1)/2$ brechas observadas en tiempos intercalados. Se prueban ambas desigualdades y la condición de sublistas de [201]. [Comprobación](avances/verificar_tabla_rsk.py) en 251 036 listas de 1365 palabras sobre cuatro letras y 13 720 listas adicionales hasta seis cadenas. En revisión.
## 14 de diciembre de 2026 · Cadenas libres en ventanas desiguales

[203](avances/203_cadenas_disjuntas_entre_ventanas_desiguales.md) propone para $k$ cadenas libres disjuntas y $m=k(k-1)/2$ el precio $L^C\alpha^m f^{(k^2-1-m)/2}$ entre ventanas de anchos $\alpha^2 W,fW$ y déficit $\alpha S$ con márgenes logarítmicos. Se corrige el emparejamiento de cadenas por orden de etiquetas antes de mover las entradas. En el régimen de [07] la potencia de $\delta$ pasa de $9/8$ a $3/2$. En revisión. Favorables [200](avances/revision_200.md) y [201](avances/revision_201.md), con precisión tipográfica sobre las inclusiones.
## 14 de diciembre de 2026 · Ventanas continuas, contactos en las puntas y estrellas

[204](avances/204_ventanas_del_paisaje_y_ausencia_de_brazos.md) pasa [203] y [194] a ventanas del paisaje con disjunción en tiempos interiores. Para dos puntas dadas se obtiene $C_k a^{k^2-1}$ con $a$ el déficit total a escala uno y ninguna pérdida logarítmica. Para estrellas con déficit positivo se estima la probabilidad de observar una en un rectángulo de escalas $d^2,d^3$. Se recuperan cotas superiores conocidas de [Dauvergne, Teo. 1.5](https://arxiv.org/pdf/2302.07802#page=7), citado como antecedente. [202](avances/revision_202.md) favorable. [204] en revisión.
## 14 de diciembre de 2026 · Conjunto de geodésicas al mover la posición inicial

[203](avances/revision_203.md) favorable, con 116 631 controles de conexiones y 836 580 de la desigualdad cuadrangular. [205](avances/205_geodesicas_hacia_un_destino_fijo.md) caracteriza todas las geodésicas hacia un destino determinista desde un tiempo fijo por sus dos versiones laterales. Se propone divergencia de la suma de saltos en todo intervalo, y finitud en compactos de la $p$-variación para todo $p>1$ con todos los momentos. En revisión.
## 14 de diciembre de 2026 · Autorización complementaria de consulta de la investigación paralela

Por instrucción expresa del usuario de 14 de diciembre de 2026 queda ampliado el alcance de consulta de AGENTS.md. Está autorizado leer todos los documentos, pruebas, resultados parciales y experimentos de la carpeta superior OSBD-Codex/ de la investigación paralela a densidad fija. Deben consultarse especialmente [su registro](../REGISTRO.md), [la prueba principal](../avances/prueba_objetivo.md), [la guía](../avances/objetivo_2/README.md) y [objetivo_2/](../avances/objetivo_2/). Se puede volver a consultar periódicamente. Examinar en particular equilibrio estacionario, curvatura, paisaje, coalescencia, geodésicas, discrepancias y aproximaciones fuertes, verificando uniformidad al tender $c$ a cero y evitando dependencias circulares. **Sólo lectura fuera de eje/. No modificar ningún archivo de la carpeta superior.** Todos los desarrollos propios, incluidos experimentos, verificaciones y auditorías, quedan exclusivamente dentro de eje/. Se mantienen el objetivo para todo $0<a<1$ fijo, el trabajo persistente, el registro de avances y descartes, y la revisión adversarial independiente de cada prueba.
## 14 de diciembre de 2026 · Cierre de revisiones sobre las estrellas y las dos versiones

Favorables [204](avances/revision_204.md) y [205](avances/revision_205.md). Precisado en [205] que al intercambiar sufijos de geodésicas se exige destino común. El próximo paso sobre las trayectorias es su aproximación conjunta al recorrer un intervalo de orígenes, incorporando los saltos de la geodésica.
## 14 de diciembre de 2026 · Guía de consulta incorporada a AGENTS.md

Leída la [instrucción complementaria](EJE_consulta_densidad_fija.md), se actualizó [AGENTS.md](AGENTS.md) por pedido expreso para conservar la autorización de sólo lectura y la trazabilidad exigida. Primera prioridad de consulta, tomo II de la carpeta superior para cambios de extremos y coalescencia tras [203]–[205]. Mantener versiones, hipótesis y auditorías separadas, y calcular explícitamente el alcance en $c\downarrow0$.
## 14 de diciembre de 2026 · Todas las trayectorias hacia un destino común

[206](avances/206_grafo_de_todas_las_trayectorias.md) compara el grafo completo con cualquier selección de cadenas por origen, incluidos los óptimos exactos y los perfiles de [184]. Basta una por nodo para la aproximación inferior. Encuentro temprano con un borde o costo de tres curvas por [204]. El error y su probabilidad tienen exponente $3/8$ en $R$ salvo logaritmos para déficit $O(R^{-3})$. Consulta del tomo II de densidad fija, caps. 32 y 45, sin usar sus cotas interiores. En revisión independiente.
## 14 de diciembre de 2026 · Convergencia de los saltos de las trayectorias

[207](avances/207_alinear_los_saltos_de_las_trayectorias.md) da convergencia $J_1$ con tasa para la selección exacta por cortes lexicográficos normales. Se mueve la posición inicial con semilla o la posición final con cualquier perfil fijo en el parámetro. Se prueban ambas convenciones laterales. Se adapta el alineamiento del tomo II cap. 42 §2, sin usar sus estimaciones a densidad fija. En revisión independiente.
## 14 de diciembre de 2026 · Velocidad afín y curvatura promediada

[206](avances/revision_206.md) favorable. Aclarado el sentido del evento común. [208](avances/208_forma_dual_y_curvatura_media.md) identifica por prueba directa $G(c)=cg(1/c)$, $v(r)=\sup_c(G(c)+rc)$ y los apoyos, con $v(-m)$ hasta el orden $m^{-6}$ inclusive y error $O_\epsilon(m^{-31/5+\epsilon})$. Se controla la secante de las velocidades con error relativo de potencia a distancias polinómicas. El tomo III de densidad fija permite interpretarla como media de $v''$, que vale $(2+o(1))c^{3/2}$ si además $d/c\to1$. No da aquí curvatura puntual uniforme. En revisión.
## 14 de diciembre de 2026 · El campo de tiempos físicos y las cadenas en la orientación transversal

Favorable [207](avances/revision_207.md), aclarados el intervalo fijo y las filas intermedias. [209](avances/209_campo_en_tiempos_fisicos.md) pasa del campo del eje al de tiempos físicos $Ts,Tt$ y columnas cerca de $Ks,Kt$ con amplitudes $\sigma_0=c^{-1/6}$, $\tau_0=2c^{2/3}$ y centro exacto $T(t-s)v(r)-r(j-i)$. Los dos paisajes en los mismos relojes se relacionan por reflexión. Se trasladan las cadenas con tolerancia en ambas direcciones y se aísla la cuestión de las amplitudes de equilibrio en (5). En revisión.
## 14 de diciembre de 2026 · Cortes ordenados al variar las columnas

Favorable [208](avances/revision_208.md). [210](avances/210_orden_en_las_columnas_y_perfiles.md) permite variar la columna inicial con semilla, plano o perfil de premio efectivo cóncavo, y la final con cualquier perfil común, en el campo de [209]. Tasa $J_1$ para los caminos exactos en tiempo físico. Contraejemplo finito al orden general para perfiles trasladados. En revisión.
## 14 de diciembre de 2026 · Oscilación del equilibrio al acercarse al eje

Favorables [209](avances/revision_209.md) y [210](avances/revision_210.md), con las precisiones de umbral, malla y compleción. [211](avances/211_oscilacion_ordinaria_y_origen_estacionario.md) prueba $\mathbb E\sup_{|i|\le n}|h_i-h_0+ri|\le C_\nu\sqrt{\ell n}$ en la ley ordinaria para $n\le\ell^\nu$. En la característica se obtiene primer momento a escala $S$ y probabilidad $\le C A^{-3/2}$ de algún origen óptimo a distancia mayor que $2 A K^{2/3}+1$ hasta el rango de la comparación de campos. Usa el principio variacional de A §3.1, sin extrapolar tasas interiores. En revisión.
## 14 de diciembre de 2026 · Horizonte conjunto con error de potencia

[211](avances/revision_211.md) favorable con corrección ya hecha. Para los destinos múltiples se traslada la familia entera antes de aplicar [60]. [212](avances/212_horizonte_estacionario_en_ventanas_polinomicas.md) acopla el equilibrio ordinario con el horizonte de BSS. Se usan listas de pendientes y ventanas que crecen con potencia pequeña, y se integra el error en la pendiente. La comparación con dos semillas a gran antigüedad tiene costo medio explícito en el paisaje. Se aplica la invariancia de BSS sin presuponer una tasa de mezclado del equilibrio. En revisión.
## 14 de diciembre de 2026 · Rivales disjuntos en tubos

Favorable [212](avances/revision_212.md). [213](avances/213_dos_caminos_disjuntos_en_un_tubo.md) adapta Mecke y Harris del tomo I cap. 10, con premios recortados para no multiplicar el fallo de [209] por el número de parejas. Se excluye un rival de buen premio sin marcas comunes a distancia pequeña en un intervalo, para extremos escogidos entre una lista polinómica, y con una variante de dos límites para una entrada independiente. En revisión.
## 14 de diciembre de 2026 · Evolución y óptimos estacionarios

[214](avances/214_evolucion_estacionaria_y_trayectorias.md) acopla con error de potencia la evolución desde el horizonte estacionario, uniforme en tiempo positivo separado de cero por una potencia pequeña, y los óptimos desde la entrada hacia listas de destinos fijados de antemano. Se usan barreras de semilla trasladadas y anticoncentración en un hueco del perfil en cortes intermedios. No se presupone independencia del paisaje pasado. En revisión.
## 14 de diciembre de 2026 · Átomo de coincidencia

Favorable [213](avances/revision_213.md) con desempate boreliano explícito. [215](avances/215_igualdad_exacta_de_dos_equilibrios.md) recupera el átomo de igualdad exacta de todos los gradientes de un bloque junto al horizonte para sitios y tiempos ordinarios. Se usa la geometría del tomo II cap. 33 con [213] y [214], y se verifica el alcance simultáneo de los lemas 3.3 y 5.1 de Dauvergne. El argumento es cualitativo. En revisión.
## 14 de diciembre de 2026 · Recurrencia para todas las potencias de la oscilación

[214](avances/revision_214.md) favorable con la corrección ya incorporada de conservar $Q^{16}$ en el logaritmo hasta sumar los niveles. Se precisaron los tiempos físicos efectivos. [216](avances/216_momentos_uniformes_del_equilibrio.md) prueba colas moderadas de cualquier potencia mediante una recurrencia finita hacia bloques mayores y termina con [211]. Para desviaciones extremas de un gradiente se usa un equilibrio más cercano al eje a escala $\ell'=z\ell$. Una sola aplicación a dirección $1/2$ del cap. 63 del tomo III superior, por orden, da el lado positivo. Se obtienen momentos de la oscilación de todo orden en $n\le\ell^\nu$. En revisión.
## 14 de diciembre de 2026 · Momentos y amplitudes de equilibrio en ventanas polinómicas

Favorables [215](avances/revision_215.md) y [216](avances/revision_216.md). [217](avances/217_origen_corriente_y_varianza_en_ventanas.md) obtiene todo orden de momentos para el radio de todos los orígenes estacionarios y el tránsito característico. Para $1\le n\le\ell^\nu$, las varianzas de la suma espacial de $n$ gradientes y de la corriente en tiempo $\ell n$, divididas por $\ell n$, difieren de uno en $O(n^{-\alpha})$. No se identifica aún $\chi$ a tamaño infinito. En revisión.
## 14 de diciembre de 2026 · Transporte de Euler con las dos direcciones temporales

[218](avances/218_transporte_en_la_escala_de_euler.md) da error $O(n^{-1/6+\epsilon})$ para alturas durante tiempos físicos de orden $\ell n$ y un encierro exacto de las diferencias por posiciones de radio $n^{2/3+\epsilon}$ en el corte cero. Costos de fallo de cualquier potencia en $n$. Se evita una malla de $\ell n$ tiempos controlando el incremento sobre el reloj de Poisson. En revisión.
## 14 de diciembre de 2026 · Sitios y tiempos de discrepancia vistos desde un punto ordinario

Favorables [217](avances/revision_217.md) y [218](avances/revision_218.md). [219](avances/219_soportes_y_cuatro_esperas.md) identifica las dos medidas, sus soportes y las cuatro esperas con $N=2\ell/\delta^2\to\infty$ y $N\le\ell^\nu$. Los soportes se reflejan en el límite. Para momentos y tasa relativa $N^{-1/3+\epsilon}$ se truncan las esperas normalizadas a cualquier potencia fija de $\ell$. La extrapolación directa de la cola interior en el §84 del otro proyecto no da las colas más alejadas. En revisión.
## 14 de diciembre de 2026 · Dos leyes de Palm por masa y un mismo campo límite

[219](avances/revision_219.md) recibió dictamen favorable. [220](avances/220_dos_observaciones_por_unidad.md) acopla el campo en tiempos bilaterales alrededor de una unidad espacial o de una unidad transferida con un mismo par explícito de perfiles brownianos reflejados. La tasa es de potencia para $n^{-e}\le \delta\sqrt{n/(2\ell)}\le A$ en $n\le\ell^\nu$. La pérdida inversa en la separación reducida al igualar celdas aún impide dar uniformidad hasta separaciones arbitrarias por esta prueba. En revisión.
## 14 de diciembre de 2026 · Duración del encuentro en un empate del paisaje

[221](avances/221_contacto_breve_del_paisaje.md) reduce un contacto sin intervalo común de duración $q^3$ a (ContactoDoble) del tomo VIII cap. 175 de la carpeta superior. El costo es $C A^C q^2$ en un empate de cuatro consultas únicas y con contacto interior. Las entradas admiten datos aleatorios independientes del paisaje. Se usan sólo dos cortes a distancia $O(q^3)$, sin aproximaciones discretas en este paso. En revisión.
## 14 de diciembre de 2026 · El átomo exacto con error de potencia

Dictamen [220](avances/revision_220.md) favorable. [222](avances/222_atomo_con_tasa.md) cuantifica [215]. Una salida estacionaria a horizonte creciente realiza simultáneamente perfiles y ceros exactos en listas de tamaño potencia con fallo de potencia. [221] suministra suficiente duración de contacto en el paisaje y [213] excluye que sean dos óptimos discretos sin cobro común. Aun para posiciones o índices que se acercan el error es absoluto. En revisión.
## 14 de diciembre de 2026 · Comparación acelerada y colas para bloques sin cota superior

Reparada en [221, §5](avances/221_contacto_breve_del_paisaje.md) la remisión indirecta a (CU) del cap. 147 §3 por la ley marginal del origen del horizonte y [183]. Dictámenes favorables [221](avances/revision_221.md) y [222](avances/revision_222.md). [223](avances/223_desviaciones_en_distancias_arbitrarias.md) combina (Gauss) y (Erosion) de la línea superior con [208] y un cambio en [216]. En vez de pagar un número de pasos creciente con el tamaño del bloque, se pasa de $m$ a $\lceil m^{3/2}\rceil$ y se hacen pasos en número fijo. Se obtiene cola de cualquier potencia en $m$ para desviaciones $\ge\ell^{-A}\sqrt\ell\,m$ en espacio y tiempo cuando $m$ supera un umbral polinómico en $\ell$, sin extremo superior. Está en revisión. Próximo paso, quitar el recorte de [219].
## 14 de diciembre de 2026 · Esperas ordinarias completas y soportes de todos los cortes

[224](avances/224_transporte_soportes_y_esperas_completas.md) usa [223] fuera de un radio polinómico fijo y [219] dentro. Se obtienen sin recorte las normas de cualquier orden, el error $O(N^{-1/3+\epsilon})$ para el desfase temporal y tasas de potencia al límite en norma y en rectángulos. La banda se mantiene para todas las pendientes de una ventana, por los dos extremos. [222] y esa banda acoplan simultáneamente los soportes en todos los cortes de Euler en recuadros de tamaño potencia para el par dado. En revisión.
## 14 de diciembre de 2026 · Ley por punto y ponderación por longitud

Favorable la revisión de [223](avances/revision_223.md) sin cota superior en $m$. [225](avances/225_intensidades_y_brechas_por_punto.md) separa conteo de eventos, masa y tamaño de la brecha. La intensidad temporal verifica $p_t=H^{-1/2+o(1)}$. La cola por punto multiplicada por $pR$ en las dos observaciones tiene una aproximación explícita con error $O(N^{-\alpha}/x)$ en el nivel $Rx$. Para momentos $a<1$ queda controlar los intervalos cortos, donde la cota $C\sqrt H x$ puede ser inútil. En revisión.
## 14 de diciembre de 2026 · Control de las pruebas de los relojes en presencia de masa

Dictámenes favorables [224](avances/revision_224.md) y [225](avances/revision_225.md), con aclaración introductoria de las tres leyes en [225]. [226](avances/226_puentes_y_localizacion_condicionada.md) controla simultáneamente todos los puentes entre dos ventanas por dos perfiles auxiliares de direcciones inclinadas. Para dos destinos de tiempos posiblemente distintos se conserva en los fallos de localización el factor de probabilidad de masa en una ventana anterior, con un supremo $A_0$ a cerrar. Se retrocede sólo hasta una potencia fija para mantener las hipótesis de [217]. En revisión.
## 14 de diciembre de 2026 · Absorción del supremo de bloques cortos

[227](avances/227_bloque_corto_en_el_eje.md) da $p_m\le C_\nu\sqrt{m/N}$ a partir de [226], la absoluta continuidad local de la primera línea de Airy y el promedio de las distancias entre elegidos en una lista de cortes. Esta última cuenta evita estimar el número completo de ramas a densidad variable. Se baja a tamaños acotados por monotonía, pues la integralidad sola pierde $\sqrt\ell$. En tiempo se obtiene $C_\nu\sqrt{(1+u/\ell)/N}$, todavía sin la escala correcta para $u<\ell$. En revisión.
## 14 de diciembre de 2026 · Tamaños de las masas en intervalos cortos

Dictamen [226](avances/revision_226.md) favorable. [228](avances/228_momentos_relativos.md) conserva la probabilidad de presencia en los momentos de las oscilaciones para un punto determinista en la misma ventana. Se acotan incrementos en espacio y tiempo con dos semillas del corte anterior, con orientaciones opuestas de Monge. En bloques de $1\le m\le N$ sitios o de duración $\ell m$, la presencia tiene probabilidad comparable a $\sqrt{m/N}$ y la masa en presencia tiene escala $\sqrt{\ell m}$ en cada momento positivo. En revisión.
## 14 de diciembre de 2026 · Una unidad de tiempo físico y el costo de ver una transferencia

Dictámenes [227](avances/revision_227.md) y [228](avances/revision_228.md) favorables. Se precisó el reanclaje en [227]. [229](avances/229_intervalos_temporales_cortos.md) usa el reinicio de un gradiente, el exceso de corriente en presencia de masa y una inclinación del reloj de una columna. Da $p_t\asymp H^{-1/2}$ y probabilidad de observar una transferencia comparable a $\sqrt{u/H}$ en $1\le u\le H$, a $u/\sqrt H$ por debajo. El paso por el cono de Poisson del tomo VIII cap. 187 pierde $\sqrt\ell$ en ese rango. En revisión.
## 14 de diciembre de 2026 · Retornos de Palm en los dos cortes

[230](avances/230_retornos_y_momentos_de_palm.md) obtiene $P^\circ(G>u)\asymp u^{-1/2}$ hasta una fracción de la escala $R=N$ o $H$ y el orden de todos los momentos. Para $a>1/2$ la normalización $p R^{1-a}\mathbb E^\circ G^a$ converge con tasa de potencia a $\mathbb E|V|^{2a-2}$. Para $a=1/2$ el orden es logarítmico y todavía se necesita determinar el coeficiente en todas las escalas. En revisión.
## 14 de diciembre de 2026 · Dos pagos en columnas vecinas en una ventana pequeña

Dictámenes [229](avances/revision_229.md) y [230](avances/revision_230.md) favorables. [231](avances/231_dos_contactos_vecinos.md) compara tres alturas de la pendiente mayor con un sistema libre de huecos geométricos. Sobre una discrepancia en cero y un pago adicional en su vecina anterior en duración $1\le u\le\ell$, la probabilidad y todos los momentos del exceso en unidades $\sqrt u$ cuestan $O_\epsilon(N^{-1/2}(u/\ell)^{1-\epsilon})$. Se exige sólo coincidencia en el intervalo, sin fijar el orden. En revisión.
## 14 de diciembre de 2026 · Ley microscópica del próximo evento e intensidad temporal

En [231] se explicitó la independencia de los auxiliares respecto de la ley estacionaria completa. [232](avances/232_retorno_temporal_microscopico.md) compara bajo Palm por evento el próximo retorno y pago con el primer paso al nivel dos de una caminata de Poisson seguido de la próxima marca negativa. Se obtiene pago asintótico geométrico de media dos, $p_t\sim1/\sqrt{2H}$ y aporte $(\log\ell)/\sqrt\pi+O(1)$ a la media de la raíz por las brechas de duración a lo sumo $\ell$. La comparación de cola es relativa en toda escala $1\le u\ll\ell$. En revisión.
## 14 de diciembre de 2026 · Tres caminos arbitrarios a razón fija

[233](avances/233_tres_caminos_en_una_franja.md) compara la existencia de tres óptimos de semilla disjuntos entre ventanas de radios $\lambda^{-\zeta}$ y $\lambda^{2-\zeta}$ en los relojes con la cota asimétrica de [204]. Se acorta primero el tramo en el paisaje para reducir el radio grande. En los relojes se reemplazan los dos exteriores por óptimos en puntas deterministas, así [213, §5] cubre cada pareja sin pedir que la intermedia sea elegida de antemano. La probabilidad es $\le\lambda^{3-\epsilon}$ para $\lambda$ suficientemente pequeña y luego tamaño suficiente. En revisión.
## 14 de diciembre de 2026 · Revisiones de los pagos y las tres ramas

Dictámenes independientes favorables [231](avances/revision_231.md), [232](avances/revision_232.md), [233](avances/revision_233.md). La primera incluye la precisión de independencia. La segunda verifica el aporte hasta $\ell$ y deja pendiente la suma de escalas superiores. La tercera permite extremos seleccionados en las ventanas, con umbral de tamaño dependiente de la razón prefijada.
## 14 de diciembre de 2026 · Protocolo permanente de reanudación y corte operativo

Se actualizó [AGENTS.md](AGENTS.md) y se creó [ESTADO_ACTUAL.md](ESTADO_ACTUAL.md) con objetivos, alcance y próximos pasos. Al reconciliar fechas y contenidos no había notas posteriores a los tres últimos dictámenes, incorporados al historial. El trabajo sigue en la extensión multiescala de [233]. El [estado de densidad fija](../ESTADO_ACTUAL.md), versión d62083423734e403, informa límites locales, pendientes de evaluar aquí. Consulta sólo de lectura, sin importar un resultado matemático.
## 14 de diciembre de 2026 · De la franja fija a la escala variable

[234](avances/234_tres_ramas_hasta_una_escala_variable.md) itera [233] para $r^{-10}\le K\le\ell^\nu$. Entre radios $r^{-a}W$ y $r^{2-a}W$, la disjunción de tres óptimos hasta $T(1-r^3)$ cuesta $O(r^{3-\epsilon})$. La contracción hacia los dos vecinos usa sólo [226], con controles simultáneos sobre ventanas enteras e independencia por paridad. La selección de franjas se paga por unión. En revisión.
## 14 de diciembre de 2026 · Cuenta simultánea de posiciones y cambios

[235](avances/235_cambios_del_antepasado_de_una_lista.md) acota por $C q^{-2-\epsilon}$ el número de antepasados en $T(1-q^3)$ hacia una ventana de tamaño $W$ para cualquier entrada de radio $q^{-a}W$ si $q^{-A}\le K\le q^{-B}$ con $A$ suficientemente grande y $B$ fijo. [213] separa cada pareja en algún corte. El confinamiento en todos los tiempos se prueba al subdividir con radios iguales en [226]. Sin el límite superior de $K$ se conserva un factor logarítmico explícito. En revisión.
## 14 de diciembre de 2026 · Centrado por la masa y traslado del átomo

[236](avances/236_centrado_en_intervalos_elegidos.md) estima la integral de $f\,1_{\{Z>0\}}-c_l(f)Z$ en uniones de $k$ intervalos de $[0,m]$ elegidas con la muestra. Costo $C\log(2m)\sqrt{k l m}+C n^{-\eta}$ para la pareja auxiliar, $m\le n^\eta$. Se traslada el cálculo del cap. 191 del tomo IX con [222] y sin cota relativa previa de la masa discreta pequeña. Se usa el error marginal del átomo para completar en el acoplamiento el desacuerdo entre indicadores. En revisión.
## 14 de diciembre de 2026 · Dictamen de la iteración multiescala

Favorable [234](avances/revision_234.md). La consecuencia de tres antepasados distintos requiere las selecciones inferiores hacia una misma punta en la ventana. La estimación de disjunción admite puntas arbitrarias allí.
## 14 de diciembre de 2026 · Revisión del conteo por entrada

Favorable [235](avances/revision_235.md). El evento es simultáneo, la cuenta de posiciones es por entrada y por regla extrema. Para una lista de cuatro entradas se suman cuatro cotas.
## 14 de diciembre de 2026 · Ley de un bloque ocupado con separación arbitrariamente pequeña

Dictamen [236](avances/revision_236.md) favorable. Se explicitó que $n$ es entero. [237](avances/237_ley_relativa_de_un_bloque_ocupado.md) propone error $O_\nu(n^{-e})$ para la medida de la pareja centrada en el punto medio, restringida a bloque ocupado y dividida por $2z$, $z=\sqrt{n/N}\le1$. El límite de comparación es $c_z$. En particular $p_n=1-S_*(n/N)+O_\nu(z n^{-e})$, que conserva el factor de rareza. En revisión independiente.
## 14 de diciembre de 2026 · Transporte y momentos relativos en tiempo bilateral

[238](avances/238_transporte_relativo_desde_un_corte_comun.md) propone acotar por $C_p z n^{-p}$ la intersección de presencia ordinaria en dos puntos con el fallo del transporte de [218], $z=\sqrt{n/N}$. Se comparan todos los destinos con semillas del mismo corte anterior y se acota el exceso entre lecturas a distancia $\ell$ para pasar al continuo. No se usa aún [237]. En revisión.
## 14 de diciembre de 2026 · Presencias anidadas y derivada por punto

[239](avances/239_presencia_y_colas_relativas_en_los_dos_cortes.md) propone probabilidad de desacuerdo $\le C_\epsilon\sqrt{n/N}\,n^{-1/3+\epsilon}$ entre un bloque espacial y el pago temporal correspondiente. Las dos colas de Palm por punto se aproximan por $\Pi(m/N)/(pR)$ con error relativo $O_A(m^{-e})$ para $1\le m\le AN$ en unidades de avance. Se usa concavidad y derivada derecha, incluidas masas en enteros. En revisión.
## 14 de diciembre de 2026 · Equivalente relativo auditado hasta separaciones arbitrariamente pequeñas

Favorable [237](avances/revision_237.md), incluida la tasa $e=\kappa/50$ de (1) para los dos perfiles centrados por la pendiente media. Se mantienen $N,\ell\to\infty$ con $N\le\ell^\nu$ y $1\le n\le N$, sin cota inferior adicional en $\sqrt{n/N}$.
## 14 de diciembre de 2026 · Transporte raro auditado

[Dictamen de [238]](avances/revision_238.md) favorable en (1)–(5). Los dos puntos que definen $V$ son deterministas y la comparación dentro de la caja es simultánea. Incluye tiempos negativos y ambas lecturas.
## 14 de diciembre de 2026 · Transición de los momentos por punto y corrección de intensidad

Dictamen favorable [239](avances/revision_239.md). [240](avances/240_raiz_critica_de_la_brecha_y_transicion_de_momentos.md) propone $p_s\sqrt N\,E_s^\circ\sqrt G=(\log N)/\sqrt{2\pi}+O(1)$ y $E_t^\circ\sqrt G=(\log H)/\sqrt\pi+O(1)$. El segundo, multiplicado por $p_t\sqrt H$, da $(\log N+(1-\sqrt{2/N})^{-1}\log\ell)/\sqrt{2\pi}+O(1)$. Se integra la dirección óptima en [208] directamente y se controla la transición $b=1/2+\theta/\log R$. En revisión.
## 14 de diciembre de 2026 · Revisión del coeficiente crítico y nueva etapa

Favorable [240](avances/revision_240.md) en los dos cortes, corrección temporal y transición de exponentes. Con $N=\log\ell$ descartar la corrección costaría el equivalente $\sqrt{\log\ell/\pi}$. Preparación de dos tomos consolidados desde [183] y [208]. El problema siguiente es obtener los perfiles por unidad de [220] sin restricción inferior sobre la separación reducida y estudiar el régimen microscópico espacial.
## 14 de diciembre de 2026 · Integración del tomo IV de curvas

[Tomo IV](avances/manuscrito_curvas.pdf) con [183]–[207], 25 capítulos, 81 páginas, 270 fórmulas separadas y 449 referencias numéricas en prosa. Preparado con [tomos_eje.py](avances/tomos_eje.py) y [portada_curvas.md](avances/portada_curvas.md). Se separaron las dos etiquetas de [189] y se protegió el corchete de [200] ante la lectura como espaciado de TeX. Cotejo automático de fórmulas, referencias e índice superado e inspección visual de portada, tabla, índice, [200] y cierre. En revisión independiente de integración.
## 14 de diciembre de 2026 · Integración del tomo V de equilibrio y discrepancias

[Tomo V](avances/manuscrito_equilibrio.pdf), [208]–[240], 33 capítulos y 122 páginas. Se cotejaron 424 fórmulas separadas, 4182 en línea, 174 etiquetas y 706 referencias numéricas en prosa con [tomos_eje.py](avances/tomos_eje.py). Inspección visual de portada, resultados de brechas, índice, [238] y [240]. Revisión independiente de integración en curso. Vuelvo a la extensión de [220] usando las medidas restringidas de [237].
## 14 de diciembre de 2026 · Control integrado del tomo IV y precisiones en V

Dictamen favorable [del tomo IV](avances/revision_tomo_curvas.md). Se explicitó $a\ge0$ y los tiempos deterministas del teorema C, el apoyo y el centrado al variar $\tau$, el régimen de la identidad RSK y el enlace del título de [200, §2]. En el tomo V se precisa que coinciden los gradientes, la interpolación en la inversión por punto y el enlace al modelo. Ambos tomos recompilados y verificados de nuevo, 81 y 122 páginas.
## 14 de diciembre de 2026 · Campos y soportes bajo presencia en una caja creciente

[241](avances/241_acoplamiento_relativo_de_campos_y_soportes.md) propone un acoplamiento de la ley ordinaria con la pareja del horizonte en tamaño $b=\lceil n^\theta\rceil$ con fallo $\le C z b^{-80}$. Se coteja el átomo en cada celda, todos los soportes en los cortes espacio-temporales y los perfiles en presencia en la ventana grande. La separación $0<z\le A$ no tiene umbral inferior. Se usa [237] por debajo y [222] por encima del tamaño $N$ de la ventana grande y se verifica el transporte necesario a ambos lados. En revisión independiente.
## 14 de diciembre de 2026 · Dos leyes por unidad para todo el rango polinómico

[242](avances/242_palm_por_masa_sin_umbral_de_separacion.md) elimina en la prueba el umbral inferior $n^{-e}$ de [220]. Se normalizan por separado las dos medidas de muestreo y se igualan celdas antes de reanclar. Se obtiene un mismo perfil de referencia en los dos muestreos con control de potencia también para los soportes en todos los cortes. En revisión independiente.
## 14 de diciembre de 2026 · Cierre de la auditoría del tomo V y foco microscópico

Dictamen [del tomo V](avances/revision_tomo_equilibrio.md) favorable. Se agregó la ficha [M] de [231] y control automático de claves bibliográficas en el generador. El PDF de 122 páginas conserva todas las etiquetas y el aviso de espaciado de p. 73 no afecta el contenido. El [estado de densidad fija](../ESTADO_ACTUAL.md), d129afefe16a824c, registra un avance sobre perturbaciones locales en secciones de semilla. No se usa para equilibrio microscópico. Para $p_s$ se estudia una pareja del libre con dos fuentes para identificar la distribución de las masas en un solo sitio.
## 14 de diciembre de 2026 · Pareja ordinaria y dos leyes por masa revisadas

[Dictamen de 241](avances/revision_241.md) y [de 242](avances/revision_242.md) favorables. Se precisó $0<d<1$ en el argumento de entornos de [241, §2]. El fallo en [242, (1)] es $O(b^{-40})$ sin umbral inferior de $z$, y la pareja continua puede ser común a los dos muestreos. A escala de un sitio, una aproximación uniforme de las alturas podría ocultar masas positivas muy chicas. Se busca un criterio exacto de encuentro de caminos en el comparador libre.
## 14 de diciembre de 2026 · Pareja geométrica en la evolución libre

[243](avances/243_dos_perfiles_geometricos_en_el_libre.md) propone una representación exacta por intercambio de filas y aproximación en rectángulos. En el libre de medias $a<b$, la masa positiva es geométrica desplazada de media $1+b$ en sitios de una renovación de intensidad $(b-a)/(1+b)$. Se revisa por separado. El intento de comparar sólo alturas en un sitio no detecta masas pequeñas. Para obtener el indicador se busca conservar encuentros en una malla intermedia y excluir dos avances de un óptimo libre dentro del mismo intervalo de malla.
## 14 de diciembre de 2026 · Encuentros en la malla del libre

[244](avances/244_igualdades_del_libre_en_las_ventanas_auxiliares.md) propone copiar las igualdades y aproximar las masas entre el libre y dos entradas restringidas de OSBD en una ventana $m$ con $K=(m/2)^{3/2}\le M^{1/1000}$. Los dos huecos pequeños de un avance doble no alcanzan por sí solos para sumar en tiempo. Un avance posterior rápido exige un tercer hueco pequeño. Una permanencia obliga a un máximo bajo de dos Poisson futuros por comparación de caminos. Esto permite intercambiar los sufijos en un corte de la malla que persiste en OSBD. Dictamen pendiente.
## 14 de diciembre de 2026 · Renovación del libre verificada

[Dictamen favorable a 243](avances/revision_243.md), incluyendo las versiones por sitio ocupado y ordinaria. Se explicitó la independencia de la nueva fila respecto del par y la ley producto de las masas dado el soporte. La afirmación a tiempo fijo no atribuye independencia entre dos tiempos.
## 14 de diciembre de 2026 · Tramo final de cualquier grado positivo

[245](avances/245_cortes_en_toda_franja_final_de_tamano_polinomico.md) propone [234]–[235] para $q^{-(3+\sigma)}\le K\le\min(q^{-B},\ell^\nu)$, $B>3+\sigma$, $\sigma>0$. El dominio anterior no alcanzaba $K=(m/2)^{3/2}$ con $q=m^{-1/5}$. Los momentos de [217] dan el piso y el tope simultáneos, y [209] se necesita en [213] para la media recortada por lista determinista. El último tamaño de [234] sólo requiere crecer con un margen frente a $q^{-a}$. En auditoría.
## 14 de diciembre de 2026 · Igualdades y accesos simultáneos verificados

La [revisión de 244](avances/revision_244.md) confirma (1)–(2) incluida la recuperación de ceros por el nodo de intercambio. El evento sólo involucra los relojes nuevos y la entrada geométrica independiente. Se va a aplicar la copia de [237] con pruebas de una ventana de radio $m^{1/50}$ alrededor del sitio ocupado. La renovación de [243] permite centrar la prueba usando los ciclos a ambos lados.
## 14 de diciembre de 2026 · Ventanas alrededor de un sitio ocupado en el libre

[246](avances/246_pruebas_alrededor_de_un_sitio_del_libre.md) escribe las dos ramas de la ley condicional, con el estado inicial de la izquierda de razón $z_a$ por inclinación. Los ciclos completos dan un promedio de pruebas centradas en hasta $k$ intervalos seleccionados de costo $C\log(2m)\sqrt{k p_*(1+w)m}$. Se obtiene una referencia exponencial $\mathcal R$ con el soporte preservado en un radio creciente. En revisión.
## 14 de diciembre de 2026 · Nueva prioridad permanente de forma y uniformidad

Por indicación del usuario, [GOAL_EJE_FORMA_Y_UNIFORMIDAD.md](GOAL_EJE_FORMA_Y_UNIFORMIDAD.md) pasa a regir ambos objetivos. Copia exacta de ../KPZ_3_Misiones/ de SHA-256 da64671dfec14a654b2081284beb707b67c77bc2d8b5013177493c0cf1565300. Actualizados [AGENTS.md](AGENTS.md) y [el estado](ESTADO_ACTUAL.md). Se autoriza además sólo lectura de BD bilateral (ubicada en ../KPZ_3_Misiones/bd/). [Retorno del equilibrio](avances/retorno_equilibrio_246.md) conserva la idea pendiente. [Dictamen de 245](avances/revision_245.md) favorable hasta tamaños finales de grado positivo. Pausada la extensión de Palm y de discrepancias salvo dependencia concreta de A o B.
## 14 de diciembre de 2026 · Corte de retorno con los seis dictámenes

[Revisión favorable de 246](avances/revision_246.md). Se indicó en el texto que $I$ y la prueba se fijan sin ver los datos y se aclaró el factor dos en (3). [Actualización en el retorno](avances/retorno_equilibrio_246.md). Los desarrollos de equilibrio quedan en pausa. La ubicación de BD bilateral se verificó en ../KPZ_3_Misiones/bd/, en estado inicial sin resultados nuevos al corte.
## 14 de diciembre de 2026 · Mapas de las dos restricciones y unidades del equilibrio

[Mapa A](avances/mapa_errores_forma.md). El origen de $21/10=11/6+4/15$ es doble, en $x=-3\Gamma/2$ por el residuo individual de [155] y en $x=3\Gamma$ por el tope completo de [125]. [Mapa B](avances/mapa_uniformidad.md). En las dos familias $t/\log t,t/\log\log t$ ya falla el cierre de [44] y [54] con sus parámetros. La escala tentativa $1/(2c)$ es incompatible con $\chi$ de los tomos interiores, que satisface $c\chi\ge v\to1$ bajo III.101. Las escalas $\sigma,\tau$ piden $c\chi\to1$. Los mapas registran las fuentes y supuestos. Se pidieron dos dictámenes.
## 14 de diciembre de 2026 · Comparación sin grado entre visitas y perfiles

[Dictamen favorable del mapa de forma](avances/revision_mapa_errores_forma.md), incorporada la precisión de frontera. [247](avances/247_sufijos_y_perfiles_sin_restriccion_polinomica.md) compara todos los sufijos por una misma cadena óptima de equilibrio invertido a pendiente negativa fija. Insumo de III.88 identificado en §2. Con costo simultáneo $O_A(\log T)$ se pasa entre visitas, semilla y todos los perfiles sin grado fijo. Las tres cartas quedan vinculadas por continuidad del eventual límite y reflexión. Pendiente de dictamen.
## 14 de diciembre de 2026 · Recorte en la entrada de la banda libre

[248](avances/248_centrar_antes_de_la_ultima_banda_libre.md) prueba en borrador que para $H>\ell$ basta $2b\le d\ell^{-\eta}$ y $B=o(s_M)$, sin $B\ll d$. Por [124, §5] se conserva en fibra el pago centrado de la entrada y por el cruce con déficit $\le21B$ se recupera el valor relevante. La condición de la otra punta del árbol sigue activa. En revisión.
## 14 de diciembre de 2026 · Revisión del traslado de perfiles y test exterior raro

[Revisión del mapa de B](avances/revision_mapa_uniformidad.md) favorable con precisiones incorporadas sobre tasas y errores geométricos. También prueba el fallo de ambas cotas locales de [44] en las dos familias. [247 revisada](avances/revision_247.md), con III.88 al interior según el dictamen de la edición, abierta la posterior auditoría integral. [249](avances/249_test_exterior_de_soporte_pequeno.md) mejora el término individual $H^{-2/3}$ por $H^{-2/3}\sqrt{\Pr(Y\ne0)}+H^{-1}$ para $H\le\ell$ por Mecke y comparación de masas. En revisión.
## 14 de diciembre de 2026 · Una banda privada adaptada a cada fila

[248 revisada](avances/revision_248.md). [250](avances/250_probabilidad_de_activar_los_nodos_seleccionados.md) prueba en borrador $\Pr(\exists\widetilde S_a(I)\ne0)\le C_{\epsilon,n}\ell^\epsilon H/\ell$ para $\ell^{1/2}\le m$, $H\le\ell$. El remuestreo a déficit $K s_H$ cuesta $(H/r)^{5/6}$ por encima del factor individual. Tomar $r_i$ proporcional a $\min(f-i,H)$ permite sumarlo sin pérdida. Con [249] mejora [156] en la punta de alturas pequeñas. Dictámenes pendientes.
## 14 de diciembre de 2026 · Balance candidato con dos cambios de los topes

[249 revisada](avances/revision_249.md). [251](avances/251_forma_con_resto_de_orden_47_sobre_22.md) calcula $Q=47/22$ en ambas geometrías con $a<87/109$, en revisión con [250]. Se actualizó [el mapa](avances/mapa_errores_forma.md). Restricción restante $\Gamma<10/33$ por $T_H$ en los padres más grandes.
## 14 de diciembre de 2026 · Primer aumento firme del orden a 47/22

[Dictamen favorable de 250](avances/revision_250.md) y [de 251](avances/revision_251.md). Con $g_3$ se obtiene resto $O_\epsilon(\ell^{-47/22+\epsilon})$ y convergencia en $a<87/109$ en altura y campo con $\beta$ y con el signo de [161]. [Mapa A actualizado](avances/mapa_errores_forma.md). En B estoy revisando la masa de contactos de I.1, I.3 e I.14 para obtener una cota uniforme cuando la pendiente va a menos infinito.
## 14 de diciembre de 2026 · Conservar el precio del casi empate con visitas

[252](avances/252_amplificar_con_las_visitas_exteriores_fijas.md) cambia la amplificación de [127, §3]. En el conteo de preimágenes se usan los óptimos con exigencias previas deterministas, entre $L_S-K$ y $L_S$. En la imagen se usan los testigos reoptimizados con déficit libre $\le 2\sqrt\lambda$. Esto retira $B_H$ de la cota para la esquina, en revisión. En B las identidades I.1,3,14 sugieren aislar el exceso de contacto que no registra la bifurcación ordinaria.
## 14 de diciembre de 2026 · Balance hasta la altura casi cuadrática

[253](avances/253_forma_con_resto_de_orden_13_sobre_6.md) usa $y=\min(3(x-\Gamma)/5,3\Gamma/5)$ y [252, (2)] para llegar a $\Gamma<1/3$. Obtiene en borrador $Q=13/6$ y $a<4/5$ con $g_3$ y $\beta$. Ya concurren las restricciones de [138], de las hojas y de la duración en [156]. En revisión.
## 14 de diciembre de 2026 · Dictamen de la amplificación y nueva vía para el contacto de B

[Revisión favorable de 252](avances/revision_252.md). El factor $B_H$ desaparece para exigencias exteriores deterministas. En B, por I.3, I.14, I.21 de la línea interior, $\int B\,d\lambda=v$ y la masa de separación ordinaria es uno. Voy a transformar los contactos con exceso entero mediante una palabra en las filas $i,i+1$ que fuerza $B\ge1$ sin separación, pagando así con $v-1$. El obstáculo se reduce inicialmente a la cola de dos variables locales bajo el muestreo de contacto.
## 14 de diciembre de 2026 · Orden 13/6 y rango hasta cuatro quintos

[253 con dictamen favorable](avances/revision_253.md). Incorporada la precisión sobre la raíz $N_\ell$ del término calibrado de pareja. [Mapa actualizado](avances/mapa_errores_forma.md) con las restricciones que quedan. Para $g_3,\beta$ se alcanza el grado $\nu<4$ y $a<4/5$ fijo con los perfiles y campos de [251].
## 14 de diciembre de 2026 · Transferir el contacto truncado al exceso de masa ordinaria

[254](avances/254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) prueba en borrador que $\int D {\bf1}_{f_i,k_i\le L}\,d\lambda\le(CL)^{CL}(v-1)$ simultáneamente en toda distancia $n$. Se eleva la fila $j$ a $H-1$ en la primera mitad de una caja que se vació y se cobran $j,i,\ldots,i$ después del nuevo ensayo. Esto fuerza $B=1,E=0$. Dependencia de identidades puntuales I.3, I.14, I.19, I.21 y de la idea de contracción del §79.3 superior. La prueba de la estimación sin truncamiento queda abierta.
## 14 de diciembre de 2026 · Dictamen de la transferencia de contacto e inicio de la estimación relativa

[254, revisión favorable](avances/revision_254.md). Se puede relajar $f_i\le L$ a $H-J<L$. En B voy a controlar la medida de aristas estrictas con un déficit dado, amplificando a lo largo de un óptimo entrante para forzar un crecimiento. Agregar una marca en una fila cualquiera de ese óptimo no cuesta necesariamente una unidad. Hay que restringir los tiempos de adición y verificar la multiplicidad de la operación inversa.
## 14 de diciembre de 2026 · Rareza relativa con peso subexponencial

[255](avances/255_rareza_relativa_uniforme_para_gradientes_positivos.md) obtiene en borrador una cota uniforme en la pendiente negativa y en los horizontes para ensayos en el pasado reciente y para la parte positiva de un gradiente, relativa a $A$ de (3). Se domina esa parte a una única pendiente fija y se amplía sólo el umbral del candidato al retroceder la entrada. Pendiente controlar $A$ mediante amplificación sobre una trayectoria.
## 14 de diciembre de 2026 · Amplificación de un óptimo entrante

[256](avances/256_amplificar_un_optimo_entrante_en_la_arista.md). En un óptimo hacia $i$ se eligen $4(z+1)$ tiempos con predecesor inferior o igual. El conteo inverso usa el óptimo de menor longitud tras retirar la última marca, en $j$. Cada ganador de cada lado del nuevo corte ha cobrado más de la mitad de esas marcas. Si ambos máximos de nivel fueran constantes habría dos caminos disjuntos con una marca común. Se obtiene (1) en borrador sin localizar todos los ganadores.
## 14 de diciembre de 2026 · Dictamen de las colas relativas

[Revisión favorable de 255](avances/revision_255.md). Además de la prueba con (CU) a pendiente fija, su revisión deduce los testigos de III.63, (LocalExp), con $0<\beta<1/9$ y sin curvatura. El selector de fila se mide con el futuro del corte. Continúa la comparación con semillas a longitudes crecientes.
## 14 de diciembre de 2026 · Auditoría de la amplificación y aproximación por semillas a edades grandes

[Revisión favorable de 256](avances/revision_256.md). [257](avances/257_losas_aptas_para_amplificar_y_comparadores_lejanos.md) prueba en borrador que, para $S=r^{200}$ y $r\le M^{1/10}$, el error al exigir la longitud y el tiempo admisible cuesta a lo sumo $C_{q,H}r^{-q} w(z) A+C(1+N)^2e^{-M^H}$ para cada $q,H$ fijos. La estimación de volumen grande de [223] se reforzó tomando $O_H(\log M)$ pasos y un orden polinómico fijo del umbral en todo el argumento.
## 14 de diciembre de 2026 · Primer cierre a edades exponenciales y siguiente paso para la forma

[258](avances/258_exceso_uniforme_hasta_edades_exponenciales.md) combina los cuatro lemas anteriores, toma $w(z)=(1+z)^{210}\exp(z^\beta)$ y absorbe el error relativo. Se obtiene en borrador un momento exponencial en $f_i+k_i$ en el contacto y exceso $\le C\exp(-b\log M/\log\log M)$ para toda distancia $n$ y edad hasta $\exp(M^\kappa)$. La cola de edades (4) sigue abierta. En A paso a diferencias conjuntas en volumen finito y aproximación certificada de todos los órdenes.
## 14 de diciembre de 2026 · Cierre de los testigos y pruebas finitas en A

[257, revisión favorable](avances/revision_257.md). Se confirma el uso de exponentes fijos para $O_H(\log M)$ comparaciones y que se controla todo óptimo de la losa. Para A, la hipótesis de signo fijo a distancia al exigir todas las visitas intermedias resulta falsa en palabras finitas. Se preparan dos familias a distancia arbitraria y un reagrupamiento por envolvente en la raíz completa.
## 14 de diciembre de 2026 · Alcance de la cota de contacto

[Revisión favorable de 258](avances/revision_258.md). Incorporada en §4 la corrección de alcance sobre $H<\beta/10$ y el hecho de que $n\to\infty$ con $N(c)$ finito deja todo el límite en la cola. [Mapa de B actualizado](avances/mapa_uniformidad.md).
## 14 de diciembre de 2026 · Diferencias de grupos sin signo fijo ni corte por distancia

[259](avances/259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md) prepara el desarrollo en raíces crecientes. La inversión de subconjuntos se agrupa por envolventes con pérdida $-\delta(i,j\mid(i,j))$ y se conservan las fronteras. Una búsqueda en palabras refutó el signo fijo para separaciones con visitas intermedias requeridas. El §3 da dos familias de cualquier separación y un ejemplo con $2^{m-1}-1$ diferencias individuales no nulas de igual magnitud. Las sumas absolutas previas no justifican un límite sin agrupar.
## 14 de diciembre de 2026 · Desarrollo de volumen a dos duraciones

[260](avances/260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) usa $m=2^{\lceil(3q/2)\log_2\ell\rceil}$ y la suma de las envolventes de [259]. Por [67] con [72] obtiene en borrador resto de valor $O_\epsilon(\ell^{-q+\epsilon})$ y de pendiente $O_\epsilon(\ell^{-1-q/2+\epsilon})$. La serie converge absolutamente por escalas agrupadas, controlando la cola tras el último grado fijo por concatenación y falta de viabilidad. Para $q=5/2$ la versión algorítmica alcanza $a<9/11$ en ambas cartas. Esta representación ya usa la cancelación del sesgo común de [67], sin identificar el coeficiente constante siguiente.
## 14 de diciembre de 2026 · Auditoría de las diferencias agrupadas

[Revisión favorable de 259](avances/revision_259.md). Incorporada la distinción entre la anulación conjunta en inviabilidad de [142] y el piso en cada máximo por separado. Completados los dos signos también para vecinas con las palabras de la revisión.
## 14 de diciembre de 2026 · Certificados a entrada fija sin constantes ocultas

[261](avances/261_certificados_bilaterales_para_la_forma_y_sus_apoyos.md) propone cotas computables por ambos lados. La superior es la función generadora de la semilla cruda en una sola losa, sumada sobre el número exacto de avances. La inferior se obtiene de [56] corrigiendo la falta de acceso de las visitas completas. Controles explícitos del truncamiento de la suma y los conteos. La concentración [223, (2)] sólo se usa para demostrar cierre y tamaño de las cajas. Pendiente revisión y ejecución de una versión finita.
## 14 de diciembre de 2026 · Vía de la duración óptima para el término de orden cinco medios

Al exigir visitas en una fracción $\alpha$ de las filas de una raíz grande se puede obtener una tangente común de $g$ y del libre $a$. El cambio de duración por fila exigida se predice $2\kappa(1-\alpha)\ell^{-1/2}$. Esto sugiere en la pérdida por fila de la raíz el término $-\kappa^2\alpha(1-\alpha)\ell^{-5/2}$. Probarlo con [74] daría una masa negativa de las interacciones de puntas lejanas en rectángulos disjuntos. Para aislar distancias crecientes, promediar dos particiones trasladadas y combinar sus pesos triangulares.
## 14 de diciembre de 2026 · Orden arbitrario por grupos auditado y ganancia por redistribuir duraciones

[Revisión favorable de 260](avances/revision_260.md) con las precisiones de alcance y derivas ya incorporadas. [Mapa de A actualizado](avances/mapa_errores_forma.md). [262](avances/262_redistribucion_de_duraciones_y_termino_de_orden_cinco_medios.md) obtiene en borrador la pérdida por fila $\alpha v(\ell)-\kappa^2\alpha(1-\alpha)\ell^{-5/2}$ a error $O_\epsilon(\ell^\epsilon(\alpha(1-\alpha)\ell^{-3}+\sqrt\ell(J/m)^{2/3}))$, simultánea en las exigencias que se agrupan en $J$ tramos puros.
## 14 de diciembre de 2026 · Dictamen de la redistribución y contribución muy lejana

[Revisión favorable de 262](avances/revision_262.md). La precisión es absoluta incluso en fracciones pequeñas. [263](avances/263_interacciones_macroscopicas_y_cola_de_envolventes_lejanas.md) separa en borrador el aporte de las envolventes a distancias mayores que $R=\lceil\ell^p\rceil$, $p\ge6$ fijo, con transición lineal hasta $2R$ y raíz de $\lceil\ell^{p+1/2}\rceil$ filas. Resulta $-\kappa^2\ell^{-5/2}$ en la forma con resto $O_\epsilon(\ell^{-3+\epsilon})$. La contribución total a orden cinco medios puede incluir otros términos.
## 14 de diciembre de 2026 · Posible logaritmo no nulo en la contribución individual

En la serie $G_\mu$ de [03] y [143] paso a $\xi=1-\mu^{-1}$, $z=(1-\xi)/(3-\xi)$. A $m$ fijo el factorial se expresa con la cola binomial $F_m(z)$. Derivarla da series con parámetro $t=27(1-\xi)/(3-\xi)^3$ y masas centrales $C_m=(3m)!/(27^m m!^3)$. Como $1-t\sim\xi^2/3$, el primer cálculo da $-2c\xi^3\log\xi/9$ en $G_\mu$, $c=\sqrt3/(2\pi)$. Debe verificarse por desarrollo con resto y auditoría. Si se confirma, el término individual de [143] contiene un logaritmo de orden cinco medios. No sabemos qué cancelación tendrá en el total.
## 14 de diciembre de 2026 · Certificados numéricos de la forma y los apoyos

[Revisión favorable de 261](avances/revision_261.md) con el error cruzado de intervalos y la variante de elección diádica ya precisados. La revisión propone otra malla con ancho $O_\nu(\sqrt{\lambda/m}\log(2+T))$ por una martingala de la prueba [B] interior. Conservo en el enunciado el argumento original revisado de [261], previo a la verificación independiente de la variante.
## 14 de diciembre de 2026 · Interacciones lejanas con coeficiente identificado

[Revisión favorable de 263](avances/revision_263.md). Precisada la condición de tamaño para el paso al área y el uso de la esperanza de $ab$ para posiciones elegidas. El cálculo de los bordes de la revisión confirma la cota al promediar particiones. Se obtiene una contribución $-\kappa^2\ell^{-5/2}$ en la forma con el peso de distancias explícito, sin concluir el valor total del orden.
## 14 de diciembre de 2026 · Cálculo del primer logaritmo para el costo de una visita

[264](avances/264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md) transforma exactamente $G_\mu$ mediante la distribución binomial negativa y sus derivadas, y extrae polilogaritmos con resto diferenciable a todo orden fijo. El borrador da $\kappa_D p(\ell)$ al orden cinco medios con coeficiente logarítmico $\kappa^2\sqrt3/(18\pi)$. Los demás coeficientes de la serie individual se calculan con colas convergentes explícitas. En revisión.
## 14 de diciembre de 2026 · Calibración en una franja interior y ventana crítica del centro con grupos

[265](avances/265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) compara la franja interior de $\lceil\ell^{60}\rceil$ filas en la raíz de [160] con el costo individual de [123, §3] y las vecinas por [144, (1)]. En borrador se obtiene $\ell^{5/2}(g-g_3)=\sqrt\ell(j-J_*)-\ell^{5/2}T-L_*\log\ell-d_*-\kappa^2+o(1)$ y la ventana del centro que ya retiene la pareja corregida y el grupo $T$. Esto no identifica el límite total.
## 14 de diciembre de 2026 · Tomo VI de muestreo compilado

[PDF de muestreo](avances/manuscrito_muestreo.pdf), [fuente de lectura](avances/manuscrito_muestreo.md) y [LaTeX](avances/manuscrito_muestreo.tex) de [241]–[246]. Verificados 27 páginas, 77 fórmulas separadas y 119 referencias numéricas. Corregidas en la edición una notación binomial y una línea larga. La prioridad de esta línea previa queda en pausa.
## 14 de diciembre de 2026 · Logaritmo individual confirmado y reducción al grupo interior

[264, revisión favorable](avances/revision_264.md) y [265, revisión favorable](avances/revision_265.md). En el centro combinado se cancela $J_*$ exactamente. Actualizado el [mapa de A](avances/mapa_errores_forma.md). Las revisiones proponen dos variantes, la martingala para los certificados y la fórmula cerrada para $d_*$, ambas remitidas a segundo control.
## 14 de diciembre de 2026 · Revisión y cotejo del tomo VI

[Revisión de integración](avances/revision_tomo_muestreo.md) favorable tras precisar el sesgo por masa variable, la escala $T$ y el intervalo prefijado de [246]. Se incorporaron las recomendaciones y se volvió a compilar y verificar el [PDF de 27 páginas](avances/manuscrito_muestreo.pdf), con 121 referencias numéricas.
## 14 de diciembre de 2026 · Segundos dictámenes de la martingala y de los coeficientes

[Variante de 261, favorable](avances/revision_261_variante.md) y [variante de 264, favorable](avances/revision_264_variante.md). Quedan verificados el ancho mejorado $O_\nu(\sqrt{\lambda/m}\log(2+T))$, la derivación por tercera diferencia y la constante $d_*=-0.82415626335387\ldots$. [266](avances/266_constante_individual_y_serie_convergente_con_logaritmos.md) integra esta última variante y explicita la convergencia local como función de $x,x^3\log x$ para la contribución individual. El añadido se somete a revisión.
## 14 de diciembre de 2026 · Certificado por martingala inversa

[267](avances/267_martingala_inversa_y_certificado_de_la_forma.md) integra la variante revisada para estimar la concentración de las palabras y la longitud necesaria para certificar $g$. Pendiente de revisión de la integración.
## 14 de diciembre de 2026 · Módulo de velocidad hasta el eje en revisión

[268](avances/268_modulo_estirado_uniforme_de_la_velocidad.md) propone uniformar el módulo de la prueba común 04/06 de la auditoría de densidad fija. Bajo fallo a separación $2e^{-H}$ se tiene $\log |r|+\log(1/w)=o(\sqrt H)$. El costo de erosión se paga con $w^{-1}$ y los apoyos de las listas con $1+|r|$. Queda bajo revisión independiente. Se consultó también [15 de densidad fija](../avances/auditoria_kpz/prueba/15_aristas.md), 83f93389ec01586b, con la corrección de la inclusión por asociación.
## 14 de diciembre de 2026 · Admisión de la martingala inversa

[267](avances/267_martingala_inversa_y_certificado_de_la_forma.md) y [dictamen favorable](avances/revision_267.md). Se explicitó $s_*=\lambda b_\lambda-g(\lambda)$ como recomendaba la revisión. Queda certificado el ancho mejorado $O_\nu(\sqrt{\lambda/m}\log(2+T))$ para $\lambda\ge4$, con el precio explícito de (2) desde $m=64$.
## 14 de diciembre de 2026 · Serie individual convergente y estimación candidata de la corriente

[266](avances/266_constante_individual_y_serie_convergente_con_logaritmos.md) y [dictamen favorable](avances/revision_266.md). Converge la serie individual de [266, §4] en las dos variables $x,x^3\log x$. La nueva variante de primitivas del dictamen, §5, queda aparte. [269](avances/269_momentos_temporales_con_perdida_logaritmica_uniforme.md) propone la cota temporal de momento $q$ con factor $q^4\log^{3/2}(2+t+q+M)$ delante de $\sqrt{2+t}$, independiente de [268]. Necesita sólo la cuarta norma del gradiente y la cola de la parte positiva en una pendiente fija. En revisión.
## 14 de diciembre de 2026 · Tomos VII y VIII verificados

[VII](avances/manuscrito_expansion.pdf) [248]–[253], [259]–[267]. Son 49 páginas, 169 fórmulas separadas y 332 referencias numéricas. [VIII](avances/manuscrito_uniformidad.pdf) [247], [254]–[258], con 25 páginas, 77 fórmulas separadas y 109 referencias numéricas. [Programa](avances/tomos_eje.py), fuentes y LaTeX verificados. Se ampliaron los rótulos de la bibliografía, se adaptaron las tablas y se incorporaron las primeras precisiones de la revisión del tomo VIII. En [269] se precisaron el convenio de inserción en la época terminal y la dependencia de la curvatura media de [216].
## 14 de diciembre de 2026 · Módulo de velocidad aprobado en un semieje de precios

[268](avances/268_modulo_estirado_uniforme_de_la_velocidad.md) y [dictamen favorable](avances/revision_268.md). Constantes comunes para $r,s\le R$ con $R$ interior fijo. Se incorporaron las precisiones sobre $I$, la inversión en [208] y el umbral en (7). Actualizado el mapa de B. Se remitió la variante exacta de [266] a otro dictamen.
## 14 de diciembre de 2026 · Primitivas exactas verificadas y dos signos espaciales

A. [Segundo dictamen de la variante de 266](avances/revision_266_variante.md) favorable. Se puede usar la identidad (R1) de [la primera lectura, §5](avances/revision_266.md) para evaluar la serie individual, incluidos los datos iniciales. En la revisión tipográfica de VII y VIII se pulieron listas, bibliografía y alcance de la medida de fallos. B. [270](avances/270_dos_signos_espaciales_por_entrada_desde_una_fila.md) en revisión bajo [269]. Se ensaya una cota para el máximo espacial con factor $M^2\sqrt n$ y pérdidas logarítmicas y de orden. Para forzar el paso desde una fila negativa se usa precio $2r$, el signo espacial ya acotado y la corriente en la fila de llegada.
## 14 de diciembre de 2026 · Control temporal verificado y tomo VIII aprobado

[269](avances/269_momentos_temporales_con_perdida_logaritmica_uniforme.md) y [dictamen favorable](avances/revision_269.md). Queda verificada la dependencia sólo logarítmica en $M$ para la corriente a todo tiempo determinista, sin cota de curvatura puntual. [Dictamen favorable del tomo VIII](avances/revision_tomo_uniformidad.md). Versión final .md cd25f5346da24e91, PDF 63c29c22d857b45a, 231 anotaciones verificadas.
## 14 de diciembre de 2026 · Precios y velocidades en sus unidades naturales

[271](avances/271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) propone uniformar por encima y por debajo los incrementos de $M^2v'(Mp)$ en compactos de $p<0$. El argumento superior combina [208] y [268]. El inferior usa [216] a grado fijo y [270] para los tamaños restantes, proyecta indicadores y cobra los adelantamientos por fila final. Incluye (5) de origen común a tiempo $M^2m^{2+2\delta}$.
## 14 de diciembre de 2026 · Dos signos a todas las longitudes

[270](avances/270_dos_signos_espaciales_por_entrada_desde_una_fila.md) y [dictamen favorable](avances/revision_270.md). Se controlan los momentos de orden creciente en cualquier longitud, con costo $M^2$ y logaritmos. La localización se refiere al corte determinista de (2).
## 14 de diciembre de 2026 · Secantes a separación arbitraria y tomo VII

[271](avances/271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) y [dictamen favorable](avances/revision_271.md). Los dos módulos valen en unidades reducidas para separaciones deterministas arbitrariamente chicas. No dan aún el equivalente de curvatura. [Dictamen de VII](avances/revision_tomo_expansion.md) favorable. Precisadas la visita individual, las entradas de los certificados, el alcance y la pendiente para $a_*<21/25$. Corregidos vínculos en VII. Recompilado y verificadas las fuentes .md e575e374b4150b8d y .tex 381c92a08fcfb375 y los PDF de VII y VIII.
## 14 de diciembre de 2026 · Dos comparaciones bajo el peso de déficit

[272](avances/272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) propone usar el peso $(1+z)^{210}\exp(\log^{100}(2+z))$ y comparar dos veces con diferencias de rectas. Se retira la entrada por la ley en un solo precio fijo, se controla el cambio con (2) y los precios por [268], [271]. Bajo revisión.
## 14 de diciembre de 2026 · Déficits moderados a todos los horizontes en revisión

[273](avances/273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) aplica [272, (4)] a $D_J\ge M^{24}$ y retira el costo $(1+N)^2$ en el último comparador de [257]. El cruce único de 15 permite dos destinos a épocas arbitrarias. En la medida de [272], para $z\le M^{1/20}$ la masa dividida por $w(z)$ queda acotada por $C_\eta+\eta A$. Sigue haciendo falta el rango superior de $z$.
## 14 de diciembre de 2026 · Dos bandas en el régimen de logaritmos grandes

[274](avances/274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md) establece como candidato el ahorro en trayectoria y premio para $M\le L_s^{1/8}$ con $L_s=\exp(\kappa\sqrt{\log s})$. La edad puede ser arbitraria y el costo de [272] permite trasladar los fallos bajo la medida de aristas. En revisión.
## 14 de diciembre de 2026 · Control relativo de rectas y losas aprobado

[272, revisión](avances/revision_272.md) y [273, revisión](avances/revision_273.md) favorables. El precio de la consulta de relojes es exponencial en una potencia fija del logaritmo de su horizonte. El cambio de peso permite retirar la pérdida $N^2$ incluso en el nivel terminal sin cambiar la medida del supremo. Para $z>M^{1/20}$ se propone en la siguiente etapa una tolerancia $h=(2+z)^{100}$ para dominar también los gradientes negativos, con $M^2$ en [272, (4)].
## 14 de diciembre de 2026 · Dos bandas verificadas, absorción total en revisión

[274](avances/274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md) y [dictamen favorable](avances/revision_274.md). Se verificaron los cuantificadores del ahorro y su transferencia. [275](avances/275_contacto_exponencial_uniforme_a_todas_las_edades.md) adapta el argumento de aristas de la auditoría interior con $h=(2+z)^{100}$ y plantea el cierre uniforme del contacto para destinos arbitrarios. En revisión. Nueva vía hacia el perfil browniano mediante las capas enteras del generador temporal. En una misma columna el corte del destino temprano resta una respuesta que domina la probabilidad de coincidencia, por lo que se espera conservar la palabra de [254].
## 14 de diciembre de 2026 · Contacto uniforme verificado y borde de una punta temprana

[275](avances/275_contacto_exponencial_uniforme_a_todas_las_edades.md) y [dictamen favorable](avances/revision_275.md). La prueba integra todas las edades y aristas a destinos deterministas. Se explicitó en §6 la conservación de los eventos buenos, como pidió el revisor. [276](avances/276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md) extiende [254] al orden espacio-temporal. Al corregir por la marca terminal en la lectura anterior la reducción de masa de $B$ domina la de separaciones. Se deduce como candidato $\int D\le C\exp(-d\log M/\log\log M)$ sin tope de edad y, con (VarianzaLibre) puntual, $c\chi\to1$. En revisión.
## 14 de diciembre de 2026 · El generador en varias épocas de una fila

[277](avances/277_capas_enteras_para_una_lista_espaciotemporal.md) propone para tests de diferencias, con la última punta a la izquierda o en la fila de las anteriores, comparar la suma de diferencias hacia delante con su tasa media. El error en el cruce de aristas es exactamente el peso discreto $D$ en una coordenada lineal. La comparación da como candidato $0\le V'(t)-j\le C\epsilon_M$ para la varianza temporal, en todas las duraciones. En auditoría.
## 14 de diciembre de 2026 · Exceso de contacto en ambas orientaciones verificado

[276](avances/276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md) y [dictamen favorable](avances/revision_276.md). Contactos en las orientaciones de (1), uniformes en ambas épocas. El equivalente $\chi(r(c))\sim1/c$ en (4) depende de (VarianzaLibre) a precio fijo. El orden de $a,b$ importa en las identidades. El índice de la izquierda espacial o el tardío temporal va primero. Se busca ahora una prueba de la escala de varianza sin esa identificación interior.
## 14 de diciembre de 2026 · Comparación en el espacio de caminos de la corriente ordinaria

[278](avances/278_corriente_browniana_en_toda_duracion_divergente.md) propone $\|Y_t\|_p\le Cp^3\sqrt{1+t}$, y para la corriente centrada en $[0,T]$ dividida por $\sqrt T$ un acoplamiento con movimiento browniano estándar con error uniforme medio $\le C(\epsilon_M+T^{-1/2})^{1/8}$. Las pruebas usan capas discretas y (Niveles-peso), sin (VarianzaLibre). Se incluyó la sustitución en presencia de un vector anterior de alturas relativas a la derecha, con control por su dimensión. En revisión.
## 14 de diciembre de 2026 · Capas verificadas para listas deterministas

[277](avances/277_capas_enteras_para_una_lista_espaciotemporal.md) y [dictamen favorable](avances/revision_277.md). Identidad discreta y $0\le V'(t)-j\le C\epsilon_M$ para toda duración positiva sin (VarianzaLibre). El límite remoto se toma a precio y lista fijos antes de aplicar las estimaciones uniformes.
## 14 de diciembre de 2026 · Corriente funcional verificada. Transporte espacial en revisión

[278](avances/278_corriente_browniana_en_toda_duracion_divergente.md) y [dictamen favorable](avances/revision_278.md). Corriente browniana al divergir $M,T$ sin relación de crecimiento, con acoplamiento en norma uniforme y momentos de orden $p$. [279](avances/279_viaje_uniforme_y_perfil_browniano_sin_grado.md) amplía [274, (2)] al rango $s\ge M^{4096A}$ con $A\ge 8$ fijo y usa [217] en el complementario para cubrir todo $n$. Se proponen principio de invariancia, momentos difusivos y control de varianza incluso sin (VarianzaLibre), además de los exponentes extremos en las cotas de [271].
## 14 de diciembre de 2026 · Transporte espacial y escala de varianza verificados

[279](avances/279_viaje_uniforme_y_perfil_browniano_sin_grado.md) y [dictamen favorable](avances/revision_279.md). Perfil browniano en todo régimen y transporte temporal con costo $C\exp(-d\sqrt{\log(2+n)})$ al normalizar por $M\sqrt n$. Cotas de ambos límites de varianza sin identificación interior. Obtenido el exponente dos en [271]. Para el semieje opuesto el dictamen precisa el reanclaje de la corriente. Próxima vía para B, trasladar la duplicación de velocidad de los capítulos 18–22 de la auditoría de densidad fija a las unidades reducidas de tiempo $M^2$ y altura $M$, donde [279] proporciona los momentos y el piso de oscilación necesarios. Para A se implementa el cálculo de intervalos finitos con estados agrupados por última fila.
## 14 de diciembre de 2026 · Intervalos racionales para grupos, caja y forma

[280](avances/280_calculo_racional_de_grupos_forma_y_pendientes.md) documenta [cajas_forma.py](avances/cajas_forma.py) y [los controles](avances/verificar_cajas_forma.py). La fusión por vectores de mejores longitudes incluye los pisos individuales y el acceso crudo de semilla. El ensayo de 2978 palabras y los controles de intervalos pasaron. El techo por malla es opcional y puede costar mucho. Prueba y material en revisión.
## 14 de diciembre de 2026 · Coeficientes extremos del costo individual

[281](avances/281_diagonales_logaritmicas_y_evaluacion_individual.md) y [evaluador por intervalos](avances/individual_forma.py). Se proponen las dos primeras potencias de $x$ para cada potencia de $\log\ell$ y el signo eventual del residuo individual tras retirar hasta $5/2$. Control numérico independiente por la serie positiva en dos casos. Para [280] el revisor detectó que el constructor crudo admitía enteros sin convertir y la inversión podía dar un flotante. Se normalizó en el constructor, se rechazan entradas inexactas y se agregó regresión. Los controles de las dos implementaciones pasaron tras la corrección.
## 14 de diciembre de 2026 · Certificados algorítmicos revisados

[280](avances/280_calculo_racional_de_grupos_forma_y_pendientes.md) y [dictamen favorable](avances/revision_280.md). Implementación racional y controles reproducibles, incluida la corrección del constructor. La malla completa se revisó matemáticamente, sin enumerarla en gran tamaño. La opción `--orden` se usa junto con `--fila-max` para la malla corta. En [281] se amplió la comprobación de [03, (7)] al rango de los ejemplos hasta $\mu=2$.
## 14 de diciembre de 2026 · Escala característica de una losa en unidades del eje

[282](avances/282_transitos_en_unidades_del_eje_y_escala_local.md) adapta franja y réplicas al tiempo físico $M^2t$ y altura $M$. En estas unidades $V_M(p)=M(v(Mp)-1)$, $C_M=V_M'$, $w_h(p)=C_M(p+h)-C_M(p-h)$. Para tiempo $t\le h^{-2}/w_h(p)$ los tránsitos tienen norma a lo sumo $C_q/h$ y el radio es $h^{-2}$. No se usa una equivalencia puntual de curvatura. En revisión.
## 14 de diciembre de 2026 · Duplicación al eje en radios arbitrarios

[283](avances/283_duplicacion_uniforme_de_la_variacion_de_velocidad.md) propone $w_{2h}\le C w_h$ sin relación entre $M$ y $h$. En la contradicción se pueden exigir a la vez $M\to\infty$ y $h\to0$, de modo que el límite del perfil de [279] da las colas inferiores en las dos orientaciones. En [282, §2] se aclaró que el diámetro sólo se impone a la lista inicial o de reinicio. Se prepara una comparación de radios como en III.102, con el error de [279] para cada tamaño.
## 14 de diciembre de 2026 · Tránsitos auditados en unidades reducidas

[282](avances/282_transitos_en_unidades_del_eje_y_escala_local.md) y [dictamen favorable](avances/revision_282.md). Óptimos y tránsitos controlados en tiempos reducidos hasta $h^{-2}/w_h(p)$, con altura $h^{-1}$ y radio $h^{-2}$. La verificación incluye la ampliación del dominio de listas y ambos sentidos temporales.
## 14 de diciembre de 2026 · Diagonales y evaluador individual aprobados

[281](avances/281_diagonales_logaritmicas_y_evaluacion_individual.md) y [dictamen favorable](avances/revision_281.md). Las dos diagonales de logaritmos individuales y el evaluador por intervalos fueron contrastados por otro cálculo en 22 casos. La ampliación a $\mu=2$ quedó aprobada. Se mantiene abierta la cancelación con las parejas y las exigencias interiores.
## 14 de diciembre de 2026 · Duplicación verificada y comparación de curvaturas en revisión

[283](avances/283_duplicacion_uniforme_de_la_variacion_de_velocidad.md) y [dictamen favorable](avances/revision_283.md). Duplicación y comparación de todos los radios de la variación de $C_M$. Se explicitó en (6) que las celdas son deterministas. [284](avances/284_curvatura_relativa_por_perfil_en_una_escala_mayor.md) propone la aproximación local por un polinomio cuadrático con curvatura $D_h$ a radios $h$ arbitrarios. Al comparar $\log D_{h/2}$ y $\log D_h$ cuesta $C(\exp(-d\sqrt{\log(2+1/h)})+\epsilon_M^\gamma)$. El primer sumando es sumable y el segundo permite llegar a un régimen superpolinómico, todavía acotado.
## 14 de diciembre de 2026 · Tomo IX compilado y verificado

[Corrientes y perfiles de OSBD cerca del eje](avances/manuscrito_corrientes.pdf) consolida [268]–[279]. Se generaron las fuentes, se verificó su reproducción y la del índice y se inspeccionaron páginas del tomo. 12 capítulos, 45 páginas. Se separaron las etiquetas (2)–(3) de [276] en el PDF y se ajustaron tres rutas largas. Sin cambios en el contenido de los resultados. Revisión de integración solicitada.
## 14 de diciembre de 2026 · Curvatura relativa demostrada a todos los radios

[284](avances/284_curvatura_relativa_por_perfil_en_una_escala_mayor.md) y [dictamen favorable](avances/revision_284.md). Aproximación cuadrática con curvatura a radio finito $D_h$ cuando $M\to\infty$ y $h\downarrow0$ en cualquier sucesión. El error relativo entre curvaturas de radios vecinos se separa en dos términos. Es suficiente la hipótesis (4) con una amplitud común en cada caja, que puede depender de la escala. Se recompiló el tomo IX precisando el orden de las puntas, la lista exclusiva del test, la tasa y el rango temporal del enunciado inicial.
## 14 de diciembre de 2026 · Curvatura a distancias superpolinómicas y escala de semilla

[285](avances/285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) propone $D_h(p)\sim 2/|p|^3$ para $\log(1/h)\le R(M)=\exp(\zeta\log M/\log\log M)$ y define $B=B_p(K)$ por $K=4B^2/w_{1/B}(p)$ en el rango grande. En $p_M=r(M^{-2})/M$, $B\sim K^{1/3}$ si $\log K\le R(M)$. En todo régimen la razón de escalas a proporción $d$ tiende a $d^{1/3}$. La condición (9) sólo en tamaños $\log N\ge R(M)$ sería suficiente para probar el equivalente infinitesimal y el régimen completo de alturas. Falta aún la convergencia de semilla en esta escala. En revisión.
## 14 de diciembre de 2026 · Integración del tomo IX aprobada

[Tomo IX](avances/manuscrito_corrientes.pdf) y [dictamen](avances/revision_tomo_corrientes.md). Quedaron incorporadas todas las precisiones, incluida la independencia del perfil de gradientes y la lista en el orden exacto de [277]. Para B se usará el conteo de la trayectoria de primeras llegadas con continuación vertical, a fin de evitar una pérdida de $M$ en los fallos de los puentes a tiempos reducidos.
## 14 de diciembre de 2026 · Escala verificada y estimación simultánea propuesta

[285](avances/285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) y [dictamen favorable](avances/revision_285.md). Curvatura media $D_h(p)\sim2/|p|^3$ en $\log(1/h)\le R(M)=\exp(\zeta\log M/\log\log M)$. Reloj $B_p(T)$ con razón asintótica $d^{1/3}$ entre escalas de razón $d$ sin restringir $T$. Se conserva (9) como hipótesis suficiente para el cierre. [286](avances/286_cotas_simultaneas_de_tramos_con_reloj_variable.md) adapta (Tramo) de 60 a este reloj. En el uso de [282, (4)] se toma $1/(2B)$ para absorber el factor 4. La escala física de una unidad reducida exige el máximo temporal de [278] para reemplazar un costo de orden $M$ por uno acotado.
## 14 de diciembre de 2026 · Puentes a tiempos deterministas con control del piso

[287](avances/287_puentes_simultaneos_entre_ventanas_con_escala_variable.md) trata ventanas completas de radio $D B^2$ en la escala de [285]. La continuación vertical después del último avance da $H^+\ge\mathrm{Pois}(M^2T)-n$ en un acoplamiento para $n$ avances, incluso en falta de acceso. Esto paga las colas finales sin un factor de $M$ en tiempo reducido. Dos comparadores de precios opuestos y [286, (1)] dan la cota inferior simultánea propuesta.
## 14 de diciembre de 2026 · El criterio de perfil incluye la existencia de la varianza

[Variante en la revisión de 285, §6](avances/revision_285.md) y [segundo dictamen favorable](avances/revision_285_variante.md). Si se prueba [285, (9)], la existencia de $\chi$ ya no es una hipótesis adicional. A $M$ fijo basta la aproximación central con potencia $A>1$ para hacer converger las amplitudes no negativas comparando en ventanas solapadas. Sigue abierta (9).
## 14 de diciembre de 2026 · Tramos y puentes simultáneos verificados

[286](avances/286_cotas_simultaneas_de_tramos_con_reloj_variable.md) y [dictamen favorable](avances/revision_286.md). Todas las filas y todos los subintervalos en un marco determinista. [287](avances/287_puentes_simultaneos_entre_ventanas_con_escala_variable.md) y [dictamen favorable](avances/revision_287.md). Cotas de todos los momentos fijos para los puentes de dos ventanas a tiempo determinista y control simultáneo de acceso. Se explicitaron la dependencia posible del umbral en el orden de momento y el desplazamiento común de las dos ventanas. En preparación el control de las cuatro coordenadas.
## 14 de diciembre de 2026 · Compacidad sin restricción de crecimiento

[288](avances/288_compacidad_del_campo_con_escala_de_radio_finito.md) obtiene en cada compacto de $s<t$ el ajuste de las interpolaciones y una distancia uniforme $O_{L^q}(T^{-1/50})$ para todo orden fijo, en el reloj determinado por [285] y a precios en un compacto negativo. El recorte en tiempos reducidos enteros y la extensión por la martingala de Poisson evitan unir sobre $M^2T$ puntos sin cota superior de $M$. En revisión.
## 14 de diciembre de 2026 · Composición, parábola, entrada y tubos

[289](avances/289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) aborda las hipótesis abstractas de 70 de la auditoría de densidad fija para cada límite con $p\to-1$. En (2) se cambia el precio en $(b-a)/B$ usando sólo [285, (6)–(7)]. En (4) se acorta a $D^{1/4}$ el radio del intervalo de orígenes, de modo que el descuento de trayectoria de orden $D$ absorba el costo parabólico $D^{1/2}$. El control es por destino, con la misma copia por centro para toda la lista. En revisión.
## 14 de diciembre de 2026 · Verificación de la interpolación

[288](avances/288_compacidad_del_campo_con_escala_de_radio_finito.md) y [dictamen favorable](avances/revision_288.md). Ajuste en $C_{\rm loc}$ al divergir $M,T$ y error uniforme contra la interpolación en cada compacto $O_{L^q}(T^{-1/50})$ con piso. Los umbrales de $T$ dependen del compacto y los de $M$ pueden depender del orden. El ajuste se formula a lo largo de sucesiones con los dos parámetros divergentes. La revisión, §6, advierte contra su extensión a un rectángulo de parámetros con un único umbral para todos los compactos.
## 14 de diciembre de 2026 · Propiedades del límite y comparación con la referencia

[289](avances/289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) y [dictamen favorable](avances/revision_289.md). Para $p\to-1$, cualquier límite satisface composición simultánea, independencia por losas, (Par), (Est) y (Tubos) a las escalas determinadas por [285]. [290](avances/290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) deduce la identificación en ese reloj usando el criterio abstracto revisado de la línea superior, la referencia por el régimen de grado uno y la inversión con nivel absoluto. Se ha contrastado el teorema de caracterización con la fuente. En revisión.
## 14 de diciembre de 2026 · Traslado de las unidades del reloj

[291](avances/291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) deduce de [290] las tres formulaciones con $B=B_{p_M}(K)$ y alcance simultáneo para perfiles. Con las unidades usuales se postula el rango $\log K\le R(\sqrt\ell)$, incluyendo cualquier potencia fija de $\log\ell$ para $\log K$. Esto aún deja fuera los dos ejemplos de prueba. Con piso se controla la norma de todo orden fijo del error en el acoplamiento. En revisión.
## 14 de diciembre de 2026 · Reducción en dos direcciones

[292](avances/292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md) propone que la conclusión de semilla puntual para toda sucesión equivale ya a la normalización absoluta $D_h(p_M)\to2$ sin condición sobre $h\downarrow0$. En (3) la versión casi por doquier exige excluir explícitamente una medida singular. Se precisó el teorema unificado bajo B y las hipótesis interiores, sin extender los perfiles en ese componente. En revisión.
## 14 de diciembre de 2026 · Nuevo rango para el objetivo B y reducción a la curvatura absoluta

[290](avances/290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) y [dictamen favorable](avances/revision_290.md). Se obtiene el directed landscape en cortes de tiempo físico, con escala $M B_p(K)$ y ancho $2B_p(K)^2$ para toda sucesión $M,K\to\infty,p\to-1$. El criterio abstracto, la referencia y el caso testigo de grado uno no usan la ley interior de OSBD.

[291](avances/291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) y [dictamen favorable](avances/revision_291.md). Tracy–Widom GUE y los tres campos simultáneos con perfiles entre semilla y plano, centro exacto y unidades usuales para $\log K\le R(\sqrt\ell)$, incluyendo $\log K\le(\log\ell)^A$ con cualquier $A$ fijo. Sin esa condición se usa [291, (1)] con $B=B_{p_M}(K)$.

[292](avances/292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md) y [dictamen favorable](avances/revision_292.md). B equivale a que $D_h(p_M)\to2$ en todo $M\to\infty,h\downarrow0$. Ya (1) puntual para toda sucesión con semilla implica esa condición. El empalme se deduce condicionalmente en §2 bajo B y las hipótesis interiores.

Se explicitó el requisito de la media con deriva en la prueba alternativa, la tolerancia prefijada de errores de fila y la uniformidad en el insumo del empalme. Preparación del tomo X.
## 14 de diciembre de 2026 · Tomo X de la forma local y el paisaje

Integré [282]–[292] en el [tomo X](avances/manuscrito_escala.pdf), 44 páginas, con las precisiones de las revisiones. Cotejo de 136 fórmulas separadas, 1376 en línea, 61 etiquetas y 221 referencias de prosa. Verifiqué compilación, índice y una selección visual. En revisión de integración.
## 14 de diciembre de 2026 · Cambio de corte para la corrección de pareja

En A abro la ruta de un corte libre entre las dos filas, con dos colas hacia tiempos opuestos. El plan es leer los saltos de las salidas que cobraron en la fila visitada, en lugar de recortar el costo por la ganancia del libre privado de [145]. Falta justificar la ley al trasladar el último máximo y los pesos de los estados iniciales. Para B la aproximación de actividad por las dos medias condicionales de 28 de la auditoría se puede abordar con las cotas nuevas de equilibrio.
## 14 de diciembre de 2026 · Dos colas en el último máximo libre de una pareja

[293](avances/293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md) propone una representación para $j(\ell)$ mediante el corte entre las dos filas en el último máximo del libre completo. Se invierten las colas antes de anclar los relojes. Para justificar el cambio de corte se comparan dos descripciones del mismo vector de pérdidas en un intervalo creciente. En la segunda ley basta contar los saltos desde cada visita etiquetada y el costo de dos obligaciones tiene cola exponencial. En revisión.
## 14 de diciembre de 2026 · Cotejo del tomo X

[Dictamen favorable](avances/revision_tomo_escala.md). Se incorporaron las precisiones de la portada y de la ficha de la variante sobre la varianza. Tras regenerar el PDF se verificaron otra vez las fórmulas, 222 referencias numéricas en prosa, el índice y las páginas de la nueva introducción.
## 14 de diciembre de 2026 · Reanclaje verificado y cálculo por semiejes

[293](avances/293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md) y [dictamen favorable](avances/revision_293.md). El reanclaje en el último máximo de las salidas libres transforma la pareja en dos colas, con costo de ambas visitas de cola exponencial en la nueva ley. Se reconstruye $j(\ell)$, incluso por signos, a error $O(\ell^{-4})$ con la altura de [160]. Se explicitó en §5 el orden del truncamiento. [294](avances/294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md) da como peso inicial de las colas independientes $\xi^2(m+1)q^m$ y desintegra por sus estados iniciales. El ahorro positivo se concentra en $(0,0)$, el negativo en la unión de los ejes. [294] en revisión.
## 14 de diciembre de 2026 · Retorno bajo una exigencia de pareja

Para el estado inicial $(0,0)$ de [294] hay una forma de eliminar los retornos ordinarios que no deciden el primer término. Se proponen aproximantes a los sucesos $d'_{12}\ge k$ que exigen $J\ge k$ fuera de la ventana. Un retorno nuevo permitido por la obligación exige $i=0$ o $y=0$ en una época de déficit bajo. La estimación para el segundo caso utilizará el orden de tres cuentas en un sufijo corto.
## 14 de diciembre de 2026 · Dos órdenes en el sufijo de una pareja

[295](avances/295_retorno_con_una_cola_vacia_en_el_vertice.md) da una cota propuesta $C(1+k)^C u^{-1/2}(u^{-1/16}+x^{1/8})$ para un retorno después de $u$ a $j\le k$ con alguna cola vacía desde el vértice, donde $x=\mu-1$. La lectura inversa del sufijo exige simultáneamente $N'\le P\le N+k$. Los dos tests inducen monotonías opuestas en $P$. En revisión.
## 14 de diciembre de 2026 · Orden siguiente de la parte positiva

[296](avances/296_expansion_del_ahorro_positivo_de_dos_vecinas.md) prueba una expansión propuesta $\mathbb E Z_i^+=\ell^{-2}J_*^++\ell^{-5/2} B_++O(\ell^{-5/2-1/32})$ con serie convergente para el coeficiente. En el estado inicial $(0,0)$ el cálculo incluye también la parte negativa. El test de sucesos de cola se descompone por la última visita de $J<k$ y se exige la obligación de las dos filas para ganar el vaciado de [295]. En revisión. No se identifica aún un logaritmo de la forma total.
## 14 de diciembre de 2026 · Puentes entre los dos bordes de las colas

[Dictamen favorable de 295](avances/revision_295.md) tomando el núcleo de [294] como entrada. Para los otros estados se ensaya una descomposición distinta. Cuando se cruza por debajo de una barrera $k$ que protege el costo conjunto, debe estar vacía una de las colas. Entre dos de esas excursiones los premios no se restringen fuera de $j\ge k$. El puente entre bordes distintos admite conteo por cuatro letras y dos filas superiores iguales. Se busca sumar directamente en el estado inicial antes de derivar.
## 14 de diciembre de 2026 · Verificación de la expansión del vértice

[Dictamen favorable de 296](avances/revision_296.md) dados [294]–[295]. Se explicitó la pareja central de [160]. En [295] se conserva sólo la cota superior necesaria. Para el puente de los demás estados la suma de pesos inicial y final sugiere una derivada no sumable de orden $1/t$, que debe comprobarse sin deducir todavía el logaritmo de la interacción completa.
## 14 de diciembre de 2026 · Ahorro positivo de pareja al orden cinco medios

[294](avances/294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md) y [dictamen favorable](avances/revision_294.md). Estados $a,b$ independientes de ley $(m+1)(1-q)^2 q^m$ para $q=(1+\ell^{-1/2})^{-1}$. El signo positivo exige $(0,0)$, el negativo se restringe a $ab=0$.

[295](avances/295_retorno_con_una_cola_vacia_en_el_vertice.md) y [dictamen favorable](avances/revision_295.md). Desde $(0,0)$ el retorno a $j\le k$ con una cola vacía después de $u$ cuesta $C(1+k)^C u^{-1/2}(u^{-1/16}+(\mu-1)^{1/8})$.

[296](avances/296_expansion_del_ahorro_positivo_de_dos_vecinas.md) y [dictamen favorable](avances/revision_296.md). En la pareja central $\mathbb E Z_i^+=\ell^{-2}J_*^++\ell^{-5/2} B_++O(\ell^{-5/2-1/32})$. El vértice de la parte negativa admite el mismo orden de expansión. Resta la suma sobre los dos semiejes sin el origen.

En [294, (2)] la brecha y los umbrales son enteros positivos y se ha explicitado la restricción. La versión para umbrales reales falla, sin repercusión en las aplicaciones.
## 14 de diciembre de 2026 · Dos conteos exactos de retornos

[297](avances/297_puentes_entre_los_ejes_de_la_pareja.md) identifica el núcleo entre las caras en cuatro letras y el marginal inverso en tres. [Control finito](avances/comprobar_puentes_pareja.py) positivo hasta longitud 16. Pendiente de dictamen.
## 14 de diciembre de 2026 · Primera variación en las dos direcciones del puente

[298](avances/298_variacion_singular_de_las_dos_masas_de_puente.md) calcula en revisión $d_A=-1024/(81\sqrt3\pi),d_B=0$ en el incremento $2d_U x\log(1/x)+e_U x+O(x^{1+1/1000})$ de la masa integrada. En [297, §2] se aclaró que $T(t)=c$ se exige aparte. Hay que sumar todas las excursiones para saber si el logaritmo persiste en la pareja.
## 14 de diciembre de 2026 · Núcleos de transición verificados

[297](avances/297_puentes_entre_los_ejes_de_la_pareja.md) y [dictamen favorable](avances/revision_297.md). Sobrevivir entre los ejes con niveles inicial y final fijados se cuenta por cuatro letras en $AB$ y tres en el marginal de $BA$. [297, (1)] es la inversión con intercambio de caras. El dictamen de [298] en marcha sugiere además una fórmula exacta para la integral inversa.
## 14 de diciembre de 2026 · Primera discrepancia entre una y dos visitas

[299](avances/299_excursiones_bajas_y_defectos_en_cada_cara.md) fórmula (6) en revisión. Una discrepancia nacida abajo exige una palabra de longitud al menos la de la cola inicial. Para la nacida arriba se aísla el paso entre las caras. El operador de una vuelta se contrae por una probabilidad uniforme de violar el umbral.
## 14 de diciembre de 2026 · Perfiles de los puentes y cancelación

[298](avances/298_variacion_singular_de_las_dos_masas_de_puente.md) y [dictamen favorable](avances/revision_298.md). En las dos masas integradas de puente el término $2d_U x\log(1/x)$ tiene $d_A=-1024/(81\sqrt3\pi)$ y $d_B=0$ con parte lineal identificada y resto $O(x^{1+1/1000})$. Aprobado (1)–(6). El §5 adicional calcula $I_B(x)=1/(1+x)$ a partir de la observación del revisor. Se corrigió la interpretación sobre la duración $x^{-2}$. Para las normas de las vueltas desde colas arbitrariamente largas conviene usar RSK en las tres letras invertidas y reconstruir la longitud de las dos últimas.
## 14 de diciembre de 2026 · Renovación de dos visitas y retorno desde colas largas

[299](avances/299_excursiones_bajas_y_defectos_en_cada_cara.md) y [dictamen favorable](avances/revision_299.md). Identidad de renovación de [299, (2),(6)] para el aporte de ambos semiejes sin el vértice. Los operadores de vuelta se contraen uniformemente en el peso armónico. [298, §5] da $I_B(x)=1/(1+x)$ exactamente. [Dictamen de la ampliación](avances/revision_298_variante.md).

[300](avances/300_retorno_uniforme_desde_cualquier_longitud_de_cola.md) en revisión. La reconstrucción RSK al suprimir la primera letra permite controlar los retornos de [295] desde toda cola inicial. Se necesitó refinar la dependencia en el nivel a lineal en (2) para usar la prueba del sufijo. Comprobada la fórmula de conteos por propagación hasta longitud 17 para $m=0,\ldots,10$. La consecuencia (7) es una expansión en norma del núcleo alto.
## 14 de diciembre de 2026 · Pesos a los dos lados de una transición

[301](avances/301_factores_que_acompanan_el_puente.md) en revisión, dado (7) de [300]. Las transpuestas se estiman mediante la cara opuesta. Para $x=0$ los dos factores normalizados del puente de [301, (10)] tienen límites $v^\infty\psi_k$ y $\alpha_k=T_k\psi_k$ con error $O_k((1+m)^{-1/4})$ y pérdidas sumables en la suma final.
## 14 de diciembre de 2026 · Primera variación con funciones variables

[302](avances/302_extraccion_del_logaritmo_con_extremos_variables.md) en revisión. El control en [300] elimina la singularidad de las sumas con peso decreciente $(1+m)^{-1/4}$. La parte logarítmica de la diferencia al umbral $k$ en una cara viene sólo del producto de límites de los pesos en las dos puntas.
## 14 de diciembre de 2026 · Retorno auditado y candidato al logaritmo exacto de la pareja

[300](avances/300_retorno_uniforme_desde_cualquier_longitud_de_cola.md) y [dictamen favorable](avances/revision_300.md). Desde cualquier estado inicial de colas en el nivel cero, la probabilidad de regresar al nivel cero en la cara a tiempo $t\ge1$ es $\le C t^{-3/2}(t^{-1/16}+x^{1/8})$ en la ley transformada. Se deduce la expansión (7) del núcleo integrado en norma con resto $O(x^{17/16})$.

[303](avances/303_logaritmo_de_la_pareja_vecina_y_signo_del_grupo_restante.md) deduce de [301]–[302] en revisión el coeficiente $1024\kappa^2/(81\sqrt3\pi)$ de $\ell^{-1/2}\log\ell$ en $j(\ell)$. En la forma reteniendo $-T$ se obtiene $+2021\kappa^2/(162\sqrt3\pi)$ en $\ell^{-5/2}\log\ell$, que cambia el signo del corrimiento respecto al centro de [265] que retenía $j$ además de $T$. El logaritmo total aún depende de las distancias mayores. Se retoma B en paralelo con la revisión de estos resultados.
## 14 de diciembre de 2026 · Factores de la pareja auditados y ruta de transporte en B

[301](avances/301_factores_que_acompanan_el_puente.md) y [dictamen favorable](avances/revision_301.md). En [301, (10)] se separan los tramos bajos con coordenadas controladas y un puente cuyo peso normalizado en cada punta tiene límite con error $O_k((1+m)^{-1/4})$. Se consultaron en sólo lectura las actualizaciones N144–N158 indicadas en el registro de densidad fija y la auditoría de transporte y apertura. Para la primitiva de actividad se usará un horizonte físico $M^2 l$ con el objeto de limitar las pérdidas de escala.
## 14 de diciembre de 2026 · Logaritmo auditado de la pareja vecina

[302](avances/302_extraccion_del_logaritmo_con_extremos_variables.md) y [dictamen favorable](avances/revision_302.md). [302, (5)] extrae la parte singular de cada cara.

[303](avances/303_logaritmo_de_la_pareja_vecina_y_signo_del_grupo_restante.md) y [dictamen favorable](avances/revision_303.md). Con $x=\ell^{-1/2}$ se tiene $j(\ell)=J_*+x(1024\kappa^2\log\ell/(81\sqrt3\pi)+B)+O(x^{1+1/1000})$. Se obtiene $g=g_3-T+\ell^{-5/2}(2021\kappa^2\log\ell/(162\sqrt3\pi)+C_{\rm par})+O(\ell^{-5/2-1/2000})$. El logaritmo respecto a $g_3$ solo depende aún del grupo $T$ de distancias $\ge2$. La ventana exacta de $g_3-T$ tiene corrimiento positivo y el centro con el término completo de cinco medios es válido en grado menor que $18003/4000$. La pendiente se controla por [115, (2)].
## 14 de diciembre de 2026 · Transporte de ventanas sin grado superior

[304](avances/304_transporte_de_ventanas_a_precios_reducidos.md) desarrolla, en revisión, el cálculo de las versiones 17, 28 y 29 de la auditoría interior, con dependencias propias para las constantes. Para ventanas de longitud $n^{9/10}$ y $n\ge M^{40}$ la ecuación normalizada cuesta $O(n^{-1/13})$ por suma de normas de derivadas.
## 14 de diciembre de 2026 · Reducción al contacto a distancias grandes

[305](avances/305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md) en revisión, condicional a (1). Una comparación con error $(\log D)^{-1024}$ de las masas de contacto en una octava y del sesgo de listas en el radio $D^2$ para $D\ge M^{P_0}$ implica (9) de [285] por apertura de intervalos, con exponente 25 en $W_1$. El grado inferior $P_0$ se puede fijar grande.
## 14 de diciembre de 2026 · Transporte y reducción verificados

[304](avances/304_transporte_de_ventanas_a_precios_reducidos.md) y [dictamen favorable](avances/revision_304.md). En las unidades del eje se obtiene la identidad de transporte para todas las listas con ventanas $l=\lfloor n^{9/10}\rfloor$ y $n\ge M^{40}$, a costo $O(n^{-1/13})$ en la suma de normas uniformes del test hasta dos derivadas.

[305](avances/305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md) y [dictamen favorable](avances/revision_305.md). B se deduce de (1) en esa nota, la comparación de contactos con error $O((\log D)^{-1024})$ para $D\ge M^{P_0}$ en listas de cardinal arbitrario. La implicación es condicional.

El [tomo XI](avances/manuscrito_pareja.pdf) de 47 páginas incorpora [280]–[281] y [293]–[303]. Se comprobó la generación del PDF y las dos fuentes, y se corrigieron los guiones de los comandos. Está en segunda lectura de la integración.
## 14 de diciembre de 2026 · Transporte de eventos en la ley con punto

[306](avances/306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) propone las cotas por niveles y por separación forzada con constantes uniformes en $M,n$, y el regreso por borrado. La ley de los puntos usa Lebesgue en tiempo físico, con factor de intensidad $M^2$ al leer en el reloj reducido. En revisión.
## 14 de diciembre de 2026 · Tomo XI verificado y cálculo de las ganancias

[Dictamen favorable del tomo XI](avances/revision_tomo_pareja.md) tras comprobar las cuatro órdenes reproducibles, fórmulas, portada e índice. En [306] se precisó la ley producto de los auxiliares. La independencia sólo de la configuración sería insuficiente.

[307](avances/307_exceso_de_tramos_y_cola_derecha_uniformes.md) en revisión. Se reduce todo precio a $M=c^{-1/2}$ con velocidad uno. La cota de cola por cortes en éxitos usa directamente premio más oscilación. La cota inferior se obtiene concatenando incrementos cerca de la característica y usando el paisaje de [290].
## 14 de diciembre de 2026 · La ley con punto y la cola uniforme

[306](avances/306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) y [dictamen favorable](avances/revision_306.md). La ley marcada admite el traslado por niveles y por separación forzada con la cota exponencial uniforme de (2), y el regreso por borrado de (6). [307](avances/307_exceso_de_tramos_y_cola_derecha_uniformes.md) y [dictamen favorable](avances/revision_307.md). Las cotas de exceso (2)–(4) y de cola derecha (5) valen uniformemente en el reloj adaptado con $M=c^{-1/2}$. En (3)–(5) con puntas libres se exige duración completa y toque de una celda prescrita.

[308](avances/308_ramas_y_localizacion_uniforme_del_contacto.md) en revisión. Se propone controlar por BK las ramas en la ventana, obtener la probabilidad de no coalescencia hasta $T$ de orden $\min(1,n/R_T)$ y localizar el contacto en las dos leyes.
## 14 de diciembre de 2026 · Prueba de un casi empate con umbral exterior

[309](avances/309_probabilidad_de_casi_empate_en_una_franja.md) obtiene por covarianza de cajas $C_{D,\zeta} b^{3/7}$ para [309, (4)–(5)] aun para $b B_T=1$ en unidades reducidas. Los errores al encontrar el testigo no se condicionan por su geometría. En revisión. Se precisó en [308] que las traslaciones y bloques de destinos son deterministas.
## 14 de diciembre de 2026 · Estabilidad y sitios elegidos por los mismos relojes

[310](avances/310_estabilidad_entre_dos_listas_en_un_corte.md) en revisión. Se suma sólo en representantes accesibles desde el exterior de cada franja. La intensidad $(M^2)^k$ de cada lista completa de cobros se absorbe por la identidad exacta de selección. Se contrasta con el intento incorrecto de imponer monotonía del evento de ser el primer destino sin fijar el sector opuesto al rival.
## 14 de diciembre de 2026 · Dos estimaciones de caminos verificadas

[308](avances/308_ramas_y_localizacion_uniforme_del_contacto.md) y [dictamen favorable](avances/revision_308.md). Para un bloque prefijado de ancho $O(R_T)$ hay acotación en toda norma fija del número de orígenes. La probabilidad de orígenes distintos a distancia $n$ es comparable con $\min(1,n/R_T)$. Se localiza el punto marcado por (7). [309](avances/309_probabilidad_de_casi_empate_en_una_franja.md) y [dictamen favorable](avances/revision_309.md). El casi empate con umbral exterior y testigo central moderado cuesta $C_{D,\zeta} b^{3/7}$ para $1\le b B_T$ con $b$ pequeño.

Las tres precisiones de [308] se revisaron de nuevo. El contraejemplo de la revisión de [309] impide condicionar también en el umbral interior.
## 14 de diciembre de 2026 · Un cobro común y el cambio del perfil entero

[311](avances/311_un_premio_local_y_el_cambio_de_perfil.md) en revisión. La comparación de dos niveles permite excluir por BK dos caminos altos sin cobro común a costo pequeño incluso condicionado en el núcleo exitoso. El costo de cambiar el perfil se suma en unidades físicas, con factor $MB$.
## 14 de diciembre de 2026 · Estabilidad verificada en los dos sentidos

[310](avances/310_estabilidad_entre_dos_listas_en_un_corte.md) y [dictamen favorable](avances/revision_310.md). Estabilidad de las consultas próximas a un sitio elegido por otra lista, en los dos sentidos, con entradas conjuntamente independientes de la losa.

Se precisó en [311] la duración completa y la disjunción temporal al sumar sustituciones.
## 14 de diciembre de 2026 · Premios en dos centros

[312](avances/312_reunion_y_premios_con_precision_prescrita.md) en revisión. Se obtiene una reunión simultánea en el tercio medio y se ajusta uno o dos premios dados hasta precisión fija. En el uso en dos ambientes hace falta la ley ordinaria de la muestra común condicionada en ambos exteriores.
## 14 de diciembre de 2026 · Premio y variación del perfil verificados

[311](avances/311_un_premio_local_y_el_cambio_de_perfil.md) y [dictamen favorable](avances/revision_311.md). Bajo (6)–(7) la sustitución obliga a un cobro común por pareja de ganadores dentro de la losa. La variación uniforme del perfil con entrada original es $\le H+14C$ en unidades $MB$.
## 14 de diciembre de 2026 · Extender caminos en subintervalos elegidos con el ambiente

[313](avances/313_conexiones_desde_cualquiera_de_las_puntas.md) obtiene la conexión con una punta prescrita desde [288]. La opción vertical se centra antes de acotar y se paga con el fallo de acceso. Un mayorante por la duración física bruta habría dejado una constante divergente con $M$. En revisión.
## 14 de diciembre de 2026 · Premios locales verificados y control del pasado

[312](avances/312_reunion_y_premios_con_precision_prescrita.md) y [dictamen favorable](avances/revision_312.md). Reunión simultánea para todos los óptimos exactos en las ventanas y uno o dos premios locales a precisión dada. El cobro entre dos ambientes es por pareja de activos del mismo centro a los niveles de §2.

En [312] las decisiones pueden depender de la ley antes de mirar los relojes. Se revisaron ambas precisiones. [314](avances/314_la_porcion_del_pasado_que_detecta_un_fallo.md) en revisión junto con [313]. Usando [286] para rectas a otros precios basta la desigualdad $1-\eta>2\eta$ para separar las velocidades por encima de los radios.
## 14 de diciembre de 2026 · De la memoria acotada al control en muchas escalas

[315](avances/315_controles_en_coronas_y_ventanas_laterales.md) en revisión. Se proponen (1)–(2) en todas las cajas salvo $\epsilon\log_2 n$ índices por centro, simultáneamente para $n^{A_0}$ centros a costo $O(n^{-H})$ prefijado. Para el intercambio de colas de [314] se explicitó el centrado común posterior al intercambio.
## 14 de diciembre de 2026 · Conexiones y datos del pasado verificados

[313](avances/313_conexiones_desde_cualquiera_de_las_puntas.md) y [dictamen favorable](avances/revision_313.md). Se consigue conexión desde una punta libremente prescrita en cada subintervalo y en las dos orientaciones, con costos de (1)–(2). [314](avances/314_la_porcion_del_pasado_que_detecta_un_fallo.md) y [dictamen favorable](avances/revision_314.md). Un fallo de oscilación a $b\sqrt L$ se cubre por ensayos que usan las últimas $2s_k$ unidades a costo $C_q (b2^k)^{-q}$.

Se añadió el detalle para los bordes de [313, (3)] de la revisión §4, a cotejar en [315]. En la nota de coronas se cambió el símbolo de longitud para evitar colisión.
## 14 de diciembre de 2026 · Coronas verificadas y tomo XII

[315](avances/315_controles_en_coronas_y_ventanas_laterales.md) y [dictamen favorable](avances/revision_315.md). Se verifican los controles de caja sobre $n^{A_0}$ centros deterministas, salvo $\epsilon N$ índices por centro, con costo $O(n^{-H})$, incluyendo los ensayos de un lado.

Se cotejó el añadido de [313]. El [tomo XII](avances/manuscrito_ramas.pdf) incorpora [304]–[315] en 44 páginas, con fuentes y PDF comprobados, en revisión de la integración. [316](avances/316_elegir_las_franjas_para_el_cambio_de_destino.md) en revisión. Se aplican las pruebas a todos los centros antes de usar la separación aleatoria.
## 14 de diciembre de 2026 · Costo y recuperación sin conocer la separación

[317](avances/317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md) en revisión. La cota (4) para cada lista cuesta $2^{-3w_j/7}$ por nivel salvo constantes, mientras que el número a considerar tras renovar las franjas sólo cuesta un factor constante por $2^{l_j}$. La agrupación por pérdida constante utiliza el aumento estricto y admite pérdidas en múltiplos de $1/M$. Se ajustó la portada del tomo XII y se recompilaron y verificaron sus tres archivos.
## 14 de diciembre de 2026 · Selección adaptativa verificada

[316](avances/316_elegir_las_franjas_para_el_cambio_de_destino.md) y [dictamen favorable](avances/revision_316.md). En las escalas regulares con pérdida pequeña se puede seleccionar la franja después de elegir el rival. La renovación se ensaya con ley ordinaria nueva dado el exterior.

En el traslado a las celdas habrá que incluir todo el cono contraído de [254, §4], además de las dos filas de la palabra.
## 14 de diciembre de 2026 · Tomo XII verificado y celdas vistas desde el exterior

[Revisión favorable](avances/revision_tomo_ramas.md) del tomo XII tras las cuatro precisiones de portada. El signo de suma observado en la extracción se imprime correctamente.

[318](avances/318_las_celdas_y_sus_datos_exteriores.md) en revisión. La frecuencia de los datos exteriores en el punto marcado se obtiene con fallo $C\exp(-d\log n/\log\log n)$ por [306]. Se incluye toda la contracción en la última unidad física, de radio a lo sumo $l+2$ en el corte de truncación.
## 14 de diciembre de 2026 · Frecuencia verificada y sustitución

[317](avances/317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md) y [dictamen favorable](avances/revision_317.md). Para $0<a<b<1/(2\Theta)$, $\eta>0$, existe $\delta>0$ tal que salvo costo $O(n^{-\kappa})$, a lo sumo $\eta\log_2 n$ índices $a\log_2 n\le j\le b\log_2 n$ tienen $D(u+2^j)<\delta B_j$ en la separación ordinaria.

Se cuentan ubicaciones únicas en [317] aunque la misma tupla provenga de varios centros. Se precisó en [318] la ley de la integración para los exteriores marcados. [319](avances/319_sustitucion_en_una_celda_y_dos_inserciones.md) en revisión. La cota de inserciones se hace cortando alrededor del cobro, ya que retirar un salto podría destruir el acceso.
## 14 de diciembre de 2026 · Transferencia de todo el cono verificada

[318](avances/318_las_celdas_y_sus_datos_exteriores.md) y [dictamen favorable](avances/revision_318.md). Las condiciones de datos de salida, fondo y premios para integración ordinaria se cumplen alrededor del punto marcado en todos salvo $\eta N$ índices con fallo $\le C\exp(-d\log n/\log\log n)$.

La frecuencia es para cada parámetro fijado y para el exterior exacto. Se precisó en [319] que se comparten los relojes del prefijo y del sufijo fuera de la losa corta.
## 14 de diciembre de 2026 · Referencia común para dos exteriores

[320](avances/320_dos_exteriores_y_una_muestra_de_referencia.md) en revisión. La reunión se fija con probabilidad $p_c$ antes de elegir la duración de la losa media. El fondo se exige sobre toda la referencia. Después del segundo sorteo sólo podrán usarse sus consecuencias sobre los conectores.
## 14 de diciembre de 2026 · Comparación bilateral bajo reemplazo verificada

[319](avances/319_sustitucion_en_una_celda_y_dos_inserciones.md) y [dictamen favorable](avances/revision_319.md). El máximo entre las dos caras de la losa media cambia a lo sumo $3\varepsilon_0$ bajo las pruebas locales (1)–(2) y las hipótesis de §4, incluso con las inserciones vecinas.

Se precisó el redondeo de los centros en [320]. El empalme exacto de efectos de dos palabras aún requiere demostrar que todos los ganadores pasan por los centros prescritos.
## 14 de diciembre de 2026 · Referencia verificada y empalme de incrementos

[320](avances/320_dos_exteriores_y_una_muestra_de_referencia.md) y [dictamen favorable](avances/revision_320.md). La muestra de referencia da, con probabilidad condicional $\ge p_c/2$ dados los dos exteriores, las hipótesis de [319, §4] y los controles de los conectores con centros redondeados.

[321](avances/321_las_dos_hileras_y_la_identidad_de_contactos.md) en revisión. Se propone igualdad exacta de los dos pesos de contacto tras renovar la hija elegida, al intercambiar el tramo comprendido entre dos marcas comunes trasladando con él la palabra de inserciones.
## 14 de diciembre de 2026 · Cola de masa y fallo de la hija marcada

[322](avances/322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) en revisión. El evento de masa excesiva paga su propia probabilidad en el traslado por niveles, dando una cota en $e^{-dt^{1/3}}$. Para trasladar el fallo de la hija se preserva el orden de cada lista de cobros, con error de extensión $j_p/(MB)$ y desplazamiento $\le1/(M^2 R)$.
## 14 de diciembre de 2026 · Empalme verificado y comparación con parada

[321](avances/321_las_dos_hileras_y_la_identidad_de_contactos.md) y [dictamen favorable](avances/revision_321.md). Empalme exacto con probabilidad condicional positiva uniforme en el sorteo ordinario. Tras sustituciones comunes admisibles en la hija que contenía la separación, se conserva la igualdad de $I$ y $B_{0n}$ para los destinos correspondientes.

El dictamen confirma el doble intercambio de tramos y ajusta los cuantificadores y el radio. [323](avances/323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) en revisión junto con [322]. La martingala recorre niveles adaptativos integrando el próximo indicador de éxito. Así se propone la primera cota de [305, (1)] con error $C e^{-d N^{1/5}}$.
## 14 de diciembre de 2026 · Masa verificada y nueva forma de omitir una losa

[322](avances/322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) y [dictamen favorable](avances/revision_322.md). Se controlan la cola de masa de la celda marcada por $C e^{-dt^{1/3}}$ y el fallo integrado de una hija con madre de masa $\ge b_0$ por $C_{h,b_0}q^h$ para cada $h>0$.

Se precisó el radio común en [323]. Para la segunda cota de [305] se va a restar la deriva de la losa al omitirla y a localizar los orígenes en dos entradas de equilibrio. Esto evitaría un costo dependiente del tamaño de M al unir en los conos físicos.
## 14 de diciembre de 2026 · Primera cota de comparación verificada

[323](avances/323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) y [dictamen favorable](avances/revision_323.md). La comparación de masas entre $n,n'$ y la desviación en primera norma de la esperanza condicional de $Z_*$ en la celda inicial cuestan $C\exp(-d(\log n)^{1/5})$.

[324](avances/324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md) en revisión. La sustitución por una entrada artificial a la que se suma la deriva de la losa omitida controla el test de alturas en toda lista, localizando orígenes en ambos equilibrios antes del traslado por niveles. Se propone la segunda cota de [305, (1)] sin relación entre tamaños.
## 15 de diciembre de 2026 · Verificadas las dos hipótesis de la comparación

[324](avances/324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md) y [dictamen favorable](avances/revision_324.md). Se verifica la segunda línea de [305, (1)] con $C\exp(-d(\log n)^{1/5})$ para pruebas de listas finitas de cualquier cardinal, incluso sin relación entre $M$ y $n$. Junto con [323] se satisfacen ambas hipótesis de [305].

Se incorporó el promedio sobre traslaciones para alturas enteras y deriva real. La cadena [305], [285], [291]–[292] da la conclusión de B. Se prepara una versión cuantitativa de la curvatura y el enunciado de conjunto. En paralelo se cotejan las cadenas de contactos y de curvatura.
## 15 de diciembre de 2026 · Tasas en los dos parámetros y curvatura hasta radio cero

[325](avances/325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) en revisión. Para el perfil y la cola de los radios se propone un costo $C\exp[-d(l^{1/5}+\min(l,H_M))]$ con $H_M=\log M/\log\log M$ y $l$ el logaritmo del tamaño o del inverso del radio. El máximo de los exponentes se obtiene entre el contacto y el puente de corriente recalculado con [286]. La suma da $V_M''=2/|p|^3+O(e^{-dH_M})$ y una tasa en el reloj para todo $K$ grande.
## 15 de diciembre de 2026 · Teorema para el eje y empalme condicionado

[326](avances/326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) en revisión. Se especifican los campos de [58], [59] y [209] en un mismo acoplamiento y con los centros nominales, incluyendo las dos familias $T/\log T$ y $T/\log\log T$. Se cotejaron 74 y 76 en la versión actual. La parte interior queda condicionada a la hipótesis explícita de §4, por el alcance del dictamen de densidad fija.
## 15 de diciembre de 2026 · Curvatura puntual y normalización verificadas

[325](avances/325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) y [dictamen favorable](avances/revision_325.md). Se demuestra curvatura clásica $V_M''(p)=2/|p|^3+O(e^{-dH_M})$ con $H_M=\log M/\log\log M$, $\chi=2\mathfrak m_\infty/c\sim1/c$ y $B_{p_M}(K)/K^{1/3}=1+O(K^{-2/3}+e^{-dH_M})$ para $M,K$ grandes sin restricción. El módulo en (3) es sumable incluso a $M$ fijo.

La [segunda revisión de la cadena de curvatura](avances/revision_cadena_curvatura.md) acepta la implicación desde [305, (1)] con sus insumos. Coteja también las versiones actuales de 06 y 74. El equivalente del reloj permite ya la normalización de [291] para cualquier sucesión por [292, §1]. [326] en revisión reúne la formulación completa.
## 15 de diciembre de 2026 · Segunda lectura del transporte de contacto

La [revisión transversal de contactos](avances/revision_cadena_contacto.md) acepta la cadena de [306]–[323]. En [326] se precisaron las inclusiones temporales de 01 y los vértices exteriores de la malla. En curso el cotejo transversal de la identificación del paisaje en unidades adaptadas y el de los certificados de A.
## 15 de diciembre de 2026 · Límite del eje verificado para todas las sucesiones

[326](avances/326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) y [dictamen favorable](avances/revision_326.md). TW GUE con centro $k g(T/k)$ y escala $\sqrt T\,k^{-1/6}$, campo conjunto de perfiles, visitas y cortes físicos con escalas usuales para **toda** sucesión determinista $k,T/k\to\infty$. El empalme para semilla con $\limsup (k-1)/T<1$ es condicional en el interior.

[326, (1)–(7)] se obtiene con los insumos auditados de esta línea. El cierre de B no impone el grado, ni aplica el teorema de OSBD interior al acercarse al eje. El alcance de las hipótesis de la otra auditoría se conserva en (8). Quedan el cotejo transversal de identificación y la integración del tomo XIII. Se retoma A con las obligaciones a distancia mayor que uno.
## 15 de diciembre de 2026 · De la palabra corta a una losa de duración lineal

[327](avances/327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md) en revisión. El reemplazo de cuatro filas durante $L$ unidades no conserva todo el estado. Mantiene las desigualdades de los dos destinos permitiendo bajar las alturas a la derecha y subir la altura de referencia. La palabra cuesta $e^{C L}$. El crecimiento excesivo de las filas se propone excluir con costo $C e^{-dL}$ en la medida de candidatos por rectas de precio auxiliar fijo. Esto daría $\int D\le CM^{-\alpha}$ para algún $\alpha>0$. Se compactó el estado operativo sin borrar el detalle de los mapas y del registro.
## 15 de diciembre de 2026 · Tomo XIII integrado y verificado

[Tomo XIII](avances/manuscrito_empalme.pdf), con [fuente Markdown](avances/manuscrito_empalme.md) y [TeX](avances/manuscrito_empalme.tex). [Revisión independiente favorable](avances/revision_tomo_empalme.md) con las precisiones de portada ya incluidas. Once capítulos [316]–[326], 42 páginas, 118 fórmulas separadas, 1327 en línea y 347 referencias. En [327] se reparó un delimitador. En A se examina concentración bilateral explícita del máximo afín con costo independiente de la inclinación negativa para calcular con confianza y tiempo polinómicos.
## 15 de diciembre de 2026 · Dictámenes transversales favorables y mejora de contacto

[327](avances/327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md) y [dictamen favorable](avances/revision_327.md). Con dos destinos deterministas de [276] y $M=c^{-1/2}$ se obtiene $\int D\le C M^{-\alpha}$ para algún $\alpha>0$ por recambio de cuatro filas durante un tiempo de orden del corte.

La [auditoría de identificación](avances/revision_cadena_identificacion.md) verifica [286]–[290] como insumo de [307]. La [auditoría de aproximantes](avances/revision_cadena_aproximantes.md) confirma el alcance de la solución algorítmica de A y documenta el número de estados prohibitivo de la malla determinista. [328](avances/328_tasas_de_potencia_para_las_escalas_fisicas.md) en revisión propone propagar [327] a tasas en los equivalentes de las escalas físicas. Se empezó a estudiar un procedimiento de costo polinómico con garantía de confianza para A.
## 15 de diciembre de 2026 · Mejora de potencia verificada

[328](avances/328_tasas_de_potencia_para_las_escalas_fisicas.md) y [dictamen favorable](avances/revision_328.md). Los equivalentes de [325, (9)] tienen error relativo $O(c^{\delta/2})$ y $B_{p_M}(K)/K^{1/3}=1+O(K^{-2/3}+M^{-\delta})$, con $\delta=\alpha/2000>0$. La ley límite del campo sigue sin tasa de potencia probada.

[329](avances/329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md) de A en revisión. Se propone concentración en los dos signos para $W_t(r)$ con constantes explícitas uniformes en todo semieje izquierdo. La comparación con una copia del plano de más edad da una cota de actividad sin insumo de equilibrio. Se proyecta un algoritmo aleatorio con confianza prefijada sobre una malla de precios y corte ajustable de filas.
## 15 de diciembre de 2026 · Sesgo y concentración verificados

[329](avances/329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md) y [dictamen favorable](avances/revision_329.md). Se controlan $m_r(t)=\mathbb E W_t(r)$ y sus colas con constantes explícitas $L=5+r^+$, $U=3+r^+$. En particular $m_r(t)\le tv(r)\le(\sqrt{m_r(t)}+\sqrt{L\log(t+2)})^2$ para todo $t>0$.

[330](avances/330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md) en revisión. Una lista truncada de la semilla y una malla de precios dan intervalos de confianza simultáneos de forma y apoyos. Se propone reducir el costo en filas a $16t/A$ salvo redondeo en el cálculo en $[A,4A]$. La anchura tiene orden $A^{-q}$ en forma y $A^{-3/4-q/2}$ en el apoyo central.
## 15 de diciembre de 2026 · Una única muestra para todas las direcciones de una banda

[330](avances/330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md) y [dictamen favorable](avances/revision_330.md). Una losa de tiempo $t$ en $d$ filas permite intervalos de confianza simultáneos de forma y apoyo en $[A,4A]$ con la unión de [330, §1]. Para cada $q$ fijo, los anchos de §4 son $O_q(A^{-q})$ en forma y $O_q(A^{-3/4-q/2})$ en apoyo a $\ell=2A$ en el acierto. Para fallo objetivo $2^{-b_0}$ el costo medio en marcas es $O_q(A^{4q+3}(b_0+\log A)^2)$.

En desarrollo [forma_afin.py](avances/forma_afin.py) y [lista_afin.c](avances/lista_afin.c) para la lista inversa a bits finitos. El programa aún debe superar la comprobación y la auditoría.
## 15 de diciembre de 2026 · Muestreo con cinta finita y comprobaciones

[331](avances/331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md) en revisión. Se estimó la variación total de la tabla de Poisson y se contrastaron las implementaciones con todas las 27549 palabras hasta los cortes elegidos. Para $\ell=64$ se guardó [una lista](avances/muestra_afin_64.json) con 1073735467 marcas y se repitió su inversión. El intervalo $[78.489671683445,80]$ no distingue el coeficiente siguiente. El riesgo de fallo conjunto $\le2^{-12}$ está sujeto a la hipótesis de bits uniformes independientes.
## 15 de diciembre de 2026 · Costo de invertir la forma sin logaritmo del tiempo físico

[332](avances/332_el_sesgo_afin_depende_del_numero_efectivo_de_filas.md) en revisión. Se propone la comparación con el precio mitad dentro de la suma exponencial, que cambia $\log(t+2)$ por $\log(16(1+t/s^2))$ para $s\le-1$. El criterio observable de §2 permite limitar los precios sin fijar un umbral asintótico. Con $K,\ell\to\infty$ en cualquier relación, se proponen intervalos finitos y puntos medios con errores de centro que se anulan en todas las normas fijas.

Para reducir el costo de simulación se estudia otra vía sin garantía numérica a tamaño fijo. Se medirán tres semillas con el mismo destino y los dos centros de [326, (4)]. La idea es limitar los relojes a una faja en torno de la característica mediante [286]–[287].
## 15 de diciembre de 2026 · Programa de inversión de forma revisado

[331](avances/331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md) y [dictamen favorable](avances/revision_331.md). Programa a través de `forma_afin.py` a bits finitos para [330]. Bajo bits independientes uniformes se cubren los dos intervalos con riesgo $\le2^{-b_0}$, incluido el recorte y los pisos de la tabla de Poisson. Costo polinómico en la magnitud de $A$, el presupuesto logarítmico $b_0$ y el tamaño binario de la entrada para $q$ fijo y paso prescrito.

Se precisó que el costo depende del número de precios si el paso se elige libremente. [332] en revisión, con correcciones para asegurar el recorte de todos los apoyos aun en el fallo.
## 15 de diciembre de 2026 · Franja de ancho transversal

[333](avances/333_restriccion_a_una_franja_de_ancho_transversal_con_momentos.md) en revisión. La franja de ancho $(D+u)m^{2/3}$ en filas contiene a todos los óptimos y casi óptimos de un compacto salvo probabilidad propuesta $C_Nu^{-N}$. Para acotar los déficits con piso aun con $u=1$ se usan puentes de visitas concatenados a una escala diádica elegida con los relojes. Esta cota permitirá procesar una superficie de orden $\ell m^{5/3}u$ para estimar los centros, sin recorrer el rectángulo completo.
## 15 de diciembre de 2026 · Sesgo por dos precios con cobertura simultánea

[332](avances/332_el_sesgo_afin_depende_del_numero_efectivo_de_filas.md) y [dictamen favorable](avances/revision_332.md). Con dos precios se obtiene un sesgo a $s\le-1$ de orden $\sqrt{tD}+D$ con $D=\log(16(1+t/s^2))$. Para cualesquiera $K,\ell\to\infty$ se dan intervalos con riesgo $2^{-j^2}$ y puntos medios con errores de centro en el campo $O_{L^r}(j^{-1/2})$, $j=\lceil\log_2 K\rceil$. El costo máximo de la receta es $O(\ell K^{8/3}j^8)$ marcas.

La inversión de esta nota modifica la de [331]. El programa de [331] no contiene todavía esa segunda inversión. [333] en revisión.
## 15 de diciembre de 2026 · Tres semillas y niveles aleatorios de anchura

[334](avances/334_tres_semillas_y_bandas_aleatorias_para_los_dos_centros.md) en revisión. La simetría de los dos extremos elimina el sesgo principal de la pendiente y la combinación de $m,8m$ hace lo propio en el valor. Se propone una estimación con ventanas anidadas y un nivel máximo elegido con probabilidad de cola $4^{-k}$. El trabajo medio en letras de la muestra sería $O(\ell m^{5/3})$, comparado con $O(\ell m^2)$ para el rectángulo completo. La validez es asintótica y no otorga el intervalo efectivo de [332].
## 15 de diciembre de 2026 · Recorte de trayectorias y premios verificado

[333](avances/333_restriccion_a_una_franja_de_ancho_transversal_con_momentos.md) y [dictamen favorable](avances/revision_333.md). Una franja de $(D+u)m^{2/3}$ filas a cada lado de la característica conserva todos los óptimos y casi óptimos de un compacto salvo probabilidad $C_Nu^{-N}$. El costo de restringir los premios con piso en la unidad $\sqrt\ell\,m^{1/3}$ es $O_{L^r}(u^{-N})$ para todo $r,N$ fijos, simultáneamente en perfiles y visitas.

Se precisaron las convenciones de inclusión de puntas al comparar visitas y perfiles. [334] en revisión. En desarrollo el programa para las dos recetas de centros.
## 15 de diciembre de 2026 · Cálculo por tres semillas verificado

[334](avances/334_tres_semillas_y_bandas_aleatorias_para_los_dos_centros.md) y [dictamen favorable](avances/revision_334.md). Tres semillas y una combinación de dos tamaños dan errores $o(\sqrt\ell\, m^{-2/3})$, $o(\ell^{-1/2}m^{-1/3})$ para las dos medias. La aleatorización del ancho conserva las esperanzas en el modelo ideal y los órdenes con bits finitos. Para $m=\lceil K\rceil$ y $R_K\to\infty$ copias, el costo esperado de centros suficientes para [326] es $O(\ell K^{5/3}R_K)$ letras. Sin garantía de intervalo finito.

Al aplicar el criterio de [332] a la [lista de 331](avances/muestra_afin_64.json) falla la separación estricta en la dirección central. El procedimiento devuelve la banda elemental en ese punto. Se desarrolla una protección por convexidad y una cota directa de semilla para tres argumentos fijados de antemano.
## 15 de diciembre de 2026 · Dos cotas cuando no se certifica la pendiente extrema

[335](avances/335_dos_cotas_de_respaldo_y_programas_para_los_centros.md) en revisión. [Programa](avances/centros_eje.py) y [comprobaciones](avances/verificar_centros_eje.py) de [332], [334] y las dos nuevas cotas propuestas. Se resolvió el caso en que no se puede separar el extremo de la malla usando convexidad y, para tres argumentos prefijados, se interpolan los premios en un número no entero de avances. Pasaron 66969 palabras con dos cortes y 8750 comparaciones de envolventes. Los cálculos retrospectivos en la muestra de [331] siguen sin distinguir el siguiente término de la forma.
## 15 de diciembre de 2026 · Inversión, bandas y costos verificados

[335](avances/335_dos_cotas_de_respaldo_y_programas_para_los_centros.md) y [dictamen favorable](avances/revision_335.md). En `centros_eje.py` se implementaron [332] y [334] con dos refuerzos para [332]. (1) usa convexidad para la banda continua y (2) interpola premios para una terna fijada de antemano.

Los controles fueron 66969 pares de palabra y partición, correspondientes a 4681 palabras distintas. La [salida del programa](avances/centros_eje.py) da puntos medios racionales además de intervalos decimales.

Consulta de sólo lectura en la línea interior el 15 de diciembre, [estado](../ESTADO_ACTUAL.md) 9eca4c2e5a9c6b50 §§1–5, [dictamen](../avances/auditoria_kpz/DICTAMEN.md) 1e71ae3140f12e54, fallo por enunciado, y [objeciones](../avances/auditoria_kpz/OBJECIONES.md) cfb97f14a2da6192, O78–O82. El ensamblado de [326, §4] sigue con el examen integral pendiente. En particular [285, §2] controla ambos sentidos de la variación de la duración antes de invertir. [286, §2] requiere el techo de la escala cambiada cuando ésta supera la original. No se usó la inferencia de O81. Tampoco se conservan alturas arbitrarias en [327]. No se traslada ningún resultado adicional.

Para A, [141, (1)] ya paga $O_\epsilon(\ell^{-5/2+\epsilon})$ en cada pareja a distancia al menos dos con requisitos fijos locales. Aislar la distancia dos serviría para el coeficiente pero no mejora por sí solo la potencia de la suma. Se trabaja primero en el término de duración de [156, (7)] mediante un segundo cambio de perfil en la cara opuesta.
## 15 de diciembre de 2026 · Primer armado del tomo XIV y vía de doble inversión

El [tomo XIV](avances/manuscrito_calculo.pdf) de [327]–[335] compiló sin alertas, con 34 páginas, 120 fórmulas separadas y 197 referencias verificadas en prosa. Integración en revisión. En A, se comparará una duración normalizada con la pérdida binaria de penalizar ciertos cortes de la cola canónica. Al invertir por la cara derecha se necesita que la elección del último cruce siga siendo común en los tubos de [125].
## 15 de diciembre de 2026 · Cambio de cara para la duración

[336](avances/336_invertir_la_duracion_por_la_otra_cara_del_corte.md) en revisión. Se propone representar un indicador de duración por una pérdida binaria en la cara derecha. La simetría de la diferencia mixta permite invertir esa cara con otro paso. A $H\asymp\ell$, $m\asymp\ell^{4/5}$, $d=\ell^{2/3}$, el costo normalizado de duración de [156, (7)] pasaría de $O_\epsilon(\ell^{-5/6+\epsilon})$ a $O_\epsilon(\ell^{-17/18+\epsilon})$. Esto aún deja activos en [253] los precios de la malla y de la calibración grande.

Tomo XIV recompilado con dos enlaces de portada reparados y las precisiones de alcance de [327], [332], [333] y [334].
## 15 de diciembre de 2026 · Tomo XIV verificado y refinamiento de los pesos de malla

[Tomo XIV](avances/manuscrito_calculo.pdf), [dictamen favorable](avances/revision_tomo_calculo.md). Incorporadas las precisiones y los enlaces corregidos. Los símbolos afectados en la extracción de texto se ven bien en el PDF. Los cuatro programas de prueba de las notas de cálculo permanecen en sus versiones citadas.

Se ensaya una mejora del término $T_H$ de [156] que usa la forma de diferencia segunda de la parte lineal de los pesos binomiales de [125]. Se interpola una malla gruesa en los nodos finos y se reservaría el cálculo fino para la vecindad de las brechas pequeñas. Para contar esas brechas se buscan testigos RSK dentro de franjas deterministas disjuntas cerca de salidas a tiempos separados. Es un argumento en desarrollo.
## 15 de diciembre de 2026 · Brechas en ventanas separadas

[337](avances/337_contar_brechas_pequenas_en_tiempos_separados.md) en revisión. Se propone una cuenta simultánea de nodos malos a paso temporal $D^2$, con fracción a lo sumo $\ell^\epsilon D/s_m$ en ventanas de ancho $w_H$. Para ello se prueban las brechas de Greene en bandas inclinadas deterministas, con radios fijados por las distancias entre tiempos. Próxima aplicación a las diferencias segundas de [125] entre mallas de paso doble.
## 15 de diciembre de 2026 · Segunda inversión de la duración verificada

[336](avances/336_invertir_la_duracion_por_la_otra_cara_del_corte.md) y [dictamen favorable](avances/revision_336.md). [156, (7)] admite una segunda inversión con una penalización binaria por la duración en la cola canónica. Para $H\asymp\ell,m\asymp\ell^{4/5},d=\ell^{2/3}$ en [336, §6] se gana $1/9$ en ese término.

[338](avances/338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) en revisión junto a [337]. Se propone reducir el término de primera potencia de $T_d$ al comparar mallas de paso doble y controlar por momentos sólo el resto con soporte en las celdas de brecha pequeña.
## 15 de diciembre de 2026 · Cuenta de brechas verificada

[337](avances/337_contar_brechas_pequenas_en_tiempos_separados.md) y [dictamen favorable](avances/revision_337.md). Para una malla a paso temporal $D^2$ se acota simultáneamente la cantidad de nodos malos en cada ventana de ancho $w_H$ por $C_\epsilon\ell^\epsilon (w_H/D^2)(D/s_m)$. Se usan las distancias entre los tiempos para separar los ensayos de Greene.
## 15 de diciembre de 2026 · Interpolación de la primera línea verificada

[338](avances/338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) y [dictamen favorable](avances/revision_338.md). Con los márgenes de [338, §1] se gana el factor $\sqrt{d/s_m}+T_d$ en [152, (3)] y en la suma simple de [156, §2], por interpolación y control de las diferencias segundas.

[339](avances/339_errores_de_punta_con_un_test_exterior_separado.md) en revisión. Se retiran $m$ filas adicionales de la raíz reducida cuando $m^3\ge H\ell^\omega$ y se conserva la activación del test en las omisiones de punta. En $H\asymp\sqrt\ell$, $m\asymp H$ desaparece la pérdida crítica del término $T_d q_H/H$.
## 15 de diciembre de 2026 · Retardo de ambos lados verificado

[339](avances/339_errores_de_punta_con_un_test_exterior_separado.md) y [dictamen favorable](avances/revision_339.md). Al retirar $m$ filas adicionales a la derecha del grupo se conserva el soporte del test en las omisiones de las dos puntas. [339, (3)] da margen para $\Gamma=1/3$ cerca de $H\asymp\sqrt\ell$, $m\asymp H$.

[340](avances/340_calibracion_y_grupos_separados_hasta_altura_cubica.md) en revisión. Con el centro físico de [115] se propone llevar [128, (1)], [155, (1)] y [248, (1)] hasta $H\le\ell^3$. Para la calibración se trabaja directamente en la raíz de [265] y se suman los incrementos de corte de [22, (8)] desde altura $\asymp\ell^5$. Quedan aparte las diferencias con dos omisiones protegidas.
## 15 de diciembre de 2026 · Anticoncentración con dos premios exteriores

Problema nuevo al ampliar [252]. Si el déficit libre recuperado de las dos cadenas es $b_*\gtrsim\sqrt\ell$, cubrir simplemente con celdas de ancho $b_*^2$ y volver a subdividir hasta $\ell$ pierde factores $b_*^2/\ell$ en cada lista de [01]. En cambio se propone remuestrear tres bandas de altura $r\ll h$ que satisfaga $s_r\gg b_*$. Dos deben admitir una omisión a déficit local pequeño. En la tercera debe haber un casi empate entre el máximo con precios en ambos extremos y una referencia independiente de la banda. Para ello se busca una cota $K/s_r$ por la desintegración de [119] con extremo de salida fijo, recurriendo a [02, §2] para reducir las salidas posibles y a una lista de cruces exactos de canónicas en el tramo que queda fijo. Esta vía todavía no es una prueba.
## 15 de diciembre de 2026 · Calibración en una raíz única verificada

[340](avances/340_calibracion_y_grupos_separados_hasta_altura_cubica.md) y [dictamen favorable](avances/revision_340.md). En la raíz de $\lceil\ell^{120}\rceil$ filas se calibra $v$ con el promedio de costos de bloques diádicos de $\ell^{1+c_2}\le R\le\ell^3$ a precio $C_\epsilon\ell^\epsilon/(\ell s_R)$. La cota de [248] se extiende a $H\le\ell^3$, $m\le H/4$ y $B=o(s_M)$, con (5) bajo el margen adicional en $d$.

[341](avances/341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) en revisión. Para una franja de altura $n$ con extremos en celdas de largo $O(w_n)$ se estima en primera media el número de valores distintos del corte canónico marcado en una frontera interior. También se estima la probabilidad de que alguna cadena de déficit $\le b$ entre esas celdas omita una fila prescrita.
## 15 de diciembre de 2026 · Qué relojes conserva el reparto RSK

No basta fijar la primera línea fuera de las tres celdas de [119] en una lectura invertida para conservar los relojes de la cola física. La inversión [124, (1)] lee un ínfimo sobre tiempos futuros del registro. Para evitar esa inferencia se propone variar la primera línea en una frontera interior, al mayor radio en que la brecha duplicada mantenga fijos los relojes requeridos. La probabilidad del fallo al doble del radio se cobrará en la imagen mediante [130, (1)] y un recorte de [341] que sólo toca el lado de entrada. Se busca conservar también el cruce óptimo mediante [336, §2].
## 15 de diciembre de 2026 · Testigos con extremos variables verificados

[341](avances/341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) y [dictamen favorable](avances/revision_341.md). Entre extremos en dos celdas de tamaño $O(w_n)$ la lista filtrada de cruces canónicos exactos en una frontera interior tiene media polilogarítmica. La existencia de alguna cadena de déficit $\le b$ que omita una fila interior prescrita cuesta $C_\epsilon\ell^{-1+\epsilon}(1+b)^4$ para $1\le b\le\ell^{1/4}$.

[342](avances/342_anticoncentracion_de_una_entrada_arbitraria_con_un_nivel_en_la_cola.md) en revisión. Se propone una cota de anticoncentración para una entrada arbitraria y extremo fijo cuyo nivel lee la cola física y su corte. El criterio usa un aumento unilateral, [124, §2] y la brecha en el siguiente radio cobrada en la imagen. Para esa formulación basta el recorte unilateral de [341, §3], pues el valor del corte de la cola se conserva directamente.
## 15 de diciembre de 2026 · Dos premios en un intervalo libre

[343](avances/343_anticoncentracion_del_libre_con_premios_en_los_dos_extremos.md) en revisión junto con [342]. Para una salida que contacta un flanco de destino fijo se escribe el máximo como el del flanco más una corrección que sólo lee el cruce de la cola y sus relojes. Si no hay contacto se recorta el borde tras ampliar el suceso a tres caminos ordenados. La estimación buscada para un intervalo de ancho $2b$ es $C_\epsilon\ell^\epsilon(1+b)/s_n$ uniforme en los dos premios deterministas.
## 15 de diciembre de 2026 · Dos omisiones y un casi empate a la misma escala

[344](avances/344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) en revisión. Se ensaya una cota de esquina para $H\le\ell^{2+2\rho/3-\eta}$ en la raíz alta de [340]. Para $h=j-i\ge r\ell^\gamma$, $r=\lceil\ell^\rho\rceil$, se recuperaría el costo $C_\epsilon\ell^{-2+\epsilon}/s_h$ de [252], mediante [341] en las bandas de omisión y [343] en la central, completando los relojes fuera de una franja inclinada. Para $h$ menor se usa la cuenta de ventanas de ancho $\lambda$ a un déficit mayor.
## 15 de diciembre de 2026 · Anticoncentración con dos premios verificada

[342](avances/342_anticoncentracion_de_una_entrada_arbitraria_con_un_nivel_en_la_cola.md) y [dictamen favorable](avances/revision_342.md). El máximo a destino fijo y entrada con premio admite anticoncentración en escala $s_n$ incluso frente a un nivel que lee la cola y su último cruce. Se usa en la ley original, sin condicionar en los relojes físicos de la cola. [343](avances/343_anticoncentracion_del_libre_con_premios_en_los_dos_extremos.md) y [dictamen favorable](avances/revision_343.md). Entre celdas deterministas de ancho $O(w_n)$ y separación $n\lambda+O_{\log}(w_n)$ el máximo libre con premios escalonados independientes del interior en ambos extremos cae en un intervalo fijado de ancho $2b$ con probabilidad $\le C_\epsilon\ell^\epsilon(1+b)/s_n$, uniforme en ambos premios.

El cálculo preliminar del programa [balance_345.py](avances/balance_345.py) da $\Gamma=40/111$ como nuevo extremo de la optimización de [253]. Queda escribir el enlace de las estimaciones, incluida [344], con sus respectivos márgenes.
## 15 de diciembre de 2026 · Precio de dos omisiones a escala de potencia verificado

[344](avances/344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) y [dictamen favorable](avances/revision_344.md). Para $H\le\ell^{2+2\rho/3-\eta}$ y $h=j-i\ge\lceil\ell^\rho\rceil\ell^\gamma$ se conserva $C_\epsilon\ell^{-2+\epsilon}/s_h$ en primera media de la interacción de dos visitas ante imposiciones exteriores deterministas, gracias a tres bandas y [343].

[345](avances/345_tres_correcciones_con_resto_de_orden_487_sobre_222.md) y [balance_345.py](avances/balance_345.py) en revisión. La sustitución en [253] daría $|g-g_3|=O_\epsilon(\ell^{-487/222+\epsilon})$, con grado $\nu<299/74$ y $a<299/373$ para esos centros. El precio activo es la primera potencia del test de [155] en $H\asymp\ell$.
## 15 de diciembre de 2026 · Ordenar las ventanas de brecha y borrar las posteriores

Siguiente vía a partir de [343]. Para los momentos de [337] se asignaría a cada salida un radio según la distancia **sólo a la anterior**. En su raíz auxiliar se borran los tubos posteriores. Con ello la existencia de las dos testigos de déficit pequeño se conserva, pues no usan las marcas borradas y el máximo sólo puede bajar. La estimación de cada salida debe combinar el ensayo de [337, §2] cerca del punto final con la anticoncentración [343] en una banda anterior, manteniendo ambos factores al integrar en orden inverso. Se busca sustituir $\sqrt{d/s_m}$ por $d/s_m$ en [338].
## 15 de diciembre de 2026 · Resto 487/222 auditado

[345](avances/345_tres_correcciones_con_resto_de_orden_487_sobre_222.md) y [dictamen favorable](avances/revision_345.md). Para todo $\epsilon>0$ se prueba $g-g_3=O_\epsilon(\ell^{-487/222+\epsilon})$ y el mismo orden para $T$ de [265]. Con $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$ se obtiene TW GUE y campo en las dos cartas para $\nu<299/74$ y en particular $a<299/373$ fijo. La igualdad queda abierta.

[346](avances/346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) en revisión. Se propone la estimación en todos los momentos de la cuenta de nodos de brecha pequeña, ahora a precio $1+N(D/s_m)^2$ y con pérdida arbitraria al sumar en los tiempos. El cálculo usa [343] y configuraciones que borran las regiones asociadas a los tiempos posteriores.
## 15 de diciembre de 2026 · Integración inicial del tomo XV

[Cancelación](avances/manuscrito_cancelacion.pdf), [fuente Markdown](avances/manuscrito_cancelacion.md) y [TeX](avances/manuscrito_cancelacion.tex). Incluye [336]–[345] en 37 páginas, diez capítulos. Compilación y repetición con verificación satisfactoria. Se revisaron la portada, la navegación, el índice, la tabla racional y las conclusiones de [345]. Revisión independiente de integración en curso.
## 15 de diciembre de 2026 · Techo interior ante un test exterior

[347](avances/347_tres_potencias_de_la_disjuncion_sin_leer_los_exteriores.md) en revisión. Se obtiene como candidato $\Pr(\mathcal P\cap Y)\le C_\epsilon\ell^\epsilon(d/s_r)^3\Pr(Y)+O_A(\ell^{-A})$ cuando el test es exterior a las dos franjas de altura $r$. El techo de [130] se impone a un solo camino a entrada intermedia y salida móvil. Se propone usar esta cota en los fallos de los radios de pivote que producían $\sqrt P$ en [249].
## 15 de diciembre de 2026 · Revisión de las brechas y del tomo XV

[346](avances/346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) y [dictamen favorable](avances/revision_346.md). Para cada ventana la cuenta de nodos malos tiene precio $1+N(D/s_m)^2$ en momentos fijos. En las sumas simples seleccionadas de [338] el precio pasa a $T_d(d/s_m+T_d)$, con pérdidas arbitrarias. La cota de cuadrados sigue siendo la anterior.

[Revisión de integración](avances/revision_tomo_cancelacion.md) favorable a la versión recompilada de [Cancelación](avances/manuscrito_cancelacion.pdf), tras precisar la portada. Se verificaron las fórmulas, los 18 máximos, el índice y los 502 enlaces internos.
## 15 de diciembre de 2026 · La probabilidad completa en el pivote

[348](avances/348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) en revisión. [348, (1)] reemplaza $\sqrt P$ por $P$ en el término $H^{-2/3}$ del residuo frente a un test exterior y absorbe las puntas con dos márgenes. [348, (7)] combina el resultado con [346]. En esta estimación no se mejora aún el precio de la duración de orden uno de [156].
## 15 de diciembre de 2026 · Revisión del precio condicional y segunda lectura de duración

[347](avances/347_tres_potencias_de_la_disjuncion_sin_leer_los_exteriores.md) y [dictamen favorable](avances/revision_347.md). Para el suceso de [130] de disjunción con salida común se conserva el precio $C_\epsilon\ell^\epsilon(d/s_r)^3\Pr(Y)$ más error arbitrario al exigir un suceso exterior a ambas franjas. No se divide por $\Pr(Y)$ en el error.

[349](avances/349_el_indicador_binario_y_la_duracion_del_prefijo.md) en revisión. La penalización binaria de [336] también permite ensayar la duración del prefijo usando el último cruce original con malla derecha reflejada. Se propone reemplazar $T'_e q_H H^{-1/3}$ en [336, (6)] por $T'_e q_H H^{-2/3}+q_H H^{-1/3}/s_H$. En [348, §§1,3,5] se precisaron los enteros deterministas, la disyunción de lados y la condición de selección a sugerencia de auditoría.
## 15 de diciembre de 2026 · Revisión del pivote y nuevo candidato de tres correcciones

[348](avances/348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) y [dictamen favorable](avances/revision_348.md). En la media del costo centrado sin el término de duración, con test exterior de módulo uno y dos márgenes de potencia, se tiene el precio $C_\epsilon\ell^\epsilon q_H(P H^{-2/3}+1/s_H)$ donde $P$ es la probabilidad de soporte. (7) da la aplicación a $H\le\ell$ con $m^3/H$ de potencia positiva.

[350](avances/350_tres_correcciones_hasta_orden_227_sobre_102.md) y [verificación racional](avances/balance_350.py) en revisión. La potencia candidata en el resto es $227/102$, con $a<139/173$ fijo para los centros explícitos. El caso $x=0$ decide la desigualdad entre los nodos malos y la primera línea de [350, (3)].
## 15 de diciembre de 2026 · Duración en el prefijo y auditoría de las esquinas

[349](avances/349_el_indicador_binario_y_la_duracion_del_prefijo.md) y [dictamen favorable](avances/revision_349.md). En [336, (6)] se mejora el precio de duración por detección del primer encuentro de los prefijos, respetando el último cruce en el orden original. La cota completa en [349, (1)] da potencia $-7/6$ en el ejemplo de §3.

La auditoría de [350] detectó que el precio fijo de la esquina corta con $\iota=1/50$ de [345] excedía la meta por $79/5100$ en $x=-3/4$. Se corrigió en §2 usando $\iota=1/100$, admisible en [252, (2)], con margen $23/5100$. [balance_350.py](avances/balance_350.py) incorpora ya los dos costos fijos, la altura de [344] y el precio de las hojas. El dictamen global sigue pendiente.
## 15 de diciembre de 2026 · Nuevo examen interior y una vía hacia tasas en todas las longitudes

Consulta de sólo lectura el 15 de diciembre. En `../avances/auditoria_kpz/` el [dictamen](../avances/auditoria_kpz/DICTAMEN.md), 1e71ae3140f12e54, y [cierre](../avances/auditoria_kpz/lecturas/cierre_paisaje.md), 3fe46e6572f2dcaa §§1 y 7, mantienen verificado el ensamblado interior. La lectura integral de antecedentes sigue en curso. [Estado de la otra línea](../ESTADO_ACTUAL.md), f09e0e09a54baf57 §§1–3. En [objeciones](../avances/auditoria_kpz/OBJECIONES.md), 1683802e054083ce O83–85, no se autoriza componer nacimientos, mezclar precios de traslados con distinta escala ni extrapolar la condición parabólica de corto tiempo. Se conservan las pruebas propias [323, §4] y [290, §3].

[Transporte puntual](../avances/auditoria_kpz/lecturas/transporte_puntual.md), a8d33bae0861f05e §§6–7 y 10, y [potencia](../avances/auditoria_kpz/lecturas/potencia.md), b6560cef93dbce3f §§1 y 6, permiten plantear para el eje una mejora de [328] a tasa de potencia uniforme en $n$ con $M$ arbitrario grande. Las constantes de origen son interiores. Para extender [323] falta la masa local de [N205](../avances/auditoria_kpz/lecturas/masa_local.md), 6ddede33644b2376 §6, la transferencia de frecuencia de [N201](../avances/auditoria_kpz/alternativas/continuar.md), 607b10837aba39d6 §2, y el empalme continuado allí en §§3–5. N201 tiene revisión [N211](../avances/auditoria_kpz/lecturas/continuar.md), 91194eb30717138f §§1–5. Estrategia nueva para absorber la falta de cota del gradiente negativo al renovar una región, usando sólo el gradiente positivo al comparar con las verticales. Se proyecta comparar la entrada muy inclinada con un precio truncado, para que los ensayos de [273] quepan en la región.
## 15 de diciembre de 2026 · Consulta protegida sin cambiar el punto de observación

[351](avances/351_consultas_locales_y_un_precio_auxiliar_cerca_del_eje.md) en revisión. Se propone una renovación local para las aristas de [273] con un evento exterior por punto y error $O(\exp(-\rho^\omega))$, donde $\rho$ es el radio de protección en tiempo físico y filas. [351, (3)] aplica los ensayos a otro precio para permitir $M$ arbitrariamente mayor que ese radio. Las fuentes interiores y sus versiones de sólo lectura están en §1.
## 15 de diciembre de 2026 · Verificación de la nueva potencia de la forma

[350](avances/350_tres_correcciones_hasta_orden_227_sobre_102.md) y [dictamen favorable](avances/revision_350.md). Se obtiene $g-g_3=O_\epsilon(\ell^{-227/102+\epsilon})$ y el mismo orden en el grupo $T$ de [265]. Con $g_3,\widehat b_\ell$ se admiten $\nu<139/34$ y $a<139/173$ fijo en la altura y las dos cartas del campo. Las igualdades siguen abiertas.

El dictamen cubre las 15 filas de [350, §4] y los costos de ambas esquinas en la versión corregida. [350] 8d4c35545cb0d157 y programa 239fa937704dccfe. La única fila activa de esa tabla es la de $J_0-2(1+x)/3+u$ en $x=0$.
## 15 de diciembre de 2026 · Consulta local auditada y masa de todas las celdas

[351](avances/351_consultas_locales_y_un_precio_auxiliar_cerca_del_eje.md) y [dictamen favorable](avances/revision_351.md). En [351, (1)–(3)] la masa de aristas con protección física de radio $\rho$ admite pruebas locales de relojes y de incrementos a otro precio con error $O(\exp(-\rho^\omega))$ y pérdida explícita, sin relación entre $M,\rho$.

[352](avances/352_masa_local_de_contacto_uniforme_sin_restriccion_de_volumen.md) en revisión. Se propone $C\Pr(A_*)+C\exp(-c(\log\rho)^2)$ para la integral de contacto con peso exponencial y familia de restricciones exteriores. La prueba usa un precio auxiliar para los déficits moderados y restringe la competencia de [275, §5] antes de aplicar asociación en los altos. En [351] se precisaron la independencia de los auxiliares y las dos salidas de conos de su §4.
## 15 de diciembre de 2026 · Separación en una ventana creciente

[353](avances/353_tres_filas_para_transferir_la_frecuencia_de_los_exteriores.md) en revisión. Usando [327, (2)] y la renovación de tres filas de densidad fija se propone una cota de potencia en [308, (7)], [318, (2)] y [324, (2)] uniforme en $M,n$. Se amplían las ventanas de prueba de las coronas hasta $\log n$ épocas reducidas después de la separación. Se mantiene [306, (3)] para el fallo del test interior. Fuentes con versiones e hipótesis en §1.
## 15 de diciembre de 2026 · Prolongación de los empalmes

[354](avances/354_prolongar_el_empalme_y_comparar_areas_a_tasa_de_potencia.md) en revisión. Se propone una tasa uniforme $Cn^{-e}$ en la variación total media de las etiquetas dadas las dos listas exteriores independientes, lo que implica el mismo precio para las masas y la distancia al límite. El costo de cada ruptura se estima desde el inicio mediante las listas completadas, sin condicionar en el éxito previo. En [352, §1] se distinguió la versión N200 del texto más reciente consultado.
## 15 de diciembre de 2026 · Verificación de la masa local y cambio de estrategia en el transporte

[352](avances/352_masa_local_de_contacto_uniforme_sin_restriccion_de_volumen.md) y [dictamen favorable](avances/revision_352.md). La integral del contacto con peso exponencial y restricción exterior por punto de radio físico $\rho$ es $\le C\Pr(A_*)+C e^{-d(\log\rho)^2}$. La probabilidad marcada de exceder un tope constante en alguna celda visitada de [318] es $O(\exp[-d(\log n)^2])$, uniforme en $M$ grande.

El transporte de una lista puntual en unidades reducidas, usado directamente con la actividad instantánea de [304, (2)], pierde un factor $M$ al probar el cambio de test. Se ensayará acotar en su lugar el incremento temporal de altura agregado en filas mediante el cruce de dos destinos a distintas fechas. En subintervalos se espera controlar la variación del test por la positividad de $f_i-1$.
## 15 de diciembre de 2026 · Renovación y comparación de masas revisadas

[353](avances/353_tres_filas_para_transferir_la_frecuencia_de_los_exteriores.md) y [dictamen favorable](avances/revision_353.md). Las tres cotas [308, (7)], [318, (2)] para la lista bajo su propia ley y [324, (2)] pasan a potencia inversa de $n$. [354](avances/354_prolongar_el_empalme_y_comparar_areas_a_tasa_de_potencia.md) y [dictamen favorable](avances/revision_354.md). Con listas de partida independientes se tiene $\mathbb E d_{\rm TV}(K_{j_0,n},K_{j_0,n'})+|\mathfrak m_n-\mathfrak m_\infty|\le C n^{-e}$ para $n\le n'\le2n$, algún $e>0$, sin relación entre $M,n$ grandes.

[355](avances/355_actividad_integrada_y_transporte_puntual_en_todas_las_escalas.md) en revisión. La prueba propuesta controla la actividad integrada con precio difusivo en tiempo físico. La refinación del test hasta el máximo entre una unidad y $1/(cn)$ evita pérdidas que dependan de $\log M$.
## 15 de diciembre de 2026 · Transporte puntual verificado

[355](avances/355_actividad_integrada_y_transporte_puntual_en_todas_las_escalas.md) y [dictamen favorable](avances/revision_355.md). La actividad integrada en $1\le\tau\le C M^2$ tiene segunda norma $\le C_{\epsilon}|A|^{1/2+\epsilon}\sqrt\tau$. El transporte [355, (2)] vale para listas deterministas sin pérdida creciente en $M$.

En [355, §2] se precisó la filtración del cálculo en dos épocas. [356](avances/356_tasa_de_potencia_para_el_perfil_y_la_varianza.md) en revisión. Se agrupan los argumentos de la comparación gaussiana en la dirección de un salto, con error dominante proporcional a la cantidad de nodos de la malla.
## 15 de diciembre de 2026 · Nuevo enfoque para el exceso de contacto

Para pasar de $\int D\le C M^{-\alpha}$ a $M^{-1+o(1)}$ se ensayará una comparación entre perfiles finales del libre en una franja de ancho polilogarítmico. La matriz de transición traspuesta usa saltos negativos hacia la izquierda. Se propone acoplar desde dos perfiles a distancia $M$ dividida por un polilogaritmo antes de un tiempo $M^2$ dividido por un polilogaritmo menor, y sumar los perfiles que bajan todas las coordenadas previas a la arista. El segundo paso requiere dos barreras de entrada bajo la medida de candidatos de [272]. La vía de [327] fuerza conteos a costo exponencial en el corte y así pierde una potencia.
## 15 de diciembre de 2026 · Potencia para caminos y varianza verificada

[356](avances/356_tasa_de_potencia_para_el_perfil_y_la_varianza.md) y [dictamen favorable](avances/revision_356.md). Hay $b\in(0,1/20]$ tal que $\operatorname{Var}(S_p(n,0))/n=\Gamma_M(p)^2+O(n^{-b})$. La amplitud es uniformemente Hölder a todo exponente menor que $2b/(1+2b)$. En [325, (2)] se obtiene error $O(n^{-e_2})$ para todo $0<e_2<b/4$, también en intervalos compactos fijos mayores.

Tras la revisión se añadieron dos referencias de secciones de la misma lectura en [356, §1], sin alterar las cuentas.
## 15 de diciembre de 2026 · Comparación del libre por saltos negativos

[357](avances/357_comparar_perfiles_finales_por_el_nucleo_traspuesto_del_libre.md) en revisión. Se modifica la tasa de una sola fila cada vez en el núcleo traspuesto. La pérdida es acotada para todo perfil final de probabilidad al menos $\exp(-K^2)$, con $m\le4K$ y $S\ge K^{20}$. Los perfiles de menor probabilidad se pagarán antes de integrar por [272, (2)].
## 15 de diciembre de 2026 · Comparación de perfiles del libre verificada

[357](avances/357_comparar_perfiles_finales_por_el_nucleo_traspuesto_del_libre.md) y [dictamen favorable](avances/revision_357.md). En $m\le4K$ filas del libre, a tiempo $S\ge K^{20}$, bajar coordenadas hasta $\lfloor\sqrt S/K^6\rfloor$ preservando el orden cuesta un factor de probabilidad a lo sumo dos para salidas de masa inicial $\ge e^{-K^2}$.

[358](avances/358_dos_barreras_de_entrada_bajo_la_medida_de_candidatos.md) en revisión. Se sustituyen las semillas en la iteración de [273] por dos pendientes a tiempos comunes. Aplicar sólo la recta con el precio grande en distancias menores que $K$ filas excedería el margen en altura. Los conteos de verticales en esas filas dan el control requerido.
## 15 de diciembre de 2026 · Desplazar el prefijo anterior a una arista

[359](avances/359_el_exceso_de_contacto_a_una_potencia_de_logaritmo_del_flujo.md) en revisión. Con $K=\lceil(\log M)^{500}\rceil$ se propone el precio $C K^{1500}/M$ para $\int D$. Las salidas del libre de masa menor que $e^{-K^2}$ se retiran por [272] bajo $\mu_K$, antes de renovar. Después del desplazamiento se retiene sólo la mitad buena de cada salida y se cambia el umbral a $K^7$. Un error aditivo determinista por arista al final no permitiría enviar $N$ a infinito.
## 15 de diciembre de 2026 · Revisión de las barreras y nuevo dictamen en el interior

[358](avances/358_dos_barreras_de_entrada_bajo_la_medida_de_candidatos.md) y [dictamen favorable](avances/revision_358.md). Con $K=\lceil(\log M)^{500}\rceil$ y $S=M^2/K^{16}$ dos saltos de la entrada aíslan una franja de hasta $4K$ filas durante las $S$ unidades físicas, para todos los juegos de relojes de [358, (3)] y con fallo de masa $\mu_z$ superpolinómicamente pequeño.

La igualdad exterior es de alturas durante la losa. Al renovar se deja el candidato dentro del promedio en la ley ordinaria. El tomo XVI, [Orden](avances/manuscrito_orden.pdf), 21 páginas, pasó los controles automáticos de integración y está en revisión independiente.

En consulta de sólo lectura, el nuevo [dictamen interior](../avances/auditoria_kpz/DICTAMEN.md) d85706f6ab605333 §§1 y 3 anuncia fallo interno favorable para el paisaje, la curvatura y la semilla en compactos interiores. Antes de retirar la condición de [326, §4] se cotejarán el cierre de dependencias, las versiones vigentes y las unidades.
## 15 de diciembre de 2026 · Exceso de contacto verificado y cierre del inventario interior

[359](avances/359_el_exceso_de_contacto_a_una_potencia_de_logaritmo_del_flujo.md) y [dictamen favorable](avances/revision_359.md). Con $K=\lceil(\log M)^{500}\rceil$, $M=c^{-1/2}$, se tiene $\int D\,d\lambda\le C K^{1500}/M$ para los dos destinos deterministas orientados de [276]. En particular $0\le c\chi(r(c))-v(r(c))\le C_\epsilon c^{1/2-\epsilon}$ para todo $\epsilon>0$.

El control de sólo lectura `avances/control_interior_360.py` encuentra en la ruta A09 244 filas verificadas y 742 enlaces, y coteja con VERSIONES.tsv las 62 fuentes de prueba. Sin detectar referencia de archivo hacia esta carpeta. Falta documentar la aplicación en [360].
## 15 de diciembre de 2026 · Teorema unificado y tomo XVI

[360](avances/360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) en revisión. El empalme se formula para cualquier dirección determinista $0<c\le c_0<1$ con $cT\to\infty$, con piso y normas fijas para el supremo, y sin piso en probabilidad. La prueba cita como entrada el resultado interior de la ruta A09 revisada. Se verifican las dos convenciones de corte y los centros $TG((k-1)/T)$ y $kg(T/k)$.

[Tomo XVI](avances/manuscrito_orden.pdf), 5 capítulos y 21 páginas, con [dictamen favorable](avances/revision_tomo_orden.md). Se precisaron en la portada los alcances de las franjas, el soporte y el balance y se repitió la comprobación de las fuentes y del PDF corregidos.
## 15 de diciembre de 2026 · La hipótesis de empalme queda cubierta

[360](avances/360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) y [dictamen favorable](avances/revision_360.md). En la [ruta A09 revisada](../avances/auditoria_kpz/DICTAMEN.md) quedan cubiertas las hipótesis de [326, §4]. Para toda sucesión determinista $cT\to\infty$, $0<c\le c_0<1$, el campo de semilla en coordenadas $a_T=\sigma T^{1/3}$ y $w_T=\tau T^{2/3}$ converge en un acoplamiento a $\mathcal L$ uniforme en compactos, en toda norma fija con piso, en probabilidad sin piso. Para $c=(k-1)/T$ da TW GUE con ambos centros $TG(c)$ y $kg(T/k)$. La revisión de las dos líneas es interna.

La revisión de [360] comprobó el cotejo con la edición interior leída por separado en N277 y se precisaron tres referencias. Se condensó la síntesis operativa, conservando el detalle cronológico. [361](avances/361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) en revisión propone un descuento cuadrático hasta desplazamientos de orden de la duración en filas y lineal a continuación.
## 15 de diciembre de 2026 · Descuento verificado y perfiles variables

[361](avances/361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) y [dictamen favorable](avances/revision_361.md). En cualquier $0<c\le c_0<1$, $K=cT\ge1$, la semilla y los tramos arbitrarios tienen descuento uniforme de orden $\min(z^2/\delta,K^{1/3}|z|)$ con $z$ la separación transversal o la oscilación reescaladas y $\delta$ la duración regularizada.

[362](avances/362_entradas_simultaneas_en_la_semirrecta_hasta_el_eje.md) en revisión. La discretización por supremo conserva el dato en cada celda. Se busca simultaneidad para todos los perfiles en semirrecta por debajo de una recta una vez quitado el precio característico.
## 15 de diciembre de 2026 · Simultaneidad sobre el dato inicial

[362](avances/362_entradas_simultaneas_en_la_semirrecta_hasta_el_eje.md) y [dictamen favorable](avances/revision_362.md). Para todas las entradas sobre la semirrecta de [362, §1] con $f(0)=0$, $f(u)\le A+Lu$ y discretización por supremo en cada celda se obtiene la comparación con $\mathcal T_f$ simultánea en el dato y uniforme en compactos, en toda norma fija con piso final, en probabilidad sin piso.

Siguiente vía de curvatura. Comparar el valor de una optimización sobre una frontera vertical con ruido browniano. La independencia de esa frontera y los relojes siguientes se obtiene por la unilateralidad. Se requiere que [359] conserve el peso de la segunda derivada del máximo suavizado al cambiar las alturas.
## 15 de diciembre de 2026 · Contacto con el peso del ambiente final

[363](avances/363_precio_de_contacto_con_un_peso_de_las_alturas.md) en revisión. Se conserva un único factor para un peso de lecturas de altura cuyo logaritmo varía a escala $M$ en norma uniforme. Se lo pasa al ambiente final antes de contar las preimágenes de Mecke. El control dentro de la losa usa las dos barreras y el recuento a lo largo de los caminos.
## 15 de diciembre de 2026 · Sandwich de máximos con dos varianzas

[364](avances/364_maximo_de_la_corriente_frente_a_pagos_a_tiempos_arbitrarios.md) en revisión desde [363]. En el intercambio se comparan derivadas mixtas con sus valores en el ambiente ordinario y se suman antes de estimar. Eso lleva a un precio proporcional a la derivada segunda respecto de la altura presente. Dos varianzas auxiliares permiten absorberla.
## 15 de diciembre de 2026 · Inversión del flujo en la frontera vertical

[365](avances/365_invertir_el_flujo_y_cortar_en_la_primera_marca_de_entrada.md) en revisión desde [364]. Invertir $q=V_M(p)$ da una perturbación lineal exacta $zu$ al cortar en las marcas de la fila uno. Se aplica el intercambio ponderado en la fila cero, independiente de los pagos, después de retirar el confinamiento.
## 15 de diciembre de 2026 · De las diferencias de la inversa a la curvatura

[366](avances/366_curvatura_con_cualquier_potencia_menor_que_uno.md) escrita, pendiente de auditoría desde [363]–[365]. Para $0<\gamma<b/2$ se propone un módulo $Ch^\gamma$ uniforme de $V_M''$ usando [356]. En la inversa, sobre $M^{-D_0}\le h\le M^{-1}$ con $D_0\gamma>1$, el máximo de [365] en diferencias de orden alto daría toda potencia $M^{-\delta}$, $\delta<1$. Se reservan los compactos y se detiene el descenso en el radio $1/M$.
## 15 de diciembre de 2026 · Tres revisiones sobre el cambio de dato

[363](avances/363_precio_de_contacto_con_un_peso_de_las_alturas.md) y [dictamen favorable](avances/revision_363.md). Para $\Psi$ invariante por traslación común de las lecturas, acotado no negativo y con (1), el costo de contacto se acota por $C K^{1500}M^{-1}\mathbb E\Psi+\mathcal E\|\Psi\|_\infty$, $K=\lceil(\log M)^{500}\rceil$, con resto de potencia arbitraria. [364](avances/364_maximo_de_la_corriente_frente_a_pagos_a_tiempos_arbitrarios.md) y [dictamen favorable](avances/revision_364.md). Para $m+1$ tiempos en $[0,S]$ la esperanza del máximo de la corriente centrada con pagos deterministas difiere de la browniana en $\le C(M\log(m+2)+\sqrt S K^{1500}/M)+m S\mathcal E$. [365](avances/365_invertir_el_flujo_y_cortar_en_la_primera_marca_de_entrada.md) y [dictamen favorable](avances/revision_365.md). Al invertir $q=V_M(p)$, una sola función suave aproxima la diferencia respecto de la tangente de la inversa en la escala $n^{-1/2}$ de [365, (2)]. Se condiciona en los relojes de la derecha y se conserva la corriente ordinaria de la fila cero.

Los tres dictámenes coinciden en las versiones usadas como entradas. [366] en revisión. Tomo XVII compilado y verificado con 37 páginas, tras ajustar la tabla de [351] y la caja multilínea de [355]. Revisión de integración en marcha. En A se examina la telescopía con radios crecientes desde el borde de $A$.
## 15 de diciembre de 2026 · Cierre de la curvatura de potencia y vuelta a las visitas finales

[366](avances/366_curvatura_con_cualquier_potencia_menor_que_uno.md) y [dictamen favorable](avances/revision_366.md). Hay un módulo Hölder uniforme de $V_M''$ para $0<\gamma<b/2$ con $b$ de [356]. En compactos negativos $V_M''(p)=2/|p|^3+O_\delta(M^{-\delta})$ y $B_p(U)/U^{1/3}=1/|p|+O_\delta(U^{-2/3}+M^{-\delta})$ para todo $\delta<1$ positivo. Los equivalentes de [325, (9)] para $v''$, $G''$, $g''$, $\chi$, $\sigma$, $\tau$ tienen error relativo $O_\epsilon(c^{1/2-\epsilon})$.

Los dictámenes de [363]–[366] cubren la cadena en las mismas versiones. Se incorporaron tres precisiones de alcance a la portada de XVII. [367](avances/367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) en revisión para A. Usar el presupuesto de la raíz completa para acotar las duraciones en una banda de radio $r$ daba $(H/r)^{5/6}$ posibles pares de celdas. El déficit al extremo propio del prefijo propone bajar a $(H/r)^{2/3}$ con una ganancia $(R/H)^{1/3}$ al añadir las últimas $R$ filas.
## 15 de diciembre de 2026 · Amplitud del pago de las últimas visitas

[368](avances/368_dos_grupos_izquierdos_en_una_malla_comun.md) en revisión desde [367], con la precisión de cargo común pedida por su primera lectura. Se restan los dos factores de la suma simple con la misma malla antes del truncamiento. El cambio de amplitud sólo precisa $O_\xi(\ell^\xi)$ aun si $H>\ell$. En el costo del residuo se busca además el soporte de la omisión de alguna de las visitas del tramo añadido. En la identidad de cambio de ley no se inserta ese suceso.
## 15 de diciembre de 2026 · Tomo XVII verificado

El [tomo XVII](avances/manuscrito_potencia.pdf) incorpora [351]–[359], 9 capítulos y 37 páginas. [Dictamen favorable](avances/revision_tomo_potencia.md) tras aclarar las hipótesis de comparación de tamaños, los perfiles y la orientación. Las 39 etiquetas y los 435 enlaces quedaron comprobados. En [356] la diferencia de versión respecto del dictamen se reconstruyó a partir de la ampliación de la cita bibliográfica.
## 15 de diciembre de 2026 · Dos déficits para el mismo prefijo

[367](avances/367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) y [dictamen favorable](avances/revision_367.md). Si se agregan al grupo izquierdo impuesto las $R$ filas finales de [367, §1], la probabilidad de un cambio en algún nodo seleccionado es $\le C_\epsilon\ell^\epsilon q_H(R/H)^{1/3}$. La amplitud cuesta $\le\ell^\xi$ fuera de fallo arbitrario. Se conserva el mismo cargo y el mismo tope.

El dictamen confirmó la ganancia por la lista de entradas, incluida la banda que interseca las visitas previas. [368] sigue en revisión.
## 15 de diciembre de 2026 · Balance de nueve cuartos en revisión

[369](avances/369_tres_correcciones_hasta_orden_nueve_cuartos.md) y [cálculo racional](avances/balance_369.py) en revisión desde [368]. Las tres cotas que reemplazan la fila crítica de [350] tienen máximos $-1/1200,-1/192,-37/2496$. En el extremo alto se recorta a $9/4-3\alpha$ y se fija $n\ge2/\alpha$. Daría $a<33/41$ con tres correcciones. A nueve cuartos quedan saturados los bordes de parejas, las hojas de [142], el margen de [344] y los términos de malla y duración de [350, §4].
## 15 de diciembre de 2026 · Revisión del recorte y edición de frontera

[368](avances/368_dos_grupos_izquierdos_en_una_malla_comun.md) y [dictamen favorable](avances/revision_368.md). Para $A,A^-$ de [367] se obtiene [368, (1)]. En la suma simple que multiplica el residuo de [348, (1)] se pagan a la vez $P_R=\min(1,q_H(R/H)^{1/3})$ en el término de $H^{-2/3}$ y la amplitud $b_0$ en lugar de $b$ en la parte lineal del peso.

El dictamen comprobó la identidad por fibras y la sustitución del pago en el mismo grupo de la derecha. [369] en revisión. El tomo XVIII compila en 25 páginas, en revisión de integración.
## 15 de diciembre de 2026 · Revisión del balance de nueve cuartos

[369](avances/369_tres_correcciones_hasta_orden_nueve_cuartos.md) y [dictamen favorable](avances/revision_369.md). Se obtiene $|g-g_3|+|T(\ell,U)|=O_\epsilon(\ell^{-9/4+\epsilon})$. Con $g_3,\widehat b_\ell$ se admiten $\nu<33/8$ y $a<33/41$ fijo en la altura y ambas cartas del campo.

Se verificaron por separado el programa racional, los márgenes al subir el orden de las mallas y los centros de las dos cartas. La igualdad y el coeficiente en cinco medios quedan abiertos.
## 15 de diciembre de 2026 · Borde exacto con requisitos interiores

[370](avances/370_parejas_con_exigencias_intermedias_y_borde_exacto.md) en revisión. Las dos familias de óptimos tienen déficit libre $o(\sqrt\lambda)$ para $H\le\ell^{3/2-\zeta}$ sin reoptimizar. Eso permite usar la amplificación conservando cualquier conjunto determinista de visitas intermedias. La suma en [142] bajaría de $H^2$ a $H^{5/3}$ y el borde exacto deja margen hasta $\Gamma=7/15$ para las hojas. Quedan las estimaciones de soporte a altura pequeña y de malla cerca del extremo superior.
## 15 de diciembre de 2026 · Tomo XVIII revisado y brecha de la fila privada

[Dictamen favorable de integración](avances/revision_tomo_frontera.md) para [Frontera](avances/manuscrito_frontera.pdf), [360]–[366] con las versiones históricas de A09 cotejadas. Para A se ensaya conservar la salida común de la duplicación de [04, §3] al fallar (F), aplicando [130] antes y después de cambiar las filas privadas, y conservar la brecha pequeña al amplificar un retorno de [04, §4].
## 15 de diciembre de 2026 · Amplificar conservando la brecha duplicada

[371](avances/371_brecha_de_la_duplicacion_y_retorno_en_la_omision.md) en revisión. Para el fallo de lectura de una cara en torno al máximo privado de una omisión se retiene la salida común. Con $t=b/s_m$ la cota candidata es $\min(t^4,\ell^{-1}(t^4+m^{-4/3}))$ a pérdidas arbitrarias. (2) y (3) separan los retornos cuando se conserva la brecha o cuando se pueden conservar los dos exteriores.
## 15 de diciembre de 2026 · Precio temporal en soportes pequeños

[372](avances/372_el_soporte_en_el_costo_individual_de_visita.md) en revisión bajo [370] y [371]. Con soporte de probabilidad $P$ y retardo $r\le\ell$, se ensaya un precio $C_\epsilon\ell^\epsilon(P^{3/4}+\min(1,\ell^{1/4}/r))/(\ell s_r)$ por costo individual frente a la omisión. La cota (4) da para $H\ll\ell$ margen en la fila del término con inversa de altura de [369, §4].
## 15 de diciembre de 2026 · Revisión del borde exacto

[370](avances/370_parejas_con_exigencias_intermedias_y_borde_exacto.md) y [dictamen favorable](avances/revision_370.md). Para $H\le\ell^{3/2-\zeta}$, $j-i\ge2$ y $S$ determinista, $\mathbb E|\delta(i,j\mid S)|\le C_\epsilon\ell^{-5/2+\epsilon}(j-i)^{-1/3}$. Se conserva en cada corte la pareja vecina con resto en primera media $C_\epsilon\ell^{-5/2+\epsilon} H^{5/3}$.

El control en los bloques pequeños admite hasta $\Gamma=7/15$ antes de soltar las parejas vecinas en alturas mayores.
## 15 de diciembre de 2026 · Revisión de la brecha y precisión del retorno

[371](avances/371_brecha_de_la_duplicacion_y_retorno_en_la_omision.md) y [dictamen favorable](avances/revision_371.md). En la omisión de $i$, la probabilidad de una brecha duplicada pequeña en una ventana de radio $b^2$ cuesta, para $t=b/s_m$, a lo sumo $C_\epsilon\ell^\epsilon\min(t^4,\ell^{-1}(t^4+m^{-4/3}))$. Se conserva ese precio al amplificar el retorno. Bajo brecha positiva se conservan los dos exteriores.

El dictamen confirmó el costo aun para $b>D$. Durante la revisión de [372] se precisó en §3 el umbral de la última subida en el futuro, $R-1$ si $R>1$, sin prefijo que retirar para el nivel cero. El precio usa la misma tolerancia $R+1$.
## 15 de diciembre de 2026 · Revisión de la ganancia por soporte y nueva resta

[372](avances/372_el_soporte_en_el_costo_individual_de_visita.md) y [dictamen favorable](avances/revision_372.md). Con $P=\Pr(Y\ne0)$ y retardo $r\le\ell$ de potencia, el error de costo individual frente a la omisión cuesta $\le C_\epsilon\ell^\epsilon(P^{3/4}+\min(1,\ell^{1/4}/r))/(\ell s_r)$. La fórmula (4) baja el precio en [348, (7)] para grupos cortos.

El dictamen cubre la corrección del umbral del futuro. [373](avances/373_diferencia_a_todos_los_ordenes_de_la_malla.md) en revisión. La resta de dos problemas con grupos a izquierda que difieren en $R\ge\ell$ visitas da como precio propuesto el de [340, (4)] con factor $B_R/B_H$ salvo en la duración. Se ensaya además una suma de recortes sucesivos hasta $R$ de orden mayor en el intervalo crítico de [369].
## 15 de diciembre de 2026 · Huecos diádicos y candidato de orden 359 sobre 158

[374](avances/374_retirar_por_etapas_las_visitas_proximas_al_corte.md) en revisión. [Cálculo de exponentes](avances/balance_375.py) con $\Gamma=104/237$ y los nuevos precios de [370]–[374]. En la suma por etapas el máximo relativo se da en $x=8/79$ y es cero, con todos los demás costos no positivos. Daría $a<657/815$ con tres correcciones, sujeto a la verificación de las entradas y la prueba completa.
## 15 de diciembre de 2026 · Revisión de la resta en altura grande

[373](avances/373_diferencia_a_todos_los_ordenes_de_la_malla.md) y [dictamen favorable](avances/revision_373.md). Al retirar las últimas $R\ge\ell$ filas de $A$, en la diferencia de interacciones se pueden multiplicar por $B_R/B_H$ todos los costos de [340, (4)] salvo la duración, hasta $H\le\ell^3$ con $B=o(s_M)$ y los demás márgenes de [373, §1].

El dictamen comprobó tanto la liberación sucesiva a cortes fijos como la interpolación de los polinomios de pesos para las sumas sin vecinos.
## 15 de diciembre de 2026 · Etapas revisadas y balance de 359 sobre 158

[374](avances/374_retirar_por_etapas_las_visitas_proximas_al_corte.md) y [dictamen favorable](avances/revision_374.md). Se puede duplicar el hueco en cada retirada de visitas izquierdas. En $-1/5\le x\le3/10$ la contribución de la suma simple con $H^{-2/3}$ queda controlada por el máximo de las dos expresiones de [374, (3)].

[375](avances/375_tres_correcciones_hasta_orden_359_sobre_158.md) y [balance_375.py](avances/balance_375.py) en revisión. Se proponen $|g-g_3|+|T|=O_\epsilon(\ell^{-359/158+\epsilon})$, $\nu<657/158$ y $a<657/815$. El umbral de la suma simple es $79\Gamma/52-2/3$ para la familia de costos empleada. Se vuelve a B para estudiar el exceso de la varianza espacial.
## 15 de diciembre de 2026 · Reserva de la identificación conjunta por O91

En consulta de sólo lectura a densidad fija, ../REGISTRO.md líneas 1311–1329 50202c01fae7a503, ../avances/objetivo_2/README.md comienzo 179b17a7679580ca, y en ../avances/auditoria_kpz/ DICTAMEN.md comienzo 74bf9aabcffa8c08 y OBJECIONES.md O91 00118a499e51061f. Verifiqué directamente [Dauvergne y Zhang v3, fin de §3.4](https://arxiv.org/pdf/2412.13032v3#page=24). La cota del incremento a derecha tiene el signo invertido y la monotonía invocada a izquierda no vale para todas las capas previas. Quedan en reserva [290, §4] y las conclusiones que necesitan esa ley conjunta, también en el empalme de [360]. [87] proporciona la prueba de grado fijo independiente de [58, §3]. Las transiciones por separado de [290, §§2–3] no usan el paso observado. Leí además §§ inicial y final de [la propuesta N297](../avances/auditoria_kpz/prueba/72_unicidad.md), versión 6343eccc7c41dc28 en revisión, sin tomarla como hipótesis. Preparo una reparación con parábolas truncadas y aplicación directa de la proposición 3.8 de DZ.
## 15 de diciembre de 2026 · Identificación por parábolas truncadas en revisión

[376](avances/376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) en revisión. Verifico las hipótesis de la proposición 3.8 de DZ desde las transiciones individuales. Al desplazar la entrada por parábolas truncadas, (4) da una penalización no negativa cuyo conjunto de ceros fuerza el punto inicial deseado en cada prueba, incluso con repeticiones. En la línea interior, en ../avances/auditoria_kpz/prueba/, 70_interfaces 8ad3c73df092a908 líneas 1–34 y 72_transicion cc2807d43605314c líneas 69–88 se usan sólo hasta (Transición). En [375] se han precisado la localización del costo activo y el recurso directo a [87].
## 15 de diciembre de 2026 · Balance revisado de 359 sobre 158 y segunda ruta para O91

[375](avances/375_tres_correcciones_hasta_orden_359_sobre_158.md) y [dictamen favorable](avances/revision_375.md). Con $g_3,\widehat b_\ell$ se obtiene $|g-g_3|+|T|=O_\epsilon(\ell^{-359/158+\epsilon})$, y convergencia de la altura y los tres campos para $\nu<657/158$, $0<a<657/815$ fijo. No se decide la igualdad. El resultado de grado fijo usa directamente [87].

La revisión rehízo los 21 máximos como productos de factores. En ../avances/auditoria_kpz/ el nuevo DICTAMEN.md 416a4428bddc4396 §§1 y 3, y DEPENDENCIAS.md b4a130f19f1468f5 filas LU1–7 y L25, verifican ya la prueba del interior. Leí completo prueba/72_unicidad.md 6343eccc7c41dc28 y cotejé BSS v8 apéndice D y teorema 2.1, DOV v7 lema 10.2 y el corolario 1.3 de Wiener densities v4. Se incorpora el paso hasta las acciones de N297 como garantía independiente de la proposición 3.8 de DZ. En la versión cuantitativa se reescala por la duración restante en cada paso para sumar hasta la última losa.
## 15 de diciembre de 2026 · Tomo XIX armado y paso cuantitativo de varias entradas

[Grupos](avances/manuscrito_grupos.pdf), en revisión. 35 páginas, 9 capítulos [367]–[375], cotejadas las 107 fórmulas separadas, 1197 en línea y 377 referencias. No hay desbordes de TeX. [376] ahora usa explícitamente la prueba alternativa LU1–6 con derivas $i/(k+1)$ hasta el paso de las acciones.

Para cuantificar ese paso leí de ../avances/auditoria_kpz/lecturas/ segunda_unicidad.md 25d3794650335579 índice y horizonte.md a19bd033d8727e01 §§ inicial, 8 y 9, incluidas la lectura favorable y la propuesta de elevar una celda sospechosa. Se estudiará una sola elevación sobre la unión de todas las celdas sospechosas condicionada en los datos anteriores, con error de transición aproximada cobrado una vez.
## 15 de diciembre de 2026 · Reparación local de O91 verificada

[376](avances/376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) y [dictamen favorable](avances/revision_376.md). Queda levantada la reserva O91 en [290, §4], en [360] y en las aplicaciones. [376, (3)] se obtiene de LU1–6 hasta (Acciones). La penalización de [376, (4)] identifica simultáneamente la lámina sin separar las abscisas. Se mantienen TW GUE y el campo sin restricción de grado de [326].

La revisión local de la versión 89ecd94953beeeac valida la sustitución explícita de los dos primeros párrafos de [290, §4] y el paso correspondiente en [360]. No se exige el teorema general de caracterización. En el tomo I se puede usar directamente [87] para [58] como en [375, §5]. Se añadirán avisos en los tomos correspondientes y el argumento en la consolidación siguiente. En la otra línea siguen independientes los resultados del interior.
## 15 de diciembre de 2026 · Tomo XIX revisado e intercambio cuantitativo

[Tomo XIX](avances/manuscrito_grupos.pdf) verificado en su [edición corregida](avances/revision_tomo_grupos.md), con 379 referencias y 1200 fórmulas en línea. [377](avances/377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) en revisión. Se propone error $C_\epsilon k^4(n^{-1/3+\epsilon}+n\delta_1+n^{2/3+\epsilon}\delta_2)$ para las acciones conjuntas, con error de perfil de una entrada en pasos, error escalar en restos. Todas las celdas conflictivas de un par se prueban a la vez. El $m$-ésimo intervalo desde el final paga una probabilidad de orden $n^\epsilon m^{-2/3}$ más error de comparación.

Consultas adicionales en ../avances/auditoria_kpz/alternativas/ a las propuestas de tiempo finito. Leí finito_entrada 1c10fb64b78cdb49 comienzo, finito_barreras 2b3b6fbb61577c13 §1, semilla_tasa f20b88b06ecd75ab §4 y programa_cuantitativo afb4f0a5c0201a82 comienzo. Son fuentes de estrategia, pendientes de cotejo al extenderlas al eje.
## 15 de diciembre de 2026 · Recuperación cuantitativa de cada lámina en revisión

[378](avances/378_cuspides_de_raiz_y_precio_logaritmico_de_fijar_los_origenes.md) en revisión. Funciones de Cameron–Martin con cúspides de raíz regularizadas fuerzan cada origen, incluidos empates. A precisión $e^{-l}$ y $k$ consultas con distancias transversales acotadas por $D$, se propone costo de energía $O(k^3 h(h+k+D^3))$, $h=l+\log(2+k+D)$. El error de la concentración se traslada por el orden del supremo y la comparación de las leyes escalares. En horizonte.md a19bd033d8727e01 de la consulta anterior cotejé además §5 y comienzo de §7, sin usar sus afirmaciones cuantitativas.
## 15 de diciembre de 2026 · Comparación de acciones revisada

[377](avances/377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) y [dictamen favorable](avances/revision_377.md). Bajo (1) y comparación de una entrada a paso $1/n$ con error de perfil $\delta_1$ y en los restos con error escalar $\delta_2$, el costo para $k$ acciones simultáneas con test suave es $\le C_\epsilon k^4(n^{-1/3+\epsilon}+n\delta_1+n^{2/3+\epsilon}\delta_2)$. En el continuo verifica directamente [376, (3)]. En OSBD finito las premisas de comparación están pendientes.

La revisión incluye las cotas de actividad y la última losa. En A, el balance candidato para $q=41/18$ se cierra algebraicamente si se gana $b_0/b$ en el error de nodo malo al retirar grupos cortos y se mantiene para las diferencias de grupos medianos el costo de duración de [349]. Prueba en preparación.
## 15 de diciembre de 2026 · Cúspides revisadas y diferencias con cargo directo

[378](avances/378_cuspides_de_raiz_y_precio_logaritmico_de_fijar_los_origenes.md) y [dictamen favorable](avances/revision_378.md). Con $k$ pares, $D=1+\max|x_i-y_i|$, $h=l+\log(2+k+D)$, [378, (1)] traslada el error $\Delta$ para los tests de [377] y el error escalar $\delta_0$ a la distancia acotada Lipschitz de la lámina. El costo es $\le C e^{-l}+Ck(h+D^2)\delta_0+\exp(Ck^3 h(h+k+D^3))\Delta$. En dimensión fija se pierde una raíz en el exponente logarítmico.

[379](avances/379_retirada_con_cargo_directo_y_doble_malla.md) en revisión. La diferencia de amplitudes de los pagos directos queda controlada en todo el corredor y sólo se introduce la regla modificada al estimar momentos. Se mantienen el precio de nodo malo con razón de amplitudes y el de duración por malla recíproca. [balance_380.py](avances/balance_380.py) preparado con comprobación racional del candidato $41/18$.
## 15 de diciembre de 2026 · Retirada revisada y cálculo de 41 sobre 18

[379](avances/379_retirada_con_cargo_directo_y_doble_malla.md) y [dictamen favorable](avances/revision_379.md). Para $\ell<H\le\ell^{17/10}$ y retiradas de $R\ge\ell^{18/25}$ filas bajo los márgenes de §1 se pueden conservar a la vez la razón de amplitudes del tomo XIX en el error de malla, el precio de soporte y la estimación recíproca de la duración de [349].

[380](avances/380_tres_correcciones_hasta_orden_41_sobre_18.md) y [balance_380.py](avances/balance_380.py) en revisión. Para $\Gamma=4/9$ se propone $q=41/18$, $\nu<25/6$ y $a<25/31$. Vuelven a agotar el margen en la parte con $H^{-2/3}$ de las etapas las alturas $H$ del orden de $\ell$. Se agotan además el precio de soporte con $1/s_H$ en $\ell^{1/3}$ y el cuadrático con $1/s_H$ cuando $H$ se acerca a $\ell^2$.
## 15 de diciembre de 2026 · Traslado de los controles de entrada y de geometría

[381](avances/381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) en revisión. La fase y el redondeo se expresan en el horizonte reducido $S$ y con unidades exactas. Se propone un exponente positivo uniforme para la respuesta a un browniano inclinado y para el transporte del perfil de salida reanclado. En el fallo de acceso el precio vertical conserva $M S^{2/3}$, pagado con la probabilidad exponencial en $M^2 S$. Se verifica además [377, (1)] si $K\ge n^3$.

Consulta del final de ../REGISTRO.md 8a6614837ac75623 y de ../avances/auditoria_kpz/ DEPENDENCIAS.md 47f5b15660b734a1 filas LF1–6, DICTAMEN.md 6b80a6c53bd93e11. Ver versiones de N288, N294 y N245 en [381, §§1 y 3]. De alternativas/finito_visitas.md 51eec92702830f94 y finito_barreras.md 2b3b6fbb61577c13 leí además el esquema de pasos y el costo de acceso de la referencia. En lecturas/mejora_semilla.md 6ae2dc10ccfe8cfb §1 vi la propuesta aún no auditada de cota de potencia para rectángulos de una semilla.
## 15 de diciembre de 2026 · Orden 41 sobre 18 verificado

[380](avances/380_tres_correcciones_hasta_orden_41_sobre_18.md) y [dictamen favorable](avances/revision_380.md). $|g-g_3|+|T(\ell,U)|\le C_\epsilon\ell^{-41/18+\epsilon}$. Para altura y campo con $g_3$ y el apoyo aproximado de [115] bastan $\nu<25/6$ y $0<a<25/31$ fijo. En los tiempos físicos el centro usa índices efectivos. Sigue abierta la igualdad.

Las 21 filas de la tabla y los productos se revisaron de nuevo, incluidas la referencia para el signo de $c_{\rm fis}$ y la selección con margen derecho. En B, antes de trasladar LF3–6 leí completas las versiones citadas de N292 y N293. Para el conteo de contactos consulté N286, alternativas/hueco_browniano.md 56e2e46c6a93ba2f §§1–3, verificado LH1 en DEPENDENCIAS.md 47f5b15660b734a1. Verifiqué la condición sobre parámetros y ruidos de lecturas/finito_entrada.md f4a2b40d40cc9950 §7, incluido el contraejemplo O90.
## 15 de diciembre de 2026 · Auditoría del transporte de una entrada browniana

[381](avances/381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) y [dictamen favorable](avances/revision_381.md). En duración reducida $S$ y unidades exactas, la corriente media a deriva $2u$ difiere de $u^2$ en $O(S^{-\rho})$ uniformemente en $|u|\le1$. El perfil de salida de una entrada browniana sin deriva, reanclado en una ventana de largo $S^\rho$, cuesta $O(S^{-\rho})$ frente al browniano en $W_1$. Valen los tubos y [377, (1)] para $K\ge n^3$.

Se conserva la exponencial en la duración física sólo donde hace falta para el fallo de acceso. Un error rápido en el parámetro auxiliar no admite un precio polinómico en la escala física. El transporte de pruebas de salida no da por sí solo momentos mixtos con la entrada. [382] en preparación.
## 15 de diciembre de 2026 · Dos barreras con fase y dirección variables

[382](avances/382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) en revisión. Se propone un error $C K^{-\zeta}$ para las masas con nivel integrado, con horizonte reducido $K=cT$ y listas finitas de posiciones y niveles $\le K^\zeta$ sin restricción de cardinalidad. El conteo de casi contactos utiliza N286. No se normalizan los sucesos adaptados. En el fallo de acceso se conserva el factor $M$ hasta aplicar Cauchy–Schwarz con probabilidad exponencial en el tiempo físico. Se usan sólo las hipótesis verificadas en [381] al trasladar N292–293.
## 15 de diciembre de 2026 · Módulo en cartas de velocidad constante

[383](avances/383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) en revisión. Para radio $L\le\eta K^{1/3}$ se propone restar la forma exacta en la dirección desplazada. Se obtiene el costo $C L^\epsilon\{B^{-1+\epsilon}+(\sqrt{a+Lb}+b^{1/3})^{1-\epsilon}\}$ para desplazamientos espaciales $\le a$ y temporales $\le b$, $B=K^{1/3}$. Se necesitará el precio espacial también en ventanas de los pasos cortos.

Cotejé los capítulos 60 y 61 de la línea superior en los tramos y versiones de [383, §1]. El cierre de ../REGISTRO.md 369c34269c9cee26 y DEPENDENCIAS.md 93360f01eb8804ca de ../avances/auditoria_kpz/ anuncian las revisiones LG1–8 favorables de N321 y la ampliación LM12, con N323 todavía en evaluación. No se trasladan por compacidad sus errores al eje.
## 15 de diciembre de 2026 · Comparación de masas auditada y paso a datos singulares

[382](avances/382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) y [dictamen favorable](avances/revision_382.md). Para $0<c\le c_0$, horizonte $K=cT$ y cualquier fase, las masas integradas en el nivel con dos restricciones de barrera cuestan $O(K^{-\zeta})$ frente al paisaje para posiciones y niveles $\le K^\zeta$ en módulo. Se admiten listas finitas deterministas de cualquier tamaño.

Se precisaron los parámetros comunes, la orientación de los cambios de perfil y los tipos de formas. [384](avances/384_condicionar_la_entrada_sin_regularidad_ni_cota_de_cardinalidad.md) en revisión. La envolvente de conos permite aproximar una entrada acotada de soporte arbitrario. Se propone un costo $C N^{-3}$ en $W_1$ en el perfil recortado a $[-N,N]$ si $K\ge\exp(N^{50})$ con ventana y niveles activos en ese intervalo.
## 15 de diciembre de 2026 · Control de incrementos revisado

[383](avances/383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) y [dictamen favorable](avances/revision_383.md). En ventanas $L\le\eta K^{1/3}$ el campo con piso menos la forma $\Phi$ tiene módulo de costo $C L^\epsilon\{K^{-(1-\epsilon)/3}+(\sqrt{a+Lb}+b^{1/3})^{1-\epsilon}\}$ para desplazamientos $a,b$ en espacio y tiempo. La falta de acceso simultáneo cuesta $C e^{-d M^2K}$ a duración macroscópica separada de cero.

Consulté también ../avances/auditoria_kpz/alternativas/cuspides.md 4ed9301e1474127a, N323 §§1–7, con energía propuesta $k^3+kY^3$ para $k$ orígenes distintos y radio $Y$ en el interior, y lecturas/revisar_campo.md 1177801fe4d62fb2, inicio y §7. Para obtener una cota propia intento limitar la penalización por fila. Reducirla en todas las curvas sin más deja el costo de un último camino browniano a través de hasta $k$ filas que ya pasaron el pico.
## 15 de diciembre de 2026 · Acoplamiento para una entrada revisado

[384](avances/384_condicionar_la_entrada_sin_regularidad_ni_cota_de_cardinalidad.md) y [dictamen favorable](avances/revision_384.md). Si $K\ge\exp(N^{50})$, para una entrada determinista de soporte y niveles activos en $[-N,N]$, la ley del perfil de salida recortado en esa ventana cuesta $CN^{-3}$ en $W_1$ frente al paisaje. Si $K\ge\exp(n^{201})$, se obtienen $\delta_1,\delta_2,\delta_0\le C n^{-12}$ para [377]–[378] en el alcance de §5.

Nueva estrategia para las matrices. Descomponer cada paso en dos y consultar adaptativamente las abscisas del corte intermedio. Para el paisaje, las acciones desde orígenes en una caja se intercala entre perfiles estacionarios con dos derivas. Los posibles cortes próximos al máximo exigen un máximo de rama a izquierda y otro a derecha. En la realización de BSS el brazo izquierdo del perfil de deriva mayor usa el pasado, el derecho del menor usa una curva del futuro. Intentar el conteo de todos los órdenes con reinicios en intervalos disjuntos. Luego comparar las transcripciones de consultas en los dos modelos con la lista de abscisas fijada antes de consultar.
## 15 de diciembre de 2026 · Cortes casi óptimos para todos los extremos

[385](avances/385_cortes_casi_optimos_simultaneos_por_dos_horizontes.md) en revisión. En dos mitades de paisaje independientes hacia el corte, la condición de máximo para cualquier par en una caja de radio $R$ implica dos pruebas sobre las salidas de horizontes. Se trunca el pasado de la curva alta en bloques de largo $2r$ y se aumenta la diferencia de derivas a $\max(2D,r^{-1/2})$. La densidad del exceso tras la primera mitad queda dominada por constante veces la estacionaria. Se propone $\|\mathcal N\|_m\le C_m R^3(1+a)^2\log(2/h)$ para las celdas de ancho $h$ con algún punto de pérdida $\le a\sqrt h$ y finitud casi segura para los puntos de igualdad exacta. Verificados BSS v8 definición D.1, teorema 2.1, DOV v7 lema 10.2 y simetría de Dauvergne y Virág, proposición 14.1.
## 15 de diciembre de 2026 · Auditoría de los cortes intermedios

[385](avances/385_cortes_casi_optimos_simultaneos_por_dos_horizontes.md) y [dictamen favorable](avances/revision_385.md). En los dos medios intervalos del paisaje, el número de celdas de ancho $h$ que pueden intervenir con pérdida $\le a\sqrt h$ para algún par de la ventana de radio $R$ de [385, §1] tiene norma de orden $m$ a lo sumo $C_m R^3(1+a)^2\log(2/h)$. Para pérdida nula hay casi seguramente sólo finitos puntos de corte en la ventana.

Queda explícito el uso de la ley conjunta del horizonte. La primera mitad de cada bloque controla la densidad de inicio, incluso después de quitar el pasado. Para aplicar el conteo a un procedimiento adaptativo se está separando la precisión de potencia y el error de probabilidad exponencial. Se busca una condición del tipo $\log\log K\ge C\log^4 n\,(k^3+k^2(h+D^3))$ para obtener una aproximación de precisión $n^{-J}$ con fallo $e^{-h}$ en una lista de $k$ orígenes y separaciones $\le D$.
## 15 de diciembre de 2026 · Consultas múltiples y fallo exponencial

[386](avances/386_consultas_repetidas_con_precision_y_probabilidad_separadas.md) en revisión. Se propone separar precisión $n^{-J}$ y probabilidad $e^{-h}$. Frente a la potencia de un test acotado Lipschitz, la convolución de la lista a escala $n^{-J}$ permite una comparación en variación total del vector con ruido. Se conserva la penalización por pasos de N323, con una modificación de derivadas que se anula fuera de un intervalo largo y la misma deriva $j/(k+1)$ en las dos colas. [384] y una reflexión controlan toda una columna, necesaria para el fallo exponencial.
## 15 de diciembre de 2026 · Bisección adaptativa de una lámina

[387](avances/387_busqueda_adaptativa_en_una_lamina_de_ancho_creciente.md) en revisión. Para $\log\log K\ge n^\eta Y^3D^6$ se propone un acoplamiento simultáneo de todos los pares en radio $Y\le n^b$ con separaciones $\le D$ a precisión y fallo de cualquier orden en $n$. Sólo se cuenta en el paisaje la cantidad de celdas retenidas, por [385]. La suma de fallos de [386] se hace sobre conjuntos de celdas consultadas. Una única traslación aleatoria de la malla de niveles permite pagar una sola vez la proximidad a las fronteras.
## 15 de diciembre de 2026 · Acoplamiento de listas revisado y tasa del campo en verificación

[386](avances/386_consultas_repetidas_con_precision_y_probabilidad_separadas.md) y [dictamen favorable](avances/revision_386.md). A precisión $n^{-J}$ y fallo $e^{-h}$, una lista de consultas de crecimiento polinómico con $k$ orígenes distintos y separaciones $\le D-1$ se acopla si $\log\log K\ge C(\log n)^4(k^3+k^2(h+D^3))$. También se pueden contar destinos distintos.

[388](avances/388_tasa_del_campo_por_cortes_adaptativos.md) en revisión. En unidades exactas se propone una tasa $(\log\log K)^{-\gamma}$ para todo $\gamma<1/6$ en toda norma fija sobre compactos, mediante [387] y la sustitución por la diagonal de N322 §7. Consultas de N319 y N322 con huellas en [388, §1]. ../avances/auditoria_kpz/DEPENDENCIAS.md dddb292947183643 ahora verifica LM12 y LC1–4. En ../REGISTRO.md f9c10287ef246f13 se comunica además LY8, una tasa logarítmica en el interior. Consulté lecturas/separacion_airy.md 1fe42614bd6b9606, N326 §§1–2 y 6. Hay que verificar la entrada de las tres geodésicas y sus posibles sustitutos.
## 15 de diciembre de 2026 · Auditoría de la selección por cortes intermedios

[387](avances/387_busqueda_adaptativa_en_una_lamina_de_ancho_creciente.md) y [dictamen favorable](avances/revision_387.md). Si $\log\log K\ge n^\eta Y^3D^6$, para $Y\le n^b$, $1\le D\le3Y$ y $b,\eta,J>0$ fijos, existe un acoplamiento en la banda $|x|,|y|\le Y$, $|x-y|\le D$ con error $\le n^{-J}$ salvo fallo $O(n^{-J})$ en duración uno.

Se precisaron en [387] la independencia del desplazamiento auxiliar en cada ley marginal y el nuevo exponente polinómico al aplicar [386]. La cota vale para todas las direcciones y fases deterministas de [381].
## 15 de diciembre de 2026 · Tasa por doble logaritmo revisada

[388](avances/388_tasa_del_campo_por_cortes_adaptativos.md) y [dictamen favorable](avances/revision_388.md). En las escalas exactas de [360] y $K=cT$ se obtiene un acoplamiento en todo compacto con $\|\sup|A^+-\mathcal L|\|_p\le C_{p,\gamma}(\log\log K)^{-\gamma}$ para $1\le p<\infty$ y todo $0<\gamma<1/6$. La tasa cubre los crudos en acceso y toda sucesión determinista $0<c\le c_0<1$, $K\to\infty$.

Verificado también el parámetro de tiempos para los lados largos de [388]. En la edición revisada de los tomos I, X y XVIII se aclara la identificación bajo la reserva O91, con copias previas conservadas en avances/compilacion/antes_de_O91_tomos/. Los tres PDF regenerados pasaron su cotejo interno. La nueva edición del XVIII tiene 26 páginas. Falta revisión de la integración.
## 15 de diciembre de 2026 · Tomo XX y retorno al balance de la forma

[Barreras](avances/manuscrito_barreras.pdf) integra [376]–[378] y [381]–[388], 11 capítulos, 54 páginas. Se corrigieron el ajuste de la fórmula inicial de [381] y la posición de la etiqueta (5) de [383] en la edición. Pasó la comprobación del generador y la inspección de páginas 1, 2, 4, 19, 34, 49 y 54. En revisión editorial. También se inspeccionaron las correcciones de I, X y XVIII. En A reexaminé los costos activos de [380] con [348], [367], [368], [374] y [379]. Buscaré una organización del árbol o de las exigencias que mejore el costo cerca de $H=\ell$.
## 15 de diciembre de 2026 · Contar dónde cambia el perfil

[389](avances/389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) en revisión. Subdividí la suma de pesos en intervalos de ancho $w_R$ y cobré la cantidad media de intervalos con omisión testigo mediante el mismo remuestreo de [367]. Integrar sobre los niveles del peso permite aprovechar ese ahorro en el término de $H^{-2/3}$ sin empeorar el de $1/s_H$. Aspiramos a sustituir el exponente $1/3$ por $2/3$ en el soporte de la suma simple. Se corrigieron dos referencias a [87] en I y dos enlaces internos en XX tras las observaciones de los revisores. Ambos PDF se regeneraron.
## 15 de diciembre de 2026 · Ediciones revisadas y ventana aceptada en el precio de una fila

[XX, Barreras](avances/manuscrito_barreras.pdf), con [revisión favorable](avances/revision_tomo_barreras.md) de las 213 referencias numéricas y de la portada ya precisada. [I, X y XVIII](avances/revision_edicion_O91.md) también pasaron la revisión del cambio por O91. En A, al repasar [371, (2)–(3)] y [372, §§2–3] con sus dictámenes, observé que un radio inferior aceptado conserva $Y$ en el reparto aunque el siguiente haya fallado. Ensayaré el mínimo de ambos precios en cada retorno.
## 15 de diciembre de 2026 · Un mismo retorno admite ambos precios

[390](avances/390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) en revisión. El término nuevo cobra $\ell^{1/4}P^{3/4}/(\ell s_r)$ en una fila con los dos exteriores. Las estimaciones de [371, (2)–(3)] se aplican al mismo suceso, cada una puede descartar una de sus condiciones. En particular el argumento no exige conservar el rechazo de la mayor en el reparto de la menor. Inicio el balance conjunto.
## 15 de diciembre de 2026 · Precio integrado del pivote revisado

[389](avances/389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) y [dictamen favorable](avances/revision_389.md). Cuando el número $R\le\ell$ de visitas retiradas domina la distancia a la frontera y se cumplen los márgenes de [389, §1], el número medio de ventanas de ancho $w_R$ con un cambio seleccionado cuesta $C_\epsilon\ell^\epsilon q_H(R/H)^{1/3}$. En el primer término de [389, (1)] se obtiene $\min(1,q_H(R/H)^{2/3})$.

En el primer ensayo del balance sobreviven los precios $E+z$ y $E-4a_d$ de la duración. En [336, (4)] se pueden ensayar las dos mejoras de suma parcial de [346]. Para el error de nodo malo en la malla izquierda se dispone de [136, (4)] con activación de un solo grupo. Voy a verificar ambas modificaciones.
## 15 de diciembre de 2026 · Prueba por radios revisada y nueva suma de duración

[390](avances/390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) y [dictamen favorable](avances/revision_390.md). Una fila con retardo $r$ de [372] y test exterior de soporte de probabilidad $P$ cuesta $C_{\epsilon,L}\ell^\epsilon\ell^{1/4}P^{3/4}/(\ell s_r)+O_L(\ell^{-L})$ para $c_i-\kappa_D{\bf1}_{O_i}$. En [372, (3)–(4)] vale también el precio menor de [390, (3)].

[391](avances/391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) en revisión. En el costo de [349] cambié las sumas parciales de ambos telescopados por las de [346] y usé la segunda cota de [136, (4)] en el nodo izquierdo malo. El balance preliminar cubre $q=23/10$ si se desplaza el corte superior de las mallas recíprocas de $x=4/5$ a $x=4/5-\delta$, pagando $\ell^{\delta/6}$ en la duración directa.
## 15 de diciembre de 2026 · Balance del orden veintitrés décimos en revisión

[392](avances/392_tres_correcciones_hasta_orden_23_sobre_10.md) y [balance_392.py](avances/balance_392.py) en revisión. Las alturas $\ell^{3/10}$ y $\ell^{12/5}$ igualan los precios de pareja, hojas y comparación con la forma. La cuenta racional de §4 pasó, incluidas las dos reglas al variar $x=4/5-\delta_0$. Si se valida la prueba, con tres correcciones explícitas se admite $a<21/26$. En lectura de la línea superior apareció N348, propuesta de tasa de potencia para el campo interior que examinaré con las estimaciones uniformes hasta el eje.
## 15 de diciembre de 2026 · Duración revisada y nueva transferencia desde el interior

[391](avances/391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) y [dictamen favorable](avances/revision_391.md). En el primer renglón del precio de [349, (1)] para la duración se cobran $Q_H(d/s_m)^4$, $(e/s_m)^4$, $T_d(d/s_m+T_d)$ y $T'_e(e/s_m+T'_e)$ con el mismo factor $b/s_m$, bajo las hipótesis de §1.

Lectura de N348 (alternativas/potencia_campo.md e86719265f23ff2d), N340 (lecturas/potencia_matriz.md 8a0facb392489219), N326 (lecturas/separacion_airy.md 1fe42614bd6b9606) y estado de LW1–11 en DEPENDENCIAS.md ec885105b1027ce4 de la auditoría de densidad fija, sólo lectura. N348 ya cuenta con dos lecturas favorables. Es posible empezar por todas las consultas desde un origen común, como en la variante N350, y evitar la ruta LG de N321. Para transferir hay que verificar la localización de las composiciones y la conversión de las columnas, tanto en la ley cruda como con el piso recuperado.
## 15 de diciembre de 2026 · Intercambio en tiempo reducido

[393](avances/393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) en revisión. Controles para el paso de duración $d$, horizonte $S=dK$, con $K=cT$ y cada fase determinista. Los techos en los dos semiejes salen de [361], la longitud creciente y la exclusión de los crudos sin acceso de [383]. La masa de [382] sólo pierde el cambio de medida de nivel. Para el paso de una lista a pruebas de barrera se consultaron además las dos revisiones N350 y N357 con las huellas de [393, §1], y N328 (lecturas/disjuntas.md fd20862db06b1671) con LT1–4 verificados. Se cotejaron DV v4 (14.3)–(14.4) y CH v2, teorema 3.1.
## 15 de diciembre de 2026 · Diferencias de perfiles con pruebas exactas

[394](avances/394_pruebas_exactas_para_las_diferencias_de_la_hoja_de_airy.md) en revisión. En un intervalo determinista se toma el límite superior de los supremos de las curvas inferiores normalizadas en cada celda diádica y un punto de acumulación exterior por celda. Esto produce una representación numerable contra cualquier primera curva continua. Al sumar el nivel inicial exterior de N340 y pasar a orígenes reales por monotonía de incrementos se evita introducir la profundidad de las aproximaciones en el argumento de comparación. Se verificó también DV v4, final de la prueba del teorema 14.2, sobre la mezcla que permite el promedio unilateral.
## 15 de diciembre de 2026 · Balance de las veinticinco cotas verificado

[392](avances/392_tres_correcciones_hasta_orden_23_sobre_10.md) y [dictamen favorable](avances/revision_392.md). $|g-g_3|+|T(\ell,U)|\le C_\epsilon\ell^{-23/10+\epsilon}$. Con $g_3,\widehat b_\ell$ alcanza $\nu<21/5$, $0<a<21/26$ fijo para la altura y los tres campos con los índices efectivos de [375, §5]. Sigue abierta la igualdad.

El dictamen coteja [391] en la versión revisada y reproduce también los controles en los vértices de las etapas. Para mejorar ese límite hay que tratar a la vez el borde de las hojas, la pareja que cruza la división y la transición de las mallas cerca de $x=4/5$. En [394] se precisaron el acoplamiento bilateral, la elección del punto exterior inicial y el alcance para niveles que pudieran depender del interior.
## 15 de diciembre de 2026 · Verificación de las escalas de las matrices

[393](avances/393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) y [dictamen favorable](avances/revision_393.md). Para $K\ge b^{-A_*}$ se verifican las entradas del intercambio de matrices a paso $d=b^{3/2}$ en las escalas exactas de [381], incluidos (2)–(5) y las masas con error $C\sqrt b(dK)^{-\zeta}$ para pruebas numerables dentro de alturas y posiciones de potencia fija.

Se precisó el alcance de la oscilación de exponente $0.4995$ en [393] y los dos pasos aún necesarios para orígenes distintos. El lema siguiente combinará la representación de puentes de N340 §§8–9 con [394].
## 15 de diciembre de 2026 · Lecturas simultáneas y niveles absolutos

[394](avances/394_pruebas_exactas_para_las_diferencias_de_la_hoja_de_airy.md) y [dictamen favorable](avances/revision_394.md). Para conjuntos numerables deterministas de puntos de lectura, las pruebas superiores de diferencias respecto de un origen base se descomponen exactamente en una condición exterior y una lista numerable exterior de pruebas inferiores de la primera curva. Vale para los dos sentidos simultáneos.

La revisión verifica en particular la elección de un único ensamble en ambos sentidos y el uso del exterior en puntos de partida distintos. La reducción sólo se afirmará bajo la ley verdadera antes de expandir las pruebas de [394, (4)].
## 15 de diciembre de 2026 · Pesos integrados para la decisión de una lista

[395](avances/395_comparacion_con_pesos_integrados_en_una_lista_de_intervalos.md) en revisión adversarial. Se aplica [394] en la ley original antes del desarrollo por diferencias. La partición de las puntas se conserva hasta eliminar exigencias que obligarían a una punta desmesurada. La localización se paga también antes de pasar a la medida de nivel Lebesgue. El peso admite saltos si posee el módulo integrado (1).
## 15 de diciembre de 2026 · Tasa de potencia para destinos con un mismo origen

[396](avances/396_una_fila_de_la_hoja_con_tasa_de_potencia_hasta_el_eje.md) en revisión. La expansión hasta grado tres requiere buscar umbrales sólo para tres coordenadas a la vez. Se verifican los márgenes con oscilación de orden $0.4995$ y se integra el efecto de los saltos de las decisiones por franjas, con las alturas del ancla y las decisiones de exploración simultáneas. Sigue el paso desde una fila a una columna.
## 15 de diciembre de 2026 · Tomo XXI en revisión

El [manuscrito de pivotes](avances/manuscrito_pivotes.pdf), con sus fuentes Markdown y TeX, reúne [379]–[380] y [389]–[392] en 24 páginas. Se ajustaron la referencia al punto 3 de [372, §3] y la presentación de [392, (5)] en dos renglones. Compilación, índices y verificación automática correctos. En [395] se explicitó que la ley de la variable independiente es común, la mensurabilidad y el registro LW6.
## 15 de diciembre de 2026 · Revisión de los pesos y de las pruebas en los conectores

[395](avances/395_comparacion_con_pesos_integrados_en_una_lista_de_intervalos.md) y [dictamen favorable](avances/revision_395.md). Para cada lista determinista de [395, §1] se comparan las integrales de pruebas de salida con error $O_N(b^N)$ para $K\ge b^{-A_*}$, permitiendo en el peso un número acotado de alturas y diferencias bajo la hipótesis integrada (1).

El orden de los desarrollos permite descartar en cada término las barreras que obligarían a un exceso en las puntas. La conclusión no permite dividir el error por una probabilidad arbitrariamente pequeña de realizar una lista.
## 15 de diciembre de 2026 · Columna a precio fijo y prueba de variación

[397](avances/397_columna_y_variacion_cerca_del_maximo_sin_cambiar_de_precio.md) en revisión. La inversión de los dos máximos con filas vecinas y una malla de paso $b^8$ dan el acoplamiento de una columna en toda la ventana por [396]. Se aplica el lema de separación de Airy con una columna independiente y el argumento de cuadrángulos estrictos de N328 §4. El precio $C v^C r_0^{0.55}$ se paga antes de enumerar las listas.
## 15 de diciembre de 2026 · Aprobación de la fila y extensión propuesta a matrices

[396](avances/396_una_fila_de_la_hoja_con_tasa_de_potencia_hasta_el_eje.md) y [dictamen favorable](avances/revision_396.md). Para $k\le u$, posiciones en $[-u,u]$, origen único y $K\ge u^{a_1}$, la distancia acotada Lipschitz del vector de semilla con piso al de la hoja cuesta $C/u$ uniformemente en $0<c\le c_0<1$ y fase determinista.

La revisión cubre [396, §§1–3] para orígenes distintos. [398](avances/398_matrices_con_dimension_creciente_y_muchos_origenes.md) se somete a revisión con [397] como entrada. Se conservan los valores de los niveles de la lista, omitiendo actualizaciones sólo en la derivada y las pruebas superiores. Antes de enumerar, el costo de esa omisión tiene potencia $1.5057$ frente a $1.5$ del número de pasos.
## 15 de diciembre de 2026 · Integración verificada del tomo XXI

[Dictamen de integración](avances/revision_tomo_pivotes.md) favorable para el [PDF](avances/manuscrito_pivotes.pdf) y sus fuentes. La portada distingue las dos geometrías de centro, precisa el papel de la pareja vecina y los selectores aleatorios. Se comprobaron 46 máximos de los dos balances y 310 referencias. En [397] se precisa que las dos derivas corresponden a componentes de un mismo horizonte, con la espiga determinista de N326.
## 15 de diciembre de 2026 · Verificación de la transferencia de cada columna

[397](avances/397_columna_y_variacion_cerca_del_maximo_sin_cambiar_de_precio.md) y [dictamen favorable](avances/revision_397.md). Para cada columna se tiene (2) en toda la ventana con error $C b^3$ salvo fallo arbitrario. El evento de una variación del perfil extremo a distancia $C_0r_0$ de una aproximación al máximo tiene mayorante de probabilidad $\le C v^C r_0^{0.55}+\mathcal E_*$.

La prueba levanta los acoplamientos por separado. Con ello basta al pagar el evento de variación antes de elegir listas de marcas. El lema de la celda en la referencia sólo exige cuadrángulos estrictos por N328.
## 15 de diciembre de 2026 · Tasa propuesta en el campo y ventanas que crecen

[399](avances/399_potencia_uniforme_en_ventanas_crecientes_del_campo.md) en revisión. En $X=n^{1/1000}$ con $n$ una potencia fija de $K$, se consideran abscisas y tiempos de módulo $\le X$ con duración mínima $1/X$. La cota de fallo es para el error absoluto. Para obtener todos los momentos en un mismo acoplamiento se retiene la raíz cúbica de la duración en la estimación fuera del acierto. Perderla en el máximo sobre duraciones crecientes impediría probar esa versión por Hölder para $p$ grande. En compacto fijo el peso se absorbe en la constante.
## 15 de diciembre de 2026 · Revisión de las matrices y tratamiento del borde de las hojas

[398](avances/398_matrices_con_dimension_creciente_y_muchos_origenes.md) y [dictamen favorable](avances/revision_398.md). Para $K\ge u^{a_2}$ y $k\le u$ consultas deterministas de semilla en $[-u,u]^2$, la distancia acotada Lipschitz de la lista a la de la hoja es $\le C/u$, uniformemente hasta el eje. Se cuenta cada pareja de extremos.

La revisión de [398] cubre la versión con la aclaración de uniformidad en $c$. Para A, [400](avances/400_pareja_del_corte_con_las_exigencias_exteriores.md) entra en revisión. La simetría de la tercera diferencia permite tratar la pareja vecina aun dentro de la esquina condicionada de [129, (3)]. El borde a pagar queda en la altura superior.
## 15 de diciembre de 2026 · Tasa de potencia uniforme de la semilla y nueva propuesta para la duración

[399](avances/399_potencia_uniforme_en_ventanas_crecientes_del_campo.md) y [dictamen favorable](avances/revision_399.md). En las unidades de [360], $\|\sup_\mathcal C|A^+-\mathcal L|\|_p\le C_{\mathcal C,p,c_0}K^{-\rho_p}$, $\rho_p>0$, para todo compacto de $s<t$ y $1\le p<\infty$ fijo. La uniformidad en $0<c\le c_0<1$ y fase es exterior. En ventanas crecientes hay además [399, (1)] con probabilidad de fallo de potencia y el divisor $1+(t-s)^{1/3}$ en los momentos.

Se comprobaron los cambios de unidad en cajas temporales de escala variable y la desintegración de los acoplamientos. La versión para crudos se restringe al acceso. En A se ensaya [401](avances/401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) con una lectura que sólo fija los datos exteriores del nodo. Aumentar el presupuesto hasta la escala $d$ se compensa con el precio puntual $b_0/d$ y permite ganar la razón de amplitudes en la duración de [373].
## 15 de diciembre de 2026 · Extracción de la pareja en el borde condicionada por visitas exteriores

[400](avances/400_pareja_del_corte_con_las_exigencias_exteriores.md) y [dictamen favorable](avances/revision_400.md). En los grupos de [370], la esquina $C_l$ de [129, (3)] satisface $\mathbb E|C_l-Z_r|\le C_\epsilon\ell^{-5/2+\epsilon}(l^{5/3}+H^{2/3})$ al extraer la pareja vecina aun con exigencias previas exteriores. Para $H\le\ell$ el borde admite todo $7/15\le\Gamma<2/3$.

Las dos familias de exigencias previas en la comparación son deterministas. La altura inferior ya no limita $\Gamma$ a $7/15$. Se ensaya $\Gamma=37/78$ con un retiro alto más temprano y la esquina de [344] a radio variable.
## 15 de diciembre de 2026 · El tope de la banda libre y la duración

[402](avances/402_inversion_de_la_duracion_con_pago_en_la_entrada.md) en revisión. Se verifican los pasos de [391] para $H\le\ell^3$ por [248] y [340]. Las dos orientaciones sólo requieren en la inversión el tope $2b$ en la izquierda y uno en la derecha. La detección en la raíz sí debe recuperar el cargo real al reoptimizar hasta la entrada de la banda. En [401] se precisó la regularidad que permite sustituir la lectura del nodo.
## 15 de diciembre de 2026 · La ganancia en la duración se conserva en la resta

[401](avances/401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) y [dictamen favorable](avances/revision_401.md). En las condiciones de [373], al retirar $R\ge\ell$ filas también en la duración se conserva la razón de amplitudes $b_0/b$. El precio de toda la diferencia de interacciones en [401, (2)] incluye ese factor.

La cuenta de cortes usa celdas mayores que $d^2$ por una potencia arbitrariamente pequeña. La lectura del perfil con puntos equiespaciados es exterior para cada nodo. En [402] se precisó la duración en $J$ y se distinguió el parámetro $d$ del paso temporal $d^2$. Se detectó además que en [344, §3] se puede explorar la escala de la separación $h$ antes de contar el número de ventanas de omisión.
## 15 de diciembre de 2026 · Reducir la multiplicidad de las ventanas de la esquina

[403](avances/403_bandas_a_la_distancia_de_las_dos_omisiones.md) en revisión. Bajo [344, §1] se ensayan las dos omisiones en bandas disjuntas de altura comparable con $\min(h,r)$, con presupuesto local sobre una banda de $r$ filas y exterior libre en una copia. La propuesta cambia $r^{10/3}$ por $r^2$ en la cota de la esquina. En caso de aprobación permite cruzar la restricción de la esquina para $\Gamma=37/78$.
## 15 de diciembre de 2026 · Alcance del pago de entrada y nueva prueba de activación

[402](avances/402_inversion_de_la_duracion_con_pago_en_la_entrada.md) y [dictamen favorable](avances/revision_402.md). Se extiende [391, (1)] a $\ell<H\le\ell^3$ en el marco de [340, §4], sin tope $\ell^{6/5}$ sobre $m$ ni condición de que los pasos $d,e$ superen $B$. Se conserva $B=o(s_M)$ y el margen de (1) sobre $2b$.

En las alturas menores que $\ell$ se encontró el cruce de $E-4a_e$ y $E+z_e-a_e$ en $x=1-3\Gamma$ para $\Gamma=119/246$. Para liberar ese cruce, [404](avances/404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) entra en revisión. El test se refleja antes de usar [136, §5] y se cobra una omisión en la cara opuesta a la malla de duración.
## 15 de diciembre de 2026 · La suma de la esquina alta admite bandas menores

[403](avances/403_bandas_a_la_distancia_de_las_dos_omisiones.md) y [dictamen favorable](avances/revision_403.md). En [344, §1] el costo de la esquina se reduce a $C_\epsilon\ell^\epsilon(\ell^{-2+2\gamma}r^2+\ell^{-5/2}l^{5/3})$. Para $h<r$ se usa el factor $(r/h)^{4/3}$ en vez de $r^{4/3}$ para cada pareja.

Con $r=\lceil\ell^{3/4}\rceil$ basta esta mejora en todo $x>99/100$ hasta $x=25/17$. Para la última retirada se puede prescindir de los pesos a partir de $x=23/17$, pagando el módulo de la diferencia de desplazamientos y la disjunción de la derecha.
## 15 de diciembre de 2026 · Duración con omisión opuesta y nuevo balance

[404](avances/404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) y [dictamen favorable](avances/revision_404.md). Para $H\le\ell$ en [391, §1] se incorpora $q_H=H/\ell$ también en los términos $(e/s_m)^4$ y $U'_e$ de la malla derecha, conservando $b/s_m$.

[405](avances/405_tres_correcciones_hasta_orden_79_sobre_34.md) en revisión con [balance racional](avances/balance_405.py). El candidato es $q=79/34$ con $\Gamma=25/51$. Los contactos en $x=0$ corresponden al residuo de la suma simple, los vecinos y la cuarta potencia. Para superar este punto interesa ganar el precio de un cambio al retirar visitas en la cuarta potencia.
## 15 de diciembre de 2026 · Paso a las tres cartas con tasa

[406](avances/406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) en revisión. Referencia común con los factores $\alpha,\lambda$ exactos en las tres cartas, en un dominio de potencia de $K$ por [399]. Tras sustituirlos por uno se propone la ventana de potencia de $\min(\ell,K)$ y las pérdidas espaciales del módulo de [383]. Para las tasas de [75] la pérdida de media potencia de la escala espacial es evitable comparando a un segundo horizonte polinómico con los mismos $\alpha,\lambda$. El tomo XXII incluye [393]–[399] y ya compiló y pasó el verificador.
## 15 de diciembre de 2026 · Tomo XXII revisado

[Matrices y paisaje de OSBD hasta el eje](avances/manuscrito_matrices.pdf) agrupa [393]–[399]. El [informe de integración](avances/revision_tomo_matrices.md) aprueba las 29 páginas y los enlaces tras explicitar las versiones de [397] y la raíz de las referencias de la línea de densidad fija. Hay símbolos que la extracción de texto pierde, comprobados gráficamente.
## 15 de diciembre de 2026 · Dos horizontes en una misma dirección

[407](avances/407_la_tasa_de_una_altura_y_las_pruebas_de_dos_extremos.md) en revisión con insumo [406]. En un cuadrado de cualquier potencia fija de $\ell$, se propone acoplar $d$ y $d_0=\lceil\ell^\nu\rceil\le d$ con precisión de cualquier potencia inversa fijada antes de $\nu$. Así se recuperan las tasas de [75] para una altura y de [66] para máximos con ambas puntas variables, con centros por dos medias. Alcance OSBD y visitas completas. La ley libre necesita argumentos propios.
## 15 de diciembre de 2026 · Cierre con la esquina y la duración revisadas

[405](avances/405_tres_correcciones_hasta_orden_79_sobre_34.md) y [dictamen favorable](avances/revision_405.md). $|g-g_3|+|T(\ell,U)|\le C_\epsilon\ell^{-79/34+\epsilon}$. Con $g_3$ y $\widehat b_\ell$ alcanzan $\nu<72/17$ y $0<a<72/89$ fijo para la altura y el campo en sus tres cartas. Igualdad y coeficiente total de cinco medios abiertos.

La verificación independiente de las 27 potencias concuerda en 472 evaluaciones. Para la integración editorial precisar en §2 que de [374, (2)] se toma la identidad telescópica y en §5 que el signo se usa con [161, §1] y [149].
## 15 de diciembre de 2026 · Todas las elecciones de los extremos en un acoplamiento

[406](avances/406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) y [dictamen favorable](avances/revision_406.md). En [326, (5)], para las escalas nominales y sin perturbaciones se obtiene una ventana de radio $R_N=\min(\ell,K)^{\theta/4000}$, con error absoluto $\le R_N^{-4}$ salvo fallo $C R_N^{-100}$. En cada compacto y en norma $p$ con piso se tiene $C(K^{-\theta d_p}+\ell^{-1/4+\epsilon})$ y los costos adicionales de [406, (4)]. Al conservar los factores exactos del paisaje se obtiene [406, (1)] con potencia en $K$ solo.

Se admite una unidad en los dos índices de la primera carta, útil para pasar a las pruebas de una franja en [407].
## 15 de diciembre de 2026 · Las pruebas de una franja y la ley puntual conservan la tasa

[407](avances/407_la_tasa_de_una_altura_y_las_pruebas_de_dos_extremos.md) y [dictamen favorable](avances/revision_407.md). Para OSBD y visitas completas en $d$ columnas sin cota superior, $\lambda\asymp\ell$ en el rango de [66], se conserva $C(\ell^{-\gamma}+d^{-2/3})$ para Kolmogórov, $W_p^p$ y momentos de ambos signos (los dos últimos con piso), $0<\gamma<1/2$. Se conservan las pruebas [75, (3)] y [66, (4)–(6)] y la norma de [75, (4)] para visitas con piso.

[407, §2] permite comprimir una franja a una altura de potencia fija a la precisión en $\ell$ que se haya pedido antes. La variación total se usa sólo para la referencia browniana. Por separado [408](avances/408_omision_y_nodo_malo_con_testigos_distintas.md) en revisión de A. Se amplifica la separación de la derecha de $b$ a $d$, se retira la banda de la omisión izquierda y se completa el costo hasta $s_m$ representando la pareja de salida común por una sola testigo con condición sobre su prefijo. Con omisión derecha se usa primero [136, (6)] y se reoptimizan los sufijos de las testigos de presupuesto grande antes de sustituir la banda pequeña.
## 15 de diciembre de 2026 · Diferencia en un índice de la suma de productos

[409](avances/409_resta_de_pesos_en_un_nodo_alejado_de_la_lectura.md) en revisión, con [408] como lema. En (7) se vuelve al cambio de variable del índice donde se resta un peso, con todos los demás pesos a distancia al menos dos y la misma selección. Al retirar las condiciones antes del cambio y aplicarlas al final se requiere un corte relevante en los dos índices. El candidato es $q_R/Q_H$ adicional en los precios de nodo malo y vecino a todo orden fijo.
## 15 de diciembre de 2026 · Dos revisiones positivas para la resta de etapas

[408](avances/408_omision_y_nodo_malo_con_testigos_distintas.md) y [dictamen favorable](avances/revision_408.md). El precio $b/s_m$ de la disjunción derecha se conserva con una omisión izquierda en $R$ filas y un par de salida común, aun en posiciones distintas. Se gana $q_R(d/s_m)^4$ con la opción de otra omisión a la derecha. La omisión izquierda exige déficit local pequeño. [409](avances/409_resta_de_pesos_en_un_nodo_alejado_de_la_lectura.md) y [dictamen favorable](avances/revision_409.md). En la resta de [389] y su extensión de [405], el nodo malo y el vecino en el error de la malla llevan además $q_R/Q_H$. El resto de orden $n$ conserva su precio anterior. Se comprueba el déficit local de [408] entre los cortes de la banda de la omisión.

El cálculo exploratorio con [409] propone $\Gamma=8/15$, $q=71/30$, a condición de extender las etapas bajas y mejorar el costo de la duración simple. Para las etapas altas, una única retirada como en [405] deja sin margen el cruce de $T_d=1$ y el segundo orden cerca de $x=1.4$. Se propone retirar por etapas también allí, con (8) de [405] mientras sea suficiente y (7) de allí a continuación.
## 15 de diciembre de 2026 · Conteo de ventanas y soporte para la duración

[410](avances/410_ventanas_temporales_separadas_para_un_grupo_retirado.md) y [411](avances/411_soporte_de_las_sumas_parciales_al_elevar_el_sufijo.md) en revisión. En una retirada con $m\asymp R$ y $H\le\ell$ se separan ventanas por franjas de tiempo deterministas en cada fila. La independencia se utiliza sólo entre ensayos restringidos, sin la selección. Para la duración se reemplaza la selección por la existencia de un corte de déficit $K s_H$ en la raíz completa antes de elevar la cara posterior en la separación a déficit $20b$.
## 15 de diciembre de 2026 · Cobertura de las alturas bajas

[410](avances/410_ventanas_temporales_separadas_para_un_grupo_retirado.md) y [dictamen favorable](avances/revision_410.md). Para $H\le\ell$, $m\asymp R$ con los márgenes de [410], $\mathbb E N_R\le C_\epsilon\ell^\epsilon q_H(R/H)^{1/3}$ y $N_R\le\ell^\epsilon$ salvo fallo arbitrario. Se obtiene el precio de [410, (2)] incluyendo las alturas pequeñas. [411](avances/411_soporte_de_las_sumas_parciales_al_elevar_el_sufijo.md) y [dictamen favorable](avances/revision_411.md). Con $H\le\ell$ y $m^3/H\ge\ell^\omega$ en [404] se incorpora $q_H$ también al costo de $U_d$ de la duración. Se conserva la cadena a déficit ampliado en la elevación.

El [balance racional de 412](avances/balance_412.py) produce 77 vértices y 1368 evaluaciones para $\Gamma=8/15$ con cortes en $3/10$, $12/25$ y $6/5$. Contacto en $x=Y=0$ entre suma simple y nodo malo. Resta documentar y revisar la deducción completa.
## 15 de diciembre de 2026 · Tomo XXIII revisado y balance en todas las alturas

El [tomo XXIII](avances/manuscrito_retiros.pdf), con [400]–[405] y las dos precisiones de portada, recibió [dictamen editorial favorable](avances/revision_tomo_retiros.md). [412](avances/412_retiradas_hasta_la_escala_del_grupo_y_orden_71_sobre_30.md) y [programa](avances/balance_412.py) en revisión adversarial. Candidato $q=71/30$, $a<43/53$. El límite por la derecha de $J_2$ en $x=0,Y<0$ se cobra con $P_2=1$ e impone un margen de sólo $1/150$. Se verificaron las dos ramas. En $x=Y=0$ el equilibrio entre el nodo malo y la suma simple agota la libertad de $d$.
## 15 de diciembre de 2026 · Ventana para los pagos conjuntos en las puntas

[413](avances/413_pagos_en_las_dos_puntas_en_ventanas_crecientes.md) en revisión. Se usa la separación $|u-v|\ge\delta_0(|u|+|v|)$ de los desplazamientos de las puntas para cobrar por [361] el descuento necesario aun si la ventana, la altura libre y la pendiente de los pagos crecen. Las dos inclusiones aproximadas de los casi máximos requieren la comparación del candidato en el mismo par y el recorte antes de comparar los supremos.
## 15 de diciembre de 2026 · Perfiles con tasa y selección sin leer una pieza

[413](avances/413_pagos_en_las_dos_puntas_en_ventanas_crecientes.md) y [dictamen favorable](avances/revision_413.md). En [399] con $R=X^{1/4}$ se conserva la tasa para todos los pagos de dos puntas con $f(0,0)=0$, techo $X+\sqrt X (|u|+|v|)$ y soporte en $|u-v|\ge\delta_0(|u|+|v|)$. Incluye toda la clase de [362]. Las inclusiones de los casi máximos suman al déficit en unidades de $a_T$ el doble del error de acoplamiento.

[414](avances/414_seleccion_en_los_relojes_exteriores_a_una_pieza.md) en revisión. El test del conteo de omisiones de una pieza de $h\asymp(a/\sqrt\ell)^3$ filas puede usar el resto del grupo derecho salvo los márgenes de esa pieza. El perfil con la banda retirada a mitad del sufijo tiene error $O_{\log}(a)$ en todo corte de déficit de ese orden. En el residuo de interpolación de la malla se espera ganar $(a/s_m)^4$ en el soporte.
## 15 de diciembre de 2026 · Selector por piezas y telescopado de la suma simple

[414](avances/414_seleccion_en_los_relojes_exteriores_a_una_pieza.md) y [dictamen favorable](avances/revision_414.md). Al quitar una banda interior del sufijo de $O(r)$ filas con $r\asymp(a/\sqrt\ell)^3$, la selección para cada pieza usa sólo los exteriores y los nodos de la otra paridad. La brecha pequeña en un nodo seleccionado cuesta $(a/s_m)^4$ y se puede cobrar además $R_0/\ell$ por una omisión a déficit local pequeño.

[415](avances/415_el_conteo_centrado_bajo_las_diferencias_segundas.md) en revisión. Propuesta para $X_J=N_J-p|J|-p'(V_J-\lambda|J|)$ y la suma simple completa de [125]. Al interpolar a paso doble se transfiere la diferencia segunda sin aproximar el peso binomial más de una vez. El residuo exige un nodo malo a escala $a$ con corte de déficit $O_{\log}(a)$ en la raíz reducida de la pieza. La pérdida del pivote al usar piezas de $r$ filas se paga con la cuarta potencia de [414]. Los costos de $D_J-\kappa_D N_J$ y de las duraciones quedan aparte.
## 15 de diciembre de 2026 · Cierre de 71 sobre 30

[412](avances/412_retiradas_hasta_la_escala_del_grupo_y_orden_71_sobre_30.md) y [dictamen favorable](avances/revision_412.md). Las tres correcciones explícitas de [161] tienen resto $O_\epsilon(\ell^{-71/30+\epsilon})$ en $g$ y la misma cota para $T(\ell,U)$ de [265]. Para altura y campos basta $0<a<43/53$ fijo. En las cartas se usa [115, (2)] por separado para la pendiente.

[Programa racional](avances/balance_412.py) y demostración revisados. Se cotejaron las 1368 evaluaciones con un cálculo independiente por caras y los 24 máximos de la tabla. En las fronteras se ensayan los dos límites sin ampliar los rangos de los lemas. En $x=Y=0$ se alcanzó la igualdad en las cotas para la suma simple y el nodo malo. La estrategia de [414]–[415] busca separar esas dos restricciones.
## 15 de diciembre de 2026 · Separación del contacto de 71 sobre 30

[415](avances/415_el_conteo_centrado_bajo_las_diferencias_segundas.md) y [dictamen favorable](avances/revision_415.md). Para $X_J=N_J-p|J|-p'(V_J-\lambda|J|)$ la suma completa de orden uno satisface $|\mathbb E S X_J|\le C_\epsilon\ell^\epsilon q_H\mathfrak p\{m^{-2/3}b_0/s_m+H^{-2/3}(b_0/b)T_d^2\}$. Siempre vale $\mathfrak p=1$ y se admite $\mathfrak p=R_0/\ell$ bajo la hipótesis de omisión de §1 a todas las escalas.

En $m\asymp H$ desaparece de la parte lineal el factor $s_m/d$. [416](avances/416_dos_extensiones_para_retiradas_menores_que_ell.md) en revisión, con el número de ventanas de [410] para $H>\ell$ y la extensión de [401] bajo $B_H\le\ell^{-\rho}\sqrt\ell R$. El balance preliminar permite intentar $\Gamma=5/9$ si se conserva $\widetilde Z_H(q_H z_R)$ de [410] y se acorta la altura de calibración un factor $\ell^\delta$ arbitrario.
## 15 de diciembre de 2026 · A través de la transición de R por la densidad inversa

[416](avances/416_dos_extensiones_para_retiradas_menores_que_ell.md) y [dictamen favorable](avances/revision_416.md). Para $\ell<H\le\ell^{7/5}$ en [389] y $m\asymp R$, hay $\le\ell^\epsilon(1+q_H(R/H)^{1/3})$ ventanas con cambio salvo fallo arbitrario. Con los cargos de [373], [401] admite $R\ge\ell^\rho$, $B_H\le\ell^{-\rho}\sqrt\ell R$.

No se identifican los pesos con cargos iguales y proyección al final del prefijo con los de cargos por longitud y proyección en la entrada. [417](avances/417_separacion_del_conteo_en_la_suma_simple_de_las_retiradas.md) está en revisión. El [balance racional de 418](avances/balance_418.py) permite $\Gamma=5/9$ con 74 vértices y 1289 evaluaciones. Se acorta la calibración en una potencia arbitraria para conservar $\rho<1$ en [403].
## 15 de diciembre de 2026 · Separación de las selecciones y nuevo balance

[417](avances/417_separacion_del_conteo_en_la_suma_simple_de_las_retiradas.md) y [dictamen favorable](avances/revision_417.md). La interacción de [412, (5)] tiene la cota de [417, (1)]. En la primera suma se paga $q_H\mathfrak p b_0 m^{-2/3}/s_m$ por el conteo con tangente y $q_H T_d(d/s_m) P_2/s_H$ por el costo menos conteo. Se verificó la omisión local de [415] en todas las escalas y la segunda selección para $Y_J$.

[418](avances/418_el_orden_43_sobre_18_con_tres_correcciones.md) y [balance](avances/balance_418.py) en revisión independiente. La regla para el último par varía en $x=12/25$ y el paso de duración en $x=-1/4$. En el extremo de calibración $H\asymp\ell^{8/3-\tau}$ se toma $\rho=1-\tau$, con $\tau>0$ arbitrariamente pequeño. En densidad fija se volvió a consultar el 15 de diciembre la sección de semirrecta y el intento de probar que el precio cero es interior. La mejora cuantitativa prevista en B para el lado de precio no positivo se puede enunciar sin esa existencia.
## 15 de diciembre de 2026 · De la localización en filas al déficit de un sufijo largo

[419](avances/419_precio_negativo_y_casi_maximos_en_las_dos_puntas.md) en revisión. En el lado negativo el módulo discreto de [383] permite absorber el costo de la primera celda y obtener distancia transversal $O_{\epsilon,p}((1+\lambda)^{-2+\epsilon})$ para los óptimos con penalización $\lambda$. Para recuperar el déficit de [61, (2)] sin grado se busca concentración exponencial de los pesos con centro físico. En la cota inferior la concatenación con cortes fijos falla por la unión de los problemas de acceso cuando hay demasiados bloques. Se propone reservar parte de la duración y consumirla sólo en los bloques sin acceso, reiniciando en filas independientes.
## 15 de diciembre de 2026 · Dictamen de 43 sobre 18 y concatenación con reserva

[418](avances/418_el_orden_43_sobre_18_con_tres_correcciones.md) y [dictamen favorable](avances/revision_418.md). Se probó $|g-g_3|+|T(\ell,U)|\le C_\epsilon\ell^{-43/18+\epsilon}$. Los tres términos explícitos de corrección dan $0<a<13/16$ fijo para altura y campos, usando aparte [115, (2)].

[Programa](avances/balance_418.py) reproducido con una segunda partición exacta. Coinciden los 26 máximos y las 1289 evaluaciones. Borde y coeficiente de orden $5/2$ abiertos. En B [420](avances/420_concatenacion_de_visitas_con_reserva_temporal.md) está en revisión. En cada pieza que falla se usa el tiempo de avance por las primeras marcas posteriores. El costo conjunto de esos tiempos y del déficit tiene una cota exponencial en unidades de $\sqrt\lambda h$ con esperanza del exceso $O(h^{-2/3})$ para piezas de $h$ filas. Se propone la potencia $2/5$ para la desviación relativa inferior.
## 15 de diciembre de 2026 · Módulo espacial y una vía más fuerte para la concentración

[419](avances/419_precio_negativo_y_casi_maximos_en_las_dos_puntas.md) y [dictamen favorable](avances/revision_419.md). Con un pago a lo sumo $-\lambda D$ en el cono de dos puntas de [413] y pago cero al centro, la ventaja en unidades de $a_T$ cuesta $O_{\epsilon,p}((1+\lambda)^{-1+\epsilon})$ y los casi máximos de déficit $h$ exigen $D\le Z(1+\lambda)^{-2+\epsilon}+C h/(1+\lambda)$ uniformemente en compactos. Para $c\to0$ el origen del plano o cualquier perfil intermedio está a $O_{\epsilon,p}(K^\epsilon)$ filas.

Relectura de ../notas/C/OSBD_covarianzas_KPZ.md, §2, 980be04acc11db79, tomo III cap. 61 y revisión del §9. Al sustituir el factor $1+|r|$ para precios negativos por la dominación de los gradientes desde la recta de precio cero, el cambio determinista de tiempo parece dar concentración uniforme incluso para perfiles deterministas con cota unilateral al gradiente. Como la cuña no tiene ese control, se propone comparar por cruce con una semirrecta de pendiente fija y estimar el precio adicional en el equilibrio auxiliar de [247]. Se busca así mejorar la potencia $2/5$ de [420] al exponente $1/2$ para los dos signos.
## 15 de diciembre de 2026 · Reserva temporal y perfiles de gradiente acotado por arriba

[420](avances/420_concatenacion_de_visitas_con_reserva_temporal.md) y [dictamen favorable](avances/revision_420.md). Para $d\ge1$, $\lambda\ge\lambda_0$ y $1\le x\le d$, el peso crudo de visitas en $d$ columnas y tiempo $d\lambda$ supera $d g(\lambda)-C\sqrt\lambda d(x/d)^{2/5}$ en el sentido de cota inferior, salvo probabilidad $e^{-x}$. No hay restricción de crecimiento de $d$.

La primera marca posterior al fallo permite reiniciar cada pieza en la misma ley. El dictamen incluye el control del costo temporal sin una unión sobre piezas y la deducción de $|g(\mu)-\mu|\le C\sqrt\mu$ usando una columna. Se mantiene el proyecto de una cota exponencial más precisa con el semigrupo inverso.
## 15 de diciembre de 2026 · Semigrupo inverso con cota unilateral

[421](avances/421_concentracion_con_cota_unilateral_del_gradiente.md) en auditoría. Para el perfil real sobre una recta o una semirrecta con $\eta_i(0)\le a$, $a\ge0$ fijo, el salto medio a todo tiempo se domina por la recta de gradiente $a$. El cambio de tiempo con esa constante común propone el exponente $t(e^{B_a\theta}-1-B_a\theta)$ para la transformada centrada y una cota unilateral centrada en la velocidad para $r\le a$. Queda tratar la falta de acceso de la semilla.
