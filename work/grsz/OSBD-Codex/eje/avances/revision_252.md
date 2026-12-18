# Revisión independiente de [252] · Amplificación con exigencias exteriores fijas

**14 de diciembre de 2026. Dictamen favorable a (1) y (2).** Revisé [252](252_amplificar_con_las_visitas_exteriores_fijas.md), SHA-256 abreviado 0ae71438f3f3acc1. El factor $B_H$ se elimina en la amplificación para $S_-,S_+$ deterministas. No encontré una brecha. El argumento conserva el presupuesto $b_*$ para la geometría y usa el presupuesto polilogarítmico para contar los índices fuente. La diferencia entre esos dos usos es indispensable.

## 1. Dos parejas de testigos con los mismos cortes internos

Tomo la ley ordinaria de Poisson de la raíz determinista de [138, §2](138_margenes_mas_alla_de_tres_medios.md), b12ddea5a2ca3d20, en el alcance de [252, §1] y con $0<\zeta<1$ como en [138]. Los márgenes de $U$ dan márgenes proporcionales en la raíz aun si $i,j$ son sus extremos. El convenio de [117, §2] da cero en inviabilidad completa, que cuesta a lo sumo $M e^{-\lambda}$ reservando intervalos sucesivos de longitud $\lambda$ por fila. Los errores restantes de potencia arbitraria se pagan por momentos del total de marcas.

Escribo $L_R$ para el máximo con visitas en $R$ y $L$ para el libre. Por [117, §1](117_diferencias_mixtas_con_exigencias_previas.md),
$$
 \delta=L_S+L_{S\cup\{i,j\}}-L_{S\cup\{i\}}-L_{S\cup\{j\}} .
$$
Si $\delta>0$, un óptimo de $S$ omite ambas filas. De visitar $i$, por ejemplo, se tendría $L_S=L_{S\cup\{i\}}$ y $\delta\le0$. Si $\delta<0$, un óptimo de $S\cup\{i\}$ omite $j$ y recíprocamente. En ambos signos una marca común de los dos óptimos del lado mayor en una fila estrictamente intermedia permitiría intercambiar colas y realizar la misma suma con los otros dos conjuntos. Todos cumplen $S$.

Verifiqué el orden de los argumentos para obtener los tres presupuestos de [127](127_dos_omisiones_de_optimos_con_visitas_previas.md), 1389e6ea8700092d, hasta $H\le\ell^{2-\zeta}$. Hay que usar la reoptimización de **[138, §2]**, pues la que libera inclusive $i,j$ en [127, §2] podría perder las omisiones.

