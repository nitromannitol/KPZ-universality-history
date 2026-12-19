# Acoplar las transiciones y parar en el primer éxito

**14 de diciembre de 2026. Objetivo B.** Conservamos la ley marcada, las masas y la información creciente al bajar de índice de [322]. Comparamos dos experimentos a distancias $n\le n'\le2n$ y un mismo precio físico, con sus respectivos destinos. El dato al índice $j$ es $G_j$ y $g_j$ la esperanza de $Z_*$ dado ese dato. La primera comparación que necesitamos en [305] es consecuencia del control de esas esperanzas en el nivel de partida.

## 1. Enunciado

Para $G_j$ y $g_j$ se usa en ambos experimentos el mismo radio fijo $W$ de [320]–[321] a $0<\eta<1/1000$. No se pide simultaneidad en los radios.

Para $N=\log_2 n$ y $j_0=\lfloor 2N/5\rfloor$, con $M,n$ suficientemente grandes sin relación adicional, se tiene
$$
 \boxed{\begin{aligned}
     |\mathfrak m_n-\mathfrak m_{n'}|&\le C e^{-d N^{1/5}},\\
     \mathbb E_{\nu_n}\left|g_{j_0}-j_p/(2\mathfrak m_n)\right|
                                     &\le C e^{-d N^{1/5}} .
 \end{aligned}}                                                   \tag{1}
$$

Se adapta `../avances/auditoria_kpz/prueba/50_acoplar.md`, c89f0de35a31b252, líneas 2–79, consultadas el 14 de diciembre. La revisión `lecturas/parada.md`, 031c7d588cc22c4f, §§2–4, verifica la versión 09bd61275e84ed8a. El cambio de la línea 52 sobre continuidad absoluta se coteja en `lecturas/browniano.md`, 6d142f9c97972021, línea 95. Usamos [306], [318] y [321]–[322]. Se trata de un acoplamiento de datos exteriores por transiciones de la ley con punto. La muestra auxiliar que logra identificar las separaciones es ordinaria.

## 2. Una parte de las dos transiciones

Consideremos datos de dos madres al mismo índice $j$ que satisfacen las condiciones exteriores de [321], con masas respectivas $m_1,m_2$ finitas. Para $k$ suficientemente grande y $j-k$ en el rango común se usará la transición (2) de [322]. La duración $2^{j-k}$ es suficientemente grande por el rango de índices. Existe una submedida en las parejas de datos hijos con marginales dominadas por las dos transiciones verdaderas, de masa al menos
$$
                        \frac{p_*}{2\max(m_1,m_2)} ,                \tag{2}
$$
en la que, con $F_j$ de [322, §3] en cada experimento y superíndices de marginal,
$$
     r_i=\nu^{(i)}(F_j\mid G_{j-k}^{(i)}),\qquad
                    |g_{j-k}^{(1)}-g_{j-k}^{(2)}|\le r_1+r_2 .      \tag{3}
$$
Las masas de ambas madres son $\ge p_*/2$. Usamos las versiones regulares para casi todo exterior de cada una de las celdas.

**Dominación.** Dados los dos exteriores se realiza el acoplamiento ordinario de [321]. En el éxito retenemos en cada versión la hija que contiene la separación y los relojes exteriores a su recinto. La fila registrada es la inferior $i$ para la separación en $i+1$. La medida conjunta sin normalizar tiene masa $\ge p_*$.

Para un test no negativo $\psi$ del dato hijo en una marginal, su integral en esta medida se acota por la esperanza ordinaria, dado el exterior de la madre, de la suma de $\psi$ en las separaciones de la celda madre. Al soltar el éxito se conserva la ley ordinaria incluso dado el par de exteriores. Si la hija es $D$, la marca de separación en $i+1$ queda en $U_D$ aun para un punto en el borde de la celda. Al borrarla no varía $\psi(D,\mathcal O_D)$. Por [306, (6)] condicionado en el exterior materno el mayorante es
$$
         2\sum_{D\subset C}\int
                 \psi(D,\mathcal O_D)m_D\,d\mathbb P_{U_C\setminus U_D}
                    =2m_C\int\psi\,d\Pi_C .                       \tag{4}
$$
La suma es a nivel $j-k$. En efecto el factor $M^2$ de la identidad de inserción coincide con el incluido en $m_D$. Se puede usar una versión simultánea de la dominación condicional para todo test por ser medida de núcleo en un espacio con álgebra generadora numerable, extendiendo desde los indicadores de ésta. La desigualdad previa a la transición da $m_C\ge p_*/2$ al tomar $\psi=1$, incluso si no se supuso positiva. Dividimos la medida conjunta por $2\max(m_1,m_2)$ y obtenemos (2) con la dominación. Las masas hijas son entonces positivas y finitas casi seguramente para esta parte de las transiciones.

**Comparar las etiquetas.** En cada realización de éxito se efectúa un único sorteo nuevo por traslación de ambos recintos hijos, de ley ordinaria antes de ponderar por contacto. En la losa temporal de la hija en $|x|\le2$ de la madre, la parte no incluida en ese sorteo ya era común. Por tanto para cada fondo nuevo el fallo $F_j$ es el mismo en ambas versiones. Fuera de ese fallo coinciden los pesos de $I$ y también los de $I Z_*=B_{0n}/2$ con su respectivo destino, por [321, (1)]. Por traslación del conteo y del tiempo las integrales buenas sin normalizar son iguales. La hija está enteramente en el pasado de ambos problemas. Los resultados de las integraciones se leen en los datos hijos. No se condiciona el nuevo sorteo en producir una separación.

Si la integral buena de $I$ es positiva, sea $z$ el cociente común entre las de $I Z_*$ e $I$. En cada experimento $g_{j-k}^{(i)}=(1-r_i)z$ más un término en $[0,r_i]$. La diferencia a $z$ es a lo sumo $r_i$. Si la masa buena es cero ambos $r_i$ valen uno. Así queda (3).

Se completa la submedida de masa $s$ añadiendo el producto de los restos marginales dividido por $1-s$ cuando $s<1$. Un indicador distingue la submedida, llamada parte de éxito, del resto. Todas las elecciones discretas se toman en orden fijo en listas finitas o numerables y las probabilidades por integración de los sorteos ordinarios, dando un núcleo medible. Se usan sólo centros, escalas y fechas prefijados para las pruebas, con opciones elegidas de las listas según los datos disponibles. Las dos marginales tienen las leyes prescritas al promediar en el indicador.

## 3. Descenso con parada

Se fija $\eta<1/1000$ en la frecuencia de [321] y
$$
        j_1=\lceil(N+1)/4\rceil,\qquad k=\lceil N^{1/5}\rceil,
                        \qquad t_*=N^{3/5}.
$$
Los niveles de $j_1$ a $j_0$ están en el rango común para $n$ grande. Un dato de nivel $j$ es admisible si cumple la condición exterior y $m_{C_j}\le t_*$. En una lista de datos de la ley marcada, salvo probabilidad $C e^{-dN^{1/5}}$, a lo sumo $2\eta N$ índices no son admisibles. Por [322, (3)] esa cota de probabilidad cubre un exceso de masa en algún índice, sumando en $O(N)$ niveles y reduciendo $d$. En los otros requisitos sirve [318, (2)] con el ajuste de tolerancias para los dos tamaños.

Comenzamos con datos **independientes** de sus respectivas leyes marcadas en $j_0$. Mientras $j-j_1\ge k$ se procede así.

- Si alguno no es admisible se baja un índice con transiciones verdaderas independientes.
- En otro caso se intenta el paso a $j-k$ por la transición conjunta de §2. Si se usa su parte de éxito se detiene la comparación al llegar. Si se usa el resto se continúa con los datos obtenidos.

Se para también si quedan menos de $k$ niveles. Sea $J$ el nivel de parada. Después se completan las dos exploraciones hasta $j_1$ con las transiciones verdaderas.

**Leyes de las listas.** Dada la historia conjunta antes del paso, incluidos los indicadores anteriores, su longitud está determinada y la marginal del dato nuevo es la verdadera transición a esa distancia, integrando también el indicador del nuevo paso. Para una función acotada $\psi$ del dato de una marginal en $j_1$ sea $\psi_j$ su esperanza condicional en $G_j$ en su ley marcada original. Por [322, (2)] y la torre, $\psi_j(G_j)$ observada en los pasos es una martingala en la historia conjunta. Las identidades casi seguras se usan válidamente aun al elegir los índices. En efecto cualquier nulo de la marginal marcada a un nivel de llegada tiene probabilidad de transición cero desde casi todo dato en cada nivel posible de partida. Por inducción integrando el indicador del paso y sumando en los índices, la ley de cada dato en el suceso de visitar su nivel es absolutamente continua respecto de la ley marcada de ese nivel.

Congelando al llegar a $j_1$ usamos un número determinista de pasos a lo sumo $j_0-j_1+1$. El dato final de cada exploración completada tiene su ley marcada por la igualdad de esperanzas para todo $\psi$. Como determina todos los datos anteriores por restricción, la lista completa de esa marginal, incluso en los niveles saltados, tiene también su ley y coincide con lo observado en los pasos efectivos. Esto permite usar las frecuencias y [322, (4)]. Una transición condicionada en su propio fracaso podría tener una marginal diferente de la prescrita.

## 4. Costos y conclusión

Si se llega sin éxito y se cumplen las dos frecuencias, se intentan al menos
$$
                   \frac{j_0-j_1-k-4\eta N}{k}\ge d_0 N^{4/5}
$$
pasos conjuntos, ya que hay a lo sumo $4\eta N$ descensos unitarios sin intento antes de parar. Dada la historia al comenzar cualquier intento, la probabilidad de éxito es $\ge p_* /(2t_*)$ por (2). La probabilidad de que se efectúen y fallen los primeros $m$ intentos es $\le(1-p_* /(2t_*))^m$ por la torre al comienzo de cada intento y la cota uno para la probabilidad de alcanzar el siguiente. Con $m=\lfloor d_0 N^{4/5}\rfloor$ el costo es $\le C e^{-d N^{1/5}}$. Se agregan los fallos de frecuencia por separado. No se condicionó en la frecuencia futura para multiplicar las probabilidades.

Por (3), en el evento de éxito la contribución a la esperanza de la diferencia absoluta de $g_J$ es a lo sumo
$$
          \sum_{j=j_1+k}^{j_0}\sum_{i=1,2}
              \mathbb E_{\nu^{(i)}}\!\left[
                \mathbf1_{\{m_{C_j}\ge p_*/2\}}
                    \nu^{(i)}(F_j\mid G_{j-k})\right].
$$
En efecto la masa de la madre en cada intento es $\ge p_*/2$, y para cada nivel de intento se pueden soltar las demás condiciones de éxito en las listas completadas. La indicadora se lee en el dato hijo. Por la torre y [322, (4)] cada término es $\le C e^{-d k}$. Tras la suma sigue el costo $C'e^{-d'N^{1/5}}$.

Los dos $g_j$ observados son también martingalas hasta la parada por la misma prueba con $\psi=g_{j_1}$. Por Jensen condicional en los datos de partida y la cota uno al faltar éxito,
$$
           \mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
              \le \mathbb E|g_J^{(1)}-g_J^{(2)}|
              \le C e^{-d N^{1/5}} .
$$
Tomando medias, $j_p\ge1$ y $\mathfrak m_n,\mathfrak m_{n'}\le C$ permiten pasar del cociente $j_p/(2\mathfrak m_n)$ y su análogo para $n'$ a la primera cota de (1). Repitiendo con $n'=n$ e independencia inicial, otra aplicación de Jensen condicional en el primer dato prueba la segunda cota. $\square$
