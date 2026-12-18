# Propagación de las tres pruebas con margen

**13 de diciembre de 2026.** Paso inductivo para (C), (U) y (S) de [39]. Se supone la prueba básica en la altura actual, que se deberá obtener por otro argumento. La cantidad de sumandos se elige en esta nota independientemente de la dilatación usada para esa prueba básica.

## 1. Enunciado y constantes

Sean $m_b<m\le\ell^\nu$, $\lambda\in J_m$, con los parámetros de [44]. Supongamos
$$
  0<\rho_0\le\rho<1/8,\qquad p\ge10000,\qquad h\ge100(p+1).
$$
En las cotas de una sola ley de [39, §2] se usarán exponentes $H$ tan grandes como sea necesario. Sean $e=e_m$ y $C_*\ge2$. Se piden

1. A todas las alturas menores, las cuatro pruebas de [39] con $e_j$ y $C_*$ hasta $R_e$, y [43, (11)–(12)] en el rango común de pendientes.
2. En la altura actual, (B) al menos hasta $R_c$ y [43, (11)–(12)] frente a alturas menores. Las constantes en las comparaciones de centros, incluyendo el punto anterior, están acotadas por $A_0 C_*$ con $A_0$ fijo **independiente de $C_*$**.

En esta formulación se usan [45]–[46] con los centros ya comparados. Basta un orden finito de momentos elegido según los exponentes de la prueba. Sus constantes se toman independientes de las constantes de centros, en el sentido de §1 de esas notas.

**Proposición.** Existe $C_{\min}$ según $A_0$ y los exponentes fijos, tal que para $C_*\ge C_{\min}$ se obtienen (C), (U), (S) con $e,C_*$ a altura $m$, para $\ell$ suficientemente grande después de fijar las constantes. Se recuperan las cuatro pruebas hasta $R_e$.

En efecto para $R\ge R_c$ hasta $R_e$ se usa directamente [39, (9)] con $H\ge2h+4$, por [44]–[46]. La potencia $e R_c^p\ge\ell^{8/1000}$ para el $p$ de [44] domina $C R_e^{\rho_0}$ y $\rho_0\le\rho$. Sólo falta $1\le R\le R_c$. Para $D\le R^2$ escribamos
$$
                 X=D/R^\rho,\qquad
           \mathcal E=C_* e R^p(1+X)^{-h}.
$$
Si $X\le \Lambda$ fijo, los tres costos son $\le3e R^p$ por (B). Tomaremos $C_{\min}\ge3(1+\Lambda)^h$ al final. En todo lo que sigue $X>\Lambda\ge1$ y las constantes de las estimaciones **relativas a $\mathcal E$** serán independientes de $C_*$.

## 2. Trabajo en una ventana de tamaño proporcional al soporte

