# Acercamientos ordenados de puentes y geodésicas en el paisaje

La comparación de los contactos a densidad fija requiere en [N326](../lecturas/separacion_airy.md) una estimación de tres geodésicas. Estudiamos el mismo problema para cualquier cantidad fija de geodésicas. Aquí $k$ denota esa cantidad y no una fila de OSBD. Usaremos la idea de [N330](triple_exacto.md) para transferir una estimación con déficit pequeño a geodésicas verdaderas.

El problema probabilístico intermedio se puede resolver con los polinomios de [Postnikov y Stanley, *Chains in the Bruhat order*, versión 1, (4.1), corolario 6.1 y teorema 6.5](https://arxiv.org/pdf/math/0502363v1#page=10). Para una lista de aproximaciones de curvas, cada vez que se suprime el último acercamiento la integral de una reflexión simple paga un factor igual al umbral y deja el polinomio de la lista anterior. El desplazamiento de todos los huecos por el mismo umbral permite esta comparación incluso en una esquina de la cámara. Damos la verificación algebraica en el tipo A para precisar los signos y el orden de la palabra.

## 1. Dos cotas superiores

Sea $k\ge2$ fijo, $d_k=k(k-1)/2$, y $s_i$ la transposición de $i,i+1$, $1\le i<k$. Una palabra $i_1,\ldots,i_j$ es reducida si el producto $s_{i_1}\cdots s_{i_j}$ tiene $j$ inversiones. El producto actúa por la derecha sobre la lista de valores, de modo que multiplicar por $s_i$ permuta las posiciones $i,i+1$. Se admiten tiempos iguales en las condiciones sucesivas que siguen.

**Puentes.** Sean $X_1,\ldots,X_k$ puentes libres independientes de varianza dos por unidad en $[0,1]$ con niveles deterministas estrictamente decrecientes en ambos extremos y amplitud final $\le m$, $m\ge1$. Para $0<c<1/2$, cualquier palabra reducida y $\epsilon>0$,
$$
 \begin{aligned}
 \mathbb P\big\{& X_1>\cdots>X_k\text{ en }[0,1],\\
    &\exists c\le t_1\le\cdots\le t_j\le 1-c,\
        X_{i_r}(t_r)-X_{i_r+1}(t_r)\le\epsilon
             \text{ para todo }r\big\}
       \le C_{k,c} m^{3j}\epsilon^j .
 \end{aligned}
 \tag{Palabra}
$$
El orden se incluye en el suceso. No se divide por su probabilidad.

**Paisaje.** En un paisaje dirigido estándar de duración uno, sea $A_k(h,v)$ la existencia de $k$ geodésicas con extremos iniciales en $[-h,h]$, finales en $[-v,v]$, sin encuentros dos a dos en tiempos interiores. Entonces
$$
      \mathbb P(A_k(h,v))\le C_k (v\sqrt h)^{d_k},
                          \qquad v\ge1,\quad h\ge0.
      \tag{Varias}
$$
Se permite coincidencia en los extremos. Por las simetrías del paisaje, la cota permanece para centros deterministas arbitrarios y duración $d>0$ con $h=Hd^{-2/3}$ y $v=\max(1,Vd^{-2/3})$ para radios $H,V$. También se puede fijar todo por datos independientes de la losa. No se afirma uniformidad de la constante cuando crece $k$ ni se presupone un límite de OSBD.

## 2. Polinomios de cadenas

En variables $y_1,\ldots,y_k$ escribimos $g_i=y_i-y_{i+1}$, $\alpha_i=e_i-e_{i+1}$, y en variables auxiliares $z$ usamos las diferencias divididas
$$
       \partial_i f(z)=\frac{f(z)-f(s_i z)}{z_i-z_{i+1}} .
$$
Para una permutación $w$ de longitud $j$, sea $\partial_w$ el producto $\partial_{i_1}\cdots\partial_{i_j}$ de una expresión reducida de $w$, aplicándose primero el operador derecho. Definimos
$$
   P_w(y)=\left.\partial_w \exp\langle y,z\rangle\right|_{z=0}.
$$
Se usa la serie formal. Sólo contribuye el grado $j$. En particular $P_e=1$.

Recordamos por qué la definición no depende de la expresión. Las diferencias de índices a distancia mayor que uno conmutan. Se tiene $\partial_i^2=0$ por simetría. Ambas trenzas de tres operadores vecinos son la suma alternada sobre las tres variables dividida por su Vandermonde $\prod_{a<b}(z_a-z_b)$, como se comprueba expandiendo. Dos expresiones reducidas se unen por conmutaciones y trenzas. En efecto, se razona por inducción en la longitud, quitando la primera letra cuando coincide. Si difieren las primeras letras $i,j$, en la permutación resultante el valor $i+1$ precede a $i$ y el valor $j+1$ precede a $j$. Si los índices no son vecinos se pueden deshacer las dos inversiones por la izquierda en cualquier orden, disminuyendo la longitud dos unidades. Si son vecinos, el triple está invertido y se deshace por cualquiera de las dos trenzas disminuyendo la longitud tres unidades. Basta completar dichas palabras iniciales con una misma expresión reducida del resto y aplicar la inducción a los sufijos tras la primera letra.

Siempre hay una expresión reducida, ordenando por intercambios adyacentes que quitan una inversión. Para una expresión no reducida, en el primer prefijo que deja de ser reducido se ha añadido una letra que disminuye la longitud. El prefijo anterior admite una expresión reducida que termina en esa misma letra. La independencia ya probada y $\partial_i^2=0$ muestran que el producto se anula.

Necesitamos las tres propiedades siguientes.

**Armonicidad.** $\Delta_yP_w=0$. Derivar dos veces y sumar multiplica la exponencial por la función simétrica $|z|^2$. Ésta sale de todas las diferencias divididas y vale cero en $z=0$.

**Positividad.** $P_w$ es homogéneo de grado $j$, tiene coeficientes no negativos en los huecos $g_i$ y en la cámara cerrada $y_1\ge\cdots\ge y_k$ cumple
$$
       P_w(y)\ge\frac1{j!}
             \prod_{a<b,\ w(a)>w(b)}(y_a-y_b).
       \tag{Inversiones}
$$
Sea $M_y$ la multiplicación por $\langle y,z\rangle$. Al mover este factor al otro lado del producto usando
$\partial_i M_y=M_{s_i y}\partial_i+g_i$, la contribución que conserva el factor se anula en cero. Si se elimina la posición $r$ el coeficiente es
$$
        \langle y,\beta_r\rangle,\qquad
         \beta_r=s_{i_j}\cdots s_{i_{r+1}}\alpha_{i_r}.
$$
Aplicando esto a $M_y e^{\langle y,z\rangle}$ y tomando el grado que queda en cero se obtiene
$$
       j P_w=\sum_r \langle y,\beta_r\rangle P_{w_{\widehat r}},
$$
donde se omiten los borrados que dejan una expresión no reducida. $w_{\widehat r}$ es la permutación de la expresión restante.

Las $\beta_r$ son exactamente $e_a-e_b$ para las inversiones de $w$. En efecto, al formar los sufijos de derecha a izquierda el nuevo intercambio por la izquierda invierte dos valores consecutivos, que hasta entonces aparecían en el orden correcto porque aumenta la longitud. Sus posiciones $a<b$ son los índices de $\beta_r$. Es la única nueva inversión de posiciones y no se deshace en los pasos siguientes. Así cada coeficiente es una suma de huecos. La recurrencia prueba la positividad por inducción, y reteniendo siempre el borrado de la primera letra se obtiene (Inversiones).

**Integral.** Si $w=u s_i$ con $\ell(w)=\ell(u)+1$, entonces
$$
                P_w(y)=\int_0^{g_i}P_u(y-t\alpha_i)\,dt .
                \tag{Reflexión simple}
$$
Esto resulta de aplicar $\partial_i$ a la exponencial, integrando su derivada en la dirección $-\alpha_i$, y después aplicar $\partial_u$ en $z$ y evaluar en cero. Para $X$ en la cámara y $y_a=X_a+(k-a)\epsilon$ todos los huecos $g_a$ son $\ge\epsilon$. Si $X_i-X_{i+1}\le\epsilon$ tenemos $g_i\le2\epsilon$. En el segmento de integración el hueco $i$ pasa de $g_i$ a $-g_i$ y a los dos huecos vecinos se les agrega a lo sumo $2\epsilon$. Cada hueco en módulo se acota por tres veces el valor original. Por positividad de coeficientes
$$
                 P_w(y)\le 2\epsilon\,3^{j-1} P_u(y).
                 \tag{Borrado}
$$
No se necesita positividad puntual del integrando fuera de la cámara.

## 3. Paradas para movimientos brownianos

Sean ahora $X_a$ movimientos brownianos independientes de varianza dos y derivas $b_a$ de módulo a lo sumo uno, iniciados en la cámara abierta. Denotamos por $\tau$ el primer contacto. Fijamos $\epsilon>0$ y
$$
       F(X)=P_w\big((X_a+(k-a)\epsilon)_{a=1}^k\big).
$$
Para tiempos de parada $S\le T$ acotados por $d_k+2$ vale
$$
 \mathbb E[\mathbf1_{\{T<\tau\}}F(X(T))\mid\mathcal F_S]
              \le C_k\mathbf1_{\{S<\tau\}} F(X(S)).
              \tag{Retroceso}
$$
Se necesita uniformidad en los huecos originales $x_i=X_i-X_{i+1}$, incluso cerca de cero. Usamos la función acotada
$$
       \Phi(X)=\sum_{a<b}(1-e^{-(X_a-X_b)}).
$$
Sus dos primeras derivadas están acotadas en la cámara y
$$
  \partial_{X_i}\Phi-\partial_{X_{i+1}}\Phi
              \ge 2e^{-x_i}-(k-2)x_i.
$$
El término propio del par da $2e^{-x_i}$. Cada índice exterior da una diferencia de dos exponenciales en argumentos no positivos separados por $x_i$. Por tanto la diferencia de derivadas es al menos uno para $x_i\le r_k$, con $r_k>0$ pequeño.

Sea $\widetilde F=e^{-2\Phi}F$. Para el generador $\mathcal G=\Delta_X+b\cdot\nabla_X$, la expresión $e^{2\Phi}\mathcal G\widetilde F$ es la suma de un múltiplo acotado de $F$ y
$$
  \sum_{i=1}^{k-1}
    \big[b_i-b_{i+1}-4(\partial_{X_i}\Phi-\partial_{X_{i+1}}\Phi)\big]\,
                   \partial_{x_i} F .
$$
Aquí se usó la armonicidad de la traslación. Las derivadas en huecos son no negativas y $(x_i+\epsilon)\partial_{x_i} F\le d_k F$ por los coeficientes. Para $x_i\le r_k$ el término es no positivo y para el resto se acota por $C_k F$. De aquí $\mathcal G\widetilde F\le C_k\widetilde F$. Se aplica Itô hasta el contacto y se localiza. El proceso corregido con factor $e^{-C_kt}$ y parado al contacto es una supermartingala no negativa. Al matarlo descartamos un término no negativo y conservamos esa propiedad. Las dos funciones son comparables por constantes de $k$, lo que prueba (Retroceso).

### Supervivencia a duración uno

Para $X$ iniciado en $a_1>\cdots>a_k$,
$$
   \mathbb P_a(\tau>1)
    \le C_k \prod_{r<s}\min(1,a_r-a_s)
    \le C'_k P_w((a_r+(k-r)\epsilon)_r)
    \tag{Supervivencia múltiple}
$$
para cualquier $w$. La última cota viene de (Inversiones), pues los factores truncados se pueden suprimir salvo los de las inversiones y las diferencias crecen al desplazar.

Para la primera cota separamos los grupos de índices en los huecos $\ge1$ e imponemos orden sólo dentro de cada grupo. Los grupos son independientes. En uno de tamaño $l$ podemos trasladar los niveles iniciales a $[0,k]$. Sin derivas, la densidad de llegada a $z_1>\cdots>z_l$ sin colisión tiene por columnas
$$
  f(a_j),\qquad f(u)=((4\pi)^{-1/2}e^{-(z_i-u)^2/4})_{i=1}^l
$$
en un determinante, por cancelación en el primer encuentro en la suma alternada sobre los destinos. Por interpolación de Newton se extrae en módulo el producto de las distancias iniciales, dejando en la columna $j$ las diferencias divididas $f[a_1,\ldots,a_j]$. Cada entrada de la fila $i$ se acota por $C_k e^{-c z_i^2}$ por la fórmula de valor medio con derivadas hasta orden $k-1$. Las derivas acotadas multiplican la densidad como máximo por $C_k\exp(\sum_i |z_i|)$ porque no cambian los puentes dados los extremos. Esto es integrable contra el mayorante gaussiano. Dentro de cada grupo las distancias iniciales no superan $k$, de modo que se pueden truncar a uno cambiando la constante. Entre grupos el factor pedido es uno.

### Pruebas sucesivas

Exigimos los acercamientos de la palabra en $[0,a]$, $0\le a\le d_k+1$, y supervivencia hasta $a+1$. Tomamos los tiempos de primera entrada sucesiva en las franjas cerradas, permitiendo simultaneidad. Formalmente se truncan en $a$ y se conserva el indicador de que cada prueba que se ha usado hasta entonces haya dado en su franja. Por continuidad, si existen tiempos admisibles la elección de las primeras entradas tiene éxito. La última vez, Markov fuerte y (Supervivencia múltiple) acotan el costo restante por el polinomio de la palabra completa en la posición desplazada.

En esa posición (Borrado) retira la última letra a costo $C_k\epsilon$. Se descarta la condición de acierto de esa última prueba y se usa (Retroceso) para volver a la penúltima entrada con el polinomio del prefijo. Se retienen el éxito de las pruebas anteriores y la supervivencia hasta el corte en que evaluamos el polinomio. Continuamos hasta la primera entrada. El último borrado deja el polinomio uno. Obtenemos $C_k\epsilon^j$ uniformemente en el estado inicial.

## 4. Paso a puentes

Se procede como en N327 §4. Para $t\in[0,1)$, en tiempo nuevo $s=t/(1-t)$, los procesos $X_a(t)/(1-t)$ son movimientos brownianos independientes de varianza dos, con derivas $X_a(1)$. Se verifica con la media y la covarianza. Se resta una deriva común, dejando módulos de a lo sumo $m$. El orden se conserva en todos los tiempos finitos. Las pruebas quedan en $[0,1/c]$ con umbral a lo sumo $\epsilon/c$.

Dividimos en piezas de duración $m^{-2}$, prolongando la última. Hay $O_{k,c}(m^{2j})$ listas de índices no decrecientes para los acercamientos. En una lista fijada, cada bloque de piezas ocupadas consecutivas recibe una pieza más a derecha sólo para supervivencia. Los bloques así extendidos tienen interiores disjuntos. Por dilatación del tiempo por $m^2$ y altura por $m$, las derivas quedan acotadas por uno y el umbral por $m\epsilon/c$. Cada bloque corresponde a una subpalabra consecutiva, reducida porque un acortamiento acortaría la palabra entera. Por §3 su probabilidad, a inicio ordenado fijado, está acotada por $C_k(m\epsilon/c)^{j'}$ para sus $j'$ acercamientos. Los comienzos no ordenados son inadmisibles. Por Markov a los comienzos prefijados se multiplican estas cotas, sin reclamar nada en los huecos entre bloques. Sumando sobre las listas resulta (Palabra).

## 5. Déficit desde un origen común

Sea $S$ la hoja de duración uno, $S^{(k)}$ su versión de $k$ caminos y $D^{(k)}$ el déficit frente a la suma de las hojas escalares. Con $q$ en orden creciente débil,
$$
  \mathbb P\{\exists q\in[-v,v]^k_{\le}\colon
                            D^{(k)}(0^k,q)\le\epsilon\}
                  \le C_k v^{d_k}\epsilon^{d_k}.
                  \tag{Déficit múltiple}
$$
La ley y las convenciones de la hoja extendida son las mismas de [N330 §1](triple_exacto.md), ahora para $k$. Por [Dauvergne y Zhang v5, (62)](https://arxiv.org/pdf/2102.00954v5#page=47), con las líneas parabólicas $\mathfrak A$ se parte de la suma de las primeras $k$ líneas en $q_1$ y se suman las longitudes de los caminos disjuntos que van desde allí hasta $q_l$, $1\le l\le k$, todos terminando en la primera línea. Se puede usar la descripción usual con un camino en cada nivel $l$ en $q_1$ que termina en $q_l$. Al separar los destinos y leer la familia a la derecha de $q_1$, el primero termina inmediatamente, los restantes tienen como niveles más altos posibles $2,\ldots,k$ en ese orden. Los saltos iniciales desde el nivel $k$ hasta esos niveles no aportan longitud. Los tiempos de saltos intermedios se pueden tomar débilmente ordenados.

En detalle, a derecha inmediata de $q_1$ quedan $k-1$ caminos en niveles distintos y ordenados. El que termina en $q_l$ tiene índice a lo sumo $l$, pues hay $k-l$ índices mayores. Se completan con saltos instantáneos los niveles omitidos desde $l$. Para $i<l$ sea $u_{i,l}$ el momento del salto desde la línea $i+1$ a la línea $i$ del camino $l$. Entonces
$$
                  u_{i+1,l}\le u_{i,l},
            \qquad u_{i,l}\le u_{i+1,l+1}
$$
cuando existen los índices. La segunda desigualdad usa que el camino $l+1$ puede entrar en el nivel $i+1$ sólo después de que el camino $l$ lo haya dejado. Si lo hiciera antes, en un intervalo abierto antes de $u_{i,l}$ la línea del camino $l$ tendría índice mayor o igual que la del camino $l+1$. Esto contradice la convención de orden estricto en las porciones comunes. Los saltos instantáneos se incluyen por las desigualdades débiles. Para destinos repetidos se pasa al límite desde vectores estrictos por continuidad de la hoja, de las líneas y compacidad de los tiempos.

Por telescopado, el déficit con los saltos óptimos es la suma de las $d_k$ brechas
$$
          \mathfrak A_i(u_{i,l})-\mathfrak A_{i+1}(u_{i,l}).
$$
Basta incluso usar familias que se aproximan al supremo y pasar al límite de los tiempos. Así todas las brechas pedidas son $\le\epsilon$ cuando el déficit lo es.

En el orden por $l$ creciente e $i$ decreciente dentro de cada $l$, la lista de índices de brechas es
$$
                 1,\quad 2,1,\quad 3,2,1,\quad\ldots,\quad k-1,\ldots,1 .
$$
Es una expresión reducida de la inversión total, pues cada bloque lleva el nuevo valor al primer lugar y deja los demás en orden invertido. Al ordenar establemente por tiempos sólo se permutan letras que conmutan. En efecto si $l<l'$ e $i'\le i+1$, las dos familias de desigualdades anteriores implican $u_{i,l}\le u_{i',l'}$. Primero se pasa al índice $i+1$ de la columna siguiente, luego se vuelve al índice $i$ si es preciso seguir avanzando, y en la última columna se llega a $i'$. Por tanto todo par invertido por la ordenación tiene índices a distancia mayor que uno. Se pueden hacer sólo intercambios adyacentes de esos pares, preservando el producto y la longitud. Con empates se conserva el orden original de las letras empatadas. Resulta una de un número finito, dependiente sólo de $k$, de palabras reducidas.

### Integración de las probabilidades de remuestreo

Explicamos la extensión de N328 §§5–6 y N330 §2, para que no se suponga el control de tres líneas para un número mayor. Las leyes externas de las líneas que se invocan allí se tienen para todo número fijo. En particular se usa [Corwin y Hammond v2, lemas 2.6 y 2.7 y teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=6) y la cola $C_k e^{-c_k a^{3/2}}$ de los valores compensados en un punto para las primeras $k+1$ líneas, por [Dauvergne y Virág v4, teorema 3.1](https://arxiv.org/pdf/1812.00311v4#page=11) y el límite en N328 §5. Todos los parámetros de los momentos y todas las ventanas son deterministas.

La estimación (O2) de N328 permanece con constantes de $k$. En (O1), con $l\le k+1$ líneas, se quita la barrera inferior y se bajan las puntas en $i\sqrt r$ para la línea $i$. La probabilidad de orden de las libres se minora por $c_l(r/T)^{d_l}$ al reducir todos los huecos a $\sqrt r$ y evaluar el determinante. El término $l\sqrt r$ se absorbe en $a/4$ para $a\ge C_k(\sqrt r+r^2)$. La demostración por reversibilidad y suma sobre las escalas se aplica con la potencia $d_{k+1}$ en lugar de seis. El factor polinómico se absorbe de nuevo en la cola gaussiana. Basta en particular, para longitud $t\ge1$, una oscilación compensada acotada por $C_k(t^2+\sqrt t\,U)$ con $U$ de cola $C_ke^{-c_k u^2}$. La estacionariedad y reversibilidad de cualquier cantidad fija de líneas compensadas se obtienen del núcleo extendido de Airy, que se transpone al invertir el parámetro.

Para una ventana $I$ de largo $t\ge1$ y su ampliación $J$ con $S=Kt$, se quita la barrera de la línea $k+1$. En la notación de (Aceptación) de N328 se usan ahora los primeros $k$ puentes. Los cambios de condicionamiento y el cociente $\mu(N)^{-1}$ son idénticos, al desintegrar puentes de $k$ coordenadas. En (Empuje) tomamos
$$
  D=\sqrt t+\operatorname{osc}_{[0,t]} f,\qquad
  M=\sqrt S+\operatorname{osc}_{[-S,S]} f+
                 \max_{i\le k}|x_i-y_i|
$$
tras el mismo cambio afín, con $f$ la línea $k+1$. Al dominar las puntas se suman $M+(k+1-i)\sqrt S$ a ambas de cada línea.

El evento de amplitudes de las fluctuaciones de las cuerdas $\le\sqrt S/3$ da probabilidad $\ge c_k$ para el condicionamiento exterior con las puntas elevadas y acota por arriba los valores en los dos cortes interiores. Para $\mu$ se usa la dominación de dichos extremos. Se trasladan los cortes $0,t$ por $(k+1-i)D$ en la coordenada $i$ y se extiende por tramos afines. Los productos escalares del cociente de densidades involucran ahora $k$ coordenadas con desplazamiento positivo y se conserva
$$
        \mu(N)\ge c_k e^{-C_k(D^2+DM)/S}.
$$
En el tramo central con los cortes elevados sigue bastando que los $k$ puentes libres estén a distancia $\le\sqrt t/3$ de sus cuerdas. Por la cota de oscilación, el exponente del costo en el inverso está acotado por $C_{k,K}t^3+C_k K^{-1/2}U^2$. Elegimos $K$ suficientemente grande según $k$ para el momento $2d_k$ del inverso. Esto se refiere a $1/\mu(N)$, es decir al **promedio condicional** de $Z_I^{-1}$ de N328.

Con $m_I=1+\mathfrak A_1(\sup I)-\mathfrak A_k(\sup I)$, se tiene
$$
        \mathbb E[m_I^{3d_k}Z_I^{-1}\mid\mathcal F_J]
                   =\mu(m_I^{3d_k})/\mu(N).
$$
Por el mismo aumento de las puntas, $\mu(m_I^{3d_k})\le C_k(1+M+y_1-f(S))^{3d_k}$ como en N330 §2. Tiene momento $2d_k$ uniformemente para longitudes $t$ en cada intervalo acotado de $[1,\infty)$. Por Cauchy–Schwarz se obtiene la cota uniforme en $L^{d_k}$ para el promedio condicional ponderado de la izquierda.

Se usa la cobertura de N328 §6.2 con hasta $d_k$ abscisas. Preparamos deterministamente cada lista ordenada de celdas enteras y cada palabra. En torno a cada celda se toma primero su ventana de longitud tres y se fusionan dos ventanas vecinas cuyas ampliaciones se toquen. Se conserva el orden de los grupos y hay a lo sumo $d_k-1$ fusiones. Basta buscar vecinos. Los centros de las ampliaciones, que son los extremos izquierdos de las ventanas, están en orden. Si todas las ampliaciones adyacentes son disjuntas lo son todas. En cada operación se multiplica la cota de longitud a lo sumo por $2K+1$. Así se obtienen ventanas de longitudes entre 3 y $T_*=3(2K+1)^{d_k-1}$ con ampliaciones disjuntas. Cada abscisa queda por lo menos a distancia uno del borde de su ventana.

Las pruebas en cada ventana final corresponden a un segmento consecutivo de $j_I$ letras de la palabra, también reducido. Desintegrando en la unión de las ventanas y quitando la barrera inferior sólo en los numeradores, por (Palabra) con $c=1/(2T_*)$ el mayorante condicional para la lista es
$$
       C_k\epsilon^{d_k}\prod_I m_I^{3d_k} Z_I^{-1}.
$$
La normalización de la duración de cada ventana a uno disminuye el umbral y la amplitud final. El producto tiene esperanza acotada por independencia condicional en las ampliaciones disjuntas y Hölder para a lo sumo $d_k$ promedios. El número de listas es $O_k(v^{d_k})$. Esto da (Déficit múltiple).

## 6. Recurrencia

Adaptamos N330 §§3–6 con $p=d_k/2$. Póngase $x=hv^2$, $F= \mathbb P(A_k(h,v))$. Seguimos con los mismos tiempos y radios
$$
 t_j=2^j h^{3/2}\le1/(4v^3),\qquad H_j=Mh\,2^{5j/6}
$$
para $0<x\le1/8$. Se entiende $M$ como parámetro nuevo de la recurrencia. (Transversal) y (Salida) se refieren al control de **todos** los cortes escalares y no dependen de cuántos caminos testigos haya. Ante un fallo se retiene ahora el evento $A'_i$ de $k$ geodésicas en la losa desde el siguiente corte bueno hasta uno, entre ventanas de radios $H_i,v$. Se aplica independencia a los sucesos necesarios como en N330, sin condicionar en la elección de este corte.

Con el primer corte bueno, en el sentido de $U_0$ de N330, la cota (Interior) usa aquí el máximo de valores escalares y de $S^{(k)}_{0,t_0}(0^k,z)$ para $z$ ordenado en la primera ventana. A escala $\sqrt h$ este máximo en módulo tiene ley fija para cada $M,k$, finito por continuidad. El fallo de la cota $K_0$ se paga otra vez junto a $A'_0$ por independencia. Si se cumple, todos los testigos tienen cortes interiores estrictamente ordenados. El cálculo del déficit tras concatenar hasta los cortes da ahora $(3k+1) K_0\sqrt h$, porque hay $k$ diferencias de hojas acotadas cada una por $2K_0\sqrt h$ y otros $k+1$ términos. (Déficit múltiple) da un costo $C_k K_0^{2p}x^p$.

Se toma $N>5p+6$ para (Transversal), de modo que $N/4>p$. Si $C_0 x'^p$ sirve para $x'\ge2x$, se obtiene
$$
 \begin{aligned}
 F\le\ & (C_k K_0^{2p}+C_N M^{-N})x^p\\
       &+ C_0 x^p (2M)^p \left(\varepsilon_{k,M}(K_0)+
                       C_N M^{-N}\sum_{j\ge0}2^{-jN/6+5p(j+1)/6}\right).
 \end{aligned}
$$
En efecto el parámetro de $A'_i$ es $x_i=H_i v^2/(1-t_i)^2\in[Mx,2M 2^{5i/6}x]$. El término $\varepsilon_{k,M}(K_0)$ es la probabilidad indicada de exceso en la primera losa. La serie converge. Se elige primero $M$ para absorber el segundo término del paréntesis con su prefactor, después $K_0$ para el primero, y se fija $C_0$ grande. La inducción descendente diádica y la inclusión para $h=0$ dan (Varias).

Para $k=2,3$ se obtienen los exponentes $1/2,3/2$ en el radio inicial. Para $k=4$ se obtiene $3$. Se trata de cotas superiores y no de equivalentes. La aplicación de la de $k=3$ a la separación de perfiles sólo necesita una potencia ligeramente menor y ya tiene la vía de N328. Las cotas no identifican la distribución de ningún campo de OSBD sin la comparación adicional de las barreras.

