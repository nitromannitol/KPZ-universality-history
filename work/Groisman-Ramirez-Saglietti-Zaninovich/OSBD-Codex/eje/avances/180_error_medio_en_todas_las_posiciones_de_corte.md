# Error medio en todas las posiciones de corte

**13 de diciembre de 2026.** La selección de [177] usa una recta por dirección con el mismo origen. Cuando la fila cero queda en el interior de la caja, el tiempo de paso por esa fila es variable. En este caso cubrimos todas las posiciones de un intervalo. En la cota obtenida se distingue el costo de cubrir ese intervalo del de localizar cada trayectoria entre sus puntas.

## 1. Sistema de coordenadas

Mantenemos $n,K,k,\Lambda,\ell,\ell_k,w_k,s_k$ de [170], $0<a<b<1$ fijos, y un mismo origen determinista de filas y tiempo. Escribiremos los índices y tiempos físicos respecto de ese origen. Sea $\mathcal J\subset[K,2K]\cap\mathbb Z$ un conjunto fijo de $J\ge1$ índices a distancias mutuas de al menos $K^{2/3}$.

Para cada $k$ trabajamos en un sistema de relojes de Poisson de tasa uno. Se admite que todos sean el mismo, o que se copien las restricciones de un sistema común en regiones deterministas arbitrarias, completando cada sistema con relojes independientes privados en las regiones restantes. En ambos casos, para una lista de regiones deterministas **disjuntas en filas y tiempos físicos** (es decir, como conjuntos de pares), las restricciones de los respectivos sistemas a esas regiones son independientes. En particular no se condiciona en una estimación de acierto.

Dados niveles enteros $i<j$ y posiciones $x,y$, usamos las visitas de las filas $(i,j]$ a tiempos entre $i\ell_k+w_k x$ y $j\ell_k+w_k y$, extremos cerrados. Su valor centrado restando $(j-i)g(\ell_k)+b_{\ell_k} w_k(y-x)$ y dividido por $s_k$ se denota $V_k(i,x;j,y)$. Elegimos un apoyo por $k$. Para $h=j-i$ usaremos el residuo
$$
              Z_k(i,x;j,y)=V_k(i,x;j,y)+\frac{(y-x)^2}{h/k}.
$$

Fijemos $C_0\ge4$, $A>0$ y $C_1\ge1$. Usamos los enteros $m$ potencias de dos en $[K/(2\Lambda^6),K]$ y $d=m/K$. Para $1\le R\le C_1\Lambda^{1/3}$ definimos
$$
     Z_{k,d}(R)=\sup |Z_k(i,x;j,y)|
$$
sobre todos los datos
$$
      m\le h\le 4m,\qquad
      m\le|r|\le C_0m\quad(i<r\le j),\qquad
                    |x|,|y|\le R .                                \tag{1}
$$
Se fija $+\infty$ para el módulo en inviabilidad y cero para un supremo vacío. Sea
$$
            E_k(D,R)=\sum_{d\le D}Z_{k,d}(R),
                                      \qquad 0<D\le1 .
$$

**Proposición.** Con fallo $O_A(n^{-A})$ se cumple para todo $D$ y para $R$ en el rango indicado
$$
  \begin{split}
       \frac1J\sum_{k\in\mathcal J} E_k(D,R)
          \le C_A\bigg(&D^{1/3}\big(1+\log(R/D)\big)^{2/3}
                       +(R\Lambda^2/J)^{1/3}\\
                         &+D^{1/9}\Lambda^{8/9}J^{-2/3}\bigg).
  \end{split}                                                       \tag{2}
$$
Las constantes pueden depender de $C_0,C_1,a,b$. Se permite fijar el mismo $C_A$ al considerar un número polinómico de muestras y orígenes, según el grado, aumentando el exponente de fallo. Cuando $J\gg\Lambda^2$, para $R$ fijo se puede hacer arbitrariamente pequeña la media sobre las franjas con $d\le D$ eligiendo $D$ pequeño fijo.

## 2. Una banda a la vez

Basta usar $R$ diádicos hasta $2C_1\Lambda^{1/3}$ y redondear hacia arriba. Con fallo de orden arbitrario tenemos simultáneamente para todos los datos de (1)
$$
         Z_{k,d}(R)\le C_A' d^{1/3}\Lambda^{2/3}.                  \tag{3}
$$
En efecto se emplea [167, (1)] para las puntas indicadas, cuyas pendientes efectivas están en $(1+o(1))\ell_k$. En unidades de la banda $h$ las posiciones tienen módulo a lo sumo $C R d^{-2/3}$, polilogarítmico en $n$. El cambio de centro en [177, §3] cuesta el término parabólico aquí indicado más un error $o(1)$ en esas unidades. La misma afirmación para radios polilogarítmicos se sigue de la propia cuenta de esa sección, con $h\ge K/(2\Lambda^6)$ y $h/k$ comparable con $d$. Las ventanas de filas y tiempos usadas son polinómicas en $\ell$.

