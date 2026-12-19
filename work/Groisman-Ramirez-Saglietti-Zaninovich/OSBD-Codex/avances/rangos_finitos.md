# Error de ordenamiento a nivel finito en el anillo

**Resultado sin (CU).** El orden y la probabilidad de un cruce de dos rangos de [objetivo.md](objetivo.md) §52 se pueden usar antes de enviar el nivel a infinito. La aproximación tendrá costo polinómico en el período, uniformemente en la pendiente sobre compactos. En particular se pueden aproximar las velocidades con error $o(1/P)$ usando un solo nivel determinista de altura polinómica en $P$. Esto no prueba la cota entre períodos distintos.

## 1. Pérdidas ligadas al rango

En el equilibrio de aquella sección sea $P\ge2$ el período, $r$ la pendiente, $R_i$ el rango y $Q_{k,i}$ la pérdida del nivel $k\ge1$ en el sitio $i$. Las marcas en las aristas orientadas $(i-1,i)$ son independientes de tasa uno y actúan simultáneamente en los rangos, el perfil directo y las líneas. Escribimos
$$
 x_a=\text{sitio del rango }a,\qquad
 Z_a=Q_{k,x_a},\qquad S_p=\sum_{a=1}^p Z_a,\qquad
 \chi_{ab}=\mathbf1_{\{x_b=x_a+1\bmod P\}}\quad(a<b).
$$
El nivel $k$ se omite de $Z,S$. El par sigue las etiquetas **después** de cada marca. La ley usada es ordinaria, estacionaria en tiempo e invariante por traslación cíclica.
Los momentos a $k,P$ fijos existen por (AperN) de [multilíneas](multilineas.md) §5. En lo que sigue $C$ puede variar con el compacto de pendientes. Usamos que $1\le v_P(r)\le v(r)$ por (Clon), de modo que $B_p$ de (CorteRango) es no negativo y a lo sumo $Cp$.

Denotamos por $\nabla_i$ el incremento bajo la marca en $i$, y por $\mathcal V(F)=\mathbb E\sum_{i\bmod P}|\nabla_i F|$ la variación media por unidad de tiempo. Entonces
$$
 \boxed{\displaystyle
 \mathcal V(S_p)\le2B_p,\qquad \mathcal V(Z_a)\le C a,\qquad
 \mathbb E[\chi_{ab}(Z_a-Z_b)^+]\le B_a .}
 \tag{VariacionRangos}
$$
En efecto para el umbral $p$ de (CorteRango), el par de bits vale $00,01,10,11$ según la pertenencia a las primeras $p$ etiquetas. En los cuatro casos (LinN) da respectivamente
$$
 \nabla_i S_p= 0,\quad
 C_{1,i}-C_{k,i},\quad
 \eta_i^- - q_{k,i},\quad C_{1,i}-\lambda_{k,i},
   \qquad \eta_i^-=\max(0,-\eta_i).
$$
En particular para $10$ sale $Q_{k,i-1}$ y entra
$$
 Q_{k,i}+C_{1,i}-C_{k,i}
           =Q_{k,i-1}+\eta_i^- -q_{k,i}.
$$
Por (CorteRango) la suma en media de las partes negativas está acotada por $B_p$, también para $p=P$ por (FlujoN). Se usa estacionariedad para las positivas. Restando dos umbrales se obtiene la segunda cota. En $\{R_{i-1}=a,R_i=b\}$ con $a<b$, se tiene
$$
  q_{k,i}= C_{k,i}-\eta_i+Z_a-Z_b\ \ge\ Z_a-Z_b
$$
pues $C_{k,i}\ge C_{1,i}=\eta_i^+$. Sumando sobre las aristas y aplicando el costo del umbral $a$ se concluye.

## 2. Una ecuación de Poisson para el cruce

Sea $\mathcal L_R$ el generador de los rangos, suma de los cambios por arista. Para $a<b$ se tiene
$$
 \boxed{\displaystyle
 \mathcal L_R g_{ab}=\chi_{ab}-\alpha_{ab},\qquad
       \alpha_{ab}=\frac{2(b-a)}{P(P-1)},\qquad
       \|g_{ab}\|_\infty\le C b .}
 \tag{CorregirCruce}
$$
Aquí el cruce se busca en **todo** el anillo. El precio procede de los correctores de la corriente de las proyecciones binarias.

Para el umbral $p$ sea $j_p$ el número de pares $10$ en el anillo. La proyección es TASEP de $p$ partículas, que de cada par $10$ pasa a $01$ a tasa uno. La media uniforme de $j_p$ es $\bar j_p=p(P-p)/(P-1)$. Hay una función $u_p$ sólo de esa proyección, nula para $p=0,P$, tal que
$$
           \mathcal L_R u_p = j_p-\bar j_p,\qquad
           \|u_p\|_\infty\le 2P\min(p,P-p).
$$
Para probarlo, acoplamos la proyección desde un estado fijo con otra desde el uniforme, usando las mismas marcas. Codificamos cada configuración binaria mediante alturas $b_i$ con $b_0(0)=0$, $b_{i-1}-b_i$ igual al bit de $i$ y periodicidad $b_{i+P}=b_i-p$. Una marca en la arista $(i,i+1)$ reemplaza $b_i$ por
$$
                  \min(b_{i-1},1+b_{i+1})
$$
y lo mismo en sus copias. Este valor es el anterior más la indicadora del salto.

Inicialmente la diferencia en cualquier coordenada está acotada en módulo por $\min(p,P-p)$, usando los conteos de partículas y también los de vacantes en cada prefijo. El orden y la invariancia por adición de constantes preservan esta cota para todo tiempo. La diferencia entre los dos conteos totales de saltos hasta $T$ tiene por tanto módulo $\le2P\min(p,P-p)$, sumando las diferencias de incrementos en un período. Compensando, la misma cota vale para el módulo de
$$
     u_{p,T}=-\int_0^T \big(\mathbb E_R j_p(R(t))-\bar j_p\big)\,dt
$$
como función del estado inicial $R$. Aplicar $\mathcal L_R$ da $j_p-\mathbb E_R j_p(R(T))$. Al hacer $T\to\infty$ el último término tiende a $\bar j_p$ por irreducibilidad de la proyección binaria finita en tiempo continuo. Basta un límite subsecuencial de $u_{p,T}$ por compacidad en el espacio finito.

