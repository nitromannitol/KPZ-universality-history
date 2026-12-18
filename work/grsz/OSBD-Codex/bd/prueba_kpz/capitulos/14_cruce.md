# 14 · Un cruce entre una recta y un equilibrio

El control de la altura del capítulo 08 depende de la variación de la velocidad en una ventana de precios. Vamos a demostrar que las dos mitades de la ventana son comparables, sin postular una segunda derivada. En particular obtendremos una mejora de potencia para la varianza del plano.

## 1. Un desequilibrio de masas

Sea $\mu=v''$ en sentido de medidas. Por (13.1) ahora disponemos de (8.3) y (8.9) con $A=C_p$ a todo orden fijo, uniformemente a todas las edades de la recta y también para la entrada de equilibrio de (8.9).

**Teorema 22.** Localmente en el interior, para todo precio $q$ y $h>0$ suficientemente pequeño,
$$
                       \mu([q-h,q])\asymp\mu([q,q+h]).
 \tag{14.1}
$$
Haremos la prueba con derivadas laterales para precisar que de la función $v$ no se usa siquiera la ausencia de átomos en este paso. Escribamos
$$
       \chi=v'_-(q),\qquad u=\mu([q,q+h))=v'_-(q+h)-\chi,\qquad Q=1/h .
$$
Tenemos $u>0$ porque un mismo apoyo interior determina un único precio. Probaremos que existe un entero fijo $M\ge2$ tal que
$$
                         \mu([q-3Mh,q))> u/M^4.
 \tag{14.2}
$$
Supongamos la desigualdad contraria para $M$ grande, que se fijará al final. Tomemos
$$
       T=M^2Q^2/u,\quad n=\lfloor Q^2/M\rfloor,\quad
       y_0=\lfloor T\chi\rceil,\quad y_1=y_0+n ,
$$
con $\lfloor\cdot\rceil$ un entero más próximo. Reducimos $h$ según $M$ para tener los precios en el compacto ampliado, $Q\ge M$, $n$ en el rango de (13.2) y $n\ge Q^2/(2M)$. Las constantes $C$ son independientes de $q,h,M$.

## 2. Una entrada al precio central

Tomemos $r=q-2Mh$. Apliquemos el capítulo 08 a precio central $r$, velocidad $\chi$ y paso $Mh$. Integrando la derivada a la izquierda de $q$, por la supuesta cota sobre la masa,
$$
       D\le Mh\,u/M^4,\qquad
       0\le v(r)-v(q)-(r-q)\chi\le 2Mh\,u/M^4 .
$$
Así $B\le C Q/M$ en (8.2). Para el menor origen ganador $I$ de $W_T(r;y_0)$ resulta $\mathbb E|I|\le C Q^2/M^2$ por la proposición 14.

Sea $e(0)$ el equilibrio de precio $q$ anclado en $e_0(0)=0$, independiente de la losa, y $e(T)$ su evolución. Escribamos $H_T=H_{0,T}$ y
$$
 \begin{aligned}
      E_0&=e_I(0)+H_T(I,y_0)+q y_0-Tv(q),\\
      E_1&=e_{y_1}(T)-e_n(0)+q y_0-Tv(q).
 \end{aligned}
$$
La primera es una oferta, la segunda una lectura óptima. Afirmamos
$$
   \mathbb E|E_0|+\mathbb E|E_1|+
               \mathbb E(W_T(q;y_1)-Tv(q))^+\le C Q/M .
 \tag{14.3}
$$
En efecto
$$
 \begin{aligned}
   E_0={}&e_I(0)+q I+W_T(r;y_0)-Tv(r)\\
         &+T[v(r)-v(q)-(r-q)\chi]+(q-r)(y_0-\chi T-I).
 \end{aligned}
$$
El incremento inicial cuesta $C\mathbb E\sqrt{|I|}$ por (13.1) e independencia. Los demás términos cuestan cada uno $C Q/M$ por las cotas anteriores. Por traslación $E_1$ domina una oferta de ley $E_0$ y tiene media cero por el flujo de (3.1). Queda controlada su primera norma por el doble de la de $E_0$. Por último, la media de $E_1$ dada la losa domina $W_T(q;y_1)-Tv(q)$ probando el ganador de la recta y usando la media de los gradientes de la entrada. Esto prueba (14.3).

## 3. Una recta a la derecha

