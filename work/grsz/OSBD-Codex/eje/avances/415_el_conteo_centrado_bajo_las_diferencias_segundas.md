# El conteo centrado bajo las diferencias segundas

**15 de diciembre de 2026. Objetivo A.** Usamos el selector de [414] por separado en cada paso de la interpolación de [338]. Así los nodos que impiden transferir la parte lineal al paso doble llevan el precio de una brecha pequeña con el corte todavía competitivo. La prueba requiere volver a la suma completa de orden uno antes de hacer la selección de cada escala.

## 1. Afirmación

Tomamos la raíz y los corredores de [414, §1]. Sean $J$ un intervalo de entre $H/4$ y $H$ filas posteriores a $f+m$, con márgenes de proporción fija, y
$$
 \begin{gathered}
    \ell^\eta\le m\le H/4,\qquad H\le\min(\ell^3,M\ell^{-\eta}),\\
    \sqrt\ell\,\ell^\eta\le d\le s_m\ell^{-\eta},\qquad
                     1\le b_0\le b\le d\ell^{-\eta}.
 \end{gathered}
$$
La ley es ordinaria y los parámetros deterministas. Usamos la canónica inferior de [151], los últimos cruces y
$$
 \begin{gathered}
     p=(1+\sqrt\lambda)^{-2},\qquad
         X_I=N_I-p |I|-p'(\lambda)(V_I-\lambda|I|),\\
       q_H=H/\ell,\qquad T_d=b s_H/d^2 ,
 \end{gathered}
$$
donde $N_I,V_I$ son el número de filas omitidas y la duración en $I\subseteq J$ para la canónica **libre**. Para dos desplazamientos enteros $g^\pm$ de módulo $\le b$ en la cara anterior de $f$ filas, sea
$$
             S=\sum_j\{W_j(g^+(x_j))-W_j(g^-(x_j))\}
$$
la suma completa de [125, (3)] en los nodos interiores de [126, §2], paso temporal $d^2$. La malla cubre todo el corredor de los óptimos de la raíz con un margen de ancho $w_M$ salvo fallo de potencia arbitraria. Usamos $K$ para polilogaritmos, permitiendo fijar los umbrales según las potencias de excepción. Ambos desplazamientos están definidos en el corredor ampliado y satisfacen [338, §1], en particular son comunes en las fibras buenas y constantes en intervalos con $G_f>B_1$, para el mismo $B_1\le d\ell^{-\eta}$, aumentando $B_1$ hasta $2b$ y reduciendo el margen si hace falta. Pedimos $|g^+-g^-|\le K b_0$ en la regularidad de la ley original. Se admite $g^-=0$.

Para todo $\epsilon>0$ se cumple
$$
  \boxed{\displaystyle
       |\mathbb E S X_J|
              \le C_\epsilon\ell^\epsilon q_H\,\mathfrak p\,
      \left\{ m^{-2/3}\frac{b_0}{s_m}
                       + H^{-2/3}\frac{b_0}{b}T_d^2\right\}.}        \tag{1}
$$
Siempre vale con $\mathfrak p=1$. Se admite $\mathfrak p=R_0/\ell$ con la hipótesis siguiente de omisión.

* $m\le\ell$ y hay un conjunto determinista de $1\le R_0\le\ell$ filas como en [414, §3]. Para cada escala $a$ de §2, en la regularidad simultánea, si en algún nodo $x$ de esa escala $g^+(x)\ne g^-(x)$ y $C(x)+F(x)\ge L-K a$ en la raíz original, hay un prefijo hasta $x$ que prueba la condición de [414, §3] para ese conjunto. Es decir, tiene valor $\ge C(x)-K'a$, omite una de esas filas y su déficit local en la banda de $9r$ es $\le\ell^\zeta$, $r=\lceil(a/\sqrt\ell)^3\rceil$. Se pide esto para todo polilogaritmo $K$, con $K'$ apropiado, y todo $\zeta>0$ fijo. Basta que valga para las escalas con cualquier margen fijo entre $a$ y $s_m$, con constantes según el margen.

