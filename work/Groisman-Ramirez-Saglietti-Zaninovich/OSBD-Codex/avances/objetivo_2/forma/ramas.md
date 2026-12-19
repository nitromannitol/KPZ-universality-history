# Número de ramas, desplazamiento de la separación y palabra marcada

**Sin (CU).** En las unidades $B=B_T$, $R=B^2$ de [escalas](escalas.md), se conservan (Ramas) de [estabilidad](../estabilidad.md), (Familias), (Sobrevive) y (DosOrigenes) de [coalescencia](../coalescencia.md), reemplazando $T^{2/3}$ por $R$ en estos dos últimos. Se usan las mismas ventanas en unidades propias, con cualquiera de las reglas comunes de desempate extremo.

## 1. Trayectorias disjuntas en una losa ordinaria

Para una duración $s$ grande y celdas de ancho $\delta R_s$ con $\delta$ pequeño fijo, sean cuales sean sus posiciones, se tiene
$$
           \mathbb E\exp\{\lambda\max\mathcal H_s/B_s\}
                                  \le e^{-\kappa}
 \tag{PasoLibre}
$$
para $\lambda,\kappa>0$ fijos uniformes. Aquí el máximo es sobre las parejas de sitios y su exponencial se toma cero sin acceso. A distancia transversal de centros $\ge D R_s$ la afirmación se sigue de (ExcesoTotal) de [premio superior](premio_superior.md) haciendo primero $D$ grande a un parámetro fijo pequeño. Se preserva al disminuir el parámetro, cambiando $\kappa$ por proporcionalidad por Jensen. Para centros a distancia acotada en esas unidades se aplica la prueba del [paso negativo](../coalescencia.md) con (PuentesLibres) para el déficit, y (ExcesoTotal) para las colas positivas. En todo límite puntual $L(0,w)$ la media es estrictamente negativa. En efecto en la notación de [derecha §1](derecha.md), $Y(w)$ lo domina y está centrada, y la igualdad obligaría $X(1)\le L(0,w)-L(1,w)$, en contradicción con independencia y soporte superior no acotado. La convergencia en compactos de los campos a puntas variables y la integrabilidad uniforme en el convenio $H^+$ permiten obtener media estrictamente negativa uniforme para $\delta$ suficientemente chica y $s$ grande, por contradicción con $\delta\downarrow0$, $s\to\infty$. Se usa Taylor con el momento exponencial positivo y la segunda norma del déficit, lo que da (PasoLibre).


Con la notación $\mathcal N_T(A,D)$ de [coalescencia §3](../coalescencia.md), para $s=T/m$ grande se tiene
$$
 \mathbb P\{\mathcal N_T(A,D)\ge k\}
      \le\binom{k+N_m}{N_m}^{m+1}
                   \exp\{k(\lambda A B_T/B_s-\kappa m)\},
 \qquad N_m=\lceil C(1+D m^{2\Theta})\rceil .
 \tag{GrupoLibre}
$$
Se cubre el tubo de radio $D R_T$ por las celdas de (PasoLibre) en cada corte de las $m$ losas de duración $s$. Hay a lo sumo $N_m$ celdas por (Reloj). Se enumeran las sucesiones ordenadas de $k$ celdas en cada corte, se usa (PasoLibre) por losas independientes para la suma sobre un itinerario y (Disjuntos) para $k$ itinerarios con certificados disjuntos. Cada certificado conserva las opciones en los extremos fijados de cada paso. Basta una unión finita.

Tomando $m=\lceil k^{1/2}\rceil$ la probabilidad es $\le e^{-d k m}$ si $A,D\le C_0 k^{1/4}$, $k$ suficientemente grande según $C_0$ y $s$ grande. En efecto $1/4+\Theta<1$ y $1/4+\Theta/2<1/2$. Entonces $N_m\log(k+2)=o(k)$ y $A B_T/B_s=o(m)$. Se cumple la restricción sobre $s$ al consultar $k\le C_1(1+R_T)$ para $k$ grande.

## 2. Ramas desde una entrada

Se da una lista determinista de premios, con soporte viable no vacío en una ventana transversal de radio $D R_T$. Para todas las salidas con acceso de otra ventana igual se eligen los caminos inferiores. Vale esta construcción en ambas orientaciones temporales y con premios independientes de la losa. Fijado $0<\beta_0<1$, la cantidad $N$ de sitios diferentes que usan los elegidos en el corte a duración $\beta_0T$ desde la entrada satisface
$$
                            \|N\|_p\le C_{D,\beta_0,p}.
 \tag{RamasLibres}
$$
Las constantes son uniformes en compactos de fracciones admisibles.


Para verlo, restamos el máximo de los precios y por [PuentesLibres](puentes.md) usamos un sitio de máximo precio hacia todas las salidas. Fuera de una probabilidad $C_{D,p}L^{-p}+C_D e^{-d_D T}$ el premio de cada elegido sin precios es $\ge-L B$. Por (ExcesoTotal) en los dos extremos se tienen confinamiento en radio $C_D L R$ y precio $\ge-C_D L B$ en cada subtramo, salvo el mismo tipo de fallo, pues se pueden acotar por arriba todos los prefijos y los sufijos. Por (Tramos) se admite también para cada elegido y subtramo de longitud $s$ la oscilación
$$
                       \le C_D L^2 R ((1+s)/T)^\theta
 \tag{ModuloPropio}
$$
con $V\le L$ en esa prueba. Usamos $L=k^{1/4}$ para el confinamiento y el piso de premio. Elegimos un camino por posición en el corte. Entre el corte y la salida son ordenados y no comparten posiciones ni cobros, por el desempate consistente. Se aplica (GrupoLibre) en ese tramo de duración comparable a $T$ con $k\le C_D(1+R_T)$, lo que prueba (RamasLibres). La misma cuenta da esperanza acotada para el número de posiciones de un árbol con una restricción anterior al corte, cuando se conservan sólo caminos en un tubo fijo de premio centrado $\ge-L B$ entre el corte y las salidas. Basta que la elección conserve la propiedad de compartir los prefijos hasta un encuentro.

