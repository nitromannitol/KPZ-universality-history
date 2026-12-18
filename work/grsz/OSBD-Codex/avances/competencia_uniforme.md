# Candidatos casi óptimos de una corriente con una prima independiente

**Resultado parcial bajo (CU).** En [competencia_corrientes.md](competencia_corrientes.md) §§2–3 se controla el número de celdas ganadoras para primas arbitrarias con un factor que depende de la longitud total observada. Aquí suprimimos esa dependencia, admitiendo una disminución arbitrariamente pequeña en el exponente de la separación. Adaptamos el primer éxito de [anchura_temporal.md](anchura_temporal.md) §3.2 y el cálculo de [objetivo.md](objetivo.md) §33. La nueva estimación suma los fallos de confinamiento aunque la cantidad de celdas disponibles sea arbitrariamente grande.

## 1. Cota uniforme en la lista de candidatos

Usamos el equilibrio bilateral **ordinario** en la recta y $A(s)=h_0(s)$ hasta una constante común. Su pendiente es $r$ en un compacto interior con una potencia de presión $2<p\le3$ disponible en una ampliación. Sean
$$
 c=v'(r),\qquad \xi=\frac{p+1}{2p},\qquad
 \sigma=\frac{1/\xi-1}{2}=\frac{p-1}{2(p+1)} .
$$
Por [G] (Pol) hay una elección que permite $\sigma>1/6$. Se fija $0<\alpha<\sigma$. Todas las constantes son localmente uniformes en la pendiente, con dependencia posible en $\alpha$ y en la potencia disponible.

Dada una lista finita no vacía $S\subset\mathbb R$ y primas $w:S\to\mathbb R$ deterministas, ponemos
$$
   Y(y)=A(y)+w(y),\quad
   M=\max_{y\in S}Y(y),\qquad
   \mathscr G_h=\{y\in S:Y(y)\ge M-h\}\qquad(h\ge0).
$$
Con cualquier origen determinista, $N_d(h)$ es la cantidad de celdas consecutivas semiabiertas de longitud $d$ que tocan $\mathscr G_h$. Entonces
$$
 \boxed{\begin{aligned}
  \mathbb E N_d(d^\alpha)&\le C_\alpha &&(d\ge1),\\
  \mathbb P(\operatorname{diam}\mathscr G_h\ge d)
              &\le C_\alpha (1+h)d^{-\alpha} &&(d\ge1,\ h\ge0),\\
  \mathbb E N_1(h)&\le C_\alpha (1+h)^{1/\alpha} &&(h\ge0).
 \end{aligned}}
 \tag{CandidatosUniformes}
$$
No hay dependencia en el cardinal ni en el diámetro de $S$. Las mismas cotas valen condicionalmente en los datos $(S,w)$ si son independientes de la corriente. En §5 extendemos la lista a intervalos y al tándem de colas estacionarias.

## 2. Intervención en una sola celda

Fijemos
$$
          \alpha<\beta<\sigma,\qquad L=d^{1+2\beta}.
$$
Consideramos $d$ suficientemente grande, de modo que $L/d$ es grande y $L^\xi/d$ pequeño por una potencia. Escribimos $I_i=[t_i,t_i+d)$ para las celdas, $t_i=t_0+id$, y $I_i^+=[t_i-4d,t_i+4d]$. Para $0\le h\le d^\alpha$ sean
$$
 \begin{aligned}
 A_i(h)&=\{\mathscr G_h\cap I_i^+\ne\varnothing\},\\
 H_i(h)&=\{\mathscr G_h\cap I_i\ne\varnothing,\
               \mathscr G_h\setminus I_i^+\ne\varnothing\}.
 \end{aligned}
$$
En el experimento para $i$ se interviene sólo en
$$
  \mathcal B_i=\{(a,t_i-u):L<u<2L,\quad |a+cu|\le 2cd\}.
$$
Su volumen $V$ es comparable a $dL$ y las filas son negativas. Denotamos por $\omega_z$ la configuración de intensidad $1+z$ en la banda e intensidad uno fuera. Se acopla con las demás intensidades por una coordenada auxiliar de Poisson, reteniendo los puntos de coordenada $\le1+z$. Escribimos $\mathbb P_{z,i}$ para su ley. La ordinaria es $\mathbb P_0$.

Tomemos $\delta=1/(2\sqrt V)$. Para las comparaciones posteriores fijamos $q>1$ grande, independiente de $d$, y definimos $\eta$ por $1+\eta=(1+\delta)^q$. Cuando $d$ es grande $\eta<1$. Construimos el acoplamiento para $-\delta\le z\le\eta$. Para comparar premios se usa un ancla común en un instante anterior a la banda y a los candidatos. El estado anterior se obtiene del mismo pasado ordinario. Estos convenios valen casi seguramente para todas las configuraciones de la familia pues en la banda finita sólo ocurren finitísimas modificaciones.

Sea $E_i$ la prueba de confinamiento de los óptimos del equilibrio con predecesor izquierdo en los empates hacia los destinos en la fila cero a tiempos
$$
             t_i-4d,\quad t_i,\quad t_i+d,\quad t_i+4d .
$$
Se pide que a tiempos $t_i-u$ de la banda sus posiciones estén a distancia a lo sumo $cd/4$ de la respectiva característica, de posición $-c(u+x)$ para el destino en $t_i+x$. En $E_i$ los óptimos hacia todos los tiempos de $I_i$ atraviesan la banda sin salir de ella en esa losa y los que terminan fuera de $I_i^+$ no la tocan.
En efecto para dos tiempos ordenados, el óptimo hacia el más tardío llega al tiempo anterior en una fila $\le0$. Al retroceder más mantiene esa desigualdad de orden por la monotonía del mapa de predecesores. Para destinos anteriores al final de la losa se usa esta comparación en la parte común. Los márgenes de la definición separan los dos tipos de trayectorias.

