# Revisión independiente de la integración del tomo XXI · Ventanas con cambios en la forma de OSBD

**15 de diciembre de 2026. Dictamen favorable sobre la edición final.** Verifiqué los seis capítulos contra los originales y sus revisiones, los dos balances, las fórmulas del TeX, los destinos y las afirmaciones de la portada revisada. No encontré una brecha pendiente de integración. La conclusión principal de [392] es la cota simultánea para la forma y el grupo de extremos no vecinos, con pérdida arbitraria $\epsilon>0$. Para el centro truncado el umbral $a<21/26$ es suficiente y estricto.

## 1. Versiones

Las huellas cortas son los primeros 16 caracteres SHA-256. La edición examinada después de las precisiones de portada sustituye la de Markdown d7e5dcddf034c092.

| Archivo final | SHA-256 |
|---|---|
| [Portada](portada_pivotes.md) | 29425d889db1abc1793fdab0d61a16810ef84f00839081eeaf2f8921adf39af7 |
| [Markdown](manuscrito_pivotes.md) | 3741d8699b2c6ed2998148e3b05bf40964b21777e4f9264516cf285ff5a8da9c |
| [TeX](manuscrito_pivotes.tex) | 6ad249a915df17957011ed1e82720bb7d433d7fad4d2ce9e7f137643a4a7ccb7 |
| PDF verificado en la compilación existente | 80ce3b29de514e2a7eb55e2d72de9d462569f8fa4862fc5a230cc37a8df43adb |

| Capítulo | Original | Dictamen |
|---|---|---|
| 379 | [f5f547d59f98df06](379_retirada_con_cargo_directo_y_doble_malla.md) | [d032b40dc14360c0](revision_379.md) |
| 380 | [0adaa42b9acc7300](380_tres_correcciones_hasta_orden_41_sobre_18.md) | [427c84f7bdeb7fa7](revision_380.md) |
| 389 | [5d61c1b0e0671c85](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) | [2608eb95bcbe1919](revision_389.md) |
| 390 | [13287c3256d100cb](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) | [9ee1bd48e2fbde14](revision_390.md) |
| 391 | [00309d75ff44922f](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) | [cdadae1d6b00e78f](revision_391.md) |
| 392 | [46c01dac929dad18](392_tres_correcciones_hasta_orden_23_sobre_10.md) | [653df20d2204f92a](revision_392.md) |

En cada caso comprobé que la huella completa del original figura en su dictamen. También concuerdan las de [balance_380.py](balance_380.py) 42e2c348d5a79b8e y [balance_392.py](balance_392.py) 867b2f2854cc6747. Para la edición usé [tomos_eje.py](tomos_eje.py) 930f8cfd424b6f84, [consolidar_general.py](consolidar_general.py) 205f35b3774ac917 y [verificar_general.py](verificar_general.py) 744877f2a1eaeb98.

## 2. Integridad y navegación

Ejecuté en sólo lectura `python3 -B avances/tomos_eje.py pivotes --verificar --pdf`. Coincidieron los archivos con la edición en memoria. El registro de compilación, las páginas del índice y la igualdad de los dos PDF existentes pasaron el control. Son 24 páginas y los capítulos empiezan, en orden, en 5, 8, 13, 16, 18 y 20. No regeneré ni rastericé documentos. El control del PDF es estructural.

Independientemente comparé los cuerpos con las notas, descontando el rótulo de fecha y objetivo y el cambio de nivel de títulos. En [380, (3)] y [392, (4)] la etiqueta pasa fuera del entorno agrupado. En [390, §1] se conserva la remisión al punto 3 de [372, §3]. En [392, (5)] sólo cambia la disposición en dos líneas. El factor $q_H H^{-1/3}$ multiplica los tres términos del corchete y $W_HT_d$ queda fuera. Los sumandos $Q_H(d/s_m)^4$, $(e/s_m)^4$, $U_d$ y $U'_e$ conservan juntos el factor $b/s_m$. No hay más diferencias en los cuerpos.

