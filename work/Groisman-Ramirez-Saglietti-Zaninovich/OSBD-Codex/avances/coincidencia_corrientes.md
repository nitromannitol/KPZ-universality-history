# Coincidencia exacta de dos máximos temporales con corrientes independientes

**Resultado parcial bajo (CU).** Se identifican, a constantes multiplicativas uniformes, el costo de revelar un único reloj de [cola independiente](cola_independiente.md) §8.4 y la probabilidad de coincidencia de dos máximos en la misma celda de longitud uno. En la prueba final las dos corrientes son independientes entre sí, incluso en los relojes de las filas observadas. El servicio es común a las dos pruebas. No se usa la potencia cúbica.

## 1. Enunciado

Sea $s$ en un compacto interior, $l=s-\epsilon$ con $\epsilon>0$ pequeño. En el semieje crítico de [objetivo.md](objetivo.md) §64, con olvidos de Poisson de tasa $c_s$ y cobro vertical propio, observamos la historia de las alturas de la fila física cero cuando la pared se encuentra en cero a tiempo ordinario cero. Sea
$$
           G(u)=g_0(0)-g_0(-u),\qquad u\ge0,
$$
con la convención continua a derecha en edades. Tomamos $X^1,X^2$ incrementos de altura en una fila del equilibrio ordinario de la recta de pendiente $l$ en dirección de su propia evolución, desde el instante cero, con valor inicial cero. Las dos corrientes y $G$ son independientes. Sea $\mathcal P$ sólo el reloj de la fila observada de $X^1$ en edades positivas. Definimos
$$
  Q^a=\sup_{u\ge0}(X^a(u)-G(u)),\qquad
  J_a=\left\lfloor \min\arg\max_{u\ge0}(X^a(u)-G(u))\right\rfloor ,
      \qquad a=1,2 .
$$
Los saltos de servicio y de cada corriente no se superponen. Al incluir ambos valores laterales no se pierde ningún valor por la convención elegida. Por (VolverAlCorte), la primera línea de [I] (TubDos) y [F] (EspP) a la potencia previa, los puntajes tienden a $-\infty$ casi seguramente por la separación de velocidades. En efecto se comparan en $[m,m+1)$ con $X^a(m+1)-G(m)$ y se suman las colas de orden arbitrario como en §64.3 de la referencia. El máximo tiene todos los momentos a separación fija.

**Teorema.** Con constantes locales uniformes $0<c<C<\infty$,
$$
 \boxed{\displaystyle
 c\,\mathbb P(J_1=J_2)\ \le\
 \mathbb E\operatorname{Var}(\mathbb E[Q^1\mid G,\mathcal P]\mid G)
       \ \le\ C\,\mathbb P(J_1=J_2).}
 \tag{CoincidirCorrientes}
$$
La cota superior se mantiene condicionalmente con cualquier servicio determinista no decreciente, escalonado con un número finito de saltos en cada compacto, en horizonte finito de longitud entera y con constantes independientes de ese horizonte. La cota inferior aquí es tras integrar la ley de $G$ indicada.

Por (UnaCorrienteReflejada) de la nota de cola, para $2<p\le3$ la potencia de presión $p$ equivale a
$$
    \mathbb P(J_1=J_2)\le C_K\epsilon^{3-\gamma},
                     \qquad \gamma=\frac{p+1}{p-1}.
 \tag{EncuentroIndependiente}
$$
A $p=3$ la cota pendiente es $C_K\epsilon$ y la equivalencia con (Objetivo) es por [I] (Vacio), en el orden de límites de [objetivo.md](objetivo.md) §54.1. El control de la coincidencia a esa potencia sigue abierto.

### 1.1. Interpolación

Primero trabajamos con la búsqueda en $[0,n)$, $n$ entero positivo, y omitimos de la notación el truncamiento. Basta tomar servicios escalonados con un número finito de saltos en el horizonte. Realizamos cada corriente ordinaria en la fila cero de su propia familia de relojes bilaterales. Para $0\le t\le1$ hacemos comunes a tasa $t$ los relojes de la fila observada de ambas réplicas sólo en $(0,n)$ y completamos con dos Poisson independientes de tasa $1-t$. Los demás datos de las dos corrientes son independientes, incluidos sus perfiles iniciales. Escribimos $\mathbb P_t,\mathbb E_t$ y
$$
            F(t)=\mathbb P_t(J_1=J_2).
