# Dos etapas de comparación bilateral con un centro de bloque

**13 de diciembre de 2026.** Se usa [15, (1)] con dos valores fijos del tamaño de bloque. La primera etapa lleva las visitas en intervalos hasta $\ell^3$. La segunda permite toda altura $\ell^Y$ con $Y<9/2$. La separación de [14] se aplica a la altura para la cual **ya** se tiene la comparación simultánea. Sólo después se aumenta esa altura.

## 1. Resultado

Con las convenciones de [08], $D_I$ es la pérdida respecto del libre al exigir al menos una marca recogida en cada fila del intervalo $I$. La ley de muestreo es de Poisson independiente de tasa uno. Las filas son consecutivas y se usan los dos límites laterales en los cortes. Para $h$ filas sean
$$
 q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\qquad
 e_h=1+\sqrt{q_h}+q_h h^{-1/3}.
$$
Escribimos $R_p=2^{\lfloor p\log_2\ell\rfloor}$, $v^{(p)}(\lambda)=v_{R_p}(\lambda)$ de [15, (1)]. En particular
$$
 v^{(3)}(\lambda)=\frac1{R_3}
   \mathbb E\big[D^\pi(R_3)\wedge\ell^{10}\big]
 \quad\text{en la raíz auxiliar de altura }\lceil\ell^{120}\rceil
 \text{ y pendiente temporal }\lambda.
$$

**Teorema.** Para todo $Y<9/2$, $\epsilon>0$ y todo grado de ventana fijo, simultáneamente en todas las cajas de altura $1\le H\le\ell^Y$, pendiente temporal $\lambda$ comparable con $\ell$ y todos los intervalos de filas,
$$
 \boxed{\quad
     |D_I-|I|v^{(3)}(\lambda)|\le C_\epsilon\ell^\epsilon e_H .
 \quad}                                                           \tag{1}
$$
La probabilidad de excepción es $O_A(\ell^{-A})$ con $A>0$ arbitrario, ajustando constantes. Las afirmaciones valen en cualquier compacto de $\lambda/\ell$ en $(0,\infty)$. El centro satisface [15, (3)], incluida la segunda desigualdad de regularidad en la pendiente con residuo $\ell^{-10}$. La misma conclusión (1) vale con $v^{(8/3)}$ hasta $H\le\ell^3$.

### Organización

Se usa el cuadro siguiente, suponiendo $3<Y<9/2$ para la segunda fila, lo que basta por restricción.
 
| Etapa | $R$ | Altura final $H_f$ | Centro previo $v_0$ de [15, (2)] | Disponibilidad de (H) para [14] |
|---|---|---|---|---|
| A | $R_{8/3}$ | $\ell^3$ | $\kappa/\lambda-b_P/\lambda^{3/2}$ | [06, (3)] y [10, (1)] hasta $\ell^3$ con su propio error |
| B | $R_3$ | $\ell^Y$ | $v^{(8/3)}$ | Sólo hasta la altura ya alcanzada en B, con $v_R$ |

En A, hasta $R$, el término $q_h\ell^{-5/6}$ de [06] y [10] es $\le\sqrt{q_h}$. Las constantes y la derivada de $v_0$ satisfacen [15, (2)] por [03, (13)] y [02, §1]. En B, hasta $R$, [15, (2)] será precisamente la conclusión de A con [15, (3)] para su centro, obtenida para cualquier grado de ventana. Esto incluye la caja auxiliar necesaria en B. Así, **al comenzar cada etapa** se tiene [15] para ese $R,v_0$. Queda disponible para $v_R$ el signo alto simultáneo hasta $H_f$ y el signo bajo hasta $R$, con pérdida arbitraria. En la etapa B se usará la comparación de A únicamente después de completarla.

## 2. Del signo bajo simultáneo a su media a la misma altura

En cada etapa fijamos $0<\eta<\min(1/100,(3/2-\log_\ell(H_f)/3)/100)$, una constante independiente de $\ell$. La reduciremos según $\epsilon$ al final. Supongamos probado el signo bajo
$$
 |I|v_R(\lambda)-D_I\le C\ell^\eta e_H                              \tag{2}
$$
simultáneamente hasta cierta altura $H_0$ con $R\le H_0\le H_f$, para todos los intervalos y los compactos requeridos. En A no se necesita (2) para este apartado. En B se utilizará en [14] junto con el signo alto ya probado. Se verifican (H), (B), (V) de esa nota para todas las alturas hasta $H_0$, tomando, para $u\ge\ell$,
$$
 \begin{array}{ll}
 {\rm A}:&
 B_u=\ell^\eta(1+\sqrt{q_u}+q_u\ell^{-5/6}),\quad
 v_*=v_0,\quad \omega=0,\\
 {\rm B}:&
 B_u=\ell^\eta e_u,\quad v_*=v_R,\quad \omega=\ell^{-10}.
 \end{array}                                                       \tag{3}
