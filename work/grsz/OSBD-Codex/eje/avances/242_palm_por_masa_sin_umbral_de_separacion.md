# Dos campos de Palm por masa sin umbral inferior de separación

**14 de diciembre de 2026.** En [220] el error de comparar las masas de las celdas se dividía por la separación reducida. La comparación relativa de [241] permite conservar la tasa de potencia para cualquier separación del régimen y aproximar simultáneamente los soportes bajo esos cambios de ley.

## 1. Resultado

Tomamos $N,\ell\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$, $n\to\infty$ entero y $0<z=\sqrt{n/N}\le A$ con $\nu,A\ge1$ fijos. Conservamos las convenciones de [241, §1], $T=\ell n$, $D=\sqrt{\ell n/2}$, $\rho=r+\delta/2$, $w=v(r)+\delta/(2\ell)$. Consideramos las dos leyes de [220, §1].

* Bajo $\mathbb P^{\rm s}$ se toma la ley estacionaria con densidad $\omega_0(0)/\delta$.
* Bajo $\mathbb P^{\rm t}$ se traslada un pago al origen. Para toda prueba medible acotada $f$ del ambiente, con traslación $\Theta_{j,a}$ que coloca en cero el sitio $j$ y tiempo $a$ y reancla cada altura,
$$
       \mathbb E^{\rm t} f
          =\frac1{T\Delta v}\mathbb E
             \sum_{\substack{0<u\le T\\d(u)>0}}d(u) f(\Theta_{0,u}).
$$
Aquí $\omega_0=Z_0-Z_{-1}$, $d(u)=Z_0(u-)-Z_0(u)$ y $\Delta v=v(r+\delta)-v(r)$. Se conservan estados y lecturas de ambos lados del pago.

En cada ambiente trasladado se leen $P_n,F_t^n,E_j^n$ de [241]. Denotemos por $(\mathcal P_z^+,\mathcal P_z^-)=\mathcal P_z$ la pareja de [220, (4)] con $l=z$. En concreto, si $B_+,W_+,B_-,W_-$ son cuatro brownianos estándar independientes en el semieje positivo y
$$
        C_\pm(v)=B_\pm(v)-W_\pm(v)-zv,\qquad
        M_\pm(v)=\max_{0\le h\le v}\{W_\pm(h)+zh\},
$$
entonces, para $v\ge0$,
$$
    \mathcal P_z(v)=(C_+(v),C_+(v)+2M_+(v)),\qquad
    \mathcal P_z(-v)=(C_-(v)+2M_-(v),C_-(v)).
$$
Sea $\mathcal F_z=\operatorname{supp}d(\mathcal P_z^--\mathcal P_z^+)$. Con $b=\lceil n^\theta\rceil$ de [241] se puede acoplar cada una de las dos observaciones con **una misma** pareja $\mathcal P_z$ de modo que, con fallo $\le C b^{-40}$, en ambas a la vez
$$
 \begin{split}
       \sup_{|x|,|t|\le b}|P_n(x,t)-\mathcal P_z(x-t)|
                          &\le C b^{-3},\\
       F_t^n&\sim_{b,\,6b^{-8}} t+\mathcal F_z
                                        \qquad(|t|\le b),\\
       E_j^n&\sim_{b,\,6b^{-8}} j/n-\mathcal F_z
                                        \qquad(|j|\le bn).
 \end{split}                                                       \tag{1}
$$
La notación de cercanía entre cerrados es la de [241, §1]. Para cada $B\ge1$, $p\ge1$ fijos, en las dos observaciones,
$$
 \left\|\sup_{|x|,|t|\le B}|P_n(x,t)-\mathcal P_z(x-t)|\right\|_p
                                 \le C_{A,B,p,\nu}\, b^{-3/p}.    \tag{2}
$$
Se permite interpolación espacial y también leer por izquierda en tiempo sin cambiar el anclaje del campo en el origen, que usa el valor posterior. En particular si $z\to0$ el campo en recuadros fijos admite $\mathcal P_0$ con error adicional $\le C_B z$ por las fórmulas anteriores.

## 2. Acoplar los dos muestreos con sus referencias

Partimos del acoplamiento ordinario de [241] con la pareja $P=(L,U)$, $F=\operatorname{supp}d(U-L)$. Se define para cada observación una pareja de medidas positivas $\alpha,\beta$ en $(0,1]$ por
$$
 \begin{array}{c|cc}
     &\alpha((0,u])&\beta((0,u])\\ \hline
 \text{espacial}&(Z_{\lfloor nu\rfloor}(0)-Z_0(0))/D&(U-L)(u)\\
 \text{temporal}&(Z_0(0)-Z_0(Tu))/D&-(U-L)(-u).
 \end{array}