$$
Esta función es al menos $1/n$. En efecto dadas $G$ y la parte común, las dos réplicas son independientes con la misma ley y basta Cauchy–Schwarz.

La prueba tiene tres pasos. En §§2–4 controlamos los candidatos a déficit acotado en relación con $F(t)$, incluso si ésta es muy pequeña. En §5 el costo de cambiar la coincidencia al variar la tasa es a lo sumo $C F(t)$, sin singularidad en $t=0$. Esto permite retirar toda la parte común. En §6 usamos el primer grado de Poisson para la otra desigualdad.

## 2. Candidatos de las dos pruebas y cobro de fallos locales

Para $0\le j<n$ entero y $z\ge0$, denotamos por $C_j^a(z)$ el evento de que la celda $[j,j+1)$ tenga un candidato de la prueba $a$ cuyo puntaje sea al menos $Q^a-z$. Escribimos $C_j(z)=C_j^1(z)\cap C_j^2(z)$. Fijamos una potencia previa $2<p_0<3$ de [G] (Pol) en una ampliación del compacto, $\xi=(p_0+1)/(2p_0)$ y
$$
            \xi<\alpha<1,\qquad
            \kappa>2/(1-\alpha),\qquad d>2\kappa .
$$
Probaremos que
$$
               A:=\sup_{z\ge0}
                   \frac{\mathbb E_t\sum_j\mathbf1_{C_j(z)}}{(1+z)^d}
                    \ \le\ C_K F(t).
 \tag{CandidatosCoincidentes}
$$
Por ahora usamos sólo $F(t)\le A\le n$. Los parámetros $n,t$ se dejan fijos en la definición de $A$. El argumento funciona tanto al fijar una prima $-G$ determinista como con el servicio del teorema, en cuyo caso $A$ incluye su promedio.

### 2.1. Cajas de relojes físicos

Para cada $j$ sea $E_j$ una prueba en los relojes de una o las dos corrientes, dentro de una caja de radio $L\ge1$ en espacio y tiempo, con centros deterministas cualesquiera que pueden depender de $j$. Basta considerar las filas no positivas de cada corriente. Se permite usar las componentes comunes y privadas de los relojes. Si se usa el servicio aleatorio, admitimos además pruebas en una caja de sus relojes físicos, independiente de las dos corrientes.
En el caso de dos corrientes la caja es la misma para ambas. Se puede incluir simultáneamente una caja del servicio con otro centro. Para la aplicación no se necesitan pruebas en el reloj de olvidos.

Si $\mathbb P_t(E_j)\le\delta$ se tiene
$$
       \sum_j\mathbb P_t(C_j(z),E_j)
          \le C_K A(1+z)^d (1+L)^{3d}\sqrt\delta .
 \tag{CajaCoincidencia}
$$
Detallamos la adaptación del reemplazo de [premio espacial](premio_espacial.md) §4 y [competencia uniforme](competencia_uniforme.md) §3.2.

Para cada $j$ tomamos cajas crecientes $D_{j,k}$ de radio espacial $T_k=2^k\lceil L+T_{\min}\rceil$ y duración $T_k$, con el mismo centro espacial y el mismo extremo superior temporal, ajustando el primer radio por un factor fijo para incluir la caja inicial. En estas cajas hay pruebas de fallo $B_{j,k}$ de los relojes con
$$
                  \mathbb P_t(B_{j,k})\le C_b T_k^{-b}
                            \quad\text{para todo }b>0.
$$
Para los relojes de las dos corrientes usamos la unión de las pruebas marginales. Si no ocurre ningún fallo de índice mayor que $k$, al reemplazar todos los relojes de la caja $D_{j,k}$ con a lo sumo $T_k^3$ marcas nuevas por réplica, el cambio de **cada** altura ordinaria durante la caja o después queda acotado en módulo por $C T_k^3$, anclando antes de la caja. Para un incremento se admite el doble.

