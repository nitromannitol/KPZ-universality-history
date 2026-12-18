# Revisión adversarial de la comparación con una cara larga

**13 de diciembre de 2026. Dictamen favorable a [42, (1)–(5)](42_una_cara_larga.md)**, versión SHA-256 9ef9ca39f203b16145a441d66252a563b363c97c2d419fd299b5623d9d2e25e9. Confirmé también la regla (R5) de la [revisión de 39, §4](revision_39.md). Se trata de implicaciones bajo las pruebas de [39, §§1–2](39_pruebas_de_distancia.md) que se indican en cada paso. La aplicación de [30] requiere controlar la posición relativa de las ventanas. En §5 doy un ejemplo del fallo si sólo se controlasen sus longitudes individuales.

Los §§6–7 proponen dos mejoras para revisión independiente. Con las mismas hipótesis de (4) obtengo una pérdida $K M^{2p\alpha}$, donde $K$ es polilogarítmico. Si la cota de una ley está disponible en los subintervalos y niveles indicados en §7, el cambio de centro cuesta $K E$.

## 1. Cobertura y orden de las separaciones

Trabajo en un intervalo compacto no vacío con las convenciones de [29, §1](29_varias_sustituciones.md). Denoto por $\Phi_b(z)=(z-b)_+$ la prueba, con $\Phi_{-\infty}(z)=z$. Los máximos son reales para perfiles finales no vacíos y su diferencia con la suma de los máximos de los perfiles está acotada por la norma del núcleo.

La función $h_g(x)=\max_y\{p_0(x,y)+g(y)\}$ es finita y continua por continuidad uniforme del costo en el compacto. Si $x$ no está en la unión de los intervalos de entrada retenidos, $f(x)+h_g(x)\le m-D$, pues se alcanzaría el máximo en $y$ y todo par en $\mathcal A_D$ está cubierto. Así $f_0=\min(f,m-D-h_g)$ coincide allí con $f$, es semicontinua superior y cumple $m(f_0,g)\le m-D$. La restricción $f_1$ a la unión cerrada, extendida por $-\infty$, también es semicontinua superior y $f_1\vee f_0=f$. Se procede igual en la otra coordenada usando el perfil original. Esto permite una sola supresión (U), aun con saltos en las fronteras.

Tras eliminar los rectángulos que no tocan $\mathcal A_D$, cada grupo tiene opciones internas finitas y alguno, de índice $i_*$, alcanza $m$. Todo par de entrada y salida de grupos distintos queda fuera de $\mathcal A_D$ por las separaciones en las dos coordenadas. Se cumple el déficit cruzado respecto de $m$. Si en cada paso se desprende un extremo distinto de $i_*$, el grupo restante conserva el mismo $m$ y las mismas desigualdades cruzadas entre sus subgrupos. Cada vez se puede usar el parámetro global $R$, una cota superior de los diámetros, con $D\le R^2$.

Para un máximo $Z$ con sus dos leyes denoto $d(Z)=\sup_b|\Delta\Phi_b(Z)|$. Para dos opciones $X,Y$ independientes dentro de cada ley,
$$
 \Phi_b(\max(X,Y))=\Phi_b(Y)+\Phi_{\max(b,Y)}(X)
$$
y la fórmula simétrica dan $d(\max(X,Y))\le d(X)+d(Y)$ al cambiar una marginal por vez. Si $Z$ es el máximo con núcleo único antes de desprender $X$, (S) da entonces $d(Z)\le T(R,D)+F(R_X)+d(Y)$, donde $Y$ es el máximo aún conjunto de la lista restante. Se itera sobre $d(Y)$, con supremo sobre los umbrales. La supresión inicial, $j-1$ separaciones y la última prueba básica acreditan (1). Esto incluye $j=1$ y $b=-\infty$. Ningún paso necesita estimar la discrepancia entre el máximo inicial y el máximo de todas las copias independientes en una sola ley. Para esa otra finalidad la regla no reemplaza [39, (7)].

## 2. Datos condicionados y oscilaciones

