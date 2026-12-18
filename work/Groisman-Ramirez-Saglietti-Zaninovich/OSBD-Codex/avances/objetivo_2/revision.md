# Revisión adversarial e intentos descartados

## 1. Piso de varianza y consecuencias · 13 de diciembre de 2026

1. Se revisó [la propuesta](../../OSBD_2_varianza.md) contrastando la orientación de los saltos, los costos de inserción, el término en el extremo inicial y el valor terminal. Se comprobó $P_0=-f_0^2/2+f_m/2$. Para la suma mixta se contrastó también el caso $n=1$. Se verificaron la primitiva con redondeo de la característica, el costo en segunda norma de la compensación, la integrabilidad del producto predecible y las tres potencias $19/22,75/77,75/77$. Una primera revisión adversarial independiente de la propuesta dio dictamen favorable. Aportó la segunda comprobación por el potencial lineal, la comprobación por la pareja vecina y la mejora al pagar el borde en esperanza.
2. Una segunda lectura independiente de [varianza](varianza.md) y [consecuencias](consecuencias.md), contra [A], [F], [G] y [Objetivo 1], corroboró el margen de separación de los tubos, la disponibilidad de pérdidas arbitrariamente pequeñas y el resto mejorado. Los exponentes antes de normalizar son $7/8$, $7/8+7\epsilon/8$ y $7/8$. En la fórmula temporal se absorbe el error $O_K(t^{-1/6})$.
3. Para (AleL), (VentL) y (RuF) se conservaron los órdenes de extracción y los dominios de uniformidad. Se precisaron en el texto el orden $Q>480$ para conectores, el predictor de la suma sin centrar, el condicionamiento y el uso de $v>1$, y la extensión independiente a tiempos negativos de los relojes de la segunda réplica si se usa el campo bilateral. Compartir también esos relojes con los generadores de la entrada invalidaría la independencia utilizada en (Restriccion). Se agregó la versión del límite superior a lo largo de cualquier sucesión prefijada. Los radios de sus agujeros bastan para excluir densidad uno aun sin control de las razones entre escalas.
4. Ninguna de estas comprobaciones requiere resolver (IB). No hay objeciones pendientes a los resultados de las dos notas. El paso de (VentL) a la pendiente central por la sola continuidad de la presión perdería una constante del mismo orden que el minorante. La positividad de las integrales de (3) tampoco implica la convergencia de sus medias.

## 2. Fórmulas de inserción para el perfil · 13 de diciembre de 2026

* Una revisión independiente comprobó [contactos](contactos.md) §§1–4. Recalculó los dos términos de Mecke con el vector base correcto, las dos orientaciones de las áreas y el saldo del indicador de inactividad. Confirmó (Medio) y (Triangulo), incluidos accesos ausentes. La verificación finita adicional de las listas sólo es un control.
* La desigualdad triangular para $B_{ab}$ sería falsa. En filas $-1,0,1,2$ se pueden tener alturas $(1,0,0,2)$, por una marca en $-1$ y dos en $2$ desde una meseta que incluye la fila $-2$. Con $i=0$, $j=1$ y marcas futuras $2,1,0$ sin otras interferencias, se obtiene $(X,d)=(1,0),(1,1),(0,1)$ en los destinos $0,1,2$. Así $B_{01}=B_{12}=0$ y $B_{02}=1$. La desigualdad para la suma entera y el cálculo separado de la media de $B$ con tests son esenciales.
* La revisión independiente de §§5–8 objetó que (ExteriorArista) en [Objetivo 1] §81.4 es una comparación de masas. No permite descartar el competidor exterior con una prueba acotada cualquiera. Se rehízo el cambio de ley para la prueba del perfil en el fondo aumentado y se acotó la modificación mediante todas las adiciones de la banda determinista. La nueva potencia es $90000>86562$. El revisor comprobó la reparación y validó (PerfilPeso), (Nucleo), (Derivar), (CampoSuave) y (OrdenConvexo). Se precisó la regularidad de las funciones en (Campo) y el alcance casi en todas partes de la identidad sin suavizar.

