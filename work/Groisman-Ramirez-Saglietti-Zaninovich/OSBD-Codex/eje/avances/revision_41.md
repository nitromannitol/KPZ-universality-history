# Revisión adversarial de [41] · primera variación sin recorte

**13 de diciembre de 2026. Dictamen favorable a (4), (9) y (10) con una corrección en la justificación de (10).** Revisé [41](41_insercion_sin_recorte.md), SHA-256 55e26e48df1802d246296304bc18312a33dbe5e1e832d7c30464b647bf639ab0. La primera inferencia que necesita ajuste es la conservación de las cuatro pruebas después del cambio de centro en §5. [39, §4](39_pruebas_de_distancia.md) exige $H_*\ge h$, mientras [41, (1)] sólo acota su mínimo por debajo. Basta trabajar después del ajuste con $h'=\min(h,H_*)$ para obtener (10) sin cambiar ninguna potencia del enunciado. Para conservar el exponente $h$ en la distancia por esa vía se debe imponer $H_*\ge h$ desde el principio.

No encontré un uso residual de alcance finito, techo, piso diagonal o independencia exacta de las restricciones de la ley real en [35, §§4–6](35_ventanas_de_primera_variacion.md). Los controles de variación y de particiones son distintos y se usan en las etapas correctas. En §6 incluyo una mejora adicional del precio de la pendiente para revisión independiente. Todo el dictamen es condicional en las pruebas de las leyes de entrada. No establece esas pruebas para OSBD.

## 1. Muestreo, observación y margen

Tomo $I$ determinista, y las dos entradas fijadas antes de revelar los dos ambientes y sus auxiliares, según [30, §1](30_caras_brownianas.md) y [31, §1](31_pisos_en_el_maximo.md). El cambio de núcleo preserva la ley de las caras y cada núcleo conserva su ley condicional al fijarlas junto con las entradas. Esta última condición sí aparece en [41] y evita el problema de [revisión de 35, §6](revision_35.md). Con entradas no integrables se interpreta la diferencia condicionando primero en ellas. La uniformidad en umbrales es la de una cota de esperanzas para cada umbral fijado, también al mezclar datos independientes. No se elige el umbral según los puentes interiores.

Conviene explicitar que las ventanas de salida, incluida la ampliación para los ensayos de [31], están en compactos polilogarítmicos en las respectivas coordenadas propias, como en [30, §1] incorporado por [31, §1]. Para el intervalo simétrico indicado se cumple. Si $I=[-T,T]$ con $T=L\lceil J N^2/L\rceil$ y $J$ una potencia grande de $\log(2+N)$, entonces $L\le N$ y en los márgenes de ancho $3N^2$ la distancia en cada cara a su soporte de entradas es $\ge c_1 J$. En cero esa distancia está acotada. Por la convergencia compacta de [28, §1](28_suavizado_browniano.md) a $N$ fijo y la cota usada en [36, §2](36_inclinacion_de_la_hoja.md), los dos núcleos, en sus unidades, difieren de sus parábolas a lo sumo en
$$
                 C_A(\log N)^{2/3}\log^{4/3}(4+CJ)+1
$$
salvo probabilidad $\le N^{-A}$, ajustando constantes y umbral de filas. El factor de tamaño en la cola de la proposición usada en [36] es polinómico en $J$. Para transferir la cota basta aplicar convergencia en un compacto común a los dos dominios normalizados y dejar el margen uno. Comparar en cero con una entrada de altura máxima de cada soporte y usar esa altura como cota superior en la franja marginal da una ventaja $\ge c_2NJ^2>2/\epsilon$. Las constantes no dependen de las alturas. No hace falta identificar los ambientes con mitades de una franja ni usar la localización de un único maximizador para este margen en valores.

### Si sólo se explicita la longitud de $I$

