# 110 · Soporte de las geodésicas y exponente transversal

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta con adhesión lateral y relojes independientes unitarios de Poisson. Los retornos usan los mismos relojes. Empleamos 001 v2 §§1–4, 002 v2 §4, 085 v1 §6 con 086 v1 §13, 089 v1 §§1,5, 090 v1 §§1–6, 091 v1 §§1–6, 092 v1 §§4–5, 093 v1 §§1 y 6 y 109 v1 §§2–5. La ganancia en una caja se usa en pequeños intervalos de tiempo y las conexiones entre ellos pueden emplear sus mismos relojes. No se supone la identificación del paisaje.

## 1. Un tubo prefijado

Sea $K$ compacto de pendientes interiores, $q\in K$, $c=v'(q)$. Medimos tiempo, posición y ganancia de una trayectoria con premio físico $Q$ de $i$ a $j$ en duración física $t$ mediante
$$
 \begin{gathered}
       B=T^{1/3},\qquad R=T^{2/3},\qquad
       x(i,u)=(i-b-cuT)/R,\qquad 0\le u\le1,\\
                  U=(Q+q(j-i)-tv(q))/B .
 \end{gathered}
 \tag{802}
$$
Aquí $b$ es un ancla real determinista y $u$ la fecha física dividida por $T$. Por (795) se pueden usar estas unidades en (640) y (655)–(657) cambiando constantes. Fijamos una función determinista $f$ en $[0,1]$ con $|f|\le A$ y constante de Lipschitz a lo sumo $L$. En las fechas 0 y 1 sean $i_0,i_1$ los sitios redondeados correspondientes a $f(0),f(1)$.

Exigimos llegada a $i_1$ y permitimos las siguientes entradas.
* En semilla se parte de $i_0$ y se maximiza $U$, con valor $-\infty$ si falla el acceso.
* En entrada libre se maximiza $U+S_i$ con $S_i=(h_i-h_{i_0}+q(i-i_0))/B$. Se usa la recta $h_i=-qi$, el equilibrio de pendiente $q$ o la recta con edad previa determinista arbitraria, siempre independiente de la losa.

Sea $M$ el máximo correspondiente y $\Pi_d$ el conjunto de las trayectorias de valor al menos $M-d$ en estas unidades. Para todo $\epsilon>0$, $d,H\ge0$ fijos, existen $p>0,T_0$ dependientes sólo de $K,A,L,\epsilon,d,H$ tales que para todo $T\ge T_0$
$$
 \mathbb P\left\{M\ge H,\quad
  \sup_{\pi\in\Pi_d}\ \sup_{0\le u\le1}
                    |x(\pi(uT),u)-f(u)|<\epsilon\right\}\ge p.
 \tag{803}
$$
Se incluyen ambas caras de los saltos. El mismo suceso de probabilidad $\ge p$ sirve simultáneamente para la semilla, la recta y una entrada aleatoria como las anteriores en el mismo ambiente. El enunciado es para cada $f$ prefijada.

## 2. Una malla de cilindros y los tramos entre visitas

Sea $k\ge2$ un entero grande y $0<\delta<1/(4k)$. En torno a cada fecha $j/k$, $1\le j<k$, tomamos el intervalo cerrado $J_j$ de longitud $\delta$ y el cilindro
$$
 C_j=\{(i,u): u\in J_j,\quad |x(i,u)-f(j/k)|\le 2/k\}.
$$
Su núcleo tiene el mismo intervalo y radio $1/k$. Es exterior el Poisson fuera de la unión de los núcleos. Los cilindros $C_0,C_k$ son sólo las puntas fijadas. En el exterior exigimos (655) para el techo de todos los caminos que usan únicamente marcas exteriores, con $V$ una constante fija grande $V_0$. Vale con probabilidad $\ge0.99$ independientemente de $k,\delta$, por (655) en toda la losa y la inclusión de familias de caminos al quitar marcas. Podemos siempre omitir un cobro. Exigimos además
$$
                 |S_i|\le V_0(1+|x(i,0)|)^{3/4}\quad(i\in\mathbb Z).
$$
Por (559) en radios $2^j R$, $j\ge0$, alrededor de $i_0$ y suma geométrica se satisface también con probabilidad $\ge0.99$ aumentando $V_0$. Llamamos $O$ a ambas exigencias.

