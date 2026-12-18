# Comparación de la etiqueta del contacto entre escalas

Suponemos (CU), con la misma pendiente $\rho$ en un compacto interior para las dos experiencias. Mantenemos las definiciones de [palabra marcada](palabra_marcada.md),
$$
 d\nu_n=M_n^{-1}I_{0,n}\,d\lambda,\quad
 M_n=v/2+D_n,\quad Z=B_{0,n}/(2 I_{0,n}),\qquad
             \mathbb E_{\nu_n}Z=v/(2M_n).
$$
Bajo la probabilidad $\nu_n$ se tiene $0\le Z\le1$, y tanto $M_n$ como su inversa están acotados uniformemente. En la expresión de $M_n$, $D_n$ es el de [varianza](varianza.md), sin relación con la pérdida $D(t)$ de [cambio de destino](cambio_destino.md).

## 1. Datos revelados y masas de las celdas

Usamos la partición y cajas $U_C$ de [datos exteriores §1](datos_exteriores.md) con los parámetros de [empalme](empalme.md). Para una celda determinista $C$ al índice $j$ la masa exterior es
$$
 m_C=\int\mathbb E\left[\sum_{i:(i,t)\in C} I_{0,n}(i,t)
                                \ \bigg|\ \mathcal O_C\right] dt .
$$
Aquí se entiende $(i,t)\in C$ en la convención de las coordenadas transversales y la integral se limita a $t<0$. La esperanza usa la ley ordinaria y las versiones naturales dadas por relleno independiente. Se tiene $\sum_C\mathbb E m_C=M_n$ en cada nivel. El dato $G_j$ de $\nu_n$ consiste en la celda del punto marcado y los relojes exteriores a su caja. Al reducir $j$ los datos se refinan. La ley del dato se obtiene multiplicando, para cada celda, la ley ordinaria del exterior por $m_C/M_n$. Dado el dato, la ley del interior con marca es el relleno ordinario con conteo y Lebesgue en la celda, ponderado por $I_{0,n}/m_C$. Sólo usamos masas finitas positivas. Los espacios de puntos de Poisson localmente finitos y los espacios de datos son borelianos estándar. Estas desintegraciones también se siguen directamente por Tonelli y producto. Se escribe
$$
           g_j(G_j)=\mathbb E_{\nu_n}(Z\mid G_j).
$$

**Masa grande.** Para $N=\log_2 n$, $j\in\mathcal J$, todo $p>0$ y cada $\gamma>0$ fijo,
$$
              \nu_n\{m_{C_j}>N^\gamma\}\le C_{K,p,\gamma}N^{-p},
 \tag{Masa}
$$
donde $C_j$ es la celda del dato. Es importante que el muestreo de esa celda está sesgado por su masa.

Damos la extensión necesaria de (PerfilPeso) de [contactos §5](contactos.md). Para cada celda sea $A_C$ un evento de su exterior. Si $l\ge2$ es entero, suficientemente grande y $l^{30000}=o(R)$ en las escalas consideradas, se tiene
$$
          \nu_n\{A_{C_j}\}
             \le C_K l^{90000}\mathbb P\left(\bigcup_C A_C\right)
                      +C_{K,q}l^{-q}\qquad(q>0).
 \tag{ExteriorPeso}
$$
En efecto, con horizonte truncado se eliminan los puntos con $m_i>l$ en la notación de [contactos §1](contactos.md) para los dos gradientes locales, usando (Peso). Para el resto se acota $I\le l^2$ y se usa la prueba de (AristaCercana) de [Objetivo 1 §§81–82](../prueba_objetivo.md) con déficit $z=l$. En la comparación de §81.2 se añade sólo en la banda de la arista. En la comparación de §81.4 realizada en el fondo de la lista de Mecke se altera sólo la región $\mathcal R_\pi$. Ambas modificaciones están en las últimas $O_K((1+l)^{28800})$ unidades antes del corte y a distancia a lo sumo $O_K((1+l)^{28800})$ de su fila. Es consecuencia de (EscalasArista), con $r=r_0\lceil1+l\rceil$ en la notación de esa nota. Para toda arista en $C$ esas regiones quedan dentro de $U_C$, porque hay margen temporal de orden $S$ y espacial de orden $R$ incluso en el borde de la celda. La lista de Mecke $\pi$ puede tener puntos arbitrariamente lejos. Se reinserta idéntica en ambos ambientes, incluidos esos puntos exteriores. Sólo se modifica el fondo en $\mathcal R_\pi\subset U_C$. Por tanto se conserva el indicador **de esa celda** exactamente.

