# Primera variación sobre núcleos completos bajo las cuatro pruebas

**13 de diciembre de 2026.** Sustituimos las hipótesis de soporte, amplitud e independencia exacta en [35] por las de [39]. Los núcleos que dan las leyes de las series no tienen pares prohibidos. La prueba conserva el factor de distancia incluso para los errores que afectan una sola serie de una partición elegida con las dos caras. Es un resultado **condicional** sobre los núcleos insertados. El ajuste usa [36].

## 1. Enunciado

Las unidades de partida son las de [39, §1], con referencia $p_0(x,y)=-(x-y)^2$. Sean $b_1,b_2$ factores entre $cN$ y $C N$, $0<c<C$ fijos. Usamos dos franjas libres independientes con los perfiles resultantes
$$
            H(x)=b_1 H_0(x/b_1^2),\qquad
            C_r(x)=b_2 C_0(x/b_2^2),
$$
donde $H_0,C_0$ son las caras de [31, §1] en sus propias unidades. Usamos $C_r$ para evitar confusión con constantes. Los soportes de las dos entradas están en compactos fijos de esas coordenadas. Los números de filas de ambas franjas son suficientemente grandes según $N$. Todas las estimaciones son uniformes en esas entradas. Si son aleatorias se fija su valor de antemano. Los núcleos cambiados conservan cada uno su ley al fijar las dos franjas y las entradas.

Sean $p\ge1$, $0<\sigma\le1/2$ fijos. Tomemos
$$
 N^{-1/2}\le\epsilon\le N^{-\sigma},\qquad
 L=\epsilon^{-2},\qquad 0<\rho_0\le\rho<\sigma/10,\qquad
                 \min(h,H_*)\ge 100(p+10)/\sigma .              \tag{1}
$$
Se usa $H_*$ para el exponente de fallo llamado $H$ en [39, §2]. El intervalo $I$ de observación tiene puntas en $L\mathbb Z$, longitud $\le K N^2$, donde $K$ denota factores polilogarítmicos en $N$, y margen
$$
 \Pr\left\{\max_{\{x\in I:\ {\rm dist}(x,\partial I)\le 3N^2\}}Y(x)
                        \ge\max_I Y-2/\epsilon\right\}\le N^{-A},
           \qquad Y=H+C_r,                                     \tag{2}
$$
con $A$ suficientemente grande fijo según $p$, por ejemplo $100(p+10)$. Esta condición se obtiene tomando un intervalo simétrico suficientemente amplio. En efecto por [DOV, Lema 9.3] y el orden de trayectorias, el punto de unión de dos ambientes libres de alturas comparables en las mismas unidades físicas se localiza. Para el margen de valores, incluso sin esa identificación de los dos ambientes, basta la cota parabólica compacta de [36, (4)] a escala uno, con ventanas de tamaño polilogarítmico en $N$. Se traslada al modelo browniano por [DOV, Teo. 1.3] con $N$ fijo primero, absorbiendo una tolerancia uno en los valores. En el origen se ensayan los máximos de los dos datos de entrada. En las dos franjas marginales se paga una pérdida cuadrática que domina el error polilogarítmico tomando las puntas a una potencia suficientemente grande del logaritmo por $N^2$. Aquí se puede usar directamente [DOV, Prop. 10.6], con logaritmo del tamaño de la ventana y parámetro de cola una potencia de $\log N$. Las referencias [DOV] son a [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309).

Sean $Q,P$ sistemas de leyes de núcleos invariantes por traslación simultánea, en las condiciones de [39] con las cuatro pruebas de tamaño $e$ y las hipótesis de una sola ley de §2 de esa nota. Basta que valgan en $I$ y sus subintervalos para todo diámetro entre uno y $\max(1,|I|)$ o bien hasta $K' N^2$ con $K'$ suficientemente grande. Para definir las constantes de [34] tomamos en cada longitud entera $l$ la ley de
$$
                  D(u,v)=\epsilon K_J(Lu,Lv),\quad
                        0\le u,v\le l,\qquad J=P,Q ,             \tag{3}
$$
donde $K_J$ es una muestra del núcleo de ley $J$. Se usa un $\delta$ pequeño según $p$ como en [34] y [35]. Se pueden dar por separado las leyes para $lL>|I|$ sin pedir consistencia, requiriendo en ese caso la cota de [34, (1)] con $d=e\epsilon^{1-2p}$ y $\alpha=p$. Supongamos que para estas leyes de celda se cumple el ajuste [34, (6)]. Entonces para todo umbral $z$,
$$
      \left|\Delta\,\mathbb E_{\rm caras}
       \big(H\star K_J\star C_r-z\big)_+\right|
                 \le K e\,\epsilon^{-2p-2}N^{-2}.               \tag{4}
