# Revisión independiente de las pruebas de forma

Esta carpeta investiga por separado las hipótesis geométricas. Las pruebas del Objetivo 2 conservan (CU).

## 1. Cruces a extremos libres

Dictamen favorable a [cruces](cruces.md) para cada dirección fija interior. Se controlaron las convenciones de acceso, la independencia al repetir tubos, el signo del apoyo en los conectores y la elección del primer tiempo. En (RecordTubo) se precisó que el índice de las escalas es entero. En (LibreForma) se explicitó la reserva de la mitad de la tolerancia para redondear la duración.

## 2. Mallas de tiempo

Dictamen favorable a [extremos](extremos.md). Se revisó que las traslaciones de ensayo usen tiras independientes y que haya espacio para los conectores una vez fijada la malla. (Subtramo) es simultáneo sobre los caminos de una caja dada, con una probabilidad uniforme en su origen. La dirección está fija. Se precisó la comprobación sobre sublistas de marcas, incluida la convención del extremo abierto.

## 3. Diferenciabilidad

Otra lectura adversarial revisó la cadena completa hasta [diferenciabilidad](diferenciabilidad.md). Dictamen favorable. Se verificaron el paso de BK a Poisson por retenciones, el fraccionamiento del exceso de una etapa y el conteo de itinerarios y certificados disjuntos. El número $q_0$ se fija antes de elegir las escalas, con $30(4q_0)^{1/10}<1$. Se envía la duración total a infinito manteniendo fijos el ancho y la duración de cada caja. Se obtiene la fórmula $g'(c)=-r(c)$ y la continuidad por concavidad. La revisión no presupone unicidad de dirección dado un apoyo.


## 4. Entrada de Poisson

Dictamen favorable a [poisson](poisson.md), incluida la arista de peso $j$ y la lectura de $G$ a tiempo cero. La revisión verificó el intercambio de colas con tiempos distintos, los niveles enteros de (Arista) y la conservación de la masa al usar el test constante. Se explicitó la dominación integrable para atravesar cero. El resultado es de orden convexo escalar para tiempos deterministas, sin estimación uniforme en el número de filas en las colas de construcción.

## 5. Paso al equilibrio

Dictamen favorable a [límite de colas](limite_colas.md). Para el mayorante de (Entrada) se puede tomar $D>2(r-z)/(j-v(z))$. Se comprobaron el reloj auxiliar, la cota en falta de acceso y la convergencia del costo en cada ventana trasladada. La igualdad en (Costo) identifica la densidad por (FormaUno). La conservación de las medias permite pasar con tests Lipschitz. (RuidoTemporal) vale aun con varianzas extendidas.


## 6. Conectores y exceso

Dictamen favorable a [conectores](conectores.md). En (Techo) se puede tomar $d=\min(1/j,1/(\mathrm e j^2))/2$ eligiendo $\lambda=2d\min(x,1)/\sqrt L$. En (Abanico) las desviaciones impuestas son a lo sumo $5\gamma/16$ en el primer tramo y $3\gamma/16$ en los demás niveles. La suma en norma cuarta no requiere independencia. En (ExcesoFino) basta $c_K=\gamma/128$ y $p\le M^{-1}\log((1+q)/(1-q))$. Se confirmó la independencia por restricción a las tiras y el orden de elección de parámetros.

## 7. Velocidades extremas

Dictamen favorable a [velocidades](velocidades.md). La unión antes de seleccionar las partes absorbe la elección por el camino. El costo por unidad de tiempo es $O(\log(1+L/M)/(L/M))$ a $M$ fijo. Para los centros se paga $O((\mu/\eta)\log(\eta/\mu))$ por losa. Se precisó la clase de caminos desde cero con desplazamiento a lo sumo $2NL$. La revisión verificó el uso de los dos mayorantes independientes entre losas, el caso $b=1$ y la uniformidad en $T,z$ para una cara y un compacto fijos.


## 8. Concavidad estricta

