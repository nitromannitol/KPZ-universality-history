# Revisión adversarial de la estabilidad y el cambio de grupo

15 de diciembre de 2026, Santiago. Lectura independiente de la copia
`historial/articulo_20261215_1355/`, en particular de las fuentes §§21–29
y de los pasajes correspondientes del PDF, pp. 88–113 para §§23–29.
Los archivos coinciden con `SHA256.txt`. El SHA-256 del PDF comienza con
`6b2c2fffd0801e3a`. No consulté dictámenes ni registros de la investigación.

**Dictamen.** No encontré una implicación falsa o pendiente en las
proposiciones 23.1 y 24.1, el teorema 27.1 con su prueba en §28, ni
su aplicación en la proposición 29.1. La conclusión vale bajo las
estimaciones previas del artículo. Verifiqué cómo entran las de §§21–22
y 25–26 y rastreé sus hipótesis inmediatas. No certifico aquí las
demostraciones completas de los resultados anteriores a §21 ni la
identificación final del paisaje.

La ley en §27 es la del equilibrio a precio fijo con relojes ordinarios,
grupos y pagos terminales deterministas. Las constantes son uniformes
para los datos permitidos y para el precio en un compacto interior.
La probabilidad es para cada elección de esos datos. La simultaneidad
en los centros de una lista polinómica y en las consultas de las
ventanas especificadas sí forma parte del argumento. Esta distinción
es importante si se reutiliza el resultado.

## 1. Intento de sesgar el sector libre por la elección del camino

En §23.2, líneas 49–116 de `23_stability.tex`, fijé la lista y el
sentido de lectura. En la fórmula de Mecke la especificación incluye
el origen físico y **todos** los usos ordenados, aun los saltos de
premio cero. El camino puede ignorar marcas. Un óptimo toma todas las
permanencias disponibles en su columna, pues una omisión permitiría
ganar uno. Así se cuenta una sola tupla, incluida la vacía. La
restricción a tiempos crecientes ya elimina las permutaciones.

Al quitar marcas ajenas a la tupla, su valor queda fijo. Si una
competidora mejor, o empatada y contraria a la extremalidad elegida,
subsistiera tras la eliminación, también habría sido factible antes.
Por eso el evento de elección exacta $G_\pi$ es decreciente. El
argumento incluye el empate entre trayectorias con el mismo origen.

Para una rival derecha, el indicador de ser la primera consulta del
grupo **sólo tiene que coincidir sobre $G_\pi$** con un test de la
izquierda. Sobre ese evento, cada consulta menor accesible tiene su
camino elegido a la izquierda o sobre la frontera, por mínimo y
máximo punto a punto. La restricción conserva dicho camino y su
prioridad, y tampoco crea accesos. Esto da el test $H_\pi$. Las marcas
insertadas se conservan al comprobar la frontera. Una rival
estrictamente a la derecha en ambas caras no puede usar una de ellas,
pues coincidiría al llegar físicamente a la columna marcada. Lo
mismo vale leyendo hacia atrás. En consecuencia, dada la izquierda
$\mathcal D$,

$$
\mathbb E[1_{H_\pi}1_{G_\pi}1_{\mathrm{rival}}\mid\mathcal D]
\le 1_{H_\pi}\mathbb P(G_\pi\mid\mathcal D)
                  \mathbb P_{\mathrm{derecha}}(\mathrm{rival}).
$$

La desigualdad usa asociación entre un evento decreciente y uno
creciente bajo el proceso ordinario del sector determinista. La ley
condicionada por la elección puede estar sesgada. Completar el sector
sin la tupla permite aplicar (21.2) a ventanas **de llegada física**
en pasos de duración $(b-a)T/m$. Primero se toma $m$ grande y después
$d$ pequeño para que $dR_T\le\delta_0R_{(b-a)T/m}$. El factor
$\exp(CAm^\Theta-\kappa m)$ sale de la integral. Lo que queda sumado
en las consultas es la esperanza del número de grupos, acotada por
§21.2. Para la rival izquierda se invierte el lado y se toma la última
consulta. Elegir siempre la primera no justificaría esa segunda cota.

