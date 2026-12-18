# Matrices y paisaje de OSBD hasta el eje

**Una tasa de potencia uniforme en la dirección para la semilla**

**Manuscrito de investigación · Tomo XXII · 15 de diciembre de 2026**

## Resumen

Sea $0<c\le c_0<1$ y $K=cT\to\infty$. En las unidades exactas de [360] hay un acoplamiento de la semilla de OSBD con un directed landscape $\mathcal L$ tal que para cada compacto $\mathcal C$ de $s<t$ y cada $1\le p<\infty$ fijo,
$$
        \left\|\sup_{\mathcal C}|A^+-\mathcal L|\right\|_p
                            \le C_{p,\mathcal C,c_0} K^{-\rho_p},
                   \qquad \rho_p>0.
$$
En [399, (1)] se controla también el error absoluto en probabilidad en ventanas crecientes en las cuatro coordenadas. Allí la cota de momentos lleva el divisor $1+(t-s)^{1/3}$.

## Modelo y convenciones

Los relojes de Poisson de tasa uno son independientes por fila y aplican $h_i\gets1+\max(h_i,h_{i-1})$. Se parte de una única fila a altura cero. Se toma la parte positiva del valor antes del centrado en $A^+$. Para la composición se emplean los valores crudos, con $-\infty$ si falta acceso. El centro para el incremento real $j-i$ es $T(t-s)v(r)-r(j-i)$ con $r=-G'(c)$. La escala vertical es $\sigma(c)T^{1/3}$ y la transversal $\tau(c)T^{2/3}$.

## Alcances

La dirección y la fase son deterministas. Los errores son uniformes en estos parámetros. El acoplamiento puede depender de ambos. En los campos sin piso se estima por separado la probabilidad de que falte acceso en algún punto de la ventana. En las aplicaciones se puede fijar un mismo paisaje a lo largo de cualquier sucesión determinista. El exponente obtenido es suficiente para una tasa de potencia y queda abierta su optimización.

## Pruebas

[393] reemplaza por turnos los intervalos de una partición. El horizonte reducido de cada intervalo sigue dominando una potencia del inverso del paso. [394] representa las pruebas de diferencias de la hoja de Airy mediante restricciones sobre una curva. [395] permite introducir pesos de alturas y diferencias. La estimación vale al integrar para cada lista de intervalos, antes de dividir por la masa de una lista observada.

## Matrices

[396] explora las celdas próximas al máximo y trata primero consultas con origen común. En [397] se invierte la orientación de una columna y se controla la variación de las diferencias en la región explorada. Las columnas se estiman una a una en la ley original. [398] cierra la comparación para una cantidad creciente de parejas de orígenes y destinos, contando las repeticiones.

## Campo

[399] acopla las matrices de intervalos disjuntos y compone en cortes comunes. El costo de discretización se suma sobre la partición. Los módulos de continuidad permiten pasar de las lecturas a toda la ventana. Las colas fuera del suceso de comparación dan el control de los momentos con ese mismo acoplamiento.

## Dependencias

El tomo XX aporta la comparación de barreras y los módulos en coordenadas exactas. Las cotas de descuento y acceso provienen de los tomos XVIII y XX. La estrategia de las matrices procede de [DFK]. En [393], [395] y [397] se especifican las versiones consultadas y en los capítulos se separan los insumos del paisaje de las estimaciones físicas que requieren uniformidad al tender $c$ a cero. Las numeraciones remiten a las notas originales.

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

* **[Potencia]** *Tasas del equilibrio cerca del eje. Contactos, transporte de alturas y aproximación browniana del perfil*. Tomo XVII de la investigación cerca del eje, diciembre de 2026.

* **[Frontera]** *Semilla y frontera temporal de OSBD. Límite desde el interior hasta el eje y precisión de las escalas físicas*. Tomo XVIII de la investigación cerca del eje, diciembre de 2026.

* **[Grupos]** *Grupos de visitas y forma física. El resto del centro de tres correcciones en OSBD cerca del eje*. Tomo XIX de la investigación cerca del eje, diciembre de 2026.

* **[Barreras]** *Barreras y cortes en el paisaje de OSBD. Identificación conjunta y tasa uniforme desde el interior hasta el eje*. Tomo XX de la investigación cerca del eje, diciembre de 2026.

* **[Pivotes]** *Ventanas con cambios en la forma de OSBD. Tres correcciones explícitas y un error de orden veintitrés décimos*. Tomo XXI de la investigación cerca del eje, diciembre de 2026.

* **[DFK]** Auditoría de OSBD a densidad fija. Pruebas, alternativas y segundas lecturas consultadas el 15 de diciembre de 2026. Las rutas de esas pruebas se leen desde `../avances/auditoria_kpz/`. Las huellas abreviadas identifican las versiones usadas en los capítulos. Los títulos con enlaces externos en el texto remiten a las fuentes primarias.
