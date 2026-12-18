# Revisión independiente de [05, §§1–6] · Conteo interior

**13 de diciembre de 2026. Dictamen favorable para (N) con los insumos indicados abajo.** Revisé la ley inversa, la energía, el recuento en fibras, la geometría de las barreras y el cierre de las potencias. Encontré una omisión de índice en la primera versión de (10), ya corregida en [05, §4]. No encontré otra implicación inválida. Para la cota por fila y (3) doy una prueba que prescinde de [01]. También se puede deducir directamente de [M, Lema 14.13] la versión de (Dur) que se usa aquí.

La ley es la de los relojes independientes de Poisson de tasa uno en una caja determinista de $M$ filas y longitud $V=M\lambda$, con $\lambda/\ell$ en un compacto positivo. Escribo $D=\sqrt\lambda$, $q=M/\lambda$, $p=(1+D)^{-2}$ y $\Lambda=\log(2+MV)$. Las constantes $K$ admiten potencias fijas de $\Lambda$. El control de (N) es en primera media, bilateral, uniforme en los parámetros deterministas. El paso a [02, (I)] requiere además [04, (CI)] y [03, (13)]. No se obtiene con esta revisión un control simultáneo de cajas escogidas a partir de los relojes.

## 1. Corte, trayectoria y ley inversa

Al insertar la marca de fila $r$ entre un pasado $A$ y un futuro $C$, el óptimo que la recoge vale $A_r+1+C_r$. Para $i\le r$ el futuro inmediatamente anterior vale $\max(C_i,1+C_r)$, para $i>r$ sigue valiendo $C_i$. Sea $m$ el mínimo maximizador posterior, todavía sin codificar el cero.

* Si $m=r$, la marca se recoge y el primer índice anterior capaz de usarla es el inicio de la meseta de $A_r$. Un índice más a la izquierda que ya daba el máximo sin la marca contradiría la minimalidad posterior. Cuando $A_r=0$ el código anterior es cero.
* Si $m>r$, la candidatura de $r$ es estrictamente inferior. Si $m<r$, un nuevo empate anterior a $m$ usando la marca requeriría $A_i=A_r$ para algún $i<m$. Por monotonía, $A_i=A_m$ y $C_i\ge C_m$, contradicción. En ambas situaciones la altura de $m$ queda igual, pues cualquier índice aumentado a la derecha de $r$ es dominado por $r$.
* En cualquier corte, si el menor maximizador tiene altura pasada nula, el índice geométrico es $1$. El código cero se puede leer como esa fila hasta la primera marca. En cada columna las elecciones adyacentes son compatibles y la diferencia de las alturas pasadas a lo largo de ellas es uno si se recoge la marca y cero en otro caso. Por telescopía resultan $L$ marcas y el mínimo simultáneo de los itinerarios óptimos.

Toda la trayectoria posterior a un corte fijo se determina por el perfil en el corte y la palabra futura. Dado el perfil, la palabra pasada es independiente de la futura. En sentido inverso la regla recién comprobada reconstruye las etiquetas a partir del estado presente y la palabra pasada. Esto prueba Markov también para la filtración que distingue canales. No hace falta que la etiqueta sea medible en el pasado físico.

En (1) los tramos de $n_0$ filas omitidas podrían cerrarse a duración cero, en contradicción con (Dur). Esto incluye los dos extremos. Cada uno de los dos bordes de $J$ puede cortar un solo salto positivo. Los saltos nulos no cambian de lado. Así, las sumas de $(B-1)_+$ y $B$ tienen errores $O(n_0)$ y el conteo por predecesor difiere del conteo por llegada a lo sumo en dos marcas. En los cortes de $J$ el óptimo restringido es libre por sustitución. El encierro entre extremos enteros en [M, Lema 14.13] es válido simultáneamente para duraciones comparables a $V$, con derivada de la forma acotada. Después de multiplicar por $p^2$ el error temporal cuesta $KqM^{-1/3}$. El signo de (1) se sigue de $-2p+p^2(1+\lambda+2D)=-p$.

### Comprobación alternativa de la duración

