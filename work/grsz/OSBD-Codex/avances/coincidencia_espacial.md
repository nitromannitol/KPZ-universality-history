# Coincidencia espacial y contactos de los sufijos

**Resultado parcial bajo (CU).** Dado el perfil directo, la probabilidad de que un sitio esté a déficit acotado del máximo con una máscara ordinaria se controla por un promedio de la ley del ganador, con pesos de decaimiento polinómico arbitrario. Esto permite retirar las amplitudes de la energía en el semieje y los factores logarítmicos de (BordePorOlvidos) de [grupos de exclusión](grupos_exclusion.md) §9. El argumento usa una sola máscara a la vez y sirve para cualquier perfil directo fijo. La aplicación al exponente $3$ deja pendiente una probabilidad de coincidencia exacta.

## 1. La comparación a perfil fijo

Sea $I\subset\mathbb Z$ finito no vacío y $(g_i)_{i\in I}$ una lista de números reales fijos. Sea $a$ un perfil de equilibrio reflejado ordinario de pendiente $l$ en el interior, con $x_i=a_{i+1}-a_i$ y $b_i=\max(a_i,a_{i+1})$. Las constantes serán locales uniformes en $l$. Ponemos
$$
 M=\max_{i\in I}(g_i+b_i),\qquad C_i(z)=\{g_i+b_i\ge M-z\},
 \qquad \pi_i=\mathbb P_a(J=i),
$$
donde $J$ es un ganador seleccionado, por ejemplo el último. Su elección puede ser cualquier regla medible en el perfil. Tomamos una potencia previa $p_0>2$ de [G] (Pol) en una ampliación del compacto y escribimos $\gamma_0=(p_0+1)/(p_0-1)$.

Sea $w_i>0$ una lista determinista de pesos que satisface
$$
        \sum_{i\in I:\ |i-k|\le r} w_i
                 \le C_w(1+r)^m w_k\qquad(k\in I,\ r\ge0)
 \tag{PesoEspacial}
$$
con constantes fijas $C_w,m\ge1$. Para $d>2m\gamma_0$ existen constantes $c,C>0$ tales que, para cualquier traslación entera $v$,
$$
   \boxed{\displaystyle
    \mathbb E_a\sum_{i\in I} w_i\mathbf1_{C_i(z)} e^{c|x_{i+v}|}
                 \le C (1+z)^d\sum_{k\in I}w_k\pi_k\qquad(z\ge0).}
 \tag{PremioPonderado}
$$
Las constantes pueden depender de $C_w,m,d$ y la potencia previa. Para $m>1$ se pueden tomar, simultáneamente para todos los centros $j\in\mathbb Z$, los pesos $w_i=(1+|i-j|)^{-m}$. En efecto para $r<|k-j|/2$ los pesos en la suma son a lo sumo $2^m w_k$ y en el otro caso se usa la suma total acotada. En particular
$$
   \mathbb P_a(C_i(z))\le C_m(1+z)^d
                   \sum_k\frac{\pi_k}{(1+|i-k|)^m}.
 \tag{GanadorCercano}
$$
La prueba se extiende a $I$ infinito si los puntajes tienden a $-\infty$ al escapar de conjuntos finitos casi seguramente y $w$ es sumable, tomando el último ganador. Basta agotar $I$ por conjuntos finitos. Entonces los máximos y últimos ganadores se estabilizan y se aplica Fatou a la izquierda y convergencia dominada a la derecha.

### 1.1. Cobro relativo de los fallos

Damos los detalles de la modificación de [premio espacial](premio_espacial.md) §§1–3. Fijamos $I,g,w,l$ y
$$
              A=\sup_{z\ge0}
                  \frac{\mathbb E_a\sum_{i\in I}w_i\mathbf1_{C_i(z)}}
                         {(1+z)^d}.
$$
Es finito y positivo. Podemos usar el perfil ordinario $a$ con prima fija, en el conjunto $I\cup(I+1)$, al tomar como prima de la fila $k$ el máximo de $g_i$ para $i\in I\cap\{k-1,k\}$. El máximo coincide con $M$. Conservamos las pruebas $C_i(z)$ en los sitios originales.

