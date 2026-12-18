# Trayectorias de OSBD cerca del eje

**Acción, confluencia y saltos de las geodésicas del directed landscape**

**Manuscrito de investigación · Tomo IV · 14 de diciembre de 2026**

## Resumen

Una altura máxima puede ser estable aunque cambie mucho el camino que la realiza. Para estudiar este fenómeno comparamos las cadenas de OSBD con todas las curvas de acción casi máxima de un mismo directed landscape. El régimen es el de los tres primeros tomos. La escala de columnas $K$ y la duración por columna $\ell$ tienden a infinito con $K\le\ell^\nu$ para un grado fijo. Se incluyen todos los exponentes $0<a<1$ en $K=T^{a+o(1)}$ y el centrado por la forma física.

La comparación da una tolerancia explícita tanto en el déficit como en las posiciones. Para puntas y umbral deterministas obtenemos convergencia de los conjuntos de curvas al mismo umbral. Cuando se mueven las puntas, la prueba conserva el límite variacional de los déficits. En el paisaje acotamos la probabilidad de encontrar varias curvas disjuntas casi óptimas entre dos ventanas, incluso si sus tamaños son muy distintos.

Fijando una punta y variando la otra a tiempo fijo, las geodésicas forman una familia ordenada con saltos. Damos una aproximación simultánea del grafo de todas ellas, incluyendo las dos alternativas en cada salto. Bajo las reglas de elección de la última parte se obtiene además convergencia de Skorokhod de trayectorias completas. Estos resultados se acoplan con el campo de alturas del tomo I.

## Modelo y comparación principal

**Coordenadas.** En cada columna entera un reloj de Poisson de tasa uno actualiza $h_i\leftarrow 1+\max(h_i,h_{i-1})$, con independencia entre columnas. Sean $B\ge2$ fijo y $z=(x,s;y,t)\in[-B,B]^4$ con $t-s\ge1/B$. Con $T=K\ell$, $w=2\ell K^{2/3}$ y $s_K=\sqrt\ell K^{1/3}$ observamos la caja de extremos
$$
           (Ts+w x,\lfloor Ks\rfloor),\qquad
           (Tt+w y,\lfloor Kt\rfloor).
$$
Reiniciamos en la caja con perfil comprendido entre la semilla y el plano. Las dos columnas extremas se incluyen. El centro de la altura es $K g(\ell)(t-s)+b_\ell w(y-x)$, con $g$ la forma física de [Vol] y $b_\ell$ cualquier apoyo superior determinista en $\ell$.

**Déficits.** Para cada cadena admisible, $d$ es la diferencia entre la altura máxima de ese perfil y el premio de la cadena, dividida por $s_K$. Su curva $f$ se obtiene al interpolar los tiempos de corte entre columnas, restar la recta característica y ajustar las puntas como en [185, §1]. Para una curva continua $\gamma$ en el paisaje, $a$ es la diferencia entre el valor $\mathcal L(z)$ y la acción de $\gamma$ definida en [183, §1].

**Teorema A. Aproximación bilateral.** Sea $R=K^\epsilon$ con $\epsilon>0$ suficientemente pequeño según el grado, como en [184]. Escribamos
$$
          E_R(q)=\sqrt{q/R}+R^{-2/3}\log^{2/3}(2+R).
$$
Para cada $D\ge1$ fijo, en el acoplamiento de [87] y salvo probabilidad $O(R^{-100})$ se tiene lo siguiente.

* Para toda cadena con $d\le D$ y cada elección de cortes existe una curva de déficit $a\le d+C R^{-3}$ a distancia uniforme de $f$ a lo sumo $C E_R(d)$.
* Para toda curva con $a\le D$ hay una cadena que visita todas las columnas, con $d\le a+C R^{-3}$ y alguna representación a distancia uniforme de $\gamma$ a lo sumo $C E_R(a)$.

