# Segunda lectura de III.99 · Sustitución de una hija

14 de diciembre de 2026, America/Santiago. Reconstrucción independiente de N131 y de las consultas de V151 a las pruebas locales. El contraste posterior con V165 y con el informe de la edición no aporta premisas.

**Dictamen.** Verifico N131, líneas 26–68, y la implicación de las hipótesis de las líneas 84–87 a (Valor-medio), líneas 89–98, con (Fondo-madre) y sus enlaces en el original. Verifico también la estimación (HijaMarcada) de V151 a partir de premisas anteriores. Las líneas 5–24 de N131 anuncian (Empalme). Queda por construir el éxito de probabilidad uniforme y obtener la igualdad **exacta** de los pesos. Una diferencia de $3\varepsilon_0$ en unidades de $B$ permitiría una diferencia de orden $\varepsilon_0 B$ en los premios enteros.

## Qué se observa en la losa corta

Trabajo en un compacto interior fijo de precios, $c=v'(r)$, con premio $U=(W_{\rm cobros}+r\Delta i-v(r)\Delta t)/B$ y $R=B^2$. Se maximiza sobre caminos existentes, con $-\infty$ sin acceso. El piso de $H^+$ no interviene. Por N129, líneas 3–32, a índice y precio comunes la traslación identifica exactamente filas, cortes e hijas. Si la separación satisface N131, línea 15, cada punto del recinto hijo dista de ella a lo sumo $5q/2$ en tiempo y $(W+1/2)R_{qS}/R$ en transversal. Este último número más $2/R$ tiende a cero uniformemente por N068, líneas 31–45, a $qS\ge1$. Se puede asegurar el margen $\beta/2$ y el radio $1/2$ incluyendo ambas caras de los saltos de ensayo.

Para una hija **determinista**, aun lejos de la separación, tomo un intervalo de duración $S$ que contenga la losa corta, con la misma recta transversal. Para cada subintervalo $\delta\le4q+1/S\le5q$. Por N071, líneas 3–19, en $V\le q^{-\theta/4}$, con cualquiera de las puntas en radio dos, se obtiene
$$
 U+k' q^{-\theta}D'\le Cq^{\theta/2},\qquad k'=k5^{-\theta}.
$$
Para cada salida en radio uno hay un enlace con la misma cota para $-U+k'q^{-\theta}D'$. Sumando en ese camino se obtiene $D'\le C' q^{3\theta/2}$ y por ello la contención en radio dos. Sirven incluso la tolerancia positiva del techo dividida por diez y las dos tolerancias inferiores divididas por diez, hacia todo sitio de radio uno en **cada** subintervalo. Basta $k_2\le k'$ fijo y reducir $q$. El fallo cuesta $C_p q^p$ a cualquier orden por Markov con momento $\ge4p/\theta$.

La variable $V$ puede leer la recta entera. Los sucesos que se conservan sólo consultan el radio dos en la franja temporal de la hija, dentro de $U_C$ para $W>2$. En cada recinto acotado hay finitas marcas y filas relevantes. Fijados los saltos posibles, las condiciones de contención, duración, cobros y extremos de la oscilación se resuelven por desigualdades afines en los cortes, admitiendo ambas caras de cada marca. La eliminación de las variables de corte y las uniones finitas dan la medibilidad, también para los enlaces en cada subintervalo. Así el costo ordinario se mantiene dado el exterior de la **madre** determinista. No se deduce ese costo dada la separación, el éxito o el exterior de la hija.

## Entradas repetidas, saltos y premios

En N131, líneas 47–60, parto en el primer paso de radio uno o menor a radio al menos $3/2$, y luego al volver a radio uno o menor, repitiendo. Al empezar fuera de radio uno se espera primero el retorno. El desplazamiento continuo entre marcas puede producir un corte por sí mismo. En un cruce por salto cuento el salto en el tramo anterior y comienzo el siguiente en su posición posterior. Para $1/R<1/12$ todo tramo interior queda en radio dos y cada exterior se mantiene por encima de $1/2$, incluidos los límites. Por tanto en el exterior la trayectoria sigue siendo válida con exactamente los mismos cobros en el original. Hay finitos cambios por la variación finita de cada trayectoria de duración finita entre filas dadas.

Si hay $m$ tramos, con $D_j$ sus oscilaciones, se tiene $\sum_jD_j\ge D'$ y $\sum_jD_j\ge(m-2)^+/3$. El segundo hecho sirve aun si se recorre muchas veces la misma franja. Con cambios, cada tramo tiene una punta acotada donde aplicar el techo correspondiente, y se obtiene
$$
 U\le C_L m q^{\theta/4}-k_*q^{-\theta}\sum_j D_j,\qquad
 k_*=\min(k_2,5^{-\theta}k_1).