Si para cada $i$ se tiene un evento $E_i$ de los últimos $L\ge1$ tiempos de reloj en la evolución propia del reflejado, con probabilidad $\le\delta$, entonces
$$
   \mathbb E_a\sum_{i\in I}w_i\mathbf1_{C_i(z)}\mathbf1_{E_i}
          \le C\sqrt\delta (1+L)^{d+2}(1+z)^d A .
 \tag{RecientePonderado}
$$
Para verificarlo primero sustituimos $A$ en el mayorante por $B$, el mismo supremo incluyendo en la suma el factor $(1+|x_{i+v}|)^q$ y tomando también supremo en $v\in\mathbb Z$, con $q>d+2$ fijo. Es finito por finitud de $I$ y los momentos locales. La prueba de (RelojPremio) con estos cambios es la siguiente.

El mayor premio en la losa hacia las dos filas $i,i+1$ excede $u$ con probabilidad $\le C e^{-c u}$ para $u\ge16L$, por la cuenta de palabras de elecciones de predecesores de esa referencia. En el nivel donde el premio es a lo sumo $u$ todo origen está entre $i$ e $i+u+1$. Tomando un ancla inicial, $M$ no disminuye en la losa y $b_i$ aumenta a lo sumo en $u+(u+1)\max_{0\le k\le u}|x_{i+k}|$, con gradientes de la entrada. En consecuencia $C_i(z)$ exige en la entrada un candidato al nuevo déficit con ese incremento. Si el máximo de módulos excede $2^{b-1}$ y no excede $2^b$, con $b\ge1$, se paga con el factor $2^{-q(b-1)}$ y la suma sobre los $u+1$ traslados posibles en $B$, a déficit $z+u+(u+1)2^b$. Hasta módulo uno basta $A$. La suma de estos costos es $\le CB(1+z)^d(1+u)^{d+1}$.

Los datos de entrada son independientes de los recientes. Se usa $u_0=\lceil16L\rceil$ y $u=2^b u_0$ para niveles posteriores, en los que se pide además premio mayor que $u/2$. El costo reciente es entonces a lo sumo $\delta$ al inicio y $C\sqrt\delta e^{-c u}$ después. Esto prueba el mayorante con $B$.

