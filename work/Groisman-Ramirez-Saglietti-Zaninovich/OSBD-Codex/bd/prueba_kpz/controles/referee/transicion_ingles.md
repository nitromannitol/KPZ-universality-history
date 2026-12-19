# Revisión independiente de la ley de una transición

15 de diciembre de 2026, Santiago de Chile (UTC−03). Relectura de los archivos 41 a 46 a las 13:01, tras cambios durante la revisión. Referencias pertinentes comprobadas de nuevo a las 13:04. Las líneas y huellas de abajo identifican esa versión.

## Dictamen y alcance

**No encontré una implicación sustantiva sin demostrar en la deducción encargada.** Aceptados los resultados internos que se enumeran abajo, el argumento da la igualdad de las medidas de pares y, para cada \(T>0\) y cada entrada determinista admisible por separado, la igualdad en ley de la salida en \(C_{\rm loc}(\mathbb R)\). Esta revisión termina en ese punto. Queda fuera de su alcance identificar varias salidas en un mismo campo, verificar la prueba completa de cada resultado anterior o certificar el artículo entero.

Leí el texto matemático y sus dependencias sin consultar otros informes ni documentación de seguimiento. Identifico los pasajes por número de archivo. Los puntos con mayor riesgo de circularidad son la localidad exacta, la recuperación del término cúbico sin exponenciales integrables de la corriente, el uso del historial y el paso desde las pruebas de barrera a una medida infinita.

## 41 y 42. Hipótesis de partida y localidad exacta

* Contrasté el uso de la regla de caminos de 01, la ley estacionaria de 03, las cotas espaciales de 13, la semilla y su encadenamiento de 15 y 16, los segmentos de 18, la convergencia y composición de 19 y 20, el confinamiento de 21 y las hipótesis de compresibilidad, límite browniano, curvatura y unidades de 36 a 39. Verifiqué la aplicación de esos enunciados. La revisión de sus demostraciones completas es independiente de este dictamen.
* Las constantes son locales uniformes en precios interiores. Se fija \(d>0\) antes de enviar \(S\) al infinito. Para \(T=dS\), las escalas se multiplican exactamente por \(d^{2/3}\) y \(d^{1/3}\). Al cambiar el precio en \(\ell m/(aT^{1/3})\), el término de Taylor dividido por \(D_T\) es \(-m^2-2m(y_0-x_0)+o(1)\), porque \(\ell^2=2a\sigma\). Al sumar el cuadrado de la separación queda \((y_0-x_0)^2+o(1)\). Puede depender del cuadrado el umbral finito de \(T\). La cota en el límite se obtiene con una constante común, suficiente para sumar las potencias de los pesos sobre la cuadrícula con orden mayor que ocho. Se usa \(H^+\) en la cota de momentos y \(H\) en la optimización.
* Con entrada independiente del futuro a precio \(p=r-2uD_T/L_T^*\), la deriva corregida es \(+2u\), la varianza límite por unidad es \(\ell\chi/\sigma^2=2\) y la media en el destino central es \(2a\sigma u^2/\ell^2+o(1)\). Para la integrabilidad uniforme se mueve el ancla inicial hasta el entero vecino a \(j-Tc(p)\), de orden \(O_u(T^{2/3})\). Así se aplica la cota estacionaria de 39 y cuesta \(O_u(T^{1/3})\) en norma por 13. Para las listas finitas, 21 confina todos los orígenes óptimos a escala \(T^{2/3}\) en probabilidad. La ley browniana de incrementos se extiende por continuidad. No hace falta acoplar simultáneamente varios precios.
* En 42, el diámetro de una salida de la banda de BD se mide desde el destino redondeado con error de una celda de red. El descuento es lineal en \(D\), mientras que la pérdida parabólica máxima dentro de la ventana consultada es \(D^{2/3}\). Hay margen entre los umbrales de las líneas 51 y 57–59. El control se aplica a la copia y al original. El camino interior conserva todas sus marcas, incluidas las usadas en retornos a una columna. Para grupos separados se conservan regiones disjuntas del mismo proceso de Poisson y se completan con ruido privado.
* Para el paisaje, la fila \(i\) y la abscisa \(w\) se recuperan con \(u=-i/n\) y \(z=(i+nw)/(2n^{2/3})\). Las filas intermedias de un salto múltiple se pueden incluir con recorrido horizontal nulo. Las extensiones hasta \(-1,2\) mantienen las duraciones de las cinco evaluaciones en \([1,2]\), incluso al cortar en \(u=0,1\). El centrado es aditivo. La pérdida de las parábolas está acotada abajo por \(\frac12((3/4)^2+1)D^2-D^2/16=23D^2/32\). La cota de DOV vence cualquier potencia de \(D\) tras tomar el límite a \(D,y\) fijos. Copiar incrementos en cada fila y reconstruir desde cero da la independencia de grupos y conserva todo premio interior.
* El registro numerable incluye densos con el destino exacto de cada consulta. La igualdad sobre cada ventana registrada es cerrada. Portmanteau proporciona la desigualdad en la dirección necesaria. La extensión se puede reconstruir evaluando límites sobre densos y la independencia se conserva por convergencia de leyes producto. Basta una cota por centro uniforme en la lista. Ningún paso exige que los acoplamientos para dos listas o dos radios sean compatibles.

