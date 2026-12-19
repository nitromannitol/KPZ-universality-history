# Perfiles libres brownianos entre dos entradas estacionarias

**13 de diciembre de 2026.** Preparación para la primera variación de [27]. Se trabaja en los ambientes de referencia de [28], independientes a izquierda y derecha de una posible inserción. La estimación es uniforme en el perfil de entrada en un compacto y se toma primero el límite de número de filas en la franja. El segundo parámetro permitirá hacer grande el cociente de escalas.

## 1. Convenciones y conclusión

Sean $P_m$ de [28, (1)], $N\ge 2$ un parámetro, $\Lambda=\log(2+N)$ y $K$ factores acotados por $C\Lambda^C$ que pueden cambiar con los datos fijados. Todos los compactos transversales, incluidas las ventanas en las que se harán ensayos, están en $[-K_0,K_0]$ con $K_0$ uno de esos polilogaritmos fijado. Primero se fija $N$ y se toma $m$ suficientemente grande según $N$, luego se hace $N\to\infty$. Una excepción arbitraria significa que para cada $A>0$ se pueden ajustar constantes para tener probabilidad $\le C_A N^{-A}$ en ese orden. El factor $K$ en las estimaciones puede depender de $A$, sin depender de $m$. Los movimientos brownianos en la variable transversal normalizada tienen varianza dos por unidad.

Para $X,Y$ funciones en un intervalo, escribimos $X\preceq Y$ si $Y-X$ es no decreciente. Sea $A_1$ el perfil de una entrada puntual en $x_0$ y sea $H=f\star P_m$ para un perfil con máximo real y soporte a su derecha en el compacto, como en [28]. Se usa un mismo ambiente para estas dos salidas. Si hay dos franjas, las entradas en conjunto son independientes del par de ambientes y de los auxiliares, como en [31, §1]. Se puede condicionar en ambas entradas. Para la distinción con independencia sólo respecto de la franja propia véase [revisión de 30, §6](revision_30.md). Existe en un espacio ampliado un par de perfiles $L,U$ tal que, salvo excepción arbitraria, simultáneamente en las elecciones de las entradas y en el intervalo de salida,
$$
                         L\preceq A_1\preceq H\preceq U.           \tag{1}
$$
En ley de incrementos el par es
$$
 \begin{split}
       L&=W_-,\quad U=W_-+J,\quad
       J(z)=\sup_{v\le z}(W_+(v)-W_-(v)),
 \end{split}                                                       \tag{2}
$$
con $W_-,W_+$ movimientos de dos lados independientes de derivas $-D,D$, $D=K\ge1$. El perfil $U$ es browniano de deriva $D$ en ley de incrementos. Dado $z$ determinista, el pasado de incrementos de $U$ hasta $z$ es independiente de
$$
       J(z)-W_+(z)+W_-(z)
        \quad\text{y de los dos procesos de incrementos futuros de }W_-,W_+.
                                                                    \tag{3}
$$
La primera variable de (3) es exponencial de parámetro $D$ e independiente de los incrementos futuros. La independencia conjunta se refiere al par de representación (2), que se puede usar para los sucesos de $L,U$ aunque se haya construido el acoplamiento (1) por otra representación.

En particular un segundo ambiente independiente invertido, con perfil $C$ de entrada por la derecha, admite dos movimientos independientes $B^-,B^+$ desde cero, de deriva $-D'$ y varianza dos, $D'=K$, tales que, salvo excepción arbitraria,
$$
         C(z-u)-C(z)\ge B^-(u),\qquad
         C(z+u)-C(z)\ge B^+(u)                                    \tag{4}
$$
en cuanto los puntos indicados están en la ventana. Se toman, invirtiendo la coordenada si hace falta, el pasado de $U$ y el futuro de $L$ de la segunda cara. Esos dos movimientos son independientes de todo el ambiente de la primera. En (4) se fija $z$ de antemano.

