# Revisión independiente de [221] · Contactos breves en el paisaje

**14 de diciembre de 2026. Dictamen favorable para (1)–(3) en la versión ae531f966aac0676 de [221](221_contacto_breve_del_paisaje.md).** La cota se obtiene con el lema (ContactoDoble) del tomo VIII, cap. 175, y la sustitución de [221, §5] en su prueba. Las dos observaciones que hice sobre la primera versión ed233f24c82cc7e9 quedan resueltas. La localización citada en la cadena de 175 usaba indirectamente la transferencia desde densidad fija y una malla prefijada de orígenes podía omitir una entrada puntual irracional. Verifiqué el argumento nuevo de los dos orígenes y las proyecciones del §4. No encuentro otra brecha.

## 1. Cuantificadores y curvas

La ley es la de un paisaje dirigido. La cota es uniforme para cada elección determinista de los datos admitidos. Si los datos son aleatorios basta que, fijado todo el vector, se conserve la ley del paisaje en la losa correspondiente. La independencia conjunta lo asegura. La independencia de cada entrada por separado podría perderse al revelar la pareja. Tampoco se toma la probabilidad de una unión sobre todas las posibles entradas de una realización. El ensayo es la **intersección** de unicidad en las cuatro consultas, empate, encuentro central y ausencia de segmento común de longitud $d$ en toda la duración. Condicionar en la unicidad o en el empate requeriría controlar denominadores.

Los máximos en los orígenes se alcanzan por semicontinuidad superior sobre el compacto y tienen valor real. Se puede prolongar cada par de puntas por una geodésica en un único evento de probabilidad uno, por [183, §§1–2](183_curvas_de_accion_casi_maxima_en_el_paisaje.md). El argumento se aplica también a posiciones intermedias aleatorias. Por [188, §2](188_cubrimiento_por_coeficientes_de_las_curvas.md) las restricciones tienen acción aditiva. Cada tramo de un óptimo alcanza el paisaje entre sus puntas y todo prefijo con su precio inicial alcanza el máximo de esa entrada hasta el corte. Una mejora estricta en cualquiera de esos problemas mejoraría la consulta completa.

Para datos fijos, el máximo es Lipschitz en la restricción del núcleo al compacto de orígenes, en norma uniforme. La optimalidad de una curva continua con la punta final dada se lee pidiendo en cada partición de tiempos relativos racionales que el precio inicial más la suma sea al menos el máximo. La continuidad extiende estas condiciones a todas las particiones. Son predicados borelianos aun con precios $-\infty$. La existencia de dos óptimos distintos es una proyección analítica. También lo es la existencia de las cuatro curvas óptimas con las demás propiedades. En efecto el encuentro se comprueba por el mínimo de $|p-w|$ en el intervalo central y para $d\le t$ la ausencia de segmento común equivale a
$$
        \min_{0\le s\le t-d}\ \max_{s\le v\le s+d}|p(v)-w(v)|>0 .
$$
Para $d>t$ esta ausencia es automática. Excluir los casos de multiplicidad en cualquiera de las cuatro consultas da medibilidad en la completación. Para datos aleatorios medibles se parametrizan las curvas en $[0,1]$ y las entradas por sus hipógrafos cerrados en el compacto espacial con ordenadas extendidas. Se puede restar a cada entrada su máximo, que se lee en el hipógrafo. La optimización del precio más el núcleo sobre esos hipógrafos es medible por compacidad y continuidad, y la pertenencia al hipógrafo permite las pruebas por particiones. Esto da la misma argumentación en el producto, con integración por la ley de los datos.

## 2. Prueba de las dos desigualdades

Dos encuentros fuerzan coincidencia entre ellos. Las dos restricciones son geodésicas entre las mismas puntas, de modo que reemplazar una por otra deja cada premio intacto y se aplica unicidad. En cualquier encuentro $u$, cambiar los sufijos conserva la suma de los premios con entrada. Por el empate la suma de las pérdidas en las consultas nuevas es cero, y ambas pérdidas son no negativas. En particular el óptimo de $g,b$ sigue a $p$ hasta $u$ y a $w$ después.

Basta $10d<\lambda$. Si $\lambda^{-1}\le C A^m$ y esto falla, $C A^m q^2\ge 1/(10q)$ y se cubre el caso con la cota trivial. Con $j=\lfloor u/d\rfloor$ las distancias $u-L,R-u$ están entre $2d$ y $3d$, también en un nodo. Así $L,t-R\ge\lambda-3d>\lambda/2$. La coincidencia en uno de los cortes produciría un tramo común de longitud al menos $2d$. Esta parte usa la ausencia de tal tramo en toda la trayectoria, pues un corte puede caer fuera del intervalo central.