Para esta opción usaremos que un corte de déficit $\le K a$ en la raíz reducida de [414] también tiene déficit $\le K'a$ en la original si está en el corredor. En efecto, desde un óptimo reducido que pasa por ese corte entre los que lo respetan, insertamos las $p_0$ filas retiradas a duración exacta como en [414, §2]. Aplicamos la cota superior de esa prueba a un óptimo global original. Los dos valores libres globales se corresponden con error $\le K'a$ tras la adición del centro de las $p_0$ filas, y el corte en $f$ no cambia al insertar. Esto demuestra la implicación. En particular si $e_j=1$ en [414] y hay diferencia de desplazamientos en un nodo de la misma malla a distancia $\le2a^2$ de $x_j$, vale allí $\mathcal D_j$ para un umbral suficiente. Se usa primero la tercera propiedad de [414, §1] a distancia $2a^2$. Después de deducir la omisión se aumenta $K_2$ en $\mathcal P_j,\mathcal D_j$ de esa nota. El selector queda fijo, pues su $K_5$ se determina por (2) de allí y el módulo en las distancias $\le2a^2$ entre un corte de $I_j$ y $x_{j-1}$.

## 2. Pesos que se pueden seleccionar

Tomamos los pasos $a^2=2^\nu d^2$ desde $\nu=0$ hasta el último con $a\le s_m\ell^{-\delta}$, para $0<\delta<\eta$ arbitrariamente pequeño. En cada nivel la malla siguiente conserva los nodos pares. Todas se prolongan en el corredor ampliado. Sean $\mu=1+\lambda^{-1/2}$, $C_j=C(x_j)$ y
$$
       L_j^{(a)}=\alpha_j\,\frac{2C_j-C_{j-1}-C_{j+1}}{\mu a^2},
             \qquad \alpha_j=\mathbf1_{\mathcal B_j}
$$
en la notación de [125, (2)] con $a$ en lugar de $d$. Se usa un mismo $Q$ suficientemente grande como en [338, §2].

Para cada nodo el peso $L_j^{(a)}$ tiene media condicional de potencia arbitrariamente pequeña, dada la información exterior de [125, §3]. En efecto si hay una realización buena, se quita el piso y el tubo salvo fallo arbitrario como allí. La expresión central $2v-n$ es centrada para el reparto binomial de $n=C_{j+1}-C_{j-1}$ puntos con $v=C_j-C_{j-1}$. Se tiene $n\le4a^2$ en los datos en uso y fuera del suceso bueno se puso cero. Si no hay realización buena el peso ya es cero. Se puede multiplicar por cualquier factor de tope polinómico común en las realizaciones buenas de la fibra y por los datos de las filas posteriores. Vale el mismo centrado para los pesos $W_j$ por [125, (4)] aplicado a la constante.

Consideremos en una escala fija una suma $\sum_j Z_j$ de tales pesos con sus multiplicadores comunes, incluyendo combinaciones finitas por nodo, de tamaño polinómico. Se entiende que cada sumando del nodo sólo lee la cara anterior hasta $f$. Dividimos $J$ en piezas deterministas $I$ de tamaños entre $r$ y $2r$ con $r=\lceil(a/\sqrt\ell)^3\rceil$, agregando el sobrante a la última. Cabe por $r/m\le C\ell^{-3\delta}$ y $|J|\ge H/4$. Para cada pieza tomamos el selector de [414] a ese paso, con sus propios $l_0,g_0$. Entonces
$$
     \mathbb E\left[X_I\sum_j Z_j\right]
        =\mathbb E\left[X_I\sum_j e_j Z_j\right]+O_A(\ell^{-A})
                                                   \quad(A>0).       \tag{2}
$$
En efecto cuando $e_j=0$ en la regularidad, todos los cortes óptimos en $f$ están fuera del interior de $I_j$. Escogiendo el último máximo sólo fuera de ese interior y desde él la canónica del sufijo, se recuperan tanto $N_I$ como $V_I$ por [134, §2]. Las filas de $I$ son posteriores al corte y los dos cruces que fijan la duración están en el sufijo. El funcional así restringido tiene tope polinómico, se puede poner cero ante datos ilegales y es común en la fibra. Se reemplaza por él $X_I$ en el término con $1-e_j$, pagando las excepciones por las cotas polinómicas. El multiplicador $1-e_j$ es también exterior a la fibra del nodo. El centrado anterior prueba (2) tras sumar. No se exige que la regularidad sea exterior.