Para los usos en [05] basta déficit $\le1$ y $h\ge\Lambda^{12}$. Se puede evitar la estimación de celdas de [34, prueba de (Dur)]. Escribo $a$ para una duración, $r$ para el número de filas y $\theta\asymp\ell$ para la pendiente de la caja que contiene el tramo. Sea
$$
 T_\theta(a,r)=(1+\theta^{-1/2})a+\sqrt\theta\,r,\qquad
 d=\sqrt a-\sqrt{\theta r}.
$$
Simultáneamente con excepción de potencia arbitraria, si $r\ge m_0$ de [M, Lema 14.13] se tiene
$$
 L(a,r)\le T_\theta(a,r)+C_A\Lambda^2\sqrt\theta\,r^{1/3}
                    -\frac{d^2}{2\sqrt\theta}.
$$
En efecto, para $a\ge r$ se encierra exteriormente entre enteros y se aplica la cola a una familia polinómica. La forma vale $T_\theta-d^2/\sqrt\theta$ y el error es $O_A(1+\Lambda\sqrt a\,r^{-1/6})$. Se escribe $\sqrt a=\sqrt{\theta r}+d$ y se absorbe el término en $|d|$ con la mitad del cuadrado. Para $a<r$ basta encerrar en una duración entre $r$ y $r+2$, con cota $O_A(r+\Lambda r^{1/3})$, menor que $\sqrt\theta\,r/2$ para $\ell$ grande. Para $1\le r<m_0$ basta la misma cota superior sin cuadrado. En cada fila el exceso de marcas sobre la longitud $u$ de cualquier intervalo es $\le C_A(\sqrt{u\Lambda}+\Lambda)$ por Chernoff y redondeo. Se resta $u/\sqrt\theta$ y se suma sobre los tramos de la partición. Todas las cotas sirven para cualquier $\theta$ en el compacto ampliado.

Si $h\le H\le 2h$, en la caja de $H$ filas de pendiente $\theta$ la cola inferior simultánea con redondeo interior da pérdida $\le C_A\Lambda\sqrt\theta H^{1/3}$ frente a la tangente. Aplicando la cota superior al subtramo de $h$ y sus dos complementos, aditividad y déficit $\le1$ dan $|d|\le C_A\Lambda\sqrt\theta\,h^{1/6}$. Luego $|a-\theta h|\le C'_A\Lambda\theta h^{2/3}$. En tamaños mayores se encajan tramos de longitudes que se duplican, truncando el último. Cada restricción conserva déficit $\le1$ por sustitución. Los errores relativos suman $O_A(\Lambda h^{-1/3})=o(1)$, manteniendo todas las pendientes en el compacto ampliado. Este argumento controla cortes reales incluso si se eligen después de ver la caja.

## 2. Compensadores, energía y pivotes

Para precisar la localización de (2), hacia atrás $A_M$ sólo puede decrecer. Al fijar su valor inicial hay un conjunto finito de estados accesibles. Cada marca cambia el perfil y el número de marcas de un prefijo está acotado por $\sum_i A_i\le M A_M$, pues el libre hasta $i$ domina la cuenta de la fila $i$. Las masas de estados factibles son positivas y continuas en todo el intervalo abierto por la expansión en palabras de Poisson. Una pareja de palabras posible en un instante interior sigue teniendo probabilidad positiva en cualquiera de ellos. Mecke da las conductancias, cuyo cociente por la masa del estado inicial inverso da las tasas.

En un intervalo interior la isometría se puede aplicar primero dado el estado inicial y luego promediar. El compensador $\Gamma$ del total de marcas recogidas tiene $\mathbb E\Gamma^2\le 2\mathbb E(L^2+L)$ por localización, isometría del conteo compensado y paso al límite. Las densidades proyectadas de pesos acotados sobre el pivote están dominadas por la tasa de marcas recogidas multiplicada por una constante de la caja, pues cada pivote es un salto real $B=0$. Esto permite retirar los extremos del intervalo por convergencia en $L^2$. Con $I$ el segundo momento del integral y $u$ la media restante,
$$
 2\int\mathcal E_z(u_z)\,dz\le I
 =2\int\langle b_z,u_z\rangle_{\mu_z}\,dz
 \le 2\Big(\int\|b_z\|_{-1,z}^2\,dz\Big)^{1/2}
        \Big(\int\mathcal E_z(u_z)\,dz\Big)^{1/2}.
