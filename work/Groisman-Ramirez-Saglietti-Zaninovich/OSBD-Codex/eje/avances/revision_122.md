# Revisión adversarial de [122] · Cancelación por el prefijo

**13 de diciembre de 2026. Dictamen favorable a (1)–(5) bajo las entradas citadas.** Revisé [122](122_cancelacion_entre_dos_grupos_de_visitas.md), prefijo SHA256 f2e40aa77d67. En particular (3) es una cota en primera media para la esperanza condicional, uniforme en el conjunto determinista de visitas de la derecha. (4) requiere el peso de media cero de [121](121_suma_por_partes_en_el_reparto_de_saltos.md), prefijo 60209012c263, que tomo como entrada con su sigma álgebra y sus cotas literales. (5) se refiere al módulo de una diferencia de medias para un intervalo determinista. No identifico con esa diferencia un error físico, ni obtengo el mismo exponente para la media del módulo.

La caja raíz es determinista, de $M\asymp\ell^{1+\tau}$ filas independientes de Poisson de tasa uno, $T=M\lambda$, $\lambda\asymp\ell$. Los márgenes de $J_0$ son de proporción fija positiva. Uso $\tau=24\cdot10^{-6}$, $d=50\cdot10^{-6}$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $\Lambda\asymp\log(2+\ell)$, y $K$ para constantes por potencias fijas de $\Lambda$. Los parámetros de comparabilidad y los grados polinómicos de las ventanas se fijan de antemano. Tomo la convención de [117](117_diferencias_mixtas_con_exigencias_previas.md) de anular todos los costos individuales y conjuntos y todas las diferencias mixtas en inviabilidad total. Por [06, (3)] el cambio respecto de la convención individual cuesta una excepción de potencia arbitraria, incluso al sumar en $M$ filas, usando los momentos del total de marcas de media $M^2\lambda$.

## 1. Radio $n$ y comparación con el costo en la raíz

Puse $n=\lfloor\ell^{1/10}\rfloor$, $f_i=i-4n-1$. La banda contiene las filas $i-4n,\ldots,i+5n-1$. El índice local de la fila estudiada es siempre $4n+1$ y las $2n+1$ filas de posibles anclas y sustituciones son interiores. El último cruce en cada frontera y los lados en las marcas se usan en el mismo orden que en [12](12_reinsercion.md). Para dos óptimos entre cortes dados, los máximos y mínimos coordenados de sus cortes mantienen entre ambos la suma de las cuentas por fila, pues cada cuenta es diferencia de dos valores de un contador. Resultan óptimos ambos vectores. Así se puede elegir el mayor vector, que prolonga la permanencia en las etiquetas menores. La restricción entre dos de sus cortes es canónica en la caja respectiva, pues una mejora de peso o un desplazamiento posterior de sus cortes internos que conserve el óptimo se podría pegar al resto. De ahí que el cálculo en la banda, incluidos los lados de entrada y salida, coincida con el de la raíz.

En un intervalo temporal acotado quedan finitas palabras recortadas por los dos extremos y sus lados. En cada una, tanto las marcas de la canónica como las alternativas entre dos marcas fijas se obtienen por comparaciones finitas. Para el supremo se pueden separar además la igualdad de tiempos y el orden estricto. Se obtiene medibilidad conjunta y medibilidad del supremo, incluyendo puntas elegidas con los relojes. El radio, la fila local y el tope $K_*=(\log(2+\ell))^{200}$ no dependen de la pendiente. La regla es invariante por traslación y acotada por una potencia. En duración nula su valor es cero, convención de [12]. En la raíz esta posibilidad se paga por [08, (2)](08_geometria_minima.md) con $h=9n$.

**El rango importa.** [20, (6)] se formuló para radio $\ge\ell$, y el segundo ensayo de [01, (1)] exigiría una altura $\ge\ell^{1/8}/2$. Ninguno de esos enunciados se aplica al radio de [122]. Rehice la comparación de [122, §1] sin esas extensiones.