## 2. Aislar una de las consultas sin revelar su franja

En §23.3, si los dos sitios de $g$ difieren en el corte $\beta'$,
sus trayectorias elegidas no se encuentran hasta $\beta$. Una reunión
obligaría a compartir el tramo hacia la lista, también si la reunión
es en una de las caras de un salto. La exclusión anterior aplicada a
$g$ da separación $>dR$ en algún corte del tercio intermedio.
Una de las trayectorias queda a distancia $>dR/2$ de la de $f$.
El control de diámetro de §18, junto con la cota inferior del premio
en cada tramo, extiende el aislamiento a un intervalo de una malla
finita que se fija antes de mirar los relojes.

Para cada franja de la malla se recalcula $f$ con prohibición. El
camino que la evitaba sigue siendo extremo y su sitio $p_z$ queda
entre los retenidos. (21.4) da el costo en esperanza con prohibiciones
porque los representantes tienen tramos sin reuniones, con tubo y
premio controlados. La prueba por certificados disjuntos de §21.1
usa sólo sus marcas en el ambiente sin restricciones. No hace falta
que la prohibición sea típica. El máximo $F_0$ que evita la franja es
exterior. En la inclusión de eventos, el módulo uniforme de (19.2)
da para la testigo central valor al menos $F_0-bB/4$ y para el máximo
interno valor a lo sumo $F_0+bB/4$. Con umbral $F_0+bB/4$ y margen
$bB$ queda holgura estricta. Al condicionar se conservan solamente las
consultas recuperadas, el umbral y los pagos exteriores. Los demás
eventos preliminares se descartan.

En §22 la cota condicional admite pagos conjuntos de las dos caras.
La conexión interna entre las caras de la testigo cuesta a lo sumo
$mB_s/2$ fuera de un error de orden arbitrario, por los tres
exponentes de (22.3). El argumento de itinerarios deja al menos
$m/2$ pasos moderados. En cada caja se puede sustituir **todo el
paso**, incluso si la testigo salió de ella. Si tal testigo es posible
con probabilidad condicional positiva, el evento favorable de la caja
fuerza superar el umbral bajo cualquier relleno favorable. En el otro
caso basta asociación. El solapamiento acotado controla la varianza
de la suma centrada. Esta comprobación permite el uso del lema tanto
aquí como con umbrales aleatorios en §28.

## 3. Escalas, relojes y centro seleccionado

En §24.1 el precio superior da una cota inferior del incremento de
altura de izquierda a derecha. Al comparar las líneas de edades
$s_k,2s_k$ el desplazamiento de referencia se mide en su tramo común
de longitud $s_k$. La diferencia mínima es
$d s_k\mu\,2^{-\lambda k}-L$. El error de posición en norma de
orden arbitrario es a lo sumo $C_p s_k\mu(b2^k)^{-\alpha\theta}$,
por el corte determinista de (8.10) y las secantes. La condición
$\lambda<\alpha\theta$ hace sumables las fallas de comparación con
el equilibrio. Las comparaciones entre líneas dan cotas anidadas.
Así se puede retirar del test la comparación con el equilibrio
mediante Borel–Cantelli, conservando testigos de oscilación medibles
sólo en los intervalos de relojes de (24.1).

Comprobé los tres presupuestos de excepciones de §§24.3–5.

* Los $V_k$ son funciones de coronas temporales disjuntas, con la
  pieza central agregada sólo a $k=0$. El número de niveles que puede
  contaminar una corona es a lo sumo una constante más un múltiplo
  de $\log^+(V_k/L_0)$ en $\{V_k>L_0\}$. Sus momentos exponenciales
  a parámetro fijo tienden uniformemente a uno. En la concatenación,
  $\theta(1-2\xi-1/16)>3\theta/4$ da la suma geométrica necesaria.
* Los testigos espaciales se cargan a intervalos $[j,j+h]$.
  Intervalos disjuntos se alimentan de relojes disjuntos para cada
  centro fijo. Al extraer por mayor longitud, todos los eliminados
  por uno caben en su triple. La suma de longitudes seleccionadas
  cubre al menos un tercio de los índices fallidos. El producto de
  probabilidades se usa antes de soltar la restricción de disjunción
  en la suma numérica.
