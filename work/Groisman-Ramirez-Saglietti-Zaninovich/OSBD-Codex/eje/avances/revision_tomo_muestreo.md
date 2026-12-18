# Revisión del tomo VI · Dos leyes de muestreo en OSBD y el modelo libre

**14 de diciembre de 2026. Dictamen favorable tras las precisiones de portada.** Cotejé la [portada](portada_muestreo.md), la [versión de lectura](manuscrito_muestreo.md), la [fuente LaTeX](manuscrito_muestreo.tex) y las 27 páginas del [PDF](manuscrito_muestreo.pdf) con los capítulos y sus dictámenes. La integración conserva los signos, los errores y los dominios. La versión revisada separa el muestreo por masa de OSBD y el muestreo por sitio del libre. Queda abierta la identificación microscópica espacial por sitio de la pareja de equilibrios de OSBD.

## 1. Alcance de la revisión y versiones

Los prefijos SHA-256 de las cuatro piezas anteriores son, respectivamente, 32277d35b666a457, 9ec4866d8c99173e, 7ea66e7324284312 y 0eeb280ba773ec37. Identifiqué los capítulos por lectura directa de las fuentes, además de comprobar la presencia de un dictamen por capítulo.

| Fuente integrada | SHA-256 de la fuente | Páginas | Dictamen y cambios comprobados |
|---|---|---|---|
| [241](241_acoplamiento_relativo_de_campos_y_soportes.md) | c92be33aa09434e8 | 7–10 | [Revisión](revision_241.md) de de75290ce8c9c0b6. Se exige $0<d<1$ en §2. |
| [242](242_palm_por_masa_sin_umbral_de_separacion.md) | ba19d03b130070d7 | 11–14 | [Revisión](revision_242.md) de la misma fuente. La precisión de [241] preserva la aplicación. |
| [243](243_dos_perfiles_geometricos_en_el_libre.md) | 136a7227baa848b6 | 15–17 | [Revisión](revision_243.md) de e6903a705e51ee3d. Verifiqué en la nueva versión la independencia de la fila fresca respecto de la pareja, y la ley condicional de las masas dado el soporte ordinario. |
| [244](244_igualdades_del_libre_en_las_ventanas_auxiliares.md) | 6a2dd357460bff13 | 18–21 | [Revisión](revision_244.md) de la misma fuente, ya con la versión actual de [243]. |
| [245](245_cortes_en_toda_franja_final_de_tamano_polinomico.md) | 90ad8dd370100d8d | 22–24 | [Revisión](revision_245.md) de la misma fuente. |
| [246](246_pruebas_alrededor_de_un_sitio_del_libre.md) | 0353eff30cf55290 | 25–27 | [Revisión](revision_246.md) de 9b558e8b3d8616ec. Se explicitan la prueba real determinista, el intervalo determinista y el factor dos de los términos cruzados. |

Para [241] y [246] comprobé además en memoria que deshacer sólo esas precisiones reproduce los prefijos de los originales auditados. En [243, §2] la salida $(D,R)$ tiene ley producto y es independiente de $B$ al usar una fila independiente de $(A,B)$. De ahí la independencia de $D$ y $T_R\bar B$ necesaria para conservar la pareja de gradientes. En §4 el paso del sitio ocupado al corte ordinario pondera según el hueco siguiente y traslada el origen. Como la selección depende del soporte y las masas son independientes de los huecos, la ley condicional producto sigue siendo la anunciada. Son las precisiones justificadas por el dictamen previo.

## 2. Signos, medidas y lectura de las páginas iniciales

En la primera versión del resumen, que la masa pudiera superar uno se presentaba como motivo suficiente para distinguir las leyes. Si toda masa positiva vale dos, el sesgo por masa coincide con el condicionado por presencia. La nueva p. 1 identifica el sitio por el **incremento** positivo y precisa que la masa varía entre sitios ocupados. Es la condición pertinente. En [225, (1)](225_intensidades_y_brechas_por_punto.md) el cambio desde Palm por punto tiene densidad $p_s\omega_0/\delta$ en espacio y $p_t d(0)/\Delta v$ en tiempo.

En pp. 2–3, $h^-$ corresponde a $r$ y $h^+$ a $r+\delta$. Así $\omega_i=\eta_i^+-\eta_i^-\ge0$ con $\eta_i^\pm=h_{i-1}^\pm-h_i^\pm$. El pago temporal es la caída de $Z$, de intensidad de masa $\Delta v$. En [241]–[242] el orden de las componentes de los **vectores** es $(+,-)$, como en [220, §1](220_dos_observaciones_por_unidad.md). Al sumar $\rho i$ y restar $wTt$, las derivas espaciales son $-z,z$ pues $\delta n/(2D)=z$. Se conservan la coordenada $x-t$ y las imágenes $t+F$, $j/n-F$. La traslación del pago ancla en el valor posterior y admite observar también el valor anterior.

Para $A,\nu$ fijos, $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$, $n\to\infty$ entero, $0<z=\sqrt{n/N}\le A$, la p. 3 distingue correctamente las dos comparaciones.

