# Revisión adversarial de [212] · El horizonte en ventanas polinómicas

**14 de diciembre de 2026. Dictamen favorable a (1)–(5).** Revisé [212](212_horizonte_estacionario_en_ventanas_polinomicas.md), SHA-256 de prefijo 920af8bcb5ab45e8, con [208](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, [209](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec, y [211](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104. Esta última versión ya traslada conjuntamente la segunda familia de semillas en §3. No encontré una brecha en el acoplamiento ni en las potencias. En §§1 y 6 preciso el sentido de los límites laterales y la diferencia entre el tamaño de observación y la losa auxiliar.

## 1. Una ley conjunta de gradientes

Se fija primero $n,\ell$ y se toma una lista numerable densa con margen a ambos lados de $[-B,B]$. Para cada índice determinista de la lista, sean $\eta_i^\xi=\lfloor r_\xi+U_i\rfloor$ los gradientes iniciales. El error $\eta_i^\xi-r_\xi$ es centrado, de módulo a lo sumo uno, e independiente entre sitios. Los mismos $U_i$ para toda $\xi$ dan gradientes no crecientes en el índice. La retención $\min(\eta_i,0)-1$ y el envío $1+\eta_i^+$ son no decrecientes en el gradiente. El orden se conserva con los mismos relojes.

Condicional a los relojes de la evolución, el error frente a la entrada afín en los sitios $-k$ que pueden llegar al sitio cero es una suma parcial de esos errores hasta $k\le D_t$, con $D_t$ de [208, §1]. La primera media condicional del máximo absoluto se acota por $2\sqrt{D_t}$ por la desigualdad maximal en segunda norma. El máximo variacional cambia a lo sumo en ese máximo absoluto. Por tanto la corriente media dividida por $t$ tiene error adicional $\le2/\sqrt t$. Se conservan la media $r_\xi$ por traslación y conservación y la integrabilidad a cada tiempo finito.

Para cada índice, la media temporal del costo
$$
        1+(1-c_\xi)(\eta_0^\xi)^++c_\xi(\eta_0^\xi)^-
$$
tiende a $v(r_\xi)-c_\xi r_\xi=G(c_\xi)$, con $G$ aquí la forma de [208, (3)]. Por [211, §2] la cota inferior por Jensen en el límite invariante fuerza igualdad de costos y la truncación conserva las medias de gradiente y corriente. El argumento se aplica a cada proyección de una misma extracción. En el producto numerable hay ajuste eligiendo probabilidades de cola sumables por coordenada. Para tiempo fijo el cono es finito casi seguramente para cada sitio, simultáneamente por numerabilidad. Así la aplicación gráfica a datos convergentes converge en el producto y se obtiene Feller por convergencia dominada. El orden es cerrado. No se pide ajuste uniforme cuando $c_\xi$ tiende a cero. El promedio temporal se tomó antes de variar $n,\ell$.

Por consistencia se realiza la ley bilateral con relojes futuros independientes del perfil de gradientes en cada corte determinista. Un bloque finito de gradientes enteros tiene sólo finitos cambios en un intervalo compacto interior de índices. Para $\xi<\eta$ de la lista,
$$
 \mathbb E|\eta_i^\xi-\eta_i^\eta|=r_\xi-r_\eta=2D(\eta-\xi)/n .
$$
Tomando índices a ambos lados de cada parámetro determinista se obtiene coincidencia casi segura de los límites allí y conservación de la media y el flujo por convergencia en primera norma. Al completar por la derecha se obtiene una función con límites izquierdos en $C_{\rm loc}$ para los perfiles anclados e interpolados, pues todo compacto espacial consulta un bloque finito. El cono finito permite hacer evolucionar las dos versiones laterales. La coincidencia de ambas se entiende para cada lista determinista por separado. En un índice elegido entre los saltos se conserva el lado prescrito. Derecha en $\xi$ corresponde a izquierda en la pendiente $r_\xi$.

## 2. Elección simultánea de los parámetros

Con $e<1/1000$, $K\asymp n^{3/2+90e}$ y $n\le\ell^\nu$, el grado $4\nu+4$ cubre $K'\in[K/2,2K]$ y $\ell'\in[\ell/2,2\ell]$ para tamaños grandes. Fijados los grados suficientes en [209, (2)] y [211, (4)], sea $\epsilon_*>0$ el menor exponente de sus radios. Basta pedir además $100e<\min(\gamma/\nu,\epsilon_*)$. Entonces $R,R_\xi,\ell^\gamma\ge n^{100e}$ en los usos correspondientes y $1\le A=n^{10e}\le R_\xi/10$. Se tiene exactamente
$$
  h=\frac{n}{2K^{2/3}},\qquad S\sqrt h=M\sqrt{n/2}=D,\qquad
  h^{-1/2}=\sqrt{2/n}\,K^{1/3},\qquad |z_\xi|\le C n^{31e}.
$$

Como $(r_\xi-r)/M=-\sqrt{2/n}\,\xi$, [208, (4)–(5)] da $c_\xi/c\to1$ uniformemente para todo maximizador y $|\xi|\le2B$. Cada $r_\xi$ es el negativo de un apoyo de la forma en $c_\xi$ por [208, (3)]. Para $P>2\nu+2$ fijo, en el rango de secantes de [208, (7)] se invierte $1-(1+u)^{-1/2}=u/2+O(u^2)$ cerca de cero. Con $u=c_\xi/c-1$ queda
$$
  -\frac KW u=z_\xi+
     O\left(n^{-1/2+32e}+n^{31e}c^\gamma\right)=z_\xi+o(1).
$$
Los signos son coherentes. Para $\xi>0$ la pendiente baja y el origen característico se desplaza hacia la derecha. Por debajo del umbral, $|u|\le 2c^P$ eventualmente. Las direcciones $c(1\pm4c^P)$ encierran a ambas y sus separaciones respecto de $c$ sí admiten (7), pues $(1+4c^P)^{1+P}\to1$. Al encerrar los apoyos resulta $|r_\xi-r|/M=O(c^P)$. Ambos miembros de (3) cuestan entonces $O(K^{1/3}c^P)=o(1)$. No se supone separación mínima entre los índices de la lista.

## 3. Acoplamiento e invariancia

Se toma la marginal del acoplamiento de [209] sobre los relojes de la losa $[0,T]$ y el paisaje $L$. Las comparaciones de semillas en tiempos $0,T$ sólo usan esa marginal, luego heredan su probabilidad de fallo aunque se descarte el resto de los relojes de [209]. Se añade independientemente el perfil estacionario conjunto al comienzo de la losa. Si se desea la realización bilateral completa se agrega el pasado según su ley condicional dado ese perfil y el futuro después de $T$ mediante relojes independientes de todo lo construido. Se añade también $\widetilde G$ independiente. Tras trasladar $(K,T)$ al origen, la pareja de salida es independiente de los relojes futuros. Se usa estacionariedad conjunta de los gradientes en el anclaje común a todas las pendientes.

Cotejé [Busani, Seppäläinen y Sorensen, §2.4, p. 6](https://arxiv.org/pdf/2203.13242#page=6) y [teorema 2.1, p. 7](https://arxiv.org/pdf/2203.13242#page=7). La difusividad es $\sqrt2$, la deriva $2\xi$ y la invariancia es conjunta en $D(\mathbb R,C(\mathbb R))$ tras restar el valor en cero. Para aplicarla se puede usar todo el paisaje
$$
 L_h(x,s;y,t)=h^{-1/2}L(hx,h^{3/2}s;hy,h^{3/2}t)
$$
de la misma ley por [166, (1) y §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md), independiente del horizonte inicial. En $Y_\xi(hu)/\sqrt h$ se cambia $x$ por $hX$ y se obtiene exactamente la evolución desde $\widetilde G_\xi$ hasta $h^{-3/2}$ en $L_h$. En la carta de $Y_\xi$ la entrada tiene varianza dos por unidad y deriva $2\xi/\sqrt h$. La deriva discreta también es exacta, pues $\mathbb E F_\xi(j/n)=(r-r_\xi)j/D=2\xi j/n$.

## 4. Orígenes frente a las dos semillas

Se fija $\xi$ determinista. La localización discreta es una cota marginal sobre el equilibrio de pendiente $r_\xi$ con relojes de la losa. El paisaje usado para demostrarla en [211] no tiene que coincidir con el paisaje del acoplamiento principal. Es suficiente aplicar la cota incondicional en cada destino.

Con $K_\xi=c_\xi T$, $W_\xi=2K_\xi^{2/3}$ y $j_0=\lfloor K_\xi\rfloor$, en [211, §4] se toman $a=\pm\lceil A W_\xi\rceil$ y los destinos $j_0,j_0+a$. En [209, (2)] corresponden a las posiciones $0,a/W_\xi$ pues $\lfloor K_\xi+a\rfloor=j_0+a$. Los avances respectivos desde $a$ son $j_0-a,j_0$. El término de pendiente en la diferencia sigue siendo $r_\xi a$ y la ganancia parabólica es $(a/W_\xi)^2$. El control de [211, (2)] de la oscilación a la salida sólo depende del desplazamiento entero $a$. Así se conserva la cota $C A^{-3/2}$ para todo ganador, incluso con $K_\xi$ real.

Para cada destino $K\pm N$ se traslada la pareja de comparación entera en $K\pm N-j_0$ columnas. Con los dos aciertos, cada ganador $i$ satisface
$$
 |i/W-z_\xi|\le o(1)+b+2/W+A(K_\xi/K)^{2/3}<4A ,
$$
por (3) y $b=O(n^{-59e})$. Los redondeos de $a_-,a_+$ son hacia afuera. El fallo conjunto cuesta $O(n^{-15e})$.

Para el continuo, $2z_\xi x-(x-y)^2$ pierde exactamente $(x-z_\xi-y)^2$ respecto de su máximo. En un anillo de radio $d\ge A$, el incremento del browniano centrado desde $z_\xi+y$ cuesta a lo sumo $d^2/3$ salvo fallo $Ce^{-c_0d^3}$ por reflexión en ambos sentidos. Como $|z_\xi|\le C d^{31/10}$, [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) controla los dos residuos parabólicos por $d^2/4$ cada uno salvo fallo $O_p(d^{-p})$ para cualquier $p$ fijo. La suma $1/3+1/4+1/4$ deja margen. La unión diádica con $p=2$ basta. La caída cuadrática da existencia de máximos en todos los destinos de la lista finita.

## 5. Las dos orientaciones de Monge y la tasa

Para $x_1\le x_2$, $y_1\le y_2$, la suma de las conexiones en orden domina a la de las cruzadas. El intercambio en contacto conserva la suma y da acceso a las dos conexiones ordenadas si las cruzadas eran finitas. El centrado afín se cancela. En OSBD se usa el núcleo crudo, con $-\infty$ sin acceso. Si ganara un origen por debajo del borde inferior en un destino interior, se lo cruza con cualquier ganador del extremo izquierdo. Los premios de entrada se conservan en total y se obtiene un ganador exterior en ese extremo. Para el otro lado se usa el extremo derecho. Esto excluye también los empates exteriores.

El incremento del núcleo en destino es no decreciente en origen. Para la cota inferior de (4) se reutiliza en $y_2$ el origen ganador de $y_1$ y se compara con $x_-$. Para la superior se usa en $y_1$ el origen ganador de $y_2$ y se compara con $x_+$. El acceso necesario resulta de Monge y del acceso de los bordes dado por [209, (2)]. Éste es simultáneo pues $|x_\pm|\le C n^{31e}$ y $b=o(1)$. La identidad discreta es
$$
 U(i/W,j/W)+(h_i^{r_\xi}(0)+ri)/S
 =\frac{H_{0,T}(i,K+j)+h_i^{r_\xi}(0)-Tv(r)+r(K+j)}S .
$$
Después de maximizar y restar en $j=0$ resulta $\sqrt h F_\xi(j/n)$ en el marco trasladado. La identidad continua usa $j/W=h(j/n)$.

Para $j\ge0$ se aplica (4) al intervalo $[0,j/W]$ y para $j<0$ al intervalo $[j/W,0]$ con cambio de signo. Los dos incrementos están encerrados por los mismos comparadores continuos, con ampliación de $4R^{-4}$ para el discreto. El ancho continuo se acota por $V(b)-V(-b)$ por monotonía de $V$. Se obtiene (5) sin unión sobre los destinos interiores. La media del residuo parabólico a duración uno es constante por [166]. Por tanto, sin condicionar al acierto,
$$
 \frac{\mathbb E[V(b)-V(-b)]}{\sqrt h}
 =\frac{4b(x_+-x_-)}{\sqrt h}
 \le CBA\sqrt h=O(n^{-19e}).
$$
Se usó $x_+-x_-\le8A+2/W$. Markov para el ancho no negativo da fallo $O(n^{-14e})$ al umbral $n^{-5e}$ y $4R^{-4}/\sqrt h=O(n^{-370e})$. Al interpolar, la deriva aporta $\le2B/n$ y la parte centrada falla por celda con probabilidad $\le C\exp(-c_0 n^{1-10e})$. La unión sobre $O(nB)$ celdas, seguida de la unión sobre $O(n^{5e})$ índices, da (1) con los fallos anteriores. Ningún paso supone independencia entre pendientes.

## 6. Integración, fuentes y alcance

Para (2) se repite la cuenta final incluyendo la malla determinista, con $O(n^{5e})$ índices en total aun si la lista original saturaba su tope. Los incrementos de $F$ son no decrecientes en $\xi$ por el signo negativo que lleva la suma de gradientes y por interpolación. Para $G$ esta propiedad se sigue de (1) en listas racionales fijas por cierre de las desigualdades de incrementos, pasando luego a una intersección numerable y usando las dos continuidades indicadas en [212]. El argumento de (1) ya estaba completo antes de este uso.

Para $P=F,G$ escribamos $J_P(\xi)=P_\xi(B)-P_\xi(-B)$. En una celda $[\alpha,\beta]$ el ancla en cero da $\|P_\xi-P_\alpha\|_{[-B,B]}\le J_P(\beta)-J_P(\alpha)$. El error integrado es por ello a lo sumo
$$
 2BCn^{-5e}+n^{-4e}\sum_{P=F,G}(J_P(B)-J_P(-B)).
$$
La suma está acotada por $2(J_G(B)-J_G(-B))+O(n^{-5e})$ en el acierto de la lista. Las marginales $J_G(\pm B)$ tienen medias $\pm4B^2$ y varianza $4B$ con ley gaussiana. La unión de sus colas da el costo $O(B^2)$ salvo fallo $Ce^{-c_0 B^3}$. Queda $O(n^{-2e})$. Las familias con límites laterales permiten medir la integral y los supremos espaciales por evaluaciones numerables. El máximo de (1) corresponde a una lista prefijada. (2) da error integrado en el índice y las probabilidades se refieren a cada escala por separado.

Cotejé en sólo lectura [A, §§3.1–3.2](../../notas/A/OSBD_integrabilidad_bulk.md), 0ee03802ef56c913, con [dictamen §83](../../avances/revision.md), 1714334f4b805f09. Para la identificación opcional con la familia ordinaria de la otra línea, la unicidad del minimizador de [208, §4] fuerza densidad determinista por la desintegración de A §3.1 y A §3.2 identifica la marginal como función del pasado. Esto identifica también las listas conjuntas en los mismos relojes. Como hipótesis de equilibrio para aplicar [211, (4)] en la prueba cuantitativa basta (1) de [211] en una ley estacionaria conjunta ordenada con independencia del futuro.

Verifiqué también el [tomo II, cap. 33 §1](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, con [revisión §§5, 14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, y el [tomo VII, cap. 159 §1](../../avances/objetivo_2/manuscrito_campo.md), ea8937ae2dd7e102, con [revisión §§5, 13](../../avances/objetivo_2/campo/revision.md), 548dcfc40482d334. Las revisiones son favorables bajo las hipótesis interiores. El primero usa atracción para listas fijas y el segundo compara un perfil ordinario en todos los tamaños. Sus tasas o constantes en compactos interiores no se emplean aquí. Las entradas específicas del acoplamiento son [208], [209], [211] y la invariancia de BSS. No se requieren tasas de mezcla ni un equivalente de $\chi$.

En la frase final sobre $n=W$ conviene llamar $K_0=(n/2)^{3/2}$ al tamaño de **observación** de [209]. Se obtiene $D=M K_0^{1/3}$ y $r_\xi=r-M K_0^{-1/3}\xi$. El $K$ de la losa auxiliar de §3 es mayor y allí $n/W\to0$. Esta distinción deja intactos el centrado y las dos tasas.
