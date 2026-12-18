# Revisión independiente de la representación de la hoja en el cuadrante

**13 de diciembre de 2026. Dictamen favorable a [80, (1)–(7)](80_hoja_por_dos_semiejes.md).** La inversión tiene el signo y las líneas correctos. La sustitución en ley es conjunta en todos los índices y en todo el continuo de puntas. La estabilización se refiere a los valores en cada cuadrado fijo, con una sola realización sobre el cuadrante y sin exigir un índice común a los cuadrados de todos los tamaños. El paso a variación deja como insumo pendiente el control de la ley de las líneas. En §§1–4 verifico la prueba. En §5 doy un segundo control de la truncación que también excluye empates altos. En §6 detallo la equivalencia con la fuente primaria.

## 1. Inversión en el tiempo uno

Para $\theta(v)=1+2v m^{-1/3}$ los tiempos de entrada son $u=2x m^{-1/3}\in[0,1/8]$ y los de salida $\theta(y)\in[1,9/8]$. En particular, la primera franja invertida usa $1-u=\theta(-x)$. Por [Dauvergne, Ortmann y Virág, Proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23), el máximo sin restricción en las líneas ordenadas $W$ coincide con el original. Tomo como convenciones las particiones de [DOV, (9)–(11)](https://arxiv.org/pdf/1812.00309v7#page=12) y los índices estrictamente ordenados en el interior común de dos trayectorias disjuntas. Se permiten tramos nulos, incluso en las puntas.

Al invertir, los conductores son $B^*_i(t)=B_{m+1-i}(1)-B_{m+1-i}(1-t)$ en $[0,1]$. Se invierten tiempo e índices. La resta de las constantes en [DOV, (26)](https://arxiv.org/pdf/1812.00309v7#page=26) conserva todos los pesos. Los conductores invertidos son de nuevo brownianos independientes entre índices. Para $1\le j\le m$, la suma de las primeras $j$ líneas en uno es el máximo para $j$ caminos de puntas comunes en cero y uno por [DOV, (16)](https://arxiv.org/pdf/1812.00309v7#page=21). La inversión del [Lema 5.2](https://arxiv.org/pdf/1812.00309v7#page=26) conserva ese par. Por sustracción, $W^*(1)=W(1)$ en la misma realización.

Para $j<m$ el [Lema 5.3 y (27) de DOV](https://arxiv.org/pdf/1812.00309v7#page=27) dan exactamente [80, (6)] con $z=1$. El primer paso es un ínfimo en índices **no decrecientes**. Explicito una comprobación por complementos que cubre también $j=m$, fuera del rango necesario.

Sea $D_j$ el peso máximo en $W$ de $j$ trayectorias disjuntas, las primeras $j-1$ desde $(0,m)$ y la última desde $(u,m)$, todas hasta $(1,1)$. Las $j-1$ primeras pueden recorrer cada una su línea $i$ en todo el intervalo. En efecto sus índices son al menos $i$ en el interior y su peso es $\le W_i(1)$ por telescopado y orden, ya que cada salto hacia una línea de índice menor descuenta la brecha. El camino restante se mantiene en índices $\ge j$ hasta el salto final y aporta como máximo $F_j(x)$. Ambas cotas se alcanzan juntas. Resulta
$$
                  D_j=\sum_{i<j}W_i(1)+F_j(x).
$$

Por la isometría y la inversión, $D_j$ en $W^*$ corresponde a $j$ entradas comunes desde cero, con la primera salida en $b=1-u$ y las restantes en uno. En este problema se puede reemplazar el índice $\pi_i$ del camino $i$ por $\min(\pi_i,i)$ durante su recorrido. Se conserva el orden estricto entre los caminos presentes y se eliminan brechas no negativas de saltos, pues todos parten en cero con alturas iguales. Hasta $b$ se ocupan las primeras $j$ líneas. Tras $b$ los $j-1$ índices presentes dejan libre exactamente una de ellas, de índice $q(t)$ no decreciente. En efecto la suma de los ocupados es no creciente. Recíprocamente toda $q$ no decreciente con valores entre $1$ y $j$ se realiza usando, para $2\le i\le j$, el índice $i-1+\mathbf1_{\{q(t)\le i-1\}}$ después de $b$. Esto sólo requiere saltos permitidos, incluidos los instantáneos en $b$ y uno.

Así $D_j$ vale la suma de las primeras $j$ alturas de $W^*$ en uno menos el mínimo del peso del índice libre en $[b,1]$. Si $b=1$ el peso faltante vale cero. Comparando las dos expresiones resulta (6) para todo $j\le m$. Se trata de identidades de caminos y valen para todas las entradas a la vez.

## 2. La ley al agregar las salidas

Escribo $H=W(1)$, $W^-=W|_{[0,1]}$ y $W^+=W|_{[1,\theta(2R)]}$. Es importante usar las **$m$ coordenadas** de $H$. La propiedad de Markov del conjunto ordenado se obtiene con [Biane, Bougerol y O’Connell, Teorema 5.6](https://arxiv.org/pdf/math/0403171v2#page=25) y el [semigrupo (5.2)](https://arxiv.org/pdf/math/0403171v2#page=21), lo que evita el problema de orden de los puntos iniciales impresos en [DOV, §2.3](https://arxiv.org/pdf/1812.00309v7#page=14). Para caminos desde cero, [DOV, (17)–(18)](https://arxiv.org/pdf/1812.00309v7#page=22) componen los operadores de Pitman de raíces $e_i-e_{i+1}$ según una descomposición reducida de la inversión. La parte diagonal independiente queda intacta.

Las familias $F,F'$ de [80, §2] son funciones medibles de $W^-$ con valores en un producto finito de espacios de curvas continuas. Basta parametrizar los tiempos de salto por símplices fijos y aplicar la continuidad uniforme de las líneas. A la vez, (6) permite leer $F$ por la misma función de $W^*$ que da $F'$ en $W^-$, incluyendo el vector terminal compartido. Esto prueba $(F,H)\stackrel{\rm ley}=(F',H)$.

Sea $K_\psi(h)$ la media de una prueba boreliana acotada $\psi(W^+)$ con la ley futura de Dyson desde $h$. Para toda prueba boreliana acotada $\phi$,
$$
 \begin{aligned}
 \mathbb E[\phi(F,H)\psi(W^+)]
     &=\mathbb E[\phi(F,H)K_\psi(H)]\\
     &=\mathbb E[\phi(F',H)K_\psi(H)]\\
     &=\mathbb E[\phi(F',H)\psi(W^+)].
 \end{aligned}
$$
La primera y la última igualdad se basan en la medibilidad respecto de $W^-$. La intermedia se basa en la igualdad de pares. Esto prueba la sustitución al agregar el futuro y evita cualquier hipótesis sobre la filtración de los conductores sin ordenar.

## 3. Unidades, máximos y extremos del cuadrado

Cortar en la línea $j$ al tiempo uno exige sumar a $F_j(x)$ el último paso de $(1,j)$ a $(\theta(y),1)$. Se maximiza en $1\le j\le k$. Es válido también para $y=0$, con último paso de peso cero. Una restricción satisfecha en $a=\theta(-1)$ como en [76, §1](76_traslacion_de_la_hoja.md) se satisface en uno porque los índices son no crecientes. Esto da $Y_k\le\mathcal Y_k\le P_m$ simultáneamente, y [76, (2)] da (4).

Tras el cambio de ley de §2, la identidad
$$
      m^{1/6}W_i(\theta(v))=2m^{2/3}+2v m^{1/3}+A_i^{(m)}(v)
$$
aporta $2m^{2/3}+A_j^{(m)}(0)$ en el corte. El mínimo en $[-x,0]$ aporta $2x m^{1/3}+I_j(A^{(m)};x)$ antes del signo menos. El máximo en $[0,y]$ aporta $2y m^{1/3}+L_j(A^{(m)};y)$. El centro que se elimina es $2m^{2/3}+2(y-x)m^{1/3}$, exactamente el de [28, (1)](28_suavizado_browniano.md) después de escalar. No queda otra corrección parabólica. Se obtiene (5), incluso agregando $k=m$ por §1.

Como control en los ejes, si $A$ está ordenado se tiene $\Gamma_k(A)(0,y)=A_1(y)$ y $\Gamma_k(A)(x,0)=A_1(-x)$. En cada caso el candidato $j=1$ alcanza la cota que resulta de descontar las brechas no negativas de los saltos en el semieje correspondiente. Para $A$ continuo arbitrario el cambio en cada valor optimizado de $j$ tramos se acota por $2j$ veces la norma del cambio de líneas. Sumando ambas partes y la altura central se obtiene la constante $4k+1$ de (1).

## 4. Paso a la hoja y variación

Para $C_0(1+R)^3\le k<j<m$ la probabilidad de diferencia entre las imágenes truncadas por $k,j$ en **algún** punto del cuadrado es $\le Ce^{-ck}$ por (4), (5) y monotonía. Con $j,k$ fijos se tiene convergencia débil conjunta de las imágenes por [DOV, Teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15). El evento de diferencia es el abierto donde la distancia uniforme es estrictamente positiva. Por tanto la probabilidad de ese abierto bajo la ley de Airy es a lo sumo el límite inferior de las probabilidades finitas, en el sentido requerido.

Para $k$ fijo esos eventos crecen en $j$ y su unión coincide con el fallo de estabilización en $k$. Esto da (3), incluso antes de saber que el supremo es finito. Los fallos decrecen en $k$ y su intersección tiene probabilidad cero. En los cuadrados de radios enteros las imágenes estabilizadas son consistentes por restricción, al usar las mismas líneas. Se obtiene casi seguramente una función continua en todo el cuadrante. Mediante [DOV, Teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) y la comparación de pruebas continuas acotadas de [80, §3] se identifica su ley en cada cuadrado. Estas leyes determinan la del cuadrante con la topología uniforme en compactos. La traslación diagonal para otros compactos se usa en distribución.

En la norma de variación de [73, §1](73_traslacion_vertical.md), cada error de aproximación por el truncamiento común cuesta $\le 2Ce^{-ck}$. La imagen por $\Gamma_k$ contrae esa norma. Por triángulo se obtiene (7) con $C'=4C$ una vez unificadas las constantes. Si se lee (7) sin repetir el supuesto $32(R+1)\le m^{1/3}$, basta fijar $C_0\ge32^3$ desde el inicio para que se deduzca de $C_0(1+R)^3\le k<m$. La estimación incluye $M=\infty$ usando (3). La convergencia uniforme de líneas en un acoplamiento sólo asegura la correspondiente cercanía de las imágenes bajo ese acoplamiento. Para una tasa en variación sigue haciendo falta un control adicional.

## 5. Comprobación independiente de la truncación, incluidos los empates

Para $A^\leftarrow_i(t)=A_i(-t)$, invertir la partición da $-I_j(A;x)=L_j(A^\leftarrow;x)$. Pongamos
$$
     B_j(x,y)=A_j(0)+L_j(A^\leftarrow;x)+L_j(A;y).
$$
Para $i<j$, $L_j(A;v)-L_i(A;v)$ es no decreciente en $v$. En efecto, para $v\le w$ se cruzan los caminos óptimos desde la línea $j$ hasta la primera en $v$ y desde $i$ hasta la primera en $w$. Los segmentos verticales de saltos cuentan en el cruce. Intercambiar los finales da
$$
     L_j(A;w)+L_i(A;v)\ge L_j(A;v)+L_i(A;w).
$$
Lo mismo rige en la reflexión, luego $B_j-B_i$ es no decreciente en ambas coordenadas. En particular el máximo de $B_j-B_1$ sobre el cuadrado está en $(2R,2R)$.

Con $A=A^{(m)}$, se puede probar para $C_0(1+R)^3\le j\le m$ y alguna constante $\delta>0$ que
$$
    \Pr\left\{\max_{[0,2R]^2}(B_j-B_1)>-\delta j^{2/3}\right\}
                  \le C e^{-cj}.                                      \tag{R}
$$
Sólo usaré [76, (3), (5)–(6)] y el argumento que las da, sin aplicar [76, (2)]. Abrevio $\alpha=\theta(-2R)$ y $\beta=\theta(2R)$. Ambas pertenecen a $[7/8,9/8]$. Usando $Z_i$ de [76, §2] separo las líneas en una parte común y un resto,
$$
 A_i^{(m)}(v)=p(v)+\sqrt{\theta(v)}\,Z_i(\theta(v)),\qquad
 p(v)=2m^{2/3}\big(\sqrt{\theta(v)}-1-vm^{-1/3}\big).
$$
La contribución $p(-2R)+p(2R)$ es la misma en todos los candidatos del vértice.

En $[\alpha,\beta]$ y para las primeras $j$ líneas, salvo probabilidad $\le Ce^{-cj}$ se tiene
$$
 \sup_{i\le j,t\in[\alpha,\beta]}|Z_i(t)-Z_i(1)|\le C\sqrt{jR}.
$$
Además, en cada mitad $[\alpha,1]$, $[1,\beta]$, la suma de integrales de $\sqrt t\,dZ_i(t)$ sobre cualquier partición con índices monótonos en uno u otro sentido está acotada en módulo por $C\sqrt{jR}$. Para verificar la extensión de [76, §3] a esos intervalos basta observar que $\log(\beta/\alpha)\le CRm^{-1/3}$. La identidad de reversión de Dyson [76, (5)] y reflexión dan la primera cota por unión en los índices. Para la segunda, en cada uno de los dos sentidos de la identidad, las integrales contra los movimientos llevan el factor $e^{r/2}$ o $e^{-r/2}$ en tiempo logarítmico. La varianza sin el factor $m^{1/6}/2$ en $[v,w]$ es $w-v$. Se domina cada signo por un último paso de $j$ movimientos independientes, completando con tramos nulos. La cota se sigue de [DOV, Teorema 2.5](https://arxiv.org/pdf/1812.00309v7#page=16) pues $m^{1/6}\sqrt{j(\beta-\alpha)}\le C\sqrt{jR}$. Las identidades son simultáneas por integración por partes contra el factor suave.

Pongamos $P=p(-2R)+p(2R)$. Al integrar la parte restante $Z_i(t)\,d\sqrt t$ se usa la cota inferior $Z_j(1)-C\sqrt{jR}$ en la izquierda, que se resta, y la superior $Z_1(1)+C\sqrt{jR}$ en la derecha. Resulta en el vértice
$$
 \begin{aligned}
 B_j&\le P+Z_j(1)-(1-\sqrt\alpha)Z_j(1)
                +(\sqrt\beta-1)Z_1(1)+C\sqrt{jR},\\
 B_1&\ge P+(\sqrt\alpha+\sqrt\beta-1)Z_1(1)-C\sqrt{jR},\\
 B_j-B_1&\le -\sqrt\alpha\,(Z_1(1)-Z_j(1))+C'\sqrt{jR}.
 \end{aligned}
$$
Por [76, (3)] y la cola inferior de la primera línea, la brecha es $\ge c_*j^{2/3}/2$ salvo probabilidad $\le Ce^{-cj}$. Para $j\ge C_0(1+R)^3$ se absorbe el último error aumentando $C_0$. Queda (R).

La misma cota vale para Airy por el abierto de (R) a índice fijo. La suma sobre $j>k$ excluye en todo el cuadrado incluso los empates de un índice mayor que $k$ con el mejor, con fallo $\le Ce^{-ck}$ tanto en altura finita como en el límite. Para el núcleo finito se usa la igualdad conjunta en ley de cada candidato de corte, incluyendo $j=m$, obtenida en §§1–3 antes de maximizar en los índices. La igualdad de los máximos parciales por sí sola no detectaría empates. La prueba original de (4) requiere sólo que alguna trayectoria realice el valor con la restricción.

## 6. Referencia primaria equivalente y alcance de sus cotas

La representación ya aparece en [Duncan Dauvergne y Fardin Syed, *Down-the-middle isometries for the Airy and KPZ sheets*, arXiv:2609.26902v1, Teorema 1.1, (1.2), pp. 3–4](https://arxiv.org/pdf/2609.26902v1#page=4). Para verificar la equivalencia basta hacer $s_h=-t_{j-h}$, $0\le h\le j$, en la partición del mínimo. Al invertir los incrementos y cambiar el signo queda exactamente el último paso de $(0,j)$ a $(x,1)$ en $A^\leftarrow$. El término central y el lado derecho coinciden sin cambios. La escala de esa referencia usa tiempo nominal $m$ y altura dividida por $m^{1/3}$. Sustituir sus movimientos por $\sqrt m\,B(t/m)$ reduce el tiempo nominal a uno en los argumentos de $B$ y deja el multiplicador de altura $m^{1/6}$ de [80].

* La inversión individual, incluido $j=m$, está comprendida en [DS, Lema 4.5, (4.4), p. 36](https://arxiv.org/pdf/2609.26902v1#page=36). Junto con [DS, (4.6)–(4.8), p. 37](https://arxiv.org/pdf/2609.26902v1#page=37) y [Lema 4.10, p. 38](https://arxiv.org/pdf/2609.26902v1#page=38) da la versión finita de (5), pues hay igualdad por candidato antes de maximizar en subconjuntos de índices. El Lema 4.10 establece la igualdad de leyes del conjunto de líneas formado por las dos partes. El argumento de [80] sólo necesita los funcionales del pasado.
* [DS, Lema 4.9, p. 38](https://arxiv.org/pdf/2609.26902v1#page=38) enuncia tensión del índice maximizador sobre compactos en las aproximaciones finitas. Su [demostración, p. 40](https://arxiv.org/pdf/2609.26902v1#page=40) trabaja con una probabilidad de excepción de orden $Cm\exp(-c\log^2m)$ para una de las cotas auxiliares, con $m$ índice de truncación en su notación. Conviene conservar la demostración cuantitativa de [76] o §5 para justificar el costo exponencial uniforme finito de (4) y (7).
* En el límite, el [final de la prueba del Teorema 1.6 de DS, p. 45](https://arxiv.org/pdf/2609.26902v1#page=45) da para $\epsilon>0$ fijo suficientemente chico una cota $Ce^{-ck}$ a la probabilidad de que el mayor índice maximizador en $(2\epsilon k^{1/3},2\epsilon k^{1/3})$ exceda $k$. Para $R\le\epsilon k^{1/3}$ esto también implica (3). En efecto, si el mayor índice del vértice grande es $i\le k$, cada $j>k$ verifica $B_j-B_i<0$ allí. Por el cruce de §5 sigue siendo estrictamente negativo en todo el cuadrado menor. Esta deducción sólo requiere una esquina determinista y es simultánea en las puntas.

El antecedente incorporado a [80] identifica correctamente la fórmula y distingue la necesidad del control de truncación a altura finita.
