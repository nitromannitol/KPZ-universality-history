# La oscilación de una entrada ordinaria en muchas escalas

Queremos que varios perfiles ordenados tengan simultáneamente una escala buena para comparar precios. Una cota en cada escala por separado deja abierta la posibilidad de que las excepciones de todas las escalas sean las mismas. Usaremos las franjas temporales disjuntas detrás del punto de observación. En la prueba se controla el costo de todas las escalas malas juntas, en el equilibrio de un solo parámetro.

## 1. Enunciado

Con (CU) a pendiente $\rho$ en un compacto interior, $c=v'(\rho)$, fijamos en un sitio y tiempo ordinarios
$$
              X_i=h_i(0)-h_0(0)+\rho i.
$$
Existe un entero $b\ge 4$, que se puede tomar tan grande como se quiera a partir de una constante del compacto, con la siguiente propiedad. Para $A,p>0$ fijos, $w$ entero positivo y $1\le m\le A\log w$, sea
$$
               r_j=b^j w,\quad t_j=r_j^{3/2},\quad
               O_j=r_j^{-1/2}\sup_{|i|\le 3r_j}|X_i|,
                           \qquad j=0,\ldots,m .
$$
Entonces
$$
      \mathbb P\left\{\sum_{j=0}^m O_j^{3/2}>C_{A,p,b}m\right\}
                         \le C_{A,p,b} e^{-pm}.
 \tag{OscilacionesJuntas}
$$
Las constantes son locales uniformes en la pendiente. En particular se puede pedir que al menos tres cuartas partes de los índices tengan $O_j$ acotada por una constante ajustada a $p$. No exigimos independencia para aplicar la afirmación a dos pendientes a la vez.

## 2. Cotas independientes por franja

Ponemos $t_{-1}=0$, $a_j=\lfloor-ct_j\rfloor$ para $-1\le j\le m$. La franja $j$ es $[-t_j,-t_{j-1}]$ con duración $\lambda_j t_j$, donde $\lambda_0=1$ y $\lambda_j=1-b^{-3/2}$ para $j\ge1$. Sus precios se escriben
$$
 Q_j(u,v)=\frac{H_{-t_j,-t_{j-1}}(a_j+r_j u,a_{j-1}+r_j v)
         +\rho(a_{j-1}-a_j+r_j(v-u))-\lambda_j t_j v(\rho)}
                                    {\sqrt{r_j}},
$$
con $u,v\in r_j^{-1}\mathbb Z$ y $H=-\infty$ sin acceso. En la fórmula $v(\rho)$ designa la velocidad vertical. Las pruebas que siguen se hacen con $m$ grande según $A,b$. Los demás $m$ se incluyen aumentando la constante de probabilidad.

Usaremos variables $Y_j\ge 1$ independientes, con
$$
     \sup_j\mathbb E \exp(d Y_j^3)\le C .
 \tag{VariablesFranja}
$$
Salvo probabilidad $\le C(m+1)e^{-d m^3}$ las siguientes cotas valen a la vez, con $Y_j\le m$. Los parámetros $C,k_*>0$ del techo y de la expansión son uniformes para $b\ge4$.

* Sea $l\in\mathbb Z$, $|l|\le (m+10)^3 b^m$. Para $D$ entero tal que $Y_j+C_0(\log(2+|l|))^{1/3}\le D\le m^4$, se tiene
$$
 \begin{gathered}
        Q_j(u,v)\le C D^2-k_* D|u-v|
                  \quad\text{si}\quad\min(|u-l|,|v-l|)\le1,\\
        Q_j(u,u)\ge-C D^2
                  \quad\text{si}\quad |u-l|\le1 .
 \end{gathered}
 \tag{PreciosLejanos}
$$
* Para $|u|,|v|\le (m+10)^2$, con $\alpha=1/(2v''(\rho))$,
$$
 \left| Q_j(u,v)+\frac{\alpha}{\lambda_j}(v-u)^2\right|
       \le C\big(Y_j^2+(\log(2+|u|+|v|))^{2/3}\big).
 \tag{ParabolaFranja}
$$

Para la primera pareja de cotas se usan (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md) trasladados por $r_j l$ filas y en unidades de la franja, equivalentes a las presentes con factores acotados y separados de cero. La duración relativa es al menos $7/8$. El desplazamiento central es el característico salvo una fila. Para un umbral fijo $1\le h\le m$ en vez de $Y_j$ el costo sumado en $D,l$ es $\le C e^{-d h^3}$ tomando $C_0$ suficientemente grande. Los parámetros hasta un múltiplo fijo de $m^4$ son admisibles pues $w\ge e^{m/A}$.

