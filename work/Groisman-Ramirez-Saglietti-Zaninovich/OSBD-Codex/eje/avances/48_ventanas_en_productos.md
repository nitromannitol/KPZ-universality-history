# Ventanas de cortes para productos y para una sustitución

**13 de diciembre de 2026.** Herramientas para el armado de [40]. La retirada del último tope polinómico se paga en el acoplamiento de una sola ley. En las ventanas intermedias se conserva el factor de distancia mediante (U) de [39]. No se usa cercanía en variación total de los núcleos.

## 1. Unidades

Tomemos una altura total $t\le\ell^\nu$ en el régimen de [44], con pendiente $\lambda\in J_t$. Un producto usa una partición en $b$ bandas de alturas $t_i\ge m_0$ y fracciones $\tau_i=t_i/t$, en orden. Supondremos
$$
   b\le\kappa=\max_i\tau_i^{-1}\le\ell^{1/60000},\qquad
     W=\ell^{1/20000},\qquad R\le R_c.                           \tag{1}
$$
En particular $8W\kappa^{2/3}\le R_e$ para $\ell$ suficientemente grande. Se trabaja en las unidades $w_t,s_t$ de la altura total trasladando físicamente el origen de cada banda por $\lambda$ veces su posición en filas. El factor normalizado en esas unidades es
$$
     D_i(x,y)=\tau_i^{1/3}
      \widetilde D_i(\tau_i^{-2/3}x,\tau_i^{-2/3}y),
       \qquad \pi_i(x,y)=-(y-x)^2/\tau_i ,                       \tag{2}
$$
donde $\widetilde D_i$ es el núcleo en sus unidades, de ley $P$ o $Q$ de [44, (3)]. Para la ley $Q$ se permite la suma en sus unidades de un término afín $a_i+c_i(y-x)$ con
$$
                     |a_i|+|c_i|\le A e_{t_i}                    \tag{3}
$$
para $A$ fijo antes de $\ell$. Se usará también el caso del centro provisional de [45, §1] con la misma tolerancia $A e_t$ al considerar el producto reunido de toda la altura. Los factores de un producto son independientes. Las referencias $\pi_i$ se componen por máximo y suma para dar $p_0(x,y)=-(y-x)^2$.

Se supone la disponibilidad de [44, §4], [45, (2)] y [46, (1)] en las alturas correspondientes. Se usarán momentos de todo orden fijo con constantes independientes de $A$ (el umbral de $\ell$ puede depender de $A$), pues $A e_{t_i} R_e=o(1)$. Para $1\le T\le 2W$ se sigue de (2) que
$$
     \left\|\sup_{|x|,|y|\le T}|D_i(x,y)-\pi_i(x,y)|\right\|_{L^q}
       \le C_q\,\tau_i^{(1-2\rho_0)/3} T^{\rho_0}                 \tag{4}
$$
para $0<\rho_0<1/2$ fijo. Aquí y más abajo se puede usar cualquier $\rho_0>0$ suficientemente pequeño. La constante del cambio de radio para aplicar [45] en unidades propias se absorbe en $C_q$.

Sean $f,g$ de [29] en $[-R,R]$ con máximos reales, con $R\ge1$. Por traslación basta ese caso cuando los soportes caben en un intervalo de longitud $R$. En $M_T$ se maximiza la suma de los pesos de los factores y los perfiles con **cada** corte interno en $[-T,T]$, $T\ge R$. Para dos listas de leyes se prueba la diferencia de esperanzas de $\Phi_z(M_T)$ con $\Phi_z(v)=(v-z)_+$ para $z$ real o $\Phi_{-\infty}(v)=v$. Las cotas no dependen de traslaciones verticales de los perfiles ni del umbral.

En todo el argumento se usa la identidad de energía para $0=r_0<r_1<\dots<r_b=1$ con $r_i-r_{i-1}=\tau_i$, $x_0=x,x_b=y$, $l_i=(1-r_i)x+r_i y$,
$$
 \sum_{i=1}^b\frac{(x_i-x_{i-1})^2}{\tau_i}-(y-x)^2
      =\sum_{i=1}^b\frac{[(x_i-l_i)-(x_{i-1}-l_{i-1})]^2}{\tau_i}
      \ge\frac{|x_j-l_j|^2}{r_j(1-r_j)}                         \tag{5}