Para caras libres también se puede justificar la posición a partir de (2). Doy el argumento porque la longitud por sí sola no controla los coeficientes de deriva de [30, (1)]. Supongamos $I$ totalmente a la derecha y sea $x_0$ su punta izquierda. En la primera franja, en su orientación, tomar una entrada estacionaria de deriva normalizada $-D_0$, y en la segunda, leída en sentido opuesto, una de deriva $+D_0$, con $D_0$ polilogarítmico grande. Sean $y_1=x_0/b_1^2$, $y_2=-x_0/b_2^2$ las salidas de referencia. Por la localización de [30, §4] el óptimo estacionario en cada $y_i$ está a distancia $\le C D_0$ de $y_i$ salvo fallo arbitrario, uniformemente en $y_i$ por traslación común. Para esta versión se resta el valor de la entrada en $y_i$. En $1/2\le t\le2$ la forma con deriva a distancia $d$ es $\le D_0|d|-cd^2$ y los errores de esa sección se absorben para $|d|\ge C D_0$. Fuera de esa zona se usa la misma absorción por $c m^{2/3}(1+t)$ de [30]. El punto de comparación $d=\pm D_0/2$ sirve en ambos casos.

Si $x_0\ge C' D_0 N^2$ con $C'$ grande, el primer óptimo está a la derecha de todas las entradas permitidas y el segundo a la izquierda en su orientación. Por la comparación de incrementos de [30, §4], para todo $s\ge0$ con $x_0+s\in I$ se mayoran los dos incrementos de las caras por los de estas salidas estacionarias, el segundo hacia atrás. En efecto, en cada cara se compara el par de la entrada estacionaria en la salida de referencia y la entrada que gana en la otra salida. El orden permite el cruce y las dos combinaciones nuevas son admisibles. Por [30, §§2–3] la suma que mayora tiene ley browniana de varianza cuatro y deriva $-D_0(1/b_1+1/b_2)$. La probabilidad de que alcance un valor no negativo para algún $s\ge3N^2$ es $\le C e^{-cD_0^2}$ por reflexión en intervalos diádicos. Así el máximo está en el margen inicial con probabilidad tendiente a uno, incompatible con (2). Se invierten las caras para un intervalo a la izquierda. Junto con la longitud esto permite tomar $I$ y la ampliación dentro de $[-K N^2,K N^2]$, incluso si sólo se había especificado el margen. La argumentación usa el carácter determinista del intervalo y las entradas en compactos fijos.

## 2. Parámetros y supresión

Pongo $R=|I|$, pues (2) fuerza $R>6N^2$. Para $N$ grande,
$$
 \begin{split}
  & N^{2\sigma}\le L\le N,\qquad
  \delta N^\sigma\le B\le\delta N^{1/2},\qquad D=B/4,\\
  & D\le R^2,\qquad \sqrt D\le L,\qquad
   D/R^\rho\ge c_\delta N^{7\sigma/10}.
 \end{split}
$$
La última desigualdad usa $R\le N^3$. También vale con $\rho_0$ y con $D/3$ modificando la constante. El descuento de [39, §§1–2] vence al menos $N^{70(p+10)}$ salvo constante antes de pagar $R^p\le N^{3p}$. De aquí sale (6), con constantes de las hipótesis fijas. Si en §1 se usa un diámetro máximo $K'N^2$, se requiere que cubra $|I|$, incluido su posible factor polilogarítmico. En las pruebas con margen $D$ se puede usar el parámetro global $R$ también cuando se restringen los perfiles. En las pruebas básicas de una serie de $l$ celdas se usa $lL\ge1$.

Por [30, (1)] cada cara tiene incrementos entre los de dos movimientos de varianza dos y derivas de módulo $\le K/N$ tras escalar. La unión sobre pares de extremos enteros y ampliación cubre incluso $|x-y|<1$. Restar $Y(x)$ usa el incremento de $C_r$ y restar $Y(y)$ el de $H$. El máximo de $K\sqrt{1+a}+Ka/N-a^2/2$ es polilogarítmico. Esto da (5). El punto diagonal de máximo de $Y$ y (5) encierran $m$ entre $Y_*$ y $Y_*+B/20$.

