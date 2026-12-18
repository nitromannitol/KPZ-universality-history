# Correlación del conteo con duración y relojes anteriores

**13 de diciembre de 2026.** Al testar sólo contra relojes hasta una frontera anterior a los saltos ensayados, el cambio de estado en [05, §2] se evita desde la fórmula de Mecke. Se puede usar la media en la mayor fibra que deja leer esos relojes. El costo resultante es el del inverso de una longitud de orden $r^{2/3}$ salvo pérdidas, donde $r$ es el retardo en filas.

## 1. Resultado

Fijamos como en [131] una raíz determinista de $M$ filas, $\ell^{1+c}\le M\le\ell^P$, tiempo $T=M\lambda$, $\lambda\asymp\ell$, bajo la ley de Poisson independiente. Sea $J$ un intervalo determinista de $H\le\ell^{3/2}$ filas con márgenes $\ge c_0 M$. Sea $Y$ de módulo a lo sumo uno, legible en los relojes hasta una fila $l\ge1$, durante todo $[0,T]$. Pedimos que
$$
         \ell^{c_1}\le r\le\min(H,c_0 M/4),
                   \qquad l+r\le\min J
$$
para $c_1>0$ fijo. Con la canónica inferior de últimos cruces denotamos por $N_J$ el número de filas omitidas y por $V_J$ la duración de $J$. Escribimos $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $\mu=1+1/D$, $p'=dp/d\lambda=-p^2\mu$. Para todo $\epsilon>0$ se tiene
$$
 \left|\mathbb E\big[Y\{N_J-p H-p'(V_J-\lambda H)\}\big]\right|
                      \le C_\epsilon\ell^\epsilon q_H r^{-2/3},
                         \qquad q_H=H/\ell.                       \tag{1}
$$
La media absoluta y el módulo de la media con test anterior son problemas diferentes. (1) no estima el ruido local una vez vistos los relojes de $J$.

## 2. El precio de una fibra mala

Se usa $d\nu_{h,z}$, $\mathcal F_n$ y $\mathcal G_n$ de [132] para $h\in J$. Tomemos $n=2^j n_0$, $n_0=\lceil\Lambda^{12}\rceil$, hasta el mayor $n_*\le r^{2/3}\ell^{-\rho}$ para $\rho>0$ fijo suficientemente pequeño según $c_1,\epsilon$. Los parámetros polilogarítmicos se fijan según la potencia deseada de las excepciones. Aquí $K$ permite polilogaritmos y se integran para cada $h$ por separado las medidas no normalizadas.

Escribamos
$$
 W_j=\mathbf1_{\{U_j=V_j=0\}},\qquad
 W=\sum_{j=0}^{n_0}g_p(j)W_j,\qquad
             g_p(j)=(j-1)_+-2pj+p^2(j+1).
$$
En estas fórmulas $V_j$ es la variable de fibra de [132, §1]. La duración del intervalo se denota sólo por $V_J$. Tenemos
$$
 \begin{split}
 \int_0^T\!\!\int d\nu_{h,z}\,dz&\le K\ell ,\\
 \int_0^T\!\!\int\mathbf1_{\mathcal G_n^c}\,d\nu_{h,z}\,dz
           &\le K\ell\, n^2 r^{-4/3},\\
 \int_0^T\!\!\int |W|\mathbf1_{\mathcal G_{n_0}^c}\,d\nu_{h,z}\,dz
           &\le C_\alpha\ell^{-1+\alpha} r^{-4/3}
                         \qquad(\alpha>0).
 \end{split}                                                       \tag{2}
$$
En efecto por [05, §2] para $0\le j\le n_0$ el pivote con $W_j=1$ equivale a que insertar una marca de la fila $h+j$ en $z$ produzca un salto contado por la canónica desde $h$ a $h+j$ en esa marca. Se usa este enunciado para cada $j$ por separado. Mecke lleva la integral de la indicatriz a la esperanza del número de tales saltos, evaluando cualquier condición adicional en el ambiente al retirar la marca.

Si en la ley anterior a la inserción se da $\mathcal G_n^c$, por [132, (8)] se obtiene $\mathcal A_{h,n,r}$ salvo fallo arbitrario. La regularidad de [132, (6)] se retira **antes** de cambiar por Mecke, con costo de potencia arbitraria pues se integra a horizonte polinómico y $|W|\le K$. Las cadenas de ese suceso se conservan después de insertar una marca, ignorándola, con déficit aumentado a lo sumo en una unidad. Si un corte temporal es precisamente $z$, en la palabra antes de la inserción $z$ era ordinario, y ahora se puede usar el mismo lado en las dos cadenas. De este modo en el ambiente con la marca la condición de fibra mala requiere el mismo suceso geométrico con umbral aumentado, independientemente de cuál sea la marca que haya que retirar.

Para $j=0$ hay a lo sumo $K\ell$ saltos ensayados por $h$ salvo fallo arbitrario en el ambiente de salida, por duración en un bloque de $n_0$ filas y concentración simultánea por fila. Para $j\ge1$ hay a lo sumo un salto con predecesor $h$ y destino mayor. Esto y [131, (2)] prueban las dos primeras líneas de (2), usando $j=0$, $W_0=1$. En la última, a $j=0$ corresponde el factor $p^2$ y a $j=1$ un coeficiente de módulo $\le2p$, dando en ambos casos $K\ell^{-1}r^{-4/3}$ por $n_0$ polilogarítmico. Cada $j\ge2$ requiere la omisión de $h+1$ en el ambiente con la marca insertada. Se aplica [131, (3)] con esa fila y el mismo $n_0$. Sumando los factores polilogarítmicos con una pérdida menor se obtiene la última línea de (2). En las excepciones que quedan al contar saltos se usa el segundo momento del número de marcas.

## 3. Mayor radio admisible

Sea $\mathbb E_n$ la media en la fibra dada $\mathcal F_n$ bajo el pivote. En $\mathcal G_n$ vale
$$
                         |\mathbb E_n W|\le K p^2/n .             \tag{3}
$$
Es el cálculo de [05, (12)] con el alcance siguiente. Para precisar el alcance, la primera línea de [132, (7)] da $|X-nD|+|Y'-nD|\le K_1 D\sqrt n$. Elegimos $K_1$ que domina los factores de [132, (6)] pero con $K_1=o(\sqrt{n_0})$, o aumentamos $n_0$ a una potencia logarítmica mayor como se explica abajo. Entonces $X,Y'\asymp nD$ y se pueden quitar las paredes en (1) de esa nota a costo de potencia arbitraria por las cotas de desviación de dos composiciones uniformes de [05, §5] y por el costo $\le n$ de condicionar al orden. Se fija $K_1\gg\sqrt\Lambda$ con el margen necesario para esos fallos. El número de alternativas conserva el cociente $H_n$ de [05] pues los tiempos y los tableaux de registro fijados no cambian los pesos por [132, §1].

En efecto [05, §5] para $j=1,2,3$ da, con $v=n^2/((n+X)(n+Y'))$,
$$
            \mathbb E_n W_j=v^j(1+O(1/n))+O_A(\ell^{-A}),\qquad
                         |v-p|\le Kp/\sqrt n .
$$
La suma de los módulos desde $j=3$ está acotada en media por $Kp^3$. Sustituyendo los dos primeros valores se obtiene
$$
                \mathbb E_n W=(p-v)^2+O(K(p^2/n+p^3)).
$$
Como $n\le r^{2/3}\le H^{2/3}\le\ell$, esto prueba (3).

Para fijar las potencias de logaritmos, puede usarse desde el principio $n_0=\lceil\Lambda^a\rceil$ con $a\ge12$ suficientemente grande. La cota de (6) de [132] usa corredores determinados por [08, (2)] en alturas proporcionales a $M$, un número fijo o polilogarítmico de aplicaciones de [07, (MC3)] en ancho $O(n\lambda)$ y las cotas escalares. Sus factores se pueden fijar **antes** de $a$: la duración en la ampliación de tamaño $\max(j,n_0)$ es $\le C n\lambda$ con $C$ fijo para $a\ge12$, y $n\lambda\lesssim w_M$. Las comparaciones de las fibras utilizan después los $n_0$ elegidos y los mismos $K_1$. [131, (2)–(3)] admite todo radio polilogarítmico inicial, con las listas de la banda privada de omisión a la escala de [01]. Aumentar $a$ no exige agrandar el radio mínimo de esas listas. El truncamiento de saltos en [05, §§1–2] se usa aquí con esta elección de $n_0$.

Sea $I_n$ el indicador de que $n$ es el **mayor** radio con $\mathcal G_n$. Entonces $I_n$ es $\mathcal F_n$-medible. En ese caso se lee en esa información un valor $Y_n$ de módulo $\le1$ que coincide con $Y$ en la parte que cumple [132, (3)], por la constancia de los relojes. Por ejemplo se puede tomar la primera alternativa en un orden prefijado entre las finitas que cumplen la condición, y cero si no hay ninguna. Descartar la parte restante cuesta una excepción de potencia arbitraria en las integrales por [132, (6)]. No se exige la regularidad como condición de la media de la fibra.

La integral con $Y W I_n$ se calcula así con $Y_n I_n\mathbb E_n W$ salvo esos errores. Para el mayor radio de la lista se obtiene un módulo $\le K p^2\ell/n_*$. Para $n<n_*$, como $I_n$ implica $\mathcal G_{2n}^c$, las líneas segunda de (2) y (3) dan
$$
              K(p^2/n)\ell n^2 r^{-4/3}
                       \le K\ell^{-1} n r^{-4/3}.
$$
No se supone independencia entre las pruebas de dos radios. Si no hubo admisible se usa la última línea de (2). Por $n_*\asymp r^{2/3}\ell^{-\rho}$, con $\rho$ y las pérdidas menores que $\epsilon/4$, obtenemos por fila
$$
       \left|\int_0^T\!\!\int YW\,d\nu_{h,z}\,dz\right|
                    \le C_\epsilon\ell^{-1+\epsilon}r^{-2/3}.      \tag{4}
$$

## 4. Regreso a las omisiones

Denotemos por $Y_J^{\rm saltos}$ la suma de $g_p(j)$ sobre los saltos de [05, §1] con predecesor $h\in J$ y $j\le n_0$. La inserción de la fila $h+j$ no altera ningún dato del test $Y$. Por ello Mecke y (4) dan
$$
        |\mathbb E[Y\,Y_J^{\rm saltos}]|
                           \le C_\epsilon\ell^\epsilon q_H r^{-2/3}.
                                                                    \tag{5}
$$
En particular no se paga la variación de un test que leyera la etiqueta marcada de [05].

Controlamos en primera media lo que se pierde en las dos puntas de $J$. En la regularidad de duración el tramo de filas anterior a la primera marca recogida, el posterior a la última y todo salto positivo tienen longitud $\le n_0$ como en [05, §1], y $J$ está lejos de los dos extremos físicos. La suma de $(j-1)_+$ cuenta precisamente las filas omitidas interiores a los saltos positivos ensayados. Su diferencia con $N_J$ se acota por la cantidad de omisiones en $n_0+1$ filas a ambos lados de cada extremo de $J$, con media $\le K/\ell$ por [01, §5]. La suma de $j$ difiere de $H$ en $\le K$, error multiplicado por $p$ o $p^2$. El número de saltos ensayados difiere del número de marcas recogidas en $J$ a lo sumo en dos, porque se ensaya por predecesor en vez de por llegada. Así, escribiendo $L_J$ para el libre local entre los cortes canónicos de $J$,
$$
       \mathbb E|Y_J^{\rm saltos}-N_J+2pH-p^2(H+L_J)|\le K/\ell.
$$
Se pagaron las excepciones por momentos. Como $H\ge\ell^{c_1}$, por [08, §§1–2] y la tangente en la duración real se tiene
$$
    \mathbb E|L_J-(\lambda+2D)H-\mu(V_J-\lambda H)|
                                      \le K s_H .
$$
Se aplica el control simultáneo de duración y del libre en los extremos aleatorios. El número de marcas recogidas en $J$ es $L_J$ por sustitución. Como $p^2(1+\lambda+2D)=p$ y $p'=-p^2\mu$, el error en primera media al pasar de (5) a (1) es $\le K(\ell^{-1}+p^2 s_H)$. Ambos términos están acotados por $K q_H H^{-2/3}$, pues $p^2 s_H\lesssim\ell^{-3/2}H^{1/3}$. Esto termina la demostración.
