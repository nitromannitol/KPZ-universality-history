# Revisión independiente de la integración del tomo XIV

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión corregida.** Verifiqué la [portada](portada_calculo.md) 2b77d5158c7983dd, el [manuscrito](manuscrito_calculo.md) 9d0ac94d51443cff, la [fuente TeX](manuscrito_calculo.tex) f6f0fc35da9f4cfa, el [PDF](manuscrito_calculo.pdf) f3167d4616df6c54 y el [integrador](tomos_eje.py) 0c206b63b15747b3. Los identificadores cortos son prefijos SHA-256. Se conservan las hipótesis y las conclusiones de las notas auditadas. No encontré una brecha pendiente en la integración.

## 1. Versiones y alcance de la revisión

| Capítulo y páginas | Versión integrada | Dictamen individual |
|---|---|---|
| [327](327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md), 5–8 | 5f2058952b8c71c4 | [aec3237aafb255ec](revision_327.md) |
| [328](328_tasas_de_potencia_para_las_escalas_fisicas.md), 9–10 | 231b949b922d7e46 | [a2e3bcbe51727e29](revision_328.md) |
| [329](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md), 11–13 | be71d8d7d0e40c51 | [928bd3972d61aa6c](revision_329.md) |
| [330](330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md), 14–17 | 7c8acf25d9961ddd | [a04b6c2ef29b5fdb](revision_330.md) |
| [331](331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md), 18–20 | 32518826d66a21f0 | [0e33715b55950e5f](revision_331.md) |
| [332](332_el_sesgo_afin_depende_del_numero_efectivo_de_filas.md), 21–24 | 80c9c3dfcf17c8d9 | [c0b95f7ad804ef8b](revision_332.md) |
| [333](333_restriccion_a_una_franja_de_ancho_transversal_con_momentos.md), 25–27 | 6984ad2c5078a429 | [4c983cd2a2d4bf2c](revision_333.md) |
| [334](334_tres_semillas_y_bandas_aleatorias_para_los_dos_centros.md), 28–31 | a6910e4d48225d70 | [98b078dfed9aaabc](revision_334.md) |
| [335](335_dos_cotas_de_respaldo_y_programas_para_los_centros.md), 32–34 | 291f9dd49c873666 | [0057b36b07cedcfc](revision_335.md) |

Cada dictamen identifica la versión que se incorporó. Comparé por separado los capítulos delimitados por sus anclas con los originales. Tras ajustar la jerarquía de títulos y retirar las fechas y los rótulos de objetivo, sólo cambian la ficha de la nota C en [329] y la composición del superíndice «diádicos» en [333, §3]. Comprobé la ficha de C, versión 980be04acc11db79, y las remisiones a los tomos anteriores. Tomé los lemas individuales con sus dictámenes, verificando las implicaciones entre capítulos y las afirmaciones de la introducción.

La primera versión del tomo, Markdown 996b631733e80b6b, requería precisar los destinos de [327], distinguir los dos precios de la malla de [332], exigir piso en [333] y nombrar la escala y el tamaño del experimento de [334]. Cotejé las cuatro precisiones en la portada corregida y en las páginas 1–2 del PDF. Los dos enlaces de navegación que apuntaban al apartado previo llegan ahora a «Franjas y semillas» y «Programas», respectivamente.

## 2. Escalas y ley de muestreo

En [327] los destinos distintos son deterministas, con $a=(x,t),b=(y,0)$, $t\ge0$ y $x\le y$. El recambio de cuatro filas permite comparar premios conservando desigualdades, aun con empates. Su costo exponencial en $L$ se balancea con $L$ de orden $\log M$. La potencia obtenida corresponde al exceso integrado en la ley ordinaria. Esto alcanza los pares usados en [328] y no requiere estabilidad de ganadores ni conservación de alturas arbitrarias.

Para [328] se puede tomar $0<\alpha\le1/2$. El término temprano $O(M^{-1/2})$ queda absorbido y la suma diádica conserva $M^{-\alpha/1600}$ a radio $M^{-1}$. Con $\delta=\alpha/2000$, el error relativo en [325, (9)] es $O(c^{\delta/2})$ y el del cambio de unidades de [326, (6)] es $O(K^{-2/3}+\ell^{-\delta/2})$. Esto respeta la normalización $\chi\sim1/c$ y los umbrales separados. La portada conserva el límite del campo sin tasa general y el carácter condicional del empalme interior. La calibración posterior usa [326] con centro exacto como insumo.

## 3. Confianza, criterio y consultas elegidas

En [329] se tiene $e^{-u}$ por signo a precio fijo. El máximo suma $sn$ a la altura cruda para $n$ avances. Cuando $n\ge d$ la comparación con $\rho>s$ descuenta $(\rho-s)d$. En [330] el signo superior usa [267, (1)] y el inferior usa [329]. El evento finito con riesgo $2|\mathcal S^+|e^{-u}$ cubre toda la banda de valores y todas las secantes admisibles en ella. Elegir en ese evento el punto de malla inmediatamente a la izquierda del minimizador cuesta $h$ por monotonía. Se evita aplicar una cota puntual en un precio empírico.

