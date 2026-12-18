# Control de cuatro adendas

**Dictamen favorable.** 2026-12-15 05:09:00 -0300, Santiago. Revisé las versiones identificadas por sus primeros doce caracteres SHA-256. Quedan comprobadas la cota de intensidad con varias fechas, su refuerzo cúbico, la elección de la escala auxiliar de transporte y la posibilidad de posponer (749) para omitir (748). Para la tercera mejora propongo además prescindir de (941) si sólo se busca la tasa final sin logaritmo. Para la cuarta explicito dónde hay que conservar el carácter absoluto de los errores.

* [120.md, adenda (A)–(B)](120.md), `7761d152c68d`. Es una **autorrevisión** de mi propia propuesta. Tiene también dictamen ajeno en [control_densidad](control_densidad.md) §§1–4.
* [control_densidad.md, adenda (C)](control_densidad.md), `a116d200226c`. Revisión de la mejora cúbica sobre esa base.
* [129.md, adenda (B129.1)–(B129.2)](129.md), `3fa31c4216ba`. Revisión de la mejora de tasa por cambio de escala.
* [tercera_auditoria_anillos.md, última adenda](tercera_auditoria_anillos.md), `5220795124e9`. Revisión de la supresión del retroceso para la entrada híbrida.

Las tres últimas adendas son de otros investigadores. Intervine en varios insumos anteriores sobre inserción, ramas y comparación de masas. Tomo los resultados numerados ya disponibles como insumos con el orden expresado a continuación. BD clásico de tasa unitaria en la recta, con los mismos relojes en los retornos, dirección $c=v'(q)$ y precio en un compacto interior. Se trata de muestreo ordinario, salvo las medidas con arista y fecha de la última sección. Ninguna de las uniformidades permite seleccionar el precio en función de los mismos relojes.

## 1. Intensidad de posiciones en varias fechas

Uso [001 v2 §1](../avances/001_insercion.md), [091 v1 §§1–4](../avances/091_tramos.md), [092 v1 §3](../avances/092_ramas.md), [109 v1 §2](../avances/109_exponentes.md), [111 v1 §§1–5](../avances/111_cortes.md), [119 v1 §§1–5](../avances/119_acoplamiento.md) y [120 v1 §§1–5](../avances/120_red.md). Las cotas en el discreto usan $B=\sigma_T(q)$, $R=B^2\asymp T^{2/3}$ y las del límite el ancho $L_T\asymp R$. En particular no hay cambio del factor de densidad salvo una constante uniforme.

Las fechas $u_1<\cdots<u_m$ son deterministas y estrictamente interiores a todos los intervalos de un compacto determinista de parejas. Conviene empezar por una caja ligeramente ampliada cuyo último comienzo es anterior a $u_1$ y cuyo primer final es posterior a $u_m$. Elegir $5dT$ de margen asegura que la primera ventana de prueba comience **después** del más tardío de los comienzos trasladados y la última termine **antes** del más temprano de los finales trasladados, permitiendo igualdad en bordes. Los tres intervalos de prueba se forman con las barras mientras que la copia Poisson cubre el bloque original completo con la ampliación derecha $dT$. También vale para $m=1$ con los dos extremos variables en la misma copia. Esto permite aplicar el argumento de inserción (811) sin contar sobre posibles elecciones continuas de las dos fechas.

A traslaciones deterministas, cada reunión de los bloques tiene la ley original. Los intervalos en imágenes que se solapan en tiempo físico están en copias diferentes. En el corte entre bloques se deshace cada traslación antes de empalmar. Los dos tramos físicos de la ruta original tienen así un extremo común en la coordenada transversal y la suma de sus diámetros domina el del camino global.
 El cambio de eje en cada copia es una constante y conserva el premio corregido de la lista. Para la referencia, a la fecha de su propia inserción se exige en cada copia un sitio cercano al eje pero distinto del sitio insertado. La lista que llega a ese sitio no puede usar la marca, pues quedaría en el destino de la marca en su cara posterior y no hay marcas simultáneas. La que parte de allí usa el futuro estricto. Así se conservan todas las conexiones simultáneas de piso al retirar las marcas. Ningún otro sitio de una ruta óptima debe evitarse.