En concreto se usan los siguientes fallos de §4.1 de [premio espacial](premio_espacial.md). Si $x$ es el centro espacial y $T=T_k$, se declara fallo al superar $T^3$ marcas en la caja. Se pide que el cono anterior de la fila $x-T-1$ durante la caja no exceda $10T$ pasos y se agrega la excepción al índice $k+5$. 
En el inicio de la caja se pide oscilación a lo sumo $13T^3$ en $[x-12T,x+T]$. La excepción queda cubierta casi seguramente por los testigos de gradientes de esa referencia, localizados también espacialmente. Para un gradiente a umbral $T^2$ basta usar los testigos a umbral $T$, a duraciones $C L_0^{m+1}T$, con probabilidades a lo sumo $C(1+L_0^m T)^2\exp(-c T2^m)$ y $L_0=2^b$ grande fijo. Se cargan a los índices $k+k_0+bm$ con $k_0$ fijo grande, conservando el decaimiento de todo orden. Estas pruebas implican que la frontera izquierda no alterada permanece entre la mínima altura inicial de ese intervalo y la máxima más $T_{k+5}^3$. En las filas de la caja se suma a lo sumo otro $T_{k+5}^3$, para cada una de las dos versiones, usando el conteo de la caja mayor para la original. En las filas a la derecha y tras la caja se conserva la comparación por contracción. Antes de la caja nada cambia. Todo esto vale también para las dos corrientes correlacionadas, pues son afirmaciones de cada marginal y el reemplazo conjunto mantiene la ley de ambas.

Para una caja del servicio aplicamos esas mismas pruebas a la recta ordinaria de pendiente $s$ que se usa para construir el semieje desde el pasado. Al reemplazar los relojes de la caja no alteramos los olvidos. En cada fila de la caja presente en el semieje, el crecimiento de la altura durante la caja, hasta que la pared elimine esa fila si corresponde, está dominado por el de la recta ordinaria con sus mismos relojes. En efecto los gradientes interiores están ordenados y en la pared el cobro vale uno. El orden vale en ambas versiones por la construcción desde el pasado y se mantiene hasta en una caja que atraviesa el corte cero, considerando sólo la parte anterior. 
Por las pruebas de la recta esos dos crecimientos son a lo sumo $C T_k^3$. Las alturas de pared en las dos versiones se pueden igualar al inicio de la caja, pues usan los mismos relojes anteriores. En las filas exteriores a la caja con idénticas marcas se usa la misma contracción y en los olvidos sólo se restringe. Con esto la modificación de $G$ está acotada en módulo por $C' T_k^3$. No se necesitó independencia del perfil del semieje y sus relojes pasados.

Por Borel–Cantelli hay un último fallo, con índice que tomamos cero si no hubo ninguno. En el caso de último índice $k$ hacemos el reemplazo en $D_{j,k}$ con relojes frescos de su propia ley. Si la prueba usa también una caja del servicio, tomamos la unión de los fallos de todos los ambientes en cada índice, y reemplazamos todas las cajas de ese índice. Con probabilidad al menos $1/2$ condicionada en los datos originales respetan los límites de conteos, para $T_{\min}$ grande. Entonces $C_j(z)$ obliga a $C_j(z+C T_k^3)$ en los datos reemplazados. Tras la implicación se descarta la restricción sobre índices posteriores. El nuevo ambiente tiene la ley inicial y es independiente de $E_j$ y del fallo de índice $k$, pues se sustituyeron todos los procesos de las cajas, también las componentes comunes y privadas cuando corresponde. La determinación de las alturas desde relojes bilaterales se usa aquí en la versión de [A] y [objetivo.md](objetivo.md) §64.1. La contribución del índice cero a la suma es por tanto $\le2\delta A(1+z+C T_0^3)^d$ y para $k>0$ es $\le2\min(\delta,C_b T_k^{-b})A(1+z+C T_k^3)^d$. Sumando con $b>6d$ se obtiene (CajaCoincidencia).


### 2.2. Consecuencias para un sitio o un tramo

En una marginal ordinaria, sea $\eta_x(v)$ el gradiente en cualquier punto determinista $(x,v)$, que puede depender de $j$. Para $w\ge1$,
$$
       \sum_j\mathbb P_t(C_j(z),\,|\eta_x(v)|>w)
          \le C_K A(1+z)^d e^{-c w}.
 \tag{GradienteCoincidencia}
