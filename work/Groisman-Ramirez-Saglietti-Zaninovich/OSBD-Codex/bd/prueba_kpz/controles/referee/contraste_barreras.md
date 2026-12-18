# Dictamen independiente sobre la comparación por barreras

**15 de diciembre de 2026.** Revisé a ciegas los archivos de las §§41–48 de `historial/identificacion_20261215_1456` y las formulaciones de sus insumos internos. Los números de línea corresponden a los archivos de esa copia.

**Dictamen favorable para esta parte de la prueba, condicionado a los insumos de deposición.** No encontré una laguna que invalide la comparación, el paso a picos o la recuperación de la ley conjunta. La conclusión sobre el modelo completo sigue dependiendo de las pruebas anteriores de compacidad, estacionariedad, fluctuaciones espaciales, curvatura y localización. Aquí comprobé el encaje de sus enunciados y las normalizaciones. No hice una nueva demostración de esos resultados anteriores.

En esta versión la derivación ocurre en una serie formal y en un cambio gaussiano de media. La comparación temporal usa diferencias finitas de masas. El itinerario adaptativo se trata mediante probabilidades de historias con elecciones prefijadas. No identifiqué un generador infinitesimal, un dominio de tal operador que deba cerrarse, ni una aplicación del teorema de parada a una trayectoria elegida con información de ambos lados.

## 1. Hipótesis de entrada y localización exacta

En §41, para $T=dS$ y **el mismo precio** $r_S$, las unidades de §39 satisfacen $D_T=d^{1/3}D_S$ y $L_T^*=d^{2/3}L_S^*$. El sitio redondeado coincide en ambas lecturas. Las propiedades temporales y la composición proceden de los teoremas de §§19–20. El control que descarta la falta de acceso en compactos permite usar el observable con piso para los momentos y el núcleo crudo para la optimización.

Para una caja de desplazamiento $m$, al escribir $\delta=\ell m/(aT^{1/3})$ se obtiene

$$
\frac{T[v(r+\delta)-v(r)]-\delta(j-i)}{D_T}
=\frac{\ell^2}{a\sigma}\bigl(m^2/2-m(m+y_0-x_0)\bigr)+o(1)
=-m^2-2m(y_0-x_0)+o(1).
$$

La corrección parabólica deja $(x_0-y_0)^2+o(1)$. Se aplica la cota de semilla con el encadenamiento de §§15–16 en una caja de tamaño acotado luego de trasladar su esquina. Se puede ampliar ligeramente el compacto interior de precios. El umbral en $T$ depende de la caja y de $d$, mientras que la constante que queda en el límite es uniforme. Esta distinción evita pedir convergencia uniforme en desplazamientos macroscópicos no acotados.

Para el flujo, $p=r-2uD_T/L_T^*$ da la deriva $+2u$ y la varianza $\ell\chi/\sigma^2=2$ en el límite de §37. La cota simultánea de orígenes de §21 a precio $p$ sirve porque $T|c(p)-c|=O_u(T^{2/3})$. Para pasar la media a $y=0$, §39 controla el incremento desde el sitio inicial cercano a $j-Tc(p)$ y §13 el traslado de ese sitio hasta cero, de orden $T^{2/3}$ en espacio. La parte cuadrática de la media es $2a\sigma u^2/\ell^2=u^2$. La entrada estacionaria es independiente de la franja futura. El argumento es para cada sucesión determinista de precios en un compacto interior.

En §42 la igualdad puntual de las lecturas locales es indispensable para los tests borelianos. La mera cercanía uniforme de los campos no bastaría. Verifiqué tres posibles fallas.

* En deposición, el eje pasa por el sitio terminal determinista. Salir del tubo de radio $D$ obliga a pagar al menos $kD-O(1)$ en la cota simultánea de §18, después del cambio acotado de unidades. El piso de comparación en la ventana de radio $D^{1/3}$ cuesta $D^{2/3}+O(V D^{1/12})$. La brecha entre $-kD/3$ y $-kD/2$ permite transferir la estimación a los campos crudos. Se aplica el control a la copia y al original por separado. Una trayectoria confinada usa las mismas marcas incluso al volver a un sitio, por la definición de §1. No se condiciona el ambiente a que una trayectoria dada sea óptima.
* En el modelo browniano, $(u,z)=(-i/n,(i+nw)/(2n^{2/3}))$ reproduce exactamente la fila y la abscisa. El corte en esa fila conserva el centrado aditivo. Las extensiones hasta $-1$ y $2$ llevan todos los campos comparados a intervalos de duración entre uno y dos. La pérdida mínima es $\frac12((3D/4)^2+D^2)-(D/4)^2=23D^2/32$. El supremo se toma sobre un compacto determinista antes de usar convergencia. Se conservan incrementos de cada fila en la región común. Conservar niveles anclados podría introducir dependencia entre tubos.
* Para una lista finita fijada antes del límite, las igualdades en el registro numerable forman un cerrado. Portmanteau da la desigualdad en la dirección requerida. La extensión continua medible conserva las independencias de grupos. La ley de cada copia es marginalmente la correcta. No se exige una única realización para todos los radios, duraciones y listas.