Escribo $\alpha=p(L),\ \beta=w(L),\ \alpha'=p(R),\ \beta'=w(R)$. Al mantener los sufijos desde $L$ y reoptimizar prefijos con las entradas intercambiadas, la variación de la suma es
$$
         (F-G)(\alpha)-(F-G)(\beta)\le0 .
$$
La desigualdad usa el empate. Con igualdad, $g,b$ admitiría un óptimo por $\beta$, aunque el intercambio en $u$ ya dio uno por $\alpha\ne\beta$. Al mantener los prefijos hasta $R$ y reoptimizar hacia los destinos intercambiados se obtiene
$$
         (B_b-B_a)(\alpha')-(B_b-B_a)(\beta')\le0 .
$$
Con igualdad $g,b$ tendría un óptimo por $\alpha'$ además del que pasa por $\beta'\ne\alpha'$. Ambas desigualdades son estrictas. Se obtiene (2) sin ordenar entre sí $f,g$ ni imponer distancia positiva prefijada entre los precios o las posiciones.

## 3. Pérdidas polinómicas, cubrimiento y máximo

Se fijan de antemano los grados permitidos en los radios, las duraciones y sus inversas, también $\lambda^{-1}$. En lo sucesivo $K\le C A^C$ puede cambiar. Un requisito de pequeñez $K q^2<1/4$ para un mayorante determinista fijo se descarta en su complemento aumentando la constante final. Verifiqué los siguientes pasos sin suponer control polinómico implícito de constantes en compactos arbitrarios.

* En [183, (2)] basta $M\le C A$, con fallo $O(q^{10})$ por la cola de exponente $3/2$ y $A\ge1+\log(1/q)$. Si $x$ es una posición intermedia y $\ell$ la interpolación recta, la identidad [183, (3)] da
$$
        (4/t)|x-\ell|^2\le K(1+\log(2+|x|))^{2/3}.
$$
Para duraciones pequeñas se usa que $h^{1/3}|\log h|^{2/3}$ es acotado en $(0,1]$. Para las restantes y las demás coordenadas las potencias fijas de $A$ bastan. Mayorando el factor con $x$ por $C(1+|x|)$ y resolviendo la cuadrática resulta un radio polinómico. En particular el argumento no requiere acotar las alturas iniciales.

* En este radio, a longitud $h=t2^{-m}$ el cambio de interpolación en el punto medio está acotado por $K h^{2/3}\log^{1/3}(K/h)$, con $K\ge 2t$. El desplazamiento en un paso de tamaño a lo sumo $5d$ se acota sumando la pendiente inicial por $5d$ y los cambios de cada nivel multiplicados por $2\min(1,5d/h)$. Para $h\ge 5d$ se suma una progresión en $h^{-1/3}$ y para $h<5d$ basta la suma de $2^{-2j/3}(1+j)^{1/3}$ desde el nivel de transición. Queda $K q^2$ pues $\log(K/(5d))\le C(1+\log A+\log(1/q))$. En el radio ampliado, a duración $5d$ el residuo parabólico es de módulo $\le Kq$. La parábola es no positiva y se anula en la diagonal. Esto da exactamente el techo general y el piso diagonal de §3.

* Para $B_b$ tomé [87, §6, antes de (11)](87_tasa_del_campo_en_un_dominio_creciente.md). La cola gaussiana del incremento del residuo en unidades de raíz de distancia es uniforme en la duración. Para cortes admisibles deterministas y vecinos de malla el costo total se acota por
$$
       K q^{-3}\sum_{m\ge0}2^m\exp(-c C_1^2(A+m)^2)=O(q^{10})
$$
eligiendo $C_1$ grande. El radio y la lista de cortes se habían fijado antes. Para $l=K_1q^2\le1/4$ con $K_1\ge1$, el nivel $m_0=\lfloor\log_2(1/l)\rfloor$ requiere un número acotado de enlaces para dos puntos a distancia $\le l$. El resto se controla por aproximaciones sucesivas y continuidad. La suma es $\le C\sqrt l(A+m_0+1)\le Kq$. La derivada de la parábola queda acotada por $K$ al tener $t-R\ge\lambda/2$.