Para $Y_*-B\le t\le Y_*+B/2$ un par con una punta libre tiene valor de referencia $\le t-19B/20\le Y_*-9B/20\le m-D$. El máximo de $Y$ pertenece a una serie. Las opciones suprimidas y las retenidas son uniones cerradas de celdas, admitiendo sus intersecciones en las fronteras. Esto permite (U) para ambos perfiles completos de una vez. Un cruce entre series cuesta a lo sumo $Y_*+B/20-L^2/2$. En particular queda por debajo de $Y_*-D$ y también de $t-D/3$ para **todo** $t\ge Y_*-B$, pues $L^2/B\to\infty$. Se usa el primer margen para la prueba signada y el segundo para la variación de los lados. No se infiere una desventaja respecto del máximo propio de cada lado.

## 3. Desintegración por niveles y variación

En una clase fija con los perfiles dados sea $\Phi_b(z)=(z-b)_+$. Para distribuciones $F_Q,F_P$ de dos máximos $Z$ se tiene
$$
   \int_u^v (F_Q-F_P)(t)\,dt
        =\Delta\Phi_v(Z)-\Delta\Phi_u(Z).
$$
Esta identidad es válida con átomos. Para integrar desde $-\infty$ se puede usar en su lugar la parte negativa de la diferencia de alturas, como en [41, §3]. En particular la integral total desde el umbral tiene signo opuesto a la diferencia de las pruebas positivas.

* Por debajo de $Y_*-B$ sólo queda la prueba inferior de (C), en ambos cortes finitos si los hay. Desde $Y_*+B$ el producto vale uno para ambas leyes y basta (C) superior.
* Hasta $Y_*+B/2$ el costo por extremo de la supresión es $T(R,D)$. Fijar una serie que contiene un punto de altura $Y_*$ y retirar sucesivamente las otras desde un extremo de la sublista restante. Cada bipartición tiene soportes ordenados en entrada y salida. En ambas coordenadas los huecos siguen siendo $\ge L$ tras tomar las envolventes del resto. El máximo de la sublista es $\ge Y_*$, suficiente para el margen cruzado de (S). En el paso $k$ las alternativas ya separadas son independientes entre sí y del bloque, por construcción del producto. Por [39, (5)–(6)] se paga $T(R,D)+C\pi(k-1)F(R)$ con $\pi$ de (6). El término adicional usa el acoplamiento de una sola ley y el error de norma a nivel $D/3$. Se obtiene exactamente el costo del texto, incluida la supresión. Esta aplicación de [revisión de 39, §4](revision_39.md) no supone que el máximo de cualquier sublista esté cerca del global.
* En el tramo superior intermedio todos los máximos deterministas de las series y el completo tienen déficit $\ge 9B/20$ respecto del umbral. En el telescopio de leyes producto se fija el máximo de las demás y se sube el umbral, operación que conserva (C) superior. Se pagan $(1+j)T(R,D)$ por extremo en el caso de $j$ series.

La integral sobre cada intersección de una clase con estos tramos y con $[z,\infty)$ usa dos extremos, aun cuando uno de ellos pertenezca a otra clase. Se evalúan las leyes de la clase fijada, ya que los niveles aislados no cambian la integral. Hay $\le C N^3$ clases y $j\le N^3$. El costo total es $\le CeN^{9+3p}\pi\le CeN^{-6}$. Esto prueba (7) en (5). Fuera de (5) la prueba completa cuesta $\le eR^p$ y la suma de integrales marcadas $\le CeR^p(1+R)^2$ por (B) en las clases, absorbibles tras el fallo arbitrario. Una cota puntual sobre la diferencia de distribuciones no daría esta conservación del factor $e$.

**Variación de cada lado.** Fijados posición y longitud de la serie marcada, cada celda de ella impone una desigualdad superior sobre $t$ y las celdas libres vecinas desigualdades inferiores. Los otros dos cortes también son inferiores. Resulta un intervalo, quizá vacío. Cada lado tiene dominio fijo, incluidas las libres vecinas, y usa una sola ley en todo ese intervalo. Para una clase de la partición, la distancia en variación total entre las restricciones conjuntas del lado y las independientes se acota por $Cj\pi$ retirando una restricción extrema a la vez. Se aplica [39, §2] al primer cuadrado y a la envolvente de los restantes, se proyecta a las restricciones deseadas y se itera por desigualdad triangular. El espacio de restricciones de [29, §1](29_varias_sustituciones.md) admite acoplamiento maximal y se puede extender a la muestra completa por desintegración.

