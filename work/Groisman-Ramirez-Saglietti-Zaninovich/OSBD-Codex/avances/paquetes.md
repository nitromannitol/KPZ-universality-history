# Paquetes ordenados y respuestas bilaterales

**Contraejemplo para una inferencia auxiliar.** La conmutación de diferencias de [objetivo.md](objetivo.md) (CambiarMarca) es una propiedad de toda lista de puntos, anterior a tomar normas en la expansión de Poisson. Los ejemplos de [bigrados_contacto.md](bigrados_contacto.md) §§1–2 no tienen esa conmutación. Construimos un proceso en relojes ordinarios de Poisson que la satisface, con simetrías exactas, sincronización por palabras, masas condicionales constantes, y exclusión de grados bajos como en §37. Pese a ello falla (CompararContactos) para $q=2$, e incluso para cualquier $q>1$ prescrito si se ajustan los parámetros. El proceso **no es OSBD**. En particular su regla permite que un grupo completo de sitios sea pivotal simultáneamente, y el costo cuadrático acotado corresponde a la suma de cuadrados individuales, sin una cota uniforme del cuadrado de la suma.

## 1. Un problema de selección en una palabra

Fijamos un entero $J\ge4$. Hacemos tender a infinito $k\ge2$ entero y ponemos
$$
              G=k^J,\qquad P=kG .
$$
Hay $P$ filas etiquetadas en $\mathbb Z/P$ con relojes ordinarios independientes de tasa uno en toda la recta temporal. Los $G$ grupos son las clases de las filas módulo $G$, de $k$ filas cada una. En esta nota $k$ es un tamaño, ajeno a la torsión de OSBD. En un intervalo acotado se puede cobrar una unidad por un paquete de $k$ marcas del mismo grupo en orden temporal. Se maximiza la cantidad de paquetes imponiendo que la última marca de cada uno sea anterior a la primera del siguiente. Se admite descartar marcas.

La regla óptima desde la izquierda cierra el primer paquete en cuanto algún grupo alcanza $k$ marcas, borra todos los contadores y procede del mismo modo. En efecto su primer final es el más temprano posible, lo cual deja disponibles todas las oportunidades de cualquier lista de paquetes posterior al primer final de esa lista. La regla desde la derecha es también óptima por inversión del tiempo. El máximo aumenta en cero o uno al insertar una marca, pues al retirar el paquete que la usa queda una lista válida en el ambiente original.

Los contadores de la regla hacia derecha constituyen un estado $n=(n_g)_{g=1}^G$ en $\{0,\ldots,k-1\}^G$. Dos grupos distintos $A,B$ dan una palabra de sincronización $A^k B^k$. En el primer bloque se produce un reinicio y al terminarlo sólo el contador de $A$ puede ser positivo. El segundo bloque reinicia todos los contadores al final. La palabra ocurre arbitrariamente lejos en cualquiera de los dos semiejes, por independencia en bloques disjuntos. Queda construido el estado $n^-$ desde el pasado y el estado $n^+$ desde el futuro, ambos al corte cero, con la misma ley, independientes, sin aleatoriedad suplementaria.

En un intervalo finito con corte interior la cantidad óptima es la suma de los dos máximos en las partes más
$$
                   \mathbf1_{\{\max_g(n_g^-+n_g^+)\ge k\}} .
$$
Aquí los contadores arrancan en los extremos respectivos. En efecto sólo un paquete puede cruzar el corte. Para mejorar la suma es necesario conservar la cantidad óptima de paquetes enteros en cada parte. La regla desde la izquierda termina el último paquete entero lo más temprano posible, y la de la derecha deja libre el tramo inicial más largo. Por tanto un paquete que cruce se puede agregar exactamente bajo la condición indicada.

La respuesta en la fila $i$ al insertar una marca al corte, para $g(i)$ su grupo, es así
$$
      p_i=\mathbf1_{\{\max_g(n_g^-+n_g^+)< k,\
                        n_{g(i)}^-+n_{g(i)}^+=k-1\}}.
 \tag{ContactoPaquete}
$$
Basta aumentar los extremos de la ventana más allá de dos palabras de sincronización, una de cada lado, para obtener esta fórmula en los estados bilaterales. Para una lista de adiciones en tiempos distintos se escoge la misma ventana con ambas palabras exteriores a toda la lista. La diferencia mixta del máximo en esa ventana es la diferencia en todos los puntos salvo uno de la respuesta en el distinguido, **cualquiera sea el punto elegido**. Esto da (CambiarMarca) trayectoria por trayectoria para toda lista sin simultaneidades. La construcción es equivariante por traslación temporal, rotación de filas y reflexión simultánea de tiempo y espacio.


## 2. Masas y concentración de la respuesta