$$
La mitad del descuento absorbe los $m-2$ errores interiores para $q$ pequeño. Sin cambios se usa directamente la punta pedida, con crecimiento $(1+|x|)^\xi$ si el tramo es exterior. Es esencial pagar con la **suma** de las oscilaciones antes de pasar a la oscilación total.

En una marca de ensayo cobrada se separan las dos caras. El costo de esa pieza de duración cero en $U+(k_*/2)q^{-\theta}D'$ es a lo sumo
$$
 \frac{1+|r|}{B}+\frac{k_*q^{-\theta}}{2R}\le C_K q^\theta ,
$$
por $B\ge d S^\theta$ y $qS\ge1$. El caso de permanencia tiene $D'=0$. Una marca ignorada no cambia la trayectoria. Quedan a lo sumo tres tramos ordinarios, cada uno con una punta acotada si hubo cobro. El argumento admite los dos órdenes a tiempo igual, incluso dos avances consecutivos. Para recorrer en sentido contrario la comparación de máximos, toda trayectoria previa sigue siendo factible al insertar, conservando sus avances y ganando eventualmente cobros por permanencia. Los tiempos de marcas del fondo forman un nulo de Lebesgue.

Para N131, líneas 62–68, los extremos de los complementos y de la losa cambiada tienen módulo $\le |x|+D'$. Tomando $q\le a^2$ y $S^{-1}\le q$, la suma da un término positivo $\le C_L a^{\theta/2}[(1+|x|)^\xi+(D')^\xi]$ y un descuento $\ge k'' a^{-\theta}D'$. Se usa $(D')^\xi\le1+D'$ y $a$ pequeño según $L$. La cota global original se obtiene también directamente de N129, líneas 94–100.

## Mover sólo el extremo inferior

Por (Reloj) se puede fijar $d_2$ antes de elegir $a$. Bajo la desigualdad estricta de N131, líneas 75–82, todo camino con premio $\ge-1$ entre las puntas indicadas queda en radio $1/8$. Sea $[u,v]$ la losa de la hija. Para un ganador original, el piso cero y los dos techos de los complementos dan premio $\ge-C_L$ en $[u,v]$. El techo original da allí $D'\le C_L q^\theta$ y premio $\le C_L q^{\theta/2}$. Fijo su sitio en $v$, uso el enlace nuevo hacia él y mantengo el sufijo. En $u$ las dos posiciones distan a lo sumo $C_L q^\theta+q^{\theta/2}$. Para $q$ chico ambas están en $[-1,1]$ y distan menos de $\rho_0$. El prefijo viejo es admisible en el auxiliar por confinamiento. Desde el mismo sitio de $s_-$ el máximo auxiliar hacia el nuevo sitio de $u$ pierde a lo sumo $\varepsilon_0$ y es realizable antes del cambio. Se usa el módulo sólo en la posición de salida, con $u-s_-\ge\beta/2$ y acceso efectivo. El centrado afín se suma exactamente. La pérdida total es
$$
 \varepsilon_0+q^{\theta/4}+C_Lq^{\theta/2}.
$$

El ganador nuevo alcanza por tanto al menos $-1$. Repitiendo el argumento, ahora con (Hija-total), tiene $D'\le C_L q^\theta$ y premio $\le C'_Lq^{\theta/4}$ en $[u,v]$. En el original el enlace hacia su punto de $v$ pierde a lo sumo $C_L q^{\theta/2}$ y oscila a lo sumo $C_L q^{3\theta/2}$ por la suma de los dos signos. El mismo auxiliar admite el prefijo del ganador nuevo porque el cambio no afectó el reloj anterior a $u$. Resulta una pérdida inversa $\le\varepsilon_0+C'_Lq^{\theta/4}+C_Lq^{\theta/2}$. Ambas cotas son $\le3\varepsilon_0$ reduciendo $q$ después de fijar los parámetros, simultáneamente para todas las hijas y ensayos admitidos. N073, líneas 12–27, permite pedir un módulo auxiliar para la duración mínima fija. Aquí se concede la realizabilidad en la zona común de N131, línea 87.

La sola cercanía transversal a la escala del enlace no implica acceso a todos los plazos. Por ejemplo, en el régimen de las cotas locales con $qS$ grande fijo y $q\downarrow0$, si $i_{\rm entrada}=i_{\rm salida}+1$ la distancia transversal es $(1+4cqS)/R=o(q^{\theta/2})$. Ningún camino OSBD une esas filas. Este ejemplo ilustra por qué se deja libre una punta del enlace corto. En la banda particular elegida en V151 el plazo $qS$ crece con $n$.

## Consultas en V151, líneas 22–57

