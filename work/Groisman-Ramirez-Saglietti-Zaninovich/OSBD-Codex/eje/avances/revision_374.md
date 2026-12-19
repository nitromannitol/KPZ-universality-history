# Revisión adversarial independiente de [374] · Retiro de visitas por etapas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md), SHA-256 80959e04ce394865a9c86c749cafb5e63a8a75b0b60acbb2aa64e3e096267f20. Se justifican la ampliación de [368, (1)], la telescopía (2) y el máximo (3). El extremo inferior controla todas las potencias restantes, incluidas las de duración. La excepción que se debe valorar en el extremo superior es el término con $Q_H H^{-2/3}$ de la suma simple del problema alejado. En §4 preciso la lectura de la referencia a [350] para orden arbitrario.

## 1. Versiones y cuantificadores

Cotejé [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) 56116961474f6135, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) 6df5a29fb6ca161e, [350](350_tres_correcciones_hasta_orden_227_sobre_102.md) 8d4c35545cb0d157 y los dictámenes de [367](revision_367.md) 3bd5bef1e240516e y [368](revision_368.md) 6ae0be4a98f715a9. Los identificadores abreviados son prefijos SHA-256. Para verificar las extensiones usé en particular las siguientes versiones.

* Para los presupuestos y el recambio de banda, [08](08_geometria_minima.md) e290b22afb1755c4, [113](113_colas_de_charlier_por_el_semigrupo.md) 46a233703d175e83, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de, [138](138_margenes_mas_alla_de_tres_medios.md) b12ddea5a2ca3d20 y [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) a312217bfff95b6e.
* Para la interacción, las dos caras y la expansión, [117](117_diferencias_mixtas_con_exigencias_previas.md) ae6c38970910ce94, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) 1f0dcbbaa32d79ce, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf, [156](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231 y [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) 3ece84130f911ad8.
* Para la invariancia, el soporte y la duración, [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) 05a27d2dd2465782, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) b0cc7475faa841da, [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) 3ff07266e9b43b22 y [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) 1dc9de85547a5066.

La raíz de [367] tiene $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno, tiempo $M\lambda$, con $\lambda/\ell$ en compacto de $(0,\infty)$. Basta una ventana de grado fijo mayor que 121. Se heredan los márgenes macroscópicos, la regla de ambos lados de las marcas, los últimos cruces y el convenio de cero conjunto en inviabilidad. Los grupos, la frontera y los parámetros de cada aplicación son deterministas. La uniformidad permite elegir los nodos y los cortes interiores con los relojes según las reglas indicadas. La conclusión es para el módulo de la media en la ley ordinaria. En efecto
$$
 \delta(A,J)-\delta(A^-,J)
 =D_A-D_{A^-}+D_{A^-\cup J}-D_{A\cup J}
 =\delta(A\setminus A^-,J\mid A^-).
$$
La barra significa exigir las visitas del conjunto previo. No se cambia la ley de muestreo. No se concluye una cota para la media del módulo ni para grupos elegidos tras mirar las marcas.

## 2. Ampliación de [367]

**Para $\ell^{4/5}\le H\le\ell$.** En [138, (1)] se puede fijar $\zeta=1/2$. La cota se aplica a cualquier intervalo en una caja comparable, incluso en una cara de la raíz de altura mucho mayor. Para cada nodo del corredor $x_j/f=\lambda(1+O(KM^{-1/3}))$, con $K$ polilogarítmico. En el prefijo hasta su propio extremo,
$$
 C(x_j)-C^-(x_j)\le C' q_H+C_\nu\ell^\nu(1+\sqrt{q_H})
             \le b_*=\lfloor\ell^{1/10}\rfloor
$$
si $\nu<1/100$ y $\ell$ es suficientemente grande. Esta desigualdad no depende de la selección. En [08, (2)] con $h\ge\ell^{1/30}$ se tiene $b_*/s_h\le\ell^{1/10-1/2-1/90}$ y $h^{-1/3}\sqrt{\Lambda+b_*/s_h}=o(1)$. En los tramos usados, sustituir la pendiente por $\lambda$ cuesta a lo sumo $K w_h(h/M)^{1/3}$. En particular el tramo de $R$ filas tiene pendiente comparable. Al imponer todas sus visitas entre los cortes originales el costo frente al libre de ese tramo es $\le\ell^\xi$ por [138, (1)] con pérdida menor que $\xi$, ya que $R/\ell\le1$. Esto acota también el costo frente al tramo que se sustituye.

