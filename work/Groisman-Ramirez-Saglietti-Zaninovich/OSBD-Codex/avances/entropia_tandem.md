# Entropía al reemplazar la historia antigua de una salida

**Resultados bajo (CU).** Trabajamos en una sola pendiente $r$ en un compacto interior ampliable, siempre en tiempo ordinario del equilibrio de [A]. Al cambiar la parte antigua de una corriente por la de la fila anterior y un gradiente intermedio se conserva un costo sumable de entropía para la predicción de un bit futuro. El costo se controla también al usar $m$ filas anteriores. Esto restringe la contribución de los relojes antiguos a la covarianza en [poisson_fila.md](poisson_fila.md). No se obtiene aún la potencia cúbica.

## 1. Un corte del tándem

Tomamos $m\ge1$ entero. Denotamos por $A,B$ las corrientes de altura en las filas $0,m$ respectivamente, ancladas en tiempo cero. Su ley común para incrementos de toda la recta es $\pi_r$. La notación $A|_I$ o $B|_I$ conserva únicamente los incrementos en el intervalo indicado, sin usar el ancla exterior. Ponemos
$$
 C=A|_{(-\infty,0]},\quad C'=B|_{(-\infty,0]},\quad
 Z=(\eta_1(0),\ldots,\eta_m(0)),\quad
 Y=A|_{(0,T]},\quad Y'=B|_{(0,T]} .
$$
Las marcas de las filas $1,\ldots,m$ constituyen el proceso $N$. Son independientes de toda la corriente $A$, y las anteriores a cero determinan $C',Z$ una vez dado $C$, por [A] (Cola) y [prediccion_fila.md](prediccion_fila.md) §2. Por tanto
$$
    (C',Z)\perp Y\mid C,\qquad
    C'\perp Y'\mid(C,Z),\qquad
    Y'\perp(C,C')\mid(Y,Z) .
$$
La segunda independencia se obtiene generando desde $Z$ con $Y$ de ley condicional dada $C$ y relojes nuevos. La tercera usa que $Y'$ queda determinado por $Y,Z$ y esos relojes.

Denotamos por $I$ información mutua, por $\mathsf H$ entropía discreta en nats y por $\mathrm{KL}$ entropía relativa, incluida su versión en espacios de trayectorias. Se cumple
$$
              I(C;Y)=I(C';Y')<\infty,\qquad
              \mathsf H(Z)\le C_K m .
$$
La segunda desigualdad resulta de subaditividad y de los momentos locales, comparando por ejemplo con la masa proporcional a $e^{-|j|}$ en los enteros. Para la primera, los instantes de los saltos de $B$ en $(0,T]$ son las épocas del reloj en $m$, independientes de $C'$. Las amplitudes positivas forman una palabra discreta condicionalmente en los tiempos. Su entropía media es finita, pues se puede comparar con amplitudes geométricas independientes dadas las épocas y el costo esperado es a lo sumo una constante por la masa media $Tv(r)$. Así la información del pasado con estos datos es finita. La igualdad se debe a la misma ley de ambas filas. No se toma la entropía discreta de los tiempos.

