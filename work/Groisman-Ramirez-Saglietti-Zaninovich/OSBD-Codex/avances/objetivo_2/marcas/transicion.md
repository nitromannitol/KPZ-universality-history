# La unidad enviada y el pasado de su intervalo

## 1. El lema de independencia aproximada

Tomemos la lista temporal de [cortes](cortes.md) con raíz $C_0$ de largo $R=n'b^{50m}$, $n'\ge n\ge1$ y $\delta\sqrt R\le1$. Escribimos $\mathcal F$ para el pasado hasta el corte (CorteMovil) de la raíz. Para la marca de tiempo $u$ en la fila cero, $A(u)$ es la masa enviada por discrepancia y $f_{u,k}$ es un test $f$ de módulo $\le1$ en la observación de radio $n$ de la unidad $k$ de ese envío, en las coordenadas relativas de [cortes §1](cortes.md). Sea
$$
     F_C^{\rm t}=\sum_{u:\, cu\in C}\ \sum_{k=1}^{A(u)}
                            (f_{u,k}-\overline f_I^{\rm t}) .
$$
La suma exterior es sobre marcas del reloj de la fila, y $C$ usa el origen de tiempos de la raíz. Hay $\beta>0$ tal que
$$
       \mathbb E\big|\mathbb E(F_{C_0}^{\rm t}\mid\mathcal F)\big|
                      \le C\delta R\, b^{-\beta m}.
 \tag{PasadoTemporal}
$$
Como en [pasado](pasado.md), en la ley sesgada por la masa temporal se puede comparar en variación total la observación de una unidad uniforme de la raíz y el pasado con el producto de sus dos marginales, con error $C b^{-\beta m}$. El instante exacto de selección dentro de la raíz no se incluye en la observación.

## 2. Acoplar dos descensos

Tomamos dos raíces independientes con el peso de [cortes §1](cortes.md) sobre sus pasados. En cada nivel se mantiene el dato de la celda, incluido su pasado hasta el corte anterior a ella. La transición desde cualquier dato es la de esa nota. Si alguna de las dos celdas actuales no es admisible descendemos a la hija en cada lista independientemente. Si ambas lo son iniciamos un intento de empalme mientras el nivel global sea menor que $m/2$. Describimos un intento con los índices locales $j=0,\ldots,u$ a partir de esas dos madres, en la notación de [vertical](vertical.md), emparejando los centros temporales.

Elegimos $h$ grande fijo y $m>4h$. Acoplamos los Poisson ordinarios de ambas madres por (TramoComun) y después los relojes comunes hasta el final de la observación extendida. Sobre el éxito y la prueba inicial de (PiezaTiempo), por (PersistenciaTiempo), a cada unidad enviada en $J_h$ se le da peso $1/\max(p_1,p_2)$ con las normalizaciones $p_i=p^{\rm t}_{C_i}$ de las madres. Se proyecta la submedida al dato de profundidad $h$ de la celda de esa unidad. Las marginales están dominadas por sus transiciones verdaderas pues antes del éxito cada continuación tiene la ley ordinaria y se dio a cada elección peso $\le1/p_i$. La masa común es $\ge p_*=p_0d_1/(2C_L)>0$ por §4 de [vertical](vertical.md). Se completan los núcleos por acoplamiento de los residuos normalizados con su peso restante. En la parte residual se declara fracaso tras $h$ niveles.

En el resto, guardamos los datos conjuntos alcanzados, que comprenden la historia común de los relojes desde la salida del empalme a $-q_h S$ hasta los cortes identificados, y descartamos la parte posterior y la marca provisional. Los dos cortes trasladados coinciden porque se eligió la misma celda relativa, con el mismo $a'/c$ de [vertical §1](vertical.md). La prueba de la pieza desde $-q_hS$ a esos cortes se cumple por ser una restricción de la inicial.

En cada paso activo desde profundidad $j\ge h$, hasta aquí se realizaron juntos todos los relojes requeridos por la persistencia. La continuación común **propuesta** es Poisson desde el corte actual, hasta el extremo final de observación de la madre con la extensión $n$. En cada muestra la transición verdadera a partir de ese corte también se puede calcular con esta continuación ordinaria, sesgando por la masa de la celda de nivel $j$ y eligiendo la unidad, pues están incluidos todos los tiempos de lectura. Sean $p'_i$ las respectivas masas esperadas condicionales de esas celdas. Sobre la prueba de (PiezaTiempo) del resto en este nivel las elecciones se identifican exactamente. Les damos peso $1/\max(p'_1,p'_2)$ por unidad, con masa común total
$$
                 1-\max(\varepsilon_1,\varepsilon_2),