Para $0\le z\le3$ sea
$$
                J(z)=\frac{v(q+zh)-v(q)-zh\chi}{hu}.
$$
Esta función es convexa, no decreciente y $J(2)\ge1$ porque en $[q+h,q+2h]$ la derivada a izquierda aumentó al menos $u$. Elijamos un máximo $s$ de $(3-z)J(z)$ en $[2,3]$. Con $R_0=J(s)$,
$$
           3-s\ge1/R_0,\qquad R_0\ge1,\qquad
                  J(s+1/(2R_0))\le2R_0 .
$$
Para la última cota el primer factor del producto ha disminuido como mucho a la mitad. Apliquemos ahora (8.3) con precio $p=q+sh$, velocidad $\chi$ sin cambiar y paso $h/(2R_0)$. Así $D\le2huR_0$ y
$$
                  \mathbb E|W_T(p;y_1)-Tv(p)|\le C M Q R_0 .
$$

Si algún ganador de esta recta parte de $x\ge-Q^2$, su oferta da
$$
           W_T(p;y_1)\le W_T(q;y_1)+(p-q)(y_1+Q^2).
$$
Pero en los centros,
$$
 \begin{aligned}
      T[v(p)-v(q)]-(p-q)(y_1+Q^2)
       &=M^2 Q R_0-(p-q)(y_1-\chi T+Q^2)\\
       &\ge M^2 Q R_0-7Q .
 \end{aligned}
$$
Por Markov y (14.3) la probabilidad de ese ganador es $\le C/M$. Además $\mathbb P\{I<-Q^2\}\le C/M^2$.

## 4. Un signo forzado por el cruce

Pongamos
$$
               Y=W_T(p;y_0)-W_T(p;y_1),\qquad
               Z=e_0(0)-e_n(0)-qn .
$$
Son centradas e independientes, la primera función de la losa y la segunda de la entrada. Por Jensen y (13.2),
$$
                        \mathbb E(Z-Y)^+\ge\mathbb E Z^+\ge d\sqrt n.
$$
Fuera de los dos fallos anteriores una ganadora a $p$ hacia $y_1$ empieza a la izquierda de $I$. Se encuentra con una óptima de $I$ a $y_0$. Por intercambio de sufijos, manteniendo en cada salida su entrada correspondiente,
$$
        W_T(p;y_0)-p y_0+e_{y_1}(T)
                \ge W_T(p;y_1)-p y_1+e_I(0)+H_T(I,y_0).
$$
Esto es $Z-Y\le(p-q)n+E_1-E_0$. En el fallo basta Cauchy con las segundas normas de (13.1), sin condicionar. Resulta
$$
              d\sqrt n\le3hn+C Q/M+C\sqrt{n/M}\le C'\sqrt{n/M}.
$$
Imposible al fijar primero $M$ grande y después $h$ pequeño. Queda (14.2).

Cuando $h\downarrow0$ el lado izquierdo de (14.2) tiende a cero y el derecho habría conservado cualquier átomo en $q$. Para deducir (14.1) dividimos $[q,q+h]$ en $3M$ partes iguales. Por (14.2) en cada extremo inicial la masa de la parte es a lo sumo $M^4$ veces la suma de la masa de $[q-h,q]$ y las de las partes anteriores. Esto cuesta un factor $\le(1+M^4)^{3M}$ para el total y se refleja para la otra desigualdad.

## 5. Las escalas intrínsecas

Pongamos $U(q,s)=c(q+s)-c(q-s)$ con $c(q)=v'(q)$. Por (14.1) cada mitad de un intervalo pequeño recibe una fracción de su masa en $[\eta,1-\eta]$ para algún $\eta>0$. Iterando las mitades a cada lado de $q$ e interpolando por monotonía, para $0<s\le S\le s_0$ y ciertos $0<\alpha<1\le\kappa$,
$$
 \begin{aligned}
   C^{-1}(s/S)^\kappa&\le U(q,s)/U(q,S)\le C(s/S)^\alpha,\\
   |c(q\pm s)-c(q)|&\asymp U(q,s),\\
   v(q\pm s)-v(q)\mp s c(q)&\asymp sU(q,s).
 \end{aligned}
 \tag{14.4}
