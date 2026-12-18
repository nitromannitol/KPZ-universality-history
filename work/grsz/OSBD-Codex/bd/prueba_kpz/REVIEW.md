# Revisión del artículo BD bilateral

## Dictamen para la primera lectura personal

Se entregaron el [artículo de 192 páginas](estable_20261215/BD_KPZ.pdf) y su [informe crítico de 32 páginas](estable_20261215/CRITICAL_REVIEW.pdf), congelados a las 17:44 de Santiago del 15 de diciembre de 2026. El examen realizado no identifica una objeción matemática abierta que afecte los teoremas A–E por la ruta escrita. Es un juicio interno, pendiente de revisión externa. No se usa [116] §5, ni se depende de la validación de otra línea de deposición. El informe identifica las consecuencias precisas de un fallo de cada etapa.

Se precisa en desarrollo el alcance de (23.1). Los tres cocientes de duración tienen un mínimo fijo positivo. La aplicación de §27.4 cumple estas hipótesis. Se completó el contraste específico de las medidas de §§32–36. **Corrección al informe estable, folio 18**. La afirmación «Puede haber $p_C=0<m_C$» es incorrecta para las medidas ya proyectadas de BD. La posibilidad sí se da con los pesos en el fondo completo. El artículo prueba los resultados con estimaciones que no requieren la implicación cualitativa $p_C=0\Rightarrow m_C=0$. Ver la [hoja de precisiones](desarrollo/Precisiones_v1.pdf), con los dos contraejemplos sobre (23.1) y la prueba de la corrección. Para el estado posterior y los folios que merece la pena releer ver [CAMBIOS.md](CAMBIOS.md). Los futuros cambios se mantienen en [desarrollo](desarrollo/).

## Historial por corte de trabajo

Las menciones a tareas pendientes en el historial siguiente corresponden a las sucesivas etapas de reconstrucción. La última entrada que trata cada punto y el registro de cambios recogen su estado posterior.

15 de diciembre de 2026, Santiago de Chile. Los dictámenes de esta carpeta son lecturas internas de borradores. El estado de cada objeción se refiere al texto y a las hipótesis indicadas. La clasificación final de los teoremas requiere una lectura integral de la versión inglesa.

## Lecturas ciegas de fuentes

Se encargaron a tres lectores sin historia compartida los fundamentos (01–05 y [128]), la respuesta y la compresibilidad ([094]–[109] con las alternativas) y la identificación y aplicaciones ([112]–[121] y fuentes). Los informes se guardan en controles/referee/. El resto de las lecturas se agrega a medida que se completa. Se mantienen los documentos previos, incluidos los referidos a construcciones que fueron reemplazadas.

## Registro de objeciones con efecto en el artículo

1. **Independencia de franjas.** Con llegadas en intervalos disjuntos y recorridos libres, dos máximos pueden utilizar las mismas marcas. 04 §2 distinguía insuficientemente los dos protocolos. La versión corregida exige confinamiento para el producto de las leyes. Para un máximo libre se prolonga una única lista elegida antes de la losa fresca. Comprobar en el texto inglés que la prueba de seguimiento usa los máximos libres sólo de uno en uno en los cálculos marginales.
2. **Identificación estacionaria.** Evitar descansar en el paso de convergencia local a confinamiento en CFS §2. Cotejar en fuentes primarias el caso de TASEP estacionario de Ferrari–Spohn con el punto fijo de Matetski–Quastel–Remenik y la fórmula variacional del paisaje. La cuestión sólo afecta al nombre y normalización de la ley estacionaria.
3. **Identificación del campo.** Queda vedado el uso de [116] §5. Reconstruir [117]–[118] verificando la cancelación de las dos primeras variaciones antes del recorte de éxitos y el uso de un entero en (864).


### Verificación de la primera corrección

En sections/04_strips.tex la estimación `eq:stripmax` usa franjas disjuntas. Tras ella se expresa la versión de un solo intervalo libre y se explicita la posible dependencia de varios intervalos. La prueba de `eq:stripcode` usa losas disjuntas en tiempo con descripción prefijada. En el coste de reserva de cada pieza se eligen antes del muestreo los ensayos disjuntos de esa pieza. `prop:terminal` extiende el rango a todos los compactos interiores sin afirmar todavía que las direcciones de un precio sean únicas.

### Lecturas adicionales

- **Escalas** revisó 08, 09, 14–17 y [091]–[093] sobre hipótesis anteriores declaradas. La cita de [089] al inicio de [091] llegaba sólo hasta el techo. En el manuscrito se usará el piso de 17 tras la ganancia positiva. Prestar atención a la separación de ese uso respecto de los resultados anteriores de compacidad en dos coordenadas.
- **Contactos** revisó 06, 07, 10–13. Las tres precisiones en controles/referee/contactos.md §8 se comprobarán en las secciones inglesas. Los ensayos finitos de ese lector son pruebas de refutación local.
- **Anillos** revisó [094]–[101] y la variante de tubos. Mantener la independencia conjunta de los datos revelados frente al interior y las dos condiciones explícitas en la elección de la región siguiente. El coste para una elección determinista no se puede reutilizar tras selección adaptativa sin prueba.

