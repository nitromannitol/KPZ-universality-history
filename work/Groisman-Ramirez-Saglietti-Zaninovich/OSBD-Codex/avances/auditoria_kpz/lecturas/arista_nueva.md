# Segunda lectura de los testigos a varias escalas y las aristas estrictas

**Fallo.** Verifiqué la transferencia de N053, líneas 100–107, y las conclusiones (Aristas) y (Contacto) de N054, líneas 3–186, concediendo los enunciados previos indicados abajo. No encontré una brecha en la implicación. En N054, línea 124, basta una inclusión. La detallo para que la prueba también sea válida con la definición de camino que obliga a cobrar las permanencias. Hice el cálculo sin consultar otros dictámenes.

La ley es la estacionaria ordinaria de gradientes **enteros** construidos con el pasado. El sesgo de consulta es la medida integrada de N053, líneas 7–17. Se fija una pendiente $r$ en un compacto interior, $j=v(r)$ y $c=v'(r)$, con constantes uniformes en ese compacto. Los destinos son dos puntos deterministas, en cualquier orden de filas y épocas. Las cotas son uniformes en ellos y en $N$, sin tomar un supremo aleatorio sobre destinos. No usé (CU), control difusivo sin pérdida ni identificación browniana.

## Versiones y dependencia de los cálculos

Archivos en `avances/auditoria_kpz/prueba/`. Fecha local 2026-12-14, zona UTC−03. Las huellas SHA-256 corresponden al texto numerado desde uno, incluidas las líneas en blanco.

| Versión y archivo | Hora local | SHA-256 |
|---|---|---|
| N053 [14_testigos.md](../prueba/14_testigos.md) | 19:27:32 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N054 [15_aristas.md](../prueba/15_aristas.md) | 19:27:32 | `6c15b6af4a1193a4f81ff60535dbdd461f7d76f559ab9a078b703f0af5ba24cc` |
| N048 [13_bandas.md](../prueba/13_bandas.md) | 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |

Concedí (Palabras), (Caminos), (Afín) e (Inserción) de N017, líneas 7–22, 93–99 y 111–119, la realización de N019, líneas 10–28, (Puntual) de N025, (Velocidad) de N030, (Encaje), (Local) y (Testigo) de N031, líneas 46–65 y 93–98, (Datos-arista) y la cola de $K_i$ de N036, líneas 19–33 y 98, (Lista) de N039, líneas 100–106, y (Separación) de N042, líneas 80–86. De N048 uso las líneas 3–53, en especial las cotas ordinarias de $V_y,W_y$ y (Delgada). De N053 concedí (Consulta) y (Sitio), líneas 19–30. Para las elecciones por el futuro reconstruí el uso de (Intervalo), líneas 68–97.

## La prueba de transferencia con parámetros elegidos por el futuro

En N053, líneas 100–107, el peligro es que $A$ sólo controla una **integral**. No se puede pasar de una cota integrada para cada duración fija a la misma cota con duración elegida por el futuro sin un argumento adicional. Funciona el horizonte común de la línea 107. Para verlo, sean $q=\log h$, $M=\exp(q^C)$ y $\alpha=3/2$. Se conserva el mismo par $J_i,b_{i,k}$ y se amplía el déficit hasta $M$. Se enumeran todas las consultas rellenando los huecos con sucesos vacíos. Incluso tras pedir los cortes enteros y todas las filas de comparación en cada uno, quedan a lo sumo $M^{O(1)}$ pruebas por índice de encaje.

Cada duración consultada $v$ satisface $\frac12 q^{1/C}\le \log v\le q^C$ a $h$ grande. Esto incluye $v=s$ real y los enteros de $[\sqrt s,s]$. Para el perfil anterior se usan $\delta=v^{-4}$ y $T(v)=P(\delta)$ de N031. Si $n\le C_1 v$, entonces $n\le\delta T/10$. El primer encaje contiene la diferencia estacionaria entre las dos diferencias de recta. El segundo, centrado en $c+2\delta$ o $c-2\delta$, acota la recta superior por arriba y la inferior por abajo mediante los respectivos equilibrios. En efecto el precio inferior para $c+2\delta$ es $R(c+\delta)$ y el superior para $c-2\delta$ es $R(c-\delta)$. El cambio de centro es $O(v\delta^{1/3})$ por N042. Sólo se usa (Lista) para estimar la probabilidad ordinaria del suceso de rectas, que depende de los relojes de duración $T(v)$. Las excepciones del primer encaje son sucesos de relojes por (Local). Los nulos de las inclusiones deterministas siguen siendo nulos al fijar el futuro, por independencia, medibilidad y Tonelli.