En particular, en §81.4 el acoplamiento de [contactos §5](contactos.md) tiene $F_0=F_+$ para la prueba $\mathbf1_{A_C}$, y se puede multiplicar la comparación de masas por ese indicador en ambas configuraciones. En §81.5 no hace falta introducir ninguna prueba adicional en Harris. Allí y en los errores absolutos se descarta el indicador por la cota uno. Las masas de los errores siguen siendo $O_{K,q}(l^{-q})$ para cada $q$, pues ya se dispone de (AristaCercana). En la cuenta final de §81.8 para los cortes restantes se usa el mayorante común $\mathbf1_{\cup_C A_C}$ y el tope por realización $C_K(1+l)^{28960}$. Se quita el horizonte por monotonía. Esto da (ExteriorPeso) incluso con la potencia holgada escrita allí. No se multiplicó (ExteriorArista) ya integrado por una variable arbitraria.

Se toma $A_C=\{m_C>N^\gamma\}$. La unión cuesta $\le C_K N^{-\gamma}$. Tomando $l=\lceil N^{\gamma/180000}\rceil$, (ExteriorPeso) da en principio sólo una potencia. Para obtener todas las potencias se aplica el mismo razonamiento al **pago de masa en la unión** como se precisa a continuación.


En efecto
$$
  \mathbb P\left(\bigcup_C A_C\right)
     \le N^{-\gamma}\sum_C\mathbb E[m_C\mathbf1_{A_C}]
     =N^{-\gamma}M_n\,\nu_n\{A_{C_j}\}.
$$
Con la elección anterior de $l$, el término de (ExteriorPeso) que contiene esa misma probabilidad marcada se absorbe por la izquierda. Eligiendo $q$ suficientemente grande resulta (Masa).


## 2. Costo de una hija irregular

Para $k=\lceil N^{1/3}\rceil$ ponemos $q=8^{-k}$ y consultamos $j$ y $j-k$ dentro del rango de escalas. La hija es la celda del nivel $j-k$ que contiene el punto. Se verifica $S^{-1/3}\le q^{1/4}$ y $q S\to\infty$. Definimos el fallo $F_j$ de (HijaSup) o (HijaInf) en [empalme §2](empalme.md) para esa hija, usando los relojes de la configuración sin las marcas de prueba. El fallo se define para todas las hijas, sin exigir que sigan conteniendo una separación tras el nuevo relleno. Para todo $b_0>0$ fijo
$$
        \nu_n\{m_{C_j}\ge b_0,\ F_j\}=O_{K,b_0,p}(N^{-p})
                    \qquad(p>0).
 \tag{FalloHija}
$$

Para una celda madre fija $C$ y una hija fija $D$ en ese nivel, ensayamos en la losa temporal de $U_D$ una prueba usando **sólo** los relojes de allí con $|x|\le2$ en coordenadas de la madre. Pedimos las siguientes propiedades reforzadas.

* Para todas las trayectorias de todos los subintervalos de esa losa contenidas en $|x|\le2$, (HijaSup) con término positivo $q^{1/8}/10$ y el mismo $k_1$.
* En todo subintervalo y hacia toda posición final con $|x|\le1$ hay un camino contenido en $|x|\le2$ con pérdida $\le q^{1/8}/10$ y oscilación $\le q^{1/4}/10$.

Se incluyen posiciones a ambos lados de las épocas de marca. El fallo cuesta $O_h(q^h)$ para cada $h>0$ bajo la ley ordinaria. Basta aplicar [coronas §1](coronas.md) a una losa de duración $4q S$, con la misma característica de referencia. En unidades de la madre y con $|x|\le 2$ el error es a lo sumo
$$
        C V\,q^{1/3-2\xi/3}