$$
para $0<j<b$, por desarrollo del cuadrado y Cauchy–Schwarz a cada lado del corte.
## 2. Reunir factores en el tope exterior

En $M_W$ se puede reunir cualquier grupo consecutivo de factores de la misma naturaleza en su núcleo completo si sus centros crudos son aditivos con los mismos dos coeficientes por fila y duración en el grupo, y si el núcleo reunido, con ese centro, satisface los supuestos de §1. Se pueden reunir varios grupos disjuntos. El error de cada esperanza es $O_B(\ell^{-B})$ para todo $B>0$ fijo. Lo mismo vale al pasar de todo un producto de una sola naturaleza al núcleo de altura $t$. Se incluye la versión con dos grupos de perfiles y dos productos independientes tomando el mejor de los dos máximos. Esta afirmación de probabilidad no requiere las pruebas de diferencia de leyes.

En efecto todos los intervalos de corte de las bandas originales y de las reunidas dentro del tope tienen duración comparable con la nominal por (1). Por [44, §2] se dispone de viabilidad simultánea salvo excepción arbitraria. Para los grupos reunidos, la suma de las desviaciones en (4) es $\le W^2/100$ salvo excepción arbitraria por Markov con orden alto, pues $\kappa W^{\rho_0}=o(W^2)$ con margen de potencia. En consecuencia en todo óptimo del producto reunido los cortes que aún se imponen están en $[-W/3,W/3]$. Basta comparar la trayectoria con las mismas puntas y cortes en línea recta mediante (5), pues $R=o(W)$. Si no quedan cortes esta afirmación se omite.

En cada factor reunido y para **todas** las parejas de puntas en $[-W/3,W/3]$, hay óptimos que realizan los cortes intermedios dentro de $[-W,W]$ salvo fallo arbitrario. Para ello basta aplicar [46, §§1–2] en las dos esquinas diagonales extremas de ese cuadrado y usar el orden. Los márgenes de desviación en unidades propias son $\gtrsim W$, de modo que se puede sumar sobre $\le\kappa$ factores. Por aditividad de los centros, todo máximo del producto reunido se realiza en el original, y la otra desigualdad se sigue de la composición cruda sin el piso en las ventanas. Esto da igualdad en el acierto. En el fallo, después de restar $\max f+\max g$, los módulos de los máximos tienen segundas normas acotadas por un polinomio en $\ell$ por (1), (2) y (4). Se aplica Cauchy–Schwarz al módulo de la diferencia y se usa que $\Phi_z$ es 1-Lipschitz, también al tomar el mayor de dos máximos. El evento de igualdad se ha obtenido simultáneamente para todas las entradas admitidas. No se está comparando un producto de leyes signadas por un acoplamiento de sus factores positivos y negativos.

## 3. Una sustitución al ampliar la ventana

Consideremos una posición $j$ de fracción $\tau$. Para ella supongamos, en sus unidades, (B) y (U) de [39] con cotas
$$
         e B_1 r^p,\qquad e B_2 r^p(1+D/r^\rho)^{-h}             \tag{6}
$$
respectivamente en todos los diámetros necesarios hasta $R_e$. Los otros factores tienen las mismas leyes en las dos expresiones. Usamos $e$ como cota del tamaño propio antes de cambiar unidades, y $B_1,B_2$ como constantes que **ya incluyen** los cambios de centro de esta posición. La función
$$
               L_j(T)=\Delta_j\,\mathbb E\Phi_z(M_T)
$$
indica cambio de un solo factor. Sean $4R\le T\le T'\le\min(2T,W)$. Entonces, con $p\ge1$, $0<\rho<1/2$,
$$
 \begin{split}
 |L_j(T')-L_j(T)|\le C_{p,h} e\big[
        B_2\,\tau^{\lambda_h} T^{p-(2-\rho)h}
       +B_1\,\tau^{(1-2p)/3}T^p\, \Pi_T\big],\\
 \lambda_h=(1-2p+(1-2\rho)h)/3,\qquad
              \Pi_T\le \min(1,C_q b^{q+1} T^{-(2-\rho_0)q}).    \tag{7}
 \end{split}