La velocidad instantánea del rango $a$, contando avances con signo, es $d_a=j_a-j_{a-1}$. La velocidad corregida es $\bar d_a=(P+1-2a)/(P-1)$. Así, para $h_a=u_a-u_{a-1}$,
$$
          \mathcal L_R h_a=d_a-\bar d_a,\qquad
          \|h_a\|_\infty\le 4Pa.
$$
Sea $l_{ab}$ el representante de $x_a-x_b$ en $\{1,\ldots,P-1\}$. Sólo al cruzarse ese par se resta $P$ al incremento relativo, incluso a $P=2$. Por tanto
$$
      \mathcal L_R l_{ab}=d_a-d_b-P\chi_{ab}.
$$
La función $g_{ab}=(h_a-h_b-l_{ab})/P$ satisface (CorregirCruce).

## 3. Desacoplar con un error de variación media

Para cualquier función integrable $F$ del estado conjunto con $\mathcal V(F)<\infty$,
$$
 \left|\mathbb E[F(\chi_{ab}-\alpha_{ab})]\right|
                         \le C b\,\mathcal V(F).
 \tag{PruebaCruce}
$$
Basta compensar $F g_{ab}$. Al expandir su incremento, el cambio de $F$ se multiplica por el valor de $g_{ab}$ **posterior** y el cambio de $g_{ab}$ por el valor de $F$ anterior. La primera parte cuesta $\|g_{ab}\|_\infty\mathcal V(F)$ y la segunda da la izquierda antes de tomar el módulo.

Por ejemplo, para $\Psi$ de constante de Lipschitz a lo sumo uno en la norma suma de $\mathbb R^P$, y cualquier arista fija $(i-1,i)$,
$$
 \left|\mathbb E\left[\Psi(Z/k)
  \left(\mathbf1_{\{R_{i-1}=a,R_i=b\}}-
              \frac{2(b-a)}{P^2(P-1)}\right)\right]\right|
                   \le \frac{C bP}{k}.
 \tag{PruebaFija}
$$
En efecto por invariancia cíclica se puede promediar sobre las $P$ aristas, y $\mathcal V(\Psi(Z/k))\le C P^2/k$ por (VariacionRangos). Lo mismo vale al reemplazar $Z$ por sus estadísticos de orden, pues ordenar es contractivo para la norma suma por la desigualdad de reordenamiento de distancias en la recta. La prueba no da un control de la probabilidad condicional puntual a nivel finito.

Aplicando (PruebaCruce) a $(Z_a-Z_b)^+$ de variación $\le C b$ y usando (VariacionRangos),
$$
 \boxed{\displaystyle
        \mathbb E (Z_a-Z_b)^+
           \le \frac{C P(P-1)b^2}{b-a}\qquad(a<b).}
 \tag{OrdenNivel}
$$
En particular para los estadísticos de orden creciente $Z_{(j)}$ de los $P$ valores,
$$
       \mathbb E\max_a |Z_a-Z_{(a)}|
                       \le C P^5 \log(eP).
$$
En efecto la distancia máxima está acotada por la máxima magnitud de una inversión. Para $Z_a>Z_{(a)}$ debe haber un $b>a$ con $Z_b\le Z_{(a)}$, y para el signo opuesto se usa el índice menor correspondiente. Sumamos (OrdenNivel).

## 4. Espaciamientos a un solo nivel

Escribimos
$$
                  \widetilde s_j(k)=\frac{\mathbb E(Z_{j+1}-Z_j)}k,
$$
sin ordenar de nuevo y admitiendo por ahora signos negativos. Para $p=1,\ldots,P$, con el par binario $11$ de ese umbral en una arista fija,
$$
 \left| \frac Pk\mathbb E[C_{k,i}\mathbf1_{11}]
       -\frac{p}{P(P-1)}
            \sum_{j<p} j(p-j)\widetilde s_j(k)\right|
                      \le \frac{C(P+p^4)}k.
 \tag{EspaciosNivel}
$$
El primer término es exactamente el de la telescopía de las $\lambda$ en (EspaciosPorCorte), antes de pasar al límite. Así también se obtiene la fórmula con el mismo error al usar en los demás términos de esa identidad los promedios hasta $k$ en vez de los límites.

En efecto, al sumar $C_{k,i}$ sobre los pares $11$, las contribuciones de las aristas en descenso de rangos tienen esperanza total $\le \sum_{a<p}B_a\le Cp^2$. Cada una queda incluida en $01$ para el umbral del rango de la derecha. Para el ascenso $a<b\le p$ se sustituye $C_{k,i}$ por $Z_b-Z_a$, a costo absoluto $\le q_{k,i}+|\eta_i|$. Como cada $q$ aparece para el umbral $a$ en $10$, el costo total medio es $\le C(p^2+P)$ usando $\mathbb E|\eta_i|=2(v_P(r)-1)-r$. Queda así antes de dividir por $k$ la expresión
$$
         \sum_{a<b\le p} \mathbb E[\chi_{ab}(Z_b-Z_a)] .
$$
Sustituir cada $\chi_{ab}$ por $\alpha_{ab}$ cuesta en total $\le C\sum_{a<b\le p} b^2\le Cp^4$, por (PruebaCruce) y (VariacionRangos). Usamos $\sum_{a\le j<b\le p}2(b-a)=pj(p-j)$ y queda (EspaciosNivel).

La fórmula admite espaciamientos no negativos de los primeros $p$ valores ligados a los rangos. Denotemos sus estadísticos de orden por $Z^p_{(j)}$ y los espaciamientos análogos por $s_j^p(k)$. Se tiene
$$
 \left| \frac Pk\mathbb E[C_{k,i}\mathbf1_{11}]
       -\frac{p}{P(P-1)}
            \sum_{j<p}j(p-j)s_j^p(k)\right|
                   \le\frac{C(P+p^4\log(ep))}k.
 \tag{OrdenarNivel}
$$

Para probarlo, en una lista cualquiera $z$ de $p$ valores,
$$
 \sum_{a<b\le p} 2(b-a)(z_b-z_a)
        = 2p\sum_{a\le p}(a-(p+1)/2)z_a .