- **Curvatura** verificó [106]–[109] sobre las hipótesis microscópicas que declara. Para la existencia de las derivadas segundas se exige tasa sumable para medias de máximos. Revisar PA §8 y la comparación directa de parábolas de controles/referee/curvatura.md §§3–4. Los siete dictámenes preliminares se recibieron en esta ronda.

### Reemplazo de una región y contactos

Quedaron incorporadas las tres precisiones de contactos. La uniformidad de `lem:high` se formula con S(c,h) y el paso a la recta por cajas en la ocurrencia disjunta. En `eq:selection` se retira la selección antes de utilizar la ley de una sustitución determinista. La tabla de orientaciones de `cor:gain` al retirar la marca usa la referencia en espera y dos posibles asignaciones de grupos. Esto deja déficit cero incluso si desapareció la clase derecha. La comprobación pendiente se hará sobre el artículo, con los textos de 07, 10–13 en sus versiones inglesas.

### Registro transversal

En el artículo, el piso para la varianza de la semilla procede de `thm:predict` con `thm:repeat`. La convergencia de momentos utiliza H con piso y la independencia se pasa a partir de las lecturas en listas finitas de fechas deterministas. En la sección 20 se introdujo [152] con un control que converge conjuntamente a partir de las cotas de la sección 18. El control independiente debe cubrir la diagonal temporal, los sitios libres, las dos caras de cada salto y la relación entre la interpolación y el núcleo efectivo.

Se recibió el control ciego específico de §§18–20 en [registro_transversal.md](controles/referee/registro_transversal.md). El registro incluye el campo interpolado, el error local y el supremo con peso. Se aclararon el momento con piso, la dependencia del índice de acceso respecto del compacto, las pendientes de la interpolación y la elección diagonal del nivel de partición al aproximar una geodésica prescrita. Este último paso sólo requiere casi óptimos. La ausencia de empates a datos independientes se trata por separado en §22.

### Datos exteriores y lectura ciega del empalme

El control de §§24–31 se guarda en [puertas_ingles.md](controles/referee/puertas_ingles.md). Encontró dos remisiones en 27 y 28 a sub:replace que resolvían a una sección equivocada. Se corrigieron a sub:replacestrip de 26. El texto inglés utiliza la variante de una sola fecha y renueva sólo los radios fijos de las puertas. Para pasar de esta ley a la muestra de separación se requiere recomponer las marginales, incluso al omitir escalas, con la transición de densidad p_D/p_C. En §§34–35 se prueba esto y se acotan los fallos desde la madre, no condicionando en la elección de la hija. Verificar otra vez esta distinción en la lectura integral.

### Masas y perfiles

El [control de §§32–37](controles/referee/masas_ingles.md) incluye un recálculo de las tres velocidades y un ensayo para refutar la desigualdad finita de los índices. Comprobó la ley de muestreo, las truncaciones de las razones de masas y las pruebas conjuntas de máximos bajo los insumos previos. Se aclararon el umbral de n y la validez del certificado en Dℓ por inclusión de las descendientes aun cuando ya no contengan la separación original. Verificar también la cadena de insumos completa.

### Curvatura y soporte a datos fijos

[Lectura ciega de §§38–40](controles/referee/soporte_ingles.md) sobre sus hipótesis previas. Verificó el uso de una compactificación fija para los conectores y el descuento de las excursiones para todas las rutas con déficit acotado. Se hicieron explícitos los dos coeficientes cuadráticos en la vertical.

### Reserva sobre una caracterización y la ley de una columna

