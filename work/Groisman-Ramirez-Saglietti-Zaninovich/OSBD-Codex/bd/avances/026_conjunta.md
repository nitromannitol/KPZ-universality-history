# 026 · Componentes normales comunes a varias lecturas

14 de diciembre de 2026, versión 1. BD lateral clásico en la recta, relojes ordinarios compartidos. Se usan 001 v2 §§1–3, 007 v2 §3, 010 v2 §§1–2, 014 v2 §§1–4, 019 v1 §2 y 020 v1 §§2–5. Ampliamos la adenda del dictamen de 020 a distancias con varios exponentes y a grupos que se solapan al cambiar de escala.

## 1. Lecturas, distancias y contribuciones

A tiempo $T$ consideremos $m$ lecturas $F_l$ con $m$ fijo, cada una de las clases de (107). Los perfiles iniciales son conjuntamente independientes de los relojes, aunque pueden estar acoplados entre sí. Cada pendiente límite $r_l$ es interior, $j_l=v(r_l)$ e $I_l=\partial v(r_l)$. Para semilla $r_l=R(c_l)$, donde la dirección converge a $c_l\in\mathcal I$, y se usa $H^+$. Sean $L=\log T$ y $X_l=(F_l-b_l(T))/\sqrt L$ para centros deterministas.

Contamos los extremos finales, y si todas las lecturas son de semilla podemos contar simultáneamente los iniciales. Para cada tipo de extremo $e$ se denota la posición de la lectura $l$ por $z_l^e$. Supongamos que existen los límites
$$
      \gamma^e_{lh}=\lim_{T\to\infty}
             \min\left(1,\frac{\log(1+|z_l^e-z_h^e|)}{\log T}\right).
$$
Se cumple $\gamma^e_{ll}=0$ y $\gamma^e_{lh}\le\max(\gamma^e_{lk},\gamma^e_{kh})$. Para cada extremo partimos $[0,1]$ por los distintos exponentes obtenidos, incluyendo cero y uno. En cada intervalo abierto $(a,b)$ entre puntos consecutivos usamos las clases de equivalencia de $\gamma^e_{lh}\le a$. Cada índice $g$ consta de un extremo, uno de esos intervalos y una clase $C_g$. Para cada índice elegimos
$$
              B_g>\left|\bigcup_{l\in C_g}I_l\right|,\qquad
     A_{lg}=\mathbf1_{\{l\in C_g\}}\, j_l\sqrt{(b-a)/B_g},
$$
con longitud de Lebesgue en la primera expresión. También se admite la igualdad cuando la longitud es positiva.

Existen integrales compensadas $Z_g$ de pesos deterministas, de varianza uno e independientes entre sí, con la siguiente propiedad. Con $Z=(Z_g)$, $Y=X-AZ$ y $G$ vector normal estándar independiente de todas las variables originales,
$$
 \begin{aligned}
 d_{\rm BL}\big(\mathcal L(Y,Z),\mathcal L(Y,G)\big)&\longrightarrow0,\\
               \operatorname{Cov}(X_l,Z_g)&\longrightarrow A_{lg}.
 \end{aligned}
 \tag{147}
$$
Por tanto, para cada vector real $w$ fijo,
$$
 \operatorname{Var}(w\cdot X)=\operatorname{Var}(w\cdot Y)
                              +|A^{\mathsf T}w|^2+o(1).
 \tag{148}
$$
Cuando todos los $I_l$ son el mismo intervalo de longitud $D>0$ y las pendientes coinciden, tomando los coeficientes extremos la matriz de la parte normal es
$$
               (AA^{\mathsf T})_{lh}
                 =\frac{v(r)^2}{D}\sum_e(1-\gamma^e_{lh}) .
 \tag{149}
$$
En efecto dos etiquetas pertenecen a una misma clase en los intervalos de escala por encima de su exponente de separación, de longitud total $1-\gamma^e_{lh}$ para cada extremo. Esto identifica la contribución común. La covarianza del residuo puede contribuir con cualquier signo en una entrada fuera de la diagonal.

## 2. Ventanas y generador restringido

Basta inicialmente demostrar (147) con longitudes de escala $b-a-2\epsilon$ en lugar de $b-a$, para $\epsilon>0$ menor que la cuarta parte de todas las longitudes y $B_g$ estrictamente mayor que la longitud exigida. Para cada $g$ sea $z_g$ una posición representativa de la clase. Tomamos $u=T-s$ en el extremo final y $u=s$ en el inicial. En
$$
                     T^{a+\epsilon}\le u\le T^{b-\epsilon}
