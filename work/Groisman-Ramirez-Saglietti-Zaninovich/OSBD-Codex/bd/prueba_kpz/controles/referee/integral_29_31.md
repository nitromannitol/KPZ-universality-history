# Revisión independiente de las secciones 29–31 de BD bilateral

15 de diciembre de 2026, Santiago de Chile (UTC−3). Leí las fuentes del corte `articulo_20261215_1216` y comprobé el manifiesto SHA-256 completo. Las referencias de líneas corresponden a `29_exteriors.tex`, `30_coupling.tex` y `31_matching.tex` de ese corte. El SHA-256 del PDF es `a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`. No consulté desarrollos ni dictámenes ajenos a esa copia.

## Dictamen y alcance

**No encontré un contraejemplo ni una laguna sustantiva en la Proposición 29.1 o el Teorema 30.1, incluida su demostración en §31.** La conclusión supone los resultados previos invocados en esos capítulos. Revisé sus enunciados, la compatibilidad de hipótesis, los puntos de condicionamiento y el uso de las cotas. Esta revisión no certifica por separado todas las demostraciones de §§1–28 ni la identificación final del paisaje.

La distinción más importante atañe a la ley. En §29 se usa la ley estacionaria ordinaria, con grupos y recompensas deterministas. En §§30–31 se acoplan dos llenados ordinarios **dados los dos exteriores fijos**. El éxito de los premios selecciona una submedida. Sería falso atribuir la ley ordinaria a esa submedida normalizada. En §35 se conserva la transición deseada completando las marginales con el residuo. Verifiqué ambos pasos por separado.

Hay otra distinción de alcance en el cambio de descendiente. Se conserva la igualdad de los registros truncados calculados de nuevo entre muestras. Pueden variar los óptimos, los registros entre antes y después, y la posición de una separación posterior. Basta que el primer descendiente elegido contenga la separación original y que la nueva configuración cumpla las pruebas. El resultado es simultáneo en las consultas de su celda e incluye sitios arbitrariamente lejanos. No se requiere un acoplamiento nuevo para cada consulta.

## 1. Insumos y convenciones que usé

* En §1 una lista de marcas conserva sus movimientos y su pago si se conservan sus marcas usadas. Está permitido ignorar otras marcas. Una vuelta a una columna vuelve al mismo proceso. Dos caminos que usan una misma marca tienen el mismo sitio en la cara física de llegada, incluso si saltaron desde lados opuestos. Las operaciones de mínimo y máximo puntuales y la consistencia de §21 se aplican a los extremos de §27 con el perfil inicial común. En un tramo óptimo con extremos dados, todo prefijo o subtramo sustituible por otro mejor contradice la optimalidad. Si el reemplazo es igualmente bueno pero más bajo en algún instante, el mínimo puntual contradice la elección inferior.
* Uso la construcción estacionaria de §§3 y 24 desde la historia aleatoria hasta un tiempo determinista anterior a todas las regiones que se comparan. Al cambiar relojes dentro de una región se evoluciona desde esa misma historia. Así se interpretan los cambios de probabilidad cero de §30, sin evaluar una versión arbitraria de un perfil estacionario sobre una configuración excepcional. Las constantes aditivas de la altura desaparecen al restar las referencias de las caras.
* Las unidades de §§14 y 18 satisfacen \(R=B^2\), \(B_S\ge c_0 S^{1/4}\) y
  \[
     c_0 (S/t)^\theta \le B_S/B_t\le C(S/t)^\Theta,\qquad
     0<\theta\le 1/4,\qquad \Theta<1/2.
  \]
  El pago corregido es \(Z=P+r(j-i)-v(r)t\), \(U=Z/B\). El eje aproximado modifica los diámetros y las coordenadas, nunca el precio o \(v(r)\). Los máximos inaccesibles valen \(-\infty\), también en los empalmes. En las aplicaciones de §15 separé el error por falta de acceso de los momentos con piso.
* De §18 se necesitan las cotas en **todo** subintervalo a ambas caras de las marcas. Si el extremo prescrito está en radio \(A\) y la duración normalizada con corrección microscópica es \(\Delta=(1+t)/S\), una conexión con el signo negativo y la cota universal con el positivo dan
  \[
    |U|\le V\Delta^{3\theta/4}(1+A)^\xi,\qquad
    D\le k^{-1}V\Delta^{7\theta/4}(1+A)^\xi .
  \]
  Al debilitar \(3\theta/4\) a \(\theta/2\), el segundo exponente queda \(3\theta/2\). Esto controla conexiones desde un extremo o hacia él. No da conexiones baratas entre dos sitios prescritos a tiempo muy corto. En el argumento que sigue nunca se necesitan estas últimas.
* En §19 los módulos y el acceso son simultáneos en compactos de duraciones separadas de cero, admiten ambos lados de una marca y el redondeo. En §24 los centros son deterministas antes de observar la separación. La cota de pérdida de §24 se aplica a tramos de los ganadores por su déficit de equilibrio nulo. El teorema de §§27–28 se usa para una única dirección de cambio de grupo, con presupuesto proporcional a \(\eta |I|\). La separación es la de los ganadores inferiores y su sitio es el menor **después** de la marca. La marca física puede estar en cualquiera de los dos sitios.

### Dos dependencias que podrían introducir un sesgo

En §§27–28 consideré especialmente la posibilidad de que localizar la separación costara la unión sobre un número polinómico de posiciones después de la anticoncentración. Para una lista fija de bandas, una vez descartada la información de los ganadores, la condición necesaria en cada banda es una comparación con el máximo que la evita y prohíbe las bandas posteriores. El testigo central usa \(Y\) hasta el borde superior de la banda y luego \(W(t_+)\). El aumento estricto de \(D\) y la separación temporal de la lista hacen que esta continuación evite todas las bandas posteriores. El umbral sigue siendo \(F_1\) por la evitación de \(X\). Así se pueden integrar las bandas en orden decreciente con §22 y se conserva el indicador de que el evento original tenía probabilidad positiva dado el exterior de la lista. El producto obtenido es \(\prod C_0 2^{-\gamma w_j}\).

