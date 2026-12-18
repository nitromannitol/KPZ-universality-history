# Regularidad de potencia de la velocidad

**Sin (CU).** Para todo intervalo compacto $K\subset(-\infty,r_*)$ existen $\alpha>0$ y $C<\infty$ tales que
$$
                    \boxed{\quad |v'(x)-v'(y)|
                                   \le C|x-y|^\alpha,\qquad x,y\in K .\quad}
 \tag{PotenciaV}
$$
Se trabaja con la ley ordinaria al usar equilibrios. La prueba combina [réplicas](replicas.md) y [franja](franja.md) con el conteo de velocidades extremas de [módulo estirado](estirado.md). Con [DifusivoLibre](difusivo.md) disponible, una comparación estacionaria permite sustituir tanto las prolongaciones por semilla como el control de los cambios de dirección al seleccionar la escala.

## 1. Una sucesión de ventanas que no se ensanchan

Ampliamos $K$ a un intervalo compacto interior $K'$ con margen positivo y extendemos $v'$ fuera de $K'$ de manera constante por cada lado. Escribimos $w_h(x)=v'(x+h)-v'(x-h)$ usando esa extensión y
$$
                     m(h)=\max_{x\in K}w_h(x),\qquad h>0.
$$
Si falla (PotenciaV), para $\alpha_i\downarrow0$ positivas menores que $1/2$ podemos elegir $s_i\downarrow0$ y $r_i\in K$ de modo que
$$
       w_{s_i}(r_i)=m(s_i),\qquad
       m(y)\le m(s_i)(y/s_i)^{\alpha_i}\quad(y\ge s_i).
 \tag{ElegirAncho}
$$
En efecto $\sup_h m(h)/h^{\alpha_i}=\infty$ por usar como centros los puntos medios de pares en $K$. Maximizamos sobre $h$ mayores o iguales a un umbral pequeño positivo, logrando un valor mayor que $i$. El máximo existe por continuidad y el comportamiento en infinito. Un maximizador tiende a cero por la cota $m\le1$. Se puede extraer para tener descenso estricto.


Suprimimos el índice y escribimos $r=r_i$, $s=s_i$. Tomamos $h=\eta_i s$ donde $\eta_i\to\infty$, $\eta_i^{\alpha_i}\to1$ y $h\to0$, por ejemplo $\eta_i=\min(e^{1/\sqrt{\alpha_i}},s_i^{-1/2})$. Ponemos
$$
 \begin{aligned}
       a&=v'(r-s),\quad b=v'(r+s),\quad w=b-a,\qquad
       c=v'(r),\quad j=v(r),\\
       B&=1/h,\qquad R=B^2,\qquad T=R/w .
 \end{aligned}
$$
Para todo $A\ge1$ fijo, $w_{Ah}(r)=(1+o(1))w$. En particular para $e=a,b$, $\xi=-1,1$ respectivamente y $z=r+\xi A h$,
$$
      v(z)-j-\xi Ah e\le o(1) A h w,\qquad
                     0\le j-re-g(e)\le s w=o(B/T).
 \tag{ExtremosPotencia}
$$
La primera cota se obtiene integrando la derivada hasta la pendiente exterior. La segunda usa el apoyo $r+\xi s$ y la oscilación de $v'$ en el intervalo interior. Los límites se toman a $A$ fijo.

Además existe $C$ independiente de $A$ tal que, para la sucesión suficientemente avanzada según $A$,
$$
              \sup_{|z-r|\le A h} U_z(T)\le C B .
 \tag{ZonaPotencia}
$$
En efecto, para $z$ en esa ventana y $k$ entero se tiene
$$
       w_h(z+kh)\le w_{(|k|+A+1)h}(r)
                     \le w\big((|k|+A+1)\eta_i\big)^{\alpha_i}.