$$
donde $\varepsilon_i$ es la probabilidad de fallo de esa prueba en el relleno ponderado de la celda actual de la muestra $i$. En efecto el numerador de la parte común antes de dividir es el mismo en ambas leyes, $p'_i(1-\varepsilon_i)$. Los denominadores son positivos y finitos casi seguramente por la construcción.

Se proyecta en la hija y su pasado, o en la observación final si $j=u$. Se completan las marginales por el producto normalizado de residuos. La parte residual es un fracaso del intento, en cuyo caso se deshace la identificación de centros para el próximo intento, manteniendo los datos alcanzados. En la parte común activa la prueba de la pieza hasta el nuevo corte se cumple automáticamente por (PiezaTiempo) sobre todo el resto, y se continúa en los nuevos cortes coincidentes. Si $j=u$, el éxito implica igualdad de las dos observaciones, incluidos los relojes futuros en el test.

## 3. Tiempo perdido y conclusión

Desde las dos madres fijadas, condicionando en la historia conjunta al iniciar el intento, la probabilidad de fallo en el paso activo de profundidad $j\ge h$ es a lo sumo $C_p b^{-pj}$ para cada $p$. En efecto, en cada margen la subley de los datos activos está dominada por la ley del dato al mismo nivel desde la madre, porque en cada paso se conserva el núcleo verdadero al completar y sólo se quitan fracasos. Por tanto al integrar cada $\varepsilon_i$ se obtiene una cota por la probabilidad del fallo en el resto en la lista sesgada de la madre. Para precisarlo, se elige en esa ley una unidad entre las de toda la madre y se considera la celda a profundidad $j$ que contiene su tiempo. La densidad de su pasado hasta el corte de esa celda, respecto del Poisson y el conteo de celdas, es $p'_i/p_i$ y el sesgo de la continuación aporta $Z_{\rm celda}^{\rm t}/p'_i$, como en [cortes §1](cortes.md). Incluso si los tiempos de inicio del resto cambian con la celda, el fallo exige el de la propiedad sobre la pieza envolvente determinista $[-q_jS,R_{\rm madre}/c+n]$ de [vertical §2](vertical.md). Su costo sesgado está acotado por
$$
      \frac{\mathbb E_{\rm ord}[Z_{\rm madre}^{\rm t}
                            \mathbf1_{\{\text{fallo envolvente}\}}]}{p_i}
                             \le C_p b^{-pj}
$$
por Cauchy–Schwarz, (CostoTiempo), (NormalizarTiempo) y (PiezaTiempo) con el doble de exponente. Se usaron las probabilidades ordinarias sólo a partir del dato de madre fijado al inicio.

El primer fallo tiene probabilidad $\le1-p_*$ y consume $h$ niveles. Los fracasos posteriores consumen $j+1$, contando la completación final como un paso extra. Al aumentar $h$, que no modifica $p_*$, la suma de los costos posteriores es $\le p_*/2$. Por la cola geométrica, para algún $\theta>0$ fijo el número $L_*$ de pasos de un intento satisface
$$
    \mathbb E[e^{\theta L_*}\mathbf1_{\{\text{fracaso}\}}
                    \mid\text{historia al inicio}]\le1-p_*/4 .
$$
El argumento de [límite §2](../microscopico/limite.md) se aplica con (AdmisiblesTiempo) de [frecuencia](frecuencia.md). En efecto, sin acierto desde un nivel global $<m/2$, completamos las dos listas por sus núcleos verdaderos. Fuera de las dos excepciones de (AdmisiblesTiempo) se consumieron a lo sumo $2m/5$ niveles por descensos simples y por tanto al menos $m/10$ en intentos fallidos. El producto de los factores exponenciales con indicador de fracaso sobre los intentos, completado por unos, tiene esperanza a lo sumo uno por la torre. El fallo conjunto es $\le C b^{-\beta m}$ disminuyendo $\beta$.

Todos los pasos son proyecciones de núcleos medibles, con rellenos en ventanas finitas de tiempo de los relojes en la recta numerable de filas, y conteo en las marcas y números. Los cortes que se revelan son deterministas para cada una de las finitas opciones de celda. La argumentación de [pasado §2](pasado.md) da la conservación de cada distribución condicional a las dos raíces, incluso para niveles que no se ensayaron individualmente. Así la segunda observación es independiente del primer pasado y tiene la ley $\Pi^{\rm t,n}_I$. Usamos el acierto de ambas lecturas para la distancia en variación y multiplicamos por $\delta R c_I/c$ para (PasadoTemporal).