Las cotas valen simultáneamente en las cajas del dominio y los perfiles, con las perturbaciones de [184, §1]. Al sustituir $w$ por $\tau$ en las puntas se usa $b_\ell\tau(y-x)$ en el centro de la altura. En la dirección de recuperación, una geodésica se aproxima por cadenas con pérdida permitida. El capítulo [190] precisa cuándo se puede conservar un umbral exacto.

## Tabla de alcances

| Resultado | Elecciones y alcance | Prueba |
|---|---|---|
| Acción | Todas las curvas con déficit acotado, puntas en un compacto, perfiles y cortes elegibles | [183]–[185] |
| Diámetro | Una pareja determinista, con error lineal en la tolerancia para cada radio fijo | [186]–[187] |
| Subniveles | Convergencia variacional en puntas variables. Distancia de Hausdorff al mismo nivel para datos deterministas | [188]–[190] |
| Curvas disjuntas | Ventanas deterministas. Extremos dentro de ellas elegidos con el paisaje | [191]–[194], [204] |
| Confluencia | Dos orígenes deterministas y un destino determinista común. Separación máxima y sus momentos | [195]–[196] |
| Puntas móviles | Centro determinista con perturbaciones incluso elegidas después de ver el campo | [197] |
| Plazos múltiples | Identidad para toda palabra finita con prefijos ordenados. Repulsión en el modelo de Poisson | [198]–[203] |
| Grafo y saltos | Intervalo y punta inmóvil prefijados. El cambio de parámetro usa una selección ordenada | [205]–[207] |

En [Vol], [Forma] y [Obs] están respectivamente los resultados sobre el campo, la expansión del centro y las simetrías y leyes conjuntas que se usan aquí. La numeración de los capítulos es común a la colección. Los enlaces de capítulos anteriores remiten a la ficha del tomo correspondiente. Los números de fórmulas se reinician en cada capítulo.

**Dos parámetros espaciales.** En este tomo el índice de columna, a escala $K$, sirve de parámetro de tiempo del paisaje. La posición aleatoria en esa representación se lee en los tiempos de las marcas. Al pasar a las columnas de un camino a tiempo físico fijo hay que cambiar de coordenadas. Esa comparación se aborda por separado en el capítulo 209 del tomo siguiente.

## Acción, diámetros y estabilidad

Para $z=(x,s;y,t)$ la acción es el ínfimo sobre particiones finitas,
$$
       W_z(\gamma)=\inf_{s=t_0<\cdots<t_m=t}
          \sum_{j=1}^m\mathcal L(\gamma(t_{j-1}),t_{j-1};
                                                \gamma(t_j),t_j).
$$
Las curvas unen las dos puntas. El conjunto $\mathcal C_z(a)$ de las de acción al menos $\mathcal L(z)-a$ es compacto para todo $a\ge0$, simultáneamente en las puntas. Para una pareja determinista hay una sola geodésica $\Gamma_z$ casi seguramente.

**Teorema B. Puntas móviles.** Alrededor de un $z$ determinista del dominio del teorema A consideremos todas las $z'$ obtenidas moviendo cada posición en a lo sumo $\delta\le1$ y cada tiempo en a lo sumo $\eta\le 1/(10B)$. Para $0<r\le1$ y $0\le a\le1$, con las trayectorias parametrizadas linealmente en $[0,1]$,
$$
 \begin{split}
 &\Pr\left\{\sup_{z'}\ \sup_{\gamma\in\mathcal C_{z'}(a)}
                         \|\gamma-\Gamma_z\|_\infty>r\right\}\\
 &\qquad\le C_B\min\left\{1,
       \frac{\delta+\eta^{2/3}\log^{2/3}(2/\eta)}r+
                  \frac a{r^2}\log^2(2/r)\right\}.
 \end{split}
$$
Se toma el valor continuo en $\eta=0$. Ésta es [197, (1)]. Para tiempos y destino comunes, si se desplaza el origen en $d>0$ y $H=t-s$, la probabilidad de separación máxima mayor que $r$ es comparable con $\min(1,d/r)$ hasta $r=c_0 H^{2/3}$ por [196]. Las constantes de esa última comparación son absolutas.

