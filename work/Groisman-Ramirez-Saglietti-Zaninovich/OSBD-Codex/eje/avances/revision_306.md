# Revisión independiente de [306] · Punto marcado y ley ordinaria

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión corregida.** Verifiqué [306](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), SHA-256 0694ac8c487c7e4c7a24189c95dc6c95503cc55c62618cd0b60279991b658e73. Se sostienen (1)–(6) con la ley producto de §2, la elección inferior y las unidades enteras indicadas. Las constantes valen para todo $n\ge1$ y para $M$ suficientemente grande en cada compacto de precios reducidos negativos. La causalidad y la existencia casi segura de separación se obtienen a precio y destinos fijos. No encontré una brecha restante.

## 1. Las precisiones incorporadas

En la primera versión, 3a46dc7712811d97, la independencia de los auxiliares admitía una lectura demasiado débil. Condicionalmente al fondo $\omega$ bajo $\nu_n$, la época tiene función de distribución continua
$$
  L_\omega(v)=\frac{\int_{-\infty}^v \sum_i I(i,u,\omega)\,du}
                      {\mathcal I_{0n}(\omega)},\qquad v\le0.
$$
El denominador es finito y positivo casi seguramente bajo esa ley. El auxiliar $V=L_\omega(u)$ sería uniforme independiente del fondo y de la aleatoriedad fresca, aunque ligado al punto. En la llegada de §2 se puede pedir que exista un par de marcas que, tras borrarlo y deshacer la contracción, reproduzca $V$ mediante esa fórmula con $u$ la época de la segunda marca. El ensayo es común a todos los puntos. Tiene probabilidad cero con un uniforme independiente del ambiente ordinario, pues en cada realización hay sólo una cantidad numerable de pares. Sin embargo ocurriría en toda llegada admisible. Con $E$ seguro y $l\to\infty$ refutaría (3).

La nueva línea 42 exige independencia de la pareja configuración y punto y la misma ley producto en la llegada. La línea 77 remite a esas mismas independencias para (5). Así se puede fijar el auxiliar en toda la cuenta y promediar al final. También verifiqué los cambios de las líneas 50 y 66 sobre el caso $D=0$ y la fila $a$ antes de la segunda inserción, respectivamente.

## 2. Ley, causalidad y separación

