# Auditoría integral de la inserción y del paso inductivo en ley

**13 de diciembre de 2026. Dictamen favorable para el paso a [55], con las precisiones de alcance de §§2.5, 7.2 y 11.** Revisé las pruebas directamente, sin tomar como insumo los dictámenes de las notas. No hallé una pérdida del tamaño de la diferencia de leyes ni una dependencia circular en el rango que se usa. La conclusión matemática es una implicación a partir de las entradas enumeradas abajo. Las principales verificaciones que sostienen ese dictamen son la variación sobre clases enteras de niveles, la condición de margen después de restringir los corredores en las dos copias, la calibración de **un solo** sistema de todas las longitudes y la absorción de los centros usando el error de la altura total.

El §2.5 explicita el requisito de posición de la ventana en [41] y da un argumento adicional si sólo se impone el margen. El §5.3 da otra comprobación de la cola necesaria al usar fracciones pequeñas. Los §§7–10 reconstruyen el cierre, incluidos el orden de las constantes y los pasos que deben hacerse después de tomar el límite superior en la pendiente. En §11 separo el contenido de la conclusión puntual de las exigencias de un resultado para campos.

## 1. Alcance de la revisión y reglas para las cuatro pruebas

### 1.1. Versiones y entradas

Se auditaron [39](39_pruebas_de_distancia.md), [41](41_insercion_sin_recorte.md), [42](42_una_cara_larga.md), [48](48_ventanas_en_productos.md), [49](49_propagacion_fuerte.md), [50](50_cierre_centros.md), [51](51_ventanas_grandes.md), [52](52_productos_separados.md), [53](53_calibracion_interior.md), [54](54_cierre_en_compactos.md) y la deducción de [55](55_comparacion_en_ley.md). Sus prefijos SHA-256 en ese orden son f8844591bc9a, ce81bac5313d, df0b564c5179, 7e4691fbbcfe, 73fe6a38795c, 793921d59ea8, 87a3cf7d4373, da1565b98870, 453c0c0a53be, 097975b97780 y fc2ca46c6b59. Uso [44](44_base_de_la_induccion.md) y [46](46_tubos_y_cortes.md) en sus versiones elementales 6534cdb4576a y 06194ba0dadb.

Distingo los insumos de las implicaciones revisadas aquí.

* Para una salida después de un factor libre uso la compacidad en variación total de [28](28_suavizado_browniano.md), §§1 y 3, incluida la variante con escala variable en un compacto de $(0,\infty)$. En §7 vuelvo a deducir la cancelación de [29](29_varias_sustituciones.md), §§2–3.
* De [30](30_caras_brownianas.md), §1, uso orden de incrementos, leyes y la independencia a un sitio determinista. De [31](31_pisos_en_el_maximo.md), §§1, 2.1 y 5, uso la descripción de la primera línea, el control de oscilaciones y (6). De [38](38_probabilidad_intervalo.md), §§1–2, uso (1) y la versión para escalas comparables. No supongo independencia del evento de comparación con los incrementos que lo certifican.
* De [33](33_factorizacion_entrada.md), §5, y [34](34_serie_browniana.md), §§1–3, uso la factorización y el ensayo signado de dos puentes (7). Verifico el empalme con [35](35_ventanas_de_primera_variacion.md), §§2–6, sin asumir una primera variación para núcleos completos. De [36](36_inclinacion_de_la_hoja.md), §§1, 4–6, uso las estimaciones de los escalares, la curvatura y la monotonía. En §4 compruebo qué se calibra y con qué costo.
* De [44], §§2–6, uso composición cruda, viabilidad, base, cotas brownianas y gruesas. De [45](45_momentos_por_franjas.md), §§1 y 5, y [46], §§1, 2 y 5, uso momentos, orden, tubos, incrementos y copias independientes en sus dominios. De [47](47_perfiles_y_compactos.md), §3, uso el acoplamiento cualitativo de **una** salida. Rehago la parte de [43](43_consistencia_de_centros.md), §§2–5, empleada en [50].
* Para las hojas acepto los insumos de [DOV] tal como se invocan en esas notas, en particular Teo. 1.3, Lema 9.1 y Prop. 10.6. Esta auditoría es local a la interfaz, sin una nueva verificación bibliográfica de los teoremas externos.

En todo el informe $Q$ indica la ley con visitas con piso **después** de optimizar en la franja, $P$ la libre browniana, y $\Delta$ la diferencia $Q-P$ de esperanzas. En los lemas abstractos sólo importa la pareja de leyes. Las entradas y los umbrales se fijan antes del muestreo, salvo condicionamientos que preserven las leyes indicadas. Las afirmaciones uniformes valen para cualquier sucesión de esos datos. Si se necesita un evento simultáneo para datos elegidos con el ambiente, se indica el argumento que lo da.

### 1.2. Dominio, integrabilidad y condicionamiento

Sean $M_K=f\star K\star g$, $p_0(x,y)=-(x-y)^2$, $m=f\star p_0\star g$ y $\Phi_b(s)=(s-b)_+$, con $\Phi_{-\infty}(s)=s$. Los perfiles semicontinuos superiores pueden tener saltos y valer $-\infty$. Si sus máximos son reales y $K$ es finito acotado, en un producto de factores con ventanas de corte no vacías vale
$$
 \left|M-\max f-\max g\right|\le \sum_i\|K_i\|_\infty .
$$
Basta tomar las dos puntas donde se alcanzan los máximos y cualesquiera cortes permitidos para la minoración. En un máximo de varias alternativas se resta el mayor de esos centros. En consecuencia los costos en diferencias son uniformes hasta para datos arbitrariamente negativos en una parte del soporte. El paso al umbral de media en pruebas de diferencia se justifica restando un valor determinista de la prueba antes de enviar $b\to-\infty$, por dominación Lipschitz.

La composición con restricciones cerradas en cortes conserva semicontinuidad superior por extracción de maximizadores. Los sucesos de que **alguno** de varios cortes toque un cerrado son uniones finitas de cerrados. Esto permite escribir aumentos de perfiles como máximos y usar (U). Para la medibilidad sirven los hipógrafos de [29, §1]. Por ejemplo, para dos funciones finitas sobre el mismo compacto, que exista un punto con $K(x)-K'(x)>a$ se prueba mediante niveles racionales $v$ con $K(x)\ge v$, $K'(x)<v-a$. En el producto de hipógrafos y argumento ésa es la intersección de un cerrado y un abierto, unión numerable de cerrados. Proyectar cada cerrado sobre los datos conserva el carácter cerrado por compacidad del argumento. Esto cubre también la igualdad de restricciones, aunque una malla sola pueda perder un pico de una función discontinua. Los intervalos de los ensayos se toman deterministas o se fijan al condicionar en entradas ajenas al factor. Las leyes de los factores son medidas de probabilidad antes de expandir sus diferencias.

### 1.3. Las identidades que conservan el factor pequeño

Escribo $F(R)=eR^p$, $T(R,D)=C_*eR^p(1+D/R^\rho)^{-h}$ y $U_0(R,D)=C_H(1+D/R^{\rho_0})^{-H}$ para las cotas de [39, §§1–2]. Las dos identidades decisivas son
$$
 \Phi_b(Z\vee V)=\Phi_b(V)+(Z-\max(b,V))_+,\qquad
 (b-Z)_+=\Phi_b(Z)-Z+b
$$
con la segunda para $b$ finito. Si $Z$ y $V$ son independientes bajo cada ley, cambiar uno por vez da (5) de [39]. La independencia debe incluir todo el bloque que queda en el umbral. En particular una prueba de dos copias toma la diferencia entre $Q\otimes Q$ y $P\otimes P$.

Para pasar de $Z$ a $\widehat Z$ en presencia de $V$, descomponer la diferencia del producto como
$$
  (Q_Z-P_Z)\otimes Q_V + P_Z\otimes (Q_V-P_V)
$$
y análogamente para $\widehat Z$. En el primer término se fija $V$. En el segundo se elige bajo la ley fija un acoplamiento de $Z,\widehat Z$ independiente de $V$. Al cambiar la ley de $V$ se cancelan las constantes que dependen sólo del umbral. Si $\Pr(Z\ne\widehat Z)\le\pi$, el costo completo es a lo sumo
$$
 \sup_s|\Delta(\Phi_s(Z)-\Phi_s(\widehat Z))|
                  +2\pi\sup_s|\Delta\Phi_s(V)|.                 \tag{A1}
$$
Esto demuestra [39, (6)] incluso si el bloque $\widehat Z$ usa varias copias. Desprender grupos de uno en uno da (7) si cada corte conserva el déficit de cruces **en la lista en que se aplica**. Para dos supresiones en copias ya independientes, se paga
$2T(R,D)+4F(R)U_0(R,D/3)$ aplicando (A1) dos veces. La norma $<D/2$ asegura que las opciones suprimidas no ganan respecto del máximo de referencia de la copia respectiva. Cambiar el orden del telescopio usando el mismo factor independiente es legítimo. El mismo argumento da los costos triviales $\le3F(R)$ para las tres pruebas fuertes, con dos aplicaciones de (B) en la parte independiente de (S).

Hay un contraejemplo elemental a una operación tentadora. En un solo punto tómense $P=\delta_0$ y $Q=(1-e)\delta_0+e\delta_1$. La distancia básica es $e$. En el acoplamiento natural **todo** el costo de la media se concentra en el fallo de probabilidad $e$. Multiplicar esa probabilidad por la distancia básica daría $e^2$. Para ganar el factor de probabilidad aquí hará falta fijar exteriores sin cambiar la ley probada, usar (A1) o pagar una excepción absoluta menor que el error final. Esta distinción se usa en las cuentas siguientes.

### 1.4. Cambio de centro, saturación y cobertura

Sumar al núcleo una función afín de norma $L$ altera cada máximo en $\le L$, también usando el máximo de dos copias. Para (C), (U) y (S) se evalúan las dos versiones con las mismas muestras. Si $L\le D/8$ y $\|K-p_0\|\le D/4$, las colas son nulas, el testigo de valor $m$ sigue venciendo a todas las opciones descartadas y ningún cruce gana. En (S) se exige además igualdad de las restricciones interiores con las copias. En ese acierto la diferencia entre el máximo común y el independiente se anula para las dos versiones. En el fallo se paga a lo sumo $2L$ en la variación de la prueba. Para $D<8L$ y $L\le1$ basta el costo trivial y se pierde una constante fija en el peso de cola. Se obtiene [39, (8)] con constantes independientes de cómo se llegó a $L\le1$. Para un cambio de norma $\le Jr$ en un intervalo de longitud $r\ge1$ se puede sumar
$$
        C Jr(1+D/r^{\rho_0})^{-H}                               \tag{A2}
$$
a las cotas fuertes previas cuando $JR_e\le1$. En (S) esta suma triangular se hace sobre **las leyes completas**, conservando el mismo centro en las dos copias.

Si la cota de norma se tiene a todos los niveles, su segundo momento da una norma $L^2$ de tamaño $C R^{\rho_0}$. Para (U) y (S) el máximo determinista es el mismo antes y después por las hipótesis de déficit. Restar su prueba da un costo de tamaño $C R^{\rho_0}$ en $L^2$. Cauchy–Schwarz en el fallo de la igualdad, o en la activación de una cola, da [39, (9)] con exponente $H/2$. Si se omitiera ese centrado la cota dependería de la altura arbitraria de los perfiles.

Finalmente, para la cobertura de [42, (1)] se retiran de cada perfil todos los argumentos exteriores a la unión de los intervalos de su lado. Como alternativa descartable del izquierdo sirve
$$
      f_0(x)= f(x)\wedge\big(m-D-\max_y\{g(y)+p_0(x,y)\}\big).
$$
El máximo es continuo en $x$ por continuidad uniforme de $p_0$. Se recupera $f$ como máximo del retenido y $f_0$, también si hay saltos en la frontera, y análogamente para $g$ usando el $f$ original. Se paga una (U). Se eliminan rectángulos que no tocan la región de valor $\ge m-D$. Los cruces restantes quedan por debajo de ese nivel. Al desprender un extremo distinto del que contiene un testigo de $m$, (S) cuesta $T$ y la prueba del par independiente se acota por la suma de la prueba del desprendido y la del resto, por condicionamiento en el otro máximo. La recursión en el resto conserva el testigo. Se obtiene $jT+\sum_i F(R_i)$ para $j$ rectángulos. La cuenta compara **tamaños** de pruebas y por eso no requiere el costo de error adicional de (A1). En [41] sí se debe comparar dos diferencias y allí reaparece ese costo.

## 2. [41] desde las pruebas signadas hasta el ensayo de puentes

### 2.1. Cortes de nivel

Trabajo primero en unidades de la pieza. Sean $b_i\asymp N$ las escalas de las dos caras, $\epsilon\in[N^{-1/2},N^{-\sigma}]$, $B=\delta/\epsilon$, $L=\epsilon^{-2}$ y $R=|I|\le KN^2\le N^3$, con $K$ polilogarítmico. El margen de [41, (2)] obliga a $R>6N^2$. Para $a=|y-x|$ cada cara tiene, salvo fallo arbitrario, oscilación a lo sumo $K\sqrt{1+a}+Ka/N$ entre esas puntas, simultáneamente por [30, (1)] y reflexión sobre una familia polinómica de intervalos enteros agrandados. Por tanto
$$
 H(x)+C_r(y)+p_0(x,y)
      \le Y(x)\wedge Y(y)+B/20-a^2/2,\qquad Y=H+C_r .
