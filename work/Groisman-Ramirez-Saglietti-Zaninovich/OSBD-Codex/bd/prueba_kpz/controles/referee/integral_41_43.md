# Dictamen independiente sobre las secciones 41 a 43

15 de diciembre de 2026, Santiago de Chile. Versión revisada en `prueba_kpz/historial/articulo_20261215_1311/`, páginas impresas 145 a 152. Verifiqué los 57 archivos enumerados en `SHA256.txt`. El SHA-256 de `BD_KPZ.pdf` es `f28781231fdcb97f35dc76f9d9ccba97d440ee287e7920902c2ed3fcb9e997c9`. Las líneas que cito corresponden a los archivos TeX de ese corte.

## Veredicto y alcance

**Las proposiciones 41.1 y 43.1 se deducen de los insumos que invocan.** No encontré un resultado falso ni una laguna sustantiva en estas tres secciones. No propongo una reparación de sus enunciados. Al final indico tres precisiones de exposición que facilitarían una verificación independiente.

Reconstruí la deducción desde los resultados anteriores del artículo y repasé los argumentos que dan las cotas y convergencias usadas directamente. El dictamen sobre BD queda sujeto a la validez de esos resultados anteriores. En particular no certifica de manera independiente toda la construcción de la respuesta estacionaria de §§23–36 ni la identificación final de §§44–48. Revisé también qué exigen a estas proposiciones las secciones posteriores. La parte relativa al paisaje de referencia se puede verificar directamente con las versiones indicadas al final.

El alcance es cualquier sucesión determinista de precios en un compacto interior, incluso si pasa por cero. La ley de muestreo en BD es la de los relojes ordinarios de Poisson de tasa uno, con entrada estacionaria independiente cuando se la usa. El control de (41.3) es uniforme en la ubicación de cada cuadrado y en cada duración determinista. Es importante distinguirlo del control de un único supremo sobre todas las ubicaciones o todas las duraciones. En (41.5) el acoplamiento se hace para una lista finita determinista completa, con cota por centro. En (43.2) la dependencia del error respecto de la cantidad de puntos de la sublista es lineal y la longitud del intervalo intermedio puede ser arbitraria.

## 1. Qué requiere el límite de BD

### Dependencias y orden lógico

* La regla de §1 permite ignorar marcas. Los pesos se suman a lo largo de listas admisibles, aun si vuelven a un sitio. La propagación usa $H$, con valor $-\infty$ sin acceso. $H^+$ sirve para las cotas de momentos.
* De §3 se usa exactamente $\mathbb E[h_j(T)-h_0(0)]=Tv(p)-pj$ bajo $\nu^p$, y la invariancia espacial y temporal de los gradientes. Es una identidad para sitio y tiempo deterministas. Sale del flujo por compensación y de la media $p$ de $\eta_i=h_{i-1}-h_i$.
* Los insumos cuantitativos son (13.1), (15.1) con el encadenamiento de §16.1, (18.2) y (21.7). Para la última cota sólo hace falta controlar los orígenes a destino fijo. El argumento previo a (21.7) domina la oferta en escala $B_T$ por $V_2-kD+C V_0(1+D)^{3/4}$ y da una oferta inferior $-V_1$. Esto efectivamente acota el diámetro de **todos** los ganadores en cada momento fijo. Ni el conteo posterior de ramas ni una regla para romper empates son necesarios.
* Los teoremas 19.1 y 20.2 dan continuidad, simetrías, independencia y composición simultánea. La independencia se pasa primero en listas finitas de valores crudos en intervalos deterministas. Una interpolación puede usar relojes más allá del borde de un intervalo. Su error local uniforme en probabilidad permite descartarla aquí. La composición de §20 se basa en la penalización transversal de §18, que da confinamiento en una realización de convergencia local uniforme. El corte de un optimizador discreto proporciona un maximizador en el límite y concatenar competidores da la desigualdad en la otra dirección. No se requiere que el optimizador sea único.
* El teorema 37.1 da el límite espacial de las alturas corregidas en equilibrio con precio variable. La continuidad y positividad de $\chi$ provienen de (36.4). La regularidad y positividad de $a=v''$ se usan a través de §§38–39. El paso de la comparación de máximos de §37 a la curvatura de §38 se hace en volúmenes finitos con una entrada browniana independiente. La comparación usa la ley de equilibrio y las escalas intrínsecas, sin presuponer la ley del paisaje límite.
* Revisé las referencias internas entre secciones. La única remisión de LaTeX hacia una sección posterior que identifiqué en §§1–40 es la de §19 al apéndice B para la medibilidad. El análisis de las implicaciones directas concuerda con ese orden. En particular la parte de §41.2 sobre envolventes deriva de (41.3) sola. El argumento de §41.3 para obtener (41.3) usa cotas de semillas previas, y el de §41.4 usa las simetrías y el control de DOV. Se puede por tanto probar (41.3) en ambos modelos antes de usar una envolvente o intentar probar (41.5).

