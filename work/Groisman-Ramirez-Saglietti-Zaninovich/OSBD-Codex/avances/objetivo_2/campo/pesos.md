# Desplazar posiciones con observaciones a todas las distancias

El acoplamiento de (IB) con un único browniano en escalas sucesivas requiere información adicional a (PerfilPotencia) de [perfil](../tasas/perfil.md). Incluso para un número grande de escalas la lista de observaciones más cercana al origen no se puede reescalar a la distancia más grande sin perder la precisión buscada allí. Daremos una comparación local que mantiene todas las pruebas exteriores. Usamos el equilibrio ordinario de pendiente $\rho$, $c=v'(\rho)$ y $\chi=2M_\infty/c$ en un compacto interior. Basta (CU) y los resultados citados de los tomos I, III y IV. El argumento es independiente de las aproximaciones al paisaje.

## 1. Un test con filas arbitrariamente lejanas

Para $a<b$ enteros, $d=b-a$, $F$ función acotada de una lista **finita sin restricción espacial** de alturas finales, invariante por constantes con costos Lipschitz individuales $L_k$, tenemos para cierto $\kappa\in(0,1/20)$
$$
 \left|\int I_{ab} F\,d\lambda-M_\infty\mathbb E F\right|
       \le C d^{-\kappa}
               \left(\|F\|_\infty+\sqrt d\sum_k L_k\right).
 \tag{SinRadio}
$$
En [potencia §4](../tasas/potencia.md) se pedía que las filas estuvieran a distancia $\le d^2$ de $a$. Para retirar esa condición se mantienen la zona polinómica de las celdas iniciales de índice $j_0$, los cortes que encierran cada celda y la prueba $\Psi$ que omite los relojes entre los dos cortes en toda la recta. El costo de salir de la zona es $O(d^{-\kappa}\|F\|_\infty)$ en las dos leyes de selección de la celda, por el mismo argumento. Se traslada $a$ a cero.

Para cada una de las celdas consideradas y cada **fila fija** $k$, sea $D_k$ el cambio de su altura por esta omisión, en módulo con anclaje común al entrar. El corte superior está a antigüedad $\le C d^{D_0}$ y la duración de la omisión es $\le C d^{2/5}$ con la notación de aquella prueba. Para todo $p<\infty$,
$$
               \mathbb E\big[D_k\mathbf1_{\{D_k>d^{9/20}\}}\big]
                                   \le C_p d^{-p}
 \tag{CambioFila}
$$
bajo la ley sin marca para una celda fija. En efecto el cono hacia $k$ tras el corte superior está contenido en $[k-m,k+m]$ si en ese tramo no se atraviesan más de $m$ filas. El alcance tiene cola $\le C e^{-d_1 m}$ para $m\ge d^{D_0+2}$, por los primeros avances, incluso mirando hacia atrás. Sobre el cono basta el máximo de los aumentos en la losa omitida por contracción de máximos. Cada aumento tiene norma $q$ a lo sumo $C_q d^{2/5}$ para todo $q$ fijo, por estacionariedad y (CorrienteLibre) o sumando aumentos en unidades de tiempo. Para $m=\lceil d^{D_0+2}\rceil$ se usa la suma sobre las filas de los momentos de orden $q$ divididos por $(d^{9/20})^{q-1}$ y se aumenta $q$. Para alcances mayores se subdivide en intervalos diádicos usando Cauchy–Schwarz con la cola exponencial y la segunda norma del máximo en el intervalo ampliado. Lo mismo vale para cualquier potencia fija de $D_k$ en (CambioFila).

Esto permite sumar el costo excesivo en todas las celdas de la zona para **cada** $k$ con una constante uniforme en $k$. Bajo la ley marcada se usa la versión de (Volumen) para una variable no negativa, con su norma dos por la misma desigualdad de Cauchy–Schwarz. El perfil ordinario del test es el de los relojes originales. Por ende el cambio de $F$ cuesta en ambas medidas a lo sumo $C d^{9/20}\sum_k L_k$ dentro de la zona, usando la suma con pesos **después** de integrar. No se hizo unión en la lista de filas. Se aplica (ExteriorPotencia) a $\Psi$ y se reemplaza $M_d$ por $M_\infty$ usando (PerfilPotencia). Esto prueba (SinRadio), disminuyendo $\kappa$ si hace falta. A $d$ acotado basta (Peso).

## 2. Derivadas con pesos

Pongamos $\theta=\kappa/2$. Sean $n$ grande, $a_1\le\cdots\le a_m$ enteros cualesquiera con repeticiones permitidas y $w_i\ge0$. Supongamos para $G$ invariante por suma de constantes
$$
 \begin{gathered}
 \|G\|_\infty\le1,\qquad
 \|\partial_{i_1}\cdots\partial_{i_e}G\|_\infty
                       \le C_e\prod_{\nu=1}^e w_{i_\nu}\quad (1\le e\le3),\\
 W=1+\sum_i w_i,\qquad
                  \sum_{|a_i|>n^{1+\theta}}w_i\le n^{-\theta/4}.
 \end{gathered}
 \tag{PesosDerivadas}
