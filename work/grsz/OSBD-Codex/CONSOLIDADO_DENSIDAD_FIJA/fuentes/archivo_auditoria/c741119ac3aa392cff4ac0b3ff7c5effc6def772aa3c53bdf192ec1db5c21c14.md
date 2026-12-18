# Regularidad condicional de las alturas del paisaje y límite en cajas decrecientes

## 1. Enunciado

Adoptamos los intervalos $[u_i,v_i]$, $1\le i\le m$, la ventana $\mathcal K$, los indicadores $a_i$, la aplicación $Az=\sum_i a_i z_i$ y el exterior $O$ de [N377](alturas_simultaneas.md). Los extremos temporales de las consultas quedan separados de esos intervalos. Sea $P:\mathbb R^m\to\mathbb R^k$ una matriz de rango $k\ge1$. Para dos observaciones borelianas $X$ con valores en $\mathbb R^k$ e $Y$ con valores en un espacio boreliano estándar, pedimos
$$
      X(f+Az,o)=X(f,o)+P z,\qquad
      Y(f+Az,o)=Y(f,o)
        \quad(z\in\mathbb R^m)
      \tag{Equivarianza temporal}
$$
para todo campo $f$ y exterior $o$. No exigimos continuidad de estas observaciones. Las evaluamos en $(R|_{\mathcal K},O)$, donde $R$ es el paisaje dirigido estándar. El condicionamiento puede incluir la forma del campo después de retirar las direcciones trasladadas.

**Teorema.** Con $\phi_Y(\xi)=\mathbb E[\exp(i\langle\xi,X\rangle)\mid Y]$ definida por la ley condicional regular,
$$
                  \mathbb E|\phi_Y(\xi)|
                      \le C\exp(-c|\xi|^{3/13})
                         \qquad(\xi\in\mathbb R^k).
               \tag{Fourier condicional}
$$


La ley condicional admite casi seguramente una densidad $p_Y$ infinitamente derivable. Para cada $1\le p<\infty$ hay una variable $W_p(Y)$ no negativa de norma $p$ finita y una constante $C_p$ tales que, simultáneamente para todo multiíndice $\alpha$,
$$
            \|\partial^\alpha p_Y\|_\infty
                  \le W_p(Y) C_p^{|\alpha|} (|\alpha|!)^{13/3}.
                \tag{Derivadas}
$$
Las constantes y las cotas de los respectivos momentos pueden elegirse uniformes en las condiciones de N377 §1 con $\inf_{|\xi|=1}|P^\top \xi|$ separado de cero. No afirmamos optimalidad del orden de Gevrey. La prueba usa diferencias de cualquier orden en subintervalos que afectan las mismas observaciones. Para controlar las constantes hay que estimar la salida de una caja sin cobrar por el número de subintervalos.

## 2. Salida en cualquier tiempo interior

En un compacto de consultas y con $\epsilon>0$ fijo,
$$
 \begin{aligned}
 \mathbb P\{\exists (x,s;y,t)\in\mathcal K,\ s+\epsilon\le w\le t-\epsilon,
        \ |z|\ge D:\\
              R(x,s;z,w)+R(z,w;y,t)\ge R(x,s;y,t)\}
                 \le C e^{-c D^3},\qquad D\ge1.
 \end{aligned}
 \tag{Salida interior}
$$
Ésta es una cota para la existencia de un punto de paso, sin elegir una geodésica particular. La igualdad reemplaza a la desigualdad por composición. Los sucesos son medibles por continuidad y agotamiento por compactos.


En una corona $B\le |z|\le2B$ con $B$ suficientemente grande, las dos parábolas pierden al menos $cB^2$ respecto de la conexión directa porque las posiciones iniciales y finales y las duraciones están acotadas. Alguno de los tres términos compensados
$$
                K(x,s;y,t)=R(x,s;y,t)+\frac{(x-y)^2}{t-s}
$$
debe tener módulo al menos $c_1 B^2$ en la correspondiente consulta.

Para el directo, [Dauvergne, Ortmann y Virág v7, DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58), en una caja fija y duraciones separadas de cero da costo $Ce^{-c B^3}$. Para cubrir los otros dos, tomemos genéricamente una consulta $(x',s';y',t')$ con extremos de módulo a lo sumo $C B$, tiempos en la caja fija y $t'-s'\ge\epsilon$. Escogemos enteros $a,b$ redondeando primero $(x'-y')/(t'-s')$ a $b$ y después $-x'-bs'$ a $a$. Así
$$
   |a|+|b|\le C_\epsilon B,\qquad
   |x'+a+b s'|+|y'+a+b t'|\le C .