$$
Se obtiene exactamente la constante de (2). La reversibilidad sólo entra en la dinámica auxiliar de las fibras.

Para que $h$ sea el predecesor al insertar en $h+b$, se requiere la meseta pasada. Con $b>0$ una caída futura de al menos uno haría que $h$ ganara o empatara por la izquierda. En las dos mesetas el único cambio de la comparación de máximos entre ambas inserciones afecta a $[h,h+b)$, que con la segunda inserción queda estrictamente bajo el máximo candidato. Esto verifica el pivote y $w_b\le w_0$. Para mover el test, los dos extremos posteriores se unen por el mismo estado anterior $(y,h)$. El canal y el extremo anterior determinan la familia y el desplazamiento. La única reutilización dentro de la familia cuesta $\sum_{b\ge1}w_b/w_0\le n_0$. Así (3) implica el costo de (4). Doy abajo la comprobación de (3) sin la estimación por fila previa.
## 3. RSK y comparación de energía

En los dos alfabetos independientes del corte, RSK restringido a las primeras $i$ letras da los niveles de Gelfand–Tsetlin. El peso de un patrón dada la forma terminal es constante, porque la longitud ya está fijada y la multiplicidad de tableaux de registro sólo depende de la forma. Hay que incluir siempre $h$ en el exterior. Las cotas inferiores de la primera parte en el nivel $i$ son las segundas partes del nivel $i+1$. Esto da los dos índices de (5) al invertir el futuro. El pivote equivale a las restricciones exteriores más $U_j\le V_j+1$. En la porción elevada tras la inserción $U_j=0$ y la restricción más fuerte ya se satisface. De ahí resulta uniformidad en la fibra y $\mathcal O_{2n}\subset\mathcal O_n$ para la misma medida de pivotes. La condición $X\le Y'+1$ pertenece al soporte de esa medida y debe desaparecer al volver a la ley ordinaria.

### Torres con paredes y extremos desfasados

Intenté romper (7) en los extremos de los recorridos y en intentos dobles bloqueados por una pared. En $x=j-2$ el tramo vertical inferior termina en $U_j$ y el superior empieza en $V_j+2$. El orden estricto equivale a (5). Las diagonales del inferior van de $-1$ a $n-2+X$ y las del superior de $0$ a $n-1+Y'$. La última desigualdad de los extremos garantiza que el superior termina en la misma diagonal o más tarde. En la diagonal $0$ el inferior tiene altura girada $0$ o $2$ y el superior $4$. El orden entre caminos de extremos iguales equivale al de todas las alturas de pasos horizontales, pues retrasar esos pasos disminuye su número acumulado en cada diagonal. El menor recorrido con el piso individual y el mayor con el techo individual dan las paredes fijas, independientemente de la otra curva.

Si el valle inferior queda bloqueado por separación dos y el superior tiene ambos vecinos, éstos han de estar una unidad más altos que el superior por la separación. El superior es valle y el movimiento conjunto tiene inverso iniciando la bajada en el superior. El caso reflejado es igual. Cuando el otro sitio es extremo, el bloqueo es fijo. Para el acoplamiento, la única posible pérdida del orden en una subida ocurre en un sitio de igualdad entre configuraciones, por paridad. Allí un valle en la menor fuerza el mismo valle en la mayor. Si la igualdad ocurre en el sitio llevado, la separación y el orden fuerzan igualdad también en el iniciador. Se mueve entonces la misma pareja con la misma moneda. Si sólo coincide el iniciador, arriba puede quedar libre y moverse con probabilidad uno. La bajada se comprueba invirtiendo el orden.