Las cuatro posiciones distan a lo sumo $K q^2$ del punto de encuentro. Se elige $K_1$ por ejemplo ocho veces el correspondiente mayorante, aumentado a uno, antes de fijar la tolerancia de (3). Con paso $l/2$ basta el último nodo $z$ a la izquierda o en el mínimo de las cuatro posiciones. Se cubren así por un intervalo $I=[z,z+l]$ de una lista determinista de tamaño $\le K q^{-2}$. La ventana $[z-1,z+1]$ cabe en el radio ampliado. Se necesitan a lo sumo $K q^{-3}$ índices temporales.

Para $J=F$ el óptimo hacia $b$ usa el par $(\beta,\beta')$ y para $J=G$ usa $(\alpha,\beta')$ por el intercambio en $u$. En ambos casos, denotando ese par por $(x,x')$, se obtiene
$$
 \begin{aligned}
 M_{i,b}&=J(x)+P(x;x')+B_b(x')
                \le\sup_I(J+B_b)+Kq,\\
 M_{i,b}&\ge J(v)+P(v;v)+B_b(v)
                \ge J(v)+B_b(v)-Kq \qquad (|v-z|\le1).
 \end{aligned}
$$
La primera línea usa sólo el módulo de $B_b$ y el techo de $P$, la segunda usa la opción diagonal. Esto prueba (3) con un aumento fijo del mayorante. Es importante tenerlo para ambas entradas porque sólo después de ver las posiciones se sabe que al menos una de $F-E,G-E$ varía en $I$, por (2). El segundo núcleo aporta en esa misma celda la variación de $B_b-B_a$.

## 4. Qué se importa del tomo VIII

Cotejé el [tomo VIII, caps. 173–175](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, y los [dictámenes de §§4–5 y 14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111, favorables para esos lemas. En la notación de (ContactoDoble), para cada $j,z$ prefijado tomo $r=q$ y
$$
 \begin{aligned}
 P_1(x;v)&=\mathcal L(x,0;v,L),&
        f_1&=i\in\{f,g\},&x_1&=-A,\\
 P_2(x;v)&=\mathcal L(v,R;x,t),&
        f_2(b)&=0,\quad f_2(x)=-\infty\quad(x\ne b),&x_2&=a .
 \end{aligned}
$$
Se amplía el extremo izquierdo $x_1$ junto con el radio si procede. Las entradas tienen todo su soporte efectivo a la derecha de la respectiva referencia, en sentido amplio. Se admiten precios arbitrarios y no se necesita que la referencia tenga precio finito. Las hojas son independientes para estos cortes. La simetría de [Dauvergne y Virág, prop. 14.1, (14.1)–(14.2)](https://arxiv.org/pdf/2104.08210#page=108) es conjunta como funciones y permite la transposición **sin cambiar signos**. De ese modo el segundo perfil y la segunda referencia son $B_b,B_a$ en el orden requerido. En duración $s$ se usa $s^{1/3}\mathcal S(s^{-2/3}x,s^{-2/3}v)$, incluida su parábola.

El enunciado de 175 admite $l\le K_1q^2$, tolerancia $K_2q$ y datos acotados por $K_0$, con pérdidas polinómicas para grados fijos de los tres mayorantes. Aquí $L,t-R$ y sus inversas cumplen ese requisito. No se aplica el lema a una celda condicionada a contener el contacto. El evento bueno de [221] está contenido en la unión de las pruebas de 175 sin condicionamiento, cada una de costo $\le Kq^7$. Incluso si las celdas están fuertemente correlacionadas,
$$
          O(q^{10})+2(Kq^{-3})(Kq^{-2})(Kq^7)\le C A^C q^2 .
$$

### Control del alcance de 175

Leí además los [caps. 147–149 del tomo VII](../../avances/objetivo_2/manuscrito_campo.md), ea8937ae2dd7e102, y el [cap. 137 del tomo VI](../../avances/objetivo_2/manuscrito_transiciones.md), a0da8684f2b35614. Los controles de [campo, §§1 y 13](../../avances/objetivo_2/campo/revision.md), 548dcfc40482d334, y [transiciones, §§5 y 11](../../avances/objetivo_2/transiciones/revision.md), db08b4504da6a6e4, son favorables tras el refuerzo de brecha en 148 §3, presente en el texto usado. Verifiqué dónde intervienen las potencias de $A$ y los condicionamientos de 175.

1. En duración uno, la invariancia de la pareja de horizonte reanclada bajo evolución por la misma hoja independiente se aplica a derivas $-D,D$ por [Busani, Seppäläinen y Sorensen, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7) y la representación de [Dauvergne y Zhang, (16) y teorema 2.9](https://arxiv.org/pdf/2412.13032v3#page=15). Para duración $s$ la varianza por unidad espacial continúa siendo dos y la deriva positiva pasa a $d_j=D s^{-1/3}$. En la representación de 147 §2 el hueco es exponencial de tasa $d_j$, independiente de los incrementos futuros de los dos conductores. El pasado de incrementos del horizonte superior es independiente de ese par de datos en conjunto por la reversibilidad de [30, §2](30_caras_brownianas.md). Por eso se pagan los dos aumentos a costo $\le d_j(C\sqrt l+2d_j l)\le Kq$ cada uno y el techo hacia atrás a costo $Kq$ por reflexión de la suma de varianza cuatro y deriva $-d_1-d_2$. Al retroceder, sustituir cada perfil por su cota superior en el orden de incrementos disminuye la suma de incrementos. Es un ensayo necesario. La independencia de estos tres ensayos se usa con la ley original de las representaciones, sumando el fallo del acoplamiento aparte.

2. Hacia la derecha, a $q,A$ y datos fijos, las dos aproximaciones brownianas se hacen independientes. Al trasladar cada referencia al origen de las líneas, las entradas efectivas son no negativas y para $m$ grande preceden todas las salidas. Se satisfacen la normalización y la restricción de [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309#page=3) y [proposición 4.1](https://arxiv.org/pdf/1812.00309#page=23). Sólo se necesita preservar el núcleo que termina en la primera línea. La segunda se usa dentro de la familia ordenada por la partición del último salto de 149 §3. En el primer aumento de nivel $\varepsilon>0$ el precio coincide allí con el de terminar en la segunda línea. Las dos paradas se leen por separado en cada pasado. El éxito del ensayo izquierdo con ambas paradas finitas es medible en los pasados detenidos, también al redondear hacia arriba. Los módulos en la comparación con los máximos se usan para inferir un ensayo necesario en los tiempos relativos a cada parada, sin imponerlos como condición del pasado.

3. En 174 la regularidad se pide globalmente antes de partir por paradas y brechas. El número de ventanas de la malla hasta escala $q^4$ es polinómico en $1/q$ puesto que $A\le1/q$. El umbral de $m$ puede depender de $A,q$, pero el error se cobra una sola vez y es uniforme en las listas de paradas. En cada uno de los hasta tres tramos de la partición común, la desintegración fija puntas y pisos en tiempos determinados por la parte del pasado. En el caso de separación grande se conserva el margen $(2+\log^2(2+\lceil 1/q\rceil))K_1\sqrt{t-s}$ requerido por 148 §3. Elegir el exponente de $b=A^{-M}$ después del de $K_1$ permite ese margen. Los factores de descondicionar son acotados para todo $K_1\ge1$. En 173 la potencia cuatro sale de las seis diferencias del determinante al dividir por los dos órdenes internos. La restricción inicial a una fracción $A^{-m'}$ de cada duración en la comparación con Dyson cuesta sólo una potencia de $A$. Con $h=Kq$ el producto de los factores de 174 §3 se acota por $K h^4/(h^2+b)^2\le K' q^4$. Para $b<q$ basta la cota trivial al ampliar la potencia de $A$. Los fallos pueden ser $O(q^p)$ con $p>7$.

4. Así se tiene un factor $Kq^4$ multiplicando la probabilidad del evento de los pasados, más el error global. La continuidad y Fatou permiten refinar las paradas redondeadas sin pagar el tamaño de las listas. El paso de las condiciones estrictas a las aproximaciones usa el límite inferior para abiertos. Para acotar la probabilidad de los pasados se usa el límite superior para el cerrado que conserva ambos aumentos $\ge\varepsilon$ y el techo izquierdo. Ahí se aplica el costo $Kq^3$ en la ley límite. Recién después se envía $\varepsilon$ a cero. Esto evita asumir independencia entre los ensayos finales de las dos direcciones o uniformidad de la convergencia de DOV al variar los precios.

## 5. Localización nueva, $K_0$ y ausencia de circularidad

La objeción a la primera versión estaba en la genealogía del resultado de paisaje. El cap. 147 §3 usaba (TechoRecta) y (CajaAiry) del [cap. 118, §§1–3](../../avances/objetivo_2/manuscrito_aire.md), 31f9e2d4e7c4f4da. En esa fuente la deducción para el paisaje pasa por OSBD en una dirección interior, (CU) y (Paisaje) del [cap. 31](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285. Aunque el proyecto superior desarrolle por separado la curvatura, atribuir la prueba íntegra a resultados continuos requería eliminar ese paso.

En la nueva versión, si $K_0^{\rm orig}\ge1$ acota las duraciones, sus inversas, las referencias, los soportes y $|z|$ en el enunciado de 175, basta tras reescalar tomar
$$
             K_0=4(1+K_0^{\rm orig})^{5/3}
$$
para las coordenadas en duración uno. En efecto se multiplica cada posición por $s^{-2/3}$, también los dos extremos $z\pm1$ de la ventana, y hay margen incluso para restar la referencia. La multiplicación de precios por $s^{-1/3}$ no lleva ninguna condición sobre su tamaño. El $K_0$ de [221, §5] está expresamente en estas unidades. No se necesita restringirlo a un polilogaritmo de $1/q$.

Para cada destino extremo $y$ fijo la marginal de la entrada de horizonte es browniana de varianza dos y deriva $\pm D$, independiente de la hoja. La ley del origen en [215, (2)](215_igualdad_exacta_de_dos_equilibrios.md), 6aad5ec8b4fae4f6, usa $s=1,\ \zeta=\pm D/2$. Al completar el cuadrado se obtiene el vértice $m=y\pm D/2$. Con $x=m+v$, el proceso corregido por la parábola tiene la ley de la sección corregida hacia cero por [166, (1), §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md) con parámetros $(1,0,m,y-m)$. También basta la estacionariedad de la sección de [87, §6]. Los incrementos brownianos reanclados en $m$ tienen la misma ley sin deriva una vez extraído el término lineal. Esto da $m+\mathcal Z$ para el origen, marginalmente. En [214, §4](214_evolucion_estacionaria_y_trayectorias.md), e8362fb6030059d2, basta la unicidad en el corte inicial. Dados dos posibles maximizadores separados, se puede interponer un intervalo racional positivo. La diferencia entre los máximos de los lados lleva el incremento gaussiano independiente en ese intervalo y por tanto no tiene átomo en cero. Se agotan compactos e intervalos. Cada valor de $D,y$ es determinista en la prueba correspondiente, aunque varíe entre pruebas. No se requiere una estimación discreta de [214] ni la coincidencia de [215, (1)].

En la definición de $\mathcal Z$ la existencia y la cola se controlan simultáneamente como en la nueva §5. La reflexión en radios $2^j$ a nivel $C u 2^{3j/4}$ cuesta $C\exp(-c u^2 2^{j/2})$ y da, con el intervalo unitario, la envolvente browniana indicada. En $M\le u$ y bajo esa envolvente, la diferencia del valor en $x$ con el de cero es a lo sumo
$$
       -x^2+C u\left(1+|x|^{3/4}
                            +\log^{2/3}(2+|x|)\right).
$$
Para $|x|\ge u$ y $u$ suficientemente grande la fracción positiva dividida por $x^2$ es $O(u^{-1/4})$. Esto prueba la cola $C e^{-c u^{3/2}}$ y, por agotamiento, la coercividad. Tomando $u=C_p A$ y $D/2>2K_0+u$, el origen positivo en el extremo izquierdo es mayor que $K_0$ y el negativo en el derecho menor que $-K_0$, salvo probabilidad $O(q^p)$ por unión. Basta $D=C'_p(A+K_0)$, polinómico a todo grado fijo. No se usa independencia de esos orígenes. Al volver a las duraciones originales $D s^{-1/3}$ sigue siendo polinómico.

La desigualdad cuadrangular resulta del cruce de las geodésicas con puntas invertidas y el intercambio de sufijos. Una vez que hay un ganador del horizonte superior a la derecha de todos los soportes en la salida izquierda, en cada salida posterior hay un ganador al menos tan a la derecha por esa desigualdad. En cualquier par de salidas, comparar el ganador superior de la primera con el ganador de la entrada compacta de la segunda da la cota superior de incrementos. Se invierten las elecciones para la inferior. El orden entre la referencia y la entrada compacta usa sólo la posición de sus soportes. Se conserva así (Emparedar) de 147 en toda la ventana.

Por tanto la sustitución corta la dependencia en 118. Las remisiones del cap. 137 a [76](76_traslacion_de_la_hoja.md) y [31, §2.1](31_pisos_en_el_maximo.md) son anteriores y conciernen a la representación browniana y a Dyson. No se toma del cap. 177 la comparación discreta ni se invoca coalescencia para probar la probabilidad de contacto breve. La estimación obtenida pertenece al paisaje y no requiere constantes cuando $c\to0$. No proporciona por sí sola una cota para consultas seleccionadas con los relojes, empates aproximados o transferencias bajo sesgo por masa o por evento.