$$
En efecto el supremo del exceso sobre $a^2/2$ es polilogarítmico, mientras que $B\ge\delta N^\sigma$. La diagonal da $Y_*\le m\le Y_*+B/20$, $Y_*=\max_I Y$. Si $D=B/4$, entonces $D/R^\rho\ge c_\delta N^{\sigma-3\rho}$ y $(\sigma-3\rho)\min(h,H_*)\ge70(p+10)$. En particular
$$
 T(R,D)\le C e\pi,\qquad U_0(R,D/3)+U_0(R,D)\le C\pi,
                    \quad \pi=N^{-20(p+10)}.                   \tag{A3}
$$
Se ha incluido ya la potencia $R^p$ en la primera cota. Todas las leyes en este cálculo están condicionadas en las dos caras y las entradas. El núcleo de la pieza debe conservar su ley en ese condicionamiento.

Sea $F_J$ la distribución del máximo completo y $\widehat F_J$ el producto auxiliar de [41, §3]. La condición de celda libre es $\max_{\rm celda}Y\le t-B$. Al variar $t$ hay $\le C(1+R)$ clases de partición fija, aun con empates. En una clase, para un máximo $Z$ de ley fija, se tiene
$$
  \int_a^b\Delta\Pr\{Z\le t\}\,dt
                 =-\Delta\Phi_a(Z)+\Delta\Phi_b(Z)              \tag{A4}
$$
donde $\Delta\Phi$ denota la diferencia de esperanzas. En consecuencia no se necesita una distancia puntual entre funciones de distribución. Para cada intersección con $[z,\infty)$ verifico los cuatro regímenes.

1. Por debajo de $Y_*-B$ el producto auxiliar se pone en cero. La integral de la diferencia de las distribuciones completas se controla en los dos extremos con (C) inferior, usando la primitiva $\mathbb E(t-M)_+$.
2. Hasta $Y_*+B/2$, con $t\ge Y_*-B$, todo par que toca una celda libre tiene valor $\le t-19B/20\le Y_*-9B/20$. Al suprimir los dos conjuntos de celdas libres se usa (U) una vez con margen $D$, permitiendo doble inclusión en los extremos. Una serie contiene un testigo de $Y_*$. Entre dos series distintas se paga al menos $L^2/2-B/20$ de déficit respecto de $Y_*$, y el hueco es $\ge L\ge\sqrt D$. Al separar $j$ series se conserva el testigo en la lista activa, eligiendo siempre otro extremo para desprender. Se aplican (S) en la lista y (A1) con el máximo de las copias ya desprendidas. Por (A3) el costo para un umbral fijo es $\le C(j T+j^2 F(R)\pi)$ incluida la supresión. Se pasa a la integral con (A4).
3. Entre $Y_*+B/2$ y $Y_*+B$ cada referencia de serie y la completa son $\le Y_*+B/20$. Sirve (C) superior. Al cambiar la ley de cada una de las series independientes el umbral sólo puede subir. El costo por extremo es $\le(1+j)T$, incluso con producto vacío.
4. Por encima de $Y_*+B$ el producto vale uno para ambas leyes. Basta una (C) superior.

Como $j\le N^3$ y $F(R)\le e N^{3p}$, la suma en clases y extremos es $\le C eN^{-6}$. El signo de (A4) es el opuesto al usado al integrar una cola superior y desaparece al tomar el módulo. Resulta [41, (7)] con el factor $e$. Para el suceso donde falla la geometría se usa (B) en el máximo completo y (A4) en las series, sumando un número polinómico de pruebas, siempre con factor $e$. Las excepciones de las caras se permiten de potencia arbitraria.

### 2.2. La variación de los dos lados

El telescopio del producto auxiliar deja $P$ antes de una serie marcada, $Q$ después y $Q-P$ en la marcada. Fijar su primera celda y su longitud $l$ impone un intervalo de niveles al cruzar las condiciones de no libertad de sus celdas, libertad de las vecinas si existen, $t\ge Y_*-B$ y $t\ge z$. Los extremos aislados no inciden en las integrales. El lado izquierdo completo y el derecho completo tienen ahora dominios fijos. En particular incluyen las celdas libres adyacentes, si existen.

En una clase de partición fija de un lado, acoplo las restricciones del núcleo único a los $j$ cuadrados de sus series con $j$ copias independientes. Para hacerlo basta separar el primero y la envolvente del resto, proyectar sobre las restricciones y repetir para la ley marginal del resto. La distancia en variación total cuesta $\le Cj\pi$ por el triángulo. Se puede usar acoplamiento maximal de las restricciones y completar el núcleo único por desintegración, o conservar el núcleo completo al inicio y condicionar en las restricciones al construir las copias. Así se dispone también de su norma en el cuadrado del lado completo.

La probabilidad de falla conjunta, incluyendo $\|K-p_0\|>D/3$, es $\le C(1+j)\pi$. En el acierto, **para todo $t$ de esa clase**, las opciones descartadas están por debajo de $t$. Para un cruce se usa $Y_*+B/20-L^2/2+D/3<Y_*-B$. Para una opción que toca una celda libre se usa $t-19B/20+D/3<t$. Así el indicador del máximo en las series independientes coincide con el del máximo en el lado completo. El argumento vale aun cuando el máximo global de las caras esté en otra parte. Si no hay series, el primer indicador vale uno.

Cada uno de esos indicadores es monótono en la clase. El supremo de la diferencia de sus esperanzas es a lo sumo la probabilidad de fallo y su variación es a lo sumo el doble, pues en cualquier partición de niveles se puede usar el **mismo** acoplamiento y luego promediar la suma de incrementos absolutos. Al pasar a la clase contigua los saltos de la diferencia se pagan con los supremos de ambas clases, usando límites laterales. La distribución del lado completo sigue siendo la misma a través de todas las clases. La variación del producto de probabilidades de ese lado queda acotada por
$$
                 1+C(1+R)^2\pi .
$$
Dos lados cuestan una suma de esas variaciones al ser los valores $\le1$. Una cota pequeña sólo en supremo para distribuciones dependientes de $t$ no habría dado este resultado.

La primitiva de la diferencia de distribuciones en la serie marcada cuesta $\le2e(lL)^p$ en cualquier subintervalo por (A4). La integración por partes da costo $Ce(lL)^p$ para esa longitud. Por el argumento de [35, §3], las series son de longitud polilogarítmica salvo fallo arbitrario. En efecto, en $J$ celdas consecutivas de la escala reescalada la variación total de las dos correcciones monótonas respecto de los movimientos inferiores es $\le K\sqrt J$ en el acierto. Aquí $K$ se fija antes del grado de $J$. Si todos los máximos de celda de $Y$ caen en una banda de anchura $2\delta$, en al menos $J/3$ pares disjuntos consecutivos los dos máximos del movimiento de varianza cuatro deben distar $\le3\delta$. Para cada par la reflexión en la segunda celda da probabilidad $\le C\delta$, y los ensayos del movimiento solo son independientes entre pares. Se suman los subconjuntos y los inicios posibles antes de imponer la comparación con las caras. Una elección de $\delta$ fija pequeña y luego de $J$ suficiente da lo pedido. Se recupera [41, (8)] con costo $K e\epsilon^{-2p}$ por inicio. Sin este buen suceso se mantiene la cota determinista $CeR^p(1+R)$ por clases, incluso para caras continuas recién remuestreadas.

### 2.3. Qué se condiciona al remuestrear

En unidades de celda,
$$
 M=N\epsilon,\quad M^2=N^2/L,\quad
 \bar H(u)=\epsilon H(Lu),\quad
 \bar C(v)=\epsilon C_r(Lv),\quad
 d=e\epsilon L^p=e\epsilon^{1-2p}.
$$
Así $\sqrt N\le M\le N$, las razones de escala de las dos caras respecto de $M$ están en $[c,C]$ y la varianza de sus puentes sigue siendo dos. El margen de [41, (2)] contiene el requerido en [35, (1)]. Se puede usar un horizonte fijo menor en las coordenadas comunes para [31, (6)] como en [38, §2]. El corte inferior del producto auxiliar equivale a $\min X\ge-2\delta$ para $X=\bar t-\bar H-\bar C-\delta$. Si $W_1=\bar H-\bar C$, exigir un par interior bajo el umbral equivale a
$$
       2D(u,v)\le2\delta+X(u)+X(v)+W_1(v)-W_1(u).
$$
Aquí $D$ designa el núcleo en la celda. La prueba de [34, (1)] cuesta $dl^p$ en toda longitud que pueda aparecer en el intervalo. Para longitudes mayores sólo hace falta la cota exponencial de [34].

Vuelvo a justificar el paso de [35, §§4–6] que importa al retirar el alcance finito. Para una marca determinista y un radio admisible $q$ se fijan en cada cara las líneas inferiores y la primera fuera del interior de la ventana, incluidas las dos puntas. El máximo hasta la segunda línea no usa la primera línea. El valor inicial $u$ del regulador $H-A_1$ está determinado en el extremo de entrada en su orientación. Según [31, (1)], constancia en la ventana equivale a exigir $A_1\ge X_2-u$ además del orden. Con la constancia impuesta, el regulador y el perfil exteriores se pueden reconstruir al salir de la ventana. Por tanto comprobar el fracaso en todos los radios mayores sólo usa esos exteriores y las dos constancias ya impuestas. El margen de las cuerdas también es exterior. Para la cara leída desde la derecha se usa el valor del regulador al entrar desde la derecha. Así, en un radio seleccionado las dos leyes interiores son las de puentes independientes condicionados en sus pisos respectivos. El margen de cuerda da rechazo $\le C\exp(-cD_0^2)$ al quitar los pisos, con $D_0$ una potencia grande del logaritmo. Para ese error se aplica la cota por clases ya probada, en unidades de celda $Cd(1+|I|/L)^{p+1}$.

El costo de selección se calcula **antes** de este cambio de ley. Un inicio que contribuye exige cercanía a altura $2\delta$ del máximo de las caras reescaladas. Sin radio utilizable, el fracaso en $q_0$ y la oscilación en esa ventana dan una de las dos brechas de [31, (6)] de tamaño $\le K\sqrt{q_0}/M$ en unidades propias. La probabilidad es $\le K q_0^2/M^4$ más un fallo arbitrario. Aquí se usa la mejora del §2.2 en las caras originales. Con radio $q$, [35, (8)] se verifica en datos exteriores y puede exigirse antes de cambiar los puentes. Si falla en una contribución, falla la oscilación. Excepto en el radio mayor, la falta de éxito en $2q$ y la cercanía de la punta izquierda al máximo permiten [31, (6)] con $r=\sqrt q/M$. De ahí $\Pr\{\text{selección de }q,\ [35,(8)]\}\le K q^2/M^4$. Para el radio mayor se usa uno, ya que $q\asymp M^2$. Los grados de los polilogaritmos de oscilación se fijan para todas las ventanas antes de elegir $q_0$.