Dictamen favorable a [concavidad](concavidad.md) y a la cadena de dependencias. Se comprobó que en la línea quebrada sólo las cuatro conexiones interiores exigen acceso entre extremos prefijados. Al elevar a la cuarta potencia con $k$ losas, los términos puros dejan a lo sumo $1/k$ y el fallo cuesta $O_k(t^2 e^{-d_k t})$. Los términos mixtos tienden a cero a $k$ fijo. La elección de casi máximos es válida para el supremo acumulado. En la resta de dos variables con destino común queda $rn-\sum_{i=-m-n+1}^{-m}\eta_i(0)$ y las duraciones cubren cada $n$ grande. Para la contradicción basta $m=0$ en (RuidoTemporal). Se cotejaron también la elección de escalas en (ExtremoCara), el control de los excesos, la identificación del equilibrio, el intercambio de marcas y las hipótesis de (FormaUno).


## 9. Estimaciones de partida

Dictamen favorable a la comprobación de [puntual](puntual.md) y [C, §§2–3](../../../notas/C/OSBD_covarianzas_KPZ.md), sin (CU). La revisión verificó el cambio de tiempo en ambos signos, la realización desde un destino común en la suma de momentos y la inducción con dos desplazamientos. Para el margen geométrico sirve $C_0\ge16K_0$ una vez fijado $K_0$.

## 10. Módulo de continuidad de la velocidad

Dictamen favorable a [módulo de la velocidad](modulo_v.md) para pendientes móviles en compactos interiores. En (AbanicoD) se suma con razón $2^{-3/16}$. Para (FinaD) el error de prolongación cuesta $O_\epsilon(w^{21})$ y la contribución por Cauchy–Schwarz es $O_\epsilon(w^{43}\sqrt{\log(1/w)})$. En el conteo se tiene $\mu/\eta\le H^{-7/30}$ y se puede elegir la tolerancia de (PuenteForma) a cada elemento de la sucesión antes de enviar $N$ a infinito. Al dividir en $k$ se pierde $k^{-3/4}$ en los términos puros. La elección del casi máximo respeta (Ventana) y la contradicción final es uniforme en las tasas.


## 11. Encaje, orígenes y ahorro logarítmico

Dos dictámenes favorables, sobre [encaje](encaje.md) y sobre [presión subcuadrática](subcuadratica.md), con la misma corrección en el cociente de tiempos. En (LocalExp), $T_k^2/T_{k+1}=T C_*^{(3/2)^k/2-1}$. Se corrigió el exponente constante, que da un factor $C_*^{-1/2}$ respecto de la primera cuenta. A $\delta$ fijo la cota se conserva y el exponente $2/9$ del costo local es válido. Se hizo explícito $n\ge1$ en (DosTiempos). Se revisaron el paso conjunto a las leyes de equilibrio y la cancelación del término de forma en el competidor $c\pm\delta$. Para (SCInterior) se comprobaron las consultas predecibles, el conteo uniforme de cadenas, la energía de bits con precios arbitrarios, la influencia por banda y la concatenación de las losas condicionando antes de cada una. No se usa (CU).


## 12. Número de antepasados

Dictamen favorable a [densidad](densidad.md). Se comprobó la proyección de la diferencia de alturas, con ancla común y lista predecible antes de incorporar la marca. Las dos condiciones que se deben distinguir en el promedio son la suma en destino de las probabilidades $q$, a lo sumo uno para cada origen, y la suma de las energías de los $p$. El conteo en rectángulos sólo usa (Cam) y el acceso en compacto interior. En la aplicación de Mecke se fija el perfil al comienzo de la unidad. El revisor propuso acumular con el mismo indicador la energía de las diferencias desplazadas para mejorar $1/9$ a $1/8$. Se estudia esa mejora por separado.

## 13. Cancelación con dos bloques