Si en la regularidad $|Z_j|\le K U_a$ y la probabilidad de que exista un $e_j Z_j\ne0$ es $\le C_\beta\ell^\beta P_a$ para cada $\beta>0$ y cada pieza, se deduce
$$
        \left|\mathbb E\left[X_J\sum_j Z_j\right]\right|
             \le C_\beta\ell^\beta q_H r^{-2/3} U_a P_a
                                            +O_A(\ell^{-A}) .       \tag{3}
$$
En efecto $\sum_j e_j Z_j$ lee sólo hasta $l_0$ y desde $g_0$. Se trunca a $C_{\beta'}\ell^{\beta'}U_a$ con $\beta'>0$ arbitrariamente pequeño usando [414, §1], sin aumentar el soporte. En [348, (6)] con retardo $r$ y $h=|I|$ se aplica el test así normalizado, incluyendo el factor de soporte. Todas las hipótesis se cumplen pues $r$ crece como potencia, $h\le H\le\ell^3$, la pieza tiene ambos márgenes macroscópicos y $l_0+r=\min I$, $g_0-r=\max I$. Se eligen pérdidas menores que $\beta/4$ en los factores y se retiran los truncamientos con fallo arbitrario. Los $U_a$ utilizados están entre potencias fijas. Sumando sobre las piezas se usa la aditividad exacta de $X_I$ por la misma canónica y $\sum_I q_{|I|}\le q_H$.

## 3. Parte no lineal y último paso

Sea $u_j=g^+(x_j)-g^-(x_j)$. En la malla inicial tomamos
$$
      Z_j=W_j(g^+(x_j))-W_j(g^-(x_j))-u_j L_j^{(d)}
$$
en los nodos usados en $S$. Son pesos de §2. En la regularidad
$$
                         |Z_j|\le K b_0 b /d^2 .                    \tag{4}
$$
Para comprobarlo escribamos $v,n$ como en §2 a paso $d^2$ y $p_i=2^{-n}\binom ni$. En un nodo bueno, para $-b\le h<h+1\le b$, ambas evaluaciones de $\psi$ son uno en la regularidad y
$$
 \begin{aligned}
  W_j(h+1)-W_j(h)
     &=\frac{p_{v+h}}{p_v}\frac{2(v+h)+1-n}{v+h+1}\\
     &=\frac{2v-n}{\mu d^2}+O(K b/d^2).
 \end{aligned}
$$
En efecto $v=\mu d^2+O(Kd)$, $2v-n=O(Kd)$ y $p_{v+h}/p_v=1+O(K b/d)$ como en [338, §2]. En un nodo malo todos los términos de (4) son cero. Sumando con signo y usando el tope de la diferencia resulta (4). Si $Z_j\ne0$ entonces $u_j\ne0$. En (3) se puede usar $P_d=\mathfrak p$ por la implicación de §1 y [414, (3)] con $d_0=0$, o la cota trivial para $\mathfrak p=1$. Como
$$
         r^{-2/3} b_0 b/d^2\asymp H^{-2/3}(b_0/b)T_d^2 ,
$$
se obtiene el segundo término en (1).

Sea $S_a$ la suma de $u_j L_j^{(a)}$ en los nodos de ese nivel contenidos en el intervalo cerrado que va del primer al último nodo usado en $S$. Para el último $a=a_*$ se usa (3) con $U_{a_*}=b_0/a_*$ y $P_{a_*}=\mathfrak p$ como antes, por $|2C_j-C_{j-1}-C_{j+1}|\le Ka_*$ en la regularidad. Puesto que $a_*>s_m\ell^{-\delta}/\sqrt2$, el costo a pérdidas arbitrarias es a lo sumo
$$
            C\ell^{3\delta}q_H\mathfrak p\,m^{-2/3} b_0/s_m .      \tag{5}
$$

## 4. Transferencia entre pasos

