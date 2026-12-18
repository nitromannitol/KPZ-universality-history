# 054 · Aristas estrictas y coste exponencial de los contactos

14 de diciembre de 2026, versión 1. BD bilateral lateral de tasa uno en la recta, con entrada de equilibrio minimizante y muestreo ordinario. Usamos 001 v2 §§1–3, 002 v2 §1, 018 v1 §3, 022 v1 §§1–4, 030 v1 §1, 031 v1 §2 y 053 v1 §§1–5. La demostración adapta avances/objetivo_2/forma/aristas.md §§1–7 y bandas.md §3 del programa de densidad fija, copia del 14 de diciembre. Se usan duraciones polinómicas, los dos sentidos de la arista y la comparación con desplazamientos con signo. El intervalo efectivo de pendientes puede contraerse con la antigüedad total considerada.

## 1. Dos destinos y una arista

Sean $K,K'$ como en 053 §3 con (168) en $K'$, y sea $r\in K$ con (176) para $0<\alpha\le1$, $c\in\partial v(r)$ y parámetros fijos. Sea $\epsilon>0$. Todo el argumento es uniforme para $N\ge2$ y procesos de pendiente $q\in K$ tales que
$$
                             |q-r|\le N^{-\epsilon}.
$$
Fijemos dos destinos, con alturas finales $F,G$ y el menor tiempo terminal igual a cero. Pueden estar a tiempos diferentes. En el corte $u\in[-N,0)$ escribamos $P_k,Q_k$ para los premios de las conexiones hacia ellos, respectivamente, con $-\infty$ en falta de acceso. Orientemos las aristas hacia la derecha, $j=i+1$. Todo vale por reflexión para la orientación opuesta, cambiando las pendientes y la dirección por sus opuestas. Usamos la notación de 053 §1 con
$$
 \begin{aligned}
   J_i&=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\\
   b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\\
   D_i&=\max(F-P_i,G-Q_j)-h_i(u).
 \end{aligned}
$$
En $J_i$ se cumplen $b_{i,i},b_{i,j}\ge0$. Se tiene $\Lambda(1)\le C N^2$ por el cono del destino temprano, pues uno de $i,j$ tiene acceso a él. Afirmamos que para algún $b$ fijo
$$
        \Lambda(D_i\le z)\le C(1+z)^b
                 \qquad(z\ge0)
 \tag{323}
$$
independientemente de las posiciones y de la separación temporal de los destinos. La conclusión para los contactos se dará en §7.

Para cada nivel entero $l$ dividimos los sitios viables, con al menos un acceso, según $Q_k\le P_k+l$ o $Q_k>P_k+l$. Llamamos $M_l^F,M_l^G$ a los máximos respectivos de $h_k+P_k$ y $h_k+Q_k$, con valor $-\infty$ en vacío. Cada máximo es no decreciente con el corte hasta el primer destino. En efecto se puede seguir desde cualquier candidato una continuación óptima de su lado. Cambiar de clase en un corte posterior permitiría empalmar el otro premio allí y contradiría su clase inicial. El puntaje en el nuevo corte no disminuye al usar la altura verdadera.

En cada corte hay a lo sumo una arista orientada que cumpla $J_i$ y
$$
                      Q_i-P_i\le l<Q_j-P_j .
 \tag{324}
$$
Supongamos primero que $F$ es temprano en $x$. En su corte, sean $C_y$ los premios hacia $G$ y denotemos por $H(k,y)$ el núcleo desde $u$ a ese corte. En el intervalo de acceso a $F$ se cumple $Q_k>P_k+l$ si y sólo si para algún $y$ se tiene $H(k,y)+C_y>H(k,x)+l$. Para cada $y\le x$ el suceso define un intervalo inicial, y para cada $y\ge x$ uno final, por intercambio de continuaciones. En efecto dos pares en orden cruzado y accesibles garantizan también los dos accesos del orden directo y la desigualdad de Monge. El acceso a $x$ es un intervalo, pues una trayectoria desde un sitio exterior pasa por las posiciones intermedias, donde se podría esperar para seguirla. Los sitios viables sin acceso a $F$ pertenecen a la segunda clase. Así la primera clase es un intervalo en la lista viable y sólo tiene una salida hacia la derecha. Si $G$ es temprano se intercambian los destinos usando $-l-1$ por integralidad. Ahora la segunda clase es un intervalo y sólo tiene una entrada por la izquierda. La prueba incluye tiempos iguales.