$$
La misma cota se aplica a la esperanza del valor absoluto **después** de tomar la diferencia en el factor $j$, condicionando en todos los demás.

Para verlo fijamos los exteriores a la posición $j$. En la prueba de la ley en esa pieza se reciben perfiles $f',g'$ obtenidos por maximización en ambos lados. Al pasar al intervalo mayor, las alternativas nuevas se expresan por máximo con las anteriores. Incluimos como nuevas todas las que tocan $|x_i|\ge T$ en algún corte, incluso en una punta de $j$ si es interna. Todas las restricciones involucradas son cerradas. Las entradas y salidas del ensayo con intervalo menor se prolongan por $-\infty$ fuera. Si no hay opciones nuevas en algún lado se usa la alternativa vacía. La referencia de la pieza es $\pi_j$.

Basta que en la caja mayor **cada uno** de los otros factores esté a lo sumo a $T^2/(100b)$ por arriba de su parábola, y que en los cortes rectos de un testigo determinista del máximo $m(f,g)$ para $p_0$, cada uno esté a lo sumo a $T^2/(100b)$ por debajo. Este testigo se elige con las entradas antes de los factores. Por (5), el ensayo resultante con $\pi_j$ tiene entonces todas las nuevas alternativas con desventaja al menos $T^2/2$. El fallo de esas condiciones define $\Pi_T$ y se acota por (4). En la pieza se toman $r=4T\tau^{-2/3}$ y $D=T^2\tau^{-1/3}/2\le r^2$. El cambio de unidades multiplica el costo en (6) por $\tau^{1/3}$. Usamos (U) en el acierto y dos veces (B) en el fallo. Se obtiene (7).

Se permite asimismo añadir en una o varias posiciones de corte un término lineal determinista, siempre que la suma de los módulos de sus coeficientes en unidades del producto sea $\le 1$, si se exige $T\ge 20+4R$. Se reparte el término a un perfil lateral en cada comparación. En la prueba anterior el costo de los términos lineales adicionales entre dos elecciones es $\le4T$, absorbido en el margen de (5). En esta variante para el testigo de valores inferiores se mantienen las puntas y las posiciones rectas del ensayo **sin** términos adicionales. También se admite un número de factores igual a uno, en cuyo caso la ampliación no produce cambio.
## 4. Aplicación a dos máximos independientes y suma geométrica

La cota (7) con cambio de constante y $\Pi_T$ la suma de los dos fallos vale para
$$
    \Delta_{j,\otimes}\,\mathbb E
              \Phi_z\big(\max(M_T^{(1)},M_T^{(2)})\big)
$$
cuando los productos son independientes, las dos parejas de perfiles pueden ser distintas y se cambia la ley en la posición $j$ de **ambas** copias. Para comprobarlo se condiciona en los exteriores de ambas posiciones, se aplica a cada prueba la comparación de alternativas del §3 y en la transferencia de la otra ley se usa [39, (6)] para la copia independiente. En detalle, en el buen evento para ambos exteriores cada supresión tiene un costo de tipo (U) y, por (4) de [39] **para una sola ley en la pieza**, probabilidad de alterar el máximo
$$
            \le C_H(1+c T^{2-\rho_0}\tau^{-(1-2\rho_0)/3})^{-H}.
$$
Ésta acompaña en (6) de [39] la prueba básica de la otra copia. Si $H\ge h,\ \rho_0\le\rho$ se absorbe en el primer término de (7) usando $B_2\ge B_1$ y una constante según los parámetros fijos, incluido el momento de la cota de una sola ley. En el fallo se usa el telescopado trivial de las dos copias. Si se quiere una diferencia con prueba negativa $(z-M_T)_+$, basta la identidad de las dos partes y aplicar también (7) a la media.