$$
Basta aplicar (CajaCoincidencia) en los testigos de gradientes a umbral $w$ del apartado anterior y sumar. En particular se permiten sensores que no se hallen en la propia celda de la observación.

Escribimos $c_l=v'(l)$. Para un entero grande $T$ fijado y un entero $b=b(j)$ cualquiera, en todos los óptimos ordinarios hacia la fila cero a tiempos $y\in[b,b+1)$ se tiene
$$
       |x+c_l u|\le D T^\alpha
                \qquad\text{en el instante } b-u,\quad 0\le u\le T ,
 \tag{TuboCelda}
$$
salvo un evento $E_j$ que satisface para cada $q$ fijo
$$
            \sum_j\mathbb P_t(C_j(z),E_j)
                    \le C_q A(1+z)^d T^{-q}.
 \tag{FalloCoincidencia}
$$
Se usan caminos óptimos desde cualquier corte anterior a $b-T$, con entrada de equilibrio. Se consideran los dos lados de las marcas si es necesario.

En efecto en el corte $b$ todos esos caminos están en $[-T^\alpha,0]$ salvo una excepción del cono de Poisson de duración uno, de costo admisible por (CajaCoincidencia). Para los sitios enteros de ese intervalo se usa la cobertura de la excepción del tubo de [premio espacial](premio_espacial.md) §§2.1–2.2 en duración $T$, con la misma $\alpha>\xi$. Recordamos por qué admite (CajaCoincidencia).

* Las pruebas en la losa, de cono y máximos de rectas a pendientes $l+O(T^{\alpha-1})$, tienen fallo total $\le C(1+T)^C\exp(-c T^{1-\chi(1-\alpha)})$, donde $\chi=2p_0/(p_0-1)$ y $1-\chi(1-\alpha)>0$. Se localizan en una caja de tamaño $C T$ declarando también fallo al exceder el cono de longitud $4T$ desde cada extremo usado, con costo exponencial. Son una cantidad polinómica de extremos. La posición en todo tiempo se obtiene desde los cortes enteros por monotonía.
* Para el perfil anterior se usa (TestigoPremio) con $a=T^{\alpha-1}$. Para cada par a distancia $n'\le4T$, la escala inicial $s_*=C_0\max(T,n'/a)$ es polinómica en $T$. El nivel $k\ge0$ tiene costo $\le C(1+L_0^k s_*)^2\exp(-c s_* a^\chi 2^k)$. Como para un gradiente, las pruebas con rectas se localizan declarando fallo si un cono supera cuatro veces el horizonte mayor, en caja de tamaño $C L_0^{k+1}s_*$. Si el horizonte terminal de la comparación entre rectas es variable se usa el cono desde el extremo más reciente en la duración mayor. En (CajaCoincidencia) los costos polinómicos por desplazamientos, tamaños y uniones se absorben, pues $s_* a^\chi\ge c T^{1-\chi(1-\alpha)}$.

Por tanto todas las pruebas se cobran a la escala de (FalloCoincidencia), sin multiplicar por el número de celdas de la búsqueda. La comparación de desplazamientos que da el tubo en §2.2 de esa nota se aplica a la entrada del corte $b-T$. Se ajusta la constante $D$ por los posibles sitios en el corte $b$.

## 3. Elevar dos candidatos en la misma celda

Introducimos la seminorma
$$
 \|Y\|_{\diamond}^2
   =\sum_{j=0}^{n-1}\mathbb E_t
         \left(\mathbb E_t[Y_j^1\mid\mathcal C]\right)^2
   =\sum_j\mathbb E_t[Y_j^1Y_j^2],
$$
donde $\mathcal C$ contiene $G$ y la parte común de los dos relojes, y $Y_j^a$ es la misma función de los datos de una réplica y del servicio, evaluada en la réplica $a$. El cuadrado de la predicción justifica la desigualdad triangular. Así para las indicadoras de $C_j^a(z)$ la norma es a lo sumo $\sqrt A(1+z)^{d/2}$, y para las de $J_a=j$ vale $\sqrt{F(t)}$. Al recorrer $j$ trasladado por un entero fijo fuera de $[0,n)$ usaremos valor cero. El costo de una lista trasladada con ese recorte nunca aumenta. Las estimaciones de §2 para las dos réplicas dan también cotas de las normas de indicadoras con fallos, bastando exigir el fallo en una de ellas.