En el fondo la ruta que atestigua $z_i$ gana una unidad por permanencia al insertar en el bloque $i$. Toda óptima entre las **puntas antiguas de esa restricción** en la imagen utiliza entonces la marca, aunque esa nueva ruta no tenga que prolongarse a una óptima global. La inferior entre esas puntas se restringe a una inferior en el intervalo de prueba por consistencia. La cota (655), primero en el fondo con la referencia anterior y luego en la imagen, da la variable $W$ de (813) sin costo de selección, pues la potencia de posición en el techo es sublineal. En el primer uso se suma el descuento en diámetros por bloques. En el segundo se descuenta también el techo del prefijo y del sufijo para tener el piso en todo subtramo.

Se puede contar directamente sobre puntas en las dos fechas **fijas** de los extremos del intervalo de prueba. Aunque esta familia ampliada no es literalmente la familia de (813) para un corrimiento común de ambas fechas, la prueba de (814) se aplica entera. Al restringir $W\le k^{1/4}$, las ventanas laterales admiten (664) con $\lceil\sqrt k\rceil$ pasos para $k\le T^{3/2}$, pues los costos de ancho y pérdida en las unidades de un paso son $O(k^{1/4+\Theta})=o(k)$ y $O(k^{1/4+\Theta/2})=o(\sqrt k)$, respectivamente.
 Para $k>T^{3/2}$ no caben $k$ filas distintas en un corte a ese radio. Se quita la condición sobre $W$ con sus momentos sin condicionar en las copias. El argumento de dos encuentros y cadenas de [111] §4 acota todas las restricciones inferiores distintas en el centro. Allí una ruta óptima cobra cuando se queda ante una marca propia. El largo factorial sobre filas finales permite acotar las marcas contadas por una variable $M_i$ con cada norma $\le C T$. El hecho de que $W$ pueda depender de las otras copias no impide aplicar Hölder.

Cada par de parámetros de inserción identifica la marca de su copia inyectivamente con jacobiano de tiempo uno y traslación entera de sitio. Por Mecke la masa integrada del suceso de la pregunta es $\Lambda^m$ veces la probabilidad a estimar, $\Lambda=dT(1+\lfloor R\rfloor)$. En la primera esperanza de (815) se pagan $T^m$ y una cola de cualquier potencia por $d_z\le W$. En la segunda se pueden usar los momentos Poisson de las bandas de tamaño $\Lambda$ y Cauchy con el error de acceso. A filas mayores que una constante por $T$ se usa el cono factorial tras prolongar por espera hasta el final posible. Esto justifica (B). Todas las elecciones de rutas y ventanas en el fondo se pueden medir por agotamiento de conos como en [120] §1, agregando las fechas fijas de los cortes a la partición por marcas.

En el límite, para cada fecha hay sólo finitas posiciones distintas por (885) aplicado en un intervalo interior que la contenga. La cantidad en un abierto se mide exigiendo $k$ posiciones separadas entre sí, con distancia al complemento al menos $1/j$ y con parejas de puntas a distancia $<1/n$ del compacto para todos los $n$ grandes, en la lista racional de [120] §5. La equivalencia usa compacidad, continuidad y aproximación racional. Los productos de masas tienen momentos por Hölder.
 Por (884) se elige una aproximante por posición distinta, no una única aproximante para distintos requisitos que pudiera no satisfacer. Las posiciones distintas siguen siéndolo eventualmente a la misma fecha y se usa la caja ampliada. Fatou con test continuo compacto no negativo y las sumas de Riemann dan (A). Esto incluye elecciones de posiciones mediante caminos diferentes en cada fecha, pero no varias coordenadas de una misma fecha.

