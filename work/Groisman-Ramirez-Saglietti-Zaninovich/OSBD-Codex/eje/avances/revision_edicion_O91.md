# Revisión independiente de la edición posterior a O91 en los tomos I, X y XVIII

**15 de diciembre de 2026. Dictamen favorable en las versiones finales del §5.** Las tres demostraciones pueden prescindir de la aplicación objetada de DZ. Comprobé la incorporación de las correcciones de portada y del deslinde histórico de [290, §2] que señalé durante la lectura. No queda una reparación pendiente en el alcance de esta revisión. El dictamen se refiere a la integración de las pruebas ya revisadas y a sus interfaces. La caracterización de DZ en toda su generalidad queda fuera de ese alcance.

## 1. Qué se retira y qué se mantiene

La objeción O91 de la auditoría interior, líneas 293–301 de *OBJECIONES.md*, señala dos fallos locales tras (30) en [DZ, v3, §3.4]. Para una sola curva lineal creciente, invertir el incremento a la derecha da el signo equivocado. Para orígenes separados, la rampa anterior decrece donde se invoca crecimiento. El problema afecta al paso de las acciones conjuntas del horizonte a la ley del núcleo. No concluyo que sean falsos los teoremas 1.1 o 1.3 de DZ. En las aplicaciones examinadas se pueden evitar ambos.

Hay que distinguir el diagnóstico en los tres tomos. En I el límite provisional de [58, §3] sólo vive en un conjunto numerable y se comprueba una desigualdad de composición. En X y XVIII se llega por otra vía a campos continuos con composición plena antes de identificar su ley. Sería injustificado aplicar [376] directamente al primer límite con los datos del §3. La edición toma [87, (1)] en I y reserva el argumento [376]–[377] para los otros dos casos.

## 2. Tomo I

* [87, (1)] cubre $K$ real creciente con $K\le\ell^\nu$, $\nu$ fijo. Para $R=K^\epsilon$ todo compacto de $s<t$ está finalmente contenido en $\mathcal D_R$. Con las unidades exactas, el primer campo de la cota es el de visitas a las filas $(i,j]$ de [58, (1)]. El fallo $O(R^{-100})$ y el error $R^{-4}$ tienden a cero. El mismo paisaje puede servir para toda la sucesión por [87, §5]. Se deduce [58, (2)] incluso sin pasar por los racionales. En el producto numerable las leyes en listas finitas determinan la ley y la tensión marginal da tensión conjunta mediante errores sumables. Eso permite también recuperar la última construcción de [58, §3] con Skorokhod y desintegración.
* Revisé la posible vuelta de [87] a [58]. En [87, §§2–4] el acoplamiento de bloques proviene de [86] o del browniano, y el enlace usa [74], [61] y las cotas del paisaje de [87, §6]. Los usos de [60, (1)] son cálculos de pendientes a partir de [55] y [57]. La referencia a [60, §3] en [87, §5] corresponde al refuerzo en momentos (10), posterior a (1). Tampoco la convención de medibilidad de [58, §5] necesita la caracterización. El §6 de [87] se puede tomar como lema previo sobre el paisaje.
* Para [59] la segunda componente de [87, (1)] usa los niveles $i-1,j$, con $j-i+1$ columnas. El residuo de centro es $c_\ell(j-i+1-K(t-s))$, de orden $O(K^{-1/3})$ en altura normalizada. Para escalas equivalentes basta consultar el campo exacto en $x'=(\tau/w_K)x$, $y'=(\tau/w_K)y$ y multiplicar por $s_K/\sigma$. Las filas, los tiempos y el centro son exactamente los pedidos. La continuidad en un compacto ampliado da el resultado cualitativo, sin heredar una tasa para equivalentes arbitrarios. Para [59, (3)] se usa $K=k$ y el punto final $(\ell/w_K,(k-1)/k)$. El centro difiere del solicitado en $-c_\ell$, despreciable en esa escala. Se conserva la comparación de semilla y plano en los mismos relojes.

## 3. Tomo X y paso exacto del tomo XX

Cotejé [290, §§2–4] con las copias interiores *revisadas/70_interfaces_v1.md* y *72_transicion_v1.md*. El primer texto pide además (Adj) para la referencia. La línea 75 del segundo da (Transición) antes del encabezado de la línea 78. Se obtiene la ley del perfil de salida entero para cada duración positiva y cada entrada determinista de soporte activo finito no vacío. Es la premisa de [376, (1)]. La mención de DZ (6) en [290, §3] concierne a la representación del punto fijo para una sola entrada independiente. Allí se integra en esa entrada.

El testigo de [290, §3] emplea $p=p_M$, $C_M(p_M)=1$, $K=T=M^2=\ell$ con $T$ reducido. El tiempo físico en [209] es $M^2 T$. Se cumple [285, (8)] porque $\log T=2\log M$ cabe en el rango. Con $B=B_{p_M}(T)$, al multiplicar las posiciones por $B^2/T^{2/3}$ y la salida por $T^{1/3}/B$ se recuperan las filas con pisos enteros, el precio $Mp$ y el divisor $MB$ de [290]. La reflexión simultánea de las dos posiciones conserva la ley del paisaje. El acceso y la interpolación de [288] permiten aplicar [289] también a esa referencia. Este testigo usa [87] en grado uno. La sucesión candidata sigue siendo arbitraria, sin usar el equivalente de [325] para identificarla.