**Obstáculo para (IB).** Las propiedades del núcleo por sí solas admiten como contraejemplo abstracto
$$
 X(t)=\sqrt{v/c}\,W(t)+\sigma(U(t)-U(0)),
$$
donde $W$ es browniano bilateral, $U$ gaussiano estacionario independiente de covarianza $e^{-|t|}$ y $\sigma>0$. El variograma es $V(t)=(v/c)|t|+2\sigma^2(1-e^{-|t|})$ y $\mathcal K(x,y)=c V'(|y-x|)/2=v/2+c\sigma^2e^{-|y-x|}$ satisface ambas desigualdades. En la integración por partes gaussiana para (CampoSuave) la covarianza de $Q_\delta'(x_i)$ con $Q_\delta(x_j)$ es $A_\delta(x_i,x_j)/c$ más un término independiente de $j$, que se anula por invariancia de la prueba. (Derivar) se sigue igualmente por la derivada de la covarianza. No se afirma que este ejemplo sea estacionario para la dinámica de OSBD.


## 3. Tres centros y presión central · 13 de diciembre de 2026

* Dictamen favorable independiente para [máximos](maximos.md). Se recalculó la derivada de $p_x V_x w_x(s)$ para cuadraturas con posibles posiciones repetidas y se confirmó el factor $1/3$ del promedio cíclico. El determinante sólo se necesita cuando las ventanas extremas son disjuntas. La convergencia de las cuadraturas usa $\delta>0$ fijo. Primero se hace $\delta\downarrow0$, después $\alpha\to\infty$. Se puede usar $C'=150$ al contar las celdas unitarias.
* Una segunda revisión independiente confirmó [presión](presion.md) §§1–4, con los insumos (OrdenConvexo) y (Pocos). Se comprobaron (Celda) en celdas a diferencia fija antes de tomar el límite, (Reflejar) para el máximo de destinos vecinos, asociación en las ventanas elegidas por el perfil independiente, (Mix) en la malla y las dos orientaciones de la dualidad de [A]. Se precisó que divergen las brechas de borde y que se anulan los excesos. La ley de $X$ no se ha supuesto simétrica.
* Como prolongación se propuso una concatenación de los éxitos de desplazamiento libre de cada losa con una conexión larga en la dirección exacta. Se desarrolló en [presión](presion.md) §5. La falta de acceso se descuenta aparte y los momentos se calculan con $H^+$.


## 4. Puentes, anticoncentración y candidatos · 13 de diciembre de 2026

* Una revisión independiente confirmó [presión](presion.md) §5 y [anticoncentración](anticoncentracion.md) §§1–4. Se explicitaron el caso vertical en (Reflejar) al mayorizar destinos libres y la igualdad discreta en el umbral de déficit. La mejora del revisor para $\gamma=1/2$ se incorporó en §8 usando (ModuloCamino) con umbral lineal en el radio. Una revisión nueva de esa versión confirmó la suma sobre coronas y la elección de un paso distinto del testigo de salida.
* Otra revisión independiente validó (ModuloCamino), (Varios) y las consecuencias de §§5–7. La unión de itinerarios usa una penalización conservada al pasar a partes positivas. Dentro de una franja se observa el premio efectivo del testigo, pues el máximo irrestricto entre celdas podría depender del exterior. Se precisó la lectura hacia atrás de las palabras en los fragmentos temporales cortos.
* Se hicieron dos revisiones independientes de [celdas](celdas.md), una de §§1–5, la otra del §6 y sus insumos. Se precisó el anclaje al comienzo de la losa. Anclar al tiempo final podría revelar información sobre los relojes interiores al fijar el pasado. Se verificaron los exponentes de las pruebas recientes, el primer corte con acceso, la absorción de los momentos y la suma sobre celdas elegidas con el pasado. El resultado es en esperanza para la cuenta y en probabilidad para el diámetro.