### Cambios de escala y de precio

En §41.3, líneas 102–133, se fija $d>0$ y se hace tender $S$ a infinito con $T=dS$. Con el precio actual $r=r_S$ fijo dentro de cada experimento, los campos crudos satisfacen exactamente

$$
A_T(x,0;y,1)=d^{-1/3}A_S(d^{2/3}x,0;d^{2/3}y,d).
$$

En efecto $L_T^*=d^{2/3}L_S^*$, $D_T=d^{1/3}D_S$ y se redondean los mismos dos sitios. Las mallas de interpolación pueden ser distintas. El teorema 19.1 permite pasar por el campo crudo en cualquier compacto de duraciones positivas. Esto da la ley límite de $\mathcal K$ para ese $d$ sin invocar autosimilitud del candidato. Una extracción ulterior en que converge $r_S$ conserva la ley límite ya fijada.

Sea $m=y_*-x_*$ y $\eta=y_0-x_0$, con $|\eta|\le1$. Entonces

$$
j-i=cT+\ell T^{2/3}(m+\eta)+O(1),\qquad
\delta=\widehat r-r=\frac{\ell m}{aT^{1/3}}.
$$

En un compacto ligeramente mayor, $c(r+\delta)=c+a\delta+O(|\delta|^{1+\beta})$. Se obtiene $(j-i-Tc(\widehat r))/L_T^*=\eta+o(1)$. Para **volver** del centrado en $\widehat r$ al original hay que sumar

$$
\begin{aligned}
\frac{T[v(r+\delta)-v(r)]-\delta(j-i)}{D_T}
&=\frac{aT\delta^2/2-\delta\ell T^{2/3}(m+\eta)}{\sigma T^{1/3}}+o(1)\\
&=m^2-2m(m+\eta)+o(1).
\end{aligned}
$$

El último paso usa $\ell^2=2a\sigma$. Tras sumar $(x-y)^2$ queda $\eta^2+o(1)$, de módulo a lo sumo $1+o(1)$. Los signos de (41.8) son correctos.

Para la parte aleatoria se traslada el sitio inicial de la esquina a cero. El nuevo intervalo de orígenes, en unidades intrínsecas a $\widehat r$, tiene longitud acotada ya que $L_T^*/R_T(\widehat r)$ está acotado. El intervalo de destinos respecto de $c(\widehat r)T$ también queda acotado por la primera igualdad y por la longitud del intervalo de orígenes. Asimismo $B_T(\widehat r)/D_T$ está acotado. Los cocientes entre escalas de un mismo tipo en precios $r,\widehat r$ tienden a uno. Para las comparaciones entre escalas intrínsecas y finales basta comparabilidad.

En una caja fija el costo en norma $p>4$ de los máximos de incrementos en nivel diádico $j$ es $C_p2^{(2/p-1/2)j}$ por (15.1). La suma converge y las normas menores se obtienen por monotonía. Así se controla el supremo con piso a precio $\widehat r$. El acceso simultáneo con probabilidad tendiente a uno basta para pasar al límite momentos truncados del supremo crudo. El umbral en $S$ sí puede depender de $m,d$ y de la caja original. La constante final depende del compacto interior y del orden del momento. Esto justifica la uniformidad de (41.3) incluso cuando luego se escogen cuadrados muy lejanos o $d$ muy pequeño **en el campo límite**.

### Envolvente, entrada inclinada y media

Para (41.6) se pesan los supremos de los cuadrados de una cuadrícula centrada en el ancla por $(1+|i|+|j|)^{-1/4}$. La suma de sus momentos de orden $p$ es finita para $p>8$. Escoger órdenes arbitrariamente grandes controla todas las normas. Al deshacer el escalamiento aparece $t^{1/3}t^{-1/6}=t^{1/6}$ en la parte que crece en las coordenadas, de modo que (41.7) permanece uniforme a duración pequeña. La penalización cuadrática confina en compactos las optimizaciones tanto del núcleo como de su transpuesto para entradas continuas de crecimiento a lo sumo lineal.