## 43. Corrientes, pruebas borelianas y variación total

Para comparar \(H_L,H_{L'}\), se restringe la optimización a \([-L,L]\) y se trunca la corriente. Se puede conservar el núcleo completo, independiente de la entrada. Los incrementos adicionales de la inclinación gaussiana se integran entonces a uno. A grado fijo, todos los factores ajenos al evento excepcional tienen normas de crecimiento polinómico en \(L\).

El paso más delicado es la derivación en la diagonal. Bajo la densidad \(T_L(u,u)\), el incremento de \(-L\) a \(L\) menos \(4Lu\) es gaussiano centrado de varianza \(4L\). Dividir cada derivada de la densidad por la densidad da un polinomio de este incremento y de \(L\). La deriva de la entrada queda recortada en los extremos y es uniformemente \(2\)-Lipschitz para \(|u|\le1\). El error de la restricción común sigue siendo rápido **bajo cada ley inclinada**. Esta observación evita un coste exponencial en \(L\). Sumando entre radios comparables se obtiene convergencia en cada \(C^k\). Por la media con deriva, el límite es \(u^2\), con lo que se recuperan los coeficientes formales de \(\partial_zH(u,u;0)\).

En una y dos longitudes consecutivas se descomponen las inclinaciones normalizadas sobre vecindades de radio \(L/8\). Los grupos localizados son conjuntamente independientes. Restaurando luego la corriente verdadera dentro de cada esperanza se obtienen \(F(0,p)F(p,0)=1\) y \(F(0,p)F(p,q)F(q,0)=1\). La división formal es lícita por el término constante uno. La derivada parcial en \(p\) evaluada en la diagonal da \(J'/J=u^2\), de donde \(F(p,q)=\exp((p^3-q^3)/3)\).

En 43, líneas 130–177, las dos vecindades exteriores y el grupo central son independientes tras localizar. El factor exterior es \(\exp((-u^3+v^3)/3)\). En la esperanza central hay que completar la inclinación **antes** de restaurar la corriente. El texto sigue ese orden. La longitud del centro sólo aparece en una prueba acotada, cuyo cambio requiere fallo de igualdad. Con \(a=b\) hay una sola corriente central con coeficiente \(u-v\). El coste de la unión y Cauchy–Schwarz deja a lo sumo un factor lineal en el tamaño de la lista. La inversión de los factores exteriores no genera potencias adicionales del tamaño de la lista.

Para \(L=\sqrt Q\), las dos coordenadas laterales tienen norma de orden \(m\) a lo sumo \(C_m\sqrt L\). Los dos incrementos que se añaden quedan fuera de \([a-L,b+L]\) y son independientes de la terna localizada, aun cuando haya centros adicionales sin observar. Con varianza \(2(Q-L)\) por lado, la norma \(L^1\) de la derivada gaussiana de orden \(l\) es \(O_l(Q^{-l/2})\). El resto integrado cuesta \(O_m(Q^{-m/4})\). Las otras integrales son precisamente momentos laterales contra pruebas borelianas acotadas del centro. Esto justifica la variación total para listas crecientes sin suponer que los momentos determinen la ley.

## 44. Decisiones adaptadas

La sustitución \(w=h(x_0)\) bajo Lebesgue restringida da un uniforme independiente de los ruidos en ambas presentaciones. Se conserva este \(w\) incluso al sustituir \(Y(x_0)\) en la presentación negativa. En esa presentación las diferencias se leen con el signo cambiado. La salida inmediata de la visita inicial usa \(-V\), de ley de referencia \(\rho\) en coordenadas unitarias.

Para un itinerario determinista, cada visita usa incrementos en \([a_0-q,b_0+q]\) y auxiliares con centros en \([a_0,b_0]\). Una vuelta seguida inmediatamente de otra entrada deja todavía \(2q\) entre los centros más próximos. Las partes brownianas contiguas sólo comparten un extremo. El nivel absoluto común se cancela al tomar diferencias. La falta de entrada o salida sólo se permite en los extremos del historial. Esto cubre visitas de longitud central cero y el caso de parada inicial sin leer.

La factorización se usa antes de imponer las decisiones. Para un prefijo numérico fijo se restringe cada terna al evento de terminar de esa manera, medible con los datos entregados hasta entonces. Todos los finales posibles se pueden probar sobre la misma malla localizada y particionan el espacio. En particular, la decisión de volver precede a la observación del incremento de vuelta. Para cada itinerario, multiplicar el producto de las leyes libres por los indicadores reconstruye su integral iterada. Esta verificación evita atribuir independencia tras condicionar en un prefijo de probabilidad pequeña. Son a lo sumo \(2(N+1)\) finales por operación y \(N+2\) operaciones. Comparar primero los dos procedimientos con la misma ley de historial desagrupado da el coste de 44, líneas 140–149.

## 45. Contactos opuestos y tasa

En la primera columna los incrementos orientados hacia afuera desde \(x\) tienen ley producto en toda partición finita. Las dos condiciones son monótonas en sentidos opuestos. La desigualdad de producto pasa al continuo eligiendo máximos de cada barrera semicontinua en celdas cerradas cada vez más finas. Así se detectan picos aislados aunque queden fuera de los racionales.

El desplazamiento triangular con meseta cambia la energía en \(2(6/\alpha)^2\alpha^2=72\). Para varianza dos la norma de la densidad en grado \(p\) es \(e^{18(p-1)}\). Reanclar en cero sólo cambia por una constante el problema de maximización. La mejora de \(6\alpha\) supera el margen de \(5\alpha\), y el solapamiento de las ampliaciones es acotado. Al promediar en la posición, cada celda contribuye una longitud a lo sumo \(\alpha^2+2q\). El producto de las dos cotas usa la independencia de los dos traslados horizontales.

En la regla de lectura, la condición omitida en la celda actual fue certificada por el paso previo, tanto si se leyó como si se cambió de columna. La falta de seguridad que provoca rechazo con las dos restricciones válidas impone simultáneamente \(E_x,F_x\) y dos intervalos de longitud \(4\alpha\) para \(u,v\), determinados por \(a,b,h\). No se condiciona en el itinerario. Los dos traslados verticales independientes aportan el factor adicional \(O(\alpha^2)\). El error de aproximar las restricciones continuas a escala \(\lambda^2\) afecta a dos umbrales globales, de modo que se paga una sola vez.

Con \(p=50\), \(M\lambda^2=\lambda^{1.98}\) y el término \(MN\alpha^6(1+L/\alpha^2)^{2/p}\) tiene exponente \(2.94-1-0.02-0.0396=1.8804\). Ambos permiten \(9/5\), equivalente a \(d^{6/5}\). Los errores rápidos sobreviven a las uniones polinómicas sobre la malla.

## 46. Intercambio, medida infinita y entradas deterministas

En la presentación negativa, \(h=-z-\beta\) tiene medida \(\mu\). La restricción \(-P_d(-h)\ge F\) equivale a \(h\ge P_d^\top F\). Para la positiva la restricción superior es \(h\le-P_d^\top(-G)\). Al transponer una composición actúa primero el último tramo. De ahí que una franja inicial independiente de longitud \(d\) dé los dos términos del intercambio, cada uno con las mismas leyes de \(F,G\). La duración cero usa la identidad, incluso para una lista de picos.

Se puede trasladar cada forma por separado en ley, pues las formas se generan independientemente. Se recorta la forma antes de trasladarla. Sobrevive al menos una oferta diagonal por barrera, también cuando \(s=0\) o \(s=T-d\). Por esas dos ofertas, incluso tras el recorte espacial, \(|z|\le CV\) con \(V\) independiente de la coordenada de Lebesgue. Para \(V\le L^{1/2}\) la parábola domina en la zona omitida y el nivel en \(x_0\) tiene módulo a lo sumo \(C'L^{5/4}<M\). El resto tiene coste de masa \(O(\mathbb E[V\,\mathbf1_{\{V>L^{1/2}\}}])\). Se usa uniformidad de momentos para cada tiempo determinista, suficiente para sumar. La telescopía con los mismos cuatro desplazamientos deja \(CTd^{1/5}\). La fórmula de longitud positiva y la dominación local en los desplazamientos permiten evaluar después en cero.

Los \(D_n\) son invariantes por \(\iota\), tienen masa finita y agotan los pares continuos. En cada uno bastan las intersecciones de semiespacios de evaluación racional de ambos signos prescritos. Se puede dejar en una columna sólo la restricción de \(D_n\). Se obtiene la medida de pares por unicidad finita y agotamiento. La repetición con dos copias de \(R\) demuestra la reversión sin presuponerla.

Las bolas de la norma ponderada en \(\mathcal C_*\) son borelianas, tienen masa finita por la evaluación en cero y masa positiva por aproximación poligonal y control de las prolongaciones independientes. La parábola confina uniformemente los orígenes para una bola acotada de entradas y un compacto de destinos. Se puede promediar sobre bolas decrecientes y usar continuidad y convergencia acotada para cada centro. Las aproximaciones descendentes de los picos y las listas crecientes densas en el dominio de una entrada continua recuperan la salida en ley. Esta última operación sólo requiere una entrada por vez.

## Omisiones y precisiones sugeridas

No identifiqué una reparación matemática necesaria. En 45, líneas 139–150, sería útil explicitar que **toda** certificación, incluso la de la celda siguiente, usa el mismo \(w_x\) ya observado. En 44, líneas 121–123, conviene leer la cancelación como ausencia de un dato separado de nivel absoluto. La visita inicial negativa sí contiene diferencias del tipo \(\widehat Y(y)-\widehat Y(x_0)\). Las dos precisiones evitan interpretaciones erróneas sin alterar las estimaciones.

## Fuentes externas contrastadas

* [Dauvergne, Ortmann y Virág, arXiv:1812.00309v7](https://arxiv.org/pdf/1812.00309v7), definición 10.1, lema 10.2, proposición 10.6 y teorema 10.9. Verifiqué la composición simultánea, las simetrías, la escala y los exponentes \(12,3/2,4/3\) de la cota. La independencia de restricciones se deduce subdividiendo listas finitas en incrementos y tomando supremos racionales. Los teoremas 1.5 y 11.1 y las ecuaciones (112)–(113) dan las filas \(-\lfloor ns\rfloor\), la abscisa \(s+2xn^{-1/3}\), el centrado y la convergencia uniforme sobre compactos usados en 42.
* [Busani, Seppäläinen y Sorensen, arXiv:2203.13242v8](https://arxiv.org/pdf/2203.13242v8), §§2.1, 2.3, 2.4 y teorema 2.1. Su difusividad \(\sqrt2\) significa varianza dos, su deriva es \(2u\) y la invariancia exige independencia del horizonte respecto del paisaje futuro. El manuscrito impone independencia respecto del paisaje entero. La media absoluta se prueba por separado en 41 mediante aditividad y el error \(O(t^{1/3})\), sin independizar el perfil reanclado de su nivel.
* Las fichas de [DOV v7](https://arxiv.org/abs/1812.00309v7) y [BSS v8](https://arxiv.org/abs/2203.13242v8) confirman metadatos y DOI. La numeración matemática se cotejó con estos PDF de arXiv.
* [From planar first-passage percolation to the directed landscape, fuente archivada 20261213T175129Z](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T175129Z/landscape.tex), líneas 331–342. La subsección sobre el factor cúbico obtiene \(tz^3/3\) a partir de una corriente cuadrática. Es un antecedente de la idea. El argumento formal y la comparación en variación total se justifican en 43. Verifiqué el texto en el fuente del archivo y la existencia del PDF por respuesta HTTP 200.

## Huellas SHA-256 de la relectura

Rutas relativas a la raíz del manuscrito. Los archivos 41 a 46 se leyeron completos. Para los restantes archivos numerados se controlaron los pasajes relevantes a esta deducción.

~~~
558d9d9a4f3ec6152fe0e934c07a7f29bc7096faf9ab85bf337d7016215bcd09  BD_KPZ.tex
6a786ce1c0f8e781f6c3d6d2ec9db0a0ac006c56d014927acbdf52f584996235  references.bib
27b66cbc66aa9747f83b457a235c04207637da8b9bf1e84d7f22cbf995776acf  sections/41_fields.tex
41733761b8eed482061016ff8635f66f6f5ab180cafef3af03bbb97c8665ae4c  sections/42_locality.tex
6f51756598ecbf3a469f261d813ee5d02db5a9bd93a5a96f31284772972cc609  sections/43_currents.tex
34771e48036090cf4770882d99abd942916c7253158f9e6ff87fedeb64abdcef  sections/44_reading.tex
d19c41f8c96324df1e76d99fdf1fc2e5554d58543c1c75b803a20b7bb49511c1  sections/45_barriers.tex
0a5284bef81295b90ebdb045079f826ffe442b165143f8a2c4db93cac4999fb5  sections/46_transition.tex
16e0356a7f72e4ef373cafcd25e0388452f7ae1c2341d24511ab9c8390471609  sections/01_clocks.tex
cc5dd1c0835ada40052046d02d7dc5d2903387c488d0887f020d06a6a2cc3c16  sections/03_stationarity.tex
789f6b40c181052e8feb4d0c2d6a6f122329145e1a4536cacf3a13cf4ce2af52  sections/13_spatial.tex
485042b456aceab2aff789bb57ff37a1bc6002c03a3abdd6f337aeb2413be96f  sections/15_seeds.tex
71fb39848d2ad2345c04fe15326d6dfc2a218a62ed3d7d0019183dcbc1af4baf  sections/16_zeros.tex
f3b407ed8fcaddd902850a3f4d17c69abf2187164c6e681b06dc191d7efe1ba5  sections/18_segments.tex
3fc5d12db53da503692f396351133436276ce800e3809d51e98eb336bedf3167  sections/19_compactness.tex
0d3307c9e4b8a52933398f61f67db2b07936ff10923627e1a609a0ee0855ffce  sections/20_geodesics.tex
8bd30a6a62f7268225805dabcbe9ababc6aff1167f03efab4408ed7fab13435e  sections/21_branches.tex
39c56f81fe3422f06306059067e4a5365af56335bb9d114c2c771173192eb0ba  sections/36_compressibility.tex
49e1b4cf3b03b549fb7f7976133e63bcd3223ee291c91625bd4237104f6bdbfa  sections/37_brownian.tex
cbe0178afde31dd270a956acf7601335d265b956a3e66fb0bb1a9f6cd78cbe11  sections/38_curvature.tex
ea5e533b46230df7ad3afe0a4a17a00fc6567c70d944fa353520a342a31a6218  sections/39_exponents.tex
~~~