Sobre la coincidencia de las restricciones y el control de norma a nivel $D/3$, los pares con punta libre y los cruzados están por debajo de **cada nivel** de la clase por §2 de este dictamen. El evento malo es el mismo para todos esos niveles. Por tanto, si $P_k(t)$ es el producto en la clase $k$ y $G(t)$ la distribución del máximo en el lado, se tiene
$$
       \|P_k-G\|_\infty+\operatorname{Var}_k(P_k-G)
                                    \le C(1+j)\pi .
$$
En efecto sobre el fallo se compara la diferencia de dos indicadores monótonos de variación a lo sumo uno cada uno. Esto incluye $j=0$ con producto vacío y se omite el lado vacío. El mismo $G$ sirve en todas las clases. Los saltos de los residuos en los cortes cuestan la suma de las dos cotas en supremo contiguas, usando versiones laterales. La variación total del producto en un lado es $\le1+C(1+R)^2\pi$ y la del producto de ambos a lo sumo la suma de sus variaciones. Para una función $w$ de variación acotada, la identidad de primitivas anterior e integración por partes acotan la integral marcada por
$$
                 2e(lL)^p(\|w\|_\infty+\operatorname{Var} w).
$$
Sumar sobre $l\le K$ da (8). La exigencia de series cortas para los niveles contribuyentes sólo depende de las caras. El argumento de [35, §3] para ella se usa en las unidades de la celda, donde el ancho de la banda de máximos es $2\delta$.

## 4. Desintegración en ventanas y alcance de [35]

En coordenadas de celda pongo $M=N\epsilon$, $c_i=b_i/N$, $n_I=R/L$ y $d=e\epsilon^{1-2p}$. Las dos caras son de la forma $c_i M H_0(u/(c_i M)^2)$ en la orientación respectiva, con $c_i\in[c,C]$. Se conservan la varianza y la recursión de las líneas. Se tiene $\sqrt N\le M\le N$, $6M^2<n_I\le KM^2$. La banda marginal de (2) mide $3M^2$ con tolerancia dos, suficiente para [35, (1)]. Las ventanas ampliadas se toman antes de aplicar [30] y [31]. La adaptación de [38, §2](38_probabilidad_intervalo.md) permite factores $c_i$ distintos, horizontes acotados por arriba y por abajo y uniones polinómicas.

Tras el cambio $t'=\epsilon t$, la brecha es $X=t'-\epsilon Y(L\,\cdot)-\delta$. La condición global se vuelve $\min X\ge-2\delta$. Para cada serie la condición en el núcleo es [34, (2)](34_serie_browniana.md) por la identidad de [35, §2] con $W=\epsilon(H-C_r)(L\,\cdot)$. La ley (3) se lee en el origen de la serie por estacionariedad. No se usa una relación entre las leyes al mover ese origen dentro de una realización. Los perfiles de prueba de [34, (1)] se trasladan a los originales multiplicando las alturas y el umbral por $1/\epsilon$. La distancia resultante en celda es
$$
               \epsilon e(lL)^p=d l^p\le d\exp(pl)
$$
hasta $n_I$. Las leyes auxiliares posteriores han de cumplir también los requisitos de medibilidad e integrabilidad de [34, §1] y tener la misma convención en el cálculo de [34, (6)].

Verifiqué por separado los siguientes usos de [35].

