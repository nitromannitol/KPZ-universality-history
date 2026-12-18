# Dictamen independiente sobre la respuesta vectorial de equilibrio

**Favorable para (B41)–(B51) de *revisiones/curvatura_browniana.md* §16.** Revisé la candidata del 15 de diciembre de 2026, a las 03:50 de Santiago, SHA-256 023d8d4aa110583740d0ebdc5aae002570222091a00c5779d01ec5a5851be10f. La descomposición en pares conserva las ofertas competidoras, incluida la omisión de una fila. La comparación de masas sólo se necesita para parejas simples sin premios. Verifiqué que los errores de la proyección y del suavizado dan la tasa de potencia anunciada aun cuando crece el número de coordenadas. No encontré una objeción matemática.

El modelo es BD clásico bilateral en la recta con adhesión lateral, relojes independientes de tasa uno y equilibrio minimizante entero de pendiente media $r$. El muestreo es a una fecha determinista, con $r$ fijo y cotas uniformes en un compacto interior. Se acoplan las dos leyes de perfil en cada escala, sin simultaneidad entre escalas o pendientes. El resultado incluye $r=0$. El signo del centro es el de altura $Z_i=h_i-h_0+ri$.

**Fuentes directas de este dictamen.** En *avances/* usé [001] *insercion* v2 §§1–4, [007] *equilibrio* v2 §§2–3, [013] *penalizacion* v2 §1, [081] *separacion* v1 §§2–3, [085] *exterior* v1 §§1 y 6 con [086] *activacion* v1 §§2 y 13, [102] *respuesta* v1 §§1–5 (066ea65490b2), [104] *marcadas* v1 §§1–3 (98db7fb479d8), [105] *anillos* v1 §1 (e71ed805d559) y [106] *compresibilidad* v1 §§1–3 (1b9882d25f21). Los identificadores cortos son comienzos de SHA-256. Revisé la extensión de (744) y tomé como resultados previos las estimaciones de las notas citadas, incluidas las dos comparaciones de (763). Esta revisión no reproduce la construcción de los recintos de [105]. Para el alcance final cotejé [107] *browniano* v1 §§1 y 3 y [108] *curvatura* v1 §1. Ninguna de ellas alimenta la prueba nueva.

## 1. Premios reales y el precio fijo de (B42)

Con los premios $a$ sea $F$ el máximo izquierdo y sean $G,G^+$ los derechos sin y con corrimiento terminal. Pongo $\Delta=G-F$ y $\Delta'=G^+-F+r$. Las restas son independientes del ancla y tienen la misma media por estacionariedad espacial de los gradientes. La integral de respuesta para cualquier precio $z$ fuera de un conjunto nulo es
$$
 I_z(a)=\mathbb E[(G^+-F-z)^+-(G-F-z)^+]+r\mathbb P(\Delta>z).
$$
El punto a verificar es que se puede usar este paso de [102] con $a$ real. Separé tres cuestiones.


1. Todo adjunto de una sola marca conmuta con el máximo en cada lista. Los cruces comparan sumas en las que los premios se cancelan. Los empates entre clases se excluyen para todo corte y fila de una vez omitiendo $a_\beta-a_\alpha+\mathbb Z$ en la variable $z$. Las fórmulas (510) y (554) siguen vigentes. Para el uso de Mecke se puede anclar al principio del horizonte finito y restar constantes comunes al comparar. Las longitudes y cantidades de filas de los conos del futuro son integrables a todo orden a horizonte finito y las diferencias del pasado se controlan por (72). No se precisa un mínimo positivo uniforme para el tamaño de un intervalo de precios.
2. A la edad grande las escaleras de [102] §2 prueban alineación primero en todos los destinos individuales sin premio. Sus gradientes son enteros por [007] §2 e integralidad de los saltos de escalera. Si una fila da una oferta a distancia $\le 4V$ del máximo del grupo, da una individual con el mismo control de déficit porque se descuenta el mismo premio. Las filas alineadas cumplen $Q_i-P_i=\Delta$ para cualquier lista de premios. La banda en (745) sigue teniendo largo $4V$ y el error de integrarla cuesta a lo sumo $8V^2$ en fallo. En [102] §3 el desacuerdo con la segunda entrada se detecta por los gradientes individuales, aunque $\Delta$ no sea entero. Al reanclar las dos entradas el coste en $\Delta$ se acota por dos veces la máxima discrepancia de las alturas, independientemente de $a$. En la lectura de $D$ la media condicional sigue siendo $-r$, por invariancia del perfil de entrada corrido y la cancelación de su ancla. Así pasan el error integrado y el límite monótono. La masa uniforme (749) para listas reales no se invoca.
3. Ambos miembros dependen únicamente de $a-z\mathbf b$. El conjunto de pares excepcionales $(a,z)$ es medible y nulo por Fubini. Tras el cambio de variables de jacobiano uno es un cilindro sobre un conjunto nulo de premios efectivos. Esto legitima todo precio prefijado, en particular $-r$, para casi todo $a$. La orientación (755) se aplica antes de multiplicar por cualquier función aleatoria del perfil. El primer término de la identidad queda acotado en módulo por la media del máximo de los gradientes terminales en las aristas de los desplazamientos y el segundo por $|r|$. Así se puede trabajar en distribuciones de $a$.


Para $G_0(s)=\Phi(X+a+sr\mathbf b)$ la diferencia entre la lectura buscada y $I_{-r}(a)$ es la esperanza de $G_0(1)-G_0(0)-G_0'(1)$. Integrando contra una prueba compacta en $a$ se puede integrar por partes en $s$ y queda $-\int_0^1sG_0''(s)\,ds$. Esto fija el signo y el peso $s$ de (B42), incluso con $r<0$.

## 2. La medida de cada pareja y la reconstrucción de (B44)

Comprobé las cuatro filas de la tabla de §16.2 sustituyendo $h_i\leftarrow H_{i+b}$ en (554). Para $e>f$ se paga hasta $w+f$ por encima de $R_{\ne j}$ y $A'_0$, o hasta $y+f$ por encima de $R$ y $B_0$. Para $f>e$ se paga hasta $x+e$ por encima de $R_{\ne k}$ y $B'_0$, o hasta $y+e$ por encima de $R$ y $A_0$. La suma en los dos términos se mantiene aun si ambos intervalos se superponen. La masa de $\nu_{\alpha\beta}$ es $M$ de la pareja simple por (755) a precio prefijado seguido de (749).

En el pago de grupos escogí los ganadores de futuro de $k$ y $j$, únicos fuera de los hiperplanos de los premios. Con la resta de $a_\alpha$ y $t=-r+a_\alpha-a_\beta$ se obtienen los valores $e,f$ de la pareja simple. La pareja conserva la interfaz estricta. Esto se comprueba sólo en $k,j$, pues un cambio inverso de clase entre dos filas viables contradice el cruce obligatorio al tener todos los destinos de $A$ a izquierda de todos los de $B$. Las filas vacías no pueden contribuir. Así el perfil cobrado, la fila omitida y los dos umbrales locales de pago son idénticos tras la resta. El máximo con omisión para las dos etiquetas queda dominado por el de los grupos.


Recíprocamente, en un punto de la medida simple, para cada $\lambda$ defino su premio efectivo relativo $a_\lambda-a_\alpha+r\mathbf1_{\lambda\in B}$. Se impone que al sumarlo a las dos ofertas futuras de $k,j$ no supere respectivamente $e,f$. Se impone además que, en su propio lado, al sumarlo a $c_i+K_i^\lambda$ no supere $\rho$ para toda fila $i\ne o$. En conjunto con la elección de $t$, las dos primeras condiciones preservan los dos ganadores y por cruce el lado de cualquier otra fila viable, incluso de una fila antes vacía. La tercera conserva exactamente el pago de nivel $\rho$. Si se omite $k$ o $j$, esa omisión afecta sólo a la tercera condición. La presencia de las primeras dos en ambos grupos es indispensable.

Los tres umbrales son los que reúne (B43). Para la pareja escogida el máximo de los tres términos es $0$ en $\alpha$ y $t$ en $\beta$. En particular
$$
 (\widehat X_\beta+a_\beta)-(\widehat X_\alpha+a_\alpha)
      =t+r+a_\beta-a_\alpha.
$$
Por ello al integrar en $a_\beta$ la delta de la derivada mixta aporta factor uno. Equivalentemente se cambia $a_\beta$ por $t$ y se traslada el nivel restando $a_\alpha$, con jacobiano absoluto uno. Las fronteras de nivel tienen medida nula en $d\rho$. Los empates adicionales entre destinos se descartan antes del cambio y también después porque se sigue integrando en $t$ o en un premio libre. La orientación $e=f$ sólo usa un valor de $t$ por fondo e interfaz. La regla
$$
 -\partial_\alpha\partial_\beta\Phi(w)
    =\delta(w_\alpha-w_\beta)
       \prod_{\lambda\ne\alpha,\beta}\mathbf1_{\{w_\lambda\le w_\alpha\}}
$$
se obtiene derivando en $\beta$ el indicador de victoria de $\alpha$. Las intersecciones de caras no cargan esa derivada. Las integrales contra pruebas compactas son finitas tras integrar la delta por la masa de cada pareja. Esto da (B44) como identidad en distribuciones, con $\nu_{\alpha\beta}$ y $\widehat X$ ya libres de la variable de prueba $a$.


## 3. Comparar todas las coordenadas, (B45) y (B46)

Para la lista simple, cambiar de $H_i$ a $c_i$ mueve a lo sumo un sitio porque $b\in\{-1,0\}$. Por tanto
$$
 |R-\max(X_\alpha,X_\beta-t)|\le V .
$$
En pago, por (555), $H_k+e$ y $H_j+f$ están a distancia $O(V)$ de ese máximo. Por su definición son inferiores o iguales a $X_\alpha$ y $X_\beta-t$ respectivamente. Esto coloca las cuatro cantidades en una banda de ancho $O(V)$. El primer intervalo termina en $R$ y tiene longitud $O(V)$. El segundo está por encima de $R$ y su techo $y+\min(e,f)$ queda en la misma banda ampliada. Resulta (B46).

Cada término de $\widehat X_\lambda$ es inferior o igual a $X_\lambda+O_K(V)$ por esa banda. Para la cota opuesta el tercer término basta en el lado correcto salvo en la propia fila omitida, que cubre la primera o segunda oferta. En el lado contrario para $\lambda\in A$ y $i\ge j$ se usa
$$
 K_i^\lambda+K_j^\beta\le K_i^\beta+K_j^\lambda ,
$$
que además asegura la finitud de las dos ofertas de la derecha cuando el lado izquierdo es finito. Esto da
$$
 H_i+K_i^\lambda\le X_\beta+K_j^\lambda-K_j^\beta
     \le X_\alpha+K_j^\lambda-f+O(V).
$$
Para $\lambda\in B$ e $i\le k$ se obtiene $H_i+K_i^\lambda\le X_\alpha+K_k^\lambda-e$ por el cruce con la ruta de $k$ a $x_\alpha$. La única corrección es $r$ en el grupo derecho. Las dos desigualdades incluyen los orígenes coincidentes. El destino propio admite espera, de modo que también queda probada la finitud de $\widehat X$ en toda coordenada. Este paso no usa bonos enteros, supuestos de pendiente de un solo signo ni independencia bajo la medida marcada.


## 4. Diferenciación en dimensión arbitraria, (B47)

Al aplicar $T=(-1)^{m-1}\partial_1\cdots\partial_m$ a $\Phi(w)$ primero se toma la derivada en $1$ y luego una en cada argumento restante del producto de indicadores. Se obtiene la delta de igualdad de todas las coordenadas, con normalización dada por integración en $dw_1$. Para un vector fijo $z$, evaluar $T\Phi(a+z)$ en $g(-a)\omega(a_1)$ devuelve $g(z)$, puesto que en la diagonal $a=s\mathbf1-z$ y la integral de $\omega(s-z_1)$ es uno. Al aplicar dos derivadas más en $a$ se obtienen las mismas dos derivadas en $z$ del resultado. Esto sigue también derivando tras la traslación de una prueba compacta, sin diferenciar los niveles de pago o las variables del fondo.

Para $g$ compacta en diferencias la prueba anterior es genuinamente compacta. Las acciones de las deltas trasladadas y sus derivadas están uniformemente acotadas en la traslación a $m$ fijo, y las medidas (B44) son finitas. Los lados con la propia $\Phi$ antes de derivar se integran por las primeras normas de las lecturas. Para $g$ con crecimiento lineal se recortan diferencias a radio $R$ y las segundas derivadas del producto quedan uniformemente acotadas para $R\ge1$, porque el término de $g$ sin derivar en la transición es $O_m(R)$ y las dos derivadas del recorte cuestan $O_m(R^{-2})$. Se puede pasar al límite sin estimar ningún momento de $\widehat X$ bajo $\nu$. Las constantes dependientes de $m$ en esta justificación desaparecen al obtener la identidad exacta. En dimensión dos con $g(w)=\varphi(w_2-w_1)$ se recupera $+\varphi''(r+t)$ en la medida simple y la corrección triangular negativa de (747), control independiente de los signos.


## 5. La proyección marcada para una prueba de todo el vector, (B48)

Normalicé la prueba por $\|\psi\|_\infty+\sqrt n\operatorname{Lip}_\infty\psi\le1$. Distinguí los tres cambios de medida.

**De la pareja a la densidad filtrada.** Fuera del volumen determinista $\mathcal V$ se usa sólo el módulo de la prueba y la masa no filtrada, transferible por (755), (746) y los recortes de [102] §5 y [104] §2. Dentro del volumen, a corte determinista, la media del número de filas viables ampliadas es $\le C(2n^2+1)(1+|u|)$ por los conos. Los gradientes del pasado a ese corte son independientes del conjunto de filas y satisfacen (72). La cola de $V$ es entonces $\le C n^C e^{-cv}$. A $k,u$ fijados, (555) exige $|t-(K_j^\beta-K_k^\alpha)|\le C V$ en pago y la longitud en $\rho$ es $O(V)$. Integrar $V^2$ en la cola y sumar el volumen polinómico deja $O(n^{-4})$ de masa para $V>C_0\log n$. En el complemento, (B46) implica el filtro (756) de la pareja y (B45) cuesta $O_K(\log n/\sqrt n)$ contra $\psi$. La remoción del evento sobre $V$ tras filtrar se paga por la misma cola. Aplicar (755) directamente después de multiplicar por $\psi(X)$ sería injustificado. La prueba lo evita porque $\nu$ ya fue reorientada antes de introducir el test.

**De la densidad filtrada al exterior.** Para una madre prefijada se puede tomar una ancla determinista previa a todas las madres y omitir los relojes de la losa entera durante $4S$. La espera de todas las columnas da una función del estado exterior, aunque el recinto tenga ancho finito. Los conos por encima de la losa no cambian. En la caja polinómica de sus orígenes, la longitud máxima de listas durante la losa está acotada por $C S$ con excepción menor que toda potencia inversa, por (562). La oscilación del perfil de entrada en el mismo radio es $O_K(S)$ por (72) fuera del mismo tipo de fallo.


Las uniones sobre columnas, madres y todos los destinos cuestan un polinomio antes de elegir la marca. El techo de las densidades con respecto a la ley ordinaria en ese volumen es $2+CL^2$, $L=\log^3 n$, por [104] §1.1. En éxito, por contracción de cada lectura el coste de la prueba es $O(S/\sqrt n)=O(n^{-1/6})$ sin sumar en $m$. Al ser el test exterior de módulo $\le1$, (763) da
$$
 (\mathsf M-\mathsf P)(\psi(X))
       =(\lambda-1)\mathsf P(\psi(X))+O(n^{-d})
$$
tras deshacer la espera en las dos leyes. Se usa el estado de índice cero para elegir el test, sin pedir que la prueba de los valores físicos sea exterior al recinto original.

**De la separación a la ley ordinaria.** En la medida $\mathsf P$ de la pareja simple se inserta la marca de separación. Los gradientes locales del fondo cuestan $O(\log n)$ salvo pérdida de masa $O(n^{-4})$ por [102] §5. De allí se obtiene el mismo control de la modificación de una sola altura. Por contracción esto basta para todas las lecturas en el futuro común, aunque no hayan definido la marca. Un cambio de ancla no cuesta por invariancia. Tras la inserción, Mecke y unicidad dan la lectura ordinaria al restituir la masa de separación omitida. Se concluye
$$
 \mathsf P(\psi(X))=\mathbb E\psi(X)+O_K(n^{-1/2}\log n).
$$
Finalmente $\lambda-1=M_\infty(r)+O(n^{-d})$ por (757) y (772). Esta deducción de (B48) no emplea la comparación (763) para listas con premios reales. La separación macroscópica $\ge n^{4/5}$ se verifica para cada pareja que entra en la suma cruzada. La cota es uniforme en la dimensión dentro del rango de sitios anunciado.


## 6. Cierre del coste cuantitativo

Para $g(w)=f(w/\sqrt n+p)$, la norma de (B48) sobre la derivada mixta de $g$ es $\le L_2(f)/n$. La invariancia por constantes implica $D_A+D_B=0$ al actuar en $f$ y por tanto $-\sum_{A\times B}\partial_\alpha\partial_\beta f=D_B^2f$. El coste de sacar el corrimiento triangular de las segundas derivadas es $O_K(n^{-3/2}|A||B|L_2(f))$. El término principal es $(M_\infty-r^2/2)/n=\chi(r)/(2n)$. Al añadir una normal de varianza $\chi(r)$ en dirección $\mathbf b$ coinciden exactamente esos términos de Taylor. El resto sólo usa la constante de Lipschitz de $D_B^2f$, $|\mathbf b|_\infty=1$ y el tercer momento absoluto uniforme por (775). Al sumar el centro $r x_\lambda$ por coordenada el corrimiento de una fila ya produce el $+r$ de $Y$. Quedan (B49)–(B50), uniformes en el desplazamiento $p$.

La convolución gaussiana de escala $\epsilon$ cuesta $O(\epsilon\sqrt{\log(2+m)})$ en la prueba Lipschitz. En la fórmula mixta se resta el valor con $N_\alpha=0$, independiente de $N_\alpha$ con los demás valores fijos. Esa diferencia es de módulo $\le2\epsilon|N_\alpha|$ y da norma $O(\epsilon^{-1})$ tras integrar. La diferencia de dos argumentos da directamente constante de Lipschitz $O(\epsilon^{-2})$. No aparece otra razón dimensional. Al acortar un intervalo se desplaza un sufijo entero, por lo que los otros largos se preservan. Se aplica (B50) en la configuración más corta de cada paso, condicionando en las normales anteriores independientes del perfil. Hay $O_D(n)$ pasos y $|A||B|\le m^2$ en cada uno.


La lectura residual se resta con ancla en la primera fila a coste $O(\sqrt{m\lambda/n})$ por (559). Las normales que restituyen los largos residuales cuestan ese orden por el máximo de las sumas parciales. Las sumas por intervalo son independientes con varianzas exactas $\chi(r)s_n/n$. Al reanclar en cero se obtiene la malla browniana aun cuando las posiciones iniciales cruzan el origen. El máximo entre dos argumentos anclados se controla con el doble de la norma antes de reanclar, de ahí la constante dos para $f_0$. A $a=2d/7$, $b=d/7$ quedan los tres errores de (B51), ya que $2a+2b-d=-d/7$ y $a/2-1/10\le-d/7$ para $d<1/6$. La condición $1-a>4/5$ permite todos los acortamientos. Los tamaños acotados de $n$ se cubren por los primeros momentos de ambas leyes.

El argumento de transporte finito es válido también si las dos marginales tienen sitios comunes. Entre dos aristas inversas consecutivas se inserta una arista ordinaria de coste cero cuando hace falta. Todo tramo ordinario se puede comprimir por triangularidad. Un ciclo negativo permitiría así mejorar el plan conservando las dos marginales y tomando en cuenta multiplicidades. Las distancias dirigidas desde un punto fijo dan una función de Lipschitz uno con diferencia de medias igual al coste del plan. La extensión por mínimos, discretización de primeras normas finitas y muestreo condicional en las celdas mantienen el error de (B51) salvo una cantidad arbitraria. Finalmente las oscilaciones sobre los intervalos de malla tienen colas exponenciales en unidades $\sqrt{s_n/n}$ por (559) y el máximo browniano. La unión sobre $m-1$ intervalos cuesta en primera media $O_D(n^{-a/2}\log(2+n))$, lo que da (B41).


## 7. Alcance y precisión editorial

Con $N=\lceil n^{1+\sigma}\rceil$ se cambia la coordenada temporal del browniano espacial por el factor $n/N$ y la amplitud por $\sqrt{N/n}$. El coste resultante en unidades $\sqrt n$ tiene exponente $\sigma/2-(1+\sigma)d/7$. Con $\sigma=d/20$ es estrictamente menor que $-\sigma/4$, también después de absorber el logaritmo para $n$ grande. Esto recupera (778) con $\tau=\sigma$ y basta para [108]. Las conclusiones de interpolación y de independencia de relojes futuros se siguen de las dos leyes marginales y del producto con esos relojes. Ninguna implica un acoplamiento simultáneo de todas las pendientes.

Para facilitar la revisión editorial conviene indicar [007] v2 §2 al usar integralidad de los perfiles y [086] v1 §2 al citar (562). Ambos insumos se alcanzan también desde las dependencias ya listadas. No es necesario elevar a hipótesis una versión de (749) o (763) con premios reales.