Si hay desigualdad estricta en el nodo, cualquier óptimo con $A^-$ omite alguna nueva fila. Fijado su corte tras $l_0=\max A^-$, se puede elegir el sufijo canónico libre entre ese corte y el nodo. Una banda de $9r$ filas con $r=\lfloor\min(i-l_0,f-i)/20\rfloor$ si $i-l_0>\ell^{1/20}$ queda en ese sufijo y hereda su regla. Se tiene $r\ge\ell^{1/30}$ para $\ell$ grande. En la zona restante se toma $r=\lfloor R/40\rfloor$. Del lado derecho $f-i\ge m+R-\ell^{1/20}$ y del izquierdo sobra margen macroscópico. Aunque la banda toque $A^-$, el déficit local libre es $\le b_*$ por sustitución frente al libre de todo el prefijo. Para esta comparación no hace falta conservar las visitas.

En el extremo fijo del prefijo se usó $b_*$. En la raíz reducida de [152, §2], con $p_0=\max J-f+m\asymp H$, la selección y $b_*=o(s_H)$ permiten completar hasta déficit $K s_H$. Los dos presupuestos tienen funciones distintas. Al cambiar la banda, tanto para la testigo previa como para un óptimo nuevo, la duración está en $9r\lambda+[-K w_r,K w_r]$. Por [113, §1] el cambio de libre a cortes fijos cuesta $\le K s_r$ en ambos sentidos. La testigo reoptimizada mantiene los cortes con déficit $\le K' s_H$ en la copia, aunque pierda la omisión.

En [119, (3)] cabe el ancho $w_H\ell^\rho\le w_{M-p_0}$ y su raíz cuadrada domina $K' s_H$. Para $\rho>0$ pequeño la lista tiene $\le\ell^\rho$ celdas salvo fallo de potencia arbitraria. Subdivisión y duración dan $\le C K\ell^{2\rho}(H/r)^{2/3}$ pares de celdas de ancho $\le w_r$. La lista recortada usa sólo la caja nueva. Retiradas las regularidades conjuntas, se ensaya la banda anterior independiente de la lista. Se puede aplicar [08, (6)] o [341, (2)] según el caso, porque el segundo admite $b_*\le\ell^{1/4}$ y ambos permiten extremos variables en ese par. No se une sobre el número de nodos.

Se suman dos progresiones de distancias con potencia $-2/3$, cada una de suma $\le C R^{1/3}$. Para las filas próximas a $l_0$ el cociente respecto de la cuenta principal es
$$
 C\ell^{1/20}(1+b_*)^4/R\le C\ell^{1/20+4/10-3/5}=C\ell^{-3/20}.
$$
Con pérdidas arbitrariamente pequeñas resulta $\ell^{-1}H^{2/3}R^{1/3}=q_H(R/H)^{1/3}$.

**Para $\ell<H\le\ell^{13/10}$.** Hasta $\ell^{23/20}$ se aplican literalmente [367, (1)–(2)] por $R\ge\ell^{18/25}$. Por encima de ese umbral el factor de soporte previo al mínimo es $(H^2R)^{1/3}/\ell\ge\ell^{1/150}$, así que basta uno. Para la amplitud, [138, (1)] da $Cq_H+C_\nu\ell^\nu(1+\sqrt{q_H})\le\ell^{1/3}$ pues $q_H\le\ell^{3/10}$ y se puede tomar $\nu<1/100$. Ahora $s_R\ge\ell^{1/2+6/25}$ y [08, (2)] da el control de duración en ese tramo. Se repite la imposición entre cortes a precio $\le\ell^\xi$. Aquí no se intenta aplicar [341] con presupuesto $\ell^{1/3}$.

## 3. Conservación de [368, (1)]