Dictamen favorable a [dos bloques](dos_bloques.md). Se verificaron el cambio $d(y-x)$ conservando la marca real, el borde terminal $+M/2$, la inyectividad del cambio de los tiempos y el conteo con la diferencia terminal calculada una sola vez. Se explicitó el ancla anterior a $-T-1$. Se comprobaron las identidades de las covarianzas, el promedio espacial de pesos de suma cero y el uso de primera norma de la primitiva con el tratamiento en segunda norma de las excepciones. El paso a una sola suma por telescopía requiere un límite puntual de las medias espaciales, con constantes finales uniformes.


## 14. Antepasado común y adelantamientos

Dictamen favorable a [adelantar](adelantar.md). Se verificaron el orden de las etiquetas incluso al empatar en una fila, la identificación por ley de grandes números para cada terna fija, los signos de (BarrerasPares) y la invariancia del transporte al seguir la unidad de la primera clase hasta la fila final. El efecto de la cota uniforme sólo se necesita después de (FlujoPares). La probabilidad de la intersección es al menos $1/2$ y el coeficiente de $n/T$ es $1/8$. El revisor sugirió un cálculo alternativo de (FlujoPares) por estacionariedad de un producto de un sitio por una suma. Conservamos la prueba de conteo revisada.


## 15. Olvido y momentos temporales

Dictamen favorable a [acoplar](acoplar.md) y [momentos en tiempo](momentos_tiempo.md), con una precisión incorporada en el primer archivo. En la extensión de (OlvidoLibre) a entradas dependientes, la falta de invariancia de la pareja se resuelve por comparación con una tercera entrada independiente. Para (TiempoLibre) se verificaron las áreas en ambos sentidos, el primer cruce de tiempos, el salto del máximo en el tramo común, la conservación de las alturas por contracción antes de añadir las marcas y la unicidad de la primera marca admisible. La diferencia terminal y el peso de corriente se calculan en el mismo ambiente real para todo el conteo. Se confirmaron los truncamientos locales uniformes para cada orden fijo.


## 16. Sumas desde la entrada temporal

Dictamen favorable a [momentos en espacio](momentos_espacio.md). Se comprobó que (OrigenLog) permite un horizonte finito para el tándem. La prolongación por la fila cero antes de la primera transición agrega cobros no negativos. Al centrar, el precio $rn$ se cancela en ambos signos y queda $+j$. Se revisaron el uso de $H^+$ en acceso, los costos crudos en fallo, la suma diádica de máximos en tiempo negativo por estacionariedad y la uniformidad conjunta en las dos pendientes de (VacioLibre). Se dejaron abiertos por la izquierda los tramos de la integración de la cola.


## 17. La proyección de un umbral

Dictamen favorable a [umbral](umbral.md). Se precisó la versión de la proyección en el tiempo de salto. La revisión verificó por separado los desempates, incluidos los accesos unilaterales, las energías de los niveles, la partición en intervalos de signos fijos, la mejora iterativa por varianza condicional y el uso a longitud $2n$ en (ParesVentana). Se incluyó la inversión con logaritmos sugerida en el dictamen.


## 18. Oscilación de una martingala y módulo de velocidad

Dictamen favorable a [oscilación](oscilacion.md), [ventanas](ventanas.md) y [módulo estirado](estirado.md). Se explicitó en el último que cada supremo de duración variable usado en un conteo se restringe a su losa de duración $L$ y que en las excepciones sólo se usa duración $L$. Las prolongaciones exteriores sólo justifican los mayorantes en ley. El revisor verificó la comparación por una entrada trasladada, las listas después de una parada, las dos orientaciones por inversión de cobros, el costo con precio desplazado, el control de las tiras, los dos conteos, la subdivisión en $k$ y la localización del casi máximo. En (OscilacionLista) se hizo explícito el horizonte entero al usar (MGInterior).


## 19. Crecimiento con el orden del momento