$$
La suma con pesos $2^{-|k|}$ dividida por $w$ tiene límite superior a lo sumo tres, por convergencia dominada para cada $A$. Aplicando (AnchuraLocal) en un intervalo intermedio entre $K$ y $K'$ con la misma extensión queda (ZonaPotencia). Por (MomentoFranja), $w_h(r)\le2w$ y el control de los dos vecinos, se tienen también todas las normas fijas $O_p(B)$ para $X_r(t)$, $t\le T$. Para un desplazamiento entero $m$ a distancia $\le C_0 R$ de $ct$, el mismo control vale para la diferencia estacionaria centrada por $jt-rm$, sumando un incremento espacial por (DifusivoLibre).


## 2. Los premios en las listas de posiciones

Fijamos $e=a$ o $b$ y $N$ losas consecutivas de longitud $T$. Para la losa $k$, $0\le k<N$, y $n\in\mathbb Z$ usamos franjas de recta central $eu+nR$ a tiempo absoluto $u$. Para cada entero $l\ge1$, en la franja de radio $l R$ sean los cuatro máximos positivos de (FranjaLibre), para precios $r$ y $z=r+\xi A h$ y con el tiempo inicial o el final fijo en el extremo correspondiente de la losa. Todos están restringidos a esa losa. Por (ZonaPotencia) y (FranjaLibre), dividiendo cada uno por $\sqrt l\,B$ se tienen colas exponenciales uniformes. Sea $Y_{kn}$ el supremo en $l$ de la suma de los cuatro máximos dividida por $B l^{3/4}$. Entonces
$$
             \mathbb P(Y_{kn}>x)\le C e^{-d x},\qquad x\ge0 ,
$$
por la suma de $C e^{-d' x l^{1/4}}$ para $x\ge1$. Las familias de distintas losas son independientes. Las constantes son independientes de $A$ desde un índice de la sucesión que puede depender de $A$.

Con probabilidad tendiente a uno en $N$, para todo diádico $q\ge1$ y toda lista de enteros $n_0=0,n_1,\ldots,n_{N-1}$ de variación total a lo sumo $qN$, se cumple
$$
                        \sum_{k=0}^{N-1} Y_{k,n_k}^4
                                      \le C N\log^4(2+q).
 \tag{ListaPremios}
$$
En efecto la existencia de $m$ tiempos de esa lista con $Y>x$ tiene probabilidad a lo sumo
$$
    \binom Nm 2^m\binom{qN+m}m (C e^{-d x})^m
                  \le [C_1 q (N/m)^2 e^{-d x}]^m.
$$
Se cuentan únicamente los tiempos exigidos y los incrementos de los índices **entre esos tiempos** desde cero. La independencia requerida sólo es temporal. Para $j'\ge0$ entero tomamos $x=C_2\log(2+q)+j'$ y $m=\lceil N e^{-d j'/4}\rceil$. Con $C_2$ grande el corchete es $\le(2q)^{-1}e^{-d j'/2}$. Es sumable en $q$ diádico y $j'$, y la potencia $m$ lo hace tender a cero para cada pareja fija. Fuera de esa unión el número de excedencias es menor que $m$ y por tanto $\le N e^{-d j'/4}$. Sumar las cuartas potencias por niveles prueba (ListaPremios).

## 3. Variación mínima de un camino largo

Para cada $\mu>0$ fijo, en toda la sucesión suficientemente avanzada, con probabilidad tendiente a uno en $N$ existe un camino $\pi$ desde $(0,0)$ a $(\lfloor eNT\rfloor,NT)$ tal que
$$
 \begin{aligned}
 Z(\pi)&\ge-2sw NT ,\\
 Q&=\frac1N\sum_{k=0}^{N-1} D_k\le\mu,\quad
 D_k=R^{-1}\sup_{0\le u\le T}
                  |i(kT+u)-i(kT)-eu| .
 \end{aligned}
 \tag{VariarPotencia}
$$
Aquí $Z$ usa precio $r$ y duración de cada trayecto al que se aplica. Primero se fija $A$ grande a partir de $\mu$. La primera propiedad sola se obtiene por (PuenteForma) de [cruces](cruces.md) y (ExtremosPotencia), dado que $N$ crece a todos los parámetros fijos.