## 5. Coalescencia exacta y paso común

* Revisión independiente favorable de [coalescencia](coalescencia.md) §§1–4. Se verificaron el déficit por compacidad, el paso de los bits al Poisson, la ordenación en los cortes y el transporte. Se precisaron el origen de (Todos) a potencia tres y el orden del momento. Para comprobar el déficit de una pareja fija también puede compararse su premio con el de un rival a distancia $R_s$ en un suceso de probabilidad al menos $1/2$ de premios normalizados acotados. La parte positiva del exceso del perfil de entrada sobre el doble de esa cota tiene esperanza uniformemente positiva por (OrdenConvexo) y compacidad.
* Revisión independiente favorable del §5. La ocurrencia disjunta se estima **sin** condicionar por los sucesos en las otras dos losas. La lista de niveles es finita y uniforme. El revisor aportó la extensión a todos los desempates exactos por mínimo y máximo que se incorporó al texto. Un sitio común para todos los caminos a pérdida $B_T$ sería una conclusión excesiva. En la zona central se puede desplazar un punto de corte una fila y optimizar de nuevo los dos tramos con pérdida $o_{\mathbb P}(B_T)$ por el módulo uniforme de [G] §§14.1–14.2 en compactos, el acceso simultáneo y (Tubo).
* Sigue sin justificarse el reemplazo de una entrada independiente por la misma entrada en la estimación de orígenes. La diferencia entre dos equilibrios a la misma pendiente puede ser constante a trozos en una ventana y seguir teniendo un incremento de tamaño $\sqrt n$ en un bloque de longitud $n$.

## 6. La palabra y los cortes interiores

* El revisor independiente de [palabra marcada](palabra_marcada.md) corroboró la transferencia por Mecke y los empates. Se explicitó el condicionamiento antes de $-N-1$ y se incorporó su refuerzo de (AjusteMarca) a todos los tamaños con $C\exp(-k\sqrt{\log L})$. Para duraciones menores que uno es crucial conservar $\min(\tau,t)$ en la integral en $u$ y usar la cadena de primeras llegadas. La posición del punto marcado después de la adición se recupera en el ambiente ordinario. Esto resuelve el obstáculo de palabras a tiempos idénticos de [predicción §10](../prediccion_bit.md) para la transferencia con la pérdida indicada.
* Un segundo dictamen independiente confirmó [estabilidad](estabilidad.md) para ambos sentidos físicos de lectura, incluida la orientación de la comparación de Harris al elegir el primer o el último destino. Se explicitó el premio efectivo para un camino que no optimiza y se agregó la cota exponencial del revisor para (SinParCercano). La prueba condicional de (Estabilidad) toma conjuntamente fijas las entradas de las dos consultas. No se obtiene una afirmación simultánea sobre todas las entradas que se puedan elegir mirando la losa.

* Revisión independiente favorable de [coronas](coronas.md). El exponente disponible en la primera suma es $29/100$. Para agrupar los testigos de (Entorno) por longitud de índice basta usar orden $7(q+1)$. Se precisaron el anclaje de la entrada, la medibilidad conjunta de las dos listas de salida y el corte auxiliar para usar el módulo en una franja que permanece de un lado del centro.

## 7. Sustitución y recuperación de franjas de cambio de destino