Dictamen favorable a [orden](orden.md). La revisión comprobó la segunda norma en las excepciones, la elección de un único umbral para todos los órdenes, el costo $C p^2 b^3$ en la ecuación diferencial, el uso del orden mayor al sumar los máximos y el fallo de acceso. Incorporamos la mejora sugerida por el revisor de la dependencia en el orden a $q^4$ en ambos casos. En efecto $b\le C p^2\log n$ y basta dominar $8pb$ y la raíz de $2 C p^2 b^3$.


## 20. Ahorro en la característica y pruebas recientes

Dictamen favorable a [bandas](bandas.md) y [testigos](testigos.md). Se comprobaron el error $s^{19/24}$, el factor de independencia en la comparación por mediana y la segunda norma de la densidad en la región delgada. Para los pesos se verificaron la finitud del supremo auxiliar, la absorción por las pruebas locales, la separación de desplazamientos por pendientes y la cobertura por sucesos de relojes. El costo ponderado es relativo a $A$. En particular no se lo toma por una estimación de la ley condicionada a la selección de una arista.


## 21. Aristas sin (CU) a dos tiempos

Dictamen favorable a [aristas](aristas.md). La comprobación de (UnCruce) usa la forma de intervalo de una de las dos clases y admite accesos unilaterales. Se verificaron los logaritmos de las escalas hasta potencia 64, el exponente 100 del peso y la absorción de los costos de duración y de concentración. Se revisaron las dos aplicaciones de Mecke, el uso de Harris en el fondo a lista insertada fija, la comparación de las densidades al reintegrar y el conteo de los niveles en una realización común. Para (SitioPeso) se hizo explícito que la antigüedad es determinista. Se confirmó (ContactoLibre) en cada orientación.


## 22. La escala difusiva

Dictamen favorable a [difusivo](difusivo.md) sin (CU), incluidas (PisoLibre), la estimación (Objetivo) de [I], el exponente $1/2$ del apoyo y el ajuste del perfil. Se verificó la combinación de las dos estimaciones en (DosPesos), usando la misma diferencia final y la misma corriente para todo el conteo. Cuando ambos destinos son de tiempo $t$, se puede ampliar a $[-T-t,0)$ tras trasladar ese tiempo a cero para (ContactoLibre). El revisor señaló además la versión de orden convexo con un incremento normal independiente en la variable comparadora.


## 23. Franjas y réplicas

Dictamen favorable a [franja](franja.md), [réplicas](replicas.md) y la adición sobre el orden convexo al final de [difusivo](difusivo.md). Se comprobó la traslación de la lista con signo $+zm$, el reinicio condicional desde una lista recortada, la inversión en la última marca admitiendo el límite izquierdo y la pérdida $sU-hwT$. Sólo las recompensas confinadas son independientes entre copias. Se verificó la amplificación de la cola y el retiro de los truncamientos en el orden escrito. El revisor observó que también se puede truncar de entrada a $[-aU,aU]$ y obtener, por dos copias y el centrado, $\mathbb E|X|\le C\sqrt{aU/h}+C_q U a^{-q}$.

## 24. Regularidad de potencia

Dictamen favorable a [potencia de la velocidad](potencia_v.md). Se verificaron la maximización con corte inferior y los dos comparadores extremos, la suma de los pesos de límite superior tres para cada $A$ fijo, el conteo de los tiempos de excedencia en una lista, el costo de variación en los cortes de máximo desvío y el costo de todas las excepciones en las tiras delgadas. La independencia se usa entre losas y, por separado, entre tiras disjuntas, sin pedir independencia del equilibrio. Se comprobó el orden de elección de parámetros y la contradicción de primera norma al restar dos tránsitos a destino común.


## 25. Inmovilidad y duplicación

