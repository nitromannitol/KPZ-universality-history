# Revisión independiente de [384] · Condicionamiento y entradas singulares

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [384, §§1–5](384_condicionar_la_entrada_sin_regularidad_ni_cota_de_cardinalidad.md), SHA-256 63d193349438f232ed36f4477e6bf2ba5653c953fe7e2c321a47ef4f4668438f. Se justifican (1)–(8) a partir de [382, (1)] y [383, (1)–(2)] con sus uniformidades. No encuentro una implicación inválida ni una reparación necesaria. En particular se satisfacen las hipótesis de [378, (1)] en el rango de §5. La utilidad de esa última cota para listas crecientes depende además del factor exponencial que allí multiplica a $\Delta$.

## 1. Entradas deterministas, celdas y supremos

Se fija la ley ordinaria de los relojes y se compara con la lámina del paisaje. La dirección $0<c\le c_0<1$, la fase y la entrada son deterministas, con supremos exteriores a la distancia entre leyes. Para OSBD la lectura de $f$ en una celda de origen usa el supremo sobre su intersección **efectiva** con el conjunto activo. Un punto aislado sobre la frontera pertenece sólo a la celda indicada por el piso. Esos supremos son constantes deterministas, permitiendo $-\infty$ si no hay puntos. El resultado recortado es una lista finita medible en las celdas de salida. En el paisaje la clausura de la gráfica activa es compacta y el máximo sobre ella reproduce el supremo por continuidad. Se conserva así el dato si hay acumulación de espigas de distintas alturas o el máximo inicial no se alcanza. No se necesita una selección medible del origen.

El espacio continuo más las funciones constantes por las celdas de llegada es cerrado en la norma uniforme puntual, pues se suma un subespacio finito dimensional a uno cerrado. Es separable y permite comparar también las interpolaciones. La proyección al intervalo de niveles es contractiva en valores reales. Si no hay acceso al conjunto común de dos entradas, ambas acciones se proyectan al mismo valor inferior.

En [383] se puede fijar $m=2$, $L=2N$ y $\epsilon=1/16$ pues $2N\le\eta K^{1/3}$ para $K\ge\exp(N^{50})$ y $N$ grande. La forma determinista cuesta $O(N^2)$. El fallo de la cota $N^4$ del campo con piso cuesta $O_q(N^{-63q/16})$. Se agrega la falta de acceso de probabilidad $\le C e^{-d M^2 K}$ antes de usar el crudo. Para la referencia se usa la parábola. A tiempos fijos y distancia espacial $N^{-12}$ en cualquiera de los dos extremos, el módulo en media sobre el acierto está acotado por
$$
 C N^{1/16}K^{-5/16}+C N^{-89/16}+C N^{-11}.
$$
En efecto $B^{-15/16}=K^{-5/16}$, la parte espacial fluctúa como $(N^{-6})^{15/16}$ antes del factor de ventana, y la derivada de la forma es $O(N)$. Sólo se toman momentos del campo con piso o mayorantes en el acierto.

En todo destino hay un candidato de valor al menos $-N-N^4$ en ese acierto. El piso del dato auxiliar paga a lo sumo $-N^5+N^4$, y las partes de cono a distancia $\ge N^{-12}$ a lo sumo $N+N^4-N^8$. En las restantes se descarta la penalización y se cobra el módulo en el origen. Esto y $F\ge f$ dan (2), pagando $2N$ en el fallo. En la comparación de destinos se toma el mismo origen en ambos supremos y se usa el otro módulo. Las dos cotas son simultáneas dentro de la caja, sin sumar sobre el soporte de $f$.

## 2. Nivel integrado, desintegración y recorte en el exterior

En $\mu$ se puede sustituir $z$ por $w=z+\beta(t_0)$ a trayectoria fija. Para funciones no negativas Tonelli da la ley producto de Lebesgue en $w$ y la del proceso $\beta(t_0+\cdot)-\beta(t_0)$, browniano bilateral de varianza dos. En particular el antiguo cero no impone una condición de puente. Con $w_i=h(t_i)$ y los nodos equiespaciados, la medida de los niveles es
$$
 dw_0\prod_{i=1}^{m}
   (4\pi s)^{-1/2}\exp\big(-(w_i-w_{i-1})^2/(4s)\big)\,dw_i .
