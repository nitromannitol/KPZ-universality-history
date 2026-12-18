# Traslación vertical de la hoja completa

**13 de diciembre de 2026.** Damos una versión de [73, (1)] para la ley del núcleo entero sobre un cuadrado. Para ello acotamos la probabilidad de que una trayectoria óptima aún no haya llegado a las primeras $k$ líneas ordenadas a corta distancia de la salida. Usamos la identidad de inversión de [DOV, Lema 5.3]. La cota de entrada es más burda en la posición que la asintótica de [DOV, Lema 7.1] y tiene un error explícito para alturas finitas.

## 1. Resultado

Consideremos $P_m$ de [28, (1)] sobre $[-R,R]^2$, con $R\ge1$ y $32(R+1)\le m^{1/3}$. En la convención de variación de [73, §1] vale
$$
  \|\operatorname{Ley}(P_m+t)-\operatorname{Ley}(P_m)\|_{\rm var}
                   \le C(1+R)^4 |t|,
                         \qquad t\in\mathbb R .                  \tag{1}
$$
Se incluye $m=\infty$ con la hoja de Airy parabólica. La traslación es por una constante común a todas las evaluaciones. Por imagen medible vale la misma cota en la ley de la salida de un perfil de prueba, e incluso en la ley de varias salidas trasladadas juntas.

Por traslación diagonal en ley podemos usar $[0,2R]^2$. Escribimos
$$
   \theta(v)=1+2v m^{-1/3},\qquad a=\theta(-1),\qquad z=\theta(2R).
$$
Para $m$ finito las entradas están en $[0,z-1]$ y las salidas en $[1,z]$ en tiempo original. Por [28, §1] realizamos todo el núcleo como último paso en las líneas ordenadas $W=W B$ desde cero, con los mismos centros y escalas. Para $1\le k\le m$ sea $Y_k$ el núcleo obtenido exigiendo que en tiempo $a$ la trayectoria ya esté en alguna de las primeras $k$ líneas. Exactamente, se corta el camino en $(a,i)$ para un $1\le i\le k$ y se maximiza en ambas partes y en $i$. Se permiten varios saltos simultáneos. Estos máximos existen y son continuos en las dos puntas, por parametrización de cada partición temporal en un simplex fijo y continuidad de los caminos. En este acoplamiento $Y_m=P_m$.

Probaremos que para $C_0$ suficientemente grande se tiene
$$
     \Pr(Y_k\ne Y_m)\le C\exp(-c k)
                 \qquad(C_0(1+R)^3\le k<m) .  \tag{2}
$$
La desigualdad de núcleos indica que hay alguna pareja de puntas con valores distintos. Para pasar de (2) a (1) controlaremos las diferencias de leyes entre restricciones consecutivas antes de sumar. Una aproximación por una única restricción con fallo pequeño fijo no sería suficiente al dividir por $t$.
## 2. Una cota de conteo para el borde GUE

Para todo $s>0$ fijo escribamos
$$
   Z_i(s)=m^{1/6}\big(W_i(s)/\sqrt s-2\sqrt m\big),\qquad
                     D_k(s)=-Z_k(s).
$$
Usaremos que $\mathbb E|Z_1(s)|^p\le C_p$ para todo orden fijo y que $\Pr(|Z_1(s)|>u)\le C e^{-c u^{3/2}}$ para $u\ge1$ por [DOV, Teo. 2.5]. Además
$$
             \Pr\{D_k(s)<c_* k^{2/3}\}\le C e^{-c k}           \tag{3}
$$
para cierto $c_*>0$.

Por [31, §2.1] las variables $W_i(s)/\sqrt s$ son los valores propios en la normalización con factor gaussiano $e^{-x^2/2}$. Si $0\le u\le m^{2/3}$, pongamos $x_0=2\sqrt m-u m^{-1/6}\ge\sqrt m$ y sea $N$ la cuenta en $[x_0,\infty)$. Denotemos por $\operatorname{He}_j$ el polinomio mónico de Hermite para la gaussiana estándar y
$$
 h_j(x)=(2\pi)^{-1/4}e^{-x^2/4}\operatorname{He}_j(x)/\sqrt{j!},
             \qquad K(x,y)=\sum_{j=0}^{m-1}h_j(x)h_j(y).