Usé [304, §§1–2](304_transporte_de_ventanas_a_precios_reducidos.md), 570a3d53be911229, [269, §2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, [275, (2) y §7](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 8cf7e13da53c7a22, y [276, (2) y §3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f. En [269], [275] y [276] la escala es $M_*=v'(Mp)^{-1/2}=M/\sqrt{C_M(p)}\asymp M$. Se aplica [276] con puntas distintas a tiempo común, por lo que su respuesta de borde es nula y $\int B_{0n}\,d\lambda=j$.

Con $\delta=(d_n-d_0)^+$, de [254, §1](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, se obtiene exactamente
$$
 I=\int_0^\delta\min(X_0,X_n+w)\,dw\le\delta X_0.
$$
En cada tramo unitario la corrección a la suma izquierda es la mitad del aumento. Éstos suman $B_{0n}$. En el soporte se tiene $0<X_0\le f_i$ y $0\le d_0<d_n\le f_i$. El peso $I$ se absorbe en la exponencial de [275, (2)] reduciendo su exponente, pues $I\le m_i^2$. Como $1/2\le j/2\le\mathfrak m_n\le C$ y $B_{0n}=0$ fuera del soporte, resultan (1) y (2). El argumento usa el cono de **dos** puntas.

Para la versión causal se fija un solo orden de fallo $H>0$ en [304, §2], eligiendo $M$ grande según éste. Dos entradas independientes, independientes también del futuro común y de los dos comparadores ordenados, quedan encerradas en la fila consultada salvo costo $C_Hd^{-H}$. La probabilidad de que los comparadores den diferentes gradientes se acota por la media de la diferencia entera no negativa, $2M B^{\gamma-1}$. Tiende a cero al fijar $M$ y enviar $d$ a infinito. Para cualquier indicador de nivel, el doble de la esperanza de la varianza dada la losa es la probabilidad de desacuerdo entre sus dos copias. Por aproximación en segunda norma el indicador es medible en el pasado. Los cortes racionales compatibles, la dependencia finita y la evolución por marcas dan ambas caras en todos los tiempos. El argumento emplea la construcción de comparadores de [304], previa a la hipótesis de comparación de masas.

En cada corte el elegido pasa por la menor fila ganadora. En efecto, entre dos óptimos al mismo destino, el mínimo y el máximo conservan la suma de premios y de valores iniciales. Ambos son óptimos y el mínimo sigue la opción más baja en cualquier divergencia hacia atrás. Equivalentemente, hasta el primer desacuerdo hacia atrás se llega al mismo estado y el predecesor izquierdo en empate es el menor. El orden se mantiene hasta un eventual nuevo encuentro, donde se repite el argumento. Los prefijos de dos elegidos que se encuentran coinciden. Por traslación y unión en las $n$ parejas vecinas, la probabilidad de orígenes distintos a edad $t$ es a lo sumo $C n M_*(1+t)^{-1/3}$ por [269, §2]. Basta el límite a parámetros fijos. Entre el encuentro y los destinos hay un único salto separador por orden, saltos unitarios y consistencia de los prefijos.

## 3. Contracción y recuperación

En la unidad previa a $u$ toda marca en $i-1,i,a,a+1$ es antecesora directa de una de las puntas. Una marca de fila igual o contigua anterior a una antecesora también lo es. Si es posterior e inmóvil, al adelantar la antecesora sigue siendo posterior. Por ello se conservan todas las relaciones que definen el cono y cada actualización sigue leyendo sus mismos predecesores. Se preservan las alturas en $u$ con ancla anterior común, el futuro y los valores de las pruebas en ese corte. El intervalo final queda vacío en las cuatro filas.

En $k_i\le l$ las marcas movidas están a distancia a lo sumo $l+1$ de $i$. Para detectar una infracción basta explorar hasta $l+1$ antecesoras, dentro del radio $l+2$. Por [254, §4], dados el exterior y los conteos por fila, el jacobiano en cada pieza de orden es $(1-\tau)^{k_i}$. La imagen recupera el cono por las dos mismas puntas, lo cual da inyectividad salvo coincidencias nulas. La ley restringida, sin dividir por una probabilidad de éxito, tiene densidad a lo sumo $(1+1/l)^l\le e$. En ambas aplicaciones de Mecke primero se borran las marcas que se ensayan en la llegada y **después** se busca el cono en el fondo contraído. Sólo se conservan las listas compatibles con la imagen y los cortes de partida. La transformación queda dentro del recinto de la línea 48, por lo que basta la unión numerable allí indicada.

Puede restringirse a $-N<u<0$ con ancla entera común en $-N-2$ y filas de inserción en un conjunto finito. La entrada causal depende únicamente del pasado intacto. Los nulos ordinarios de la llegada siguen siendo nulos en la suma sobre tuplas por Mecke. El argumento evita exigir consistencia de versiones en cada configuración obtenida por una modificación a hora prefijada. Se retiran las restricciones por monotonía de las integrales originales.

## 4. Los niveles de (3)

Pongo $J=1+\max(h_i,h_a)$ y $H=h^{ai}$. En $I>0$, $H_0=b_i'+P_i=h^a_0+X_0$ y $G'=1+b_i'+Q_a=H_n+d_n$. En particular $P_i,Q_a$ son finitos, $1+b_i'>J$, $H_n\ge b_i'+Q_i$ y $d_n\le1+b_i'-J\le f_i$. Se obtiene $F'=H_0+(1+P_a-P_i)^+$. Se permiten $P_a,Q_i=-\infty$. Esta cuenta de [254, (4)] sólo requiere $X_0>0,d_n>d_0$. No se usa [254, (5)], que requiere $D>0$. Por ejemplo con $i=0,n=1$, alturas vecinas iguales y sin marcas futuras en las dos filas se tiene $f_i=1,D=0,B_{01}=1$.

La monotonía de $\mathcal M$ usa un tramo óptimo hacia cero. Si en su extremo derecho fallara la comparación estricta, anexar desde allí una continuación hacia $n$ refutaría la comparación inicial. El puntaje hacia cero tampoco disminuye por la optimalidad de la altura en el nuevo corte. En la segunda marca de la llegada, los premios de $i$ justo antes son $P_i+d_0,1+Q_a$, cuya diferencia es $G'-F'$. Después se tiene $b_i'+Q_i\le G'-d_n<G'-d_0$ y $b_i'+P_i=F'-d_0$, de modo que $i$ pasa a ser admisible. La fila $a$ realiza $G'$ después. Antes de la marca no tiene por qué realizarlo, pero sus dos premios finitos aumentan en uno al retroceder y su exclusión se mantiene. Si $P_a=-\infty$ se excluye directamente.

Los demás puntajes previos son a lo sumo $F$. Los $X_0$ enteros que terminan en $F'-d_0$ quedan por encima del máximo previo, incluso si era vacío, y dentro de $[F'-2l,F']$. El primer tiempo tiene densidad $\tau^{-1}$ y el segundo se integra contra $du$. Tras Mecke la primera marca debe ser la última de $i$ anterior a la segunda. Con los mismos valores terminales de llegada, los niveles cruzados en distintas segundas marcas son disjuntos. El costo sobre la probabilidad del evento común se acota por
$$
 e\tau^{-1} l(2l+1)
$$
usando $I\le l X_0$. La cola cuesta $C e^{-dl}$ aun multiplicada por $\mathfrak m_n$. Esto prueba (3).

## 5. La palabra de (4) y el costo de (5)

El hueco impide interferencias de vecinos. Como $b_i'>h_a$ la segunda letra elige estrictamente a $i$. Por $b_i'>h_{i-1}$ las repeticiones en $i$ permanecen allí. En $u$ las nuevas alturas son $b_i'+d_0,1+b_i'$. Hacia cero la primera da $F'$, la otra da a lo sumo $F'$ y todas las restantes dan a lo sumo $F<F'$. El empate se resuelve en $i$. Hacia $n$ la segunda da $G'$ y la primera a lo sumo $G'-d_n+d_0<G'$. Las restantes dan a lo sumo $G<G'$. Esto verifica la separación en la segunda letra, incluido $d_0=0$.

Para cada largo $h$ la densidad en el símplex es $h!\tau^{-h}$. El orden estricto deja una sola enumeración por sublista, incluso con la fila repetida. En la llegada, $b$ fija $i$, $s$ fija la segunda marca y a $u$ dado deben borrarse todas las marcas de esas cuatro filas en el hueco. El volumen en $u$ es a lo sumo $\tau$ por $s<u<s+\tau$. De ahí el costo
$$
 2e l^2\tau \sum_{h=2}^{l+2}h!\tau^{-h}
                    \le \exp\{C l\log(2+l)\}
$$
sobre la misma probabilidad ordinaria. El factor dos cubre $1/\mathfrak m_n$. Junto con (2) da (5).

## 6. Borrado, condicionamiento y cambio de reloj

Al borrar la marca de separación y ensayar su reinserción se tiene $h_i\ge h_a$, $P_i\ge1+P_a$ y $Q_i<1+Q_a$. El empate en la última relación elegiría la fila inferior en el corte posterior. En el fondo sin esa marca se obtiene $X_0=f_i$, $d_0=0$, $X_n=(f_i+Q_i-1-Q_a)^+\le f_i-1$ y $d_n=f_i-X_n$. Así $B_{0n}=f_i-X_n\ge1$ y $2I\ge B_{0n}$. Mecke da exactamente la integral de $U$ por la indicadora de separación tras reinsertar. La mayoración de la indicadora da (6) sin condicionar en que se produjo una separación.

Multiplicar por cualquier ensayo exterior no negativo preservado al borrar demuestra la versión condicional casi seguramente, con ley ordinaria interior. El recinto determinista debe incluir las marcas posibles de la fila $i+1$. El ensayo $U$ se lee tras borrar, salvo si se sabe que es invariante. En losa finita la prueba se aplica a la suma sobre las separaciones existentes. Los premios de continuación fijados por los relojes exteriores son enteros o $-\infty$ antes de centrar. Esta condición importa para deducir la unidad a partir de una diferencia estricta. La prueba no autoriza precios de continuación reales arbitrarios ni un exterior escogido después de observar las marcas interiores.

En [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, $du=M^2dt$ y cada fila tiene intensidad $M^2dt$. En (3) el par paga las dos intensidades con factor adicional $\tau^{-1}$. En (5) cada una de las $h$ épocas aporta una intensidad, y la integral restante $M^2dt$ ocupa una ventana de longitud reducida $\tau/M^2$. En (6) el único factor $M^2$ es el de la marca borrada. El cono de una unidad física dura $1/M^2$ en este reloj. $I,B$ se mantienen en unidades enteras y no aparece pérdida de potencia.

## 7. Cotejo con la otra línea

Las huellas abreviadas consultadas en sólo lectura coinciden con las declaradas en [306]. Cotejé también la convención de caminos y la identidad de inserción de [01, líneas 5–22 y 111–119](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a. La identidad se obtiene directamente de la densidad de las listas de Poisson.

| Tramo | SHA-256 abreviado |
|---|---|
| [09, líneas 75–111](../../avances/auditoria_kpz/prueba/09_intercambio.md) | e22f03afb8a2c047 |
| [34, líneas 3–51](../../avances/auditoria_kpz/prueba/34_palabra.md) | ae3358b0a97c75ed |
| [Contracción](../../avances/auditoria_kpz/alternativas/contraer.md) | 7ef934ae7364dd13 |
| [37, líneas 3–37](../../avances/auditoria_kpz/prueba/37_borrar.md) | f55a19d6ebc8a32f |
| [49, líneas 72–79](../../avances/auditoria_kpz/prueba/49_masas.md) | 4b9bcdcc6c613f54 |

La [lectura diádica](../../avances/auditoria_kpz/lecturas/diadica.md), 7e6344a04a5c7e4e, incluye la versión de 09. La [lectura de la palabra](../../avances/auditoria_kpz/lecturas/palabra.md), 28ac887d4b4586d3, cubre versiones anteriores de 34 y de la contracción. La [lectura de la parada](../../avances/auditoria_kpz/lecturas/parada.md), 031c7d588cc22c4f, utiliza las versiones indicadas de 34, 37 y 49. La uniformidad presente se obtiene con los insumos del eje y los costos explícitos anteriores. Estas transferencias por sí solas no demuestran la comparación de masas ni la de sesgos en [305, (1)].