Para la segunda cota cubrimos por parejas de cajas $|u-i|,|v-k'|\le1$ con $i,k'$ enteros. En esta pareja usamos la dirección exacta entre los dos centros de las cajas y la pendiente que le corresponde. Es interior con margen desde $m$ grande porque el cambio de dirección es $O((m+10)^2/\sqrt{r_j})$. Se aplican techo y piso a radio fijo con parámetro $C_1(h+(\log(2+|i|+|k'|))^{1/3})$. El costo se suma en las parejas tomando $C_1$ grande. El centrado por la forma entre las puntas efectivas difiere del centrado tangente en la nueva dirección en a lo sumo $C\sqrt{r_j}$, por Taylor de orden dos acotado y las distancias a los centros. Para la vuelta a la dirección original, el desplazamiento efectivo respecto de la característica es $r_j(v-u)+O(1)$. Por (CurvaturaPotencia) de [curvatura](../tasas/curvatura.md) con exponente $\nu>0$, la contribución de la forma en las unidades de $Q_j$ es
$$
       -\frac{\alpha}{\lambda_j}(v-u)^2+
               O\big((m+10)^{4+2\nu}r_j^{-\nu/2}
                           +(m+10)^2r_j^{-1}\big).
$$
Se usó $g''(c)=-1/v''(\rho)$ y $\nu\le1$. El error está acotado. Resulta (ParabolaFranja) con umbral $h$.

En cada franja tomamos el menor umbral entero $h\in[1,m]$ al que las dos pruebas salen bien, y ponemos $Y_j=m$ ante el fallo completo. Los pedidos se debilitan al aumentar $h$. Esto da (VariablesFranja) reduciendo $d$, y la excepción indicada es la unión de los fallos completos. La construcción sólo mira los relojes de cada franja.

## 3. Un techo para toda la duración a partir de los techos parciales

Ponemos
$$
           L_j=\sum_{k=0}^j b^{-(j-k)/2}(Y_k^2+j-k+1).
$$
Se tiene $\sum_{j=0}^m L_j^{3/2}\le C\sum_{j=0}^m Y_j^3$ por la desigualdad de convolución con una sucesión sumable, uniformemente para $b\ge4$. Consideremos un camino desde $a_j+r_j u$ a tiempo $-t_j$ hasta $r_j y$ a tiempo cero, con $|y|\le3$. Sean $z_k$ sus posiciones en los cortes $-t_k$, restando $a_k$ y dividiendo **todas por $r_j$**, de modo que $z_j=u,z_{-1}=y$. Supongamos
$$
                  M=\max_{-1\le k\le j}|z_k|\le(m+10)^2.
$$
Escribamos $V=\sum_{k=0}^j|z_k-z_{k-1}|$ y $s_k=\sqrt{r_k/r_j}$. El premio centrado del camino dividido por $\sqrt{r_j}$ es a lo sumo
$$
            \sum_{k=0}^j s_k Q_k(z_k/s_k^2,z_{k-1}/s_k^2)
                 \le C L_j-c_0 |u-y|^2 .
 \tag{TechoCapas}
$$
Aquí $c_0>0$ es independiente de $b\ge4$. Para probarlo tomamos en (PreciosLejanos) para cada $k$ el entero $l$ más próximo a $z_k/s_k^2$ y
$$
 D_k=\left\lceil Y_k+C_0(\log(2+|l|))^{1/3}
                               +\epsilon s_k |u-y|\right\rceil ,
$$
con $\epsilon>0$ pequeño fijo. Los rangos de $l,D_k$ se cumplen por el de $M$ para $m$ suficientemente grande. El techo da para la suma
$$
 C_b L_j+C\log^{2/3}(2+M)+C'\epsilon^2|u-y|^2
                           -\tfrac{k_*}2 V-\tfrac{k_*}2\epsilon |u-y| V ,
$$
donde $k_*>0$ es la constante del techo. En efecto $\log(2+|l|)\le C+\log(2+M)+(j-k)\log b$ en el sumando de índice $k$, y $\sum s_k^3\le C$ uniformemente. El término con $\log b$ multiplicado por $(j-k)$ en realidad también se absorbe en $C L_j$ con constante universal si se suma aparte $\sum_{d\ge1} b^{-d/2}(d\log b)^{2/3}\le C$. Como $V\ge M-3$ y $V\ge |u-y|$ se obtiene (TechoCapas). Por la segunda parte de (PreciosLejanos) hay un camino de precio $\ge-C L_j$ que conserva en los cortes la coordenada transversal de la punta final $r_j y$ desde $-t_j$. Para ese piso se usa $l$ próximo a $y/s_k^2$ sin el sumando de $\epsilon$ en $D_k$.


## 4. Una contracción para los orígenes

Elegimos en todo el equilibrio el árbol inferior hacia el pasado. Sea $U_j$ el máximo de $u^2$ entre las posiciones $a_j+r_j u$ en $-t_j$ de los elegidos hacia $|i|\le3r_j$ en cero. Por (TuboLosa) de [losa](../tasas/losa.md) para los dos destinos extremos y orden, se cumple para todos los $j$ en todos esos árboles el requisito sobre $M$ de §3, salvo probabilidad $\le C(m+1)e^{-d m^3}$. En efecto basta un radio $m^2 r_j$ con redondeos, dentro del rango por el tamaño de $w$. También
$$
              \mathbb P\{U_m^{3/2}>a m\}\le C e^{-d a m}
 \tag{UltimoOrigen}
$$
para cada $a\ge1$ y $m$ suficientemente grande según $a$, aplicando el mismo resultado con nivel proporcional a $(a m)^{2/3}$ y ajustando las constantes para las dos puntas.

Si $0\le j<m$, tomemos un camino de esa lista hacia $r_j y$ y sean $u$ su origen al nivel $j$ y $z$ al nivel $j+1$, cada uno en sus propias unidades. Entonces $z^2\le U_{j+1}$ porque el mismo destino entra en la lista mayor. Por optimalidad del tramo y comparación con el camino que pasa por $a_j+r_j y$ y sigue por el piso diagonal, resulta
$$
          c_0 |u-y|^2\le C L_j+
               \sqrt b\,\big(Q_{j+1}(z,u/b)-Q_{j+1}(z,y/b)\big).
$$
En (ParabolaFranja) la diferencia de las parábolas multiplicada por $\sqrt b$ es a lo sumo $C b^{-1/2}(|z|+3/b)|u-y|$, con $C$ independiente de $b$, por el signo del término cuadrático en $u-y$. El resto es a lo sumo
$$
          C\sqrt b\left(Y_{j+1}^2+\log^{2/3}(2+|u|+|z|)\right).
$$
Por Young se absorbe el término mixto con $c_0 |u-y|^2/4+C(1+z^2)/b$. La parte logarítmica se acota también por $c_0 |u-y|^2/4+z^2/b+C_b$. Usando $|y|\le3$ y tomando máximos queda
$$
                U_j\le C_* U_{j+1}/b + C_b(L_j+Y_{j+1}^2)
$$
con $C_*$ independiente de $b$. Se toma $b\ge 2C_*$ y se itera. Una segunda convolución da
$$
               \sum_{j=0}^m U_j^{3/2}
                       \le C_b\Big(U_m^{3/2}+\sum_{j=0}^m Y_j^3\Big).
 \tag{OrigenesJuntos}
$$

## 5. Volver a la entrada estacionaria

Para cualquier destino $r_j y$ de la lista, tomamos el origen $a_j+r_j u$ en $-t_j$. El premio posterior centrado dividido por $\sqrt{r_j}$ es $\le C L_j$. Para otro destino $r_j y'$ de la misma lista desde el mismo origen existe un precio $\ge-C(U_j+L_j)$. En efecto se va por la primera franja $j$ desde $u$ a $y'$ en las unidades de esa franja, usando (ParabolaFranja). Desde el nuevo corte se conserva la posición transversal $r_j y'$ por los pisos diagonales de §3 en los tramos restantes. Estos últimos se omiten para $j=0$. La fila de entrada es la misma para los dos destinos y su altura se cancela. Invirtiendo los destinos obtenemos $O_j\le C(U_j+L_j)$.

En (OrigenesJuntos) se elige $a$ de (UltimoOrigen) suficientemente grande y se aplica Chernoff a $\sum Y_j^3$ por (VariablesFranja) e independencia. Se puede exigir error $C_p e^{-pm}$ en ambos casos. Se agregan los fallos $O((m+1)e^{-d m^3})$ del control de las franjas y del radio de las trayectorias. Esto prueba (OscilacionesJuntas). Las trayectorias y las pruebas de los precios en las franjas usan los mismos relojes. Toda la independencia que se necesitó para sumar los costos fue la de las variables de §2.