$$
y la penalización de la oscilación en (Trayecto) es al menos $k' q^{-1/3}$. Elegimos $k_1\le k'$ al formular las pruebas. En (Enlace) la oscilación del camino construido es a lo sumo $C V q^{2/3-2\xi/3}$. En ambos casos basta $V\le q^{-1/16}$ y $n$ grande. Para el segundo requisito esto asegura la permanencia en la región permitida. Así la probabilidad se estima en una losa completa pero el evento mismo usa sólo los relojes indicados. Esa región está dentro de $U_C$.


Si se borran de esa realización reforzada cualesquiera marcas en un intervalo de longitud física $\le1$ se mantienen (HijaSup) y (HijaInf) sin el refuerzo. La cota superior se conserva por inclusión de trayectorias con sus cobros. Para llegar a un sitio de salida en $|x|\le1/2$ se recorre hacia atrás el intervalo posterior al borrado con el segundo requisito, se conecta verticalmente al otro lado del intervalo borrado y se aplica el mismo requisito al tramo anterior, cuando exista. Los dos desplazamientos acumulados más el costo de la vertical quedan dentro de las tolerancias, pues $1/B\le q^{1/4}$ y $1/R\le q^{1/2}$. Se permite que el intervalo corte el borde de la losa. El resto del borrado fuera de la región de prueba no interviene.

Por ello se puede usar (Palabra) con
$l=\lceil N^{1/8}\rceil$, $\tau=\exp(-N^{1/8})$ para transferir el evento $E$ de que la madre del punto marcado tenga $m_{C_j}\ge b_0$ y falle la prueba ordinaria de su hija marcada ($F_j$). Como evento $A$ en la configuración aumentada tomamos la unión sobre todas las madres $C$ con $m_C\ge b_0$ de los fallos de la prueba reforzada en alguna de sus hijas. La palabra del punto marcado queda en $U_C$ de manera que $m_C$ no cambia. Si fallaba la prueba ordinaria de la hija, en el ambiente con la palabra no puede satisfacerse la reforzada para esa misma hija, por el argumento de borrado. Aquí no se exige que la separación misma se siga encontrando en la hija. La probabilidad ordinaria de la unión sobre madres e hijas es a lo sumo
$$
     C_h q^{h-5/3}\sum_C\mathbb P(m_C\ge b_0)
             \le C_h q^{h-5/3} M_n/b_0 .
$$
Se usó que son $q^{-5/3}$ celdas hijas por madre y que la prueba local reforzada de cada hija es independiente de $\mathcal O_C$. La densidad en (Palabra) es a lo sumo $\exp(O(N^{1/4}))$, absorbida por la cota anterior con $h>5/3$. Los términos restantes son menores que toda potencia inversa de $N$. Esto demuestra (FalloHija).


## 3. Una transición con probabilidad positiva de éxito

Dados dos datos al índice $j$, con la misma pendiente y tamaños de destino $n,n'$ tales que $n\le n'\le2n$, supongamos que ambos pasan la condición exterior de [empalme](empalme.md). A todos los efectos se usa $N=\log_2 n$ para las dos experiencias. Podemos trabajar en el rango común de índices, pues el desplazamiento de los extremos del rango es acotado. La prueba de §2 vale para las dos con el mismo $k$.

Denotamos por $\Pi_1,\Pi_2$ las probabilidades de transición a los datos del nivel $j-k$ dadas las madres, bajo las respectivas leyes marcadas. Para una madre $C$ fija de masa $m_C>0$, la transición tiene sobre cada hija $D\subset C$ la expresión
$$
             \frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}
$$
en los relojes ordinarios recién revelados, manteniendo el exterior anterior. Se suma sobre todas las hijas y la normalización vale por Tonelli y la partición de la celda. Conocido el dato hijo, el relleno con punto en $D$ usa $I/m_D$ respecto del Poisson fresco, Lebesgue y el conteo en $D$.

