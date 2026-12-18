# Revisión adversarial de [85] · Máximos emparejados

**13 de diciembre de 2026. Dictamen favorable a [85, (1)–(10)](85_reduccion_condicional_de_los_maximos.md)** bajo el enunciado de [84, (1)](84_bifurcaciones_en_celdas_activas.md), tomado como hipótesis independiente. No encontré un paso inválido. El hecho decisivo es que la localización vale para el perfil cosido y para los perfiles originales por el mismo evento de la pieza central. En (2) ni siquiera se necesita la coincidencia de incrementos. En §5 separo dos mejoras de las estimaciones de momentos, útiles para Taylor.

## 1. Versión condicional y dato exterior

Tomo $1\le D\le H^{1/100}$, pares deterministas y las alturas y el intervalo de [83, (6)–(7)](83_geometria_de_la_sustitucion.md). En particular $d\asymp m/H$, $\min(n,h)\ge c m H^{-1/32}$ y $I=[-L^{40}w_m,L^{40}w_m]$. La información exterior es la de las filas del prefijo browniano y el sufijo real, con los apoyos de las tangentes prefijados. No incluye ninguna observación de la pieza central. Las restricciones pertenecen al dominio de duración comparable en todo $I^2$ porque $|I|/(d\lambda)=O(m^{-1/3}H^{1+40\eta})=o(1)$.

La versión precisa de los promedios condicionales se obtiene fijando los datos exteriores e integrando en cada caso contra la ley íntegra de $T$ en el cuadrado. Esta fórmula da una versión común incluso cuando se cambian los umbrales. Los $F_i$ son continuos y los $G_i$ semicontinuos superiores y acotados. Se usa piso cero en el peso crudo de las visitas admisibles tanto en el sufijo como en la opción central real. El cero asignado en centrado en [83, §3] a un máximo intermedio global inviable no interviene en (1). El libre admite la cadena vacía. Los máximos $b_i,X_i(T)$ se alcanzan y son reales. La medibilidad de las composiciones y de las marcas por máximos sobre cerrados sigue de [29, §1](29_varias_sustituciones.md) o de la enumeración de cadenas de [revisión de 83, §§4–5](revision_83.md).

La ventana cumple
$$
 R_d=|I|/w_d=2L^{40}(m/d)^{2/3}=O(L^{40}H^{2/3})\le H^2,\qquad
 m/H^2\le d\le m.
$$
En unidades $w_d,s_d$ se usa la primera línea de [83, (2)] con perfiles $F_i(w_d\,\cdot)/s_d$ y $G_i(w_d\,\cdot)/s_d$. Si $W=X_i(T)/s_d$, la prueba de [29, (1)] con umbral $-a$ menos $a$ es $\max(W,-a)$, que converge en media a $W$ cuando $a\to\infty$. La integrabilidad para cada exterior admisible resulta de la acotación de los perfiles y del primer momento de la norma de $T$. Restar $b_i/s_d$ en las dos leyes conserva la diferencia. Así se obtiene (2) para cada tal exterior, también cuando fallan $\mathcal O$ o $\mathcal C$. No hace falta una convergencia uniforme de las pruebas al retirar el umbral.

## 2. Eventos de las distintas familias

En (5) sólo se usa el prefijo. Para una trayectoria de $F_i(v)$ y su corte $v_0$ antes de las últimas $d$ filas, el desplazamiento interpolado difiere de $v$ en $(x_i-v)d/n$. El error de interpolación, en unidades $w_d$, cumple
$$
 \frac{|x_i-v|d}{n w_d}
 \le 2 L^{40}\frac{m^{2/3}d^{1/3}}n
       =O(H^{40\eta-1/3+1/32})=o(1).
$$
La pendiente efectiva es comparable por $|x_i-v|=o(n\lambda)$. En [74, (4)](74_cortes_con_dos_leyes.md) se permite $d\ge\ell^{1/1000}$ y el error en esas unidades es $O(\ell^{\eta_0/2})=O(L^{1/4})$ con $\eta_0$ de [83, §1]. Para $|u-v|\le w_d$ ambas terminaciones desde $v_0$ tienen duración relativa $1+O(L^{1/4}d^{-1/3})$. Sus valores en la misma tangente tienen módulo $\le C L^{1/2}s_d$ por [74, (1)–(2)]. Conservar el prefijo hasta $v_0$ da la cota unilateral para $F_i(v)-F_i(u)$ y el intercambio de puntas da el otro signo. Hay holgura para (5), incluso para absorber constantes según el grado de excepción. La condición sobre el módulo es medible por continuidad de los $F_i$.

Para cualquier perfil continuo que copie los incrementos de un índice en cada celda, un tramo de longitud $\le w_d$ toca en longitud positiva a lo sumo dos celdas. En efecto $a_0=L^3 w_d\ge w_d$ y sólo puede ser más corta la última. Subdividiendo entre $u$ y $v$ en $\lceil |u-v|/w_d\rceil$ tramos cuando $u\ne v$ y usando continuidad en las fronteras, (5) da (6). La cota no depende de la elección de índices por celda.