## 2. Envolvente cúbica

Además de lo anterior uso [124 v1 §§1–5](../avances/124_ventanas.md), en particular (907)–(908). La tesis (C) consiste en conservar el factor $R^{-m}$ simultáneamente con $\exp[-b\min(d_z^3,d_z R)]$. Cruzar por Cauchy una probabilidad de pertenencia en el fondo con una cola ordinaria de diámetro solo daría $R^{-m/2}$. Es esencial que el nuevo suceso se imponga **en la imagen**.

Con $d_z$ acotado basta (B). Para $d_z>C_2T/R$ se exige una lista de longitud $\gtrsim d_zR$ hacia alguna de $O(T)$ filas posibles en el extremo de la caja, por la misma prolongación anterior. Toma $C_2$ fijo grande, y el decaimiento exponencial permite pagar además $R^{-m}$. Si $C_3\le d_z\le C_2 T/R$, descartar rutas de diámetro en unidades $R$ mayor que $C_4 T/R$ por el cono original cuesta $Ce^{-cT}$. Se absorbe pues $d_z^3\le C T$ y $R$ es polinómico. Esta retirada se hace antes de Mecke. En la imagen se toma $G$ de [111] §3 como acceso simultáneo en la ventana fija. Por (908) al mayor nivel admisible en cada copia, el fallo es de orden $Ce^{-cT}$ y Cauchy con los contadores de las bandas absorbe igualmente la segunda esperanza de (815) tras la división por $\Lambda^m$.


En la banda restante la trayectoria testigo de la coordenada más alejada tiene diámetro $D\ge d_z-A\ge d_z/2$. En la diádica $u\le D\le2u$, aplicar (907) a todas las restricciones de bloques es lícito cubriendo el radio $(A+2+2u)R$ por $O(1+u)$ ventanas con radio fijo en las unidades propias de cada copia. Para el piso de las conexiones que resisten el borrado basta (908) en radio fijo. Cada duración de copia es comparable a $T$, con constantes según la caja y las fechas. Los niveles $M=\alpha u^3$ se mantienen bajo el máximo admisible eligiendo $\alpha$ pequeño según $C_4$ y los márgenes de duración, dado $R\asymp T^{2/3}$. Las constantes de las ventanas no dependen de ese nivel. Se disminuye aún más $\alpha$ para que los techos de las restricciones originales, válidas también en las copias con marca, y las referencias del piso después del borrado impliquen
$$
 -C M^{2/3}\le Z/B\le C M^{2/3}-\kappa M^{1/3}D,\qquad
                  D\le C'\alpha^{1/3}u<u .
$$
Al final se toma $C_3$ para garantizar $M\ge1$ en la primera diádica. La contradicción fuerza el fallo de alguna de esas pruebas simultáneas de imagen. La unión de sus fallos tiene probabilidad $\le C e^{-d d_z^3}$ y no exige conocer qué marcas se insertaron. En el primer sumando de (815) se conserva por tanto su indicador y se paga por Cauchy contra $\prod_i M_i$, con segunda norma $O(T^m)$ por (814) y Hölder. Dividiendo por $\Lambda^m$ resulta (C). El paso al límite conserva el exponente cúbico localmente en las sumas de Riemann porque $R$ diverge y las razones de unidades son acotadas en ambos sentidos. Se obtiene una cota casi por todas partes, sin afirmar continuidad de la densidad.

## 3. La escala auxiliar en la tasa de transporte

Uso [085 v1 §§4,6](../avances/085_exterior.md) con [086 v1 §13](../avances/086_activacion.md), [126 v1 §§1–6](../avances/126_vector.md), [127 v1 §§1–4](../avances/127_tasa.md) y, para la variante de oscilación, [129 v1 §§1 y 7](../avances/129_bernstein.md). El equilibrio se observa a fecha determinista y se interpola en longitud $n$, con centro de altura $+qi$. El tamaño auxiliar $N$ no cambia el denominador físico $\sqrt n$.