Se aplica (Consulta) con horizontes deterministas $2M$, $2M+T(M)$ y $2M+T_{m+1}(M)$. El pasado anterior a cada uno queda fuera del suceso de relojes correspondiente incluso después de fijar el futuro. Incluyendo $w(M)$ y la unión, el logaritmo del factor de pérdida es $O(q^{2BC})$ en las primeras dos clases. La raíz de la probabilidad ordinaria aporta a lo sumo $\exp(-d q^{b_1/C})$, donde se elige $b_1$ para superar tanto $2BC$ como el exponente de error pedido en la escala $h$. En la última clase el logaritmo de la cota, aparte de $A$, es a lo sumo
$$
 C'\alpha^{(m+1)B}q^{2BC}-d\exp(d'\alpha^m q^{2/C}).
$$
El término negativo domina uniformemente en $m\ge0$ y la suma conserva el ahorro a cualquier potencia fija de $q$. No se toma el supremo de $A$ condicionado a la elección.

Con los errores de perfil $\sqrt v(\log s)^{C_2}=o(v^{2/3})$ se repite la localización de N048, líneas 30–38. En el corte inicial y a distancia $\le 2R_s+2$, el error de perfil es $O(\sqrt s L_s^{-4}(\log s)^{C_2})=o(a_s)$. La cota de relojes $V_y=js+O(a_s)>0$ permite comparar en ambos sentidos. En particular $V_y-a_s\le X_y+js\le W_y+a_s$ y todo óptimo ordinario tiene premio afín entre $V_y-2a_s$ y $W_y$. Por tanto la tolerancia $\sqrt s/L_s^2$ tiene margen para la suma de la segunda línea de (Ahorro). Los parámetros pueden depender del futuro de $u$, pero no del ganador en la losa. En N054 se cubren sus posibles filas por listas previas.

## Cruces y niveles con tiempos distintos

En N054, líneas 3–39, $J_i,b_{i,k}$ sólo leen el futuro, aunque las expresiones $F,G$ con la altura de entrada sí leen el pasado. La masa a horizonte fijo es finita pues $\sum_i\mathbf1_{J_i}$ está acotada por uno más el alcance hacia $F$. Al prolongar un origen de clase $F$ por un óptimo hacia $F$, el premio $P$ se descompone con igualdad y $Q$ con una cota inferior dada por el mismo prefijo. De ahí se conserva $Q\le P+l$. El argumento con igualdad para $Q$ conserva $Q>P+l$. Ambos máximos son crecientes en sentido amplio.

Si $F$ es anterior, para $k'<k$ con acceso a $x$ y $y\le x$ accesible desde $k$, el intercambio da
$$
 H(k',y)-H(k',x)\ge H(k,y)-H(k,x).
$$
Da además el acceso que falta a la izquierda. Para $y\ge x$ se invierte la comparación al propagar hacia la derecha. Así la unión de las pruebas estrictas por $y$ elimina un segmento inicial y uno final del intervalo con acceso a $x$. La clase $F$ restante es un intervalo, posiblemente vacío. Si $G$ es anterior se intercambian los roles con nivel $-l-1$ por integralidad. La clase $G$ es entonces un intervalo. En ambos casos cabe a lo sumo una transición adyacente de $F$ a $G$, incluso si hay orígenes con un solo acceso. Esta demostración incluye épocas iguales al tomar el tramo posterior de duración cero.

En las líneas 135–147 el intervalo permitido es $[\alpha,\beta)$ con $\alpha=Q_i-P_i$, $\beta=Q_{i+1}-P_{i+1}$, permitiendo extremos infinitos. Para $b_*=Q_{i+1}-P_i$,
$$
 \alpha-b_*=Q_i-Q_{i+1}\le Z,\qquad b_*-\beta=P_{i+1}-P_i\le Z .
$$
El extremo abierto cuesta una unidad. Los residuos terminales respecto de $Y+P_i,Y+Q_{i+1}$ pertenecen a $[0,Z],[-h,Z]$, respectivamente. Resulta $|l-(G-F)|\le 2Z+h+1$. En el exterior ambos puntajes corregidos son $\le Y-3h$, inferiores a los de los competidores de sus clases. En el interior el límite superior $Z$ sobre los precios da altura ordinaria $\ge Y-h-Z$ para todo ganador. No se precisa monotonía de $Q-P$.

## Las dos variaciones de tasa y la elección de la lista

