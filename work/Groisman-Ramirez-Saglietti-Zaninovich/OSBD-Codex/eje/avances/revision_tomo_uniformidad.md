# Revisión independiente de la integración del tomo VIII

**14 de diciembre de 2026. Dictamen favorable tras las precisiones de portada.** Verifiqué el [tomo VIII](manuscrito_uniformidad.md), su [fuente LaTeX](manuscrito_uniformidad.tex), las 25 páginas del [PDF](manuscrito_uniformidad.pdf) y la [portada](portada_uniformidad.md) contra las notas y sus dictámenes. Se conservan la comparación simultánea de perfiles, la implicación entre campos y la cota del exceso a edades crecientes. Sigue abierta la ley central en el régimen sin grado fijo. La estimación sobre las edades descartadas de [258, (4)] equivale al límite buscado para la varianza.

## 1. Versiones y condiciones de las entradas

Los identificadores son prefijos SHA-256. Cotejé las seis fuentes directamente y leí los informes sobre sus demostraciones.

| Capítulo y páginas | Fuente | Revisión |
|---|---|---|
| [247](247_sufijos_y_perfiles_sin_restriccion_polinomica.md), 7–10 | a72640ff5a95afba | [Dictamen](revision_247.md) sobre la misma versión |
| [254](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 11–14 | 5e8145f894c93269 | [Dictamen](revision_254.md) sobre la misma versión |
| [255](255_rareza_relativa_uniforme_para_gradientes_positivos.md), 15–17 | f770f6d51e20defc | [Dictamen](revision_255.md) sobre la misma versión |
| [256](256_amplificar_un_optimo_entrante_en_la_arista.md), 18–20 | 373005e0fdd0e632 | [Dictamen](revision_256.md) sobre la misma versión |
| [257](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md), 21–23 | dc4190d0722cda0d | [Dictamen](revision_257.md) sobre la misma versión |
| [258](258_exceso_uniforme_hasta_edades_exponenciales.md), 24–25 | cfa9d1877ead9625 | [Dictamen](revision_258.md) sobre f09865606dacfcd9. Verifiqué la incorporación de los §§4–5 del informe en el §4 del capítulo. |

El resumen revisado advierte del uso de la línea interior y de su auditoría integral pendiente. Se confirma el alcance de las fichas y de las remisiones de pp. 7, 11, 16–18 y 21.

* [DFF](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, y [dictamen de edición](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a. En III.57 y III.88 se necesitan $v(r_0)>1$ y las dos cotas de Bernstein de [247, (3)] a **una** pendiente interior negativa fija. La estacionariedad da la cota de suma espacial a la salida. Las probabilidades en [247] se proyectan a los relojes antes de la unión sobre cajas. Basta una misma ley auxiliar. No es necesario acoplar una sola trayectoria de equilibrio a todas las inversiones. III.102–103 descarga (CU) en compactos interiores.
* [DFE](../../avances/objetivo_2/manuscrito_equilibrio.md), 2e10e3e000ea06df, y [dictamen de edición](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, bajo (CU). Lo empleado en I.3 §1, I.14, I.19 §1 e I.21 §1 se lee para cada pendiente fija. No hace falta controlar la velocidad de convergencia de (VarLim) ni la de coalescencia al variar la pendiente.
* [DFP](../../avances/prueba_objetivo.md), 7aee037f6303ef62, §§79.2–4, 81.7–8 y parte VI §§1–2, 4, y [F](../../notas/F/OSBD_Bernstein_apertura.md), f9f0033dcfd40ca4, §5. La cobertura por relojes de (TestigoEstricto) usa la dirección auxiliar $1/2$, con margen interior, en [255, §3]. La comparación terminal con el equilibrio se retira en ley ordinaria antes de ponderar. La hipótesis de presión basta a potencia dos, según [revisión de 255, §3](revision_255.md). La construcción en [256] da su propio conteo para dos tiempos terminales iguales.
* En [216, §5](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, la cota de (LateralesExp) de III.63 se usa en el auxiliar y se transfiere por orden de gradientes. Para [257, §2] se usa [223, §§2–4](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba. En particular [(Gauss) de C, §2](../../notas/C/OSBD_covarianzas_KPZ.md), 980be04acc11db79, tiene la escala $1+|s|$ a pendiente arbitraria y (Erosion) de III.61 §2 rige antes de restringir a un compacto. Se conserva así la dependencia indicada en los [controles de forma, §§9 y 37](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3.

Son verificaciones de las entradas efectivas y de la edición. El [estado de la auditoría interior](../../ESTADO_ACTUAL.md), 254c0b4439e2c185 al cotejar, distingue lo revisado allí de lo pendiente. Ninguno de estos traslados requiere como insumo el límite de semilla al eje sin grado.

## 2. Alturas, perfiles y coordenadas

La p. 1 mantiene el alcance de los teoremas A y B del [tomo I](portada_eje.md) para grado prefijado. La p. 2 ya indica la hipótesis correcta para retirarlo **en el traslado**. Se presupone convergencia acoplada de uno de los campos crudos centrados y normalizados, en probabilidad para el supremo en cada compacto de $U=\{s<t\}$, con un mismo apoyo determinista $b_\ell$. Una comparación en una lista fija de consultas sería insuficiente para la deducción en pp. 9–10.

En [247, (1)–(2)] el valor en inviabilidad es $-\infty$ y la banda vacía da cero. A tamaño de ventana y $A>0$ fijados, el suceso común permite seleccionar con los relojes la banda, puntas, inclusiones y perfil $S\le P\le F$. La entrada izquierda vale cero y la columna exterior queda en $-\infty$. Los recortes de ambos extremos cuestan un error aditivo logarítmico y dan un descuento $a$ por columna. La advertencia de p. 7 evita importar el descuento creciente de [61, (2)](61_bordes_logaritmicos.md). Para el cruce, el orden en los relojes invertidos da $K[i+h,j]-K[i,j]\le V_{p-h}-V_p$ con media del miembro derecho $hr_0<0$. Ampliar el libre a $\lceil2\delta t\rceil$ filas conserva el dominio $t\ge n$ de [113, (1)](113_colas_de_charlier_por_el_semigrupo.md) y vuelve de orden $t$ los dos exponentes incluso si la banda original tiene una sola fila. La malla de p. 9 conserva las listas de marcas y representa ambas convenciones de extremo sin condicionar los ensayos de malla en un evento de separación.

En un compacto de $U$ se tienen $m\asymp K$, $t\asymp T$, $m/t=O(1/\ell)$ y $s_K=T^{1/3}\ell^{1/6}$. Por eso $(\log(2+T)+D_K)/s_K=o(1)$ para tolerancia temporal determinista $D_K=o(s_K)$, aunque $K$ supere cualquier potencia fija de $\ell$. La comparación simultánea de perfiles se ve al encerrar todos los premios entre las visitas al intervalo interior y el valor del plano en el exterior. Los tiempos nominales se conservan en el centro.

Sea $c_\ell=g(\ell)-\ell b_\ell$. De [208, (3)–(4)](208_forma_dual_y_curvatura_media.md), $c_\ell=-r(c)\sim\sqrt\ell$, $v(r(c))=b_\ell$. Para la banda $[i,j]$ y puntas nominales $u,v$ el centro de avances es $C=b_\ell(v-u)+c_\ell(j-i)$.

* En [58, (1)](58_campo_de_visitas.md) se usan las filas $(i-1,j]$. La diferencia de centro es $+c_\ell$.
* En [59, (1)](59_transferencia_osbd.md) la representación exacta de la p. 10 da $C$. Desde una consulta arbitraria la discrepancia es $c_\ell(K(t-s)-(j-i))$, de módulo $\le |c_\ell|$. Si $\tau/w_K\to1$ se usa $\tau$ en el centro y se paga $o(1)$ en coordenada espacial. El cambio de divisor es inocuo por la convergencia supuesta y $\sigma/s_K\to1$.
* En [209, (1)](209_campo_en_tiempos_fisicos.md) el centro es $C$ por el signo de $r(c)$ y el avance **efectivo**. Las coordenadas espaciales $(u-i\ell)/w_K$ e $(i-Ku/T)/(2K^{2/3})$ son opuestas. Una perturbación de $o(K^{2/3})$ columnas cuesta $o(1)$ en coordenadas, pero ignorarla en el centro podría costar más que la escala de altura.

En particular el costo de una columna en el centro es $O(K^{-1/3})$ tras normalizar. Para la altura, las secantes de $G$ entre $(k-1)/t$ y $k/t$ están acotadas por los apoyos de los extremos de orden $\sqrt\ell$. De ahí $|tG((k-1)/t)-kg(\ell)|=O(\sqrt\ell)$. El argumento en compactos ampliados usa un único paisaje con la reflexión en la tercera carta. El paso a interpolaciones de [58, §5] es para selecciones medibles y mallas deterministas de paso tendiente a cero, sustituyendo los vértices no finitos según ese apartado. No se infiere una tasa en dominios crecientes.

## 3. Masa de contacto y edades

Las pp. 3–4 separan la ley estacionaria ordinaria del peso sobre aristas y tiempos. En las pp. 11–12 los destinos están fijos en $0,n$ al tiempo cero, la arista es $i,j=i+1$ y las alturas se anclan antes de modificar la losa. Con $\eta_i=h_{i-1}-h_i$ se tiene $v=1+\mathbb E\eta_i^+$. La integral de $B$ es $v$ y la de $E$ es uno por Mecke y coalescencia para cada $n$ fijo. Por tanto
$$
 \int(B-E)\,d\lambda=v-1,\qquad
 c\chi=2\lim_n\int I\,d\lambda=v+2\lim_n\int D\,d\lambda .
$$
La unidad y el factor dos concuerdan con I.3 e I.19. Como $v-1\sim 1/M$ con $M=c^{-1/2}$, el equivalente buscado para $\chi$ es $1/c$.

La p. 4 corregida identifica la palabra ordinaria de [254] y la ausencia de la separación elegida en el ensayo a $u'=u-\tau/2$. La tabla de la p. 12 deja $(X_a,X_b,d_a,d_b)=(1,0,0,1)$ en ese ensayo. El costo $(CL)^{CL}$ se aplica con **ambos** recortes, $f_i,k_i\le L$. El corrimiento puede salir por abajo de $(-N,0)$ y se paga con la masa de $B-E$ sobre todo el pasado.

En [255]–[257] la medida $\mu_z$ de candidatos es finita a horizonte finito y puede tener masa distinta de uno. En [255, (4)] se pide la cota de probabilidad dada la información de entrada previa y el futuro. En (5) el selector lee sólo ese futuro. El déficit y $P_j-P_i\le z$ de [255, (1)] se conservan al retroceder con umbral aumentado y precios fijos. Esta última restricción es la que permite [256, (2)] al elegir un entero antes del extremo abierto. En [256] se insertan $4(z+1)$ marcas sobre el óptimo elegido y una marca especial en $j$. Al retirarla se usa el mismo óptimo de longitud mínima para todas las preimágenes. Esto explica que la potencia de la razón en (1) ya cuente las etiquetas de Mecke. En [257] la versión revisada del resumen habla de la masa de los fallos. El fallo terminal ordinario se paga por separado, conservando sólo el acceso a la primera punta y usando independencia de la entrada y del futuro. Se obtiene $C(1+N)^2e^{-M^H}$ sin dependencia de $n$.

Para el balance de pp. 24–25 se fijan $d=210$, $\lambda_0=1$, $\beta<\min(\beta_0,10^{-4})$ positivo y $\kappa=\beta/100$. Con $r=r_0(1+z)$, $K=r$ y $S=r^{200}$, en $z\le M^{1/20}$ se mantiene $r\le M^{1/10}$ para $M$ grande después de $r_0$. En [256, (1)] el logaritmo del factor elevado es $O((z+1)/r+(z+1)^2/S)=O(1)$ y el prefactor es $O(r^{203})$. En [257] se tiene $4\beta<1/20$ y $400\beta<1/2$. La absorción deja coeficiente $\le1/2$ de $A$ tras dividir por $w(z)$, eligiendo primero $r_0$. El resto de horizonte con $H=1$ y el costo del rango $z>M^{1/20}$ se pagan respectivamente por $4\exp(2M^\kappa-M)$ y $4\exp(2M^\kappa-M^{\beta/20})$, hasta constantes. El supremo de razones era ya finito a cada horizonte.

En la p. 25 el corte $z_*=M^{1/10}/(2r_0)$ admite toda potencia fija $H<\beta/10$ en el horizonte, pues $2M^H-(2r_0)^{-\beta}M^{\beta/10}\to-\infty$. Elegir un exponente terminal mayor en [257] resuelve ese fallo para cualquier potencia fija, pero queda el volumen a déficit grande. Se incorporó así la precisión del informe previo sin proclamar optimalidad de $\kappa$.

El momento exponencial de [258, (1)] cubre el soporte de $I$ y por ende el de $B$, reduciendo el exponente si se incluye el propio peso. En cambio (2) da pequeñez para $D$. Se obtiene también para $2I-E=2D+B-E$ tras integrar. El término $B$ solo puede incluir la masa de la separación. Para visualizar el orden de límites, a $c$ fijo y todo $N=N(c)<\infty$, con $Z$ de ley $\mathrm{Pois}(N)$,
$$
 \int D\,d\lambda_N\le
 N\,\mathbb E_\rho f_0^2\,\mathbb E[(Z-n+2)^+]\longrightarrow0.
$$
En efecto se necesitan a la vez $P_i,Q_{i+1}$ finitos y la entrada en el corte es independiente de los precios. Por consiguiente la masa límite en edades mayores que $N(c)$ es $(c\chi-v)/2$. La última página y la p. 4 respetan esta limitación, incluso para horizontes exponenciales. Las constantes del tomo no justifican retirar el horizonte ni concluir el equivalente de varianza o la convergencia de semilla.

## 4. Controles de integración y lectura del PDF

La primera compilación 89779ccf2ae09dfb tenía una colisión de los rótulos largos con el comienzo de sus fichas en p. 5. La versión ff3b53a1493fd32b amplió el espacio, precisó los insumos en p. 1, el apoyo común y el modo de convergencia en p. 2 y el ensayo de [254] en p. 4. Volví a comprobar la última entrega tras el ajuste sobre la medida de [257], las listas y las referencias. Los prefijos definitivos al corte son fba922c2c7970cf8 para la portada, cd25f5346da24e91 para Markdown, c2ff288d9bb49cb3 para LaTeX, 63c29c22d857b45a para el PDF y 0731a3f5f20b0742 para [tomos_eje.py](tomos_eje.py).

Ejecuté la verificación en lectura y comparé además uno por uno los cuerpos de cada capítulo con sus fuentes. Aparte de los niveles de títulos y anclas, se retiraron las fechas repetidas, se convirtieron doce enlaces externos en citas por clave y una referencia a la revisión de [258] en nombre de archivo. Se adaptó la mención de [F], se cambiaron cinco guiones de lista a viñetas y se pasó la etiqueta (3) de [247] al exterior del entorno de alineación. Al tener en cuenta estos cambios los textos coinciden por completo. La etiqueta sigue cubriendo ambas cotas.

Verifiqué 25 secciones de los capítulos, 77 fórmulas separadas, 851 en línea y 31 etiquetas. Las 109 referencias numéricas tienen destino en LaTeX, incluidas las 56 internas y la remisión a [255] desde el título de [258, §2]. Las 53 restantes llevan a las fichas correctas de los tomos I, III y V. Las 231 anotaciones de navegación del PDF tienen destino válido. La entrada «Edades» abre al comienzo de la p. 4 y el marcador del apartado lleva al enunciado en esa misma página. El índice y los marcadores de capítulos concuerdan con la tabla de §1.

El PDF es idéntico a la copia de compilación. Revisé las páginas renderizadas y cotejé en memoria la secuencia de palabras de la prosa con el texto extraído, normalizando puntuación, tildes, cortes de línea y el orden de título y fecha de portada. No detecté omisiones, solapamientos ni símbolos recortados en la versión final. Queda resuelta la colisión de p. 5 y son legibles las listas de las pp. 9 y 12 y la tabla de ensayos de p. 12.