Verifiqué en los capítulos incorporados al tomo XX el siguiente orden lógico.

1. Por [289, (1)–(2)] hay composición simultánea, independencia de intervalos consecutivos, estacionariedad temporal y control parabólico en cuadrados trasladados a toda duración. A duración $d$ y comienzo $s_0$, el cambio de [376, §2] lleva cada espiga $(x,h)$ a $(d^{2/3}x,d^{1/3}h)$ y una losa de longitud $v$ a $dv$. Sólo la referencia necesita autosimilitud.
2. Con $b=v^{2/3}\ge n^{-2/3}$, la suma de Markov en cuadrados de lado $b$ cuesta $O_p(b^{-2}u^{-p})$ para $p>8$. Como $u=n^{\epsilon/1000}$ se absorben las uniones tomando $p$ suficientemente grande. El descuento $r^2$ domina $c\min(r^2,u^4r)$ con $c\le1$. Ello da [377, (1)]. Para cada paso o resto fijo, las mismas cotas con un múltiplo aleatorio finito y el crecimiento lineal de los datos brownianos garantizan la finitud de los supremos, también en la excepción. Para una composición finita con destino fijo, la suma de los cuadrados de los desplazamientos controla el cuadrado de la mayor posición en módulo, salvo constantes del número de pasos y del destino.
3. Listas finitas crecientes con unión densa en el intervalo activo compacto permiten aproximar los supremos de cada entrada continua. Por continuidad la convergencia es uniforme en el compacto de salida por Dini. Tras el recorte se tiene $\delta_1=\delta_2=0$. Con $k$ y los destinos fijos caben finalmente todas las consultas. El error de [377, (2)] es $O_\epsilon(k^4 n^{-1/3+\epsilon})$. Los tests trigonométricos reescalados junto con factores borelianos de $B$ identifican las acciones y el ruido inicial en ley conjunta. Se obtiene [376, (3)] sin invocar la proposición 3.8 de DZ, la identificación interior por rampas ni las comparaciones de tiempo finito de [381] en adelante.
4. En [376, §§3–4] la perturbación truncada es admisible por Cameron–Martin para cada entero de penalización. La identidad (4) tiene sumandos no negativos por el orden de los orígenes y el orden inverso de la lista $p$. Todo cero fuerza $p_1=x_i$, aun con orígenes repetidos. En (5) ambos supremos se restringen al mismo conjunto de ceros en el límite y la diferencia recupera $Q(x_i;y_i)$. La inclusión de la entrada en (3) es esencial para el cambio de ley y la resta. Las láminas consecutivas independientes y la composición recuperan las demás en una lista finita de tiempos. La continuidad identifica la ley del campo. Se preserva el último párrafo de [290, §4] sobre recuperación de relojes y momentos con piso.

## 4. Tomo XVIII

El inventario de [360, §2] corresponde efectivamente al corte anterior. Los números 244, 742 y 62 describen la comprobación histórica. El inventario interior que pude consultar para A09 da 251 filas, 755 dependencias y 63 archivos. La aclaración impresa separa ambas lecturas. En *prueba/74_osbd.md*, líneas 5–26 y sección de parábola, las propiedades de composición, independencia y estacionariedad y (Par) se establecen para los límites antes de la identificación. Se trabaja aquí en compactos interiores fijos y se pasa al límite para cada duración fija. *prueba/72_transicion.md* da (Transición) en las líneas 68–86. Sus primeras 87 líneas coinciden con *revisadas/72_transicion_v2.md*. El apartado sustituido empezaba en la línea 88. El cambio de la línea 3 de *76_conclusion_v2.md* al 76 actual concierne exactamente a esa identificación. La línea 13 añade que una sola espiga basta para la sección de semilla.

Así se puede usar la misma prueba exacta de §3 en la rama interior. La rama $c\to0$ usa [290] antes de convertir las escalas mediante [325]–[326]. Las dos aplicaciones de la identificación satisfacen sus hipótesis por separado. El empalme es por extracción de subsucesiones para direcciones deterministas, sin exigir constantes interiores uniformes hasta cero. [388] usa resultados previos para la tasa. Su mención actual en portada es retrospectiva y no interviene en la demostración de [360].

## 5. Cotejo editorial y versiones