$$
Escribimos $|\alpha|,|\beta|$ para sus masas y $m_\alpha,m_\beta$ para las medias de esas masas. Como en [220, (3)] tenemos
$$
     m_\beta=2z,\qquad m_\alpha=2z
       \ \text{ en espacio},\qquad
     m_\alpha=2z(1+O_A(n^{-1/2}))\ \text{ en tiempo}.
$$
La aproximación de $\Delta v$ en [220, (3)] se deduce de [218, (3)] multiplicando por la separación, sin hipótesis inferior sobre $z$. En ambas filas
$$
              \mathbb E(|\alpha|^2+|\beta|^2)\le C_A z.           \tag{3}
$$
Para $n\le N$ es [228, (2)] en el primer caso de cada fila. Si $N<n\le A^2N$, usamos [228, (1)] con tamaño $\lfloor N\rfloor$ y ventana ampliada, testigo la positividad de $|\alpha|$. Las correcciones de las medias cuestan $O_A(D)$ y $z\ge1$. Para $\beta$ en cualquiera de las dos orientaciones basta condicionar en el máximo $M$ futuro en una unidad de un browniano de deriva $z$. El segundo momento condicional de la masa es $\le 4M^2\min(1,2zM)$ por el exceso exponencial pasado.

En el espacio del acoplamiento ordinario, ampliado por un origen de muestreo $s\in(0,1]$, la medida ponderada por $\alpha(ds)/m_\alpha$ da exactamente la ley pedida en §1 al trasladar el ambiente discreto a $(ns,0)$ o $(0,Ts)$, respectivamente. En espacio $ns$ es entero y se usa estacionariedad por traslaciones enteras para las $n$ lecturas. En el lado continuo con coordenada $s'$ y medida $\beta(ds')/m_\beta$, se usa el perfil
$$
             \theta_{\varsigma s'}P=P(\varsigma s'+\cdot)-P(\varsigma s'),
      \qquad \varsigma=1\ \text{en espacio},\quad
             \varsigma=-1\ \text{en tiempo}.
$$
Su ley es $\mathcal P_z$ por [220, (6)] sobre el intervalo correspondiente. También su soporte de discrepancias es exactamente $F-\varsigma s'$.

Sea $G_*$ el acierto de [241]. Por (3) el costo del fallo en cada probabilidad ponderada es
$$
       \frac{\mathbb E[|\alpha|\mathbf1_{G_*^c}]}{m_\alpha}
                   \le C z^{-1}\sqrt{z}\sqrt{z b^{-80}}
                   \le C b^{-40},
$$
e igualmente para $\beta$. En $G_*$, si al menos una de las masas es positiva, ocurren $A_n,A_*$ de [241]. También en la fila temporal, porque un evento en el intervalo de muestreo es un cambio en la caja central. Por [241, (2)] las dos primitivas difieren en norma uniforme a lo sumo $C b^{-100}$. Para esta comparación se restan las componentes del campo, con los mismos centros, y se usa su anclaje en cero.

Dividimos $(0,1]$ en $b^8$ celdas iguales $J$ abiertas a izquierda. De [227] se tiene $\Pr(A_n)\le C z\sqrt b$. Luego
$$
 \begin{split}
 \mathbb E\left[\mathbf1_{G_*}\sum_J
      \left|\frac{\alpha(J)}{m_\alpha}-\frac{\beta(J)}{m_\beta}\right|\right]
      &\le C z^{-1} b^8 b^{-100}\Pr(A_n)
                     +|m_\beta/m_\alpha-1|\\
      &\le C (b^{-91}+n^{-1/2}).
 \end{split}                                                       \tag{4}
$$
Por tanto, reteniendo en $G_*$ el mínimo en cada celda de las dos masas normalizadas, se acopla una parte de probabilidad $\ge1-C b^{-40}$. Concretamente, para cada realización del acoplamiento ordinario se multiplica cada mínimo por las restricciones normalizadas de las dos medidas en esa celda, en producto, omitiendo mínimos nulos. Se integra y se acoplan también los restos de las dos probabilidades mediante producto normalizado cuando hace falta. El mismo argumento de [220, §3] suministra ahora el error sin pérdida en $z$.

## 3. Efecto de las traslaciones

En la parte retenida se cumple $|s-s'|\le b^{-8}$. Para el sitio muestreado el nuevo campo es $P_n(x+s,t)-P_n(s,0)$, ya que $ns$ es entero. Para el pago muestreado es $P_n(x,t+s)-P_n(0,s)$. La segunda identidad conserva el salto en caso de que se lea el límite por izquierda del primer término. Las consultas están en la caja de [241, (2)]. Las dos comparaciones con el perfil y su módulo dan la primera línea de (1). Para interpolar en espacio basta usar la afirmación correspondiente de [241].

En espacio el traslado convierte los soportes en $F_t^n-s$ y $E_{j+ns}^n$, leídos en el ambiente original. En tiempo los convierte en $F_{t+s}^n$ y $E_j^n-s$. Al aplicar [241, (1)] se obtiene en cada caso la aproximación por
$$
                   t+(F-\varsigma s),\qquad j/n-(F-\varsigma s).
$$
Se usa que el intervalo de prueba de radio $b$ se traslada dentro del de radio $2b$, con margen mayor que $b^{-8}$ para $b$ grande. Así se puede cambiar $s$ por $s'$ con el error adicional $b^{-8}$, primero trasladando el punto que se quiere aproximar si es del lado continuo. Esto prueba (1) para cada observación. Se pegan los dos acoplamientos por leyes condicionales dada la pareja $\mathcal P_z$ en el espacio de perfiles. Su soporte se determina por los incrementos en intervalos racionales. No se afirma independencia entre las observaciones obtenidas ni que estén centradas en un mismo evento discreto.

## 4. Momentos en cada compacto

Sea $B$ fijo y $V=\{|\alpha|>0\}$ en la fila que corresponda. Es un testigo sobre dos puntos deterministas. Para todo $q\ge1$ fijo en ley ordinaria se tiene
$$
       \mathbb E\big[\mathbf1_V
             \sup_{|x|,|t|\le B+3}|P_n(x,t)|^{2q}\big]
                                     \le C_{B,A,q} n^2 z.         \tag{5}
$$
En efecto es la cota de malla del §5 de [238] con la caja ampliada y con origen de anclaje fijo. Para cada sitio y tiempo múltiplo de $\ell$ se aplica [228, (1)] con traslación hasta el menor tiempo y restando las dos alturas en la misma ancla. Entre mallas se usa [238, (5)] y el exceso no decreciente de corriente. Al dividir por $D$, cada consulta cuesta $C z$ y se suman $O_B(n^2)$ términos. Para $N<n\le A^2N$ se usa tamaño $\lfloor N\rfloor$ con caja ampliada y $z\ge1$ como en [238]. También se controla el interpolado.

En el ambiente de muestreo discreto la norma de orden $q$ elevada a $q$ del supremo en $[-B,B]^2$ es por tanto $\le C_{B,A,q} n$, por Cauchy–Schwarz entre (3) y (5) antes de dividir por $m_\alpha$, y por la resta de dos consultas en la caja ampliada. El perfil de referencia tiene momentos uniformes de todo orden en los compactos por su fórmula explícita. Escribiendo $D_B$ para el error de (2), por Hölder y (1) para $q>p$ se obtiene
$$
        \mathbb E D_B^p\le C_{B,A,p,q}
                      (b^{-3p}+n^{p/q} b^{-40(1-p/q)}).
$$
Se escoge $q> 2p/\theta$ para que esto sea $O(b^{-3})$, lo que prueba (2).

En particular, en cada observación las dos masas en los intervalos espaciales $(-n,0]$ y $(0,n]$, divididas por $D$, se acoplan en todas las normas fijas con $(2M_-(1),2M_+(1))$. El signo en la primera se obtiene restando el valor a la izquierda al valor en el origen. La unidad elegida en la ley espacial está incluida en la primera masa. Si $z\to0$, el límite es un par de copias independientes del doble de una normal plegada.

## 5. Dependencias

Se usó del [tomo IX, cap. 197 §§2–3](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, la restricción a presencia en una ventana mayor, trasladada en [241], con [revisión §§5 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorable. La comparación de medidas normalizadas se hace mediante un acoplamiento y conserva en ambas filas el costo relativo. Los insumos sobre el paisaje y la ley browniana son los de [220, §2] y [241]. La cota espacial no presupone la ley temporal ni a la inversa. La observación por punto de [240] es distinta de las de esta nota.