## 2. Derivación, cociente cúbico y variación total

En §43, líneas 44–135, comprobé en particular el intercambio entre derivación y límite. La convergencia puntual de las medias inclinadas sería insuficiente. Si $G_L=T_L(u,u)$, el cociente $G_L^{-1}\partial_u^jG_L$ es $j!$ veces el coeficiente de $t^j$ en

$$
\exp\{t(\Delta_{-L,L}\beta-4Lu)-2Lt^2\}.
$$

Bajo $G_L$, la variable centrada tiene varianza $4L$. Por eso $\|G_L^{-1}\partial_u^jG_L\|_{L^2(G_L\,d\mathbb P)}\le C_jL^{j/2}$. Para $L\le L'\le2L$ se usa **la misma** corriente restringida y recortada en $[-L,L]$. Las dos medias restringidas coinciden como funciones de $u$. Las colas de la diferencia con la corriente entera siguen siendo rápidas bajo ambas inclinaciones porque la modificación del perfil es $2$-Lipschitz para $|u|\le1$. Cauchy–Schwarz y la suma diádica dan convergencia en cada $C^j$. Solo se necesitan los coeficientes en cero. No se requiere una función generadora analítica de la corriente.

La independencia tras localizar en los extremos de uno y dos intervalos da $F(0,p)F(p,0)=1$ y $F(0,p)F(p,q)F(q,0)=1$. Las inversas existen por término constante uno. De $F(p,q)=J(p)/J(q)$ y $H(p,q,0)=1$ sale $J'(u)/J(u)=u^2$. El factor de los extremos **externos** en el test central es $\exp((-u^3+v^3)/3)$, lo cual deja el signo opuesto al resolver para la terna. En el caso $a=b$ la corriente central entra con coeficiente $u-v$ y se conserva la identidad.

El test de las observaciones centrales puede ser discontinuo. La localización previa de todos sus puntos lo cambia solo en la unión de fallas de igualdad. Los incrementos de longitud $b-a$ aparecen dentro del test acotado. Así se mantiene la uniformidad en esa longitud. Para pasar a variación total en §43, líneas 190–228, las dos extensiones de longitud $Q-\sqrt Q$ son independientes de la terna localizada, ya que esta usa solo incrementos interiores y auxiliares independientes del browniano. Con $L=\sqrt Q$ el momento de orden $m$ de los lados es $O_m(L^{m/2})$. El resto integrado de Taylor es $O_m(Q^{-m/2}L^{m/2})=O_m(Q^{-m/4})$. Las derivadas integradas contra el test producen funciones borelianas acotadas del centro, de modo que basta la identidad de momentos mixtos. Este paso evita toda hipótesis de determinación por momentos.

## 3. Elecciones que dependen de las observaciones

El riesgo principal en §44 sería suponer que la corriente en la próxima posición aleatoria es independiente de lo ya leído. La prueba puede verificarse directamente sin esa premisa. El cambio de variable de Lebesgue produce $w$ uniforme e independiente del ambiente aun en la presentación negativa. Al localizar, se reemplaza también $Y(x_0)$ manteniendo $w$ fijo.

Para un itinerario prefijado, una visita completa usa incrementos de entrada en $[a_0-q,b_0+q]$ y auxiliares con centros en $[a_0,b_0]$. Otra visita puede empezar de inmediato tras el retorno. Aun entonces sus centros distan al menos $2q$, mayor que $2\lambda D$, y los intervalos de incrementos solo se tocan en un extremo. Las extensiones de visitas sin entrada o sin retorno caen del lado donde no hay otra operación. En particular, una visita inicial negativa que vuelve de inmediato usa el negativo del tercer escalar y recibe la ley $\rho$ en unidades escaladas.