$$
En la última línea se integra la segunda y para el piso basta la mitad exterior. A radio fijo la masa tiene mínimo positivo en el compacto. La inversa de $c$ en las velocidades interiores es $R$. Con $u=U(q,s)$, el cambio de $R$ a distancia $u$ de $c(q)$ es $\le C s$ y a distancia $u/2$ es $\ge d s$ para $s$ pequeño. Basta aplicar las dos primeras líneas a radios $Cs$ y $ds$ eligiendo $C$ grande y $d$ pequeño. Integrar $-g'=R$ da
$$
                  g(c(q))-g(c(q)\pm u)\mp q u\asymp s u .
 \tag{14.5}
$$

Para $T$ suficientemente grande definimos $h=h_T(q)$, $B=\sigma_T(q)$ y $L=L_T(q)$ por
$$
                 T h^2 U(q,h)=1,\qquad B=1/h,\qquad L=B^2=T U(q,h).
 \tag{14.6}
$$
Son escalas deterministas. La primera igualdad tiene solución única por continuidad y crecimiento estricto. En particular $h\to0$ uniformemente. Para $T\ge t$ grandes, por (14.4),
$$
    d(T/t)^{1/(2+\kappa)}
          \le \sigma_T(q)/\sigma_t(q)\le C(T/t)^{1/(2+\alpha)} .
 \tag{14.7}
$$
En efecto $T/t=(h_t/h_T)^2 U(q,h_t)/U(q,h_T)$. Se tiene $L=o(T)$ y $B\to\infty$.

Una regla que se usará a menudo es que, para $A_0$ fijo y $|p-q|\le A_0 h$, se tiene $U(p,h)\asymp U(q,h)$ y por tanto $\sigma_T(p)\asymp \sigma_T(q)$. Basta incluir el intervalo de centro $p$ en el de centro $q$ y radio $(A_0+1)h$ y viceversa, y aplicar (14.4) y (14.6). También $|c(p)-c(q)|T\le C_{A_0} L$.

## 6. La primera potencia

**Corolario 23.** Sea $y$ un destino fijo y $l_a$ un entero más próximo a $y-c(q)(T-a)$ con desempate determinista. En la evolución clásica desde una recta de precio $q$ de edad previa arbitraria o desde su equilibrio, con entrada $f$ en tiempo cero, sea
$$
              Y=h_y(T)-f_{l_0}+q(y-l_0).
$$
Para todo $p\ge1$ fijo, con las escalas de (14.6),
$$
 \begin{aligned}
     \|Y-Tv(q)\|_p&\le C_p B,\\
     \left\|\max_{\pi\ \mathrm{ganadora}}|X_\pi(a)-l_a|\right\|_p
                   &\le C_p L\qquad(0\le a\le T\text{ fijo}),\\
     d\,T/L&\le\mathbb E\operatorname{Var}(Y\mid f)
                         \le\operatorname{Var}(Y)\le C B^2 .
 \end{aligned}
 \tag{14.8}
$$
En particular en el plano, para todo $T\ge1$,
$$
                  \operatorname{Var}(h_0(T))\le C T^{2/(2+\alpha)}.
 \tag{14.9}
$$

En (8.9) usamos $c=c(q)$ y paso $h=h_T(q)$, de modo que $TD\le B$ y el coste de (8.2) es $\le C_p B$ por (13.1). Resultan las dos primeras líneas y el techo de varianza, tomando al menos el orden dos. Para el piso sea $N$ el conteo de marcas en el tubo determinista de radio $A_0 L$ alrededor de los sitios $l_a$. Es independiente de la entrada y tiene varianza $\le C A_0 LT$ para $A_0\ge1$. En cada corte determinista podemos insertar en el sitio de una óptima con ganancia al menos uno, y todas las ganancias son no negativas. Por (1.5) y la segunda línea,
$$
   \mathbb E[(Y-\mathbb E(Y\mid f))(N-\mathbb E N)]
                       \ge T(1-C/A_0^2).
$$
Se integró la probabilidad de éxito a cada fecha, sin intersección sobre las fechas. Elegir $A_0$ grande y usar Cauchy da la tercera línea. Para (14.9) basta (14.7) a precio cero y el cono para tiempos acotados.

Además $B^4\ge d T$. Tomando $T=1/(s^2 U(q,s))$ obtenemos $U(q,s)\ge d s^2$ para todo $s$ pequeño. La varianza superior y la inferior de (14.8) aún pueden tener órdenes distintos. Buscaremos primero un piso de orden $B^2$ y sólo después identificaremos $B$.

