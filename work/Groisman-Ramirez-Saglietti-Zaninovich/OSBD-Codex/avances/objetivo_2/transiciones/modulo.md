# Módulo temporal lejos del dato inicial

## 1. Una malla de comparación

Mantenemos [cortes](cortes.md) con $0<a<S$, $A,b\ge1$, $H$ grande, $H\le(\log T)^{1/10}$ y $q=H^{1/3}$. Para $P^T$ sea $f$ un dato de la red como en (DatoCorte). Escribimos $U_t=U^{P^T}_t$ como en [tiempos](tiempos.md). Usamos la malla diádica de $[a,S]$ de $2^j$ intervalos de longitud $\delta_j=(S-a)2^{-j}$, y $t^{(j)}$ es el mayor punto de la malla que no excede $t$.

Para $J=\lceil L H\rceil$ con $L\ge1$ fijo se tiene, salvo probabilidad $\le e^{-b H}$, simultáneamente para $a\le t\le S$ y $|y|\le A q$ en la red, finitud y
$$
           |U_t(y)-U_{t^{(J)}}(y)|
                        \le C (H+J)^{2/3} 2^{-J/3}.
 \tag{ModuloTiempos}
$$
La misma cota de fallo vale en la referencia para cualquier familia finita de entradas reales que satisfaga (DatoCorte) y cualquier lista finita de observaciones en esa ventana en el continuo. El carácter finito en este último enunciado bastará, con una cota uniforme en las cardinalidades.

## 2. Dos vecinos a una escala intermedia

Sea $J\le j\le j_*=\lfloor(5/6)\log_2 T\rfloor$, $\delta=\delta_j$, $Q=(H+j)^{1/3}$. Consideremos vecinos $s,t=s+\delta$ de la malla. Mostraremos que, para cualquier $B$ fijo, salvo probabilidad $\le e^{-B(H+j)}$,
$$
           |U_t(y)-U_s(y)|\le C_B Q^2\delta^{1/3}
                          \qquad (|y|\le A q+1).
 \tag{DosInstantes}
$$
Damos los detalles a estas escalas, que incluyen $H+j$ de orden $\log T$.

En el tiempo macroscópico $s$, con el costo de fallo deseado, se tiene
$$
  \begin{aligned}
  U_s(z)&\le C Q^2+C Q|z| && (z\in\mathcal G),\\
  U_s(z)&\ge-C Q^2 && (|z|\le A q+3).
  \end{aligned}
$$
En efecto se aplica (TechoRecta) de [techos](../cuantitativo/techos.md) en duración $s$ con $D=C_0 Q$ grande, $\eta$ fijo pequeño frente a $k$, usando $\min(|x|,|z|)\le|z|$ y $|x|\le |z|+|x-z|$ en (DatoCorte). Se reserva penalidad de al menos $Q|x-z|$. El ancla y (PisoCaja) dan la segunda cota. En la ventana de esa cota por tanto se pueden usar sólo orígenes de módulo $\le C_1 Q$ con $C_1$ fijo grande.

Además, simultáneamente para $|z|,|y|\le A q+3$ se tiene
$$
          |U_s(z)-U_s(y)|\le
               C_2 \delta^{1/3}(Q^2+Q\delta^{-2/3}|z-y|).
$$
Como en (PerfilCorte), se usa (ModuloCaja) en la caja de orígenes recortada con $h=Q\delta^{2/3}$ en las unidades comunes, $D=C_3 Q$, $u=C_3\sqrt{H+j}$. La distancia $h$ tiende uniformemente a cero y $h\gg\Delta_T$ pues $T\delta\ge c T^{1/6}$. El costo del término gaussiano incluye $O(1+Q/h)$ ventanas, absorbible aumentando $C_3$. El término de red $T^{-1/3}(H+j)$ es menor que $Q^2\delta^{1/3}$ para $T$ grande. Tras estos controles el encadenamiento en la red da la cota.

Para la franja corta aplicamos (TechoRecta) y (PisoCaja) en sus propias unidades con $D=C_4 Q$ para obtener
$$
 \begin{aligned}
       P^T_{s,t}(z;y)&\le\delta^{1/3}
                       (C_5 Q^2-\lambda Q\delta^{-2/3}|z-y|),\\
       P^T_{s,t}(y;y)&\ge-C_5 Q^2\delta^{1/3}
 \end{aligned}