Sea $d$ estrictamente admisible en (921), $b=d/(6+2d)$, $\epsilon=n^{-b}$ y $N=\lceil n\epsilon^2\rceil$. En la malla de paso $N$ hay $m=O_D(n^{2b})$ etiquetas y al contraer los intervalos hasta $\lambda=\lceil N^{4/5}\rceil$ los extremos continúan en $[-N^2,N^2]$ para $n$ grande por $2(1-2b)>1$. La aplicación de (921) se hace en cada configuración corta, donde la distancia de los grupos es aún $\ge\lambda$. Se admite una traslación determinista de la prueba, incluso al fijar las normales previas.

La convolución de [127] §3 da por derivada mixta de la prueba normalizada una cota de supremo $C/(n\epsilon)$ y de Lipschitz $C/(n^{3/2}\epsilon^2)$. En (921) se multiplica la segunda por $\sqrt N$, luego las dos tienen el mismo orden porque $\sqrt N\asymp\sqrt n\,\epsilon$. El error por pareja es $O(N^{-d}/(n\epsilon))$. El resto triangular y el gaussiano de [127] §2 siguen usando incrementos físicos de varianza $\chi(q)$ antes de dividir por $\sqrt n$. No entra un factor adicional de $N/n$.

Los $O_D(n)$ pasos cuestan en total a lo sumo
$$
 C_D\{n^{5b-(1-2b)d}+n^{6b-1/2}\}\le C_D' n^{-b}.
$$
En el primer exponente se usa $b(6+2d)=d$ y en el segundo $b<1/14$. El residuo de perfil y la reposición de normales cuestan $C\sqrt{m\lambda/n}\le C_D n^{b/5-1/10}\le C_D n^{-b}$ porque $b<1/12$. Ambos requisitos siguen de $d<1/6$. El alisado y la mayor oscilación en la malla cuestan $O(n^{-b}\sqrt{\log n})$ si se emplea (941), como se indica en la adenda. El transporte de [127] §4 no introduce un factor de dimensión.

**Reducción adicional.** Para el resultado final (B129.1) se puede omitir toda dependencia de [129]. Por (559) e integración de una unión de $m$ colas exponenciales se paga $O(\sqrt{N/n}\log(2+m))$ por la mayor oscilación de la malla. Aplicando todo el argumento a $d'>d$ aún admisible en (921), la diferencia estrictamente positiva
$$
           d'/(6+2d')-d/(6+2d)
$$
absorbe ese logaritmo además del de alisado. Se obtiene el mismo (B129.1) para cada $d$ con holgura, sin constantes uniformes al agotar el supremo admisible. Resulta una mejora efectiva de (927) utilizable antes de [108] y [124].


## 4. La masa uniforme después del acoplamiento

Cotejé [102 v1 §§1–5](../avances/102_respuesta.md), [103 v1 §§1–6](../avances/103_transferencia.md), [104 v1 §§1–4](../avances/104_marcadas.md), [105 v1 §§1–5](../avances/105_anillos.md) y [106 v1 §§1–3](../avances/106_compresibilidad.md). Se mantienen (72) de [013 v2 §1](../avances/013_penalizacion.md), (555), (559) de [085] con [086], las estimaciones de [086 v1 §§7–13](../avances/086_activacion.md) con entrada ordinaria y (604) de [087 v1 §4](../avances/087_pares.md).

La ruta de la adenda es válida. Para precisar la dependencia propongo el siguiente orden en el texto.