Para $h=\beta+l$ y $\operatorname{Lip}(l)\le K$ se puede tomar un control $V$ de todos los momentos tal que, con $z=|x-y|$, la oferta corregida sea a lo sumo $-z^2+Kz+V(1+z)^{3/4}$ y en $x=y$ sea al menos $-V$. Para la parte browniana el costo del anillo de radios $2^j$ y $2^{j+1}$ tras ponderar es a lo sumo $C_p 2^{-j/4}$ en norma de orden $p$. Por absorción, tanto el radio de todos los ganadores como el módulo de la corriente están acotados por polinomios en $1+K+V$. Al restringir a $z\le L$ y recortar en $[-L,L]$, el desacuerdo tiene probabilidad $O_j(L^{-j})$ para cada $j$. Hölder y la cota $L$ del recorte dan el mismo tipo de error en toda norma fija. Esto será necesario bajo cambios gaussianos de media en §43.

Para §41.3, líneas 135–171, tomo $p=r-2uD_T/L_T^*$. En la entrada la parte determinista de $(h_i(0)+ri)/D_T$ es $2ui/L_T^*$ y la varianza por unidad de distancia de la parte centrada converge a $\ell\chi/\sigma^2=2$. Para cada $u$ fijo, $p$ permanece finalmente en un compacto interior y tiende al mismo límite que $r$ luego de la extracción. El teorema 37.1 permite entradas con esos precios. El redondeo de $L_T^*$ en la aplicación de ese teorema cambia el eje y el factor vertical por razones que tienden a uno.

La entrada y el núcleo de propagación son independientes. Su convergencia conjunta sobre compactos permite maximizar primero en un intervalo fijo de orígenes, usando las mallas densas y el acceso. Para $y$ fijo y $j$ su sitio correspondiente, $j-Tc(p)=O_{u,y}(T^{2/3})$. Por (21.7), $R_T(p)\asymp L_T^*$ y la cota precedente, las leyes de los orígenes escalados forman una familia ajustada en la recta. Una unión finita y la envolvente límite permiten quitar la restricción. Al reanclar la salida en el sitio más cercano a $Tc$, la ley de los incrementos es la de entrada por estacionariedad, con un error de a lo sumo un sitio por redondeo, despreciable por (13.1). La continuidad identifica la ley en funciones.

Para $y=0$, sea $i_0$ el entero más próximo a $j-Tc(p)$. La descomposición útil para la integrabilidad uniforme es

$$
\begin{aligned}
 h_j(T)+rj-Tv(r)
 &=\big[h_j(T)-h_{i_0}(0)+p(j-i_0)-Tv(p)\big]\\
 &\quad+\big[h_{i_0}(0)+pi_0\big]+T[v(p)-v(r)]-(p-r)j .
\end{aligned}
$$

Los dos corchetes tienen media cero y cada norma fija de orden $O_u(T^{1/3})$ por (39.3) y (13.1). El término determinista dividido por $D_T$ es $2a\sigma u^2/\ell^2+o(1)=u^2+o(1)$. Se obtiene la segunda parte de (41.4). No se condiciona en el origen ganador, ni se necesita independencia entre el nivel de salida y su perfil reanclado.

## 2. El paisaje de referencia

Las hipótesis de §41.4 concuerdan con [Dauvergne, Ortmann y Virág, v7, definición 10.1, lema 10.2 y teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=53). En particular la composición vale simultáneamente. La independencia formulada para incrementos de dos variables da la independencia de restricciones que se pide aquí. Se particiona una lista de evaluaciones por sus tiempos, se reconstruyen por composición a partir de hojas sobre intervalos consecutivos y se usan supremos en los racionales. Tomar límites desde los interiores resuelve bordes comunes y una familia densa determina cada campo continuo. La transformación sesgada del lema 10.2, aplicada desde tiempo cero a tiempo uno, traslada la segunda coordenada manteniendo la primera y compensando exactamente la parábola. Con las traslaciones comunes da estacionariedad separada del campo compensado. La escala del mismo lema da $\mathcal K\stackrel{\rm d}=\mathcal L_1$.

La [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) da exactamente los exponentes $m^{12}$, $b^{3/2}$ y $\log^{4/3}(4m/w)$ en (41.9). Basta una caja fija y duración uno para (41.3). Más adelante se necesita la dependencia explícita del tamaño de caja para controlar salidas a distancia $D$.

