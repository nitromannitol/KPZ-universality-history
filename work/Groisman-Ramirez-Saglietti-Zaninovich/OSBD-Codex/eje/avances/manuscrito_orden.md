# El soporte de las omisiones en la forma de OSBD

**Listas ordenadas, duración y precisión del centro de tres correcciones**

**Manuscrito de investigación · Tomo XVI · 15 de diciembre de 2026**

## Resumen

En un bloque de $H$ filas, la interacción entre dos grupos de visitas depende de la probabilidad de que el óptimo omita filas. Al conservar esa probabilidad en un promedio con test exterior y contar las brechas pequeñas del perfil en una malla ordenada, obtenemos para la forma física de OSBD el resto $O_\epsilon(\ell^{-227/102+\epsilon})$ con el centro explícito de tres correcciones.

## Modelo y convenciones

Cada marca de la fila $i$ actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Los relojes son independientes de Poisson de tasa uno. El modelo libre admite avances instantáneos hacia filas mayores. Se mide la pérdida $D_J$ al exigir visitas al conjunto $J$ y se aplica la convención de [117] en caso de inviabilidad. En la forma por fila $g(\ell)$ la duración física por fila es $\ell$. Los cálculos de interacción se hacen en la ley ordinaria de una caja de referencia con muchas más filas que $H$.

## Alcances

El centro $g_3$ y sus constantes son los del tomo II. El control de su resto se aplica a la altura y al campo en los dos sistemas de coordenadas del tomo XIII. Los resultados con centro exacto siguen vigentes para todo crecimiento de los dos tamaños. La revisión de estos manuscritos es interna.

## Listas ordenadas

En [346] estudiamos dónde las dos primeras líneas de una franja con la entrada duplicada de [124, §3] pueden estar cerca. Se ordenan los nodos sobre el eje temporal y se estima el costo conjunto distinguiendo las distancias consecutivas. La cota en momentos permite usar la malla seleccionada en las sumas simples de [338] del tomo XV.

## Soporte del test

En [347] dos caminos a una salida común tienen que ser disjuntos en marcas en la primera franja y coincidir en el corte al terminarla. La segunda franja admite el mismo sufijo. Las entradas están en una celda prefijada. En [348] el test de módulo a lo sumo uno lee el exterior con dos márgenes deterministas de potencia. Para $P$ la probabilidad de que sea distinto de cero y $s_H=\sqrt\ell H^{1/3}$ el módulo de la media centrada queda acotado, salvo pérdidas arbitrariamente pequeñas, por $(H/\ell)(P H^{-2/3}+1/s_H)$ después de separar la duración.

## Duración y balance

La trayectoria que define la duración se elige con los últimos cruces en el orden original. En [349] se usa el primer encuentro para reconocer una diferencia en la lectura de duración. En [350] se combinan los costos según el tamaño de cada bloque. El término decisivo se produce a $H$ del orden de $\ell$. El cálculo racional se puede reproducir con el programa indicado en [350, §4].

## Umbrales

Para $0<a<139/173$ fijo y $k=t^{a+o(1)}$ se obtiene TW GUE con centro $kg_3$. Para $K=T^{a+o(1)}$ y la pendiente de [350, §5] se tiene convergencia conjunta en el acoplamiento, uniforme en probabilidad en compactos de $s<t$, con reflexión del paisaje en la carta física. En esta última se conserva el número efectivo de avances. No se determina el umbral óptimo. Sigue sin identificarse el coeficiente total de orden cinco medios ni el posible logaritmo al sumar el grupo de posiciones no vecinas de [303].

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

* **[Pareja]** *El logaritmo de dos visitas vecinas. Cálculo de la forma de OSBD cerca del eje*. Tomo XI de la investigación cerca del eje, diciembre de 2026.

* **[Ramas]** *Ramas y contactos cerca del eje. Caminos y transporte en el equilibrio de OSBD*. Tomo XII de la investigación cerca del eje, diciembre de 2026.

* **[Empalme]** *OSBD hasta el eje. Tracy–Widom GUE y directed landscape con centro exacto*. Tomo XIII de la investigación cerca del eje, diciembre de 2026.

* **[Calculo]** *Escalas y cálculo de los centros. Potencias, intervalos de confianza y estimación por tres semillas*. Tomo XIV de la investigación cerca del eje, diciembre de 2026.

* **[Cancelacion]** *Cancelación y anticoncentración en la forma física. Inversión de perfiles, dos premios exteriores y el resto de tres correcciones*. Tomo XV de la investigación cerca del eje, diciembre de 2026.

## Índice de la demostración

### I. Brechas en una malla ordenada