Fijo $I$ y luego $g$. La ley de los incrementos de los auxiliares, su independencia en los dos lados de cada sitio determinista y las probabilidades de fallo requeridas deben valer con ese condicionamiento, antes de imponer (2). El acoplamiento de (2) se puede elegir para la precisión que se usará en todas las uniones de la prueba. Si se cambia de acoplamiento entre cotas basta que la ley de $A,g$ sea la misma.

Los máximos sobre celdas cerradas son medibles por los hipógrafos de [29, §1]. El perfil $G=h_g$ es continuo. La elección de su primer máximo en cada celda es medible, ya que su pertenencia a un segmento inicial cerrado se comprueba igualando el máximo del segmento con el de la celda. En particular, los representantes son deterministas al fijar $g$. Se puede tomar una sola celda si $I$ es más corto que $S$, incluso para $I$ puntual.

Para $x<y$, en (2) se tiene
$$
 L(y)-L(x)-2\ \le\ A(y)-A(x)\ \le\ U(y)-U(x)+2 .
$$
Los dos módulos de movimientos se acotan por reflexión en los intervalos obtenidos redondeando hacia fuera las puntas a enteros y recortando a $I$. Son $O((1+|I|)^2)$ intervalos y la longitud usada para $x,y$ es $\le2+y-x$. Se agrega $K(y-x)/M$ por las derivas y se obtiene (3). Esta condición se puede comprobar con $A$ solo. Para $w(t)=K(\sqrt{1+t}+t/M)$ equivale a
$$
 A(y)\ge \max_x\{A(x)-w(|x-y|)\}\quad(y\in I).
$$
El miembro derecho es continuo en $y$ y el izquierdo semicontinuo superior, así que basta un denso. También la distancia uniforme de dos perfiles semicontinuos superiores es medible mediante las dos inclusiones de hipógrafos trasladados de [revisión de 29, §1](revision_29.md).

## 3. Cuenta gaussiana

En una celda la oscilación de $A$ es $\le K D$ por $S=D^2$, $1\le D\le M$. Si es activa, su representante $z_i$ da $A(z_i)+G(z_i)\ge m-K_1D$. Tomo una de las listas de [42, §3] y renumero sus sitios en orden. El corte en intervalos de longitud $M^2/(1+K_2)^2$ usa $\le1+K(1+K_2)^2$ partes, asignando cada representante a una sola parte. Un salto de $k$ índices de celda garantiza separación $\ge(k-1)S$, también para la última celda truncada. La división en residuos da la separación requerida incluso si dos celdas contiguas habían elegido la misma punta.

Para cada $i$ de la lista defino
$$
 V_j^{(i)}=
 \begin{cases}
 U(z_j)-U(z_i),&j<i,\\
 0,&j=i,\\
 L(z_j)-L(z_i),&j>i .
 \end{cases}
$$
En el acierto de los controles, $A(z_j)-A(z_i)\ge V_j^{(i)}-2$. La actividad de $i$ implica que $V_j^{(i)}+G(z_j)$ alcanza un máximo en $i$ tras elevar sólo esa coordenada en $t=(K_1+2)D$. Se retiran los aciertos de comparación y regularidad para calcular la probabilidad de esta condición necesaria.

Para $s_j=z_{j+1}-z_j$, los incrementos sucesivos del vector elevado son independientes normales de varianza $2s_j$ con medias
$$
 \eta_j=\mu_j s_j+t(\mathbf1_{\{j+1=i\}}-\mathbf1_{\{j=i\}}),
 \qquad |\mu_j|\le K_2/M .
$$
En el lado izquierdo se leen en orden creciente los incrementos del movimiento que corría hacia atrás desde $i$. La independencia entre lados basta para cada $i$ por separado. En particular,
$$
 \mathcal H=\sum_j\frac{\eta_j^2}{2s_j}
 \le \frac{K_2^2}{M^2}\sum_j s_j
       +t^2\sum_{j:\,j=i\ \mathrm{o}\ j+1=i}\frac1{s_j}
 \le 3 .
$$
Las puntas modifican sólo un incremento y en una lista unitaria la suma es vacía. Los máximos relativos dependen únicamente de estos incrementos.

