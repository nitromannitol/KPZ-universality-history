# Tasas del equilibrio cerca del eje

**Contactos, transporte de alturas y aproximación browniana del perfil**

**Manuscrito de investigación · Tomo XVII · 15 de diciembre de 2026**

## Resumen

Para el equilibrio ordinario de OSBD damos una tasa de potencia en la aproximación del perfil espacial por el movimiento browniano, uniforme al tender la dirección al eje. Por otra vía acotamos el exceso de contacto en dos destinos orientados a cualquier potencia menor que uno del inverso de la escala de altura.

## Modelo y convenciones

Cada fila $i$ se actualiza por $h_i\gets 1+\max(h_i,h_{i-1})$ en sus marcas de Poisson de tasa uno, independientes entre filas. El gradiente es $\eta_i=h_{i-1}-h_i$. Su media es el precio físico $r$, el flujo es $v(r)$ y la dirección es $c=v'(r)$. En el estudio de contactos se toma $M=c^{-1/2}$. En el de transporte usamos $r=Mp$ en un compacto de precios reducidos $p<0$ y entonces $c^{-1/2}\asymp M$.

## Alcances

Los parámetros son deterministas. La masa de una arista se integra sobre las filas y en tiempo físico. En los recintos de [318] se pasa a la época reducida dividiendo por $M^2$. Los errores de la comparación del perfil en [356] son uniformes cuando la escala $M$ y el número $n$ de filas superan umbrales separados. Esta revisión es interna.

## Masa y renovación

En [351] y [352] se protege la prueba exterior a cada punto. Se acota la masa con un error aditivo independiente del horizonte. En [353] la renovación en tres filas sirve para estimar la frecuencia de exteriores favorables bajo la ley con punto. En [354] se prolonga el empalme por varios niveles. El control en variación total se obtiene en media para dos datos de partida independientes, a un mismo precio y con $n\le n'\le 2n$.

## Perfil y varianza

En [355] se transporta la suma sobre una ventana contra un test de alturas. El control de actividad se hace después de integrar en el tiempo. En [356] la entrada reducida y centrada se observa con interpolación lineal en $n\,\cdot$ sobre $[-D,D]$ fijo y se divide por $\sqrt n$. Para algún $0<b\le1/20$ y todo $0<e_2<b/4$, la aproximación browniana tiene error $O(n^{-e_2})$ en distancia de Wasserstein de orden uno para la norma uniforme. El browniano tiene amplitud $\sqrt{\chi(r)}/M$, con $\chi$ la varianza asintótica por fila.

## Exceso de contacto

En [359] se toman dos destinos deterministas distintos $(x,t),(y,s)$ con $x\le y$ y $t\ge s$. A tiempos iguales, al aumentar la distancia se deduce $0\le c\chi(r)-v(r)\le C_\epsilon c^{1/2-\epsilon}$. Su prueba usa el proceso inverso del modelo libre de [357]. Las barreras de [358] permiten cambiar las alturas entre dos filas de borde sin afectar a la evolución exterior durante la losa.

## Dependencias

Las construcciones de candidatos y el intercambio están en los tomos VIII y IX. La geometría a escala adaptada y la ley con punto se desarrollan en X, XII y XIII. Se usa también la concentración afín de [329] del tomo XIV. Las versiones de las propuestas de densidad fija [DFK] y los alcances de sus revisiones se identifican en los capítulos. En ningún paso se exige una tasa de convergencia al directed landscape.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

* **[Pareja]** *El logaritmo de dos visitas vecinas. Cálculo de la forma de OSBD cerca del eje*. Tomo XI de la investigación cerca del eje, diciembre de 2026.

* **[Ramas]** *Ramas y contactos cerca del eje. Caminos y transporte en el equilibrio de OSBD*. Tomo XII de la investigación cerca del eje, diciembre de 2026.

* **[Empalme]** *OSBD hasta el eje. Tracy–Widom GUE y directed landscape con centro exacto*. Tomo XIII de la investigación cerca del eje, diciembre de 2026.

* **[Calculo]** *Escalas y cálculo de los centros. Potencias, intervalos de confianza y estimación por tres semillas*. Tomo XIV de la investigación cerca del eje, diciembre de 2026.

* **[Cancelacion]** *Cancelación y anticoncentración en la forma física. Inversión de perfiles, dos premios exteriores y el resto de tres correcciones*. Tomo XV de la investigación cerca del eje, diciembre de 2026.

* **[Orden]** *El soporte de las omisiones en la forma de OSBD. Listas ordenadas, duración y precisión del centro de tres correcciones*. Tomo XVI de la investigación cerca del eje, diciembre de 2026.

* **[DFK]** Auditoría de OSBD a densidad fija. Pruebas, alternativas y segundas lecturas de diciembre de 2026. Las estimaciones que dependen de la dirección se establecen en las unidades del eje.