1. Sean $[a,b]$ la envolvente de las dos bandas privadas de $2m_0+1$ filas y $s=|S|$. Para los cuatro problemas, [138, (3)] da pérdida frente al libre a lo sumo $s v_2(\lambda)+C_\xi K\ell^\xi B_H$. Se imponen en los cortes canónicos los componentes de la unión de los intervalos previos y las bandas, ampliando los cortos y agregando a lo sumo $O(m_0)$ filas. Se usa [138, (1)] en esas cajas simultáneamente. El cambio de centro en un componente de tamaño $u$ cuesta $K q_u u^{-1/3}\le K B_u$, pues $u\le H+O(m_0)$. Así no interviene un costo por cada subconjunto de $S$.
2. Ese déficit es $o(s_M)$. En efecto $q_H/s_M\le H^{2/3}\ell^{-3/2}\le\ell^{-1/6-2\zeta/3}$ y $B_H/s_M\le \ell^{-1/2}+H^{1/6}/\ell$. Por [08, (2)] las caras exteriores de cada óptimo original tienen pendiente relativa a distancia $\le K M^{-1/3}$ de la nominal. Se reoptimiza antes de $a$ y después de $b$, sin mover los cortes limítrofes. En esas caras los requisitos anteriores son dos intervalos con al menos $s-O(m_0)$ filas en total. [138, (1)] da una recuperación de al menos $(s-O(m_0))v_2(\lambda)-C'_\xi K\ell^\xi B_H$, pues $q_H M^{-1/3}\le B_H$. Por tanto las cadenas reoptimizadas tienen déficit libre $\le b_*=\lceil\ell^{2\xi} B_H\rceil$ con $b_*/D\le K\ell^{2\xi-\zeta/2}=o(1)$ para $0<\xi<\zeta/8$. Este paso conserva todo $[a,b]$, incluidos los cortes y las marcas de las bandas privadas.
3. Ahora [08, (2)] vale en la segunda pareja para bandas de altura comparable con $m_0$. Las mismas duraciones se tienen en los tramos conservados de la primera pareja. Entre sus cortes, la reparación de [127, §2] impone todas las visitas de la banda con pérdida $\le K$ frente al libre de esa banda. En efecto se desplazan los cortes en $O(m_0\log\ell)$ como máximo y se reserva para cada fila tiempo suficiente para una marca interior. Los huecos y las cuentas usados son simultáneos. La reparación respeta las exigencias ya presentes en la banda y todo el exterior. Por sustitución en los óptimos originales, su déficit local es $\le K$, y añadir una de las filas cuesta $\le K$ en cada incremento pertinente. Esto da $|\delta|\le K$ y permite encerrar ambos pesos entre $L_S-K$ y $L_S$ ampliando una vez el polilogaritmo. No se usó esta reparación para justificar previamente el presupuesto global.

Por $h\ge\ell^\gamma$ las bandas están separadas y el tercio central contiene una subfranja determinista de altura comparable con $h$. La segunda pareja sigue disjunta allí, su déficit local está acotado por $b_*$ por sustitución y $b_*/s_h=o(1/\Lambda)$. [08, §§2–3] da en uno de $O(K)$ cortes fijos la separación $u=a w_h/\Lambda^3$ con $a>0$ pequeño. La banda $V$ posterior a $f$ queda dentro del tramo conservado y fuera de las dos bandas privadas. Sus duraciones están entre $m_0\lambda/2$ y $2m_0\lambda$. Como $u/(m_0\lambda)\gtrsim\ell^{2\gamma/3}/\Lambda^{15}\to\infty$, para la celda $I$ que contiene una entrada, el cruce entero del otro testigo queda fuera de $J_I$. Los márgenes y el corredor $O(K w_M)=o(M\lambda)$ hacen caber $J_I$. Todos estos cortes se pueden usar a la vez en la pareja original.

## 2. Contar índices con el mismo conjunto de exigencias

Para $f,I$ fijos trabajo en el espacio ampliado de [01, §3](01_dos_omisiones.md), c21cb3320a0ff2fc, con exterior fijo de $V\times J_I$ y una lista infinita de puntos uniformes independientes. Los máximos auxiliares son los de las clases de cadenas indicadas, con $-\infty$ si la clase es vacía. La convención de cero de la diferencia mixta no altera estos máximos. Los cortes son admisibles para la cadena y pueden conservarse al insertar marcas ignoradas. Con ambos lados en los tiempos se eligen mediblemente por enumeración de las subpalabras y solución de las restricciones de intervalos en los cortes, tomando un extremo admisible o un punto interior cuando se lo requiera.

El máximo $P_*$ usa un cruce **enteramente exterior** y por ello queda fijo a lo largo de la lista. Para cada índice fuente $n$ los dos óptimos originales son admisibles en las dos clases respectivas y todos los competidores satisfacen $S$. En ese mismo ambiente se tiene
$$
        L_S(n)-K\le P_n,P_*\le L_S(n).
$$
El centro común $L_S(n)$ puede cambiar con $n$. La comparación $|P_n-P_*|\le K$ no requiere estimar su cambio. Tampoco requiere que las cadenas reoptimizadas sigan satisfaciendo $S$.

