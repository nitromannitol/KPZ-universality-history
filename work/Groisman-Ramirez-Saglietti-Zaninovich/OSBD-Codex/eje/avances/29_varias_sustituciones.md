# Cancelación de los términos con varias sustituciones separadas

**13 de diciembre de 2026.** Deducción de [28] para la comparación en ley de [27]. Se trabaja en ventanas de cortes compactas fijas y con un número fijo de factores. El término con una sola sustitución queda separado. La distancia usada es una seminorma sobre diferencias de leyes. No se presupone que identifique la ley conjunta de todos los valores de un núcleo.

## 1. Medición de las leyes

Para un intervalo compacto $I$ sea $\mathcal U(I)$ el espacio de perfiles semicontinuos superiores $f:I\to[-\infty,\infty)$ con $\max f$ real, con la estructura de Borel de sus hipógrafos compactificados. Se toman núcleos $D$ en $I\times J$, semicontinuos superiores a valores **reales** acotados, con $\mathbb E\|D\|_\infty<\infty$. Para cada núcleo aleatorio usamos su ley, y las composiciones de leyes usan factores independientes. La operación $\star$ es composición por máximo de la suma en la coordenada común. También se escribe $f\star D\star g$ para el escalar obtenido al maximizar sobre $I\times J$ con los dos perfiles. Se pueden usar intervalos reducidos a un punto. Los perfiles resultantes de aplicar un núcleo son de nuevo semicontinuos superiores por maximización compacta. Las operaciones son medibles para las leyes consideradas. En efecto el valor máximo con una de las variables en un subintervalo cerrado es semicontinuo superior en los datos al restringirse a conjuntos de cotas superiores comunes. Se extraen maximizadores y se usan los hipógrafos. Esas evaluaciones en intervalos de puntas en un denso numerable, incluidas las puntas del dominio, bastan para la medibilidad del hipógrafo resultante. Las cotas se retiran por unión numerable. En estas estructuras de Borel se puede restringir a núcleos acotados por hipótesis o usar la condición sobre el ínfimo detectada en un denso por semicontinuidad superior.

Para dos leyes $Q,P$ de esos núcleos, con $S=Q-P$, sea
$$
 \begin{split}
 \langle f,S,g;b\rangle
   &=\int (f\star D\star g-b)_+\, S(dD),\\
 \|S\|_{\rm max}
   &=\sup_{f\in\mathcal U(I),\,g\in\mathcal U(J),\,b\in\mathbb R}
                               |\langle f,S,g;b\rangle|.
 \end{split}                                                       \tag{1}
$$
Emplearemos las mismas expresiones para productos con factores signados por expansión multilineal. El funcional equivale a usar el máximo con $b$ de [27], porque la masa total es cero. Es finito y a lo sumo $\mathbb E\|D-D'\|_\infty$ para cualquier acoplamiento de los dos núcleos. Poner factores de probabilidad independientes a izquierda y derecha de $S$ sólo puede disminuir (1), por condicionamiento. Esta propiedad se refiere a unidades de altura **comunes**. Transformar una diferencia en unidades que son $c$ veces mayores multiplica la cota por $1/c$. Se permiten también las traslaciones deterministas de los perfiles.

La finitud de los núcleos es deliberada. Para $K$ con valores $-\infty$ en inviabilidad y $P$ viable en un punto, si $K$ tiene allí una probabilidad positiva de inviabilidad y primer momento positivo finito, (1) puede ser infinita tomando $b\to-\infty$ y perfiles de un solo punto en ambos extremos. En una aplicación con truncamiento se deben justificar la fidelidad del recorte y los fallos que puede producir al componer.

## 2. La variación total después de un factor libre

Tomamos una sucesión de leyes $Q_j,P_j$ en $I\times J$ y un factor independiente $R_j$ de $J$ a $K$, donde $I,J,K$ son compactos fijos. Para evitar confusión con una altura, sólo en esta nota $K$ designa un intervalo. Los $R_j$ son las franjas brownianas de [28, (1)] o su cambio de escala final, de alturas que tienden a infinito, con factores de escala acotados por arriba y separados de cero. Se supone
$$
 d_j=\|Q_j-P_j\|_{\rm max}\longrightarrow0,\qquad
                  \|P_j\|_\infty\quad\text{tensa}.                \tag{2}
$$
En la segunda condición se toma la norma de un núcleo de ley $P_j$. Se omite esta distinción en los productos. Entonces
$$
 \omega_j=\sup_{f\in\mathcal U(I)}
       \big\|\operatorname{Ley}(f\star Q_j\star R_j)
             -\operatorname{Ley}(f\star P_j\star R_j)\big\|_{\rm var}
            \longrightarrow0.                                    \tag{3}
$$
La norma $\|\cdot\|_{\rm var}$ es la masa total en módulo, dos veces el supremo sobre eventos para diferencias de probabilidades. Se compara en $C(K)$, pues aplicar $R_j$ produce una función continua. No se exige una tasa en (3).