$$
usamos el peso
$$
 w_i^g(s)=\frac{\rho_g(u)}{u\sqrt{V_g}}\,\chi_g(d_i^g),\qquad
 d_i^g=\begin{cases}
             (z_g-i)/u&\text{al final},\\
             (i-z_g)/u&\text{al inicio}.
          \end{cases}
$$
Tomamos $\chi_g$ entre cero y uno de clase $C^1$, de soporte compacto, igual a uno en una vecindad de la unión de intervalos de su clase, con integral de su cuadrado $B_g$. Se puede construir aproximando cada componente de la unión y ampliando el soporte hasta lograr esa integral. El corte $\rho_g$ es análogo al de 020 §2, con transiciones hasta el doble del extremo inferior y desde la mitad del superior, nulo fuera de la ventana. Así, por (112) con traslación de los extremos, la normalización a varianza uno cumple
$$
                V_g=B_g(b-a-2\epsilon)L+O(1).
$$
Los pesos se anulan fuera de las ventanas. Sus soportes espacio-temporales son disjuntos para $T$ grande, por las separaciones de tiempo y por la distancia $\ge T^{b-o(1)}$ entre clases distintas a la misma escala. Dentro de la clase las distancias son $\le T^{a+o(1)}$, por lo que para las velocidades de cada etiqueta sus bandas de (108) con margen suficientemente pequeño quedan donde $\chi_g=1$.


Fijemos un índice $g$ y la caja espacial $B$ de radio $\lfloor T^{b-\epsilon/2}\rfloor$ alrededor de $z_g$. Para toda la duración entre su ventana y el extremo, las posiciones de las etiquetas de su clase están a distancia $o(T^{b-\epsilon/2})$ del centro. Las de las etiquetas ajenas están a distancia mucho mayor que el radio. La caja contiene el soporte del peso de $g$.

Para una función de prueba $\psi(X,Z)$ de norma $C_b^2$ acotada por uno, escribimos la expresión para $J(s)$ de 020 §2 con suma sólo sobre $i\in B$, pesos vectoriales y una marca común para todas las lecturas. La fórmula (113) adquiere un término adicional en el integrando, una suma en los dos pares vecinos $i\in B$, $j\notin B$, de
$$
 \mathbb E\left[\psi(X^{ji},Z+w_j+w_i)
                       -\psi(X^{ij},Z+w_i+w_j)\right],
$$
con las inserciones aplicadas en el orden escrito y $w_i=(w_i^g(s))_g$. En efecto en caja finita, al derivar la transición con el generador restringido insertado, queda el conmutador del generador completo con el restringido. Se cancelan los términos internos, las traslaciones y derivadas en $Z$ conmutan con todos los operadores de perfil, y sólo quedan los pares fronterizos. La identidad pasa a la recta por estabilización para $T$ fijo.

Entre la ventana y el extremo escogido el error de frontera es $\le C\exp(-b_0 T^{b-\epsilon/2})$ para algún $b_0>0$. En el caso final, para que cambie una lectura hace falta acceso desde la arista a un destino en duración $\le T^{b-\epsilon}$. En el inicial sólo usamos semillas y se necesita que una de las columnas o una vecina sea ya accesible desde una de las semillas. En los dos casos se usa 001 §1 y la prueba acotada. Esto justifica mover la inserción en la caja $B$ hacia el extremo correspondiente. Las derivadas de todos los pesos y la retirada de los desplazamientos de $Z$ cuestan $O(1/L)$ exactamente como en (112)–(114), usando el número fijo de ventanas y $\sum_l\sum_i\mathbb E D_{i,s}F_l\le C$. En particular se incluyen las ventanas de otras escalas que hayan quedado entre la elegida y el extremo.

## 3. Actividades en los dos extremos

Escribamos $X_i^s$ para la inserción simultánea en todos los perfiles. El resultado de la comparación en $B$, para $s$ en la ventana de $g$, es
$$
 \sum_{i\in B}\mathbb E[\psi(X_i^s,Z)-\psi(X,Z)]
      =L^{-1/2}\sum_{l\in C_g} j_l\,\mathbb E\psi_{x_l}(X,Z)
                      +o(L^{-1/2}).
 \tag{150}