En particular se tienen las cotas
$$
 \boxed{\begin{aligned}
 I(C;Y\mid C')+I(C';Y\mid Y')&=I(C';Y'\mid Y)\le\mathsf H(Z),\\
 I(C,Z;Y'\mid C')&\le\mathsf H(Z).
 \end{aligned}}
 \tag{EntropiaTandem}
$$
En la primera, $I(C;Y\mid C')=I(C;Y)-I(C';Y)$ por la primera independencia y se usa la regla de la cadena. La desigualdad usa la tercera independencia, agregando $Z$ en el primer argumento.
Para la segunda,
$$
 I(C,Z;Y'\mid C')=I(C,Z;Y')-I(C';Y')
       \le I(C,Z;Y,Z)-I(C;Y)
       =\mathsf H(Z)-I(Y;Z)\le\mathsf H(Z).
$$
Aquí se usa la segunda independencia para la resta, luego la tercera y finalmente $Z\perp Y\mid C$. Así el costo se paga una sola vez, por largo que sea el futuro. La demostración trabaja siempre antes de dejar crecer $T$.

## 2. Predicción del siguiente intervalo

Escribimos $W=B|_{(0,1]}$, de modo que $W$ conserva los incrementos de la salida en toda una unidad de tiempo. Ponemos
$$
 \mathcal B=\sigma(C'),\qquad
 \mathcal J_n=\sigma(A|_{(-\infty,-n]},\,Z(-n),\,B|_{(-n,0]}),\quad
 \mathcal H_n=\sigma(C,\,Z(-n),\,N|_{(-n,0]}),\qquad n\ge0 .
$$
$Z(u)$ denota los $m$ gradientes al tiempo $u$. La familia $\mathcal H_n$ es creciente porque los incrementos de entrada y los relojes reconstruyen los gradientes intermedios. Contiene a $\mathcal J_n$, pues reconstruye los incrementos correspondientes de la salida. Al crecer $n$ hasta infinito la unión de las $\mathcal H_n$ genera $C'$ por (Cola). No se necesita que las $\mathcal J_n$ estén anidadas.

Sea $\mathscr L_\infty$ la ley de $W$ dada $\mathcal B$ y $\mathscr L_n$ su ley dada $\mathcal J_n$. En este apartado el subíndice infinito denota la predicción ordinaria en la fila de salida, sin revelar información de otras filas. Se cumple
$$
       \boxed{\quad \sum_{n=0}^\infty
         J_n\le\mathsf H(Z),\qquad
         J_n=\mathbb E\,\mathrm{KL}(\mathscr L_n\Vert \mathscr L_\infty).
                       \quad}
 \tag{SumaPrediccion}
$$
En efecto, $W$ es condicionalmente independiente de la salida antigua $B|_{(-\infty,-n]}$ dada $\mathcal J_n$. Al cortar en $-n$, todo el futuro de la salida se genera independientemente de esa salida antigua una vez dados la entrada antigua y $Z(-n)$. La independencia persiste al dar además la parte $(-n,0]$ del futuro de salida. Por tanto $\mathscr L_n$ coincide con la ley de $W$ dada $\mathcal J_n\vee\mathcal B$. Al aplicar la regla de la cadena en las $T$ unidades sucesivas de la segunda línea de (EntropiaTandem), con $T$ entero, su lado izquierdo es exactamente $\sum_{n=0}^{T-1}J_n$ por traslación temporal. El orden en la divergencia es relevante.

Sea $Q_n$ la proyección en $\mathcal H_n$. Para cualquier observable integrable $g$ de $\mathcal B$ se tiene
$$
                         Q_n g=\mathbb E[g\mid\mathcal J_n].
 \tag{OcultarRelojes}
$$
En efecto en $-n$, dada la entrada antigua y $Z(-n)$, la salida antigua es independiente del futuro de entrada y los relojes posteriores. El resto de la observación $g$ usa sólo los incrementos recientes de salida, determinados por esos datos futuros y $Z(-n)$. Integrar en la salida antigua necesita por tanto sólo la información de $\mathcal J_n$. La verificación se hace primero para productos de sendas funciones de la salida antigua y la reciente y se extiende por clase monótona.

## 3. Varianzas sumables para observables acotados

Sea $Y_0$ cualquier función de $W$ con $|Y_0|\le1$, por ejemplo el bit de [borde_actividad.md](borde_actividad.md) §7. Definimos $p=\mathbb E[Y_0\mid\mathcal B]$ y, para $g\in L^2(\mathcal B)$,
$$
 E_n(g)=\|(I-Q_n)g\|_2^2 .
$$
Entonces
$$
 \boxed{\quad
       \sum_{j\ge1} j\,\|(Q_j-Q_{j-1})p\|_2^2
        =\sum_{n\ge0} E_n(p)\le 2\mathsf H(Z)\le C_K m ,
       \qquad E_n(p)\le \frac{C_K m}{1+n}.
       \quad}
 \tag{PredictorAntiguo}
$$
Por optimalidad de la proyección y (SumaPrediccion),
$$
 E_n(p)\le\left\|p-\int Y_0\,d\mathscr L_n\right\|_2^2\le 2J_n
$$
por Pinsker, pues el predictor con $\mathscr L_n$ es medible en $\mathcal H_n$. La igualdad de series se obtiene por ortogonalidad de las diferencias de las proyecciones anidadas y $Q_n p\to p$ en segunda norma. La cota puntual usa que $E_n(p)$ es no creciente. No se afirma que $J_n$ sea no creciente para la fórmula usada.

Para un observable $g$ del pasado de $B$ escribimos, como en [poisson_fila.md](poisson_fila.md) §5,
$$
       \mathcal D_m(g)=\mathbb E\operatorname{Var}(g\mid C)
                          =\|g\|_2^2-\|K^m g\|_2^2 .
$$
Se usa el operador de la corriente bilateral, pero para $g$ en el pasado no hay diferencia con la norma del operador en el pasado por causalidad. La inclusión $\sigma(C)\subseteq\mathcal H_n$ da $E_n(g)\le\mathcal D_m(g)$. Por (PredictorAntiguo),
$$
 \boxed{\displaystyle
      |\langle p,g\rangle-\langle p,Q_n g\rangle|
           \le C_K\sqrt{\frac{m}{1+n}\mathcal D_m(g)} .}
 \tag{CambiarHistoria}
$$
En ambas entradas de un producto escalar se permite restar la media. Aquí $\langle p,Q_ng\rangle=\langle Q_np,Q_ng\rangle$. No se debe reemplazar sin costo $p$ por $Y_0$ en ese segundo producto, ya que $Q_ng$ puede contener información de la fila de entrada.

### 3.1. Controles con momentos

Para $Y_0$ en $L^q$, $q>2$, sea $b=2q/(q+2)$. Se tiene
$$
  \sum_{n\ge0}\|(I-Q_n)p\|_b^2\le C\,\|Y_0\|_q^2\mathsf H(Z),\qquad
  \|(I-Q_n)p\|_b\le C\,\|Y_0\|_q\sqrt{\frac{\mathsf H(Z)}{1+n}} .
 \tag{PredictorMomento}
$$
En efecto para dos probabilidades $\mu,\nu$,
$$
  |\mu Y_0-\nu Y_0|\le
       \sqrt{2(\mu Y_0^2+\nu Y_0^2)}
                  \sqrt{\mathrm{KL}(\mu\Vert\nu)} .
$$
Con densidades respecto de su suma se factoriza la diferencia en suma y diferencia de raíces y se aplica Cauchy–Schwarz. El cuadrado de la norma de la diferencia de raíces es a lo sumo la entropía por $-\log x\ge1-x$ aplicado a la raíz del cociente inverso. Con $\mu=\mathscr L_n$ y $\nu=\mathscr L_\infty$ se usa Hölder en las normas $q,2$ y Jensen para los segundos momentos condicionales. La diferencia de los dos predictores tiene así norma $b$ a lo sumo $2\|Y_0\|_q \sqrt{J_n}$. Aplicar $I-Q_n$ cuesta a lo sumo un factor dos. Resulta la suma. Para $0\le j\le n$, $(I-Q_n)p=(I-Q_n)(I-Q_j)p$ da la cota puntual promediando sobre $j$.

En particular, con $b'=2q/(q-2)$ se obtiene, sin perder una potencia de $n$,
$$
    |\langle p,g\rangle-\langle p,Q_n g\rangle|
       \le C\,\|Y_0\|_q
        \sqrt{\frac{\mathsf H(Z)}{1+n}}\,
                \|g-\mathbb E[g\mid C]\|_{b'} .
 \tag{CambiarMomento}
$$
Se usa Hölder con $(I-Q_n)g$, cuya norma $b'$ es a lo sumo el doble del último factor. Esta variante permite tomar $Y_0=X=B(1)-B(0)-v(r)$, con $q=4$ por compensación y los momentos locales. Se distingue de sustituir $X$ por un recorte que crece con la escala.

## 4. Consecuencia en la escala de un fallo

Tomamos el fallo de potencia y los parámetros $H,t,R,L$ y la pendiente escogida en [poisson_fila.md](poisson_fila.md) §3. En particular $L\asymp R$, $\|B(L)-B(0)-Lv(r)\|_1\ge c_1 H$, $R=\sqrt{tH}$ y $H^2/R=(H^3/t)^{1/2}\to\infty$. Ponemos
$$
 X=B(1)-B(0)-v(r),\quad p=\mathbb E[X\mid\mathcal B],\qquad
 g=\frac1{LH}\sum_{j=0}^{L-1}\{B(0)-B(-j)-jv(r)\}.
$$
En el miembro que sigue $d=H/R$. Se cumple
$$
       \langle p,g\rangle\ge c_2 d,\qquad \|g\|_2\le C,\qquad
       |\langle p,g\rangle-\langle p,Q_n g\rangle|
           \le C\frac{m^{3/2}}{H\sqrt{1+n}}.
 \tag{SenalAntigua}
$$
En efecto, la primera covarianza es la de $X$ con $g$ y vale exactamente
$$
   \frac{\operatorname{Var}(B(L)-B(0))-L\mathbb E X^2}{2LH}
$$
al sumar las diferencias de varianzas de intervalos unitariamente crecientes en la historia estacionaria. El numerador es $\ge c_1^2 H^2-O(L)$. El control de $\|g\|_2$ se obtiene de (ModuloCorriente) de aquella nota, con la misma demostración para todos los largos entre cero y $L$. Por último se predice $g$ desde $C$ empleando las mismas sumas para la fila cero. En cada término se comete un error de cuarta norma $O(m)$, pues la diferencia entre los incrementos de ambas filas es una diferencia de sumas de $m$ gradientes. La proyección en $C$ cuesta a lo sumo el doble de ese error dividido por $H$. Se usa (CambiarMomento) para concluir.

Por tanto, para $n$ de orden $R$ y
$$
                   m=o(H^2/R)
$$
la señal se conserva al reemplazar el pasado anterior a $-n$ por la historia anterior de la entrada con el estado en el corte, con costo $o(d^2)$ incluso si $m$ crece. En efecto la última cota de (SenalAntigua) dividida por $d^2$ es de orden a lo sumo $(mR/H^2)^{3/2}$. La información hasta $-n$ conservada en $Q_n g$ es la de (OcultarRelojes). Para aprovechar el recorte se puede tomar, por ejemplo, $n=\lfloor L/4\rfloor$. No se ha demostrado que desaparezca la parte que se predice desde esa información anterior.


## 5. La energía de una fila en toda la trayectoria

Volvemos a $m=1$. Se usa el operador $P=K^*K$ en la **ley bilateral**. Para $g$ cuadrado integrable de $B$ sea $\mathcal D(g)=\langle g,(I-P)g\rangle$. Definimos para todo $j\in\mathbb Z$
$$
  \widehat{\mathcal H}_j
      =\sigma(A,\eta_1(-j),N|_{(-j,\infty)}),\qquad
  \widehat Q_j=\mathbb E[\cdot\mid\widehat{\mathcal H}_j],\qquad
  d_j=\widehat Q_j-\widehat Q_{j-1}.
$$
Ahora $A$ es toda la entrada bilateral y $N$ el reloj de la única fila nueva. Las proyecciones son crecientes. Para una función $p$ del pasado $\mathcal B$, $\widehat Q_j p=Q_jp$ si $j\ge0$. En efecto los nuevos datos de $N$ posteriores a cero son independientes, y los de $A$ posteriores a cero son condicionalmente independientes de todo el reloj dado $C$. La unión hacia $j\to+\infty$ genera $B$ por (Cola).

Hacia el otro extremo, para $p\in L^4(\mathcal B)$,
$$
 \|\widehat Q_{-l} p-\mathbb E[p\mid A]\|_2
               \le C e^{-c l}\|p\|_4,\qquad l\ge1 .
 \tag{FuturoOculto}
$$
Para verlo copiamos el reloj $N$ hasta cero independientemente, compartiendo la entrada $A$ y el reloj futuro. Sea $\widetilde\eta_1(l)$ el gradiente de la copia en $l$. Ambos gradientes en $l$ coinciden salvo probabilidad exponencialmente pequeña. En efecto en cada versión la altura al tiempo $l$ es el máximo de la rama vertical desde cero y las opciones de (Cola) de tiempos posteriores a cero.
La vertical exige que la corriente en $(0,l]$ de esa versión iguale el conteo de marcas. Por $v>1$ en el compacto, [G] (LinQ) y Chernoff lo excluyen con el error indicado. Las opciones restantes son comunes con ancla en la fila de entrada. Para probar (FuturoOculto) por dualidad, en una prueba de norma dos unitaria medible en $\widehat{\mathcal H}_{-l}$ se sustituye el gradiente por el de la copia. La prueba resultante tiene la misma norma y es condicionalmente independiente de $p$ dada $A$. El costo contra $p-\mathbb E[p\mid A]$ se acota por Hölder de órdenes $2,4,4$ con el indicador del fallo.

Por traslación esta convergencia en segunda norma vale para funciones acotadas de la salida hasta cualquier tiempo fijo. Por aproximación vale así el límite $\widehat Q_j g\to\mathbb E[g\mid A]$ para cualquier $g\in L^2(\pi_r)$ hacia $j\to-\infty$. De la descomposición en diferencias ortogonales se obtienen
$$
     \langle p,(I-P)g\rangle
         =\sum_{j\in\mathbb Z}\mathbb E[(d_jp)(d_jg)],\qquad
     \mathcal D(g)=\sum_{j\in\mathbb Z}\|d_jg\|_2^2 .
 \tag{DescomponerFila}
$$
Son identidades en la realización del par $(A,B)$ con su reloj, en la que $p,g$ se evalúan en $B$. Para $p$ predictor de un bit de §3,
$$
        \sum_{j\in\mathbb Z}(1+|j|)\|d_jp\|_2^2\le C_K
 \tag{EdadPredictor}
$$
por (FuturoOculto) para $j\le0$ y (PredictorAntiguo) para $j>0$.

### 5.1. Dispersión de las contribuciones por traslación en el tiempo

Para toda función $g$ de la trayectoria bilateral y $T_1$ la traslación temporal en una unidad con reanclaje,
$$
   \sup_j\|d_jg\|_2^2
         \le 2\sqrt{\mathcal D(g)\mathcal D((T_1-I)g)} .
 \tag{SobolevTiempo}
$$
En efecto por traslación del par y de los relojes $\|d_jg\|_2=\|d_0 T_j g\|_2$. Para la sucesión de vectores $v_j=d_0 T_jg$ la suma de normas al cuadrado es $\mathcal D(g)$ y para sus diferencias es $\mathcal D((T_1-I)g)$ por (DescomponerFila). Se suma $\|v_{j+1}\|_2^2-\|v_j\|_2^2$ desde el infinito negativo y se aplica Cauchy–Schwarz.

Supongamos
$$
     \mathcal D(g)\le D_*,\qquad
     \mathcal D((T_1-I)g)\le D_* /R^2,\qquad R\ge 2.
$$
Con (EdadPredictor) y (SobolevTiempo) resulta
$$
 \boxed{\quad
       |\langle p,(I-P)g\rangle|
                     \le C_K\sqrt{D_*\log(2R)/R}
            \quad (|Y_0|\le1).\quad}
 \tag{RelojPredictor}
$$
En efecto en la suma de (DescomponerFila) se usa Cauchy–Schwarz con pesos $1+|j|$. En la suma para $g$ con los pesos inversos se usa (SobolevTiempo) hasta distancia $R$ y el costo total en el resto.

Para el predictor $p$ de $X=B(1)-B(0)-v(r)$ la misma cota vale con un factor adicional $\log(2R)$. Se recorta $X$ en módulo a $C_0\log(2R)$ y se aplica (RelojPredictor) por homogeneidad. El error de segunda norma se hace $O(1/R)$ tomando $C_0$ suficientemente grande. En efecto una corriente en longitud uno superior a $z$ grande lo es también en longitud $\varepsilon z$ para $\varepsilon$ fija pequeña, y [G] (LinQ) da cola exponencial eligiendo $\varepsilon v<1/2$ uniformemente. La proyección en el pasado es contractiva y para el error se usa $\|(I-P)g\|_2\le\sqrt{\mathcal D(g)}$ por $0\le P\le I$.

Aplicamos esto en el fallo de §4 a las funciones de [poisson_fila.md](poisson_fila.md) (LentaDirecta), incluso las de (UnidadSuave) allí. Denotamos aquí por $\mathscr B=K T_{1/c}$ el operador de traslado para reservar $B$ a la salida. Tenemos $\mathcal D(g)\le C/t$ por la cota de $(I-\mathscr B)g$. También $\|(T_1-I)g\|_\infty\le C/R$ y $\|(T_1-I)(I-\mathscr B)g\|_\infty\le C/(Rt)$ por la primera derivada temporal. Por la misma estima de energía se tiene $\mathcal D((T_1-I)g)\le C/(R^2 t)$. De aquí
$$
       |\langle p,(I-P)g\rangle|
           \le C_K\frac{(\log(2R))^{3/2}}{\sqrt{R t}}
           =o\big((H/R)^2\big).
 \tag{SegundaEscala}
$$
La última relación usa $R^2=tH$ y $R\le H^2$, con cociente sin logaritmos $\sqrt{R/H^3}$.

**Lo que cuesta la proyección.** Para $X$ mismo la prueba es más sencilla y no usa entropía. Se tiene $d_j X=0$ para $j\ge1$ pues $\widehat{\mathcal H}_0$ determina el intervalo de la salida. La cola hacia $j\to-\infty$ se trata con (FuturoOculto) trasladado al tiempo uno. Luego $|\langle X,(I-P)g\rangle|\le C_K\sqrt{D_*/R}$ por (SobolevTiempo) y suma de las normas de $d_j X$. La dificultad de (SegundaEscala) es que el predictor $p$ calculado sólo con la salida hasta cero no se obtiene con el gradiente de corte y la entrada. Se ha controlado esa dependencia en los relojes antiguos. La cota es para el producto con $(I-P)g$, no para el producto con $g$. Sigue abierta la estimación del último para una señal que no se pierde en muchas transiciones.




## 6. La corriente futura descontada desde el pasado de una sola fila

**Equivalencias bajo (CU).** Esta es la versión en tiempo de [objetivo.md](objetivo.md) §45. Además de la innovación y la energía al pasar de una fila a la siguiente se puede pedir **sólo la dispersión de dos salidas dadas la misma entrada**, o bien la de dos entradas dada la misma salida. Importa que en esta última se condicione en el pasado.

Usamos el par $(A,B)$ de §5. En la ley de la corriente sea $\Pi_j$ la proyección en los incrementos hasta tiempo $j$ inclusive, sin revelar la altura absoluta. Para $1/2\le z<1$ y $N_z=(1-z)^{-1}$ ponemos
$$
 \begin{aligned}
 X_j&=A(j)-A(j-1)-v(r),\qquad
 G_z=\sum_{j\ge1} z^{j-1} X_j,\qquad
 H_z=\Pi_0 G_z,\qquad Y_z=G_z-H_z,\\
 m_z&=(\Pi_1-\Pi_0)G_z,\qquad
 e_{\rm par}(g)=\mathbb E|g(A)-g(B)|^2,\\
 D_+(g)&=\mathbb E\operatorname{Var}(g(B)\mid A|_{(-\infty,0]}),\qquad
 D_-(g)=\mathbb E\operatorname{Var}(g(A)\mid B|_{(-\infty,0]}) .
 \end{aligned}
$$
Aquí $D_\pm$ se usarán en funciones del pasado. Para ellas $D_+(g)=\mathcal D(g)$ por causalidad, mientras que en $D_-$ el adjunto es el del operador del pasado. Las series que siguen convergen en segunda norma a $z$ fijo por traslación y los momentos de una unidad.

Para $2<p\le3$ y $\nu=2/(p+1)$ son equivalentes con uniformidad local en $r$
$$
 \boxed{\begin{aligned}
    \Delta_a(r)=O(a^p)
    &\iff \|m_z\|_2^2=O(N_z^{2\nu-1})\\
    &\iff D_+(H_z)=O(N_z^{2\nu-1})\\
    &\iff D_-(H_z)=O(N_z^{2\nu-1})\\
    &\iff e_{\rm par}(H_z)=O(N_z^{2\nu-1}).
 \end{aligned}}
 \tag{PronosticoTemporal}
$$
En particular a $p=3$ se pregunta por una cota uniforme de esta energía para toda tasa pequeña de descuento.

### 6.1. La última innovación y los dos silencios

Por revelación de los intervalos unitarios sucesivos y ortogonalidad,
$$
      Y_z=\sum_{j\ge1}z^{j-1}T_{j-1}m_z,\qquad
      \|m_z\|_2^2=(1-z^2)\|Y_z\|_2^2 .
 \tag{OrtogonalTiempo}
$$
En efecto las proyecciones $\Pi_j$ se trasladan junto con los observables, y los sumandos con índice menor que $j$ ya se conocen en $\Pi_{j-1}$. Además
$$
   T_{-1} m_z=X_0+z H_z-T_{-1} H_z
      =(I-\Pi_{-1})(X_0+zH_z).
$$

Para todo $g$ cuadrado integrable del pasado,
$$
     e^{-1}\|(I-\Pi_{-1})g\|_2^2\le
       \min\{D_+(g),D_-(g)\}
       \le\max\{D_+(g),D_-(g)\}\le e_{\rm par}(g).
 \tag{DosSilencios}
$$
La cota para $D_+$ es (SilencioExacto) de [pasado_simetrico.md](pasado_simetrico.md) §4. Para $D_-$, contra cualquier predictor de $g(A)$ que use sólo el pasado de $B$, retenemos en el costo cuadrático el suceso de que el reloj de $B$ esté vacío en $(-1,0]$. Su probabilidad es $e^{-1}$ y es independiente de toda $A$ y del reloj de $B$ hasta $-1$. En ese suceso el predictor sólo puede usar esos relojes antiguos y los incrementos de $A$ hasta $-1$, pues la salida se prolonga constante. El reloj antiguo es independiente de toda $A$, y por ello el error medio en el suceso condicionado es al menos el de $\Pi_{-1}g$. Las dos cotas superiores se obtienen ensayando $g$ en la fila observada. En particular
$$
         \|m_z\|_2^2\le C_K+2e\min\{D_+(H_z),D_-(H_z)\}.
$$
Queda mostrar el minorante de la innovación en un fallo y el mayorante del costo de par bajo la potencia supuesta.

### 6.2. El suceso de elevación después del corte

Trabajamos en el fallo de potencia, con la pendiente de base $r=\rho$ y las escalas $t,H,R$ de [objetivo.md](objetivo.md) §45.3. Elegimos $D$ grande fijo, $x=\lceil DR\rceil$ y trasladamos el suceso de puente de aquel apartado para ir de $(-m,x-u)$ a $(0,x)$, con
$$
 u=\tau t,\qquad |m-cu|\le C_* R,\qquad c=v'(r).
$$
Denotamos por $E$ el suceso. Depende de los relojes de una banda determinista de radio $D_0 R$ a lo largo del segmento, es creciente y tiene probabilidad al menos $\pi>0$. En él hay un camino de premio al menos $uv(r)-rm+d_*H$. Las constantes precedentes se fijaron antes de $D$. Para los índices avanzados $x-u<0$. En una misma construcción de alturas definimos, para todos los enteros $j\ge0$,
$$
 U_j=h_0(j)-h_{-m}(x-u)+rm-(u+j-x)v(r),\qquad
 p_j=\mathbb E[U_j\mathbf1_E].
$$
Usamos **la misma altura inicial para todos los índices**, incluso $j$ mucho mayor que $x$. Cada $U_j$ está centrada y es creciente en los relojes posteriores al tiempo inicial, dada la configuración allí. Por asociación y la independencia de $E$ respecto de esa configuración, $p_j\ge0$. Se tiene $p_x\ge \pi d_* H$ y $\|U_x\|_2\le C H$ por (CarBi) y (EspBi).

Por (CortaIntervalos) de [pasado_simetrico.md](pasado_simetrico.md) §7.3 se tiene, para $h_*$ pequeño fijo y los índices avanzados, $p_j\ge \pi d_* H/2$ si $x\le j\le x+h_*R$. Por la prueba de (ModuloCorriente) de [poisson_fila.md](poisson_fila.md) §3 en duraciones hasta $R$, y luego partición en tales intervalos, $\|U_0\|_2\le C(1+D)H$ y $\|G_z\|_2\le C(1+D)H$ para $N_z=DR$, usando en lo último la fórmula de Abel
$$
   G_z=(1-z)\sum_{j\ge1}z^{j-1}(U_j-U_0).
$$

Copiamos independientemente los relojes de la banda de $E$. Tanto $U_0$ como **todos** los incrementos de la fila cero hasta cero coinciden con sus versiones en el ambiente copiado salvo un error de probabilidad $\le C_qD^{-q}$ para $D$ grande, para todo orden $q$ fijo. En efecto a tiempo $w\in[x-u,0]$ el centro de la banda está en $c(w-x)+O(C_* R)$, a la izquierda de $cw$ con distancia al menos $cx-C_*R$. En los dos ambientes usamos (TubBi) hacia $(0,0)$ en duración $u-x\asymp t$ para conservar un óptimo a la derecha de la banda, con margen mayor que dos. Para cada tiempo anterior en la misma fila hasta $x-u$ existe también un óptimo a la derecha, sustituyendo si hace falta el prefijo hasta el último encuentro por el del camino largo, como en [pasado_simetrico.md](pasado_simetrico.md) §3. En efecto al tiempo de llegada más temprano la posición del camino largo es a lo sumo cero.
 Esos óptimos son admisibles con los mismos premios en el otro ambiente. Se usan tiempos racionales y los extremos, y continuidad a derecha de las trayectorias. Las alturas al inicio del puente son comunes y los incrementos aún más antiguos también.

Las variables copiadas son independientes de $E$. Por Cauchy–Schwarz y elevando el orden inicial en (TubBi), se deduce
$$
          |p_0|+|\mathbb E[H_z\mathbf1_E]|
                           \le C_q D^{-q}(1+D)H .
$$
Por Abel y los signos de $p_j$, el tramo de largo $h_*R$ prueba que $\mathbb E[G_z\mathbf1_E]\ge c_*H/D-p_0$ con $c_*>0$ independiente de $D$ grande. Fijando $q>3$ y luego $D$ grande obtenemos
$$
      \|Y_z\|_2\ge c_D H,\qquad
      \|m_z\|_2^2\ge c_D' H^2/R\gg N_z^{2\nu-1}
 \tag{InnovacionTiempo}
$$
por (OrtogonalTiempo) y $H^2/R^{2\nu}\to\infty$. Esto concluye la suficiencia en (PronosticoTemporal).

### 6.3. La energía del par y una covarianza sin pérdida logarítmica

Suponemos ahora la potencia $p$. Para abreviar ponemos $\delta=1-z$, $N=N_z$ y $\xi_i(j)=\eta_i(j)-r$. Por [F] (EspP),
$$
         V(k):=\left\|\sum_{i=1}^k \xi_i(0)\right\|_2^2
                \le C k^{2\nu},\qquad \|G_z\|_2\le C N^\nu .
$$
En la segunda cota se compara cada incremento de largo entero $j$ con la suma espacial de $\lfloor cj\rfloor$ gradientes y se añade el costo característico de norma $O(j^{1/p})$ de [objetivo.md](objetivo.md) §25.3, antes de aplicar Abel.

Sea $b(A)=\mathbb E[\xi_1(0)\mid A]$ como en [poisson_fila.md](poisson_fila.md) y escribamos $b_z=\delta\sum_{j\ge1}z^{j-1}T_j b$. Por causalidad $b=\Pi_0 b$ y $K H_z$ es medible en el pasado. Restar los incrementos de las dos filas da
$$
 G_z(B)-G_z(A)=\xi_1(0)-\delta\sum_{j\ge1}z^{j-1}\xi_1(j),
        \qquad (I-K)G_z=b_z-b .
$$
Así $e_{\rm par}(G_z)\le C$ y
$$
 \begin{aligned}
 \tfrac12 e_{\rm par}(Y_z)
   &=\langle Y_z,(I-K)G_z\rangle
      =\langle Y_z,b_z\rangle\\
   &=\tfrac12 e_{\rm par}(G_z)+\langle G_z,b\rangle
                        -\langle H_z,\Pi_0 b_z\rangle .
 \end{aligned}
 \tag{EnergiaTiempo}
$$

Por (PasadoFila) de [pasado_simetrico.md](pasado_simetrico.md) §3, $\|\Pi_0 T_j b\|_2\le C(1+j)^{\nu-1}$ y por tanto $\|\Pi_0 b_z\|_2\le C N^{\nu-1}$. Falta controlar el segundo término de la última línea. Sumando directamente una cota puntual de orden $j^{-2(1-\nu)}$ se perdería un logaritmo para $\nu=1/2$.

Ponemos $S_k(j)=\sum_{i=-k+1}^0 \xi_i(j)$ y $G_z^{(-k)}$ la misma corriente descontada en la fila $-k$. Se tiene
$$
        G_z-G_z^{(-k)}=S_k(0)-\delta\sum_{j\ge1}z^{j-1}S_k(j).
$$
Multiplicamos por $\xi_1(0)$, tomamos esperanza y promediamos $k=0,\ldots,M-1$, con $M=\lceil N\rceil$. Por traslación espacial
$$
       M^{-1}\sum_{k=0}^{M-1}\mathbb E[\xi_1(0)G_z^{(-k)}]
          =M^{-1}\mathbb E\left[G_z\sum_{i=1}^{M}\xi_i(0)\right]
          =O(N^{2\nu-1}).
$$
La media de los productos con $S_k(0)$ es $(V(M)-M V(1))/(2M)$, de igual orden, pues $S_k(0)+\xi_1(0)$ tiene varianza $V(k+1)$.

Para los productos a tiempo $j>0$, (DosPuntos) de la misma referencia en las filas $i\le0$ a tiempo $j$ y $1$ a tiempo cero da un costo total a lo sumo
$$
       C\delta\sum_{j\ge1} z^{j-1}\sum_{a=1}^{M}
                           (1+j+a)^{-2(1-\nu)}
                  \le C N^{2\nu-1}.
$$
En efecto hasta $j=M$ se agrupa por $j+a$ con multiplicidad a lo sumo $j+a$, y en el resto se usa $(1+j+a)^{-2(1-\nu)}\le M^{-2(1-\nu)}$. Se concluye
$$
                   |\langle G_z,b\rangle|\le C N^{2\nu-1}.
 \tag{CovarianzaTiempo}
$$
De (EnergiaTiempo) resulta $e_{\rm par}(Y_z)\le C N^{2\nu-1}$. Por la desigualdad triangular para la raíz de la energía y $H_z=G_z-Y_z$, queda probada la necesidad en (PronosticoTemporal).

**Alcance.** En (CovarianzaTiempo) se ha usado la potencia con el mismo exponente $p$ que se quiere caracterizar. La prueba muestra cómo evitar una pérdida logarítmica bajo esa hipótesis, sin proporcionar aún la mejora de potencia. Por (DosSilencios), en un fallo incluso la innovación de $H_z$ por el último intervalo y las dos dispersiones condicionales han de ser grandes. La cota (EdadPredictor) controla en cambio un solo intervalo futuro de una función acotada.


## 7. El costo preciso en el récord

**Teorema en caso de fallo de potencia.** En el récord de §6.2 sea $D$ la constante grande de aquel apartado, con $N_z=DR$, $r=\rho$. Entonces
$$
 \boxed{\displaystyle
       e_{\rm par}(H_z)\asymp_D D_+(H_z)
       \asymp_D D_-(H_z)\asymp_D \|m_z\|_2^2
       \asymp_D H^2/R\longrightarrow\infty.}
 \tag{CostoPronostico}
$$
Para el mayorante valen todo $D>0$ fijo y $|r-\rho|\le C_*H/R$ con $C_*$ fijo. En efecto los minorantes ya se obtuvieron por (InnovacionTiempo) y (DosSilencios). Para el mayorante extenderemos (PasadoFila) y (DosPuntos) de [pasado_simetrico.md](pasado_simetrico.md) al récord de [I] (EscBi). El punto importante para la segunda estimación es obtener el **cuadrado** de la escala de predicción, evitando una pérdida en la potencia.

### 7.1. Observación local y corte anterior

Escribimos $B_u,R_u,a_u$ como en (EscBi). Denotamos por $Y_i=\psi(\eta_i)-\mathbb E\psi(\eta_i)$ las observaciones locales con $\psi(x)=x$ o $1+x^+$. Para la historia completa $\mathcal C_{-s}$ del sistema hasta $-s$, con los relojes y el perfil hasta esa época, se tiene
$$
     \|\mathbb E[Y_i(0)\mid\mathcal C_{-s}]\|_q
              \le C_q a_s,\qquad s\ge H^{1/20},\quad 1\le q<\infty .
 \tag{CorteBiTiempo}
$$

Damos las modificaciones de la prueba de (CorteTemporal) en §1 de aquella nota. Por traslación sea $i=0$. Ponemos
$$
  s_j=sL^{-j},\quad J=\lfloor\log_L\sqrt s\rfloor,\quad
  k_j=L^{j/16},\quad w_j=k_j R_{s_j},\quad d_j=D_0 k_j a_{s_j}
      \qquad (0\le j\le J).
$$
Aquí $D_0$ es suficientemente grande según la curvatura inferior y $L$ se elige grande después. El último tramo dura $s_J$ y los anteriores $s_j-s_{j+1}$. Todas las duraciones superan $H^{1/1000}$ para índices avanzados y $d_j\le D_0 s^{1/32-1/8}$, dentro del margen de pendientes de (TubBi). Usamos los intervalos $I_j$ de radio $w_j$ centrados en $-cs_j$ con $c=v'(r)$, y $I_{J+1}=\{-1,0\}$.

A la versión verdadera y su copia independiente en $-s$ con el mismo futuro se agregan en cada $-s_j$ comparadores ordenados de pendientes $r\pm d_j$ independientes de la historia previa y evolucionados con el mismo futuro. Pedimos en cada losa $j$ que la pareja nueva encierre en gradientes a las dos versiones sobre $I_{j+1}$ al final de la losa, y que los orígenes en esa losa de las dos versiones y todas las parejas anteriores hacia $I_{j+1}$ estén en $I_j$. Basta la tolerancia $w_j/8$ en los orígenes de los extremos en cada perfil respecto de su propia característica. En efecto, en la pareja nueva el desplazamiento de centro es de al menos $\kappa D_0 w_j/2$ con $\kappa>0$ por curvatura, suficiente para el cruce.
 En parejas anteriores es a lo sumo $C D_0 L^{-1/4-1/16}w_j$, y $w_{j+1}/w_j\le L^{-2/3+1/16}$ en los pasos intermedios. Por (TubBi) el fallo $E_j$ tiene probabilidad $\le C_l(1+j)k_j^{-l}$ para cada $l$ fijo.

El cruce da el orden en la primera losa lograda y las condiciones sobre orígenes lo propagan. Se usa aquí el argumento de (FalloCorte) de la referencia, que necesita sólo el orden de los gradientes en la ventana de entrada. Después de condicionar en $\mathcal C_{-s}$, el costo de utilizar la pareja $j$ en caso de fallo en $j-1$ es de norma $q$ a lo sumo $2d_j\mathbb P(E_{j-1})^{1/q}$, porque el fallo ya está decidido antes de abrir esa pareja. Por el último fallo resulta el mayorante total
$$
    2d_0+\sum_{j=1}^J2d_j\mathbb P(E_{j-1})^{1/q}
                 +C_q\mathbb P(E_J)^{1/(2q)}\le C'_q a_s .
$$
En efecto $d_j\le D_0a_s L^{j(1/3+1/16)}$, $k_J\gtrsim s^{1/32}$ y $a_s\ge s^{-1/3}$. Se usa $l$ grande fijo. Esto da (CorteBiTiempo) por la independencia de la segunda versión respecto de $\mathcal C_{-s}$.

### 7.2. Dos características distintas

Para $x\ge1$ denotamos por $U(x)$ el horizonte tal que $R_{U(x)}=x$, que por (EscBi) satisface $x^{4/3}\le U(x)\le x^{3/2}$. Ponemos $\alpha(x)=a_{U(x)}$. Para $y\ge x\ge1$ tenemos
$$
             (y/x)^{-1/2}\le\alpha(y)/\alpha(x)\le(y/x)^{-1/3}.
$$
Además para $x\ge H^{1/10}$ valen
$$
 \boxed{\begin{aligned}
 \|\Pi_0 T_x b\|_2&\le C\alpha(x),\\
 |\mathbb E[Y_0(0)\widetilde Y_k(-s)]|
                  &\le C\alpha(x)^2
       \qquad (k,s\ge0,\ k\ \text{entero},\ x=k+cs).
 \end{aligned}}
 \tag{SepararBiTiempo}
$$
En esta fórmula $\widetilde Y$ es otra de las observaciones de §7.1. La primera estimación usa $b$ de §6.3.

Para la primera seguimos la separación de [pasado_simetrico.md](pasado_simetrico.md) §3 en los tiempos $u=2^j x$, hasta el último $T\le U(x)$. Para un predictor en norma dos se ensaya contra una prueba de norma dos de toda la corriente anterior al corte. En la posición de las filas de aquella nota separamos la observación en $(0,0)$ del pasado de la fila $-1$ hasta $-x$ por la frontera $i=cw+cx/2$ a tiempo $w\in[-u,-x]$. Desde la misma historia a $-u$ usamos para la primera observación una copia independiente de los relojes de la derecha y para la segunda otra copia de los de la izquierda. Se vuelve a usar relojes verdaderos para la primera tras el corte $-x$.

Al tiempo mayor $T$ el producto medio queda acotado en módulo por $C a_T$ por (CorteBiTiempo) e independencia de las dos partes posteriores. Para el paso entre $u$ y $u/2$ se abre la diferencia de productos cambiando una observación a la vez. El cambio en el pasado de la fila $-1$ ocurre con probabilidad $\le C_l(R_u/x)^l$ por (TubBi) en duración $u-x\ge u/2$ y el intercambio de prefijos de §6.2. Los relojes de la observación centrada desde $-u/2$ son independientes conjuntamente de toda la historia hasta entonces y de los datos posteriores de las dos versiones del pasado observado. Por (CorteBiTiempo) en cuarta norma y Hölder de órdenes $4,2,4$ se paga $C_l a_u(R_u/x)^{l/4}$.

Para cambiar la observación centrada se usan los tiempos $u_h=2^{-h}u$ hasta $u_h=x$. Se busca el primer desacuerdo en la ventana de centro $-cu_h$ y radio
$$
             cx/4-\sum_{a=1}^h \varepsilon x2^{-a/4}\ge cx/8 ,
$$
con $\varepsilon>0$ suficientemente pequeño. La probabilidad de primer desacuerdo en el paso $h\ge1$ es a lo sumo
$$
 C_l (R_u/x)^l 2^{-h(2/3-1/4)l}.
$$
En efecto en el primer paso se aplica (TubBi) con tolerancia $\varepsilon x 2^{-1/4}/2$ para que los óptimos hacia la ventana del corte $-u/2$ usen sólo relojes comunes a la izquierda. Bastan los extremos y el intercambio de prefijos. En los restantes, por la misma tolerancia del nivel correspondiente en los orígenes de los extremos, todos los orígenes están en la ventana previa. Se usa $R_{u_h}\le 2^{-2h/3}R_u$. Las tolerancias absorben los redondeos, pues $u\le x^{3/2}$ y $u_h\ge x$.

Al primer desacuerdo las dos predicciones en cuarta norma cuestan a lo sumo $C a_{u_h}$ cada una, por (CorteBiTiempo) y la independencia de los relojes posteriores a ese corte usados para el sitio cero respecto de la otra observación y los datos anteriores en conjunto. Se paga de nuevo una cuarta potencia de la probabilidad. Si hay acuerdo al llegar a $x$, un cambio final requiere un origen fuera de un intervalo de radio $\gtrsim x$ en duración $x$. Su costo es menor que cualquier potencia negativa de $x$ por (TubBi), $a_x\le x^{-1/4}$ y momentos locales. Como $a_{u_h}\le 2^{h/3} a_u$, los costos del paso sumados en $h$ quedan acotados por
$$
             C_M \left(a_u(R_u/x)^M+x^{-M}\right)
$$
para todo $M$ fijo, tomando $l$ suficientemente grande. La suma en $u$ es $O(a_T)$, pues $a_u/a_T\le(T/u)^{1/3}$ y $R_u/x\le(u/T)^{2/3}$. Al ser $a_T\asymp\alpha(x)$, se prueba la primera parte de (SepararBiTiempo).

Para la segunda seguimos §5 de la misma referencia. Ahora los centros a tiempo $w$ son $cw$ y $cw+x$, y la frontera $cw+x/2$. Se sustituyen los relojes de ambas versiones desde $-u$ hasta $-s$ igual que antes, en $u$ diádicos a partir de $u_0=4(1+s+k)$ hasta el último $T\le U(x)$. En $u_0$ la diferencia con el producto verdadero cuesta $O_M(x^{-M})$ por (TubBi) con tolerancia $x/8$ en las dos versiones y $R_{u_0}/x\le C x^{-1/4}$. En $T$ se paga $C a_T^2$ por los dos predictores.

Al cambiar una observación entre $u$ y $u/2$ se usa el mismo primer desacuerdo en la ventana de su propia característica, con radios $x/4-\sum_{a=1}^h\varepsilon x2^{-a/4}\ge x/8$, ahora hasta $u_h=u_0$. En ambos sentidos, al primer desacuerdo los relojes posteriores de la observación que cambia son comunes entre sus dos versiones e independientes de los de la otra observación. Las duraciones restantes están en $[3u_h/4,u_h]$, así que (CorteBiTiempo) da el costo $C a_{u_h}^2$ por la raíz de la probabilidad al usar cuarta norma para cada predictor. En el acuerdo hasta $u_0$ se usan directamente los orígenes en las duraciones finales. El total del paso es
$$
                C_M\left(a_u^2(R_u/x)^M+x^{-M}\right),
$$
cuya suma cuesta $O(\alpha(x)^2)$. Se han podido usar (TubBi) y (CorteBiTiempo) en todos los pasos pues las duraciones consultadas son al menos una constante fija por $x\ge H^{1/10}$.

### 7.3. Aplicación a la covarianza descontada

Tenemos $\alpha(R)=H/R=d$ y por tanto con $N=DR$
$$
   \alpha(x)\le d\max(1,\sqrt{R/x}),\qquad x\ge1.
$$
En particular (SepararBiTiempo) implica $\|\Pi_0 b_z\|_2\le C_D d$. Se paga el costo local $O(H^{1/10}/N)$ para los tiempos cortos y se suma el resto con los pesos geométricos como en §6.3. Allí se usa ahora $V(\lceil N\rceil)\le C_D H^2$ por (EspBi) y $\|G_z\|_2\le C_D H$ por §6.2. Ambos controles valen también en la pendiente desplazada del enunciado.

Los costos de los dos productos con tiempo inicial en el promedio espacial de §6.3 quedan entonces acotados por $C_D(1+H^2/R)$. En los de tiempos posteriores con $x=a+cj$ pagamos el costo local para $x\le H^{1/10}$ y (SepararBiTiempo) en el resto. El total es a lo sumo
$$
 \begin{aligned}
    C_D H^{1/5}/R+
     C_D N^{-1} d^2 \sum_{j\ge1} z^{j-1}
                    \sum_{a=1}^{\lceil N\rceil}(1+R/(j+a))
               &\le C_D H^2/R .
 \end{aligned}
$$
La suma doble es $O_D(R^2)$ agrupando otra vez por $j+a$ hasta $j=\lceil N\rceil$. Así $|\langle G_z,b\rangle|\le C_D H^2/R$, y (EnergiaTiempo) concluye (CostoPronostico) por $e_{\rm par}(G_z)\le C$.


## 8. Menos información al observar muchas filas

**Resultado bajo (CU).** Volvemos a §1 con $m$ filas, usando ahora el control de orígenes distintos de [borde_actividad.md](borde_actividad.md) §11 (CuantilBilateral). Hay dos regímenes, con la notación de su §9.1.

* Potencia $2<p\le3$ disponible, $m\ge2$, $a_m=m^{-(p-1)/(2p)}$.
* Fallo con $m\asymp t$ y $|r-\rho|\le C_*d$ a constantes fijas. En ese caso $a_m$ es el de (EscBi), comparable con $d$.

Definimos $\mathfrak b_m=a_m^{3/2}(\log(2+m))^{13/4}$. Para todo $T>0$,
$$
 \boxed{\displaystyle
   \max\{ I(C;Y\mid C')+I(C';Y\mid Y'),\
               I(C,Z;Y'\mid C')\}
       \le I(Z;Y'\mid Y)\le C_K m\mathfrak b_m .}
 \tag{EntropiaOrigenTemporal}
$$
En particular en (SumaPrediccion), (PredictorAntiguo) y (PredictorMomento) se puede reemplazar $\mathsf H(Z)$ por $C_K m\mathfrak b_m$. Es decir, para el predictor $p$ de un bit de la siguiente unidad en la fila de salida, con las proyecciones de §2 que usan **todos** los relojes del tándem desde el corte, obtenemos
$$
      \sum_{j\ge1} j\,\|(Q_j-Q_{j-1})p\|_2^2
                         \le C_K m\mathfrak b_m .
 \tag{PesoMuchasFilas}
$$
El costo por fila tiende a cero. La suma es sobre edades en tiempo y el factor de la izquierda es lineal.

### 8.1. El costo del estado a través de todo el futuro

Para el primer término del máximo de (EntropiaOrigenTemporal) usamos la identidad de (EntropiaTandem) y la independencia $Y'\perp C'\mid(Y,Z)$. Para el segundo término, por la independencia $Y'\perp C'\mid(C,Z)$,
$$
  I(C,Z;Y'\mid C')=I(C,Z;Y')-I(C;Y)
           \le I(C,Z;Y,Y')-I(C;Y)=I(Z;Y'\mid Y).
$$
En la última igualdad se usaron $Z\perp Y\mid C$ y $Y'\perp C\mid(Y,Z)$.

Revelamos como información auxiliar todos los relojes de las filas $1,\ldots,m$ después de cero, independientes de $(Y,Z)$. Contemos en la realización verdadera los antepasados en tiempo cero de los sitios $(m,w)$ para todo $w\ge0$, eligiendo el predecesor izquierdo en los empates. Sólo contaremos sitios positivos, en $[1,m]$. Escribimos $L_m$ para la cantidad de sitios distintos así obtenidos. La selección es compatible desde cualquier corte y monótona en el destino espacial a tiempo fijo, como en [objetivo.md](objetivo.md) §§20–22. Para la misma fila fija, las posiciones iniciales elegidas son **no crecientes en el tiempo de llegada**. En efecto para llegar más tarde, al retroceder hasta la época de la primera llegada se está en un sitio a lo sumo $m$, y desde ahí se usa la monotonía espacial. La lista se puede construir con tiempos racionales y el tiempo cero por la actividad local finita de la fila final.

Afirmamos
$$
      \mathbb E L_m\le C_K m a_m^{3/2}(\log(2+m))^{9/4} .
 \tag{ListaTemporal}
$$
Basta mirar hasta tiempo $C_0m$ con $C_0$ grande fijo tal que $c C_0>2$ uniformemente. Por (TubBi) o [G] (OriM), el antepasado de $(m,C_0m)$ está a la izquierda de cero salvo probabilidad menor que cualquier potencia negativa de $m$, pues $R_{C_0m}/m\le C m^{-1/4}$. Por monotonía se cubren de una vez todas las épocas posteriores. En la excepción usamos $L_m\le m$.

Cubrimos $[0,C_0m]$ por el tramo inicial hasta $2\sqrt m$ y tramos $[u,2u]$ a partir de $u=2\sqrt m$ duplicando $u$, permitiendo exceso en el último. En el régimen de récord podemos aumentar la constante delante de $\sqrt m$ según las cotas fijas en $m/t$ para que $u/2\ge\sqrt t$. El costo inicial es $O(\sqrt m)$ por el cono de Poisson en el último destino de ese tramo y la monotonía. En efecto la máxima distancia que puede remontarse por filas sucesivas en una duración $v$ está dada por las últimas marcas sucesivas y tiene ley Poisson de media $v$.

Para $[u,2u]$ retrocedemos hasta el corte común $u/2$. Salvo probabilidad exponencialmente pequeña en $u$, todos los destinos usan allí sitios de $[m-\lceil4u\rceil,m]$, por el cono hacia $(m,2u)$. Para esos sitios contamos los antepasados distintos en tiempo cero, sin condicionar en el cono. Subdividiendo el intervalo en piezas de largo $\le\lfloor R_{u/2}\rfloor$ y usando (CuantilBilateral) a duración $u/2$, el costo esperado es
$$
 C(1+u/R_{u/2}) B_{u/2}\sqrt{a_{u/2}}(\log(2+u))^{9/4}
       \le C' u a_u^{3/2}(\log(2+u))^{9/4}.
$$
La excepción cuesta $O(m e^{-c_1u})$. Como $u a_u^{3/2}=u^{1/4}B_u^{3/4}$ y el cociente de $B$ a tiempos crecientes tiene exponente inferior $1/3$, el costo es sumable con el de la última escala. Además $m a_m^{3/2}\ge\sqrt m$, lo que incorpora el costo inicial. Esto demuestra (ListaTemporal).

Al dar los sitios de la lista y sus alturas iniciales ancladas en $h_0(0)=0$ se puede reconstruir $Y'$ dados $Y$ y los relojes auxiliares. Para ello se toman, hacia cada destino hasta $T$, los caminos que arrancan en los sitios dados, además de todas las opciones de entrada desde la fila cero, con altura conocida por $Y$. Un óptimo con antepasado no positivo debe entrar desde esa fila y se puede usar la altura verdadera de la entrada al entrar. Al menos un óptimo queda así representado para todo destino, y la altura de la fila $m$ en cero también se conoce. No hace falta pagar qué antepasado usa cada llegada ni los tiempos de cambio.

Si el máximo de los módulos de las alturas iniciales del bloque es $\le m^3$, el costo en entropía del mensaje es a lo sumo $C(1+\mathbb E L_m)\log(2+m)$ incluyendo el conocimiento del número de sitios y el bit de éxito. En el fallo, de probabilidad $O(m^{-4})$ por los momentos locales y la suma de los módulos de los gradientes, se entrega $Z$ entero. El aporte a la entropía de esa rama es $O(1)$ usando como distribución de comparación la de $m$ enteros independientes de masa proporcional a $e^{-|x|}$ y Cauchy–Schwarz. Por tanto
$$
    I(Z;Y'\mid Y)
         \le I(Z;Y',\text{relojes auxiliares}\mid Y)
         \le C(1+\mathbb E L_m)\log(2+m).
$$
La primera información tras dar los relojes solos es cero y la salida se reconstruye agregando el mensaje. Esto concluye (EntropiaOrigenTemporal). El costo tampoco necesita que el mensaje se construya sin mirar el futuro después de $T$.

### 8.2. Consecuencia para un cambio de historia

Si $n\ge0$ y $g$ es una función de la salida hasta cero, de segunda norma finita, del nuevo peso se sigue
$$
   |\langle p,g\rangle-\langle p,Q_n g\rangle|
          \le C_K\sqrt{\frac{m\mathfrak b_m}{1+n}\mathcal D_m(g)}
$$
para todo predictor de §3 con $|Y_0|\le1$. Se tiene además la variante de (CambiarMomento) con la misma mejora en la entropía, incluyendo $Y_0=X_1$ de §6 en la fila de salida.


## 9. Información por unidad de tiempo y costo de acercar la entrada una fila

Sean $A_j$ las trayectorias de incrementos de altura de las filas $j$ **en toda la recta temporal**, $C_j$ sus pasados hasta cero, $W_j$ los incrementos en $(0,1]$. Para $m\ge1$ definimos
$$
      \mathfrak i_m=I(W_m;A_0\mid C_m),\qquad
      \ell_m=I(W_m;A_0\mid C_m,A_{-1}).
$$
Son finitas. Las épocas de los saltos de $W_m$ son independientes de todos los otros datos en cada expresión. Las amplitudes son una palabra discreta de entropía finita al promediar en esos tiempos, como en §1. En los dos regímenes de §8 se obtiene
$$
 \boxed{\displaystyle
   \mathfrak i_m\le C_K\mathfrak b_m,\qquad
   0\le\ell_{m+1}\le\ell_m=\mathfrak i_m-\mathfrak i_{m+1}
                         \le C_K\mathfrak b_m/m .}
 \tag{FilaSiguiente}
$$
Así, incluso dando simultáneamente **todo el pasado de la salida y toda la trayectoria de una fila anterior**, la información ganada al acercarse una sola fila en el tándem tiene un factor adicional $1/m$ con respecto al mayorante para la información total. El costo es de orden a lo sumo $m^{-1-3\zeta/2}(\log(2+m))^{13/4}$ con la potencia disponible.

### 9.1. El límite de información

Para un entero $T\ge1$ sea $\mathfrak i_m(T)=I(A_0;A_m|_{(0,T]})$, usando la barra vertical del segundo argumento para restringir la trayectoria. Se tiene
$$
          \mathfrak i_m=\lim_{T\to\infty}\frac{\mathfrak i_m(T)}{T}.
 \tag{TasaInformacion}
$$

En efecto por la regla de la cadena y traslación temporal el cociente es la media sobre $j=0,\ldots,T-1$ de $I(W_m;A_0\mid A_m|_{(-j,0]})$, con dato de condicionamiento vacío si $j=0$. En cada sumando podemos dar las épocas de $W_m$ en el condicionamiento y tomar la diferencia de dos entropías condicionales de su palabra de amplitudes. La palabra también tiene entropía incondicional finita, comparando con un largo de Poisson y amplitudes geométricas. Ambas entropías convergen por convergencia de martingalas para una partición finita y truncación con el costo de la cola de esa palabra. Esto da (TasaInformacion). Por la propiedad de Markov en filas para las trayectorias completas, $A_{-1}$ es condicionalmente independiente de $(W_m,C_m)$ dado $A_0$. Por tanto $\ell_m=\mathfrak i_m-\mathfrak i_{m+1}$ por regla de la cadena y traslación espacial, y además
$$
 \ell_m=\lim_{T\to\infty}
       T^{-1}I(A_0;A_m|_{(0,T]}\mid A_{-1}).
$$
Al avanzar a la fila siguiente en el segundo argumento de esta última fórmula basta conocer los incrementos de la fila $m$ en $(0,T]$, el gradiente $\eta_{m+1}(0)$ y un reloj futuro independiente. Así
$$
 I(A_0;A_{m+1}|_{(0,T]}\mid A_{-1})
     \le I(A_0;A_m|_{(0,T]}\mid A_{-1})
                            +\mathsf H(\eta_{m+1}(0)).
$$
La entropía añadida desaparece en el límite y queda $\ell_{m+1}\le\ell_m$.

### 9.2. El costo de un intervalo de largo proporcional a la distancia

Tomamos $m$ grande y $u=m/8$. Damos como datos auxiliares los relojes de todas las filas positivas, en todos los tiempos, conjuntamente independientes de $A_0$. Consideremos la salida en $(0,u]$. En $-u$ todos sus antepasados elegidos y el del destino $(m,0)$ están en $[\lceil m/2\rceil,m]$ salvo probabilidad exponencial en $m$ por el cono hasta $(m,u)$ y la monotonía del antepasado en el tiempo de llegada. La cantidad de esos antepasados en el éxito se acota por el número de antepasados distintos en $-u$ de los sitios $[\lceil m/2\rceil,m]$ en tiempo cero. En efecto toda trayectoria elegida en el éxito pasa a tiempo cero por ese mismo intervalo y tiene el prefijo elegido desde allí. Por (CuantilBilateral) y subdivisión como en (ListaTemporal) la esperanza de la cantidad en el éxito es a lo sumo
$$
              C m a_m^{3/2}(\log(2+m))^{9/4}.
$$
Agregamos en el éxito que todas las alturas de ese intervalo en $-u$, ancladas en su sitio final, tengan módulo $\le m^3$. Se revela la lista de antepasados con esas alturas. Así se reconstruye la salida en $(0,u]$ a partir de la lista y los relojes positivos, comparando con todos los caminos desde la lista y restando la altura obtenida para $(m,0)$. En el fallo, de probabilidad $O(m^{-4})$, basta dar las amplitudes verdaderas de los saltos de la fila $m$, porque sus tiempos se conocen. Con un producto de geométricas dado el largo se acota el aporte de esa rama a la entropía condicional por una constante por la media de la corriente en el fallo. Es $O(1)$ por Cauchy–Schwarz y la segunda norma $O(m)$ de la corriente, sumando las normas en intervalos unitarios.

En consecuencia la entropía de las amplitudes de la salida de ese intervalo, condicionada a los relojes positivos, es a lo sumo $C_K m\mathfrak b_m$. Lo mismo vale en todos sus trasladados y en una parte de un intervalo. Usando los mismos relojes auxiliares para todos los tramos, por subaditividad de la entropía condicional se obtiene
$$
              \mathfrak i_m(T)\le C_K(1+T/u)m\mathfrak b_m .
$$
No se están sumando informaciones mutuas sin condicionamiento. Dividir por $T$ y tomar el límite da la cota para $\mathfrak i_m$. Para $\ell_m$ se suman las diferencias desde $\lfloor m/2\rfloor$ hasta $m$ y se usa la monotonía demostrada, con $\mathfrak b_{\lfloor m/2\rfloor}\le C\mathfrak b_m$ para $m$ grande. Las distancias acotadas se cubren con la entropía de una palabra de amplitudes. Esto termina (FilaSiguiente).

### 9.3. Pruebas observables

Por Pinsker y (FilaSiguiente), para toda $|F|\le1$ de $C_m,W_m$ se tiene
$$
 \boxed{\displaystyle
  \|\mathbb E[F\mid C_m,A_0]-\mathbb E[F\mid C_m,A_{-1}]\|_2
                      \le C_K\sqrt{\mathfrak b_m/m}.}
 \tag{CompararEntradas}
$$
Se puede poner el supremo en $F$ dentro de la norma como en [objetivo.md](objetivo.md) §44.5. En efecto la primera predicción coincide con la que también observa $A_{-1}$ por Markov en filas. En el récord con $m\asymp t$ la cota es
$$
   C_K t^{-1/2}d^{3/4}(\log t)^{13/8}
                  \le C'_K d^2\,t^{-1/12}(\log t)^{13/8},
$$
ya que $d\ge t^{-1/3}$.

En particular, para toda función $F$ de una corriente hasta tiempo uno con $|F|\le1$ y $\Pi_0 F=0$,
$$
     \|K^m F\|_2^2\le 2\mathfrak i_m \le C_K\mathfrak b_m .
$$
Basta condicionar primero en $(C_m,A_0)$ y aplicar Pinsker comparando con la predicción desde $C_m$, que es cero. La prueba vale para innovaciones acotadas que dependen de todo el pasado. En cambio en (CompararEntradas) el condicionamiento común en $C_m$ es esencial en la prueba. Quitar esa información por separado en los dos términos no es una contracción de su diferencia. Tampoco se ha obtenido la cota crítica de (PronosticoTemporal) para $H_z$.


## 10. La marca de prueba en la entrada o en la salida

Mantenemos las notaciones de §§8–9. Escribimos $k_j=f(\eta_j(0))$ en tiempo ordinario. Para la amplitud de [objetivo.md](objetivo.md) §46 tenemos las fórmulas exactas
$$
 \boxed{\begin{aligned}
 \mathfrak i_m&=I(k_m;A_0\mid C_m)
                = I(W_0;A_m\mid C_0),\\
 \ell_m&= I(k_m;A_0\mid C_m,A_{-1})
                = I(W_0;A_m\mid C_0,A_{m+1}) .
 \end{aligned}}
 \tag{TasaAmplitud}
$$
En particular (CompararEntradas) rige sin cambio para toda prueba acotada de $(C_m,k_m)$ y vale la misma comparación en norma total de las predicciones de $k_m$. En los últimos miembros de (TasaAmplitud) se observa **una unidad de la entrada**, cuyas épocas también pueden dar información sobre la salida. Las fórmulas no intercambian el papel de las amplitudes de entrada y de salida.

### 10.1. Invertir los dos lados en la tasa

Sea $Y_j^T=A_j|_{(0,T]}$. La regla de la cadena y traslación temporal dan exactamente para $T$ entero
$$
        I(Y_m^T;A_0\mid C_m)=T\mathfrak i_m .
$$
De hecho el mismo resultado rige para $T>0$ real por aditividad, monotonía y finitud al tiempo uno. También $I(Y_0^T;A_m\mid C_0)$ es aditiva en $T$, inicialmente con valores extendidos. Para cada $T$ ambas cantidades contienen el mismo término
$$
                   I(Y_0^T;Y_m^T\mid C_0,C_m).
$$

En efecto al revelar $A_0$ en el primer miembro se puede omitir la parte posterior a $T$, por causalidad y la independencia de los relojes de salida respecto de toda la entrada. El término restante aparte del indicado es $I(Y_m^T;C_0\mid C_m)$. En el otro orden, $Y_0^T$ es independiente de $C_m$ dado $C_0$, y el término restante es
$$
          I(Y_0^T;A_m|_{(T,\infty)}\mid C_0,C_m,Y_m^T)
     \le I(A_0|_{(-\infty,T]};A_m|_{(T,\infty)}
                          \mid A_m|_{(-\infty,T]}).
$$
Los dos restos son $\le\mathsf H(Z)$ por (EntropiaTandem), aumentando el horizonte del futuro a infinito en el segundo por continuidad creciente de la información. Para esta continuidad se aplica la caracterización por pruebas acotadas de [objetivo.md](objetivo.md) §44.3 a la divergencia entre la ley conjunta y el producto condicional correspondiente. En los regímenes de §8 los restos son incluso $\le C_K m\mathfrak b_m$. A $m$ fijo, al dividir por $T$ y dejarlo crecer se deduce que las dos cantidades aditivas son idénticas. Esto da la segunda expresión para $\mathfrak i_m$ en (TasaAmplitud). Al avanzar una fila, por Markov en trayectorias completas se tiene
$$
 I(W_0;A_m,A_{m+1}\mid C_0)
             =I(W_0;A_m\mid C_0),
$$
y revelar primero $A_{m+1}$ da la segunda expresión para $\ell_m$.

### 10.2. Observar una amplitud de la salida

La información $I(Y_m^h;A_0\mid C_m)$ en duración $h$ es $h\mathfrak i_m$. Damos las épocas de $Y_m^h$ en el condicionamiento, lo que no cambia el valor por la independencia del reloj futuro. Cuando no hay marcas, no queda información. Cuando hay dos o más, la contribución es $o(h)$ porque se puede acotar por la entropía de la palabra de amplitudes dada la información previa y las épocas, comparando con un producto de geométricas. Su costo es a lo sumo una constante por
$$
    \mathbb E\left[(A_m(h)-A_m(0))
              \mathbf1_{\{\text{dos o más épocas}\}}\right]=O(h^{3/2})
$$
por Hölder, la cuarta norma acotada de la corriente en una unidad y la probabilidad $O(h^2)$.

Definimos $\mathcal L^1,\mathcal L^0$ como las leyes condicionales de $k_m$ dados $(C_m,A_0)$ y $C_m$, respectivamente. Sobre el evento de una única época en $w\in(0,h]$ se tiene la ley de inserción de esa época, pidiendo silencio en el resto. Al trasladar la época a cero, el pasado de salida está sujeto al silencio $E_w$ en $(-w,0)$ y la amplitud de la nueva época es $k_m$ en el ambiente ordinario. El silencio posterior es independiente de los datos usados y se integra. La información revelada por la amplitud, condicionados los tiempos, es entonces
$$
            e^w\mathbb E\big[\mathbf1_{E_w}
                   \mathrm{KL}(\mathcal L^1\Vert\mathcal L^0)\big].
$$

En efecto, bajo el traslado se conoce el pasado original hasta $-w$, y junto con el silencio se conocen todos los incrementos hasta cero. Como $E_w$ se lee en $C_m$, los núcleos condicionados en ese pasado, con o sin $A_0$, siguen siendo los mismos. La densidad de probabilidad de la única época es $e^{-h}\,dw$. Al dividir la integral por $h$ y hacer $h\downarrow0$ se obtiene $\mathbb E\mathrm{KL}(\mathcal L^1\Vert\mathcal L^0)$ por convergencia dominada, pues la entropía de $k_m$ es finita. Esto prueba la primera identidad de $\mathfrak i_m$. La de $\ell_m$ resulta por la misma resta de §9.1, ya que el dato $(C_m,k_m)$ se genera a partir de $A_0$ y relojes independientes de todas las filas anteriores.

Otra consecuencia de (TasaAmplitud), para todo $M\in L^2(C_m,k_m)$ con $\mathbb E[M\mid C_m]=0$, es
$$
       \|\mathbb E[M\mid A_0]\|_1\le
                     \sqrt{2\mathfrak i_m}\,\|M\|_2.
 \tag{InnovacionAmplitud}
$$
Para probarlo, contra una función de $A_0$ de módulo $\le1$ restamos sus proyecciones en $(C_m,k_m)$ y $C_m$ antes de multiplicar por $M$. Su diferencia tiene segunda norma $\le\sqrt{2\mathfrak i_m}$ por Pinsker en el otro orden del mismo producto condicional. Se puede aplicar a $M=W_a$ de [objetivo.md](objetivo.md) §46 trasladada a la fila $m$, con el centrado afirmado allí. El control estima una proyección y no el tamaño completo de esa innovación.

### 10.3. Insertar una marca en la entrada y observar la trayectoria completa de salida

Para $m\ge1$ en la construcción ordinaria añadimos ahora una época del reloj de la **fila cero** al tiempo cero. La amplitud es $k_0=f(\eta_0(0))$ antes de la inserción. La información $C_0$ siempre excluye esta época. Tomamos $A_j^+$ las trayectorias resultantes en las filas posteriores $j\ge1$, reancladas en cero. Se tiene
$$
 \boxed{\begin{aligned}
 \mathbb E\,\mathrm{KL}\big(
        \mathcal L(A_m^+\mid C_0,k_0)
           \Vert \mathcal L(A_m\mid C_0)\big)&\le\mathfrak i_m,\\
 \mathbb E\,\mathrm{KL}\big(
        \mathcal L(A_m^+\mid C_0,k_0,A_{m+1}^+)
           \Vert P_m(C_0,A_{m+1}^+;\cdot)\big)&\le\ell_m,
       \qquad P_m(C,D;\cdot)=\mathcal L(A_m\mid C_0=C,A_{m+1}=D).
 \end{aligned}}
 \tag{IntervenirTandem}
$$
En la segunda línea se evalúa la predicción ordinaria en el dato de la fila posterior **con la intervención**. La evaluación está bien definida por la primera línea en $m+1$, que implica continuidad absoluta conjunta con $C_0$. La primera línea ya incluye la ley de todo el pasado de la salida al comparar los dos experimentos.

**Prueba.** Por §10.1, para $h>0$,
$$
       I(Y_0^h;A_m\mid C_0)=h\mathfrak i_m,\qquad
       I(Y_0^h;A_m\mid C_0,A_{m+1})=h\ell_m.
$$
Denotemos por $D$ respectivamente un dato vacío o $A_{m+1}$. Escribimos cada información como la divergencia de la ley de $(C_0,D,Y_0^h,A_m)$ respecto del producto condicional con $(C_0,D,Y_0^h)$ de igual ley y $A_m$ sorteada de la ley ordinaria dada sólo $(C_0,D)$. El suceso $E_h$ de exactamente una época de $Y_0^h$ tiene probabilidad $h e^{-h}$ en ambas leyes. Retenemos la divergencia condicional en ese suceso multiplicada por su probabilidad y reducimos $Y_0^h$ al valor $k$ de la única amplitud. Si llamamos $\Lambda_h$ a la ley de $(C_0,D,k,A_m)$ bajo $E_h$ y $P$ al núcleo ordinario de $A_m$ dado $(C_0,D)$, la cota inferior para cada información es
$$
              h e^{-h}\,\mathrm{KL}(\Lambda_h\Vert
                     (\Lambda_h)_{C_0,D,k}\,P).
$$

La ley $\Lambda_h$ converge en variación total a la de $(C_0,D^+,k_0,A_m^+)$. En efecto, para imponer $E_h$ basta en los relojes ordinarios borrar las épocas de la fila cero en $(0,h]$ y poner una sola época uniforme allí. Comparamos con añadir en esos relojes ordinarios una época en cero. Si no había épocas ordinarias en las filas $-1,0,1$ durante $(0,h]$, las amplitudes de las dos inserciones son la misma y todas las trayectorias en las filas posteriores coinciden exactamente, pues nadie lee la discrepancia en la fila cero antes de su desaparición. El fallo tiene probabilidad a lo sumo $3h$. Los datos de la historia anterior en la fila cero siempre coinciden. La convergencia en variación total pasa entonces a ambos argumentos de la divergencia, pues $P$ es un núcleo fijo. Por semicontinuidad inferior, dividiendo por $h$ y haciendo $h\downarrow0$ queda (IntervenirTandem). La semicontinuidad se sigue de la fórmula variacional de la entropía relativa aplicada a cada prueba acotada.

Por Pinsker la segunda línea da una cota $C_K\sqrt{\mathfrak b_m/m}$ en segunda norma para la diferencia de las dos predicciones, simultánea para todas las pruebas de módulo a lo sumo uno de la trayectoria de la fila $m$. El dato $A_{m+1}^+$ es común a ambas. Para el cambio sin ese dato sólo se obtiene la primera cota con $\sqrt{\mathfrak i_m}$ en la diferencia. Los símbolos $+$ en este apartado denotan inserción y no se refieren a la convención de [I] para el premio de un puente sin acceso.


## 11. Comparación con una innovación espacial y la suma de las proyecciones

**Resultado en el fallo de potencia de [objetivo.md](objetivo.md) §§46–47.** Usamos el descuento continuo $a=-\log(1-1/(DR))$, la pendiente de base $r=\rho$, $c=v'(r)$, $H_a,G_a,Y_a$ de aquellos apartados. Sea $P_i$ la proyección en $\mathcal T_i=\sigma(C_j:j\ge i)$ con las historias hasta cero. Es una familia decreciente. Ponemos
$$
 \begin{aligned}
   \xi_i(u)&=\eta_i(u)-r, \qquad
   V_i=\int_0^\infty e^{-au}\xi_i(u)\,du,\quad
   F_i=H_a(A_i),\\
   Z_i&=F_{i-1}+\xi_i(0)-F_i,\qquad
   D_i=Z_i-P_iZ_i,\qquad
   \sigma_a^2=2a\|Y_a\|_2^2\asymp_D H^2/R .
 \end{aligned}
$$
Se cumple $P_i Z_i=aP_i V_i$ por §47.4 de aquella nota. Para el descuento espacial $\lambda=e^{-a/c}$ definimos
$$
       S_i=\sum_{k\ge0}\lambda^k \xi_{i-k}(0),\qquad
       F'_i=P_iS_i,\qquad D'_i=(P_{i-1}-P_i)S_i .
$$
Las series convergen en segunda norma. Se comparan dos innovaciones usando **la misma filtración de historias**, más rica que observar sólo gradientes. La igualdad que determina $\xi_i(0)$ a partir de $C_{i-1},C_i$ se obtiene con (Cola), leyendo el reloj anterior a cero de la fila $i$ a partir de $C_i$, pues todos sus saltos son positivos.

Con $B_R$ de (EscBi),
$$
 \boxed{\begin{aligned}
       \|P_i V_i\|_2&\le C_D H,\\
       \|D_i-D'_i\|_2^2&\le C_D B_R H/R=o(\sigma_a^2),\\
       \left\|a\sum_{i=1}^m P_i V_i
                 -(1-\lambda)\sum_{i=1}^m F_i\right\|_2
          &\le C_D\big((1+m/R) B_R+\sqrt{m B_R H/R}\big).
 \end{aligned}}
 \tag{ProyeccionSuma}
$$
En particular, uniformemente para $m=O(R)$, la última diferencia es $o(H)$. La primera y segunda cotas permiten obtener la segunda fórmula de (TiempoPorFila) uniformemente hasta $1\le m\le m_*(R)$ para **cualquier** $m_*(R)=o(R)$. Para $m\asymp R$ queda un término explícito con el campo $F_i$.

### 11.1. El costo de la proyección sobre el futuro espacial de pasados

Se tiene $P_i V_i=\mathbb E[V_i\mid C_i]$. En efecto los pasados posteriores se generan a partir de $C_i$ y relojes de las filas siguientes independientes de todos los datos hasta la fila $i$ en todo tiempo. En la primera estimación de (SepararBiTiempo) también se puede tomar el pasado de **la misma fila** que el gradiente observado, esto es
$$
         \|\mathbb E[\xi_i(x)\mid C_i]\|_2
                \le C\alpha(x),\qquad x\ge H^{1/10} .
$$

En efecto, en §7.2 la prueba de norma dos se toma en el pasado de la fila cero hasta $-x$ frente a $Y_0(0)$. La característica del destino del pasado tiene entonces centro $cw+cx$ a tiempo $w$ en vez de $cw+cx-1$. Sigue a la derecha de la misma frontera con el margen requerido. Las sustituciones se detienen en $-x$, de modo que no aparece ninguna nueva dependencia de los relojes de la observación centrada después de ese corte. El resto del argumento de desacuerdos y las cotas en los cortes son idénticos. Por Minkowski y $\alpha(x)\le d\max(1,\sqrt{R/x})$ resulta
$$
       \|P_i V_i\|_2\le C H^{1/10}
              +C\int_{H^{1/10}}^\infty e^{-ax}\alpha(x)\,dx
                  \le C_D H .
$$

### 11.2. Un error pequeño en altura y otro en innovación

Se cumple
$$
    \|G_a(A_i)-S_i\|_2\le C_D B_R,\qquad
    \|F_i-F'_i\|_2\le C_D B_R .
 \tag{DescuentoEspacial}
$$
Para verlo escribimos $L_i(u)=h_i(u)+ri-v(r)u$ y $n(u)=\lfloor cu\rfloor$. Por (CarBi) desde $H^{1/1000}$ y antes por el costo crudo $C(1+u)$ de los gradientes e incrementos locales,
$$
     \|L_i(u)-L_{i-n(u)}(0)\|_2
                           \le C(1+u/R)^{1/2} B_R.
$$
Usamos que $B_R\ge R^{1/3}$, y para $u\ge R$ que $B_u/B_R\le(u/R)^{1/2}$.

Por la integración por partes de §47.2, descontando $L_i(u)-L_i(0)$ con los pesos $a e^{-au}\,du$, se paga $O_D(B_R)$ por reemplazar esa diferencia por
$$
          L_{i-n(u)}(0)-L_i(0)=\sum_{k=0}^{n(u)-1}\xi_{i-k}(0).
$$
La integral de esta última expresión es $\lambda S_i$, pues el índice $k$ se cuenta a partir de $(k+1)/c$. Se puede quitar el factor $\lambda$ a costo $O(1)$ por la cota cruda $(1-\lambda)\|S_i\|_2\le C$. Esto da la primera cota de (DescuentoEspacial). La segunda sigue por $P_i G_a(A_i)=F_i$ con la misma independencia de §11.1.

Escribamos $E_i=F_i-F'_i$. Como $\xi_i(0)$ es medible en $\mathcal T_{i-1}$ y $S_i=\xi_i(0)+\lambda S_{i-1}$, tenemos
$$
 \begin{aligned}
     D'_i&=\xi_i(0)+\lambda F'_{i-1}-F'_i,\\
     D_i-D'_i&=E_{i-1}-E_i+(1-\lambda)F'_{i-1}-aP_i V_i,\\
     P_i E_{i-1}-E_i&=aP_i V_i-(1-\lambda)P_i F'_{i-1}.
 \end{aligned}
$$
La última igualdad resulta al proyectar en $\mathcal T_i$. Por (DescuentoEspacial), $\|G_a\|_2\le C_D H$ de §47 y §11.1, obtenemos $\|P_iE_{i-1}-E_i\|_2\le C_D H/R$.

Aprovechamos ahora la igualdad de normas de $E_{i-1}$ y $E_i$ por estacionariedad espacial. Por Pitágoras,
$$
 \|(I-P_i)E_{i-1}\|_2^2
      =\|E_i\|_2^2-\|P_iE_{i-1}\|_2^2
      \le 2\|E_i\|_2\,\|E_i-P_iE_{i-1}\|_2
      \le C_D B_R H/R.
$$
Se concluye para $D_i-D'_i=(I-P_i)(E_{i-1}+(1-\lambda)F'_{i-1})$ porque el costo del último término en norma es $O_D(H/R)$. Finalmente al sumar la segunda identidad anterior se paga a lo sumo $2 C_D B_R$ en los extremos y $C_D\sqrt{m B_R H/R}$ por la suma de las innovaciones, ortogonales por ser diferencias de martingala en la misma filtración decreciente. En la suma con peso $1-\lambda$ reemplazamos $F'_{i-1}$ por $F_{i-1}$ a costo $C_D m B_R/R$ y cambiamos los extremos a costo $O_D(H/R)$. Esto prueba (ProyeccionSuma), usando $B_R/H\le R^{-1/9}$ de (PromedioGradiente).

### 11.3. El coeficiente y el largo de la suma

También se obtiene el coeficiente de (TiempoPorFila) directamente. Por la primera identidad para $D'_i$,
$$
      S_i-F'_i=D'_i+\lambda(S_{i-1}-F'_{i-1}),\qquad
      \|D'_i\|_2^2=(1-\lambda^2)\|S_i-F'_i\|_2^2 .
$$
Se usó ortogonalidad en el corte $i-1$ y estacionariedad. Por (DescuentoEspacial), $\|S_i-F'_i\|_2=\|Y_a\|_2+O_D(B_R)$, siendo $\|Y_a\|_2\asymp_D H$. Como $(1-\lambda^2)/(2a)\to 1/c$ en el sentido de error uniforme, resulta
$$
                 \|D'_i\|_2^2=(1/c+o(1))\,\sigma_a^2 .
$$
Lo mismo vale para $D_i$ por (ProyeccionSuma), sin requerir la comparación por polarización de §47.3. La ortogonalidad de los $D_i$ y
$$
      \left\|\sum_{i=1}^m (Z_i-D_i)\right\|_2
                 \le C_D m H/R
                 \le C'_D\sqrt{m/R}\,\sqrt m\,\sigma_a
$$
dan la extensión en $m=o(R)$. A distancia comparable con $R$, la aproximación resultante para la suma es
$$
     \sum_{i=1}^m Z_i
        =\sum_{i=1}^m D'_i+(1-\lambda)\sum_{i=1}^m F_i+o_{L^2}(H).
$$
No se ha probado que las dos sumas de la derecha sean ortogonales ni que la segunda sea despreciable.


## 12. Un control más fino del transporte a lo largo de la característica

**Resultado en el mismo fallo de potencia.** Seguimos §11 y [objetivo.md](objetivo.md) §48. Para $m$ entero con $H^{1/1000}\le u=m/c\le t$ ponemos
$$
   G=G_a(A_0),\qquad G'=G_a(T_u A_m),\qquad
   F=H_a(A_0),\qquad F'=H_a(T_u A_m),
$$
y $Y=G-F,\ Y'=G'-F'$. Entonces, con $L(u)=\log(2t/u)$,
$$
 \boxed{\begin{aligned}
  |\mathbb E[Y(G-G')]|&\le C_D \sigma_a^2 R_u L(u)^{1/4},\\
  \|F-F'\|_2^2+\|Y-Y'\|_2^2
                &\le C_D \sigma_a^2 R_u L(u)^{1/2}.
 \end{aligned}}
 \tag{TransporteDosEscalas}
$$
La prueba usa la identidad al doblar $m$ del operador de las corrientes trasladadas. Se paga aún una pérdida logarítmica por localizar la historia de la fila de salida. El segundo mayorante mejora el de (TransportePronostico) si $u/t\to0$, pues
$$
 \frac{\sigma_a^2 R_u}{H B_u}
              \le C_D\frac{R_u/R}{B_u/H}\le C_D(u/t)^{1/4}.
$$

### 12.1. El origen en un corte, con cola exponencial

Necesitamos la siguiente versión de (EntradaCuantil) de [borde_actividad.md](borde_actividad.md) §11.1. Se controla toda una corona y se permite empezar en horizontes menores.

Si $s\ge H^{1/1000}/2$, $1\le z\le s^{1/10}$, entonces en el equilibrio ordinario del récord
$$
  \mathbb P\{\text{algún óptimo hacia }(j,s)
             \text{ parte a distancia }> z R_s
                        \text{ de }j-cs\}\le C e^{-c_1z^2}.
 \tag{OrigenExponencial}
$$
Aquí la partida es al tiempo cero. La estimación es uniforme en $j$ y no usa la elección de un óptimo único.

Para justificar los horizontes menores recordamos que [I] §7.2 demuestra (PuBi) desde $s_0=H^{1/30000}$, en un margen que contiene todas las pendientes de la prueba siguiente. Por [descendientes.md](descendientes.md) §5.1 con el umbral inicial cambiado a $s_0$, el déficit de la recta o del puente en la dirección exacta con redondeo tiene momento exponencial acotado a parámetro $c_2/(B_x+s_0^{3/4}x^{1/4})$ para todo $x\ge s_0$. En efecto la inducción se inicia en $[s_0,2s_0]$ con la cota determinista y sólo necesita (PuBi) en primera media y la excepción de acceso exponencial en ambas mitades. Para $x\ge H^{1/1000}/2$ se tiene $s_0^{3/4}x^{1/4}\le B_x$, pues $s_0^9\le x$ y $B_x\ge x^{1/3}$. El déficit de puente se toma para $H^+$ y se paga aparte la falta de acceso.

Pongamos $X_i=h_i(0)-h_0(0)+ri$. Para $\epsilon>0$ fijo pequeño y $k\ge0$ se cumple
$$
    \mathbb P\left(\max_{|i|\le 2^{k+1} zR_s}X_i
                      >\epsilon\,2^k z^2 B_s\right)
                \le C_\epsilon e^{-c_\epsilon 2^{k/2}z^2}.
 \tag{CoronaEntrada}
$$

Tomamos $\beta=\epsilon_1 z a_s$ con $0<\epsilon_1<\epsilon/16$ y $x=A_* 2^k s$. Elegimos $A_*$ grande fijo tal que $a_x\le\beta$ y $n=\lceil2^{k+1}z R_s\rceil\le\kappa\beta x/4$ con $\kappa$ de [I] (OrdBi). El margen se cumple porque $z a_s\le s^{-3/20}$. En la comparación con un horizonte largo $T=L_*^J x_0$ con $x\le x_0<L_* x$ y $J\ge1$ usamos como en [I] §7.3 los horizontes $x_l=L_*^l x_0$ y perturbaciones $\beta_l=\vartheta^l\beta$ para $l<J$, $\beta_J=0$. Las constantes de (OrdBi) satisfacen $\vartheta L_*^{1/4}\ge2$, de modo que $\beta_l/a_{x_l}\ge 2^l\epsilon_1 z A_*^{1/4}2^{k/4}$ para $l<J$.

En cada enlace de (OrdBi), salvo error $C\exp(-c_3(\beta_l/a_{x_l})^2)$, se obtiene simultáneamente la comparación en $[0,n]$ para el signo negativo y en $[-n,0]$ para el positivo. En este paso se usan los excesos de rectas de (PuBi) y el déficit de rectas recién justificado, con tolerancias fijas por $x_l\beta_l^2$ en duraciones $x_l,L_*x_l$. Para el desplazamiento del óptimo largo en la última losa la unión de coronas de [I] §7.2 sólo cuesta
$$
       C(1+\beta_l/a_{x_l})\sum_{b\ge1} e^{-c_4 b(\beta_l/a_{x_l})^2},
$$
que se absorbe en el mismo tipo de error. Estas comparaciones se necesitan sólo en los extremos de los dos intervalos.

En efecto, para el signo negativo el óptimo corto hacia cero parte a la derecha de todos los orígenes largos en el corte para el destino $n$, y por monotonía también para los destinos intermedios. Para el positivo el corto hacia cero parte a la izquierda de los largos hacia $-n$ y también hacia los destinos intermedios. En ambos casos el intercambio de colas da la comparación deseada entre la altura de cada sitio menos la de cero en los dos horizontes, siendo mayor la diferencia corta. Se suma el costo en $l$. Así, en el perfil de horizonte $T$ con entrada lineal a pendiente $r$, simultáneamente para $|i|\le n$ la diferencia centrada hacia $i$ se mayoriza por
$$
       \beta |i|+ W_{x_0}^i(r')-W_{x_0}^0(r'),\qquad
           r'=r-\operatorname{sgn}(i)\beta ,
$$
con $W$ de la recta corta. Aquí $\beta n\le\epsilon\, 2^k z^2 B_s/4$. El déficit en cero y el exceso máximo de $W$ en el intervalo, a tolerancias $\epsilon\,2^k z^2 B_s/4$, cuestan $C_\epsilon e^{-c_\epsilon 2^{k/2}z^2}$. En efecto $B_{x_0}/B_s\le C2^{k/2}$ y se cubre con $C(1+2^k z)$ ventanas de (PuBi), factor que se absorbe. Se permite el redondeo de la entrada con fase uniforme por su costo de dos unidades. Promediando en $T$ y pasando al equilibrio de [A] como en [I] §7.3 se obtiene (CoronaEntrada), pues para cada $s,z,k$ el intervalo es finito.

Finalmente observamos en el sitio de partida característico $j-\lfloor cs\rfloor$ y tomamos como ancla su altura a tiempo cero. Si el origen dista de él $|i|$ filas, en las coronas $2^k z R_s\le |i|<2^{k+1}z R_s$ se usa (CoronaEntrada) trasladada. Por las rectas de pendiente $r\pm\theta z a_s$ y la parábola superior de (CU), el premio inclinado del puente a ese destino está por debajo de
$$
          s v(r)+C\theta^2 z^2 B_s
              +\epsilon z^2 B_s-\theta z a_s |i|+\theta z a_s
$$
simultáneamente en los $i$ con acceso, salvo probabilidad $C_\epsilon e^{-c_\epsilon z^2}$ por (PuBi). El candidato desde el ancla tiene premio inclinado al menos $s v(r)-\epsilon z^2 B_s$ con el mismo error por el déficit y la cola del cono. Tomamos $\theta$ pequeño y después $\epsilon$ mucho menor. La penalización domina en todas las coronas y sus excepciones se suman con costo $C e^{-c_1 z^2}$. Al reducir $z$ por un factor dos se absorbe el redondeo de $cs$, cubriendo los $z$ acotados con la constante. Esto prueba (OrigenExponencial).

### 12.2. Información útil de la entrada

En la prueba de [objetivo.md](objetivo.md) §48.2 tomamos ahora
$$
      w=\min\{u,A_* \sqrt{L(u)} R_u\}
$$
con una nueva constante $A_*$ grande. Las dos copias de entrada son condicionalmente independientes dada la trayectoria hasta $w$, y los relojes de las filas positivas son comunes e independientes de ambas entradas. Si $w>u/2$, reemplazamos $w$ por $u$ conservando $w\le 2A_*\sqrt{L(u)}R_u$.

Cuando $w\le u/2$, en cada ambiente se aplica (OrigenExponencial) en duración $s=u-w$ hacia el destino $(m,u)$ con tolerancia $cw/2$. La razón de esta tolerancia a $R_s$ está entre constantes por $A_*\sqrt{L(u)}$ y en particular es $\le s^{1/10}$ para todo índice suficientemente grande, ya que $\log t\le3\log H$ y $u\ge H^{1/1000}$. Al ser el centro de origen $cw$, en ambas versiones hay un óptimo desde un sitio positivo en el corte, salvo probabilidad $\le C(u/t)^8$ eligiendo $A_*$ grande según el compacto. Se prolonga la comparación a todos los tiempos anteriores de la fila $m$ con el intercambio de prefijos de §48.2. Para $w=u$ el acuerdo es exacto.

Sea $\widetilde F'$ la copia de $F'$ obtenida así. Por los cuartos momentos de §48.2 se tiene $\|\widetilde F'-F'\|_2\le C_D H(u/t)^2$. Entonces
$$
  |\mathbb E[Y F']|
         \le \sqrt w\,\sigma_a\|F'-F\|_2+C_D H^2(u/t)^2 .
 \tag{CruceHistoria}
$$
En efecto $\mathbb E[Y F]=0$ y al probar $Y$ contra $\widetilde F'-F$ se puede reemplazar $Y$ por su predicción hasta $w$. La segunda norma de ésta es a lo sumo $\sqrt w\,\sigma_a$ por §48.3. El par $(\widetilde F',F)$ tiene la misma ley que $(F',F)$.

### 12.3. Doblar la distancia en filas

Usamos $U_m=T_{m/c}K^m$ en el espacio de la trayectoria bilateral. Es una contracción y $U_{2m}=U_m^2$ por las traslaciones. Escribimos
$$
     e(u)=\langle Y,(I-U_m)G\rangle,\qquad
     d(u)=\langle Y,(I-U_m)Y\rangle=\tfrac12\|Y-Y'\|_2^2,
       \qquad A(u)=\sigma_a^2 R_u .
$$
En los productos se identifica $Y,G$ con las funciones de la trayectoria inicial. Por (EscBi)
$$
 B_u^2\le C_D A(u),\qquad H^2(u/t)^2\le C_D A(u),
$$
pues $B_u/H\le (R_u/R)^{1/2}$ y $R_u/R\ge (u/t)^{3/4}$. Tenemos $d(u)=e(u)+\mathbb E[YF']$ y $\|F-F'\|_2\le\sqrt{2d(u)}+C_D B_u$ por la primera línea de (TransportePronostico). Usando (CruceHistoria) y Young queda
$$
            d(u)\le 2|e(u)|+C_D A(u)L(u)^{1/2}.
 \tag{CostoCruce}
$$

Para $2u\le t$, por el semigrupo se cumple exactamente
$$
   2 e(u)-e(2u)=\langle(I-U_m^*)Y,(I-U_m)G\rangle .
$$
La primera norma en el producto de Cauchy–Schwarz es a lo sumo $\sqrt{2d(u)}$ por contracción y la segunda a lo sumo $C_D B_u$ por proyección. Aplicando (CostoCruce) se obtiene
$$
   2|e(u)|\le |e(2u)|+
         C_D \sqrt{|e(u)|}\sqrt{A(u)}
           +C_D A(u)L(u)^{1/4}.
$$

Tomamos $\epsilon>0$ suficientemente pequeño para que $2-\epsilon>2^{3/4}$. Por Young
$$
       (2-\epsilon)|e(u)|
              \le |e(2u)|+C_{\epsilon,D}A(u)L(u)^{1/4}.
$$
Como $A(2u)\le 2^{3/4} A(u)$ y $L(2u)\le L(u)$, la razón $|e(u)|/(A(u)L(u)^{1/4})$ se acota por una constante más un múltiplo estrictamente menor que uno de la razón a escala doble. A $t/2<u\le t$ basta la cota cruda $O_D(H^2)$ para $|e(u)|$ y $A(u)\asymp_D H^2$. Se itera en los enteros de filas hasta esa escala para concluir la primera línea de (TransporteDosEscalas), y se vuelve a (CostoCruce) para la segunda.

**Límite.** La cota de $\|F-F'\|_2$ no se introduce por separado como hipótesis. La pérdida de $L(u)^{1/2}$ en (CostoCruce) viene de usar la cuarta norma ordinaria de $F'$ en el fallo del acuerdo. Si se pudiese probar $|\mathbb E[YF']|\le d(u)/2+C_D A(u)$ sin ella, la misma iteración permitiría retirar los dos logaritmos.

