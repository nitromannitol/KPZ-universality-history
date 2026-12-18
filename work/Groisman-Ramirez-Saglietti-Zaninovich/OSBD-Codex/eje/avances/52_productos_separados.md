# Productos con proporciones fijas y sustitución junto a un flanco largo

**13 de diciembre de 2026.** Reglas para el paso de altura en [40]. Incluyen el error de expansión con restricciones de corte crecientes y una cota de una sola sustitución uniforme al hacer pequeña después su proporción de filas.

## 1. Convenciones

Se trabaja con las escalas de [44], con $m>m_b$ la altura del paso inductivo actual, $\lambda\in J_m$, y las hipótesis de [49, §1] sólo a las alturas menores. Fijemos los exponentes de [51] y
$$
        0<\alpha<1/(48p),\qquad
        \rho<\alpha/6,\qquad h\ge20(p+2)/\alpha .
$$
Siempre admitimos los momentos de orden fijo suficientemente grande de [44]–[46]. Las pruebas y los acoplamientos de una sola ley de [39, §2] se toman con $H_*\ge2h+4$. Fijemos $R_0\ge2$. El producto será de altura $t\le m$ con una lista de $b$ factores de tamaños $d_i\in[m_0,m)$, $\tau_i=d_i/t$, en [48, (1)–(2)]. Las fracciones tienen límites positivos al hacer crecer $\ell$, mientras no se indique un paso posterior al límite en esas fracciones. También se pueden tomar en un compacto de fracciones positivas por subsucesiones. Las dos entradas exteriores son deterministas de [29], en $[-R_0,R_0]$ en unidades de $t$, posiblemente variables, al igual que el umbral $z$, que puede ser $-\infty$.

Cada factor se toma de ley $P_i$ o $Q_i$ de [44, (3)], con el cambio de centro siguiente en la ley real. Fijados dos coeficientes deterministas $A_i',B_i'$ en lugar de $A_{d_i},B_{d_i}$, sean en sus unidades
$$
      J_i=\frac{d_i|A_{d_i}-A_i'|+w_{d_i}|B_{d_i}-B_i'|}{s_{d_i}},
                    \qquad E_i=e_{d_i}+J_i .
$$
Llamamos $Q_i'$ a la nueva ley. Suponemos $J_i\le A e_{d_i}$ con $A$ fijo antes de $\ell$, que podrá depender de los demás parámetros, incluidas las proporciones de filas. Para el par $Q_i',P_i$ se tienen las pruebas de [39] hasta $R_e$ con tamaño $C E_i$ y constante fuerte fija, sin dependencia de $A$ en esas dos constantes. Es la aplicación de [39, (8)] a la función afín de norma $\le J_i r$ sobre un intervalo de longitud $r\ge1$. Se usa $J_i R_e=o(1)$ y $\rho_0\le\rho$, como en [49, §2]. Las cotas de una sola ley se conservan con constantes uniformes.

Escribimos $L_i(T)$ para la diferencia de esperanzas de $\Phi_z$ del máximo, con todos los cortes en $[-T,T]$, cambiando el factor $i$ de $P_i$ a $Q_i'$ y dejando las leyes exteriores iguales. Se aplican [48, (7)–(10)] con $e=E_i$, $B_1,B_2$ acotados por constantes independientes de $A$. En particular si $b$ está acotado por $b_0$ entonces
$$
               |L_i(W)|\le C E_i\,\tau_i^{(1-2p)/3}.             \tag{1}
$$
Basta cortar a $8R_0$ por [48, (7)–(8)] y allí usar (B) en la pieza $i$ con diámetro $16R_0\tau_i^{-2/3}$, condicionando en las demás. La constante de (1) depende de $b_0,R_0$ y de los parámetros generales, sin requerir una cota inferior fija sobre las fracciones en su valor. El umbral para $\ell$ sí puede depender de ellas.

## 2. Expansión con separadores libres

