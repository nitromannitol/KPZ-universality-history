# Ortantes, dominación y composición en el lema 3.2 de Dauvergne y Zhang

Lectura adversarial independiente del 15 de diciembre de 2026. Fuente fijada en [arXiv 2412.13032v3, del 9 de agosto de 2025](https://arxiv.org/abs/2412.13032v3), en especial [teorema 1.1](https://arxiv.org/html/2412.13032v3#S1) y [§3, lemas 3.2 a 3.4](https://arxiv.org/pdf/2412.13032v3#page=16). Examino la caracterización a partir del campo racional. No presupongo un acoplamiento de operadores para entradas generales ni una ley de composición de la candidata.

**Dictamen.** Hay una laguna en la deducción del lema 3.2. La frase de la línea 460 del HTML que identifica la comparación de ortantes con dominación estocástica es falsa, aun agregando la igualdad de todas las marginales individuales de la línea 461. La conclusión del lema es más fuerte de lo probado y se necesita en el lema 3.3. No obtuve una refutación del teorema con las marginales multitemporales exactas de KPZ ni una demostración de esa conclusión a partir de sus tres hipótesis solas.

Lo que sí se puede probar sin hipótesis nuevas incluye una comparación estocástica en el otro sentido de aplicación del núcleo, orden convexo de las diferencias de la columna y continuidad espacial de cada losa. Doy dos reparaciones condicionales. Cada una sólo requiere un dato de esperanza por losa y destino, incluso sobre un conjunto denso. En la comparación de OSBD ambos datos tienen verificaciones independientes en el ámbito indicado al final.

## 1. Qué dicen las hipótesis y qué se necesita

Escribo $M_{s,t}(x,y)=\mathcal M(x,s;y,t)$ para la candidata y $L_{s,t}$ para el paisaje dirigido de referencia. Los tiempos y puntos de evaluación de $M$ son racionales. Las tres premisas del [teorema 1.1 y observación 1.2](https://arxiv.org/html/2412.13032v3#S1) son las siguientes.

1. Para $r<s<t$, $M_{r,s}(a,x)+M_{s,t}(x,y)\le M_{r,t}(a,y)$.
2. Dada una partición temporal finita, las matrices enteras de los intervalos consecutivos son independientes.
3. Para cada $p=(a,r)$ fijo, el proceso de todas las salidas futuras $M(p;\cdot)$ tiene la ley conjunta del correspondiente proceso de $L$, incluidos varios tiempos a la vez.

La tercera condición permite identificar la ley de dos perfiles a tiempos distintos nacidos de **un mismo origen**. La segunda basta para independizar una matriz de una matriz adyacente. No doy por supuesta la independencia de las dos familias de todos los subintervalos a cada lado de un corte.

Para una losa fija $s<t$, omito los tiempos y pongo
$$
 (g\diamond M)(y)=\sup_{x\in\mathbb Q}(g(x)+M(x,y)),\qquad
 (M\diamond f)(x)=\sup_{y\in\mathbb Q}(M(x,y)+f(y)).
$$
Al principio $g,f$ sólo toman valores reales en sendas listas finitas no vacías, con $-\infty$ en el resto. La definición de estas variables por un máximo finito no identifica sus leyes. El objetivo del lema 3.2 es la igualdad en ley del segundo perfil con $L\diamond f$, que por inversión del tiempo tiene la ley de $f\diamond L$. Esta inversión es válida para la **referencia**, por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108) y estacionariedad temporal. El lema cubre también entradas de la clase $\mathrm{UC}_0$ soportadas en los racionales.

Hay una equivalencia útil. Para todas las entradas finitas,
$$
 \{M\diamond f\le-g\}=\{g\diamond M\le-f\}.
 \tag{1}
$$
Cualquiera de las dos igualdades de leyes de perfiles para toda entrada finita implica la otra, probando todos los ortantes por (1). Para concluir igualdad sí bastan los ortantes con igualdad de probabilidades.

## 2. La falla lógica y un ejemplo con marginales exactas

Tómense $U,V$ uniformes independientes en $[0,1]$, $X=(U,U)$ e $Y=(U,V)$. Para $a,b\in[0,1]$,
$$
 \mathbb P(X\le(a,b))=\min(a,b)\ge ab=\mathbb P(Y\le(a,b)).
$$
Las marginales coinciden. En el creciente $(1/2,\infty)^2$ las probabilidades son $1/2$ y $1/4$, respectivamente. Falla $X\le_{\rm st}Y$, donde el orden estocástico compara todas las funciones crecientes acotadas.

Incluso se puede conservar la ley puntual exacta exigida para la columna del lema, para $f=\delta_y$. Sea $d=t-s$ y $T$ una única variable Tracy–Widom GUE. Reemplácese la columna $L(x,y)$ por
$$
 X(x)=d^{1/3}T-(x-y)^2/d
$$
con el mismo $T$ en cada sitio. Las marginales son correctas por el [lema 2.6](https://arxiv.org/html/2412.13032v3#S2). En toda lista finita la probabilidad de un ortante inferior es el mínimo de las marginales, cota superior para cualquier acoplamiento. La columna compensada es constante. La compensada de referencia tiene diferencias no degeneradas, por la comparación local con un puente browniano del [lema 2.7](https://arxiv.org/html/2412.13032v3#S2). Ambas columnas sin compensar son continuas y caen parabólicamente. Esto impugna el paso sobre un perfil fijo. Construir simultáneamente el campo, con todos los tiempos y las tres premisas, sería una tarea distinta.

## 3. La comparación que sí se obtiene

Para toda entrada finita $g$ y lista finita de destinos $Y$ vale
$$
 (g\diamond M)|_Y\ \le_{\rm st}\ (g\diamond L)|_Y.
 \tag{2}
$$
Doy la prueba para tests continuos crecientes acotados $\Phi$, suficientes en dimensión finita. En particular, se puede aproximar cualquier indicador de ortante inferior por funciones continuas decrecientes en las coordenadas, con el signo correspondiente.

Fijo $p=(a,r)$, $r<s$, y escribo $H=M_{r,s}(a,\cdot)$, $Z=M_{r,t}(a,\cdot)$. $H$ se extiende continuamente por la tercera premisa. Para un evento $A$ de probabilidad positiva medible en $H$, sobre el que $H\ge g$, la independencia y la desigualdad triangular dan
$$
 \mathbb E\Phi((g\diamond M)|_Y)
 \le \mathbb E[\Phi(Z|_Y)\mid A]
 =\mathbb E[\Phi((H\diamond L')|_Y)\mid A].
 \tag{3}
$$
Aquí $L'$ es una losa de referencia independiente de $H$. La igualdad usa la ley conjunta de $(H,Z)$ y la composición de la referencia, donde el supremo puede tomarse sobre los racionales por continuidad. No afirma una ley condicional de $M$ dado $(H,Z)$.

Para $g(x_i)=g_i$ en los sitios activos, existe un evento $A_n$ de probabilidad positiva en que

* $g_i\le H(x_i)\le g_i+1/n$ y $H\le g_i+1/n$ a distancia menor que $\delta_n$ de $x_i$,
* $H\le-n$ en el complemento de esas vecindades, disjuntas y con $\delta_n\downarrow0$.

Basta tomar $n$ grande. La caída de la fila de referencia permite fijar $R_n$ con probabilidad positiva de que el exterior de $[-R_n,R_n]$ quede bajo $-n-1$, y con todos los picos en el interior. Se puede usar la [cota global de Dauvergne, Ortmann y Virág, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59). Condicionando en ese exterior, hay un tubo abierto alrededor de una poligonal que realiza las restricciones con margen y respeta los extremos. El [lema 2.7 de Dauvergne y Zhang](https://arxiv.org/html/2412.13032v3#S2) da masa positiva, después de trasladar y reescalar. Para este uso de soporte también basta la propiedad de Gibbs de las primeras $k$ curvas del [teorema 3.1 de Corwin y Hammond](https://arxiv.org/pdf/1108.2291v2#page=12). En efecto, por orden y continuidad la curva $k+1$ tiende a $-\infty$ uniformemente en el compacto si se tiene la caída puntual simultánea en todo el compacto, o bien la cota uniforme citada en la prueba del lema 2.7. Elegido un $k$ determinista suficientemente grande para que haya masa positiva con la barrera debajo de la poligonal, caben $k-1$ curvas intermedias estrictamente ordenadas con los extremos dados. Los puentes independientes tienen masa positiva en tubos suficientemente estrechos alrededor de esas curvas. En lo que sigue tomo el lema 2.7 como premisa de soporte.

Para cada realización de $L'$ y todo $h$ en $A_n$,
$$
 (g\diamond L')(y)\le (h\diamond L')(y)
 \le \max\left\{\max_i\left(g_i+1/n+\sup_{|x-x_i|\le\delta_n}L'(x,y)\right),
                  -n+\sup_xL'(x,y)\right\}.
 \tag{4}
$$
Los extremos convergen al mismo valor por continuidad y caída de la columna de referencia. El encaje es uniforme en $h$ y en la lista finita $Y$. Convergencia acotada en (3) da (2). Este argumento evita inferir convergencia de probabilidades de eventos cerrados directamente de convergencia débil, punto que pediría justificación en la línea 459 del HTML.

Aplicando (1) a (2) se recupera sólo
$$
 \mathbb P(M\diamond f\le-g)\ge\mathbb P(L\diamond f\le-g).
 \tag{5}
$$
En efecto, el test de la derecha de (1) es un ortante para **una misma** $g$. Uniones de varios ortantes en la izquierda requerirían en general varias entradas $g$ simultáneas en la derecha. La igualdad marginal de la línea 461 vale para $M\diamond f$ por la tercera premisa. El orden completo (2) vale para $g\diamond M$. Si $g$ tiene varios picos, la ley en un solo destino de este último perfil es justamente el dato que falta.

## 4. Ganancia incondicional de regularidad

La comparación (2) impone una cota fuerte a los incrementos entre orígenes. Fijo $y$ y pongo $K_M(x,y)=M(x,y)+(x-y)^2/d$, con notación análoga para $K_L$. Para $U=K_M(x,y)$, $V=K_M(x',y)$, y subíndice $L$ para la referencia, resulta
$$
 \mathbb E(U-V-b)_+
 =\mathbb E\max(U-b,V)-\mathbb E V
 \le\mathbb E(U_L-V_L-b)_+
 \qquad (b\in\mathbb R).
 \tag{6}
$$
En efecto, se aplican (2) con dos alturas que incorporan las parábolas y el desplazamiento $-b$, y la igualdad de las medias individuales. Los tests lineales se obtienen truncando por ambos lados, pues cada coordenada es integrable. Intercambiar $x,x'$ controla la otra parte. Esto da el orden convexo de las diferencias centradas. En particular, integrando para $b\ge0$ contra $p(p-1)b^{p-2}\,db$,
$$
 \mathbb E|K_M(x,y)-K_M(x',y)|^p
 \le\mathbb E|K_L(x,y)-K_L(x',y)|^p
 \le C_p|x-x'|^{p/2}\quad(p>1).
 \tag{7}
$$
La última desigualdad se obtiene del [lema 10.4 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7#page=56), primero en su malla y luego por continuidad de la referencia y Fatou. Se fija la diferencia temporal en cero y se hace tender a infinito el coeficiente de su término temporal. Aquí se usan los momentos finitos de $T$, por ejemplo de las colas de la variable de control del [corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) en duración uno. Las constantes son uniformes en los puntos y la duración. Para diferencias en $y$ se aplica directamente la tercera premisa. La cota de colas subgaussianas espaciales también se transfiere aplicando el orden convexo a las exponenciales y usando la cota subgaussiana de la referencia.

Por Kolmogórov en dos dimensiones hay una extensión continua de cada losa, localmente Hölder de todo orden menor que $1/2$, que preserva simultáneamente los valores racionales. Más explícitamente, en cada cuadrado de lado uno la norma $L^p$ del máximo de los incrementos compensados de la malla diádica de paso $2^{-m}$ es a lo sumo $C_p2^{-m(1/2-2/p)}$. Se suman las escalas para $p>4$ y se añade el valor en un vértice. Se obtiene
$$
 \left\|\sup_{[i,i+1]\times[j,j+1]} |K_M|\right\|_p\le C_p(1+d^{1/3})
$$
uniformemente en $i,j$, y para los $p$ menores por monotonía. En coordenadas de duración unitaria, dividiendo las alturas por $d^{1/3}$ y los argumentos por $d^{2/3}$, la misma prueba da una constante sin dependencia de $d$. En particular para $d,y$ fijos,
$$
 |K_M(x,y)|\le W(1+|x|)^{1/2},\qquad \mathbb E W^p<\infty\quad(p<\infty),
 \tag{8}
$$
por suma sobre intervalos enteros usando un momento suficientemente alto. La columna original tiene supremo finito e integrable y cae a $-\infty$. Esto justifica (4) también para la candidata.

Para los tiempos se obtiene al menos continuidad en probabilidad. Si $A=M_{s,t}(x,y)$, $B=M_{s+h,t}(x,y)$ con $h>0$, entonces $A-B\ge M_{s,s+h}(x,x)$. Por la fórmula puntual,
$$
 \mathbb E|A-B|
 =\mathbb E(A-B)+2\mathbb E(A-B)_-
 \le C h + 2 h^{1/3}\mathbb E T_-
$$
localmente para tiempos separados de la diagonal y coordenadas acotadas. La variación del tiempo final se controla por la ley de la fila. Junto con (7) y la continuidad del centrado esto da continuidad en probabilidad de cualquier vector finito al variar todos los argumentos racionales. La estimación de primer momento en $s$ no da por sí sola la extensión temporal de Hölder del corolario 3.5.

## 5. Dos maneras de completar la prueba con un dato escalar

Fijo $(s,t,y)$, $s<t$. El objetivo intermedio es
$$
 (g\diamond M_{s,t})(y)\stackrel{\rm ley}= (g\diamond L_{s,t})(y)
 \qquad\text{para toda entrada finita }g.
 \tag{9}
$$

### 5.1. Una sola llegada desde el pasado

Basta que **exista un solo** punto determinista $p=(a,r)$, $r<s$, que puede depender de $(s,t,y)$, para el que
$$
 \mathbb E\sup_{z\in\mathbb Q}\big[M_{r,s}(a,z)+M_{s,t}(z,y)\big]
 \ \ge\ \mathbb E M_{r,t}(a,y).
 \tag{10}
$$
Por la desigualdad triangular el signo opuesto es automático. El supremo $C$ es integrable al estar entre la suma en $z=0$ y la altura directa $Z(y)$. Luego $C=Z(y)$ casi seguramente. Para los eventos $A_n$ de §3 con este mismo $p$, la ley de $C$ condicionada en $A_n$ tiende a la de $(g\diamond M)(y)$, por independencia de $H$ y $M$ y el encaje (4) ahora justificado por §4. La ley de $Z(y)$ condicionada en $A_n$ tiende a la de $(g\diamond L)(y)$ por (3) y (4). La igualdad para cada $n$ prueba (9). Se usó un contacto por destino, sin imponer a priori la composición para todos los orígenes. Se puede comprobar (10) por aproximación en probabilidad de la altura directa mediante sumas en un corte, incluso si los puntos intermedios se eligen en función del campo.

### 5.2. Una sola corriente media en equilibrio

Otra condición suficiente, sin invocar ningún contacto, usa un browniano bilateral $\beta$ de varianza $2$ por unidad, anclado en cero e independiente de los campos. Basta que
$$
 \mathbb E\sup_{z\in\mathbb Q}[\beta(z)+M_{s,t}(z,y)]
 \ \ge\ \mathbb E\sup_{z\in\mathbb Q}[\beta(z)+L_{s,t}(z,y)] .
 \tag{11}
$$
De nuevo la comparación inversa ya está probada. No se exige que el perfil propagado por $M$ sea browniano.

Sea $\mathcal C_*=\{h\in C(\mathbb R):h(z)/(1+|z|)\to0\text{ al infinito}\}$ con la norma uniforme tras dividir por $1+|z|$. Defino
$$
 D(h)=\mathbb E(h\diamond L)(y)-\mathbb E(h\diamond M)(y).
$$
Por (2) en conjuntos finitos crecientes que agotan los racionales e incluyen cero, el primer término domina estocásticamente al segundo antes de tomar esperanzas. Luego $D(h)\ge0$. Las esperanzas son finitas y continuas en $h$. En una bola de radio $R$ centrada en cero, (8) y la parábola limitan los máximos a un compacto aleatorio común, comparando con el valor en cero. Para ver la dominación integrable basta acotar por arriba mediante
$$
 \sup_z \{(R+W)(1+|z|)-(z-y)^2/d\}\le C_{d,y}(1+R+W)^2,
$$
y por abajo mediante $-R+M(0,y)$, o la expresión correspondiente con $L$. En el compacto común la convergencia de entradas es uniforme.

Casi seguramente $\beta\in\mathcal C_*$ y $\|\beta\|_*$ tiene todos los momentos, por el máximo browniano en intervalos diádicos. Así (11) da $\mathbb E D(\beta)=0$ y $D(\beta)=0$ casi seguramente. Como $D$ es invariante al sumar constantes, $D(\beta+N)=0$ para $N$ normal estándar independiente. La ley de $\beta+N$ tiene soporte pleno en $\mathcal C_*$. En efecto, en un intervalo grande se aproxima una poligonal eligiendo el nivel, incrementos de una partición finita y puentes pequeños. En el exterior basta mantener los incrementos desde ambos extremos bajo $\epsilon(1+|z|)$ en valor absoluto, con probabilidad positiva por la estimación diádica, independiente del interior. Se elige el intervalo de modo que la entrada a aproximar ya tenga allí cociente por el peso menor que $\epsilon$. Por continuidad $D$ se anula en todo $\mathcal C_*$.

Para $g$ finita se toman
$$
 h_m(z)=\max\{-m,\max_i(g_i-m|z-x_i|)\}.
$$
Estas funciones decrecen a $g$. Para cada columna los máximos quedan en un compacto por comparación con $h_1$ y un pico fijo. Un límite subsecuencial de ganadores, contrastado primero con cada $h_j$ fijo y luego con $g$, prueba convergencia de las alturas. Domina la altura con $h_1$ y por abajo basta el competidor fijo. Se deduce igualdad de las esperanzas para $g$. Combinada con el orden unidimensional (2), implica (9), pues la diferencia no negativa de las funciones de distribución integra cero y es continua por la derecha.

### 5.3. De las leyes en un destino a los lemas 3.2 y 3.3

En cualquiera de las dos vías basta verificar el dato escalar en un conjunto denso de triples racionales $(s,t,y)$. Para una entrada finita fija, la continuidad en probabilidad de §4 extiende (9) a los demás triples por convergencia de máximos finitos. Los puntos $p$ de (10) pueden cambiar en cada aproximación. No hace falta un control uniforme de las probabilidades de los tubos.

Para una lista de $m$ destinos, (2) y (9) implican igualdad de leyes conjuntas. Una verificación directa usa $b(v)=\sum_{j=1}^m\arctan v_j$. Si $\varphi$ es suave de soporte compacto, $Kb\pm\varphi$ son crecientes coordenada a coordenada para $K$ suficientemente grande. La esperanza de $b$ es la misma por (9). Aplicar (2) con ambos signos da igualdad de las esperanzas de $\varphi$. Ahora (1) da igualdad de leyes de $M\diamond f$ y $L\diamond f$ en todos los racionales para cualquier entrada finita $f$. Una entrada admisible de soporte racional se agota por restricciones crecientes a listas finitas, usando convergencia monótona de los supremos y la caída de referencia. La inversión temporal de $L$ completa el lema 3.2.

En particular, tomando $f=\delta_y$, la columna futura tiene la ley de referencia. La fila pasada tiene la ley de referencia por la tercera premisa y es independiente de esa columna por la segunda. El supremo de su suma tiene la ley de la altura directa por composición de $L$. La desigualdad triangular fuerza igualdad casi segura. Por numerabilidad vale simultáneamente para todos los datos racionales, como exige el lema 3.3. Así se repara también el insumo de la estimación temporal del lema 3.4.

## 6. Prueba de resistencia con una dinámica de referencia modificada

Se puede impugnar más que la frase sobre ortantes. La desigualdad triangular, la independencia, la igualdad multitemporal de todas las salidas desde cada origen respecto de una referencia con composición, el soporte de perfiles previos y aun (2) para toda entrada finita pueden coexistir con un defecto de composición. El siguiente ejemplo usa paisajes dirigidos genuinos de cada lado de una única sección irracional. Cambia la ley KPZ que atraviesa esa sección. Por ello delimita las reparaciones abstractas y deja intacta la posibilidad de un teorema específico de KPZ.

### 6.1. Construcción en todo el dominio racional

Fijo $c\in(0,1)$ irracional y paisajes dirigidos independientes $L^-,L^+$ antes y después de $c$, incluidos sus bordes en los usos correspondientes. Sean $U,V$ normales estándar independientes entre sí y de ambos paisajes. La referencia $R$ y la candidata $N$ usan los mismos paisajes en todas las losas situadas a un solo lado de $c$. Para $p=(x,s)$ con $s<c<t$, pongo
$$
 h_\pm(p)=L^-(x,s;\pm1,c),\qquad F_t(y)=\sup_z L^+(z,c;y,t).
$$
Los supremos son finitos por la caída parabólica. En las losas atravesadas se define
$$
 \begin{aligned}
 R(p;y,t)&=\max\{h_-(p)+U,\ h_+(p)+V\}+F_t(y),\\
 N(p;y,t)&=S(h_-(p),h_+(p))+F_t(y),\\
 S(a,b)&=\max\{\max(a,b)+U,\ \min(a,b)+V\}.
 \end{aligned}
 \tag{12}
$$
La transformación de la referencia en $c$ envía un perfil $h$ al perfil constante de altura $\max(h(-1)+U,h(1)+V)$. Conmuta con máximos y traslaciones verticales. Para $N$ se ordenan primero los dos valores, dando $U$ al mayor. Esta regla es creciente en ambos argumentos y conmuta con traslaciones verticales.

* En una partición racional a lo sumo una losa contiene $c$ en su interior. Sólo esa losa usa $(U,V)$, y los restantes datos provienen de incrementos independientes en cada paisaje. Se obtiene independencia de las matrices de losas adyacentes.
* Para $p$ fijo antes de $c$, condicionando en los dos paisajes, la permutación de $(U,V)$ que convierte la primera fórmula en la segunda es fija, incluso al considerar simultáneamente todos los destinos y tiempos futuros. Así la fila multitemporal de $N$ desde $p$ tiene exactamente la ley de la de $R$. Los puntos posteriores a $c$ no precisan permutación.
* Para un corte posterior a $c$ dentro de una losa atravesada, la composición vale para ambos campos por composición de $F$ con $L^+$. Para un corte $s<r<c$ se tiene
$$
 h_\pm(p)=\sup_{z\in\mathbb Q}
     [L^-(p;z,r)+h_\pm((z,r))].
$$
  Aplicar $S$ a las dos coordenadas de cada competidor y después tomar el supremo da a lo sumo $S(h_-(p),h_+(p))$. Es la desigualdad triangular para $N$. Para $R$ vale igualdad porque el máximo entre los dos canales conmuta con el supremo en $z$. La densidad racional basta por continuidad. En las demás losas las identidades vienen de los paisajes originales.
* Para cada tiempo racional $s$ se puede elegir $r<s$ del mismo lado de $c$, por lo que hay perfiles previos con el soporte de §3. Además, para cualquier entrada finita $g$ y losa atravesada, si $a_\pm=\max_i(g_i+h_\pm((x_i,s)))$, la salida de $N$ está acotada superiormente por $S(a_-,a_+)+F_t(y)$ a la vez en todos los destinos. Condicionando en los paisajes, esta cota tiene la ley de la salida de $R$ para la entrada fija $g$, otra vez por permutación. Así se cumple el orden estocástico hacia adelante (2), con $N,R$ en lugar de $M,L$. Por dualidad se cumplen también (5) y las igualdades marginales para la acción traspuesta.

### 6.2. Defecto estricto con probabilidad positiva

Tomo $p=(0,0)$ y $t=1$, $y=0$. Para $0<r<c$ racional escribo
$$
 D_\pm(z)=L^-(p;z,r)+L^-(z,r;\pm1,c),\qquad
 m_r=\sup_{z\in\mathbb Q}\min(D_-(z),D_+(z)).
$$
Sean $A=\max(h_-(p),h_+(p))$ y $B=\min(h_-(p),h_+(p))$. Quitando el término común $F_1(0)$, las alturas directa y compuesta en $N$ son respectivamente
$$
 \max\{U+A,V+B\},\qquad \max\{U+A,V+m_r\}.
 \tag{13}
$$
Se tiene $m_r\to-\infty$ en probabilidad cuando $r\uparrow c$. En efecto, $\sup_z L^-(p;z,r)$ es tenso por escala y caída parabólica. Para $\tau=c-r$ y ambas columnas de la segunda losa, el reescalamiento de (8) para el paisaje verdadero da
$$
 L^-(z,r;\pm1,c)\le
   -|z\mp1|^2/\tau+W_\tau(\tau^{1/3}+|z\mp1|^{1/2})
$$
con $W_\tau$ tenso, uniforme en $z$ y común a los dos signos tomando el máximo de los dos controles. Para cada $z$ elijo el signo más lejano, a distancia $q=1+|z|$. Si $\tau\le1$, el supremo para $q\ge1$ del lado derecho es a lo sumo $-1/\tau+O_{\mathbb P}(1)$, pues $q^2-1\ge(q-1)^2$ y $\sqrt q\le q$. Esto prueba la afirmación.

Como $B$ es finito, existe un $r$ racional fijo con $\mathbb P(m_r<B)>0$. En ese evento, condicionalmente en los paisajes, hay probabilidad positiva de $V-U>A-B$. La primera altura de (13) supera estrictamente a la segunda. Queda demostrado el defecto. El ejemplo impide reparar el argumento sólo a partir de (2), igualdad de filas y soporte. El cambio de referencia en (12) es esencial en esta construcción. La dinámica atravesada ya no da la ley del punto fijo KPZ exigida por el teorema 1.1.

## 7. Alcance para la comparación en OSBD

Leí como premisas locales el enunciado de [70, hipótesis de la comparación](../prueba/70_interfaces.md) y la conclusión de [72, entradas singulares](../prueba/72_transicion.md). Las versiones consultadas el 15 de diciembre tienen SHA-256 respectivos
~~~
8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801
cc2807d43605314cba211597b0d4f882fe3241260ab28e5055409851ac89297e
~~~

En ese marco la composición simultánea ya es premisa, por lo que (10) vale para cualquier llegada. Más directamente, la conclusión de 72 identifica la ley de salida para **cada entrada finita** y duración, suficiente por (1) para identificar los perfiles traspuestos. Para este paso ni siquiera hace falta pasar por las premisas multitemporales del teorema 1.1. Si se quieren obtener éstas desde la transición, la composición y la independencia permiten iterar las transiciones de cada perfil alcanzado. Para ello la transición en una entrada continua aleatoria independiente se identifica agotando los racionales por listas finitas y condicionando en la entrada.

Por otro lado, una vez establecidas las tres premisas del teorema 1.1, la igualdad (Est) de 70 a pendiente cero verifica (11) en losas pequeñas, en las coordenadas de duración unitaria y destino cero. Trasladar el destino resta el nivel browniano en el nuevo origen, que tiene media cero, y reescalar preserva la ley browniana de los incrementos. Esta observación da una segunda comprobación en ese rango. La extensión a duraciones arbitrarias en el marco de 70 puede apoyarse directamente en la composición o en la transición de 72.

La objeción afecta una invocación del teorema 1.1 basada sólo en sus tres premisas. Una aplicación que dispone de composición o de la transición completa de 72 puede reemplazar explícitamente el lema 3.2 por los razonamientos anteriores y seguir con la parte posterior de la caracterización. Esta lectura no certifica por sí sola los argumentos posteriores que identifican la ley de todo el campo, ni vuelve a auditar el establecimiento de las hipótesis de 70. La cuestión que sigue abierta aquí es derivar (9), o cualquiera de los datos escalares suficientes, exclusivamente de las tres premisas con la referencia KPZ exacta.