Por separado, en la pieza central aplico [74, (1)–(2)] y la viabilidad de todas las visitas en el cuadrado. Para $r=1+2(v-u)d^{-1/3}/w_d=1+o(1)$,
$$
 d^{2/3}(\sqrt r-1)^2=
       \frac{4(|u-v|/w_d)^2}{(1+\sqrt r)^2}
       \ge c(|u-v|/w_d)^2 .
$$
En la diagonal la pérdida es cero. Esto da un evento suficiente para (7), en cada ley y con probabilidad de fallo de potencia arbitraria que conserva su cota al fijar el exterior. En la ley real se puede certificar por el evento simultáneo de [74] sólo para las filas centrales. No se condiciona en que el óptimo global haya caído en la ventana.

## 3. Perfil común y máximos simultáneos

Fijemos un exterior de $\mathcal O$ y una realización central con (7). Para $F$ como en (6) la cantidad maximizada en $Y_i(F,T)$ es semicontinua superior. En la diagonal del cuadrado y en un maximizador de $F_i+G_i$ se obtiene $b_i-CLs_d$ como cota inferior. En cualquier pareja $u,v$ se tiene, para $z=|u-v|/w_d$,
$$
 F(u)-F(v)+T(u,v)\le s_d(C_1 L(1+z)-c z^2).
$$
La cuadrática es $\le C_2 L^2$ por completar el cuadrado. Para $z>L^3$ es estrictamente menor que $-CL$ al crecer $H$. En consecuencia todo maximizador queda en
$$
 \mathcal D_i=\{(u,v)\in I^2:v\in E_i,\ |u-v|\le a_0\},
$$
pues allí donde se realiza el máximo debe cumplirse $F_i(v)+G_i(v)\ge b_i-(CL+C_2L^2)s_d\ge b_i-L^4s_d$. También $|Y_i-b_i|\le C_3L^2s_d$. Tomando $F=F_i$ se obtiene (3) a la vez para todos los índices.

En $\mathcal O\cap\mathcal C$ se fija un valor inicial cero para $F_*$ y en cada celda $J=[a,b]$ se usa $F_*(a)+F_j(t)-F_j(a)$ con el índice seleccionado en [85, §3]. La construcción es medible por la lista finita de marcas y las evaluaciones de las funciones continuas. Si $(u,v)\in\mathcal D_i$, cada celda que toque el segmento entre $u$ y $v$ tiene distancia a $v$ a lo sumo $a_0$. Por eso está marcada con $i$, incluido el caso de tocar una frontera. El índice elegido en esa celda está marcado también. La constancia de [84, (1)] da igualdad de los incrementos en la celda cerrada y la suma telescópica da (8), cualquiera sea el sentido del recorrido.

En particular las expresiones que se maximizan para $Y_i(F_i,T)$ e $Y_i(F_*,T)$ coinciden en $\mathcal D_i$, y **ambos** máximos se realizan allí. Esto evita introducir un punto competidor nuevo fuera de las celdas marcadas al cambiar de perfil. Para cualquier $t$ finito, $G^t$ es máximo finito de funciones semicontinuas superiores. Intercambiando el máximo en el índice con el de las dos coordenadas,
$$
 s_d^{-1}(F_*\star T\star G^t)
   =\max_i\{s_d^{-1}(Y_i(F_*,T)-b_i)-t_i\}.
$$
Sustituir $Y_i(F_i,T)=X_i(T)$ por la igualdad anterior prueba (9). El acierto vale para todos los umbrales simultáneamente, ya que $\mathcal D_i$ y $Y_i$ están definidos antes de introducir $t$.

## 4. Umbral cerrado, átomos y productos con índices repetidos

Fijado el exterior en $\mathcal O\cap\mathcal C$, llamo $W_T(t)$ al lado derecho de (9), definido bajo las leyes completas de $T$. La primera línea de [83, (2)] compara las esperanzas de $(W_T(t)-b)_+$ sobre todo $b$ con error $\le H^{-200}$, tras dividir ambos perfiles y el núcleo por $s_d$. En la ley browniana [63, (1)](63_densidad_uniforme.md) da una densidad $\le C H^4$. En efecto $d\to\infty$ y en cada par de piezas de la cubierta unitaria de la ventana los centros difieren en $\le H^2$, con $H^2d^{-1/3}=o(1)$. No se exige ninguna cota uniforme en los módulos ni en las alturas de los perfiles exteriores.

Para $a>0$ se tiene punto a punto
$$
 {\bf1}_{w>a}\le\frac{w_+-(w-a)_+}{a}
 \le {\bf1}_{w>0}\le\frac{(w+a)_+-w_+}{a}\le{\bf1}_{w>-a}.