Si las masas maternas son $m_1,m_2$, hay una medida conjunta de masa al menos
$$
                     \frac{p_*}{2\max(m_1,m_2)}
 \tag{Porcion}
$$
con marginales dominadas por $\Pi_1,\Pi_2$, sobre la que los promedios condicionales de la etiqueta en los datos hijos cumplen
$$
        |g_{j-k}^{(1)}-g_{j-k}^{(2)}|\le r_1+r_2,\qquad
           r_i=\nu^{(i)}(F_j\mid G_{j-k}^{(i)}).
 \tag{Proximidad}
$$
En particular $m_i\ge p_*/2$ en cada tal pareja de madres. Las afirmaciones se entienden para los exteriores en los conjuntos de probabilidad plena en los que las desintegraciones son válidas.

**Construcción.** Hacemos en las madres el acoplamiento de rellenos **ordinarios** de [empalme §1](empalme.md). En el éxito guardamos la hija que contiene el punto de separación común y los relojes exteriores a esa hija en cada versión. El punto es $(i,t)$ para la separación en la marca de $i+1$. Esa marca cae dentro de $U_D$ de la hija $D$ para $n$ grande, incluso si el punto está en el borde de $D$. Los dos datos hijos usan la misma posición relativa de celda por el alineamiento exacto de la partición. La medida de esos dos datos, restringida al éxito y sin normalizar, tiene masa al menos $p_*$.

Para cualquier test no negativo del dato hijo, en cada marginal la integral es a lo sumo la esperanza ordinaria en la madre de la suma del test para las separaciones en su celda. Por [inversa](inversa.md), (SeparacionInterior), ésta se acota por $2m_i$ veces la integral del test respecto de $\Pi_i$. En efecto borrar la marca no cambia los relojes exteriores a la caja hija consultada por el test. También da $m_i\ge p_*/2$. Dividimos la submedida conjunta por $2\max(m_1,m_2)$, lo que da (Porcion). No invocamos una cota de densidad para la marca observada en el interior de la hija.

**Comparación de las leyes restantes.** Dado un par de datos hijos obtenido en el éxito, se rellenan sus cajas con **los mismos** relojes frescos ordinarios, para comparar las medidas antes de ponderar. En la parte $|x|\le2$ de la losa temporal de la hija, el exterior que se conservó en esa losa ya era común. La prueba de §2 toma por tanto el mismo valor. Sobre el conjunto en que no falla, por (Coincidencia) y por el traslado entre celdas, coinciden las masas no normalizadas de las integrales de $I$ y de $IZ=B_{ab}/2$ sobre las celdas hijas. El relleno usado al producir la separación del éxito sólo proporciona la garantía determinista para cambios en esa caja. No se condiciona el nuevo relleno en esa separación. Formalmente se integra la garantía para cada realización que dio el éxito, y las integrales resultantes son funciones de los dos datos hijos.

Al normalizar, las partes buenas tienen la misma media de $Z$ si su masa es positiva, y en la ley de cada hijo ha quedado una parte mala de probabilidad $r_i$. Puesto que $0\le Z\le1$, se obtiene (Proximidad), trivial si la masa buena común es cero. Las marginales dominadas aseguran que las masas de los hijos son positivas y finitas casi seguramente para la submedida.

Se completa la submedida hasta un acoplamiento de las dos transiciones por producto normalizado de los restos si éstos tienen masa positiva. Se distingue con un indicador cuál de las dos partes se usó. Todas las elecciones de mallas y de sucesos locales son finitas o numerables con orden prefijado. Las integrales de rellenos, comparaciones y restricciones de la construcción son medibles en los exteriores. Se obtiene así un núcleo de transición conjunto. El indicador de éxito sólo decide si se detiene la comparación. No se afirma que después de exigir fracaso cada marginal tenga todavía su ley de transición original.


## 4. Repetir sobre las escalas