* Dictamen independiente favorable a [relleno](relleno.md). Se precisó la necesidad del éxito adicional para acotar también la disminución del perfil en la salida. En la comparación condicional de probabilidades ese éxito se conserva por Harris. Basta un nivel $J$ uniforme en rango, aunque pueda cambiar de una franja determinista a otra.
* Dos dictámenes independientes favorables a [cambio de destino](cambio_destino.md). Ambos detectaron que para el enunciado de (Salida) en §2 se había anunciado un radio de centros superior al justificado. Se redujo a $R/2$, suficiente para los ensayos. Se explicitó la desintegración con dos sorteos exteriores idénticos e interiores independientes y la ancla común. Se simplificó la recuperación usando el supremo de los tiempos de coincidencia, pues se comprueban las dos comparaciones durante todo el tramo hasta el destino auxiliar. La eliminación de los tramos largos de índices irregulares antes de escoger la clase espaciada evita una dependencia circular de las constantes.
* Como comprobación independiente de la idea de recuperación, se leyó [eje, 94, §§4–5](../../eje/avances/94_minoracion_de_la_perdida_por_intervalos.md), 13 de diciembre de 2026. Allí se usa una terna y la posición en el tramo para acotar la multiplicidad. La cuenta de (Listas) requiere además recuperar una época desconocida por la última coincidencia y cambiar el destino derecho al pasar al índice siguiente. No se traslada la aproximación de los saltos de fila a $\ell$ divergente.


## 8. Una marca borrada y premios de altura prescrita

* Un revisor independiente comprobó [inversa](inversa.md), incluidos el índice, el empate de la rama izquierda y las restricciones en Mecke. Se precisó el alcance de la unicidad en losa finita. Incluso $I\ge f-1/2$ allí.
* Dictamen independiente favorable a [premios locales](premios_locales.md), incluidos los condicionamientos para los núcleos, las colas de las excursiones y el orden de elección de los parámetros. Para centros de una malla y alturas en un rango fijo sólo hay una cantidad fija de opciones de eventos locales por la elección de los representantes. La unión no se hace sobre centros elegidos mirando los relojes de la propia losa.


## 9. Exterior y empalme en una caja

* Una revisión independiente de [datos exteriores](datos_exteriores.md) y sus usos en [empalme](empalme.md) confirmó la frecuencia de los datos admisibles y la separación de los precios en dos posiciones. Se detallaron la traducción a la celda canónica, los controles de los premios hasta los puertos y el orden de elección de las constantes, en particular fijar $L$ antes de aumentar $W$.
* Otra revisión de [empalme](empalme.md) confirmó la construcción bajo las dos leyes ordinarias. Se precisaron la probabilidad $p_*$ obtenida, las tolerancias de los premios y las ventanas de entrada de los dos óptimos. Se controlan todos los competidores, incluidos los que intentan cambiar de rama entre dos premios altos.
* Una tercera revisión independiente se concentró en la afirmación para la caja hija. Se excluyeron marcas frescas exactamente en el borde temporal, lo que basta en las desintegraciones de las leyes de Poisson. La sustitución por un nuevo relleno que pasa las pruebas de la hija mantiene los anclajes comunes. El intercambio de tramos vale también después de hacer las inserciones de prueba.

## 10. Comparación con las leyes sesgadas por el punto

* Dos revisiones independientes favorables de [comparación](comparacion.md). Ambas objetaron la cota del alcance de las listas de Mecke de §81.4 del Objetivo 1. Una lista puede empezar arbitrariamente lejos. Se corrigió §1. Las dos configuraciones tienen exactamente la misma lista, por lo que basta controlar el soporte de las adiciones al fondo. La absorción en (Masa) usa la probabilidad marcada del mismo suceso en el mayorante para la unión ordinaria.
* Se verificó (FalloHija) con pruebas reforzadas que sólo usan relojes dentro de la caja madre. Se quitó una condición opcional sobre la ubicación de una separación tras el relleno. Por (Borrar), la medida obtenida en el éxito ordinario sobre los datos hijos está dominada en cada marginal por $2m_i\Pi_i$. Se usan nuevos rellenos para comparar las integrales de la etiqueta. No se supone que el interior condicionado en el éxito tenga distribución ordinaria.
* La decisión de la longitud de cada paso precede a la observación del éxito. La martingala para cada test del dato final justifica completar la lista y aplicar las cotas de frecuencia también en saltos adaptativos. Se comprobó la aproximación del test por omisión de una losa y el paso de (UnidadTest) a (Factorizar).

