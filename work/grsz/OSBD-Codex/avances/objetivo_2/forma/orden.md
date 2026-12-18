# Control del orden de los momentos y de las probabilidades pequeñas

**Sin (CU).** Las constantes se toman localmente uniformes en $r<r_*$. Para el equilibrio ordinario probamos con $q\ge2$
$$
 \begin{aligned}
   \|J_0(t)-t v(r)\|_q
      &\le C q^4\sqrt{2+t}\log^{3/2}(2+t+q),\\
   \left\|\max_{l\le n}|S_l-rl|\right\|_q
      &\le C q^4\sqrt n\log^{3/2}(2+n+q)
                   \qquad(n\ge1).
 \end{aligned}
 \tag{OrdenExplicito}
$$
Estas potencias en el orden sólo se eligen para obtener excepciones suficientemente pequeñas al truncar las respuestas de marcas. El control proviene de [tiempo](momentos_tiempo.md) y [espacio](momentos_espacio.md).

## 1. En el intercambio

Sean $p\ge2$ par y $n=2+t+p$. En el cálculo para $Y=J_0(t)-t v(r)$ usamos ahora
$$
       D=\lceil n^{1000(p+1)}\rceil,\qquad
       T=D^{100},\qquad
       b=\lceil C_* p\log T\rceil\le C p^2\log n
$$
con $C_*$ suficientemente grande fijo. Detallamos la dependencia en $p$.

- Por (GradExp), $\|f\|_a\le C a$ para $a\ge1$. En una unidad, si $N$ es el número de marcas en la fila, el incremento a la potencia $a$ se acota por $N^{a-1}\sum f^a$, con la suma sobre las marcas. En cada realización se tiene $\sum f^a\le N^{1/2}(\sum f^{2a})^{1/2}$. Cauchy–Schwarz, Mecke y $\|N\|_{2a}\le C a$ dan $\|Y\|_a\le C a^2(1+t)$. En particular el error de (FilaLejana) en [tiempo §1](momentos_tiempo.md) es $\le C(Cp^2(1+t))^{p-1}D^{-1/120}\le C$.
- Para la suma de respuestas $L$ en el corte $-T$ de un solo destino se tiene $\|L\|_a\le C a(1+T+t+a)$. El número de filas posibles por el cono es a lo sumo uno más un conteo de Poisson en la duración correspondiente. Basta condicionar en esos relojes y usar la triangular con las amplitudes en la entrada. Con probabilidad de fallo $\le T^{-50p}$ se tiene $|Y|\le C(1+t)b^2$ y todas las amplitudes del corte involucradas $\le b$, como en (ComienzoTiempo) por Chernoff, (GradExp), Mecke y unión. Denotando por $L_*$ la suma de $L$ de los tres destinos, la segunda norma de $L_*(|Y|+2L_*)^{p-1}$ es $\le (C p^2 T)^p$. En el éxito el costo de la diferencia de los potenciales es $\le(C(1+t)b^2)^{p-1} C D(T+t)^{-1/12}\le C$. Para la última cota se puede tomar $C_*$ fijo y absorber los $n$ acotados, pues $b\le C n^3$.


- En los dos bordes locales el error es acotado por $C p$ veces la media de $f^2(|Y|+2f)^{p-2}$. Para (AreasTiempo) usamos el mayorante de esa prueba con coeficiente $p-1$ por el teorema del valor medio. En la parte truncada de (PesoTiempo) se conservan **juntos** los términos del peso. La contracción de tiempos y las dos marcas dan un mayorante
$$
       C p b^3\,\mathbb E(|Y|+4b)^{p-2}