Sea $\tau_i$ el primer $z\in[-\delta,\delta]$ tal que en $\omega_z$ ocurre $E_i\cap H_i(h)$, con valor infinito si no existe. Tenemos
$$
 \mathbb P_0(E_i\cap H_i(h))
     \le C(1+h)d^{-\beta}\mathbb P(\tau_i<\infty).
 \tag{VisitaUniforme}
$$
En efecto la mezcla uniforme de intensidades de ese intervalo domina la ley ordinaria con constante absoluta. En la mitad del intervalo donde $z$ tiene el signo de $N(\mathcal B_i)-V$, la densidad $\exp(-zV)(1+z)^{N(\mathcal B_i)}$ es al menos $\exp(V(\log(1+z)-z))\ge e^{-C}$. Dados los relojes exteriores, $\tau_i$ es una parada para la revelación creciente de la coordenada auxiliar, con una configuración constante por tramos y continua a derecha.

En el primer éxito se fija un tiempo de $\mathscr G_h$ en $I_i$ y su óptimo. Tras un aumento $w_0$ del parámetro el candidato gana al menos el número de puntos nuevos que caen en las filas que ocupa ese camino en la banda. Condicionalmente hasta la parada tiene ley $\operatorname{Pois}(w_0L)$ por independencia después de la parada. En un nuevo éxito a $\tau_i+w_0\le\delta$ algún candidato exterior a $I_i^+$ queda a costo $\le h$ del nuevo máximo. Su óptimo en la configuración mayor evita la banda, por lo que su valor ya era el mismo en la anterior.
El máximo ha crecido a lo sumo $h$ y el candidato del primer éxito a lo sumo $2h$. Luego la longitud esperada de los éxitos tras la parada está acotada por
$$
   \int_0^\infty\mathbb P(\operatorname{Pois}(w_0L)\le 2h)\,dw_0
                  =\frac{1+\lfloor2h\rfloor}L.
$$
Dividiendo por $2\delta$ obtenemos (VisitaUniforme). Además
$$
 \{\tau_i<\infty\}\cap E_i(\omega_\delta)
                 \ \subset\ A_i(h)(\omega_\delta).
 \tag{CargaFinal}
$$
Si un ganador final está en $I_i^+$ ya se cumple la inclusión. De lo contrario su valor no cambió desde el éxito según su óptimo final, mientras el candidato interior del éxito no bajó.

## 3. Testigos locales para sumar los sucesos raros

Para $j\ge0$ ponemos
$$
 T_j=2^j\lceil100 L\rceil,\qquad
 D_{i,j}=\{-T_j,\ldots,0\}\times(t_i-T_j,t_i+T_j].
$$
Usamos sólo estas filas y las situadas más a la izquierda para determinar la corriente. En el acoplamiento de §2 existen sucesos $B_{i,j}$ de los relojes con coordenadas auxiliares **en $D_{i,j}$**, con
$$
 \mathbb P(B_{i,j})\le C_b T_j^{-b}
 \quad\text{para todo }b>0\text{ fijo}.
 \tag{TestigosUniformes}
$$
Cumplen las siguientes propiedades, salvo nulos.