En [DZ v3, fin de §3, p. 24](https://arxiv.org/pdf/2412.13032v3#page=24), la segunda desigualdad que sigue al control de (29) tiene, para i = 1 y la función identidad, miembro izquierdo y − x₁ positivo y supremo a la derecha igual a cero. Además, cuando xⱼ < xᵢ − ε y j < i, la rampa j decrece en el intervalo a la izquierda de xᵢ. Por tanto el argumento impreso para (30) requiere revisión. Esto no es un contraejemplo al enunciado de caracterización. No se utiliza ese teorema. La igualdad de una entrada de §46 permite representar la ley de una columna por su reflejo en la referencia. Con BSS v8 (D.1), Def. D.1, Obs. D.2 y Teor. 2.1 se comparan dos ramas en esa referencia y se controla la cercanía a variación, sin comparar dos columnas a la vez. Cotejadas estas fórmulas en los originales. El paso de varias columnas requiere una prueba aparte.

### Leyes marginales y cambio de signo en el tránsito estacionario

En [CFS v3, (2.14)–(2.17), p. 8](https://arxiv.org/pdf/1611.06690v3#page=8) se tomó a = (ℓ/2)^(2/3) y x = −3Ma/2. A M fijo, la diferencia de las coordenadas es x y sus módulos son 3Ma/4 + O_P(√a). Con probabilidad que tiende a uno quedan fuera tanto del dominio central como de las dos extensiones laterales. La inclusión de (2.16) tal como se imprime requiere por tanto corrección. La conclusión de (2.9) se cita como antecedente. La identificación usada aquí se justifica por otra vía en el apéndice. Cotejé MQR v3 (2.1), (3.1), (3.3), §3.1, Teor. 3.8 y 3.13. Se usa la caracterización mediante hipógrafos con cota lineal común y convergencia uniforme local de los datos continuos. En tiempo escalado uno el signo del número de cruces es negativo y el centrado de la corriente es τ/2. En FS v3 el sentido de (1.14) da exactamente la misma función de distribución en densidad 1/2, w = 0, por (1.11), Teor. 1.2, Cor. 1.3 y Prop. A.1. La variacional se aplica a una duración por NQR v3, (4.1)–(4.2) y Cor. 4.2. La transposición se justifica tras identificar el campo a precio cero, sin suponer invariancia separada de cada intervalo temporal superpuesto. Para GOE, CQR v4, Teor. 1. Para GUE, DOV v7, Def. 8.1, Def. 10.1 y Teor. 2.3. Esas referencias son externas al modelo de deposición y la convergencia de momentos se comprueba dentro del artículo.

### Ley del campo en la versión inglesa

El control adicional [conjunta_ingles.md](controles/referee/conjunta_ingles.md) incluye la identificación de §§47–48 y sus premisas de §§41–46. El lector examinó el uso del horizonte con todos los brownianos de entrada y la posibilidad de consultas repetidas. Estos argumentos requieren aún comprobar al completo la cadena anterior en el artículo terminado.

### Entrada inicial y compactos arbitrarios

La revisión de [perfiles_ingles.md](controles/referee/perfiles_ingles.md) cubre §§49–50, [154] y los registros de §§18–22. Se aclaró la unicidad del problema límite y se escribió directamente la convergencia casi segura en el acoplamiento. El apéndice B da la justificación desde volúmenes finitos de los supremos de errores en compactos arbitrarios. En tales compactos puede fallar la aproximación desde fechas racionales por la derecha dentro del propio compacto. Se toma una unión numerable de condiciones cerradas proyectadas desde un compacto y se agota el volumen.

## Revisión de la primera versión íntegra en inglés

La copia en [historial/articulo_20261215_1216](historial/articulo_20261215_1216/) fija el manuscrito a las 12:16 de Santiago. El PDF de 180 páginas tiene SHA-256 a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1. Las lecturas con nombre integral_ en controles/referee/ corresponden a ese corte salvo indicación expresa. Se preservan la copia leída y las versiones anteriores para contrastar cambios. Este corte inicia una fase de refutación del conjunto. No supone una certificación de los teoremas.

### Control integral de los fundamentos

El [dictamen de §§1–4](controles/referee/integral_01_04.md) documenta dos extrapolaciones falsas y delimita los usos que sí se justifican. La matriz con piso puede violar la desigualdad de Monge aun con tres columnas y una sola marca. La suma de las actividades locales en los dos campos tampoco se conserva al formar su mínimo y máximo en configuraciones arbitrarias. Las demostraciones usan el núcleo sin piso y un acoplamiento conjuntamente estacionario. Se incorporaron las ampliaciones del lector sobre el conector hasta el borde, la aleatoriedad independiente de sus extremos en §2, la versión usada en cortes aleatorios, la cuenta del código y la cita de §1 en el Teorema A. El control del responsable se guarda en [relectura_articulo.md](controles/relectura_articulo.md).


### Contactos locales y facetas interiores

En el [informe de §§5–9](controles/referee/integral_05_09.md) §3.2 se obtuvo independientemente el mismo reparo señalado en la relectura de §6. Con precio cero, destinos 0 y 1, \(z=1\), antes del corte dos marcas en 0 y seis en 2, silencio en los vecinos restantes pertinentes y ninguna marca posterior en los destinos, la altura local es \((0,2,0,6,0)\). En la orientación \(e>f\) resulta \(x+e=2>\bar F=0\), aun con \(\Gamma_1=2>0\). La comparación literal de ofertas de perfiles distintos es falsa. En la versión corregida aparecen por separado las dos ofertas en el ambiente trasladado y el coste \(V\) del cambio. Las desigualdades escritas antes de recibir el dictamen coinciden con su reparación y dan \(|z-\bar X_n|\le CV\), que es todo lo que usa la prueba.

El §4.3 del informe muestra la necesidad de dos convenciones en §7. Para la palabra de donantes \(0,1,1,1,1\) puede desaparecer la última clase derecha. Se sigue trasladando desde la última izquierda. Para \(q>0\) dos marcas auxiliares pueden no bastar. Se usa el número dependiente del compacto, reservando la mejora a dos marcas para \(q\le0\). En §9 se aclara el carácter determinista de las elecciones y se explicitan en la introducción las dos ramas de las que depende el control de contactos.


### Uniformidad de las estimaciones en las escalas adaptadas

El [informe de §§14–17](controles/referee/integral_14_17.md) incluye el análisis de la proyección del conjunto de ceros y dos precisiones ya incorporadas. La cota de predicción para entradas generales es uniforme para familias con cotas de momentos comunes. Una altura adicional arbitraria en un vecino daría un contraejemplo a una constante universal para todos los perfiles. La inversión de la escala transversal en §21 se declara para \(n\) suficientemente grande. La convención de extender el radio por uno en tiempos cortos impedía inferirla para \(n=1\). El orden de varianza obtenido hasta este punto es \(B_T^2\), sin identificar todavía el exponente \(1/3\) de \(B_T\).


### Lectura de la versión íntegra, §§10–13

El control independiente [integral_10_13.md](controles/referee/integral_10_13.md) incluye tres enumeraciones de configuraciones finitas y dos atajos falsos. Renovar sólo el primero de dos intervalos si está vacío y renovar el segundo en el caso opuesto deja probabilidad $e^{-2}$ de vacío en el primero si ambos tienen media uno. Por eso se quita el selector y se suman opciones fijas. En los grupos $\{0\}$ y $\{1,6\}$ un pico de altura $M$ en 6 con silencio futuro en los destinos permite déficit ordinario $M$ con déficit desplazado nulo y gradientes locales nulos. Se conserva la extracción de tiempo y la transmisión por un reloj elegido previamente. Añadidas precisiones de medibilidad de los sobres en §12 y de umbral al incluir la igualdad en §33.


### Ajuste, caminos y anticoncentración en la versión íntegra

El [informe de §§18–22](controles/referee/integral_18_22.md) verifica el uso de incrementos del núcleo, el alcance de la ley condicional en una franja y la elección de datos en la unicidad. Se acogieron las dos precisiones. En §21 (21.1) empieza por un cuantificador existencial para $\delta_0,\lambda,\kappa,s_0$ y el inverso del radio se toma sólo por encima del umbral. En §32 se vuelve a aplicar el argumento de §21 a la entrada inclinada porque conserva los incrementos centrados, sin atribuir a esa entrada invariancia en el tiempo. El mismo informe advierte que las interpolaciones no heredan independencia exacta al tocarse los intervalos. En §19 se usan listas de valores crudos y luego continuidad del límite.


### Consultas, frecuencias y ensayos, §§23–26

El informe [integral_23_26.md](controles/referee/integral_23_26.md) examina la igualdad de Mecke con la tupla completa. En §23 la fórmula condicional de asociación está impresa desde la segunda versión. La elección de representante es medible del lado opuesto al rival sólo en la intersección con el evento de selección que se retiene. En §24 se han hecho explícitas la potencia del error y la dirección de anidación de los incrementos según la edad de las rectas. El test local de §25 clasifica a los caminos de duración completa. Los ejes se alinean al comienzo de la losa. En §26 se enuncia la coincidencia de los parámetros comunes y del primer ensayo con sus relojes al prescribir alturas finales distintas en dos muestras. El control de palabras de §23 del informe es auxiliar. La prueba de la tasa es probabilística y uniforme.


### Del flujo a una transición y fuentes primarias

El informe [transicion_ingles.md](controles/referee/transicion_ingles.md) controla la lectura local bajo inversión y el error tras integrar la altura absoluta. En §§44–45 se precisa que la primera visita negativa conserva diferencias respecto del ancla, sin su altura como observación separada, y que la decisión de seguridad para la celda siguiente usa el mismo valor observado en la celda actual. Un recorte del nivel en la columna de entrada de la presentación positiva trasladado sin cambio a la presentación negativa no daría la regla enunciada.

[Control de fuentes](controles/fuentes_externas.md) para las diecinueve claves. La marginal plana sigue directamente del giro de la hoja y la primera línea parabólica de DOV con CQR. La transposición espacial aislada y la identificación del punto fijo quedan reservadas al perfil espacial y a Baik–Rains. El preprint sobre el modelo unilateral cerca del eje se cita sólo por sus resultados públicos y la diferencia de actualización.


### Recuperación del lugar de separación, §§27–28

En [integral_27_28.md](controles/referee/integral_27_28.md) las palabras $0,1,1,0$ y $0,2,1,1,1,0,2$ refutan el uso de un mero aumento débil y el de convenciones extremas distintas. El texto exige aumento estricto de la pérdida y una misma convención. Se indicaron el intervalo del puente y los dos sitios de referencia para la estabilidad, el anclaje determinista anterior a las cajas, las etiquetas de la rejilla absoluta, la oferta exterior completa $f_j$ y el papel de las prohibiciones en la integración inversa. Para contar retardos, la elegibilidad cubre también los índices del rango extendido por encima de $bN$. La estimación es de frecuencia bajo la ley ordinaria, uniforme en datos deterministas. No presupone que la ley condicional dado el punto de separación siga siendo la ordinaria.


### Medibilidad y fórmula de una hoja

Se separó el Lema A.1 de la identificación de la ley estacionaria. Sólo usa simetría por reflexión del modelo y la convergencia de §48 para transponer la hoja de duración uno. Su aplicación en §51 y a la entrada browniana no depende de que se haya probado ya la ley de Baik–Rains. El apéndice B se lee desde §1. La cuenta en una caja finita utiliza opciones discretas y la proyección de cerrados sobre el parámetro. Ya no hay referencias mutuas entre estos apéndices y las secciones que los emplean.


### Dos exteriores, ensayos locales y sustituciones en descendientes

[Integral 29–31](controles/referee/integral_29_31.md) examina incluso los recorridos que abandonan y vuelven al área común. Se precisa la noción de llenado con tiempos distintos en toda la muestra. Se muestra la fórmula para la probabilidad condicional de falla en la muestra auxiliar. Se renueva siempre y la ley conjunta restringida al éxito tiene marginales dominadas. Los dos cortes posteriores a marcas comunes se eligen para cada par que se intercambia. La sustitución en un descendiente conserva la igualdad entre muestras de los valores relativos truncados recalculados. La marca de separación puede cambiar.

### Dos leyes de muestreo y respuesta en la versión íntegra, §§32–35

Los [informes sobre las densidades](controles/referee/integral_32_33.md) y [su comparación](controles/referee/integral_34_35.md) se refieren al primer corte. En §32 se explicitó la resta a precio fijo dentro de la esperanza, la función $b_t(x)=(x-t)^+-(x-t)\mathbf1_{t<0}$ y la tasa $C n^2 T^{-1/10}$ para la cola de la respuesta. La corrección $-r^2/2$ es necesaria aun bajo estacionariedad. En §33 se precisa que la inserción de separación se hace antes de optimizar y que el registro abarca todas las filas. Las esperas permiten descartar valores truncados aun antes de imponer el filtro auxiliar. En §35 se verifica explícitamente en el tercer corte la integración sobre $p_D>0$, con igualdad para los numeradores $p_D(G)$ y sólo cota superior para $m_D(G)$. Se aclaró el uso de testigos auxiliares constructivos en el acoplamiento. La comparación de leyes es sobre una proyección y §36 recupera el contraste con error.

El programa [ejemplos.py](herramientas/ejemplos.py) verifica por separado los signos de la primera parte y la corrección de §6. En 164.223 tablas finitas se compararon la suma de actualizaciones físicas y adjuntas, los residuos y sus cargos. La estimación con factor explícito $4(V_k-1)$ se demuestra por casos en el texto. En 16.383 ensayos de §7 hubo 7.438 encuentros y 7.376 pérdidas estrictas de una de las dos ofertas al borrar la marca. También se comprueban los dos cambios de posición, el cero del déficit y la reordenación de columnas independientes. Estos recuentos son controles de errores finitos.


### Compresibilidad y curvatura, §§36–40

[Informe del primer corte](controles/referee/integral_36_40.md). En §36 se distinguen el coste en el éxito multiplicado por la masa total y en el fallo multiplicado por el volumen. El precio sigue siendo determinista. En §37 el acoplamiento de etiquetas da $O(\log(2+\log n)/\sqrt{\log n})$ en norma media del supremo. La estimación empleada en §38 es otra, con **tasa de potencia para esperanzas de máximos con ofertas independientes**, uniforme en las ofertas. Un perfil cuya segunda derivada sea $2+\tfrac12\sin(\log\log(e/|s|))$ cerca de cero da segundas diferencias normalizadas asintóticamente cuadráticas sin segunda derivada en cero. Se explica la comparación de dos pasos a igual escala y la cancelación del factor común desconocido. En §40 se destaca que la constante del control de diámetros, después de probar que todas las puertas son activas, es independiente del número de puertas. En §48 se permite toda permutación de destinos junto a sus respectivos orígenes.


### Las premisas y la transición individual, §§41–46

[Control de las dos lecturas y el factor cúbico](controles/referee/integral_41_43.md) y [del intercambio de incrementos](controles/referee/integral_44_46.md) sobre el corte de las 13:11. Quedaron expresos el reescalamiento exacto entre campos crudos, la reconstrucción boreliana de los registros de columnas y la cota en $L^2$ para los cocientes de derivadas de la inclinación gaussiana. La lectura de una visita se formalizó como núcleo de probabilidad sobre historias con indicadores de decisión. Se exhiben las dos ventanas de niveles posibles para los recortes en §46. El coste de §45 se promedia en cuatro desplazamientos y es uniforme en barreras deterministas. Sólo se retiran los desplazamientos una vez sumado y anulado el error en el tiempo total.


### La información faltante y el horizonte, §§47–48

[Control del tercer corte](controles/referee/integral_47_48.md). Se añadió la observación de paridad de §46. Las leyes uniforme par e impar para cuatro bits, sumados a una matriz $2I_2$, dan dos leyes disjuntas de matrices estrictamente ordenadas con idénticas transiciones individuales. El ejemplo advierte que la desigualdad de Monge y el conocimiento de todas esas transiciones no bastan para concluir en un tiempo fijo sin más hipótesis. De la estructura temporal se usa la posibilidad de intercalar una hoja cada vez más breve. Las dos ramas inferiores independientes se toman antes de condicionar al éxito de la comparación. Se incluyeron en §§47–48 el cociente para orígenes no acotados, la variable que se interpola y la comparación $1.396<3/2<1.892$ de potencias. Sobre la diferencia entre dos vectores, la cancelación lineal se hace con el exterior fijo **antes** de imponer una cota a la hoja. No se usa [116] §5. Los cálculos de paridad y la penalización de rampas (459.503 combinaciones de hasta cinco coordenadas, con repeticiones) también se ensayan en herramientas/ejemplos.py.


### Geodésicas, leyes y alcance del acoplamiento, §§49–51 y A–B

[Lectura de §§49–51 y enunciados A–E](controles/referee/integral_49_51.md). La frase inicial de D admitía una lectura errónea. Se comparten relojes **dentro de cada escala**. La convergencia casi segura requiere realizar conjuntamente los experimentos de escalas distintas como en §20. Ahora se explicita en la introducción y §49. Se añadió al final de §51 un argumento más fuerte. Para la lectura plana en cero, con un mismo ambiente físico a todas las escalas, ni siquiera puede haber convergencia en probabilidad en una sucesión determinista. Reemplazar una caja fija de relojes deja diferencia normalizada tendiente a cero. El límite dependería sólo de la cola, lo que contradice su ley. También se explicitaron los supremos restringidos alejados de cero, el ancla de equilibrio cuando hay dos enteros más cercanos y la ley conjunta que especifica $Z_i$.


### Lectura independiente de las fuentes y corrección del criterio de hipógrafos

[integral_fuentes](controles/referee/integral_fuentes.md) revisó las diecinueve fuentes de la versión de las 13:11. En las referencias vivas de FPP se usaron los cortes fechados del TeX. Cotejé de nuevo MQR v3 §3.1 y BSS v8 B.1(i),(iii). La expresión de cercanía de MQR exige literalmente incluir un entorno en el otro hipógrafo, lo que falla para dos constantes iguales. En A se prueba directamente la convergencia de Hausdorff con la métrica de altura de la fuente y se indica también su criterio secuencial. La transposición de una hoja se obtiene ahora de la reflexión temporal de BSS. El razonamiento anterior a precio cero queda como comprobación independiente. Precisada la mención de SBD y la procedencia de las comparaciones de dos grupos y de la selección de un intercambio. Atribuciones clásicas LP, BK y KM con derivaciones completas en §§1, 2 y 47. El control de las hipótesis de DZ 1.3 reproduce el carácter condicional de [116] §5. Se mantiene excluido del artículo como atajo por la objeción concreta a la demostración publicada en arXiv v3. La ruta de §§47–48 es la utilizada.


### Lectura transversal de las implicaciones

El archivo [integral_logica](controles/referee/integral_logica.md) contiene el recorrido de la versión de las 13:11, tres pruebas negativas y su conclusión con alcance. La sesión del revisor se interrumpió después de guardarlo. Sus notas muestran por qué la comparabilidad de secantes de §14 sola es insuficiente. Con $v'(x)=\operatorname{sgn}(x)|x|^b$, $0<b\le2$, los intervalos contiguos tienen masas comparables y sin embargo $B=(2T)^{1/(2+b)}$ en cero. La prueba de §38 da el paso adicional, con una comparación de valores con error de potencia y sumabilidad de las diferencias de logaritmos. Añadidos los dos márgenes de las absorciones de §12, la restricción $\sigma\le2$ en §24, las caras de las marcas en la reunión de §28 y el producto de transiciones proyectadas de §35. En §43 se distinguen la derivación de la media con una inclinación real y el cálculo formal en la variable de altura. La suma de errores se comprueba antes de retirar promedios o de enviar el último tramo a cero en §§46,48. El informe crítico detalla los cambios de ley de §§27–35.


### Pruebas negativas de las identidades y del acoplamiento de masas

Dos informes de precisión sobre la versión de las 13:35, [ataque_identidades](controles/referee/ataque_identidades.md) y [ataque_masas](controles/referee/ataque_masas.md), incluidas la fórmula de cambio de signo, el triángulo no vertical, la lectura de los desplazamientos, el árbol de celdas y el criterio abstracto de comparación. El primer dictamen permite reforzar en §33 la cota a $\Pi_k\le1$ porque no pueden ocurrir a la vez $h_j>h_k+1$ y $h_k\ge h_j+1$. El segundo muestra un sesgo $1/2\to3/4$ si se conserva el dato oculto de un certificado sólo al acertar y una pérdida en el paso de Jensen si se acondiciona en un único estado. Se explicita el descarte, la identidad de la transición de cada marginal dada la historia **conjunta** y el sentido temporal de los cortes en §30. Ambos informes proceden de revisiones reanudadas después de una interrupción.


### Frente por covarianza

El nuevo [control de la forma](controles/referee/ataque_forma.md) ataca §§4 y 9 y los apoyos necesarios de §§1–3, 5 y 7 sobre las fuentes de las 13:55. Se adoptó en §4 la variante por Mecke del lector. Fijada la configuración, toda inserción en la gráfica de una ruta óptima confinada aporta al menos $(e^{\lambda/Q}-1)Y$ al cambio del exponencial del máximo y hay volumen $L$ de tales inserciones. La covarianza con el conteo de toda la franja determinista es a lo sumo $C\sqrt{(8w+2)L}$ por (4.5) a parámetro doble. Esto vuelve a dar $Q\ge c(t/\log t)^{1/4}$. Se conservó la ruta por adición independiente de marcas en la revisión crítica como segunda prueba. En §9 es esencial la constante de reserva uniforme 2 cuando decrece la anchura $2a$. No se determina si el precio extremo es finito.


### Dos ataques específicos sobre la ley de muestreo y la recuperación

El [informe de contactos](controles/referee/ataque_contactos.md) del corte de las 13:35 incluye tres enumeraciones finitas independientes. Incorporé la prueba de una subida de media unidad al control herramientas/ejemplos.py y al informe crítico. Con una marca de transmisión ausente, un pico $(0,M,0)$ basta para que el déficit desplazado valga cero aun con déficit ordinario $M$. El cierre de §12 usa primero el margen $h$ para la subida de clase ordinaria y después una ventana fresca para el desplazado. El [control de estabilidad](controles/referee/ataque_estabilidad.md) sobre las 13:55 localiza en §§27–28 la separación **estricta** de los costes como pieza necesaria. Con dos alturas iniciales $(2,0)$ y palabra de llegadas $(1,0)$ el coste de volver de 1 a 0 entre ambas marcas es constante e igual a uno y la mejor continuación puede coincidir con la rama derecha a lo largo de toda la espera. Se verifica el aumento estricto antes de reservar cada nueva franja y se conserva la cara izquierda de la marca que separa.


### Control de escalas, retornos y potencias

En el corte de las 13:55 los informes [ataque_intrinsecas](controles/referee/ataque_intrinsecas.md), [ataque_puertas](controles/referee/ataque_puertas.md) y [ataque_potencias](controles/referee/ataque_potencias.md) verifican, respectivamente, §§14–20, §§25–26 y 29–31 y el paso de respuesta a exponentes de §§32–40. Se especificó la subsucesión del supuesto techo en §16 y la igualdad con el supremo del cierre sólo para la interpolación continua en §20. La reposición en §30 incluye las dos caras temporales de todo descendiente. En §31 están escritos el coste conjunto de las $M+1$ piezas complementarias y la conexión en las referencias antes de renovar las bandas. Se especificaron el peso de las medidas en la cota de §36 y la condición $0<a_0<\tau/32$ para las cajas de §37. Ninguna de esas precisiones convierte la comparación de secantes por sí sola en una identificación de exponentes. En la crítica se ilustra la diferencia con $c(r)=\operatorname{sgn}(r)|r|^\beta$ cerca de cero. La tasa de potencia que entra en §38 es la de las expectativas de máximos con premios arbitrarios.


### Control adversarial de las dos identificaciones

[ataque_transicion](controles/referee/ataque_transicion.md) y [ataque_conjunta](controles/referee/ataque_conjunta.md) examinan el corte de las 13:55. La primera lectura incluye un ejemplo de dos espigas a alturas $\lambda^{-1}$ y $\lambda^{-1}+1$. El recorte de nivel no se retira uniformemente sobre tales datos. En §46 se retira para listas exteriores fijas con traslaciones acotadas. En §44 se distinguen los dos radios y se hace explícito cuándo se varía la duración. La segunda lectura aporta en §48 la cota aditiva que penaliza por separado el primer y el último desplazamiento de la lista. Se incorporó al argumento, se indicó que sólo se cambia de ley gaussiana una vez obtenida la igualdad marcada exacta y se reforzó la comprobación de 459.503 configuraciones. No se adopta la vía alternativa sugerida mediante la caracterización de DZ. Sigue vigente la reserva sobre su demostración. Los dos argumentos del artículo emplean el horizonte de la referencia en los sitios precisos que se detallan en la crítica.


### Límites de trayectorias y del error uniforme

En [ataque_caminos](controles/referee/ataque_caminos.md) se ensayan los casos de falta de acceso, empates en la losa central elegida a partir del límite, ancla aleatoria y reutilización de marcas. El Teorema E y §50 precisan el índice eventual para las aproximaciones, y se distingue la medibilidad del error uniforme de las lecturas discontinuas de la convergencia débil en espacios de funciones continuas. Los resultados de la referencia se contrastaron nuevamente en las versiones que se citan. La aplicación de BSS usa el lema B.1 para transponer una única hoja. Para los pasos de D y E se necesitan las cotas anteriores y la identificación de §48.


### La ley en el exterior y la exclusión de facetas terminales

[ataque_equilibrio](controles/referee/ataque_equilibrio.md) recalcula la covarianza de §4. En una prueba finita de 46.656 entornos, la ganancia al insertar puede superar ampliamente uno y hasta abrir el acceso. Basta la cota inferior sobre la trayectoria elegida. La versión para Poisson de BK se demuestra en el artículo y no depende de una extrapolación del resumen editorial. [ataque_marginal](controles/referee/ataque_marginal.md) reexamina las dos integraciones de §28 y el coste de la ley adicional de §34, incluido el factor $L$ por unicidad para una separación en $[u-L,u]$. Al corte conjunto de las 14:38 le siguen dos precisiones. En §23 el test de representatividad en el lado revelado se define también cuando la tupla no es la elegida. En §28 se detalla el ancla común a las listas y la integración de cada probabilidad de inclusión contra su marginal exterior ordinaria. No se condiciona en la selección para realizar esa suma.


### Dos recorridos del corte simultáneo de las 14:38

En [final_integral](controles/referee/final_integral.md) se siguieron A–E desde los relojes, incluidos los apéndices y las referencias que se usan como resultados. El lector encontró restricciones de acceso a las URL de dos borradores de percolación. Su lectura no supone resultados de ellos. En [final_respuesta](controles/referee/final_respuesta.md) se recorrió hacia atrás la cadena de §38 a los relojes y se contrastaron 37.008 configuraciones del generador, 110.484 inserciones y 53.217 intervenciones. El alcance de las dos tasas de §37 está especificado en la crítica. Estos informes corresponden a la versión de §48 que ensambla los incrementos. La sustitución siguiente se somete a otro examen.


### Un perfil de deriva máxima para la identificación

El [corte de identificación de las 14:56](historial/identificacion_20261215_1456/) contiene un enunciado separado (47.1 como teorema) para núcleos continuos y su demostración en §§47–48. Para cada determinación racional de picos se exige la ley de la salida en todos los sitios racionales. La desigualdad de composición alcanza para la igualdad a tiempos fijos porque se compone una sola fila y una sola columna de intervalos consecutivos. Para el crecimiento de las hojas se usa el lema 10.4 de DOV v7 en tiempos 0 y 1, sólo para la referencia, y suma de incrementos sobre cuadrados. El argumento no requiere ley conjunta del campo al derivar estos dos hechos.

En la nueva (48.7) todas las coordenadas usan la lectura del perfil de mayor deriva. La prueba de §47 controla la variación de $H_k-H_i$ cerca del casi máximo de $H_i+G_i$, sin cercanía exigida respecto de $E_k$. Se declara incompatible todo el evento de esa estimación. Ambos términos de la comparación usan la misma ventana fija $[-L,L]$, salvo recortar al óptimo en ella en el evento de éxito. No se cambia ninguna ley condicional en ese evento. De esta forma se evita pegar perfiles según el exterior.


### Reanudación y recuperación de los dictámenes

[final_identificacion](controles/referee/final_identificacion.md) quedó escrito para la copia de las 14:38, con §§41–51, apéndices y verificación separada de la caracterización externa. Se interrumpió la comprobación editorial final de ese informe. Contiene un argumento adicional para operadores monótonos en vez de asumir sin más los pasos objetados de DZ. Se conserva como análisis del lector. No es insumo del artículo. Las dos lecturas de la copia de las 14:56 iniciadas antes de la interrupción sólo enviaron mensajes preliminares. Otros revisores a ciegas reiniciaron el examen de esas pruebas, incluidos §§41–48, además de §§14–24.

En la compilación simultánea posterior el control de destinos detectó una discrepancia de folio entre la escritura del rótulo del Teorema 48.2 y el encabezamiento real del enunciado. Se trasladó la escritura del rótulo a la primera línea efectiva del teorema. En la nueva prueba coinciden los 724 destinos etiquetados con los folios indicados. El control no permite excepciones a la coincidencia.

### Verificaciones puntuales concluidas después de la entrega

Las lecturas ya iniciadas sobre el texto de las 14:56 se cotejaron con la copia estable. Los únicos cambios anteriores a la entrega en el cuerpo inglés desde ese corte afectan a la colocación del rótulo del Teorema 48.2. Los informes se refieren al tramo encomendado a cada lector. Permanecen sujetas a las verificaciones de los otros tramos las premisas que se tomaron de ellos.

- [Escalas y consultas](controles/referee/contraste_intrinseco.md). Los ejemplos sin margen final o intermedio son falsaciones de extensiones de (23.1). Para §27.4 los tres intervalos de cada sentido miden al menos $0.1S$. Se precisó también el carácter determinista de las ventanas de §24.5.
- [Medidas de respuesta y separación](controles/referee/contraste_comparacion.md). Su examen de §§23–36 no identifica una laguna en la comparación cuantitativa. Se incluyen un contraejemplo a la dominación sobre el fondo y dos barridos de empates e inserciones en 1.507.995 casos, que sólo controlan operaciones finitas. Tras recibir el ejemplo discutimos con el lector la implicación para la proyección. Una intervención en duración diádica $\delta(k,u,C)>0$, fijada antes del sorteo, fuerza una separación en $C$ mediante un número finito de marcas elegido según la configuración. Su probabilidad es positiva, sin cota inferior uniforme. Al renovar sin restricciones se recupera la ley ordinaria condicional. Queda corregido en desarrollo el encabezamiento de §6.3 de la crítica estable. La estimación por recorte de §34 y la de §35 por integración desde el comienzo de cada intento se conservan. No se requiere la afirmación corregida como premisa.
- [Barreras](controles/referee/contraste_barreras.md). Se comprobó la independencia de los perfiles exteriores de la losa que se cambia, la recuperación de la masa tras los promedios y la hipótesis de una sola entrada. El desarrollo precisa la medibilidad de la cota de salida por (42.2) y la información de la regla del lema 44.1.
- [Identificación por picos](controles/referee/teorema_picos.md). Se reconstruyó la comparación con el perfil de deriva máxima sin exigir cercanía al conjunto de casi máximos de ese perfil. La cancelación ocurre antes de restringir la hoja corta. Se paga un término de orden $\lambda^{1.892}$ por losa. Se explicita en desarrollo la relación del enunciado con DZ v3, teorema 1.3, conservando una prueba independiente de esa fuente. La reserva sobre [116] §5 y los pasos de DZ descritos en los controles anteriores no afecta a la ruta matemática del artículo.

El [registro de verificaciones](desarrollo/controles/verificaciones.md) incluye también los cálculos propios en §§37–40. Las dos compilaciones de desarrollo se reprodujeron en directorios distintos. El [cotejo por folio](desarrollo/controles/diferencias.md) y [CAMBIOS.md](CAMBIOS.md) describen las diferencias exactas y las que importan para la lectura. No quedan revisiones encargadas pendientes. Se conserva el carácter de borrador de discusión y la necesidad de evaluación externa. No se encargó una ronda general después del pedido de congelación.
