# Revisión independiente de [301] · Factores del puente y transposición

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [301](301_factores_que_acompanan_el_puente.md), SHA-256 bd6fb1a150bd96ca1a72151b60b372832a0d40f9c45b8a0adec7617b97d5b63e. No encontré una implicación inválida. Se sostienen (1)–(10) en los rangos indicados. En particular el intervalo $[0,x_0]$ de las expansiones puede elegirse independientemente del umbral $k$. El límite en coordenada grande se afirma a $x=0$ y para el valor de la función. La primera variación sólo requiere la norma uniforme con peso.

Usé [299, §§2–4](299_excursiones_bajas_y_defectos_en_cada_cara.md), 705084350ae9db72, y [300, (6)–(7)](300_retorno_uniforme_desde_cualquier_longitud_de_cola.md), 3b962bc9fdf0ccb3, como entradas con dictámenes separados. También cotejé [297, (1)–(2)](297_puentes_entre_los_ejes_de_la_pareja.md), debf8022a71c7599, y [03, §§1–2 y §4](03_puente_todas_las_escalas.md), b8acf0e67e56bfe0. Los códigos breves son prefijos SHA-256.

## 1. Espacios y dependencia de los parámetros

Denoto por $X$ el espacio de funciones en $\mathcal S$ con norma de supremo tras dividir por $h=1+i$, y por $X_U$ el análogo en la cara $U$ con $h_A(m)=1$, $h_B(m)=1+m$. Interpreto una matriz como operador de las columnas hacia las filas. Los espacios fijos para (2) son los siguientes.

| Matrices | Dominio | Llegada |
|---|---|---|
| $G,L,(I-GL)^{-1}$ | $X$ | $X$ |
| $G_U,L_U,M_U,R_U$ | $X_U$ | $X_U$ |
| $M_U^{\rm par}, E_U,E_U^0$ | $X$ | $X_U$ |
| $G_{U\bar U}$ | $X_{\bar U}$ | $X_U$ |
| $M_U^\dagger,R_U^\dagger$ | $X_{\bar U}$ | $X_{\bar U}$ |

En las dos últimas filas los índices siguen siendo enteros no negativos. La transposición usa el peso de la cara complementaria. No es necesario que la transposición sea continua en las normas de filas. La identidad $q^{m-n}G_U(m,n)=G_{\bar U}(n,m)$ sigue de [297, (1)] por integración, y la de $L_U$ sigue de [299, (3)]. Los pesos $h_k$ dependientes de $x$ se emplean sólo para acotar potencias a parámetro fijo.

En un tramo de longitud $l$, $|m-m'|\le l$ y el cociente de pesos es a lo sumo $1+l$. Por [299, §3] las normas de los tramos bajos y hasta dos derivadas tienen cola exponencial en $l$. Para la fila $n$ de $M_U^\dagger$ se suman a lo sumo $2l+1$ entradas, de distintas filas originales, cada una acotada por la norma de su fila sin pesos. El factor $(1+x)^{n-m}$ cuesta a lo sumo $(1+x_0)^l$, y sus derivadas hasta orden dos agregan a lo sumo $C(1+l)^2$. Se elige $\log(1+x_0)$ menor que la mitad del exponente original de la cola. Esta elección es absoluta. La restricción $l\ge k$ en los tramos iniciales conserva $Ce^{-dk}$ y la de los defectos $l\ge m$ da $Ce^{-dm}$. En $E_U^0$ se obtienen ambos factores a la vez por $2l\ge k+m$. Esto también vale para los restos de Taylor en (2).

La traslación del alto a nivel cero deja el núcleo de [300, (7)] con el mismo peso $h$ y sin dependencia de $k$. Para (4), el valor en $x=0$ de [300, (6)] con nivel cero da $Ct^{-25/16}$ para la fila normalizada a $t\ge1$. Multiplicar por $(1+l)^{1/4}$ cuando $l\le10t$ deja $Ct^{-21/16}$ integrable. La parte $l>10t$ está acotada por la cola de la cuenta ordinaria de media $4t$ con costo $(1+l)^{5/4}$. Para $t\le1$ se usa ese mismo momento sin recorte. Así se controla el momento de la longitud completa, incluso cuando una trayectoria larga tiene desplazamiento nulo.