En efecto por invariancia de la variación total al trasladar ambas salidas se puede fijar $\max f=0$. Consideremos cualquier sucesión $f_j$ con esa normalización. Por (2) los máximos de $f_j\star P_j$ son tensos, al estar acotados en módulo por $\|P_j\|_\infty$. Los de $f_j\star Q_j$ también son tensos. Para ver esto y el uso posterior, dos variables $X,Y$ con diferencias de esperanzas de $(\cdot-b)_+$ acotadas por $d$ para todo $b$ satisfacen
$$
     \Pr(X>b+u)\le \Pr(Y>b)+2d/u\qquad (u>0),                      \tag{4}
$$
y lo mismo con los papeles invertidos. Se resta el ensayo con $b+u$ del de $b$ y se divide por $u$. Para los máximos se usa $g=0$.

Por [28] ambas familias de leyes después de $R_j$ son relativamente compactas en variación total. Tomando una subsucesión con límites simultáneos basta ver que los límites coinciden. Para todo $g\in\mathcal U(K)$ se condiciona en $R_j$ en el funcional positivo de (1), con perfil derecho $R_j\star g$. Resulta una diferencia de esperanzas acotada por $d_j$ entre las pruebas de los dos escalares de salida maximizados contra $g$. Por (4) y la continuidad de maximizar contra $g$ en la norma uniforme, los límites tienen idéntica ley escalar para cada $g$. Basta aquí tomar $g$ de soporte finito. Dadas coordenadas $y_i$ y umbrales $u_i$, se toma $g(y_i)=-u_i$ y $-\infty$ fuera. El hecho de que el máximo sea $\le0$ da la función de distribución conjunta. Las evaluaciones numerables determinan la ley en $C(K)$. Esto demuestra la igualdad, luego (3) por el argumento de sucesiones. Se puede invertir la dirección de lectura por [28].

## 3. Expansión en productos con separadores

Sea una lista de $n$ pares $P_i,Q_i$, $S_i=Q_i-P_i$, y franjas independientes $R_i$ después de cada posición $i<n$. Se permiten más factores de probabilidad antes de la primera posición y después de la última. Se usan las mismas ventanas compactas en todas las composiciones que se comparan y los mismos separadores. Pongamos $d_i=\|S_i\|_{\rm max}$ y $\omega_i$ como en (3) para $S_i\star R_i$. Para $1\le i_1<\cdots<i_r\le n$, en el término del producto que usa $S_i$ en esas posiciones y $P_i$ en las demás se tiene
$$
       \left\|\cdots\star S_{i_1}\star\cdots
                       \star S_{i_r}\star\cdots\right\|_{\rm max}
             \le d_{i_r}\prod_{p=1}^{r-1}\omega_{i_p}.             \tag{5}
$$
Se entiende incluido el factor $R_i$ después de cada posición $i<n$.

En efecto se empieza con el perfil izquierdo fijo y se propaga su ley por los factores. Cada factor de probabilidad contrae la variación total de una medida signada. Un par $S_i\star R_i$ la multiplica a lo sumo por $\omega_i$, por (3) como definición del supremo sobre la entrada de la transición signada. Se itera hasta el factor anterior al último $S_{i_r}$. En el otro lado se fijan todos los factores de probabilidad restantes. Para cada uno de los perfiles recibidos de la izquierda basta la cota $d_{i_r}$ por (1), y se integra contra la medida signada. La cuenta es de esperanzas en la expansión del producto, no una hipótesis de independencia entre los perfiles seleccionados por un máximo.

En particular la diferencia de los productos de $Q_i$ y de $P_i$ menos la suma de los términos con **una única** sustitución tiene seminorma a lo sumo
$$
       \sum_{i=1}^n d_i
             \left(\prod_{j<i}(1+\omega_j)-1\right).              \tag{6}
$$
Con $n$ fijo y (2) en cada posición, esto es $o(1)\sum_i d_i$ por (3). No se necesitan derivadas ni regularidad de las diferencias de leyes en el tamaño del error. El factor $o(1)$ se usa únicamente con el número de posiciones y las ventanas fijos.

## 4. Precio de introducir los separadores

Supongamos que en vez de $R_i$ hay factores independientes $U_i$ en el producto objetivo, con las mismas ventanas. Por (1) y telescopado, reemplazarlos por los $R_i$ cuesta a lo sumo
$$
                 \sum_{i<n}\|U_i-R_i\|_{\rm max}.                 \tag{7}
$$
Se trata de cambiar los separadores en **un** producto de probabilidad. Si se cambian en los dos productos que se restan, la cota por el triángulo es el doble. En particular si miden $\delta m$ filas con escala de altura $\delta^{1/3}s_m$ y se dispusiera de una cota $D$ en sus unidades, el costo sería $\le (n-1)\delta^{1/3}s_m D$ en las unidades sin dividir por $s_m$. Esta implicación exige esa cota para las ventanas **efectivas**, que pueden ser grandes en unidades de $\delta m$. No está probado que $D$ permanezca acotado al disminuir $\delta$. La estimación se aplica también a bordes adyacentes que se hayan reunido en un solo separador libre, siempre que no haya un corte restringido dentro de la franja reunida que impida identificar su producto con [28].

Quedan sin resolver la estimación de primera variación de (6), el control de ventanas necesario en (7) y el paso de núcleos finitos en ventanas compactas a OSBD sin restricciones en los cortes. El error dominante de sumar sin centrar los términos con una sola sustitución sigue siendo el de [27, §2].
