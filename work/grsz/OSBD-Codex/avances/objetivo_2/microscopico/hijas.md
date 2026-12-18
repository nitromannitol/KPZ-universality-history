# Cuántas hijas pueden estar activas

## 1. Dos estimaciones ordinarias

En la notación de [muestreo](muestreo.md), partimos de una celda $C$ de largo $R$ con sus entradas $f^+,f^-$ fijadas al tiempo $-T_C$, $T_C=R^{3/2}$. Suponemos que satisfacen acotación. El tramo hasta $-T_C b^{-3/2}$ se consulta en Poisson **ordinario**. Sea $N_C$ el número de las $b$ hijas que a ese nuevo corte satisfacen actividad en sus respectivas ventanas de radio $D R/b$. Para $b$ suficientemente grande, luego $d_0>0$ suficientemente chico y $R$ suficientemente grande según ambos, se tienen
$$
 \begin{aligned}
       \mathbb E N_C&\le b^{0.51},\\
       \mathbb E N_C&\le b^{0.01}
         \quad\text{si }\operatorname{osc}_{[-D,D]}(f^--f^+)<d_0.
 \end{aligned}
 \tag{Hijas}
$$
Las constantes de los cálculos antes de fijar $b$ no dependen de $b$ salvo indicación contraria. Los datos se pueden tomar en todo el conjunto de pares de perfiles enteros antes del centrado, con diferencia ordenada. En cada destino hay sólo finitas filas con acceso en duración finita casi seguramente por el cono de Poisson. El orden de las diferencias se conserva al evolucionar.

Todas las ventanas de las hijas entran en radio dos en las unidades de la madre. Con fallo $\le C e^{-dD^{3/2}}$ los orígenes de todos los elegidos de las dos entradas hacia ese radio están en $[-D,D]$ en sus propias coordenadas transversales de la madre. En efecto (TechoRecta) de [techos](../cuantitativo/techos.md) con parámetro $\sqrt D$, en unidades de $R,\sqrt R$ y duración relativa $1-b^{-3/2}$, da para el premio centrado desde $x$ un techo $C D-k\sqrt D\,|x|$. El premio desde la fila de anclaje es $\ge-C D$ por (PisoCaja). La cota del dato $L(1+|x|)$ con $L=D^{1/4}$ deja todos los $|x|>D$ por debajo de ese competidor a $b$ grande. Las traslaciones de redondeo de una fila se absorben al aumentar $R$. Así al restringir las entradas al radio $D$ conservamos los elegidos con el costo indicado.

## 2. La cota general

En el primer corte tomamos una pareja de equilibrios ordinarios simultáneos de pendientes $r_0\pm H/\sqrt R$ con $H=C_1 D$, independiente de las entradas y de los relojes posteriores, y la evolucionamos con esos mismos relojes. Por (CU), el origen del elegido de pendiente mayor hacia el extremo derecho del radio dos está estrictamente a la izquierda de la ventana de entrada de radio $D$, y el de pendiente menor hacia el extremo izquierdo está estrictamente a la derecha, salvo costo $C e^{-d H^3}$. Es (TuboLosa) como en [ventana §2](../unidades/ventana.md), fijando $C_1$ grande. Por orden de cada árbol se tiene lo mismo hacia todos los destinos en radio dos. El cruce en las dos consultas opuestas da como en [relativa §3](../unidades/relativa.md) que todo incremento de la diferencia de las dos salidas verdaderas está dominado por el de la pareja auxiliar, en el éxito de ambos recortes.

La actividad en cada hija requiere entonces masa positiva de la pareja auxiliar en su ventana. Por (Corto) de [bloque](../bloque.md) y estacionariedad esto cuesta $\le C D\sqrt{D/b}$ por hija. Sumando y pagando $b$ veces el fallo de los recortes se obtiene
$$
              \mathbb E N_C\le C D^{3/2}\sqrt b+C b e^{-dD^{3/2}}
                                      \le b^{0.51}.
$$

## 3. Entradas casi idénticas

Restringimos las dos entradas al radio $D$. En la segunda situación de (Hijas) cualquier ganador de $f^+$ es candidato para $f^-$ al mismo destino con pérdida $\le d_0\sqrt R$ en unidades físicas. En un extremo prefijado de una ventana hija, la probabilidad de que los dos inferiores con acceso tengan posiciones distintas a mitad de la losa ensayada es $\le b^{-2}$ para $d_0$ suficientemente pequeño y $R$ suficientemente grande según $b$. En efecto tal diferencia fuerza disjunción de los dos caminos en toda la primera mitad, por el sufijo inferior común después de un encuentro. Se aplica [bloque §2, primer apartado](../bloque.md), con el radio $D$ ya fijo y entradas normalizadas por separado. El tiempo de la losa es comparable a $R^{3/2}$.