$$
En el extremo final la actualización sólo afecta a las etiquetas de la clase, cada una en su sitio final. Aunque varias compartan el mismo sitio, sus actividades tienen segundas normas acotadas y el error conjunto de Taylor es $O(1/L)$. Se aproximan esas actividades por rectas cortas en las últimas $M$ unidades y se detienen **todas** las lecturas y las integrales a tiempo $T-M$. Como en 020 §3, basta la independencia entre los dos intervalos para separar la media de cada actividad por separado. Se hace primero $T\to\infty$ y después $M\to\infty$.

En el extremo inicial, para una etiqueta con semilla en $x$ y destino $y$, sólo se puede ganar insertando en $x$ o sus dos vecinos. La suma de las tres respuestas en altura es
$$
      A^{\rm ini}=\mathbf1_{\{H_{0,T}(x,y)>-\infty\}}
          +\sum_{\sigma=\pm1}
              \big(H^+_{0,T}(x+\sigma,y)-H^+_{0,T}(x,y)\big)^+ .
$$
En efecto la marca central levanta la semilla en uno y una vecina crea allí otra semilla del mismo valor inicial. Por (57) la segunda norma está acotada. La media tiende a $j_l$ por (78)–(79) al corte cero. Todos estos sitios están en $B$ para la clase escogida y fuera para las demás.


Para separar la actividad inicial, retrasamos a $M$ el comienzo de todas las semillas y retiramos $[0,M]$ de las integrales. El cambio normalizado en las alturas tiende a cero en primera media. En efecto esperar sin cobrar hasta $M$ era admisible, y la diferencia de medias entre duraciones $T$ y $T-M$ es $O(M)$ por la cota de actividad final de 014 §1 y compensación a extremos fijos. Para las integrales, a $M$ fijo y $T$ grande sus pesos iniciales aún no han empezado.

Para un perfil $h$ finito en $[x-2,x+2]$ pongamos
$$
  U_z(h)=\max_{|n|\le1}\{h_{z+n}+\mathbf1_{\{n=0\}}\},
 \qquad
  B(h)=1+\sum_{\sigma=\pm1}\big(U_{x+\sigma}(h)-U_x(h)\big)^+ .
$$
Aquí $B(h)$ es una función, distinta de la caja $B$. Es Lipschitz en los cuatro gradientes por invariancia aditiva. Si la última marca de $y$ tiene tiempo $\tau\ge T-\sqrt T$, por (54) se tiene $A^{\rm ini}=B(\widehat h)$ para la semilla invertida desde $y$ a edad $\tau$, siempre que sean accesibles los cinco sitios en la losa invertida. La excepción de la última marca tiene probabilidad $e^{-\sqrt T}$ y la de acceso es exponencial en $T$ condicionalmente en $\tau$ en el rango indicado, por (10).

Apliquemos $B$ al perfil de recta de pendiente $-r_l$ a edad $M$ en el orden inverso de los relojes originales de $[0,M]$, obteniendo $B_M$. En la losa invertida esa ventana es precisamente la última de duración $M$. Condicionalmente en $\tau$ en el rango anterior, la dirección invertida converge a $-c_l$. Por 014 §2 se compara la semilla invertida con el equilibrio a pendiente $-r_l$ y por (39) se compara éste con la recta corta. La uniformidad en $\tau$ se sigue aplicando esto a cualquier sucesión en su rango. En las excepciones se usa Cauchy con las segundas normas de $A^{\rm ini}$ y $B_M$ acotadas por (57) y (24) con la extensión de 010 §2. Así
$$
      \lim_{M\to\infty}\limsup_{T\to\infty}
                      \mathbb E|A^{\rm ini}-B_M|=0.
$$
En la ley original, sin condicionar en $\tau$, $B_M$ es independiente de las lecturas y las integrales truncadas. La cota Lipschitz de las derivadas y el mismo argumento que al final prueban (150) para el extremo inicial.

## 4. Ecuaciones normales simultáneas

Denotemos por $A^\epsilon$ la matriz con longitudes abreviadas. Aplicamos la fórmula de adición de un punto para $Z_g$ como en 020 §3. Las ventanas disjuntas hacen que en su soporte se desplace sólo esa coordenada de la integral. Su contribución es $\mathbb E\psi_{z_g}(X,Z)+o(1)$, donde el subíndice indica derivada respecto de la coordenada de la integral. En la parte de altura se sustituye $\chi_g$ por uno sólo dentro de la caja. La suma de las medias de respuesta en los sitios de error es exponencialmente pequeña en $u$ por (108) para todas las lecturas. En efecto los sitios de error están fuera de cada una de sus bandas, propias o ajenas. Por (150) y $\int\rho_g(u)du/u=(b-a-2\epsilon)L+O(1)$,
$$
 \mathbb E\left[
   Z_g\psi-\psi_{z_g}-\sum_l A^\epsilon_{lg}\psi_{x_l}
                   \right]=o(1).
 \tag{151}