Cada grupo recibe un reloj de tasa $k$. Desde el estado nulo sea $\tau$ el tiempo del primer reinicio. Es el mínimo de $G$ tiempos independientes para $k$ llegadas a tasa $k$. Su media está entre constantes positivas absolutas para $k$ grande a $J$ fijo. En efecto $\mathbb E \tau\le1$ por un solo grupo, mientras
$$
      \mathbb P(\tau\le1/2)
             \le G\mathbb P(\operatorname{Pois}(k/2)\ge k)=o(1).
$$
Escribimos $V=1/\mathbb E\tau$. Con $N(t)$ los conteos sin reiniciar a partir de tiempo cero en los grupos, la ley estacionaria $\pi$ de los contadores cumple
$$
          \pi(\phi)=V\,\mathbb E\int_0^\tau \phi(N(t))\,dt .
 \tag{CicloPaquete}
$$
La medida de la derecha anula el generador por compensación hasta $\tau$, dado que el estado reiniciado es de nuevo cero. Su masa es uno y la palabra de sincronización da unicidad. La intensidad de reinicios es $V$ porque en el ciclo hay uno, o por la misma compensación aplicada al conteo de reinicios.

Definimos $u_i(n)=\mathbb E[p_i\mid n^-=n]$. La fórmula (ContactoPaquete) y (CicloPaquete) dan
$$
      u_i(n)=V\int_0^\infty
            \mathbb P\{\max_g(n_g+N_g(t))<k,\
                   n_{g(i)}+N_{g(i)}(t)=k-1\}\,dt.
 \tag{TasaPaquete}
$$
En particular $u_i(n)/V$ es la probabilidad de que el primer reinicio desde $n$ ocurra en la fila $i$, por compensación de las marcas de esa fila. Por ello
$$
       \sum_i\mathbb E[p_i\mid N^-]
          =\sum_i\mathbb E[p_i\mid N^+]=V,\qquad
       \mathbb E p_i=V/P,\qquad
       \mathbb E\sum_i p_i^2=V ,
$$
donde $N^\pm$ son todos los relojes a un lado del corte. Las dos masas coinciden por simetría. Al ser los $u_i$ iguales en cada grupo, $u_i\le V/k$. Afirmamos que
$$
       \boxed{\displaystyle
       \frac{c}{k^2}\le D:=\mathbb E\sum_i u_i^2
                      \le\frac{V^2}{k}.}
 \tag{MasaPaquete}
$$

Para la cota inferior sea $r(n)=k\sum_g\mathbf1_{\{n_g=k-1\}}$, la tasa de reinicio desde $n$, y sea $L(n)$ el tiempo medio hasta el reinicio desde ese estado. Tenemos $\pi(r)=V$. En las filas de los grupos con contador $k-1$, (TasaPaquete) da $u_i=V L(n)$. Por Cauchy–Schwarz
$$
          D\ge V^2\pi(r L^2)\ge V\,\pi(rL)^2.
$$
Para acotar $\pi(rL)$ pedimos que desde el instante de observación aún falte al menos $1/k$ para reiniciar. Con
$$
   a_j(t)=\mathbb P(\operatorname{Pois}(kt)=j),\qquad
   F(t)=\sum_{j=0}^{k-1}a_j(t),\qquad
   f(t)=kG a_{k-1}(t)F(t)^{G-1},
$$
$f$ es la densidad de $\tau$. Por (CicloPaquete) y la independencia de los incrementos,
$$
   \pi(rL)
   \ge \frac Vk\int_0^\infty kG\, a_{k-1}(t)e^{-1}
                                      F(t+1/k)^{G-1}\,dt.
$$
En efecto un grupo marcado debe seguir con sus $k-1$ llegadas hasta $t+1/k$ y los otros no haber llegado a $k$ hasta entonces. A $w=t+1/k\ge1/2$ el cociente $a_{k-1}(t)e^{-1}/a_{k-1}(w)=(1-1/(kw))^{k-1}$ está acotado inferiormente por una constante positiva para $k$ grande. La integral domina así una constante por $\mathbb P(\tau\ge1/2)$. Esto prueba (MasaPaquete).

## 3. Fracaso del minorante de dos tasas

Por la conmutación de §1 y el costo de §2, la demostración de [objetivo.md](objetivo.md) §§36.1–2 se aplica sin cambios. Con las dos tasas comunes $z,w$ en los dos semiejes y las mismas definiciones de $f_P,g_P,c_j$, se tienen (DosGrados) y (ContactoRuido), en particular
$$
       0\le D-f_P(1-u)\le V u,\qquad
       g_P(z,z)\le V.