La densidad de la ley trasladada respecto de la centrada tiene norma en $L^q$ igual a $\exp((q-1)\mathcal H/2)$. Hölder da la cota de §3 con la probabilidad del evento $E_i$ bajo un único movimiento centrado para toda la lista. Allí los empates son nulos por la normal no degenerada de cada diferencia. Por tanto $\sum_i\Pr(E_i)=1$ y en una lista de longitud $k$ el precio es $\le e^{3q/2}k^{1/q}$ más los fallos. Hay $\le1+M^3$ representantes y polilogarítmicamente muchas listas. Con $q=\sqrt{\log M}$ se obtiene $M^{o(1)}$. No se necesita que los eventos necesarios para distintos $i$ procedan de un mismo movimiento en el acoplamiento original.

## 4. Diámetro, costos y paso a alturas grandes

Para un par en $\mathcal A_D$, $g(y)$ es finito y $A(y)$ es real. La comparación con $(y,y)$ da $d^2\le D+A(x)-A(y)$ para $d=|x-y|$. Con (3), incluso usando $\sqrt{1+d}\le1+d$, se obtiene $d^2\le2D+C(1+K)^2$ y por tanto $d\le C'\sqrt D$ para $M$ grande.

Si los índices sucesivos en un grupo distan a lo sumo cuatro, en cada tramo interior de longitud $8S$ hay una celda activa entera. En efecto desde el siguiente punto de malla se llega a un comienzo activo en a lo sumo tres pasos completos, mientras el tramo quepa dentro del grupo. Un diámetro $>C D^6$ permite tomar el intervalo de $\lfloor D^4\rfloor S$ indicado en [42], dejando celdas de margen. Se ensayan todas sus posiciones candidatas, fijadas por la malla. Cada par consume $(16S+D^3)$ de longitud, y se pueden disponer $k\asymp D^3$ pares con envolventes disjuntas.

En (2), $J=A^0-L$ es no decreciente y su variación está acotada por el incremento de $U-L$. Sobre el intervalo elegido las derivas cuestan a lo sumo $K D^6/M\le K D^3$, y las dos colas marginales gaussianas permiten la misma cota simultánea tras la unión polinómica. A lo sumo $K D^2=o(k)$ pares tienen variación de $J$ mayor que $D$. Al pasar de $L+G$ a $A+G$ el cambio de cada máximo está entre $\min J-1$ y $\max J+1$ en la envolvente del par. Así en los pares restantes los máximos de $L+G$ difieren a lo sumo en $2D+2$.

Dados los incrementos en los dos tramos, la diferencia de sus máximos de $L+G$ es una constante más el incremento en el hueco, de varianza $2D^3$. El nivel inicial común se cancela. Esta condición cuesta $\le C D^{-1/2}$ y sólo usa los incrementos de la envolvente respectiva, con $g$ fijo. Tras soltar las condiciones sobre $J$ y sobre la actividad, se usa la independencia entre pares y la unión sobre subconjuntos de tamaño $\lfloor k/2\rfloor$. El costo $\le2^k(CD^{-1/2})^{\lfloor k/2\rfloor}$ absorbe toda potencia prefijada y la unión sobre posiciones. No se condiciona en la lista de pares de variación pequeña.

Las envolventes de grupos distintos distan al menos $4S$ y aun tras ampliar a ambos lados por $C\sqrt D$ queda un hueco $\ge\sqrt D$. Cada par competitivo tiene la primera coordenada en una celda activa y la segunda dentro de la ampliación. El diámetro común de las dos proyecciones de un rectángulo es $\le C'D^6$, tomando como mínimo uno. Se aplican (1) con $R=\max(1,|I|,M^2)$ y las hipótesis de §5 de [42]. En particular
$$
 T(R,D)\le C_* e M^{3p-(\alpha-3\rho)h}
 \le C_* e M^{-7p-20},
 \qquad F(R_i)\le C_p e M^{6p\alpha}.