Elegido un óptimo finito de $P_n$ antes de leer los puntos siguientes, se puede fijar en el intervalo de cruce una función de fila activa no decreciente que pase por sus marcas en $V$, aun si hay filas de duración cero. Entre las marcas basta mantener la última fila, usando la primera de la banda antes de la primera marca. Los nuevos puntos que caen en su gráfica se cobran todos sin eliminar marcas. Los tiempos de coincidencia tienen probabilidad cero. El intervalo está contenido en $J_I$ y mide al menos $m_0\lambda/2$, de modo que la probabilidad de acierto por punto es al menos $1/(10m_0)$. Los dos cortes que definen la clase se mantienen y siguen cumplidas todas las visitas exigidas.

Para $l_0=\lceil m_0^3 K\rceil$ la media de aciertos es al menos $m_0^2 K/10$. Chernoff y unión en el rango $|n-\mu|\le K_1\Lambda\sqrt\mu$, $\mu=5m_0^2\lambda$, dan $P_{n+l_0}>P_n+2K$ en cada índice regular con $P_n$ finito, salvo fallo arbitrario. Las pruebas para distintos $n$ pueden depender entre sí. Basta la cota condicional al prefijo para cada $n$ y la unión. Por monotonía de $P_n$ y constancia de $P_*$ no hay dos índices fuente regulares distantes $l_0$ o más. La necesidad de mantener $S$ fijo aparece exactamente aquí.

## 3. Cambiar de índice y de ley

En cada fuente se conservan ahora las dos cadenas **reoptimizadas**, sus tiempos y sus marcas, al añadir $1\le d\le\lfloor D\rfloor$ puntos. Borrar las nuevas marcas de un óptimo libre muestra $L(n+d)\le L(n)+d$. Las dos cadenas tienen por ello déficit $\le b_*+d\le2D$ en la imagen. Conservan la separación, ambas omisiones entre ellas y los déficits locales en las bandas privadas, donde no se cambió ningún punto. No se aplica el borrado a un óptimo con requisitos.

Escribamos $\pi_\mu$ para la masa de Poisson. En los índices regulares
$$
 \log\frac{\pi_\mu(n+d)}{\pi_\mu(n)}
     \ge -C(D\Lambda/\sqrt\mu+D^2/\mu)
     \ge -C'(\Lambda/m_0+m_0^{-2}).
$$
Sea $E_I(n)$ el evento fuente regular con los testigos y sea $F_I(k)$ el evento en la imagen que exige $T_f(2D)$, los ensayos $\mathcal B$ y que la lista de entrada a $V$ intersecte $I$. Basta **intersección** con la celda, pues se cubre el corte efectivo. Si falla la cobertura simultánea de las listas en la imagen, se añade a $F_I(k)$ su evento de fallo. A exterior y lista fijos, fuera del fallo de crecimiento,
$$
 \lfloor D\rfloor\sum_n\pi_\mu(n)\mathbf1_{E_I(n)}
       \le C l_0\sum_k\pi_\mu(k)\mathbf1_{F_I(k)} .
$$
Cada $k$ admite a lo sumo $l_0$ predecesores, y cada uno determina $d=k-n$. En la derecha se quitaron las condiciones sobre la fuente y los auxiliares no visibles en la configuración de imagen. Al integrar se recupera la ley ordinaria de Poisson en cada sumando por celda. La excepción de listas se paga en esa ley, aun sumando las celdas, que son de número polinómico. Las listas se recalculan en la imagen. Un intervalo de lista para la entrada a $V$ intersecta a lo sumo $K$ celdas de longitud $m_0\lambda$. La suma sobre $I$ da precisamente el peso $Z$ de (4).

## 4. Ensayos de omisión y remuestreo

Verifiqué el uso de [01, §§2–4] en la variante de [127, §3] y [138, §2].