Tomemos $T$ entero par, el menor que satisface $T\ge T_*(1+z)^\kappa$. Para cada $j$ hacemos una intervención en la banda
$$
  D_j=\{(x,j-u): T/2<u<T,\ |x+c_l u|\le D T^\alpha\}.
$$
Elegimos $T_*$ grande. Todas esas filas son estrictamente negativas. Añadimos en la banda puntos de intensidad $\lambda=16(1+z)/T$, independientes de los relojes ordinarios, en una prueba por índice. La ley aumentada tiene densidad en una marginal
$$
       Z_j=\exp(-\lambda |D_j|)(1+\lambda)^{\mathcal N(D_j)}
$$
siendo $\mathcal N$ la cuenta de relojes de esa marginal. Como la intervención no afecta la parte común, es también la densidad condicional dada $\mathcal C$.
Se cumple
$$
       \mathbb E_t Z_j^q\le C_q,\qquad
       \mathbb P_t(Z_j>2)\le C\exp(-c T^\upsilon)
 \tag{DensidadCoincidencia}
$$
para todo $q$ fijo y algún $\upsilon>0$, pues $|D_j|\asymp T^{1+\alpha}$ y $\lambda^2|D_j|\le C T^{\alpha-1+2/\kappa}$ decrece como potencia. Para la cola basta Chernoff en $\log Z_j\le\lambda(\mathcal N(D_j)-|D_j|)$.

Si hay un candidato a déficit $z$ en $[j,j+1)$ y vale (TuboCelda) para $b=j$, elegimos el primer tiempo de máximo en la celda y un óptimo hasta él desde el inicio de la banda. A lo largo de su trayectoria se añaden marcas cobrables de media $\lambda T/2=8(1+z)$, con ley Poisson condicional en la configuración original. Con probabilidad al menos $1/2$ el premio sube en más de $z$. Para esta comparación se ancla la trayectoria de altura en un instante anterior a la banda y a todos los tiempos de la búsqueda. Restar el valor en cero en cada realización no altera la posición del máximo ni los déficits. Todos los óptimos hacia el nuevo máximo deben entonces tocar la banda, pues un camino con cobros sólo originales no podría superar el máximo original. Si el nuevo tiempo ganador fuese anterior a la banda tampoco podría superarlo. Para elegir un camino en la nueva realización basta tomar siempre un óptimo de los propios datos aumentados, sin distinguir qué marcas se agregaron.

Denotemos por $H_j$ en la realización ordinaria el evento de que el camino óptimo elegido hacia el primer tiempo de máximo global toque $D_j$. Se puede remontar el árbol ordinario desde el ganador con un desempate fijo en cada marca. La comparación anterior da, tomando expectativas condicionales en cada índice y luego normas,
$$
 \tfrac12\|\mathbf1_{C_j^a(z)}\|_\diamond
     \le C_q\sqrt A(1+z)^{d/2}T^{-q}
                 +\|Z_j\mathbf1_{H_j}\|_\diamond .
 \tag{ElevarCoincidencia}
$$

## 4. Costo después de la intervención

Separamos el último término de (ElevarCoincidencia) según la celda ganadora $k=j+h$ y aplicamos la desigualdad triangular en $h\in\mathbb Z$. Para $|h|\le 4T$ y $Z_j\le2$ se paga a lo sumo $2\sqrt{F(t)}$ por cada $h$. Para la parte $Z_j>2$ se tiene
$$
          \| Z_j\mathbf1_{\{Z_j>2,J_a=k\}}\|_\diamond
                           \le C_q \sqrt A\,T^{-q}
$$
para todo $q$ fijo. En efecto la norma de la indicadora de $Z_j>x$, $J_a=k$ es a lo sumo
$$
        C\sqrt A(1+T)^{3d/2}
             \min(C\exp(-c T^\upsilon), C_m x^{-m})^{1/4},
                \qquad x\ge2 .
$$
Usamos (CajaCoincidencia) en el índice $k$, con el evento de la primera réplica de la banda $j=k-h$ y $z=0$, pues $J_a=k$ implica $C_k^a(0)$. La cota viene de (DensidadCoincidencia). Se integra desde dos en la desigualdad triangular, añadiendo el término de borde y tomando $m>8$.