La [sección 2.4 y el teorema 2.1 de Busani, Seppäläinen y Sorensen, v8](https://arxiv.org/pdf/2203.13242v8#page=6) permiten realizar el horizonte independiente y dan la invariancia del perfil reanclado. La [observación D.3](https://arxiv.org/pdf/2203.13242v8#page=63) disipa una posible ambigüedad de convención, pues el marginal es $\sqrt 2\,\mathcal W(x)+2ux$. La invariancia se afirma para incrementos. Para verificar que la segunda identidad de (41.4) aporta la media correcta reconstruí el paso adicional.

En el máximo en cero a duración $t$, pongo $x=ut+t^{2/3}z$. Al restar $\beta(ut)+u^2t$ y dividir por $t^{1/3}$ se obtiene el supremo de una suma de un browniano de varianza dos, el término $-z^2$ y un resto compensado de módulo a lo sumo $V(1+|z|)^{1/4}$ por (41.6) en el ancla $(ut^{1/3},0)$. El valor absoluto de ese supremo tiene primera norma acotada usando $z=0$ como competidor. Se sigue que $m_t(u)=\mathbb E(\mathcal L_tg_u)(0)$ es finito y $|m_t(u)-u^2t|\le Ct^{1/3}$. La composición separa el nivel tras la primera hoja como constante aditiva. La siguiente hoja es independiente del pasado, y el perfil reanclado tiene la ley original. Por ello $m_{s+t}=m_s+m_t$ aunque el nivel y el perfil estén correlacionados. Aplicando la cota a $nt$ y dividiendo por $n$ se obtiene $m_t(u)=u^2t$.

## 3. Igualdades locales de §42

### Cómo pasar una igualdad sin suponer convergencia en variación total

La lista de centros, $D$ y $d$ se fijan antes del límite. Se registra una familia numerable densa de pares, ampliada con un subconjunto denso de **cada** segmento horizontal requerido en (42.1). La densidad en el plano por sí sola podría no dar ni una lectura con destino exactamente $y$. En ausencia de acceso se puede registrar el número cero. La familia de leyes conjuntas en el producto numerable es ajustada por serlo sus marginales, eligiendo compactos con probabilidades de excepción sumables. En el límite la restricción de $C_{\rm loc}(\mathbb R^2)$ a los pares registrados es una aplicación boreliana inyectiva entre espacios estándar, por lo cual su inversa en la imagen es medible. También se puede recuperar el valor en cualquier par mediante una sucesión de pares registrados.

Cada condición de acuerdo de todos los valores de un segmento registrado es una intersección numerable de cerrados del producto. Por Portmanteau su probabilidad límite es al menos el límite superior de las probabilidades anteriores. La continuidad extiende el acuerdo a todo el segmento. Como las marginales de cualquier colección de grupos separados convergen, la factorización de sus leyes se conserva. Se obtiene una familia común para la lista completa. Si el núcleo original ya está realizado, la ley condicional regular de las copias dado el núcleo permite incorporarlas sin cambiar la ley conjunta. Finalmente se introduce $\beta$ independiente de toda la familia.

En el segmento se maximiza $\beta(x)-\beta(y)+\mathcal K^{[y]}(x;y)$ y se recorta a $[-D,D]$. Basta que la lectura coincida en el segmento, que el máximo original se alcance dentro y que su corriente esté en ese rango. Las últimas dos condiciones fallan con probabilidad rápida en $D$ por la envolvente, pues $D^{-m/3}$ admite cualquier potencia fijando $m$ suficientemente grande. No hace falta una cota simultánea con constante independiente de la longitud de la lista. Para $D$ acotado se admiten copias independientes y se aumenta la constante.

### BD

Cada copia retiene todas las marcas de la banda móvil especificada en líneas 39–43 y usa un proceso privado fuera de ella. Los conjuntos de espacio y tiempo retenidos por grupos separados son disjuntos. Esto garantiza independencia conjunta entre grupos aun cuando distintas copias de un mismo grupo compartan marcas. La independencia se usa bajo la ley incondicional de las copias.

Con eje transversal por el destino redondeado $j$ y duración $T$, el diámetro de un camino que sale de la banda es al menos $(DL_T^*-1/2)/R_T$. De (18.2), con $\Delta=(1+T)/T$ y $B_T/D_T$ y $L_T^*/R_T$ acotados por arriba y por abajo, resulta para todo tal camino

$$
\frac{\text{recompensa}+r(j-i)-Tv(r)}{D_T}\le C V-kD.
$$

Vale simultáneamente para todos los orígenes de interés y ambos lados de cada salto. La probabilidad de superar $-kD/2$ es rápida en $D$. Para los máximos sobre el segmento $|x-y|\le D^{1/3}$ la cota inferior de (41.6) es $-D^{2/3}-V(1+D^{1/3})^{1/4}$. Para $D$ grande caer por debajo de $-kD/3$ exige $V\ge cD^{11/12}$. El margen entre $-kD/3$ y $-kD/2$ permite usar la convergencia uniforme sobre ese segmento fijo y el error de acceso del teorema 19.1. La probabilidad de que falle la cota inferior cruda de $-kD/2$ tiene, por tanto, límite superior rápido en $D$.

Se hacen estas dos estimaciones para la original y la copia por separado. Con ello un camino óptimo de cada una tiene la misma lista disponible en la otra. Todos los usos, incluidos los regresos, leen las marcas compartidas. Ignorar marcas no cambia la admisibilidad. Se obtienen ambas desigualdades entre óptimos. Usar únicamente el camino de la original no excluiría una oferta superior desde el exterior privado de la copia. La prueba sí cubre este riesgo.

### Percolación browniana de último paso

Verifiqué las coordenadas y el signo del centrado en [DOV v7, teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) y [ecuaciones (112)–(113) y teorema 11.1](https://arxiv.org/pdf/1812.00309v7#page=60). La cota exponencial de (113) implica convergencia uniforme en probabilidad en cada compacto de duraciones positivas. El punto $(w,i)$ de la red es exactamente $(z,u)$ con $u=-i/n$, $z=(i+nw)/(2n^{2/3})$. Un descenso de una fila cambia $z$ en $-1/(2n^{2/3})$. Un salto de varias filas se subdivide sin cambiar el peso.

Si una trayectoria óptima con $|x-y|\le D/4$ sale de la banda, hay una visita con $D\le |z-y|\le D+1$. Los dos tramos agregados desde $(x,-1)$ y hasta $(y,2)$ son admisibles para $n$ grande. La separación en la visita conserva exactamente tanto los incrementos horizontales como el centrado, incluso en el interior de una fila. El óptimo en cada tramo exterior separado domina el tramo construido, lo que da el sentido de (42.2). La suma de los dos términos izquierdos menos los tres derechos sólo usa intervalos de duración en $[1,2]$, incluyendo las visitas a $u=0,1$.

La pérdida determinista mínima en el límite es

$$
\begin{aligned}
\frac{(z-x)^2}{1+u}+\frac{(z-y)^2}{2-u}-(x-y)^2
&\ge \frac12\big[(3D/4)^2+D^2\big]-(D/4)^2\\
&=\frac{23}{32}D^2 .
\end{aligned}
$$

Trasladando $y$ a cero, en la caja de radio $D+2$ la probabilidad de que los cinco restos suplan esa pérdida está acotada para $D$ grande por

$$
C(D+2)^{12}\exp\!\left(-\frac{cD^3}{\log^2(4D+8)}\right).
$$

Es rápida y uniforme en $y$. La condición de que el supremo de la diferencia compensada sólo por el centrado de (112) sea no negativo pasa por convergencia en compacto y la desigualdad para cerrados. Es suficiente dominar el evento de salida por este evento medible. No se necesita convergencia de geodésicas ni una estimación a duración nula.

La copia conserva, por fila, los **incrementos** sobre el intervalo determinista de la banda. En la fila $i$ este intervalo tiene centro $2n^{-1/3}y-i/n$ y radio $2n^{-1/3}D$. Para centros separados más de $2D$ son disjuntos. Completar con incrementos privados y anclar cada fila en cero da marginales brownianas e independencia entre grupos. El valor de una fila puede diferir en una constante dentro de la banda, lo que es irrelevante para los pesos. Se usan las filas completas de cada realización al extender los caminos y se paga la salida de cualquiera de las dos realizaciones. Por último $D^{1/3}\le D/4$ a partir de $D=8$. Queda justificada (42.1) y con ella (41.5).

## 4. Factor cúbico de §43

Fijo $d$ y uso las unidades de (41.2). Todo el cálculo siguiente se interpreta grado a grado salvo la inclinación gaussiana real en un parámetro. Para abreviar, un error rápido en este apartado satisface $|e|\le C_jL^{-j}$ para todo $j$, con constantes que pueden depender del grado fijo y son uniformes en $d\in(0,1]$.

### Límite formal y derivación en la diagonal

Sea $X^{(L)}$ la corriente en cero restringida al intervalo $[-L,L]$ y recortada en $[-L,L]$. Puede utilizar **todo el núcleo**, que es independiente de la entrada. No se necesita (41.5) para este paso. Si $L\le L'\le 2L$, reemplazar $X(0)$ por $X^{(L)}$ tanto en $H_L$ como en $H_{L'}$ cuesta un error rápido en cada coeficiente. En efecto los coeficientes de las inclinaciones normalizadas son polinomios en los incrementos gaussianos y en $L,L'$ con normas de crecimiento polinómico. Las diferencias de potencias de la corriente se controlan por Hölder y §41.2. En las dos series modificadas los incrementos de los dos fragmentos añadidos son independientes del resto e integran a uno con sus normalizaciones. Las series coinciden. Sumando para radios diádicos y un último cociente entre uno y dos se obtiene $H$, con el mismo error rápido. En particular $H(p,q;0)=1$.

Bajo la probabilidad de densidad

$$
T_L(u,u)=\exp\{u(\beta(L)-\beta(-L))-2Lu^2\}
$$

la media añadida a $\beta(x)$ es $2u\max(-L,\min(L,x))$, por la covarianza con $\beta(L)-\beta(-L)$. El núcleo sigue siendo independiente. Bajo esta ley, $B=\beta(L)-\beta(-L)-4Lu$ es normal centrada de varianza $4L$. Por ejemplo, los primeros dos cocientes de derivadas de la densidad por la densidad son $B$ y $B^2-4L$. Por inducción, el de orden $k$ tiene segunda norma a lo sumo $C_k L^{k/2}$. Para $L$ fijo se puede derivar bajo la integral por Hölder e integrabilidad exponencial gaussiana en compactos de $u$.

Para comparar $m_L(u)=\mathbb E[T_L(u,u)X(0)]$ con $m_{L'}(u)$, se resta de ambos la misma función, la media inclinada de $X^{(L)}$. Esta igualdad de funciones vale para todo $u$, luego vale para las derivadas. Las dos medias de entrada tienen constante de Lipschitz a lo sumo dos para $|u|\le1$. Aplicando la cota de truncación en **cada probabilidad inclinada** se obtiene

$$
\sup_{|u|\le1}|m_L^{(k)}(u)-m_{L'}^{(k)}(u)|
\le C_{k,j}L^{k/2-j}
$$

para todo $j$. Así hay convergencia en cada $C^k([-1,1])$. En la ventana, la entrada inclinada tiene la misma ley que la de deriva global $2u$. Quitar la ventana bajo ambas leyes cuesta un error rápido. Por (41.4), el límite puntual es $u^2$. La convergencia de derivadas en cero identifica los coeficientes de $\partial_z H(u,u;0)=u^2$. Este paso evita deducir derivadas de la convergencia puntual y evita también estimar la densidad real mediante su segunda norma bajo la ley original, que crecería exponencialmente.

### Una y dos piezas

Como $Y^\circ$ tiene ley browniana de varianza dos, los incrementos de $Y$ en intervalos consecutivos disjuntos por dentro son independientes. Para la inclinación de los incrementos de salida, la identidad $\Delta Y=\Delta\beta+\Delta X$ asigna a cada extremo $x_i$ el coeficiente $p_i-p_{i+1}$ en la corriente, con parámetros exteriores cero. Sale (43.4), incluida la normalización $-Lp_i^2$ de cada intervalo. No se requiere independencia entre $Y$ y $\beta$.

Aquí sí se necesita (41.5). Al reemplazar todas las corrientes de los extremos por las localizadas de radio $L/8$, la unión de desacuerdos tiene probabilidad rápida y las normas de los demás factores a grado fijo son polinómicas. Las vecindades son disjuntas, los auxiliares se separan en grupos independientes e independientes conjuntamente de $\beta$, y las partes intermedias de las inclinaciones integran a uno. Tras factorizar se puede restituir la corriente verdadera en cada factor a costo rápido. Por estacionariedad conjunta del núcleo bajo traslaciones comunes y de los incrementos de la entrada, el factor correspondiente es

$$
H_{L/8}(p_i,p_{i+1};p_i-p_{i+1}).
$$

Al pasar al límite se obtiene para $F(p,q)=H(p,q;p-q)$

$$
 F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1 .
$$

Con $J(p)=F(p,0)$, las series son invertibles porque el término constante vale uno. En consecuencia $F(p,q)=J(p)/J(q)$. La derivada **parcial** respecto de $p$ se toma antes de evaluar en $p=q=u$. Como $\partial_1H(u,u;0)=0$, resulta $J'(u)/J(u)=u^2$. La solución formal con $J(0)=1$ es $J(u)=\exp(u^3/3)$ y por ello

$$
F(p,q)=\exp((p^3-q^3)/3).
$$

No se afirma que esta serie, aislada, sea la transformada de una probabilidad. Por ejemplo su restricción $q=0$ tiene segundo momento formal cero y tercer momento formal dos, incompatibles con una variable real.

### Prueba boreliana intermedia y ambos signos

Sean $U=Y(a)-\beta(a-L)$, $V=\beta(b+L)-Y(b)$ y $W=(Y(y)-Y(a))_{y\in\mathcal Y}$. Las identidades exactas de extremos son

$$
 Y(a)-Y(a-L)=U-X(a-L),\qquad
 Y(b+L)-Y(b)=V+X(b+L).
$$

Por el proceso de incrementos de salida, para toda $\psi$ boreliana de módulo a lo sumo uno,

$$
\mathbb E\psi(W(\beta))
=e^{-L(u^2+v^2)}
 \mathbb E\!\left[e^{uU+vV-uX(a-L)+vX(b+L)}\psi(W)\right].
$$

Para factorizar se separan las inclinaciones normalizadas de entrada sobre $[a-L,a]$ y $[b,b+L]$. Se localiza en los extremos externos y en **todos** los sitios de la lista interna. A grado $k$ el costo es a lo sumo

$$
C_k(1+L)^{c_k}
\big[C_h(2+|\mathcal Y|)L^{-h}\big]^{1/2}.
$$

Sólo se usa el módulo de la prueba sobre el posible desacuerdo. El tramo de longitud $b-a$ aparece dentro de ella y no en los polinomios cuyo momento se estima. La diferencia en $W$ cancela el nivel de anclaje. Por eso el grupo central sólo usa incrementos de $\beta$ en $[a-L/8,b+L/8]$, más sus auxiliares, y es independiente de los dos grupos exteriores localizados. Esto sigue siendo cierto si el cero de la recta está en cualquiera de las regiones.

Al separar e integrar, el extremo izquierdo da $F(0,u)$ y el derecho $F(v,0)$, con error rápido. El producto es $\exp((-u^3+v^3)/3)$. En el grupo interior se restituyen primero los pedazos de inclinación que se habían quitado, independientes de la lectura localizada, y recién después se restituyen las corrientes verdaderas. El resultado es $e^{-L(u^2+v^2)}\mathbb E[e^{uU+vV}\psi(W)]$. Invertir el producto exterior da

$$
\mathbb E[e^{uU+vV}\psi(W)]
=e^{L(u^2+v^2)+(u^3-v^3)/3}\mathbb E\psi(W(\beta))
      +O_j\!\big((1+|\mathcal Y|)L^{-j}\big)
$$

coeficiente a coeficiente. El inverso se toma sólo de factores de término constante uno, independientemente de $\psi$. Efectuar la multiplicación en cada grado cuesta potencias fijas de $L$ absorbibles por el error. Cuando $a=b$ la corriente central tiene coeficiente $u-v$ y los dos incrementos externos de salida siguen siendo independientes. Ninguna estimación utiliza una longitud mínima o máxima de la zona central.

La comparación se extiende a $D_L(\widehat Y)$ de cualquier lista ambiente que contenga a $\mathcal Y$ mediante el acoplamiento directo con $Y$ en la sublista. Para esa extensión importa la probabilidad de **igualdad**, pues dos constantes $0,e^{-L}$ tienen diferencias de momentos rápidas a todo orden fijo y aun así la distancia de variación total entre sus masas puntuales vale dos con la convención de §43. La construcción de §42 resuelve precisamente este problema.

## 5. Variación total, uniformidad y uso posterior

Tomo $L=\sqrt Q$ y $D=L/8$. En la referencia, $Z_1$ tiene la ley verdadera de $Y(0)-\beta(-L)$, $Z_2$ es otra copia independiente y ambos se toman independientes del vector central de referencia. Aplicar (43.6) al singleton con $v=0$ muestra que la terna $(Z_1,W(\beta),-Z_2)$ tiene los mismos momentos mixtos contra toda prueba central acotada que la terna localizada, salvo el error de (43.6). En las dos ternas cada coordenada lateral tiene norma de orden $p$ a lo sumo $C_p\sqrt L$. Para la localizada, $\|\widehat X(y)\|_p\le\|X(y)\|_p+(L/8)\mathbb P(\widehat X(y)\ne X(y))^{1/p}$ es suficiente.

Pasar de $D_L(\widehat Y)$ a $D_Q(\widehat Y)$ añade los incrementos de entrada sobre $[a-Q,a-L]$ y $[b+L,b+Q]$. Son independientes de la terna entera, que sólo usa incrementos en $[a-L,b+L]$ y auxiliares conjuntamente independientes de la entrada. Otras lecturas de la lista ambiente pueden usar parte del exterior, pero no figuran en la terna. Lo que se compara es la ley de ésta sin condicionar en esas lecturas externas. Se agregan dos gaussianas de la misma ley al producto independiente. Así se obtiene la probabilidad genuina común

$$
\rho=\operatorname{Law}(Z_1)*N(0,2(Q-L)),
$$

y su reflejada a la derecha. Su construcción no depende del intervalo ni de la lista.

Para controlar el error contra cualquier prueba boreliana $\Phi$ de la terna, $|\Phi|\le1$, escribo $s=(U,V)$ y $g$ para la densidad de $N(0,2(Q-L)I_2)$. Se tiene $Q-L\ge7Q/8$ para $Q\ge64$. Taylor con resto integral da

$$
 g(w-s)=\sum_{|\alpha|<m}\frac{(-s)^\alpha}{\alpha!}
             \partial^\alpha g(w)+R_m(w,s),
 \qquad
 \|R_m(\cdot,s)\|_1\le C_m Q^{-m/2}|s|^m .
$$

La cota se deduce de $\|\partial^\alpha g\|_1\le C_\alpha Q^{-|\alpha|/2}$ y de la invariancia de la norma por traslaciones. Para cada monomio el factor que depende del centro es

$$
 \psi_\alpha(v)=\int \Phi(w_1,v,w_2)
                      \partial^\alpha g(w)\,dw .
$$

Es boreliano y su norma suprema es a lo sumo $C_\alpha Q^{-|\alpha|/2}$, sin factor de dimensión del centro. Por (43.6), usando $u,v$ allí sólo como indeterminadas y multiplicando los coeficientes por los factoriales correspondientes, la parte polinómica cuesta $C_{m,k}(1+|\mathcal Y|)Q^{-k/2}$. La suma de los restos cuesta $C_m Q^{-m/2}L^{m/2}=C_m Q^{-m/4}$. Elegir $m\ge4j$ y $k\ge2j$ demuestra (43.2) con la norma de variación total indicada. No interviene determinación de la ley por momentos, ni una expansión uniforme en grado creciente. La contracción por proyecciones es inmediata por composición de pruebas.

Verifiqué el alcance que se usa en §44. Allí la malla entera se localiza antes de decidir nada. Para un itinerario fijo, las visitas a la columna que usa $Y$ están separadas por dos saltos de longitud $Q$ en las unidades de §43 y las regiones de incrementos ocupadas por operaciones distintas no se superponen salvo en extremos. Esto permite factorizar los datos relativos antes de insertar indicadores de decisión. Un inicio o fin sin salto corresponde a una proyección de la terna. Negarla en la presentación inversa intercambia las leyes de salto $\rho,\check\rho$ y deja invariante la ley del vector de incrementos brownianos. Las decisiones se tratan por restricción de medidas y suma sobre finales posibles, sin imponer una cota de variación total condicional en una historia rara. Esta última cota no se deduce de la proposición 43.1 y no es necesaria para la aplicación. Para $D=\sqrt Q/8$, $Q=\lambda^{-1/100}$, las pérdidas polinómicas de malla pueden absorberse eligiendo órdenes fijos suficientemente grandes.

La prueba de §43 sólo exige la estacionariedad espacial del núcleo y los tres incisos de la proposición 41.1. La independencia entre intervalos temporales y la composición son esenciales en otros pasos, entre ellos el cálculo de la media de referencia y la comparación temporal posterior. El argumento cúbico no supone igualdad de núcleos, reversibilidad del candidato, ni identificación conjunta de las transiciones.

## 6. Cotejo de fuentes y precisiones de exposición

Las citas externas operativas de §§41–43 son las versiones exactas [DOV, arXiv:1812.00309v7](https://arxiv.org/pdf/1812.00309v7) y [BSS, arXiv:2203.13242v8](https://arxiv.org/pdf/2203.13242v8), con los pasajes indicados arriba. El antecedente citado en §43 se identifica como *landscape v1*, lote B25 de 13 de diciembre a las 17:51:29 UTC, en el [índice público del repositorio](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/README.md). Contrasté la subsección *The cubic factor*, líneas 331–348, en el [TeX archivado de esa misma versión](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T175129Z/landscape.tex). El PDF externo de ese lote no fue accesible por la herramienta web. La atribución es pertinente. Allí se extrae un cúbico de una media cuadrática mediante inclinaciones. En el artículo de BD la identidad se deduce en series formales con una y dos piezas y el paso a pruebas borelianas se justifica mediante la convolución. Ningún teorema del borrador de FPP es premisa de las proposiciones auditadas.

Tres ampliaciones opcionales ayudarían a prevenir lecturas incorrectas.

1. En §41.3, después de las líneas 103–106, incluir la identidad exacta entre $A_T$ y la restricción reescalada de $A_S$ para campos crudos. Aclara por qué no se compara directamente una malla con otra.
2. En §42.1, líneas 23–34, especificar el valor auxiliar determinista cero ante falta de acceso y mencionar que la restricción inyectiva desde el espacio polaco de funciones continuas tiene inversa boreliana en su imagen. La frase sobre separabilidad se entiende con ese hecho.
3. En §43.2, líneas 73–89, exhibir la cota de norma $C_kL^{k/2}$ bajo la inclinación para el cociente de derivadas y precisar que se resta la misma media truncada como función de $u$. Es la justificación que permite recuperar los coeficientes sin exigir una transformada exponencial de la corriente.

Ninguna de estas precisiones cambia los enunciados o exige fortalecer los resultados previos.
