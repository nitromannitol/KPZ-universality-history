
## Una parte de las transiciones verdaderas

Consideremos dos datos de madres al mismo índice $j$ que satisfagan la condición exterior de (Empalme), en los dos experimentos de tamaños $n,n'$. Usamos $k$ y $j-k$ admisibles para ambos como en (Hija-marcada). Denotamos las masas de las dos madres por $m_1,m_2$ y sus verdaderas transiciones a las hijas por $\Pi_1,\Pi_2$. Construiremos una submedida sobre los dos datos hijos con marginales dominadas por esas transiciones, de masa al menos
$$
                 \frac{p_*}{2\max(m_1,m_2)} .
 \tag{Porción}
$$
En esa submedida se tendrá, para $i=1,2$ y las probabilidades marcadas respectivas,
$$
 \begin{aligned}
           r_i&=\nu^{(i)}(F_j\mid G_{j-k}^{(i)}),\\
           |g_{j-k}^{(1)}-g_{j-k}^{(2)}|&\le r_1+r_2 .
 \end{aligned}
 \tag{Proximidad}
$$
Usamos las versiones por integración en los exteriores de medida plena.

**Dominación.** Hacemos el sorteo acoplado de los rellenos ordinarios de las madres. En el éxito de (Empalme) retenemos en cada versión la hija que contiene la separación y los relojes exteriores a esa hija. Se usa la fila inferior $i$ para la separación en $i+1$. Los dos datos se corresponden por la posición relativa de sus celdas. La medida conjunta restringida al éxito, sin normalizar, tiene masa $\ge p_*$.

Para cada test no negativo $\psi$ del dato hijo en una de las marginales, la integral en esta medida está acotada por la esperanza en el relleno ordinario de la madre de la suma de $\psi$ en las separaciones dentro de su celda. En efecto, omitiendo el éxito se conserva la ley ordinaria **dado el par de exteriores**. Si $D$ es la celda que contiene $(u,i-cu)$, la marca en $i+1$ está en $U_D$ aun para un punto del borde. Retirarla no cambia $\psi(D,\mathcal O_D)$. Aplicamos (Separación-interior) con el exterior materno fijado y obtenemos como mayorante
$$
      2\sum_{D\subset C}
       \int\psi(D,\mathcal O_D)\,m_D\,d\mathbb P_{U_C\setminus U_D}
                       = 2m_C \int\psi\,d\Pi_C .
$$
Se suma en las hijas del nivel consultado. La desigualdad antes de escribir la transición vale también para $\psi=1$ si la masa de una madre fuese cero, caso que queda por eso excluido. Resulta $m_1,m_2\ge p_*/2$. Dividimos la medida conjunta por $2\max(m_1,m_2)$ y obtenemos (Porción) con la dominación pedida. En particular las masas de las hijas son positivas y finitas casi seguramente en esta parte de las transiciones.

**Comparar las etiquetas.** Dados los datos hijos obtenidos en el éxito, hacemos un solo relleno nuevo de las dos hijas por traslación, con ley ordinaria antes de ponderar por contacto. En la losa temporal de la hija y en $|x|\le2$ de la madre, la parte exterior de ese nuevo relleno ya era común. El fallo $F_j$ es por lo tanto el mismo en ambas realizaciones, para cada relleno común. En su complemento coinciden por (Empalme) las dos masas sin normalizar de $I$ y también las de $I Z_*=B_{ab}/2$, por traslación del conteo y del tiempo. La garantía se integra para cada realización que había producido el éxito. Los resultados de la integración son funciones de los datos hijos. No se condiciona el relleno nuevo en producir la separación observada.

Si la masa buena de $I$ es positiva, sea $z$ el cociente común de las integrales buenas de $I Z_*$ e $I$. Cada $g_{j-k}^{(i)}$ es entonces $(1-r_i)z$ más un término en $[0,r_i]$. Difiere de $z$ en a lo sumo $r_i$, lo que prueba (Proximidad). Si esa masa es cero, ambos $r_i$ valen uno y la comparación es inmediata.

Completamos la submedida, digamos de masa $s$, por el producto de los dos restos marginales dividido por $1-s$ si $s<1$. Un indicador distingue la parte de éxito del resto. Se trata de un núcleo medible. Las elecciones de malla, opciones y niveles usan órdenes fijos en conjuntos finitos o numerables, y las probabilidades y restricciones se calculan por integración de los sorteos ordinarios. Los dos hijos tienen las transiciones prescritas al incluir ambas partes. Tras revelar el indicador no se presupone esta propiedad en cada parte.


## Intentos hasta la primera aceptación

Fijamos $\eta<1/1000$ en las pruebas exteriores y usamos
$$
   j_0=\lfloor 2N/5\rfloor,\qquad j_1=\lceil (N+1)/4\rceil,
        \qquad k=\lceil N^{1/5}\rceil,\qquad t_*=N^{3/5}.