Para una ruta completa, si visita $C_j$, cortamos el tramo de la primera a la última visita, con las caras temporales pertenecientes al cilindro. Se consideran todas las caras a lo largo del camino, incluso ambos lados de un cobro. Entre marcas la condición de pertenencia es cerrada. Por tanto los cortes extremos existen. Toda marca usada de un núcleo tiene sus dos caras en el cilindro, pues $R>k$ y el desplazamiento físico de un salto es uno. Así cada tramo complementario usa sólo marcas exteriores. Los cortes son compatibles y ninguna marca se cobra dos veces.

Cada tramo complementario termina en un cilindro, incluido $C_k$. Su última coordenada está acotada por $A+2$. Escribimos $P$ para su ganancia $U$ añadiendo $S_i$ si es el primer tramo de una entrada libre, y $D$ para su diámetro transversal. En $O$, por (655) con referencia en la última punta y $\Delta=(t+1)/T\le2$,
$$
        P\le C+C D^{3/4}-a\Delta^{-\theta}D
          \le C_0'-(a/2)\Delta^{-\theta}D .
 \tag{804}
$$
Las constantes son independientes de $k,\delta$. La primera cota usa que $|x(i,0)|\le A+2+D$ cuando se cuenta la entrada.

Sea $F$ la posibilidad, desde toda punta de $C_j$ hasta toda punta de $C_{j+1}$, $0\le j<k$, de conectar con $U\ge-1$ usando la losa completa. Pedimos las dos caras posibles en las puntas. Este suceso tiene probabilidad al menos $0.99$ para $k$ grande y luego $T$ grande. En efecto, en unidades de $T/k$ y con ancla transversal $b+Rf(j/k)$, las coordenadas de ambos cilindros están a distancia del eje $\le (L+3) k^{-1/3}$ para $T$ grande. Las duraciones están entre $1/2$ y 2 en esas unidades. Aplicamos (657) en cada pareja con $\rho=1/k$ y trasladamos al centro de (802). Salvo probabilidad $C_m k^{1-m}$ el módulo máximo de las ganancias óptimas es $\le C k^{-1/3+\theta/8}\le1$. Se usa el mismo $q$ a toda duración.

El suceso $F$ es creciente por adición de marcas. Aun si se crea una cara temporal nueva, se puede omitir la marca nueva y conectar como en esa fecha sin ella. La medibilidad de estas condiciones simultáneas se ve como en 091 §3, enumerando las marcas en los conos de las puntas posibles, partiendo los segmentos entre ellas por las fronteras móviles y usando en cada pieza las desigualdades afines en las fechas. A $T$ fijo hay un número finito de filas terminales en los cilindros, y prolongando verticalmente hasta $T$ se puede trabajar casi seguramente en un volumen finito.

## 3. Ganancia local y excursiones

Para $1\le j<k$, sea $W_j$ el supremo de $U$ de un camino entre dos puntas de $C_j$ en orden temporal, incluso a fechas variables y sin restricción en su interior. Se admiten los tramos vacíos. Este supremo es finito y medible como en §2. Para $N>1$ fijo, pedimos
$$
 \begin{aligned}
   W_j&\ge N,\\
    D&<\epsilon/4 \quad\text{para todo tramo entre puntas de } C_j
                                \text{ con } U\ge0 .
 \end{aligned}
 \tag{805}
$$
Demostramos que hay una elección de $\delta$ que permite (805) en todos los cilindros interiores junto con $F,O$, con probabilidad uniformemente positiva para $T$ grande.

Dividimos cada $J_j$ en $m$ pasos de duración física $s=\delta T/m$. Tomamos
$$
             \lambda=(s/T)^{1/3}=N/m,\qquad
                        \delta=N^3/m^2 .