$$
El determinante de $K$ en $m$ puntos es el cuadrado del determinante de las $h_j$ y dividido por $m!$ da la densidad sin orden. En efecto se obtiene la densidad hasta constante por el Vandermonde y el normalizador por ortonormalidad. Integrando una variable en un determinante de orden $r$ se obtiene $m-r+1$ veces el determinante restante. Esto se ve expandiendo en permutaciones, pues el punto fijo da la traza $m$ y las $r-1$ inserciones en ciclos aportan con signo menos por $K^2=K$ como operador. Así
$$
 \mathbb E N=\int_{x_0}^\infty K(x,x)\,dx,\qquad
 \mathbb E\binom Nk\le (\mathbb E N)^k/k!
$$
por la desigualdad de Hadamard en el determinante de orden $k$.

Para $0<r<1$ usamos
$$
  \sum_{j\ge0}r^j h_j(x)^2
   =\frac{1}{\sqrt{2\pi(1-r^2)}}
                \exp\left(-\frac{1-r}{2(1+r)}x^2\right).
$$
En efecto $\operatorname{He}_j(x)=\mathbb E(x+iG)^j$ para $G$ normal estándar por la función generadora $e^{tx-t^2/2}$, que también da la ortogonalidad con norma al cuadrado $j!$. Para obtener la suma se promedia $\exp(r(x+iG)(x+iG'))$ con $G'$ copia independiente y se integra en $(G\pm G')/\sqrt2$. La expansión es integrable en valor absoluto por $r<1$.

Tomando $l=m^{-1/3}/(1+u)$ y $r=e^{-l}$ se acota $K(x,x)$ por $r^{-m}$ veces esa suma. Con $\tanh(l/2)\ge l/2-C l^3$ se tiene
$$
         ml-\tfrac12 x_0^2\tanh(l/2)
                       \le C(lu m^{1/3}+m l^3)\le C' .
$$
Al integrar en $x\ge x_0$ se gana un factor $C/(l x_0)$ y el prefactor es $O(l^{-1/2})$. Por tanto $\mathbb E N\le C(1+u)^{3/2}$. Con $u=c_* k^{2/3}$ y $c_*$ suficientemente chico es $\le k/(2e)$ para $k$ grande. Resulta (3) usando $\Pr(N\ge k)\le\mathbb E\binom Nk$ y aumentando la constante para los $k$ restantes.
## 3. Incrementos en las primeras líneas

Sea $W^*$ el conjunto de líneas ordenadas de los brownianos invertidos desde $z$, en la convención de [DOV, (26)]. Se restan las constantes iniciales en los conductores, lo que no cambia los incrementos. Tiene la misma ley de líneas desde cero y
$$
                     W_i^*(z)=W_i(z),\qquad 1\le i\le m .       \tag{4}
$$
En efecto las sumas de las primeras $i$ líneas son los máximos de $i$ caminos disjuntos de puntas comunes en $0,z$ por [DOV, (19)] y son iguales al invertir por [DOV, Lema 5.2]. Se resta la identidad para $i-1$. No se usa independencia de los dos conjuntos de líneas.

En ambos conjuntos, trabajemos en $a\le s\le z$ en coordenada $r=\log s$. Por [31, §2.1] los procesos $X_i(r)=e^{-r/2}W_i(e^r)$ son los valores propios de una matriz gaussiana estacionaria reversible. En efecto las entradas independientes en las coordenadas reales de la matriz hermitiana tienen correlación $e^{-|r-r'|/2}$. Los procesos satisfacen
$$
 dX_i(r)=dB_i(r)+\left(\sum_{j\ne i}\frac1{X_i-X_j}-X_i/2\right)\,dr
$$
con movimientos estándar independientes entre índices. Esto se obtiene por la misma perturbación de valores propios que en [31, §2.1], o cambiando tiempo en aquella ecuación. La ausencia de colisiones en el compacto justifica la integración de la deriva. Por reversibilidad el camino $X_i(-r)$ satisface la misma ecuación con otros movimientos $\widehat B_i$ independientes entre índices. Para verlos en la misma realización basta definirlos por diferencia entre los incrementos del camino invertido y la integral de su deriva. No se pide independencia entre los sentidos.

Al restar las dos ecuaciones integradas entre los tiempos correspondientes, las derivas se anulan. En particular, para $a\le v\le w\le z$,
$$
 \begin{split}
  Z_i(w)-Z_i(v)=\tfrac12 m^{1/6}\big(&B_i(\log w)-B_i(\log v)\\
                     &-\widehat B_i(-\log v)+\widehat B_i(-\log w)\big).
 \end{split}                                                       \tag{5}
$$
Es una identidad simultánea por continuidad. La misma fórmula vale para ambos conjuntos de líneas con sus movimientos respectivos.

Usaremos dos consecuencias que se cumplen salvo probabilidad $\le C e^{-c k}$ para los dos conjuntos de líneas a la vez.

1. $\sup_{a\le s\le z}|Z_i(s)-Z_i(z)|\le C\sqrt{kR}$ para cada $i\le k$. Se aplica reflexión a cada familia de (5) en un intervalo de longitud $\log(z/a)\le C R m^{-1/3}$ y unión en los índices.
2. Para una partición de $[a,z]$ o de $[1,z]$ asignemos a sus tramos índices monótonos de $\{1,\ldots,k\}$ en cualquiera de los dos sentidos. Simultáneamente para todas esas particiones y asignaciones,
$$
            \left|\sum_{[v,w]}\int_v^w\sqrt s\,d Z_{i(v,w)}(s)\right|
                                    \le C\sqrt{kR}.              \tag{6}
$$
Las integrales se definen por partes con factor determinista suave. Por (5) los incrementos integrados son $m^{1/6}/2$ veces la diferencia de los de dos familias brownianas, en el sentido hacia adelante y hacia atrás respectivamente. En efecto el factor en el primer tiempo logarítmico es $e^{r/2}$ y en el segundo $e^{-r/2}$, de modo que la varianza de cada integral sin el factor $m^{1/6}/2$ es $w-v$. Se conserva la independencia entre índices y en intervalos disjuntos para cada familia. La suma con cada familia se acota en ambos signos por máximos de último paso en $k$ filas de movimientos independientes, permitiendo cambios de signo, reflexión temporal y de los índices. Los extremos omitidos de la lista de filas se completan con tramos de longitud cero. Cada máximo tiene la ley de $\sqrt l\,L_k^B(0,1)$ con $l=z-a$ o $z-1$. Por [DOV, Teo. 2.5] es $\le C\sqrt{lk}$ salvo probabilidad $\le C e^{-c k}$, lo que demuestra (6). En particular no se aplicó una ley de incrementos independientes a una trayectoria ya optimizada.
## 4. Entrada en las primeras líneas

Basta estudiar el par de puntas más tardías $u=z-1$ y $z$, que tiene duración uno. Si ese par tiene una trayectoria óptima que cumple la restricción de $Y_k$, lo mismo vale para cualquier par más temprano en ambas puntas. En efecto en la intersección temporal de dos trayectorias se asigna a la de puntas tempranas el menor índice de línea de ambas y a la tardía el mayor. Se conservan la admisibilidad y la suma de pesos, pues en cada cruce se pueden intercambiar las dos colas y se permiten tramos de longitud cero. Con dos óptimos quedan dos óptimos. En el tiempo común $a$ el primero satisface la restricción deseada. Este argumento es también la monotonía de [DOV, Lema 3.6] para el camino extremo correspondiente.

Si la pareja tardía no satisface la restricción, una trayectoria óptima pasa por la línea $k$ en algún tiempo $s\in[a,z]$, admitiendo pasos instantáneos. Su peso crudo se acota por
$$
 \begin{split}
   &W[(u,m)\to(z,k)]-W_k(z)+W_k(a)+W[(a,k)\to(z,1)]\\
   &\quad= -W^*[(1,1)\to_{\rm f}(z,k)]
                 +W_k(a)+W[(a,k)\to(z,1)].                     \tag{7}
 \end{split}
$$
Para la cota se prolonga el prefijo desde $s$ hasta $z$ por la línea $k$ y se antepone al sufijo el tramo de esa línea desde $a$ hasta $s$. En la igualdad aplicamos [DOV, Lema 5.3] con $z-u=1$. La flecha con subíndice $\mathrm f$ denota el **ínfimo** entre trayectorias de índice no decreciente por las primeras $k$ líneas en el conjunto invertido.

Multipliquemos (7) por $m^{1/6}$ y separemos en cada línea
$$
         m^{1/6} W_i(t)=2m^{2/3}\sqrt t+\sqrt t\,Z_i(t)
$$
y lo mismo con asterisco. La primera parte da exactamente $2m^{2/3}$ en el lado derecho, por telescopado. Escribamos $D=D_k(z)$. Por (3) y [DOV, Teo. 2.5], salvo probabilidad $\le C e^{-c k}$, se tiene $D\ge c_* k^{2/3}$ y $Z_1(z)\le c_* k^{2/3}/4$. En el evento de §3, usando (4), para ambos conjuntos y para $i\le k$,
$$
            -D-C\sqrt{kR}\le Z_i(t)\le D/4+C\sqrt{kR} .
$$
En el incremento de $\sqrt t\,Z_i(t)$ sobre cada partición pagamos por (6) las integrales respecto de $Z_i$. En las integrales restantes, respecto de $\sqrt t$, la suma en la trayectoria de $a$ a $z$ es a lo sumo $(D/4+C\sqrt{kR})(\sqrt z-\sqrt a)$, y en la de índice creciente de $1$ a $z$ al menos $(-D-C\sqrt{kR})(\sqrt z-1)$. Además $\sqrt a\,Z_k(a)\le-\sqrt a D+C\sqrt{kR}$. Así (7) en las nuevas unidades es a lo sumo
$$
           2m^{2/3}-\big(1-\tfrac54(\sqrt z-\sqrt a)\big)D
                               +C\sqrt{kR} .
$$
El coeficiente dentro del paréntesis es al menos $1/2$. Para $k\ge C_0(1+R)^3$ el error es $\le c_* k^{2/3}/4$ tomando $C_0$ grande. El exceso respecto de $2m^{2/3}$ sería por tanto $\le-c_* k^{2/3}/4$. Pero el exceso del máximo libre de esa pareja tiene ley $P_m(0,0)$, de cola inferior acotada por [DOV, Teo. 2.5]. Pagando además los fallos anteriores resulta (2).
## 5. Traslación de las restricciones y suma

En las coordenadas $v$ de §1 escribamos
$$
    A_i(v)=m^{1/6}\big(W_i(\theta(v))-2\sqrt m-2v m^{1/6}\big)
                        \qquad (-1\le v\le2R+1).
$$
Para $0\le t\le1$ sea $T_{k,t}$ la traslación simultánea de estas primeras $k$ líneas por $t\psi$, con $\psi=1$ en $[0,2R]$, nula en las dos puntas exteriores y afín en los márgenes. Se deja todo lo demás fijo. Puesto que la entrada de cada trayectoria es anterior a $a$ y el tiempo de salida pertenece al intervalo donde $\psi=1$, para $j\le k$ queda
$$
                     Y_j\circ T_{k,t}=Y_j+t .                    \tag{8}
$$
En efecto todo camino admitido en $Y_j$ recorre sólo las primeras $j$ líneas desde $a$ y por eso todos los incrementos adicionales suman exactamente $t$.

Condicionadas en el exterior y en las restantes, las $k$ líneas son puentes de varianza dos condicionados al orden y al piso siguiente, cuando existe, según [28, §1]. La ley de todo el conjunto trasladado tiene respecto de la original densidad
$$
 \begin{split}
    L&=\exp(tG_k-kt^2/2)\,
            \mathbf1\{\text{la traslación inversa conserva el orden}\},\\
    G_k&=\tfrac12\sum_{i=1}^k
          (A_i(0)-A_i(-1)+A_i(2R)-A_i(2R+1)).
 \end{split}
$$
Se aplica el mismo cálculo de [73, (2)] a los $k$ puentes libres antes de condicionar. La imagen conserva el orden y $G_k\circ T_{k,t}=G_k+kt$.

Se tiene
$$
                   \|(G_k)_+\|_{L^2}\le C k(1+R).               \tag{9}
$$
En efecto en cada sumando se cancelan los términos afines, de modo que podemos usar $m^{1/6}W_i(\theta(v))$. En la combinación de las cuatro evaluaciones, reemplazar $Z_i(\theta(v))$ por $Z_i(z)$ cuesta a lo sumo $C\sqrt{1+R}$ en norma segunda por (5) aplicada en el intervalo ampliado, de nuevo cercano a uno. El coeficiente restante de $2m^{2/3}+Z_i(z)$ es
$$
                 1-\sqrt a+\sqrt z-\sqrt{\theta(2R+1)}
$$
antes del factor $1/2$. Es no negativo por concavidad y a lo sumo $C(1+R)m^{-2/3}$ por la derivada segunda. Para acotar por arriba se usa $Z_i(z)\le Z_1(z)$ y el momento de §2. Esto da (9) sin precisar una cota inferior para $Z_k(z)$.

Sea $E$ un evento que verifica $\mathbf1_E\circ T_{k,t}=\mathbf1_E$ casi seguramente. Como $\mathbb E[\mathbf1_E L]=\Pr(E)$, por el cambio de medida de [73, §1] y Cauchy–Schwarz,
$$
 \begin{split}
   \mathbb E[\mathbf1_E|L-1|]
      &=2\mathbb E[\mathbf1_E(1-e^{-tG_k-kt^2/2})_+]\\
      &\le C t k(1+R)\Pr(E)^{1/2}.
 \end{split}                                                       \tag{10}
$$
Tomemos $k_0=\min(m,\lceil C_0(1+R)^3\rceil)$. Para cualquier función de prueba boreliana $\varphi$ de módulo a lo sumo uno, (8) y (10) con el evento total acotan $|\mathbb E[\varphi(Y_{k_0}+t)-\varphi(Y_{k_0})]|$ por $C t k_0(1+R)$. Para $k_0< k\le m$ se usa $E=\{Y_k\ne Y_{k-1}\}$, invariante por (8). Puesto que la diferencia de las dos pruebas sin trasladar se anula fuera de $E$,
$$
 \begin{split}
 &|\mathbb E[\varphi(Y_k+t)-\varphi(Y_{k-1}+t)
                             -\varphi(Y_k)+\varphi(Y_{k-1})]|\\
 &\hspace{18mm}\le 2\mathbb E[\mathbf1_E|L-1|]
                                 \le C t k(1+R)e^{-c' k}.
 \end{split}
$$
Se usó que $Y_{k-1}\le Y_k\le Y_m$ y (2) para $k-1$. Sumando desde $k_0$ se obtiene (1). Para $t>1$ basta la cota dos, y para $t<0$ se invierte la traslación. Para el límite $m=\infty$ se pasa a ensayos continuos acotados por [DOV, Teo. 1.3] y luego a variación como en [73, §1].

**Otra vía para los incrementos.** Con una pérdida arbitraria en el exponente de $1+R$ se puede evitar la ecuación estocástica de §3. La interpolación entre dos matrices de [31, §2.1] por rotación da $\Pr\{|Z_i(s)-Z_i(v)|>u m^{1/6}\sqrt{|s-v|}\}\le 2\exp(-c u^2)$ uniformemente en el índice. En las mallas diádicas de $[a,z]$ se usa $u=C k^\delta\sqrt{j+1}$ en el nivel $j$, con $\delta>0$ fijo. Salvo fallo $\le C_\delta e^{-c_\delta k^{2\delta}}$, por suma geométrica y continuidad el módulo hasta distancia $l\le z-a$ es $\le C k^\delta m^{1/6}\sqrt{l\log(e(z-a)/l)}$ para las primeras $k$ líneas en ambos conjuntos. La suma de módulos en una partición de a lo sumo $k$ tramos cuesta $\le C k^\delta\sqrt{kR\log(e k)}$ por Cauchy–Schwarz y concavidad de $l\log(e(z-a)/l)$. Para las integrales de (6) se usa la misma cota por partes en cada tramo restando el valor inicial de $Z_i$. En §4 este costo es $o(k^{2/3})$ si $k\ge(1+R)^{3+\epsilon}$ y $0<\delta<1/6-1/(2(3+\epsilon))$. El fallo exponencial estirado sigue siendo sumable con el factor $k$ de (10). El argumento de (9) sólo pide la cota de dos puntos. Así se obtiene (1) con exponente $4+\epsilon$ por esta variante.