* Por [01, §5](01_dos_omisiones.md), $\Pr(O_i)\le K/\ell$. Sus hipótesis de altura y márgenes valen con $c=\tau/2$ y distancia a los bordes $\gg\ell$. Usar $\sqrt\lambda$ en lugar de $\sqrt\ell$ en las cotas de esa nota sólo cambia constantes. En la canónica que omite $i$ elijo un tiempo entre las filas inferiores y las superiores compatible con ella. Hay espacio para avanzar $C_A\Lambda$ unidades de tiempo por [08, (2)] en las dos partes macroscópicas. La primera marca de $i$ a partir de ese tiempo aparece dentro de ese lapso salvo excepción arbitraria por el control simultáneo de huecos. Se la inserta suprimiendo las marcas que estorban hasta ella. En tan poco tiempo no pueden haber quedado comprendidas $\lceil\Lambda^{12}\rceil$ filas completas por [08, (2)]. Se pierden marcas de a lo sumo $C\Lambda^{12}$ filas y en cada una $O_A(\Lambda)$ por Chernoff simultáneo. Así $c_i\le C_A\Lambda^{13}<K_*$ para $\ell$ grande. Los controles de cuentas y huecos son previos a elegir el tiempo.
* Si la canónica visita $i$, ambos costos se anulan. En la omisión, elijo un óptimo con la visita obligatoria. Si tiene con la canónica una marca común a distancia $\le n$ en filas a cada lado de $i$, tomo las comunes consecutivas que encierran la fila. El déficit del injerto que conserva las dos marcas es no negativo y $\le c_i$, al ser no negativas por optimalidad libre las pérdidas en las otras piezas. También es $\ge c_i$ porque el injerto solo permite la visita. Esto usa la obligación de visitar $i$ en la definición de la regla y sigue siendo válido con otros óptimos de costo cero. Cualquier otra sustitución admisible cuesta $\ge c_i$ por la misma prolongación. Por tanto, fuera de la excepción del tope, hay igualdad.
* Si falta la marca en un lado, una franja determinista de ese lado, entre distancias $n/4$ y $n/2$ redondeadas, carece de marcas comunes. Hay dos franjas posibles. Cada restricción tiene déficit $\le K_*$ respecto de sus propios extremos por sustitución. La duración de ambas es comparable con $h\ell$ por [08, (2)], con $h\asymp n$ y $h^{-1/3}\sqrt{\Lambda+K_*/s_h}=o(1)$. Sirve [08, §3] con altura mínima $\ell^{1/20}$ y tolerancia $K_*\ll s_h/\Lambda$. Se obtiene en una de $O(\Lambda)$ fronteras prefijadas un cruce separado de la canónica por al menos $c w_n/\Lambda^3$. Aun si se produjeran dos cortes separados sin designar portadora, uno queda a la mitad de esa distancia o más del último cruce canónico.

En cada frontera uso [08, (4)] en la raíz con peso $\mathbf1_{O_i}$. El peso sólo necesita la canónica en la cara que contiene a $i$. Al elevar la otra cara en la celda del último cruce canónico y a lo sumo en igual cantidad en el resto, se conserva ese último cruce y su lado. Por herencia queda invariante la restricción de la cara conservada y con ella el peso. Aquí el corredor de perfiles es $K w_M$ porque los dos márgenes son macroscópicos, mientras que el ancho de las celdas del reparto es de orden $w_n/\Lambda^3$. No se requiere que el corredor sea de ancho $K w_n$. La separación permite [08, (4)] pues $(K_*+1)/s_h\le\ell^{-\eta}$ con $\eta>0$ fijo. Se retira la regularidad antes del cambio de ley. La unión da
$$
 \Pr(Z_i\ne c_i)\le K\,\Pr(O_i)/s_n+O_A(\ell^{-A}).
$$
En esta fórmula se incluyó la excepción de inviabilidad. Multiplicar por el tope en el acierto y pagar los fallos por los momentos del total de marcas prueba (1). Sería insuficiente aplicar sólo la estimación de separación sin el peso de la omisión. Tampoco hace falta tratar la omisión canónica como un mero test de existencia de [119, (1)].

## 2. Supremo con la ley privada de $9n$ filas

