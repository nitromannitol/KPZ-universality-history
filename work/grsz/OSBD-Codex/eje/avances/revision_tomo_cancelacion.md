# Revisión independiente de la integración del tomo XV

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión corregida.** Cotejé la [portada](portada_cancelacion.md) a298a7c363ef71dd, el [manuscrito](manuscrito_cancelacion.md) b2d1b99fe52c3e1a, la [fuente TeX](manuscrito_cancelacion.tex) 22bb3b0b048c3bbc, el [PDF](manuscrito_cancelacion.pdf) 40b4de4d0c60c2c4 y el [integrador](tomos_eje.py) bb52e3eb817379e4. Los identificadores son prefijos SHA-256. No encontré una brecha pendiente de integración ni una pérdida de hipótesis en las fórmulas.

## 1. Versiones, modificaciones y navegación

| Capítulo y páginas | Fuente | Dictamen individual |
|---|---|---|
| [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md), 5–8 | 3ece84130f911ad8 | [11711d74b37e8a8b](revision_336.md) |
| [337](337_contar_brechas_pequenas_en_tiempos_separados.md), 9–11 | adc9cc1f1bbfd91c | [490af99293994b9e](revision_337.md) |
| [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md), 12–15 | 05a27d2dd2465782 | [a48523042274373f](revision_338.md) |
| [339](339_errores_de_punta_con_un_test_exterior_separado.md), 16–17 | 7dfe99c5981b76f8 | [7396af7434bbd05f](revision_339.md) |
| [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md), 18–20 | 206eaa709a4ecfe5 | [3080758ec67d35b8](revision_340.md) |
| [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md), 21–23 | a312217bfff95b6e | [72572fa25feaa3b3](revision_341.md) |
| [342](342_anticoncentracion_de_una_entrada_arbitraria_con_un_nivel_en_la_cola.md), 24–27 | 9be1630a1aa1ab6e | [47222dc54c9a1231](revision_342.md) |
| [343](343_anticoncentracion_del_libre_con_premios_en_los_dos_extremos.md), 28–29 | 5a8ec9e37e632f40 | [aa386755e5eea314](revision_343.md) |
| [344](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md), 30–33 | 41b429163c066cef | [cfe2e8c420275bc3](revision_344.md) |
| [345](345_tres_correcciones_con_resto_de_orden_487_sobre_222.md), 34–37 | c0776eee1a580634 | [bc332fe11e918df0](revision_345.md) |

Los diez dictámenes identifican las fuentes integradas. Tomé las pruebas individuales como insumos y revisé su ensamblaje. Comparé cada capítulo entre anclas con su fuente. Además de títulos, fecha y rótulo de objetivo, cambian la redacción de la remisión a [152, §2, propiedad 3] en [336] y la presentación de los nombres de archivos auxiliares en [341] y [345]. Esos archivos existen y se identifican por nombre en el tomo. Las diferencias matemáticas de composición se limitan al entorno alineado del recuadro [339, (3)] y a la posición del rótulo en [337, (3)], [340, (4)] y [345, (5)]. Cotejé por separado el contenido y el orden de los rótulos.

El verificador en modo de lectura informa 41 secciones y subsecciones, 104 fórmulas separadas, 1325 en línea y 48 etiquetas. Contrasté las 332 citas numéricas de la prosa con la distribución de capítulos de los quince manuscritos y sus destinos en TeX. Las 55 locales van al capítulo y las 277 anteriores a la ficha del tomo correspondiente. Los diez enlaces del índice Markdown conservan título y ancla. En el PDF verifiqué los destinos internos de las 502 anotaciones de enlace, incluidos encabezados, pies y enlaces partidos entre líneas. Las páginas del índice impreso coinciden con los marcadores, anclas y comienzos efectivos de capítulo. Inspeccioné visualmente las dos páginas de introducción, el índice, los inicios de capítulo y las páginas 17, 33 y 35–37 de la recompilación.

## 2. Alcances de la portada

En el primer montaje, Markdown e9c5fbd4ee7ea4d6, pedí precisar los premios y las celdas, el modo de convergencia de los campos y la cuestión pendiente de [303]. La portada actual y el texto compilado incorporan los tres cambios. En particular el exponente de tiempo se refiere a $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ con $a$ fijo, en la segunda carta se refleja el espacio y el modo uniforme en compactos es en probabilidad. El alcance sin restricción de grado corresponde a los centros exactos de [326]. La separación explícita de la pareja vecina en [303, (5)] deja por determinar la contribución de $-T$ y su posible cancelación del logaritmo. La mejora de $13/6$ a $487/222$ es una mejora de cota con pérdidas arbitrarias.

## 3. Transferencias entre capítulos