La portada completa coincide con el inicio del Markdown. Cotejé con el TeX las 66 fórmulas separadas y las 872 en línea, incluidas ambas tablas celda por celda. Hay 22 etiquetas y 24 secciones de capítulo. Contrasté además las 310 referencias numéricas de prosa con los capítulos publicados de los tomos, sus secciones y etiquetas. Las 41 internas apuntan al capítulo, las demás a la ficha del tomo que contiene el destino. Las 20 fichas coinciden con los títulos de las obras. Los apartados de la portada y el índice reproducen los destinos correctos, incluidas las tres partes y los seis títulos. [381]–[388] pertenecen al tomo XX.

## 3. Hipótesis que deben conservarse al combinar los capítulos

* [379, §§1–4] conserva la raíz y la frontera de ambas izquierdas. En [380] se aplica a las restas positivas por etapas hasta $x=1/3$ y a la intermedia hasta $2/3$. En [392] cubre $2/5<x\le9/20$. En todos esos usos $H\le\ell^{17/10}$ y hay holgura para $R\ge\ell^{18/25}$. La igualdad de cargos se usa para $R\le\ell$, los propios para $R>\ell$. El desplazamiento auxiliar truncado sólo interviene en momentos. Se conserva la alternancia con los pesos originales, los dos exteriores a distancia $m$ en el residuo y la suma original de primer orden antes de seleccionar para duración.
* [389] estima $\mathbb E N_R$ a escala $q_H(R/H)^{1/3}$ y el pago por ventana aporta otro $(R/H)^{1/3}$ en la parte lineal. La integración da $P_R^*=\min(1,q_H(R/H)^{2/3})$. El conteo y la regularidad quedan fuera del test. [392, §3] justifica la ampliación necesaria para las etapas no positivas. En éstas $1+y\ge69/125>1/2$, $m^3/H$ tiene el margen de potencia requerido y el pago suplementario es $O(\ell^{9/20}/R)=O(\ell^{-1/20})$. La precisión de [389, §2] sobre los dos déficits está incorporada.

* [390] toma el mínimo de dos cotas de la misma masa en la ley original, con excepción aditiva para una fila. En [392] el precio nuevo para $P=q_H$ se usa a $x\le-1/2$. De ahí las potencias $1/4+3x/4,-1/6+x/3,x$. El otro tramo hasta $-1/10$ usa [372]. Se mantiene la separación de las filas del test por el retiro de $p_0=\max J-f+m$ cuando lo requiere el soporte.
* En [391] la duración es la de la canónica de últimos cruces, centrada y truncada. El orden de las dos sumas parciales se controla para cada umbral determinista antes de promediar. Sólo el nodo malo de la malla izquierda conserva $Q_H$. En [392, (5)] el término de órdenes mayores sigue siendo $W_HT_d$. En la resta alta de ambos balances se usa [373, (1)] con $R\ge\ell$ y la duración directa, sin tomar allí la ganancia de amplitud. El tope de entrada $2b$ permite $B$ mayor que $d$ en ese rango.
* El módulo que se suma sobre los padres controla la media con signo bajo la ley ordinaria. El costo absoluto en cada pareja de la esquina usa los conjuntos exteriores deterministas del telescopado. La portada actual distingue la geometría fijada de los selectores dependientes de los relojes.

## 4. Verificación racional

