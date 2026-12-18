# Revisión independiente del remuestreo de las bandas de omisión

**13 de diciembre de 2026. Dictamen favorable** a [101, (1)–(3)](101_remuestreo_de_bandas_de_omision.md), prefijo SHA-256 3b60112bb4d8, tomando como entrada [100, (1)–(2)](100_listas_de_cortes_y_casi_empates.md), prefijo da5bd5be6fc2. No encontré una implicación inválida. La ley es la de una caja determinista de Poisson. Los índices de las probabilidades son deterministas y las cotas uniformes en ellos. En cada suceso se permite elegir los tiempos y testigos con los relojes.

Hay dos precisiones importantes en la lectura de la prueba. La duración para el déficit $b$ se deduce repitiendo el argumento de las tangentes hasta $d_*$, que queda debajo del rango literal de [98, (1)]. Al aplicar independencia en §4, la «marca de llegada» de la prueba local de §3 es cualquier marca de la fila $d$ que satisface (3) para las etiquetas permitidas. Se olvida que deba pertenecer a un óptimo global. Detallo ambos pasos.

## 1. Dominios y control de las duraciones

Se tiene $m\in[\ell^{3/2},\ell^2]$ entero, $T=m\ell\le\ell^3$, $D=\sqrt\ell$, $\eta=\ell^{-1/50}$ y $\Lambda=\log(2+\ell)$. La distancia de todo $i\in\mathcal I$ a $0,m$ es al menos $\eta m/8\ge\ell^{37/25}/8$, suficiente tanto para el dominio de cortes de [100, §1] como para contener la banda y los grupos usados en [101, §§2–3]. Para todo exponente fijo de $M$ se tiene, eventualmente,
$$
      2M+1\le d_*=\lceil\ell^{1/4000}\rceil<H/2,\qquad
                              H=\lfloor\ell^{1/100}\rfloor .
$$
En (2) el corte tras $f$ es entero en el dominio de [100] y $|i-f|\ge H/4$ lo deja fuera de la banda. Para dos omisiones lejanas $|i-j|>2M$ da disjunción incluso de los bordes enteros de las bandas.

Se fija primero el exponente de excepción $A$ y se utiliza [90, §2](90_costo_de_visitar_todas_las_filas.md) con $\nu=2$ en cada ambiente. Basta una unión de fallos. Para los óptimos se obtiene directamente la duración $\le2(2M+1)\ell$ en cada banda, tomando $M$ mayor que el umbral de esa nota. Para una cadena de déficit $\le b=D\ell^{1/5000}$ y **cualquier** sistema de cortes compatible, el déficit en cada bloque heredado es $\le b$. De lo contrario el reemplazo en sus filas y tiempos daría una mejora global mayor que $b$. Con intervalos cerrados, los extremos compartidos por dos bloques de filas disjuntas no permiten recoger marcas simultáneas casi seguramente.

Consideremos un bloque de $s$ filas con pendiente media $\theta\in[\ell/4,4\ell]$ y un subbloque de $a\ge s/4$ filas con pendiente $\theta_a$. En la comparación de [90, (2)–(3)] la cota inferior del peso del bloque se reduce en $b$. Las hasta tres partes se mayoran por la misma tangente. Tras cancelar los términos lineales y dividir por $c a\sqrt\theta$ la pérdida adicional en el cuadrado es $\le Cb/(sD)$. Así, como en [98, §2](98_incrementos_en_dos_direcciones.md),
$$
  \left|\sqrt{\theta_a/\theta}-1\right|
       \le K(s^{-1/3}+\ell^{-1/60})+C\sqrt{b/(sD)} .
$$
Se encierra la banda en un grupo fijo de $d_*$ filas y se desciende desde las $m$ filas hacia él por los grupos de [90, §2]. Los errores suman a lo sumo
$$
    K(d_*^{-1/3}+\Lambda\ell^{-1/60})+C\sqrt{b/(d_*D)}
       \le K(\ell^{-1/12000}+\Lambda\ell^{-1/60})+C\ell^{-1/40000}
       =o(1).
$$
La suma geométrica se aplica también al último sumando. Desde $\theta=\ell$ cualquier producto parcial de las razones de raíces es $1+o(1)$, lo cual mantiene el dominio requerido en cada paso. El grupo de $d_*$ filas dura a lo sumo $2d_*\ell$ y contiene en tiempo a la banda por monotonía de los cortes. El uso de la prueba de [98] a esa escala es por tanto válido.