$$
para todo $z$ y todos los $y$ en el rango de (DosInstantes). Se trasladan los centros a nodos que cubren las salidas por $O(1+Q\delta^{-2/3})$ intervalos de radio dos en unidades de la franja corta. Se puede imponer $\lambda>C_2+1$ aumentando $C_4$ después de $C_2$, con $C_5$ fijo al final. Se absorbe el fallo de la unión en el mismo presupuesto, pues $\log(1/\delta)=O(1+j)$ y $Q\ll(T\delta)^{1/3}$. Para sumar las distintas excepciones se toman desde el inicio exponentes de fallo mayores que $B$.

La opción $z=y$ da la cota inferior para $U_t(y)-U_s(y)$ por composición. Para $|z-y|\le1$ se usa el módulo de $U_s$ con la penalización de la franja corta. Si $|z-y|>1$, la ventaja posible en $U_s$ es a lo sumo $C Q^2+C Q|z-y|$ por las dos primeras cotas. La penalidad $\lambda Q\delta^{-1/3}|z-y|$ la domina ya que $\delta^{-1/3}/Q$ tiende a infinito uniformemente desde $j\ge J$. Esto demuestra (DosInstantes).


## 3. Retirar las mallas

Tomamos $B$ grande según $b$ y unimos en los $2^j$ pares de vecinos en cada nivel desde $J$ hasta $j_*$. La suma de las cotas de incrementos sobre un salto por nivel y un último par vecino es a lo sumo $C(H+J)^{2/3}2^{-J/3}$ por suma geométrica. Así se controlan ambos extremos del intervalo más fino que contiene a $t$, comparados con $t^{(J)}$ en la misma posición espacial.

En cada tiempo $s$ de la malla más fina también se tiene, con fallo total $\le T^{-2}$, la cota
$$
                    |U_s(y')-U_s(y)|\le C T^{-1/4}\sqrt{\log T}
$$
en $|y|,|y'|\le A q+1$, $|y'-y|\le C_6 T^{-1/2}$ en la red para $C_6$ fijo. En efecto se usa el recorte de §2 con $Q=(H+j_*)^{1/3}$, con exponente de fallo grande, y (ModuloCaja) con $D=C(\log T)^{1/3}$, $u=C\sqrt{\log T}$, uniendo en las ventanas y tiempos.

Para $t$ entre los tiempos más finos $s,s'$ se fija la fila física $m(t)+y/\Delta_T$. En las coordenadas de $s$ y $s'$ le corresponden $y+(m(t)-m(s))\Delta_T$ y $y+(m(t)-m(s'))\Delta_T$, a distancia a lo sumo $C_6 T^{-1/2}$ de $y$ pues $T\delta_{j_*}=O(T^{1/6})$. La altura física en esa fila es no decreciente. En efecto se puede esperar en la misma fila y el dato físico que se usa en $x=i\Delta_T$ es $\sigma T^{1/3} f(x)-r_0 i$. Al encerrar la altura por sus dos valores vecinos, la parte del centrado que corresponde a la fila física es idéntica. El término de tiempo cambia en $O(T^{2/3}\delta_{j_*})=O(T^{-1/6})$. Ambos errores están absorbidos en la cota de (ModuloTiempos) y se obtiene su simultaneidad en $t$. Para la medibilidad basta una lista densa de tiempos que incluya $S$, por continuidad desde la derecha en las filas físicas y de las partes enteras, incluida la proyección temporal.

En la referencia se fijan $H,J$ y ambas listas finitas. Se redondean las posiciones en una sucesión de redes de OSBD para duraciones que tienden a infinito, tomando máximos en las coincidencias y aumentando $A$ en una constante para (DatoCorte). Para cada observación y su tiempo de malla se usa el mismo redondeo espacial en las coordenadas de §1. Por (Paisaje) las listas conjuntas de precios convergen en ley y el acceso en esas listas tiene probabilidad tendiente a uno. La cota de probabilidad de la desigualdad estricta de exceso pasa al límite por apertura. Esto da el enunciado de referencia con constantes ampliadas, incluso para familias que después se hagan depender de $T$.