$$
La suma de la derecha aumenta al ordenar de menor a mayor en exactamente $2p\sum_{a<b\le p}(z_a-z_b)^+$, como se comprueba por intercambios adyacentes de pares invertidos. Así antes de dividir por $k$ el costo adicional es
$$
 \frac{2p}{P(P-1)}
      \sum_{a<b\le p}\mathbb E (Z_a-Z_b)^+
        \le C p^4\log(ep)
$$
por (OrdenNivel).

Para $p=P$, por (FlujoN) y (OrdenarNivel),
$$
 \boxed{\displaystyle
  \left|v_P(r)-1-
       \sum_{j<P}\frac{j(P-j)}{P(P-1)}s_j^P(k)\right|
                \le \frac{CP^3\log(eP)}k .}
 \tag{VelocidadNivel}
$$
En particular tomando $k=\lceil P^{4+\epsilon}\rceil$ para cualquier $\epsilon>0$ fijo, el error es $o(1/P)$ sin (CU). Este uso de un nivel finito sigue requiriendo la ley estacionaria de las pérdidas. No hay una cota aquí para sustituirlas por una construcción desde un horizonte finito.


## 5. Una losa que sincroniza a período arbitrario

Usamos el núcleo $K_t^r(x,y)$ de [sincronización](sincronizacion.md) §1, máximo entre los residuos $x,y$ del premio más $r$ veces el desplazamiento levantado, y $W_t=\max_{x,y} K_t^r(x,y)$. La pendiente es fija en cada experimento. Los siguientes resultados son uniformes en cada compacto de pendientes, sin (CU), y se da una mejora con una potencia disponible bajo (CU). En la versión básica tomamos $B=P$. En la versión mejorada, suponiendo (CU) y la cota de presión de potencia $p_*\in(2,3]$ en un abierto con el margen usual, tomamos $B=P^{2/(p_*+1)}$.

Hay constantes $C>0,\pi>0$ tales que en una losa de duración $S\le C P B^2$, con probabilidad al menos $\pi$, se cumple lo siguiente.

1. El núcleo es finito y de rango uno en máximo y suma, $K_S^r(x,y)=a_x+b_y$.
2. Se pueden asignar a las marcas del anillo en la losa pesos $w_e\ge0$ de suma $B$ tales que para **todo** camino $\gamma$ de residuos extremos $x,y$,
$$
    \sum_{e\ \text{no cobrada por }\gamma} w_e
       \le K_S^r(x,y)-G(\gamma)-r\,n(\gamma).
 \tag{PesoBloque}
$$
$G$ cuenta los cobros y $n$ los avances. Usar una copia de $e$ en el levantamiento cuenta como cobrar $e$. Esto no implica que dos caminos disjuntos en las filas levantadas tengan listas de cobros disjuntas en el anillo.

### 5.1. Preparación y salida

Basta disponer de bordes de duración $s\le C P B^2$ tales que, para algún $b_*$ determinista, con probabilidad al menos $7/8$,
$$
          |K_s^r(x,y)-b_*|\le C_0 B
                        \qquad\text{para todos }x,y,
 \tag{BordesNivel}
$$
con $C_0$ fijo según el compacto y las hipótesis.

En la versión básica $b_*=0$ y $s=D P$. Desde cada origen se avanza en la primera marca de la siguiente fila hasta dar una vuelta. Las esperas sucesivas son independientes exponenciales de tasa uno por la propiedad de Markov fuerte. Se alcanzan por tanto todos los destinos con a lo sumo $P$ avances salvo excepción de probabilidad $\le P\,2^P e^{-DP/2}$. Se permite esperar en el destino. Para la otra dirección, si $M_t$ es el máximo número de cobros en una trayectoria durante $t$, entonces
$$
              \mathbb P(M_t\ge m)\le P e^{6t}2^{-m}.
 \tag{PalabraNivel}
$$
En efecto desde cada origen, siguiendo una palabra de decisiones, se consulta en cada paso el próximo reloj en la fila actual o en la siguiente. Aun si al ver la marca se decide omitirla se consume una consulta. El tiempo de $m$ consultas tiene ley gamma de tasa dos, por Markov fuerte incluso al volver a un residuo. Para una palabra de longitud $m$ se aplica Markov exponencial de parámetro $-6$, y hay a lo sumo $2^m$ palabras de avance o permanencia. Se suman los orígenes. Al tomar $D$ y luego $C_0$ grandes se obtiene (BordesNivel), ya que el premio corregido de cualquier trayectoria es a lo sumo $(1+|r|)M_s$ y el candidato construido da al menos $-|r|P$.

En la versión mejorada se usa el argumento de (BordesSinc) de [sincronización](sincronizacion.md) §2 a la potencia disponible, sin récord. Con $\xi=(p_*+1)/(2p_*)$, tomamos $t=(P/K_1)^{1/\xi}$, $s=2t$, $b_*=2t v(r)$, con $K_1$ de (SimN) de [multilíneas](multilineas.md) §12.2 y $P$ suficientemente grande. El exceso del máximo libre en duración $s$ tiene primera norma $O(B)$ por (Clon) para su excedencia y (VenN) cubriendo el período con $O_{K_1}(1)$ ventanas de radio $s^\xi$.

Para el defecto se conecta en las dos mitades a través de un sitio fijo intermedio, en cada mitad con los extremos variables en una ventana de radio $P+2$ a desplazamiento $tv'(r)$ del fijo. En el árbol de (SimN) se emplean puentes **directos** en los dos sentidos de la construcción, colocando la primera arista en la fracción final del tiempo al construir hacia atrás. A duración $u=t2^{-j}$, hasta el último $u\ge t^{1/4}$, los errores de desplazamiento son $O(P2^{-j}+1)=O_{K_1}(u^\xi)$ y $P\ge K_1 u^\xi$. El ajuste de pendiente de §12.1 usa (CU), con costo a lo sumo $C_{K_1}u^{2\xi-1}$. Por (Ban) y su control en momentos, el mayor costo de $O(2^j)$ aristas del nivel, fuera de errores de acceso, tiene norma $q$ a lo sumo $C_{K_1,q}2^{j/q}u^{1/p_*}$ para $q>p_*$. La suma es $O(B)$.
 Los fallos de acceso tienen probabilidad total $o(1)$ usando un orden suficientemente alto. El tramo de cierre cuesta $O(t^{1/4})$ por la cadena que avanza en cada oportunidad, con probabilidad de fallo exponencialmente pequeña en $t^{1/4}$ por extremo. Esto usa que el desplazamiento residual respecto de la característica es $O(Pt^{-3/4}+1)=o(t^{1/4})$ y que $v'(r)$ está separado de cero y uno. Se aplica Markov al defecto simultáneo. Para los $P$ restantes se absorbe la razón $P/B$ en las constantes usando la versión básica.