$$
El número de rectángulos está acotado por el de celdas activas. Los fallos se pagan con $eM^{3p}$ por (B), pidiendo por ejemplo $a>3p+10$. Se obtiene (4). El uso de (B) en la ventana grande queda restringido a los fallos. En el cambio de orientación, transponer las coordenadas intercambia los perfiles y reflejar ambas invierte el orden de los dos grupos al mismo tiempo. Los ensayos se transportan con los dominios y las leyes. Al reflejar la cara se intercambian los movimientos superior e inferior reflejados.

Para (5) se usa el mismo núcleo antes y después de sumar $a_0+a_1(y-x)$. En el acierto de (3) y $\|K-p_0\|\le D$, comparar con $(y,y)$ en las dos optimizaciones da $d^2\le2D+A(x)-A(y)+d$. De nuevo $d\le C\sqrt D$. La variación del máximo está entre las correcciones evaluadas en los optimizadores anterior y posterior, con módulo $\le CE\sqrt D$. El mismo control pasa a $\Phi_b$. Fuera del acierto basta $E(1+R)$. Por [39, (4)] a nivel $D$ el fallo de núcleo cuesta $\le C M^{-(\alpha-3\rho_0)H_*}\le C M^{-10(p+2)}$. Con la excepción de (3) esto prueba (5).

Se entienden (4) y (5) condicionando primero en $A,g$, conservando la ley del núcleo. Se admiten $b=b(A,g)$ y umbrales auxiliares que también preserven esa ley. El núcleo no tiene por qué ser independiente de todos los auxiliares de la comparación de perfiles. Los controles en los que se usa la distancia ya se formulan sobre los perfiles recibidos. La finitud de las esperanzas condicionales basta aunque los máximos de las entradas no sean integrables.

Con $M$ fijo, un fallo adicional $o(1)$ sólo multiplica constantes finitas y el costo básico o de traslado. Los residuos son $e\,o_M(1)$ y $E\,o_M(1)$, con la uniformidad que tenga ese fallo adicional. Si la aproximación al perfil auxiliar se da en norma uniforme en probabilidad, se pegan los acoplamientos en su marginal común por desintegración y se reparten los márgenes $1/2+1/2$. Se debe preservar el condicionamiento en $g$ o tomar la construcción auxiliar independiente de $g$ cuando corresponda. La elección $6p\alpha<1/4$ absorbe el $o(1)$ del exponente para $M$ grande. Dividir las alturas y el umbral por $M$ da el factor $M^{-3/4}$ en las unidades mayores. El cambio afín cuesta allí $CE M^{-1+\alpha/2}$ más su residuo.

## 5. Dos límites de la formulación

**Ventanas de [30].** Leo la referencia de [42, §2] con las hipótesis de [30, §1](30_caras_brownianas.md). Se requiere que las entradas y las salidas quepan conjuntamente, tras una traslación común, en un compacto de tamaño polilogarítmico en las unidades de la cara. En ese caso [30, (1)–(3)] da (2) con derivas divididas por $M$, y la independencia entre pasado superior y futuro inferior. Sería insuficiente controlar sólo las longitudes de dos ventanas separadas.

En efecto, tómese la entrada puntual en cero y $A(x)=M P_m(0,x/M^2)$ sobre $[M^3,M^3+M^2]$. En las unidades de la cara las salidas están en $[M,M+1]$. Para $m\ge M^{12}$ la forma de [30, §4] en esas dos puntas vale $-y^2+O(M^3m^{-1/3})$ y los errores puntuales son $O(\log^2 M)$ salvo fallo arbitrario, por la cota allí usada. El incremento de $A$ en el intervalo es $-2M^2+O(M\log^2 M)$ con esa precisión. (2) implicaría un incremento $\ge -K M$ con probabilidad alta por el movimiento inferior. La lectura con el compacto común excluye este ejemplo.

**Dependencia de la entrada opuesta.** Si se permitiese elegir $g$ al ver la cara, tómese $A=A^0=L=U$ un movimiento de varianza dos sin deriva en $[0,M^2]$, y $g=-A$. Cada sitio da $A(x)+G(x)\ge0$ por la diagonal. Por (3) se tiene
$$
 m\le\sup_{d\ge0}\{K(1+2d)-d^2\}=K+K^2<D