## 2. Conservar los cortes al cambiar de ambiente

En cada ambiente hay $O(m(1+T)^2)=O(\ell^8)$ pares de fila e intervalo con extremos en la malla entera completada con $T$. Chernoff y unión dan la desviación de §2 de [101] en la malla con el exponente de fallo elegido. Para un intervalo real de longitud $x$ se redondea en ambos sentidos. Las longitudes cambian a lo sumo en dos y para la cota inferior de un intervalo sin interior de malla basta la cuenta cero como minorante. El sumando $C_A\Lambda$ absorbe el redondeo, también cuando el intervalo es degenerado. Esto da el evento simultáneo para cortes que dependan de cualquiera de los relojes de la construcción.

Para una fila cambiada con intervalo asignado de longitud $x$, la pérdida al conservar ese intervalo y recoger todas las marcas nuevas es a lo sumo $2C_A(\sqrt{x\Lambda}+\Lambda)$. El peso anterior usado era a lo sumo la cuenta anterior completa. En las filas intactas basta conservar las marcas elegidas. Esta cadena sigue admitiendo los mismos cortes aunque se haya retirado la marca que dio origen a uno de ellos. La posibilidad de intervalos cerrados que se tocan o de cortes repetidos es compatible con tiempos estrictamente crecientes por ausencia de coincidencias en el nuevo ambiente.

Sumando en $O(M)$ filas cambiadas y usando las duraciones de §1 se pierden a lo sumo $KD$ en cualquier óptimo y $KD\sqrt{d_*}$ a déficit $\le b$. Comparando óptimos en ambos sentidos resulta $|L-\widetilde L|\le KD$. De aquí salen los dos usos de [100].

* En la copia, el déficit de la cadena obtenida de un óptimo anterior es $\le 2KD$. Se toma $p$ fijo con $2K\le\Lambda^p$ para $\ell$ grande y luego un único $C_0$ de [100, (1)] para $r=2$. Los costos previos son independientes del tamaño de celda. En cualquier corte tras $i$, la suma de los dos libres cerrados de la copia domina el peso transferido. La celda del tiempo de corte pertenece a su lista. Esto vale simultáneamente para las dos bandas y para testigos distintos.
* Si se cumple $A_f(b)$, en cada tiempo testigo $v$ se concatenan los dos óptimos de las filas hasta $f$ y desde $f+1$, con extremos cerrados en $v$. Se realiza la suma de [100, §1] y el corte es compatible incluso si $v$ es una marca. En la copia, el déficit de cada cadena resultante es $\le b+KD(1+\sqrt{d_*})$. Al dividir por $B_0=D\ell^{1/4000}$ queda a lo sumo
$$
      \ell^{-1/20000}+K(\ell^{-1/4000}+\ell^{-1/8000})=o(1).
$$
La separación $\ge W$ se conserva exactamente porque se trasladan los mismos tiempos. Esto verifica $\widetilde A_f(B_0)$.

## 3. Ensayo necesario en una banda anterior

En el acierto de [90, §2] y de huecos de [92, §1](92_cota_de_la_perdida_sin_logaritmos.md), un óptimo que omite $i$ salta de $a<i$ a $d>i$. En efecto, es no vacío y una omisión inicial o final que abarcase $i$ permitiría dar duración cero a un grupo de al menos $\eta m/8$ filas. En el instante $t$ de la primera marca recogida en $d$ se puede poner el corte $s_i=t$ y todos los del mismo salto. Los grupos $i-M+1,\ldots,i$ e $i+1,\ldots,i+M$ dan
$$
             t-s_{i-M}\ge M\ell/2,\qquad s_{i+M}-t\ge M\ell/2 .
$$
Por tanto $[t-2\ell,t+2\ell]$ queda estrictamente dentro de esos cortes exteriores para $\ell$ grande. Los huecos entre marcas elegidas y en las puntas son $O(\Lambda)$ por inserción en una fila ya compatible. Esto asegura la existencia de las dos marcas exteriores a $[t-\ell,t+\ell]$ más cercanas y su pertenencia a la banda. Sus etiquetas satisfacen $l\le a<i<d\le k$. Casi seguramente no hay pares a distancia exactamente $\ell$.

