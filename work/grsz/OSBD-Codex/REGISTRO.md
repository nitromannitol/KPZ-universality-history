# Registro de investigación

## 2026-12-12 · Punto de partida

- **Objetivo principal.** Universalidad KPZ de la altura de OSBD en dirección macroscópica.
- **Última nota.** [I] §§10 y 13. Bajo (CU), [G] (Pol) y la implicación directa de [I] (Vacio) dan una cola exponencial para la primera discrepancia a escala $\delta^{-\gamma_0}$ con algún $2<\gamma_0<3$. El valor de $\gamma_0$ no es explícito.
- **Próxima pregunta.** ¿Puede probarse (Objetivo) a escala $\delta^{-2}$ mediante las dos corrientes estacionarias vistas en una sola fila? Ver `PRIMER_PROBLEMA.md`. La ficha contiene deducciones de arranque para revisar. Sigue abierta la estimación de los intervalos largos.
- **Pendientes independientes.** Regularidad de la forma (CU), identificación del coeficiente bajo las hipótesis físicas y convergencia de la altura y del campo. La frontera de accesibilidad es un observable diferente.
- **Rutas descartadas.** Ver [D] §§4–6 antes de reutilizar las hipótesis (C1), (CI) o (CPo) de los documentos previos.
- **Verificaciones de la entrega.** Las comprobaciones de [A] e [I] reprodujeron los resultados indicados en el README. La compilación o los ejemplos finitos no certifican las pruebas probabilísticas.

## 2026-12-12 · Predicción de una fila y extremos de los huecos

- **Resultado bajo (CU), localmente uniforme.** [Predicción de una fila](avances/prediccion_fila.md) §§1–5 caracteriza (Objetivo) por el ajuste de $m^{1/3}(q_m^r-v(r))$. Aquí $q_m^r$ predice $1+(\eta_m^r)^+$ en un instante ordinario dada la corriente de la fila cero. Basta incluso la cota superior de correlación de §5, que sólo pregunta si un incremento de entrada excede su media. [Cruce de óptimos](avances/auditoria_vacio.md) §§1–5 prueba el sentido difícil de (Vacio) sin la segunda línea, (Pol) ni [I] §7. El §6 verifica (TransQ) a horizonte finito.
- **Colas.** [Balance de esperas](avances/colas_palm.md) §§1–2 da (Par), (Ord) y (Flujo) sin renovación. Bajo (CU), [Palm por unidad y por longitud](avances/palm_unidades.md) demuestra intensidades por evento comparables a $\delta$, (PesoT) y olvido exponencial uniforme (MemG) incluso en ambos extremos del intervalo ordinario. Falta controlar la diferencia de las dos esperas proyectadas en intervalos largos, véase (Obs).
- **Alternativas bajo (CU).** [Característica](avances/caracteristica.md) obtiene (Franja) en caso de fallo y varianza $O(\delta T)$ para la martingala del observador. [Tres clases](avances/segunda.md) relaciona el problema con la duración previa a un adelantamiento y el conteo temporal (17). El flujo neto no controla ese conteo.
- **Abierto.** Sigue vigente $2<\gamma_0<3$ de [G] e [I]. No se obtuvo una potencia mejor. Próximo intento en [Predicción](avances/prediccion_fila.md) §§6–7. ¿Puede probarse (Pos) a $m=\lceil A\delta^{-3}\rceil$ para algún $A$ fijo, o la cota de cancelación (Ruido) en promedio? Son condiciones suficientes pendientes. La positividad para cada $m,\delta$ fijos no da (Pos).

## 2026-12-12 · Vaciado de la fila y límites de la aproximación

- **Abierto.** [Objetivo](avances/objetivo.md) §§1–2. Bajo (CU), (Vaciado) expresa el exceso de la brecha de Palm por evento mediante la intensidad condicional de vaciado y la espera de entrada, con error $O(1/t)$ uniforme. En [eventos.md](avances/eventos.md) se prueba que la invariancia aproximada en ventanas y los flujos correctos todavía admiten huecos largos. El inventario del ejemplo falla a orden $\delta^2$.
- **Métodos revisados.** [Revisión](avances/revision.md) §§1–3 registra el fallo de la asociación negativa para tasas desde datos deterministas y [iteracion.md](avances/iteracion.md) identifica la pérdida al repetir el remuestreo de [G]. Siguiente paso en [multilineas.md](avances/multilineas.md), comparar las velocidades de períodos $N$ y $2N$ en un mismo máximo de alturas. ¿Cuánto contribuyen las marcas simultáneamente decisivas en las dos copias?

## 2026-12-12 · Contactos en dos períodos

- **Último lema firme.** [Objetivo](avances/objetivo.md) §3 obtiene $v_{2N}-v_N=N\,\mathbb E\min(p_0,p_N)$ sin (CU), con dos perfiles estacionarios independientes de períodos $2N$ y $N$, el segundo reflejado. Bajo (CU), [multilineas.md](avances/multilineas.md) (Anillo) relaciona la presión con el sesgo de la recta y la velocidad periódica. Para la cota crítica bastan períodos diádicos y torsiones enteras. [eventos.md](avances/eventos.md) §9 muestra además que calibrar sólo el primer inventario no basta en la construcción auxiliar.
- **Abierto.** ¿Cómo acotar por $C/N^2$ el tamaño medio de contacto común en (DosSitios)? El primer momento de un contacto es de orden $1/N$, pero ambos consultan el mismo máximo. La tasa anterior sólo da $C/N^{1+2/\gamma_0}$.

## 2026-12-12 · Un corte, dos torsiones y el error con signo

- **Último lema firme.** [Objetivo](avances/objetivo.md) §4 prueba (Costura) para períodos y pendientes distintos. En períodos consecutivos sale $v_{N+1}-v_N=-\operatorname{Cov}(\eta_0,W)$. A pendiente $k/(N+1)$ separada de enteros, (CostoAbs) prueba una pérdida de al menos $c/N$ al tomar módulos, aun restando el centrado de traslación. [Revisión](avances/revision.md) §4 recoge también las restricciones de [multilineas.md](avances/multilineas.md) §§7–8 y [etiquetas_anillo.md](avances/etiquetas_anillo.md).
- **Abierto.** ¿Se puede cancelar ese término de orden $1/N$ cambiando el centrado con la pendiente o al promediar sobre torsiones vecinas? No se dedujo (Cortes) ni se mejoró el exponente.

## 2026-12-12 · El corte por altura

- **Último paso firme.** [Objetivo](avances/objetivo.md) §5 reduce (Objetivo) al ajuste difusivo de la cuenta binaria de filas que necesitan una marca nueva al cambiar de nivel. La ley es Palm por unidad de altura. (Edad) y (PruebaAct) justifican el retorno a origen ordinario sin una estimación previa de presión. (DosAct) prueba agrupamiento a cada distancia fija si la velocidad es suficientemente grande. [Revisión](avances/revision.md) §5 detalla los condicionamientos.
- **Abierto.** ¿Cómo controlar la suma de los indicadores $S_i(0)$ bajo (Nivel)? Por (Inversa) la suma centrada de diferencias negativas da el mismo criterio. La identidad marginal (LapAct) no cuantifica la dependencia a distancia.

## 2026-12-12 · Una diagonal y sus innovaciones

- **Último lema firme.** [Objetivo](avances/objetivo.md) §6 obtiene (RuidoDiag), con constante $3/4$ para la varianza de cualquier suma ponderada finita de errores de predicción entre diagonales. (Reinicio) reduce la prueba suficiente al ajuste de pesos entre uno y dos en los sitios con $T_i(d+i)<T_{i-1}(d+i-1)$. [Revisión](avances/revision.md) §6 registra la auditoría de estos pasos parciales.
- **Abierto.** ¿Puede controlarse la fluctuación de las posiciones ponderadas de reinicio? [signos.md](avances/signos.md) §7 aísla en el corte horizontal una suma de curvaturas de varianzas. [actividad_inversa.md](avances/actividad_inversa.md) §5 explica por qué el orden de los conteos de servicio no se transmite a todas las brechas de salida.

## 2026-12-12 · Orden de una brecha de salida

- **Último lema firme.** [Objetivo](avances/objetivo.md) §7. Al insertar tiempo antes de un salto de entrada aumenta en sentido amplio la media de cada brecha de niveles después de dos filas. El orden de una actividad se prueba por (DosFilas), aunque [actividad_inversa.md](avances/actividad_inversa.md) §5.1 descarta el orden del vector de brechas. Se registra el ensayo de extensión en [revisión](avances/revision.md) §7.
- **Abierto.** ¿Se mantiene el orden para la esperanza de una sola actividad al iterar filas? El término de la competidora deja de tener signo. En los anillos, [multilineas.md](avances/multilineas.md) §§11–14 obtiene control sobre desplazamientos del máximo y momentos de los saltos bajo sesgo de contacto. Falta la coincidencia de dos contactos a distancia $N$.

## 2026-12-12 · Dos máximos vistos en un umbral común

- **Último paso firme.** [Objetivo](avances/objetivo.md) §§8–9 obtiene (MasaVertical) con la potencia previa de [G] y un control en cero mediante (Separacion) y (Cero). Para dos ventanas opuestas basta que al separar los relojes reflejados hasta $T=N/200$ el máximo de los dos valores terminales aumente en media a lo sumo una constante. El costo es $D_{I,T}(0)$ de (DosMax). [Multilíneas](avances/multilineas.md) §§15–18 y [saltos](avances/salto_critico.md) controlan tamaños y promedios de contactos. [Revisión](avances/revision.md) §8 registra el fallo del argumento por promedios.
- **Abierto.** ¿Se puede controlar la integral de la covarianza condicional de los dos indicadores al mismo umbral? Bajo (CU) el promedio en dos umbrales y el producto de contactos en el interior mejoran al usar sectores de relojes disjuntos. No se ha mejorado aún $\gamma_0$ para la primera discrepancia.

## 2026-12-12 · Orden en varias filas y área de un mayorante

- **Últimos pasos firmes.** [Objetivo](avances/objetivo.md) §§9.4–10 y [tres_filas.md](avances/tres_filas.md) §4. Para $m$ filas el orden de una brecha de nivel $k$ vale si el salto de entrada llega por lo menos a $k-m$. [Multilíneas](avances/multilineas.md) §§19–20 elimina la pérdida $\varepsilon$ en (Interior) y prueba (AreaPico) por una segunda diferencia. [Revisión](avances/revision.md) §9 recoge los controles independientes.
- **Abierto.** El área $I_N$ de (SobreN) está acotada por $C N^{-2(p-2)/(p+1)}$. Cualquier mejora de esta potencia para $p<3$ mejoraría la de distancia. En las colas, ¿se puede comparar la actividad usando los tiempos de llegada desde una sola semilla al invertir las marcas de las $m$ filas?

## 2026-12-12 · Presión a número fijo de filas y tiempo libre

- **Últimos pasos firmes.** [Objetivo](avances/objetivo.md) §§10–12. (MinNivel) y (Respuesta) identifican por inversión de listas el efecto de alargar una brecha sobre la actividad media. [Tres filas](avances/tres_filas.md) §§5–8 obtiene el orden hasta déficit $m+1$ y una obstrucción a separar los dos términos de la inducción siguiente. (PresTiempo) identifica la presión dual por $P(b,r_b)=b v(r)$. (MediaTiempo) reduce la potencia cúbica a un sesgo $O(m^{1/3})$ en el tándem con entrada determinista $v(r)t$. (DosSesgos) e (Inventarios) dan dos formas de medirlo. [Revisión](avances/revision.md) §10 registra el alcance de la inversión.
- **Otra reducción bajo (CU).** [Cruces](avances/cruces.md) (CovGrande) muestra que un fallo requiere covarianza condicional de orden $(N^2/T)^2$ entre dos máximos calculados con el mismo ruido y máscara, con probabilidad separada de cero para $N^{4/3}\le T=o(N^{3/2})$. Véanse [Multilíneas](avances/multilineas.md) §§20–22 y [Revisión](avances/revision.md) §11.
- **Abierto.** ¿Puede controlarse el sesgo de (Inventarios) a través de la relajación temporal de la salida de la entrada lineal? Sigue sin demostrarse una mejora de la potencia previa de [G].

## 2026-12-12 · Supervivencia en dos futuros y tres perfiles de un mismo período

- **Últimos pasos firmes.** [Objetivo](avances/objetivo.md) §13 reduce la potencia $p$ a una cota $O(t^{-3(p-1)/(2p)})$ para el producto medio de las amplitudes máximas que conserva una misma marca insertada en dos futuros independientes desde el mismo equilibrio. En el extremo basta $O(1/t)$. Se probó la localización de la energía sin pérdida logarítmica. [Inclinación temporal](avances/inclinacion_temporal.md) (FilaInclinada) identifica a parámetro fijo la interfaz de [D] a partir de la entrada lineal. [Revisión](avances/revision.md) §§12–13 distingue pesos y órdenes de límites.
- **Anillo bajo (CU).** [Multilíneas](avances/multilineas.md) §24 (Difusion) reduce la presión cúbica a $\mathscr D_P=O(P^{-1/2})$ para el coeficiente de varianza de una altura en tiempo largo. Es un segundo momento estático de contactos de tres perfiles independientes de un mismo período. Se puede estudiar sin las máscaras de los §§18–23.
- **Abierto.** ¿Cómo se controla la coincidencia entre dos elecciones de origen dadas las mismas alturas iniciales? ¿Se puede usar para ello el transporte de las etiquetas de masa uno de los dos lados de la pendiente? No se obtuvo todavía una potencia mejor de distancia.

## 2026-12-12 · Covarianza entre pendientes próximas en un anillo

- **Último lema firme.** [Objetivo](avances/objetivo.md) §14 acota sin (CU) la norma cuadrática de la segunda diferencia de las respuestas armónicas por siete veces el paso en masa por la segunda diferencia de las velocidades. Bajo (CU), (VentanaCov) implica que si falla la potencia cúbica hay ventanas de masas de ancho mucho mayor que $\sqrt P$ en que **todos** los pares de alturas tienen covarianza por unidad de tiempo mucho mayor que $1/\sqrt P$. [Revisión](avances/revision.md) §14 recoge la revisión independiente y las notas [contacto inclinado](avances/contacto_inclinado.md), [amplitud](avances/amplitud.md) y [orden de la semilla](avances/semilla_orden.md).
- **Abierto.** Basta obtener un par con covarianza $O(1/\sqrt P)$ en cada ventana de $\lceil\sqrt P\rceil+1$ masas consecutivas. ¿Pueden controlarse los contactos entre pendientes por el transporte de orígenes de trayectorias y el orden de las unidades de discrepancia intermedias?

## 2026-12-12 · Coincidencia de dos ganadores sin ponderar la amplitud

- **Últimos lemas firmes.** [Objetivo](avances/objetivo.md) §15 y [afinidad](avances/afinidad.md) dan (CercaDos) sin (CU). Admitir profundidad $z$ en las dos máscaras cuesta a lo sumo $C_\theta e^{2\theta z}\mathscr D_P$ para todo $\theta>0$. En §16 bajo (CU), (AmplitudDos) controla las ganancias altas con error exponencial relativo. En masas enteras $\mathscr D_P$ es comparable a la probabilidad de coincidencia de dos ganadores, aun exigiendo unicidad en ambos máximos. Véanse [revisión](avances/revision.md) §§15–16 y [corrimiento](avances/corrimiento.md).
- **Abierto.** ¿Cómo se obtiene $O(P^{-1/2})$ para esa probabilidad? [Marcadores](avances/marcadores.md) y [vueltas](avances/vueltas.md) permiten pagar por curvatura los contactos de dos pendientes cuando ambos cambios de origen cruzan una fracción estricta de las clases interiores. Falta el caso en que uno de ellos cruza todas. El control periódico de las amplitudes tampoco elimina por sí solo el peso sobre los dos futuros de duración finita en §13.

## 2026-12-12 · Sesgo del pasado y difusión de una sola unidad

- **Últimos lemas firmes.** [Objetivo](avances/objetivo.md) §17 da cola exponencial uniforme del gradiente a todo desplazamiento determinista del sitio elegido por dos contactos. Usa el control polinómico (Profundidad) de [afinidad](avances/afinidad.md). En §18, bajo (CU), (Separar) obliga a dos pendientes de una ventana mayor que la de §14 a tener respuestas diferentes en segunda norma si falla la presión. (EtiquetasMedias) equivale a la potencia $p$ y mide la varianza por unidad de tiempo del número de avances de una sola discrepancia, en el anillo de período $P$. [Revisión](avances/revision.md) §§17–18 recoge la auditoría y el condicionamiento por bandas.
- **Abierto.** Para $L=\lceil\sqrt P\rceil$, ¿se cumple $\sum_{j=k}^{k+L-1}\mathcal T_j\le C_K P$? Cada $\mathcal T_j$ es la varianza asintótica a período fijo de la etiqueta entre las masas $j,j+1$. En un fallo haría falta una media mucho mayor que $\sqrt P$ en una ventana de ancho también mucho mayor. Falta el mayorante. No hay aún una mejora probada de $\gamma_0$.

## 2026-12-13 · Dos marcas separadas por un intervalo de relojes ocultos

- **Últimos lemas firmes.** [Objetivo](avances/objetivo.md) §19 prueba (EnergiaExtremos) y, bajo (CU), (DosExtremos). Si falla la presión, se detecta competencia entre dos marcas alejadas de la dirección característica, aun promediando todos los relojes entre sus tiempos y usando pruebas independientes en cada extremo. [Etiqueta y marcador](avances/etiqueta_marcador.md) §4 da la versión puntual de la equivalencia de §18. [Rival móvil](avances/rival_movil.md) y [amplitud](avances/rival_amplitud.md) controlan los casi empates lejanos en la escala de tiempo disponible. Véanse las revisiones y los resultados sobre huecos bajo sesgo en [revisión](avances/revision.md) §19.
- **Abierto.** ¿Se puede acotar la parte competitiva $\Lambda(s)$ por $C_K/P$ para $P^{4/3}\ll s\ll P^{3/2}$? Bastaría (VentanaExtremos). No se probó aún una mejora de exponente. En la recta se retoma el criterio de §13 para retirar el peso de las amplitudes.

## 2026-12-13 · Supervivencia sin amplitudes en la recta

- **Último paso firme.** [Objetivo](avances/objetivo.md) §20. (DosArboles) retira del criterio de §13 la amplitud y la marca de ensayo. Bajo (CU) basta que dos cortes iniciados en $0,1$ permanezcan separados hasta $s$ en dos futuros independientes desde la misma entrada ordinaria con probabilidad conjunta $Q_r(s)\le C_K/s$. [Revisión](avances/revision.md) §20 registra la auditoría de este resultado parcial.
- **Abierto.** [Descendientes](avances/descendientes.md) estudia esos cortes por filas. ¿Cuánto se gana al ponderar la supervivencia por la longitud del intervalo de descendientes en una ventana de destinos? Falta un control de los dos futuros. No se obtuvo aún la potencia cúbica.

## 2026-12-13 · Familias y número de orígenes distintos

- **Últimos lemas firmes.** [Objetivo](avances/objetivo.md) §21 prueba (Familias) bajo (CU). Basta controlar la coincidencia de orígenes de dos destinos uniformes en una ventana de largo $L=\lceil T^{2/3}\rceil$ con entrada común y dos futuros independientes. Se pide $\int_0^T M_L(s)\,ds\le C_K L^2$. (Fusion) da el balance en un solo futuro. En §22 (DensidadMonge) da $\lambda_r(s)\le C_K s^{-(p-1)/(2p)}$ con cualquier potencia $p$ disponible. Véanse [revisión](avances/revision.md) §§21–22 y [descendientes](avances/descendientes.md) para la versión por filas y los certificados disjuntos.
- **Abierto.** ¿Cómo excluir que el anillo de período $P$ pierda la dependencia de toda entrada, salvo la constante de altura, en tiempo $o(P^{3/2})$? El conteo de un solo futuro no controla el producto condicional. Sigue pendiente una mejora del exponente de distancia.

## 2026-12-13 · Sincronización del anillo y energía de umbrales

- **Últimos pasos firmes.** En [objetivo](avances/objetivo.md) §§23–24 y [sincronización](avances/sincronizacion.md) §§1–6, (Opuestos) equivale bajo (CU) a la potencia de presión. Basta excluir que dos destinos opuestos desde la recta tengan el mismo origen con probabilidad tendiendo a uno en tiempos $P^{4/3}\ll s\ll P^{3/2}$. (PicoUmbral) refuta la propagación del control de energía de (InicioUmbral) para entradas arbitrarias de gradientes acotados y rango sublineal. La revisión independiente figura en [revisión](avances/revision.md) §§23–24.
- **Abierto.** ¿Qué diferencia cuantitativa aporta la entrada ordinaria en (UmbralMedio)? [Descendientes](avances/descendientes.md) §§7–8 mejora la potencia de supervivencia en un futuro, pero la cota doble se obtiene promediando la separación de los dos orígenes. Falta la diagonal y permanece abierto el exponente de distancia dos.

## 2026-12-13 · Una sola corriente y el área que deja una marca

- **Avance parcial.** [Objetivo](avances/objetivo.md) §§25–27. Se obtiene (Desfase) a dos tiempos y (AreaTandem) para el área producida en cada fila por una sola inserción, estimada dada la entrada y el pasado de la fila insertada. (DuracionFila) retira la amplitud. (IterarEntrada) expresa la potencia cúbica bajo (CU) como $\sum_{m=0}^n\|\mathsf T^m1\|_{L^2(\pi_r)}^2\le C_K n^{4/3}$, donde $\mathsf T$ integra hasta el siguiente reinicio en uno de [A] (Lind) y preserva la media de las funciones positivas. Véanse [revisión](avances/revision.md) §§25–27 y la variante de [reinicio ancestral](avances/reinicio_ancestral.md).
- **Abierto.** ¿Cómo se controla la concentración del tiempo elegido en la entrada después de iterar el operador? El blanco es un crecimiento medio de las segundas normas al cuadrado a lo sumo $n^{1/3}$. La equivalencia no da todavía una ganancia de exponente para la primera discrepancia.

## 2026-12-13 · Dos tiempos de la cola y varianzas del viaje

- **Paso firme bajo (CU).** Las revisiones de [objetivo](avances/objetivo.md) §§25–27 no hallaron objeciones sustantivas. En §§28–29, (EsperaOrdinaria) compara la suma de segundas normas con la de las duraciones medias desde un instante ordinario. (VarPrimera) §29.3 la acota por la suma de varianzas de la predicción al revelar la primera fila. (ViajeSesgado) y (PesoInverso) precisan el cambio de muestreo en el viaje. [Resolvente de entrada](avances/resolvente_entrada.md) §§1–3 permite promediar sobre las filas antes de elevar al cuadrado. Véase [revisión](avances/revision.md) §§27–29.
- **Abierto.** ¿Puede la suma de esas varianzas ser mucho mayor en tiempo ordinario que al paso del corte, como exigiría (CostoMuestreo)? Otra cota suficiente es (EdadPendiente) en [resolvente de entrada](avances/resolvente_entrada.md) §6. Sigue abierto el exponente dos.

## 2026-12-13 · Predicción en el pasado y dos salidas de una cola

- **Últimos pasos firmes.** [Objetivo](avances/objetivo.md) §§30–31. (BordeFila) identifica la contribución exponencialmente pequeña del primer reloj en la covarianza con un bloque que lo incluye. Se corrigió y revisó el factor de (SusceptibilidadFila). Con $K$ la transición del pasado de la corriente y $\phi$ la predicción centrada de la tasa, (PrediccionFuerte) da $\|K^m\phi\|_2\le C m^{-\theta}$ para algún $\theta>1/4$ por [G] (Pol). (RuidoEscala) controla la energía de una diferencia de dos promedios temporales. Con estos promedios basta la tasa anterior para $(K^*K)^m\phi$ por (DosSalidas). Se obtuvo por ahora decaimiento logarítmico en (DosSalidasLog). Véase [revisión](avances/revision.md) §§29–31.
- **Abierto.** ¿Qué parte de la predicción de la tasa puede retener una función del pasado que apenas cambia al tomar otra salida con la misma entrada? (CostoPropagar) identifica la pérdida al reemplazar el operador reversible por el directo. [Ventana de entrada](avances/ventana_entrada.md) §6 da una alternativa con dos máximos ordinarios, sin pesos. No hay aún mejora del exponente de la primera discrepancia.

## 2026-12-13 · Anticoncentración frente a cualquier predictor de un semieje

- **Resultado parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §§32–33. Si la potencia disponible es $p$, (IntervaloExterior) acota por $C_K(1+h)n^{-(p-1)/(2(p+1))}$ la probabilidad de predecir con error $\le h$ una suma de $n$ gradientes desde cualquiera de los dos semiejes exteriores por separado. Vale también para un incremento temporal o dos promedios de altura dados los incrementos anteriores a la ventana. La prueba varía la intensidad dentro de una banda y paga el fallo de la anterior con datos exteriores. (ObstruccionSilencio) da un costo necesario de borrado. Véanse [revisión](avances/revision.md) §§31–33 y [pasado simétrico](avances/pasado_simetrico.md) §§7 y 9–10 para el criterio de dos promedios.
- **Abierto.** ¿Se puede aprovechar la variación de intensidad al comparar máximos que compiten por un origen, conservando el control al promediar sobre el mismo perfil? El exponente de anticoncentración supera $1/6$ por [G] (Pol), pero no mejora aún el de distancia ni prueba la potencia cúbica.

## 2026-12-13 · Relojes comunes a una misma pendiente

- **Paso parcial bajo (CU).** [Objetivo](avances/objetivo.md) §34. En (PasadoRuidoso), la potencia cúbica equivale a una cota lineal para la covarianza de sumas espaciales al compartir los relojes de tasa $1-\lambda/\sqrt n$ con perfiles iniciales independientes. Se revisó (GradosFallo) y se extendió a cualquier razón fija de ancho. En §35, (FrecuenciaInversa) integra el producto de las respuestas totales de una marca al promediar su entrada y compartir sólo una parte de los relojes posteriores. (GradosRespuesta) da el rango de grados necesario en el fallo. Véanse [revisión](avances/revision.md) §§33–35 y [fase de la cola](avances/fase_cola.md) §12 para los avances de anticoncentración.
- **Abierto.** ¿Puede acotarse la segunda norma al cuadrado de la respuesta total proyectada en los primeros $m$ grados por $C_K m$, en media temporal hasta $S$ y para $m\le S^{1/3}$? Es (RespuestaGrados) con $\beta=1$. Controlar sólo un número fijo de grados no cierra la prueba.

## 2026-12-13 · Grados de un contacto y listas de marcas

- **Resultado parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §§35–37. (CambiarMarca) identifica las diferencias mixtas al distinguir cualquier punto de una lista. En el anillo esto da (DosGrados) y (ContactoRuido). En la recta y en el anillo, (GradosLog) excluye del exceso de varianza todo grado hasta $b_K\log t$ o $b_K\log P$ según el caso. Se usaron [premio espacial](avances/premio_espacial.md), [afinidad](avances/afinidad.md) y un refinamiento de los momentos de [grados cortos](avances/grados_cortos.md). Véanse [revisión](avances/revision.md) §§35–37 y [bigrados del contacto](avances/bigrados_contacto.md) para el obstáculo al usar sólo las normas.
- **Abierto.** La estimación crítica en el anillo es $D_k\le C_K/\sqrt P$. En el fallo, los grados entre $b_K\log P$ y $C_K/D_k=o(\sqrt P)$ deben soportar al menos la mitad de $D_k$. ¿Qué restricción sobre esos grados impone conmutar las inserciones antes de tomar normas? No hay aún mejora del exponente de distancia.

## 2026-12-13 · Una separación larga y la primera frecuencia del giro

- **Resultado parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §38. (GiroIntervalo) identifica la proyección sobre dos ventanas disjuntas de relojes. Dos elevaciones independientes en los extremos dan el minorante (DosElevaciones). En todo fallo, (ListasSeparadas) exige un intervalo entre dos puntos consecutivos del núcleo de longitud $>T$, con diámetro total $\le3T$, grados intermedios y masa en la primera frecuencia de rotación de las filas posteriores al intervalo. Véanse [revisión](avances/revision.md) §38 y [diámetro de los núcleos](avances/diametro_nucleos.md).
- **Abierto.** ¿Cómo acotar por $O(P^{-1/2})$ la suma de esa frecuencia en el régimen $P^{4/3}\ll T\ll P^{3/2}$? En paralelo se retoma (TestV) de [I] mediante la información aportada por cada sitio al revelar un bloque.

## 2026-12-13 · Información de un sitio en la mezcla de dos pendientes

- **Resultado parcial revisado.** [Objetivo](avances/objetivo.md) §39. (InformacionSitio) iguala la ganancia cuadrática de estimar la etiqueta al añadir un sitio con una suma de pérdidas en las actualizaciones del bloque. La energía del predictor sumada en todos los tamaños de ventana es a lo sumo cuatro. Si falla (Objetivo), (EtiquetaLenta) da muchos bloques con covarianza de borde de orden al menos $\delta$ y energía $o(\delta^2)$. Véanse [revisión](avances/revision.md) §§38–39 y los nuevos controles de [frecuencia de las marcas](avances/frecuencia_marca.md).
- **Abierto.** ¿Puede controlarse esa covarianza en la clase de predictores compatibles con proyecciones a subbloques? (BordeNegativo) con $\alpha=0$ sería suficiente. Se examina qué exigiría su versión para todas las funciones del bloque.

## 2026-12-13 · Una perturbación que se mueve con la característica

- **Avance parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §§40–41. (BordeLineal) y (VarianzaBorde) precisan el costo de pedir el criterio de borde para todas las funciones. En (PoissonCaracteristica) la potencia $p$ equivale a aproximar el gradiente centrado por $(1-U_s)F$ con error de primera norma $z$ y costo $\|F\|_1=O_K(z^{-(p+1)/(p-1)})$. En un fallo, (PerturbacionLenta) construye densidades que cambian en norma suprema sólo $O(1/t)$ por paso y mueven la media local en orden $H/R$. Véanse [revisión](avances/revision.md) §§40–41, [borde de actividad](avances/borde_actividad.md) y [transporte de la etiqueta](avances/transporte_etiqueta.md).
- **Abierto.** Faltan el costo $O_K(z^{-2})$ o la cota de potencia $1/3$ para la señal de estas perturbaciones. ¿Qué ganancia aporta conservar la parte antisimétrica del operador que observa el equilibrio a velocidad $v'(s)$?

## 2026-12-13 · Dos resolventes y tasas hacia atrás

- **Resultados parciales revisados.** [Objetivo](avances/objetivo.md) §§42–43. Para el gradiente sobre un observador de Poisson en la característica, (DosResolventes) da los criterios con exponentes $1/p$ y $2/(p+1)$ según se use la dinámica completa o la parte simétrica. Con [borde condicional](avances/borde_condicional.md) §§5–6 se obtiene además (MarcasInversas). La varianza de la suma de tasas hacia atrás en $n$ sitios es $O(\log(2+n))$, y es acotada con pesos suaves. Véanse [revisión](avances/revision.md) §§42–43 y [ecuación de la fila](avances/poisson_fila.md).
- **Abierto.** Falta controlar el espectro de los gradientes o aprovechar la parte antisimétrica en (CostoAsimetrico). Se estudia cuánto cambia la ley exterior al insertar una marca en un bloque mediante la entropía estacionaria.

## 2026-12-13 · Entropía exterior y predicción de un sitio

- **Resultado parcial.** [Objetivo](avances/objetivo.md) §44. La identidad (ExteriorMarca) y la cota (CostoExterior) pasaron revisión independiente. El costo en entropía relativa para predecir el exterior al actualizar un par es sumable en la distancia a un borde cuando el otro semieje se observa completo. Con los dos lados finitos se corrigió la conclusión a $O(1/m)$ por marca a distancia $m$ de ambos bordes. (PesoPrediccion) deduce una suma de energías con peso lineal para la predicción de un solo sitio. Véase [revisión](avances/revision.md) §44.
- **Abierto.** ¿Cómo controlar las variaciones al pronosticar una suma de muchos gradientes, cuando se suman esos pronósticos antes de elevar al cuadrado? Las marcas interiores conservan la masa de la palabra. Sigue abierta la potencia cúbica.

## 2026-12-13 · Innovación al revelar un gradiente

- **Equivalencia parcial revisada bajo (CU).** [Objetivo](avances/objetivo.md) §§44.6 y 45. (InnovacionDescontada) caracteriza la potencia $p$ por el costo cuadrático de revelar un gradiente al pronosticar la suma con pesos $z^{j-1}$, o por la energía temporal del pronóstico desde el semieje anterior. La cota buscada en ambos casos es $O_K((1-z)^{1-4/(p+1)})$. (BandaSemieje) protege el semieje observado al copiar los relojes de un puente elevado. Véase [revisión](avances/revision.md) §45.
- **Abierto.** A $p=3$ falta acotar esa energía uniformemente al quitar el descuento. Se estudia la versión con la historia de una corriente en [entropía del tándem](avances/entropia_tandem.md) §6 y cuánto aporta observar el reloj frente a revelar la amplitud.

## 2026-12-13 · Una amplitud y el costo de atravesar varias filas

- **Resultados parciales revisados bajo (CU).** [Objetivo](avances/objetivo.md) §§46–47. En (SaltoPronostico), el aporte medio de insertar una época del reloj de salida al pronóstico de la corriente descontada es $O_K(a)$ en toda norma finita. La parte que aún se debe acotar es (AmplitudOculta), la ganancia al revelar $1+\eta^+$ dada la historia de salida para pronosticar la entrada. Si falla la potencia, por (TiempoPorFila) la varianza acumulada de los errores corregidos en $m\le R^{9/10}$ filas es asintótica a $m\sigma_a^2/v'(\rho)$, con $\sigma_a^2\asymp H^2/R\to\infty$. Véanse [revisión](avances/revision.md) §§46–47, [entropía del tándem](avances/entropia_tandem.md) §§6–10 y [borde de actividad](avances/borde_actividad.md) §§9–12.
- **Abierto.** ¿Cuánto del pronóstico y de su innovación se conserva a lo largo de la característica al cambiar simultáneamente de fila y de tiempo? El coeficiente del costo entre filas no da todavía una cota absoluta sobre $\sigma_a^2$.

## 2026-12-13 · Anticipación y transporte del pronóstico

- **Resultados parciales revisados.** [Objetivo](avances/objetivo.md) §§48–49. En el fallo, las dos predicciones sobre la misma característica se acercan en segunda norma respecto de la escala $H$ cuando la distancia es $o(t)$. (AnticipoEntrada) acota lo que anticipa la salida sobre el residuo de entrada, incluso revelando los relojes intermedios. En toda norma $1\le b<2$ el costo es $O_{b,K}(\sigma_a\sqrt{R_u})$ para $u=m/c$. Véanse [revisión](avances/revision.md) §§48–49 y [entropía del tándem](avances/entropia_tandem.md) §§11–12.
- **Abierto.** La prueba por intervalos de entrada deja una pérdida en segunda norma. La información condicional por amplitud en filas de orden $\epsilon t$ está entre $c_*/R$ y $C d^{3/2}(\log t)^{13/4}$.

## 2026-12-13 · El costo de traslado no se puede separar estrictamente

- **Obstrucción demostrada y revisada bajo (CU).** [Objetivo](avances/objetivo.md) §50, [amplitud en el borde](avances/amplitud_borde.md) y [velocidad de las innovaciones](avances/velocidad_innovacion.md). El fallo exige el costo a lo sumo $1-v'(\rho)+o(1)$ en (PromedioReal), con promedios de predicciones y un número creciente de actualizaciones. El ínfimo sobre todas las pruebas a cada radio ya es a lo sumo $1-v'(\rho)$ por (VelocidadTraslado). Se descarta la separación estricta de ese ínfimo. Véase [revisión](avances/revision.md) §50.
- **Siguiente cuestión.** [Compresión de innovaciones](avances/compresion_innovaciones.md) §§10–11 separa un pronóstico distante de tamaño $H$ de un límite browniano a escala $(R,H)$ si ese pronóstico es $o(H)$ en un fallo cúbico. ¿Qué restricción agrega observar conjuntamente las pendientes acopladas? La divergencia de $H/\sqrt R$ es compatible con ese límite de una sola pendiente. (Objetivo) sigue abierto.

## 2026-12-13 · Exclusión en los relojes del anillo

- **Avance parcial sin (CU).** [Objetivo](avances/objetivo.md) §51, revisado independientemente. En Palm por intercambio, los máximos entre huecos tras el salto directo y el virtual tienen la misma ley módulo una traslación común. La diferencia de velocidades se puede calcular con el promedio de los grupos ocupados. En §52 se extiende (SitioN) a todos los umbrales de rangos y se identifica el orden de los niveles grandes a período fijo. Véase [revisión](avances/revision.md) §§51–52.
- **Abierto.** Falta el control con signo $O_K(n^{-2})$ por intercambio entre períodos $n$ y $2n$. ¿Se puede aprovechar que las alturas al comienzo de los grupos sólo cambian al intercambiar?

## 2026-12-13 · Ocupación de un lote y carga de la pared

- **Resultados parciales bajo (CU), revisados.** [Frontera crítica](avances/frontera_critica.md) §§1–7 y [objetivo](avances/objetivo.md) §§53–54. En el semieje que olvida con tasa $\beta=v'(r)$, el déficit medio en el sitio $n$ es la ocupación desde $n$ de un lote inyectado al comienzo. Las unidades se ordenan al variar la pendiente inicial $s\le r$. Si $s<r$, la pérdida de altura en el borde tiene media $\mathcal W(s,\beta)$ igual a la ocupación ponderada por distancia. (CargaRapida) identifica (Objetivo) con la cota $d\mathcal W\le C_K$ para $d=\beta-v'(s)>0$ pequeño. Véase [revisión](avances/revision.md) §§53–54.
- **Abierto.** Falta esa cota uniforme. (EscapeFrontera) calcula la masa que nunca retorna al cambiar la tasa a partir de un olvido adicional. (DuracionFrontera) pide para la masa superviviente a tasa crítica la cota $O_K((1+T)^{-1/3})$. Se estudia si un contacto con un segundo semieje de pendiente distinta puede controlar la pérdida. La caracterización por contacto a período fijo y la de frontera no mejoran aún [G] (Pol).

## 2026-12-13 · Dos máscaras frente a la pared

- **Resultado parcial bajo (CU).** [Objetivo](avances/objetivo.md) §§55–56. (ContactoPared), revisado independientemente, fija la suma de la probabilidad de empate o victoria del borde y la media ponderada del sobrepaso mediante la diferencia respecto de la tangente de $v$. A velocidad crítica es de orden $\epsilon^2$ para una separación $\epsilon$. (EnergiaPared) separa la variación entre dos máscaras promediadas en tres términos positivos. El correspondiente al olvido ya cuesta $O_K(\epsilon^{3/2})$. Véanse [revisión](avances/revision.md) §§55–56 y [frontera crítica](avances/frontera_critica.md) §8.
- **Abierto.** Faltan los dos controles de (DosCostosPared) a órdenes $\epsilon^{-1}$ y $\epsilon$. ¿Cómo se distribuyen los contactos a lo largo del tiempo al acoplar las máscaras hacia atrás con las mismas marcas del perfil directo?

## 2026-12-13 · Tiempo hasta la primera caída del máximo

- **Avance parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §§57–58. El máximo en la pared es el supremo futuro del puntaje en el borde. Su primera caída se calcula siguiendo una trayectoria de la máscara independiente de los olvidos futuros, con las dos causas de (PrimerCortePared). El ajuste del último maximizador de dos perfiles **ordinarios independientes** a escala $\epsilon^{-2}$ o el de la espera de la caída a escala $\epsilon^{-3}$ equivalen a (Objetivo). Véase [revisión](avances/revision.md) §§57–58.
- **Abierto.** En Palm por eventos de caída se necesita $\mathbb E^*G^2/\mathbb E^*G=O_K(\epsilon^{-3})$. La intensidad por masa es de orden $\epsilon^2$. ¿Qué restricción impone la estacionariedad de la distancia entre el último ganador y la pared, incluyendo los saltos de esa distancia en cada caída?

## 2026-12-13 · El salto al retirar el ganador

- **Avance parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §§59–62 y [revisión](avances/revision.md) §§59–62. Con cobro vertical en la pared y máscara independiente de pendiente $s-\epsilon$, (Objetivo) equivale a $\mathbb P_1(S>0,I_1\ge n)\le C_K n^{-3/2}$ o a $\mathbb E_1[I_1^2\mathbf1_{\{S>0\}}]\le C_K/\epsilon$. La recíproca usa dos excursiones independientes que obligan a un salto largo. Con la supresión completa se admite empate. (MomentoSalto) da la escala para toda potencia admisible.
- **Abierto.** [Grupos de exclusión](avances/grupos_exclusion.md) §12 separa eliminación del borde e inyección de un lote. ¿Se puede comparar en una corona el número de cambios de ganador por inyección con la probabilidad de un salto al eliminar el borde?

## 2026-12-13 · Una energía localizada basta

- **Resultado parcial revisado bajo (CU).** [Objetivo](avances/objetivo.md) §63 y [energía en una corona](avances/energia_corona.md) §§1–6. Basta la segunda desigualdad de (DosCostosPared). Se puede usar una sola máscara y restringir el costo a una corona lejana. La energía de dos pendientes equivale en [frontera crítica](avances/frontera_critica.md) §15 a un exceso de la media del nivel de servicio respecto de la media ordinaria, multiplicado por dos veces la diferencia de velocidades.
- **Abierto.** Falta acotar el exceso uniformemente. Se estudia una cola en una fila física con dos corrientes ordinarias independientes y qué parte de la estimación crítica se recupera al cambiar de pendiente.

## 2026-12-13 · Una sola fila de la cola temporal

- **Reducción demostrada bajo (CU) y revisada dos veces.** [Objetivo](avances/objetivo.md) §64, [grupos de exclusión](avances/grupos_exclusion.md) §14 y [cola independiente](avances/cola_independiente.md) §1. En (FilaTemporal) se promedian dos máximos temporales a pendientes distintas y se revela el reloj de la fila cero dado todo lo anterior en el espacio y los olvidos. El costo cuadrático de esa innovación, por la tasa de pared, difiere de la energía total en $O_{K,\delta}(\epsilon^{3-\gamma+1/p-\delta})$ si se dispone de la potencia $p$. Se eliminó la suma de errores de las filas positivas. La cota de una fila $O_K(\epsilon)$ daría (Objetivo) en a lo sumo cuatro mejoras. Véase [revisión](avances/revision.md) §64.
- **Abierto.** Falta la cota de la fila cero o una primera mejora respecto de $\epsilon^{3-\gamma_0}$. ¿Cómo restringir los tiempos en que una marca de esa fila cambia dos máximos con la misma historia directa y corrientes reflejadas independientes?

## 2026-12-13 · Una fila móvil y dos máximos temporales

- **Avances parciales revisados bajo (CU).** [Objetivo](avances/objetivo.md) §§65–66 y [revisión](avances/revision.md) §§65–66. En (FilaMovil) y [franjas móviles](avances/franjas_moviles.md) basta un costo cuadrático acotado en promedio por franja de ancho uno a velocidad $c_s-L\epsilon$. En la fila fija, [cola independiente](avances/cola_independiente.md) §8 y [coincidencia de corrientes](avances/coincidencia_corrientes.md) retiran todo reloj compartido en (DosEdades). La potencia $p$ equivale a una probabilidad de coincidencia $O_K(\epsilon^{3-\gamma})$ para dos máximos temporales con servicio común. También se obtuvo el criterio Palm de [retraso de una etiqueta](avances/retraso_etiqueta.md) y el criterio por olvido determinista en [reloj periódico](avances/reloj_periodico.md).
- **Abierto.** Para el extremo falta la probabilidad $O_K(\epsilon)$ en (DosEdades). ¿Qué se obtiene de los contactos de dos máximos que restringen los lados opuestos de un corte?

## 2026-12-13 · Registros opuestos y un concurso a pendientes iguales

- **Identidades revisadas bajo (CU).** [Objetivo](avances/objetivo.md) §§67–68 obtiene (DosRegistros), con tasa cúbica en dos intervalos adyacentes, y (CostoSeparar) cuando se promedian las máscaras por separado. La tasa con máscaras ordenadas no es la presión. [Revisión](avances/revision.md) §§67–69 y [franjas móviles](avances/franjas_moviles.md) §§7–8 registran además la retirada de la entrada y la suficiencia de una velocidad prefijada.
- **Última reducción bajo (CU).** [Objetivo](avances/objetivo.md) §69, [coincidencia espacial](avances/coincidencia_espacial.md) §§1–3. En (CentroRecta) las dos direcciones pasaron dos revisiones independientes. (TresRectas) pide tres equilibrios ordinarios independientes de la misma pendiente. Para los dos máximos con el primer perfil común, la potencia $p$ equivale a probabilidad $O_K(n^{-3/\gamma})$ de que ambos últimos ganadores estén en el sitio central de $[-n,n]$. No hay diferencia de pendientes ni pérdida logarítmica.
- **Abierto.** Falta $O_K(n^{-3/2})$ para el extremo. ¿Cómo estimar el segundo momento de la probabilidad condicional de ganar en cero? Se investiga también el mínimo de dos equilibrios como función del nivel de una unidad de discrepancia.

## 2026-12-13 · Tres corrientes independientes y coincidencia de dos máximos

- **Equivalencias revisadas bajo (CU).** [Objetivo](avances/objetivo.md) §§70–72 y [revisión](avances/revision.md) §§70–72. (DosSumas) retira el vecino de la máscara. (TresCorrientes) equivale a la potencia $p$ mediante la probabilidad $O_K(R^{-3/\gamma})$ de que dos concursos temporales con una corriente común ganen en cero. Vale también para dos ganadores en la misma celda unitaria. Se controlan todos los empates por inserción en la fila siguiente y localización con barreras.
- **Otras reducciones revisadas.** [Objetivo](avances/objetivo.md) §73 y [revisión](avances/revision.md) §73 enlazan [cúspide](avances/cuspide.md), [colores](avances/colores_cuspide.md), [persistencia en una ventana](avances/persistencia_ventana.md) y [un bit de un puente](avances/bit_puente.md). Para el extremo basta que la pérdida entera en (IgualdadInterior) se anule con probabilidad $O_K(n^{-1/2})$.
- **Abierto.** Falta la estimación $O_K(R^{-3/2})$ para las tres corrientes. Se estudia si el transporte a velocidades distintas permite usar discrepancias entre pendientes a distancia fija.

## 2026-12-13 · Dos pendientes exteriores fijas

- **Lema revisado bajo (CU).** [Objetivo](avances/objetivo.md) §74, [dualidad de colores](avances/dualidad_colores.md) §§1–6 y [revisión](avances/revision.md) §74. Para la potencia tres basta el ajuste a escala $\sqrt m$ de los conteos centrados de un umbral en $m$ unidades sucesivas de una misma lista de discrepancias a pendientes exteriores fijas. Se pide uniformidad en el umbral interior. (SepararVelocidades) aísla un perfil mediante diferencias a tiempos de orden del largo del bloque. También basta el ajuste de la masa centrada de un par a distancia fija.
- **Abierto.** Falta probar ese ajuste o mejorar su potencia. ¿Qué restricciones adicionales sobre los colores en bloques da su ordenamiento dinámico, además de la tasa de cruces de dos clases?

## 2026-12-13 · Tres perfiles en palabras de longitud sublineal

- **Lemas revisados bajo (CU).** [Persistencia en una ventana](avances/persistencia_ventana.md) §§4–9 obtiene (RivalExacto) sin pérdida por localización. [Objetivo](avances/objetivo.md) §75 y [revisión](avances/revision.md) §75 dan (ConcursoFinito). Para el extremo las tres listas se transmiten por separado con $O_K(n^{3/5})$ bits cada una. La excepción de codificación tiene probabilidad menor que cualquier potencia inversa. El control del error usa la segunda norma después de promediar la máscara.
- **Abierto.** ¿Cómo acotar por $O_K(n^{-3/2})$ la probabilidad de dos victorias en cero después del redondeo? El control de la longitud de la palabra no implica esa cota. Sigue vigente la potencia previa de [G] (Pol).

## 2026-12-13 · Cuatro premios finitos y dos cajas del puente

- **Criterios revisados bajo (CU).** [Objetivo](avances/objetivo.md) §§75.4–76 y [revisión](avances/revision.md) §§75–76. La versión sin vecino de (ConcursoFinito) acepta empates. [Dualidad de colores](avances/dualidad_colores.md) §§7–9 da (MongeFinito) y la recuperación de las clases de discrepancias por velocidades retrospectivas. [Predicción del bit](avances/prediccion_bit.md) §§1–6 permite limitarse a grados simultáneos en dos cajas alejadas, y exhibe una obstrucción a usar sólo los costos de inserción.
- **Abierto.** A $T=N^{3/2}$ falta que el rectángulo entre los orígenes $-c_x T\pm A N$ y destinos $0,N$ tenga premio estrictamente positivo con probabilidad que tienda a uno al crecer $A$, después de $N$. ¿Qué parte del premio de los enlaces impide la obstrucción de los conteos prefijados?

## 2026-12-13 · Amplificación de la detección y fracción de brecha

- **Lema revisado bajo (CU).** [Objetivo](avances/objetivo.md) §77 y [revisión](avances/revision.md) §77. Si falla la potencia, (VacioAmplificado) da coincidencia con probabilidad tendiente a uno en cualquier ventana de tamaño $O(R)$ del récord para $\delta=o(d)$, incluso moviendo la pendiente central en un intervalo pequeño de radio proporcional a $d$. Se usan puentes altos en cajas disjuntas para controlar la concentración condicional y la ortogonalidad de las predicciones del mismo evento.
- **Consecuencia.** Basta cualquier probabilidad positiva uniforme por compacto de detectar en $A_K\delta^{-2}$. En (FraccionPalm) basta preservar una fracción positiva de la brecha media bajo Palm por eventos. En (UnaEsquina) basta una probabilidad positiva uniforme de premio de Monge estricto.
- **Abierto.** Falta obtener una de esas cotas a la potencia tres. Se investiga el control de la covarianza con la actividad mediante las separaciones de caminos provocadas por marcas vecinas.

## 2026-12-13 · Ajuste con pérdida logarítmica para la primera discrepancia

- **Avance revisado bajo (CU).** [Objetivo](avances/objetivo.md) §§79–80 demuestra (VacioLogTres), uniforme en cada compacto interior, $\mathbb P(J_\delta>n)\le C_K\log^3(2+n)/(\delta^2 n)$. En particular hay ajuste para **cada** $\gamma>2$ y presión a toda potencia $2<p<3$. El extremo sigue abierto.
- **Pruebas.** [Predicción del bit](avances/prediccion_bit.md) §§8–10 da (DeslizarActividad) con integrando positivo. [Extinción de marca](avances/extincion_marca.md) acota el resto a distancia temporal polinómica y usa un máximo creciente para dos premios futuros. (MarcasReales) convierte dos inserciones simultáneas en una pareja ordinaria al contraer los tiempos de su pasado causal. [Revisión](avances/revision.md) §§78–80 deja los controles y obstáculos. En §78 de [Objetivo](avances/objetivo.md) se consolidaron además las variantes de concursos y los resultados de [enlaces cobrados](avances/enlaces_cobrados.md).
- **Siguiente pregunta.** ¿Cómo controlar las amplitudes y el costo de la contracción vistos desde un salto del máximo izquierdo, sin truncar por la duración total? Una cota uniforme para la integral de (DeslizarActividad) bastaría para $\gamma=2$.

## 2026-12-13 · (Objetivo) demostrado bajo (CU) con uniformidad local

- **Resultado.** [Prueba reunida en Markdown](avances/prueba_objetivo.md) y [Objetivo](avances/objetivo.md) §§79–84. Para cada compacto interior $K$ se obtiene $\sup_{\rho\in K}\mathbb P(J_\delta(\rho)>n)\le C_K e^{-c_Kn\delta^2}$ para $\delta$ suficientemente pequeño. Primero se demuestra $C_K/(n\delta^2)$ en (PrimeraDiscrepancia). Sólo después se deducen la presión cúbica superior, la cola exponencial y (SegundoMomentoPalm), $\mathbb E_{\mathcal D}^*G^2\le C_K\delta^{-2}\mathbb E_{\mathcal D}^*G$ bajo Palm por eventos.
- **Paso crítico.** [Predicción del bit](avances/prediccion_bit.md) §§8–10 expresa la covarianza por una integral positiva. [Candidato estricto](avances/candidato_estricto.md) y [extinción de marca](avances/extincion_marca.md) proporcionan los controles relativos y el orden de encuentros. En (AristaCercana) se excluye un rival distante mediante un aumento de intensidad en las cajas que no visita el óptimo elegido. En las cajas visitadas se usa Harris para las marcas restantes. El salto forzoso de uno de los dos máximos permite contar los niveles uniformemente en el horizonte.
- **Verificación.** [Revisión](avances/revision.md) §§79–84 incluye las revisiones adversariales independientes, los intentos fallidos y las precisiones incorporadas. No quedaron objeciones sustantivas pendientes. El §83 permite arrancar desde [B] a potencia dos sin [G] (Pol).
- **Sigue abierto.** Verificar (CU) para OSBD y demostrar la ley límite de la altura cuando $k-1\sim ct$, $0<c<1$. Una pregunta intermedia es si el control de las sumas espaciales permite identificar el límite browniano del perfil de equilibrio y su coeficiente. La cota superior de la distancia no establece su orden exacto.

## 2026-12-13 · Objetivo 2, piso lineal de la varianza

- **Demostrado bajo (CU), localmente uniforme.** [Varianza](avances/objetivo_2/varianza.md) incorpora la propuesta auditada. En equilibrio ordinario $cV_n/n=v+2n^{-1}\sum_{m=1}^nD_m+O_{K,\epsilon}(n^{-1/8+\epsilon})$, $0\le D_m\le C_K$. El piso de $V_n/n$ es $v/c$. La corrección entera aporta $v/2$ en cada frontera terminal.
- **Consecuencias.** [Perfil, corriente y campo](avances/objetivo_2/consecuencias.md) prueba el piso $v$ para la corriente temporal normalizada, (AleL), (VentL) y (RuF) de [G] a potencia tres, incluyendo pendientes móviles en compactos. Dos dictámenes independientes y precisiones en [revisión](avances/objetivo_2/revision.md) §1.
- **Siguiente paso.** Identificar todos los límites del perfil espacial y probar la convergencia del coeficiente de varianza. El control de la ventana por sí solo no da el coeficiente de presión en la pendiente central.

## 2026-12-13 · Objetivo 2, orden cúbico en la pendiente central

- **Demostrado bajo (CU), localmente uniforme.** [Presión](avances/objetivo_2/presion.md) §§1–4 prueba $d_K b^3\le L_c(b)-bg(c)\le\Delta_b(\rho)\le C_K b^3$ en cada compacto interior, sin asumir (IB). Se excluye que una losa límite esté acotada por su plano tangente. La pérdida en las celdas cercanas al máximo contradiría la estacionariedad al crecer la ventana.
- **Nuevos insumos.** [Contactos](avances/objetivo_2/contactos.md) prueba la identidad de inserciones para varias alturas y una desigualdad triangular entera. En cada límite espacial se obtiene un núcleo de integración por partes con minorante puntual y triangular, y orden convexo por encima del browniano de varianza $v/c$ para cada incremento. [Máximos](avances/objetivo_2/maximos.md) da probabilidad positiva uniforme de pocas celdas próximas al máximo mediante tres muestras. Los dictámenes independientes y la reparación de (PerfilPeso) constan en [revisión](avances/objetivo_2/revision.md) §§2–3.
- **Abierto.** Identificar el núcleo o conseguir (TB) por otra vía y probar la convergencia de $V_n/n$. El orden cúbico no da el coeficiente exacto. La extensión a la semilla a tiempo finito se desarrolla en §5 de la nota de presión.

## 2026-12-13 · Semilla, localización y regularidad de máximos

- **Bajo (CU), uniformemente en compactos interiores.** [Presión §5](avances/objetivo_2/presion.md) da $\operatorname{Var}H^+(T,n)\asymp T^{2/3}$ para $|n-cT|\le1$ y probabilidad de cola derecha entre $e^{-C u^{3/2}}$ y $e^{-d u^{3/2}}$ en $1\le u\le aT^{2/3}$. [Anticoncentración](avances/objetivo_2/anticoncentracion.md) prueba (Intervalo) incluso con $\gamma=1/2$ para máximos con precios sobre pares. (Varios) da unicidad del origen óptimo para un destino fijo y del corte interior para una pareja fija en los límites.
- **En equilibrio ordinario.** [Celdas](avances/objetivo_2/celdas.md) acota uniformemente en la lista de precios el número medio de celdas de longitud $d$ que contienen candidatos a distancia de altura $\sqrt d$ del máximo. (Diametro) controla el diámetro a tolerancia $h$ en probabilidad a escala $(1+h)^2$. Se adaptó la separación de franjas de [eje, 78] sin el insumo de aproximación browniana de [eje, 76–77]. Revisiones independientes en [revisión §4](avances/objetivo_2/revision.md).
- **Siguiente pregunta.** Explotar el control de competidores para probar coalescencia en la escala exacta y estudiar si los pesos de contacto vistos desde un punto de ramificación se independizan del perfil macroscópico. Sigue pendiente (IB).

## 2026-12-13 · Coalescencia de las familias en la escala transversal

- **Demostrado bajo (CU), localmente uniforme.** [Coalescencia §§1–4](avances/objetivo_2/coalescencia.md) prueba que en el mismo equilibrio ordinario con desempate consistente la probabilidad de orígenes distintos a separación $d$ y duración $T\ge1$ es comparable a $\min(1,d/T^{2/3})$. En una ventana de ancho $T^{2/3}$ el número de orígenes tiene todos los momentos acotados. El §5 fuerza un sitio común para todos los óptimos exactos entre dos ventanas características con probabilidad uniformemente positiva. Dos revisiones en [revisión §5](avances/objetivo_2/revision.md).
- **Pendiente.** Usar las intersecciones para separar la geometría microscópica del contacto de las alturas macroscópicas. La cota entre orígenes no controla por sí sola el efecto de dos entradas independientes.

## 2026-12-13 · Del peso de contacto a los caminos ordinarios

- **Demostrado bajo (CU), uniforme en compactos.** [Palabra marcada](avances/objetivo_2/palabra_marcada.md) traslada fallos de probabilidad de potencia en la separación de las geodesias ordinarias a la ley ponderada por $I$. Se prueba el ajuste del tiempo y la posición en escalas $n^{3/2},n$ con cola $C\exp(-k\sqrt{\log L})$. [Estabilidad](avances/objetivo_2/estabilidad.md) controla los antepasados de un vecindario aleatorio en un corte, simultáneamente para todos los destinos de una ventana y para dos entradas arbitrarias fijadas antes de usar la losa. Se lee también hacia el futuro. [Coronas](avances/objetivo_2/coronas.md) permite usar estas pruebas en la mayoría de los índices a la vez para centros en volumen polinómico. Tres revisiones en [revisión §6](avances/objetivo_2/revision.md).
- **Plan de trabajo, aún condicional.** [Programa del contacto](avances/objetivo_2/programa_contacto.md) propone controlar la pérdida por cambiar de destino a partir de una rama. El obstáculo para una unión directa es la posición desconocida de la separación. Se ensaya recuperar las franjas elegidas en una versión modificada de los mismos relojes.

## 2026-12-13 · Costo de cambiar de destino después de la separación

- **Demostrado bajo (CU), localmente uniforme.** [Cambio](avances/objetivo_2/cambio_destino.md) prueba que, salvo una fracción arbitrariamente pequeña de los índices diádicos entre dos potencias de $n$ interiores a $(0,3/2)$, seguir la rama derecha durante $S$ después de la bifurcación y luego dirigirse al destino izquierdo cuesta al menos $\delta S^{1/3}$. El fallo de esta cuenta es de probabilidad $O(n^{-\kappa})$ en la ley ordinaria. [Relleno](avances/objetivo_2/relleno.md) permite recuperar las franjas modificadas y cobrar la anticoncentración sin unir sobre todos los puntos de bifurcación. Tres dictámenes y contraste con [eje, 94] en [revisión §7](avances/objetivo_2/revision.md).
- **Siguiente paso.** Usar esta separación de los precios futuros para comparar las leyes del contacto con datos exteriores distintos. Sigue pendiente identificar el núcleo de [contactos](avances/objetivo_2/contactos.md).

## 2026-12-13 · Comparación sumable del peso de contacto

- **Demostrado bajo (CU), localmente uniforme.** [Inversa](avances/objetivo_2/inversa.md) relaciona por borrado la separación ordinaria con el contacto. [Premios locales](avances/objetivo_2/premios_locales.md), [datos exteriores](avances/objetivo_2/datos_exteriores.md) y [empalme](avances/objetivo_2/empalme.md) dan con probabilidad uniforme respuestas idénticas a las inserciones en una caja interior para dos exteriores admisibles. [Comparación](avances/objetivo_2/comparacion.md) §§1–4 conserva las leyes ponderadas al repetir estos ensayos. Para $n\le n'\le 2n$ se obtiene $|M_n-M_{n'}|\le C_{K,p}(\log n)^{-p}$ para todo $p>0$, con $M_n=v/2+D_n$. El §5 prueba (Factorizar) contra tests Lipschitz acotados de un número fijo de diferencias de alturas a escala difusiva. [Revisiones §§8–10](avances/objetivo_2/revision.md).
- **Aplicación a verificar.** Identificar el límite de $V_n/n$ y sustituir el núcleo de (Derivar) por una constante, para determinar todas las distribuciones del perfil.

## 2026-12-13 · Coeficiente de varianza y principio de invariancia espacial

- **Existencia y positividad bajo (CU).** [Browniano §1](avances/objetivo_2/browniano.md) prueba (VarLim) por sumación de (Comparar) y (VarEntera). Convergen los $D_m$ mismos. La varianza por sitio converge a $\chi=2M_\infty/v'\ge v/v'>0$, con error menor que toda potencia inversa del logaritmo y con $\chi$ continua en la pendiente.
- **Identificación y unicidad bajo (CU).** [Browniano §§2–4](avances/objetivo_2/browniano.md) prueba (IB) y (TB) en el equilibrio ordinario, uniformemente en compactos interiores. Por (Factorizar), en toda extracción de perfiles el núcleo de (Derivar) es la constante $M_\infty$. Se resuelve la ecuación para las funciones características y se obtienen todas las distribuciones del browniano bilateral, incluidas las dos ramas independientes. [Revisión §11](avances/objetivo_2/revision.md).
- **Paso siguiente.** Verificar (Prom) y (CLP) de [E] §10 para la presión lineal y la puntual. (IB) por sí solo no identifica la distribución de la semilla.

## 2026-12-13 · Tasa del principio de invariancia

- **Segunda identificación revisada bajo (CU).** [Tasa](avances/objetivo_2/tasa.md) demuestra (IBcuantitativo), con error $O_{K,A,p}((\log n)^{-p})$ para todo $p>0$ en distancia acotada Lipschitz sobre $C[-A,A]$. Se traslada a la derecha un grupo de ventanas. (Grupo) y la invariancia por constantes dan el generador del calor para la apertura de cada hueco. El telescopio usa convoluciones gaussianas independientes por paso y permite que la cantidad de puntos crezca como cualquier potencia fija del logaritmo. [Revisión §12](avances/objetivo_2/revision.md).
- **Aplicación en estudio.** Comparar la velocidad en pendientes cercanas con la media de un máximo de entrada browniana con deriva. La tasa permite ensayar dos pasos de diferencias segundas en la misma ventana.

## 2026-12-13 · Forma dos veces continuamente diferenciable bajo (CU)

- **Resultado revisado.** [Curvatura](avances/objetivo_2/curvatura.md) da $v\in C^2(I)$ con $\kappa\le v''\le\Gamma$ y módulo local menor que toda potencia inversa del logaritmo. También $g''(v'(\rho))=-1/v''(\rho)$. En (Media) se observa en el mismo extremo la altura de los equilibrios de pendientes $\rho+z/\sqrt n$. Por (IBcuantitativo) se sustituye la entrada por una browniana de varianza $\chi(\rho)$ con deriva, con error $O_{K,p}((\log n)^{-p})$. La tercera derivada de la media aproximada cuesta $O_K((\log n)^{5/2})$. En (DosPasos) la misma aproximación sirve para dos diferencias segundas consecutivas. El telescopio da una segunda derivada continua. [Revisión §13](avances/objetivo_2/revision.md).
- **Alcance.** Permite aplicar el desarrollo cuadrático uniformemente en cada compacto interior. Sigue siendo una implicación de (CU).

## 2026-12-13 · Coeficiente cúbico de la presión lineal y puntual

- **Resultado bajo (CU).** [Coeficiente](avances/objetivo_2/coeficiente.md) comprueba (CS), (BE), (UC), (IB) de [E] §10 y demuestra (Prom) con pendientes móviles. (SinTaylor) separa las conclusiones previas al desarrollo de segundo orden. Con (Curvatura) y (Dual) se obtiene (CLP) para cada pendiente interior, con uniformidad local. Las dos razones $\Delta_b(\rho)/b^3$ y $[L_c(b)-bg(c)]/b^3$ tienden a $\chi(\rho)^2v''(\rho)/24$, con $c=v'(\rho)$. Dos dictámenes en [revisión §14](avances/objetivo_2/revision.md).
- **Alcance.** Se verifica la cadena completa y se exploran la predicción de un sitio y las consecuencias para la semilla a tiempo finito. La equivalencia de estos coeficientes no identifica la ley límite de la semilla.

## 2026-12-13 · Predicción de un sitio y dos reglas de suma

- **Probado y revisado bajo (CU).** [Predicción](avances/objetivo_2/prediccion.md) demuestra (T) con error $O_{K,A,p}(R^{-1/2}(\log R)^{-p})$ para cada $p>0$. Se admiten tests Lipschitz de la lista completa de incrementos reescalados en las dos coronas espaciales. Se usa (Mix) para el cambio pequeño del test al trasladarlo y (IBcuantitativo) para el promedio de la predicción. Las dos series laterales de covarianzas de los gradientes convergen y la suma bilateral es $\chi$. La suma bilateral de las covarianzas mixtas es $c\chi$. [Revisión §15](avances/objetivo_2/revision.md).
- **Distinción.** No se ha obtenido el ahorro para todo test medible del exterior ni convergencia absoluta de las series en los sitios.

## 2026-12-13 · La varianza por sitio supera estrictamente el piso propuesto

- **Resultado bajo (CU).** [Estricta](avances/objetivo_2/estricta.md) demuestra $\inf_{\rho\in K,\ n\ge1}D_n(\rho)\ge d_K>0$. Se parte de una marca hipotética que separa los óptimos, se reserva una caja vacía anterior de masa uniforme y se prescribe una palabra que da una suma discreta no nula una fila y un pequeño intervalo antes. Así $v'\chi\ge v+2d_K$, estrictamente por encima de $v$. La mejora de los $D_n$ no usa la identificación gaussiana. [Revisión §§16–17](avances/objetivo_2/revision.md) incluye además las tres relecturas independientes de las conexiones entre los lemas de la cadena principal.
- **Alcance.** Quedan disponibles la tasa de (IB), la regularidad de $v''$ y las dos presiones a densidad fija. Se verifica el paso al tiempo finito y a las identidades del perfil de equilibrio.

## 2026-12-13 · Constante de la cola derecha, campo de Euler y respuesta

- **Demostrado bajo (CU), uniforme en compactos.** [Semilla](avances/objetivo_2/semilla.md) verifica (FinP) cuando $Tb^3\to\infty$ y (MD) cuando $x\to\infty$, $x=o(T^{2/3})$. En unidades $\sigma T^{1/3}$ con $\sigma=(v''\chi^2/2)^{1/3}$ el logaritmo de la cola derecha en la característica equivale a $-4x^{3/2}/3$. Hay corrección parabólica a distancias de orden $\sqrt x\,T^{2/3}$ y la misma tasa central en la cola de cada límite subsecuencial característico.
- **Equilibrio.** [Corrientes](avances/objetivo_2/corrientes.md) obtiene conjuntamente el campo de Euler $\sqrt\chi B(x-cs)$ y la ley temporal bilateral de varianza $c\chi$. En la escala transversal, la varianza de la altura anclada es $\chi$ por la distancia media del origen al ancla, con error $O_{K,p}(t^{2/3}(\log t)^{-p})$. [Revisión §18](avances/objetivo_2/revision.md). La tasa de la cola no determina la ley de la semilla.

## 2026-12-13 · Guía del Objetivo 2 e identificación del paisaje a densidad fija

- **Objetivo 2 bajo (CU).** El [índice de resultados](avances/objetivo_2/README.md) reúne el enunciado y el orden de las pruebas de varianza, (IB), regularidad y (CLP). El argumento de identificación posterior es independiente del cierre de esas pruebas.
- **Teorema adicional bajo (CU), con uniformidad local.** [OSBD, (Paisaje)](avances/objetivo_2/paisaje/osbd.md) identifica el campo de cuatro coordenadas con el paisaje dirigido en unidades $\sigma T^{1/3}$ y $\tau T^{2/3}$, $\sigma^3=v''\chi^2/2$, $\tau=2\sigma^2/\chi$. Para probar la unicidad, [interfaces](avances/objetivo_2/paisaje/interfaces.md) determina la corriente en un cambio de pendiente como serie formal y compara observaciones disjuntas. [Barreras](avances/objetivo_2/paisaje/barreras.md) da error $O(\delta^{6/5})$ al comparar dos evoluciones estacionarias con traslaciones promediadas de las restricciones. [Identificación](avances/objetivo_2/paisaje/identificacion.md) interpola en el tiempo, recupera la transición desde semillas finitas y aplica el teorema 1.3 de Dauvergne y Zhang. [Referencia](avances/objetivo_2/paisaje/referencia.md) comprueba el adjunto estacionario y la independencia por tubos del paisaje dirigido.
- **Controles y alcance.** [Revisión §§1–3](avances/objetivo_2/paisaje/revision.md) registra las lecturas independientes por tramos y la relectura adversarial global, con las precisiones incorporadas. [Programa inicial §4](avances/objetivo_2/paisaje/programa.md) registra la comparación con las franjas de la línea del eje. Se trabaja con direcciones $c=v'(\rho)$ correspondientes al intervalo de (CU), que sigue siendo una hipótesis. Se revisan las consecuencias para los procesos de altura y las trayectorias.

## 2026-12-13 · Leyes de altura, geodésicas y espera espacial exacta

- **Bajo (CU), con uniformidad local.** [Consecuencias del paisaje](avances/objetivo_2/paisaje/consecuencias.md) identifica Airy$_2$ y Tracy–Widom GUE para la semilla, las transiciones desde perfiles de crecimiento lineal, las leyes de la entrada afín y del equilibrio (Baik–Rains), la covarianza estacionaria y la convergencia de los caminos casi óptimos. La independencia para perfiles construidos con el pasado corresponde al paisaje futuro.
- **Equilibrios acoplados.** [Horizonte](avances/objetivo_2/paisaje/horizonte.md) obtiene el horizonte estacionario para listas finitas de pendientes a separación $O(T^{-1/3})$. (Atomo) recupera la igualdad exacta en los intervalos de coincidencia mediante cruces, solapamientos y (SinParCercano). En observación ordinaria $\delta^2J_\delta/(2\chi)$ converge, con todos los momentos positivos, a $UZ^2$ con $U$ uniforme en $[0,1]$ y $Z$ normal estándar independiente. En particular $\delta^2\mathbb E J_\delta\to\chi$ en el sentido local uniforme. La brecha espacial sesgada por longitud tiene límite $Z^2$ en las mismas unidades. [Dictámenes §§4–5](avances/objetivo_2/paisaje/revision.md). Se verifica el transporte exacto de las mesetas al tiempo de Euler.

## 2026-12-13 · Transporte exacto de las mesetas y espera temporal

- **Resultado bajo (CU), uniforme en compactos interiores.** [Transporte](avances/objetivo_2/paisaje/transporte.md) compara sin error vertical la diferencia de los perfiles de equilibrio con sus valores en dos orígenes. Con $N=2\chi/\delta^2$ y $t_0=N/c$, los sitios espaciales y los eventos temporales convergen conjuntamente al soporte transportado de la medida del máximo de un browniano con deriva. La espera ordinaria $\mathcal T_\delta/t_0$ difiere en toda norma de momento positiva en $o_K(1)$ de la distancia reescalada al primer sitio discrepante hacia la izquierda. Se obtiene $C_K e^{-k_Ks\delta^2}$ para la cola temporal y $\delta^2\mathbb E^*_{\mathcal D}G^2/\mathbb E^*_{\mathcal D}G=2\chi/c+o_K(1)$ para Palm por eventos. [Revisión §6](avances/objetivo_2/paisaje/revision.md).
- **Pregunta aparte.** Cuánto de la regularidad (CU) se puede verificar sin usar sus consecuencias. Se mantienen separados los enunciados condicionales anteriores.

## 2026-12-13 · Bloque corto y separación de los saltos de pendiente

- **Bajo (CU), local uniforme.** [Bloque](avances/objetivo_2/bloque.md) demuestra $\mathbb P(J_\delta\le n)\asymp_K\min(1,\delta\sqrt n)$ en observación ordinaria. Si $\delta\sqrt n\le1$, la masa del bloque dividida por $\sqrt n$ tiene todos sus momentos positivos de orden $\delta\sqrt n$. La contracción usa una discrepancia necesaria en el pasado y promedia el número de ramas sobre las ubicaciones del bloque. [Revisión §19](avances/objetivo_2/revision.md).
- **Pendiente variable.** [Saltos](avances/objetivo_2/paisaje/saltos.md) prueba que, para el número $N$ de cambios distintos de la lista de gradientes del bloque al variar la pendiente en $\delta$, se tiene $\mathbb E(N-1)^+=o_K(\delta\sqrt n)$ si $\delta\sqrt n\to0$. La prueba excluye las masas positivas pequeñas en sentido relativo y cuenta inversiones de pares de unidades por (Ad) de [A]. [Dos dictámenes §7](avances/objetivo_2/paisaje/revision.md). Se verifica el paso a la topología de Skorokhod en el índice de pendientes.

## 2026-12-13 · Proceso de equilibrios y retornos de Palm

- **Bajo (CU).** [Proceso](avances/objetivo_2/paisaje/proceso.md) identifica el horizonte en la topología $J_1$ del índice con valores en $C_{\rm loc}$ y su evolución en el mismo paisaje futuro. Los parámetros de salto visibles en $[a,b]$ convergen como medida de conteo. Su intensidad media límite por unidad del índice reescalado es $2\sqrt{2/\pi}\sqrt{b-a}$.
- **Brechas espaciales.** [Palm](avances/objetivo_2/palm.md) obtiene $\mathbb P^\circ(G_\delta>m)\asymp_K m^{-1/2}$ para $1\le m\le d_K\delta^{-2}$ por sitio ocupado. El momento de orden $1/2$ es de orden logarítmico. Para órdenes $a>1/2$ se obtiene la constante exacta en la normalización que incluye la intensidad de sitios. [Dictamen §8](avances/objetivo_2/paisaje/revision.md). Se estudia la dependencia de la lista completa de gradientes en un bloque.

## 2026-12-13 · Variación total con todo el exterior

- **Bajo (CU), localmente uniforme.** [Cobertura](avances/objetivo_2/cobertura.md) prueba (Cubrir) y (Deslizante) en todas las normas de momento fijas para el número de bloques con discrepancia. [Mezcla](avances/objetivo_2/mezcla.md) aplica esa cuenta al remuestreo en tubos y al telescopio de leyes condicionales. En equilibrio ordinario la distancia de variación total entre la ley conjunta de $n$ gradientes consecutivos y los dos semiejes a distancia $d$ y el producto de sus marginales es $\le C_K\sqrt{n/d}$. [Dictamen §20](avances/objetivo_2/revision.md). Se estudia la coincidencia local de los incrementos de la semilla con el equilibrio.

## 2026-12-13 · Equilibrio local de la semilla en los mismos relojes

- **Resultado revisado bajo (CU).** [Equilibrio local](avances/objetivo_2/equilibrio_local.md) da coincidencia exacta de los incrementos de semilla y equilibrio en el recinto de ancho $2n$ y duración $n^{3/2}$ que sigue la característica, con costo $C_K\sqrt n\,T^{-1/3}$. Se admiten simultáneamente orígenes a duración comparable a $T$ y distancia transversal $O(T^{2/3})$, incluso entradas con precios sobre esos orígenes. [Revisión §21](avances/objetivo_2/revision.md). Se comprueban las implicaciones para caminos con empates y límites de diferencias.

## 2026-12-13 · Marcas comunes en una proporción de las escalas

- **Bajo (CU).** [Punta](avances/objetivo_2/punta.md) obtiene, para pérdida $h$ y $\theta=(1+h)T^{-1/3}$ pequeño, al menos $\alpha\log(1/\theta)$ losas disjuntas donde cada pareja de caminos cobra una marca común, excepto con probabilidad $\le C\theta^\alpha$. Los caminos parten de una ventana característica de ancho $O(T^{2/3})$ o del equilibrio y terminan en un recinto de ancho $O((1+h)^2)$ y duración $O((1+h)^3)$. En cada losa favorable todos los exactos cobran una misma marca. [Revisión §22](avances/objetivo_2/revision.md). Se compara con [eje, 130] y se usan pruebas de dos bordes a densidad fija.

## 2026-12-13 · Diferencias de Busemann y las dos familias en los saltos

- **Bajo (CU).** [Busemann](avances/objetivo_2/busemann.md) identifica las diferencias de semilla desde el pasado infinito con el potencial de equilibrio, con estabilización exacta local en todas las direcciones de $v'(I)$ salvo las de un conjunto numerable denso aleatorio de pendientes. En cada una de las dos versiones laterales coalescen los árboles con desempate fijo, simultáneamente para todas las pendientes. [Dictamen §23](avances/objetivo_2/revision.md).
- **Saltos aleatorios.** [Tres ramas](avances/objetivo_2/paisaje/ramas.md) excluye tres geodésicas disjuntas en cada salto utilizando la masa del salto y la ausencia de estrellas triples a tiempo prefijado en el paisaje. Cada potencial eterno de gradientes intermedios es el máximo de los dos laterales más constantes. Cada geodésica de esa dirección está calibrada por exactamente una de las versiones, con encuentros arbitrariamente lejanos entre geodésicas de la misma versión. [Dictamen §9](avances/objetivo_2/paisaje/revision.md). Se investiga la simultaneidad de los encuentros con desempates arbitrarios fuera de los saltos.

## 2026-12-13 · Coalescencia con empates y pendiente elegida después de observar los relojes

- **Bajo (CU), local uniforme.** [Empates](avances/objetivo_2/empates.md) prueba que la probabilidad de que alguna pendiente de $J$ en una misma versión tenga dos óptimos estacionarios disjuntos de duración $T$ que llegan a $[0,n]$ es $\le C_{K,\epsilon}(1+|J|T^{1/3})(n/T^{2/3})^{1-\epsilon}$. La cuenta se itera en los bloques donde hay una transición del árbol o un empate a destino fijo. [Revisión §24](avances/objetivo_2/revision.md).
- **Simultaneidad.** Para todas las pendientes de $I$ en cada versión lateral, todos los caminos calibrados hacia cualquier caja acotada comparten marcas a antigüedades arbitrariamente grandes. Se investiga la estructura de la matriz de premios y la exclusión de geodésicas biinfinitas.

## 2026-12-13 · Factorización de la matriz de premios y exclusión de geodésicas biinfinitas

- **Bajo (CU), uniforme en compactos.** [Rango](avances/objetivo_2/paisaje/rango.md) da una representación exacta de los premios en dos ventanas características de ancho $O(T^{2/3})$ como máximo de funciones separadas por suma en las dos puntas. La cantidad de términos tiene momentos uniformes de todo orden. Se usan las tres ramas y una recursión de colas con dos mitades independientes. [Revisión §10](avances/objetivo_2/paisaje/revision.md).
- **Sitios intermedios.** [Corte](avances/objetivo_2/paisaje/corte.md) prueba que todas las geodésicas entre las dos ventanas juntas usan en media una cantidad acotada de sitios en el corte intermedio. La probabilidad de visitar un sitio dado es $\le C_K T^{-2/3}$ y al admitir todas las parejas en un intervalo fijo de direcciones interiores es $\le C_K T^{-1/3}$. (SinBi) excluye geodésicas biinfinitas con alguna velocidad de acumulación en $v'(I)$, en cualquiera de los dos sentidos o en tramos que crecen de ambos lados. [Revisión §11](avances/objetivo_2/paisaje/revision.md).

## 2026-12-13 · El paisaje y los equilibrios en varias direcciones

- **Demostrado bajo (CU).** [Direcciones](avances/objetivo_2/paisaje/direcciones.md) acopla el campo bilateral de equilibrios reescalados al mismo paisaje mediante límites de diferencias de semilla. A cada índice fijo hay igualdad exacta en compactos desde semillas remotas de antigüedad comparable a $L$ en el marco límite, salvo probabilidad $O(L^{-1/3})$. Si los interceptos o las velocidades centrales se separan en las unidades $T^{2/3},T^{-1/3}$, los campos convergen a copias independientes, incluso para rectas centrales que se cruzan. Para separaciones acotadas se identifica la transformación de cizalla. [Revisión §12](avances/objetivo_2/paisaje/revision.md). Se estudia el cambio de la semilla por el plano en la semirrecta.

## 2026-12-13 · Récords en el semieje y sus cuentas de bloques

- **Bajo (CU), en equilibrio ordinario.** [Récords](avances/objetivo_2/records.md) prueba para $a_i=h_{-i}^{-\delta}$ y $M_x=\sup_{i\ge x}a_i$ que $\mathbb P(M_0-\max(a_0,a_1)\le h)\asymp_K\min(1,\delta(1+h))$, incluido $h=0$. Se obtienen los momentos de cada orden de los descensos $M_0-M_n$ y la probabilidad de que la última posición del máximo esté antes de $n$. Se usa la mejora de un bloque por remuestreo de un tubo con control de un competidor de la cola.
- **Cuenta simultánea.** [Cobertura de récords](avances/objetivo_2/cobertura_records.md) cuenta en toda norma de momento fija los bloques de ancho $n$ que quedan a distancia $\le\sqrt n$ del máximo de su cola. [Dictámenes §§25–26](avances/objetivo_2/revision.md). Se investiga la aplicación a la semirrecta con la comparación de la última marca invertida.

## 2026-12-13 · Ganancia del plano y transición en la semirrecta

- **Bajo (CU), en la ventana $|j-cT|\le AT^{2/3}$ con $\rho T^{1/3}\le A$.** [Semirrecta](avances/objetivo_2/semirrecta.md) da $\mathbb P(G(0,j)\le h)\asymp_{K,A}\min(1,(|\rho|+T^{-1/3})(1+h))$ para la ventaja del plano sobre la semilla, incluido el empate. Si $\rho=-\delta$ y $\delta T^{1/3}\to\infty$, toda la ventana tiene la misma ganancia que el récord de equilibrio en los relojes invertidos salvo probabilidad $O_\epsilon((\delta T^{1/3})^{-1+\epsilon})$. Si además $\delta\to0$, la ganancia multiplicada por $\delta$ converge a una exponencial de tasa $2/\chi(0)$. [Revisión §27](avances/objetivo_2/revision.md).
- **Campos en cuatro variables.** [Transición](avances/objetivo_2/paisaje/transicion.md) obtiene en el primer régimen negativo el mismo paisaje para todos los datos entre la semilla y el plano. En la ventana crítica aparece un máximo del paisaje con deriva en un semieje y en el interior plano la evolución de la recta completa con ley puntual GOE. [Revisión §13](avances/objetivo_2/paisaje/revision.md). Se reúne la cadena de pruebas y se revisan sus dependencias.

## 2026-12-13 · Pruebas reunidas a densidad fija

- **Bajo (CU).** [Equilibrio y presión](avances/objetivo_2/manuscrito_equilibrio.md) ([PDF](avances/objetivo_2/output/pdf/manuscrito_equilibrio.pdf)) reúne los capítulos 1 a 26, con (VarLim), (IB), (Curvatura) y (CLP) en 19 a 23. [El paisaje dirigido](avances/objetivo_2/manuscrito_paisaje.md) ([PDF](avances/objetivo_2/output/pdf/manuscrito_paisaje.pdf)) reúne los capítulos 27 a 52. Las [notas fuente](avances/objetivo_2/README.md), las revisiones y los ensayos exploratorios se conservan. El [compilador y el verificador](avances/objetivo_2/edicion/README.md) cotejan rótulos y referencias. Se inicia una revisión cruzada adicional de las dependencias de ambos tomos.

## 2026-12-13 · Relectura de los tomos y diferenciabilidad de la forma

- **Bajo (CU).** Dictámenes independientes de conjunto favorables para [tomo I, §28](avances/objetivo_2/revision.md) y [tomo II, §14](avances/objetivo_2/paisaje/revision.md). Se incorporaron las precisiones sobre el ambiente aumentado, la continuidad a tiempos positivos, el acceso y la uniformidad local.
- **Sin (CU).** [Cruces](avances/objetivo_2/forma/cruces.md), [extremos](avances/objetivo_2/forma/extremos.md) y [diferenciabilidad](avances/objetivo_2/forma/diferenciabilidad.md) prueban $g\in C^1((0,1))$ para OSBD mediante etapas en tubos inclinados y ocurrencia disjunta. [Dictámenes §§1–3](avances/objetivo_2/forma/revision.md). Se investiga si las fluctuaciones excluyen un mismo apoyo para dos direcciones.

## 2026-12-13 · Ruido de Poisson en la corriente ordinaria

- **Sin (CU), para cada apoyo $r=r(c)$ en $0<c<1$.** [Entrada de Poisson](avances/objetivo_2/forma/poisson.md) y [límite de colas](avances/objetivo_2/forma/limite_colas.md) prueban que $Q(t)=h_0(t)-h_m(0)$, $m\ge0$, domina en orden convexo a $Q(s)+\Pi_{v(r)}(t-s)$ para $0\le s\le t$, con el proceso de Poisson independiente. En particular $\mathbb E|J_0(t)-tv(r)|\ge(1+o(1))\sqrt{2tv(r)/\pi}$. Se mueven inserciones enteras hasta la entrada de un tándem finito y se pasa a la recta por promedio espacial. [Dictámenes §§4–5](avances/objetivo_2/forma/revision.md). Se busca una contradicción con esta cota si existe un tramo afín de $g$.

## 2026-12-13 · Concavidad estricta de la forma de semilla

- **Sin (CU).** [Conectores](avances/objetivo_2/forma/conectores.md), [velocidades](avances/objetivo_2/forma/velocidades.md) y [concavidad](avances/objetivo_2/forma/concavidad.md) prueban (FormaEstricta). La función $g$ es $C^1$ estrictamente cóncava en $(0,1)$ y $v$ es $C^1$ en la recta. Un tramo afín de $g$ implicaría $\mathbb E|J_0(t)-tv|=o(\sqrt t)$ en el equilibrio de su apoyo, en contradicción con (RuidoTemporal). [Dictámenes §§6–8](avances/objetivo_2/forma/revision.md). El siguiente problema es obtener módulos de continuidad cuantitativos de $v'$ y $-g'$.

## 2026-12-13 · Módulo cuantitativo de la velocidad

- **Sin (CU), local uniforme en pendientes de velocidad interior.** Tras comprobar [las cotas de partida](avances/objetivo_2/forma/puntual.md) se obtiene [ModuloV](avances/objetivo_2/forma/modulo_v.md), $|v'(r)-v'(s)|\le C_K(\log(\mathrm e+1/|r-s|))^{-1/1000}$. La pérdida de la semilla a tiempos menores se descuenta con una potencia pequeña y el exceso en los tubos se estima a dos radios de pendiente. [Dictámenes §§9–10](avances/objetivo_2/forma/revision.md). Se estudian las consecuencias para (Geom) de [C] y [E].

## 2026-12-13 · Momentos del equilibrio y presión sin supuestos de curvatura

- **Sin (CU), en compactos de velocidades interiores.** [Encaje](avances/objetivo_2/forma/encaje.md) prueba (Geom), momentos exponenciales de un sitio, localización del exceso mediante los relojes cercanos y una banda de radio $C T/(\log T)^{1/1000}$ para caminos de equilibrio. [Presión subcuadrática](avances/objetivo_2/forma/subcuadratica.md) obtiene $\Delta_b\le C b^2/\log(1/b)$ por [E] §§3–4. [Dictámenes §11](avances/objetivo_2/forma/revision.md), con el cociente de tiempos corregido en (LocalExp). Se sigue investigando la regularidad cuantitativa de la aplicación inversa.

## 2026-12-13 · Coalescencia y dos bloques sin (CU)

- **Uniforme en compactos de pendientes con velocidad interior.** [Densidad](avances/objetivo_2/forma/densidad.md) combina la energía de la proyección de un gradiente con el conteo de las aristas estrictas de Monge. Da probabilidad $O(T^{-1/9})$ de antepasados distintos para destinos vecinos con desempate común y extinción en media de una inserción a tasa $O(T^{-1/12})$. [Dos bloques](avances/objetivo_2/forma/dos_bloques.md) retira el término remoto de la covarianza de actividad por cancelación de los pesos y prueba $\operatorname{Var}S_n\le C n^{3/2}\log^{3/2}(2+n)$. [Dictámenes §§12–13](avances/objetivo_2/forma/revision.md). Se investiga la velocidad relativa de discrepancias de dos clases usando la coalescencia.

## 2026-12-13 · Adelantamientos en una ventana de antepasado común

- **Sin (CU), en compactos interiores.** [Adelantamientos](avances/objetivo_2/forma/adelantar.md) prueba que las etiquetas presentes en dos mitades al final de una losa debieron adelantarse si la pendiente intermedia tiene antepasado común. El transporte por la fila final y [A, §4] cuantifican la separación de velocidades de secantes. Se obtiene $-g'\in C^{0,\alpha}_{\rm loc}$ para todo $\alpha<1/32$. [Dictamen §14](avances/objetivo_2/forma/revision.md). Se investiga el control de los momentos temporales sin (CU).

## 2026-12-13 · Momentos casi difusivos sin (CU)

- **Ley ordinaria, uniforme en compactos de $r<r_*$.** [Olvido](avances/objetivo_2/forma/acoplar.md) prueba una tasa para el acoplamiento de un gradiente. [Tiempo](avances/objetivo_2/forma/momentos_tiempo.md) cancela el borde remoto contra una actividad alejada y cuenta los contactos de dos tiempos conservando el peso de la corriente. [Espacio](avances/objetivo_2/forma/momentos_espacio.md) usa el tándem en horizonte finito. Quedan $\|J_0(t)-tv(r)\|_q\le C_q\sqrt{1+t}\log^{3/2}(2+t)$ y $\|\max_{k\le n}|S_k-rk|\|_q\le C_q\sqrt n\log^{3/2}(2+n)$ para todo orden fijo. En particular $\|J_\delta\|_q\le C_q\delta^{-2}\log^3(2+1/\delta)$ en la notación de [I]. [Dictámenes §§15–16](avances/objetivo_2/forma/revision.md) con aclaraciones sobre el acoplamiento de entradas dependientes y los extremos diádicos. Se investiga la mejora de las tasas de coalescencia y de la regularidad de la forma.

## 2026-12-13 · Coalescencia de una ventana entera mediante umbrales

- **Sin (CU).** [Umbral](avances/objetivo_2/forma/umbral.md) prueba, al proyectar indicadores enteros, que la probabilidad de antepasados distintos para dos destinos a distancia $m$ es $\le C(m^2\log^3(2+m)/(1+t))^{1/3}$. A distancia uno la cota mejora a $C_\epsilon t^{-2/5+\epsilon}$. Da $|g'(x)-g'(y)|\le C\sqrt\delta\log^3(2/\delta)$ en compactos interiores, $\delta=|x-y|>0$. [Revisión §17](avances/objetivo_2/forma/revision.md). El [programa](avances/objetivo_2/forma/programa.md) documenta la vía para el otro módulo y el obstáculo de integrabilidad uniforme del intento directo.

## 2026-12-13 · Un módulo de velocidad y momentos de orden creciente

- **Sin (CU).** [Oscilación](avances/objetivo_2/forma/oscilacion.md) demuestra un control exponencial de la martingala inversa desde una lista arbitraria a partir de una conexión. [Ventanas](avances/objetivo_2/forma/ventanas.md) y [módulo](avances/objetivo_2/forma/estirado.md) prueban $|v'(r+h)-v'(r)|\le C\exp(-d\sqrt{\log(2+1/|h|)})$. [Orden](avances/objetivo_2/forma/orden.md) cuantifica la cota de fluctuaciones con un factor $q^4$ en la norma de orden $q$. [Revisión §§18–19](avances/objetivo_2/forma/revision.md). Se estudia el ahorro en la característica por dos bandas independientes.

## 2026-12-13 · Vacío a exponente dos y varianza lineal sin (CU)

- **Sin (CU), ley ordinaria, localmente en $r<r_*$.** [Bandas](avances/objetivo_2/forma/bandas.md) usa dos máximos confinados independientes. [Testigos](avances/objetivo_2/forma/testigos.md) y [aristas](avances/objetivo_2/forma/aristas.md) permiten cobrar los contactos de dos tiempos sin pérdidas. [Difusivo](avances/objetivo_2/forma/difusivo.md) prueba $\|S_n-rn\|_q\le C_q\sqrt n$, la misma escala para la corriente, el piso de varianza $v/v'$ y el ajuste en (IB). En particular **(Objetivo) de [I] vale sin (CU)** y las normas de cada orden fijo de la primera discrepancia en espacio y en tiempo son $O_q(\delta^{-2})$. También se obtiene $-g'\in C^{0,1/2}_{\rm loc}$. [Revisiones §§20–22](avances/objetivo_2/forma/revision.md). La identificación browniana y la presión cúbica de los tomos siguen bajo (CU). Se investiga la escala de los premios para una variación local dada de la velocidad.

## 2026-12-13 · Fluctuación característica y regularidad de potencia de la velocidad

- **Sin (CU), uniforme en compactos interiores.** [Franjas](avances/objetivo_2/forma/franja.md) y [réplicas](avances/objetivo_2/forma/replicas.md) demuestran (AnchuraLocal), $\sup_{t\le T}\mathbb E|X_r(t)|\le C(1/h+hT\overline w_h(r))$, donde $\overline w_h$ suma las oscilaciones de $v'$ en intervalos vecinos con pesos geométricos. [Potencia](avances/objetivo_2/forma/potencia_v.md) da $v'\in C^{0,\alpha}$ para algún $\alpha>0$ en cada compacto. [Dictámenes §§23–24](avances/objetivo_2/forma/revision.md). Se investiga la geometría a la escala dada por el módulo local.

## 2026-12-13 · Comparabilidad de incrementos vecinos de la velocidad

- **Sin (CU), en compactos interiores.** Para $w_h(r)=v'(r+h)-v'(r-h)$, [inmovilidad](avances/objetivo_2/forma/inmovilidad.md) prueba que $T h^2 w_h\to0$ fuerza $h X_r(T)\to0$ en primera norma y barreras estrechas a escala $h^{-2}$. [Duplicación](avances/objetivo_2/forma/duplicacion.md) usa los costos de cruzar una lista de barreras a tiempos libres y prueba $w_{2h}\le C w_h$. [Dictamen §25](avances/objetivo_2/forma/revision.md). Se estudia cómo adaptar las pruebas de equilibrio a esa escala local. Esta comparabilidad por sí sola no implica (CU).

## 2026-12-13 · Puentes y premios a la escala de la velocidad

- **Sin (CU).** [Escalas](avances/objetivo_2/forma/escalas.md) invierte $T=B^2/w_{1/B}$ y [puentes](avances/objetivo_2/forma/puentes.md) prueba momentos de todas las pérdidas y ajuste espacial en ventanas de ancho $B^2$ por cruce de dos comparadores. [Premio superior](avances/objetivo_2/forma/premio_superior.md) da una cola exponencial para cualquier subintervalo con penalización lineal de la oscilación transversal. [Dictámenes §§26–27](avances/objetivo_2/forma/revision.md), con corrección del exponente intermedio en la suma diádica. Se estudia la cota inferior de premios altos y la mezcla en estas unidades.

## 2026-12-13 · Presión en términos del incremento de la velocidad

- **Sin (CU), localmente uniforme.** [Mezcla](avances/objetivo_2/forma/mezcla.md) obtiene (Mix) sin pérdida a escala difusiva. [Contactos](avances/objetivo_2/forma/contactos.md) extiende la ecuación del perfil y (Pocos) con una nueva retirada del extremo remoto. [Derecha](avances/objetivo_2/forma/derecha.md) prueba para $c=v'(r)$ la equivalencia de orden $L_c(b)-b g(c)\asymp\Delta_b(r)\asymp b^2[v'(r+b)-v'(r-b)]$ y el exponente de la tasa para premios altos en unidades locales. [Dictámenes §§28–29](avances/objetivo_2/forma/revision.md). Se investigan las consecuencias para la ley del punto de separación y la comparación de escalas.

## 2026-12-13 · Ramificación y control del pasado de las cajas

- **Sin (CU).** [Ramas](avances/objetivo_2/forma/ramas.md), [regularidad](avances/objetivo_2/forma/regularidad.md) y [estabilidad](avances/objetivo_2/forma/estabilidad.md) dan (OrigenesLibres), (CuatroLibre) y (VariacionLibre). [Relleno](avances/objetivo_2/forma/relleno.md) produce el encuentro común con probabilidad positiva en las unidades locales y [coronas](avances/objetivo_2/forma/coronas.md) reemplaza el control en otras direcciones por un anidamiento de comparadores desde cortes cada vez más antiguos. [Dictámenes §§30–31](avances/objetivo_2/forma/revision.md). Se investiga la comparación de contactos condicionando fuera de cajas de distinto tamaño.

## 2026-12-13 · Comparación de las masas sin curvatura uniforme

- **Sin (CU).** [Cambio](avances/objetivo_2/forma/cambio.md), [datos](avances/objetivo_2/forma/datos.md), [empalme](avances/objetivo_2/forma/empalme.md) y [comparación](avances/objetivo_2/forma/comparacion.md) prueban (CompararLibre) con costo de toda potencia inversa del logaritmo. Esto da la convergencia local uniforme de $M_n$ por suma diádica. [Dictámenes §§32–33](avances/objetivo_2/forma/revision.md). Se revisa el paso al principio de invariancia y después a las diferencias segundas relativas de la velocidad.

## 2026-12-13 · Cierre propuesto de la curvatura por la entrada gaussiana

- **Línea sin (CU), con revisiones por capítulo.** [Browniano](avances/objetivo_2/forma/browniano.md) obtiene (IB) cuantitativo y $\chi=2M_\infty/v'$ y [curvatura](avances/objetivo_2/forma/curvatura.md) prueba (Cociente), la sumabilidad de los errores relativos en las diferencias segundas de $v$. De ahí (CurvaturaLibre), $0<\inf_K v''\le\sup_K v''<\infty$ para compactos de pendientes con velocidad interior. [Dictámenes §§34–35](avances/objetivo_2/forma/revision.md). Se mantiene la hipótesis explícita en los dos tomos originales. Queda en curso la verificación global de la ruta separada, incluido el uso de insumos de esos tomos.

## 2026-12-13 · Curvatura en las direcciones interiores y cierre del tomo III

- **OSBD a densidad fija.** [La curvatura de la forma](avances/objetivo_2/manuscrito_forma.md) ([PDF](avances/objetivo_2/output/pdf/manuscrito_forma.pdf)) reúne la prueba independiente de (CU) en $I_*=(-\infty,r_*)$, donde $v'$ toma todos los valores de $(0,1)$. Las [auditorías integradas §§37–39](avances/objetivo_2/forma/revision.md) de los capítulos 53–103 fueron favorables y se incorporaron las precisiones indicadas. [Bernstein](avances/objetivo_2/forma/bernstein.md) da además colas $C\exp(-d n\delta^2)$ para las esperas espacial y temporal antes de usar la curvatura. Se preservan las pruebas bajo (CU) de los dos primeros tomos. [Aplicación](avances/objetivo_2/forma/aplicacion.md) verifica el paso a (CLP) y, usando la identificación del tomo II, al paisaje dirigido y la semilla para todo compacto de direcciones interiores.
- Se investiga una tasa de potencia para (IB) y la varianza. El primer paso es una [intervención de tres filas](avances/objetivo_2/tasas/intervencion.md) con costo exponencial en la longitud en lugar de la inserción instantánea.

## 2026-12-13 · Una tasa de potencia en el Objetivo 2

- **Equilibrio ordinario, localmente uniforme en la pendiente.** [Intervención](avances/objetivo_2/tasas/intervencion.md), [reinicio](avances/objetivo_2/tasas/reinicio.md) y [comparación](avances/objetivo_2/tasas/potencia.md) comparan separaciones y contactos con un error $O(n^{-\kappa})$ para algún $\kappa>0$. [Perfil](avances/objetivo_2/tasas/perfil.md) da error de potencia en la varianza por sitio y en (IB) para la distancia acotada Lipschitz, y $O(R^{-1/2-\epsilon})$ en (T). [Curvatura](avances/objetivo_2/tasas/curvatura.md) da regularidad Hölder local de $\chi$ y $v''$. [Revisiones §§1–4](avances/objetivo_2/tasas/revision.md). Se estudia una aproximación para la presión por un balance de fronteras con una observación central.

## 2026-12-13 · Error de potencia en (CLP)

- **Presión a densidad fija.** [Losa](avances/objetivo_2/tasas/losa.md) y [balance](avances/objetivo_2/tasas/balance.md) cuantifican el balance de [E, §10] con una observación central. [Máximos](avances/objetivo_2/tasas/maximos.md) trabaja con el browniano de caída lineal de Brown–Resnick y obtiene un error relativo uniforme en los precios futuros. [Presión](avances/objetivo_2/tasas/presion.md) lo itera y da para ambas presiones el término cúbico $\chi^2v''/24$ con resto $O_K(b^{3+\epsilon})$ para algún $\epsilon>0$. [Revisiones §§5–7](avances/objetivo_2/tasas/revision.md). Se investiga la traducción de estas tasas a la semilla finita.

## 2026-12-14 · Tasa a tiempo finito para la cola derecha

- [Momento puntual](avances/objetivo_2/tasas/finito.md) da en dirección exacta $c=n/T$ el logaritmo del momento centrado de la semilla con error $O_K(\log^2(2+X)+X b^\epsilon)$ en $X=T b^3\ge1$. Se deduce el error $O_K(\log(2+x)x^{-3/4}+(\sqrt{x}/T^{1/3})^{\epsilon/2})$ en el logaritmo de la cola derecha dividido por $x^{3/2}$, incluida la corrección por desplazamiento transversal. [Dictamen §8](avances/objetivo_2/tasas/revision.md). El [programa cuantitativo](avances/objetivo_2/cuantitativo/programa.md) estudia la distribución de la semilla a niveles fijos por la propiedad de Gibbs de las líneas de Airy y el balance de interfaces.

## 2026-12-14 · Dos barreras con tasa de potencia

- [Revisión integral §9](avances/objetivo_2/tasas/revision.md) favorable para el [cuarto tomo](avances/objetivo_2/manuscrito_tasas.md) ([PDF](avances/objetivo_2/output/pdf/manuscrito_tasas.pdf)). Se precisó el rango de la estimación para el momento a tiempo finito.
- [Entrada](avances/objetivo_2/cuantitativo/entrada.md), [huecos](avances/objetivo_2/cuantitativo/huecos.md), [barreras](avances/objetivo_2/cuantitativo/barreras.md) y [transición](avances/objetivo_2/cuantitativo/transicion.md) dan (PruebasPotencia), comparación de OSBD con el paisaje dirigido para una barrera inicial continua en el sentido del dominio y una prueba final en la red, integrando en browniano más Lebesgue vertical. [Dictámenes §§1–2](avances/objetivo_2/cuantitativo/revision.md). La entrada de semilla exige cambiar de ley o retirar esa integración. Se ensaya una sección independiente de Airy y sustitución a tiempos dobles.

## 2026-12-14 · Una tasa de potencia para Airy$_2$ y GUE

- [Techos](avances/objetivo_2/cuantitativo/techos.md) y [entrada de Airy](avances/objetivo_2/cuantitativo/aire.md) aplican el teorema 1.8 de [Dauvergne](https://arxiv.org/pdf/2302.00097#page=6) con costo global $e^{CD^3}$. [Tramo posterior](avances/objetivo_2/cuantitativo/futuro.md) y [semilla](avances/objetivo_2/cuantitativo/semilla.md) dan (SemillaPotencia), error $O_K(T^{-a})$ en la distribución para todos los rectángulos superiores de la sección en una ventana de radio $\nu(\log T)^{1/3}$ en unidades del paisaje, incluidos los umbrales puntuales GUE. [Dictámenes §§3–4](avances/objetivo_2/cuantitativo/revision.md). Se estudian el sentido de tiempo inverso, orígenes aleatorios y varias semillas. El control de rectángulos no establece por sí solo un acoplamiento uniforme con la misma tasa.

## 2026-12-14 · Orígenes, cortes y caminos casi óptimos

- [Módulo e inversión](avances/objetivo_2/cuantitativo/modulo.md) da las tasas para el origen variable, momentos y marginal GUE. [Máximos](avances/objetivo_2/cuantitativo/maximizador.md) obtiene una densidad acotada de la posición y una cota de casi empates de dos zonas. [Transferencia](avances/objetivo_2/cuantitativo/posicion.md) y [aplicaciones](avances/objetivo_2/cuantitativo/aplicaciones.md) dan tasas para GOE, Baik–Rains y la ley conjunta del valor y la posición en un corte interior de la semilla. [Caminos](avances/objetivo_2/cuantitativo/caminos.md) da (TodosCaminos) simultáneamente en los tiempos, con presupuesto de pérdida, para semilla o equilibrio. [Dictámenes §§5–8](avances/objetivo_2/cuantitativo/revision.md). Esta comparación de caminos dentro del mismo ambiente no da por sí sola una tasa para la ley del camino completo en el paisaje.

## 2026-12-14 · Densidad del origen y covarianzas

- El [quinto tomo](avances/objetivo_2/manuscrito_aire.md) ([PDF](avances/objetivo_2/output/pdf/manuscrito_aire.pdf)) reúne los capítulos 114–128. [Covarianzas](avances/objetivo_2/cuantitativo/covarianza.md) y [densidad](avances/objetivo_2/cuantitativo/densidad.md) dan tasas para las correlaciones promediadas sobre ventanas mesoscópicas. El perfil límite de la posición de origen en la característica tiene densidad estrictamente positiva con extensión entera y cotas $ce^{-C |x|^3}\le p(x)\le Ce^{-c|x|^3}$. [Dictamen §9](avances/objetivo_2/cuantitativo/revision.md). Se estudia la transición a partir de varias semillas mediante el control del costo de unir secciones en una misma entrada.

## 2026-12-14 · Tasa uniforme para varias semillas

- [Revisión integral del tomo V, §10](avances/objetivo_2/cuantitativo/revision.md) favorable. En [transiciones](avances/objetivo_2/transiciones/programa.md) se descartó el [empalme con exteriores libres](avances/objetivo_2/transiciones/varias.md). [Diferencias](avances/objetivo_2/transiciones/diferencias.md), [dominación](avances/objetivo_2/transiciones/dominio.md), [malla](avances/objetivo_2/transiciones/malla.md), [eliminación](avances/objetivo_2/transiciones/eliminar.md) y [costo de prescripción](avances/objetivo_2/transiciones/pesos.md) dan [Finitas](avances/objetivo_2/transiciones/finitas.md). El error al comparar la acción sobre $m$ semillas con la del paisaje dirigido en cualquier rectángulo superior de salida es $Ce^{-cH}$ si $H\ge H_0+C_0\log(2m+2)$ y $(m+1)H\le\epsilon_0\log T$, en una ventana de radio $A H^{1/3}$. Es una tasa de potencia para $m$ fijo sin condición de separación. [Dictámenes §§1–4](avances/objetivo_2/transiciones/revision.md). Se investiga una selección adaptativa para entradas de soporte arbitrario.

## 2026-12-14 · Comparación de las transiciones para datos arbitrarios

- [Traslaciones localizadas](avances/objetivo_2/transiciones/trasladar.md) adapta [76 del eje](eje/avances/76_traslacion_de_la_hoja.md) en la referencia. [Celdas](avances/objetivo_2/transiciones/celdas.md) limita la cantidad de intervalos cercanos al máximo de una hoja con bonos arbitrarios. [Selección](avances/objetivo_2/transiciones/adaptativa.md) obtiene (TransicionGeneral) con error $C\exp[-c(\log T)^{1/10}]$ para una barrera sobre la salida de cualquier perfil determinista en una ventana fija, con redondeos y sin restricción de cardinalidad. [Dictámenes §§5–6](avances/objetivo_2/transiciones/revision.md). Para tiempos muy cercanos se investiga la acción en ventanas largas por independencia de tubos y una expansión en rachas de incumplimientos.

## 2026-12-14 · Una barrera para toda la evolución de un perfil

- [Rachas](avances/objetivo_2/transiciones/rachas.md) y [ventanas largas](avances/objetivo_2/transiciones/largas.md) permiten sustituir una franja temporal corta conservando el mismo dato y el mismo test futuro. [Cortes](avances/objetivo_2/transiciones/cortes.md), [tiempos](avances/objetivo_2/transiciones/tiempos.md), [módulo](avances/objetivo_2/transiciones/modulo.md) y [barrera](avances/objetivo_2/transiciones/barrera.md) dan (BarreraTemporal) con error $C\exp[-c(\log T)^{1/40}]$ en todas las pruebas conjuntas superiores en un compacto alejado de tiempo cero, con crecimiento lineal y ancla a la entrada. Para tiempos separados se conserva el exponente $1/10$. [Revisiones §§7–9](avances/objetivo_2/transiciones/revision.md). Estudiamos la tasa para la ley conjunta de varios perfiles con los mismos relojes.

## 2026-12-14 · Barreras de la corriente y cierre del tomo VI

- [Equilibrio](avances/objetivo_2/transiciones/equilibrio.md) da (CorrienteConjunta), con perturbación de la pendiente de tamaño $T^{-1/3}$ y opción de centrar por la media. [Revisión §§10–11](avances/objetivo_2/transiciones/revision.md) favorable para esa nota y para los capítulos 129–146 en conjunto. [Transiciones y barreras](avances/objetivo_2/manuscrito_transiciones.md) ([PDF](avances/objetivo_2/output/pdf/manuscrito_transiciones.pdf)) incluye las comprobaciones y precisiones de enunciados. El [programa de comparación de campos](avances/objetivo_2/campo/programa.md) introduce las adaptaciones en estudio de [30–31 y 83–87 del eje](eje/avances/manuscrito_eje.md).

## 2026-12-14 · Acoplamiento de una hoja en los dos argumentos

- [Horizonte](avances/objetivo_2/campo/horizonte.md), [puentes](avances/objetivo_2/campo/puentes.md) y [contacto](avances/objetivo_2/campo/contacto.md) prueban (ContactoCelda) por parada al primer incremento fijo de la diferencia. [Geometría](avances/objetivo_2/campo/geometria.md), [localización](avances/objetivo_2/campo/localizar.md), [celdas activas](avances/objetivo_2/campo/activas.md), [perfil común](avances/objetivo_2/campo/pegar.md) y [acoplamiento](avances/objetivo_2/campo/acoplar.md) adaptan [83–86 del eje](eje/avances/manuscrito_eje.md) usando (VentanaLarga). La norma uniforme en ambas puntas para una hoja admite error y probabilidad de fallo $\le C\exp[-d(\log T)^{1/40}]$ en una ventana creciente, localmente en la pendiente. [Dictámenes §§1–3](avances/objetivo_2/campo/revision.md), incluida la corrección del margen en (LibresArriba). Se trabaja en la extensión simultánea en los tiempos.

## 2026-12-14 · Tasa para la convergencia al paisaje dirigido

- [Módulo de las cuatro variables](avances/objetivo_2/campo/cuatro.md) y [campo](avances/objetivo_2/campo/campo.md) prueban (PaisajeConTasa). Para $L_T=\exp(\kappa(\log T)^{1/40})$ se acoplan los relojes y el paisaje con error simultáneo $\le L_T^{-5}$ entre todos los puntos en la ventana de radio $L_T$ separados en tiempo por al menos $1/L_T$, y acceso salvo probabilidad $\le C L_T^{-70}$. [Dictamen §4](avances/objetivo_2/campo/revision.md). Este acoplamiento se elige por escala. Se investigan un acoplamiento único en todas las escalas y, para (IB), una aproximación casi segura con error de potencia por sustitución de los incrementos desde el centro hacia el exterior.

## 2026-12-14 · Aproximación casi segura de potencia para (IB)

- [Pesos](avances/objetivo_2/campo/pesos.md) y [anillos](avances/objetivo_2/campo/anillos.md) dan (CoronaExterior) en variación total, conservando el exterior observado con ruido. [Aproximación fuerte](avances/objetivo_2/campo/fuerte.md) quita el ruido y obtiene (IBFuerte). A sitio y tiempo fijos con la ley ordinaria, en un mismo acoplamiento con un browniano bilateral para todos los $n$, el error uniforme en $[-n,n]$ es $\le n^{1/2-a}$ para todos los enteros $n\ge N$ salvo probabilidad $\le C N^{-a}$, con $a>0$ y constantes uniformes en compactos interiores. En particular vale casi seguramente a partir de un tamaño aleatorio. [Dictamen §5](avances/objetivo_2/campo/revision.md). El siguiente paso es la extensión al campo de Euler y al acoplamiento en escala característica.

## 2026-12-14 · Transporte casi seguro y paisaje en todas las escalas

- [Euler](avances/objetivo_2/campo/euler.md) extiende (IBFuerte) al campo espacio-temporal de Euler y da las leyes de Strassen y Chung, con una única energía bilateral. [Escalas](avances/objetivo_2/campo/escalas.md) prueba (PaisajeFuerte) mediante franjas independientes y el control del paso por tiempo cero. En un mismo acoplamiento del paisaje y los relojes se controla el campo conjunto en todos los tamaños reales suficientemente grandes, con acceso y error $\le S_T^{-4}$ en la caja creciente de radio $S_T=\exp(\xi(\log T)^{1/40})$ fuera de la diagonal temporal a distancia $1/S_T$. [Dictámenes §§6–7](avances/objetivo_2/campo/revision.md). Se investigan el campo estacionario a escala característica y el horizonte con tasa en el parámetro.

## 2026-12-14 · Equilibrio bilateral a escala KPZ en el mismo paisaje

- [Semillas remotas](avances/objetivo_2/campo/lejos.md) da (ListaFuerte) para listas deterministas de pendientes crecientes en número y (EquilibrioFuerte) para la dirección central. Una misma trayectoria estacionaria bilateral de OSBD se aproxima al campo de Busemann de un mismo paisaje en todos los tamaños reales grandes con error en unidades del paisaje $\le S_T^{-3}$ en radio $S_T^{1/2000}$, incluso en tiempos negativos. [Dictamen §8](avances/objetivo_2/campo/revision.md). El browniano de (IBFuerte), de mejor tasa espacial, se construyó por separado. Se investiga el cambio de índice para todo el horizonte.

## 2026-12-14 · Un salto dominante de los gradientes

- [Oscilaciones en varias escalas](avances/objetivo_2/saltos/varias.md) controla la suma de las potencias $3/2$ de las oscilaciones normalizadas de equilibrio. Permite aplicar (Inversion) con parámetros fijos en una escala buena. [Masa](avances/objetivo_2/saltos/masa.md) obtiene (SaltoDominante) y (GrandesCerca). Si $z=\delta\sqrt n\le1$, la masa total en el bloque menos el salto más grande supera $2 z^{1/6}\sqrt n$ con probabilidad $\le C z^{9/8}$, uniformemente en $n$ y en compactos interiores. [Dictámenes §§1–2](avances/objetivo_2/saltos/revision.md). Se investiga el control de $J_1$ por desplazamiento de esos saltos y cómo cuantificar el costo de una masa positiva muy pequeña.

## 2026-12-14 · El horizonte en todas las escalas

- [Malla de pendientes](avances/objetivo_2/saltos/malla.md) y [proceso](avances/objetivo_2/saltos/proceso.md) dan (HorizonteConTasa) con un mismo cambio de índice $J_1$ en toda la caja espacial y temporal para cada intervalo determinista a tamaño fijo. (HorizonteFuerte) da la versión simultánea casi segura para todos los tamaños reales grandes, con cambios globales que pueden mover los extremos de intervalos interiores. [Dictamen §3](avances/objetivo_2/saltos/revision.md). Para los indicadores exactos de primera discrepancia se estudia cómo controlar el acercamiento de curvas sin solapamiento largo. Se ensaya una prueba de contacto en las dos caras de una franja.

## 2026-12-14 · Dos diferencias no constantes cerca de un máximo del paisaje

- [Cuatro puentes](avances/objetivo_2/saltos/cuatro.md), [dos paradas](avances/objetivo_2/saltos/paradas.md) y [contacto](avances/objetivo_2/saltos/contacto.md) prueban (ContactoDoble) para dos hojas independientes y precios deterministas arbitrarios de soporte controlado. En una celda de ancho $K r^2$ con dos diferencias no constantes y pérdida conjunta $\le K r$, el costo es $\le K' r^7$. Los factores son polinómicos en la ventana ampliada y el logaritmo de la resolución. [Revisión §4](avances/objetivo_2/saltos/revision.md) favorable tras precisar la uniformidad de (LibresArriba) y el soporte.
- [Programa](avances/objetivo_2/saltos/programa.md) registra la dificultad de transportar disjunción. Se ensaya la comparación por intercambio de las cuatro consultas y exclusión de cercanía persistente con los relojes originales.

## 2026-12-14 · Dos pares de óptimos en una losa fresca

- [Cortes](avances/objetivo_2/saltos/cortes.md) e [intercambio](avances/objetivo_2/saltos/intercambio.md) prueban (Intercambio). Los dos óptimos externos son disjuntos y los dos por entrada comparten prefijo hasta el medio. Pedir además pérdida de intercambio en $[0,r^{100}]$ en unidades centradas cuesta $\le C r^\alpha$, con radios y separaciones recíprocas hasta $r^{-\alpha}$ y $L_T\ge r^{-1000}$. Las entradas son deterministas arbitrarias en una lista común. [Revisión §5](avances/objetivo_2/saltos/revision.md) favorable. El exponente procede del costo por celda de dos contactos y del control de cercanía persistente en los relojes originales.
- Falta retirar la restricción de resolución si se quiere una tasa de potencia hasta la unidad de masa. Se explora mirar las dos caras en anillos temporales consecutivos alrededor de cada cruce, condicionando en ambas regiones exteriores.

## 2026-12-14 · Separación de óptimos a escala de potencia

- [Anillo](avances/objetivo_2/saltos/anillo.md), [radios](avances/objetivo_2/saltos/radios.md), [centro](avances/objetivo_2/saltos/centro.md) y [separación](avances/objetivo_2/saltos/repulsion.md) prueban (Repulsion). A duración $T\ge r^{-100}$, para una consulta con precios iniciales y terminales aditivos deterministas, el costo de que algún óptimo tenga a su izquierda otro óptimo entre sus propias puntas, disjunto en toda la losa pero a distancia $\le r^2\tau T^{2/3}$ en algún tiempo interior, es $\le C_\epsilon r^{2-\epsilon}$. Se admiten radios de puntas $r^{-a}$ y margen temporal $r^a$ en unidades de la losa. [Revisiones §§6–9](avances/objetivo_2/saltos/revision.md) favorables, con la limitación de un intento anterior en §6.
- Para cada centro se leen anillos desde los dos exteriores con los perfiles reales prolongados. La convergencia al paisaje se pide sólo a razón fija. La contracción de posiciones entre escalas y la cota de precio en la mayoría de los centros interiores no se usan como condicionamiento. Siguiente aplicación, mejorar (Pequena) hasta masas de una unidad.

## 2026-12-14 · Masa pequeña y separación con potencia, sin límite previo

- [Pérdidas](avances/objetivo_2/saltos/perdidas.md) y [pequeña masa](avances/objetivo_2/saltos/pequena.md) prueban (PequenaPotencia) y (SeparadosPotencia) con [revisión §10](avances/objetivo_2/saltos/revision.md) favorable. En la ley ordinaria para $z=\delta\sqrt n$ se tiene $\mathbb E\#\{0<m_j\le\theta\sqrt n\}\le C z\theta^b$, hasta masas individuales de una unidad y todo $0<\theta\le1$. Para $0<z\le1$ se tiene $\mathbb E(N_n-1)^+\le C z^{1+d}$, además de momentos negativos de la masa condicional y de orden mayor que uno de la cuenta. Los exponentes son locales uniformes.
- Siguiente aplicación, sincronizar saltos visibles y soportes de las medidas de discrepancia en el acoplamiento de todo el horizonte y cuantificar las leyes de primera espera.

## 2026-12-14 · Fechas, marcas y soportes de todas las discrepancias

- [Visibles](avances/objetivo_2/saltos/visibles.md) prueba (AtomoConTasa) en listas deterministas, (IntensidadConTasa) y (Marca). La densidad límite por fecha y masa en una ventana de ancho $w$ es $2\Phi(-s/(2\sqrt w))$ en las unidades del paisaje. [Soportes](avances/objetivo_2/saltos/soportes.md) da (SoportesFuertes). En el acoplamiento de todo el horizonte, el mismo cambio de índice permite comparar en distancia local los soportes a todos los tiempos, entre todas las pendientes y entre las dos versiones de cada salto, para todos los tamaños reales grandes. [Dictámenes §§11–12](avances/objetivo_2/saltos/revision.md) favorables.
- La tasa es exponencial en una potencia del logaritmo. Una pregunta más fuerte es si se recupera la misma intensidad límite **relativamente** en intervalos de pendiente arbitrariamente pequeños respecto de la escala crítica. Se estudia la ley vista desde una unidad de discrepancia y cómo transferir desde los horizontes de comparación.

## 2026-12-14 · Tres antepasados entre ventanas desiguales

- [Brechas](avances/objetivo_2/unidades/brechas.md) y [triple](avances/objetivo_2/unidades/triple.md) prueban directamente en el paisaje el caso de tres geodésicas entre ventanas desiguales inspirado en [eje, 204]. [Ramas](avances/objetivo_2/unidades/ramas.md) da (TresRamas) y (Cambios) en OSBD bajo (CU), con [dictámenes §§1–2](avances/objetivo_2/unidades/revision.md). A un destino determinista, para entradas prefijadas en cantidad fija, la probabilidad de ver tres antepasados inferiores distintos $r^3T$ antes de llegar es $\le C_\epsilon r^{3-\epsilon}$ si $T\ge r^{-100}$ y los radios iniciales son $\le r^{-a}\tau T^{2/3}$.
- Se estudia transferir la forma de un salto a intervalos de pendientes arbitrariamente pequeños promediando sobre bloques y comparando sus antepasados con los de dos equilibrios auxiliares.

## 2026-12-14 · Constante exacta de discrepancia rara

- [Browniano reflejado](avances/objetivo_2/unidades/reflejado.md) y [comparadores](avances/objetivo_2/unidades/comparadores.md) controlan un promedio centrado eligiendo los intervalos tras observar los equilibrios auxiliares. [Ventana](avances/objetivo_2/unidades/ventana.md) y [relativa](avances/objetivo_2/unidades/relativa.md) prueban (Relativa) y (CortoExacto), con [dictámenes §§3–4](avances/objetivo_2/unidades/revision.md). En ley ordinaria $p_n/(\delta\sqrt n)=2/\sqrt{\pi\chi(\rho)}+O(\Lambda_n^{-e}+(\delta\sqrt n)^e)$, con $\Lambda_n=\exp((\log(2+n))^{1/40})$, uniformemente en $0<\delta\sqrt n\le1$ y compactos interiores. Se identifica la ley conjunta de los dos perfiles condicional a ver masa positiva.
- La comparación usa (TresRamas) para copiar ambos perfiles en una selección de intervalos y la ecuación de Poisson del browniano reflejado para controlar el sesgo de esa selección. Siguiente paso, la perspectiva de una unidad y las constantes de retorno espaciales y temporales.

## 2026-12-14 · El perfil visto desde una unidad de discrepancia

- [Transición uniforme](avances/objetivo_2/unidades/uniforme.md) da (PerfilRelativo) y (AtomoRelativo) en $0<l=\delta\sqrt{n/(2\chi)}\le A$, con error relativo $\le C_A\Lambda_n^{-e}$. [Palm browniano](avances/objetivo_2/unidades/palm_browniano.md) y [unidad](avances/objetivo_2/unidades/unidad.md) identifican la pareja bajo sesgo por la masa en cero, con tasa y [dictamen §5](avances/objetivo_2/unidades/revision.md). En cada mitad se usan dos brownianos independientes, uno con deriva, y su máximo. Al mirar hacia atrás se intercambian los dos perfiles de la pareja. Las dos mitades son independientes en la referencia.
- A tamaño fijo esa prueba no identifica la ley local cuando baja la separación de pendientes. Se considera un acoplamiento desde los cortes anteriores con sesgo por masa final.

## 2026-12-14 · Datos admisibles para una unidad de discrepancia

- [Muestreo](avances/objetivo_2/microscopico/muestreo.md), [frecuencia](avances/objetivo_2/microscopico/frecuencia.md) e [hijas](avances/objetivo_2/microscopico/hijas.md) dan (Admisibles) con [auditoría favorable](avances/objetivo_2/microscopico/revision.md). En la lista de $m$ celdas de una unidad terminal de discrepancia, con ley ponderada por masa, al menos $4m/5$ tienen entradas acotadas y masa cuantitativa en la ventana de partida salvo costo exponencial en $m$. Se cuentan las hijas activas en la ley ordinaria y se vuelve a ponderar al final. La cuenta es mucho menor cuando las dos entradas están casi de acuerdo.
- Queda demostrar la identificación local en un nivel admisible y su estabilidad al completar las últimas losas.

## 2026-12-14 · Ley microscópica por unidad y continuidad en variación total

- [Entradas](avances/objetivo_2/microscopico/entradas.md), [dos puntas](avances/objetivo_2/microscopico/dos_puntas.md) y [empalmar](avances/objetivo_2/microscopico/empalmar.md) obtienen (TramoComun) en la ley ordinaria. [Mantener](avances/objetivo_2/microscopico/mantener.md), [intento](avances/objetivo_2/microscopico/intento.md) y [límite](avances/objetivo_2/microscopico/limite.md) prueban (UnidadTV) bajo (CU), con [dictámenes y corrección del factor de duración §§2–3](avances/objetivo_2/microscopico/revision.md).
- En el muestreo sesgado por la masa de discrepancia en el sitio, el par de gradientes en $[-n,n]$, con la unidad numerada, tiene leyes a distancia de variación total $\le C(\varepsilon\sqrt n)^\gamma$ para dos intervalos cualesquiera de pendientes contenidos en un tramo de longitud $\varepsilon$. Se obtiene el límite $\Pi_\rho$ para **toda** pendiente interior y ambas aproximaciones laterales. Se estudian la derivada de la ley ordinaria, las intensidades por unidad de pendiente y el transporte de esas etiquetas.

## 2026-12-14 · Diferenciar los equilibrios y seguir una etiqueta

- [Respuesta](avances/objetivo_2/microscopico/respuesta.md) prueba (DerivadaBloque), (RespuestaTV) y las dos fórmulas de Campbell. Bajo (CU) la ley ordinaria sobre cualquier bloque de $n$ sitios consecutivos es diferenciable en variación total para cada pendiente interior, con norma de la derivada comparable a $\sqrt n$ y módulo Hölder en la pendiente. [Medida invariante](avances/objetivo_2/microscopico/infinita.md) construye $\nu_\rho$ fuera de la diagonal y obtiene la estacionariedad del entorno según la unidad marcada y su velocidad media $c=v'(\rho)$. [Dictamen §4](avances/objetivo_2/microscopico/revision.md).
- Se investiga el movimiento de la etiqueta en escala característica y la representación por una sola unidad. El perfil a ambos lados se puede expresar mediante dos máximos de alturas separados por una unidad.

## 2026-12-14 · Una sola partícula de segunda clase

- [Una unidad](avances/objetivo_2/microscopico/una.md), [colas](avances/objetivo_2/microscopico/colas.md) y [perfil](avances/objetivo_2/microscopico/perfil.md) obtienen (UnaUnidad), (RespuestaUnitaria), (ColaUnidad), (ColaPosicion) y (EntradaUnidad) con [revisión §5](avances/objetivo_2/microscopico/revision.md) favorable. El máximo de las dos alturas trasladadas produce un entorno estacionario visto desde una partícula de segunda clase. Su velocidad en la ley de una sola pendiente es $c=v'(\rho)$ y $\mathbb P(|X(T)-cT|\ge u T^{2/3})\le C e^{-d u^3}$ para $1\le u\le T^{1/3}$. El perfil inicial bajo sesgo por unidad admite una aproximación en ventanas crecientes por el máximo de la pareja browniana, incluso a separación nula.
- Se estudia la ley de toda la trayectoria a través de la competencia de los dos semiejes.

## 2026-12-14 · La interfaz estacionaria de la segunda clase

- [Empate](avances/objetivo_2/microscopico/empate.md) y [trayectoria](avances/objetivo_2/microscopico/trayectoria.md) prueban (SegundaClase), con [revisión §6](avances/objetivo_2/microscopico/revision.md) favorable. En el entorno sesgado por unidad, $(X(Tt)-cTt)/(\tau T^{2/3})$ se aproxima en toda ventana temporal compacta por una interfaz de competencia del paisaje con dos entradas independientes en los semiejes. La tasa es $C\exp(-d(\log T)^{1/40})$ para separaciones $\delta T^{1/3}$ acotadas, incluida la pendiente única. La interfaz tiene incrementos estacionarios, y a pendiente única tiene autosimilitud de índice $2/3$, covarianza de browniano fraccionario salvo constante y ley no gaussiana.
- Se estudia su identificación con la ley local de una geodésica y la regularidad en los parámetros.

## 2026-12-14 · Tangente geodésica y ley analítica de la interfaz

- [Tangente](avances/objetivo_2/microscopico/tangente.md) identifica la interfaz de pendiente única en $[0,1]$ con la geodésica recentrada de las entradas $B-R,-B-R$ de Dauvergne, Sarkar y Virág. Se obtienen reversibilidad y mezcla de incrementos. [Recorte](avances/objetivo_2/microscopico/localizar.md), [ley entera](avances/objetivo_2/microscopico/analitica.md) y [simetría](avances/objetivo_2/microscopico/simetria.md) prueban equivalencia y dependencia entera en variación total de la ley de la curva al cambiar la separación y sumar una velocidad. La densidad de la posición límite es analítica, estrictamente positiva y de colas cúbicas. [Dictámenes §7](avances/objetivo_2/microscopico/revision.md) favorables.
- Se está verificando por separado el transporte de niveles en el horizonte que permite una prueba puramente continua de la estacionariedad. También se estudia la transición entre escala característica y choques de pendiente separada.

## 2026-12-14 · El entorno y la altura de la interfaz en el paisaje

- [Transporte](avances/objetivo_2/microscopico/transportar.md) prueba (EntornoInterfaz) y la estacionariedad conjunta de los incrementos de posición y precio directamente en el paisaje, sin (CU). [Precio](avances/objetivo_2/microscopico/precio.md) identifica la media $l^2t/4$, la covarianza a separación nula y la continuidad absoluta del par posición y precio para todo $t>0$. [Dictamen §8](avances/objetivo_2/microscopico/revision.md) favorable, incluido el recorte directo por el corolario 10.7 de Dauvergne, Ortmann y Virág. La identificación con la tangente y la analiticidad del caso continuo tampoco requieren (CU).
- Se investiga la ley del choque de pendientes separadas de OSBD mediante independencia de los dos semiejes exteriores que lo alimentan.

## 2026-12-14 · Semiejes completos e independencia a la entrada del choque

- [Exterior](avances/objetivo_2/choques/exterior.md) y [acoplamiento](avances/objetivo_2/choques/acoplar.md) prueban que bajo sesgo por una unidad los gradientes de la pendiente mayor a la izquierda y de la menor a la derecha fuera del radio $d$ son dos equilibrios independientes en esos semiejes salvo un error en variación total $\le C(1+\delta^2d)^{-1/2}$. Se acoplan todos los radios a la vez. [Seguimiento](avances/objetivo_2/choques/seguir.md) calcula exactamente la media de la altura en el choque y reduce sus fluctuaciones y las de la posición a dos orígenes a tiempo cero con resto de orden $t^{1/3}$ cuando $\delta^3t\ge1$. [Revisión §1](avances/objetivo_2/choques/revision.md) favorable con corrección del radio mínimo a una fila.
- Se analiza la trayectoria conjunta en ambos regímenes y el paso al paisaje.

## 2026-12-14 · Transición de la segunda clase a un choque difusivo

- [Tiempo corto](avances/objetivo_2/choques/corto.md), [escala difusiva](avances/objetivo_2/choques/doble.md) y [crítica](avances/objetivo_2/choques/critico.md) dan la trayectoria conjunta de posición y altura. [Revisión §2](avances/objetivo_2/choques/revision.md) favorable. Bajo sesgo por unidad, para $R=\delta^3 T$ acotado se aproxima la ley de la interfaz del paisaje. Para $R\to\infty$ se acoplan con ahorro de potencia en $R$ los dos brownianos independientes que alimentan el choque. La varianza de la posición por tiempo a separación fija tiende a $[\chi_+(c_+-b)+\chi_-(b-c_-)]/\delta^2$, con velocidad secante $b$.
- Se busca la ley del resto de orden $T^{1/3}$ al descontar las alturas iniciales transportadas.

## 2026-12-14 · Dos órdenes de fluctuaciones en el choque

- [Ventanas](avances/objetivo_2/choques/ventanas.md), [tubos](avances/objetivo_2/choques/tubos.md) y [resto](avances/objetivo_2/choques/resto.md) dan (SegundoChoque) con [revisión §3](avances/objetivo_2/choques/revision.md) favorable. Para $\delta^3T\to\infty$, descontando los valores efectivos de los perfiles iniciales en sus dos orígenes, se obtienen a orden $T^{1/3}$ dos corrientes de Baik–Rains independientes y también independientes del primer orden gaussiano. Se compara el proceso en ventanas de tiempo de ancho $T^{2/3}/\delta$, con copias independientes entre tiempos separados macroscópicamente, bajo el sesgo por unidad.
- Se estudia la versión continua en el paisaje para grandes separaciones de deriva.

## 2026-12-14 · El choque en el paisaje a deriva positiva

- [Continuo](avances/objetivo_2/choques/continuo.md) da directamente a deriva uno la aproximación por dos brownianos independientes de varianza $1/2$ con error casi seguro $O(T^{1/3}(\log T)^{2/3})$ en supremo, para posición y altura centrada. [Transferencia](avances/objetivo_2/choques/transferir.md) deduce también el límite del segundo orden del paisaje usando OSBD en una pendiente interior. [Revisión §4](avances/objetivo_2/choques/revision.md) favorable.
- Se retoma la aplicación de las aproximaciones fuertes al logaritmo iterado a lo largo de la característica.

## 2026-12-14 · Extremos a lo largo de la característica y umbral de ruido

- [Colas](avances/objetivo_2/campo/colas.md), [ruido](avances/objetivo_2/campo/ruido.md), [tiempo logarítmico](avances/objetivo_2/campo/logaritmo.md), [iterado](avances/objetivo_2/campo/iterado.md), [energía](avances/objetivo_2/campo/energia.md) y [rayo](avances/objetivo_2/campo/rayo.md) obtienen las dos leyes del logaritmo iterado para la semilla y para cualquier múltiplo fijo $b$ de las fluctuaciones de entrada del equilibrio ordinario. [Dictámenes §§9–12](avances/objetivo_2/campo/revision.md) favorables. A equilibrio, para la altura en unidades de $\sigma t^{1/3}$, el límite superior al dividir por $(\log\log t)^{2/3}$ es $(3/2)^{2/3}$ y el inferior al dividir por $(\log\log t)^{1/3}$ es $-12^{1/3}$.
- Con $b(t)=q(\log\log t)^{-1/4}$ se obtiene una profundidad determinista continua estrictamente creciente en $q$, de $6^{1/3}$ a $12^{1/3}$. La raíz (RaizCritica) usa el límite inferior de un costo variacional. Sigue abierta la identificación de un límite ordinario de ese costo en el interior de la ventana. Se estudian ahora tasas para las esperas en el horizonte estacionario.

## 2026-12-14 · Una brecha en dos cortes y cuatro distancias

- [Dos lados](avances/objetivo_2/saltos/doble.md) y [espera](avances/objetivo_2/saltos/espera.md) obtienen (BrechasFuertes) y (EsperaConTasa) con [dictamen favorable](avances/objetivo_2/saltos/revision.md). A sitio y tiempo ordinarios, $(J^L,J^R,c\mathcal T^+,c\mathcal T^-)/N$ se aproxima en toda norma $L^p$ fija y en rectángulos inferiores por $Z^2(U,1-U,U,1-U)$, con $N=2\chi/\delta^2$, $Z$ normal estándar y $U$ uniforme independientes. Las distancias correspondientes en la misma muestra difieren, tras normalizar, en $O(N^{-1/3+\epsilon})$ en cada norma fija. La comparación simultánea en tamaños y pares de pendientes permite el cambio de índice de (HorizonteFuerte).
- Se reunió el [tomo VII](avances/objetivo_2/manuscrito_campo.md), capítulos 147–168, con [revisión integral favorable](avances/objetivo_2/campo/revision.md), y se compiló el [tomo VIII](avances/objetivo_2/manuscrito_saltos.md), capítulos 169–187. Se prosigue con sucesos raros en el corte temporal y los momentos críticos de las brechas.

## 2026-12-14 · Desacuerdo temporal con probabilidad arbitrariamente pequeña

- [Transporte raro](avances/objetivo_2/unidades/tiempo.md) prueba (MismaPresencia) y (TiempoRelativo) con [revisión independiente favorable](avances/objetivo_2/unidades/revision.md). Para $\delta\sqrt{t}$ acotado y $t\ge1$ se obtiene $\mathbb P(\mathcal T_\delta\le t)=1-S_0(ct/N)+O(\delta\sqrt t\exp[-d(\log(2+t))^{1/40}])$. La comparación en la misma muestra con la presencia espacial en un bloque de largo $\lfloor ct\rfloor$ tiene error relativo $O(t^{-1/3+\epsilon})$.
- La [revisión integral del tomo VIII](avances/objetivo_2/saltos/revision.md) confirmó las pruebas. Se precisó que la coincidencia de listas de saltos visibles vale a tamaño fijo. En todos los tamaños a la vez se comparan los soportes con tolerancia. Se verificaron los enlaces y rótulos del PDF actualizado. Se estudia la ley de los tiempos de eventos dentro de una ventana ocupada.

## 2026-12-14 · Primer y último evento en una ventana ocupada

- [Euler visible](avances/objetivo_2/unidades/euler.md) y [extremos](avances/objetivo_2/unidades/extremos.md) tienen [revisión favorable](avances/objetivo_2/unidades/revision.md). Se dan conjuntamente los dos campos de alturas, los soportes y las masas bajo presencia en espacio o tiempo, para $0<\delta\sqrt n\le A$. En el límite $n\to\infty$, $\delta\sqrt n\to0$, las fracciones de espera inicial, lapso entre el primer y el último evento y espera final tienen ley $\operatorname{Dirichlet}(1/2,1/2,1/2)$. La masa total dividida por $\sqrt{2\chi n}$ y luego por la raíz de la fracción intermedia tiene ley límite de Rayleigh independiente del triple.
- Se estudian las longitudes interiores como una partición y la cuenta a umbral mesoscópico.

## 2026-12-14 · Un puente browniano entre el primer y el último desacuerdo

- [Intervalos](avances/objetivo_2/unidades/intervalos.md) y [partición](avances/objetivo_2/unidades/particion.md) dan (PuentePositivo), (ParticionInterior) e (IntervalosOSBD) con [revisión favorable](avances/objetivo_2/unidades/revision.md). El cerrado interior de referencia, dadas la masa y la longitud del lapso, se obtiene de los tiempos de un subordinador estable de índice medio condicionado por su suma. Para $n\to\infty$, $\delta\sqrt n\to0$, condicionado en presencia, las listas ordenadas de brechas interiores en espacio y tiempo divididas por su propio lapso convergen a la misma partición $\operatorname{PD}(1/2,1/2)$ independiente de las tres longitudes. La pareja partición y media masa normalizada por la raíz del lapso tiene la ley de las excursiones ordenadas de un puente browniano y su tiempo local en cero.
- Se trabaja con la raíz de la longitud en el exponente crítico y con la cuenta de brechas para umbrales decrecientes con el tamaño.

## 2026-12-14 · Cuenta de brechas a umbrales intermedios y momento de orden medio

- [Cuenta](avances/objetivo_2/unidades/cuenta.md) y [raíz](avances/objetivo_2/unidades/critico.md) con [revisión favorable](avances/objetivo_2/unidades/revision.md). Condicionado en presencia y con $0<\delta\sqrt n\le A$, la cuenta de brechas mayores que $m$ multiplicada por $\sqrt{m/n}$ difiere de la masa normalizada por $\sqrt{\pi\chi n}$ en un error pequeño en primera media, a la vez para umbrales intermedios arbitrarios. El término principal de la suma de raíces dividida por $\sqrt n$ es $M_n\log n/\sqrt{2\pi}$ con resto acotado en primera media.
- Para Palm por sitio o evento la media de la raíz de la brecha, multiplicada por la intensidad y dividida por $\delta$, es $\sqrt{d_0/(\pi\chi)}\log(1/\delta)+O(1)$, con $d_0=1,c$ respectivamente. Se investiga el segundo término usando la ley microscópica del salto.

## 2026-12-14 · Intensidades locales y segundo término crítico

- [Intensidad](avances/objetivo_2/microscopico/intensidad.md) identifica las constantes positivas $\lambda_s(\rho),\lambda_t(\rho)$ de las intensidades por sitio y por evento divididas por $\delta$, con convergencia de potencia y ley de la brecha completa en variación total. [Mellin](avances/objetivo_2/microscopico/mellin.md) identifica también el término constante de la media de la raíz después de sustraer el logaritmo. Se obtiene el primer término de corrección bajo el exponente crítico suficientemente cerca de él y una expansión uniforme a distancia $O(1/\log N)$ del mismo. [Dictamen favorable §9](avances/objetivo_2/microscopico/revision.md).
- Se verificó el [tomo IX](avances/objetivo_2/manuscrito_unidades.md), capítulos 188–204, con [revisión integral favorable](avances/objetivo_2/unidades/revision.md). Se busca ahora comparar en una misma ventana las cuentas sin multiplicidad y las masas que transportan.

## 2026-12-14 · Promedio de observaciones locales en una ventana ocupada

- [Pasado espacial](avances/objetivo_2/marcas/pasado.md), [cortes móviles](avances/objetivo_2/marcas/cortes.md), [empalme temporal](avances/objetivo_2/marcas/transicion.md), [localización](avances/objetivo_2/marcas/tubos.md) y [promedio](avances/objetivo_2/marcas/promedio.md) tienen [revisión favorable](avances/objetivo_2/marcas/revision.md). Para $0<\delta\sqrt N\le A$ se obtiene, en espacio o en tiempo multiplicado por $c$, una ley de grandes números con error $O((n/N)^{\kappa_p})$ en norma $p$ bajo presencia al dividir por $\sqrt N$ la suma de pruebas de radio $n$ centradas por la media de una unidad típica. Se admiten todos los prefijos simultáneos, con el mismo test determinista en cada punto.
- Se continúa con las frecuencias por sitio y evento, el entorno local de la unidad y el resto aleatorio de la suma de raíces.

## 2026-12-14 · Estructura local de la ventana y término constante aleatorio

- [Historias](avances/objetivo_2/marcas/historia.md) y [puntos](avances/objetivo_2/marcas/puntos.md) identifican la ley local al elegir un punto uniforme tras condicionar en presencia. Se corrigió el cono de las lecturas posteriores a la marca. [Reparto](avances/objetivo_2/marcas/reparto.md) da error de potencia en $m/N$ para la cuenta de brechas centrada por la cola exacta de Palm. [Transformada](avances/objetivo_2/marcas/transformada.md) y [constante](avances/objetivo_2/marcas/constante.md) dan el término aleatorio tras restar $M_N\log N/\sqrt{2\pi}$ a la suma de raíces de las longitudes relativas. La parte de la partición es común a ambos cortes. Queda una diferencia de constantes locales multiplicada por la masa. [Revisión independiente favorable](avances/objetivo_2/marcas/revision.md).
- Se verificaron las remisiones del [tomo X](avances/objetivo_2/manuscrito_microscopico.md), capítulos 205–228, con [dictamen integral favorable](avances/objetivo_2/microscopico/revision.md). Se explora la independencia de escalas y la precisión de las aproximaciones hasta una unidad entera.

## 2026-12-14 · Recuperación del corte y probabilidades locales

- Se cotejó la [lista de los 79 archivos posteriores al registro de las 05:04:11](CONSOLIDADO_DENSIDAD_FIJA/control/corte.json). Son 22 de densidad fija, incluidos los archivos y controles de compilación del [tomo XI](avances/objetivo_2/manuscrito_choques.md) con [revisión integral favorable](avances/objetivo_2/choques/revision.md), y 57 de la investigación paralela en sólo lectura. [Estado de retorno](ESTADO_ACTUAL.md) y obligación de actualización añadida en [instrucciones](AGENTS.md), con [original conservado](CONSOLIDADO_DENSIDAD_FIJA/control/AGENTS.origen.md).
- Se recuperaron los dictámenes favorables para (IntervaloFino), (Fase), (Rival) y (Fourier) en [revisión §§1–2](avances/objetivo_2/local/revision.md). Bajo (CU), con precios aditivos independientes de los relojes, la fase del máximo para $Q=|\theta|T^{1/3}\ge1$, $|\theta|\le\pi$ tiene media de módulo $\le C_a Q^{-a}$ para cada $0<a<1$ en ventanas de radio $Q^{\alpha(a)}T^{2/3}$.
- La revisión de [malla](avances/objetivo_2/local/malla.md) y [puentes](avances/objetivo_2/local/puentes.md) se había interrumpido. La nueva [revisión §3](avances/objetivo_2/local/revision.md) es favorable. Se obtiene la probabilidad local gaussiana de las sumas de un número fijo de bloques macroscópicos y el límite del perfil dado el valor entero de las sumas, con error absoluto de potencia antes de dividir. La ley es la ordinaria a pendiente interior, localmente uniforme.
- [Doble](avances/objetivo_2/local/doble.md) obtuvo dictamen favorable para (ErrorLocal) a cualquier exponente $1<d<2$ por banda y valor prescrito. Sigue la inversión diádica, con cuidado especial en los bordes del toro.

## 2026-12-14 · Inversión diádica de un premio individual

- [Bandas](avances/objetivo_2/local/bandas.md) y [leyes](avances/objetivo_2/local/leyes.md) contienen las candidatas (Inversion), (IntervaloLineal), (LocalKPZ) y (TVLocal). La última banda usa la misma clase módulo uno. Con precios reales arbitrarios se obtiene el control de intervalos redondeando los dos datos antes de optimizar. En el problema característico las referencias son GUE, la dilatación de GOE para el plano entero y Baik–Rains para la corriente ordinaria.
- Falta la revisión independiente de estas dos notas. Se estudia la trayectoria condicionada por una altura exacta.

## 2026-12-14 · Información sobre la muestra al invertir

- [Observables](avances/objetivo_2/local/observables.md) propone (InversionTest) para una prueba Lipschitz del camino completo. Se separa el fallo con altura localizada de la oscilación pequeña del test, que se integra mediante (NormaBanda). Está pendiente de revisión junto con las dos candidatas anteriores.
- El siguiente problema es conservar el núcleo en cuatro argumentos alrededor de una altura entera prescrita.

## 2026-12-14 · Desintegración conjunta a un nivel de altura

- [Campo en cuatro argumentos](avances/objetivo_2/local/campo.md), [acoplamiento con la geodésica](avances/objetivo_2/local/acoplar.md) y [condicionamiento](avances/objetivo_2/local/condicional.md) proponen (PuenteKPZ) con una medida finita $\Pi_x$ continua en el nivel $x$ y error $C\exp[-c(\log T)^{1/40}]$ en norma acotada Lipschitz. En la ruta de semilla se conserva el núcleo a ambos lados del tiempo inicial. Para entrada extensa se trabaja con el futuro independiente de ella. Pendientes de revisión junto con la inversión.
- El primer obstáculo es la unicidad de la geodésica en niveles excepcionales del condicionamiento. Se intenta un control de dos competidores con tolerancias diferentes.

## 2026-12-14 · Desintegración en un nivel excepcional

- [Unicidad](avances/objetivo_2/local/unicidad.md) combina (DosAnchos) con la regularidad de la desintegración. Se elige, después de dicha regularidad, la pérdida del exponente de anticoncentración. La candidata (CorteUnico) excluye dos caminos ganadores en cada nivel de densidad positiva de la versión continua. Pendiente de revisión.
- Se explora el condicionamiento por varias alturas en destinos espacio-temporales distintos. Las ventanas recientes de destinos simultáneos se pueden separar y las alturas posteriores se pueden suavizar antes de renovar cerca de un destino anterior.

## 2026-12-14 · Límites locales de GUE, GOE y Baik–Rains

- [Revisión §4](avances/objetivo_2/local/revision.md) favorable para [bandas](avances/objetivo_2/local/bandas.md), [leyes](avances/objetivo_2/local/leyes.md) y [observables](avances/objetivo_2/local/observables.md). Bajo (CU) se obtiene (LocalKPZ) con error absoluto $O(T^{-\kappa})$ para la masa de cada entero multiplicada por $\sigma T^{1/3}$ y (TVLocal) frente al entero redondeado de referencia. Se incluyen semilla, plano entero y equilibrio ordinario a lo largo de la característica. La uniformidad es local en la pendiente. Se verificó además (InversionTest) para una prueba Lipschitz del ganador.
- Nuevas revisiones independientes favorables de la [ruta de forma](CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) y la [ruta bajo (CU)](CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md). En la primera el control de varianza precede al principio de invariancia y éste a la prueba de (CU). En la segunda el orden cúbico superior del Objetivo 1 precede al coeficiente del Objetivo 2. Se está revisando la identificación del campo por separado.

## 2026-12-14 · Una altura exacta, el paisaje y la geodésica

- [Revisión §5](avances/objetivo_2/local/revision.md) favorable para (PuenteKPZ) y (CorteUnico), con la cita de existencia simultánea precisada en [acoplar](avances/objetivo_2/local/acoplar.md). En el marco de (CU), semilla, plano y equilibrio ordinario admiten la aproximación absoluta en norma BL de [condicional](avances/objetivo_2/local/condicional.md), con error $C\exp[-c(\log T)^{1/40}]$. En cada nivel de densidad positiva la trayectoria del problema prescrito es única para la versión continua. Para dividir uniformemente se trabaja con densidad separada de cero.
- Se desarrolla la versión de varios destinos. El detalle de Fourier de la observación $i$ se localiza en una losa final de duración $TQ^{-3w}$. Para las llegadas al mismo tiempo se separan tubos finales. Los precios ya invertidos se estiman en primera norma por inducción y los posteriores se mantienen suaves.

## 2026-12-14 · Candidata para varias alturas del campo

- [Destinos](avances/objetivo_2/local/destinos.md) usa dos ambientes complementarios en una losa final. Los factores de las alturas anteriores sólo pagan su primera norma y un fallo de orden arbitrario. Las alturas posteriores se tratan como funciones Lipschitz del campo crudo. [Escalera](avances/objetivo_2/local/escalera.md) propone la inducción en el número de destinos, (PuenteVector) y (AiryLocalVector). Revisión independiente pendiente. Se requieren destinos separados en espacio o en tiempo, se admiten orígenes iguales.
- Siguiente cuestión. Al acercarse los destinos la escala local varía. Se busca pagar la inversa de la escala de altura correspondiente a la separación y obtener estimaciones de ocupación.

## 2026-12-14 · Varias alturas exactas del paisaje

- [Dictamen §6](avances/objetivo_2/local/revision.md) favorable. Quedan probados (DetalleDestino), (InversionVector), (MasaVector), (PuenteVector) y (AiryLocalVector) en [destinos](avances/objetivo_2/local/destinos.md) y [escalera](avances/objetivo_2/local/escalera.md). En compactos bajo (CU), muestra ordinaria, se permiten fechas distintas, arbitrariamente próximas si hay separación espacial. Un número fijo de llegadas debe tener separación mínima positiva en espacio o tiempo. La versión continua del paisaje dado el vector de alturas es única como núcleo de medidas finitas. Se tienen tasas absolutas uniformes en todos los enteros y en variación total para los vectores redondeados. El costo de la estimación puede depender de la separación.
- [Revisión de la ruta de identificación](CONSOLIDADO_DENSIDAD_FIJA/control/paisaje.md) favorable en los capítulos 27–32 bajo (CU) y los resultados del libro I. Se explora la extensión a observaciones que se acercan, primero a tiempo común.

## 2026-12-14 · Candidata sin costo de separación mínima

- [Anillos](avances/objetivo_2/local/anillos.md) y [cercanos](avances/objetivo_2/local/cercanos.md) proponen para $m$ consultas a tiempo común la cota $C T^{-1/3}\prod_{a=2}^m(j_{(a)}-j_{(a-1)})^{-1/2}$ de la masa simultánea, hasta huecos de una fila. Cada destino dispone de dos intervalos temporales. Si un fallo de localización se certifica en un intervalo se sigue cobrando el precio de la masa en el otro. Esto conduce a (MasaExcepcion) aun para copias que comparten sólo regiones de los relojes. En revisión.
- Para una densidad de ocupación se necesita cancelar diferencias en los niveles de las observaciones aisladas. El próximo paso es controlar el efecto de recortar las entradas de esas observaciones sin una pérdida proporcional a $T^{1/3}$.

## 2026-12-14 · Control hasta huecos de una sola fila

- [Revisión §7](avances/objetivo_2/local/revision.md) favorable para [anillos](avances/objetivo_2/local/anillos.md) y [cercanos](avances/objetivo_2/local/cercanos.md). En (MasaExcepcion) se hizo explícita la cobertura finita por fallos de intervalos individuales y la independencia de las copias, como pidió el revisor. Se demuestra (MasaCercana) con el producto de inversas de raíces de los huecos para $m$ destinos distintos en una ventana transversal común, sin separación mínima más allá de una fila. Se admite que las observaciones usen diferentes copias compartidas en regiones deterministas.
- [Aisladas](avances/objetivo_2/local/aisladas.md) propone reservar dos cortes consecutivos en las copias de las alturas aisladas para justificar (SumaAislada). El objetivo siguiente es el ajuste funcional en nivel y posición de los tiempos locales de la semilla.

## 2026-12-14 · Densidades de ocupación de la semilla

- [Aisladas](avances/objetivo_2/local/aisladas.md) y [ocupación](avances/objetivo_2/local/ocupacion.md) proponen (Ocupacion) bajo (CU), pendiente de revisión. Al imponer dos cortes sucesivos siempre queda una opción para estimar la masa de una copia recortada sobre la excepción. Los momentos en nivel usan la cancelación de las observaciones aisladas y la integral de las raíces inversas para las demás. El redondeo al entero exacto se compara con una interpolación triangular usando cuantiles de la medida determinista de los posibles saltos.
- El siguiente objetivo es extender la cota a las entradas planas y de equilibrio y entender la regularidad en el nivel, en particular el exponente espacial natural de la densidad.

## 2026-12-14 · Tiempo local y ocupaciones enteras

- [Revisión §8](avances/objetivo_2/local/revision.md) favorable. Bajo (CU) se obtienen (SumaAislada) y (Ocupacion). El conteo de la altura entera más próxima al nivel móvil, ponderado por $\sigma/(\tau T^{1/3})$ por fila, converge al tiempo local espacial de la sección Airy menos la parábola. Se incluye una deriva medible acotada adicional. El acoplamiento de campos da una cota en $L^p$ del supremo en rectángulos de posición y nivel de orden $C_p\exp[-d_p(\log T)^{1/40}]$, uniforme local en la pendiente. [Prueba completa](avances/objetivo_2/local/ocupacion.md).
- Siguiente pregunta. Extender las estimaciones al equilibrio y al plano, con entrada extensa, y mejorar la regularidad en el nivel.

## 2026-12-14 · Candidatas con entradas extensas y en el equilibrio estático

- [Extensas](avances/objetivo_2/local/extensas.md) agrega una única excepción medible en la entrada a la prueba por intervalos. En ella se proponen (OcupacionExtensa) y (SeccionExtensa) para el plano entero, equilibrio y perturbaciones Lipschitz. [Local browniano](avances/objetivo_2/local/localbrowniano.md) traslada los momentos por el ancla aleatoria de una corriente para recuperar el perfil estático. El acoplamiento de (PerfilPotencia) daría entonces (LocalBrowniano) con error de potencia en $L^p$ incluso para la celda de una suma entera exacta. Ambos textos en espera de dictamen independiente.
- Siguiente punto. Examinar la regularidad cuantitativa en nivel y la ley local conjunta de incrementos del equilibrio observados en escalas diferentes.

## 2026-12-14 · Tiempos locales de entradas extensas y sumas ordinarias

- [Dictamen §9](avances/objetivo_2/local/revision.md) favorable para [extensas](avances/objetivo_2/local/extensas.md) y [local browniano](avances/objetivo_2/local/localbrowniano.md). Bajo (CU), el conteo de celdas de una sola unidad tiene el límite de ocupación en la sección del plano y del equilibrio, con la misma uniformidad por dato. En $\mu_\rho$ a tiempo fijo (LocalBrowniano) da una tasa de potencia para la norma uniforme en $L^p$ del perfil y de sus densidades de ocupación. Los acoplamientos pueden depender de $n$ y $\rho$. Se explicitó el cuantificador.
- Se estudia la versión simultánea con un único browniano en las coordenadas sin reescalar a partir del acoplamiento fuerte del libro VII.

## 2026-12-14 · Auditoría integral prioritaria

- Activada [GOAL_AUDITORIA_KPZ.md](GOAL_AUDITORIA_KPZ.md), copia comprobada del archivo de distribución. Se conservaron las consignas anteriores. [Retorno de la línea local](avances/auditoria_kpz/RETORNO_LOCAL.md), incluido el dictamen favorable al cierre de (TiempoLocalFuerte) y (ConteoFuerte) de [simultáneo](avances/objetivo_2/local/simultaneo.md). La investigación local queda en pausa.
- La auditoría comienza en los capítulos II.28 y II.29, barreras y transición. La cadena bajo (CU) y la prueba de (CU) se consideran pendientes en esta revisión. Los informes anteriores sirven para contrastar objeciones. Se mantienen los controles de los dos consolidados en paralelo.

## 2026-12-14 · Barreras y recuperación de la transición

- [Corte de fuentes](avances/auditoria_kpz/VERSIONES.tsv). Reconstruidos [interfaces](avances/auditoria_kpz/prueba/70_interfaces.md), [barreras](avances/auditoria_kpz/prueba/71_barreras.md) y [transición](avances/auditoria_kpz/prueba/72_transicion.md). [Segunda lectura interna independiente](avances/auditoria_kpz/lecturas/losa.md) favorable. Verificada la implicación abstracta de II.27–29 hasta (Transición) bajo las hipótesis declaradas, sin aplicación aún a OSBD.
- Con $\ell=d^{2/3}$, el costo de contactos tras la unión y la masa vertical es $O(\ell^{1.870996})$. Los tramos adaptativos se restringen sin renormalizar en su final. El recorte exterior permite $O(d^{6/5})$ en promedio independiente de cuatro traslaciones, con suma $O(Td^{1/5})$. Dos picos trasladados juntos refutan esa extensión de (Opuestos). Pendientes la caracterización externa, (Adj), la aplicabilidad a ambos campos y los tramos previos.

## 2026-12-14 · Adjunto, escala y caracterización de la referencia

- Verificadas las hipótesis en [el paisaje dirigido](avances/auditoria_kpz/prueba/73_referencia.md) y la aplicación precisa de [Dauvergne–Zhang](avances/auditoria_kpz/prueba/72_transicion.md) bajo las hipótesis abstractas. Se reemplaza el paso topológico por el teorema 3.8 de MQR para listas que incluyen el cero. [Segunda lectura interna](avances/auditoria_kpz/lecturas/referencia.md) favorable. [Tabla](avances/auditoria_kpz/DEPENDENCIAS.md) y [pruebas de refutación](avances/auditoria_kpz/OBJECIONES.md) en curso.
- Candidata en §5 de esa lectura para deducir la localización de copias de ambas leyes prolongando trayectorias. Se cotejará con las hipótesis de OSBD. El resumen ejecutivo ya incorpora el capítulo 277, con la auditoría abierta.

## 2026-12-14 · Compacidad por dos comparadores en el destino

- Nueva [prueba candidata](avances/auditoria_kpz/prueba/60_compacidad.md) de ajuste del campo y composición desde (CU) y (Momentos-E), sin usar la presión en esta implicación. La comparación planaria hacia un solo destino da (Semiejes) sobre todos los cortes. Al extender los dos equilibrios en el mismo ambiente se obtiene (Extender). Los costos propuestos en la malla son $\delta^{1/2}$ y $\delta^{1/3}$ en cada norma fija. Un control de todas las losas por alturas estacionarias da (Tramo) y (Trayectoria).
- Encargada la [lectura adversarial](avances/auditoria_kpz/lecturas/). En paralelo se cotejan G §§14.1–14.3 y la alternativa de tubos por cinco premios. [Lectura de OSBD](avances/auditoria_kpz/lecturas/osbd.md) favorable para II.31–32 bajo los insumos declarados. Ninguno de esos dictámenes resuelve los insumos.

## 2026-12-14 · Localización conjunta por cinco premios

- [Cinco premios](avances/auditoria_kpz/prueba/75_tubos.md), propuesta por el lector de [referencia §5](avances/auditoria_kpz/lecturas/referencia.md), verificada aquí y en la segunda lectura de [compacidad, parte II](avances/auditoria_kpz/lecturas/compacidad.md). Al extender una unidad a cada lado se paga una pérdida de al menos $23D^2/32$, con duraciones de uno a dos. Suma diádica con $p>5$ para el instante variable. Se recobra (Tubos) para las dos leyes, con igualdad salvo excepción por destino. Conservar las filas de borde completas en el LPP browniano. Se guardó también la [vía por geodésicas](avances/auditoria_kpz/alternativas/referencia_geodesicas.md).
- Redactada la [aplicación a OSBD](avances/auditoria_kpz/prueba/74_osbd.md) y la [consecuencia GUE](avances/auditoria_kpz/prueba/76_conclusion.md). Dictamen positivo sólo como implicación de las hipótesis de los bloques. El control abstracto de (Tubos) exige el campo **completo** reescalado antes de tomar su sección.

## 2026-12-14 · Compacidad directa verificada como implicación

- [Lectura de 60_compacidad](avances/auditoria_kpz/lecturas/directo.md) favorable sobre [la versión original](avances/auditoria_kpz/revisadas/60_compacidad_v1.md). En la [versión integrada](avances/auditoria_kpz/prueba/60_compacidad.md) se precisaron dos ampliaciones compactas para los comparadores y los requisitos de las unidades. Con piso, la diferencia uniforme respecto de la interpolación de malla final tiene norma $p$ de orden $O(T^{-1/40})$, control adicional observado en la segunda lectura y recalculado aquí. Se mantienen el fallo de acceso exponencial y el convenio $-\infty$ en las composiciones.
- La implicación usa (CU), momentos espaciales de orden raíz y momentos a lo largo de la característica de orden raíz cúbica, sin presión en este paso. El dictamen general de OSBD sigue abierto.

## 2026-12-14 · Dictamen parcial sobre II.27–32

- [Dictamen provisional](avances/auditoria_kpz/DICTAMEN.md), [51 filas iniciales](avances/auditoria_kpz/DEPENDENCIAS.md) y [19 objeciones o pruebas de refutación](avances/auditoria_kpz/OBJECIONES.md). Las pruebas directas y el contraste posterior con el informe heredado distinguen la identificación abstracta de la descarga de sus hipótesis. Válida la implicación con los insumos indicados en A08. Continúan pendientes los dos enunciados centrales sobre OSBD, bajo (CU) y sin ella.
- [Otros datos](avances/auditoria_kpz/OTROS_DATOS.md) recoge los perfiles, el plano, Baik–Rains, los caminos y las tres situaciones de la semirrecta. El variograma se deduce alternativamente de una inclinación gaussiana y localización de corrientes. Se verificaron los enunciados externos en las fuentes. Sigue la forma de la semilla y la construcción de los equilibrios.

## 2026-12-14 · Primeros insumos de la forma sin (CU)

- [Modelo y dualidad](avances/auditoria_kpz/prueba/01_modelo.md) reconstruye la representación y ambas desviaciones macroscópicas de [A] §2. En el mínimo a duración finita se sortean los extremos del número de avances, y en el máximo afín la unión se toma sobre listas de bloques deterministas.
- Quedan demostradas directamente la asociación y la ocurrencia disjunta requeridas en recintos finitos, pasando de bits de parámetro a lo sumo un medio a listas de Poisson. Sigue el paso de tubos a tiempos libres y al apoyo único.

## 2026-12-14 · Un apoyo por dirección

- [Reconstrucción de III.53–55](avances/auditoria_kpz/prueba/02_apoyo.md). Se justifica el paso de cruces a duración arbitraria pero prescrita a los dos extremos reales elegidos por el camino. Se conserva una malla con duración final al menos $s^{9/10}$ y radios auxiliares al menos de orden $s^{29/50}$. Sólo se pide acceso en los conectores cortos. El conteo con repeticiones da $30(4q_0)^{1/10}<1$.
- Verificada directamente la unicidad del apoyo $r(c)$ sin (CU), con derivada de $G$ localmente continua. Contrastada en la fuente la referencia a JRS v1, usada como estrategia. Queda el problema dual, donde la posibilidad $b=1$ requiere una prueba para los dos extremos desde dentro de la cara.

## 2026-12-14 · Equilibrio desde la entrada simple

- [Equilibrio, primera parte](avances/auditoria_kpz/prueba/03_equilibrio.md). El tándem de entrada Poisson de tasa $j=v(r)$ finito por columna tiene $E h_n(0)/n\to-r$. Para las duraciones largas se usa $z<r$ y el hueco $j-v(z)>0$, demostrado antes de realizar los equilibrios. El promedio de filas da $\mu_r$ por igualdad del costo y unicidad ante relojes comunes. Convergen los primeros momentos y las corrientes locales.
- Recuperada la representación bilateral en la recta sin suponer independencia temporal de los saltos de entrada. Continúa el intercambio de dos marcas para transferir un piso de ruido.

## 2026-12-14 · Orden convexo para una corriente

- [Intercambio y cota de ruido](avances/auditoria_kpz/prueba/03_equilibrio.md). Para $Q(t)=h_0(t)-h_m(0)$, $m\ge0$, en equilibrio ordinario, $Q(t)\ge_{\rm cx}Q(s)+\Pi_{v(r)}(t-s)$ con Poisson independiente. Se fijó el ancla antes de la inserción. La entrada agota la respuesta media en el pasado. La orientación permite el cruce cuando $d_F>0$ y $X_G>0$.
- Recibidas las lecturas internas de [III.53–60](avances/auditoria_kpz/lecturas/forma_inicio.md) y [III.61–71](avances/auditoria_kpz/lecturas/preliminares.md). Se confrontarán al completar las respectivas reconstrucciones. Aún no se adopta ninguna variante sugerida.

## 2026-12-14 · Exclusión de caras y contraste del bloque III.53–60

- [Velocidades extremas](avances/auditoria_kpz/prueba/04_caras.md) demuestra la contradicción. Un índice de pérdida creciente se cierra por división en $k$ losas de la misma razón, dejando $1/k$ en la cuarta potencia. Dos razones interiores trasladan la pérdida $o(\sqrt t)$ al equilibrio y contradicen el piso temporal de III.57. El caso de extremo superior uno usa velocidades interiores en la trayectoria larga. No se exige acceso a la velocidad del frente.
- [Segunda lectura](avances/auditoria_kpz/lecturas/forma_inicio.md) y contraste posterior con el control heredado, coincidentes. Sin (CU), $v'$ y $-G'$ son inversas continuas estrictamente crecientes en los abiertos interiores. La extensión del signo de intercambio a la orientación invertida se refuta por un ejemplo de dos filas. Sigue la concentración de [C] y III.61.

## 2026-12-14 · Concentración lineal adelantada y tabla de forma

- [Recta y Afín](avances/auditoria_kpz/prueba/01_modelo.md) adelantan [C] §2 sin usar equilibrios. El flujo medio instantáneo está acotado uniformemente tras normalizar por $1+|r|$, por subaditividad de la distancia al perfil y promedio en el tiempo. Basta una cuerda exponencial fija para ambos signos del parámetro. La variante de [III.57](avances/auditoria_kpz/prueba/03_equilibrio.md) usa entonces un solo precio auxiliar.
- [Tabla](avances/auditoria_kpz/DEPENDENCIAS.md) de 85 filas, [O20–O24](avances/auditoria_kpz/OBJECIONES.md) y [dictamen](avances/auditoria_kpz/DICTAMEN.md) actualizados. Verificadas también las dos rutas originales, preservadas en revisadas/. Faltan la segunda lectura de la simplificación del control de flujo y la erosión de III.61.

## 2026-12-14 · Inducción de [C] §3 a dos extremos fijos

- [III.61](avances/auditoria_kpz/prueba/05_semilla.md), M01 y M02. Con $\delta_t=\sqrt{t(\log(\mathrm e+T)+u)}$, el margen $C_0(\delta_t-\delta_{2t/3})\ge(1+2B/A)K_0\delta_{t/3}$ se garantiza con $C_0\ge20K_0$ y la separación de escalas fijada. La cota afín simultánea se usa incluso en un precio seleccionado después de leer relojes, con dos desplazamientos óptimos que pueden coincidir.
- Próximo paso, decidir si se puede obtener el módulo de velocidad de III.74 antes del primer encaje para simplificar la ruta. En segunda lectura la variante abreviada de la concentración.

## 2026-12-14 · Oscilación antes de (CU) y control de edición

- [Listas de precios](avances/auditoria_kpz/prueba/04_listas.md). Reconstruida III.72 con sólo (Masa), el primer momento de $\mu_z$ y la geometría de las listas invertidas. Se cobra la suma de las diferencias iniciales sobre el soporte en el fallo de acceso. Puede usarse antes de III.63–71.
- [Segunda lectura de la concentración](avances/auditoria_kpz/lecturas/recta.md) favorable a las simplificaciones y a la erosión. Recibidos los controles de la monografía hasta XIII.277, 2538 páginas, con reproducción desde cero. Falta sincronizar el corte ulterior de la auditoría en ambos PDF.
- En desarrollo [argumento común de velocidad](avances/auditoria_kpz/prueba/06_velocidad.md). Para un posible precio exterior al intervalo realizado cuando la cara llega a velocidad uno, el cono controla el recargo de precio exactamente.

## 2026-12-14 · Candidata unificada para caras y módulo estirado

- [Prueba conjunta](avances/auditoria_kpz/prueba/06_velocidad.md), N030, en segunda lectura. Funciona con $w$ constante o variable al emplear piso $w^2/(1+\sqrt H)$. Para una esquina con extremo superior uno se usa el cono para el precio exterior, y un destino interior de velocidad $1-\sigma$ para la trayectoria larga. La primera versión de [III.58–60](avances/auditoria_kpz/prueba/04_caras.md) conserva su estatus independiente.
- Sigue III.63. Se examina una mejora que pasa de horizontes finitos a equilibrio en primera media por contracción, evitando un paso por eventos terminales aleatorios en la inclusión de las excepciones.

## 2026-12-14 · Encaje sin redondeo y banda anticipada

- [Nueva prueba del encaje](avances/auditoria_kpz/prueba/07_encaje.md), a someter a segunda lectura. La cancelación para gradientes reales, el costo y la monotonía temporal de la discrepancia media dan convergencia en $L^1$ desde la recta en relojes comunes. La comparación de horizontes telescopa ya sin error dos. Una familia $T_k=TP^{(3/2)^k-1}$ cubre ambos usos de (Local).
- Usando el módulo de III.74 en la prueba de III.63 se obtiene (Banda) de radio $CT\exp[-d_0\sqrt{\log T}]$ para todos los caminos de pérdida $\le T^{3/8}$, con fallo $\le C\exp[-d T^{1/4}]$. Esta variante no requiere la cota de momentos de III.75. Sigue probar directamente la tasa de coalescencia de dos vecinos por proyección de un umbral y verificar la extinción de la marca.

## 2026-12-14 · Segunda lectura común y orden lógico del módulo

- [Informe de la prueba común](avances/auditoria_kpz/lecturas/comun.md) favorable. La versión de [04](avances/auditoria_kpz/prueba/04_listas.md) y [06](avances/auditoria_kpz/prueba/06_velocidad.md) pasa al núcleo. Se conserva 04_caras como contraste y se verificaron también los parámetros del módulo débil de III.62 en O27. [Tabla](avances/auditoria_kpz/DEPENDENCIAS.md) con 105 filas y sin ciclos ni filas reabiertas.
- Para la comparación temporal de la varianza se necesita el control de $E\sum_i|A_F^i-A_R^i|$ a una inserción remota para dos destinos a tiempos distintos. Se abordará integrando los cambios en la fila entre las dos épocas, con variación espacial de cada respuesta igual al doble de su máximo.

## 2026-12-14 · Proyección de un umbral y extinción en dos tiempos

- [Umbral y respuesta](avances/auditoria_kpz/prueba/08_umbral.md). Aplicando directamente III.71 §1 a dos vecinos después de (Gradiente), el conteo de orígenes distintos tiene tasa $O(t^{-1/3})$. El máximo de respuesta a una marca de prueba tiene esperanza $O(t^{-1/4})$ por la retirada de una marca ordinaria en una unidad. Ninguno usa momentos de bloques espaciales.
- Para inserciones a antigüedad $T$ y dos destinos de filas $x,y$ y tiempos no negativos $u,v$ se obtiene (Respuesta) con cota $C(|x-y|+|u-v|)(1+T)^{-1/4}$. La variación temporal se reduce por compensación a la espacial, cuya suma por inserciones en media es el doble del máximo medio. Sigue el intercambio de marcas a tiempos distintos.

## 2026-12-14 · Comparación en dos épocas y varianza de la corriente

- [Cálculo a horizonte finito](avances/auditoria_kpz/prueba/09_intercambio.md) y [prueba diádica](avances/auditoria_kpz/prueba/10_ruido.md) candidatas, N036–N037. Para $V(t)=\mathrm{Var}\,J_0(t)$ se obtiene $|2V'(t)-V'(2t)|\le C\log^3(2+t)$ con costo constante en el cruce por el tiempo cero. Al dividir la derivada remota por el horizonte, la ley de grandes números en segunda media permite telescopar hacia el futuro. Resultarían $V(t)\le Ct\log^3(2+t)$, (Primera-espacial) con un solo signo y (Olvido) de orden $t^{-1/16}$. La idea de los dos tiempos fue sugerida como variante por el lector de preliminares. En revisión adversarial aparte antes de adoptarla.
- Recibida [lectura favorable del encaje y umbral](avances/auditoria_kpz/lecturas/encaje.md). La actualización de la prueba no modifica el estatus de las rutas anteriores.

## 2026-12-14 · Revisión de dos épocas y versión temporal para los órdenes altos

- [Dictamen independiente favorable](avances/auditoria_kpz/lecturas/diadica.md) N041 a N033, N036 y N037. Adoptados (Respuesta), (Niveles), (Doble-tiempo), (Var-tiempo), (Olvido) y (Lejana) sin (CU). La suma de los costos de la doble inserción usa el mismo ancla y conserva que la primera marca sea la última de su fila antes de la segunda.
- [Prueba de momentos](avances/auditoria_kpz/prueba/11_momentos.md) N039 según la variante propuesta al final de [preliminares](avances/auditoria_kpz/lecturas/preliminares.md). A órdenes pares el segundo destino en el pasado evita contraer a través de la observación en cero. El término ordinario se recupera promediando en ese pasado. Cota candidata de orden $q^4\sqrt n\log^{3/2}(2+n+q)$ para máximos espaciales. Recibido además el informe N040 sobre III.101–103 para cotejo al llegar a ese tramo.

## 2026-12-14 · Secantes por el generador

- [N042](avances/auditoria_kpz/prueba/12_secantes.md) reobtiene (Flujo-pares) usando el generador en $b_0a_k$, la identidad $(b_0-B_0)A_0=0$ y la realización por relojes pasados. Sólo se utiliza **después** de (Gradiente). La transferencia del costo de cada adelantamiento a la fila final de la unidad $a$ y el balance de umbrales dan $u_b-u_a\ge d h^2/\log^6(2/h)$ sin (CU). El argumento generaliza al caso sin logaritmos concediendo la cuarta norma difusiva. En segunda lectura N039 y N042. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 121 filas y [objeciones](avances/auditoria_kpz/OBJECIONES.md) O29–32.

## 2026-12-14 · Segundo dictamen favorable para 11–12 y ruta de contraste

- [N044](avances/auditoria_kpz/lecturas/secantes.md) revisa (Orden), (Flujo-pares), (Adelantamientos) y (Secantes), uniformes sin (CU). Aprobada la prueba de momentos mediante el pasado. [N043](avances/auditoria_kpz/alternativas/previas.md) reobtiene III.64–71 y III.75 por las rutas originales. La media de Cesàro evita incluso la factorización cualitativa en (Flujo-pares). El grafo tiene 141 lemas verificados o clasificados, 347 aristas y cero filas reabiertas. Recibido N045 sobre I.1. En preparación la prueba tipográfica parcial del núcleo.

## 2026-12-14 · Piso anterior al control uniforme de aristas

- [Dos bandas](avances/auditoria_kpz/prueba/13_bandas.md), N046, y [contraste de I.1 §3 del dictamen](avances/auditoria_kpz/lecturas/varianza.md). A tiempo $n/c$ la diferencia entre corriente centrada y suma espacial centrada en la misma muestra tiene norma $p$ a lo sumo $C_p\sqrt n\,e^{-d\sqrt{\log(2+n)}}$. Son consecuencias del orden convexo los pisos $j/c$ para la varianza dividida por $n$ y $\sqrt{2j/(\pi c)}$ para la norma uno dividida por $\sqrt n$, con el mismo tipo de resto. Stirling da el margen explícito en la segunda. El cálculo precede a (CU), contacto uniforme, cuarta norma difusiva y (IB).
- Nueva estrategia para III.77. Reutilizar (Encaje) directamente a velocidades $c,c\pm2\delta$ con $\delta=s^{-4}$ y horizonte $\exp(C\log^2 s)$. El mismo máximo lineal sirve de cota desde el equilibrio original y en el sentido inverso desde la pendiente de comparación, antes de cambiar de medida.

## 2026-12-14 · Dos encajes para consultas sesgadas en un corte

- Escrita la [transferencia](avances/auditoria_kpz/prueba/14_testigos.md), N049. La lista de precios pertenece al futuro, el déficit incorpora la entrada. Con la cantidad auxiliar $A_*$ se pagan testigos en el pasado y se absorbe la contribución de los gradientes grandes. Para una suma de longitud $n\le Cs$ elijo $\delta=s^{-4}$ en velocidad. El máximo desde la recta de precio $R(c+\delta)$ encierra la suma por arriba en la muestra y es minorado por la suma de equilibrio a $R(c+2\delta)$ cuando se prueba su propia cola ordinaria. El mismo razonamiento por abajo da (Intervalo). Se transfiere al sesgo únicamente el evento de relojes. En revisión independiente N048 y N049, que sustituyen N046 y N047 por dos mejoras de redacción.

## 2026-12-14 · Reconstrucción de AristaLibre con separación de los dos cambios de tasa

- [N054](avances/auditoria_kpz/prueba/15_aristas.md) escribe la prueba a tiempos arbitrarios, antes del menor tiempo terminal. El primer cambio acerca un sitio ganador. En el segundo se fija una lista por Mecke, se aumenta la tasa sólo fuera de sus cajas y se controla la densidad regresando a los conteos de la realización completa. La asociación se usa después sobre el fondo a lista fija. Obtendríamos (Contacto) con momento exponencial. En nueva lectura adversarial.
- [N052](avances/auditoria_kpz/lecturas/testigos.md) revisa las dos bandas y los dos encajes. [N053](avances/auditoria_kpz/prueba/14_testigos.md) incluye $v=s$ para duraciones reales y horizontes deterministas para dominar las elecciones por el futuro. La versión leída N049 se conserva en N051. Recibido [N050 sobre presión](avances/auditoria_kpz/lecturas/presion.md) para contraste al llegar a III.86–103.

## 2026-12-14 · Masa exponencial de aristas y candidato de cierre difusivo

- [Revisión N056](avances/auditoria_kpz/lecturas/arista_nueva.md) favorable a la transferencia y (Aristas) a tiempos arbitrarios. [N058](avances/auditoria_kpz/prueba/15_aristas.md) explicita la única inclusión necesaria en la prueba por asociación, pues la reinserción podría obligar a cobrar una permanencia. La versión previa queda en N057. Tras comprobar de nuevo (Cerca), el conteo y el uso de la integralidad, se adoptan (Aristas) y (Contacto) sin (CU).
- [N055](avances/auditoria_kpz/prueba/16_difusivo.md) usa Hölder en las capas de $m_i+K_i$ y el promedio en el pasado, como variante de III.79. Candidatos (Difusivo), (Apoyo-medio) y ajuste del perfil. Comenzada la retirada del extremo remoto con precios fijos a ambos lados, sin tasa de mezcla.

## 2026-12-14 · Retirada del extremo lejano y comparación de perfiles

- Se incorporó [N059](avances/auditoria_kpz/prueba/17_contactos.md), incluida la parte recuperada tras la última anotación. Deriva (Retirada), (Flujo), (Unidad), (Masas) y (Mixta). Pruebas (Perfil-directo) y (Exterior-directo) por Mecke antes de quitar los cortes. Se fijan las pendientes auxiliares antes del límite en la antigüedad. Las entradas auxiliares son independientes de la original, los relojes posteriores son comunes.
- [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) en 167 filas y 432 dependencias. O39–41 sobre los pesos y los signos. Segunda lectura de N055 y N059 en curso. El editor completó la prueba tipográfica de 71 páginas para 01–12 y 60–76 con recompilación idéntica. Falta la ampliación al bloque de contactos.


## 2026-12-14 · Comprobación de III.79 y del contacto entero sin curvatura

- [N060](avances/auditoria_kpz/lecturas/flujo.md) confirma independientemente N055, N059 y la reparación O38. Incorporados (Difusivo), (Flujo), (Unidad), (Mixta) y las dos comparaciones de pesos. Se recuperó una palabra de cinco marcas con cancelación exacta de los signos.
- [N061](avances/auditoria_kpz/alternativas/objetivo_uno.md) recupera (Objetivo) y las estimaciones de Palm con momentos de todo orden, da la simetría por el salto vecino y reexamina el suavizado en I.1. El resto es condicional al transporte. La vía polinómica de §81 se separa de la necesaria antes de (CU). Nueva revisión en curso de N061. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) en 176 filas y 466 aristas.


## 2026-12-14 · Franja y retroacción con dos copias

- [N062](avances/auditoria_kpz/prueba/18_franja.md) y [N063](avances/auditoria_kpz/prueba/19_replicas.md) reconstruyen III.80–81 y III.83 §1. En N063 la diferencia entre dos máximos restringidos independientes controla la primera norma del tránsito por truncación y centrado, sin extraer límites. Se obtiene el control en la ventana $T\le B^2/w_{1/B}(r)$ y, bajo velocidad localmente Lipschitz, (Momentos-E) y el insumo de máximo libre de N061. Segunda lectura pedida.
- [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) en 183 filas y 484 aristas. La prueba parcial pasa a 89 páginas. Los controles de reproducción verificaron 314 fórmulas, 396 remisiones y 1320 enlaces internos.


## 2026-12-14 · Control en una losa corta y activación del resto condicional

- [N064](avances/auditoria_kpz/lecturas/primer_desacuerdo.md) y [N065](avances/auditoria_kpz/lecturas/franja.md) confirman N061–63. Recalculada en O45 la rama de I.1 bajo (CU) sin presión. Se usa el control en norma del máximo libre y el tránsito a exponente un tercio, luego la comparación de dos actividades separadas. Esto no demuestra aún la existencia de la varianza asintótica.
- [N066](avances/auditoria_kpz/prueba/20_inmovilidad.md) recupera la inmovilidad de los tránsitos en losas con $T w_h=o(h^{-2})$ y la exclusión de cruces a distancia lateral macroscópica con precio corregido acotado inferiormente. Revisar junto con el conteo sobre pares de franjas. Grafo en 190 filas y 513 aristas.


## 2026-12-14 · Duplicación y unidades intrínsecas verificadas

- [N067](avances/auditoria_kpz/prueba/21_duplicacion.md) y [N069](avances/auditoria_kpz/lecturas/losa_corta.md). Rehechos el costo por pares de cruces y la penalización de todos los orígenes. El uso de $r\pm3h$ verifica la duplicación uniformemente en compactos sin hipótesis de curvatura previa. [N068](avances/auditoria_kpz/prueba/22_escalas.md) da las potencias de los cocientes del reloj y la cota de una celda. Contraste con N026 favorable.
- S01–S20 en el grafo. Continúa la reconstrucción de los puentes de III.86. La lectura de la prueba larga de III.82 queda aparte ya que S18 implica su enunciado sin usarla.


## 2026-12-14 · Puentes, subintervalos y cuatro coordenadas antes de (CU)

- [N070](avances/auditoria_kpz/prueba/23_puentes.md), [N071](avances/auditoria_kpz/prueba/24_tramos.md) y [N072](avances/auditoria_kpz/prueba/25_excesos.md) reconstruyen III.86–87. La ganancia de un umbral se corta por primera vez pero se certifica sin la condición de primer cruce. Se controla la penalización del desvío simultánea para todos los subintervalos.
- [N073](avances/auditoria_kpz/prueba/26_cuatro.md) propone fortalecer III.93 en cuatro variables con control desde radio $1/T$. Deduce ajuste, momentos del supremo y composición en las unidades variables, sin afirmar la ley del límite. Si pasa revisión permite un núcleo sin repetir dos pruebas de compacidad. N001 queda como ruta independiente bajo (CU). En [el grafo](avances/auditoria_kpz/DEPENDENCIAS.md) hay 207 filas y 567 aristas.
- Integral actualizado al corte de 176 filas y 466 dependencias con la ficha de Tracy–Widom y 2540 páginas, recompilado desde cero de forma idéntica. Resumen en sincronización.


## 2026-12-14 · Horizontes, mezcla y mejora de la actividad

- [N074](avances/auditoria_kpz/lecturas/multiescala.md) y [N080](avances/auditoria_kpz/lecturas/cuatro.md) confirman la reconstrucción de III.85–87 y III.93 tras explicitar en N076 y N078 el tope para las parejas sin acceso y la celda de toque determinista. O47–O48, versiones preservadas. [N081](avances/auditoria_kpz/alternativas/modulo.md) mejora el módulo a toda potencia menor que $\theta$ usando los descuentos de ambos bordes. Es suficiente N073 para la compacidad.
- [N079](avances/auditoria_kpz/prueba/27_bernstein.md) deriva Bernstein y el vacío exponencial con potencia dos sin (CU) ni presión, con un paso a edades crecientes a $n$ fijo. [N085](avances/auditoria_kpz/lecturas/bernstein.md) comprueba este cruce a un instante interior y el módulo N081.
- [N082](avances/auditoria_kpz/prueba/28_mezcla.md) verifica III.89. Queda activado el resto de [N061 §5](avances/auditoria_kpz/alternativas/objetivo_uno.md) sin (CU). [N083](avances/auditoria_kpz/alternativas/actividad.md) prueba además una cota de norma $p$ de orden $\sqrt{n\log(2+n)}$ para sumas centradas de funciones de los gradientes individuales con constante Lipschitz uno. La semilosa final común conserva el control en el fallo del confinamiento. El resto de $cV_n/n$ frente a la media doble de masas pasa a ser $O(n^{-(1-2\Theta)/(3-\Theta)}\log^{(1-\Theta)/(3-\Theta)}(2+n))$. Bajo (CU) los exponentes son $-1/8$ y $1/4$. [N084](avances/auditoria_kpz/lecturas/actividad.md) confirma las dos pruebas. O49–O50. El [grafo](avances/auditoria_kpz/DEPENDENCIAS.md) contiene 223 filas y 620 aristas. Falta controlar las masas contra tests y su límite.

## 2026-12-14 · Prueba finita candidata para el paso de las tres posiciones

- [N086](avances/auditoria_kpz/prueba/29_ventanas.md) reconstruye la primitiva, la sustitución y la ecuación de transporte finita. En el resto de segundo orden la suma de las derivadas en las alturas sólo cuesta $C_2/n$ por destino. Las constantes no dependen del número de ventanas salvo por las sumas de derivadas expresas.
- [N087](avances/auditoria_kpz/prueba/30_maximos.md) propone derivar (Pocos) sin extraer primero un núcleo en el continuo. Malla común para centros y desplazamientos, (Unidad) para la parte de medio salto antes de pasar al límite y signo de los menores de tamaño dos de la composición de dos matrices. Al separarse los soportes extremos, estos menores dan el signo del menor de tamaño tres requerido. Se pidió segunda lectura independiente. Se comprueba aparte el argumento original de III.90.
- Resumen ejecutivo ya sincronizado con el corte del integral y con indicación propia de S31 y B15. Dos compilaciones idénticas, 30 páginas, 107 fuentes, 234 referencias y 240 vínculos.

## 2026-12-14 · Signo del ciclo y contraste con el núcleo continuo

- [N089](avances/auditoria_kpz/lecturas/ciclo.md) confirma N086 y N087 sin (CU). O51 refuta la extensión del signo a todo menor de tamaño tres. El segundo factor del ciclo es cero donde podría fallar el signo requerido. Con probabilidad al menos $1/11$ hay a lo sumo $148 e^h$ celdas a altura $h$ del máximo, en cada ventana de ancho arbitrario.
- [N088](avances/auditoria_kpz/alternativas/nucleo.md) reconstruye las medidas del perfil y la ecuación continua del tomo I, en segunda lectura. No interviene en la nueva prueba finita. El grafo alcanza 231 filas y 640 aristas.
- La [prueba parcial](avances/auditoria_kpz/Prueba_KPZ.pdf) incorpora 01–28 y 60–76. Control y réplica binaria de 120 páginas, 415 fórmulas, 588 remisiones y 1848 enlaces internos.

## 2026-12-14 · Extensión de la varianza de semilla y contraste de dos rutas sin (CU)

- [N091](avances/auditoria_kpz/lecturas/nucleo.md) confirma N088, incluida la prueba de calor por particiones. [N093](avances/auditoria_kpz/lecturas/ochentados.md) verifica el original III.82 con ventanas seleccionadas y conteo de listas. Son rutas de contraste que se omiten en el núcleo. Actualicé el [dictamen](avances/auditoria_kpz/DICTAMEN.md) hasta III.90 y III.93. El grafo llega a 240 filas y 669 aristas.
- [N090](avances/auditoria_kpz/prueba/31_positivos.md) propone el arranque positivo uniforme de III.91. [N092](avances/auditoria_kpz/prueba/32_derecha.md) vuelve al precio original tras corregir toda la desviación en la última losa. Además de la tasa derecha, da $\operatorname{Var}H^+(T,n)\asymp B_T^2$ para $|n-cT|\le D R_T$ y permite quitar el prefactor en el mayorante de probabilidad para una pareja prescrita. Pendiente dictamen terminado.

## 2026-12-14 · Presiones, dualidad y segundo control de las constantes

- [N094](avances/auditoria_kpz/lecturas/derecha.md) confirma N090 y N092 en su totalidad. [N095](avances/auditoria_kpz/alternativas/presion.md) comprueba la dualidad de [A] §11.3 y el orden $\lambda^2w_\lambda$ sin (CU), en coincidencia con [la revisión previa de los originales](avances/auditoria_kpz/lecturas/presion.md) §§2 y 4.3. La dualidad usa en el supremo también avances de velocidad mayor que uno. El grafo contiene 253 filas y 719 aristas.
- [N096](avances/auditoria_kpz/alternativas/semilla_a_presion.md) y [N097](avances/auditoria_kpz/alternativas/intermedias.md) proponen un control alternativo de la constante $\sigma^3/12$ y las desviaciones moderadas con dos prolongaciones de cada bloque y el teorema 1 de Dumaz–Virág. Son implicaciones desde la ley marginal GUE con escala positiva continua, (CU), puentes y el techo de presión. En revisión. Se conserva por separado la tarea de [E] §10 sin entrada GUE.

## 2026-12-14 · Coeficiente tras la marginal y ramas antes de (CU)

- [N099](avances/auditoria_kpz/lecturas/presion_celdas.md) confirma las presiones sin (CU) y la implicación desde GUE móvil, (CU), puentes y el techo de presión de N096–97. [N101](avances/auditoria_kpz/alternativas/intermedias.md) precisa la normalización del coeficiente, según O53. Quedan registradas las filas Q06–12, para contraste posterior a la marginal.
- [N098](avances/auditoria_kpz/prueba/33_ramas.md) reconstruye III.92 §§1–2 en las dos orientaciones. El paso de media negativa lleva al [criterio N102](avances/auditoria_kpz/alternativas/reloj_semilla.md) de las dos cotas de (CU) por sesgo o por ajuste y no colapso de la semilla. Ambas pruebas en segunda lectura. El criterio no se usa para identificar el límite.

## 2026-12-14 · Ramas verificadas y ubicación del punto de contacto

- [N105](avances/auditoria_kpz/lecturas/ramas.md) confirma N098 y el criterio de N102. [N107](avances/auditoria_kpz/prueba/33_ramas.md) usa su demostración finita de la brecha de media. Se contrastó también con III.92 y el dictamen independiente de los originales. La ubicación del eje de la ventana se fija de antemano.
- [N103](avances/auditoria_kpz/prueba/34_palabra.md) extiende la cota de zona a cualquier factor $L\ge2$, manteniendo en Mecke el largo disponible cuando $T_n/L<1$. [N104](avances/auditoria_kpz/alternativas/contraer.md) permite un ahorro adicional si la inferencia de exterior sobrevive a la contracción temporal. En segunda lectura.
- Nueva vía para III.94. Sumar las covarianzas entre el éxito de cada caja y el evento de superación en la franja. En un exterior que admite un testigo moderado, forzar la caja basta para cruzar. Probar la cota sin construir un acoplamiento condicional.

## 2026-12-14 · Zona y una prueba por covarianzas en la franja

- [N109](avances/auditoria_kpz/lecturas/palabra.md) confirma la palabra y la contracción. [N111](avances/auditoria_kpz/prueba/34_palabra.md) y [N113](avances/auditoria_kpz/alternativas/contraer.md) precisan la independencia del sorteo respecto de todos los auxiliares, como exige V292 §1. O55 refuta la extensión a auxiliares que incluyen el mismo sorteo. 273 filas y 791 aristas.
- [N108](avances/auditoria_kpz/prueba/35_franja.md) propone reemplazar la construcción del acoplamiento creciente de III.94 por la suma de covarianzas y una sola cuenta de solapamientos. El integral consolidado de 2542 páginas quedó compilado y reproducido al corte de 253 filas.

## 2026-12-14 · Candidatas para la estabilidad y el regreso a la ley marcada

- [N114](avances/auditoria_kpz/alternativas/concentracion.md) aplica N108 por coronas y retiene la varianza del indicador. Obtiene la cota de anticoncentración en ventana de longitud $h$ mediante $\sqrt{w_{1/B_T}/w_{1/a}}$, $a=A_*(1+h)$, bajo las escalas propias. [N115](avances/auditoria_kpz/prueba/36_estabilidad.md) reconstruye la exclusión de rivales con exponente $1/(2\Theta)$ y la estabilidad entre dos listas. [N116](avances/auditoria_kpz/prueba/37_borrar.md) pasa de la separación ordinaria a una cota inferior de área en una región. Segundas lecturas en curso.
- En el argumento de Mecke se condiciona en la lista de todos los cobros y en uno de los dos sectores laterales. La prueba de primer destino se hace en ese sector después de exigir elección, sin suponer decreciente el evento de primer destino en el ambiente completo.

## 2026-12-14 · Anticoncentración y corte editorial comprobado

- [N117](avances/auditoria_kpz/lecturas/covarianza.md) verifica las dos vías para la franja, incluida la cota global en las unidades de $w_h$. En [O56](avances/auditoria_kpz/OBJECIONES.md) se delimita el fallo si el umbral puede leer el interior. El dictamen de estabilidad se completa aparte.
- La monografía y el resumen están reproducidos byte a byte en el corte de 253 filas. La [prueba autónoma parcial](avances/auditoria_kpz/Prueba_KPZ.pdf) incorpora hasta 37 y 60–76, con 146 páginas, 491 fórmulas, 749 remisiones y 2283 enlaces internos. Se corrigieron cortes breves en 30 y 31, se verificaron márgenes y la composición de los nuevos capítulos y se exigió identidad de la recompilación.

## 2026-12-14 · Estabilidad de dos entradas y borrado de la separación

- [N118](avances/auditoria_kpz/lecturas/estabilidad.md) verifica los capítulos 36 y 37, incluidos los casos de lectura inversa sin (CU). O57–58 dan dos contraejemplos finitos a las extensiones incorrectas de la selección. Se cierra la reconstrucción de insumos de III.80–94 para el análisis de masas con 287 filas y 833 aristas. Siguen pendientes la preparación de las escalas y la recuperación durante el cambio de destino.

## 2026-12-14 · Relleno y paso a los certificados de pasado

- [N119](avances/auditoria_kpz/prueba/38_relleno.md) y [N120](avances/auditoria_kpz/prueba/39_premios.md) reconstruyen III.95 con las tasas de (Derecha). Se impone la reunión en una losa media y se reconstruye el control después de imponer dos premios en la misma losa. En segunda lectura.
- Para III.96 se propone reemplazar los equilibrios auxiliares de V155 por rectas deterministas de pendiente inclinada. Sólo se necesita controlar sus incrementos en el primer horizonte y el orden de sus posiciones al comparar dos horizontes consecutivos.

## 2026-12-14 · Comparaciones deterministas en el pasado y coronas

- [N121](avances/auditoria_kpz/prueba/40_pasado.md) propone prescindir de las entradas de equilibrio auxiliares en III.96. Se evoluciona una recta a cada lado de la pendiente y en cada horizonte del pasado, se comparan posiciones a la edad menor y se acusa el primer fallo con relojes identificables. [N122](avances/auditoria_kpz/prueba/41_coronas.md) reconstruye la cuenta simultánea de escalas, incluidos ensayos de un solo lado y los controles de (Camino-caja). En segunda lectura.

## 2026-12-14 · Relleno verificado en las unidades de la pendiente

- [N123](avances/auditoria_kpz/lecturas/relleno.md) verifica los capítulos 38–39 sin (CU). [N125](avances/auditoria_kpz/prueba/39_premios.md) exige explícitamente el sorteo común de ley ordinaria dado el par de exteriores. O59 muestra el fallo de suponer solamente la ley correcta dado cada uno por separado. El grafo llega a 296 filas y 862 aristas.

## 2026-12-14 · III.96 sin (CU) y cierre propuesto del cambio de destino

- [N127](avances/auditoria_kpz/lecturas/coronas.md) confirma la comparación de rectas y el presupuesto de escalas. O60 precisa la medibilidad para cobrar ensayos de un solo lado. Grafo de 305 filas, 884 aristas.
- [N126](avances/auditoria_kpz/prueba/42_cambio.md) y [N128](avances/auditoria_kpz/prueba/43_recuperar.md) deducen (Cambio-destino). La recuperación inversa usa una fila a la derecha en el comienzo del ensayo siguiente. Su costo sólo depende de los retrasos de los aumentos. En revisión independiente.

## 2026-12-14 · Condiciones que sobreviven a la inserción

- [N129](avances/auditoria_kpz/prueba/44_datos.md) rehace III.98 sin (CU). Para un centro determinista fijo se mantienen las mismas variables de corona aunque cambie la información exterior de la celda. Los puertos se obtienen tras probar acceso de ambos continuadores. Al insertar la lista sólo se transfiere el fallo de condiciones medibles en los exteriores. En segunda lectura.
- Se abrió III.99 con V165 y V138. La prueba del reemplazo tendrá que tolerar los dos órdenes de inserción y todos los tiempos de prueba salvo nulos.

## 2026-12-14 · III.97 verificado

- [N130](avances/auditoria_kpz/lecturas/destino.md) confirmó la recuperación inversa y la suma de pesos antes de (CU). O61 registra un reencuentro a pérdida constante con probabilidad positiva. El grafo llega a 313 filas y 909 aristas sin reaperturas.
- En III.99 la primera parte de [la sustitución](avances/auditoria_kpz/prueba/45_sustitucion.md) permite dos inserciones con costo adicional de orden $B^{-1}+q^{-\theta}/R$. Queda por fijar el módulo de los prefijos.

## 2026-12-14 · III.98 verificado y comparación en la losa central

- [N132](avances/auditoria_kpz/lecturas/exterior.md) confirma la prueba de frecuencia y el alcance de las consultas exteriores. Grafo de 318 filas y 924 aristas.
- [N131](avances/auditoria_kpz/prueba/45_sustitucion.md) propone (Valor-medio) en III.99. Se mantiene la posición superior en el intervalo cambiado. La inferior se ajusta con el módulo del prefijo común. La prueba de este capítulo se revisará junto con los conectores y la recuperación exacta.

## 2026-12-14 · Empalme propuesto antes de (CU)

- [N131](avances/auditoria_kpz/prueba/45_sustitucion.md), [N133](avances/auditoria_kpz/prueba/46_conectores.md), [N134](avances/auditoria_kpz/prueba/47_hileras.md) y [N135](avances/auditoria_kpz/prueba/48_empalme.md) reconstruyen III.99. La corrección de precio se hace en el centro de llegada y el primer cruce conserva la penalización adicional $2A_0$. Se separa la reunión original de las pruebas pedidas tras reemplazar una hija. En dos segundas lecturas.

## 2026-12-14 · III.99 verificado y nueva tasa propuesta para la hija marcada

- [N136](avances/auditoria_kpz/lecturas/hija.md) y [N138](avances/auditoria_kpz/lecturas/hileras.md) confirman el empalme sin (CU), O62 descarta la lectura con dos puntas prescritas. Grafo de 329 filas y 956 aristas.
- [N137](avances/auditoria_kpz/prueba/49_masas.md) propone acotar por $Ce^{-dk}$ el fallo de una hija que baja $k$ niveles con masa materna al menos $b_0$. Usa (Niveles-evento) y el traslado de listas completas de cobros al comprimir tiempos. En segunda lectura. La ruta anterior de V151 por palabra, con error menor que cualquier potencia inversa del logaritmo, se verificó también en N136.

## 2026-12-14 · Traslado de trayectorias verificado en la cuenta de niveles

- [N139](avances/auditoria_kpz/lecturas/traslado.md) confirmó la variante de (Niveles) para trayectorias. [N141](avances/auditoria_kpz/prueba/49_masas.md) deja explícita la última marca que se conserva al acotar la multiplicidad. Con corte proporcional a $k$ se obtiene cualquier potencia de $q=2^{-k}$ en (Hija-marcada). Se verificó también la cola $\exp(-d t^{1/3})$ para la masa exterior excesiva en la celda marcada. Grafo de 334 filas y 970 aristas.
- [N142](avances/auditoria_kpz/prueba/50_acoplar.md) y [N143](avances/auditoria_kpz/prueba/51_factorizar.md) proponen una comparación de masas y una factorización con error $\exp(-d(\log n)^{1/5})$. En revisión. La [edición parcial](avances/auditoria_kpz/Prueba_KPZ.pdf) de 180 páginas hasta III.99 más 60–76 fue recompilada idéntica, SHA-256 29c68dc043d133142a9964894e30fd61271c6b5b671a9d300974cda9552c1400.

## 2026-12-14 · III.100 verificado y comparación gaussiana en revisión

- [N146](avances/auditoria_kpz/lecturas/parada.md) confirma (Comparar) de [N141](avances/auditoria_kpz/prueba/49_masas.md), [N148](avances/auditoria_kpz/prueba/50_acoplar.md) y [N143](avances/auditoria_kpz/prueba/51_factorizar.md) en la versión anterior a (CU). O63 previene condicionar la transición en su fracaso. Grafo de 342 filas y 1000 aristas.
- [N144](avances/auditoria_kpz/prueba/52_abrir.md) y [N145](avances/auditoria_kpz/prueba/53_browniano.md) proponen (IB) y la misma clase de error para el perfil y la varianza. En revisión. La ruta distinta de tasas de potencia de V329, V332–333 y V335 no es una premisa de esta cuenta.

## 2026-12-14 · III.101. Perfil browniano y varianza sin suponer (CU)

- [N150](avances/auditoria_kpz/lecturas/browniano.md) verifica [N144](avances/auditoria_kpz/prueba/52_abrir.md) y [N145](avances/auditoria_kpz/prueba/53_browniano.md). Se obtiene $\chi(r)=2M_\infty(r)/v'(r)\ge v(r)/v'(r)>0$ y (IB) a pendientes móviles. El módulo de $\chi$ y las tasas de perfil y varianza admiten el exponencial en la raíz quinta del logaritmo. Grafo de 350 filas y 1030 aristas.
- [N149](avances/auditoria_kpz/prueba/54_curvatura.md) desarrolla la media normalizada y la mezcla gaussiana positiva. Se fijó para la edición general una instantánea intermedia de 342 filas y 1000 aristas hasta III.100, sin alterar los archivos auditados.

## 2026-12-14 · III.102 y III.103 §1. Curvatura positiva en todo el interior

- [N149](avances/auditoria_kpz/prueba/54_curvatura.md), [N151](avances/auditoria_kpz/prueba/55_cocientes.md) y [N154](avances/auditoria_kpz/lecturas/cocientes.md) verifican $v\in C^2(I)$, $v''>0$, $G''(v'(r))=-1/v''(r)$, (CU) y módulo de Dini local sin presuponer curvatura. La comparación de logaritmos de diferencias segundas en una octava cuesta $C e^{-d(\log(1/h))^{1/5}}$. O64 y O65 excluyen dos debilitamientos.
- [N152](avances/auditoria_kpz/alternativas/estricta.md) y N040 §4.1 recuperan $v'(r)\chi(r)\ge v(r)+\gamma_K$ aun antes de (CU). Grafo de 359 filas y 1057 aristas. [N153](avances/auditoria_kpz/prueba/61_conversion.md) propone la conversión de unidades para revisar el ensamblado.

## 2026-12-14 · Dos escalas de comparación antes de la curvatura

- [N157](avances/auditoria_kpz/alternativas/tangentes.md), candidata en segunda lectura, usa (IB) cualitativo a pendientes móviles para demostrar $Q_{r,h}\to x^2/4$ en $C^1_{\rm loc}$ sin (CU). La prueba toma primero $h\to0$ a $\delta$ fijo y después $\delta\to0$. Un ejemplo con segunda derivada oscilante limita el alcance de esa implicación.
- [N158](avances/auditoria_kpz/alternativas/paisaje_propio.md) propone el paisaje en unidades $(a B_T,b B_T^2)$ con $b=(\chi/2)^{1/3}$, $a=b^2$. En paralelo se verifica la aplicación clásica [N153](avances/auditoria_kpz/prueba/61_conversion.md) y [N156](avances/auditoria_kpz/prueba/74_osbd.md), que precisa por qué la independencia se pasa en crudos. La versión anterior de esta última es N155.
- Los [consolidados](CONSOLIDADO_DENSIDAD_FIJA/) al corte intermedio de III.100 se reprodujeron en 2545 y 30 páginas con 342 filas y 1000 aristas.

## 2026-12-14 · Tres rutas auditadas hasta el enlace con el paisaje

- [N160](avances/auditoria_kpz/lecturas/ensamblado.md) verifica la aplicación de II.31–32. [N162](avances/auditoria_kpz/prueba/61_conversion.md) precisa los radios, la interpolación, los crudos y la ruta bajo (CU). O66 separa control en norma y en probabilidad. [N163](avances/auditoria_kpz/lecturas/tangentes.md) verifica la ruta previa al segundo orden, con (IB) cualitativo. O67 explica el límite analítico de esa ruta.
- [N166](avances/auditoria_kpz/alternativas/diferencias.md) y [N164](avances/auditoria_kpz/lecturas/diferencias.md) verifican que basta una tasa del perfil de exponente logarítmico mayor que uno. O68 controla la combinación con signos.
- [RUTAS](avances/auditoria_kpz/RUTAS.md) y [rutas.py](avances/auditoria_kpz/rutas.py) aíslan la prueba clásica (245 filas), la de (CU) concedida (235) y la de unidades propias antes de la curvatura (231). Ninguna contiene la presión. En total 384 filas, 1171 aristas. Sigue el examen integral antes de emitir un veredicto de la cadena completa.

## 2026-12-14 · Dos identificaciones del campo y filtro de orientaciones

- [N169](avances/auditoria_kpz/lecturas/integral_comparacion.md) verifica integralmente 70–72. Además de la ruta por el teorema 1.3 de Dauvergne y Zhang, L17 obtiene las premisas de su teorema 1.1 con listas crecientes después de una espiga.
- [N170](avances/auditoria_kpz/lecturas/integral_forma.md) verifica 01–06 y refuta la dominación convexa al extenderla una fila en sentido contrario. [N173](avances/auditoria_kpz/prueba/06_velocidad.md) precisa la aplicación en la misma fila y la uniformidad de los intervalos de tiempo. O69–70. [Dependencias](avances/auditoria_kpz/DEPENDENCIAS.md) registra 386 filas y 1175 aristas.
- [N171](avances/auditoria_kpz/alternativas/coeficiente.md) propone una prueba separada del coeficiente de la presión en escala propia sin usar (CU) ni el paisaje. En revisión. Prueba_KPZ parcial recompilada y reproducida en 186 páginas antes de N173.

## 2026-12-14 · Coeficiente de las presiones sin usar el paisaje

- [N171](avances/auditoria_kpz/alternativas/coeficiente.md) y [N174](avances/auditoria_kpz/lecturas/promedio.md) establecen Q20–Q22. En unidades $b^2 w_b(r)$ ambas presiones centradas tienen coeficiente $\chi^2/48$ antes de recuperar (CU). Con J63 resulta $\chi^2 v''/24=\sigma^3/12$ en unidades $b^3$. El promedio previo al Taylor sólo necesita (IB) cualitativo y los techos anteriores.
- El [dictamen](avances/auditoria_kpz/DICTAMEN.md) contrasta además la ruta original de [E] y III.103 con la vía posterior al paisaje. O71 justifica el orden en que se toma la subdivisión. [RUTAS](avances/auditoria_kpz/RUTAS.md) separa once pruebas. Grafo de 398 filas, 1222 aristas.

## 2026-12-14 · Control del orden de los momentos antes de conocer (CU)

- [N175](avances/auditoria_kpz/lecturas/integral_momentos.md) reconstruye 07–13 usando sólo 01–06. Comprobé por separado su §8 en el [dictamen](avances/auditoria_kpz/DICTAMEN.md). M60 baja el factor de $q^4$ a $q^2$ en (Orden), manteniendo la potencia $3/2$ del logaritmo. El corte se cobra fila a fila antes de sumar en el cono y el tiempo se integra sin descartar la potencia. No se anticipa el control sin pérdida de M57.
- Al revisar la semirrecta distingo la deuda $0\in I$ para la existencia efectiva del régimen crítico de la validez de sus implicaciones. No interviene en la ley de la semilla en el interior.

## 2026-12-14 · Plazo de observación y perfiles en los niveles de respuesta

- Llegaron las lecturas integrales de [14–17](avances/auditoria_kpz/lecturas/integral_aristas.md), [18–22](avances/auditoria_kpz/lecturas/integral_inmovilidad.md) y [23–26](avances/auditoria_kpz/lecturas/integral_escala.md). N176 da una obstrucción explícita a uniformizar (Retirada) en el diámetro sin límite. Sus variantes y las de N177, N178 requieren segunda comprobación.
- [N179](avances/auditoria_kpz/alternativas/retirada.md) propone la caracterización exacta de la retirada en variación total para todos los gradientes de una ventana, por $D=o(R_T)$. Prueba separada que emplea C02 sólo tras haberlo obtenido para listas fijas. Pendiente de refutación independiente.
- La [sonda de pendiente cero](avances/auditoria_kpz/alternativas/sonda_cero.c) es un diagnóstico auxiliar en un anillo. La media de las masas finitas a edades fijas no da la integrabilidad ni la densidad de la ley superior en la recta. No se ha usado para juzgar D06 ni D07.

## 2026-12-14 · Consultas integradas, independencia y oscilación

- [N176–N178](avances/auditoria_kpz/DICTAMEN.md) contrastadas. Tres extensiones falsas [O72–O74](avances/auditoria_kpz/OBJECIONES.md) y tres consecuencias adicionales C20, S36 y S37. La última alcanza error $\lambda^\gamma$ con radios temporales $\lambda\ge1/T$ y espaciales $\lambda^{\theta+\gamma}$ para todo $0<\gamma<\theta$. [N181](avances/auditoria_kpz/prueba/26_cuatro.md) precisa el sentido finito del módulo.
- [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 405 filas y 1255 aristas. [N182](avances/auditoria_kpz/lecturas/integral_mezcla.md) y [N183](avances/auditoria_kpz/lecturas/integral_estabilidad.md) recibidas con precisiones y mejoras a contrastar. N179 enviado a refutación.

## 2026-12-14 · Segunda lectura de la concentración y del borrado

- [N182 y N183](avances/auditoria_kpz/DICTAMEN.md) contrastadas. Se confirman C19, Y23 y J70, con [O75](avances/auditoria_kpz/OBJECIONES.md) para una selección posterior de la opción. Densidad de la ley de separación borrada $M_nS/I$ contra la ley de área $\nu_n$, $S$ indicador de separación al reinsertar en la fila superior.
- [N185](avances/auditoria_kpz/prueba/35_franja.md) y [N187](avances/auditoria_kpz/prueba/36_estabilidad.md) precisan finitud y signo, sin ampliar usos. B03, C11 y C12 precisadas. 409 filas y 1259 aristas.

## 2026-12-14 · Comparación con nacimiento en una primera marca

- [N188](avances/auditoria_kpz/alternativas/nacimiento.md) candidato. En un marco de reloj propio el costo del nacimiento obligatorio dividido por $B_T$ tiene norma $\le C T^{-\eta}$ para cada $\eta<\theta$ positivo, incluso para consultas simultáneas en tiempos reales. Bajo (CU) el costo antes de normalizar es $O(T^\epsilon)$ cualquiera sea $\epsilon>0$. Se mantiene el piso en las estimaciones de norma.
- El argumento completa una vía para KG1–KG2 en la escala cúbica y suministra los dos insumos cuantitativos de N011 sin tomar límites de la presión. Pendiente segunda lectura. Para N179 llegó el [dictamen](avances/auditoria_kpz/lecturas/retirada.md), con variantes adicionales.

## 2026-12-14 · Una operación candidata de costo exponencial en la amplitud

- [N192](avances/auditoria_kpz/alternativas/tres_filas.md) propone el cambio de medida (Tres-filas) y $\nu_n\{-u\notin[T_n/L,L T_n]\ \text{o}\ |i-cu|>Ln\}\le C L^{-\alpha}$ antes de (CU). Se vuelve a sortear un bloque de tres filas y duración $l$, preservando la cota superior en las demás filas. La separación en la llegada identifica la fila y recupera el tiempo original en una ventana de longitud $l$. El incremento previo se controla con (Consulta) y el primer exponente de (Local) a separación fija.
- Enviada a refutación sin usarla todavía como premisa. [N189](avances/auditoria_kpz/lecturas/retirada.md) confirma el criterio de N179 para ventanas y propone una identidad de la parte no entera. Se recibieron [N190](avances/auditoria_kpz/lecturas/integral_ramas.md) y [N191](avances/auditoria_kpz/lecturas/integral_recuperar.md).

## 2026-12-14 · Escala de retirada y colas de ramas

- Incorporé al [dictamen](avances/auditoria_kpz/DICTAMEN.md) C21–C27 de N179 y N189. La masa de las diferencias no enteras es $\mathcal B_D(T)/j$. Si $D/R_T\to\infty$, la norma dual tiende a dos. Queda también un módulo tomando el límite en $T$ antes del de diámetros relativos.
- [N190 §§7–8](avances/auditoria_kpz/lecturas/integral_ramas.md) contrasta 31–34 y aporta refinamientos verificados Y24–Y28. Déficit simultáneo de puentes, colas exponenciales de ramas y orígenes, $\nu_n(-u<t)\le C t^n/n!$ para $0<t\le1$. La excepción reciente tiene orden uniforme óptimo $1/L$, por O76. Las colas reforzadas de Y25–Y28 usan 27 fuera del núcleo mínimo.
- Corregí el alcance de Y07, J09, J18, J21 y J22 según N191. En particular para el volumen de la separación se cita la cuenta bajo la ley ordinaria. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 422 filas y 1337 aristas.

## 2026-12-14 · Estimaciones bilaterales y certificación en el pasado

- [N191](avances/auditoria_kpz/lecturas/integral_recuperar.md) verifica 40–43. Comprobadas las ampliaciones J71–J73. Antes de (CU), para $x\ge\sqrt L$ cada cola de $S_L-rL$ es exponencial de orden $\min(x^2/L,x)$ con constantes en compactos. El ahorro en el error de comparar la suma con la corriente viene del cociente $c/(16w_u)$, sin aproximar $w_u$ por $u$.
- [O77](avances/auditoria_kpz/OBJECIONES.md) refuta la detección cierta de una buena oscilación con un plazo finito. Se cubren los malos eventos por una unión numerable. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 426 filas y 1354 aristas.

## 2026-12-15 · Renovación de tres filas y momentos de la antigüedad

- [N192](avances/auditoria_kpz/alternativas/tres_filas.md) y [segunda lectura N194](avances/auditoria_kpz/lecturas/tres_filas.md) dan Y29–Y32, localmente antes de (CU). Para $x=\min(1,n/R_T)$ la cola antigua de la ley de área está entre $dx$ y $Cx^\gamma$, con $\gamma>0$. La zona completa falla a lo sumo con una potencia inversa. Hay momentos pequeños pero la media de la antigüedad diverge. Los inversos de orden $p$ son integrables exactamente cuando $p<n$.
- [O78](avances/auditoria_kpz/OBJECIONES.md) impide conservar todas las alturas restantes al renovar. La imagen determina la fila y recupera una ventana de tiempos. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 431 filas y 1377 aristas. Resta revisar la sustitución en 44 y 49 y estudiar el peso de una celda dado su exterior.

## 2026-12-15 · Nueva cota candidata de masa local y lecturas integrales

- [N195](avances/auditoria_kpz/lecturas/integral_factorizar.md) y [N196](avances/auditoria_kpz/lecturas/integral_segundas.md) verifican 49–55 y 61 desde los lemas citados. [N197](avances/auditoria_kpz/lecturas/nacimiento.md) verifica [N188](avances/auditoria_kpz/alternativas/nacimiento.md). Sus ampliaciones quedan en segunda comprobación. [N199, L12](avances/auditoria_kpz/prueba/49_masas.md) corrige el cuantificador ambiguo de la tasa abstracta tras [O79](avances/auditoria_kpz/OBJECIONES.md). Se mantiene la tasa escrita, que es sumable.
- [N200](avances/auditoria_kpz/alternativas/masa_local.md), en revisión adversarial, propone $\mathbb E[m_C\mathbf1_A]\le C_1\mathbb P(A)+C_p n^{-p}$ para cada $A$ exterior, todo $p>0$. Renovar una caja cuesta $O(R^2)$ en el déficit y conserva el suceso exterior. Se tratan los fallos mediante un último testigo en escalas crecientes, el test creciente se restringe al interior y la cuenta puntual se multiplica por $\mathbb P(A)$. Con ello se podría fijar el corte de masa para todos los tamaños y mejorar el exponente de $1/5$ a $1/2$ en la comparación.

## 2026-12-15 · Candidata para una comparación de orden polinómico

- [N201](avances/auditoria_kpz/alternativas/continuar.md) propone que el error en (Comparar) es $O(n^{-\epsilon})$ con algún $\epsilon>0$ local, sin (CU). Requiere N200. La madre con masa exponencial controlada permite (Fallo-condicional). Desde el primer empalme de profundidad fija se proyecta sólo un nivel de la submasa común. Las dos franjas visibles se conservan, se vuelven a sortear interiores y se reintenta tras una ruptura. La torre en listas completas controla la longitud de los intentos fallidos.
- Pendiente de segunda revisión, incluida la variante en variación total para $(I,B_{0n})$. El argumento anterior de 49–55 sigue siendo la ruta mínima de la auditoría. Próximo control de la propagación de la potencia hasta el módulo de $v''$.

## 2026-12-15 · Candidata para la antigüedad óptima y nuevas lecturas de identificación

- [N204](avances/auditoria_kpz/alternativas/antiguedad.md) propone, antes de (CU), $\mathcal B_n(T)\asymp\mathcal I_n(T)\asymp\min(1,n/R_T)$ y el mismo orden para la distancia en variación total de una capa al perfil ordinario en un intervalo de diámetro $n$. Al sumar sobre vecinos de una ventana de $R_T$ no se paga la longitud. Cada testigo de salto de déficit en un bloque de origen común transmite su salto a las filas anteriores por Monge. La integralidad permite separar clases de caminos disjuntos. El conteo final de 15 se multiplica por el número de parejas activas. A revisar. Tras (CU), de confirmarse, el índice crítico exacto de momentos de la antigüedad es $2/3$.
- [N202](avances/auditoria_kpz/lecturas/integral_referencia.md) y [N203](avances/auditoria_kpz/lecturas/integral_barreras.md) respaldan 70–73, con dos candidatas en revisión para deducir (Adj) sin añadir una hipótesis. El revisor de N203 avisó de un barrido accidental desde la raíz sin aprovechar información de carpetas excluidas. Su única escritura fue el informe.
- Ideas para proseguir la auditoría. Proyectar $B$ antes de $-t$ en los relojes recientes mediante (Potenciales) con test uno, cruzarlo con (Par-potencia). Para olvido de bloques intentar reunión temprana de las entradas de 28 mediante premios breves de 38. Comprobar potencias en 52–55.

## 2026-12-15 · Masa local verificada y nuevo corte del núcleo

- [N205](avances/auditoria_kpz/lecturas/masa_local.md) verifica [N200, precisado en N207](avances/auditoria_kpz/alternativas/masa_local.md). J74–J79 dan un corte uniforme a todos los órdenes. Verifiqué además el exceso sumado sobre todas las celdas con resto $C\exp[-d(\log\rho)^2]$. [O80](avances/auditoria_kpz/OBJECIONES.md) prueba que el resto no puede suprimirse. El error de comparación es a lo sumo $C\exp[-d\sqrt{\log n}]$ con los mismos empalmes. N205 §8 respalda también la propuesta N201 de orden polinómico, aún en segunda lectura específica.
- [N208](avances/auditoria_kpz/prueba/00_introduccion.md) y [N209](avances/auditoria_kpz/prueba/77_bibliografia.md) encuadran la edición de 64 fuentes, 52 capítulos incluido el preliminar y 636 fórmulas. [Prueba_KPZ.pdf](avances/auditoria_kpz/Prueba_KPZ.pdf) de 190 páginas, sin avisos de TeX, 3072 enlaces internos. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 439 filas y 1430 aristas.

## 2026-12-15 · Paso de la tasa de comparación a la regularidad

- [N210](avances/auditoria_kpz/alternativas/potencia.md) propaga (Par-potencia) hasta una cota de orden $n^{-\epsilon}$ en el perfil y la varianza y una cota de Hölder para $\chi,v'',G''$. Mantiene el error relativo, compara $s\in[h/2,h]$ usando $n=\lfloor h^{-2+2b_*}\rfloor$, absorbe $(\beta+1)b_*$ antes de sumar y no invoca (CU) previa. También propone una cota para listas deterministas de diámetro arbitrario con costo $n^\zeta\sum L_z$ para todo $\zeta>0$. A revisar en detalle.
- El corte de 190 páginas de [Prueba_KPZ.pdf](avances/auditoria_kpz/Prueba_KPZ.pdf) se reprodujo desde cero idéntico byte a byte. Comprobados el índice, los enunciados, la conclusión y la bibliografía en las páginas rasterizadas.

## 2026-12-15 · Comparación de orden polinómico antes de curvatura

- [N211 §§1–5](avances/auditoria_kpz/lecturas/continuar.md) y [N205 §8](avances/auditoria_kpz/lecturas/masa_local.md) verifican [N201](avances/auditoria_kpz/alternativas/continuar.md). J80–J85 registran la tasa $C n^{-\epsilon}$ en variación total para las leyes condicionales del par de marcas en promedio exterior, también para las masas y la factorización a escala difusiva. Se admite la banda de índices $[bN/2,bN]$ para todo $0<b<2/5$ fijo. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 445 filas y 1460 aristas.
- N211 §§6–9, N205 §9, N210 y N204 aún deben distinguirse por revisión. La prueba de reunión de entradas de equilibrio está iniciada en [reunion_entradas](avances/auditoria_kpz/alternativas/reunion_entradas.md).

## 2026-12-15 · Reunión de entradas y extremos tempranos del desacuerdo

- [N212](avances/auditoria_kpz/alternativas/reunion_entradas.md) propone $\mathbb P(\eta|_J\ne\eta'|_J)\le C(m/R_T+m\Delta^2)^\epsilon$ para dos entradas de equilibrio en cualquier acoplamiento independiente de la evolución común y un intervalo de $m$ gradientes. En escalas diádicas decrecientes se prueba la entrada en el propio corte. Si está controlada se pide una ganancia común en una losa breve de 38, un puente y tramos posteriores que se revelan hasta el primer fallo. Costo de duración y reinicio como en N201.
- A confirmar en segunda revisión. Cruzado con (Vacío), daría momentos de orden exacto $\Delta^{-2p}$ del primer desacuerdo espacial y de la primera actividad diferente desde un instante ordinario para todo $p>0$.

## 2026-12-15 · Retorno de la ley de área en variación total, en revisión

- [N213](avances/auditoria_kpz/alternativas/reciente.md) §§1–2. Para la medida de peso $B/j$, la proyección de las edades mayores que $T$ en los relojes recientes de todas las filas tiene densidad $j^{-1}\mathbb E[\sum_i(A_i^n(T)-A_i^0(T))^+\mid\mathscr F_T]\le1$. Con N201 y N194 se propone separar en variación total la etiqueta y los relojes de la ley de área.
- §§3–4 proponen el retorno ordinario para el perfil en un tubo de duración $s$ y ancho $m$ con error $C(\max(m,R_s)/n)^d$ cuando esa razón es pequeña. Usan N212 para los comparadores de precio, encierro y corte de niveles para transportar sólo las estimaciones de casi óptimos.
- Ambas extensiones son independientes de la prueba mínima. Pendientes de segundo cálculo. Retomo la simplificación y revisión final de la identificación del paisaje.

## 2026-12-15 · Lecturas independientes del adjunto y de la antigüedad

- [N215](avances/auditoria_kpz/lecturas/adjunto_sin_hipotesis.md) §§2–7 confirmó las deducciones de (Adj) de N202 y N203, incluido el cambio de variable en el extremo inverso. Verifiqué la invariancia de la referencia en [Busani, Seppäläinen y Sorensen v8 §§2.3–2.4 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) con varianza 2. Preparo la ruta reducida de comparación en orientaciones opuestas, manteniendo los cuatro promedios y la ley de incrementos como único dato de equilibrio de la referencia que viene del exterior.
- [N214](avances/auditoria_kpz/lecturas/antiguedad.md) §§1–4 confirmó N204. Sus extensiones de §§5–9 quedan separadas. Hay una objeción en N213 §§3 L94–99. Para dar piso a $B_T$ en otro centro hace falta **techo** del tiempo inverso de ese centro en $B$. Se reemplazará ese razonamiento por el acoplamiento ordenado estacionario, que permite aplicar directamente (Vacío-inferior). La identificación principal no usa N213.

## 2026-12-15 · Respuesta de una marca y perfiles recientes · Y33–Y51

- [N221](avances/auditoria_kpz/alternativas/antiguedad.md), [N214](avances/auditoria_kpz/lecturas/antiguedad.md), dos lecturas. El cociente antiguo de ambas masas a distancia $n$ es comparable a $1\wedge n/R_T$. El test de parte fraccionaria permite la misma cota bilateral de variación total para la capa con ancla, incluso adjuntando los relojes recientes. Se aclaró que $\mathbb E M(T)$ mide el **máximo** espacial. La suma media es $j$. Verifiqué en N214 también la simplificación $N_b\le2(b+1)P_b$, el traslado bajo el contacto antiguo y la vida de una marca. En el mínimo finito de máximos de §9 se conserva la monotonía al adelantar el corte de 14 y el primer aumento de 15 obliga al ganador a estar en la banda. Se pueden sumar las filas antes de usar (Orígenes). Los umbrales de momentos de vida y volumen después de (CU) son $2/3$ y $2/5$.
- [N212](avances/auditoria_kpz/alternativas/reunion_entradas.md), [N216](avances/auditoria_kpz/lecturas/reunion_reciente.md) y [N218 corregida](avances/auditoria_kpz/alternativas/reciente.md). En el fondo ordinario ambos primeros desacuerdos tienen momentos de orden $p$ comparables a $\Delta^{-2p}$. En las leyes marcadas se recuperan la etiqueta y el perfil del fondo sobre tubos de ancho y radio pequeños frente a $n$ con error de potencia. O81 elimina el paso incorrecto de N213. Incorporé las pruebas al [grafo](avances/auditoria_kpz/DEPENDENCIAS.md) como refinamientos. 
- La versión con inversión deducida de las barreras está en revisión de cierre. [N219](avances/auditoria_kpz/lecturas/potencia.md) verifica N210 y propone en §6 una reducción del argumento browniano mediante transporte de alturas puntuales. Lo recalculo con la tasa de la prueba mínima.

## 2026-12-15 · Identificación en ambas orientaciones y verificación de 70–76

- [N222](avances/auditoria_kpz/lecturas/cierre_paisaje.md) comprobó de forma independiente todo el ensamblado desde las conclusiones de 61, incluidos DOV v7, BSS v8, DZ v3, MQR v3 y Tracy–Widom v2. Verificó signos, tasas, control en el infinito, lecturas adaptativas, altura absoluta, continuidad y criterio de operadores. Las cinco fuentes externas se identifican por versión y hash del texto de pasajes especificados, sin atribuir esos hashes a los PDF binarios.
- Se integran [70](avances/auditoria_kpz/prueba/70_interfaces.md), [71](avances/auditoria_kpz/prueba/71_barreras.md), [72](avances/auditoria_kpz/prueba/72_transicion.md) y [73](avances/auditoria_kpz/prueba/73_referencia.md) en las versiones N229–232. Por proyección del producto de una excursión, el primer cambio en la orientación inversa tiene la misma ley de referencia que en la directa. Se deduce (Adj) por comparación de cada campo consigo mismo. Los rectángulos de prueba con dos condiciones en el origen agotan la medida por trozos finitos. En la referencia basta la invariancia de incrementos de BSS y la cizalla. N233–234 dan la conclusión y bibliografía. N223–228 conservan la versión previa.
- Reexaminados L00–L17, R01–07, A01–A09, AC1–AC2 y T07–08, con altas L18–25 y R08–10. [RUTAS](avances/auditoria_kpz/RUTAS.md) excluye ahora el uso de R04 al identificar el límite clásico. La ramificación T07 conserva la vía de contraste por TASEP. 476 filas y 1576 aristas. Recompilar al incorporar también el transporte propuesto.

## 2026-12-15 · Transporte e integración puntual · C28–29 y J89–90

- [N235](avances/auditoria_kpz/lecturas/transporte_puntual.md) verifica independientemente la nueva versión y las variantes de N219, cuya §6 cotejé con (Flujo) y los costos de (Lista-perfil). [N239](avances/auditoria_kpz/prueba/29_ventanas.md) mueve bloque y observaciones a la misma velocidad y prueba (Transporte) con el test al inicio. Las derivadas segundas sólo se pagan en (Flujo). El cálculo de (Campo-finito) conserva todas las estimaciones para 30–51.
- [N240](avances/auditoria_kpz/prueba/52_abrir.md) prueba (Identidad-normal) en las alturas puntuales con la tasa de la prueba mínima. La suma de signos incluye su corrección en los extremos y las distancias menores que $n^{4/5}$ cuestan $O(n^{-1/5})$. [N241](avances/auditoria_kpz/prueba/53_browniano.md) recupera $\chi$ usando un test lineal e identifica (IB) con un costo de cuarta potencia del número de nodos. Corregido el delimitador de la línea 16. Reexaminados C09–13, J51–57, el uso de (Perfil-normal) y del módulo en J59–64 y los descendientes. N236–238, C07–08 y J53–54, J86–88 conservan la ruta previa.
- [N243](avances/auditoria_kpz/prueba/00_introduccion.md) actualiza el esquema. El control de la [tabla](avances/auditoria_kpz/DEPENDENCIAS.md) ahora comprueba también las líneas citadas en otras versiones dentro de la misma fila, cada una contra su archivo. 483 filas, 1598 aristas, once rutas de prueba controladas.

## 2026-12-15 · Nacimiento obligatorio y especialización de [G] · KN1–5 y KG0–2

- Cotejé la comparación adicional de [N197 §§4–5](avances/auditoria_kpz/lecturas/nacimiento.md) en ambas caras temporales. El costo máximo en una ventana transversal de extremos iniciales tiene orden logarítmico. Para una pareja determinista es exponencialmente integrable, ya antes de (CU). El cruce se aplica después del primer anillo admisible, en el ambiente reflejado. Los ensayos de gran salto se hacen sin condicionar en el cruce. [O83](avances/auditoria_kpz/OBJECIONES.md) descarta tanto la composición exacta de dos nacimientos como el exponente extremo simultáneo del módulo.
- [N188](avances/auditoria_kpz/alternativas/nacimiento.md) y N197 §§1–3 descargan KG1–2 en las unidades cúbicas de [G] §§14.1–3 y sus multiplicadores fijos acotados e invertibles. Recalculé la exponencial del exceso con m grande y el cambio de precio por celda. No se extiende la aprobación a todas las escalas de récord. 489 filas, 1622 aristas.
- La [prueba autónoma](avances/auditoria_kpz/Prueba_KPZ.pdf) actualizada se reprodujo desde cero con igualdad de bytes, 64 fuentes, 190 páginas y 633 fórmulas.

## 2026-12-15 · Tasas de potencia · JP1–9, JQ1–4, AE1–3

- [N245](avances/auditoria_kpz/alternativas/potencia.md), con N244 como copia anterior, incorpora las dos precisiones de [N219](avances/auditoria_kpz/lecturas/potencia.md) sobre el tiempo del acoplamiento y el presupuesto de índices. Fijé las referencias al argumento original con ventanas. En [N235](avances/auditoria_kpz/lecturas/transporte_puntual.md) hay además una segunda lectura de las variantes de N219. Verifiqué las identidades de covarianza y las restricciones simultáneas de exponentes, la ley de área contra tests conjuntos y la estimación al cambiar de precio. El signo del término terminal en (7) da $+\mathbb E f_0^2/2$.
- La convergencia del perfil en distancia acotada Lipschitz y la de la varianza admiten tasas de potencia. $\chi$, $v''$, $G''$ y la ley de las marcas en variación total son localmente Hölder. La integración puntual y el descenso en diferencias de orden superior permiten explicitar márgenes de exponentes en función de las tasas de entrada. El segundo argumento usa la curvatura positiva obtenida en el primero. También se verifica (12) de N219 para la evolución de una entrada browniana con deriva en la malla, incluido el nivel, y la construcción por operadores restringidos de (Tubos).
- [Tabla](avances/auditoria_kpz/DEPENDENCIAS.md) a 505 filas y 1698 aristas. Las [trece rutas](avances/auditoria_kpz/RUTAS.md) incluyen ahora JP7 y JQ4. Para esta última se necesita la media previa J59, válida en unidades propias, y se excluyen J60–64. Se conserva la demostración mínima, que sólo necesita el error exponencial en la raíz quinta del logaritmo.

## 2026-12-15 · Campo visto desde la arista de área · JM1–4

- Recalculé [N205 §9](avances/auditoria_kpz/lecturas/masa_local.md). El primer refuerzo se hace inmediatamente después del último anillo real de la fila, cuando su altura supera a la de la izquierda. El segundo alcanza una fila cuyo déficit se controla en una sola muestra. La diferencia de una unidad entre dos ensayos fuerza al mismo ganador en la otra al menos en la versión aumentada. El tamaño cúbico del refuerzo respecto de la ventana física cabe con margen en la escala de la madre de N201. El dato comprende alturas relativas y déficits en sus unidades originales. En cada comparación la ley es de área, el control del exterior se integra y el mismo éxito sirve para todas las coordenadas. Añadidas cuatro filas a la [tabla](avances/auditoria_kpz/DEPENDENCIAS.md).
- Aparece una vía para agotar el soporte aritmético de la etiqueta. Para un área positiva necesariamente $(I,B)=(pq-b^2/2,b)$ con $p,q\ge1$ y $0\le b\le\min(p,q)$ enteros. Idea pendiente de escritura y revisión independiente. Transportar por JM3 el crecimiento de la pérdida de cambio de destino de J23 en una separación ordinaria borrada y forzar dos salidas por palabras en las dos últimas unidades antes del corte.

## 2026-12-15 · Del tomo I al III, pruebas en ley marcada y soporte candidato · CI1–3 y JV1–12

- [N246](avances/auditoria_kpz/lecturas/inventario_tomo_i.md) coteja 50 capítulos de III con sus originales y localiza reemplazos sin (CU) para 67 enlaces a 18 capítulos de I antes de III.102, más un enlace adicional en III.102. Revisé sus avisos sobre casos implícitos y listas crecientes. [O84](avances/auditoria_kpz/OBJECIONES.md) muestra por qué una transferencia por palabras con el presupuesto de V151 fallaría en el número de niveles de 50. Se emplea la contracción de 49.
- [N193 §8](avances/auditoria_kpz/lecturas/integral_empalme.md) admite más marcas y explicita qué se puede condicionar tras un éxito. [N196 §7](avances/auditoria_kpz/lecturas/integral_segundas.md) da un cambio de centro por Jensen y un orden fijo de momentos suficiente para la deducción final. En [N211 §§7–9](avances/auditoria_kpz/lecturas/continuar.md) verifiqué la aproximación exterior en toda la recta, la cuenta de posiciones a través de dos órdenes parciales y el cobro por edad para (Unidad-sup). El costo para el perfil en norma uniforme sólo crece como el logaritmo del diámetro, aun consultando tiempos futuros con el horizonte añadido. Son mejoras fuera del núcleo. [Tabla](avances/auditoria_kpz/DEPENDENCIAS.md) a 524 filas, 1786 aristas.
- [N249](avances/auditoria_kpz/alternativas/soporte.md) intenta agotar la aritmética de las etiquetas. La segunda lectura inicial propuso tomar como salto el menor de los dos factores. Implementado, a la espera de la revisión completa. El [frente crítico](avances/auditoria_kpz/alternativas/critica_colas.md) tiene otra propuesta independiente para D07.

## 2026-12-15 · Soporte exacto de la etiqueta y variantes de identificación · JM5–10 y LB1–10

- [N249](avances/auditoria_kpz/alternativas/soporte.md) y la [lectura adversarial N250](avances/auditoria_kpz/lecturas/soporte.md) cierran (Soporte) y (Cuota). Bajo la ley de área y en el límite las parejas posibles son exactamente $(pq-b^2/2,b)$ con $p,q$ enteros positivos y $b$ entero de cero a su mínimo. El costo en el exponente de la cota inferior uniforme en tamaño y local en precio es $C_\varepsilon[(p+q)\log(2+p+q)+\min(p,q)^{2+\varepsilon}]$. Se necesita la construcción en las dos últimas unidades **después** de transferir la preparación. Verifiqué a su vez N250 §5 con tres grupos de M marcas en dos ventanas, $M=\lceil T\log^3 n\rceil$, y con el error de interpolación también en la ley sesgada. El entorno admite $\gamma<\theta/3$ y se separa de todo el perfil sobre un compacto.
- [N215](avances/auditoria_kpz/lecturas/adjunto_sin_hipotesis.md), [N203](avances/auditoria_kpz/lecturas/integral_barreras.md). Tras la nueva revisión se registran la media por inclinaciones y aditividad, una sola barrera trasladada con error $O(d^\gamma)$ para $1<\gamma<4/3$, el método a una longitud, las entradas semicontinuas y las variantes de mezcla. En (14) de N215 sólo se controla la aceptación tras integrar el nivel inicial. Para las listas de tamaño $O(D^{34})$ en las escalas indicadas se conserva $O(d^{31/30})$ por losa. [O85](avances/auditoria_kpz/OBJECIONES.md) exige la uniformidad en tiempos grandes en LB1. Nada de esto se presupone en la prueba mínima.
- [Dependencias](avances/auditoria_kpz/DEPENDENCIAS.md) a 540 filas, 1837 aristas, sin reaperturas.

## 2026-12-15 · La última fila alcanzable y el precio de la frontera · DF1–8

- [N251](avances/auditoria_kpz/alternativas/critica_colas.md) y [segunda lectura N253](avances/auditoria_kpz/lecturas/frente.md). Verifiqué las celdas de prolongación, el orden de elección de las escalas, el recorte de los finales y los récords. El máximo premio con desplazamiento igual al alcance de Poisson, en cualquiera de las dos orientaciones, tiene velocidad $\beta=G(1-)=1+\mathbb E U_0^-$. La entrada desde gradientes infinitos da el mismo límite $U$ que los equilibrios crecientes. En particular $r_*=\mathbb E U_0$ en sentido extendido. Para $m=t+x\sqrt t+o(\sqrt t)$ la ley de $H^+/t$ converge a la de $\beta\mathbf1_{\{Z\ge x\}}$, con $Z$ normal estándar. La masa en cero corresponde a la convención sobre el fallo de acceso.
- (Potencia-frente) es condicional a $r_*<\infty$. Rehice la mejora de N253 §§5–6 por el sufijo de tres filas y la comparación finita para todo $z<r_*$. Ni el cálculo con masas finitas ni los criterios sin evaluar resuelven DF8. La analogía con agregación orientada de [Rajesh y Krishnamurthy, §II](https://arxiv.org/pdf/cond-mat/0206100#page=3) no da una prueba. En particular el paso a la doble suma de su (15) exigiría controlar el borde lejano, además del cambio en la dinámica.
- [N255](avances/auditoria_kpz/alternativas/pulso.md), candidata en segunda lectura. Para la pared que transfiere y olvida a tasa $\alpha<1$ la masa media de una inserción que desaparece en los descartes es $(G(\alpha)-\alpha\beta)/(1-\alpha)$ desde $U$. Para $\mu_s$ interior la supervivencia tiene umbral en $v'(s)$ y masa media residual de orden cuadrático por la izquierda. El [grafo](avances/auditoria_kpz/DEPENDENCIAS.md) a 548 filas conserva separadas estas aplicaciones y la prueba de la dirección interior.

## 2026-12-15 · Extinción crítica del pulso y localización del rival · DP1–7

- [N255](avances/auditoria_kpz/alternativas/pulso.md) y [N257](avances/auditoria_kpz/lecturas/pulso.md). La respuesta por descarte queda verificada para $0<\alpha<1$. Si el semieje parte de $\mu_s$, el pulso $P=1+\xi_0^+$ tomado de la misma configuración se extingue casi seguramente en tiempo finito cuando $v'(s)\le\alpha$. Por debajo de ese umbral la media de la masa superviviente es $[v(s)-\alpha s-G(\alpha)]/(1-\alpha)$, con equivalente cuadrático local en $s$. El apagado para la igualdad de velocidades precede a (CU). Rehice el telescopio y controlé la compensación sin momento positivo de $U$.
- Verifiqué las propuestas de N257 §§5–9. Las ventajas $B_j$ de cada fila inicial tienen límites enteros integrables, con $B_j/j\to r(\alpha)$ casi seguramente para $\alpha<1$. Para el equilibrio con $c_s>\alpha$ hay confinamiento de todos los orígenes con pérdida acotada a un prefijo aleatorio para todos los tiempos. Para $c_s\le\alpha$ salen de todo prefijo. A tasa uno se mantiene $\mathbb E B_1=\beta-2$ y el piso de pendiente. [N256](avances/auditoria_kpz/alternativas/tasa_uno.md), en segunda lectura, ataca esa tasa por energía de dos martingalas y ley de grandes números espacial.
- Las [dos](avances/auditoria_kpz/alternativas/sonda_pulso.c) [sondas](avances/auditoria_kpz/alternativas/sonda_atras.c) se compilaron para explorar dónde buscar una estimación. El anillo, el tiempo de preparación y la ventana finita tras la punta pueden sesgar justamente la cola requerida. No se usa ningún dato numérico en el dictamen. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) a 555 filas y 1903 aristas.

## 2026-12-15 · La pared a tasa uno, el dual y la divergencia de la pérdida · DU1–5

- [N256](avances/auditoria_kpz/alternativas/tasa_uno.md) y [revisión N258](avances/auditoria_kpz/lecturas/tasa_uno.md). Para una entrada de equilibrio integrable de densidad determinista toda masa finita agregada a la primera coordenada se extingue en tiempo finito a tasa uno. La energía media de las respuestas de altura en cada franja de ancho $O(\sqrt t)$ detrás del alcance es $o(1)$ por unidad de tiempo. Se emparejan dos martingalas desplazadas y se usa que la diferencia final promediada sobre la entrada es una suma espacial centrada. Una modificación absolutamente continua de la fila anterior extiende el pulso real a todo refuerzo.
- Verifiqué el proceso estacionario detrás de la punta en N258 §§4–8, reconstruyendo las filas mediante la última escritura. La ley vista desde una fila uniforme converge a $U$ en el extremo y las deudas convergen en media. La edad de cada fila da una cota que, junto con la prueba anterior para primer momento finito, implica **sin condición** $\beta t-\mathbb E F_t=\int_0^t(q-q_u)\,du\uparrow\infty$. No identifica la tasa ni resuelve DF8. [O86](avances/auditoria_kpz/OBJECIONES.md) registra la inferencia excluida.
- [N259](avances/auditoria_kpz/alternativas/escala_extrema.md), en segunda lectura, propone $W_t(r_*)-t v(r_*)=o_{L^p}(\sqrt t)$ si el precio extremo es finito. Usa la ley espacial por comparación de rectas, réplicas y entropía. Se mantiene en [el grafo](avances/auditoria_kpz/DEPENDENCIAS.md) la separación de las 560 implicaciones declaradas y las rutas necesarias para A09.

## 2026-12-15 · Perfiles, orígenes, corrientes y geodésicas · D01–06

- [N262](avances/auditoria_kpz/OTROS_DATOS.md) actualiza la versión [N016, copia N260](avances/auditoria_kpz/revisadas/OTROS_DATOS_v1.md). Verificados los seis corolarios en su dominio tras reconstruir A08, (CU) y (Momentos-E). Para el dato plano se cotejaron NQR v3, corolario 4.2, MQR v3 (4.15) y la transposición. D07 mantiene la condición $r_*>0$, fuera de las rutas del paisaje. [O87](avances/auditoria_kpz/OBJECIONES.md) recoge los dos alcances.
- Bajo el browniano inicial de varianza dos, $X_a$ es la diferencia de altura a tiempo uno respecto de la altura inicial en $a$, y $\mathcal Z$ el origen óptimo hacia cero. La identidad gaussiana y la independencia en dos tubos dan $\operatorname{Cov}(X_0,X_a)=2\mathbb E[(|\mathcal Z|-|a|)^+]$, con convergencia de la covarianza normalizada de OSBD. Para los caminos sólo se exige unicidad a parejas fijas de extremos.
- En paralelo, [N263](avances/auditoria_kpz/lecturas/escala_extrema.md) da revisión favorable a N259 bajo $r_*<\infty$. Se cotejan las extensiones en esa lectura y en [N261](avances/auditoria_kpz/lecturas/pulso_dos.md). Se prepara el nuevo corte de los dos consolidados y sigue una prueba de esfuerzo independiente sobre el manuscrito del núcleo.

## 2026-12-15 · Desde una franja difusiva hasta la última fila

- [N261](avances/auditoria_kpz/lecturas/pulso_dos.md) da el acoplamiento de la punta directa desde entradas arbitrarias y la convergencia local a $U$ con control exponencial de las partes negativas. Añadí la precisión [O88](avances/auditoria_kpz/OBJECIONES.md) sobre el uso de (Afín) bilateral. [N263](avances/auditoria_kpz/lecturas/escala_extrema.md) aporta la versión simultánea en precios del máximo desde la recta de [N259](avances/auditoria_kpz/alternativas/escala_extrema.md) si $r_*<\infty$ y un criterio por excursiones. Registré DP8–11 y DE1–5 en [el grafo](avances/auditoria_kpz/DEPENDENCIAS.md).
- En [N266](avances/auditoria_kpz/alternativas/fila_exacta.md), **candidata en segunda lectura**, compongo los últimos extremos de pérdida relativa permitida. El cruce los ordena. Una buena travesía de $n$ losas los obliga a tener retraso medio truncado $o(\sqrt t)$ por losa. El encuentro de las puntas en una segunda losa y una contracción simultánea de momentos darían $\|F_t-\beta t+r_*(M_t-t)\|_p=o(\sqrt t)$, donde $M_t$ es el alcance Poisson. Se trata sólo del caso de extremo finito. Aún no decide D07.
- Un lector suplementario de D01–07 no entregó un informe y se interrumpió la tarea adicional. Se mantienen las lecturas originales de II.31–32, el cálculo independiente y el contraste de las citas en N262. Continúa la lectura integral adicional de la cadena de marcas y curvatura.

## 2026-12-15 · Dictamen por teorema, ruta AC3 y edición de la prueba interior

- [N271](avances/auditoria_kpz/DICTAMEN.md) sustituye en la decisión científica a [N268](avances/auditoria_kpz/DICTAMEN_previo.md). Dictamen **interno favorable** para el paisaje y la semilla con centro exacto, en versión incondicional y también al dar sólo las secantes. No es una validación externa. [N270](avances/auditoria_kpz/REVISION_HUMANA.md) propone cinco verificaciones prioritarias con las preguntas que podrían invalidar cada tramo.
- [Rutas](avances/auditoria_kpz/RUTAS.md) verifica catorce selecciones. En AC3, dentro del propio manuscrito, se salta la duplicación y se obtiene el segundo orden de la versión de 61 usando el orden de las unidades antes de su equivalente. La versión AC2 usa otra compacidad. En este corte hay 571 implicaciones y 1983 aristas. Las tres rutas al campo y GUE A09, AC2 y AC3 usan 244, 234 y 236 filas respectivamente. Ninguna usa la expansión cúbica de la presión. La verificación informática es de las dependencias declaradas.
- [Prueba_KPZ](avances/auditoria_kpz/Prueba_KPZ.pdf) recompilada y reproducida byte a byte, SHA-256 d37bd36ccc6e2aa80934b59fb5a3075f7c91608d50901b685ccf6cdf8cdc7ec6. Son 64 fuentes, 190 páginas, 633 fórmulas, 3080 enlaces internos, 278 marcadores y ninguna advertencia de TeX. Revisé también muestras rasterizadas. [El editor](avances/auditoria_kpz/edicion/README.md) selecciona el núcleo desde las pruebas de A09 tras controlar las versiones. Se conservó la edición previa identificada por su inventario ed5e0e9c26aa… . Prosiguen la lectura integrada independiente, la revisión de N266 y la actualización de los dos consolidados.

## 2026-12-15 · Último extremo casi óptimo y respuesta de la pared · DE6–12

- [N266](avances/auditoria_kpz/alternativas/fila_exacta.md), con [revisión independiente N272](avances/auditoria_kpz/lecturas/fila_exacta.md). Bajo $r_*<\infty$ se verifica $\|F_t-\beta t+r_*(M_t-t)\|_p=o(\sqrt t)$ para cada orden finito en la orientación inversa y en la directa. La misma cancelación vale en la pared de tasa uno **condicionada** al contacto con la punta en el instante de observación. En particular $\beta t-\mathbb E F_t\uparrow\infty$ pero es $o(\sqrt t)$ cuando el precio extremo es finito. La prueba de divergencia ya era incondicional.
- Verifiqué las extensiones de N272 §§7–8. Se elige el competidor de distancia $j$ a tiempo $j^2$ en el evento en que su propia punta coincide con la de la semilla. Así los promedios espaciales detrás de la punta y $B_j/j$ convergen en primera norma a $r_*$. Para $\alpha>1$ la velocidad $G_+(\alpha)$ de la pared existe por renovación. Si $r_*<\infty$, $G_+(1+\delta)=\beta-r_*\delta+o(\delta)$ por cambio de intensidad hasta una aceptación en contacto. En el exponente de la integral se obtiene $-s(2-s)\delta^2/4+O(\delta^3)$, con $1<s<2$.
- Se mantiene la deuda de signo en DF8, ajena a la identificación del campo interior. [Dependencias](avances/auditoria_kpz/DEPENDENCIAS.md) registra 578 implicaciones, sin reaperturas por versión. Próximos controles en el borde, sin propagar las hipótesis de extremo al interior.

## 2026-12-15 · Semirrecta, transición y verificaciones de datos adicionales · D01–09

- [N276](avances/auditoria_kpz/OTROS_DATOS.md) incorpora la [lectura adversarial N274](avances/auditoria_kpz/lecturas/cierre_datos.md) del [corte N275](avances/auditoria_kpz/revisadas/OTROS_DATOS_v2.md). Se precisan el futuro independiente $0\le s<t$ y la hipótesis de integrabilidad para momentos en el dato afín. Verifiqué los dos cálculos de N274 §6 y las fórmulas de DOV v7, NQR v3, MQR v3 y QR v3 allí invocadas.
- En la transición de inclinación límite $\lambda$, el perfil a duración $d$ es Airy $2\to1$ en $a=(y-x+\lambda d/2)d^{-2/3}$ con corrección $-\min(0,a)^2$ dentro de la escala $d^{1/3}$ y corrimiento $\lambda(y-x)+\lambda^2d/4$. Si $r_TT^{1/3}\to+\infty$ en compacto interior, lo que exige $0\in I$, la semirrecta plana sobre ese rayo da marginales GOE reescaladas independientes en tiempos positivos distintos. Falla el ajuste continuo y el centro de semilla se separa. No se afirma la existencia de esa sucesión.
- [N273](avances/auditoria_kpz/alternativas/compacto_frente.md) espera contraste independiente. [Simulador de excursiones](avances/auditoria_kpz/alternativas/sonda_excursion.c) exploratorio, sin consecuencias para las demostraciones. El [grafo](avances/auditoria_kpz/DEPENDENCIAS.md) tiene 580 filas y 2007 aristas.

## 2026-12-15 · Dictamen integral N277 y corrección de banda del frente

- [Lectura integral](avances/auditoria_kpz/lecturas/manuscrito.md) concluida por lector_integral. El examen de las dos rutas es favorable para el campo y la semilla. Coinciden los 64 originales en ambos cortes de la lectura y las fuentes del manuscrito actual. Es una verificación de IA. Sigue pendiente la confrontación humana de los pasos más expuestos.
- [O89](avances/auditoria_kpz/OBJECIONES.md) precisa el argumento de localización al extender la estimación a la última fila. La trayectoria óptima a la punta rápida puede separarse de la más rápida. [N279](avances/auditoria_kpz/alternativas/compacto_frente.md) impone un segundo par de guías en cada sentido. [N278](avances/auditoria_kpz/revisadas/compacto_frente_v1.md) conserva la versión previa. Pendiente la segunda lectura. Ninguna de las dos rutas al paisaje usa el borde.
- Iniciada una impugnación adicional de las sustituciones de ambiente en 44–50. El [dictamen anterior a esta ampliación](avances/auditoria_kpz/revisadas/DICTAMEN_v2.md) se preserva para comparar.

## 2026-12-15 · Frente en ventanas simultáneas y lectura del precio a tasa uno · DE13–22

- [N279](avances/auditoria_kpz/alternativas/compacto_frente.md) y [N281](avances/auditoria_kpz/lecturas/compacto_frente.md) resuelven O89. Si $r_*<\infty$, el premio tiene error $o_{L^p}(\sqrt T)$ respecto de la tangente crítica en todas las parejas accesibles del tubo de radio $A\sqrt T$, en duraciones al menos $\ell_T$ con $\ell_T/\sqrt T\to\infty$. El contraejemplo de N281 §3 prueba optimalidad de la restricción. Las puntas rápidas y los máximos libres de una punta en la cara admiten todas las duraciones. El primer acceso conserva la misma marca del avance. Los resultados se refieren a una única muestra, incluidas selecciones posteriores.
- Verifiqué las consecuencias de N281 §§6–8. Los gradientes iniciados desde arriba, poniendo cero en los infinitos restantes, tienen media convergente a $r_*$ en sentido extendido. En el caso finito, si se parte de una excursión positiva la media del exceso de un retorno truncado en duración converge a $q-r_*/2$ y al aproximar desde tasas mayores a $q-r_*$. Hay colas explícitas y control de las derivadas de la velocidad por la derecha. No está decidido el signo. [Dictamen actualizado](avances/auditoria_kpz/DICTAMEN.md) con N277 y las aplicaciones. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 590 filas, 2037 aristas y ninguna reapertura.
- En paralelo [N282](avances/auditoria_kpz/alternativas/excursiones.md) propone una serie de Catalan para el precio, pasando por el instante anterior a la primera excursión de más de $m$ descensos y sin presuponer convergencia absoluta. En revisión independiente, fuera de los teoremas interiores. En 54–55 rehice las dos comparaciones con el piso relativo, incluida la suma de los logaritmos. No encontré una deuda nueva en ese paso.

## 2026-12-15 · Candidata a tiempo y tamaño de excursión fijos · respuesta interior

- [N284](avances/auditoria_kpz/alternativas/excursion_fija.md) propone, si $r_*<\infty$, $\|F+r_*k-v(r_*)D\|_{p\mid K=k}=o(\sqrt k)$ también al fijar $D=d$, uniformemente en $|d-k|\le C\sqrt k$. Corte a mitad de la espera central, dominación del prefijo por la ley de una excursión aún positiva e inversión de las filas y el tiempo para el sufijo. Se intenta empalmar la pared del prefijo con la punta rápida de la porción invertida. La revisión adversarial abarca N282 y N284.
- La variación de la tasa de las marcas interiores equivale exactamente a dilatar las esperas de las decisiones, con lo que el costo total medio de retirar marcas, una por vez, es $2\operatorname{Cov}(F,D\mid K=k)$. El signo se reduciría a superar $\beta k$ por un margen lineal en esos costos. Aún sin desigualdad de ese tipo. Estas candidatas no se han incluido entre las filas verificadas del dictamen.

## 2026-12-15 · Excursiones a escala fija, control de 44–55 y prueba por huecos · DX1–11

- [N285](avances/auditoria_kpz/lecturas/serie.md) confirma la [serie N282](avances/auditoria_kpz/alternativas/excursiones.md) y la [excursión fija N284](avances/auditoria_kpz/alternativas/excursion_fija.md). Revisé sus §§5–8. Sin condición de finitud del precio se verifican la concentración lineal, la identidad de respuesta en duración y el piso $c\sqrt k$ para la media sobre los dos bordes de la varianza del premio una vez fijados. Si $r_*<\infty$ hay pérdida difusiva despreciable a tiempo y tamaño fijados en la ventana, los óptimos y casi óptimos cobran $o(k)$ marcas del esqueleto en media y el precio es la diferencia límite por fila entre el costo adicional de eliminar marcas obligatorias y los cobros interiores evitables de una lista óptima. DF8 sigue abierto.
- [N287](avances/auditoria_kpz/lecturas/desafio_contactos.md) rehízo 44–55 con 45 fuentes y contraejemplos a restricciones condicionales improcedentes. Veredicto favorable en el alcance de los lemas anteriores, también para las marginales en los intentos fallidos. [Grafo](avances/auditoria_kpz/DEPENDENCIAS.md) de 601 filas, 2060 aristas y ninguna reapertura.
- [N286](avances/auditoria_kpz/alternativas/hueco_browniano.md) propone otra demostración de (Lugar) uniforme en la longitud del soporte, además de control del empaquetamiento y diámetro de los puntos cercanos al máximo, con costo de losa $O_\epsilon(d^{4/3-\epsilon})$. En segunda lectura. Se reservan las aplicaciones discretas.
- El corte publicado de la [monografía](CONSOLIDADO_DENSIDAD_FIJA/OSBD_Densidad_Fija_Completo.pdf) tiene 3138 páginas y SHA-256 1e43b7716297933985e0403f738e137df0702062fe6da531f8ffedf2324e8f56. El [resumen](CONSOLIDADO_DENSIDAD_FIJA/OSBD_Densidad_Fija_Resumen.pdf) tiene 30 y 5d250b88366b2d69e0cecfbdf473a29cda01f2c90dc6b4dbc6d0f14a0e403827. Reproducidos de modo idéntico, con 590 filas hasta DE22. Incorporar DX y la nueva vía de barreras al siguiente corte.

## 2026-12-15 · Comparación a tiempo finito, entrada y visitas

- [N288](avances/auditoria_kpz/alternativas/finito_entrada.md) y [N289](avances/auditoria_kpz/alternativas/finito_visitas.md) candidatas, en segunda lectura. La fase de malla se conserva en el equilibrio a precio $r-2u\sigma/(\tau S^{1/3})$. En coordenadas de una losa de horizonte físico $S$ y para $l$ auxiliar se proponen los errores $O_m(l^{-m})$ si $S\ge l^{a_m}$, mediante JP8, JQ1 y JQ3. El cociclo de 70 se controla a longitud finita. A la lista de incrementos interiores de cada visita se le agrega ruido uniforme independiente. Se mantienen exactos el ancla y las diferencias de nivel en los cambios de perfil. La cota de error de reconstrucción es determinista y la comparación de historiales es uniforme en las decisiones borelianas.
- La segunda lectura de N286 informa fallo favorable en las secciones ya revisadas. Pendiente contrastar sus ampliaciones. El siguiente cálculo es el costo por losa y la retirada de los recortes para el núcleo de red sin piso. No cambia el dictamen sobre la prueba cualitativa.

## 2026-12-15 · Dos traslaciones relativas y candidato para las masas de barreras a tiempo finito

- [N290](avances/auditoria_kpz/lecturas/hueco_browniano.md) confirma N286. Para las masas se pueden fijar las dos coordenadas de la primera barrera y trasladar sólo la segunda. En la suma sobre posibles rechazos se integra en el nivel $w$ antes de multiplicar por costos. El desplazamiento horizontal restante puede ser discreto. [O90](avances/auditoria_kpz/OBJECIONES.md) precisa la independencia frente a los ruidos en [N292](avances/auditoria_kpz/alternativas/finito_visitas.md).
- [N293](avances/auditoria_kpz/alternativas/finito_barreras.md), en revisión. A $\ell=d^{2/3}$, los dos desplazamientos de radio $\ell^{0.04}$ cuestan una potencia $0.08$. El rechazo por contactos opuestos cuesta $O(\ell^{1.8406})$ por losa, en masa de nivel. Los recortes incluyen los eventos sin acceso a los candidatos diagonales y los casos de tiempo exterior nulo. Con un número de losas que crece como una potencia pequeña de $T$ se obtiene la candidata (Masas) de orden $T^{-\zeta}$ en cualquier número de espigas con posiciones y alturas en módulo $\le T^\zeta$.
- Se prepara el paso a la transición singular y al campo completo. Para este último ensayo una modificación de la comparación de [Dauvergne y Zhang v3 §§3–4](https://arxiv.org/pdf/2412.13032v3#page=18), cancelando los términos lineales de un test suave con las marginales aun si fallan los acoplamientos múltiples. La caracterización cualitativa utilizada en el manuscrito no requiere estas estimaciones.

## 2026-12-15 · Reapertura de la identificación conjunta y confirmación de las masas a tiempo finito

- [O91](avances/auditoria_kpz/OBJECIONES.md). El examen del argumento interno en el [fin de §3 de DZ v3](https://arxiv.org/html/2412.13032v3) arroja un signo incorrecto, ya para una sola recta creciente, y un uso de la monotonía de las rampas de índices distintos que no se cumple. Afecta la prueba citada en L25. Se reserva transitoriamente el fallo sobre la ley conjunta del campo y usos de esa ley. [N295](avances/auditoria_kpz/revisadas/DICTAMEN_v3.md) conserva el corte de dictamen anterior. La conclusión de semilla ya se sigue de la transición desde una espiga en cualquier límite, sin L25.
- [N294](avances/auditoria_kpz/lecturas/finito_entrada.md) confirma independientemente N288, N292 y N293, incluida (Masas). No dependen de L25. [N296](avances/auditoria_kpz/lecturas/espigas_cuantitativas.md) propone tasas para la semilla y una transición completa desde listas de espigas. En revisión. El desarrollo de [IV](avances/auditoria_kpz/alternativas/finito_perfil.md) queda suspendido para dar prioridad a O91.

## 2026-12-15 · Prueba directa para reparar O91, en revisión · N297

- [N297](avances/auditoria_kpz/prueba/72_unicidad.md) deduce la ley del campo desde las transiciones de espigas sin el teorema de caracterización de DZ. Datos comunes del horizonte de [BSS, definición D.1 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=63). Dominación de la columna parabólica por [Dauvergne v4, corolario 1.3](https://arxiv.org/pdf/2302.00097v4#page=4). A losa de duración $d=\ell^{3/2}$, pegado continuo de las entradas relevantes. En caso de conflicto sólo se estima una separación junto a un máximo. Por reflexión de dos y tres brownianos la probabilidad es $O_\gamma(\ell^{0.9})$. Cancelando los términos lineales del test el costo por paso resulta $O_\gamma(\ell^{1.89})$. Se retira la última franja de longitud $\gamma$ al final.
- Las rampas pueden tener ancho uno, con pendientes positivas que crecen con el índice y la misma pendiente negativa después de cada pico. La longitud total que puede ganar toda una lista de tiempos es a lo sumo una unidad a pendiente positiva. Se penalizan tanto el primer tiempo demasiado temprano como el último demasiado tardío. No se pide separación mínima de las posiciones. Dos agentes realizan las revisiones de esta candidata.

## 2026-12-15 · Cierre de O91 por prueba directa · LU1–7 y ruta A10

- [N297](avances/auditoria_kpz/prueba/72_unicidad.md) recibió dos revisiones adversariales favorables, [N310 §8](avances/auditoria_kpz/lecturas/horizonte.md) y [segunda lectura completa](avances/auditoria_kpz/lecturas/segunda_unicidad.md). Se comprueba el intercambio aun si falla la compatibilidad con probabilidad positiva. Las dos derivadas del test bastan para cancelar el término lineal y pagar el resto. (Rampas) evita las dos líneas impugnadas del §3 de DZ. [Cierre en el dictamen](avances/auditoria_kpz/DICTAMEN.md). Se ratifican la identificación incondicional y bajo (CU) sin usar los teoremas 1.1 ni 1.3 de esa referencia. Esta conclusión no decide la caracterización de operadores en otros marcos.
- [Grafo actualizado](avances/auditoria_kpz/DEPENDENCIAS.md) de 618 implicaciones y 2113 aristas, 16 rutas controladas. A10 sólo usa la transición individual, suficiente para GUE. LF6 permite comprobar separadamente que la potencia de (Masas) no usa las leyes límite de OSBD. [Edición del núcleo](avances/auditoria_kpz/Prueba_KPZ.pdf) de 196 páginas, 65 originales y 661 fórmulas. Verificación gráfica y reproducción idéntica desde cero, SHA-256 b90beaf66a4675de7d18b16e16c65580043d61ec9241f4dc3ea11dd12af409b1. [Copia del PDF y fuentes anteriores](avances/auditoria_kpz/edicion/anteriores/d37bd36ccc6e2aa80934b59fb5a3075f7c91608d50901b685ccf6cdf8cdc7ec6.zip).
- [N309](avances/auditoria_kpz/lecturas/revisar_espigas.md) confirma las tasas de [N296](avances/auditoria_kpz/lecturas/espigas_cuantitativas.md) y propone modificar el exponente para las distribuciones finitas. Verificar y pasar a las hojas y al campo.

## 2026-12-15 · Espigas y ley de semilla a tiempo finito · corte N316

- La comparación LF6 implica las cotas de [N296](avances/auditoria_kpz/lecturas/espigas_cuantitativas.md), con [revisión N309](avances/auditoria_kpz/lecturas/revisar_espigas.md). LE6 alcanza distancia de Wasserstein de orden fijo $p$ a lo sumo $C_p/\sqrt{\log T}$ en el perfil en ventanas fijas para una entrada de hasta $c_p\log T/(\log\log T)^2$ espigas y la pérdida indicada en el dictamen para cardinalidad finita arbitraria. La comparación de ceros fallidos usa Bonferroni por niveles. La rareza del error sólo debe pagarse en la referencia, donde se conserva una comparación de energía.
- [N314](avances/auditoria_kpz/alternativas/semilla_tasa.md) comprueba y desarrolla la mejora propuesta al final de N309. La revisión independiente adicional de oponer_hueco sobre SHA f20b88b0 ratificó los dos radios de (Suplemento), las uniones de errores de JP8, el costo de la malla de entradas, la cota de densidad y el paso a momentos. Para $m,q$ fijos y posiciones y niveles iniciales acotados, error de rectángulos $C\exp(-d\sqrt{\log T})$, uniforme localmente en precio. Incluye GUE para semilla con $c=(k-1)/T$ y centro exacto $TG(c)$. (Retorno) se paga una sola vez y no lleva la inversa de la masa de la caja. 
- [Dictamen N316](avances/auditoria_kpz/DICTAMEN.md), 627 filas y 2154 aristas, 17 rutas, ninguna reapertura. Nueva ruta LE9 desde las masas sin identificar el campo de OSBD. Sincronización editorial solicitada. En curso la transición en ventanas crecientes y el [intercambio cuantitativo](avances/auditoria_kpz/lecturas/intercambio_cuantitativo.md).

## 2026-12-15 · Transición individual y prueba del intercambio a escala finita

- [N318](avances/auditoria_kpz/alternativas/finito_perfil.md) prueba (Una), desde N314 y LF6. Si $u\ge C(D^2+\log(1/\epsilon))$ y $Du^3\epsilon^{-2}\le c_0\log T$, para un dato de soporte y alturas activas en $[-D,D]$ se acoplan los perfiles en toda esa ventana hasta $\epsilon$ salvo costo $Ce^{-c_1u}$, incluyendo los fallos de acceso. No se necesita un módulo del dato de entrada. Al condicionar en un exterior independiente se integra la cota de la diferencia de medias a dato fijado.
- Verifiqué la reducción de [N317](avances/auditoria_kpz/lecturas/intercambio_cuantitativo.md) desde (CI) hasta (Hoja finita). Elevación por $2\alpha$ y diferencia de las dos medias individuales con recorte Lipschitz. El perfil pegado exige un costo de módulo por celda y no por cada paso transversal. El sumando lineal se cancela salvo error de precisión arbitraria en $l$. Para $v\to\infty$ y $T\ge\exp(\exp(v^{13}))$, cota $C/v$ contra tests acotados Lipschitz de hasta $v$ consultas de posiciones en $[-v,v]^2$. Primera respuesta favorable de la segunda lectura. Restan el cierre del informe, la revisión adicional de IV y extender la tasa a tiempos variables.
- Idea en paralelo de oponer_hueco para ganar una potencia en $T$ en la semilla. Para acotar el inverso del normalizador de Gibbs en la ventana de Airy sugerí condicionar desde una ventana doble y subir los dos extremos de la interior. Las aceptaciones de los conectores sólo aumentan al subir esos niveles. Se trabaja en el resto del argumento.

## 2026-12-15 · Extensión al campo, rampas cortas y candidata de potencia para la semilla

- [N319](avances/auditoria_kpz/alternativas/finito_campo.md) reduce la comparación en cuatro variables a (Matriz). Al paso $n^{-1}$ en tiempos y $n^{-8/3}$ en posiciones, la red de radio $2n^\delta$ requiere $O(n^{16/3+2\delta})$ parejas por hoja. Se localizan primero todas las ganadoras por los prefijos y sufijos completos, luego se recentra (Ventana) en cada parche. La composición discreta da error $O(n^{-1/3+\delta})$. Revisión de esta implicación y de N318 en curso.
- [N320](avances/auditoria_kpz/lecturas/revisar_intercambio.md) confirma N317 bajo (CI). Comprobé §7 de N320, donde se ponderan las longitudes a izquierda por el número de cambios de fila ya realizados y se concentra la pendiente negativa en la unión de intervalos cortos a derecha de los picos. Costo de energía $O_\eta(v^{5+2\eta})$ en lugar de $O(v^{11})$. La contribución de los incrementos pequeños está acotada por el Hölder ponderado allí indicado, con $2-4\beta+\epsilon<\eta\beta$.
- [N321](avances/auditoria_kpz/lecturas/mejora_semilla.md) propone una potencia para los rectángulos de una semilla, uniforme en cardinalidad finita. Controlé el techo cúbico, el cruce de los mejores caminos de entrada afín, la reflexión y el uso de gradientes a escala menor para (Futuro). En (Conectores) subir los extremos absorbe ambos factores de aceptación. Sólo se paga el costo de Stieltjes en la diferencia de masas. Queda otra revisión en curso.

## 2026-12-15 · Tasa del campo a tiempo finito · ruta LM12 y publicación N316

- [N322](avances/auditoria_kpz/lecturas/revisar_campo.md) confirma la descarga de (CI) y la reducción de [VI](avances/auditoria_kpz/alternativas/finito_campo.md). Verifiqué la mejora adicional de §7. En cada paso, al sustituir el segmento por la diagonal, se conserva el extremo contiguo al complemento más corto. El módulo del intervalo largo permite pagar el cambio en el otro extremo y obtener la banda de ancho $O(n^{-2/3+\delta})$. Se cuantizan las matrices a error esperado $e^{-n}$, y sólo se multiplican esperanzas exponenciales de costos de códigos independientes. El regreso a la matriz real se paga por las marginales.
- Por N320 §7 y N322 §7, [LM12](avances/auditoria_kpz/RUTAS.md) da tasa $C(\log\log T)^{-\theta}$ para todo $\theta<1/70$ en $W_p$ en la norma uniforme sobre cada compacto interior de cuatro variables, $1\le p<\infty$ fijo. Cubre el supremo con piso y los crudos en acceso. Grafo con 639 filas, 2191 aristas y 18 rutas, incluida esta prueba que no requiere identificar antes ninguna subsucesión de OSBD. [N323](avances/auditoria_kpz/alternativas/cuspides.md) ensaya $\theta<1/24$ usando las cúspides truncadas y el número de orígenes distintos. En revisión.
- La edición N316 incorporó la corrección de O91 al núcleo y los refinamientos LE1–9 en [3242 páginas](CONSOLIDADO_DENSIDAD_FIJA/OSBD_Densidad_Fija_Completo.pdf) y [30 páginas](CONSOLIDADO_DENSIDAD_FIJA/OSBD_Densidad_Fija_Resumen.pdf). El editor verificó compilación reproducible, enlaces, localizadores y renderizado. SHA-256 comprobadas de nuevo, prefijos 75aa8feb5b06 y 8ec5544912da. Pendiente sincronizar la ampliación posterior.

## 2026-12-15 · Potencia para los rectángulos de una semilla, y dos pruebas sobre puentes

- [N321](avances/auditoria_kpz/lecturas/mejora_semilla.md) fue comprobada por segunda lectura [N325](avances/auditoria_kpz/lecturas/revisar_potencia_semilla.md). Cota $CT^{-\rho}$, $\rho>0$, sobre las probabilidades de **todos** los rectángulos inferiores de una semilla en una ventana fija, sin pérdida en cardinalidad finita. Incluye $H^+$, acceso, interpolación y la ley GUE con $c=(k-1)/T$ y centro $TG(c)$. En dimensión fija también tasas de potencia para Wasserstein en cualquier orden fijo y momentos. El exponente es de existencia. La comparación es uniforme en precios interiores por compactos y fases deterministas. La aproximación simultánea del perfil en norma uniforme con esa potencia no se sigue de esta cota de rectángulos.
- [N324](avances/auditoria_kpz/alternativas/columna_gibbs.md) reemplaza la dominación general de la columna en la identificación por una prueba superior a centro fijo. La condición de orden sobre la segunda línea es creciente. Por [Corwin y Hammond v2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12), basta usar dos puentes libres. La oscilación se paga aparte por (104) de DOV. En revisión antes de incorporar. Ninguna refutación del corolario de densidad.
- [N327](avances/auditoria_kpz/alternativas/tres_puentes.md) da un costo $C_c m^{3j}\epsilon^j$ para $j$ acercamientos alternados con $1\le j\le3$ en tres puentes de diámetro final $\le m$ a distancia $c$ de los bordes. Hacia atrás se usan la supervivencia con Vandermonde, $y(2x+y)$ y $x$, con factores correctores acotados para las derivas. Es una ruta para revisar la dependencia de [N326](avances/auditoria_kpz/lecturas/separacion_airy.md) de la cota de tres geodésicas de ASV. La aplicación y el intercambio de N326 siguen en evaluación.

## 2026-12-15 · Tres geodésicas, aceptación de Gibbs y cota de las cúspides

- [N328](avances/auditoria_kpz/lecturas/disjuntas.md) reconstruye la estimación de tres geodésicas de [ASV §6](https://arxiv.org/pdf/2611.18360v1#page=27) con costo $C v^3h^{3/2}\log^{20}(e/h)$ y reparaciones para la cobertura de ventanas y el promedio del inverso de aceptación. Para las dos variaciones estrictas da además una ruta sin identificación del paisaje extendido. Los descuidos de cálculo analizados en §8 no refutan el corolario 1.3 sobre densidades de Wiener. Se decidió sustituir ese insumo por N324, aprobada junto a N327 por [N331](avances/auditoria_kpz/lecturas/puentes_gibbs.md).
- [N329](avances/auditoria_kpz/lecturas/revisar_cuspides.md) aprueba la tasa de N323 para todo $\theta<1/24$ en $(\log\log T)^{-\theta}$. LG1–8 de la semilla constan ya en el inventario. Grafo con 647 filas y 2214 aristas.
- [N330](avances/auditoria_kpz/alternativas/triple_exacto.md), en revisión independiente, obtiene una cota superior $C v^3h^{3/2}$ sin logaritmos. Se busca el último corte malo en tiempos crecientes desde $h^{3/2}$ y se multiplican el costo del desvío y el de la terna disjunta en la losa posterior independiente. En el corte bueno basta el déficit desde un origen común a tolerancia fija por $\sqrt h$, con N327 y la aceptación de N328 ponderada por el diámetro.

## 2026-12-15 · Identificación con dos puentes en el manuscrito

- [N333](avances/auditoria_kpz/prueba/72_unicidad.md) incorpora (Columna) y (Módulo-columna) de N324, con [segunda lectura N331 §3](avances/auditoria_kpz/lecturas/puentes_gibbs.md). [Bibliografía](avances/auditoria_kpz/prueba/77_bibliografia.md), [guía de revisión humana](avances/auditoria_kpz/REVISION_HUMANA.md) y [dictamen](avances/auditoria_kpz/DICTAMEN.md) actualizados, con cortes anteriores conservados. [O92](avances/auditoria_kpz/OBJECIONES.md) registra el alcance de los defectos de cálculo encontrados en el trabajo sobre densidades de Wiener. El dictamen interior sigue siendo favorable interno. Se comprobaron de nuevo LU1–7 y las rutas A09, AC2 y AC3, sin invocar los corolarios generales de caracterización y de densidad.
- En la primera composición quedó aislado el final de la demostración. Se ajustó el salto previo al recuento de las porciones crecientes. Pendiente revisar el nuevo renderizado.

## 2026-12-15 · Tres geodésicas sin pérdida y ampliación de la comparación

- [Segunda lectura N342](avances/auditoria_kpz/lecturas/revisar_triple.md) favorable para [N330](avances/auditoria_kpz/alternativas/triple_exacto.md). En el paisaje dirigido hay cota superior $Cv^3h^{3/2}$ para tres geodésicas sin encuentros en tiempos interiores entre ventanas de radios $h$ y $v\ge1$ a duración uno. No se obtuvo cota inferior del mismo orden. La prueba usa los teoremas 1.4, 1.6 y 1.7 de [Dauvergne y Zhang v5](https://arxiv.org/pdf/2102.00954v5#page=9). N342 §5 propone además una vía sin identificar la extensión que dejamos separada.
- [N341](avances/auditoria_kpz/alternativas/palabras_bruhat.md) propone $C_k(v\sqrt h)^{k(k-1)/2}$ para toda cantidad fija. Usa los polinomios de [Postnikov y Stanley](https://arxiv.org/pdf/math/0502363v1#page=10) para los acercamientos de una palabra reducida y la integral de reflexión simple para borrar letras. En revisión. También se registró [N340](avances/auditoria_kpz/lecturas/potencia_matriz.md), candidata para una tasa de potencia en matrices de tamaño fijo.
- [Prueba_KPZ.pdf](avances/auditoria_kpz/Prueba_KPZ.pdf) con 65 originales, 52 capítulos, 197 páginas, 662 fórmulas, 3187 enlaces internos y 285 marcadores. Reproducción idéntica desde cero, SHA-256 f1c470cb4d3b60404f2be0a601826f2de072d5b27ff86fb7b6dd6370936706fa. Control visual de la nueva identificación, márgenes y el índice de fórmulas.

## 2026-12-15 · Tasa para el campo por las entradas puntuales y sustituciones en dos tomos

- [N343](avances/auditoria_kpz/lecturas/revisar_separacion_airy.md) verifica [N326](avances/auditoria_kpz/lecturas/separacion_airy.md). Mi relectura incluye el signo de las dos orientaciones de DV (14.3), la independencia después de acortar el récord, los tres factores de persistencia y las dos franjas terminales. La vía LY8 da $W_p\le C(\log T)^{-\theta_p}$ para algún $\theta_p>0$ en cada compacto interior de las cuatro variables. Se verifica para todo precio determinista en un compacto, con fase determinista, también en el supremo con piso y para los crudos en acceso. Se usa el exponente de existencia. No se necesita la cifra ilustrativa de N343 §9.1.
- [N344](avances/auditoria_kpz/alternativas/liberar.md) y su revisión independiente sustituyen las leyes auxiliares de V119 y V358. Al condicionar en la ampliación se conserva el orden en los huecos y se mayoran los cocientes por los correspondientes a las envolventes. En V358 basta tomar un segundo umbral polilogarítmico mayor para absorber la pendiente de la cuerda entre puntas buenas. [Dictamen N346](avances/auditoria_kpz/DICTAMEN.md). Rutas comprobadas con 668 filas, 2260 aristas, 22 rutas. En sincronización editorial.
- A partir de N340 e ideas coincidentes con su autor, trabajar con el desarrollo de Taylor hasta grado tres alrededor de máximos en una red de paso $r_0$. Para cada monomio bastan tres índices. Suprimir las actualizaciones de las diferencias de todos los otros índices en las ventanas remuestreadas afecta al peso de grado uno sólo si hay variación. El costo esperado sería $\beta^2 r_0^{0.55}$ salvo factores en $v$.

## 2026-12-15 · Acercamientos de una palabra reducida y cota para cualquier número fijo de geodésicas

- [N341](avances/auditoria_kpz/alternativas/palabras_bruhat.md) pasó la [revisión adversarial N347](avances/auditoria_kpz/lecturas/revisar_bruhat.md). Para $k$ fijo y $D=k(k-1)/2$, la probabilidad de tener $k$ geodésicas disjuntas en tiempos interiores de una losa de duración uno entre ventanas de radios $h$ y $v\ge1$ es $\le C_k(v\sqrt h)^D$. Los centros son deterministas o independientes de la losa. También hay una cota para los acercamientos en cualquier palabra reducida de transposiciones adyacentes, incluyendo empates. La relación de trenza se demostró por diferencias divididas, sin usar la identidad errónea de potencias en la referencia. En el paso de los saltos de N341 §5, la expresión «niveles más altos posibles» se refiere al índice numérico máximo, como precisa el párrafo siguiente. La orientación es de índices decrecientes en el recorrido hacia la salida. La mejora de N347 §3 sin factor de diámetro se revisará por separado.
- Se congeló el inventario para la edición N346 con 668 filas, 2260 aristas y 22 rutas. [N344](avances/auditoria_kpz/alternativas/liberar.md) aprobada para los dos usos de los tomos V y IX. La edición siguiente agregará el resultado general de geodésicas.

## 2026-12-15 · Candidata de potencia para la ley del campo completo

- [N348](avances/auditoria_kpz/alternativas/potencia_campo.md), en revisión independiente. Para $T\ge u^a$, $k\le u$ y coordenadas de módulo $\le u$, se propone $d_{\rm BL}\le C/u$ para todos los valores de una misma hoja usando la norma máxima. Por acoplamiento de matrices a la escala $T/n$ y módulo en cartas a precio ajustado se obtendría $W_p\le C T^{-\rho}$ en el espacio de funciones continuas sobre cualquier compacto interior en las cuatro variables. El resultado que ya pasó las dos lecturas para el campo sigue siendo LY8.
- La prueba gira alrededor de un ancla $b$ de máximos en malla gruesa. El test lleva hasta cuatro derivadas y se pagan probabilidades conjuntas de rectángulos de hasta tres consultas. En las derivadas se omiten las actualizaciones del máximo corrido en cada bloque remuestreado. Las alturas reales $b_i$ para los pesos de integración y la exploración de esas tres consultas se conservan por codificación. También en grado uno se obtiene $\beta^2$ al integrar. El margen estimado antes de los prefactores es $1.5057-1.5=0.0057$. La potencia propuesta es de existencia.

## 2026-12-15 · Matrices de tamaño fijo y variantes de los puentes

- [N340](avances/auditoria_kpz/lecturas/potencia_matriz.md) pasó la [lectura adversarial N349](avances/auditoria_kpz/lecturas/revisar_matriz.md) y el cotejo adicional de esta auditoría. Para $k$ fijo la discrepancia de rectángulos inferiores entre la hoja cruda de OSBD de duración física $T$ y la de Airy es $O_k(T^{-\rho_k})$ para algún $\rho_k>0$, uniforme en niveles, listas de $k$ parejas de un compacto, precios interiores localmente y fase determinista, sin separación. El transporte en $W_p$ a tasa de potencia se afirma para las versiones reales. En [Dauvergne y Virág v4, final del teorema 14.2](https://arxiv.org/pdf/2104.08210v4#page=110), la mezcla de la curva compensada permite promediar desde los enteros negativos. En N340 §7 se recupera así el nivel de la diferencia de perfiles por el lado anterior a las ventanas. Los dos sentidos se leen en un único ensamble.
- Verifiqué además [N347 §3](avances/auditoria_kpz/lecturas/revisar_bruhat.md). Para puentes libres con orden incluido en el suceso, el prefactor del costo de una palabra reducida es uniforme en las puntas, con decaimiento gaussiano por componente si el umbral es a lo sumo uno. Para [N342 §5](avances/auditoria_kpz/lecturas/revisar_triple.md) y N347 §6 la definición de caminos en [DOV v7, p. 13](https://arxiv.org/pdf/1812.00309v7#page=13) exige orden estricto en la intersección de los intervalos abiertos. La proyección sobre las nuevas restricciones de tiempo cubre los empates. Esta vía da también la cota de varias geodésicas sin identificar el paisaje extendido.

## 2026-12-15 · Potencia para todo el campo interior y origen único

- [N348](avances/auditoria_kpz/alternativas/potencia_campo.md) superó dos revisiones independientes, [N350](avances/auditoria_kpz/lecturas/revisar_potencia_campo.md) y [N357](avances/auditoria_kpz/lecturas/impugnar_campo.md). Dictamen interno favorable bajo los insumos verificados de esta línea. Para cada $p$ finito, $p\ge1$, y cada compacto $\mathcal K$ de $s<t$ se obtiene
  $$
     W_p(\operatorname{Ley}(\widetilde A|_{\mathcal K}),\operatorname{Ley}(\mathcal L|_{\mathcal K}))
        \le C T^{-\rho}
  $$
  para algún $\rho>0$, en norma uniforme y con parámetros deterministas, fase común y precio localmente uniforme. Mismo control en el acoplamiento para el supremo de los valores con piso. En acceso simultáneo, el premio crudo coincide con el premio con piso. Es una cota de existencia. Quedan separadas la tasa de las barreras de cardinalidad arbitraria y la de las matrices a norma Lipschitz. La potencia de $1.5057$ en el resto de la hoja supera $3/2$ aun absorbiendo todos los factores de $v$ a $\epsilon$ suficientemente pequeño.
- Verifiqué la variante N350 §1. Se aplica primero la prueba con origen cero, caso en que la variación es imposible. Después de reflejar la columna futura al mismo precio se usa una rampa sobre una malla de paso $\ell^8$ y el módulo en la referencia. Así se puede omitir la comparación por N321. Las comparaciones de potencias no presuponen el límite de OSBD. Adicionalmente se impugna de nuevo la premisa (Masas) y su aplicación a §7.
- [Prueba KPZ](avances/auditoria_kpz/Prueba_KPZ.md) en recompilación por N354 y N356, que precisan el antecedente de [Groisman, Ramírez, Saglietti y Zaninovich v2](https://arxiv.org/pdf/2504.15837v2#page=3). N352 corrige sólo un espacio tipográfico de N344. CDF N346 quedó replicada byte por byte.

## 2026-12-15 · Auditoría adicional de Masas y edición N360

- [N358](avances/auditoria_kpz/lecturas/desafio_masas.md) verificó LF1–6 y su uso en N348. Revisé a mi vez sus §§5 y 6. Dos sumas a la misma escala, una entre los dos núcleos y otra entre dos referencias independientes, terminan en la misma masa con las listas invertidas. Se resta ese extremo antes de quitar las traslaciones. En LF7–8 esta prueba y la densificación de los gráficos de las restricciones eliminan el uso de (Adj) y admiten soportes acotados arbitrarios. La salida debe llevar como coordenada la fila discreta de destino. El grafo verifica 698 filas, 2335 aristas y 27 rutas. LW9 usa LF8 en lugar de LF6, con 282 filas y 888 aristas. LW11 conserva la inversión y el control de rectángulos de semilla.
- [N360](avances/auditoria_kpz/DICTAMEN.md) incorpora la tasa sobre el campo y las aplicaciones de geodésicas. [Prueba_KPZ](avances/auditoria_kpz/Prueba_KPZ.pdf) recompilada, 197 páginas y réplica idéntica. La prueba autónoma de potencia y los auxiliares probabilísticos quedan separados del núcleo.

## 2026-12-15 · Traslación de la hoja y barreras con arbitrariamente muchas consultas

- Escribí la candidata [N361](avances/auditoria_kpz/alternativas/trasladar_hoja.md). Para una hoja en un rectángulo fijo $D$ se propone
  $$
     d_{\rm TV}(\mathsf P_D,\operatorname{Ley}(\mathcal S+f(y)))
        \le C_D(\|f\|_\infty+\|f'\|_2),
  $$
  con $f$ absolutamente continua. En el transformado de última pasada se eleva un número aleatorio de curvas ordenadas, determinado por un óptimo del par extremo. Conserva su propio índice. La proposición 6.1 con la notación (32) de [DOV v7](https://arxiv.org/pdf/1812.00309v7#page=30) da la sumabilidad en el orden requerido para esa operación. Se comprueba la ley de las curvas por el teorema 7 de [O'Connell y Yor](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9) para evitar la ambigüedad de orden inicial en DOV p. 14.
- Sujeta a nueva revisión independiente, la estimación daría una potencia de convergencia para las probabilidades de rectángulos inferiores en compactos del campo, sin depender de la cantidad de consultas, ni de sus tiempos dentro del compacto. Continúo con la dependencia del costo respecto del ancho de la ventana y la posibilidad de admitir ambos tipos de barrera.

## 2026-12-15 · Traslación en una losa común y coste de las cajas grandes

- [N363](avances/auditoria_kpz/lecturas/revisar_traslacion.md) revisó [N361](avances/auditoria_kpz/alternativas/trasladar_hoja.md) de modo favorable en su alcance. Ambas son comprobaciones internas. A partir de [DOV, lema 6.2](https://arxiv.org/pdf/1812.00309v7#page=30), y del [corolario 5.3 de Dauvergne y Virág](https://arxiv.org/pdf/1812.00311v4#page=23) obtuve la candidata [N364](avances/auditoria_kpz/alternativas/trasladar_paisaje.md). Control de profundidad exponencial en $k\ge C D^3$, costo de traslación $O(D^4|\delta|)$ en la caja, suma de los costos restringidos por competidores lejanos en cajas sucesivas. Resultaría una cota lineal en variación total para desplazar el paisaje en un compacto de consultas que cruzan una losa común, incluso observando ambos exteriores.
- Consecuencias candidatas de N364 §6. La altura conserva densidad de variación acotada en media dada la forma y los exteriores. Para cualquier compacto interior y cualquier cantidad de barreras en ambos sentidos, sin requerir una losa común a todas, el costo de franja sería lineal. Por N348, OSBD en ley ordinaria con sus tres lecturas tendría error $O(T^{-p\rho_p/(p+1)})$ en rectángulos mixtos independientemente de su dimensión. He pedido una nueva impugnación.
- [N362](avances/auditoria_kpz/lecturas/leyes_exteriores.md) recibió sello. Contrasté la sustitución de la vertical elegida por el mejor valor de todas las verticales en la prueba de listas. Para cualquier soporte finito, el crecimiento medio positivo en una traslación se controla por la masa total de las respuestas. Verifico su inserción en la prueba.

## 2026-12-15 · Oscilación para listas arbitrarias y revisión del recuento de Airy

- Reconstruí la mejora de [N362 §3](avances/auditoria_kpz/lecturas/leyes_exteriores.md) en [N366](avances/auditoria_kpz/prueba/04_listas.md). Para cualquier lista de soporte viable finito, $b$ grande, $m/b$ interior y $B_1$ como allí, se obtiene
  $$
    \mathbb P\{\sup_{s\le L}|M_s|>xB_1\sqrt n\}
      \le C\exp\!\big[-d\min(x^2,x\sqrt n)\big],\qquad n=\lceil L/b\rceil,\quad L>0.
  $$
  El parámetro de la exponencial se optimiza después de los reinicios. [N368](avances/auditoria_kpz/prueba/17_contactos.md) explicita la región determinista de los sucesos exteriores. O93 recoge la verificación y se pidió una impugnación de ambas ediciones y sus usos. Los originales quedan en N365 y N367.
- La revisión de la extensión al paisaje detectó el desfase en (43) de la referencia de Airy. Para cubrirlo en O94, [N371](avances/auditoria_kpz/alternativas/trasladar_paisaje.md) usa directamente [el lema 5.2 de Dauvergne y Virág](https://arxiv.org/pdf/1812.00311v4#page=23). Hay otra vía candidata para techos en [N369](avances/auditoria_kpz/lecturas/franja_lineal.md), con control de la profundidad en un cuadrado fijo.
- Publicado el consolidado N360 de 3482 y 30 páginas. La doble compilación verificó igualdad binaria en ambos. Se guardó el corte de Prueba_KPZ de 197 páginas antes de regenerar la demostración.

## 2026-12-15 · Primera norma hasta el borde de acceso

- [N374](avances/auditoria_kpz/prueba/04_listas.md) refuerza M04 para $b>0$ y $0\le m\le b$ sin la condición de dirección interior. Si $D=\mathbb E(bj_z-zm-H^+)^+$, resulta $\mathbb E|M_b|\le 2j_z D$. La lectura independiente propuso absorber el fallo por $D$. Usé también el incremento de una unidad del ganador del máximo sin trasladar y se confirmó la constante en otra lectura. El alcance ampliado del lema no modifica la hipótesis de interior de los teoremas principales. Se conservó N366 en N373.
- [N372](avances/auditoria_kpz/lecturas/contraste_competidor.md) verifica la vía local de N369 para franjas de máximos con techos. La revisión de N371 señala que trasladar por igual todo un compacto arbitrario en variación total choca con la composición. Sobre perfiles con tres tiempos, el máximo compuesto se desplaza en dos unidades por unidad de desplazamiento de la conexión directa. Examino los desplazamientos compatibles y las diferencias mixtas para observaciones en varias losas.


## 2026-12-15 · Losa común verificada y candidata para diferencias mixtas

- [N375](avances/auditoria_kpz/lecturas/impugnar_losa_traslacion.md) dio dictamen favorable para N371 y el contraejemplo por composición. Por consiguiente en una losa común se tiene (TV del paisaje), aun observando los dos exteriores. En cualquier compacto interior se obtiene la cota lineal de (Barreras mixtas) y, por N348, el error uniforme $O(T^{-p\rho_p/(p+1)})$ para rectángulos mixtos de OSBD de dimensión arbitraria.
- [N376](avances/auditoria_kpz/lecturas/revisar_listas.md) revisó N374, N368 y sus usos sin objeción sustantiva. El manuscrito de 198 páginas recompiló desde cero con SHA-256 idéntico eaf48c063527fc839cc507d53e5af287b8a7aef631b0143354276d35ffd61d54.
- En [N377](avances/auditoria_kpz/alternativas/alturas_simultaneas.md) propongo controlar la diferencia mixta de las leyes por el producto de los desplazamientos en varias losas independientes, incluso en un suceso invariante de costo pequeño. Se pidió otra impugnación. Así se obtendría una densidad condicional conjunta acotada en media cuando el grafo de pares de tiempos es un bosque. Subdividir repetidamente cada intervalo debería dar derivadas de todos los órdenes.

## 2026-12-15 · Densidades condicionales suaves y separación por inversión de las líneas

- [N379](avances/auditoria_kpz/lecturas/revisar_alturas_simultaneas.md) y [N380](avances/auditoria_kpz/lecturas/revisar_regularidad.md) dieron dictámenes favorables a [N377](avances/auditoria_kpz/alternativas/alturas_simultaneas.md) y [N378](avances/auditoria_kpz/alternativas/regularidad_alturas.md). Para las direcciones temporales de rango completo se obtiene $\mathbb E|\phi_Y(\xi)|\le C\exp(-c|\xi|^{3/13})$ y densidad condicional de Gevrey $13/3$, en particular en cualquier bosque de tiempos. La otra derivación en N379 §6 obtiene el mismo exponente. En la ley ordinaria de OSBD, N348 da para $k$ alturas de un bosque el límite de las masas de cubos divididas por el volumen si su lado $r$ tiende a cero con $rT^{p\rho_p/(p+k)}\to\infty$. Para el piso se pide Lipschitz en la unión de lecturas continuas y discretas. Verifiqué además la medibilidad de N375 §9 en la completada para cualquier familia determinista.
- Al volver al contacto de N326 hallé una candidata para sustituir la estimación de tres geodésicas. Comencé [la prueba nueva](avances/auditoria_kpz/alternativas/dos_huecos_inversos.md). Dos aumentos de máximos corridos obligan, por [DOV v7, lema 5.3](https://arxiv.org/pdf/1812.00309v7#page=27), a dos huecos sucesivos pequeños en el ensamble invertido. El costo por los huecos con umbrales distintos se obtiene parando dos veces. Se trabaja en la uniformidad y el costo del contacto adicional.


## 2026-12-15 · Candidata para retirar la disjunción triple de la comparación

- [N381](avances/auditoria_kpz/alternativas/dos_huecos_inversos.md) propone sustituir N326 §§3–5 en (Celda-Airy). En el régimen de esa estimación, para $\alpha=q^{0.49}$ y $\delta=q^{0.24}$ se obtienen dos costos $CV^C\alpha^4\delta^{-3/2}$ y $CV^C\alpha^3\sqrt{\delta}$, además de errores rápidos. Los exponentes resultantes son $1.60$ y $1.59$. En la segunda rama la identidad de [DOV 5.3](https://arxiv.org/pdf/1812.00309v7#page=27) expresa los excesos finales como diferencias de mínimos de sumas ordenadas de huecos vecinos en las mismas curvas invertidas. El precio de los dos huecos con umbrales distintos viene de supervivencia y dos paradas. Se pidieron dos impugnaciones.
- La prueba anterior de LY4 sigue disponible y se conserva la identificación cualitativa LU1–7. Examino si la nueva representación permite sustituir la inducción con tres entradas de Airy y abreviar la identificación desde espigas.

## 2026-12-15 · Plan de una representación bilateral en una ventana finita

- Aclaré el anclaje en [N383](avances/auditoria_kpz/alternativas/dos_huecos_inversos.md). La orientación reflejada usa la punta derecha de la celda. [N384](avances/auditoria_kpz/lecturas/impugnar_huecos_inversos.md) confirmó la estimación, incluso con exponente 1.60. La tabla tiene 725 filas y 31 rutas, incluidas LV15, LV18, LV25 y LV27, con O95–96.
- Para la dependencia bilateral de N340 §7 y N348 §5, uso el vector $p$ de valores previos hasta la base y la matriz triangular $Q$ de particiones dirigidas a temperatura inversa $\beta$. Sean $D_j$ los menores en las primeras $j$ filas y últimas $j$ columnas. En $N_j$ reemplazo la primera de esas columnas por $Q e^{\beta p}$. La identidad de Jacobi debe dar $(N_j/D_j)'=-N_{j+1}D_{j-1}/D_j^2$. Al tomar logaritmos normalizados cada cociente se vuelve un máximo corrido desde la derecha.
- Las marcas en el extremo derecho dependen de menores de bandera que por Plücker positivo se recuperan de los consecutivos. Éstos son los perfiles terminales para cada subalfabeto inicial. Por [O'Connell v3, teorema 3.1 y (31)](https://arxiv.org/pdf/math/0203177v3#page=10), Poissonización y suma de Riemann en el politopo de Gelfand–Tsetlin, deberían usar sólo el nivel terminal condicionalmente a toda la trayectoria ordenada. En el límite de Airy se podrán retener los hipógrafos compactificados de las barreras y el dato de entrada en el borde.

## 2026-12-15 · Una representación bilateral en compactos y sus aplicaciones

- [N386](avances/auditoria_kpz/alternativas/bilateral_finita.md), en impugnación por dos lectores independientes. Recupera simultáneamente las diferencias respecto de cualquier origen base de una lista determinista finita. A la derecha usa el último salto en las líneas ordenadas. A la izquierda, un cociente de menores, el límite de temperatura cero y la ley del patrón terminal dada toda la evolución hasta ese punto. Al tomar el límite retiene las parejas de posición y altura de las barreras. Condicionadas las marcas, la primera línea sigue teniendo ley de puente condicionado.
- [N385](avances/auditoria_kpz/lecturas/revisar_huecos_inversos.md) también confirma N383. Sus §§6 y 7 proponen la identificación desde espigas por pegado y una prueba de la única marginal estacionaria que quedaría mediante colas brownianas. Voy a comprobar ambas propuestas y estudiar la compresión del núcleo.

## 2026-12-15 · Horizonte para una lista arbitraria de pendientes mediante colas brownianas

- [N387](avances/auditoria_kpz/alternativas/colas_horizonte.md), en impugnación independiente. La propuesta marginal N385 §7 se extiende a (Horizonte-estacionario) y (Pareja) de N333. Para dos filas $f,g$ con pendientes crecientes, $M=\sup_{u\le\cdot}(g-f)(u)$, $D=f+M$ y $C=g-M$, se tiene $L_f L_g=L_D L_C$ y se conservan por Burke las dos filas independientes reancladas, invirtiendo las derivas. La inducción intercala una fila más lenta en toda la lista y permite borrar componentes. Es la propiedad de colas de [Seppäläinen y Sorensen §§7.1–7.3](https://arxiv.org/pdf/2112.10729#page=35).
- Para $k$ filas y $a_1<\cdots<a_k$, las derivas previas son $\sqrt n+a_i n^{1/6}/2$. El máximo sobre orígenes se recorta con probabilidad de fallo $O_{k,a,y}(D^{-1})$ comparando con las mismas filas a derivas desplazadas por $\pm n^{1/6}$ contra el competidor en cero. Con [DOV 1.3](https://arxiv.org/pdf/1812.00309v7#page=4) da la invariancia buscada sin invocar unicidad o geodésicas semiinfinitas.

## 2026-12-15 · Segunda lectura bilateral y detección de otra brecha en la referencia

- [N388](avances/auditoria_kpz/lecturas/impugnar_bilateral.md) y [N389](avances/auditoria_kpz/lecturas/revisar_bilateral.md) confirman N386, incluyendo su aplicación en N340 y N348. O97 fija los saltos en el extremo inicial y la discrepancia de signo en DOV. O98 registra la inferencia inválida entre ortantes inferiores y orden estocástico, después de (18) en el lema 3.2 de [Dauvergne y Zhang v3](https://arxiv.org/html/2412.13032v3#S3). Sólo se impugna ese paso. La identificación de OSBD en el núcleo ya prescinde del resultado externo.
- Idea de reparación para el teorema de operadores 1.3. Prolongar el operador por supremo sobre listas racionales y usar la composición en ley. Para un par de entradas $h,g$, el contraste absoluto medio de dos salidas en un punto es a lo sumo la esperanza de $2K(h\vee g)-Kh-Kg$. Esta última se calcula exactamente con la referencia. En una losa corta se reemplazan todos los incrementos de entrada por los de un solo perfil, el del origen mayor. En el exterior futuro el contraste permite cargar el costo por un único contacto de N383. En el centro se aplica de nuevo el contraste donde dos entradas coinciden salvo constante. Los términos lineales de Taylor se cancelan a futuro y pasado fijados.

## 2026-12-15 · Identificación de operadores sin presuponer un núcleo de máximos

- [N391](avances/auditoria_kpz/alternativas/identificar_espigas.md) da una prueba candidata de la conclusión del teorema 1.3 de DZ v3. Para dos entradas, $a\ge0$, en un destino, la esperanza de $(|Kh-Kg|-a)^+$ es a lo sumo la correspondiente en el paisaje dirigido. Se aplica por separado a las dos orientaciones usando la entrada $h\vee(g+a)$ y monotonía. Las espigas racionales se prolongan por supremo, la independencia se extiende hasta intervalos adyacentes y la igualdad de composición resulta de orden e igualdad de leyes.
- A cada paso se compara el incremento de cada perfil con el del origen mayor. Los términos lineales se cancelan a exterior fijado. El costo del resto en los lugares donde el perfil difiere se paga aplicando el contraste en el futuro, en el centro y luego N383 para un solo contacto. La suma cuesta $O(\ell^{0.0543-(C+1)\epsilon})$ con $\epsilon$ suficientemente pequeño. Se solicitó impugnación. Esto no usa la existencia de un núcleo en el candidato ni el orden discutido en O98.
- [N390](avances/auditoria_kpz/lecturas/impugnar_colas.md) confirma N387 en los usos de 72 y 73. La continuidad de los perfiles es espacial. Una aproximación uniforme en compactos de entradas solas requiere además controlar sus colas.

## 2026-12-15 · Cierre de la caracterización de operadores y corrección del dominio

- [N393](avances/auditoria_kpz/lecturas/impugnar_espigas_dz.md) confirmó el contraste, los condicionamientos, la transferencia de (Local), la unión sobre red racional y la suma, objetando el dominio en la entrada $h(x)=x^4$ y en la entrada vacía. [N395](avances/auditoria_kpz/alternativas/identificar_espigas.md) da la extensión algebraica en ambos infinitos y justifica la continuidad desde el espacio de hipógrafos. El lector de N393 verificó los cambios frente a N394. O99 resuelta.
- LX27 prueba la conclusión de [DZ v3, teorema 1.3](https://arxiv.org/html/2412.13032v3#S1) con la ley definida por su (6), sin usar su lema 3.2 ni la identificación desde la ley multitemporal de un único punto. LX29 aplica esa ruta a OSBD. El control de [rutas](avances/auditoria_kpz/RUTAS.md) da 755 filas, 2440 aristas y 35 rutas sin reaperturas, entre ellas LX6, LX21, LX27 y LX29. Actualizada la guía humana N397. [N398](avances/auditoria_kpz/lecturas/colas_lista.md) avala N387 y obtiene dos variantes independientes con truncación.

## 2026-12-15 · Influencia de una modificación y concentración con una sola poligonal

- [N400](avances/auditoria_kpz/lecturas/contraste_poligonal.md) verificó N398 II y III. La primera vía utiliza los dos huecos de N383 con el incremento truncado de un único origen. En la segunda bastan horizonte finito, dos máximos y una única poligonal común. Para pendientes $2N x_i$ se interpola $-N u^2$ en las abscisas y en $0,\pm N^2$, con continuación constante. El reanclaje del horizonte conmuta con la suma de esa función común. Dentro, tras normalizar el perfil en $x_i$, el resto determinista es a lo sumo $-N(u-x_i)^2$. Fuera, al sumar la parábola del paisaje aún queda descuento cuadrático. El exceso de la salida sobre la espiga es no negativo y su media se calcula por la sola ley individual, después de fijar $N$ en el intercambio.
- El [dictamen N399](avances/auditoria_kpz/DICTAMEN.md) y sus fuentes están congelados para actualizar CDF. N400 integra el próximo corte.

## 2026-12-15 · Cortes escalares tras O98 y un intento de llevar el contacto hasta el exponente dos

- [N401](avances/auditoria_kpz/lecturas/dz_ortantes.md) confirma el fallo de inferencia en el lema 3.2 de DZ v3. Para repararlo basta por losa y destino la saturación de una media compuesta desde un origen anterior o una sola corriente media en equilibrio. Para OSBD la composición y la ley individual de las transiciones ya están verificadas. No se sabe deducir el dato escalar bajo las solas condiciones de su teorema 1.1. El contraejemplo comparativo cambia la ley al cruzar un corte y no refuta ese teorema.
- Para la estimación usada en LX13 apareció una descomposición nueva. Para $b=\theta+\sqrt q$, se busca $CV^C b^4+e_V$ a tolerancia $\theta$. En cada escala diádica $\delta\ge b^2$ clasificar por el último aumento de $F_2$ en $[z-2\delta,z-\delta]$. En $u=z-\delta$ los excesos finales primero y segundo cuestan $CV^C\delta$ por los huecos inversos. Las dos ramas exteriores del contacto con altura $CV^C\sqrt\delta$ cuestan otro factor $\delta$, por asociación en la curva primera. Entre $u$ y $z+\delta$, el orden de tres movimientos a izquierda y dos a derecha da $(b/\sqrt\delta)^4$. Si algún hueco ya es pequeño en $z$ se usan tres líneas libres en una ventana grande, el costo del hueco en el centro y la supervivencia a ambos lados.

## 2026-12-15 · Prueba de dos parámetros para separación con contacto, en revisión

- [N402](avances/auditoria_kpz/alternativas/contacto_cuarto.md) da el candidato $C K^c\sqrt q(\theta+\sqrt q)^3$ sin error aditivo, $K=(1+\log(1/q))$ por un factor geométrico. El determinante de reflexión con distancias iniciales distintas preserva $\sqrt q$ incluso con $\theta$ mucho mayor. Se libera la columna al comienzo. En escalas intermedias con dos huecos grandes se remuestrea en el centro y luego se vuelve a desintegrar la ley original en el exterior. Con un hueco pequeño se paga su densidad dados los incrementos y su supervivencia a dos lados. Se solicitaron dos revisiones independientes. No se sustituye todavía la cadena anterior.
- CDF publicado a N399, 3564 y 30 páginas, con 35 rutas y 1058 localizadores cotejados. En marcha la reproducción final.

## 2026-12-15 · Dos vías para invertir la orientación del contacto

- El paisaje espacialmente reflejado satisface (Par), (Est) y (Tubos) por cambio de variables. La comparación L24 y la identificación LX27 sólo precisan LX13 en la orientación del origen menor. Así pueden implicar la reflexión sin usarla. Para la ruta de potencia que evita L24 preferimos el cálculo determinista en última pasada browniana. Con $j-1$ partidas en cero y una a la izquierda, la inversión de filas y tiempo da $j-1$ llegadas en $t$ y una en $t-a$. Las tres alturas de (Lectura inversa) de N386 se leen por mínimos ordenados de los huecos del ensamble invertido en el segmento nuevo. Se desarrolla la prueba en las dos orientaciones.
- La edición a N399 se reprodujo byte por byte en sus dos volúmenes.

## 2026-12-15 · Inversión en una única sección y primera lectura del cuarto orden

- [N403](avances/auditoria_kpz/alternativas/dos_sentidos.md) contiene dos vías. Una usa L24 y LX27 para la reflexión del campo. La otra usa caminos con una partida desplazada a cualquier lado, y la comparación de los tiempos de salto. Se calcula $Y_j^a(t)=W_1^*(t-a)-B_{j-1}^a(t)$ con mínimos ordenados en los dos intervalos adyacentes del mismo ensamble. Esto permite sustituir la simetría espacial en la ruta de potencia sin pasar por L24. Para acotar las oscilaciones de los máximos de índices fijos basta comparar las listas mixtas con las dos constantes. Revisión independiente solicitada.
- [N404](avances/auditoria_kpz/lecturas/impugnar_cuarto.md) favorable a N402, sugiere hacer explícito que se revelan sólo las líneas ordenadas en los remuestreos, manteniendo ocultos los máximos que leen interiores. Resta la segunda revisión.

## 2026-12-15 · Cuarto orden verificado y precisión de las variables observadas

- [N404](avances/auditoria_kpz/lecturas/impugnar_cuarto.md) y [N405](avances/auditoria_kpz/lecturas/revisar_cuarto.md) verifican independientemente N402 y la aplicación a N395. Ambos solicitaron precisar la información dada. [N407](avances/auditoria_kpz/alternativas/contacto_cuarto.md) incorpora esa precisión en §§3.3 y 6.2, conservando [N406](avances/auditoria_kpz/revisadas/contacto_cuarto_v1.md). Sólo se revelan las líneas ordenadas fuera de los interiores omitidos y los incrementos exteriores prescritos de la columna libre. La nueva cota verificada es $CK^c\sqrt q(\theta+\sqrt q)^3$ en §1, sin separación mínima entre los orígenes. Con $\theta=O(q^{0.49})$ se obtiene $1.97$ y el margen en la suma de N395 llega a $0.4305$ antes de perder una potencia pequeña del parámetro exterior. N405 cuantifica $c$ y propone otra selección logarítmica de escalas, pendiente de cotejo como refinamiento.

## 2026-12-15 · Integrar una franja sin enumerar las listas

- [N408](avances/auditoria_kpz/alternativas/franja_niveles.md) propone que el costo del paso interior de N348 es $Cv^C\ell^{1.94}+e$. El caso de variación cuesta $Cv^C\beta^3/\sqrt{r_0}+e$. Los términos de grado uno no requieren cambiar la prueba de salida, sólo la derivada, que pierde $Cv^C\sqrt{r_0}$. Para grado mayor o igual a dos, un cambio en el producto obliga a que algún $a_i$ esté en la franja de ese ancho por debajo de la altura verdadera $X_i(P)$. Es independiente de los niveles en el sentido de que se calcula antes de tomarlos como variables de integración. Se cancela la raíz al multiplicar ambos factores. Queda $\beta^4$, del mismo tamaño que el resto de Taylor. Revisión solicitada también para N405 §7.2. No se convierte el margen $0.44$ en un exponente en $T$.
- En paralelo se encomendó el contraste de N401. La brecha O98 está fuera de las cadenas de identificación que se usan en OSBD.

## Formato sugerido para la próxima entrada

Fecha y tema. Resultado con sus hipótesis. Nota, sección o rótulo y archivo nuevo. Paso revisado que sobrevivió o falló. Obstáculo preciso. Próxima pregunta.