En las líneas 43–74, $\log P,\log Z=O(q^4)$, $\log L=O(q^{16})$, $\log S=O(q^{64})$. Son admisibles en N053. Para la primera variación $\lambda=12h/P$, la banda tiene volumen $V\le CP R_P$. La media del logaritmo de densidad bajo la ley aumentada es $V[(1+\lambda)\log(1+\lambda)-\lambda]=O(h^2/L_P^8)$. La probabilidad de exceder $\log 2$ es a lo sumo
$$
 C\exp\{-d\min(L_P^8/h^2,P/h)\}.
$$
La prueba sólo usa relojes y auxiliares y admite (Consulta) con el déficit **original**. El óptimo previo ya fijado gana una Poisson de media $12h$ en la banda. La propagación hasta fuera de $W$ requeriría recorrer más de $8P$ filas en tiempo $P$ bajo dominación por tasa dos. En el interior, (Palabras) con duración $2P$ y umbral $40P$ deja todos los orígenes posibles dentro del radio $50P$. Las diferencias iniciales y finales ordinarias son $O(P^2)$ por (Sitio) y unión. Esto da las tres cotas interiores de $E$ en la nueva muestra. Fuera, el aumento de al menos $6h$ compensa el déficit $z\le h$. Se quitan las condiciones sobre la muestra original antes de usar la densidad acotada en la nueva.

En las líneas 76–85 se fija el perfil a $u-S$ con ancla anterior a $-N-S$ y el futuro posterior a $u$. Si se selecciona una lista $\pi$ con tiempos ordenados, decisiones y filas, su valor $Y_\pi$ es fijo. Los certificados que omiten permanencias hacen que toda opción previa sobreviva al agregar puntos. Un certificado óptimo necesariamente cobra todas sus permanencias. La elección de $\pi$ equivale a excluir cualquier opción de mayor valor o igual valor y mejor prioridad. Tras sustituir $Y$ por $Y_\pi$ las demás condiciones sólo acotan alturas por arriba. Así $E_\pi$ es decreciente en el fondo. La fórmula múltiple de Mecke integra las listas en orden temporal estricto, sin factorial extra, incluyendo el término vacío. En cada ambiente queda exactamente una contribución por ganador seleccionado. No se condiciona el fondo a la regularidad de sus conteos para usar asociación.

Para la regularidad se aplica (Ahorro) de duración $S$ y luego de duración $L$ a todas las filas finales posibles de cada tramo. La coordenada lateral del tramo difiere de la global por una constante. Su rango es $\le2R_L+2$, luego toca un número acotado de cajas aun contando bordes. La anchura por instante retirada es $O(R_L)$.

En las líneas 87–113, para $\pi$ fija el testigo lejano elegido antes del cambio gana una Poisson de media al menos $10Z$. Si gana más de $3Z$ destruye $E_\pi$. La monotonía descarta que la adición cree $E_\pi$ cuando faltaba. Para la cota en el otro sentido, en $\mathcal R_\pi$ el conteo del fondo coincide con el total. Al restar de $\mathcal B$ las cajas retiradas, los desvíos simultáneos del ambiente ordinario dan
$$
 |\log \mathcal D_\pi|
 \le C Z^2 L_S^{-8}+C Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4})=o(1)
$$
para la densidad de esa variación. Aquí $\log L_L\asymp(\log Z)^2$, que domina $\log Z+B_2\log\log S$ para cada $B_2$ fijo. Se elige $B_2$ antes de aumentar el umbral de $h$ y suficientemente grande para absorber las pérdidas de (Consulta). Los conteos se piden para todas las cajas deterministas en el ambiente total. Al integrar Mecke se descuentan una sola vez los fallos sobre $E\subset\{D_i\le Z\}$. Esta ubicación de la prueba evita un factor igual al número de listas posibles.

## Asociación y contactos entre trayectorias

En las líneas 115–131 conviene definir $\widetilde Q_\pi$ por la existencia en el fondo solo de la trayectoria de la mitad indicada, con las tres cotas geométricas y de premio. Todo camino que no cobra marcas de $\pi$ sigue siendo válido al retirarlas, luego $Q'_\pi\subseteq\widetilde Q_\pi$. Si se usan certificados con cobros omitibles se puede trabajar directamente con $\widetilde Q_\pi$. Con la convención de N017, línea 7, una permanencia sobre una marca reinsertada obligaría a cobrarla. La inclusión en el sentido utilizado evita necesitar la recíproca de la línea 124.