## 2. Escalas y ganancia hacia la arista

Con $\tau,R_t,E_t$ de 053 §4, elijamos $d_0'=\lceil10/\tau\rceil$. Para un parámetro $h_0$ grande a fijar y $z\ge0$ pongamos
$$
 \begin{gathered}
    h=h_0(1+z),\quad P=\lceil h^{d_0'}\rceil,\quad
             W=10P,\qquad Z=W^4,\\
    L=\lceil Z^{d_0'}\rceil,\quad a=L\lceil L^{d_0'}\rceil,
                          \qquad S=2a .
 \end{gathered}
$$
El símbolo $P$ sin índice aquí es una duración. Fijemos un entero $d$ tal que $S Z^2\le C h^d$, y $b>\max(d,6d/\epsilon)$. Para $z>N^{\epsilon/(2d)}$ basta la cota cruda de $\Lambda(1)$ para (323). Para $z\le N^{\epsilon/(2d)}$ tenemos $S|q-r|\le1$ cuando $N$ es suficientemente grande según $h_0$. Los $N$ acotados según $h_0$ se tratarán al final por la cota cruda.

Sea $A$ como en 053 con ese $b$. Llamaremos error a una cantidad acotada por $C_m A h^{-m}$ para cada $m>0$, con constantes independientes de $h_0$ una vez grande. En presencia de $D_i\le Z$ se pagan como errores los fallos de (319) en las duraciones $P,L,a,S$, hacia sitios prescritos por el futuro y con antigüedades finales $\le S$, aun tras una unión de tamaño polinómico en $h$, por (320). También son errores los fallos de pruebas de relojes de las últimas $S$ unidades, con posibles auxiliares independientes, cuya probabilidad condicional en (317) sea menor que toda potencia inversa de $h$. Lo mismo rige para excedencias de gradientes a nivel $h$ en cualquier lista polinómica de tiempos y sitios prefijados o fijados por el futuro en el sentido de (317). Para sitios elegidos después de observar un recorrido haremos la unión sobre todo el rango permitido.

Abreviemos $Y=h_i(u)$ y $h_k=h_k(u)$. Sea $E$ la condición
$$
 \begin{aligned}
  h_k+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
  h_k&\le Y+Z,\quad b_{i,k}\le Z,\quad h_k+b_{i,k}\le Y+Z
                                      &&(|k-i|\le W).
 \end{aligned}
 \tag{325}
$$
Se tiene $E\subset\{D_i\le Z\}$ y
$$
                 \Lambda(D_i\le z)\le C\Lambda(E)+\text{error}.
 \tag{326}
$$
En las $P$ unidades previas a cada prueba aumentamos la tasa en $12h/P$ dentro de la banda de (319) hacia $i$ de radio $R_P$. Fuera de errores el óptimo original hacia $i$ queda en ella. En su gráfico las marcas extra de un proceso independiente permiten ganar $6h$ con probabilidad condicional al menos $3/4$, pues la media de los nuevos cobros es $12h$. Esto no cambia las posiciones elegidas. La densidad del ambiente aumentado con respecto al ordinario en la banda de volumen $V$ es $e^{-\lambda V}(1+\lambda)^m$ con $\lambda=12h/P$ y $m$ el conteo del ambiente aumentado al evaluarla tras la adición. Se tiene $\lambda^2 V\le C h^2 P^{-8\tau}$. La probabilidad ordinaria conjunta de que esta densidad supere dos tras la adición es menor que toda potencia inversa de $h$. En efecto su logaritmo bajo la ley aumentada tiene media $O(\lambda^2 V)$ y una desviación constante exige un cambio de conteo de orden $1/\lambda$. La cota exponencial de Poisson tiene exponente al menos una constante por $\min(1/\lambda,1/(\lambda^2 V))$. Es una prueba admitida en (317).

Salvo errores ningún sitio a distancia mayor que $W$ mejora, pues la banda está dentro de radio $2P$ y se necesitaría un avance de al menos $8P$ en tiempo $P$ con tasa a lo sumo dos por sitio. Basta sumar sobre las posibles posiciones de salida de la banda y usar los alcances de Poisson en ambas direcciones. En radio $W$ las listas que terminan en cada sitio en duración $P$ en el ambiente aumentado tienen largo $\le40P$ salvo fallo exponencial, por la cota factorial con tasa dos. Pedimos también $|\eta|\le P$ en radio $60P$ en el corte inicial y en el final ordinario. Por la opción de esperar, los aumentos en los sitios próximos son entonces $\le C P^2$. En la entrada ordinaria al corte $u$ las diferencias respecto de $Y$ en radio $W$ cuestan $\le C P^2$, así que $D_i\le z$ da allí $b_{i,k}\le z+C P^2$. Junto con la ganancia de $6h$ en $i$ esto garantiza (325) en el ambiente aumentado. Integrando el éxito, hasta densidad dos, con la entrada anterior y el futuro intactos, se obtiene (326).

## 3. Las cajas que toca un óptimo

Fijemos la entrada a tiempo $u-S$ y el futuro posterior a $u$. Elegimos una ruta óptima $\chi$ desde esa entrada hacia $i$ a tiempo $u$ por un orden determinista de las listas de marcas y decisiones que las certifican. Se permite omitir permanencias, sin que ello aumente el máximo, y se admite la lista vacía. Podemos usar el orden por premio incluyendo la entrada y luego un orden lexicográfico fijo de los datos. Hay sólo una cantidad finita de listas candidatas casi seguramente por los conos de 001.

Por la fórmula de adición múltiple de Poisson, a lista insertada $\pi$ fija, la condición $E_\pi$ de que se cumpla $E$ y sea ésa la elegida es decreciente en las marcas de fondo. La existencia de cualquier lista preferible se conservaría al agregar marcas. El valor $Y$ en (325) se sustituye por el de la lista, $Y_\pi$, y quedan sólo cotas superiores sobre las demás alturas. Al integrar las probabilidades de $E_\pi$ sobre listas, entradas y futuros con los pesos de $\Lambda$ se obtiene $\Lambda(E)$. En detalle, por número de marcas y palabra de columnas y decisiones se integra sobre tiempos ordenados con densidad uno, también al repetir columnas por el momento factorial. Cada realización contribuye una sola vez en la suma sobre los certificados elegidos. Se usa Tonelli y se puede incluir cualquier condición adicional sobre la lista y el ambiente.

Dividimos las $S$ unidades de tiempo en intervalos de longitud $L$. En cada uno hacemos cajas de ancho $\lceil R_L\rceil$ en la coordenada $x-i+c(u-t)$ para la posición $x$ al tiempo $t$, con paredes en múltiplos de ese ancho. Retenemos las que tocan $[-4R_S,4R_S]$ en esa coordenada, usando intervalos semiabiertos para las medidas. Sea $\mathcal B$ la unión, de volumen $\le C S R_S$. Retiramos de ella en cada tramo todas las cajas cuyo cierre toca la ruta de $\pi$, incluyendo ambos sitios en cada salto y ambos lados en los cortes. Llamemos $\mathcal U_\pi$ a las retiradas y $\mathcal R_\pi$ a las restantes, que no contienen marcas de la lista.

Llamamos regular a la lista si se retiran a lo sumo $C_0$ cajas en cada tramo, con $C_0$ grande fijo. El coste de $E$ con $\chi$ irregular es un error. En efecto se pide (319) hacia $i$ en duración $S$ y hacia todas las posibles posiciones a distancia $\le3S$ de $i$ en los cortes de duración $L$. Cada prefijo de un óptimo es óptimo, y cada pieza lo es a partir del perfil ordinario de su corte inicial. Así la variación transversal en cada tramo está dentro de un intervalo de longitud $2R_L$ fuera de errores. Para una lista regular las secciones de $\mathcal U_\pi$ tienen a lo sumo $C R_L$ sitios.

## 4. Aumentar la tasa lejos del certificado

Sea $Q_\pi^{\rm ext}$ la existencia de una ruta desde la entrada a alguna posición a distancia $\le W$ de $i$ en $u$, de valor incluyendo la entrada $\ge Y_\pi-2Z$ y tiempo de ocupación de $\mathcal R_\pi$ de al menos $S/4$. Puede usar marcas de la lista. Probaremos
$$
       \Lambda(E)\le4\Lambda(E,(Q_\chi^{\rm ext})^c)+\text{error}.
 \tag{327}
$$
A lista fija en la suma de §3 aumentamos la tasa del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. Si en el ambiente original con la lista ocurren $E_\pi$ y $Q_\pi^{\rm ext}$, al testigo de este último se le pueden añadir cobros de media al menos $10Z$, conservando el itinerario. Salvo fallo de probabilidad condicional $\le C e^{-d_1 Z}$ se supera $Y_\pi+Z$, lo que impide $E_\pi$. Como $E_\pi$ es decreciente, la ley aumentada del fondo satisface
$$
       \mathbb P_+(E_\pi)\le
       \mathbb P(E_\pi,(Q_\pi^{\rm ext})^c)+C e^{-d_1 Z}\mathbb P(E_\pi).
$$
El último término reintegrado es un error por $\Lambda(E)\le A w(Z)$.

En el otro sentido escribimos la probabilidad bajo $\mathbb P_+$ como la esperanza ordinaria de la densidad por el indicador de $E_\pi$. En $\mathcal R_\pi$ el conteo de fondo es el de todos los relojes porque ahí no hay marcas de la lista. Al volver al ambiente original exigimos para $\mathcal B$ y cada caja individual de volumen $V$ que su conteo dista de $V$ a lo sumo $(1+\sqrt V)\log^2 S$. El coste es un error por Chernoff y (317), ya que son cajas deterministas para cada prueba y su número es polinómico en $h$. Para una lista regular restamos de $\mathcal B$ sólo $O(S/L)$ cajas. Por tanto el logaritmo de la densidad en módulo es a lo sumo
$$
 \begin{aligned}
   &C\lambda^2 S R_S+
        C\lambda\log^2 S\big(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\big)\\
   &\hspace{12mm}\le C Z^2 S^{-8\tau}
            +C Z\log^2 S(S^{-4\tau}+L^{-4\tau})=o(1).
 \end{aligned}
$$
Esto usa $L\ge Z^{10/\tau}$. El término integrado de la izquierda es al menos $\Lambda(E)/2$ menos errores. Se sigue (327), sin imponer una condición de regularidad al fondo en la comparación de las dos leyes.

## 5. Un rival disjunto en las mismas cajas

Denotemos por $Q_\pi^{\rm int}$ la existencia, en alguna de las dos mitades de duración $a$, de un camino de origen libre que no use ninguna marca del certificado en esa mitad, termine la mitad a distancia $\le3S$ de $i$, ocupe $\mathcal U_\pi$ durante al menos $a/2$ y tenga $Z_q\ge-E_a$ en esa mitad. Entonces
$$
                        \Lambda(E,Q_\chi^{\rm int})\le\text{error}.
 \tag{328}
$$
Basta usar listas regulares. A lista fija en la fórmula de adición, $Q_\pi^{\rm int}$ es creciente en el fondo y $E_\pi$ decreciente. La probabilidad de intersección se acota por el producto. Para esta asociación de Poisson basta condicionar en los conteos de particiones crecientes en precisión de cajas acotadas que agotan el espacio. Las medias condicionadas de funciones monótonas conservan esa monotonía en los conteos por acoplamiento de puntos uniformes. La asociación para variables independientes se sigue por iteración de la covarianza de dos funciones monótonas de una variable, y se pasa al límite por convergencia de martingalas.

El segundo ensayo sólo usa las marcas del fondo para el camino, con $\mathcal U_\pi$ ya determinista. La probabilidad es menor que toda potencia inversa de $h$ por (322), ya que $C R_L\le a^\tau$ y $6S+1\le a^2$ para $h$ grande. Al reintegrar el otro factor se paga a lo sumo $\Lambda(E)\le A w(Z)$, lo que prueba (328).

## 6. Cobrar cada prueba en un aumento de nivel

En $E$, salvo errores por (317) y (320), imponemos $|h_j-Y|\le h$ y lo siguiente. Todos los óptimos de equilibrio hacia los sitios en radio $W$ de $i$, durante la losa de longitud $S$, quedan en $\mathcal B$, están a distancia $\le3S$ de $i$ en el corte medio y en cada mitad tienen $Z_q\ge-E_a$. En efecto $W=o(R_S)$ y para cada mitad se hacen las pruebas hacia todas las posiciones posibles del corte final correspondiente. Los dos tramos son óptimos con la entrada verdadera de cada mitad.

En el intervalo de enteros de (324) elegimos $l$ lo más próximo posible a $l_*=Q_j-P_i$. Su distancia a $l_*$ es $\le Z+1$ pues $Q_i-P_i-l_*\le b_{i,i}\le Z$ y $l_*-(Q_j-P_j)\le b_{i,j}\le Z$, permitiendo extremos infinitos. Además $F-Y-P_i\in[0,Z]$ y $G-Y-Q_j\in[-h,Z]$. Por ello
$$
          |l-(G-F)|\le5Z,\qquad
          M_l^F(u)\ge F-Z,\qquad M_l^G(u)\ge G-2Z .
 \tag{329}
$$
Ambos ganadores de clase quedan en radio $W$ por (325), pues $i$ y $j$ ofrecen puntajes al menos $Y+P_i$ y $Y-h+Q_j$ en sus respectivos lados. En radio $W$ los precios normalizados cuestan a lo sumo $Z$, por lo que las alturas ordinarias de los ganadores son al menos $Y-Z-h\ge Y-2Z$.

Supongamos además que no ocurren $Q_\chi^{\rm ext}$ ni $Q_\chi^{\rm int}$. Si ninguno de los dos máximos de (329) aumentó en las últimas $S$ unidades, seguimos desde un ganador de cada clase a tiempo $u-S$ una continuación óptima para su premio. Ambas rutas permanecen en su clase, realizan la altura ordinaria a cada corte y dan el máximo de clase durante toda la losa. En efecto la clase se conserva por §1 y cualquier aumento de puntaje al formar el óptimo ordinario del prefijo aumentaría el máximo de su clase.

Si la primera ruta encuentra a $\chi$ y luego la segunda también, se puede partir del origen de la primera, pasar por ese trozo de $\chi$ y continuar hacia $G$ por la segunda. Las alturas en ambos empalmes son las ordinarias. El precio hacia $G$ desde el primer origen está acotado por el suyo hacia $F$ más $l$. Por tanto $M_l^G\le M_l^F+l$. Si se pueden hacer los encuentros en el orden inverso se obtiene $M_l^G>M_l^F+l$ por la desigualdad estricta del otro origen. En ambas comparaciones se puede usar un encuentro antes de la marca o después de ella, asignándola una sola vez. No pueden darse los dos órdenes. En particular en una de las dos mitades una de las rutas evita por completo a $\chi$. Si ambas rutas la encontraran en cada mitad, se empalmaría desde el encuentro de una en la primera mitad hasta el de la otra en la segunda, en cualquiera de los dos órdenes. El corte medio es determinista para la prueba y no tiene marca casi seguramente.

La ruta que la evita en una mitad termina la losa con altura al menos $Y-2Z$, queda en $\mathcal B$ y pasa menos de $S/4$ en $\mathcal R_\chi$ por ausencia de $Q_\chi^{\rm ext}$. Por tanto en la mitad disjunta ocupa $\mathcal U_\chi$ al menos $S/4=a/2$ y no utiliza marcas de la lista allí. Su premio y posición final en esa mitad se controlaron al inicio de §6. Esto contradice la ausencia de $Q_\chi^{\rm int}$.

Así en las últimas $S$ unidades algún máximo aumentó. Contamos ahora en una sola realización con ancla anterior a $-N-S$. Hay a lo sumo $10 Z+1$ niveles posibles en todo el intervalo por (329), y por (324) a lo sumo una arista por nivel y corte. El último aumento de uno de los máximos antes del corte tiene valor posterior a distancia $\le2Z$ de la correspondiente altura final. Cada máximo de valores enteros no decrecientes tiene a lo sumo $2Z+1$ aumentos de esa clase, incluyendo un posible salto desde $-\infty$. En el intervalo finito sólo hay finitos cambios relevantes por los conos. Cada aumento se cobra por una longitud de tiempo a lo sumo $S$. Con (326)–(328) obtenemos
$$
              \Lambda(D_i\le z)\le C S Z^2 + C' A h^{-1}.
$$
Elegimos $h_0$ suficientemente grande para que $C'/h_0\le1/2$, pues $b$ y las potencias de las escalas ya se fijaron antes. Dividiendo por $w(z)$, usando $S Z^2\le C h_0^d(1+z)^d$ y las cotas crudas de §2 en los demás casos, resulta $A\le C''+A/2$. Su finitud de antemano prueba (323).

## 7. Contactos con amplitud grande

En la notación de 022 §§2–4, para cada arista se usan las dos inserciones potenciales en columnas vecinas. Se orienta para que $b_i'=h_i+f_i\ge b_j'=h_j+f_j$, con $j=i\pm1$. Denotemos por $m_i=f_i+f_j$ la suma de las actividades y por $k_i$ el número de antecesoras de las tres columnas $i-1,i,i+1$ en la unidad anterior al corte en el sentido de 018 §3. Para la pareja de lecturas $F,G$, con $X,d$ de 022, se tiene para algún $\delta>0$
$$
       \int_{-N}^0\mathbb E\sum_{\rm aristas}
           \mathbf1_{\{X_F>0,\ d_G>d_F\}} e^{\delta(m_i+k_i)}\,du\le C .
 \tag{330}
$$
En la suma se usa la orientación elegida, y en el mismo intervalo se puede invertir el orden de las lecturas. Las constantes son uniformes con los parámetros de §1.

En efecto la primera condición implica $b_i'+P_i>F$ y $d_F=(P_j-P_i)^+$. La segunda exige $b_i'+Q_j>G$ y da $d_G\le(Q_j-Q_i)^+$ con la interpretación usual si $Q_i=-\infty$. Así se tienen los accesos $P_i,Q_j$ y la desigualdad estricta de $J_i$, incluso en presencia de inaccesibilidad cruzada. Como $F-P_i,G-Q_j\le b_i'$ resulta $D_i\le f_i$. Se puede separar según las dos orientaciones geométricas, descartando después la condición de orientación aleatoria.

En $n\le m_i+k_i<n+1$ basta entonces $D_i\le n+1$. Para $n$ grande o bien $k_i\ge n/4$ o bien alguno de los gradientes locales tiene módulo $\ge n/4$. Para el conteo de antecesoras se aplica la primera cota de (317) con duración uno y la cola exponencial de 018 §3. Para los gradientes se usa la segunda con antigüedad cero. En ambos casos por (323) el coste es $\le C(2+n)^b e^{-d_2 n}$ para algún $d_2>0$. Elegir $\delta<d_2$ y sumar prueba (330). No hemos usado un signo de la variación de los potenciales ni una independencia de los relojes al volver a la misma columna.