1. El producto se define incluso sobre realizaciones malas de las caras y sobre perfiles pegados tras quitar pisos. El soporte en niveles de cada marca cumple [35, (5)] por la definición de la partición y del corte global. La cota determinista $Cd(1+n_I)^{p+1}$ vale para uniones de clases y un número acotado de cortes adicionales. Sólo usa (B) y la monotonía interna de cada clase. Los fallos de geometría, de oscilaciones y de margen cuestan a lo sumo este precio por marca, con $A$ suficiente.
2. La elección del mayor radio sólo usa las caras. La constancia del regulador y las cuerdas dejan el evento de selección exterior sobre las dos condiciones de piso. No se condiciona en la coincidencia de copias, en (5) de [41] ni en el acierto de series cortas antes de sustituir los puentes. La probabilidad $\le Kq^2/M^4$ de selección junto con [35, (8)] se paga bajo la ley original. Para el caso sin selección se combina $Kq_0^2/M^4$ con la versión en celda de (8), $Kd$, y se usa la cota burda en excepciones. Los radios y los exponentes de fallo se eligen como en [35] pues $\log(2+M)\asymp\log(2+N)$.
3. En los puentes nuevos la falta de una libre en alguna lista exterior se paga por la banda de máximos brownianos y la cota burda, al igual que los cortes de oscilación. Se fija cada nivel antes de revelar los dos exteriores de $[u,v]$. Las elecciones de la primera y última libre imponen la ausencia de otras anteriores y posteriores fuera del interior. La libertad de $[u,u+1]$ y $[v-1,v]$ se deja dentro del ensayo. El corte global se descompone en mínimos exteriores e interiores. Aun para series que atraviesen el borde original del remuestreo, los factores exteriores sólo usan ese exterior y tienen módulo $\le1$. Esto es exacto para el producto auxiliar.
4. En el interior se aplica [34, (7)] con duración $v-u\asymp q$, marca $i-u$ a distancia comparable de ambas puntas, y brecha y desplazamiento de varianza cuatro independientes dadas las puntas. Las diferencias de extremos son $\le K\sqrt q$ por [35, (12)], con $q_0$ suficiente para las restricciones del teorema. El costo $Kdq^{-5/2}$ se integra en longitud $K\sqrt q$ y se suman las elecciones polilogarítmicas. Se obtiene $Kd q^{-2}$ sin renormalizar la libertad de las celdas. Esta estimación es uniforme en el exterior, aunque la geometría de [41, (5)] deje de cumplirse en los puentes nuevos.

En consecuencia se pagan $Kd/M^4$ por marca y radio y $Kd/M^2$ tras sumar. Volver a las unidades de partida da
$$
          \epsilon^{-1}d M^{-2}= e\epsilon^{-2p-2}N^{-2}.
$$
El error (7) ya está en las unidades originales. Ésta es (4). El único uso de una ley conjunta de las restricciones de la muestra real está antes de los remuestreos, en la comparación signada y en la variación de los lados.

## 5. Ajuste para sistemas completos

Escribir $\bar a,\bar b$ para la corrección en unidades de celda. Por [36, (10)] basta $|\bar a|\le C d$, $|\bar b|\le C d\epsilon^{-3}$. La corrección en la ley original es
$$
          a=\bar a/\epsilon,\qquad b=\epsilon\bar b,
          \qquad
          \epsilon\{a+bL(v-u)\}=\bar a+\bar b(v-u).
$$
Esto da (9) y la doble anulación exacta con la orientación de [34]. La proximidad de $Q$ a la hoja para la lista inicial es una hipótesis aparte. La pequeñez de $e$ entre $P,Q$ por sí sola no la prueba. Para la lista suficiente de [revisión de 36, §4](revision_36.md), $l\le\lceil6\log(1/\epsilon)\rceil$ queda dentro de $n_I$ por (1). Por tanto las proximidades se pueden verificar sólo con las restricciones reales. Los núcleos son completos, con lo que no aparece la obstrucción de pares prohibidos de esa misma revisión.

A $N,\epsilon$ fijos, con $e$ suficientemente pequeño se puede pedir $|a|+|b|K'N^2\le1$. (9) da en cada diámetro $r\ge1$ el costo $L_r\le C e\epsilon^{-2p-1}r$. El acoplamiento de restricciones se mantiene al sumar a ambas realizaciones la misma función. Para la norma se usa la cota previa a nivel $D/2$ si $D\ge2$ y se aumenta la constante en caso contrario. El costo básico se absorbe con $p\ge1$.

