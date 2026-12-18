# Revisión de las observaciones locales

## 1. Independencia respecto del pasado

14 de diciembre de 2026. Revisión independiente de **auditar_moviles** favorable para [pasado](pasado.md), [cortes](cortes.md) y [frecuencia](frecuencia.md). Se verificó que los reinicios conservan las marginales dadas las dos raíces. En (CorteMovil) la torre se aplica por celda de forma previa a la suma. Se precisó que son enteros los extremos en unidades de longitud, sin exigirlo para los tiempos. Se verificaron el recubrimiento por ventanas deterministas y el costo de la rara excepción de transporte, incluyendo los dos factores de separación bajo Cauchy–Schwarz.

Revisión independiente de **auditar_vertical** favorable para [vertical](vertical.md) y [transición](transicion.md). Se verificaron el descuento de (PiezaTiempo), el signo de la diferencia por enviar, la cobertura del gradiente extremo y el margen para las lecturas de relojes. En los intentos activos, la probabilidad de fallar en cada paso se controla dada la historia al inicio del intento. La integración de la subley cancela los normalizadores y evita multiplicar por el número de celdas. Se logró (PasadoTemporal) con la misma uniformidad que en el corte espacial. En ambos casos se traslada la lectura a la unidad y se omite la ubicación en la celda.

## 2. Localización y promedios por unidad

Dictamen independiente de **auditar_promedio** favorable para [tubos](tubos.md) y [promedio](promedio.md). El costo junto con la presencia mantiene el factor de separación también para la muestra con relojes cambiados. Se verificaron la independencia al condicionar en el más tardío de los cortes, el uso de la indicadora sólo ante la suma tras volver al test original completo, el paso a prefijos y el cono hacia la izquierda. Se aclaró el truncamiento al alcanzar la última fila disponible para las lecturas de la historia de gradientes.

## 3. Historias a ambos lados y frecuencias

**auditar_puntos** dictaminó favorable sobre [historia](historia.md) y [puntos](puntos.md) con una corrección. Al pedir gradientes posteriores a cada marca el cono que comienza a la izquierda de las filas observadas debe llegar a cubrir tiempos hasta $t+R/c+n$. Se corrigió su media a $R/c+2n$, manteniendo para el cono de la masa la media $R/c+n$. El fallo conserva costo exponencial por $n\le R$. Se verificaron el transporte de la unidad aceptada, la probabilidad $c_J$, los sesgos por punto y unidad, el control de masas positivas pequeñas y la normalización de las curvas límite.

## 4. Reparto y centrado

Dictamen independiente favorable de **auditar_reparto** sobre la reparación del cono temporal en [historia](historia.md) y [reparto](reparto.md). La consulta local para el reparto usa $(x-m,x+2m]$. Se verificó la carga máxima por unidad, la normalización por la intensidad temporal y el paso al límite antes de escoger la truncación. El error es uniforme en los umbrales deterministas por fuera de la esperanza.

## 5. Funciones analíticas y término constante

Dictamen independiente favorable de **auditar_transformada** sobre [transformada](transformada.md) y [constante](constante.md). Se verificaron la selección del corte pequeño, el uso de (CuentaCentrada) antes de integrar, la continuación meromorfa, la corrección de la cola subcrítica y la sustracción a $1/2$. En (ConstanteLocal) el borde contribuye $b_\rho$ y se cancela el logaritmo de $d_0$. Se aclararon los dos límites al pasar a la partición de deriva cero.
