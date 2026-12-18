# Control de la comparación cuantitativa a una entrada

**Dictamen favorable a (E1)–(E31) con una precisión menor en §8.** El paso de oscilaciones en dos celdas requiere permitir radios polinómicos mayores que uno en el test de §3.2. La misma prueba lo permite y doy el detalle en el apartado 4. No encontré una dependencia de la identificación cualitativa del límite de BD, del teorema DZ ni de densidades de Wiener de Airy. La comparación es por una entrada a la vez y la tasa de potencia para las masas no da automáticamente esa tasa para las salidas de un perfil prescrito.

15 de diciembre de 2026, 05:11 de Santiago (UTC−3). Revisión adversarial interna de [entrada_cuantitativa.md](entrada_cuantitativa.md) v1, SHA-256 bfaa1b8cd9658657852f9c3593bcf52c15dd62165a73d3051bdfce4d44398d91, incluida §13 de las 05:03. No redacté la propuesta. Intervine en el antecedente de (H) de [curvatura_browniana.md](curvatura_browniana.md) §16 y en revisiones previas de varias dependencias, entre ellas [113](113.md), [114–116](segunda_auditoria_paisaje.md), [124](124.md) y la regularidad [106–109](segunda_auditoria_curvatura.md). Aquí compruebo cómo se importan y qué se utiliza de cada hipótesis. Los textos de densidad fija citados como antecedentes no son hipótesis del argumento.

## 1. Fuentes, dependencia y constantes

La regla es el BD bilateral en la recta con adhesión lateral y relojes independientes ordinarios de Poisson de tasa uno, intervalos $(a,b]$ y omisiones permitidas. Se maximiza con $-\infty$ si no hay acceso. El precio de una ruta es $+r(j-i)$ en orden temporal físico, la altura inicial del plano inclinado es $-ri$, el centro es $Sv(r)$ y la velocidad $c=v'(r)$. Las afirmaciones se toman uniformemente en un compacto interior de precios, en fases y en los parámetros deterministas de cada enunciado. Las perturbaciones de precio en las pruebas se hacen en compactos ampliados. No se pide una versión simultánea en los precios.

* [001_insercion.md](../avances/001_insercion.md) v2 §1 y [007_equilibrio.md](../avances/007_equilibrio.md) v2 §§1–3 dan los conos, la ley minimizante y su flujo. La entrada al corte es independiente del futuro. Se usa (559) de [085_exterior.md](../avances/085_exterior.md) v1 §§4–6 con [086_activacion.md](../avances/086_activacion.md) v1 §13. Al necesitar los dos sentidos de un intervalo de radio $n$, se traslada el ancla de la ventana de largo $2n$ y se paga a lo sumo dos veces su oscilación unilateral.
* [106_compresibilidad.md](../avances/106_compresibilidad.md) v1 §3, [108_curvatura.md](../avances/108_curvatura.md) v1 §§1,5 y [109_exponentes.md](../avances/109_exponentes.md) v1 §§2,6 dan la regularidad estricta y las escalas. (H) es (927) de [127_tasa.md](../avances/127_tasa.md) v1 §§1–4 en radio uno, con cualquier $\kappa<d/7$ y absorción de tiempos acotados. Se usa su ley espacial a una sola escala por prueba. Aquí no se ha supuesto convergencia del núcleo de BD.
* Para el núcleo de referencia bastan [113_referencia.md](../avances/113_referencia.md) v1 §§1–2,4–5 y la identidad (852) de [116_transicion.md](../avances/116_transicion.md) v1 §§1–3 aplicada a dos copias independientes de la referencia. En particular no se usa §5 de esa nota. En el apartado 5 indico cómo prescindir también de (852). La propiedad (830) tiene que valer **conjuntamente en la lista** y con auxiliares independientes del browniano de entrada. Esto lo asegura el acoplamiento por tubos de 113 §5, cuyo paso por compactos revisé en [el dictamen de 113](113.md). La lista puede cambiar en la prueba siguiente.
* Para la ley de referencia contrasté la normalización en [Busani, Seppäläinen y Sorensen, versión 8, §§2.3–2.4 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=6). El perfil de índice $u$ tiene varianza dos por unidad y deriva $2u$. Su invariancia es tras quitar el nivel. La media $u^2$ a duración uno se obtiene aparte por aditividad y parábola como en 113 §4. Para §10.4 verifiqué en [Dauvergne, Ortmann y Virág, versión 7, lema 10.4 y (104)](https://arxiv.org/pdf/1812.00309v7#page=56) la cola gaussiana para el incremento de la versión con la parábola añadida a igualdad de tiempos, con distancia espacial ordinaria. El [corolario 10.7 de esa misma fuente](https://arxiv.org/pdf/1812.00309v7#page=59) acumula a duración uno los dos factores logarítmicos con potencia total dos y una variable con cola de potencia $3/2$ en el exponente.

La elección de escalas resuelve simultáneamente $\tau\chi=2\sigma^2$ y $\tau^2=2\sigma v''$. En duración $d$ dentro de $T$ la posición se reescala por $d^{2/3}$ y la altura por $d^{1/3}$. La fase en $s$ es la parte fraccionaria de $\theta+cTs$. El entero retirado debe ser el mismo en ambos extremos de la losa. El núcleo compuesto recorre todas las filas intermedias y los centrados se suman sin residuo.

## 2. Localización, ley inclinada y corriente

En (E2) la cota de [091_tramos.md](../avances/091_tramos.md) v1 §§1–3, (655), vale con una punta acotada y con el diámetro de todo el recorrido, aun con retornos. En las unidades de la consulta se usa (795). El cambio a $z=r\pm JD_S/L_S$ da
$$
 -\frac{z-r}{D_S}(j-i-cS)+\frac S{D_S}
       [v(z)-v(r)-c(z-r)] .
$$
El segundo término es $O_J(1)$ y el primero con el signo favorable da $-J|x-y|+O_J(\Delta)$. En los dos ensayos basta desplazar el eje para que la ventana de llegada siga acotada. Se promedian con el techo inicial para conservar la mitad del descuento en diámetro. La norma de los incrementos de entrada en anillos de radio $2^a$ es $O_p(2^{a/2})$ tras reescalar. El peso de potencia $3/4$ permite sumarlos y absorber el error sublineal en el descuento. El enlace libre hacia cada fila da el piso por la segunda parte de (655), sin imponer acceso a un origen concreto. En $R$ se usa (831) con la parábola. Esto prueba (E2) en módulo y para las ofertas a distancia uno del supremo. En BD el recorte simultáneo retiene sólo las marcas en bandas deterministas. Las restricciones a bandas disjuntas de espacio y tiempo son independientes, incluso si una columna reaparece a otra fecha. El supremo dentro de una celda semiabierta se calcula por aproximación. Las entradas aleatorias usadas tienen supremos medibles por continuidad o por su partición en celdas.

En (E4), $r'=r-2uD_S/L_S$ produce la deriva positiva $2u$ de la entrada ya centrada a precio $r$. La varianza del browniano reescalado es $\tau\chi(r')/\sigma^2$. Pasar a varianza dos cuesta $O(\sqrt K S^{-\eta/3})$ por la separación de cero de $\chi$ y su módulo. La malla real se recupera con coste $O((1+K)\Delta^{1/4})$ por la oscilación browniana y el redondeo de menos de una fila. La escala entera $n=\lceil(K+1)L_S\rceil$ cubre todos los índices de la ventana. Después de acoplar las entradas se adjunta la misma losa independiente a ambas.