Tomamos $\eta<1/1000$ en la condición de frecuencia del empalme, $j_0=\lfloor(2/5)N/3\rfloor$ y $j_1=\lceil (N+1)/(4\cdot3)\rceil$. Para $n$ suficientemente grande ambos pertenecen al rango común y $j_0-j_1=N/20+O(1)$. El dato se llama admisible si cumple el requisito exterior del empalme y $m_{C_j}\le N^{1/4}$. Por (Masa) y la frecuencia exterior, para cada una de las leyes marcadas hay a lo sumo $2\eta N$ índices no admisibles salvo probabilidad $O_p(N^{-p})$ para todo $p>0$. Se puede usar el mismo umbral $N^{1/4}$ en ambos tamaños por el mismo cálculo de (Masa) o tomando una potencia ligeramente menor en el segundo.

Comenzamos con datos independientes de las dos leyes al nivel $j_0$. Para cada par de datos al índice actual $j$, mientras $j-j_1\ge k$, se hace lo siguiente.

* Si falla la admisibilidad de al menos uno, bajamos un solo índice con las dos transiciones independientes.
* Si son admisibles ambos, hacemos el intento de §3 a $j-k$. Detenemos la comparación en el nuevo índice si se usó la parte de éxito. En los demás casos continuamos desde el nuevo par.

Si no se puede seguir detenemos la comparación. Denotamos por $J$ el nivel de parada. Condicionalmente en la historia conjunta previa a cada paso, y antes de mirar el indicador del paso, la ley marginal del nuevo dato es la verdadera transición de cada uno a la distancia elegida. En particular las dos medias condicionales $g_j$ observadas al final de cada paso son martingalas acotadas en el número de pasos, aun conservando en la historia los indicadores ya revelados.

Justificamos también el uso de las frecuencias y de (FalloHija) en esta exploración. Después de parar podemos completar hasta $j_1$ con las dos transiciones verdaderas. El dato final de cada marginal tiene su ley prescrita. En efecto, para cualquier función acotada del dato de $j_1$ su esperanza condicional según la ley original en cada dato $G_j$ es una martingala en los pasos de la exploración conjunta, por la propiedad marginal anterior y la torre. Aplicamos parada acotada a la exploración completada. Además ese dato final determina todos sus datos de índices superiores por restricción. En particular la lista completa de cada marginal, incluidos los índices saltados, tiene su ley original y los datos visitados coinciden con los de esa lista. Esto evita un sesgo por el número de pasos o por los fracasos.

En el evento de ambas frecuencias, si no se logró éxito se debieron hacer al menos
$$
                 \frac{j_0-j_1-k-4\eta N}{k}\ \ge c_0 N^{2/3}
$$
intentos. Cada intento, dada la historia que lo inicia, tiene probabilidad de éxito al menos $p_*/(2N^{1/4})$ por (Porcion). Por la torre sobre los instantes de intento, el costo de completar esa cantidad sin éxito es a lo sumo $\exp(-c_1 N^{5/12})$. Se suman aparte los fallos de frecuencia. En particular no se condicionó un intento en la frecuencia futura.

En éxito, la esperanza del costo de (Proximidad) es a lo sumo
$$
  \sum_{j=j_1+k}^{j_0}\sum_{i=1,2}
       \mathbb E_{\nu^{(i)}}\left[
           \mathbf1_{\{m_{C_j}\ge p_*/2\}}\,
                  \nu^{(i)}(F_j\mid G_{j-k})\right] .
$$
En efecto para tener éxito en ese salto se necesita la cota inferior de la masa materna. Se descarta el resto del evento y se usa la ley de cada lista completada. La condición de la masa se lee en el dato hijo y la torre y (FalloHija) acotan la suma por $O_p(N^{-p})$ para cada $p$. En la falta de éxito la diferencia es a lo sumo uno. Finalmente, por la martingala de las medias condicionales y Jensen,
$$
 \mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
    \le\mathbb E|g_J^{(1)}-g_J^{(2)}|\le C_{K,p}N^{-p}.
 \tag{Etiqueta}
