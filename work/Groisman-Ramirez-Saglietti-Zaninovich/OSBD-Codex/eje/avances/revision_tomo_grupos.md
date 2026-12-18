# Revisión independiente de la integración del tomo XIX

**15 de diciembre de 2026 UTC. Dictamen favorable sobre la edición corregida.** Verifiqué la [portada](portada_grupos.md) a528f69641d514f1, el [manuscrito](manuscrito_grupos.md) e27c860907a86e74, el [TeX](manuscrito_grupos.tex) 85406780366cd599, el [PDF](manuscrito_grupos.pdf) 6adcbf60d517b005 y el [integrador](tomos_eje.py) cbfa5bc1f6c90477. Los códigos abreviados son prefijos SHA-256. La nueva portada precisa el modelo, el alcance de la transferencia por [87], el sentido de la escala crítica y las sucesiones admitidas con apoyo aproximado. No queda objeción material a la integración.

## 1. Fuentes y alcance del control

| Capítulo y páginas | Fuente | Dictamen |
|---|---|---|
| [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md), 5–7 | 56116961474f6135 | [3bd5bef1e240516e](revision_367.md) |
| [368](368_dos_grupos_izquierdos_en_una_malla_comun.md), 8–10 | 6df5a29fb6ca161e | [6ae0be4a98f715a9](revision_368.md) |
| [369](369_tres_correcciones_hasta_orden_nueve_cuartos.md), 11–14 | 964e2af86621338f | [0cf1466212bdbc42](revision_369.md) |
| [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md), 15–17 | cf0dcf710ba14ce9 | [f890fe63e96f1cbf](revision_370.md) |
| [371](371_brecha_de_la_duplicacion_y_retorno_en_la_omision.md), 18–20 | 2471b4892a7121b6 | [0b2b7397077d6678](revision_371.md) |
| [372](372_el_soporte_en_el_costo_individual_de_visita.md), 21–23 | 0963c1ccd68ea2c2 | [3a576149a1a2449c](revision_372.md) |
| [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md), 24–28 | d98da779f5e9ea84 | [0b29dea214697110](revision_373.md) |
| [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md), 29–30 | 80959e04ce394865 | [3278fa506dbc9183](revision_374.md) |
| [375](375_tres_correcciones_hasta_orden_359_sobre_158.md), 31–35 | 78cb60f0ec2ad04e | [13a0522d3cda7dee](revision_375.md) |

Cada original coincide en su huella completa con el texto sometido a revisión favorable. Este dictamen coteja la integración de las pruebas, sus interfaces y las conclusiones anunciadas, apoyándose para los lemas en sus revisiones individuales. En particular se conservan el cargo y el tope comunes en [367], la lectura de la rama futura con umbral $R-1$ si $R>1$ en [372] y la justificación final de grado fijo en [375].

## 2. Alcances y paso entre capítulos

La ley es la ordinaria de relojes de Poisson independientes de tasa uno. La forma de [56] y la pérdida frente al libre satisfacen $g=\ell+2\sqrt\ell-v$. De [161] y [265] se recupera $c_{\rm fis}=c_{\rm ind}-J_*>0$, con signo positivo en $v$ y negativo en $g$. En los dos balances el control conjunto de $|g-g_3|+|T(\ell,U)|$ vale para toda pérdida $\epsilon>0$ fija y uniformemente en los intervalos **deterministas** de [265, (1)]. La identidad [265, (2)] permite controlar cada $T$ incluso si se calibró el árbol en un único intervalo central. No se estima el máximo sobre intervalos elegidos tras la observación. El cálculo de [303] para la pareja deja indeterminado el coeficiente logarítmico total a orden cinco medios.

**Primer balance.** [367] controla la existencia de un cambio en alguno de los nodos seleccionados de las particiones prefijadas. Los parámetros y los intervalos de filas son deterministas. El control de amplitud abarca el corredor. La mejora de [368, (1)] se aplica al módulo de la media de la diferencia de interacciones. En la suma simple $b_0/b$ afecta a los dos términos, mientras $P_R=\min(1,q_H(R/H)^{1/3})$ acompaña sólo a $H^{-2/3}$. Se siguen pagando el orden cuadrático, los errores de malla y la duración. En [369] las filas de la tabla llegan al extremo $5/4$ por continuidad. La potencia del resto $T_d^n$ requiere el corte efectivo $x\le5/4-3\alpha$ y el orden $n\ge2/\alpha$ elegido antes de las pérdidas. Ambos figuran en la edición.

**Parejas y retorno.** En [370] se admite $S$ determinista incluso entre las dos filas, con $H\le\ell^{3/2-\zeta}$ y márgenes fijos. Se conserva $Z_r$ con signo positivo en $\delta(A,J)$, y se resta la suma de las vecinas al combinar los costos individuales. Fuera de las vecinas la primera media absoluta paga $h^{-1/3}$. El factor de brecha de [371] se usa en [372] con el test medible en los dos exteriores, $P=\Pr(Y\ne0)$ y una lista de radios fijada de antemano. Se conserva también el término $\min(1,\ell^{1/4}/r)$ junto a $P^{3/4}$. La edición mantiene el alcance separado de la lectura de duración.