Si $h<-4T$ el ganador es anterior a la banda. Si $h>4T$, el camino hacia un ganador en $k$ no puede tocar la banda salvo una excepción de (TuboCelda) hacia esa celda para duración $T'=h+T$. En efecto en $j-u$ la distancia entre los centros de las dos bandas sería $c_l h$, mayor que $D(T')^\alpha+D T^\alpha$ por elección de $T_*$ uniforme. Por (FalloCoincidencia), en este rango la norma del indicador de $J_a=k,H_j$ es a lo sumo $C_q\sqrt A\,h^{-q}$ para todo $q$ fijo.
Para incluir la densidad basta tomar el mínimo de esa cota y $C_m\sqrt A(1+T)^{3d/2}x^{-m/4}$ en el nivel $Z_j>x\ge2$, e integrar. Usando la media geométrica y aumentando el primer exponente se conserva $C_q\sqrt A\,h^{-q}$. La suma de los costos para $|h|>4T$ es así menor que cualquier potencia inversa de $T$ por $\sqrt A$.

Concluimos de (ElevarCoincidencia)
$$
   \frac{\|\mathbf1_{C_j^a(z)}\|_\diamond}{(1+z)^{d/2}}
                \le C T_*\sqrt{F(t)}+C_q \sqrt A\,T_*^{-q},
$$
pues $d/2>\kappa$. Fijando $q=1$ y luego $T_*$ suficientemente grande antes de tomar el supremo en $z$, se absorbe el último término. Esto prueba (CandidatosCoincidentes). En particular (CajaCoincidencia), (GradienteCoincidencia) y (FalloCoincidencia) valen ahora con $C_K F(t)$ en lugar de $A$.


## 5. Retirar todo reloj común

### 5.1. Una marca que cambia un ganador

Sea $y=j+\theta$ con $0<\theta<1$. En una réplica añadimos una marca en la fila cero a tiempo $y$. Usamos $\Delta_y$ para la diferencia de un funcional y $X^+$ para la corriente modificada. Para $K_y=1+\eta_0(y)^+$, en los datos ordinarios, la ganancia $X^+(v)-X(v)$ empieza en $K_y$ a tiempo $y$, es no creciente desde entonces y no puede reactivarse una vez nula. La entrada desde la fila anterior es la misma en ambas realizaciones. Si a tiempo $v\ge y$ la ganancia sigue estrictamente positiva, la rama mejorada ha permanecido en la fila cero. Así
$$
              X^+(v)=X(y)+K_y+\mathcal P((y,v]).
$$
Esto vale también si $v\ge n$ prolongando el reloj por la ley ordinaria. Para cada entero $m$ grande sea $E_j(m)$ la unión de los tres eventos
$$
   K_y>m,\qquad \mathcal P((y,y+m])>2m,\qquad
                         X^+(y+m)>X(y+m).
$$
Entonces para todo $q$ fijo y uniformemente en $\theta$,
$$
       \sum_j\mathbb P_t(C_j(z),E_j(m))
              \le C_q F(t)(1+z)^d m^{-q}.
 \tag{DuracionCoincidencia}
$$

Los dos primeros eventos se pagan por (GradienteCoincidencia) y (CajaCoincidencia). Para el último, fijamos $\delta>0$ tal que $1+4\delta<v(l)$ uniformemente en la ampliación. Se pueden excluir igualmente $K_y>\delta m$ y el conteo mayor que $(1+\delta)m$. Entonces la ganancia persistente exige $X(y+m)-X(y)\le (1+2\delta)m$. Para excluirla tomamos $k=\lfloor c_l m\rfloor$. Desde el sitio $-k$ en $y$ hasta cero en $y+m$ se alcanza un premio al menos
$$
                    m v(l)-l k-\delta m/2
