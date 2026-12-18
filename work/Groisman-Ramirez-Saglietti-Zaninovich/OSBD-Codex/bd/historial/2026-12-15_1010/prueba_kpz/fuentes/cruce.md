# Un cruce entre una recta y un equilibrio, y fluctuaciones con extremos fijos

15 de diciembre de 2026, Santiago. Versión 1 para revisión. Reconstrucción de [088]–[089] v1 tras (607), con [08](../capitulos/08_origenes.md) v1, huella f23d729d1219, procedente de [135] v1, 2edc9c9fc848. Se da un solo argumento de duplicación, que admite derivadas laterales. El cruce usa una recta determinista y un único perfil aleatorio, cuyo piso de primera media sólo se necesita al precio central. Para la semilla se prueban los techos primero en la regla de pares y se vuelve a la clásica por (7.1) con error acotado en cada norma fija. El piso de §§5–6 usa una permutación de columnas en una sola losa y asociación, lo que elimina toda la fijación de [089] y su uso del contacto con penalización terminal. No se usan [013], [015] ni [030]–[032] en estos pasos. Al final se detalla qué permanece de la idea de (183).

La lectura es bajo la ley ordinaria de BD bilateral de tasa uno en la recta, con las mismas marcas en cada retorno, como en el capítulo 01 §§1–3. En el máximo se conserva $-\infty$ en la falta de acceso. El signo $+$ en $H^+,P^+$ indica piso cero sólo al leer. Los precios varían en compactos de $(-r_*,r_*)$ junto con ampliaciones con margen y sus reflexiones. Las constantes son uniformes allí, en particular en torno a cero. Las edades, los extremos de los observables y los precios se fijan antes del muestreo, salvo elecciones de óptimos o de cortes que se precisan. Se admiten tiempos reales.

## 1. Insumos

Usamos los capítulos [01](../capitulos/01_relojes.md) §§1–3, [02](../capitulos/02_diferenciabilidad.md) §1, [03](../capitulos/03_equilibrio.md) §§1–3, [04](../capitulos/04_franjas.md) §5, [05](../capitulos/05_gradientes.md) §§1–2 y [07](../capitulos/07_parejas.md) §§1–5 de la reconstrucción del 15 de diciembre, huellas b51f213a0d4a, d18150afa82c, 3c3828d219f3, 9e514ffbbbd0, 1c6f73777765 y 7fc4bca280d5 respectivamente. La forma $v$ es convexa, par y de Lipschitz uno. Sus apoyos en los compactos considerados son interiores, con $R(c)=-g'(c)=q$ cuando $c\in\partial v(q)$. En particular $v$ no tiene intervalos afines interiores pues un mismo apoyo determina un único precio. No pedimos unicidad inicial del apoyo a precio dado.

Desde la recta $-qi$ sea $W_t(q;y)=h_y(t)+qy$. El equilibrio $\nu^q$ de (3.1) se inicia en alturas $g^q_i(0)$ ancladas en cero, independientes de los relojes de la losa. Su media de gradiente es $q$ y su flujo es $v(q)$. Los dos insumos espaciales son
$$
 \begin{aligned}
 \left\|\max_{|i|\le n}|W_t(q;i)-W_t(q;0)|\right\|_p
   +\left\|\max_{|i|\le n}|g^q_i(0)+qi|\right\|_p&\le C_p\sqrt n,\\
 \mathbb E|g^q_n(0)+qn|&\ge c_0\sqrt n\quad(n\ge n_0).
 \end{aligned}
 \tag{C1}
$$
El primero rige uniformemente para $t\ge0$, $n\ge1$ y cada orden fijo $1\le p<\infty$. Es (559) de [085] v1 §§4–6 tras la activación, aplicando traslación y triangularidad hacia la izquierda. El piso es más débil que (607). Basta la proposición 13 del capítulo 07 con coste fijo del silencio para $\lambda=0$, pasando a $t\to\infty$ a $n$ fijo por (3.3) e integrabilidad uniforme. No se necesita tasa de esa convergencia.