$$
Primero fijamos $N,k$, luego $m$ grande y finalmente $T$ grande. En cada paso se pide una ruta entre los sitios redondeados del eje $x=f(j/k)$ en sus dos extremos, con $U\ge\lambda$, siempre a distancia transversal a lo sumo $C_1\lambda^2$ de ese eje. Por (640) en tiempo $s$ y (656) con celda inicial fija existe $C_1$ tal que la probabilidad es $\ge p_0>0$ uniformemente en el paso y $s$ grande. Es el argumento de (673) con las unidades de (802). Aumentando $m$ se tiene $C_1\lambda^2<1/k$ y el camino requiere sólo las marcas del núcleo. El suceso $E$ de todos estos éxitos es creciente y de probabilidad al menos $p_0^{m(k-1)}$ por independencia temporal. Al concatenar se obtiene $W_j\ge m\lambda=N$.

En cada paso exigimos además el techo sobre todos sus subtramos en la losa completa con el eje recién usado, por (655) en unidades de $s$, con constante $V\le m^{1/4}$. Condicionalmente a $E$, la probabilidad de incumplimiento en algún paso es a lo sumo
$$
                    C_r\, k m\,p_0^{-1}m^{-r/4}
$$
para todo $r$ fijo grande. En efecto la restricción de techo para un paso es independiente de los éxitos en los demás. No se divide por el coste de forzar todos los pasos.

Un tramo entre puntas de $C_j$ de diámetro $D$ tiene coordenada de módulo $\le(2/k+D)/\lambda^2$ en las unidades de los pasos. Al cortarlo la suma de los diámetros en esas unidades es al menos $D/\lambda^2$. Por aditividad de $U$ y los techos, con $0<\xi<\theta/8$,
$$
       U\le C m\lambda m^{1/4}\lambda^{-2\xi}(1+D)^\xi
                                     -a'\lambda^{-1}D .
 \tag{806}
$$
Esto incluye los pasos parciales usando $(1+t)/s\le2$ para duración $t\le s$. Si $U\ge0$, entonces $D/(1+D)^\xi\le C_N m^{-3/4+2\xi}$, lo que prueba la segunda exigencia de (805) al aumentar $m$.

Como $O$ depende sólo del exterior y de la entrada, $\mathbb P(O^c\mid E)\le0.02$. Por asociación de los dos sucesos crecientes $E,F$ en el Poisson, según 089 §5, $\mathbb P(F^c\mid E)\le0.01$. La unión de estos errores y el coste condicional de los techos da probabilidad al menos $p_0^{m(k-1)}/2$ para todas las exigencias. El argumento admite las vueltas reiteradas a la misma columna.

## 4. Comparación con todo itinerario

Sea $W=\sum_{j=1}^{k-1} W_j$. Concatenamos rutas que se aproximan a esos supremos, con las conexiones de $F$ empezando en $i_0$ y terminando en $i_1$. En todas las entradas se tiene $M\ge W-k$. Para cualquier itinerario de valor $P_{\rm tot}$ y conjunto $I$ de cilindros interiores visitados, sea $U_j$ la ganancia de su tramo entre primera y última visita a $C_j$. Por (804),
$$
     \sum_{j\notin I,\ 1\le j<k} W_j+
     \sum_{j\in I}(W_j-U_j)
          \le W-P_{\rm tot}+k C_0'.
 \tag{807}
$$
Los sumandos son no negativos. En $\Pi_d$ el lado derecho es $\le k(1+C_0')+d$. Elegimos $N> k(1+C_0')+d+H+1$ en §3. Por (805) todo camino de $\Pi_d$ visita los $k-1$ cilindros, con $U_j>0$ y diámetro menor que $\epsilon/4$ en cada tramo de visita. Además $M\ge H$.

En cada uno de los $k$ tramos complementarios $P\ge-1-d$, pues el conector de $F$ puede sustituirlo con ganancia al menos $-1$. En el primer tramo se permite cambiar el punto inicial libre a $i_0$, donde $S_{i_0}=0$. Todos tienen $\Delta\le3/k$ para $T$ grande, luego por (804) sus diámetros son $\le C(1+d)k^{-\theta}$. Durante cada tramo la última punta está a distancia a lo sumo $2/k$ de un valor de $f$ a tiempo de malla distante $\le 2/k$ de toda fecha del tramo. Esto vale también en los tramos de visita. Basta escoger $k$ tan grande que
$$
            (2+2L)/k+C(1+d)k^{-\theta}<\epsilon/2 .
$$
Esta elección es anterior a las de $N,m,T$. Queda demostrado (803).