## 2. Límites en cada cara

Para $l<m/2$ la coordenada inicialmente larga sigue positiva. El cociente de pesos sobre la misma cara difiere de uno a lo sumo en $l/(1+m)$. En este rango basta mayorar ese error por $(l/(1+m))^{1/4}$. En el complemento se usa directamente el momento de longitud. Para alcanzar la cara opuesta, incluido su vértice, se requiere $l\ge m$. La cota en $m=0$ se interpreta como una constante. Estos argumentos valen para las matrices reales y, con los momentos que siguen, para las de comparación.

En $G_A$ la suma de fila es exactamente $g_0$ por [297, (2)], al liberar la última coordenada. En $G_B$ con $i$ siempre positiva se olvida $E$. Se necesita $P\ge N$ en cada prefijo, $P(t)=N(t)=c$ y $N'\le P$ en cada sufijo para terminar con $y=0$. Con esos totales de $P,N$, la igualdad $L_{N,P,N'}(t)=c$ implica $L_{N,P}(t)=c$. Descomponiendo la subsecuencia antes de su bloque de $P$ se recupera la condición en prefijos y entonces $L_{N,P}(s)=P(s)$ en todos ellos. El último bloque de $N'$ da exactamente la condición en sufijos. También vale el recíproco. Las formas sucesivas son $(c),(c,c),(c,c,w)$ con $w=N'(t)\le c$. Hay una sola cadena de inserción y $F(c,c,w)$ registros de [03, (1)]. A tasas unitarias esto da $p_t^1$ también en este modelo. El momento de orden $1/4$ de la longitud integrada, incluida la letra olvidada, es finito por [03, (5)] a tasa crítica y el mismo recorte de Poisson que en §1. Así las dos caras dan $g_0=G_1$.

En el tramo bajo de $A$ se prohíbe $N$, con $P$ hacia arriba y $E$ hacia abajo. En el de $B$ con $i$ positiva, un nacimiento $N'$ impediría completar la subida sin una $P$ etiquetada. Se prohíbe por ello $N'$, con $P$ hacia arriba y $N$ hacia abajo. Las letras omitidas son $N'$ y $E$, respectivamente. La probabilidad $p_j$ de éxito en los dos modelos a tasa crítica cumple
$$
 3p_j=p_{j-1}+p_{j+1},\qquad p_{-1}=0,\quad p_k=1.
$$
Se obtiene $p_j=T_{j+1}/T_{k+1}$, luego $s_k$ desde cero y $l_k$ desde $k-1$ con tasa de entrada uno. La letra prohibida da cola exponencial de longitud uniforme en la altura, y para la subida inicial se requieren al menos $k$ letras. Los defectos son de orden exponencial en $m$ y no cambian los límites.

Para $M_U^\dagger$ se fija el **final** $m$ de la matriz directa. En una palabra corta, la variación de la coordenada larga es $\delta=N'-P$ en $A$ o $\delta=N-E$ en $B$. La partida única es $m-\delta$, positiva y mayor que $l$ cuando $l<m/2$. El éxito en los modelos de comparación no depende de ese valor. No hay multiplicidad al sumar la columna y el cociente de pesos complementarios vuelve a costar $1+O(l/(1+m))$. A $x=0$ el factor de transposición es uno. Esto confirma $s_k$ también en esa fila de (6).

## 3. Series de vueltas y error en el límite

Para $P=GL$ o $G_UL_U$, [299, (4)] y $h\le h_k\le(1+k)^2h$ dan $\|P^n\|\le(1+k)^2\rho^n$ en la norma fija. En la cara complementaria, para $n\ge1$ se tiene
$$
 (L_{\bar U}G_{\bar U})^n=L_{\bar U}(G_{\bar U}L_{\bar U})^{n-1}G_{\bar U}.
$$
Esto garantiza la convergencia del tercer inverso de (7) y su cota polinómica. La identificación con $R_U^\dagger$ resulta entrada a entrada por positividad de las series y cancelación de las potencias intermedias de $q$. Al aplicar la identidad resolvente se obtiene primero $\|R(x)-R(0)\|\le C(1+k)^C x$ y luego el término $R(0)P^{[1]}R(0)$ con resto de orden $x^{17/16}$ en la misma escala polinómica. No se precisa que $x$ disminuya al crecer $k$.