$$
Dado $1<q\le2$ escribimos $d=(q-1)/q$ y elegimos $J\ge4$ de modo que $2/(J+1)<d$. Sobre $1-2P^{-d}\le z\le1-P^{-d}$ se cumple $f_P(z)\ge c' P^{-2/(J+1)}$ para $P$ suficientemente grande por (MasaPaquete). Por tanto
$$
       \sup_z \frac{g_P(z,z)}{P^{q-1}f_P(z)^q}
          \le C_q P^{2q/(J+1)-(q-1)}\longrightarrow0.
 \tag{FalloPaquete}
$$
La cota superior de (MasaPaquete) conserva $D=O(P^{-1/(J+1)})$. Verificamos a continuación que también se conserva la exclusión logarítmica de grados bajos de §37 de la nota principal.


## 4. Listas de inserciones y tasa de reinicios

Trabajamos con la regla desde el pasado y una lista determinista $Q$ de hasta $m=\lfloor k^{1/4}\rfloor$ inserciones en tiempos distintos. Se conservan todas las marcas ordinarias. Sea $\nu_Q$ la medida media de los tiempos de reinicio en la recta. Es la suma de una densidad $v_Q(t)$ acotada por $P$, por compensación de los relojes ordinarios, y átomos en los tiempos de inserción de masa total $b_Q\le m$. Probaremos el control mucho más preciso
$$
         \|v_Q\|_\infty\le C,\qquad b_Q\le C m/P,
 \tag{ReiniciosLista}
$$
uniforme en todos los tiempos y grupos de las inserciones, para $k$ suficientemente grande a $J$ fijo. Al inicio $\nu_\varnothing(dt)=Vdt$.

### 4.1. Costos de un intervalo entre reinicios

Desde un reinicio en $r$ hasta $t>r$ sea $c_g(r,t)$ el número de adiciones en el grupo $g$ estrictamente entre esos tiempos. Para $u=t-r$, las densidades de un primer reinicio ordinario en $t$ por una fila dada del grupo $g$ desde ese reinicio son
$$
      H_{g,Q}(r,t)=
      a_{k-1-c_g(r,t)}(u)
          \prod_{h\ne g}\mathbb P\{\operatorname{Pois}(ku)<k-c_h(r,t)\}.
$$
En efecto las cuentas acumuladas son no decrecientes antes del primer reinicio. La condición de estar justo a una marca del umbral en $g$ sin que ningún otro lo alcance es exactamente la escrita. También es la probabilidad de que una adición fija de $g$ en $t$ produzca el primer reinicio desde $r$. Sea $f_Q(r,t)=k\sum_g H_{g,Q}(r,t)$.

Hay una función $H_*(u)$ independiente de las listas con
$$
 \begin{aligned}
       H_{g,Q}(r,t)&\le H_*(u),\\
       \|H_*\|_\infty &\le C/G,\qquad
       \int_0^\infty (1+u)H_*(u)\,du \le C/P .
 \end{aligned}
 \tag{IntervaloPaquete}
$$
Para $u\ge1-k^{-1/3}$ se usa
$$
     a_{k-1-c}(u)/a_{k-1}(u)\le u^{-c}\le C
                          \qquad (0\le c\le m).
$$
Los otros factores son a lo sumo $F(u)$, por lo que basta $C f(u)/P$. Para $u<1-k^{-1/3}$ el conteo del grupo $g$ debería exceder su media en al menos $k^{2/3}/2$ y su probabilidad es $\le C e^{-c_* k^{1/3}}$ por Chernoff. Tomamos como $H_*$ la suma de $C f(u)/P$ y este error en $0\le u\le1$. Su integral ponderada tiene la cota indicada porque $\mathbb E\tau\le1$ y $P=k^{J+1}$. Para el supremo de $f$, si $u\ge1/2$ se tiene $a_{k-1}(u)=a_k(u)/u\le2(1-F(u))$, así que $f(u)\le Ck$ por $G(1-F)F^{G-1}\le1$. Antes de ese tiempo basta la cola de Poisson. Esto demuestra (IntervaloPaquete).

Condicionando en cada reinicio anterior y usando que las marcas ordinarias posteriores a él son frescas,
$$
       v_Q(t)=\int_{r<t} f_Q(r,t)\,\nu_Q(dr)
              \quad\text{para casi todo }t .
 \tag{RenovacionPaquete}
$$
En un tiempo de adición $t$ del grupo $g$ la masa atómica es la misma integral con $H_{g,Q}$ en lugar de $f_Q$. Estas fórmulas cuentan cada reinicio por su predecesor inmediato. Para fijar el argumento de parada en la construcción bilateral basta enumerar los reinicios a partir de un tiempo determinista, aplicar Markov fuerte en cada uno y luego retroceder ese tiempo al infinito en las sumas no negativas.