**Corrección del exponente.** Tomar $h'=\min(h,H_*)$ antes de aplicar [39, §4]. Las cuatro pruebas iniciales siguen valiendo con $h'$, y $H_*\ge h'$, $\rho_0\le\rho$ y $L_r\le 1\le r^{\rho_0}$ garantizan el descuento requerido para incorporar el cambio afín. Se obtiene tamaño $e'=C e\epsilon^{-2p-1}$ y (1) de [41] con $h'$ en lugar de $h$. El uso de este mínimo no afecta a (6) ni a la estimación final. Para las duraciones auxiliares $l>n_I$ se suman $|\bar a|+l|\bar b|$ a la cota previa de [34, (1)]. Se absorben en $e'\epsilon^{1-2p}\exp(pl)$, pues $d\epsilon^{-3}=e\epsilon^{-2p-2}\le e\epsilon^{-4p}$ para $p\ge1$. Se deben ajustar **también** esas leyes porque intervienen en los dos escalares. Aplicar (4) con $e'$ prueba (10).

El reparo sobre el descuento es real para la regla general de cambio de centro. Por ejemplo, en diámetros $\le R_0$ tomar $P=Q$ concentrada en $p_0$ salvo una masa $q=(1+2R_0^2)^{-H_*}$ en $p_0+2R_0^2$. Son leyes estacionarias y satisfacen las cuatro pruebas con cualquier tamaño positivo y exponente $h$. La probabilidad de exceso de norma verifica [39, (4)] y dos restricciones coinciden con sus copias independientes salvo fallo $\le3q$ por unión de los eventos de masa excepcional, suficiente para todo $D\le R_0^2$. Tras sumar una constante positiva $\lambda\le1$ a $Q$, la prueba superior con soportes puntuales coincidentes, $R=R_0$ y umbral $D=R_0^2$ cuesta $q\lambda$. Para $h$ tal que $(2-\rho)h>2H_*+p$ no se acota por $C\lambda R_0^p(1+R_0^{2-\rho})^{-h}$ uniformemente. Este ejemplo concierne al traslado genérico de [39, §4]. Para $P=Q$ la calibración puede ser cero y el ejemplo no contradice (10).

## 6. Mejora adicional propuesta para el costo de la pendiente

Con las hipótesis de (10), tomando $\delta$ suficientemente pequeño desde el principio, se puede obtener para el par ajustado la cota
$$
                     K e\,\epsilon^{-2p-3-\rho_0}N^{-2}.           \tag{R}
$$
Doy los detalles para cotejo. La idea es pagar la pendiente por el desplazamiento de los pares ganadores cuando los perfiles son brownianos o satisfacen la regularidad de §2. La prueba básica con perfiles arbitrarios se mantiene para los errores que admiten pérdidas polinómicas.

Poner $Q'=Q+a+b(y-x)$ en las unidades originales, $r=lL\le R$ y $U_r=\|K_Q-p_0\|_{[0,r]^2}$. Si el perfil de salida $g$ satisface
$$
     |g(y)-g(x)|\le Z(\sqrt{1+s}+s/N),\qquad s=|y-x|,
$$
entonces todo par óptimo para el núcleo original o el modificado, con $|b|\le1$, cumple
$$
      s^2\le Z(\sqrt{1+s}+s/N)+2U_r+|b|s,\qquad
      s\le C(1+Z)+C\min(r,\sqrt{U_r}).
$$
Basta comparar con el par diagonal $(x,x)$, que es admisible para estos perfiles continuos finitos. La segunda desigualdad usa $s\le r$. Por [39, (4)] hasta $D=r^2$,
$$
   \mathbb E\min(r,\sqrt{U_r})
      =\int_0^r\Pr(U_r>v^2)\,dv\le Cr^{\rho_0/2}.
