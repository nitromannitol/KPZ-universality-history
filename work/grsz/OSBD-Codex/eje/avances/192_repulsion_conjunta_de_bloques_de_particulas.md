# Repulsión conjunta de bloques de partículas

**13 de diciembre de 2026.** Extendemos la estimación de [113, (2)] a un número fijo arbitrario de longitudes consecutivas. Separamos el bloque en dos partes con una partícula común y cobramos a la vez todos los factores de Vandermonde que cruzan esa partícula.

## 1. Resultado

Usamos las partículas $X_i=\lambda_i+n-i$ de [113, §1] para una palabra de $n$ filas de Poisson, duración determinista $t\ge n$, con $s=\sqrt t\,n^{-1/6}$. Para cada $J\ge1$ fijo, $n\ge J$, $1\le i\le i+k-1\le J$ y $d\ge1$,
$$
         \Pr\{X_i-X_{i+k-1}\le d\}
                     \le C_J\min\{1,(d/s)^{k^2-1}\}.             \tag{1}
$$
Se usará también para $\lambda_i-\lambda_{i+k-1}\le d$ sin escalera estricta, cambiando $d$ a $d+k-1$.

## 2. Un corte interior

Para $k=1$ la cota es trivial y para $k=2$ está en [113, (2)]. Supongamos $k\ge3$ y tomemos $j$ estrictamente entre $i$ y $i+k-1$. Sean $p=j-i$, $q=i+k-1-j$. Restando $X_j$ escribimos las diferencias dentro del bloque como
$$
               U=(X_a-X_j)_{i\le a<j},\qquad
               V=(X_b-X_j)_{j<b\le i+k-1}.
$$
Todas las entradas de $U$ son positivas y las de $V$ negativas. Sea $P(u,v)$ la masa de este par. Afirmamos que
$$
              \frac{P(u,v)}
                   {\prod_{a<j<b}(u_a-v_b)^2}                    \tag{2}
$$
es MTP$_2$ en el producto de los $p$ semiejes positivos y los $q$ negativos. Aquí y abajo los pares $(a,b)$ del producto están dentro del bloque. Se usa masa cero fuera del orden estricto.

En efecto, en [113, (3)] usamos las variables $z_a=X_a+b$ en todas las posiciones y el entero $b$, y fijamos $z_j=0$. Como en [113, §6], la masa sin los factores del denominador de (2) es MTP$_2$. Se preservan todas las restricciones de orden, y cada factor restante es logcóncavo en una diferencia con soporte intervalo, incluido el factor de Poisson de $z_a-b$ por partícula. En los cuadrados de Vandermonde se entiende el soporte de diferencias estrictamente positivas. La masa es sumable después de fijar $z_j$, ya que $b=-X_j$ y los factores retirados son al menos uno en el soporte. Sumando en $b$ y todas las posiciones no retenidas se obtiene (2) por la propiedad de marginalización demostrada en [113, §6].

## 3. Comparación con una configuración separada

Por [113, §6] o por (1) de esa nota y su cota de brechas consecutivas, existen $c_J,C_J>0$ tales que con probabilidad al menos $1/2$ todas las diferencias con signo positivo entre dos de las primeras $J$ partículas pertenecen a $[c_Js,C_Js]$. Basta controlar la extensión de las primeras $J$ partículas con las colas exteriores y cada brecha inferior por [113, (2)], siendo automática la cota inferior si $c_Js<1$.

Supongamos $d<c_Js/2$, pues para $d\ge c_Js/2$ basta aumentar la constante en (1). Tomemos $(u,v)$ con entradas de módulo $\le d$ y $(u',v')$ con todas las entradas de módulo en $[c_Js,C_Js]$. Se tiene $u\le u'$ y $v\ge v'$. Por (2),
$$
 \begin{split}
   P(u,v)P(u',v')
     &\le P(u,v')P(u',v)
        \prod_{a<j<b}
       \left(\frac{(u_a-v_b)(u'_a-v'_b)}
                    {(u_a-v'_b)(u'_a-v_b)}\right)^2\\
     &\le C_J(d/s)^{2pq} P(u,v')P(u',v).
 \end{split}
$$

Sumamos en esas dos clases de pares. El lado izquierdo domina la mitad de la probabilidad en (1) porque la condición de extensión $\le d$ implica las dos cotas por $d$ en las entradas. Al sumar a la derecha podemos relajar las restricciones de los vectores con prima. Queda
$$
     \Pr\{X_i-X_{i+k-1}\le d\}
           \le C_J(d/s)^{2pq}\Pr\{X_i-X_j\le d\}
                                     \Pr\{X_j-X_{i+k-1}\le d\}.
$$
Se aplica inducción en la longitud de bloque. La suma de exponentes es
$$
             2pq+((p+1)^2-1)+((q+1)^2-1)=(p+q+1)^2-1 .
$$
Esto da (1) en todo el régimen de [113]. No se ha supuesto independencia de los dos bloques de una misma configuración.
