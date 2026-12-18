# Revisión independiente de la integración del tomo XIII

**15 de diciembre de 2026 UTC. Dictamen favorable.** Cotejé la [portada](portada_empalme.md), el [manuscrito](manuscrito_empalme.md), la [fuente TeX](manuscrito_empalme.tex) y las 42 páginas del [PDF](manuscrito_empalme.pdf) con los capítulos y sus dictámenes. La versión final conserva las hipótesis y deducciones de [316]–[326]. Con las entradas auditadas en esta línea queda [326, (1)–(7)] en todo el régimen del eje. [326, (8)] y el campo de semilla de su §4 siguen condicionados a las entradas interiores allí formuladas. No identifiqué una brecha de integración ni una corrección pendiente que obligue a recompilar.

Todos los identificadores breves son prefijos SHA-256. La portada es 2e2c24d958ebc1e0, el Markdown 3f3c0361c842e4a0, la fuente TeX e14d2934dd64f53c, el PDF 0ba2180889fed69e y el [integrador](tomos_eje.py) f835f1549a0052bb. La revisión controla las interfaces y la edición, tomando los lemas individuales en los alcances de las revisiones que siguen.

## 1. Cotejo de capítulos

| Capítulo y páginas | Versión original integrada | Dictamen sobre esa versión |
|---|---|---|
| [316](316_elegir_las_franjas_para_el_cambio_de_destino.md), 5–7 | cd13a810d7e39ede | [f39e27d8987c9c29](revision_316.md) |
| [317](317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md), 8–11 | 2e3911dfb39be379 | [bbe3aff5272743a0](revision_317.md) |
| [318](318_las_celdas_y_sus_datos_exteriores.md), 12–15 | 32f6ab8406b10f66 | [3c8f2afcdbbeb75a](revision_318.md) |
| [319](319_sustitucion_en_una_celda_y_dos_inserciones.md), 16–18 | 651f97611050334e | [f2f7e381ed37b907](revision_319.md) |
| [320](320_dos_exteriores_y_una_muestra_de_referencia.md), 19–21 | fbbac1273ed2462d | [017c0f8d4a530bd6](revision_320.md) |
| [321](321_las_dos_hileras_y_la_identidad_de_contactos.md), 22–25 | 790229f56c92dbda | [23019b5f679b3880](revision_321.md) |
| [322](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md), 26–28 | 3e976362cd99989f | [c08c07a0ece7ac59](revision_322.md) |
| [323](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md), 29–31 | 55afe5052117095f | [1104af7e124c5ff2](revision_323.md) |
| [324](324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md), 32–34 | 2673da7a335c1002 | [fa83222a8e93f6ff](revision_324.md) |
| [325](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md), 35–38 | 9c3bed007210d13f | [0b147763dccae370](revision_325.md) |
| [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md), 39–42 | 4381f4a96a32cd89 | [a03b3e56182a007f](revision_326.md) |

Los once dictámenes identifican la misma versión que se integró. Comparé los originales por capítulos con las anclas del tomo. Los cambios son de títulos, fechas, viñetas, rutas, colocación de etiquetas y redacción de la tabla de [326, §4]. En la página 42 reaparece inmediatamente después de la tabla la distinción entre ensamblado verificado y antecedentes en curso. Se conservan la hipótesis separada de p. 41 y la indicación de que no interviene en (1)–(7).

## 2. Alcance de portada y pruebas del contacto

La portada final incorpora las cuatro precisiones solicitadas en la primera lectura. Especifica las sucesiones deterministas y la convergencia en probabilidad en cada compacto en un acoplamiento. Distingue la altura geométrica reducida de los pesos y tests de alturas físicas. Localiza el resultado de varianza y curvatura en precios suficientemente negativos. Limita la sumabilidad del error del perfil a escalas diádicas. En efecto, a $M$ fijo, la cota de [325, (2)] para $n$ muy grande es un múltiplo de $\exp[-d(\log n)^{1/5}]$, sumable sobre $n=2^j$ pero no sobre todos los enteros.

La selección de [316] se prepara para centros deterministas, con franja elegible según el rival. El resultado de [317] cuenta escalas con pérdida pequeña en la separación aleatoria ordinaria. El control simultáneo de portada se lee con [318, §2]. Para cada $W$ y $n'$ fijados, sólo se permiten hasta $\eta N$ índices excepcionales en el evento bueno. Se controla la fila y la ventana de épocas indicadas en la ley ordinaria, y el punto en la ley marcada. Las funciones exteriores de [318, (6),(8)] siguen integrando Poisson ordinario. La prueba no exige un evento común para todas las distancias o radios.

En [319, (5)] se pagan $3\varepsilon_0$ en unidades de la madre y se usan los relojes comunes fuera de la losa corta en la comparación inversa. La malla de [320, §3] conserva el costo de redondear los centros. La identidad exacta de [321, (1)] requiere éxito en el sorteo materno, hija que contiene la separación y cambios admisibles en el fondo de [319]. Vale para los incrementos enteros con los destinos respectivos y no requiere que persista la separación al renovar. Esto permite igualar las partes buenas de las integrales en [323, §2].