A $x=0$ los productos normalizados conservan (3) por (4), la desigualdad de §3 de [301] para $1+m'$ y el control de la masa dirigida a la otra cara en (6). Los tres productos que se invierten tienen multiplicador $g_0l_k$, con $0\le g_0l_k\le g_0<1$ por [03, (12)]. Para el argumento con $W_J$, se tiene $|W_J(m)-W_J(m')|\le |m-m'|^{1/4}$, de modo que el conmutador de cada matriz elemental y el de cada producto tienen norma acotada sin depender de $J$. El signo en
$$
 (I-\widetilde P)W_Ju=W_Jb+(W_J\widetilde P-\widetilde P W_J)u
$$
es correcto. El vector $v$ constante en cada cara puede tomar en el vértice el valor de una cualquiera. La influencia de cambiar ese valor en una fila lejana está dentro del error de (6). Por ello $W_J b$ queda acotado uniformemente y el primer uso del inverso acota $u$ sin peso adicional. El segundo acota $W_Ju$, y el paso puntual $J\to\infty$ da (3). El resultado usa un número fijo de cotas polinómicas, independiente de cuántas vueltas se suman.

## 4. Funciones de los extremos y traslado en (10)

Los datos normalizados de $h$ y $h_U$ son uno. Por (7) los límites correspondientes de $F$ y $F_U^0$ son $r_k$. Aplicar las matrices iniciales de [299, (6)] y dividir por $h_U$ da $\psi_k=s_k r_k$ para ambas probabilidades. En $\Xi$ el orden $R_U^\dagger M_U^\dagger$ da $\psi_k v^\infty$ en peso $h_{\bar U}$. El factor $L$ en $\Psi$ da $l_k r_k=\alpha_k$. Suprimir el vértice sólo cambia una coordenada y conserva las cotas. El factor exponencial en $k$ de los tramos iniciales absorbe todas las pérdidas polinómicas de los inversos, reduciendo el exponente una cantidad absoluta. En $k=0$ sólo se usan las dos probabilidades constantes.

En [299, (6)] se multiplica la fila $m$ por $q^m h_{\bar U}(m)v(m)$, pues $h_U(m)h_{\bar U}(m)=m+1$. Trasladar $M_U R_U$ da $\Xi$ y trasladar además $G_U$ en la parte del defecto da $G_{\bar U}\Xi$. En la parte cruzada, $\Psi(0)=0$ permite usar el bloque completo $G_{U\bar U}$ sin duplicar el origen, que ya quedó en el bloque propio. El índice inicial $m=0$ sí está en (10). Al usar la fórmula para sumas de semiejes abiertos habrá que conservar esa distinción. La transposición se justifica para $0<x\le x_0$ incluso con $v$ de signo variable, mayorando por $\|v(x)\|_\infty$ y usando positividad y $\sum_m(1+m)q^m<\infty$.

En el primer término de (10) la fila de $E_U^0$ aporta decaimiento exponencial en $k$ y $m$. En el segundo $E_U$ lo aporta en $m$ y $M_U^\dagger$ en $k$. En ambos, al multiplicar las expansiones, basta sumar un polinomio en $m$ por $e^{-dm}$, pues $|q^m-1+mx|\le m(m+1)x^2/2$. Resulta (2) a costo $C C_v e^{-dk}$ sin requerir dos derivadas de $v$. El argumento no traslada al último término una cota uniforme por suma de $(1+m)q^m$ cuando $x$ baja a cero. El análisis de ese término queda efectivamente separado en [301].

## 5. Comprobación finita adicional

Verifiqué por propagación de cuentas y de la cola reflejada $y$ las 66 igualdades de conteo de la comparación de $G_B$ con $F(c,c,w)$ para $0\le w\le c\le10$. En la matriz inicial transpuesta fijé el extremo directo $m=21$ y enumeré las partidas posibles entre 11 y 31, con longitudes $1\le l\le10$ y umbrales $1\le k\le7$. Las 98 celdas no vacías, 49 por cara, coincidieron con la cuenta de primeras subidas de los modelos reducidos, conservando en la longitud la letra omitida. Verifiqué también la cota del error del cociente de pesos. El control para alturas y longitudes arbitrarias es el de §§1–4.