* En [241, (1)–(2)] el fallo ordinario es $O(z b^{-80})$. En radio $2b$ se compara cada soporte con el otro cerrado completo con error $4b^{-8}$. Los perfiles se comparan en presencia en la ventana grande. El factor $z$ se refiere a la escala de presencia en un bloque de $n$ sitios por [237, (2)](237_ley_relativa_de_un_bloque_ocupado.md) para $n\le N$. Si $N<n\le A^2N$, basta considerar el subbloque de $\lfloor N\rfloor$ sitios para la cota inferior. La presencia en el bloque grande de $16bn$ puede ser más probable.
* En [242, (1)–(3)] el segundo momento de las masas en unidades de $D$ es $O_A(z)$ y sus medias son comparables a $z$. Cauchy–Schwarz da $O(b^{-40})$ en cada observación. La pareja browniana común se obtiene pegando sobre su ley, sin afirmar que los dos orígenes discretos coincidan o sean independientes. El error de perfiles $O(b^{-3})$ y el de soportes $6b^{-8}$ valen en radio $b$. El paso eventual a $z=0$ por comparación de perfiles en compactos no extiende automáticamente el control de soportes a esa nueva referencia.

## 3. El libre, los cortes y la selección de tramos

En [243] se vuelve a usar $b$, ahora para la mayor de las medias geométricas. Son medias del gradiente derecho, de modo que $+$ tiene media $a$ y $-$ tiene media $b$. Por tanto $\mathbb E\xi=b-a$ y la media dada ocupación es $1+b$, lo que verifica el signo y el denominador de $p_*=(b-a)/(1+b)$ en p. 3. La renovación bilateral se afirma desde un sitio ocupado a tiempo determinista. La ley por unidad sesga la masa en el origen por $\xi_0/(1+b)$ respecto de ese condicionamiento.

Las precisiones de p. 4 mantienen los tres niveles de información.

* [244] usa las entradas geométricas restringidas a $I_\pm$ y los mismos relojes. En el régimen $K=(m/2)^{3/2}\le M^{1/1000}$, $0<\beta<1/100$ fijo, el error unilateral de altura es $\le M^{1/10}$ en $0,\ldots,2m$ y los indicadores coinciden en $1,\ldots,2m$ al tiempo $T$. El fallo es $O_{p,\beta}(m^{-p})+O(M^{-1/25})$. La copia de indicadores requiere conservar las columnas de paso, como se demuestra en pp. 19–21. Sigue separada la ley de equilibrio original de OSBD.
* [245] controla los antepasados por entrada y por regla extrema, con un suceso simultáneo en las entradas permitidas. La cuenta $O(q^{-2-\epsilon})$ con fallo $O(q^p)$ y la probabilidad $O(q^{3-\epsilon})$ de ternas son estimaciones distintas. La condición $q^{-(3+\sigma)}\le K\le\min(q^{-B},\ell^\nu)$ conserva $B>3+\sigma$ fijo y los radios de §1. Al pasar de los campos a [244]–[245] se lee $T=\ell K$ según estos capítulos. En [241]–[242] se leía $T=\ell n$.
* [246] parte de la renovación del libre. La rama derecha sale de $Q_0=A_0$ y la izquierda de un estado nuevo de tipo $A$ por la inclinación en el sitio cero. La prueba y el intervalo de observación $I$ se fijan antes de observar los relojes. En (4) la selección adaptativa recorre $E\subset I$ con hasta $k$ componentes. El control es de **sumas centradas** bajo la ley ordinaria. Permite dividir por el largo determinista de $I$. Para dividir por $|E|$ se necesitaría controlar ese denominador. Tampoco se afirma una cota uniforme en pruebas escogidas con la muestra.

Como ayuda de lectura se podrían recordar $T=\ell K$ y la normalización fija al presentar los cortes y promedios. Los enunciados completos en pp. 18, 22 y 26 determinan ambas convenciones.

## 4. Integridad documental y PDF

Ejecuté en lectura el control de [tomos_eje.py](tomos_eje.py), 25930536fd45504c, con los argumentos de verificación de muestreo y PDF, y contrasté por separado cada capítulo con su original. Las diferencias consisten en jerarquía y anclas de títulos, retirada de las fechas repetidas, cuatro enlaces convertidos en referencias [DFU], dos binomiales de [243, §3], el salto de línea ante $d_+$ en [244, §1] y la posición de la etiqueta (5) de [246] fuera del entorno de alineación. Al deshacer estas operaciones se recupera el texto de los capítulos. En particular se conservan $d_+=T/a^2$ y $d_-=T/b^2$ y en la p. 27 la etiqueta abarca también la igualdad de indicadores.

La fuente de lectura y la de LaTeX concuerdan en 77 fórmulas separadas, 818 en línea y 27 etiquetas. Se verificaron 119 referencias numéricas en prosa, 43 internas. El índice y los marcadores del PDF llevan a las páginas de la tabla. Las 241 anotaciones de navegación interna tienen destino válido. Las referencias de otros tomos llevan a sus fichas de la p. 5. El vínculo bibliográfico de Fan y Seppäläinen de la p. 16 conserva la dirección del capítulo original.

La ficha [DFU] usa la ruta relativa a la carpeta del eje. Cotejé los identificadores del [tomo IX de densidad fija](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y de su [revisión](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. Se conserva el alcance de [241, §6] y [242, §5] con la restricción a presencia de IX.197 §§2–3 y IX.199 §1 y las lecturas §§5, 7 y 10. La tasa relativa en las ventanas crecientes se justifica en el eje. Esta integración no requiere importar uniformidad desde un compacto de pendientes de densidad fija.

El PDF coincide en bytes con la copia de compilación. Revisé las páginas renderizadas y cotejé además la secuencia de palabras de la prosa con la extracción del PDF, normalizando cortes, tildes y puntuación y leyendo por separado las fórmulas. No detecté omisiones, símbolos cortados ni solapamientos. Quedan tres líneas de la sección de dependencias de [242] en la p. 14, una cuestión de paginación sin incidencia matemática. Los controles documentales complementan los dictámenes de las demostraciones individuales.