Comprobé (2) por [111, (2)](111_ventanas_multiples_con_un_presupuesto_global.md). Mantengo las etiquetas globales de las filas incluso en la banda privada. Sean $x,z'$ extremos de entrada y salida y $x_0,z'_0$ los centros de sus celdas deterministas. Por hipótesis $z'_0-x_0=9n\lambda+O_{\log}(w_n)$ y los anchos son $\le w_n$. Para todas las elecciones de extremos la pendiente real es
$$
 \theta=(z'-x)/(9n)=\lambda+O_{\log}(\ell n^{-1/3})\asymp\ell .
$$
La estimación de duración se usa simultáneamente para las cajas entre las celdas, a ambos lados de las puntas. En cualquier óptimo que omita la fila se puede extender una fila adyacente para darle duración cero a la omitida. La lista sigue siendo compatible con todas las marcas elegidas. Las eventuales marcas adicionales permitidas por esa lista contradirían la optimalidad. En los cortes interiores las cuentas cerradas de [111] son compatibles debido a la ausencia casi segura de tiempos coincidentes entre marcas distintas.

Para el tiempo común $z$ de la fila omitida, aplicando [08, (2)] a las primeras $4n$ filas se obtiene
$$
 z=x+4n\theta+O_{\log}(w_n)=x_0+4n\lambda+O_{\log}(w_n).
$$
Las distancias del centro de esta ventana a las dos celdas son de orden $n\ell$, y $K w_n=o(n\ell)$. Al cubrir los posibles $z$ por los tercios centrales de intervalos de longitud $3\ell$ en una malla determinista de paso $\ell$, hay a lo sumo $K n^{2/3}$ opciones. Todas las ventanas que se usan quedan estrictamente dentro de la caja para cualquier elección de los extremos. Casi seguramente sus puntas están libres de marcas.

A la izquierda de $z$ en la primera punta de la ventana hay una fila activa de etiqueta $a<i$ y en la última punta una de etiqueta $b'>i$. Se puede elegir cualquiera compatible con los cortes allí. Si entre $a$ e $i$ hubiese $\lceil\Lambda^{12}\rceil$ filas intermedias completas, su duración sería $\le 3\ell$, imposible por [08, (2)] que da una cota inferior de orden $\ell\Lambda^{12}$. Igual para el otro lado. La restricción a la ventana en las filas $a,\ldots,b'$ alcanza el libre de ese rectángulo, pues cualquier mejora se puede concatenar manteniendo los tramos exteriores, incluso en las filas extremas que se comparten. Los bordes temporales son aquí deterministas y libres de marcas. En la restricción la fila omitida es estrictamente interior, su entrada está en el tercio central y su duración es cero.

Tras esta implicación se hace la unión sobre ventanas y pares $a,b'$ deterministas. Por ventana hay $O(\Lambda^{24})$ pares. En cada rectángulo el número de filas es $\le\lceil\Lambda^{c_0}\rceil$ con $c_0$ fijo suficientemente grande, y la ley sin condicionamiento es exactamente la de [111, §1]. Tomo $w=1$, umbral $0$. Para $e=c_0+c_1+5$ fijo se cumple $1\le\sqrt\ell\,\Lambda^{-10e}$ eventualmente. Un óptimo de la restricción es testigo del déficit admitido. En regularidad [111, (2)] cobra a lo sumo $\Lambda^{14e}/\ell$ puesto que $X\ge0$. La regularidad de las cuentas tiene fallo de potencia arbitraria por Chernoff en malla entera y redondeo interior y exterior, con $c_1$ grande fijo. La justificación explícita se halla al comienzo de [112, §3](112_dispersion_en_todas_las_cadenas_casi_optimas.md), tras la elección de $c_1$ en §2. El supremo es cero si no hay ninguna omisión entre las canónicas ensayadas, y en otro caso vale a lo sumo $K_*$. Esto da (2), sin condicionar a qué ventana o qué etiquetas seleccionó el óptimo. El argumento no requiere [08, (6)].

## 3. Admisibilidad y suma en (3)

Sean $B$ y $f$ deterministas como en [120, §1](120_traslacion_local_del_costo_en_una_cara.md), con $B\subset J_0$, $\min B\ge f+4m$, $m=\lfloor\ell^{0.996}\rfloor$. La afirmación es trivial para $B=\varnothing$. En [12, (2)] el parámetro de radio es $n$, distinto del de [120]. Se verifican todos los requisitos.

1. En la banda de $9n$ filas se tiene $n\ge\ell^{1/20}$ y $g=n^{2/3}/\ell\asymp\ell^{-14/15}$ está entre potencias fijas. El §2 da exactamente (G) en la ley de esa banda, con pérdida polilogarítmica absorbible. El §1 da una regla única, para todo corte admisible, con la herencia requerida.
2. En la raíz los márgenes de la banda son $f_i$ y $M-i-5n+1$, ambos $\gtrsim M$ uniformemente. Vale $m\le f_i/2$ pues $m/M\to0$, y $m/n\asymp\ell^{0.896}$ permite $\gamma'=0.8$. La información $\mathcal W$ de los relojes hasta $T$ en las primeras $f$ filas cabe en el prefijo permitido, pues
$$
 f_i-m\ge f+3m-4n-1\ge f .
$$
Se trata de las filas reales completas hasta la hora terminal determinista, como se ve también en [12, §4] al revelar las marcas entre $T'$ y $T$ en la cara izquierda. El test no necesita conocer otras marcas que definan una rejilla global. La afirmación vale para toda variable medible en $\mathcal W$ de módulo $\le1$.
3. Con la misma regla, pendiente y horizonte auxiliar para ambos usos, [12, (2)] da
$$
 \begin{split}
 |\mathbb E[Y(Z_i-\mathbb E Z_i)]|
 &\le |\mathbb E[Y(Z_i-z_n(\lambda))]|
       +|\mathbb E Y|\,|\mathbb E Z_i-z_n(\lambda)|\\
 &\le C_\epsilon\ell^\epsilon (n^{2/3}/\ell)\,s_n/s_m .
 \end{split}
$$
El segundo test es uno. El centro desaparece sin invocar el módulo de cambio de pendiente de [12, (3)].

Para la suma, [117, (3)–(4)] con $l=M$ permite dominar la primera media del error de $D_B$ respecto de $\sum_{i\in B}c_i$ por
$$
 C_\epsilon M\ell^{12d-1-5/6+\epsilon}
              (\ell^{-1/24}+M/\ell)
 \le C'_\epsilon\ell^{2\tau+12d-5/6+\epsilon}.
$$
Esto usa $M>\ell$ eventualmente. El precio siguiente, de pasar a $\sum_{i\in B}Z_i$, es $\le K M/(\ell s_n)$ por (1). Cada error $E$ afecta la covarianza en a lo sumo $2\mathbb E|E|$. Sumando los tests centrados el precio restante es $\le C_\epsilon\ell^\epsilon M n/(\ell m^{1/3})$. Los tres exponentes antes de pérdidas son
$$
 2\tau+12d-5/6,\qquad \tau-1/2-1/30,\qquad
 \tau+1/10-0.996/3=-0.231976 .
$$
Todos son estrictamente menores que $-1/5$. Las constantes de [117] y [12] se eligen con una pérdida suficientemente pequeña, y los logaritmos se absorben. Esto prueba (3). La prueba no precisa que $B$ sea contiguo. Con $V=\mathbb E[D_B\mid\mathcal W]-\mathbb E D_B$, todo test da $\mathbb E[YV]$ y el test $\operatorname{sgn} V$ alcanza $\mathbb E|V|$. Así se verifica la interpretación en primera media. La uniformidad es sobre los datos deterministas de la caja, $B$ y $f$. No se ha probado simultaneidad para una selección de $B$ en el ambiente.

## 4. Peso del prefijo y árbol de intervalos

En este paso se usa [121, (1)] en la misma raíz. El $D_B$ de la entrada es el del ambiente original, con las mismas visitas y la misma convención de inviabilidad. La propiedad decisiva es que $W$ es $\mathcal W$-medible **después** del promedio de la malla y de los auxiliares y satisface $\mathbb E W=0$ exactamente. No se usa cada sumando previo al promedio como test de [12]. En las escalas de [120], el largo de celda $l$ y el de las fajas $u$ tienen exponentes $1.614$ y $1.602$. Con $b=\lceil\ell^d\rceil$ se obtiene para $(w_M/l)b/\sqrt u$ el exponente
$$
 \tfrac23(1+\tau-0.966)+0.03+d-0.801
   =-0.748267333\ldots .
$$
El margen absorbe el $K$ de [121, (1)] una vez fijadas sus precisiones. Así el test $\ell^{0.748}W$ tiene módulo $\le1$ y (3) da
$$
 |\mathbb E[W D_B]|=|\mathbb E[W(D_B-\mathbb E D_B)]|
         \le C\ell^{-0.948}.
$$
Puesto que $s_m\asymp\ell^{5/6-1/750}$, el residuo de [121] tiene exponente $-5/6+1/750+2d-0.01+\epsilon=-0.8419+\epsilon$. Basta por ejemplo $\epsilon=10^{-4}$ en ese uso. Tanto ese residuo como la contribución del peso son $O(\ell^{-5/6-1/400})$, lo que prueba (4). Si están invertidos los grupos, se renombra el de la derecha antes de elegir el prefijo, por la simetría de la diferencia mixta. Los datos vacíos dan interacción cero.

En cada nodo interno de [117, §3] el corte $f$ tras el último índice original del hijo izquierdo está en el interior con los márgenes requeridos. Los recortes dejan $\max A'_P\le f-4m$ y $\min B'_P\ge f+4m+1$ para los grupos no vacíos. Los dos hijos tienen inicialmente longitud al menos $\lfloor l_0/2\rfloor$, y $m/l_0=O(\ell^{-0.002})$. El número de nodos es $O(R/l_0)=O(q_R\ell^{1/500})$. La suma de los módulos de las medias recortadas cuesta a lo sumo $C q_R\ell^{-5/6-1/2000}$ por (4), ya que $1/400-1/500=1/2000$. Con el error de [117, (5)] se obtiene exactamente (5), con $2\cdot10^{-6}<1/2000$. Esta operación toma la esperanza de la suma con signo antes de aplicar la desigualdad triangular a las medias. Los argumentos verificados no intercambian ese orden ni autorizan todavía una transferencia a cortes elegidos a partir de la canónica.
