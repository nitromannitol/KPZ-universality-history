# Traslación del territorio derecho y rugosidad en la vertical

**Demostración candidata, versión 1, 15 de diciembre de 2026, Santiago de Chile (UTC−03).** Requiere revisión adversarial independiente. El resultado propuesto es (168) de [030] en todo compacto interior de pendientes, incluido el cero, en el equilibrio minimizante del BD bilateral clásico. La prueba conserva los relojes físicos del modelo original. En lugar de suponer un signo para (260) de [044], se desplaza sólo el territorio de los destinos de la derecha, definidos por sus precios al leer la losa hacia atrás. El generador de esa operación tiene signo y se reduce a un solo término de interfaz. Cada contribución se cobra por un salto de un máximo restringido de [022]. En la segunda mitad se integran varios precios para tratar todas las potencias.

## 1. Modelo, objetivo y referencias

En $\mathbb Z$, cada sitio $i$ tiene su Poisson independiente de tasa uno, usado en todos los retornos. Una marca aplica $U_i h$ sustituyendo $h_i$ por $\max(h_i+1,h_{i-1},h_{i+1})$. El premio $P_i^j(u)=H_{u,T}(i,j)$ de $i$ al sitio terminal $j$ usa las marcas de $(u,T]$. La falta de acceso vale $-\infty$. Los caminos pueden omitir marcas. El salto lateral a la columna que suena cobra cero, la permanencia en la propia marca cobra uno. Se toma la posición posterior al salto, y una marca de corte cuenta en el tramo anterior.

Se trabaja bajo la ley ordinaria en equilibrio minimizante $\nu^r$ de gradientes $\eta_i=h_{i-1}-h_i$, con $r$ en un compacto $K\Subset(-r_*,r_*)$. En toda la prueba los controles son uniformes en $K$. El tiempo terminal $T$ es real determinista. El ancla al inicio de la experiencia se mantiene después. Escribimos $F_j=h_j(T)$ sin centrar y usamos $F_j+rj$ para las diferencias centradas. Para $S_k^r=\sum_{i=1}^k(\eta_i-r)$ se propone
$$
 \left\|\max_{0\le k\le n}|S_k^r|\right\|_p
               \le C_{p,K}\sqrt n\,\log^{3/2}(2+n),
               \qquad n\ge1,\quad 1\le p<\infty .
 \tag{V1}
$$
Para $p=2$ esto da en particular $\operatorname{Var} S_n^r\le C_K n\log^3(2+n)$. No se supone velocidad característica distinta de cero ni una cota cuantitativa de curvatura.

Insumos internos de avances. [001] v2 §§1–4 para las listas, conos y adición de un punto. [007] v2 §§1–3 y [010] v2 §2 para el equilibrio, la ergodicidad y las colas exponenciales uniformes de los gradientes. [016] v1 §1, (88), para los cambios de antepasado. [018] v1 §3 para la compresión anterior a una marca. [022] v1 §§3–4 para el método de cobrar por niveles. [028] v2 §§1–3 y adenda A.1 de la revisión de [044] para el uso de la traslación en el pasado. Se incluye abajo un argumento corto que sólo requiere (88) para este último paso. La interpolación de partida es [044] v1 y el objetivo es [030] v1 §1, (168). No se requiere como insumo ninguna consecuencia condicional de (168).