$$
salvo probabilidad menor que toda potencia inversa de $m$ por [F] (Pu) a la potencia previa, con la falta de acceso cobrada por el cono, pues $\sup c_l<1$. La prueba de este premio usa una caja de dimensión $O(m)$ y se paga por (CajaCoincidencia). Además $h_{-k}(y)-h_0(y)\ge l k-\delta m/2$ salvo fallos cubiertos por los mismos testigos de (TestigoPremio) que en §2.2, ahora con $T=m$. El error $C(m^{2\alpha-1}+m^{\alpha-1}k)$ es $o(m)$. Así el crecimiento ordinario es al menos $(v(l)-\delta)m$, contradicción. Esto prueba (DuracionCoincidencia).

Si $\Delta_y Q>0$ o cambia el índice $J$ del ganador tras la inserción, hay un ganador posterior en la realización modificada en algún $v\in[y,n)$ con ganancia estricta en $X(v)$. Para la segunda afirmación, si el valor máximo no cambia, el primer tiempo elegido sólo puede adelantarse y cualquier nuevo primer ganador debe haber mejorado estrictamente. Por monotonía del servicio,
$$
       Q\le X^+(v)-G(v)\le X(y)-G(y)+K_y+\mathcal P((y,v]).
$$
Por tanto fuera de $E_j(m)$ se cumple $C_j^a(3m)$ en la realización **anterior** y $0\le\Delta_y Q\le m$.

Hacemos la misma inserción simultánea en las dos réplicas y ponemos $D_j^a$ para el evento de que $\Delta_y Q^a>0$ o cambie $J_a$. Se obtiene
$$
 \boxed{\displaystyle
   \sum_j\mathbb E_t\left[
      \mathbf1_{D_j^1\cap D_j^2}
                         (1+\Delta_y Q^1\Delta_y Q^2)\right]
                          \le C_K F(t) .}
 \tag{InsertarCoincidencia}
$$
En efecto escogemos el primer $m$ de $m_0,2m_0,4m_0,\ldots$ sin excepción en ninguna de las dos. Existe casi seguramente por el control marginal de los fallos. En el primer nivel basta (CandidatosCoincidentes) a $3m_0$ con peso $1+m_0^2$. En cada nivel posterior se exige $C_j(3m)$ y un fallo de alguna réplica a $m/2$. Aplicamos (DuracionCoincidencia) con $q>d+2$ y sumamos los costos ponderados por $1+m^2$. No hemos tenido que desinsertar la marca en el reloj común, cuya tasa puede ser nula.

### 5.2. Derivar en la tasa compartida

Para una función $f$ en una réplica, con las mismas convenciones de información compartida,
$$
 \frac{d}{dt}\mathbb E_t[f^1 f^2]
        =\int_0^n\mathbb E_t[\Delta_y f^1\,\Delta_y f^2]\,dy .
 \tag{DerivarCoincidencia}
$$
Usaremos las indicadoras $f=\mathbf1_{\{J=k\}}$ y el valor $f=Q$. Para funciones acotadas se deriva la serie de Poisson en los tres relojes de la fila, uno común y dos privados. La suma del cambio por inserción común menos los cambios por las dos privadas da el producto de diferencias. Las series convergen con sus derivadas uniformemente en $t$ a $n$ fijo por el volumen finito, con derivadas laterales en los extremos. Para el máximo se trunca en valor y se pasa al límite en la identidad integrada. Se usa $0\le\Delta_y Q\le K_y$ y segunda norma acotada de $K_y$ en las dos marginales, así como segunda norma finita del máximo a $n$ fijo.

Al sumar en las indicadoras, el producto de las diferencias se anula si una de las dos elecciones no cambia y la suma de los productos está acotada por dos en módulo. Por (InsertarCoincidencia), integrando en $\theta\in(0,1)$,
$$
         |F'(t)|\le C_K F(t),\qquad
         F(t)\le e^{C_K}F(0) \quad(0\le t\le1).
$$
Al aplicar ahora (DerivarCoincidencia) al valor, la diferencia entre los extremos $t=1$ y $t=0$ es
$$
  \begin{aligned}
   \mathbb E\operatorname{Var}(\mathbb E[Q^1\mid G,\mathcal P]\mid G)
       &=\int_0^1\!\!\int_0^n
                      \mathbb E_t[\Delta_y Q^1\,\Delta_y Q^2]\,dy\,dt \\
       &\le C_K\int_0^1 F(t)\,dt\le C'_K F(0)
  \end{aligned}
$$
por (InsertarCoincidencia). Ésta es la cota superior del teorema, por ahora en horizonte finito.


