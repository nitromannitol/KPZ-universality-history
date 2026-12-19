# Costo de visitar todas las filas en los relojes del libre

**13 de diciembre de 2026.** Estimamos por arriba la pérdida en una caja determinista al exigir una visita a cada fila. Se habilita una comparación contra competidores de filas disjuntas sólo en el intervalo de tiempo examinado. La cota conserva la probabilidad de ser el ganador, lo que evita pagar el número de posiciones posibles.

## 1. Enunciado

Sean $1\le m\le\ell^\nu$ entero, $\nu\ge1$ fijo, $\ell$ grande y $\Lambda=\log(2+\ell)$. Usamos los mismos relojes independientes de tasa uno en $m$ filas y el tiempo $[0,m\ell]$ de puntas deterministas. Sean $L$ el libre y $V$ las visitas completas con cero en inviabilidad, como en [67, §1]. Sea $N$ el máximo número de filas omitidas entre todas las cadenas que alcanzan $L$. Entonces
$$
               \mathbb E (L-V)+\mathbb E N
                        \le C\Lambda^C(1+m/\ell).                \tag{1}
$$
Las constantes pueden depender de $\nu$. Vale también para la pérdida respecto de OSBD con cualquier perfil entre semilla y plano con piso cero por el encierro entre $V$ y $L$. Para la segunda esperanza se considera siempre la ley del óptimo libre. La cota no se enuncia condicionando en una caja elegida con los relojes.

## 2. Duraciones de subintervalos de filas

Fijemos $A>0$ grande. En el mismo ambiente salvo fallo $O_A(\ell^{-A})$, para $d\le m$, $\theta\in[\ell/4,4\ell]$, todas las bandas de $d$ filas y todos los subintervalos de tiempo en la caja de duración $v\ge0$, con $x=v/(d\theta)$, el libre satisface
$$
 \begin{split}
   L_d&\le v(1+\theta^{-1/2})+d\sqrt\theta
    -c d\sqrt\theta(\sqrt x-1)^2+C_A d\sqrt\ell\,e(d),\\
      e(d)&=\Lambda^{C_A}(d^{-2/3}+\ell^{-1/30}).
 \end{split}                                                      \tag{2}
$$
Para $v/d\in[\ell/4,4\ell]$ el valor de visitas completas, incluso en el intervalo abierto, es al menos $v+2\sqrt{dv}-C_A d\sqrt\ell\,e(d)$. Para $d\le m_b=\lfloor\ell^{1/20}\rfloor$ ambas cotas son [44, (6a)–(6b)], redondeando estrictamente al interior para la segunda, como en [61, §2]. Para $d>m_b$ se divide en $\lceil d/m_b\rceil$ partes equilibradas. Se aplica la primera cota en los cortes de un óptimo libre con la misma $\theta$ y se usa convexidad de $(\sqrt x-1)^2$. Para la segunda se imponen cortes de duraciones proporcionales y se concatenan visitas. El error por fila en unidades $\sqrt\ell$ es a lo sumo $C_A\Lambda^{C_A}m_b^{-2/3}$. Esto da las cotas simultáneas, tomando el exponente de fallo suficientemente grande en las franjas cortas.

En cada óptimo libre escojamos cortes no decrecientes entre filas, con los tiempos de todas las marcas elegidas en sus intervalos cerrados de fila. Existe tal elección, incluso para las filas sin marcas elegidas. Cualquier subintervalo de filas con sus tiempos heredados es óptimo libre en esas filas, pues se podría reemplazar en caso contrario y no hay dos marcas simultáneas. Afirmamos que para
$$
                     M_0=\lceil\Lambda^{C_1}\rceil
$$
con $C_1$ suficientemente grande según $A,\nu$, todo subintervalo de $d\ge M_0$ filas de cualquier óptimo con cualquiera de estos cortes tiene duración entre $d\ell/2$ y $2d\ell$.

Para verlo, si en una banda de $j$ filas y duración $j\theta$, $\theta\in[\ell/4,4\ell]$, se conserva un subintervalo de $i\ge j/4$ filas con pendiente efectiva $\theta_i$, se usa (2) en las hasta tres partes, omitiendo las vacías, y la cota inferior en el todo. Las tangentes cancelan y $\sum_l d_l e(d_l)\le3j e(j)$ para las alturas positivas de las partes. Por tanto
$$
                    |\sqrt{\theta_i/\theta}-1|
                                      \le C_A\sqrt{e(j)}.         \tag{3}
$$
Desde las $m$ filas bajamos hacia el intervalo deseado de altura $d$. Mientras $j>4d$, se puede elegir entre el primer y el último bloque de $\lceil3j/4\rceil$ filas uno que contenga al deseado. Al llegar a $d\le j\le4d$ se usa (3) directamente para $i=d$. En total se paga en las raíces de las razones a lo sumo
$$
        C'_A\Lambda^{C_A/2}\big(d^{-1/3}+\Lambda\ell^{-1/60}\big)=o(1)
$$
por suma geométrica y elección de $C_1$. Empezando en $\theta=\ell$ la multiplicación de las razones conserva las hipótesis y prueba la afirmación.
## 3. Comparación con las bandas disjuntas

Dividimos la duración en $m$ intervalos de longitud $\ell$. Para el intervalo número $l$, $2\le l\le m-1$, consideramos la ventana de longitud $3\ell$ que agrega los dos adyacentes. Las marcas de un óptimo libre dentro de esa ventana, si existen, están en un intervalo de menos de $M_0+2$ filas en el acierto de §2. En efecto todas las filas estrictamente entre la primera y la última etiqueta allí elegidas tienen sus intervalos de corte totalmente en la ventana, y $M_0\ell/2>3\ell$.