## 11. Varianza asintótica e identificación por funciones características

* Dictamen adversarial independiente favorable a [browniano](browniano.md), incluidos los signos de (DosCaminos), el cálculo de (UnidadTest), los extremos remotos a lista fija, (VarEntera), la sumación diádica, el paso del núcleo a las distribuciones y la uniformidad local. En cada región de orden la constante de integración se fija por continuidad en el origen común. No se evalúa una densidad espacial definida casi por doquier en un punto prefijado.
* Basta la versión (1) de [varianza](varianza.md) en vez de (VarEntera). En (Reemplazo) de [contactos §7](contactos.md) con $l\asymp n$, las cotas (5)–(7) dan $O_\delta(n^{4/11}+n^{9/22})=o(\sqrt n)$. Esta observación permite acortar las dependencias de la identificación.

## 12. Prueba cuantitativa

* Una segunda revisión independiente confirmó [tasa](tasa.md). Se verificó la extensión de (UnidadTest) sumando las constantes parciales y de (TestExterior) al radio $d^2$, la dependencia polinómica en $m$, el signo en (Grupo), los pasos en que las ventanas se solapan y la aproximación de los tests continuos. Con la malla elegida $D_G=O_{A,p}(L^{27p+30})$, de modo que basta usar (NormalLista) con exponente $28p+31$.
* Como simplificación de §2 basta usar (5)–(7) de [varianza](varianza.md). El costo de transporte es entonces $O_K(D_G(\sqrt n\, l^{-7/11}+l^{-1/11}+n^{-1/2}l^{-7/11}))$, que con $l=\lfloor n^{9/10}\rfloor$ es $O_K(D_G n^{-4/55})$.

## 13. Regularidad de la forma

* Dictamen independiente favorable a [curvatura](curvatura.md) bajo (CU). Se verificaron el centrado en (Media), la elección del signo en la envolvente afín y el paso exacto a radio uno y tamaño $nL$. El recorte vertical mantiene la función finita incluso sin acceso. La diferenciación de la densidad de deriva da el costo $C_K L^{5/2}$ bajo la propia ley trasladada, sin pérdida exponencial. En (DosPasos) se compara con una misma función y se toma $a>p+1$ para obtener orden $p$ tras sumar. No se usan las conclusiones sobre la presión.

## 14. De las pendientes móviles a la presión puntual

* Un dictamen adversarial independiente sobre [E, §10](../../notas/E/OSBD_limite_singular.md) y [A, §§2 y 11.3](../../notas/A/OSBD_integrabilidad_bulk.md) confirmó (Prom), (CLP), la minimización y el orden de los límites de §10.7. En nuestra aplicación se puede usar (VenB) directamente en las pendientes vecinas, cada vez en la ley propia de equilibrio. Se incorporaron esa simplificación, el control del redondeo en (Pendiente) y la formulación (SinTaylor). El desarrollo en un punto sin insumo adicional sólo daría (CLP) en ese punto.
* Un segundo dictamen independiente favorable a [coeficiente](coeficiente.md) verificó la aplicación con (Curvatura), (CS), (BE), (UC), (IB) y pendientes móviles, incluidos los signos de (Mov) y la absorción de los bloques lejanos. Se distinguió la cota de $\theta$ de la requerida para $u,w$. En (TransB) se toman primero $b\downarrow0$ y $T\to\infty$ a subdivisión fija, luego se retira el parámetro de Hölder y al final se refina la subdivisión. La minimización global usa convexidad y valores en dos bordes fijos en unidades de $b$.

## 15. Del promedio de predicciones a un sitio

* Dictamen independiente favorable a [predicción](prediccion.md), con (Mix) de [G] a la potencia crítica. Se precisaron el centrado de la entrada en (DisM), el tubo común respecto de la posición de prueba y la definición de $f_0$. Se trunca la diferencia de los tests, que sigue siendo exterior. Condicionar (Mix) en la regularidad de todos los bloques no se justificaría. La convergencia de las series en (Series) es por cada lado.