## 6. El primer grado de Poisson basta

Usamos el servicio aleatorio del teorema. A $t=0$ escribimos
$$
            D(y,G)=\mathbb E[\Delta_y Q^1\mid G]\ge0 .
$$
Por proyección en las integrales de primer grado del reloj propio, condicionalmente en $G$,
$$
       \mathbb E\int_0^n D(y,G)^2\,dy
               \le\mathbb E\operatorname{Var}(\mathbb E[Q^1\mid G,\mathcal P]\mid G).
$$
En efecto al probar contra una integral de integrando sencillo determinista dado $G$, la fórmula de Mecke da el producto escalar con $D(\cdot,G)$. Se usa la isometría del Poisson compensado. La función $D$ es acotada por $\mathbb E K_y=v(l)$, pues $G$ es independiente de la corriente.

Llamemos $U_a$ al primer tiempo de máximo en la réplica $a$. Es cero o una marca del reloj propio, ya que el servicio es no decreciente y los saltos son localmente finitos. Si $J_a=j$, consideramos favorable que durante el intervalo de longitud $\delta$ posterior a $U_a$ aún estemos en esa celda y que no haya marca de servicio, donde $0<\delta<1/4$. En un resultado favorable, insertar una marca en cualquier punto interior de ese intervalo aumenta el máximo al menos en uno, salvo en las épocas de marca. En efecto al momento de la inserción se conservaba el valor máximo, y se sube la altura al menos en uno.

La falta de esa condición, cuando $J_a=j$, requiere alguno de estos sucesos en la celda,
* una marca del reloj propio en los últimos $\delta$ de tiempo,
* una marca de servicio en los primeros $\delta$ si $j=0$,
* dos marcas, una del reloj propio y otra del servicio, separadas a lo sumo $\delta$.

Aquí para el servicio basta usar el reloj físico de su fila cero leído al revés. Los dos relojes son independientes, de tasa uno, luego la unión tiene probabilidad a lo sumo $4\delta$. Sólo mira dos cajas de tamaño acotado en las dos coordenadas temporales. 
Por (CajaCoincidencia) con $z=0$ y (CandidatosCoincidentes), la parte de $F(0)$ donde una de las dos réplicas no es favorable se acota por $C\sqrt\delta\,F(0)$. Fijamos $\delta$ suficientemente pequeño para que el factor sea a lo sumo $1/2$.

Sea $\pi_j(G)$ la probabilidad condicional de $J_1=j$ con la condición favorable. Por independencia de las pruebas dado $G$ y la estimación anterior,
$$
    \mathbb E\sum_j\pi_j(G)^2\ge\tfrac12 F(0),\qquad
    \int_j^{j+1}D(y,G)\,dy\ge\delta\,\pi_j(G).
$$
Dado el tiempo elegido en una réplica, para la condición favorable sólo se necesita consultar la trayectoria del servicio, pues sus marcas en esa fila elevan la altura directa en al menos uno y no hay otros saltos de esa altura. Se usa aquí la fila física, que en un olvido hasta cero permanece en el dominio. Cauchy–Schwarz en cada celda da
$$
        \mathbb E\int_0^n D(y,G)^2\,dy
                            \ge\delta^2 F(0)/2 .
$$
Queda la cota inferior.

Finalmente al crecer el horizonte, los valores truncados convergen en segunda norma a los completos por los momentos a separación fija y la monotonía. Los índices de los primeros máximos coinciden eventualmente con los completos casi seguramente. La proyección sobre el reloj propio se puede tomar sobre el reloj positivo entero también para cada truncamiento, pues su parte posterior es independiente. Así se obtiene (CoincidirCorrientes). El mismo paso, por contracción de la proyección sobre integrales de primer grado, permite reemplazar la varianza central por el costo del primer grado a horizonte infinito, conservando las dos desigualdades a constantes locales uniformes.

**Escala abierta.** Se necesita $\mathbb E\sum_{j\ge0}\mathbb P(J_1=j\mid G)^2\le C_K\epsilon$. La cota relativa de candidatos de §§2–4 no estima ese valor. La interpolación elimina el reloj común de la búsqueda y los costos de los testigos, conservando exactamente la pendiente y la longitud de las celdas.