- [346 · El segundo precio de cada brecha en una lista ordenada](#capitulo-346)

### II. Disjunción y soporte de los tests

- [347 · Tres potencias de la disjunción sin leer los exteriores](#capitulo-347)
- [348 · El soporte completo del test en el promedio por pivotes](#capitulo-348)

### III. Duración y resto del centro explícito

- [349 · El indicador binario y la duración del prefijo](#capitulo-349)
- [350 · Tres correcciones hasta orden 227/102](#capitulo-350)

---

<a id="capitulo-346"></a>

## [346] El segundo precio de cada brecha en una lista ordenada

Mejoramos [337]. El ensayo de dos cadenas cerca de la salida da un factor. La anticoncentración de [343] en una banda anterior da el segundo, sin perderlo al fijar la configuración de los otros ensayos. Para sumar las potencias resultantes se asigna una distancia hacia un solo lado.

### 1. Resultado

Tomamos la ventana, la caja de $M$ filas y el perfil de $f$ filas hasta la frontera de [337, §1], con las mismas hipótesis sobre $m,H,D$ y sobre los puntos $y_i$ de una malla de paso $D^2$. En particular, con $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$,
$$
       \sqrt\ell\,\ell^\eta\le D\le s_m\ell^{-\eta},\qquad
       |y_i-f\lambda|\le K w_M,\qquad \lambda\asymp\ell ,
$$
donde $\eta>0$ es fijo, $K$ admite polilogaritmos de grado prefijado y el margen de $f-m$ es macroscópico. Usamos la brecha $G_f$ de [124] a nivel de entrada $f-m$ y
$$
 A_i=\{\exists y:\ |y-y_i|\le K_0D^2,\ G_f(y)\le K_1 D\},\qquad
                        R=s_m/D .
$$
En la ley ordinaria de los relojes independientes de tasa uno, para $N$ índices consecutivos de un intervalo $I$, todo entero fijo $p\ge1$ y todo $\epsilon>0$,
$$
        \boxed{\displaystyle
       \mathbb E\left(\sum_{i\in I}\mathbf1_{A_i}\right)^p
                 \le C_{\epsilon,p}\ell^\epsilon
                               (1+N/R^2)^p .}                      \tag{1}
$$
En lugar del término $\sqrt N+N/R$ de [337, (1)] aparece $N/R^2$. En consecuencia en cualquier segmento de $\le C(1+w_H/D^2)$ nodos hay a lo sumo $C_\epsilon\ell^\epsilon w_H/w_m$ ensayos positivos salvo fallo de potencia arbitraria, simultáneamente en las mallas y ventanas deterministas en número polinómico de [337].

### 2. Asignación a tiempos ordenados

Sean $i_1<\dots<i_p$ índices distintos y $l_j=i_j-i_{j-1}$ para $2\le j\le p$. Para un parámetro $\beta>0$ tan pequeño como se quiera frente a $\eta$ fijamos $r_1=m$. Para $j\ge2$ tomamos el mayor entero $r_j\le m$ con
$$
                        w_{r_j}\le D^2 l_j/K_*,
$$
poniendo $r_j=0$ si falta. Aquí $K_*$ será un polilogaritmo suficientemente grande. Retenemos sólo los índices con $s_{r_j}\ge D\ell^\beta$, entendiendo $s_0=0$. Para un índice no retenido se tiene $l_j\le C K_*\ell^{2\beta}$ por la razón de escalas consecutivas. Para los retenidos
$$
               (D/s_{r_j})^2\le C(R^{-2}+K_*/l_j),                 \tag{2}
$$
con $1/l_1=0$. Además sus radios son $\ge\ell^{3(\eta+\beta)}$.

Para cada retenido fijamos la región $\mathcal T_j$ de las últimas $r_j$ filas antes de $f$, incluyéndola, de ecuación
$$
       |t-y_{i_j}+(f-u)\lambda|\le K_2 w_{r_j}
                \qquad\text{en la fila }u .
$$
Las constantes se eligen para una potencia de excepción arbitraria. El ancho incluirá los ensayos de §3. Se elige $K_*$ después de $K_2$ y de las constantes de localización. Las regiones no tienen por qué ser disjuntas. Sea $\mathcal D_j$ la unión de las regiones de los índices retenidos estrictamente posteriores al $j$-ésimo. Para esa salida trabajaremos también con el ambiente que **borra** las marcas de $\mathcal D_j$ y conserva las restantes. Por $y_{i_v}-y_{i_j}\ge D^2 l_v\ge K_* w_{r_v}$ para $v>j$, la parte $\mathcal T_j\cap\mathcal D_j$ puede sólo quedar lejos de la recta de la salida $j$ a la escala de cada $r_v$. No usaremos la ley homogénea en toda la caja borrada.

### 3. Dos ensayos que no leen lo borrado

Fijemos $j$ retenido y abreviemos $r=r_j$, $y_0=y_{i_j}$, $\mathcal D=\mathcal D_j$. Probaremos que existe $E_j$ que sólo lee el complemento de $\mathcal D$ y tal que, para toda potencia de fallo prefijada $P$,
$$
 \begin{split}
  \Pr(A_{i_j}\setminus E_j)&\le C_P\ell^{-P},\\
  \Pr(E_j\mid\text{exterior de }\mathcal T_j\setminus\mathcal D)
                 &\le C_\beta\ell^{3\beta}(D/s_r)^2+C_P\ell^{-P}.
 \end{split}                                                       \tag{3}
$$
En la segunda línea se fija el complemento de la región $\mathcal T_j\setminus\mathcal D$. Se conservan dos testigos de $A_{i_j}$ como en [337, §2], de déficit $\le K_1D$ respecto de $C_f(y)$, con $|y-y_0|\le K_0D^2$ y disjuntas en las últimas $m$ filas. Estas testigos y las propiedades de localización que usaremos se toman en el ambiente original.

#### El ensayo final

Sea $r'=\lfloor r/4\rfloor$. Usamos $B_{i_j}(r')$ de [337, §2] con las marcas de $\mathcal D$ eliminadas en su región de prueba. Es una región contenida en $\mathcal T_j$ y se elige el semiancho de $\mathcal T_j$ para cubrirla. Llamemos $B'$ a este ensayo. Vale todavía
$$
       \Pr(B')\le K D/s_r+O_P(\ell^{-P}),\qquad
       \Pr(A_{i_j}\setminus B')=O_P(\ell^{-P}).                   \tag{4}
$$
Para verificarlo, entre las entradas y salidas permitidas en [337, (4)] y en la definición del ensayo, todos los óptimos irrestrictos de las $r'$ filas y sus testigos de déficit $\le K_1D$ evitan $\mathcal D$ en la regularidad. En efecto, para $v>j$ retenido, tomemos $r''=\min(r',r_v)$. En las últimas $r''$ filas sus marcas están a distancia $\le K_3w_{r_v}$ de la recta centrada en $y_0$ de §2. Para verlo, la pendiente entre las puntas es $\lambda+O(K w_{r'}/r')$ y
$$
               r'' w_{r'}/r'\le w_{r''},\qquad
               K_0 D^2\le K_0 w_{r''}.
$$
Por [08, (2)] en las últimas $r''$ filas la duración se controla a error $\le K w_{r''}$, pues $D\le s_{r''}$ para $\ell$ grande. En cada corte de ese tramo se usa el mismo control en el lado de al menos $r''/2$ filas y se resta de la duración del tramo, igual que en [337]. Esto da la cota anunciada, incluyendo la fila entera que porta cada marca. Tomamos $K_*>2(K_2+K_3)$, y así queda fuera de toda región posterior. Los polilogaritmos de [337] y de este argumento son uniformes en los radios admisibles.

En particular los libres entre esos extremos siguen siendo los mismos calculados con las solas marcas del ensayo, por [337, §2] y esta evitación. Las dos testigos originales se conservan para el ensayo reducido. Recíprocamente, en la misma regularidad cualquier éxito del ensayo reducido implica el original. Se puede completar la región con marcas independientes fuera de ella para aplicar la cota no condicionada de [337]. El fallo arbitrario se paga en esa ley. Como $B'$ sólo lee la región no borrada dentro de las últimas $r'$ filas, (4) da también su precio al fijar el exterior de $\mathcal T_j\setminus\mathcal D$. No se ha pedido en el ensayo que un óptimo en la caja borrada tenga regularidad de Poisson.

#### El ensayo anterior

En la parte de filas entre distancias $r/2$ y $3r/4$ de $f$ hay, por [08, §§2–3], una frontera $g$ de una malla determinista de $O(K)$ elementos con dos entradas a distancia $\ge a_0w_r/\Lambda^3$, $a_0>0$ fijo. En efecto la disjunción subsiste en esa banda y $D/s_r\le\ell^{-\beta}$ da el margen, con la comparabilidad de pendientes de [337, (4)] y [08, (2)].

Para trabajar en una caja de tiempo fijo, prolongamos las dos testigos desde sus cortes en $f-r'$ hasta **$y_0$** por sendos libres. Se conservan la separación y los tramos anteriores a $f-r'$, ahora a déficit $\le K_4 D$ respecto de $C_f(y_0)$. En efecto, escribiendo $\mu=1+\lambda^{-1/2}$, el cambio de peso libre de la franja final entre los dos tiempos de salida a entrada fija es
$$
                  \mu(y_0-y)+O(KD).
$$
Se usa [07, (MC3)] en el corredor de [337, (4)] con la entrada elegida en la franja. Para esa entrada móvil basta la misma discretización a tiempos enteros de [130, §2] y [337, §2], con costo adicional polilogarítmico por el redondeo. El cambio de $C_f$ tiene la misma cota con la misma pendiente pues $y_0$ está en el corredor de la cara entera. El tramo previo de cada testigo en la franja final no valía más que su libre. Así se obtiene el déficit indicado sin unir en los tiempos finales.

Estas dos cadenas hasta $y_0$ no usan marcas de $\mathcal D$ salvo fallo arbitrario. Para cada $v>j$ basta repetir el argumento de (4) en sus últimas $r_v$ filas, esta vez partiendo del prefijo entero de $f$ filas de pendiente $y_0/f$. Se tiene $r_v|y_0/f-\lambda|\le K w_{r_v}$ y $D\le s_{r_v}$. Se elige también $K_*$ para esta constante de localización. **Al borrar $\mathcal D$ no aumenta el óptimo.** Por ello los dos caminos siguen a déficit $\le K_4 D$ respecto del libre de origen a $y_0$ en la caja borrada.

Tras $g$ tomamos una banda $V$ de $q=\lfloor r\ell^{-\beta}\rfloor$ filas. Se tiene $q\ge\ell^{c'}$ para un $c'>0$ fijo, $s_q\asymp s_r\ell^{-\beta/3}$, $w_q\ll w_r/\Lambda^3$ y $V$ no toca las últimas $r'$ filas. El corte en $g$ de la primera cadena dista a lo sumo $K w_r$ de $y_0-(f-g)\lambda$. Para ambas cadenas la duración de $V$ es $q\lambda+O(K w_q)$ por [08, (2)] en la ley original, usando $D/s_q\le C\ell^{-2\beta/3}$ y el margen de pendiente en $y_0$. Podemos así ensayar $K w_r/w_q$ pares de celdas deterministas $I_0,J_0$ de ancho $\le w_q$ para el primer cruce y la salida de $V$, con separación de centros $q\lambda+O_{\log}(w_q)$. Por cada par tomamos la franja $\mathcal S$ del argumento de [344, §5] alrededor de la recta de pendiente temporal $\lambda$ en $V$ desde el centro de $I_0$, de radio $K_5 w_q$. En esta franja quedan todas las marcas de la primera cadena en $V$ y ninguna de la segunda, salvo fallo arbitrario. Se usa [08, (2)] en las restricciones de déficit $\le K_4D$ a sus propios extremos, ensayando en cada corte de $V$ el lado de al menos $q/2$ filas. La separación de entradas domina cualquier $K_5 w_q$.

Toda $\mathcal S$ está incluida en $\mathcal T_j\setminus\mathcal D$. En efecto se toma $K_2$ grande para cubrir el corredor de ancho $K w_r$ y los radios anteriores. En estas filas cualquier región posterior que las alcance debe tener $r_v\ge r/3$ para $\ell$ grande. Luego $K_* w_{r_v}\ge c K_*w_r$ supera la suma de semianchuras respectivas, con la elección final de $K_*$. No hay dependencia cíclica de las constantes. Los polilogaritmos de [337] para $r'$, de los corredores de duración y de la malla de separación se pueden fijar uniformemente para todos los radios entre $\ell^{3(\eta+\beta)}$ y $m$ antes de $K_2,K_*$. En (4) el ancho del ensayo local es el de [337], que se fija antes del ancho de $\mathcal T_j$.

En la caja borrada de extremo $y_0$, para cada par comparamos dos máximos. En el primero se pasa por $I_0,J_0$ y en $V$ sólo se recogen marcas de $\mathcal S$. En el segundo no se recogen marcas de $\mathcal S$. Ambos son a lo sumo el libre de esa caja y por las testigos sus valores difieren a lo sumo en $K_4 D$ para alguno de los pares y fronteras ensayados. Se requiere finitud en el ensayo. Definimos $E_j$ por $B'$ y la existencia de ese casi empate. Esto prueba la primera línea de (3).

Para cada par fijemos en la caja original los relojes fuera de $\mathcal S$. Quedan fijos $B'$, el segundo máximo y los premios de entrada y salida del primero. Éstos se leen en las filas anteriores y posteriores a $V$ con el borrado prefijado. Completamos con relojes independientes el complemento de $\mathcal S$ en $V$. Como en [344, §5] todos los libres entre los pares de cortes en $I_0,J_0$ de esa banda completada usan sólo $\mathcal S$ salvo fallo arbitrario en la ley de la banda completada. Por [343, (1)] el precio condicional del casi empate es $\le C_\beta\ell^\beta D/s_q+O_P(\ell^{-P})$. Con el exterior de $\mathcal T_j\setminus\mathcal D$ fijo se puede por tanto cobrar (4) para $B'$. La unión en las fronteras y los pares de celdas da
$$
       C_\beta K\,\frac{w_r}{w_q}\ell^\beta
                                      \frac D{s_q}\frac D{s_r}
          \le C_\beta'\ell^{3\beta}(D/s_r)^2
$$
y las excepciones previstas. Esto prueba (3). El recorte del ensayo final y el borrado en los dos máximos se hicieron para que **todo** $E_j$ ignore $\mathcal D_j$.

### 4. Integrar en orden inverso

Los sucesos $E_i$ de índices retenidos $i<j$ no leen ninguna marca de $\mathcal T_j$. Por tanto se puede aplicar (3) a la intersección, empezando por el último índice retenido. Con (2), y usando $1\le C K_*\ell^{2\beta}/l_j$ en los no retenidos, queda para la tupla de §2
$$
 \Pr\left(\bigcap_{j=1}^p A_{i_j}\right)
       \le C_{\beta,p}\ell^{4p\beta} R^{-2}
                          \prod_{j=2}^p (R^{-2}+1/l_j)
                                      +O_P(\ell^{-P}).             \tag{5}
$$
Las excepciones admiten cualquier potencia prefijada, eligiendo las de pasos intermedios mayores. No se pide independencia de las regiones sucesivas.

Sumamos en el primer índice y en cada distancia de uno a $N$, retirando la restricción sobre su suma. El resultado, salvo los factores de pérdida, es
$$
                \frac{N}{R^2}\big(N/R^2+C\log(2N)\big)^{p-1}.
$$
Los índices repetidos en el momento ordinario se reducen a menos índices distintos usando que se trata de indicadores. Por el grado fijo se toman $P$ suficientemente grande, $\beta$ arbitrariamente pequeño frente a $\eta,\epsilon/p$ y se absorben los polilogaritmos. Así se obtiene (1). La consecuencia simultánea se sigue por Markov a orden alto con pérdida inicialmente menor y $w_H/w_m\ge1$.

### 5. En las diferencias segundas

En el alcance de [338, §1] se obtiene en lugar de [338, (1)] la siguiente cota simultánea con las mismas excepciones, para $T_d=b s_H/d^2$,
$$
         \boxed{\displaystyle
        \left|\sum_{j\in I}W_j(g_j)\right|
             \le C_\epsilon\ell^\epsilon T_d
                                    \big(d/s_m+T_d\big).}          \tag{6}
$$
En efecto en [338, (4)] el precio de soporte en la malla de paso temporal $a^2$ baja a $C_\epsilon\ell^\epsilon w_H/w_m$ por (1) de aquí, aplicado a la malla doble. Se mantienen la inclusión de los nodos malos de [337, §3] y los márgenes de [338, §3]. En los momentos de [338, §4] sólo se modifica la cuenta de los productos sin índices simples. El tope de [338, (5)] pasa a ser, a pérdidas arbitrarias,
$$
                   (b/a)\sqrt{w_H/w_m}=T_a\,a/s_m .
$$
El costo de puntas $K b/a$ sigue absorbido, y se mantienen los errores $K T_a^2$ de [338, §5]. Ambas progresiones suman desde su primer término. El último paso $a_*\asymp s_m\ell^{-\eta'/2}$ de esa nota, con $\eta'$ el margen entre $d$ y $s_m$, satisface $T_{a_*}/T_d\le2\ell^{\eta'}(d/s_m)^2\le2d/s_m$. Esto prueba (6) y las mismas consecuencias para las sumas simples seleccionadas y recortadas que al final de [338]. $\square$

---

<a id="capitulo-347"></a>

## [347] Tres potencias de la disjunción sin leer los exteriores

Para [249] interesa conservar el soporte de un test exterior al cobrar el fallo de un radio. De las cuatro potencias de [130, (1)] se pueden recuperar tres con una sola banda interior y sus extremos variables. El empalme de [341] se necesita sólo en uno de los lados.

### 1. Ensayo en dos franjas

Usamos la ventana polinómica de [08] con $2r$ filas de Poisson independientes de tasa uno, $r\ge\ell^c$, $\lambda\asymp\ell$, $s_r=\sqrt\ell r^{1/3}$, $w_r=s_r^2$. Los parámetros de potencia son positivos fijos. Las celdas deterministas $I,J$ tienen ancho $\le C w_r$ y diferencia de centros $2r\lambda+O_{\log}(w_r)$. Como en [341] se admiten ambos lados de las marcas, y $K$ denota polilogaritmos. Dado $\ell^\eta\le d\le s_r\ell^{-\eta}$, consideramos el siguiente suceso $\mathcal B$.

* Existen entradas $a,a'\in I$ y una salida $z\in J$ con dos cadenas a déficit $\le K_0d$ cada una respecto del libre entre **su propia entrada** y $z$. Las dos cadenas son disjuntas en marcas en las primeras $r$ filas y tienen un mismo corte $y$ tras ellas.

Para todo $K_0$ polilogarítmico fijo,
$$
                   \boxed{\Pr(\mathcal B)\le K(d/s_r)^3.}          \tag{1}
$$
Se permite que los dos sufijos desde $y$ sean el mismo. También sirve la orientación reflejada.

Escribimos $V(t,y), V_2(t,y)$ para las dos primeras longitudes RSK de las primeras $r$ filas. En las $r$ últimas ponemos $F_z(y)=L_{r,2r}(y,z)$. Sea $L(t,z)$ el premio libre total. Trabajamos primero en la regularidad simultánea de [08, (2)] y [07, (MC3)] en los corredores deterministas necesarios, con fallo de potencia arbitraria.

Tomando $a\le a'$ y por la identidad de [130, §2] con la misma salida, hay un corte $t\in[a,a']$ con
$$
                  V(t,y)-V_2(t,y)\le 2K_0 d .                     \tag{2}
$$
En efecto las dos restricciones tienen en conjunto déficit $\le2K_0d$ respecto de la suma de sus propios libres. Además
$$
                     L(t,z)\le V(t,y)+F_z(y)+K_0 d.               \tag{3}
$$
Para cada $u\in[t,z]$ con $u\ge y$ se acota $V(t,u)-V(t,y)$ por $V(a',u)-V(a',y)$. Para $u\le y$ se usa la cota con $a$. Ambas se siguen por la desigualdad cuadrangular de [130, §2]. En cada caso los cortes de la comparación están en orden admisible y, al sumar el resto desde $u$ hasta $z$, rige el déficit del camino correspondiente. Se toma el máximo en $u$. La misma prueba funciona si alguna de las puntas coincide con un corte de marca.

Por [08, (2)], $y$ está en una ventana determinista de radio $K w_r$ en torno al centro de $I$ más $r\lambda$. Redondeamos $t,y$ a $t_0,y_0$ en mallas de paso $d^2$ en sus respectivas ventanas. Se requieren entonces
$$
 \begin{split}
 V(t_0,y_0)-V_2(t_0,y_0)&\le K_1d,\\
 L(t_0,z)&\le V(t_0,y_0)+F_z(y_0)+K_1 d                          
 \end{split} \tag{4}
$$
con $K_1$ polilogarítmico fijo. En efecto [07, (MC3)] con pendiente $1+\lambda^{-1/2}$ da error $\le Kd$ al mover una punta por vez. Las dos longitudes en (2) usan la misma pendiente y en (3) se cancelan en cada cambio los términos lineales, incluidos los del libre de $2r$ filas cuando cambia $t$. La otra punta se admite móvil por la malla entera de anclajes en ambos sentidos de lectura y la monotonía de las longitudes de [130, §2]. Se conserva el mismo $z$ en (4). Hay $\le K(s_r/d)^4$ pares deterministas en las mallas.

### 2. La salida móvil

Para cada par fijo $t_0,y_0$ de los anteriores, la probabilidad de (4) con **algún** $z\in J$ es a lo sumo
$$
                             K(d/s_r)^7 .                          \tag{5}
$$

A salida determinista, incluso si en las filas posteriores a $y_0$ se han recortado hasta $r/8$ filas por el extremo final y se usan celdas con las cotas de [341, §3], se aplica el cálculo del techo interior de [130, §5]. En efecto (4) implica el techo
$$
       V(t_0,u)+F_z(u)\le V(t_0,y_0)+F_z(y_0)+K_1 d
                       \quad(|u-y_0|\le w_r/4).
$$
Usamos la notación actualizada de $L,F$ en los recortes. Todas las duraciones de referencia siguen dentro de $K w_r$ de la correspondiente altura por $\lambda$. Las dos ventanas están en el interior del dominio puesto que $r\lambda\gg w_r$. En las ventanas desde $y_0$ hasta las dos puntas $y_0\pm w_r/4$ se fijan las alturas en los extremos, la información exterior y los pisos del par $V,V_2$ y de $F_z$. Se usa la ley de puentes de [08, §4] y los incrementos entre puntas de módulo centrado $\le K s_r$ por [07], descartando sólo una excepción de potencia arbitraria. El orden con el techo es decreciente en los tres perfiles físicos intermedios. Se quitan los pisos manteniendo el orden de las dos primeras líneas en $V$. En cada ventana el ensayo con tres puentes del cálculo de [130, §5] tiene diámetro $\le Kd$ en el centro y $\le K s_r$ en la otra punta. El cociente por el orden ya exigido en las dos primeras líneas da a lo sumo $K(d/s_r)^2$ por ventana, con ambas orientaciones y los desplazamientos de escalera de esa prueba. Las dos ventanas son condicionalmente independientes. La brecha entre las dos primeras líneas en el centro cuesta $K(d/s_r)^3$ en la ley sin condicionar por [113, (2)]. Se obtiene (5) a extremos deterministas. No se usó el techo de diámetro macroscópico de [130, (7)].

Para pasar a salida variable $z$ la segunda línea de (4) se representa por una cadena de déficit $\le K_1d$ en $[t_0,z]$ con cruce en $y_0$, elegida óptima en cada una de las dos franjas. En particular es óptima libre en el borde final. Se aplica la recursión de [341, §3] a $J$, manteniendo la entrada $t_0$ fija y haciendo hasta $\lceil\Lambda\rceil$ recortes de $\lfloor r/(16\lceil\Lambda\rceil)\rfloor$ filas del extremo final. Si la cadena encuentra en ese borde al flanco hacia una punta de la pieza elegida en $J$, sustituimos en la canónica del flanco el tramo **desde $t_0$** hasta el encuentro por el de la cadena. Su déficit en ese tramo es $\le K_1d$ por sustitución. Se conserva el corte $y_0$ y la primera línea de (4) no lee el borde. De este modo se conserva (4) a salida de vértice.

En ausencia de los dos encuentros la cadena queda entre los dos flancos sin tocarlos en las filas del borde. Las tres restricciones son óptimas y disjuntas en marcas. Sus cortes anteriores al borde se localizan con las dos canónicas de flanco. El evento ampliado de [07, (B3)] en ese borde sólo lee las filas retiradas. La cadena restante conserva el cruce $y_0$ y el presupuesto a sus nuevos extremos, por lo que (4) se mantiene en la parte que queda. En recortes posteriores basta tomar de nuevo una testigo óptima a cada lado de $y_0$. Al retirar la regularidad, la brecha y el ensayo residual leen sólo las filas restantes. Con las mismas piezas de ancho $\delta w_{\rm borde}$, $\delta=\Lambda^{-B_0}$, el coeficiente de recursión es $\le K\delta^{1/8}$ como en [341]. Se conservan las cotas polilogarítmicas de los desplazamientos de centro en cada recorte. Tomamos $B_0$ suficientemente grande para contraer por $\Lambda^{-2}$, con la misma cota de vértices anterior uniforme en las alturas restantes. Esto prueba (5). Sumando los pares de malla se obtiene (1).

### 3. Intersección con un suceso exterior en la raíz

En una raíz determinista como en [119] con márgenes macroscópicos a ambos lados de una banda de $2r$ filas, $r/M\le\ell^{-c'}$ y los demás márgenes de §1, consideremos el suceso $\mathcal P$ de [130, (1)] en la frontera media. Es decir, hay dos cadenas de déficit $\le K_0d$ en la raíz, disjuntas en las primeras $r$ filas de la banda, con el mismo corte al término de esas filas. Sea $Y$ un suceso medible en el exterior de las $2r$ filas, con datos independientes si se desea. Para todo $\epsilon,A>0$,
$$
             \Pr(\mathcal P\cap Y)
                \le C_\epsilon\ell^\epsilon (d/s_r)^3\Pr(Y)
                                    +O_A(\ell^{-A}).              \tag{6}
$$

Reemplazamos desde el corte común los dos sufijos por un mismo óptimo de esa cola. No se pierde peso. Las restricciones a las $2r$ filas tienen salidas iguales y conservan su déficit respecto de sus propios libres. En la regularidad de [08, (2)] los tiempos de entrada difieren en a lo sumo $K w_r$ entre sí, pues desde ellos hay el mismo corte tras $r$ filas y las dos duraciones difieren de $r\lambda$ en $\le K w_r$. Ambas duraciones totales están a distancia $\le K w_r$ de $2r\lambda$.

Remuestreamos las $2r$ filas como en [136, §2] conservando la entrada y salida de una de las cadenas. Los libres a los mismos cortes cambian a lo sumo $K s_r$ en la ley conjunta salvo fallo arbitrario, por las colas uniformes y duración en la cadena antigua y el nuevo óptimo. En la copia queda una cadena con esos extremos a déficit $\le K' s_r$. A ancho $w_r\ell^\delta$ para $\delta>0$ arbitrariamente pequeño respecto de $c'$, [119, (3)] da $\le\ell^\delta$ celdas de entrada salvo fallo arbitrario. Se subdividen y se cubren las dos entradas por una misma celda de longitud $K w_r$ y la salida por otra de ancho $K w_r$. Para usar §1 con celdas de ancho de constante por $w_r$, se puede aplicar su prueba directamente a estos anchos polilogarítmicos. En efecto la entrada sólo altera el número de $t_0$ y el corredor de $y_0$ por un factor polilogarítmico en §1. En la salida basta la unión en $K$ celdas de ancho $w_r$ porque el corte de salida es único. El número total de ensayos es $\le K\ell^{2\delta}$ después de truncar.

La lista se lee en la copia y también se puede leer allí $Y$. Tras quitar las regularidades, las filas antiguas de la banda son independientes de ésta. El ensayo (1) en ellas, sumado en la lista, da (6) al elegir $\delta$ suficientemente pequeño. Esto no requiere conservar la disjunción en la copia. Al invertir la lectura también se obtiene (6) cuando la disjunción está en las últimas $r$ filas con el mismo corte de ingreso en ellas. $\square$

---

<a id="capitulo-348"></a>

## [348] El soporte completo del test en el promedio por pivotes

Usamos [347, (6)] para conservar la probabilidad del soporte en todos los radios. Se gana un factor $\sqrt P$ frente al primer término de [249, (1)] y se absorbe el de las puntas cuando el test deja un margen de potencia en ambos lados.

### 1. Resultado

En la ley de [151, §1] con la extensión de [340, §3], tomamos $J$ de $H$ filas, con $\ell^{c_1}\le H\le\min(\ell^3,M\ell^{-c_2})$, márgenes de proporción fija en la raíz determinista de $M$ filas y tiempo $M\lambda$, $\lambda\asymp\ell$. Las columnas se leen como filas independientes de Poisson de tasa uno. Sean $l,g,m$ enteros deterministas y sea $|Y|\le1$ un test medible en los relojes hasta $l$ inclusive y desde $g$ inclusive, con
$$
           l+m\le\min J,\qquad g-m\ge\max J,\qquad m\ge\ell^{c_3}
$$
para $c_3>0$ fijo. Ponemos $P=\Pr(Y\ne0)$, $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $D=\sqrt\lambda$ y $p=(1+D)^{-2}$. Para todo $\epsilon>0$, con las convenciones de [151] sobre la canónica de últimos cruces y la inviabilidad,
$$
 \boxed{\displaystyle
 \left|\mathbb E Y
     \{D_J-\mathbb E D_J-\kappa_D p'(\lambda)(V_J-\mathbb E V_J)\}\right|
     \le C_\epsilon\ell^\epsilon q_H
                   \big(P H^{-2/3}+1/s_H\big).}                   \tag{1}
$$
El segundo término del lado derecho no lleva el factor $P$. La ley es ordinaria en la raíz. No se condiciona en el valor de $Y$.

### 2. Fallos de la lectura en una banda

Sea $I\subset J$ un intervalo de $h$ filas con retardo $r$ como en [339, §1], permitiendo $h\le\ell^3$. Así $r\le h$ crece como potencia fija, $l+r\le\min I$ y $\max I+r\le g$. Para cada $i\in I$ empleamos el pivote de [132, §1]. Con $\bar r=\lfloor r/2\rfloor$ y $n\le r^{2/3}\ell^{-\rho}$, $\rho>0$ pequeño fijo, consideramos $\mathcal A_{i,n,\bar r}$ de [131, §2] con umbrales polilogarítmicos fijos. Para todo $\alpha>0$ y $A_*>0$,
$$
  \Pr(\mathcal A_{i,n,\bar r},Y\ne0)
         \le C_\alpha\ell^\alpha P n^{3/2}/r+O_{A_*}(\ell^{-A_*}).
                                                                    \tag{2}
$$

En efecto el paso a fronteras fijas $i\pm\lceil4n\rceil\pm4$ de [131, §2] conserva la disjunción en $\lfloor\bar r/2\rfloor$ filas de uno de los lados, con cortes a distancia $\le K n\lambda$. El argumento determinista de [131, §1] con $d=D\sqrt n$ lleva a una salida común en esa frontera a presupuesto $K'd$. Se hace esto en cada orientación. Estas dos implicaciones se usan en la regularidad de la ley original con fallo arbitrario. Las dos franjas de [347, (6)] de altura $\lfloor\bar r/2\rfloor$ antes y después de la frontera están estrictamente entre $l$ y $g$, pues $n/r$ pierde una potencia. Se cumple $d/s_{\lfloor\bar r/2\rfloor}\le C\ell^{-\rho/2}$ y $d\ge c\sqrt\ell$. El test de soporte queda en el exterior. Esto da (2) tomando un margen menor en [347].

Si $n=n_0$ es el radio polilogarítmico inicial de [133, §2], para la omisión $O_{i+1}$ de la canónica obtenemos también
$$
 \Pr(O_{i+1},\mathcal A_{i,n_0,\bar r},Y\ne0)
       \le C_\alpha\ell^{-1+\alpha}P/r+O_{A_*}(\ell^{-A_*}).       \tag{3}
$$
Para ello repetimos [131, §3] en sus bandas polilogarítmicas. Se sustituye por una copia la banda de la omisión. El ensayo privado necesario para ella tiene precio condicional $\le K Z/\ell$, donde $Z$ se trunca a $\ell^{\alpha/4}$ con fallo arbitrario gracias a sus momentos de todo orden. En la ley de la copia la condición $\mathcal A$ da la disyunción de dos separaciones de cortes de [131, §3], en fronteras fijas a distancia polilogarítmica de $i$ y a presupuesto $K D$. Se trata de la disjunción en marcas a un lado con cortes a distancia $\le K\lambda$, permitiendo coincidencia. Al reoptimizar en la banda cambiada se preservan los cortes y la disjunción en esas filas como allí. El test no cambia al sustituir la banda. Por [131, §1] y [347, (6)] la disyunción en la copia intersectada con $\{Y\ne0\}$ tiene probabilidad $\le C_\alpha\ell^{\alpha/4}P/r$ más el error arbitrario. Los radios de las dos franjas siguen siendo $\asymp r$ y menores que $r/2$, por lo que no tocan los relojes leídos por $Y$. Dado el exterior, ese suceso no lee la banda privada antigua. Esto prueba (3) al multiplicar por el precio condicional truncado, retirando las regularidades y absorbiendo los polilogaritmos.

### 3. Pivote, media y radio doble

Usamos la medida sin normalizar $d\nu_{i,z}\,dz$ de [249, §2] que abreviamos a $d\nu$, los radios dobles desde $n_0$ hasta $n_*\asymp r^{2/3}\ell^{-\rho}$, con el retardo $\bar r$ de §2 en los fallos, y
$$
      W_j=\mathbf1_{\{U_j=V_j=0\}},\qquad
      W=\sum_{j=0}^{n_0}\big((j-1)_+-2pj+p^2(j+1)\big)W_j .
$$
Como en [249], $I_n$ indica que $n$ es el mayor radio bueno. Las variables $V_j$ de la fibra son distintas de las duraciones $V_I,V_J$. Para cada $i$ y toda potencia de fallo,
$$
 \begin{split}
  \int I_n\mathbf1_{\{Y\ne0\}}\,d\nu
      &\le C_\alpha\ell^{1+\alpha}P n^{3/2}/r+O_{A_*}(\ell^{-A_*})
                                             \qquad(n<n_*),\\
  \int I_{n_*}\mathbf1_{\{Y\ne0\}}\,d\nu
      &\le K\ell P+O_{A_*}(\ell^{-A_*}),\\
  \int |W|\mathbf1_{\{Y\ne0\}}\mathbf1_{\{\text{ningún radio bueno}\}}\,d\nu
      &\le C_\alpha\ell^{-1+\alpha}P/r+O_{A_*}(\ell^{-A_*}).
 \end{split}                                                       \tag{4}
$$
La segunda cota es [249, (2)]. Para la primera usamos el fallo del radio $2n$ y la implicación de [151, §2] de ese fallo a $\mathcal A$ en uno u otro lado, como en [133, (2)]. Se inserta por Mecke en la fila $i$, donde $W_0=1$. En la caja de salida ese suceso geométrico subsiste con umbral aumentado en una unidad, sin depender de la marca que se retire. Los saltos de desplazamiento cero son $\le K\ell$ salvo fallo arbitrario. La inserción no afecta al test, de modo que (2) basta. En la tercera cota se usa el fallo de $n_0$ y se inserta la marca de la fila $i+j$ para cada $W_j$. El término $j=0$ lleva $p^2$ y la misma cota de número de saltos. El de $j=1$ lleva $O(p)$ y a lo sumo un salto. Para $j\ge2$ el salto de la canónica omite $i+1$ y es único si existe para ese predecesor y ese desplazamiento. Así se aplican (2) y (3) con pérdidas menores, pues todas las marcas se insertan entre $l$ y $g$. Las excepciones de regularidad de la fibra se retiran como en [133, §2] antes del regreso por Mecke. Se paga con momentos del total de marcas cualquier excepción adicional al contar los saltos.

Sea $Y_n$ el representante constante en la fibra de [249, §2] en $I_n=1$. Su soporte coincide allí con el de $Y$ salvo en la parte de medida de potencia arbitraria de [132, (6)]. Las dos primeras cotas de (4) se mantienen para $Y_n$. Promediamos $W$ en la fibra entera como en [249, (3)], con la versión de cuatro letras de [340, §3] cuando $n>\ell$. Se tiene $n\le\ell^2$, y la media condicionada en la información de la fibra tiene módulo $\le Kp^2/n$ en $I_n$. Por tanto la contribución para $n<n_*$ es a lo sumo
$$
       C_\alpha K\ell^{-1+\alpha}P\sqrt n/r+O_{A_*}(\ell^{-A_*}).
$$
La suma geométrica usa $\sqrt{n_*}/r\le C r^{-2/3}$. El radio mayor cuesta $\le K\ell^{-1+\rho}P r^{-2/3}$ más la excepción por la segunda línea de (4). Al incluir la tercera línea y elegir $\alpha,\rho$ pequeños, para todo $\epsilon'>0$ obtenemos
$$
     \left|\int Y W\,d\nu\right|
        \le C_{\epsilon'}\ell^{-1+\epsilon'}P r^{-2/3}
                                          +O_{A_*}(\ell^{-A_*}). \tag{5}
$$
Los errores arbitrarios se mantienen aditivos, aunque $P$ sea muy pequeño. No se ha insertado la indicatriz del soporte dentro del promedio de $W$ en una fibra sin pasar primero al representante exterior.


### 4. Los dos bordes

En (5) sumamos sobre los predecesores $i\in I$, con el tiempo $z$ ya integrado. Tras Mecke no cambia $Y$ porque las filas de inserción son interiores a $(l,g)$. Al pasar de la suma de saltos a $N_I$, número de omisiones de la canónica en $I$, se obtiene
$$
 \left|\mathbb E\!\left[Y\{N_I-ph-p'(\lambda)(V_I-\lambda h)\}\right]\right|
       \le C_{\epsilon'}\ell^{\epsilon'} q_h P r^{-2/3}
                                   +O_{A_*}(\ell^{-A_*}).          \tag{6}
$$
En detalle, como en [133, §4] las omisiones que afectan las puntas están a distancia $\le n_0+1$ de ellas salvo fallo arbitrario. En [339, (2)] se usa para cada una la banda de nueve radios de tamaño $\lfloor r/30\rfloor$ contenida en $(l,g)$. Esto conserva el precio $C_{\alpha}\ell^{-1+\alpha}P$ más excepción. En efecto [136, (3)] sólo exige que el radio crezca como potencia y que su cociente por $M$ pierda una potencia. Los errores restantes de conteo y la tangente del libre en la duración real cuestan $K P(\ell^{-1}+p^2 s_h)$ en la regularidad, usando las cotas simultáneas de [08, §§1–2] con $K$ polilogarítmico. Este precio cabe pues $\ell^{-1}\le q_h h^{-2/3}$ y $p^2s_h\le C\ell^{-3/2}h^{1/3}$. Por momentos polinómicos podemos elegir la potencia del fallo final en (6).

Al pasar de $\kappa_D N_I$ a la suma de individuales $\sum_{i\in I}c_i$ se añade $C_{\epsilon'}\ell^{\epsilon'} q_h/s_r$ por [151, (3)] y [340, §3]. Aquí no se exige ganancia con $P$. Partimos $J$ en dos mitades redondeadas. Desde el borde exterior de cada mitad se asignan piezas de tamaños
$$
                 h_0,\ 2h_0,\ 4h_0,\ldots,
      \qquad h_0=\min(m,\lfloor H/8\rfloor),
$$
mientras quepan, añadiendo el sobrante a la última. Cada pieza de tamaño final $h$ admite $r=\lfloor h/8\rfloor$. En efecto, antes de la pieza que tenía tamaño $2^j h_0$ quedaban $m+(2^j-1)h_0$ filas de margen hasta el test, y el tamaño final es menor que $3\cdot 2^j h_0$. El margen al otro lado es al menos $\lfloor H/2\rfloor$. Todos estos retardos tienen una misma potencia inferior. Se suman $h^{1/3}$ y $h^{2/3}$ con costo $C H^{1/3}$ y $C H^{2/3}$ respectivamente, y las duraciones se suman en una sola canónica.

Así obtenemos (1) con $\sum c_i$ en lugar de $D_J$, centrando mediante el mismo cálculo para el test uno y $|\mathbb E Y|\le P$. La constante $\kappa_D$ está uniformemente acotada por [03]. Por [155, (4)] con [340, §3] el residuo centrado de $D_J-\sum c_i$ cuesta $C_\epsilon\ell^\epsilon q_H/s_H$, como se requería.

### 5. Aplicación a grupos separados cortos

En los datos de [152, §1] con $H\le\ell$, cargos nulos, $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, supongamos
$$
              m^3\ge H\ell^\omega,\qquad T_d=b s_H/d^2\le1
$$
para $\omega>0$ fijo. Sea $L_H=b^2q_H^2/s_m$. Para cada entero fijo $n\ge1$ se tiene
$$
 \boxed{\begin{aligned}
 |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\big[
      &T_d(d/s_m+T_d)q_H(q_H H^{-2/3}+1/s_H)\\
      &+L_H\big((d/s_m)^4+b/d+T_d^n\big)
                      +q_H^2 H^{-1/3} b/s_H\big].
 \end{aligned}}                                                       \tag{7}
$$
Usamos [156, §§2–6] con la selección de [339, §2] retirando $p_0=\max J-f+m$ filas. Se preservan las propiedades 1–3 de [152, §2] y la lista sigue fija en cada fibra buena de un nodo. En la prueba de [156, (4)] sólo se requiere que el selector sea fijo en la fibra y que, si $1-e_i^a\ne0$, no haya corte relevante en $I_i$. Entonces la diferencia de las lecturas con y sin $i$ de [156, (3)] es cero, incluso en las dos bases correspondientes a $\Delta_k$ y en la lectura de duración. Los demás filtros de admisibilidad de los productos no cambian. El número de índices seleccionados y de sus intervalos consecutivos mantiene las cotas de [156, §2] pues $p_0\asymp H$. Así se conservan [156, (5)–(7)], con la detección en los relojes de la raíz original. En particular la duración de orden $j$ se paga con un factor adicional $T_d^{j-1}$ respecto del último término de (7).

Toda suma seleccionada no nula de orden positivo requiere un nodo seleccionado de peso no nulo. Por [339, §2] y el mismo razonamiento de [250, §3] el suceso que cubre simultáneamente tales nodos tiene precio $C_\alpha\ell^\alpha q_H$. Para la suma simple se aplica [346, (6)] como en [345, §3] con $g$ prolongada por la misma regla interior. Para las de órdenes $2\le j\le n$ basta [156, (2)] pues $T_d^j\le T_d^2$. Los topes se aplican por truncado de la propia suma seleccionada, a pérdida arbitraria, conservando el soporte y su lectura hasta $f$ y desde $\max J+m+1$. Al dividir por el tope respectivo, (1) con $|J|\asymp H$ da la primera línea de (7) en [156, §6]. Se conserva el precio de media de potencia arbitraria al retirar las constantes por [156, (4)] y los momentos polinómicos. Esto prueba (7). $\square$

---

<a id="capitulo-349"></a>

## [349] El indicador binario y la duración del prefijo

En [336, (6)] se usó una cota en primera norma para la duración del prefijo. Al conservar el peso de la otra cara hasta probar esa duración se puede ganar un factor de potencia. El cambio se hará leyendo los últimos cruces en el tiempo original.

### 1. Un término de duración en cada sentido

Con la ley ordinaria, los dos pasos y las condiciones de [336, §1], se tiene para todo $\epsilon>0$
$$
 \boxed{\begin{aligned}
 \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
 \le C_\epsilon\ell^\epsilon\bigg[
    &\frac{b}{s_m}
         \left\{(d/s_m)^4+(e/s_m)^4+T_d+T_e'\right\}\\
    &+T_e' q_H(H^{-2/3}+1/s_H)
                  +q_H H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
Recordamos que $S_1$ usa los desplazamientos del costo de $A$ en la cara $C$ de las primeras $f$ filas y malla de paso temporal $d^2$. La lectura $\Theta(C)$ da la duración en $J$ en la canónica de últimos cruces de la caja completa menos $\lambda |J|$, truncada a módulo $K_0 w_H$. Los grupos de tamaño comparable a $H$ están separados de la frontera $f$ por al menos $m$ filas libres a cada lado. Las escalas son
$$
  q_H=H/\ell,\qquad s_h=\sqrt\ell h^{1/3},\qquad w_h=s_h^2,
             \qquad T_d=b s_H/d^2,\qquad T_e'=s_H/e^2.
$$
La caja tiene $M$ filas de Poisson de tasa uno y horizonte $M\lambda$ con $\lambda\asymp\ell$, como en [152]. Denotamos por $F$ la cara posterior. En particular $B\le\ell^{-\eta}\min(d,e)$ y $\max(d,e)\le\ell^{-\eta}s_m$.

### 2. La lectura del prefijo original

Fijemos $u\in[0,1]$ y tomemos el indicador $h$ de [336, §2] y su suma seleccionada $\widehat S_h$ de [336, §4] en la cara de $F$, usando paso $e^2$ en tiempo reflejado. Los indicadores de selección son fijos, cada uno en la fibra del nodo respectivo. Sea $V_A$ la duración en $A$ de la canónica original. Probaremos
$$
       |\mathbb E[\widehat S_h(V_A-\mathbb E V_A)]|
              \le C_\epsilon\ell^\epsilon w_H/s_H.                \tag{2}
$$
El módulo del desplazamiento que ensayaremos es uno, incluso cuando $b$ tiende a infinito.

Para un perfil variable $Y$ en lugar de $F$ escogemos en el tiempo original el **último** corte que maximiza $C+Y$ e imponemos en el prefijo el libre de últimos cruces hasta ese corte. Leemos en él la duración en $A$ menos $\lambda |A|$, truncada a $K_0 w_H$ en valor absoluto. Es un funcional acotado de la cara que se modifica, con la misma convención de mesetas y lados que en [134, §2]. Sus demás datos usan sólo el prefijo independiente. Al reflejar tiempo y filas para [125] se transporta la regla entera, por lo que el corte en $f$ se vuelve el **primero** en el orden de lectura de la malla derecha. En $Y=F$ se obtiene por herencia la duración buscada con su centrado y recorte. Se retira dicho recorte a error de potencia arbitraria por [08, (2)] simultáneo y el tope polinómico, y se puede restar cualquier centrado determinista polinómico por la media de [336, §4].

Aplicamos [125, (4)] a cada peso de $\widehat S_h$ con el indicador de selección propio y con esa lectura normalizada, poniendo todos los demás desplazamientos en cero. Esto es válido por [336, §§2 y 4]. Acoplamos el perfil con el modificado en un solo nodo. En la regularidad el cambio es de módulo $\le1$ en su intervalo y cero fuera, por [125, §2]. Una variación no nula requiere en el intervalo un corte de $C+F$ de déficit $\le 2$. Por [119, (3)] hay $\le C_\alpha\ell^\alpha$ intervalos de este tipo salvo fallo de potencia arbitraria, tomando ancho $e^2$ y usando $1/e\le\ell^{-\eta}$.

Los dos prefijos canónicos elegidos, completados por los libres reales desde sus cortes, dan cadenas de la caja original a déficit $\le2$. **Una marca común determina todo el pasado hasta ella**, incluidos todos los cortes de frontera estrictamente anteriores a su fila. En efecto el pasado, cortado justo antes de la marca en su propia fila, tiene que ser óptimo y de últimos cruces por sustitución, con el mismo origen y esa marca final en ambos problemas. Si la marca cae en una fila $>\max A$, la lectura no cambia. La frontera después de $\max A$ queda determinada incluso si la marca está en la fila siguiente.

Sea $p=f+1-\min A$ y recorramos las últimas $p$ filas del prefijo hacia atrás desde $f$. Si hay una primera marca común en ese recorrido y la lectura cambia, su fila es $f+1-t$ con $k<t\le p$ y $k=f-\max A\ge m$. La frontera inmediatamente anterior a esa fila y la de entrada de $A$ tienen el mismo corte para ambas cadenas. Elegimos $l$ entre $m,2m,4m,\ldots$ con $l<t\le2l$. Hay disjunción en las últimas $l$ filas del prefijo. En cada cadena las duraciones hasta $f$ desde la frontera anterior a la fila de la marca y desde la salida de $A$ son
$$
                    t\lambda+O(K w_l),\qquad k\lambda+O(K w_l),
$$
por [08, (2)], ya que $m\le k<t\le2l$ y el presupuesto es acotado. Restando, el cambio de la salida de $A$ y por tanto de la lectura es de módulo $\le K' w_l$. El recorte preserva esta cota. Sin marca común en las $p$ filas se usa disjunción en ellas y precio $2K_0 w_H$.

Estas detecciones se dan en los relojes originales para cualquier modificación auxiliar dentro del tope. El costo de la disjunción en $l$ filas a presupuesto dos es $\le K/s_l+O_P(\ell^{-P})$ por [119, (2)] con test seguro. Usamos la cota simultánea del número de intervalos relevantes y el tope uno de los indicadores al sumar las diferencias de [125, (4)]. Como $p\asymp H$,
$$
               \sum_{l=m,2m,\ldots\le p} w_l/s_l+w_H/s_p
                       \le C w_H/s_H .
$$
Los recortes en las fibras son acotados, se eligen las pérdidas menores y las excepciones se absorben como en [156, §5]. Esto da (2) uniformemente en $u$.

### 3. Volver a la duración del sufijo

Repetimos [336, §5]. En el producto de $\widehat S_h$ con $D(g)$ se puede reemplazar este último por $D_A$ centrado, salvo un error arbitrario. Normalizamos el test truncado al precio $C_\alpha\ell^\alpha T'_e$ de [336, (4)] y aplicamos [155, (1)] a $A$ en la orientación original. Para el término de duración que queda, con el peso sin normalizar, usamos (2) y $|\kappa_{\sqrt\lambda}p'(\lambda)|\le C\ell^{-2}$. Resulta
$$
 |\mathbb E[\widehat S_h D(g)]|
    \le C_\epsilon\ell^\epsilon\big[
         T_e' q_H(H^{-2/3}+1/s_H)
                    +q_H H^{-1/3}/s_H\big].                       \tag{3}
$$
Se aplicó [155] con los exteriores hasta $\min A-1$ y desde $f+1$, sin exigir separación adicional.

En [336, (5)] se puede además sustituir $b^2$ por $b$. En la primera orientación la lectura $\Phi_h$ toma valores en $[0,1]$. En la segunda, toda perturbación de $F$ tiene módulo $\le1$, aun en una lista de varios cambios por [125, §2]. Cada máximo que compone $\Phi_g$ se mueve a lo sumo una unidad respecto del valor inicial. Así cada diferencia en el cotejo y en la variación total tiene módulo $\le4$ en la regularidad, y basta mantener el precio de detección $K b/s_m$ y el precio adicional de nodo malo cuando corresponde. Se preservan los topes polinómicos en las excepciones. Al pasar de $D(h)$ a $h(z_*)$ sigue bastando $C_\epsilon\ell^\epsilon T_d b/s_m$. Con (3) e integrando en $u$ como en [336, §5] obtenemos (1).

Por ejemplo en la caja de [336, §6], $H\asymp\ell$, $m\asymp\ell^{4/5}$, tomamos $d=e=\ell^{2/3}$. Entonces $s_m\asymp\ell^{23/30}$, $(d/s_m)^4\asymp\ell^{-2/5}$ y $T_e'\asymp\ell^{-1/2}$. Los tres sumandos principales del lado derecho de (1) tienen potencia $-7/6$ salvo pérdidas arbitrarias, eligiendo el exponente de $b$ suficientemente pequeño según $\epsilon$. La afirmación se refiere a la duración normalizada, antes de multiplicar por la derivada de la probabilidad de omisión y por $w_H$. $\square$

---

<a id="capitulo-350"></a>

## [350] Tres correcciones hasta orden 227/102

Integramos la ganancia en una lista ordenada [346], la disjunción con un suceso exterior [347]–[348] y la segunda prueba de duración [349]. El parámetro activo continúa siendo el de los bloques de tamaño comparable a $\ell$.

### 1. Enunciado y reducción

En las condiciones de [345, §1], para la forma por fila $g$ y las constantes de [161], ponemos
$$
  g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell
                       +b_P/\ell^{3/2}-c_{\rm fis}/\ell^2.
$$
Para todo $\epsilon>0$ se tiene
$$
             \boxed{|g(\ell)-g_3(\ell)|
                     \le C_\epsilon\ell^{-227/102+\epsilon}.}     \tag{1}
$$
La comparación se hace a $\lambda=\ell$, en las filas independientes de tasa uno de la raíz de [340, §2] con $M=\lceil\ell^{120}\rceil$. Usamos el mismo árbol que en [345], con
$$
 \Gamma=\frac{20}{51},\qquad
 R=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor},\qquad
 H_0=2^{\lfloor(\log_2\ell)/4\rfloor}.
$$
Para cada padre determinista de altura $H$ con $H_0<H\le R$ y mitades $A_1,A_2$ basta
$$
   |\mathbb E\delta(A_1,A_2)|\le C_\alpha\ell^\alpha P_H,\qquad
   P_H=q_H\ell^{-5/6-\Gamma},\qquad q_H=H/\ell                     \tag{2}
$$
para todo $\alpha>0$. En efecto $11/6+\Gamma=227/102<9/4$. El precio de calibración de [340, (3)] dividido por fila es $C_\alpha\ell^\alpha/(\ell s_R)$ y los de las hojas y del borde de pareja en [345, §5] son $C_\alpha\ell^{-9/4+\alpha}$. La convención de [117] fija el signo $\delta(A_1,A_2)=D_{A_1}+D_{A_2}-D_{A_1\cup A_2}$ y anula los costos en inviabilidad. Se usa el módulo de la media.

### 2. Esquina y mallas

Sean
$$
 x=\log_\ell H-1,\qquad u=\min(x,0),\qquad
 p=\max(x,0)/2,\qquad Q_H=\min(1,q_H).
$$
La esquina de ancho $l$ de [129, (3)] cuesta, salvo la pérdida arbitraria,
$$
       C\ell^{-5/2}l^{5/3}
       +C\begin{cases}
          \ell^{-2+1/50},&x\le1/2,\\
          \ell^{-2+1/25+10/9},&x>1/2.
         \end{cases}
$$
En el primer caso se toma [252, (2)] con $\iota=1/100$ en vez de $1/50$, pues con la elección de [345, §2] la potencia relativa en $x=-3/4$ sería $79/5100>0$. Con el nuevo valor es $-23/5100$. En el segundo se usa [344, (2)] con $\rho=1/3$, $\gamma=\eta=1/50$, pues $1+3\Gamma<2+2/9-1/50$. Los precios independientes de $l$ caben en (2) por $x\ge-3/4$ y $x>1/2$ en cada uso.

Para $x\le-3\Gamma/2$ basta la esquina completa $l=H/2$ ya que $2x/3+\Gamma\le0$. En $-3\Gamma/2<x\le3\Gamma$ elegimos como en [345]
$$
     y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,\qquad
     m=\lfloor l/4\rfloor .
$$
La potencia relativa a $P_H$ del primer costo es $5y/3-x+\Gamma=0$. En las tres diferencias restantes de [129, (3)] los grupos $A,J$ tienen longitudes en $[H/4,H]$ y están separados de una frontera $f$ por al menos $m$ filas libres de cada lado. Desde esa frontera las distancias hasta sus extremos más lejanos son $\le 2H$. No hay visitas previas. Como $y\in[-3\Gamma/2,x]$, $m$ crece al menos como potencia fija y $m\le H/4$.

Tomamos $x_1=-1/5$, $x_2=2/5$. Usamos los cargos y topes de [345, §3] cambiando el punto $9/50$ por $x_2$. Hasta cero van los cargos nulos y $B=b=\lceil\ell^\xi\rceil$. En $0<x\le x_2$ usamos [126, §4] con [138, §1] y centro $v_2$. Para $x>x_2$ usamos [340, §4] con $v$. En todo $x>0$, $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$, $B=b+\lceil C(1+q_H)\rceil$ con $C$ suficientemente grande. Sean
$$
  \begin{gathered}
   s_h=\sqrt\ell\,h^{1/3},\qquad
   \Delta=\Gamma+u-y/3,\quad a=\Delta/4,\quad
   \sigma=5/6+y/3,\quad d=s_m\ell^{-a-\theta},\\
   T_d=b s_H/d^2,\quad L_H=b^2Q_H^2/s_m,\quad
              T_* =T_d(d/s_m+T_d).
  \end{gathered}
$$
Se tiene $\Delta\ge0$ y, salvo $\theta,\xi$ arbitrariamente pequeños y constantes, las potencias de $s_m,d,T_d$ son $\sigma$,
$$
              D=\sigma-a=5/6+p/2-\Gamma/2,\qquad
              z=x/3-5/6+\Gamma .
$$
En particular $D>1/2$, $D-p>0$ y $z\le-5/102$ con márgenes fijos. El factor $\ell^{-\theta}$ da el margen superior en $d/s_m$ y se toma $\xi$ suficientemente pequeño tras $\theta$. Se tiene $T_d\le1$, $B=o(s_M)$, $d\ge\sqrt\ell\,\ell^{\eta'}$ y $2b\le d\ell^{-\eta'}$ para algún $\eta'>0$. En $x\le x_2$ se tiene además $B\le d\ell^{-\eta'}$, $m\le\ell^{6/5}$ con margen. Si $x\le0$,
$$
          m^3/H\gtrsim\ell^{2+4x/5-9\Gamma/5}\ge\ell^{2-3\Gamma}.
$$
En $[x_1,x_2]$ elegimos $e=s_m\ell^{-1/10}$. Allí $\sigma-1/10>1/2$ y $\sigma-1/10>\max(x,0)$ uniformemente. Se satisfacen los márgenes de [336] y [349], reduciendo $\eta'$ si hace falta.

### 3. Un solo precio para los grupos separados

En todas las alturas usamos orden $n=12$ en la expansión finita de [156]. Para cada diferencia con grupos separados del §2 queda, a pérdida arbitraria, el siguiente precio del módulo de la media,
$$
 \begin{split}
  &T_* q_H (Q_H H^{-2/3}+1/s_H)\\
  &\qquad + L_H\big((d/s_m)^4+b/d+T_d^{12}\big)+W_H,
      \qquad W_H=q_H Q_H H^{-1/3} b/s_H .                          
 \end{split} \tag{3}
$$
Para $x\le0$ es [348, (7)]. Para $0<x\le x_2$ se usa [156, (1)] y a continuación [340, (4)], ambas con el tope de [346, (6)] en la suma simple seleccionada. La aplicación es la de [345, §3] con la regla interior prolongada en el corredor, pues [346] opera en el mismo alcance de [338]. En los órdenes desde dos basta $T_d^j\le T_d^2$ en la primera línea.

En $[x_1,x_2]$ se reemplaza $W_H$ por
$$
 \begin{aligned}
 &W_H T_d+q_H H^{-1/3}
  \bigg[
    \frac b{s_m}\{(d/s_m)^4+(e/s_m)^4+T_d+T'_e\}
     \\
 &\qquad\qquad +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg],
    \qquad T'_e=s_H/e^2.
 \end{aligned}                                          \tag{4}
$$
En efecto en [156, §6] usamos (7) de esa nota desde el segundo orden y [349, (1)] en el primero, incluyendo el factor de la derivada de la probabilidad de omisión multiplicado por $w_H=s_H^2$. Es el mismo producto en los usos de [348]. El ensayo recíproco en el primer orden parte de $S_1$ sin seleccionar. Para la duración puede elegir sus propios selectores.

### 4. Balance exacto

Todavía sin las pérdidas, $L_H/P_H$ tiene potencia $\Delta$ y $L_H(d/s_m)^4/P_H$ tiene potencia cero. Sean
$$
 \begin{aligned}
 J_0&=z+5/6+\Gamma-a,  & J_2&=2z+5/6+\Gamma,\\
 w&=\Gamma-1/3+(u-p)/3,& E&=\Gamma-1/3+p-(x+y)/3,\\
 z_e&=5/6+x/3-2\sigma+1/5 .
 \end{aligned}
$$
Los dos primeros corresponden a los dos sumandos de $T_* q_H/P_H$. Los dos siguientes a $W_H/P_H$ y $q_H H^{-1/3}b/(s_m P_H)$. El último es la potencia de $T'_e$. Todos los precios restantes, relativos a $P_H$, se controlan por la tabla.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| (3) | $\Delta+p-D$ | $-11/102$ |
| (3) | $\Delta+12z$ | $-6/17$ |
| (3) | $J_0-2(1+x)/3+u$ | $0$ |
| (3) | $J_0-5/6-x/3$ | $-5/102$ |
| (3) | $J_2-2(1+x)/3+u$ | $-11/34$ |
| (3) | $J_2-5/6-x/3$ | $-5/51$ |
| (3), fuera de $[x_1,x_2]$ | $w$ | $-2/255$ |
| (4) | $w+z$ | $-161/510$ |
| (4) | $E-4a$ | $-1/15$ |
| (4) | $E-2/5$ | $-199/1275$ |
| (4) | $E+z$ | $-469/2550$ |
| (4) | $E+z_e$ | $-559/2550$ |
| (4) | $\Gamma-1/6+z_e$ | $-101/425$ |
| (4) | $\Gamma-1/3+x/3+z_e$ | $-793/2550$ |
| (4) | $\Gamma-2/3$ | $-14/51$ |

Por afinidad en cada tramo basta sustituir $-3\Gamma/2,x_1,0,x_2,3\Gamma$ dentro del rango respectivo, incluyendo los extremos. El cálculo racional está en `balance_350.py`. El único cero de la tabla corresponde a
$$
    \frac{17\Gamma}{10}-\frac23+
      \begin{cases}
           7x/15,&x\le0,\\
           -17x/60,&x\ge0 .
      \end{cases}
$$
En particular el equilibrio de esta fila en $x=0$ con $\Delta-4a=0$ determina el valor de $\Gamma$. El argumento que separa los dos sumandos de $T_*$ evita presuponer que $z+a$ sea negativo en todo el rango. Los exponentes omitidos se acotan por una constante fija por la suma de $\theta,\xi$ y las pérdidas de las notas aplicadas, elegidas en ese orden suficientemente pequeñas según $\alpha$. Las excepciones admiten potencias mayores que los grados fijos de uniones y momentos. Se concluye (2).

### 5. Forma y dos cartas del campo

El árbol y las medias en la raíz de [265, §2] dan como en [345, §5], absorbiendo la cantidad logarítmica de niveles,
$$
    v(\ell)=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                        +O_\epsilon(\ell^{-227/102+\epsilon}),
          \qquad p(\ell)=(1+\sqrt\ell)^{-2}.
$$
Por [143, (1)] y [160, (1)] se obtiene (1), con $c_{\rm fis}=c_{\rm ind}-J_*$. También $T(\ell,U)=O_\epsilon(\ell^{-227/102+\epsilon})$ para el grupo restante de [265, (1)]. Este orden aún no distingue los términos posibles en cinco medios.

Para los perfiles de [75] entre semilla y plano, $t=k\ell$ y $k\le\ell^\nu$ de grado fijo $\nu\ge1$, [75, (1)] y [63, (1)] dan con centro $kg_3$ y divisor $\sqrt\ell k^{1/3}$ distancia de Kolmogórov a TW GUE a lo sumo
$$
     C_{\nu,\gamma',\epsilon}
      (\ell^{-\gamma'}+k^{-2/3}+k^{2/3}\ell^{-139/51+\epsilon}),
                          \qquad 0<\gamma'<1/2 .
$$
Para el campo conservamos $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ y el error independiente $O_\epsilon(\ell^{-5/2+\epsilon})$ de [115, (2)]. Por [260, §3] el cambio de los centros de [59] y [209] con $g_3,\widehat b_\ell$, usando en [209] el número efectivo de avances, cuesta en un compacto $\mathcal C$ a lo sumo
$$
    C_{\epsilon,\mathcal C}
          (K^{2/3}\ell^{-139/51+\epsilon}+K^{1/3}\ell^{-2+\epsilon})
$$
en las unidades de [326]. Se obtiene allí para $K,\ell\to\infty$ y $K\le\ell^\nu$ con $\nu<139/34$ fijo la misma convergencia conjunta en el acoplamiento de esa nota, uniforme en probabilidad en compactos de $s<t$, a $\mathcal L(x,s;y,t)$ para perfiles y visitas y a $\mathcal L(-x,s;-y,t)$ en la carta física. Con el mismo grado se obtiene la ley puntual para $k,\ell\to\infty$. En particular sirve **$0<a<139/173$ fijo** en $k=t^{a+o(1)}$. La igualdad queda abierta con estas tres correcciones. El resultado de centro exacto sigue admitiendo todas las sucesiones de [326]. $\square$