Para sumar esos indicadores el punto crítico es comparar en dos llenados **condicionalmente independientes de la lista fija**, antes de sumar sobre listas. En la recuperación de §28 las prohibiciones de la primera trayectoria eliminan las bandas posteriores y la segunda termina en el borde inferior de la próxima o en el grupo final. Al compartir una marca en la banda temporal y estar separadas desde \(\tau_j\), su último encuentro permite a lo sumo \(2+2^{l_j}/\omega\) inicios temporales y a lo sumo \(402\) centros transversales por inicio. Para la lista correcta, el coste acumulado en el perfil de entrada es a lo sumo \((H+14C)B_j C'\sum_{d\ge1}2^{-\theta H_0d}\le B_j\). Por eso la probabilidad condicional de incluirla al volver a llenar es al menos \(p_*^k\) siempre que el evento original tuviera probabilidad condicional positiva. Al integrar cada probabilidad sobre su propio exterior se vuelve a la misma ley ordinaria para la enumeración. No hay que sumar una probabilidad de búsqueda por cada centro inicial. El coste por escala queda \(C'2^{l_j-\gamma w_j}\) y, en la sublista con \(l_j\le\gamma w_j/4\), se dispone del exponente \(-3\gamma w_j/4\). El peso total mínimo de §28 es proporcional a \(N\) y la suma numérica restante con pesos grandes se hace menor que la ganancia exponencial. Éste es el punto en que se obtiene un error de potencia adecuado para §29.

En §§25–26 el criterio de encuentro de una puerta utiliza la ausencia de dos prefijos de pago alto con conjuntos disjuntos de marcas en la misma banda \(K_4\). El prefijo se fija mediante probabilidades en una malla determinista. La pérdida \(q_4(h-l)^2\le e^{-dk}p(h)\) de §25 paga el descarte antes de seleccionar la prueba local. En la puerta de §26 el primer intervalo corto tiene nivel \(h_i^0\ge16\), el último \(H_i-h_i^0\ge12\). Omitir la activación de uno de ellos impide llegar a \(H_i-1\), por las cotas de inactividad y el error pequeño del conector. Si se llega, el primer intervalo aporta al menos \(h_i^0-2\), dentro del margen de encuentro de cuatro unidades. Ambos caminos de dos muestras que comparten esa banda tienen allí sus prefijos disponibles en el mismo conjunto de marcas. Se obtiene una marca común incluso para dos caminos tomados de muestras distintas. El corolario de §26 que suministra \(p_c\) usa por separado dos conectores ordinarios y una puerta central de nivel suficientemente alto. Ninguno de estos pasos usa la admisibilidad de §29 ni una estimación sobre campos límite.

## 2. Geometría y exterioridad en §29

### Mallas, regiones y centros posibles, líneas 14–74 y 142–162

El error angular cumple
\[
 |\bar c-c| S/R\le C\,2^{-j_-}S^{1/2}\le C n^{-1/12}.
\]
Con \(j\ge j_-\), \(\bar c S\) es entero. Entre celdas del mismo nivel la diferencia temporal es un múltiplo de \(S\) y la diferencia en la coordenada \(i-\bar c t\) es un múltiplo de \(d_j\). Por lo tanto el traslado físico es entero en espacio, e identifica las mallas más finas y las marcas sin modificar sus pagos relativos. Como \(d_j\) es una potencia de dos no decreciente, puede repetirse. No hace falta que cada paso divida la malla espacial estrictamente.

Para el anidamiento de las regiones, ponga \(h=1/B_{2S}\) y \(1+\varepsilon=B_{2S}/B_S\). Si \(0<\varepsilon<1\), cada intervalo añadido al aumentar el radio de \(h\) a \((1+\varepsilon)h\) tiene masa de variación de velocidad a lo sumo \(C\varepsilon^\alpha U(r,h)\). Apliqué las secantes de §14 con radio pequeño \(\varepsilon h/2\) en el centro respectivo y comparé el radio \(h\) allí con \(3h\) alrededor de \(r\). De las unidades se obtiene
\[
 2=(1+\varepsilon)^2\frac{U(r,(1+\varepsilon)h)}{U(r,h)}
   \le (1+\varepsilon)^2(1+C\varepsilon^\alpha).
\]
Esto fuerza un incremento estrictamente positivo uniforme en \(R_{2S}/R_S\). Si \(\varepsilon\ge1\) es inmediato. Una hija se desplaza \(1/4\) en tiempo y a lo sumo \(1/2\) en espacio en unidades del padre. Al tomar \(W\) grande la inclusión de las regiones es estricta. Para \(q=2^{-l}\) hay \(2^l d_j/d_{j-l}\le 2q^{-1}R_S/R_{qS}\le Cq^{-1-2\Theta}\) descendientes. El argumento también funciona con eje vertical y columnas enteras en una frontera.

