# 097 · Cambiar de grupo después de una separación

15 de diciembre de 2026, versión 1. BD clásico con adhesión lateral en $\mathbb Z$, relojes ordinarios de Poisson de tasa uno y equilibrio minimizante a pendiente $r$ en un compacto interior. Usamos 001 v2 §§1–4, 007 v2 §§1–3, 088 v1 §6, 091 v1 §§1–4 y 092–096 v1. Adaptamos la preparación de ../avances/auditoria_kpz/prueba/42_cambio.md y de ../eje/avances/316_elegir_las_franjas_para_el_cambio_de_destino.md del 14 de diciembre. Tratamos dos grupos con precios arbitrarios y un rango de preparación que depende del tamaño de la edad real de separación.

## 1. Dos problemas

A fecha cero se dan dos grupos no vacíos $A_1,A_2\subset[-n^M,n^M]\cap\mathbb Z$ con $\min A_2-\max A_1\ge n^\beta$, $0<\beta\le M$ fijos. En cada sitio del grupo $e$ se da un premio real $a_y^e$. Los datos son deterministas. Las afirmaciones probabilísticas son uniformes en ellos pero no simultáneas en todas las elecciones. Usamos $H(t,i)=h_i(t)+ri-tv(r)$ de 095 y
$$
 \begin{aligned}
       F_e&=\max_{y\in A_e}(H(0,y)+a_y^e),\\
       P_t^e(i)&=\max_{\pi:(i,t)\to(y,0),\ y\in A_e}
                             (Z(\pi)+a_y^e).
 \end{aligned}
$$
En particular para un premio físico $b_y^e$ basta tomar $a_y^e=b_y^e-ry$. Entonces $F_e$ es el máximo físico y $H(t,i)+P_t^e(i)$ también se calcula en las unidades físicas sin corrección. Se conserva $-\infty$ en vacío. Usamos una misma elección extrema, inferior o superior, en los dos problemas. La elección inferior toma la menor posición en todos los cortes. Esto se puede hacer por la propiedad de mínimo y máximo de 092 §3, ahora también en el terminal libre con un mismo grupo y premios asignados a los respectivos sitios. Lo mismo vale para la superior. En cada problema, una vez fijado un sitio del elegido, el prefijo es el extremo de equilibrio a ese sitio y la continuación es la extrema desde él al grupo, por sustitución.

Sean $X,Y$ los ganadores a $A_1,A_2$. Son consistentes en todos los cortes pasados y $X\le Y$. En efecto sus destinos están ordenados y sus prefijos son los extremos de equilibrio hacia esos sitios. Los elegidos se pueden definir primero a edades enteras por los conos y luego en todos los cortes por consistencia. Hacia atrás coalescen en tiempo finito por (667) en los destinos extremos de todo el intervalo. En tiempo físico hacia adelante tienen así una marca de separación en época $u$ con $X_u=i$, $Y_u=i+1$ en la cara posterior, y desde entonces son distintos. Sólo una columna recibe y el salto es de una fila, por lo que la columna que suena es una de esas dos. En toda consulta se usa la cara posterior salvo indicación distinta.


## 2. Un aumento estricto

Definimos para $u\le t\le0$
$$
          D(t)=F_1-H(t,Y_t)-P_t^1(Y_t).
 \tag{703}