Para precisar el único uso adicional de los contactos en ese piso espacial, en (7.8) la marca se ha retirado por (1.5), usando antes la longitud $\le1/8$ en precio. Tras la inversión de los relojes de pares se tienen dos destinos simples con precios cero y una entrada afín. Para $d=k$ se usa (A14) de [activación](activacion.md) v1 §§4–7 y 9 con déficit ordinario $\le1$, peso uno, distancia $1$, y para $d=k+1$ se permutan los dos destinos y se usa distancia $-1$. El conteo excesivo $N_\rho^+>l$ en $T-u\ge\rho$ tiene probabilidad ordinaria condicional $\le Ce^{-cl}$ en la unidad previa del sentido invertido, o en la edad disponible si es menor, por §4 del capítulo 07. Por (A14) el coste integrado con el déficit sigue siendo $\le C e^{-c'l}$. Para $T-u<\rho$ basta $C\rho$ del mismo §4. Así se fijan $\rho$ pequeño y $l$ grande según la masa en (7.6).

En el capítulo 08 §§1–4 aplicamos (8.1) con $A=C_p$ de (C1) en orden $8p$. Para un precio $r$ y paso $0<d\le1$ en el compacto, velocidad auxiliar $|\chi|\le1$ y $T\ge2$, pongamos
$$
 D=\max_{\pm}\{v(r\pm d)-v(r)\mp d\chi\},\qquad
 E=d^{-1}+T D .
$$

Para la recta de precio $r$, destino $y$ y conjunto de orígenes ganadores $\mathcal O_y$ usaremos
$$
 \begin{aligned}
   \|W_T(r;y)-Tv(r)\|_p&\le C_p(d^{-1}+\sqrt{TD/d}),\\
   \left\|\max_{i\in\mathcal O_y}|i-y+\chi T|\right\|_p&\le C_p E/d .
 \end{aligned}
 \tag{C2}
$$
Es la proposición 14 del capítulo 08, incluida la cota afinada de (8.3). El techo más débil $C_p E$ también basta, como se indica en §2. Se permite $\chi\notin\partial v(r)$.

Para una entrada $f$ independiente con el primer control de (C1) para sus incrementos compensados a precio $r$ desde $l_0$, sea $l_a$ un entero más próximo a $y-\chi(T-a)$, $0\le a\le T$ determinista. Escribimos para cada lista $\pi$ de posición $X$ y premio $P(\pi)$ que llega a $y$
$$
 A(\pi)=f_{X(0)}-f_{l_0}+P(\pi)+r(y-l_0),\qquad Y=\max_\pi A(\pi).
$$
Entonces (8.9) da
$$
 \|Y-Tv(r)\|_p+
 \left\|\left(\sup_\pi
    \left\{ A(\pi)-Tv(r)+\tfrac d8|X(a)-l_a| \right\}\right)^+\right\|_p
       \le C_p E .
 \tag{C3}
$$
No hay supremo sobre $a$. La localización en ese corte de todos los óptimos se deduce por resta. Para el cruce basta (C2). A partir de §3 usamos (C3). Las versiones para $p<2$ se obtienen por la segunda norma.

## 2. Duplicación y eliminación de átomos

Sea $\mu=v''$ en sentido de medidas. Para $q$ interior y $h>0$ pequeño tomamos
$$
 \chi=v'_-(q),\qquad
 u=\mu([q,q+h))=v'_-(q+h)-\chi,\qquad Q=1/h.
$$

Suponemos $u>0$. Afirmamos que existe un entero fijo $M\ge2$ tal que uniformemente
$$
              \mu([q-3Mh,q))>u/M^4 .
 \tag{C4}
$$
Supongamos lo contrario para un $M$ grande que fijaremos al final. Tomamos
$$
 T=M^2Q^2/u,\quad n=\lfloor Q^2/M\rfloor,\quad
 y_0=\lfloor T\chi\rceil,\quad y_1=y_0+n ,
$$
donde $\lfloor\cdot\rceil$ denota un entero más próximo. Se reduce $h$ según $M$ de modo que los precios estén en el compacto ampliado, $Q\ge M$, $n\ge n_0$ y $n\ge Q^2/(2M)$. Todas las constantes $C$ que siguen son independientes de $M,h,q$.

**Por la izquierda.** Tomemos $r=q-2Mh$ y $d=Mh$. Con velocidad $\chi$ tenemos $D\le Mh\,u/M^4$ y
$$
  0\le v(r)-v(q)-(r-q)\chi\le 2Mh\,u/M^4 .
$$
Basta integrar la diferencia de derivadas a la izquierda de $q$, acotada por la masa del intervalo de (C4) sin el extremo $q$. Así $E\le2Q/M$. Por (C2) el menor ganador inicial $I$ de $W_T(r;y_0)$ satisface $\mathbb E|I|\le C Q^2/M^2$.

Con la entrada de equilibrio a $q$ definimos
$$
 \begin{aligned}
   E_0&=g^q_I(0)+H_T(I,y_0)+q y_0-Tv(q),\\
   E_1&=g^q_{y_1}(T)-g^q_n(0)+q y_0-Tv(q).
 \end{aligned}
$$
La primera es una oferta y la segunda una lectura óptima. Se tiene
$$
 \mathbb E|E_0|+\mathbb E|E_1|+
 \mathbb E(W_T(q;y_1)-Tv(q))^+\le C Q/M .
 \tag{C5}
$$

En efecto,
$$
 E_0=g^q_I(0)+q I+W_T(r;y_0)-Tv(r)+
 T[v(r)-v(q)-(r-q)\chi]+(q-r)(y_0-\chi T-I).
$$
El incremento inicial cuesta $C\mathbb E\sqrt{|I|}$ por independencia de $I$ y la entrada. Cada término restante cuesta $C Q/M$ por las cotas anteriores. Por traslación $E_1$ domina una oferta de ley $E_0$, y está centrada por el flujo. Por último la media de $E_1$ dada la losa domina $W_T(q;y_1)-Tv(q)$, usando el ganador de la recta y la media del gradiente inicial. Esto prueba (C5).

**Por la derecha.** Para $0\le z\le3$ sea
$$
          J(z)=\frac{v(q+zh)-v(q)-zh\chi}{hu}.
$$
Es convexa, no decreciente y $J(2)\ge1$ porque en $[q+h,q+2h]$ la derivada a izquierda ha aumentado al menos $u$. Elegimos un máximo $s$ de $(3-z)J(z)$ en $[2,3]$. Con $R_0=J(s)$ se tiene
$$
       3-s\ge 1/R_0,\qquad R_0\ge1,\qquad
                  J(s+1/(2R_0))\le2R_0 .
$$
La última cota se obtiene comparando el producto con su máximo, pues el primer factor ha disminuido como mucho a la mitad. En el precio $p=q+sh$ con $\chi$ **sin cambiar** y $d=h/(2R_0)$, resulta $D\le2huR_0$. El techo afinado de (C2) da
$$
         \mathbb E|W_T(p;y_1)-Tv(p)|\le C M Q R_0 .
$$
Incluso con sólo el techo $C E$ se obtiene lo mismo tomando $d=h/(4M R_0)$. Por convexidad el incremento de $J$ a la derecha desde $s$ es entonces $\le R_0/(2M)$, y a la izquierda el defecto para calcular $D$ es no positivo.

Ambos pasos superan $1/T$ para $h$ pequeño pues $R_0\le6/u$ por Lipschitz.

Si algún ganador de la recta a $p$ hacia $y_1$ parte de $x\ge-Q^2$, su oferta da
$$
 W_T(p;y_1)\le W_T(q;y_1)+(p-q)(y_1+Q^2).
$$
En los centros la diferencia es
$$
 T[v(p)-v(q)]-(p-q)(y_1+Q^2)
     =M^2 Q R_0-(p-q)(y_1-\chi T+Q^2)
     \ge M^2 Q R_0-7Q .
$$
Por Markov y (C5) la probabilidad de ese ganador es $\le C/M$. Por la cota de $I$, la probabilidad de $I<-Q^2$ es $\le C/M^2$.

**Cruce.** Introduzcamos
$$
          Y=W_T(p;y_0)-W_T(p;y_1),\qquad
          Z=g^q_0(0)-g^q_n(0)-qn.
$$
Son centradas e independientes, la primera función de los relojes y la segunda de la entrada. Por Jensen y (C1),
$$
        \mathbb E(Z-Y)^+\ge\mathbb E Z^+
                 =\tfrac12\mathbb E|Z|\ge c\sqrt n .
$$
Fuera de los dos fallos anteriores la ruta de $I$ a $y_0$ se cruza con una óptima de la recta de precio $p$ a $y_1$. Por los saltos unitarios y la actualización de una sola columna hay encuentro. Al intercambiar continuaciones, con la entrada correspondiente a cada partida,
$$
  W_T(p;y_0)-p y_0+g^q_{y_1}(T)
      \ge W_T(p;y_1)-p y_1+g^q_I(0)+H_T(I,y_0).
$$
Así $Z-Y\le(p-q)n+E_1-E_0$. En el fallo basta Cauchy con las segundas normas de (C1) sin condicionar. Resulta
$$
      c\sqrt n\le3hn+C Q/M+C\sqrt{n/M}\le C'\sqrt{n/M}.
$$
Esto es imposible al fijar primero $M$ grande y después $h$ suficientemente pequeño. Queda probado (C4). No se usaron colas inferiores simultáneas ni una cota de fluctuación de equilibrio al precio móvil $p$.

El lado izquierdo de (C4) tiende a cero con $h$. Por la elección de los extremos de intervalo, el derecho habría conservado cualquier átomo en $q$. Por tanto $\mu$ no tiene átomos y $c(q)=v'(q)$ es continua. Para ver la duplicación, dividimos $[q,q+h]$ en $3M$ partes iguales, en orden de izquierda a derecha. Por (C4) en cada extremo inicial, la masa de la parte es a lo sumo $M^4$ veces la suma de la masa de $[q-h,q]$ y las partes anteriores. La operación cuesta un factor a lo sumo $(1+M^4)^{3M}$ para el total. Por reflexión,
$$
      \mu([q-h,q])\asymp\mu([q,q+h]).
 \tag{C6}
$$

**Variante con sólo edades finitas.** Para el cruce se puede reemplazar $g^q(0)$ por la recta evolucionada una edad $S$ y reanclada, independiente de la losa. Basta elegir $S$ arbitrariamente grande con $m_q(S+T)-m_q(S)\le Tv(q)+1$, posible por (1.8) e iteración si fallase para todos los $S$ grandes. En (C5) la media de $E_1$ sería $\le1$, absorbible pues $Q\ge M$. El piso de $Z$ lo da la variante sin logaritmo de la proposición 13, pues $n$ está fijo antes de elegir $S$. Esta opción sólo sustituye el uso del equilibrio en este cruce.

## 3. Escalas y covarianza en cortes deterministas

Escribimos $U(q,s)=\mu([q-s,q+s])$. Por (C6) las dos mitades de cualquier intervalo pequeño reciben cada una una fracción entre $\theta$ y $1-\theta$ de su masa, para $\theta>0$ fijo.

Al partir sucesivamente en dos los intervalos a cada lado del precio y al integrar las variaciones de $c$ quedan, para $0<s\le S\le s_0$ y ciertos $0<\alpha<1\le\kappa$,
$$
 \begin{aligned}
  C^{-1}(s/S)^\kappa&\le U(q,s)/U(q,S)\le C(s/S)^\alpha,\\
  |c(q\pm s)-c(q)|&\asymp U(q,s),\\
  v(q\pm s)-v(q)\mp sc(q)&\asymp s U(q,s).
 \end{aligned}
 \tag{C7}
$$
Para la última cota inferior basta la mitad exterior de la integral. La masa de radio fijo tiene mínimo positivo en el compacto. La inversa de $c$ es $R$ en estas direcciones. Si $u=U(q,s)$ y $s$ es suficientemente pequeño, el cambio de $R$ a distancia $u$ de $c(q)$ es $\le C s$, y a distancia $u/2$ es $\ge c_*s$. Para verlo basta (C7) en los radios $Cs$ y $c_*s$ eligiendo $C$ grande y $c_*$ pequeño. Al integrar $-g'=R$ se obtiene
$$
        g(c(q))-g(c(q)\pm u)\mp qu\asymp su .
$$

Para $T$ grande definimos $h=h_T(q)$, $B=\sigma_T(q)$ y $L=L_T(q)$ por
$$
            T h^2 U(q,h)=1,\qquad B=1/h,\qquad L=B^2=T U(q,h).
 \tag{C8}
$$
Aquí $B$ es una escala determinista. El producto que determina $h$ es continuo y estrictamente creciente. Por (C7), para $T\ge t$ grandes,
$$
 C^{-1}(T/t)^{1/(2+\kappa)}
   \le \sigma_T(q)/\sigma_t(q)\le C(T/t)^{1/(2+\alpha)} .
$$
En particular $B\to\infty$ y $L=o(T)$ uniformemente. Con $r=q$, $\chi=c(q)$ y $d=h$ en (C2)–(C3), se tiene $E\le2B$.

Para la recta y el tránsito estacionario la varianza es entonces $\le C B^2\le C'T^{2/(2+\alpha)}$. Esto prueba la mejora de potencia para el plano.

Precisemos el uso del ruido de Poisson. Sea $Y$ de (C3) y sea $\mathcal G$ la entrada. A $a$ fijo cualquier óptima queda en $|i-l_a|\le u E/d$ salvo fallo $\le C_p u^{-p}$, por resta de los dos controles de (C3). Contemos con $N$ las marcas en el conjunto determinista de esos sitios y tiempos, con $u\ge1$. Por (1.5)
$$
   \mathbb E[(Y-\mathbb E(Y\mid\mathcal G))(N-\mathbb E N)]
                        \ge T(1-C_pu^{-p}).
$$
En efecto la probabilidad de éxito a cada $a$ se integra en $da$. Se toma, por ejemplo, el redondeo de $l_a$ hacia abajo en los empates para asegurar su medibilidad. Insertar en el sitio de una óptima gana al menos uno al permitirle cobrar en su sitio, y todas las ganancias son no negativas. El conteo es independiente de la entrada y tiene varianza $\le C u T E/d$. Con $u$ fijo grande da
$$
             \mathbb E\operatorname{Var}(Y\mid\mathcal G)\ge c T d/E.
 \tag{C9}
$$
Con $d=h$ en (C8) resulta $B^4\ge c T$ y por sustitución $U(q,s)\ge c s^2$ para todo radio pequeño, tomando $T=1/(s^2U(q,s))$. Esta es también la última aplicación sin logaritmos de [135] §6.

Si se desea además la otra parte de (183), para $b\ge0$ y $x$ real sustituimos $Y$ en la covarianza por $(Y-x)^+\wedge(b+1)$. En $Y\in[x,x+b]$ cada inserción indicada vuelve a ganar uno en ese recorte. La cota inferior pasa a ser $T(\mathbb P(Y\in[x,x+b])-C_pu^{-p})$. Por Cauchy,
$$
    \sup_x\mathbb P(Y\in[x,x+b])
       \le C_pu^{-p}+C(1+b)\sqrt{u E/(dT)} .
$$

Ninguna de estas cuentas necesita que el evento de confinamiento ocurra a la vez en dos cortes distintos.

## 4. Techos y oscilaciones de la semilla en la regla de pares

En lo sucesivo se fija $A_0<\infty$, $c=c(q)$ y $|y-x-cT|\le A_0 L$. Para $K=P$ de la regla de pares o $K=H$ de la clásica escribimos
$$
                 Z_K(x,y)=K_T^+(x,y)+q(y-x).
$$
Probaremos para toda norma fija y $1\le l\le L$,
$$
 \begin{aligned}
   \| Z_K(x,y)-Tv(q)\|_p &\le C_p B,\\
   \left\|\max_{|i-x|\le l}|Z_K(i,y)-Z_K(x,y)|\right\|_p+
   \left\|\max_{|j-y|\le l}|Z_K(x,j)-Z_K(x,y)|\right\|_p
                                            &\le C_p\sqrt l .
 \end{aligned}
 \tag{C10}
$$
Las constantes pueden depender de $A_0$. Todo el rango está en un compacto interior de velocidades por $L=o(T)$. En una caja de tamaño polinómico de pares en ese rango hay acceso simultáneo en ambas reglas salvo error exponencial en $T$, por las fronteras de Poisson. Se usará (1.2) en cualquiera de las dos reglas, con $4^m$ para la de pares, para acotar por $C_p(1+T)$ las normas crudas de los premios con piso allí.

Para $r$ en el compacto ampliado definamos
$$
  V_r(y)=\max_i\{P_T(i,y)+r(y-i)\}
    =\max\{W_T(r;y),W_T(r;y-1)+r-1\}-(r-1)^+ .
 \tag{C11}
$$
La identidad es (7.1). Por contracción del máximo, (C1) vale también para las oscilaciones de $V_r$, y (C2) para su altura centrada y sus orígenes, ajustando constantes.

En efecto si $i$ optimiza $V_r(y)$, en el lado derecho de (7.1) menos $rx'$ se alcanza el máximo sobre $x'$ en $x'=i$ para $r\le1$, y en $x'=i-1$ para $r\ge1$. Por la igualdad, $x'$ es un origen clásico hacia $y$ o $y-1$ al precio $r$. Esta observación vale para todo ganador incluso si $r=1$.

**Dos comparadores.** Para $b_0\le b\le s_0'/h$ con $s_0'$ pequeño fijo, tomemos $r_\pm=q\pm bh$, $u_b=U(q,bh)$. Por (C6)–(C7), reduciendo $s_0'$,
$$
 \begin{aligned}
 |c(r_\pm)-c|&\ge c_*u_b,\qquad
 U(q,h)\le C b^{-\alpha}u_b,\\
 U(r_\pm,h)&\le C b^{-\alpha}U(r_\pm,bh)\le C' b^{-\alpha}u_b .
 \end{aligned}
$$
En efecto el intervalo de centro $r_\pm$ y radio $bh$ cabe en el de centro $q$ y radio $2bh$. A $r_\pm$ usamos (C2) para $V$ con paso **$h$** y velocidad $c(r_\pm)$. El coste para los orígenes es $\le C_p(L+T U(r_\pm,h))\le C'_p b^{-\alpha}T u_b$. La separación determinista respecto de $x$ es al menos $c_*T u_b-A_0 L$. Por tanto, para $b_0$ grande, salvo probabilidad $\le C_m b^{-m}$ para todo $m$ fijo, todos los orígenes de $V_{r_+}(y)$ están a la izquierda de $x$ y los de $V_{r_-}(y)$ a la derecha. Basta Markov a orden mayor que $m/\alpha$.

En este éxito hay acceso en $(x,y)$ porque una de las dos rutas pasa por $x$ y se puede esperar allí hasta ese instante. Por Monge de $P$, para cualquier $j<y$ con acceso desde $x$,
$$
   P_T(x,j)-P_T(x,y)+q(j-y)
     \le V_{r_+}(j)-V_{r_+}(y)+bh |j-y|.
 \tag{C12}
$$
Para $j>y$ se usa $r_-$. El cruce de saltos opuestos de la regla de pares mejora la suma y por ello da el mismo sentido de desigualdad. Es un control unilateral, simultáneo en todos los destinos accesibles.

Para dos destinos prefijados a distancia $l\le L$ usamos (C12) con cada referencia, ampliando $A_0$ en uno. Por (C1), $bh l\le b\sqrt l$ y la probabilidad de fallo, el incremento compensado de $P^+$ tiene cola $\le C_m b^{-m}$ a nivel $2b\sqrt l$. Después de $b=s_0'/h$ se paga el suceso restante por Cauchy con los momentos crudos y $B\ge cT^{1/4}$. Más precisamente, su contribución a la norma $p$ es $\le C_{p,m}T B^{-m/(2p)}$, acotada para $m>8p$. Integrando hasta ese extremo resulta la norma $C_p\sqrt l$. Al invertir los relojes de la losa se traspone $P$ y se cambia $q$ por $-q$, con $c(-q)=-c(q)$ y las mismas escalas. Así vale la cota también en el origen. Para los máximos basta dividir en mitades sucesivas cada uno de los dos intervalos desde la referencia. En el nivel $k$, hasta llegar a unidades, el máximo de $O(2^k)$ incrementos de longitudes $\le C2^{-k}l$ cuesta $C_m2^{k/m}2^{-k/2}\sqrt l$ en norma $m>\max(p,2)$. Sumando y usando el margen ampliado se obtiene la segunda línea de (C10).

**Altura absoluta.** Tomemos un ganador $I$ de $V_q(y)$. Entonces $\|I-x\|_p\le C_p L$ y $\|V_q(y)-Tv(q)\|_p\le C_p B$. En acceso ya tenemos $Z_P(x,y)\le V_q(y)$.

Para el otro signo aplicamos (C12) **una sola vez desde $x$** en la losa traspuesta, con precios $-q\pm bh$. Salvo fallo $\le C_m b^{-m}$ se cumplen el éxito de los dos comparadores, $|I-x|\le bL$, y la cota $b^{3/2} B$ para cada oscilación de sus campos $V$ en ese radio, por (C1) y Markov. La desigualdad simultánea en los sitios accesibles se aplica en $I$, aunque la ventana $bL$ sea grande. Resulta
$$
      V_q(y)-Z_P(x,y)\le b^{3/2}B+b^2 B .
$$
No se ha condicionado la oscilación al valor de $I$. Integrando como antes con momentos de orden suficientemente alto se obtiene la primera línea de (C10) para $P$.

**Regreso a la regla clásica.** Por (7.1) aplicando piso cero a los dos lados,
$$
 |H_T^+(x,y)-P_T^+(x,y)|
 \le |H_T^+(x,y-1)-H_T^+(x,y)|
       +|P_T^+(x+1,y)-P_T^+(x,y)|.
 \tag{C13}
$$
El último término cuesta $C_p$ por lo recién probado. El primero también, por (5.3) y (5.1) a dos precios exteriores fijos, usando Cauchy y el cono en el fallo exponencial. No basta citar sólo la primera norma de (5.4). Para un máximo sobre $O(l)$ sitios el coste de los errores de (C13) en norma $p\ge2$ es $\le C_p l^{1/p}\le C_p\sqrt l$. Así (C10) vale para $H$. En cajas de $O(L^2)$ pares, el máximo error dividido por $B$ tiende a cero en toda norma fija usando un orden auxiliar $>4$ suficientemente grande.

**Excesos a distancia.** En coordenadas $i/L,(j-\lfloor cT\rceil)/L$ consideremos dos celdas unidad de índices enteros $a,b$ para partida y llegada, respectivamente. En ellas sin piso, para $K=H,P$,
$$
 \left\|\left(\sup_{i,j}\{ K_T(i,j)+q(j-i)-Tv(q)\}/B
                         +|b-a|\right)^+\right\|_p\le C_p .
 \tag{C14}
$$
En efecto se elige la recta a $p'=q\pm h$ con el signo de $b-a$. En el premio corregido se gana $-h|b-a| L+O(B)$ por el desplazamiento y se paga $T[v(p')-v(q)-(p'-q)c]=O(B)$ por (C7). La lectura de la recta centrada en $Tv(p')$ tiene norma $C_p B$ por (C2), (C11) y $U(p',h)\le C U(q,h)$. Tomar el máximo en la celda de llegada cuesta el mismo orden por (C1). Se pueden ampliar las celdas en dos sitios con las mismas estimaciones.

## 5. El déficit medio de una semilla

Trabajamos en la regla clásica y escribimos $Z=Z_H$. Fijemos $m\in\mathbb Z$, $|m-cT|\le A_0 L$. Podemos recentrar exactamente en la velocidad de la semilla. En efecto para $q'=R(m/T)$ se tiene $c(q')=m/T$ y $|q'-q|\le C_{A_0}h$, pues por (C7) el cambio de $c$ en cualquiera de los sentidos al mover el precio $Ch$ es al menos $c_* C^\alpha U(q,h)$ para $C$ fijo grande. Las inclusiones de intervalos y (C7) en ambos centros dan $U(q',h)\asymp U(q,h)$. Por el factor cuadrático del producto en (C8) y monotonía en el radio, $\sigma_T(q')\asymp\sigma_T(q)$. Además, por convexidad,
$$
 0\le Tv(q)-qm-[Tv(q')-q'm]\le |q-q'|\,|m-cT|\le C_{A_0}B .
$$
Cambiar el precio de una semilla sólo añade una constante a la lectura. Para el piso podemos por tanto llamar $q$ al nuevo precio, usar sus escalas $B,L$ y suponer $m=c(q)T$ entero.

Sea $f(l)=\mathbb E Z(0,l)$. En $|l-m|\le L$ se tiene $|f(l)-Tv(q)|\le CB$ por (C10) y en el interior
$$
              2 f(l)\ge f(l-1)+f(l+1)-\epsilon_T,\qquad
                                 \epsilon_T=C e^{-dT}.
$$
En efecto se toman las filas $0,1$ y las columnas $l,l+1$ en Monge. La traslación da las tres medias. Con acceso vale la desigualdad sin error pues las correcciones afines se cancelan. En el fallo exponencial se paga por Cauchy con las cotas crudas.
Así $f(l)-\epsilon_T(l-m)^2/2$ es cóncava discreta, y sus diferencias adyacentes en la mitad central están acotadas en módulo por $CB/L=C/B$ usando las secantes hacia los bordes enteros. Al reponer la corrección cuadrática queda
$$
                 |f(m+s)-f(m)|\le C |s|/B\qquad (|s|\le L/4).
 \tag{C15}
$$

En equilibrio a ese precio sea $S_n=g_n^q(0)+qn$ y tomemos $n=\lfloor\delta L\rfloor$ para $\delta\in(0,1/4)$ fijo. La lectura $Y=g^q_m(T)+qm$ tiene media $Tv(q)$ y en acceso desde $0,n$ domina a
$$
                 \max\{Z(0,m), Z(n,m)+S_n\}.
$$
Al retirar el acceso la desigualdad de medias cuesta $\le Ce^{-dT}$ por Cauchy. El fallo es exponencial y las segundas normas son $O(T)$ por (C1), (C3) y (C10). Condicionando en la entrada, la media del máximo domina al máximo de las medias por independencia de los relojes. Por tanto
$$
 \begin{aligned}
 Tv(q)-f(m)&\ge\mathbb E\big[(S_n+f(m-n)-f(m))^+\big]-Ce^{-dT}\\
            &\ge c_*\sqrt n-Cn/B-Ce^{-dT}\ge d_0 B .
 \end{aligned}
 \tag{C16}
$$
Se usaron (C15), $\mathbb E S_n^+=\tfrac12\mathbb E|S_n|$ y (C1). Se fija primero $\delta$ suficientemente pequeño y después $T$ suficientemente grande. El argumento usa sólo dos ofertas sin condicionar en el ganador.

## 6. Reordenar los destinos en una misma losa

**Asociación.** Dos funciones crecientes de las marcas de Poisson están asociadas. Para comprobarlo en el caso acotado, condicionemos en los conteos de una partición temporal finita en cada columna de una caja.
Las medias condicionales crecen en esos conteos por adición de marcas uniformes independientes en cada celda. Esto vale también con los relojes exteriores sin observar. Para conteos independientes la asociación se obtiene por inducción condicionando en una coordenada y, en dimensión uno, promediando el producto de diferencias entre dos copias. Agotando por cajas y refinando particiones diádicas se pasa al límite en segunda media. Vale también para dos funciones decrecientes.

En particular, si $X_1,\ldots,X_k$ son funciones crecientes integrables de las marcas y $\widetilde X_1,\ldots,\widetilde X_k$ son independientes con las mismas marginales respectivas, para $a$ real
$$
        \mathbb E\Big(\sum_{j=1}^k\widetilde X_j-a\Big)^+
                    \le\mathbb E\Big(\sum_{j=1}^k X_j-a\Big)^+ .
$$
En efecto para $C=\sum_{j<k} X_j$ se tiene
$$
 \begin{aligned}
     \mathbb E(C+X_k-a)^+
        &=\int_{\mathbb R}\mathbb P(C>a-t,\ X_k>t)\,dt\\
        &\ge\int_{\mathbb R}\mathbb P(C>a-t)\mathbb P(X_k>t)\,dt
          =\mathbb E(C+\widetilde X_k-a)^+ .
 \end{aligned}
$$
La identidad cuenta la longitud del intervalo $(a-C,X_k)$ cuando es no vacío. Para el último término se toma $\widetilde X_k$ independiente de toda la losa. Condicionando en él se repite el argumento a $k-1$ con umbral $a-\widetilde X_k$, sucesivamente hasta dejar todos los sumandos independientes. No se necesita signo de los $X_j$ ni continuidad de sus leyes.

**Un itinerario fijo.** Sea $k\ge2$ un entero fijo y sean $x_0=x_k=0$, $x_1,\ldots,x_{k-1}$ enteros deterministas con $|x_j|\le A L$ para $A$ fijo. Se permiten repeticiones.
En la losa $[(j-1)T,jT]$ sea
$$
    Z_j(u,v)=H^+_{(j-1)T,jT}((j-1)m+u,jm+v)+q(m+v-u).
$$
La suma $S(\mathbf x)=\sum_{j=1}^k Z_j(x_{j-1},x_j)$ usa losas independientes. Cada sumando tiene la ley de $X_j=Z(x_{j-1},m+x_j)$ en la **misma** losa $[0,T]$, por traslación. Estas $X_j$ son crecientes pues siempre se pueden omitir las marcas añadidas. Pongamos $D_0=\mathbb E|Z(0,m)-f(m)|$. Se cumple
$$
        \mathbb E\big[(S(\mathbf x)-k f(m))^+\big]
                        \le kD_0+C_{k,A}e^{-dT}.
 \tag{C17}
$$
En efecto tras la comparación de asociación basta tomar la suma de $X_j$. Las filas $x_{j-1}$ y las columnas $m+x_j$ son el mismo multiconjunto salvo traslación por $m$. Al ordenar las filas, cada inversión de dos columnas se puede eliminar por Monge sin disminuir la suma. Se incluyen empates de filas o columnas con igualdad. Por tanto
$$
          \sum_{j=1}^k X_j\le\sum_{j=1}^k Z(x_{j-1},m+x_{j-1})
$$
si hay acceso en los $k^2$ pares de esas filas y columnas. En acceso coinciden los núcleos con piso y sin él. En su complemento no usamos Monge con piso. Todos los desplazamientos están a distancia $\le2A L=o(T)$ de $cT$. Así el fallo tiene probabilidad $\le C_k e^{-dT}$ y el coste de la suma con piso en él se absorbe por Cauchy con la segunda norma $O_k(T)$ reduciendo $d$. Las $k$ diagonales tienen la misma ley que $Z(0,m)$ y basta la desigualdad triangular. Esto prueba (C17).

**Del itinerario fijo al óptimo.** Sea $\Theta=1/(2+\alpha)<1/2$. Por (C10) y acceso, con probabilidad $\ge 7/8$ existe una ruta de $0$ a $km$ de duración $kT$ y premio más $qkm$ al menos
$$
                   kTv(q)-C k^\Theta B .
$$
En efecto $\sigma_{kT}(q)\le C' k^\Theta B$ y la velocidad sigue siendo $c$. Fijamos ahora $k$ grande con $Ck^\Theta\le d_0 k/4$, antes de tomar $T$ grande. Toda ruta de ese premio, usando $0$ como origen en la recta de precio $q$, satisface $|X(jT)-jm|\le A L$ para $j=1,\ldots,k-1$ salvo fallo de probabilidad $\le1/8$ al elegir $A$ grande según $k$. Basta (C3) a duración $kT$ y paso $h_{kT}(q)$ en esos cortes deterministas, por Markov y unión. El origen de la recta tiene altura cero y el centro de cada corte es exactamente $jm$. Así con probabilidad al menos $3/4$ hay algún itinerario en la caja con
$$
               S(\mathbf x)\ge kf(m)+3d_0 kB/4
$$
por (C16), cortando la ruta y usando que el máximo de cada tramo con piso domina al premio de la ruta en él.

Para aplicar (C17) basta una malla con cardinal independiente de $T$. Partimos los enteros de $[-A L,A L]$ en intervalos de diámetro $\le\eta L$, $0<\eta<1/2$ fijo y $T$ grande. Usamos a lo sumo $C_A/\eta$ intervalos y un representante común por intervalo, con $0$ para el que contiene al cero. Denotamos la proyección por $\Pi$. En cada losa y para $p>4$,
$$
 \left\|\max_{|u|,|v|\le A L}
         |Z_j(u,v)-Z_j(\Pi u,\Pi v)|\right\|_p
                   \le C_{A,p}\eta^{1/2-2/p}B .
$$
En cada rectángulo de intervalos se divide por mitades en ambas coordenadas hasta unidades. En el nivel $l$ se pagan $O(4^l)$ incrementos de longitud $\le C2^{-l}\eta L$ en una coordenada cada vez. Por (C10) con margen $2A+2$ la norma de su máximo cuesta $C_{A,p}2^{2l/p-l/2}\sqrt{\eta}B$. Se suma en $l$ y se toma el máximo sobre $O_A(\eta^{-2})$ rectángulos.

Fijemos $\eta$ pequeño según $A,k,d_0$, de modo que la suma de los $k$ errores no supere $d_0 kB/4$ salvo fallo $\le1/4$. La proyección es la misma en las dos puntas de cada corte y conserva $x_0=x_k=0$. Para los itinerarios de la malla queda
$$
       \mathbb P\left\{\max_{\mathbf x\ {\rm de\ malla}} S(\mathbf x)
                         \ge kf(m)+d_0 kB/2\right\}\ge1/2 .
 \tag{C18}
$$
No hace falta que las rutas redondeadas sean accesibles. Se usan los mismos núcleos con piso en (C17) y en (C18). La esperanza del máximo de las partes positivas sobre $k f(m)$ es entonces $\ge d_0 kB/4$. Por (C17) está acotada por
$$
        (C_A/\eta)^{k-1}\big(kD_0+C_{k,A}e^{-dT}\big).
$$
Así $D_0\ge d' B$ para $T$ suficientemente grande, con $d'>0$ uniforme. Por triangularidad $\mathbb E|Z(0,m)-z|\ge D_0/2$ para todo $z$. Al deshacer el cambio de precio de §5 y trasladar, para $K=H$, y por (C13) también para $K=P$, se obtiene
$$
       \inf_{z\in\mathbb R}\mathbb E|Z_K(x,y)-z|
                     \ge d_{A_0} B\qquad (|y-x-cT|\le A_0 L).
 \tag{C19}
$$

## 7. El piso persiste al optimizar en la entrada

En el modelo clásico, en (C3) con $r=q$, $d=h$, $\chi=c$, sea $\mathcal G$ la información de entrada. Para cualquier $0<\gamma\le1/2$ en un conjunto de entradas de probabilidad $\ge1-\gamma$ se cumple
$$
      \inf_z\mathbb E(|Y-z|\mid\mathcal G)\ge d_\gamma B .
 \tag{C20}
$$
Esto cubre la recta y el tránsito en equilibrio. En general basta el control de entrada de (C3) en las normas fijas usadas allí y que se especifiquen constantes uniformes. Cambiar $l_0$ por $y-\lfloor cT\rfloor$ sólo traslada la lectura por una variable de entrada de norma acotada. La estimación condicional se entiende integrando en los relojes con el perfil fijo.

Escribamos $S_i=f_i-f_{l_0}+q(i-l_0)$ y $\mathbb E_0,\mathbb P_0$ a entrada fija. Por (C3), el control espacial de $S$ y Markov podemos fijar sucesivamente $C_1,A_1,C_2$ según $\gamma$ de manera que fuera de entradas de probabilidad $\le\gamma$ rijan las tres condiciones
$$
 \begin{aligned}
 \mathbb E_0|Y-Tv(q)|^2&\le C_1^2 B^2,\\
 \mathbb P_0\big(\sup_{|i-l_0|>A_1 L}\{H_T(i,y)+q(y-i)+S_i\}
                      \le Tv(q)-(C_1+1)B\big)&\ge1/2,\\
 \max_{|i-l_0|\le A_1 L}|S_i|&\le C_2 B .
 \end{aligned}
$$
Para la segunda condición se usa (C3) en $a=0$, pues una oferta exterior que alcance la barrera paga una penalización mayor que $A_1 B/8$. Se hace su probabilidad total menor que $\gamma/6$ y se aplica Markov a la probabilidad condicional. La primera y la tercera pueden costar $\gamma/3$ cada una.

Fijemos una entrada de ese conjunto y $b=\mathbb E_0Y$, con $|b-Tv(q)|\le C_1 B$. Partimos la ventana restante en a lo sumo $N_1=N_1(A_1,\delta)$ bloques de diámetro $\le\delta L$, con $\delta$ pequeño fijo. En cada bloque elegimos antes de los relojes un máximo $i_*$ de $S_i$ y formamos
$$
                   V=\max_{i\ {\rm del\ bloque}}(Z_H(i,y)+S_i).
$$
Difiere de $Z_H(i_*,y)+S_{i_*}$ en primera norma condicional a lo sumo $C_{A_1}\sqrt\delta B$, por (C10). Usando (C19) y fijando $\delta$ pequeño según $A_1$,
$$
   \mathbb E_0|V-b|\ge dB,\qquad
   \mathbb E_0\big[((b-V)^+)^2\big]\le C B^2 .
$$
En la segunda cota se entiende el segundo momento y basta la oferta de $i_*$. Además $\mathbb E_0(V-Y)^+\le C T e^{-cT}$ por el acceso simultáneo desde la ventana. En el fallo las ofertas espurias con piso son $\le CT$ por la cota de $S_i$, y para $Y$ usamos Cauchy y la primera condición.

Si $\mathbb E_0|Y-b|\ge dB/4$ ya hay piso. Si no, para $T$ grande $\mathbb E_0(V-b)^+\le dB/3$ y por tanto $\mathbb E_0(b-V)^+\ge dB/2$ en todos los bloques. Con $d_1=\min(1,d/4)$, separar el nivel $d_1 B$ y aplicar Cauchy da
$$
                   \mathbb P_0(V\le b-d_1 B)\ge d_2>0.
$$
Los sucesos de los bloques y el de exclusión exterior son decrecientes en los relojes. Por asociación a entrada fija su intersección tiene probabilidad al menos $d_2^{N_1}/2$, reduciendo $d_2\le1$. En ella $Y\le b-d_1 B$, pues las ofertas genuinas están bajo las que tienen piso y $Tv(q)-(C_1+1)B\le b-d_1B$. Con esto $\mathbb E_0|Y-b|\ge c_\gamma B$ y para cualquier $z$ se tiene $\mathbb E_0|Y-z|\ge\mathbb E_0|Y-b|/2$. Queda probado (C20).

Al integrar, por (C3), (C10), (C19) y (C20) para las tres lecturas de [089] §1,
$$
 \begin{aligned}
   \|Y-Tv(q)\|_p&\le C_p B,\\
   \inf_{b\ \mathcal G\text{-medible}}\mathbb E|Y-b|&\ge d B,\\
   d^2 B^2\le \mathbb E\operatorname{Var}(Y\mid\mathcal G)
               &\le\operatorname{Var}Y\le C B^2 .
 \end{aligned}
 \tag{C21}
$$
Para la semilla se entiende $Y=Z_H(x,y)$ y $\mathcal G$ trivial. Todo límite subsecuencial al centrar por la tangente y dividir por $B$ es no degenerado, con convergencia de los momentos de orden fijo, por ajuste e integrabilidad uniforme. La identidad $B^3/T=U(q,h)/h$ de (C8) precisa el paso que todavía hace falta para el orden exacto $T^{2/3}$.

## 8. Dependencias y alcance

* Para (C4) bastan la estimación en segunda norma de la primera línea de (C1), el piso de primera media al precio $q$ y (C2) en primera media. El techo afinado de (8.3) es opcional. La prueba de (C2) por el capítulo 08 requiere además la norma espacial de (8.1). Si se usa $p=2$ allí es la de orden $16$. La ganancia de potencia y la duplicación se obtienen juntas, sin la prueba separada de (610).
* El papel de [030]–[031] y [032] §1 en (609) queda sustituido por el capítulo 08 §§1–4. De [032] §2 sólo subsiste la idea de covarianza, probada aquí en cada corte antes de integrar. Para [089] bastan el origen y los comparadores, además de la covarianza para (624). Incluso sin (624) se pueden usar las potencias de §3 debidas a (C7) en los restos de momentos de §4, aumentando los órdenes auxiliares. Para §§5–6 bastan $B\to\infty$ y $L=o(T)$ junto con la cota de crecimiento de la escala entre $T$ y $kT$. La cota de apoyo anterior a la activación se obtiene por (8.11) del capítulo 08 §5 con la norma espacial previa del capítulo 06 §4, (6.6), huella cbe9dd3ccd2a. Así se evita introducir (184) como requisito.

* Para [090] v1 §§1,3–5 las cotas (C10), (C13), (C14) y (C19) dan los insumos de una losa. En (651) se divide una conexión de duración $2mT$ en $2m$ tramos de duración $T$, con $m$ fijado antes del límite. Su premio corregido es $\ge-bB$ con probabilidad $\ge3/4$ para $b=Cm^{1/(2+\alpha)}$ por (C10) y acceso. En (C3) para la recta, duración $2mT$ y paso $h_{2mT}$, el sitio de origen prescrito es admisible. Por Markov y unión sobre los $2m-1$ cortes interiores se tiene con probabilidad $\ge3/4$ que para cualquier lista de ese premio mínimo los desvíos **en esos cortes** son $\le C_m L$, pues $\sigma_{2mT}\le C_m B$. El cambio de centro por redondear cuesta $O(m)$ sitios. La intersección basta para ese paso, sin controlar el continuo de cortes.
* En [091] v1 §§1–2 el insumo afín para cada trozo de duración fijada es (C14), reservando la mitad del descuento y sumando sobre las celdas de la punta libre, y los enlaces se pagan por (C10). La prueba posterior de (655) sí produce control simultáneo de tramos. Para [092] v1 §1 basta el origen de (C3) y en su §4 el diámetro de (668) se prueba allí con (656) ya disponible. No se debe atribuir a (C3) una afirmación de diámetro temporal antes de esa etapa.

La presente fuente es una propuesta de sustitución para revisión independiente. No utiliza resultados externos como caja negra. El argumento de §§5–6 se puede usar con el piso de (C1) obtenido sólo a edad finita mediante la variante de §2, eligiendo entonces una edad que produzca coste adicional de a lo sumo uno en (C16). Sólo se trasladan máximos con los mismos relojes de la losa o bajo las identidades en ley indicadas.

---

## Adenda posterior a la versión 1. Dos líneas para (C20) tras la ganancia de caja

15 de diciembre de 2026, Santiago. El cuerpo de §§1–8 conserva la huella 3cfc6adadad2. Si se posterga el piso de la recta y del tránsito hasta después de (640), se puede suprimir la demostración de §7. En [090] v1 §§1–6, (640) usa el piso de semilla (C19), además de los techos (C2)–(C3), (C10), (C13), (C14), el control espacial y su argumento propio de contactos. En (651) se usa sólo el techo de momentos para la conexión puntual de duración $2mT$ y (C3) en los cortes de §8. En las prolongaciones se usa de nuevo el techo para la semilla. No se necesita (C20).

Por (C3) y Markov, en entradas de probabilidad $\ge1-\gamma$ la media condicional $b=\mathbb E_0Y$ es $\le Tv(q)+C_\gamma B$ con $C_\gamma$ fijo. Para la recta se toma $C_\gamma=0$ por (1.8). En cada una de esas entradas, (640) con nivel $C_\gamma+1$ aplicado únicamente a la oferta de $l_0$ hacia $y$ da
$$
 \mathbb P_0(Y\ge b+B)\ge p_\gamma>0,\qquad
 \inf_z\mathbb E_0|Y-z|\ge\tfrac12\mathbb E_0|Y-b|\ge p_\gamma B/2 .
$$
El premio de entrada de esa oferta se cancela exactamente al descontar $f_{l_0}$. La ley de los relojes de la losa es ordinaria a entrada fija. Con esto se recuperan (C20) y (C21).