Dictamen favorable a [inmovilidad](inmovilidad.md) y [duplicación](duplicacion.md). Se verificaron la iteración con paso variable, la elección de $D,D'$ antes de $N$, la asociación de ausencias y la independencia entre losas. La parte positiva de la suma de entrada en (SumaTraslaciones) se estima con el piso espacial condicionando en las losas, a $k$ fijo antes del límite. Se comprobó el uso del orden convexo en ambos sentidos, la localización de los costos de las celdas, la suma diádica y el pegado. En $g$ pares conservados los complementos cuestan $4g$ y se descuenta $Lg$. Se incorporó la cancelación exacta del redondeo al evaluar la media del máximo en los dos signos.


## 26. Escalas y puentes

Dictamen favorable a [escalas](escalas.md) y [puentes](puentes.md). Se comprobaron los exponentes en (Reloj), las dos inclinaciones, el signo favorable del costo de volver a la pendiente original, las comparaciones simultáneas por orden de los orígenes y la absorción de las pérdidas después del último umbral. Se precisó que en el puente por reflexión se usa sólo el minorante del premio después de completar posibles cobros verticales. La reflexión del máximo de dos destinos vecinos es exacta.


## 27. Exceso superior y tiempos libres

Dictamen favorable a [premio superior](premio_superior.md) con una corrección aritmética incorporada en §1. El exponente intermedio $7\theta/8$ se redujo a $5\theta/6$, ya que para $0<\xi<\theta/8$ y $\theta<1/3$ se tiene $1-2\xi-1/16>41/48>5/6$. La absorción con la penalización deja el objetivo de $3\theta/4$. Se verificaron las dos orientaciones temporales, el pago de los fragmentos finales, la disjunción de certificados y la suma sobre celdas. Se precisó el cambio de escala en (Multiescala) incluso para precios negativos.


## 28. Mezcla y contactos

Dictamen favorable a [mezcla](mezcla.md) y [contactos](contactos.md). Se verificaron las ventanas simultáneas y la independencia en el telescopio, el producto de medias condicionales a distancia $d$, el peso de la discrepancia de las entradas auxiliares y el error a destinos fijos al retirar el extremo remoto. Tras la contracción en Mecke la misma diferencia terminal sirve para todo el conteo, el exterior se conserva y el perfil reanclado varía a lo sumo $4l/\sqrt n$. Se comprobó la cancelación en el generador y en el bloque propio, el paso al límite del núcleo y la dominación de las densidades a temperaturas fijas. Se incorporó la truncación para extender (FlujoVarios) al crecimiento lineal.


## 29. Premios altos y presión

Dictamen favorable a [derecha](derecha.md). La exclusión del techo combina la asociación, el conteo de candidatos y la mezcla. Se comprobó que la pérdida lineal deja una serie sumable a orden $q>6$ en ambos bordes. En la concatenación se usan $2\Theta<1$, la velocidad corregida y las unidades de la pendiente auxiliar. El orden de los parámetros y la tasa de ambas presiones por (Sand) y (LPt) fueron confirmados. Se precisaron la referencia a [A] y el alcance a duración completa de la cota superior.


## 30. Ramas, regularidad y estabilidad

Dictamen favorable a [ramas](ramas.md), [regularidad](regularidad.md) y [estabilidad](estabilidad.md). Se comprobaron las dos desigualdades de exponentes para el conteo ordenado, el peso y los parámetros en (PalabraLibre), la cuenta de cajas para (VariacionLibre), la selección de primer o último destino y los límites sucesivos. Se explicitó el transporte de cada origen al primer destino, el rango determinista de celdas y la suma de las dos estimaciones para el desplazamiento de los enlaces. La prueba usa directamente las dos caras de cada marca, pues cambiar de cara con puntas fijas puede cambiar mucho más que un cobro.


## 31. Relleno y coronas

Dictamen favorable a [relleno](relleno.md) y [coronas](coronas.md). Se comprobó la dominación de la excursión con premio negativo, los exponentes de la lista de niveles, la disjunción y el uso de Harris, el confinamiento de los conectores y el criterio de punto común. Se precisó la exclusión local de pares disjuntos dentro de la banda de control. Para (PasadoCorto) se verificaron los radios inclinados, la comparación en un mismo corte con perfiles distintos y la eliminación por Borel–Cantelli de las comparaciones no locales. Se comprobaron la suma de coronas, el recubrimiento por intervalos triples y la independencia de los ensayos con intervalos de índices disjuntos.