$$
Para A el cociente $B_u/s_u$ está acotado por $C\ell^{\eta-1/3}$ hasta $\ell^3$. Se usa $q_u u^{-1/3}\le\sqrt{q_u}$ en ese rango. Para B se tiene
$$
 e_u/s_u=1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}.
                                                                    \tag{4}
$$
Hay margen de potencia, y $u^{-1/3}\ge\ell^{-3/2}$ en todo el rango. El tamaño pequeño $u\le4\ell$ en [14] ya tiene pérdida arbitraria por [06]. Para los compactos ampliados, los pasos de inducción se entienden como implicaciones de afirmaciones para todo compacto, usando sólo un número finito de ampliaciones.

**Media a extremos fijos.** Para toda $\alpha>0$, en una caja determinista de $M\le H_0$ filas de pendiente comparable y cualquier intervalo $J$ determinista se tiene
$$
 \mathbb E (|J|v_R(\lambda)-D_J)_+
            \le C_\alpha\ell^\alpha e_M.                          \tag{5}
$$
Para $M\le R$ se usa la base con pérdida menor que $\alpha$, pagando el fallo por $C q_M$. Para $M>R$ se impone la partición de [15, §4]. Sus hojas son bloques consecutivos de $R$ y, de ser necesario, dos hojas finales en $[R/3,R]$. Se parte el número de hojas en dos mitades equilibradas y se itera. Los dos hijos de cada padre ocupan proporciones al menos $1/9$ de éste, la profundidad es $O(\log M)$ y las alturas de padres son $\gtrsim R$. Se usan los tiempos de la canónica de la raíz. Las exigencias de las hojas son las intersecciones con $J$.

Sea $U$ la suma de déficits de las hojas. En el evento simultáneo de [15, §4], usando ahora también el sentido inferior de (4) de esa nota y de su hipótesis (2) en los trozos parciales, se tiene
$$
 |U-|J|v_R(\lambda)|\le C_{\alpha'}\ell^{\alpha'} e_M
$$
para $\alpha'>0$ arbitrario. La tira de bloques completos que se aplica en (4) es consecutiva. Si es vacía hay sólo un número acotado de trozos exigidos. En ese evento $U-D_J$ es la suma de los incrementos $X$ de los padres, por [10, (3)] y aditividad del libre. No se evalúa la esperanza de un costo infinito. Se prolongan los incrementos por la convención de [14] y se usa $Cq_M$ para el exceso positivo excepcional.

Para un padre de altura $H\gtrsim R$ en esta partición, [14, (7)] da en A
$$
 \mathbb E X\le C_{\eta}\ell^{3\eta}q_H
             \frac{1+q_H\ell^{-5/3}}{s_H}
       \le C_{\eta}'\ell^{3\eta-7/6}q_H .                          \tag{6}
$$
En efecto los términos de la suma crecen al menos geométricamente como $h^{2/3}$, $1/s_H\lesssim\ell^{-25/18}$ y $q_H\ell^{-5/3}/s_H\le \ell^{-7/6}$ a $H\le\ell^3$. Los términos de tamaños pequeños de [14, (7)] se absorben ya en $q_H/s_H$. En B se usa $e_h^2\le C(q_h+q_h^2 h^{-2/3})$ para $h\ge\ell$. Así
$$
 \mathbb E X\le C_\eta\ell^{3\eta}q_H
          (1/s_H+\ell^{-3/2})
       \le C_\eta'\ell^{3\eta-3/2}q_H,                             \tag{7}
$$
pues $q_h h^{-2/3}/s_h=\ell^{-3/2}$ exactamente y $H\gtrsim\ell^3$. La hipótesis adicional de margen para los padres pequeños de [14] nunca se requiere aquí. Se elige el parámetro $c_4$ de esa nota menor que $1/2$.

La suma de $q_H$ sobre padres es $\le K q_M$. En A se tiene $q_M\ell^{-1}\le e_M$, en B $q_M\ell^{-Y/3}\le e_M$. La elección de $\eta$ deja una ganancia de potencia en ambos cálculos. Esto permite $\alpha$ arbitrariamente pequeño en (5), aunque (2) en B tenga exponente fijo $\eta$.