$$
Los dos índices extremos están en el rango común para $n$ grande. El dato al nivel $j$ será admisible si cumple las condiciones exteriores y $m_{C_j}\le t_*$. Para cada lista marcada entre esos extremos, salvo probabilidad $C\exp(-d N^{1/5})$ hay a lo sumo $2\eta N$ índices no admisibles. En efecto (Masa-excesiva) da esa cota aun para el fallo en algún índice al sumar sobre $O(N)$ índices y reducir $d$. La conclusión del paso a la marca en las pruebas exteriores da costo $C\exp(-d'\sqrt N)$, con presupuesto de excepciones ajustado para los dos tamaños.

Empezamos con datos **independientes** al nivel $j_0$ según sus leyes marcadas respectivas. Si $j-j_1\ge k$ hacemos lo siguiente.

- Cuando alguno no es admisible bajamos un índice, usando las transiciones verdaderas independientes.
- En otro caso intentamos la transición conjunta a $j-k$ con (Porción). Si se usa la parte de éxito detenemos la comparación al llegar a ese nivel, y si se usa el resto continuamos desde los datos obtenidos.

Si quedan menos de $k$ niveles, detenemos la comparación sin más intentos. Sea $J$ el nivel de parada. Después de parar se pueden completar ambas exploraciones hasta $j_1$ con las transiciones verdaderas.

**Conservación de las leyes.** Dada la historia conjunta antes de cada paso, incluyendo los indicadores anteriores, la distancia del paso está determinada y la ley marginal del nuevo dato es exactamente la verdadera transición a esa distancia, integrando el nuevo indicador. Para cualquier función acotada $\psi$ del dato de una marginal en $j_1$, sea $\psi_j$ su esperanza condicional en $G_j$ en la ley marcada original. Por (Transición-celdas) y la torre, $\psi_j(G_j)$ observado en los pasos de esa marginal es una martingala en la historia conjunta. La torre vale en los datos visitados aun con elección adaptativa del índice. Si un conjunto es nulo en una ley marcada de llegada, la transición le da masa cero desde casi todo dato de cada nivel de partida. Por inducción, integrando el indicador de cada paso y sumando en los índices posibles, la ley de cada dato en el suceso de visitar su nivel es absolutamente continua respecto de su marginal marcada. Se puede congelar al llegar a $j_1$ y usar un número determinista de pasos acotado por $j_0-j_1+1$. Por tanto el dato final de cada exploración completada tiene su ley marcada. Como determina todos los datos anteriores por restricción, la lista completa, incluidos los niveles saltados, tiene también su ley y coincide con lo observado en los pasos efectivos. Esta justificación permite usar la frecuencia y (Hija-marcada) **sin** atribuir la ley original a una transición condicionada en su fracaso.

**Probabilidad de llegar sin éxito.** Si no hay éxito y se cumplen las dos frecuencias, se hacen al menos
$$
         \frac{j_0-j_1-k-4\eta N}{k}\ge d_0 N^{4/5}
$$
intentos, porque el número de descensos unitarios sin intento es a lo sumo $4\eta N$. Dada la historia al comenzar cada intento, su probabilidad de éxito es $\ge p_* /(2t_*)$. La probabilidad de realizar y fallar $m$ intentos consecutivos es a lo sumo $(1-p_* /(2t_*))^m$, aplicando la torre al comienzo de cada intento existente y acotando por uno la probabilidad de llegar al siguiente. Para $m=\lfloor d_0 N^{4/5}\rfloor$ la cota es $\le C\exp(-d N^{1/5})$. Sumamos aparte el costo de los fallos de frecuencia. En esta multiplicación no se ha condicionado en la frecuencia futura.

**Error en éxito.** Por (Proximidad) y la cota inferior $p_*/2$ de las masas maternas en cada intento, la contribución a la esperanza de la diferencia absoluta de los dos $g_J$ en el evento de éxito es a lo sumo
$$
         \sum_{j=j_1+k}^{j_0}\sum_{i=1,2}
            \mathbb E_{\nu^{(i)}}\left[
            \mathbf1_{\{m_{C_j}\ge p_*/2\}}
                   \nu^{(i)}(F_j\mid G_{j-k})\right] .
$$
Para cada nivel inicial de intento se descartó el resto de las condiciones de éxito, usando las dos listas completadas. La indicadora se lee en el dato hijo. Por la torre cada término es $\le C e^{-d k}$ por (Hija-marcada), por lo que la suma es $\le C'\exp(-d' N^{1/5})$.

Los dos $g_j$ observados son también martingalas hasta parar por el mismo argumento con $\psi=g_{j_1}$. Por Jensen condicional en los datos de partida y la cota uno en la falta de éxito obtenemos
$$
       \mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
       \le\mathbb E|g_J^{(1)}-g_J^{(2)}|\le C e^{-d N^{1/5}} .
 \tag{Etiqueta}
$$
Al tomar las medias en (Sesgo) y usar $v(r)\ge1$, $M_n,M_{n'}\le C$, obtenemos la primera desigualdad de (Comparar). Repitiendo para $n'=n$ y usando independencia inicial, otra aplicación de Jensen da
$$
       \mathbb E_{\nu_n}\left|g_{j_0}-\frac{v(r)}{2M_n}\right|
                          \le C e^{-d N^{1/5}} .
 \tag{Etiqueta-inicial}
$$