Dividimos $m$ en $k$ partes enteras equilibradas, $k\ge2$ fijo por elegir. Con $\tau_j=t_j/m$ se tiene $1/(2k)\le\tau_j\le2/k$. En cada pieza real usamos el centro de $m$. En sus unidades la variación afín desde su propio centro tiene suma de módulos de coeficientes $\le A_0 C_* e_{t_j}$ por [43, (12)] y (1) de esa nota, con ajuste de constante si fuera necesario. La cota [39, (8)] y el acoplamiento de [46] implican para cada pieza todas las pruebas con tamaños
$$
       C_1 C_* e\,r^p,\qquad
       C_1 C_* e\,r^p (1+D'/r^\rho)^{-h}                        \tag{1}
$$
en sus unidades para (B) y las fuertes respectivamente, $D'\le r^2$ y $1\le r\le R_e$. Se usa que el cambio de centro tiene norma $\le A_0 C_* e_{t_j}r=o(1)$ en esas ventanas y se aplica (8) de [39] **sólo a ese cambio**, sumando el precio a las cotas anteriores. Por eso $C_1$ no depende de $C_*$ ni de $k$. En las pruebas de una sola ley se mantiene la constante uniforme salvo un factor absoluto a orden de momento fijo.

Traslademos los soportes a $[-R,R]$. Podemos reemplazar en todos los ensayos los núcleos completos por productos con cortes en $[-8R,8R]$, pagando, para todo $q$ suficientemente grande,
$$
       \mathcal E\left(C_2 k^{1-\lambda_h}
                          + C_{q,k}\Lambda^{h-q}\right)+o(\mathcal E),
       \qquad \lambda_h=(1-2p+(1-2\rho)h)/3 .                   \tag{2}
$$
En efecto se usa primero [48, §2] a tope $W$. El error es menor que cualquier potencia fijada, mientras que $\mathcal E$ es al menos una potencia fija de $\ell^{-1}$ en el rango de parámetros. Después se telescopa el cambio de leyes por piezas en cada producto. Para el segundo término de (S) se cambian a la vez las dos copias de la posición $j$, con los demás pares conservados. Se aplica [48, (7)–(8)] una vez por pieza, en las versiones para una o dos copias según corresponda. Para (C) inferior se incluye la prueba de media. El primer término relativo es $\le C k^{1-\lambda_h}$ ya que $(1+X)^h\le 2^h R^{(2-\rho)h}$. El segundo cuesta $\le C_{q,k} (1+X)^h R^{-(2-\rho_0)q}$, que da (2) pues $R^{2-\rho_0}\ge X$. Aquí y abajo $C_2$ y otras constantes sin índice $k$ no dependen de $k,\Lambda,C_*$.
## 3. Ingreso a una pieza y pérdida de margen

En el producto con cortes acotados telescopamos nuevamente en las leyes de las $k$ piezas. Fijada la posición $j$, se mantienen los factores anteriores de una ley y los posteriores de la otra, con el mismo orden en todos los términos de la prueba. Se condiciona en estos exteriores, o en un acoplamiento de ellos en (S) como se describe en §4. Las piezas $j$ permanecen independientes de los exteriores con las leyes prescritas.

Tomemos $\delta=1/10$ y $\gamma=10^{-4}$. Para cada realización exterior pedimos
$$
   \sup_{[-8R,8R]^2}|D_i-\pi_i|\le\gamma D/k
                          \qquad(i\ne j),                        \tag{3}
$$
en las unidades del padre, con [48, (2)]. El fallo tiene probabilidad $\le C_{q,k} X^{-q}$ por [48, (4)] aumentando los momentos si hace falta. En el fallo se cobra por término y por pieza la cota (B) de (1) y un factor constante, por [39, (5)] si corresponde. El diámetro en la pieza es $r=16R\tau_j^{-2/3}$, y al volver a las unidades del padre se multiplica por $\tau_j^{1/3}$. La contribución de todos estos fallos es $\le C_{q,k}\mathcal E\,\Lambda^{h-q}$.

En el acierto, el máximo de los perfiles recibidos al sustituir la pieza $j$ por $\pi_j$ difiere del determinista de las dos entradas globales en a lo sumo $\gamma D$. En efecto se suman (3) y, para la comparación inferior, todos los cortes de la recta están en la ventana. Vale lo mismo con un par de perfiles restringidos a opciones específicas en los extremos, cuando ambas entradas tienen máximo real. Si un perfil está vacío, todas sus alternativas son inviables.

* En (C) queda entonces margen $\ge (1-\gamma)D$ para el umbral de la prueba respecto del nuevo máximo de referencia, en el sentido requerido para el signo correspondiente.
* En (U) la operación de formar los perfiles recibidos distribuye sobre el máximo de las dos opciones de entrada y análogamente de salida, porque los otros factores se han fijado. Las alternativas a suprimir quedan con desventaja $\ge(1-2\gamma)D$ en ese ensayo. Se usa aquí el mismo exterior para los dos máximos de (2) de [39].

En ambos casos y en los usos de §4 bastará el margen
$$
                     D'=10^{-2}D\,\tau_j^{-1/3}                 \tag{4}
$$
en las unidades de la pieza $j$. Este valor es $\le r^2$. El costo de una prueba fuerte de (1) en unidades del padre es a lo sumo
$$
                       C_3 \mathcal E\,\tau_j^{\lambda_h}.        \tag{5}
$$
En efecto $D'/r^\rho=c_\rho X\tau_j^{-(1-2\rho)/3}$ y $1+X\le 2X$. De nuevo $C_3$ es independiente de $k,\Lambda,C_*$. Así se cubren (C) y (U).

## 4. Separación en ambos lados de la pieza

En (S) tenemos dos grupos $a=1,2$ con entradas y salidas $f_a,g_a$. Sean $I_a,J_a$ las envolventes cerradas de los soportes respectivos. En la posición fraccional $s_i=t^{-1}\sum_{l\le i}t_l$ con $t=m$, formemos los intervalos
$$
    B_i^a=\big((1-s_i)I_a+s_i J_a+[-\delta\sqrt D,\delta\sqrt D]\big)
                                                    \cap[-8R,8R].
$$
En las puntas extremas basta tomar los intervalos originales. El hueco entre $B_i^1$ y $B_i^2$ es al menos $(1-2\delta)\sqrt D$ por interpolación. En cada pieza exterior se acoplan las restricciones a los dos rectángulos $B_{i-1}^a\times B_i^a$ del ambiente único con las de dos copias independientes. Se toma producto independiente de los acoplamientos por posición, así las dos familias de copias son independientes. Este acoplamiento es anterior al condicionamiento. Por [44, §4] y [46, §5] el fallo cuesta a lo sumo $C_{q,k} X^{-q}$, puesto que los huecos de los rectángulos en unidades propias son $\ge(1-2\delta)\sqrt D\,\tau_i^{-2/3}$. Se exige además (3) en el ambiente único y en las dos copias. En cualquier fallo se procede como en §3.

En los ensayos de un solo grupo, limitemos **todos** los cortes externos a sus corredores $B_i^a$, incluidas las puntas de la pieza $j$ si son cortes internos. La parte izquierda recibió $f_a$ y la derecha $g_a$. Para el máximo con un único ambiente hacemos lo mismo con las opciones del grupo de la entrada a la izquierda y las del grupo de la salida a la derecha. En este segundo ensayo siguen presentes los cruces por la pieza $j$.

La limitación se hace por (U) en los perfiles de la pieza. Se conservan las trayectorias dentro de los corredores y se ponen como alternativas descartables las que tocan la clausura de la zona exterior en algún corte del lado correspondiente. Así se usa una descomposición por máximos de opciones cerradas, pudiendo haber doble inclusión en la frontera. Para un grupo con sus dos puntas en el mismo lado de la separación, cualquier trayectoria así descartable se aparta de la interpolación de sus dos puntas en al menos $\delta\sqrt D$. Por [48, (5)] se pierde al menos $4\delta^2 D$ de valor determinista. Se mantiene un testigo recto del máximo interno. Para cruces de grupos se pierde al menos $D$ por la hipótesis inicial de (S), respecto del máximo global. Luego en el ensayo de referencia de la pieza se conserva un déficit de al menos $(4\delta^2-2\gamma)D$ para las opciones descartables, en la versión conjunta respecto del máximo conjunto y en cada versión individual respecto del máximo de **su propio grupo**. Esto justifica (4), aun si uno de los grupos tiene un valor interno muy bajo.

En el ambiente único se paga una vez (5). En el par independiente se pagan dos supresiones y el término adicional de [39, §3] después de (7) por la alteración del umbral de la otra prueba. Este término cuesta a lo sumo una constante por (5), pues la probabilidad de que afecte una supresión se acota por [39, (4)] al nivel $D'/3$ en unidades de la pieza con $H\ge h$, $\rho_0\le\rho$. Queda multiplicada por la cota básica de (1), no se ha usado una probabilidad de una sola ley como cota absoluta para la diferencia.

Tras el recorte, los perfiles de cada grupo recibidos en la pieza $j$ son **idénticos** en la versión de ambiente común y en la copia que corresponde al grupo, por el acierto del acoplamiento de los exteriores fijados. Sus soportes están ordenados y separados por los huecos ya calculados, mayores que $\sqrt{D'}$ en las unidades de la pieza. El margen para los cruces sigue siendo $\ge (1-2\gamma)D$ en unidades del padre porque se conservan las rectas de los grupos. Así se puede aplicar (S) en la pieza $j$ con costo (5). La prueba compara la diferencia de ley en la pieza única con la diferencia de ley en las dos copias simultáneamente. No se hizo variar el acoplamiento exterior en función del resultado de muestrear la pieza.

## 5. Elección de constantes

Sumando en todas las posiciones y añadiendo (2), para cada prueba fuerte el cociente del costo por $\mathcal E$ es a lo sumo
$$
             C_4 k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}+o(1)
$$
en $X>\Lambda$. Tenemos $\lambda_h>1$. Primero elegimos, por ejemplo, $q=3h+10$ y momentos auxiliares según lo requerido antes. Fijamos después $k$ suficientemente grande para dejar el primer término por debajo de $1/4$, luego $\Lambda$ para lo mismo con el segundo. Esto fija $C_{\min}=3(1+\Lambda)^h$. Con $C_*\ge C_{\min}$ fijo hacemos crecer $\ell$ para los umbrales de todas las estimaciones. El caso $X\le\Lambda$ se resolvió en §1. Así se cierra el paso fuerte bajo las dos hipótesis de esta nota. La comparación de centros a la altura nueva debe todavía lograrse con constante a lo sumo lineal en $C_*$ sin emplear las pruebas fuertes de esa misma altura.