Comparé cada archivo con *compilacion/antes_de_O91_tomos/*. Los identificadores son los primeros 16 dígitos de SHA-256.

| Archivo | Copia anterior | Versión examinada |
|---|---|---|
| portada_eje.md | c72a88db34bd232b | aaabcb432a37a0d4 |
| manuscrito_eje.md | b4c22c12b5aa0cb1 | c72f30a6d6667474 |
| manuscrito_eje.tex | 8a4f18e5f00528be | 912a5e0d4940a8e1 |
| manuscrito_eje.pdf | 12409a2ba6a59fbf | b47bf1545f2e0bef |
| portada_escala.md | 4ebb4f91be20f491 | c491766af48e482c |
| manuscrito_escala.md | b54c35e75d0c278a | b2534675d23110dd |
| manuscrito_escala.tex | 98b48f22e3acd1ac | 95f5ec18517b525c |
| manuscrito_escala.pdf | 1b5c2676ebbb1b53 | 1615fffcb4c5c8f8 |
| portada_frontera.md | f2ad0b2ed7ecc1bb | 86e6c5a1da41139a |
| manuscrito_frontera.md | f958b82153320b11 | 66d9cbe51475d033 |
| manuscrito_frontera.tex | f039aec158ad0dc3 | dfe8421ae8554539 |
| manuscrito_frontera.pdf | d3b46748b810bf70 | d12cf32d6561d876 |
| edicion_eje.py | 5de6156d58bc218a | 52017501f2f2037e |
| tomos_eje.py | cbfa5bc1f6c90477 | ebf10b93078f3a71 |

* **I.** La tabla de la página 3 remite a [87, (1)] y a los enlaces de [58, §§4–5]. La página 6 sitúa la terminación del argumento en la parte XI. La advertencia de [58] y el condicional «Bajo» son visibles en las páginas 120 y 122. La bibliografía distingue el antecedente de la prueba aplicada.
* **X.** Las páginas 4, 36 y 38 delimitan el uso histórico y la solución. Se eliminó «y caracterización» de la columna de uso y se marcó el alcance del antiguo dictamen L01–L16. La portada distingue el rango de [291] del posterior de [326] y señala la resolución de [285, (9)] por [325, (2) y §4]. En efecto, el factor $\exp[-d(\log n)^{1/5}]$ gana a cualquier potencia inversa fija de $\log n$. El ejemplo $k=\lfloor T/\log T\rfloor$ pertenece al alcance de [326].
* **XVIII.** Las páginas 1, 2 y 5 contienen la sustitución, la remisión a la tasa posterior de semilla y la advertencia sobre versiones. La nueva paginación tiene 26 páginas frente a 25. I conserva 299 y X conserva 44.

En Markdown y en TeX comparé todas las diferencias textuales y, por separado, las 1046, 136 y 74 fórmulas destacadas respectivas, que coinciden literalmente con las copias en cada formato. Inspeccioné páginas renderizadas en memoria por muestreo, sin recompilar. Verifiqué que se resuelven los destinos internos de los PDF, con 3127, 430 y 249 anotaciones internas, respectivamente. En I los destinos de [58] y [87] están en las páginas 120 y 220. En X se conserva el enlace a DZ v3, página 4, y se eliminó el del teorema de la página 5. Las remisiones al tomo XX se leen por número de capítulo.

**Fuentes de la comprobación.** En *manuscrito_barreras.md* 6a74209ae324c3a6 cotejé [376] 89ecd94953beeeac y [377] 85384874a7160103 con *revision_376.md* 74b4ca0223cc15f0 y *revision_377.md* 444b18cf3d202220. Las 9 y 21 fórmulas destacadas se conservan al normalizar espacios y la posición de las etiquetas. También contrasté [388] 08ab770af0269c3f con *revision_388.md* db5b1f3517f9db41 para el alcance de portada.

Las notas sueltas [58] f7c333c22a9025e0, [290] 4fbb368284592d60 y [360] b4cedc222cc6b988 documentan el corte anterior. Para citar la reparación hay que usar los textos integrados. Otros controles relevantes fueron [87] 05b957ece069efd0, [209] a5a137f18955c4ec, [285] 4357eff51d482a00, [288] 3b68188679ed1aad, [289] 9b4c417df89128ae, [325] 9c3bed007210d13f y [326] 4381f4a96a32cd89.

Consulté en sólo lectura la auditoría de densidad fija. En *revisadas/* las versiones de 70, 71, 72 transición y 73 con sufijo v1 son 1cf4752eab6f1feb, 34052a0a5bb94c28, facb095b5bc658a2 y f04608ef9a2e3e78. Las de 72 transición y 76 con sufijo v2 son d8bd38640c61e425 y bb6651588ec38893. La de 72 unicidad v1 es 6343eccc7c41dc28. En *prueba/* cotejé 70 interfaces 8ad3c73df092a908, 72 transición cc2807d43605314c, 74 OSBD a6be33d5442d2f38, 75 tubos b8f4c029dc71e30d y 76 conclusión 0b8d03a06fbd66ef. La consulta del estado de la revisión corresponde a *OBJECIONES.md* 2645e940674688a3, *DICTAMEN.md* 1311d3b61c01cb19, *DEPENDENCIAS.md* dddb292947183643 y *RUTAS.md* 46373f4bbd8f30eb. El control de las dependencias de A09 aquí se limita a la sustitución de la identificación conjunta.
