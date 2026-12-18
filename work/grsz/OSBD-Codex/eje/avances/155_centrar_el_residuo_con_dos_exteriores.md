# Centrar el residuo colectivo en presencia de dos exteriores

**13 de diciembre de 2026.** El precio en módulo de [128, (3)] paga las pequeñas escalas aun cuando tienen una media interior casi determinista frente al test. Al retirar esa media en cada escala se puede reemplazar el término $\ell^{-5/6}$ de [151, (1)] por $1/s_H$.

## 1. Enunciado

En las condiciones de [151, §1], con el mismo test $Y$ de módulo a lo sumo uno y para todo $\epsilon>0$,
$$
 \left|\mathbb E\!\left[Y\left\{
       D_J-\mathbb E D_J-\kappa_D p'(V_J-\mathbb E V_J)
                               \right\}\right]\right|
          \le C_\epsilon\ell^\epsilon q_H(H^{-2/3}+1/s_H).         \tag{1}
$$
El cambio de centro es importante. No se reemplaza la media de $D_J$ por $|J|\kappa_D p$ en (1). Aquí $q_h=h/\ell$ y $s_h=\sqrt\ell h^{1/3}$.

## 2. La parte individual en alturas mayores

En (2) de [151] se puede usar $h_I\le\ell^{2-\zeta}$ en lugar de $h_I\le\ell^{3/2}$. En efecto, repasando [133], la restricción numérica $n\le\ell$ de su §3 se usó para absorber el residuo de orden $p^3$ en $p^2/n$. Ahora $n\le r^{2/3}\le\ell^{4/3}$ y podemos retener una letra más. En las fibras buenas de [151, §2], con $v=n^2/((n+X)(n+Y'))$ como en [133], para $1\le j\le4$,
$$
      \mathbb E_n W_j=v^j(1+O(1/n))+O_A(\ell^{-A}),
                    \qquad |v-p|\le Kp/\sqrt n.
$$
Para $j=4$ la razón de los factores de orden $H_{n-j}/H_n$ es $1+O(1/n)$ por la derivada logarítmica de [05, §5] con los dos totales fijos. Para cada total $X$ la razón de los conteos libres de composiciones es $\prod_{i=1}^j(n-i)/(n+X-i)=(n/(n+X))^j(1+O(1/n))$, y análogamente para $Y'$. La retirada de paredes y la lectura de los relojes se mantienen. En efecto el rango de [131, §2] es $n\le r^{2/3}\ell^{-\rho}$ y la regularidad [132, (6)] usa $n\le M^{2/3}$, sin la restricción $n\le\ell$. Se elige el radio máximo como en [151] y el exponente del radio logarítmico según [133, §3].

Las cuentas de ceros son anidadas, así que los términos de índice $\ge4$ se acotan por $K W_4$, con $K$ polilogarítmico. Para $g_p$ de [133, §2],
$$
  \sum_{j\ge0}g_p(j)v^j=\frac{(v-p)^2}{(1-v)^2}.
$$
Queda $|\mathbb E_n W|\le K(p^2/n+p^4)\le K'p^2/n$, pues $g_p(1)=O(p)$ y $v\le2p$ para $\ell$ grande. Las estimaciones [133, (2)] siguen requiriendo [131, (3)] sólo a radio polilogarítmico. En las puntas de $I$, el error $K(\ell^{-1}+p^2s_{h_I})$ de [133, §4] se absorbe por $K'q_{h_I}h_I^{-2/3}$ para cualquier $h_I\ge1$. Esto prueba la extensión anunciada de [151, (2)].

Por [151, (3)] el segundo precio a retener en el lado derecho de [151, (4)] cuando $r$ es grande es $1/s_r$. La prueba de (3) usa $m=\lfloor r/4\rfloor$ a distancia de las dos puntas, con el alcance de [20, §2] en $m\ge\ell$ y de [134, §1] en $m<\ell$. No necesita la cota $h_I\le\ell^{3/2}$. Aplicando [151, §4] **sin** subdividir las piezas de tamaño superior a $\ell^{3/2}$ se obtiene
$$
 \left|\mathbb E\!\left[Y\left(
         \sum_{i\in J}c_i-\kappa_D p H-\kappa_D p'(V_J-\lambda H)
                          \right)\right]\right|
              \le C_\epsilon\ell^\epsilon q_H(H^{-2/3}+1/s_H).    \tag{2}
$$
En efecto $q_h/s_h=h^{2/3}\ell^{-3/2}$ es sumable en las mitades geométricas con el término mayor como cota, y las piezas de borde se pagan como allí. Aplicando (2) a $Y$ y al test uno se puede centrar por las medias reales tanto la suma como la duración.

## 3. Transferencia de un puntaje con un test de ambos lados

Usamos [12, §1] con el puntaje $Z$ soportado en la banda de $9r$ filas desde $f+1$, cumpliendo [12, (G)] con precio $g_Z$. Para un test $\mathcal Y$ de módulo $\le1$ legible en los relojes físicos hasta $f-m$ **y** desde $f+9r+m+1$ se tiene
$$
     |\mathbb E[\mathcal Y(Z-\mathbb E Z)]|
        \le C_\epsilon\ell^\epsilon g_Z\,s_r/s_m                 \tag{3}
$$
si $m\ge r\ell^{\gamma'}$ y $2m\le\min(f,M-f-9r)$, con los márgenes y potencias fijas de [12]. Sólo afirmamos (3) para los relojes, sin incluir en $\mathcal Y$ ningún segmento canónico.

En efecto, en los datos $\mathcal D_V$ de [12, §4] se fija ya el exterior temporal de ambas caras, incluidos los relojes fuera de la duración de la caja reducida en cada una. Exigimos el tercer test de bondad también en la cara posterior, invirtiendo filas y tiempo. Como en [151, §3] la inversión recupera los relojes en la parte pedida cuando se verifica la regularidad. Se mantiene la desintegración con el mismo último máximo privado y la misma unidad reservada a la derecha. Basta reconstruir todos los relojes que usa el test y asignar cero a datos inválidos. El valor $\mathcal Y_V$ así obtenido no depende de la banda retirada.

El fallo adicional implica disjunción por duplicación en el tercio central de las $m$ filas posteriores al corte en la caja reducida, a déficit $K\sqrt V$. Se completan las cadenas con un prefijo común, por la misma cancelación de tasas que en [12, §4]. La prueba de [12, (14)–(15)] vale en esa banda. Para (15), en ausencia de anclas próximas al corte se usa la disjunción de la canónica y la rival de retorno en una banda cercana. Con las dos anclas, se conserva al usar [08, (4)] el test local de sustitución del arco alrededor del cruce. Este test queda en la cara anterior de la frontera ensayada en el tercio posterior. La primera marca canónica después del corte de reinserción y la convención de último cruce son las originales, sin aplicar reflexión a la elección de la canónica. Se toma la unión de los dos fallos de inversión y de los fallos de piso. Todas las cotas se aplican en la ley reducida antes de elegir el radio. Se mantiene el anidamiento de las informaciones. El resto de [12, §5] usa sólo el módulo acotado del test y su reemplazo por el valor exterior en el radio elegido. El número auxiliar de [12, (2)] es el mismo para el test uno y el indicado, por lo que al restar se obtiene (3).

## 4. Descomposición del residuo

Escribamos $U_J=D_J-\sum_{i\in J} c_i$. Para terminar (1) basta
$$
       |\mathbb E[Y(U_J-\mathbb E U_J)]|
                           \le C_\epsilon\ell^\epsilon q_H/s_H.    \tag{4}
$$
Sea $0<\rho<\min(1/40,\epsilon/20)$. Si $H<\ell^{1+2\rho}$ alcanza [128, (3)] con [138, §1] porque $s_H\le\ell^{5/6+2\rho/3}$. Tomamos desde ahora $H\ge\ell^{1+2\rho}$. Por [128, (1)] en esa misma extensión podemos cambiar $D_J$ por $D^\pi(J)$ con el precio de (4), tanto en la media con test como en la media sin él.

Dividimos $J$ por mitades redondeadas hasta profundidad $\lfloor\log_2(H/\ell^{1+\rho})\rfloor$. Cada hoja $P$ tiene tamaño $r_P\asymp\ell^{1+\rho}$ y las alturas en cada profundidad difieren a lo sumo en uno. En los bloques $P$ no terminales ponemos $X(P)$ igual al incremento de costo al imponer el corte entre los hijos, como en [135, (3)]. En cada hoja se toma $F(P)$ de [10, (7)] con radio $r_P$. Para cada $i$ de esa hoja se usan los radios $r_P,2r_P,\ldots,h_i$, con $h_i$ el mayor de ellos $\le H$. Para cada duplicación se toma $W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}$ de [20, §3]. Con las reglas locales y los topes de [135, §2] (usando $\rho$ como exponente de los topes), en la regularidad se tiene
$$
 D^\pi(J)-\sum_{i\in J}\widehat c_i^{\,h_i}
     = \sum_{P\ {\rm hoja}} F(P)-
        \sum_{P\ {\rm interno}}X(P)-
        \sum_{i\in J}\sum_{h=2r_{P(i)},\ldots,h_i} W_{i,h},         \tag{5}
$$
donde $P(i)$ es la hoja de $i$ y la suma interior duplica el radio. Por [20, (6)] y $H/2<h_i\le H$ la izquierda difiere en primera media de $D^\pi(J)-\sum c_i$ a lo sumo en $K q_H/s_H$.

Señalamos las comprobaciones para (5). Para $X$ usamos la convención de cero en inviabilidad de [15, §2] y buscamos las marcas de los cortes en el bloque ampliado por su altura a cada lado. Hay marcas por [08, (2)], los hijos tienen proporciones acotadas inferiormente y todos los tramos tienen pendiente comparable. La desaparición de los topes en la raíz sigue de [138, (1)] y la variación de $v_2$ en pendientes de los tramos de altura $h$, de error agregado $K q_h h^{-1/3}\le K(1+\sqrt{q_h})$. Las visitas son viables simultáneamente en los tramos, por el control de los huecos de las filas a la escala logarítmica y las duraciones mínimas. En $F$ se usa [135, §2] en tamaños comparables con $\ell^{1+\rho}$. Los errores sobre las excepciones son de potencia arbitraria por momentos.

Cada uno de los puntajes de la derecha cumple [12, (G)] en una banda de $9h$ filas centrada en su soporte, con $h=|P|$ para $X,F$ y $h$ el radio mayor para $W$. Los precios son los de [135, §3],
$$
       g_X=q_h/s_h,\qquad
       g_F=q_h\ell^{-5/6}\le C\ell^{\rho/3}q_h/s_h,\qquad
       g_W=1/(\ell s_h).
$$
Para $F$ los factores de comparabilidad de las hojas conservan los márgenes de [10, (11)]. Para $X$ se usa (TRm) de [02, §2] en la banda, con [138, (2)] en cada vértice requerido. Tal aplicación mantiene sus márgenes, pues el padre ocupa sólo la parte central de la banda. Precisamos que la cota de [138, (2)] viene directamente de [14, (7)] con (H) hasta el tamaño del padre, y admite los dos hijos redondeados. Se cumplen los márgenes de esa prueba en cada caja determinista del recorte, y en [138, (1)] no se requiere que el padre sea una potencia menor que la caja. Para $W$ basta [20, §3]. El mismo tope logarítmico individual se usa en todos los radios. Se aplica [12, (1)] a todas estas reglas pues las bandas caben con márgenes proporcionales en la raíz por $H/M\le\ell^{-c_2}$.


## 5. Suma según la distancia al borde

En una generación de cortes o de hojas sea $h$ el tamaño mínimo. En una generación de radios para $W$ sea $h$ el mínimo radio superior, agrupando por el número de duplicaciones desde la hoja y excluyendo los índices que ya terminaron. En ambos casos todos los tamaños efectivos son comparables con $h$. Agrupamos los puntajes por la distancia de su centro al extremo más próximo de $J$, en intervalos $[jh,(j+1)h)$, $j\ge0$. Hay $O(1)$ términos $X$ o $F$ y $O(h)$ términos $W$ en cada grupo, con precios totales a lo sumo $C\ell^{\rho/3}q_h/s_h$.

Para $j\ge\ell^\rho$ se usa (3) con $m=\lfloor jh/100\rfloor$ y $\gamma'=\rho/2$. Sobran filas entre la banda y los dos exteriores del test aun descontando las anchuras de los soportes, y $m\le H$ da los márgenes de la raíz. Se obtiene el factor $C(j+1)^{-1/3}$ en el precio. Para los demás $j$ se usa [12, (1)] y la desigualdad triangular, que admiten el mismo factor con pérdida $C\ell^{\rho/3}$. Con el exponente auxiliar de las comparaciones a lo sumo $\rho$, el total por generación está acotado por
$$
      C_\rho\ell^{2\rho}\frac{q_h}{s_h}
         \sum_{j\le H/h}(1+j)^{-1/3}
          \le C'_\rho\ell^{2\rho}\frac{q_H}{s_H}.
$$
La suma de las generaciones pierde sólo un logaritmo. Esto prueba (4) y con (2) da (1). El argumento no estima el término constante del residuo, precisamente la cantidad que se está calculando a través de las diferencias mixtas.