## 2. La identidad de dos caminos

Usamos aquí movimientos de varianza común $v$ en tiempo sin normalizar. Para $B,X$ independientes de dos lados y derivas $\mu>\nu$, pongamos
$$
 J(t)=\sup_{s\le t}(B(s)-X(s)),\qquad U=X+J,\quad R=B-J.
$$
Entonces $U,R$ en ley de incrementos son independientes de las mismas varianzas y derivas $\mu,\nu$ respectivamente. El pasado de ambos hasta $t$ es independiente de $G(t)=J(t)-B(t)+X(t)$, de ley exponencial de parámetro $(\mu-\nu)/v$. También es independiente junto con $G(t)$ de los incrementos futuros de $B,X$.

He aquí una prueba por reversibilidad de la reflexión en cero. Sea $Z=B-X$ de deriva $d=\mu-\nu$ y varianza $2v$. Las diferencias hacia atrás de $Z$ tienen deriva $-d$, por lo que el supremo que define $G$ tiene la ley indicada por el cálculo de primera llegada con la martingala exponencial de parámetro $d/v$. $G$ es estacionario y evoluciona según $dG=-dZ+dJ$, con incremento de regulador sólo en cero. Es reversible respecto de esa ley. Para justificarlo, su generador es $v\partial_{xx}-d\partial_x$ con borde de Neumann por Itô, simétrico al integrar por partes contra la densidad exponencial. Para funciones suaves de soporte compacto y derivada cero en el origen esto identifica el semigrupo reversible. En detalle, para cada $\alpha>0$ y función suave de soporte compacto se resuelve $(\alpha-v\partial_{xx}+d\partial_x)u=f$ en la semirrecta con $u'(0)=0$ y decaimiento al infinito. Se puede resolver primero en toda la recta con una extensión de $f$ y la solución fundamental hecha de las dos exponenciales de raíces de $v r^2-dr-\alpha=0$ que decaen a cada lado, y añadir en la semirrecta la solución homogénea que decae para ajustar la derivada. Itô con descuento da el resolvente del proceso. Integrar por partes entre dos soluciones da la simetría del resolvente, y por unicidad de la transformada de Laplace la del semigrupo. Esto da la reversibilidad de las distribuciones conjuntas estacionarias.

El regulador se recupera de $G$ por tiempo local. En un intervalo $[s,t]$,
$$
                 J(t)-J(s)=
       \lim_{\epsilon\downarrow0}\frac{v}{\epsilon}
                 \int_s^t{\bf1}_{0\le G(u)<\epsilon}\,du
$$
en probabilidad por Tanaka y ocupación. Se usa la mitad del tiempo local derecho y que el tiempo de Lebesgue en cero es nulo. Esta fórmula es invariante al invertir el intervalo. En el proceso revertido el ruido reconstruido desde $t$ a duración $u$ es
$$
   G(t)-G(t-u)+J(t)-J(t-u)
       =(U-R)(t)-(U-R)(t-u).
$$
Por reversibilidad tiene ley de incrementos de $Z$ hacia adelante y es independiente de $G(t)$. El proceso de incrementos de $B+X=U+R$ es independiente del de $Z$ y de los reguladores, y tiene varianza $2v$. Sumar y restar los dos movimientos prueba las afirmaciones en cualquier semieje pasado y por tanto en toda la recta. La independencia de los futuros originales se sigue de la construcción con el pasado. Las constantes de origen carecen de efecto en los incrementos.

## 3. Una pareja estacionaria

Para un movimiento conductor $X$ y una entrada $B$ de deriva mayor denotemos por $\mathscr D(B,X)$ y $\mathscr R(B,X)$ los procesos $U,R$ de §2. El primero es la actualización por una fila libre. Si $B_+,B_-,X$ tienen derivas estrictamente decrecientes y son independientes de igual varianza, el par de entradas $B_-,\mathscr D(B_+,B_-)$ conserva su ley conjunta de incrementos al actualizarse por una misma fila $X$.