Como en §1.1 de la referencia, para $y$ grande se cubre el fallo $|x_{i+v}|>y$ por pruebas recientes a duraciones $C L_0^{b+1}y$ con costos $\le C(1+L_0^b y)^2\exp(-c y 2^b)$ a nivel $b\ge0$, donde $L_0$ es fijo. Al aplicar lo anterior y sumar se obtiene el mayorante $CB(1+z)^d e^{-c' y}$ en ese fallo. Integrando para recuperar la potencia $q$ desde un umbral fijo grande se absorbe la mitad de $B$. Por debajo del umbral basta una constante por $A$. Así $B\le C A$, y vale (RecientePonderado) junto a
$$
       \mathbb E_a\sum_{i\in I}w_i\mathbf1_{C_i(z)}
              \mathbf1_{\{|x_{i+v}|>y\}}\le C A(1+z)^d e^{-c'y}.
 \tag{GradientePonderado}
$$

Sea $\xi_0=(p_0+1)/(2p_0)$ y elijamos $\xi_0<\alpha<1$ y $\kappa>2/(1-\alpha)$ tales que $m\alpha\kappa<d$. Para $T$ entero grande, sea $F_i(T)$ el fallo de que todos los óptimos de $a$ desde el corte de edad $T$ a $i$ o $i+1$ queden en el tubo
$$
       |x-i-c_l u|\le D T^\alpha,\qquad
       0\le u\le T,\qquad c_l=v'(l)
$$
a edad $u$ del perfil en la dirección de su propia evolución. El signo del desplazamiento corresponde al reflejado en espacio.
Tomando $D$ grande fijo,
$$
    \mathbb E_a\sum_i w_i\mathbf1_{C_i(z)}\mathbf1_{F_i(T)}
           \le C_r T^{-r}(1+z)^d A
 \tag{TuboPonderado}
$$
para cualquier $r$ fijo. En efecto la cobertura de (TuboPremio) en §2 de la referencia sirve en ambos extremos ajustando $D$. Las pruebas de la losa son polinómicas en cantidad y cuestan en total $\le C(1+T)^C e^{-c T^{1-\beta_0(1-\alpha)}}$, con $\beta_0=2p_0/(p_0-1)$. Para el perfil inicial, cada prueba de (TestigoPremio) a nivel $b$ cuesta a lo sumo $C(1+L_0^b s_*)^2\exp(-c s_* T^{-\beta_0(1-\alpha)}2^b)$ y usa duración hasta $T+L_0^{b+1}s_*$ con $cT\le s_*\le C T^2$. Se usa (RecientePonderado) y se suma, pues $1-\beta_0(1-\alpha)>0$. Estos costos se aplican ya a la suma en $i$.

### 1.2. La variación de la tasa

Para $T=\lceil T_*(1+z)^\kappa\rceil$ agregamos en el tubo de $i$ puntos independientes de intensidad $\lambda=8(1+z)/T$, en una prueba por sitio. La densidad es
$$
    Z_i=e^{-\lambda V_i}(1+\lambda)^{N_i},
$$
con volumen $V_i\le C T^{1+\alpha}$ y conteo $N_i$ de la banda. Como $\lambda^2 V_i\le C T^{-b}$ con $b=1-\alpha-2/\kappa>0$, las normas de todo orden fijo son acotadas y $\mathbb P(Z_i>2)\le C e^{-c T^{b}}$ por Chernoff. Aquí sirve $\lambda V_i\ge1$ para $T_*$ grande. 

En $C_i(z)$ fuera de $F_i(T)$ elegimos el extremo que da $b_i$ y un óptimo hacia él. Los puntos nuevos sobre su trayectoria ocupada son cobrables y tienen ley de Poisson de media $8(1+z)$ condicional en los datos originales. Con probabilidad al menos $1/2$ el máximo aumenta estrictamente. Entonces todo óptimo al extremo que realiza el nuevo ganador debe haber tocado la banda. Sea $H_i$ el evento ordinario de que tal óptimo elegido para $J$ toca la banda de $i$. Usando la densidad y (TuboPonderado) se obtiene
$$
 \tfrac12\mathbb E_a\sum_i w_i\mathbf1_{C_i(z)}
      \le C_r T^{-r}(1+z)^d A
                    +\sum_i w_i\mathbb E_a[Z_i\mathbf1_{H_i}].
$$
Ponemos $U=\lceil 2DT^\alpha\rceil$. En $J=k$ con $|i-k|\le U$ y $Z_i\le2$, la suma queda acotada por $2C_w(1+U)^m\mathbb E_a w_J$ por (PesoEspacial).

Para las densidades grandes en ese mismo rango fijamos $h=i-k$. La condición de peso implica $w_{k+h}\le C_w(1+U)^m w_k$ si ambos índices participan. Se usa $J=k\Rightarrow C_k(0)$ y (RecientePonderado) en los eventos $\{Z_{k+h}>x\}$, con costos a lo sumo $\min(Ce^{-c T^b},C_q x^{-q})$ para $x\ge2$. Integrando en $x$ y sumando en $h$ resulta un costo $O_r(T^{-r})A$ para todo $r$, por ejemplo usando la media geométrica de los dos costos antes de la raíz y $q>4$, con el término de borde en $x=2$.

Para $|h|>U$ la condición de contacto en $H_i$ exige $F_k(T)$, ya que los tubos son disjuntos. Además ese contacto exige algún camino hacia $k,k+1$ con al menos $(|h|-C T)^+$ pasos en la losa. Para $|h|>C_1 T$ con $C_1$ grande fijo, su probabilidad es $\le C e^{-c|h|}$ por la cuenta de caminos. De nuevo usamos $C_k(0)$ y la comparación de pesos con factor $C_w(1+|h|)^m$. Antes de ese factor, para $U<|h|\le C_1 T$ el costo del contacto, sumado en $k$ con pesos $w_k$, es $O_r(T^{-r}) A$ por (TuboPonderado), y para $|h|>C_1 T$ es $C(1+T)^{d+2}e^{-c|h|} A$ por (RecientePonderado). Al incluir $Z_{k+h}$ se integra a niveles $x>1$ usando la media geométrica de cada una de estas cotas y la de (RecientePonderado) para $Z_{k+h}>x$ con momento $q>4$. Aumentando $r$ antes de sumar, el costo total en este rango sigue siendo menor que $C_r T^{-r} A$.

Dividiendo por $(1+z)^d$ y tomando supremo obtenemos
$$
       A\le C (1+T_*)^{m\alpha}\mathbb E_a w_J+C_r T_*^{-r}A,
$$
pues $m\alpha\kappa<d$. Esto permite absorber tomando $T_*$ grande fijo. Finalmente se aplica (GradientePonderado) e integración para obtener (PremioPonderado).


## 2. Aplicación a las respuestas en un semieje

Tomamos $I=\{0,1,\ldots\}$ con $g$ fijo tal que $g_i+b_i\to-\infty$ casi seguramente y $J$ último ganador. Incluimos la respuesta de borde con cobro vertical. Escribimos
$$
   p_i=\mathbb E_a(1+\max(g_{i-1},g_i)+b_i-M)^+\quad(i\ge1),\qquad
   p_0=\mathbb P_a(g_0+b_0=M).
$$
Para todo $m>1$ fijo,
$$
  \boxed{\displaystyle
     \pi_i\le p_i\le C_m\sum_{k\ge0}
               \frac{\pi_k}{(1+|i-k|)^m}\qquad(i\ge0).}
 \tag{RespuestaEspacial}
$$
En particular $\sum_i\pi_i^q\le\sum_i p_i^q\le C_q\sum_i\pi_i^q$ para $1\le q<\infty$, punto por punto en $g$, por la desigualdad de convolución. También se comparan los supremos.

**Prueba.** En $J=i$ la ganancia es al menos uno, y para cero basta (GanadorCercano) para la cota superior. Para $i\ge1$, el término con $g_i$ cuesta a lo sumo $\mathbb P_a(C_i(1))$. Para el término con $g_{i-1}$ usamos $b_i-b_{i-1}\le x_i^+$, pues $b_{i-1}\ge a_i$. Así la parte positiva es a lo sumo
$$
         (1+|x_i|)\mathbf1_{C_{i-1}(1+|x_i|)}.
$$
Se descompone según $n\le |x_i|<n+1$ y se usa (PremioPonderado) con pesos centrados en $i-1$, traslación uno y déficit $2+n$. El costo en ese nivel es a lo sumo
$C(3+n)^{d+1}e^{-cn}\sum_k\pi_k(1+|i-1-k|)^{-m}$. Sumando se concluye, pues una traslación de uno altera los pesos a lo sumo en un factor $2^m$.

**Dos máscaras independientes.** Para $s$ en el compacto, $\epsilon>0$ pequeño, $l=s-\epsilon$, tomemos $g$ de ley de gradientes estacionaria crítica de [objetivo.md](objetivo.md) §62, con cobro vertical. En un corte ordinario tomamos dos máscaras independientes entre sí y del directo, ambas de pendiente $l$, y llamamos $J_1,J_2$ a los últimos ganadores. La potencia $2<p\le3$ equivale a
$$
        \mathbb P(J_1=J_2)\le C_K\epsilon^{\,3-\gamma},
                       \qquad \gamma=\frac{p+1}{p-1}.
 \tag{CoincidirEspacial}
$$
En efecto el lado izquierdo es $\mathbb E\sum_i \pi_i^2$. Se aplica (RespuestaEspacial) y (UnaEnergia) de §63 de la referencia. Para la necesidad basta $\pi_i\le p_i$. En la vuelta es importante que la constante de la comparación inversa sólo use la potencia previa. El resultado es localmente uniforme.

Asimismo, por la última condición de (UnaEnergia) basta y es necesario que
$$
       \mathbb P(J_1=J_2\in[n,2n])=o(\epsilon^3 n)
            \quad(\epsilon\downarrow0,\ n\epsilon^\gamma\to\infty).
 \tag{CoincidirCorona}
$$
En la vuelta usamos (RespuestaEspacial) con $m=4$. Para $n\le i\le2n$ los sumandos con $k\notin[n/2,4n]$ cuestan $O(n^{-4})$ por coordenada, cuyo cuadrado sumado es $O(n^{-7})=o(\epsilon^3 n)$. En el resto aplicamos la desigualdad de convolución con la secuencia $\pi$ recortada, cubriendo $[n/2,4n]$ con tres coronas. 
La misma prueba de (CoincidirCorona) vale con la pared sin cobro vertical de §59, pues la energía de la corona no incluye el sitio cero.

## 3. El costo de un sitio de cada sufijo

Para el mismo $l=s-\epsilon$ tomamos cualquiera de las dos paredes críticas de §§59 y 62. En el directo $g$ y con la máscara independiente usamos ahora
$$
 M_j=\max_{k\ge j}(g_k+b_k),\qquad
 S_j=g_j+b_j-M_{j+1},\qquad P_j=(S_j)^+,\qquad
 f_j=\min\{\epsilon,\epsilon^2(j+1)\}.
$$
Entonces para $d>4\gamma_0$ y todo traslado entero $v$,
$$
    \boxed{\displaystyle
    \mathbb E\big[\mathbf1_{\{S_j\ge-z\}}e^{c|x_{j+v}|}\big]
                    \le C(1+z)^d f_j
                       \qquad(j\ge0,\ z\ge0).}
 \tag{BordePonderado}
$$
El costo $C(1+z)^d\epsilon$ vale también en la recta ordinaria de pendiente $s$ con sus sufijos. En particular se quita el logaritmo de (EmpateReflejado) de [cola independiente](cola_independiente.md) §8.1 y los de (BordePorOlvidos) de [grupos de exclusión](grupos_exclusion.md) §9.

### 3.1. El costo de una victoria estricta

Definimos $\beta=c_s$ y $d_*=F_\beta(l)-F_\beta(s)\asymp\epsilon^2$, donde $F_\beta(r)=v(r)-\beta r$. Se tiene
$$
              \mathbb E P_j\le C f_j .
$$
En la pared sin cobro vertical es (PendienteContacto) de §9 de esa nota con la comparación ordinaria. Explicamos por qué se mantiene en la pared con cobro. En la recta ordinaria $\mathbb E P_j=\epsilon$ por estacionariedad espacial de los incrementos de los puntajes y la integrabilidad de $M_j-g_j-a_j$. 
El orden de los sufijos en ambas leyes de pared implica que $\mathbb E P_j$ es no decreciente en $j$ y no mayor que esa media ordinaria. Se usa que $P_j$ aumenta en los gradientes directos del sufijo.

Para la pared con cobro vertical, la pérdida del máximo en el tiempo se da sólo en olvidos y tiene intensidad media $d_*$ por (SoloOlvidos) de [frontera crítica](frontera_critica.md) §14.6. Si agregamos $h$ olvidos en una ventana temporal pasada, en las filas que continúan en ambos dominios las alturas del directo modificado quedan por debajo o iguales a las ordinarias de pared, entendiendo el orden con ancla común en el instante inicial. En efecto sólo se eliminan orígenes y las marcas que se vuelven propias de la pared conservan únicamente la alternativa de permanencia vertical. Con las mismas máscaras en ambos ambientes esto da $M_0-M_h$ a tiempo terminal menor o igual que la pérdida total en la ventana modificada.

El resto de (OlvidosExtra) §§9.2–3 de [grupos de exclusión](grupos_exclusion.md) se aplica sin cambio. Precisamos los dos puntos probabilísticos. Para duraciones $u_k=2^k h^2/\beta$ se elige el primer $k$ con conteo $n_k\le\beta u_k(1+y/h)$, promediando $y$ en $[1,2]$. Tras agregar $h$ tiempos uniformes en esa ventana la densidad restringida a esa elección está acotada por $e^3$ y el soporte cumple los fracasos de los conteos más recientes y $n_k\le\beta u_k(1+y/h)+h$, ahora en los datos de salida. La multiplicidad de esos soportes integrada en $y$ es $\le3$ por (MultiplicidadOlvidos). Además si se considera la pérdida en edades $(u_{a-1},u_a]$ con $a\ge1$, un horizonte que la incluya necesita $n_{a-1}>\beta u_{a-1}(1+1/h)$ en esos mismos datos. La pérdida en la franja es independiente de esos olvidos recientes, pues la máscara no usa olvidos y el directo sólo necesita los anteriores al fin de la franja. La probabilidad del exceso es $\le e^{-c 2^{a-1}}$. Así la media de $M_0-M_h$ es a lo sumo
$$
              3e^3d_*\Big(u_0+\sum_{a\ge1}u_a e^{-c2^{a-1}}\Big)
                      \le C\epsilon^2 h^2 .
$$
Por monotonía de las medias de $P_j$ y $h=2(j+1)$ queda la cota anunciada.

### 3.2. De las victorias estrictas a los casi ganadores

Aplicamos (PremioPonderado) al sufijo desde $j$, con $2<m<d/(2\gamma_0)$ y pesos centrados en $j$. El último ganador en $j+k$ exige $P_{j+k}\ge1$ por integralidad. En consecuencia, al integrar en el directo,
$$
    \mathbb E\sum_{k\ge0}(1+k)^{-m}\pi_{j+k}
          \le \sum_{k\ge0}(1+k)^{-m}\mathbb E P_{j+k}
          \le C f_j\sum_{k\ge0}(1+k)^{1-m}\le C' f_j ,
$$
donde $\pi$ se refiere a ese sufijo. Para el sitio $j$ el evento $C_j(z)$ es $S_j\ge-z$. Esto demuestra (BordePonderado). En la recta se procede igual con $\mathbb E P_{j+k}=\epsilon$, en cuyo caso basta $d>2\gamma_0$.

### 3.3. El contenido de la cola temporal cerca de cero

En la ley de pared vertical sea $Q_l(G)$ el contenido de [cola independiente](cola_independiente.md) §8.3, de corriente ordinaria independiente frente a la historia de servicio de la fila física cero. Entonces
$$
   \boxed{\displaystyle
        \mathbb P(Q_l(G)\le z)\le C(1+z)^d\epsilon^2,\qquad
                          d>4\gamma_0,\quad z\ge0 .}
 \tag{ContenidoPequeno}
$$

Más precisamente, en estas pendientes,
$$
   \mathbb P(Q_l(G)=0)\asymp\epsilon^2,\qquad
   \mathbb P(S_0>0)\asymp\epsilon^2,\qquad
   \mathbb E P_0^q\asymp_q\epsilon^2\quad(q\ge1).
 \tag{CeroTemporal}
$$

Para la prueba se usa la construcción conjunta del cruce en §8.3 de la nota citada. Allí
$$
             Q_l(G)=(M_1-g_0-a_1)^+,\qquad
             S_0=g_0+b_0-M_1 .
$$
Así para $z\ge0$, $Q_l(G)\le z$ implica $S_0\ge-z$. Esto prueba (ContenidoPequeno). A su vez $S_0>0$ implica $Q_l(G)\le b_0-a_1\le|x_0|$ y siempre $P_0\le(\eta_1)^++|x_0|$ con $\eta_1=g_0-g_1$.

**Un evento local del directo visto en el contacto.** Si $E$ mira sólo los relojes físicos del directo dentro de una caja de tamaño $L\ge1$ hasta el corte, con probabilidad a lo sumo $\delta$, se tiene
$$
       \mathbb P(S_j\ge-z,\ E)
          \le C f_j (1+z)^d(1+L)^{3d}\sqrt\delta .
 \tag{RelojDirectoBorde}
$$
La caja puede tener centro determinista arbitrario. Se aplica el cambio de caja del servicio de [coincidencia de corrientes](coincidencia_corrientes.md) §2.1, aquí con la máscara independiente fija al reemplazar. Precisamos que el mayorante para las modificaciones de alturas de ese apartado se usa simultáneamente en todas las filas, no sólo en la fila cero.

En efecto, con pared final en cero se pueden usar los relojes físicos bilaterales y los olvidos desde el pasado en la construcción de §64.1 de [objetivo.md](objetivo.md). En las cajas anidadas de radios $T_k=2^k\lceil C L+C_0\rceil$, las pruebas de la referencia se hacen en el perfil ordinario de pendiente $s$ que domina los gradientes del semieje. El fallo de índice $k$ depende sólo de relojes en esa caja con probabilidad $\le C_b T_k^{-b}$ a todo orden fijo. Si no hay fallo posterior al índice $k$, reemplazar la caja $k$ por otra de a lo sumo $T_k^3$ marcas cambia cada altura en ella y después en a lo sumo $C T_k^3$ en módulo con ancla anterior común. En particular los crecimientos en las filas de la caja están dominados por los de las rectas ordinarias respectivas hasta que se elimine cada fila. Para éstos la prueba de la referencia usa la oscilación al inicio y la entrada por el lado izquierdo de la caja, comunes a las dos versiones, y las cuentas locales de marcas. La cota en las filas exteriores y al salir de la caja usa contracción de las diferencias de alturas, también al restringir por un olvido. Se conservan los olvidos. Las mismas razones sirven en la pared sin cobros verticales.

Escogemos el último índice de fallo, o cero si no hubo, y reemplazamos la caja de ese índice. El límite de conteo nuevo vale al menos con probabilidad $1/2$ a datos originales fijos. El evento original $S_j\ge-z$ da entonces $S_j\ge-z-C T_k^3$ en la realización cambiada. Para cada índice fijo, esta realización tiene la ley inicial y es independiente de $E$ y del fallo de ese índice después de desechar la restricción de que no haya fallos posteriores. La máscara al corte es independiente de todos los relojes directos anteriores. 
Sumando (BordePonderado) al déficit aumentado con pesos $2\delta$ en el primer índice y $2\min(\delta,C_bT_k^{-b})$ en los demás se obtiene (RelojDirectoBorde), con $b>6d$.

La parte positiva de $\eta_1$ está dominada por la del gradiente ordinario de la misma fila. Como en (GradienteCoincidencia) de esa nota, aplicando (RelojDirectoBorde) a los testigos del gradiente en cajas deterministas resulta
$$
       \mathbb P(S_0\ge0,\ \eta_1>y)\le C\epsilon^2 e^{-c y}.
$$
Se suman los testigos de §1.1 localizados en cajas de tamaño $C L_0^{b+1} y$ para $y$ grande, con costo adicional exponencial por el cono. Con (BordePonderado) para $x_0$ esto implica
$$
       \mathbb E[P_0^q]\le C_q\epsilon^2,\qquad
       \mathbb E[P_0\mathbf1_{\{|x_0|>y\}}]\le C\epsilon^2 e^{-c' y}.
$$
Para la última cota se usa Cauchy con el segundo momento y la probabilidad de $\{S_0>0,|x_0|>y\}$. Por (SoloOlvidos) se tiene $\mathbb E P_0=d_*/\beta\asymp\epsilon^2$ con cobros verticales. Usando integralidad, las cotas de momentos son también inferiores a constantes multiplicativas. Con $b_*$ entero grande fijo, Cauchy da ahora
$$
     \mathbb P(Q_l(G)\le b_*)\ \ge\
        \mathbb P(S_0>0,\ |x_0|\le b_*)\ \ge\ c_*\epsilon^2 .
$$
Esto prueba asimismo el control de la victoria estricta.

**Obtener contenido cero.** Tomamos $0<\delta<1$ suficientemente pequeño fijo. La porción del primer evento donde hay alguna marca del reloj físico cero en $[-\delta,0]$ cuesta $\le C_{b_*}\sqrt\delta\,\epsilon^2$ por (RelojDirectoBorde).
 Por tanto resta probabilidad al menos $c_*\epsilon^2/2$ al exigir que no haya ninguna. Podemos exigir además que el reloj propio de la corriente ordinaria $X_l$ no tenga marcas en las primeras $\delta$ unidades de edad, pagando un factor $e^{-\delta}$. En efecto, dados el servicio, los datos del directo en filas no positivas y los demás datos de $X_l$, la probabilidad del evento $Q_l(G)\le b_*$ al vaciar ese tramo sólo aumenta, pues cada inserción en ese reloj aumenta o conserva $X_l(u)$ para todo $u$. Se usa la independencia de los datos completos de $X_l$ frente a los del servicio y sus filas físicas no positivas, en la representación de cruce. Aquí se ha dejado de exigir $S_0>0$.

En esos datos con ambos tramos vacíos insertamos $b_*$ marcas independientes uniformes en el primero, el de la fila física cero del servicio. La altura en esa fila aumenta al menos en $b_*$ hacia el corte final respecto a la original. En efecto no había otras marcas de esa fila en el intervalo y cada nueva marca cobra al menos uno, tanto siendo interior como siendo la pared. Ningún olvido elimina la fila cero antes del corte. Así $G(u)$ aumenta al menos en $b_*$ para $u\ge\delta$. En $[0,\delta]$ la corriente $X_l$ es nula y el servicio modificado sigue no decreciente. El nuevo contenido es cero. La ley de salida de esta modificación sobre el evento considerado, sin normalizar, tiene densidad a lo sumo $b_*!/\delta^{b_*}$ frente a la original, por las probabilidades de los conteos cero y $b_*$ en el reloj intervenido. Esto completa (CeroTemporal).

**Alcance.** El último resultado controla la masa en el origen de la cola y una cota superior a déficit variable. En la probabilidad de coincidencia de [coincidencia de corrientes](coincidencia_corrientes.md) §1, controla la contribución de la victoria a edad cero para una de las dos corrientes. No controla la suma de las coincidencias a edades positivas arbitrariamente lejanas, ni el costo análogo de (CoincidirEspacial).