### 5.2. Control de intervalos para el premio libre

Tomamos $D=(4C_0+2) B$ y un entero $K$ fijo con $K\ge 2(4C_0+3)$, suficientemente grande para que $\exp(-K/8)\le1/64$. En una losa central de duración $T=C_1 P B^2$ añadimos puntos independientes de tasa $\delta=KB/T$ en cada reloj. La ley de la configuración total con la adición tiene distancia de variación total a la original acotada por
$$
   \tfrac12\sqrt{\exp(PT\delta^2)-1}
       =\tfrac12\sqrt{\exp(K^2/C_1)-1}\le 1/64
$$
eligiendo $C_1$ suficientemente grande según $K$. En efecto la densidad en un conteo total $N$ es $e^{-\delta PT}(1+\delta)^N$ y se calcula su segundo momento en la ley original. Usamos la variación total como supremo sobre eventos.

Elegimos un ganador antes de añadir puntos. Dado el ambiente inicial, los puntos nuevos en la trayectoria tienen ley $\operatorname{Pois}(KB)$, porque se ocupa exactamente un residuo a cada tiempo. Se pueden cobrar todos sin cambiar el desplazamiento, y son al menos $D$ salvo excepción de probabilidad $\le e^{-KB/8}$. Con $W=W_T$ se deduce
$$
        \sup_{z\in\mathbb R}\mathbb P(z\le W<z+D)\le1/32 .
$$
Para ello basta comparar las colas originales en $z,z+D$ intercalando la cola con adición en $z+D$.

Elegimos una mediana $m$ de $W$. Así $\mathbb P(W\ge m)\ge1/2$ y $\mathbb P(W\ge m-D)\le 1/2+2/32$ usando también la cota de la masa en $m$. Por (BK) de [D] en la versión de [sincronización](sincronizacion.md) §2, con probabilidad al menos $1/2-(1/2+2/32)^2>0$,
$$
 W\ge m,\quad
 \text{no hay dos listas disjuntas de cobros con premios
 corregidos ambos }\ge W-D .
 \tag{ExcluirListas}
$$
En efecto ya se prohíben dos listas con ambos premios al menos $m-D$. Una lista de marcas con sus decisiones de avance es certificado suficiente, permitiendo omitir cobros de permanencia. La discretización para (BK) usa las $P$ filas independientes en celdas temporales. Casi seguramente el orden completo de las épocas de la losa se conserva al refinar y el número de puntos es finito, lo que permite pasar al límite. No se usan como variables independientes las copias de una misma fila periódica.

### 5.3. Normalización de los pares de extremos

Exigimos (BordesNivel) en dos losas independientes de duración $s$ alrededor de la central, y (ExcluirListas) en ésta. Así $S=T+2s$ y la cota inferior de probabilidad es una constante positiva. Todo camino entre $x,y$ con déficit $\le B$ respecto de $K_S^r(x,y)$ alcanza en el centro $W-(4C_0+1)B$ o más. En efecto se puede prolongar un ganador del centro mediante los dos bordes y usar también la cota superior en ambos. Por tanto dos caminos así, incluso con extremos diferentes, cobran alguna marca central común. Para los óptimos de dos pares de extremos se pueden intercambiar las colas después del encuentro en residuos, conservando la suma de los premios corregidos. Esto prueba una desigualdad entre las diagonales de cada submatriz de orden dos, y por los óptimos de la otra diagonal la igualdad. Dado el acceso entre todos los pares se obtiene $K_S^r(x,y)=a_x+b_y$.

Usamos ahora el argumento de (PreciosSinc) de [sincronización](sincronizacion.md) §10 **con primas** $-a_x,-b_y$ al entrar y salir. En el grafo de los cortes sucesivos de la losa, con fuente y sumidero, el valor máximo total es cero, y el déficit de cada camino es precisamente el de (PesoBloque). Para cada marca central $e$ las dos aristas posibles de cobro se hacen confluir en una arista de capacidad uno que termina en el sitio de la marca tras la actualización. Tienen capacidad dos todas las demás aristas, también las que permiten quedarse sin cobrar. Se ponen como costos los incrementos del máximo desde la fuente menos los pesos de las aristas, no negativos y de suma igual al déficit sobre cada camino completo.

Se envía una unidad de flujo por un óptimo. En la red residual se puede retroceder gratis por sus aristas. Todo recorrido residual de fuente a sumidero tiene costo al menos $B$, pues de lo contrario se retiran ciclos y se aumenta el flujo en una unidad, obteniendo dos caminos de cobros centrales disjuntos con suma de déficits menor que $B$, imposible. Sea $d(v)$ el mínimo costo residual hasta $v$, truncado en $B$, igual a $B$ si no hay acceso. Sobre el óptimo, $d$ es no decreciente y sólo aumenta en las aristas saturadas. Sus incrementos allí son los pesos $w_e$, nulos para las demás marcas. Suman $B$ y a lo largo de cada arista original la subida de $d$ está acotada por su costo más su peso $w_e$ si lo tiene. Al sumar en un camino se obtiene (PesoBloque).

## 6. Estabilización exacta de las pérdidas en un tiempo polinómico

Mantenemos las dos alternativas de $B$ de §5. En particular siempre se puede utilizar $B=P$ sin (CU). Sean $k\ge1$ y $u\ge1$. Se puede tomar un tiempo determinista
$$
                T\le C u\, P^2 B k^2
$$
tal que, salvo probabilidad $\le C e^{-cu}$, se cumple simultáneamente para $1\le l\le k$ y todo $i$ lo siguiente.

- Las pérdidas de (AperN) iniciadas a tiempo $-T'$ con la propia entrada de equilibrio de ese instante son iguales a las estacionarias a tiempo cero, para **todos** los horizontes $T'\ge T$.
- Se obtienen exactamente las mismas pérdidas a tiempo cero iniciando a tiempo $-T$ con la recta determinista de pendiente $r$ y todas las líneas de la misma entrada.

No se requiere torsión entera. Las constantes son uniformes en $P,k,u$ en cada régimen de §5.