$$
salvo fallo arbitrario para $M$ grande. Todas las celdas serían activas y habría un grupo de diámetro $M^2$. Las leyes e independencias de los incrementos dejan de valer al fijar $g$. Esto explica por qué la uniformidad en la entrada prefijada no autoriza una selección adaptada a la cara larga.

## 6. Mejora propuesta para las celdas y los grupos

Escribo $\lambda=\log(2+M)$. En §3 se puede usar diámetro de listas $M^2/((1+K_2)^2\lambda)$ y módulo de residuos $\lceil(K_1+3)^2\lambda\rceil+3$. Sigue habiendo sólo $K$ listas, pero ahora $\mathcal H\le3/\lambda$. Con $q=\lambda$ el factor de Hölder es acotado y también lo es $k^{1/q}$ porque $k\le1+M^3$. Por consiguiente
$$
 \mathbb E\,\#\{\text{celdas activas}\}\le K .                    \tag{R1}
$$
Esta prueba vale con el mismo polilogaritmo para cada tolerancia determinista $1\le d_0\le M$ y celdas de ancho $d_0^2$ en lugar de $D^2$. La oscilación en la celda sigue acotada por $K d_0$ salvo las excepciones y el conteo de listas no depende de $d_0$. No se afirma una cota simultánea para la realización de todos esos conteos.

Se puede acortar el hueco del argumento de pares a $b_0D^2$ con $b_0$ constante grande. En cada par la normal del hueco da precio
$$
 \Pr\{|\text{diferencia de máximos de } L+G|\le2D+2\}
 \le \frac{4D+4}{\sqrt{4\pi b_0 D^2}}\le 1/16 .
$$
En un intervalo de longitud $(17+b_0)kD^2$ caben $k$ pares como antes, con una celda extra por par. Se elige $k=\lceil c_a\lambda\rceil$. Si el grupo tiene diámetro superior a $((17+b_0)k+2)D^2$, existe tal intervalo a partir de una celda después del comienzo, con margen al final. Para un candidato fijo el incremento de $U-L$ tiene parte de deriva en módulo $\le 2K_2(17+b_0)k D^2/M=o(kD)$. Sus dos partes centradas tienen marginales gaussianas de varianza $2(17+b_0)k D^2$. Sin asumir independencia, la probabilidad de exceder $kD/2$ es $\le4e^{-c(b_0)k}$ por unión. En el complemento y en (2), al menos la mitad de los pares tiene variación de $J$ a lo sumo $D$. La unión sobre subconjuntos cuesta $\le2^k(1/16)^{\lceil k/2\rceil}\le 2^{-k}$. Tomando $c_a$ suficientemente grande se cubren todas las posiciones posibles y la potencia de fallo deseada. Resulta
$$
 \Pr\{\text{algún grupo tiene diámetro }>C_a D^2\lambda\}
 \le C'_a M^{-a}.
$$
Al aplicar (1) con estos diámetros y (R1), bajo los supuestos de [42, §5] incluyendo (B) a los nuevos diámetros locales, se obtiene
$$
 \mathbb E_{A,g}|\Delta\Phi_b(M_K(A,g))|
                      \le K e M^{2p\alpha}.                     \tag{R2}
$$
La supresión y separación globales se siguen cobrando a la tolerancia $D=M^\alpha$.