Un intento doble permitido tiene deriva de la suma igual a la del intento simple original, $4/2=2$. La supresión de una subida en la configuración menor por pared superior o extremo del sitio llevado obliga a igualdad de ambos sitios entre configuraciones y suprime también el intento en la mayor. La misma afirmación para el descenso se lee al revés. La diferencia de derivas de las sumas queda acotada por el laplaciano de la diferencia, prolongando ésta por cero, ya que los laplacianos omitidos en extremos fijos son no negativos. Para $l$ diagonales el decaimiento ponderado por el seno tiene tasa $2(1-\cos(\pi/(l+1)))$. La constante de comparación del seno con la probabilidad de desacuerdo puede depender de la fibra porque se toma tiempo infinito para deducir la brecha. El acoplamiento de extremos fuerza irreducibilidad con medida reversible uniforme de soporte pleno. Un doble se descompone moviendo primero la curva libre. Fijados el giro simple, su posición primera o segunda y el sentido, la otra modificación se reconstruye en la misma diagonal. La congestión es universal. Esto valida (7) con paredes arbitrarias factibles.

### Proyección de (7) a (6)

Con $X=0$ el perfil pasado es fijo en la fibra. Con $X>0$ la inserción $T_h$ conserva entrelazamiento, forma terminal y masa del patrón. Dado el primer incremento positivo posterior $j_0\le n$, se invierte restando uno en las primeras partes de $h,\ldots,h+j_0-1$. Al subir $U_i$ en uno, si $U_i=0$ ambas imágenes coinciden. Si $U_i>0$, la desigualdad $U_{i+1}>U_i$ hace que el canal $h+i$ sobre la imagen menor se detenga inmediatamente en la fila siguiente. El estado marcado superior tiene etiqueta $h$ por el pivote y deshacer el reloj la conserva. El canal y la etiqueta fijan $i,h$. Al sumar patrones preimagen queda sólo la multiplicidad $\le n$ de $j_0$, incluso si cambian las partes inferiores y la palabra futura. Sumarlas en la imagen recupera la conductancia por Mecke. Así la suma integrada de cuadrados de diferencias del test es $\le Cn\mathcal E_z(f)$. El diámetro cuadrado de (7) va en el factor del peso al aplicar Cauchy–Schwarz a las covarianzas condicionales. No aparece un segundo factor $n$.

## 4. Pendientes y excepciones

La pérdida del pivote en el corte ordinario es a lo sumo uno. Se puede empalmar en la fila $h$ y el instante $z$ queda entre los cruces de $h-1$ y $h$, localizados por (Dur). En cada punto fijo del corredor vale la comparación estacionaria de (10). Añadiendo una fila fuente $0$, el balance de [M, Lema 5.2] da $i$ huecos geométricos independientes a tiempo $z$, de media $1/\delta$. No se necesita independencia con el conteo de la fuente. Con $e=C\sqrt\Lambda\,i^{-1/4}$ la ventaja terminal es $C^2\Lambda\sqrt z/(1\pm e)$. Para el signo más, la tangente de $2\sqrt{z(i-j+1)}$ y el costo inicial $j/\delta_+$ dejan exceso a lo sumo $\sqrt{z/i}$. Para el signo menos se usa la tangente en $u=0$ de $2\sqrt{(z-u)i}$. Los errores de [M, Lema 5.4] admiten cualquier potencia al aumentar constantes en su prueba por Chernoff. Las colas inferiores de sumas geométricas se obtienen por la misma función generadora de [M, Lema 5.1] con parámetro negativo. Se fijan primero las constantes de colas, después $C$, usando $e<1/2$ para $\ell$ grande.

El sistema menos, aun calibrado para $i=h$, se corre hasta la fila $h+j$. Los cruces entre el óptimo desde la fuente y el libre a $h$, y entre el óptimo desde el eje inicial y el libre a $h+j$, dan por intercambio
$$
 S^+_{h+j}-S^+_h\le U_j\le S^-_{h+j}-S^-_h .
$$
Los costos de cambiar las medias a $D$ en (10) quedan absorbidos para $n\le M^{1/3}$, incluso cuando $n>D$. La probabilidad es ordinaria a corte fijo. Los corredores y las uniones son polinómicos. La herencia de los tubos usa sólo este control y $a_{2n}-a_n=(\sqrt2-1)\sqrt{n\Lambda}$, comparable con $a_n$ desde $n_0$.