El factor de intensidad $M^2$ de [322, (1)] es también el de Mecke en [323, (4)]. Con $N=\log_2 n$, $k=\lceil N^{1/5}\rceil$ y $t_*=N^{3/5}$, los tres exponentes proceden de $t_*^{1/3}$, $k$ y $N^{4/5}/t_*$. Cada uno es de orden $N^{1/5}$. El control de fallo de la hija se integra con la indicadora de masa materna suficiente. La parada usa las marginales de las listas completas al promediar el indicador del paso nuevo, sin condicionar por los éxitos futuros. [323, (1)] da la comparación de masas y controla la etiqueta. Para la segunda comparación de [305, (1)] hace falta [324], que retira el sesgo en la ley ordinaria mediante la aproximación exterior. La extensión por pisos con el mismo desplazamiento para todos los argumentos conserva los costos incluso si la deriva omitida es fraccionaria.

Se obtiene así el error de portada en la normalización $\|\Phi\|_\infty+M\sqrt n\sum_z L_z$, para listas finitas de filas de módulo a lo sumo $n^2$ y tests deterministas invariantes por suma común. El paso a un precio físico $r=M_0p$ usa $M_r=v'(r)^{-1/2}\asymp M_0$ en ambas distancias $n\le n'\le2n$. Es legítimo distinguir esta comparación sin condición relativa de escala del uso posterior de [305] con $P_0=40$ y del régimen $n\ge M_0^{80}$ de [325, (6)].

## 3. De la curvatura a las tres cartas

La geometría previa emplea [285, §§1–2] y [286]–[290] con el reloj adaptado. La identificación anterior a la comparación no presupone [325, (4)] ni la hipótesis interior de [326, §4]. En [325, §§2–4] se combinan las dos cotas del perfil, se vuelve a precios próximos con el centro propio de cada uno y se suman las comparaciones de radios. La igualdad $\chi=2\mathfrak m_\infty/c$ da $\chi\sim1/c$. Con $C_M(p_M)=1$, $p_M=-1+O(M^{-3})$, la curvatura satisface $v''\sim2c^{3/2}$ y $G''=-1/v''\sim-1/(2c^{3/2})$. Luego $\sigma^3=v''\chi^2/2\sim c^{-1/2}$ y $\tau=2\sigma^2/\chi\sim 2c^{2/3}$. No se pierde un factor dos.

La identidad $B^3/K=w_{1/B}(p)/(4/B)$ da [325, (4)] y por tanto [326, (6)] a velocidad reducida uno. La estimación de $\lambda_K$ controla el cambio determinista de unidades. No es una tasa estocástica del error al paisaje. En [326, (3)–(4)] dividir los argumentos espaciales por $\lambda_K^2$ antes de los pisos y multiplicar las alturas centradas por $\lambda_K$ recupera los puntos y los divisores exactos. En (2) las escalas de razón tendiente a uno ya son admisibles. Los dos primeros límites coinciden y el tercero es su reflexión espacial en ambas puntas. Un solo acoplamiento preserva la ley de los relojes de cada experimento, sin imponer su dependencia entre índices.

En el centro común $b_\ell(v-u)+c_\ell(b-a)$ los dos primeros cambios cuestan $O(\sqrt\ell)$ y el tercero usa los índices efectivos. Para la semilla y los perfiles de $k$ columnas la dirección real tiene $k-1$ avances. La diferencia de centro con $kg(T/k)$ es de orden $O(\sqrt\ell)$, despreciable frente a $\sqrt\ell\,k^{1/3}=\sqrt T\,k^{-1/6}$. Se mantienen el piso antes de centrar para momentos, los márgenes deterministas que admiten elecciones según los relojes, la condición sobre vértices de malla y las convenciones temporales. En §4 se pasa a $(a,b]$ por el control de ambas inclusiones. La rama interior condicional utiliza $c=(k-1)/T$ con $\limsup c<1$ y sólo semilla. Ni esa rama ni sus constantes sobre compactos interiores se invocan en el régimen del eje.

## 4. Referencias y edición

El verificador de sólo lectura informó 11 capítulos y 46 secciones. En un cotejo independiente comparé el contenido matemático ordenado de portada y originales con el Markdown y el TeX. Coinciden las 118 fórmulas separadas y 1327 en línea. En los entornos alineados de [316, (4)] y [321, (4)–(5)] sólo se reubica la etiqueta después del cierre. Verifiqué las 347 referencias numéricas de la prosa contra las secciones y etiquetas de los propios manuscritos consolidados y su destino en TeX. Son 147 al tomo y 200 a fichas de volúmenes previos. La mención «(7) de [318]» en [319, §4] remite al control de la madre. La cita de DOV en [326, §2] conserva la versión 7 y los enunciados cotejados en la revisión de [291].

En la otra auditoría verifiqué los identificadores bibliográficos de las pruebas 42–51 y sus lecturas. La referencia de [322] a 49, 4b9bcdcc6c613f54, corresponde al archivo conservado 49_masas_v2.md. Frente al documento de trabajo cdde76311dd53ed2 sólo cambió la línea 12, fuera de las líneas 14–94 utilizadas. En [323] se distinguen correctamente 50 revisada y el cambio de su línea 52. En [326] coinciden los identificadores de 01, 74, 76, la lectura de OSBD y el dictamen 3e0ffa52a38aeb6c. El estado 7744f80d0818eba9 es un corte histórico cotejado en el dictamen individual de [326]. La versión posterior a38798744371ad27 mantiene pendiente el examen del grafo completo.

Inspeccioné las 42 páginas renderizadas y comprobé las 63 etiquetas al margen, el índice y la tabla entre las páginas 41 y 42. Los 25 marcadores están ordenados y las 534 anotaciones de enlace interno remiten a destinos válidos. Las cuatro anotaciones externas corresponden a las dos direcciones de DOV partidas entre renglones. No observé texto truncado ni fórmulas superpuestas y el registro de compilación carece de avisos de referencias pendientes o cajas desbordadas.
