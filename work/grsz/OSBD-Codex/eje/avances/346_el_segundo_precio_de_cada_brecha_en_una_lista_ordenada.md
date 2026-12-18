# El segundo precio de cada brecha en una lista ordenada

**15 de diciembre de 2026. Objetivo A.** Mejoramos [337]. El ensayo de dos cadenas cerca de la salida da un factor. La anticoncentración de [343] en una banda anterior da el segundo, sin perderlo al fijar la configuración de los otros ensayos. Para sumar las potencias resultantes se asigna una distancia hacia un solo lado.

## 1. Resultado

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

## 2. Asignación a tiempos ordenados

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

## 3. Dos ensayos que no leen lo borrado

Fijemos $j$ retenido y abreviemos $r=r_j$, $y_0=y_{i_j}$, $\mathcal D=\mathcal D_j$. Probaremos que existe $E_j$ que sólo lee el complemento de $\mathcal D$ y tal que, para toda potencia de fallo prefijada $P$,
$$
 \begin{split}
  \Pr(A_{i_j}\setminus E_j)&\le C_P\ell^{-P},\\
  \Pr(E_j\mid\text{exterior de }\mathcal T_j\setminus\mathcal D)
                 &\le C_\beta\ell^{3\beta}(D/s_r)^2+C_P\ell^{-P}.
 \end{split}                                                       \tag{3}
$$
En la segunda línea se fija el complemento de la región $\mathcal T_j\setminus\mathcal D$. Se conservan dos testigos de $A_{i_j}$ como en [337, §2], de déficit $\le K_1D$ respecto de $C_f(y)$, con $|y-y_0|\le K_0D^2$ y disjuntas en las últimas $m$ filas. Estas testigos y las propiedades de localización que usaremos se toman en el ambiente original.

### El ensayo final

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

### El ensayo anterior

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

## 4. Integrar en orden inverso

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

## 5. En las diferencias segundas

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