$$
La esperanza izquierda usa datos iniciales independientes. Tomando primero las medias y luego dos veces la misma experiencia, se concluye, para $n\le n'\le 2n$,
$$
 \boxed{\displaystyle
  |M_n-M_{n'}|+
   \mathbb E_{\nu_n}|g_{j_0}-v/(2M_n)|
        \le C_{K,p}(\log n)^{-p}.}
 \tag{Comparar}
$$
Se usó la cota superior uniforme de $M_n$ y $v\ge1$ al pasar de las medias a las masas.

## 5. La prueba de un perfil a escala difusiva

Consideramos una función acotada por uno de un número fijo de diferencias de alturas en el presente, centradas, divididas por $\sqrt n$ y luego evaluadas por una función Lipschitz de constante acotada. Denotamos el test por $\Phi$. Las posiciones pueden ser cualesquiera filas deterministas en un radio $A n$, con $A$ fijo. Bajo $\nu_n$ hay una aproximación $\widehat\Phi$ acotada por uno, medible en $G_{j_0}$, tal que para todo $p>0$
$$
               \mathbb E_{\nu_n}|\Phi-\widehat\Phi|
                                 \le C_{K,p,A,\Phi}(\log n)^{-p}.
 \tag{TestExterior}
$$
La constante puede tomarse uniforme en el número prefijado de filas y la cota de Lipschitz.

Para verlo, por (RangoMarca) nos restringimos a tiempos de antigüedad entre $n$ y $n^2$, y coordenadas transversales del punto de módulo $\le n^{3/2}$, pagando el error indicado. Las celdas pertinentes de $j_0$ son una lista de tamaño polinómico, con corte superior anterior al presente y duración entre ambos cortes $4S=O_K(n^{2/5})$. En cada una calculamos $\widehat\Phi$ con la entrada en el corte inferior, **omitiendo todos los relojes** entre los dos cortes a lo ancho de la recta y continuando con los ordinarios desde el superior. Esto se calcula con el exterior. Fuera de la lista se usa cero.

Para cada celda determinista de la lista, la probabilidad ordinaria de que el cono hacia atrás de alguna posición consultada en el presente rebase el radio $n^4$ al corte superior tiene caída más rápida que toda potencia por la cola de la cadena de primeras llegadas. Por otra parte, simultáneamente en todas las celdas y sitios de ese radio, los aumentos de altura sin centrar entre los cortes son $\le n^{9/20}$ salvo el mismo tipo de fallo. Una comprobación usa la norma de orden arbitrario del aumento de una altura de equilibrio en cualquier duración $t$, acotada por $C_p t$ para $t\ge1$ por estacionariedad y desigualdad triangular sobre unidades. En una unidad el momento es finito por [F] o directamente por la cuenta de palabras y los momentos de los gradientes en la entrada. Se aplica Markov a orden suficientemente grande y se une sobre la lista polinómica.

El fallo para la celda marcada se transfiere por (Palabra) a costo menor que cualquier potencia inversa de $\log n$. En efecto el cono posterior no cambia al añadir la palabra en esa celda y los aumentos entre cortes sólo pueden crecer. Se usa como suceso ordinario la unión sobre las celdas de la lista. En el complemento la contracción para el cálculo en cada cono da error $O(n^{-1/20})$ en los argumentos reescalados, lo que prueba (TestExterior).

De (Comparar), (TestExterior) y $0\le Z\le1$ resulta
$$
          |\operatorname{Cov}_{\nu_n}(Z,\Phi)|
                         \le C_{K,p,A,\Phi}(\log n)^{-p}.
$$
Por (UnidadTest) en [contactos §4](contactos.md), para esas pruebas
$$
 \boxed{\displaystyle
 \left|\int I_{0,n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                    \le C_{K,p,A,\Phi}(\log n)^{-p}.}
 \tag{Factorizar}
$$
En efecto $2M_n\mathbb E_{\nu_n}Z\Phi=\int B_{0,n}\Phi\,d\lambda
=v\mathbb E\Phi+O(n^{-1/2})$ y $2M_n\mathbb E_{\nu_n}Z=v$. A la derecha de (Factorizar) la esperanza del perfil inicial es la ordinaria. Las dos fórmulas se aplican también por traslación espacial y para longitudes y normalizaciones comparables, ajustando el compacto de posiciones y la constante de Lipschitz.