## 32. Cambio de destino y datos exteriores

Dictamen favorable a [cambio](cambio.md) y [datos](datos.md). Se comprobaron la integración de franjas en orden decreciente, la recuperación por último encuentro y las desigualdades de retrasos con $\gamma=(1/2-\Theta)/\Theta>0$. Se precisó el desempate inferior en la descripción de la estabilidad. Se verificó el anidamiento de recintos aun con repetición del ancho de la malla, la identificación de la diferencia de precios con la suma de pérdidas y el uso exclusivo de ensayos exteriores para la transferencia a la ley marcada.

## 33. Empalme y comparación

Dictamen favorable a [empalme](empalme.md) y [comparación](comparacion.md). Se verificaron las oscilaciones de enlace y las dos inserciones de prueba, el radio $e_a$ que permite fijar $p_c$ antes de $a$, el costo de cruzar una hilera y los dos encuentros que permiten intercambiar las palabras. La cola de masas se absorbe por $l^3 N^{-\gamma}=O(N^{-\gamma/2})$. Se comprobaron el borrado, la unión sobre hijas, la dominación de las transiciones con Mecke, los rellenos frescos, la ley marginal de las listas completadas y el retiro de la losa para factorizar un perfil. Se distinguió el exponente del horizonte del radio del test.


## 34. Invariancia con escala temporal desconocida

Dictamen favorable a [browniano](browniano.md). Se verificó la estimación de listas grandes usando los costos por coordenada y la retirada del extremo remoto a lista fija. Se comprobaron las potencias $1/2-\delta(1-\Theta)$, $\delta(\Theta-1/2+\epsilon)$ y $-1/2-\delta(1-\Theta)$, todas negativas, en el reemplazo con el generador. Se confirmó la suma de los restos de área y de los pares cercanos aun con ventanas repetidas. El signo del desplazamiento y la invariancia por suma de constantes dan el operador de difusión en el grupo derecho. La escala de la ley límite se define por las masas antes de pasar a los segundos momentos.

## 35. Comparación relativa de diferencias segundas

Dictamen favorable a [curvatura](curvatura.md). Se revisaron la media exacta, el costo del corrimiento de $n+1$ sitios al usar el equilibrio vecino en sus propias unidades, el ajuste del máximo y la truncación a radio logarítmico. La descomposición gaussiana es independiente en el sentido requerido y la masa total de curvatura es $\le2L$. La cota para el error dividido por el piso cuesta $O(\ell^{-p+M(\beta+1)})$. Se comprobó que $|D-f''(0)|\le\epsilon(D+f''(0))$ fuerza positividad y acota el cociente al tener $D>0$, $\epsilon<1/2$, sin suponer de antemano positividad uniforme. La suma sobre escalas es uniforme y, usando el casco convexo de cada compacto, se obtienen también ambas cotas de secantes.

**Intento descartado.** El control absoluto de la tercera derivada después del cambio de ley gaussiano, usado en el tomo I, dejaría en el cálculo general una pérdida de orden $L^{5/2}z^{2-\beta}$ tras dividir por (PisoRelativo). El control local de radios no garantiza $\beta<2$. La estimación (Relativa) corrige el problema conservando la medida positiva de segunda derivada.


## 36. Bernstein y aplicación a la presión y la semilla

Dictamen favorable a [Bernstein §§1–2](bernstein.md) y [aplicación](aplicacion.md). La amplificación para el déficit y la penalización de (Multiescala) permiten elegir $M$ previamente al umbral de $N$. Se confirmó el control en el corte interior del horizonte largo, el signo de los cruces y el cierre con la entrada verdadera. Se verificaron una a una las cuatro hipótesis de [E] en ampliaciones compactas y la aplicación de [coeficiente](../coeficiente.md), incluido el orden de límites, la minimización y el cambio a la malla $b^2$. La aplicación del tomo II requiere su propio teorema de identificación y mantiene las condiciones de los regímenes particulares.