En el equilibrio ordinario para una ventana de longitud $\le 1+R_T$, la conclusión de (RamasLibres) se tiene también para el número de antepasados en tiempo inicial. Se usan los óptimos a los dos extremos de la ventana para el confinamiento por [escalas §3](escalas.md) y orden. El mismo apartado da el tránsito de uno de ellos en norma $p$ a escala $B$, y las oscilaciones en los cortes de entrada y salida en radio $C L R$ son $O_p(\sqrt L B)$ en norma $p$ por (DifusivoLibre). Se consigue así simultáneamente el piso $-C L B$ para todos los elegidos salvo probabilidad $C_q L^{-q}$ con $q$ arbitrario. Se vuelve a usar (GrupoLibre) a duración completa.

Por traslación y monotonía el número medio de antepasados para $l$ destinos consecutivos es $1+(l-1)\mathbb P(I_0\ne I_1)$. Se concluye
$$
           \mathbb P(I_0(T)\ne I_n(T))
                             \asymp \min(1,n/R_T)\qquad(n\ge1).
 \tag{OrigenesLibres}
$$
La probabilidad de un cambio en dos destinos consecutivos es también la de que un origen prescrito tenga algún descendiente elegido. Cada origen utilizado envía una unidad de masa a su primer destino, existente por el cono, y los receptores son exactamente los sitios con cambio respecto del anterior por monotonía. Las intensidades coinciden por traslación. En efecto, la cuenta de antepasados da el mayorante a $n=1$ y luego por unión. A distancia $\lceil C R_T\rceil$ la probabilidad es al menos $1/2$ para $C$ grande por confinamiento. Subdividir en tramos de a lo sumo $n$ filas y usar orden y traslación da el minorante.


## 3. Transferencia del punto marcado

Tomamos $M_n$, $I_{0,n}$, $\nu_n=I_{0,n}\,d\lambda/M_n$ en la convención de [palabra marcada](../palabra_marcada.md), donde la última notación significa la medida de densidad $I_{0,n}/M_n$ respecto de $d\lambda$. Usamos el desempate mínimo hacia atrás. La separación ordinaria $(b,s)$ existe por (OrigenesLibres). Se tiene la misma implicación de transferencia que (Palabra), con el siguiente mayorante, para $l\ge2$ entero, $0<\tau<1$,
$$
 \nu_n(E)\le C\left(e^{-d l}+
             \exp(C\log^{100}(2+l))\sqrt\tau+
            (1+l)^3((l+2)/\tau)^{l+2}\mathbb P(A)\right).
 \tag{PalabraLibre}
$$
En efecto la cola se paga con (ContactoLibre) y $M_n\ge j/2$. Para la ausencia de marcas en las cuatro filas se usa (PruebaPeso) de [testigos](testigos.md) con duración uno y $B=100$ en la notación de esa prueba. El déficit de la arista es $\le m_i\le l$ en el caso de interés, su supremo ponderado está acotado por [aristas](aristas.md), la probabilidad de fallo de la ausencia se acota por $4\tau$ y basta $I\le l^2$. Se aplica primero a un horizonte finito y luego se toma límite. El resto del argumento de [palabra marcada §1](../palabra_marcada.md) sigue sin cambios, pues sólo usa la geometría de los premios, el desempate, la construcción por el pasado y Mecke con la segunda letra forzada por el punto de separación. La construcción por el pasado también se deduce de (OlvidoLibre) de [olvido](acoplar.md) tomando la varianza condicional de indicadores de un gradiente dados los últimos relojes y dejando crecer su duración. A cada tiempo fijo la entrada está determinada por sus relojes pasados, y lo mismo vale a todos los tiempos racionales y por las trayectorias al resto. Una realización modificada en una losa usa esa misma entrada en el corte anterior, por la evolución directa y la absoluta continuidad en las fórmulas de Mecke.

Escribimos $T_n=t_r(\sqrt n)$, $R_{T_n}=n$, para $n$ grande. Para $\epsilon>0$ y $p>0$ fijos,
$$
  \nu_n\{|u|\notin[n^{-\epsilon}T_n,n^\epsilon T_n]
                  \text{ o }|i-cu|>n^{1+\epsilon}\}
                              \le C_{\epsilon,p}(\log n)^{-p}.
 \tag{ZonaLibre}
$$
Basta $\epsilon$ arbitrariamente pequeño fijo. En la ley ordinaria la separación antes de $-n^\epsilon T_n$ cuesta $O(n^{-2\theta\epsilon})$ por (OrigenesLibres) y (Reloj). La separación a distancia temporal menor que $2n^{-\epsilon}T_n$ implica que a esa duración los orígenes son iguales, con radio natural $\le C n^{1-2\theta\epsilon}$, de modo que el fallo cuesta cualquier potencia inversa de $n$ por confinamiento. En el horizonte $2 n^\epsilon T_n$ el radio es $\le C n^{1+2\Theta\epsilon}$ y $2\Theta<1$ permite también exigir $|b-cs|\le n^{1+\epsilon}/2$. En (PalabraLibre) la segunda letra da $b=i$ y $|s-u|\le\tau$. Con $l=\lceil(\log n)^{1/3}\rceil$ y $\tau=\exp(-(\log n)^{1/3})$ se absorben los dos primeros errores frente a cualquier potencia de $\log n$ y el costo $n^{o(1)}$ en el último frente a la potencia obtenida. Esto prueba (ZonaLibre).

