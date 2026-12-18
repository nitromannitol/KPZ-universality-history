# Comparación de contactos en tamaños próximos

**Sin (CU).** En la recta a pendiente $r$ usamos la ley ordinaria, la medida $d\lambda$ y la ley marcada
$$
       M_n=\int I_{0,n}\,d\lambda,\qquad
       d\nu_n=M_n^{-1}I_{0,n}\,d\lambda,\qquad
            Z_*=\frac{B_{0,n}}{2 I_{0,n}} .
$$
Se tiene $v(r)/2\le M_n\le C$, $0\le Z_*\le1$ casi seguramente y $\mathbb E_{\nu_n}Z_*=v(r)/(2M_n)$ por [contactos](contactos.md). Probaremos, para $n\le n'\le2n$ y cada $p>0$,
$$
 \begin{aligned}
       |M_n-M_{n'}|&\le C_p(\log n)^{-p},\\
  \left|\int I_{0,n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                  &\le C_{p,A,\Phi}(\log n)^{-p}.
 \end{aligned}
 \tag{CompararLibre}
$$
Aquí $\Phi$ es un test Lipschitz acotado de un número fijo de diferencias de alturas centradas a tiempo cero en radio $A n$, divididas por $\sqrt n$, con constantes uniformes para cotas de esas cantidades. Las leyes, pesos y ensayos se precisan como en [comparación](../comparacion.md), ahora para la partición de [datos](datos.md). Verificamos los costos al prescindir de la autosimilitud exacta.

## 1. Dos excepciones en la ley marcada

Para una celda determinista $C$ sea $m_C$ su masa de contacto dado el exterior $\mathcal O_C$, es decir la integral de $I_{0,n}$ sobre los puntos de $C$ de tiempo negativo con la ley ordinaria de los relojes de $U_C$ dados los demás. El dato $G_j$ es la celda $C_j$ del punto y todos los relojes exteriores a su recinto. Se cumple $\sum_C\mathbb E m_C=M_n$ en cada nivel. Para la cola de $m_{C_j}$ usamos (ExteriorDirecto) con $N=\log_2 n$, $E_C=\{m_C>N^\gamma\}$, $\gamma>0$ fijo y $l=\lceil N^{\gamma/6}\rceil$. La caja deja el margen exigido hasta en el borde de $C$, ya que $R\ge d n^{\theta/2}$. Además
$$
   \mathbb P(\cup_C E_C)\le N^{-\gamma}\sum_C\mathbb E m_C\mathbf1_{E_C}
                      =N^{-\gamma} M_n\nu_n(E_{C_j}).
$$
Se absorbe por la izquierda el término $C l^3 N^{-\gamma}\nu_n(E_{C_j})$. Resulta $\nu_n(E_{C_j})\le C_p N^{-p}$ para todo $p$.

Tomemos $k=\lceil N^{1/3}\rceil$, $q=2^{-k}$ y los índices $j,j-k$ en el rango de [datos](datos.md). Sea $F_j$ el fallo de alguna de las dos pruebas de [empalme §1](empalme.md) para la hija del punto marcado a ese nivel, en los relojes de fondo. Para $b_0>0$ fijo
$$
           \nu_n\{m_{C_j}\ge b_0,\ F_j\}\le C_{p,b_0} N^{-p}
                       \qquad (p>0).
 \tag{HijaMarcada}
$$
Para cada hija determinista de un $C$ fijo reforzamos la prueba superior dividiendo el término positivo por diez. Para la inferior pedimos la conexión en cada subintervalo hacia todos los sitios en $|x|\le1$, dividiendo sus dos tolerancias por diez. Ambas pruebas siguen usando sólo relojes en $|x|\le2$ de la madre en la losa temporal de la hija, parte de $U_C$. El costo ordinario de fallo es $\le C_h q^h$ para todo $h>0$ por la misma prueba de [empalme §1](empalme.md) con (Tramos) y (TramosInf) a ambos lados de las marcas.

En el éxito reforzado se pueden quitar las marcas de un intervalo físico de longitud uno manteniendo las pruebas originales. El techo se conserva por monotonía. Para el piso se toman los dos enlaces hacia atrás con una vertical en el intervalo borrado. El costo adicional es $O(1/B)$ en premio y $O(1/R)$ en desplazamiento y se tiene $B\ge d q^{-\theta}$, $R=B^2$. El extremo que inicia el segundo enlace permanece en el radio uno.

Aplicamos (PalabraLibre) con $l=\lceil N^{1/8}\rceil$, $\tau=\exp(-N^{1/8})$. El fallo marcado con masa materna al menos $b_0$ implica en la realización con la palabra algún fallo reforzado en una hija de alguna madre de masa al menos $b_0$. En efecto la palabra no afecta al exterior de la madre y puede borrarse como arriba. La probabilidad ordinaria de esa unión es
$$
    \le C_h q^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
          \le C_h q^{h-1-2\Theta} M_n/b_0
$$
por (CantidadHijas) e independencia de la prueba del exterior materno. Para $h>1+2\Theta$ absorbe la densidad $\exp(O(N^{1/4}))$ de (PalabraLibre), y sus demás errores son menores que toda potencia inversa de $N$. Esto da (HijaMarcada).

## 2. Acoplar los datos hasta el primer éxito

Por (MargenRadio) los datos se refinan al bajar el índice. Por Tonelli la ley del dato en una celda es la ley ordinaria del exterior multiplicada por $m_C/M_n$. La transición de madre $C$ a hija $D$ tiene peso $m_D/m_C$ sobre el Poisson ordinario de $U_C\setminus U_D$, sumando sobre las hijas. Dado $G_j$ escribimos $g_j=\mathbb E_{\nu_n}(Z_*\mid G_j)$.

Usamos los dos experimentos de tamaños $n,n'$ de [comparación §3](../comparacion.md). Si las dos madres pasan la condición exterior, el acoplamiento de [empalme](empalme.md) para sus rellenos ordinarios produce una medida de masa $\ge p_*$ en pares de datos hijos. Se guarda la hija que contiene la separación común y su exterior en cada uno. Está dentro de la celda materna por los márgenes temporal y espacial de esa prueba. La separación en la marca de $i+1$ se registra en la fila $i$. Por (SeparacionInterior) de [inversa](../inversa.md) cada marginal está dominada por $2m_C$ veces su transición verdadera. En efecto retirar esa marca preserva el exterior de la hija y en la configuración sin ella $I_{0,n}\ge1/2$ por (Borrar), que es un cálculo entero en una losa y con entrada fijada. Se usa (OrigenesLibres) para la existencia de la separación y el anclaje por el pasado de [ramas §3](ramas.md).

En particular las masas $m_1,m_2$ son $\ge p_*/2$. Al dividir la medida por $2\max(m_1,m_2)$ obtenemos una porción común de las transiciones de masa $\ge p_*/(2\max(m_1,m_2))$. Se completa por el producto normalizado de los restos. En esta porción,
$$
      |g^{(1)}_{j-k}-g^{(2)}_{j-k}|
          \le\sum_{i=1,2}\nu^{(i)}(F_j\mid G^{(i)}_{j-k}) .
$$
En efecto se hace un nuevo relleno común en ambas hijas, ordinario antes de ponderar, sin conservar la condición de separación. La prueba de regularidad de la hija es común por el exterior compartido en ese intervalo. En su éxito (CoincidenciaLibre) identifica las integrales sin normalizar de $I$ y de $I Z_*$ en ambas celdas. Sus medias normalizadas en la parte común coinciden y las partes de fallo cuestan sus propias probabilidades marcadas. La desigualdad sigue valiendo si la parte común es nula.

Partimos de datos independientes en $j_0=\lfloor2N/5\rfloor$ y paramos a más tardar en $j_1=\lceil(N+1)/4\rceil$. Cuando quedan al menos $k$ índices y los dos exteriores pasan con masas $\le N^{1/4}$, se usa esa transición conjunta de longitud $k$ y se para en éxito de la porción común. Si alguno no pasa o tiene masa mayor, se baja un índice con transiciones independientes. Se detiene el intento al quedar menos de $k$ índices. La esperanza condicional de cada marginal para cualquier función acotada de su dato de $j_1$ es una martingala en los pasos conjuntos antes de revelar su indicador, incluso con los indicadores anteriores en la historia. Completando hasta $j_1$ por transiciones verdaderas se conserva la ley de cada lista completa, ya que se determina por el último dato. Esto es el argumento de parada de [comparación §4](../comparacion.md). Los núcleos se definen por los mismos sorteos de Poisson con elecciones numerables y por integración en el exterior.

Fuera de probabilidad $\le C_p N^{-p}$ quedan a lo sumo $4\eta N$ índices no utilizables entre las dos listas por §1 y la frecuencia de [datos](datos.md), con $\eta<1/1000$. Si no se para en éxito se hacen entonces al menos $d N^{2/3}$ intentos. La probabilidad de completarlos sin éxito cuesta $\le\exp(-d' N^{5/12})$ por el minorante $p_* /(2N^{1/4})$ en cada uno. Este cálculo no condiciona en la frecuencia futura. La media del costo en éxito se acota sumando sobre los índices de salida de los intentos y las dos listas completas el costo de (HijaMarcada) con $b_0=p_*/2$, pues la masa materna se lee en la hija. Se obtiene, por parada y Jensen como en (Etiqueta),
$$
           \mathbb E|g^{(1)}_{j_0}-g^{(2)}_{j_0}|\le C_p N^{-p}.
$$
Al promediar y al repetir con $n'=n$ resulta la primera cota de (CompararLibre) y la misma para la desviación en primera norma de $g_{j_0}$ respecto de $v(r)/(2M_n)$.

## 3. Factorizar un perfil

En (TestExterior) de [comparación §5](../comparacion.md) cambiamos los horizontes. Por (ZonaLibre) y $1/(2\Theta)>1$ basta tomar antigüedades en $[n,n^{A'}]$ para un $A'>1+1/(2\theta)$ fijo y coordenadas transversales de módulo $\le n^{3/2}$. Se amplía el radio de los conos en el corte superior a $n^{A'+2}$. Hay una cantidad polinómica de candidatos de celda y sitios a ensayar. El corte superior es anterior al presente y el intervalo entre cortes mide $O(n^{2/5})$. El fallo de los conos o de la cota $n^{9/20}$ en los aumentos de altura en cada sitio entre cortes cuesta menos que toda potencia inversa por las cadenas de primeras llegadas y (DifusivoLibre) a órdenes arbitrarios. En la configuración con la palabra los conos posteriores son iguales y los aumentos de altura sólo crecen. Por (PalabraLibre) se transfiere ese control para la celda marcada con costo $\le C_p N^{-p}$.

Al calcular $\Phi$ omitiendo los relojes entre los cortes en toda la recta, se comete por contracción un error $O(n^{-1/20})$ en el éxito. Se usa cero fuera de la lista. La aproximación se lee en $G_{j_0}$. Así la covarianza bajo $\nu_n$ de $Z_*$ y $\Phi$ es $\le C_p N^{-p}$ en módulo por §2. Como
$$
        2 M_n\mathbb E_{\nu_n}(Z_*\Phi)
             =\int B_{0,n}\Phi\,d\lambda
             =v(r)\mathbb E\Phi+O(n^{-1/2})
$$
por (UnidadTest), se concluye la segunda cota de (CompararLibre). La esperanza de la derecha es ordinaria. Las traslaciones y los cambios por factores acotados en radio y normalización son inmediatos por cambio de la función de prueba.

