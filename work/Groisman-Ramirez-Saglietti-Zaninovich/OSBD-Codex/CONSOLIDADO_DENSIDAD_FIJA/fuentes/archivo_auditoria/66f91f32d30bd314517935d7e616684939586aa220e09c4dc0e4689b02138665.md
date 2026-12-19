# Pérdida de movilidad en una losa corta

Consideremos cualquier sucesión de pendientes $r$ en el compacto, pasos $h\downarrow0$ y duraciones $T>0$ tales que, con $B=1/h$, $R=B^2$, $c=v'(r)$, $j=v(r)$,
$$
                     T w_h(r)/R\longrightarrow0 .
 \tag{Corto}
$$
Se permite que $T$ cambie arbitrariamente. En particular para cada entero $N$ fijo, desde cierto índice dependiente de $N$ se puede usar (Escala-propia) hasta $NT$, con las mismas constantes para todos los $N$. Pondremos $m=\lfloor cT\rfloor$. Todos los enunciados asintóticos de este capítulo se refieren a estas sucesiones.

## Una conexión de costo pequeño hacia una celda

Para cualesquiera $\delta,\epsilon>0$ fijos se tiene
$$
 \mathbb P\{\exists\pi\text{ desde tiempo cero a }(y,T),\
                |y-m|\le\delta R,\ Z_r(\pi)\ge-\epsilon B\}
                      \longrightarrow1 .
 \tag{Celda-corta}
$$
Las filas iniciales son libres y se permite trasladar la celda por cualquier entero.

Si la ausencia costara probabilidad al menos $p>0$ por una subsucesión, tomemos $N$ losas consecutivas. Por (Escala-propia) hay con probabilidad $\ge9/10$ un camino de toda la duración, de precio corregido $\ge-D B$, confinado en $|i(u)-cu|\le D R$, para $D$ suficientemente grande independiente de $N$. En efecto, hacia $\lfloor cNT\rfloor$ usamos un óptimo del equilibrio. La desviación lateral y la parte negativa del tránsito se controlan con esas unidades. Para retirar la entrada usamos (Difusivo) en el radio ya fijado y aumentamos $D$ al final. Por (Franja) a ambas orientaciones y (Local-exacto), con probabilidad $\ge9/10$ todos los prefijos y sufijos dentro de esa franja, anclados respectivamente en las épocas cero o $NT$, tienen premio corregido $\le D' B$ para $D'$ fijo independiente de $N$.


Cubramos la sección final de cada losa con $k=k(D,\delta)$ traslaciones enteras de la celda. La ausencia en todas esas celdas de caminos de la duración de esa losa con precio corregido $\ge-\epsilon B$ tiene probabilidad al menos $p^k$ por asociación. En efecto las ausencias son decrecientes en los relojes, como en (Cerca), primero limitando las filas y después abriéndolas. Los eventos correspondientes a losas distintas son independientes. Fijemos $M$ con $M\epsilon>D+2D'$. Escogemos $N$ fijo tan grande que haya un bloque de $M$ ausencias consecutivas con probabilidad $>1/2$, usando grupos disjuntos. En ese bloque el camino largo ya elegido paga menos de $-M\epsilon B$ y los dos tramos restantes suman a lo sumo $2D'B$, lo que contradice la cota inferior en un evento de probabilidad positiva.

## Traslaciones repetidas

Por diagonalización podemos tomar en (Celda-corta) $\delta=\epsilon=\delta_i\downarrow0$, con $i$ el índice de la sucesión. En el éxito elegimos una trayectoria admisible en los relojes de la losa con una regla medible que se traslade con la celda. Sirve por ejemplo ordenar los orígenes por distancia a cero para la celda de centro $m$, luego por índice, y desempatar por las palabras de las trayectorias hacia los posibles destinos, mediante (Palabras). Para una traslación se traslada también el punto de referencia. En el fallo asignamos los extremos $0,m$ antes de la traslación, sin exigir camino. Sea $D_i$ el origen así elegido antes de trasladar. Probaremos
$$
                            D_i/R\longrightarrow0
                    \quad\text{en probabilidad}.
 \tag{No-traslación}
$$