### 4.2. Agregar una marca después de todas las anteriores

Sea $Q'$ la lista $Q$ con la nueva marca a tiempo $t_0$ del grupo $g_0$, posterior a las demás. Escribimos $M=\|v_Q\|_\infty$. La nueva masa atómica $b=\nu_{Q'}(\{t_0\})$ satisface por (IntervaloPaquete)
$$
               b\le C(M/P+b_Q/G).
$$
Para $r<t_0<t$ los sumandos de $f_Q(r,t)$ de grupos distintos de $g_0$ no aumentan al pasar a $Q'$. Sólo el del grupo $g_0$ puede aumentar, y con costo a lo sumo $k H_*(t-r)$. Para $t_0<r<t$ ambos núcleos son $f(t-r)$, pues ya no hay adiciones. En consecuencia para $w>0$, la parte positiva $D_*(w)=(v_{Q'}(t_0+w)-v_Q(t_0+w))^+$ cumple casi en todas partes
$$
  \begin{aligned}
    D_*&\le R+ f*D_*,\\
    R(w)&=b f(w)+ k\int_{r<t_0} H_*(t_0+w-r)\,\nu_Q(dr),
  \end{aligned}
$$
con convolución sobre la semirrecta. El átomo en $t_0$ se cuenta una sola vez. Por (IntervaloPaquete), usando para la primera norma el primer momento de $H_*$ en el término de densidad,
$$
    \|R\|_\infty\le Ck(b+M/P+b_Q/G),\qquad
    \|R\|_1\le C(b+kM/P+kb_Q/P).
$$

La densidad $U=\sum_{j\ge1} f^{*j}$ de los reinicios desde uno ordinario tiene supremo $\le Ck$. En efecto en cada intervalo de longitud uno la cantidad media de reinicios es acotada. Tras el primero en entrar basta sumar los que ocurren en la siguiente unidad desde un reinicio, y la espera tiene probabilidad al menos $1/2$ de ser mayor que $1/2$ para $k$ grande. El número hasta dos esperas de ese tipo tiene media a lo sumo cuatro. Ahora $U=f+f*U$ y basta sumar los supremos de $f$ en intervalos unitarios. Hasta tiempo dos se usa $Ck$ y luego $f(u)\le kG\mathbb P(\operatorname{Pois}(ku)\le k)\le CkG e^{-c_*ku}$.