La región y las filas terminales son deterministas dada $\pi$. Para $\pi$ regular hay $O(R_L)\le L_a$ filas por instante y $O(a)$ destinos. Por (Delgada) la probabilidad de $\widetilde Q_\pi$ es pequeña a escala $a$, uniformemente en tales listas. Es creciente en el fondo, de modo que
$$
 \mathbb P(E_\pi\cap Q'_\pi)
 \le \mathbb P(E_\pi\cap\widetilde Q_\pi)
 \le \mathbb P(E_\pi)\mathbb P(\widetilde Q_\pi).
$$
La segunda desigualdad se obtiene proyectando en conteos de particiones finitas de recintos crecientes. La adición de puntos uniformes acopla los conteos por inclusión y la convergencia de martingalas recupera ambos indicadores. Mecke reintegra el primer factor y $\mu(E)\le A w(Z)$ absorbe la pérdida. Las listas irregulares se pagan directamente en la ley original.

En las líneas 150–158, si ambos máximos son constantes, sus continuaciones $\pi_F,\pi_G$ desde $u-S$ realizan la altura ordinaria en todos los cortes de la losa. Una mejora en cualquier corte conservaría la clase y mejoraría el máximo. Lo mismo vale para $\chi$ por optimalidad hacia $i$. Así los empalmes preservan el valor acumulado con el ancla común. Si se puede pasar de $\pi_F$ a $\pi_G$ por $\chi$, el origen de la primera permite obtener $M_l^G$, dando $M_l^G\le M_l^F+l$. En el otro orden el origen de la segunda permite obtener $M_l^F$ y su clase estricta da $M_l^G>M_l^F+l$. Si ambos caminos encontrasen a $\chi$ en ambas mitades, eligiendo el primer encuentro en la primera y el segundo en la segunda se lograrían los dos órdenes. Basta distinguir los cortes antes y después de cada marca. Las épocas terminales nunca se reordenan, ya que todos los empalmes ocurren antes de las dos.

Por tanto alguna mitad de uno de los dos caminos carece de encuentros con $\chi$. En particular no cobra allí marcas de su lista, pues compartir una marca implica compartir la fila posterior. El camino completo es óptimo hacia su fila en $u$, dentro del radio $W$, con altura $\ge Y-2Z$. Está en $\mathcal B$ salvo las excepciones ya pagadas. Al faltar $Q_\chi$, en la mitad disjunta pasa en $\mathcal U_\chi$ más de $a-S/4=a/2$. Su premio entra en la prueba de la mitad por (Ahorro) pedido sobre todas las filas posibles. Se obtiene precisamente el testigo pagado por asociación.

## Conteo, absorción y exponencial

En las líneas 160–169 se cuenta en una sola realización. Hay a lo sumo $10Z+1$ niveles alrededor del **mismo** $G-F$. Para cada nivel el cruce da una sola arista posible por corte. Cada máximo tiene a lo sumo $2Z+1$ aumentos cuyo valor posterior entra en su ventana terminal, incluso si aparece desde $-\infty$. El último aumento de la losa pertenece a esa ventana. Un aumento cubre tiempos de medida a lo sumo $S$. Los conos a horizonte finito aseguran que se trabaja con funciones escalonadas de saltos finitos en número. Así se paga $O(SZ^2)$ y un error $\le C'A/h$ con $C'$ independiente de $r_0$. Se fija $r_0$ grande después de elegir los exponentes de las pruebas. Entonces $\sup_z SZ^2/w(z)<\infty$ porque $64<100$, y $A$ finito a horizonte fijo se absorbe con coeficiente $\le1/2$. La cota resultante ya no depende del horizonte.

Por último, en las líneas 171–186, $X_F>0$ fuerza $H_F=b_i'+P_i>F$ en la notación de N036. En consecuencia $d_F=(1+P_{i+1}-P_i)^+$. Por $d_G>d_F$ se tiene $1+b_i'+Q_{i+1}>H_G\ge G$ y $H_G\ge b_i'+Q_i$. Resulta $J_i$ por comparación de las partes positivas, directamente si falta acceso cruzado. La integralidad permite quitar la unidad en la cota de $G$ y obtener $D_i\le f_i$. Si $m_i+K_i=l>8$, uno de $|\eta_i|,|\eta_{i+1}|,K_i$ es al menos $l/4$. (Sitio) a antigüedad cero y (Consulta) en una unidad con N036, línea 98, dan costo $\le Cw(l)e^{-d'l}$, usando por ejemplo $x=l/4-1$ para las desigualdades estrictas. La serie con peso $e^{dl}$ converge para $0<d<d'$ porque $(\log(2+l))^{100}=o(l)$. Se retira $N$ por monotonía. Esto verifica el contacto exponencial sin asumir una ley del perfil condicionada al casi empate.