## 16. Auditoría independiente de la cadena entre notas

* Una relectura de [varianza](varianza.md) hasta [coalescencia](coalescencia.md) confirmó el uso de (PerfilPeso), (CampoSuave), (Ciclo), (Pocos) y la exclusión de (Techo) en cada límite conjunto. Se verificó que los pasos posteriores de anticoncentración y (PuntoComun) no presuponen ni (IB) ni el coeficiente exacto de las presiones.
* Una nueva lectura desde [coalescencia](coalescencia.md) hasta [datos exteriores](datos_exteriores.md), incluyendo la recuperación de [cambio de destino](cambio_destino.md), dio dictamen favorable. Se comprobaron la selección del primer destino en el cálculo de Harris, la regularidad unilateral en las coronas, las tasas $e^{-d_r\alpha^{-2/3}}$ frente a $e^{-C_J/\sqrt\alpha}$, la ordenación con prohibiciones, la enumeración y el descarte de retrasos. En la aplicación de (Estabilidad) a $t_-$ se precisó que se trata de los óptimos **elegidos**.
* Una lectura distinta desde [palabra marcada](palabra_marcada.md) hasta [comparación](comparacion.md), pasando por los premios, la inversa y el empalme, confirmó la cadena de lemas. Se verificaron la unicidad de la preimagen a fecha y longitud fijas, la cota para el primer cruce de hileras, la compatibilidad de los encuentros de los caminos con la sustitución en la hija y la exploración con datos anidados. Se agregó en [comparación §3](comparacion.md) la fórmula explícita de las probabilidades de transición.

## 17. Piso estricto

* Dictamen independiente favorable a [estricta](estricta.md), incluida la comparación a cortes deterministas, las dos tablas y el factor de la palabra. Se adoptó la simplificación de imponer directamente déficit a lo sumo uno por (Precios) en el cálculo de (GradienteEstricto) y (RecienteEstricto). Antes de intervenir el entorno hay que quitar el horizonte a separación fija. Intentar elevar el gradiente en la propia arista de separación no controla al competidor de su izquierda. Se desplazó el ensayo a la arista anterior, conservando separados los dos máximos futuros por el orden de las letras.

## 18. Cola de la semilla y covarianza de la corriente

* Una revisión independiente de [semilla](semilla.md) confirmó (FinP) y (MD) con pendientes móviles y el paso por puntos de continuidad para los límites subsecuenciales. Se explicitó el auxiliar $\tilde b$ en [F] (Pu). El costo logarítmico de elegir un bloque se calcula en función de $tb^3$. Se incorporó la recentración en pendiente exacta para $|n-cT|=O(bT)$.
* Otro dictamen independiente favorable a [corrientes](corrientes.md) confirmó (Euler), (Respuesta), (OrigenVar) y el centro de los orígenes. En el producto mixto la traslación no afecta al incremento del test. Las secantes se usan sólo cuando el recorte superior queda inactivo. Para la identidad de traslación de los orígenes se fija el desempate inferior. La cota del diámetro hace despreciable la diferencia con las demás elecciones.

## 19. La cola opuesta para la espera ordinaria

* Dictamen independiente favorable a [bloque](bloque.md), (Corto), (MasaCorta) y (ColaMasa). En (Fuera) se paga el fallo entre dos localizaciones sucesivas con una prueba del Poisson fresco. Se usa el primer éxito para la inclusión de eventos, conservando como única restricción en el pasado una discrepancia dentro de un intervalo determinista. Para (Raro) basta la media geométrica entre dos cotas condicionales. El cambio de pendiente de (RamasD) en una parte de la entrada suma una función afín al precio y una constante por destino. Se confirmó el conteo por grupos de destinos con acceso. En la otra alternativa se usa la disyunción con el prefijo compartido por los dos elegidos de la entrada restringida. Se precisó el enunciado de los momentos fuera del régimen corto.
* Una nueva lectura propia de [comparación §§2–5](comparacion.md) y de [cambio de destino §§2–5](cambio_destino.md) confirmó el papel de la lista completada, la preservación de los sufijos después de prohibir las franjas posteriores y la restitución del test del perfil. En particular, tomar productos de probabilidades dados todos los demás ensayos simultáneamente no sería válido. En (Cobro) se integran las franjas en orden decreciente usando sucesos que no miran las posteriores.

