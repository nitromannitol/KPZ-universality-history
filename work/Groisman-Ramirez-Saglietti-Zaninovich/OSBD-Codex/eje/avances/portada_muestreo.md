# Dos leyes de muestreo en OSBD y el modelo libre

**Acoplamientos por unidad de masa y observación desde un sitio ocupado**

**Manuscrito de investigación · Tomo VI · 14 de diciembre de 2026**

## Resumen

Comparamos dos observaciones de las discrepancias entre perfiles ordenados. Una elige una unidad de la diferencia acumulada. La otra elige un sitio con incremento positivo de la diferencia. Si la masa varía entre sitios ocupados, la ley por unidad da mayor peso a los de masa más alta.

En OSBD obtenemos un acoplamiento común para las observaciones por unidad en el espacio y en el tiempo. El error permite tomar dos pendientes de separación reducida arbitrariamente pequeña en el rango de las ventanas de comparación. La aproximación incluye los perfiles y los soportes. Para el modelo libre de Poisson damos una construcción exacta por sitio ocupado y pruebas que permiten promediar en intervalos elegidos después de observar el ambiente.

Este suplemento del tomo V conserva las pruebas de los capítulos [241] a [246]. Los dos resultados de muestreo tienen alcances distintos. Sigue pendiente obtener por este método la ley microscópica de OSBD vista desde un sitio ocupado.

## Modelo y dos maneras de observar

En la recta de columnas, los relojes independientes de Poisson de tasa uno actualizan $h_i$ a $1+\max(h_i,h_{i-1})$. La pendiente es la media de $h_{i-1}-h_i$. Tomamos el equilibrio acoplado de [211]–[212] a pendientes $r$ y $r+\delta$, con $\delta>0$, $r=r(1/\ell)$ y $\ell\to\infty$. Escribimos $h^-,h^+$ en ese orden, $Z_i=h_i^--h_i^+$ y $\omega_i=Z_i-Z_{i-1}\ge0$. El flujo estacionario es $v$ de [208] y $\Delta v=v(r+\delta)-v(r)$.

En el espacio la ley por unidad multiplica la probabilidad ordinaria por $\omega_0/\delta$. La ley por sitio condiciona a $\omega_0>0$. En el tiempo, sobre una columna fija, la primera ley multiplica por el pago en cada salto decreciente de $Z$ y normaliza por la corriente de masa. Para la segunda se cuenta cada evento una sola vez. En [242, §1] se precisan la traslación y el ancla.

## Alcance de la aproximación

Usamos $N=2\ell/\delta^2\to\infty$ con $N\le\ell^\nu$, $\nu\ge1$ fijo, y $n\to\infty$ entero con $A\ge1$ fijo y
$$
         0<z=\sqrt{n/N}\le A,\qquad T=\ell n,\qquad
                         D=\sqrt{\ell n/2}.
$$
El tiempo se mide en unidades $T$ y las alturas en unidades $D$. La corrección lineal usa la pendiente media $r+\delta/2$ y la velocidad $v(r)+\delta/(2\ell)$. El parámetro $z$ puede tender a cero. Los resultados de ley ordinaria retienen la probabilidad de presencia como factor en los fallos. La hipótesis de grado fijo sobre $N$ permanece.

## Los campos bajo el sesgo por masa

En [241] se aproxima la evolución de los soportes por el transporte del soporte del horizonte estacionario. Con $b=\lceil n^\theta\rceil$ para $\theta>0$ suficientemente chico, la localización de los soportes en las ventanas de [241, (1)] cuesta a lo sumo $4b^{-8}$ salvo probabilidad $O(zb^{-80})$. El control de perfiles de [241, (2)] en la ley ordinaria se exige en presencia.

La estimación relativa permite en [242] cambiar la ley al muestreo por unidad. Las dos observaciones comparten una misma pareja límite dependiente de $z$, construida a partir de cuatro brownianos. En ambas el error de los perfiles sobre el dominio de radio $b$ es $O(b^{-3})$ salvo fallo $O(b^{-40})$. La aproximación se realiza antes de tomar un eventual límite de $z$.

## Renovación en el libre

En [243] el camino puede omitir filas y cobra las marcas en orden de tiempos y de filas. Para $0<a<b$ se construyen dos perfiles de gradientes derechos marginales geométricos de medias $a,b$. El acoplamiento conserva la ley a cada tiempo determinista. Los sitios ocupados tienen intensidad
$$
                   p_*=\frac{b-a}{1+b}.
$$
Vistos desde un sitio ocupado forman una renovación bilateral. Dado el soporte, las marcas tienen leyes independientes de la forma $1+Y$, con $Y$ geométrica en los enteros no negativos de media $b$. La ley por unidad de masa cambia la distribución de esa marca. La renovación aquí pertenece al modelo libre.

## Cortes y pruebas en una vecindad

En [244] y [245] se toma $T=\ell K$. En [244] se compara el libre con dos entradas auxiliares de OSBD restringidas a ventanas deterministas. Para $M=\sqrt\ell$ y $K=(m/2)^{3/2}\le M^{1/1000}$, con la elección precisa de [244, §1], se paga $M^{1/10}$ en las alturas y se conservan exactamente los indicadores de discrepancia positiva en los sitios del $1$ al $2m$ a tiempo $T$. La excepción cuesta $O_{p,\beta}(m^{-p})+O(M^{-1/25})$.

En [245] se controla por entrada y por regla extrema el número de antepasados distintos a distancia temporal $q^3T$ del final cuando $q^{-(3+\sigma)}\le K\le\min(q^{-B},\ell^\nu)$. Las constantes y los radios permitidos se indican allí. La prueba de [246] parte de la renovación y construye las dos ramas bajo el condicionamiento por sitio. En [246, (3)–(4)] se fijan la prueba local, un intervalo y el número máximo de componentes. Dentro de ese intervalo se puede elegir con los datos la unión de tramos de la suma centrada. Para el promedio se divide por el largo del intervalo prefijado.

## Dependencias y límite del traslado

Los capítulos iniciales prolongan las comparaciones del tomo V. En el cambio de medida se usa la restricción a una ventana mayor del tomo IX de densidad fija, con la ley y la versión especificadas en [241]–[242]. El orden de elección de sitios, marcas y pruebas se conserva durante la comparación.

Las igualdades de indicadores en [244] conciernen a entradas auxiliares. Trasladarlas a la pareja de equilibrios original exigiría además acoplar los dos conjuntos de antepasados y controlar las fronteras de los intervalos seleccionados. Por ello la intensidad exacta del libre no identifica todavía la constante de presencia espacial de OSBD. Los capítulos siguientes de la colección estudian la forma física y la uniformidad de las leyes de altura.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[DFU]** OSBD a densidad fija, tomo IX y revisión, `manuscrito_unidades.md` y `unidades/revision.md`, versiones cbb0d2d5999dbbb7 y e23b126057749b63 en `../avances/objetivo_2/`. Los capítulos [241]–[242] precisan los usos del cambio de medida.