Para todos los extremos de las $b$ ventanas esto cuesta $\le2/b$. La pérdida en el conteo es a lo sumo dos en esperanza. Fuera de ese fallo y del de localización, la actividad en una ventana exige posiciones diferentes para el único árbol de $f^-$ a mitad de la losa hacia los extremos de esa ventana. Si las dos posiciones fueran iguales, las cuatro lo serían y los incrementos de ambas entradas evolucionadas serían idénticos por composición. Los cambios de grupo del único árbol entre destinos sucesivos de la lista tienen esperanza $\le C D$ por (RamasD) de [bloque §2](../bloque.md), usando un número acotado de subintervalos para los destinos. Las ventanas de las hijas tienen multiplicidad de solapamiento $\le C D$, luego cada cambio puede cargarse a lo sumo $C D$ veces. Así
$$
              \mathbb E N_C\le C D^2+2+C b e^{-dD^{3/2}}
                                      \le b^{0.01}.
$$
En ambas cotas la unión en los extremos es sobre una lista finita según $b$. No se elige $b$ después del umbral de la casi optimalidad.

## 4. Contar las listas con muchos niveles de masa chica

Afirmamos que en el muestreo por unidad desde la celda inicial,
$$
 \mathbb P_{\rm sesgo}
     \{\#\{0\le j<m:\ C_j\text{ no admisible}\}>m/5\}
                               \le C b^{-\beta m}
 \tag{Admisibles}
$$
para algún $\beta>0$. Por [FrecuenciaInicial](frecuencia.md) podemos restringir la cuenta a las listas en que hay a lo sumo $m/100$ faltas de acotación y a lo sumo $m/100$ de actividad. Exigimos además actividad inicial en la ventana ampliada de radio $r^{-a}R_0$, $r=b^{-m/2}$ como en aquella prueba, con $a<1/100$ suficientemente pequeño. Esta última condición $\mathcal U$ sólo usa el pasado en el corte inicial y por (Corto) su probabilidad ordinaria es $\le C\delta\sqrt{R_0}\, b^{a m/4}$.

En una lista restante del evento, en al menos $0.18m$ pasos el dato actual es acotado con oscilación de diferencia $<d_0$ y la hija siguiente es activa. Estos pasos tienen costo de conteo $b^{0.01}$ por (Hijas). A lo sumo $0.02m$ pasos carecen de acotación actual o de actividad en la hija y cuestan $b$ cada uno. Los demás cuestan $b^{0.51}$. Para una clasificación prefijada de los $m$ pasos se multiplican las cotas en la ley ordinaria condicionada por el pasado de la celda inicial. En efecto, para cada prefijo aceptado, en su próximo tramo sólo requerimos la condición actual ya legible y, salvo paso sin control, la actividad en el corte de la hija. La torre para la suma de indicadores de los prefijos permite usar (Hijas). No hace falta independencia entre celdas contemporáneas. Uniendo las $\le3^m$ clasificaciones, el número esperado de listas del evento restringido dado el pasado inicial se acota por
$$
 \mathbf1_{\mathcal U}\,3^m b^{(0.51-0.50\cdot0.18+0.49\cdot0.02)m}
                   \le\mathbf1_{\mathcal U}\,b^{0.44m}.
$$
Se aumenta $b$ antes de fijar $d_0$ y los umbrales de tamaño.

En la ley sesgada la masa terminal $Z_{C_m}$ de la última celda excede $b^{m/100}\sqrt{R_m}$ con probabilidad $\le C_p b^{-p m}$ para cada $p>0$, por (MasaCorta) aplicada en cada celda fija y el promedio de sesgos del [capítulo anterior](frecuencia.md). En el resto cobramos ese tope por lista. Al volver al sesgo por masa terminal dividimos la esperanza de la suma por $\delta R_0$. Resulta el costo
$$
 \frac{C b^{(0.44+0.01)m}\sqrt{R_m}\,
                       \delta\sqrt{R_0}\, b^{a m/4}}{\delta R_0}
                   \le C b^{-0.04m}.
$$
Con los fallos ya separados se obtiene (Admisibles). El factor de la probabilidad de $\mathcal U$ es necesario para que esta cuenta no dependa del inverso de la separación de pendientes.