Sea $p_-$ el peso usado en $[t-\ell,t)$ y $p_+$ el usado en $(t,t+\ell]$. En los respectivos intervalos,
$$
 \begin{split}
   L_{[l,d]}&\ge L_{[l,a]}\ge p_-\ge L_{[l,d]},\\
   L_{[a,k]}&\le 1+p_+\le 1+L_{[d,k]} .
 \end{split}
$$
La última desigualdad de la primera línea es por sustitución conservando la llegada. La primera de la segunda línea es por sustitución suprimiéndola. Esto prueba (3), incluida la tolerancia uno sólo a derecha.

Para una celda determinista $C$ de la malla sea $B_i(C)$ la existencia de una marca de $d$ en $C$ con $[t-\ell,t+\ell]\subset[0,T]$ y (3) para alguna cuaterna permitida en $I_i$. Se olvida toda otra condición sobre la cadena. Por monotonía y $d-a\ge2$, (3) exige
$$
    L_{[l,d]}-L_{[l,d-2]}=0,\qquad
    L_{[a,k]}-L_{[a+2,k]}\le1
$$
en sus respectivos tiempos. Al usar Mecke en la fila $d$ a tiempo fijo, la marca distinguida queda fuera de ambos intervalos. Las dos condiciones se refieren a incrementos independientes, aun compartiendo etiquetas. En las dos comparaciones de [91, (6)](91_dos_tableaux_y_el_indice_del_salto.md) se tiene $h=2$, altura entre $3$ y $2M+1$, duración $\ell$ y tolerancia cero o uno, admisible porque $\sqrt{\ell/(2M+1)}\to\infty$. Se retira al final del alfabeto a izquierda y al inicio a derecha. Cada costo es $\le CM/\ell$. Con intensidad uno y $O(M^4)$ cuaternas se obtiene
$$
    \Pr(B_i(C))\le C M^4 |C| (M/\ell)^2
                           \le K/\ell .
$$
Esto vale para la celda final truncada y no requiere un intervalo adicional de integración por las dos ventanas a los lados de la llegada.

## 4. Independencia y suma

Para un índice o un par lejano se construye la copia correspondiente. Con dos bandas, cada una aporta una familia de relojes original y una nueva. Estas cuatro familias y el exterior común son independientes. El ambiente de la copia se genera sólo con las dos familias nuevas y el exterior. Por tanto, dadas la copia entera y sus listas, los ensayos $B_i(C)$ y $B_j(C')$ en las bandas originales conservan sus leyes y son independientes entre sí, aunque $C,C'$ se superpongan en tiempo.

Sea $\widetilde{\mathcal C}_i$ la lista de la copia. En el acierto conjunto se tiene
$$
       O_i\ \Longrightarrow\quad
                 \bigcup_{C\in\widetilde{\mathcal C}_i} B_i(C).
$$
Para la intersección con $O_j$ se usa la conjunción de las dos inclusiones en la misma copia, y para la de $A_f(b)$ se agrega la condición $\widetilde A_f(B_0)$ en la copia de una banda. Se suma la probabilidad de fallo y **se descarta el indicador de acierto** antes de condicionar en la copia. Las uniones anteriores, §3 y la independencia dan exactamente los tres miembros derechos de [101, §4]. Las listas entre sí y la lista con $\widetilde A_f(B_0)$ pueden estar correlacionadas.

En efecto, por Cauchy–Schwarz y [100, (1)] se tiene $\mathbb E\widetilde Z_i=O(1)$ y $\mathbb E(\widetilde Z_i\widetilde Z_j)=O(1)$. Por [100, (2)] se tiene además
$$
 \mathbb E[\widetilde Z_i\mathbf1_{\widetilde A_f(B_0)}]
 \le(\mathbb E\widetilde Z_i^2)^{1/2}
                    \Pr(\widetilde A_f(B_0))^{1/2}
 \le C\ell^{-1/1400}.
$$
Esto da (2). En el segundo momento de $Z$ hay a lo sumo $m^2$ pares lejanos y $m(4M+1)$ pares cercanos ordenados, incluida la diagonal. Para éstos se usa sólo $\Pr(O_i)$. El total queda acotado por $K(q^2+q)+O_A(\ell^{4-A})$. Se toma $A$ suficientemente grande desde el inicio y $q\ge\ell^{1/2}$ da (1).