**Mecanismo.** Para las curvas casi óptimas de una misma pareja, [186] inclina el premio en una partición de tiempos. La invariancia de los residuos parabólicos da un cálculo de segundas diferencias. Para cambiar de puntas, [197] compara con curvas en los extremos de la ventana. Se recorta el camino en dos instantes a la vez para controlar un incremento, sin acumular el déficit de todos los nodos.

## Repulsión entre ventanas desiguales

Fijemos dos tiempos deterministas $s<t$, $H=t-s$, $0\le e\le f\le1$ y $a\ge0$. En esos tiempos se fijan intervalos de radios $e H^{2/3},f H^{2/3}$ en cualquier orden. Para $k\ge2$ entero sea $\mathcal A$ el evento de existencia de $k$ curvas entre esas ventanas, disjuntas en posiciones en todos los tiempos interiores y con suma de déficits a lo sumo $a H^{1/3}$. Cada déficit se mide entre las puntas de la propia curva. Se permiten coincidencias en los dos extremos.

**Teorema C. Desigualdad asimétrica.** Sean $m=k(k-1)/2$, $\alpha=\max(a,\sqrt e)$ y $F=\max(f,\alpha^2)$. Para $0<\alpha\le1/2$,
$$
        \Pr(\mathcal A)\le C_k\log^{C_k}(2/\alpha)
                                \alpha^m F^{(k^2-1-m)/2}.
$$
Para $\alpha=0$ la probabilidad es cero. También se tiene la cota
$$
        \Pr(\mathcal A)\le C_k\big(a+\sqrt{f\log(2/f)}\big)^{k^2-1}
$$
con el valor continuo en $f=0$. Si ambas ventanas son puntos esto da $C_k a^{k^2-1}$. Para tres curvas y una sola ventana que se estrecha, la primera desigualdad conserva la potencia tres en $\alpha$.

La primera parte de la prueba usa la repulsión de varias filas de la correspondencia de Robinson–Schensted–Knuth y la prolongación de cadenas libres. En [202] se identifica la pérdida de premio al exigir plazos individuales mediante una tabla triangular de brechas. La tabla y las estimaciones de puentes permiten tratar las dos escalas en [203]. Para el pasaje al paisaje, [204] aplica la comparación en una dirección auxiliar, con umbrales de tamaño que pueden depender de los radios.

[BGH] estudia geodésicas disjuntas con restricciones sobre las puntas. Las estimaciones de [194] y [204] permiten también déficit positivo. Las conclusiones cualitativas sobre ausencia de ciertas configuraciones se sitúan respecto de [Dau] y [DP] en [204].

## Saltos y convergencia de las familias de trayectorias

Fijemos $s<t$, un destino $(y,t)$ y un intervalo determinista compacto de posiciones iniciales $I$ de longitud positiva. Para todos los $x\in I$ a la vez, las geodésicas desde $(x,s)$ al destino son las dos versiones $\Gamma_x^-,\Gamma_x^+$ de [205]. En cada punto determinista coinciden casi seguramente. Los puntos donde difieren forman un conjunto numerable denso en el interior. Las dos funciones del origen toman valores en $C([s,t])$ con norma uniforme.

**El grafo.** Al considerar todas las curvas como pares de origen y trayectoria, el límite incluye ambas versiones. Para las comparaciones discretas de [206] se puede usar una cadena por origen, incluso cambiando el perfil de una caja a otra. Basta disponer de representantes en una malla suficientemente fina como se precisa en [206, §3]. Para déficit $O(R^{-3})$ la distancia de Hausdorff entre el cierre del conjunto discreto así formado y el grafo límite es $O(R^{-3/8})$ salvo probabilidad $O(R^{-3/8}\log^C(2+R))$.

