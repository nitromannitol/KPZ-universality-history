# 082 · Un piso de potencia y la exclusión de la faceta horizontal

15 de diciembre de 2026, versión 1. BD bilateral clásico sobre la recta, relojes independientes unitarios, adhesión lateral y perfil plano o afín. Incorporamos la demostración de revisiones/piso_fpp.md del 15 de diciembre. Usamos 001 v2 §§1–4, 002 v2 §1, 010 v2 §2, 018 v1 §3, 046 v1 §1, 077 v1 §1 y 079 v1 §§1–6. Sólo la consecuencia del último apartado usa 081 v1 §§1 y 6.

## 1. Resultados

Sea $W_T(r;y)=h_y(T)+ry$ desde la recta $h_i(0)=-ri$, $B_T=W_T(0;0)$ y $\ell(T)=\log(2+T)$. En la ley ordinaria a edad determinista real $T$, uniformemente en $r$ en un compacto interior $K$ y $T$ suficientemente grande se tiene
$$
 \begin{aligned}
        \inf_{m\in\mathbb R}\mathbb E|W_T(r;0)-m|&\ge c_K T^{1/12}/\ell(T),\\
              \operatorname{Var} W_T(r;0)&\ge c_K T^{1/6}/\ell(T)^2 .
 \end{aligned}
 \tag{516}
$$
El caso $r=0$ contradice (494) con $p=1$, $\gamma<1/12$ y centro $Tv(0)$ si $c_*>0$. Por tanto
$$
           c_*=0,\qquad \partial v(0)=\{0\},\qquad
           g(c)<g(0)\quad(0<|c|\le1).
 \tag{517}
$$
En efecto el subdiferencial de $v$ en cero coincide con el intervalo de velocidades que maximizan $g$, por 002 §1. La diferenciabilidad de $v$ en cero deja abierta la posibilidad de facetas oblicuas. La única aplicación de 079 es esta contradicción, posterior al piso. El exponente $1/6$ se debe a (485) y puede reemplazarse por cualquier mejora de la escala de coalescencia que dé (519) en la ventana correspondiente.