### 6.1. Costo de abrir la familia

Para cada entrada se llama $h$ al primer nivel de su evolución y $F_{l,i}$ a la suma de sus $l$ alturas en $i,\ldots,i+l-1$ menos el premio óptimo disjunto con esos destinos. Se mantiene por ahora el horizonte de entrada implícito. Vamos a usar sólo la parte final de duración $L=C_2 uPk$ del horizonte, con $C_2$ grande fijo. Siempre que $T\ge L$, salvo probabilidad $C e^{-cuPk}$,
$$
     0\le F_{l,i}\le C_3 u P k^2 \qquad
                          (l\le k,\ i\bmod P)
 \tag{AbrirNivel}
$$
para las dos entradas del enunciado, uniformemente en $T'\ge T$.

Primero justificamos que la oscilación de $h_j(-L)+rj$ está acotada por $C L$ con esa probabilidad en ambas evoluciones. Se puede alcanzar desde el sitio del máximo corregido de tiempo $-2L$ a todos los residuos a tiempo $-L$ por la cadena de las primeras marcas sucesivas, salvo probabilidad $2^P e^{-L/2}$. Se gastan a lo sumo $P$ avances y el nuevo mínimo corregido es por tanto al menos el máximo anterior menos $|r|P$. El nuevo máximo es a lo sumo el máximo anterior más $(1+|r|)M_L$ en esa losa. Por (PalabraNivel) se obtiene la cota, pidiendo $T\ge2L$ para este argumento. Si $L\le T<2L$, para la evolución desde la recta se usa directamente que el máximo corregido sube a lo sumo $(1+|r|)M_{T-L}$ y el mínimo no baja desde el inicio. Para el equilibrio siempre se puede partir del corte $-2L$.

Usamos la apertura de (AperN) en $[-L,0]$. Para recordar la uniformidad en $P$, desde el destino $i+j$, $0\le j<l$, remontamos $(P-1)(l-1-j)$ pasos a la izquierda, haciendo el paso $m$ en la primera época disponible estrictamente posterior en la lectura hacia atrás a su paso anterior y al paso $m$ del vecino izquierdo si existen. Esto preserva la disjunción en filas levantadas y deja al final separaciones exactas $P$. La última época es el máximo sobre $\le l\,2^{Pl+1}$ cadenas de longitudes $\le Pl$, cada una con esperas independientes exponenciales de tasa uno por Markov fuerte. Así la probabilidad de no completar alguna apertura requerida durante $L$ es a lo sumo
$$
           P k^2\,2^{2Pk+1} e^{-L/2}\le C e^{-cuPk}.
$$
Se espera verticalmente hasta $-L$ si se acaba antes. Para cada horizonte prolongamos los caminos hacia el pasado por copias trasladadas de un óptimo de la primera línea, pues sus filas a tiempo $-L$ son congruentes y distintas. La pérdida respecto de las $l$ alturas finales queda entonces acotada por
$$
  l\left\{\operatorname{osc}_j(h_j(-L)+rj)
      +(1+|r|) M_L+ |r|Pk\right\}
$$
con $M_L$ ahora en la losa final, pues los conectores tienen premio no negativo y desplazamiento $\le Pk$. Así se prueba (AbrirNivel).

### 6.2. Un bloque con poca pérdida total

Tomamos $T=2mS$ con $S$ de §5 y $m=\lceil C_4 uP k^2/B\rceil$. Con $C_4$ grande se cumple $T\ge2L$, pues la duración $S$ escogida es también $\ge P B^2$. Dividimos el horizonte en dos mitades de $m$ bloques. Con excepción de probabilidad $\le C e^{-c m}$ hay en la primera mitad un bloque de §5 y en la segunda al menos $\pi m/2$ de ellos, por independencia y Chernoff. Desde el primer bloque exitoso se igualan las dos primeras líneas módulo una constante, por la acción del núcleo $a_x+b_y$. Podemos ajustar las anclas para que concuerden durante toda la segunda mitad. Ninguno de estos eventos exige elegir un horizonte $T'$ particular.

Para una familia óptima de $l$ caminos en cualquiera de los experimentos, tomamos en cada bloque y cada camino su déficit respecto de la primera línea, esto es, la altura de salida de la primera línea menos la altura de entrada de esa línea en el origen del tramo, menos el premio de ese tramo. Estas cantidades son no negativas y su suma parcial no excede $F_{l,i}$ por telescopado, incluso si la familia comienza antes de los bloques observados. Además, cada déficit así definido domina al correspondiente miembro derecho de (PesoBloque). En efecto el óptimo de la primera línea a la salida puede usar cualquier conexión entre esos mismos residuos, traducida por períodos hasta llegar al mismo extremo levantado. La corrección $r$ por desplazamiento incorpora el cambio de altura al trasladar el origen.

Por (AbrirNivel), eligiendo $C_4$ tal que $\pi m B/2>C_3 uPk^2$, algún bloque exitoso de la segunda mitad tiene suma de déficits de sus $l$ caminos menor que $B$. Por (PesoBloque) existe una marca cobrada por **todos** en ese bloque. Justo después de ella pasan por filas levantadas distintas y congruentes módulo $P$, pues la disjunción es en la recta y la marca común se entiende en el anillo.

Desde ese corte hacia el pasado se pueden sustituir todos los prefijos por las traslaciones periódicas de un óptimo de la primera línea, simultáneamente y **para cualquiera de los otros experimentos**. Son prefijos disjuntos y alcanzan los valores de la primera línea de ese experimento en el corte. Por la coincidencia de las primeras líneas en la segunda mitad y al conservar los tramos finales, el nuevo costo relativo no aumenta. Esto prueba una comparación entre las pérdidas totales. Aplicando el mismo argumento desde la familia óptima del otro experimento obtenemos la inversa. No hace falta encontrar el mismo corte para las dos comparaciones. La conclusión vale para cada $T'\ge T$ en el mismo buen evento, que sólo usaba las marcas en $[-T,0]$, la primera línea estacionaria y la primera línea desde la recta. Tomamos $T'\to\infty$ y luego las diferencias $Q_{l,i}=F_{l,i}-F_{l-1,i+1}$, con $F_{0,i}=0$, concluyendo el resultado de §6.

### 6.3. Una expresión que sólo usa un número finito de líneas y un tiempo finito