En cada unidad de salida se descarta el fallo de localización a radio $A=S^{\omega_0/2}$. Para la diferencia de salidas en el fallo basta la diferencia de las entradas en el destino más las dos corrientes locales. Así se suma el coste de las corrientes excepcionales y se paga la norma de los datos en $[-K,K]$ una sola vez. Se obtiene el coste $C(1+L)S^{-\omega_0/2}$ incluso antes del reanclaje. El incremento espacial de la salida de equilibrio tiene la ley de entrada con fase $\{\theta+cS\}$. Para el nivel,
$$
 \frac{S[v(r')-v(r)]-(r'-r)(j(0)-i(0))}{D_S}
   =\frac{2\sigma v''(r)}{\tau^2}u^2
       +O(S^{-\gamma/3}+S^{-2/3}).
$$
Esto justifica (E3) y conserva además la comparación previa al reanclaje que se emplea en (E27). No se ha supuesto independencia entre el incremento espacial de salida y ese nivel.


## 3. Fórmulas de visitas y datos adaptativos

La notación rápida es válida a potencias polinómicas de $l$ prefijadas. La aproximación de (E3) sobre ventanas polinómicas y la truncación de los polinomios de incrementos dan la sustitución frente a tests acotados con constantes de Lipschitz polinómicas. Los costes de probabilidad se ajustan eligiendo $S\ge l^a$ con $a$ grande según el grado deseado, sin multiplicar luego por una potencia positiva arbitraria de $S$. Una traslación en $\Delta\mathbb Z$ conserva la ley conjunta de las corrientes en BD y los incrementos de entrada. El resto de módulo $\le\Delta$ se paga por §3.2 y los momentos, también para momentos mixtos de grado fijo. Esta sustitución se hace con las variables originales y no requiere que la construcción de los auxiliares se traslade literalmente.

En (E5), el peso en la diagonal añade $2u$ en el intervalo de la inclinación. Para cada $u$ fijo, la deriva así recortada y la global dan la misma salida en el centro salvo fallo rápido por (E2). Los momentos de las derivadas de la densidad se toman en la ley inclinada. Allí el incremento total menos $4Lu$ es normal de varianza $4L$, por lo que cada orden sólo cuesta una potencia fija de $L$. Usar diferencias finitas a paso $l^{-B}$ con error de Taylor controlado permite diferenciar la equivalencia en cero. El resto del argumento es formal a grado fijo. No se necesita convergencia analítica de la serie de la corriente.

Para comprobar la factorización, en la inclinación de la salida la frontera $x_i$ deja en el exponente $(p_i-p_{i+1})X(x_i)$. Se localiza de una sola vez antes de retirar los incrementos exteriores normalizados. Los incrementos de los huecos que no se emplean son independientes y tienen peso medio uno. Se pueden restituir las corrientes por separado con error rápido. Uno y dos intervalos dan $J_L(p,q)\simeq D_L(p)/D_L(q)$ para $D_L(p)=J_L(p,0)$. Diferenciar en la primera variable y evaluar en $p=q=u$ da $(\log D_L)'(u)\simeq u^2$ porque $H_L(p,q;0)=1$. Resulta el signo de (E5).

Para (E6), el grupo central utiliza sólo incrementos de entrada en $[a-L/8,b+L/8]$ tras localizar. No se exige separación entre los centros internos. Las dos inclinaciones sobrantes se completan por incrementos frescos **antes** de reponer las corrientes verdaderas en cada factor. Los grupos exteriores dan $J_L(0,u)J_L(w,0)$ y por inversión el factor es $e^{(u^3-w^3)/3}$. La posición única y la coincidencia del punto final de un hueco con el inicial del otro se cubren de la misma manera.

Para (E7), al alargar a $Q$ las dos normales adicionales de varianza $2(Q-L)$ son independientes entre sí y del bloque porque las corrientes localizadas sólo usan incrementos dentro de $[a-L,b+L]$. El resto integrado de Taylor a orden $j-1$ es $O_j(Q^{-j/2} L^{j/2})=O_j(Q^{-j/4})$. La referencia independiente en los extremos es $Z_1,-Z_2$, con el signo del cubo opuesto en el segundo. La convolución uniforme de los incrementos internos produce para cualquier test boreliano acotado la constante de Lipschitz $C_j Q^{-j/2}|\mathcal Y|/\epsilon$ al telescopar coordenada por coordenada. Esto habilita (E6) frente a los coeficientes necesarios aun si crece la dimensión. La conclusión en variación total corresponde a los **incrementos internos suavizados**. No identifica una ley a partir de sus momentos sin la convolución de los extremos.

En (E8) el ancho de un salto completo en las unidades internas es $q/\ell=Q$. $w$ es un nivel independiente. El número total de lecturas elementales es $O(\ell^{-10.01})$ y el error de reconstrucción está por debajo de $\ell^{10}$. En una visita a la columna con $Y_d$ el salto inicial entrega la primera variable de (E7), el final entrega la tercera, y las diferencias internas se entregan consecutivamente. En sentido inverso se cambian todos los signos. Así el salto de la primera a la segunda columna tiene ley intermedia $\rho_Q$ en las dos orientaciones y el de vuelta $\check\rho_Q$. La primera visita inversa puede carecer de ingreso, una parada puede omitir el egreso y el vector interno puede ser vacío.

La verificación de independencia se hace sobre un itinerario fijo. Toda la submalla se localiza inicialmente, incluyendo $Y_d(x_0)$ en la orientación inversa. El ancla desaparece en los incrementos. Los grupos de centros de visitas distintas están separados por al menos $2q$ y sus incrementos de entrada se apoyan en intervalos con interiores disjuntos. Los auxiliares en la misma ley conjunta satisfacen (830), con $2\ell D<q$. En la visita con ingreso se puede fijar el prefijo numérico justo antes de conocer ese salto. Para cada final posible las condiciones que llevan a él restringen una submedida del bloque fijo. No se divide por su masa. Los sucesos de decisión son funciones del prefijo presentado, del bloque y de los parámetros independientes. La salida se decide antes de mirar el valor del retorno. Por consistencia dentro de la lista localizada única las submedidas suman un núcleo de probabilidad. Para el intermediario se pueden sortear los datos por adelantado con la misma consistencia. La independencia a itinerario fijo permite integrar estos núcleos sucesivamente después de imponer las decisiones. El pago es lineal en el número de finales por visita y en el número de visitas al usar la contracción de variación total, suficiente para un error rápido. No se ha reclamado (E7) condicionalmente a la duración observada de una visita.

## 4. Barreras, contacto y precisión en §8

Para (E11), salvo una oscilación con probabilidad $C e^{-c\alpha^2/q}$, $J_x$ contiene un punto activo a distancia de altura $\le7\alpha$ del máximo tras tomar envolvente semicontinua. La función triangular con meseta tiene norma cuadrática de la derivada $128$. Con incrementos de varianza dos la norma $p$ de la densidad correspondiente es $\exp(32(p-1))$. La constante común de anclaje no altera la ubicación de los máximos. La imagen obliga al primer maximizador a pertenecer al intervalo ampliado. El solapamiento acotado y Hölder cuestan el factor $(1+L_0/\alpha^2)^{1/p}$. Se cuentan los $J_x$ que pueden tocar un intervalo y, en el promedio discreto, se divide por al menos $\delta/h_T$. Se usa $h_T\le q\le\alpha^2$. El fallo de oscilación en el segundo cálculo se promedia, sin multiplicarlo por el número de desplazamientos de la rejilla, que no está acotado por potencias de $l$.

Los incrementos obtenidos al salir de $x$ por cada lado constituyen dos ramas independientes en el orden de alejamiento, incluso si $x\ne0$. Los eventos para $B$ y $-B$ son crecientes y decrecientes respectivamente en esos incrementos. La asociación del producto da la cota superior por el producto de probabilidades. El paso a restricciones continuas o escalonadas usa una familia numerable densa por tramos con todos los extremos activos.

**Precisión a incorporar.** En §8 dos celdas tienen longitud normalizada $a=2q/\ell=2\ell^{-0.01}$, mayor que uno. La consecuencia §3.2 está enunciada allí para $a\le1$. Su prueba se extiende a todo $a$ de tamaño y recíproco polinómicos. La función que mide la oscilación en distancias $\le a$ en un compacto es $2$-Lipschitz en la norma uniforme, invariante por suma común. Se aplica (E3) con umbral linealizado entre $b/2$ y $b$ y se cubre la ventana por $O(1+\text{longitud}/a)$ intervalos de longitud $\le3a$ para el browniano. El error es rápido cuando $b/\sqrt a$ crece como una potencia, aquí con $b$ de orden $\alpha/\sqrt\ell$ y cociente de orden $\ell^{-0.005}$. En los subintervalos finos el cociente es de orden $\ell^{-2}$. Para el diámetro conjunto se paga además el módulo de la corriente a la izquierda de la pareja de celdas con (E2). Se obtienen los sucesos simultáneos usados en §8.

La celda inicial tiene la restricción de la otra columna vacía por soporte y tamaño de la traslación. Al pasar una celda se mantiene el certificado para la columna que no se leerá. Las decisiones se basan en los niveles presentados. En éxito de oscilaciones los umbrales globales de $w$ garantizan las dos inclusiones de eventos con error vertical $2\ell^3$, salvo el rechazo de segundo tipo. No se supone que la aceptación misma sea monótona en $w$. Si ocurre ese rechazo bajo las dos restricciones verdaderas, $h(x)$ se sitúa entre $S_x-\alpha$ y $S_x+3\alpha$ y $v$ entre $h(x)-I_x-\alpha$ y $h(x)-I_x+3\alpha$. Los dos costes de longitud son $4\alpha$. Fuera de $J_x$ las restricciones verdaderas y el control de la diferencia de las columnas implican las condiciones de incrementos con margen $5\alpha$. Al olvidar el algoritmo queda un browniano con ancla desplazada, independiente de $w,v,b$. En la orientación inversa esto usa únicamente (829) para la salida de referencia reanclada. El coste total en (E10) es de orden a lo sumo $\ell^{1.96-0.02-0.01-1.98/64}$, admisible. Los otros errores rápidos llevan un factor $2M$ todavía polinómico.


## 5. Suma de losas y masa completa

La masa de una pareja de restricciones es la esperanza de la longitud **positiva** del intervalo de niveles. En el sentido inverso se usa la negación de ambas columnas en orden inverso y el cambio de variable de nivel a muestra fija, de jacobiano absoluto uno. De $-z-R\beta\ge F_1$ resulta $-z-\beta\ge R^\top F_1$, y de $z+A\beta\le G_1$ resulta $z+\beta\le -A^\top(-G_1)$. Con las fechas de §9 el tramo central es disjunto de los que generan $F_1,G_1$. La composición en columnas es exacta por las filas comunes y en la referencia por (827). La traslación de la barrera final se realiza con $b/h_T$ entero. El desplazamiento de todas sus filas conserva la ley de la losa exterior de BD, también cuando la duración exterior es cero por convención. Así se puede fijar primero la pareja de formas sin trasladar, recortarla y después aplicar la media de (E10).

Para (E12), al aplicar (655) anclada en la ventana de llegada, el descuento en diámetro está separado de cero en la duración total de referencia $T$, aun si el tramo exógeno es corto. La extensión de $R$ a la duración requerida usa (831) con el factor $t^{1/3-1/6}$ acotado. Para la salida de una losa central de duración $d$ se pagan $O(1/\ell)$ ventanas de (E2) por unidad de espacio y se multiplica la corriente por $\sqrt\ell$. La norma de orden grande basta para integrar la envolvente ponderada globalmente. El punto $x_f$ usa la diagonal de la referencia. Para el segundo punto, el piso de [089_fijacion.md](../avances/089_fijacion.md) v1 §§1–2, (622), se aplica a la pareja característica con error de redondeo $\le1$. Se divide por la escala total y se conserva el indicador de acceso. La elección de los dos puntos se hace antes de observar las losas.

En acceso y con $V\le l^{0.001}$ el nivel permitido en ambas orientaciones cuesta $O(l^{0.002})$. Fuera del recorte espacial, la mayor potencia relativa frente al descuento lineal se controla por $V|x|^{-1/4}=O(l^{0.001-0.01/4})$. También $|h(x_0)|=O(l^{0.0085})<M$ eventualmente. El complemento se paga integrando todos los momentos del propio control. En la excepción de acceso, la fila física de comienzo en $y_g+b+cS'h_T$ coincide exactamente con la final en $y_g+b$. La espera permite el piso de coste polinómico en $T$. La probabilidad exponencial en $S=dT$ lo absorbe aun sin techo polinómico sobre $S$, ya que $T=l^{3/2}S$. El recorte en nivel cuesta a lo sumo $2M$ en este fallo.

Hay $m=\ell^{-3/2}$ pasos, por lo que la suma de (E10) es $O(\ell^{0.3})$. El paso a barreras sin desplazar cuesta $O(\ell^{0.0025})$ por la oscilación de la **salida** frente a una traslación común y el cambio de nivel. No requiere sumar sobre el número de elementos de las listas. Se elige la precisión finita primero, después $a$ y al final $\lambda$ con $1-\lambda>2a\lambda/3$. Entonces $l=m^{2/3}$ y todo $0<\zeta<2\lambda/3000$ absorbe tanto la ventana de posiciones y niveles como el error. Las mallas de lecturas de §§5–8 tienen tamaño polinómico prefijado independiente del número de datos de las dos barreras finales.

**Reducción de dependencia.** Se puede evitar importar (852). La argumentación hasta la suma ya muestra
$$
      |K(A;f,g)-K(R;-g,-f)|\le CT^{-\zeta}.
$$
Se repite con dos copias de la referencia en las dos orientaciones, conservando la malla de desplazamientos aunque ya no haga falta restringirse a ella. (E3) tiene entonces error cero, las dos localizaciones usan (830), y las dos formas exteriores de duración positiva cumplen (831) sin fallos de acceso. En la primera columna se usa la misma lectura directa de §6 ahora con la referencia, cuya comparación de visitas ya fue demostrada para cada una de las dos leyes en (E7). Todos los otros pagos son los mismos. Así $|K(R;f,g)-K(R;-g,-f)|\le CT^{-\zeta}$, suficiente por la triangular. Para listas fijas además da igualdad al mandar $T\to\infty$. Este recorrido usa las ideas de [114_corrientes.md](../avances/114_corrientes.md) v1 §§1–2 y [115_barreras.md](../avances/115_barreras.md) v1 §§3–4 que la nota desarrolla, sin necesidad de tomarlas como teoremas adicionales.

## 6. El módulo de las dos puntas

(656) en las dos orientaciones y los dos precios $z\pm w/B$ permite (E14) al pagar $O(1+w)$ celdas. El residuo de curvatura dividido por $B$ cuesta $O(u)$ pues $N=B^2$, $T=B^3$, $w^2=u$. Para el piso se usa [124_ventanas.md](../avances/124_ventanas.md) v1 §§1–4, (908), a precios duales prefijados por la malla. Hay $O((1+w)^2)$ ensayos. En cada pareja correspondiente al precio usado, el error de centro está acotado por $C(w+w^2)B$. Esto da acceso simultáneo y módulo $C u$ en el cuadrado. Para una pareja de referencia característica basta el coste $CBu^{2/3}$.

Para el perfil auxiliar en sentido inverso, de [046_vecinas.md](../avances/046_vecinas.md) v1 §1 se obtiene $\mathcal D=RL$ y $\mathcal D U_i=U_i^*\mathcal D$. El orden de las actualizaciones físicas se invierte antes de aplicar esa igualdad. La pendiente media del perfil dirigido al tiempo final es $+z$ como pendiente de alturas, de ahí la corrección $-zi$ para $g^z$. La estimación (E16) requiere sólo las marginales en las dos fechas. Se deduce de (927) con Markov sobre el error de transporte en radio $M'\ge T^{1/2}$ y el máximo gaussiano. Para $\mathcal D$ se aumenta el radio en uno y se paga el cambio de ancla. El error de potencia sumado en las coronas hasta $4T$ sigue siendo aceptable.

Aumentar el precio mueve el origen del ganador directo a la izquierda y el terminal del ganador inverso a la derecha, pues $v''$ está separada de cero. Los ensayos se hacen en puntas deterministas antes de usar el orden de los menores ganadores. El cruce con un ganador a derecha da el techo directo usando el ganador en $j$, y el piso usa el de izquierda en $j'$. Al cambiar la coordenada inicial, el techo usa el ganador con destino a derecha desde $i$ y el piso el ganador con destino a izquierda desde $i'$. Esto reproduce los signos en (E17). El acceso en el cuadrado elimina la sustracción de infinitos. El tamaño mínimo de malla cumple $\delta_0N\gg T^{1/2}$. Por tanto (E16) a nivel $C_3\sqrt u$ cubre los $O(u^2e^u)$ intervalos, ya que $u\le\sqrt{\log T}$ y se elige $C_3$ grande en el término gaussiano. El error por el centrado distinto al del perfil es $O(ws)$ para distancias $\le s$ y $s\ge\delta_0$.

Para la referencia el [corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) aplicado a $t-s=1$ da el residuo $O(u^{2/3}\log^2(3+|x|+|y|))$ con el fallo prescrito. La desigualdad de Young y $|y|\le2\sqrt u$ permiten absorberlo en $Cu+(x-y)^2/2$. Para el módulo, [(104)](https://arxiv.org/pdf/1812.00309v7#page=57) tiene constantes uniformes a los dos tiempos fijos. Tras la unión en la malla diádica y el encadenamiento se paga $C\sqrt{u(s\vee\delta_0)}$, pues el nivel inicial es $O(u)$ y el resto de la serie es geométrico con factor de raíz del índice. El término parabólico cuesta $Cws$. Se obtiene (E13) sin recurrir a resultados de identificación de la línea de BD.


## 7. Inversión en una entrada arbitraria

En (E18) se puede exigir $D\le w/4$, $u\le\sqrt{\log T}$ y $\delta_0\le h$ eligiendo las constantes tras $\vartheta$. La última desigualdad se basa en $\log(1/h)\le C_\vartheta+\log u+2\log(1/\epsilon)$. La malla tiene todos los huecos de tamaño $\ge h$, también los últimos por divisibilidad del entero $J$. Para una celda de longitud $h$, si $d_i>h$, el nodo ocupado está al menos a distancia $h$ del extremo más próximo. Para una celda de longitud mayor, la distancia desde cualquier nodo central es al menos su longitud, pues al cortar la última celda la longitud sólo disminuye. Esto da (E21). El reemplazo de los valores de $f$ por supremos en las celdas usa (E13) en los puntos activos aproximantes, sin continuidad de $f$. Incluso para una entrada determinista no regular la lectura de $A$ se reduce a supremos sobre celdas prefijadas, y la de $R$ al cierre compacto de la gráfica activa. Para seleccionar el acoplamiento según entradas aleatorias se restringe a las clases medibles de §12.

La probabilidad con nivel de Lebesgue se calcula en coordenadas de un nivel en cero y los incrementos en todos los huecos, con jacobiano absoluto uno. La función $b$ es subaditiva y cada diferencia de niveles cuesta $\le M_2 b(l')+\sqrt h$. El exponente de la densidad gaussiana y su normalización dan en total $C M_1u+Cu^{3/2}$. Esto acredita (E22), cuyo segundo exponente se absorbe en $C'Du^2\epsilon^{-2}$ al usar (E20). Los niveles condicionan sólo los valores nodales. Los puentes y las dos prolongaciones conservan sus leyes respecto de las cuerdas y de los extremos respectivos. No hay factor $1/p_E$ en sus probabilidades de fallo ni en la de (E13).

En el interior se absorbe el error de puente por $b(d_i)$ para $d_i>h$ y por $b(h)$ en otro caso. En cada semieje exterior la martingala con parámetro $k/2$ paga el exceso respecto de la deriva $k/2$ por $e^{-ku/2}$, pues el browniano tiene varianza dos. El descuento adicional de la parábola linealizada de (E13) con $w\ge1$ y el piso en un nodo descartan esos semiejes. Primero se elige $M_2$ y después el tamaño de malla para el error de (E23).

Al expandir los $M_1$ intervalos de entrada se restan las dos restricciones inferiores en cada nodo, dejando exactamente el intervalo cerrado a izquierda y abierto a derecha. En la salida se hace lo contrario con las dos restricciones superiores de cada intervalo. Resultan el factor $2^{M_1}/p_E$ en (E24) y el factor $2^{M_3}$ por caja final. Las posiciones y alturas de módulo $O_{M_2}(u)$ caben en (E9). La cantidad de cajas se paga con $M_3\log(Cu/\epsilon)\le C'Du^2\epsilon^{-2}$. El coeficiente $c_0$ de (E18) se elige después de estas constantes. En el emparejamiento por mínimos se conservan las leyes de las muestras completas. Las condiciones de regularidad se pagan una vez por marginal, permitiendo pasar de los nodos a la ventana. En la interpolación se usa $2/L_T\le h$ y se reserva el margen adicional antes de fijar $\vartheta$.

La extensión a alturas iniciales de módulo $\le u$ conserva la cuenta de nodos y de diferencias de $g_*$. En §12.1 la entrada reducida al intervalo de radio $K_0\sqrt{v_0}$ y al rango de alturas $\pm K_1v_0$ admite (E19) a $u=K_2v_0$ y error $\epsilon/2$. La condición de exponente es exactamente del orden $v_0^{5/2}\epsilon^{-2}\le c_0\log T$. Las coronas hasta $C_3 T^{1/3}$ usan (E16) con radio físico $\gtrsim \sqrt{v_0}T^{2/3}$, y el resto se descarta por el cono hacia los destinos. Se paga la suma de errores de potencia y el de Markov para (E4) porque $v_0=O((\log T)^{2/5})$ y $1/\epsilon$ crece a lo sumo como una potencia de $\log T$. El acoplamiento medible condicionado en las dos entradas deja la ley ordinaria de cada núcleo incluso dadas ambas entradas. No se requiere independencia entre los dos núcleos acoplados. El nivel físico se reconstituye como en el último párrafo de §12.1, sin restar el nivel final en cero.

## 8. Consecuencias en equilibrio

(E27) es la comparación de salidas antes de reanclar que se obtuvo en §3. El desplazamiento $U e$ de (E28) cobra signos opuestos en las dos columnas, y en cada pareja el mismo uniforme. Al imponer el dato adicional $t$ en cero y restar las masas para $t=0,\delta$ se conserva exactamente $0\le z<\delta$. Esto sigue siendo válido si ya se pedía en cero otro nivel inferior, tomando el máximo de los umbrales. Dividir por $\delta$ da (E28) sin factor de dimensión.

Para (E29) se resta el premio más alto. Ambos máximos quedan en módulo acotados por el supremo del perfil, más uno con regularización. Con $\rho<\zeta/32$ se puede recortar premios en $-4T^{\zeta/4}$ y alturas máximas en $\pm T^{\zeta/4}$ pagando colas de cualquier orden. Integrar la distancia de las funciones de distribución cuesta $O(T^{\zeta/4-\zeta+3\zeta/8})=O(T^{-3\zeta/8})$, al igual que deshacer la regularización. El error de (E27) queda en $O(T^{-\omega/2})$. La cota no depende del número de candidatos porque el control es por supremo en la ventana. Para (E30), con $b_0=\zeta/(2m+3)$ la masa interior sin emparejar tiene coste $O_m(T^{(2m+2)b_0-\zeta})=O_m(T^{-b_0})$, y las colas pagan también un eventual compañero interior de una muestra exterior.

En (E31) las cajas de módulo controlado contienen casi toda la masa de cada marginal. No se condiciona en el módulo al calcular la probabilidad de una caja. Las $9^{2m}$ alternativas de continuación y $2^{2m}$ términos de inclusión y exclusión se absorben en $T^{\zeta/2}$ para $m=\lfloor c_2\log T\rfloor$ con $c_2$ pequeño, incluyendo el coste polilogarítmico de las dos primeras casillas y de $1/\delta$. Las oscilaciones se pagan en las marginales por reflexión y (E3), y (E27) devuelve la entrada de equilibrio con el nivel temporal correcto. Para la primera media basta Cauchy con el segundo momento de (E2). Esto termina el control de la versión examinada.


## Adenda propia · Acoplamiento de perfiles con error $1/\sqrt{\log T}$ y fallo de potencia

Propuesta nueva para revisión separada. Para $D\ge1$ fijo propongo reemplazar (E31) por
$$
 \mathbb P\!\left\{
    \|\mathcal F_A-\mathcal F_R\|_{[-D,D]}
     +\|\mathcal Y_A-\mathcal Y_R\|_{[-D,D]}
          > C_D(\log T)^{-1/2}\right\}\le C_D T^{-b},
        \qquad b>0 .
 \tag{C1}
$$
El acoplamiento puede depender de $T,D,r,\theta$ y las constantes se toman uniformes en el compacto interior de precios y la fase. Las leyes son las de §13, relativas al ancla inicial. Sólo se usan (E2), (E3), (E27), (E28) y (829) para la referencia. Es una estimación de una pareja de perfiles en equilibrio, sin extenderla al plano o a toda la hoja.

### C.1. Datos suavizados y comparación con las dos marginales brownianas

Sea $m$ entero grande, más adelante $\lfloor c_2\log T\rfloor$ con $c_2>0$ pequeño. Tomemos $a=m^{-1/2}$ y el desplazamiento común $U\sim{\rm Unif}[0,a]$ independiente, de (E28). En ambas leyes consideremos las dos columnas
$$
                X_1=-\beta-U,\qquad X_2=P\beta+U .
$$
Las leyes conjuntas de evaluaciones en cualquier lista finita con umbrales de módulo $\le T^\zeta$ difieren en cada ortante inferior en $\le C T^{-\zeta}/a$. Se admiten subconjuntos cualesquiera de las dos listas, pues si sólo se observa la entrada hay igualdad exacta.

A cada columna adjuntamos un browniano de varianza dos en $[-D,D]$ reanclado a izquierda, denotado $W_i$. Podemos hacerlo conservando la muestra completa por distribuciones condicionales respecto de la columna, usando (E3) y (829) para $i=2$ y directamente los incrementos de la entrada para $i=1$. No se exige que los dos brownianos sean independientes. Para todo $e>0$ fijo,
$$
 \Pr\left\{\max_{i=1,2}
   \| X_i-X_i(-D)-W_i\|_{[-D,D]}>e a m^{-1/4}\right\}
                    \le C_{D,e}T^{-\omega}m^{3/4}.
 \tag{C2}
$$
Aquí se suprime el nivel sólo en la prueba del módulo. El primer valor de cada columna se codificará en sus unidades absolutas.

Usamos la malla de $m$ intervalos iguales de $[-D,D]$ y luego $K=\lceil\log_2 m\rceil$ niveles de bisección. Para un nodo nuevo de nivel $k\ge1$ llamemos $R_{k,j}(X)$ al valor en el punto medio menos el promedio de los dos extremos de su intervalo padre, en la misma columna. A nivel fijo, para cada $W_i$ esos residuos son normales independientes de varianza $2D a^2 2^{-k}$ por independencia de incrementos en los intervalos padres disjuntos. Hay $n_k=m2^k$ nuevos nodos contando las dos columnas. En el éxito de (C2) los residuos de cada columna y los de su browniano difieren en $\le2e a m^{-1/4}$.

### C.2. Una partición que sólo registra los cambios grandes

En las dos columnas cuantizamos los valores de la malla inicial al múltiplo de $a$ más próximo, redondeando a la izquierda en empate. Las preimágenes son intervalos abiertos a izquierda y cerrados a derecha. Se registran los dos primeros enteros y las diferencias de enteros consecutivos en cada columna. Escribamos
$$
           t_k=1-\tfrac12 2^{-k/4},\qquad k\ge0 .
$$
El error inicial es a lo sumo $t_0a$. En un punto medio nuevo, sea $p$ el promedio de los dos valores ya reconstruidos en sus extremos. Si el dato verdadero está en $(p-t_k a,p+t_k a]$, se registra cero y se reconstruye $p$. En otro caso se registra el entero $d$ más próximo a $(X-p)/a$, con el mismo desempate, y se reconstruye $p+da$. En este caso $d\ne0$ y el error es a lo sumo $a/2$. Así el error de todos los valores hasta el nivel $k$ es $\le t_k a$. Para un código prefijado, las condiciones en los puntos no nulos siguen siendo intervalos semiabiertos individuales, por intersección de la casilla de cuantización con el lado correspondiente del exterior del intervalo de registro cero.

La clave es que un registro no nulo implica
$$
       |R_{k,j}(X)|\ge(t_k-t_{k-1})a=c_*a 2^{-k/4},\qquad
                    c_*=(2^{1/4}-1)/2.
 \tag{C3}
$$
En efecto los dos extremos están reconstruidos a error $\le t_{k-1}a$. Elegimos $e$ de (C2) tan pequeño que $2e m^{-1/4}\le(c_*/2)2^{-k/4}$ para todo $k\le K$. En éxito cada desigualdad (C3) obliga a $|R_{k,j}(W_i)|\ge(c_*/2)a2^{-k/4}$, de probabilidad $\le C e^{-c_D 2^{k/2}}$. Más generalmente, imponer (C3) en $r$ nodos prefijados de ese nivel, en ambas columnas combinadas, cuesta a lo sumo
$$
       C_{D,e}T^{-\omega}m^{3/4}+
              \exp(-c'_D r 2^{k/2})
 \tag{C4}
$$
para $k$ suficientemente grande. Basta conservar en una columna los al menos $r/2$ nodos que contiene. La independencia usada es marginal y en un único nivel.


### C.3. Cuántos códigos se conservan

Fijemos un entero $k_1$ suficientemente grande según $D$. Admitimos hasta $r_k$ registros no nulos por nivel, con
$$
     r_k=n_k\ (k\le k_1),\qquad
     r_k=\lceil m2^{-k/3}\rceil\ (k>k_1).
$$
Para $k>k_1$ se cumple
$$
 \log\left(\sum_{j=0}^{r_k+1} 3^j\binom{n_k}j\right)
                     \le C m(1+k)2^{-k/3}.
 \tag{C5}
$$
Se usa $m2^{-k/3}\ge c m^{2/3}$ en el rango de niveles. Fuera del fallo común de (C2), más de $r_k$ registros no nulos cuestan por (C4) y unión a lo sumo
$$
    \exp\{C m(1+k)2^{-k/3}-c'_D m2^{k/6}\}.
$$
Al aplicar (C4) en esta frase se toma sólo la parte gaussiana, pues ya se intersectó con el éxito de (C2). Se fija $k_1$ para que el exponente quede por debajo de $-c''_D m2^{k/6}$ en esos niveles. La suma cuesta $C e^{-c m}$.

También imponemos que los dos primeros enteros tengan módulo $\le 2e^m/a$ y que la suma de módulos de las diferencias iniciales y de los registros no nulos no supere $C_0m$. Para los primeros valores se paga $O_D(e^{-m})$ por (E2) y los momentos de $\beta$. Para la suma, en cada columna y cada nivel se tiene, salvo fallo total $\le C_D e^{-c_Dm}$,
$$
      \sum_j |R_{k,j}(W_i)/a|^2\le C_D m .
$$
En efecto se aplica la exponencial de un cuarto del cuadrado de una normal estándar y se paga $\exp(-c_D m2^k)$ por nivel aumentando $C_D$. Lo mismo para los $m$ incrementos iniciales con escala $a$. En el éxito de (C2) cada nuevo registro no nulo tiene módulo $\le C+|R_{k,j}(W_i)|/a$. La suma en todos los niveles es por Cauchy a lo sumo $C\sum_k(r_k+\sqrt{m r_k})\le C_{D,k_1}m$. Los incrementos iniciales redondeados se tratan de igual forma. Fijamos $C_0$ conforme a esta cota.

En cada ley la masa fuera de los códigos conservados está pues acotada por
$$
             C_D(e^{-c_D m}+T^{-\omega}m^{3/4}).
 \tag{C6}
$$
El número de códigos conservados es $\le e^{C_1 m}$. En efecto los dos primeros enteros cuestan eso, las ubicaciones en los niveles iniciales tienen $2^{\sum_{k\le k_1} n_k}$ alternativas, las restantes cuestan $e^{Cm}$ por suma de (C5), y los registros se cuentan por composiciones con signos de coste total $C_0m$ sobre $O_{k_1}(m)$ posiciones. En esos códigos todos los valores reconstruidos y los extremos de las casillas tienen módulo $\le 2 e^m+C_0 m a+2a\le 3e^m$ para $m$ grande, por inducción y la convexidad del promedio. La cota de cardinalidad $C_1$ queda fijada **antes** de la siguiente elección $k_2$.

### C.4. Comparar las probabilidades sin expandir todos los ceros

Un código prescrito determina un evento $F$ de todas sus casillas iniciales y de todos sus registros no nulos, en número $\le C_{k_1}m$. Para cada $k$ denotemos por $G_k$ el indicador de que todos los nodos marcados con cero en ese nivel están en sus intervalos prescritos. La probabilidad exacta de ese código es
$$
                       \mathbb E\mathbf1_F\prod_{k=1}^K G_k .
$$
Los intervalos son deterministas una vez escrito el código. Fijemos $k_2\ge k_1$. Para $k>k_2$ reemplazamos $G_k$ por la suma de inclusión y exclusión truncada al orden $r_k$ en las violaciones de esos intervalos, denotada por $\widetilde G_k$. No se altera $G_k$ en los primeros $k_2$ niveles. Si ocurren $n$ violaciones, la suma truncada es $\sum_{j=0}^{r_k}(-1)^j\binom n j$. Por la identidad binomial de las sumas parciales su error en módulo es a lo sumo $\binom{n}{r_k+1}$, incluso si $n\le r_k$. Además $|\widetilde G_k|\le\sum_{j\le r_k}\binom{n_k}{j}$.

Se reemplaza **desde los niveles finos hacia los gruesos**. En el término de error del nivel $k$, los nodos anteriores cumplen sus condiciones exactas por $\mathbf1_F\prod_{j<k}G_j$. Sus errores de reconstrucción son por tanto a lo sumo $t_{k-1}a$. Cada violación de un cero en el nivel $k$ obliga a (C3), aunque $G_k$ no se esté imponiendo. Para cada conjunto de $r_k+1$ violaciones se aplica (C4), sin condicionar la ley gaussiana en los niveles anteriores. El producto en los niveles posteriores ya sustituidos se acota en módulo por la suma de binomiales de cada uno. Por (C5), sumando esos costes, la elección de los $r_k+1$ nodos y finalmente todos los códigos, el error total por marginal es a lo sumo
$$
 e^{C_2m}\sum_{k_2<k\le K}
 \big(C_{D,e}T^{-\omega}m^{3/4}+e^{-c'_D m2^{k/6}}\big).
 \tag{C7}
$$
Aquí $C_2$ es independiente de $k_2$. En particular los primeros niveles aún no se expandieron al hacer esta cota. Se fija ahora $k_2$ tan grande que $c'_D2^{k_2/6}>2C_2+2$. El segundo término de (C7) queda en $C e^{-m}$.

Para comparar las esperanzas de los productos ya truncados, cada intervalo individual se escribe como resta de dos umbrales superiores y su violación como uno menos esa resta. El coste de expandir $\mathbf1_F$ y los primeros $k_2$ niveles es a lo sumo $2^{C_{k_1}m+\sum_{k\le k_2} n_k}$. En el resto basta (C5). Incluyendo todos los códigos, la suma de módulos de coeficientes de ortantes es $\le e^{C_3m}$, ahora sí con dependencia en $k_2$. Para $3e^m\le T^\zeta$ la diferencia entre las dos leyes de cada ortante está acotada por $C T^{-\zeta}/a$ por (E28). El coste total de las diferencias de probabilidades de los códigos conservados es pues
$$
 C e^{-m}+C e^{C_2m}K T^{-\omega}m^{3/4}
                 +C e^{C_3 m}T^{-\zeta}/a .
 \tag{C8}
$$
No se invocó una aproximación gaussiana condicionada a una casilla de masa pequeña. (C2) sólo se aplicó antes de tomar uniones, o pagando en (C7) un coste exponencial en $m$ que se absorbe a continuación.

### C.5. Emparejamiento y estimación final

Con todas las constantes anteriores fijadas, tomamos $m=\lfloor c_2\log T\rfloor$ con $c_2>0$ suficientemente pequeño para $3e^m\le T^\zeta$, $C_2 c_2<\omega/2$ y $C_3 c_2<\zeta/2$. (C6) y (C8) son $O_D(T^{-b})$ para algún $b>0$. Se emparejan muestras completas por el mínimo de las dos masas en cada código conservado y se completa con el producto de restos. Los eventos de código son disjuntos porque cada nodo tiene su única etiqueta según los anteriores. El fallo de compartir código tiene la cota requerida.

En la malla más fina hay $m2^K\ge m^2$ intervalos, de longitud $\le2D/m^2$. El módulo en cada intervalo de cada browniano es $\le a$ salvo fallo total $C_D m^2 e^{-c_Dm}$ por reflexión. Por (C2) el de las dos columnas verdaderas es $\le 2a$ fuera de esas excepciones. Se pagan por marginal después de emparejar. En código compartido la diferencia de valores en cada nodo es $\le2a$. Por tanto en toda la ventana es $\le6a$ por columna. Deshacer el uniforme y los signos cuesta $\le2a$ adicionales por columna. Adjuntar la pareja de equilibrio de BD por (E27) cuesta probabilidad $O_D(T^{-\omega}/a)$ a umbral $a$. Esto da (C1) disminuyendo $b$ si es necesario. Con los momentos de (E2), el coste en cada norma fija de la distancia uniforme también es $O_{D,p}((\log T)^{-1/2})$.