$$
El error es uniforme en una bola fija de pruebas con dos derivadas acotadas. Para la covarianza basta aplicar directamente la adición a $X_l$, usando la masa $j_l+o(1)$ dentro de la caja para los índices de la clase y la fuga exponencial de (108) para los demás.


Para la distancia conjunta, alisemos una prueba acotada Lipschitz $f(y,z)$ a radio fijo. Si conservamos el nombre $f$ después del alisado, definimos
$$
 \phi_g(y,z)=-\int_0^\infty e^{-s}
         \mathbb E[\partial_{z_g} f(y,e^{-s}z+\sqrt{1-e^{-2s}}G)]\,ds .
$$
Las normas hasta orden dos se controlan por las de $f$ hasta orden tres. Derivar la media normal interpolada respecto de $s$, integrar por partes en $G$ e integrar en $s$ da
$$
          \sum_g(\partial_{z_g}\phi_g-z_g\phi_g)
                            = f(y,z)-\mathbb E f(y,G).
$$
En (151) tomamos $\psi(x,z)=\phi_g(x-A^\epsilon z,z)$. Al derivar se cancelan los términos del primer argumento. Sumando y retirando el alisado se obtiene la primera línea de (147) para $A^\epsilon$ sin hipótesis de ajuste en $X$.

Elegimos una sola diagonal con $\epsilon\to0$ y, donde se pide el coeficiente extremo, $B_g$ decreciendo a la longitud de la unión. Se exigen los dos errores de (147) con la matriz de esa etapa tendiendo a cero. Sustituirla por la matriz límite en el residuo cuesta a lo sumo dos veces la norma de la diferencia de matrices por $\mathbb E|Z|$, uniformemente acotada la última por el número fijo de ventanas. Se concluyen (147) y por expansión de las covarianzas también (148).

## 5. Cuantiles y diferencia espacial estacionaria

Sea $w$ fijo, $\sigma=|A^{\mathsf T}w|>0$ y $Q_T(p)$ el cuantil inferior de nivel $p$ de $w\cdot X$. Como en 020 §4, la ley escalar se aproxima uniformemente en función de distribución por la de $w\cdot Y+\sigma G_1$, con $G_1$ normal estándar independiente. Para $0<p<q<1$,
$$
       \liminf_{T\to\infty}(Q_T(q)-Q_T(p))
                  \ge\sigma(\Phi^{-1}(q)-\Phi^{-1}(p)).
 \tag{152}
$$
Para verlo, sea $F$ la función de distribución de cualquier mezcla de traslaciones de esa normal de desviación $\sigma$, y $\varphi$ la densidad normal estándar. La función $\mathcal J=\varphi\circ\Phi^{-1}$ es cóncava pues su derivada es $-\Phi^{-1}$. Por Jensen, $F'\le\mathcal J(F)/\sigma$, y por tanto $(\Phi^{-1}\circ F)'\le1/\sigma$. Se integra entre cuantiles. Si la distancia uniforme de distribuciones es $\le\delta$, los cuantiles de la ley original están entre los dos de la mezcla de niveles desplazados en $\pm\delta$. Se envía $\delta$ a cero. Este argumento admite centros distintos en cada lectura y no presupone una ley límite para sus diferencias.

En particular realicemos $S_n=\sum_{i=1}^n(\eta_i-r)$ en equilibrio como $h_0(n)-h_n(n)-nr$. Con $T=n$ y $w=(1,-1)$ se tienen dos extremos finales separados con exponente uno. De (147)–(148),
$$
             \liminf_{n\to\infty}\frac{\operatorname{Var}S_n}{\log n}
                          \ge \frac{2v(r)^2}{|\partial v(r)|}.
 \tag{153}
$$
Con longitud cero se toman coeficientes arbitrariamente grandes pero fijos antes del límite, dando $+\infty$. En (152) para $S_n/\sqrt{\log n}$ se obtiene la raíz del lado derecho de (153) como factor, con la misma convención. Para una sola lectura de semilla el factor correspondiente es también $\sqrt{2}v(r)/\sqrt{|\partial v(r)|}$ y para la lectura plana $v(0)/\sqrt{2c_*}$.

