# Prolongación de cadenas con tiempos distintos

**13 de diciembre de 2026.** Probamos una desigualdad de concatenación para un número arbitrario de cadenas disjuntas en marcas. En una banda independiente será suficiente controlar longitudes RSK de varios prefijos a tiempos fijados por la banda vecina.

## 1. Prefijos y topes

Sea $W$ una palabra finita en un alfabeto totalmente ordenado. Para $j\ge1$ escribimos $\lambda_j(W)$ para la longitud sin escalera de la fila $j$ de la inserción RSK por filas de [69, §2], igual a cero si falta esa fila. Una cadena es una subsucesión débilmente creciente. Se permiten cadenas vacías y se exige disjunción en posiciones de la palabra. Usamos la identidad de Greene, demostrada para todo $j$ en el segundo tomo [07, §1, Sumas de Greene y ley de puentes]. El máximo total en $j$ cadenas sin otras restricciones es
$$
                           G_j(W)=\sum_{i=1}^j\lambda_i(W).
$$

Fijamos $k-1$ topes $a_1,\ldots,a_{k-1}$ y cada cadena etiquetada $i$ tiene que usar sólo letras $\le a_i$. Sea $P$ el máximo total bajo esas condiciones y $P^+$ el máximo al permitir, además, una cadena sin tope. Entonces
$$
                         P^+\ge P+\lambda_k(W).                   \tag{1}
$$

Basta que cada tope determine un segmento inicial del alfabeto, incluido el total. Agregamos al final de la palabra un bloque de $N$ copias de una letra nueva por cada tope, con $N>|W|$. Las letras nuevas son distintas, cada una colocada en el orden inmediatamente después del segmento inicial respectivo en las letras originales. Para topes equivalentes se elige cualquier orden de las letras nuevas que les corresponden. Los bloques se anexan por **orden estrictamente decreciente** de sus letras. Llamemos $W'$ a la palabra ampliada.

Ninguna cadena puede tomar letras de dos bloques distintos. Para $j=k-1,k$ se tiene
$$
        G_{k-1}(W')=(k-1)N+P,\qquad G_k(W')=(k-1)N+P^+.
$$
Las cotas inferiores son por anexión. Para las superiores, un óptimo debe tocar cada bloque, pues si falta uno la pérdida de $N$ no se recupera con las letras originales. Se elige por bloque una cadena que lo toca y se asignan a ella todas sus copias. Esto deja intactas sus letras de $W$ y también las de cualquier otra cadena a la que se retiren letras del bloque, ya que todas las letras originales preceden a todos los bloques. Quitados los bloques, las cadenas elegidas satisfacen sus respectivos topes. Esto da las identidades. Si $k=1$ se toma $G_0=P=0$.

Por resta, $P^+-P=\lambda_k(W')$. Al insertar letras al final de una palabra la forma crece por adición de una celda por letra, así que $\lambda_k(W')\ge\lambda_k(W)$ y se prueba (1).

## 2. Diferentes tiempos de salida

Para $0\le u_1\le\cdots\le u_k\le |W|$ enteros, escribimos $W[u]$ para el prefijo de longitud $u$. Sea $P_k(u_1,\ldots,u_k)$ el máximo total en $k$ cadenas disjuntas, debiendo estar la $i$ en $W[u_i]$. Entonces
$$
 \begin{split}
       P_k(u_1,\ldots,u_k)
              &\ge P_{k-1}(u_2,\ldots,u_k)+\lambda_k(W[u_1])\\
              &\ge \sum_{i=1}^k\lambda_{k-i+1}(W[u_i]).
 \end{split}                                                      \tag{2}
$$
Tomamos un óptimo en las últimas $k-1$ cadenas y fijamos sus porciones estrictamente posteriores al prefijo $W[u_1]$. Cada una impone en el prefijo un tope igual a su primera letra posterior, con ausencia de tope si dicha porción es vacía. Son las únicas restricciones adicionales para concatenar. Aplicando (1) al prefijo con estos topes se obtiene la primera desigualdad. La segunda resulta por inducción.

Por inversión del orden de la palabra y del alfabeto se obtiene la versión de entradas variables y final común. En efecto se preservan todas las $G_j$ y por resta también las longitudes individuales. La desigualdad no exige que las cadenas que resuelven los distintos prefijos sean compatibles.

## 3. Bandas independientes

Sea $n$ entero, $\ell\ge2$, $s_n=\sqrt\ell\,n^{1/3}$, $w_n=2\ell n^{2/3}$. Tomemos una banda de $b$ filas de relojes independientes de Poisson de tasa uno, desde un tiempo de inicio común. Fijemos $k\ge1$, $0<e\le1$, $A\ge1$, y supongamos
$$
       b\asymp n e^{3/2},\qquad b\ge k,\qquad
       T_i=b\ell+d_i,\qquad |d_i|\le A e w_n,\qquad
                      b\ell/2\le T_i\le 2b\ell .
$$
Las duraciones $T_i$ y el inicio pueden ser aleatorios si el **vector completo es independiente de esta banda**. Condicionalmente a esos datos y salvo fallo $\le C_k\exp(-c_k u^{3/2})$, $u\ge1$, existen $k$ cadenas disjuntas en marcas en sus respectivos intervalos, de peso total al menos
$$
    \sum_{i=1}^k\big(b(\ell+2\sqrt\ell)+(1+\ell^{-1/2})d_i\big)
                                  - C_{k,A}\,u\sqrt e\,s_n.       \tag{3}
$$
Las constantes admiten dependencia de las de comparabilidad de $b$. Son cadenas libres, sin exigir visitas a cada fila.

Ordenamos las duraciones y usamos (2) en la palabra hasta la mayor de ellas. El prefijo de cada duración tiene la ley de [113, (1)] con $T_i\ge b$. Ese resultado y unión en $i$ dan para cada longitud necesaria la cota inferior
$$
                T_i+2\sqrt{bT_i}-u\sqrt{T_i}\, b^{-1/6}.
$$

En el costo aleatorio se tiene $\sqrt{T_i} b^{-1/6}\le C\sqrt e\,s_n$. Al reemplazar $T_i+2\sqrt{bT_i}$ por su tangente en $b\ell$ se paga a lo sumo
$$
                    C\frac{d_i^2}{b\ell^{3/2}}
                         \le C_A\sqrt e\,s_n .
$$
Esto prueba (3). Vale asimismo hacia atrás desde un final común y para entradas variables, por la inversión ya indicada y la ley de los relojes. No se usa independencia entre los prefijos de esta banda. Si las duraciones se eligen en una banda central y deben extenderse por ambos lados, para aplicar la estimación condicionalmente a todos los datos de la selección central hay que verificar que cada banda exterior conserva su ley bajo ese condicionamiento.

## 4. Verificación finita

El programa $\,\mathrm{verificar\_prolongacion.py}$ contrasta (1) y (2) en palabras cortas usando programación dinámica en las cadenas etiquetadas y la inserción por filas por separado. No interviene en las demostraciones.