1. Si no ocurre ninguno de los $B_{i,j}$ se cumple $E_i$ en $\omega_0$ y en $\omega_\delta$.
2. Si no ocurre ninguno de los de índice **estrictamente mayor** que $j$, se pueden reemplazar todos los relojes de $D_{i,j}$ por cualquier realización regular con a lo sumo $T_j^3$ marcas. Para toda intensidad de la familia, la diferencia entre las alturas $h_0(y)$ antes y después del reemplazo es entonces $\le C T_j^3$ en módulo simultáneamente en todos los tiempos $y$, con una misma ancla anterior. Basta aquí que la realización carezca de simultaneidades, incluso con los relojes de la izquierda. La misma cota vale entre $\omega_z$ y $\omega_{z'}$.

### 3.1. Testigos del fallo de confinamiento

Fijemos $\xi<\gamma<1$ y $0<b_*<1-2^{\gamma-1}$. Para cada destino de tiempo $y$ en la prueba $E_i$ consideramos
$$
       s_j=8L\,2^j,\qquad a_j=(cd/64)2^{\gamma j}.
$$
Para cada $m$ con $|m-cs_{j+1}|\le a_{j+1}$ pedimos acceso desde $(-m,y-s_{j+1})$ hasta $(0,y)$ y que todo puente óptimo con esos extremos permanezca a distancia $\le b_*a_j$ de su propio segmento recto en toda su duración. El fallo de alguna de estas pruebas para $\omega_0$ o $\omega_\delta$ se incorpora a $B_{i,j}$. Sólo requiere las filas entre los extremos en ese intervalo temporal, incluidas en $D_{i,j}$.

En la ley ordinaria el error cuesta menos que cualquier potencia inversa de $T_j$. Damos los detalles de la comparación para puentes como en [resolvente_entrada.md](resolvente_entrada.md) §10.2. Se tiene $w=s_{j+1}\asymp T_j$, $a_j/w$ uniformemente pequeño para $d$ grande y $a_j/w^\xi\ge c_* T_j^{\epsilon_*}$ para cierto $\epsilon_*>0$, pues $(1+2\beta)\xi<1$ y $\gamma>\xi$.
Hay una pendiente $r'$ en la ampliación con $v'(r')=m/w$ por (CU). El fallo de acceso cuesta exponencialmente poco por el cono de Poisson, y en acceso el déficit del premio inclinado en $r'$ respecto de $wv(r')$ tiene normas de cualquier orden fijo a escala $w^{1/p}$ por [F] (Pu), (ParPu) con la potencia disponible.

Si a un corte determinista $u\in[0,w]$ el desplazamiento inicial es $l$ con $|l-mu/w|\ge b_*a_j/2$, acotamos el premio inclinado por
$$
    W^\rightarrow_u(r'+e)-el+W^\leftarrow_{w-u}(r')
$$
usando el máximo desde el inicio con suplemento lineal por desplazamiento y el de la recta hacia el destino, respectivamente. Para $e$ del signo del desvío y $|e|=\epsilon a_j/w$ con $\epsilon$ fijo pequeño, al reemplazar ambos máximos por $uv(r'+e)$ y $(w-u)v(r')$ queda un déficit $\ge c_* a_j^2/w$ por (CU). Los excesos sobre esas dos referencias tienen cola superior $\le C e^{-x}$ a nivel $xw^{1/p}$ por [A] (Sand) y la presión con parámetro $w^{-1/p}$, usando para el primer máximo la representación por dos vecinos de una recta reflejada con correcciones acotadas de [objetivo.md](objetivo.md) §27.2. Para estas mayoraciones puede completarse el espacio de relojes externamente al rectángulo de extremos. Como $a_j^2/w\ge c_* w^{1/p}T_j^{2\epsilon_*}$, el costo por corte y por desplazamiento total $m$ sigue siendo menor que toda potencia inversa. Basta unir sobre una malla temporal de paso uno incluidos los extremos, por monotonía de posiciones entre cortes y porque $a_j$ es grande. El número de $m$ y de cortes es polinómico en $T_j$. En $\omega_\delta$ basta Cauchy–Schwarz con la densidad de intensidad de segunda norma acotada.
Finalmente, por [G] (OriM) y sumabilidad, el óptimo de equilibrio a tiempo $y-s_j$ tiene desplazamiento en $[cs_j-a_j,cs_j+a_j]$ para todo $j$ suficientemente grande, casi seguramente en la ley ordinaria y por absoluta continuidad también en $\omega_\delta$. Si no hubo fallos, de la inclusión para $j+1$ se baja a la de $j$ usando el puente en el punto medio, pues
$$
        a_{j+1}/2+b_*a_j<a_j.
$$
En el puente de índice cero, durante la banda completa, la distancia a la característica es entonces $\le a_1+b_*a_0<cd/4$. La composición de óptimos permite usar esos puentes para los segmentos de equilibrio. Esto prueba la propiedad 1.

### 3.2. Testigos para el reemplazo en una caja

Agregamos a $B_{i,j}$ el suceso de que el número de marcas en $D_{i,j}$ con intensidad máxima exceda $T_j^3$. Su probabilidad es exponencialmente pequeña pues la intensidad está acotada por dos.

En lo que sigue fijamos $j$ y cargamos todas las excepciones a índices estrictamente mayores. Ponemos $T=T_j$, $a=t_i-T$ y $b=t_i+T$. En la fila $-T-1$ durante $(a,b]$ pedimos que el cono hacia atrás desde su extremo final no avance más de $10T$ filas. El fallo se detecta al intentar ese número de avances más uno, en un rectángulo contenido en $D_{i,j+5}$. Lo agregamos a $B_{i,j+5}$. Cuesta $Ce^{-c_1T}$ y sólo usa filas a la izquierda de $D_{i,j}$, ajenas a la intervención.
A tiempo $a$ pedimos también que todos los gradientes ordinarios en $[-12T,0]$ tengan módulo $\le T^2$. Para justificar los testigos locales aplicamos [palm_unidades.md](palm_unidades.md) §2 en su parte previa al cambio de medida, con $n=1$ y $z=T$. Para cada gradiente una excepción se cubre casi seguramente por fallos de comparaciones entre rectas a horizontes $C_1T L_*^l$ y $C_1T L_*^{l+1}$, $l\ge0$, además de una prueba de nivel inicial. Aquí $L_*=2^k$ se elige grande y fijo con $L_*\vartheta^4\ge2$ para el factor de disminución $\vartheta$ de las perturbaciones de pendiente en (Orden) de esa nota. En efecto las rectas iniciales perturbadas en ambos sentidos dan diferencias a distancia $\le T/2$ de $r$ por [C] (Gauss) salvo error exponencial, y si todos los enlaces se ordenan encajonan el gradiente final, con una tolerancia de redondeo acotada. La inclusión casi segura se obtiene allí cerrando con la pendiente $r$ a un horizonte arbitrario y pasando al equilibrio de [A] §3 con los mismos relojes en cada tramo final fijo. No se necesita convergencia simultánea desde cada recta.

El costo por prueba es $\le C(1+TL_*^l)^2\exp(-c_2 T 2^l)$, incluyendo la inicial en $l=0$. Se localiza cada prueba declarando también fallo si alguno de los conos desde sus extremos se extiende más de cuatro veces el horizonte mayor, con costo exponencial en ese horizonte. Las pruebas sólo usan tiempos hasta $a$, comunes a todas las intensidades. Incorporamos los fallos a $B_{i,j+k_0+kl}$ con un entero fijo $k_0\ge1$ suficientemente grande para contenerlos en la caja correspondiente. Al reunir las pruebas de índices anteriores en $B_{i,J}$ aún vale (TestigosUniformes), pues para $J=j+k_0+kl$ se cumple $T_j2^l\ge c_3 T_J^{1/k}$ y el número de pruebas es polinómico en $T_J$.
Supongamos ahora que no hubo fallos de índices mayores que $j$. La oscilación inicial en $[-12T,0]$ es $\le 12T^3$. Las alturas de la fila $-T-1$ hasta $b$ son comunes al reemplazo y están entre el mínimo inicial de esas filas y el máximo inicial más $T_{j+5}^3$, por el cono y el test de conteo en la caja mayor. El mismo par de cotas con otro sumando $T_{j+5}^3$ sirve en las filas de la caja para cada configuración, pues basta sumar las marcas interiores desde los datos iniciales o de la frontera izquierda. La diferencia es por tanto $O(T^3)$. Las filas más a la izquierda no cambiaron. Tras $b$, con los relojes comunes, la cota se conserva en todas las filas hasta cero por contracción en norma supremo, verificable en el cono finito de cada observación. Antes de $a$ no había cambio. Se demuestra la propiedad 2.

## 4. Inducción desde escalas grandes

Tomemos una constante $C_*=20$. Para $d$ por encima de un umbral fijo probaremos $\mathbb E N_d(d^\alpha)\le C_*$ para cualquier origen de la malla. Basta la implicación desde todas las escalas $D\ge2d$, pues a escalas mayores que el diámetro de $S$ se ocupan a lo sumo dos celdas.

Bajo esa hipótesis de inducción, la cuenta de solapamientos con las celdas de longitud $D$ da
$$
    \sum_i\mathbb P_0(A_i(D^\alpha))\le C C_* D/d,\qquad D\ge 2d.
 \tag{CoberturaMayor}
$$
Aquí y a continuación es suficiente sumar sobre los índices cuyas celdas ampliadas tocan $S$. Para $0\le h\le d^\alpha$ llamamos $F_i$ al evento de que para **alguna** configuración del acoplamiento $-\delta\le z\le\eta$ ocurra $A_i(h)$. Veremos que
$$
 \begin{aligned}
 \sum_i\mathbb P(F_i,\ \exists j:B_{i,j})&\le C_b C_* d^{-b}
                        &&\text{para todo }b>0\text{ fijo},\\
 \sum_i\mathbb P(F_i)&\le C C_* d^{b_0},
                        && b_0=5(1+2\beta)/\alpha .
 \end{aligned}
 \tag{SumarFallos}
$$
Las probabilidades se calculan por separado en el acoplamiento de cada $i$.

Si el último fallo es el $j$, reemplazamos la caja $D_{i,j}$ por relojes ordinarios frescos. Estos tienen probabilidad al menos $1/2$ de tener a lo sumo $T_j^3$ marcas, independientemente de todos los datos originales. Cuando se verifica ese límite y ocurre $F_i$, la propiedad 2 de §3 obliga en la configuración reemplazada a $A_i(T_j^5)$. En efecto para la configuración testigo del suceso todos los premios y su máximo cambian en a lo sumo $C T_j^3$, y $h+2CT_j^3\le T_j^5$ para $d$ grande. El anclaje puede tomarse antes de la caja y de los candidatos, puesto que sólo se juzgan las diferencias. El ambiente reemplazado completo tiene ley ordinaria al contener la caja a $\mathcal B_i$ y es independiente de $B_{i,j}$. Por ello
$$
  \mathbb P(F_i,\ \text{último fallo }j)
                \le 2\mathbb P(B_{i,j})\,\mathbb P_0(A_i(T_j^5)).
$$
No condicionamos la nueva configuración a la ausencia de fallos mayores. Ésta sólo sirvió para forzar la inclusión. Sumando con (CoberturaMayor) a $D=T_j^{5/\alpha}$ y luego usando (TestigosUniformes) de orden alto se obtiene la primera cota. Casi seguramente los fallos son finitos por sumabilidad. Si no hubo ninguno, la propiedad 2 con $j=0$ fuerza directamente $A_i(T_0^5)$ en $\omega_0$.
Una segunda aplicación de (CoberturaMayor) da la cota polinómica de (SumarFallos).

Por la propiedad 1, las excepciones a $E_i$ en $\omega_0$ cuando ocurre $H_i(h)$ se cobran en la primera suma de (SumarFallos). Lo mismo ocurre en $\omega_\delta$ cuando hubo algún éxito de la parada, pues éste ya implica $F_i$. Así (CargaFinal) da
$$
  \sum_i \mathbb P(\tau_i<\infty)
  \le \sum_i\mathbb P_{\delta,i}(A_i(h))+C_b C_*d^{-b}.
$$
Es en esta suma donde se utiliza el segundo nivel de intensidad. Las densidades $Z_{z,i}$ con respecto a la ley ordinaria cumplen
$$
  Z_{\delta,i}^{\,q}=\exp\{V(\eta-q\delta)\}\, Z_{\eta,i}\le C_q Z_{\eta,i}
$$
por la definición de $\eta$ y $V\delta^2=1/4$. Hölder conjuntamente en la configuración y el índice da
$$
 \begin{aligned}
 \sum_i \mathbb P_{\delta,i}(A_i(h))
 &\le C_q
       \Big(\sum_i\mathbb P_0(A_i(h))\Big)^{1-1/q}
       \Big(\sum_i\mathbb P_{\eta,i}(A_i(h))\Big)^{1/q}\\
 &\le C_q C_* d^{b_0/q}.
 \end{aligned}
$$
Se usó (CoberturaMayor) para $D=2d$ y (SumarFallos) porque $A_i(h)$ en $\omega_\eta$ implica $F_i$. Por (VisitaUniforme),
$$
  \sum_i\mathbb P_0(H_i(h))
       \le C_q C_*(1+h)d^{-\beta+b_0/q}+C_b C_*d^{-b}.
 \tag{RivalesUniformes}
$$
Fijamos $q$ grande de modo que $\beta-b_0/q>\alpha$. Si una celda ocupada no satisface $H_i(h)$, todos los candidatos de $\mathscr G_h$ están en su ampliación y en total se ocupan a lo sumo diez celdas. En otro caso el número ocupado está acotado por la cuenta de sucesos $H_i(h)$. Con $h=d^\alpha$ concluimos $\mathbb E N_d(d^\alpha)\le 10+o(1)\le C_*$ aumentando el umbral fijo. Esto cierra la inducción. Para las escalas inferiores hasta uno se subdividen las celdas en la escala del umbral, con costo fijo.

Un diámetro de al menos $10d$ implica algún $H_i(h)$, de modo que (RivalesUniformes) da la cota de cola tras cambiar la constante, usando uno para $h>d^\alpha$ o $d$ acotado. Finalmente $d=(1+h)^{1/\alpha}$ en la primera cota controla el número de celdas unitarias por subdivisión. Queda demostrado (CandidatosUniformes).

## 5. Otras listas y aplicaciones

Las estimaciones se extienden a un intervalo acotado con una prima escalonada con finitos saltos, admitiendo valores propios en los extremos. Se agotan los candidatos con una lista creciente densa que contenga también los extremos, todos los saltos de la prima y los bordes de malla en el intervalo. La corriente tiene finitos saltos allí y casi seguramente ninguno en los tiempos deterministas especificados. Los tramos de constancia son detectados por la lista y los valores aislados ya están incluidos. Se alcanza el mismo máximo desde algún índice en adelante y los diámetros convergen al diámetro correspondiente, usando una cota con la mitad del umbral si éste coincide con el supremo. Fatou da las cotas de conteos. Para una lista numerable con máximo finito alcanzado se agota por listas finitas, pues una vez incluido algún ganador el máximo no cambia. En ambos casos se puede condicionar en la prima y los tiempos si son independientes de la corriente.
* En la entrada de un tándem estacionario de $m\ge1$ filas, tomamos la lista de marcas de la fila uno hasta cero con acceso al destino y la prima $1+H_{s,0}(1,m)$ de [anchura_temporal.md](anchura_temporal.md) §1. Casi seguramente el máximo se alcanza pues los premios tienden a menos infinito al ir $s$ a menos infinito. Luego (CandidatosUniformes) vale con las mismas constantes, **condicionalmente en todos los relojes de las filas positivas**, para cada $m$ y casi todo ese exterior. En particular se controla uniformemente el número esperado de celdas de longitud uno donde podría estar el último origen temporal de la altura ante un cambio arbitrario de la entrada de norma supremo $\le h/2$, pues cada uno de esos candidatos tiene costo inicial $\le h$.

* Para corrientes ordinarias independientes $A,X$ y $R\ge2$, resulta
$$
 \mathbb P\left\{\sup_{0\le u\le1}(A(u)+X(-u))
             \ge\sup_{|u|\le R}(A(u)+X(-u))-h\right\}
       \le C_\alpha\frac{(1+h)^{1/\alpha}}R .
$$
En efecto se trasladan la prueba y su ventana por enteros $j$ con $[j,j+1]\subset[-R/2,R/2]$, sin cambiar probabilidades por estacionariedad de incrementos. Cada éxito obliga a que esa celda cerrada toque el conjunto de casi óptimos en $[-R/2,R/2]$. Se suma usando (CandidatosUniformes) condicionalmente en $X$, con factor dos por incluir ambos bordes.

El alcance es una estimación de conteo y de distancia entre competidores para un mismo máximo. No hemos deducido una mejora en el exponente de presión ni una cota sobre la coincidencia de ganadores para dos máximos con zonas de observación distintas.


## 6. Momentos de todo orden y varios competidores

**Mejora de (CandidatosUniformes).** Para cada entero $\ell\ge1$ y todo $d\ge1$, $0\le h\le d^\alpha$,
$$
 \boxed{\begin{aligned}
 \mathbb E[N_d(h)^\ell\mathbf1_{\{N_d(h)>100\ell\}}]
       &\le C_{\alpha,\ell}\big((1+h)d^{-\alpha}\big)^\ell,\\
 \mathbb E N_d(d^\alpha)^\ell &\le C_{\alpha,\ell},\\
 \mathbb E N_1(h')^\ell &\le C_{\alpha,\ell}(1+h')^{\ell/\alpha}
                                     \qquad(h'\ge0).
 \end{aligned}}
 \tag{MomentosCandidatos}
$$
Se mantienen los condicionamientos de §5. La última cota sigue de la segunda por subdivisión. Para la primera se busca separar $\ell$ candidatos y superar con todos ellos al resto, sin fijar de antemano al ganador. Las cajas que certifican la regularidad de los relojes pueden superponerse.

### 6.1. Listas separadas y conteo determinista

Trabajamos primero con una lista finita. Sumaremos sobre todas las $\ell$-uplas ordenadas $\mathbf i$ de índices de celdas cuyas distancias por pares son $\ge32$, restringidas a celdas que tocan $S$. Ponemos
$$
 U_{\mathbf i}=\bigcup_{i\in\mathbf i} I_i^+.
$$
Sea $H_{\mathbf i}$ el evento de que $\mathscr G_h$ toque cada $I_i$ de la lista y también $S\setminus U_{\mathbf i}$. Si $N_d(h)>100\ell$, cada elección de $\ell$ celdas ocupadas separadas tiene algún competidor exterior, pues cada ampliación cubre a lo sumo diez celdas. Las listas elegibles son al menos $(N_d(h)/4)^\ell$, por elección sucesiva descartando a lo sumo $63$ índices por cada celda ya elegida.

Definamos $Q_{\mathbf i}$ como el evento de que **en cada** $I_i$ de la lista exista un candidato de premio estrictamente mayor que todos los de $S\setminus U_{\mathbf i}$. Para cualquier realización
$$
                    \sum_{\mathbf i}\mathbf1_{Q_{\mathbf i}}\le 10^\ell\ell! .
 \tag{ContarSuperiores}
$$
En efecto un ganador elegido por una regla fija debe pertenecer a una de las ampliaciones. Hay a lo sumo diez posibilidades para su índice y $\ell$ para su lugar en la lista. Se retiran los candidatos de esa ampliación y la lista restante conserva la propiedad en el conjunto reducido por disjunción. Se itera.

### 6.2. Regularidad para el acoplamiento simultáneo

Fijamos $\alpha<\beta<\sigma$ como en §2 y $\epsilon>0$ con $\alpha+2\epsilon<\beta$. Para cada lista cambiamos por separado la intensidad en las $\ell$ bandas $\mathcal B_i$ de §2 con parámetros $-\delta\le z_i\le2\delta$, $\delta=1/(2\sqrt V)$. Son disjuntas, pues en tiempos comunes la distancia entre ejes es al menos $32cd$. Usamos los mismos relojes auxiliares entre configuraciones de la familia para esa lista. Llamamos $\omega_+$ a la configuración con parámetros todos $2\delta$ y $\omega_0$ a la ordinaria. Sea $F_{\mathbf i}$ el suceso de que para alguna configuración de la familia $\mathscr G_h$ toque todas las $I_i$, sin exigir ya competidor exterior.

Usamos los testigos $B_{i,j}$ de §3 con las siguientes precisiones.

* Para el confinamiento ensayamos $\omega_0$ y $\omega_+$ en los puentes. Aun con las otras bandas activas en $\omega_+$, el costo de cada fallo conserva (TestigosUniformes) por la segunda norma de la densidad conjunta acotada en función de $\ell$. Las pruebas son locales en $D_{i,j}$ ya que sólo consultan las marcas entre los extremos de esos puentes. Por absoluta continuidad conjunta y §3.1 la ausencia de fallos implica $E_i$ para todos los índices de la lista en ambos ambientes.
* Las pruebas de conteos en cada caja usan $\omega_+$, que domina la familia. El cono de la fila izquierda y las pruebas de los gradientes iniciales se toman **sólo en la ordinaria**. Así la ausencia de fallos en todos los niveles posteriores a $j$ da, en cada $D_{i,j}$, el control $O(T_j^3)$ de la oscilación de las alturas ordinarias, por la prueba de §3.2. Se añaden en $B_{i,0}$ los fallos de
$$
  Z_{+,i}=\exp(-2\delta V)(1+2\delta)^{N^+(\mathcal B_i)}
                          \le d^\epsilon .
$$
Aquí se evalúa la densidad en los conteos de la propia configuración $\omega_+$. En esa ley $Z_{+,i}$ tiene momentos acotados de todo orden fijo por la misma transformada de Poisson, por lo que siguen valiendo (TestigosUniformes) y la medibilidad local.

Si no hubo fallos en ningún índice a niveles estrictamente mayores que $j$, cualquier configuración de la familia difiere en las alturas de la fila cero de la ordinaria en a lo sumo $C_\ell T_j^6$, simultáneamente para todos los tiempos con el mismo anclaje anterior. Esta comparación también vale si se reemplazan en la ordinaria los relojes de una de las cajas $D_{i,j}$, o los de todas las bandas, por nuevos relojes con a lo sumo $T_j^3$ marcas por caja o por banda.

Para verlo, en lugar de suponer que las condiciones iniciales de las cajas se conservan, recorremos en orden cronológico las marcas que cambian, a lo sumo $C_\ell T_j^3$ por los conteos en las cajas mayores. En cada una la discrepancia máxima entre la evolución ordinaria y la modificada aumenta a lo sumo en
$$
                1+(h_{x-1}(u-)-h_x(u-))^+
$$
de la evolución **ordinaria** en esa fila y tiempo. Si la marca fue retirada se usa el salto ordinario. Si fue agregada se usa la contracción de la actualización al aplicarla en ambas configuraciones y luego el salto que habría dado en la ordinaria. El resto de las marcas no aumenta la distancia supremo. Sólo hacen falta las filas hasta cero y sus conos de acceso. El sumando está acotado por $C T_j^3$ por la oscilación ordinaria en la caja, incluyendo su frontera izquierda. Esto da la afirmación, que permite cajas superpuestas y anclas anteriores a todos los cambios.

### 6.3. Las excepciones bajo la suma en las listas

Suponemos inductivamente que $\mathbb E N_D(D^\alpha)^\ell\le C_*$ para todas las escalas $D\ge2d$ y todos los orígenes de malla, ahora con $C_* = 2(100\ell)^\ell$. Si $A_{\mathbf i}(y)$ es el evento de que $\mathscr G_y$ toque todas las celdas ampliadas, tenemos como en (CoberturaMayor)
$$
 \sum_{\mathbf i}\mathbb P_0(A_{\mathbf i}(D^\alpha))
                       \le C_\ell C_* (D/d)^\ell .
 \tag{CoberturaLista}
$$
Sea $\mathcal R_{\mathbf i}$ la ausencia de todos los fallos de §6.2. Entonces
$$
 \sum_{\mathbf i}\mathbb P(F_{\mathbf i}\cap\mathcal R_{\mathbf i}^c)
                       \le C_{\ell,b} C_* d^{-b}
                  \qquad(b>0).
 \tag{RaroLista}
$$
En efecto, se elige el mayor nivel $j$ de fallo de la lista, cobrando por unión sobre el índice $i$ que falla a ese nivel. Se reemplazan con relojes ordinarios frescos sólo los de $D_{i,j}$ en $\omega_0$. Si se verifica el límite de conteo fresco $T_j^3$, en el evento de la izquierda con ese último fallo, la configuración reemplazada cumple $A_{\mathbf i}(T_j^8)$ por las dos comparaciones de §6.2 con la ordinaria. El nuevo ambiente es independiente de $B_{i,j}$ y la condición de conteo fresco cuesta un factor a lo sumo dos. Queda un mayorante
$$
       2\sum_{j\ge0}\sum_{\mathbf i}\sum_{i\in\mathbf i}
           \mathbb P(B_{i,j})\,\mathbb P_0(A_{\mathbf i}(T_j^8)),
$$
que satisface la cota pedida por (CoberturaLista) y (TestigosUniformes), eligiendo primero el orden de estos últimos.

Necesitamos otra forma de cobrar un suceso raro. Si $G_{\mathbf i}$ tiene probabilidad condicional $\le e_*$ dados todos los relojes exteriores a la unión de las bandas, entonces
$$
 \sum_{\mathbf i}\mathbb P(G_{\mathbf i}\cap F_{\mathbf i}
                                            \cap\mathcal R_{\mathbf i})
    \le C_\ell C_* e_* (T_0^{8/\alpha}/d)^\ell .
 \tag{ExteriorLista}
$$
En efecto, para casi todo exterior en que $F_{\mathbf i}\cap\mathcal R_{\mathbf i}$ tenga probabilidad condicional positiva, $A_{\mathbf i}(T_0^8)$ tiene probabilidad condicional ordinaria al menos $1/2$. Se toma una realización con los dos sucesos y se sustituyen en su $\omega_0$ todas las bandas por relojes ordinarios frescos con a lo sumo $T_0^3$ marcas por banda. La implicación es de nuevo por §6.2 con $j=0$.
La ley de esta prueba fresca antes de restringir conteos sólo depende del exterior y éstos satisfacen la restricción con probabilidad al menos $1/2$. El razonamiento se aplica a casi todo par de realización y prueba fresca por Fubini. Se cobra entonces $2e_*$ por la probabilidad ordinaria de $A_{\mathbf i}(T_0^8)$ y se usa (CoberturaLista).

### 6.4. Exceder un umbral común en cada banda

Trabajamos sólo con listas con $S\setminus U_{\mathbf i}$ no vacío. Dados los exteriores fijamos un ancla anterior a todas las bandas y candidatos. Definimos $M_*$ como el máximo sobre $S\setminus U_{\mathbf i}$ al borrar todas las marcas de las bandas. Para cada celda $I_i$ de la lista calculamos el máximo $M_i^\circ(z_i)$ entre sus candidatos, sin marcas en las demás bandas, exigiendo permanecer en la suya durante toda su duración. Se admite valor $-\infty$ en ausencia de caminos. Esta variable sólo requiere el exterior y los relojes de esa banda. Cuando en una configuración se cumplen todos los $E_i$, $M_*$ coincide con el máximo exterior verdadero y cada $M_i^\circ$ con el máximo en su celda, por §2 y la separación. En cualquier configuración, el máximo verdadero en una celda es al menos su valor restringido.

Para cada $i$ se revela el parámetro de la banda desde $-\delta$ y se toma la primera intensidad que alcanza $M_i^\circ\ge M_*-h$, si existe hasta $\delta$. Es una parada dados los exteriores. Sea
$$
                   w_*=(1+h)d^\epsilon/L.
$$
Se cumple $w_*\le\delta$ para $d$ grande. Si hay parada, se elige un óptimo restringido en ella. Al aumentar el parámetro en $w_*$ se agregan a ese camino puntos de media $(1+h)d^\epsilon$ y ley condicional de Poisson. Esas marcas son compatibles con la restricción de permanencia y el premio aumenta al menos en su número.
Sea $G_{\mathbf i}$ el fallo de que en cada parada existente se agreguen más de $2h$ marcas sobre el camino elegido. Tiene probabilidad condicional $\le C_\ell e^{-c_1d^\epsilon}$ por Chernoff, uniformemente en los exteriores. El incremento se considera aun si rebasa $\delta$, pues la familia se construyó hasta $2\delta$.

Si ocurre $H_{\mathbf i}$ con todos los $E_i$ a parámetros en $[-\delta,\delta]^\ell$, para cada $i$ se cumple
$$
                    M_*-h\le M_i^\circ(z_i)\le M_*+h.
$$
Fuera de $G_{\mathbf i}$ cada parámetro debe estar en un intervalo de longitud $w_*$ desde su parada, por monotonía. Y si ocurrió al menos uno de esos éxitos simultáneos y además $\mathcal R_{\mathbf i}$, en $\omega_+$ tenemos $Q_{\mathbf i}$ fuera de $G_{\mathbf i}$. En efecto todos los máximos restringidos han pasado por encima de $M_*+h$ y los $E_i$ en $\omega_+$ garantizan que el máximo exterior conserva el valor $M_*$.

La mezcla uniforme en el cubo de parámetros domina la ley ordinaria con constante $C^\ell$, por §2 multiplicado sobre bandas disjuntas. Integramos el volumen de los éxitos dentro del cubo. Para los fallos $\mathcal R_{\mathbf i}^c$ y $G_{\mathbf i}\cap\mathcal R_{\mathbf i}$ usamos el volumen total sólo si hubo éxito, lo que implica $F_{\mathbf i}$. Esos costos sumados son menores que toda potencia inversa por (RaroLista) y (ExteriorLista). También el fallo de algún $E_i$ en $\omega_0$ con $H_{\mathbf i}$ se paga por (RaroLista).
En el resto, el volumen relativo es a lo sumo $(w_*/(2\delta))^\ell$ y
$$
 \mathbb P(Q_{\mathbf i}(\omega_+),\mathcal R_{\mathbf i})
              \le d^{\epsilon\ell}\mathbb P_0(Q_{\mathbf i}),
$$
por la restricción de las densidades en §6.2, retirando los otros requisitos de regularidad. Con (ContarSuperiores) queda
$$
 \sum_{\mathbf i}\mathbb P_0(H_{\mathbf i})
  \le C_\ell\big((1+h)d^{-\beta+2\epsilon}\big)^\ell
          + C_{\ell,b} C_* d^{-b}.
$$
El conteo de §6.1 muestra que el aporte a la esperanza de $N_d(d^\alpha)^\ell$ por encima de $100\ell$ es $o(1)$, pues $\alpha+2\epsilon<\beta$. Se cierra la inducción desde escalas mayores que el diámetro de $S$. Con la misma desigualdad para $h$ general se obtiene la primera cota de (MomentosCandidatos), tomando $b>\alpha\ell$. Los $d$ acotados por el umbral fijo se cubren por subdivisión y aumento de la constante. Los pasos a listas numerables y a intervalos se hacen como en §5.


## 7. Separaciones múltiples y réplicas temporales

**Consecuencias de §6.** Para $d\ge1$ sea $P_d(h)$ la cantidad máxima de elementos de $\mathscr G_h$ a distancias mutuas $\ge d$. Para todo entero $k\ge0$ y todo $q\ge0$ fijo,
$$
 \boxed{\displaystyle
  \mathbb E[N_1(h)^q\mathbf1_{\{P_d(h)\ge k+1\}}]
       \le C_{\alpha,k,q}(1+h)^{q/\alpha}
                     \min\{1,((1+h)d^{-\alpha})^k\}.}
 \tag{SeparadosUniformes}
$$
En efecto, primero tomemos $k\ge1$ y $q=0$. Usamos celdas de largo $d/64$ para $d$ grande y $h\le(d/64)^\alpha$, pudiendo en otro caso aumentar la constante. Elegir $k+1$ candidatos separados implica $H_{\mathbf i}$ de §6.1 para la lista de las celdas de $k$ de ellos. La suma de esas probabilidades en §6.4 basta. Para $q>0$ trabajamos con $\alpha'$ estrictamente entre $\alpha$ y $\sigma$. Por Hölder con exponente $a>1$ en el conteo y $a/(a-1)$ en el indicador usamos (MomentosCandidatos) a exponente $aq$, usando monotonía de las normas para aplicar la cota al entero superior sin cambiar el exponente $q/\alpha'$ tras tomar la raíz correspondiente, y la cota de probabilidad recién probada, ambas a $\alpha'$. Se elige $a$ grande para que $\alpha'(1-1/a)\ge\alpha$. Esto da (SeparadosUniformes), siendo el caso $k=0$ inmediato. En los límites de §5 se pueden reducir las separaciones a $d/2$ para evitar problemas con pares en extremos. Para $d$ acotado basta la cota de momentos sin indicador.

Sean ahora $X,B_1,\ldots,B_m$ corrientes ordinarias independientes a pendiente común $r$, y $Z_l(y)=X(y)+B_l(-y)$, $1\le l\le m$. Para $R\ge4$ consideramos en cada concurso el conjunto $\mathscr G^{(l)}_h$ relativo al máximo de $Z_l$ en $[-R,R]$. Fijamos enteros $k_1,\ldots,k_m\ge0$ y $d\ge1$. Sea $\mathcal E$ el evento de que, para cada $l$,

* alguna posición en $[0,1]$ pertenece a $\mathscr G^{(l)}_h$,
* hay $k_l+1$ posiciones de $\mathscr G^{(l)}_h$ en $[-R/5,R/5]$ a distancias mutuas $\ge d$.

Se tiene, con $k=k_1+\cdots+k_m$,
$$
 \mathbb P(\mathcal E)
      \le \frac{C_{\alpha,m,k}}R\,(1+h)^{1/\alpha}
                  \min\{1,((1+h)d^{-\alpha})^k\}.
 \tag{SeparadosReplicas}
$$
En efecto, trasladamos la prueba por los enteros $|j|\le R/4$. Las probabilidades son idénticas por estacionariedad de incrementos. Cada éxito obliga a las mismas separaciones para el concurso restringido a $[-R/2,R/2]$, que contiene las posiciones trasladadas y está dentro de las ventanas mayores. También obliga a que la celda $[j,j+1]$ toque en la primera réplica el conjunto de casi óptimos para esa ventana fija menor. El número de pruebas exitosas se acota por el doble de su $N_1(h)$, multiplicado por los indicadores de las separaciones en todos los concursos de ventana menor. Dada $X$ son independientes los concursos y se aplica (SeparadosUniformes) tras reflejar los tiempos, con $q=1$ en el primero y $q=0$ en los demás.

Para ganadores exactos y rivales a distancias proporcionales a $R$, [competencia_corrientes.md](competencia_corrientes.md) §5 obtiene el exponente $\sigma$ en lugar de $\alpha$. Aquí se admite $d$ intermedio, con constantes independientes de $R/d$, y se cuentan casi óptimos también en la celda central. Por ejemplo, si $m=2$, $h$ es fijo y $k\ge3$, tomando $1/6<\alpha<\sigma$ y $d=R^\lambda$ con $1/(6\alpha)<\lambda<1$ se obtiene $o(R^{-3/2})$. No se ha controlado la coincidencia de dos ganadores aislados requerida en [ventana_entrada.md](ventana_entrada.md) (DosCorrientes).