Por [168, (4)] entre las puntas de cada una de esas cajas, simultáneamente todo óptimo está contenido en
$$
       m\le |r|\le C_0m,\qquad
                 |t-r\ell_k|\le w_k\left(
                            R+C'_A d^{2/3}\Lambda^{1/3}\right).
                                                                    \tag{4}
$$
La recta entre las puntas ya está dentro del radio $R$ en esas unidades, y el error respecto de ella se obtiene con la cota de prefijo, incluyendo un paso de fila para cubrir las marcas. Se puede ampliar $C_A'$ para ambas estimaciones.

Sea $\widetilde Z_{k,d}(R)$ el supremo de §1 con el reloj restringido a (4), truncado por arriba al lado derecho de (3), incluso en inviabilidad. Es medible en esa región determinista, por la misma descripción que en [176, §1] y unión sobre las bandas. Coincide con $Z_{k,d}(R)$ en los aciertos de (3)–(4), pero se utilizará sin condicionar en ellos.

Afirmamos que para $u\ge1$
$$
      \Pr\{\widetilde Z_{k,d}(R)>d^{1/3}u\}
             \le C (R/d)^{C}\exp(-c u^{3/2}).                     \tag{5}
$$
Por el tope basta $u\le C_A'\Lambda^{2/3}$. Los costos $O(n^{-\alpha})$ con $\alpha>0$ fijo se absorben reduciendo $c$ según $C_A'$ y $\alpha$. Esto permite usar $Z$ en lugar de $\widetilde Z$ por (3)–(4). Para el valor sin restricción se aplica [87, (1)] con $K$ de esa fórmula igual a $m$, pendiente $\ell_k$ y grado fijo según $a,b$. En efecto (1) usa tiempos reescalados $i/m,j/m$ de módulo $\le C_0+1$, separación en $[1,4]$ y posiciones espaciales $x(k/m)^{2/3},y(k/m)^{2/3}$ de módulo $\le C R d^{-2/3}$. El residuo de §1 dividido por $(m/k)^{1/3}$ es exactamente el del campo en esas coordenadas después de sumar su parábola. En todo el dominio la comparación con el paisaje cuesta $o(1)$ con fallo de una potencia fija de $n^{-1}$, pues el radio es polilogarítmico.

En el paisaje usamos el argumento de redes de [176, §2]. Para detallar la dependencia en el radio pongamos $b_0=2+C_0+R/d+u$, tomemos el radio diádico del argumento comparable con un múltiplo grande de $b_0$ y paso diádico comparable con $b_0^{-12}$. En [87, (13)] con $M\le u$ el error es $O(u b_0^{-4}\log^{2/3}b_0)$, menor que cualquier fracción fija de $u$ para $u$ suficientemente grande. Los tiempos redondeados siguen teniendo separación entre $1/2$ y $5$. Hay a lo sumo $C b_0^C$ puntos y las colas puntuales y la de $M$ son exponenciales de potencia $3/2$ por [87, §6]. Absorbiendo el polinomio en $u$ en una reducción de la constante de la cola y ajustando para $u$ acotado se obtiene (5).

## 3. Clases de independencia y coste total

Ordenamos $\mathcal J$ y separamos los rangos módulo
$$
       N_d=\min\{J,\lceil C_A''(R/d+d^{-1/3}\Lambda^{1/3})\rceil\}.
$$
A $d,R$ fijos los supremos con tilde son independientes en cada clase. Si $N_d<J$, la separación entre centros de (4) a una distancia de rangos $N_d$ es al menos $c m\ell N_d K^{-1/3}$ en cada fila común. Esto es mayor que la suma de los radios eligiendo $C_A''$ suficientemente grande. Si $N_d=J$ las clases son unitarias.

Por (5) la variable $W_{k,d}=d^{-1/2}\widetilde Z_{k,d}(R)^{3/2}$ tiene momento exponencial a parámetro $c/2$ acotado por $C (R/d)^C$. En cada clase $\mathcal B$, por independencia y Markov, con fallo $O_{A'}(n^{-A'})$,
$$
             \sum_{k\in\mathcal B} W_{k,d}
              \le C_{A'}\left(|\mathcal B|(1+\log(R/d))
                                                   +\Lambda\right).
$$
Sumamos tras una unión sobre las clases, los niveles y radios. Eligiendo $A'$ suficientemente grande y usando la concavidad de la potencia $2/3$ resulta
$$
    \frac1J\sum_k\widetilde Z_{k,d}(R)\le
       C_A d^{1/3}\left((1+\log(R/d))^{2/3}
                                    +(N_d\Lambda/J)^{2/3}\right).
                                                                    \tag{6}
$$

El primer término da el primero de (2) por suma geométrica. Para el segundo separamos las dos contribuciones a $N_d$. De la primera obtenemos
$$
       \sum_{d\le D} d^{1/3}\min(J,R/d)^{2/3}
                              \le C J^{1/3} R^{1/3},
$$
sumando según $d\le R/J$ o $d>R/J$. La otra contribución a esa suma está acotada por
$$
                   C\Lambda^{2/9}\sum_{d\le D} d^{1/9}
                          \le C'\Lambda^{2/9}D^{1/9}.
$$
Se multiplican por $(\Lambda/J)^{2/3}$. En el evento de (3)–(4) se retiran las tildes. Esto prueba (2).

**Limitación.** Para $R$ fijo el gasto dominante de (6) cerca de $d=R/J$ usa clases de tamaño acotado y admite todas las posiciones $[-R,R]$ a la vez. Reemplazar en $N_d$ el término $R/d$ por el segundo término solamente, como si se conociera un origen transversal común a los óptimos, no está justificado. Si $r$ es del orden de $dK$, dos direcciones separadas por orden $1/d$ en unidades $K^{2/3}$ pueden hacer coincidir sus tiempos en $r$ eligiendo dos posiciones distintas de orden uno en las unidades $w_k$. Este es el motivo geométrico del costo adicional.