En la prueba reforzada descripta arriba se pueden quitar cualesquiera marcas en un intervalo físico de largo a lo sumo uno. Para el techo, el camino tras quitar es realizable antes, con iguales saltos y al menos sus cobros. Para el enlace se retrocede desde la salida en radio $1/2$ hasta el borde superior del intervalo afectado, se permanece en esa fila y se usa otro enlace hacia el sitio así obtenido en el borde inferior. Se recorta el intervalo afectado a la losa y se omiten los trozos vacíos. La última salida prescrita hacia atrás está en radio $\le 1/2+q^{\theta/2}/10+c/R<1$. Los costos totales de pérdida y oscilación son respectivamente
$$
 q^{\theta/4}/5+v(r)/B,\qquad q^{\theta/2}/5+c/R,
$$
como mayorantes. Sirven para las pruebas originales por (Reloj). La vertical sigue siendo admisible si se quitaron sólo algunas marcas.

Sean $N=\log_2 n$, $k=\lceil N^{1/3}\rceil$, $q=2^{-k}$, $j,j-k$ en la banda de N129 y $b_0>0$ fijo. La lista de N111, líneas 21–51, se agrega en las dos filas y dentro de una unidad anterior al punto marcado. Está dentro del recinto **materno**, aun en un borde de la celda, por $R,S\to\infty$. La masa $m_C$ se calcula integrando ordinariamente el interior dado el exterior y no cambia. Un fallo marcado de las pruebas simples con $m_C\ge b_0$ implica, tras agregar la lista, un fallo reforzado en alguna hija de alguna madre con ese umbral. Esta unión ordinaria es la misma para todos los puntos. Por independencia respecto del exterior de cada madre determinista, (Hijas) y Tonelli, su probabilidad es
$$
 \le C_h q^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
 \le C_h q^{h-1-2\Theta} M_n/b_0.
$$
Se usa sólo la partición de la masa, con $M_n\le C$ por N059, líneas 100–106. Para $h>1+2\Theta$, el exponente negativo de orden $N^{1/3}$ domina el costo $\exp(O(N^{1/4}))$ de (Palabra) con $l=\lceil N^{1/8}\rceil$, $\tau=e^{-N^{1/8}}$. Los otros dos errores son menores que toda potencia inversa de $N$. Esto verifica (HijaMarcada) sin dar por probado III.100.

Para V151, líneas 48–57, si más adelante se establece (Empalme), la hija se selecciona por la fila inferior de la separación. La marca en la fila vecina sigue dentro de su recinto. N116, líneas 26–37, permite dominar la marginal de éxito sobre datos hijos por $2m_C$ veces la transición verdadera, al ensayar su exterior y olvidar el éxito de la otra copia. La franja de radio dos en toda la losa corta es común entre ambas madres. Dado el par de datos hijos se rellena de nuevo con **un único Poisson ordinario** trasladado, sin exigir que persista la separación. El evento de las dos pruebas es así común. Bajo (Empalme) coincidirían en ese evento tanto las integrales de $I$ como las de $I Z_*=B_{ab}/2$ con conteo y Lebesgue. Si la masa buena es positiva, se resta en cada media marcada el mismo cociente de esas integrales. Cada resto se acota por su propia probabilidad marcada de fallo porque $0\le Z_*\le1$. Con masa buena nula la cota es inmediata. Esto explica por qué basta la consulta tras el reemplazo y dónde se necesitará la identidad exacta. No se concede aquí la construcción de los conectores ni la parada de III.100.

## Versiones leídas

Fechas de modificación en America/Santiago, UTC−03. Los identificadores siguen VERSIONES.tsv. Para los documentos N se usa el directorio prueba de esta auditoría y para los V el directorio avances/objetivo_2/forma.

| Documento | Fecha local | SHA-256 |
|---|---|---|
| N131 · 45_sustitucion.md | 2026-12-14 22:12:13 | e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d |
| N129 · 44_datos.md | 2026-12-14 22:08:29 | c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607 |
| N017 · 01_modelo.md | 2026-12-14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| N059 · 17_contactos.md | 2026-12-14 20:30:07 | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |
| N068 · 22_escalas.md | 2026-12-14 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| N071 · 24_tramos.md | 2026-12-14 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| N073 · 26_cuatro.md | 2026-12-14 20:54:22 | cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9 |
| N111 · 34_palabra.md | 2026-12-14 21:41:55 | ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6 |
| N116 · 37_borrar.md | 2026-12-14 21:46:18 | f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b |
| N125 · 39_premios.md | 2026-12-14 21:58:39 | 9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862 |
| V151 · comparacion.md | 2026-12-13 23:23:29 | 0ef91ae336d78161ce57132a31b0f0ca0580d2c19e9633b40ce7e85134f1f061 |
| V165 · empalme.md | 2026-12-13 23:19:59 | 717e672781d807be286d75e30be9f2cc15319a97cc07a3e5b6e4748e92ccab57 |
| CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md · línea 229 | 2026-12-14 17:20:07 | edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7 |