$$
Esta pérdida, que puede ser infinita, es no negativa, no decreciente y $D(0)=+\infty$. En efecto en cada tramo de $Y$ el aumento de $H$ es exactamente $Z$ y se puede seguir ese tramo antes de intentar el primer grupo. Si $D(t)<\infty$ sea $W(t)$ la continuación extrema desde $Y_t$ al primer grupo. En el dominio común
$$
 \begin{aligned}
         X&\le W(t)\le Y,\\
         W(t)&\le W(t') \quad(t\le t',\ D(t')<\infty).
 \end{aligned}
 \tag{704}
$$
La primera comparación usa el orden de orígenes al mismo grupo, por mínimo y máximo con suma de premios preservada, y el de destinos desde un mismo origen. Para la segunda se aplica el orden de orígenes en $t'$ después de la cota $W(t)\le Y$.

Si $D(t')>D(t)$, ninguna continuación óptima desde $Y_t$ al primer grupo toca a $Y$ desde la cara posterior en $t'$ en adelante, incluidas las dos caras de marcas posteriores. En efecto se podría sustituir hasta ese punto la continuación por el tramo de $Y$ que tiene premio al menos igual por optimalidad entre sus puntas. Esto daría $D(t')\le D(t)$. El aumento estricto es necesario en este argumento.

## 3. Edades y centros

Pongamos $N=\log_2 n$, $S_j=2^j$, $B_j=B_{S_j}$, $R_j=B_j^2$. Sean $0<a<b<\beta/(2\Theta)$ y elijamos $b<b'<\beta/(2\Theta)$. Para $K$ fijo suficientemente grande, salvo fallo $O(n^{-2})$,
$$
                   n^{b'}\le |u|\le n^K,\qquad |i|\le n^{K+1}.
 \tag{705}
$$
En efecto en el corte de edad $n^{b'}$ por (668) y (654) los ancestros de todos los destinos de los grupos distan menos de $n^\beta/4$ de sus características con fallo menor que cualquier potencia de $1/n$, por unión a orden suficientemente alto. Así los dos de interés no coinciden. A edad $n^K$ la probabilidad de que difieran los de los dos extremos de la caja de destinos es $O(n^{M-K/2})$ por (667) y (654). En el complemento todos han coincidido. Se usa el cono de 001 por la duración $n^K$ para el sitio, uniendo sobre los destinos posibles.


Para cada entero $h=\lfloor\log_2|u|\rfloor$ en el rango de (705), que tiene $O(N)$ posibilidades, usamos
$$
         aN\le j\le J_*=h-4,\qquad u_0=\lfloor u\rfloor .
 \tag{706}
$$
El rango incluye todos los índices hasta $bN$ para $n$ grande y $u_0+4S_j<0$. Hay una lista polinómica de centros enteros $(i,u_0)$ a ensayar, por (705). Se pueden usar antes de conocer $h$ todas las parejas de centro e índice posibles, sin la restricción inferior sobre la edad salvo que la caja donde se consulten los grupos termine antes de cero.

Para cada $\epsilon>0$, salvo probabilidad $O(n^{-2})$ se logran en cada centro, en todos esos índices con a lo sumo $\epsilon N$ excepciones por centro, los controles de 095 §§2–6 y las pruebas de un lado que damos a continuación. Se llamarán regulares los índices de éxito. La ventana temporal de cada grupo de pruebas es
$$
                        u_0+S_j[0.2,0.9].
$$
Haremos un número fijo de grupos y usaremos (690) antes de identificar la separación. Los ensayos tienen lugar en el ambiente ordinario, sin fijar el valor de $D$ o las elecciones de los terminales. Las consecuencias se indican para el centro de (706) y un índice regular con
$$
                      D_j=D(u+S_j)\le B_j .
 \tag{707}
$$
Suprimimos el subíndice en $S,B,R$. Las fracciones temporales siguientes son las fechas $u_0+sS$. El desplazamiento $u-u_0<1$ deja intactos los márgenes para $n$ grande.


## 4. Ofertas de continuación en la ventana

El déficit de 095 §6 de cada tramo de $X,Y$ es cero. En la ruta que sigue a $Y$ desde la cara posterior de la separación hasta una fecha $t$ entre esa cara y la fracción $0.7$ y después a $W(t)$, el déficit hasta el terminal es a lo sumo $D(t)\le B$. En efecto la diferencia adicional entre $F_1$ y la altura final más su premio terminal es no negativa. Por (689) y (691), hasta la fracción $0.9$ todos esos caminos están en un compacto transversal fijo, cumplen el módulo de (691) y cobran $Z\ge-C B$ en cada subtramo.

Exigimos acceso y cota absoluta $C_1 B$ para los máximos de premio corregido entre cualquier corte de fracción en $[0.4,0.65]$ y el corte $0.9$, en el compacto anterior ampliado en dos unidades. Por (657) el fallo en una losa ordinaria es arbitrariamente pequeño para $C_1$ fijo grande, de modo que esto es una prueba de 095 §5. Para todo $t$ en ese rango y $|z-Y_t|\le R$ resulta
$$
           H(t,z)+P_t^e(z)\ge F_e-C B\qquad(e=1,2).
 \tag{708}
$$
Se usa el puente hasta la posición que tiene $W(t)$ o $Y$ en $0.9$ y se conserva su continuación. El coste lo acotan dos veces $C_1B$, la oscilación de $H$ en $t$ y el déficit de cambio de grupo. Para $e=2$ vale también respecto de cualquier sitio destino posterior a $0.9$ cuyo elegido de equilibrio coincida con $Y$ hasta esa fracción, usando el máximo y premio correspondientes a ese sitio. La deducción es simultánea porque el tramo modificado es el mismo.

Por (708), todo óptimo desde esa fila $z$ a cualquiera de los dos grupos tiene déficit hasta el terminal $\le C B$, por el mismo argumento de la oferta terminal. Así permanece hasta $0.9$ en un compacto mayor, por (691) y el confinamiento que lo precede. Podemos recortar allí las listas $P^1,P^2$ a ese compacto sin cambiar las elecciones en esas consultas. Hacia $z$ o la posición de $Y$ en $0.9$, los extremos del equilibrio se pueden recortar en $0.2$ a un compacto fijo por la misma cota desde su punta final. Esto preserva los segmentos de $Y$ en los dos sentidos, incluyendo el elegido hacia el segundo grupo desde su sitio en $0.2$. Los compactos requeridos y $C$ son deterministas. Al centrar una franja sobre un eje a distancia $\le R/2$ de $Y$ en las dos caras, ambas en $[0.4,0.65]$, (689) da (699) en unidades de $B$ con una misma ancla, aumentando $C$ por la traslación acotada. Fijamos $C$ para todos esos usos y el piso de los premios efectivos.


## 5. Franjas que separan y conservan los prefijos

Los rivales de $Y$ que admitiremos son $X$ y cada $W(t)$ que comienza antes de la fracción $0.2$ y para el que $D$ ha superado estrictamente $D(t)$ antes de esa fracción. Por §2 están estrictamente a izquierda de $Y$ en $[0.2,0.9]$. Tienen los pisos de §4 incluso si se los determina mirando otros índices. El elegido extremo del equilibrio hacia la posición de $Y$ en $0.9$ coincide con $Y$ hasta allí.

En la orientación directa usamos (685) para excluir un rival próximo en $[0.47,0.54]$, con la entrada truncada del equilibrio reanclada en $0.2$ y la ventana de salidas en $0.9$. Se aplica condicionalmente en la historia hasta $0.2$. Para explicitar el uso de la retención en (685), a ventana fija se puede exigir también que **todos** los elegidos de esa entrada truncada a la ventana final tengan tubo y piso fijos salvo error arbitrariamente pequeño, por 092 §3 o 094 §2. Se fija el radio y la tolerancia de premio antes de reducir la distancia del rival. Alternativamente, en 094 §4 para ventana fija basta en (686) sumar sobre todos los representantes por (665) sin pedir retención. En ambos casos se puede fijar $d>0$ tan pequeño que en éxito de esta prueba cada rival se separe de $Y$ en algún instante del tramo prefijado por más de $dR$.

Tomamos las ventanas de la malla temporal absoluta
$$
         [t_-,t_+]=[m\omega S,m\omega S+\zeta S]
                     \subset u_0+S[0.4,0.65],\qquad m\in\mathbb Z .
 \tag{709}
$$
Por (691) fijamos $\omega>0$ pequeño según $d$ para que con $0<\zeta<\omega$ la ventana iniciada en el punto de malla inmediatamente anterior a ese instante quede en el rango pedido y mantenga la separación mayor que $dR/2$, en ambas caras. No es preciso que la ventana contenga el instante. Cada rival puede requerir su propia ventana.

Elegimos $20\rho<\min(1,d/4)$ suficientemente pequeño para las siguientes dos pruebas en todas las ventanas de (709).
* Hacia cada fila a distancia $\le20\rho R$ de $Y_{t_-}$ a tiempo $t_-$, el elegido del equilibrio coincide con $Y$ hasta la fracción $0.3$.
* Desde cada fila a distancia $\le20\rho R$ de $Y_{t_+}$ a tiempo $t_+$, el elegido al primer grupo coincide con $W(t_+)$ desde $0.8$, y el elegido al segundo coincide desde $0.8$ con $Y$.

Las pruebas reales impuestas por 095 §5 son las de (681), que dan las implicaciones anteriores en los demás éxitos. En el sentido directo se usa dos veces la misma entrada truncada de $0.2$ en la losa $[0.2,0.9]$ con cortes $t_-,0.3$. En el inverso usamos las parejas de listas truncadas $(P^2,P^1)$ y $(P^2,P^2)$ de $0.9$, en esa losa y con cortes $t_+,0.8$. Se condiciona en los relojes desde $0.9$ para fijar ambas listas a la vez. Se reescala usando (654), con las fracciones de (681) en un compacto interior admisible. Las listas vacías se tratan como en 095 §5. En la aplicación, a la derecha de (708) hay valor finito, y la referencia en ambos sentidos es el segmento de $Y$ conservado al truncar. Por sustitución, la coincidencia en el corte $0.3$ o $0.8$ determina el prefijo o sufijo correspondiente en la lectura sin truncar. Se pagan los fallos de las dos orientaciones por separado. Hay a lo sumo $2+0.25/\omega$ ventanas temporales a probar, independientemente de $\zeta$. Por la uniformidad en (681) se puede elegir $\rho$ antes de fijar $\zeta$ y ensayar sólo su valor final.


## 6. Localización absoluta y ensayos de reemplazo

En (709) centramos las franjas de radio $\rho R$ en múltiplos de $\rho R/20$ en la coordenada transversal absoluta $\text{fila}-ct$. Para cada centro entero e índice basta listar de antemano los de un compacto fijo con margen en las unidades propias. Elegimos $\zeta>0$ suficientemente pequeña para que en la ventana de cada rival, al usar el centro de malla más próximo a la coordenada transversal de $Y_{t_-}$, la rama $Y$ permanezca en el tercio central y el rival y todos los caminos a su izquierda eviten la franja. Esto se sigue de (691) y la separación. En ambas caras temporales la banda de radio $10\rho R$ está dentro de las ventanas de estabilidad de §5, y en la salida (708) vale para toda esa banda.

Exigimos dos pruebas adicionales en todas las franjas prefijadas.
* Para la muestra original ordinaria se cumplen los requisitos 3 y 4 de 096 §5, y el exterior del núcleo en su losa permite, al renovarlo, obtener los cinco éxitos con probabilidad condicional $\ge p_*>0$. La prueba sólo lee relojes de esa losa. Basta reducir $\zeta$ porque la cantidad de franjas por centro e índice se acotó independientemente de $\zeta$. Quedan fijados $\zeta,p_*$ y el techo $H_*$ de 096.
* Para cada entero $w\ge w_0$ con $2^{-w}B\ge1$, usamos (675) a duración de referencia $S$ y margen $2^{-w}$,
$$
    m_w=\lfloor a_0\zeta 2^{w/\Theta}\rfloor,\qquad
        s_w=\zeta S/m_w,\qquad B_{s_w}>2^{-w}B .
 \tag{710}
$$
Exigimos que todo camino del tercio central en la losa de la franja con premio $\ge-CB$ cumpla la moderación (672) en al menos $m_w/2$ de los pasos. Por (675), $m_w B_{s_w}\ge C B$ para $w_0$ grande y hay margen para la condición del radio en (674). La probabilidad de fallo es $\le C'(1+m_w^{2\Theta})e^{-d'm_w}$ por franja y peso por 093 §1, contando las celdas iniciales con (654). Se suma en franjas y en $w\ge w_0$ tomando $w_0$ grande al final.

Así quedan verificadas todas las pruebas invocadas en §3. Los grupos de 095 §5 y su intervalo de control se fijaron antes de reducir los respectivos fallos condicionales. En éxito se puede elegir por primera opción válida de una lista ordenada la franja para cada rival. Las elecciones de qué rival usar y de sus fechas pueden hacerse después. La conclusión hasta aquí sólo prepara las pruebas para un cambio de relojes. No se ha estimado todavía la frecuencia con que (703) es pequeño.