Iterando la desigualdad para $D_*$ obtenemos $D_*\le R+U*R$. El resto a orden $n$ tiende a cero en cada intervalo acotado por la cota $D_*\le P$ y porque la suma de $n$ esperas ordinarias independientes tiende a infinito. Por tanto
$$
 \|v_{Q'}\|_\infty
       \le M+C\{ k b + k^2 M/P+ k b_Q/G\}
       \le M+C\{ k^2 M/P+k b_Q/G\}.
$$
Como $P=kG$, se sigue
$$
      \|v_{Q'}\|_\infty+b_{Q'}
      \le (1+C k/G)(M+b_Q).
$$
Después de hasta $m$ adiciones el factor acumulado es acotado, pues $m k/G=o(1)$. Volviendo a la cota de $b$ resulta ahora $b_{Q'}\le(1+C/G)b_Q+C/P$, que da $b_Q\le C m/P$. Esto concluye (ReiniciosLista).


### 4.3. Admitir marcas en ambos semiejes

Para una lista de hasta $m$ inserciones en tiempos distintos y no nulos, sea $p_i(Q)$ la respuesta de la marca en cero en el ambiente modificado. Se tiene
$$
              \boxed{\displaystyle
                \sup_{i,Q:\,|Q|\le m}\mathbb E[Pp_i(Q)]\le C.}
 \tag{ListaPaquete}
$$
Para comprobarlo aplicamos (ReiniciosLista) hacia derecha con las adiciones del pasado y hacia izquierda con las del futuro. Sean $\nu^-,\nu^+$ las medidas medias de los reinicios, restringidas a sus respectivos semiejes. Para cada par $r<0<t$ se combinan las cuentas desde el reinicio en $r$ hasta cero y desde el reinicio en $t$ hacia atrás hasta cero. Los dos tramos ordinarios son independientes y su suma por grupo tiene ley $\operatorname{Pois}(k(t-r))$. La condición (ContactoPaquete) en las sumas exige ya que ninguno de los dos tramos haya reiniciado antes de llegar al corte. El contador de adiciones combinado es $c_g(r,t)$ de §4.1. Así, por la misma enumeración de reinicios usada en (RenovacionPaquete), ahora en los dos semiejes independientes,
$$
    \mathbb E p_i(Q)
        =\int_{r<0<t} H_{g(i),Q}(r,t)\,\nu^-(dr)\nu^+(dt).
$$
La parte de dos densidades se acota por $C\int_0^\infty uH_*(u)\,du\le C/P$. Las partes con una sola densidad cuestan en conjunto $O((m/P)/P)$ y la de dos átomos $O((m/P)^2/G)$ por (IntervaloPaquete). Esto da (ListaPaquete). Para listas mayores queda la cota trivial $P\le |Q|^{4(J+1)}$, de modo que incluso hay un control polinómico en el largo de una lista arbitraria.

## 5. Qué inferencia se descarta

Para $Z=Pp_i$ tenemos $\mathbb E Z(Q)^2\le CP$ con la misma restricción $|Q|\le m$ porque $p_i(Q)\in\{0,1\}$. Por tanto se cumplen las condiciones de (GradosNormalizados) en [objetivo.md](objetivo.md) §37.1, con $\|Z(Q)\|_{q'}\le C P^{1/q}$ para cada $q$ par fijo y $q'=q/(q-1)$. Como $m$ supera cualquier constante por $\log P$ para $P$ suficientemente grande, el razonamiento de §37.4 da para cada $\epsilon>0$ y algún $b_\epsilon>0$
$$
               \sum_{0\le j\le b_\epsilon\log P}c_j
                         \le C_\epsilon P^{-1+\epsilon}.
$$
En detalle elegimos primero $q$ con $2/q<\epsilon/3$ y luego $b_\epsilon$ con $2b_\epsilon\log(4eq)<\epsilon/3$. Para cada sitio se aplica la cota de grados a $Z$ proyectando sobre el pasado, se divide por $P^2$ y se suma sobre los $P$ sitios y los grados indicados. El factor logarítmico se absorbe para $P$ grande.

Así (FalloPaquete) es compatible con las identidades de grados, la conmutación de todas las inserciones, los costos de contacto de §36, (GradosLog) del anillo y aun (ListaPaquete). Hay restricciones geométricas importantes que no se conservan. Cada paquete selecciona $k$ marcas de un mismo grupo sin condición de que formen una trayectoria por sitios consecutivos. Si $p_i>0$, lo mismo vale para todas las filas de su grupo. En consecuencia
$$
       \mathbb P\{\textstyle\sum_i p_i>0\}\le V/k,\qquad
       \mathbb E\left(\sum_i p_i\right)^2\ge kV .
$$
En OSBD siempre hay una marca de aumento positivo en cualquier sitio ganador del máximo que define el contacto. Otra diferencia precisa aparece en la primera frecuencia de [objetivo.md](objetivo.md) §38.1. El núcleo de una lista de inserciones de este ejemplo no cambia si se gira cualquier sublista por $G$ filas, pues cada punto conserva su grupo. Con $\zeta=\exp(2\pi\mathrm i/P)$, la suma de giros de los puntos posteriores ponderada por $\zeta^d$ se anula, al agrupar $d$ por sus clases módulo $G$ y usar $\sum_{u=0}^{k-1}\zeta^{uG}=0$. Así $K_{l,a}^{(1)}$ es idénticamente nulo en el ejemplo. No queda decidido si la localización del conjunto de contactos y la regla de máximos, además de las identidades anteriores, fuerzan el exponente de la pregunta.


## 6. Variante con un solo sitio por grupo y un contacto siempre presente

La divergencia de los momentos de la suma en §5 puede evitarse para la parte que causa el exceso de $D$. Usamos ahora **un solo** reloj por grupo con tasa uno y requerimos $k$ marcas de ese reloj para cerrar el paquete. El período es ahora $P'=G=k^J$. Escribamos $p'_i,V',D'$ para sus respuestas, tasa y segunda norma de las tasas condicionales. Este proceso se obtiene exactamente de los $G$ grupos anteriores de tasa $k$ mirando sus conteos agregados en tiempo $t/k$ a tiempo nuevo $t$. La marca de prueba en el nuevo sitio equivale a una marca en cualquiera de los $k$ sitios de ese grupo. Las respuestas antiguas y ambas medias condicionales dependen sólo de los relojes agregados. Por tanto
$$
       V'=V/k,\qquad D'=D/k\ge c/k^3,\qquad
       \sup_{i,Q:\,|Q|\le m}\mathbb E[P'p'_i(Q)]\le C/k
$$
por (MasaPaquete) y (ListaPaquete), manteniendo el rango $m=\lfloor k^{1/4}\rfloor$. La simetría, la sincronización y (CambiarMarca) se conservan.

La suma de todas estas nuevas respuestas tiene incluso momento exponencial uniforme a un parámetro positivo fijo. Para verlo calculamos antes del cambio de tiempo en los $G$ grupos originales, probando una sola fila por grupo. Con $w=e^\lambda-1$ y $\lambda>0$ pequeño,
$$
 \mathbb E\left[\exp\left(\lambda\sum_{i=1}^{P'}p'_i\right)-1\right]
   = V^2\int_0^\infty u
    \left[(F(u)+w a_{k-1}(u))^G-F(u)^G\right]\,du .
 \tag{SumaPaquete}
$$
En efecto en la fórmula (CicloPaquete) para los dos estados independientes se integran dos duraciones cuya suma es $u$. Para dar una contribución positiva al lado izquierdo, en todos los grupos las cuentas sumadas deben ser menores que $k$, con lo que ya se respetan ambas condiciones individuales de ciclo. Cada grupo con cuenta conjunta $k-1$ aporta el factor $e^\lambda$. La independencia de los grupos a duraciones fijas da la fórmula.

Para $u\le1/2$ se tiene $G a_{k-1}(u)\le C G e^{-c k}$, que da un mayorante uniforme del integrando. Para $1/2\le u\le2$, $a_{k-1}(u)\le 2(1-F(u))$ como en §4 y se toma $w\le1/4$, de modo que $F+w a_{k-1}\le1$. Para $u>2$ se usa $F+w a_{k-1}\le (1+w)F\le(1+w)e^{-c_*ku}$ por Chernoff. Así (SumaPaquete) queda acotada uniformemente para $k$ grande.


Para conservar además un contacto siempre presente tomemos, **bajo las hipótesis de [objetivo.md](objetivo.md) §36 para la familia original**, sus respuestas $p_i^{\rm OSBD}$ en el período $P'$ con los mismos relojes y torsión entera a pendiente en el compacto. Definimos el ejemplo auxiliar
$$
                   \widehat p_i=p_i^{\rm OSBD}+p'_i .
$$
No se exige independencia de ambos sumandos. Se conservan la conmutación de todas las listas y las masas condicionales con $\widehat V=V_{\rm OSBD}+V'$. Además
$$
          \sum_i\widehat p_i\ge1,\quad
          \widehat V\le\mathbb E\sum_i\widehat p_i^2\le C_K,
   \qquad
          \left\|\sum_i\widehat p_i\right\|_q
              \le \left\|\sum_i p_i^{\rm OSBD}\right\|_q+C_q
                        \quad(q\ge1\text{ fijo}).
$$
La primera desigualdad usa un ganador del máximo de OSBD. La segunda usa integralidad y el costo de cada familia por separado. La tercera es Minkowski con (SumaPaquete). Así se pueden conservar también cualesquiera cotas uniformes de momentos de la suma ya demostradas para la familia original. La exclusión logarítmica (GradosLog) sigue por suma de cuadrados de proyecciones con factor dos, usando §5 para la nueva familia con $P'$.

Por no negatividad de las medias condicionales $\widehat D\ge D'\ge c/k^3$. Para $1<q\le2$ y $d=(q-1)/q$ se elige $J>3/d$. Entonces (EstabilidadContacto) para las respuestas auxiliares garantiza $\widehat f_{P'}(z)\ge c' (P')^{-3/J}$ en el mismo intervalo que en §3 con $P'$ en lugar de $P$. Por el costo total acotado,
$$
       \sup_z
       \frac{\widehat g_{P'}(z,z)}
            {(P')^{q-1}\widehat f_{P'}(z)^q}
       \le C_q (P')^{3q/J-(q-1)}
                     \longrightarrow0.
$$
Esto excluye también un argumento que añadiera a las propiedades abstractas de §5 la existencia de algún contacto en cada realización y cotas de momentos de la suma. El proceso auxiliar no exige que todos los aumentos provengan de **un mismo máximo** ni de caminos con los avances del modelo original. No se altera ni se estima aquí el valor de $D$ de OSBD.


## 7. Una potencia inicial arbitrariamente próxima a la del minorante

Ajustamos la construcción de §6 para dar una obstrucción sin usar OSBD como sumando y con un exponente inicial a elección. Fijados $1<q\le2$, $d=(q-1)/q$ y $0<d_0<d$, tomemos
$$
   d_0<\alpha<d,\qquad J=1/\alpha-1>1,\qquad
             G=\lceil k^J\rceil,\qquad P=kG.
$$
Las pruebas de §§1–4 y la primera parte de §6 sobre una sola carrera siguen siendo válidas con este $G$, tomando ahora $m=\lfloor k^{\min(1/4,(J-1)/2)}\rfloor$. En efecto basta que $G$ crezca polinómicamente, $m\le k^{1/4}$ y $mk/G\to0$ en la acumulación de §4.2. El rango permitido de inserciones sigue superando cualquier constante por $\log P$.

Dividimos las $P$ filas en $k$ poblaciones por residuos módulo $k$. Dentro de cada población de $G$ filas se aplica la carrera de §6 con un solo reloj por sitio y umbral $k$ en el mismo sitio. Se suma la cantidad de paquetes de las $k$ poblaciones. La respuesta $\bar p_i$ es la de la población que contiene a $i$ y las poblaciones son independientes. La suma es equivariante por rotaciones y por reflexión. La conmutación de las listas y las dos masas condicionales constantes se preservan. La tasa total es $\bar V=kV'=V\asymp1$ y se tiene $\mathbb E[P\bar p_i(Q)]\le C$ para $|Q|\le m$, por §6, así que sigue valiendo (GradosLog).

### 7.1. Momento exponencial uniforme

La integral de (SumaPaquete) cuesta de hecho $O(1/k)$. Para $u<1/2$ la diferencia de potencias allí es $\le C G e^{-c k}$ por el teorema del valor medio y para $u>2$ la estimación de §6 es suficiente. En $1/2\le u\le2$ escribimos $\widetilde F=(1+F)/2$. Por $w\le1/4$ tenemos $F+w a_{k-1}\le\widetilde F$, luego
$$
       (F+w a_{k-1})^G-F^G
           \le G w a_{k-1}\widetilde F^{G-1}
           =-\frac{2w}{k}\frac{d}{du}\widetilde F^G.
$$
Se usó $F'=-k a_{k-1}$. Integrando y luego multiplicando los momentos en las $k$ poblaciones,
$$
          \mathbb E\exp\!\left(\lambda\sum_i\bar p_i\right)
                    \le (1+C/k)^k\le e^C.
$$
En particular la probabilidad de que haya algún contacto está acotada inferiormente por una constante positiva, por Cauchy–Schwarz y $\bar V\ge1$. Aquí no se exige que exista uno en cada realización.

### 7.2. Probabilidad de que gane la misma fila en dos continuaciones

Volvemos a una sola población en las unidades de tiempo de §§1–4, con tasa $k$ por cada uno de los $G$ grupos. Escribimos $w_g(n)$ para la probabilidad de que el próximo reinicio desde $n$ sea por el grupo $g$. Afirmamos que
$$
            \mathbb E_\pi\sum_g w_g(n)^2
                     \ge c (\log G)^{-3/2}.
 \tag{DosCarreras}
$$
El lado izquierdo es la probabilidad de que, desde un mismo estado estacionario, dos carreras con continuaciones frescas independientes elijan el mismo grupo.


Usamos (CicloPaquete), con período de observación transcurrido
$$
          t=u-\delta,\qquad
    u=1-\sqrt{2\log(8G)/k},\qquad
          1/\log G\le\delta\le2/\log G.
$$
Desde el inicio del ciclo hasta $t$ los relojes son comunes, y luego se completan por separado hasta $u$. Trabajamos con los conteos sin reiniciar. Para un grupo fijo $g$ pedimos
$$
       k-k\delta\le N_g(t)\le k-k\delta+\sqrt{k/\log G}.
$$
Este intervalo queda estrictamente por debajo de $k$ para $k$ grande. Su probabilidad es al menos $c/(G\sqrt{\log G})$. En efecto para cualquier entero $j$ de ese intervalo y $x=kt$, la fórmula de Stirling da
$$
 \mathbb P\{\operatorname{Pois}(x)=j\}
   \ge c k^{-1/2}\exp\big(-[j\log(j/x)-j+x]\big).
$$
Como $j\ge x$ se tiene $j\log(j/x)-j+x\le (j-x)^2/(2x)$ por integración de la segunda derivada. Aquí $j-x\le\sqrt{2k\log(8G)}+\sqrt{k/\log G}$ y $1/t=1+O(1/\log G)$, de modo que el exponente de costo es a lo sumo $\log(8G)+O(1)$. Basta sumar sobre los enteros indicados. En las dos continuaciones exigimos al menos $k\delta$ llegadas adicionales en ese grupo. Cada probabilidad es al menos una constante positiva, por la misma estimación de Stirling en los enteros entre $k\delta$ y $k\delta+\sqrt{k\delta}$.

En los demás grupos pedimos que en ninguna continuación se alcancen $k$ llegadas al llegar a $u$. Cada conteo final tiene ley de Poisson de media $ku$. Por Chernoff
$$
    \mathbb P\{\operatorname{Pois}(ku)\ge k\}
       \le \exp\{k(\log u+1-u)\}
       \le e^{-k(1-u)^2/2}=1/(8G).
$$
Por unión estas condiciones cuestan en conjunto a lo sumo $1/4$ de probabilidad de fallo y son independientes de las del grupo $g$. Garantizan junto con ellas que no hubo reinicio hasta $t$ y que el primero en cada continuación se debe a $g$. Los eventos para los distintos $g$ son disjuntos. Sumando y usando la longitud $1/\log G$ del rango de integración de (CicloPaquete) obtenemos (DosCarreras).

### 7.3. La segunda norma y el defecto de comparación

En una población de §7, tras volver al tiempo con relojes de tasa uno, $u'_i=(V/k)w_i(n)$ por (TasaPaquete) y el cambio de tiempo de §6. Por tanto, para la suma de las $k$ poblaciones,
$$
    \boxed{\displaystyle
        \frac{c}{k(\log G)^{3/2}}
        \le \bar D=k(V/k)^2\mathbb E_\pi\sum_g w_g(n)^2
        \le C/k .}
 \tag{EscalaPaquete}
$$
En particular $\bar D=O(P^{-d_0})$ y $P^d\bar D\to\infty$. Por (EstabilidadContacto) y la cota de segundo momento,
$$
   \sup_{1-2P^{-d}\le z\le1-P^{-d}}
       \frac{\bar g_P(z,z)}{P^{q-1}\bar f_P(z)^q}\longrightarrow0 .
$$
Se ha mantenido la conmutación de trayectorias en listas arbitrarias, con primer momento normalizado uniformemente acotado al añadir incluso una potencia pequeña de $P$ puntos. La estructura de las poblaciones no impone el acceso espacial de OSBD. En particular en los núcleos de una lista mixta puede haber una contribución sólo cuando todos los sitios pertenecen a la misma población, pues la variable total es aditiva entre poblaciones. Dentro de ella, permutar las filas conserva las leyes. Ninguna dependencia cinemática de las posiciones con los tiempos de viaje se ha incorporado en este ejemplo.


## 8. Por qué importa el intervalo entre dos puntos de la lista

En el ejemplo de §7 se puede ensayar también el criterio de [objetivo.md](objetivo.md) §38.1 que mide la primera frecuencia del giro relativo de las dos partes de una lista. Usamos la notación $K_{l,a}^{(1)}(\mathbf i;w)$ de allí para los núcleos de la lista en el ejemplo. Si $w_a\ge2k$ entonces
$$
              |K_{l,a}^{(1)}(\mathbf i;w)|\le 2^{l-1}e^{-c w_a}.
 \tag{GiroPaquete}
$$
A diferencia de §5, aquí no se anula por periodicidad la primera frecuencia de cualquier lista. Se utiliza que ha transcurrido tiempo suficiente para reiniciar la población bajo examen.

En efecto se distingue como marca de prueba la última de la lista. Para cada giro $d$, $K_l$ es una suma alternada de $2^{l-1}$ esperanzas del indicador de la respuesta de esa marca con un subconjunto de las demás adiciones. Agrupamos los giros por residuos módulo $k$. Dentro de una clase la última marca siempre pertenece a la misma población. En cada sumando fijamos la historia hasta el extremo izquierdo del intervalo de largo $w_a$, incluida la posible adición en ese extremo. El estado de la población de la última marca no depende del giro. Las adiciones en las otras poblaciones se pueden ignorar.

Durante el intervalo abierto no hay adiciones a los relojes ordinarios. Si se produce algún reinicio en la población de interés, condicionamos en el instante del primero. Desde él los nuevos relojes son frescos, con estado inicial nulo. La esperanza de la respuesta final en este caso es la misma en todos los giros de la clase, pues modificar $d$ en un múltiplo de $k$ sólo permuta las filas de esa población en todas las adiciones posteriores y en la marca de prueba. El factor $\zeta^d$ de §38.1 suma cero en cada clase. Por tanto sólo queda el costo de no haber reiniciado durante el intervalo. Su probabilidad condicional es a lo sumo $\mathbb P(\operatorname{Pois}(w_a)<k)\le e^{-c w_a}$, ya que $k$ marcas de una sola fila fijada fuerzan al menos un reinicio. La respuesta es a lo sumo uno y se obtiene (GiroPaquete).

En particular, para $P^{4/3}\le T\le P^{3/2}$, la suma de (ListasSeparadas) del mismo §38 con todos los grados $1\le l-1\le\sqrt P$ es a lo sumo
$$
   \sum_{2\le l\le1+\sqrt P}
            l P^l (3T)^{l-1}4^{l-1}e^{-2cT}
                    \le C e^{-cT}
$$
para $P$ grande. Se usó el volumen de la caja de distancias en lugar del simplejo y $\sqrt P\log P=o(T)$. Así un exceso de $D$ y la conmutación de inserciones por sí solos no fuerzan una primera frecuencia significativa a través de una separación temporal larga. En OSBD, (ListasSeparadas) usa además la construcción de dos elevaciones en el récord de fallo de presión.