1. Obtener (744), (746), (747) para datos fijos por [102] §§1–3. La integrabilidad a edad finita se justifica por conos y momentos de gradientes, la del límite por el término triangular y las dos partes positivas de variables de igual media con segundos momentos finitos, tras retirar la misma parte afín. Así la masa $M$ es finita para cada ensayo. Del §4 se retienen $J_k,b_i,D_k$ como notación y la cota puramente local $H_k\le C V_k^2$ de (555), pues la contribución exige $|z-(Q_j-P_k)|\le C V_k$ y su altura es $O(V_k)$. No es necesario introducir $D'_k$ allí.
2. La pérdida de los recortes de [102] §5 y [104] §§1–2 es $O(n^{-4})$ en masa absoluta. En la edad antigua se usa (746) para la respuesta y (604) para la separación. En las edades recientes y sitios lejanos se usa el cono y el techo local. En el volumen polinómico se usan (72), (555) y la independencia a corte fijo.
 Las identidades a conservar de (757) son $\mathsf P(1)=1+O(n^{-4})$ y $\mathsf M(1)=1+M+O(n^{-4})$. Basta $\mathsf M(1)\ge\mathsf P(1)$ para normalizar. Se debe **posponer** el techo uniforme de $\mathsf M(1)$ y la expansión uniforme de $\lambda$ con resto $O(n^{-4})$.
3. En [103] §2 la transferencia de las excepciones baratas usa el cambio de corte y (581)–(582) para el déficit **sin** traslado, con distancia de arista eventualmente distinta de uno y peso uno. Es crucial retener este insumo de [086]. El resto de (752) sólo usa en el recorte la densidad $\le Ch^2$, nunca el techo integral global. Igual observación para la transferencia con $H^\flat$ en [104] §1.2.
4. En [104] §4, por (736), (752) y Mecke, la masa de frecuencia mala en $\mathsf M$ es $O(n^{-\kappa_0})$ **sin normalizar**. Esta forma basta para el término de no parada en (762). Si se guardara sólo (761) para la probabilidad normalizada, multiplicar por la masa total todavía desconocida no sería la justificación anunciada. La parte detenida se proyecta con $A_n p_D$ por (759)–(760). De ahí
$$
  \left|\lambda-\mathbb E_{\mathsf P^\circ} f\right|
       \le C n^{-\kappa_0},\qquad
   \lambda=\mathsf M(1)/\mathsf P(1),\quad 0\le f\le A_n.
$$
5. En [105] se acoplan sólo las transiciones de la separación bajo $\mathsf P^\circ$. (765) usa (760) a exterior fijo. El gasto de $A_n$ en (770) y en los fracasos de (769) se absorbe en (771) por ser polilogarítmico. La demostración de ambas líneas de (763) por Jensen y proyección sólo requiere la razón exacta y la aproximación anterior. No se usa un techo fijo para esa razón.
6. Para las parejas sencillas $0,j$ sin premios con $\lceil n\rceil\le j\le\lfloor2n\rfloor$, (747) da
$$
 2M_j=q^2+\operatorname{Var}(h_{j+1}-h_0)
                          -\operatorname{Var}(h_j-h_0).
$$
Las medias de las dos variables en (747) son iguales gracias al $+q$ de compensación. Por (559) la suma telescópica a lo largo del intervalo cuesta $O(n)$ y hay al menos una consulta con $M_j\le C$ uniformemente en $q$. Ésta es admisible a escala común $n$ y su razón de masas es acotada por las dos igualdades del paso 2. Por la primera línea de (763), todas las razones del alcance en que se demostró aquella desigualdad quedan acotadas. Las mismas identidades de (757) dan ahora (749) y $\lambda=1+M+O(n^{-4})$. En tamaños acotados basta restar en cada grupo el máximo de sus premios y aplicar (747) en forma de varianzas con (559) en la ventana acotada.

Para concluir, la prueba corta no invoca el techo que busca, y ahorra la aplicación adicional de la retirada híbrida. Si se restringe (763) a parejas simples, el paso 6 prueba el techo uniforme sólo en ese alcance. Para (920)–(921) eso es suficiente, pues los grupos con premios reales de [126] §2 sólo usan la identidad a datos fijos y en §§3–6 se aplican las masas de dos etiquetas sin premios.

