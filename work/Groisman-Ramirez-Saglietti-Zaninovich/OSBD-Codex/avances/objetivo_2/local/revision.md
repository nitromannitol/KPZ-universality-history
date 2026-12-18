# Revisión adversarial de las probabilidades locales

## 1. Ensayo, cuerdas y valores

El 14 de diciembre de 2026 **auditar_ensayo** y **auditar_valor** revisaron por separado [ensayo](ensayo.md), [cuerdas](cuerdas.md) y [valor](valor.md). Ambos dictámenes fueron favorables. La comparación de los cuatro movimientos se aplica antes de imponer el éxito. La traslación de una sola hoja conserva las condiciones sobre incrementos, y el costo del recorte se paga una vez para la unión disjunta. Se verificaron los márgenes abiertos y cerrados y el orden de los parámetros. En las parejas diagonales trasladadas importa la diferencia de centros $O(W_i)$ incluso al salir de la caja de radio $r^{-2a}W_i$. En (IntervaloFino) se multiplica para índices fijos antes de unir sobre subconjuntos. Los datos se separan por extremo. El exponente casi uno, por sí solo, deja abierto el equivalente puntual.

## 2. Las fases y las renovaciones

Dictamen favorable de **auditar_fase** sobre [fase](fase.md). En (PasoElegido) el crecimiento de las celdas iniciales es polinómico en el número de pasos. Se verificó el orden de los umbrales de la unión, el descarte ponderado en la llegada y la necesidad de usar las dos filas vecinas en la duplicación de una marca. La masa de los pares conservados para frecuencias pequeñas es al menos $3p/16$. En frecuencias altas el cambio es exactamente uno.

Dictamen favorable de **auditar_renovaciones** sobre [franjas](franjas.md), [grupos](grupos.md) y [renovar](renovar.md). En (Rival) la selección del certificado es decreciente y la condición relajada del rival creciente en el fondo. El peso al reintegrar las listas es a lo sumo uno. La cobertura de los grupos se puede medir en el exterior aun cuando su probabilidad se controló con los candidatos de la muestra completa. Se aclaró en [renovar §2](renovar.md) que se usa el control geométrico de todas las parejas, incluso cuando la finitud del precio exterior cambia entre muestras. Para el telescopio bastan $O(K^2)$ cuadrados. Las renovaciones individuales son independientes dado el fondo. Sus medias condicionales como funciones del fondo pueden depender unas de otras.

## 3. Corte de trabajo y recuperación

El último registro anterior al corte era de las 05:04:11 de Chile. El 14 de diciembre de 2026 quedó interrumpida por el límite de uso la primera revisión de [malla](malla.md) y [puentes](puentes.md). Los dos archivos estaban completos y [doble](doble.md) también se había guardado, aún sin dictamen. Faltaba escribir la inversión por bandas. Se conservaron las versiones de estas diez notas y sus huellas en el [inventario del corte](../../../CONSOLIDADO_DENSIDAD_FIJA/control/corte.json).

**retomar_malla** revisó de nuevo ambas pruebas espaciales con dictamen favorable. En [malla §2](malla.md) se puede usar $x_0=i_j-cT$, $f_i=h_i(-T)+\rho i$ y $g_{i_j}=Tv(\rho)-\rho i_j$. El error de redondeo en el tubo se absorbe en una fila. En §3 se entiende $p>m$ al integrar la cota móvil de $q^{-p}$. El costo del núcleo con signo queda acotado por (CotaEnteros) antes de transportar el test. La uniformidad en todos los enteros es en error absoluto. Para dividir por la probabilidad en el rango creciente, en norma euclídea basta $c_1^2<2d(\inf\chi)\gamma$ con la notación de [puentes](puentes.md).

**retomar_doble** emitió dictamen favorable para (FranjasValor), (RivalValor), (ProductoBanda) y (ErrorLocal). Verificó el exponente $14-4\epsilon\le14$, el control uniforme de las esperanzas en la banda y el uso de $O(K^3)$ pruebas comunes. En el éxito, con $L=C_1Q^{2\alpha}b$, $|Y-M_A|\le4KL<h_*$. Se requiere un mismo residuo módulo uno para invertir en la banda que toca $\pm\pi$. La demostración de la inversión se revisará aparte.


## 4. Inversión, leyes y pruebas de trayectoria

**bandas_leyes** revisó [bandas](bandas.md), [leyes](leyes.md) y [observables](observables.md). Dictamen favorable para los tres argumentos bajo (CU) en compactos interiores. Se comprobó que las derivadas en el borde de la última banda se anulan y que ambas fases coinciden porque los coeficientes de $Y$ suman uno. Al cambiar de unidad se usa $\sigma\phi_{L/\sigma}(y)=\phi_L(y/\sigma)$. La masa de un intervalo admite precios reales pues el redondeo separado cambia el premio en menos de dos unidades. Se precisó que para la inversión en un átomo se exige el residuo común.

Se verificaron la normalización de la dilatación de GOE, la varianza dos de la entrada, la independencia del futuro y el orden del recorte. En el detalle éste cuesta $O(L e^{-cD^3})$, frente a $O(B e^{-cD^3})$ para la masa. Se repone $H^+$ a costo $O(B e^{-cT})$. El exponente de (TVLocal) se obtiene eligiendo el radio central creciente después de las dos potencias de los errores. La reducción del radio $\alpha_0$ para (NormaBanda) es independiente del parámetro de las renovaciones. Se verifica (CambioTest) para toda selección medible de trayectoria óptima. Para tests generales que ven los relojes se debe probar esa hipótesis.


## 5. Campo y geodésica a una altura entera