Si $\pi_e$ es la ley de la terna para un final fijo y $I_e$ el indicador de las elecciones, el peso del historial es la integral del producto de estos indicadores contra el producto de las leyes a itinerario fijo, más la ley inicial de $w$. Al sumar los finales posibles desde un prefijo, los indicadores forman una partición en una única malla localizada. Así se obtiene un núcleo de probabilidad en cada paso, sin dividir por la probabilidad del prefijo. La contracción posterior cuesta a lo sumo el número de pasos por el número de finales de cada visita. Esto explica el factor cuadrático y descarta una pérdida exponencial en el número de itinerarios. Con $H=O(\lambda^{-6.01})$, $N=O(\lambda^{-1})$ y $D=\lambda^{-0.005}/8$, el error sigue siendo rápido.

## 4. Barreras opuestas

En §45, líneas 39–114, los eventos de contacto son funciones monótonas en sentidos contrarios de los incrementos de una **sola** columna orientados hacia afuera de $x$. La independencia es la de los incrementos brownianos en tramos disjuntos de ambas ramas. La reducción a conjuntos numerables requiere incluir máximos de cada barrera en las celdas cerradas. Probar solo en racionales perdería un pico aislado irracional. La semicontinuidad y la continuidad del perfil justifican la reducción elegida.

La perturbación de altura $6\alpha$ que decae en dos tramos de ancho $\alpha^2$ tiene energía $72$. Para varianza dos, la norma $L^p$ de la densidad es $e^{18(p-1)}$. El reanclaje no altera los maximizadores. Cada intervalo de casi máximos cubre posiciones iniciales de longitud a lo sumo $\alpha^2+2q\le3\alpha^2$. El solapamiento acotado de las ampliaciones y Hölder dan el factor $(1+L/\alpha^2)^{1/p}$. La asociación con signos opuestos se aplica con ambas traslaciones fijas. El producto de cotas promediadas requiere después la independencia de $a,b$.

En §45, líneas 119–195, el certificado de la operación anterior cubre la prueba omitida en la celda actual. El chequeo hacia adelante usa el mismo valor observado $w_x$ y el control de oscilación en dos celdas. El caso de inicio está cubierto por el margen vacío y el final por la celda ficticia. En una falsa negativa con buenas oscilaciones y ambas restricciones válidas se deduce

$$
u\in[h(x)-S_x-3\alpha,h(x)-S_x+\alpha],\qquad
v\in[h(x)-I_x-\alpha,h(x)-I_x+3\alpha].
$$

Estos intervalos y los eventos $E_x,F_x$ dependen solo de $a,b,h$. Se eliminó el itinerario antes de promediar en las dos alturas. Esto aporta el factor adicional $\alpha^2$. La discretización vertical desplaza dos umbrales globales a lo sumo $\lambda^2$, sin multiplicar por el número de subintervalos.

Con $p=50$ obtuve $M\lambda^2=\lambda^{1.98}$ y

$$
MN\alpha^6(1+L/\alpha^2)^{2/p}
=O(\lambda^{-0.02-1+6(0.49)-0.99(2/50)})
=O(\lambda^{1.8804}).
$$

Ambos términos permiten $O(\lambda^{9/5})=O(d^{6/5})$ en masa, con el factor $2M$ ya restaurado. La cota es promediada sobre cuatro traslaciones independientes en intervalos fijos de longitud positiva. La igualdad puntual se recupera más adelante.

## 5. Inversión y cierre de los datos iniciales

En §46, usar $h=-z-\beta$ en la presentación negativa convierte la restricción inferior en $h(x)\ge P_T(x;y)+F(y)$ para todo par. De ahí sale el signo positivo de $P_T^\top F$. En el intercambio se separa la franja **inicial** de duración $d$ porque la transpuesta actúa primero con la final. Los dos perfiles exteriores son independientes y sus traslaciones espaciales se pueden realizar por separado en ley.

El corte espacial se hace antes de trasladar los perfiles. Para $s=0$ o $s=T-d$ sobreviven los picos respectivos. Para toda duración positiva basta un punto de la lista con oferta diagonal. Los dos puntos acotan los niveles admisibles por $C V$ aun tras el corte. Si $V\le L^{1/2}$, la pérdida cuadrática domina el crecimiento de orden $L^{1/2}(1+|x|)^{3/4}$ fuera de la ventana y $|h(x_0)|=O(L^{5/4})<M$. La cola restante es rápida en masa. El control es uniforme para cada $s$ determinista, suficiente para la suma discreta.

Sumar con las mismas cuatro traslaciones produce $O(Td^{1/5})$ para un lado izquierdo independiente de la partición. La continuidad en las traslaciones de las masas para picos, con dominación integrable, permite evaluar en cero. Sobre $D_n$ las restricciones en cero dan finitud y permiten omitir restricciones adicionales en cualquiera de las columnas. El sistema de intersecciones racionales determina las dos medidas allí. La comparación de dos copias de la referencia prueba su reversibilidad.