La elección $u=b_0+2+\lceil\log_2|\mathcal S^+|\rceil$ deja a lo sumo $2^{-b_0-1}$ para el fallo ideal. En [331] la longitud aproximada cuesta a lo sumo otro $2^{-b_0-1}$ en variación total y las letras conservan su ley condicional. Es un pago por la lista compartida. La cobertura vale a tamaño finito aun sin $d\ge16t/A$. Esta última condición pertenece al control asintótico del ancho en [330, (8)]. El costo medio $O_q(A^{4q+3}(b_0+\log A)^2)$ y los tamaños de [331, §3] usan el paso prescrito. La confianza de la muestra de [331] supone bits uniformes independientes y el resumen criptográfico no comprueba esa hipótesis.

En [332, §1] los precios $-p,-p/2$ acotan la suma de los orígenes para $p\ge1$. La inversión de §2 usa una malla finita y sólo el signo superior adicional en $-a$, permitido por [330, (5)] aun si $a<1$. El criterio $B<F$ habilita la malla restringida. Si falla, [335, (1)] conserva el techo y toma el menor de dos pisos de valor según las ubicaciones posibles del minimizador, en el mismo evento. La convexidad permite así la elección de consultas en la banda.

Para [335, (2)] hace falta fijar la terna antes de observar la lista. Con $S=|\mathcal S|$, $u=b_0+2+\lceil\log_2(S+1)\rceil$ y $u_0$ de §2, se obtiene
$$
 (2S+1)e^{-u}\le 2^{-b_0-2},\qquad 3e^{-u_0}\le2^{-b_0-2}.
$$
En efecto $2S+1\le2(S+1)$ y $e^{-u}\le 2^{-u}(3/4)^u\le2^{-u-1}$. La segunda cota usa $12\cdot2^{b_0}(3/8)^{u_0}\le1$. Con la discretización de una sola lista sigue el riesgo total $2^{-b_0}$. La página 34 identifica el ejercicio retrospectivo sobre la lista de [331] sin conceder cobertura adicional a una elección de métodos posterior a los datos.

## 4. Asintótica y transferencia conjunta

Escribiendo $\Delta c=\Delta g-\ell\Delta b$, el cambio de los tres centros en unidades de campo está dominado en cada compacto por una constante por
$$
 \frac{K^{2/3}}{\sqrt\ell}|\Delta g|+\sqrt\ell K^{1/3}|\Delta b|.
$$
En cortes físicos el segundo error se multiplica antes de dividir por $T(t-s)-\ell(j-i)$ con avance efectivo. En visitas se usa $(v-u)-\ell(j-i)$ y en perfiles $\widehat w(y-x)$. En altura basta el primer término con $K=k$. La cota vale simultáneamente para las elecciones de [326].

* En [330] los dos órdenes en el acierto son $D=K^{2/3}\ell^{-q-1/2}$ y $\sqrt D$. Con $D\to0$ y $b_0\to\infty$ se conserva el límite en probabilidad en el acoplamiento. La conclusión sobre momentos requiere controlar también el fallo.
* En [332] se tiene $\eta\asymp K^{-4/3}j^{-2}$, $j=\lceil\log_2 K\rceil$. Resultan órdenes $j^{-1}$ y $j^{-1/2}$ en cada norma fija gracias al recorte de ambos intervalos aun en el fallo de probabilidad $\le2^{-j^2}$. Los refuerzos de [335] preservan el recorte. Se usan los puntos medios racionales, sin redondearlos a un número fijo de decimales. Para $\ell$ real la aproximación racional de [332, §4] conserva las tasas. Para certificar el argumento real a tamaño finito hacen falta además las consultas extremas allí descritas.
* En [333] el piso antes de centrar permite pagar la inviabilidad en los momentos. En [334] se usan los mismos relojes de las bandas anidadas. El telescopado con pesos $4^k$ es condicionalmente insesgado en el experimento ideal. La ley de cinta finita conserva los órdenes de (3) mediante el error de acoplamiento de §3. Las dos cancelaciones se refieren a las medias. Para $m\asymp\ell^{3q/2+3/4}$ esas medias admiten $D=O(1)$, mientras que para una sola muestra (3) sólo garantiza acotación en el borde. Con $m=\lceil K\rceil$ la media de $R_K\to\infty$ copias independientes deja $o(1)+O_{L^r}(R_K^{-1/2})$ en unidades de campo con costo esperado $O(\ell K^{5/3}R_K)$ letras. Esta receta carece de intervalo de confianza a tamaño fijo.

## 5. Comprobación documental

Ejecuté en modo de lectura el verificador del tomo con las opciones de comprobación y PDF. Registró nueve capítulos, 34 secciones, 120 fórmulas separadas, 984 en línea y 47 etiquetas. Cotejé los 198 enlaces numéricos del TeX con los capítulos de los catorce tomos. De ellos 95 remiten al propio tomo XIV. En el PDF confirmé los nueve comienzos de capítulo, la sucesión completa de etiquetas al margen y la existencia de destino para los 351 enlaces. Inspeccioné las 34 páginas renderizadas. Algunos glifos matemáticos de la fuente txexs se extraen como códigos internos. Verifiqué visualmente los signos afectados, que se imprimen correctamente.

Coinciden los siete identificadores de programas, verificadores y muestra de [331, §4] y [335, §§3–4]. Repetí los dos verificadores de Python sin el bucle opcional de C y sin regenerar la muestra grande. Pasaron las 24 tablas de Poisson, las 27.549 palabras, los 66.969 pares de palabra y partición con 3.435 cambios al ensanchar, los 8.750 controles de interpolación, el telescopado, los tamaños y la reconstrucción. Esas pruebas finitas corroboran la implementación. Las garantías de probabilidad y los límites provienen de las demostraciones indicadas.