Bajo los puentes nuevos sólo se conserva el **producto auxiliar**. Para los niveles con contribución se puede restringir la integración a longitud $K\sqrt q$ por colas gaussianas. Se localizan la primera y la última celda libre entre las $J'$ iniciales y las $J'$ finales de la ventana como en [35, §5]. Para una de esas listas la densidad del tramo inicial del puente respecto del movimiento con deriva de la cuerda es $\le(2q/(2q-J'))^{1/2}$. La prueba por pares del §2.2 sin correcciones monótonas descarta su fracaso. La longitud $J'$ y los umbrales de puntas se eligen polilogarítmicos, luego $q_0$ mayor que los cuadrados de esos umbrales y que $4J'$. Las exclusiones se hacen por clases de nivel o por cortes de nivel adicionales en número polinómico, aplicando (A4) para mantener $d$.

Elegidas las posiciones posibles de esas celdas, sean $[u,u+1]$ y $[v-1,v]$ en las coordenadas reescaladas. Se desintegra a $u,v$ dejando **dentro** del ensayo la libertad de las dos celdas. Las que preceden y siguen a esas posiciones, y las series exteriores que pudieran cruzar las puntas de la ventana original, aportan factores de módulo a lo sumo uno. Para un nivel fijo, una vez dados los tramos externos, las coordenadas $X$ y $W_1-W_1(u)$ del intervalo interior son dos puentes independientes de varianza cuatro. Si alguna punta de $X$ es negativa el ensayo es cero. En otro caso [35, (12)] asegura $|X(u)-X(v)|\le 2(v-u)$ y $|W_1(v)-W_1(u)|\le(v-u)/2$ por la elección de $q_0$. El sitio marcado dista una fracción fija de la duración $v-u\asymp q$ de ambos extremos. [34, (7)] se aplica con las dos condiciones de celda libre como parte del evento, sin dividir por la probabilidad de esas condiciones. El módulo de la esperanza signada interior es $\le K d q^{-5/2}$. Integrar en niveles y sumar las $(J')^2$ elecciones da $K d q^{-2}$. En este paso una cota del módulo **antes** de promediar las caras perdería la cancelación.

Multiplicando por $K q^2/M^4$ y sumando sobre radios se pagan $K d M^{-4}$ por sitio. Los errores de potencia arbitraria conservan $d$ por la estimación determinista por clases. También basta ésta para las marcas cercanas a la frontera, por el margen y $A=100(p+10)$. Hay $\le KM^2$ sitios. La cuenta no requiere igualdad exacta de la distribución del núcleo completo con el producto después del remuestreo. La discrepancia integrada en las caras originales ya fue tratada en §2.1.

### 2.4. Retorno de las unidades

El costo en unidades de la pieza es
$$
        K\epsilon^{-1}d M^{-2}+CeN^{-6}
                    \le K e\epsilon^{-2p-2}N^{-2}.              \tag{A5}
$$
Lo anterior prueba el uso de [41, (4)]. Tras el ajuste, el tamaño en las cuatro pruebas es a lo sumo $C e\epsilon^{-2p-1}$, como se verifica en §4. Se llega a $K e\epsilon^{-4p-3}N^{-2}$ en [41, (10)].

### 2.5. Posición de la ventana y orden de muestreo

En [41, §1] conviene explicitar que $I$ es determinista con los parámetros de la prueba y que, junto con sus ampliaciones fijas de orden $N^2$, cae en las ventanas de [30, §1] usadas por [31]. Se puede imponer $\sup_I|x|\le KN^2$ en la carta común con las entradas en sus compactos. La longitud por sí sola no autoriza el uso de [30, (1)] en (5) de [41]. En [53] se toma una ventana centrada que cumple directamente esa condición. Tampoco se necesita permitir elección de $I$ mirando los dos ambientes.

Hay una comprobación adicional para una lectura de [41] que sólo especifique longitud y margen, siempre con caras bien definidas en el intervalo. Ese margen ya excluye un intervalo demasiado alejado. Supongamos $I=[a,a+H]$ a la derecha de las dos entradas por un factor polilogarítmico suficientemente grande en unidades $N^2$. Comparemos el valor en $a$ con $x\ge a+3N^2$. En cada cara una cota superior para el incremento hasta $x$ es el incremento de una entrada puntual extrema, por la desigualdad cuadrangular de [30, §4]. Para la cara izquierda se usa el extremo derecho de las entradas y para la invertida el izquierdo en coordenadas invertidas. En estas comparaciones basta una entrada puntual de altura cero porque sólo se usan incrementos. La admisibilidad se conserva. En particular, en la cara invertida, si algún argumento de entrada es admisible para el tiempo más temprano también lo es el extremo izquierdo.

Para esa entrada puntual escribamos $d$ para la separación salida menos entrada en la posición $a$, $h_0$ para el cambio de salida y $k$ para las filas de la cara. En unidades propias $d$ tiene módulo grande y el mismo signo que $h_0$, con $c'\le|h_0|\le K'$ y $t_0=1+2d k^{-1/3}>0$. Si $t_0\ge1/2$, el incremento centrado tiene ley de proceso
$$
 \sqrt{t_0}\,[P_k(0,h_0/t_0)-P_k(0,0)]
              +2k^{1/3}(t_0^{-1/2}-1)h_0 .
$$
Es un cambio de tiempo browniano exacto. El primer sumando está acotado en módulo por un polilogaritmo salvo excepción arbitraria por [30, (1)] en el intervalo de longitud $K'/t_0$, reflexión y escalamiento. Esto es uniforme aun con $t_0$ grande. El segundo es negativo y su módulo domina $c\min(|d|,k^{1/3})|h_0|$. Si $0<t_0<1/2$ la salida va hacia duraciones menores y la caída de la forma $-k^{2/3}(1-\sqrt t)^2$ es al menos $c k^{1/3}|h_0|$. El error simultáneo de la línea superior sobre la forma para $0<t\le1/2$ es $\le C(\log^2(2+N)+\log(2+k))$ salvo excepción arbitraria por la cota de [30, §4], que absorbe $\sqrt t\,\log^{2/3}(1+|\log t|)$. En cero la fórmula es directa. Así, para $|d|$ mayor que un polilogaritmo fijo y filas suficientemente grandes según $N$, ambas caras decrecen respecto de $a$ en toda la parte a distancia $\ge3N^2$ de $a$, con probabilidad tendiente a uno en el orden indicado. Esto contradice [41, (2)]. La reflexión y el intercambio de caras tratan el intervalo alejado a la izquierda. La inclusión explícita en el compacto común evita necesitar este argumento adicional en la aplicación.

## 3. [42] con una entrada opuesta arbitraria

Sea $M$ grande, $A$ la cara larga leída desde la izquierda, $g$ la entrada opuesta y $G(x)=\max_y\{g(y)-(x-y)^2\}$. Se fija $g$ antes de los ensayos y se conserva la ley de la pieza al fijar ambas entradas. Aquí $m=\max(A+G)$, $D=M^\alpha$, $S=D^2$ y $R=\max(1,|I|,M^2)\le M^3$. Las siguientes cuentas son uniformes en $g$, aun cuando sus picos sean arbitrariamente estrechos o tengan saltos.

### 3.1. Número medio de celdas

En cada celda de longitud $S$ (la última puede ser menor) elijo el primer máximo $z_i$ de $G$, determinista dado $g$. La comparación de incrementos y $\|A-A^0\|_\infty\le1$ dan
$$
       |A(x)-A(y)|\le K(\sqrt{1+|x-y|}+|x-y|/M)
$$
simultáneamente con fallo de potencia arbitraria. Si una celda toca $\{A+G\ge m-D\}$, en su representante se está a distancia $\le K_1D$ del máximo de todos los representantes. Uso desde $z_i$ el pasado de $U$ a la izquierda y el futuro de $L$ a la derecha como minorantes de los incrementos de $A^0$. El sentido de la primera desigualdad es $U(z_j)-U(z_i)\le A^0(z_j)-A^0(z_i)$ para $z_j<z_i$. Se suma dos de tolerancia por los errores en las puntas. Los dos movimientos son independientes **antes** de exigir el acierto de la comparación.

Parto los representantes en listas de diámetro $\le M^2/(1+K_2)^2$ y separación $\ge(K_1+3)^2D^2$ por subdivisión en intervalos y clases de residuos de los índices. Hay sólo un polilogaritmo de listas, incluidos los representantes repetidos en fronteras que deben ir a listas distintas. $K_2/M$ acota los módulos de las derivas. En una lista, en incrementos gaussianos sucesivos, las dos minoraciones dan medias de energía total $\le C K_2^2\operatorname{diam}/M^2$. Para que la condición necesaria implique que $i$ maximiza basta subir sólo su valor en $(K_1+2)D$. Cambian a lo sumo dos incrementos y la energía adicional es $\le C(K_1+2)^2D^2/\text{separación}\le C$, incluso si el representante es el primero. La energía es la suma de cuadrados de medias divididos por las varianzas. Con energía total $E\le C$ la densidad respecto de los incrementos centrados tiene norma $L^q$ igual a $\exp((q-1)E/2)$.

Sean $p_i$ las probabilidades de máximo de un mismo movimiento centrado más $G$ en la lista. Suman uno, por no haber empates entre sitios distintos. Para $k$ representantes, Hölder y la concavidad dan una suma de probabilidades de activación
$$
       \le e^{Cq}\sum_i p_i^{1-1/q}+k C_a M^{-a}
       \le e^{Cq} k^{1/q}+k C_a M^{-a}.
$$
Con $q=\sqrt{\log M}$ y $k\le C M^3$ se obtiene $M^{o(1)}$ después de sumar las listas. No se pretendió tener para todos los $i$ una misma realización de los movimientos minorantes. Lo que se suma bajo una sola ley centrada son los $p_i$.

### 3.2. Separación de grupos

Para un par de valor $\ge m-D$ se puede comparar con $(y,y)$, pues $g(y)>-\infty$ y la cara larga es real en todo $I$. De aquí $|x-y|^2\le D+A(x)-A(y)$ y $|x-y|\le C\sqrt D$ para $M$ grande.

Supongamos que la cadena de índices activos, con saltos a lo sumo cuatro, abarca más que $C D^6$. En un intervalo determinista de longitud comparable con $D^6$ incluido en esa cadena, cada tramo de longitud $8S$ contiene una celda activa entera. Hay una lista polinómica de elecciones posibles del intervalo, por su primer índice. En él caben $k\asymp D^3$ pares de tramos de longitud $8S$ separados en cada par por $D^3$, con envolventes disjuntas entre pares. Todos los máximos de $A+G$ en ellos están en $[m-D,m]$.

La variación de $J=A^0-L$ está acotada por el incremento de $U-L$. Por las leyes marginales de los dos movimientos es $\le K(D^3+D^6/M)\le K'D^3$ salvo fallo arbitrario. Como $J$ es monótono, hay a lo sumo $K'D^2=o(k)$ pares donde cambia en más de $D$. En cada otro par los dos máximos de $L+G$ deben distar $\le2D+2$. Condicionalmente en los incrementos internos de los tramos, la diferencia de estos dos máximos es una normal trasladada de varianza $2D^3$. El costo es $\le C D^{-1/2}$ por par. Los sucesos usan incrementos en envolventes disjuntas. Se suman los posibles subconjuntos de al menos la mitad de los pares, con costo $\le2^k(CD^{-1/2})^{\lfloor k/2\rfloor}$. Este paso evita condicionar en $J$ o en la elección aleatoria de la cadena.

Al ampliar la proyección de cada grupo en la segunda coordenada por $C\sqrt D$ se conservan huecos $\ge\sqrt D$ en ambas proyecciones, pues antes había al menos cuatro celdas completas entre grupos. Los diámetros conjuntos son $\le C'D^6$. En §1.4, $T(R,D)\le C e M^{3p-\alpha h/2}$ por $\rho<\alpha/6$. Los malos eventos usados aquí dependen de los exteriores y sus auxiliares. Se pagan con (B) de tamaño $\le e M^{3p}$. En el acierto se usa el número **medio** de grupos. El resultado en unidades de la pieza es
$$
        \mathbb E_{A,g}|\Delta\Phi_b(M_K(A,g))|
                         \le e M^{6p\alpha+o(1)}.                \tag{A6}
$$
Si se incorpora otro traslado $a_0+a_1(y-x)$ con $E=|a_0|+|a_1|\le1$, en $\|K-p_0\|\le D$ los dos máximos, antes y después, cumplen $|x-y|^2\le2D+A(x)-A(y)+|x-y|$. El precio es $\le C E\sqrt D$ por comparación en los dos maximizadores. En el complemento se paga $E(1+R)$ y se usa [39, (4)]. Esto confirma [42, (5)], aunque para [52] conviene aplicar (A6) a la ley ya corregida. Con un error adicional $o(1)$ en el acoplamiento a $M$ fijo, la cota básica sobre todo $I$ da $o_M(e)$, y análogamente $o_M(E)$ para el traslado.

## 4. [53] y [36] con una sola calibración para todas las inserciones

### 4.1. La ley auxiliar que se calibra

Fijo $\nu$, los exponentes de [55, §2], los parámetros inductivos y $n$ antes de $\ell$. En cada paso se elige una sola altura $m_0\le u<m$, una pendiente $\lambda\in J_m\subset J_u$ y $\epsilon=n^{-\eta}$, $L=\epsilon^{-2}$. Para todos los enteros $l\ge1$ defino los dos sistemas de celda **antes** de elegir la posición o los flancos. Si $lL\le R_e$ uso las leyes de $\epsilon K(Lx,Ly)$ en $[0,l]^2$ para $K=P_u,Q_u$. Si $lL>R_e$ uso para ambos la misma ley auxiliar $\mathcal S_\epsilon$ de [36, §2]. [34] sólo requiere leyes por longitud. En toda ventana efectiva se utilizarán las verdaderas restricciones gracias a la traslación simultánea de sus argumentos.

En [34, (1)] la distancia es $\le d l^p\le d e^{pl}$, $d=e_u\epsilon^{1-2p}$, por (B) en $u$ y el factor vertical $\epsilon$. La referencia se aproxima a la hoja escalada, en cada lista finita de longitudes, por el acoplamiento en norma con momentos de [DOV, Teo. 1.3] en un compacto fijado según la lista y $\epsilon$. El supremo sobre perfiles y umbrales está dominado por la esperanza de la norma del error. La ley real se trata por suma triangular. Esto es uniforme en $u\ge m_0$ a las alturas menores porque $m_0\to\infty$, $e_u\le\ell^{-3/2000}$ y la referencia no depende de $\lambda$. En particular la lista de [36, §6] puede depender de $\epsilon$. Para $\ell$ suficientemente grande todos sus cuadrados son verdaderos. Ninguna velocidad de convergencia de la referencia respecto de $e_u$ se usa aquí.

### 4.2. Orden de productos y signo de la inclinación

De [34, (2)] se lee que inclinar el segundo movimiento con parámetro real $\zeta$ le añade deriva $4\zeta$. Por tanto sumar al núcleo $a_c+b_c(v-u)$ equivale en el escalar a evaluar $\mathcal C_{Q+a_c}$ en $\zeta-b_c/2$. Al expandir el resolvente izquierdo con las series $P$ anteriores a la marca y el derecho con las $Q$ posteriores se obtiene
$$
    \mathcal C_Q(\zeta)-\mathcal C_P(\zeta)
     =\sum_l[(A_l^Q(\zeta)-A_l^P(\zeta))h^P(\zeta)]
                                              (h^{Q,-}(\zeta)).
$$
En efecto, en cada palabra de longitud fija se cambia un factor por vez y se usa la simetría de la transición de brecha $G_j$ para pasar a la orientación derecha. La transposición intercambia las **puntas de la brecha** y mantiene la inclinación del desplazamiento en la orientación original. La suma y la derivada en cero se justifican por la pequeña norma y la convergencia en disco de [33, §5] y [34, (3)]. Este orden coincide con el usado en §2.2. Anular las dos diferencias de [36, (10)] equivale exactamente a [34, (6)].

Para comprobar la uniformidad en $n$, uso de [36, (2), (8), (9)] las cotas de diferencias y de sus derivadas por $Cd$, la pendiente inicial de módulo $\le2\epsilon^{10}$ y la curvatura $\le-3\epsilon^3$ de $\mathcal C_Q$ en cero, y el descenso vertical con pendiente acotada entre dos constantes positivas en módulo. Sobre $|s|\le D_1d/\epsilon^3$, con $D_1$ grande fijo, la tercera derivada acotada conserva curvatura $\le-2\epsilon^3$ para $d$ suficientemente pequeño según $\epsilon,D_1$. La variación del valor por desplazamiento en $s$ es
$$
        \le 2D_1\epsilon^7 d+C D_1^2 d^2/\epsilon^6\le d
$$
eligiendo primero $\epsilon$ pequeño y luego $d$ pequeño. Así hay una única corrección vertical $a_c(s)$ de módulo $\le C'd$ que iguala el valor a $\mathcal C_P(0)$ en el intervalo de [36, (9)]. Es continua. La variación que esa corrección y el cambio de $Q$ por $P$ en la derivada inicial añaden al incremento $\mathcal C'_Q(s)-\mathcal C'_Q(0)$ es $\le C''d$. Las constantes $C',C''$ se fijan usando la última cota por $d$ y son independientes de $D_1$. Con $2D_1>C''$ hay un cero entre los dos extremos por continuidad. Si hay varios, se puede tomar el menor. El caso $d=0$ admite el par nulo.

Poniendo $b_c=-2s$, resulta $|a_c|\le Cd$, $|b_c|\le C\epsilon^{-3}d$. Se hace el mismo cambio en **todas** las longitudes, incluidas las auxiliares. En ellas la distancia adicional es $\le |a_c|+l|b_c|$, absorbible en $C e_u\epsilon^{-2p-1}\epsilon^{1-2p}l^p$ para $p\ge1$. En unidades de $u$,
$$
 a=a_c/\epsilon,\qquad b=b_c/(\epsilon L)=\epsilon b_c,\qquad
 |a|\le Ce_u\epsilon^{-2p},\quad |b|\le Ce_u\epsilon^{-2p-1}.     \tag{A7}
$$
En particular los signos de [53, (2)] son ambos negativos porque el núcleo se obtuvo **restando** el centro crudo. En las ventanas de diámetro $r\le R_e$ el cambio de norma $\le(|a|+|b|)r$ es $o(1)$ para $n$ fijo. Por (A2) se obtienen las cuatro pruebas con tamaño $C e_u\epsilon^{-2p-1}$ y las mismas potencias, pues $H_*\ge h$. El acoplamiento de restricciones se conserva y la norma respecto de la parábola sólo cambia en $o(1)$. Las constantes en (A7) y en estas pruebas son independientes de $n$.

Esto permite usar (A5) con el ajuste ya construido. Recalibrar por longitud del intervalo de observación o por posición haría injustificada la aditividad de centros en [54]. La extensión por la misma hoja antes del cambio y por la hoja cambiada en el sistema real después del ajuste evita precisamente esa posible variación.

## 5. [48] y los dos modos de retirar una ventana

### 5.1. En el tope polinómico sí se puede pagar un error absoluto

Sea $t$ la altura del producto, fracciones $\tau_i$, $b$ factores y $\kappa=\max_i\tau_i^{-1}$. Trasladar el origen físico de cada factor por $\lambda$ veces su posición en filas transforma el argumento por $\tau_i^{-2/3}$ y las alturas por $\tau_i^{1/3}$. La referencia determinista se vuelve $\pi_i(x,y)=-(y-x)^2/\tau_i$. Para una ley real con cambio afín de coeficientes de tamaño total $\le A e_{t_i}$ en unidades propias, el cambio en todo diámetro $\le R_e$ es $o(1)$ una vez fijado $A$. De [44, §4] y [45, (2)] se obtiene
$$
 \left\|\sup_{|x|,|y|\le T}|D_i(x,y)-\pi_i(x,y)|\right\|_q
            \le C_q T^{\rho_0}\tau_i^{(1-2\rho_0)/3},
                 \qquad 1\le T\le 2W.                           \tag{A8}
$$
En efecto $8W\kappa^{2/3}\le8\ell^{1/20000+1/90000}\ll R_e$ y $R_e m_0^{-1/3}=o(1)$. Las duraciones en las ventanas son comparables con las nominales y positivas. Las constantes de (A8) son independientes de $A$ para $\ell$ suficientemente grande según $A$.

Si $s_i=\sum_{a\le i}\tau_a$ y $l_i=(1-s_i)x+s_i y$ interpola las dos puntas, desarrollando cuadrados se tiene
$$
   \sum_i\frac{(x_i-x_{i-1})^2}{\tau_i}-(y-x)^2
    =\sum_i\frac{((x_i-l_i)-(x_{i-1}-l_{i-1}))^2}{\tau_i}
    \ \ge\ \frac{|x_j-l_j|^2}{s_j(1-s_j)}
$$
para cada corte interno. La última cota es Cauchy–Schwarz por separado a izquierda y derecha. En el producto reunido a tope $W$, la suma de errores de (A8) es $\le W^2/100$ salvo fallo de potencia arbitraria en $\ell$, por $\kappa W^{\rho_0}\ll W^2$ con margen de potencia. Si las puntas están en $[-R,R]$, $R\le R_c=o(W)$, comparar con la trayectoria recta para **las mismas puntas** excluye cortes optimizantes fuera de $[-W/3,W/3]$. Para cada factor reunido y todas las puntas de ese cuadrado basta controlar las esquinas diagonales extremas. Por [46, (1)] y el orden de §2 de esa nota se dispone simultáneamente de óptimos con todos los cortes intermedios en $[-W,W]$. El margen en unidades propias es $\gtrsim W$. Se suman los fallos sobre a lo sumo $\kappa$ grupos, o incluso sobre los $O(\kappa^2)$ intervalos consecutivos posibles.

La viabilidad de todas las bandas en las ventanas se asegura por [44, §2]. Así la concatenación cruda realiza el máximo del producto reunido en el descompuesto y da la desigualdad opuesta, si en cada grupo la naturaleza es la misma y los centros crudos tienen **los mismos coeficientes**. El piso deja de intervenir en ese evento. En el fallo, las pruebas difieren a lo sumo en el módulo de la diferencia de máximos, con segunda norma polinómica por §1.2 y (A8), también en el máximo de dos productos independientes. Esto da $O_B(\ell^{-B})$ para todo $B$ fijo. El argumento reúne sólo productos de probabilidad. En una ventana de radio fijo no se tiene el margen creciente $W$ para esta conclusión.

### 5.2. Una pieza variada entre dos topes

Para $4R\le T\le T'\le\min(2T,W)$, fijo todos los factores salvo $j$ de fracción $\tau$. Al recibir en $j$ los perfiles de ambos lados, incluyo como alternativas nuevas las trayectorias de cada lado con algún corte de módulo $\ge T$, aun en la punta de $j$ si es interna. Junto con las antiguas, extendidas por $-\infty$ fuera de la caja menor, forman los perfiles nuevos por máximo. Son pruebas semicontinuas por §1.2. Sustituyo sólo $j$ por su referencia $\pi_j$. En la caja mayor exijo a cada otro factor exceso $\le T^2/(100b)$ sobre su parábola y en una trayectoria recta testigo de $f\star p_0\star g$ déficit $\le T^2/(100b)$. Ese testigo se elige antes de muestrear los otros factores. La pérdida de cualquier opción nueva es al menos
$$
                4(T-R)^2-2T^2/100\ge T^2/2.
$$
Incluso quitando $4T$ sigue valiendo para $T\ge20+4R$, lo que cubre la inclinación de [50]. Basta el testigo de la versión sin inclinación. El fallo $\Pi_T$ de los requisitos en las otras piezas cuesta $\le C_q b^{q+1}T^{-(2-\rho_0)q}$ por (A8).

En unidades propias de $j$ se toman
$$
          r=4T\tau^{-2/3},\qquad D=T^2\tau^{-1/3}/2\le r^2.
$$
Se aplica (U) en el acierto y dos veces (B) en el fallo. Si las cotas de [48, (6)] incluyen el cambio de centro y tienen constantes $B_1,B_2$, al multiplicar por $\tau^{1/3}$ se obtiene
$$
 C e\left[
 B_2\tau^{\lambda_h}T^{p-(2-\rho)h}
       +B_1\tau^{(1-2p)/3}T^p\Pi_T\right],\qquad
 \lambda_h=\frac{1-2p+(1-2\rho)h}{3}.                          \tag{A9}
$$
Se recupera el exponente mediante $D/r^\rho=cT^{2-\rho}\tau^{-(1-2\rho)/3}$. Esta cota vale incluso para la esperanza del módulo una vez tomada la diferencia en $j$.

Para la versión de dos productos se fijan los dos exteriores y se cambia la ley en la posición $j$ de ambas copias. En el acierto de las dos comparaciones usar (A1) con las dos supresiones. La alteración de umbral cuesta la prueba básica de la otra copia multiplicada por
$C_H(1+cT^{2-\rho_0}\tau^{-(1-2\rho_0)/3})^{-H}$. Cabe en el primer sumando de (A9) con $H\ge h,\rho_0\le\rho,B_2\ge B_1$. En el fallo exterior se usa sólo (B) en ambas. La prueba negativa se obtiene con la media y la positiva. Para $T$ diádicos a partir de $T_0$ las dos series de potencias son sumables con $q$ grande y el último intervalo se trunca. En particular la pérdida del segundo sumando es $\le C_q e B_1 \tau^{(1-2p)/3}b^{q+1}T_0^{p-(2-\rho_0)q}$.

### 5.3. Mejora para fracciones de límite positivo

La estimación anterior con $T_0$ polilogarítmico en $\kappa$ no absorbería por sí sola el factor $\tau^{(1-2p)/3}$. Para [52] y [53] se hace primero $\ell\to\infty$ con número acotado de factores y fracciones de límites positivos. A $T$ fijo la caja de cada factor exterior en sus unidades se cubre por $C(1+T)^2\tau_i^{-4/3}$ cuadrados de lado uno. Si el exceso sobre $p_0$ en uno supera $a=T^2/(100b\tau_i^{1/3})$, el máximo tras restar la tangente del centro excede $a-4$. La tangente es suma de una constante y dos funciones de una sola variable. Por [29, (4)] con margen uno y (B) en el factor exterior, se paga $o(1)$ de probabilidad para transferir esta desigualdad a la referencia. Para el déficit basta un punto. La corrección de centro es $o(1)$ en el compacto fijado. Los cuadrados son deterministas y el testigo puede variar con las entradas deterministas.

Una comprobación de la uniformidad en el centro del cuadrado consiste en recentrar la referencia de altura $d$ en $\mu=\lambda+w_d(\lambda)(y_0-x_0)/d$. Para las fracciones y $T$ fijados $\mu/\lambda\to1$ uniformemente. Trasladando el origen a $x_0$, el cuadrado pasa a un compacto absoluto en esta carta, con cociente de alturas $\sqrt{\mu/\lambda}$. Al restar la tangente de $p_0$ en vez de la parábola se pierde una constante, y al cambiar la forma por la parábola en la carta original se pierde $O((1+T\tau_i^{-2/3})^3d^{-1/3})=o(1)$ por [43, (4)] para la referencia. Es suficiente acotar la norma de la referencia en un único compacto absoluto. En él [DOV, Teo. 1.3 y Prop. 10.6] dan en límite superior una cola $\le C e^{-c a^{3/2}}$ para $a$ grande, reservando holgura constante. Se llega a lo mismo por la estacionariedad de la hoja con la parábola restada de [48, §5].

Sumar las probabilidades da
$$
 \limsup_\ell\Pi_T\le C b(1+\kappa)^2(1+T)^2 e^{-cT^2}
$$
con $c,C$ según el tope de $b$, tomando para $\kappa$ una cota de los recíprocos límites. La suma diádica hasta $W$ admite mayorante sumable por (A9) y la cota de momentos con las fracciones fijadas. Por tanto, después de dividir por $e$, el segundo sumando total en límite superior queda acotado por
$$
             C B_1\tau^{(1-2p)/3}(1+\kappa)^2e^{-c'T_0^2},        \tag{A10}
$$
con la fracción límite en el lado derecho. En este paso se tolera una aproximación sin tasa porque se está acotando un fallo exterior que ya multiplica a $e$. La mejora se aplica a las fracciones fijas de [52] y [53]. Para la subdivisión creciente de [51] se usa la estimación por momentos del §5.2.

## 6. [49] Propagación de (C), (U) y (S)

### 6.1. Escalas y fallos exteriores

Supongo (B) en la altura nueva $m$ hasta $R_c$, las comparaciones de centros hasta $m$ con constante $A_0 C_*$ y las cuatro pruebas a alturas menores hasta $R_e$. Para $R\ge R_c$ sirve la saturación del §1.4, pues
$$
            e_m R_c^p\ge\ell^{8/1000}\gg R_e^{\rho_0}.
$$
Para $1\le R\le R_c$, sea $X=D/R^\rho$, $\mathcal E=C_*e_m R^p(1+X)^{-h}$. Si $X\le\Lambda$ basta $C_*\ge3(1+\Lambda)^h$. En el resto se debe obtener una contracción con constantes independientes de $C_*$.

Subdivido en $k\ge2$ partes equilibradas, fijo antes de $\ell$, con $1/(2k)\le\tau_i\le2/k$. Uso el centro de $m$ en cada pieza real. En unidades propias el cambio de los dos coeficientes tiene tamaño total $\le A_0C_*e_{t_i}$ por [43, (12)]. Por (A2), las pruebas correspondientes quedan con tamaño $C_1 C_* e_m$ y pesos $r^p$ o $r^p(1+D'/r^\rho)^{-h}$. $C_1$ depende de $A_0$ y de los exponentes, es independiente de $k,C_*$. Se sumó el costo del cambio a la estimación fuerte previa. Multiplicar otra vez por $C_*$ rompería la elección posterior.

Al tope $W$ se usa §5.1. La pérdida absoluta es $o(\mathcal E)$ uniformemente, ya que $\mathcal E\ge c_h\ell^{-1/500-2h/10^6}$ en este rango. Al bajar a $8R$ se telescopan los productos en el mismo orden, cambiando simultáneamente ambas copias por posición para el máximo independiente. En (A9) se usan $(1+X)^h\le2^h R^{(2-\rho)h}$ y $R^{2-\rho_0}\ge X$. Sumando en posiciones, el error relativo a $\mathcal E$ es
$$
                    \le C_2 k^{1-\lambda_h}
                       +C_{q,k}\Lambda^{h-q}+o(1).              \tag{A11}
$$
La versión de dos copias abarca el segundo término de (S), la de media también la cola baja.

Dentro del tope $8R$ se vuelve a telescopar. En la variación $j$ se pide a cada exterior error de norma $\le\gamma D/k$ sobre su parábola, $\gamma=10^{-4}$. Por (A8) el fallo cuesta $\le C_{q,k}X^{-q}$ pues $R^{\rho_0}/D\le X^{-1}$. Se paga la prueba básica de la pieza en $r=16R\tau_j^{-2/3}$ y $\tau_j^{1/3}$ de cambio vertical, por tanto el costo relativo de todos los fallos es $\le C_{q,k}\Lambda^{h-q}$. En el acierto, al sustituir $j$ por $\pi_j$, cada máximo de referencia con cualquier par de opciones originales no vacías dista $\le\gamma D$ del correspondiente máximo del padre. Para la minoración se conserva la recta de las puntas testigo. La cola de cada signo conserva margen $(1-\gamma)D$. Para (U), al fijar las otras piezas las entradas recibidas distribuyen sobre el máximo de las alternativas anteriores y las retiradas, con margen $(1-2\gamma)D$. Es indispensable usar el mismo exterior en los dos máximos de (U).

### 6.2. La separación que compara dos cambios de ley

Para (S) se telescopa el producto común y el par de productos independientes en el mismo orden. En cada término $j$ se acoplan los exteriores **antes** de fijarlos. El producto común tiene en la posición $i\ne j$ la misma ley que cada una de las dos copias en esa posición. Para $a=1,2$, sean $I_a,J_a$ las envolventes de los soportes de la entrada y salida de su grupo. Con $\delta_1=1/10$ se toman los corredores
$$
       B_i^a=(1-s_i)I_a+s_iJ_a+[-\delta_1\sqrt D,\delta_1\sqrt D]
$$
en los cortes internos, y los soportes envueltos sin ampliación en las puntas. Están dentro de $[-8R,8R]$ porque $D\le R^2$. La separación en cada corte es $\ge(1-2\delta_1)\sqrt D$. Por [44, §4] y [46, §5] se acoplan en cada posición exterior los dos rectángulos de corredores con los de las copias respectivas. El costo de fallo es $\le C_{q,k} X^{-q}$ con momentos suficientes. Se toma producto de esos acoplamientos por posición. Esto mantiene las copias independientes entre sí en su marginal conjunta. Se agrega el requisito de norma anterior en todas las realizaciones y se pagan los fallos con (B). Las piezas $j$ no han intervenido en el acoplamiento.

En cada lado de $j$ se conservan las opciones que recorren su corredor, incluyendo la punta incidente a $j$ si es un corte interno. Como descartables se toman las que tocan la clausura del exterior de su corredor en algún corte de ese lado. Para una trayectoria de un mismo grupo, tal toque cuesta al menos $4\delta_1^2D$ por la identidad del §5.1. Para una trayectoria cruzada en el máximo común ya se pierde $D$ por hipótesis. Se conservan los testigos rectos en cada grupo. Con los errores de los exteriores el déficit mínimo sigue siendo $(4\delta_1^2-2\gamma)D=0.0398D$. En el máximo común se mide respecto del máximo global. En las copias independientes se mide **para cada grupo respecto de su propio máximo**. Es posible que uno quede muy por debajo del otro. El mero déficit respecto del máximo global no justificaría (U) en esa copia.

Se paga una supresión en el producto común y dos en el independiente, usando además (A1) en el segundo. Tras el recorte las entradas y salidas recibidas en $j$ para un grupo son idénticas en la versión común y en su copia por igualdad de las restricciones exteriores. En el producto común se han conservado los cruces a través de $j$. Su déficit es $\ge(1-2\gamma)D$ porque quedan las rectas de los testigos internos. Es posible aplicar (S) en $j$ a la diferencia de ley de la pieza común y a la diferencia **simultánea** de las dos copias.

En todos estos usos basta
$$
    D'=10^{-2}D\tau_j^{-1/3}\le r^2,\qquad
    (1-2\delta_1)\sqrt D\,\tau_j^{-2/3}\ge\sqrt{D'}.
$$
Puesto que $D'/r^\rho=c_\rho X\tau_j^{-(1-2\rho)/3}$ y $1+X\le2X$, en unidades del padre el costo por prueba es $\le C_3\mathcal E\tau_j^{\lambda_h}$. Para el cambio de umbral en (A1) se usa (B) multiplicada por la probabilidad $\le C_H(1+D'/(3r^{\rho_0}))^{-H}$ de que la supresión altere la otra copia. Da la misma cota. Ninguna de las probabilidades de fallo de los corredores se calculó bajo una ley de $j$ sesgada por el recorte.

### 6.3. Elección para el paso fuerte

Sumando con (A11), el cociente total es $\le C_4 k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}+o(1)$ para $X>\Lambda$. Aquí $C_4$ es independiente de $k,\Lambda,C_*$ y $C_{q,k}$ de $\Lambda,C_*$. Los órdenes para cotas exteriores se pueden pedir mayores que el $H_*$ mínimo de las pruebas. Con $q=3h+10$ y $\lambda_h>1$, se elige primero $k$ para que el primer término sea $\le1/4$, luego $\Lambda$ para que el segundo sea $\le1/4$. Ahora cabe fijar $C_*\ge3(1+\Lambda)^h$. La condición pendiente para esta elección es disponer de $A_0$ independiente de $C_*$. Se verifica en §9.1.

## 7. [52] y el uso preciso de un separador libre

### 7.1. Por qué la expansión a varias posiciones tiene error relativo pequeño

Fijo una lista de fracciones con límites positivos, $d_i<m$ y
$$
 J_i=\{d_i|A_{d_i}-A'_i|+w_{d_i}|B_{d_i}-B'_i|\}/s_{d_i},
                  \qquad E_i=e_{d_i}+J_i,\qquad J_i\le A e_{d_i}.
$$
Por (A2) se tienen las pruebas básicas y fuertes del par $Q'_i,P_i$ con tamaño $CE_i$ y constantes independientes de $A$ una vez que $A e_{d_i}R_e\le1$. Para (1) de [52] se usa (A9) hasta el tope $8R_0$ y allí (B) condicionando en los flancos. Se obtiene $\le C E_i \tau_i^{(1-2p)/3}$ con $C$ según $R_0$ y el tope del número de factores. Este costo sería grande en las fracciones pequeñas y se mejorará abajo.

En una ventana **fija** $[-T,T]$ del producto, $T\ge8R_0$, la seminorma de [29, (1)] de la diferencia en una posición es
$$
          \delta_i\le C E_i(2T)^p\tau_i^{(1-2p)/3}
                    \le C_{T,A,\{\tau_j\}} e_m .                \tag{A12}
$$
La posición de referencia tiene norma tensa por (A8). El factor libre que sigue a cada posición variada salvo la última es de la forma $aP_d(x/a^2,y/a^2)$, con $a=\tau_{\rm sep}^{1/3}$ acotado y separado de cero. Tiene número de filas creciente. Este escalamiento conserva la varianza de los puentes en [28]. No se reparametrizan las leyes de un perfil browniano cambiando su variación cuadrática.

Para comprobar el paso a variación total tomo una sucesión arbitraria de perfiles anteriores al factor variado, normalizados a máximo cero por traslación vertical. La altura máxima de salida de $P_i$ es tensa. La de $Q'_i$ también lo es, pues para escalares con distancia de pruebas $\le\delta$ se tiene
$$
       \Pr(X>b+v)\le\Pr(Y>b)+2\delta/v,\qquad v>0                \tag{A13}
$$
y la misma desigualdad intercambiando $X,Y$. Esto se deduce restando dos pruebas positivas en $b,b+v$ y sirve para ambas colas. Para la altura se toma el perfil derecho cero. Por [28] hay compacidad relativa en variación total de cada salida tras el separador independiente. En cualquier pareja de límites subsecuenciales, al fijar el separador y ensayar el máximo contra un perfil derecho determinista, las pruebas difieren en $\le\delta_i$ por (A12). Por (A13) los escalares límites tienen la misma ley. Al tomar el perfil derecho igual a los negativos de umbrales en una lista finita de sitios y $-\infty$ fuera, se determinan todas las distribuciones finito-dimensionales. La continuidad de ambas salidas identifica su ley. La compacidad en variación total y el argumento por sucesiones dan $\omega_i=o(1)$ uniformemente en el perfil, como en [29, (3)].

En una palabra con diferencias en $i_1<\cdots<i_k$, cada diferencia seguida del separador multiplica la variación total de la medida signada entrante por $\le\omega_{i_j}$. Los factores de probabilidad intermedios la contraen. Al llegar a la última diferencia se condiciona también en la derecha y se usa (A12) para cada perfil posible de la izquierda. Por tanto el término está acotado por
$$
                        \delta_{i_k}\prod_{j<k}\omega_{i_j}.
$$
La última cota actúa sobre una **diferencia** de esperanzas uniformemente acotada. De otro modo, para perfiles de altura arbitraria faltaría una justificación para usar variación total con un funcional no acotado. Al sumar las palabras con $k\ge2$, en número fijo antes de $\ell$, se obtiene $o(e_m)$. Este razonamiento no presupone cercanía en variación total de $Q'_i,P_i$. Incluso en un punto las masas en $0$ y en $\epsilon$ tienen distancia básica $\epsilon$ y son singulares.

Se pasa de $T$ a $W$ telescopando en el mismo orden el producto entero y tratando también cada variación aislada. Por (A9) la diferencia de errores dividida por $e_m$ tiene límite superior
$$
    \le C_{A,b,\{\tau_i\}}(T^{p-(2-\rho)h}+T^{p-(2-\rho_0)q}).
$$
Se envía $T\to\infty$ para la lista ya fijada. Esto comprueba [52, (2)] sin usar compacidad en variación total en ventanas crecientes. No se intercambia ese límite con la desaparición de las fracciones de separador.

### 7.2. Una variación junto a un flanco completo

Escribo $\tau^0$ para la fracción límite de la pieza, $\gamma^0\ge c_0>0$ para la del flanco completo hasta una punta y $b_0$ para un tope del número de factores. La hipótesis $\min_i\tau_i^0\ge c_0\tau^0$ da $\kappa\le C_{c_0}M^3$ en el límite, $M=(\gamma^0/\tau^0)^{1/3}$. Para $M$ suficientemente grande tomo $T=\log^4(2+M)\ge8R_0$. Por (A9) y (A10) las colas al bajar desde $W$, en límite superior relativo a $E_i$, cuestan
$$
 C\left((\tau^0)^{\lambda_h}T^{p-(2-\rho)h}
    +(\tau^0)^{(1-2p)/3}(1+C_{c_0}M^3)^2 e^{-cT^2}\right)
                   \le C M^{-2}.
$$
Se usó (B) en los exteriores a alturas menores sólo para el fallo de §5.3. Las constantes aquí pueden depender de $c_0,b_0,R_0$, y son independientes de $A$ y de las proporciones específicas dentro de esos rangos. Los umbrales de $\ell$ sí pueden depender de ellos.

En unidades de la pieza el intervalo tiene longitud $2T\tau^{-2/3}\le K M^2$. En las del flanco sus argumentos y la entrada están en un único compacto de radio $\le C_{c_0} T$. Si el flanco es real se acopla **su perfil de salida completo para esa entrada** por [47, (2)], incluyendo el cambio afín $o(1)$ en ese compacto. Si es libre se usa directamente. Al pasar a las unidades de la pieza el error se multiplica por $M_\ell=(\gamma/\tau)^{1/3}\to M$, un número fijo en este límite. Por desintegración se añade el acoplamiento de [30, (1)–(3)] al perfil de referencia. Puede hacerse independientemente de la entrada opuesta y de la pieza, pues provienen de factores disjuntos e independientes. El factor $M_\ell$ en altura y $M_\ell^2$ en espacio conserva la varianza y divide las derivas por $M_\ell$. Para un flanco derecho se invierte el orden de filas y se reflejan e intercambian los argumentos $(x,y)\mapsto(-y,-x)$. Las duraciones y la corrección $a+b(y-x)$ se conservan. Los movimientos invertidos con cambio de signo tienen las mismas leyes de incrementos y las etiquetas Poisson se invierten en tiempo y en filas.

Se satisfacen así [42, (2) y §6]. La cota del fallo de aproximación es $o_M(1)$ y se multiplica por $C E_i M^{3p}$ porque la ley de la pieza se mantiene. Por (A6), el costo restante en unidades de la pieza es $C E_i M^{6p\alpha+o(1)}$. Sólo en este exponente el $o(1)$ se refiere al crecimiento posterior de $M$. Como $6p\alpha<1/4$ y el cambio vertical al padre es $\tau^{1/3}$,
$$
  \limsup_{\ell\to\infty}|L_i(W)|/E_i
      \le C\big(M^{-2}+(\tau^0)^{1/3}M^{1/4}\big)
      \le C(\tau^0)^{1/4}.                                    \tag{A14}
$$
Esto confirma [52, (3)]. Con los exponentes concretos de [55], $6p\alpha=0.06$, incluso se puede sustituir $1/4$ en el último exponente de $\tau^0$ por $3/10$, usando $M^{1/10}$ para $M$ suficientemente grande. No se necesita esa mejora. La conclusión exige primero el límite superior para cada lista de fracciones de límites positivos. También exige un solo factor completo hasta una punta al aplicar [47]. Un flanco fragmentado con cortes restringidos a $T$ fijo no cumple automáticamente la segunda condición.

## 8. Inserción interior en [53] y absorción de los bordes en [54]

### 8.1. Los tres factores después de reunir

En el ensayo de [53] pongo $N=r^{1/3}$, $\tau=u/t$, $n^{10\eta}\le r\le n$, $ru\le t\le2ru$. Los flancos tienen alturas $d_1,d_2\ge c_0t$. Entonces
$$
 (2r)^{-1}\le\tau\le r^{-1},\qquad
 c_0^{1/3}N\le b_i=(d_i/u)^{1/3}\le 2^{1/3}N,\qquad
 N^{-1/2}\le n^{-\eta}=\epsilon\le N^{-\eta}.
$$
Para el extremo izquierdo de la última comparación basta $r\ge n^{6\eta}$. La entrada propia del flanco tiene argumentos multiplicados por $(t/d_i)^{2/3}$ y alturas por $(t/d_i)^{1/3}$ respecto de las unidades del producto. Así los soportes están en compactos fijos según $R_0,c_0$. El perfil que llega a la pieza tiene exactamente la escala $b_iH_i(x/b_i^2)$ de [41], con la orientación de la cara derecha especificada en [31].

Sea $T_0=\log^B(2+N)$ con $B$ fijo grande, $U=L\lceil T_0\tau^{-2/3}/L\rceil$ y $T'=U\tau^{2/3}$. Puesto que $L\le N$, se tiene $T_0\le T'<T_0+N^{-1}$ por el redondeo hacia arriba. Para $n$ grande $T_0\ge8R_0$ en todos los $r$ admitidos. Para $\ell$ suficientemente grande a $n$ fijo, $2U\le R_e$ y $2T_0<W$. Se toma $\kappa\le C_{c_0}r$. Por (A9) y (A10), usando la distancia tras (A7), el costo de restringir de $W$ a $T'$ dividido por $e_u$ tiene límite superior
$$
 \le C_{c_0}\epsilon^{-2p-1}
       \left(r^{-\lambda_h}T_0^{p-(2-\rho)h}
        +r^{(2p-1)/3}(1+r)^2e^{-cT_0^2}\right)
 \le C_{c_0}\epsilon^{-2p-1}r^{-2}.
$$
Para evitar un límite en un radio dependiente del redondeo se compara primero con $T_0$ fijo y se usa el fallo del paso completo $[T_0,2T_0]$ para el paso parcial a $T'$. El polinomio adicional en $T_0$ se absorbe en el exponencial.

En $I=[-U,U]$ la longitud es $\le C T_0N^2$ y las puntas están alineadas a la malla $L$. A distancia $\le3N^2$ de las puntas, cada argumento propio de flanco tiene módulo $\ge c(T_0-3)$. En el origen se pueden usar los máximos de las entradas. Por la parábola la caída entre el valor de ese testigo de $Y$ y el máximo en las bandas terminales es al menos $cNT_0^2-CN(1+E)$ si cada error de hoja respecto de su parábola tiene norma $\le E$ en el compacto de radio $C_{c_0,R_0}T_0$. Se toma $E$ una fracción pequeña de $T_0^2$. Basta cubrir por $O_{c_0,R_0}(1+T_0)^2$ cuadrados unitarios y usar la cola uniforme del §5.3 para las dos referencias. El fallo es $\le N^{-100(p+10)}$ con $B,N$ grandes y luego $\ell$ grande. Esta prueba separa la elección del grado inicial $B$ de los grados de los demás polilogaritmos. El margen logrado domina $2/\epsilon\le2\sqrt N$.

Se aplica (A5) con el cambio del §4, después de promediar las dos caras libres. El umbral es el del producto dividido por $\tau^{1/3}$, fijado antes de ese promedio. Al volver al producto se multiplica por $\tau^{1/3}\le N^{-1}$ y se suma el costo de las colas. Así
$$
 \limsup_\ell |L_{\rm int}(W)|/e_u
      \le C_{c_0}\log^{C_{c_0}}(2+r)
                            \epsilon^{-4p-3}r^{-1}.              \tag{A15}
$$
La posición y los flancos sólo intervinieron en comprobar la ventana y la ley de las caras. La elección de [53, (2)] proviene de §4 para $u,n,\ell,\lambda$ y es idéntica en todos los usos. La constante de (A15) es independiente de $n,r$ y de las fracciones admisibles, una vez fijado $c_0$. Hay holgura en la condición $r\ge n^{10\eta}$.

### 8.2. Subproductos y alturas enteras

Fijo $\theta$, luego $n$ y luego $\omega$ como en [54]. Para $u=\lfloor m/(n+(n-1)\omega)\rfloor$, las alturas de los separadores satisfacen $v_j=\omega u+O(1)$ por el redondeo de $m-nu$ repartido entre $n-1$ posiciones. Al crecer $\ell$ con los tres parámetros fijos se tiene $u,v_j\gg m_0$ uniformemente por $m>m_b$. Para un intervalo de $r$ piezas principales sólo cuentan los separadores interiores y $ru\le t(I)\le2ru$. Los centros son comunes por naturaleza en todas las alturas de esta construcción.

Para $d<m$, con el par $A_*,B_*$ ajustado en $u$, sea $J(d)$ la discrepancia normalizada de [54, §1]. [43, (12)] y (A7) dan
$$
 J(d)\le
 \begin{cases}
 C(d/u)^{2/3}\epsilon^{-2p-1}e_u,&u\le d<m,\\
 C\epsilon^{-2p-1}e_d,&m_0\le d\le u .
 \end{cases}                                                    \tag{A16}
$$
En el primer caso se pasa de las unidades de $u$ a las de $d$ con $(d/u)^{2/3}$ y $(d/u)^{1/3}$ para las dos componentes. En el segundo se cobra la comparación en $d$ y se usa $(d/u)^{1/3}e_u\le e_d$ por $\xi<1/3$. Esto elimina cualquier potencia inversa de $\omega$ en el precio del ajuste de un separador. Para todo grupo propio el cociente $J(d)/e_d$ es acotado a $n$ fijo. Para reunir toda la altura se compara el par ajustado con el de $\lfloor m/2\rfloor$ por (A16) y se cambia de unidades con razón acotada. El resultado es $O_n(e_m)$ en la norma de [45, §1], y su producto por $R_e$ tiende a cero. La condición gruesa [44, (7)] se sigue de la del centro provisional y ese error. Por ello la reunión en $m$ sólo usa información ya obtenida a alturas menores.

Para un intervalo propio, las dos medias con $(x,y)=(0,0),(0,1)$ dan
$$
                    J(t(I))\le3(e_{t(I)}+D(I))                 \tag{A17}
$$
porque el término constante y su suma con el lineal tienen módulo $\le e_{t(I)}+D(I)$. Aquí $D(I)$ usa los centros ajustados comunes y el supremo del compacto de [54], que incluye esos dos puntos. Para $r<n^{10\eta}$ basta (A16) y $e_u/e_m=(u/m)^\xi\le n^{-\xi}$, luego
$$
           J(t(I))/e_m\le C n^{-\xi+(2p+1+20/3)\eta}.             \tag{A18}
$$
Esta comparación es con $e_m$, incluso cuando $r=1$. Dividir por $e_{t(I)}$ en ese ejemplo perdería por completo el factor $n^{-\xi}$.

### 8.3. Orden de las sustituciones y constantes uniformes

Cuando $r\ge n^{10\eta}$, elijo $n$ de modo que $\theta r\ge2$. Los bloques extremos de $\lfloor\theta r\rfloor$ piezas y sus separadores internos tienen fracción de altura en $[\theta/4,2\theta]$ y son subproductos propios. En el tope $W$ del §5.1 se deja un solo factor para cada uno. Quedan a lo sumo $2n$ factores y hay un separador expuesto entre cada dos posiciones principales, contando los bloques como principales.

**Separadores.** Cambiarlos de izquierda a derecha deja en cada paso un sufijo totalmente real que empieza inmediatamente a la derecha del factor variado, termina en la punta y abarca al menos el bloque extremo derecho. Se lo reúne al tope $W$ en las dos expectativas de la diferencia. Las leyes del prefijo mixto quedan iguales entre esas dos expectativas. Se puede usar (A14) con $b_0=2n,c_0=\theta/4$. La fracción límite del separador es $\omega/(r+(r-1)\omega)$, mínima en la lista. Por (A16), $E_i\le C\epsilon^{-2p-1}e_u$ para todos ellos. Sumando y dividiendo por $e_m$, el límite superior del costo es $\le C_{\theta,n}\omega^{1/4}$ con constante independiente de $\omega$. Los umbrales de $\ell$ pueden deteriorarse con esa elección.

**Expansión.** Ahora los separadores son de referencia. El §7.1 da la suma de las diferencias individuales con todas las demás posiciones de referencia, salvo $o(e_m)$ para los parámetros fijados. En cada término individual se reúnen a $W$ los tramos completos de referencia que queden a ambos lados. Todas las reuniones y las dos reuniones iniciales en la altura $t(I)$ cuestan $o(e_m)$ por §5.1.

**Piezas interiores.** Los dos flancos contienen bloques de fracción $\ge\theta/4$. Se usa (A15) con $c_0=\theta/4$ y el mismo centro. Hay a lo sumo $r$ posiciones. La suma relativa a $e_m$ en límite superior es
$$
              \le C_\theta\log^{C_\theta}(2+n)n^{-\xi+(4p+3)\eta}.
$$
La constante es independiente de $n,\omega$. Su dependencia de $\theta$ es admisible.

**Bloques extremos.** Tras la reunión hay sólo dos factores. El libre contiguo tiene fracción $\ge1/2$, el variado fracción $\le2\theta$. Aplico (A14) con $b_0=2,c_0=1/2$. Para $\theta$ suficientemente pequeño se obtiene costo en límite superior relativo a $e_{t(I_\pm)}+J(t(I_\pm))$ a lo sumo $C\theta^{1/4}$ con $C$ independiente de $\theta,n,\omega$. Sustituir aquí el valor burdo de (A16) introduciría una potencia creciente de $n$. Su función hasta ahora fue justificar el dominio de aplicación. La dependencia real de $J$ se mantiene para absorberla.

### 8.4. Absorción y uniformidad

En una sucesión arbitraria con los parámetros ya fijados pongo
$$
 X=\limsup_\ell\max_{r<n}J(t(I))/e_m,\qquad
 Y=\limsup_\ell\max_{r\ge n^{10\eta}}D(I)/e_m .
$$
$X<\infty$ por (A16). En ambos máximos hay sólo finitos intervalos para $n$ fijo. Se pueden tomar perfiles y umbrales a distancia $o(e_m)$ del supremo y pasar a subsucesiones con límites de fracciones. Las pruebas son uniformes en esos datos. El §8.3 da $Y<\infty$ y, junto con (A17)–(A18),
$$
 \begin{split}
 Y&\le C_{\theta,n}\omega^{1/4}
        +C_\theta\log^{C_\theta}(2+n)n^{-\xi+(4p+3)\eta}
        +C_0\theta^{1/4}(1+X),\\
 X&\le4+3Y .
 \end{split}                                                     \tag{A19}
$$
En la segunda desigualdad sólo se usaron las dos medias en intervalos **propios** y se tomó $n$ grande para hacer (A18) menor que uno. La elección $\theta$ primero con $C_0\theta^{1/4}\le1/100$, luego $n$ con el segundo término $\le1/16$, y por último $\omega$ con el primero $\le1/16$, da $Y\le0.175/0.97<1/4$. Tanto $\xi-(4p+3)\eta$ como $\xi-(2p+1+20/3)\eta$ son estrictamente positivos. La altura $m$ entra en $Y$ y queda fuera de $X$. Por el margen estricto se obtiene eventualmente el supremo $e_m/2$ de [54, (1)] con umbral de $\ell$ común, pues una sucesión infractora satisfaría (A19). No se supuso un centro ya comparado en $m$.

## 9. [50] y [51] después del compacto fijo

### 9.1. Dos medias y una constante independiente de $C_*$

Tomo $\lambda\in J_m$ y una pareja $i+j=t\le m$, $1/4\le i/j\le4$, $i,j\ge m_0$. Para $t\le m_b$ las correcciones son cero. Para $t>m_b$ los dos sumandos son menores que $m$ y sus fracciones están en $[1/5,4/5]$. Se usa la suma $F_t$ de [50, §2] con centros propios, $z=0,1$, $\tau=i/t$ y la inclinación $q(x-\tau z)$ en el corte, $|q|\le1$. En $|x|\le32$ se cambia un factor por vez, usando (B) dado el otro. La inclinación va al perfil del corte. Los diámetros en cada unidad son acotados por una constante absoluta. Al ampliar hasta $W$ se usa (A9) con $e=e_t$, $B_1=1$, $B_2=C_*$ y la variante con inclinación ya comprobada. Así
$$
                    |\Psi_t(q)-\Psi_t^B(q)|\le C C_* e_t         \tag{A20}
$$
con $C$ independiente de la constante $A_0 C_*$ de comparación de centros. No se trasladó ningún centro en esta cuenta. Para recuperar las **medias crudas** al maximizar a $W$ sí se usa un centro aditivo común, por ejemplo el de $\lfloor t/2\rfloor$ en ambas piezas reales y en el total provisional. El §5.1 lo admite por las relaciones entre alturas anteriores de razón acotada y [45, §1]. Alternativamente, en las dos puntas fijas se usa directamente [46, (1)] en el total y [44, §2] para la viabilidad. Las pérdidas absolutas son menores que cualquier potencia prefijada de $\ell^{-1}$ y se acotan antes de utilizar el centro candidato de la altura nueva.

Para cada $q$ fijo, en cualquier subsucesión de $\tau$ convergente las dos referencias independientes convergen en un compacto del corte a las hojas escaladas de [43, §5]. El máximo sobre el compacto converge en esperanza por (A8). En el anillo $T\le|x|\le\min(2T,W)$ la referencia determinista inclinada, comparada con el testigo $x=\tau z$, pierde al menos $cT^2$ para $T\ge32$, puesto que la pérdida sin inclinación es $(x-\tau z)^2/\{\tau(1-\tau)\}$. Por (A8) el exceso esperado del anillo sobre el testigo aleatorio es $\le C_k T^{k\rho_0-2(k-1)}$. La suma diádica tiende a cero desde $T$ grande. Los mismos límites para las hojas se obtienen pasando cada anillo fijo al límite. Por estacionariedad de las hojas sin la parábola en el argumento móvil, independencia y completación del cuadrado,
$$
             \Psi_t^B(q)-\Psi_t^B(0)
                   =\tfrac14\tau(1-\tau)q^2+o(1).
$$
Por (A20) vale también para $\Psi_t$. Para $|q|\le C_0 e_t$ las secantes de la función convexa $\Psi_t$ desde cero están entre las secantes a $-r,r$ para $0<r\le1$ fijo y $\ell$ grande. Sus módulos tienen límite superior $\le r/16$ uniformemente por subsucesiones. Enviando $r\downarrow0$ queda $\Psi_t(q)-\Psi_t(0)=o(e_t)$ para cada $C_0$ fijo. Esta deducción sólo requiere una convergencia cualitativa de las secantes.

Escribo $U_j=A_j-a$, $V_j=B_j-b$ con $a,b$ de [43, (1)]. La contribución de las correcciones de pendiente al devolver los centros es exactamente
$$
 w_t[V_i x+V_j(z-x)]
   =w_t z(iV_i+jV_j)/t+w_t(V_i-V_j)(x-\tau z).
$$
El coeficiente del corte en unidades de $t$ tiene módulo $\le C A_0C_*e_t$ por [43, (12)] entre los dos sumandos menores. Se usa el resultado convexo con $C_0=C A_0 C_*$ y se puede exigir $|o(e_t)|\le e_t$ haciendo crecer $\ell$ después de fijar esos parámetros. Por (A20) en cero, la composición cruda y las dos medias de la altura $t$, se obtiene
$$
 \left|tU_t-iU_i-jU_j+w_tz\left(V_t-\frac{iV_i+jV_j}{t}\right)\right|
                      \le C_1 C_* e_t s_t.
$$
Con $z=0,1$ se recuperan las dos estimaciones de [50, (5)] con constante independiente de $A_0,C_*$. En $t=m$ sólo intervinieron las medias ya verificadas en §8, en $t<m$ las de la inducción.

Compruebo la cuenta entera de [43, §3]. Para una función $F$ con defecto aditivo $\le E$ en las parejas equilibradas hasta altura $j\ge12m_0$ sea $v=\lfloor j/6\rfloor$. Se sustrae la secante en $v,3v$. En cada entero $k\in[v,3v]$ se refleja la punta más próxima en $k$. Ambas descomposiciones de $2k$ son admisibles y el residuo en $k$ está acotado por $E$ más la mitad del máximo de residuos absolutos. Dicho máximo es $\le2E$. La relación $F(2v)=2F(v)+O(E)$ acota el término independiente de la secante por $3E$. Para todo $l\in[j/2,j]$ partir $l$ en tres enteros lo más iguales posible da tres argumentos en $[v,3v]$ y dos sumas equilibradas. El error de $F(l)$ respecto de la parte lineal es $\le2E+3(2E+3E)=17E$. Por tanto la variación de $F(l)/l$ es $\le68E/j$.

Aplicar esto a $F(l)=l U_l$ y $F(l)=l V_l$ con los máximos de $C C_* e_l s_l$ y $C C_* e_l\,l s_l/w_l$ hasta $j$ da [43, (11)] con un nuevo prefactor absoluto respecto de $C_*$. Se rehace la cota hasta **cada** $j\le m$ a la pendiente común actual. Las alturas $j\le m_b$ están en la base. Para (12) se duplica la menor altura truncando el último paso. En las unidades de la menor aparecen las series con factores $2^{-2k/3}$ y $2^{-k/3}$ contra $2^{(k+1)\xi}$, sumables por $\xi<1/3$. De ahí una elección finita de $A_0$ independiente de $C_*$. Sumar directamente cotas anteriores ya multiplicadas por $A_0$ habría aumentado la constante inductiva.

En la dirección de pendientes, la comparación de medias crudas en $|z|\le1$ viene de (B) para soportes puntuales de diámetro uno en todo $J_m$. Para dos pendientes próximas se evalúan las dos cartas en $V=m\mu$ y $m\mu+w_m(\mu)/4$, en el solapamiento si $m|\mu-\lambda|\le\min(w_m(\mu),w_m(\lambda))/4$. El peso crudo con piso es el mismo en media en ambas cartas. Restar una vez acota la corrección de valor y restar las dos restas acota la de pendiente. Para $Z=m^{1/3}|\mu-\lambda|/\ell$ bastan $O(1+Z)$ pasos, y en la corrección de valor se añade la suma de las pendientes acumuladas por las longitudes de los pasos. Da $O(e_m s_m(1+Z)^2)$ en valor crudo y $O(e_m s_m(1+Z))$ en pendiente multiplicada por $w_m$. La resta de tangentes sin corrección es $-4z^2/(1+\sqrt{\mu/\lambda})^2$ en altura normalizada para $V=m\mu$. Se recuperan [43, (3)–(4)] sin regularidad de la rama del ajuste.

### 9.2. Diámetros grandes y el experimento del flanco largo

Para [51] se trabaja ya con los centros comparados, sin usar (B) a altura $m$ en el diámetro que se quiere demostrar. Para $R_0\le R\le R_c$ pongo $k=\lceil R^{12}\rceil$ y divido en piezas de alturas enteras equilibradas $d$. Entonces
$$
 \tau=d/m\asymp R^{-12},\qquad
 d\ge c\ell^{1/20-12/10^6}\gg m_0,\qquad
 \kappa\le C R^{12}\ll\ell^{1/60000}.
$$
En las piezas reales se usa el centro de $m$, aplicando (A2) y [43, (12)]. Se telescopa de izquierda a derecha al tope $W$ y en cada variación se reúnen los flancos homogéneos por §5.1. La suma de las pérdidas absolutas sigue siendo de potencia arbitraria porque $k$ crece a lo sumo polinómicamente en $\ell$. Con $b\le3$ la restricción a $8R$ cuesta $\le Ce_m R^{-100}$ por variación. En (A9) las potencias de $R$ son a lo sumo $p-(2-\rho)h$ y $9p-(2-\rho_0)q$ respectivamente. El segundo cálculo usa $\tau^{(1-2p)/3}\le C R^{8p-4}$ y $q$ arbitrariamente grande fijo.

En unidades de $d$ el intervalo es $I=[-8R\tau^{-2/3},8R\tau^{-2/3}]$, de longitud $\le C R^9\ll R_e$. Hay un flanco de altura $l\ge m/3$, que leo desde la izquierda por la inversión descrita en §7.2 si hace falta. Sean $F$ su perfil completo de salida y $G$ el de la otra entrada, independientes, $H(x)=\max_y\{G(y)-(x-y)^2\}$, $v=\max(F+H)$ y $D=R^{1/20}$. En todos los ensayos de las siguientes dos subsecciones se mantiene la independencia de la pieza variada de altura $d$.

Para $L=8d$ o $L=\lceil dR^{3/4}\rceil$, la posición $z$ al comenzar las últimas $L$ filas y la salida $x$ de un óptimo de ese flanco cumplen, en las unidades de $d$,
$$
 \frac{|z-x|}{(L/d)^{2/3}}
       \le C R(L/m)^{1/3}+C Z'(R l/L)^\chi .
$$
El primer término viene del desplazamiento de la cuerda y el segundo de [46, (4)] sobre una ventana de tamaño $C R$ en las unidades de $l$, con $L\gg d_{**}$. Para $R$ grande $L\le l/2$. El primer término es $O(R^{-11/4})$. Con $\chi=10^{-5}$ y $Z'\le R^{1/1000}$ el segundo es $\le C R^{1/1000+13/10^5}=o(R^{1/400})$. El fallo es de potencia arbitraria en $R$ por los momentos de [46]. Se trata de todos los óptimos y todas las puntas permitidas, incluso los elegidos usando el ambiente.

En $L=8d$ se tiene $|z-x|\le R^{1/200}$ para $R$ suficientemente grande. En una ampliación de $I$ de ese tamaño el peso terminal, en unidades de $d$, dista de $-(y-z)^2/8$ a lo sumo $R^{1/100}$ salvo fallo de potencia arbitraria, por (A8) en las unidades propias y $9\rho_0<1/100$. La viabilidad es simultánea por [44, §2]. Conservar el inicio de un óptimo de $F(x)$ y reemplazar su final por el mejor disponible hacia $y$ da
$$
 F(x)-F(y)\le (|x-y|+R^{1/200})^2/8+2R^{1/100}.
$$
Para un par de valor $\ge v-D$ se tiene $|x-y|^2\le D+F(x)-F(y)$ por comparación con la diagonal. De hecho resulta $|x-y|\le C R^{1/40}$, suficiente para la cota $R^{1/4}$ de [51, (7)].

### 9.3. Impedir cadenas largas sin condicionar en el nivel

Ahora $L=\lceil d R^{3/4}\rceil$, $a_L=(L/d)^{1/3}\asymp R^{1/4}$, $b_L=a_L^2\asymp R^{1/2}$. Fijo una lista determinista de $n_R=\lfloor R^{1/10}\rfloor$ intervalos $J_i$ de longitud $10R^{1/2}$ a distancia mutua $\ge R^{3/5}$. Amplío cada uno en $b_L R^{1/200}$ para admitir las entradas $z$ del tramo final. Con el perfil $F_0$ de las filas anteriores y el núcleo $D_L$ de las $L$ filas, ambos en unidades de $d$, defino
$$
 Y_i=\max_{z\in J_i^+,\,x\in J_i}\{F_0(z)+D_L(z,x)+H(x)\}.
$$
En el acierto de §9.2 para ese $L$ y de viabilidad, $Y_i=\max_{J_i}(F+H)$ simultáneamente. La desigualdad superior se obtiene por concatenación cruda y la inferior usando un óptimo completo del flanco. La posición de corte controlada pertenece al intervalo ampliado. Esto es una igualdad en un evento de alta probabilidad y no altera la definición de los ensayos fuera del evento.

En unidades de $L$ los diámetros conjuntos de las dos proyecciones son $\le C R^\delta$ con $\delta=1/200$ y los huecos en ambos lados son $\ge c R^{1/10}$. La ventana total tiene tamaño $\le C R^9$. Los rectángulos se acoplan con copias independientes por los tubos de [46, §5], o [44, §4] para los libres. La suma de $n_R$ probabilidades es de potencia arbitraria por la separación. Se hace independientemente de $(F_0,G)$. Los ensayos $Y_i'$ con las copias son independientes dados $(F_0,G)$ en su ley **sin condicionar en ningún acierto**. Se pueden incorporar las dos correcciones afines de $D_L$ a los perfiles. El núcleo en unidades de $L$ es de altura menor que $m$.

Un intervalo cerrado de longitud $2D$ se vuelve de longitud $\le u=C'R^{-1/5}$ en esas unidades. Para un escalar real $X_1$ y su referencia $X_2$, la desigualdad (A13) da, para $w\le u$,
$$
 \Pr(b\le X_1\le b+w)
  \le \Pr(b-2u<X_2\le b+w+u)+4\delta_{\rm ley}/u .
$$
Se aplicó (A13) a la cota de $\Pr(X_1>b-u)$ y en sentido inverso a $\Pr(X_2>b+w+u)$. Esto cubre átomos en las puntas para la ley real. Por [38, (1)] sumada sobre subcuadrados de lado uno y por (B) en $L$, la probabilidad condicional de cualquier intervalo de longitud $2D$ para $Y'_i$ es
$$
   \le C R^{2\delta}\log^C(2+R)u^{2/5}
                   +C e_L(C R^\delta)^p/u \le 1/2 .
$$
La primera potencia neta es $2\delta-2/25=-0.07$. Para la segunda se tiene $e_L\le\ell^{-1/1000}\le R^{-1000}$ y $\delta p=50$. Las condiciones de [38] valen simultáneamente porque $L$ domina cualquier potencia fija de $\log R$, y $R^\delta=o(L^{1/3})$. Para la naturaleza libre se omite el segundo sumando.

El nivel $v$ de la prueba es aleatorio y depende de los mismos tramos. Si todas las $Y_i'$ pertenecen a $[v-D,v]$ se cumple $|Y_i'-Y_1'|\le D$ para $i>1$. Se condiciona en $Y_1'$ además de $F_0,G$. La probabilidad es $\le2^{1-n_R}$ independientemente del valor de $v$. Se reincorporan los fallos de igualdad de ensayos y de acoplamiento por unión. Así se comprueba [51, (8)] para cada lista determinista.

Cubriendo $I$ por celdas de longitud $R^{1/2}$, un grupo de activas con saltos de índices $\le4$ y diámetro $>R^{3/4}$ permitiría una de esas listas, empezando una celda después del inicio y con separación de inicios $2R^{3/5}$. En efecto $2n_R R^{3/5}+11R^{1/2}<R^{3/4}$ para $R$ grande y cada intervalo contendría una celda activa entera. Basta sumar sobre $\le C R^9$ inicios deterministas. Los rectángulos resultantes, ampliados en $R^{1/4}$ del lado de salida, cubren todos los pares competitivos, tienen diámetros conjuntos $\le C R^{3/4}$ y huecos $\ge\sqrt D$ en ambos lados.

Por la regla de cobertura de §1.4, el costo por variación en unidades de $d$ es a lo sumo
$$
 C e_m R^9\left(R^{9p-(1/20-9\rho)h}+R^{3p/4}\right).
$$
Las excepciones, todas exteriores a $d$, cuestan $C_Ae_m R^{9p-A}$ por la básica. Al volver a las unidades de $m$ se puede descartar el ahorro $\tau^{1/3}\le1$. El primer exponente dentro del paréntesis es $<0$ con margen mucho mayor que $100$ por $h\ge10^4 p$, $\rho\le10^{-5}$. Tras sumar $k\le C R^{12}$ variaciones y los errores de ventana, queda
$$
           C e_m(R^{21+3p/4}+R^{-88})+O_B(\ell^{-B}) .
$$
Como $21+3p/4=7521<10000$, se puede elegir $R_0$ suficientemente grande sin conocer la subdivisión ni el ajuste del compacto. Esta es la independencia relevante para que §8 se pueda usar en ese mismo $R_0$.

## 10. Cierre en [55] con orden exacto de constantes

Para $\nu\ge1$ fijo, $p=10^4$, $\xi=1/(2000\nu)$, $\eta=\sigma=\xi/(10^4p)$, $\alpha=1/(100p)$, $\rho=\eta/100$, $\rho_0=\rho/2$ y $h=\lceil 10^5(p+10)/\min(\sigma,\alpha)\rceil$, se cumplen simultáneamente las siguientes comprobaciones.

| Uso | Condición verificada |
|---|---|
| [41, (1)] y [53, §1] | $\rho<\sigma/10$, $h\ge100(p+10)/\sigma$ y $M=N\epsilon\ge\sqrt N$ en el rango de §8.1. |
| [42, §5] y [52, §1] | $\alpha<1/(48p)$, $6p\alpha=0.06$, $\rho<\alpha/6$, $h\ge20(p+2)/\alpha$. |
| [48, (7)] y [49] | $\lambda_h>1$, $(2-\rho)h>p+1$, $H_*\ge2h+4$ suficiente para una ley y saturación, con momentos auxiliares mayores cuando se los solicite. |
| [51] | $\rho\le10^{-5}$, $h\ge10^4p$, $12/10^6<1/60000$, $9/10^6<1/10000$. |
| [54, §§2 y 5] | $(4p+3)\eta<\xi$, $(2p+1+20/3)\eta<\xi$, $\xi<1/3$. |
| Tamaños físicos | $\ell^{-1/500}\le e_d\le\ell^{-3/2000}$, $e_dR_e=o(1)$, $R_e m_0^{-1/3}=o(\ell^{-1/1000})$. |

Los exponentes extremadamente grandes son constantes finitas al fijar $\nu$. No se deduce una uniformidad adicional en $\nu$ ni un umbral numéricamente pequeño de $\ell$.

El orden de construcción de las constantes difiere del orden de aplicación de los lemas en una altura.

1. Se fijan los exponentes, los órdenes de cola de una ley y las potencias auxiliares para las cotas que se usarán. Se fija $\delta$ según $p$ para [33]–[36] y el argumento de series cortas. Los órdenes de momentos se pueden aumentar para las uniones posteriores, siempre en una cantidad finita y antes de aumentar $\ell$.
2. El §9.1 da un valor de $A_0$ independiente de $C_*$. Se usa que los costos de (A20) son proporcionales a $C_*$ con prefactor independiente de $A_0$ y el término de una inclinación del orden $A_0 C_* e_t$ acaba siendo $\le e_t$. Esa última exigencia afecta sólo al umbral de $\ell$ para constantes ya elegidas.
3. Dados $A_0$ y los exponentes, §6.3 fija $q,k,\Lambda$ y luego $C_*$. Este $k$ es fijo para la propagación fuerte. El $k=\lceil R^{12}\rceil$ de [51] se decide en función del diámetro en cada ensayo.
4. Con esas constantes, §9.3 fija $R_0$. Las leyes reales de los flancos en ese argumento usan el centro de $m$ sólo a través de los coeficientes ya comparados con tope $A_0C_*$. Por tanto $R_0$ no depende de la construcción interna del ajuste en [54].
5. Se elige $\theta$ por el caso de dos factores de (A14), en el que la constante no depende de $\theta,n,\omega$. Después se fija $n$ por las exigencias de calibración, altura mínima de subproductos grandes, (A15), (A18) y (A19). El grado del polilogaritmo de (A15) puede depender de $\theta$. Finalmente se elige $\omega>0$ por el cambio de los separadores, que sí admite constantes dependientes de $\theta,n$. Se hacen todas las aproximaciones con estas elecciones fijas antes de $\ell\to\infty$.
6. Se toma $\ell$ suficientemente grande. Para las pérdidas absolutas en $W$ se elige la potencia mayor que $1/500+2h/10^6$ con margen para los factores polinómicos. Para las aproximaciones cualitativas en §7 se trabaja a tope fijo, se toma límite superior en $\ell$ y se incrementa el tope. En §5.3 se hace lo mismo para cada sumando diádico bajo un mayorante sumable. Las estimaciones para $\theta$ y $\omega$ son desigualdades uniformes para los límites superiores así obtenidos. No se requieren tasas de variación total o de acoplamiento cuando una fracción tiende a cero en simultáneo con $\ell$.

Para el **paso en una altura** el orden es el siguiente.

* En la base hasta $m_b$ se usan [44, §§3–5] y los coeficientes sin corrección. Para $m>m_b$ se tienen las hipótesis de las cuatro pruebas y las comparaciones en todas las alturas menores en sus dominios completos. El anidamiento de $J_d$ conserva la pendiente en todas las piezas, incluso si una tiene fracción muy próxima a uno. Para [45] se usan los dominios completos de las alturas menores, porque allí sí hay traslados entre cartas. De [43, (12)] desde $m_0$ se deduce [44, (7)] en las alturas menores y en el centro provisional. En efecto la cota para la corrección de pendiente multiplicada por $\sqrt\ell$ es $O(e_{m_0}m_0^{-1/3})$ y la del valor dividido por $\sqrt\ell$ es $O(e_{m_0}m_0^{-2/3})$.
* [45] y [46] dan los momentos y los tubos a las alturas menores y, en $m$, con centro provisional. Los usos de esa altura en [54] satisfacen la variante de centro admisible por §8.2. Para el flanco completo de [52], [47] sólo se aplica en alturas menores donde ya está (B).
* Se elige para cada $\lambda\in J_m$ el par de [53, (2)]. El §8 obtiene (B) con margen en $[-R_0,R_0]$, luego para cualquier intervalo de longitud $\le R_0$ por traslación simultánea. El §9.1 recupera la comparación de centros en altura por las dos medias y en pendiente por los puntos de diámetro uno. A continuación §§9.2–9.3 dan (B) hasta $R_c$. Por fin §6 da (C), (U), (S) y la saturación de las cuatro pruebas hasta $R_e$.
* La prueba de momentos a un orden solicitado se deduce de los datos inductivos de distancias y centros, mediante [45] y [46]. No exige añadir a la hipótesis de cada altura una cota de momentos de un orden superior al de la anterior. Las constantes de esos momentos son uniformes una vez fijados los parámetros. Esto evita una sucesión de órdenes crecientes a lo largo de las alturas. Los umbrales se pueden comprobar por contradicción tomando la primera altura de falla en una sucesión $\ell\to\infty$. Todos los argumentos anteriores se aplicarían a esas alturas con las mismas constantes y (A19) deja holgura estricta. La recuperación de los datos inductivos excluiría esa falla. Tras el cierre se pueden volver a aplicar [45]–[47] para cualquier orden fijo adicional.

La calibración sólo se evalúa en parámetros deterministas. Ningún paso necesita elegir en función de las marcas una rama de la ecuación escalar. La uniformidad obtenida es la de las comparaciones para datos deterministas, con la extensión condicional que conserva la ley indicada.

## 11. Del teorema a la ley en un punto y límites del dictamen

En las duraciones $V_0=d\lambda$ y $V_1=d\lambda+w_d$ la diferencia media entre $K_d^0$ y $K_d^f$ es $\ell^{10+4\nu}$ por la probabilidad de inviabilidad. [44, §2] la hace menor que toda potencia fijada de $\ell^{-1}$ uniformemente. Con $M_d(V)=\mathbb E K_d^0(0,V)-\mathbb E P_d^{\rm raw}(0,V)$, (B) en esos dos puntos y umbral de media da
$$
    |M_d(V_i)-d(A_d-a)-i w_d(B_d-b)|\le (1+o(1)) e_d s_d,
                     \qquad i=0,1.
$$
De ahí $d|\bar A_d-A_d|+w_d|\bar B_d-B_d|\le(3+o(1))e_d s_d$ para los coeficientes de [55, (3)]. En las comparaciones de alturas, el error de la altura mayor $j$ leído en las unidades de $i\le j$ cuesta $\le C e_j(i/j)^{1/3}\le C e_i$. Entre pendientes el cambio de corrección en valor cuesta a lo sumo $C e_d s_d(1+Z)$ con el $Z$ de §9.1, admisible en [43, (3)]. Se conservan esas conclusiones con cambio de constante. Las pruebas básicas en el centro construido por calibración tienen prefactor uno. El solo argumento del cambio de centro por las medias permite un prefactor fijo mayor.

En $z=0$, (A13) con margen tendiente a cero y $e_d$ dividido por el margen también tendiente a cero transfiere la ley límite de la referencia. El cambio a $\bar A_d$ cuesta $O(e_d)$ en unidades de $s_d$, y las tres versiones del peso coinciden salvo inviabilidad. Así se obtiene [55, (5)] para cualquier sucesión admisible. La corrección de medias crudas mantiene la media de la referencia al descontar su tangente, de modo que la ley límite es Tracy–Widom GUE en la convención de [28, (1)]. Las cotas de cualquier orden fijo de la versión finita dan integrabilidad uniforme de cada potencia fija usando un orden mayor. La versión cruda con $-\infty$ en inviabilidad sólo se usa aquí en distribución.

**Conclusión.** La auditoría confirma la deducción de las tres partes de [55] y de su consecuencia puntual bajo las entradas del §1.1. Quedan explícitos los lugares en que se conserva una diferencia de leyes al pagar un fallo, las dos aplicaciones de orden distinto de las ventanas, y las condiciones de las elecciones comunes. Lo probado en esta interfaz concierne a las visitas obligatorias y a una salida por perfil en los acoplamientos cualitativos. Identificar la ley conjunta de todo el núcleo y transferir a OSBD requieren los argumentos adicionales de la línea de investigación.