El paso de la igualdad de medidas a un perfil determinista utiliza el soporte pleno en el espacio ponderado $C_*$. En una bola de ese espacio el crecimiento lineal queda acotado uniformemente y la parábola confina los maximizadores sobre destinos compactos. La continuidad resultante permite promediar sobre bolas y reducir el radio. Los conos truncados decrecientes tratan los picos. El paso a perfiles de crecimiento lineal general usa otra aproximación creciente por listas densas de picos. Esto es importante porque un perfil con deriva lineal no nula queda fuera de $C_*$. Cada paso identifica una entrada a la vez.

## 6. Enlace con la identificación conjunta

Las §§47–48 respetan esa última limitación. Las distribuciones de las columnas se recuperan con picos de altura opuesta a los umbrales. La composición a tiempos fijos resulta de ordenar dos variables de la misma ley, usando una fila y una columna de franjas independientes. La continuidad y el confinamiento extienden la igualdad a todos los extremos espaciales en esos tiempos.

Verifiqué en particular los dos usos de independencia que podrían fallar al elegir un punto de máximo. En §47 se acopla a celda determinista y se eliminan las condiciones de éxito una vez usadas las desigualdades. La rama de deriva mayor hacia la izquierda y la de deriva menor hacia la derecha usan incrementos disjuntos en la representación de dos perfiles. En §48 el evento de incompatibilidad depende solo de los datos exteriores. La igualdad marginal condicional de cada $V_i$ permite cancelar el término lineal sin condicionar al buen comportamiento de la franja intermedia. En los exteriores compatibles se consulta únicamente $P H_k$ y la coincidencia de incrementos se propaga por extremos comunes de celdas cerradas.

Después de reescalar por $u^{14}$, las derivas de las cotas brownianas están acotadas por $u^{-2}$. El orden de dos movimientos en una rama y de tres en la otra aporta $h^4$. El costo por unión es $O_\gamma(\lambda^2u^{72}\lambda^{-1}u^7)=O_\gamma(\lambda^{0.921})$. Al relajar a $\lambda^{0.9}$ y multiplicar por $\alpha^2$ resulta $\lambda^{1.892}$, sumable sobre $O(\lambda^{-3/2})$ pasos. Se deja $\gamma$ fijo durante la suma. La última franja cuesta $O(\gamma^{1/3})$.

La igualdad conserva todos los brownianos iniciales, de modo que se puede aplicar el cambio de media para cada $W$ fijo tras obtener la igualdad exacta. En la perturbación de §48, las zonas ascendentes recorridas tienen longitud total a lo sumo uno porque los picos se mueven hacia la izquierda al bajar de índice. El tramo entre $x_i$ y $\min(p_1,x_i+1)$, si existe, tiene pendiente $-2W$ en todas las filas disponibles. Esto también cubre orígenes repetidos y destinos desordenados. Queda identificada la ley de cada lista de la hoja y después la del campo por la composición y la independencia temporal.

## 7. Fuentes primarias y precisiones editoriales

* En [Dauvergne, Ortmann y Virág, versión 7, §§10–11](https://arxiv.org/pdf/1812.00309v7#page=53) verifiqué la definición 10.1, las simetrías del lema 10.2, la existencia y unicidad del teorema 10.9, la cota de la proposición 10.6 y las coordenadas y el acoplamiento de (112)–(113) y del teorema 11.1. El lema 10.4 se usa en tiempos diádicos cero y uno, en los que su parámetro temporal vale cero. La desigualdad espacial también figura como (104).
* En [Busani, Seppäläinen y Sorensen, versión 8, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) comprobé que la invariancia es conjunta tras reanclar y exige independencia entre la entrada y el paisaje futuro. [La fórmula (D.1), la definición D.1 y la observación D.2](https://arxiv.org/pdf/2203.13242v8#page=63) fijan el orden de la transformación, varianza dos y deriva $2\xi$. Se usa la invariancia del paisaje de referencia. No se presupone invariancia conjunta para el candidato.

Como refuerzo editorial, en §42 se puede indicar que la salida browniana implica que el supremo medible de la diferencia de los cinco campos en el compacto de la extensión es no negativo. Si se desea medir la salida en sí, para $n$ fijo se parametrizan las trayectorias por sus abscisas ordenadas de salto en un compacto y se reemplaza la salida estricta por la unión de salidas con margen $1/m$. En §44 conviene explicitar que los datos fijos de la regla son deterministas o se fijan por condicionamiento independiente, como se hace en §45. Estas precisiones no exigen nuevas estimaciones.