**auditar_condicional** revisó [campo](campo.md), [acoplar](acoplar.md), [condicional](condicional.md) y [unicidad](unicidad.md). Dictamen favorable para (PuenteKPZ) y (CorteUnico) bajo (CU), con una corrección de cita incorporada. La existencia simultánea para todas las parejas de puntas, necesaria para el origen aleatorio ganador, se apoya en [Dauvergne, Ortmann y Virág, lema 13.2](https://arxiv.org/pdf/1812.00309#page=66). El teorema 12.1 fija las puntas.

En (CampoCamino) se toma $\delta<\min(1/7,5/(A+6))$. Se verificó la unión de costo $O(u^{11.5-3A/4})$ y el desplazamiento de nodos al renovar franjas completas. Se exige independencia del futuro y $s\ge0$ con entrada extensa. La cota ponderada en norma BL es absoluta. La división es uniforme cuando la densidad está acotada inferiormente por una constante positiva. En (DosAnchos) se pagan $2w$ y $2w+h$ antes de restringir al éxito. En la última estimación las potencias $\gamma-s$, $vp'-1$ y $s(1-\epsilon)-\epsilon-8v$ son positivas en el orden indicado. La versión continua conserva una única trayectoria del problema prescrito en cada nivel de densidad positiva. No se afirma unicidad global para todas las puntas del campo condicionado.

## 6. Alturas simultáneas

**auditar_destinos** dio dictamen favorable para [destinos](destinos.md) y [escalera](escalera.md) con $m,R,\Delta$ fijos y separación por espacio o por tiempo. Comprobó la independencia de las dos losas complementarias, el transporte en ambas direcciones con ventanas disjuntas aun para llegadas casi simultáneas, el costo de reconectar los tramos enteros y la integración de (ErrorLocal) después de retirar el fallo geométrico. En (ProductoBanda) se pide un orden de fallo fijo antes de fijar $K$, precisado en destinos §4.

La inducción paga el peso previo sólo en dimensión estrictamente menor y permite $\beta=1/64$ independiente de la potencia del peso. Los factores posteriores quedan suaves. Se verificaron la desintegración Hölder y su compatibilidad, la comparación BL absoluta de (PuenteVector), el paso por ortantes para (AiryLocalVector) y ambos errores de variación total. Para dividir uniformemente se requiere una cota inferior positiva de la densidad conjunta. Las tasas para $G=1$ en una sección no se atribuyen al campo condicionado.

## 7. Huecos arbitrarios a tiempo común

**revisar_anillos** validó (Anillos), (Reserva) y (MasaCercana) de [anillos](anillos.md) y [cercanos](cercanos.md). Para (MasaExcepcion) señaló que una cobertura por una unión no numerable no estaría controlada por la suma de probabilidades individuales. En una fila, por ejemplo, la existencia de alguna marca en el intervalo es una unión no numerable de sucesos nulos. Se adoptó la formulación propuesta con una sola cubierta por cada intervalo de la partición finita, y se precisaron la medibilidad de las máscaras y la independencia conjunta de las copias auxiliares. Es la versión validada y usada en adelante.

Se comprobaron las razones geométricas en la composición del techo y del piso, la independencia de sus constantes respecto del factor de inducción, el orden de la integración y $M(V/2)=M(V)+6$ cuando hay activas. La prohibición de los tubos posteriores vale para todo instante y ambas lecturas de cada marca. El peso de los destinos pequeños se absorbe en $V^{4m}$ y la suma por primer éxito no exige monotonía.

## 8. Tiempos locales de la semilla

**revisar_ocupacion** emitió dictamen favorable para [aisladas](aisladas.md) y [ocupación](ocupacion.md). Se precisó que en la notación de las losas $b_k$ sólo se usa para $k\ge1$, reservando $b_0$ para la unidad global. El dictamen verifica las dos agrupaciones de fallos, la separación de precios en las dos elecciones, los requisitos de (Inversion) y la ganancia $\delta^{1/16}$ por factor aislado. En (MomentosOcupacion) los huecos pequeños y las aisladas dan una potencia al menos $m/32$, incluyendo repeticiones. Las mallas pierden $2/m$ y $5/m$ y admiten átomos en los cortes deterministas de redondeo. La aplicación de (PaisajeConTasa) incluye el costo de los fallos en $L^p$ y la continuidad de la integral para cada deriva medible admitida. La uniformidad de las constantes no supone una realización simultánea para todas las derivas.

## 9. Entradas extensas y equilibrio a tiempo fijo

**auditoria_extensas** verificó [extensas](extensas.md) y [local browniano](localbrowniano.md). Dictamen favorable para (OcupacionExtensa), (SeccionExtensa) y (LocalBrowniano) con la precisión incorporada en el enunciado de que el acoplamiento es para cada $n$ y $\rho$. Una única pareja con el mismo browniano en coordenadas ya reescaladas para todo $n$ sería imposible por la relación entre $Y_{2n}(y)$ e $Y_n(2y)$. Esto deja abierta la utilización de un único browniano en coordenadas originales, reescalado junto con el perfil.

Se comprobó la cota para el origen usando $0\in\mathcal J$, la absorción de la variación de entrada antes de recortar, la disponibilidad de dos intervalos aun con eventos que ven el dato y la uniformidad de la comparación por celdas. La selección de un intervalo aleatorio de niveles en la salida estacionaria usa Cauchy–Schwarz y momentos de la corriente. Las cotas por cada deriva no aseguran un supremo aleatorio sobre la clase. Se precisó la posibilidad de una sucesión auxiliar de redondeos para la existencia de la densidad.
