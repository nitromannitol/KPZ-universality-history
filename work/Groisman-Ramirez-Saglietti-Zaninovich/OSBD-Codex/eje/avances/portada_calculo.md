# Escalas y cálculo de los centros

**Potencias, intervalos de confianza y estimación por tres semillas**

**Manuscrito de investigación · Tomo XIV · 15 de diciembre de 2026**

## Resumen

Los equivalentes de las escalas del tomo XIII tienen errores relativos de potencia al acercarse al eje. Para la forma y la pendiente se dan dos métodos de cálculo. Uno invierte máximos afines y produce intervalos con probabilidad de fallo prefijada. El otro usa trayectorias restringidas a una franja de ancho aleatorio. Aprovecha la ley límite del tomo XIII y reduce el número esperado de marcas, con garantía asintótica.

## Modelo y unidades

Cada columna $i$ tiene su reloj independiente de Poisson de tasa uno. En una marca la altura pasa a $1+\max(h_i,h_{i-1})$. La forma por columna es $g(\ell)$, con $\ell$ el tiempo físico por columna, $c=1/\ell$ y $M=\sqrt\ell$. El flujo $v(r)$ usa la media $r$ de $h_{i-1}-h_i$. En la dirección $c=v'(r)$ los dos centros de [326] usan $b_\ell=g'(\ell)=v(r)$ y $c_\ell=g(\ell)-\ell b_\ell=-r$. Se conserva el avance efectivo del camino en los cortes físicos. En el campo se observan $K$ unidades de tiempo reducido y la altura se divide por $M K^{1/3}$.

## Alcances

El recambio de cuatro filas de [327] conserva dos desigualdades de premios, suficientes bajo la ley ordinaria de dos destinos deterministas distintos en el orden de [327, §1]. De allí [328] obtiene una potencia para la curvatura, la varianza y el cambio de escala. La revisión es interna. Se mantienen el límite en ley sin tasa general de [326] y las hipótesis del empalme interior de su §4.

## Precios

Para calcular $g$ se observa el máximo sobre orígenes, sumando el precio $s$ por avance. La contracción de gradientes y el cambio de tiempo en [329] controlan el sesgo y ambos signos de la fluctuación. La inversión en [330] usa la misma muestra en toda la malla de precios y da un intervalo en cada dirección de una banda continua. El muestreo a bits finitos de [331] incluye en el costo de probabilidad los redondeos de la ley de Poisson.

## Todas las escalas

Para $s\le-1$, [332] reduce el costo logarítmico del sesgo a $\log(16(1+t/s^2))$ en tiempo físico $t$. Se usan dos precios para el sesgo. Con una malla y un criterio observable se puede calibrar el campo para cualquier sucesión $K,\ell\to\infty$. Con bits ideales se conoce una cota de fallo antes del muestreo. Los anchos se comprueban después en la muestra.

## Franjas y semillas

[333] acota en toda norma fija el costo de restringir los premios con piso cero a una franja de ancho transversal. Para [334] se usan tres filas iniciales y un destino común, con dos tamaños de observación para cancelar el sesgo principal en esperanza. Con $m=\lceil K\rceil$, $K,\ell\to\infty$, y $R_K$ repeticiones independientes, donde $R_K$ diverge arbitrariamente despacio, se estiman los centros de [326] con error despreciable en toda norma fija en la escala $M K^{1/3}$ y costo esperado de $O(\ell K^{5/3}R_K)$ marcas.

## Programas

[335] da dos cotas adicionales para la inversión y documenta los programas de las dos recetas. Los intervalos de confianza requieren bits uniformes independientes. Los modos deterministas de prueba sirven para reproducir controles finitos. Las fuentes y los ejemplos acompañan al manuscrito en el mismo directorio.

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

* **[C]** *OSBD a densidad fija. De los cumulantes a las covarianzas de intervalos*. Nota C, §2, versión 980be04acc11db79. La adaptación del cambio de tiempo está en [329].
