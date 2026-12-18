# Revisión independiente de [320] · Dos exteriores y conectores

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [320](320_dos_exteriores_y_una_muestra_de_referencia.md), SHA-256 fbbac1273ed2462d101efc98c6e8e28836077dc25c6ebc05bc5626cd5ba1db7c. Se sostienen (1)–(3) y las hipótesis de referencia de [319, §4]. Frente a la primera versión 1d17bf308e349c4c, las precisiones de §3 distinguen correctamente centros geométricos y sitios redondeados. No encontré una brecha restante.

## 1. Entradas y ley de la referencia

Tomé [319, (4) y §4](319_sustitucion_en_una_celda_y_dos_inserciones.md), 651f97611050334e, como hipótesis. Contrasté [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b, [288, (1)–(2), §§3–4](288_compacidad_del_campo_con_escala_de_radio_finito.md), 3b68188679ed1aad, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, [312, §1](312_reunion_y_premios_con_precision_prescrita.md), dc5c2156690227fc, [313, (1)–(2)](313_conexiones_desde_cualquiera_de_las_puntas.md), 30c2058adeddd99b, y [318, §§1–4](318_las_celdas_y_sus_datos_exteriores.md), 32f6ab8406b10f66. Las versiones abreviadas son prefijos SHA-256.

Cotejé en lectura [46, líneas 2–70](../../avances/auditoria_kpz/prueba/46_conectores.md), 56a738f6d3dae284, y [la revisión de hileras, líneas 15–48](../../avances/auditoria_kpz/lecturas/hileras.md), 2ef81756731b3174. Las versiones coinciden y la revisión es favorable para esa parte. Las cotas uniformes aquí usan las escalas de [307], con velocidad reducida uno. En el paso de [313] al fondo de [318] el exponente disponible en el eje es $1/4$, suficiente para $\theta/2$.

Fijo dos exteriores que satisfacen las condiciones de datos y [318, (6)], en los índices comunes de $n,n'$. Se entienden las versiones usuales de esos exteriores, con las exclusiones nulas de simplicidad, evolución definida, conos finitos y ausencia de marcas en los cortes deterministas. A precio y tamaños fijados hay sólo una familia numerable de celdas y cortes de las opciones y de las hijas. Las posiciones $T^\pm$ de cada ambiente se eligen en una malla finita por un orden fijo. Toda fecha del sorteo se elige antes de ver los interiores.

Una traslación de épocas reducidas por $hS$ y de transversales por $k d_j$ entre celdas desplaza las filas por el entero $hS+k d_j$. Conserva las dos caras, el redondeo, el cobro y el centro afín. Al copiar los relojes de la región compartida y sortear las otras partes independientemente, cada recinto tiene su ley de Poisson de intensidad $M^2$ por fila en tiempo reducido **dado el par de exteriores**. En particular la probabilidad de fallo del fondo efectivo en cada ambiente es $\le p_0$ por la integral de [318, (6)]. Esto vale también al evaluar las condiciones en exteriores de procedencia marcada. El argumento construye un acoplamiento nuevo de rellenos ordinarios. No requiere identificar la ley condicional del interior que originó la selección de una celda marcada.

Para un conector se completa el interior con relojes ordinarios nuevos en la parte espacial exterior, y si se usa una ampliación temporal se la llena asimismo con auxiliares. Condicionalmente en el par de exteriores se obtiene Poisson ordinario en todo el dominio ampliado. En la losa media las dos copias admiten **una misma** completación bajo la traslación. Esta propiedad no se afirma para los demás conectores. Ni los éxitos de las completaciones ni los de los dos fondos efectivos necesitan independencia mutua.

## 2. Reunión y separación final en la losa media

Por [307, (1)] se tiene $R_{2aS}/R\ge c(2a)^{2\Theta}$. Se elige $d_2$ para que $2e_a=2d_2a^{2\Theta}$ sea a lo sumo la mitad de esta cota. A $a$ fijo y $S$ grande queda holgura para una fila de ajuste del marco. [312, §1] se aplica con radio dos y premio uno a duración reducida $2aS$. Así $p_c$ se fija antes de $a$. El piso en unidades de la madre es $B_{2aS}/B>0$. Sólo se usa su signo. Se dispone de una coincidencia simultánea de todos los óptimos exactos en el tercio medio, más fuerte que una colección de encuentros por pares.

Para [313] extiendo la completación central a duración $4S$. Escribiendo $\Delta'=\Delta+1/S$ y $D'$ para la oscilación en unidades de $R$, se tiene $\delta=\Delta'/4$ y la oscilación en sus unidades es $D'R/R_{4S}$. La multiplicación por $B_{4S}/B$ deja como coeficiente de $(\Delta')^{-\theta}D'$ el valor
$$
                   k\,4^\theta B/B_{4S}\ge c_1>0.
$$
Por $\Delta'\le5$ se tiene $(\Delta')^{1/4}\le C(\Delta')^{\theta/2}$. La posición del peso se ajusta por un factor acotado. El mismo cálculo sirve en el enlace de signo opuesto en su punta prescrita. Por eso, una vez dado $p_0<p_c/100$, se puede fijar $L$ para los dos fondos efectivos y el auxiliar central, con coeficiente de descuento común positivo, antes de fijar $a$ y sin depender de $W$.

Se toma $a$ pequeño según [319, §4] para ese descuento. En reunión y éxito de los fondos, cada ganador auxiliar pedido queda en $|x|<1/8$ por [319, (4)] aplicado al original sin cambios. Es un competidor efectivo en ambos ambientes. Sus ganadores tienen entonces premio no negativo y el mismo confinamiento, así que vuelven a ser competidores auxiliares con idéntico premio. Esto prueba la igualdad de valores y de conjuntos de ganadores, incluidos los empates. El punto común pertenece al interior de la celda madre, pues $w/2>1/4$ y $|s_0|+a<1/2$.

Con $r_0<e_a/10$ dos salidas de signo distinto distan al menos $2e_a-2r_0-1/R>e_a$ para $S$ grande. Se descuenta del piso cero el techo del prefijo, acotado por $C_L$ por [318, (7)] con la punta inicial. El premio de cada tramo final es $\ge-C_L$. Usando el techo con la punta final, su oscilación queda acotada por $C'_L(2\beta+1/S)^\theta$. Se elige $\beta<a/10$ para que la suma de las dos oscilaciones sea menor que $e_a$ a $S$ grande. La separación incluye las dos caras. La elección deja el tercio medio a distancia mayor que $\beta$ de ambos bordes de la losa.

## 3. Conectores de borde

La duración normalizada del inicial es $2+s_0-a-\sigma$, en un compacto separado de cero. Para salida $|y|\le1$ y entrada $x$, el techo aplicado en $y$ da
$$
             f(x)+U\le D(1+|x|)^{3/4}+C_L-k(|x|-1)^+ .
$$
El enlace hacia $y$ satisface la desigualdad de signo opuesto y el techo en el mismo sitio. Sumando ambas cotas, su oscilación es acotada y su entrada pertenece a un compacto fijo. [318, (3)] acota allí $f$ también por abajo. De este piso uniforme y del techo se deduce un único compacto de entradas suficiente para todas las salidas indicadas. Se fija así $A_0$ para $|V|$ y también para $0\le M^\nu\le A_0$ por el fondo central antes de elegir $m$. Sólo los $M^\nu$ son necesariamente comunes.

La duración del último conector es $b-\sigma\in[b/2,b]$. A $S$ grande según un intervalo compacto de $b>0$ su corrección por $1/S$ es comparable con $b$. Si $h=|z-y|>\zeta/2$, el precio más el premio es a lo sumo
$$
              C_{D,L}b^{\theta/2}+D(2+D+h)^{3/4}-k b^{-\theta}h .
$$
Se usa $|z|\le D+1$, tomando los radios pequeños. Los dos términos positivos más $D+1$, divididos por $h$, están acotados uniformemente para $h\ge\zeta/2$, $b\le1$. Esto garantiza techo menor que $-D-1$ para todo $b$ en un intervalo positivo pequeño. En $h\le\zeta/2$, la distancia a $T^\nu$ es a lo sumo $\zeta/2+r_0+O(1/R)<\zeta$. Hay acceso futuro y oscilación de precio $\le\lambda$ por la hipótesis exterior. El techo de premio queda $\le\lambda$. Para el piso se usa el enlace hacia adelante desde $z$, de premio $\ge-\lambda$ y oscilación $\le C_{D,L}b^{3\theta/2}$ por los dos signos en $z$. Así termina en la región próxima. Se obtiene (1) para ambas listas y ambos signos incluso con margen respecto de $3\lambda$.

## 4. Penalización, premios entre centros y elección de fechas

La diferencia geométrica $z_l^+-z_l^-$ interpola entre $2e_a$ y $T^+-T^-\ge d$. Al redondear cada sitio puede perderse $1/(2R)$ por punta. Por tanto la distancia entre sitios del mismo nivel es al menos $d_1-1/R$ y entre radios opuestos de niveles consecutivos es al menos
$$
                   d_1-2r_0-C_D/m-1/R\ge d_1/2
$$
con $r_0<d_1/20$, luego $m$ grande y finalmente $S$ grande. Las dos precisiones de las líneas 43 y 45 son correctas. La duración del conector es $t=S((2-b-s_+)/m-\sigma)\asymp S/m$ para $\sigma$ pequeña. Por [318, (7)] el cruce cuesta en premio a lo sumo
$$
                C_{D,L}m^{-\theta/2}-k m^\theta d_1/2 .
$$
Se logra (2), incluido el término $-2A_0$.

A igual signo la diferencia transversal en filas es $\le C_D R/m+1$. Trasladando la fila inicial a cero, el desfase respecto de la velocidad uno en unidades del conector es $\le C_D(m^{-1}+R^{-1})m^{2\Theta}$, acotado independientemente de $m$ al requerir $R\ge m$ y usar $2\Theta<1$. A cada pareja de centros condicionada por los exteriores se aplica [287, (1)] en la completación ordinaria. La excepción por falta de acceso se suma aparte porque el momento usa el piso. Por [307, (1)] el fallo total por pareja está acotado por
$$
 C_D e^{-d M^2t}+C_{D,h}(B_t/B)^h\le C'_{D,h}m^{-h\theta} .
$$
Para la última desigualdad se toma $S$ suficientemente grande después de fijar $m$. Eligiendo primero $h\theta>2$ se puede hacer $4m$ veces la última cota menor que $p_c/100$ al fijar $m$. El umbral de $M$ puede depender del orden. Los sitios de prueba se fijaron antes de observar los puentes. El costo no exige unión sobre todos los puertos de la malla.

A $\sigma=0$ las fechas de una opción son $s_0-a$, $s_0+a$ y las interpolaciones hasta $2-b$. Sus gradientes respecto de $(s_0,b)$ son $(1,0)$ o $(1-l/m,-l/m)$ y ninguno se anula. Las opciones siguientes pueden evitar toda fecha ya fijada pues se excluyen finitas rectas en un rectángulo con interior. Si la separación mínima entre opciones es $g>0$, las losas se desplazan o extienden a lo sumo $\sigma$ por fecha. Basta $\sigma<g/4$ para guardar $\sigma_0=g/2$. La condición de [318, (8)] sobre una lista finita prefijada permite elegir una opción común por intersección de dos subconjuntos de tamaño al menos dos en tres. Para (3) basta cualquier opción elegida antes del sorteo a partir de los exteriores. No se necesita éxito simultáneo en las tres opciones.

## 5. Módulo, realizabilidad común y probabilidad

Una vez fijos $a,\beta,m$ y los intervalos de fechas y de $b$, todas las duraciones necesarias para [288], incluidos los prefijos de longitud al menos $\beta/2$, tienen una cota inferior positiva en unidades de $S$, uniforme al disminuir $\sigma$. En coordenadas de la madre se aplica [288, (1)] con $T=S$, trasladando el origen a $(t_C,t_C+x_C)$ en tiempo reducido y fila. La fila exacta en cada corte se recupera con la coordenada espacial $x/2$ del campo. El factor dos no cambia el premio $U$. Una ampliación fija del compacto permite tratar ambas caras de los cortes variables manteniendo fijas las filas al aproximar desde cada lado. En cada pareja de filas las listas admisibles se estabilizan lateralmente por finitud local.

El acceso simultáneo de [288] permite quitar el piso. El ajuste de la interpolación y el error uniforme de (2) de esa nota dan a costo arbitrariamente pequeño un piso uniforme y un radio de módulo $\varepsilon_0$ para los premios crudos. Se puede tomar el error uniforme menor que $\varepsilon_0/4$ y el módulo de la interpolación menor que $\varepsilon_0/2$ en el radio pedido. Se eligen $r_0,\rho_0$ con holgura para los dos redondeos y para la distancia entre dos parejas de puntas, además de las restricciones previas. Los controles son simultáneos en los compactos, por lo que valen para los sitios que surjan al renovar las losas breves o ajustar un extremo del prefijo.

Para puntas en un compacto $[-K,K]$ y piso auxiliar $-A$, [313] en la extensión ordinaria acota la oscilación de **todos** los óptimos auxiliares mediante el techo $C_K-kD'$, tras acotar el control aleatorio. Se cubren los finitos conectores de ambas muestras y los prefijos del medio con fallo adicional total $<p_c/10$, incluyendo los controles de [288]. Se toma $W$ mayor que el compacto obtenido y que los otros mínimos de §4. Un camino efectivo que alcance $|x|\ge W$ tiene oscilación al menos $W-K$ y premio a lo sumo $C_{K,L}-k'(W-K)<-A$ aumentando $W$. El auxiliar es realizable en los relojes interiores y ningún ganador efectivo puede salir, ni siquiera empatar fuera. Se conservan los valores y los módulos. La maximización sobre una misma lista compacta de entradas preserva el módulo de salida por la desigualdad entre máximos, sin regularidad de $f$.

En particular los prefijos centrales se pueden realizar dentro de la misma región compartida en ambas copias. Los conectores restantes son realizables en su respectiva referencia. No se exige que $U_l^\nu$ sea común a los dos ambientes. El orden de elección es compatible con [318, §4]. El radio $W$ se fija con constantes independientes de $W$, antes de imponer la validez de los exteriores concretos. Las opciones y el número de pruebas de premios locales se fijan antes del costo $\pi$ y la duración final $\sigma$. Los umbrales de escala se toman al final. Para usar después [319, (5)] se requiere además la geometría de la hija, $q$ suficientemente pequeño según los parámetros ya fijados y sus pruebas locales (1)–(2).

La reunión central tiene probabilidad condicional al menos $p_c$ dado el par de exteriores. Al restar los fallos de los fondos efectivos, del fondo auxiliar medio, de los premios entre centros y de los controles auxiliares restantes se obtiene
$$
       p_c-2p_0-p_c/100-p_c/100-p_c/10\ge p_c/2 .
$$
Ningún fallo se estimó condicionado en la reunión. Tras un nuevo sorteo en las losas breves subsisten los controles que sólo consultan los conectores y sus subintervalos. Sería injustificado conservar sin otra prueba un techo global sobre caminos que atraviesen una losa renovada. [320] limita expresamente el uso posterior a los conectores.