$$
Sobre la caja, $|w_i-w_{i-1}|\le2N^{-26}+N^{-28}$ y el exponente en módulo es $O(N^{-4})$. La densidad es al menos $c_1 N^{24}$ en cada paso. Integrar da $a\ge2N^{-26}(c_2N^{-2})^m$ con $m\le8N^{49}$, y la primera banda sola da el techo de (3). Se condiciona una medida de masa positiva y finita, aunque pueda ser muy pequeña.

Condicionalmente en los nodos, los residuos respecto de la interpolación son puentes independientes y los incrementos exteriores desde los dos extremos son brownianos independientes. Esto resulta de separar los incrementos en los intervalos disjuntos y quitar en cada uno la recta del incremento total. Los residuos gaussianos son independientes de esos totales. La restricción a la caja sólo altera la distribución de los niveles. El error determinista interior es $\le N^{-26}+N^{20}s$ y el precio de que algún puente supere $N^{-10}$ en módulo es $\le C N^{49}\exp(-c_3 N^{28})$ por $N^{-20}/s\ge N^{28}$.

Para $|x|\ge2N$ y $|y|\le N$ la separación en [361, (1)] es al menos $\omega |x|/2-2K^{-2/3}$. El tiempo regularizado es $\le2$ y el coeficiente de la parte lineal es al menos uno antes de las constantes fijas. Así se obtiene el descuento $d_1|x|$ con $d_1>0$ uniforme. En la referencia, [289, (2)] se aplica por [290, §3]. En los pares de cajas de índices $i,j$ se suman los momentos con peso $(1+|i|+|j|)^{-q/4}$, sumable para $q>8$. La parábola da el descuento. Los controles de los núcleos retienen sus leyes por independencia de la caja. Los dos extremos de $F$ valen $-N^5$. En el acierto exterior, tras dividir por $|x|$, las dos correcciones positivas cuestan a lo sumo $C N^{1/8}(|x|^{-1/4}+|x|^{-3/4})=o(1)$. Por ello toda opción exterior queda por debajo de $-N$, incluso si no se llega desde el interior. El fallo cuesta en primera norma $O_q(N^{1-q/8})$ y basta $q>40$. Se obtiene (4) directamente en la ley condicionada, sin penalizar los fallos por $a^{-1}$.

## 3. De rectángulos a perfiles

Para una sublista **no vacía** de salidas se expande el producto de diferencias de indicadores de semirrectas cerradas en los $m+1$ nodos de entrada. Se conservan el mismo nivel y el mismo perfil en todo el producto. En cada sumando las dos listas de [382, (1)] son finitas y no vacías. La inferior tiene un nivel por nodo y la superior sólo actúa en la sublista elegida. Los niveles de entrada están en módulo por debajo de $2N^5\le K^\zeta$. Los sumandos son masas finitas. Para la sublista vacía se usa directamente la probabilidad uno en ambas leyes condicionadas, evitando restar masas infinitas. El único precio de normalización de la diferencia es el de (5).

Tomando cortes interiores $r_1<\cdots<r_j$ de la cuantización, la primera banda se expresa por $V\le r_1$, las intermedias por $V\le r_i$ menos $V\le r_{i-1}$ en indicadores, y la última por el complemento de $V\le r_j$. Aquí $V$ es la altura cruda. Esto incluye $-\infty$ en la primera y es exacto incluso ante átomos en los cortes y en los bordes del recorte. No se presupone densidad de la salida ni independencia de sus coordenadas. El costo total sobre los átomos cuantizados queda acotado por
$$
 C(C N^4)^{p_0}2^{p_0+m+1} a^{-1}K^{-\zeta}
 \le C\exp\{C N^{49}\log N-\zeta N^{50}\},
 \qquad p_0\le C N^{13}.
$$
Para $\zeta>0$ fijo esto da (6) a todo orden. Acoplar por masa común cuesta en media a lo sumo $2N$ por la probabilidad de discrepancia. Es suficiente un acoplamiento de estas listas finitas.

Sea $T$ la interpolación lineal de los valores en la malla, sin cuantizar. Con $V=X_P(h)$ bajo la ley condicionada y $U=X_P(f)$ en el mismo núcleo,
$$
 \mathbb E\|V-TV\|_\infty
 \le 2\mathbb E\|V-U\|_\infty+\mathbb E\|U-TU\|_\infty
 \le C N^{-4}.