Ejecuté los dos balances con Python y la opción de omitir archivos de caché. Rehice el cálculo en memoria sumando los exponentes de los factores antes de restar $1+x-q$, con $[s_H]=1/2+(1+x)/3$, $[s_m]=1/2+(1+Y)/3$, $[b]=p$, $[Q_H]=u$, $[T_d]=p+[s_H]-2[d]$ y $[T'_e]=[s_H]-2[e]$. Obtuve las 21 y las 25 filas en el orden impreso, incluidos los agrupamientos de la suma simple y el soporte de [380]. Como contraste adicional coincidieron 2237 y 2578 valores individuales de los exponentes de los programas en puntos racionales de los tramos, contando ambos extremos por regla.

El paso a todo el intervalo usa afinidad por tramos. En las restas por etapas $J$ decrece con pendiente $-3/4$ respecto de $Y$, suficiente incluso con el aumento de $2/3$ de la potencia del soporte de [392]. Las filas de cuarta potencia de $d$ son constantes en $Y$ y las restantes no aumentan. Verifiqué ambos extremos de $Y$ para los márgenes. A $Y=y$ el cambio de rama del soporte es $4/39$ en [380] y $14/55$ en [392]. Resultan $\max z=-1/144,-1/90$ respectivamente. En las esquinas el término $\ell^{-5/2}l^{5/3}$ tiene potencia relativa cero. Los cambios de radio de [344] respetan su techo de altura, incluido $12/5<2+2(151/250)/3-1/1000$.


En el extremo formal $x=4/5$ de [392] se anulan exactamente las potencias de nodo malo, vecino, $J_2$, $K_2-5/6-x/3$, $E+z-a_d$ y $E+2z$ en la regla de dos mallas. Allí fallaría el margen estricto para ambas. Se aplica sólo hasta $4/5-\delta_0$. En $[79/100,4/5]$ la regla alta satisface las demás cotas y $w=(4/5-x)/6$. Queda el pago $\delta_0/6$ elegido antes de $\theta,\xi$ y las pérdidas libres. Esto comprueba el alcance que el programa separa del máximo formal de la tabla.

## 5. Centro y alcance de la portada revisada

En [392] la comparación con la forma a altura $\ell^{12/5}$, el error de hojas a $\ell^{3/10}$ y completar en media las parejas que cruzan los cortes tienen todos exponente $-23/10$. En [380] las dos primeras potencias son $-41/18$ y la tercera $-7/3$. El signo de [117, (1)] resta la interacción al reconstruir el costo. Las medias individual y vecina dan por [143, (1)] y [160, (1)] el coeficiente $c_{\rm ind}-J_*$ en la pérdida, positivo por [163, (1)] y con signo opuesto en la forma. Por [265, (2)] queda
$$
 g-g_3=\ell^{-2}(j-J_*)-T(\ell,U)+O(\ell^{-5/2}\log\ell).
$$
Así se obtiene el mismo orden para $T$ uniformemente en los intervalos **deterministas** de [265, (1)], de $\lceil\ell^{60}\rceil$ filas en esa raíz y márgenes $\ge M/5$. El bloque diádico de $R_*$ filas está dentro de ese intervalo. La corrección de [303, (1)] multiplicada por $\ell^{-2}$ cabe en el error, como indica ahora la portada. El coeficiente total de orden cinco medios permanece abierto.

Por [75, (1)] y [63, (1)] el costo adicional en Kolmogórov es de orden $k^{2/3}\ell^{-q-1/2+\epsilon}$. En el campo se reemplaza $k$ por $K$ y se agrega $K^{1/3}\ell^{-2+\epsilon}$, usando [115, (2)] por separado. En tiempo físico el centro se escribe $(j-i)g(\ell)+(T(t-s)-\ell(j-i))b_\ell$. Ambas sustituciones mantienen el avance efectivo, de modo que el factor de la pendiente es $O_{\mathcal C}(\ell K^{2/3})$ incluso con las libertades de [326]. El acoplamiento de [87, (1)] y [375, §5] en un compacto ampliado da el mismo paisaje en perfiles y visitas y la reflexión espacial en cortes físicos, con convergencia uniforme en probabilidad en compactos.


El grado suficiente es $\nu<3(q+1/2)/2$, primero $25/6$ y luego $21/5$. Tanto para $k=t^{a+o(1)}$ como para $K=T^{a+o(1)}$ se obtiene $0<a<25/31$ en [380] y $0<a<21/26$ en [392]. La portada final distingue las escalas, la pendiente y la reflexión. La igualdad sigue abierta para estos centros. La afirmación sin cota de grado corresponde al centro exacto del tomo XIII con la identificación de [376]–[377] del tomo XX. Esta identificación general queda fuera de las premisas necesarias para los dos balances de grado fijo.