* Los tests de un solo lado se pagan por familias y por clases de
  residuos. En la lectura directa se fija la entrada reanclada en el
  pasado. En la inversa se fijan juntas las dos listas de continuación
  en el futuro. Las dos familias pueden depender entre sí. En cada
  una, para $m$ fallas especificadas en una clase, la cota $p^m$
  resulta por condicionamientos sucesivos en el sentido adecuado.

En §27 se aplican estos presupuestos a todos los centros enteros del
rango de (27.5) antes de tomar $(i,\lfloor u\rfloor)$. El número de
familias y sus márgenes temporales están fijos antes de reducir los
errores. Se elige la separación $d$, luego el paso $\omega$, el radio
$\rho$ y la duración $\zeta$. El número de ventanas ya está acotado al
elegir $\rho$, y el de franjas al elegir $\zeta$. Los cortes de las
pruebas de estabilidad siguen separados de las caras aunque
$\zeta$ disminuya. Las truncaciones se usan en problemas donde el
óptimo original subsiste, por (27.8) y la confinación de §24.6.

## 4. Empates, prohibiciones e integración de una lista fija

Las elecciones extremas hacia un mismo grupo son compatibles por
sustitución. El mínimo y el máximo conservan la suma de pagos en
los terminales libres de esa lista. De ahí $X\le W(t)\le Y$ y
$W(t)\le W(t')$ para $t\le t'$ donde ambas existen. La desigualdad
$D(t')>D(t)$ excluye una reunión de **cualquier** continuación óptima
desde $Y_t$ con $Y$ después del corte de $t'$. Se podría sustituir
hasta la reunión el tramo de $Y$, con lo que $D(t')\le D(t)$.
El argumento conserva el límite izquierdo si la separación tiene
lugar en la marca del propio corte.

La exigencia estricta es necesaria. Con sitios $0,1$, alturas iniciales
$(2,0)$, una marca en $1$ seguida de otra en $0$ y terminales únicos
$0,1$, los ganadores se separan en la primera marca. Entre ambas, el
costo de volver de $1$ a $0$ es constante e igual a uno. La mejor
continuación desde $1$ comparte con $Y$ toda la espera hasta la segunda
marca. Esto descarta sustituir el aumento estricto por monotonía débil.

En §28.1 los índices, pesos, retrasos y etiquetas absolutas se fijan
sin condicionar por la edad. La rival de cada franja es la continuación
del ensayo anterior, o $X$ en el primero. El aumento estricto antes de
la fracción $0.2$ del ensayo siguiente, junto con el orden, hace que
$X$ evite todas las franjas y que las continuaciones eviten las
posteriores. El máximo $V_0$ con esas prohibiciones vale $F_1$ en el
evento original. Para la testigo que sigue a $Y$ y luego a $W(t_+)$
se tiene $D(t_+)\le D_j\le 2^{-w_j}B_j-1$. Hay por tanto margen
estricto aun en la resolución física uno.

Los pagos $E(t_-,x)+P^{1,\mathrm{avoid}}_{t_+}(y)$ dejan libres
todas las conexiones internas. El anclaje en un tiempo determinista
temprano evita introducir información de las franjas en el prefijo.
En el evento reducido $A_i$, toda franja posterior está prohibida en
ambas caras de cada salto y sus marcas pueden ignorarse. Por tanto
$A_i$ es exterior a $K_j$ si $i<j$. Con
$\widehat{\mathcal E}=\{\mathbb P(\mathcal E\mid\mathcal O)>0\}$,
también exterior a cada franja, se integra en orden decreciente y se
obtiene (28.3). No se aplica anticoncentración bajo la ley de la
separación seleccionada.

## 5. Recuperación inversa y costo de los retrasos

En §§25–26 revisé la fuente de la probabilidad $p_*$ de reemplazo.
El argumento de duplicación del costo selecciona un nivel determinista
con $q_4(h-l)^2\le e^{-dk}p(h)$. La primera superación en la malla
sirve para encontrar un índice **determinista** de probabilidad al
menos $p(h)/(2M)$ para las condiciones del prefijo. Sólo esas
condiciones quedan en el prefijo. La conexión restante utiliza
relojes independientes. El evento local está contenido en el evento
creciente de alcanzar el nivel en la franja interior y la razón de
probabilidades cuesta $O(M)$ por centro. Esto justifica tanto el
control de eventos decrecientes como el de una nueva muestra con
esos interiores repuestos. El costo $e^{-d a_* k^2}$ de excursión
absorbe $e^{Ck}$ porque $a_* k\to\infty$. La marca común se exige
en el prefijo. La prueba de §26 permite que quede fuera de la franja
efectivamente reemplazada.

Para la lista fija, la probabilidad condicional de que todos los
rellenos satisfagan (i)–(v) es al menos $p_*^k$ en la proyección
pertinente. Las condiciones de reemplazo sólo usan el resto de su
propio intervalo temporal, y los intervalos son disjuntos. Por
contracción y (26.4), el error acumulado de entrada en unidades de
$B_j$ es a lo sumo
$(H+14C)\sum_{m\ge1} C'2^{-\theta H_0m}\le1$. Aquí la separación
$H_0$ se elige después de los parámetros locales.

El algoritmo descendente de §28.2 resuelve el primer problema
prohibiendo las franjas ya propuestas. Al segundo lo dirige hacia
el terminal original en el máximo índice y, en los siguientes, al
sitio auxiliar de la cara inicial de la franja siguiente. Ese sitio
está a la derecha de $Y$ y a distancia $\le(2+1/3)\rho R_{j'}+1$.
La estabilidad del prefijo en $j'$ conserva a $Y$ hasta después de
la fracción $0.9$ de $j$. En la banda de salida del ensayo actual,
la estabilidad del sufijo hace que la primera continuación conserve
su valor y su prioridad con las prohibiciones. La segunda continuación
auxiliar se compara, desde **su propio sitio de salida**, con la
continuación original al segundo grupo, cortada en el tiempo auxiliar.
Por orden queda a la derecha de $Y$ desde $0.8$ hasta ese tiempo.

El reemplazo fuerza una marca común y el aumento estricto fuerza
separación desde $\tau_j$. El último encuentro observable $s'$,
incluidos los límites izquierdos, satisface
$0\le s'-t_-\le 2^{l_j} S_j$. Hay a lo sumo $2+2^{l_j}/\omega$
inicios posibles y $402$ centros espaciales por inicio. Las
etiquetas absolutas eliminan la multiplicidad de centros originales.
Si $e=\mathbb P(\mathcal E\mid\mathcal O)$ y $q'$ es la probabilidad
de inclusión por el algoritmo en una muestra nueva, dos sorteos
condicionalmente independientes dan $eq'\ge ep_*^k$. Se integra
$q'$ con su propio exterior para cada lista antes de sumar. El
algoritmo es el mismo bajo la ley ordinaria para todas las listas y
emite como máximo $\prod_j C_2 2^{l_j}$ de ellas. Esto justifica
(28.4), sin independencia entre proyecciones de listas distintas.

En §28.3 una meseta con $m$ índices elegibles da peso $w_j\ge\theta m$
en el último de ellos. Después sólo pueden quedar índices irregulares
de esa meseta, por monotonía de $B_j$. Extender hasta $h+1$ la última
meseta cuesta a lo sumo cinco índices extra. Así
$\sum(l_j-1)\le\epsilon N+5$. Los descartes con $l_j>\gamma w_j/4$
cuestan a lo sumo $8(\epsilon N+5)/\gamma$, pues allí $l_j\ge2$.
La clase de mayor peso módulo $H_0$ entre las elecciones restantes
retiene al menos $\theta\eta N/(2H_0)$. Entre dos retenidas hay
al menos $H_0-1$ mesetas intermedias y por tanto
$j'-(j+l_j)\ge H_0-1\ge4$. Esto cubre el retraso además de separar
los índices. Queda el factor $2^{-\gamma\theta\eta N/(8H_0)}$ y
una suma con costo por índice $1+\sum_{w\ge w_*}Cw2^{-\gamma w/2}$.
Todas las constantes se fijan antes de aumentar $w_*$. La unión
final sobre $O(N)$ edades sigue dejando una potencia negativa.

## 6. Paso a los exteriores de §29

El anidamiento se obtiene con la misma $\bar c$ en todos los niveles.
Las mallas espaciales son potencias de dos no decrecientes y
$\bar c S$ es entero. Las traslaciones de celdas respetan los niveles
más finos aun cuando dos mallas espaciales coincidan. Para las regiones
se precisa además $R_{2S}/R_S\ge1+d_*$. Si
$B_{2S}/B_S=1+\epsilon$ y $h=1/B_{2S}$, las dos franjas de precio
añadidas a radio $h$ tienen masa total a lo sumo
$C\epsilon^\alpha U(r,h)$. Entonces
$2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$ excluye $\epsilon\to0$.
El conteo de descendientes es $2^l d_j/d_{j-l}\le C2^{(1+2\Theta)l}$.
No se requiere independencia entre celdas anidadas.

La prueba condicional (29.7) se hace para todas las celdas candidatas
de cada centro determinista. Para cada $k$ la integral de la cola de
$V_k$ dado el exterior sólo depende de los relojes exteriores de
esa corona temporal. Por eso los máximos de los retrasos de falla
son independientes entre $k$ a centro fijo, aunque los exteriores
sean dependientes. El número de candidatos por índice es a lo sumo
cuatro para $n$ grande. El margen polilogarítmico influye en el
umbral de $n$ y deja intacto el exponente.

En (29.10) la diferencia de preferencias es exactamente la suma de
los dos costos de cambio dividida por $B$. El instante del corte 2
es posterior a $u+S_j$ en todas las celdas candidatas. La monotonía
lleva la cota de §27 a todas ellas sin volver a muestrear el centro.
Las oscilaciones de los dos pagos se controlan maximizando sobre
la misma lista futura para cada grupo. El salto artificial cuesta
a lo sumo $2R_0$ veces el máximo gradiente físico al cambiar el
prefijo, pues las correcciones afines se cancelan. El conteo con una
discontinuidad añade a lo sumo $(4R_0+1)(m+1)$ opciones a la cota
de cono. El momento exponencial de §5 y Mecke antes de las marcas
permiten controlar ambos lados de los saltos en una caja polinómica.
Al conservar sólo la prueba de evitación, ésta es exterior.

## 7. Controles finitos complementarios

Enumeré trayectorias en los sitios $0,1,2$, restringiendo las salidas.
Para cada uso se admite esperar, saltar a la columna marcada desde
una vecina o cobrar uno si ya se está en ella. Para seleccionar entre
empates usé el mínimo o máximo lexicográfico de las posiciones en
tiempo físico y comprobé el orden punto a punto pertinente.

* Con las $3^4$ palabras de cuatro marcas y sus $2^4$ máscaras de
  presencia, las 26 listas no vacías de valores $-\infty,0,1$, las
  dos lecturas y los dos extremos, hubo 339 304 elecciones accesibles,
  52 378 con empate. Verifiqué 354 854 eliminaciones individuales
  de marcas no usadas, 678 608 comparaciones con la elección al
  conservar sólo el sector revelado y la tupla, y la consistencia
  en 331 794 coincidencias de sitio en cortes. No apareció
  contraejemplo.
* Con las $3^5$ palabras de cinco marcas, las ocho entradas de
  valores $0,1$, los 28 pares ordenados de listas terminales
  disjuntas con valores $-\infty,0,1$ y ambos extremos, hubo
  108 864 instancias, 65 704 con algún empate. Verifiqué la monotonía
  del costo, el orden entre las continuaciones elegidas y 814 136
  comprobaciones de ausencia de reunión para todas las continuaciones
  óptimas anteriores a un aumento estricto. Se puede omitir una espera
  sin cobro en la propia columna al buscar óptimos porque el cobro la
  domina estrictamente.

Estos controles detectan errores posibles en las reglas discretas.
Las cotas uniformes dependen de los argumentos de integración,
selección y sumación expuestos arriba.