Usamos $k$ losas consecutivas con $k$ arbitrario fijo. El centro requerido al final es $x_k=km$. Buscamos en la última losa el camino hacia la celda trasladada a ese centro, usamos su origen como centro del corte anterior y repetimos. Denotando por $x_l$ estos centros en orden temporal,
$$
                  x_{l-1}=x_l-m+D_{i,l},\qquad
                  x_0=\sum_{l=1}^k D_{i,l}.
$$
Las variables $D_{i,l}$ son independientes con la ley de $D_i$. En efecto $x_l$ depende sólo de los relojes posteriores a $lT$ y la ley de la búsqueda condicional en ellos es la de la celda original tras corregir la traslación. También son independientes del perfil inicial ordinario.


Escribamos $S(x)=h_x(0)-h_0(0)+rx$ y $X^{(k)}=h_{km}(kT)-h_0(0)+rkm-jkT$. En el éxito de todas las búsquedas,
$$
            X^{(k)}\ge S(x_0)-k\delta_i B-\sum_{l=1}^k O_l ,
$$
donde $O_l$ es la máxima oscilación de la altura corregida por $r$ en radio $\delta_i R+1$ alrededor de $x_l$ al tiempo $lT$. En efecto, al final de cada losa se pasa de la llegada efectiva al centro usando el perfil de ese corte. No se ha supuesto una concatenación de caminos con un salto gratuito. Por la independencia de $x_l$ respecto de ese perfil y (Difusivo) se tiene $\mathbb E O_l\le C(\sqrt{\delta_i}B+1)$. A su vez $\|X^{(k)}\|_2\le C(B+\sqrt k)$ desde cierto índice, por (Escala-propia) y (Difusivo) para la corrección de redondeo de a lo sumo $k$ filas.

Por traslación y (Piso), en ambas orientaciones $\mathbb E S(x)^+\ge d\sqrt{|x|}-C$, usando el centrado. Condicionalmente en los relojes de las losas se puede aplicar esta cota en $x_0$ incluso con la indicadora del éxito. Tomando partes positivas en la desigualdad anterior se deduce
$$
 \limsup_i\mathbb E\left[\sqrt{|x_0|/R}\,
             \mathbf1_{\{\text{éxito de las }k\}}\right]\le C
                         \qquad(k\ge1),
$$
con $C$ independiente de $k$. La probabilidad de fallo tiende a cero para $k$ fijo. No se requiere integrabilidad uniforme de $S(x_0)$ en el fallo.


Para $k=1$ se obtiene ajuste de $D_i/R$. En cualquier límite $D$ se deduce por truncación acotada y convergencia de las leyes producto que $\mathbb E\sqrt{|D_1+\cdots+D_k|}\le C$ para copias independientes de $D$. Las leyes de estas sumas son ajustadas. Por ello sus funciones características $\phi(u)^k$ son equicontinuas en cero, acotando allí primero las sumas por una constante con error uniforme pequeño. Luego $|\phi(u)|=1$ en un entorno de cero, pues en un punto con módulo menor las potencias tienden a cero. De aquí $D$ es constante. Basta usar dos frecuencias de cociente irracional en ese entorno, para las que las exponenciales de módulo uno deben ser constantes. El ajuste de las sumas exige que sea cero. Esto demuestra (No-traslación).

## Exceso pequeño a todas las duraciones

Para cualquier sucesión $|z-r|\le h/4$,
$$
                       \|X_z(T)\|_1=o(B).
 \tag{Inmovilidad}
$$
En el éxito, de probabilidad tendiente a uno, el camino de (No-traslación) cumple $\Delta i=cT+o_{\mathbb P}(R)$ y
$$
    Z_z=Z_r+(z-r)(\Delta i-cT)
             -T(v(z)-j-(z-r)c)\ge-o_{\mathbb P}(B)
$$
porque $T h w_h=o(B)$. Sus puntas distan $o_{\mathbb P}(R)$ de cero y de $\lfloor v'(z)T\rfloor$, respectivamente. Ensayarlo con el equilibrio ordinario a precio $z$ cuesta en cada extremo $o_{\mathbb P}(B)$ por (Difusivo), primero sobre el máximo en un radio determinista $\eta R+2$ y después enviando $\eta$ a cero. La parte negativa de $X_z(T)/B$ tiende a cero en probabilidad, luego en primera norma por (Escala-propia) en segunda. Su media determina la del módulo por centrado.