## 37. Auditoría integrada del tomo III, capítulos 53–75

Dictamen independiente favorable. En 53–55 se comprobaron los signos de los dos apoyos y las orientaciones de los cruces, la selección de tubos, los tiempos libres, la retención de certificados y el orden de los límites. En 56–60 se verificaron el borde de Poisson, los términos enteros del intercambio, el límite de tándemes con integrabilidad uniforme y el uso del ruido de Poisson al excluir una cara, incluso si termina en uno. En 61–65 se revisaron la presión, el límite de los testigos en la realización del equilibrio, la energía de los dos destinos y el conteo de aristas de Monge. En 66–71 se confirmaron los signos en la frontera, la contracción y el peso temporal, la asignación de los adelantamientos y el umbral para ambos desempates. En 72–75 se comprobaron el reinicio desde listas detenidas, la elección previa del precio, la lectura inversa y el costo en el orden del momento. Se añadieron dos precisiones en [Poisson §2](poisson.md) sobre el ancla y [oscilación §3](oscilacion.md) sobre un extremo variable abierto al invertir. El dictamen cubre hasta (OrdenExplicito). A esta altura persiste la pérdida logarítmica en la espera espacial.

## 38. Auditoría integrada del tomo III, capítulos 76–91

Dictamen independiente favorable. En 76–79 se revisaron la independencia de las franjas, las pruebas en entradas sesgadas, el uso de Harris y Mecke a lista fija, el conteo de máximos en el mismo nivel terminal y la aplicación de Hölder con peso de contacto. En 80–85 se confirmaron la independencia de los traslados, la realimentación de escalas y el argumento de cruce de barreras, en particular la deducción de (LocalExacto) sin usar que la velocidad sea Hölder. En 86–89 se revisaron los comparadores en distintas escalas, el uso de la reflexión, el convenio de falta de acceso, los certificados de los subintervalos y el promedio espacial. En [Bernstein §3](bernstein.md) se verificaron la cola inferior de la recta, la cota maximal, el traslado a la entrada ordinaria y la espera exponencial en espacio y tiempo. Se explicitaron las restricciones para el parámetro de subdivisión. En 90–91 se revisaron el retiro del extremo remoto y el uso de la densidad y de las segundas derivadas del test, la integración en tres posiciones y la presión. El orden de presión obtenido en este tramo es $b^2 w_b$, todavía sin controlar $w_b/b$ por dos constantes positivas.

## 39. Auditoría integrada del tomo III, capítulos 92–103

Dictamen independiente favorable. En 92–94 se comprobaron el signo estricto del premio, la cuenta de trayectorias disjuntas, las dos transferencias y la variación total. En 95–97 se verificaron los márgenes de los premios, las coronas independientes, la recuperación inversa de franjas con destino auxiliar y el descarte de retrasos. Se aclararon en [cambio](cambio.md) el caso vacuo de precios viables y la prueba existencial que se conserva al integrar en orden descendente. En 98–100 se revisaron la traslación de celdas, los dos puertos, las opciones de premios condicionales, los márgenes y la ley de cada transición extendida a la lista completa, incluido el nuevo relleno sin conservar el evento de éxito. En 101–103 se comprobaron los errores de los grupos de destinos, el reemplazo en el generador, la identificación para las dos semirrectas, el paso de diferencias segundas por cocientes y las dos aplicaciones. La de la semilla usa el tomo II con su propio dictamen.

Las tres revisiones de §§37–39 se hicieron por tramos superponiendo las comprobaciones en las dependencias directas. El resultado sigue siendo un manuscrito de investigación. La ruta de los tomos I y II conserva (CU) entre sus hipótesis y el tomo III la verifica por separado para las direcciones interiores.