$$
Usando en ambas versiones la misma muestra y comparando en sus respectivas parejas óptimas resulta
$$
  \mathbb E_Q|M_{Q'}-M_Q|
       \le |a|+C|b|(1+Z+r^{\rho_0/2}).                           \tag{R1}
$$
La cota es condicional a los perfiles. Para las caras originales se dispone de $Z\le K$ salvo fallo arbitrario por el argumento de (5). En las series cortas $l\le K$ la primitiva de la diferencia de distribuciones entre $Q'$ y $P$ cuesta a lo sumo $2er^p$ más (R1), separando el cambio $Q'-Q$. Se usa la variación de los lados de §3 para el par ya ajustado. Después de multiplicar por $\epsilon$ y sumar en $l$ queda como precio de la marca corta en celda
$$
                        K d_1,\qquad d_1=d\epsilon^{-1-\rho_0}.
$$

Para los puentes basta mejorar la segunda desigualdad de [34, (3)] al mismo precio $Kd_1$ tanto en el disco como en la normalización de altas frecuencias. En efecto la prueba de [34, §3] sólo usa la distancia por medio de esas dos estimaciones de operadores. Mantener la cota previa para $Q-P$. Para $Q'-Q$ fijar los movimientos $B_0,W$ de varianza cuatro en unidades de celda y usar en (R1) el perfil original
$$
                g(y)=(-B_0-W)(y/L)/(2\epsilon).
$$
Es browniano de varianza dos. Se toma $Z=\sup_{x,y}|g(y)-g(x)|/\sqrt{1+|y-x|}$, de norma $L^4$ acotada por $C\sqrt{\log(2+r)}\le K$, por reflexión y la unión sobre pares de extremos enteros ampliados como en §2.

Sea $I_l$ el intervalo admisible de valores iniciales de la brecha antes del ensayo del núcleo. Escribamos $M_1=-\min_{[0,1]}B_0$ y $M_2=B_0(l)-\min_{[l-1,l]}B_0$. Por [34, §1], las dos puntas en $I_l$ se acotan por $M_1,M_2$, con momentos exponenciales uniformes, y $\Pr(I_l\ne\varnothing)\le(C\delta)^{l-1}$. Para la misma muestra del núcleo, la longitud de los valores iniciales donde los indicadores difieren es a lo sumo $\epsilon|M_{Q'}-M_Q|$. El factor de inclinación en los dos regímenes de [34, (3)] tiene módulo $\le e^{|W(l)|+2l}$. La diferencia de operadores de duración $l$ queda acotada por
$$
 \mathbb E\!\left[{\bf1}_{I_l\ne\varnothing}
     e^{M_1+M_2+|W(l)|+2l}\epsilon
         \big\{|a|+C|b|(1+Z+r^{\rho_0/2})\big\}\right]
 \le K(C\delta)^{(l-1)/4} e^{10l}d_1(1+l^{\rho_0/2}).
$$
Se aplicó Hölder de cuatro factores y $\|e^{|W(l)|}\|_4\le C e^{8l}$. Para $l>n_I$ se reemplaza la cota de desplazamiento por la longitud $l$ en la celda, de costo $\le Cd\epsilon^{-3}(1+l)$ en lugar de $Kd_1(1+l^{\rho_0/2})$. La suma con peso $e^{2l}$ converge eligiendo $\delta$ pequeño y la cola $l>n_I\ge6N$ absorbe $\epsilon^{-3}\le N^{3/2}$. Esto demuestra la estimación de operadores. La primera cota de [34, (3)] es uniforme en la ley y la anulación [34, (6)] sigue siendo exacta.

En las cotas burdas por clases se puede usar $Cd\epsilon^{-3}(1+l)^p$ en la celda por (9), ya que allí se paga a lo sumo $|\bar a|+l|\bar b|$ por la modificación. Esta pérdida polinómica sólo multiplica fallos de potencia arbitraria o el del margen, cuyo $A$ alcanza. La comparación (7) se conserva a precio $Ce'N^{-6}$, absorbible en (R). Para las marcas sin selección sólo se usa la estimación refinada $Kd_1$ de las series cortas. Para las marcas seleccionadas se usa [34, (7)] con $Kd_1$ por el control de operadores recién probado. Así la misma suma del §4 da $Kd_1/(\epsilon M^2)$, que es (R). Esta mejora se refiere al ensayo de inserción con las dos caras indicadas, sin mejorar la distancia sobre todos los perfiles arbitrarios.