Supongamos una serie de posiciones que se varían, separadas cada dos consecutivas por una franja de referencia independiente no vacía con proporción de límite positivo. Se utilizan sólo factores de referencia en las demás posiciones. Denotemos por $\mathcal D(T)$ la diferencia de pruebas entre el producto con todas esas posiciones de ley $Q_i'$ y el de referencia, y ahora por $L_i(T)$ las sustituciones individuales con **todos** los demás factores de referencia. Entonces al tope $W$ de [48],
$$
              \mathcal D(W)-\sum_i L_i(W)=o(e_m).                \tag{2}
$$
La suma se restringe a las posiciones que se varían. La afirmación es para la lista y parámetros fijos antes del paso a $\ell$ grande. Se supone que inmediatamente después de cada posición variada salvo la última hay un separador de referencia.

En efecto, a tope fijo $T\ge8R_0$, las distancias $d_i$ de [29, (5)–(6)] (allí son seminormas, aquí las designamos por $\delta_i$ para distinguirlas de las alturas) satisfacen
$$
           \delta_i\le C E_i\, \tau_i^{(1-2p)/3}(2T)^p
                         \le C_{T,A,\{\tau_j\}} e_m .
$$
Se toman los intervalos comunes de cortes y las dos ventanas exteriores compactas en las unidades de $t$. El cambio en las coordenadas y alturas del separador es por $\tau^{2/3},\tau^{1/3}$, con $\tau$ su fracción, por lo que se está en [29, §2] con el escalamiento de [28]. Los números de filas de los separadores tienden a infinito. La referencia en cada posición que cambia tiene norma tensa por [44, §4]. Así los factores $\omega_i$ de [29, (6)] son $o(1)$ y el error de (2) a tope fijo es $o(e_m)$.

Para pasar a $W$ se telescopa $\mathcal D$ coherentemente a ambos topes, con una posición variada por vez, y se procede igualmente con los $L_i$ de referencia. Por [48, (7)–(8)] la diferencia entre los errores de la expansión a ambos topes, dividida por $e_m$, tiene límite superior acotado por
$$
            C_{A,b,\{\tau_j\}}\big(T^{p-(2-\rho)h}
                                      + T^{p-(2-\rho_0)q}\big),
$$
con $q$ suficientemente grande. Se hace $T\to\infty$ y resulta (2). No se exige una estimación en variación total de las transiciones en el intervalo creciente. Tampoco se usa la expansión para estimar el costo de cambiar los separadores reales por los libres.
## 3. Sustitución junto a un flanco que llega a un extremo

Supongamos $b\le b_0$ y que el factor que se cambia, de fracción $\tau=\tau_i$ con límite $\tau^0$, tiene a un lado un solo factor hasta la punta del producto, de fracción $\gamma$ de límite $\gamma^0\ge c_0>0$. Puede ser de referencia o real con el cambio de centro de §1. Al otro lado se permiten cualesquiera factores de §1, o ninguno. Supongamos que en el límite la fracción mínima de la lista es $\ge c_0\tau^0$. Uniformemente en estos datos, para $\tau^0$ suficientemente pequeño,
$$
          \limsup_{\ell\to\infty}\frac{|L_i(W)|}{E_i}
                                    \le C(\tau^0)^{1/4}.         \tag{3}
$$
Tanto la constante como el umbral de pequeñez para $\tau^0$ dependen de $c_0,b_0,R_0$ y los parámetros generales. No dependen de $A$ ni de las fracciones de la lista. El orden es primero el límite superior en $\ell$ para fracciones de límite positivo, después la comparación en $\tau^0$.