**Segundo balance.** En [373] la ganancia $b_0/b$ para $R\ge\ell$ alcanza cada orden fijo del desarrollo y los tres errores de malla. El costo de la duración queda intacto. En [374] el cargo es común dentro de cada diferencia y puede cambiar entre etapas. El paso a los extremos en $Y$ conserva ambas contribuciones de [374, (3)]. Como precisa el §4 del dictamen sobre [374], se aplica la prueba de [350, §3] con los parámetros actuales. La fórmula allí impresa para $n=12$ sola no daría el resto de orden $64$. [369, §3] y [375, §3] especifican las entradas [156], [340], [346], [348] y [349] que permiten el cambio.

Reejecuté [balance_369.py](balance_369.py) 4b95fd1bfe0c6bed y [balance_375.py](balance_375.py) 3aa3b34a4d91c1bf. Los 16 y 21 máximos tabulados reproducen los resultados al agrupar las ramas correspondientes. Para $\Gamma=104/237$ resulta $q=11/6+\Gamma=359/158$. El término de etapas con $H^{-2/3}$ cambia de pendiente de $1/12$ a $-47/60$ en $x=3\Gamma/13=8/79$, con valor $79\Gamma/52-2/3=0$. La precisión de portada sobre el balance continuo es pertinente. Las alturas efectivas son diádicas y no se exige una igualdad exacta entre una de ellas y $\ell^{1+8/79}$.

## 3. Transferencia de los centros y alcance de la universalidad

En [75, (1)] con [63, (1)] el desplazamiento de umbral es $k^{2/3}(g-g_3)/\sqrt\ell$. Se conservan el divisor $\sqrt\ell\,k^{1/3}$ y los perfiles medibles entre semilla y plano. La aproximación de pendiente $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ usa [115, (2)] con error $O_\epsilon(\ell^{-5/2+\epsilon})$. En particular no se deriva un resto de la forma.

Para perfiles, visitas y cortes físicos, por [260, §3] y los centros de [326, (2)–(4)], los coeficientes respectivos de los dos errores son
$$
 (K(t-s),\widehat w(y-x)),\qquad
 (j-i,w_K(y-x)),\qquad
 (j-i,T(t-s)-\ell(j-i)).
$$
En la última carta deben usarse los avances efectivos. Sobre el compacto los pares son de órdenes $O(K)$ y $O(\ell K^{2/3})$, aun con las perturbaciones de índices de [326]. Tras dividir se obtiene $O_\epsilon(K^{2/3}\ell^{-q-1/2+\epsilon}+K^{1/3}\ell^{-2+\epsilon})$. Los dos valores de $q+1/2$ son $11/4$ y $219/79$. El término de la pendiente admite $\nu<6$, mientras que para el valor se pide $\nu<33/8$ y $\nu<657/158$, respectivamente. Para grados menores que uno basta aplicar las entradas de grado uno. Con $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ el grado es $a/(1-a)+o(1)$, de donde resultan $0<a<33/41$ y $0<a<657/815$. Las dos fronteras con el centro explícito quedan abiertas.

La portada actual hace explícito el uso de [87, (1)] para ambos balances, suficiente en estos grados. El último párrafo de [375] cubre también [369]. En particular las consultas con $D_K=o(s_K)$ y $E_K=o(W)$ se hacen en un compacto ampliado y las visitas con puntas alteradas se encierran entre consultas cerradas. Con $s'=i/K$ y $X=(Ts+\delta-\ell i)/w_K$ se obtiene exactamente el tiempo físico elegido y $X=-x+o(1)$. El otro extremo da la misma reflexión. El error adicional $O(D_K+1)$ en el centro es despreciable. Se mantiene la convergencia uniforme en probabilidad sobre compactos de $s<t$ en un mismo acoplamiento, sin extender automáticamente la tasa de [87] a las libertades mayores de [326].

La remisión general del cierre de [369] al centro exacto para todas las sucesiones queda separada de los dos balances. En la línea de grado arbitrario la reserva sobre [290, §4] ha sido levantada por [376](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) 89ecd94953beeeac y su [dictamen](revision_376.md) 74b4ca0223cc15f0. Esa sustitución es externa a los capítulos del tomo XIX.

## 4. Transcripción y navegación

Ejecuté el control del integrador para grupos con las opciones de verificación y PDF. Contrasté por separado el contenido entre anclas con los originales. Al descontar fechas y niveles de encabezado sólo se reformulan dos citas y se desplaza la etiqueta de [370, (3)] fuera de la alineación. Comprobé los referentes de las dos citas, las propiedades 1–2 de [152, §2] y el punto 1 de [248, §3]. Las 107 fórmulas separadas y las 1200 en línea coinciden en orden entre Markdown y TeX. Recuperé del PDF las 35 etiquetas del margen derecho y cotejé con el original la última columna de ambas tablas en las páginas 13 y 34. No hay pérdidas de signos o denominadores.

Inspeccioné las 35 páginas del PDF. Las tres partes y los nueve capítulos concuerdan con el índice de la página 4. Los 22 marcadores conducen a las páginas correspondientes. Verifiqué las 543 anotaciones, sus rectángulos y destinos, incluidas la navegación de portada y las cabeceras y pies. Las 379 referencias numéricas de la prosa se leen en 392 rectángulos por las 13 citas partidas en dos renglones. En cada una ambas mitades apuntan al mismo destino. Los 379 textos y destinos concuerdan con TeX. Las 79 referencias internas llevan al capítulo del propio tomo. Las 300 restantes llevan a la ficha del tomo que contiene el capítulo citado, verificado por las anclas de los otros manuscritos. Las 18 fichas conservan título, subtítulo y ubicación. No encontré cortes de fórmulas, enlaces sin resolver ni objeciones pendientes de la primera portada.