La cota (AbrirNivel) para la versión estacionaria da momentos de todo orden de $\max_{l\le k,i} Q_{l,i}$ de norma $O_q(P k^2)$ al hacer crecer $u$, pues sólo necesita el equilibrio en el corte $-2L$ y luego se pasa al límite en los horizontes.
 Para la entrada determinista la misma conclusión es uniforme en el horizonte, usando los caminos verticales cuando $T<L$, en cuyo caso $F_{l,i}\le l(1+|r|)M_T$. Elegimos cualquier $\epsilon>0$ fijo, $k=\lceil P^{4+\epsilon}\rceil$, $u=C_5\log(eP)$ y $T$ de §6. Sea $Q_{(j)}^{\rm recta}$ el estadístico de orden $j$ de las $P$ pérdidas de nivel $k$ en ese horizonte desde la recta. Entonces
$$
    v_P(r)-1=
     \frac1k \sum_{j<P}\frac{j(P-j)}{P(P-1)}
         \mathbb E\big[Q_{(j+1)}^{\rm recta}
                            -Q_{(j)}^{\rm recta}\big]
           +o(1/P).
\tag{NivelFinito}
$$
En efecto en el bueno la suma coincide muestra a muestra con la de (VelocidadNivel). En el complemento se controla la suma de cada versión por su máxima pérdida dividida por $k$ y el costo en media es $O(P k \exp(-cu/2))$ por Cauchy–Schwarz. Se toma $C_5$ suficientemente grande según $\epsilon$.

El horizonte de (NivelFinito) es polinómico aun con $B=P$, y las constantes no usan la potencia que se desea demostrar. La fórmula no controla la diferencia de las dos sumas entre los períodos $P$ y $2P$.


## 7. Al cambiar de período, una deriva del costo de las familias

**Resultado sin (CU).** Se puede medir la diferencia de velocidades mediante el transitorio de las pérdidas al sustituir los relojes de un anillo de $N=mP$ residuos por relojes de período $P$, con $m\ge2$, $P\ge2$. La contribución explícita de los rangos en esta comparación cuesta a lo sumo $C/P$. La incógnita restante es una **disminución** de la pérdida acumulada.

### 7.1. Convención y enunciado

Partimos del equilibrio conjunto ordinario de §1 a período $N$. A partir de tiempo cero suena un reloj de tasa uno por residuo módulo $P$. En una misma marca se actualizan los $m$ sitios congruentes del anillo de tamaño $N$. Se mantiene el levantamiento original con torsión $Nr$, sin imponer una torsión menor al perfil de entrada. Usamos esta evolución común en las alturas, las líneas y los rangos. Por (LinN), en los distintos sitios de un mismo grupo las actualizaciones conmutan y no se interfieren por ser no vecinos.

Para $k\ge1$, $t>0$, sean
$$
  S_k^*(t)=\sum_{i\bmod N}\sum_{\ell=1}^k Q_{\ell,i}(t),\qquad
  \mathcal D_{N,P}(k,t)=
      \frac{\mathbb E[S_k^*(0)-S_k^*(t)]}{Nkt}.
$$
$S_k^*$ es también la suma de las pérdidas totales $F_{k,i}$, por la descomposición triangular en (AperN). La notación se refiere a la continuación de los niveles de equilibrio, no a niveles nuevos construidos desde tiempo cero.

Para $M\ge2$, sea $f_M(j)=j(M-j)/(M(M-1))$ para los enteros $0\le j\le M$, con interpolación lineal entre ellos. Tomamos una subsucesión de niveles de §52.2 de [objetivo.md](objetivo.md) y $s_j=\mathbb E[W_{(j+1)}-W_{(j)}]$ para el límite de $Q_k/k$ en la entrada. En esa subsucesión y para cada $t>0$ se tiene
$$
 \boxed{\begin{aligned}
 \lim_k\mathcal D_{N,P}(k,t)
    &= v_N(r)-v_P(r)+
                 \sum_{j=1}^{N-1}(f_P(j/m)-f_N(j))s_j
                        +O_K(N/t),\\
 0&\le\sum_{j=1}^{N-1}(f_P(j/m)-f_N(j))s_j
                     \le\frac{m-1}{m(P-1)}(v_N(r)-1).
 \end{aligned}}
 \tag{CambioRangos}
$$
En particular, a $m=2$, bajo (CU), una cota superior $C_K/P$ para $\limsup_{k\to\infty}\mathcal D_{2P,P}(k,P^2)$ en los $P$ diádicos y pendientes de masa $Pr$ entera, uniforme en cada compacto interior, equivale a (Objetivo). En efecto por compacidad con momentos cada subsucesión admite una ulterior a la que se aplica la fórmula. Se usa después §3.2 de [objetivo.md](objetivo.md) con el redondeo y la suma diádica allí justificados. En esta equivalencia el período se fija **antes** de hacer tender el número de niveles a infinito.

### 7.2. Los valores de entrada siguen ligados al rango

Escribamos $\bar h(t)-\bar h(0)$ para el incremento de altura promedio sobre un período $N$. Por la regla de las pérdidas al sonar $i$, la variación total en los niveles hasta $k$ por esa marca es
$$
       \sum_{\ell=1}^k(C_{\ell-1,i}-C_{\ell,i}+C_{1,i})
                          = k C_{1,i}- C_{k,i}.
$$
Se suman los $m$ cambios en una marca agrupada. Por compensación
$$
      \mathcal D_{N,P}(k,t)=
         1-\frac{\mathbb E[\bar h(t)-\bar h(0)]}t
        +\frac1{Nt}\int_0^t\sum_{i\bmod N}
                            \mathbb E\frac{C_{k,i}(w)}k\,dw.
 \tag{DerivaRangos}
$$

A $N,P,t$ fijos podemos pasar al límite de la subsecuencia en la integral. En efecto, al aplicar una lista determinista de $a$ marcas sueltas, la ley conjunta en la entrada a la marca siguiente está dominada por $N^a$ veces la ley de equilibrio de período $N$. Ésta es invariante al elegir cada marca uniformemente por la estacionariedad, y una de las $N^a$ palabras es la dada. La dominación también vale para cualquier prefijo de la lista con su factor correspondiente. En particular se aplica al expandir las marcas agrupadas en marcas sueltas, leyendo los $m$ sitios de cada grupo en un orden fijo.