Pidamos además que todos los intervalos de longitud $\ell/2$ en cada fila tengan alguna marca, lo cual cuesta un fallo de potencia arbitraria por malla y vacío de Poisson. Entonces entre dos marcas consecutivas de un óptimo el tiempo es a lo sumo $\ell/2$, pues se podría intercalar una de la misma fila que la anterior. También hay una marca elegida dentro de los primeros y los últimos $\ell/2$ de la caja. Por tanto si un óptimo tiene un salto sobre una o más filas con llegada en el intervalo número $l$, ambas marcas están dentro de la ventana de tres intervalos.

Para esta ventana fija y cada intervalo de filas $I=[a,b]$ de longitud entera $\le M_0+2$, sea $X_I$ el libre sólo en esas filas dentro de la ventana. Sean $P_a$ el libre en $[1,a]$ antes de la ventana y $S_b$ el libre en $[b,m]$ después, con valor cero cuando no haya tiempo disponible. Los tiempos de las divisiones son deterministas, sin marcas casi seguramente. Toda suma
$$
                           Y_I=P_a+X_I+S_b
$$
es realizable en la caja completa, también si la cadena en la ventana no utiliza las filas extremas. Si el óptimo que tiene el salto usa en la ventana $a$ y $b$ como primera y última etiquetas, alcanza $Y_I=L$ y su parte en la ventana da el evento $\mathcal A_I$ de [89, §1].
Agrupemos los intervalos $I$ por longitud $n$ y por el residuo de su primera etiqueta módulo $n$. Hay $O(M_0^2)$ clases y dentro de cada clase los intervalos son disjuntos. Para cada $I$ de la clase sea
$$
          B_I=\max_{I'\ne I\ {\rm de\ la\ clase}}Y_{I'}-P_a-S_b
$$
con valor $-\infty$ si la lista es vacía. Es independiente de todos los relojes que generan $X_I,\mathcal A_I$. Así, para cada $D>0$, por [89, (1)]
$$
 \begin{split}
 \sum_{I\ {\rm de\ la\ clase}}\Pr(\mathcal A_I,\ X_I\ge B_I)
    &\le C\Lambda^C\ell^{-1}
                  \sum_{I\ {\rm de\ la\ clase}}\Pr(X_I>B_I)
                       +C_D m\ell^{-D}\\
    &\le C\Lambda^C\ell^{-1}+C_D m\ell^{-D}.
 \end{split}                                                       \tag{4}
$$
Se tomó $C_0$ en [89] según $C_1$ de §2 y las constantes pueden depender de $D$. La última suma de probabilidades es a lo sumo uno porque quien supera estrictamente a los otros es único. En la primera suma se conservan los empates. Esta distinción permite cubrir todos los óptimos, aun tras elegir uno según los relojes. La estimación no se condicionó en las cotas de duraciones ni de huecos de las filas.
## 4. Número de omisiones y reparación

Supongamos primero $m\ge2M_0$. En el acierto de §3, para cualquier óptimo se pagan a lo sumo $C M_0$ omisiones iniciales, finales y de saltos con llegada en el primer o último intervalo. En efecto las filas sin marcas elegidas antes de la primera y después de la última quedan en duraciones $\le\ell/2$. En el primer intervalo las etiquetas previas a toda llegada se leen desde el origen de la caja. En el último, el tiempo de la marca anterior es al menos $(m-2)\ell$. Por §2 estos grupos sólo pueden abarcar $O(M_0)$ filas. Para los demás intervalos se pagan a lo sumo $M_0+2$ filas por intervalo con un salto y se usa (4) sumada sobre las clases. Con $D$ grande se obtiene
$$
     \mathbb E[N\,{\bf1}_{\rm acierto}]
                  \le C M_0+C M_0^3 m \Lambda^C/\ell.
$$
El fallo se cobra por $m\ell^{-A}$ con constante. Si $m<2M_0$ basta $N\le m$.

Para la pérdida en peso, dividamos las filas en bloques de alturas entre $M_0$ y $2M_0$ cuando $m\ge M_0$, tomando un solo bloque si $m<M_0$. Conservamos los tiempos de corte de un óptimo libre. Por §2 todas las duraciones son comparables a la nominal, incluyendo la caja completa a alturas pequeñas. Por [44, (4a)] simultáneamente se pueden imponer visitas en cada bloque que tenga alguna omisión con pérdida $\le C_A M_0^2\Lambda$ en cada uno. Se conserva la trayectoria en los otros bloques. Son factibles las concatenaciones pues sólo se unen bandas de filas disjuntas y no hay coincidencias temporales. Hay a lo sumo $N$ bloques reparados. El fallo de [44, (4a)] se puede unir a los previos y en la excepción basta la cuenta total y Cauchy–Schwarz. Eligiendo $A$ según $\nu$ desde el comienzo se obtiene (1).

Como primera consecuencia, para $\ell$ grande
$$
                  0\le v(\ell)=\ell+2\sqrt\ell-g(\ell)
                                         \le C\Lambda^C/\ell .    \tag{5}
$$
El signo bajo resulta del orden y las dos formas de [56, (2)] y [67, (2)]. Para el alto aplicamos (1) con $m=\lfloor\ell^4\rfloor$ y [67, (1)] con cualquier $0<\gamma<1/500$. El error por fila es $O(\ell^{1/2-\gamma}m^{-2/3})=o(\ell^{-1})$. Esta estimación de forma usa el resultado de comparación de leyes en una caja. La prueba de (1) sólo usó las cotas elementales de la base y el conteo de [69, §2].