Se tiene $H\le\ell^{13/10}<\ell^{3/2}$, $H/M$ pierde potencia, $m\le\min(H/4,\ell^{6/5})$ y $m^3/H\ge\ell^{9/5-13/10}=\ell^{1/2}$. Las distancias a los extremos más lejanos son comparables a $H$ en ambos sentidos. Esto da [152, §1], [336, §1] y el margen extra de [348, §5] cuando $H\le\ell$. En particular $d,e\ge\sqrt\lambda\,\ell^{\eta'}$ disminuyendo $\eta$ si hace falta. En la zona ampliada superior conviene retener la hipótesis explícita $T_d\le1$ de [374]. El cálculo que daba esa condición automáticamente en el rango anterior de [367] no cubre todo el nuevo rango.

Los cargos son cero hasta $\ell$. Después, para los dos desplazamientos se redondea $|A^-|v_2(\lambda)$. El error de usarlo también para $A$ es $O(1+R/\ell)=O(1)$. Los cargos caben hasta $B-b$. En las caras del corte y en las fronteras de entrada $f\pm m$, el cambio de centro por la pendiente cuesta $\le K q_H M^{-1/3}$ y queda holgura por [138, (1)] con pérdida menor que $\xi$. Esto incluye el caso en que un intervalo termina justo en la frontera de entrada.

En la suma simple el uso común de cargos, topes, malla y selección permite cancelar el peso original donde los dos perfiles coinciden. Para su cota de amplitud se prolonga $[g^+-g^-]_{b_0}$ a todo el corredor. En los nodos de la regularidad el recorte no actúa. La constancia en todos los cortes de las fibras buenas y en los intervalos de brecha mayor que $B$ sigue de [124] a tope $B$ para ambos desplazamientos. En las duplicaciones de paso de [338] la condición $B\le d\ell^{-\eta}$ sigue siendo suficiente, incluso si $B>2b_0$. El resto cuadrático de [338, (3)] cuesta $K b^2/d^2$ por nodo. Al sumar sobre $\le C_\alpha\ell^\alpha w_H/d^2$ nodos da a pérdidas menores $T_d^2$. [346, (6)] con amplitud $b_0$ da además $(b_0/b)T_d(d/s_m)$. La información de soporte de §2 se conserva al dividir el peso original recortado por el tope determinista. Así [348, (1)] usa sólo los relojes hasta $f$ y desde $\max J+m+1$. El factor $P_R$ acompaña únicamente a $H^{-2/3}$ y $P_R\le Q_H$.

Para los órdenes $j\ge2$ basta $T_d^j\le T_d^2$ y el soporte de [348, §5] cuando $H\le\ell$, o la unidad después. Los errores de cambio de malla de [136] y [130, §6] conservan el precio de [156] por separado. En la duración en orden uno se vuelve a la suma original antes de seleccionar, con las listas propias de [336] y [349] y el último cruce original, primero al reflejar. En los órdenes superiores [156, (7)] da $W_H T_d$ como cota conjunta a constante dependiente de $n$. No se introduce ganancia de soporte en esta lectura. Queda la fórmula de [368, (1)] en el rango ampliado.

## 4. Fronteras, orden y parámetros de la telescopía

De [129, (3)] se toma la identidad algebraica y se consideran sus tres interacciones fuera de la esquina. Con $U=\ell^{1+Y_*}/16$, $R_{N-1}\in(U/2,U]$ y $\sum_{k<j}R_k=R_j-l$, los huecos efectivos son $R_j$ o $R_j+l$ antes de retirar y $2R_j$ o $2R_j+l$ después. La frontera al medio del hueco previo deja al menos $\lfloor R_j/4\rfloor$ a ambos lados en los dos problemas del sumando. En el problema final sirve $m_*=\lfloor R_{N-1}/4\rfloor$. Se retiran $2R_{N-1}-l=o(H)$ filas, pues $Y_*<x$ con margen. Las longitudes siguen en $[H/4,H]$ y se conservan las distancias $O(H)$ a los extremos. El margen $Y_*<0$ da el tope $\ell$ para $R_j$. Las desigualdades estrictas en $y$ absorben tanto las partes enteras como los factores $1/16$ y $1/4$ en los límites inferiores de $R_j,m_j,m_*$. En particular si $x>0$ se satisface el nuevo requisito de $R_j\ge\ell^{18/25}$. La telescopía opera sobre costos verdaderos antes de toda sustitución. Se exige un cargo común en cada diferencia y se puede cambiar de cargo y de frontera entre sumandos.

Con $x=2p+u$ y $Y$ en el intervalo indicado, las pendientes en $Y$ de $\sigma,a,D,z$ son $1/3,-1/12,5/12,-5/6$. Basta comprobar $\Delta\ge0$ en $Y_*$ y las dos desigualdades estrictas de [374, §2] en $y$ con sus márgenes. En efecto
$$
 b\asymp\ell^{p+\xi},\qquad B\le C\ell^{\max(2p,p+\xi)},\qquad
 d\asymp\ell^{D-\theta},\qquad e\asymp\ell^{\sigma-1/10},\qquad
 T_d\le C\ell^{z+2\theta+\xi}.
$$
Se eligen $\theta,\xi>0$ suficientemente pequeños y luego un $\eta>0$ común menor que las holguras restantes y que $\min(\theta,1/10)$. Incluso si $\Delta(Y_*)=0$, el posible exceso de $Y_j$ de orden $1/\log\ell$ sólo introduce una constante que absorbe el factor $\ell^{-\theta}$. Equivalentemente se pueden truncar los exponentes de los últimos niveles en $Y_*$ conservando $m_j\asymp\ell^{1+Y_j}$.

**Precisión de lectura.** [350, (3)] se imprime para $n=12$ y los pasos particulares de aquella nota. Para el problema alejado se usa su argumento de §3 con el orden fijo $n\ge2$ y los pasos actuales. [156, (1)–(7)] permite ese orden y [348, (7)] lo conserva cuando $H\le\ell$. Por encima de $\ell$ se usa [346, (6)] en la suma simple y $T_d^j\le T_d^2$ en las restantes, tal como en [368, §4]. [349, (1)] aplica en toda la zona actual con el margen verificado en §3. Así el resto es $L_H T_d^n$ y se usa la duración de [350, (4)] en todo el intervalo. No se trasladan los máximos numéricos de [350, §4] calculados con otra dependencia de $y$ y $\Gamma$.

## 5. Comprobación de cada potencia

Divido por $P_H=q_H\ell^{-5/6-\Gamma}$ y omito pérdidas. La potencia de $L_H/P_H$ es $2p+2u-\sigma-x+5/6+\Gamma=\Delta$. En la suma simple del problema alejado, el término con $Q_H H^{-2/3}$ tiene potencia
$$
 I(Y)=z-a+5/6+\Gamma+u-2(1+x)/3.
$$
La pendiente es $-5/6+1/12=-3/4$, por lo que su valor final es $I(y)-3(Y_*-y)/4$. En la diferencia, $b_0/b$ resta $p$, se quita $u$ y se inserta $\min(0,(2x+Y)/3)$ por (1). La pendiente es $-5/12$ antes de saturar y $-3/4$ después. La función es continua en la transición. El máximo de estos dos precios conjuntos es precisamente [374, (3)].

Para las demás contribuciones la tabla indica la pendiente de su potencia relativa. Omito los factores independientes de $Y$ y en el primer renglón debilito $b_0/b$ a uno. Uso $\operatorname{exp}_\ell T'_e=5/6+x/3-2\sigma+1/5$ para la potencia del paso recíproco.

| Factor que se estima | Pendiente en $Y$ |
|---|---:|
| $T_d(d/s_m)$ con $1/s_H$ | $-3/4$ |
| $T_d^2$ con cualquiera de los dos costos | $-5/3$ |
| $L_H(d/s_m)^4$ | $0$ |
| $L_H b/d$ | $-3/4$ |
| $L_H T_d^n$ | $-1/3-5n/6$ |
| $W_H T_d$ | $-5/6$ |
| $(b/s_m)(d/s_m)^4$ | $0$ |
| $(b/s_m)(e/s_m)^4$ | $-1/3$ |
| $(b/s_m)T_d$ | $-7/6$ |
| $(b/s_m)T'_e$ | $-1$ |
| $T'_e q_H(H^{-2/3}+1/s_H)$ | $-2/3$ |
| $q_H H^{-1/3}/s_H$ | $0$ |

Por tanto $Y=y$ da una cota para todos estos renglones, también en el problema alejado. Para $n$ fijo las perturbaciones en las potencias son $O_n(\theta+\xi)$ más pérdidas arbitrarias. Se fijan menores que la tolerancia requerida antes de sumar las $O(\log\ell)$ etapas. La afirmación se limita al balance de las interacciones fuera de la esquina. La monotonía por sí sola no afirma que todos los exponentes relativos sean no positivos para cualquier elección de los parámetros.