Para $h$ y $q$ con $(2-\rho)h>p+1$ y $(2-\rho_0)q>p+1$ se puede sumar (7) desde cualquier $T_0\ge 4R$ hasta $W$, en pasos de razón dos con el último truncado. El primer término cuesta a lo sumo una constante por su valor inicial. El segundo se acota por
$$
 C_{p,q} e B_1 \tau^{(1-2p)/3}
                   b^{q+1} T_0^{p-(2-\rho_0)q} .                 \tag{8}
$$
Para el cambio simultáneo de todos los factores se puede telescopar uno por vez con esta misma regla. En especial con $b,\kappa,A,B_1,B_2$ fijos las colas en $T_0$ se hacen arbitrariamente pequeñas en relación a $e$. En cambio, para una comparación con $b$ creciendo y $T_0$ grande respecto de $b$, se conserva la dependencia explícita en (7)–(8).

## 5. Fallos de los flancos cuando se fijan primero sus fracciones

En algunas aplicaciones necesitamos que el término (8) no deje una pérdida de potencia de $\tau^{-1}$ al cortar en un polilogaritmo. Suponemos en este apartado que $b$ está acotado, que las fracciones tienen límites positivos al crecer las alturas y que en las leyes reales de los factores exteriores vale (B) con error tendiente a cero en cada compacto fijo. Esas fracciones se podrán enviar a cero **después**. Se mantienen los cambios (3). Para $T$ fijo se tiene, con constantes uniformes si $b$ está acotado,
$$
         \limsup_{\ell\to\infty}\Pi_T
                      \le C b(1+\kappa)^2(1+T)^2 e^{-c T^2}.      \tag{9}
$$
Aquí se puede usar una cota de $\kappa$ para el límite superior de los recíprocos de las fracciones. El umbral inicial de $T$ puede depender del tope del número de factores.

En efecto la condición superior de §3 en cada factor se comprueba en sus propias unidades sobre $O((1+T)^2\tau_i^{-4/3})$ cuadrados unitarios. En cada cuadrado con centro $x_0,y_0$ se resta la tangente de $p_0$ en el centro. El costo de pasar de la parábola a la tangente es a lo sumo cuatro en valor absoluto. Restar la tangente sólo agrega dos perfiles afines y una constante. La ley del máximo en esa prueba se aproxima a la de la referencia por [29, (4)] con margen uno, y la referencia converge a la prueba correspondiente de la hoja de Airy por [DOV, Teo. 1.3]. Las traslaciones de las dos coordenadas conservan la ley de la hoja **con la parábola restada**, por [DOV, Lema 9.1] e invariancia diagonal. Así se usa la cola en un cuadrado fijo de [DOV, Prop. 10.6] para el umbral $T^2/(100b\tau_i^{1/3})$ salvo los costos constantes y el error $o(1)$ de (3). La condición inferior en el testigo se trata por su valor puntual y la cola baja. Todo esto vale uniformemente para ensayos variables en un compacto fijo en unidades propias, por las cotas uniformes de (B) y la aproximación uniforme del núcleo de referencia en dicho compacto. Los cuadrados y el testigo son deterministas respecto de los factores del producto. Se suman las probabilidades. Como en [44], [DOV] designa el trabajo de [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309).

Para la suma del segundo término de (7) en $T=2^kT_0$ se puede usar (9) en el límite superior al crecer $\ell$ haciendo la suma hasta $W$. Para cada lista fija de fracciones se tiene la mayoración sumable de (8) a todos los niveles. El último paso de razón menor tampoco cambia la cota. Así, en lugar de (8), en el límite superior después de dividir por $e$ se obtiene para ese término
$$
        C B_1 \tau^{(1-2p)/3} (1+\kappa)^2 e^{-c' T_0^2}          \tag{10}
$$
con constantes según el tope de $b$ y los exponentes. El primer término sigue siendo el de (7) en $T_0$ salvo constante. En particular para $T_0$ una potencia alta del logaritmo de $\kappa+2$ se absorben en (10) todas las potencias fijas de $\kappa$. Se usó la probabilidad de los flancos únicamente en fallos con la distancia de la pieza variada disponible. No se estimó la diferencia signada por un error absoluto en la ley de un solo ambiente.