En efecto pongamos $M=(\gamma^0/\tau^0)^{1/3}$, $T=(\log(2+M))^4$ y tomemos $M$ suficientemente grande para $T\ge8R_0$. En [48, (7), (10)] podemos tomar $\kappa\le C_{c_0} M^3$ en el límite superior. Se verifican las hipótesis para (10) a todas las alturas de los factores exteriores por (B) a alturas menores y los cambios de centro de §1. Las colas al restringir de $W$ a $T$, después de dividir por $E_i$ y en límite superior, cuestan
$$
 C\left((\tau^0)^{\lambda_h} T^{p-(2-\rho)h}
     +(\tau^0)^{(1-2p)/3}(1+C_{c_0} M^3)^2 e^{-c T^2}\right)
                                                     \le C M^{-2}.
$$
Las potencias fijas del polilogaritmo no afectan a la segunda comparación.

Denotemos ahora por $F$ el perfil que viene del flanco único de altura $\gamma t$, y por $G$ el otro, en las unidades de la pieza de altura $\tau t$. Ambos son independientes entre sí y de la pieza. Se puede trabajar en
$$
       I=[-T\tau^{-2/3},T\tau^{-2/3}]
$$
en esas unidades, prolongando la entrada por $-\infty$ si está en la punta sin factores. El diámetro de $I$ es $\le K M^2$ con $K$ polilogarítmico en $M$ y constantes según $c_0$. Las ventanas de entrada y salida en unidades del flanco están en un intervalo de tamaño $\le C_{c_0}T$, ya que en las unidades de $t$ esas coordenadas están entre $-T$ y $T$. Si es real se aplica [47, (2)] al perfil completo en tal compacto fijo antes de crecer $\ell$, e igualmente al leer al revés. En las unidades de la pieza, el error sigue tendiendo a cero en probabilidad, pues el cociente de las escalas de altura tiende al número fijo $M$. El cambio de centro en el flanco se admite por [47, §3]. El acoplamiento se toma independiente de los otros factores. Si el flanco es libre se usa directamente su perfil.

Para ese perfil de referencia, [30, (1)–(3)] proporciona el encierro de incrementos e independencia exigidos por [42, (2)], en la orientación correspondiente. En efecto si $M_\ell=(\gamma/\tau)^{1/3}$, el cambio de variables en el perfil de referencia tiene forma $M_\ell H_0(x/M_\ell^2)$, con la entrada en las unidades del flanco. La varianza se conserva y las derivas se dividen por $M_\ell\sim M$. El tamaño de las ventanas y el cociente de los factores se absorben en el polilogaritmo y en constantes según $c_0$. Por [42, (4) y §6] para el par **ya trasladado** $Q_i',P_i$, de tamaño $C E_i$, el costo en las unidades de la pieza al promediar el valor absoluto de la diferencia condicional en $F,G$ es
$$
                  \le C E_i M^{6p\alpha+o(1)}+o_M(E_i).
$$
Aquí el primer $o(1)$ es al crecer $M$, y el segundo error es relativo a $E_i$ al crecer $\ell$ con $M$ y las fracciones límites fijos. El primer término usa constantes uniformes por §1, incluso si $J_i/e_{d_i}$ crece al cambiar $M$ después. Basta en los errores del acoplamiento de [47] la cota condicional (B) de tamaño $C E_i M^{3p}$ con $M$ fijo. La lectura desde la derecha está permitida por [42, §5].

Como $6p\alpha<1/4$, al volver a las unidades de $t$ se paga a lo sumo $C (\tau^0)^{1/3} M^{1/4}$ en límite superior relativo a $E_i$, que es $\le C(\tau^0)^{1/4}$. Esto y la cota de las colas prueban (3). En esta prueba el desplazamiento de centro se pagó dentro de las cuatro pruebas locales mediante [39, (8)], lo que evita una pérdida de diámetro en el cálculo final.

La hipótesis de una única franja hasta una punta permite usar un perfil **completo** de franja en [47]. Se puede obtener reuniendo factores en $W$ por [48, §2] si sus leyes y sus centros crudos lo permiten. No es lícito reunirlos por la misma razón en una ventana de cortes fija.