En [336] se controla el módulo de la esperanza con el último corte en el orden físico. El indicador reflejado y su promedio conservan la duración truncada con el signo de la versión auditada. En [345, (6)] se paga $T'_e=s_H/e^2$ y se mantiene $b^2/s_m$ sin $Q_H^2$. El factor de escala de la duración es $O(\ell^{-2}w_H)=O(q_H H^{-1/3})$. En $-1/10\le x\le9/50$ se tiene margen para el tope $B$ frente a ambos pasos y para la inversión con el grupo izquierdo y el derecho intercambiados. En los órdenes desde dos se paga la cota previa de [156].

[337] controla momentos en segmentos deterministas y luego se une sobre los segmentos admisibles. En [338] se duplica el paso temporal $d^2$ y la diferencia segunda gruesa lleva el factor $1/2$. Está preservada la distinción entre el indicador sin la condición de cuerda usado en la fibra y la comparación en la regularidad común. El paso a los selectores usa segmentos consecutivos y las exclusiones finitas de [338, §5]. El nuevo precio $T_*=T_d(\sqrt{d/s_m}+T_d)$ se aplica a la suma simple y cubre también $T_d^j$ para $j\ge2$ cuando $T_d\le1$. No cambia la cota de suma de cuadrados ni las demás líneas de [340, (4)].

En la rama corta se conserva el retardo adicional de [339], con soporte de orden $q_H$ salvo pérdidas, y en el término de duración de [345, (4)] el divisor es $s_m$. Cuando se usan los grupos separados, $m\asymp\ell^Y$ con $Y=1+3(x-\Gamma)/5$ y $3Y-(1+x)\ge34/37$. Al pasar a [250] en $x>-13/30$ queda $Y>1/2$ con margen. Para $x>9/50$ se requiere la ampliación de [340, §4]. El cargo centrado usa el tope $2b$ en la inversión y $B=o(s_M)$ en la raíz de altura $\lceil\ell^{120}\rceil$. No se necesita que $B$ esté por debajo de $d$ en todo ese intervalo. La calibración [340, (3)] es una media sobre las hojas de $R_*$, que es la utilizada al sumar el árbol.

En [341] el filtro de marcas permanece fijo durante el recorte. Su primera media y el ensayo para una cadena arbitraria con omisión son resultados distintos. En [342] se preservan tanto los relojes exigidos como el propio cruce que evalúa el nivel. La estimación está formulada en la ley original. [343] fija ambos premios y el nivel independientemente de las filas de la banda, admitiendo dependencia entre los tres datos. El recorte del extremo final conserva el valor del máximo al trasladar el premio.

En [344] la copia selecciona las listas y paga la separación, mientras las cadenas originales conservan $S$ para comparar con los dos máximos. Borrar la franja al calcular $P_*$ y completar con relojes frescos su complemento central para el otro máximo deja la ley requerida por [343]. Los factores $s_r/s_h$ y $1/s_r$ se cancelan después de usar las dos omisiones de [341, (2)] en bandas independientes. La esquina de [345] conserva el orden determinista de [129, §2]. Para $x>1/2$, con $\rho=1/5,\gamma=1/50,\eta=1/25$, se verifica $1+3\Gamma=77/37<2+2/15-1/25$. El término corto de la esquina añade la potencia $2/3+1/25$ a $-2$ en ese rango, exactamente como en [345, (3)].

## 4. Aritmética final y signos

Rehice en fracciones los 18 máximos a partir de [345, (4)–(6)] y cotejé la tabla de la página 36 y [el programa](balance_345.py) 70ad12945f7d9fba. Si $P,L,S,\sigma$ denotan las potencias respectivas de $P_H,L_H,s_H,s_m$, recuperé la de $d$ como $D=\sigma+(P-L)/4$ y la de $T_*$ como $z+\max((D-\sigma)/2,z)$ con $z=p+S-2D$. La segunda rama del máximo queda por debajo de la primera por al menos $19/222$. Evaluando los términos en los extremos de sus tramos y en cero coinciden los 18 valores. La séptima fila tiene máximo cero en $x=0$, los márgenes negativos de menor módulo son $1/3330$ y $1/900$. La potencia relativa común de $L_H(d/s_m)^4$ se anula antes de las pequeñas pérdidas.

El signo de la diferencia mixta es $D_A+D_J-D_{A\cup J}$. En las hojas se resta la vecina a la suma de pérdidas individuales. De ahí $v=\kappa_{\sqrt\ell}p-\ell^{-2}j$ salvo el resto, $c_{\rm fis}=c_{\rm ind}-J_*$ y el signo negativo de $c_{\rm fis}/\ell^2$ en la altura. Se obtiene $11/6+40/111=487/222<9/4$. Al pasar a las unidades de altura aparece $487/222+1/2=299/111$. Para el error en el apoyo se aplica [115, (2)], sin derivar el nuevo resto. El cambio en el campo es de orden $K^{2/3}\ell^{-299/111+\epsilon}+K^{1/3}\ell^{-2+\epsilon}$ en compactos, usando el avance efectivo para los cortes físicos. Quedan el grado suficiente $\nu<299/74$ y $a<299/373$, sin afirmar la igualdad ni extrapolar a ella el límite con el centro aproximado.