Por §27, con \(b'=2/3< (4/5)/(2\Theta)\), los centros enteros relevantes están en una caja polinómica salvo coste \(O(n^{-2})\). Por cada centro, aun trasladando el punto \(A(\log n)^A+2\) en ambas direcciones, su intervalo proyectado sobre cada eje mide menos que una malla, para \(n\) suficientemente grande según \(A\). Hay a lo sumo cuatro celdas por escala. Para \(u_0=\lfloor u\rfloor\) y el sitio real, en toda candidata
\[
  |t_C-u_0|\le S/2+O_A((\log n)^A+1)= S/2+o(S).
\]
De aquí \(t_2\ge u+5S/4\), \(t_3<0\) y \([t_2,t_3]\subset[u_0+S,u_0+4S]\). La coordenada transversal de la separación está acotada. El cambio de diámetro en una duración \(t'\) es a lo sumo \(t'/S\) para \(n\) grande. Tras multiplicar por el descuento el error es \(O(\Delta^{1-\theta})=O(\Delta^{3\theta/4})\) en la caja usada. Se justifican así los mismos parámetros para las candidatas y un exponente de fallo independiente del \(A\) fijo.

### Qué se integra y qué se observa, líneas 63–126 y 164–186

Para una **celda determinista** la lista inferior se calcula desde el pasado hasta el corte inferior, y las superiores desde el futuro estricto del corte superior. Casi seguramente ninguno de estos cortes deterministas contiene una marca. Los caminos que evitan la región usan exclusivamente marcas exteriores, incluso si entran varias veces en una columna cuya parte intermedia queda dentro de la región. Para el salto artificial se pueden comprobar el orden entre marcas y las desigualdades afines del instante de espera en ambos sitios. Con límites laterales en una marca se mantienen las dos posibilidades. Las cajas finitas y la enumeración de listas prueban medibilidad. El test (iii) es una probabilidad condicional, nunca la observación directa del éxito del interior.

Intenté hacer dependientes los tests (29.7) usando que las regiones se solapan al variar \(j\). Para cada centro fijo escribí \(\mathcal T_k\) para las dos coronas temporales de §24, agregando en \(k=0\) la pieza central. El integrando \(V_k\) sólo usa \(\mathcal T_k\). Condicionar en \(\mathcal O_C\) deja una función de los relojes de \(\mathcal T_k\setminus\mathcal U_C\), obtenida integrando únicamente \(\mathcal T_k\cap\mathcal U_C\). La historia anterior común no da información adicional sobre éstos. Aun tomando el máximo entre todas las candidatas deterministas y todos los \(j\) a un \(k\) fijo, la función queda medible en \(\mathcal T_k\). Los máximos de \(k\) distintos son independientes por disjunción temporal. Esta conclusión fallaría para el centro elegido primero por los ganadores.

En detalle, si \(g=j+2-k\ge1\), Markov aplicado a la probabilidad condicional y los momentos de \(V_k\) da un coste
\[
 C_p p_c^{-1} L_*^{-p} 2^{-g(p\theta/16-1)}
\]
por \(k,j\), incluidas las cuatro candidatas. Sea \(N_k\) el mayor \(g+1\) que falla, o cero. Para \(t>0\) fijo,
\[
 \mathbb E e^{t N_k}-1\le C_p p_c^{-1} L_*^{-p}
       \sum_{g\ge1} e^{t(g+1)} 2^{-g(p\theta/16-1)} .
\]
Se elige \(t\) para pagar la unión polinómica sobre centros, \(p\) para hacer converger la serie y al final \(L_*\) para hacer pequeño el incremento del momento. El número de escalas malas está acotado por \(\sum_k N_k\). En cada escala restante la suma condicional de las probabilidades fallidas sobre \(k\) es menor que \(p_c/100\). La concatenación de §24 da el test (iii), con umbral para \(V_0\) independiente de \(W\). Los tests de las otras partes se intersectan por unión de fallos. No se precisa independencia entre estos tests y el de las coronas.

### Preferencias opuestas y listas finitas, líneas 188–265

En cada candidata a una escala buena el déficit de los ganadores desde la separación hasta los cortes 2 y 3 es cero. Por §24 ambos están en radio \(D_2-3\) con \(D_2\) determinista. Se impone acceso y cota absoluta \(C_2\) a todas las conexiones de los dos compactos de radio \(D_2\) entre 2 y 3. El coste se reduce por §19 como prueba de un solo lado de §24 antes de identificar los ganadores.

Si \(y_e\) es la posición del ganador en 3, la oferta desde \(x\) en 2 vale al menos \(K_{2,3}(x,y_e)+P^0_{e,3}(y_e)\). Como \(H_3(y_e)+P^0_{e,3}(y_e)=F_e^0\), resulta
\[
 0\le F_e^0-H_2(x)-P^0_{e,2}(x)
    \le H_3(y_e)-H_2(x)-K_{2,3}(x,y_e)\le C_3.
\]
Con \(x=0\) se controla la referencia. En toda la recta \(P^0_{e,2}(x)\le F_e^0-H_2(x)\), por lo que se permite \(-\infty\) lejos. Para cualquier continuación óptima de \(x\) a través de \(y\) en 3, su déficit hasta 3 es a lo sumo \(C_3\) en unidades del padre, restando la pérdida no negativa de \(y\) en 3. La misma cota de pérdida da un radio \(D_3\) determinista para todo \(y\) relevante. De ahí que maximizar el núcleo entre 2 y 3 con la lista fija en 3 preserve su módulo de continuidad en la primera variable. El núcleo tiene que probarse en los dos compactos, con \(D_3\) elegido después de \(C_3\). El manuscrito respeta ese orden.

Al evaluar la doble diferencia de preferencias en los sitios \(\alpha_*,\beta_*\) de \(X,Y\), respectivamente, se cancelan las referencias, y al sumar y restar las alturas se obtiene
\[
  B\,\Delta(P_1-P_2)
   = D(t_2)+F_2-E(t_2,X_{t_2})-P^2_{t_2}(X_{t_2}).
\]
El segundo sumando de pérdida es no negativo. Por monotonicidad de \(D\) en §27 y \(t_2\ge u+S\) alcanza con el teorema de cambio de grupo en \(u+S\). No hay un segundo condicionamiento en \(t_2\). Si \(|\alpha_*-\beta_*|\le\rho(\delta/8)\), el módulo daría a la izquierda, una vez dividido por \(B\), a lo sumo \(\delta/4\), imposible. El orden de los ganadores fija el signo de la separación espacial. Con el segundo módulo y la malla fina se pierden a lo sumo cuatro veces \(\delta/8\). El margen de dos unidades y \(1/R=o(1)\) cubren el redondeo y las vecindades de radio \(\rho_1/10\). La elección final se hace entre los pares que satisfacen el test exterior. Las posiciones de los ganadores sirven para probar existencia.

### La consulta artificial de §29.5, líneas 269–304

Con \(b_y^e=a_y^e+ry\), los pagos son físicos al sumar el perfil y la continuación. Reemplazar el prefijo hasta el salto por el óptimo al sitio de llegada en la misma cara cuesta a lo sumo \(|h_{i+m}-h_i|\). El término \(r\) del salto ya está contado en \(U\), así que no hay que estimar separadamente un precio futuro o una diferencia de las dos listas. Se puede mantener el resto del camino aunque el prefijo nuevo toque la región.

Para un horizonte \(T\) polinómico y una terminal fija hay a lo sumo \(3^l(4R_0+1)(l+1)\) posibilidades de palabra de \(l\) usos al retroceder con una discontinuidad adicional. Basta elegir su orden y desplazamiento. No hay un factor por cada instante continuo posible. La integral de las marcas ordinarias de una palabra vale \(T^l/l!\), incluso para columnas repetidas. Por encima de un múltiplo grande de \(T+n^2\) la cola absorbe toda unión polinómica. En la caja resultante se controla cada gradiente en la cara inicial y justo antes de cada marca por la cola exponencial de §5 y la inserción de §1. El salto propio de altura es a lo sumo uno más los dos gradientes vecinos en valor absoluto. Tomando un umbral menor por un factor fijo antes de las marcas se obtiene \((\log n)^2\) en ambas caras. El coste normalizado es \(O((\log n)^4/B)=o(1)\) ya para \(S\ge n^{1/4}\). Sólo se conserva la conclusión sobre caminos que evitan la región. Por eso no entra al exterior la información interior usada para deducirla.

## 3. Modificaciones y consultas de §30

### La identidad exacta, líneas 13–83

En un corte sin marca, con \(P_i^{e,\mathrm{fis}}\) la continuación física, se tiene
\[
 E(v,i+m)-rm+P_v^e(i)-F_e
    = h_{i+m}(v)+P_i^{e,\mathrm{fis}}-F_e .
\]
El signo es esencial. Mover de \(i+m\) a \(i\) añade \(-rm\) al pago corregido. Si \(J_s\) es la oferta óptima con el salto exigido en la muestra \(s\) y \(F_s\) el óptimo ordinario del mismo grupo, intercambiar los tramos de un camino que realiza \(J_1\) y otro que realiza \(F_2\) da
\[
 J_1+F_2\le F_1+J_2 .
\]
Se corta después de cada marca común. Así queda a cada uno su forma de llegar a la primera marca y se incluye la segunda en el tramo intercambiado. En ambas muestras el segmento sigue usando las marcas necesarias con los mismos pagos y las ofertas externas siguen siendo las suyas. La desigualdad se aplica cuando \(J_1-F_1>-10L_0\). Entonces también \(J_2-F_2>-10L_0\) y se puede invertir el argumento. Si ningún lado supera el piso, los truncados ya coinciden. Esto trata la igualdad exacta al piso y la inaccesibilidad.

### Localización y retornos, líneas 87–175

Cada auxiliar tiene ley ordinaria en la franja completa dado el par de exteriores. Se llena fuera de la región con relojes ajenos a los exteriores reales. Los auxiliares comparten toda la franja media y las muestras reales comparten su parte dentro de las regiones. El corolario de §26 con radio 2 se aplica en las unidades de \(2aS\) ya que \(e_a=d_2a^{2\Theta}\le R_{2aS}/R\), con holgura para el eje y redondeo. El signo del pago se conserva al cambiar de unidad. Fijado \(a\) pequeño, un óptimo con esos extremos tiene pago no negativo y su trozo final de duración \(2\beta_0\) tiene cota inferior constante al restar la cota superior del resto. Por §18 su diámetro es \(O_{V_0}((2\beta_0+1/S)^\theta)<e_a/4\) para \(\beta_0\) pequeño. Los radios \(e_a/10\) alrededor de \(+e_a,-e_a\) dejan separados los dos caminos en ese trozo.

Si la separación está en el interior anunciado, toda la región de una descendiente de razón \(q\) que la contiene se aleja a lo sumo \(5q/2\) en tiempo y \((W+1/2)R_{qS}/R\le C(W+1/2)q^{2\theta}\) en espacio. Así se obtiene margen temporal \(\beta_0/2\) y radio espacial \(1/2\) reduciendo \(q_*\) tras elegir \(W\).

Busqué una ganancia por entrar y salir muchas veces del cambio. Al alternar los niveles 1 y \(3/2\), las piezas interiores quedan en radio dos y las exteriores no leen marcas modificadas. Una pieza intermedia paga un diámetro al menos \(1/2-2/R\ge1/3\), cualquiera que sea el sentido de entrada. La variación finita de un camino en la franja asegura finitud de los cruces alternados. Si hay \(b\ge2\) piezas, todas tienen un extremo en un compacto fijo y
\[
 U\le C bq^{\theta/4}-k' q^{-\theta}\sum D_i,\qquad
 \sum D_i\ge \max(D,(b-2)/3).
\]
En las partes exteriores se usó \(\Delta\le5q\). La mitad del descuento paga \(b-2\) errores para \(q_*\) pequeño. Con una pieza se usa directamente el extremo elegido en (30.3). No se ha estimado la probabilidad de una nueva visita por independencia.

Al cortar además por las dos caras del salto, el término extra de pago y diámetro es a lo sumo
\[
 C R_0(B^{-1}+q^{-\theta}/R)
   \le C'R_0 S^{-\theta}
   = C'R_0 q^\theta(qS)^{-\theta}=o(q^\theta),
\]
por \(R\ge c S^{2\theta}\) y \(qS\ge n^{1/4}\). Para mover la referencia de cualquiera de los extremos intermedios al extremo deseado basta que \((1+|x'|)^\xi\le(1+|x|)^\xi+D^\xi\) y \(D^\xi\le1+D\). El término lineal se absorbe reduciendo el descuento. Igual operación en los dos complementos de la franja media, con \(q^{\theta/4}\le a^{\theta/2}\), da (30.4). Las constantes quedan acotadas al reducir \(a,q_*\). Por consiguiente \(U\ge-1\) y un extremo de radio \(2e_a\) implican
\[
 |x|_{\max}\le 2e_a+k_4^{-1}a^\theta
          [1+C_{V_0}a^{\theta/2}(1+2e_a)^\xi]<1/8 .
\]
Esta misma cota con las referencias sin modificar prueba que los óptimos auxiliares de la franja media están disponibles en las dos muestras reales y que éstas no tienen otros de mayor valor saliendo del área compartida.

### Estabilidad tras el cambio, líneas 179–209

En ambos sentidos se retira la duración completa \(4q\), incluso si el camino sale del cambio muchas veces. El extremo final del trozo está en radio \(1/8\) por el confinamiento. Su cota inferior de pago es constante por sustracción desde el pago total y las cotas superiores de los dos complementos tomadas desde los extremos exteriores. De aquí su diámetro \(O_{V_0}(q^\theta)\). En el sentido referencia a modificado, la conexión al extremo final cuesta a lo sumo \(q^{\theta/4}\), el pago retirado es a lo sumo \(Cq^{\theta/2}\) y el inicio se mueve a lo sumo \(Cq^\theta+q^{\theta/2}\). En el sentido modificado a referencia, el camino puede contener el salto, el pago retirado es a lo sumo \(Cq^{\theta/4}\) y la conexión de referencia tiene coste \(Cq^{\theta/2}\) y diámetro \(Cq^{3\theta/2}\). Se modifica únicamente el prefijo anterior, que conserva sus relojes y tiene duración al menos \(\beta_0/2\). En ambos sentidos el módulo a radio \(\rho_0\) le cuesta a lo sumo \(\varepsilon_0\) una vez reducido \(q_*\). El sufijo se conserva. Para la cota superior los candidatos por debajo de \(-1\) son irrelevantes ya que \(M\ge0\). Esto da el margen \(3\varepsilon_0\) de §30 sin imponer una conexión de extremos fijos en el intervalo retirado.

## 4. Premios, probabilidades y empalmes en §31

### Conectores y orden de parámetros, líneas 11–100

En el conector inicial hacia un sitio de radio uno, una conexión de §18 da un extremo inicial y un coste acotados. La lista \(f\) admite allí también cota inferior. Para cualquier competidor desde \(x\), la cota superior tiene la forma \(C+D_0(1+|x|)^{3/4}-k'|x|\). Esto restringe los inicios a un compacto determinista antes de pedir el módulo. El mismo máximo \(V_f\) puede así compararse al cambiar el extremo de salida. En el conector final, si \(D\ge\zeta/2\), el término \(-k'b^{-\theta}D\) domina \(C+D_0(1+D_0+D)^{3/4}\) para \(b\) pequeño. Si \(D<\zeta/2\), el comienzo en radio \(r_0<\zeta/4\) y el redondeo llevan al entorno de oscilación \(\lambda\). La conexión para la cota inferior cuesta \(O(b^{\theta/2})\) y tiene diámetro \(O(b^{3\theta/2})\). Ambos errores se hacen pequeños frente a \(\lambda,\zeta\). Es suficiente el margen \(3\lambda\).

A nivel fijo la distancia entre centros de signo opuesto es al menos \(d_1=\min(2e_a,d)\), pues su diferencia es una interpolación convexa de dos números positivos. Entre niveles sucesivos un centro se mueve a lo sumo \((D_0+e_a)/m\). Cambiar de signo cuesta por lo tanto un diámetro al menos \(d_1-2r_0-(D_0+e_a)/m-O(1/R)\ge d_1/2\) y un pago a lo sumo \(-10-2A_0\) al aumentar \(m\). Entre centros del mismo signo la distancia en unidades del conector queda acotada por
\[
 C_{D_0} (m^{-1}+R^{-1})m^{2\Theta}+o(1).
\]
Es uniforme para \(m\) grande seguido de \(S\) grande porque \(2\Theta<1\). Se toma \(\sigma\) pequeño frente a \(1/m\). La duración es entonces comparable a \(S/m\), su \(B\) es a lo sumo \(C m^{-\theta}B_S\), y el coste de exceder uno en unidades del padre es \(C_p m^{-p\theta}\) por §15, más la falta de acceso exponencialmente pequeña. La unión sobre \(4m\) conectores cuesta a lo sumo \(p_c/100\) eligiendo \(p\theta>1\) y luego \(m\) grande.

Los prefijos de la franja media y los conectores que requieren módulos tienen una cota positiva de duración fijada antes de reducir \(\sigma\). Por §19 se fijan \(\varepsilon_0,\rho_0,r_0\) y cotas inferiores en los compactos, con coste de fallo a lo sumo \(p_c/10\) para los tests adicionales. Un \(W\) grande excluye por §18 las excursiones que alcanzan esa frontera desde los compactos y aún logran las cotas inferiores. El argumento funciona para ambos auxiliares y ambas referencias reales. Se paga \(4p_c/100\) por los cuatro tests de segmentos. Queda probabilidad al menos \(p_c(1-4/100-1/100-1/10)>p_c/2\) de toda la preparación. Es una resta de fallos antes de condicionar por el encuentro central.

El orden consistente es fijar los datos de admisibilidad, \(V_0\), luego \(a,\beta_0,A_0,b,m\), las tolerancias y compactos, \(W\) suficientemente grande, \(H\), la lista de pedidos, \(\pi\), \(\sigma\) y por último \(n\) grande. Se puede reducir \(q_*\) tras conocer \(W\) y las tolerancias. La exigencia \(k_2\le k_0\) de §35 se satisface de entrada con una constante común pequeña. No encontré dependencia circular en esta elección.

### Balance de valores, líneas 104–187

Escribiendo \(\Delta_e=P_e(T^-)-P_e(T^+)\) se tiene \(Z^-=-(\Delta_1+\Delta_2)/2\), \(Z^+=0\). Las ventajas del signo menos y del signo más para los respectivos grupos son ambas \((\Delta_1-\Delta_2)/2\ge d/2\). En particular los signos ganadores están identificados entre muestras aunque difieran las posiciones \(T^\pm\), las dos listas y las alturas absolutas.

El camino de signo constante cancela \(M^\nu\) con el primer pedido posterior y cada \(U_l^\nu\) con el pedido correspondiente. Queda
\[
 A_{\nu,e}=V_f+(m+2)H+Z^\nu+P_e(T^\nu).
\]
La cuenta de errores en unidades de \(\varepsilon_0\) es \(1+4+m+(m+2)+m=3m+7\), más \(3\lambda\). El \(3m+8\) de (31.3) tiene una unidad de holgura. Esto funciona con los extremos reales de los caminos activos en las puertas, gracias a los módulos. El test del cambio se utiliza sólo en la franja media.

Si falta alguna puerta activa y el camino evita la región, la cota exterior \(D_0\) sigue valiendo después de toda intervención. Si toca la región, la suma de diámetros de sus piezas domina \(Z_*-W\), aunque el máximo ocurra en la otra cara del salto artificial. Las puertas activas sólo pueden restar \(2r_0(m+2)\) a lo que se descuenta. El resto de (31.4) es una función de \(Z_*\) acotada superiormente ya que \(3/4,\xi<1\). Su supremo no depende de \(H\) y cada puerta activa cobra a lo sumo \(H+C_0+1\). Así se puede excluir toda trayectoria con a lo sumo \(m+1\) puertas activas por más de una unidad frente al testigo de \(m+2\) puertas.

Si todas son activas y hay \(J\) cambios de signo, el conector que desemboca en \(\nu_l\) en cada cambio da a lo sumo \(-10-2A_0-U_l^{\nu_l}\le-9-2A_0\) después de la compensación. El único desacople adicional es \(M^{\nu_0}-M^{\nu_1}\), nulo si el primer conector no cambia y absorbido por \(2A_0\) en caso contrario. Si \(\Lambda\) es la suma de los déficits respecto al pedido redondeado más \(\varepsilon_0\), quedan
\[
 \mathrm{valor}\le A_{\nu_m,e}+E_0-\Lambda-9J,\qquad
 E_0=3\lambda+(3m+8)\varepsilon_0<3.03\lambda .
\]
Para \(\delta_0=\min(1,d)/10\) se cumple \(2E_0+\delta_0<0.161\min(1,d)<\min(1,d/2)\). Un camino que supere el óptimo ordinario menos \(\delta_0\), incluso con salto, tiene \(J=0\), signo ganador y \(\Lambda<1\). Por tanto en cada puerta cobra al menos el pedido menos uno. Reteniendo en la misma cuenta el verdadero pago medio en vez de su cota superior se obtiene \(U_{\mathrm{medio}}\ge M^{\nu_0}-2E_0-\delta_0>-1\), que activa el confinamiento ya comprobado.

### Ley del refresco, líneas 189–226

Las localizaciones y tiempos de las bandas dependen sólo de los exteriores. El número de pedidos que se ensayarán está acotado antes de elegir \(\pi,\sigma\) porque \(H\) se fijó y los ajustes están en una malla finita. Para una puerta, una muestra y un pedido \(w\), sean \(B'\) las bandas a refrescar y \(\xi'\) los relojes del resto de esa puerta en su auxiliar. Si \(\mu\) denota la ley ordinaria de las bandas, escribo
\[
 d_w(\xi')=
 \frac{\int {\bf1}_{E_w}(\tau){\bf1}_{G_{0,w}^c}(\xi',\tau)\,\mu(d\tau)}
      {\mu(E_w)} .
\]
Por §26, \(\mathbb E d_w(\xi')\le\pi\) dada la pareja de exteriores, porque en el auxiliar las bandas y su complemento son independientes y \(E_w\) es local. Aquí sería incorrecto sustituir el auxiliar por la muestra real condicionada en su exterior fuera de la región. La unión de Markov sobre los pedidos y muestras cuesta \(C_{\rm list}\sqrt\pi\) y deja probabilidad al menos \(p_c/4\) para la preparación y todas las cotas \(d_w\le\sqrt\pi\). De este modo la selección posterior de \(w\) mediante los conectores no introduce un sesgo sin pagar.

El refresco se efectúa también en los resultados de referencia que no pasan los tests. En cada muestra, dados los exteriores y antes de exigir éxito, los relojes retenidos y los nuevos forman exactamente el producto ordinario. Las dos primeras puertas tienen las mismas bandas, niveles y eventos locales entre muestras, por el traslado entero y la construcción determinista de §§25–26. Las demás son independientes entre muestras. Hay \(2+2m\) sorteos independientes de eventos locales, uno por puerta usada en común o por puerta individual. Dentro de una puerta doble se pide **un** evento conjunto. Dados los datos de preparación aceptados, la probabilidad de esos eventos es al menos \(p_\sigma^{2m+2}\). Una vez exigidos los premios, cada nueva banda tiene la ley \(\mu(\cdot\mid E_w)\). Por la fórmula de \(d_w\), la unión de los fallos de \(G_0\) en los dos auxiliares cuesta a lo sumo \(2(m+2)\sqrt\pi\). No se multiplican probabilidades condicionadas de las dos verificaciones de una puerta común. Esto prueba
\[
 p_*=(p_c/4)p_\sigma^{2m+2}(1-2(m+2)\sqrt\pi)>0 .
\]

**Contraejemplo a una lectura más fuerte.** La configuración sin una sola marca en las bandas de una puerta finita tiene probabilidad estrictamente positiva bajo el producto ordinario. Un prefijo que cobre el nivel alto interno exigido en §25 es imposible en esas bandas vacías. Por tanto, condicionar en los premios sí modifica las marginales. La frase de §31, líneas 208–213, se refiere correctamente al refresco incondicional dado el exterior. El éxito ulterior sólo restringe esa ley.

### Entradas y salidas de las puertas, líneas 228–272

Un camino contenido en \(|x|\le W\) se evalúa con los mismos relojes en la muestra real y en su auxiliar refrescado. El que sale y nunca visita una banda conserva sus marcas en la referencia real, donde §18 da la cota de inactividad con \(L_1=1\) para \(\sigma\) pequeño. Consideré en particular un camino que sale del área común y vuelve muchas veces a una banda. En la partición a nivel \(W/2\), cada componente interior retenida tiene una visita en \(|x|<W/8\) y al menos un extremo en el nivel de división salvo \(1/R\). El diámetro satisface \(D_i\ge W/4\). Las piezas complementarias no contienen visitas a las bandas y sobreviven en la referencia real. Con \(M\ge1\) piezas retenidas hay a lo sumo \(M+1\) complementos. En un cruce por salto se puede cortar justo antes de la entrada y justo después de la salida, incluyendo la marca en la pieza retenida una sola vez. La otra convención, aplicada consistentemente, tiene el mismo margen. Entre marcas la trayectoria transversal es afín. Los intervalos en el nivel de división se asignan al interior.

Los extremos a extender están cerca de \(W/2\) en valor absoluto. Con \(W,V_0\) fijados y \(\sigma\) pequeño, la conexión desde o hacia ese extremo tiene coste a lo sumo uno y diámetro a lo sumo uno. Así, permanece dentro de \(W\) y lejos de las bandas, por lo que existe también en el auxiliar refrescado. La extensión completa tiene diámetro al menos \(D_i\), incompatible con una puerta activa de radio \(r_0\). La inactividad auxiliar con \(L_1=8\) da \(U_i\le2+\varepsilon_0(1+W)^\xi-8D_i\le-4D_i\). Cada complemento tiene al menos un extremo acotado y paga \(U'_i\le1-4D'_i\) por §18. Si \(D_\Sigma\) es la suma de todos los diámetros,
\[
 U\le M+1-4D_\Sigma\le 2M-4D_\Sigma\le-D_\Sigma\le-D
\]
porque \(D_\Sigma\ge MW/4\) y \(W\ge100\). Las extensiones son testigos individuales de desigualdades. Pueden reutilizar la misma marca en testigos distintos sin requerir independencia. En la partición del camino original ninguna marca se contabiliza dos veces.

### Igualdad de la separación y de los registros, líneas 274–304

Antes del cambio, en una muestra los dos ganadores inferiores son óptimos de la franja media entre sus propios extremos, ambos de radio \(2e_a\). Usan una marca común en el tercio medio y están separados en los últimos \(2\beta_0\). Por consistencia hacia el mismo perfil no pueden separarse y luego reencontrarse. Su separación única queda, por consiguiente, en \(|s|\le a-\beta_0\) y ambos sitios están en \(|x|<1/8\). Es interior a la celda pues \(a<1/20\) y \(d_j/(2R)>1/4\).

Ahora fijo **un mismo grupo entre las dos muestras**. Los ganadores tienen el mismo signo en la primera puerta doble y alcanzan el nivel de encuentro en ésta y en la puerta simple. El encuentro entre muestras lo da el primer intervalo corto de cada puerta por §§25–26. Los extremos de los dos tramos cortados en las caras posteriores son los mismos por traslación. Desde la primera marca hasta salir de la puerta simple, ambos permanecen en la misma banda. En la franja media quedan en el área compartida. Desde la entrada en la doble hasta la segunda marca usan la misma banda. Así los segmentos se pueden intercambiar. Una diferencia de pagos mejoraría a uno de los ganadores, y con pagos iguales la elección inferior obliga a igualdad punto a punto en el tramo. Los instantes de las marcas de empalme pueden depender del grupo, pero ambos tramos contienen toda la franja media. Se obtienen los mismos dos caminos allí y la misma marca de separación por traslación.

Tras cualquier sustitución permitida se repite únicamente el argumento de intercambio para los valores, con el umbral \(10L_0/B=o(1)<\delta_0\). El testigo con salto que supera el piso y el óptimo ordinario de la otra muestra vuelven a tener el signo y los niveles necesarios. El instante consultado en la celda descendiente queda estrictamente entre las marcas de empalme, y todo el tramo, con ambas caras del salto, queda en los relojes comunes. La desigualdad de la sección 3 de este informe concluye la igualdad truncada. Si el sitio consultado fuera muy lejano, la existencia misma de un testigo sobre el piso contradiría el confinamiento. No interviene una unión sobre los sitios, instantes o llenados. Las estimaciones deterministas ya se aplican a cada uno de ellos en el mismo evento de éxito.

## 5. Cómo se emplea después

1. En §33 la inserción en \(k\) o \(k+1\) sólo requiere comparar las opciones ordinarias de \(m=0\) y las de la marca con \(|m|\le1\), sumando uno al quedarse. Hay una oferta ordinaria óptima de valor relativo cero. Las opciones truncadas no pueden ganar. Se toma primero el menor sitio posterior óptimo y luego el menor predecesor óptimo allí. La consistencia hacia el perfil vuelve esto equivalente a leer la separación. Para la otra densidad, al trasladar el precio de integración por \(X\), las comparaciones de las dos listas en las dos filas centrales tienen una entrada verificada por los filtros. En la fórmula de §6 para \(\Gamma\) las cuatro diferencias locales sólo usan sitios de \(k-1\) a \(k+3\). El núcleo auxiliar con a lo sumo \(R_0\) marcas desplaza a lo sumo \(R_0\) sitios y paga a lo sumo \(R_0\). Es suficiente leer \(|m|\le R_0+3\le2R_0\). Una entrada al piso suma a lo sumo \(-10L_0+R_0+C_4L+1\), por debajo de los términos centrales conservados, de orden \(-O(L)\). Al omitir una fila central queda la otra. La igualdad de los truncados basta para ambas densidades sin igualar \(X\) entre muestras.
2. En §34, aplicar la inserción condicional de §1 al interior de una región da \(p_C=\mathbb P(\text{separación en }C\mid\mathcal O_C)\). Ambas ubicaciones posibles de la marca están dentro de la región aunque \(k+1\) esté fuera de la celda. Se cuenta la separación una vez. Con dos copias del mismo exterior, el éxito de §30 implica \(p_C\ge p_*\). Al intervenir cuatro columnas durante \(L\le\log n\), los exteriores de todas las celdas que contienen al par original permanecen iguales. La separación de la imagen puede estar en otra celda, a distancia temporal a lo sumo \(L\). El margen polilogarítmico de (29.6) cubre precisamente ese punto original y evita condicionar el control de escalas a una separación escogida.
3. En §35, las dos piezas de cada corona temporal tienen longitudes entre \(3q_h/4\) y \(5q_h/4\). Sumar los errores da \(Cq_\ell^{\theta/2}\le q_\ell^{\theta/4}\) para \(\ell\) grande, y sumar los diámetros de las conexiones da \(Cq_\ell^\theta\le q_\ell^{\theta/2}<1/2\). Al concatenar hacia atrás desde radio \(1/2\) todas las consultas quedan en radio uno. Los descuentos a niveles más profundos dominan \(k_2q_\ell^{-\theta}\). Estas son las dos pruebas requeridas por §30. Para borrar una marca se concatenan una conexión posterior y una anterior en el mismo sitio, con los márgenes de los tests reforzados. El número de piezas a nivel \(h\) crece a lo sumo como \(C2^{(1+2\Theta)(h+1)}\). Los momentos arbitrarios de §18 absorben esta unión, sin hipótesis de independencia de las coronas tras observar ganadores.
4. Al iniciar un intento, la restricción al éxito del acoplamiento ordinario proyecta para un descendiente \(D\) una marginal a lo sumo igual a la ley ordinaria revelada multiplicada por \(p_D\). La transición correcta de la medida de separación usa \(p_D/p_C\ge p_D\). El complemento por el producto de los residuos dividido por su masa común restituye exactamente ambas marginales. El certificado de éxito sólo sirve para el argumento determinista posterior. En particular, el antiguo interior no se condiciona otra vez como si quedara fresco.
5. Para continuar el intento, \(D_\ell\) contiene la separación que produjo el certificado. Las celdas posteriores pueden no contenerla. La parte ya revelada de \(\mathcal U_{D_\ell}\) es común, los relojes de radio dos que quedan fuera de esa región durante su intervalo son comunes por la franja media, y el nuevo llenado común completa **una** sustitución de todo \(\mathcal U_{D_\ell}\). Fuera de los fallos de las coronas el certificado cubre la consulta en cualquier celda posterior contenida en \(D_\ell\). Sólo se integran instantes sin marca, lo cual vale casi en todas partes por la medida temporal. La masa buena \(b_h\) es la misma en ambos lados, y dividirla por \(\max(p_{D_h}^{(1)},p_{D_h}^{(2)})\) da la dominación necesaria para completar otra vez por residuos. El argumento de §35 conserva la transición de cada marginal dado el historial conjunto. La cancelación posterior del denominador contra el peso de transición se usa tras integrar desde el padre. No se postula una cota positiva uniforme de \(p_{D_h}\) para descendientes inadmisibles.

## 6. Aclaraciones que recomendaría incorporar

* En §30, líneas 52–62, explicitar que un llenado permitido es localmente finito, con tiempos distintos incluso al combinarlo con las marcas retenidas en cada muestra, y que se usa la evolución desde el mismo pasado anterior a la región. La palabra inglesa *simplicity* puede significar sólo ausencia de puntos repetidos en espacio-tiempo. La convención de §1 y las dos caras de cada marca indican la lectura temporal empleada en la prueba. Una regla con actualizaciones simultáneas requeriría definición aparte.
* En §31, tras la línea 213, escribir que la ley ordinaria se conserva antes de restringir a los premios y que el éxito da una submedida dominada. La fórmula explícita de \(d_w\) anterior permite comprobar qué se condiciona incluso en una puerta compartida.
* En §31, líneas 286–303, precisar que las dos marcas de empalme se eligen para cada par de caminos, que se cortan ambas en el lado posterior y que la parte de cada puerta que se intercambia queda en su banda activa común. La coincidencia de todas las consultas no exige una pareja de marcas universal.

Estas aclaraciones no cambian las estimaciones ni precisan fortalecer las hipótesis probabilísticas para el uso de §§33–35. No propongo reemplazar ninguna de las dos demostraciones centrales.