Referencia externa afín a esta construcción. En [Fluctuations and curvature in planar first-passage percolation, fuente archivada el 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 198–224, aparecen la integración en el precio relativo de dos grupos y la traslación de una zona de ganadores. Se consultó esa fuente tras obtener aquí la fórmula de interfaz. No se usa un teorema de esa prepublicación para el modelo bilateral. El cálculo de la deriva, la orientación de los relojes necesarios y la estimación del coste se demuestran a continuación.

## 2. Un máximo con una traslación parcial

Fijemos una familia finita de destinos $j$ y precios aditivos reales $\theta_j$, con cardinal acotado. Separamos los destinos en dos grupos $A,B$ con todo $j\in A$ menor que todo $j\in B$. Admitimos grupos vacíos. Las repeticiones del mismo destino se permiten dentro de un grupo. Los precios y los sitios se fijan antes del muestreo. En el corte $u$ ponemos
$$
 p_i=\max_{j\in A}(P_i^j(u)+\theta_j),\qquad
 q_i=\max_{j\in B}(P_i^j(u)+\theta_j),\qquad
 m_i=\max(p_i,q_i).
$$
Un máximo vacío es $-\infty$. La clase izquierda consta de los $i$ con $p_i>q_i$ y la derecha de los $i$ con $q_i\ge p_i$ y $q_i>-\infty$. Se ignoran las filas sin acceso. Los empates vivos van a la derecha. Por cruce, toda fila izquierda precede a toda derecha. En efecto si una derecha $i$ precediera a una izquierda $l$, las rutas a los ganadores respectivos se cruzarían y darían $p_i+q_l\ge q_i+p_l$, imposible. El intercambio da también la viabilidad de los términos que aparecen al cambiar destinos.

Sea $\mathcal S h$ el perfil con $(\mathcal S h)_i=h_{i-1}$. El máximo parcial y el valor ordinario se definen por
$$
 \begin{aligned}
 R(h,p,q)&=\max\{\max_{i\ {\rm izq}}(h_i+p_i),
                    \max_{i\ {\rm der}}(h_{i-1}+q_i)\},\\
 C&=\max_j(F_j+\theta_j)=\max_i(h_i(u)+m_i).
 \end{aligned}
 \tag{V2}
$$
En el primer renglón se usa $h=h(u)$ si hay un corte. La regla de clase se calcula **sin** mirar las alturas de entrada. El segundo renglón es independiente del corte. Las diferencias por traslación de un perfil entero se denotan
$$
      G_j(u)=\max_i(h_{i-1}(u)+P_i^j(u)),\qquad
      D_j(u)=G_j(u)-F_j .
$$
Se tiene $D_j(T)=\eta_j(T)$ y $\mathbb E D_j(u)=r$ para todo corte determinista, por igualdad de leyes de los gradientes de $h$ y $\mathcal S h$ e independencia del futuro. Los momentos de $F_j$ a tiempos finitos son finitos al fijar un ancla. Todas las diferencias que usaremos son invariantes por suma de una constante vertical común.

**Deriva al deslizar el corte.** En una marca en $i$, si el corte la deja en el futuro se actualizan $p,q$ por el adjunto $U_i^*$, que suma uno a la coordenada $i$ y propaga el valor antiguo de $i$ por máximo a sus dos vecinas. Si el corte la deja en el pasado se actualiza $h$ por $U_i$. En el ambiente sin la marca definimos
$$
 \mathcal D R=\sum_i \big[R(U_i h,p,q)-R(h,U_i^*p,U_i^*q)\big].
 \tag{V3}
$$
A $T$ fijo y precios fijos, por la fórmula de adición de un punto,
$$
       \mathbb E[R(T)-R(0)]=\int_0^T\mathbb E\mathcal D R(u)\,du .
 \tag{V4}
$$
Los cortes usan el mismo proceso ordinario en todo el intervalo. Para justificar (V4), el máximo cambia al atravesar sólo las marcas que tienen acceso desde su columna o desde la columna trasladada a algún destino, o que alteran una fila por el adjunto. Los índices efectivos del adjunto requieren acceso de $i$ mismo. Los conos completos ampliados una unidad incluyen todas esas columnas y son finitos casi seguramente. En la suma por adición a tiempo fijo bastan las filas vivas y sus vecinas en la losa futura. Los tamaños de los conos tienen todos los momentos a horizonte acotado. Los gradientes previos a un corte determinista tienen colas exponenciales uniformes y son independientes de la losa posterior. Así se puede sumar e integrar en valor absoluto para cada familia finita y precios fijos. La misma justificación vale al integrar precios en un rectángulo acotado.

### 2.1. Cálculo local exacto

Si una clase está vacía, el adjunto preserva esa propiedad y la suma (V3) es cero. Para todas las filas a la derecha se usa la identidad $\mathcal S U_i=U_{i+1}\mathcal S$ y se suma telescópicamente. En la clase izquierda sola los términos son idénticos dos a dos.

Si ambas clases están presentes, sea $k$ la última fila izquierda y $l=k+1$. Escribimos $e=p_k$, $f=q_l$, permitiendo $f=-\infty$ si hay un hueco de inaccesibilidad. Se cumple
$$
 \boxed{\quad
 -\mathcal D R=\Gamma=
 \begin{cases}
   (\max(h_k+1,h_l)+f-R)^+,&e>f,\\
   (\max(h_{k-1},h_k+1)+e-R)^+,&e\le f .
 \end{cases}\quad}
 \tag{V5}
$$
Si falta una clase, $\Gamma=0$. En particular el coste desaparece en un hueco.

Para probarlo escribamos $R=\max_i(h_i+\widetilde m_i)$ donde
$$
 \widetilde m_i=
 \begin{cases}
    p_i,&i<k,\\
    \max(e,f),&i=k,\\
    q_{i+1},&i>k .
 \end{cases}
$$
En las filas vacías se mantiene la convención $-\infty$. Las dos entradas contiguas $k,l$ comparten la misma altura $h_k$ tras trasladar a la derecha. Para una marca $i<k$, formar la lista de $\widetilde m$ tras el adjunto equivale a aplicar $U_i^*$ sobre $\widetilde m$. Para $i>l$ equivale a $U_{i-1}^*$ sobre ella. En efecto una fila que recibe un máximo de su propia clase sigue en ella, y las filas antes vacías que reciben ese máximo adoptan la misma clase. En los vecinos de la interfaz el valor combinado en $k$ se actualiza por el mismo máximo. Por tanto, después de cancelar las contribuciones de esos índices, sólo queda el incremento directo de $U_k$ sobre la lectura con $\widetilde m$, menos los dos incrementos de los adjuntos en $k,l$. Poniendo $b_k=\max(h_{k-1},h_k+1,h_l)$, el incremento directo es $(b_k+\max(e,f)-R)^+$.

* Si $e>f$, el adjunto en $k$ convierte $l$ a la clase izquierda, por $p_k>q_k$ y $e>f\ge p_l$ en caso de acceso en $l$. Da el incremento $(b_k+e-R)^+$. El adjunto en $l$ conserva $k$ a la izquierda y da $(\max(h_k+1,h_l)+f-R)^+$. En un hueco este último incremento es cero.
* Si $f\ge e$, el adjunto en $l$ convierte $k$ a la derecha, incluso en empate, y da $(b_k+f-R)^+$. El adjunto en $k$ conserva $l$ a la derecha y da $(\max(h_{k-1},h_k+1)+e-R)^+$.

En cada caso el primer incremento indicado cancela exactamente el directo. Esto prueba (V5). Es importante la diferencia entre la misma columna de los dos perfiles y la traslación del índice en el sumando del adjunto. El signo de (V5) no implica un signo para el integrando (260) de [044].

## 3. El salto que paga cada coste

En un mismo proceso ordinario con la familia de sitios y precios fijada, sea
$$
 M_A(w)=\max_{i:\,p_i(w)>q_i(w)}(h_i(w)+p_i(w)),\qquad
 M_B(w)=\max_{i:\,q_i(w)\ge p_i(w)}(h_i(w)+q_i(w)).
 \tag{V6}
$$
Ambos son no decrecientes en $w$ y no superan $C$ de (V2). Para la primera afirmación, desde un sitio admisible se sigue una ruta óptima hacia el grupo elegido. En el corte siguiente su continuación conserva el precio óptimo para ese grupo. Si perdiera la prioridad de la clase se podría usar la misma primera parte para contradecir la prioridad en el sitio original. Para $A$ basta un empate posterior con $B$ para quedar excluido de $A$, y para $B$ se requiere superioridad estricta posterior de $A$. La altura real de la posición intermedia sólo puede aumentar el valor al cambiar de corte. El mismo argumento vale en los límites antes y después de una marca. No se requiere que $M_A,M_B$ sean finitos en todo tiempo.

Fijemos un ambiente sin la pareja que se va a añadir, y el corte a tiempo $u$. En los dos casos siguientes se mantienen los precios $p,q$ de la losa **posterior** a la pareja. Se mostrará que $\Gamma$ se paga con una de las dos variaciones de (V6) en la segunda marca.

* **Caso $f\ge e$.** La entrada del proceso ordinario de cobro es $h$. Añadimos primero una marca en $k$ y después otra en $l$. Justo antes de la segunda se usa $U_l^*p,U_l^*q$ en los premios. La fila $k$ ya no es izquierda. Toda fila que sigue siendo izquierda lo era antes de aplicar el adjunto y conserva su precio $p_i$, ya que el valor propagado desde $l$ está dominado por el de la derecha. El único aumento previo de altura, en $k$, no contribuye. Por tanto antes de la segunda marca $M_A\le R$. Después, la fila $k$ sí pertenece a la izquierda y vale $b_k+e$. Así $M_A(u)\ge b_k+e\ge R+\Gamma$ cuando $\Gamma>0$.
* **Caso $e>f$ con $\Gamma>0$.** Aquí $l$ tiene acceso y es derecha. La entrada ordinaria de cobro es $\widehat h=\mathcal S h$. Añadimos primero una marca en $l$ y después una en $k$. La primera deja en $l$ precisamente $b_k$. Antes de la segunda el adjunto en $k$ ha convertido a $l$ a la izquierda. Las filas que siguen siendo derechas ya lo eran y conservan sus precios $q_i$. Por tanto $M_B(u-)\le R$, con $M_B$ calculado en el proceso de entrada $\widehat h$. Después se tiene $M_B(u)\ge b_k+f\ge R+\Gamma$.

El uso de dos entradas en esta comprobación es marginal. Para integrar el segundo caso a $u$ fijo se sustituye $(h,\mathcal S h)$ por $(\mathcal S^{-1}h^*,h^*)$, con $h^*$ una entrada ordinaria de equilibrio a ese corte. Ambas parejas tienen la misma ley salvo una constante vertical común, irrelevante para todas las expresiones. La sustitución se hace antes de exigir nada de los relojes anteriores a $u$. De este modo el proceso de cobro de cada orientación se construye desde una única entrada estacionaria en $-1$ y relojes ordinarios posteriores. No se supone que el perfil trasladado en cada corte, continuado con los relojes sin trasladar, sea una trayectoria temporal de equilibrio común a todos los cortes.


## 4. Una lectura elegida entre varios precios

Sea $b$ un sitio terminal fijo y $j_1,\ldots,j_m$ otros sitios, con $m\ge1$ fijo, ninguno igual a $b$, permitiendo repeticiones. Definamos
$$
 x_\nu=F_b-F_{j_\nu}+r(b-j_\nu),\qquad X=\max_\nu |x_\nu|,\qquad
 U=2+T+\max_\nu|b-j_\nu|,\qquad L=\log U .
$$
El objetivo intermedio es
$$
 \left|\mathbb E\left[\prod_{\nu=1}^m x_\nu\,
                  (D_b(T)-D_b(0))\right]\right|
       \le C_{m,K} L^3 \left(\mathbb E X^{m-1}+L^{m-1}\right).
 \tag{V7}
$$
Se entiende $X^0=1$. Esta estimación usa productos de diferencias en el mismo ambiente, sin independencia entre los $x_\nu$ ni con el coste de contactos.

Para un vector $\mathbf z=(z_1,\ldots,z_m)\in\mathbb R^m$ y un subconjunto $J\subseteq\{1,\ldots,m\}$, damos precio cero a $b$ y precio $z_\nu-r(b-j_\nu)$ a $j_\nu$, $\nu\in J$. El valor terminal de cada competidor, menos el de $b$, es $z_\nu-x_\nu$. Los máximos de los grupos incluyen sólo estas lecturas, con $b$ presente siempre. Con esas mismas lecturas y precios formamos dos veces (V2), una con grupo derecho de todos los destinos $\ge b$ y otra con grupo derecho de los destinos $>b$. Escribimos
$$
    K_J=R_{\ge b}^J-R_{>b}^J,\qquad
    K(\mathbf z)=\sum_{J\subseteq\{1,\ldots,m\}}
        (-1)^{m-|J|}\left(\prod_{\nu\notin J}\mathbf1_{\{z_\nu\le0\}}\right)K_J .
 \tag{V8}
$$
A campo futuro fijo, la primera operación traslada las filas cuyo destino ganador está en $b$ o a su derecha, la segunda sólo las de la derecha estricta. Ambas usan la misma prioridad al mayor destino en empate. Esto se sigue de que al comparar los dos grupos siempre se desempata hacia el grupo derecho. En particular $K_\varnothing=D_b(u)$. Trasladar sólo las filas de $b$ en una única operación podría crear un hueco en una de las interfaces. La diferencia en (V8) evita esa dificultad.

### 4.1. Soporte de la diferencia alternada

Sea $\Lambda$ la unión de los orígenes con algún acceso a los destinos $b,j_1,\ldots,j_m$ en la losa futura. Definimos en este corte
$$
 W=2+\max_{\operatorname{dist}(i,\Lambda)\le 6}|\eta_i(u)| .
$$
En los controles ordinarios a corte determinista, $\mathbb P(W>v)\le C_m(1+T)e^{-c v}$ por independencia de la entrada y el futuro y por la suma media de los alcances. En particular $\|W\|_q\le C_{m,q} L$ para $1\le q<\infty$. Para $A\ge1$ usaremos el conjunto
$$
 \begin{aligned}
 \mathcal N_A(\mathbf x)=\{\mathbf z:\ 
      &\min(0,x_\nu)-A\le z_\nu\le \max(0,x_\nu)+A
                 \quad(\nu=1,\ldots,m),\\
      &|z_\nu-x_\nu|\le A\text{ para algún }\nu\}.
 \end{aligned}
$$
Su volumen de Lebesgue es a lo sumo $2m A(X+2A)^{m-1}$, eligiendo el índice de la segunda condición.

En el corte, cada $R$ de (V8) dista a lo sumo $W$ de su valor ordinario $C$, pues reemplaza sólo algunas alturas por la vecina. Si $z_\nu-x_\nu<-4W$, incluir u omitir ese competidor en $J$ no afecta ninguno de los dos $R$. En efecto, en toda fila donde pudiera cambiar el ganador, incluso la mejor opción antes de aplicar la traslación vale a lo sumo $F_b-4W$. Tanto antes como después de suprimir al competidor hay una opción en otra fila de valor al menos $F_b-W$. Si algún competidor en $J$ tiene $z_\nu-x_\nu>4W$, las filas de $b$ no pueden realizar el máximo en ninguna de las dos versiones, y $K_J=0$. Si todos los competidores presentes tienen $z_\nu-x_\nu<-4W$, queda $K_J=D_b(u)$.

Estas propiedades se mantienen con margen $20W$ para cada una de las dos operaciones sobre una sola marca en (V3), tomando $x_\nu$ **del ambiente sin esa marca**. Para comprobarlo, la lectura ordinaria con la marca es la misma en los dos lados del corte y difiere de la original en a lo sumo $W$ por la amplitud en la columna de prueba. Sólo son relevantes columnas de $\Lambda$ o vecinas de ellas. El adjunto puede ampliar los orígenes en una unidad y la marca directa aumenta el módulo de un gradiente en a lo sumo $W$. El error de una traslación individual en los nuevos perfiles es a lo sumo $2W$.

Al sumar (V8), si $z_\nu<\min(0,x_\nu)-20W$, las sumas con y sin $\nu$ se cancelan de a pares. Si $z_\nu>\max(0,x_\nu)+20W$, desaparecen los términos sin $\nu$ por el indicador y los demás por la derrota de $b$. Si todos los $|z_\nu-x_\nu|$ son mayores que $20W$, en cada término $b$ gana holgadamente o queda descartado, según que $z_\nu<x_\nu$ para todo $\nu\in J$ o no. En consecuencia, con
$$
    P(\mathbf z,\mathbf x)=\prod_{\nu=1}^m
       \left(\mathbf1_{\{z_\nu\le x_\nu\}}-\mathbf1_{\{z_\nu\le0\}}\right),
$$
tenemos en cada corte sin marca añadida
$$
  |K(\mathbf z)-D_b(u)P(\mathbf z,\mathbf x)|
       \le C_m W \mathbf1_{\{\mathbf z\in\mathcal N_{20W}(\mathbf x)\}}.
 \tag{V9}
$$
Para la deriva, fuera de esa banda se tiene o bien cancelación individual, o bien el producto $P$ fijo para todos los ensayos multiplicando la deriva de $D_b$. Esta última es cero, pues la suma de ganancias al actualizar la entrada trasladada en $i+1$ coincide con la suma al actualizarla en $i$, y la lectura ordinaria no cambia al mover la marca. Por (V5) resulta
$$
 |\mathcal D K(\mathbf z)|\le
  \mathbf1_{\{\mathbf z\in\mathcal N_{20W}(\mathbf x)\}}\,
     \sum_{J}\left(\Gamma^J_{\ge b}+\Gamma^J_{> b}\right).
 \tag{V10}
$$
La localización de la suma se hace **antes** de separar sus términos en valor absoluto. Si se separaran primero, un precio ausente en un subconjunto podría integrarse en un intervalo infinito.

### 4.2. Extremos y paso a la integral de las derivas

En adelante $B$ también denota el corte numérico de truncación cuando aparece como cantidad, mientras $M_B$ sigue refiriéndose a la clase derecha. Por integración de cada factor, $\int_{\mathbb R^m}P(\mathbf z,\mathbf x)\,d\mathbf z=\prod_\nu x_\nu$, con el signo de cada diferencia. Por (V9) el error al integrar en cada extremo es a lo sumo $C_m W^2(X+C W)^{m-1}$. Para su esperanza se usa la cota cruda $\|X\|_q\le C_{m,q} U$ por suma de gradientes estacionarios. Al truncar $W$ a $B=\lceil C_{m,K}'L\rceil$ con constante suficientemente grande, Cauchy y la cola de $W$ dan
$$
       \mathbb E W^2(X+C W)^{m-1}
        \le C_m B^2(\mathbb E X^{m-1}+B^{m-1})+O_m(1).
 \tag{V11}
$$
El dominio de los precios donde el propio $K$ puede ser no nulo está dentro del producto de intervalos de la primera condición de $\mathcal N_{20W}$, de volumen $\le(X+40W)^m$, con $|K|\le C_m W$. Es legítimo pasar en (V4) de rectángulos acotados a todo el espacio de precios. Para las derivas, cada $\Gamma$ está acotado por $W$ directamente en (V5) usando $R\ge h_k+\max(e,f)$. Por (V10) la integral absoluta de las derivas está acotada a $T$ fijo por el mismo argumento de momentos. Para demostrar (V7) basta por tanto la cota
$$
 \int_0^T\mathbb E\int_{\mathbb R^m}|\mathcal D K(\mathbf z,u)|\,d\mathbf z\,du
              \le C_m B^3(\mathbb E X^{m-1}+B^{m-1}).
 \tag{V12}
$$


## 5. Cobro simultáneo y demostración de (V12)

Separamos los conjuntos $J$, los dos cortes espaciales de (V8) y las dos orientaciones de (V5), en cantidad acotada en función de $m$. En la orientación $e>f$ hacemos primero la sustitución marginal indicada al final de §3, en la misma integral de cada corte y antes de usar información anterior. En ambas orientaciones llamamos $h^*$ a la entrada del proceso ordinario de cobro. Es $h$ si $f\ge e$ y $\mathcal S h$ si $e>f$. Se realiza $h^*$ en la losa $[-1,T]$ desde un equilibrio independiente en $-1$, anclado en cero. Para la segunda orientación el perfil $h$ que aparece en $R,\mathbf x,W$ es ahora $\mathcal S^{-1}h^*$ en el corte. Aún vale la misma ley para el miembro de (V10) que se está integrando. No se ha trasladado ninguna de las marcas del futuro.

### 5.1. Truncación y cambio de ambiente

Sea $i$ el sitio de la primera marca a añadir y $l'$ el de la segunda. Son $k,l$ en ese orden si $f\ge e$ y $l,k$ si $e>f$. Para $\Gamma>0$ ambas filas tienen acceso y distan uno. En el proceso de cobro restringimos a que los gradientes de $h^*$ en la vecindad de radio ocho de $\Lambda$ tengan módulo $\le B$ y a que la cantidad de marcas antecesoras de los sitios $i-1,i,i+1$ en $(u-1,u)$ sea $\le B$. La última condición se puede imponer para todos los $i\in\Lambda$ antes de escoger la interfaz. Las antecesoras son las marcas de listas cronológicas con columnas sucesivas a distancia a lo sumo uno y última columna en esos tres sitios. Su cantidad tiene cola exponencial uniforme. En efecto, la aparición de una marca lejana exige una lista larga en una unidad de tiempo, y en ausencia de ella se usa la cola del conteo de Poisson en la banda local, como en [018] §3.

El fallo de las restricciones tiene probabilidad $\le C_m(1+T)e^{-c B}$ por unión, pues los conos de acceso futuros son independientes del pasado. En la zona de fallo, antes de cualquier cambio de marcas, la integral en los precios de cada término de (V10) se acota por $C_m W^2(X+C W)^{m-1}$. Sus normas de orden dos son a lo sumo una potencia fija de $U$ según $m$. La cota cruda de $X$ es la misma después de la sustitución marginal. Cauchy permite pagar incluso la integral de tiempo con $O_m(1)$ aumentando la constante de $B$.

En el éxito $W\le C B$. Comprimimos las marcas antecesoras de la primera columna hacia el borde anterior de la unidad temporal con factor $1-\delta$, $\delta=1/(B+1)$. Por [018] §3 se preserva el perfil en el corte y queda un intervalo de longitud $\delta$ en silencio en esas tres columnas. El coste de densidad es $\le(1-\delta)^{-B}\le\mathrm e$. En efecto el orden de toda pareja de marcas en columnas iguales o vecinas se conserva y por ello se conserva la familia de antecesoras en la imagen. En caja, cambiando las coordenadas temporales en cada parte de la partición que identifica esa familia, el factor jacobiano es $(1-\delta)^{\#\text{antecesoras}}$. La determinación de la misma parte a partir de la imagen evita sumar multiplicidades. El argumento pasa a la recta porque la familia es casi seguramente finita y la transformación se estabiliza en cajas crecientes. No afectan al cambio de medida la entrada independiente de $-1$ ni los relojes posteriores a $u$.

Tras comprimir, ponemos en $i$ un punto uniforme en $(u-\delta,u)$ y en $l'$ un punto en $u$. La primera marca conmuta con todas las restantes marcas del hueco. El perfil justo antes de la segunda es por tanto $U_i h^*$ y el posterior $U_{l'}U_i h^*$. En el ambiente nuevo denotamos por $F_j'$ las alturas terminales, por $\mathbf x'$ las diferencias centradas construidas con ellas, y por $C'$ el máximo con los precios de $J$ de (V2). La primera actualización cuesta a lo sumo $B+1$ y la segunda a lo sumo $2B+2$ por los gradientes en la vecindad. El cambio entre $h$ y $h^*$ en los orígenes relevantes cuesta $\le B$. En particular
$$
  |x_\nu'-x_\nu|\le C B,\qquad |C'-R|\le C B,\qquad
      \mathcal N_{20W}(\mathbf x)\subseteq\mathcal N_{C_0 B}(\mathbf x')
 \tag{V13}
$$
para una constante fija $C_0$ suficientemente grande. Se puede usar el mismo ancla para comparar $h$ y $h^*$ al hacer estas cuentas. El último máximo $R$ es el parcial anterior al cambio, y para la segunda desigualdad se compara primero con el máximo ordinario de su propia entrada. Los precios no intervienen en esas cotas.

### 5.2. La suma se realiza en una sola trayectoria estacionaria

En el ambiente nuevo, usando la clase $\sigma=A$ o $B$ indicada en §3, definimos
$$
     \widehat M_\sigma(w)=\max\{M_\sigma(w),C'-C_0B\},\qquad 0\le w\le T.
$$
En cada caso con $\Gamma>0$, (V13) y §3 dan
$$
     \Gamma\le\widehat M_\sigma(u)-\widehat M_\sigma(u-).
 \tag{V14}
$$
En efecto antes de la segunda marca $M_\sigma(u-)\le R$, el piso $C'-C_0B$ tampoco excede $R$, y después $M_\sigma(u)\ge R+\Gamma$. Para un $J$ y precios fijos esta variable recortada es no decreciente y su variación total no excede $C_0B$. Esta formulación permite precios reales. No se necesita que los niveles sean enteros.

Para precisar la suma por adición de puntos, antes de la transformación se puede sumar sobre todos los $k$ enteros con el indicador de que $k$ sea la interfaz elegida para los precios del término en cuestión. Se hace la compresión para ese $i$ determinista. Usamos (V13)–(V14), la dominación por $\mathrm e$ y la densidad $1/\delta=B+1$ del tiempo de la primera marca. Se retiene que la primera ha de ser la última de su columna anterior a la segunda. Ya se puede descartar el resto de las restricciones, incluyendo la elección de la interfaz. Al aplicar dos veces la fórmula de adición de un punto en columnas vecinas distintas, la cota queda en el proceso ordinario con las marcas reales. En particular para cada $J$, elección de grupo y orientación, salvo el fallo ya pagado, es a lo sumo
$$
 C(B+1)\,
 \mathbb E\int_{\mathbb R^m}\!
    \mathbf1_{\{\mathbf z\in\mathcal N_{C_0B}(\mathbf x)\}}
       \sum_{u\in\mathcal T}
          [\widehat M_\sigma(u)-\widehat M_\sigma(u-)]\,d\mathbf z .
 \tag{V15}
$$
Aquí $\mathcal T$ son los instantes de las posibles segundas marcas en $(0,T)$ del proceso de cobro, y tanto $\mathbf x$ como $C$ en el recorte y todos los $M_\sigma$ se evalúan en **ese mismo proceso completo**, con los precios del término fijados. Para cada segunda marca y orientación hay a lo sumo una primera posible, la última marca de la columna vecina prescrita que precede a la segunda. La restricción adicional de distancia temporal $\le\delta$ se puede suprimir después de esa cuenta. La suma en (V15) se interpreta primero en columnas finitas y luego por monotonía de los sumandos no negativos. La elección del primer tiempo puede caer antes de cero si $u<\delta$, razón de iniciar en $-1$.

Para cada realización y cada vector de precios, la suma de saltos de (V15) no supera $C_0B$ por monotonicidad, incluso si las interfaces cambiaron de sitio en el tiempo. El indicador de la banda usa la misma $\mathbf x$ en toda la suma. El volumen de esa banda es $\le C_m B(X+C_m B)^{m-1}$. Así (V15) vale a lo sumo
$$
          C_m B^3(\mathbb E X^{m-1}+B^{m-1}).
$$
Se han pagado tres factores de orden $B$, por la densidad de la primera marca, el recorrido del máximo recortado y el ancho de una coordenada de precio. Las otras coordenadas se pagan con momentos de las diferencias terminales. Sumando las posibilidades finitas se obtiene (V12) y por (V9)–(V11) queda demostrado (V7).


## 6. Recuperación de los momentos de equilibrio

### 6.1. La traslación al comienzo del intervalo

Se necesita una tasa en una sola pareja de entradas, $h(0)$ y $\mathcal S h(0)$, con evolución posterior común. Ambas tienen gradientes de la misma ley de equilibrio. Para $D_j(0)=G_j(0)-F_j$ se cumple
$$
      \|D_{j+1}(0)-D_j(0)\|_2\le C(1+T)^{-1/24}.
 \tag{V16}
$$
Esto sigue de [028] v2 (161) con $p=4$, $b=0$ y $U_l$ constante porque la diferencia inicial es $\eta_i(0)$. La suma diádica hasta $1/\lambda(T)$ vale a lo sumo $C\lambda(T)^{3/4}$ y la cola cuesta $C\lambda(T)$, con $\lambda(T)\le C(1+T)^{-1/6}$ por [016] (88). Se obtiene primera norma $\le C(1+T)^{-1/8}$ y se interpola con cuarta norma acotada por las dos marginales. El argumento de (161) usa sólo la coalescencia y la variación, sin estimaciones del tamaño de las sumas de equilibrio.

He aquí una comprobación directa. Dividimos los destinos $[0,N]$ a tiempo $T$ en intervalos de igual antepasado mínimo en la primera entrada. El número esperado de intervalos es $1+N\lambda(T)$. En el intervalo con antepasado $x$ se tiene
$$
 D_j(0)=\max_i\{h_{i-1}(0)-h_x(0)+P_i^j(0)-P_x^j(0)\}.
$$
El máximo para $i\le x$ es no creciente y para $i\ge x$ no decreciente por el cruce de listas, que garantiza los accesos intercambiados. Así la variación en el intervalo es $\le4\max_{0\le j\le N}|D_j(0)|$. En cada borde entre dos intervalos se agrega como máximo el doble de ese máximo. Por la contracción del máximo la variable que aparece se acota por el mayor módulo del gradiente inicial en la unión de los orígenes accesibles, de cola $\le C(N+1)(1+T)e^{-c v}$ a nivel $v$. Tomando $N=\lceil(1+T)^{1/6}\rceil$ y truncando el máximo en $C'\log(2+T)$, la esperanza de la variación dividida por $N$ es $\le C(1+T)^{-1/6}\log(2+T)$. En la cola basta que haya a lo sumo $N+1$ intervalos y se aumenta $C'$. La traslación identifica esa esperanza con la primera norma de una diferencia. Se concluye de nuevo (V16).

### 6.2. Dos bloques

Sea $w_b=1$ para $1\le b\le n$, $w_b=-1$ para $n<b\le2n$ y cero en el resto. Sea $c_0=c_{2n}=1,c_n=-2$, con los otros coeficientes nulos. Ponemos
$$
          Y=F_0-2F_n+F_{2n}=\sum_b w_b(\eta_b(T)-r).
$$
Por inducción sobre los pares $p\ge2$ demostraremos $\|S_n^r\|_p\le C_p\sqrt n\,\log^{3/2}(2+n)$ para todo $n\ge1$. Para $p=2$ el momento de orden cero del paso anterior se toma igual a uno. Fijemos
$$
                 T=(2+n)^{24(p+1)} .
$$
Para cada $b$ del soporte de $w$, la igualdad $\sum_j c_j=0$ y $\sum_j j c_j=0$ da
$$
           Y=-\sum_{j\in\{0,n,2n\}} c_j (F_b-F_j+r(b-j)).
$$
En $Y^{p-1}$ cada monomio es del tipo de (V7) con $m=p-1$. Los monomios con un factor correspondiente a $j=b$ se anulan. En los restantes, $X$ es el máximo de módulos de incrementos centrados de equilibrio de longitud $\le2n$. Por la hipótesis inductiva en orden $p-2$ y la cota $L\le C_p\log(2+n)$ en todas las aplicaciones, (V7) da
$$
 \left|\mathbb E Y^{p-1}\sum_b w_b(D_b(T)-D_b(0))\right|
 \le C_p n \log^3(2+n)
           \left(\sqrt n\log^{3/2}(2+n)\right)^{p-2}.
$$
Al inicio, se resta $D_0(0)$ dentro de la suma por $\sum_b w_b=0$. Por (V16) su norma dos es $\le C n^2(1+T)^{-1/24}$. Por suma de gradientes $\|Y\|_{2(p-1)}\le C_p n$, de modo que
$$
       \left|\mathbb E Y^{p-1}\sum_b w_b D_b(0)\right|
             \le C_p n^{p+1}(1+T)^{-1/24}\le C_p.
$$
Al final $\sum_b w_bD_b(T)=Y$ exactamente. Como $p$ es par se concluye $\|Y\|_p\le C_p\sqrt n\,\log^{3/2}(2+n)$.

En un mismo perfil estacionario se tiene $Y=2S_n^r-S_{2n}^r$. Usando la desigualdad triangular e iterando hacia tamaños mayores,
$$
 \|S_n^r\|_p
 \le \sum_{k=0}^{N-1}2^{-k-1}\|2S_{2^k n}^r-S_{2^{k+1}n}^r\|_p
            +2^{-N}\|S_{2^N n}^r\|_p .
$$
El último término tiende a cero para cada $r$ por ergodicidad espacial de [007] y uniformidad de los momentos de orden $2p$ de los promedios. No se necesita esa convergencia uniforme en $r$. La serie restante es $\le C_p\sqrt n\,\log^{3/2}(2+n)$ al sumar los factores $2^{-k/2}(1+k)^{3/2}$. El control obtenido es uniforme en $K$ y cierra la inducción.

Para el máximo de (V1) se toma un orden par $p'>\max(p,2)$ y se extiende $n$ a la potencia de dos inmediatamente superior $N$. Cada prefijo es suma de a lo sumo un incremento de cada longitud diádica $l$ en la partición correspondiente de $[0,N]$. La norma $p'$ del máximo de los módulos a longitud $l$ es $\le C_{p'}(N/l)^{1/p'}\sqrt l\,\log^{3/2}(2+N)$ por traslación y suma de las potencias. La serie en $l$ es geométrica con exponente $1/2-1/p'>0$ y da (V1).

### 6.3. Relación con (260)–(263)

Para $m=1$ (V7) es el control de
$$
  \left|\mathbb E[(F_b-F_a+r(b-a))(D_b(T)-D_b(0))]\right|
                       \le C\log^3(2+T+|a-b|).
$$
Es válido en ambas orientaciones porque en (V8) se usan las dos divisiones en grupos. El factor constante desaparece por la constancia de la media de $D_b$. La identidad de la adenda A.2 de la revisión de [044] identifica esta cantidad con el módulo de $I_{bb}(T)-I_{ab}(T)$. El término $I_{bb}(T)$ tiene módulo $\le C\log^2(2+T)$ por la variación del segundo momento de $D_b$. Luego $|L_{ab}(T)|\le C\log^3(2+T+|a-b|)$, suficiente en los horizontes polinómicos de §6.2. El argumento deja sin afirmar una cota individual uniforme en $T$ para $L_{ab}(T)$ y no utiliza un signo de (260) a ambiente fijo.


## Adenda A. Vía de una sola competencia desde la recta exacta

**Verificación favorable de la simplificación propuesta por el investigador principal.** Se puede probar (V1) usando una sola variable real de precio y la recta exacta a edad finita, con un paso ulterior a equilibrio. En esta adenda las constantes se mantienen uniformes en el compacto de pendientes. Hace falta atender a la primera unidad del tiempo y a la diferencia entre un logaritmo de $T+n$ y uno de $T$. El último detalle permite aplicar directamente [028] (161).

### A.1. Estimación a tiempo finito

Iniciamos en $h_i(0)=-ri$ y observamos a tiempo real $T>0$. Para $n\ge1$ pongamos $a=0$, $b=n$,
$$
              x=F_b-F_a+rn=-S_n^r(T),\qquad
              L_T=\log(2+T).
$$
Los gradientes a cada edad tienen la cola exponencial uniforme de [010] v2 §2. Además para cada $q<\infty$,
$$
                      \|x\|_q\le C_q(1+T)
 \tag{A1}
$$
independientemente de $n$. Se restan los dos aumentos desde la recta, cada uno controlado por la longitud de la lista máxima hacia su propio sitio. No se usa una suma de $n$ gradientes para esta cota. En el inicio $D_b(0)=r$ exactamente por la pendiente de la recta. Para cada $u$, el perfil a ese tiempo trasladado una columna tiene la misma ley que el original más $r$ por traslación espacial de los relojes anteriores, independientes de la losa futura. Así son válidas las dos orientaciones de §§2–3.

En (V2) usamos grupo izquierdo $\{a\}$ con precio $z-rn$ y derecho $\{b\}$ con precio cero. Escribimos $R_z$ para el máximo híbrido. En (V8) para $m=1$ la expresión queda
$$
     K(z)=R_z-\max(F_a+z-rn,F_b)-\mathbf1_{\{z\le0\}}D_b(u).
$$
Su deriva sumada es $-\Gamma_z$ por (V5), porque las otras dos derivas son nulas. El máximo ordinario es constante en el corte y la traslación total da telescopía. Por (V9)–(V10),
$$
 \begin{aligned}
 |K(z)-D_b(u)(\mathbf1_{\{z\le x\}}-\mathbf1_{\{z\le0\}})|
         &\le C W\,\mathbf1_{\{|z-x|\le20W\}},\\
 \Gamma_z&\le W\mathbf1_{\{|z-x|\le20W\}} .
 \end{aligned}
 \tag{A2}
$$
La variable $W$ tiene cola $\le C(1+T)e^{-c v}$ como antes, pues cada cono por separado tiene tamaño medio $1+2(T-u)$. No se rellena el intervalo entre los dos conos cuando son disjuntos.

Para $p\ge2$ par se integra (V4) con densidad $(p-1)|z|^{p-2}$. Se tiene
$$
       \int_{\mathbb R}(p-1)|z|^{p-2}
             (\mathbf1_{\{z\le x\}}-\mathbf1_{\{z\le0\}})\,dz=x^{p-1}.
$$
Los errores de los extremos y la integral de las derivas sobre $0\le u\le\min(T,1)$ se acotan por $C_p\mathbb E[W^2(|x|+C W)^{p-2}]$ con el supremo de esa esperanza sobre los cortes correspondientes. Con (A1), la cola de $W$ y $B=\lceil C_p' L_T\rceil$ la cota es $\le C_p B^2(\mathbb E|x|^{p-2}+B^{p-2})$. Esta separación de la primera unidad evita comprimir marcas en tiempos negativos inexistentes para la recta a edad finita.

En el resto $1\le u\le T$ se aplica §5 en el proceso ordinario iniciado desde la misma recta. El cambio marginal de la segunda orientación sólo requiere que la ley a tiempo $u$ trasladada una columna difiera por una constante, propiedad ya comprobada. Se comprime en $(u-1,u)$ y las pérdidas de truncación siguen siendo $O_p(1)$ con $B$ de orden $L_T$ por (A1). La banda en (V15) es ahora $|z-x|\le C_0B$ en el ambiente después de la adición de puntos. Su volumen con el peso es $\le C_p B(|x|+C_p B)^{p-2}$. El resto de la cuenta no cambia y se obtiene
$$
      \left|\mathbb E[x^{p-1}(\eta_n(T)-r)]\right|
         \le C_p L_T^3\big(\mathbb E|x|^{p-2}+L_T^{p-2}\big).
 \tag{A3}
$$
En particular las potencias y los momentos que aparecen a la derecha corresponden al **mismo** $n$ y no a un máximo de ventanas de tamaño proporcional a $T$.

Por convexidad de $s^p$ en el punto final $S_n=S_n^r(T)$,
$$
         S_n^p-S_{n-1}^p\le p S_n^{p-1}(\eta_n(T)-r).
$$
Con $x=-S_n$ se puede usar la cota absoluta de (A3). Se suman las esperanzas desde uno hasta $n$. A $p=2$ resulta $C n L_T^3$. Si se conoce el orden $p-2$, la suma está acotada por
$$
 C_p L_T^3\sum_{k=1}^n\left(k^{(p-2)/2} L_T^{3(p-2)/2}
                       +L_T^{p-2}\right)\le C'_p n^{p/2}L_T^{3p/2}.
$$
Tras interpolar por monotonía de las normas, queda
$$
                 \|S_n^r(T)\|_p\le C_p\sqrt n\,L_T^{3/2}
                   \qquad(n\ge1,\ T>0,\ p\ge1).
 \tag{A4}
$$
El mismo estimado vale para el máximo hasta $n$ con la descomposición diádica de §6.2. Esta versión de la demostración no requiere productos de varios precios.

### A.2. Transferencia a la ley estacionaria

Se acoplan en una losa de duración $T\ge2$ una recta de edad previa $T$ y la recta de edad cero. Las entradas son conjuntamente invariantes en gradientes, de media $r$, y se usan relojes comunes frescos. En (161) de [028] v2 §3, la hipótesis de equilibrio de la segunda entrada se usa a través de (160), que requiere el número medio de aristas de cambio de antepasado. La forma en dos ramas sobre cada intervalo de destinos de origen común es determinista para cualquier segunda entrada, y (159) también. Ahora la segunda entrada es la recta exacta fresca. Sus antepasados mínimos cambian en una arista con probabilidad $\lambda_T\le C T^{-1/6}$ por [077] v1 §1 (485) a edad previa cero. La traslación del campo con corrección afín da que el número esperado de cambios en $N$ aristas es $N\lambda_T$. En el límite de caja de (161) el tiempo está fijo y el conteo de listas de [001] v2 §1 da la misma integrabilidad. Se puede usar (161) con esta $\lambda_T$.

En concreto, se toma $b=0$, exponente cuatro, $U_l=C\sqrt l\,L_T^{3/2}$ por (A4) para **todo** $l$ diádico. La suma que controla la primera distancia de los gradientes a edades $2T,T$ es
$$
  C L_T^{3/2}\sum_{l=1,2,4,\ldots} l^{-1/2}
                      \min(1,l\lambda_T)^{3/4}
       \le C' L_T^{3/2} \sqrt{\lambda_T}
       \le C'' T^{-1/12}L_T^{3/2}.
 \tag{A5}
$$
Antes de $1/\lambda_T$ la suma usa la potencia $l^{1/4}$ y después $l^{-1/2}$. No se ha aplicado (161) a una recta de edad positiva en el lugar de la segunda entrada. Tampoco se necesita una estimación de (485) uniforme en esa edad para este paso. El argumento de [077] §1 usa (72) de [013] v2 §1, una envolvente de error lineal arbitrario obtenida por comparación de rectas y (8), sin el control buscado de rugosidad.

Se pueden construir todas las rectas de edades $T,2T,4T,\ldots$ en el mismo pasado de relojes hasta tiempo cero. Sumando (A5) se obtiene a cada arista un límite en primera media con error $\le C T^{-1/12}L_T^{3/2}$. La ley del límite conjunto es $\nu^r$ por [007] v2 (39) para la recta exacta y convergencia en todo conjunto finito. Esta identificación sólo necesita la convergencia cualitativa, mientras la tasa es la de (A5). Al interpolar con la norma $2p$ uniformemente acotada por [010] y la ley límite se obtiene
$$
       \|\eta_i^{\rm eq}-\eta_i^{(T)}\|_p
       \le C_p \big(T^{-1/12}L_T^{3/2}\big)^{1/(2p-1)} .
$$
Tomamos $T=(2+n)^{24p}$ para el orden final $p\ge1$. La suma de los $n$ errores, incluso para el máximo de prefijos, está acotada por $C_p\sqrt n\,\log^{3/2}(2+n)$, y la misma cota resulta de (A4) con la descomposición diádica. Esto da otra prueba de (V1).

### A.3. Comprobación de signo y de fronteras en casos finitos

Como control de (V5), se ejecutó en memoria una prueba pseudoaleatoria con semilla 1975 y 30 000 ensayos sobre 130 columnas. Los dos destinos distaban entre una y cinco columnas en la parte central. Se generaron hasta 189 marcas futuras en las columnas 40 a 89, los precios relativos enteros entre $-8$ y $8$ y las alturas iniciales enteras independientes entre $-14$ y $14$. Se calcularon por separado la suma de diferencias de (V3) y el término de interfaz de (V5), con inaccesibilidad fuera de las filas alcanzadas. Los 30 000 resultados coincidieron. Hubo costes positivos en 332 ensayos con $e>f$, 349 con $f>e$ y 379 con empate. Esta comprobación finita no reemplaza la derivación algebraica ni justifica los pasos de medida o los uniformes.


## Adenda B. Dejar una columna libre elimina una inserción y un logaritmo

**Nueva demostración candidata del 15 de diciembre de 2026, 01:14, Santiago de Chile.** Con el traslado contrario al de (V2), los contactos se pagan por una sola marca real. Desaparece el coste de la compresión. Para todo compacto $K\subset(-r_*,r_*)$ y todo $1\le p<\infty$, la propuesta, con $\ell(t)=\log(2+t)$, es
$$
 \sup_{r\in K,\ T\ge0}
 \left\|\max_{0\le j\le n}|h_0(T)-h_j(T)-rj|\right\|_p
             \le C_{p,K}\sqrt n\,\ell(n),\qquad n\ge1 .
 \tag{B1}
$$
Las dos entradas son la recta exacta y el equilibrio minimizante, con el muestreo ordinario y las convenciones de §1. El argumento para la recta usa la integración convexa de [081] v1 §5. La lectura se desplaza al sitio siguiente, de modo que el coste da el paso de la distancia $n$ a la distancia $n+1$. La adenda A.2 transfiere la mejora al equilibrio. La compresión de [018] y el tratamiento de la primera unidad de tiempo quedan fuera de esta vía.

### B.1. Identidad de deriva con una columna libre

Fijemos $a<b$ y $n=b-a\ge1$. En esta adenda usamos $F_j=h_j(T)+rj$, $x=F_b-F_a$, y las listas de premios al tiempo $u$
$$
       p_i=H_{u,T}(i,a)+ra,\qquad q_i=H_{u,T}(i,b)+rb-z,\qquad z\in\mathbb R.
$$
La clase izquierda gana si $p_i>q_i$, la derecha si $q_i\ge p_i$ con acceso. Por el cruce de §2 están ordenadas. Para $h=h(u)$ definimos
$$
       R=\max\{\max_{i\ {\rm izq}}(h_i+p_i),
                  \max_{i\ {\rm der}}(h_{i+1}+q_i)\}.
 \tag{B2}
$$
Usamos $\mathcal D R$ de (V3) con este máximo. La identidad (V4) sigue válida, pues las posibles columnas de una marca son ahora las filas de acceso o sus vecinas derechas. Si falta una clase, $\mathcal D R=0$, por la misma telescopía de §2 con índices invertidos cuando todas son derechas.

Si ambas clases aparecen, tomemos $k$ última izquierda, $l=k+1$, $e=p_k$, $f=q_l$, con $f=-\infty$ si $l$ no tiene acceso. Pongamos $X=h_k,Y=h_l,Z=h_{l+1}$. La altura $Y$ está ausente en (B2). Sea $R_{\ne j}$ el mismo máximo omitiendo la fila $j$. Definamos
$$
 \begin{aligned}
     A&=\max(h_{k-1},X+1)+e,& \quad A^+&=\max(A,Y+e),\\
     D&=\max(Z+1,h_{l+2})+f,& \quad D^+&=\max(D,Y+f).
 \end{aligned}
$$
Los superíndices en $A^+,D^+$ sólo indican que se ha incluido $Y$. Entonces
$$
 \mathcal D R=\Gamma_1+\Gamma_2,\qquad
 (\Gamma_1,\Gamma_2)=
 \begin{cases}
 \big((Z+f-\max(R_{\ne l},A^+))^+,\ (Y+f-\max(R,D))^+\big),&e>f,\\
 \big((X+e-\max(R_{\ne k},D^+))^+,\ (Y+e-\max(R,A))^+\big),& f\ge e.
 \end{cases}
 \tag{B3}
$$
En particular la deriva es no negativa. Las dos partes se anulan en un hueco de acceso.

Para verificarlo, los adjuntos en $i<k$ se cancelan con la actualización directa en $i$, y los de $i>l$ con la directa en $i+1$. Esto vale en una fila vacía que adquiere la clase de la columna transmisora. Las directas no canceladas en $k,l,l+1$ dan respectivamente los valores $\max(R,A^+),R,\max(R,D^+)$. Si $e>f$, el adjunto de $k$ pasa la fila $l$ a izquierda, descartando $Z+f$, y da $\max(R_{\ne l},A^+)$. El de $l$ conserva $k$ izquierda y da $\max(R,D)$. Restar estos dos valores de los dos directos no triviales da la primera línea de (B3). Si $f\ge e$, el adjunto de $l$ pasa $k$ a derecha y da $\max(R_{\ne k},D^+)$. El de $k$ conserva $l$ derecha y da $\max(R,A)$. Esto prueba la segunda línea, incluyendo el empate.


### B.2. Cuatro comprobaciones con una sola marca

Usamos los dos máximos crecientes (V6) calculados en el proceso de cobro, con los precios de esta adenda y los dos destinos fijos. En todas las comprobaciones los premios $p,q$ corresponden al futuro estrictamente posterior a la marca a añadir. Para $e>f$ usamos la entrada ordinaria $g_i=h_{i+1}$ y para $f\ge e$ usamos $g=h$. En cada caso la marca se agrega al tiempo $u$. Si $\Gamma_j>0$, el salto correspondiente de $M_\sigma$ es al menos $\Gamma_j$.

* Si $e>f$ y $j=1$, añadimos en $k$. Antes de la marca, por el adjunto de $k$, la fila $l$ ya no es derecha. Las demás filas derechas conservan sus precios y estaban a derecha. Con $g_i=h_{i+1}$ se tiene $M_B(u-)\le R_{\ne l}$. Después, la fila $l$ contribuye $Z+f$.
* Si $e>f$ y $j=2$, añadimos en $l$. Antes, la fila $k$ sigue izquierda, y la oferta de $l$ a $l+1$ y el aumento de uno en $l$ dan $M_B(u-)\le\max(R,D)$. Después, la altura ordinaria actualizada en $l$ es $\max(Y,Z+1,h_{l+2})$ y sigue disponible el premio $f$. Así se alcanza $Y+f$.
* Si $f\ge e$ y $j=1$, añadimos en $l$. Antes, por el adjunto, $k$ dejó de ser izquierda y $M_A(u-)\le R_{\ne k}$. Después, $k$ da $X+e$.
* Si $f\ge e$ y $j=2$, añadimos en $k$. Antes, por el adjunto en $k$, la fila $l$ sigue derecha y $M_A(u-)\le\max(R,A)$. Después, la altura en $k$ es $\max(h_{k-1},X+1,Y)$ y se alcanza $Y+e$.

En la primera orientación se realiza $(h,g)$ a $u$ fijo como $(\bar h_{i-1},\bar h_i)_{i\in\mathbb Z}$, con $\bar h$ el perfil de un proceso ordinario iniciado desde la recta. Esto se justifica por traslación e independencia del futuro, salvo una constante vertical común. En la segunda orientación se toma $(h,g)=(\bar h,\bar h)$. La sustitución se hace después de evaluar (B3) y antes de sumar las marcas de cada orientación. No se requiere que $g_i(u)=h_{i+1}(u)$ siga los mismos relojes que $h_i(u)$ en toda la losa.

### B.3. Estimación ponderada y uniformidad en la distancia

Para cada entero par $d\ge2$ afirmamos
$$
    \int_0^T\!\!\!\int_{\mathbb R}|z+r|^{d-2}
                  \mathbb E\,\mathcal D R(u,z)\,dz\,du
        \le C_d \ell(T)^2\,\mathbb E(|x|+\ell(T))^{d-2}.
 \tag{B4}
$$
La potencia cero vale uno. Sea $\Lambda$ la unión de las filas con acceso a alguno de los dos destinos y $W=2+\max_{\operatorname{dist}(i,\Lambda)\le 5}|\bar h_{i-1}-\bar h_i|$ en el corte. De nuevo $\mathbb P(W>v)\le C(1+T)e^{-c v}$ uniformemente, pues se usa sólo la unión de los dos conos. Sean $\bar F_j$ los valores ordinarios compensados desde $\bar h$ y $\bar x=\bar F_b-\bar F_a$. Tienen la misma ley que los originales. En cualquier término positivo de (B3),
$$
         \Gamma_j\le C W,\qquad
         |z-\bar x|\le C W .
 \tag{B5}
$$
En efecto las dos filas $k,l$ tienen acceso y $R\ge\max(X+e,Z+f)$. Para $\Gamma_1>0$ el término retirado es $R$ y el precio del término retirado no supera al del otro. Si $e>f$ se tiene $Z+f>A^+\ge Y+e$, luego $e-f< Z-Y$. Si $f\ge e$, se tiene $X+e>D^+\ge Y+f$, luego $f-e<X-Y$. Para $\Gamma_2>0$ se tiene $Y+\min(e,f)>R$, con la misma conclusión de acotación de $|e-f|$ por $W$. En todos los casos los candidatos $\bar h_k+e,\bar h_l+f$ están a distancia $\le C W$ de $R$, que a su vez dista $\le W$ de $\max(\bar F_a,\bar F_b-z)$ por el traslado de una fila. Esto da (B5).


Fijemos $B=\lceil C'_d\ell(T)\rceil$. Para el evento $W>B$ se integra primero (B5), con cota $C_d W^2(|\bar x|+W)^{d-2}$. La norma de todo orden fijo de $\bar x$ es $\le C_d(1+T)$ por los aumentos de altura desde la recta, independientemente de la distancia. Por Cauchy se paga la integral de tiempo con $O_d(1)$ al aumentar $C'_d$.

En $W\le B$ cada marca de B.2 modifica las lecturas ordinarias en a lo sumo $B$ por la contracción del máximo. Sean $F'_a,F'_b$ las lecturas de la configuración con esa marca, $x'=F'_b-F'_a$ y $C'_z=\max(F'_a,F'_b-z)$. El indicador de (B5) implica $|z-x'|\le C_0 B$. Además cada intervalo que paga $\Gamma_j$ en B.2 está dentro de $[C'_z-C_0 B,C'_z]$ para una constante fija grande $C_0$. En efecto, para $j=1$ termina en $R$ y para $j=2$ en $Y+\min(e,f)$, ambos a distancia $\le C B$ del máximo ordinario con marca y ambos menores o iguales a él por B.2. La longitud está acotada en (B5). Luego se puede cobrar usando el salto de $\widehat M_\sigma=\max(M_\sigma,C'_z-C_0 B)$.

Para cada orientación y cada $j$ se suma sobre $k$ con el indicador de que sea la interfaz. La columna de la marca es $k$ o $k+1$ y determina $k$ unívocamente. Se reemplaza el integrando por el salto recortado en la imagen con el indicador $|z-x'|\le C_0 B$ y se descarta el resto de las restricciones. Mecke convierte esa integral en una suma sobre marcas reales. En la suma, a precio fijo, hay una única trayectoria ordinaria, un único $x$ y una única banda final para cada configuración. Las longitudes cobradas suman $\le C_0 B$ por (V6), aun si el máximo comenzó en $-\infty$. Todos los sumandos son no negativos. La integral queda así acotada por
$$
 C_d B\,\mathbb E\int_{|z-x|\le C_0 B}|z+r|^{d-2}\,dz
       \le C_d B^2\,\mathbb E(|x|+B)^{d-2}.
$$
Esto prueba (B4) y se aplica directamente incluso en la primera unidad temporal. No hay condición de silencio ni pérdida de densidad.

### B.4. Extremos, inducción y equilibrio

Usando $x'=F_{b+1}-F_a$ ahora en los relojes ordinarios, tenemos
$$
           R(T)=F_a+(x'-z-r)^+,\qquad
           R(0)\le F_a+(x-z-r)^+ .
$$
La desigualdad inicial se debe a que al sustituir $h_{i+1}(0)=h_i(0)-r$ en las filas derechas se optimiza sobre una subfamilia de posibilidades. Así (V4), (B3) dan, con $s=z+r$,
$$
     \mathbb E[(x'-s)^+-(x-s)^+]\le
                       \int_0^T\mathbb E\mathcal D R(u,z)\,du .
$$
Ambas variables $x',x$ son centradas. Se integra la diferencia en $|s|\le M$ con peso $|s|^{d-2}$ y se pasa al límite, restando a cada función positiva la expresión $(-s)^++x\mathbf1_{\{s<0\}}$ o la correspondiente con $x'$. Después de la resta cada integrando individual es no negativo e integra a $|x|^d/[d(d-1)]$ o a su análogo con $x'$. Por (B4),
$$
       \mathbb E|x'|^d-\mathbb E|x|^d
            \le C_d\ell(T)^2\mathbb E(|x|+\ell(T))^{d-2}.
 \tag{B6}
$$
Sólo hace falta esta desigualdad superior. El primer paso de cero a uno se controla por los momentos uniformes del gradiente de [010] v2 §2. Al sumar (B6) en $n=b-a$ e inducir de $d-2$ a $d$, se obtiene para todo orden finito
$$
     \|h_0(T)-h_n(T)-rn\|_p\le C_p\sqrt n\,\ell(T)
                   \qquad(n\ge1,\ T\ge0).
 \tag{B7}
$$
Se usa que a orden $d-2$ el miembro derecho de (B6) es a lo sumo $C_d n^{(d-2)/2}\ell(T)^d$.

Se repite la adenda A.2 con (B7) en vez de (A4), sustituyendo en (A5) $\ell(T)^{3/2}$ por $\ell(T)$. La tasa de primera distancia al equilibrio es entonces $C T^{-1/12}\ell(T)$. Con $T_n=(2+n)^{24p}$ y la interpolación con norma $2p$, el error total en un intervalo de $n$ aristas a edad $T_n$ o mayor está acotado por $C_p$. Para edad menor usamos directamente (B7). Queda la cota puntual de (B1) en ambas leyes, y el máximo se obtiene por la misma descomposición diádica de §6.2 en un orden mayor que dos y que $p$.

Como verificación algebraica auxiliar, 50 000 ensayos en memoria con semilla 1977, 100 columnas, hasta 180 marcas futuras en las columnas 30 a 69, $a=45$, $1\le b-a\le12$, alturas y precio relativo en tercios de entero, no mostraron fallos en (B3) ni en los cuatro cobros de B.2. Con tolerancia $10^{-7}$ hubo 277, 241 y 29 primeros términos positivos para $e>f$, $f>e$ y $e=f$, respectivamente. En el segundo término las tres cantidades fueron 328, 302 y 38. Este control no reemplaza los argumentos de uniformidad ni de cambio de medida.