- La cobertura simultánea de la primera entrada y la última salida de las bandas privadas requiere déficit libre $\le2D$, que acaba de comprobarse. El precio de la sustitución local por la tangente es $KD$ en las duraciones permitidas. Los márgenes de las caras son $\gtrsim M\gg\ell$, y se dispone de los momentos polilogarítmicos de todo orden para las listas de esas dos puntas y la de entrada en $V$.
- La duración en subbandas de tamaño comparable con $m_0$ excluye rachas omitidas de $m_0/4$ filas y da espacio para reiniciar los gradientes dentro de cada banda. Para una llegada de $p$ a $q$ se usan $A_q-A_p\le K$ antes de la llegada y $C_p-C_q\le K+1$ después, por el déficit **local** conservado. Se optimiza el prefijo reteniendo la marca o el sufijo suprimiéndola. Los ensayos reiniciados siguen siendo necesarios en cualquier par de ventanas de la imagen que cubra los cortes. Con bandas disjuntas, dos gradientes por lado de la llegada bastan en cada una. Mecke y la cota de [01, §2] cuestan $K\ell^{-2}$ por unidad de tiempo y $K/\ell$ por ventana en una banda. Condicionalmente al exterior de ambas, quedan fijas las listas y las dos bandas son independientes. Así se obtiene $K Z_1Z_2\ell^{-2}$, admitiendo la pérdida arbitraria de [127, (2)]. Los ensayos no exigen que una cadena siga siendo óptima con sus requisitos.
- En la ley restaurada se truncan $Z,Z_1,Z_2$ a $R=\ell^\rho$ con fallo de potencia arbitraria por momentos. El peso $Z$ puede leer las bandas privadas y se sustituye por $R$ antes de condicionar. Al renovar sólo esas bandas, el libre en cada una a duración $v\le C m_0\lambda$ es $v+O(KD)$ simultáneamente en las dos muestras. Pasar la nueva canónica a la vieja da $\widetilde L\le L+KD$. Pasar las dos cadenas viejas de déficit $2D$ a la nueva mantiene los cortes en $f$ y deja déficit $\le K'D$. El fallo conjunto se retira antes de usar independencia. Dado el exterior, el suceso de separación en la copia es independiente del ensayo interno original.
- Por [119, (1)] con test seguro, $1\le u\le w_M$ y $K'D/\sqrt u\le K'' h^{-1/3}\le\ell^{-\gamma/4}$ para $\ell$ grande. La probabilidad ordinaria de la separación en la copia cuesta $KD/s_h$. Esto usa sólo $h\ge\ell^\gamma$ y los márgenes del corte, sin extrapolar el rango de $h$ del enunciado global de [01, (1)].

El costo de la esperanza de (4) queda acotado por $K R^3\ell^{-2+\rho}D/s_h$ más fallo arbitrario. Se multiplica por $C l_0/D$, por el número polilogarítmico de cortes y por $|\delta|\le K$. Elegir $4\rho<\epsilon$ permite absorber las pérdidas logarítmicas. El factor $B_H$ sólo se usó para garantizar $b_*=o(D)$ y no aparece en el precio.

## 5. Esquina

En [129, (3)] el orden creciente de la izquierda y decreciente de la derecha de [117, (2)] da para cada pareja un solo conjunto previo compuesto por dos intervalos exteriores deterministas. A distancia $h$ cruzando una frontera fija hay a lo sumo $h$ pares y $h\le2l-1$. Hasta $\ell^\iota$ la primera cota de [127, (1)] extendida por [138, §2] cuesta en total $C_\epsilon\ell^{-2+2\iota+\epsilon}$. Por encima se toma $\gamma=\iota$ en (1) y se suma
$$
 C_{\epsilon,\iota}\ell^{-5/2+\epsilon}
          \sum_{h\le2l}h^{2/3}\le C'_{\epsilon,\iota}\ell^{-5/2+\epsilon}l^{5/3}.
$$
Esto prueba (2) incluso para la suma de los módulos en esperanza. No se ha trasladado la mejora a un máximo sobre $S$ dependiente de los datos.