$$
Esto controla $\Pr_Q(W_Q(t)>0)$ entre $\Pr_B(W_B(t)>a)-2H^{-200}/a$ y $\Pr_B(W_B(t)>-a)+2H^{-200}/a$. Por complementos es la comparación para los umbrales cerrados, aun si la ley real tiene átomos. La diferencia absoluta es $\le2H^{-200}/a+C H^4a$. Con $a=H^{-100}$ cuesta $O(H^{-96})$. Se pagan aparte las dos probabilidades de que falle (7), obteniendo (4). El supremo condicional se puede tomar sobre vectores de umbrales racionales por aproximación decreciente coordenada a coordenada. No se suma un error por umbral.

Pongo $K=L^4$. La identidad $\chi(z)=K-\int_{-K}^K{\bf1}_{z\le t}\,dt$ vale en toda la recta, incluidos los extremos. En el desarrollo del producto de $l$ factores, cada subconjunto no vacío $S$ de posiciones exige una probabilidad conjunta. En un índice repetido se usa el mínimo de los umbrales presentes y para índices ausentes se toma un límite creciente hacia $+\infty$. Por (4) se paga a lo sumo $K^{l-|S|}(2K)^{|S|}H^{-80}$ por término, en valor absoluto después de la integración. La suma da $(3^l-1)K^lH^{-80}$, suficiente para (10). Los fallos de (3) en $\mathcal O$ pueden cargarse en las esperanzas totales por Cauchy–Schwarz y momentos polinómicos de [83, §1]. El fallo de $\mathcal C$ requiere tratamiento separado porque su cota no es de potencia arbitraria. La media lineal de (2) sí se puede usar sobre todo el espacio exterior.

## 5. Mejoras independientes del dictamen

### 5.1. Momentos sin recorte incluso al fijar los datos exteriores

En $\mathcal O$ se tiene para todo $T$ admisible en la ventana
$$
 \|\mathbf Z(T)\|_\infty\le
             C L(1+R_d)+\|T\|_\infty/s_d .
$$
Para el lado superior basta restar $F_i(v)+G_i(v)\le b_i$ del integrando de $X_i$ y aplicar (6) a $F_i$. Para el inferior se prueba sobre la diagonal de un maximizador de $b_i$. Así se controla el fallo **sin** requerir momentos condicionales uniformes del exterior. Los momentos de la norma de $T/s_d$ son polinómicos en $H$ por [83, §1] y la ley central independiente. En el acierto de (7), §3 da $\|\mathbf Z\|_\infty\le C_3 L^2$. Para cada $r\ge1$ fijo se obtiene, uniformemente para los datos exteriores que satisfacen $\mathcal O$,
$$
 \mathbb E_T\|\mathbf Z\|_\infty^r\le C_r L^{2r},\qquad
 \mathbb E_T[\|\mathbf Z\|_\infty^r
              {\bf1}_{\|\mathbf Z\|_\infty>C_3L^2}]
                        =O_{r,A}(H^{-A}).
$$
Se aplica Cauchy–Schwarz y se elige la potencia de fallo después de fijar $r,A$. En §4 se puede tomar $a=H^{-102}$ para obtener $O(H^{-98})$ y repetir la prueba de productos con $K=C_3L^2$. Retirando el recorte mediante la última estimación, para cualquier grado fijo $l\ge1$ en $\mathcal O\cap\mathcal C$ se tiene
$$
 \left|\mathbb E_Q\prod_{r=1}^l Z_{i_r}
       -\mathbb E_B\prod_{r=1}^l Z_{i_r}\right|
                           \le C_l L^{2l} H^{-98}.                \tag{R}
$$
Se conserva la cota mejor de (2) en grado uno.

### 5.2. Aplicar la coincidencia a cada monomio

En la suma de Taylor de [86, §3](86_acoplamiento_uniforme_de_una_franja.md), para cada tupla determinista $i_1,\ldots,i_l$ de grado $2$ o $3$ se puede invocar [84, (1)] sólo con la sublista de sus índices distintos. Los $F_i,G_i,b_i,E_i$ de la sublista son los mismos. Se construye un $F_*$ para esa sublista, sin obligación de que sea común a otros monomios. La probabilidad de fallo es $\le C l H^{-1/2+1/100}$. El coeficiente de Taylor correspondiente puede depender de todos los datos exteriores porque se toma valor absoluto y se usa su cota uniforme después de comparar las dos esperanzas condicionales. Para ese producto se aplica (R) en el acierto y la cota de momentos de §5.1 en $\mathcal O$ si falla la coincidencia. Se suma después sobre las tuplas, sin exigir un evento común de acierto. Esto permite en [86, (5)] la mayoración por
$$
 C_l\zeta^{1-l}D^l\alpha^l L^{2l}
              \big(H^{-98}+l H^{-1/2+1/100}\big)
                          +O_A(H^{-A})
$$
por paso. El ahorro del factor $D$ dentro del paréntesis es para comparaciones de momentos de grado fijo. Para la función de distribución conjunta de todos los índices en (4) sí se usa [84, (1)] en la lista entera.

Se revisaron los textos de [84] y [85] de prefijos SHA-256 810a5f6b6da5 y 9ad5a120fa39. De [84] se tomó como hipótesis exactamente la estimación y la propiedad de su (1).