Si (U) y (S) están disponibles también a $D'=M^{\alpha/2}$ y (B) a los diámetros correspondientes, el mismo cálculo mejora (R2) a $K e M^{p\alpha}$. Se usan las celdas de ancho $(D')^2$ y la cota más precisa $R\le K M^2$. En efecto
$$
 T(R,D')\le K' e M^{2p-(\alpha/2-2\rho)h}\le K' e M^{-8}
$$
por $\rho<\alpha/6$, $h\ge20(p+2)/\alpha$ y $p\ge1$. La prueba de las dos estimaciones geométricas sólo requiere aquí que $D'$ domine los polilogaritmos y que $K_2 D'/M$ tienda a cero.

## 7. Mejora propuesta del costo afín con colas locales

Aquí se pide adicionalmente [39, (4)] para la ley original del núcleo que se va a trasladar, en los subintervalos y niveles especificados a continuación, con los mismos $\rho_0,H_*$ y constantes. No se necesita la hipótesis de acoplamiento entre rectángulos. La idea es pagar las desviaciones del núcleo sólo en las celdas que siguen en competencia a cada tolerancia.

Sea $\mathcal G$ la condición (3) con un polilogaritmo fijo $K_3$ de precisión $M^{-a}$, $a>10$. Elijo un polilogaritmo $d_*\ge1$ suficientemente grande frente a $(1+K_3)^2$. En $\mathcal G$, para toda tolerancia $d_*\le d_0\le4D$, los pares de $\mathcal A_{d_0}$ cumplen $|x-y|\le C\sqrt{d_0}$ por §4 con $d_0$ en lugar de $D$. Esto incluye cualquier pareja de referencia que alcance $m$.

Con $\|K-p_0\|\le D$ y $\mathcal G$, los dos optimizadores, antes y después del cambio afín, pertenecen a $\mathcal A_{4D}$. En efecto su desplazamiento es $\le C\sqrt D$ por la prueba de (5) y al compararlos con una pareja que alcanza $m$ el déficit determinista es $\le 2D+2C\sqrt D\le4D$ para $M$ grande. Los fallos de estos controles se cobran con $E(1+R)$ como en §4.

Tomo los niveles $d_0=4D\,2^{-j}\ge d_*$. En cada uno construyo las celdas activas con tolerancia $d_0$ y ancho $d_0^2$. Para cada celda activa amplío su intervalo por $C\sqrt{d_0}$ a cada lado dentro de $I$. Los cuadrados de estos intervalos cubren $\mathcal A_{d_0}$ en $\mathcal G$. Tienen diámetro acotado por $R_{d_0}=C_1 d_0^2\le M^2\le R$ con $M$ grande. Sea $B_{d_0}$ la existencia de una de estas celdas activas en cuyo cuadrado el error de núcleo frente a $p_0$ supera $d_0/16$. Se pide la cota [39, (4)] en esos intervalos de malla ampliados con parámetro $R_{d_0}$ a nivel $d_0/16$. Las celdas activas se eligen con $A,g$ antes de usar el núcleo. Condicionando en esos perfiles, tomando unión y aplicando (R1),
$$
 \Pr(B_{d_0})\le C K(1+d_0/(16 R_{d_0}^{\rho_0}))^{-H_*}
              \le K' d_0^{-(1-2\rho_0)H_*}.
$$
En $\mathcal G\cap B_{d_0}^c$ ninguna pareja de déficit en $(d_0/2,d_0]$ puede maximizar, pues al compararla con la pareja de referencia, ambas cubiertas, la diferencia de valores es a lo sumo
$$
 -d_0/2+2d_0/16+2C\sqrt{d_0}<0
$$
para $d_*$ suficientemente grande, incluso tras la inclinación. En la capa que falla el desplazamiento sigue acotado por $C\sqrt{d_0}$, y para déficit restante $\le d_*$ por $C\sqrt{d_*}$. Estas cotas son simultáneas para todos los optimizadores y evitan una selección de trayectorias.

El precio esperado del cambio de centro es por tanto a lo sumo
$$
 C E\left(1+\sqrt{d_*}+\sum_{d_0}\sqrt{d_0}\,\Pr(B_{d_0})\right)
 \le K E ,
$$
porque $(1-2\rho_0)H_*>1/2$. Con errores adicionales a $M$ fijo se sigue la lectura de §4. Esta mejora requiere los niveles locales, mientras que (5) de [42] usa sólo la cota global a nivel $D$.

Las aplicaciones a los bordes y separadores de [40, §§2–3](40_armado_por_bordes.md) aún requieren verificar la ley de la cara larga, los dominios y las pruebas de distancia para los núcleos reales. Esta revisión no modifica los rangos de la ley puntual o del campo.
