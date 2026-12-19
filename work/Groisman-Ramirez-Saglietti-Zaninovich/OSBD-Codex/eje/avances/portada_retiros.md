# La frontera de dos grupos de visitas

**Un resto de orden 79 sobre 34 para la forma física de OSBD**

**Manuscrito de investigación · Tomo XXIII · 15 de diciembre de 2026**

## Resumen

En la forma por columna $g$ de [56], con los coeficientes de [161, §1] y el grupo de interacciones $T$ de [265], se obtiene para todo $\epsilon>0$
$$
   |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                  \le C_\epsilon\ell^{-79/34+\epsilon}.
$$
La cota vale en la raíz ordinaria para todo intervalo determinista $U$ admisible. Para la altura y los tres campos se puede usar el centro de tres correcciones con $0<a<72/89$ fijo en la relación de potencias entre columnas y tiempo. La igualdad y el coeficiente total de orden cinco medios siguen abiertos.

## Modelo y convenciones

En filas independientes de Poisson de tasa uno se aplica en cada marca $h_i\gets1+\max(h_i,h_{i-1})$. La forma se toma a duración media por columna $\ell$. En las cuentas de costos se resta la interacción de la suma de pérdidas de las dos mitades. A su vez la pérdida se resta de la forma del libre, lo que lleva a
$$
   g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                     -c_{\rm fis}/\ell^2 ,
          \qquad c_{\rm fis}=c_{\rm ind}-J_*>0.
$$

## Alcances

Se usa el centro de pendiente separado de [115]. El tiempo físico registra la diferencia de filas efectiva en ambos centros y el límite se refleja en las dos variables espaciales. El panorama con centro exacto para todo crecimiento determinista de ambas escalas hacia infinito se deduce del tomo XIII con la identificación del tomo XX. El tomo XXII da la tasa de la semilla con las unidades de la dirección.

## Pareja

[400] conserva la interacción de las dos filas consecutivas, una a cada lado del corte, aunque se hayan impuesto visitas en los extremos exteriores. Así se cuenta cada pareja de filas consecutivas dentro de un bloque exactamente una vez. El error de los cortes ya no exige limitar el exponente por el número de fronteras de las hojas.

## Duración

[401] centra cada lectura de la duración mediante un perfil construido con los datos exteriores al nodo. La diferencia al retirar filas mantiene el factor de amplitud del grupo retirado. [402] justifica la estimación con dos mallas para bandas altas al cobrar las visitas al entrar en la última zona libre.

## Balance

En la esquina próxima a la división, [403] varía la altura de las bandas de prueba con la distancia entre omisiones. [404] conserva una omisión en la cara opuesta en la inversión de la duración. En [405] se eligen las escalas para cada altura y se calcula el máximo de las potencias de los errores por separado. El cuadro de su §4 se puede comprobar con el programa `balance_405.py`.

## Dependencias

Se emplean los costos e inversiones del tomo II y las estimaciones de los tomos XV, XVI, XIX y XXI. En [405, §2] se toma de [374, (2)] la identidad de retirada. Los márgenes usados se justifican en [405, §3]. El signo en [405, §5] incluye el uso de [161, §1] y [149]. La tasa de la altura se aplica desde [75] y la convergencia en las cartas del campo desde [87] bajo las condiciones de grado especificadas. La numeración de capítulos sigue las notas de investigación.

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

* **[Matrices]** *Matrices y paisaje de OSBD hasta el eje. Una tasa de potencia uniforme en la dirección para la semilla*. Tomo XXII de la investigación cerca del eje, diciembre de 2026.