En efecto para $R=\mathscr R(B_-,X)$, $V=\mathscr D(B_-,X)$ se tiene
$$
 \mathscr D(\mathscr D(B_+,B_-),X)
             =\mathscr D(\mathscr D(B_+,R),V).
$$
El máximo de dos caminos consecutivos $B_-,X$ en **todo** intervalo $[s,t]$ coincide con el de $R,V$. Si $J$ de esa pareja no aumenta en $[s,t]$, ambas parejas tienen los mismos incrementos. Si aumenta, $\max_{[s,t]}(B_--X)=J(t)$ y $\max_{[s,t]}(R-V)=-J(s)$ por continuidad al llegar por primera vez al nivel $J(s)$ antes de superarlo. Al sumar el incremento terminal y restar el valor inicial de la primera fila se obtiene la igualdad. Se usa esta identidad en el supremo sobre $s\le t$, con la entrada $B_+(s)$. Por §2, $V,R$ tienen incrementos independientes y $\mathscr D(B_+,R)$ tiene los incrementos requeridos e independientes de $V$. Cualquier constante aleatoria aditiva en un conductor se cancela y en una entrada se traslada a la salida. Esto demuestra la invariancia del par. Al iterar por las $m$ filas las siguientes siguen independientes. Así se obtiene (2)–(3) al normalizar, con $v=2$ y diferencia de derivas $2D$.
## 4. Localización de las entradas y orden de perfiles

En las unidades originales de [28, (1)] elegimos las derivas de $B_\pm$ como $\sqrt m\pm D m^{1/6}/2$, ambas positivas para $m$ suficientemente grande según $N$. En (1) de [28] esto corresponde a entradas de derivas $\pm D$ una vez centradas, de varianza dos. Para cada una de las dos entradas estacionarias por separado, en un punto de salida $y$ de la ventana se maximiza sobre $x\le y+m^{1/3}/2$ la suma
$$
    W(x)+\eta x+P_m(x,y),\qquad \eta=\pm D,
$$
con $W$ de varianza dos y deriva cero, independiente de la franja. La expresión de $P_m$ en [28] tiene sentido hasta el límite indicado. Sea $d=x-y$, $t=1-2d m^{-1/3}$. La forma normalizada del libre es
$$
       -m^{2/3}(1-\sqrt t)^2=-\frac{4d^2}{(1+\sqrt t)^2}.
$$
Tomamos $D$ una potencia suficientemente grande de $\Lambda$, en particular $D\ge 100(1+K_0)$. Los factores constantes se ajustan según la potencia de fallo.

Si $\eta=D$ se descartan todos los $x\le K_0$ y si $\eta=-D$ todos los $x\ge -K_0$. Para verlo restamos $W(y)+\eta y$. En el punto de comparación $x=y+\eta/2$, para $m$ grande la contribución determinista es $\ge D^2/5$. El error browniano y el del libre en ese punto suman en módulo $\le D^2/50$ salvo excepción arbitraria por [DOV, Teo. 2.5] y escalamiento. Para el máximo sobre el lado a descartar se usa [DOV, Prop. 2.7], por inversión de tiempo y líneas, de modo que el libre en función de $t$ es la primera línea desde origen común. Salvo excepción arbitraria se acota el exceso sobre la forma simultáneamente por
$$
 C\sqrt t\left[\Lambda^2+
      \log^{2/3}(1+m^{1/3}|\log t|)\right]\quad(t>0).