**Celdas deterministas.** Sea $J$ el centro con márgenes $\lfloor v M\rfloor$, $v=2^{-8}$, y $\ell^\rho\le M\le H_0$ con $\rho>0$ fijo. Para dos celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}(|J|v_R(\lambda_0)-D_J(x,y))_+
       \le C_\alpha'\ell^\alpha e_M.                              \tag{8}
$$
Se usa la segunda recursión de [02, §2, (C)] con [07, (B3)], para el testigo de déficit que visita $J$, no el de puntaje canónico. En los recortes los márgenes siguen siendo de proporción fija y el testigo puede liberar ambos bordes. Cuando hay encuentros en ambos lados se preservan las visitas y no aumenta el déficit. Si falta uno, el suceso ampliado de tres brazos de aquel borde es independiente de los relojes del resto y se hace el recorte, como en [02]. En los vértices la altura es comparable con $M$, sin superar $H_0$, y la pendiente cambia relativamente en $O_{\log}(M^{-1/3})$. El precio del cambio de centro es $\le C_{\alpha'} K\ell^{\alpha'} q_M(M^{-1/3}+\ell^{-10})\le C_{\alpha'}' K\ell^{\alpha'} e_M$ por [15, (3)]. La recursión cuesta un polilogaritmo y el exceso está acotado por $C q_M$. Usar (5) con $\alpha'<\alpha/2$ prueba (8).
## 3. Localización al subir una banda

Tomamos $0<d<\eta/100$, $0<\alpha<d/10$. Se pasa de $H_0$ a $\min(H_f,\ell^d H_0)$, con redondeos. Fijemos una caja de altura $H$ en la banda nueva y un intervalo $I$. Basta considerar una cadena $\gamma$ que visita $I$ y tiene déficit $b<|I|v_R(\lambda)\le C q_H$. En caso de inviabilidad no hay nada que probar para el signo inferior.

Usamos la partición de [02, §4] con $N=\lceil2\ell^d\rceil$ bloques iniciales equilibrados. En cada bloque de altura $M$ se separa el centro de márgenes $\lfloor vM\rfloor$ y se recurre en los dos bordes, con $v=2^{-8}$, durante
$$
 J_*=\left\lceil4d\log\ell/\log(1/v)\right\rceil
$$
generaciones, incluyendo como hojas los nodos de índice $J_*$. En cada generación $j$ hay $N 2^j$ nodos de altura $M\asymp H\ell^{-d}v^j$, con $2^{J_*}=O(\ell^{d/2})$. La partición fina de todos los centros y hojas consta de $O(\ell^{3d/2})$ piezas de tamaños entre $L=c H\ell^{-5d}$ y $H_0$, con $c>0$ constante. Todos los tamaños crecen como potencia.

Conservamos todos los cortes de $\gamma$ en las piezas finas. Por [08, (2)] cada pendiente cambia relativamente en a lo sumo
$$
 K L^{-1/3}+C\sqrt{b/(\sqrt\ell L)}
          \le K L^{-1/3}+C'\ell^{-3/4+5d/2}=o(1).
$$
Reoptimizando libremente todas esas piezas, el déficit restante $b'$ es no negativo. Si $\Delta$ denota el máximo de los cambios relativos de pendiente en ellas, entonces por (2) aplicado entre los cortes verdaderos a las intersecciones de $I$ con cada pieza, y por [15, (3)],
$$
 b'\le C\ell^{\eta+3d/2} e_H+
       C_\alpha\ell^\alpha q_H(\Delta+\ell^{-10}).
$$
Aquí se restan los costos de las visitas ya pagadas, y la presencia de $e_H$ para cada pieza es una mayoración suficiente. El libre reoptimizado conserva los cortes, por lo cual de nuevo por [08, (2)]
$$
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}.
$$
La aplicabilidad para $b'$ sigue de $b'\le b$. Absorbiendo la raíz y usando
$$
 q_H L^{-1/3}\lesssim\ell^{5d/3}e_H,\qquad
 q_H^2/(\sqrt\ell L)\lesssim\ell^{5d}q_H\ell^{-3/2}
                     \le C\ell^{5d}e_H,
$$
queda $b'\le C'\ell^{\eta+8d} e_H$. Por (4) y las elecciones de $\eta,d$, se tiene $b'/s_L\le\ell^{-c'}$ para un $c'>0$ fijo. Por tanto en **todos los nodos**, centros y hojas de la partición, las duraciones difieren de su número de filas por $\lambda$ en $\le K w_M$. Las posiciones están a distancia $\le K w_H$ de las lineales, aplicando (2) de [08] a los prefijos no vacíos de la cadena reoptimizada. Son los mismos cortes que los de $\gamma$. No hemos supuesto una desviación característica para la cadena con las visitas sin liberar.