$$
Las estrellas restringen los dos argumentos a $I$. El signo de $\Delta$ es $Q-P$ y se interpreta como en [39].
## 2. La geometría una vez fijados los perfiles

Trabajamos en las unidades de partida hasta §5. Escribamos $B=\delta/\epsilon$, $Y_*=\max_I Y$ y $R=\max(1,|I|)$. Bajo (2) con $N$ grande, $|I|>6N^2$. Para cada nivel $t$ las celdas libres son las de longitud $L$ en la malla indicada con $\max Y\le t-B$ en la celda. Como en [35, §2], las series son las componentes de celdas restantes por adyacencia. Se impone la condición $t\ge Y_*-B$.

Salvo fallo arbitrario en potencias de $N^{-1}$, se tiene, para $x,y\in I$ y $a=|x-y|$,
$$
 \begin{split}
 H(x)+C_r(y)-(y-x)^2
          &\le \min(Y(x),Y(y))+K\sqrt{1+a}+Ka/N-a^2\\
          &\le \min(Y(x),Y(y))+B/20-a^2/2.                      \tag{5}
 \end{split}
$$
La primera cota resulta del encierro [30, (1)] por movimientos de varianza dos con derivas de tamaño $\le K/N$. Basta la unión polinómica sobre intervalos de puntas enteras ampliados una unidad en ambos extremos y reflexión. Para la segunda el supremo del término excedente sobre $-a^2/2$ es polilogarítmico y $B\ge\delta N^\sigma$.

Para una partición fija impuesta por $t$ con $t\ge Y_*-B$, todo par que toque una celda libre cuesta en altura determinista a lo sumo $t-19B/20$. Todo par que cruce entre series distintas cuesta a lo sumo $Y_*+B/20-L^2/2$, pues hay una celda libre intermedia. También
$$
                   Y_*\le m(H,C_r)\le Y_*+B/20 .
$$
Para un lado de una serie, es decir, el intervalo de todas las celdas anteriores o todas las posteriores, las mismas cotas de supresión respecto de $t$ son válidas sin exigir que el lado contenga el punto de máximo.

Las cuatro pruebas de [39] y (1) dan, para $D=B/4$,
$$
           T(R,D)\le C e N^{-20(p+10)},\qquad
           U(R,D/3)+U(R,D)\le C N^{-20(p+10)}.                 \tag{6}
$$
En efecto $R\le N^3$ y $D/R^\rho\ge c_\delta N^{7\sigma/10}$, suficiente incluso tras pagar $R^p$. Se pueden cambiar las fracciones constantes de $B$ ajustando constantes. Para brevedad denotemos por $\pi=N^{-20(p+10)}$.

## 3. Producto auxiliar y comparación signada

Sea $M_J=H\star K_J\star C_r$ y escribamos $F_J(t)$ para su función de distribución con las caras fijas. Sea $\widehat F_J(t)$ cero para $t<Y_*-B$, y en el resto el producto de las funciones de distribución en $t$ de los máximos restringidos a las series por separado, con producto vacío uno. No exigimos que esta función auxiliar sea monótona. La partición en series tiene a lo sumo $1+|I|/L$ cambios en el nivel. Sobre cada clase es fija salvo los extremos, irrelevantes en las integraciones. Afirmamos, en (5),
$$
 \sup_z\left|\int_z^\infty
      \big(F_Q-F_P-\widehat F_Q+\widehat F_P\big)(t)\,dt\right|
                                                   \le C e N^{-6}. \tag{7}
$$

Para $t<Y_*-B$, como el término auxiliar es cero, (C) inferior en los dos extremos de la integral da $\le2T(R,D)$. Se usa $\int_{-\infty}^z F_J(t)\,dt=\mathbb E(z-M_J)_+$. Para $t\ge Y_*+B$ todas las celdas son libres, el término auxiliar se cancela y basta (C) superior. Queda el intervalo intermedio.