## 5. Varianza transversal y límites

Consideremos extremos con coordenadas transversales en $[-A,A]$ y $\rho\le u\le1-\rho$, $0<\rho<1/2$, deterministas. Para cualquier selección medible de una ruta de $\Pi_d$ sea $X_T(u)$ su posición física al tiempo $uT$. En semilla inaccesible se usa por convenio el segmento recto entre las puntas, redondeado. Para $T$ grande, uniformemente en las elecciones descritas,
$$
 \begin{aligned}
   \left\|\,\sup_{u\in[0,1]}|X_T(u)-b-cuT|\,\right\|_p
                                     &\le C_{p,d,A,K} T^{2/3},\\
                   \operatorname{Var} X_T(u)&\asymp T^{4/3}
                                  \quad(\rho\le u\le1-\rho).
 \end{aligned}
 \tag{808}
$$
En la primera cota $1\le p<\infty$, y en la segunda las constantes pueden depender además de $\rho$.

En efecto, en acceso basta para la semilla el piso de la ganancia por la mejor ruta de $i_0$ a $i_1$ menos $d$, controlado en todas las normas por (796), y el techo (655) con referencia final. En entrada libre se puede usar el mismo piso salvo fallo de acceso con probabilidad $\le C e^{-aT}$ por (10). En ese fallo sirve la espera vertical desde $i_1$ con pérdida a lo sumo $C T/B+|S_{i_1}|$, de normas a lo sumo polinómicas por (559). En el techo se absorbe la entrada como en (804) con una constante aleatoria de normas de todo orden, por la misma suma diádica que en §2. Esto también explica la extensión de (668) al déficit $d$. En todos los casos el diámetro tiene las normas requeridas.

Para el piso tomamos dos funciones lineales a trozos que unen las coordenadas dadas de los extremos y valen respectivamente $-1,1$ en $u$. Se admiten una cota uniforme de los valores y de la constante de Lipschitz en términos de $A,\rho$. Por (803) con $\epsilon=1/4$ cada uno de esos dos entornos tiene probabilidad uniformemente positiva. Tomando una copia independiente y usando la diferencia de posiciones resulta el piso de varianza. No se emplea consistencia del desempate.

Las trayectorias en coordenadas transversales, interpoladas como en 091 §6, son ajustadas en $C[0,1]$. En efecto, con probabilidad arbitrariamente próxima a uno sus ganancias $U$ están acotadas por abajo y sus diámetros por arriba, por la prueba anterior. El origen está en un compacto y $S_i$ allí está acotado en probabilidad. Descontando por (655) los techos de prefijo y sufijo se obtiene un piso para todo subtramo y por tanto (659) aun con el déficit $d$. Así el error uniforme de interpolar es $o_{\mathbb P}(1)$.

Si las coordenadas prescritas de los extremos convergen, **todo límite de estas selecciones tiene soporte pleno** en las funciones continuas con los extremos límite prescritos, sólo el final en entrada libre. En efecto fijemos una de esas funciones y un radio $\eta>0$. La aproximamos a $\eta/8$ por una poligonal con los mismos extremos, corrigiendo luego por una función afín de norma $o(1)$ para ajustar las puntas requeridas a cada $T$. En entrada libre elegimos $i_0$ por el primer valor de la poligonal, lo que sólo cambia una constante en los premios y deja intacto $\Pi_d$. Para $T$ grande la bola cerrada de radio $\eta/2$ en torno a la función original recibe masa uniformemente positiva por (803) con $\epsilon=\eta/8$ y el control de interpolación. Por la desigualdad de Portmanteau para cerrados el límite da masa positiva a la bola abierta de radio $\eta$.

En particular se obtiene este soporte para la geodésica de cualquier límite del campo entre dos puntas prefijadas, en las unidades de (802). En efecto, se realiza la convergencia de 091 §6, tras extracción, junto con la razón de unidades de (795), y se aplica la unicidad (680) a datos fijos. Para un déficit arbitrario acotado la afirmación de soporte concierne a los límites de las selecciones. Sólo cuando el déficit normalizado tiende a cero se deduce de la comparación en particiones que esos límites han de ser geodésicas. El soporte por sí solo no excluye átomos en una posición intermedia.