## 4. Amplificación y cierre

Hay a lo sumo dos bloques iniciales que cortan $I$ parcialmente. Su pérdida frente al libre local se acota por debajo con (2) para las visitas correspondientes. En cada bloque contenido en $I$ se cobra el déficit de las visitas al centro en el nodo mismo y se desciende a los dos bordes. La desigualdad es
$$
 \operatorname{def}(\gamma|_U)\ge D_{J_U}^{U}
       +\operatorname{def}(\gamma|_{U_1})
       +\operatorname{def}(\gamma|_{U_2}),
$$
donde $U_1,U_2$ son los bordes. Es la sustitución libre en ambos bordes sin tocar el centro. En cada hoja se aplica (2). Las pérdidas locales de los bloques iniciales están dominadas en suma por la global, por sustitución. Como $H$ y todas las alturas usadas son mayores que $\ell$, se tiene para cada $M$ entre $L$ y $H$
$$
 e_M/e_H\le C(M/H)^{1/2},                                         \tag{9}
$$
por las dos potencias $1/2,2/3$ y el término constante dominado por la raíz. Así los errores de los dos parciales y las hojas suman en unidades de $\ell^\eta e_H$ a lo sumo
$$
 C\ell^{-d/2}+C N 2^{J_*}\ell^{-5d/2}=o(1).
$$
Se redondean los tiempos extremos de la caja madre a enteros con error a lo sumo uno, obteniendo la pendiente $\lambda_0$. En todas las filas cobradas el cambio de centro de las pendientes efectivas a la referencia o de ésta a la pendiente madre cuesta en total
$$
 C_\alpha K\ell^\alpha q_H (L^{-1/3}+\ell^{-10})
          =o(\ell^\eta e_H)
$$
por §3. El recuento de las filas es sin multiplicidad.

Dados los dos enteros y las filas, para cada nodo interno $U$ de altura $M$ hay
$$
 K(H/M)^{2/3}\le K\ell^{10d/3}
$$
pares de celdas de tamaño $w_M$ que cubren los cortes posibles. Se localiza la entrada en $K w_H$ y, dada su celda, la salida en $K w_M$ por §3. Se toma $X_U$ igual al máximo de los supremos de (8) para esos pares, recortado en $C_1\ell^\eta e_M$. Este tope domina el valor en los tiempos reales por (2) al nivel del nodo y [15, (3)] para el cambio de centro allí, $\le C_\alpha K\ell^\alpha e_M$. No se exige (2) en la definición de la variable truncada. Por (8), (9) y la suma geométrica en $2\sqrt v<1$,
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+10d/3+d/2}e_H
       \sum_{j\ge0}(2\sqrt v)^j
 = o(\ell^\eta e_H/J_*).
$$
En cada generación los $X_U$ son independientes, pues los datos deterministas están fijos y las filas de sus nodos son disjuntas. El máximo tope es $\le C_2\ell^{\eta-d/2}e_H$. Aplicando la desigualdad exponencial de [13, §3], la probabilidad de superar $\ell^\eta e_H/(3J_*)$ en una generación es a lo sumo $\exp(-c\ell^{d/2}/J_*)$. Esto permite la unión polinómica sobre los datos, franjas, alturas y generaciones. Al añadir los fallos simultáneos previos quedan todos los intervalos y todos los tiempos de la banda. La suma de los costos anteriores prueba (2) en la altura nueva. No se condicionó a la elección de $\gamma$.

Se comienza en $H_0=R$ por [15, §4]. El paso consta en orden de §2 a altura $H_0$, y §§3–4 hasta $\ell^d H_0$, truncando en $H_f$. Se requieren sólo un número acotado de pasos para $d$ fijo. Todas las cotas con exponente $\eta$ tienen la misma potencia durante la inducción. Los fallos de potencia arbitraria se piden con margen para las uniones. Primero se completa A para toda pérdida solicitada y toda ventana. Después se inicia B usando A. Como $\eta$ puede elegirse menor que $\epsilon$, y el signo alto es (5) de [15], se obtiene (1).

**Límite del argumento.** En $Y=9/2$, el tercer término de (4) deja de decrecer, (B) de [14] deja de estar garantizado, y (7) de esta nota tampoco deja margen para la recuperación de una pérdida arbitraria en (5). El problema en ese punto implica además la variación de la forma en la escala de los cruces. Ninguna igualdad de exponente queda cubierta por esta inducción.