Bajo el equilibrio se tiene, para cada $i$,
$$
 \left\|\frac{C_{k,i}}k-
       \left(\frac{Q_{k,i}-Q_{k,i-1}}k\right)^+\right\|_1\to0,\qquad
 \left\| \frac{\lambda_{k,i}+C_{1,i}}k\right\|_1\to0.
$$
Esto se sigue de (OrdenN), la convergencia con momentos y (FlujoN). Por (RangosDeLineas) las discordancias adyacentes de signo en $Q_k/k$ respecto de los rangos tienen magnitud que tiende a cero en primera media. Por la dominación esas tres afirmaciones valen justo antes de cada marca de cualquier palabra fija. Por (LinN) el vector $Q_k/k$ cambia entonces, salvo error que tiende a cero en primera media, por el intercambio de sus valores junto con los rangos. Se itera para la palabra finita. Por tanto en la ley límite los valores $W_{(a)}$ siguen los movimientos de los rangos del mismo índice, también bajo las marcas agrupadas. Para integrar en los relojes a tiempo $w\le t$ basta la cota uniforme en $k$ de los primeros momentos de $C_k/k$ en equilibrio, multiplicada por $N^{mL}$ con $L$ el número de marcas agrupadas hasta $t$. Esta variable es integrable al estar fijos $N,P,t$. La misma justificación vale para compensar (DerivaRangos) antes del límite.

Sea $\sigma_i^j(w)=\mathbf1_{\{R_i(w)\le j\}}$ y $J_j(w)$ el número de aristas $10$ de esta proyección a tiempo $w$. En el límite, al sumar los incrementos positivos de $W$ sobre el anillo, se obtiene
$$
   \sum_{j=1}^{N-1} (W_{(j+1)}-W_{(j)}) J_j(w).
$$
Para usar esta expresión basta calcular el número medio de intercambios de la proyección a partir de cualquier estado inicial, pues el límite de los valores en tiempo cero es independiente de los relojes posteriores.

### 7.3. Por qué aparece la interpolación de los flujos

Para la proyección de $j$ partículas y toda entrada,
$$
       \left|\int_0^t\mathbb E J_j(w)\,dw-Nt f_P(j/m)\right|
                           \le 2N\min(j,N-j).
 \tag{InterpolarFlujo}
$$
El primer término es la esperanza del número total de intercambios, contando todos los sitios que saltan en cada marca agrupada. Como en §2, al cambiar la entrada conservando $j$, los dos conteos en los mismos relojes difieren a lo sumo en el lado derecho, porque las actualizaciones simultáneas de alturas binarias en los distintos sitios son no vecinas.

Construimos una entrada de referencia escribiendo $j=mq+h$, $0\le h<m$. Por residuo módulo $P$ las ocupaciones totales iniciales de sus $m$ copias podrán ser $m$ en $q$ posiciones, $h$ en una de las restantes si $h>0$, y cero en las demás. En cada marca se intercambian los dos totales de los residuos si el de la izquierda es mayor. En efecto no hay dos totales estrictamente intermedios, de modo que en el par al menos uno de los dos es cero o $m$. Esto vale también al pasar por la costura que permuta las copias. El número de intercambios reales es la parte positiva de la diferencia de los totales.

Para $h>0$ proyectamos los totales a los indicadores de ser $m$ y de ser positivos. Siguen TASEP con $q$ y $q+1$ partículas respectivamente, y el número de intercambios reales es la suma de los de esas dos cadenas con coeficientes $m-h,h$. Iniciamos los totales en orden aleatorio uniforme. Ambas proyecciones son uniformes y lo siguen siendo. Para $h=0$ basta la primera, con coeficiente $m$. La tasa total media de intercambios es por tanto
$$
           P\{(m-h)f_P(q)+h f_P(q+1)\}=N f_P(j/m)
$$
con la segunda contribución omitida si $h=0$. Así se prueba (InterpolarFlujo).

La última contribución de (DerivaRangos) converge por tanto a
$$
       \sum_{j<N} f_P(j/m) s_j +O\left(t^{-1}\sum_{j<N}
                                    \min(j,N-j)s_j\right).
$$
El error es $O_K(N/t)$ por $\min(j,N-j)\le 2(N-1) f_N(j)$ y (EspacN). Para la diferencia de coeficientes,
$$
 f_P(j/m)=\frac{j(N-j)-h(m-h)}{N(N-m)},\qquad
   f_N(j)\le f_P(j/m)
              \le \left(1+\frac{m-1}{N-m}\right) f_N(j).
$$
La desigualdad inferior es $(N-1)h(m-h)\le(m-1)j(N-j)$. A $h$ fijo basta examinar $j=h$ y $j=N-(m-h)$ por concavidad. En el primero con $h\ge1$ queda $(N-m)(h-1)\ge0$ tras dividir por $h$ y en el segundo se cambia $h$ por $m-h$. El caso $h=0$ es inmediato.

### 7.4. La primera línea y el sentido de los límites

Acoplamos a la primera línea un equilibrio de altura de período $P$ a pendiente $r$ en los nuevos relojes, con entrada independiente. Extendemos ambos perfiles sobre $N$ y anclamos en cero en el instante inicial. El máximo de sus diferencias en módulo no crece, por monotonía de la dinámica e invariancia al sumar constantes. Su media inicial es $O_K(N)$ pues el rango corregido de cada perfil de período $l$ tiene primera norma $O_K(l)$, por ejemplo sumando los módulos de los $l$ gradientes corregidos y usando $\mathbb E|\eta_i|=2(v_l(r)-1)-r$. En el perfil de comparación el crecimiento medio por tiempo es $v_P(r)$. Así
$$
              \frac{\mathbb E[\bar h(t)-\bar h(0)]}t
                            =v_P(r)+O_K(N/t).
$$
Sustituimos en (DerivaRangos) y usamos (EspacN) para obtener (CambioRangos).