Para un camino de esos extremos tomamos $n_k$ entero más cercano a $(i(kT)-ekT)/R$. La variación de la lista es a lo sumo $(1+Q)N$. En cada losa cortamos en el extremo del desvío en módulo, empleando la marca en una sola de las piezas según el lado del corte. Como en (PartirExtremo) de [módulo estirado](estirado.md) se usa el precio $z$ en cada pieza con $\xi(\Delta i-e\tau)>0$, y $r$ en las otras, pues $\tau$ denota la duración de esa pieza. La suma de las partes positivas así escogidas es al menos $(R N Q-1)/2$ por los extremos globales y por los cortes en los desvíos máximos. Toda la losa se recorre en la franja de índice $n_k$ con $l_k=2+\lceil D_k\rceil$. Por (ExtremosPotencia),
$$
  \frac{Z(\pi)}{N B}\le
      \frac1N\sum_k l_k^{3/4}Y_{k,n_k}
              -\frac A2\left(Q-\frac1{RN}\right)+o(1) A .
$$
El primer término es $\le C(1+Q)^{3/4}\log(3+Q)$ por Hölder y (ListaPremios) con el siguiente diádico. Para $Q\ge\mu$ se puede tomar $A$ tan grande que ese término es $\le A Q/4$ uniformemente. Avanzamos en la sucesión y luego en $N$, usando $sw T/B=s/h\to0$. Queda excluido $Q\ge\mu$ para los caminos del primer requisito, lo que prueba (VariarPotencia).


## 4. Exceso pequeño en una tira delgada

Sea $P(\delta)$ la parte positiva del supremo de $Z$ en duración $T$ dentro de una tira de radio $2\delta R$ y velocidad $e$, con centro arbitrario y puntas libres. Entonces para algún $\lambda>0$
$$
        \lim_{\delta\downarrow0}\limsup_i
            \sup_{\text{centros},\,e}\log\mathbb E e^{\lambda P(\delta)/B}=0 .
 \tag{TiraPotencia}
$$
Basta probar la pequeñez uniforme de $\mathbb P(P(\delta)>\epsilon B)$ en esos límites para todo $\epsilon>0$, por (FranjaLibre) y (ZonaPotencia) con precio $r$. Fijemos como referencia dos filas enteras $x,y$ a tiempos cero y $T$, a distancia a lo sumo uno de los extremos de la recta central. En el equilibrio ordinario a pendiente $r$,
$$
           X=h_y(T)-h_x(0)+r(y-x)-jT
$$
está centrada y tiene segunda norma $\le C B$ por §1. De aquí $\mathbb P(X>\epsilon B/2)\le 1-d_\epsilon$ para algún $d_\epsilon>0$, como en [ventanas §3](ventanas.md).

Dentro de un radio $\alpha R$ de la recta central se ubican al menos $\lfloor c_1\alpha/\delta\rfloor$ traslaciones enteras de la tira de radio $2\delta R$ separadas en sus relojes para $\alpha>0$ pequeña fija, $\delta$ suficientemente pequeña y $i$ grande. El éxito de una a nivel $\epsilon B$ implica $X>\epsilon B/2$ salvo que la suma de las oscilaciones espaciales centradas a ambos tiempos, en radio $\alpha R+2$ de $x,y$, supere $\epsilon B/2$. En efecto la altura en la punta de llegada se minora usando la trayectoria exitosa y la altura de su partida. Por (DifusivoLibre) esas oscilaciones sumadas tienen primera norma $\le C(\sqrt\alpha B+1)$. Fijamos $\alpha$ suficientemente pequeña para que la excepción cueste $\le d_\epsilon/2$ a $i$ grande. De aquí la probabilidad de que fallen todas las tiras es al menos $d_\epsilon/2$. Los éxitos dependen sólo de los relojes en las tiras, de modo que son independientes y tienen la misma probabilidad. Hacer $\delta$ pequeña prueba (TiraPotencia).

## 5. Trayectorias en cada extremo