$$
Se considera $G\in C_b^3$ y las cotas incluyen los índices repetidos. Tomamos
$$
 \begin{gathered}
 \max\{4/5,1/(2(1-\Theta))\}<\delta<1,\qquad
 l=\lfloor n^\delta\rfloor,\quad
 A_i=(a_i,a_i+l]\cap\mathbb Z,\\
 Q_i(a)=\frac1{l\sqrt n}\sum_{k\in A_i}(h_k+\rho k),\qquad
 T_JG(z)=\mathbb E G(z+\sqrt{\chi/n}\,N\mathbf1_J)
 \end{gathered}
$$
con $\Theta<1/2$ de (ReemplazoLibre) de [contactos](../forma/contactos.md), $N$ normal estándar y $J=\{i_0+1,\ldots,m\}$ con $1\le i_0<m$. Hay $\gamma>0$ independiente de $m,n,G$ tal que para $b=a_{i_0+1}-a_{i_0}$ vale
$$
 \left|\mathbb E G(Q(a+\mathbf1_J))-\mathbb E T_JG(Q(a))\right|
    \le \frac{C W^3}{n}\big(n^{-\gamma}+\mathbf1_{\{b<l\}}\big).
 \tag{AbrirConPesos}
$$
Las constantes pueden depender de los $C_e$.

## 3. Comprobación del error

Seguimos [tasa §§2–3](../tasa.md) y [perfil §1](../tasas/perfil.md). En el incremento multiplicado por $c n$ se obtiene como parte principal, con $I_{ku}^\circ$ ordenado de menor a mayor,
$$
 \frac1{l^2}\sum_{i\in J,\,j\le m}
       \sum_{u\in A_i,\,k\in A_j,\ k\ne u}\operatorname{sgn}(k-u)
             \int I_{ku}^\circ\,\partial_{ij}G(Q(a))\,d\lambda .
 \tag{PrincipalPesos}
$$
Precisamos los costos al permitir $m$ arbitrario. En el traslado, sustituir el bloque corrido por $A_i$ en el término lineal cuesta $C W\sqrt n/l$. El término cuadrático se paga con $C W^2/l$ por los segundos momentos de los bloques. Para $\phi_i=\partial_iG$ los costos de orden cero, uno y dos en (ReemplazoLibre), sumando índices internos de derivación, están acotados por $C w_i$, $C w_i W$, $C w_i W^2$. El reemplazo de $cY(A_i)$ por $X(A_i)$ en el término con signo menos cuesta en total
$$
 C_\epsilon W^3\big(\sqrt n\,l^{\Theta-1}
              +l^{\Theta-1/2+\epsilon}
              +n^{-1/2}l^{\Theta-1}\big)
$$
con $0<\epsilon<1/2-\Theta$. Al insertar en $u\in A_i$ el costo de la derivada en la fila $u$ de $\phi_i(Q)$ está acotado por $C w_i W/(l\sqrt n)$. Para sus segundas derivadas respecto de las alturas, fijando la primera fila $k$ y sumando en la segunda se obtiene
$$
               \frac{C w_i W}{ln}\sum_{j:k\in A_j} w_j .
$$
Se suma en $k$ con (Peso) para cada par, como en (FlujoVarios). Al sumar en $i,u$ y multiplicar por $\sqrt n/l$ los dos restos cuestan $C W^3(1/l+1/\sqrt n)$. Estos pasos no requieren ninguna restricción de radio porque se hacen a lista finita y cada costo usa sumas de derivadas.

Definamos $s_{ij}=l^{-2}\sum_{u\in A_i,k\in A_j}\operatorname{sgn}(k-u)$. En (PrincipalPesos) queremos sustituir cada integral por $M_\infty\mathbb E\partial_{ij}G(Q(a))$.

* Si alguna de las dos posiciones tiene módulo mayor que $n^{1+\theta}$, la suma del costo es $\le C W n^{-\theta/4}$ por la última hipótesis de (PesosDerivadas) y la acotación de las masas.
* Para $0<|k-u|< n^{4/5}$, la fracción en cada pareja de ventanas es $O(n^{4/5}/l)$ y el costo total por esta razón es $O(W^2 n^{4/5}/l)$.
* En el resto $n^{4/5}\le d=|k-u|\le 4n^{1+\theta}$ y el costo total por (SinRadio) es $\le C W^3 n^{-4\kappa/5+\theta/2}$. En efecto la suma de costos Lipschitz de la derivada de orden dos en las alturas es $\le C w_i w_j W/\sqrt n$. Es aquí donde la prueba depende de todas las demás filas.

Se llega a $M_\infty\sum_{i\in J,j\le m}s_{ij}\mathbb E\partial_{ij}G(Q(a))$ con un error $O(W^3 n^{-\gamma})$ para algún $\gamma>0$. Los pares internos se anulan y si $b\ge l$ se obtiene $M_\infty\mathbb E\partial_J^2 G(Q(a))$ por invariancia, con $\partial_J=\sum_{i\in J}\partial_i$. Si $b<l$ basta la cota $C W^2$ para ambos términos. Dividiendo por $c n$ y usando $M_\infty/c=\chi/2$ se paga además $C W^3 n^{-3/2}$ en el desarrollo del incremento normal. Esto da (AbrirConPesos) con $\gamma\le1/2$. La convolución por cualquier colección independiente de incrementos aditivos deterministas en sus direcciones conserva (PesosDerivadas) en lo que atañe a $G$.