**Índice corregido.** Para un fallo de $\alpha_j$ el nivel de la brecha es $i=h+j+1$ y
$$
 A_h+C_h-(A_i+C_{i+1})=V_{j+2}-U_{j+1}.
$$
Para un fallo de $\beta_j$ el nivel es $i=h+j-1$ y
$$
 A_h+C_h-(A_{i-1}+C_i)=V_{j-1}-U_{j-2}.
$$
Con $j=1$ se necesita $U_{-1}$, ausente en la primera versión de (10). Sin ese control no se justificaba el segundo techo para $\beta_1$. La versión revisada incluye la comparación entre $h-1,h$. En ambos casos el desfase determinista de una pendiente $D$ se absorbe en $H=KD\sqrt n$.

### Potencia siete y volumen

Para el techo se retienen únicamente la brecha y la desigualdad del máximo con respecto a $Z_i(z)+H$. El pivote, la regularidad interior y los otros datos de la fibra deben descartarse antes de condicionar. Las dos caras de filas disjuntas admiten las leyes de Charlier independientes de [M, §4.1]. La brecha estricta suma uno a la diferencia de partes. El centro determinista cuesta $C(H/s_M)^3$ por [M, Prop. 5.8], con $s_M=DM^{1/3}$. Los extremos de las dos semiventanas de longitud $u=c_\alpha s_M^2$ tienen incrementos en la orientación creciente $(1+1/D)u+O(Ks_M)$ por Taylor y [R, (MF1)] para las primeras dos líneas. Aquí $H/s_M\le K M^{-1/6}$.

Condicionando en las puntas y pisos, la transformada de Doob deja puentes ordenados con esos pisos, independientes entre mitades. La asociación de los puentes con orden del par se obtiene en mallas por TP$_2$ del núcleo de Poisson y cierre del orden por mínimo y máximo. Pasar a malla densa detecta violaciones por ausencia de saltos simultáneos. El techo es decreciente en alturas físicas. Quitar los pisos da una cota superior, conservando el orden del par. En el tiempo creciente de la cara de la brecha se refleja el signo de la opuesta y se agrega una unidad al techo. Los tres diámetros de punta relevantes son $\le 2H+O(1)$ en el centro y $\le K s_M$ en cada extremo alejado. Todos los desplazamientos cruzados son comparables con $u$.

Verifiqué [R, (2)] con las notaciones de esa sección. Tras extraer factores, el cociente de los determinantes triple y doble, incluido el núcleo de la tercera partícula, es
$$
 \frac{\Delta_{23}g-\Delta_{23}f\,\Delta_{12}g/\Delta_{12}f}{g(y_3)},
 \qquad f(y)=(y)_{\underline a},\quad g(y)=(y)_{\underline{a+b}}.
$$
La razón de diferencias unitarias es $(a+b)(t-a+1)_{\underline b}/a$. Su variación y el máximo de $\nabla f$ acotan el numerador por $d(c+d)b(a+b)(y_3)_{\underline{a+b-2}}$. Da $K(H/s_M)^2$ por mitad, incluso con una brecha del par igual a uno. Las puntas buenas son exteriores. Al integrar se multiplican las dos cotas uniformes y la cúbica del centro. El volumen total de corredores es $K\lambda M^{5/3}$. Sumando $O(n)$ niveles y multiplicando por $p^2$, el resultado es $Kq n^{9/2}M^{-5/3}$, como en (9).
## 5. Fibras malas, cancelación y cierre