A cada $\epsilon,\delta>0$ fijos y cualquiera de las velocidades extremas, la probabilidad de que en la tira de radio $\delta R$ haya un camino de duración $T$ con $Z\ge-\epsilon B$ tiende a uno uniformemente en su centro.

Si hubiese una probabilidad de fallo $p>0$ como cota inferior en una subsucesión, tomemos $\eta>0$ con $4\eta<\min(\delta,1)$. Para un camino de (VariarPotencia) redondeamos ahora los centros a paso $\eta R$, manteniendo el centro anterior hasta que la posición lateral dista más de un paso y eligiendo entonces el centro más cercano. El mismo argumento de [velocidades §2](velocidades.md) deja variación de la lista en unidades del paso $\le3\mu N/\eta$, con una cantidad de listas de tasa logarítmica $o_{\mu/\eta\to0}(1)+o_{N\to\infty}(1)$. Fuera de un conjunto $E$ de a lo sumo $\mu N/\eta$ losas ($D_k>\eta$), la trayectoria está en la tira de su nuevo centro de radio $2\eta R$.

Para una lista fija, por traslación y la holgura entre los radios, hay al menos $pN/2$ fallos en esas $N$ tiras salvo probabilidad $e^{-d_p N}$. Además por (TiraPotencia) la suma de los máximos positivos en las $N$ tiras es a lo sumo $\epsilon p NB/16$ salvo probabilidad $e^{-d_{\epsilon,p}N}$ al elegir $\eta$ suficientemente pequeña. Ambas estimaciones son por Chernoff e independencia entre losas a lista fija. Tomando $\mu/\eta$ pequeño se mantienen con probabilidad tendiente a uno simultáneamente en las listas, y se tiene $\mu/\eta\le p/4$.

En $E$ volvemos a los centros de §3 a paso $R$. Como $\sum_{k\in E}l_k\le 3|E|+\mu N$ y $Q\le\mu\le1$, por (ListaPremios) y Hölder, el costo de la suma de las ganancias positivas en esas losas en unidades de $NB$ es $\le C(\mu/\eta)^{3/4}$. Esta cuenta vale simultáneamente para **todo** conjunto de excepciones admisible. Tomamos $\mu$ tan pequeña que cueste a lo sumo $\epsilon p/16$. Los parámetros se fijan en el orden $p,\epsilon,\delta$, luego $\eta$, después $\mu$ y finalmente $A$ en §3. Aunque $A$ dependa de $\mu$, la constante de (ListaPremios) es uniforme para cada elección desde un índice suficientemente avanzado. Quedan al menos $pN/4$ fallos que cuestan cada uno $\epsilon B$ fuera de las excepciones. El premio total en unidades de $NB$ es $\le-\epsilon p/8$, contradictorio con (VariarPotencia) pues $s/h\to0$. Esto demuestra la afirmación.

## 6. Contradicción por la longitud entre las dos filas de salida

Para cada $e=a,b$ tomamos $m_e=\lfloor eT\rfloor$ y
$$
             X_e=h_0(T)-h_{-m_e}(0)+r m_e-jT .
$$
Por §5, a cada $\epsilon,\delta>0$ fijos se puede usar una trayectoria hacia el entorno del destino cero desde el entorno de $-m_e$, de pérdida $\le\epsilon B$ y errores de posición $\le\delta R+1$, con probabilidad tendiente a uno. En ese suceso $X_e^-$ se paga por $\epsilon B$ y las dos oscilaciones espaciales de las puntas. En el fallo se usa la segunda norma $\le C B$ de §1. Por ello
$$
            \limsup_i \mathbb E|X_e|/B\le2\epsilon+C\sqrt\delta ,
$$
usando el centrado. Se concluye $\mathbb E|X_e|=o(B)$ para ambos extremos.

Al restar a destino común resulta $\mathbb E|S_n-rn|=o(B)$ con $n=m_b-m_a=R+O(1)$. Esto es imposible por (PisoLibre) y (DifusivoLibre) en cuarta norma, que por interpolación dan un piso uniforme $d\sqrt n$ en primera norma. Así queda demostrado (PotenciaV).