## 20. Ocupación de bloques y variación total

* Dictamen independiente favorable a [cobertura](cobertura.md) y [mezcla](mezcla.md). Al completar la lista el denominador crece a lo sumo por dos. En la absorción con $L=D^6$ los coeficientes recursivos son de órdenes $D^{-32}$, $D^{-1}$ y $D^4\epsilon^{1/p}$. El costo de oscilación grande $D^4/\theta$ no multiplica al supremo. Se explicitó que en el primer éxito se localizan todos los óptimos, y que se usa el mismo desempate inferior en los cruces. En (Copia) el margen entre orígenes dividido por $r$ es $(\kappa_K-2\gamma)\sqrt u-3$. El exterior sustituido es independiente simultáneamente de las dos leyes condicionales en cada paso del telescopio. Se puede multiplicar el promedio de los errores de los bloques por una misma excepción de ese exterior.

## 21. Equilibrio local

Dictamen independiente favorable a [equilibrio local](equilibrio_local.md). Se verificó la absorción en el recinto corto y la subordinación de los orígenes a las dos filas extremas en la parte larga. En (FalloLocal) tras dividir por $\delta_u\sqrt{m_u}$ se suma un costo $\le C_p u^{-(p-1)/32}2^{-l(p-1)/2}2^{-j(p-7)/8}$, suficiente con $p>\max(7,32q+1)$. La prueba de oscilación se puede tomar para otro par de pendientes porque sólo utiliza relojes recientes. Para el fallo largo el costo medio en las traslaciones es $\le C_q u^{3/2-q/2}\sqrt{n/R}$ con $q>3$. El centro del enunciado es determinista, la misma entrada vale para todos los destinos y se usa una sola ancla de equilibrio.

## 22. Cobros comunes cerca de la punta

Dictamen favorable bajo (CU) sobre [punta](punta.md). Para las coronas anteriores al primer índice del bloque desplazado se requiere un momento de orden mayor que $100+100b/\log 2$ al usar el parámetro exponencial $b$. Los testigos del control de entorno pueden terminar después del bloque y sólo tienen $m$ posibles comienzos. Se verificaron la uniformidad antes de fijar $\sigma$, el lado de cada comparación, el cambio de pendiente en toda la recta y la separación de lo observado por cada martingala. La revisión propuso reforzar el §5. Se incorporó el argumento con los extremos ordenados, que da simultaneidad en los dos extremos para caminos con déficit cero. Un camino inactivo con origen en el radio tiene premio $\le 2^{1/20}/20$, demasiado bajo para la cota $H_0'-11/20$ de ese paso. Para los caminos con déficit positivo se mantiene el encuentro por parejas.


## 23. Busemann y coalescencia de árboles simultáneos

Revisión favorable de [Busemann](busemann.md), con una corrección local de redacción incorporada. La ventana de radio $C_K L R$ cubre los orígenes para el subintervalo considerado, incluyendo sus dos extremos. Los extremos del compacto completo podrían distar de esa ventana en orden $T$. Se explicitó el reanclaje dentro de $W$ antes de condicionar. Se verificaron (Arboles), sus costos $O_K(BL^{-q}+BL^{3/2}/R)$ y el alcance de (Punta) para cada pendiente fija. El segundo dictamen sobre la marca común en (Punta) §5 confirmó el argumento de los extremos ordenados.


## 24. Desempates arbitrarios

