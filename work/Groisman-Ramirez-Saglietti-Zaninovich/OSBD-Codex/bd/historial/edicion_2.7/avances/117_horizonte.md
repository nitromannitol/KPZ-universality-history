# 117 · Dos ramas brownianas para controlar una columna

15 de diciembre de 2026, versión 1. Empezamos una prueba de identificación del campo que usa sólo 116 v1 §§1–4. Trabajamos bajo (827)–(830) de 113 v1 para $A$ y la referencia $R=\mathcal L$. Conservamos (853) a toda duración. No usaremos (854), ni el teorema de caracterización de operadores de Dauvergne y Zhang. La estrategia de los horizontes y del reemplazo de una losa viene de [Dauvergne y Zhang, versión 3, §§2–4](https://arxiv.org/pdf/2412.13032v3#page=15). Seguimos la cancelación de primer orden de ../avances/auditoria_kpz/prueba/72_unicidad.md, N297, huella 6343eccc7c41. Para la estimación de proximidad damos una comparación propia con dos perfiles de pendientes opuestas. Así se prescinde del resultado de dominación de densidades de las curvas de Airy.

## 1. Alcance de la objeción y ley de una columna

Al consultar la objeción O91 en ../avances/auditoria_kpz/OBJECIONES.md se cotejó el [cierre del §3, inmediatamente después de (30), de la versión 3 de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032v3#page=24). En la segunda desigualdad con $i=1$, función identidad e $y>x_i$, el miembro izquierdo vale $y-x_i$, mientras el supremo de las diferencias en el orden escrito vale cero. Además si $x_j<x_i-\epsilon$ con $j<i$, la rampa $j$ ya decrece en $[x_i-\epsilon,x_i]$. Las líneas impresas no justifican esa aplicación de la monotonía. Esto objeta un paso de la prueba. No da un contraejemplo al enunciado de caracterización. La versión 1 de 116 §5 queda como comprobación de hipótesis y su uso será sustituido por esta nota y la siguiente.

Para la identificación bastará comparar la hoja entera entre dos tiempos fijos. En efecto, en toda lista finita de consultas se pueden ordenar los tiempos distintos y tomar las hojas entre tiempos consecutivos. Son conjuntamente independientes por 113. Las demás consultas se obtienen por composición, con supremos sobre racionales por continuidad. Se pasa a la ley del campo por separabilidad y continuidad. Por traslación y escala podemos fijar las fechas 0 y 1. En este argumento se reescala el campo candidato entre tiempos $s_0,s_0+T$ como
$$
       \overline A(x,s;y,t)=T^{-1/3}
          A(T^{2/3}x,s_0+Ts;T^{2/3}y,s_0+Tt).
$$
Se conservan la geometría y (828) para todas las duraciones, y (853) al transformar los lugares y premios de la lista. La referencia reescalada tiene la misma ley por 113 §4. No se necesita pedir (830) a las nuevas escalas.

La igualdad (853) se extiende a cada entrada continua de crecimiento a lo sumo lineal y a cada entrada continua en un intervalo cerrado acotado e inactiva fuera. Basta aumentar listas finitas hasta un denso del dominio activo, incluidos los extremos finitos. Se toma el límite de los máximos en toda lista finita de destinos y se usa continuidad de la salida, por (831) y confinamiento para la primera clase. Se puede por tanto condicionar en un dato exterior independiente de la losa.

Sea $0<w\le1$ fijo e $y$ fijo. La columna $G(x)=A(x,1-w;y,1)$ satisface
$$
              (G(x))_{x\in\mathbb R}
          \ \stackrel{\rm ley}=\ (R(-y,0;-x,w))_{x\in\mathbb R}.
 \tag{855}
$$
En efecto, pedir $G(x_i)\le b_i$ para una lista finita es pedir que la salida en $y$ desde premios $-b_i$ sea $\le0$. Para posiciones repetidas se toma el menor umbral. Se aplica (853), continuidad y la inversión espacio-temporal de la referencia en 113 §4. Así se conserva toda la ley a destino único. La afirmación para varios destinos a la vez sigue por demostrar.

## 2. El horizonte con varias pendientes

Sean $a_1<\cdots<a_k$ reales y $B_j$ brownianos bilaterales independientes anclados en cero, de varianza dos por unidad y derivas $a_j$. Para una lista $p_i\le\cdots\le p_1$ y funciones $b_j$, definimos
$$
 \begin{aligned}
   |p|_b &= b_i(p_i)+\sum_{j=1}^{i-1}
                       [b_j(p_j)-b_j(p_{j+1})],\\
   b[i,x]&=\sup_{p_i\le\cdots\le p_1=x}|p|_b,\qquad
             U_i(x)=B[i,x]-B[i,0].
 \end{aligned}
 \tag{856}
$$
Los supremos con $B$ son finitos y los perfiles continuos. En efecto $|p|_B=B_1(x)+\sum_{j=2}^i(B_j-B_{j-1})(p_j)$ y las diferencias tienden a menos infinito en el extremo izquierdo. En compactos de $x$ los supremos se toman sobre un compacto común y se puede también maximizar sucesivamente.

Por [Busani, Seppäläinen y Sorensen, versión 8, definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63), la ley de $(U_i)$ es la del horizonte a parámetros $a_i/2$. Su transformación de dos entradas ancladas es el reanclaje de $f(x)+\sup_{z\le x}(g(z)-f(z))$. Al iterar desde la última fila, las constantes de reanclaje intermedias desaparecen del resultado reanclado. Desplegando los supremos se obtiene (856). Por la ley unidimensional cada $U_i$ es de la ley de $B_i$ y, si el horizonte es independiente de $R$, por el [teorema 2.1 de esa fuente](https://arxiv.org/pdf/2203.13242v8#page=7),
$$
             \big((R_s U_i)^\circ\big)_{i=1}^k
                   \ \stackrel{\rm ley}=\ (U_i)_{i=1}^k ,
                         \qquad s>0 .
 \tag{857}
$$
La proyección a cualesquiera dos parámetros $a_i<a_j$ sigue siendo la ley de los dos perfiles anclados de
$$
              C_1(x),\quad C_1(x)+\sup_{r\le x}(C_2-C_1)(r)
 \tag{858}
$$
con $C_1,C_2$ independientes de derivas $a_i,a_j$ y varianza dos.

En particular, para cualquier $z_0$ determinista, los incrementos del perfil de **mayor** deriva en $(-\infty,z_0]$ y los del de **menor** deriva en $[z_0,\infty)$ son independientes. Para el primero, al restar su valor en $z_0$, la diferencia de supremos en (858) sólo usa los incrementos de $C_1,C_2$ hasta $z_0$, restando en ambos supremos el nivel de $C_2-C_1$ en $z_0$. El otro usa sólo los incrementos posteriores de $C_1$. Esto vale también para $z_0<0$, donde los niveles con ancla en cero podrían compartir ruido. Usaremos esta independencia en la ley de la pareja de salida de (857).

## 3. Comparación de la columna en una ventana

Supongamos $w\in[\gamma,1]$, $\gamma>0$, $u$ grande, $|y|,|z|\le 4u^{10}$. Sean $\lambda=u^{12}$ y $G$ de (855). Podemos acoplar con $G$ dos brownianos independientes $D_-,D_+$ en $[0,1]$, ambos de varianza dos y deriva $-\lambda$, y otros dos $E_-,E_+$ de varianza dos y deriva $\lambda$ sin exigir independencia de éstos. Salvo probabilidad $\le C_{j,\gamma}u^{-j}$ para todo $j$ se tiene
$$
       D_\pm(r)\le G(z\pm r)-G(z)\le E_\pm(r)
                            \qquad(0\le r\le1).
 \tag{859}
$$
Se trata de desigualdades simultáneas en el acoplamiento. No se condicionan las leyes brownianas en su cumplimiento.

Usamos en (855) la representación $M(p,v)=R(p,0;v,w)$ con $p=-y$ y $v=-x$. Se tiene casi seguramente
$$
         M(p,v)+M(p',v')\ge M(p,v')+M(p',v)
                           \qquad(p\le p',\ v\le v').
 \tag{860}
$$
Por ejemplo, en la aproximación de última pasada browniana de 113 §5, las rutas de las dos consultas cruzadas deben tocarse, incluyendo los segmentos verticales sin premio. Las abscisas iniciales y finales se encuentran en orden inverso y los recorridos horizontales de cada fila son intervalos. Se intercambian las continuaciones en un encuentro, conservando la suma. Los centros se cancelan y se pasa al límite en listas y por continuidad.

Apliquemos $M$ a un horizonte independiente con derivas $-\lambda,\lambda$. Escribamos $Y_-,Y_+$ para los perfiles de salida. Excepto con la probabilidad indicada antes, para todo $|v+z|\le1$ los orígenes ganadores del primero están a izquierda de $p$, los del segundo a derecha. En efecto para un origen $b$ se maximiza
$$
            \pm\lambda b-(b-v)^2/w+\text{error}(b,v),\qquad
   |\text{error}(b,v)|\le Z(1+|b|+|v|)^{3/4}.
$$
La cota proviene de (831) y de las dos marginales brownianas de la entrada tras quitar la deriva, con todas las normas de $Z$ uniformes. El centro óptimo determinista es $b_*=v\pm w\lambda/2$. Para $u$ grande según $\gamma$, todo origen del lado incorrecto paga $(b-b_*)^2/w$ con $|b-b_*|\ge\gamma\lambda/4$. En $Z\le u$, esta pérdida supera la suma de los errores en $b,b_*$ uniformemente porque $|b_*|+|v|\le C\lambda$ y $u\lambda^{3/4}=o(\lambda^2)$. El complemento tiene la cota requerida.

Pongamos $v_0=-z$. Para $v\ge v_0$ en la ventana se verifica
$$
   Y_-(v)-Y_-(v_0)
       \le M(p,v)-M(p,v_0)\le Y_+(v)-Y_+(v_0).
$$
Para la izquierda se usa el ganador de $Y_-(v)$ como competidor en $v_0$ y (860) con ese origen menor que $p$. Para la derecha se usa el ganador de $Y_+(v_0)$ en $v$ y (860). Para $v\le v_0$ se intercambian los signos. Por (857) y (858), los incrementos que dan los dos pisos son independientes, los del perfil superior hacia la izquierda desde $v_0$ y los del inferior hacia la derecha. Ambos tienen deriva $-\lambda$ en el parámetro de distancia. Los dos techos tienen la deriva opuesta. La reflexión $v=-x$ intercambia las ramas, lo que prueba (859).

## 4. Un máximo y el lugar de variación de una diferencia

Tomemos $0<\ell<1$ y en el resto de la nota
$$
       u=\ell^{-1/1000},\quad L=u^{10},\quad
       q=\ell u^3,\quad \alpha=\sqrt\ell\,u^4 .
 \tag{861}
$$
Consideramos un par de perfiles $H_i,H_j$ con $0<a_i<a_j<1$ tales que sus reanclajes tienen ley (858), independiente de la columna $G$ de (855). No se requiere ninguna información sobre las constantes de anclaje. Sea
$$
   m_i=\max_x\{H_i(x)+G(x)\},\qquad
   E_i=\{x:H_i(x)+G(x)\ge m_i-\alpha\}.
$$
Las expresiones reancladas tienen crecimiento browniano con deriva y descuento parabólico, lo que asegura un máximo finito. Supongamos $w\in[\gamma,1]$, $y$ fijo. Para las celdas cerradas de $q\mathbb Z$ que tocan $[-2L,2L]$,
$$
 \mathbb P\{\exists I:\ \operatorname{dist}(I,E_i)\le q,\
                  H_j-H_i\ \text{no constante en }I\}
                                        \le C_\gamma\ell^{0.9}.
 \tag{862}
$$
No pedimos cercanía a un máximo de un segundo destino. El umbral de $\ell$ puede depender de $y,\gamma$.

Fijemos una celda $[z-q,z]$. Realizamos (858) y, independientemente, el acoplamiento (859) para esta única celda. En $[z-2q,z+q]$ las oscilaciones de $C_1,C_2,G$ son $\le\alpha$ salvo probabilidad rápida en $1/\ell$. Basta pedir módulos $\le\alpha/2$ desde $z$, usando (859) con $\lambda q=o(\alpha)$ y $\alpha/\sqrt q=u^{5/2}$, y las colas del máximo browniano. Para el resto del argumento conservamos este buen suceso y el de (859), pagando sus fallos por separado.

La primera condición de (862) para la celda da un punto de $E_i$ en esa ventana. La segunda implica que el máximo corrido de $C_2-C_1$ aumenta en la celda, por lo que su máximo hasta $z$ se alcanza en ella. Así
$$
 \begin{aligned}
       C_1(x)-C_1(z)+G(x)-G(z)&\le3\alpha &&(x\in\mathbb R),\\
  C_2(x)-C_2(z)-C_1(x)+C_1(z)&\le2\alpha &&(x\le z).
 \end{aligned}
 \tag{863}
$$
Para un mayorante restringimos a $|x-z|\le u^{-28}$ y en la primera línea reemplazamos los incrementos de $G$ por los pisos de (859). Ya podemos descartar las demás condiciones. Usamos las leyes **sin condicionar** de esas dos ramas y de las de $C_1,C_2$. Son independientes. En cada lado se reescala la duración a uno y se multiplican las alturas por $u^{14}$. Las nuevas derivas son acotadas por uno pues $\lambda=u^{12}$. Escribimos $C_1^\pm,C_2^\pm,D^\pm$ para los incrementos en las dos direcciones tras esta normalización.

Sea $h=4\alpha u^{14}$. En la rama derecha se necesita $C_1^+<-D^++h$ durante una unidad. En la izquierda se requiere el orden
$$
                C_2^--h<C_1^-<-D^-+h
$$
durante la misma unidad. Para dos y tres brownianos independientes de varianza dos con derivas acotadas y posiciones iniciales separadas sucesivamente por $h$, las respectivas probabilidades de mantener el orden son $\le Ch$ y $\le Ch^3$.

En efecto, para $n=2,3$ trasladamos los puntos iniciales a $(j-1)h$. Sin deriva, la densidad de llegada a $b_1<\cdots<b_n$ sin colisión es
$$
        \det[p(b_i-(j-1)h)]_{i,j=1}^n,\qquad
                          p(x)=(4\pi)^{-1/2}e^{-x^2/4}.
$$
En la suma alternada de permutaciones de destinos se cancelan los recorridos con colisión intercambiando las continuaciones de las dos etiquetas en el primer encuentro, por la propiedad fuerte de Markov. Se fija un orden de pares para los empates. Al extraer los factores gaussianos queda el determinante de Vandermonde en $e^{hb_i/2}$. Si $h\le1$ cada diferencia se acota por $C h(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$. Las derivas multiplican la densidad por un factor $\le C e^{C\sum_i|b_i|}$ por el cociente de densidades de los extremos y la invariancia de los puentes. La integración da la cota $C h^{n(n-1)/2}$.

Por independencia resulta una cota por celda $C h^4\le C'\ell^2 u^{72}$ más un error rápido. El número de celdas es $O(L/q)=O(\ell^{-1}u^7)$. La suma es $O_\gamma(\ell^{0.921})$, que implica (862). La construcción para una columna puede variar de una celda a otra y de una pareja a otra. Esta libertad es importante porque sólo se dispone hasta aquí de (855).