Para cualquier clase de partición fija con $Y_*-B\le t\le Y_*+B/2$, hay una serie que contiene un máximo global de $Y$. Suprimir ambas coordenadas en las celdas libres tiene desventaja $\ge D$ por (5). Se cubre el dominio por los cerrados de las series y las celdas libres, admitiendo la doble inclusión en las fronteras en (U). Por (2) de [39], para la diferencia de esperanzas de las pruebas positivas a cualquier umbral se pierde a lo sumo $T(R,D)$. Quedan los grupos de series, con las dos coordenadas en la misma lista de intervalos. Sus huecos son $\ge L\ge\sqrt D$.

Para desacoplar no se requiere una hipótesis de cercanía al máximo de cada serie. Tomamos una serie que contiene un punto de altura $Y_*$. Mientras quede otra, desprendemos de uno de los extremos de la lista una serie distinta de la que se conserva. La sublista restante antes de cada separación permite el valor $Y_*$ y todos los cruces tienen valor $\le Y_*+B/20-L^2/2$. Para este corte se aplica [39, (3)] en la sublista y se usa [39, (6)] con $\pi$ multiplicada por una constante para las alternativas ya separadas. Si hay $j$ series, el costo total está acotado por
$$
                     j T(R,D)+C j^2 F(R)\pi .
$$
Ésta es la variante sugerida en [revisión de 39, §4](revision_39.md). Se ha conservado un testigo determinista global en cada separación. El máximo de todas las series independientes tiene la función de distribución del producto. Por tanto para integrar la discrepancia de diferencias en la clase basta pagar el doble de las cotas de pruebas positivas, evaluándolas en las dos puntas de la intersección con el intervalo de integración.

Para $Y_*+B/2<t<Y_*+B$ en cada clase se paga (C) superior para el máximo completo, y el siguiente argumento para el producto. Si quedan series, para cada una su referencia determinista es $\le Y_*+B/20$, así que al telescopar en las copias independientes se aplica (C) superior, también cuando se sube el umbral con los otros máximos. El costo en cada extremo es $\le j T(R,D)$. Si no quedan series basta la cancelación directa. Todas las sumas de errores, incluidas las particiones, están cubiertas por (6) ya que $j\le N^3$ y $F(R)\le e N^{3p}$. Se obtiene (7).
## 4. La variación en los lados de una serie marcada

Telescopemos $\widehat F_Q-\widehat F_P$ por series, como en [35, §2]. Obtenemos los términos $\mathcal D_i(t)$ de esa nota con la posición $i$ de comienzo de cada serie en la malla de paso $L$. Si $t<Y_*-B$ son cero. Para el término integrado $V_i$ con umbral $z$, en las unidades actuales, los cambios de partición dan siempre la cota
$$
                     |V_i|\le C e R^p(1+R)
$$
por (B) e integración por partes en cada clase como en [35, (4)]. Esta cota y la básica de $M_J$ pagan el fallo arbitrario de (5), también en (7) al tomar esperanzas.

Para la mejora [35, (6)] se necesita controlar la variación de los factores que dejan las demás series. Fijemos la posición y longitud de la marcada. Los niveles que la imponen, exigen $t\ge Y_*-B$ y $t\ge z$ forman un intervalo. Las demás series se distribuyen a cada lado. En cada lado afirmamos que, dentro de ese intervalo, la función producto de probabilidades de las series respectivas tiene variación acotada por una constante absoluta. Consideremos una clase fija de partición completa en niveles. La ley conjunta de las restricciones a los cuadrados de las series del lado se puede acoplar a copias independientes con probabilidad de diferencia $\le C j\pi$ para $j$ series, por §2 de [39] y (6) de la presente nota. Se desprende una por vez, tomando para la parte restante su envolvente convexa. Se puede sumar el error en variación total de las leyes por la desigualdad triangular y usar el acoplamiento maximal en el espacio de restricciones.

Para todos los niveles de la clase a la vez, bajo ese acoplamiento y $\|K_J-p_0\|\le D/3$ en la versión con un solo núcleo, la prueba de las copias coincide con la función indicadora de que el máximo en **todo el lado** es $\le t$. Los pares suprimidos tienen holgura por (5) y el límite $t\ge Y_*-B$, también si no quedan series. El lado vacío se representa por el factor constante uno. Por lo tanto, en esa clase la diferencia del producto de probabilidades con la función de distribución del máximo en todo el lado está acotada en supremo y en variación por $C(1+j)\pi$. En efecto se integran dos funciones indicadoras monótonas de $t$ que coinciden salvo en el mismo evento malo para toda la clase. Los saltos de la diferencia entre clases cuestan a lo sumo la suma de los dos supremos correspondientes, usando límites interiores de cada clase. Los niveles aislados no se necesitan. Al sumar las $\le C(1+R)$ clases queda una cota de variación uniforme, puesto que la función de distribución de todo el lado es la misma en cada una, con variación a lo sumo uno.