$$
Por [DOV, lema 10.2, partes 2 y 4](https://arxiv.org/pdf/1812.00309v7#page=54) el proceso compensado conserva su ley bajo cada una de estas transformaciones deterministas. Para cada par se aplica la misma cota en una caja fija. Se unen $O_\epsilon(B^2)$ eventos y se suman las coronas $B=2^j D$. Se absorbe el costo polinómico disminuyendo $c$. Resulta (Salida interior).


## 3. Diferencias de orden arbitrario en la misma dirección

Fijamos $i$ y un entero $N\ge1$. Probamos para todo test boreliano $|g|\le1$ la cota
$$
        |\mathbb E[(\Delta_i^h)^N g(R|_{\mathcal K},O)]|
                \le (C |h| N^{13/3})^N.
           \tag{Repetición}
$$
Dividimos $[u_i,v_i]$ en $N$ partes iguales y tomamos el tercio medio cerrado de cada parte. Quedan $N$ losas de duración $d=(v_i-u_i)/(3N)$ con huecos positivos. Cada una actúa sobre la ventana con el mismo indicador $a_i$. El exterior $O$ se obtiene por restricción del nuevo exterior, el cual contiene la información de todos los huecos. Para $h>0$, $h\le d^{1/3}$ repetimos la demostración de N377 §§2–3 con los cambios siguientes.

**Suceso de comparación.** Comparando las cajas de radios $D$ y $2D$ en unidades físicas, para las aproximaciones independientes indexadas por $n$ usamos
$$
  E_n=\{\exists q,z,\ D\le\|z\|_\infty\le 2D,\
                                H^n(q,z)=Z_{2D}^n(q)\}.
$$
Es la presencia de un maximizador de la caja grande en la corona para alguna consulta que atraviesa las losas. Este suceso se conserva al trasladar la hoja finita en cada coordenada. Fuera de él las dos versiones coinciden. Es una condición cerrada en los campos continuos de los datos, tomando el máximo sobre un compacto. Se mantienen $D,N$ fijos al pasar a límite superior en $n$.


En el límite, si hay tal maximizador, hay también algún máximo **sin recorte** con una coordenada de módulo al menos $D$. En efecto, si la restricción a la caja grande deja el valor intacto, el maximizador considerado ya sirve. Si cambia el valor, todo máximo sin recorte tiene que salir de la caja grande. La existencia de ese máximo para cada $N$ fijo está justificada en N377 §3. Por composición en las dos partes a ambos lados de la coordenada lejana se obtiene la igualdad de (Salida interior). Todos los cortes considerados están a distancia al menos $\epsilon>0$ de los dos tiempos extremos, con $\epsilon$ independiente de $N$. Por Portmanteau resulta
$$
                  \limsup_n\mathbb P(E_n)\le C e^{-cD^3}
$$
con las mismas constantes. No se ha usado el valor de un competidor que pase por cero en todos los cortes, pues su premio podría deteriorarse al crecer $N$.

**Costo del cambio.** En cada uno de los $N$ factores de (Pérdida conjunta) se aplica (Pérdida cuadrática) de N377 en un cuadrado de radio $\max(1,2D d^{-2/3})$ y con incremento $h d^{-1/3}$. Se obtiene por factor
$$
       C\max(1,2D d^{-2/3})^4 h d^{-1/3}\le C' D^4 h N^3.
$$
Aquí se usó la constante absoluta de la estimación en la hoja normalizada, antes de sumar cajas. El producto, el factor $2^N$ y el costo de $E_n$ dan
$$
       (C'')^N D^{4N} h^N N^{3N}e^{-c' D^3}
$$
para la resta entre los dos recortes en tests continuos de norma uno. En radio uno usamos el suceso seguro y aumentamos $C''$ para incluir el caso inicial.


**Suma.** El máximo de $D^{4N}e^{-c'D^3/2}$ para $D>0$ es a lo sumo $(C_1 N)^{4N/3}$ y $\sum_{j\ge0}e^{-c'2^{3j}/2}$ es finita. Esto da (Repetición) sumando en radios diádicos y usando la regularidad de las medidas como en N377. Para pasos negativos se traslada el test. Los pasos grandes se dividen en incrementos iguales en cada operador, sin cambiar la cota. Como alternativa en este último caso basta $2^N$ aumentando $C$.

## 4. Desintegración y transformada de Fourier

Para $\xi\ne0$ se fija $i$ tal que $a=(P^\top \xi)_i$ satisface $|a|\ge c_0|\xi|$. Se aplica (Repetición) con $h=\pi/a$ al test
$$
           g=\operatorname{Re}\big(e^{i\langle\xi,X\rangle}
                       \overline{\operatorname{fase}(\phi_Y(\xi))}\big),
             \qquad \operatorname{fase}(z)=
              \begin{cases} z/|z|&z\ne0,\\ 0&z=0 .\end{cases}
$$
Aquí $\phi_Y$ es función de $Y$ por un núcleo de probabilidad fijado también en los valores excepcionales. Al trasladar, $Y$ no cambia y $g$ se multiplica por $-1$. Luego
$$
        2^N\mathbb E|\phi_Y(\xi)|
                       \le (C N^{13/3}/|\xi|)^N .
$$
Para $|\xi|$ grande se elige $N=\lfloor c_1|\xi|^{3/13}\rfloor$ con $c_1$ suficientemente pequeño y resulta (Fourier condicional). Para los restantes valores usamos $|\phi_Y|\le1$.


Para justificar la inversión, sea $\gamma=3/13$. Para cada $1\le p<\infty$, por $|\phi_Y|\le1$ y la desigualdad integral de Minkowski,
$$
 W_p(Y)=(2\pi)^{-k}\int_{\mathbb R^k}
                          e^{c|\xi|^\gamma/(2p)}|\phi_Y(\xi)|\,d\xi ,
                    \qquad \|W_p\|_p\le C'_p .
$$
Se usa $\|\phi_Y(\xi)\|_p\le C^{1/p}e^{-c|\xi|^\gamma/p}$. Casi seguramente podemos invertir la función característica y diferenciar hasta todo orden bajo el signo integral. Dado que
$$
      \sup_{t\ge0} t^n e^{-c t^\gamma/(2p)}
          =\big(2pn/(e c\gamma)\big)^{n/\gamma}
             \le C_p^n(n!)^{1/\gamma}
               \qquad(n\ge1),
$$
resulta (Derivadas). El factor geométrico puede depender de $p$. En cualquier orden de Gevrey estrictamente mayor que $13/3$ se puede usar una sola variable con todos los momentos finitos, sustituyendo $c|\xi|^\gamma/(2p)$ en la integral por $|\xi|^{\gamma'}$ con $0<\gamma'<\gamma$.


## 5. Cajas decrecientes a densidad fija

Sea un bosque de $k$ aristas en la lista ordenada de tiempos de N377 §5. Para cada arista tomamos un conjunto compacto no vacío de abscisas y destinos en una misma caja acotada y elegimos un funcional real $\Phi_e$, equivariante al sumar una constante y 1-Lipschitz en norma uniforme. El vector $X=(\Phi_e(R_e))_e$ admite una densidad $p_X$ con las cotas deterministas de §4 al tomar $Y$ constante. Son uniformes con tiempos en un compacto y separación mínima entre tiempos distintos, ya que las matrices seleccionadas tienen determinante entero no nulo y dimensiones acotadas. La densidad se toma en su versión continua. También se permite cualquier otra familia de funciones de estas ventanas con constante Lipschitz acotada y la equivariancia de §1, con las correspondientes hipótesis uniformes sobre $P$.

Sea $X_T$ el mismo vector sobre la interpolación de OSBD en el centrado y unidades de [N348](potencia_campo.md) §1. Usamos la ley ordinaria y la uniformidad exterior en el precio determinista en compactos interiores y la fase común determinista. Para $1\le p<\infty$ sea $\rho_p>0$ la correspondiente potencia de N348. Si $0<r\le1$, $b\in\mathbb R^k$ y $Q_r(b)$ es un cubo centrado en $b$ de lado $r$ con caras paralelas a los ejes, entonces para todo $0<\eta\le r/4$,
$$
 \left|r^{-k}\mathbb P(X_T\in Q_r(b))-p_X(b)\right|
        \le C_p\left(r^2+\frac{\eta}{r}
                       +\frac{T^{-p\rho_p}}{r^k\eta^p}\right).
              \tag{Cajas locales}
$$
Se admite cualquier elección de inclusión o exclusión de las caras.


En efecto, el acoplamiento uniforme paga $C_p T^{-p\rho_p}\eta^{-p}$ por norma máxima del error superior a $\eta$, usando la propiedad Lipschitz. Para el resto se compara con los cubos de lados $r+2\eta$ y $r-2\eta$. La diferencia de volúmenes es $O_k(r^{k-1}\eta)$ y la densidad está acotada uniformemente. El promedio de $p_X$ en el cubo original difiere de $p_X(b)$ en $O(r^2)$ por la cota uniforme de las segundas derivadas y la simetría central. Estos tres controles prueban la desigualdad.

Por tanto si
$$
              r\longrightarrow0,\qquad
              r T^{p\rho_p/(p+k)}\longrightarrow\infty ,
$$
el miembro izquierdo de (Cajas locales) tiende a cero uniformemente, aun con centros, posiciones y funcionales que varían de manera determinista según $T$. Se toma $\eta/r=(T^{-p\rho_p}r^{-p-k})^{1/(p+1)}$. Es un error absoluto después de dividir por volumen. No se deduce una estimación relativa cuando la densidad tiende a cero, ni se ha llegado a la escala de la malla de premios.

En la lectura con piso sirve el mismo argumento para funcionales que también están definidos y son Lipschitz en las lecturas acotadas sin interpolar y cuyos eventos son medibles. Para el crudo basta aplicarlo sobre el acceso al compacto, dando a la prueba cualquier decisión medible fuera de él. El costo adicional es a lo sumo $Ce^{-cT}r^{-k}$, absorbible en el último término de (Cajas locales). También se puede condicionar la ley de OSBD al acceso en la familia consultada.


## 6. Medibilidad para familias deterministas

Para evaluaciones puntuales y para supremos o ínfimos con niveles deterministas arbitrarios que produzcan funcionales reales sobre los continuos, los eventos anteriores son medibles en las leyes completadas. También lo son los de (Rectángulos mixtos) de N371 para toda familia determinista. Verificamos el argumento de la [lectura N375 §9](../lecturas/impugnar_losa_traslacion.md).

Con escala, precio y fase fijos, los extremos de las consultas quedan en finitísimas filas. Los caminos sólo avanzan, por lo que basta el intervalo de filas que contiene esos extremos. Tomamos una caja temporal determinista con margen que contenga todos los tiempos de consulta y condicionamos en la palabra de filas de todas las marcas de la caja en orden temporal. Si no hay marcas el asunto es determinista. En otro caso el vector $w$ de $n$ tiempos ordenados tiene densidad sobre un simplex abierto. Para decidir una violación de una restricción en una consulta fija basta conocer la subpalabra en $(Ts,Tt]$. Esto incluye la decisión de acceso. Si ningún tiempo de marca coincide con ninguno de los dos extremos, esa decisión es localmente constante en $w$.

Sea $V$ la reunión de las violaciones y $U$ la reunión abierta obtenida al exigir, para la consulta testigo, que sus extremos estén libres de marcas. Si $w\in V$, la violación de una consulta persiste al desplazar simultáneamente todos los tiempos de marcas una cantidad suficientemente pequeña y positiva **hacia el pasado**. Las marcas inicialmente excluidas siguen fuera y las finales incluidas permanecen dentro. Para esos desplazamientos se pueden excluir todas las coincidencias en la consulta elegida, por finitud. Así
$$
       V\setminus U\ \subset\
        \{w\notin U:\text{ para algún }m\ge1,\ 
           w-[1/j,1/m]\mathbf1\subset U\text{ para todo }j>m\}.
$$


El conjunto de la derecha es boreliano por compacidad de los segmentos. Cada sección sobre una recta paralela a $\mathbf1$ está en los extremos derechos de las componentes de un abierto de la recta. Tiene por tanto a lo sumo una cantidad numerable de puntos. Por Fubini es nulo. Descondicionando sobre las palabras, concluimos para cualquier conjunto determinista de pruebas simultáneas de una coordenada. Para supremos se usa que exceder un nivel es la reunión de las violaciones, y para ínfimos se invierte el signo. Para la interpolación, finitos vértices de valores en conjuntos numerables determinan la restricción al compacto, así que la ley se concentra en un conjunto numerable de funciones y toda decisión sobre ellas es medible. Las familias elegidas por datos externos aleatorios exigen además medibilidad conjunta.