$$
El incremento de $W$ está acotado por $C\sqrt{1+|d|}(\Lambda+\log(2+|d|))$ por reflexión y unión diádica. En $1/2\le t\le2$ el logaritmo del libre es a lo sumo $C\log(2+|d|)$ y la forma es $\le-cd^2$. En el lado a descartar se tiene $\eta d\le2D K_0$. Los errores se absorben en $cd^2/2+D^2/50$ tomando $D$ suficientemente grande. Cuando $t\notin[1/2,2]$, la penalización es $\ge c m^{2/3}(1+t)$ en módulo y absorbe todos los términos, incluido el lineal, para $m$ grande según $N$. Para $0<t<1/2$ se usa que $\sqrt t\log^{2/3}(1+|\log t|)$ está acotada. El caso $t=0$ es inmediato. Así los supremos son finitos, se alcanzan y los puntos prohibidos no ganan.

Por la desigualdad cuadrangular de LPP libre las entradas extremas que maximizan son no decrecientes en $y$, como se deduce cruzando dos trayectorias con orden inverso de los extremos. Por tanto para el perfil de deriva $-D$ se hace el ensayo en la salida más a la derecha y para $D$ en la más a la izquierda. Esto basta simultáneamente en el intervalo. Para comparar dos perfiles en $y_1<y_2$, si la entrada que maximiza el primero en $y_2$ está a la izquierda de la del segundo en $y_1$, esa misma desigualdad implica la comparación de incrementos. En los casos anteriores la entrada más tardía es también admisible para la salida más temprana de la comparación, y la otra entrada se puede prolongar. Se obtiene (1) para cualquier perfil, sin unión sobre sus valores. Las dos entradas originales de la pareja estacionaria sólo requieren sus propias leyes marginales e independencia del ambiente en este paso.

## 5. Dos ensayos locales

En estas unidades, para $N^{-B}\le r\le1$ con $B$ fijo y $z$ determinista con márgenes de al menos uno, se tiene
$$
 \Pr\{(H+C)(z)\ge\sup_{[z-1,z+1]}(H+C)-K_1r\}
                  \le K r^2 .                                    \tag{5}
$$
En efecto $H$ domina en incrementos desde $z$ hacia ambos lados dos movimientos independientes de derivas $-D$, como en (4), independientes a su vez de los de $C$. A cada lado la probabilidad de que su suma no supere $K_1r$ en $[0,1]$ es $\le K r$ por reflexión con deriva. Alternativamente se condiciona al valor terminal y se usa $1-e^{-2a(a-b)/v}\le 2a(a-b)/v$ para un puente de varianza $v$ a $b<a$ bajo el nivel $a$. Las excepciones se piden de orden menor que $r^2$.

Para otro ensayo sea $B^-$ un movimiento **independiente de la primera cara** de varianza dos y deriva en $[-K_2,0]$ que corre desde cero hacia la izquierda. Si $z+T$ sigue en la ventana y $0<T\le K_2 r^2$,
$$
 \begin{split}
 &\Pr\left\{
 \sup_{0\le u\le1}[H(z-u)-H(z)+B^-(u)]\le K_1 r,\
               (H-A_1)(z+T)>(H-A_1)(z)\right\}
                                      \le K r^2 .                 \tag{6}
 \end{split}
$$
En el ensayo pasado se reemplaza $H$ por $U$ para una condición necesaria. Por (1) la variación futura requiere $U-L$ no constante. En (2) implica que el supremo de los incrementos de $W_+-W_-$ en $[z,z+T]$ supera la brecha exponencial de (3). La probabilidad es $\le D(C\sqrt T+2DT)$ por la media del supremo y la independencia, y este ensayo es independiente de los incrementos pasados de $U$. El primer ensayo con $U$ cuesta $K r$ por la misma reflexión de (5). Esto prueba (6), sin condicionar a la validez de la comparación. Se agregan los fallos de (1). En particular si en (4) se usa $B^-$, el movimiento opuesto $B^+$ queda independiente del suceso del lado izquierdo de (6).

Las potencias ocultas en $K_1,K_2$ se fijan antes de los ensayos. Estas cotas no dicen que el aumento en (6) sea independiente de las alturas futuras de $H$. Para aprovechar una condición en el futuro sobre ese perfil se necesita una estimación adicional.