Así para una longitud $l$ fija en celdas el producto de los dos lados permite integrar por partes la diferencia en la serie marcada a costo $\le C e(lL)^p$. Al sumar en $l\le K$ se obtiene
$$
                         |V_i|\le K e\epsilon^{-2p}.             \tag{8}
$$
Se requiere aquí el suceso de series cortas de [35, §3], cuya prueba sólo usa los dos perfiles y el tamaño de $\delta$. No se ha cargado la variación de una ley desconocida de la serie marcada.

## 5. Aplicación de las ventanas y calibración

Dividamos argumentos por $L$ y alturas por $\sqrt L=1/\epsilon$. En esas unidades las dos franjas se usan con parámetro $M=N\epsilon\ge\sqrt N$ y factores adicionales $b_i/N$ acotados por arriba y separados de cero. La adaptación de [30]–[31] en [38, §2] permite todos los ensayos de [35] con estos factores. En particular los radios polilogarítmicos se fijan con $\log(2+M)$ comparable con $\log(2+N)$. El margen (2) implica el de [35, (1)]. La condición $t\ge Y_*-B$ es exactamente la de mínimo $\ge-2\delta$ en la variable de [35]. Por (B), para una serie de $l$ celdas la distancia en sus unidades es $\le d l^p$ con $d=e\epsilon^{1-2p}$. Para los $l$ mayores que el intervalo basta la condición adicional de §1, usada sólo en [34].

Las hipótesis de alcance usadas en [35, §§2–3] se reemplazaron por (7) y (8). La cota determinista más burda para clases de niveles es también [35, (4)] en unidades de celda, directamente con $d$ y longitud $R/L$, por las mismas integraciones por partes, incluso para los puentes nuevos. El resto de la demostración de [35, §§4–6] sólo usa los ensayos de cada serie por separado, con producto auxiliar, y el ajuste [34, (6)]. En particular el requisito de dos celdas libres interiores usado al desintegrar los puentes ya separa las series **por la definición del producto auxiliar**. Se obtiene $K d M^{-2}$ en las unidades de celda. Al dividir por $\epsilon$ y añadir (7) y sus excepciones resulta (4).

**Consecuencia para un ajuste nuevo.** Si se parte de un par sin ajustar de tamaño $e$, con las proximidades a la hoja y la pequeñez requeridas en [36, §6] para las leyes (3), se pueden modificar sólo los núcleos $Q$ por una constante $a$ más $b(y-x)$ en las unidades de partida con
$$
           |a|\le C e\epsilon^{-2p},\qquad
           |b|\le C e\epsilon^{-2p-1}.                          \tag{9}
$$
En efecto la constante de [36, (10)] se divide por $\epsilon$ y el término lineal se multiplica por $\epsilon$. Para $N$ fijo y $e$ suficientemente pequeño, en todas las ventanas de diámetro $\le K'N^2$ la modificación es de norma $\le1$. Se conservan (4) de [39] con cambio de constante y el mismo acoplamiento de las restricciones. Tomamos $h'=\min(h,H_*)$ como exponente de las tres pruebas fuertes, que sigue cumpliendo (1), según [revisión de 41](revision_41.md). Por [39, §4] valen las cuatro pruebas con tamaño $C e\epsilon^{-2p-1}$ y cambio de constantes en (1) de esa nota, usando $p\ge1$ y que el cambio en longitud $r\ge1$ es $\le C e\epsilon^{-2p-1}r$. También se satisfacen las pruebas de [34] para las duraciones mayores, modificando de igual modo las leyes auxiliares y pagando en la celda el término lineal por $l$. En consecuencia en (4) se obtiene para el par ajustado la cota
$$
                          K e\,\epsilon^{-4p-3}N^{-2}.           \tag{10}
$$
Si se requiere una lista de proximidades o una pequeñez según $\epsilon$, se fija primero $N,\epsilon$ y se hace tender a cero el tamaño de error. No se asume una tasa para estas condiciones. El precio explícito del ajuste sí importa al elegir posteriormente la escala de dilatación.