Para toda celda determinista de radio $o(R)$ y cualquier centro entero, a precio $z$ la parte positiva del supremo de $Z_z$ para sufijos hacia dicha celda al tiempo $T$ es $o_{\mathbb P}(B)$. Se permiten todas las épocas iniciales entre cero y $T$ y todos los orígenes sin restricción espacial. En efecto iniciemos la lectura inversa con lista $A$ de precios $zi$ en esa celda sin efectuar recortes posteriores. Por (Difusivo) se tiene $V_z(A)=o(B)$, usando la altura corregida en el centro, de media cero. La prueba de (Lista-local) al plazo final $T$ da $\mathbb E|M_T|\le\mathbb E|X_z(T)|+o(B)$. Aplicamos Jensen y la desigualdad maximal de Doob a la parte positiva. Para prefijos desde la celda a tiempo cero se usa la inversión de listas con una fila adicional y error a lo sumo $|z|$. En ambos casos valen también los límites laterales en los cortes. Se usó la norma en $T$ para controlar el supremo, sin requerir por adelantado una tasa uniforme para (Inmovilidad).

El camino de costo pequeño ya obtenido tiene, con probabilidad tendiente a uno, sus dos puntas en celdas deterministas de radios $o(R)$ en torno a cero y $m$. En cualquier corte los dos precios corregidos a $r$ de prefijo y sufijo son por lo tanto $\le o_{\mathbb P}(B)$ simultáneamente. Como su suma es $\ge-\delta_i B$, los respectivos módulos son $o_{\mathbb P}(B)$. Para los prefijos se aplican además los dos mayorantes a precios $r\pm h/4$. Al restar se obtiene, para cada duración $u$,
$$
          (h/4)|i(u)-i(0)-cu|\le o_{\mathbb P}(B)+hT w_h(r)
$$
con un error común para todos los cortes.


En consecuencia existe una sucesión determinista $\eta_i\downarrow0$, con $\eta_iR\ge2$, tal que con probabilidad tendiente a uno existe un camino de duración $T$ que cumple en todos los cortes
$$
 \begin{aligned}
         |i(u)-cu|&\le\eta_iR,\\
         |Z_r(\text{prefijo})|&\le B,\qquad
         |Z_r(\text{sufijo})|\le B .
 \end{aligned}
 \tag{Barrera-corta}
$$
Se obtiene eligiendo una envolvente determinista que baja a cero para las desviaciones normalizadas. La existencia de esa trayectoria es medible en los relojes de su franja, aun cuando la construcción que justificó su probabilidad se sirvió de relojes exteriores.

## Precio prohibitivo de una conexión lateral

Consideremos celdas inicial y final deterministas de radio $o(R)$ con centros $a,b$ tales que $|b-a-cT|/R\to d>0$ finito. Para cada $L>0$ fijo,
$$
 \mathbb P\{\exists\,\pi\text{ entre esas celdas con } Z_r(\pi)\ge-LB\}
                       \longrightarrow0 .
 \tag{Cruce-costoso}
$$
Por traslación y redondeo podemos tomar $b=m$, $a$ entero, $|a|/R\to d$. En ese evento se tiene
$$
                    X_r(T)\ge S(a)-LB-o_{\mathbb P}(B)
$$
usando (Difusivo) para las oscilaciones en ambas celdas. El evento depende sólo de los relojes de la losa, independientemente de $S(a)$.

En ambas orientaciones $\mathbb P(S(a)>(L+1)B)$ tiene límite inferior positivo. En efecto $S(a)$ tiene la ley, salvo signo, de la suma centrada de $|a|$ gradientes. Para el test convexo Lipschitz $x\mapsto(x-L-1)^+$ sobre $S(a)/B$ aplicamos (Viaje) y (Poisson-cx) con el signo adecuado y tiempo $|a|/c$. A lo largo de cada subsucesión en la que $r$ converge, el error es $o(1)$ y el minorante tiende a la esperanza de ese test para una normal centrada de varianza $\lim d j/c>0$, por el límite normal de Poisson e integrabilidad uniforme. La segunda norma del test está acotada por (Difusivo). Por Cauchy–Schwarz y compacidad se obtiene la afirmación. Una probabilidad de conexión separada de cero daría por independencia una probabilidad separada de cero de que $X_r(T)>B/2$, contra (Inmovilidad).