**Teorema D. Alineamiento.** Para el origen variable usamos la semilla. Si se varía la posición final y se fija el origen, puede usarse un perfil común entre semilla y plano. Las columnas son las mismas para todo el intervalo y las inclusiones en tiempos físicos son $(u,v]$. Con la elección exacta de [207], continua a derecha y con límites izquierdos, sea $F_K$ la función de la posición variable. En las condiciones de [207, §1],
$$
       \Pr\{ d_J(F_K,\Gamma^+)> C R^{-3/8}\}
                   \le C R^{-3/8}\log^C(2+R).
$$
Aquí $d_J$ toma el ínfimo, sobre biyecciones crecientes $\lambda$ de $I$, del máximo entre la desviación uniforme de $\lambda$ de la identidad y la distancia uniforme entre $F_K$ y $\Gamma^+\circ\lambda$. Es una sola $\lambda$ para toda la trayectoria. La prueba parte del orden exacto de cortes y descarta una tercera rama durante cada transición. Los límites por la izquierda se tratan al final de [207].

## Dependencias y alcance de las comparaciones

**Relojes.** Los capítulos [184] y [185] parten del acoplamiento de [87], construido con la forma física completa y en un dominio creciente. En cada tamaño hay una misma realización para todas las cajas del evento de comparación. La extracción de [190] puede usar un nuevo acoplamiento entre tamaños distintos. Los resultados se refieren al régimen de un grado polinómico fijo y no afirman una tasa común cuando ese grado diverge.

**Acción.** La correspondencia de [185] da tolerancia en los dos sentidos y se aplica a caminos escogidos tras observar el ambiente. A fin de comparar al mismo nivel, [189] controla la variación de los subniveles en una punta y un nivel elegidos de antemano. [190, §3] incluye umbral cero y da la cota de fallo para la distancia de Hausdorff. La afirmación para extremos arbitrarios de [190, §2] es la de compacidad y convergencia variacional por extracción.

**Geometría.** La ley del residuo parabólico de cada hoja y los cambios de coordenadas se usan a través de [87] y [166]. Las curvas entre puntos aleatorios se controlan por eventos simultáneos o por restricciones a intervalos deterministas. En particular la unicidad para puntas prefijadas no se aplica a una selección de puntas que podría detectar un salto.

**Cadenas libres.** En [192]–[194] y [198]–[204] se usan palabras de Poisson como herramienta para estimaciones en el paisaje. Las condiciones explícitas sobre el número de filas, la duración y los radios figuran en [203, §1]. La prueba de [204] puede enviar primero el tamaño auxiliar a infinito con los radios fijos. [202] establece su identidad para palabras finitas arbitrarias.

**Relación entre las dos investigaciones.** Los capítulos [206] y [207] adaptan ideas de [DFP]. Los costos en los relojes se deducen de los capítulos de este eje. La numeración de capítulos de densidad fija es propia de aquella colección. Las rutas que empiezan por dos puntos se leen desde la carpeta del eje.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[DOV]** Duncan Dauvergne, Janosch Ortmann y Bálint Virág. [*The directed landscape*](https://arxiv.org/pdf/1812.00309v7), Acta Mathematica 229 (2022), 201–285. Usamos la normalización y las propiedades del campo indicadas en [87, §6].

* **[BGH]** Erik Bates, Shirshendu Ganguly y Alan Hammond. [*Hausdorff dimensions for shared endpoints of disjoint geodesics in the directed landscape*](https://arxiv.org/pdf/1912.04164#page=16), teorema 1.16. Antecedente de [194].

* **[Dau]** Duncan Dauvergne. [*The 27 geodesic networks in the directed landscape*](https://arxiv.org/pdf/2302.07802#page=7), teorema 1.5. Véanse también el lema 4.5 y la figura 7 sobre entrelazamiento.

* **[DP]** Duncan Dauvergne y Oliver Scott Pankratz. [*Geodesic networks and the disjointness gap in the directed landscape*](https://arxiv.org/pdf/2602.09859#page=13), lema 2.13.

* **[DFP]** OSBD a densidad fija. Tomo II, capítulos 32, 42 y 45. Se identifican los archivos, versiones y dictámenes al final de [206] y [207]. Se cotejaron las construcciones del grafo y del cambio de parámetro.