En (11) las partes $p^2,p W_1$ cuestan a lo sumo $K q\ell M^{-5/3}$ por (9). Para $W_2$ se quita el pivote en el corredor a $h,z$ fijos. Bajo la ley ordinaria, (10) y la repulsión cúbica a una punta en $O(n_0)$ niveles dan $\Pr(G_{n_0}^c)\le K/M$ sin restricción cruzada de los extremos. Se conservan sólo los extremos típicos y el fallo exterior del tubo al condicionar. La restricción del pasado es creciente en $U$ y reduce $\Pr(U_2=0)$ por FKG, dejando cota $Kp$. Para $V$ todos los techos superan o igualan $g=C_h-\lambda_2^{-,M-h+1}$. Condicionar además en $V_{n_0-1}\le g$ favorece $V_2=0$. Con $a=\min(g,Y')$, $m=n_0-1$, quedan $m$ posiciones ordenadas y la razón de conteos es $m(m-1)/[(a+m)(a+m-1)]$. Cuando $g\ge D$ se usa $Kp$ junto con la probabilidad exterior del fallo. Para $g<D$ se quita el fallo y se suma en bloques diádicos de $1+g$, con aporte $\le C d/(MD^3)$ por bloque de extremo $d\le 2D$. Así se obtiene en ambos casos $Kp^2/M$ por corte y fila, y al integrar $KqM^{-1/3}$. Esta estimación directa de $W_2$ es útil por separado del peso firmado.

Para (12) el intercambio de colas sobre las trayectorias sin paredes da exactamente el término sustraído. En efecto, las trayectorias con extremos permutados deben encontrarse. En la diagonal $0$ mantienen el orden inicial y al terminar la que sale de arriba en $(n-2,X)$ la otra tiene abscisa a lo sumo $n-3$, invirtiendo el orden. Las razones de binomiales dan el $H_n$ de [05]. Para $e=Y'+1-X\ge0$ se tiene $1-f_n\ge (e+2)/(X+e+1)$ y la parte derivada de $f_n$ en $n|H_n'|$ se absorbe con esta cota usando $nX/(X+n-1)^2\le1$. Por tanto $H_{n-j}/H_n=1+O(1/n)$ para $j\le3$ con totales fijos. Condicionar a los ceros iniciales elimina $j$ pasos en ambos conteos. El producto de las razones restantes vale $v^j(1+O(1/n))$.

La representación binomial es la mezcla multinomial por las $n$ separaciones uniformes de Dirichlet, que da masa constante a cada composición débil de $X$. Los errores de la estadística de orden y del binomial condicional tienen escalas $O(D\sqrt{n\Lambda})$ y $O(\sqrt{nD\Lambda})$ respectivamente. Dividir por $H_n\ge 1/n$ y unir en $j$ preserva cualquier potencia con $K_2$ grande. La cancelación es $(v-p)^2+O(K(p^2/n+p^3))$, acotada por $Kp^2/n$ porque $np$ es acotado.

### Cierre de (3) y estimación por fila sin [01]

Las partes de (11) y (12) sobre $W_2$ se probaron sin utilizar (3), (6) ni el traslado en energía. Por la identidad de pivote y Mecke,
$$
 \mathbb E\,\#\{h\in J,\ 2\le B\le n_0\}
   =\int\sum_{b=2}^{n_0}W_b\,d\nu_z\,dz
   \le n_0\int W_2\,d\nu_z\,dz .
$$
En $G_{n_0}$ esto cuesta $\le Cn_0p^2\mathbb E L\le Kq$ por [M, Cor. 5.3]. En el complemento se usa la estimación directa anterior. Como $|g_p(b)|\le C n_0$ y los desplazamientos unitarios son a lo sumo $M$, queda (3), incluido el aporte $p^4\mathbb E L$ de desplazamientos nulos.

Las estimaciones para los tubos y $W_2$ a $h$ fijo sólo requieren márgenes de proporción fija, sin condición sobre el tamaño de $J$. Para un solo $h$ de ese interior, la masa integrada de su pivote es la media de marcas recogidas en esa fila con $B=0$. Está acotada por $K\lambda$ por (Dur) en un bloque de $n_0$ filas que contiene $h$, Chernoff simultáneo para intervalos de longitud $K\lambda$ y momentos en la excepción. El aporte bueno de $W_2$ está acotado por $Kp^2\lambda$. El malo cuesta $\le (Kp^2/M)\lambda M^{2/3}$ por el corredor de una sola fila. Si la canónica omite $r$ interior, salvo fallo de (Dur) hay $h\in[r-n_0,r-1]$ y $2\le B\le n_0$ que la salta. Mecke y unión sobre estas opciones dan $\Pr(O_r)\le K/\lambda$. Este argumento vale para omisión por la canónica en el interior de proporción fija. La evitabilidad por otros testigos y los márgenes menores de [01] quedan fuera de su alcance.

### Suma y consecuencia para [02]

Se puede proyectar $W$ sobre el exterior y la curva pasada porque allí se conoce el test trasladado. Para $pW_1$ Jensen da segundo momento $O(p^3)$. La proyección de $W_2$ tiene media $O(p^2)$ y supremo $Kp$, pues suprimir la restricción creciente $V_j\ge U_j-1$ favorece los dos ceros y el techo propio en $G_{n_0}$ sólo cambia la ley en un error despreciable. El costo de (6) es $K V\lambda n_0^3p^3\le Kq$.

En la telescopía el término centrado es $G_{2n}(S_n-S_{2n})$ en la fibra de $2n$. La excepción de herencia sólo está controlada en masa integrada, suficiente porque el diámetro en $G_{2n}$ queda acotado deterministamente y $|S_n|\le K$ siempre. El costo dual cuadrático es $K V\lambda n^3p^4/n^2\le K q n/\ell$. La parte $G_n(1-G_{2n})S_n$ se paga en primera media por $Kq n^{7/2}M^{-5/3}\le KqM^{-1/2}$. La otra excepción es despreciable. El término final cuesta $Kq M^{-1/3}$. Con (1)–(4) y (11) se obtiene $K(1+\sqrt q+qM^{-1/3})$. El cociente del último término por $\sqrt q$ es $M^{1/6}\lambda^{-1/2}$. Es $o(1)$ para $Y<3$, y sigue acotado para $M\le C\ell^3$ si sólo se quiere (N).

Con $\kappa_D=O(1)$ y $\kappa_D p=v(\lambda)+O(\lambda^{-2})$ de [03, (13)], la desigualdad triangular y [04, (CI)] dan [02, (I)] porque $M^{1/2}\lambda^{-3/2}=o(1)$ para $Y<8/3$ y $\sqrt q\asymp\sqrt{M/\ell}$. La entrada de [04] impide inferir aquí (I) hasta $Y=3$.

## 6. Dependencias y comprobaciones finitas

Revisé en [M, §§4.1, 5, 14.5, Lema 14.13] la ley de Charlier, el balance estacionario, la malla de Chernoff y la deducción de las colas y de la repulsión cúbica. En [M, Lemas 5.5–5.7] la marginalización TP$_2$ tras retirar el factor de la primera brecha da logconcavidad de $p_g/g^2$, la comparación con $g^2\vartheta^{g-1}$ de igual media da la cota cúbica y basta la separación a escala de borde de las dos primeras líneas para la cota inferior de la media en los rangos presentes. Para la logconcavidad de la primera altura se puede conservar todo el Vandermonde al cuadrado y marginalizar dejando libres la altura superior y la traslación en la prueba de 5.5. En [R, (MF1)] sólo se requieren dos líneas, por lo que alcanza la primera brecha, para la que la logconcavidad de la cola y el control uniforme de un cuantil a escala $s_M$ dan el decaimiento exponencial. Tomé como insumos externos a esta revisión RSK, la asociación y marginalización habituales, Mecke y en particular el límite conjunto de las dos primeras líneas citado en [M, (E4)]. No cotejé su fuente bibliográfica original. [03, (13)] y [04, (CI)] se usaron como resultados separados.

Como búsqueda de contraejemplos finitos, enumeré en memoria las 25 388 palabras de hasta siete letras en alfabetos de una a cuatro filas. En 168 526 marcas verifiqué la regla inversa y comparé la trayectoria con programación dinámica que minimiza el itinerario entre óptimos. También comprobé el pivote cuando existía predecesor positivo. Para las torres enumeré paredes individuales monótonas con $n=2,3$ y $X,Y'\le3$, y $n=4$ con $X,Y'\le2$, siempre con $X\le Y'+1$. En 561 fibras no vacías comprobé la simetría de tasas y, para 44 948 parejas estrictamente distintas y ordenadas, la monotonía por intento común y la desigualdad de derivas por diagonal. Estas comprobaciones sólo detectan errores finitos. Las cotas asintóticas se apoyan en los argumentos anteriores.