La dirección del límite en (CambioRangos) es necesaria para esta prueba. A $k$ fijo la misma deriva $\mathcal D_{N,P}(k,t)$ tiende a cero cuando $t\to\infty$. En efecto los $F_{k,i}(t)$ se construyen como límite desde el pasado con primera línea estacionaria de período $N$ antes de tiempo cero y el cambio de relojes en cero. Para ver esto basta pasar al límite en (LinN) en la palabra finita entre cero y $t$. La cota de apertura de §6.1 se aplica desde cualquier horizonte suficientemente antiguo incluso atravesando el cambio de relojes. Las palabras de consultas sucesivas siguen teniendo esperas exponenciales independientes, porque al atravesar el corte determinista se estrena un ambiente independiente con la misma tasa en la fila consultada. La misma observación vale para las consultas en dos sitios vecinos, pues son residuos distintos en ambos períodos. Así se conservan los primeros momentos de $F_{k,i}(t)$ uniformemente en $t$ a $N,k$ fijos.


En particular la estabilización a horizonte polinómico de §6 no autoriza un intercambio de límites en la fórmula. Sigue sin probarse el control del descenso de las pérdidas en el régimen necesario.

## 8. Monotonía en la antigüedad de la entrada

Hay otra propiedad a nivel finito, útil para distinguir los cambios de horizonte de los cambios de período. Mantenemos las convenciones en la recta levantada. En el horizonte $T$ tomamos como entrada común de las líneas la altura de la primera línea a tiempo $-T$, y al aumentar el horizonte mantenemos esa misma evolución de la primera línea. Se puede tomar un ambiente bilateral de equilibrio, aunque la propiedad es determinista para cualquier sucesión finita de actualizaciones y una altura primera consistente.

**Proposición.** Para todo $k,i$, la pérdida individual $Q_{k,i}^{[T]}$ de (AperN) es no decreciente en $T$. Al agregar al principio del intervalo una marca de residuo $a$ de período $P$, el incremento pertenece a
$$
                      [0,d],\qquad d=(h_{a-1}^{\rm ant}-h_a^{\rm ant})^+,
$$
donde $h^{\rm ant}$ es el perfil **antes** de la marca. Se admite cambiar el período de los relojes a lo largo de las actualizaciones si en cada época hay esa periodicidad de los gradientes previos. En general con gradientes previos distintos en las copias se usa el máximo de sus partes positivas. El resultado incluye el cambio de §7 con esta última convención.

### 8.1. Familias óptimas con conteos anidados

Fijemos las marcas posteriores y un perfil de entrada $h$. Los orígenes son libres y las ganancias iniciales son las sumas de las alturas iniciales. Dados dos conjuntos finitos de destinos $A\subset A'$ con $|A'|=|A|+1$, permitimos costos de entrada adicionales por pares disjuntos de sitios en la recta, pagando $d_j\ge0$ si se eligen ambos sitios de un par $j$. Existen dos familias óptimas, una por conjunto y disjuntas dentro de cada una, tales que los conteos de orígenes **por par** y por cada sitio sin emparejar son no decrecientes de $A$ a $A'$.

Usamos el grafo de los cortes temporales en las filas levantadas, con capacidad uno en cada vértice de fila y corte, lo que se realiza desdoblando el vértice con una arista de capacidad uno. Se trata de un grafo finito porque sólo hacen falta los sitios a distancia a lo sumo el número de épocas del conjunto de destinos. Las aristas de paso entre cortes tienen como pesos los premios de las transiciones. Las inyecciones desde una fuente a los orígenes tienen capacidad uno y peso $h_i$. Para cada par con costo adicional ponemos antes de esas dos inyecciones un vértice auxiliar, común al par. La fuente lo alimenta por dos aristas de capacidad uno, con pesos $0,-d_j$. El mejor costo de acceso, una vez decididos los orígenes ocupados, implementa exactamente el pago mencionado. Los flujos enteros de demanda uno en cada destino del conjunto elegido representan las familias disjuntas. No hay saltos simultáneos que crucen dos caminos sin compartir vértice porque sólo se avanza de a un sitio.

Comparamos un flujo óptimo para $A$ con uno para $A'$. En la red residual del primero, tomando el peso opuesto en las aristas invertidas, la diferencia se descompone en un camino simple desde la fuente al destino agregado y ciclos. En efecto sólo cambian la oferta en la fuente y la demanda en ese destino, ambas en una unidad, y se pueden extraer los ciclos de un recorrido con esos extremos. Ningún ciclo puede tener peso positivo por la optimalidad del primer flujo. Usar únicamente el camino para aumentar el flujo en una unidad es entonces óptimo para $A'$.
 Como el camino simple no vuelve a la fuente, el uso de sus salidas anteriores se conserva y sólo se agrega una nueva salida. Esto prueba la afirmación sobre los conteos. No se precisa conservar el sitio elegido dentro de un par en el que se ocupaba una sola posición.

### 8.2. Una marca al comienzo

Sea $h$ el perfil posterior a la marca de residuo $a$. Para cualquier conjunto de orígenes al comienzo de la lista de las marcas siguientes, su mejor suma de premios acumulados hasta allí al incluir la marca de $a$ en el horizonte es
$$
       \sum_{i\in I} h_i-
        \sum_{j\equiv a\bmod P}
         (h_{j-1}^{\rm ant}-h_j^{\rm ant})^+\,
                              \mathbf1_{\{j-1,j\}\subset I}.
$$
En efecto, al elegirse ambos sitios del par, el derecho debe cobrar quedándose en su fila pues la fila anterior está ocupada. Si sólo se elige el derecho puede usar su rama óptima libre. Los pares de esta época son disjuntos en la recta, incluso para $P=2$.

Interpolamos entre ambas entradas multiplicando los costos por un factor $u\in[0,1]$. Sea $H_A(u)$ el premio máximo total para el conjunto de destinos $A$. Es el máximo de un número finito de funciones afines. En los puntos de derivabilidad, para toda familia óptima la derivada es el opuesto de la suma de los costos sin escalar de los pares completos al inicio. Por §8.1 y porque al pasar de $A$ a $A'$ se ocupa un único sitio más, en casi todo $u$ se tiene
$$
                     -d\le H_{A'}'(u)-H_A'(u)\le0
$$
tomando el máximo de los costos si éstos varían con la copia. Se integra entre cero y uno para $A'=\{i,\ldots,i+k-1\}$ y $A=A'\setminus\{i\}$. La primera altura final no ha cambiado, por lo que el resultado es exactamente el incremento anunciado de $Q_{k,i}^{[T]}=h_i(0)-H_{A'}+H_A$. Iterando se obtiene la monotonía. Esto no da el signo al sustituir unas marcas por otras en una parte final de la evolución, que es lo que interviene en (CambioRangos).