Dictamen favorable sobre [empates](empates.md). Se comprobó Harris sobre el fondo de Mecke condicionado en la lista completa y el costo $\exp(C\lambda m^{1/3}-\kappa m)$ del rival cercano. Para rivales separados el campo completado en el exterior de la franja permite aplicar (Intervalo) en la dirección corregida independientemente de la máscara. El costo sumado es $O(r^{-10-2/3}w^{-1/4})=O(s^{-0.23933\ldots})$. En (CorteEmpates) el margen de desplazamiento en el corte medio es positivo. La selección y la nueva entrada son medibles antes de la losa final. Se verificaron $3s^{\zeta/2}\le (s')^\zeta$ para $s$ grande y la contracción de la cuenta. El resultado cubre todas las pendientes en ambas versiones por separado. Los encuentros comunes no exigen identidad posterior de las elecciones de predecesores.


## 25. Récords del equilibrio con deriva negativa

Dictamen favorable a [récords](records.md) con la corrección de un margen en el §2. Desde los dos extremos se obtiene $|j-i-k_l|\le r_l+n+1\le 2r_l+1$, pues el destino intermedio puede variar en $n$ sitios. El término $C\delta r_l$ y la cobertura del bloque se conservan. El factor del indicio pasado es $O(A\delta\sqrt n D^3 2^{7l/12})$. Se verificaron la torre en la prueba de premio del competidor de cola, la lectura de los dos ambientes, el orden $D,H,p_*,L,n_0$ y la absorción. La uniformidad hacia $\delta=0$ con $\rho=-\delta$ se enuncia con $0\in I$.


## 26. Cuántos bloques ven un casi récord

Dictamen favorable a [cobertura de récords](cobertura_records.md). Para el redondeo de $m_l$ puede usarse $b_l\le C D^6 2^{7l/6}$. Con la cota más holgada de la nota basta elegir $q'>p\max(24,q+6)$ para el primer costo y $q'>48p$ para el segundo. El condicionamiento se hace antes de imponer el éxito del ensayo. Se revisaron los dos confinamientos para conservar la cola completa, la desigualdad de potencias con $C_p$ independiente de $L$, las absorciones y los anchos pequeños.


## 27. Semilla y plano en la semirrecta

Dictamen favorable a [semirrecta](semirrecta.md). Se revisaron en (UltimaMarca) el sumando uno y las dos entradas del máximo, incluido el recorrido vacío y el caso sin acceso. El comparador de pendiente mayor viene desde la izquierda. En (DeslizarRecord) se usan las mismas alturas para todas las traslaciones. Para (Descenso) se elige la altura del premio antes que la duración del ensayo y se usa una continuación independiente. En (OscRecord) la oscilación a otra pendiente se cubre por pruebas sólo de los relojes recientes. Se comprobaron la monotonía en el destino, el error uniforme en (Ganancia), el piso para los momentos y la tasa $2/\chi(0)$ en (GananciaExp).


## 28. Relectura independiente del tomo I

Dictamen favorable bajo (CU) de una nueva revisión de los 26 capítulos, centrada en los capítulos 9 a 20. Se cotejaron [A] §§3 y 5, [F] §§2 y 5, [G] §§12 y 14, el Objetivo 1 §§8–9 y 80–84 y la predicción del bit §§10 y 12. La revisión comprobó la preimagen única en (Palabra), la masa mínima en (Borrar), la integración inversa en (Cobro), el orden de las constantes en (Recuperar), el margen en el primer cruce y el doble intercambio de (Coincidencia). Verificó que (ExteriorPeso) deja la lista intacta, (Porcion) preserva el exterior de la hija y que la exploración adaptativa completada al último nivel conserva cada marginal. Para (FalloHija) se aclaró en la nota el sentido de la implicación entre fallo ordinario de la hija marcada en el ambiente inicial y fallo reforzado en alguna hija del ambiente aumentado. También se revisaron el telescopio de las masas, las dos ramas del browniano, la cancelación de los términos internos en (Grupo) y las pérdidas de los huecos cortos y el suavizado.