Como antecedente se consultó el manuscrito [Fluctuations and curvature in planar first-passage percolation, versión archivada del 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 321–479, 1177–1482 y 1483–1667. Las ideas tomadas son separar dos orígenes por el territorio ganador, obtener una mejora en el encuentro y sumar en el precio relativo. En BD dirigido podemos separar un solo sitio sin pérdida y usar la coalescencia previa de toda una ventana del plano. El argumento inicial prescinde de la penalización terminal de aquella fuente. Se prueban las afirmaciones para el proceso bilateral, sin importar resultados de ese preimpreso.

## 2. Regla auxiliar y coalescencia de los extremos libres

Usamos 046_vecinas.md v1 §1, (273)–(275). Se fija la notación aun si la regla se emplea sólo en esta prueba. Para cada marca en $k$, la regla $V_k$ reemplaza el par de alturas en $k,k+1$ mediante
$$
            (x,y)\longmapsto(\max(x+1,y),\ \max(x,y)).
$$
El núcleo de máximo más suma es $P_T(i,y)$. En la marca se puede permanecer a la izquierda cobrando uno, permanecer a la derecha o cruzar en cualquier sentido cobrando cero. La lista vacía se permite, la inaccesibilidad vale $-\infty$ y se cuenta cada marca a lo sumo una vez, con todos los retornos en los mismos relojes. Las cotas de cono de 001_insercion.md v2 §1 se adaptan por una unión de $C^m$ palabras de longitud $m$ con esperanza $T^m/m!$ por palabra. La matriz local es simétrica y los productos se trasponen invirtiendo el tiempo. Por tanto $P_T$ y su traspuesta tienen igual ley conjunta. Si $U_k$ es la regla original y $(Lh)_y=\max(h_y,h_{y-1}-1)$, se verifica $L U_k= V_k L$ sustituyendo ambas coordenadas actualizadas. Por composición,
$$
     \max\{H_T(x,y),H_T(x,y-1)-1\}
        =\max\{P_T(x,y),P_T(x+1,y)-1\}
$$
en el mismo ambiente. Aquí $H_T=H_{0,T}$ es la semilla original sin piso.

Pongamos
$$
        F_i=\max_y\{P_T(i,y)-r(y-i)\},\qquad
        D_n=\mathbb E (F_{-n}-F_0)^2.
$$
Por trasposición simultánea, el campo $F_i$ tiene la ley del perfil de $V$ desde la recta, corregido en el sitio de lectura por $ri$. Está estacionario en el espacio y tiene todos los momentos por el cono. Como $L(-ri)=-ri+(r-1)^+$, el entrelazamiento muestra
$$
 (F_i)_{i\in\mathbb Z}\ \stackrel{\rm ley}=
   \big(W_T(r;i)+(\eta_i^r(T)-1)^+-(r-1)^+\big)_{i\in\mathbb Z},
 \qquad \eta_i^r(T)=h_{i-1}^r(T)-h_i^r(T)
 \tag{518}
$$
en términos de la regla original desde la recta. En compactos de precios interiores, el término corrector tiene norma de todo orden fijo acotada uniformemente en $T$ por 010_semilla.md v2 §2 y los testigos de 004 v1 §§1–4.

Para $r<1$, si en el plano inclinado original los dos destinos $y-1,y$ admiten un mismo origen óptimo $x$, entonces $x$ da el máximo en $P_T(\cdot,y)$ con la misma recta inicial. En efecto el lado izquierdo de la identidad de núcleos, más $-rx$, da el máximo sobre todos los orígenes. El segundo término del lado derecho con esa adición es estrictamente menor que la opción $-r(x+1)+P_T(x+1,y)$ por $1-r>0$. Para $r>1$ es el primer término el que no puede ganar el máximo global, pues $P_T(x,y)-rx$ es dominado estrictamente usando la segunda opción desde $x-1$. Así el origen óptimo de $P$ es $x+1$ cuando $r>1$.

Sea $\mathcal C_n$ el suceso de que $F_{-n}$ y $F_0$ tienen al menos un sitio terminal óptimo común. Usamos (485) de 077_losas.md v1 §1 con la recta, edad de entrada cero y duración $T$. Por unión sobre las $n+1$ aristas del intervalo $[-n-1,0]$, la anterior comparación y la trasposición del campo completo dan
$$
             \mathbb P(\mathcal C_n)\ge 1-C(n+1)T^{-1/6}.
 \tag{519}
$$
Por ahora tomamos $r$ en un compacto $K\Subset(-r_*,r_*)$ y $r\ne1$. Las constantes no usan distancia a $1$, por lo que las conclusiones de momentos en $r=1$, si es interior, se siguen por continuidad a tiempo fijo usando el cono. Para la demostración de $c_*=0$ basta $r=0$.

## 3. Trasladar un sitio sin sacrificar el premio anterior

En un solo ambiente de $V$ iniciamos dos semillas en $i=-n<0$ y $0$, con alturas iniciales respectivas $ri$ y $c$, donde $c$ es un **precio relativo**, ajeno a la notación de dirección. Llamamos $A_x(s)$ y $B_x(s)$ a sus alturas en el corte $s$, sin precio terminal. Aquí $B_x(s)$ con índice de sitio y tiempo entre paréntesis sólo designa la segunda semilla de $V$. El precio terminal común es $-ry$. El premio combinado es
$$
                         U_c=\max(F_i,F_0+c).
$$
Excluimos los precios $c\in ri+\mathbb Z$, que no influyen en las integrales. Entre sitios viables, del tipo A son aquellos donde vence estrictamente $A$, y análogamente para B. Todo sitio A precede a todo B. Para verificarlo basta seguir las clases bajo una marca. En cada par las actualizaciones toman el máximo de los dos predecesores con pesos $1,0$ para la salida izquierda y $0,0$ para la derecha. No pueden intercambiar el orden de dos clases distintas, pues preferir estrictamente el predecesor derecho en la salida izquierda implica preferirlo en la derecha. Una posición vacía recibe el tipo del vecino cuando se activa. Por inducción se preserva el orden y una clase ausente no reaparece. La inducción es legítima por el cono de las dos semillas. Una ruta que maximiza hasta un sitio de un tipo vencedor parte de ese tipo y permanece en él, pues toda pérdida estricta en un corte permitiría mejorar sustituyendo el prefijo. Esta propiedad vale también para máximos globales con el precio terminal común.

En el nuevo campo se quiere iniciar A en $i-1$ con precio $r(i-1)$, y B en $0$ con precio $c$, con el mismo precio terminal. Se definen los relojes del nuevo campo mediante una decisión tomada **antes** de cada marca del campo antiguo, leyendo de izquierda a derecha en el tiempo. Si ambas clases están presentes, sea $k$ el último sitio A y pongamos $a=A_k$, $b=B_{k+1}$, con $b=-\infty$ si hay un hueco. Al reloj antiguo de índice $j$ se le asigna índice nuevo
$$
  d(j)=
   \begin{cases}
        j-1,& j<k,\\
        j,& j>k,\\
        k-1,&j=k,\ a+1>b,\\
        k,&j=k,\ a+1<b .
   \end{cases}
$$
Queda un índice sin cubrir, $k$ en el tercer caso y $k-1$ en el cuarto. Se le asigna un reloj auxiliar de tasa uno independiente de todo el ambiente antiguo. Si sólo hay A se traslada el campo entero por $-1$, si sólo hay B se conserva entero y en ambos casos se ignora el auxiliar. La decisión usa los límites por la izquierda de las dos semillas antiguas.

El campo nuevo tiene la ley ordinaria. En efecto en cualquier familia finita de índices nuevos los conteos tienen compensadores deterministas $ds$ por coordenada, no hay saltos simultáneos y la asignación es predecible e inyectiva, cubriendo cada índice una vez. Se puede verificar la caracterización sin asumir independencia condicional de la asignación. Para parámetros constantes $z_j\in(0,1]$ en esa familia, el producto de $z_j$ elevados a sus conteos en $(s,t]$, multiplicado por $\exp((t-s)\sum_j(1-z_j))$, es martingala en $t\ge s$. Lo da la compensación de los relojes antiguos y el auxiliar, con integrando acotado en horizontes finitos. Para cada índice nuevo sólo son candidatos los índices antiguos $j,j+1$ y el auxiliar. Así la función generadora condicional en el corte $s$ es la de Poisson independientes, lo que caracteriza las leyes conjuntas.

Toda trayectoria maximizante de tipo A se transfiere desplazando sus sitios una unidad a la izquierda. El cambio de precio inicial $-r$ se compensa con el del precio terminal $+r$. Toda trayectoria maximizante de tipo B se puede conservar sin desplazar. Para aclarar la afirmación local, cuando la marca antigua es la de interfaz $k$ con $a+1>b$, la salida izquierda es A. Si la derecha es A, ambas opciones ganadoras se transfieren con la marca $k-1$. Si la derecha es B, su ganador se quedó en $k+1$ sin premio, así que basta omitir la marca. Cuando $a+1<b$ ambas salidas son B y la marca se conserva. La comprobación incluye $b=-\infty$ en el primer caso. En las demás aristas, una salida ganadora sólo puede venir de su lado de la interfaz, y una marca no usada se puede omitir. Los relojes auxiliares tampoco obligan a cambiar rutas. Esto vale para prefijos de clase ganadora y para sufijos de esa clase con sus cobros indicados. Por consiguiente en el acoplamiento, con primas para el nuevo ambiente,
$$
                    U'_c=\max(F'_{i-1},F'_0+c)\ge U_c .
 \tag{520}
$$
El acoplamiento puede depender del precio $c$. Las dos marginales son las ordinarias para cada precio admisible.

## 4. El cambio de tipo y la mejoría

Sea $\Delta=F_i-F_0$. En $\mathcal C_n$ escogemos el menor sitio terminal óptimo común $y$ y tomamos
$$
                    1/8<g=\Delta-c<1/4 .
$$
Este intervalo se emplea sólo para medir el éxito en el ambiente antiguo después de fijar el acoplamiento para cada $c$. Por el extremo común $\Delta\in ri+\mathbb Z$. En $y$ vence A por $g$. Seguimos una óptima de la segunda semilla hacia $y$, fijando un desempate local en cada marca al retroceder, por ejemplo el menor predecesor ganador para B sola. Cada prefijo es óptimo para B. La diferencia $A-B$ en los sitios sucesivos de esta ruta es no decreciente, pues A puede usar la misma continuación y B obtiene exactamente su valor por ella. Empieza en $-\infty$ y termina en $g$. Cuando es finita pertenece a $g+\mathbb Z$. Hay por tanto un único cambio de B estricta a A estricta. Al llegar al primer sitio A la diferencia es exactamente $g$ y se mantiene igual hasta el final. Por ello la continuación desde ese sitio también es óptima para la semilla A.

El cambio ocurre en una marca $(k,u)$, con sitios $k,k+1$ de tipos A y B respectivamente justo antes. Para que una salida cambie a A necesita un predecesor A en la pareja y la ruta B debe ocupar un predecesor B, lo que determina esos dos sitios por orden. Justo antes la ruta B está en $k+1$ con valor $b$. En la salida $z\in\{k,k+1\}$ del cambio el valor B es otra vez $b$ pues su permanencia a la derecha o su salto a la izquierda cobran cero. El valor A es $b+g$, es decir $a+1=b+g$ si $z=k$ y $a=b+g$ si $z=k+1$. En los dos casos $a+1>b$, luego la marca se traslada a $k-1$.

Supongamos que $u\ge1$ y que no hay marcas antiguas de $k-1,k,k+1$ en $(u-\tau,u)$, $0<\tau\le1/2$. Los dos tipos y los valores $a,b$ permanecen fijos en ese intervalo, de modo que $k$ es el último A y el auxiliar actúa en la arista $k$ durante todo él. Antes del intervalo hay una ruta B que alcanza el sitio $k+1$ con valor $b$ y se transfiere sin cambio. Si el auxiliar da dos marcas, se puede usar la primera para saltar de $k+1$ a $k$ y la segunda para cobrar uno en $k$. Llegada la marca trasladada $k-1$ del cambio, se dispone del valor $b+1$ tanto en $k-1$ como en $k$. Se continúa desde $z-1$ por el sufijo trasladado de A. **La ruta mejorada procede de B**. Termina en $y-1$ y paga el precio terminal $-r(y-1)$. Comparando con el máximo antiguo procedente de A, la mejora es al menos $1-g+r$. Para $r\ge0$ supera $3/4$. Para precios negativos en un compacto basta exigir $m=2+\lceil\max_{r\in K}|r|\rceil$ marcas auxiliares, obteniendo $m-1-g+r\ge3/4$. Para la aplicación al plano se toma siempre $m=2$.

## 5. Tiempo disponible en un encuentro elegido después de observar los relojes

El instante $u$ no se considera una parada. Se adapta la compresión de 018_extincion.md v1 §3 al proceso de aristas, preservando la identificación de la marca de cambio. Denotemos por $\mathcal E_c(k,u)$ el suceso, en un ambiente que contiene la marca $(k,u)$, de extremo común, $1/8<\Delta-c<1/4$ y cambio de la ruta indicada justamente en esa marca. Para cada $c$ y cada ambiente hay a lo sumo una marca distinguida. En particular
$$
  \int_{\mathbb R}\mathbb E\sum_{(k,u)\ \mathrm{marca}}
        \mathbf1_{\mathcal E_c(k,u)}\,dc
                         =\tfrac18\mathbb P(\mathcal C_n).
$$
Al agregar o seleccionar una marca se usan siempre las dos semillas del ambiente resultante.

Fijemos $T$ grande y $C_0\ell(T)\le n\le c_0T^{1/6}$, con $c_0$ pequeño para que $\mathbb P(\mathcal C_n)\ge3/4$. Podemos restringir la suma a $1\le u\le T$, $|k|\le C_1T$, perdiendo $o(1)$ en la integral. En efecto para $u<1$ los dos conos de las semillas a distancia $n$ tendrían que llegar en una unidad a sitios vecinos, de probabilidad $o(1)$ por la cola factorial. La salida de una de las semillas de $[-C_1T,C_1T]$ cuesta $Ce^{-d T}$ para $C_1$ grande. Al integrar en el precio cada evento excepcional se multiplica por a lo sumo $1/8$ por unicidad y longitud del intervalo.

Para un sitio y un tiempo deterministas de esa región sea $N_{k,u}$ el número de marcas en $(u-1,u)$ que son antecesoras de la terna $k-1,k,k+1$. Se toman todas las listas cronológicas de índices de arista sucesivos a distancia a lo sumo uno que acaban en esa terna y se cuenta cada marca de su unión una sola vez. El tiempo $u$ se excluye de la cuenta incluso al agregar ahí una marca. Por la misma cuenta factorial de 018 §3,
$$
           \mathbb P(N_{k,u}>l)\le C e^{-d l}.
$$
En efecto para alcanzar distancia $\lfloor l/10\rfloor$ se necesita una lista de ese orden en una unidad y en el resto basta el conteo de Poisson en un intervalo de $\le l/5+5$ aristas. Por Mecke la esperanza del número de marcas en la región con $N_{k,u}>l$ es $\le C T^2 e^{-d l}$. Elegimos $l=\lceil C_2\ell(T)\rceil$ grande y $\tau=1/(l+1)$. Al restringir también a $N_{k,u}\le l$ perdemos $o(1)$ al integrar en $c$, de nuevo por la longitud $1/8$.

Aplicamos ahora Mecke en la marca distinguida **antes** de comprimir. Quedan un índice $k$ y un tiempo $u$ fijos de inserción y se opera sobre la ley ordinaria del resto. En $(u-1,u)$ desplazamos cada antecesora $s$ a $u-1+(1-\tau)(s-u+1)$, manteniendo las otras marcas y la marca insertada. Se preserva el orden entre todas las marcas de índices iguales o vecinos. En efecto si la posterior se mueve también lo hace la anterior. Las de índices a distancia al menos dos conmutan como operadores $V$. Los dos perfiles completos inmediatamente antes de la marca insertada quedan iguales. Al identificar los predecesores de la marca del cambio, basta mirar esos perfiles y el futuro, pues el terminal común y el camino de desempate hacia atrás hasta esa marca dependen sólo de ellos. Los tipos antes y después en la ruta se conservan y la unicidad asegura que el cambio sigue siendo en $(k,u)$. Esto justifica que la compresión preserva $\mathcal E_c(k,u)$ sin condicionar en una propiedad de las marcas aún no leídas.

La familia de antecesoras se reconstruye en la imagen mediante la misma regla de listas. En caja finita, condicionando en los conteos por sitio, la densidad de la imagen sobre $N_{k,u}\le l$ está dominada por $(1-\tau)^{-l}\le e$ veces la ley ordinaria. Es el jacobiano inverso, sin multiplicar por el número de partes de la partición por antecesoras, pues la imagen las distingue. En la recta la construcción se estabiliza por el cono de una unidad. La dominación se extiende de sucesos cilíndricos a la sigma-álgebra de marcas como en 018 §3. El resultado tiene la terna silenciosa en $(u-\tau,u)$.

Por tanto para cada $c,k,u$ la probabilidad de $\mathcal E_c(k,u)$ con marca impuesta y $N_{k,u}\le l$ queda bajo $e$ veces la de $\mathcal E_c(k,u)$ con esa misma marca impuesta y la terna silenciosa. Se suma en $k$, se integra en $u,c$ y se deshace Mecke. El segundo recuento vuelve a ser el de una sola marca distinguida por ambiente y precio. Si $\mathcal S_c$ es el suceso de tal cambio con los límites de tiempo y sitio y el silencio pedido, queda
$$
                           \int_{\mathbb R}\mathbb P(\mathcal S_c)\,dc\ge d_0>0 .
 \tag{521}
$$
La constante es uniforme en el rango de $n,T$ indicado. En particular, en esta estimación no se exige que la cantidad de marcas antecesoras en una posición elegida tenga la ley de una posición determinista.

Dado todo el campo antiguo, en $\mathcal S_c$ el reloj auxiliar es Poisson de media $\tau$ en ese intervalo elegido por el campo antiguo. La probabilidad de las $m$ marcas es $\ge e^{-1}\tau^m/m!$. La desigualdad sin pérdida fuera del éxito y la ganancia en él prueban
$$
                 \int_{\mathbb R}\mathbb E(U'_c-U_c)\,dc
                           \ge d_1 \ell(T)^{-m}.
 \tag{522}
$$
El lado izquierdo se interpreta como la integral de las diferencias de medias de dos leyes ordinarias. El acoplamiento a $c$ fijo certifica no negatividad y el piso. No se requiere un mismo campo trasladado para todos los precios.

## 6. Integración del precio y piso para el plano

Puesto que cada $F_j$ tiene la misma ley, para $c\ge0$ se puede escribir
$$
    \mathbb E U_c=\mathbb E F_0+c+\mathbb E(F_i-F_0-c)^+ ,
$$
y para $c<0$ se escribe $\mathbb E U_c=\mathbb E F_i+\mathbb E(F_0-F_i+c)^+$. Al restar las expresiones para $i-1$ e $i$ se cancelan las medias de referencia. Las cuatro integrales restantes son finitas por los segundos momentos. Integrar las partes positivas da exactamente
$$
              \frac12(D_{n+1}-D_n)
                  = \int_{\mathbb R}\mathbb E(U'_c-U_c)\,dc .
 \tag{523}
$$
Así $D_n$ es no decreciente incluso fuera del intervalo considerado. Sumando los pisos desde $\lceil C_0\ell(T)\rceil$ hasta $n-1$ resulta
$$
             D_n\ge c\, n/\ell(T)^m
       \qquad(2 C_0\ell(T)+2\le n\le c_0 T^{1/6}).
$$
Por $D_n\le4\operatorname{Var}F_0$ se obtiene el piso para $V$ con $n=\lfloor c_0 T^{1/6}\rfloor$. La identidad de campos al comienzo y la segunda norma acotada de la corrección trasladan el piso a $W_T(r;0)$ para $r\ge0$ con $m=2$. Para las pendientes negativas se aplica reflexión en el modelo original, que preserva la ley y cambia $r$ a $-r$. Así se obtiene la segunda parte de (516)
$$
         \inf_{r\in K}\operatorname{Var} W_T(r;0)
                            \ge c_K\, T^{1/6}/\ell(T)^2 .
$$
De igual modo para esos $n$, $\|W_T(r;-n)-W_T(r;0)\|_2\ge c_K\sqrt n/\ell(T)$ en el rango $n\ge \ell(T)^3$ una vez $T$ es grande, para que el error acotado sea despreciable. La conclusión en $r=1$ se obtiene pasando al límite desde precios vecinos a $T,n$ fijos, como se anticipó.

## 7. Recorte del intervalo de precios. Piso en primera norma

La misma ganancia da un piso casi difusivo en primera norma sin perder potencias de logaritmos por interpolación. Escribamos $X_k=F_{-k}-F_0$ y $G_k(c)=\mathbb E(X_k-c)^+$. En el campo de pares la desigualdad sin pérdida implica $G_{k+1}(c)\ge G_k(c)$ para todo $c$, primero fuera del conjunto numerable de empates y después por continuidad. Para $k=0$ vale también por Jensen y el centrado de $X_1$. Por tanto $M_k=\mathbb E|X_k|=2G_k(0)$ es no decreciente. Trabajamos con $r\ge0$ para poder usar dos marcas. Al final se refleja en el modelo original.

Fijado $n$ en el rango anterior, sea $H=4M_n+1$. Para todo $k\le n$, con probabilidad al menos $3/4$ se tiene $|X_k|\le H-1$ por Markov, con la convención evidente si $M_n=0$. Para $C_0\ell(T)\le k\le n\le c_0 T^{1/6}$ en particular la intersección con $\mathcal C_k$ tiene probabilidad al menos $1/2$. El intervalo $1/8<X_k-c<1/4$ queda entonces dentro de $[-H,H]$. La compresión y la ganancia se aplican sin cambios integrando desde el comienzo sólo sobre ese intervalo determinista de precios $[-H,H]$. En la prueba de compresión se preserva el valor de $X_k$ por la conservación de los perfiles en el corte. Los errores de truncar tiempo, espacio y cantidad de antecesoras están acotados por los de la recta completa. Se obtiene
$$
   \int_{-H}^H \{G_{k+1}(c)-G_k(c)\}\,dc\ge d_2/\ell(T)^2 .
$$
Al sumar desde $\lceil C_0\ell(T)\rceil$ hasta $n-1$ y para $n\ge2 C_0\ell(T)+2$,
$$
      c n/\ell(T)^2
           \le \int_{-H}^H\{G_n(c)-G_0(c)\}\,dc
           \le 2 H M_n .
$$
La última desigualdad usa que la parte positiva es $1$-Lipschitz y $X_0=0$. De aquí $M_n\ge c'\sqrt n/\ell(T)$ para $n\ge\ell(T)^3$ y $T$ grande. El mismo coste aditivo acotado del entrelazamiento y la reflexión posterior dan en el modelo original
$$
 \mathbb E|W_T(r;-n)-W_T(r;0)|\ge c_K\sqrt n/\ell(T),
       \qquad \ell(T)^3\le n\le c_0 T^{1/6}.
 \tag{524}
$$
La desigualdad triangular y la igualdad en ley de los dos sitios implican
$$
          \inf_{m\in\mathbb R}\mathbb E|W_T(r;0)-m|
                               \ge c_K T^{1/12}/\ell(T).
$$
Esto da otra prueba del piso de varianza y en particular excluye la faceta con sólo el caso $p=1$ de (494).

## 8. Una consecuencia para el equilibrio

Sólo aquí empleamos la construcción del pasado común y la estimación (515) de 081 v1, con $\eta_i=h_{i-1}-h_i$,
$$
          \mathbb E|\eta_0^r[T]-\eta_0^{r,\mathrm{eq}}|
                                      \le C_K T^{-1/12}\ell(T)^{3/2}.
$$
Tomemos $T=(2+n)^{24}$. En un intervalo de $n$ sitios el coste de comparar las sumas centradas es $\le C n T^{-1/12}\ell(T)^{3/2}$ por traslación y Minkowski. En la lectura de edad $T$ se dispone del piso para diferencias de $W_T(r;\cdot)$, pues $n\gg\ell(T)^3$ y $n\ll T^{1/6}$. En la ley minimizante $\nu^r$, para $S_n^r=h_0(0)-h_n(0)-rn$, por centrado resulta
$$
        \boxed{\qquad
       \mathbb E(S_n^r)^+=\mathbb E(S_n^r)^-
                   =\tfrac12\mathbb E|S_n^r|
                      \ge c_K\sqrt n/\ell(n).\qquad}
 \tag{525}
$$
Vale uniformemente en todo compacto interior para $n$ grande. Usando (506) a orden suficientemente alto y Hölder, para cualquier $\varepsilon>0$ y ambos signos,
$$
     \mathbb P\{\pm S_n^r\ge c_K'\sqrt n/\ell(n)\}
                      \ge c''_{\varepsilon,K}\ell(n)^{-5/2-\varepsilon}.
 \tag{526}
$$
Ambos signos se controlan en la misma ley ordinaria, a un precio dado y con extremo determinista. En cada uno, truncar desde abajo a la mitad de la cota de primera norma deja al menos la otra mitad, que por Hölder no supera la norma de orden $p$ por la probabilidad elevada a $1-1/p$. Basta tomar $p/(p-1)$ suficientemente próximo a uno.