$$
al integrar la contribución al cambio del potencial. El coeficiente $C$ cuenta un número fijo de parejas y el jacobiano. En los fallos de truncamiento y a tiempo positivo se usa la segunda norma de $m_i^2(|Y|+2m_i)^{p-2}$, a lo sumo $(C p^2(1+t))^p$, y análogamente en los bordes. El volumen en la parte cercana es $\le C T^2$. La probabilidad de fallo a sitio y tiempo fijos por las amplitudes o antecesoras es $\le C e^{-d b}$. A tiempo positivo las áreas necesarias exigen una cadena de al menos $D-i-1$ avances con $i\le0$, y la suma sobre esas filas de las raíces de las probabilidades cuesta $\le C e^{-d D}$. En la cola del cono a tiempo negativo se obtiene de igual modo $C e^{-d T}$. Por tanto el costo de estas excepciones, aun con el factor $p$, es acotado por una constante. Todas las absorciones exponenciales se hacen para un solo $C_*$ grande, pues las constantes locales de (GradExp) y de las cadenas son independientes del orden.

## 2. Integración

La suma de términos del generador a partir del segundo se acota por $C p^2$ veces la media de $f^2(|Y|+f)^{p-2}$ por Taylor, y se trunca como antes. Para todo $x\ge0$ se tiene
$$
        (x+4b)^{p-2}\le \mathrm e\,x^{p-2}+(8pb)^{p-2}
$$
separando en $x\ge4pb$ y el complemento. En consecuencia, usando $x^0=1$, para $m_p(t)=\mathbb E|Y|^p$ se tiene
$$
           m_p'(t)\le C p^2 b^3\big(m_{p-2}(t)+(8pb)^{p-2}\big)
$$
casi en todas partes. Se pone $R=C_0 p^4\log^{3/2}n$, que para $C_0$ grande domina $8pb$ y $(2 C p^2 b^3)^{1/2}$ uniformemente. Por inducción, en $0\le s\le t$ se usa $m_{p-2}(s)\le R^{p-2}(2+t)^{(p-2)/2}$ y el mismo mayorante de $b$ de tiempo $t$. Integrar da $m_p(t)\le R^p(2+t)^{p/2}$. Para $q$ real se redondea al siguiente par.

## 3. De la corriente a las sumas

En [espacio](momentos_espacio.md) el precio del fallo de (OrigenLog) en norma $q$, y también del fallo de acceso, es
$$
            C q n \exp(-d n^{1/4}/q)\le C' q^3\sqrt n .
$$
Para el máximo sobre $\le C n$ duraciones de los excesos afines, (ControlInicial) y Chernoff dan norma $q$ a lo sumo $C(\sqrt{n(q+\log(2+n))}+q+\log(2+n))$. En el otro signo se puede evitar cuantificar la cola de la pérdida puntual de [ControlInicial](puntual.md) usando directamente su estimación de probabilidad hasta nivel $t$, después la de nivel $t$ hasta $C t$ y luego (Cam). En efecto para $t=n/c$ esta cuenta para $H^+$ da el mismo mayorante que para el máximo afín. En el rango intermedio basta $C n\min(1,C(1+n)e^{-d n})^{1/q}\le C'(q+\log(2+n))$. Para los dos máximos de incrementos se usa la suma de [espacio §3](momentos_espacio.md) con orden $\max(q,4)$, de razón a lo sumo $2^{-1/4}$. De aquí resulta (OrdenExplicito).

En particular, para cualquier $b_0>0$ fijo y $N$ grande, con probabilidad de fallo $\le\exp(-(\log N)^{b_0})$, todas las pruebas de una lista determinista de tamaño $\le N^{C_1}$ de incrementos ordinarios de longitud $l\le N^{C_1}$ en espacio o tiempo satisfacen
$$
                |\text{incremento centrado}|
                \le \sqrt{1+l}\,(\log N)^{C_2(b_0,C_1)} .
 \tag{ListaRara}
$$
Se toma $q=\lceil(\log N)^{b_0+2}\rceil$ y se aplica Markov y la unión. Una lista independiente de los perfiles y relojes que se examinan se puede fijar primero por condicionamiento.