Resta comparar $S_a$ y $S_{\sqrt2a}$. Extendemos la suma fina por dos nodos a cada lado si hace falta. Denotamos por $t_j$ el indicador determinista de pertenencia del nodo fino al intervalo usado en $S_a$, cero en el exterior. En los índices pares $\gamma_j$ es el indicador de bondad de [338, §3] a paso doble sin la condición sobre la distancia del perfil a la cuerda. Definimos
$$
    v_j=t_j \gamma_j u_j\quad(j\text{ par}),\qquad
    v_j=(v_{j-1}+v_{j+1})/2\quad(j\text{ impar}),\qquad
    r_j=t_j u_j-v_j .
$$
Para un índice par $\gamma_j$ se calcula sólo con $C_{j-2},C_{j+2}$ y $B_f$. Para un impar los dos $\gamma$ se calculan sólo con valores en el exterior de la fibra fina de $j$, incluidos a lo sumo sus extremos, y con $B_f$. Este segundo perfil es común en las realizaciones buenas de esa fibra, por [125, §3]. Todos los desplazamientos usados son comunes. Así $r_j L_j^{(a)}$ es peso admisible en (2).

En la regularidad $\gamma_j$ coincide con la bondad completa a paso doble. Si vale uno, los tres nodos finos $j-1,j,j+1$ son buenos y los desplazamientos son constantes en el intervalo doble por [338, §3]. Por tanto $\alpha_j v_j=v_j$ en todos los índices. Agrupando el aporte de cada par con las dos mitades de sus vecinos impares y usando la identidad de [338, §5] resulta
$$
                 S_a-S_{\sqrt2a}=\sum_j r_j L_j^{(a)}              \tag{6}
$$
en la regularidad. La extensión por ceros de $t_j$ incluye todos los aportes de las puntas, aun cuando el primer o el último nodo usado sea impar. Se paga la excepción de (6) sólo en la esperanza tras la multiplicación por $X_J$.

En (3) los índices con cambio de $t_j$ a distancia uno son irrelevantes. Pueden suprimirse de la derecha de (6) al tomar la media con $X_J$ por (2) y [414, §1], ya que están en los bordes del corredor, donde el selector es cero salvo fallo arbitrario. Para esta última afirmación se elige el corredor inicial de [126] con margen para todas las regularidades, incluidos los cortes de déficit $\le K s_m$ en la raíz original. Se usa la implicación de §1 y [08, (2)]. Equivalentemente para estos índices se puede aplicar directamente el centrado de §2 con el último óptimo fuera de $I_j$ en la raíz original, sin ningún selector.

Para los demás, si $r_j\ne0$, algún indicador $\gamma$ del índice o sus vecinos vale cero. En efecto si todos los que intervienen valen uno la constancia de ambos desplazamientos en sus intervalos da $v_j=t_j u_j$. El fallo de $\gamma$ requiere $G_f\le K a$ en el intervalo doble por la regularidad de la cuenta y la cuerda. Así vale $\mathcal P_j$ de [414]. Además algún $u_i$ a distancia de índices $\le1$ es no nulo. En el caso con hipótesis de omisión se ha obtenido también $\mathcal D_j$ si $e_j=1$. Todo esto se usa en la ley original tras (2).

De aquí que en (3) sirvan
$$
          U_a=b_0/a,\qquad P_a=\mathfrak p(a/s_m)^4
$$
por [414, (1) o (3)]. El costo por nivel, a pérdidas arbitrarias y sin los errores de potencia arbitraria, es a lo sumo
$$
      C q_H\mathfrak p\, r^{-2/3}(b_0/a)(a/s_m)^4
            \le C' q_H\mathfrak p\,m^{-2/3}(b_0/s_m)(a/s_m).
$$
La suma es geométrica desde el último nivel. Con (4)–(5), eligiendo $3\delta<\epsilon/2$ y las demás pérdidas según $\epsilon$, se obtiene (1). En particular con $m\asymp H$ y $\mathfrak p=1$ el primer costo ya no contiene el factor $s_m/d$ que aparecía en [346, (6)] aplicado al conteo. $\square$