$$
Se usan (2), (4) y el módulo en el destino de §1 de este dictamen. El primer paso no exige continuidad de $V$. Cuantizar añade a lo sumo $N^{-3}$ en cada perfil. La desigualdad triangular entre las leyes da (1), sin tener que identificar la ley de un perfil completo dado un vector de probabilidad nula.

## 4. Traslado a los intercambios y a las espigas

Para $v\in[1/n,1]$ del enunciado de [377] el precio se conserva y la fase pasa a $\{\theta+Ks\}$ por [381, §5]. La entrada en las unidades de la losa es $f_v(x)=v^{-1/3}f(v^{2/3}x)$, con la misma convención de inactividad. La referencia admite el mismo cambio por escala. En dichas unidades,
$$
  4Lv^{-2/3}\le4n^{2/3+\epsilon/100},\qquad
  \|f_v\|_{\infty,\mathrm{activo}}\le n^{7/3},\qquad
  n^3 v^{-1/3}\le n^{10/3}.
$$
Son menores que $N=n^4$ para $n$ grande. También $\log(vK)\ge n^{201}-\log n\ge N^{50}$. Como $v^{1/3}N\ge n^3$, recortar primero a $[-N,N]$ en las nuevas unidades conserva exactamente el recorte final, incluso para $-\infty$. Volver al intervalo original, evaluar si hace falta y recortar son operaciones de constante a lo sumo uno. La distancia acotada Lipschitz queda dominada por el $W_1$ de (1), de donde (7).

Los datos pegados de [377, §3] son medibles en el exterior fijado y las elevaciones de §4 se eligen sólo desde el prefijo con las curvas iniciales. En esos usos son entradas continuas en $I$ con actividad fija. El mapa de entrada a salida recortada es contractivo en cada núcleo. Se pueden integrar las comparaciones de leyes para cada dato fijo, sin seleccionar acoplamientos conjuntamente en el dato. En particular se pueden comparar por separado los dos términos de la diferencia de medias de la elevación. El argumento no cubre una selección por la propia losa.

Para una espiga en $x$ la acción coincide con el valor puntual del núcleo aun en una frontera de celda. En radio $n$ el centro de [383] es $O(n^2)$ y la parte aleatoria con piso tiene norma $q$ de orden $O_q(n^{1/16})$. El costo de superar $n^4$ en módulo sobre el acceso es $O_q(n^{-63q/16})$. Se agrega el fallo de acceso y se usa que los tests de [378] valen cero en $-\infty$. La comparación recortada sólo difiere a costo de dos veces esas probabilidades. Así (8) es uniforme por par, sin unión en $k$.

Finalmente, con $\epsilon=1/12$ se tiene $u=n^{1/12000}$ y por [377, (2)]
$$
 \Delta\le C k^4(n^{-1/4}+n^{-11}+n^{-45/4})
           \le C' k^4 n^{-1/4}.
$$
Se conservan los tests dependientes de las curvas. Se pueden ordenar los pares por el primer extremo y usar derivas $i/(k+1)$, incluso si hay puntos repetidos. Para $k>n$ la cota es trivial. El factor $e^{CE}$ de [378, (1)] puede anular la utilidad de esta tasa si crecen $k$ o $D$. [384] afirma las hipótesis para aplicar esa fórmula y respeta esa limitación.

## 5. Insumos cotejados

Las huellas abreviadas son prefijos SHA-256. Tomé como entradas los resultados con dictámenes separados y comprobé sus alcances en esta implicación.

* [382, §1 y §6](382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) 94fe0cb3cc1559c9, [dictamen](revision_382.md) ff62b5efdcf83148. [383, (1)–(2) y §4](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) e0e5a99d5e110c98, [dictamen](revision_383.md) 47ddba094d8cb2b6. Las dos entradas son compatibles en el mismo horizonte reducido. Se emplean en pasos distintos y ninguna exige la comparación de [384].
* [289, (2)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) 9b4c417df89128ae, [290, §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) 4fbb368284592d60, [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77 y [381, §§1, 5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a, [dictamen](revision_381.md) f181b67373ce754b.
* [377, §§1–4 y 6](377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) 85384874a7160103, [dictamen](revision_377.md) 444b18cf3d202220. [378, §§1 y 4](378_cuspides_de_raiz_y_precio_logaritmico_de_fijar_los_origenes.md) d500083694d0279c, [dictamen](revision_378.md) b1949f049ffeaa4d.
