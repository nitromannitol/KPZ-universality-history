# Revisión independiente de la integración del tomo IX

**15 de diciembre de 2026. Dictamen favorable a la edición corregida.** Contrasté la [portada](portada_corrientes.md), el [manuscrito](manuscrito_corrientes.md), la [fuente LaTeX](manuscrito_corrientes.tex) y las 45 páginas del [PDF](manuscrito_corrientes.pdf) con [268]–[279] y sus dictámenes. La versión final resuelve las observaciones sobre orientación de las puntas, dominio de los tests, tasa de comparación, duración y perfil en el corte. La edición preserva los enunciados y el carácter condicional de la identificación interior de varianza. Tomé las demostraciones ya auditadas como entradas para este cotejo.

Los prefijos SHA-256 finales son 4ea76d24fe062fe6 para la portada, fe8edf84f7e16c6c para Markdown, fadd899e5f405b56 para LaTeX y 99919bc9d6d913db para el PDF. El [integrador](tomos_eje.py) es 8695c37345b6a5a1.

## 1. Fuentes y trazabilidad

| Capítulo y páginas | Fuente integrada | Revisión |
|---|---|---|
| [268](268_modulo_estirado_uniforme_de_la_velocidad.md), 7–10 | b426b9325e78f91f | [Sobre 48bf6e08d5079ffa](revision_268.md), precisiones incorporadas |
| [269](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), 11–14 | cbc8c04d04311e8d | [Misma versión](revision_269.md) |
| [270](270_dos_signos_espaciales_por_entrada_desde_una_fila.md), 15–16 | cb8d5c8ffd249c16 | [Misma versión](revision_270.md) |
| [271](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), 17–19 | c7842253db8d9aeb | [Misma versión](revision_271.md) |
| [272](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), 20–23 | d2013a5779e9764c | [Misma versión](revision_272.md) |
| [273](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md), 24–25 | a82066016d1b5d79 | [Misma versión](revision_273.md) |
| [274](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md), 26–28 | 3bbf6149e69bcee1 | [Misma versión](revision_274.md) |
| [275](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 29–33 | 8cf7e13da53c7a22 | [Sobre 6c8a137b772a906a](revision_275.md), precisión de §6 incorporada |
| [276](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 34–36 | 98a3861602aec07f | [Misma versión](revision_276.md) |
| [277](277_capas_enteras_para_una_lista_espaciotemporal.md), 37–39 | 7a8765dc3f5fc850 | [Misma versión](revision_277.md) |
| [278](278_corriente_browniana_en_toda_duracion_divergente.md), 40–42 | 5fa9c61ca189ef26 | [Misma versión](revision_278.md) |
| [279](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 43–45 | 4f5f067faf61517a | [Misma versión](revision_279.md) |

En [268, §§1–3] están el dominio $R\in I=(-\infty,r_*)$ fijo, la referencia [208, (4)–(5)] para la inversión y el umbral de (7) dependiente del entero fijo $A$ con constantes comunes. En [275, §6] el argumento de crecimiento conserva los controles de banda y gradientes además de excluir los dos eventos de competencia. Cotejé esas precisiones directamente en las pp. 7, 9 y 32. Los dictámenes de [271, §1] y [276, §1] también identifican estas versiones ulteriores.

Verifiqué las huellas de los capítulos 03–17 citados de la auditoría de densidad fija, incluido el archivo 04 sobre listas, y de las siete lecturas mencionadas en el cuerpo. La ficha [DFC](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f, cubre 04 y 06 con entradas previas. La ficha [DFA](../../avances/auditoria_kpz/lecturas/arista_nueva.md), 860f8c6e090241d2, incluye la transferencia precisada de 14 y la versión 6c15b6af4a1193a4 de 15. Se preserva la distinción con [15, versión 83f93389ec01586b](../../avances/auditoria_kpz/prueba/15_aristas.md) en las pp. 24 y 29. La p. 32 usa en la asociación la inclusión hacia el evento del fondo solo. Estas citas identifican los métodos y las entradas a precio fijo, sin extender automáticamente las constantes de un compacto interior al eje.

En [DFF, III.101](../../avances/objetivo_2/manuscrito_forma.md#capitulo-101), 1c082de9ff1a19bb, la identidad (VarianzaLibre) es $c\chi=2\lim_n M_n$. Se mantienen las condiciones de [254, §1](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md). La p. 36 la invoca para [276, (4)] a precio fijo. En el tomo IX las afirmaciones directas de las pp. 2, 39 y 43–45 no requieren esa identificación. La portada conserva la reserva sobre la auditoría integral de la línea interior.

## 2. Ley, orientación y etapas del control

La dirección del límite en las pp. 1–2 es $c\downarrow0$, $M=c^{-1/2}\to\infty$, $r=r(c)\sim-M$, $j=v(r)=1+(1+o(1))/M$. El perfil de gradientes enteros $\eta_i=h_{i-1}-h_i$ en cada corte determinista es ordinario e independiente de los relojes posteriores, conforme a [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md). Con un ancla común $h_0(0)=0$, el valor absoluto de una altura en un corte negativo puede depender del futuro de ese corte. La precisión «de gradientes» en la p. 2 de la versión final elimina esa ambigüedad. El control es uniforme en las puntas deterministas. La medida ponderada sobre aristas de [272] tiene sus propias reglas de selección.

Los momentos de [269]–[270] admiten órdenes crecientes y cualquier duración o longitud, con las pérdidas allí indicadas. En [270] el bloque espacial se escribe $h_0-h_l-rl$ y en [279] se fija la punta derecha. Para una longitud dada coinciden en ley por traslación. Para el máximo con orientación cambiada se reancla el intervalo completo, como en [279, §3]. La estimación inicial de [271, (4)] admite una pérdida de potencia para cada orden fijo. La inversa de [271, (3)] con exponente $1/3$ basta en [272, §4]. Las mejoras de [279, §4] se aplican después del control espacial final, evitando circularidad.

En [272, (1)] se parte de masa finita en un intervalo acotado. El selector de fila de (3)–(4) admite la información posterior al corte, con las duraciones y longitudes allí prescritas. [273, (1)] sólo acota el supremo parcial para $z\le M^{1/20}$ por $C_\eta+\eta A$. Las bandas de [274] se usan en el rango $M\le L_s^{1/8}$, la independencia de las réplicas se emplea en la ley ordinaria y (4) transfiere la cota de fallo. En [275] se absorbe con el mismo $A$ a horizonte finito y luego se quita el horizonte por monotonía. El peso exponencial de (2) se aplica al evento $X_F>0,\ d_G>d_F$ para destinos fijos en cualquier orden.

La pequeñez de $\int D_{ab}\,d\lambda$ en [276, (3)] usa adicionalmente la orientación $a=(x,t)$, $b=(y,s)$ distintos con $x\le y$ y $s\le t$. El resumen corregido lo dice expresamente. Por (2),
$$
 \int(B-E)\,d\lambda=j-1-(\mathbb E R-p)\in[0,j-1].
$$
Por eso el descuento $\mathbb E R$ domina la pérdida $p$ en la masa de separaciones. Para $x<y$ ambos son cero. Si las dos lecturas son simultáneas en $0,n$ con $n\ge1$, $I=D+B/2$ da $2M_n=j+2\int D\,d\lambda$. El signo y el factor dos se conservan.

## 3. Precisión necesaria en el test y límites brownianos

En la primera versión del tomo, 937b65db4dad31a4, se podía interpretar la p. 3 como una cota para cualquier test invariante, contando sólo las constantes de las coordenadas a la derecha o en la misma fila. El dominio de las lecturas es esencial. Por ejemplo, en una última lectura $a=(x,t)$, el test $\phi=h_{x-1}(t)-h_x(t)=\eta_x(t)$ daría suma cero bajo esa interpretación. Escribiendo $\eta=\eta_x(t)$ y $f=1+\eta^+$, la diferencia de [277, (1)] sería
$$
 \mathbb E\left[f\eta-\frac{f(f-1)}2\right]-jr
   =\frac12\mathbb E[\eta^+(\eta^+-1)]-r(j-1)>0
$$
para $M$ grande por integralidad, $r<0$ y $j>1$. El ejemplo persiste al desplazar la lectura izquierda un tiempo suficientemente pequeño hacia atrás por continuidad en segunda norma de los incrementos y Cauchy–Schwarz. La versión 0712974d6c2bf3af y la final fijan correctamente una lista finita de otras puntas deterministas sólo con $y\ge x,\ s\le t$. Las coincidencias pueden agruparse. Las capas cobran los valores $0,\ldots,f_a-1$. La diferencia tiene signo no negativo cuando el test es no creciente en las otras alturas. Para $\phi=Y_t$ la diferencia es $(V'(t)-j)/2$, de donde la desigualdad de la p. 2 para todo $t>0$.

La comparación de [278] se hace con Poisson de tasa $j$ y la aproximación final para $T\ge1$ es a un browniano estándar. Es un acoplamiento en ley, con costo medio en el supremo de $Y_{T\cdot}/\sqrt T$ de orden $(\epsilon_M+T^{-1/2})^{1/8}$. Las dos precisiones constan en la p. 3. La interpolación de las alturas en tiempos enteros permite trabajar en caminos continuos. La desintegración y la estimación del máximo en las unidades de [278, §4] incluyen la corriente sin interpolar. El costo tiende a cero cuando $T,M\to\infty$ sin relación de grado.

En [279] la diferencia hacia la izquierda es $Y_{M^2n}^y-S_n^y=h_y(M^2n)-h_{y-n}(0)+rn-jM^2n$. El tramo hasta $M^2n\le M^P$ se cubre con [217, (1)] a un único grado fijo, y el superior con la ampliación de [274] para $P=4096A$, $A=8$ en el empalme. La p. 4 reproduce el supremo de la diferencia en **norma cuarta** y el perfil con divisor $M\sqrt n$. Para $0\le k\le n$,
$$
 h_{y+k}(0)-h_y(0)+rk=S^{y+n}_{n-k}-S^{y+n}_n .
$$
Se compara con $Y^{y+n}_{M^2(n-k)}-Y^{y+n}_{M^2n}$, en ese orden. La resta duplica a lo sumo el costo del supremo. Así se entiende el reanclaje de la p. 4, también en la extensión bilateral. La convergencia en norma uniforme media es bajo un acoplamiento para cada escala. La conclusión no requiere un único movimiento browniano escogido simultáneamente para todos los tamaños.

Al integrar [277, (4)] y pasar de corriente a perfil en segunda norma se conserva la cota del error de varianza con $\epsilon_M$ y el costo de viaje. El exponente $1/8$ de la comparación de leyes no se inserta en esa cota. A $M$ fijo suficientemente grande, los límites inferior y superior de $\mathbb E S_n^2/(M^2 n)$ quedan en $[j,j+C\epsilon_M]$. La existencia a precio fijo permite concluir $\chi(r(c))\sim1/c$. El resumen y las pp. 2 y 4 mantienen separada la cuestión de la semilla y del campo fuera del régimen polinómico.

## 4. Integridad de la edición

Ejecuté `python3 -B avances/tomos_eje.py corrientes --verificar --pdf` en modo de lectura. Además comparé directamente cada cuerpo con la nota respectiva. Quitados los cambios de jerarquía, las fechas y las anclas, subsisten dos conversiones de enlaces a [DFC] y [DFA], tres abreviaciones de ruta que conservan nombre y versión en [271], [275], [278], y los siguientes ajustes de fórmulas.

* En [276, p. 34] se separaron los bloques (2) y (3). La etiqueta (2) cubre las dos líneas de las identidades de masa y la cota para $B-E$. La caja de $D$ queda con (3).
* En [278, p. 40] la etiqueta (3) se desplazó al exterior de la alineación de dos desigualdades. Lo mismo ocurre con (1) y (2) de [279, p. 43]. Se conserva el alcance conjunto de cada etiqueta.

Los demás cuerpos coinciden. La portada se reproduce íntegra antes del índice. Hay doce capítulos en cuatro partes y 52 secciones. Las 154 fórmulas separadas y las 1650 en línea coinciden entre Markdown y LaTeX. Las 61 etiquetas aparecen en el margen del PDF en el orden correcto. Verifiqué las 216 remisiones numéricas, con 134 internas y 82 a las fichas de los tomos I, V, VII y VIII. Cotejé directamente los destinos de las llamadas calificadas con las secciones y etiquetas de los manuscritos integrados.

La copia de compilación del PDF es idéntica al ejemplar revisado. Las 414 anotaciones de navegación tienen destino y los 26 marcadores concuerdan con la estructura. Los comienzos de capítulo, títulos y números del índice coinciden con las páginas. Examiné las páginas renderizadas en memoria, la tabla de p. 11 y los cambios de etiqueta. Cotejé la prosa extraída en orden por secciones introductorias y capítulos, normalizando puntuación, espacios, tildes, orden de los datos de portada y cortes de línea. No encontré omisiones, recortes o superposiciones que afecten la lectura. No queda una objeción de integración pendiente.
